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
    host_rx_map,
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
    host_keep_chg,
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
    input [6:0] host_match_addr;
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
    input [39:0] host_rx_map;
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
    input host_keep_chg;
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

    wire [11:0] _1556;
    wire _1553;
    wire _1554;
    wire [11:0] _1555;
    wire _1557;
    wire [11:0] _1558;
    wire [11:0] _1559;
    wire [11:0] _1545;
    wire [11:0] _1387;
    wire [11:0] _1384;
    wire [12:0] _1381;
    wire [9:0] _1378;
    wire [12:0] _1379;
    wire [12:0] _1380;
    wire [2:0] _1374;
    reg [2:0] _1354;
    wire [2:0] _1;
    reg [2:0] _1375;
    wire [12:0] _1376;
    wire [12:0] _1361;
    wire [12:0] _1360;
    wire [15:0] _1355;
    wire _1359;
    wire [12:0] _1362;
    wire [12:0] _2;
    reg [12:0] _1371;
    wire _1377;
    wire [12:0] _1382;
    wire [12:0] _1368;
    wire _1383;
    wire [11:0] _1386;
    wire _1366;
    wire [15:0] _1363;
    wire _1364;
    wire _3;
    reg _1367;
    wire [11:0] _1388;
    wire [11:0] _4;
    reg [11:0] _1546;
    wire [11:0] _1391;
    reg [1:0] _1357;
    reg [15:0] _1358;
    wire [15:0] _1389;
    wire _1390;
    wire [11:0] _1393;
    wire [11:0] _5;
    reg [11:0] _1543;
    wire _1547;
    wire _1548;
    wire [11:0] _1549;
    wire [11:0] _1540;
    wire _1550;
    wire [11:0] _1551;
    wire [7:0] _1538;
    wire _1539;
    wire [11:0] _1552;
    wire [7:0] _1536;
    wire [7:0] _1535;
    wire [1:0] _1530;
    wire [1:0] _1529;
    wire _1518;
    wire _1510;
    wire _1519;
    wire _6;
    reg _1528;
    wire [1:0] _1531;
    wire [6:0] _1525;
    wire [8:0] _1532;
    wire [7:0] _1523;
    wire [8:0] _1524;
    wire [8:0] _1533;
    wire _1534;
    wire [7:0] _1537;
    wire [31:0] _1560;
    wire [31:0] _8;
    wire [31:0] _1561;
    wire _1574;
    wire _1572;
    wire _1567;
    wire _1565;
    wire _1564;
    wire _1566;
    wire _1568;
    wire f_host_cov_we;
    wire _1576;
    wire _1575;
    wire _1577;
    wire [7:0] _12;
    reg [7:0] _1581;
    wire [7:0] _14;
    wire [7:0] _1578;
    wire [7:0] _1582;
    wire [127:0] _17;
    wire [7:0] _2301;
    wire [3:0] _2299;
    wire [3:0] _2298;
    wire _2300;
    wire [7:0] _2302;
    wire [7:0] _2296;
    wire [3:0] _2294;
    wire [3:0] _2293;
    wire _2295;
    wire [7:0] _2297;
    wire [7:0] _2291;
    wire [3:0] _2289;
    wire [3:0] _2288;
    wire _2290;
    wire [7:0] _2292;
    wire [7:0] _2286;
    wire [3:0] _2284;
    wire [3:0] _2283;
    wire _2285;
    wire [7:0] _2287;
    wire [7:0] _2281;
    wire [3:0] _2279;
    wire [3:0] _2278;
    wire _2280;
    wire [7:0] _2282;
    wire [7:0] _2276;
    wire [3:0] _2274;
    wire [3:0] _2273;
    wire _2275;
    wire [7:0] _2277;
    wire [7:0] _2271;
    wire [3:0] _2269;
    wire [3:0] _2268;
    wire _2270;
    wire [7:0] _2272;
    wire [7:0] _2266;
    wire [3:0] _2264;
    wire [3:0] _2263;
    wire _2265;
    wire [7:0] _2267;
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
    wire [7:0] _19;
    wire [7:0] _1600;
    wire [7:0] _20;
    reg [7:0] _1599;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1915;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2211;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2226;
    wire [7:0] _2225;
    wire [3:0] _2223;
    wire [3:0] _2222;
    wire _2224;
    wire [7:0] _2227;
    wire [127:0] _2303;
    wire [127:0] _2304;
    wire _2305;
    wire _2359;
    wire _2370;
    wire _2306;
    wire _2371;
    wire [1:0] _2386;
    wire [7:0] _2387;
    wire [7:0] _2384;
    wire [7:0] _29;
    wire [7:0] _2379;
    wire [7:0] _2380;
    wire [7:0] _2385;
    wire [7:0] _2388;
    wire [23:0] _2392;
    wire [7:0] _2419;
    wire [7:0] _35;
    reg [7:0] _2398;
    wire [2:0] _2474;
    wire [2:0] _2475;
    wire [2:0] _2444;
    wire [2:0] _2443;
    wire [2:0] _2445;
    wire [2:0] _2446;
    wire [2:0] _2476;
    wire [2:0] _2478;
    wire [2:0] _2480;
    wire [2:0] _38;
    reg [2:0] _2442;
    wire [7:0] _2543;
    wire [2:0] _2536;
    wire [2:0] _2506;
    wire [2:0] _2507;
    wire [2:0] _2537;
    wire [2:0] _2539;
    wire [2:0] _2541;
    wire [2:0] _39;
    reg [2:0] _2503;
    wire [7:0] _2542;
    wire [15:0] _2544;
    wire [7:0] _2572;
    wire [7:0] _2573;
    wire _2569;
    wire _2570;
    wire _2561;
    wire _2558;
    wire _2559;
    wire _2555;
    wire _2552;
    wire _2553;
    wire _2554;
    wire _2556;
    wire _2560;
    wire _2562;
    wire _2551;
    wire _2563;
    wire _2564;
    wire _2571;
    wire [7:0] _2574;
    wire [7:0] _2576;
    wire [7:0] _41;
    reg [7:0] _2567;
    wire [7:0] _2612;
    wire _2608;
    wire _2609;
    wire _2600;
    wire _2597;
    wire _2598;
    wire _2594;
    wire _2591;
    wire _2592;
    wire _2593;
    wire _2595;
    wire _2599;
    wire _2601;
    wire _2550;
    wire _2589;
    wire _2590;
    wire _2602;
    wire _2603;
    wire _2610;
    wire [7:0] _2613;
    wire [7:0] _2615;
    wire [7:0] _42;
    reg [7:0] _2606;
    wire [7:0] _2672;
    wire _2668;
    wire _2669;
    wire _2662;
    wire _2663;
    wire _2670;
    wire [7:0] _2673;
    wire [7:0] _2675;
    wire [7:0] _43;
    reg [7:0] _2666;
    wire [7:0] _2687;
    wire _2683;
    wire _2684;
    wire _2685;
    wire [7:0] _2688;
    wire [7:0] _2690;
    wire [7:0] _44;
    reg [7:0] _2681;
    wire [7:0] _2703;
    wire _2699;
    wire _2700;
    wire _2701;
    wire [7:0] _2704;
    wire _46;
    wire [7:0] _2706;
    wire [7:0] _47;
    reg [7:0] _2697;
    wire [39:0] _2707;
    wire _2758;
    wire _2720;
    wire _2754;
    wire _2759;
    wire _2761;
    wire _49;
    reg _2757;
    wire [1:0] _2765;
    wire [2:0] _2826;
    wire [2:0] _2828;
    wire [2:0] _54;
    reg [2:0] _2825;
    wire _2821;
    wire [2:0] _2811;
    wire [2:0] _2807;
    wire [2:0] _2808;
    wire [2:0] _2812;
    wire [2:0] _2803;
    wire [2:0] _2802;
    wire [2:0] _2804;
    wire [2:0] _2801;
    wire [2:0] _2805;
    wire [2:0] _2813;
    wire _2796;
    wire _2792;
    wire _2793;
    wire _2794;
    wire _2795;
    wire _2797;
    wire _2798;
    wire _2787;
    wire _2788;
    wire _2789;
    wire _2779;
    wire _2780;
    wire [1:0] _57;
    wire _2777;
    wire _2778;
    wire _2781;
    wire _2790;
    wire _58;
    reg _1522;
    wire _2773;
    wire _2772;
    wire _2774;
    wire _2770;
    wire _60;
    wire _62;
    wire _2769;
    wire _2771;
    wire _2775;
    wire _2767;
    wire _2766;
    wire _2768;
    wire _2776;
    wire _2791;
    wire _2799;
    wire [2:0] _2814;
    wire _2816;
    wire _2817;
    wire _2822;
    wire _2830;
    wire _64;
    wire _2832;
    wire _65;
    reg _2820;
    wire [7:0] _67;
    reg [7:0] _1517;
    wire [7:0] _1514;
    wire _2692;
    wire _2693;
    wire _2833;
    wire _2834;
    wire _68;
    reg _1509;
    wire _70;
    wire _1506;
    wire _2691;
    wire _2694;
    wire _2841;
    wire _2843;
    wire _71;
    reg _2839;
    wire _2678;
    wire _2848;
    wire _2850;
    wire _73;
    reg _2846;
    wire _2851;
    wire f_pkt_drop1;
    wire _75;
    wire _2853;
    wire f_pkt_drop0;
    wire _76;
    wire _2860;
    wire _2858;
    wire _2660;
    wire _2653;
    wire _2661;
    wire _2587;
    wire _2583;
    wire _2588;
    wire _2855;
    wire _77;
    wire _2856;
    wire _2857;
    wire _2859;
    wire _2861;
    wire _2866;
    wire _2868;
    wire _78;
    reg _2864;
    wire _2872;
    wire _2873;
    wire _2878;
    wire _82;
    wire _2880;
    wire _2882;
    wire _83;
    reg _2876;
    wire _2911;
    wire _2913;
    wire _2909;
    wire _2915;
    wire _2916;
    wire _2917;
    wire _2884;
    wire _2918;
    wire _2920;
    wire _84;
    reg _2871;
    wire _2935;
    wire [4:0] _86;
    wire [5:0] _2928;
    wire _2929;
    wire _2930;
    wire _88;
    wire _2931;
    wire [4:0] _2923;
    wire [4:0] _2921;
    wire [4:0] _90;
    wire _2922;
    wire [4:0] _2924;
    wire [5:0] _2925;
    wire _2926;
    wire _2927;
    wire _2932;
    wire _2936;
    wire _2937;
    wire _2938;
    wire [31:0] _93;
    wire [31:0] _2941;
    wire _2939;
    wire _2940;
    wire [31:0] _2942;
    wire _3490;
    wire _3491;
    wire [47:0] _3488;
    reg [47:0] _3492;
    wire _3484;
    wire _3485;
    reg [47:0] _3486;
    wire _3478;
    wire _3479;
    reg [47:0] _3480;
    wire _3472;
    wire _3473;
    reg [47:0] _3474;
    wire _3466;
    wire _3467;
    reg [47:0] _3468;
    wire _3460;
    wire _3461;
    reg [47:0] _3462;
    wire _3454;
    wire _3455;
    reg [47:0] _3456;
    wire [2:0] _2949;
    wire [2:0] _2950;
    wire [2:0] _96;
    reg [2:0] _2947;
    wire _3448;
    wire _3449;
    wire [2:0] _3418;
    wire [28:0] _2958;
    wire [28:0] _2960;
    wire [28:0] _2961;
    wire [2:0] _2954;
    wire _2956;
    wire [28:0] _2962;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3415;
    wire [2:0] _2980;
    wire _2976;
    wire _2977;
    wire _2974;
    wire _2978;
    wire [2:0] _2981;
    wire _2971;
    wire _2972;
    wire _2969;
    wire _2968;
    wire _2970;
    wire _2973;
    wire [2:0] _2983;
    wire _2964;
    wire [2:0] _2984;
    wire [2:0] _98;
    reg [2:0] _2967;
    wire _3406;
    wire [2:0] _3408;
    wire [2:0] _3001;
    wire _2997;
    wire _2998;
    wire _2995;
    wire _2999;
    wire [2:0] _3002;
    wire _2992;
    wire _2993;
    wire _2990;
    wire _2989;
    wire _2991;
    wire _2994;
    wire [2:0] _3004;
    wire _2985;
    wire [2:0] _3005;
    wire [2:0] _99;
    reg [2:0] _2988;
    wire _3403;
    wire [2:0] _3405;
    wire [2:0] _3409;
    wire [2:0] _3022;
    wire _3018;
    wire _3019;
    wire _3016;
    wire _3020;
    wire [2:0] _3023;
    wire _3013;
    wire _3014;
    wire _3011;
    wire _3010;
    wire _3012;
    wire _3015;
    wire [2:0] _3025;
    wire _3006;
    wire [2:0] _3026;
    wire [2:0] _100;
    reg [2:0] _3009;
    wire _3399;
    wire [2:0] _3401;
    wire [2:0] _3043;
    wire _3039;
    wire _3040;
    wire _3037;
    wire _3041;
    wire [2:0] _3044;
    wire _3034;
    wire _3035;
    wire _3032;
    wire _3031;
    wire _3033;
    wire _3036;
    wire [2:0] _3046;
    wire _3027;
    wire [2:0] _3047;
    wire [2:0] _101;
    reg [2:0] _3030;
    wire _3396;
    wire [2:0] _3398;
    wire [2:0] _3402;
    wire [2:0] _3410;
    wire [2:0] _3064;
    wire _3060;
    wire _3061;
    wire _3058;
    wire _3062;
    wire [2:0] _3065;
    wire _3055;
    wire _3056;
    wire _3053;
    wire _3052;
    wire _3054;
    wire _3057;
    wire [2:0] _3067;
    wire _3048;
    wire [2:0] _3068;
    wire [2:0] _102;
    reg [2:0] _3051;
    wire _3391;
    wire [2:0] _3393;
    wire [2:0] _3085;
    wire _3081;
    wire _3082;
    wire _3079;
    wire _3083;
    wire [2:0] _3086;
    wire _3076;
    wire _3077;
    wire _3074;
    wire _3073;
    wire _3075;
    wire _3078;
    wire [2:0] _3088;
    wire _3069;
    wire [2:0] _3089;
    wire [2:0] _103;
    reg [2:0] _3072;
    wire _3388;
    wire [2:0] _3390;
    wire [2:0] _3394;
    wire [2:0] _3106;
    wire _3102;
    wire _3103;
    wire _3100;
    wire _3104;
    wire [2:0] _3107;
    wire _3097;
    wire _3098;
    wire _3095;
    wire _3094;
    wire _3096;
    wire _3099;
    wire [2:0] _3109;
    wire _3090;
    wire [2:0] _3110;
    wire [2:0] _104;
    reg [2:0] _3093;
    wire _3384;
    wire [2:0] _3386;
    wire [2:0] _3127;
    wire _3123;
    wire _3124;
    wire _3121;
    wire _3125;
    wire [2:0] _3128;
    wire _3118;
    wire _3119;
    wire _3116;
    wire _3115;
    wire _3117;
    wire _3120;
    wire [2:0] _3130;
    wire _3111;
    wire [2:0] _3131;
    wire [2:0] _105;
    reg [2:0] _3114;
    wire _3381;
    wire [2:0] _3383;
    wire [2:0] _3387;
    wire [2:0] _3395;
    wire [2:0] _3411;
    wire _3376;
    wire _3375;
    wire _3377;
    wire _3373;
    wire _3372;
    wire _3374;
    wire _3378;
    wire _3369;
    wire _3368;
    wire _3370;
    wire _3366;
    wire _3365;
    wire _3367;
    wire _3371;
    wire _3379;
    wire [2:0] _3412;
    wire [2:0] _3149;
    wire _3145;
    wire _3146;
    wire _3143;
    wire _3147;
    wire [2:0] _3150;
    wire _3140;
    wire _3141;
    wire _3139;
    wire _3142;
    wire [2:0] _3152;
    wire _3133;
    wire [2:0] _3138;
    wire _3132;
    wire [2:0] _3153;
    wire [2:0] _106;
    reg [2:0] _3136;
    wire _3354;
    wire _3353;
    wire _3355;
    wire [2:0] _3357;
    wire [2:0] _3171;
    wire _3167;
    wire _3168;
    wire _3165;
    wire _3169;
    wire [2:0] _3172;
    wire _3162;
    wire _3163;
    wire _3161;
    wire _3164;
    wire [2:0] _3174;
    wire _3155;
    wire [2:0] _3160;
    wire _3154;
    wire [2:0] _3175;
    wire [2:0] _107;
    reg [2:0] _3158;
    wire _3349;
    wire _3348;
    wire _3350;
    wire [2:0] _3352;
    wire _3358;
    wire [2:0] _3359;
    wire [2:0] _3193;
    wire _3189;
    wire _3190;
    wire _3187;
    wire _3191;
    wire [2:0] _3194;
    wire _3184;
    wire _3185;
    wire _3183;
    wire _3186;
    wire [2:0] _3196;
    wire _3177;
    wire [2:0] _3182;
    wire _3176;
    wire [2:0] _3197;
    wire [2:0] _108;
    reg [2:0] _3180;
    wire _3342;
    wire _3341;
    wire _3343;
    wire [2:0] _3345;
    wire [2:0] _3215;
    wire _3211;
    wire _3212;
    wire _3209;
    wire _3213;
    wire [2:0] _3216;
    wire _3206;
    wire _3207;
    wire _3205;
    wire _3208;
    wire [2:0] _3218;
    wire _3199;
    wire [2:0] _3204;
    wire _3198;
    wire [2:0] _3219;
    wire [2:0] _109;
    reg [2:0] _3202;
    wire _3337;
    wire _3336;
    wire _3338;
    wire [2:0] _3340;
    wire _3346;
    wire [2:0] _3347;
    wire _3360;
    wire [2:0] _3361;
    wire [2:0] _3237;
    wire _3233;
    wire _3234;
    wire _3231;
    wire _3235;
    wire [2:0] _3238;
    wire _3228;
    wire _3229;
    wire _3227;
    wire _3230;
    wire [2:0] _3240;
    wire _3221;
    wire [2:0] _3226;
    wire _3220;
    wire [2:0] _3241;
    wire [2:0] _110;
    reg [2:0] _3224;
    wire _3328;
    wire _3327;
    wire _3329;
    wire [2:0] _3331;
    wire [2:0] _3259;
    wire _3255;
    wire _3256;
    wire _3253;
    wire _3257;
    wire [2:0] _3260;
    wire _3250;
    wire _3251;
    wire _3249;
    wire _3252;
    wire [2:0] _3262;
    wire _3243;
    wire [2:0] _3248;
    wire _3242;
    wire [2:0] _3263;
    wire [2:0] _111;
    reg [2:0] _3246;
    wire _3323;
    wire _3322;
    wire _3324;
    wire [2:0] _3326;
    wire _3332;
    wire [2:0] _3333;
    wire [2:0] _3281;
    wire _3277;
    wire _3278;
    wire _3275;
    wire _3279;
    wire [2:0] _3282;
    wire _3272;
    wire _3273;
    wire _3271;
    wire _3274;
    wire [2:0] _3284;
    wire _3265;
    wire [2:0] _3270;
    wire _3264;
    wire [2:0] _3285;
    wire [2:0] _112;
    reg [2:0] _3268;
    wire _3316;
    wire _3315;
    wire _3317;
    wire [2:0] _3319;
    wire [2:0] _3303;
    wire _3299;
    wire _3300;
    wire _3297;
    wire _3301;
    wire [2:0] _3304;
    wire _3294;
    wire _3295;
    wire _3293;
    wire _3296;
    wire [2:0] _3306;
    wire _3287;
    wire [2:0] _3292;
    wire _3286;
    wire [2:0] _3307;
    wire [2:0] _113;
    reg [2:0] _3290;
    wire _3311;
    wire _3310;
    wire _3312;
    wire [2:0] _3314;
    wire _3320;
    wire [2:0] _3321;
    wire _3334;
    wire [2:0] _3335;
    wire _3362;
    wire [2:0] _3363;
    wire [2:0] _3364;
    wire [2:0] _3413;
    wire [2:0] _3308;
    wire _3414;
    wire [28:0] _3417;
    wire [31:0] _3419;
    wire [47:0] _3423;
    reg [47:0] _3426;
    wire [47:0] _114;
    reg [47:0] _3450;
    wire [2:0] _3443;
    wire [3:0] _3433;
    wire [3:0] _3431;
    wire [3:0] _3434;
    wire _2677;
    wire _2943;
    wire _2944;
    wire _3429;
    wire [3:0] _3435;
    reg [3:0] _3438;
    wire [3:0] _115;
    wire _2934;
    wire _3427;
    wire _117;
    wire _3428;
    wire [2:0] _3444;
    wire [2:0] _118;
    reg [2:0] _3441;
    reg [47:0] _3493;
    wire [4:0] _3705;
    wire _3706;
    wire _3707;
    reg [7:0] _3708;
    wire [4:0] _3699;
    wire _3700;
    wire _3701;
    reg [7:0] _3702;
    wire [4:0] _3693;
    wire _3694;
    wire _3695;
    reg [7:0] _3696;
    wire [4:0] _3687;
    wire _3688;
    wire _3689;
    reg [7:0] _3690;
    wire [4:0] _3681;
    wire _3682;
    wire _3683;
    reg [7:0] _3684;
    wire [4:0] _3675;
    wire _3676;
    wire _3677;
    reg [7:0] _3678;
    wire [4:0] _3669;
    wire _3670;
    wire _3671;
    reg [7:0] _3672;
    wire [4:0] _3663;
    wire _3664;
    wire _3665;
    reg [7:0] _3666;
    wire [4:0] _3657;
    wire _3658;
    wire _3659;
    reg [7:0] _3660;
    wire [4:0] _3651;
    wire _3652;
    wire _3653;
    reg [7:0] _3654;
    wire [4:0] _3645;
    wire _3646;
    wire _3647;
    reg [7:0] _3648;
    wire [4:0] _3639;
    wire _3640;
    wire _3641;
    reg [7:0] _3642;
    wire [4:0] _3633;
    wire _3634;
    wire _3635;
    reg [7:0] _3636;
    wire [4:0] _3627;
    wire _3628;
    wire _3629;
    reg [7:0] _3630;
    wire [4:0] _3621;
    wire _3622;
    wire _3623;
    reg [7:0] _3624;
    wire [4:0] _3615;
    wire _3616;
    wire _3617;
    reg [7:0] _3618;
    wire [4:0] _3609;
    wire _3610;
    wire _3611;
    reg [7:0] _3612;
    wire [4:0] _3603;
    wire _3604;
    wire _3605;
    reg [7:0] _3606;
    wire [4:0] _3597;
    wire _3598;
    wire _3599;
    reg [7:0] _3600;
    wire [4:0] _3591;
    wire _3592;
    wire _3593;
    reg [7:0] _3594;
    wire [4:0] _3585;
    wire _3586;
    wire _3587;
    reg [7:0] _3588;
    wire [4:0] _3579;
    wire _3580;
    wire _3581;
    reg [7:0] _3582;
    wire [4:0] _3573;
    wire _3574;
    wire _3575;
    reg [7:0] _3576;
    wire [4:0] _3567;
    wire _3568;
    wire _3569;
    reg [7:0] _3570;
    wire [4:0] _3561;
    wire _3562;
    wire _3563;
    reg [7:0] _3564;
    wire [4:0] _3555;
    wire _3556;
    wire _3557;
    reg [7:0] _3558;
    wire [4:0] _3549;
    wire _3550;
    wire _3551;
    reg [7:0] _3552;
    wire [4:0] _3543;
    wire _3544;
    wire _3545;
    reg [7:0] _3546;
    wire [4:0] _3537;
    wire _3538;
    wire _3539;
    reg [7:0] _3540;
    wire [4:0] _3531;
    wire _3532;
    wire _3533;
    reg [7:0] _3534;
    wire _3526;
    wire _3527;
    reg [7:0] _3528;
    wire [4:0] _3506;
    wire [4:0] _3507;
    wire [4:0] _3501;
    wire [4:0] _3502;
    wire [4:0] _3508;
    reg [4:0] _3511;
    wire [4:0] _121;
    wire _3520;
    wire _3521;
    reg [7:0] _3522;
    wire [4:0] _3515;
    wire [4:0] _3516;
    wire [4:0] _122;
    reg [4:0] _3505;
    reg [7:0] _3709;
    wire [31:0] _3710;
    wire [31:0] _3711;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3713;
    wire [1:0] _3420;
    wire [1:0] _3422;
    reg [1:0] _3714;
    reg _3717;
    reg [1:0] _3720;
    reg _3723;
    wire _3724;
    wire _3725;
    wire _3726;
    wire [7:0] _3873;
    wire [7:0] _3874;
    wire [7:0] _3748;
    wire [7:0] _3746;
    wire [7:0] _3745;
    wire [7:0] _3744;
    wire [7:0] _3743;
    reg [7:0] _3747;
    wire [7:0] _3749;
    wire [7:0] _3750;
    wire [7:0] _3741;
    wire [7:0] _3742;
    wire [7:0] _3751;
    wire [7:0] _3791;
    wire [7:0] _3792;
    wire [7:0] _3794;
    wire [7:0] _3796;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3875;
    wire [7:0] _139;
    wire [7:0] _6168;
    wire _3870;
    wire _3869;
    wire _3867;
    wire _3868;
    wire _3866;
    wire _3865;
    wire _3864;
    wire [2:0] _3863;
    reg _3871;
    wire _3861;
    wire _3860;
    wire _3858;
    wire _3859;
    wire _3857;
    wire _3856;
    wire _3855;
    wire [2:0] _3854;
    reg _3862;
    wire _3852;
    wire _3851;
    wire _3849;
    wire _3850;
    wire _3848;
    wire _3847;
    wire _3846;
    wire [2:0] _3845;
    reg _3853;
    wire _3843;
    wire _3842;
    wire _3840;
    wire _3841;
    wire _3839;
    wire _3838;
    wire _3837;
    wire [2:0] _3836;
    reg _3844;
    wire _3834;
    wire _3833;
    wire _3831;
    wire _3832;
    wire _3830;
    wire _3829;
    wire _3828;
    wire [2:0] _3827;
    reg _3835;
    wire _3825;
    wire _3824;
    wire _3822;
    wire _3823;
    wire _3821;
    wire _3820;
    wire _3819;
    wire [2:0] _3818;
    reg _3826;
    wire _3816;
    wire _3815;
    wire _3813;
    wire _3814;
    wire _3812;
    wire _3811;
    wire _3810;
    wire [2:0] _3809;
    reg _3817;
    wire _3807;
    wire _3806;
    wire _3804;
    wire _3805;
    wire _3803;
    wire _3802;
    wire [3:0] _6159;
    wire [7:0] _6161;
    wire [5:0] _6155;
    wire [7:0] _6157;
    wire [6:0] _6151;
    wire [7:0] _6153;
    wire _6150;
    wire [7:0] _6154;
    wire _6149;
    wire [7:0] _6158;
    wire _6148;
    wire [7:0] _6162;
    wire [7:0] _6163;
    wire [3:0] _3786;
    wire [7:0] _3788;
    wire [5:0] _3782;
    wire [7:0] _3784;
    wire [6:0] _3778;
    wire [7:0] _3780;
    wire [7:0] _3775;
    wire [7:0] _3774;
    reg [7:0] _3777;
    wire _3767;
    wire [7:0] _3781;
    wire _3766;
    wire [7:0] _3785;
    wire _3765;
    wire [7:0] _3789;
    wire _3752;
    wire f_a_tx_en;
    wire [7:0] _3790;
    wire [7:0] _6146;
    wire [7:0] _6142;
    wire [7:0] _6140;
    wire [7:0] _6139;
    wire [7:0] _6138;
    wire [7:0] _6137;
    reg [7:0] _6141;
    wire [7:0] _6143;
    wire [7:0] _6144;
    wire [7:0] _3739;
    wire [7:0] _3737;
    wire [7:0] _3736;
    wire [7:0] _3735;
    wire [7:0] _3734;
    reg [7:0] _3738;
    wire [7:0] f_a_mask;
    wire [7:0] _6135;
    wire [7:0] _6136;
    wire [7:0] _6145;
    wire [7:0] _6147;
    wire [7:0] _6164;
    wire _3728;
    wire f_drive;
    wire _3730;
    wire [7:0] _6165;
    wire [6:0] _2784;
    wire _2785;
    wire [6:0] _2782;
    wire _2783;
    wire _2786;
    wire [31:0] _141;
    wire [31:0] _6128;
    wire [31:0] _3987;
    wire [30:0] _3985;
    wire [31:0] _3986;
    wire [31:0] _3988;
    wire [30:0] _3982;
    wire [31:0] _3983;
    wire [30:0] _3975;
    wire [31:0] _3976;
    wire [31:0] _3978;
    wire [30:0] _3972;
    wire [31:0] _3973;
    wire [30:0] _3965;
    wire [31:0] _3966;
    wire [31:0] _3968;
    wire [30:0] _3962;
    wire [31:0] _3963;
    wire [30:0] _3955;
    wire [31:0] _3956;
    wire [31:0] _3958;
    wire [30:0] _3952;
    wire [31:0] _3953;
    wire [30:0] _3945;
    wire [31:0] _3946;
    wire [31:0] _3948;
    wire [30:0] _3942;
    wire [31:0] _3943;
    wire [30:0] _3935;
    wire [31:0] _3936;
    wire [31:0] _3938;
    wire [30:0] _3932;
    wire [31:0] _3933;
    wire [30:0] _3925;
    wire [31:0] _3926;
    wire [31:0] _3928;
    wire [30:0] _3922;
    wire [31:0] _3923;
    wire [30:0] _3915;
    wire [31:0] _3916;
    wire [31:0] _3918;
    wire [30:0] _3912;
    wire [31:0] _3913;
    wire [7:0] _3906;
    wire [7:0] _3905;
    wire [7:0] _3904;
    wire [7:0] _3903;
    wire [7:0] _3902;
    wire [7:0] _3901;
    wire [7:0] _3900;
    wire [7:0] _3899;
    wire [7:0] _3898;
    wire [7:0] _3897;
    wire [7:0] _3896;
    wire [7:0] _3895;
    wire [7:0] _3894;
    wire [7:0] _3893;
    wire [7:0] _3892;
    wire [7:0] _3891;
    wire [3:0] _3888;
    wire [3:0] _3890;
    reg [7:0] _3907;
    wire [23:0] _3887;
    wire [31:0] _3908;
    wire _3885;
    wire _3886;
    wire [31:0] _3990;
    wire [31:0] _3883;
    wire [31:0] _3991;
    wire [31:0] _142;
    reg [31:0] _3881;
    wire [31:0] _3909;
    wire _3910;
    wire [31:0] _3919;
    wire _3920;
    wire [31:0] _3929;
    wire _3930;
    wire [31:0] _3939;
    wire _3940;
    wire [31:0] _3949;
    wire _3950;
    wire [31:0] _3959;
    wire _3960;
    wire [31:0] _3969;
    wire _3970;
    wire [31:0] _3979;
    wire _3980;
    wire [31:0] _3989;
    wire [31:0] _6129;
    wire f_sw_match;
    wire _6131;
    wire _6133;
    wire _6122;
    wire _6123;
    wire _6125;
    wire _6127;
    wire [12:0] _3994;
    wire [12:0] _3995;
    wire [12:0] _3993;
    wire [12:0] _3996;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6118;
    wire _145;
    wire _6112;
    wire _6113;
    wire _6114;
    wire _6115;
    wire _6120;
    wire _3877;
    wire [1:0] _6104;
    wire [1:0] _6100;
    wire [1:0] _2910;
    wire _6091;
    wire [1:0] _6093;
    wire _6090;
    wire [1:0] _6095;
    wire _6089;
    wire [1:0] _6097;
    wire [1:0] _6098;
    wire [7:0] _1500;
    wire _1502;
    wire _1493;
    wire [15:0] _1488;
    wire _1489;
    wire _1490;
    wire _1487;
    wire _1491;
    wire _1494;
    wire [3:0] _1484;
    wire _1486;
    wire _1495;
    wire _1482;
    wire _1478;
    wire _1479;
    wire _1476;
    wire _1480;
    wire _1483;
    wire _1474;
    wire [15:0] _1469;
    wire _1470;
    wire _1467;
    wire _1471;
    wire _1465;
    wire _1472;
    wire _1475;
    wire [1:0] _1464;
    reg _1496;
    wire _1463;
    wire _1497;
    wire _1456;
    wire _1455;
    wire _1457;
    wire _1458;
    wire _1459;
    wire [3:0] _1453;
    reg _1460;
    wire _1461;
    wire [15:0] _1448;
    wire _1450;
    wire [16:0] _1443;
    wire [15:0] _1438;
    wire [15:0] _1437;
    wire _1435;
    wire _1436;
    wire [15:0] _1439;
    wire [16:0] _1440;
    wire [16:0] _1441;
    reg [16:0] _1444;
    wire _1445;
    wire _1446;
    wire [15:0] _1430;
    wire _1432;
    wire [13:0] _1422;
    wire [16:0] _1423;
    wire [15:0] _1419;
    wire [15:0] _1418;
    wire _1416;
    wire _1417;
    wire [15:0] _1420;
    wire [16:0] _1421;
    wire [16:0] _1424;
    reg [16:0] _1427;
    wire [16:0] _1414;
    wire _1428;
    wire _1429;
    wire _1433;
    wire _1447;
    wire [1:0] _1356;
    reg [15:0] _1411;
    wire _1413;
    wire _1451;
    wire [7:0] _1405;
    wire _1407;
    wire _1408;
    wire _1404;
    wire _1409;
    wire [7:0] _1398;
    wire [7:0] _1396;
    wire [7:0] _1397;
    wire [7:0] _1399;
    wire _1401;
    wire _1402;
    wire _1410;
    wire _1452;
    wire _1462;
    wire _1498;
    wire _1499;
    wire _1503;
    wire f_fire3;
    wire [7:0] _949;
    wire _951;
    wire _937;
    wire _933;
    wire _934;
    wire _931;
    wire _935;
    wire _938;
    wire [3:0] _928;
    wire _930;
    wire _939;
    wire _923;
    wire _919;
    wire _920;
    wire _917;
    wire _921;
    wire _924;
    wire _915;
    wire [15:0] _910;
    wire _911;
    wire _905;
    wire _912;
    wire _903;
    wire _913;
    wire _916;
    wire [1:0] _902;
    reg _940;
    wire _901;
    wire _941;
    wire _816;
    wire _815;
    wire _817;
    wire _821;
    wire _822;
    wire [3:0] _813;
    reg _893;
    wire _894;
    wire [15:0] _808;
    wire _810;
    wire [15:0] _798;
    wire [15:0] _797;
    wire _795;
    wire _796;
    wire [15:0] _799;
    wire [16:0] _800;
    wire [16:0] _801;
    reg [16:0] _804;
    wire _805;
    wire _806;
    wire [15:0] _790;
    wire _792;
    wire [16:0] _783;
    wire [15:0] _537;
    wire [15:0] _536;
    wire _534;
    wire _535;
    wire [15:0] _538;
    wire [16:0] _539;
    wire [16:0] _784;
    reg [16:0] _787;
    wire [16:0] _527;
    wire _788;
    wire _789;
    wire _793;
    wire _807;
    wire [1:0] _513;
    reg [15:0] _523;
    wire _525;
    wire _811;
    wire [7:0] _507;
    wire _509;
    wire _510;
    wire _493;
    wire _511;
    wire [7:0] _486;
    wire [7:0] _484;
    wire [7:0] _485;
    wire [7:0] _487;
    wire _489;
    wire [127:0] _464;
    wire [2:0] _6074;
    wire [5:0] _1512;
    wire [5:0] _147;
    wire [5:0] _4013;
    wire [5:0] _149;
    wire [5:0] _4000;
    wire [5:0] _150;
    reg [5:0] _3999;
    wire _4003;
    wire [5:0] _4004;
    wire [5:0] _4005;
    wire [5:0] _4014;
    wire _4001;
    wire [5:0] _4015;
    wire [5:0] _4016;
    wire [5:0] _151;
    reg [5:0] _1513;
    wire [5:0] _4009;
    wire [5:0] _4008;
    wire [5:0] _4007;
    wire [5:0] _4006;
    reg [5:0] _4010;
    wire _4011;
    wire _4012;
    wire [2:0] _6070;
    wire _6065;
    wire [2:0] _6067;
    wire [7:0] _2901;
    wire _2903;
    wire _2904;
    wire _2899;
    wire _2900;
    wire f_unexp_now;
    wire _4020;
    wire _4021;
    wire _4023;
    wire _4024;
    wire _4019;
    wire _4017;
    wire _4025;
    wire _152;
    reg _2896;
    wire _2897;
    wire [15:0] _6059;
    wire [15:0] _6055;
    wire [15:0] _6056;
    wire _6052;
    wire _6053;
    wire _6054;
    wire [15:0] _6057;
    wire [2:0] _5937;
    wire [2:0] _5935;
    wire [2:0] _5934;
    wire [2:0] _5933;
    wire [2:0] _5932;
    wire [7:0] _1295;
    wire _1297;
    wire _1288;
    wire _1284;
    wire _1285;
    wire _1282;
    wire _1286;
    wire _1289;
    wire [3:0] _1279;
    wire _1281;
    wire _1290;
    wire _1277;
    wire _1273;
    wire _1274;
    wire _1271;
    wire _1275;
    wire _1278;
    wire _1269;
    wire [15:0] _1264;
    wire _1265;
    wire _1259;
    wire _1266;
    wire _1257;
    wire _1267;
    wire _1270;
    wire [1:0] _1256;
    reg _1291;
    wire _1255;
    wire _1292;
    wire _1248;
    wire _1247;
    wire _1249;
    wire _1250;
    wire _1251;
    wire [3:0] _1245;
    reg _1252;
    wire _1253;
    wire [15:0] _1240;
    wire _1242;
    wire [15:0] _1230;
    wire [15:0] _1229;
    wire _1227;
    wire _1228;
    wire [15:0] _1231;
    wire [16:0] _1232;
    wire [16:0] _1233;
    reg [16:0] _1236;
    wire _1237;
    wire _1238;
    wire [15:0] _1222;
    wire _1224;
    wire [16:0] _1215;
    wire [15:0] _1167;
    wire [15:0] _1166;
    wire _1164;
    wire _1165;
    wire [15:0] _1168;
    wire [16:0] _1169;
    wire [16:0] _1216;
    reg [16:0] _1219;
    wire [16:0] _1162;
    wire _1220;
    wire _1221;
    wire _1225;
    wire _1239;
    wire [1:0] _1158;
    reg [15:0] _1159;
    wire _1161;
    wire _1243;
    wire [7:0] _1152;
    wire _1154;
    wire _1155;
    wire _1151;
    wire _1156;
    wire [7:0] _1145;
    wire [7:0] _1143;
    wire [7:0] _1144;
    wire [7:0] _1146;
    wire _1148;
    wire _1149;
    wire _1157;
    wire _1244;
    wire _1254;
    wire _1293;
    wire _1294;
    wire _1298;
    wire f_fire2;
    wire [1:0] _1302;
    wire [1:0] f_policy;
    wire _983;
    wire f_valid3;
    wire [7:0] _973;
    wire f_valid2;
    wire [7:0] _967;
    wire [7:0] _961;
    wire [7:0] _955;
    wire [7:0] _956;
    wire [7:0] _962;
    wire [7:0] _968;
    wire [7:0] f_relevant;
    wire [7:0] _975;
    wire _977;
    wire _978;
    wire f_amb_now;
    wire _980;
    wire _984;
    wire [7:0] _947;
    wire [7:0] _4030;
    wire [7:0] _4031;
    wire _4027;
    wire [7:0] _4029;
    wire _4026;
    wire [7:0] _4032;
    wire [7:0] _4034;
    wire [7:0] _153;
    reg [7:0] _946;
    wire [7:0] f_multi_eff;
    wire [7:0] _1138;
    wire _1140;
    wire _1131;
    wire _1127;
    wire _1128;
    wire _1125;
    wire _1129;
    wire _1132;
    wire [15:0] _926;
    wire _4039;
    wire _4038;
    wire _4040;
    wire _4037;
    wire _4041;
    wire _4036;
    wire _4042;
    wire [14:0] _4035;
    wire [15:0] _4043;
    wire [15:0] _154;
    reg [15:0] _927;
    wire [3:0] _1122;
    wire _1124;
    wire _1133;
    wire _1120;
    wire _1116;
    wire _1117;
    wire _1114;
    wire _1118;
    wire _1121;
    wire _1112;
    wire [15:0] _1107;
    wire _1108;
    wire _1102;
    wire _1109;
    wire _1100;
    wire _1110;
    wire _1113;
    wire [1:0] _1099;
    reg _1134;
    wire [1:0] _156;
    wire [1:0] _4044;
    wire [1:0] _157;
    reg [1:0] _898;
    wire _900;
    wire _1098;
    wire _1135;
    wire _4048;
    wire _4046;
    wire _4049;
    wire _4051;
    wire _4053;
    wire _158;
    reg _892;
    wire [7:0] _4551;
    wire _4552;
    wire [7:0] _4517;
    wire [7:0] _4518;
    wire [15:0] _4519;
    wire [15:0] _4513;
    wire [14:0] _4511;
    wire [15:0] _4512;
    wire [15:0] _4514;
    wire [14:0] _4508;
    wire [15:0] _4509;
    wire [14:0] _4501;
    wire [15:0] _4502;
    wire [15:0] _4504;
    wire [14:0] _4498;
    wire [15:0] _4499;
    wire [14:0] _4491;
    wire [15:0] _4492;
    wire [15:0] _4494;
    wire [14:0] _4488;
    wire [15:0] _4489;
    wire [14:0] _4481;
    wire [15:0] _4482;
    wire [15:0] _4484;
    wire [14:0] _4478;
    wire [15:0] _4479;
    wire [14:0] _4471;
    wire [15:0] _4472;
    wire [15:0] _4474;
    wire [14:0] _4468;
    wire [15:0] _4469;
    wire [14:0] _4461;
    wire [15:0] _4462;
    wire [15:0] _4464;
    wire [14:0] _4458;
    wire [15:0] _4459;
    wire [14:0] _4451;
    wire [15:0] _4452;
    wire [15:0] _4454;
    wire [14:0] _4448;
    wire [15:0] _4449;
    wire [14:0] _4441;
    wire [15:0] _4442;
    wire [15:0] _4444;
    wire [14:0] _4438;
    wire [15:0] _4439;
    wire [15:0] _4434;
    wire [15:0] _4435;
    wire _4436;
    wire [15:0] _4445;
    wire _4446;
    wire [15:0] _4455;
    wire _4456;
    wire [15:0] _4465;
    wire _4466;
    wire [15:0] _4475;
    wire _4476;
    wire [15:0] _4485;
    wire _4486;
    wire [15:0] _4495;
    wire _4496;
    wire [15:0] _4505;
    wire _4506;
    wire [15:0] _4515;
    wire [7:0] _4429;
    wire [6:0] _4426;
    wire [7:0] _4428;
    wire [7:0] _4430;
    wire [6:0] _4423;
    wire [7:0] _4425;
    wire [6:0] _4416;
    wire [7:0] _4418;
    wire [7:0] _4420;
    wire [6:0] _4413;
    wire [7:0] _4415;
    wire [6:0] _4406;
    wire [7:0] _4408;
    wire [7:0] _4410;
    wire [6:0] _4403;
    wire [7:0] _4405;
    wire [6:0] _4396;
    wire [7:0] _4398;
    wire [7:0] _4400;
    wire [6:0] _4393;
    wire [7:0] _4395;
    wire [6:0] _4386;
    wire [7:0] _4388;
    wire [7:0] _4390;
    wire [6:0] _4383;
    wire [7:0] _4385;
    wire [6:0] _4376;
    wire [7:0] _4378;
    wire [7:0] _4380;
    wire [6:0] _4373;
    wire [7:0] _4375;
    wire [6:0] _4366;
    wire [7:0] _4368;
    wire [7:0] _4370;
    wire [6:0] _4363;
    wire [7:0] _4365;
    wire [6:0] _4356;
    wire [7:0] _4358;
    wire [7:0] _4360;
    wire [6:0] _4353;
    wire [7:0] _4355;
    reg [7:0] _4349;
    wire _4075;
    wire [7:0] _4350;
    wire [7:0] _4074;
    wire [7:0] _4351;
    wire _4352;
    wire [7:0] _4361;
    wire _4362;
    wire [7:0] _4371;
    wire _4372;
    wire [7:0] _4381;
    wire _4382;
    wire [7:0] _4391;
    wire _4392;
    wire [7:0] _4401;
    wire _4402;
    wire [7:0] _4411;
    wire _4412;
    wire [7:0] _4421;
    wire _4422;
    wire [7:0] _4431;
    wire [15:0] _4432;
    wire _4068;
    wire [15:0] _4071;
    wire _4523;
    wire [15:0] _4525;
    wire [15:0] _4521;
    wire [15:0] _4526;
    wire [15:0] _159;
    reg [15:0] _2391;
    wire _4542;
    wire _4538;
    wire _4536;
    wire _4537;
    wire _4539;
    wire _4534;
    wire _4540;
    wire _4544;
    wire _4546;
    wire _160;
    reg _4066;
    wire [15:0] _4072;
    reg [15:0] _4520;
    wire _4550;
    wire _4548;
    wire _4553;
    wire _4059;
    reg _4062;
    wire _4058;
    wire _4063;
    wire _4554;
    wire [1:0] _4054;
    wire _4056;
    wire _4057;
    wire _4556;
    wire _161;
    reg _888;
    wire [15:0] _4563;
    wire [15:0] _4564;
    wire _4566;
    wire _4557;
    wire _4567;
    wire _4569;
    wire _4570;
    wire _4571;
    wire _4572;
    wire _4574;
    wire _4576;
    wire _162;
    reg _885;
    wire [2:0] _164;
    wire [1:0] _879;
    wire _881;
    wire _882;
    wire _889;
    wire [15:0] _166;
    wire [15:0] _168;
    wire [15:0] _4614;
    wire [15:0] _4615;
    wire [15:0] _4616;
    wire _4618;
    wire _4589;
    wire _4590;
    wire _4592;
    wire _4593;
    wire _4594;
    wire _4595;
    wire _4597;
    wire _169;
    reg g_crc_bad;
    wire _4591;
    wire _4608;
    wire [5:0] _4606;
    wire _4607;
    wire _4609;
    wire _4610;
    wire _4611;
    wire _4612;
    wire _4613;
    wire _4601;
    wire _4599;
    wire _4598;
    wire _4600;
    wire _4602;
    wire _170;
    reg g_resid_chk;
    wire _4619;
    wire _4621;
    wire _4623;
    wire _171;
    reg _878;
    wire _4627;
    wire _4625;
    wire _4628;
    wire _4630;
    wire _4632;
    wire _172;
    reg _870;
    wire [15:0] _4639;
    wire [15:0] _4640;
    wire _4642;
    wire _4633;
    wire _4643;
    wire _4645;
    wire _4646;
    wire _4647;
    wire _4648;
    wire _4650;
    wire _4652;
    wire _173;
    reg _867;
    wire [15:0] _175;
    wire [15:0] _177;
    wire [15:0] _4690;
    wire [15:0] _4691;
    wire [15:0] _4692;
    wire _4694;
    wire _4665;
    wire _4666;
    wire _4668;
    wire _4669;
    wire _4670;
    wire _4671;
    wire _4673;
    wire _178;
    reg g_crc_bad_0;
    wire _4667;
    wire _4684;
    wire _4683;
    wire _4685;
    wire _4686;
    wire _4687;
    wire _4688;
    wire _4689;
    wire _4677;
    wire _4675;
    wire _4674;
    wire _4676;
    wire _4678;
    wire _179;
    reg g_resid_chk_0;
    wire _4695;
    wire _4697;
    wire _4699;
    wire _180;
    reg _864;
    wire [6:0] _182;
    wire [6:0] _855;
    wire _856;
    wire _853;
    wire _851;
    wire _849;
    wire _847;
    wire _845;
    wire _843;
    wire _841;
    wire _840;
    wire _842;
    wire _844;
    wire _846;
    wire _848;
    wire _850;
    wire _852;
    wire f_flag6;
    wire [5:0] _838;
    wire [5:0] _4737;
    wire [5:0] _4735;
    wire [5:0] _4738;
    wire [5:0] _4731;
    wire [5:0] _4732;
    wire _4727;
    wire _4721;
    wire _4722;
    wire _4710;
    wire _4709;
    wire _4711;
    wire _4704;
    wire _4705;
    wire _4712;
    wire _4701;
    wire _4700;
    wire _4702;
    wire _4703;
    wire _4714;
    wire _183;
    reg _4708;
    wire _4723;
    wire _4720;
    wire _4724;
    wire _4717;
    wire _4718;
    wire _4529;
    wire _4527;
    wire _4528;
    wire _4530;
    reg _4533;
    wire _4715;
    wire _4716;
    wire _4719;
    wire _4725;
    wire _184;
    wire _4728;
    wire _4726;
    wire _4729;
    wire [5:0] _4740;
    reg [5:0] _4743;
    wire [5:0] f_rx_rc;
    wire _3495;
    wire _3512;
    wire _187;
    wire _3513;
    wire _3498;
    wire _3496;
    wire _4750;
    wire _4746;
    wire _4744;
    wire _4745;
    wire _4747;
    wire _4751;
    wire f_rx_push;
    wire _3497;
    wire _3499;
    wire _4733;
    wire [5:0] _4739;
    wire [5:0] _4752;
    reg [5:0] _4755;
    wire [5:0] f_rx_used;
    wire _839;
    wire _835;
    wire [6:0] _4775;
    wire [7:0] _4776;
    wire [3:0] _4771;
    wire [7:0] _4772;
    wire [5:0] _4768;
    wire [7:0] _4769;
    wire [6:0] _4765;
    wire [7:0] _4766;
    wire [1:0] _3771;
    wire _3769;
    wire [1:0] _3772;
    reg [7:0] _4774;
    wire [7:0] _4777;
    wire _4763;
    wire _4762;
    wire _4761;
    wire _4760;
    wire _4759;
    wire _4758;
    wire _4757;
    wire _4756;
    wire [7:0] _4764;
    wire [7:0] _4346;
    reg [7:0] _4778;
    wire [7:0] _4779;
    wire [7:0] _190;
    reg [7:0] f_tx_sr;
    wire _831;
    wire [7:0] _192;
    wire [7:0] _4790;
    wire [7:0] _194;
    wire _196;
    wire [7:0] _4791;
    wire [7:0] _4788;
    wire [1:0] _4785;
    wire [1:0] _4783;
    wire [1:0] _4782;
    wire [1:0] _4781;
    wire [1:0] _4780;
    reg [1:0] _4784;
    wire [1:0] _4786;
    reg [7:0] _4792;
    wire [7:0] _4793;
    wire [7:0] _197;
    reg [7:0] _825;
    wire _827;
    wire f_tx_head_mark;
    wire [5:0] _5916;
    wire [5:0] _5914;
    wire [5:0] _5917;
    wire _2549;
    wire _4148;
    wire _4145;
    wire _199;
    wire _4146;
    wire _2545;
    wire _2546;
    wire _2177;
    wire [2:0] _2171;
    wire _2166;
    wire g_tx_bit;
    wire _2167;
    wire _2168;
    wire _2169;
    wire [2:0] _2172;
    wire _2174;
    wire _2175;
    wire _2140;
    wire _2176;
    wire _2178;
    reg _2181;
    wire _2133;
    wire [5:0] _2124;
    wire _2125;
    wire _2126;
    wire [9:0] _2120;
    wire _2122;
    wire _2123;
    wire _2127;
    wire _5903;
    wire _5904;
    wire _5905;
    wire [1:0] _5908;
    wire _5896;
    wire _5897;
    wire _5898;
    wire _5899;
    wire [1:0] _5901;
    wire [2:0] _5882;
    wire [2:0] _5879;
    wire _5875;
    wire _5873;
    wire _5874;
    wire _5876;
    wire [2:0] _5880;
    wire _5871;
    wire [2:0] _5883;
    wire _5884;
    wire [2:0] _5865;
    wire _5861;
    wire _5859;
    wire _5860;
    wire _5862;
    wire [2:0] _5866;
    wire _5857;
    wire [2:0] _5868;
    wire _5869;
    wire _5885;
    wire _5886;
    wire _5887;
    wire _5853;
    wire _5851;
    wire _5854;
    wire [15:0] _5846;
    wire _5847;
    wire _5844;
    wire _5848;
    wire _5842;
    wire _5843;
    wire _5849;
    wire _5855;
    wire _5888;
    wire [1:0] _5890;
    wire [1:0] _5892;
    wire [1:0] _5838;
    wire _5832;
    wire [1:0] _5834;
    wire [1:0] _5836;
    wire [1:0] _5839;
    wire _4824;
    wire _4825;
    wire _200;
    reg _4796;
    wire _4837;
    wire _4835;
    wire _4836;
    reg _4838;
    wire _4839;
    wire _4840;
    wire _4832;
    wire _4829;
    wire _4826;
    wire _4827;
    wire _4830;
    wire _4831;
    wire _4833;
    wire _4841;
    wire _4843;
    wire _4845;
    wire _4847;
    wire _4849;
    wire _201;
    reg f_lane0_out;
    wire _2437;
    wire _2438;
    wire _2072;
    wire _2069;
    wire [13:0] _2060;
    wire [15:0] _2061;
    wire [14:0] _2057;
    wire [15:0] _2058;
    wire [15:0] _2062;
    wire [14:0] _2054;
    wire [15:0] _2055;
    wire _2052;
    wire [15:0] _2063;
    reg [15:0] _2066;
    wire _2067;
    wire _2051;
    wire _2068;
    wire _2043;
    wire [17:0] _2020;
    wire [18:0] _2016;
    wire [18:0] _2014;
    reg [18:0] _2017;
    wire _2018;
    wire _2019;
    wire [18:0] _2021;
    wire [17:0] _2012;
    wire _2010;
    wire _2011;
    wire [18:0] _2013;
    wire _2022;
    wire [17:0] _2007;
    wire _2002;
    wire _2001;
    wire _2003;
    wire [16:0] _1997;
    wire _1990;
    wire [1:0] _1991;
    wire [3:0] _1992;
    wire [7:0] _1993;
    wire [15:0] _1994;
    wire [16:0] _1995;
    wire [16:0] _1988;
    wire [16:0] _1996;
    wire _1981;
    wire _5824;
    wire _5821;
    wire _5822;
    wire _5823;
    wire _2046;
    wire _2047;
    wire [15:0] _1987;
    wire [15:0] _5807;
    wire [15:0] _5808;
    wire [15:0] _5809;
    wire [15:0] _5811;
    wire [15:0] _5813;
    wire _4881;
    wire [16:0] _4873;
    reg [16:0] _4876;
    wire [16:0] _4868;
    wire [16:0] _4867;
    wire [16:0] _4869;
    reg [16:0] _4872;
    wire [7:0] _203;
    wire [8:0] _4885;
    wire [7:0] _4887;
    wire [7:0] _4888;
    wire [7:0] _4889;
    wire [7:0] _4891;
    wire [7:0] _204;
    reg [7:0] _4858;
    wire [8:0] _4884;
    wire [8:0] _4886;
    wire _4892;
    wire _4893;
    wire _4894;
    wire _4896;
    wire _205;
    reg g_extra;
    wire [16:0] _4877;
    wire [16:0] _4863;
    wire _4878;
    wire _4861;
    wire _4860;
    wire _4862;
    wire _4879;
    wire _4882;
    wire _4859;
    wire _4883;
    wire [15:0] _5815;
    wire _4854;
    wire _5804;
    wire _5797;
    wire _2731;
    wire _2724;
    wire [2:0] _207;
    wire [2:0] _5786;
    wire [2:0] _5787;
    wire [2:0] _5782;
    wire _5778;
    wire _5776;
    wire _5777;
    wire _5779;
    wire [2:0] _5783;
    wire _5774;
    wire [2:0] _5788;
    wire [2:0] _5789;
    wire [2:0] _5768;
    wire [2:0] _5769;
    wire [2:0] _5764;
    wire _5760;
    wire _5758;
    wire _5759;
    wire _5761;
    wire [2:0] _5765;
    wire _5756;
    wire [2:0] _5770;
    wire [7:0] _4912;
    wire [7:0] _4913;
    wire [7:0] _208;
    reg [7:0] g_lim;
    wire [15:0] _2116;
    wire [15:0] _210;
    wire [14:0] _4637;
    wire [15:0] _4638;
    wire [15:0] _4914;
    wire [15:0] _4915;
    wire [15:0] _4916;
    wire [15:0] _4918;
    wire [15:0] _211;
    reg [15:0] g_sr;
    wire [3:0] _4904;
    wire [3:0] _213;
    wire _4905;
    wire [3:0] _4906;
    wire [7:0] _4908;
    wire [5:0] _215;
    wire [7:0] _4902;
    wire [7:0] _4909;
    wire [15:0] _4910;
    wire _4911;
    wire _4939;
    wire [5:0] _4925;
    wire _4926;
    wire [9:0] _4921;
    wire _4923;
    wire _4919;
    wire _217;
    wire _4920;
    wire _4924;
    wire _4927;
    wire _4929;
    wire _4930;
    wire _4931;
    wire _4932;
    wire _4933;
    wire _4935;
    wire _4937;
    wire _218;
    reg g_len_cap;
    wire _4940;
    wire _4942;
    wire _219;
    reg g_len_known;
    wire [15:0] _2117;
    wire [15:0] _5748;
    wire [15:0] _5749;
    wire [15:0] _5750;
    wire _5723;
    wire _4820;
    wire _4819;
    wire _4818;
    wire _4817;
    wire _4816;
    wire _4815;
    wire _4814;
    wire _4810;
    wire _4809;
    wire _4808;
    wire _4807;
    wire _4806;
    wire _4805;
    wire _4804;
    wire [7:0] _4946;
    wire [7:0] _220;
    reg [7:0] _4945;
    wire [7:0] _221;
    wire _4340;
    wire _4341;
    wire [8:0] _4338;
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
    wire _4244;
    wire _4245;
    reg [8:0] _4246;
    wire _4238;
    wire _4239;
    reg [8:0] _4240;
    wire _4232;
    wire _4233;
    reg [8:0] _4234;
    wire _4226;
    wire _4227;
    reg [8:0] _4228;
    wire _4220;
    wire _4221;
    reg [8:0] _4222;
    wire _4214;
    wire _4215;
    reg [8:0] _4216;
    wire _4208;
    wire _4209;
    reg [8:0] _4210;
    wire _4202;
    wire _4203;
    reg [8:0] _4204;
    wire _4196;
    wire _4197;
    reg [8:0] _4198;
    wire _4190;
    wire _4191;
    reg [8:0] _4192;
    wire _4184;
    wire _4185;
    reg [8:0] _4186;
    wire _4178;
    wire _4179;
    reg [8:0] _4180;
    wire _4172;
    wire _4173;
    reg [8:0] _4174;
    wire _4166;
    wire _4167;
    reg [8:0] _4168;
    wire _4160;
    wire _4161;
    reg [8:0] _4162;
    wire [4:0] _4948;
    wire [4:0] _4949;
    wire [4:0] _222;
    reg [4:0] _4152;
    wire _4154;
    wire _4155;
    wire [7:0] _4957;
    wire [7:0] _4955;
    wire [7:0] _4958;
    wire [7:0] _223;
    reg [7:0] _4954;
    wire [7:0] _5079;
    wire [7:0] _4966;
    wire [7:0] _4964;
    wire [7:0] _4967;
    wire [7:0] _4968;
    wire [7:0] _224;
    reg [7:0] _4963;
    wire _4128;
    wire [7:0] _4130;
    wire _4126;
    wire [7:0] _4127;
    wire [7:0] _4131;
    wire [1:0] _4121;
    wire [7:0] _4123;
    wire [1:0] _4119;
    wire [7:0] _4120;
    wire [7:0] _4124;
    wire [2:0] _4114;
    wire [7:0] _4116;
    wire [2:0] _4112;
    wire [7:0] _4113;
    wire [7:0] _4117;
    wire [3:0] _4107;
    wire [7:0] _4109;
    wire [3:0] _4105;
    wire [7:0] _4106;
    wire [7:0] _4110;
    wire [4:0] _4100;
    wire [7:0] _4102;
    wire [4:0] _4098;
    wire [7:0] _4099;
    wire [7:0] _4103;
    wire [5:0] _4093;
    wire [7:0] _4095;
    wire [5:0] _4091;
    wire [7:0] _4092;
    wire [7:0] _4096;
    wire [6:0] _4086;
    wire [7:0] _4088;
    wire [6:0] _4084;
    wire [7:0] _4085;
    wire [7:0] _4089;
    wire _4972;
    wire _4974;
    wire _4970;
    wire _4976;
    wire _4977;
    wire _225;
    reg f_rx_msb;
    wire [7:0] _4082;
    wire [2:0] _4077;
    wire [2:0] _4078;
    reg [7:0] _4132;
    wire [3:0] _5036;
    wire [3:0] _5035;
    wire [7:0] _5037;
    wire [1:0] _5033;
    wire [5:0] _5032;
    wire [7:0] _5034;
    wire _5030;
    wire [6:0] _5029;
    wire [7:0] _5031;
    reg [7:0] _5038;
    wire [3:0] _5026;
    wire [3:0] _5025;
    wire [7:0] _5027;
    wire [5:0] _5023;
    wire [1:0] _5022;
    wire [7:0] _5024;
    wire [6:0] _5020;
    reg [7:0] _5017;
    wire [3:0] _5010;
    wire [7:0] _5011;
    wire [5:0] _5006;
    wire [7:0] _5007;
    wire [6:0] _5002;
    wire [7:0] _5003;
    wire _5000;
    wire [7:0] _5004;
    wire _4999;
    wire [7:0] _5008;
    wire _4998;
    wire [7:0] _5012;
    wire [7:0] _5018;
    wire _5019;
    wire [7:0] _5021;
    reg [7:0] _5028;
    reg [7:0] _5039;
    wire [7:0] _5040;
    wire [7:0] _226;
    reg [7:0] f_rx_sr;
    wire [7:0] _4133;
    reg [7:0] f_eng_d;
    wire _4965;
    wire _5069;
    wire _4959;
    wire _4960;
    wire _5067;
    wire [3:0] _5056;
    wire [1:0] _4995;
    wire [4:0] _228;
    wire [2:0] _4992;
    wire [2:0] _4991;
    wire _4993;
    wire [1:0] _4996;
    wire [4:0] _4985;
    wire [4:0] _4984;
    wire [4:0] _4983;
    wire [4:0] _4982;
    wire [4:0] _4981;
    wire [4:0] _4980;
    wire [4:0] _4979;
    wire [39:0] _230;
    wire [4:0] _4978;
    reg [4:0] _4986;
    wire [1:0] _4987;
    wire _4989;
    wire _4990;
    wire [1:0] _4997;
    reg [4:0] _5053;
    wire [4:0] _5048;
    wire [4:0] _5054;
    wire _5055;
    wire [3:0] _5058;
    wire _5044;
    wire [3:0] _5046;
    wire _5042;
    wire [3:0] _5059;
    wire _5041;
    wire [3:0] _5060;
    wire [3:0] _5061;
    wire [3:0] _231;
    reg [3:0] f_rx_n;
    wire _2646;
    wire _2647;
    wire [2:0] _2637;
    wire [2:0] _2636;
    wire [2:0] _2635;
    wire [2:0] _2634;
    reg [2:0] f_w_rx_pin;
    wire _2639;
    wire _2633;
    wire f_partial;
    wire _2641;
    wire _2648;
    wire [1:0] _2626;
    wire [1:0] _2625;
    wire [1:0] _2624;
    wire [1:0] _2623;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2631;
    wire _2632;
    wire _2649;
    reg f_eng_push;
    wire _2658;
    wire _2655;
    wire _2656;
    wire _2654;
    wire _2657;
    wire _2659;
    wire _5070;
    wire _233;
    reg _5064;
    wire _234;
    wire _5065;
    wire _235;
    wire _5072;
    wire _236;
    reg f_eng_wait;
    wire [7:0] _5078;
    wire _4956;
    wire _5076;
    wire _2580;
    wire _2581;
    wire _2582;
    wire _4950;
    wire _4951;
    wire _5074;
    wire _5077;
    wire _237;
    reg _2579;
    wire _2585;
    wire _2584;
    wire _2586;
    wire [7:0] _5080;
    wire [7:0] _5081;
    wire [7:0] _238;
    wire [7:0] _239;
    wire [8:0] _4141;
    wire [7:0] _241;
    wire _243;
    wire [8:0] _4140;
    wire [8:0] _4142;
    reg [8:0] _4156;
    wire [4:0] _5628;
    wire _5625;
    wire _2749;
    wire _2750;
    wire _2751;
    wire _2747;
    wire _1834;
    wire _5614;
    wire _5615;
    wire _5616;
    wire [1:0] _5619;
    wire _5607;
    wire _5608;
    wire _5609;
    wire _5610;
    wire [1:0] _5612;
    wire [2:0] _5593;
    wire [2:0] _5590;
    wire _5586;
    wire _5584;
    wire _5585;
    wire _5587;
    wire [2:0] _5591;
    wire _5582;
    wire [2:0] _5594;
    wire _5595;
    wire [2:0] _5576;
    wire _5572;
    wire _5570;
    wire _5571;
    wire _5573;
    wire [2:0] _5577;
    wire _5568;
    wire [2:0] _5579;
    wire _5580;
    wire _5596;
    wire _5597;
    wire _5598;
    wire _5564;
    wire _5562;
    wire _5565;
    wire [15:0] _5557;
    wire _5558;
    wire _5555;
    wire _5559;
    wire _5553;
    wire _5554;
    wire _5560;
    wire _5566;
    wire _5599;
    wire [1:0] _5601;
    wire [1:0] _5603;
    wire [1:0] _5549;
    wire _5543;
    wire [1:0] _5545;
    wire [1:0] _5547;
    wire [1:0] _5550;
    wire _5112;
    wire _5113;
    wire _244;
    reg _5084;
    wire _5125;
    wire _5123;
    wire _5124;
    reg _5126;
    wire _5127;
    wire _5128;
    wire _1840;
    wire _1837;
    wire _1836;
    wire _1838;
    wire _1841;
    wire _1842;
    wire _1843;
    wire _5120;
    wire _5117;
    wire _5114;
    wire _5115;
    wire _5118;
    wire _5119;
    wire _5121;
    wire _5129;
    wire _5131;
    wire _5133;
    wire _5135;
    wire _5137;
    wire _245;
    reg f_lane1_out;
    wire _2498;
    wire _2499;
    wire _2492;
    wire _2493;
    wire _2489;
    wire _247;
    wire _2486;
    wire _2487;
    wire _2488;
    wire _2490;
    wire _2494;
    wire _2495;
    wire _2500;
    wire [1:0] _5552;
    wire _1779;
    wire _1780;
    reg _1776;
    wire _1777;
    wire _1769;
    wire _1768;
    wire _1767;
    wire _1766;
    wire _1765;
    wire _1764;
    wire _1763;
    wire _1762;
    wire [2:0] _249;
    reg _1770;
    reg _1773;
    wire _1778;
    wire _251;
    wire _1781;
    wire _1760;
    wire _1757;
    wire [13:0] _1748;
    wire [15:0] _1749;
    wire [14:0] _1745;
    wire [15:0] _1746;
    wire [15:0] _1750;
    wire [14:0] _1742;
    wire [15:0] _1743;
    wire _1740;
    wire [15:0] _1751;
    reg [15:0] _1754;
    wire _1755;
    wire _1739;
    wire _1756;
    wire _1731;
    wire [17:0] _1708;
    wire [18:0] _1702;
    reg [18:0] _1705;
    wire _1706;
    wire _1707;
    wire [18:0] _1709;
    wire [17:0] _1700;
    wire _1698;
    wire _1699;
    wire [18:0] _1701;
    wire _1710;
    wire [17:0] _1695;
    wire _1690;
    wire _1689;
    wire _1691;
    wire [16:0] _1685;
    wire _1678;
    wire [1:0] _1679;
    wire [3:0] _1680;
    wire [7:0] _1681;
    wire [15:0] _1682;
    wire [16:0] _1683;
    wire [16:0] _1676;
    wire [16:0] _1684;
    wire _1669;
    wire _5539;
    wire _5536;
    wire _5537;
    wire _5538;
    wire _1734;
    wire _1735;
    wire [15:0] _1675;
    wire [15:0] _5522;
    wire [15:0] _5523;
    wire [15:0] _5524;
    wire [15:0] _5526;
    wire [15:0] _5528;
    wire _5169;
    wire [16:0] _5161;
    reg [16:0] _5164;
    wire [16:0] _5155;
    wire [16:0] _5157;
    reg [16:0] _5160;
    wire [7:0] _253;
    wire [8:0] _5173;
    wire [7:0] _5175;
    wire [7:0] _5176;
    wire [7:0] _5177;
    wire [7:0] _5179;
    wire [7:0] _254;
    reg [7:0] _5146;
    wire [8:0] _5172;
    wire [8:0] _5174;
    wire _5180;
    wire _5181;
    wire _5182;
    wire _5184;
    wire _255;
    reg g_extra_0;
    wire [16:0] _5165;
    wire [16:0] _5151;
    wire _5166;
    wire _1737;
    wire _1738;
    wire _5149;
    wire _5148;
    wire _5150;
    wire _5167;
    wire _5170;
    wire _5147;
    wire _5171;
    wire [15:0] _5530;
    wire _5142;
    wire _5519;
    wire _2357;
    wire _2333;
    wire _2334;
    wire _5499;
    wire _5446;
    wire _1894;
    wire f_pkt_wr1;
    wire _1876;
    wire _1896;
    wire _1871;
    wire _1865;
    wire [2:0] _1859;
    wire _1854;
    wire g_tx_bit_0;
    wire _1855;
    wire _1856;
    wire _1857;
    wire [2:0] _1860;
    wire _1862;
    wire _1863;
    wire _1828;
    wire _1864;
    wire _1866;
    reg _1869;
    wire _1821;
    wire [5:0] _1812;
    wire _1813;
    wire _1814;
    wire [9:0] _1808;
    wire _1810;
    wire _1811;
    wire _1815;
    wire [2:0] _257;
    wire [2:0] _5438;
    wire [2:0] _5439;
    wire [2:0] _5434;
    wire _5430;
    wire _5428;
    wire _5429;
    wire _5431;
    wire [2:0] _5435;
    wire _5426;
    wire [2:0] _5440;
    wire [2:0] _5441;
    wire [2:0] _5420;
    wire [2:0] _5421;
    wire [2:0] _5416;
    wire _5412;
    wire _5410;
    wire _5411;
    wire _5413;
    wire [2:0] _5417;
    wire _5408;
    wire [2:0] _5422;
    wire [7:0] _5200;
    wire [7:0] _5201;
    wire [7:0] _258;
    reg [7:0] g_lim_0;
    wire [15:0] _1804;
    wire [15:0] _260;
    wire [14:0] _4561;
    wire [15:0] _4562;
    wire [15:0] _5202;
    wire [15:0] _5203;
    wire [15:0] _5204;
    wire [15:0] _5206;
    wire [15:0] _261;
    reg [15:0] g_sr_0;
    wire [3:0] _5192;
    wire [3:0] _263;
    wire _5193;
    wire [3:0] _5194;
    wire [7:0] _5196;
    wire [5:0] _265;
    wire [7:0] _5190;
    wire [7:0] _5197;
    wire [15:0] _5198;
    wire _5199;
    wire _5227;
    wire [5:0] _5213;
    wire _5214;
    wire [9:0] _5209;
    wire _5211;
    wire _5207;
    wire _267;
    wire _5208;
    wire _5212;
    wire _5215;
    wire _5217;
    wire _5218;
    wire _5219;
    wire _5220;
    wire _5221;
    wire _5223;
    wire _5225;
    wire _268;
    reg g_len_cap_0;
    wire _5228;
    wire _5230;
    wire _269;
    reg g_len_known_0;
    wire [15:0] _1805;
    wire [15:0] _5400;
    wire [15:0] _5401;
    wire [15:0] _5402;
    wire _5375;
    wire _5108;
    wire _5107;
    wire _5106;
    wire _5105;
    wire _5104;
    wire _5103;
    wire _5102;
    wire _5098;
    wire _5097;
    wire _5096;
    wire _5095;
    wire _5094;
    wire _5093;
    wire _5092;
    wire [7:0] _2417;
    wire [7:0] _2416;
    wire [7:0] _2415;
    wire [7:0] _2414;
    wire [7:0] _2413;
    wire [7:0] _2412;
    wire [7:0] _2411;
    wire [7:0] _2410;
    wire [7:0] _2409;
    wire [7:0] _2408;
    wire [7:0] _2407;
    wire [7:0] _2406;
    wire [7:0] _2405;
    wire [7:0] _2404;
    wire [7:0] _2403;
    wire [7:0] _2402;
    reg [11:0] _2221;
    wire [11:0] _2375;
    wire [11:0] _5231;
    wire [11:0] _5232;
    wire [11:0] _270;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2376;
    wire [11:0] _2372;
    wire [11:0] _5233;
    wire [11:0] _5234;
    wire [11:0] _271;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2373;
    wire _1595;
    wire [11:0] _273;
    wire [12:0] _1583;
    wire _1589;
    wire _1590;
    wire _5238;
    wire _5239;
    wire _274;
    reg _2395;
    wire _5266;
    wire _5267;
    wire _276;
    wire _5240;
    wire _277;
    reg _5237;
    wire _5263;
    wire _1908;
    wire _1909;
    wire [12:0] _1903;
    wire [11:0] _279;
    wire [12:0] _1902;
    wire [12:0] f_pkt_addr1;
    wire _1905;
    wire _1906;
    wire [11:0] _281;
    wire [11:0] _5247;
    wire [11:0] _5248;
    wire [11:0] _5245;
    wire _5243;
    wire [11:0] _5246;
    wire [11:0] _5249;
    wire [11:0] _5251;
    wire [11:0] _282;
    reg [11:0] _1900;
    wire _1901;
    wire _1907;
    wire _1910;
    wire _2352;
    wire _2347;
    wire _2342;
    wire _5259;
    wire _5261;
    wire _283;
    reg _2340;
    wire _2336;
    wire _2337;
    wire _2341;
    wire _2343;
    wire _2348;
    wire _2353;
    wire f_pkt_tx_req1;
    wire _2363;
    wire _2364;
    wire _2360;
    wire _2361;
    wire _2362;
    wire _2365;
    wire f_pkt_gh;
    wire _5264;
    wire _5268;
    wire _5270;
    wire _5272;
    wire _5274;
    wire _284;
    reg _2368;
    wire _5275;
    wire _285;
    wire _1591;
    wire _1592;
    wire _1593;
    wire _287;
    wire _1594;
    wire _1596;
    wire [11:0] _5276;
    wire [11:0] _288;
    reg [11:0] _2220;
    wire [11:0] _2374;
    wire [11:0] _2377;
    wire [11:0] _2378;
    wire [3:0] _5277;
    wire [3:0] _289;
    reg [3:0] _2401;
    reg [7:0] _2418;
    wire [7:0] _5281;
    wire [7:0] _290;
    reg [7:0] _5280;
    wire [7:0] _291;
    wire _5085;
    wire _5086;
    wire [7:0] _5087;
    wire _292;
    wire _2745;
    wire _2743;
    wire _2744;
    wire _2746;
    wire [7:0] _5089;
    wire [6:0] _5288;
    wire [7:0] _5289;
    wire [6:0] _5286;
    wire [7:0] _5287;
    wire [7:0] _5290;
    wire [7:0] _5291;
    wire [7:0] _5292;
    wire [7:0] _5293;
    wire [7:0] _5294;
    wire [7:0] _5282;
    wire [7:0] _5283;
    wire [7:0] _5284;
    wire [7:0] _5285;
    wire [7:0] _5295;
    wire [7:0] _293;
    reg [7:0] g_byte;
    wire _2740;
    wire _2737;
    wire _2738;
    wire _2741;
    wire [7:0] _5090;
    wire _5091;
    wire [7:0] _5099;
    wire _295;
    wire [7:0] _5100;
    wire _5101;
    wire [2:0] _5303;
    wire [2:0] _5304;
    wire [2:0] _5305;
    wire [2:0] _5306;
    wire [2:0] _5307;
    wire [2:0] _5297;
    wire [2:0] _5298;
    wire [2:0] _5299;
    wire [2:0] _5300;
    wire [2:0] _5301;
    wire [2:0] _5308;
    wire [2:0] _5310;
    wire [2:0] _296;
    reg [2:0] g_bitpos;
    reg _5109;
    wire _298;
    wire [31:0] _300;
    wire [30:0] _5363;
    wire [31:0] _5365;
    wire _5356;
    wire _5357;
    wire [31:0] _5359;
    wire [30:0] _5353;
    wire [31:0] _5355;
    wire [31:0] _5360;
    wire [5:0] _302;
    wire [5:0] _5349;
    wire _5350;
    wire _5351;
    wire [9:0] _5344;
    wire _5346;
    wire _5347;
    wire _304;
    wire _5343;
    wire _5348;
    wire _5352;
    wire [31:0] _5361;
    wire [31:0] _5362;
    wire [5:0] _306;
    wire [5:0] _5320;
    wire [5:0] _5321;
    wire [5:0] _5322;
    wire [5:0] _5323;
    wire [5:0] _5314;
    wire [5:0] _5315;
    wire [5:0] _5316;
    wire [5:0] _5317;
    wire [5:0] _5318;
    wire [5:0] _5324;
    wire [5:0] _5325;
    wire [5:0] _5327;
    wire [5:0] _307;
    reg [5:0] g_left;
    wire _1850;
    wire _1851;
    wire _4581;
    wire _4580;
    wire _4582;
    wire _4583;
    wire [31:0] _5366;
    wire [31:0] _5367;
    wire [31:0] _5368;
    wire [31:0] _309;
    wire _5334;
    wire _5335;
    wire [31:0] _5337;
    wire [30:0] _5331;
    wire [31:0] _5333;
    wire [31:0] _5338;
    wire [30:0] _5328;
    wire [31:0] _5330;
    wire [31:0] _5339;
    wire [31:0] _5340;
    wire [31:0] _5341;
    wire [31:0] _5342;
    wire [31:0] _5369;
    wire [31:0] _5370;
    wire [31:0] _5372;
    wire [31:0] _310;
    reg [31:0] g_crc;
    wire _4587;
    wire _4588;
    wire _5110;
    wire _5111;
    wire _5373;
    wire _5374;
    wire _5376;
    wire _5378;
    wire _311;
    reg g_last;
    wire _2530;
    wire _2527;
    wire _2531;
    wire _5380;
    wire _5381;
    wire _5382;
    wire _5384;
    wire _312;
    reg g_prev;
    wire _2524;
    wire _5385;
    wire _5386;
    wire _313;
    reg _2520;
    wire _2516;
    wire _5388;
    wire _5390;
    wire _5392;
    wire _314;
    reg _2514;
    wire _2510;
    wire _2511;
    wire _2515;
    wire _2517;
    wire _2521;
    wire _2509;
    wire _2525;
    wire _2532;
    wire _2533;
    wire _2534;
    wire [15:0] _5403;
    wire [15:0] _5394;
    wire [15:0] _5395;
    wire [15:0] _5396;
    wire [15:0] _5397;
    wire [15:0] _5398;
    wire [15:0] _5404;
    wire [15:0] _5406;
    wire [15:0] _315;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1845;
    wire _1852;
    wire [2:0] _5423;
    wire [2:0] _5424;
    wire [2:0] _5442;
    wire [2:0] _5444;
    wire [2:0] _316;
    reg [2:0] g_run;
    wire _1790;
    wire [1:0] _318;
    wire _1785;
    wire _1786;
    wire _1791;
    wire _1792;
    wire _1793;
    wire _1807;
    wire _1816;
    wire g_rx_push;
    reg g_push_r;
    wire _1870;
    wire f_pkt_push1;
    wire _1897;
    wire f_pkt_acc1;
    wire _5448;
    wire _5450;
    wire _319;
    reg f_pkt_wv1;
    wire _2355;
    wire _2356;
    wire _5497;
    wire _2329;
    wire _2330;
    wire [6:0] _1585;
    wire _5454;
    wire [6:0] _321;
    wire _5452;
    wire _5455;
    wire [6:0] _5457;
    wire [6:0] _5458;
    wire [6:0] _322;
    reg [6:0] _1586;
    wire [12:0] _1588;
    wire _2204;
    wire _2205;
    wire [12:0] _2199;
    wire [11:0] _324;
    wire [12:0] _2198;
    wire [12:0] f_pkt_addr0;
    wire _2201;
    wire _2202;
    wire [11:0] _326;
    wire [11:0] _5477;
    wire [11:0] _5474;
    wire _5472;
    wire [11:0] _5475;
    wire [1:0] _5461;
    wire [1:0] _5463;
    wire [1:0] _327;
    reg [1:0] _1892;
    wire _2190;
    wire _1888;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _5465;
    wire _5467;
    wire _5469;
    wire _328;
    reg f_pkt_wv0;
    wire _2188;
    wire _2192;
    wire _2183;
    wire f_pkt_push0;
    wire _2193;
    wire f_pkt_acc0;
    wire [11:0] _5478;
    wire [11:0] _5480;
    wire [11:0] _329;
    reg [11:0] _2196;
    wire _2197;
    wire _2203;
    wire _2206;
    wire _5487;
    wire _5489;
    wire _5491;
    wire _330;
    reg _2325;
    wire _2326;
    wire _2321;
    wire _2316;
    wire _5493;
    wire _5495;
    wire _331;
    reg _2314;
    wire _2310;
    wire _2311;
    wire _2315;
    wire _2317;
    wire _2322;
    wire _2327;
    wire f_pkt_tx_req0;
    wire _2331;
    wire f_pkt_g0;
    wire _5496;
    wire _5498;
    wire _5500;
    wire _333;
    wire f_spec_we;
    wire _5502;
    wire _334;
    reg _1879;
    wire _2308;
    wire _1885;
    wire _336;
    wire _1884;
    wire f_store_we;
    wire _1881;
    wire f_fetch_rd;
    wire _1883;
    wire _1887;
    wire _2307;
    wire _2309;
    wire _2335;
    wire f_pkt_g1;
    wire _5503;
    wire _5505;
    wire _5507;
    wire _337;
    reg _2351;
    wire _5512;
    wire _5508;
    wire _5509;
    wire _5510;
    wire _5514;
    wire _5242;
    wire _5516;
    wire _5255;
    wire _5253;
    wire _5256;
    wire _5257;
    wire _5518;
    wire _338;
    reg _2346;
    wire _5520;
    wire _339;
    wire _1829;
    wire _341;
    wire _1830;
    wire _1831;
    wire _1832;
    wire _5139;
    wire _5138;
    wire _5140;
    wire _5141;
    wire _5143;
    wire [15:0] _5531;
    wire [15:0] _5533;
    wire [15:0] _342;
    reg [15:0] g_ph;
    wire _1733;
    wire _1663;
    wire _1662;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    reg _1664;
    reg _1667;
    wire _1668;
    wire _1687;
    wire _1688;
    wire _1736;
    wire [17:0] _1727;
    wire _1725;
    wire _1726;
    wire [18:0] _1728;
    wire [17:0] _1723;
    wire [14:0] _1714;
    wire [15:0] _1715;
    reg [15:0] _1718;
    wire [18:0] _1720;
    wire _1721;
    wire _1722;
    wire [18:0] _1724;
    wire _1729;
    wire _5534;
    wire _5535;
    wire _5540;
    wire _5542;
    wire _343;
    reg g_hoff;
    wire _1670;
    wire [16:0] _1686;
    wire [18:0] _1692;
    wire _1693;
    wire _1694;
    wire [18:0] _1696;
    wire [17:0] _1648;
    wire [18:0] _1641;
    wire [15:0] _345;
    wire [14:0] _1637;
    wire [18:0] _1639;
    wire [18:0] _1642;
    reg [18:0] _1645;
    wire _1646;
    wire _1647;
    wire [18:0] _1649;
    wire _1697;
    wire _1711;
    wire _875;
    wire _1634;
    wire _1633;
    wire _1635;
    wire _1712;
    wire _1730;
    wire _1732;
    wire _1758;
    wire [1:0] _347;
    wire _1629;
    wire _1630;
    wire _1627;
    wire _1631;
    wire _1624;
    reg _1621;
    wire _1614;
    wire _1613;
    wire _1612;
    wire _1611;
    wire _1610;
    wire _1609;
    wire _1608;
    wire _1607;
    wire [2:0] _349;
    reg _1615;
    reg _1618;
    wire _1622;
    wire _1623;
    wire _1625;
    wire _1632;
    wire _1761;
    wire _351;
    wire _1782;
    wire _353;
    wire _1606;
    wire _1783;
    wire [1:0] _5604;
    wire _1827;
    wire [1:0] _5606;
    wire _5312;
    wire [1:0] _5613;
    wire _2485;
    wire [1:0] _5620;
    wire _2482;
    wire _2483;
    wire [1:0] _5622;
    wire [1:0] _354;
    reg [1:0] g_mode;
    wire _1605;
    wire _1833;
    wire _1835;
    wire _1844;
    wire _2742;
    wire _2748;
    wire _2752;
    wire _2733;
    wire _2734;
    wire _2735;
    wire _2736;
    wire _2753;
    wire _2718;
    wire _2716;
    wire _2719;
    wire _5623;
    wire _5624;
    wire _355;
    wire _5626;
    wire [4:0] _5629;
    wire [4:0] _356;
    reg [4:0] _4139;
    reg [8:0] _4343;
    wire [7:0] _4344;
    wire _4797;
    wire _4798;
    wire [7:0] _4799;
    wire _357;
    wire _2729;
    wire _2727;
    wire _2728;
    wire _2730;
    wire [7:0] _4801;
    wire [6:0] _5636;
    wire [7:0] _5637;
    wire [6:0] _5634;
    wire [7:0] _5635;
    wire [7:0] _5638;
    wire [7:0] _5639;
    wire [7:0] _5640;
    wire [7:0] _5641;
    wire [7:0] _5642;
    wire [7:0] _5630;
    wire [7:0] _5631;
    wire [7:0] _5632;
    wire [7:0] _5633;
    wire [7:0] _5643;
    wire [7:0] _358;
    reg [7:0] g_byte_0;
    wire [7:0] _4802;
    wire _4803;
    wire [7:0] _4811;
    wire _360;
    wire [7:0] _4812;
    wire _4813;
    wire [2:0] _5651;
    wire [2:0] _5652;
    wire [2:0] _5653;
    wire [2:0] _5654;
    wire [2:0] _5655;
    wire [2:0] _5645;
    wire [2:0] _5646;
    wire [2:0] _5647;
    wire [2:0] _5648;
    wire [2:0] _5649;
    wire [2:0] _5656;
    wire [2:0] _5658;
    wire [2:0] _361;
    reg [2:0] g_bitpos_0;
    reg _4821;
    wire _363;
    wire [31:0] _365;
    wire [30:0] _5711;
    wire [31:0] _5713;
    wire _5704;
    wire _5705;
    wire [31:0] _5707;
    wire [30:0] _5701;
    wire [31:0] _5703;
    wire [31:0] _5708;
    wire [5:0] _367;
    wire [5:0] _5697;
    wire _5698;
    wire _5699;
    wire [9:0] _5692;
    wire _5694;
    wire _5695;
    wire _369;
    wire _5691;
    wire _5696;
    wire _5700;
    wire [31:0] _5709;
    wire [31:0] _5710;
    wire [5:0] _371;
    wire [5:0] _5668;
    wire [5:0] _5669;
    wire [5:0] _5670;
    wire [5:0] _5671;
    wire [5:0] _5662;
    wire [5:0] _5663;
    wire [5:0] _5664;
    wire [5:0] _5665;
    wire [5:0] _5666;
    wire [5:0] _5672;
    wire [5:0] _5673;
    wire [5:0] _5675;
    wire [5:0] _372;
    reg [5:0] g_left_0;
    wire _2162;
    wire _2163;
    wire _4657;
    wire _4656;
    wire _4658;
    wire _4659;
    wire [31:0] _5714;
    wire _2104;
    wire [31:0] _5715;
    wire [31:0] _5716;
    wire [31:0] _374;
    wire _5682;
    wire _5683;
    wire [31:0] _5685;
    wire [30:0] _5679;
    wire [31:0] _5681;
    wire [31:0] _5686;
    wire [30:0] _5676;
    wire [31:0] _5678;
    wire [31:0] _5687;
    wire [31:0] _5688;
    wire [31:0] _5689;
    wire [31:0] _5690;
    wire [31:0] _5717;
    wire [31:0] _5718;
    wire [31:0] _5720;
    wire [31:0] _375;
    reg [31:0] g_crc_0;
    wire _4663;
    wire _4664;
    wire _4822;
    wire _4823;
    wire _5721;
    wire _5722;
    wire _5724;
    wire _5726;
    wire _376;
    reg g_last_0;
    wire _2469;
    wire _2466;
    wire _2470;
    wire _5728;
    wire _5729;
    wire _5730;
    wire _5732;
    wire _377;
    reg g_prev_0;
    wire _2463;
    wire _5733;
    wire _5734;
    wire _378;
    reg _2459;
    wire _2455;
    wire _5736;
    wire _5738;
    wire _5740;
    wire _379;
    reg _2453;
    wire _2449;
    wire _2450;
    wire _2454;
    wire _2456;
    wire _2460;
    wire _2448;
    wire _2464;
    wire _2471;
    wire _2472;
    wire _2473;
    wire [15:0] _5751;
    wire [15:0] _5742;
    wire [15:0] _5743;
    wire [15:0] _5744;
    wire [15:0] _5745;
    wire [15:0] _5746;
    wire [15:0] _5752;
    wire [15:0] _5754;
    wire [15:0] _380;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2157;
    wire _2164;
    wire [2:0] _5771;
    wire [2:0] _5772;
    wire [2:0] _5790;
    wire [2:0] _5792;
    wire [2:0] _381;
    reg [2:0] g_run_0;
    wire _2102;
    wire [1:0] _383;
    wire _2097;
    wire _2098;
    wire _2103;
    wire _2721;
    wire _2722;
    wire _2725;
    wire _2091;
    wire _2092;
    reg _2088;
    wire _2089;
    wire _2081;
    wire _2080;
    wire _2079;
    wire _2078;
    wire _2077;
    wire _2076;
    wire _2075;
    wire _2074;
    wire [2:0] _385;
    reg _2082;
    reg _2085;
    wire _2090;
    wire _387;
    wire _2093;
    wire _2152;
    wire _2049;
    wire _2050;
    wire _2149;
    wire _2148;
    wire _2150;
    wire _2153;
    wire _2154;
    wire _2155;
    wire _2146;
    wire _2145;
    wire _2147;
    wire _2156;
    wire _2726;
    wire _2732;
    wire _5793;
    wire _5794;
    wire _5795;
    wire _5799;
    wire _5471;
    wire _5801;
    wire _5484;
    wire _5482;
    wire _5485;
    wire _5486;
    wire _5803;
    wire _388;
    reg _2320;
    wire _5805;
    wire _389;
    wire _2141;
    wire _391;
    wire _2142;
    wire _2143;
    wire _2144;
    wire _4851;
    wire _4850;
    wire _4852;
    wire _4853;
    wire _4855;
    wire [15:0] _5816;
    wire [15:0] _5818;
    wire [15:0] _392;
    reg [15:0] g_ph_0;
    wire _2045;
    wire _1975;
    wire _1974;
    wire _1973;
    wire _1972;
    wire _1971;
    wire _1970;
    wire _1969;
    wire [7:0] _394;
    reg [7:0] _1655;
    wire _1968;
    reg _1976;
    reg _1979;
    wire _1980;
    wire _1999;
    wire _2000;
    wire _2048;
    wire [17:0] _2039;
    wire _2037;
    wire _2038;
    wire [18:0] _2040;
    wire [17:0] _2035;
    wire [14:0] _2026;
    wire [15:0] _2027;
    reg [15:0] _2030;
    wire [18:0] _2032;
    wire _2033;
    wire _2034;
    wire [18:0] _2036;
    wire _2041;
    wire _5819;
    wire _5820;
    wire _5825;
    wire _5827;
    wire _395;
    reg g_hoff_0;
    wire _1982;
    wire [16:0] _1998;
    wire [18:0] _2004;
    wire _2005;
    wire _2006;
    wire [18:0] _2008;
    wire [17:0] _1963;
    wire [18:0] _1956;
    wire [15:0] _397;
    wire [14:0] _1952;
    wire [18:0] _1954;
    wire [18:0] _1957;
    reg [18:0] _1960;
    wire _1961;
    wire _1962;
    wire [18:0] _1964;
    wire _2009;
    wire _2023;
    wire _861;
    wire _1949;
    wire _1948;
    wire _1950;
    wire _2024;
    wire _2042;
    wire _2044;
    wire _2070;
    wire _1944;
    wire _1945;
    wire _1942;
    wire _1946;
    wire _1939;
    reg _1936;
    wire _1929;
    wire _1928;
    wire _1927;
    wire _1926;
    wire _1925;
    wire _1924;
    wire _1923;
    wire _1922;
    wire [2:0] _399;
    reg _1930;
    reg _1933;
    wire _1937;
    wire _1938;
    wire _1940;
    wire _1947;
    wire _2073;
    wire _2094;
    wire [1:0] _401;
    wire _2431;
    wire _2432;
    wire _403;
    wire _2428;
    wire _405;
    wire _407;
    wire _2425;
    wire _2426;
    wire _2427;
    wire _2429;
    wire _2433;
    wire _2434;
    wire _2439;
    wire [1:0] _5841;
    wire [1:0] _5893;
    wire _2139;
    wire [1:0] _5895;
    wire _5660;
    wire [1:0] _5902;
    wire _2424;
    wire [1:0] _5909;
    wire [2:0] _3763;
    wire [2:0] _3762;
    wire [2:0] _3761;
    wire [2:0] _3760;
    reg [2:0] f_w_tx_pin;
    wire _3756;
    wire _3755;
    wire _3754;
    wire _3753;
    reg _3757;
    wire _5828;
    wire _5829;
    wire [2:0] _5831;
    wire [2:0] _408;
    wire _2421;
    wire _2422;
    wire [1:0] _5911;
    wire [1:0] _409;
    reg [1:0] g_mode_0;
    wire _1920;
    wire _1921;
    wire _2095;
    wire _2105;
    wire _2119;
    wire _2128;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2182;
    wire _2547;
    wire _4748;
    wire _411;
    wire _4749;
    wire _412;
    wire _4147;
    wire _4149;
    wire _5912;
    wire [5:0] _5918;
    reg [5:0] _5921;
    wire [5:0] _413;
    wire f_tx_empty;
    wire _5928;
    wire _5930;
    wire _5925;
    wire [1:0] _2713;
    wire [1:0] _2711;
    wire [1:0] _2710;
    wire [1:0] _2709;
    wire [1:0] _2708;
    reg [1:0] _2712;
    wire [1:0] f_a_tx_op;
    wire _5923;
    wire _5926;
    wire _5927;
    wire _5931;
    wire _414;
    reg f_tx_last;
    wire _1091;
    wire _1090;
    wire _1092;
    wire _1093;
    wire _1094;
    wire [3:0] _1088;
    reg _1095;
    wire _1096;
    wire [15:0] _1083;
    wire _1085;
    wire [15:0] _1073;
    wire [15:0] _1072;
    wire _1070;
    wire _1071;
    wire [15:0] _1074;
    wire [16:0] _1075;
    wire [16:0] _1076;
    reg [16:0] _1079;
    wire _1080;
    wire _1081;
    wire [15:0] _1065;
    wire _1067;
    wire [16:0] _1058;
    wire [15:0] _1010;
    wire [15:0] _1009;
    wire _1007;
    wire _1008;
    wire [15:0] _1011;
    wire [16:0] _1012;
    wire [16:0] _1059;
    reg [16:0] _1062;
    wire gnd;
    wire [16:0] _1005;
    wire _1063;
    wire _1064;
    wire _1068;
    wire _1082;
    wire [15:0] _5952;
    wire [15:0] _5946;
    wire _5942;
    wire _5943;
    wire _5944;
    wire [15:0] _5947;
    wire _5939;
    wire _5940;
    wire [15:0] _5953;
    wire [15:0] _5955;
    wire [15:0] _415;
    reg [15:0] _522;
    wire _1342;
    wire [2:0] _1344;
    wire _1339;
    wire [2:0] _1341;
    wire _1345;
    wire [2:0] _1346;
    wire _1334;
    wire [2:0] _1336;
    wire _1331;
    wire [2:0] _1333;
    wire _1337;
    wire [2:0] _1338;
    wire _1347;
    wire [2:0] _1348;
    wire _1324;
    wire [2:0] _1326;
    wire _1321;
    wire [2:0] _1323;
    wire _1327;
    wire [2:0] _1328;
    wire _1316;
    wire [2:0] _1318;
    wire [7:0] _1311;
    wire [7:0] _1310;
    wire _1308;
    wire _1309;
    wire [7:0] _1312;
    wire _1313;
    wire [2:0] _1315;
    wire _1319;
    wire [2:0] _1320;
    wire _1329;
    wire [2:0] _1330;
    wire _1349;
    wire [2:0] _1350;
    reg [2:0] f_adjage3;
    wire _1206;
    wire [2:0] _1208;
    wire _1203;
    wire [2:0] _1205;
    wire _1209;
    wire [2:0] _1210;
    wire _1198;
    wire [2:0] _1200;
    wire _1195;
    wire [2:0] _1197;
    wire _1201;
    wire [2:0] _1202;
    wire _1211;
    wire [2:0] _1212;
    wire _1188;
    wire [2:0] _1190;
    wire _1185;
    wire [2:0] _1187;
    wire _1191;
    wire [2:0] _1192;
    wire _1180;
    wire [2:0] _1182;
    wire [7:0] _1175;
    wire _5958;
    wire [127:0] _5959;
    wire _5956;
    wire [127:0] _5960;
    wire [127:0] _416;
    reg [127:0] _468;
    wire [7:0] _1174;
    wire _1172;
    wire _1173;
    wire [7:0] _1176;
    wire _1177;
    wire [2:0] _1179;
    wire _1183;
    wire [2:0] _1184;
    wire _1193;
    wire [2:0] _1194;
    wire _1213;
    wire [2:0] _1214;
    reg [2:0] f_adjage2;
    wire _1049;
    wire [2:0] _1051;
    wire _1046;
    wire [2:0] _1048;
    wire _1052;
    wire [2:0] _1053;
    wire _1041;
    wire [2:0] _1043;
    wire _1038;
    wire [2:0] _1040;
    wire _1044;
    wire [2:0] _1045;
    wire _1054;
    wire [2:0] _1055;
    wire _1031;
    wire [2:0] _1033;
    wire _1028;
    wire [2:0] _1030;
    wire _1034;
    wire [2:0] _1035;
    wire _1023;
    wire [2:0] _1025;
    wire [7:0] _1018;
    wire _5963;
    wire [127:0] _5964;
    wire _5961;
    wire [127:0] _5965;
    wire [127:0] _417;
    reg [127:0] _471;
    wire [7:0] _1017;
    wire _1015;
    wire _1016;
    wire [7:0] _1019;
    wire _1020;
    wire [2:0] _1022;
    wire _1026;
    wire [2:0] _1027;
    wire _1036;
    wire [2:0] _1037;
    wire _1056;
    wire [2:0] _1057;
    reg [2:0] f_adjage1;
    wire [2:0] _773;
    wire [2:0] _770;
    wire _5967;
    wire [2:0] _5969;
    wire _5966;
    wire [2:0] _5970;
    wire [2:0] _418;
    reg [2:0] f_tage0;
    wire _765;
    wire _766;
    wire _760;
    wire _767;
    wire _768;
    wire [2:0] _771;
    wire _757;
    wire _758;
    wire _756;
    wire _759;
    wire [2:0] _774;
    wire _753;
    wire _754;
    wire [2:0] _775;
    wire _751;
    wire [2:0] _776;
    wire [2:0] _747;
    wire [2:0] _744;
    wire _5972;
    wire [2:0] _5974;
    wire _5971;
    wire [2:0] _5975;
    wire [2:0] _419;
    reg [2:0] f_tage1;
    wire _739;
    wire _740;
    wire _734;
    wire _741;
    wire _742;
    wire [2:0] _745;
    wire _731;
    wire _732;
    wire _730;
    wire _733;
    wire [2:0] _748;
    wire _727;
    wire _728;
    wire [2:0] _749;
    wire _725;
    wire [2:0] _750;
    wire _777;
    wire [2:0] _778;
    wire [2:0] _719;
    wire [2:0] _716;
    wire _5977;
    wire [2:0] _5979;
    wire _5976;
    wire [2:0] _5980;
    wire [2:0] _420;
    reg [2:0] f_tage2;
    wire _711;
    wire _712;
    wire _706;
    wire _713;
    wire _714;
    wire [2:0] _717;
    wire _703;
    wire _704;
    wire _702;
    wire _705;
    wire [2:0] _720;
    wire _699;
    wire _700;
    wire [2:0] _721;
    wire _697;
    wire [2:0] _722;
    wire [2:0] _693;
    wire [2:0] _690;
    wire _5982;
    wire [2:0] _5984;
    wire _5981;
    wire [2:0] _5985;
    wire [2:0] _421;
    reg [2:0] f_tage3;
    wire _685;
    wire _686;
    wire _680;
    wire _687;
    wire _688;
    wire [2:0] _691;
    wire _677;
    wire _678;
    wire _676;
    wire _679;
    wire [2:0] _694;
    wire _673;
    wire _674;
    wire [2:0] _695;
    wire _671;
    wire [2:0] _696;
    wire _723;
    wire [2:0] _724;
    wire _779;
    wire [2:0] _780;
    wire [2:0] _663;
    wire [2:0] _660;
    wire _5987;
    wire [2:0] _5989;
    wire _5986;
    wire [2:0] _5990;
    wire [2:0] _422;
    reg [2:0] f_tage4;
    wire _655;
    wire _656;
    wire _650;
    wire _657;
    wire _658;
    wire [2:0] _661;
    wire _647;
    wire _648;
    wire _646;
    wire _649;
    wire [2:0] _664;
    wire _643;
    wire _644;
    wire [2:0] _665;
    wire _641;
    wire [2:0] _666;
    wire [2:0] _637;
    wire [2:0] _634;
    wire _5992;
    wire [2:0] _5994;
    wire _5991;
    wire [2:0] _5995;
    wire [2:0] _423;
    reg [2:0] f_tage5;
    wire _629;
    wire _630;
    wire _624;
    wire _631;
    wire _632;
    wire [2:0] _635;
    wire _621;
    wire _622;
    wire _620;
    wire _623;
    wire [2:0] _638;
    wire _617;
    wire _618;
    wire [2:0] _639;
    wire _615;
    wire [2:0] _640;
    wire _667;
    wire [2:0] _668;
    wire [2:0] _609;
    wire [2:0] _606;
    wire _5997;
    wire [2:0] _5999;
    wire _5996;
    wire [2:0] _6000;
    wire [2:0] _424;
    reg [2:0] f_tage6;
    wire _601;
    wire _602;
    wire _596;
    wire _603;
    wire _604;
    wire [2:0] _607;
    wire _593;
    wire _594;
    wire _592;
    wire _595;
    wire [2:0] _610;
    wire _589;
    wire _590;
    wire [2:0] _611;
    wire _587;
    wire [2:0] _612;
    wire [2:0] _583;
    wire [2:0] _580;
    wire _6002;
    wire [2:0] _6004;
    wire _6001;
    wire [2:0] _6005;
    wire [2:0] _425;
    reg [2:0] f_tage7;
    wire _561;
    wire _562;
    wire _556;
    wire _563;
    wire _578;
    wire [2:0] _581;
    wire _553;
    wire _554;
    wire _552;
    wire _555;
    wire [2:0] _584;
    wire _549;
    wire _550;
    wire [2:0] _585;
    wire [7:0] _545;
    wire [127:0] _427;
    wire _6008;
    wire [127:0] _6009;
    wire _6006;
    wire [127:0] _6010;
    wire [127:0] _428;
    reg [127:0] _474;
    wire [7:0] _544;
    wire _542;
    wire _543;
    wire [7:0] _546;
    wire _547;
    wire [2:0] _586;
    wire _613;
    wire [2:0] _614;
    wire _669;
    wire [2:0] _670;
    wire _781;
    wire [2:0] _782;
    reg [2:0] f_adjage0;
    reg [2:0] _5949;
    wire [2:0] _5951;
    wire [15:0] _6025;
    wire [15:0] _6022;
    wire _6018;
    wire _6019;
    wire [8:0] _575;
    wire _576;
    wire [5:0] _573;
    wire [5:0] _572;
    wire _574;
    wire [8:0] _6011;
    wire [8:0] _6012;
    wire [8:0] _6014;
    wire [8:0] _429;
    reg [8:0] _568;
    wire [2:0] _569;
    wire _571;
    wire [1:0] _565;
    reg f_tick;
    wire _6020;
    wire [15:0] _6023;
    wire _6015;
    wire _6016;
    wire [15:0] _6026;
    wire [15:0] _6028;
    wire [15:0] _430;
    reg [15:0] _519;
    wire [1:0] _1001;
    reg [15:0] _1002;
    wire _1004;
    wire _1086;
    wire [1:0] _502;
    wire [3:0] _503;
    wire [7:0] _504;
    wire [111:0] _969;
    wire [7:0] f_chgmask3;
    wire [111:0] _963;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6034;
    wire [7:0] _6035;
    wire [7:0] _6036;
    wire [7:0] f_watch;
    wire [7:0] _6031;
    wire [7:0] _6032;
    wire [7:0] _6037;
    wire _432;
    wire _6029;
    wire [7:0] _6038;
    reg [7:0] _6041;
    wire [7:0] f_kept;
    wire [7:0] _505;
    reg [7:0] _499;
    wire [7:0] f_chg_now;
    wire _6043;
    wire [7:0] _6045;
    wire _6042;
    wire [7:0] _6046;
    wire [7:0] _6048;
    wire [7:0] _434;
    reg [7:0] f_changed;
    wire [7:0] _501;
    wire [7:0] f_changed_all;
    wire [7:0] _995;
    wire _997;
    wire _998;
    wire [7:0] f_chgmask1;
    wire _994;
    wire _999;
    wire [7:0] _988;
    wire [7:0] _986;
    wire vdd;
    wire _436;
    wire _438;
    wire [7:0] _440;
    reg [7:0] _480;
    reg [7:0] f_pins_s;
    wire [7:0] _987;
    wire [7:0] _989;
    wire _991;
    wire [111:0] _957;
    wire f_valid1;
    wire _992;
    wire _1000;
    wire _1087;
    wire _1097;
    wire _1136;
    wire _1137;
    wire _1141;
    wire f_fire1;
    wire [1:0] _1304;
    wire [1:0] f_winner;
    reg [2:0] _5936;
    wire [2:0] f_a_rst;
    wire _6049;
    wire _2620;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6050;
    wire [15:0] _6060;
    wire [15:0] _6062;
    wire [15:0] _441;
    reg [15:0] f_clk0;
    wire [1:0] _2890;
    reg [15:0] _2891;
    wire [15:0] _2889;
    wire _2892;
    wire [63:0] _564;
    wire _2887;
    wire _2885;
    wire _2886;
    wire _2888;
    wire _2893;
    wire _2898;
    wire _2906;
    wire f_viol_now;
    wire [2:0] _6068;
    wire [2:0] _6071;
    wire _6064;
    wire [2:0] _6072;
    wire _6063;
    wire [2:0] _6075;
    wire [2:0] _6077;
    wire [2:0] _442;
    reg [2:0] f_beat;
    wire _6080;
    wire [127:0] _6081;
    wire _6078;
    wire [127:0] _6082;
    wire [127:0] _443;
    reg [127:0] _465;
    wire [511:0] _475;
    wire [111:0] _476;
    wire f_valid0;
    wire _490;
    wire _512;
    wire _812;
    wire _895;
    wire _942;
    wire f_in_eval;
    wire _943;
    wire _952;
    wire f_fire0;
    wire _1394;
    wire _1395;
    wire _1505;
    wire [1:0] _6101;
    wire _6086;
    wire [1:0] _6088;
    wire _6084;
    wire [1:0] _6102;
    wire _6083;
    wire [1:0] _6105;
    wire _445;
    wire [1:0] _6107;
    wire [1:0] _6109;
    wire [1:0] _446;
    reg [1:0] _460;
    wire _1563;
    wire _448;
    wire _3876;
    wire _3878;
    wire _6111;
    wire _6121;
    wire _449;
    reg f_sweeping;
    wire _6134;
    wire _450;
    reg f_image_valid;
    wire _452;
    wire _2835;
    wire _2836;
    wire [7:0] _6167;
    wire [7:0] _453;
    reg [7:0] f_pout;
    wire _3801;
    wire [23:0] _455;
    wire [2:0] _3797;
    reg _3808;
    wire [7:0] _3872;
    wire [7:0] _6169;
    assign _1556 = _93[11:0];
    assign _1553 = _1546 < _1543;
    assign _1554 = _1528 & _1553;
    assign _1555 = _1554 ? _1543 : _1546;
    assign _1557 = _1555 < _1556;
    assign _1558 = _1557 ? _1556 : _1555;
    assign _1559 = _1539 ? _1555 : _1558;
    assign _1545 = 12'b000000000000;
    assign _1387 = 12'b111111111111;
    assign _1384 = _1382[11:0];
    assign _1381 = 13'b0000000000000;
    assign _1378 = 10'b0000000000;
    assign _1379 = { _1378,
                     _1375 };
    assign _1380 = _1371 - _1379;
    assign _1374 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1354 = f_adjage0;
        1:
            _1354 = f_adjage1;
        2:
            _1354 = f_adjage2;
        default:
            _1354 = f_adjage3;
        endcase
    end
    assign _1 = _1354;
    always @(posedge _438) begin
        if (_436)
            _1375 <= _1374;
        else
            _1375 <= _1;
    end
    assign _1376 = { _1378,
                     _1375 };
    assign _1361 = 13'b1111111111111;
    assign _1360 = _1358[12:0];
    assign _1355 = 16'b0001111111111111;
    assign _1359 = _1355 < _1358;
    assign _1362 = _1359 ? _1361 : _1360;
    assign _2 = _1362;
    always @(posedge _438) begin
        if (_436)
            _1371 <= _1381;
        else
            _1371 <= _2;
    end
    assign _1377 = _1371 < _1376;
    assign _1382 = _1377 ? _1381 : _1380;
    assign _1368 = 13'b0111111111111;
    assign _1383 = _1368 < _1382;
    assign _1386 = _1383 ? _1387 : _1384;
    assign _1366 = 1'b0;
    assign _1363 = 16'b1111111111111111;
    assign _1364 = _1358 == _1363;
    assign _3 = _1364;
    always @(posedge _438) begin
        if (_436)
            _1367 <= _1366;
        else
            _1367 <= _3;
    end
    assign _1388 = _1367 ? _1387 : _1386;
    assign _4 = _1388;
    always @(posedge _438) begin
        if (_436)
            _1546 <= _1545;
        else
            _1546 <= _4;
    end
    assign _1391 = _1358[11:0];
    always @* begin
        case (f_winner)
        0:
            _1357 = _513;
        1:
            _1357 = _1001;
        2:
            _1357 = _1158;
        default:
            _1357 = _1356;
        endcase
    end
    always @* begin
        case (_1357)
        0:
            _1358 = f_clk0;
        1:
            _1358 = _519;
        2:
            _1358 = _522;
        default:
            _1358 = _522;
        endcase
    end
    assign _1389 = 16'b0000111111111111;
    assign _1390 = _1389 < _1358;
    assign _1393 = _1390 ? _1387 : _1391;
    assign _5 = _1393;
    always @(posedge _438) begin
        if (_436)
            _1543 <= _1545;
        else
            _1543 <= _5;
    end
    assign _1547 = _1543 < _1546;
    assign _1548 = _1528 & _1547;
    assign _1549 = _1548 ? _1543 : _1546;
    assign _1540 = _93[23:12];
    assign _1550 = _1540 < _1549;
    assign _1551 = _1550 ? _1540 : _1549;
    assign _1538 = 8'b00000000;
    assign _1539 = _1523 == _1538;
    assign _1552 = _1539 ? _1549 : _1551;
    assign _1536 = 8'b11111111;
    assign _1535 = _1533[7:0];
    assign _1530 = 2'b10;
    assign _1529 = 2'b01;
    assign _1518 = _1514 == _1517;
    assign _1510 = _1506 & _1509;
    assign _1519 = _1510 & _1518;
    assign _6 = _1519;
    always @(posedge _438) begin
        if (_436)
            _1528 <= _1366;
        else
            _1528 <= _6;
    end
    assign _1531 = _1528 ? _1530 : _1529;
    assign _1525 = 7'b0000000;
    assign _1532 = { _1525,
                     _1531 };
    assign _1523 = _93[31:24];
    assign _1524 = { gnd,
                     _1523 };
    assign _1533 = _1524 + _1532;
    assign _1534 = _1533[8:8];
    assign _1537 = _1534 ? _1536 : _1535;
    assign _1560 = { _1537,
                     _1552,
                     _1559 };
    assign _8 = host_cov_wdata;
    assign _1561 = _1522 ? _1560 : _8;
    assign _1574 = _1522 | f_host_cov_we;
    assign _1572 = ~ f_sweeping;
    assign _1567 = ~ _1509;
    assign _1565 = ~ _1522;
    assign _1564 = _62 & _1563;
    assign _1566 = _1564 & _1565;
    assign _1568 = _1566 & _1567;
    assign f_host_cov_we = _1568 & _1572;
    assign _1576 = ~ f_host_cov_we;
    assign _1575 = ~ _1522;
    assign _1577 = _1575 & _1576;
    assign _12 = _1517;
    always @(posedge _438) begin
        if (_436)
            _1581 <= _1538;
        else
            _1581 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1578 = _1509 ? _1517 : _14;
    assign _1582 = _1522 ? _1581 : _1578;
    assign _17 = host_rec_wdata;
    assign _2301 = _427[7:0];
    assign _2299 = 4'b0000;
    assign _2298 = _2221[3:0];
    assign _2300 = _2298 == _2299;
    assign _2302 = _2300 ? _2226 : _2301;
    assign _2296 = _427[15:8];
    assign _2294 = 4'b0001;
    assign _2293 = _2221[3:0];
    assign _2295 = _2293 == _2294;
    assign _2297 = _2295 ? _2226 : _2296;
    assign _2291 = _427[23:16];
    assign _2289 = 4'b0010;
    assign _2288 = _2221[3:0];
    assign _2290 = _2288 == _2289;
    assign _2292 = _2290 ? _2226 : _2291;
    assign _2286 = _427[31:24];
    assign _2284 = 4'b0011;
    assign _2283 = _2221[3:0];
    assign _2285 = _2283 == _2284;
    assign _2287 = _2285 ? _2226 : _2286;
    assign _2281 = _427[39:32];
    assign _2279 = 4'b0100;
    assign _2278 = _2221[3:0];
    assign _2280 = _2278 == _2279;
    assign _2282 = _2280 ? _2226 : _2281;
    assign _2276 = _427[47:40];
    assign _2274 = 4'b0101;
    assign _2273 = _2221[3:0];
    assign _2275 = _2273 == _2274;
    assign _2277 = _2275 ? _2226 : _2276;
    assign _2271 = _427[55:48];
    assign _2269 = 4'b0110;
    assign _2268 = _2221[3:0];
    assign _2270 = _2268 == _2269;
    assign _2272 = _2270 ? _2226 : _2271;
    assign _2266 = _427[63:56];
    assign _2264 = 4'b0111;
    assign _2263 = _2221[3:0];
    assign _2265 = _2263 == _2264;
    assign _2267 = _2265 ? _2226 : _2266;
    assign _2261 = _427[71:64];
    assign _2259 = 4'b1000;
    assign _2258 = _2221[3:0];
    assign _2260 = _2258 == _2259;
    assign _2262 = _2260 ? _2226 : _2261;
    assign _2256 = _427[79:72];
    assign _2254 = 4'b1001;
    assign _2253 = _2221[3:0];
    assign _2255 = _2253 == _2254;
    assign _2257 = _2255 ? _2226 : _2256;
    assign _2251 = _427[87:80];
    assign _2249 = 4'b1010;
    assign _2248 = _2221[3:0];
    assign _2250 = _2248 == _2249;
    assign _2252 = _2250 ? _2226 : _2251;
    assign _2246 = _427[95:88];
    assign _2244 = 4'b1011;
    assign _2243 = _2221[3:0];
    assign _2245 = _2243 == _2244;
    assign _2247 = _2245 ? _2226 : _2246;
    assign _2241 = _427[103:96];
    assign _2239 = 4'b1100;
    assign _2238 = _2221[3:0];
    assign _2240 = _2238 == _2239;
    assign _2242 = _2240 ? _2226 : _2241;
    assign _2236 = _427[111:104];
    assign _2234 = 4'b1101;
    assign _2233 = _2221[3:0];
    assign _2235 = _2233 == _2234;
    assign _2237 = _2235 ? _2226 : _2236;
    assign _2231 = _427[119:112];
    assign _2229 = 4'b1110;
    assign _2228 = _2221[3:0];
    assign _2230 = _2228 == _2229;
    assign _2232 = _2230 ? _2226 : _2231;
    assign _19 = host_pkt_wdata;
    assign _1600 = _1596 ? _19 : _1599;
    assign _20 = _1600;
    always @(posedge _438) begin
        if (_436)
            _1599 <= _1538;
        else
            _1599 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1915 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1915;
    always @(posedge _438) begin
        if (_436)
            f_pkt_wd1 <= _1538;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2211 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2211;
    always @(posedge _438) begin
        if (_436)
            f_pkt_wd0 <= _1538;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1892)
        0:
            _2226 = f_pkt_wd0;
        1:
            _2226 = f_pkt_wd1;
        2:
            _2226 = _1599;
        default:
            _2226 = _1599;
        endcase
    end
    assign _2225 = _427[127:120];
    assign _2223 = 4'b1111;
    assign _2222 = _2221[3:0];
    assign _2224 = _2222 == _2223;
    assign _2227 = _2224 ? _2226 : _2225;
    assign _2303 = { _2227,
                     _2232,
                     _2237,
                     _2242,
                     _2247,
                     _2252,
                     _2257,
                     _2262,
                     _2267,
                     _2272,
                     _2277,
                     _2282,
                     _2287,
                     _2292,
                     _2297,
                     _2302 };
    assign _2304 = f_store_we ? _17 : _2303;
    assign _2305 = f_store_we | f_rmw_go;
    assign _2359 = f_pkt_g0 | f_pkt_g1;
    assign _2370 = _2359 | f_pkt_gh;
    assign _2306 = f_fetch_rd | f_sweeping;
    assign _2371 = _2306 | _2370;
    assign _2386 = f_beat[1:0];
    assign _2387 = { _1513,
                     _2386 };
    assign _2384 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2379 = _2378[11:4];
    assign _2380 = f_store_we ? _29 : _2379;
    assign _2385 = f_sweeping ? _2384 : _2380;
    assign _2388 = f_fetch_rd ? _2387 : _2385;
    assign _2392 = { _1900,
                     _2196 };
    assign _2419 = _2395 ? _2418 : _2398;
    assign _35 = _2419;
    always @(posedge _438) begin
        if (_436)
            _2398 <= _1538;
        else
            _2398 <= _35;
    end
    assign _2474 = 3'b001;
    assign _2475 = _2473 ? _2474 : _2446;
    assign _2444 = 3'b100;
    assign _2443 = 3'b010;
    assign _2445 = f_lane0_out ? _2444 : _2443;
    assign _2446 = _2439 ? _2445 : _2442;
    assign _2476 = _2095 ? _2475 : _2446;
    assign _2478 = _2424 ? _1374 : _2476;
    assign _2480 = _2422 ? _1374 : _2478;
    assign _38 = _2480;
    always @(posedge _438) begin
        if (_436)
            _2442 <= _1374;
        else
            _2442 <= _38;
    end
    assign _2543 = { _861,
                     _864,
                     _867,
                     _870,
                     gnd,
                     _2442 };
    assign _2536 = _2534 ? _2474 : _2507;
    assign _2506 = f_lane1_out ? _2444 : _2443;
    assign _2507 = _2500 ? _2506 : _2503;
    assign _2537 = _1783 ? _2536 : _2507;
    assign _2539 = _2485 ? _1374 : _2537;
    assign _2541 = _2483 ? _1374 : _2539;
    assign _39 = _2541;
    always @(posedge _438) begin
        if (_436)
            _2503 <= _1374;
        else
            _2503 <= _39;
    end
    assign _2542 = { _875,
                     _878,
                     _885,
                     _892,
                     gnd,
                     _2503 };
    assign _2544 = { _2542,
                     _2543 };
    assign _2572 = 8'b00000001;
    assign _2573 = _2567 + _2572;
    assign _2569 = _2567 == _1536;
    assign _2570 = ~ _2569;
    assign _2561 = ~ g_rx_push_0;
    assign _2558 = _2172 == _1374;
    assign _2559 = ~ _2558;
    assign _2555 = _1920 | _861;
    assign _2552 = ~ _2139;
    assign _2553 = _2422 & _2552;
    assign _2554 = _2553 & _407;
    assign _2556 = _2554 & _2555;
    assign _2560 = _2556 & _2559;
    assign _2562 = _2560 & _2561;
    assign _2551 = _2547 & _2550;
    assign _2563 = _2551 | _2562;
    assign _2564 = _2563 | _76;
    assign _2571 = _2564 & _2570;
    assign _2574 = _2571 ? _2573 : _2567;
    assign _2576 = _46 ? _1538 : _2574;
    assign _41 = _2576;
    always @(posedge _438) begin
        if (_436)
            _2567 <= _1538;
        else
            _2567 <= _41;
    end
    assign _2612 = _2606 + _2572;
    assign _2608 = _2606 == _1536;
    assign _2609 = ~ _2608;
    assign _2600 = ~ g_rx_push;
    assign _2597 = _1860 == _1374;
    assign _2598 = ~ _2597;
    assign _2594 = _1605 | _875;
    assign _2591 = ~ _1827;
    assign _2592 = _2483 & _2591;
    assign _2593 = _2592 & _353;
    assign _2595 = _2593 & _2594;
    assign _2599 = _2595 & _2598;
    assign _2601 = _2599 & _2600;
    assign _2550 = _411 ? _2549 : _839;
    assign _2589 = _2586 & _2550;
    assign _2590 = _2588 | _2589;
    assign _2602 = _2590 | _2601;
    assign _2603 = _2602 | _75;
    assign _2610 = _2603 & _2609;
    assign _2613 = _2610 ? _2612 : _2606;
    assign _2615 = _46 ? _1538 : _2613;
    assign _42 = _2615;
    always @(posedge _438) begin
        if (_436)
            _2606 <= _1538;
        else
            _2606 <= _42;
    end
    assign _2672 = _2666 + _2572;
    assign _2668 = _2666 == _1536;
    assign _2669 = ~ _2668;
    assign _2662 = _2659 & _839;
    assign _2663 = _2661 | _2662;
    assign _2670 = _2663 & _2669;
    assign _2673 = _2670 ? _2672 : _2666;
    assign _2675 = _46 ? _1538 : _2673;
    assign _43 = _2675;
    always @(posedge _438) begin
        if (_436)
            _2666 <= _1538;
        else
            _2666 <= _43;
    end
    assign _2687 = _2681 + _2572;
    assign _2683 = _2681 == _1536;
    assign _2684 = ~ _2683;
    assign _2685 = _2678 & _2684;
    assign _2688 = _2685 ? _2687 : _2681;
    assign _2690 = _46 ? _1538 : _2688;
    assign _44 = _2690;
    always @(posedge _438) begin
        if (_436)
            _2681 <= _1538;
        else
            _2681 <= _44;
    end
    assign _2703 = _2697 + _2572;
    assign _2699 = _2697 == _1536;
    assign _2700 = ~ _2699;
    assign _2701 = _2694 & _2700;
    assign _2704 = _2701 ? _2703 : _2697;
    assign _46 = host_drop_clear;
    assign _2706 = _46 ? _1538 : _2704;
    assign _47 = _2706;
    always @(posedge _438) begin
        if (_436)
            _2697 <= _1538;
        else
            _2697 <= _47;
    end
    assign _2707 = { _2697,
                     _2681,
                     _2666,
                     _2606,
                     _2567 };
    assign _2758 = 1'b1;
    assign _2720 = f_act_en & _2719;
    assign _2754 = _2720 & _2753;
    assign _2759 = _2754 ? _2758 : _2757;
    assign _2761 = _64 ? _1366 : _2759;
    assign _49 = _2761;
    always @(posedge _438) begin
        if (_436)
            _2757 <= _1366;
        else
            _2757 <= _49;
    end
    assign _2765 = { _2342,
                     _2316 };
    assign _2826 = _2822 ? _2814 : _2825;
    assign _2828 = _64 ? _1374 : _2826;
    assign _54 = _2828;
    always @(posedge _438) begin
        if (_436)
            _2825 <= _1374;
        else
            _2825 <= _54;
    end
    assign _2821 = ~ _2820;
    assign _2811 = _2768 ? _2474 : _2443;
    assign _2807 = 3'b011;
    assign _2808 = _2781 ? _2807 : _2444;
    assign _2812 = _2776 ? _2811 : _2808;
    assign _2803 = 3'b101;
    assign _2802 = 3'b110;
    assign _2804 = _2795 ? _2803 : _2802;
    assign _2801 = 3'b111;
    assign _2805 = _2797 ? _2804 : _2801;
    assign _2813 = _2791 ? _2812 : _2805;
    assign _2796 = _199 & _411;
    assign _2792 = _336 | _62;
    assign _2793 = _2792 | _60;
    assign _2794 = _2793 | _287;
    assign _2795 = f_sweeping & _2794;
    assign _2797 = _2795 | _2796;
    assign _2798 = _2797 | _1592;
    assign _2787 = f_image_valid & _2786;
    assign _2788 = ~ _2787;
    assign _2789 = _452 & _2788;
    assign _2779 = _57[1:1];
    assign _2780 = _2779 & _2342;
    assign _57 = host_lane_we;
    assign _2777 = _57[0:0];
    assign _2778 = _2777 & _2316;
    assign _2781 = _2778 | _2780;
    assign _2790 = _2781 | _2789;
    assign _58 = _1509;
    always @(posedge _438) begin
        if (_436)
            _1522 <= _1366;
        else
            _1522 <= _58;
    end
    assign _2773 = _1509 | _1522;
    assign _2772 = _62 & _1563;
    assign _2774 = _2772 & _2773;
    assign _2770 = ~ _1563;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2769 = _62 | _60;
    assign _2771 = _2769 & _2770;
    assign _2775 = _2771 | _2774;
    assign _2767 = ~ _1563;
    assign _2766 = _336 | _333;
    assign _2768 = _2766 & _2767;
    assign _2776 = _2768 | _2775;
    assign _2791 = _2776 | _2790;
    assign _2799 = _2791 | _2798;
    assign _2814 = _2799 ? _2813 : _1374;
    assign _2816 = _2814 == _1374;
    assign _2817 = ~ _2816;
    assign _2822 = _2817 & _2821;
    assign _2830 = _2822 ? _2758 : _2820;
    assign _64 = host_err_clear;
    assign _2832 = _64 ? _1366 : _2830;
    assign _65 = _2832;
    always @(posedge _438) begin
        if (_436)
            _2820 <= _1366;
        else
            _2820 <= _65;
    end
    assign _67 = _1514;
    always @(posedge _438) begin
        if (_436)
            _1517 <= _1538;
        else
            _1517 <= _67;
    end
    assign _1514 = { _1513,
                     f_winner };
    assign _2692 = _1514 == _1517;
    assign _2693 = ~ _2692;
    assign _2833 = ~ _1509;
    assign _2834 = _1506 & _2833;
    assign _68 = _2834;
    always @(posedge _438) begin
        if (_436)
            _1509 <= _1366;
        else
            _1509 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1506 = _1505 & _70;
    assign _2691 = _1506 & _1509;
    assign _2694 = _2691 & _2693;
    assign _2841 = _2694 ? _2758 : _2839;
    assign _2843 = _2836 ? _1366 : _2841;
    assign _71 = _2843;
    always @(posedge _438) begin
        if (_436)
            _2839 <= _1366;
        else
            _2839 <= _71;
    end
    assign _2678 = _234 & _2677;
    assign _2848 = _2678 ? _2758 : _2846;
    assign _2850 = _2836 ? _1366 : _2848;
    assign _73 = _2850;
    always @(posedge _438) begin
        if (_436)
            _2846 <= _1366;
        else
            _2846 <= _73;
    end
    assign _2851 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2851;
    assign _75 = f_pkt_drop1;
    assign _2853 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2853;
    assign _76 = f_pkt_drop0;
    assign _2860 = _76 | _75;
    assign _2858 = _412 & _2549;
    assign _2660 = ~ _2659;
    assign _2653 = f_eng_wait & f_eng_push;
    assign _2661 = _2653 & _2660;
    assign _2587 = ~ _2586;
    assign _2583 = _2579 & _2582;
    assign _2588 = _2583 & _2587;
    assign _2855 = _2588 | _2661;
    assign _77 = _2855;
    assign _2856 = f_rx_push & _839;
    assign _2857 = _2856 | _77;
    assign _2859 = _2857 | _2858;
    assign _2861 = _2859 | _2860;
    assign _2866 = _2861 ? _2758 : _2864;
    assign _2868 = _2836 ? _1366 : _2866;
    assign _78 = _2868;
    always @(posedge _438) begin
        if (_436)
            _2864 <= _1366;
        else
            _2864 <= _78;
    end
    assign _2872 = _564[61:61];
    assign _2873 = f_entry_now & _2872;
    assign _2878 = _2873 ? _2758 : _2876;
    assign _82 = host_irq_ack;
    assign _2880 = _82 ? _1366 : _2878;
    assign _2882 = _2836 ? _1366 : _2880;
    assign _83 = _2882;
    always @(posedge _438) begin
        if (_436)
            _2876 <= _1366;
        else
            _2876 <= _83;
    end
    assign _2911 = f_policy == _2910;
    assign _2913 = _2911 ? _2758 : _2871;
    assign _2909 = f_policy == _3713;
    assign _2915 = _2909 ? _2758 : _2913;
    assign _2916 = f_viol_now ? _2915 : _2871;
    assign _2917 = _1505 ? _2871 : _2916;
    assign _2884 = _460 == _1530;
    assign _2918 = _2884 ? _2917 : _2871;
    assign _2920 = _2836 ? _1366 : _2918;
    assign _84 = _2920;
    always @(posedge _438) begin
        if (_436)
            _2871 <= _1366;
        else
            _2871 <= _84;
    end
    assign _2935 = ~ _2934;
    assign _86 = host_tx_wm;
    assign _2928 = { gnd,
                     _86 };
    assign _2929 = _2928 < _413;
    assign _2930 = ~ _2929;
    assign _88 = host_tx_wm_en;
    assign _2931 = _88 & _2930;
    assign _2923 = 5'b00001;
    assign _2921 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _2922 = _90 == _2921;
    assign _2924 = _2922 ? _2923 : _90;
    assign _2925 = { gnd,
                     _2924 };
    assign _2926 = f_rx_rc < _2925;
    assign _2927 = ~ _2926;
    assign _2932 = _2927 | _2931;
    assign _2936 = _2932 | _2935;
    assign _2937 = _2936 | _2871;
    assign _2938 = _2937 | _2876;
    assign _93 = ram_cov_rdata;
    assign _2941 = 32'b00000000000000000000000000000000;
    assign _2939 = ~ f_sweeping;
    assign _2940 = _1563 & _2939;
    assign _2942 = _2940 ? _93 : _2941;
    assign _3490 = _2947 == _2801;
    assign _3491 = _2944 & _3490;
    assign _3488 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _438) begin
        if (_436)
            _3492 <= _3488;
        else
            if (_3491)
                _3492 <= _114;
    end
    assign _3484 = _2947 == _2802;
    assign _3485 = _2944 & _3484;
    always @(posedge _438) begin
        if (_436)
            _3486 <= _3488;
        else
            if (_3485)
                _3486 <= _114;
    end
    assign _3478 = _2947 == _2803;
    assign _3479 = _2944 & _3478;
    always @(posedge _438) begin
        if (_436)
            _3480 <= _3488;
        else
            if (_3479)
                _3480 <= _114;
    end
    assign _3472 = _2947 == _2444;
    assign _3473 = _2944 & _3472;
    always @(posedge _438) begin
        if (_436)
            _3474 <= _3488;
        else
            if (_3473)
                _3474 <= _114;
    end
    assign _3466 = _2947 == _2807;
    assign _3467 = _2944 & _3466;
    always @(posedge _438) begin
        if (_436)
            _3468 <= _3488;
        else
            if (_3467)
                _3468 <= _114;
    end
    assign _3460 = _2947 == _2443;
    assign _3461 = _2944 & _3460;
    always @(posedge _438) begin
        if (_436)
            _3462 <= _3488;
        else
            if (_3461)
                _3462 <= _114;
    end
    assign _3454 = _2947 == _2474;
    assign _3455 = _2944 & _3454;
    always @(posedge _438) begin
        if (_436)
            _3456 <= _3488;
        else
            if (_3455)
                _3456 <= _114;
    end
    assign _2949 = _2947 + _2474;
    assign _2950 = _2944 ? _2949 : _2947;
    assign _96 = _2950;
    always @(posedge _438) begin
        if (_436)
            _2947 <= _1374;
        else
            _2947 <= _96;
    end
    assign _3448 = _2947 == _1374;
    assign _3449 = _2944 & _3448;
    assign _3418 = _3308 - _3413;
    assign _2958 = 29'b00000000000000000000000000000;
    assign _2960 = 29'b00000000000000000000000000001;
    assign _2961 = ts_hi_m1_n - _2960;
    assign _2954 = ts_reg[2:0];
    assign _2956 = _2954 == _2801;
    assign _2962 = _2956 ? _2961 : ts_hi_m1_n;
    assign _97 = _2962;
    always @(posedge _438) begin
        if (_436)
            ts_hi_m1_n <= _2958;
        else
            ts_hi_m1_n <= _97;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3415 = ts_reg[31:3];
    assign _2980 = _2967 + _2474;
    assign _2976 = _2967 == _2801;
    assign _2977 = ~ _2976;
    assign _2974 = _946[0:0];
    assign _2978 = _2974 & _2977;
    assign _2981 = _2978 ? _2980 : _2967;
    assign _2971 = _946[0:0];
    assign _2972 = ~ _2971;
    assign _2969 = f_changed[0:0];
    assign _2968 = f_chg_now[0:0];
    assign _2970 = _2968 & _2969;
    assign _2973 = _2970 & _2972;
    assign _2983 = _2973 ? _2474 : _2981;
    assign _2964 = _460 == _1529;
    assign _2984 = _2964 ? _2983 : _2967;
    assign _98 = _2984;
    always @(posedge _438) begin
        if (_436)
            _2967 <= _1374;
        else
            _2967 <= _98;
    end
    assign _3406 = _946[0:0];
    assign _3408 = _3406 ? _2967 : _1374;
    assign _3001 = _2988 + _2474;
    assign _2997 = _2988 == _2801;
    assign _2998 = ~ _2997;
    assign _2995 = _946[1:1];
    assign _2999 = _2995 & _2998;
    assign _3002 = _2999 ? _3001 : _2988;
    assign _2992 = _946[1:1];
    assign _2993 = ~ _2992;
    assign _2990 = f_changed[1:1];
    assign _2989 = f_chg_now[1:1];
    assign _2991 = _2989 & _2990;
    assign _2994 = _2991 & _2993;
    assign _3004 = _2994 ? _2474 : _3002;
    assign _2985 = _460 == _1529;
    assign _3005 = _2985 ? _3004 : _2988;
    assign _99 = _3005;
    always @(posedge _438) begin
        if (_436)
            _2988 <= _1374;
        else
            _2988 <= _99;
    end
    assign _3403 = _946[1:1];
    assign _3405 = _3403 ? _2988 : _1374;
    assign _3409 = _3365 ? _3408 : _3405;
    assign _3022 = _3009 + _2474;
    assign _3018 = _3009 == _2801;
    assign _3019 = ~ _3018;
    assign _3016 = _946[2:2];
    assign _3020 = _3016 & _3019;
    assign _3023 = _3020 ? _3022 : _3009;
    assign _3013 = _946[2:2];
    assign _3014 = ~ _3013;
    assign _3011 = f_changed[2:2];
    assign _3010 = f_chg_now[2:2];
    assign _3012 = _3010 & _3011;
    assign _3015 = _3012 & _3014;
    assign _3025 = _3015 ? _2474 : _3023;
    assign _3006 = _460 == _1529;
    assign _3026 = _3006 ? _3025 : _3009;
    assign _100 = _3026;
    always @(posedge _438) begin
        if (_436)
            _3009 <= _1374;
        else
            _3009 <= _100;
    end
    assign _3399 = _946[2:2];
    assign _3401 = _3399 ? _3009 : _1374;
    assign _3043 = _3030 + _2474;
    assign _3039 = _3030 == _2801;
    assign _3040 = ~ _3039;
    assign _3037 = _946[3:3];
    assign _3041 = _3037 & _3040;
    assign _3044 = _3041 ? _3043 : _3030;
    assign _3034 = _946[3:3];
    assign _3035 = ~ _3034;
    assign _3032 = f_changed[3:3];
    assign _3031 = f_chg_now[3:3];
    assign _3033 = _3031 & _3032;
    assign _3036 = _3033 & _3035;
    assign _3046 = _3036 ? _2474 : _3044;
    assign _3027 = _460 == _1529;
    assign _3047 = _3027 ? _3046 : _3030;
    assign _101 = _3047;
    always @(posedge _438) begin
        if (_436)
            _3030 <= _1374;
        else
            _3030 <= _101;
    end
    assign _3396 = _946[3:3];
    assign _3398 = _3396 ? _3030 : _1374;
    assign _3402 = _3368 ? _3401 : _3398;
    assign _3410 = _3367 ? _3409 : _3402;
    assign _3064 = _3051 + _2474;
    assign _3060 = _3051 == _2801;
    assign _3061 = ~ _3060;
    assign _3058 = _946[4:4];
    assign _3062 = _3058 & _3061;
    assign _3065 = _3062 ? _3064 : _3051;
    assign _3055 = _946[4:4];
    assign _3056 = ~ _3055;
    assign _3053 = f_changed[4:4];
    assign _3052 = f_chg_now[4:4];
    assign _3054 = _3052 & _3053;
    assign _3057 = _3054 & _3056;
    assign _3067 = _3057 ? _2474 : _3065;
    assign _3048 = _460 == _1529;
    assign _3068 = _3048 ? _3067 : _3051;
    assign _102 = _3068;
    always @(posedge _438) begin
        if (_436)
            _3051 <= _1374;
        else
            _3051 <= _102;
    end
    assign _3391 = _946[4:4];
    assign _3393 = _3391 ? _3051 : _1374;
    assign _3085 = _3072 + _2474;
    assign _3081 = _3072 == _2801;
    assign _3082 = ~ _3081;
    assign _3079 = _946[5:5];
    assign _3083 = _3079 & _3082;
    assign _3086 = _3083 ? _3085 : _3072;
    assign _3076 = _946[5:5];
    assign _3077 = ~ _3076;
    assign _3074 = f_changed[5:5];
    assign _3073 = f_chg_now[5:5];
    assign _3075 = _3073 & _3074;
    assign _3078 = _3075 & _3077;
    assign _3088 = _3078 ? _2474 : _3086;
    assign _3069 = _460 == _1529;
    assign _3089 = _3069 ? _3088 : _3072;
    assign _103 = _3089;
    always @(posedge _438) begin
        if (_436)
            _3072 <= _1374;
        else
            _3072 <= _103;
    end
    assign _3388 = _946[5:5];
    assign _3390 = _3388 ? _3072 : _1374;
    assign _3394 = _3372 ? _3393 : _3390;
    assign _3106 = _3093 + _2474;
    assign _3102 = _3093 == _2801;
    assign _3103 = ~ _3102;
    assign _3100 = _946[6:6];
    assign _3104 = _3100 & _3103;
    assign _3107 = _3104 ? _3106 : _3093;
    assign _3097 = _946[6:6];
    assign _3098 = ~ _3097;
    assign _3095 = f_changed[6:6];
    assign _3094 = f_chg_now[6:6];
    assign _3096 = _3094 & _3095;
    assign _3099 = _3096 & _3098;
    assign _3109 = _3099 ? _2474 : _3107;
    assign _3090 = _460 == _1529;
    assign _3110 = _3090 ? _3109 : _3093;
    assign _104 = _3110;
    always @(posedge _438) begin
        if (_436)
            _3093 <= _1374;
        else
            _3093 <= _104;
    end
    assign _3384 = _946[6:6];
    assign _3386 = _3384 ? _3093 : _1374;
    assign _3127 = _3114 + _2474;
    assign _3123 = _3114 == _2801;
    assign _3124 = ~ _3123;
    assign _3121 = _946[7:7];
    assign _3125 = _3121 & _3124;
    assign _3128 = _3125 ? _3127 : _3114;
    assign _3118 = _946[7:7];
    assign _3119 = ~ _3118;
    assign _3116 = f_changed[7:7];
    assign _3115 = f_chg_now[7:7];
    assign _3117 = _3115 & _3116;
    assign _3120 = _3117 & _3119;
    assign _3130 = _3120 ? _2474 : _3128;
    assign _3111 = _460 == _1529;
    assign _3131 = _3111 ? _3130 : _3114;
    assign _105 = _3131;
    always @(posedge _438) begin
        if (_436)
            _3114 <= _1374;
        else
            _3114 <= _105;
    end
    assign _3381 = _946[7:7];
    assign _3383 = _3381 ? _3114 : _1374;
    assign _3387 = _3375 ? _3386 : _3383;
    assign _3395 = _3374 ? _3394 : _3387;
    assign _3411 = _3371 ? _3410 : _3395;
    assign _3376 = _975[7:7];
    assign _3375 = _975[6:6];
    assign _3377 = _3375 | _3376;
    assign _3373 = _975[5:5];
    assign _3372 = _975[4:4];
    assign _3374 = _3372 | _3373;
    assign _3378 = _3374 | _3377;
    assign _3369 = _975[3:3];
    assign _3368 = _975[2:2];
    assign _3370 = _3368 | _3369;
    assign _3366 = _975[1:1];
    assign _3365 = _975[0:0];
    assign _3367 = _3365 | _3366;
    assign _3371 = _3367 | _3370;
    assign _3379 = _3371 | _3378;
    assign _3412 = _3379 ? _3411 : _1374;
    assign _3149 = _3136 + _2474;
    assign _3145 = _3136 == _2801;
    assign _3146 = ~ _3145;
    assign _3143 = f_changed[0:0];
    assign _3147 = _3143 & _3146;
    assign _3150 = _3147 ? _3149 : _3136;
    assign _3140 = f_changed[0:0];
    assign _3141 = ~ _3140;
    assign _3139 = f_chg_now[0:0];
    assign _3142 = _3139 & _3141;
    assign _3152 = _3142 ? _2474 : _3150;
    assign _3133 = _460 == _1530;
    assign _3138 = _3133 ? _1374 : _3136;
    assign _3132 = _460 == _1529;
    assign _3153 = _3132 ? _3152 : _3138;
    assign _106 = _3153;
    always @(posedge _438) begin
        if (_436)
            _3136 <= _1374;
        else
            _3136 <= _106;
    end
    assign _3354 = f_watch[0:0];
    assign _3353 = f_changed[0:0];
    assign _3355 = _3353 & _3354;
    assign _3357 = _3355 ? _3136 : _1374;
    assign _3171 = _3158 + _2474;
    assign _3167 = _3158 == _2801;
    assign _3168 = ~ _3167;
    assign _3165 = f_changed[1:1];
    assign _3169 = _3165 & _3168;
    assign _3172 = _3169 ? _3171 : _3158;
    assign _3162 = f_changed[1:1];
    assign _3163 = ~ _3162;
    assign _3161 = f_chg_now[1:1];
    assign _3164 = _3161 & _3163;
    assign _3174 = _3164 ? _2474 : _3172;
    assign _3155 = _460 == _1530;
    assign _3160 = _3155 ? _1374 : _3158;
    assign _3154 = _460 == _1529;
    assign _3175 = _3154 ? _3174 : _3160;
    assign _107 = _3175;
    always @(posedge _438) begin
        if (_436)
            _3158 <= _1374;
        else
            _3158 <= _107;
    end
    assign _3349 = f_watch[1:1];
    assign _3348 = f_changed[1:1];
    assign _3350 = _3348 & _3349;
    assign _3352 = _3350 ? _3158 : _1374;
    assign _3358 = _3352 < _3357;
    assign _3359 = _3358 ? _3357 : _3352;
    assign _3193 = _3180 + _2474;
    assign _3189 = _3180 == _2801;
    assign _3190 = ~ _3189;
    assign _3187 = f_changed[2:2];
    assign _3191 = _3187 & _3190;
    assign _3194 = _3191 ? _3193 : _3180;
    assign _3184 = f_changed[2:2];
    assign _3185 = ~ _3184;
    assign _3183 = f_chg_now[2:2];
    assign _3186 = _3183 & _3185;
    assign _3196 = _3186 ? _2474 : _3194;
    assign _3177 = _460 == _1530;
    assign _3182 = _3177 ? _1374 : _3180;
    assign _3176 = _460 == _1529;
    assign _3197 = _3176 ? _3196 : _3182;
    assign _108 = _3197;
    always @(posedge _438) begin
        if (_436)
            _3180 <= _1374;
        else
            _3180 <= _108;
    end
    assign _3342 = f_watch[2:2];
    assign _3341 = f_changed[2:2];
    assign _3343 = _3341 & _3342;
    assign _3345 = _3343 ? _3180 : _1374;
    assign _3215 = _3202 + _2474;
    assign _3211 = _3202 == _2801;
    assign _3212 = ~ _3211;
    assign _3209 = f_changed[3:3];
    assign _3213 = _3209 & _3212;
    assign _3216 = _3213 ? _3215 : _3202;
    assign _3206 = f_changed[3:3];
    assign _3207 = ~ _3206;
    assign _3205 = f_chg_now[3:3];
    assign _3208 = _3205 & _3207;
    assign _3218 = _3208 ? _2474 : _3216;
    assign _3199 = _460 == _1530;
    assign _3204 = _3199 ? _1374 : _3202;
    assign _3198 = _460 == _1529;
    assign _3219 = _3198 ? _3218 : _3204;
    assign _109 = _3219;
    always @(posedge _438) begin
        if (_436)
            _3202 <= _1374;
        else
            _3202 <= _109;
    end
    assign _3337 = f_watch[3:3];
    assign _3336 = f_changed[3:3];
    assign _3338 = _3336 & _3337;
    assign _3340 = _3338 ? _3202 : _1374;
    assign _3346 = _3340 < _3345;
    assign _3347 = _3346 ? _3345 : _3340;
    assign _3360 = _3347 < _3359;
    assign _3361 = _3360 ? _3359 : _3347;
    assign _3237 = _3224 + _2474;
    assign _3233 = _3224 == _2801;
    assign _3234 = ~ _3233;
    assign _3231 = f_changed[4:4];
    assign _3235 = _3231 & _3234;
    assign _3238 = _3235 ? _3237 : _3224;
    assign _3228 = f_changed[4:4];
    assign _3229 = ~ _3228;
    assign _3227 = f_chg_now[4:4];
    assign _3230 = _3227 & _3229;
    assign _3240 = _3230 ? _2474 : _3238;
    assign _3221 = _460 == _1530;
    assign _3226 = _3221 ? _1374 : _3224;
    assign _3220 = _460 == _1529;
    assign _3241 = _3220 ? _3240 : _3226;
    assign _110 = _3241;
    always @(posedge _438) begin
        if (_436)
            _3224 <= _1374;
        else
            _3224 <= _110;
    end
    assign _3328 = f_watch[4:4];
    assign _3327 = f_changed[4:4];
    assign _3329 = _3327 & _3328;
    assign _3331 = _3329 ? _3224 : _1374;
    assign _3259 = _3246 + _2474;
    assign _3255 = _3246 == _2801;
    assign _3256 = ~ _3255;
    assign _3253 = f_changed[5:5];
    assign _3257 = _3253 & _3256;
    assign _3260 = _3257 ? _3259 : _3246;
    assign _3250 = f_changed[5:5];
    assign _3251 = ~ _3250;
    assign _3249 = f_chg_now[5:5];
    assign _3252 = _3249 & _3251;
    assign _3262 = _3252 ? _2474 : _3260;
    assign _3243 = _460 == _1530;
    assign _3248 = _3243 ? _1374 : _3246;
    assign _3242 = _460 == _1529;
    assign _3263 = _3242 ? _3262 : _3248;
    assign _111 = _3263;
    always @(posedge _438) begin
        if (_436)
            _3246 <= _1374;
        else
            _3246 <= _111;
    end
    assign _3323 = f_watch[5:5];
    assign _3322 = f_changed[5:5];
    assign _3324 = _3322 & _3323;
    assign _3326 = _3324 ? _3246 : _1374;
    assign _3332 = _3326 < _3331;
    assign _3333 = _3332 ? _3331 : _3326;
    assign _3281 = _3268 + _2474;
    assign _3277 = _3268 == _2801;
    assign _3278 = ~ _3277;
    assign _3275 = f_changed[6:6];
    assign _3279 = _3275 & _3278;
    assign _3282 = _3279 ? _3281 : _3268;
    assign _3272 = f_changed[6:6];
    assign _3273 = ~ _3272;
    assign _3271 = f_chg_now[6:6];
    assign _3274 = _3271 & _3273;
    assign _3284 = _3274 ? _2474 : _3282;
    assign _3265 = _460 == _1530;
    assign _3270 = _3265 ? _1374 : _3268;
    assign _3264 = _460 == _1529;
    assign _3285 = _3264 ? _3284 : _3270;
    assign _112 = _3285;
    always @(posedge _438) begin
        if (_436)
            _3268 <= _1374;
        else
            _3268 <= _112;
    end
    assign _3316 = f_watch[6:6];
    assign _3315 = f_changed[6:6];
    assign _3317 = _3315 & _3316;
    assign _3319 = _3317 ? _3268 : _1374;
    assign _3303 = _3290 + _2474;
    assign _3299 = _3290 == _2801;
    assign _3300 = ~ _3299;
    assign _3297 = f_changed[7:7];
    assign _3301 = _3297 & _3300;
    assign _3304 = _3301 ? _3303 : _3290;
    assign _3294 = f_changed[7:7];
    assign _3295 = ~ _3294;
    assign _3293 = f_chg_now[7:7];
    assign _3296 = _3293 & _3295;
    assign _3306 = _3296 ? _2474 : _3304;
    assign _3287 = _460 == _1530;
    assign _3292 = _3287 ? _1374 : _3290;
    assign _3286 = _460 == _1529;
    assign _3307 = _3286 ? _3306 : _3292;
    assign _113 = _3307;
    always @(posedge _438) begin
        if (_436)
            _3290 <= _1374;
        else
            _3290 <= _113;
    end
    assign _3311 = f_watch[7:7];
    assign _3310 = f_changed[7:7];
    assign _3312 = _3310 & _3311;
    assign _3314 = _3312 ? _3290 : _1374;
    assign _3320 = _3314 < _3319;
    assign _3321 = _3320 ? _3319 : _3314;
    assign _3334 = _3321 < _3333;
    assign _3335 = _3334 ? _3333 : _3321;
    assign _3362 = _3335 < _3361;
    assign _3363 = _3362 ? _3361 : _3335;
    assign _3364 = f_unexp_now ? _3363 : _1374;
    assign _3413 = f_amb_now ? _3412 : _3364;
    assign _3308 = ts_reg[2:0];
    assign _3414 = _3308 < _3413;
    assign _3417 = _3414 ? ts_hi_m1 : _3415;
    assign _3419 = { _3417,
                     _3418 };
    assign _3423 = { _3419,
                     _1513,
                     _3422,
                     f_pins_s };
    always @(posedge _438) begin
        if (_436)
            _3426 <= _3488;
        else
            _3426 <= _3423;
    end
    assign _114 = _3426;
    always @(posedge _438) begin
        if (_436)
            _3450 <= _3488;
        else
            if (_3449)
                _3450 <= _114;
    end
    assign _3443 = _3441 + _2474;
    assign _3433 = _115 + _2294;
    assign _3431 = _115 - _2294;
    assign _3434 = _2944 ? _3433 : _3431;
    assign _2677 = _115 == _2259;
    assign _2943 = ~ _2677;
    assign _2944 = _234 & _2943;
    assign _3429 = _2944 ^ _3428;
    assign _3435 = _3429 ? _3434 : _115;
    always @(posedge _438) begin
        if (_436)
            _3438 <= _2299;
        else
            _3438 <= _3435;
    end
    assign _115 = _3438;
    assign _2934 = _115 == _2299;
    assign _3427 = ~ _2934;
    assign _117 = host_vlog_pop;
    assign _3428 = _117 & _3427;
    assign _3444 = _3428 ? _3443 : _3441;
    assign _118 = _3444;
    always @(posedge _438) begin
        if (_436)
            _3441 <= _1374;
        else
            _3441 <= _118;
    end
    always @* begin
        case (_3441)
        0:
            _3493 = _3450;
        1:
            _3493 = _3456;
        2:
            _3493 = _3462;
        3:
            _3493 = _3468;
        4:
            _3493 = _3474;
        5:
            _3493 = _3480;
        6:
            _3493 = _3486;
        default:
            _3493 = _3492;
        endcase
    end
    assign _3705 = 5'b11111;
    assign _3706 = _121 == _3705;
    assign _3707 = _3499 & _3706;
    always @(posedge _438) begin
        if (_436)
            _3708 <= _1538;
        else
            if (_3707)
                _3708 <= _238;
    end
    assign _3699 = 5'b11110;
    assign _3700 = _121 == _3699;
    assign _3701 = _3499 & _3700;
    always @(posedge _438) begin
        if (_436)
            _3702 <= _1538;
        else
            if (_3701)
                _3702 <= _238;
    end
    assign _3693 = 5'b11101;
    assign _3694 = _121 == _3693;
    assign _3695 = _3499 & _3694;
    always @(posedge _438) begin
        if (_436)
            _3696 <= _1538;
        else
            if (_3695)
                _3696 <= _238;
    end
    assign _3687 = 5'b11100;
    assign _3688 = _121 == _3687;
    assign _3689 = _3499 & _3688;
    always @(posedge _438) begin
        if (_436)
            _3690 <= _1538;
        else
            if (_3689)
                _3690 <= _238;
    end
    assign _3681 = 5'b11011;
    assign _3682 = _121 == _3681;
    assign _3683 = _3499 & _3682;
    always @(posedge _438) begin
        if (_436)
            _3684 <= _1538;
        else
            if (_3683)
                _3684 <= _238;
    end
    assign _3675 = 5'b11010;
    assign _3676 = _121 == _3675;
    assign _3677 = _3499 & _3676;
    always @(posedge _438) begin
        if (_436)
            _3678 <= _1538;
        else
            if (_3677)
                _3678 <= _238;
    end
    assign _3669 = 5'b11001;
    assign _3670 = _121 == _3669;
    assign _3671 = _3499 & _3670;
    always @(posedge _438) begin
        if (_436)
            _3672 <= _1538;
        else
            if (_3671)
                _3672 <= _238;
    end
    assign _3663 = 5'b11000;
    assign _3664 = _121 == _3663;
    assign _3665 = _3499 & _3664;
    always @(posedge _438) begin
        if (_436)
            _3666 <= _1538;
        else
            if (_3665)
                _3666 <= _238;
    end
    assign _3657 = 5'b10111;
    assign _3658 = _121 == _3657;
    assign _3659 = _3499 & _3658;
    always @(posedge _438) begin
        if (_436)
            _3660 <= _1538;
        else
            if (_3659)
                _3660 <= _238;
    end
    assign _3651 = 5'b10110;
    assign _3652 = _121 == _3651;
    assign _3653 = _3499 & _3652;
    always @(posedge _438) begin
        if (_436)
            _3654 <= _1538;
        else
            if (_3653)
                _3654 <= _238;
    end
    assign _3645 = 5'b10101;
    assign _3646 = _121 == _3645;
    assign _3647 = _3499 & _3646;
    always @(posedge _438) begin
        if (_436)
            _3648 <= _1538;
        else
            if (_3647)
                _3648 <= _238;
    end
    assign _3639 = 5'b10100;
    assign _3640 = _121 == _3639;
    assign _3641 = _3499 & _3640;
    always @(posedge _438) begin
        if (_436)
            _3642 <= _1538;
        else
            if (_3641)
                _3642 <= _238;
    end
    assign _3633 = 5'b10011;
    assign _3634 = _121 == _3633;
    assign _3635 = _3499 & _3634;
    always @(posedge _438) begin
        if (_436)
            _3636 <= _1538;
        else
            if (_3635)
                _3636 <= _238;
    end
    assign _3627 = 5'b10010;
    assign _3628 = _121 == _3627;
    assign _3629 = _3499 & _3628;
    always @(posedge _438) begin
        if (_436)
            _3630 <= _1538;
        else
            if (_3629)
                _3630 <= _238;
    end
    assign _3621 = 5'b10001;
    assign _3622 = _121 == _3621;
    assign _3623 = _3499 & _3622;
    always @(posedge _438) begin
        if (_436)
            _3624 <= _1538;
        else
            if (_3623)
                _3624 <= _238;
    end
    assign _3615 = 5'b10000;
    assign _3616 = _121 == _3615;
    assign _3617 = _3499 & _3616;
    always @(posedge _438) begin
        if (_436)
            _3618 <= _1538;
        else
            if (_3617)
                _3618 <= _238;
    end
    assign _3609 = 5'b01111;
    assign _3610 = _121 == _3609;
    assign _3611 = _3499 & _3610;
    always @(posedge _438) begin
        if (_436)
            _3612 <= _1538;
        else
            if (_3611)
                _3612 <= _238;
    end
    assign _3603 = 5'b01110;
    assign _3604 = _121 == _3603;
    assign _3605 = _3499 & _3604;
    always @(posedge _438) begin
        if (_436)
            _3606 <= _1538;
        else
            if (_3605)
                _3606 <= _238;
    end
    assign _3597 = 5'b01101;
    assign _3598 = _121 == _3597;
    assign _3599 = _3499 & _3598;
    always @(posedge _438) begin
        if (_436)
            _3600 <= _1538;
        else
            if (_3599)
                _3600 <= _238;
    end
    assign _3591 = 5'b01100;
    assign _3592 = _121 == _3591;
    assign _3593 = _3499 & _3592;
    always @(posedge _438) begin
        if (_436)
            _3594 <= _1538;
        else
            if (_3593)
                _3594 <= _238;
    end
    assign _3585 = 5'b01011;
    assign _3586 = _121 == _3585;
    assign _3587 = _3499 & _3586;
    always @(posedge _438) begin
        if (_436)
            _3588 <= _1538;
        else
            if (_3587)
                _3588 <= _238;
    end
    assign _3579 = 5'b01010;
    assign _3580 = _121 == _3579;
    assign _3581 = _3499 & _3580;
    always @(posedge _438) begin
        if (_436)
            _3582 <= _1538;
        else
            if (_3581)
                _3582 <= _238;
    end
    assign _3573 = 5'b01001;
    assign _3574 = _121 == _3573;
    assign _3575 = _3499 & _3574;
    always @(posedge _438) begin
        if (_436)
            _3576 <= _1538;
        else
            if (_3575)
                _3576 <= _238;
    end
    assign _3567 = 5'b01000;
    assign _3568 = _121 == _3567;
    assign _3569 = _3499 & _3568;
    always @(posedge _438) begin
        if (_436)
            _3570 <= _1538;
        else
            if (_3569)
                _3570 <= _238;
    end
    assign _3561 = 5'b00111;
    assign _3562 = _121 == _3561;
    assign _3563 = _3499 & _3562;
    always @(posedge _438) begin
        if (_436)
            _3564 <= _1538;
        else
            if (_3563)
                _3564 <= _238;
    end
    assign _3555 = 5'b00110;
    assign _3556 = _121 == _3555;
    assign _3557 = _3499 & _3556;
    always @(posedge _438) begin
        if (_436)
            _3558 <= _1538;
        else
            if (_3557)
                _3558 <= _238;
    end
    assign _3549 = 5'b00101;
    assign _3550 = _121 == _3549;
    assign _3551 = _3499 & _3550;
    always @(posedge _438) begin
        if (_436)
            _3552 <= _1538;
        else
            if (_3551)
                _3552 <= _238;
    end
    assign _3543 = 5'b00100;
    assign _3544 = _121 == _3543;
    assign _3545 = _3499 & _3544;
    always @(posedge _438) begin
        if (_436)
            _3546 <= _1538;
        else
            if (_3545)
                _3546 <= _238;
    end
    assign _3537 = 5'b00011;
    assign _3538 = _121 == _3537;
    assign _3539 = _3499 & _3538;
    always @(posedge _438) begin
        if (_436)
            _3540 <= _1538;
        else
            if (_3539)
                _3540 <= _238;
    end
    assign _3531 = 5'b00010;
    assign _3532 = _121 == _3531;
    assign _3533 = _3499 & _3532;
    always @(posedge _438) begin
        if (_436)
            _3534 <= _1538;
        else
            if (_3533)
                _3534 <= _238;
    end
    assign _3526 = _121 == _2923;
    assign _3527 = _3499 & _3526;
    always @(posedge _438) begin
        if (_436)
            _3528 <= _1538;
        else
            if (_3527)
                _3528 <= _238;
    end
    assign _3506 = f_rx_rc[4:0];
    assign _3507 = _3505 + _3506;
    assign _3501 = _121 + _2923;
    assign _3502 = _3499 ? _3501 : _121;
    assign _3508 = _235 ? _3507 : _3502;
    always @(posedge _438) begin
        if (_436)
            _3511 <= _2921;
        else
            _3511 <= _3508;
    end
    assign _121 = _3511;
    assign _3520 = _121 == _2921;
    assign _3521 = _3499 & _3520;
    always @(posedge _438) begin
        if (_436)
            _3522 <= _1538;
        else
            if (_3521)
                _3522 <= _238;
    end
    assign _3515 = _3505 + _2923;
    assign _3516 = _3513 ? _3515 : _3505;
    assign _122 = _3516;
    always @(posedge _438) begin
        if (_436)
            _3505 <= _2921;
        else
            _3505 <= _122;
    end
    always @* begin
        case (_3505)
        0:
            _3709 = _3522;
        1:
            _3709 = _3528;
        2:
            _3709 = _3534;
        3:
            _3709 = _3540;
        4:
            _3709 = _3546;
        5:
            _3709 = _3552;
        6:
            _3709 = _3558;
        7:
            _3709 = _3564;
        8:
            _3709 = _3570;
        9:
            _3709 = _3576;
        10:
            _3709 = _3582;
        11:
            _3709 = _3588;
        12:
            _3709 = _3594;
        13:
            _3709 = _3600;
        14:
            _3709 = _3606;
        15:
            _3709 = _3612;
        16:
            _3709 = _3618;
        17:
            _3709 = _3624;
        18:
            _3709 = _3630;
        19:
            _3709 = _3636;
        20:
            _3709 = _3642;
        21:
            _3709 = _3648;
        22:
            _3709 = _3654;
        23:
            _3709 = _3660;
        24:
            _3709 = _3666;
        25:
            _3709 = _3672;
        26:
            _3709 = _3678;
        27:
            _3709 = _3684;
        28:
            _3709 = _3690;
        29:
            _3709 = _3696;
        30:
            _3709 = _3702;
        default:
            _3709 = _3708;
        endcase
    end
    assign _3710 = 32'b00000000000000000000000000000001;
    assign _3711 = ts_reg + _3710;
    assign _126 = _3711;
    always @(posedge _438) begin
        if (_436)
            ts_reg <= _2941;
        else
            ts_reg <= _126;
    end
    assign _3713 = 2'b00;
    assign _3420 = { _2898,
                     f_unexp_now };
    assign _3422 = f_amb_now ? _3713 : _3420;
    always @(posedge _438) begin
        if (_436)
            _3714 <= _3713;
        else
            _3714 <= _3422;
    end
    always @(posedge _438) begin
        if (_436)
            _3717 <= _1366;
        else
            _3717 <= f_viol_now;
    end
    always @(posedge _438) begin
        if (_436)
            _3720 <= _3713;
        else
            _3720 <= f_winner;
    end
    always @(posedge _438) begin
        if (_436)
            _3723 <= _1366;
        else
            _3723 <= _1505;
    end
    assign _3724 = _564[60:60];
    assign _3725 = f_in_eval & _3724;
    assign _3726 = ~ _1563;
    assign _3873 = _139 & _3872;
    assign _3874 = ~ _3873;
    assign _3748 = _564[23:16];
    assign _3746 = _969[86:79];
    assign _3745 = _963[86:79];
    assign _3744 = _957[86:79];
    assign _3743 = _476[86:79];
    always @* begin
        case (f_winner)
        0:
            _3747 = _3743;
        1:
            _3747 = _3744;
        2:
            _3747 = _3745;
        default:
            _3747 = _3746;
        endcase
    end
    assign _3749 = f_entry_now ? _3748 : _3747;
    assign _3750 = _3749 & f_a_mask;
    assign _3741 = ~ f_a_mask;
    assign _3742 = f_poe & _3741;
    assign _3751 = _3742 | _3750;
    assign _3791 = _3751 | _3790;
    assign _3792 = _3730 ? _3791 : f_poe;
    assign _3794 = _445 ? _1538 : _3792;
    assign _3796 = _2836 ? _1538 : _3794;
    assign _136 = _3796;
    always @(posedge _438) begin
        if (_436)
            f_poe <= _1538;
        else
            f_poe <= _136;
    end
    assign _3875 = f_poe & _3874;
    assign _139 = host_open_drain;
    assign _6168 = ~ _139;
    assign _3870 = f_lane1_out & _3864;
    assign _3869 = ~ f_lane1_out;
    assign _3867 = ~ f_lane0_out;
    assign _3868 = _3867 & _3864;
    assign _3866 = f_lane0_out & _3864;
    assign _3865 = ~ f_lane0_out;
    assign _3864 = f_pout[0:0];
    assign _3863 = _455[2:0];
    always @* begin
        case (_3863)
        0:
            _3871 = _3864;
        1:
            _3871 = f_lane0_out;
        2:
            _3871 = _3865;
        3:
            _3871 = _3866;
        4:
            _3871 = _3868;
        5:
            _3871 = f_lane1_out;
        6:
            _3871 = _3869;
        default:
            _3871 = _3870;
        endcase
    end
    assign _3861 = f_lane1_out & _3855;
    assign _3860 = ~ f_lane1_out;
    assign _3858 = ~ f_lane0_out;
    assign _3859 = _3858 & _3855;
    assign _3857 = f_lane0_out & _3855;
    assign _3856 = ~ f_lane0_out;
    assign _3855 = f_pout[1:1];
    assign _3854 = _455[5:3];
    always @* begin
        case (_3854)
        0:
            _3862 = _3855;
        1:
            _3862 = f_lane0_out;
        2:
            _3862 = _3856;
        3:
            _3862 = _3857;
        4:
            _3862 = _3859;
        5:
            _3862 = f_lane1_out;
        6:
            _3862 = _3860;
        default:
            _3862 = _3861;
        endcase
    end
    assign _3852 = f_lane1_out & _3846;
    assign _3851 = ~ f_lane1_out;
    assign _3849 = ~ f_lane0_out;
    assign _3850 = _3849 & _3846;
    assign _3848 = f_lane0_out & _3846;
    assign _3847 = ~ f_lane0_out;
    assign _3846 = f_pout[2:2];
    assign _3845 = _455[8:6];
    always @* begin
        case (_3845)
        0:
            _3853 = _3846;
        1:
            _3853 = f_lane0_out;
        2:
            _3853 = _3847;
        3:
            _3853 = _3848;
        4:
            _3853 = _3850;
        5:
            _3853 = f_lane1_out;
        6:
            _3853 = _3851;
        default:
            _3853 = _3852;
        endcase
    end
    assign _3843 = f_lane1_out & _3837;
    assign _3842 = ~ f_lane1_out;
    assign _3840 = ~ f_lane0_out;
    assign _3841 = _3840 & _3837;
    assign _3839 = f_lane0_out & _3837;
    assign _3838 = ~ f_lane0_out;
    assign _3837 = f_pout[3:3];
    assign _3836 = _455[11:9];
    always @* begin
        case (_3836)
        0:
            _3844 = _3837;
        1:
            _3844 = f_lane0_out;
        2:
            _3844 = _3838;
        3:
            _3844 = _3839;
        4:
            _3844 = _3841;
        5:
            _3844 = f_lane1_out;
        6:
            _3844 = _3842;
        default:
            _3844 = _3843;
        endcase
    end
    assign _3834 = f_lane1_out & _3828;
    assign _3833 = ~ f_lane1_out;
    assign _3831 = ~ f_lane0_out;
    assign _3832 = _3831 & _3828;
    assign _3830 = f_lane0_out & _3828;
    assign _3829 = ~ f_lane0_out;
    assign _3828 = f_pout[4:4];
    assign _3827 = _455[14:12];
    always @* begin
        case (_3827)
        0:
            _3835 = _3828;
        1:
            _3835 = f_lane0_out;
        2:
            _3835 = _3829;
        3:
            _3835 = _3830;
        4:
            _3835 = _3832;
        5:
            _3835 = f_lane1_out;
        6:
            _3835 = _3833;
        default:
            _3835 = _3834;
        endcase
    end
    assign _3825 = f_lane1_out & _3819;
    assign _3824 = ~ f_lane1_out;
    assign _3822 = ~ f_lane0_out;
    assign _3823 = _3822 & _3819;
    assign _3821 = f_lane0_out & _3819;
    assign _3820 = ~ f_lane0_out;
    assign _3819 = f_pout[5:5];
    assign _3818 = _455[17:15];
    always @* begin
        case (_3818)
        0:
            _3826 = _3819;
        1:
            _3826 = f_lane0_out;
        2:
            _3826 = _3820;
        3:
            _3826 = _3821;
        4:
            _3826 = _3823;
        5:
            _3826 = f_lane1_out;
        6:
            _3826 = _3824;
        default:
            _3826 = _3825;
        endcase
    end
    assign _3816 = f_lane1_out & _3810;
    assign _3815 = ~ f_lane1_out;
    assign _3813 = ~ f_lane0_out;
    assign _3814 = _3813 & _3810;
    assign _3812 = f_lane0_out & _3810;
    assign _3811 = ~ f_lane0_out;
    assign _3810 = f_pout[6:6];
    assign _3809 = _455[20:18];
    always @* begin
        case (_3809)
        0:
            _3817 = _3810;
        1:
            _3817 = f_lane0_out;
        2:
            _3817 = _3811;
        3:
            _3817 = _3812;
        4:
            _3817 = _3814;
        5:
            _3817 = f_lane1_out;
        6:
            _3817 = _3815;
        default:
            _3817 = _3816;
        endcase
    end
    assign _3807 = f_lane1_out & _3801;
    assign _3806 = ~ f_lane1_out;
    assign _3804 = ~ f_lane0_out;
    assign _3805 = _3804 & _3801;
    assign _3803 = f_lane0_out & _3801;
    assign _3802 = ~ f_lane0_out;
    assign _6159 = _6158[3:0];
    assign _6161 = { _6159,
                     _2299 };
    assign _6155 = _6154[5:0];
    assign _6157 = { _6155,
                     _3713 };
    assign _6151 = f_tx_sr[6:0];
    assign _6153 = { _6151,
                     _1366 };
    assign _6150 = f_w_tx_pin[0:0];
    assign _6154 = _6150 ? _6153 : f_tx_sr;
    assign _6149 = f_w_tx_pin[1:1];
    assign _6158 = _6149 ? _6157 : _6154;
    assign _6148 = f_w_tx_pin[2:2];
    assign _6162 = _6148 ? _6161 : _6158;
    assign _6163 = _6162 & _3790;
    assign _3786 = _3785[3:0];
    assign _3788 = { _3786,
                     _2299 };
    assign _3782 = _3781[5:0];
    assign _3784 = { _3782,
                     _3713 };
    assign _3778 = _3777[6:0];
    assign _3780 = { _3778,
                     _1366 };
    assign _3775 = 8'b00001111;
    assign _3774 = 8'b00000011;
    always @* begin
        case (_3772)
        0:
            _3777 = _2572;
        1:
            _3777 = _3774;
        2:
            _3777 = _3775;
        default:
            _3777 = _1536;
        endcase
    end
    assign _3767 = f_w_tx_pin[0:0];
    assign _3781 = _3767 ? _3780 : _3777;
    assign _3766 = f_w_tx_pin[1:1];
    assign _3785 = _3766 ? _3784 : _3781;
    assign _3765 = f_w_tx_pin[2:2];
    assign _3789 = _3765 ? _3788 : _3785;
    assign _3752 = ~ f_entry_now;
    assign f_a_tx_en = _3752 & _3757;
    assign _3790 = f_a_tx_en ? _3789 : _1538;
    assign _6146 = ~ _3790;
    assign _6142 = _564[15:8];
    assign _6140 = _969[78:71];
    assign _6139 = _963[78:71];
    assign _6138 = _957[78:71];
    assign _6137 = _476[78:71];
    always @* begin
        case (f_winner)
        0:
            _6141 = _6137;
        1:
            _6141 = _6138;
        2:
            _6141 = _6139;
        default:
            _6141 = _6140;
        endcase
    end
    assign _6143 = f_entry_now ? _6142 : _6141;
    assign _6144 = _6143 & f_a_mask;
    assign _3739 = _564[7:0];
    assign _3737 = _969[70:63];
    assign _3736 = _963[70:63];
    assign _3735 = _957[70:63];
    assign _3734 = _476[70:63];
    always @* begin
        case (f_winner)
        0:
            _3738 = _3734;
        1:
            _3738 = _3735;
        2:
            _3738 = _3736;
        default:
            _3738 = _3737;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3739 : _3738;
    assign _6135 = ~ f_a_mask;
    assign _6136 = f_pout & _6135;
    assign _6145 = _6136 | _6144;
    assign _6147 = _6145 & _6146;
    assign _6164 = _6147 | _6163;
    assign _3728 = _898 == _3713;
    assign f_drive = _3728 | _900;
    assign _3730 = f_act_en & f_drive;
    assign _6165 = _3730 ? _6164 : f_pout;
    assign _2784 = { gnd,
                     _149 };
    assign _2785 = _2784 < _1586;
    assign _2782 = { gnd,
                     _147 };
    assign _2783 = _2782 < _1586;
    assign _2786 = _2783 & _2785;
    assign _141 = host_crc_expect;
    assign _6128 = 32'b11111111111111111111111111111111;
    assign _3987 = 32'b11101101101110001000001100100000;
    assign _3985 = _3979[31:1];
    assign _3986 = { _1366,
                     _3985 };
    assign _3988 = _3986 ^ _3987;
    assign _3982 = _3979[31:1];
    assign _3983 = { _1366,
                     _3982 };
    assign _3975 = _3969[31:1];
    assign _3976 = { _1366,
                     _3975 };
    assign _3978 = _3976 ^ _3987;
    assign _3972 = _3969[31:1];
    assign _3973 = { _1366,
                     _3972 };
    assign _3965 = _3959[31:1];
    assign _3966 = { _1366,
                     _3965 };
    assign _3968 = _3966 ^ _3987;
    assign _3962 = _3959[31:1];
    assign _3963 = { _1366,
                     _3962 };
    assign _3955 = _3949[31:1];
    assign _3956 = { _1366,
                     _3955 };
    assign _3958 = _3956 ^ _3987;
    assign _3952 = _3949[31:1];
    assign _3953 = { _1366,
                     _3952 };
    assign _3945 = _3939[31:1];
    assign _3946 = { _1366,
                     _3945 };
    assign _3948 = _3946 ^ _3987;
    assign _3942 = _3939[31:1];
    assign _3943 = { _1366,
                     _3942 };
    assign _3935 = _3929[31:1];
    assign _3936 = { _1366,
                     _3935 };
    assign _3938 = _3936 ^ _3987;
    assign _3932 = _3929[31:1];
    assign _3933 = { _1366,
                     _3932 };
    assign _3925 = _3919[31:1];
    assign _3926 = { _1366,
                     _3925 };
    assign _3928 = _3926 ^ _3987;
    assign _3922 = _3919[31:1];
    assign _3923 = { _1366,
                     _3922 };
    assign _3915 = _3909[31:1];
    assign _3916 = { _1366,
                     _3915 };
    assign _3918 = _3916 ^ _3987;
    assign _3912 = _3909[31:1];
    assign _3913 = { _1366,
                     _3912 };
    assign _3906 = _427[127:120];
    assign _3905 = _427[119:112];
    assign _3904 = _427[111:104];
    assign _3903 = _427[103:96];
    assign _3902 = _427[95:88];
    assign _3901 = _427[87:80];
    assign _3900 = _427[79:72];
    assign _3899 = _427[71:64];
    assign _3898 = _427[63:56];
    assign _3897 = _427[55:48];
    assign _3896 = _427[47:40];
    assign _3895 = _427[39:32];
    assign _3894 = _427[31:24];
    assign _3893 = _427[23:16];
    assign _3892 = _427[15:8];
    assign _3891 = _427[7:0];
    assign _3888 = f_sw_cnt[3:0];
    assign _3890 = _3888 - _2294;
    always @* begin
        case (_3890)
        0:
            _3907 = _3891;
        1:
            _3907 = _3892;
        2:
            _3907 = _3893;
        3:
            _3907 = _3894;
        4:
            _3907 = _3895;
        5:
            _3907 = _3896;
        6:
            _3907 = _3897;
        7:
            _3907 = _3898;
        8:
            _3907 = _3899;
        9:
            _3907 = _3900;
        10:
            _3907 = _3901;
        11:
            _3907 = _3902;
        12:
            _3907 = _3903;
        13:
            _3907 = _3904;
        14:
            _3907 = _3905;
        default:
            _3907 = _3906;
        endcase
    end
    assign _3887 = 24'b000000000000000000000000;
    assign _3908 = { _3887,
                     _3907 };
    assign _3885 = f_sw_cnt == _1381;
    assign _3886 = ~ _3885;
    assign _3990 = _3886 ? _3989 : _3883;
    assign _3883 = _3878 ? _6128 : _3881;
    assign _3991 = f_sweeping ? _3990 : _3883;
    assign _142 = _3991;
    always @(posedge _438) begin
        if (_436)
            _3881 <= _6128;
        else
            _3881 <= _142;
    end
    assign _3909 = _3881 ^ _3908;
    assign _3910 = _3909[0:0];
    assign _3919 = _3910 ? _3918 : _3913;
    assign _3920 = _3919[0:0];
    assign _3929 = _3920 ? _3928 : _3923;
    assign _3930 = _3929[0:0];
    assign _3939 = _3930 ? _3938 : _3933;
    assign _3940 = _3939[0:0];
    assign _3949 = _3940 ? _3948 : _3943;
    assign _3950 = _3949[0:0];
    assign _3959 = _3950 ? _3958 : _3953;
    assign _3960 = _3959[0:0];
    assign _3969 = _3960 ? _3968 : _3963;
    assign _3970 = _3969[0:0];
    assign _3979 = _3970 ? _3978 : _3973;
    assign _3980 = _3979[0:0];
    assign _3989 = _3980 ? _3988 : _3983;
    assign _6129 = _3989 ^ _6128;
    assign f_sw_match = _6129 == _141;
    assign _6131 = f_sw_last ? f_sw_match : _6127;
    assign _6133 = _6115 ? _1366 : _6131;
    assign _6122 = f_store_we | _145;
    assign _6123 = _6122 | f_spec_we;
    assign _6125 = _6123 ? _1366 : f_image_valid;
    assign _6127 = _3878 ? _1366 : _6125;
    assign _3994 = 13'b0000000000001;
    assign _3995 = f_sw_cnt + _3994;
    assign _3993 = _3878 ? _1381 : f_sw_cnt;
    assign _3996 = f_sweeping ? _3995 : _3993;
    assign _143 = _3996;
    always @(posedge _438) begin
        if (_436)
            f_sw_cnt <= _1381;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1588;
    assign _6118 = f_sw_last ? _1366 : _6111;
    assign _145 = host_crc_expect_we;
    assign _6112 = _452 | _336;
    assign _6113 = _6112 | _145;
    assign _6114 = _6113 | f_spec_we;
    assign _6115 = f_sweeping & _6114;
    assign _6120 = _6115 ? _1366 : _6118;
    assign _3877 = ~ f_sweeping;
    assign _6104 = f_entry_now ? _1530 : _460;
    assign _6100 = _4012 ? _1529 : _460;
    assign _2910 = 2'b11;
    assign _6091 = f_policy == _2910;
    assign _6093 = _6091 ? _3713 : _460;
    assign _6090 = f_policy == _1530;
    assign _6095 = _6090 ? _1529 : _6093;
    assign _6089 = f_policy == _3713;
    assign _6097 = _6089 ? _3713 : _6095;
    assign _6098 = f_viol_now ? _6097 : _460;
    assign _1500 = f_chgmask3 & f_multi_eff;
    assign _1502 = _1500 == _1538;
    assign _1493 = _1448 == _1363;
    assign _1488 = 16'b0000000000000000;
    assign _1489 = _1448 == _1488;
    assign _1490 = _1489 & _1470;
    assign _1487 = _1414 == _1444;
    assign _1491 = _1487 | _1490;
    assign _1494 = _1413 ? _1493 : _1491;
    assign _1484 = _927[3:0];
    assign _1486 = _1484 == _2299;
    assign _1495 = _1486 | _1494;
    assign _1482 = _1448 == _1363;
    assign _1478 = _1448 == _1488;
    assign _1479 = _1478 & _1470;
    assign _1476 = _1414 == _1444;
    assign _1480 = _1476 | _1479;
    assign _1483 = _1413 ? _1482 : _1480;
    assign _1474 = _1430 == _1363;
    assign _1469 = { _1381,
                     f_adjage3 };
    assign _1470 = _1411 < _1469;
    assign _1467 = _1430 == _1488;
    assign _1471 = _1467 & _1470;
    assign _1465 = _1414 == _1427;
    assign _1472 = _1465 | _1471;
    assign _1475 = _1413 ? _1474 : _1472;
    assign _1464 = _969[104:103];
    always @* begin
        case (_1464)
        0:
            _1496 = vdd;
        1:
            _1496 = _1475;
        2:
            _1496 = _1483;
        default:
            _1496 = _1495;
        endcase
    end
    assign _1463 = ~ _900;
    assign _1497 = _1463 | _1496;
    assign _1456 = _969[62:62];
    assign _1455 = _1453 == _2299;
    assign _1457 = _1455 & _1456;
    assign _1458 = _1457 & f_tx_last;
    assign _1459 = ~ _1458;
    assign _1453 = _969[61:58];
    always @* begin
        case (_1453)
        0:
            _1460 = _1459;
        1:
            _1460 = _827;
        2:
            _1460 = _831;
        3:
            _1460 = _835;
        4:
            _1460 = f_tx_empty;
        5:
            _1460 = _839;
        6:
            _1460 = f_flag6;
        7:
            _1460 = _856;
        8:
            _1460 = _861;
        9:
            _1460 = _864;
        10:
            _1460 = _867;
        11:
            _1460 = _870;
        12:
            _1460 = _875;
        13:
            _1460 = _878;
        14:
            _1460 = _889;
        default:
            _1460 = _892;
        endcase
    end
    assign _1461 = _1460 ^ _1456;
    assign _1448 = _969[57:42];
    assign _1450 = _1448 == _1363;
    assign _1443 = 17'b00000000000000000;
    assign _1438 = _427[73:58];
    assign _1437 = _465[73:58];
    assign _1435 = f_beat == _2444;
    assign _1436 = f_in_fetch & _1435;
    assign _1439 = _1436 ? _1438 : _1437;
    assign _1440 = { gnd,
                     _1439 };
    assign _1441 = _1440 + _1423;
    always @(posedge _438) begin
        if (_436)
            _1444 <= _1443;
        else
            _1444 <= _1441;
    end
    assign _1445 = _1444 < _1414;
    assign _1446 = ~ _1445;
    assign _1430 = _969[41:26];
    assign _1432 = _1430 == _1488;
    assign _1422 = 14'b00000000000000;
    assign _1423 = { _1422,
                     _1350 };
    assign _1419 = _427[57:42];
    assign _1418 = _465[57:42];
    assign _1416 = f_beat == _2444;
    assign _1417 = f_in_fetch & _1416;
    assign _1420 = _1417 ? _1419 : _1418;
    assign _1421 = { gnd,
                     _1420 };
    assign _1424 = _1421 + _1423;
    always @(posedge _438) begin
        if (_436)
            _1427 <= _1443;
        else
            _1427 <= _1424;
    end
    assign _1414 = { gnd,
                     _1411 };
    assign _1428 = _1414 < _1427;
    assign _1429 = ~ _1428;
    assign _1433 = _1429 | _1432;
    assign _1447 = _1433 & _1446;
    assign _1356 = _969[25:24];
    always @* begin
        case (_1356)
        0:
            _1411 = f_clk0;
        1:
            _1411 = _519;
        2:
            _1411 = _522;
        default:
            _1411 = _522;
        endcase
    end
    assign _1413 = _1411 == _1363;
    assign _1451 = _1413 ? _1450 : _1447;
    assign _1405 = f_changed_all & f_chgmask3;
    assign _1407 = _1405 == _1538;
    assign _1408 = ~ _1407;
    assign _1404 = f_chgmask3 == _1538;
    assign _1409 = _1404 | _1408;
    assign _1398 = _969[7:0];
    assign _1396 = _969[15:8];
    assign _1397 = f_pins_s ^ _1396;
    assign _1399 = _1397 & _1398;
    assign _1401 = _1399 == _1538;
    assign _1402 = f_valid3 & _1401;
    assign _1410 = _1402 & _1409;
    assign _1452 = _1410 & _1451;
    assign _1462 = _1452 & _1461;
    assign _1498 = _1462 & _1497;
    assign _1499 = f_in_eval & _1498;
    assign _1503 = _1499 & _1502;
    assign f_fire3 = _1503 & _984;
    assign _949 = f_chgmask0 & f_multi_eff;
    assign _951 = _949 == _1538;
    assign _937 = _808 == _1363;
    assign _933 = _808 == _1488;
    assign _934 = _933 & _911;
    assign _931 = _527 == _804;
    assign _935 = _931 | _934;
    assign _938 = _525 ? _937 : _935;
    assign _928 = _927[3:0];
    assign _930 = _928 == _2299;
    assign _939 = _930 | _938;
    assign _923 = _808 == _1363;
    assign _919 = _808 == _1488;
    assign _920 = _919 & _911;
    assign _917 = _527 == _804;
    assign _921 = _917 | _920;
    assign _924 = _525 ? _923 : _921;
    assign _915 = _790 == _1363;
    assign _910 = { _1381,
                    f_adjage0 };
    assign _911 = _523 < _910;
    assign _905 = _790 == _1488;
    assign _912 = _905 & _911;
    assign _903 = _527 == _787;
    assign _913 = _903 | _912;
    assign _916 = _525 ? _915 : _913;
    assign _902 = _476[104:103];
    always @* begin
        case (_902)
        0:
            _940 = vdd;
        1:
            _940 = _916;
        2:
            _940 = _924;
        default:
            _940 = _939;
        endcase
    end
    assign _901 = ~ _900;
    assign _941 = _901 | _940;
    assign _816 = _476[62:62];
    assign _815 = _813 == _2299;
    assign _817 = _815 & _816;
    assign _821 = _817 & f_tx_last;
    assign _822 = ~ _821;
    assign _813 = _476[61:58];
    always @* begin
        case (_813)
        0:
            _893 = _822;
        1:
            _893 = _827;
        2:
            _893 = _831;
        3:
            _893 = _835;
        4:
            _893 = f_tx_empty;
        5:
            _893 = _839;
        6:
            _893 = f_flag6;
        7:
            _893 = _856;
        8:
            _893 = _861;
        9:
            _893 = _864;
        10:
            _893 = _867;
        11:
            _893 = _870;
        12:
            _893 = _875;
        13:
            _893 = _878;
        14:
            _893 = _889;
        default:
            _893 = _892;
        endcase
    end
    assign _894 = _893 ^ _816;
    assign _808 = _476[57:42];
    assign _810 = _808 == _1363;
    assign _798 = _427[121:106];
    assign _797 = _474[121:106];
    assign _795 = f_beat == _2474;
    assign _796 = f_in_fetch & _795;
    assign _799 = _796 ? _798 : _797;
    assign _800 = { gnd,
                    _799 };
    assign _801 = _800 + _783;
    always @(posedge _438) begin
        if (_436)
            _804 <= _1443;
        else
            _804 <= _801;
    end
    assign _805 = _804 < _527;
    assign _806 = ~ _805;
    assign _790 = _476[41:26];
    assign _792 = _790 == _1488;
    assign _783 = { _1422,
                    _782 };
    assign _537 = _427[105:90];
    assign _536 = _474[105:90];
    assign _534 = f_beat == _2474;
    assign _535 = f_in_fetch & _534;
    assign _538 = _535 ? _537 : _536;
    assign _539 = { gnd,
                    _538 };
    assign _784 = _539 + _783;
    always @(posedge _438) begin
        if (_436)
            _787 <= _1443;
        else
            _787 <= _784;
    end
    assign _527 = { gnd,
                    _523 };
    assign _788 = _527 < _787;
    assign _789 = ~ _788;
    assign _793 = _789 | _792;
    assign _807 = _793 & _806;
    assign _513 = _476[25:24];
    always @* begin
        case (_513)
        0:
            _523 = f_clk0;
        1:
            _523 = _519;
        2:
            _523 = _522;
        default:
            _523 = _522;
        endcase
    end
    assign _525 = _523 == _1363;
    assign _811 = _525 ? _810 : _807;
    assign _507 = f_changed_all & f_chgmask0;
    assign _509 = _507 == _1538;
    assign _510 = ~ _509;
    assign _493 = f_chgmask0 == _1538;
    assign _511 = _493 | _510;
    assign _486 = _476[7:0];
    assign _484 = _476[15:8];
    assign _485 = f_pins_s ^ _484;
    assign _487 = _485 & _486;
    assign _489 = _487 == _1538;
    assign _464 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6074 = f_beat + _2474;
    assign _1512 = 6'b000000;
    assign _147 = host_start_loc;
    assign _4013 = _4012 ? _4010 : _1513;
    assign _149 = host_recover_loc;
    assign _4000 = _2836 ? _149 : _3999;
    assign _150 = _4000;
    always @(posedge _438) begin
        if (_436)
            _3999 <= _1512;
        else
            _3999 <= _150;
    end
    assign _4003 = f_policy == _1530;
    assign _4004 = _4003 ? _3999 : _1513;
    assign _4005 = f_viol_now ? _4004 : _1513;
    assign _4014 = _1505 ? _4013 : _4005;
    assign _4001 = _460 == _1530;
    assign _4015 = _4001 ? _4014 : _1513;
    assign _4016 = _2836 ? _147 : _4015;
    assign _151 = _4016;
    always @(posedge _438) begin
        if (_436)
            _1513 <= _1512;
        else
            _1513 <= _151;
    end
    assign _4009 = _969[110:105];
    assign _4008 = _963[110:105];
    assign _4007 = _957[110:105];
    assign _4006 = _476[110:105];
    always @* begin
        case (f_winner)
        0:
            _4010 = _4006;
        1:
            _4010 = _4007;
        2:
            _4010 = _4008;
        default:
            _4010 = _4009;
        endcase
    end
    assign _4011 = _4010 == _1513;
    assign _4012 = ~ _4011;
    assign _6070 = _4012 ? _1374 : f_beat;
    assign _6065 = f_policy == _1530;
    assign _6067 = _6065 ? _1374 : f_beat;
    assign _2901 = f_changed_all & f_watch;
    assign _2903 = _2901 == _1538;
    assign _2904 = ~ _2903;
    assign _2899 = ~ _1505;
    assign _2900 = f_in_eval & _2899;
    assign f_unexp_now = _2900 & _2904;
    assign _4020 = ~ f_amb_now;
    assign _4021 = _2898 & _4020;
    assign _4023 = _4021 ? _2758 : _4019;
    assign _4024 = _1505 ? _4019 : _4023;
    assign _4019 = f_act_en ? _1366 : _2896;
    assign _4017 = _460 == _1530;
    assign _4025 = _4017 ? _4024 : _4019;
    assign _152 = _4025;
    always @(posedge _438) begin
        if (_436)
            _2896 <= _1366;
        else
            _2896 <= _152;
    end
    assign _2897 = ~ _2896;
    assign _6059 = { _1381,
                     _5951 };
    assign _6055 = 16'b0000000000000001;
    assign _6056 = f_clk0 + _6055;
    assign _6052 = f_clk0 == _1363;
    assign _6053 = ~ _6052;
    assign _6054 = f_tick & _6053;
    assign _6057 = _6054 ? _6056 : f_clk0;
    assign _5937 = _564[26:24];
    assign _5935 = _969[93:91];
    assign _5934 = _963[93:91];
    assign _5933 = _957[93:91];
    assign _5932 = _476[93:91];
    assign _1295 = f_chgmask2 & f_multi_eff;
    assign _1297 = _1295 == _1538;
    assign _1288 = _1240 == _1363;
    assign _1284 = _1240 == _1488;
    assign _1285 = _1284 & _1265;
    assign _1282 = _1162 == _1236;
    assign _1286 = _1282 | _1285;
    assign _1289 = _1161 ? _1288 : _1286;
    assign _1279 = _927[3:0];
    assign _1281 = _1279 == _2299;
    assign _1290 = _1281 | _1289;
    assign _1277 = _1240 == _1363;
    assign _1273 = _1240 == _1488;
    assign _1274 = _1273 & _1265;
    assign _1271 = _1162 == _1236;
    assign _1275 = _1271 | _1274;
    assign _1278 = _1161 ? _1277 : _1275;
    assign _1269 = _1222 == _1363;
    assign _1264 = { _1381,
                     f_adjage2 };
    assign _1265 = _1159 < _1264;
    assign _1259 = _1222 == _1488;
    assign _1266 = _1259 & _1265;
    assign _1257 = _1162 == _1219;
    assign _1267 = _1257 | _1266;
    assign _1270 = _1161 ? _1269 : _1267;
    assign _1256 = _963[104:103];
    always @* begin
        case (_1256)
        0:
            _1291 = vdd;
        1:
            _1291 = _1270;
        2:
            _1291 = _1278;
        default:
            _1291 = _1290;
        endcase
    end
    assign _1255 = ~ _900;
    assign _1292 = _1255 | _1291;
    assign _1248 = _963[62:62];
    assign _1247 = _1245 == _2299;
    assign _1249 = _1247 & _1248;
    assign _1250 = _1249 & f_tx_last;
    assign _1251 = ~ _1250;
    assign _1245 = _963[61:58];
    always @* begin
        case (_1245)
        0:
            _1252 = _1251;
        1:
            _1252 = _827;
        2:
            _1252 = _831;
        3:
            _1252 = _835;
        4:
            _1252 = f_tx_empty;
        5:
            _1252 = _839;
        6:
            _1252 = f_flag6;
        7:
            _1252 = _856;
        8:
            _1252 = _861;
        9:
            _1252 = _864;
        10:
            _1252 = _867;
        11:
            _1252 = _870;
        12:
            _1252 = _875;
        13:
            _1252 = _878;
        14:
            _1252 = _889;
        default:
            _1252 = _892;
        endcase
    end
    assign _1253 = _1252 ^ _1248;
    assign _1240 = _963[57:42];
    assign _1242 = _1240 == _1363;
    assign _1230 = _427[89:74];
    assign _1229 = _468[89:74];
    assign _1227 = f_beat == _2807;
    assign _1228 = f_in_fetch & _1227;
    assign _1231 = _1228 ? _1230 : _1229;
    assign _1232 = { gnd,
                     _1231 };
    assign _1233 = _1232 + _1215;
    always @(posedge _438) begin
        if (_436)
            _1236 <= _1443;
        else
            _1236 <= _1233;
    end
    assign _1237 = _1236 < _1162;
    assign _1238 = ~ _1237;
    assign _1222 = _963[41:26];
    assign _1224 = _1222 == _1488;
    assign _1215 = { _1422,
                     _1214 };
    assign _1167 = _427[73:58];
    assign _1166 = _468[73:58];
    assign _1164 = f_beat == _2807;
    assign _1165 = f_in_fetch & _1164;
    assign _1168 = _1165 ? _1167 : _1166;
    assign _1169 = { gnd,
                     _1168 };
    assign _1216 = _1169 + _1215;
    always @(posedge _438) begin
        if (_436)
            _1219 <= _1443;
        else
            _1219 <= _1216;
    end
    assign _1162 = { gnd,
                     _1159 };
    assign _1220 = _1162 < _1219;
    assign _1221 = ~ _1220;
    assign _1225 = _1221 | _1224;
    assign _1239 = _1225 & _1238;
    assign _1158 = _963[25:24];
    always @* begin
        case (_1158)
        0:
            _1159 = f_clk0;
        1:
            _1159 = _519;
        2:
            _1159 = _522;
        default:
            _1159 = _522;
        endcase
    end
    assign _1161 = _1159 == _1363;
    assign _1243 = _1161 ? _1242 : _1239;
    assign _1152 = f_changed_all & f_chgmask2;
    assign _1154 = _1152 == _1538;
    assign _1155 = ~ _1154;
    assign _1151 = f_chgmask2 == _1538;
    assign _1156 = _1151 | _1155;
    assign _1145 = _963[7:0];
    assign _1143 = _963[15:8];
    assign _1144 = f_pins_s ^ _1143;
    assign _1146 = _1144 & _1145;
    assign _1148 = _1146 == _1538;
    assign _1149 = f_valid2 & _1148;
    assign _1157 = _1149 & _1156;
    assign _1244 = _1157 & _1243;
    assign _1254 = _1244 & _1253;
    assign _1293 = _1254 & _1292;
    assign _1294 = f_in_eval & _1293;
    assign _1298 = _1294 & _1297;
    assign f_fire2 = _1298 & _984;
    assign _1302 = f_fire2 ? _1530 : _2910;
    assign f_policy = _564[59:58];
    assign _983 = f_policy == _1529;
    assign f_valid3 = _969[111:111];
    assign _973 = f_valid3 ? f_chgmask3 : _1538;
    assign f_valid2 = _963[111:111];
    assign _967 = f_valid2 ? f_chgmask2 : _1538;
    assign _961 = f_valid1 ? f_chgmask1 : _1538;
    assign _955 = f_valid0 ? f_chgmask0 : _1538;
    assign _956 = f_watch | _955;
    assign _962 = _956 | _961;
    assign _968 = _962 | _967;
    assign f_relevant = _968 | _973;
    assign _975 = f_multi_eff & f_relevant;
    assign _977 = _975 == _1538;
    assign _978 = ~ _977;
    assign f_amb_now = f_in_eval & _978;
    assign _980 = ~ f_amb_now;
    assign _984 = _980 | _983;
    assign _947 = f_changed & f_chg_now;
    assign _4030 = f_changed & f_chg_now;
    assign _4031 = _946 | _4030;
    assign _4027 = _460 == _1530;
    assign _4029 = _4027 ? _1538 : _946;
    assign _4026 = _460 == _1529;
    assign _4032 = _4026 ? _4031 : _4029;
    assign _4034 = _2836 ? _1538 : _4032;
    assign _153 = _4034;
    always @(posedge _438) begin
        if (_436)
            _946 <= _1538;
        else
            _946 <= _153;
    end
    assign f_multi_eff = _946 | _947;
    assign _1138 = f_chgmask1 & f_multi_eff;
    assign _1140 = _1138 == _1538;
    assign _1131 = _1083 == _1363;
    assign _1127 = _1083 == _1488;
    assign _1128 = _1127 & _1108;
    assign _1125 = _1005 == _1079;
    assign _1129 = _1125 | _1128;
    assign _1132 = _1004 ? _1131 : _1129;
    assign _926 = 16'b1010110011100001;
    assign _4039 = _927[10:10];
    assign _4038 = _927[12:12];
    assign _4040 = _4038 ^ _4039;
    assign _4037 = _927[13:13];
    assign _4041 = _4037 ^ _4040;
    assign _4036 = _927[15:15];
    assign _4042 = _4036 ^ _4041;
    assign _4035 = _927[14:0];
    assign _4043 = { _4035,
                     _4042 };
    assign _154 = _4043;
    always @(posedge _438) begin
        if (_436)
            _927 <= _926;
        else
            _927 <= _154;
    end
    assign _1122 = _927[3:0];
    assign _1124 = _1122 == _2299;
    assign _1133 = _1124 | _1132;
    assign _1120 = _1083 == _1363;
    assign _1116 = _1083 == _1488;
    assign _1117 = _1116 & _1108;
    assign _1114 = _1005 == _1079;
    assign _1118 = _1114 | _1117;
    assign _1121 = _1004 ? _1120 : _1118;
    assign _1112 = _1065 == _1363;
    assign _1107 = { _1381,
                     f_adjage1 };
    assign _1108 = _1002 < _1107;
    assign _1102 = _1065 == _1488;
    assign _1109 = _1102 & _1108;
    assign _1100 = _1005 == _1062;
    assign _1110 = _1100 | _1109;
    assign _1113 = _1004 ? _1112 : _1110;
    assign _1099 = _957[104:103];
    always @* begin
        case (_1099)
        0:
            _1134 = vdd;
        1:
            _1134 = _1113;
        2:
            _1134 = _1121;
        default:
            _1134 = _1133;
        endcase
    end
    assign _156 = host_role;
    assign _4044 = _2836 ? _156 : _898;
    assign _157 = _4044;
    always @(posedge _438) begin
        if (_436)
            _898 <= _3713;
        else
            _898 <= _157;
    end
    assign _900 = _898 == _1530;
    assign _1098 = ~ _900;
    assign _1135 = _1098 | _1134;
    assign _4048 = _2534 ? _2758 : _4046;
    assign _4046 = _2500 ? _2758 : _892;
    assign _4049 = _1783 ? _4048 : _4046;
    assign _4051 = _2485 ? _1366 : _4049;
    assign _4053 = _2483 ? _1366 : _4051;
    assign _158 = _4053;
    always @(posedge _438) begin
        if (_436)
            _892 <= _1366;
        else
            _892 <= _158;
    end
    assign _4551 = _4072[7:0];
    assign _4552 = _4551 == _4350;
    assign _4517 = _4072[7:0];
    assign _4518 = _4517 + _4350;
    assign _4519 = { _1538,
                     _4518 };
    assign _4513 = 16'b1010000000000001;
    assign _4511 = _4505[15:1];
    assign _4512 = { _1366,
                     _4511 };
    assign _4514 = _4512 ^ _4513;
    assign _4508 = _4505[15:1];
    assign _4509 = { _1366,
                     _4508 };
    assign _4501 = _4495[15:1];
    assign _4502 = { _1366,
                     _4501 };
    assign _4504 = _4502 ^ _4513;
    assign _4498 = _4495[15:1];
    assign _4499 = { _1366,
                     _4498 };
    assign _4491 = _4485[15:1];
    assign _4492 = { _1366,
                     _4491 };
    assign _4494 = _4492 ^ _4513;
    assign _4488 = _4485[15:1];
    assign _4489 = { _1366,
                     _4488 };
    assign _4481 = _4475[15:1];
    assign _4482 = { _1366,
                     _4481 };
    assign _4484 = _4482 ^ _4513;
    assign _4478 = _4475[15:1];
    assign _4479 = { _1366,
                     _4478 };
    assign _4471 = _4465[15:1];
    assign _4472 = { _1366,
                     _4471 };
    assign _4474 = _4472 ^ _4513;
    assign _4468 = _4465[15:1];
    assign _4469 = { _1366,
                     _4468 };
    assign _4461 = _4455[15:1];
    assign _4462 = { _1366,
                     _4461 };
    assign _4464 = _4462 ^ _4513;
    assign _4458 = _4455[15:1];
    assign _4459 = { _1366,
                     _4458 };
    assign _4451 = _4445[15:1];
    assign _4452 = { _1366,
                     _4451 };
    assign _4454 = _4452 ^ _4513;
    assign _4448 = _4445[15:1];
    assign _4449 = { _1366,
                     _4448 };
    assign _4441 = _4435[15:1];
    assign _4442 = { _1366,
                     _4441 };
    assign _4444 = _4442 ^ _4513;
    assign _4438 = _4435[15:1];
    assign _4439 = { _1366,
                     _4438 };
    assign _4434 = { _1538,
                     _4350 };
    assign _4435 = _4072 ^ _4434;
    assign _4436 = _4435[0:0];
    assign _4445 = _4436 ? _4444 : _4439;
    assign _4446 = _4445[0:0];
    assign _4455 = _4446 ? _4454 : _4449;
    assign _4456 = _4455[0:0];
    assign _4465 = _4456 ? _4464 : _4459;
    assign _4466 = _4465[0:0];
    assign _4475 = _4466 ? _4474 : _4469;
    assign _4476 = _4475[0:0];
    assign _4485 = _4476 ? _4484 : _4479;
    assign _4486 = _4485[0:0];
    assign _4495 = _4486 ? _4494 : _4489;
    assign _4496 = _4495[0:0];
    assign _4505 = _4496 ? _4504 : _4499;
    assign _4506 = _4505[0:0];
    assign _4515 = _4506 ? _4514 : _4509;
    assign _4429 = 8'b00000111;
    assign _4426 = _4421[6:0];
    assign _4428 = { _4426,
                     _1366 };
    assign _4430 = _4428 ^ _4429;
    assign _4423 = _4421[6:0];
    assign _4425 = { _4423,
                     _1366 };
    assign _4416 = _4411[6:0];
    assign _4418 = { _4416,
                     _1366 };
    assign _4420 = _4418 ^ _4429;
    assign _4413 = _4411[6:0];
    assign _4415 = { _4413,
                     _1366 };
    assign _4406 = _4401[6:0];
    assign _4408 = { _4406,
                     _1366 };
    assign _4410 = _4408 ^ _4429;
    assign _4403 = _4401[6:0];
    assign _4405 = { _4403,
                     _1366 };
    assign _4396 = _4391[6:0];
    assign _4398 = { _4396,
                     _1366 };
    assign _4400 = _4398 ^ _4429;
    assign _4393 = _4391[6:0];
    assign _4395 = { _4393,
                     _1366 };
    assign _4386 = _4381[6:0];
    assign _4388 = { _4386,
                     _1366 };
    assign _4390 = _4388 ^ _4429;
    assign _4383 = _4381[6:0];
    assign _4385 = { _4383,
                     _1366 };
    assign _4376 = _4371[6:0];
    assign _4378 = { _4376,
                     _1366 };
    assign _4380 = _4378 ^ _4429;
    assign _4373 = _4371[6:0];
    assign _4375 = { _4373,
                     _1366 };
    assign _4366 = _4361[6:0];
    assign _4368 = { _4366,
                     _1366 };
    assign _4370 = _4368 ^ _4429;
    assign _4363 = _4361[6:0];
    assign _4365 = { _4363,
                     _1366 };
    assign _4356 = _4351[6:0];
    assign _4358 = { _4356,
                     _1366 };
    assign _4360 = _4358 ^ _4429;
    assign _4353 = _4351[6:0];
    assign _4355 = { _4353,
                     _1366 };
    always @(posedge _438) begin
        if (_436)
            _4349 <= _1538;
        else
            _4349 <= _4346;
    end
    assign _4075 = _164[2:2];
    assign _4350 = _4075 ? _4349 : f_eng_d;
    assign _4074 = _4072[7:0];
    assign _4351 = _4074 ^ _4350;
    assign _4352 = _4351[7:7];
    assign _4361 = _4352 ? _4360 : _4355;
    assign _4362 = _4361[7:7];
    assign _4371 = _4362 ? _4370 : _4365;
    assign _4372 = _4371[7:7];
    assign _4381 = _4372 ? _4380 : _4375;
    assign _4382 = _4381[7:7];
    assign _4391 = _4382 ? _4390 : _4385;
    assign _4392 = _4391[7:7];
    assign _4401 = _4392 ? _4400 : _4395;
    assign _4402 = _4401[7:7];
    assign _4411 = _4402 ? _4410 : _4405;
    assign _4412 = _4411[7:7];
    assign _4421 = _4412 ? _4420 : _4415;
    assign _4422 = _4421[7:7];
    assign _4431 = _4422 ? _4430 : _4425;
    assign _4432 = { _1538,
                     _4431 };
    assign _4068 = _4054 == _1530;
    assign _4071 = _4068 ? _1363 : _1488;
    assign _4523 = _4054 == _3713;
    assign _4525 = _4523 ? _1488 : _4071;
    assign _4521 = _4063 ? _4520 : _2391;
    assign _4526 = _4057 ? _4525 : _4521;
    assign _159 = _4526;
    always @(posedge _438) begin
        if (_436)
            _2391 <= _1488;
        else
            _2391 <= _159;
    end
    assign _4542 = _4063 ? _1366 : _4066;
    assign _4538 = f_w_rx_pin[2:2];
    assign _4536 = f_w_rx_op == _3713;
    assign _4537 = _1505 & _4536;
    assign _4539 = _4537 & _4538;
    assign _4534 = _4533 | _235;
    assign _4540 = _4534 | _4539;
    assign _4544 = _4540 ? _2758 : _4542;
    assign _4546 = _4057 ? _1366 : _4544;
    assign _160 = _4546;
    always @(posedge _438) begin
        if (_436)
            _4066 <= _1366;
        else
            _4066 <= _160;
    end
    assign _4072 = _4066 ? _4071 : _2391;
    always @* begin
        case (_4054)
        0:
            _4520 = _4072;
        1:
            _4520 = _4432;
        2:
            _4520 = _4515;
        default:
            _4520 = _4519;
        endcase
    end
    assign _4550 = _4520 == _1488;
    assign _4548 = _4054 == _2910;
    assign _4553 = _4548 ? _4552 : _4550;
    assign _4059 = f_act_en & _2719;
    always @(posedge _438) begin
        if (_436)
            _4062 <= _1366;
        else
            _4062 <= _4059;
    end
    assign _4058 = _164[2:2];
    assign _4063 = _4058 ? _4062 : f_eng_push;
    assign _4554 = _4063 ? _4553 : _888;
    assign _4054 = _164[1:0];
    assign _4056 = _4054 == _3713;
    assign _4057 = _2836 | _4056;
    assign _4556 = _4057 ? _1366 : _4554;
    assign _161 = _4556;
    always @(posedge _438) begin
        if (_436)
            _888 <= _1366;
        else
            _888 <= _161;
    end
    assign _4563 = _4562 ^ _168;
    assign _4564 = _4563 & _166;
    assign _4566 = _4564 == _1488;
    assign _4557 = ~ _304;
    assign _4567 = _4557 & _4566;
    assign _4569 = _4567 ? _2758 : _885;
    assign _4570 = _1792 ? _4569 : _885;
    assign _4571 = _2534 ? _885 : _4570;
    assign _4572 = _1783 ? _4571 : _885;
    assign _4574 = _2485 ? _1366 : _4572;
    assign _4576 = _2483 ? _1366 : _4574;
    assign _162 = _4576;
    always @(posedge _438) begin
        if (_436)
            _885 <= _1366;
        else
            _885 <= _162;
    end
    assign _164 = host_crc_cfg;
    assign _879 = _164[1:0];
    assign _881 = _879 == _3713;
    assign _882 = ~ _881;
    assign _889 = _882 ? _888 : _885;
    assign _166 = host_lane1_sync_mask;
    assign _168 = host_lane1_sync;
    assign _4614 = g_crc[31:16];
    assign _4615 = _4614 ^ _168;
    assign _4616 = _4615 & _166;
    assign _4618 = _4616 == _1488;
    assign _4589 = _2525 == _4588;
    assign _4590 = ~ _4589;
    assign _4592 = _4583 ? _4591 : g_crc_bad;
    assign _4593 = _1792 ? _4592 : g_crc_bad;
    assign _4594 = _2534 ? g_crc_bad : _4593;
    assign _4595 = _1783 ? _4594 : g_crc_bad;
    assign _4597 = _2485 ? _1366 : _4595;
    assign _169 = _4597;
    always @(posedge _438) begin
        if (_436)
            g_crc_bad <= _1366;
        else
            g_crc_bad <= _169;
    end
    assign _4591 = g_crc_bad | _4590;
    assign _4608 = ~ _4591;
    assign _4606 = 6'b000001;
    assign _4607 = g_left == _4606;
    assign _4609 = _4607 ? _4608 : _878;
    assign _4610 = _4583 ? _4609 : _878;
    assign _4611 = _1792 ? _4610 : _878;
    assign _4612 = _2534 ? _878 : _4611;
    assign _4613 = _1783 ? _4612 : _878;
    assign _4601 = ~ _2483;
    assign _4599 = ~ _2485;
    assign _4598 = g_rx_push & _304;
    assign _4600 = _4598 & _4599;
    assign _4602 = _4600 & _4601;
    assign _170 = _4602;
    always @(posedge _438) begin
        if (_436)
            g_resid_chk <= _1366;
        else
            g_resid_chk <= _170;
    end
    assign _4619 = g_resid_chk ? _4618 : _4613;
    assign _4621 = _2485 ? _1366 : _4619;
    assign _4623 = _2483 ? _1366 : _4621;
    assign _171 = _4623;
    always @(posedge _438) begin
        if (_436)
            _878 <= _1366;
        else
            _878 <= _171;
    end
    assign _4627 = _2473 ? _2758 : _4625;
    assign _4625 = _2439 ? _2758 : _870;
    assign _4628 = _2095 ? _4627 : _4625;
    assign _4630 = _2424 ? _1366 : _4628;
    assign _4632 = _2422 ? _1366 : _4630;
    assign _172 = _4632;
    always @(posedge _438) begin
        if (_436)
            _870 <= _1366;
        else
            _870 <= _172;
    end
    assign _4639 = _4638 ^ _177;
    assign _4640 = _4639 & _175;
    assign _4642 = _4640 == _1488;
    assign _4633 = ~ _369;
    assign _4643 = _4633 & _4642;
    assign _4645 = _4643 ? _2758 : _867;
    assign _4646 = _2104 ? _4645 : _867;
    assign _4647 = _2473 ? _867 : _4646;
    assign _4648 = _2095 ? _4647 : _867;
    assign _4650 = _2424 ? _1366 : _4648;
    assign _4652 = _2422 ? _1366 : _4650;
    assign _173 = _4652;
    always @(posedge _438) begin
        if (_436)
            _867 <= _1366;
        else
            _867 <= _173;
    end
    assign _175 = host_lane0_sync_mask;
    assign _177 = host_lane0_sync;
    assign _4690 = g_crc_0[31:16];
    assign _4691 = _4690 ^ _177;
    assign _4692 = _4691 & _175;
    assign _4694 = _4692 == _1488;
    assign _4665 = _2464 == _4664;
    assign _4666 = ~ _4665;
    assign _4668 = _4659 ? _4667 : g_crc_bad_0;
    assign _4669 = _2104 ? _4668 : g_crc_bad_0;
    assign _4670 = _2473 ? g_crc_bad_0 : _4669;
    assign _4671 = _2095 ? _4670 : g_crc_bad_0;
    assign _4673 = _2424 ? _1366 : _4671;
    assign _178 = _4673;
    always @(posedge _438) begin
        if (_436)
            g_crc_bad_0 <= _1366;
        else
            g_crc_bad_0 <= _178;
    end
    assign _4667 = g_crc_bad_0 | _4666;
    assign _4684 = ~ _4667;
    assign _4683 = g_left_0 == _4606;
    assign _4685 = _4683 ? _4684 : _864;
    assign _4686 = _4659 ? _4685 : _864;
    assign _4687 = _2104 ? _4686 : _864;
    assign _4688 = _2473 ? _864 : _4687;
    assign _4689 = _2095 ? _4688 : _864;
    assign _4677 = ~ _2422;
    assign _4675 = ~ _2424;
    assign _4674 = g_rx_push_0 & _369;
    assign _4676 = _4674 & _4675;
    assign _4678 = _4676 & _4677;
    assign _179 = _4678;
    always @(posedge _438) begin
        if (_436)
            g_resid_chk_0 <= _1366;
        else
            g_resid_chk_0 <= _179;
    end
    assign _4695 = g_resid_chk_0 ? _4694 : _4689;
    assign _4697 = _2424 ? _1366 : _4695;
    assign _4699 = _2422 ? _1366 : _4697;
    assign _180 = _4699;
    always @(posedge _438) begin
        if (_436)
            _864 <= _1366;
        else
            _864 <= _180;
    end
    assign _182 = host_match_addr;
    assign _855 = f_rx_sr[7:1];
    assign _856 = _855 == _182;
    assign _853 = f_rx_sr[7:7];
    assign _851 = f_rx_sr[6:6];
    assign _849 = f_rx_sr[5:5];
    assign _847 = f_rx_sr[4:4];
    assign _845 = f_rx_sr[3:3];
    assign _843 = f_rx_sr[2:2];
    assign _841 = f_rx_sr[1:1];
    assign _840 = f_rx_sr[0:0];
    assign _842 = _840 ^ _841;
    assign _844 = _842 ^ _843;
    assign _846 = _844 ^ _845;
    assign _848 = _846 ^ _847;
    assign _850 = _848 ^ _849;
    assign _852 = _850 ^ _851;
    assign f_flag6 = _852 ^ _853;
    assign _838 = 6'b100000;
    assign _4737 = f_rx_used + _4606;
    assign _4735 = f_rx_used - _4606;
    assign _4738 = _3499 ? _4737 : _4735;
    assign _4731 = f_rx_rc - _4606;
    assign _4732 = _3513 ? _4731 : f_rx_rc;
    assign _4727 = ~ _235;
    assign _4721 = ~ f_eng_push;
    assign _4722 = _4533 & _4721;
    assign _4710 = _4533 & f_eng_push;
    assign _4709 = _4708 | _4533;
    assign _4711 = _2659 ? _4710 : _4709;
    assign _4704 = ~ _2659;
    assign _4705 = _4704 & _4533;
    assign _4712 = f_eng_wait ? _4711 : _4705;
    assign _4701 = ~ f_eng_push;
    assign _4700 = ~ f_eng_wait;
    assign _4702 = _4700 & _4701;
    assign _4703 = _235 | _4702;
    assign _4714 = _4703 ? _1366 : _4712;
    assign _183 = _4714;
    always @(posedge _438) begin
        if (_436)
            _4708 <= _1366;
        else
            _4708 <= _183;
    end
    assign _4723 = _4708 | _4722;
    assign _4720 = f_eng_wait & _2659;
    assign _4724 = _4720 & _4723;
    assign _4717 = ~ f_eng_push;
    assign _4718 = _4717 | _2659;
    assign _4529 = f_w_rx_pin[1:1];
    assign _4527 = ~ f_entry_now;
    assign _4528 = _2632 & _4527;
    assign _4530 = _4528 & _4529;
    always @(posedge _438) begin
        if (_436)
            _4533 <= _1366;
        else
            _4533 <= _4530;
    end
    assign _4715 = ~ f_eng_wait;
    assign _4716 = _4715 & _4533;
    assign _4719 = _4716 & _4718;
    assign _4725 = _4719 | _4724;
    assign _184 = _4725;
    assign _4728 = _184 & _4727;
    assign _4726 = ~ _233;
    assign _4729 = _4726 | _4728;
    assign _4740 = _4729 ? _4739 : _4732;
    always @(posedge _438) begin
        if (_436)
            _4743 <= _1512;
        else
            _4743 <= _4740;
    end
    assign f_rx_rc = _4743;
    assign _3495 = f_rx_rc == _1512;
    assign _3512 = ~ _3495;
    assign _187 = host_rx_pop;
    assign _3513 = _187 & _3512;
    assign _3498 = ~ _235;
    assign _3496 = ~ _839;
    assign _4750 = ~ _4749;
    assign _4746 = f_eng_wait | f_eng_push;
    assign _4744 = _2579 | _2582;
    assign _4745 = _2547 | _4744;
    assign _4747 = _4745 | _4746;
    assign _4751 = _4747 & _4750;
    assign f_rx_push = _4751;
    assign _3497 = f_rx_push & _3496;
    assign _3499 = _3497 & _3498;
    assign _4733 = _3499 ^ _3513;
    assign _4739 = _4733 ? _4738 : f_rx_used;
    assign _4752 = _235 ? _4732 : _4739;
    always @(posedge _438) begin
        if (_436)
            _4755 <= _1512;
        else
            _4755 <= _4752;
    end
    assign f_rx_used = _4755;
    assign _839 = f_rx_used == _838;
    assign _835 = f_rx_sr[0:0];
    assign _4775 = f_tx_sr[7:1];
    assign _4776 = { vdd,
                     _4775 };
    assign _4771 = f_tx_sr[7:4];
    assign _4772 = { _2223,
                     _4771 };
    assign _4768 = f_tx_sr[7:2];
    assign _4769 = { _2910,
                     _4768 };
    assign _4765 = f_tx_sr[7:1];
    assign _4766 = { vdd,
                     _4765 };
    assign _3771 = f_w_rx_pin[1:0];
    assign _3769 = f_w_rx_op == _3713;
    assign _3772 = _3769 ? _3771 : _3713;
    always @* begin
        case (_3772)
        0:
            _4774 = _4766;
        1:
            _4774 = _4769;
        2:
            _4774 = _4772;
        default:
            _4774 = _1536;
        endcase
    end
    assign _4777 = f_entry_now ? _4776 : _4774;
    assign _4763 = _4346[7:7];
    assign _4762 = _4346[6:6];
    assign _4761 = _4346[5:5];
    assign _4760 = _4346[4:4];
    assign _4759 = _4346[3:3];
    assign _4758 = _4346[2:2];
    assign _4757 = _4346[1:1];
    assign _4756 = _4346[0:0];
    assign _4764 = { _4756,
                     _4757,
                     _4758,
                     _4759,
                     _4760,
                     _4761,
                     _4762,
                     _4763 };
    assign _4346 = f_tx_empty ? _1536 : _4344;
    always @* begin
        case (f_a_tx_op)
        0:
            _4778 = f_tx_sr;
        1:
            _4778 = _4346;
        2:
            _4778 = _4764;
        default:
            _4778 = _4777;
        endcase
    end
    assign _4779 = f_act_en ? _4778 : f_tx_sr;
    assign _190 = _4779;
    always @(posedge _438) begin
        if (_436)
            f_tx_sr <= _1538;
        else
            f_tx_sr <= _190;
    end
    assign _831 = f_tx_sr[0:0];
    assign _192 = host_cnt_b;
    assign _4790 = _825 + _2572;
    assign _194 = host_cnt_a;
    assign _196 = host_cnt_updown;
    assign _4791 = _196 ? _4790 : _194;
    assign _4788 = _825 - _2572;
    assign _4785 = _564[30:29];
    assign _4783 = _969[99:98];
    assign _4782 = _963[99:98];
    assign _4781 = _957[99:98];
    assign _4780 = _476[99:98];
    always @* begin
        case (f_winner)
        0:
            _4784 = _4780;
        1:
            _4784 = _4781;
        2:
            _4784 = _4782;
        default:
            _4784 = _4783;
        endcase
    end
    assign _4786 = f_entry_now ? _4785 : _4784;
    always @* begin
        case (_4786)
        0:
            _4792 = _825;
        1:
            _4792 = _4788;
        2:
            _4792 = _4791;
        default:
            _4792 = _192;
        endcase
    end
    assign _4793 = f_act_en ? _4792 : _825;
    assign _197 = _4793;
    always @(posedge _438) begin
        if (_436)
            _825 <= _1538;
        else
            _825 <= _197;
    end
    assign _827 = _825 == _1538;
    assign f_tx_head_mark = _4343[8:8];
    assign _5916 = _413 + _4606;
    assign _5914 = _413 - _4606;
    assign _5917 = _4149 ? _5916 : _5914;
    assign _2549 = _413 == _838;
    assign _4148 = ~ _2549;
    assign _4145 = ~ _411;
    assign _199 = host_tx_push;
    assign _4146 = _199 & _4145;
    assign _2545 = _391 & _407;
    assign _2546 = ~ _2545;
    assign _2177 = ~ g_rx_push_0;
    assign _2171 = g_bitpos_0 + _2474;
    assign _2166 = ~ _2103;
    assign g_tx_bit = _2156 & _2164;
    assign _2167 = g_tx_bit & _2166;
    assign _2168 = _2167 & g_data_left_0;
    assign _2169 = _2128 | _2168;
    assign _2172 = _2169 ? _2171 : g_bitpos_0;
    assign _2174 = _2172 == _1374;
    assign _2175 = ~ _2174;
    assign _2140 = _2139 & _407;
    assign _2176 = _2140 & _2175;
    assign _2178 = _2176 & _2177;
    always @(posedge _438) begin
        if (_436)
            _2181 <= _1366;
        else
            _2181 <= _2178;
    end
    assign _2133 = g_bitpos_0 == _2801;
    assign _2124 = g_cnt_0[5:0];
    assign _2125 = _2124 < _215;
    assign _2126 = ~ _2125;
    assign _2120 = g_cnt_0[15:6];
    assign _2122 = _2120 == _1378;
    assign _2123 = ~ _2122;
    assign _2127 = _2123 | _2126;
    assign _5903 = ~ _403;
    assign _5904 = _407 & _5903;
    assign _5905 = _5904 | _2142;
    assign _5908 = _5905 ? _1529 : _1530;
    assign _5896 = ~ _2164;
    assign _5897 = _2156 & _5896;
    assign _5898 = _861 | _5897;
    assign _5899 = _5898 | _5888;
    assign _5901 = _5899 ? _1530 : _5895;
    assign _5882 = g_run_0 + _2474;
    assign _5879 = g_run_0 + _2474;
    assign _5875 = vdd == g_last_0;
    assign _5873 = g_run_0 == _1374;
    assign _5874 = ~ _5873;
    assign _5876 = _5874 & _5875;
    assign _5880 = _5876 ? _5879 : _2474;
    assign _5871 = _383 == _1530;
    assign _5883 = _5871 ? _5882 : _5880;
    assign _5884 = _5883 == _207;
    assign _5865 = g_run_0 + _2474;
    assign _5861 = gnd == g_last_0;
    assign _5859 = g_run_0 == _1374;
    assign _5860 = ~ _5859;
    assign _5862 = _5860 & _5861;
    assign _5866 = _5862 ? _5865 : _2474;
    assign _5857 = _383 == _1530;
    assign _5868 = _5857 ? _1374 : _5866;
    assign _5869 = _5868 == _207;
    assign _5885 = _2464 ? _5884 : _5869;
    assign _5886 = _2098 & _5885;
    assign _5887 = ~ _5886;
    assign _5853 = g_left_0 == _4606;
    assign _5851 = g_left_0 == _1512;
    assign _5854 = _4659 ? _5853 : _5851;
    assign _5846 = g_cnt_0 + _6055;
    assign _5847 = _5846 == _2117;
    assign _5844 = g_cnt_0 == _2117;
    assign _5848 = _2119 ? _5847 : _5844;
    assign _5842 = ~ _2473;
    assign _5843 = _2095 & _5842;
    assign _5849 = _5843 & _5848;
    assign _5855 = _5849 & _5854;
    assign _5888 = _5855 & _5887;
    assign _5890 = _5888 ? _2910 : _5841;
    assign _5892 = _2473 ? _3713 : _5890;
    assign _5838 = _2164 ? _5836 : _2910;
    assign _5832 = _1942 & _1940;
    assign _5834 = _5832 ? _1530 : g_mode_0;
    assign _5836 = _2144 ? _1530 : _5834;
    assign _5839 = _2156 ? _5838 : _5836;
    assign _4824 = _2164 ? _4823 : _4796;
    assign _4825 = _2156 ? _4824 : _4796;
    assign _200 = _4825;
    always @(posedge _438) begin
        if (_436)
            _4796 <= _1366;
        else
            _4796 <= _200;
    end
    assign _4837 = ~ _4823;
    assign _4835 = ~ f_lane0_out;
    assign _4836 = _4823 ? f_lane0_out : _4835;
    always @* begin
        case (_401)
        0:
            _4838 = _4823;
        1:
            _4838 = _4836;
        2:
            _4838 = _4837;
        default:
            _4838 = _4823;
        endcase
    end
    assign _4839 = _2164 ? _4838 : _2758;
    assign _4840 = _2156 ? _4839 : f_lane0_out;
    assign _4832 = ~ _2155;
    assign _4829 = _401 == _1530;
    assign _4826 = ~ _407;
    assign _4827 = _1920 & _4826;
    assign _4830 = _4827 & _4829;
    assign _4831 = _4830 & _2094;
    assign _4833 = _4831 & _4832;
    assign _4841 = _4833 ? _4796 : _4840;
    assign _4843 = _2439 ? _2758 : _4841;
    assign _4845 = _2139 ? _2758 : _4843;
    assign _4847 = _2424 ? _2758 : _4845;
    assign _4849 = _2422 ? _2758 : _4847;
    assign _201 = _4849;
    always @(posedge _438) begin
        if (_436)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _201;
    end
    assign _2437 = _1933 == f_lane0_out;
    assign _2438 = ~ _2437;
    assign _2072 = _2066 == _1488;
    assign _2069 = _1987 == _2066;
    assign _2060 = _397[15:2];
    assign _2061 = { _3713,
                     _2060 };
    assign _2057 = _397[15:1];
    assign _2058 = { _1366,
                     _2057 };
    assign _2062 = _2058 + _2061;
    assign _2054 = _397[15:1];
    assign _2055 = { _1366,
                     _2054 };
    assign _2052 = _407 & _1944;
    assign _2063 = _2052 ? _2062 : _2055;
    always @(posedge _438) begin
        if (_436)
            _2066 <= _1488;
        else
            _2066 <= _2063;
    end
    assign _2067 = g_ph_0 == _2066;
    assign _2051 = ~ _2050;
    assign _2068 = _2051 & _2067;
    assign _2043 = ~ g_hoff_0;
    assign _2020 = _2017[17:0];
    assign _2016 = 19'b0000000000000000000;
    assign _2014 = _1954 + _1956;
    always @(posedge _438) begin
        if (_436)
            _2017 <= _2016;
        else
            _2017 <= _2014;
    end
    assign _2018 = _2017[18:18];
    assign _2019 = ~ _2018;
    assign _2021 = { _2019,
                     _2020 };
    assign _2012 = _2004[17:0];
    assign _2010 = _2004[18:18];
    assign _2011 = ~ _2010;
    assign _2013 = { _2011,
                     _2012 };
    assign _2022 = _2013 < _2021;
    assign _2007 = _2004[17:0];
    assign _2002 = ~ _1982;
    assign _2001 = ~ _2000;
    assign _2003 = _2001 & _2002;
    assign _1997 = { gnd,
                     g_ph_0 };
    assign _1990 = g_ph_0 == _1488;
    assign _1991 = { _1990,
                     _1990 };
    assign _1992 = { _1991,
                     _1991 };
    assign _1993 = { _1992,
                     _1992 };
    assign _1994 = { _1993,
                     _1993 };
    assign _1995 = { _1994,
                     _1990 };
    assign _1988 = { gnd,
                     _1987 };
    assign _1996 = _1988 | _1995;
    assign _1981 = ~ _1980;
    assign _5824 = ~ g_hoff_0;
    assign _5821 = _1942 & _1940;
    assign _5822 = _5821 & _1944;
    assign _5823 = _5822 ? _1980 : g_hoff_0;
    assign _2046 = _2030 < g_ph_0;
    assign _2047 = ~ _2046;
    assign _1987 = g_ph_0 - _6055;
    assign _5807 = g_ph_0 + _6055;
    assign _5808 = _2050 ? _5807 : g_ph_0;
    assign _5809 = _2044 ? _1987 : _5808;
    assign _5811 = _1947 ? _1488 : _5809;
    assign _5813 = _5811 + _6055;
    assign _4881 = _4877 == _1443;
    assign _4873 = { gnd,
                     _397 };
    always @(posedge _438) begin
        if (_436)
            _4876 <= _1443;
        else
            _4876 <= _4873;
    end
    assign _4868 = 17'b00000000000000001;
    assign _4867 = { gnd,
                     _397 };
    assign _4869 = _4867 - _4868;
    always @(posedge _438) begin
        if (_436)
            _4872 <= _1443;
        else
            _4872 <= _4869;
    end
    assign _203 = host_lane0_div_frac;
    assign _4885 = { gnd,
                     _203 };
    assign _4887 = _4886[7:0];
    assign _4888 = _4883 ? _4887 : _4858;
    assign _4889 = _4855 ? _4888 : _4858;
    assign _4891 = _2424 ? _1538 : _4889;
    assign _204 = _4891;
    always @(posedge _438) begin
        if (_436)
            _4858 <= _1538;
        else
            _4858 <= _204;
    end
    assign _4884 = { gnd,
                     _4858 };
    assign _4886 = _4884 + _4885;
    assign _4892 = _4886[8:8];
    assign _4893 = _4883 ? _4892 : g_extra;
    assign _4894 = _4855 ? _4893 : g_extra;
    assign _4896 = _2424 ? _1366 : _4894;
    assign _205 = _4896;
    always @(posedge _438) begin
        if (_436)
            g_extra <= _1366;
        else
            g_extra <= _205;
    end
    assign _4877 = g_extra ? _4876 : _4872;
    assign _4863 = { gnd,
                     g_ph_0 };
    assign _4878 = _4863 == _4877;
    assign _4861 = ~ _2050;
    assign _4860 = ~ _2044;
    assign _4862 = _4860 & _4861;
    assign _4879 = _4862 & _4878;
    assign _4882 = _1947 ? _4881 : _4879;
    assign _4859 = ~ _403;
    assign _4883 = _4859 & _4882;
    assign _5815 = _4883 ? _1488 : _5813;
    assign _4854 = ~ _403;
    assign _5804 = ~ _2206;
    assign _5797 = _2325 ? _2758 : _2320;
    assign _2731 = ~ _2730;
    assign _2724 = g_bitpos_0 == _1374;
    assign _207 = host_lane0_stuff_len;
    assign _5786 = g_run_0 + _2474;
    assign _5787 = _2464 ? _5786 : _1374;
    assign _5782 = g_run_0 + _2474;
    assign _5778 = _2464 == g_last_0;
    assign _5776 = g_run_0 == _1374;
    assign _5777 = ~ _5776;
    assign _5779 = _5777 & _5778;
    assign _5783 = _5779 ? _5782 : _2474;
    assign _5774 = _383 == _1530;
    assign _5788 = _5774 ? _5787 : _5783;
    assign _5789 = _2473 ? _5772 : _5788;
    assign _5768 = g_run_0 + _2474;
    assign _5769 = _4823 ? _5768 : _1374;
    assign _5764 = g_run_0 + _2474;
    assign _5760 = _4823 == g_last_0;
    assign _5758 = g_run_0 == _1374;
    assign _5759 = ~ _5758;
    assign _5761 = _5759 & _5760;
    assign _5765 = _5761 ? _5764 : _2474;
    assign _5756 = _383 == _1530;
    assign _5770 = _5756 ? _5769 : _5765;
    assign _4912 = _4911 ? _4909 : g_lim;
    assign _4913 = g_len_cap ? _4912 : g_lim;
    assign _208 = _4913;
    always @(posedge _438) begin
        if (_436)
            g_lim <= _1538;
        else
            g_lim <= _208;
    end
    assign _2116 = { _1538,
                     g_lim };
    assign _210 = host_lane0_frame_bits;
    assign _4637 = g_sr[14:0];
    assign _4638 = { _4637,
                     _2464 };
    assign _4914 = _2104 ? _4638 : g_sr;
    assign _4915 = _2473 ? g_sr : _4914;
    assign _4916 = _2095 ? _4915 : g_sr;
    assign _4918 = _2424 ? _1488 : _4916;
    assign _211 = _4918;
    always @(posedge _438) begin
        if (_436)
            g_sr <= _1488;
        else
            g_sr <= _211;
    end
    assign _4904 = g_sr[3:0];
    assign _213 = host_lane0_len_max;
    assign _4905 = _213 < _4904;
    assign _4906 = _4905 ? _213 : _4904;
    assign _4908 = { _1366,
                     _4906,
                     _1374 };
    assign _215 = host_lane0_skip;
    assign _4902 = { _3713,
                     _215 };
    assign _4909 = _4902 + _4908;
    assign _4910 = { _1538,
                     _4909 };
    assign _4911 = _4910 < _210;
    assign _4939 = _4911 ? _2758 : g_len_known;
    assign _4925 = g_cnt_0[5:0];
    assign _4926 = _4925 == _367;
    assign _4921 = g_cnt_0[15:6];
    assign _4923 = _4921 == _1378;
    assign _4919 = ~ _369;
    assign _217 = host_lane0_len_en;
    assign _4920 = _217 & _4919;
    assign _4924 = _4920 & _4923;
    assign _4927 = _4924 & _4926;
    assign _4929 = _4927 ? _2758 : g_len_cap;
    assign _4930 = _2119 ? _4929 : g_len_cap;
    assign _4931 = _2104 ? _4930 : g_len_cap;
    assign _4932 = _2473 ? g_len_cap : _4931;
    assign _4933 = _2095 ? _4932 : g_len_cap;
    assign _4935 = g_len_cap ? _1366 : _4933;
    assign _4937 = _2424 ? _1366 : _4935;
    assign _218 = _4937;
    always @(posedge _438) begin
        if (_436)
            g_len_cap <= _1366;
        else
            g_len_cap <= _218;
    end
    assign _4940 = g_len_cap ? _4939 : g_len_known;
    assign _4942 = _2424 ? _1366 : _4940;
    assign _219 = _4942;
    always @(posedge _438) begin
        if (_436)
            g_len_known <= _1366;
        else
            g_len_known <= _219;
    end
    assign _2117 = g_len_known ? _2116 : _210;
    assign _5748 = g_cnt_0 + _6055;
    assign _5749 = _2119 ? _5748 : _5746;
    assign _5750 = _2104 ? _5749 : _5746;
    assign _5723 = _2473 ? _5722 : _2464;
    assign _4820 = _4812[7:7];
    assign _4819 = _4812[6:6];
    assign _4818 = _4812[5:5];
    assign _4817 = _4812[4:4];
    assign _4816 = _4812[3:3];
    assign _4815 = _4812[2:2];
    assign _4814 = _4812[1:1];
    assign _4810 = _4802[7:7];
    assign _4809 = _4802[6:6];
    assign _4808 = _4802[5:5];
    assign _4807 = _4802[4:4];
    assign _4806 = _4802[3:3];
    assign _4805 = _4802[2:2];
    assign _4804 = _4802[1:1];
    assign _4946 = _2325 ? _2418 : _4945;
    assign _220 = _4946;
    always @(posedge _438) begin
        if (_436)
            _4945 <= _1538;
        else
            _4945 <= _220;
    end
    assign _221 = _4945;
    assign _4340 = _4152 == _3705;
    assign _4341 = _4149 & _4340;
    assign _4338 = 9'b000000000;
    always @(posedge _438) begin
        if (_436)
            _4342 <= _4338;
        else
            if (_4341)
                _4342 <= _4142;
    end
    assign _4334 = _4152 == _3699;
    assign _4335 = _4149 & _4334;
    always @(posedge _438) begin
        if (_436)
            _4336 <= _4338;
        else
            if (_4335)
                _4336 <= _4142;
    end
    assign _4328 = _4152 == _3693;
    assign _4329 = _4149 & _4328;
    always @(posedge _438) begin
        if (_436)
            _4330 <= _4338;
        else
            if (_4329)
                _4330 <= _4142;
    end
    assign _4322 = _4152 == _3687;
    assign _4323 = _4149 & _4322;
    always @(posedge _438) begin
        if (_436)
            _4324 <= _4338;
        else
            if (_4323)
                _4324 <= _4142;
    end
    assign _4316 = _4152 == _3681;
    assign _4317 = _4149 & _4316;
    always @(posedge _438) begin
        if (_436)
            _4318 <= _4338;
        else
            if (_4317)
                _4318 <= _4142;
    end
    assign _4310 = _4152 == _3675;
    assign _4311 = _4149 & _4310;
    always @(posedge _438) begin
        if (_436)
            _4312 <= _4338;
        else
            if (_4311)
                _4312 <= _4142;
    end
    assign _4304 = _4152 == _3669;
    assign _4305 = _4149 & _4304;
    always @(posedge _438) begin
        if (_436)
            _4306 <= _4338;
        else
            if (_4305)
                _4306 <= _4142;
    end
    assign _4298 = _4152 == _3663;
    assign _4299 = _4149 & _4298;
    always @(posedge _438) begin
        if (_436)
            _4300 <= _4338;
        else
            if (_4299)
                _4300 <= _4142;
    end
    assign _4292 = _4152 == _3657;
    assign _4293 = _4149 & _4292;
    always @(posedge _438) begin
        if (_436)
            _4294 <= _4338;
        else
            if (_4293)
                _4294 <= _4142;
    end
    assign _4286 = _4152 == _3651;
    assign _4287 = _4149 & _4286;
    always @(posedge _438) begin
        if (_436)
            _4288 <= _4338;
        else
            if (_4287)
                _4288 <= _4142;
    end
    assign _4280 = _4152 == _3645;
    assign _4281 = _4149 & _4280;
    always @(posedge _438) begin
        if (_436)
            _4282 <= _4338;
        else
            if (_4281)
                _4282 <= _4142;
    end
    assign _4274 = _4152 == _3639;
    assign _4275 = _4149 & _4274;
    always @(posedge _438) begin
        if (_436)
            _4276 <= _4338;
        else
            if (_4275)
                _4276 <= _4142;
    end
    assign _4268 = _4152 == _3633;
    assign _4269 = _4149 & _4268;
    always @(posedge _438) begin
        if (_436)
            _4270 <= _4338;
        else
            if (_4269)
                _4270 <= _4142;
    end
    assign _4262 = _4152 == _3627;
    assign _4263 = _4149 & _4262;
    always @(posedge _438) begin
        if (_436)
            _4264 <= _4338;
        else
            if (_4263)
                _4264 <= _4142;
    end
    assign _4256 = _4152 == _3621;
    assign _4257 = _4149 & _4256;
    always @(posedge _438) begin
        if (_436)
            _4258 <= _4338;
        else
            if (_4257)
                _4258 <= _4142;
    end
    assign _4250 = _4152 == _3615;
    assign _4251 = _4149 & _4250;
    always @(posedge _438) begin
        if (_436)
            _4252 <= _4338;
        else
            if (_4251)
                _4252 <= _4142;
    end
    assign _4244 = _4152 == _3609;
    assign _4245 = _4149 & _4244;
    always @(posedge _438) begin
        if (_436)
            _4246 <= _4338;
        else
            if (_4245)
                _4246 <= _4142;
    end
    assign _4238 = _4152 == _3603;
    assign _4239 = _4149 & _4238;
    always @(posedge _438) begin
        if (_436)
            _4240 <= _4338;
        else
            if (_4239)
                _4240 <= _4142;
    end
    assign _4232 = _4152 == _3597;
    assign _4233 = _4149 & _4232;
    always @(posedge _438) begin
        if (_436)
            _4234 <= _4338;
        else
            if (_4233)
                _4234 <= _4142;
    end
    assign _4226 = _4152 == _3591;
    assign _4227 = _4149 & _4226;
    always @(posedge _438) begin
        if (_436)
            _4228 <= _4338;
        else
            if (_4227)
                _4228 <= _4142;
    end
    assign _4220 = _4152 == _3585;
    assign _4221 = _4149 & _4220;
    always @(posedge _438) begin
        if (_436)
            _4222 <= _4338;
        else
            if (_4221)
                _4222 <= _4142;
    end
    assign _4214 = _4152 == _3579;
    assign _4215 = _4149 & _4214;
    always @(posedge _438) begin
        if (_436)
            _4216 <= _4338;
        else
            if (_4215)
                _4216 <= _4142;
    end
    assign _4208 = _4152 == _3573;
    assign _4209 = _4149 & _4208;
    always @(posedge _438) begin
        if (_436)
            _4210 <= _4338;
        else
            if (_4209)
                _4210 <= _4142;
    end
    assign _4202 = _4152 == _3567;
    assign _4203 = _4149 & _4202;
    always @(posedge _438) begin
        if (_436)
            _4204 <= _4338;
        else
            if (_4203)
                _4204 <= _4142;
    end
    assign _4196 = _4152 == _3561;
    assign _4197 = _4149 & _4196;
    always @(posedge _438) begin
        if (_436)
            _4198 <= _4338;
        else
            if (_4197)
                _4198 <= _4142;
    end
    assign _4190 = _4152 == _3555;
    assign _4191 = _4149 & _4190;
    always @(posedge _438) begin
        if (_436)
            _4192 <= _4338;
        else
            if (_4191)
                _4192 <= _4142;
    end
    assign _4184 = _4152 == _3549;
    assign _4185 = _4149 & _4184;
    always @(posedge _438) begin
        if (_436)
            _4186 <= _4338;
        else
            if (_4185)
                _4186 <= _4142;
    end
    assign _4178 = _4152 == _3543;
    assign _4179 = _4149 & _4178;
    always @(posedge _438) begin
        if (_436)
            _4180 <= _4338;
        else
            if (_4179)
                _4180 <= _4142;
    end
    assign _4172 = _4152 == _3537;
    assign _4173 = _4149 & _4172;
    always @(posedge _438) begin
        if (_436)
            _4174 <= _4338;
        else
            if (_4173)
                _4174 <= _4142;
    end
    assign _4166 = _4152 == _3531;
    assign _4167 = _4149 & _4166;
    always @(posedge _438) begin
        if (_436)
            _4168 <= _4338;
        else
            if (_4167)
                _4168 <= _4142;
    end
    assign _4160 = _4152 == _2923;
    assign _4161 = _4149 & _4160;
    always @(posedge _438) begin
        if (_436)
            _4162 <= _4338;
        else
            if (_4161)
                _4162 <= _4142;
    end
    assign _4948 = _4152 + _2923;
    assign _4949 = _4149 ? _4948 : _4152;
    assign _222 = _4949;
    always @(posedge _438) begin
        if (_436)
            _4152 <= _2921;
        else
            _4152 <= _222;
    end
    assign _4154 = _4152 == _2921;
    assign _4155 = _4149 & _4154;
    assign _4957 = _4956 ? g_byte : _4954;
    assign _4955 = _4951 ? g_byte : _4954;
    assign _4958 = _2586 ? _4957 : _4955;
    assign _223 = _4958;
    always @(posedge _438) begin
        if (_436)
            _4954 <= _1538;
        else
            _4954 <= _223;
    end
    assign _5079 = _2579 ? _4954 : g_byte;
    assign _4966 = _4965 ? f_eng_d : _4963;
    assign _4964 = _4960 ? f_eng_d : _4963;
    assign _4967 = _2659 ? _4966 : _4964;
    assign _4968 = _235 ? _4963 : _4967;
    assign _224 = _4968;
    always @(posedge _438) begin
        if (_436)
            _4963 <= _1538;
        else
            _4963 <= _224;
    end
    assign _4128 = f_rx_sr[0:0];
    assign _4130 = { _4128,
                     _1525 };
    assign _4126 = f_rx_sr[7:7];
    assign _4127 = { _1525,
                     _4126 };
    assign _4131 = f_rx_msb ? _4130 : _4127;
    assign _4121 = f_rx_sr[1:0];
    assign _4123 = { _4121,
                     _1512 };
    assign _4119 = f_rx_sr[7:6];
    assign _4120 = { _1512,
                     _4119 };
    assign _4124 = f_rx_msb ? _4123 : _4120;
    assign _4114 = f_rx_sr[2:0];
    assign _4116 = { _4114,
                     _2921 };
    assign _4112 = f_rx_sr[7:5];
    assign _4113 = { _2921,
                     _4112 };
    assign _4117 = f_rx_msb ? _4116 : _4113;
    assign _4107 = f_rx_sr[3:0];
    assign _4109 = { _4107,
                     _2299 };
    assign _4105 = f_rx_sr[7:4];
    assign _4106 = { _2299,
                     _4105 };
    assign _4110 = f_rx_msb ? _4109 : _4106;
    assign _4100 = f_rx_sr[4:0];
    assign _4102 = { _4100,
                     _1374 };
    assign _4098 = f_rx_sr[7:3];
    assign _4099 = { _1374,
                     _4098 };
    assign _4103 = f_rx_msb ? _4102 : _4099;
    assign _4093 = f_rx_sr[5:0];
    assign _4095 = { _4093,
                     _3713 };
    assign _4091 = f_rx_sr[7:2];
    assign _4092 = { _3713,
                     _4091 };
    assign _4096 = f_rx_msb ? _4095 : _4092;
    assign _4086 = f_rx_sr[6:0];
    assign _4088 = { _4086,
                     _1366 };
    assign _4084 = f_rx_sr[7:1];
    assign _4085 = { _1366,
                     _4084 };
    assign _4089 = f_rx_msb ? _4088 : _4085;
    assign _4972 = f_a_rx_op == _1530;
    assign _4974 = _4972 ? _2758 : f_rx_msb;
    assign _4970 = f_a_rx_op == _1529;
    assign _4976 = _4970 ? _1366 : _4974;
    assign _4977 = f_act_en ? _4976 : f_rx_msb;
    assign _225 = _4977;
    always @(posedge _438) begin
        if (_436)
            f_rx_msb <= _1366;
        else
            f_rx_msb <= _225;
    end
    assign _4082 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4077 = f_rx_n[2:0];
    assign _4078 = _1374 - _4077;
    always @* begin
        case (_4078)
        0:
            _4132 = _4082;
        1:
            _4132 = _4089;
        2:
            _4132 = _4096;
        3:
            _4132 = _4103;
        4:
            _4132 = _4110;
        5:
            _4132 = _4117;
        6:
            _4132 = _4124;
        default:
            _4132 = _4131;
        endcase
    end
    assign _5036 = _5018[3:0];
    assign _5035 = f_rx_sr[3:0];
    assign _5037 = { _5035,
                     _5036 };
    assign _5033 = _5018[1:0];
    assign _5032 = f_rx_sr[5:0];
    assign _5034 = { _5032,
                     _5033 };
    assign _5030 = _5018[0:0];
    assign _5029 = f_rx_sr[6:0];
    assign _5031 = { _5029,
                     _5030 };
    always @* begin
        case (_4997)
        0:
            _5038 = _5031;
        1:
            _5038 = _5034;
        2:
            _5038 = _5037;
        default:
            _5038 = _5018;
        endcase
    end
    assign _5026 = f_rx_sr[7:4];
    assign _5025 = _5018[3:0];
    assign _5027 = { _5025,
                     _5026 };
    assign _5023 = f_rx_sr[7:2];
    assign _5022 = _5018[1:0];
    assign _5024 = { _5022,
                     _5023 };
    assign _5020 = f_rx_sr[7:1];
    always @* begin
        case (_4997)
        0:
            _5017 = _2572;
        1:
            _5017 = _3774;
        2:
            _5017 = _3775;
        default:
            _5017 = _1536;
        endcase
    end
    assign _5010 = _5008[7:4];
    assign _5011 = { _2299,
                     _5010 };
    assign _5006 = _5004[7:2];
    assign _5007 = { _3713,
                     _5006 };
    assign _5002 = f_pins_s[7:1];
    assign _5003 = { _1366,
                     _5002 };
    assign _5000 = _4991[0:0];
    assign _5004 = _5000 ? _5003 : f_pins_s;
    assign _4999 = _4991[1:1];
    assign _5008 = _4999 ? _5007 : _5004;
    assign _4998 = _4991[2:2];
    assign _5012 = _4998 ? _5011 : _5008;
    assign _5018 = _5012 & _5017;
    assign _5019 = _5018[0:0];
    assign _5021 = { _5019,
                     _5020 };
    always @* begin
        case (_4997)
        0:
            _5028 = _5021;
        1:
            _5028 = _5024;
        2:
            _5028 = _5027;
        default:
            _5028 = _5018;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5039 = f_rx_sr;
        1:
            _5039 = _5028;
        2:
            _5039 = _5038;
        default:
            _5039 = f_rx_sr;
        endcase
    end
    assign _5040 = f_act_en ? _5039 : f_rx_sr;
    assign _226 = _5040;
    always @(posedge _438) begin
        if (_436)
            f_rx_sr <= _1538;
        else
            f_rx_sr <= _226;
    end
    assign _4133 = f_partial ? _4132 : f_rx_sr;
    always @(posedge _438) begin
        if (_436)
            f_eng_d <= _1538;
        else
            f_eng_d <= _4133;
    end
    assign _4965 = f_eng_wait & f_eng_push;
    assign _5069 = _4965 ? f_eng_wait : _1366;
    assign _4959 = ~ f_eng_wait;
    assign _4960 = _4959 & f_eng_push;
    assign _5067 = _4960 ? _2758 : f_eng_wait;
    assign _5056 = _5054[3:0];
    assign _4995 = _228[4:3];
    assign _228 = host_rx_group;
    assign _4992 = _228[2:0];
    assign _4991 = _4986[2:0];
    assign _4993 = _4991 == _4992;
    assign _4996 = _4993 ? _4995 : _3713;
    assign _4985 = _230[39:35];
    assign _4984 = _230[34:30];
    assign _4983 = _230[29:25];
    assign _4982 = _230[24:20];
    assign _4981 = _230[19:15];
    assign _4980 = _230[14:10];
    assign _4979 = _230[9:5];
    assign _230 = host_rx_map;
    assign _4978 = _230[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _4986 = _4978;
        1:
            _4986 = _4979;
        2:
            _4986 = _4980;
        3:
            _4986 = _4981;
        4:
            _4986 = _4982;
        5:
            _4986 = _4983;
        6:
            _4986 = _4984;
        default:
            _4986 = _4985;
        endcase
    end
    assign _4987 = _4986[4:3];
    assign _4989 = _4987 == _3713;
    assign _4990 = ~ _4989;
    assign _4997 = _4990 ? _4987 : _4996;
    always @* begin
        case (_4997)
        0:
            _5053 = _2923;
        1:
            _5053 = _3531;
        2:
            _5053 = _3543;
        default:
            _5053 = _3567;
        endcase
    end
    assign _5048 = { gnd,
                     f_rx_n };
    assign _5054 = _5048 + _5053;
    assign _5055 = _3567 < _5054;
    assign _5058 = _5055 ? _2259 : _5056;
    assign _5044 = f_a_rx_op == _2910;
    assign _5046 = _5044 ? _2299 : f_rx_n;
    assign _5042 = f_a_rx_op == _1530;
    assign _5059 = _5042 ? _5058 : _5046;
    assign _5041 = f_a_rx_op == _1529;
    assign _5060 = _5041 ? _5058 : _5059;
    assign _5061 = f_act_en ? _5060 : f_rx_n;
    assign _231 = _5061;
    always @(posedge _438) begin
        if (_436)
            f_rx_n <= _2299;
        else
            f_rx_n <= _231;
    end
    assign _2646 = f_rx_n == _2299;
    assign _2647 = ~ _2646;
    assign _2637 = _969[102:100];
    assign _2636 = _963[102:100];
    assign _2635 = _957[102:100];
    assign _2634 = _476[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2634;
        1:
            f_w_rx_pin = _2635;
        2:
            f_w_rx_pin = _2636;
        default:
            f_w_rx_pin = _2637;
        endcase
    end
    assign _2639 = f_w_rx_pin[0:0];
    assign _2633 = ~ f_entry_now;
    assign f_partial = _2633 & _2639;
    assign _2641 = ~ f_partial;
    assign _2648 = _2641 | _2647;
    assign _2626 = _969[97:96];
    assign _2625 = _963[97:96];
    assign _2624 = _957[97:96];
    assign _2623 = _476[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2623;
        1:
            f_w_rx_op = _2624;
        2:
            f_w_rx_op = _2625;
        default:
            f_w_rx_op = _2626;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3713 : f_w_rx_op;
    assign _2631 = f_a_rx_op == _2910;
    assign _2632 = f_act_en & _2631;
    assign _2649 = _2632 & _2648;
    always @(posedge _438) begin
        if (_436)
            f_eng_push <= _1366;
        else
            f_eng_push <= _2649;
    end
    assign _2658 = f_eng_wait | f_eng_push;
    assign _2655 = _2579 | _2582;
    assign _2656 = ~ _2655;
    assign _2654 = ~ _2547;
    assign _2657 = _2654 & _2656;
    assign _2659 = _2657 & _2658;
    assign _5070 = _2659 ? _5069 : _5067;
    assign _233 = host_rx_commit;
    always @(posedge _438) begin
        if (_436)
            _5064 <= _1366;
        else
            _5064 <= f_viol_now;
    end
    assign _234 = _5064;
    assign _5065 = _234 & _233;
    assign _235 = _5065;
    assign _5072 = _235 ? _1366 : _5070;
    assign _236 = _5072;
    always @(posedge _438) begin
        if (_436)
            f_eng_wait <= _1366;
        else
            f_eng_wait <= _236;
    end
    assign _5078 = f_eng_wait ? _4963 : f_eng_d;
    assign _4956 = _2579 & _2582;
    assign _5076 = _4956 ? _2579 : _1366;
    assign _2580 = _341 & _353;
    assign _2581 = ~ _2580;
    assign _2582 = _1870 & _2581;
    assign _4950 = ~ _2579;
    assign _4951 = _4950 & _2582;
    assign _5074 = _4951 ? _2758 : _2579;
    assign _5077 = _2586 ? _5076 : _5074;
    assign _237 = _5077;
    always @(posedge _438) begin
        if (_436)
            _2579 <= _1366;
        else
            _2579 <= _237;
    end
    assign _2585 = _2579 | _2582;
    assign _2584 = ~ _2547;
    assign _2586 = _2584 & _2585;
    assign _5080 = _2586 ? _5079 : _5078;
    assign _5081 = _2547 ? g_byte_0 : _5080;
    assign _238 = _5081;
    assign _239 = _238;
    assign _4141 = { gnd,
                     _239 };
    assign _241 = host_tx_data;
    assign _243 = host_tx_mark;
    assign _4140 = { _243,
                     _241 };
    assign _4142 = _412 ? _4141 : _4140;
    always @(posedge _438) begin
        if (_436)
            _4156 <= _4338;
        else
            if (_4155)
                _4156 <= _4142;
    end
    assign _5628 = _4139 + _2923;
    assign _5625 = ~ f_tx_empty;
    assign _2749 = ~ _353;
    assign _2750 = _341 & _2749;
    assign _2751 = ~ _2750;
    assign _2747 = ~ _2746;
    assign _1834 = ~ _353;
    assign _5614 = ~ _351;
    assign _5615 = _353 & _5614;
    assign _5616 = _5615 | _1830;
    assign _5619 = _5616 ? _1529 : _1530;
    assign _5607 = ~ _1852;
    assign _5608 = _1844 & _5607;
    assign _5609 = _875 | _5608;
    assign _5610 = _5609 | _5599;
    assign _5612 = _5610 ? _1530 : _5606;
    assign _5593 = g_run + _2474;
    assign _5590 = g_run + _2474;
    assign _5586 = vdd == g_last;
    assign _5584 = g_run == _1374;
    assign _5585 = ~ _5584;
    assign _5587 = _5585 & _5586;
    assign _5591 = _5587 ? _5590 : _2474;
    assign _5582 = _318 == _1530;
    assign _5594 = _5582 ? _5593 : _5591;
    assign _5595 = _5594 == _257;
    assign _5576 = g_run + _2474;
    assign _5572 = gnd == g_last;
    assign _5570 = g_run == _1374;
    assign _5571 = ~ _5570;
    assign _5573 = _5571 & _5572;
    assign _5577 = _5573 ? _5576 : _2474;
    assign _5568 = _318 == _1530;
    assign _5579 = _5568 ? _1374 : _5577;
    assign _5580 = _5579 == _257;
    assign _5596 = _2525 ? _5595 : _5580;
    assign _5597 = _1786 & _5596;
    assign _5598 = ~ _5597;
    assign _5564 = g_left == _4606;
    assign _5562 = g_left == _1512;
    assign _5565 = _4583 ? _5564 : _5562;
    assign _5557 = g_cnt + _6055;
    assign _5558 = _5557 == _1805;
    assign _5555 = g_cnt == _1805;
    assign _5559 = _1807 ? _5558 : _5555;
    assign _5553 = ~ _2534;
    assign _5554 = _1783 & _5553;
    assign _5560 = _5554 & _5559;
    assign _5566 = _5560 & _5565;
    assign _5599 = _5566 & _5598;
    assign _5601 = _5599 ? _2910 : _5552;
    assign _5603 = _2534 ? _3713 : _5601;
    assign _5549 = _1852 ? _5547 : _2910;
    assign _5543 = _1627 & _1625;
    assign _5545 = _5543 ? _1530 : g_mode;
    assign _5547 = _1832 ? _1530 : _5545;
    assign _5550 = _1844 ? _5549 : _5547;
    assign _5112 = _1852 ? _5111 : _5084;
    assign _5113 = _1844 ? _5112 : _5084;
    assign _244 = _5113;
    always @(posedge _438) begin
        if (_436)
            _5084 <= _1366;
        else
            _5084 <= _244;
    end
    assign _5125 = ~ _5111;
    assign _5123 = ~ f_lane1_out;
    assign _5124 = _5111 ? f_lane1_out : _5123;
    always @* begin
        case (_347)
        0:
            _5126 = _5111;
        1:
            _5126 = _5124;
        2:
            _5126 = _5125;
        default:
            _5126 = _5111;
        endcase
    end
    assign _5127 = _1852 ? _5126 : _2758;
    assign _5128 = _1844 ? _5127 : f_lane1_out;
    assign _1840 = g_ph == _1488;
    assign _1837 = ~ _1738;
    assign _1836 = ~ _1732;
    assign _1838 = _1836 & _1837;
    assign _1841 = _1838 & _1840;
    assign _1842 = _1632 ? vdd : _1841;
    assign _1843 = _351 ? _1781 : _1842;
    assign _5120 = ~ _1843;
    assign _5117 = _347 == _1530;
    assign _5114 = ~ _353;
    assign _5115 = _1605 & _5114;
    assign _5118 = _5115 & _5117;
    assign _5119 = _5118 & _1782;
    assign _5121 = _5119 & _5120;
    assign _5129 = _5121 ? _5084 : _5128;
    assign _5131 = _2500 ? _2758 : _5129;
    assign _5133 = _1827 ? _2758 : _5131;
    assign _5135 = _2485 ? _2758 : _5133;
    assign _5137 = _2483 ? _2758 : _5135;
    assign _245 = _5137;
    always @(posedge _438) begin
        if (_436)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _245;
    end
    assign _2498 = _1618 == f_lane1_out;
    assign _2499 = ~ _2498;
    assign _2492 = _347 == _1530;
    assign _2493 = ~ _2492;
    assign _2489 = ~ _351;
    assign _247 = host_lane1_readback;
    assign _2486 = ~ _353;
    assign _2487 = _1605 & _2486;
    assign _2488 = _2487 & _247;
    assign _2490 = _2488 & _2489;
    assign _2494 = _2490 & _2493;
    assign _2495 = _2494 & _1782;
    assign _2500 = _2495 & _2499;
    assign _5552 = _2500 ? _3713 : _5550;
    assign _1779 = ~ _1773;
    assign _1780 = _1776 & _1779;
    always @(posedge _438) begin
        if (_436)
            _1776 <= _1366;
        else
            _1776 <= _1773;
    end
    assign _1777 = ~ _1776;
    assign _1769 = _480[7:7];
    assign _1768 = _480[6:6];
    assign _1767 = _480[5:5];
    assign _1766 = _480[4:4];
    assign _1765 = _480[3:3];
    assign _1764 = _480[2:2];
    assign _1763 = _480[1:1];
    assign _1762 = _480[0:0];
    assign _249 = host_lane1_clk_pin;
    always @* begin
        case (_249)
        0:
            _1770 = _1762;
        1:
            _1770 = _1763;
        2:
            _1770 = _1764;
        3:
            _1770 = _1765;
        4:
            _1770 = _1766;
        5:
            _1770 = _1767;
        6:
            _1770 = _1768;
        default:
            _1770 = _1769;
        endcase
    end
    always @(posedge _438) begin
        if (_436)
            _1773 <= _1366;
        else
            _1773 <= _1770;
    end
    assign _1778 = _1773 & _1777;
    assign _251 = host_lane1_clk_edge;
    assign _1781 = _251 ? _1780 : _1778;
    assign _1760 = _1754 == _1488;
    assign _1757 = _1675 == _1754;
    assign _1748 = _345[15:2];
    assign _1749 = { _3713,
                     _1748 };
    assign _1745 = _345[15:1];
    assign _1746 = { _1366,
                     _1745 };
    assign _1750 = _1746 + _1749;
    assign _1742 = _345[15:1];
    assign _1743 = { _1366,
                     _1742 };
    assign _1740 = _353 & _1629;
    assign _1751 = _1740 ? _1750 : _1743;
    always @(posedge _438) begin
        if (_436)
            _1754 <= _1488;
        else
            _1754 <= _1751;
    end
    assign _1755 = g_ph == _1754;
    assign _1739 = ~ _1738;
    assign _1756 = _1739 & _1755;
    assign _1731 = ~ g_hoff;
    assign _1708 = _1705[17:0];
    assign _1702 = _1639 + _1641;
    always @(posedge _438) begin
        if (_436)
            _1705 <= _2016;
        else
            _1705 <= _1702;
    end
    assign _1706 = _1705[18:18];
    assign _1707 = ~ _1706;
    assign _1709 = { _1707,
                     _1708 };
    assign _1700 = _1692[17:0];
    assign _1698 = _1692[18:18];
    assign _1699 = ~ _1698;
    assign _1701 = { _1699,
                     _1700 };
    assign _1710 = _1701 < _1709;
    assign _1695 = _1692[17:0];
    assign _1690 = ~ _1670;
    assign _1689 = ~ _1688;
    assign _1691 = _1689 & _1690;
    assign _1685 = { gnd,
                     g_ph };
    assign _1678 = g_ph == _1488;
    assign _1679 = { _1678,
                     _1678 };
    assign _1680 = { _1679,
                     _1679 };
    assign _1681 = { _1680,
                     _1680 };
    assign _1682 = { _1681,
                     _1681 };
    assign _1683 = { _1682,
                     _1678 };
    assign _1676 = { gnd,
                     _1675 };
    assign _1684 = _1676 | _1683;
    assign _1669 = ~ _1668;
    assign _5539 = ~ g_hoff;
    assign _5536 = _1627 & _1625;
    assign _5537 = _5536 & _1629;
    assign _5538 = _5537 ? _1668 : g_hoff;
    assign _1734 = _1718 < g_ph;
    assign _1735 = ~ _1734;
    assign _1675 = g_ph - _6055;
    assign _5522 = g_ph + _6055;
    assign _5523 = _1738 ? _5522 : g_ph;
    assign _5524 = _1732 ? _1675 : _5523;
    assign _5526 = _1632 ? _1488 : _5524;
    assign _5528 = _5526 + _6055;
    assign _5169 = _5165 == _1443;
    assign _5161 = { gnd,
                     _345 };
    always @(posedge _438) begin
        if (_436)
            _5164 <= _1443;
        else
            _5164 <= _5161;
    end
    assign _5155 = { gnd,
                     _345 };
    assign _5157 = _5155 - _4868;
    always @(posedge _438) begin
        if (_436)
            _5160 <= _1443;
        else
            _5160 <= _5157;
    end
    assign _253 = host_lane1_div_frac;
    assign _5173 = { gnd,
                     _253 };
    assign _5175 = _5174[7:0];
    assign _5176 = _5171 ? _5175 : _5146;
    assign _5177 = _5143 ? _5176 : _5146;
    assign _5179 = _2485 ? _1538 : _5177;
    assign _254 = _5179;
    always @(posedge _438) begin
        if (_436)
            _5146 <= _1538;
        else
            _5146 <= _254;
    end
    assign _5172 = { gnd,
                     _5146 };
    assign _5174 = _5172 + _5173;
    assign _5180 = _5174[8:8];
    assign _5181 = _5171 ? _5180 : g_extra_0;
    assign _5182 = _5143 ? _5181 : g_extra_0;
    assign _5184 = _2485 ? _1366 : _5182;
    assign _255 = _5184;
    always @(posedge _438) begin
        if (_436)
            g_extra_0 <= _1366;
        else
            g_extra_0 <= _255;
    end
    assign _5165 = g_extra_0 ? _5164 : _5160;
    assign _5151 = { gnd,
                     g_ph };
    assign _5166 = _5151 == _5165;
    assign _1737 = _1712 & _1736;
    assign _1738 = _1737 & g_hoff;
    assign _5149 = ~ _1738;
    assign _5148 = ~ _1732;
    assign _5150 = _5148 & _5149;
    assign _5167 = _5150 & _5166;
    assign _5170 = _1632 ? _5169 : _5167;
    assign _5147 = ~ _351;
    assign _5171 = _5147 & _5170;
    assign _5530 = _5171 ? _1488 : _5528;
    assign _5142 = ~ _351;
    assign _5519 = ~ _1910;
    assign _2357 = f_pkt_tx_req1 | _2356;
    assign _2333 = f_pkt_tx_req0 | _2330;
    assign _2334 = ~ _2333;
    assign _5499 = f_pkt_gh & _5237;
    assign _5446 = f_pkt_wr1 ? _1366 : f_pkt_wv1;
    assign _1894 = _1892 == _1529;
    assign f_pkt_wr1 = f_rmw_go & _1894;
    assign _1876 = ~ f_pkt_wv1;
    assign _1896 = _1876 | f_pkt_wr1;
    assign _1871 = _341 & _353;
    assign _1865 = ~ g_rx_push;
    assign _1859 = g_bitpos + _2474;
    assign _1854 = ~ _1791;
    assign g_tx_bit_0 = _1844 & _1852;
    assign _1855 = g_tx_bit_0 & _1854;
    assign _1856 = _1855 & g_data_left;
    assign _1857 = _1816 | _1856;
    assign _1860 = _1857 ? _1859 : g_bitpos;
    assign _1862 = _1860 == _1374;
    assign _1863 = ~ _1862;
    assign _1828 = _1827 & _353;
    assign _1864 = _1828 & _1863;
    assign _1866 = _1864 & _1865;
    always @(posedge _438) begin
        if (_436)
            _1869 <= _1366;
        else
            _1869 <= _1866;
    end
    assign _1821 = g_bitpos == _2801;
    assign _1812 = g_cnt[5:0];
    assign _1813 = _1812 < _265;
    assign _1814 = ~ _1813;
    assign _1808 = g_cnt[15:6];
    assign _1810 = _1808 == _1378;
    assign _1811 = ~ _1810;
    assign _1815 = _1811 | _1814;
    assign _257 = host_lane1_stuff_len;
    assign _5438 = g_run + _2474;
    assign _5439 = _2525 ? _5438 : _1374;
    assign _5434 = g_run + _2474;
    assign _5430 = _2525 == g_last;
    assign _5428 = g_run == _1374;
    assign _5429 = ~ _5428;
    assign _5431 = _5429 & _5430;
    assign _5435 = _5431 ? _5434 : _2474;
    assign _5426 = _318 == _1530;
    assign _5440 = _5426 ? _5439 : _5435;
    assign _5441 = _2534 ? _5424 : _5440;
    assign _5420 = g_run + _2474;
    assign _5421 = _5111 ? _5420 : _1374;
    assign _5416 = g_run + _2474;
    assign _5412 = _5111 == g_last;
    assign _5410 = g_run == _1374;
    assign _5411 = ~ _5410;
    assign _5413 = _5411 & _5412;
    assign _5417 = _5413 ? _5416 : _2474;
    assign _5408 = _318 == _1530;
    assign _5422 = _5408 ? _5421 : _5417;
    assign _5200 = _5199 ? _5197 : g_lim_0;
    assign _5201 = g_len_cap_0 ? _5200 : g_lim_0;
    assign _258 = _5201;
    always @(posedge _438) begin
        if (_436)
            g_lim_0 <= _1538;
        else
            g_lim_0 <= _258;
    end
    assign _1804 = { _1538,
                     g_lim_0 };
    assign _260 = host_lane1_frame_bits;
    assign _4561 = g_sr_0[14:0];
    assign _4562 = { _4561,
                     _2525 };
    assign _5202 = _1792 ? _4562 : g_sr_0;
    assign _5203 = _2534 ? g_sr_0 : _5202;
    assign _5204 = _1783 ? _5203 : g_sr_0;
    assign _5206 = _2485 ? _1488 : _5204;
    assign _261 = _5206;
    always @(posedge _438) begin
        if (_436)
            g_sr_0 <= _1488;
        else
            g_sr_0 <= _261;
    end
    assign _5192 = g_sr_0[3:0];
    assign _263 = host_lane1_len_max;
    assign _5193 = _263 < _5192;
    assign _5194 = _5193 ? _263 : _5192;
    assign _5196 = { _1366,
                     _5194,
                     _1374 };
    assign _265 = host_lane1_skip;
    assign _5190 = { _3713,
                     _265 };
    assign _5197 = _5190 + _5196;
    assign _5198 = { _1538,
                     _5197 };
    assign _5199 = _5198 < _260;
    assign _5227 = _5199 ? _2758 : g_len_known_0;
    assign _5213 = g_cnt[5:0];
    assign _5214 = _5213 == _302;
    assign _5209 = g_cnt[15:6];
    assign _5211 = _5209 == _1378;
    assign _5207 = ~ _304;
    assign _267 = host_lane1_len_en;
    assign _5208 = _267 & _5207;
    assign _5212 = _5208 & _5211;
    assign _5215 = _5212 & _5214;
    assign _5217 = _5215 ? _2758 : g_len_cap_0;
    assign _5218 = _1807 ? _5217 : g_len_cap_0;
    assign _5219 = _1792 ? _5218 : g_len_cap_0;
    assign _5220 = _2534 ? g_len_cap_0 : _5219;
    assign _5221 = _1783 ? _5220 : g_len_cap_0;
    assign _5223 = g_len_cap_0 ? _1366 : _5221;
    assign _5225 = _2485 ? _1366 : _5223;
    assign _268 = _5225;
    always @(posedge _438) begin
        if (_436)
            g_len_cap_0 <= _1366;
        else
            g_len_cap_0 <= _268;
    end
    assign _5228 = g_len_cap_0 ? _5227 : g_len_known_0;
    assign _5230 = _2485 ? _1366 : _5228;
    assign _269 = _5230;
    always @(posedge _438) begin
        if (_436)
            g_len_known_0 <= _1366;
        else
            g_len_known_0 <= _269;
    end
    assign _1805 = g_len_known_0 ? _1804 : _260;
    assign _5400 = g_cnt + _6055;
    assign _5401 = _1807 ? _5400 : _5398;
    assign _5402 = _1792 ? _5401 : _5398;
    assign _5375 = _2534 ? _5374 : _2525;
    assign _5108 = _5100[7:7];
    assign _5107 = _5100[6:6];
    assign _5106 = _5100[5:5];
    assign _5105 = _5100[4:4];
    assign _5104 = _5100[3:3];
    assign _5103 = _5100[2:2];
    assign _5102 = _5100[1:1];
    assign _5098 = _5090[7:7];
    assign _5097 = _5090[6:6];
    assign _5096 = _5090[5:5];
    assign _5095 = _5090[4:4];
    assign _5094 = _5090[3:3];
    assign _5093 = _5090[2:2];
    assign _5092 = _5090[1:1];
    assign _2417 = _427[127:120];
    assign _2416 = _427[119:112];
    assign _2415 = _427[111:104];
    assign _2414 = _427[103:96];
    assign _2413 = _427[95:88];
    assign _2412 = _427[87:80];
    assign _2411 = _427[79:72];
    assign _2410 = _427[71:64];
    assign _2409 = _427[63:56];
    assign _2408 = _427[55:48];
    assign _2407 = _427[47:40];
    assign _2406 = _427[39:32];
    assign _2405 = _427[31:24];
    assign _2404 = _427[23:16];
    assign _2403 = _427[15:8];
    assign _2402 = _427[7:0];
    always @* begin
        case (_1892)
        0:
            _2221 = f_pkt_wa0;
        1:
            _2221 = f_pkt_wa1;
        2:
            _2221 = _2220;
        default:
            _2221 = _2220;
        endcase
    end
    assign _2375 = f_pkt_addr0[11:0];
    assign _5231 = f_pkt_addr0[11:0];
    assign _5232 = f_pkt_acc0 ? _5231 : f_pkt_wa0;
    assign _270 = _5232;
    always @(posedge _438) begin
        if (_436)
            f_pkt_wa0 <= _1545;
        else
            f_pkt_wa0 <= _270;
    end
    assign _2376 = f_pkt_tx_req0 ? _2375 : f_pkt_wa0;
    assign _2372 = f_pkt_addr1[11:0];
    assign _5233 = f_pkt_addr1[11:0];
    assign _5234 = f_pkt_acc1 ? _5233 : f_pkt_wa1;
    assign _271 = _5234;
    always @(posedge _438) begin
        if (_436)
            f_pkt_wa1 <= _1545;
        else
            f_pkt_wa1 <= _271;
    end
    assign _2373 = f_pkt_tx_req1 ? _2372 : f_pkt_wa1;
    assign _1595 = ~ f_sweeping;
    assign _273 = host_pkt_addr;
    assign _1583 = { gnd,
                     _273 };
    assign _1589 = _1583 < _1588;
    assign _1590 = _276 & _1589;
    assign _5238 = ~ _5237;
    assign _5239 = f_pkt_gh & _5238;
    assign _274 = _5239;
    always @(posedge _438) begin
        if (_436)
            _2395 <= _1366;
        else
            _2395 <= _274;
    end
    assign _5266 = _1892 == _1530;
    assign _5267 = f_rmw_go & _5266;
    assign _276 = host_pkt_we;
    assign _5240 = _1596 ? _276 : _5237;
    assign _277 = _5240;
    always @(posedge _438) begin
        if (_436)
            _5237 <= _1366;
        else
            _5237 <= _277;
    end
    assign _5263 = ~ _5237;
    assign _1908 = f_pkt_addr1 < _1588;
    assign _1909 = ~ _1908;
    assign _1903 = { gnd,
                     _1900 };
    assign _279 = host_pkt1_start;
    assign _1902 = { gnd,
                     _279 };
    assign f_pkt_addr1 = _1902 + _1903;
    assign _1905 = f_pkt_addr1[12:12];
    assign _1906 = ~ _1905;
    assign _281 = host_pkt1_len;
    assign _5247 = 12'b000000000001;
    assign _5248 = _1900 + _5247;
    assign _5245 = _1900 + _5247;
    assign _5243 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5246 = _5243 ? _5245 : _1900;
    assign _5249 = f_pkt_acc1 ? _5248 : _5246;
    assign _5251 = _5242 ? _1545 : _5249;
    assign _282 = _5251;
    always @(posedge _438) begin
        if (_436)
            _1900 <= _1545;
        else
            _1900 <= _282;
    end
    assign _1901 = _1900 < _281;
    assign _1907 = _1901 & _1906;
    assign _1910 = _1907 & _1909;
    assign _2352 = ~ _2351;
    assign _2347 = ~ _2346;
    assign _2342 = _1627 | _1605;
    assign _5259 = _5242 ? _2758 : _2340;
    assign _5261 = _5257 ? _1366 : _5259;
    assign _283 = _5261;
    always @(posedge _438) begin
        if (_436)
            _2340 <= _1366;
        else
            _2340 <= _283;
    end
    assign _2336 = ~ _353;
    assign _2337 = _341 & _2336;
    assign _2341 = _2337 & _2340;
    assign _2343 = _2341 & _2342;
    assign _2348 = _2343 & _2347;
    assign _2353 = _2348 & _2352;
    assign f_pkt_tx_req1 = _2353 & _1910;
    assign _2363 = f_pkt_tx_req1 | _2356;
    assign _2364 = ~ _2363;
    assign _2360 = f_pkt_tx_req0 | _2330;
    assign _2361 = ~ _2360;
    assign _2362 = _2309 & _2361;
    assign _2365 = _2362 & _2364;
    assign f_pkt_gh = _2365 & _2368;
    assign _5264 = f_pkt_gh & _5263;
    assign _5268 = _5264 | _5267;
    assign _5270 = _5268 ? _1366 : _2368;
    assign _5272 = _1596 ? _2758 : _5270;
    assign _5274 = f_spec_we ? _1366 : _5272;
    assign _284 = _5274;
    always @(posedge _438) begin
        if (_436)
            _2368 <= _1366;
        else
            _2368 <= _284;
    end
    assign _5275 = _2368 | _2395;
    assign _285 = _5275;
    assign _1591 = _285 | _1590;
    assign _1592 = _287 & _1591;
    assign _1593 = ~ _1592;
    assign _287 = host_pkt_req;
    assign _1594 = _287 & _1593;
    assign _1596 = _1594 & _1595;
    assign _5276 = _1596 ? _273 : _2220;
    assign _288 = _5276;
    always @(posedge _438) begin
        if (_436)
            _2220 <= _1545;
        else
            _2220 <= _288;
    end
    assign _2374 = f_pkt_g1 ? _2373 : _2220;
    assign _2377 = f_pkt_g0 ? _2376 : _2374;
    assign _2378 = f_rmw_go ? _2221 : _2377;
    assign _5277 = _2378[3:0];
    assign _289 = _5277;
    always @(posedge _438) begin
        if (_436)
            _2401 <= _2299;
        else
            _2401 <= _289;
    end
    always @* begin
        case (_2401)
        0:
            _2418 = _2402;
        1:
            _2418 = _2403;
        2:
            _2418 = _2404;
        3:
            _2418 = _2405;
        4:
            _2418 = _2406;
        5:
            _2418 = _2407;
        6:
            _2418 = _2408;
        7:
            _2418 = _2409;
        8:
            _2418 = _2410;
        9:
            _2418 = _2411;
        10:
            _2418 = _2412;
        11:
            _2418 = _2413;
        12:
            _2418 = _2414;
        13:
            _2418 = _2415;
        14:
            _2418 = _2416;
        default:
            _2418 = _2417;
        endcase
    end
    assign _5281 = _2351 ? _2418 : _5280;
    assign _290 = _5281;
    always @(posedge _438) begin
        if (_436)
            _5280 <= _1538;
        else
            _5280 <= _290;
    end
    assign _291 = _5280;
    assign _5085 = ~ _353;
    assign _5086 = _341 & _5085;
    assign _5087 = _5086 ? _291 : _4344;
    assign _292 = _2346;
    assign _2745 = ~ _292;
    assign _2743 = ~ _353;
    assign _2744 = _341 & _2743;
    assign _2746 = _2744 ? _2745 : f_tx_empty;
    assign _5089 = _2746 ? _1536 : _5087;
    assign _5288 = g_byte[7:1];
    assign _5289 = { _2525,
                     _5288 };
    assign _5286 = g_byte[6:0];
    assign _5287 = { _5286,
                     _2525 };
    assign _5290 = _295 ? _5289 : _5287;
    assign _5291 = _1816 ? _5290 : _5285;
    assign _5292 = _1807 ? _5291 : _5285;
    assign _5293 = _1792 ? _5292 : _5285;
    assign _5294 = _2534 ? _5285 : _5293;
    assign _5282 = g_data_left ? _5090 : g_byte;
    assign _5283 = _1791 ? g_byte : _5282;
    assign _5284 = _1852 ? _5283 : g_byte;
    assign _5285 = _1844 ? _5284 : g_byte;
    assign _5295 = _1783 ? _5294 : _5285;
    assign _293 = _5295;
    always @(posedge _438) begin
        if (_436)
            g_byte <= _1538;
        else
            g_byte <= _293;
    end
    assign _2740 = g_bitpos == _1374;
    assign _2737 = ~ _1791;
    assign _2738 = _2737 & g_data_left;
    assign _2741 = _2738 & _2740;
    assign _5090 = _2741 ? _5089 : g_byte;
    assign _5091 = _5090[0:0];
    assign _5099 = { _5091,
                     _5092,
                     _5093,
                     _5094,
                     _5095,
                     _5096,
                     _5097,
                     _5098 };
    assign _295 = host_lane1_lsb_first;
    assign _5100 = _295 ? _5090 : _5099;
    assign _5101 = _5100[0:0];
    assign _5303 = g_bitpos + _2474;
    assign _5304 = _1816 ? _5303 : _5301;
    assign _5305 = _1807 ? _5304 : _5301;
    assign _5306 = _1792 ? _5305 : _5301;
    assign _5307 = _2534 ? _5301 : _5306;
    assign _5297 = g_bitpos + _2474;
    assign _5298 = g_data_left ? _5297 : g_bitpos;
    assign _5299 = _1791 ? g_bitpos : _5298;
    assign _5300 = _1852 ? _5299 : g_bitpos;
    assign _5301 = _1844 ? _5300 : g_bitpos;
    assign _5308 = _1783 ? _5307 : _5301;
    assign _5310 = _2485 ? _1374 : _5308;
    assign _296 = _5310;
    always @(posedge _438) begin
        if (_436)
            g_bitpos <= _1374;
        else
            g_bitpos <= _296;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5109 = _5101;
        1:
            _5109 = _5102;
        2:
            _5109 = _5103;
        3:
            _5109 = _5104;
        4:
            _5109 = _5105;
        5:
            _5109 = _5106;
        6:
            _5109 = _5107;
        default:
            _5109 = _5108;
        endcase
    end
    assign _298 = host_lane1_crc_inv;
    assign _300 = host_lane1_init;
    assign _5363 = g_crc[30:0];
    assign _5365 = { _5363,
                     _1366 };
    assign _5356 = g_crc[31:31];
    assign _5357 = _2525 ^ _5356;
    assign _5359 = _5357 ? _309 : _2941;
    assign _5353 = g_crc[30:0];
    assign _5355 = { _5353,
                     _1366 };
    assign _5360 = _5355 ^ _5359;
    assign _302 = host_lane1_len_pos;
    assign _5349 = g_cnt[5:0];
    assign _5350 = _5349 < _302;
    assign _5351 = ~ _5350;
    assign _5344 = g_cnt[15:6];
    assign _5346 = _5344 == _1378;
    assign _5347 = ~ _5346;
    assign _304 = host_lane1_crc_resid;
    assign _5343 = ~ _304;
    assign _5348 = _5343 | _5347;
    assign _5352 = _5348 | _5351;
    assign _5361 = _5352 ? _5360 : _5342;
    assign _5362 = _1807 ? _5361 : _5342;
    assign _306 = host_lane1_crc_width;
    assign _5320 = g_left - _4606;
    assign _5321 = _4583 ? _5320 : _5318;
    assign _5322 = _1792 ? _5321 : _5318;
    assign _5323 = _2534 ? _5318 : _5322;
    assign _5314 = g_left - _4606;
    assign _5315 = g_data_left ? g_left : _5314;
    assign _5316 = _1791 ? g_left : _5315;
    assign _5317 = _1852 ? _5316 : g_left;
    assign _5318 = _1844 ? _5317 : g_left;
    assign _5324 = _1783 ? _5323 : _5318;
    assign _5325 = _5312 ? _306 : _5324;
    assign _5327 = _2485 ? _1512 : _5325;
    assign _307 = _5327;
    always @(posedge _438) begin
        if (_436)
            g_left <= _1512;
        else
            g_left <= _307;
    end
    assign _1850 = g_left == _1512;
    assign _1851 = ~ _1850;
    assign _4581 = ~ g_data_left;
    assign _4580 = _1783 & _1792;
    assign _4582 = _4580 & _4581;
    assign _4583 = _4582 & _1851;
    assign _5366 = _4583 ? _5365 : _5362;
    assign _5367 = _1792 ? _5366 : _5342;
    assign _5368 = _2534 ? _5342 : _5367;
    assign _309 = host_lane1_poly;
    assign _5334 = g_crc[31:31];
    assign _5335 = _5111 ^ _5334;
    assign _5337 = _5335 ? _309 : _2941;
    assign _5331 = g_crc[30:0];
    assign _5333 = { _5331,
                     _1366 };
    assign _5338 = _5333 ^ _5337;
    assign _5328 = g_crc[30:0];
    assign _5330 = { _5328,
                     _1366 };
    assign _5339 = g_data_left ? _5338 : _5330;
    assign _5340 = _1791 ? g_crc : _5339;
    assign _5341 = _1852 ? _5340 : g_crc;
    assign _5342 = _1844 ? _5341 : g_crc;
    assign _5369 = _1783 ? _5368 : _5342;
    assign _5370 = _2485 ? _300 : _5369;
    assign _5372 = _2483 ? _2941 : _5370;
    assign _310 = _5372;
    always @(posedge _438) begin
        if (_436)
            g_crc <= _2941;
        else
            g_crc <= _310;
    end
    assign _4587 = g_crc[31:31];
    assign _4588 = _4587 ^ _298;
    assign _5110 = g_data_left ? _5109 : _4588;
    assign _5111 = _1791 ? _2531 : _5110;
    assign _5373 = _1852 ? _5111 : g_last;
    assign _5374 = _1844 ? _5373 : g_last;
    assign _5376 = _1783 ? _5375 : _5374;
    assign _5378 = _2485 ? _2758 : _5376;
    assign _311 = _5378;
    always @(posedge _438) begin
        if (_436)
            g_last <= vdd;
        else
            g_last <= _311;
    end
    assign _2530 = ~ g_last;
    assign _2527 = _318 == _1529;
    assign _2531 = _2527 ? _2530 : gnd;
    assign _5380 = _347 == _1529;
    assign _5381 = _5380 ? _1618 : g_prev;
    assign _5382 = _1783 ? _5381 : g_prev;
    assign _5384 = _2485 ? _2758 : _5382;
    assign _312 = _5384;
    always @(posedge _438) begin
        if (_436)
            g_prev <= vdd;
        else
            g_prev <= _312;
    end
    assign _2524 = _1618 == g_prev;
    assign _5385 = _1712 ? _1618 : _2520;
    assign _5386 = _1783 ? _2520 : _5385;
    assign _313 = _5386;
    always @(posedge _438) begin
        if (_436)
            _2520 <= _1366;
        else
            _2520 <= _313;
    end
    assign _2516 = ~ _1712;
    assign _5388 = _1712 ? _2758 : _2514;
    assign _5390 = _1783 ? _1366 : _5388;
    assign _5392 = _2485 ? _1366 : _5390;
    assign _314 = _5392;
    always @(posedge _438) begin
        if (_436)
            _2514 <= _1366;
        else
            _2514 <= _314;
    end
    assign _2510 = ~ _351;
    assign _2511 = _1629 & _2510;
    assign _2515 = _2511 & _2514;
    assign _2517 = _2515 & _2516;
    assign _2521 = _2517 ? _2520 : _1618;
    assign _2509 = _347 == _1529;
    assign _2525 = _2509 ? _2524 : _2521;
    assign _2532 = _2525 == _2531;
    assign _2533 = ~ _2532;
    assign _2534 = _1791 & _2533;
    assign _5403 = _2534 ? _5398 : _5402;
    assign _5394 = g_cnt + _6055;
    assign _5395 = g_data_left ? _5394 : g_cnt;
    assign _5396 = _1791 ? g_cnt : _5395;
    assign _5397 = _1852 ? _5396 : g_cnt;
    assign _5398 = _1844 ? _5397 : g_cnt;
    assign _5404 = _1783 ? _5403 : _5398;
    assign _5406 = _2485 ? _1488 : _5404;
    assign _315 = _5406;
    always @(posedge _438) begin
        if (_436)
            g_cnt <= _1488;
        else
            g_cnt <= _315;
    end
    assign g_data_left = g_cnt < _1805;
    assign _1845 = _1791 | g_data_left;
    assign _1852 = _1845 | _1851;
    assign _5423 = _1852 ? _5422 : g_run;
    assign _5424 = _1844 ? _5423 : g_run;
    assign _5442 = _1783 ? _5441 : _5424;
    assign _5444 = _2485 ? _1374 : _5442;
    assign _316 = _5444;
    always @(posedge _438) begin
        if (_436)
            g_run <= _1374;
        else
            g_run <= _316;
    end
    assign _1790 = g_run == _257;
    assign _318 = host_lane1_stuff;
    assign _1785 = _318 == _3713;
    assign _1786 = ~ _1785;
    assign _1791 = _1786 & _1790;
    assign _1792 = ~ _1791;
    assign _1793 = _1783 & _1792;
    assign _1807 = _1793 & g_data_left;
    assign _1816 = _1807 & _1815;
    assign g_rx_push = _1816 & _1821;
    always @(posedge _438) begin
        if (_436)
            g_push_r <= _1366;
        else
            g_push_r <= g_rx_push;
    end
    assign _1870 = g_push_r | _1869;
    assign f_pkt_push1 = _1870 & _1871;
    assign _1897 = f_pkt_push1 & _1896;
    assign f_pkt_acc1 = _1897 & _1910;
    assign _5448 = f_pkt_acc1 ? _2758 : _5446;
    assign _5450 = f_spec_we ? _1366 : _5448;
    assign _319 = _5450;
    always @(posedge _438) begin
        if (_436)
            f_pkt_wv1 <= _1366;
        else
            f_pkt_wv1 <= _319;
    end
    assign _2355 = _341 & _353;
    assign _2356 = _2355 & f_pkt_wv1;
    assign _5497 = f_pkt_g1 & _2356;
    assign _2329 = _391 & _407;
    assign _2330 = _2329 & f_pkt_wv0;
    assign _1585 = 7'b1000000;
    assign _5454 = _1585 < _321;
    assign _321 = host_spec_locs;
    assign _5452 = _321 == _1525;
    assign _5455 = _5452 | _5454;
    assign _5457 = _5455 ? _1585 : _321;
    assign _5458 = f_spec_we ? _5457 : _1586;
    assign _322 = _5458;
    always @(posedge _438) begin
        if (_436)
            _1586 <= _1585;
        else
            _1586 <= _322;
    end
    assign _1588 = { _1586,
                     _1512 };
    assign _2204 = f_pkt_addr0 < _1588;
    assign _2205 = ~ _2204;
    assign _2199 = { gnd,
                     _2196 };
    assign _324 = host_pkt0_start;
    assign _2198 = { gnd,
                     _324 };
    assign f_pkt_addr0 = _2198 + _2199;
    assign _2201 = f_pkt_addr0[12:12];
    assign _2202 = ~ _2201;
    assign _326 = host_pkt0_len;
    assign _5477 = _2196 + _5247;
    assign _5474 = _2196 + _5247;
    assign _5472 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5475 = _5472 ? _5474 : _2196;
    assign _5461 = f_pkt_g1 ? _1529 : _1530;
    assign _5463 = f_pkt_g0 ? _3713 : _5461;
    assign _327 = _5463;
    always @(posedge _438) begin
        if (_436)
            _1892 <= _3713;
        else
            _1892 <= _327;
    end
    assign _2190 = _1892 == _3713;
    assign _1888 = ~ _1887;
    assign f_rmw_go = _1879 & _1888;
    assign f_pkt_wr0 = f_rmw_go & _2190;
    assign _5465 = f_pkt_wr0 ? _1366 : f_pkt_wv0;
    assign _5467 = f_pkt_acc0 ? _2758 : _5465;
    assign _5469 = f_spec_we ? _1366 : _5467;
    assign _328 = _5469;
    always @(posedge _438) begin
        if (_436)
            f_pkt_wv0 <= _1366;
        else
            f_pkt_wv0 <= _328;
    end
    assign _2188 = ~ f_pkt_wv0;
    assign _2192 = _2188 | f_pkt_wr0;
    assign _2183 = _391 & _407;
    assign f_pkt_push0 = _2182 & _2183;
    assign _2193 = f_pkt_push0 & _2192;
    assign f_pkt_acc0 = _2193 & _2206;
    assign _5478 = f_pkt_acc0 ? _5477 : _5475;
    assign _5480 = _5471 ? _1545 : _5478;
    assign _329 = _5480;
    always @(posedge _438) begin
        if (_436)
            _2196 <= _1545;
        else
            _2196 <= _329;
    end
    assign _2197 = _2196 < _326;
    assign _2203 = _2197 & _2202;
    assign _2206 = _2203 & _2205;
    assign _5487 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5489 = _5471 ? _1366 : _5487;
    assign _5491 = _5486 ? _1366 : _5489;
    assign _330 = _5491;
    always @(posedge _438) begin
        if (_436)
            _2325 <= _1366;
        else
            _2325 <= _330;
    end
    assign _2326 = ~ _2325;
    assign _2321 = ~ _2320;
    assign _2316 = _1942 | _1920;
    assign _5493 = _5471 ? _2758 : _2314;
    assign _5495 = _5486 ? _1366 : _5493;
    assign _331 = _5495;
    always @(posedge _438) begin
        if (_436)
            _2314 <= _1366;
        else
            _2314 <= _331;
    end
    assign _2310 = ~ _407;
    assign _2311 = _391 & _2310;
    assign _2315 = _2311 & _2314;
    assign _2317 = _2315 & _2316;
    assign _2322 = _2317 & _2321;
    assign _2327 = _2322 & _2326;
    assign f_pkt_tx_req0 = _2327 & _2206;
    assign _2331 = f_pkt_tx_req0 | _2330;
    assign f_pkt_g0 = _2309 & _2331;
    assign _5496 = f_pkt_g0 & _2330;
    assign _5498 = _5496 | _5497;
    assign _5500 = _5498 | _5499;
    assign _333 = host_spec_locs_we;
    assign f_spec_we = _333 & _1563;
    assign _5502 = f_spec_we ? _1366 : _5500;
    assign _334 = _5502;
    always @(posedge _438) begin
        if (_436)
            _1879 <= _1366;
        else
            _1879 <= _334;
    end
    assign _2308 = ~ _1879;
    assign _1885 = ~ f_sweeping;
    assign _336 = host_rec_we;
    assign _1884 = _336 & _1563;
    assign f_store_we = _1884 & _1885;
    assign _1881 = f_beat < _2444;
    assign f_fetch_rd = f_in_fetch & _1881;
    assign _1883 = f_fetch_rd | f_sweeping;
    assign _1887 = _1883 | f_store_we;
    assign _2307 = ~ _1887;
    assign _2309 = _2307 & _2308;
    assign _2335 = _2309 & _2334;
    assign f_pkt_g1 = _2335 & _2357;
    assign _5503 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5505 = _5242 ? _1366 : _5503;
    assign _5507 = _5257 ? _1366 : _5505;
    assign _337 = _5507;
    always @(posedge _438) begin
        if (_436)
            _2351 <= _1366;
        else
            _2351 <= _337;
    end
    assign _5512 = _2351 ? _2758 : _2346;
    assign _5508 = ~ _353;
    assign _5509 = _341 & _5508;
    assign _5510 = _5509 & _2748;
    assign _5514 = _5510 ? _1366 : _5512;
    assign _5242 = _408 == _2803;
    assign _5516 = _5242 ? _1366 : _5514;
    assign _5255 = _408 == _2444;
    assign _5253 = _408 == _2802;
    assign _5256 = _5253 | _5255;
    assign _5257 = _5256 | _445;
    assign _5518 = _5257 ? _1366 : _5516;
    assign _338 = _5518;
    always @(posedge _438) begin
        if (_436)
            _2346 <= _1366;
        else
            _2346 <= _338;
    end
    assign _5520 = _2346 | _5519;
    assign _339 = _5520;
    assign _1829 = ~ _353;
    assign _341 = host_pkt1_en;
    assign _1830 = _341 & _1829;
    assign _1831 = _1627 & _1830;
    assign _1832 = _1831 & _339;
    assign _5139 = _1627 & _1625;
    assign _5138 = _1605 | _875;
    assign _5140 = _5138 | _5139;
    assign _5141 = _5140 | _1832;
    assign _5143 = _5141 & _5142;
    assign _5531 = _5143 ? _5530 : g_ph;
    assign _5533 = _2485 ? _1488 : _5531;
    assign _342 = _5533;
    always @(posedge _438) begin
        if (_436)
            g_ph <= _1488;
        else
            g_ph <= _342;
    end
    assign _1733 = g_ph < _1718;
    assign _1663 = _1655[7:7];
    assign _1662 = _1655[6:6];
    assign _1661 = _1655[5:5];
    assign _1660 = _1655[4:4];
    assign _1659 = _1655[3:3];
    assign _1658 = _1655[2:2];
    assign _1657 = _1655[1:1];
    assign _1656 = _1655[0:0];
    always @* begin
        case (_349)
        0:
            _1664 = _1656;
        1:
            _1664 = _1657;
        2:
            _1664 = _1658;
        3:
            _1664 = _1659;
        4:
            _1664 = _1660;
        5:
            _1664 = _1661;
        6:
            _1664 = _1662;
        default:
            _1664 = _1663;
        endcase
    end
    always @(posedge _438) begin
        if (_436)
            _1667 <= _1366;
        else
            _1667 <= _1664;
    end
    assign _1668 = _1667 == _1618;
    assign _1687 = ~ g_hoff;
    assign _1688 = _1687 & _1668;
    assign _1736 = _1688 ? _1735 : _1733;
    assign _1727 = _1692[17:0];
    assign _1725 = _1692[18:18];
    assign _1726 = ~ _1725;
    assign _1728 = { _1726,
                     _1727 };
    assign _1723 = _1720[17:0];
    assign _1714 = _345[15:1];
    assign _1715 = { _1366,
                     _1714 };
    always @(posedge _438) begin
        if (_436)
            _1718 <= _1488;
        else
            _1718 <= _1715;
    end
    assign _1720 = { gnd,
                     _1718,
                     _1529 };
    assign _1721 = _1720[18:18];
    assign _1722 = ~ _1721;
    assign _1724 = { _1722,
                     _1723 };
    assign _1729 = _1724 < _1728;
    assign _5534 = _1729 | _1736;
    assign _5535 = _1712 & _5534;
    assign _5540 = _5535 ? _5539 : _5538;
    assign _5542 = _2485 ? _1366 : _5540;
    assign _343 = _5542;
    always @(posedge _438) begin
        if (_436)
            g_hoff <= _1366;
        else
            g_hoff <= _343;
    end
    assign _1670 = g_hoff & _1669;
    assign _1686 = _1670 ? _1685 : _1684;
    assign _1692 = { _1686,
                     _1691,
                     vdd };
    assign _1693 = _1692[18:18];
    assign _1694 = ~ _1693;
    assign _1696 = { _1694,
                     _1695 };
    assign _1648 = _1645[17:0];
    assign _1641 = { _1374,
                     _345 };
    assign _345 = host_lane1_div_int;
    assign _1637 = _345[15:1];
    assign _1639 = { _3713,
                     _1637,
                     _3713 };
    assign _1642 = _1639 - _1641;
    always @(posedge _438) begin
        if (_436)
            _1645 <= _2016;
        else
            _1645 <= _1642;
    end
    assign _1646 = _1645[18:18];
    assign _1647 = ~ _1646;
    assign _1649 = { _1647,
                     _1648 };
    assign _1697 = _1649 < _1696;
    assign _1711 = _1697 & _1710;
    assign _875 = g_mode == _2910;
    assign _1634 = _1605 | _875;
    assign _1633 = _1625 & _1629;
    assign _1635 = _1633 & _1634;
    assign _1712 = _1635 & _1711;
    assign _1730 = _1712 & _1729;
    assign _1732 = _1730 & _1731;
    assign _1758 = _1732 ? _1757 : _1756;
    assign _347 = host_lane1_code;
    assign _1629 = _347 == _1530;
    assign _1630 = ~ _1629;
    assign _1627 = g_mode == _1529;
    assign _1631 = _1627 | _1630;
    assign _1624 = ~ _351;
    always @(posedge _438) begin
        if (_436)
            _1621 <= _1366;
        else
            _1621 <= _1618;
    end
    assign _1614 = _480[7:7];
    assign _1613 = _480[6:6];
    assign _1612 = _480[5:5];
    assign _1611 = _480[4:4];
    assign _1610 = _480[3:3];
    assign _1609 = _480[2:2];
    assign _1608 = _480[1:1];
    assign _1607 = _480[0:0];
    assign _349 = host_lane1_data_pin;
    always @* begin
        case (_349)
        0:
            _1615 = _1607;
        1:
            _1615 = _1608;
        2:
            _1615 = _1609;
        3:
            _1615 = _1610;
        4:
            _1615 = _1611;
        5:
            _1615 = _1612;
        6:
            _1615 = _1613;
        default:
            _1615 = _1614;
        endcase
    end
    always @(posedge _438) begin
        if (_436)
            _1618 <= _1366;
        else
            _1618 <= _1615;
    end
    assign _1622 = _1618 ^ _1621;
    assign _1623 = _353 & _1622;
    assign _1625 = _1623 & _1624;
    assign _1632 = _1625 & _1631;
    assign _1761 = _1632 ? _1760 : _1758;
    assign _351 = host_lane1_clk_pin_en;
    assign _1782 = _351 ? _1781 : _1761;
    assign _353 = host_lane1_dir;
    assign _1606 = _1605 & _353;
    assign _1783 = _1606 & _1782;
    assign _5604 = _1783 ? _5603 : _5552;
    assign _1827 = _408 == _2802;
    assign _5606 = _1827 ? _3713 : _5604;
    assign _5312 = _408 == _2801;
    assign _5613 = _5312 ? _5612 : _5606;
    assign _2485 = _408 == _2803;
    assign _5620 = _2485 ? _5619 : _5613;
    assign _2482 = _408 == _2444;
    assign _2483 = _2482 | _445;
    assign _5622 = _2483 ? _3713 : _5620;
    assign _354 = _5622;
    always @(posedge _438) begin
        if (_436)
            g_mode <= _3713;
        else
            g_mode <= _354;
    end
    assign _1605 = g_mode == _1530;
    assign _1833 = _1605 | _1832;
    assign _1835 = _1833 & _1834;
    assign _1844 = _1835 & _1843;
    assign _2742 = _1844 & _2741;
    assign _2748 = _2742 & _2747;
    assign _2752 = _2748 & _2751;
    assign _2733 = ~ _407;
    assign _2734 = _391 & _2733;
    assign _2735 = ~ _2734;
    assign _2736 = _2732 & _2735;
    assign _2753 = _2736 | _2752;
    assign _2718 = f_a_tx_op == _1530;
    assign _2716 = f_a_tx_op == _1529;
    assign _2719 = _2716 | _2718;
    assign _5623 = f_act_en & _2719;
    assign _5624 = _5623 | _2753;
    assign _355 = _5624;
    assign _5626 = _355 & _5625;
    assign _5629 = _5626 ? _5628 : _4139;
    assign _356 = _5629;
    always @(posedge _438) begin
        if (_436)
            _4139 <= _2921;
        else
            _4139 <= _356;
    end
    always @* begin
        case (_4139)
        0:
            _4343 = _4156;
        1:
            _4343 = _4162;
        2:
            _4343 = _4168;
        3:
            _4343 = _4174;
        4:
            _4343 = _4180;
        5:
            _4343 = _4186;
        6:
            _4343 = _4192;
        7:
            _4343 = _4198;
        8:
            _4343 = _4204;
        9:
            _4343 = _4210;
        10:
            _4343 = _4216;
        11:
            _4343 = _4222;
        12:
            _4343 = _4228;
        13:
            _4343 = _4234;
        14:
            _4343 = _4240;
        15:
            _4343 = _4246;
        16:
            _4343 = _4252;
        17:
            _4343 = _4258;
        18:
            _4343 = _4264;
        19:
            _4343 = _4270;
        20:
            _4343 = _4276;
        21:
            _4343 = _4282;
        22:
            _4343 = _4288;
        23:
            _4343 = _4294;
        24:
            _4343 = _4300;
        25:
            _4343 = _4306;
        26:
            _4343 = _4312;
        27:
            _4343 = _4318;
        28:
            _4343 = _4324;
        29:
            _4343 = _4330;
        30:
            _4343 = _4336;
        default:
            _4343 = _4342;
        endcase
    end
    assign _4344 = _4343[7:0];
    assign _4797 = ~ _407;
    assign _4798 = _391 & _4797;
    assign _4799 = _4798 ? _221 : _4344;
    assign _357 = _2320;
    assign _2729 = ~ _357;
    assign _2727 = ~ _407;
    assign _2728 = _391 & _2727;
    assign _2730 = _2728 ? _2729 : f_tx_empty;
    assign _4801 = _2730 ? _1536 : _4799;
    assign _5636 = g_byte_0[7:1];
    assign _5637 = { _2464,
                     _5636 };
    assign _5634 = g_byte_0[6:0];
    assign _5635 = { _5634,
                     _2464 };
    assign _5638 = _360 ? _5637 : _5635;
    assign _5639 = _2128 ? _5638 : _5633;
    assign _5640 = _2119 ? _5639 : _5633;
    assign _5641 = _2104 ? _5640 : _5633;
    assign _5642 = _2473 ? _5633 : _5641;
    assign _5630 = g_data_left_0 ? _4802 : g_byte_0;
    assign _5631 = _2103 ? g_byte_0 : _5630;
    assign _5632 = _2164 ? _5631 : g_byte_0;
    assign _5633 = _2156 ? _5632 : g_byte_0;
    assign _5643 = _2095 ? _5642 : _5633;
    assign _358 = _5643;
    always @(posedge _438) begin
        if (_436)
            g_byte_0 <= _1538;
        else
            g_byte_0 <= _358;
    end
    assign _4802 = _2725 ? _4801 : g_byte_0;
    assign _4803 = _4802[0:0];
    assign _4811 = { _4803,
                     _4804,
                     _4805,
                     _4806,
                     _4807,
                     _4808,
                     _4809,
                     _4810 };
    assign _360 = host_lane0_lsb_first;
    assign _4812 = _360 ? _4802 : _4811;
    assign _4813 = _4812[0:0];
    assign _5651 = g_bitpos_0 + _2474;
    assign _5652 = _2128 ? _5651 : _5649;
    assign _5653 = _2119 ? _5652 : _5649;
    assign _5654 = _2104 ? _5653 : _5649;
    assign _5655 = _2473 ? _5649 : _5654;
    assign _5645 = g_bitpos_0 + _2474;
    assign _5646 = g_data_left_0 ? _5645 : g_bitpos_0;
    assign _5647 = _2103 ? g_bitpos_0 : _5646;
    assign _5648 = _2164 ? _5647 : g_bitpos_0;
    assign _5649 = _2156 ? _5648 : g_bitpos_0;
    assign _5656 = _2095 ? _5655 : _5649;
    assign _5658 = _2424 ? _1374 : _5656;
    assign _361 = _5658;
    always @(posedge _438) begin
        if (_436)
            g_bitpos_0 <= _1374;
        else
            g_bitpos_0 <= _361;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4821 = _4813;
        1:
            _4821 = _4814;
        2:
            _4821 = _4815;
        3:
            _4821 = _4816;
        4:
            _4821 = _4817;
        5:
            _4821 = _4818;
        6:
            _4821 = _4819;
        default:
            _4821 = _4820;
        endcase
    end
    assign _363 = host_lane0_crc_inv;
    assign _365 = host_lane0_init;
    assign _5711 = g_crc_0[30:0];
    assign _5713 = { _5711,
                     _1366 };
    assign _5704 = g_crc_0[31:31];
    assign _5705 = _2464 ^ _5704;
    assign _5707 = _5705 ? _374 : _2941;
    assign _5701 = g_crc_0[30:0];
    assign _5703 = { _5701,
                     _1366 };
    assign _5708 = _5703 ^ _5707;
    assign _367 = host_lane0_len_pos;
    assign _5697 = g_cnt_0[5:0];
    assign _5698 = _5697 < _367;
    assign _5699 = ~ _5698;
    assign _5692 = g_cnt_0[15:6];
    assign _5694 = _5692 == _1378;
    assign _5695 = ~ _5694;
    assign _369 = host_lane0_crc_resid;
    assign _5691 = ~ _369;
    assign _5696 = _5691 | _5695;
    assign _5700 = _5696 | _5699;
    assign _5709 = _5700 ? _5708 : _5690;
    assign _5710 = _2119 ? _5709 : _5690;
    assign _371 = host_lane0_crc_width;
    assign _5668 = g_left_0 - _4606;
    assign _5669 = _4659 ? _5668 : _5666;
    assign _5670 = _2104 ? _5669 : _5666;
    assign _5671 = _2473 ? _5666 : _5670;
    assign _5662 = g_left_0 - _4606;
    assign _5663 = g_data_left_0 ? g_left_0 : _5662;
    assign _5664 = _2103 ? g_left_0 : _5663;
    assign _5665 = _2164 ? _5664 : g_left_0;
    assign _5666 = _2156 ? _5665 : g_left_0;
    assign _5672 = _2095 ? _5671 : _5666;
    assign _5673 = _5660 ? _371 : _5672;
    assign _5675 = _2424 ? _1512 : _5673;
    assign _372 = _5675;
    always @(posedge _438) begin
        if (_436)
            g_left_0 <= _1512;
        else
            g_left_0 <= _372;
    end
    assign _2162 = g_left_0 == _1512;
    assign _2163 = ~ _2162;
    assign _4657 = ~ g_data_left_0;
    assign _4656 = _2095 & _2104;
    assign _4658 = _4656 & _4657;
    assign _4659 = _4658 & _2163;
    assign _5714 = _4659 ? _5713 : _5710;
    assign _2104 = ~ _2103;
    assign _5715 = _2104 ? _5714 : _5690;
    assign _5716 = _2473 ? _5690 : _5715;
    assign _374 = host_lane0_poly;
    assign _5682 = g_crc_0[31:31];
    assign _5683 = _4823 ^ _5682;
    assign _5685 = _5683 ? _374 : _2941;
    assign _5679 = g_crc_0[30:0];
    assign _5681 = { _5679,
                     _1366 };
    assign _5686 = _5681 ^ _5685;
    assign _5676 = g_crc_0[30:0];
    assign _5678 = { _5676,
                     _1366 };
    assign _5687 = g_data_left_0 ? _5686 : _5678;
    assign _5688 = _2103 ? g_crc_0 : _5687;
    assign _5689 = _2164 ? _5688 : g_crc_0;
    assign _5690 = _2156 ? _5689 : g_crc_0;
    assign _5717 = _2095 ? _5716 : _5690;
    assign _5718 = _2424 ? _365 : _5717;
    assign _5720 = _2422 ? _2941 : _5718;
    assign _375 = _5720;
    always @(posedge _438) begin
        if (_436)
            g_crc_0 <= _2941;
        else
            g_crc_0 <= _375;
    end
    assign _4663 = g_crc_0[31:31];
    assign _4664 = _4663 ^ _363;
    assign _4822 = g_data_left_0 ? _4821 : _4664;
    assign _4823 = _2103 ? _2470 : _4822;
    assign _5721 = _2164 ? _4823 : g_last_0;
    assign _5722 = _2156 ? _5721 : g_last_0;
    assign _5724 = _2095 ? _5723 : _5722;
    assign _5726 = _2424 ? _2758 : _5724;
    assign _376 = _5726;
    always @(posedge _438) begin
        if (_436)
            g_last_0 <= vdd;
        else
            g_last_0 <= _376;
    end
    assign _2469 = ~ g_last_0;
    assign _2466 = _383 == _1529;
    assign _2470 = _2466 ? _2469 : gnd;
    assign _5728 = _401 == _1529;
    assign _5729 = _5728 ? _1933 : g_prev_0;
    assign _5730 = _2095 ? _5729 : g_prev_0;
    assign _5732 = _2424 ? _2758 : _5730;
    assign _377 = _5732;
    always @(posedge _438) begin
        if (_436)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _377;
    end
    assign _2463 = _1933 == g_prev_0;
    assign _5733 = _2024 ? _1933 : _2459;
    assign _5734 = _2095 ? _2459 : _5733;
    assign _378 = _5734;
    always @(posedge _438) begin
        if (_436)
            _2459 <= _1366;
        else
            _2459 <= _378;
    end
    assign _2455 = ~ _2024;
    assign _5736 = _2024 ? _2758 : _2453;
    assign _5738 = _2095 ? _1366 : _5736;
    assign _5740 = _2424 ? _1366 : _5738;
    assign _379 = _5740;
    always @(posedge _438) begin
        if (_436)
            _2453 <= _1366;
        else
            _2453 <= _379;
    end
    assign _2449 = ~ _403;
    assign _2450 = _1944 & _2449;
    assign _2454 = _2450 & _2453;
    assign _2456 = _2454 & _2455;
    assign _2460 = _2456 ? _2459 : _1933;
    assign _2448 = _401 == _1529;
    assign _2464 = _2448 ? _2463 : _2460;
    assign _2471 = _2464 == _2470;
    assign _2472 = ~ _2471;
    assign _2473 = _2103 & _2472;
    assign _5751 = _2473 ? _5746 : _5750;
    assign _5742 = g_cnt_0 + _6055;
    assign _5743 = g_data_left_0 ? _5742 : g_cnt_0;
    assign _5744 = _2103 ? g_cnt_0 : _5743;
    assign _5745 = _2164 ? _5744 : g_cnt_0;
    assign _5746 = _2156 ? _5745 : g_cnt_0;
    assign _5752 = _2095 ? _5751 : _5746;
    assign _5754 = _2424 ? _1488 : _5752;
    assign _380 = _5754;
    always @(posedge _438) begin
        if (_436)
            g_cnt_0 <= _1488;
        else
            g_cnt_0 <= _380;
    end
    assign g_data_left_0 = g_cnt_0 < _2117;
    assign _2157 = _2103 | g_data_left_0;
    assign _2164 = _2157 | _2163;
    assign _5771 = _2164 ? _5770 : g_run_0;
    assign _5772 = _2156 ? _5771 : g_run_0;
    assign _5790 = _2095 ? _5789 : _5772;
    assign _5792 = _2424 ? _1374 : _5790;
    assign _381 = _5792;
    always @(posedge _438) begin
        if (_436)
            g_run_0 <= _1374;
        else
            g_run_0 <= _381;
    end
    assign _2102 = g_run_0 == _207;
    assign _383 = host_lane0_stuff;
    assign _2097 = _383 == _3713;
    assign _2098 = ~ _2097;
    assign _2103 = _2098 & _2102;
    assign _2721 = ~ _2103;
    assign _2722 = _2721 & g_data_left_0;
    assign _2725 = _2722 & _2724;
    assign _2091 = ~ _2085;
    assign _2092 = _2088 & _2091;
    always @(posedge _438) begin
        if (_436)
            _2088 <= _1366;
        else
            _2088 <= _2085;
    end
    assign _2089 = ~ _2088;
    assign _2081 = _480[7:7];
    assign _2080 = _480[6:6];
    assign _2079 = _480[5:5];
    assign _2078 = _480[4:4];
    assign _2077 = _480[3:3];
    assign _2076 = _480[2:2];
    assign _2075 = _480[1:1];
    assign _2074 = _480[0:0];
    assign _385 = host_lane0_clk_pin;
    always @* begin
        case (_385)
        0:
            _2082 = _2074;
        1:
            _2082 = _2075;
        2:
            _2082 = _2076;
        3:
            _2082 = _2077;
        4:
            _2082 = _2078;
        5:
            _2082 = _2079;
        6:
            _2082 = _2080;
        default:
            _2082 = _2081;
        endcase
    end
    always @(posedge _438) begin
        if (_436)
            _2085 <= _1366;
        else
            _2085 <= _2082;
    end
    assign _2090 = _2085 & _2089;
    assign _387 = host_lane0_clk_edge;
    assign _2093 = _387 ? _2092 : _2090;
    assign _2152 = g_ph_0 == _1488;
    assign _2049 = _2024 & _2048;
    assign _2050 = _2049 & g_hoff_0;
    assign _2149 = ~ _2050;
    assign _2148 = ~ _2044;
    assign _2150 = _2148 & _2149;
    assign _2153 = _2150 & _2152;
    assign _2154 = _1947 ? vdd : _2153;
    assign _2155 = _403 ? _2093 : _2154;
    assign _2146 = ~ _407;
    assign _2145 = _1920 | _2144;
    assign _2147 = _2145 & _2146;
    assign _2156 = _2147 & _2155;
    assign _2726 = _2156 & _2725;
    assign _2732 = _2726 & _2731;
    assign _5793 = ~ _407;
    assign _5794 = _391 & _5793;
    assign _5795 = _5794 & _2732;
    assign _5799 = _5795 ? _1366 : _5797;
    assign _5471 = _408 == _2474;
    assign _5801 = _5471 ? _1366 : _5799;
    assign _5484 = _408 == _2444;
    assign _5482 = _408 == _2443;
    assign _5485 = _5482 | _5484;
    assign _5486 = _5485 | _445;
    assign _5803 = _5486 ? _1366 : _5801;
    assign _388 = _5803;
    always @(posedge _438) begin
        if (_436)
            _2320 <= _1366;
        else
            _2320 <= _388;
    end
    assign _5805 = _2320 | _5804;
    assign _389 = _5805;
    assign _2141 = ~ _407;
    assign _391 = host_pkt0_en;
    assign _2142 = _391 & _2141;
    assign _2143 = _1942 & _2142;
    assign _2144 = _2143 & _389;
    assign _4851 = _1942 & _1940;
    assign _4850 = _1920 | _861;
    assign _4852 = _4850 | _4851;
    assign _4853 = _4852 | _2144;
    assign _4855 = _4853 & _4854;
    assign _5816 = _4855 ? _5815 : g_ph_0;
    assign _5818 = _2424 ? _1488 : _5816;
    assign _392 = _5818;
    always @(posedge _438) begin
        if (_436)
            g_ph_0 <= _1488;
        else
            g_ph_0 <= _392;
    end
    assign _2045 = g_ph_0 < _2030;
    assign _1975 = _1655[7:7];
    assign _1974 = _1655[6:6];
    assign _1973 = _1655[5:5];
    assign _1972 = _1655[4:4];
    assign _1971 = _1655[3:3];
    assign _1970 = _1655[2:2];
    assign _1969 = _1655[1:1];
    assign _394 = pins_hn;
    always @(posedge _438) begin
        if (_436)
            _1655 <= _1538;
        else
            _1655 <= _394;
    end
    assign _1968 = _1655[0:0];
    always @* begin
        case (_399)
        0:
            _1976 = _1968;
        1:
            _1976 = _1969;
        2:
            _1976 = _1970;
        3:
            _1976 = _1971;
        4:
            _1976 = _1972;
        5:
            _1976 = _1973;
        6:
            _1976 = _1974;
        default:
            _1976 = _1975;
        endcase
    end
    always @(posedge _438) begin
        if (_436)
            _1979 <= _1366;
        else
            _1979 <= _1976;
    end
    assign _1980 = _1979 == _1933;
    assign _1999 = ~ g_hoff_0;
    assign _2000 = _1999 & _1980;
    assign _2048 = _2000 ? _2047 : _2045;
    assign _2039 = _2004[17:0];
    assign _2037 = _2004[18:18];
    assign _2038 = ~ _2037;
    assign _2040 = { _2038,
                     _2039 };
    assign _2035 = _2032[17:0];
    assign _2026 = _397[15:1];
    assign _2027 = { _1366,
                     _2026 };
    always @(posedge _438) begin
        if (_436)
            _2030 <= _1488;
        else
            _2030 <= _2027;
    end
    assign _2032 = { gnd,
                     _2030,
                     _1529 };
    assign _2033 = _2032[18:18];
    assign _2034 = ~ _2033;
    assign _2036 = { _2034,
                     _2035 };
    assign _2041 = _2036 < _2040;
    assign _5819 = _2041 | _2048;
    assign _5820 = _2024 & _5819;
    assign _5825 = _5820 ? _5824 : _5823;
    assign _5827 = _2424 ? _1366 : _5825;
    assign _395 = _5827;
    always @(posedge _438) begin
        if (_436)
            g_hoff_0 <= _1366;
        else
            g_hoff_0 <= _395;
    end
    assign _1982 = g_hoff_0 & _1981;
    assign _1998 = _1982 ? _1997 : _1996;
    assign _2004 = { _1998,
                     _2003,
                     vdd };
    assign _2005 = _2004[18:18];
    assign _2006 = ~ _2005;
    assign _2008 = { _2006,
                     _2007 };
    assign _1963 = _1960[17:0];
    assign _1956 = { _1374,
                     _397 };
    assign _397 = host_lane0_div_int;
    assign _1952 = _397[15:1];
    assign _1954 = { _3713,
                     _1952,
                     _3713 };
    assign _1957 = _1954 - _1956;
    always @(posedge _438) begin
        if (_436)
            _1960 <= _2016;
        else
            _1960 <= _1957;
    end
    assign _1961 = _1960[18:18];
    assign _1962 = ~ _1961;
    assign _1964 = { _1962,
                     _1963 };
    assign _2009 = _1964 < _2008;
    assign _2023 = _2009 & _2022;
    assign _861 = g_mode_0 == _2910;
    assign _1949 = _1920 | _861;
    assign _1948 = _1940 & _1944;
    assign _1950 = _1948 & _1949;
    assign _2024 = _1950 & _2023;
    assign _2042 = _2024 & _2041;
    assign _2044 = _2042 & _2043;
    assign _2070 = _2044 ? _2069 : _2068;
    assign _1944 = _401 == _1530;
    assign _1945 = ~ _1944;
    assign _1942 = g_mode_0 == _1529;
    assign _1946 = _1942 | _1945;
    assign _1939 = ~ _403;
    always @(posedge _438) begin
        if (_436)
            _1936 <= _1366;
        else
            _1936 <= _1933;
    end
    assign _1929 = _480[7:7];
    assign _1928 = _480[6:6];
    assign _1927 = _480[5:5];
    assign _1926 = _480[4:4];
    assign _1925 = _480[3:3];
    assign _1924 = _480[2:2];
    assign _1923 = _480[1:1];
    assign _1922 = _480[0:0];
    assign _399 = host_lane0_data_pin;
    always @* begin
        case (_399)
        0:
            _1930 = _1922;
        1:
            _1930 = _1923;
        2:
            _1930 = _1924;
        3:
            _1930 = _1925;
        4:
            _1930 = _1926;
        5:
            _1930 = _1927;
        6:
            _1930 = _1928;
        default:
            _1930 = _1929;
        endcase
    end
    always @(posedge _438) begin
        if (_436)
            _1933 <= _1366;
        else
            _1933 <= _1930;
    end
    assign _1937 = _1933 ^ _1936;
    assign _1938 = _407 & _1937;
    assign _1940 = _1938 & _1939;
    assign _1947 = _1940 & _1946;
    assign _2073 = _1947 ? _2072 : _2070;
    assign _2094 = _403 ? _2093 : _2073;
    assign _401 = host_lane0_code;
    assign _2431 = _401 == _1530;
    assign _2432 = ~ _2431;
    assign _403 = host_lane0_clk_pin_en;
    assign _2428 = ~ _403;
    assign _405 = host_lane0_readback;
    assign _407 = host_lane0_dir;
    assign _2425 = ~ _407;
    assign _2426 = _1920 & _2425;
    assign _2427 = _2426 & _405;
    assign _2429 = _2427 & _2428;
    assign _2433 = _2429 & _2432;
    assign _2434 = _2433 & _2094;
    assign _2439 = _2434 & _2438;
    assign _5841 = _2439 ? _3713 : _5839;
    assign _5893 = _2095 ? _5892 : _5841;
    assign _2139 = _408 == _2443;
    assign _5895 = _2139 ? _3713 : _5893;
    assign _5660 = _408 == _2807;
    assign _5902 = _5660 ? _5901 : _5895;
    assign _2424 = _408 == _2474;
    assign _5909 = _2424 ? _5908 : _5902;
    assign _3763 = _969[90:88];
    assign _3762 = _963[90:88];
    assign _3761 = _957[90:88];
    assign _3760 = _476[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3760;
        1:
            f_w_tx_pin = _3761;
        2:
            f_w_tx_pin = _3762;
        default:
            f_w_tx_pin = _3763;
        endcase
    end
    assign _3756 = _969[87:87];
    assign _3755 = _963[87:87];
    assign _3754 = _957[87:87];
    assign _3753 = _476[87:87];
    always @* begin
        case (f_winner)
        0:
            _3757 = _3753;
        1:
            _3757 = _3754;
        2:
            _3757 = _3755;
        default:
            _3757 = _3756;
        endcase
    end
    assign _5828 = ~ _3757;
    assign _5829 = _1505 & _5828;
    assign _5831 = _5829 ? f_w_tx_pin : _1374;
    assign _408 = _5831;
    assign _2421 = _408 == _2444;
    assign _2422 = _2421 | _445;
    assign _5911 = _2422 ? _3713 : _5909;
    assign _409 = _5911;
    always @(posedge _438) begin
        if (_436)
            g_mode_0 <= _3713;
        else
            g_mode_0 <= _409;
    end
    assign _1920 = g_mode_0 == _1530;
    assign _1921 = _1920 & _407;
    assign _2095 = _1921 & _2094;
    assign _2105 = _2095 & _2104;
    assign _2119 = _2105 & g_data_left_0;
    assign _2128 = _2119 & _2127;
    assign g_rx_push_0 = _2128 & _2133;
    always @(posedge _438) begin
        if (_436)
            g_push_r_0 <= _1366;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2182 = g_push_r_0 | _2181;
    assign _2547 = _2182 & _2546;
    assign _4748 = _2547 | _2586;
    assign _411 = host_rx_to_tx;
    assign _4749 = _411 & _4748;
    assign _412 = _4749;
    assign _4147 = _412 | _4146;
    assign _4149 = _4147 & _4148;
    assign _5912 = _4149 ^ _5626;
    assign _5918 = _5912 ? _5917 : _413;
    always @(posedge _438) begin
        if (_436)
            _5921 <= _1512;
        else
            _5921 <= _5918;
    end
    assign _413 = _5921;
    assign f_tx_empty = _413 == _1512;
    assign _5928 = ~ f_tx_empty;
    assign _5930 = _5928 & f_tx_head_mark;
    assign _5925 = f_a_tx_op == _1530;
    assign _2713 = _564[28:27];
    assign _2711 = _969[95:94];
    assign _2710 = _963[95:94];
    assign _2709 = _957[95:94];
    assign _2708 = _476[95:94];
    always @* begin
        case (f_winner)
        0:
            _2712 = _2708;
        1:
            _2712 = _2709;
        2:
            _2712 = _2710;
        default:
            _2712 = _2711;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2713 : _2712;
    assign _5923 = f_a_tx_op == _1529;
    assign _5926 = _5923 | _5925;
    assign _5927 = f_act_en & _5926;
    assign _5931 = _5927 ? _5930 : f_tx_last;
    assign _414 = _5931;
    always @(posedge _438) begin
        if (_436)
            f_tx_last <= _1366;
        else
            f_tx_last <= _414;
    end
    assign _1091 = _957[62:62];
    assign _1090 = _1088 == _2299;
    assign _1092 = _1090 & _1091;
    assign _1093 = _1092 & f_tx_last;
    assign _1094 = ~ _1093;
    assign _1088 = _957[61:58];
    always @* begin
        case (_1088)
        0:
            _1095 = _1094;
        1:
            _1095 = _827;
        2:
            _1095 = _831;
        3:
            _1095 = _835;
        4:
            _1095 = f_tx_empty;
        5:
            _1095 = _839;
        6:
            _1095 = f_flag6;
        7:
            _1095 = _856;
        8:
            _1095 = _861;
        9:
            _1095 = _864;
        10:
            _1095 = _867;
        11:
            _1095 = _870;
        12:
            _1095 = _875;
        13:
            _1095 = _878;
        14:
            _1095 = _889;
        default:
            _1095 = _892;
        endcase
    end
    assign _1096 = _1095 ^ _1091;
    assign _1083 = _957[57:42];
    assign _1085 = _1083 == _1363;
    assign _1073 = _427[105:90];
    assign _1072 = _471[105:90];
    assign _1070 = f_beat == _2443;
    assign _1071 = f_in_fetch & _1070;
    assign _1074 = _1071 ? _1073 : _1072;
    assign _1075 = { gnd,
                     _1074 };
    assign _1076 = _1075 + _1058;
    always @(posedge _438) begin
        if (_436)
            _1079 <= _1443;
        else
            _1079 <= _1076;
    end
    assign _1080 = _1079 < _1005;
    assign _1081 = ~ _1080;
    assign _1065 = _957[41:26];
    assign _1067 = _1065 == _1488;
    assign _1058 = { _1422,
                     _1057 };
    assign _1010 = _427[89:74];
    assign _1009 = _471[89:74];
    assign _1007 = f_beat == _2443;
    assign _1008 = f_in_fetch & _1007;
    assign _1011 = _1008 ? _1010 : _1009;
    assign _1012 = { gnd,
                     _1011 };
    assign _1059 = _1012 + _1058;
    always @(posedge _438) begin
        if (_436)
            _1062 <= _1443;
        else
            _1062 <= _1059;
    end
    assign gnd = 1'b0;
    assign _1005 = { gnd,
                     _1002 };
    assign _1063 = _1005 < _1062;
    assign _1064 = ~ _1063;
    assign _1068 = _1064 | _1067;
    assign _1082 = _1068 & _1081;
    assign _5952 = { _1381,
                     _5951 };
    assign _5946 = _522 + _6055;
    assign _5942 = _522 == _1363;
    assign _5943 = ~ _5942;
    assign _5944 = f_tick & _5943;
    assign _5947 = _5944 ? _5946 : _522;
    assign _5939 = f_a_rst[2:2];
    assign _5940 = f_act_en & _5939;
    assign _5953 = _5940 ? _5952 : _5947;
    assign _5955 = _2836 ? _1488 : _5953;
    assign _415 = _5955;
    always @(posedge _438) begin
        if (_436)
            _522 <= _1488;
        else
            _522 <= _415;
    end
    assign _1342 = _1312[0:0];
    assign _1344 = _1342 ? _775 : _1374;
    assign _1339 = _1312[1:1];
    assign _1341 = _1339 ? _749 : _1374;
    assign _1345 = _1341 < _1344;
    assign _1346 = _1345 ? _1344 : _1341;
    assign _1334 = _1312[2:2];
    assign _1336 = _1334 ? _721 : _1374;
    assign _1331 = _1312[3:3];
    assign _1333 = _1331 ? _695 : _1374;
    assign _1337 = _1333 < _1336;
    assign _1338 = _1337 ? _1336 : _1333;
    assign _1347 = _1338 < _1346;
    assign _1348 = _1347 ? _1346 : _1338;
    assign _1324 = _1312[4:4];
    assign _1326 = _1324 ? _665 : _1374;
    assign _1321 = _1312[5:5];
    assign _1323 = _1321 ? _639 : _1374;
    assign _1327 = _1323 < _1326;
    assign _1328 = _1327 ? _1326 : _1323;
    assign _1316 = _1312[6:6];
    assign _1318 = _1316 ? _611 : _1374;
    assign _1311 = _427[39:32];
    assign _1310 = _465[39:32];
    assign _1308 = f_beat == _2444;
    assign _1309 = f_in_fetch & _1308;
    assign _1312 = _1309 ? _1311 : _1310;
    assign _1313 = _1312[7:7];
    assign _1315 = _1313 ? _585 : _1374;
    assign _1319 = _1315 < _1318;
    assign _1320 = _1319 ? _1318 : _1315;
    assign _1329 = _1320 < _1328;
    assign _1330 = _1329 ? _1328 : _1320;
    assign _1349 = _1330 < _1348;
    assign _1350 = _1349 ? _1348 : _1330;
    always @(posedge _438) begin
        if (_436)
            f_adjage3 <= _1374;
        else
            f_adjage3 <= _1350;
    end
    assign _1206 = _1176[0:0];
    assign _1208 = _1206 ? _775 : _1374;
    assign _1203 = _1176[1:1];
    assign _1205 = _1203 ? _749 : _1374;
    assign _1209 = _1205 < _1208;
    assign _1210 = _1209 ? _1208 : _1205;
    assign _1198 = _1176[2:2];
    assign _1200 = _1198 ? _721 : _1374;
    assign _1195 = _1176[3:3];
    assign _1197 = _1195 ? _695 : _1374;
    assign _1201 = _1197 < _1200;
    assign _1202 = _1201 ? _1200 : _1197;
    assign _1211 = _1202 < _1210;
    assign _1212 = _1211 ? _1210 : _1202;
    assign _1188 = _1176[4:4];
    assign _1190 = _1188 ? _665 : _1374;
    assign _1185 = _1176[5:5];
    assign _1187 = _1185 ? _639 : _1374;
    assign _1191 = _1187 < _1190;
    assign _1192 = _1191 ? _1190 : _1187;
    assign _1180 = _1176[6:6];
    assign _1182 = _1180 ? _611 : _1374;
    assign _1175 = _427[55:48];
    assign _5958 = f_beat == _2807;
    assign _5959 = _5958 ? _427 : _468;
    assign _5956 = _460 == _1529;
    assign _5960 = _5956 ? _5959 : _468;
    assign _416 = _5960;
    always @(posedge _438) begin
        if (_436)
            _468 <= _464;
        else
            _468 <= _416;
    end
    assign _1174 = _468[55:48];
    assign _1172 = f_beat == _2807;
    assign _1173 = f_in_fetch & _1172;
    assign _1176 = _1173 ? _1175 : _1174;
    assign _1177 = _1176[7:7];
    assign _1179 = _1177 ? _585 : _1374;
    assign _1183 = _1179 < _1182;
    assign _1184 = _1183 ? _1182 : _1179;
    assign _1193 = _1184 < _1192;
    assign _1194 = _1193 ? _1192 : _1184;
    assign _1213 = _1194 < _1212;
    assign _1214 = _1213 ? _1212 : _1194;
    always @(posedge _438) begin
        if (_436)
            f_adjage2 <= _1374;
        else
            f_adjage2 <= _1214;
    end
    assign _1049 = _1019[0:0];
    assign _1051 = _1049 ? _775 : _1374;
    assign _1046 = _1019[1:1];
    assign _1048 = _1046 ? _749 : _1374;
    assign _1052 = _1048 < _1051;
    assign _1053 = _1052 ? _1051 : _1048;
    assign _1041 = _1019[2:2];
    assign _1043 = _1041 ? _721 : _1374;
    assign _1038 = _1019[3:3];
    assign _1040 = _1038 ? _695 : _1374;
    assign _1044 = _1040 < _1043;
    assign _1045 = _1044 ? _1043 : _1040;
    assign _1054 = _1045 < _1053;
    assign _1055 = _1054 ? _1053 : _1045;
    assign _1031 = _1019[4:4];
    assign _1033 = _1031 ? _665 : _1374;
    assign _1028 = _1019[5:5];
    assign _1030 = _1028 ? _639 : _1374;
    assign _1034 = _1030 < _1033;
    assign _1035 = _1034 ? _1033 : _1030;
    assign _1023 = _1019[6:6];
    assign _1025 = _1023 ? _611 : _1374;
    assign _1018 = _427[71:64];
    assign _5963 = f_beat == _2443;
    assign _5964 = _5963 ? _427 : _471;
    assign _5961 = _460 == _1529;
    assign _5965 = _5961 ? _5964 : _471;
    assign _417 = _5965;
    always @(posedge _438) begin
        if (_436)
            _471 <= _464;
        else
            _471 <= _417;
    end
    assign _1017 = _471[71:64];
    assign _1015 = f_beat == _2443;
    assign _1016 = f_in_fetch & _1015;
    assign _1019 = _1016 ? _1018 : _1017;
    assign _1020 = _1019[7:7];
    assign _1022 = _1020 ? _585 : _1374;
    assign _1026 = _1022 < _1025;
    assign _1027 = _1026 ? _1025 : _1022;
    assign _1036 = _1027 < _1035;
    assign _1037 = _1036 ? _1035 : _1027;
    assign _1056 = _1037 < _1055;
    assign _1057 = _1056 ? _1055 : _1037;
    always @(posedge _438) begin
        if (_436)
            f_adjage1 <= _1374;
        else
            f_adjage1 <= _1057;
    end
    assign _773 = { _3713,
                    f_tick };
    assign _770 = f_tage0 + _2474;
    assign _5967 = _460 == _1530;
    assign _5969 = _5967 ? _1374 : f_tage0;
    assign _5966 = _460 == _1529;
    assign _5970 = _5966 ? _774 : _5969;
    assign _418 = _5970;
    always @(posedge _438) begin
        if (_436)
            f_tage0 <= _1374;
        else
            f_tage0 <= _418;
    end
    assign _765 = f_tage0 == _2801;
    assign _766 = ~ _765;
    assign _760 = f_changed[0:0];
    assign _767 = _760 & _766;
    assign _768 = _767 & f_tick;
    assign _771 = _768 ? _770 : f_tage0;
    assign _757 = f_changed[0:0];
    assign _758 = ~ _757;
    assign _756 = f_chg_now[0:0];
    assign _759 = _756 & _758;
    assign _774 = _759 ? _773 : _771;
    assign _753 = f_changed_all[0:0];
    assign _754 = f_in_fetch & _753;
    assign _775 = _754 ? _774 : _1374;
    assign _751 = _546[0:0];
    assign _776 = _751 ? _775 : _1374;
    assign _747 = { _3713,
                    f_tick };
    assign _744 = f_tage1 + _2474;
    assign _5972 = _460 == _1530;
    assign _5974 = _5972 ? _1374 : f_tage1;
    assign _5971 = _460 == _1529;
    assign _5975 = _5971 ? _748 : _5974;
    assign _419 = _5975;
    always @(posedge _438) begin
        if (_436)
            f_tage1 <= _1374;
        else
            f_tage1 <= _419;
    end
    assign _739 = f_tage1 == _2801;
    assign _740 = ~ _739;
    assign _734 = f_changed[1:1];
    assign _741 = _734 & _740;
    assign _742 = _741 & f_tick;
    assign _745 = _742 ? _744 : f_tage1;
    assign _731 = f_changed[1:1];
    assign _732 = ~ _731;
    assign _730 = f_chg_now[1:1];
    assign _733 = _730 & _732;
    assign _748 = _733 ? _747 : _745;
    assign _727 = f_changed_all[1:1];
    assign _728 = f_in_fetch & _727;
    assign _749 = _728 ? _748 : _1374;
    assign _725 = _546[1:1];
    assign _750 = _725 ? _749 : _1374;
    assign _777 = _750 < _776;
    assign _778 = _777 ? _776 : _750;
    assign _719 = { _3713,
                    f_tick };
    assign _716 = f_tage2 + _2474;
    assign _5977 = _460 == _1530;
    assign _5979 = _5977 ? _1374 : f_tage2;
    assign _5976 = _460 == _1529;
    assign _5980 = _5976 ? _720 : _5979;
    assign _420 = _5980;
    always @(posedge _438) begin
        if (_436)
            f_tage2 <= _1374;
        else
            f_tage2 <= _420;
    end
    assign _711 = f_tage2 == _2801;
    assign _712 = ~ _711;
    assign _706 = f_changed[2:2];
    assign _713 = _706 & _712;
    assign _714 = _713 & f_tick;
    assign _717 = _714 ? _716 : f_tage2;
    assign _703 = f_changed[2:2];
    assign _704 = ~ _703;
    assign _702 = f_chg_now[2:2];
    assign _705 = _702 & _704;
    assign _720 = _705 ? _719 : _717;
    assign _699 = f_changed_all[2:2];
    assign _700 = f_in_fetch & _699;
    assign _721 = _700 ? _720 : _1374;
    assign _697 = _546[2:2];
    assign _722 = _697 ? _721 : _1374;
    assign _693 = { _3713,
                    f_tick };
    assign _690 = f_tage3 + _2474;
    assign _5982 = _460 == _1530;
    assign _5984 = _5982 ? _1374 : f_tage3;
    assign _5981 = _460 == _1529;
    assign _5985 = _5981 ? _694 : _5984;
    assign _421 = _5985;
    always @(posedge _438) begin
        if (_436)
            f_tage3 <= _1374;
        else
            f_tage3 <= _421;
    end
    assign _685 = f_tage3 == _2801;
    assign _686 = ~ _685;
    assign _680 = f_changed[3:3];
    assign _687 = _680 & _686;
    assign _688 = _687 & f_tick;
    assign _691 = _688 ? _690 : f_tage3;
    assign _677 = f_changed[3:3];
    assign _678 = ~ _677;
    assign _676 = f_chg_now[3:3];
    assign _679 = _676 & _678;
    assign _694 = _679 ? _693 : _691;
    assign _673 = f_changed_all[3:3];
    assign _674 = f_in_fetch & _673;
    assign _695 = _674 ? _694 : _1374;
    assign _671 = _546[3:3];
    assign _696 = _671 ? _695 : _1374;
    assign _723 = _696 < _722;
    assign _724 = _723 ? _722 : _696;
    assign _779 = _724 < _778;
    assign _780 = _779 ? _778 : _724;
    assign _663 = { _3713,
                    f_tick };
    assign _660 = f_tage4 + _2474;
    assign _5987 = _460 == _1530;
    assign _5989 = _5987 ? _1374 : f_tage4;
    assign _5986 = _460 == _1529;
    assign _5990 = _5986 ? _664 : _5989;
    assign _422 = _5990;
    always @(posedge _438) begin
        if (_436)
            f_tage4 <= _1374;
        else
            f_tage4 <= _422;
    end
    assign _655 = f_tage4 == _2801;
    assign _656 = ~ _655;
    assign _650 = f_changed[4:4];
    assign _657 = _650 & _656;
    assign _658 = _657 & f_tick;
    assign _661 = _658 ? _660 : f_tage4;
    assign _647 = f_changed[4:4];
    assign _648 = ~ _647;
    assign _646 = f_chg_now[4:4];
    assign _649 = _646 & _648;
    assign _664 = _649 ? _663 : _661;
    assign _643 = f_changed_all[4:4];
    assign _644 = f_in_fetch & _643;
    assign _665 = _644 ? _664 : _1374;
    assign _641 = _546[4:4];
    assign _666 = _641 ? _665 : _1374;
    assign _637 = { _3713,
                    f_tick };
    assign _634 = f_tage5 + _2474;
    assign _5992 = _460 == _1530;
    assign _5994 = _5992 ? _1374 : f_tage5;
    assign _5991 = _460 == _1529;
    assign _5995 = _5991 ? _638 : _5994;
    assign _423 = _5995;
    always @(posedge _438) begin
        if (_436)
            f_tage5 <= _1374;
        else
            f_tage5 <= _423;
    end
    assign _629 = f_tage5 == _2801;
    assign _630 = ~ _629;
    assign _624 = f_changed[5:5];
    assign _631 = _624 & _630;
    assign _632 = _631 & f_tick;
    assign _635 = _632 ? _634 : f_tage5;
    assign _621 = f_changed[5:5];
    assign _622 = ~ _621;
    assign _620 = f_chg_now[5:5];
    assign _623 = _620 & _622;
    assign _638 = _623 ? _637 : _635;
    assign _617 = f_changed_all[5:5];
    assign _618 = f_in_fetch & _617;
    assign _639 = _618 ? _638 : _1374;
    assign _615 = _546[5:5];
    assign _640 = _615 ? _639 : _1374;
    assign _667 = _640 < _666;
    assign _668 = _667 ? _666 : _640;
    assign _609 = { _3713,
                    f_tick };
    assign _606 = f_tage6 + _2474;
    assign _5997 = _460 == _1530;
    assign _5999 = _5997 ? _1374 : f_tage6;
    assign _5996 = _460 == _1529;
    assign _6000 = _5996 ? _610 : _5999;
    assign _424 = _6000;
    always @(posedge _438) begin
        if (_436)
            f_tage6 <= _1374;
        else
            f_tage6 <= _424;
    end
    assign _601 = f_tage6 == _2801;
    assign _602 = ~ _601;
    assign _596 = f_changed[6:6];
    assign _603 = _596 & _602;
    assign _604 = _603 & f_tick;
    assign _607 = _604 ? _606 : f_tage6;
    assign _593 = f_changed[6:6];
    assign _594 = ~ _593;
    assign _592 = f_chg_now[6:6];
    assign _595 = _592 & _594;
    assign _610 = _595 ? _609 : _607;
    assign _589 = f_changed_all[6:6];
    assign _590 = f_in_fetch & _589;
    assign _611 = _590 ? _610 : _1374;
    assign _587 = _546[6:6];
    assign _612 = _587 ? _611 : _1374;
    assign _583 = { _3713,
                    f_tick };
    assign _580 = f_tage7 + _2474;
    assign _6002 = _460 == _1530;
    assign _6004 = _6002 ? _1374 : f_tage7;
    assign _6001 = _460 == _1529;
    assign _6005 = _6001 ? _584 : _6004;
    assign _425 = _6005;
    always @(posedge _438) begin
        if (_436)
            f_tage7 <= _1374;
        else
            f_tage7 <= _425;
    end
    assign _561 = f_tage7 == _2801;
    assign _562 = ~ _561;
    assign _556 = f_changed[7:7];
    assign _563 = _556 & _562;
    assign _578 = _563 & f_tick;
    assign _581 = _578 ? _580 : f_tage7;
    assign _553 = f_changed[7:7];
    assign _554 = ~ _553;
    assign _552 = f_chg_now[7:7];
    assign _555 = _552 & _554;
    assign _584 = _555 ? _583 : _581;
    assign _549 = f_changed_all[7:7];
    assign _550 = f_in_fetch & _549;
    assign _585 = _550 ? _584 : _1374;
    assign _545 = _427[87:80];
    assign _427 = ram_rec_rdata;
    assign _6008 = f_beat == _2474;
    assign _6009 = _6008 ? _427 : _474;
    assign _6006 = _460 == _1529;
    assign _6010 = _6006 ? _6009 : _474;
    assign _428 = _6010;
    always @(posedge _438) begin
        if (_436)
            _474 <= _464;
        else
            _474 <= _428;
    end
    assign _544 = _474[87:80];
    assign _542 = f_beat == _2474;
    assign _543 = f_in_fetch & _542;
    assign _546 = _543 ? _545 : _544;
    assign _547 = _546[7:7];
    assign _586 = _547 ? _585 : _1374;
    assign _613 = _586 < _612;
    assign _614 = _613 ? _612 : _586;
    assign _669 = _614 < _668;
    assign _670 = _669 ? _668 : _614;
    assign _781 = _670 < _780;
    assign _782 = _781 ? _780 : _670;
    always @(posedge _438) begin
        if (_436)
            f_adjage0 <= _1374;
        else
            f_adjage0 <= _782;
    end
    always @* begin
        case (f_winner)
        0:
            _5949 = f_adjage0;
        1:
            _5949 = f_adjage1;
        2:
            _5949 = f_adjage2;
        default:
            _5949 = f_adjage3;
        endcase
    end
    assign _5951 = f_entry_now ? _1374 : _5949;
    assign _6025 = { _1381,
                     _5951 };
    assign _6022 = _519 + _6055;
    assign _6018 = _519 == _1363;
    assign _6019 = ~ _6018;
    assign _575 = 9'b111111111;
    assign _576 = _568 == _575;
    assign _573 = 6'b111111;
    assign _572 = _568[5:0];
    assign _574 = _572 == _573;
    assign _6011 = 9'b000000001;
    assign _6012 = _568 + _6011;
    assign _6014 = _2836 ? _4338 : _6012;
    assign _429 = _6014;
    always @(posedge _438) begin
        if (_436)
            _568 <= _4338;
        else
            _568 <= _429;
    end
    assign _569 = _568[2:0];
    assign _571 = _569 == _2801;
    assign _565 = _564[63:62];
    always @* begin
        case (_565)
        0:
            f_tick = vdd;
        1:
            f_tick = _571;
        2:
            f_tick = _574;
        default:
            f_tick = _576;
        endcase
    end
    assign _6020 = f_tick & _6019;
    assign _6023 = _6020 ? _6022 : _519;
    assign _6015 = f_a_rst[1:1];
    assign _6016 = f_act_en & _6015;
    assign _6026 = _6016 ? _6025 : _6023;
    assign _6028 = _2836 ? _1488 : _6026;
    assign _430 = _6028;
    always @(posedge _438) begin
        if (_436)
            _519 <= _1488;
        else
            _519 <= _430;
    end
    assign _1001 = _957[25:24];
    always @* begin
        case (_1001)
        0:
            _1002 = f_clk0;
        1:
            _1002 = _519;
        2:
            _1002 = _522;
        default:
            _1002 = _522;
        endcase
    end
    assign _1004 = _1002 == _1363;
    assign _1086 = _1004 ? _1085 : _1082;
    assign _502 = { f_in_eval,
                    f_in_eval };
    assign _503 = { _502,
                    _502 };
    assign _504 = { _503,
                    _503 };
    assign _969 = _475[511:400];
    assign f_chgmask3 = _969[23:16];
    assign _963 = _475[399:288];
    assign f_chgmask2 = _963[23:16];
    assign f_chgmask0 = _476[23:16];
    always @* begin
        case (f_winner)
        0:
            _6034 = f_chgmask0;
        1:
            _6034 = f_chgmask1;
        2:
            _6034 = f_chgmask2;
        default:
            _6034 = f_chgmask3;
        endcase
    end
    assign _6035 = _1505 ? _6034 : _1538;
    assign _6036 = ~ _6035;
    assign f_watch = _564[57:50];
    assign _6031 = ~ f_watch;
    assign _6032 = f_changed_all & _6031;
    assign _6037 = _6032 & _6036;
    assign _432 = host_keep_chg;
    assign _6029 = f_in_eval & _432;
    assign _6038 = _6029 ? _6037 : _1538;
    always @(posedge _438) begin
        if (_436)
            _6041 <= _1538;
        else
            _6041 <= _6038;
    end
    assign f_kept = _6041;
    assign _505 = f_kept & _504;
    always @(posedge _438) begin
        if (_436)
            _499 <= _1538;
        else
            _499 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _499;
    assign _6043 = _460 == _1530;
    assign _6045 = _6043 ? _1538 : f_changed;
    assign _6042 = _460 == _1529;
    assign _6046 = _6042 ? f_changed_all : _6045;
    assign _6048 = _2836 ? _1538 : _6046;
    assign _434 = _6048;
    always @(posedge _438) begin
        if (_436)
            f_changed <= _1538;
        else
            f_changed <= _434;
    end
    assign _501 = f_changed | f_chg_now;
    assign f_changed_all = _501 | _505;
    assign _995 = f_changed_all & f_chgmask1;
    assign _997 = _995 == _1538;
    assign _998 = ~ _997;
    assign f_chgmask1 = _957[23:16];
    assign _994 = f_chgmask1 == _1538;
    assign _999 = _994 | _998;
    assign _988 = _957[7:0];
    assign _986 = _957[15:8];
    assign vdd = 1'b1;
    assign _436 = clear;
    assign _438 = clock;
    assign _440 = pins_in;
    always @(posedge _438) begin
        if (_436)
            _480 <= _1538;
        else
            _480 <= _440;
    end
    always @(posedge _438) begin
        if (_436)
            f_pins_s <= _1538;
        else
            f_pins_s <= _480;
    end
    assign _987 = f_pins_s ^ _986;
    assign _989 = _987 & _988;
    assign _991 = _989 == _1538;
    assign _957 = _475[287:176];
    assign f_valid1 = _957[111:111];
    assign _992 = f_valid1 & _991;
    assign _1000 = _992 & _999;
    assign _1087 = _1000 & _1086;
    assign _1097 = _1087 & _1096;
    assign _1136 = _1097 & _1135;
    assign _1137 = f_in_eval & _1136;
    assign _1141 = _1137 & _1140;
    assign f_fire1 = _1141 & _984;
    assign _1304 = f_fire1 ? _1529 : _1302;
    assign f_winner = f_fire0 ? _3713 : _1304;
    always @* begin
        case (f_winner)
        0:
            _5936 = _5932;
        1:
            _5936 = _5933;
        2:
            _5936 = _5934;
        default:
            _5936 = _5935;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5937 : _5936;
    assign _6049 = f_a_rst[0:0];
    assign _2620 = f_beat == _2444;
    assign f_in_fetch = _460 == _1529;
    assign f_entry_now = f_in_fetch & _2620;
    assign f_act_en = f_entry_now | _1505;
    assign _6050 = f_act_en & _6049;
    assign _6060 = _6050 ? _6059 : _6057;
    assign _6062 = _2836 ? _1488 : _6060;
    assign _441 = _6062;
    always @(posedge _438) begin
        if (_436)
            f_clk0 <= _1488;
        else
            f_clk0 <= _441;
    end
    assign _2890 = _564[33:32];
    always @* begin
        case (_2890)
        0:
            _2891 = f_clk0;
        1:
            _2891 = _519;
        2:
            _2891 = _522;
        default:
            _2891 = _522;
        endcase
    end
    assign _2889 = _564[49:34];
    assign _2892 = _2889 < _2891;
    assign _564 = _475[63:0];
    assign _2887 = _564[31:31];
    assign _2885 = ~ _1505;
    assign _2886 = f_in_eval & _2885;
    assign _2888 = _2886 & _2887;
    assign _2893 = _2888 & _2892;
    assign _2898 = _2893 & _2897;
    assign _2906 = _2898 | f_unexp_now;
    assign f_viol_now = _2906 | f_amb_now;
    assign _6068 = f_viol_now ? _6067 : f_beat;
    assign _6071 = _1505 ? _6070 : _6068;
    assign _6064 = _460 == _1530;
    assign _6072 = _6064 ? _6071 : f_beat;
    assign _6063 = _460 == _1529;
    assign _6075 = _6063 ? _6074 : _6072;
    assign _6077 = _2836 ? _1374 : _6075;
    assign _442 = _6077;
    always @(posedge _438) begin
        if (_436)
            f_beat <= _1374;
        else
            f_beat <= _442;
    end
    assign _6080 = f_beat == _2444;
    assign _6081 = _6080 ? _427 : _465;
    assign _6078 = _460 == _1529;
    assign _6082 = _6078 ? _6081 : _465;
    assign _443 = _6082;
    always @(posedge _438) begin
        if (_436)
            _465 <= _464;
        else
            _465 <= _443;
    end
    assign _475 = { _465,
                    _468,
                    _471,
                    _474 };
    assign _476 = _475[175:64];
    assign f_valid0 = _476[111:111];
    assign _490 = f_valid0 & _489;
    assign _512 = _490 & _511;
    assign _812 = _512 & _811;
    assign _895 = _812 & _894;
    assign _942 = _895 & _941;
    assign f_in_eval = _460 == _1530;
    assign _943 = f_in_eval & _942;
    assign _952 = _943 & _951;
    assign f_fire0 = _952 & _984;
    assign _1394 = f_fire0 | f_fire1;
    assign _1395 = _1394 | f_fire2;
    assign _1505 = _1395 | f_fire3;
    assign _6101 = _1505 ? _6100 : _6098;
    assign _6086 = _460 == _2910;
    assign _6088 = _6086 ? _3713 : _460;
    assign _6084 = _460 == _1530;
    assign _6102 = _6084 ? _6101 : _6088;
    assign _6083 = _460 == _1529;
    assign _6105 = _6083 ? _6104 : _6102;
    assign _445 = host_stop;
    assign _6107 = _445 ? _3713 : _6105;
    assign _6109 = _2836 ? _1529 : _6107;
    assign _446 = _6109;
    always @(posedge _438) begin
        if (_436)
            _460 <= _3713;
        else
            _460 <= _446;
    end
    assign _1563 = _460 == _3713;
    assign _448 = host_verify;
    assign _3876 = _448 & _1563;
    assign _3878 = _3876 & _3877;
    assign _6111 = _3878 ? _2758 : f_sweeping;
    assign _6121 = f_sweeping ? _6120 : _6111;
    assign _449 = _6121;
    always @(posedge _438) begin
        if (_436)
            f_sweeping <= _1366;
        else
            f_sweeping <= _449;
    end
    assign _6134 = f_sweeping ? _6133 : _6127;
    assign _450 = _6134;
    always @(posedge _438) begin
        if (_436)
            f_image_valid <= _1366;
        else
            f_image_valid <= _450;
    end
    assign _452 = host_start;
    assign _2835 = _452 & f_image_valid;
    assign _2836 = _2835 & _2786;
    assign _6167 = _2836 ? _1538 : _6165;
    assign _453 = _6167;
    always @(posedge _438) begin
        if (_436)
            f_pout <= _1538;
        else
            f_pout <= _453;
    end
    assign _3801 = f_pout[7:7];
    assign _455 = host_pin_src;
    assign _3797 = _455[23:21];
    always @* begin
        case (_3797)
        0:
            _3808 = _3801;
        1:
            _3808 = f_lane0_out;
        2:
            _3808 = _3802;
        3:
            _3808 = _3803;
        4:
            _3808 = _3805;
        5:
            _3808 = f_lane1_out;
        6:
            _3808 = _3806;
        default:
            _3808 = _3807;
        endcase
    end
    assign _3872 = { _3808,
                     _3817,
                     _3826,
                     _3835,
                     _3844,
                     _3853,
                     _3862,
                     _3871 };
    assign _6169 = _3872 & _6168;
    assign pins_out = _6169;
    assign pins_oe = _3875;
    assign st_running = _3726;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1513;
    assign st_accepting = _3725;
    assign st_taken = _3723;
    assign st_taken_edge = _3720;
    assign st_viol = _3717;
    assign st_viol_kind = _3714;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2549;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3709;
    assign st_rx_empty = _3495;
    assign st_vlog_data = _3493;
    assign st_vlog_empty = _2934;
    assign st_cov_rdata = _2942;
    assign st_irq = _2938;
    assign st_halted_viol = _2871;
    assign st_rx_overflow = _2864;
    assign st_vlog_overflow = _2846;
    assign st_cov_overrun = _2839;
    assign st_host_err = _2820;
    assign st_host_err_cause = _2825;
    assign st_lane_active = _2765;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2757;
    assign st_drops = _2707;
    assign st_lane_status = _2544;
    assign st_pkt_busy = _285;
    assign st_pkt_rdata = _2398;
    assign st_pkt_cnt = _2392;
    assign st_cnt = _825;
    assign st_crc = _2391;
    assign st_spec_locs = _1586;
    assign ram_rec_addr = _2388;
    assign ram_rec_re = _2371;
    assign ram_rec_we = _2305;
    assign ram_rec_wdata = _2304;
    assign ram_cov_addr = _1582;
    assign ram_cov_re = _1577;
    assign ram_cov_we = _1574;
    assign ram_cov_wdata = _1561;

endmodule
