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
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_rx_pop,
    host_tx_push,
    host_lane0_div_frac,
    host_lane0_stuff_len,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_en,
    host_tx_data,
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
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_addr;
    input host_rx_pop;
    input host_tx_push;
    input [7:0] host_lane0_div_frac;
    input [2:0] host_lane0_stuff_len;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input host_lane0_len_en;
    input [7:0] host_tx_data;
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
    output [6:0] st_spec_locs;
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1449;
    wire _1446;
    wire _1447;
    wire [11:0] _1448;
    wire _1450;
    wire [11:0] _1451;
    wire [11:0] _1452;
    wire [11:0] _1438;
    wire [11:0] _1295;
    wire [11:0] _1292;
    wire [12:0] _1289;
    wire [9:0] _1286;
    wire [12:0] _1287;
    wire [12:0] _1288;
    wire [2:0] _1282;
    reg [2:0] _1262;
    wire [2:0] _1;
    reg [2:0] _1283;
    wire [12:0] _1284;
    wire [12:0] _1269;
    wire [12:0] _1268;
    wire [15:0] _1263;
    wire _1267;
    wire [12:0] _1270;
    wire [12:0] _2;
    reg [12:0] _1279;
    wire _1285;
    wire [12:0] _1290;
    wire [12:0] _1276;
    wire _1291;
    wire [11:0] _1294;
    wire _1274;
    wire [15:0] _1271;
    wire _1272;
    wire _3;
    reg _1275;
    wire [11:0] _1296;
    wire [11:0] _4;
    reg [11:0] _1439;
    wire [11:0] _1299;
    reg [1:0] _1265;
    reg [15:0] _1266;
    wire [15:0] _1297;
    wire _1298;
    wire [11:0] _1301;
    wire [11:0] _5;
    reg [11:0] _1436;
    wire _1440;
    wire _1441;
    wire [11:0] _1442;
    wire [11:0] _1433;
    wire _1443;
    wire [11:0] _1444;
    wire [7:0] _1431;
    wire _1432;
    wire [11:0] _1445;
    wire [7:0] _1429;
    wire [7:0] _1428;
    wire [1:0] _1423;
    wire [1:0] _1422;
    wire _1411;
    wire _1403;
    wire _1412;
    wire _6;
    reg _1421;
    wire [1:0] _1424;
    wire [6:0] _1418;
    wire [8:0] _1425;
    wire [7:0] _1416;
    wire [8:0] _1417;
    wire [8:0] _1426;
    wire _1427;
    wire [7:0] _1430;
    wire [31:0] _1453;
    wire [31:0] _8;
    wire [31:0] _1454;
    wire _1467;
    wire _1465;
    wire _1460;
    wire _1458;
    wire _1457;
    wire _1459;
    wire _1461;
    wire f_host_cov_we;
    wire _1469;
    wire _1468;
    wire _1470;
    wire [7:0] _12;
    reg [7:0] _1474;
    wire [7:0] _14;
    wire [7:0] _1471;
    wire [7:0] _1475;
    wire [127:0] _17;
    wire [7:0] _2244;
    wire [3:0] _2242;
    wire [3:0] _2241;
    wire _2243;
    wire [7:0] _2245;
    wire [7:0] _2239;
    wire [3:0] _2237;
    wire [3:0] _2236;
    wire _2238;
    wire [7:0] _2240;
    wire [7:0] _2234;
    wire [3:0] _2232;
    wire [3:0] _2231;
    wire _2233;
    wire [7:0] _2235;
    wire [7:0] _2229;
    wire [3:0] _2227;
    wire [3:0] _2226;
    wire _2228;
    wire [7:0] _2230;
    wire [7:0] _2224;
    wire [3:0] _2222;
    wire [3:0] _2221;
    wire _2223;
    wire [7:0] _2225;
    wire [7:0] _2219;
    wire [3:0] _2217;
    wire [3:0] _2216;
    wire _2218;
    wire [7:0] _2220;
    wire [7:0] _2214;
    wire [3:0] _2212;
    wire [3:0] _2211;
    wire _2213;
    wire [7:0] _2215;
    wire [7:0] _2209;
    wire [3:0] _2207;
    wire [3:0] _2206;
    wire _2208;
    wire [7:0] _2210;
    wire [7:0] _2204;
    wire [3:0] _2202;
    wire [3:0] _2201;
    wire _2203;
    wire [7:0] _2205;
    wire [7:0] _2199;
    wire [3:0] _2197;
    wire [3:0] _2196;
    wire _2198;
    wire [7:0] _2200;
    wire [7:0] _2194;
    wire [3:0] _2192;
    wire [3:0] _2191;
    wire _2193;
    wire [7:0] _2195;
    wire [7:0] _2189;
    wire [3:0] _2187;
    wire [3:0] _2186;
    wire _2188;
    wire [7:0] _2190;
    wire [7:0] _2184;
    wire [3:0] _2182;
    wire [3:0] _2181;
    wire _2183;
    wire [7:0] _2185;
    wire [7:0] _2179;
    wire [3:0] _2177;
    wire [3:0] _2176;
    wire _2178;
    wire [7:0] _2180;
    wire [7:0] _2174;
    wire [3:0] _2172;
    wire [3:0] _2171;
    wire _2173;
    wire [7:0] _2175;
    wire [7:0] _19;
    wire [7:0] _1493;
    wire [7:0] _20;
    reg [7:0] _1492;
    wire [7:0] _1833;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2154;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2169;
    wire [7:0] _2168;
    wire [3:0] _2166;
    wire [3:0] _2165;
    wire _2167;
    wire [7:0] _2170;
    wire [127:0] _2246;
    wire [127:0] _2247;
    wire _2248;
    wire _2302;
    wire _2313;
    wire _2249;
    wire _2314;
    wire [1:0] _2329;
    wire [7:0] _2330;
    wire [7:0] _2327;
    wire [7:0] _27;
    wire [7:0] _2322;
    wire [7:0] _2323;
    wire [7:0] _2328;
    wire [7:0] _2331;
    wire [23:0] _2332;
    wire [7:0] _2359;
    wire [7:0] _31;
    reg [7:0] _2338;
    wire [2:0] _2396;
    wire [2:0] _2397;
    wire [2:0] _2384;
    wire [2:0] _2383;
    wire [2:0] _2385;
    wire [2:0] _2386;
    wire [2:0] _2398;
    wire [2:0] _2400;
    wire [2:0] _2402;
    wire [2:0] _34;
    reg [2:0] _2382;
    wire [7:0] _2447;
    wire [2:0] _2440;
    wire [2:0] _2428;
    wire [2:0] _2429;
    wire [2:0] _2441;
    wire [2:0] _2443;
    wire [2:0] _2445;
    wire [2:0] _35;
    reg [2:0] _2425;
    wire [7:0] _2446;
    wire [15:0] _2448;
    wire [7:0] _2476;
    wire [7:0] _2477;
    wire _2473;
    wire _2474;
    wire _2465;
    wire _2462;
    wire _2463;
    wire _2459;
    wire _2456;
    wire _2457;
    wire _2458;
    wire _2460;
    wire _2464;
    wire _2466;
    wire _2455;
    wire _2467;
    wire _2468;
    wire _2475;
    wire [7:0] _2478;
    wire [7:0] _2480;
    wire [7:0] _37;
    reg [7:0] _2471;
    wire [7:0] _2516;
    wire _2512;
    wire _2513;
    wire _2504;
    wire _2501;
    wire _2502;
    wire _2498;
    wire _2495;
    wire _2496;
    wire _2497;
    wire _2499;
    wire _2503;
    wire _2505;
    wire _2454;
    wire _2493;
    wire _2494;
    wire _2506;
    wire _2507;
    wire _2514;
    wire [7:0] _2517;
    wire [7:0] _2519;
    wire [7:0] _38;
    reg [7:0] _2510;
    wire [7:0] _2559;
    wire _2555;
    wire _2556;
    wire _2549;
    wire _2550;
    wire _2557;
    wire [7:0] _2560;
    wire [7:0] _2562;
    wire [7:0] _39;
    reg [7:0] _2553;
    wire [7:0] _2574;
    wire _2570;
    wire _2571;
    wire _2572;
    wire [7:0] _2575;
    wire [7:0] _2577;
    wire [7:0] _40;
    reg [7:0] _2568;
    wire [7:0] _2590;
    wire _2586;
    wire _2587;
    wire _2588;
    wire [7:0] _2591;
    wire _42;
    wire [7:0] _2593;
    wire [7:0] _43;
    reg [7:0] _2584;
    wire [39:0] _2594;
    wire _2645;
    wire _2607;
    wire _2641;
    wire _2646;
    wire _2648;
    wire _45;
    reg _2644;
    wire [1:0] _2652;
    wire [2:0] _2713;
    wire [2:0] _2715;
    wire [2:0] _50;
    reg [2:0] _2712;
    wire _2708;
    wire [2:0] _2698;
    wire [2:0] _2694;
    wire [2:0] _2695;
    wire [2:0] _2699;
    wire [2:0] _2690;
    wire [2:0] _2689;
    wire [2:0] _2691;
    wire [2:0] _2688;
    wire [2:0] _2692;
    wire [2:0] _2700;
    wire _2683;
    wire _2679;
    wire _2680;
    wire _2681;
    wire _2682;
    wire _2684;
    wire _2685;
    wire _2674;
    wire _2675;
    wire _2676;
    wire _2666;
    wire _2667;
    wire [1:0] _53;
    wire _2664;
    wire _2665;
    wire _2668;
    wire _2677;
    wire _54;
    reg _1415;
    wire _2660;
    wire _2659;
    wire _2661;
    wire _2657;
    wire _56;
    wire _58;
    wire _2656;
    wire _2658;
    wire _2662;
    wire _2654;
    wire _2653;
    wire _2655;
    wire _2663;
    wire _2678;
    wire _2686;
    wire [2:0] _2701;
    wire _2703;
    wire _2704;
    wire _2709;
    wire _2717;
    wire _60;
    wire _2719;
    wire _61;
    reg _2707;
    wire [7:0] _63;
    reg [7:0] _1410;
    wire [7:0] _1407;
    wire _2579;
    wire _2580;
    wire _2720;
    wire _2721;
    wire _64;
    reg _1402;
    wire _66;
    wire _1399;
    wire _2578;
    wire _2581;
    wire _2728;
    wire _2730;
    wire _67;
    reg _2726;
    wire _2565;
    wire _2735;
    wire _2737;
    wire _69;
    reg _2733;
    wire _2738;
    wire f_pkt_drop1;
    wire _71;
    wire _2740;
    wire f_pkt_drop0;
    wire _72;
    wire _2747;
    wire _2745;
    wire _2547;
    wire _2540;
    wire _2548;
    wire _2491;
    wire _2487;
    wire _2492;
    wire _2742;
    wire _73;
    wire _2743;
    wire _2744;
    wire _2746;
    wire _2748;
    wire _2753;
    wire _2755;
    wire _74;
    reg _2751;
    wire _2759;
    wire _2760;
    wire _2765;
    wire _78;
    wire _2767;
    wire _2769;
    wire _79;
    reg _2763;
    wire _2798;
    wire _2800;
    wire _2796;
    wire _2802;
    wire _2803;
    wire _2804;
    wire _2771;
    wire _2805;
    wire _2807;
    wire _80;
    reg _2758;
    wire _2822;
    wire [4:0] _82;
    wire [5:0] _2815;
    wire _2816;
    wire _2817;
    wire _84;
    wire _2818;
    wire [4:0] _2810;
    wire [4:0] _2808;
    wire [4:0] _86;
    wire _2809;
    wire [4:0] _2811;
    wire [5:0] _2812;
    wire _2813;
    wire _2814;
    wire _2819;
    wire _2823;
    wire _2824;
    wire _2825;
    wire [31:0] _89;
    wire [31:0] _2828;
    wire _2826;
    wire _2827;
    wire [31:0] _2829;
    wire _3379;
    wire _3380;
    wire [47:0] _3377;
    reg [47:0] _3381;
    wire _3373;
    wire _3374;
    reg [47:0] _3375;
    wire _3367;
    wire _3368;
    reg [47:0] _3369;
    wire _3361;
    wire _3362;
    reg [47:0] _3363;
    wire _3355;
    wire _3356;
    reg [47:0] _3357;
    wire _3349;
    wire _3350;
    reg [47:0] _3351;
    wire _3343;
    wire _3344;
    reg [47:0] _3345;
    wire [2:0] _2836;
    wire [2:0] _2837;
    wire [2:0] _92;
    reg [2:0] _2834;
    wire _3337;
    wire _3338;
    wire [2:0] _3304;
    wire [28:0] _2845;
    wire [28:0] _2844;
    wire [28:0] _2847;
    wire [28:0] _2848;
    wire [2:0] _2841;
    wire _2843;
    wire [28:0] _2849;
    wire [28:0] _93;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3302;
    wire [2:0] _2867;
    wire _2863;
    wire _2864;
    wire _2861;
    wire _2865;
    wire [2:0] _2868;
    wire _2858;
    wire _2859;
    wire _2856;
    wire _2855;
    wire _2857;
    wire _2860;
    wire [2:0] _2870;
    wire _2851;
    wire [2:0] _2871;
    wire [2:0] _94;
    reg [2:0] _2854;
    wire _3293;
    wire [2:0] _3295;
    wire [2:0] _2888;
    wire _2884;
    wire _2885;
    wire _2882;
    wire _2886;
    wire [2:0] _2889;
    wire _2879;
    wire _2880;
    wire _2877;
    wire _2876;
    wire _2878;
    wire _2881;
    wire [2:0] _2891;
    wire _2872;
    wire [2:0] _2892;
    wire [2:0] _95;
    reg [2:0] _2875;
    wire _3290;
    wire [2:0] _3292;
    wire [2:0] _3296;
    wire [2:0] _2909;
    wire _2905;
    wire _2906;
    wire _2903;
    wire _2907;
    wire [2:0] _2910;
    wire _2900;
    wire _2901;
    wire _2898;
    wire _2897;
    wire _2899;
    wire _2902;
    wire [2:0] _2912;
    wire _2893;
    wire [2:0] _2913;
    wire [2:0] _96;
    reg [2:0] _2896;
    wire _3286;
    wire [2:0] _3288;
    wire [2:0] _2930;
    wire _2926;
    wire _2927;
    wire _2924;
    wire _2928;
    wire [2:0] _2931;
    wire _2921;
    wire _2922;
    wire _2919;
    wire _2918;
    wire _2920;
    wire _2923;
    wire [2:0] _2933;
    wire _2914;
    wire [2:0] _2934;
    wire [2:0] _97;
    reg [2:0] _2917;
    wire _3283;
    wire [2:0] _3285;
    wire [2:0] _3289;
    wire [2:0] _3297;
    wire [2:0] _2951;
    wire _2947;
    wire _2948;
    wire _2945;
    wire _2949;
    wire [2:0] _2952;
    wire _2942;
    wire _2943;
    wire _2940;
    wire _2939;
    wire _2941;
    wire _2944;
    wire [2:0] _2954;
    wire _2935;
    wire [2:0] _2955;
    wire [2:0] _98;
    reg [2:0] _2938;
    wire _3278;
    wire [2:0] _3280;
    wire [2:0] _2972;
    wire _2968;
    wire _2969;
    wire _2966;
    wire _2970;
    wire [2:0] _2973;
    wire _2963;
    wire _2964;
    wire _2961;
    wire _2960;
    wire _2962;
    wire _2965;
    wire [2:0] _2975;
    wire _2956;
    wire [2:0] _2976;
    wire [2:0] _99;
    reg [2:0] _2959;
    wire _3275;
    wire [2:0] _3277;
    wire [2:0] _3281;
    wire [2:0] _2993;
    wire _2989;
    wire _2990;
    wire _2987;
    wire _2991;
    wire [2:0] _2994;
    wire _2984;
    wire _2985;
    wire _2982;
    wire _2981;
    wire _2983;
    wire _2986;
    wire [2:0] _2996;
    wire _2977;
    wire [2:0] _2997;
    wire [2:0] _100;
    reg [2:0] _2980;
    wire _3271;
    wire [2:0] _3273;
    wire [2:0] _3014;
    wire _3010;
    wire _3011;
    wire _3008;
    wire _3012;
    wire [2:0] _3015;
    wire _3005;
    wire _3006;
    wire _3003;
    wire _3002;
    wire _3004;
    wire _3007;
    wire [2:0] _3017;
    wire _2998;
    wire [2:0] _3018;
    wire [2:0] _101;
    reg [2:0] _3001;
    wire _3268;
    wire [2:0] _3270;
    wire [2:0] _3274;
    wire [2:0] _3282;
    wire [2:0] _3298;
    wire _3263;
    wire _3262;
    wire _3264;
    wire _3260;
    wire _3259;
    wire _3261;
    wire _3265;
    wire _3256;
    wire _3255;
    wire _3257;
    wire _3253;
    wire _3252;
    wire _3254;
    wire _3258;
    wire _3266;
    wire [2:0] _3299;
    wire [2:0] _3036;
    wire _3032;
    wire _3033;
    wire _3030;
    wire _3034;
    wire [2:0] _3037;
    wire _3027;
    wire _3028;
    wire _3026;
    wire _3029;
    wire [2:0] _3039;
    wire _3020;
    wire [2:0] _3025;
    wire _3019;
    wire [2:0] _3040;
    wire [2:0] _102;
    reg [2:0] _3023;
    wire _3241;
    wire _3240;
    wire _3242;
    wire [2:0] _3244;
    wire [2:0] _3058;
    wire _3054;
    wire _3055;
    wire _3052;
    wire _3056;
    wire [2:0] _3059;
    wire _3049;
    wire _3050;
    wire _3048;
    wire _3051;
    wire [2:0] _3061;
    wire _3042;
    wire [2:0] _3047;
    wire _3041;
    wire [2:0] _3062;
    wire [2:0] _103;
    reg [2:0] _3045;
    wire _3236;
    wire _3235;
    wire _3237;
    wire [2:0] _3239;
    wire _3245;
    wire [2:0] _3246;
    wire [2:0] _3080;
    wire _3076;
    wire _3077;
    wire _3074;
    wire _3078;
    wire [2:0] _3081;
    wire _3071;
    wire _3072;
    wire _3070;
    wire _3073;
    wire [2:0] _3083;
    wire _3064;
    wire [2:0] _3069;
    wire _3063;
    wire [2:0] _3084;
    wire [2:0] _104;
    reg [2:0] _3067;
    wire _3229;
    wire _3228;
    wire _3230;
    wire [2:0] _3232;
    wire [2:0] _3102;
    wire _3098;
    wire _3099;
    wire _3096;
    wire _3100;
    wire [2:0] _3103;
    wire _3093;
    wire _3094;
    wire _3092;
    wire _3095;
    wire [2:0] _3105;
    wire _3086;
    wire [2:0] _3091;
    wire _3085;
    wire [2:0] _3106;
    wire [2:0] _105;
    reg [2:0] _3089;
    wire _3224;
    wire _3223;
    wire _3225;
    wire [2:0] _3227;
    wire _3233;
    wire [2:0] _3234;
    wire _3247;
    wire [2:0] _3248;
    wire [2:0] _3124;
    wire _3120;
    wire _3121;
    wire _3118;
    wire _3122;
    wire [2:0] _3125;
    wire _3115;
    wire _3116;
    wire _3114;
    wire _3117;
    wire [2:0] _3127;
    wire _3108;
    wire [2:0] _3113;
    wire _3107;
    wire [2:0] _3128;
    wire [2:0] _106;
    reg [2:0] _3111;
    wire _3215;
    wire _3214;
    wire _3216;
    wire [2:0] _3218;
    wire [2:0] _3146;
    wire _3142;
    wire _3143;
    wire _3140;
    wire _3144;
    wire [2:0] _3147;
    wire _3137;
    wire _3138;
    wire _3136;
    wire _3139;
    wire [2:0] _3149;
    wire _3130;
    wire [2:0] _3135;
    wire _3129;
    wire [2:0] _3150;
    wire [2:0] _107;
    reg [2:0] _3133;
    wire _3210;
    wire _3209;
    wire _3211;
    wire [2:0] _3213;
    wire _3219;
    wire [2:0] _3220;
    wire [2:0] _3168;
    wire _3164;
    wire _3165;
    wire _3162;
    wire _3166;
    wire [2:0] _3169;
    wire _3159;
    wire _3160;
    wire _3158;
    wire _3161;
    wire [2:0] _3171;
    wire _3152;
    wire [2:0] _3157;
    wire _3151;
    wire [2:0] _3172;
    wire [2:0] _108;
    reg [2:0] _3155;
    wire _3203;
    wire _3202;
    wire _3204;
    wire [2:0] _3206;
    wire [2:0] _3190;
    wire _3186;
    wire _3187;
    wire _3184;
    wire _3188;
    wire [2:0] _3191;
    wire _3181;
    wire _3182;
    wire _3180;
    wire _3183;
    wire [2:0] _3193;
    wire _3174;
    wire [2:0] _3179;
    wire _3173;
    wire [2:0] _3194;
    wire [2:0] _109;
    reg [2:0] _3177;
    wire _3198;
    wire _3197;
    wire _3199;
    wire [2:0] _3201;
    wire _3207;
    wire [2:0] _3208;
    wire _3221;
    wire [2:0] _3222;
    wire _3249;
    wire [2:0] _3250;
    wire [2:0] _3251;
    wire [2:0] _3300;
    wire [2:0] _3195;
    wire _3301;
    wire [28:0] _3303;
    wire [31:0] _3305;
    wire [47:0] _3309;
    reg [47:0] _3312;
    wire [47:0] _110;
    reg [47:0] _3339;
    wire [2:0] _3332;
    wire [3:0] _3322;
    wire [3:0] _3320;
    wire [3:0] _3323;
    wire _2564;
    wire _2830;
    reg _3315;
    wire _111;
    wire _2831;
    wire _3318;
    wire [3:0] _3324;
    reg [3:0] _3327;
    wire [3:0] _112;
    wire _2821;
    wire _3316;
    wire _114;
    wire _3317;
    wire [2:0] _3333;
    wire [2:0] _115;
    reg [2:0] _3330;
    reg [47:0] _3382;
    wire [4:0] _3589;
    wire _3590;
    wire _3591;
    reg [7:0] _3592;
    wire [4:0] _3583;
    wire _3584;
    wire _3585;
    reg [7:0] _3586;
    wire [4:0] _3577;
    wire _3578;
    wire _3579;
    reg [7:0] _3580;
    wire [4:0] _3571;
    wire _3572;
    wire _3573;
    reg [7:0] _3574;
    wire [4:0] _3565;
    wire _3566;
    wire _3567;
    reg [7:0] _3568;
    wire [4:0] _3559;
    wire _3560;
    wire _3561;
    reg [7:0] _3562;
    wire [4:0] _3553;
    wire _3554;
    wire _3555;
    reg [7:0] _3556;
    wire [4:0] _3547;
    wire _3548;
    wire _3549;
    reg [7:0] _3550;
    wire [4:0] _3541;
    wire _3542;
    wire _3543;
    reg [7:0] _3544;
    wire [4:0] _3535;
    wire _3536;
    wire _3537;
    reg [7:0] _3538;
    wire [4:0] _3529;
    wire _3530;
    wire _3531;
    reg [7:0] _3532;
    wire [4:0] _3523;
    wire _3524;
    wire _3525;
    reg [7:0] _3526;
    wire [4:0] _3517;
    wire _3518;
    wire _3519;
    reg [7:0] _3520;
    wire [4:0] _3511;
    wire _3512;
    wire _3513;
    reg [7:0] _3514;
    wire [4:0] _3505;
    wire _3506;
    wire _3507;
    reg [7:0] _3508;
    wire [4:0] _3499;
    wire _3500;
    wire _3501;
    reg [7:0] _3502;
    wire [4:0] _3493;
    wire _3494;
    wire _3495;
    reg [7:0] _3496;
    wire [4:0] _3487;
    wire _3488;
    wire _3489;
    reg [7:0] _3490;
    wire [4:0] _3481;
    wire _3482;
    wire _3483;
    reg [7:0] _3484;
    wire [4:0] _3475;
    wire _3476;
    wire _3477;
    reg [7:0] _3478;
    wire [4:0] _3469;
    wire _3470;
    wire _3471;
    reg [7:0] _3472;
    wire [4:0] _3463;
    wire _3464;
    wire _3465;
    reg [7:0] _3466;
    wire [4:0] _3457;
    wire _3458;
    wire _3459;
    reg [7:0] _3460;
    wire [4:0] _3451;
    wire _3452;
    wire _3453;
    reg [7:0] _3454;
    wire [4:0] _3445;
    wire _3446;
    wire _3447;
    reg [7:0] _3448;
    wire [4:0] _3439;
    wire _3440;
    wire _3441;
    reg [7:0] _3442;
    wire [4:0] _3433;
    wire _3434;
    wire _3435;
    reg [7:0] _3436;
    wire [4:0] _3427;
    wire _3428;
    wire _3429;
    reg [7:0] _3430;
    wire [4:0] _3421;
    wire _3422;
    wire _3423;
    reg [7:0] _3424;
    wire [4:0] _3415;
    wire _3416;
    wire _3417;
    reg [7:0] _3418;
    wire _3410;
    wire _3411;
    reg [7:0] _3412;
    wire [4:0] _3391;
    wire [4:0] _3392;
    wire [4:0] _118;
    reg [4:0] _3389;
    wire _3404;
    wire _3405;
    reg [7:0] _3406;
    wire [4:0] _3399;
    wire [4:0] _3400;
    wire [4:0] _119;
    reg [4:0] _3397;
    reg [7:0] _3593;
    wire [31:0] _3594;
    wire [31:0] _3595;
    wire [31:0] _123;
    reg [31:0] ts_reg;
    wire [1:0] _3597;
    wire [1:0] _3306;
    wire [1:0] _3308;
    reg [1:0] _3598;
    reg _3601;
    reg [1:0] _3604;
    reg _3607;
    wire _3608;
    wire _3609;
    wire _3610;
    wire [7:0] _3751;
    wire [7:0] _3752;
    wire [7:0] _3632;
    wire [7:0] _3630;
    wire [7:0] _3629;
    wire [7:0] _3628;
    wire [7:0] _3627;
    reg [7:0] _3631;
    wire [7:0] _3633;
    wire [7:0] _3634;
    wire [7:0] _3625;
    wire [7:0] _3626;
    wire [7:0] _3635;
    wire [7:0] _3669;
    wire [7:0] _3670;
    wire [7:0] _3672;
    wire [7:0] _3674;
    wire [7:0] _133;
    reg [7:0] f_poe;
    wire [7:0] _3753;
    wire [7:0] _136;
    wire [7:0] _5578;
    wire _3748;
    wire _3747;
    wire _3745;
    wire _3746;
    wire _3744;
    wire _3743;
    wire _3742;
    wire [2:0] _3741;
    reg _3749;
    wire _3739;
    wire _3738;
    wire _3736;
    wire _3737;
    wire _3735;
    wire _3734;
    wire _3733;
    wire [2:0] _3732;
    reg _3740;
    wire _3730;
    wire _3729;
    wire _3727;
    wire _3728;
    wire _3726;
    wire _3725;
    wire _3724;
    wire [2:0] _3723;
    reg _3731;
    wire _3721;
    wire _3720;
    wire _3718;
    wire _3719;
    wire _3717;
    wire _3716;
    wire _3715;
    wire [2:0] _3714;
    reg _3722;
    wire _3712;
    wire _3711;
    wire _3709;
    wire _3710;
    wire _3708;
    wire _3707;
    wire _3706;
    wire [2:0] _3705;
    reg _3713;
    wire _3703;
    wire _3702;
    wire _3700;
    wire _3701;
    wire _3699;
    wire _3698;
    wire _3697;
    wire [2:0] _3696;
    reg _3704;
    wire _3694;
    wire _3693;
    wire _3691;
    wire _3692;
    wire _3690;
    wire _3689;
    wire _3688;
    wire [2:0] _3687;
    reg _3695;
    wire _3685;
    wire _3684;
    wire _3682;
    wire _3683;
    wire _3681;
    wire _3680;
    wire [2:0] _5570;
    wire _5567;
    wire [1:0] _5568;
    wire [3:0] _5569;
    wire [6:0] _5571;
    wire [7:0] _5572;
    wire [7:0] _5573;
    wire _3666;
    wire _3665;
    wire _3664;
    wire _3662;
    wire _3663;
    wire _3660;
    wire _3661;
    wire _3657;
    wire _3658;
    wire _3659;
    wire _3654;
    wire _3655;
    wire _3656;
    wire _3651;
    wire _3650;
    wire _3652;
    wire _3649;
    wire _3653;
    wire [7:0] _3667;
    wire _3636;
    wire _3642;
    wire [7:0] _3668;
    wire [7:0] _5565;
    wire [7:0] _5561;
    wire [7:0] _5559;
    wire [7:0] _5558;
    wire [7:0] _5557;
    wire [7:0] _5556;
    reg [7:0] _5560;
    wire [7:0] _5562;
    wire [7:0] _5563;
    wire [7:0] _3623;
    wire [7:0] _3621;
    wire [7:0] _3620;
    wire [7:0] _3619;
    wire [7:0] _3618;
    reg [7:0] _3622;
    wire [7:0] _3624;
    wire [7:0] _5554;
    wire [7:0] _5555;
    wire [7:0] _5564;
    wire [7:0] _5566;
    wire [7:0] _5574;
    wire _3612;
    wire _3613;
    wire _3614;
    wire [7:0] _5575;
    wire [6:0] _2671;
    wire _2672;
    wire [6:0] _2669;
    wire _2670;
    wire _2673;
    wire [31:0] _138;
    wire [31:0] _5547;
    wire [31:0] _3865;
    wire [30:0] _3863;
    wire [31:0] _3864;
    wire [31:0] _3866;
    wire [30:0] _3860;
    wire [31:0] _3861;
    wire [30:0] _3853;
    wire [31:0] _3854;
    wire [31:0] _3856;
    wire [30:0] _3850;
    wire [31:0] _3851;
    wire [30:0] _3843;
    wire [31:0] _3844;
    wire [31:0] _3846;
    wire [30:0] _3840;
    wire [31:0] _3841;
    wire [30:0] _3833;
    wire [31:0] _3834;
    wire [31:0] _3836;
    wire [30:0] _3830;
    wire [31:0] _3831;
    wire [30:0] _3823;
    wire [31:0] _3824;
    wire [31:0] _3826;
    wire [30:0] _3820;
    wire [31:0] _3821;
    wire [30:0] _3813;
    wire [31:0] _3814;
    wire [31:0] _3816;
    wire [30:0] _3810;
    wire [31:0] _3811;
    wire [30:0] _3803;
    wire [31:0] _3804;
    wire [31:0] _3806;
    wire [30:0] _3800;
    wire [31:0] _3801;
    wire [30:0] _3793;
    wire [31:0] _3794;
    wire [31:0] _3796;
    wire [30:0] _3790;
    wire [31:0] _3791;
    wire [7:0] _3784;
    wire [7:0] _3783;
    wire [7:0] _3782;
    wire [7:0] _3781;
    wire [7:0] _3780;
    wire [7:0] _3779;
    wire [7:0] _3778;
    wire [7:0] _3777;
    wire [7:0] _3776;
    wire [7:0] _3775;
    wire [7:0] _3774;
    wire [7:0] _3773;
    wire [7:0] _3772;
    wire [7:0] _3771;
    wire [7:0] _3770;
    wire [7:0] _3769;
    wire [12:0] _3766;
    wire [12:0] _3767;
    wire [3:0] _3768;
    reg [7:0] _3785;
    wire [23:0] _3765;
    wire [31:0] _3786;
    wire _3763;
    wire _3764;
    wire [31:0] _3868;
    wire [31:0] _3761;
    wire [31:0] _3869;
    wire [31:0] _139;
    reg [31:0] _3759;
    wire [31:0] _3787;
    wire _3788;
    wire [31:0] _3797;
    wire _3798;
    wire [31:0] _3807;
    wire _3808;
    wire [31:0] _3817;
    wire _3818;
    wire [31:0] _3827;
    wire _3828;
    wire [31:0] _3837;
    wire _3838;
    wire [31:0] _3847;
    wire _3848;
    wire [31:0] _3857;
    wire _3858;
    wire [31:0] _3867;
    wire [31:0] _5548;
    wire f_sw_match;
    wire _5550;
    wire _5552;
    wire _5541;
    wire _5542;
    wire _5544;
    wire _5546;
    wire [12:0] _3873;
    wire [12:0] _3871;
    wire [12:0] _3874;
    wire [12:0] _140;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5537;
    wire _142;
    wire _5531;
    wire _5532;
    wire _5533;
    wire _5534;
    wire _5539;
    wire _3755;
    wire [1:0] _5523;
    wire [1:0] _5519;
    wire [1:0] _2797;
    wire _5510;
    wire [1:0] _5512;
    wire _5509;
    wire [1:0] _5514;
    wire _5508;
    wire [1:0] _5516;
    wire [1:0] _5517;
    wire [7:0] _1393;
    wire _1395;
    wire _1386;
    wire [15:0] _1381;
    wire _1382;
    wire _1383;
    wire _1380;
    wire _1384;
    wire _1387;
    wire [3:0] _1377;
    wire _1379;
    wire _1388;
    wire _1375;
    wire _1371;
    wire _1372;
    wire _1369;
    wire _1373;
    wire _1376;
    wire _1367;
    wire [15:0] _1362;
    wire _1363;
    wire _1360;
    wire _1364;
    wire _1358;
    wire _1365;
    wire _1368;
    wire [1:0] _1357;
    reg _1389;
    wire _1356;
    wire _1390;
    wire _1353;
    wire [3:0] _1351;
    reg _1352;
    wire _1354;
    wire [15:0] _1346;
    wire _1348;
    wire [16:0] _1341;
    wire [15:0] _1337;
    wire [16:0] _1338;
    wire [16:0] _1339;
    reg [16:0] _1342;
    wire _1343;
    wire _1344;
    wire [15:0] _1333;
    wire _1335;
    wire [13:0] _1325;
    wire [16:0] _1326;
    wire [15:0] _1323;
    wire [16:0] _1324;
    wire [16:0] _1327;
    reg [16:0] _1330;
    wire [16:0] _1322;
    wire _1331;
    wire _1332;
    wire _1336;
    wire _1345;
    wire [1:0] _1264;
    reg [15:0] _1319;
    wire _1321;
    wire _1349;
    wire [7:0] _1313;
    wire _1315;
    wire _1316;
    wire _1312;
    wire _1317;
    wire [7:0] _1306;
    wire [7:0] _1304;
    wire [7:0] _1305;
    wire [7:0] _1307;
    wire _1309;
    wire _1310;
    wire _1318;
    wire _1350;
    wire _1355;
    wire _1391;
    wire _1392;
    wire _1396;
    wire f_fire3;
    wire [7:0] _899;
    wire _901;
    wire _887;
    wire _883;
    wire _884;
    wire _881;
    wire _885;
    wire _888;
    wire [3:0] _878;
    wire _880;
    wire _889;
    wire _873;
    wire _869;
    wire _870;
    wire _867;
    wire _871;
    wire _874;
    wire _865;
    wire [15:0] _860;
    wire _861;
    wire _855;
    wire _862;
    wire _853;
    wire _863;
    wire _866;
    wire [1:0] _852;
    reg _890;
    wire _851;
    wire _891;
    wire _843;
    wire [3:0] _778;
    reg _842;
    wire _844;
    wire [15:0] _773;
    wire _775;
    wire [15:0] _764;
    wire [16:0] _765;
    wire [16:0] _766;
    reg [16:0] _769;
    wire _770;
    wire _771;
    wire [15:0] _760;
    wire _762;
    wire [16:0] _753;
    wire [15:0] _513;
    wire [16:0] _514;
    wire [16:0] _754;
    reg [16:0] _757;
    wire [16:0] _489;
    wire _758;
    wire _759;
    wire _763;
    wire _772;
    wire [1:0] _475;
    reg [15:0] _485;
    wire _487;
    wire _776;
    wire [7:0] _469;
    wire _471;
    wire _472;
    wire _460;
    wire _473;
    wire [7:0] _453;
    wire [7:0] _451;
    wire [7:0] _452;
    wire [7:0] _454;
    wire _456;
    wire [127:0] _431;
    wire [2:0] _5493;
    wire [5:0] _1405;
    wire [5:0] _144;
    wire [5:0] _3891;
    wire [5:0] _146;
    wire [5:0] _3878;
    wire [5:0] _147;
    reg [5:0] _3877;
    wire _3881;
    wire [5:0] _3882;
    wire [5:0] _3883;
    wire [5:0] _3892;
    wire _3879;
    wire [5:0] _3893;
    wire [5:0] _3894;
    wire [5:0] _148;
    reg [5:0] _1406;
    wire [5:0] _3887;
    wire [5:0] _3886;
    wire [5:0] _3885;
    wire [5:0] _3884;
    reg [5:0] _3888;
    wire _3889;
    wire _3890;
    wire [2:0] _5489;
    wire _5484;
    wire [2:0] _5486;
    wire [7:0] _2788;
    wire _2790;
    wire _2791;
    wire _2786;
    wire _2787;
    wire f_unexp_now;
    wire _3898;
    wire _3899;
    wire _3901;
    wire _3902;
    wire _3897;
    wire _3895;
    wire _3903;
    wire _149;
    reg _2783;
    wire _2784;
    wire [15:0] _5478;
    wire [15:0] _5474;
    wire [15:0] _5475;
    wire _5471;
    wire _5472;
    wire _5473;
    wire [15:0] _5476;
    wire [2:0] _5369;
    wire [2:0] _5367;
    wire [2:0] _5366;
    wire [2:0] _5365;
    wire [2:0] _5364;
    wire [7:0] _1207;
    wire _1209;
    wire _1200;
    wire _1196;
    wire _1197;
    wire _1194;
    wire _1198;
    wire _1201;
    wire [3:0] _1191;
    wire _1193;
    wire _1202;
    wire _1189;
    wire _1185;
    wire _1186;
    wire _1183;
    wire _1187;
    wire _1190;
    wire _1181;
    wire [15:0] _1176;
    wire _1177;
    wire _1171;
    wire _1178;
    wire _1169;
    wire _1179;
    wire _1182;
    wire [1:0] _1168;
    reg _1203;
    wire _1167;
    wire _1204;
    wire _1164;
    wire [3:0] _1162;
    reg _1163;
    wire _1165;
    wire [15:0] _1157;
    wire _1159;
    wire [15:0] _1148;
    wire [16:0] _1149;
    wire [16:0] _1150;
    reg [16:0] _1153;
    wire _1154;
    wire _1155;
    wire [15:0] _1144;
    wire _1146;
    wire [16:0] _1137;
    wire [15:0] _1095;
    wire [16:0] _1096;
    wire [16:0] _1138;
    reg [16:0] _1141;
    wire [16:0] _1093;
    wire _1142;
    wire _1143;
    wire _1147;
    wire _1156;
    wire [1:0] _1089;
    reg [15:0] _1090;
    wire _1092;
    wire _1160;
    wire [7:0] _1083;
    wire _1085;
    wire _1086;
    wire _1082;
    wire _1087;
    wire [7:0] _1076;
    wire [7:0] _1074;
    wire [7:0] _1075;
    wire [7:0] _1077;
    wire _1079;
    wire _1080;
    wire _1088;
    wire _1161;
    wire _1166;
    wire _1205;
    wire _1206;
    wire _1210;
    wire f_fire2;
    wire [1:0] _1214;
    wire [1:0] f_policy;
    wire _933;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _923;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _917;
    wire [7:0] _911;
    wire [7:0] f_chgmask0;
    wire [7:0] _905;
    wire [7:0] f_watch;
    wire [7:0] _906;
    wire [7:0] _912;
    wire [7:0] _918;
    wire [7:0] f_relevant;
    wire [7:0] _925;
    wire _927;
    wire _928;
    wire f_amb_now;
    wire _930;
    wire _934;
    wire [7:0] _897;
    wire [7:0] _3908;
    wire [7:0] _3909;
    wire _3905;
    wire [7:0] _3907;
    wire _3904;
    wire [7:0] _3910;
    wire [7:0] _3912;
    wire [7:0] _150;
    reg [7:0] _896;
    wire [7:0] f_multi_eff;
    wire [7:0] _1069;
    wire _1071;
    wire _1062;
    wire _1058;
    wire _1059;
    wire _1056;
    wire _1060;
    wire _1063;
    wire [15:0] _876;
    wire _3917;
    wire _3916;
    wire _3918;
    wire _3915;
    wire _3919;
    wire _3914;
    wire _3920;
    wire [14:0] _3913;
    wire [15:0] _3921;
    wire [15:0] _151;
    reg [15:0] _877;
    wire [3:0] _1053;
    wire _1055;
    wire _1064;
    wire _1051;
    wire _1047;
    wire _1048;
    wire _1045;
    wire _1049;
    wire _1052;
    wire _1043;
    wire [15:0] _1038;
    wire _1039;
    wire _1033;
    wire _1040;
    wire _1031;
    wire _1041;
    wire _1044;
    wire [1:0] _1030;
    reg _1065;
    wire [1:0] _153;
    wire [1:0] _3922;
    wire [1:0] _154;
    reg [1:0] _848;
    wire _850;
    wire _1029;
    wire _1066;
    wire _1026;
    wire _3926;
    wire _3924;
    wire _3927;
    wire _3929;
    wire _3931;
    wire _155;
    reg _841;
    wire [15:0] _3938;
    wire [15:0] _3939;
    wire _3941;
    wire _3932;
    wire _3942;
    wire _3944;
    wire _3945;
    wire _3946;
    wire _3947;
    wire _3949;
    wire _3951;
    wire _156;
    reg _838;
    wire [15:0] _158;
    wire [15:0] _160;
    wire [15:0] _3989;
    wire [15:0] _3990;
    wire [15:0] _3991;
    wire _3993;
    wire _3964;
    wire _3965;
    wire _3967;
    wire _3968;
    wire _3969;
    wire _3970;
    wire _3972;
    wire _161;
    reg g_crc_bad;
    wire _3966;
    wire _3983;
    wire [5:0] _3981;
    wire _3982;
    wire _3984;
    wire _3985;
    wire _3986;
    wire _3987;
    wire _3988;
    wire _3976;
    wire _3974;
    wire _3973;
    wire _3975;
    wire _3977;
    wire _162;
    reg g_resid_chk;
    wire _3994;
    wire _3996;
    wire _3998;
    wire _163;
    reg _835;
    wire _4002;
    wire _4000;
    wire _4003;
    wire _4005;
    wire _4007;
    wire _164;
    reg _827;
    wire [15:0] _4014;
    wire [15:0] _4015;
    wire _4017;
    wire _4008;
    wire _4018;
    wire _4020;
    wire _4021;
    wire _4022;
    wire _4023;
    wire _4025;
    wire _4027;
    wire _165;
    reg _824;
    wire [15:0] _167;
    wire [15:0] _169;
    wire [15:0] _4065;
    wire [15:0] _4066;
    wire [15:0] _4067;
    wire _4069;
    wire _4040;
    wire _4041;
    wire _4043;
    wire _4044;
    wire _4045;
    wire _4046;
    wire _4048;
    wire _170;
    reg g_crc_bad_0;
    wire _4042;
    wire _4059;
    wire _4058;
    wire _4060;
    wire _4061;
    wire _4062;
    wire _4063;
    wire _4064;
    wire _4052;
    wire _4050;
    wire _4049;
    wire _4051;
    wire _4053;
    wire _171;
    reg g_resid_chk_0;
    wire _4070;
    wire _4072;
    wire _4074;
    wire _172;
    reg _821;
    wire [7:0] _174;
    wire [6:0] _812;
    wire [6:0] _811;
    wire _813;
    wire _809;
    wire _807;
    wire _805;
    wire _803;
    wire _801;
    wire _799;
    wire _797;
    wire _796;
    wire _798;
    wire _800;
    wire _802;
    wire _804;
    wire _806;
    wire _808;
    wire f_flag6;
    wire [5:0] _794;
    wire [5:0] _4087;
    wire [5:0] _4085;
    wire [5:0] _4088;
    wire _3384;
    wire _3393;
    wire _176;
    wire _3394;
    wire _3385;
    wire _4081;
    wire _4077;
    wire _4075;
    wire _4076;
    wire _4078;
    wire _4082;
    wire f_rx_push;
    wire _3386;
    wire _4083;
    wire [5:0] _4089;
    reg [5:0] _4092;
    wire [5:0] _178;
    wire _795;
    wire _791;
    wire [6:0] _5347;
    wire [7:0] _5348;
    wire _5345;
    wire _5344;
    wire _5343;
    wire _5342;
    wire _5341;
    wire _5340;
    wire _5339;
    wire _5338;
    wire [7:0] _5346;
    wire [5:0] _5330;
    wire [5:0] _5328;
    wire [5:0] _5331;
    wire _2453;
    wire _4107;
    wire _4104;
    wire _180;
    wire _4105;
    wire _2449;
    wire _2450;
    wire _2093;
    wire [2:0] _2087;
    wire _2082;
    wire g_tx_bit;
    wire _2083;
    wire _2084;
    wire _2085;
    wire [2:0] _2088;
    wire _2090;
    wire _2091;
    wire _2056;
    wire _2092;
    wire _2094;
    reg _2097;
    wire _2052;
    wire [5:0] _2043;
    wire _2044;
    wire _2045;
    wire [9:0] _2039;
    wire _2041;
    wire _2042;
    wire _2046;
    wire _5317;
    wire _5318;
    wire _5319;
    wire [1:0] _5322;
    wire _5310;
    wire _5311;
    wire _5312;
    wire _5313;
    wire [1:0] _5315;
    wire [2:0] _5296;
    wire [2:0] _5293;
    wire _5289;
    wire _5287;
    wire _5288;
    wire _5290;
    wire [2:0] _5294;
    wire _5285;
    wire [2:0] _5297;
    wire _5298;
    wire [2:0] _5279;
    wire _5275;
    wire _5273;
    wire _5274;
    wire _5276;
    wire [2:0] _5280;
    wire _5271;
    wire [2:0] _5282;
    wire _5283;
    wire _5299;
    wire _5300;
    wire _5301;
    wire _5267;
    wire _5265;
    wire _5268;
    wire [15:0] _5260;
    wire _5261;
    wire _5258;
    wire _5262;
    wire _5256;
    wire _5257;
    wire _5263;
    wire _5269;
    wire _5302;
    wire [1:0] _5304;
    wire [1:0] _5306;
    wire [1:0] _5252;
    wire _5246;
    wire [1:0] _5248;
    wire [1:0] _5250;
    wire [1:0] _5253;
    wire _4328;
    wire _4329;
    wire _181;
    reg _4095;
    wire _4341;
    wire _4339;
    wire _4340;
    reg _4342;
    wire _4343;
    wire _4344;
    wire _4336;
    wire _4333;
    wire _4330;
    wire _4331;
    wire _4334;
    wire _4335;
    wire _4337;
    wire _4345;
    wire _4347;
    wire _4349;
    wire _4351;
    wire _4353;
    wire _182;
    reg f_lane0_out;
    wire _2377;
    wire _2378;
    wire _1991;
    wire _1988;
    wire [13:0] _1979;
    wire [15:0] _1980;
    wire [14:0] _1976;
    wire [15:0] _1977;
    wire [15:0] _1981;
    wire [14:0] _1973;
    wire [15:0] _1974;
    wire _1971;
    wire [15:0] _1982;
    reg [15:0] _1985;
    wire _1986;
    wire _1970;
    wire _1987;
    wire _1962;
    wire [17:0] _1939;
    wire [18:0] _1935;
    wire [18:0] _1933;
    reg [18:0] _1936;
    wire _1937;
    wire _1938;
    wire [18:0] _1940;
    wire [17:0] _1931;
    wire _1929;
    wire _1930;
    wire [18:0] _1932;
    wire _1941;
    wire [17:0] _1926;
    wire _1921;
    wire _1920;
    wire _1922;
    wire [16:0] _1916;
    wire _1909;
    wire [1:0] _1910;
    wire [3:0] _1911;
    wire [7:0] _1912;
    wire [15:0] _1913;
    wire [16:0] _1914;
    wire [16:0] _1907;
    wire [16:0] _1915;
    wire _1900;
    wire _5238;
    wire _5235;
    wire _5236;
    wire _5237;
    wire _1965;
    wire _1966;
    wire [15:0] _1906;
    wire [15:0] _5221;
    wire [15:0] _5222;
    wire [15:0] _5223;
    wire [15:0] _5225;
    wire [15:0] _5227;
    wire _4385;
    wire [16:0] _4377;
    reg [16:0] _4380;
    wire [16:0] _4372;
    wire [16:0] _4371;
    wire [16:0] _4373;
    reg [16:0] _4376;
    wire [7:0] _184;
    wire [8:0] _4389;
    wire [7:0] _4391;
    wire [7:0] _4392;
    wire [7:0] _4393;
    wire [7:0] _4395;
    wire [7:0] _185;
    reg [7:0] _4362;
    wire [8:0] _4388;
    wire [8:0] _4390;
    wire _4396;
    wire _4397;
    wire _4398;
    wire _4400;
    wire _186;
    reg g_extra;
    wire [16:0] _4381;
    wire [16:0] _4367;
    wire _4382;
    wire _4365;
    wire _4364;
    wire _4366;
    wire _4383;
    wire _4386;
    wire _4363;
    wire _4387;
    wire [15:0] _5229;
    wire _4358;
    wire _5218;
    wire _5211;
    wire _2618;
    wire _2611;
    wire [2:0] _188;
    wire [2:0] _5200;
    wire [2:0] _5201;
    wire [2:0] _5196;
    wire _5192;
    wire _5190;
    wire _5191;
    wire _5193;
    wire [2:0] _5197;
    wire _5188;
    wire [2:0] _5202;
    wire [2:0] _5203;
    wire [2:0] _5182;
    wire [2:0] _5183;
    wire [2:0] _5178;
    wire _5174;
    wire _5172;
    wire _5173;
    wire _5175;
    wire [2:0] _5179;
    wire _5170;
    wire [2:0] _5184;
    wire [7:0] _4416;
    wire [7:0] _4417;
    wire [7:0] _189;
    reg [7:0] g_lim;
    wire [15:0] _2035;
    wire [15:0] _191;
    wire [14:0] _4012;
    wire [15:0] _4013;
    wire [15:0] _4418;
    wire [15:0] _4419;
    wire [15:0] _4420;
    wire [15:0] _4422;
    wire [15:0] _192;
    reg [15:0] g_sr;
    wire [3:0] _4408;
    wire [3:0] _194;
    wire _4409;
    wire [3:0] _4410;
    wire [7:0] _4412;
    wire [5:0] _196;
    wire [7:0] _4406;
    wire [7:0] _4413;
    wire [15:0] _4414;
    wire _4415;
    wire _4443;
    wire [5:0] _4429;
    wire _4430;
    wire [9:0] _4425;
    wire _4427;
    wire _4423;
    wire _198;
    wire _4424;
    wire _4428;
    wire _4431;
    wire _4433;
    wire _4434;
    wire _4435;
    wire _4436;
    wire _4437;
    wire _4439;
    wire _4441;
    wire _199;
    reg g_len_cap;
    wire _4444;
    wire _4446;
    wire _200;
    reg g_len_known;
    wire [15:0] _2036;
    wire [15:0] _5162;
    wire [15:0] _5163;
    wire [15:0] _5164;
    wire _5137;
    wire _4324;
    wire _4323;
    wire _4322;
    wire _4321;
    wire _4320;
    wire _4319;
    wire _4318;
    wire _4314;
    wire _4313;
    wire _4312;
    wire _4311;
    wire _4310;
    wire _4309;
    wire _4308;
    wire [7:0] _4450;
    wire [7:0] _201;
    reg [7:0] _4449;
    wire [7:0] _202;
    wire _4299;
    wire _4300;
    reg [7:0] _4301;
    wire _4293;
    wire _4294;
    reg [7:0] _4295;
    wire _4287;
    wire _4288;
    reg [7:0] _4289;
    wire _4281;
    wire _4282;
    reg [7:0] _4283;
    wire _4275;
    wire _4276;
    reg [7:0] _4277;
    wire _4269;
    wire _4270;
    reg [7:0] _4271;
    wire _4263;
    wire _4264;
    reg [7:0] _4265;
    wire _4257;
    wire _4258;
    reg [7:0] _4259;
    wire _4251;
    wire _4252;
    reg [7:0] _4253;
    wire _4245;
    wire _4246;
    reg [7:0] _4247;
    wire _4239;
    wire _4240;
    reg [7:0] _4241;
    wire _4233;
    wire _4234;
    reg [7:0] _4235;
    wire _4227;
    wire _4228;
    reg [7:0] _4229;
    wire _4221;
    wire _4222;
    reg [7:0] _4223;
    wire _4215;
    wire _4216;
    reg [7:0] _4217;
    wire _4209;
    wire _4210;
    reg [7:0] _4211;
    wire _4203;
    wire _4204;
    reg [7:0] _4205;
    wire _4197;
    wire _4198;
    reg [7:0] _4199;
    wire _4191;
    wire _4192;
    reg [7:0] _4193;
    wire _4185;
    wire _4186;
    reg [7:0] _4187;
    wire _4179;
    wire _4180;
    reg [7:0] _4181;
    wire _4173;
    wire _4174;
    reg [7:0] _4175;
    wire _4167;
    wire _4168;
    reg [7:0] _4169;
    wire _4161;
    wire _4162;
    reg [7:0] _4163;
    wire _4155;
    wire _4156;
    reg [7:0] _4157;
    wire _4149;
    wire _4150;
    reg [7:0] _4151;
    wire _4143;
    wire _4144;
    reg [7:0] _4145;
    wire _4137;
    wire _4138;
    reg [7:0] _4139;
    wire _4131;
    wire _4132;
    reg [7:0] _4133;
    wire _4125;
    wire _4126;
    reg [7:0] _4127;
    wire _4119;
    wire _4120;
    reg [7:0] _4121;
    wire [4:0] _4452;
    wire [4:0] _4453;
    wire [4:0] _203;
    reg [4:0] _4111;
    wire _4113;
    wire _4114;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4461;
    wire [7:0] _4459;
    wire [7:0] _4462;
    wire [7:0] _204;
    reg [7:0] _4458;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4503;
    wire [7:0] _4470;
    wire [7:0] _4468;
    wire [7:0] _4471;
    wire [7:0] _205;
    reg [7:0] _4467;
    wire [6:0] _4488;
    wire [7:0] _4489;
    wire [6:0] _4486;
    wire _4484;
    wire _4483;
    wire _4482;
    wire _4481;
    wire _4480;
    wire _4479;
    wire _4478;
    wire _4477;
    wire [2:0] _4475;
    wire [2:0] _4474;
    wire [2:0] _4473;
    wire [2:0] _4472;
    reg [2:0] _4476;
    reg _4485;
    wire [7:0] _4487;
    reg [7:0] _4490;
    wire [7:0] _4491;
    wire [7:0] _206;
    reg [7:0] f_rx_sr;
    wire _4469;
    wire _4495;
    wire _4463;
    wire _4464;
    wire _4493;
    wire [1:0] _2530;
    wire [1:0] _2529;
    wire [1:0] _2528;
    wire [1:0] _2527;
    reg [1:0] _2531;
    wire [1:0] _2533;
    wire _2535;
    wire _2536;
    reg f_eng_push;
    wire _2545;
    wire _2542;
    wire _2543;
    wire _2541;
    wire _2544;
    wire _2546;
    wire _4496;
    wire _207;
    reg _2522;
    wire [7:0] _4502;
    wire _4460;
    wire _4500;
    wire _2484;
    wire _2485;
    wire _2486;
    wire _4454;
    wire _4455;
    wire _4498;
    wire _4501;
    wire _208;
    reg _2483;
    wire _2489;
    wire _2488;
    wire _2490;
    wire [7:0] _4504;
    wire [7:0] _4505;
    wire [7:0] _209;
    wire [7:0] _210;
    wire [7:0] _212;
    wire [7:0] _4101;
    reg [7:0] _4115;
    wire [4:0] _5047;
    wire _5044;
    wire _2636;
    wire _2637;
    wire _2638;
    wire _2634;
    wire _1725;
    wire _5033;
    wire _5034;
    wire _5035;
    wire [1:0] _5038;
    wire _5026;
    wire _5027;
    wire _5028;
    wire _5029;
    wire [1:0] _5031;
    wire [2:0] _5012;
    wire [2:0] _5009;
    wire _5005;
    wire _5003;
    wire _5004;
    wire _5006;
    wire [2:0] _5010;
    wire _5001;
    wire [2:0] _5013;
    wire _5014;
    wire [2:0] _4995;
    wire _4991;
    wire _4989;
    wire _4990;
    wire _4992;
    wire [2:0] _4996;
    wire _4987;
    wire [2:0] _4998;
    wire _4999;
    wire _5015;
    wire _5016;
    wire _5017;
    wire _4983;
    wire _4981;
    wire _4984;
    wire [15:0] _4976;
    wire _4977;
    wire _4974;
    wire _4978;
    wire _4972;
    wire _4973;
    wire _4979;
    wire _4985;
    wire _5018;
    wire [1:0] _5020;
    wire [1:0] _5022;
    wire [1:0] _4968;
    wire _4962;
    wire [1:0] _4964;
    wire [1:0] _4966;
    wire [1:0] _4969;
    wire _4536;
    wire _4537;
    wire _213;
    reg _4508;
    wire _4549;
    wire _4547;
    wire _4548;
    reg _4550;
    wire _4551;
    wire _4552;
    wire _1731;
    wire _1728;
    wire _1727;
    wire _1729;
    wire _1732;
    wire _1733;
    wire _1734;
    wire _4544;
    wire _4541;
    wire _4538;
    wire _4539;
    wire _4542;
    wire _4543;
    wire _4545;
    wire _4553;
    wire _4555;
    wire _4557;
    wire _4559;
    wire _4561;
    wire _214;
    reg f_lane1_out;
    wire _2420;
    wire _2421;
    wire _2414;
    wire _2415;
    wire _2411;
    wire _216;
    wire _2408;
    wire _2409;
    wire _2410;
    wire _2412;
    wire _2416;
    wire _2417;
    wire _2422;
    wire [1:0] _4971;
    wire _1673;
    wire _1674;
    reg _1670;
    wire _1671;
    wire _1663;
    wire _1662;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    wire [2:0] _218;
    reg _1664;
    reg _1667;
    wire _1672;
    wire _220;
    wire _1675;
    wire _1654;
    wire _1651;
    wire [13:0] _1642;
    wire [15:0] _1643;
    wire [14:0] _1639;
    wire [15:0] _1640;
    wire [15:0] _1644;
    wire [14:0] _1636;
    wire [15:0] _1637;
    wire _1634;
    wire [15:0] _1645;
    reg [15:0] _1648;
    wire _1649;
    wire _1633;
    wire _1650;
    wire _1625;
    wire [17:0] _1602;
    wire [18:0] _1596;
    reg [18:0] _1599;
    wire _1600;
    wire _1601;
    wire [18:0] _1603;
    wire [17:0] _1594;
    wire _1592;
    wire _1593;
    wire [18:0] _1595;
    wire _1604;
    wire [17:0] _1589;
    wire _1584;
    wire _1583;
    wire _1585;
    wire [16:0] _1579;
    wire _1572;
    wire [1:0] _1573;
    wire [3:0] _1574;
    wire [7:0] _1575;
    wire [15:0] _1576;
    wire [16:0] _1577;
    wire [16:0] _1570;
    wire [16:0] _1578;
    wire _1563;
    wire _4958;
    wire _4955;
    wire _4956;
    wire _4957;
    wire _1628;
    wire _1629;
    wire [15:0] _1569;
    wire [15:0] _4941;
    wire [15:0] _4942;
    wire [15:0] _4943;
    wire [15:0] _4945;
    wire [15:0] _4947;
    wire _4593;
    wire [16:0] _4585;
    reg [16:0] _4588;
    wire [16:0] _4579;
    wire [16:0] _4581;
    reg [16:0] _4584;
    wire [7:0] _222;
    wire [8:0] _4597;
    wire [7:0] _4599;
    wire [7:0] _4600;
    wire [7:0] _4601;
    wire [7:0] _4603;
    wire [7:0] _223;
    reg [7:0] _4570;
    wire [8:0] _4596;
    wire [8:0] _4598;
    wire _4604;
    wire _4605;
    wire _4606;
    wire _4608;
    wire _224;
    reg g_extra_0;
    wire [16:0] _4589;
    wire [16:0] _4575;
    wire _4590;
    wire _1631;
    wire _1632;
    wire _4573;
    wire _4572;
    wire _4574;
    wire _4591;
    wire _4594;
    wire _4571;
    wire _4595;
    wire [15:0] _4949;
    wire _4566;
    wire _4938;
    wire _2300;
    wire _2276;
    wire _2277;
    wire _4918;
    wire _4865;
    wire _1785;
    wire f_pkt_wr1;
    wire _1767;
    wire _1787;
    wire _1762;
    wire _1756;
    wire [2:0] _1750;
    wire _1745;
    wire g_tx_bit_0;
    wire _1746;
    wire _1747;
    wire _1748;
    wire [2:0] _1751;
    wire _1753;
    wire _1754;
    wire _1719;
    wire _1755;
    wire _1757;
    reg _1760;
    wire _1715;
    wire [5:0] _1706;
    wire _1707;
    wire _1708;
    wire [9:0] _1702;
    wire _1704;
    wire _1705;
    wire _1709;
    wire [2:0] _226;
    wire [2:0] _4857;
    wire [2:0] _4858;
    wire [2:0] _4853;
    wire _4849;
    wire _4847;
    wire _4848;
    wire _4850;
    wire [2:0] _4854;
    wire _4845;
    wire [2:0] _4859;
    wire [2:0] _4860;
    wire [2:0] _4839;
    wire [2:0] _4840;
    wire [2:0] _4835;
    wire _4831;
    wire _4829;
    wire _4830;
    wire _4832;
    wire [2:0] _4836;
    wire _4827;
    wire [2:0] _4841;
    wire [7:0] _4624;
    wire [7:0] _4625;
    wire [7:0] _227;
    reg [7:0] g_lim_0;
    wire [15:0] _1698;
    wire [15:0] _229;
    wire [14:0] _3936;
    wire [15:0] _3937;
    wire [15:0] _4626;
    wire [15:0] _4627;
    wire [15:0] _4628;
    wire [15:0] _4630;
    wire [15:0] _230;
    reg [15:0] g_sr_0;
    wire [3:0] _4616;
    wire [3:0] _232;
    wire _4617;
    wire [3:0] _4618;
    wire [7:0] _4620;
    wire [5:0] _234;
    wire [7:0] _4614;
    wire [7:0] _4621;
    wire [15:0] _4622;
    wire _4623;
    wire _4651;
    wire [5:0] _4637;
    wire _4638;
    wire [9:0] _4633;
    wire _4635;
    wire _4631;
    wire _236;
    wire _4632;
    wire _4636;
    wire _4639;
    wire _4641;
    wire _4642;
    wire _4643;
    wire _4644;
    wire _4645;
    wire _4647;
    wire _4649;
    wire _237;
    reg g_len_cap_0;
    wire _4652;
    wire _4654;
    wire _238;
    reg g_len_known_0;
    wire [15:0] _1699;
    wire [15:0] _4819;
    wire [15:0] _4820;
    wire [15:0] _4821;
    wire _4794;
    wire _4532;
    wire _4531;
    wire _4530;
    wire _4529;
    wire _4528;
    wire _4527;
    wire _4526;
    wire _4522;
    wire _4521;
    wire _4520;
    wire _4519;
    wire _4518;
    wire _4517;
    wire _4516;
    wire [7:0] _2357;
    wire [7:0] _2356;
    wire [7:0] _2355;
    wire [7:0] _2354;
    wire [7:0] _2353;
    wire [7:0] _2352;
    wire [7:0] _2351;
    wire [7:0] _2350;
    wire [7:0] _2349;
    wire [7:0] _2348;
    wire [7:0] _2347;
    wire [7:0] _2346;
    wire [7:0] _2345;
    wire [7:0] _2344;
    wire [7:0] _2343;
    wire [7:0] _2342;
    reg [11:0] _2164;
    wire [11:0] _2318;
    wire [11:0] _4655;
    wire [11:0] _4656;
    wire [11:0] _239;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2319;
    wire [11:0] _2315;
    wire [11:0] _4657;
    wire [11:0] _4658;
    wire [11:0] _240;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2316;
    wire _1488;
    wire [11:0] _242;
    wire [12:0] _1476;
    wire _1482;
    wire _1483;
    wire _4662;
    wire _4663;
    wire _243;
    reg _2335;
    wire _4690;
    wire _4691;
    wire _245;
    wire _4664;
    wire _246;
    reg _4661;
    wire _4687;
    wire _1799;
    wire _1800;
    wire [12:0] _1794;
    wire [11:0] _248;
    wire [12:0] _1793;
    wire [12:0] f_pkt_addr1;
    wire _1796;
    wire _1797;
    wire [11:0] _250;
    wire [11:0] _4671;
    wire [11:0] _4672;
    wire [11:0] _4669;
    wire _4667;
    wire [11:0] _4670;
    wire [11:0] _4673;
    wire [11:0] _4675;
    wire [11:0] _251;
    reg [11:0] _1791;
    wire _1792;
    wire _1798;
    wire _1801;
    wire _2295;
    wire _2290;
    wire _2285;
    wire _4683;
    wire _4685;
    wire _252;
    reg _2283;
    wire _2279;
    wire _2280;
    wire _2284;
    wire _2286;
    wire _2291;
    wire _2296;
    wire f_pkt_tx_req1;
    wire _2306;
    wire _2307;
    wire _2303;
    wire _2304;
    wire _2305;
    wire _2308;
    wire f_pkt_gh;
    wire _4688;
    wire _4692;
    wire _4694;
    wire _4696;
    wire _4698;
    wire _253;
    reg _2311;
    wire _4699;
    wire _254;
    wire _1484;
    wire _1485;
    wire _1486;
    wire _256;
    wire _1487;
    wire _1489;
    wire [11:0] _4700;
    wire [11:0] _257;
    reg [11:0] _2163;
    wire [11:0] _2317;
    wire [11:0] _2320;
    wire [11:0] _2321;
    wire [3:0] _4701;
    wire [3:0] _258;
    reg [3:0] _2341;
    reg [7:0] _2358;
    wire [7:0] _4705;
    wire [7:0] _259;
    reg [7:0] _4704;
    wire [7:0] _260;
    wire _4509;
    wire _4510;
    wire [7:0] _4511;
    wire _261;
    wire _2632;
    wire _2630;
    wire _2631;
    wire _2633;
    wire [7:0] _4513;
    wire [6:0] _1829;
    wire [7:0] _1830;
    wire [6:0] _1809;
    wire [7:0] _1828;
    wire [7:0] _1831;
    wire [7:0] _4710;
    wire [7:0] _4711;
    wire [7:0] _4712;
    wire [7:0] _4713;
    wire [7:0] _4706;
    wire [7:0] _4707;
    wire [7:0] _4708;
    wire [7:0] _4709;
    wire [7:0] _4714;
    wire [7:0] _262;
    reg [7:0] g_byte;
    wire _2627;
    wire _2624;
    wire _2625;
    wire _2628;
    wire [7:0] _4514;
    wire _4515;
    wire [7:0] _4523;
    wire _264;
    wire [7:0] _4524;
    wire _4525;
    wire [2:0] _4722;
    wire [2:0] _4723;
    wire [2:0] _4724;
    wire [2:0] _4725;
    wire [2:0] _4726;
    wire [2:0] _4716;
    wire [2:0] _4717;
    wire [2:0] _4718;
    wire [2:0] _4719;
    wire [2:0] _4720;
    wire [2:0] _4727;
    wire [2:0] _4729;
    wire [2:0] _265;
    reg [2:0] g_bitpos;
    reg _4533;
    wire _267;
    wire [31:0] _269;
    wire [30:0] _4782;
    wire [31:0] _4784;
    wire _4775;
    wire _4776;
    wire [31:0] _4778;
    wire [30:0] _4772;
    wire [31:0] _4774;
    wire [31:0] _4779;
    wire [5:0] _271;
    wire [5:0] _4768;
    wire _4769;
    wire _4770;
    wire [9:0] _4763;
    wire _4765;
    wire _4766;
    wire _273;
    wire _4762;
    wire _4767;
    wire _4771;
    wire [31:0] _4780;
    wire [31:0] _4781;
    wire [5:0] _275;
    wire [5:0] _4739;
    wire [5:0] _4740;
    wire [5:0] _4741;
    wire [5:0] _4742;
    wire [5:0] _4733;
    wire [5:0] _4734;
    wire [5:0] _4735;
    wire [5:0] _4736;
    wire [5:0] _4737;
    wire [5:0] _4743;
    wire [5:0] _4744;
    wire [5:0] _4746;
    wire [5:0] _276;
    reg [5:0] g_left;
    wire _1741;
    wire _1742;
    wire _3956;
    wire _3955;
    wire _3957;
    wire _3958;
    wire [31:0] _4785;
    wire [31:0] _4786;
    wire [31:0] _4787;
    wire [31:0] _278;
    wire _4753;
    wire _4754;
    wire [31:0] _4756;
    wire [30:0] _4750;
    wire [31:0] _4752;
    wire [31:0] _4757;
    wire [30:0] _4747;
    wire [31:0] _4749;
    wire [31:0] _4758;
    wire [31:0] _4759;
    wire [31:0] _4760;
    wire [31:0] _4761;
    wire [31:0] _4788;
    wire [31:0] _4789;
    wire [31:0] _4791;
    wire [31:0] _279;
    reg [31:0] g_crc;
    wire _3962;
    wire _3963;
    wire _4534;
    wire _4535;
    wire _4792;
    wire _4793;
    wire _4795;
    wire _4797;
    wire _280;
    reg g_last;
    wire _2434;
    wire _2431;
    wire _2435;
    wire _4799;
    wire _4800;
    wire _4801;
    wire _4803;
    wire _281;
    reg g_prev;
    wire _1826;
    wire _4804;
    wire _4805;
    wire _282;
    reg _1822;
    wire _1818;
    wire _4807;
    wire _4809;
    wire _4811;
    wire _283;
    reg _1816;
    wire _1812;
    wire _1813;
    wire _1817;
    wire _1819;
    wire _1823;
    wire _1811;
    wire _1827;
    wire _2436;
    wire _2437;
    wire _2438;
    wire [15:0] _4822;
    wire [15:0] _4813;
    wire [15:0] _4814;
    wire [15:0] _4815;
    wire [15:0] _4816;
    wire [15:0] _4817;
    wire [15:0] _4823;
    wire [15:0] _4825;
    wire [15:0] _284;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1736;
    wire _1743;
    wire [2:0] _4842;
    wire [2:0] _4843;
    wire [2:0] _4861;
    wire [2:0] _4863;
    wire [2:0] _285;
    reg [2:0] g_run;
    wire _1684;
    wire [1:0] _287;
    wire _1679;
    wire _1680;
    wire _1685;
    wire _1686;
    wire _1687;
    wire _1701;
    wire _1710;
    wire _1716;
    wire _1761;
    wire f_pkt_push1;
    wire _1788;
    wire f_pkt_acc1;
    wire _4867;
    wire _4869;
    wire _288;
    reg f_pkt_wv1;
    wire _2298;
    wire _2299;
    wire _4916;
    wire _2272;
    wire _2273;
    wire [6:0] _1478;
    wire _4873;
    wire [6:0] _290;
    wire _4871;
    wire _4874;
    wire [6:0] _4876;
    wire [6:0] _4877;
    wire [6:0] _291;
    reg [6:0] _1479;
    wire [12:0] _1481;
    wire _2120;
    wire _2121;
    wire [12:0] _2115;
    wire [11:0] _293;
    wire [12:0] _2114;
    wire [12:0] f_pkt_addr0;
    wire _2117;
    wire _2118;
    wire [11:0] _295;
    wire [11:0] _4896;
    wire [11:0] _4893;
    wire _4891;
    wire [11:0] _4894;
    wire [1:0] _4880;
    wire [1:0] _4882;
    wire [1:0] _296;
    reg [1:0] _1783;
    wire _2106;
    wire _1779;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _4884;
    wire _4886;
    wire _4888;
    wire _297;
    reg f_pkt_wv0;
    wire _2104;
    wire _2108;
    wire _2099;
    wire f_pkt_push0;
    wire _2109;
    wire f_pkt_acc0;
    wire [11:0] _4897;
    wire [11:0] _4899;
    wire [11:0] _298;
    reg [11:0] _2112;
    wire _2113;
    wire _2119;
    wire _2122;
    wire _4906;
    wire _4908;
    wire _4910;
    wire _299;
    reg _2268;
    wire _2269;
    wire _2264;
    wire _2259;
    wire _4912;
    wire _4914;
    wire _300;
    reg _2257;
    wire _2253;
    wire _2254;
    wire _2258;
    wire _2260;
    wire _2265;
    wire _2270;
    wire f_pkt_tx_req0;
    wire _2274;
    wire f_pkt_g0;
    wire _4915;
    wire _4917;
    wire _4919;
    wire _302;
    wire f_spec_we;
    wire _4921;
    wire _303;
    reg _1770;
    wire _2251;
    wire _1776;
    wire _305;
    wire _1775;
    wire f_store_we;
    wire _1772;
    wire f_fetch_rd;
    wire _1774;
    wire _1778;
    wire _2250;
    wire _2252;
    wire _2278;
    wire f_pkt_g1;
    wire _4922;
    wire _4924;
    wire _4926;
    wire _306;
    reg _2294;
    wire _4931;
    wire _4927;
    wire _4928;
    wire _4929;
    wire _4933;
    wire _4666;
    wire _4935;
    wire _4679;
    wire _4677;
    wire _4680;
    wire _4681;
    wire _4937;
    wire _307;
    reg _2289;
    wire _4939;
    wire _308;
    wire _1720;
    wire _310;
    wire _1721;
    wire _1722;
    wire _1723;
    wire _4563;
    wire _4562;
    wire _4564;
    wire _4565;
    wire _4567;
    wire [15:0] _4950;
    wire [15:0] _4952;
    wire [15:0] _311;
    reg [15:0] g_ph;
    wire _1627;
    wire _1557;
    wire _1556;
    wire _1555;
    wire _1554;
    wire _1553;
    wire _1552;
    wire _1551;
    wire _1550;
    reg _1558;
    reg _1561;
    wire _1562;
    wire _1581;
    wire _1582;
    wire _1630;
    wire [17:0] _1621;
    wire _1619;
    wire _1620;
    wire [18:0] _1622;
    wire [17:0] _1617;
    wire [14:0] _1608;
    wire [15:0] _1609;
    reg [15:0] _1612;
    wire [18:0] _1614;
    wire _1615;
    wire _1616;
    wire [18:0] _1618;
    wire _1623;
    wire _4953;
    wire _4954;
    wire _4959;
    wire _4961;
    wire _312;
    reg g_hoff;
    wire _1564;
    wire [16:0] _1580;
    wire [18:0] _1586;
    wire _1587;
    wire _1588;
    wire [18:0] _1590;
    wire [17:0] _1542;
    wire [18:0] _1535;
    wire [15:0] _314;
    wire [14:0] _1528;
    wire [15:0] _1529;
    wire [18:0] _1530;
    wire [16:0] _1531;
    wire [18:0] _1533;
    wire [18:0] _1536;
    reg [18:0] _1539;
    wire _1540;
    wire _1541;
    wire [18:0] _1543;
    wire _1591;
    wire _1605;
    wire _832;
    wire _1524;
    wire _1523;
    wire _1525;
    wire _1606;
    wire _1624;
    wire _1626;
    wire _1652;
    wire [1:0] _316;
    wire _1519;
    wire _1520;
    wire _1517;
    wire _1521;
    wire _1514;
    reg _1511;
    wire _1504;
    wire _1503;
    wire _1502;
    wire _1501;
    wire _1500;
    wire _1499;
    wire _1498;
    wire _1497;
    wire [2:0] _318;
    reg _1505;
    reg _1508;
    wire _1512;
    wire _1513;
    wire _1515;
    wire _1522;
    wire _1655;
    wire _320;
    wire _1676;
    wire _322;
    wire _1496;
    wire _1677;
    wire [1:0] _5023;
    wire _1718;
    wire [1:0] _5025;
    wire _4731;
    wire [1:0] _5032;
    wire _2407;
    wire [1:0] _5039;
    wire _2404;
    wire _2405;
    wire [1:0] _5041;
    wire [1:0] _323;
    reg [1:0] g_mode;
    wire _1495;
    wire _1724;
    wire _1726;
    wire _1735;
    wire _2629;
    wire _2635;
    wire _2639;
    wire _2620;
    wire _2621;
    wire _2622;
    wire _2623;
    wire _2640;
    wire _2605;
    wire _2603;
    wire _2606;
    wire _5042;
    wire _5043;
    wire _324;
    wire _5045;
    wire [4:0] _5048;
    wire [4:0] _325;
    reg [4:0] _4100;
    reg [7:0] _4302;
    wire _4096;
    wire _4097;
    wire [7:0] _4303;
    wire _326;
    wire _2616;
    wire _2614;
    wire _2615;
    wire _2617;
    wire [7:0] _4305;
    wire [6:0] _2150;
    wire [7:0] _2151;
    wire [6:0] _2130;
    wire [7:0] _2149;
    wire [7:0] _2152;
    wire [7:0] _5053;
    wire [7:0] _5054;
    wire [7:0] _5055;
    wire [7:0] _5056;
    wire [7:0] _5049;
    wire [7:0] _5050;
    wire [7:0] _5051;
    wire [7:0] _5052;
    wire [7:0] _5057;
    wire [7:0] _327;
    reg [7:0] g_byte_0;
    wire [7:0] _4306;
    wire _4307;
    wire [7:0] _4315;
    wire _329;
    wire [7:0] _4316;
    wire _4317;
    wire [2:0] _5065;
    wire [2:0] _5066;
    wire [2:0] _5067;
    wire [2:0] _5068;
    wire [2:0] _5069;
    wire [2:0] _5059;
    wire [2:0] _5060;
    wire [2:0] _5061;
    wire [2:0] _5062;
    wire [2:0] _5063;
    wire [2:0] _5070;
    wire [2:0] _5072;
    wire [2:0] _330;
    reg [2:0] g_bitpos_0;
    reg _4325;
    wire _332;
    wire [31:0] _334;
    wire [30:0] _5125;
    wire [31:0] _5127;
    wire _5118;
    wire _5119;
    wire [31:0] _5121;
    wire [30:0] _5115;
    wire [31:0] _5117;
    wire [31:0] _5122;
    wire [5:0] _336;
    wire [5:0] _5111;
    wire _5112;
    wire _5113;
    wire [9:0] _5106;
    wire _5108;
    wire _5109;
    wire _338;
    wire _5105;
    wire _5110;
    wire _5114;
    wire [31:0] _5123;
    wire [31:0] _5124;
    wire [5:0] _340;
    wire [5:0] _5082;
    wire [5:0] _5083;
    wire [5:0] _5084;
    wire [5:0] _5085;
    wire [5:0] _5076;
    wire [5:0] _5077;
    wire [5:0] _5078;
    wire [5:0] _5079;
    wire [5:0] _5080;
    wire [5:0] _5086;
    wire [5:0] _5087;
    wire [5:0] _5089;
    wire [5:0] _341;
    reg [5:0] g_left_0;
    wire _2078;
    wire _2079;
    wire _4032;
    wire _4031;
    wire _4033;
    wire _4034;
    wire [31:0] _5128;
    wire _2023;
    wire [31:0] _5129;
    wire [31:0] _5130;
    wire [31:0] _343;
    wire _5096;
    wire _5097;
    wire [31:0] _5099;
    wire [30:0] _5093;
    wire [31:0] _5095;
    wire [31:0] _5100;
    wire [30:0] _5090;
    wire [31:0] _5092;
    wire [31:0] _5101;
    wire [31:0] _5102;
    wire [31:0] _5103;
    wire [31:0] _5104;
    wire [31:0] _5131;
    wire [31:0] _5132;
    wire [31:0] _5134;
    wire [31:0] _344;
    reg [31:0] g_crc_0;
    wire _4038;
    wire _4039;
    wire _4326;
    wire _4327;
    wire _5135;
    wire _5136;
    wire _5138;
    wire _5140;
    wire _345;
    reg g_last_0;
    wire _2391;
    wire _2388;
    wire _2392;
    wire _5142;
    wire _5143;
    wire _5144;
    wire _5146;
    wire _346;
    reg g_prev_0;
    wire _2147;
    wire _5147;
    wire _5148;
    wire _347;
    reg _2143;
    wire _2139;
    wire _5150;
    wire _5152;
    wire _5154;
    wire _348;
    reg _2137;
    wire _2133;
    wire _2134;
    wire _2138;
    wire _2140;
    wire _2144;
    wire _2132;
    wire _2148;
    wire _2393;
    wire _2394;
    wire _2395;
    wire [15:0] _5165;
    wire [15:0] _5156;
    wire [15:0] _5157;
    wire [15:0] _5158;
    wire [15:0] _5159;
    wire [15:0] _5160;
    wire [15:0] _5166;
    wire [15:0] _5168;
    wire [15:0] _349;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2073;
    wire _2080;
    wire [2:0] _5185;
    wire [2:0] _5186;
    wire [2:0] _5204;
    wire [2:0] _5206;
    wire [2:0] _350;
    reg [2:0] g_run_0;
    wire _2021;
    wire [1:0] _352;
    wire _2016;
    wire _2017;
    wire _2022;
    wire _2608;
    wire _2609;
    wire _2612;
    wire _2010;
    wire _2011;
    reg _2007;
    wire _2008;
    wire _2000;
    wire _1999;
    wire _1998;
    wire _1997;
    wire _1996;
    wire _1995;
    wire _1994;
    wire _1993;
    wire [2:0] _354;
    reg _2001;
    reg _2004;
    wire _2009;
    wire _356;
    wire _2012;
    wire _2068;
    wire _1968;
    wire _1969;
    wire _2065;
    wire _2064;
    wire _2066;
    wire _2069;
    wire _2070;
    wire _2071;
    wire _2062;
    wire _2061;
    wire _2063;
    wire _2072;
    wire _2613;
    wire _2619;
    wire _5207;
    wire _5208;
    wire _5209;
    wire _5213;
    wire _4890;
    wire _5215;
    wire _4903;
    wire _4901;
    wire _4904;
    wire _4905;
    wire _5217;
    wire _357;
    reg _2263;
    wire _5219;
    wire _358;
    wire _2057;
    wire _360;
    wire _2058;
    wire _2059;
    wire _2060;
    wire _4355;
    wire _4354;
    wire _4356;
    wire _4357;
    wire _4359;
    wire [15:0] _5230;
    wire [15:0] _5232;
    wire [15:0] _361;
    reg [15:0] g_ph_0;
    wire _1964;
    wire _1894;
    wire _1893;
    wire _1892;
    wire _1891;
    wire _1890;
    wire _1889;
    wire _1888;
    wire [7:0] _363;
    reg [7:0] _1549;
    wire _1887;
    reg _1895;
    reg _1898;
    wire _1899;
    wire _1918;
    wire _1919;
    wire _1967;
    wire [17:0] _1958;
    wire _1956;
    wire _1957;
    wire [18:0] _1959;
    wire [17:0] _1954;
    wire [14:0] _1945;
    wire [15:0] _1946;
    reg [15:0] _1949;
    wire [18:0] _1951;
    wire _1952;
    wire _1953;
    wire [18:0] _1955;
    wire _1960;
    wire _5233;
    wire _5234;
    wire _5239;
    wire _5241;
    wire _364;
    reg g_hoff_0;
    wire _1901;
    wire [16:0] _1917;
    wire [18:0] _1923;
    wire _1924;
    wire _1925;
    wire [18:0] _1927;
    wire [17:0] _1882;
    wire [18:0] _1875;
    wire [15:0] _366;
    wire [14:0] _1868;
    wire [15:0] _1869;
    wire [18:0] _1870;
    wire [16:0] _1871;
    wire [18:0] _1873;
    wire [18:0] _1876;
    reg [18:0] _1879;
    wire _1880;
    wire _1881;
    wire [18:0] _1883;
    wire _1928;
    wire _1942;
    wire _818;
    wire _1864;
    wire _1863;
    wire _1865;
    wire _1943;
    wire _1961;
    wire _1963;
    wire _1989;
    wire _1859;
    wire _1860;
    wire _1857;
    wire _1861;
    wire _1854;
    reg _1851;
    wire _1844;
    wire _1843;
    wire _1842;
    wire _1841;
    wire _1840;
    wire _1839;
    wire _1838;
    wire _1837;
    wire [2:0] _368;
    reg _1845;
    reg _1848;
    wire _1852;
    wire _1853;
    wire _1855;
    wire _1862;
    wire _1992;
    wire _2013;
    wire [1:0] _370;
    wire _2371;
    wire _2372;
    wire _372;
    wire _2368;
    wire _374;
    wire _376;
    wire _2365;
    wire _2366;
    wire _2367;
    wire _2369;
    wire _2373;
    wire _2374;
    wire _2379;
    wire [1:0] _5255;
    wire [1:0] _5307;
    wire _2055;
    wire [1:0] _5309;
    wire _5074;
    wire [1:0] _5316;
    wire _2364;
    wire [1:0] _5323;
    wire [2:0] _3647;
    wire [2:0] _3646;
    wire [2:0] _3645;
    wire [2:0] _3644;
    reg [2:0] _3648;
    wire _3640;
    wire _3639;
    wire _3638;
    wire _3637;
    reg _3641;
    wire _5242;
    wire _5243;
    wire [2:0] _5245;
    wire [2:0] _377;
    wire _2361;
    wire _2362;
    wire [1:0] _5325;
    wire [1:0] _378;
    reg [1:0] g_mode_0;
    wire _1835;
    wire _1836;
    wire _2014;
    wire _2024;
    wire _2038;
    wire _2047;
    wire _2053;
    wire _2098;
    wire _2451;
    wire _4079;
    wire _380;
    wire _4080;
    wire _381;
    wire _4106;
    wire _4108;
    wire _5326;
    wire [5:0] _5332;
    reg [5:0] _5335;
    wire [5:0] _382;
    wire _793;
    wire [7:0] _5337;
    wire [1:0] _2600;
    wire [1:0] _2598;
    wire [1:0] _2597;
    wire [1:0] _2596;
    wire [1:0] _2595;
    reg [1:0] _2599;
    wire [1:0] _2601;
    reg [7:0] _5349;
    wire [7:0] _5350;
    wire [7:0] _383;
    reg [7:0] _786;
    wire _787;
    wire [7:0] _5361;
    wire [7:0] _5360;
    wire [7:0] _5359;
    wire [1:0] _5356;
    wire [111:0] _919;
    wire [1:0] _5354;
    wire [111:0] _913;
    wire [1:0] _5353;
    wire [1:0] _5352;
    wire [1:0] _5351;
    reg [1:0] _5355;
    wire [1:0] _5357;
    reg [7:0] _5362;
    wire [7:0] _5363;
    wire [7:0] _384;
    reg [7:0] _781;
    wire _783;
    wire [3:0] _1024;
    reg _1025;
    wire _1027;
    wire [15:0] _1019;
    wire _1021;
    wire [15:0] _1010;
    wire [16:0] _1011;
    wire [16:0] _1012;
    reg [16:0] _1015;
    wire _1016;
    wire _1017;
    wire [15:0] _1006;
    wire _1008;
    wire [16:0] _999;
    wire [15:0] _957;
    wire [16:0] _958;
    wire [16:0] _1000;
    reg [16:0] _1003;
    wire gnd;
    wire [16:0] _955;
    wire _1004;
    wire _1005;
    wire _1009;
    wire _1018;
    wire [15:0] _5384;
    wire [15:0] _5378;
    wire _5374;
    wire _5375;
    wire _5376;
    wire [15:0] _5379;
    wire _5371;
    wire _5372;
    wire [15:0] _5385;
    wire [15:0] _5387;
    wire [15:0] _385;
    reg [15:0] _484;
    wire _1250;
    wire [2:0] _1252;
    wire _1247;
    wire [2:0] _1249;
    wire _1253;
    wire [2:0] _1254;
    wire _1242;
    wire [2:0] _1244;
    wire _1239;
    wire [2:0] _1241;
    wire _1245;
    wire [2:0] _1246;
    wire _1255;
    wire [2:0] _1256;
    wire _1232;
    wire [2:0] _1234;
    wire _1229;
    wire [2:0] _1231;
    wire _1235;
    wire [2:0] _1236;
    wire _1224;
    wire [2:0] _1226;
    wire [111:0] _1219;
    wire [7:0] _1220;
    wire _1221;
    wire [2:0] _1223;
    wire _1227;
    wire [2:0] _1228;
    wire _1237;
    wire [2:0] _1238;
    wire _1257;
    wire [2:0] _1258;
    reg [2:0] _1261;
    wire _1128;
    wire [2:0] _1130;
    wire _1125;
    wire [2:0] _1127;
    wire _1131;
    wire [2:0] _1132;
    wire _1120;
    wire [2:0] _1122;
    wire _1117;
    wire [2:0] _1119;
    wire _1123;
    wire [2:0] _1124;
    wire _1133;
    wire [2:0] _1134;
    wire _1110;
    wire [2:0] _1112;
    wire _1107;
    wire [2:0] _1109;
    wire _1113;
    wire [2:0] _1114;
    wire _1102;
    wire [2:0] _1104;
    wire [111:0] _1094;
    wire [7:0] _1098;
    wire _1099;
    wire [2:0] _1101;
    wire _1105;
    wire [2:0] _1106;
    wire _1115;
    wire [2:0] _1116;
    wire _1135;
    wire [2:0] _1136;
    reg [2:0] _1175;
    wire _990;
    wire [2:0] _992;
    wire _987;
    wire [2:0] _989;
    wire _993;
    wire [2:0] _994;
    wire _982;
    wire [2:0] _984;
    wire _979;
    wire [2:0] _981;
    wire _985;
    wire [2:0] _986;
    wire _995;
    wire [2:0] _996;
    wire _972;
    wire [2:0] _974;
    wire _969;
    wire [2:0] _971;
    wire _975;
    wire [2:0] _976;
    wire _964;
    wire [2:0] _966;
    wire [111:0] _956;
    wire [7:0] _960;
    wire _961;
    wire [2:0] _963;
    wire _967;
    wire [2:0] _968;
    wire _977;
    wire [2:0] _978;
    wire _997;
    wire [2:0] _998;
    reg [2:0] _1037;
    wire [2:0] _743;
    wire [2:0] _740;
    wire _5389;
    wire [2:0] _5391;
    wire _5388;
    wire [2:0] _5392;
    wire [2:0] _386;
    reg [2:0] f_tage0;
    wire _735;
    wire _736;
    wire _730;
    wire _737;
    wire _738;
    wire [2:0] _741;
    wire _727;
    wire _728;
    wire _726;
    wire _729;
    wire [2:0] _744;
    wire _723;
    wire _724;
    wire [2:0] _745;
    wire _721;
    wire [2:0] _746;
    wire [2:0] _717;
    wire [2:0] _714;
    wire _5394;
    wire [2:0] _5396;
    wire _5393;
    wire [2:0] _5397;
    wire [2:0] _387;
    reg [2:0] f_tage1;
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
    wire _747;
    wire [2:0] _748;
    wire [2:0] _689;
    wire [2:0] _686;
    wire _5399;
    wire [2:0] _5401;
    wire _5398;
    wire [2:0] _5402;
    wire [2:0] _388;
    reg [2:0] f_tage2;
    wire _681;
    wire _682;
    wire _676;
    wire _683;
    wire _684;
    wire [2:0] _687;
    wire _673;
    wire _674;
    wire _672;
    wire _675;
    wire [2:0] _690;
    wire _669;
    wire _670;
    wire [2:0] _691;
    wire _667;
    wire [2:0] _692;
    wire [2:0] _663;
    wire [2:0] _660;
    wire _5404;
    wire [2:0] _5406;
    wire _5403;
    wire [2:0] _5407;
    wire [2:0] _389;
    reg [2:0] f_tage3;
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
    wire _693;
    wire [2:0] _694;
    wire _749;
    wire [2:0] _750;
    wire [2:0] _633;
    wire [2:0] _630;
    wire _5409;
    wire [2:0] _5411;
    wire _5408;
    wire [2:0] _5412;
    wire [2:0] _390;
    reg [2:0] f_tage4;
    wire _625;
    wire _626;
    wire _620;
    wire _627;
    wire _628;
    wire [2:0] _631;
    wire _617;
    wire _618;
    wire _616;
    wire _619;
    wire [2:0] _634;
    wire _613;
    wire _614;
    wire [2:0] _635;
    wire _611;
    wire [2:0] _636;
    wire [2:0] _607;
    wire [2:0] _604;
    wire _5414;
    wire [2:0] _5416;
    wire _5413;
    wire [2:0] _5417;
    wire [2:0] _391;
    reg [2:0] f_tage5;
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
    wire _637;
    wire [2:0] _638;
    wire [2:0] _579;
    wire [2:0] _576;
    wire _5419;
    wire [2:0] _5421;
    wire _5418;
    wire [2:0] _5422;
    wire [2:0] _392;
    reg [2:0] f_tage6;
    wire _571;
    wire _572;
    wire _566;
    wire _573;
    wire _574;
    wire [2:0] _577;
    wire _563;
    wire _564;
    wire _562;
    wire _565;
    wire [2:0] _580;
    wire _559;
    wire _560;
    wire [2:0] _581;
    wire _557;
    wire [2:0] _582;
    wire [2:0] _553;
    wire [2:0] _550;
    wire _5424;
    wire [2:0] _5426;
    wire _5423;
    wire [2:0] _5427;
    wire [2:0] _393;
    reg [2:0] f_tage7;
    wire _531;
    wire _532;
    wire _526;
    wire _533;
    wire _548;
    wire [2:0] _551;
    wire _523;
    wire _524;
    wire _522;
    wire _525;
    wire [2:0] _554;
    wire _519;
    wire _520;
    wire [2:0] _555;
    wire _5430;
    wire [127:0] _5431;
    wire _5428;
    wire [127:0] _5432;
    wire [127:0] _394;
    reg [127:0] _441;
    wire _508;
    wire _509;
    wire [127:0] _510;
    wire _5435;
    wire [127:0] _5436;
    wire _5433;
    wire [127:0] _5437;
    wire [127:0] _395;
    reg [127:0] _438;
    wire _504;
    wire _505;
    wire [127:0] _506;
    wire _5440;
    wire [127:0] _5441;
    wire _5438;
    wire [127:0] _5442;
    wire [127:0] _396;
    reg [127:0] _435;
    wire _500;
    wire _501;
    wire [127:0] _502;
    wire [127:0] _398;
    wire _496;
    wire _497;
    wire [127:0] _498;
    wire [511:0] _511;
    wire [111:0] _512;
    wire [7:0] _516;
    wire _517;
    wire [2:0] _556;
    wire _583;
    wire [2:0] _584;
    wire _639;
    wire [2:0] _640;
    wire _751;
    wire [2:0] _752;
    reg [2:0] _859;
    reg [2:0] _5381;
    wire [2:0] _5383;
    wire [15:0] _5457;
    wire [15:0] _5454;
    wire _5450;
    wire _5451;
    wire [8:0] _545;
    wire _546;
    wire [5:0] _543;
    wire [5:0] _542;
    wire _544;
    wire [8:0] _537;
    wire [8:0] _5443;
    wire [8:0] _5444;
    wire [8:0] _5446;
    wire [8:0] _399;
    reg [8:0] _538;
    wire [2:0] _539;
    wire _541;
    wire [1:0] _535;
    reg f_tick;
    wire _5452;
    wire [15:0] _5455;
    wire _5447;
    wire _5448;
    wire [15:0] _5458;
    wire [15:0] _5460;
    wire [15:0] _400;
    reg [15:0] _481;
    wire [1:0] _951;
    reg [15:0] _952;
    wire _954;
    wire _1022;
    reg [7:0] _466;
    wire [7:0] f_chg_now;
    wire _5462;
    wire [7:0] _5464;
    wire _5461;
    wire [7:0] _5465;
    wire [7:0] _5467;
    wire [7:0] _401;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _945;
    wire _947;
    wire _948;
    wire [7:0] f_chgmask1;
    wire _944;
    wire _949;
    wire [7:0] _938;
    wire [7:0] _936;
    wire vdd;
    wire _403;
    wire _405;
    wire [7:0] _407;
    reg [7:0] _447;
    reg [7:0] _450;
    wire [7:0] _937;
    wire [7:0] _939;
    wire _941;
    wire [111:0] _907;
    wire f_valid1;
    wire _942;
    wire _950;
    wire _1023;
    wire _1028;
    wire _1067;
    wire _1068;
    wire _1072;
    wire f_fire1;
    wire [1:0] _1216;
    wire [1:0] f_winner;
    reg [2:0] _5368;
    wire [2:0] f_a_rst;
    wire _5468;
    wire _2524;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5469;
    wire [15:0] _5479;
    wire [15:0] _5481;
    wire [15:0] _408;
    reg [15:0] f_clk0;
    wire [1:0] _2777;
    reg [15:0] _2778;
    wire [15:0] _2776;
    wire _2779;
    wire [63:0] _534;
    wire _2774;
    wire _2772;
    wire _2773;
    wire _2775;
    wire _2780;
    wire _2785;
    wire _2793;
    wire f_viol_now;
    wire [2:0] _5487;
    wire [2:0] _5490;
    wire _5483;
    wire [2:0] _5491;
    wire _5482;
    wire [2:0] _5494;
    wire [2:0] _5496;
    wire [2:0] _409;
    reg [2:0] f_beat;
    wire _5499;
    wire [127:0] _5500;
    wire _5497;
    wire [127:0] _5501;
    wire [127:0] _410;
    reg [127:0] _432;
    wire [511:0] _442;
    wire [111:0] _443;
    wire f_valid0;
    wire _457;
    wire _474;
    wire _777;
    wire _845;
    wire _892;
    wire f_in_eval;
    wire _893;
    wire _902;
    wire f_fire0;
    wire _1302;
    wire _1303;
    wire _1398;
    wire [1:0] _5520;
    wire _5505;
    wire [1:0] _5507;
    wire _5503;
    wire [1:0] _5521;
    wire _5502;
    wire [1:0] _5524;
    wire _412;
    wire [1:0] _5526;
    wire [1:0] _5528;
    wire [1:0] _413;
    reg [1:0] _427;
    wire _1456;
    wire _415;
    wire _3754;
    wire _3756;
    wire _5530;
    wire _5540;
    wire _416;
    reg f_sweeping;
    wire _5553;
    wire _417;
    reg f_image_valid;
    wire _419;
    wire _2722;
    wire _2723;
    wire [7:0] _5577;
    wire [7:0] _420;
    reg [7:0] f_pout;
    wire _3679;
    wire [23:0] _422;
    wire [2:0] _3675;
    reg _3686;
    wire [7:0] _3750;
    wire [7:0] _5579;
    assign _1449 = _89[11:0];
    assign _1446 = _1439 < _1436;
    assign _1447 = _1421 & _1446;
    assign _1448 = _1447 ? _1436 : _1439;
    assign _1450 = _1448 < _1449;
    assign _1451 = _1450 ? _1449 : _1448;
    assign _1452 = _1432 ? _1448 : _1451;
    assign _1438 = 12'b000000000000;
    assign _1295 = 12'b111111111111;
    assign _1292 = _1290[11:0];
    assign _1289 = 13'b0000000000000;
    assign _1286 = 10'b0000000000;
    assign _1287 = { _1286,
                     _1283 };
    assign _1288 = _1279 - _1287;
    assign _1282 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1262 <= _859;
        1:
            _1262 <= _1037;
        2:
            _1262 <= _1175;
        default:
            _1262 <= _1261;
        endcase
    end
    assign _1 = _1262;
    always @(posedge _405) begin
        if (_403)
            _1283 <= _1282;
        else
            _1283 <= _1;
    end
    assign _1284 = { _1286,
                     _1283 };
    assign _1269 = 13'b1111111111111;
    assign _1268 = _1266[12:0];
    assign _1263 = 16'b0001111111111111;
    assign _1267 = _1263 < _1266;
    assign _1270 = _1267 ? _1269 : _1268;
    assign _2 = _1270;
    always @(posedge _405) begin
        if (_403)
            _1279 <= _1289;
        else
            _1279 <= _2;
    end
    assign _1285 = _1279 < _1284;
    assign _1290 = _1285 ? _1289 : _1288;
    assign _1276 = 13'b0111111111111;
    assign _1291 = _1276 < _1290;
    assign _1294 = _1291 ? _1295 : _1292;
    assign _1274 = 1'b0;
    assign _1271 = 16'b1111111111111111;
    assign _1272 = _1266 == _1271;
    assign _3 = _1272;
    always @(posedge _405) begin
        if (_403)
            _1275 <= _1274;
        else
            _1275 <= _3;
    end
    assign _1296 = _1275 ? _1295 : _1294;
    assign _4 = _1296;
    always @(posedge _405) begin
        if (_403)
            _1439 <= _1438;
        else
            _1439 <= _4;
    end
    assign _1299 = _1266[11:0];
    always @* begin
        case (f_winner)
        0:
            _1265 <= _475;
        1:
            _1265 <= _951;
        2:
            _1265 <= _1089;
        default:
            _1265 <= _1264;
        endcase
    end
    always @* begin
        case (_1265)
        0:
            _1266 <= f_clk0;
        1:
            _1266 <= _481;
        2:
            _1266 <= _484;
        default:
            _1266 <= _484;
        endcase
    end
    assign _1297 = 16'b0000111111111111;
    assign _1298 = _1297 < _1266;
    assign _1301 = _1298 ? _1295 : _1299;
    assign _5 = _1301;
    always @(posedge _405) begin
        if (_403)
            _1436 <= _1438;
        else
            _1436 <= _5;
    end
    assign _1440 = _1436 < _1439;
    assign _1441 = _1421 & _1440;
    assign _1442 = _1441 ? _1436 : _1439;
    assign _1433 = _89[23:12];
    assign _1443 = _1433 < _1442;
    assign _1444 = _1443 ? _1433 : _1442;
    assign _1431 = 8'b00000000;
    assign _1432 = _1416 == _1431;
    assign _1445 = _1432 ? _1442 : _1444;
    assign _1429 = 8'b11111111;
    assign _1428 = _1426[7:0];
    assign _1423 = 2'b10;
    assign _1422 = 2'b01;
    assign _1411 = _1407 == _1410;
    assign _1403 = _1399 & _1402;
    assign _1412 = _1403 & _1411;
    assign _6 = _1412;
    always @(posedge _405) begin
        if (_403)
            _1421 <= _1274;
        else
            _1421 <= _6;
    end
    assign _1424 = _1421 ? _1423 : _1422;
    assign _1418 = 7'b0000000;
    assign _1425 = { _1418,
                     _1424 };
    assign _1416 = _89[31:24];
    assign _1417 = { gnd,
                     _1416 };
    assign _1426 = _1417 + _1425;
    assign _1427 = _1426[8:8];
    assign _1430 = _1427 ? _1429 : _1428;
    assign _1453 = { _1430,
                     _1445,
                     _1452 };
    assign _8 = host_cov_wdata;
    assign _1454 = _1415 ? _1453 : _8;
    assign _1467 = _1415 | f_host_cov_we;
    assign _1465 = ~ f_sweeping;
    assign _1460 = ~ _1402;
    assign _1458 = ~ _1415;
    assign _1457 = _58 & _1456;
    assign _1459 = _1457 & _1458;
    assign _1461 = _1459 & _1460;
    assign f_host_cov_we = _1461 & _1465;
    assign _1469 = ~ f_host_cov_we;
    assign _1468 = ~ _1415;
    assign _1470 = _1468 & _1469;
    assign _12 = _1410;
    always @(posedge _405) begin
        if (_403)
            _1474 <= _1431;
        else
            _1474 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1471 = _1402 ? _1410 : _14;
    assign _1475 = _1415 ? _1474 : _1471;
    assign _17 = host_rec_wdata;
    assign _2244 = _398[7:0];
    assign _2242 = 4'b0000;
    assign _2241 = _2164[3:0];
    assign _2243 = _2241 == _2242;
    assign _2245 = _2243 ? _2169 : _2244;
    assign _2239 = _398[15:8];
    assign _2237 = 4'b0001;
    assign _2236 = _2164[3:0];
    assign _2238 = _2236 == _2237;
    assign _2240 = _2238 ? _2169 : _2239;
    assign _2234 = _398[23:16];
    assign _2232 = 4'b0010;
    assign _2231 = _2164[3:0];
    assign _2233 = _2231 == _2232;
    assign _2235 = _2233 ? _2169 : _2234;
    assign _2229 = _398[31:24];
    assign _2227 = 4'b0011;
    assign _2226 = _2164[3:0];
    assign _2228 = _2226 == _2227;
    assign _2230 = _2228 ? _2169 : _2229;
    assign _2224 = _398[39:32];
    assign _2222 = 4'b0100;
    assign _2221 = _2164[3:0];
    assign _2223 = _2221 == _2222;
    assign _2225 = _2223 ? _2169 : _2224;
    assign _2219 = _398[47:40];
    assign _2217 = 4'b0101;
    assign _2216 = _2164[3:0];
    assign _2218 = _2216 == _2217;
    assign _2220 = _2218 ? _2169 : _2219;
    assign _2214 = _398[55:48];
    assign _2212 = 4'b0110;
    assign _2211 = _2164[3:0];
    assign _2213 = _2211 == _2212;
    assign _2215 = _2213 ? _2169 : _2214;
    assign _2209 = _398[63:56];
    assign _2207 = 4'b0111;
    assign _2206 = _2164[3:0];
    assign _2208 = _2206 == _2207;
    assign _2210 = _2208 ? _2169 : _2209;
    assign _2204 = _398[71:64];
    assign _2202 = 4'b1000;
    assign _2201 = _2164[3:0];
    assign _2203 = _2201 == _2202;
    assign _2205 = _2203 ? _2169 : _2204;
    assign _2199 = _398[79:72];
    assign _2197 = 4'b1001;
    assign _2196 = _2164[3:0];
    assign _2198 = _2196 == _2197;
    assign _2200 = _2198 ? _2169 : _2199;
    assign _2194 = _398[87:80];
    assign _2192 = 4'b1010;
    assign _2191 = _2164[3:0];
    assign _2193 = _2191 == _2192;
    assign _2195 = _2193 ? _2169 : _2194;
    assign _2189 = _398[95:88];
    assign _2187 = 4'b1011;
    assign _2186 = _2164[3:0];
    assign _2188 = _2186 == _2187;
    assign _2190 = _2188 ? _2169 : _2189;
    assign _2184 = _398[103:96];
    assign _2182 = 4'b1100;
    assign _2181 = _2164[3:0];
    assign _2183 = _2181 == _2182;
    assign _2185 = _2183 ? _2169 : _2184;
    assign _2179 = _398[111:104];
    assign _2177 = 4'b1101;
    assign _2176 = _2164[3:0];
    assign _2178 = _2176 == _2177;
    assign _2180 = _2178 ? _2169 : _2179;
    assign _2174 = _398[119:112];
    assign _2172 = 4'b1110;
    assign _2171 = _2164[3:0];
    assign _2173 = _2171 == _2172;
    assign _2175 = _2173 ? _2169 : _2174;
    assign _19 = host_pkt_wdata;
    assign _1493 = _1489 ? _19 : _1492;
    assign _20 = _1493;
    always @(posedge _405) begin
        if (_403)
            _1492 <= _1431;
        else
            _1492 <= _20;
    end
    assign _1833 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _1833;
    always @(posedge _405) begin
        if (_403)
            f_pkt_wd1 <= _1431;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2154 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2154;
    always @(posedge _405) begin
        if (_403)
            f_pkt_wd0 <= _1431;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_1783)
        0:
            _2169 <= f_pkt_wd0;
        1:
            _2169 <= f_pkt_wd1;
        2:
            _2169 <= _1492;
        default:
            _2169 <= _1492;
        endcase
    end
    assign _2168 = _398[127:120];
    assign _2166 = 4'b1111;
    assign _2165 = _2164[3:0];
    assign _2167 = _2165 == _2166;
    assign _2170 = _2167 ? _2169 : _2168;
    assign _2246 = { _2170,
                     _2175,
                     _2180,
                     _2185,
                     _2190,
                     _2195,
                     _2200,
                     _2205,
                     _2210,
                     _2215,
                     _2220,
                     _2225,
                     _2230,
                     _2235,
                     _2240,
                     _2245 };
    assign _2247 = f_store_we ? _17 : _2246;
    assign _2248 = f_store_we | f_rmw_go;
    assign _2302 = f_pkt_g0 | f_pkt_g1;
    assign _2313 = _2302 | f_pkt_gh;
    assign _2249 = f_fetch_rd | f_sweeping;
    assign _2314 = _2249 | _2313;
    assign _2329 = f_beat[1:0];
    assign _2330 = { _1406,
                     _2329 };
    assign _2327 = f_sw_cnt[11:4];
    assign _27 = host_rec_waddr;
    assign _2322 = _2321[11:4];
    assign _2323 = f_store_we ? _27 : _2322;
    assign _2328 = f_sweeping ? _2327 : _2323;
    assign _2331 = f_fetch_rd ? _2330 : _2328;
    assign _2332 = { _1791,
                     _2112 };
    assign _2359 = _2335 ? _2358 : _2338;
    assign _31 = _2359;
    always @(posedge _405) begin
        if (_403)
            _2338 <= _1431;
        else
            _2338 <= _31;
    end
    assign _2396 = 3'b001;
    assign _2397 = _2395 ? _2396 : _2386;
    assign _2384 = 3'b100;
    assign _2383 = 3'b010;
    assign _2385 = f_lane0_out ? _2384 : _2383;
    assign _2386 = _2379 ? _2385 : _2382;
    assign _2398 = _2014 ? _2397 : _2386;
    assign _2400 = _2364 ? _1282 : _2398;
    assign _2402 = _2362 ? _1282 : _2400;
    assign _34 = _2402;
    always @(posedge _405) begin
        if (_403)
            _2382 <= _1282;
        else
            _2382 <= _34;
    end
    assign _2447 = { _818,
                     _821,
                     _824,
                     _827,
                     gnd,
                     _2382 };
    assign _2440 = _2438 ? _2396 : _2429;
    assign _2428 = f_lane1_out ? _2384 : _2383;
    assign _2429 = _2422 ? _2428 : _2425;
    assign _2441 = _1677 ? _2440 : _2429;
    assign _2443 = _2407 ? _1282 : _2441;
    assign _2445 = _2405 ? _1282 : _2443;
    assign _35 = _2445;
    always @(posedge _405) begin
        if (_403)
            _2425 <= _1282;
        else
            _2425 <= _35;
    end
    assign _2446 = { _832,
                     _835,
                     _838,
                     _841,
                     gnd,
                     _2425 };
    assign _2448 = { _2446,
                     _2447 };
    assign _2476 = 8'b00000001;
    assign _2477 = _2471 + _2476;
    assign _2473 = _2471 == _1429;
    assign _2474 = ~ _2473;
    assign _2465 = ~ _2053;
    assign _2462 = _2088 == _1282;
    assign _2463 = ~ _2462;
    assign _2459 = _1835 | _818;
    assign _2456 = ~ _2055;
    assign _2457 = _2362 & _2456;
    assign _2458 = _2457 & _376;
    assign _2460 = _2458 & _2459;
    assign _2464 = _2460 & _2463;
    assign _2466 = _2464 & _2465;
    assign _2455 = _2451 & _2454;
    assign _2467 = _2455 | _2466;
    assign _2468 = _2467 | _72;
    assign _2475 = _2468 & _2474;
    assign _2478 = _2475 ? _2477 : _2471;
    assign _2480 = _42 ? _1431 : _2478;
    assign _37 = _2480;
    always @(posedge _405) begin
        if (_403)
            _2471 <= _1431;
        else
            _2471 <= _37;
    end
    assign _2516 = _2510 + _2476;
    assign _2512 = _2510 == _1429;
    assign _2513 = ~ _2512;
    assign _2504 = ~ _1716;
    assign _2501 = _1751 == _1282;
    assign _2502 = ~ _2501;
    assign _2498 = _1495 | _832;
    assign _2495 = ~ _1718;
    assign _2496 = _2405 & _2495;
    assign _2497 = _2496 & _322;
    assign _2499 = _2497 & _2498;
    assign _2503 = _2499 & _2502;
    assign _2505 = _2503 & _2504;
    assign _2454 = _380 ? _2453 : _795;
    assign _2493 = _2490 & _2454;
    assign _2494 = _2492 | _2493;
    assign _2506 = _2494 | _2505;
    assign _2507 = _2506 | _71;
    assign _2514 = _2507 & _2513;
    assign _2517 = _2514 ? _2516 : _2510;
    assign _2519 = _42 ? _1431 : _2517;
    assign _38 = _2519;
    always @(posedge _405) begin
        if (_403)
            _2510 <= _1431;
        else
            _2510 <= _38;
    end
    assign _2559 = _2553 + _2476;
    assign _2555 = _2553 == _1429;
    assign _2556 = ~ _2555;
    assign _2549 = _2546 & _795;
    assign _2550 = _2548 | _2549;
    assign _2557 = _2550 & _2556;
    assign _2560 = _2557 ? _2559 : _2553;
    assign _2562 = _42 ? _1431 : _2560;
    assign _39 = _2562;
    always @(posedge _405) begin
        if (_403)
            _2553 <= _1431;
        else
            _2553 <= _39;
    end
    assign _2574 = _2568 + _2476;
    assign _2570 = _2568 == _1429;
    assign _2571 = ~ _2570;
    assign _2572 = _2565 & _2571;
    assign _2575 = _2572 ? _2574 : _2568;
    assign _2577 = _42 ? _1431 : _2575;
    assign _40 = _2577;
    always @(posedge _405) begin
        if (_403)
            _2568 <= _1431;
        else
            _2568 <= _40;
    end
    assign _2590 = _2584 + _2476;
    assign _2586 = _2584 == _1429;
    assign _2587 = ~ _2586;
    assign _2588 = _2581 & _2587;
    assign _2591 = _2588 ? _2590 : _2584;
    assign _42 = host_drop_clear;
    assign _2593 = _42 ? _1431 : _2591;
    assign _43 = _2593;
    always @(posedge _405) begin
        if (_403)
            _2584 <= _1431;
        else
            _2584 <= _43;
    end
    assign _2594 = { _2584,
                     _2568,
                     _2553,
                     _2510,
                     _2471 };
    assign _2645 = 1'b1;
    assign _2607 = f_act_en & _2606;
    assign _2641 = _2607 & _2640;
    assign _2646 = _2641 ? _2645 : _2644;
    assign _2648 = _60 ? _1274 : _2646;
    assign _45 = _2648;
    always @(posedge _405) begin
        if (_403)
            _2644 <= _1274;
        else
            _2644 <= _45;
    end
    assign _2652 = { _2285,
                     _2259 };
    assign _2713 = _2709 ? _2701 : _2712;
    assign _2715 = _60 ? _1282 : _2713;
    assign _50 = _2715;
    always @(posedge _405) begin
        if (_403)
            _2712 <= _1282;
        else
            _2712 <= _50;
    end
    assign _2708 = ~ _2707;
    assign _2698 = _2655 ? _2396 : _2383;
    assign _2694 = 3'b011;
    assign _2695 = _2668 ? _2694 : _2384;
    assign _2699 = _2663 ? _2698 : _2695;
    assign _2690 = 3'b101;
    assign _2689 = 3'b110;
    assign _2691 = _2682 ? _2690 : _2689;
    assign _2688 = 3'b111;
    assign _2692 = _2684 ? _2691 : _2688;
    assign _2700 = _2678 ? _2699 : _2692;
    assign _2683 = _180 & _380;
    assign _2679 = _305 | _58;
    assign _2680 = _2679 | _56;
    assign _2681 = _2680 | _256;
    assign _2682 = f_sweeping & _2681;
    assign _2684 = _2682 | _2683;
    assign _2685 = _2684 | _1485;
    assign _2674 = f_image_valid & _2673;
    assign _2675 = ~ _2674;
    assign _2676 = _419 & _2675;
    assign _2666 = _53[1:1];
    assign _2667 = _2666 & _2285;
    assign _53 = host_lane_we;
    assign _2664 = _53[0:0];
    assign _2665 = _2664 & _2259;
    assign _2668 = _2665 | _2667;
    assign _2677 = _2668 | _2676;
    assign _54 = _1402;
    always @(posedge _405) begin
        if (_403)
            _1415 <= _1274;
        else
            _1415 <= _54;
    end
    assign _2660 = _1402 | _1415;
    assign _2659 = _58 & _1456;
    assign _2661 = _2659 & _2660;
    assign _2657 = ~ _1456;
    assign _56 = host_cov_re;
    assign _58 = host_cov_we;
    assign _2656 = _58 | _56;
    assign _2658 = _2656 & _2657;
    assign _2662 = _2658 | _2661;
    assign _2654 = ~ _1456;
    assign _2653 = _305 | _302;
    assign _2655 = _2653 & _2654;
    assign _2663 = _2655 | _2662;
    assign _2678 = _2663 | _2677;
    assign _2686 = _2678 | _2685;
    assign _2701 = _2686 ? _2700 : _1282;
    assign _2703 = _2701 == _1282;
    assign _2704 = ~ _2703;
    assign _2709 = _2704 & _2708;
    assign _2717 = _2709 ? _2645 : _2707;
    assign _60 = host_err_clear;
    assign _2719 = _60 ? _1274 : _2717;
    assign _61 = _2719;
    always @(posedge _405) begin
        if (_403)
            _2707 <= _1274;
        else
            _2707 <= _61;
    end
    assign _63 = _1407;
    always @(posedge _405) begin
        if (_403)
            _1410 <= _1431;
        else
            _1410 <= _63;
    end
    assign _1407 = { _1406,
                     f_winner };
    assign _2579 = _1407 == _1410;
    assign _2580 = ~ _2579;
    assign _2720 = ~ _1402;
    assign _2721 = _1399 & _2720;
    assign _64 = _2721;
    always @(posedge _405) begin
        if (_403)
            _1402 <= _1274;
        else
            _1402 <= _64;
    end
    assign _66 = host_cover_en;
    assign _1399 = _1398 & _66;
    assign _2578 = _1399 & _1402;
    assign _2581 = _2578 & _2580;
    assign _2728 = _2581 ? _2645 : _2726;
    assign _2730 = _2723 ? _1274 : _2728;
    assign _67 = _2730;
    always @(posedge _405) begin
        if (_403)
            _2726 <= _1274;
        else
            _2726 <= _67;
    end
    assign _2565 = _111 & _2564;
    assign _2735 = _2565 ? _2645 : _2733;
    assign _2737 = _2723 ? _1274 : _2735;
    assign _69 = _2737;
    always @(posedge _405) begin
        if (_403)
            _2733 <= _1274;
        else
            _2733 <= _69;
    end
    assign _2738 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2738;
    assign _71 = f_pkt_drop1;
    assign _2740 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2740;
    assign _72 = f_pkt_drop0;
    assign _2747 = _72 | _71;
    assign _2745 = _381 & _2453;
    assign _2547 = ~ _2546;
    assign _2540 = _2522 & f_eng_push;
    assign _2548 = _2540 & _2547;
    assign _2491 = ~ _2490;
    assign _2487 = _2483 & _2486;
    assign _2492 = _2487 & _2491;
    assign _2742 = _2492 | _2548;
    assign _73 = _2742;
    assign _2743 = f_rx_push & _795;
    assign _2744 = _2743 | _73;
    assign _2746 = _2744 | _2745;
    assign _2748 = _2746 | _2747;
    assign _2753 = _2748 ? _2645 : _2751;
    assign _2755 = _2723 ? _1274 : _2753;
    assign _74 = _2755;
    always @(posedge _405) begin
        if (_403)
            _2751 <= _1274;
        else
            _2751 <= _74;
    end
    assign _2759 = _534[61:61];
    assign _2760 = f_entry_now & _2759;
    assign _2765 = _2760 ? _2645 : _2763;
    assign _78 = host_irq_ack;
    assign _2767 = _78 ? _1274 : _2765;
    assign _2769 = _2723 ? _1274 : _2767;
    assign _79 = _2769;
    always @(posedge _405) begin
        if (_403)
            _2763 <= _1274;
        else
            _2763 <= _79;
    end
    assign _2798 = f_policy == _2797;
    assign _2800 = _2798 ? _2645 : _2758;
    assign _2796 = f_policy == _3597;
    assign _2802 = _2796 ? _2645 : _2800;
    assign _2803 = f_viol_now ? _2802 : _2758;
    assign _2804 = _1398 ? _2758 : _2803;
    assign _2771 = _427 == _1423;
    assign _2805 = _2771 ? _2804 : _2758;
    assign _2807 = _2723 ? _1274 : _2805;
    assign _80 = _2807;
    always @(posedge _405) begin
        if (_403)
            _2758 <= _1274;
        else
            _2758 <= _80;
    end
    assign _2822 = ~ _2821;
    assign _82 = host_tx_wm;
    assign _2815 = { gnd,
                     _82 };
    assign _2816 = _2815 < _382;
    assign _2817 = ~ _2816;
    assign _84 = host_tx_wm_en;
    assign _2818 = _84 & _2817;
    assign _2810 = 5'b00001;
    assign _2808 = 5'b00000;
    assign _86 = host_rx_wm;
    assign _2809 = _86 == _2808;
    assign _2811 = _2809 ? _2810 : _86;
    assign _2812 = { gnd,
                     _2811 };
    assign _2813 = _178 < _2812;
    assign _2814 = ~ _2813;
    assign _2819 = _2814 | _2818;
    assign _2823 = _2819 | _2822;
    assign _2824 = _2823 | _2758;
    assign _2825 = _2824 | _2763;
    assign _89 = ram_cov_rdata;
    assign _2828 = 32'b00000000000000000000000000000000;
    assign _2826 = ~ f_sweeping;
    assign _2827 = _1456 & _2826;
    assign _2829 = _2827 ? _89 : _2828;
    assign _3379 = _2834 == _2688;
    assign _3380 = _2831 & _3379;
    assign _3377 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _405) begin
        if (_403)
            _3381 <= _3377;
        else
            if (_3380)
                _3381 <= _110;
    end
    assign _3373 = _2834 == _2689;
    assign _3374 = _2831 & _3373;
    always @(posedge _405) begin
        if (_403)
            _3375 <= _3377;
        else
            if (_3374)
                _3375 <= _110;
    end
    assign _3367 = _2834 == _2690;
    assign _3368 = _2831 & _3367;
    always @(posedge _405) begin
        if (_403)
            _3369 <= _3377;
        else
            if (_3368)
                _3369 <= _110;
    end
    assign _3361 = _2834 == _2384;
    assign _3362 = _2831 & _3361;
    always @(posedge _405) begin
        if (_403)
            _3363 <= _3377;
        else
            if (_3362)
                _3363 <= _110;
    end
    assign _3355 = _2834 == _2694;
    assign _3356 = _2831 & _3355;
    always @(posedge _405) begin
        if (_403)
            _3357 <= _3377;
        else
            if (_3356)
                _3357 <= _110;
    end
    assign _3349 = _2834 == _2383;
    assign _3350 = _2831 & _3349;
    always @(posedge _405) begin
        if (_403)
            _3351 <= _3377;
        else
            if (_3350)
                _3351 <= _110;
    end
    assign _3343 = _2834 == _2396;
    assign _3344 = _2831 & _3343;
    always @(posedge _405) begin
        if (_403)
            _3345 <= _3377;
        else
            if (_3344)
                _3345 <= _110;
    end
    assign _2836 = _2834 + _2396;
    assign _2837 = _2831 ? _2836 : _2834;
    assign _92 = _2837;
    always @(posedge _405) begin
        if (_403)
            _2834 <= _1282;
        else
            _2834 <= _92;
    end
    assign _3337 = _2834 == _1282;
    assign _3338 = _2831 & _3337;
    assign _3304 = _3195 - _3300;
    assign _2845 = 29'b11111111111111111111111111111;
    assign _2844 = 29'b00000000000000000000000000000;
    assign _2847 = 29'b00000000000000000000000000001;
    assign _2848 = ts_hi_m1 + _2847;
    assign _2841 = ts_reg[2:0];
    assign _2843 = _2841 == _2688;
    assign _2849 = _2843 ? _2848 : ts_hi_m1;
    assign _93 = _2849;
    always @(posedge _405) begin
        if (_403)
            ts_hi_m1 <= _2845;
        else
            ts_hi_m1 <= _93;
    end
    assign _3302 = ts_reg[31:3];
    assign _2867 = _2854 + _2396;
    assign _2863 = _2854 == _2688;
    assign _2864 = ~ _2863;
    assign _2861 = _896[0:0];
    assign _2865 = _2861 & _2864;
    assign _2868 = _2865 ? _2867 : _2854;
    assign _2858 = _896[0:0];
    assign _2859 = ~ _2858;
    assign _2856 = f_changed[0:0];
    assign _2855 = f_chg_now[0:0];
    assign _2857 = _2855 & _2856;
    assign _2860 = _2857 & _2859;
    assign _2870 = _2860 ? _2396 : _2868;
    assign _2851 = _427 == _1422;
    assign _2871 = _2851 ? _2870 : _2854;
    assign _94 = _2871;
    always @(posedge _405) begin
        if (_403)
            _2854 <= _1282;
        else
            _2854 <= _94;
    end
    assign _3293 = _896[0:0];
    assign _3295 = _3293 ? _2854 : _1282;
    assign _2888 = _2875 + _2396;
    assign _2884 = _2875 == _2688;
    assign _2885 = ~ _2884;
    assign _2882 = _896[1:1];
    assign _2886 = _2882 & _2885;
    assign _2889 = _2886 ? _2888 : _2875;
    assign _2879 = _896[1:1];
    assign _2880 = ~ _2879;
    assign _2877 = f_changed[1:1];
    assign _2876 = f_chg_now[1:1];
    assign _2878 = _2876 & _2877;
    assign _2881 = _2878 & _2880;
    assign _2891 = _2881 ? _2396 : _2889;
    assign _2872 = _427 == _1422;
    assign _2892 = _2872 ? _2891 : _2875;
    assign _95 = _2892;
    always @(posedge _405) begin
        if (_403)
            _2875 <= _1282;
        else
            _2875 <= _95;
    end
    assign _3290 = _896[1:1];
    assign _3292 = _3290 ? _2875 : _1282;
    assign _3296 = _3252 ? _3295 : _3292;
    assign _2909 = _2896 + _2396;
    assign _2905 = _2896 == _2688;
    assign _2906 = ~ _2905;
    assign _2903 = _896[2:2];
    assign _2907 = _2903 & _2906;
    assign _2910 = _2907 ? _2909 : _2896;
    assign _2900 = _896[2:2];
    assign _2901 = ~ _2900;
    assign _2898 = f_changed[2:2];
    assign _2897 = f_chg_now[2:2];
    assign _2899 = _2897 & _2898;
    assign _2902 = _2899 & _2901;
    assign _2912 = _2902 ? _2396 : _2910;
    assign _2893 = _427 == _1422;
    assign _2913 = _2893 ? _2912 : _2896;
    assign _96 = _2913;
    always @(posedge _405) begin
        if (_403)
            _2896 <= _1282;
        else
            _2896 <= _96;
    end
    assign _3286 = _896[2:2];
    assign _3288 = _3286 ? _2896 : _1282;
    assign _2930 = _2917 + _2396;
    assign _2926 = _2917 == _2688;
    assign _2927 = ~ _2926;
    assign _2924 = _896[3:3];
    assign _2928 = _2924 & _2927;
    assign _2931 = _2928 ? _2930 : _2917;
    assign _2921 = _896[3:3];
    assign _2922 = ~ _2921;
    assign _2919 = f_changed[3:3];
    assign _2918 = f_chg_now[3:3];
    assign _2920 = _2918 & _2919;
    assign _2923 = _2920 & _2922;
    assign _2933 = _2923 ? _2396 : _2931;
    assign _2914 = _427 == _1422;
    assign _2934 = _2914 ? _2933 : _2917;
    assign _97 = _2934;
    always @(posedge _405) begin
        if (_403)
            _2917 <= _1282;
        else
            _2917 <= _97;
    end
    assign _3283 = _896[3:3];
    assign _3285 = _3283 ? _2917 : _1282;
    assign _3289 = _3255 ? _3288 : _3285;
    assign _3297 = _3254 ? _3296 : _3289;
    assign _2951 = _2938 + _2396;
    assign _2947 = _2938 == _2688;
    assign _2948 = ~ _2947;
    assign _2945 = _896[4:4];
    assign _2949 = _2945 & _2948;
    assign _2952 = _2949 ? _2951 : _2938;
    assign _2942 = _896[4:4];
    assign _2943 = ~ _2942;
    assign _2940 = f_changed[4:4];
    assign _2939 = f_chg_now[4:4];
    assign _2941 = _2939 & _2940;
    assign _2944 = _2941 & _2943;
    assign _2954 = _2944 ? _2396 : _2952;
    assign _2935 = _427 == _1422;
    assign _2955 = _2935 ? _2954 : _2938;
    assign _98 = _2955;
    always @(posedge _405) begin
        if (_403)
            _2938 <= _1282;
        else
            _2938 <= _98;
    end
    assign _3278 = _896[4:4];
    assign _3280 = _3278 ? _2938 : _1282;
    assign _2972 = _2959 + _2396;
    assign _2968 = _2959 == _2688;
    assign _2969 = ~ _2968;
    assign _2966 = _896[5:5];
    assign _2970 = _2966 & _2969;
    assign _2973 = _2970 ? _2972 : _2959;
    assign _2963 = _896[5:5];
    assign _2964 = ~ _2963;
    assign _2961 = f_changed[5:5];
    assign _2960 = f_chg_now[5:5];
    assign _2962 = _2960 & _2961;
    assign _2965 = _2962 & _2964;
    assign _2975 = _2965 ? _2396 : _2973;
    assign _2956 = _427 == _1422;
    assign _2976 = _2956 ? _2975 : _2959;
    assign _99 = _2976;
    always @(posedge _405) begin
        if (_403)
            _2959 <= _1282;
        else
            _2959 <= _99;
    end
    assign _3275 = _896[5:5];
    assign _3277 = _3275 ? _2959 : _1282;
    assign _3281 = _3259 ? _3280 : _3277;
    assign _2993 = _2980 + _2396;
    assign _2989 = _2980 == _2688;
    assign _2990 = ~ _2989;
    assign _2987 = _896[6:6];
    assign _2991 = _2987 & _2990;
    assign _2994 = _2991 ? _2993 : _2980;
    assign _2984 = _896[6:6];
    assign _2985 = ~ _2984;
    assign _2982 = f_changed[6:6];
    assign _2981 = f_chg_now[6:6];
    assign _2983 = _2981 & _2982;
    assign _2986 = _2983 & _2985;
    assign _2996 = _2986 ? _2396 : _2994;
    assign _2977 = _427 == _1422;
    assign _2997 = _2977 ? _2996 : _2980;
    assign _100 = _2997;
    always @(posedge _405) begin
        if (_403)
            _2980 <= _1282;
        else
            _2980 <= _100;
    end
    assign _3271 = _896[6:6];
    assign _3273 = _3271 ? _2980 : _1282;
    assign _3014 = _3001 + _2396;
    assign _3010 = _3001 == _2688;
    assign _3011 = ~ _3010;
    assign _3008 = _896[7:7];
    assign _3012 = _3008 & _3011;
    assign _3015 = _3012 ? _3014 : _3001;
    assign _3005 = _896[7:7];
    assign _3006 = ~ _3005;
    assign _3003 = f_changed[7:7];
    assign _3002 = f_chg_now[7:7];
    assign _3004 = _3002 & _3003;
    assign _3007 = _3004 & _3006;
    assign _3017 = _3007 ? _2396 : _3015;
    assign _2998 = _427 == _1422;
    assign _3018 = _2998 ? _3017 : _3001;
    assign _101 = _3018;
    always @(posedge _405) begin
        if (_403)
            _3001 <= _1282;
        else
            _3001 <= _101;
    end
    assign _3268 = _896[7:7];
    assign _3270 = _3268 ? _3001 : _1282;
    assign _3274 = _3262 ? _3273 : _3270;
    assign _3282 = _3261 ? _3281 : _3274;
    assign _3298 = _3258 ? _3297 : _3282;
    assign _3263 = _925[7:7];
    assign _3262 = _925[6:6];
    assign _3264 = _3262 | _3263;
    assign _3260 = _925[5:5];
    assign _3259 = _925[4:4];
    assign _3261 = _3259 | _3260;
    assign _3265 = _3261 | _3264;
    assign _3256 = _925[3:3];
    assign _3255 = _925[2:2];
    assign _3257 = _3255 | _3256;
    assign _3253 = _925[1:1];
    assign _3252 = _925[0:0];
    assign _3254 = _3252 | _3253;
    assign _3258 = _3254 | _3257;
    assign _3266 = _3258 | _3265;
    assign _3299 = _3266 ? _3298 : _1282;
    assign _3036 = _3023 + _2396;
    assign _3032 = _3023 == _2688;
    assign _3033 = ~ _3032;
    assign _3030 = f_changed[0:0];
    assign _3034 = _3030 & _3033;
    assign _3037 = _3034 ? _3036 : _3023;
    assign _3027 = f_changed[0:0];
    assign _3028 = ~ _3027;
    assign _3026 = f_chg_now[0:0];
    assign _3029 = _3026 & _3028;
    assign _3039 = _3029 ? _2396 : _3037;
    assign _3020 = _427 == _1423;
    assign _3025 = _3020 ? _1282 : _3023;
    assign _3019 = _427 == _1422;
    assign _3040 = _3019 ? _3039 : _3025;
    assign _102 = _3040;
    always @(posedge _405) begin
        if (_403)
            _3023 <= _1282;
        else
            _3023 <= _102;
    end
    assign _3241 = f_watch[0:0];
    assign _3240 = f_changed[0:0];
    assign _3242 = _3240 & _3241;
    assign _3244 = _3242 ? _3023 : _1282;
    assign _3058 = _3045 + _2396;
    assign _3054 = _3045 == _2688;
    assign _3055 = ~ _3054;
    assign _3052 = f_changed[1:1];
    assign _3056 = _3052 & _3055;
    assign _3059 = _3056 ? _3058 : _3045;
    assign _3049 = f_changed[1:1];
    assign _3050 = ~ _3049;
    assign _3048 = f_chg_now[1:1];
    assign _3051 = _3048 & _3050;
    assign _3061 = _3051 ? _2396 : _3059;
    assign _3042 = _427 == _1423;
    assign _3047 = _3042 ? _1282 : _3045;
    assign _3041 = _427 == _1422;
    assign _3062 = _3041 ? _3061 : _3047;
    assign _103 = _3062;
    always @(posedge _405) begin
        if (_403)
            _3045 <= _1282;
        else
            _3045 <= _103;
    end
    assign _3236 = f_watch[1:1];
    assign _3235 = f_changed[1:1];
    assign _3237 = _3235 & _3236;
    assign _3239 = _3237 ? _3045 : _1282;
    assign _3245 = _3239 < _3244;
    assign _3246 = _3245 ? _3244 : _3239;
    assign _3080 = _3067 + _2396;
    assign _3076 = _3067 == _2688;
    assign _3077 = ~ _3076;
    assign _3074 = f_changed[2:2];
    assign _3078 = _3074 & _3077;
    assign _3081 = _3078 ? _3080 : _3067;
    assign _3071 = f_changed[2:2];
    assign _3072 = ~ _3071;
    assign _3070 = f_chg_now[2:2];
    assign _3073 = _3070 & _3072;
    assign _3083 = _3073 ? _2396 : _3081;
    assign _3064 = _427 == _1423;
    assign _3069 = _3064 ? _1282 : _3067;
    assign _3063 = _427 == _1422;
    assign _3084 = _3063 ? _3083 : _3069;
    assign _104 = _3084;
    always @(posedge _405) begin
        if (_403)
            _3067 <= _1282;
        else
            _3067 <= _104;
    end
    assign _3229 = f_watch[2:2];
    assign _3228 = f_changed[2:2];
    assign _3230 = _3228 & _3229;
    assign _3232 = _3230 ? _3067 : _1282;
    assign _3102 = _3089 + _2396;
    assign _3098 = _3089 == _2688;
    assign _3099 = ~ _3098;
    assign _3096 = f_changed[3:3];
    assign _3100 = _3096 & _3099;
    assign _3103 = _3100 ? _3102 : _3089;
    assign _3093 = f_changed[3:3];
    assign _3094 = ~ _3093;
    assign _3092 = f_chg_now[3:3];
    assign _3095 = _3092 & _3094;
    assign _3105 = _3095 ? _2396 : _3103;
    assign _3086 = _427 == _1423;
    assign _3091 = _3086 ? _1282 : _3089;
    assign _3085 = _427 == _1422;
    assign _3106 = _3085 ? _3105 : _3091;
    assign _105 = _3106;
    always @(posedge _405) begin
        if (_403)
            _3089 <= _1282;
        else
            _3089 <= _105;
    end
    assign _3224 = f_watch[3:3];
    assign _3223 = f_changed[3:3];
    assign _3225 = _3223 & _3224;
    assign _3227 = _3225 ? _3089 : _1282;
    assign _3233 = _3227 < _3232;
    assign _3234 = _3233 ? _3232 : _3227;
    assign _3247 = _3234 < _3246;
    assign _3248 = _3247 ? _3246 : _3234;
    assign _3124 = _3111 + _2396;
    assign _3120 = _3111 == _2688;
    assign _3121 = ~ _3120;
    assign _3118 = f_changed[4:4];
    assign _3122 = _3118 & _3121;
    assign _3125 = _3122 ? _3124 : _3111;
    assign _3115 = f_changed[4:4];
    assign _3116 = ~ _3115;
    assign _3114 = f_chg_now[4:4];
    assign _3117 = _3114 & _3116;
    assign _3127 = _3117 ? _2396 : _3125;
    assign _3108 = _427 == _1423;
    assign _3113 = _3108 ? _1282 : _3111;
    assign _3107 = _427 == _1422;
    assign _3128 = _3107 ? _3127 : _3113;
    assign _106 = _3128;
    always @(posedge _405) begin
        if (_403)
            _3111 <= _1282;
        else
            _3111 <= _106;
    end
    assign _3215 = f_watch[4:4];
    assign _3214 = f_changed[4:4];
    assign _3216 = _3214 & _3215;
    assign _3218 = _3216 ? _3111 : _1282;
    assign _3146 = _3133 + _2396;
    assign _3142 = _3133 == _2688;
    assign _3143 = ~ _3142;
    assign _3140 = f_changed[5:5];
    assign _3144 = _3140 & _3143;
    assign _3147 = _3144 ? _3146 : _3133;
    assign _3137 = f_changed[5:5];
    assign _3138 = ~ _3137;
    assign _3136 = f_chg_now[5:5];
    assign _3139 = _3136 & _3138;
    assign _3149 = _3139 ? _2396 : _3147;
    assign _3130 = _427 == _1423;
    assign _3135 = _3130 ? _1282 : _3133;
    assign _3129 = _427 == _1422;
    assign _3150 = _3129 ? _3149 : _3135;
    assign _107 = _3150;
    always @(posedge _405) begin
        if (_403)
            _3133 <= _1282;
        else
            _3133 <= _107;
    end
    assign _3210 = f_watch[5:5];
    assign _3209 = f_changed[5:5];
    assign _3211 = _3209 & _3210;
    assign _3213 = _3211 ? _3133 : _1282;
    assign _3219 = _3213 < _3218;
    assign _3220 = _3219 ? _3218 : _3213;
    assign _3168 = _3155 + _2396;
    assign _3164 = _3155 == _2688;
    assign _3165 = ~ _3164;
    assign _3162 = f_changed[6:6];
    assign _3166 = _3162 & _3165;
    assign _3169 = _3166 ? _3168 : _3155;
    assign _3159 = f_changed[6:6];
    assign _3160 = ~ _3159;
    assign _3158 = f_chg_now[6:6];
    assign _3161 = _3158 & _3160;
    assign _3171 = _3161 ? _2396 : _3169;
    assign _3152 = _427 == _1423;
    assign _3157 = _3152 ? _1282 : _3155;
    assign _3151 = _427 == _1422;
    assign _3172 = _3151 ? _3171 : _3157;
    assign _108 = _3172;
    always @(posedge _405) begin
        if (_403)
            _3155 <= _1282;
        else
            _3155 <= _108;
    end
    assign _3203 = f_watch[6:6];
    assign _3202 = f_changed[6:6];
    assign _3204 = _3202 & _3203;
    assign _3206 = _3204 ? _3155 : _1282;
    assign _3190 = _3177 + _2396;
    assign _3186 = _3177 == _2688;
    assign _3187 = ~ _3186;
    assign _3184 = f_changed[7:7];
    assign _3188 = _3184 & _3187;
    assign _3191 = _3188 ? _3190 : _3177;
    assign _3181 = f_changed[7:7];
    assign _3182 = ~ _3181;
    assign _3180 = f_chg_now[7:7];
    assign _3183 = _3180 & _3182;
    assign _3193 = _3183 ? _2396 : _3191;
    assign _3174 = _427 == _1423;
    assign _3179 = _3174 ? _1282 : _3177;
    assign _3173 = _427 == _1422;
    assign _3194 = _3173 ? _3193 : _3179;
    assign _109 = _3194;
    always @(posedge _405) begin
        if (_403)
            _3177 <= _1282;
        else
            _3177 <= _109;
    end
    assign _3198 = f_watch[7:7];
    assign _3197 = f_changed[7:7];
    assign _3199 = _3197 & _3198;
    assign _3201 = _3199 ? _3177 : _1282;
    assign _3207 = _3201 < _3206;
    assign _3208 = _3207 ? _3206 : _3201;
    assign _3221 = _3208 < _3220;
    assign _3222 = _3221 ? _3220 : _3208;
    assign _3249 = _3222 < _3248;
    assign _3250 = _3249 ? _3248 : _3222;
    assign _3251 = f_unexp_now ? _3250 : _1282;
    assign _3300 = f_amb_now ? _3299 : _3251;
    assign _3195 = ts_reg[2:0];
    assign _3301 = _3195 < _3300;
    assign _3303 = _3301 ? ts_hi_m1 : _3302;
    assign _3305 = { _3303,
                     _3304 };
    assign _3309 = { _3305,
                     _1406,
                     _3308,
                     _450 };
    always @(posedge _405) begin
        if (_403)
            _3312 <= _3377;
        else
            _3312 <= _3309;
    end
    assign _110 = _3312;
    always @(posedge _405) begin
        if (_403)
            _3339 <= _3377;
        else
            if (_3338)
                _3339 <= _110;
    end
    assign _3332 = _3330 + _2396;
    assign _3322 = _112 + _2237;
    assign _3320 = _112 - _2237;
    assign _3323 = _2831 ? _3322 : _3320;
    assign _2564 = _112 == _2202;
    assign _2830 = ~ _2564;
    always @(posedge _405) begin
        if (_403)
            _3315 <= _1274;
        else
            _3315 <= f_viol_now;
    end
    assign _111 = _3315;
    assign _2831 = _111 & _2830;
    assign _3318 = _2831 ^ _3317;
    assign _3324 = _3318 ? _3323 : _112;
    always @(posedge _405) begin
        if (_403)
            _3327 <= _2242;
        else
            _3327 <= _3324;
    end
    assign _112 = _3327;
    assign _2821 = _112 == _2242;
    assign _3316 = ~ _2821;
    assign _114 = host_vlog_pop;
    assign _3317 = _114 & _3316;
    assign _3333 = _3317 ? _3332 : _3330;
    assign _115 = _3333;
    always @(posedge _405) begin
        if (_403)
            _3330 <= _1282;
        else
            _3330 <= _115;
    end
    always @* begin
        case (_3330)
        0:
            _3382 <= _3339;
        1:
            _3382 <= _3345;
        2:
            _3382 <= _3351;
        3:
            _3382 <= _3357;
        4:
            _3382 <= _3363;
        5:
            _3382 <= _3369;
        6:
            _3382 <= _3375;
        default:
            _3382 <= _3381;
        endcase
    end
    assign _3589 = 5'b11111;
    assign _3590 = _3389 == _3589;
    assign _3591 = _3386 & _3590;
    always @(posedge _405) begin
        if (_403)
            _3592 <= _1431;
        else
            if (_3591)
                _3592 <= _209;
    end
    assign _3583 = 5'b11110;
    assign _3584 = _3389 == _3583;
    assign _3585 = _3386 & _3584;
    always @(posedge _405) begin
        if (_403)
            _3586 <= _1431;
        else
            if (_3585)
                _3586 <= _209;
    end
    assign _3577 = 5'b11101;
    assign _3578 = _3389 == _3577;
    assign _3579 = _3386 & _3578;
    always @(posedge _405) begin
        if (_403)
            _3580 <= _1431;
        else
            if (_3579)
                _3580 <= _209;
    end
    assign _3571 = 5'b11100;
    assign _3572 = _3389 == _3571;
    assign _3573 = _3386 & _3572;
    always @(posedge _405) begin
        if (_403)
            _3574 <= _1431;
        else
            if (_3573)
                _3574 <= _209;
    end
    assign _3565 = 5'b11011;
    assign _3566 = _3389 == _3565;
    assign _3567 = _3386 & _3566;
    always @(posedge _405) begin
        if (_403)
            _3568 <= _1431;
        else
            if (_3567)
                _3568 <= _209;
    end
    assign _3559 = 5'b11010;
    assign _3560 = _3389 == _3559;
    assign _3561 = _3386 & _3560;
    always @(posedge _405) begin
        if (_403)
            _3562 <= _1431;
        else
            if (_3561)
                _3562 <= _209;
    end
    assign _3553 = 5'b11001;
    assign _3554 = _3389 == _3553;
    assign _3555 = _3386 & _3554;
    always @(posedge _405) begin
        if (_403)
            _3556 <= _1431;
        else
            if (_3555)
                _3556 <= _209;
    end
    assign _3547 = 5'b11000;
    assign _3548 = _3389 == _3547;
    assign _3549 = _3386 & _3548;
    always @(posedge _405) begin
        if (_403)
            _3550 <= _1431;
        else
            if (_3549)
                _3550 <= _209;
    end
    assign _3541 = 5'b10111;
    assign _3542 = _3389 == _3541;
    assign _3543 = _3386 & _3542;
    always @(posedge _405) begin
        if (_403)
            _3544 <= _1431;
        else
            if (_3543)
                _3544 <= _209;
    end
    assign _3535 = 5'b10110;
    assign _3536 = _3389 == _3535;
    assign _3537 = _3386 & _3536;
    always @(posedge _405) begin
        if (_403)
            _3538 <= _1431;
        else
            if (_3537)
                _3538 <= _209;
    end
    assign _3529 = 5'b10101;
    assign _3530 = _3389 == _3529;
    assign _3531 = _3386 & _3530;
    always @(posedge _405) begin
        if (_403)
            _3532 <= _1431;
        else
            if (_3531)
                _3532 <= _209;
    end
    assign _3523 = 5'b10100;
    assign _3524 = _3389 == _3523;
    assign _3525 = _3386 & _3524;
    always @(posedge _405) begin
        if (_403)
            _3526 <= _1431;
        else
            if (_3525)
                _3526 <= _209;
    end
    assign _3517 = 5'b10011;
    assign _3518 = _3389 == _3517;
    assign _3519 = _3386 & _3518;
    always @(posedge _405) begin
        if (_403)
            _3520 <= _1431;
        else
            if (_3519)
                _3520 <= _209;
    end
    assign _3511 = 5'b10010;
    assign _3512 = _3389 == _3511;
    assign _3513 = _3386 & _3512;
    always @(posedge _405) begin
        if (_403)
            _3514 <= _1431;
        else
            if (_3513)
                _3514 <= _209;
    end
    assign _3505 = 5'b10001;
    assign _3506 = _3389 == _3505;
    assign _3507 = _3386 & _3506;
    always @(posedge _405) begin
        if (_403)
            _3508 <= _1431;
        else
            if (_3507)
                _3508 <= _209;
    end
    assign _3499 = 5'b10000;
    assign _3500 = _3389 == _3499;
    assign _3501 = _3386 & _3500;
    always @(posedge _405) begin
        if (_403)
            _3502 <= _1431;
        else
            if (_3501)
                _3502 <= _209;
    end
    assign _3493 = 5'b01111;
    assign _3494 = _3389 == _3493;
    assign _3495 = _3386 & _3494;
    always @(posedge _405) begin
        if (_403)
            _3496 <= _1431;
        else
            if (_3495)
                _3496 <= _209;
    end
    assign _3487 = 5'b01110;
    assign _3488 = _3389 == _3487;
    assign _3489 = _3386 & _3488;
    always @(posedge _405) begin
        if (_403)
            _3490 <= _1431;
        else
            if (_3489)
                _3490 <= _209;
    end
    assign _3481 = 5'b01101;
    assign _3482 = _3389 == _3481;
    assign _3483 = _3386 & _3482;
    always @(posedge _405) begin
        if (_403)
            _3484 <= _1431;
        else
            if (_3483)
                _3484 <= _209;
    end
    assign _3475 = 5'b01100;
    assign _3476 = _3389 == _3475;
    assign _3477 = _3386 & _3476;
    always @(posedge _405) begin
        if (_403)
            _3478 <= _1431;
        else
            if (_3477)
                _3478 <= _209;
    end
    assign _3469 = 5'b01011;
    assign _3470 = _3389 == _3469;
    assign _3471 = _3386 & _3470;
    always @(posedge _405) begin
        if (_403)
            _3472 <= _1431;
        else
            if (_3471)
                _3472 <= _209;
    end
    assign _3463 = 5'b01010;
    assign _3464 = _3389 == _3463;
    assign _3465 = _3386 & _3464;
    always @(posedge _405) begin
        if (_403)
            _3466 <= _1431;
        else
            if (_3465)
                _3466 <= _209;
    end
    assign _3457 = 5'b01001;
    assign _3458 = _3389 == _3457;
    assign _3459 = _3386 & _3458;
    always @(posedge _405) begin
        if (_403)
            _3460 <= _1431;
        else
            if (_3459)
                _3460 <= _209;
    end
    assign _3451 = 5'b01000;
    assign _3452 = _3389 == _3451;
    assign _3453 = _3386 & _3452;
    always @(posedge _405) begin
        if (_403)
            _3454 <= _1431;
        else
            if (_3453)
                _3454 <= _209;
    end
    assign _3445 = 5'b00111;
    assign _3446 = _3389 == _3445;
    assign _3447 = _3386 & _3446;
    always @(posedge _405) begin
        if (_403)
            _3448 <= _1431;
        else
            if (_3447)
                _3448 <= _209;
    end
    assign _3439 = 5'b00110;
    assign _3440 = _3389 == _3439;
    assign _3441 = _3386 & _3440;
    always @(posedge _405) begin
        if (_403)
            _3442 <= _1431;
        else
            if (_3441)
                _3442 <= _209;
    end
    assign _3433 = 5'b00101;
    assign _3434 = _3389 == _3433;
    assign _3435 = _3386 & _3434;
    always @(posedge _405) begin
        if (_403)
            _3436 <= _1431;
        else
            if (_3435)
                _3436 <= _209;
    end
    assign _3427 = 5'b00100;
    assign _3428 = _3389 == _3427;
    assign _3429 = _3386 & _3428;
    always @(posedge _405) begin
        if (_403)
            _3430 <= _1431;
        else
            if (_3429)
                _3430 <= _209;
    end
    assign _3421 = 5'b00011;
    assign _3422 = _3389 == _3421;
    assign _3423 = _3386 & _3422;
    always @(posedge _405) begin
        if (_403)
            _3424 <= _1431;
        else
            if (_3423)
                _3424 <= _209;
    end
    assign _3415 = 5'b00010;
    assign _3416 = _3389 == _3415;
    assign _3417 = _3386 & _3416;
    always @(posedge _405) begin
        if (_403)
            _3418 <= _1431;
        else
            if (_3417)
                _3418 <= _209;
    end
    assign _3410 = _3389 == _2810;
    assign _3411 = _3386 & _3410;
    always @(posedge _405) begin
        if (_403)
            _3412 <= _1431;
        else
            if (_3411)
                _3412 <= _209;
    end
    assign _3391 = _3389 + _2810;
    assign _3392 = _3386 ? _3391 : _3389;
    assign _118 = _3392;
    always @(posedge _405) begin
        if (_403)
            _3389 <= _2808;
        else
            _3389 <= _118;
    end
    assign _3404 = _3389 == _2808;
    assign _3405 = _3386 & _3404;
    always @(posedge _405) begin
        if (_403)
            _3406 <= _1431;
        else
            if (_3405)
                _3406 <= _209;
    end
    assign _3399 = _3397 + _2810;
    assign _3400 = _3394 ? _3399 : _3397;
    assign _119 = _3400;
    always @(posedge _405) begin
        if (_403)
            _3397 <= _2808;
        else
            _3397 <= _119;
    end
    always @* begin
        case (_3397)
        0:
            _3593 <= _3406;
        1:
            _3593 <= _3412;
        2:
            _3593 <= _3418;
        3:
            _3593 <= _3424;
        4:
            _3593 <= _3430;
        5:
            _3593 <= _3436;
        6:
            _3593 <= _3442;
        7:
            _3593 <= _3448;
        8:
            _3593 <= _3454;
        9:
            _3593 <= _3460;
        10:
            _3593 <= _3466;
        11:
            _3593 <= _3472;
        12:
            _3593 <= _3478;
        13:
            _3593 <= _3484;
        14:
            _3593 <= _3490;
        15:
            _3593 <= _3496;
        16:
            _3593 <= _3502;
        17:
            _3593 <= _3508;
        18:
            _3593 <= _3514;
        19:
            _3593 <= _3520;
        20:
            _3593 <= _3526;
        21:
            _3593 <= _3532;
        22:
            _3593 <= _3538;
        23:
            _3593 <= _3544;
        24:
            _3593 <= _3550;
        25:
            _3593 <= _3556;
        26:
            _3593 <= _3562;
        27:
            _3593 <= _3568;
        28:
            _3593 <= _3574;
        29:
            _3593 <= _3580;
        30:
            _3593 <= _3586;
        default:
            _3593 <= _3592;
        endcase
    end
    assign _3594 = 32'b00000000000000000000000000000001;
    assign _3595 = ts_reg + _3594;
    assign _123 = _3595;
    always @(posedge _405) begin
        if (_403)
            ts_reg <= _2828;
        else
            ts_reg <= _123;
    end
    assign _3597 = 2'b00;
    assign _3306 = { _2785,
                     f_unexp_now };
    assign _3308 = f_amb_now ? _3597 : _3306;
    always @(posedge _405) begin
        if (_403)
            _3598 <= _3597;
        else
            _3598 <= _3308;
    end
    always @(posedge _405) begin
        if (_403)
            _3601 <= _1274;
        else
            _3601 <= f_viol_now;
    end
    always @(posedge _405) begin
        if (_403)
            _3604 <= _3597;
        else
            _3604 <= f_winner;
    end
    always @(posedge _405) begin
        if (_403)
            _3607 <= _1274;
        else
            _3607 <= _1398;
    end
    assign _3608 = _534[60:60];
    assign _3609 = f_in_eval & _3608;
    assign _3610 = ~ _1456;
    assign _3751 = _136 & _3750;
    assign _3752 = ~ _3751;
    assign _3632 = _534[23:16];
    assign _3630 = _919[86:79];
    assign _3629 = _913[86:79];
    assign _3628 = _907[86:79];
    assign _3627 = _443[86:79];
    always @* begin
        case (f_winner)
        0:
            _3631 <= _3627;
        1:
            _3631 <= _3628;
        2:
            _3631 <= _3629;
        default:
            _3631 <= _3630;
        endcase
    end
    assign _3633 = f_entry_now ? _3632 : _3631;
    assign _3634 = _3633 & _3624;
    assign _3625 = ~ _3624;
    assign _3626 = f_poe & _3625;
    assign _3635 = _3626 | _3634;
    assign _3669 = _3635 | _3668;
    assign _3670 = _3614 ? _3669 : f_poe;
    assign _3672 = _412 ? _1431 : _3670;
    assign _3674 = _2723 ? _1431 : _3672;
    assign _133 = _3674;
    always @(posedge _405) begin
        if (_403)
            f_poe <= _1431;
        else
            f_poe <= _133;
    end
    assign _3753 = f_poe & _3752;
    assign _136 = host_open_drain;
    assign _5578 = ~ _136;
    assign _3748 = f_lane1_out & _3742;
    assign _3747 = ~ f_lane1_out;
    assign _3745 = ~ f_lane0_out;
    assign _3746 = _3745 & _3742;
    assign _3744 = f_lane0_out & _3742;
    assign _3743 = ~ f_lane0_out;
    assign _3742 = f_pout[0:0];
    assign _3741 = _422[2:0];
    always @* begin
        case (_3741)
        0:
            _3749 <= _3742;
        1:
            _3749 <= f_lane0_out;
        2:
            _3749 <= _3743;
        3:
            _3749 <= _3744;
        4:
            _3749 <= _3746;
        5:
            _3749 <= f_lane1_out;
        6:
            _3749 <= _3747;
        default:
            _3749 <= _3748;
        endcase
    end
    assign _3739 = f_lane1_out & _3733;
    assign _3738 = ~ f_lane1_out;
    assign _3736 = ~ f_lane0_out;
    assign _3737 = _3736 & _3733;
    assign _3735 = f_lane0_out & _3733;
    assign _3734 = ~ f_lane0_out;
    assign _3733 = f_pout[1:1];
    assign _3732 = _422[5:3];
    always @* begin
        case (_3732)
        0:
            _3740 <= _3733;
        1:
            _3740 <= f_lane0_out;
        2:
            _3740 <= _3734;
        3:
            _3740 <= _3735;
        4:
            _3740 <= _3737;
        5:
            _3740 <= f_lane1_out;
        6:
            _3740 <= _3738;
        default:
            _3740 <= _3739;
        endcase
    end
    assign _3730 = f_lane1_out & _3724;
    assign _3729 = ~ f_lane1_out;
    assign _3727 = ~ f_lane0_out;
    assign _3728 = _3727 & _3724;
    assign _3726 = f_lane0_out & _3724;
    assign _3725 = ~ f_lane0_out;
    assign _3724 = f_pout[2:2];
    assign _3723 = _422[8:6];
    always @* begin
        case (_3723)
        0:
            _3731 <= _3724;
        1:
            _3731 <= f_lane0_out;
        2:
            _3731 <= _3725;
        3:
            _3731 <= _3726;
        4:
            _3731 <= _3728;
        5:
            _3731 <= f_lane1_out;
        6:
            _3731 <= _3729;
        default:
            _3731 <= _3730;
        endcase
    end
    assign _3721 = f_lane1_out & _3715;
    assign _3720 = ~ f_lane1_out;
    assign _3718 = ~ f_lane0_out;
    assign _3719 = _3718 & _3715;
    assign _3717 = f_lane0_out & _3715;
    assign _3716 = ~ f_lane0_out;
    assign _3715 = f_pout[3:3];
    assign _3714 = _422[11:9];
    always @* begin
        case (_3714)
        0:
            _3722 <= _3715;
        1:
            _3722 <= f_lane0_out;
        2:
            _3722 <= _3716;
        3:
            _3722 <= _3717;
        4:
            _3722 <= _3719;
        5:
            _3722 <= f_lane1_out;
        6:
            _3722 <= _3720;
        default:
            _3722 <= _3721;
        endcase
    end
    assign _3712 = f_lane1_out & _3706;
    assign _3711 = ~ f_lane1_out;
    assign _3709 = ~ f_lane0_out;
    assign _3710 = _3709 & _3706;
    assign _3708 = f_lane0_out & _3706;
    assign _3707 = ~ f_lane0_out;
    assign _3706 = f_pout[4:4];
    assign _3705 = _422[14:12];
    always @* begin
        case (_3705)
        0:
            _3713 <= _3706;
        1:
            _3713 <= f_lane0_out;
        2:
            _3713 <= _3707;
        3:
            _3713 <= _3708;
        4:
            _3713 <= _3710;
        5:
            _3713 <= f_lane1_out;
        6:
            _3713 <= _3711;
        default:
            _3713 <= _3712;
        endcase
    end
    assign _3703 = f_lane1_out & _3697;
    assign _3702 = ~ f_lane1_out;
    assign _3700 = ~ f_lane0_out;
    assign _3701 = _3700 & _3697;
    assign _3699 = f_lane0_out & _3697;
    assign _3698 = ~ f_lane0_out;
    assign _3697 = f_pout[5:5];
    assign _3696 = _422[17:15];
    always @* begin
        case (_3696)
        0:
            _3704 <= _3697;
        1:
            _3704 <= f_lane0_out;
        2:
            _3704 <= _3698;
        3:
            _3704 <= _3699;
        4:
            _3704 <= _3701;
        5:
            _3704 <= f_lane1_out;
        6:
            _3704 <= _3702;
        default:
            _3704 <= _3703;
        endcase
    end
    assign _3694 = f_lane1_out & _3688;
    assign _3693 = ~ f_lane1_out;
    assign _3691 = ~ f_lane0_out;
    assign _3692 = _3691 & _3688;
    assign _3690 = f_lane0_out & _3688;
    assign _3689 = ~ f_lane0_out;
    assign _3688 = f_pout[6:6];
    assign _3687 = _422[20:18];
    always @* begin
        case (_3687)
        0:
            _3695 <= _3688;
        1:
            _3695 <= f_lane0_out;
        2:
            _3695 <= _3689;
        3:
            _3695 <= _3690;
        4:
            _3695 <= _3692;
        5:
            _3695 <= f_lane1_out;
        6:
            _3695 <= _3693;
        default:
            _3695 <= _3694;
        endcase
    end
    assign _3685 = f_lane1_out & _3679;
    assign _3684 = ~ f_lane1_out;
    assign _3682 = ~ f_lane0_out;
    assign _3683 = _3682 & _3679;
    assign _3681 = f_lane0_out & _3679;
    assign _3680 = ~ f_lane0_out;
    assign _5570 = { _5568,
                     _5567 };
    assign _5567 = _786[0:0];
    assign _5568 = { _5567,
                     _5567 };
    assign _5569 = { _5568,
                     _5568 };
    assign _5571 = { _5569,
                     _5570 };
    assign _5572 = { _5571,
                     _5567 };
    assign _5573 = _5572 & _3668;
    assign _3666 = _3662 & _3660;
    assign _3665 = _3662 & _3658;
    assign _3664 = _3662 & _3655;
    assign _3662 = ~ _3649;
    assign _3663 = _3662 & _3652;
    assign _3660 = _3657 & _3654;
    assign _3661 = _3649 & _3660;
    assign _3657 = ~ _3650;
    assign _3658 = _3657 & _3651;
    assign _3659 = _3649 & _3658;
    assign _3654 = ~ _3651;
    assign _3655 = _3650 & _3654;
    assign _3656 = _3649 & _3655;
    assign _3651 = _3648[0:0];
    assign _3650 = _3648[1:1];
    assign _3652 = _3650 & _3651;
    assign _3649 = _3648[2:2];
    assign _3653 = _3649 & _3652;
    assign _3667 = { _3653,
                     _3656,
                     _3659,
                     _3661,
                     _3663,
                     _3664,
                     _3665,
                     _3666 };
    assign _3636 = ~ f_entry_now;
    assign _3642 = _3636 & _3641;
    assign _3668 = _3642 ? _3667 : _1431;
    assign _5565 = ~ _3668;
    assign _5561 = _534[15:8];
    assign _5559 = _919[78:71];
    assign _5558 = _913[78:71];
    assign _5557 = _907[78:71];
    assign _5556 = _443[78:71];
    always @* begin
        case (f_winner)
        0:
            _5560 <= _5556;
        1:
            _5560 <= _5557;
        2:
            _5560 <= _5558;
        default:
            _5560 <= _5559;
        endcase
    end
    assign _5562 = f_entry_now ? _5561 : _5560;
    assign _5563 = _5562 & _3624;
    assign _3623 = _534[7:0];
    assign _3621 = _919[70:63];
    assign _3620 = _913[70:63];
    assign _3619 = _907[70:63];
    assign _3618 = _443[70:63];
    always @* begin
        case (f_winner)
        0:
            _3622 <= _3618;
        1:
            _3622 <= _3619;
        2:
            _3622 <= _3620;
        default:
            _3622 <= _3621;
        endcase
    end
    assign _3624 = f_entry_now ? _3623 : _3622;
    assign _5554 = ~ _3624;
    assign _5555 = f_pout & _5554;
    assign _5564 = _5555 | _5563;
    assign _5566 = _5564 & _5565;
    assign _5574 = _5566 | _5573;
    assign _3612 = _848 == _3597;
    assign _3613 = _3612 | _850;
    assign _3614 = f_act_en & _3613;
    assign _5575 = _3614 ? _5574 : f_pout;
    assign _2671 = { gnd,
                     _146 };
    assign _2672 = _2671 < _1479;
    assign _2669 = { gnd,
                     _144 };
    assign _2670 = _2669 < _1479;
    assign _2673 = _2670 & _2672;
    assign _138 = host_crc_expect;
    assign _5547 = 32'b11111111111111111111111111111111;
    assign _3865 = 32'b11101101101110001000001100100000;
    assign _3863 = _3857[31:1];
    assign _3864 = { _1274,
                     _3863 };
    assign _3866 = _3864 ^ _3865;
    assign _3860 = _3857[31:1];
    assign _3861 = { _1274,
                     _3860 };
    assign _3853 = _3847[31:1];
    assign _3854 = { _1274,
                     _3853 };
    assign _3856 = _3854 ^ _3865;
    assign _3850 = _3847[31:1];
    assign _3851 = { _1274,
                     _3850 };
    assign _3843 = _3837[31:1];
    assign _3844 = { _1274,
                     _3843 };
    assign _3846 = _3844 ^ _3865;
    assign _3840 = _3837[31:1];
    assign _3841 = { _1274,
                     _3840 };
    assign _3833 = _3827[31:1];
    assign _3834 = { _1274,
                     _3833 };
    assign _3836 = _3834 ^ _3865;
    assign _3830 = _3827[31:1];
    assign _3831 = { _1274,
                     _3830 };
    assign _3823 = _3817[31:1];
    assign _3824 = { _1274,
                     _3823 };
    assign _3826 = _3824 ^ _3865;
    assign _3820 = _3817[31:1];
    assign _3821 = { _1274,
                     _3820 };
    assign _3813 = _3807[31:1];
    assign _3814 = { _1274,
                     _3813 };
    assign _3816 = _3814 ^ _3865;
    assign _3810 = _3807[31:1];
    assign _3811 = { _1274,
                     _3810 };
    assign _3803 = _3797[31:1];
    assign _3804 = { _1274,
                     _3803 };
    assign _3806 = _3804 ^ _3865;
    assign _3800 = _3797[31:1];
    assign _3801 = { _1274,
                     _3800 };
    assign _3793 = _3787[31:1];
    assign _3794 = { _1274,
                     _3793 };
    assign _3796 = _3794 ^ _3865;
    assign _3790 = _3787[31:1];
    assign _3791 = { _1274,
                     _3790 };
    assign _3784 = _398[127:120];
    assign _3783 = _398[119:112];
    assign _3782 = _398[111:104];
    assign _3781 = _398[103:96];
    assign _3780 = _398[95:88];
    assign _3779 = _398[87:80];
    assign _3778 = _398[79:72];
    assign _3777 = _398[71:64];
    assign _3776 = _398[63:56];
    assign _3775 = _398[55:48];
    assign _3774 = _398[47:40];
    assign _3773 = _398[39:32];
    assign _3772 = _398[31:24];
    assign _3771 = _398[23:16];
    assign _3770 = _398[15:8];
    assign _3769 = _398[7:0];
    assign _3766 = 13'b0000000000001;
    assign _3767 = f_sw_cnt - _3766;
    assign _3768 = _3767[3:0];
    always @* begin
        case (_3768)
        0:
            _3785 <= _3769;
        1:
            _3785 <= _3770;
        2:
            _3785 <= _3771;
        3:
            _3785 <= _3772;
        4:
            _3785 <= _3773;
        5:
            _3785 <= _3774;
        6:
            _3785 <= _3775;
        7:
            _3785 <= _3776;
        8:
            _3785 <= _3777;
        9:
            _3785 <= _3778;
        10:
            _3785 <= _3779;
        11:
            _3785 <= _3780;
        12:
            _3785 <= _3781;
        13:
            _3785 <= _3782;
        14:
            _3785 <= _3783;
        default:
            _3785 <= _3784;
        endcase
    end
    assign _3765 = 24'b000000000000000000000000;
    assign _3786 = { _3765,
                     _3785 };
    assign _3763 = f_sw_cnt == _1289;
    assign _3764 = ~ _3763;
    assign _3868 = _3764 ? _3867 : _3761;
    assign _3761 = _3756 ? _5547 : _3759;
    assign _3869 = f_sweeping ? _3868 : _3761;
    assign _139 = _3869;
    always @(posedge _405) begin
        if (_403)
            _3759 <= _5547;
        else
            _3759 <= _139;
    end
    assign _3787 = _3759 ^ _3786;
    assign _3788 = _3787[0:0];
    assign _3797 = _3788 ? _3796 : _3791;
    assign _3798 = _3797[0:0];
    assign _3807 = _3798 ? _3806 : _3801;
    assign _3808 = _3807[0:0];
    assign _3817 = _3808 ? _3816 : _3811;
    assign _3818 = _3817[0:0];
    assign _3827 = _3818 ? _3826 : _3821;
    assign _3828 = _3827[0:0];
    assign _3837 = _3828 ? _3836 : _3831;
    assign _3838 = _3837[0:0];
    assign _3847 = _3838 ? _3846 : _3841;
    assign _3848 = _3847[0:0];
    assign _3857 = _3848 ? _3856 : _3851;
    assign _3858 = _3857[0:0];
    assign _3867 = _3858 ? _3866 : _3861;
    assign _5548 = _3867 ^ _5547;
    assign f_sw_match = _5548 == _138;
    assign _5550 = f_sw_last ? f_sw_match : _5546;
    assign _5552 = _5534 ? _1274 : _5550;
    assign _5541 = f_store_we | _142;
    assign _5542 = _5541 | f_spec_we;
    assign _5544 = _5542 ? _1274 : f_image_valid;
    assign _5546 = _3756 ? _1274 : _5544;
    assign _3873 = f_sw_cnt + _3766;
    assign _3871 = _3756 ? _1289 : f_sw_cnt;
    assign _3874 = f_sweeping ? _3873 : _3871;
    assign _140 = _3874;
    always @(posedge _405) begin
        if (_403)
            f_sw_cnt <= _1289;
        else
            f_sw_cnt <= _140;
    end
    assign f_sw_last = f_sw_cnt == _1481;
    assign _5537 = f_sw_last ? _1274 : _5530;
    assign _142 = host_crc_expect_we;
    assign _5531 = _419 | _305;
    assign _5532 = _5531 | _142;
    assign _5533 = _5532 | f_spec_we;
    assign _5534 = f_sweeping & _5533;
    assign _5539 = _5534 ? _1274 : _5537;
    assign _3755 = ~ f_sweeping;
    assign _5523 = f_entry_now ? _1423 : _427;
    assign _5519 = _3890 ? _1422 : _427;
    assign _2797 = 2'b11;
    assign _5510 = f_policy == _2797;
    assign _5512 = _5510 ? _3597 : _427;
    assign _5509 = f_policy == _1423;
    assign _5514 = _5509 ? _1422 : _5512;
    assign _5508 = f_policy == _3597;
    assign _5516 = _5508 ? _3597 : _5514;
    assign _5517 = f_viol_now ? _5516 : _427;
    assign _1393 = f_chgmask3 & f_multi_eff;
    assign _1395 = _1393 == _1431;
    assign _1386 = _1346 == _1271;
    assign _1381 = 16'b0000000000000000;
    assign _1382 = _1346 == _1381;
    assign _1383 = _1382 & _1363;
    assign _1380 = _1322 == _1342;
    assign _1384 = _1380 | _1383;
    assign _1387 = _1321 ? _1386 : _1384;
    assign _1377 = _877[3:0];
    assign _1379 = _1377 == _2242;
    assign _1388 = _1379 | _1387;
    assign _1375 = _1346 == _1271;
    assign _1371 = _1346 == _1381;
    assign _1372 = _1371 & _1363;
    assign _1369 = _1322 == _1342;
    assign _1373 = _1369 | _1372;
    assign _1376 = _1321 ? _1375 : _1373;
    assign _1367 = _1333 == _1271;
    assign _1362 = { _1289,
                     _1261 };
    assign _1363 = _1319 < _1362;
    assign _1360 = _1333 == _1381;
    assign _1364 = _1360 & _1363;
    assign _1358 = _1322 == _1330;
    assign _1365 = _1358 | _1364;
    assign _1368 = _1321 ? _1367 : _1365;
    assign _1357 = _919[104:103];
    always @* begin
        case (_1357)
        0:
            _1389 <= vdd;
        1:
            _1389 <= _1368;
        2:
            _1389 <= _1376;
        default:
            _1389 <= _1388;
        endcase
    end
    assign _1356 = ~ _850;
    assign _1390 = _1356 | _1389;
    assign _1353 = _919[62:62];
    assign _1351 = _919[61:58];
    always @* begin
        case (_1351)
        0:
            _1352 <= vdd;
        1:
            _1352 <= _783;
        2:
            _1352 <= _787;
        3:
            _1352 <= _791;
        4:
            _1352 <= _793;
        5:
            _1352 <= _795;
        6:
            _1352 <= f_flag6;
        7:
            _1352 <= _813;
        8:
            _1352 <= _818;
        9:
            _1352 <= _821;
        10:
            _1352 <= _824;
        11:
            _1352 <= _827;
        12:
            _1352 <= _832;
        13:
            _1352 <= _835;
        14:
            _1352 <= _838;
        default:
            _1352 <= _841;
        endcase
    end
    assign _1354 = _1352 ^ _1353;
    assign _1346 = _919[57:42];
    assign _1348 = _1346 == _1271;
    assign _1341 = 17'b00000000000000000;
    assign _1337 = _1219[57:42];
    assign _1338 = { gnd,
                     _1337 };
    assign _1339 = _1338 + _1326;
    always @(posedge _405) begin
        if (_403)
            _1342 <= _1341;
        else
            _1342 <= _1339;
    end
    assign _1343 = _1342 < _1322;
    assign _1344 = ~ _1343;
    assign _1333 = _919[41:26];
    assign _1335 = _1333 == _1381;
    assign _1325 = 14'b00000000000000;
    assign _1326 = { _1325,
                     _1258 };
    assign _1323 = _1219[41:26];
    assign _1324 = { gnd,
                     _1323 };
    assign _1327 = _1324 + _1326;
    always @(posedge _405) begin
        if (_403)
            _1330 <= _1341;
        else
            _1330 <= _1327;
    end
    assign _1322 = { gnd,
                     _1319 };
    assign _1331 = _1322 < _1330;
    assign _1332 = ~ _1331;
    assign _1336 = _1332 | _1335;
    assign _1345 = _1336 & _1344;
    assign _1264 = _919[25:24];
    always @* begin
        case (_1264)
        0:
            _1319 <= f_clk0;
        1:
            _1319 <= _481;
        2:
            _1319 <= _484;
        default:
            _1319 <= _484;
        endcase
    end
    assign _1321 = _1319 == _1271;
    assign _1349 = _1321 ? _1348 : _1345;
    assign _1313 = f_changed_all & f_chgmask3;
    assign _1315 = _1313 == _1431;
    assign _1316 = ~ _1315;
    assign _1312 = f_chgmask3 == _1431;
    assign _1317 = _1312 | _1316;
    assign _1306 = _919[7:0];
    assign _1304 = _919[15:8];
    assign _1305 = _450 ^ _1304;
    assign _1307 = _1305 & _1306;
    assign _1309 = _1307 == _1431;
    assign _1310 = f_valid3 & _1309;
    assign _1318 = _1310 & _1317;
    assign _1350 = _1318 & _1349;
    assign _1355 = _1350 & _1354;
    assign _1391 = _1355 & _1390;
    assign _1392 = f_in_eval & _1391;
    assign _1396 = _1392 & _1395;
    assign f_fire3 = _1396 & _934;
    assign _899 = f_chgmask0 & f_multi_eff;
    assign _901 = _899 == _1431;
    assign _887 = _773 == _1271;
    assign _883 = _773 == _1381;
    assign _884 = _883 & _861;
    assign _881 = _489 == _769;
    assign _885 = _881 | _884;
    assign _888 = _487 ? _887 : _885;
    assign _878 = _877[3:0];
    assign _880 = _878 == _2242;
    assign _889 = _880 | _888;
    assign _873 = _773 == _1271;
    assign _869 = _773 == _1381;
    assign _870 = _869 & _861;
    assign _867 = _489 == _769;
    assign _871 = _867 | _870;
    assign _874 = _487 ? _873 : _871;
    assign _865 = _760 == _1271;
    assign _860 = { _1289,
                    _859 };
    assign _861 = _485 < _860;
    assign _855 = _760 == _1381;
    assign _862 = _855 & _861;
    assign _853 = _489 == _757;
    assign _863 = _853 | _862;
    assign _866 = _487 ? _865 : _863;
    assign _852 = _443[104:103];
    always @* begin
        case (_852)
        0:
            _890 <= vdd;
        1:
            _890 <= _866;
        2:
            _890 <= _874;
        default:
            _890 <= _889;
        endcase
    end
    assign _851 = ~ _850;
    assign _891 = _851 | _890;
    assign _843 = _443[62:62];
    assign _778 = _443[61:58];
    always @* begin
        case (_778)
        0:
            _842 <= vdd;
        1:
            _842 <= _783;
        2:
            _842 <= _787;
        3:
            _842 <= _791;
        4:
            _842 <= _793;
        5:
            _842 <= _795;
        6:
            _842 <= f_flag6;
        7:
            _842 <= _813;
        8:
            _842 <= _818;
        9:
            _842 <= _821;
        10:
            _842 <= _824;
        11:
            _842 <= _827;
        12:
            _842 <= _832;
        13:
            _842 <= _835;
        14:
            _842 <= _838;
        default:
            _842 <= _841;
        endcase
    end
    assign _844 = _842 ^ _843;
    assign _773 = _443[57:42];
    assign _775 = _773 == _1271;
    assign _764 = _512[57:42];
    assign _765 = { gnd,
                    _764 };
    assign _766 = _765 + _753;
    always @(posedge _405) begin
        if (_403)
            _769 <= _1341;
        else
            _769 <= _766;
    end
    assign _770 = _769 < _489;
    assign _771 = ~ _770;
    assign _760 = _443[41:26];
    assign _762 = _760 == _1381;
    assign _753 = { _1325,
                    _752 };
    assign _513 = _512[41:26];
    assign _514 = { gnd,
                    _513 };
    assign _754 = _514 + _753;
    always @(posedge _405) begin
        if (_403)
            _757 <= _1341;
        else
            _757 <= _754;
    end
    assign _489 = { gnd,
                    _485 };
    assign _758 = _489 < _757;
    assign _759 = ~ _758;
    assign _763 = _759 | _762;
    assign _772 = _763 & _771;
    assign _475 = _443[25:24];
    always @* begin
        case (_475)
        0:
            _485 <= f_clk0;
        1:
            _485 <= _481;
        2:
            _485 <= _484;
        default:
            _485 <= _484;
        endcase
    end
    assign _487 = _485 == _1271;
    assign _776 = _487 ? _775 : _772;
    assign _469 = f_changed_all & f_chgmask0;
    assign _471 = _469 == _1431;
    assign _472 = ~ _471;
    assign _460 = f_chgmask0 == _1431;
    assign _473 = _460 | _472;
    assign _453 = _443[7:0];
    assign _451 = _443[15:8];
    assign _452 = _450 ^ _451;
    assign _454 = _452 & _453;
    assign _456 = _454 == _1431;
    assign _431 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5493 = f_beat + _2396;
    assign _1405 = 6'b000000;
    assign _144 = host_start_loc;
    assign _3891 = _3890 ? _3888 : _1406;
    assign _146 = host_recover_loc;
    assign _3878 = _2723 ? _146 : _3877;
    assign _147 = _3878;
    always @(posedge _405) begin
        if (_403)
            _3877 <= _1405;
        else
            _3877 <= _147;
    end
    assign _3881 = f_policy == _1423;
    assign _3882 = _3881 ? _3877 : _1406;
    assign _3883 = f_viol_now ? _3882 : _1406;
    assign _3892 = _1398 ? _3891 : _3883;
    assign _3879 = _427 == _1423;
    assign _3893 = _3879 ? _3892 : _1406;
    assign _3894 = _2723 ? _144 : _3893;
    assign _148 = _3894;
    always @(posedge _405) begin
        if (_403)
            _1406 <= _1405;
        else
            _1406 <= _148;
    end
    assign _3887 = _919[110:105];
    assign _3886 = _913[110:105];
    assign _3885 = _907[110:105];
    assign _3884 = _443[110:105];
    always @* begin
        case (f_winner)
        0:
            _3888 <= _3884;
        1:
            _3888 <= _3885;
        2:
            _3888 <= _3886;
        default:
            _3888 <= _3887;
        endcase
    end
    assign _3889 = _3888 == _1406;
    assign _3890 = ~ _3889;
    assign _5489 = _3890 ? _1282 : f_beat;
    assign _5484 = f_policy == _1423;
    assign _5486 = _5484 ? _1282 : f_beat;
    assign _2788 = f_changed_all & f_watch;
    assign _2790 = _2788 == _1431;
    assign _2791 = ~ _2790;
    assign _2786 = ~ _1398;
    assign _2787 = f_in_eval & _2786;
    assign f_unexp_now = _2787 & _2791;
    assign _3898 = ~ f_amb_now;
    assign _3899 = _2785 & _3898;
    assign _3901 = _3899 ? _2645 : _3897;
    assign _3902 = _1398 ? _3897 : _3901;
    assign _3897 = f_act_en ? _1274 : _2783;
    assign _3895 = _427 == _1423;
    assign _3903 = _3895 ? _3902 : _3897;
    assign _149 = _3903;
    always @(posedge _405) begin
        if (_403)
            _2783 <= _1274;
        else
            _2783 <= _149;
    end
    assign _2784 = ~ _2783;
    assign _5478 = { _1289,
                     _5383 };
    assign _5474 = 16'b0000000000000001;
    assign _5475 = f_clk0 + _5474;
    assign _5471 = f_clk0 == _1271;
    assign _5472 = ~ _5471;
    assign _5473 = f_tick & _5472;
    assign _5476 = _5473 ? _5475 : f_clk0;
    assign _5369 = _534[26:24];
    assign _5367 = _919[93:91];
    assign _5366 = _913[93:91];
    assign _5365 = _907[93:91];
    assign _5364 = _443[93:91];
    assign _1207 = f_chgmask2 & f_multi_eff;
    assign _1209 = _1207 == _1431;
    assign _1200 = _1157 == _1271;
    assign _1196 = _1157 == _1381;
    assign _1197 = _1196 & _1177;
    assign _1194 = _1093 == _1153;
    assign _1198 = _1194 | _1197;
    assign _1201 = _1092 ? _1200 : _1198;
    assign _1191 = _877[3:0];
    assign _1193 = _1191 == _2242;
    assign _1202 = _1193 | _1201;
    assign _1189 = _1157 == _1271;
    assign _1185 = _1157 == _1381;
    assign _1186 = _1185 & _1177;
    assign _1183 = _1093 == _1153;
    assign _1187 = _1183 | _1186;
    assign _1190 = _1092 ? _1189 : _1187;
    assign _1181 = _1144 == _1271;
    assign _1176 = { _1289,
                     _1175 };
    assign _1177 = _1090 < _1176;
    assign _1171 = _1144 == _1381;
    assign _1178 = _1171 & _1177;
    assign _1169 = _1093 == _1141;
    assign _1179 = _1169 | _1178;
    assign _1182 = _1092 ? _1181 : _1179;
    assign _1168 = _913[104:103];
    always @* begin
        case (_1168)
        0:
            _1203 <= vdd;
        1:
            _1203 <= _1182;
        2:
            _1203 <= _1190;
        default:
            _1203 <= _1202;
        endcase
    end
    assign _1167 = ~ _850;
    assign _1204 = _1167 | _1203;
    assign _1164 = _913[62:62];
    assign _1162 = _913[61:58];
    always @* begin
        case (_1162)
        0:
            _1163 <= vdd;
        1:
            _1163 <= _783;
        2:
            _1163 <= _787;
        3:
            _1163 <= _791;
        4:
            _1163 <= _793;
        5:
            _1163 <= _795;
        6:
            _1163 <= f_flag6;
        7:
            _1163 <= _813;
        8:
            _1163 <= _818;
        9:
            _1163 <= _821;
        10:
            _1163 <= _824;
        11:
            _1163 <= _827;
        12:
            _1163 <= _832;
        13:
            _1163 <= _835;
        14:
            _1163 <= _838;
        default:
            _1163 <= _841;
        endcase
    end
    assign _1165 = _1163 ^ _1164;
    assign _1157 = _913[57:42];
    assign _1159 = _1157 == _1271;
    assign _1148 = _1094[57:42];
    assign _1149 = { gnd,
                     _1148 };
    assign _1150 = _1149 + _1137;
    always @(posedge _405) begin
        if (_403)
            _1153 <= _1341;
        else
            _1153 <= _1150;
    end
    assign _1154 = _1153 < _1093;
    assign _1155 = ~ _1154;
    assign _1144 = _913[41:26];
    assign _1146 = _1144 == _1381;
    assign _1137 = { _1325,
                     _1136 };
    assign _1095 = _1094[41:26];
    assign _1096 = { gnd,
                     _1095 };
    assign _1138 = _1096 + _1137;
    always @(posedge _405) begin
        if (_403)
            _1141 <= _1341;
        else
            _1141 <= _1138;
    end
    assign _1093 = { gnd,
                     _1090 };
    assign _1142 = _1093 < _1141;
    assign _1143 = ~ _1142;
    assign _1147 = _1143 | _1146;
    assign _1156 = _1147 & _1155;
    assign _1089 = _913[25:24];
    always @* begin
        case (_1089)
        0:
            _1090 <= f_clk0;
        1:
            _1090 <= _481;
        2:
            _1090 <= _484;
        default:
            _1090 <= _484;
        endcase
    end
    assign _1092 = _1090 == _1271;
    assign _1160 = _1092 ? _1159 : _1156;
    assign _1083 = f_changed_all & f_chgmask2;
    assign _1085 = _1083 == _1431;
    assign _1086 = ~ _1085;
    assign _1082 = f_chgmask2 == _1431;
    assign _1087 = _1082 | _1086;
    assign _1076 = _913[7:0];
    assign _1074 = _913[15:8];
    assign _1075 = _450 ^ _1074;
    assign _1077 = _1075 & _1076;
    assign _1079 = _1077 == _1431;
    assign _1080 = f_valid2 & _1079;
    assign _1088 = _1080 & _1087;
    assign _1161 = _1088 & _1160;
    assign _1166 = _1161 & _1165;
    assign _1205 = _1166 & _1204;
    assign _1206 = f_in_eval & _1205;
    assign _1210 = _1206 & _1209;
    assign f_fire2 = _1210 & _934;
    assign _1214 = f_fire2 ? _1423 : _2797;
    assign f_policy = _534[59:58];
    assign _933 = f_policy == _1422;
    assign f_chgmask3 = _919[23:16];
    assign f_valid3 = _919[111:111];
    assign _923 = f_valid3 ? f_chgmask3 : _1431;
    assign f_chgmask2 = _913[23:16];
    assign f_valid2 = _913[111:111];
    assign _917 = f_valid2 ? f_chgmask2 : _1431;
    assign _911 = f_valid1 ? f_chgmask1 : _1431;
    assign f_chgmask0 = _443[23:16];
    assign _905 = f_valid0 ? f_chgmask0 : _1431;
    assign f_watch = _534[57:50];
    assign _906 = f_watch | _905;
    assign _912 = _906 | _911;
    assign _918 = _912 | _917;
    assign f_relevant = _918 | _923;
    assign _925 = f_multi_eff & f_relevant;
    assign _927 = _925 == _1431;
    assign _928 = ~ _927;
    assign f_amb_now = f_in_eval & _928;
    assign _930 = ~ f_amb_now;
    assign _934 = _930 | _933;
    assign _897 = f_changed & f_chg_now;
    assign _3908 = f_changed & f_chg_now;
    assign _3909 = _896 | _3908;
    assign _3905 = _427 == _1423;
    assign _3907 = _3905 ? _1431 : _896;
    assign _3904 = _427 == _1422;
    assign _3910 = _3904 ? _3909 : _3907;
    assign _3912 = _2723 ? _1431 : _3910;
    assign _150 = _3912;
    always @(posedge _405) begin
        if (_403)
            _896 <= _1431;
        else
            _896 <= _150;
    end
    assign f_multi_eff = _896 | _897;
    assign _1069 = f_chgmask1 & f_multi_eff;
    assign _1071 = _1069 == _1431;
    assign _1062 = _1019 == _1271;
    assign _1058 = _1019 == _1381;
    assign _1059 = _1058 & _1039;
    assign _1056 = _955 == _1015;
    assign _1060 = _1056 | _1059;
    assign _1063 = _954 ? _1062 : _1060;
    assign _876 = 16'b1010110011100001;
    assign _3917 = _877[10:10];
    assign _3916 = _877[12:12];
    assign _3918 = _3916 ^ _3917;
    assign _3915 = _877[13:13];
    assign _3919 = _3915 ^ _3918;
    assign _3914 = _877[15:15];
    assign _3920 = _3914 ^ _3919;
    assign _3913 = _877[14:0];
    assign _3921 = { _3913,
                     _3920 };
    assign _151 = _3921;
    always @(posedge _405) begin
        if (_403)
            _877 <= _876;
        else
            _877 <= _151;
    end
    assign _1053 = _877[3:0];
    assign _1055 = _1053 == _2242;
    assign _1064 = _1055 | _1063;
    assign _1051 = _1019 == _1271;
    assign _1047 = _1019 == _1381;
    assign _1048 = _1047 & _1039;
    assign _1045 = _955 == _1015;
    assign _1049 = _1045 | _1048;
    assign _1052 = _954 ? _1051 : _1049;
    assign _1043 = _1006 == _1271;
    assign _1038 = { _1289,
                     _1037 };
    assign _1039 = _952 < _1038;
    assign _1033 = _1006 == _1381;
    assign _1040 = _1033 & _1039;
    assign _1031 = _955 == _1003;
    assign _1041 = _1031 | _1040;
    assign _1044 = _954 ? _1043 : _1041;
    assign _1030 = _907[104:103];
    always @* begin
        case (_1030)
        0:
            _1065 <= vdd;
        1:
            _1065 <= _1044;
        2:
            _1065 <= _1052;
        default:
            _1065 <= _1064;
        endcase
    end
    assign _153 = host_role;
    assign _3922 = _2723 ? _153 : _848;
    assign _154 = _3922;
    always @(posedge _405) begin
        if (_403)
            _848 <= _3597;
        else
            _848 <= _154;
    end
    assign _850 = _848 == _1423;
    assign _1029 = ~ _850;
    assign _1066 = _1029 | _1065;
    assign _1026 = _907[62:62];
    assign _3926 = _2438 ? _2645 : _3924;
    assign _3924 = _2422 ? _2645 : _841;
    assign _3927 = _1677 ? _3926 : _3924;
    assign _3929 = _2407 ? _1274 : _3927;
    assign _3931 = _2405 ? _1274 : _3929;
    assign _155 = _3931;
    always @(posedge _405) begin
        if (_403)
            _841 <= _1274;
        else
            _841 <= _155;
    end
    assign _3938 = _3937 ^ _160;
    assign _3939 = _3938 & _158;
    assign _3941 = _3939 == _1381;
    assign _3932 = ~ _273;
    assign _3942 = _3932 & _3941;
    assign _3944 = _3942 ? _2645 : _838;
    assign _3945 = _1686 ? _3944 : _838;
    assign _3946 = _2438 ? _838 : _3945;
    assign _3947 = _1677 ? _3946 : _838;
    assign _3949 = _2407 ? _1274 : _3947;
    assign _3951 = _2405 ? _1274 : _3949;
    assign _156 = _3951;
    always @(posedge _405) begin
        if (_403)
            _838 <= _1274;
        else
            _838 <= _156;
    end
    assign _158 = host_lane1_sync_mask;
    assign _160 = host_lane1_sync;
    assign _3989 = g_crc[31:16];
    assign _3990 = _3989 ^ _160;
    assign _3991 = _3990 & _158;
    assign _3993 = _3991 == _1381;
    assign _3964 = _1827 == _3963;
    assign _3965 = ~ _3964;
    assign _3967 = _3958 ? _3966 : g_crc_bad;
    assign _3968 = _1686 ? _3967 : g_crc_bad;
    assign _3969 = _2438 ? g_crc_bad : _3968;
    assign _3970 = _1677 ? _3969 : g_crc_bad;
    assign _3972 = _2407 ? _1274 : _3970;
    assign _161 = _3972;
    always @(posedge _405) begin
        if (_403)
            g_crc_bad <= _1274;
        else
            g_crc_bad <= _161;
    end
    assign _3966 = g_crc_bad | _3965;
    assign _3983 = ~ _3966;
    assign _3981 = 6'b000001;
    assign _3982 = g_left == _3981;
    assign _3984 = _3982 ? _3983 : _835;
    assign _3985 = _3958 ? _3984 : _835;
    assign _3986 = _1686 ? _3985 : _835;
    assign _3987 = _2438 ? _835 : _3986;
    assign _3988 = _1677 ? _3987 : _835;
    assign _3976 = ~ _2405;
    assign _3974 = ~ _2407;
    assign _3973 = _1716 & _273;
    assign _3975 = _3973 & _3974;
    assign _3977 = _3975 & _3976;
    assign _162 = _3977;
    always @(posedge _405) begin
        if (_403)
            g_resid_chk <= _1274;
        else
            g_resid_chk <= _162;
    end
    assign _3994 = g_resid_chk ? _3993 : _3988;
    assign _3996 = _2407 ? _1274 : _3994;
    assign _3998 = _2405 ? _1274 : _3996;
    assign _163 = _3998;
    always @(posedge _405) begin
        if (_403)
            _835 <= _1274;
        else
            _835 <= _163;
    end
    assign _4002 = _2395 ? _2645 : _4000;
    assign _4000 = _2379 ? _2645 : _827;
    assign _4003 = _2014 ? _4002 : _4000;
    assign _4005 = _2364 ? _1274 : _4003;
    assign _4007 = _2362 ? _1274 : _4005;
    assign _164 = _4007;
    always @(posedge _405) begin
        if (_403)
            _827 <= _1274;
        else
            _827 <= _164;
    end
    assign _4014 = _4013 ^ _169;
    assign _4015 = _4014 & _167;
    assign _4017 = _4015 == _1381;
    assign _4008 = ~ _338;
    assign _4018 = _4008 & _4017;
    assign _4020 = _4018 ? _2645 : _824;
    assign _4021 = _2023 ? _4020 : _824;
    assign _4022 = _2395 ? _824 : _4021;
    assign _4023 = _2014 ? _4022 : _824;
    assign _4025 = _2364 ? _1274 : _4023;
    assign _4027 = _2362 ? _1274 : _4025;
    assign _165 = _4027;
    always @(posedge _405) begin
        if (_403)
            _824 <= _1274;
        else
            _824 <= _165;
    end
    assign _167 = host_lane0_sync_mask;
    assign _169 = host_lane0_sync;
    assign _4065 = g_crc_0[31:16];
    assign _4066 = _4065 ^ _169;
    assign _4067 = _4066 & _167;
    assign _4069 = _4067 == _1381;
    assign _4040 = _2148 == _4039;
    assign _4041 = ~ _4040;
    assign _4043 = _4034 ? _4042 : g_crc_bad_0;
    assign _4044 = _2023 ? _4043 : g_crc_bad_0;
    assign _4045 = _2395 ? g_crc_bad_0 : _4044;
    assign _4046 = _2014 ? _4045 : g_crc_bad_0;
    assign _4048 = _2364 ? _1274 : _4046;
    assign _170 = _4048;
    always @(posedge _405) begin
        if (_403)
            g_crc_bad_0 <= _1274;
        else
            g_crc_bad_0 <= _170;
    end
    assign _4042 = g_crc_bad_0 | _4041;
    assign _4059 = ~ _4042;
    assign _4058 = g_left_0 == _3981;
    assign _4060 = _4058 ? _4059 : _821;
    assign _4061 = _4034 ? _4060 : _821;
    assign _4062 = _2023 ? _4061 : _821;
    assign _4063 = _2395 ? _821 : _4062;
    assign _4064 = _2014 ? _4063 : _821;
    assign _4052 = ~ _2362;
    assign _4050 = ~ _2364;
    assign _4049 = _2053 & _338;
    assign _4051 = _4049 & _4050;
    assign _4053 = _4051 & _4052;
    assign _171 = _4053;
    always @(posedge _405) begin
        if (_403)
            g_resid_chk_0 <= _1274;
        else
            g_resid_chk_0 <= _171;
    end
    assign _4070 = g_resid_chk_0 ? _4069 : _4064;
    assign _4072 = _2364 ? _1274 : _4070;
    assign _4074 = _2362 ? _1274 : _4072;
    assign _172 = _4074;
    always @(posedge _405) begin
        if (_403)
            _821 <= _1274;
        else
            _821 <= _172;
    end
    assign _174 = host_match_addr;
    assign _812 = _174[6:0];
    assign _811 = f_rx_sr[7:1];
    assign _813 = _811 == _812;
    assign _809 = f_rx_sr[7:7];
    assign _807 = f_rx_sr[6:6];
    assign _805 = f_rx_sr[5:5];
    assign _803 = f_rx_sr[4:4];
    assign _801 = f_rx_sr[3:3];
    assign _799 = f_rx_sr[2:2];
    assign _797 = f_rx_sr[1:1];
    assign _796 = f_rx_sr[0:0];
    assign _798 = _796 ^ _797;
    assign _800 = _798 ^ _799;
    assign _802 = _800 ^ _801;
    assign _804 = _802 ^ _803;
    assign _806 = _804 ^ _805;
    assign _808 = _806 ^ _807;
    assign f_flag6 = _808 ^ _809;
    assign _794 = 6'b100000;
    assign _4087 = _178 + _3981;
    assign _4085 = _178 - _3981;
    assign _4088 = _3386 ? _4087 : _4085;
    assign _3384 = _178 == _1405;
    assign _3393 = ~ _3384;
    assign _176 = host_rx_pop;
    assign _3394 = _176 & _3393;
    assign _3385 = ~ _795;
    assign _4081 = ~ _4080;
    assign _4077 = _2522 | f_eng_push;
    assign _4075 = _2483 | _2486;
    assign _4076 = _2451 | _4075;
    assign _4078 = _4076 | _4077;
    assign _4082 = _4078 & _4081;
    assign f_rx_push = _4082;
    assign _3386 = f_rx_push & _3385;
    assign _4083 = _3386 ^ _3394;
    assign _4089 = _4083 ? _4088 : _178;
    always @(posedge _405) begin
        if (_403)
            _4092 <= _1405;
        else
            _4092 <= _4089;
    end
    assign _178 = _4092;
    assign _795 = _178 == _794;
    assign _791 = f_rx_sr[0:0];
    assign _5347 = _786[7:1];
    assign _5348 = { vdd,
                     _5347 };
    assign _5345 = _5337[7:7];
    assign _5344 = _5337[6:6];
    assign _5343 = _5337[5:5];
    assign _5342 = _5337[4:4];
    assign _5341 = _5337[3:3];
    assign _5340 = _5337[2:2];
    assign _5339 = _5337[1:1];
    assign _5338 = _5337[0:0];
    assign _5346 = { _5338,
                     _5339,
                     _5340,
                     _5341,
                     _5342,
                     _5343,
                     _5344,
                     _5345 };
    assign _5330 = _382 + _3981;
    assign _5328 = _382 - _3981;
    assign _5331 = _4108 ? _5330 : _5328;
    assign _2453 = _382 == _794;
    assign _4107 = ~ _2453;
    assign _4104 = ~ _380;
    assign _180 = host_tx_push;
    assign _4105 = _180 & _4104;
    assign _2449 = _360 & _376;
    assign _2450 = ~ _2449;
    assign _2093 = ~ _2053;
    assign _2087 = g_bitpos_0 + _2396;
    assign _2082 = ~ _2022;
    assign g_tx_bit = _2072 & _2080;
    assign _2083 = g_tx_bit & _2082;
    assign _2084 = _2083 & g_data_left_0;
    assign _2085 = _2047 | _2084;
    assign _2088 = _2085 ? _2087 : g_bitpos_0;
    assign _2090 = _2088 == _1282;
    assign _2091 = ~ _2090;
    assign _2056 = _2055 & _376;
    assign _2092 = _2056 & _2091;
    assign _2094 = _2092 & _2093;
    always @(posedge _405) begin
        if (_403)
            _2097 <= _1274;
        else
            _2097 <= _2094;
    end
    assign _2052 = g_bitpos_0 == _2688;
    assign _2043 = g_cnt_0[5:0];
    assign _2044 = _2043 < _196;
    assign _2045 = ~ _2044;
    assign _2039 = g_cnt_0[15:6];
    assign _2041 = _2039 == _1286;
    assign _2042 = ~ _2041;
    assign _2046 = _2042 | _2045;
    assign _5317 = ~ _372;
    assign _5318 = _376 & _5317;
    assign _5319 = _5318 | _2058;
    assign _5322 = _5319 ? _1422 : _1423;
    assign _5310 = ~ _2080;
    assign _5311 = _2072 & _5310;
    assign _5312 = _818 | _5311;
    assign _5313 = _5312 | _5302;
    assign _5315 = _5313 ? _1423 : _5309;
    assign _5296 = g_run_0 + _2396;
    assign _5293 = g_run_0 + _2396;
    assign _5289 = vdd == g_last_0;
    assign _5287 = g_run_0 == _1282;
    assign _5288 = ~ _5287;
    assign _5290 = _5288 & _5289;
    assign _5294 = _5290 ? _5293 : _2396;
    assign _5285 = _352 == _1423;
    assign _5297 = _5285 ? _5296 : _5294;
    assign _5298 = _5297 == _188;
    assign _5279 = g_run_0 + _2396;
    assign _5275 = gnd == g_last_0;
    assign _5273 = g_run_0 == _1282;
    assign _5274 = ~ _5273;
    assign _5276 = _5274 & _5275;
    assign _5280 = _5276 ? _5279 : _2396;
    assign _5271 = _352 == _1423;
    assign _5282 = _5271 ? _1282 : _5280;
    assign _5283 = _5282 == _188;
    assign _5299 = _2148 ? _5298 : _5283;
    assign _5300 = _2017 & _5299;
    assign _5301 = ~ _5300;
    assign _5267 = g_left_0 == _3981;
    assign _5265 = g_left_0 == _1405;
    assign _5268 = _4034 ? _5267 : _5265;
    assign _5260 = g_cnt_0 + _5474;
    assign _5261 = _5260 == _2036;
    assign _5258 = g_cnt_0 == _2036;
    assign _5262 = _2038 ? _5261 : _5258;
    assign _5256 = ~ _2395;
    assign _5257 = _2014 & _5256;
    assign _5263 = _5257 & _5262;
    assign _5269 = _5263 & _5268;
    assign _5302 = _5269 & _5301;
    assign _5304 = _5302 ? _2797 : _5255;
    assign _5306 = _2395 ? _3597 : _5304;
    assign _5252 = _2080 ? _5250 : _2797;
    assign _5246 = _1857 & _1855;
    assign _5248 = _5246 ? _1423 : g_mode_0;
    assign _5250 = _2060 ? _1423 : _5248;
    assign _5253 = _2072 ? _5252 : _5250;
    assign _4328 = _2080 ? _4327 : _4095;
    assign _4329 = _2072 ? _4328 : _4095;
    assign _181 = _4329;
    always @(posedge _405) begin
        if (_403)
            _4095 <= _1274;
        else
            _4095 <= _181;
    end
    assign _4341 = ~ _4327;
    assign _4339 = ~ f_lane0_out;
    assign _4340 = _4327 ? f_lane0_out : _4339;
    always @* begin
        case (_370)
        0:
            _4342 <= _4327;
        1:
            _4342 <= _4340;
        2:
            _4342 <= _4341;
        default:
            _4342 <= _4327;
        endcase
    end
    assign _4343 = _2080 ? _4342 : _2645;
    assign _4344 = _2072 ? _4343 : f_lane0_out;
    assign _4336 = ~ _2071;
    assign _4333 = _370 == _1423;
    assign _4330 = ~ _376;
    assign _4331 = _1835 & _4330;
    assign _4334 = _4331 & _4333;
    assign _4335 = _4334 & _2013;
    assign _4337 = _4335 & _4336;
    assign _4345 = _4337 ? _4095 : _4344;
    assign _4347 = _2379 ? _2645 : _4345;
    assign _4349 = _2055 ? _2645 : _4347;
    assign _4351 = _2364 ? _2645 : _4349;
    assign _4353 = _2362 ? _2645 : _4351;
    assign _182 = _4353;
    always @(posedge _405) begin
        if (_403)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _182;
    end
    assign _2377 = _1848 == f_lane0_out;
    assign _2378 = ~ _2377;
    assign _1991 = _1985 == _1381;
    assign _1988 = _1906 == _1985;
    assign _1979 = _366[15:2];
    assign _1980 = { _3597,
                     _1979 };
    assign _1976 = _366[15:1];
    assign _1977 = { _1274,
                     _1976 };
    assign _1981 = _1977 + _1980;
    assign _1973 = _366[15:1];
    assign _1974 = { _1274,
                     _1973 };
    assign _1971 = _376 & _1859;
    assign _1982 = _1971 ? _1981 : _1974;
    always @(posedge _405) begin
        if (_403)
            _1985 <= _1381;
        else
            _1985 <= _1982;
    end
    assign _1986 = g_ph_0 == _1985;
    assign _1970 = ~ _1969;
    assign _1987 = _1970 & _1986;
    assign _1962 = ~ g_hoff_0;
    assign _1939 = _1936[17:0];
    assign _1935 = 19'b0000000000000000000;
    assign _1933 = _1873 + _1875;
    always @(posedge _405) begin
        if (_403)
            _1936 <= _1935;
        else
            _1936 <= _1933;
    end
    assign _1937 = _1936[18:18];
    assign _1938 = ~ _1937;
    assign _1940 = { _1938,
                     _1939 };
    assign _1931 = _1923[17:0];
    assign _1929 = _1923[18:18];
    assign _1930 = ~ _1929;
    assign _1932 = { _1930,
                     _1931 };
    assign _1941 = _1932 < _1940;
    assign _1926 = _1923[17:0];
    assign _1921 = ~ _1901;
    assign _1920 = ~ _1919;
    assign _1922 = _1920 & _1921;
    assign _1916 = { gnd,
                     g_ph_0 };
    assign _1909 = g_ph_0 == _1381;
    assign _1910 = { _1909,
                     _1909 };
    assign _1911 = { _1910,
                     _1910 };
    assign _1912 = { _1911,
                     _1911 };
    assign _1913 = { _1912,
                     _1912 };
    assign _1914 = { _1913,
                     _1909 };
    assign _1907 = { gnd,
                     _1906 };
    assign _1915 = _1907 | _1914;
    assign _1900 = ~ _1899;
    assign _5238 = ~ g_hoff_0;
    assign _5235 = _1857 & _1855;
    assign _5236 = _5235 & _1859;
    assign _5237 = _5236 ? _1899 : g_hoff_0;
    assign _1965 = _1949 < g_ph_0;
    assign _1966 = ~ _1965;
    assign _1906 = g_ph_0 - _5474;
    assign _5221 = g_ph_0 + _5474;
    assign _5222 = _1969 ? _5221 : g_ph_0;
    assign _5223 = _1963 ? _1906 : _5222;
    assign _5225 = _1862 ? _1381 : _5223;
    assign _5227 = _5225 + _5474;
    assign _4385 = _4381 == _1341;
    assign _4377 = { gnd,
                     _366 };
    always @(posedge _405) begin
        if (_403)
            _4380 <= _1341;
        else
            _4380 <= _4377;
    end
    assign _4372 = 17'b00000000000000001;
    assign _4371 = { gnd,
                     _366 };
    assign _4373 = _4371 - _4372;
    always @(posedge _405) begin
        if (_403)
            _4376 <= _1341;
        else
            _4376 <= _4373;
    end
    assign _184 = host_lane0_div_frac;
    assign _4389 = { gnd,
                     _184 };
    assign _4391 = _4390[7:0];
    assign _4392 = _4387 ? _4391 : _4362;
    assign _4393 = _4359 ? _4392 : _4362;
    assign _4395 = _2364 ? _1431 : _4393;
    assign _185 = _4395;
    always @(posedge _405) begin
        if (_403)
            _4362 <= _1431;
        else
            _4362 <= _185;
    end
    assign _4388 = { gnd,
                     _4362 };
    assign _4390 = _4388 + _4389;
    assign _4396 = _4390[8:8];
    assign _4397 = _4387 ? _4396 : g_extra;
    assign _4398 = _4359 ? _4397 : g_extra;
    assign _4400 = _2364 ? _1274 : _4398;
    assign _186 = _4400;
    always @(posedge _405) begin
        if (_403)
            g_extra <= _1274;
        else
            g_extra <= _186;
    end
    assign _4381 = g_extra ? _4380 : _4376;
    assign _4367 = { gnd,
                     g_ph_0 };
    assign _4382 = _4367 == _4381;
    assign _4365 = ~ _1969;
    assign _4364 = ~ _1963;
    assign _4366 = _4364 & _4365;
    assign _4383 = _4366 & _4382;
    assign _4386 = _1862 ? _4385 : _4383;
    assign _4363 = ~ _372;
    assign _4387 = _4363 & _4386;
    assign _5229 = _4387 ? _1381 : _5227;
    assign _4358 = ~ _372;
    assign _5218 = ~ _2122;
    assign _5211 = _2268 ? _2645 : _2263;
    assign _2618 = ~ _2617;
    assign _2611 = g_bitpos_0 == _1282;
    assign _188 = host_lane0_stuff_len;
    assign _5200 = g_run_0 + _2396;
    assign _5201 = _2148 ? _5200 : _1282;
    assign _5196 = g_run_0 + _2396;
    assign _5192 = _2148 == g_last_0;
    assign _5190 = g_run_0 == _1282;
    assign _5191 = ~ _5190;
    assign _5193 = _5191 & _5192;
    assign _5197 = _5193 ? _5196 : _2396;
    assign _5188 = _352 == _1423;
    assign _5202 = _5188 ? _5201 : _5197;
    assign _5203 = _2395 ? _5186 : _5202;
    assign _5182 = g_run_0 + _2396;
    assign _5183 = _4327 ? _5182 : _1282;
    assign _5178 = g_run_0 + _2396;
    assign _5174 = _4327 == g_last_0;
    assign _5172 = g_run_0 == _1282;
    assign _5173 = ~ _5172;
    assign _5175 = _5173 & _5174;
    assign _5179 = _5175 ? _5178 : _2396;
    assign _5170 = _352 == _1423;
    assign _5184 = _5170 ? _5183 : _5179;
    assign _4416 = _4415 ? _4413 : g_lim;
    assign _4417 = g_len_cap ? _4416 : g_lim;
    assign _189 = _4417;
    always @(posedge _405) begin
        if (_403)
            g_lim <= _1431;
        else
            g_lim <= _189;
    end
    assign _2035 = { _1431,
                     g_lim };
    assign _191 = host_lane0_frame_bits;
    assign _4012 = g_sr[14:0];
    assign _4013 = { _4012,
                     _2148 };
    assign _4418 = _2023 ? _4013 : g_sr;
    assign _4419 = _2395 ? g_sr : _4418;
    assign _4420 = _2014 ? _4419 : g_sr;
    assign _4422 = _2364 ? _1381 : _4420;
    assign _192 = _4422;
    always @(posedge _405) begin
        if (_403)
            g_sr <= _1381;
        else
            g_sr <= _192;
    end
    assign _4408 = g_sr[3:0];
    assign _194 = host_lane0_len_max;
    assign _4409 = _194 < _4408;
    assign _4410 = _4409 ? _194 : _4408;
    assign _4412 = { _1274,
                     _4410,
                     _1282 };
    assign _196 = host_lane0_skip;
    assign _4406 = { _3597,
                     _196 };
    assign _4413 = _4406 + _4412;
    assign _4414 = { _1431,
                     _4413 };
    assign _4415 = _4414 < _191;
    assign _4443 = _4415 ? _2645 : g_len_known;
    assign _4429 = g_cnt_0[5:0];
    assign _4430 = _4429 == _336;
    assign _4425 = g_cnt_0[15:6];
    assign _4427 = _4425 == _1286;
    assign _4423 = ~ _338;
    assign _198 = host_lane0_len_en;
    assign _4424 = _198 & _4423;
    assign _4428 = _4424 & _4427;
    assign _4431 = _4428 & _4430;
    assign _4433 = _4431 ? _2645 : g_len_cap;
    assign _4434 = _2038 ? _4433 : g_len_cap;
    assign _4435 = _2023 ? _4434 : g_len_cap;
    assign _4436 = _2395 ? g_len_cap : _4435;
    assign _4437 = _2014 ? _4436 : g_len_cap;
    assign _4439 = g_len_cap ? _1274 : _4437;
    assign _4441 = _2364 ? _1274 : _4439;
    assign _199 = _4441;
    always @(posedge _405) begin
        if (_403)
            g_len_cap <= _1274;
        else
            g_len_cap <= _199;
    end
    assign _4444 = g_len_cap ? _4443 : g_len_known;
    assign _4446 = _2364 ? _1274 : _4444;
    assign _200 = _4446;
    always @(posedge _405) begin
        if (_403)
            g_len_known <= _1274;
        else
            g_len_known <= _200;
    end
    assign _2036 = g_len_known ? _2035 : _191;
    assign _5162 = g_cnt_0 + _5474;
    assign _5163 = _2038 ? _5162 : _5160;
    assign _5164 = _2023 ? _5163 : _5160;
    assign _5137 = _2395 ? _5136 : _2148;
    assign _4324 = _4316[7:7];
    assign _4323 = _4316[6:6];
    assign _4322 = _4316[5:5];
    assign _4321 = _4316[4:4];
    assign _4320 = _4316[3:3];
    assign _4319 = _4316[2:2];
    assign _4318 = _4316[1:1];
    assign _4314 = _4306[7:7];
    assign _4313 = _4306[6:6];
    assign _4312 = _4306[5:5];
    assign _4311 = _4306[4:4];
    assign _4310 = _4306[3:3];
    assign _4309 = _4306[2:2];
    assign _4308 = _4306[1:1];
    assign _4450 = _2268 ? _2358 : _4449;
    assign _201 = _4450;
    always @(posedge _405) begin
        if (_403)
            _4449 <= _1431;
        else
            _4449 <= _201;
    end
    assign _202 = _4449;
    assign _4299 = _4111 == _3589;
    assign _4300 = _4108 & _4299;
    always @(posedge _405) begin
        if (_403)
            _4301 <= _1431;
        else
            if (_4300)
                _4301 <= _4101;
    end
    assign _4293 = _4111 == _3583;
    assign _4294 = _4108 & _4293;
    always @(posedge _405) begin
        if (_403)
            _4295 <= _1431;
        else
            if (_4294)
                _4295 <= _4101;
    end
    assign _4287 = _4111 == _3577;
    assign _4288 = _4108 & _4287;
    always @(posedge _405) begin
        if (_403)
            _4289 <= _1431;
        else
            if (_4288)
                _4289 <= _4101;
    end
    assign _4281 = _4111 == _3571;
    assign _4282 = _4108 & _4281;
    always @(posedge _405) begin
        if (_403)
            _4283 <= _1431;
        else
            if (_4282)
                _4283 <= _4101;
    end
    assign _4275 = _4111 == _3565;
    assign _4276 = _4108 & _4275;
    always @(posedge _405) begin
        if (_403)
            _4277 <= _1431;
        else
            if (_4276)
                _4277 <= _4101;
    end
    assign _4269 = _4111 == _3559;
    assign _4270 = _4108 & _4269;
    always @(posedge _405) begin
        if (_403)
            _4271 <= _1431;
        else
            if (_4270)
                _4271 <= _4101;
    end
    assign _4263 = _4111 == _3553;
    assign _4264 = _4108 & _4263;
    always @(posedge _405) begin
        if (_403)
            _4265 <= _1431;
        else
            if (_4264)
                _4265 <= _4101;
    end
    assign _4257 = _4111 == _3547;
    assign _4258 = _4108 & _4257;
    always @(posedge _405) begin
        if (_403)
            _4259 <= _1431;
        else
            if (_4258)
                _4259 <= _4101;
    end
    assign _4251 = _4111 == _3541;
    assign _4252 = _4108 & _4251;
    always @(posedge _405) begin
        if (_403)
            _4253 <= _1431;
        else
            if (_4252)
                _4253 <= _4101;
    end
    assign _4245 = _4111 == _3535;
    assign _4246 = _4108 & _4245;
    always @(posedge _405) begin
        if (_403)
            _4247 <= _1431;
        else
            if (_4246)
                _4247 <= _4101;
    end
    assign _4239 = _4111 == _3529;
    assign _4240 = _4108 & _4239;
    always @(posedge _405) begin
        if (_403)
            _4241 <= _1431;
        else
            if (_4240)
                _4241 <= _4101;
    end
    assign _4233 = _4111 == _3523;
    assign _4234 = _4108 & _4233;
    always @(posedge _405) begin
        if (_403)
            _4235 <= _1431;
        else
            if (_4234)
                _4235 <= _4101;
    end
    assign _4227 = _4111 == _3517;
    assign _4228 = _4108 & _4227;
    always @(posedge _405) begin
        if (_403)
            _4229 <= _1431;
        else
            if (_4228)
                _4229 <= _4101;
    end
    assign _4221 = _4111 == _3511;
    assign _4222 = _4108 & _4221;
    always @(posedge _405) begin
        if (_403)
            _4223 <= _1431;
        else
            if (_4222)
                _4223 <= _4101;
    end
    assign _4215 = _4111 == _3505;
    assign _4216 = _4108 & _4215;
    always @(posedge _405) begin
        if (_403)
            _4217 <= _1431;
        else
            if (_4216)
                _4217 <= _4101;
    end
    assign _4209 = _4111 == _3499;
    assign _4210 = _4108 & _4209;
    always @(posedge _405) begin
        if (_403)
            _4211 <= _1431;
        else
            if (_4210)
                _4211 <= _4101;
    end
    assign _4203 = _4111 == _3493;
    assign _4204 = _4108 & _4203;
    always @(posedge _405) begin
        if (_403)
            _4205 <= _1431;
        else
            if (_4204)
                _4205 <= _4101;
    end
    assign _4197 = _4111 == _3487;
    assign _4198 = _4108 & _4197;
    always @(posedge _405) begin
        if (_403)
            _4199 <= _1431;
        else
            if (_4198)
                _4199 <= _4101;
    end
    assign _4191 = _4111 == _3481;
    assign _4192 = _4108 & _4191;
    always @(posedge _405) begin
        if (_403)
            _4193 <= _1431;
        else
            if (_4192)
                _4193 <= _4101;
    end
    assign _4185 = _4111 == _3475;
    assign _4186 = _4108 & _4185;
    always @(posedge _405) begin
        if (_403)
            _4187 <= _1431;
        else
            if (_4186)
                _4187 <= _4101;
    end
    assign _4179 = _4111 == _3469;
    assign _4180 = _4108 & _4179;
    always @(posedge _405) begin
        if (_403)
            _4181 <= _1431;
        else
            if (_4180)
                _4181 <= _4101;
    end
    assign _4173 = _4111 == _3463;
    assign _4174 = _4108 & _4173;
    always @(posedge _405) begin
        if (_403)
            _4175 <= _1431;
        else
            if (_4174)
                _4175 <= _4101;
    end
    assign _4167 = _4111 == _3457;
    assign _4168 = _4108 & _4167;
    always @(posedge _405) begin
        if (_403)
            _4169 <= _1431;
        else
            if (_4168)
                _4169 <= _4101;
    end
    assign _4161 = _4111 == _3451;
    assign _4162 = _4108 & _4161;
    always @(posedge _405) begin
        if (_403)
            _4163 <= _1431;
        else
            if (_4162)
                _4163 <= _4101;
    end
    assign _4155 = _4111 == _3445;
    assign _4156 = _4108 & _4155;
    always @(posedge _405) begin
        if (_403)
            _4157 <= _1431;
        else
            if (_4156)
                _4157 <= _4101;
    end
    assign _4149 = _4111 == _3439;
    assign _4150 = _4108 & _4149;
    always @(posedge _405) begin
        if (_403)
            _4151 <= _1431;
        else
            if (_4150)
                _4151 <= _4101;
    end
    assign _4143 = _4111 == _3433;
    assign _4144 = _4108 & _4143;
    always @(posedge _405) begin
        if (_403)
            _4145 <= _1431;
        else
            if (_4144)
                _4145 <= _4101;
    end
    assign _4137 = _4111 == _3427;
    assign _4138 = _4108 & _4137;
    always @(posedge _405) begin
        if (_403)
            _4139 <= _1431;
        else
            if (_4138)
                _4139 <= _4101;
    end
    assign _4131 = _4111 == _3421;
    assign _4132 = _4108 & _4131;
    always @(posedge _405) begin
        if (_403)
            _4133 <= _1431;
        else
            if (_4132)
                _4133 <= _4101;
    end
    assign _4125 = _4111 == _3415;
    assign _4126 = _4108 & _4125;
    always @(posedge _405) begin
        if (_403)
            _4127 <= _1431;
        else
            if (_4126)
                _4127 <= _4101;
    end
    assign _4119 = _4111 == _2810;
    assign _4120 = _4108 & _4119;
    always @(posedge _405) begin
        if (_403)
            _4121 <= _1431;
        else
            if (_4120)
                _4121 <= _4101;
    end
    assign _4452 = _4111 + _2810;
    assign _4453 = _4108 ? _4452 : _4111;
    assign _203 = _4453;
    always @(posedge _405) begin
        if (_403)
            _4111 <= _2808;
        else
            _4111 <= _203;
    end
    assign _4113 = _4111 == _2808;
    assign _4114 = _4108 & _4113;
    assign f_pkt_pd0 = _2053 ? _2152 : g_byte_0;
    assign _4461 = _4460 ? f_pkt_pd1 : _4458;
    assign _4459 = _4455 ? f_pkt_pd1 : _4458;
    assign _4462 = _2490 ? _4461 : _4459;
    assign _204 = _4462;
    always @(posedge _405) begin
        if (_403)
            _4458 <= _1431;
        else
            _4458 <= _204;
    end
    assign f_pkt_pd1 = _1716 ? _1831 : g_byte;
    assign _4503 = _2483 ? _4458 : f_pkt_pd1;
    assign _4470 = _4469 ? f_rx_sr : _4467;
    assign _4468 = _4464 ? f_rx_sr : _4467;
    assign _4471 = _2546 ? _4470 : _4468;
    assign _205 = _4471;
    always @(posedge _405) begin
        if (_403)
            _4467 <= _1431;
        else
            _4467 <= _205;
    end
    assign _4488 = f_rx_sr[6:0];
    assign _4489 = { _4488,
                     _4485 };
    assign _4486 = f_rx_sr[7:1];
    assign _4484 = _450[7:7];
    assign _4483 = _450[6:6];
    assign _4482 = _450[5:5];
    assign _4481 = _450[4:4];
    assign _4480 = _450[3:3];
    assign _4479 = _450[2:2];
    assign _4478 = _450[1:1];
    assign _4477 = _450[0:0];
    assign _4475 = _919[102:100];
    assign _4474 = _913[102:100];
    assign _4473 = _907[102:100];
    assign _4472 = _443[102:100];
    always @* begin
        case (f_winner)
        0:
            _4476 <= _4472;
        1:
            _4476 <= _4473;
        2:
            _4476 <= _4474;
        default:
            _4476 <= _4475;
        endcase
    end
    always @* begin
        case (_4476)
        0:
            _4485 <= _4477;
        1:
            _4485 <= _4478;
        2:
            _4485 <= _4479;
        3:
            _4485 <= _4480;
        4:
            _4485 <= _4481;
        5:
            _4485 <= _4482;
        6:
            _4485 <= _4483;
        default:
            _4485 <= _4484;
        endcase
    end
    assign _4487 = { _4485,
                     _4486 };
    always @* begin
        case (_2533)
        0:
            _4490 <= f_rx_sr;
        1:
            _4490 <= _4487;
        2:
            _4490 <= _4489;
        default:
            _4490 <= f_rx_sr;
        endcase
    end
    assign _4491 = f_act_en ? _4490 : f_rx_sr;
    assign _206 = _4491;
    always @(posedge _405) begin
        if (_403)
            f_rx_sr <= _1431;
        else
            f_rx_sr <= _206;
    end
    assign _4469 = _2522 & f_eng_push;
    assign _4495 = _4469 ? _2522 : _1274;
    assign _4463 = ~ _2522;
    assign _4464 = _4463 & f_eng_push;
    assign _4493 = _4464 ? _2645 : _2522;
    assign _2530 = _919[97:96];
    assign _2529 = _913[97:96];
    assign _2528 = _907[97:96];
    assign _2527 = _443[97:96];
    always @* begin
        case (f_winner)
        0:
            _2531 <= _2527;
        1:
            _2531 <= _2528;
        2:
            _2531 <= _2529;
        default:
            _2531 <= _2530;
        endcase
    end
    assign _2533 = f_entry_now ? _3597 : _2531;
    assign _2535 = _2533 == _2797;
    assign _2536 = f_act_en & _2535;
    always @(posedge _405) begin
        if (_403)
            f_eng_push <= _1274;
        else
            f_eng_push <= _2536;
    end
    assign _2545 = _2522 | f_eng_push;
    assign _2542 = _2483 | _2486;
    assign _2543 = ~ _2542;
    assign _2541 = ~ _2451;
    assign _2544 = _2541 & _2543;
    assign _2546 = _2544 & _2545;
    assign _4496 = _2546 ? _4495 : _4493;
    assign _207 = _4496;
    always @(posedge _405) begin
        if (_403)
            _2522 <= _1274;
        else
            _2522 <= _207;
    end
    assign _4502 = _2522 ? _4467 : f_rx_sr;
    assign _4460 = _2483 & _2486;
    assign _4500 = _4460 ? _2483 : _1274;
    assign _2484 = _310 & _322;
    assign _2485 = ~ _2484;
    assign _2486 = _1761 & _2485;
    assign _4454 = ~ _2483;
    assign _4455 = _4454 & _2486;
    assign _4498 = _4455 ? _2645 : _2483;
    assign _4501 = _2490 ? _4500 : _4498;
    assign _208 = _4501;
    always @(posedge _405) begin
        if (_403)
            _2483 <= _1274;
        else
            _2483 <= _208;
    end
    assign _2489 = _2483 | _2486;
    assign _2488 = ~ _2451;
    assign _2490 = _2488 & _2489;
    assign _4504 = _2490 ? _4503 : _4502;
    assign _4505 = _2451 ? f_pkt_pd0 : _4504;
    assign _209 = _4505;
    assign _210 = _209;
    assign _212 = host_tx_data;
    assign _4101 = _381 ? _210 : _212;
    always @(posedge _405) begin
        if (_403)
            _4115 <= _1431;
        else
            if (_4114)
                _4115 <= _4101;
    end
    assign _5047 = _4100 + _2810;
    assign _5044 = ~ _793;
    assign _2636 = ~ _322;
    assign _2637 = _310 & _2636;
    assign _2638 = ~ _2637;
    assign _2634 = ~ _2633;
    assign _1725 = ~ _322;
    assign _5033 = ~ _320;
    assign _5034 = _322 & _5033;
    assign _5035 = _5034 | _1721;
    assign _5038 = _5035 ? _1422 : _1423;
    assign _5026 = ~ _1743;
    assign _5027 = _1735 & _5026;
    assign _5028 = _832 | _5027;
    assign _5029 = _5028 | _5018;
    assign _5031 = _5029 ? _1423 : _5025;
    assign _5012 = g_run + _2396;
    assign _5009 = g_run + _2396;
    assign _5005 = vdd == g_last;
    assign _5003 = g_run == _1282;
    assign _5004 = ~ _5003;
    assign _5006 = _5004 & _5005;
    assign _5010 = _5006 ? _5009 : _2396;
    assign _5001 = _287 == _1423;
    assign _5013 = _5001 ? _5012 : _5010;
    assign _5014 = _5013 == _226;
    assign _4995 = g_run + _2396;
    assign _4991 = gnd == g_last;
    assign _4989 = g_run == _1282;
    assign _4990 = ~ _4989;
    assign _4992 = _4990 & _4991;
    assign _4996 = _4992 ? _4995 : _2396;
    assign _4987 = _287 == _1423;
    assign _4998 = _4987 ? _1282 : _4996;
    assign _4999 = _4998 == _226;
    assign _5015 = _1827 ? _5014 : _4999;
    assign _5016 = _1680 & _5015;
    assign _5017 = ~ _5016;
    assign _4983 = g_left == _3981;
    assign _4981 = g_left == _1405;
    assign _4984 = _3958 ? _4983 : _4981;
    assign _4976 = g_cnt + _5474;
    assign _4977 = _4976 == _1699;
    assign _4974 = g_cnt == _1699;
    assign _4978 = _1701 ? _4977 : _4974;
    assign _4972 = ~ _2438;
    assign _4973 = _1677 & _4972;
    assign _4979 = _4973 & _4978;
    assign _4985 = _4979 & _4984;
    assign _5018 = _4985 & _5017;
    assign _5020 = _5018 ? _2797 : _4971;
    assign _5022 = _2438 ? _3597 : _5020;
    assign _4968 = _1743 ? _4966 : _2797;
    assign _4962 = _1517 & _1515;
    assign _4964 = _4962 ? _1423 : g_mode;
    assign _4966 = _1723 ? _1423 : _4964;
    assign _4969 = _1735 ? _4968 : _4966;
    assign _4536 = _1743 ? _4535 : _4508;
    assign _4537 = _1735 ? _4536 : _4508;
    assign _213 = _4537;
    always @(posedge _405) begin
        if (_403)
            _4508 <= _1274;
        else
            _4508 <= _213;
    end
    assign _4549 = ~ _4535;
    assign _4547 = ~ f_lane1_out;
    assign _4548 = _4535 ? f_lane1_out : _4547;
    always @* begin
        case (_316)
        0:
            _4550 <= _4535;
        1:
            _4550 <= _4548;
        2:
            _4550 <= _4549;
        default:
            _4550 <= _4535;
        endcase
    end
    assign _4551 = _1743 ? _4550 : _2645;
    assign _4552 = _1735 ? _4551 : f_lane1_out;
    assign _1731 = g_ph == _1381;
    assign _1728 = ~ _1632;
    assign _1727 = ~ _1626;
    assign _1729 = _1727 & _1728;
    assign _1732 = _1729 & _1731;
    assign _1733 = _1522 ? vdd : _1732;
    assign _1734 = _320 ? _1675 : _1733;
    assign _4544 = ~ _1734;
    assign _4541 = _316 == _1423;
    assign _4538 = ~ _322;
    assign _4539 = _1495 & _4538;
    assign _4542 = _4539 & _4541;
    assign _4543 = _4542 & _1676;
    assign _4545 = _4543 & _4544;
    assign _4553 = _4545 ? _4508 : _4552;
    assign _4555 = _2422 ? _2645 : _4553;
    assign _4557 = _1718 ? _2645 : _4555;
    assign _4559 = _2407 ? _2645 : _4557;
    assign _4561 = _2405 ? _2645 : _4559;
    assign _214 = _4561;
    always @(posedge _405) begin
        if (_403)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _214;
    end
    assign _2420 = _1508 == f_lane1_out;
    assign _2421 = ~ _2420;
    assign _2414 = _316 == _1423;
    assign _2415 = ~ _2414;
    assign _2411 = ~ _320;
    assign _216 = host_lane1_readback;
    assign _2408 = ~ _322;
    assign _2409 = _1495 & _2408;
    assign _2410 = _2409 & _216;
    assign _2412 = _2410 & _2411;
    assign _2416 = _2412 & _2415;
    assign _2417 = _2416 & _1676;
    assign _2422 = _2417 & _2421;
    assign _4971 = _2422 ? _3597 : _4969;
    assign _1673 = ~ _1667;
    assign _1674 = _1670 & _1673;
    always @(posedge _405) begin
        if (_403)
            _1670 <= _1274;
        else
            _1670 <= _1667;
    end
    assign _1671 = ~ _1670;
    assign _1663 = _447[7:7];
    assign _1662 = _447[6:6];
    assign _1661 = _447[5:5];
    assign _1660 = _447[4:4];
    assign _1659 = _447[3:3];
    assign _1658 = _447[2:2];
    assign _1657 = _447[1:1];
    assign _1656 = _447[0:0];
    assign _218 = host_lane1_clk_pin;
    always @* begin
        case (_218)
        0:
            _1664 <= _1656;
        1:
            _1664 <= _1657;
        2:
            _1664 <= _1658;
        3:
            _1664 <= _1659;
        4:
            _1664 <= _1660;
        5:
            _1664 <= _1661;
        6:
            _1664 <= _1662;
        default:
            _1664 <= _1663;
        endcase
    end
    always @(posedge _405) begin
        if (_403)
            _1667 <= _1274;
        else
            _1667 <= _1664;
    end
    assign _1672 = _1667 & _1671;
    assign _220 = host_lane1_clk_edge;
    assign _1675 = _220 ? _1674 : _1672;
    assign _1654 = _1648 == _1381;
    assign _1651 = _1569 == _1648;
    assign _1642 = _314[15:2];
    assign _1643 = { _3597,
                     _1642 };
    assign _1639 = _314[15:1];
    assign _1640 = { _1274,
                     _1639 };
    assign _1644 = _1640 + _1643;
    assign _1636 = _314[15:1];
    assign _1637 = { _1274,
                     _1636 };
    assign _1634 = _322 & _1519;
    assign _1645 = _1634 ? _1644 : _1637;
    always @(posedge _405) begin
        if (_403)
            _1648 <= _1381;
        else
            _1648 <= _1645;
    end
    assign _1649 = g_ph == _1648;
    assign _1633 = ~ _1632;
    assign _1650 = _1633 & _1649;
    assign _1625 = ~ g_hoff;
    assign _1602 = _1599[17:0];
    assign _1596 = _1533 + _1535;
    always @(posedge _405) begin
        if (_403)
            _1599 <= _1935;
        else
            _1599 <= _1596;
    end
    assign _1600 = _1599[18:18];
    assign _1601 = ~ _1600;
    assign _1603 = { _1601,
                     _1602 };
    assign _1594 = _1586[17:0];
    assign _1592 = _1586[18:18];
    assign _1593 = ~ _1592;
    assign _1595 = { _1593,
                     _1594 };
    assign _1604 = _1595 < _1603;
    assign _1589 = _1586[17:0];
    assign _1584 = ~ _1564;
    assign _1583 = ~ _1582;
    assign _1585 = _1583 & _1584;
    assign _1579 = { gnd,
                     g_ph };
    assign _1572 = g_ph == _1381;
    assign _1573 = { _1572,
                     _1572 };
    assign _1574 = { _1573,
                     _1573 };
    assign _1575 = { _1574,
                     _1574 };
    assign _1576 = { _1575,
                     _1575 };
    assign _1577 = { _1576,
                     _1572 };
    assign _1570 = { gnd,
                     _1569 };
    assign _1578 = _1570 | _1577;
    assign _1563 = ~ _1562;
    assign _4958 = ~ g_hoff;
    assign _4955 = _1517 & _1515;
    assign _4956 = _4955 & _1519;
    assign _4957 = _4956 ? _1562 : g_hoff;
    assign _1628 = _1612 < g_ph;
    assign _1629 = ~ _1628;
    assign _1569 = g_ph - _5474;
    assign _4941 = g_ph + _5474;
    assign _4942 = _1632 ? _4941 : g_ph;
    assign _4943 = _1626 ? _1569 : _4942;
    assign _4945 = _1522 ? _1381 : _4943;
    assign _4947 = _4945 + _5474;
    assign _4593 = _4589 == _1341;
    assign _4585 = { gnd,
                     _314 };
    always @(posedge _405) begin
        if (_403)
            _4588 <= _1341;
        else
            _4588 <= _4585;
    end
    assign _4579 = { gnd,
                     _314 };
    assign _4581 = _4579 - _4372;
    always @(posedge _405) begin
        if (_403)
            _4584 <= _1341;
        else
            _4584 <= _4581;
    end
    assign _222 = host_lane1_div_frac;
    assign _4597 = { gnd,
                     _222 };
    assign _4599 = _4598[7:0];
    assign _4600 = _4595 ? _4599 : _4570;
    assign _4601 = _4567 ? _4600 : _4570;
    assign _4603 = _2407 ? _1431 : _4601;
    assign _223 = _4603;
    always @(posedge _405) begin
        if (_403)
            _4570 <= _1431;
        else
            _4570 <= _223;
    end
    assign _4596 = { gnd,
                     _4570 };
    assign _4598 = _4596 + _4597;
    assign _4604 = _4598[8:8];
    assign _4605 = _4595 ? _4604 : g_extra_0;
    assign _4606 = _4567 ? _4605 : g_extra_0;
    assign _4608 = _2407 ? _1274 : _4606;
    assign _224 = _4608;
    always @(posedge _405) begin
        if (_403)
            g_extra_0 <= _1274;
        else
            g_extra_0 <= _224;
    end
    assign _4589 = g_extra_0 ? _4588 : _4584;
    assign _4575 = { gnd,
                     g_ph };
    assign _4590 = _4575 == _4589;
    assign _1631 = _1606 & _1630;
    assign _1632 = _1631 & g_hoff;
    assign _4573 = ~ _1632;
    assign _4572 = ~ _1626;
    assign _4574 = _4572 & _4573;
    assign _4591 = _4574 & _4590;
    assign _4594 = _1522 ? _4593 : _4591;
    assign _4571 = ~ _320;
    assign _4595 = _4571 & _4594;
    assign _4949 = _4595 ? _1381 : _4947;
    assign _4566 = ~ _320;
    assign _4938 = ~ _1801;
    assign _2300 = f_pkt_tx_req1 | _2299;
    assign _2276 = f_pkt_tx_req0 | _2273;
    assign _2277 = ~ _2276;
    assign _4918 = f_pkt_gh & _4661;
    assign _4865 = f_pkt_wr1 ? _1274 : f_pkt_wv1;
    assign _1785 = _1783 == _1422;
    assign f_pkt_wr1 = f_rmw_go & _1785;
    assign _1767 = ~ f_pkt_wv1;
    assign _1787 = _1767 | f_pkt_wr1;
    assign _1762 = _310 & _322;
    assign _1756 = ~ _1716;
    assign _1750 = g_bitpos + _2396;
    assign _1745 = ~ _1685;
    assign g_tx_bit_0 = _1735 & _1743;
    assign _1746 = g_tx_bit_0 & _1745;
    assign _1747 = _1746 & g_data_left;
    assign _1748 = _1710 | _1747;
    assign _1751 = _1748 ? _1750 : g_bitpos;
    assign _1753 = _1751 == _1282;
    assign _1754 = ~ _1753;
    assign _1719 = _1718 & _322;
    assign _1755 = _1719 & _1754;
    assign _1757 = _1755 & _1756;
    always @(posedge _405) begin
        if (_403)
            _1760 <= _1274;
        else
            _1760 <= _1757;
    end
    assign _1715 = g_bitpos == _2688;
    assign _1706 = g_cnt[5:0];
    assign _1707 = _1706 < _234;
    assign _1708 = ~ _1707;
    assign _1702 = g_cnt[15:6];
    assign _1704 = _1702 == _1286;
    assign _1705 = ~ _1704;
    assign _1709 = _1705 | _1708;
    assign _226 = host_lane1_stuff_len;
    assign _4857 = g_run + _2396;
    assign _4858 = _1827 ? _4857 : _1282;
    assign _4853 = g_run + _2396;
    assign _4849 = _1827 == g_last;
    assign _4847 = g_run == _1282;
    assign _4848 = ~ _4847;
    assign _4850 = _4848 & _4849;
    assign _4854 = _4850 ? _4853 : _2396;
    assign _4845 = _287 == _1423;
    assign _4859 = _4845 ? _4858 : _4854;
    assign _4860 = _2438 ? _4843 : _4859;
    assign _4839 = g_run + _2396;
    assign _4840 = _4535 ? _4839 : _1282;
    assign _4835 = g_run + _2396;
    assign _4831 = _4535 == g_last;
    assign _4829 = g_run == _1282;
    assign _4830 = ~ _4829;
    assign _4832 = _4830 & _4831;
    assign _4836 = _4832 ? _4835 : _2396;
    assign _4827 = _287 == _1423;
    assign _4841 = _4827 ? _4840 : _4836;
    assign _4624 = _4623 ? _4621 : g_lim_0;
    assign _4625 = g_len_cap_0 ? _4624 : g_lim_0;
    assign _227 = _4625;
    always @(posedge _405) begin
        if (_403)
            g_lim_0 <= _1431;
        else
            g_lim_0 <= _227;
    end
    assign _1698 = { _1431,
                     g_lim_0 };
    assign _229 = host_lane1_frame_bits;
    assign _3936 = g_sr_0[14:0];
    assign _3937 = { _3936,
                     _1827 };
    assign _4626 = _1686 ? _3937 : g_sr_0;
    assign _4627 = _2438 ? g_sr_0 : _4626;
    assign _4628 = _1677 ? _4627 : g_sr_0;
    assign _4630 = _2407 ? _1381 : _4628;
    assign _230 = _4630;
    always @(posedge _405) begin
        if (_403)
            g_sr_0 <= _1381;
        else
            g_sr_0 <= _230;
    end
    assign _4616 = g_sr_0[3:0];
    assign _232 = host_lane1_len_max;
    assign _4617 = _232 < _4616;
    assign _4618 = _4617 ? _232 : _4616;
    assign _4620 = { _1274,
                     _4618,
                     _1282 };
    assign _234 = host_lane1_skip;
    assign _4614 = { _3597,
                     _234 };
    assign _4621 = _4614 + _4620;
    assign _4622 = { _1431,
                     _4621 };
    assign _4623 = _4622 < _229;
    assign _4651 = _4623 ? _2645 : g_len_known_0;
    assign _4637 = g_cnt[5:0];
    assign _4638 = _4637 == _271;
    assign _4633 = g_cnt[15:6];
    assign _4635 = _4633 == _1286;
    assign _4631 = ~ _273;
    assign _236 = host_lane1_len_en;
    assign _4632 = _236 & _4631;
    assign _4636 = _4632 & _4635;
    assign _4639 = _4636 & _4638;
    assign _4641 = _4639 ? _2645 : g_len_cap_0;
    assign _4642 = _1701 ? _4641 : g_len_cap_0;
    assign _4643 = _1686 ? _4642 : g_len_cap_0;
    assign _4644 = _2438 ? g_len_cap_0 : _4643;
    assign _4645 = _1677 ? _4644 : g_len_cap_0;
    assign _4647 = g_len_cap_0 ? _1274 : _4645;
    assign _4649 = _2407 ? _1274 : _4647;
    assign _237 = _4649;
    always @(posedge _405) begin
        if (_403)
            g_len_cap_0 <= _1274;
        else
            g_len_cap_0 <= _237;
    end
    assign _4652 = g_len_cap_0 ? _4651 : g_len_known_0;
    assign _4654 = _2407 ? _1274 : _4652;
    assign _238 = _4654;
    always @(posedge _405) begin
        if (_403)
            g_len_known_0 <= _1274;
        else
            g_len_known_0 <= _238;
    end
    assign _1699 = g_len_known_0 ? _1698 : _229;
    assign _4819 = g_cnt + _5474;
    assign _4820 = _1701 ? _4819 : _4817;
    assign _4821 = _1686 ? _4820 : _4817;
    assign _4794 = _2438 ? _4793 : _1827;
    assign _4532 = _4524[7:7];
    assign _4531 = _4524[6:6];
    assign _4530 = _4524[5:5];
    assign _4529 = _4524[4:4];
    assign _4528 = _4524[3:3];
    assign _4527 = _4524[2:2];
    assign _4526 = _4524[1:1];
    assign _4522 = _4514[7:7];
    assign _4521 = _4514[6:6];
    assign _4520 = _4514[5:5];
    assign _4519 = _4514[4:4];
    assign _4518 = _4514[3:3];
    assign _4517 = _4514[2:2];
    assign _4516 = _4514[1:1];
    assign _2357 = _398[127:120];
    assign _2356 = _398[119:112];
    assign _2355 = _398[111:104];
    assign _2354 = _398[103:96];
    assign _2353 = _398[95:88];
    assign _2352 = _398[87:80];
    assign _2351 = _398[79:72];
    assign _2350 = _398[71:64];
    assign _2349 = _398[63:56];
    assign _2348 = _398[55:48];
    assign _2347 = _398[47:40];
    assign _2346 = _398[39:32];
    assign _2345 = _398[31:24];
    assign _2344 = _398[23:16];
    assign _2343 = _398[15:8];
    assign _2342 = _398[7:0];
    always @* begin
        case (_1783)
        0:
            _2164 <= f_pkt_wa0;
        1:
            _2164 <= f_pkt_wa1;
        2:
            _2164 <= _2163;
        default:
            _2164 <= _2163;
        endcase
    end
    assign _2318 = f_pkt_addr0[11:0];
    assign _4655 = f_pkt_addr0[11:0];
    assign _4656 = f_pkt_acc0 ? _4655 : f_pkt_wa0;
    assign _239 = _4656;
    always @(posedge _405) begin
        if (_403)
            f_pkt_wa0 <= _1438;
        else
            f_pkt_wa0 <= _239;
    end
    assign _2319 = f_pkt_tx_req0 ? _2318 : f_pkt_wa0;
    assign _2315 = f_pkt_addr1[11:0];
    assign _4657 = f_pkt_addr1[11:0];
    assign _4658 = f_pkt_acc1 ? _4657 : f_pkt_wa1;
    assign _240 = _4658;
    always @(posedge _405) begin
        if (_403)
            f_pkt_wa1 <= _1438;
        else
            f_pkt_wa1 <= _240;
    end
    assign _2316 = f_pkt_tx_req1 ? _2315 : f_pkt_wa1;
    assign _1488 = ~ f_sweeping;
    assign _242 = host_pkt_addr;
    assign _1476 = { gnd,
                     _242 };
    assign _1482 = _1476 < _1481;
    assign _1483 = _245 & _1482;
    assign _4662 = ~ _4661;
    assign _4663 = f_pkt_gh & _4662;
    assign _243 = _4663;
    always @(posedge _405) begin
        if (_403)
            _2335 <= _1274;
        else
            _2335 <= _243;
    end
    assign _4690 = _1783 == _1423;
    assign _4691 = f_rmw_go & _4690;
    assign _245 = host_pkt_we;
    assign _4664 = _1489 ? _245 : _4661;
    assign _246 = _4664;
    always @(posedge _405) begin
        if (_403)
            _4661 <= _1274;
        else
            _4661 <= _246;
    end
    assign _4687 = ~ _4661;
    assign _1799 = f_pkt_addr1 < _1481;
    assign _1800 = ~ _1799;
    assign _1794 = { gnd,
                     _1791 };
    assign _248 = host_pkt1_start;
    assign _1793 = { gnd,
                     _248 };
    assign f_pkt_addr1 = _1793 + _1794;
    assign _1796 = f_pkt_addr1[12:12];
    assign _1797 = ~ _1796;
    assign _250 = host_pkt1_len;
    assign _4671 = 12'b000000000001;
    assign _4672 = _1791 + _4671;
    assign _4669 = _1791 + _4671;
    assign _4667 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4670 = _4667 ? _4669 : _1791;
    assign _4673 = f_pkt_acc1 ? _4672 : _4670;
    assign _4675 = _4666 ? _1438 : _4673;
    assign _251 = _4675;
    always @(posedge _405) begin
        if (_403)
            _1791 <= _1438;
        else
            _1791 <= _251;
    end
    assign _1792 = _1791 < _250;
    assign _1798 = _1792 & _1797;
    assign _1801 = _1798 & _1800;
    assign _2295 = ~ _2294;
    assign _2290 = ~ _2289;
    assign _2285 = _1517 | _1495;
    assign _4683 = _4666 ? _2645 : _2283;
    assign _4685 = _4681 ? _1274 : _4683;
    assign _252 = _4685;
    always @(posedge _405) begin
        if (_403)
            _2283 <= _1274;
        else
            _2283 <= _252;
    end
    assign _2279 = ~ _322;
    assign _2280 = _310 & _2279;
    assign _2284 = _2280 & _2283;
    assign _2286 = _2284 & _2285;
    assign _2291 = _2286 & _2290;
    assign _2296 = _2291 & _2295;
    assign f_pkt_tx_req1 = _2296 & _1801;
    assign _2306 = f_pkt_tx_req1 | _2299;
    assign _2307 = ~ _2306;
    assign _2303 = f_pkt_tx_req0 | _2273;
    assign _2304 = ~ _2303;
    assign _2305 = _2252 & _2304;
    assign _2308 = _2305 & _2307;
    assign f_pkt_gh = _2308 & _2311;
    assign _4688 = f_pkt_gh & _4687;
    assign _4692 = _4688 | _4691;
    assign _4694 = _4692 ? _1274 : _2311;
    assign _4696 = _1489 ? _2645 : _4694;
    assign _4698 = f_spec_we ? _1274 : _4696;
    assign _253 = _4698;
    always @(posedge _405) begin
        if (_403)
            _2311 <= _1274;
        else
            _2311 <= _253;
    end
    assign _4699 = _2311 | _2335;
    assign _254 = _4699;
    assign _1484 = _254 | _1483;
    assign _1485 = _256 & _1484;
    assign _1486 = ~ _1485;
    assign _256 = host_pkt_req;
    assign _1487 = _256 & _1486;
    assign _1489 = _1487 & _1488;
    assign _4700 = _1489 ? _242 : _2163;
    assign _257 = _4700;
    always @(posedge _405) begin
        if (_403)
            _2163 <= _1438;
        else
            _2163 <= _257;
    end
    assign _2317 = f_pkt_g1 ? _2316 : _2163;
    assign _2320 = f_pkt_g0 ? _2319 : _2317;
    assign _2321 = f_rmw_go ? _2164 : _2320;
    assign _4701 = _2321[3:0];
    assign _258 = _4701;
    always @(posedge _405) begin
        if (_403)
            _2341 <= _2242;
        else
            _2341 <= _258;
    end
    always @* begin
        case (_2341)
        0:
            _2358 <= _2342;
        1:
            _2358 <= _2343;
        2:
            _2358 <= _2344;
        3:
            _2358 <= _2345;
        4:
            _2358 <= _2346;
        5:
            _2358 <= _2347;
        6:
            _2358 <= _2348;
        7:
            _2358 <= _2349;
        8:
            _2358 <= _2350;
        9:
            _2358 <= _2351;
        10:
            _2358 <= _2352;
        11:
            _2358 <= _2353;
        12:
            _2358 <= _2354;
        13:
            _2358 <= _2355;
        14:
            _2358 <= _2356;
        default:
            _2358 <= _2357;
        endcase
    end
    assign _4705 = _2294 ? _2358 : _4704;
    assign _259 = _4705;
    always @(posedge _405) begin
        if (_403)
            _4704 <= _1431;
        else
            _4704 <= _259;
    end
    assign _260 = _4704;
    assign _4509 = ~ _322;
    assign _4510 = _310 & _4509;
    assign _4511 = _4510 ? _260 : _4302;
    assign _261 = _2289;
    assign _2632 = ~ _261;
    assign _2630 = ~ _322;
    assign _2631 = _310 & _2630;
    assign _2633 = _2631 ? _2632 : _793;
    assign _4513 = _2633 ? _1429 : _4511;
    assign _1829 = g_byte[7:1];
    assign _1830 = { _1827,
                     _1829 };
    assign _1809 = g_byte[6:0];
    assign _1828 = { _1809,
                     _1827 };
    assign _1831 = _264 ? _1830 : _1828;
    assign _4710 = _1710 ? _1831 : _4709;
    assign _4711 = _1701 ? _4710 : _4709;
    assign _4712 = _1686 ? _4711 : _4709;
    assign _4713 = _2438 ? _4709 : _4712;
    assign _4706 = g_data_left ? _4514 : g_byte;
    assign _4707 = _1685 ? g_byte : _4706;
    assign _4708 = _1743 ? _4707 : g_byte;
    assign _4709 = _1735 ? _4708 : g_byte;
    assign _4714 = _1677 ? _4713 : _4709;
    assign _262 = _4714;
    always @(posedge _405) begin
        if (_403)
            g_byte <= _1431;
        else
            g_byte <= _262;
    end
    assign _2627 = g_bitpos == _1282;
    assign _2624 = ~ _1685;
    assign _2625 = _2624 & g_data_left;
    assign _2628 = _2625 & _2627;
    assign _4514 = _2628 ? _4513 : g_byte;
    assign _4515 = _4514[0:0];
    assign _4523 = { _4515,
                     _4516,
                     _4517,
                     _4518,
                     _4519,
                     _4520,
                     _4521,
                     _4522 };
    assign _264 = host_lane1_lsb_first;
    assign _4524 = _264 ? _4514 : _4523;
    assign _4525 = _4524[0:0];
    assign _4722 = g_bitpos + _2396;
    assign _4723 = _1710 ? _4722 : _4720;
    assign _4724 = _1701 ? _4723 : _4720;
    assign _4725 = _1686 ? _4724 : _4720;
    assign _4726 = _2438 ? _4720 : _4725;
    assign _4716 = g_bitpos + _2396;
    assign _4717 = g_data_left ? _4716 : g_bitpos;
    assign _4718 = _1685 ? g_bitpos : _4717;
    assign _4719 = _1743 ? _4718 : g_bitpos;
    assign _4720 = _1735 ? _4719 : g_bitpos;
    assign _4727 = _1677 ? _4726 : _4720;
    assign _4729 = _2407 ? _1282 : _4727;
    assign _265 = _4729;
    always @(posedge _405) begin
        if (_403)
            g_bitpos <= _1282;
        else
            g_bitpos <= _265;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4533 <= _4525;
        1:
            _4533 <= _4526;
        2:
            _4533 <= _4527;
        3:
            _4533 <= _4528;
        4:
            _4533 <= _4529;
        5:
            _4533 <= _4530;
        6:
            _4533 <= _4531;
        default:
            _4533 <= _4532;
        endcase
    end
    assign _267 = host_lane1_crc_inv;
    assign _269 = host_lane1_init;
    assign _4782 = g_crc[30:0];
    assign _4784 = { _4782,
                     _1274 };
    assign _4775 = g_crc[31:31];
    assign _4776 = _1827 ^ _4775;
    assign _4778 = _4776 ? _278 : _2828;
    assign _4772 = g_crc[30:0];
    assign _4774 = { _4772,
                     _1274 };
    assign _4779 = _4774 ^ _4778;
    assign _271 = host_lane1_len_pos;
    assign _4768 = g_cnt[5:0];
    assign _4769 = _4768 < _271;
    assign _4770 = ~ _4769;
    assign _4763 = g_cnt[15:6];
    assign _4765 = _4763 == _1286;
    assign _4766 = ~ _4765;
    assign _273 = host_lane1_crc_resid;
    assign _4762 = ~ _273;
    assign _4767 = _4762 | _4766;
    assign _4771 = _4767 | _4770;
    assign _4780 = _4771 ? _4779 : _4761;
    assign _4781 = _1701 ? _4780 : _4761;
    assign _275 = host_lane1_crc_width;
    assign _4739 = g_left - _3981;
    assign _4740 = _3958 ? _4739 : _4737;
    assign _4741 = _1686 ? _4740 : _4737;
    assign _4742 = _2438 ? _4737 : _4741;
    assign _4733 = g_left - _3981;
    assign _4734 = g_data_left ? g_left : _4733;
    assign _4735 = _1685 ? g_left : _4734;
    assign _4736 = _1743 ? _4735 : g_left;
    assign _4737 = _1735 ? _4736 : g_left;
    assign _4743 = _1677 ? _4742 : _4737;
    assign _4744 = _4731 ? _275 : _4743;
    assign _4746 = _2407 ? _1405 : _4744;
    assign _276 = _4746;
    always @(posedge _405) begin
        if (_403)
            g_left <= _1405;
        else
            g_left <= _276;
    end
    assign _1741 = g_left == _1405;
    assign _1742 = ~ _1741;
    assign _3956 = ~ g_data_left;
    assign _3955 = _1677 & _1686;
    assign _3957 = _3955 & _3956;
    assign _3958 = _3957 & _1742;
    assign _4785 = _3958 ? _4784 : _4781;
    assign _4786 = _1686 ? _4785 : _4761;
    assign _4787 = _2438 ? _4761 : _4786;
    assign _278 = host_lane1_poly;
    assign _4753 = g_crc[31:31];
    assign _4754 = _4535 ^ _4753;
    assign _4756 = _4754 ? _278 : _2828;
    assign _4750 = g_crc[30:0];
    assign _4752 = { _4750,
                     _1274 };
    assign _4757 = _4752 ^ _4756;
    assign _4747 = g_crc[30:0];
    assign _4749 = { _4747,
                     _1274 };
    assign _4758 = g_data_left ? _4757 : _4749;
    assign _4759 = _1685 ? g_crc : _4758;
    assign _4760 = _1743 ? _4759 : g_crc;
    assign _4761 = _1735 ? _4760 : g_crc;
    assign _4788 = _1677 ? _4787 : _4761;
    assign _4789 = _2407 ? _269 : _4788;
    assign _4791 = _2405 ? _2828 : _4789;
    assign _279 = _4791;
    always @(posedge _405) begin
        if (_403)
            g_crc <= _2828;
        else
            g_crc <= _279;
    end
    assign _3962 = g_crc[31:31];
    assign _3963 = _3962 ^ _267;
    assign _4534 = g_data_left ? _4533 : _3963;
    assign _4535 = _1685 ? _2435 : _4534;
    assign _4792 = _1743 ? _4535 : g_last;
    assign _4793 = _1735 ? _4792 : g_last;
    assign _4795 = _1677 ? _4794 : _4793;
    assign _4797 = _2407 ? _2645 : _4795;
    assign _280 = _4797;
    always @(posedge _405) begin
        if (_403)
            g_last <= vdd;
        else
            g_last <= _280;
    end
    assign _2434 = ~ g_last;
    assign _2431 = _287 == _1422;
    assign _2435 = _2431 ? _2434 : gnd;
    assign _4799 = _316 == _1422;
    assign _4800 = _4799 ? _1508 : g_prev;
    assign _4801 = _1677 ? _4800 : g_prev;
    assign _4803 = _2407 ? _2645 : _4801;
    assign _281 = _4803;
    always @(posedge _405) begin
        if (_403)
            g_prev <= vdd;
        else
            g_prev <= _281;
    end
    assign _1826 = _1508 == g_prev;
    assign _4804 = _1606 ? _1508 : _1822;
    assign _4805 = _1677 ? _1822 : _4804;
    assign _282 = _4805;
    always @(posedge _405) begin
        if (_403)
            _1822 <= _1274;
        else
            _1822 <= _282;
    end
    assign _1818 = ~ _1606;
    assign _4807 = _1606 ? _2645 : _1816;
    assign _4809 = _1677 ? _1274 : _4807;
    assign _4811 = _2407 ? _1274 : _4809;
    assign _283 = _4811;
    always @(posedge _405) begin
        if (_403)
            _1816 <= _1274;
        else
            _1816 <= _283;
    end
    assign _1812 = ~ _320;
    assign _1813 = _1519 & _1812;
    assign _1817 = _1813 & _1816;
    assign _1819 = _1817 & _1818;
    assign _1823 = _1819 ? _1822 : _1508;
    assign _1811 = _316 == _1422;
    assign _1827 = _1811 ? _1826 : _1823;
    assign _2436 = _1827 == _2435;
    assign _2437 = ~ _2436;
    assign _2438 = _1685 & _2437;
    assign _4822 = _2438 ? _4817 : _4821;
    assign _4813 = g_cnt + _5474;
    assign _4814 = g_data_left ? _4813 : g_cnt;
    assign _4815 = _1685 ? g_cnt : _4814;
    assign _4816 = _1743 ? _4815 : g_cnt;
    assign _4817 = _1735 ? _4816 : g_cnt;
    assign _4823 = _1677 ? _4822 : _4817;
    assign _4825 = _2407 ? _1381 : _4823;
    assign _284 = _4825;
    always @(posedge _405) begin
        if (_403)
            g_cnt <= _1381;
        else
            g_cnt <= _284;
    end
    assign g_data_left = g_cnt < _1699;
    assign _1736 = _1685 | g_data_left;
    assign _1743 = _1736 | _1742;
    assign _4842 = _1743 ? _4841 : g_run;
    assign _4843 = _1735 ? _4842 : g_run;
    assign _4861 = _1677 ? _4860 : _4843;
    assign _4863 = _2407 ? _1282 : _4861;
    assign _285 = _4863;
    always @(posedge _405) begin
        if (_403)
            g_run <= _1282;
        else
            g_run <= _285;
    end
    assign _1684 = g_run == _226;
    assign _287 = host_lane1_stuff;
    assign _1679 = _287 == _3597;
    assign _1680 = ~ _1679;
    assign _1685 = _1680 & _1684;
    assign _1686 = ~ _1685;
    assign _1687 = _1677 & _1686;
    assign _1701 = _1687 & g_data_left;
    assign _1710 = _1701 & _1709;
    assign _1716 = _1710 & _1715;
    assign _1761 = _1716 | _1760;
    assign f_pkt_push1 = _1761 & _1762;
    assign _1788 = f_pkt_push1 & _1787;
    assign f_pkt_acc1 = _1788 & _1801;
    assign _4867 = f_pkt_acc1 ? _2645 : _4865;
    assign _4869 = f_spec_we ? _1274 : _4867;
    assign _288 = _4869;
    always @(posedge _405) begin
        if (_403)
            f_pkt_wv1 <= _1274;
        else
            f_pkt_wv1 <= _288;
    end
    assign _2298 = _310 & _322;
    assign _2299 = _2298 & f_pkt_wv1;
    assign _4916 = f_pkt_g1 & _2299;
    assign _2272 = _360 & _376;
    assign _2273 = _2272 & f_pkt_wv0;
    assign _1478 = 7'b1000000;
    assign _4873 = _1478 < _290;
    assign _290 = host_spec_locs;
    assign _4871 = _290 == _1418;
    assign _4874 = _4871 | _4873;
    assign _4876 = _4874 ? _1478 : _290;
    assign _4877 = f_spec_we ? _4876 : _1479;
    assign _291 = _4877;
    always @(posedge _405) begin
        if (_403)
            _1479 <= _1478;
        else
            _1479 <= _291;
    end
    assign _1481 = { _1479,
                     _1405 };
    assign _2120 = f_pkt_addr0 < _1481;
    assign _2121 = ~ _2120;
    assign _2115 = { gnd,
                     _2112 };
    assign _293 = host_pkt0_start;
    assign _2114 = { gnd,
                     _293 };
    assign f_pkt_addr0 = _2114 + _2115;
    assign _2117 = f_pkt_addr0[12:12];
    assign _2118 = ~ _2117;
    assign _295 = host_pkt0_len;
    assign _4896 = _2112 + _4671;
    assign _4893 = _2112 + _4671;
    assign _4891 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4894 = _4891 ? _4893 : _2112;
    assign _4880 = f_pkt_g1 ? _1422 : _1423;
    assign _4882 = f_pkt_g0 ? _3597 : _4880;
    assign _296 = _4882;
    always @(posedge _405) begin
        if (_403)
            _1783 <= _3597;
        else
            _1783 <= _296;
    end
    assign _2106 = _1783 == _3597;
    assign _1779 = ~ _1778;
    assign f_rmw_go = _1770 & _1779;
    assign f_pkt_wr0 = f_rmw_go & _2106;
    assign _4884 = f_pkt_wr0 ? _1274 : f_pkt_wv0;
    assign _4886 = f_pkt_acc0 ? _2645 : _4884;
    assign _4888 = f_spec_we ? _1274 : _4886;
    assign _297 = _4888;
    always @(posedge _405) begin
        if (_403)
            f_pkt_wv0 <= _1274;
        else
            f_pkt_wv0 <= _297;
    end
    assign _2104 = ~ f_pkt_wv0;
    assign _2108 = _2104 | f_pkt_wr0;
    assign _2099 = _360 & _376;
    assign f_pkt_push0 = _2098 & _2099;
    assign _2109 = f_pkt_push0 & _2108;
    assign f_pkt_acc0 = _2109 & _2122;
    assign _4897 = f_pkt_acc0 ? _4896 : _4894;
    assign _4899 = _4890 ? _1438 : _4897;
    assign _298 = _4899;
    always @(posedge _405) begin
        if (_403)
            _2112 <= _1438;
        else
            _2112 <= _298;
    end
    assign _2113 = _2112 < _295;
    assign _2119 = _2113 & _2118;
    assign _2122 = _2119 & _2121;
    assign _4906 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4908 = _4890 ? _1274 : _4906;
    assign _4910 = _4905 ? _1274 : _4908;
    assign _299 = _4910;
    always @(posedge _405) begin
        if (_403)
            _2268 <= _1274;
        else
            _2268 <= _299;
    end
    assign _2269 = ~ _2268;
    assign _2264 = ~ _2263;
    assign _2259 = _1857 | _1835;
    assign _4912 = _4890 ? _2645 : _2257;
    assign _4914 = _4905 ? _1274 : _4912;
    assign _300 = _4914;
    always @(posedge _405) begin
        if (_403)
            _2257 <= _1274;
        else
            _2257 <= _300;
    end
    assign _2253 = ~ _376;
    assign _2254 = _360 & _2253;
    assign _2258 = _2254 & _2257;
    assign _2260 = _2258 & _2259;
    assign _2265 = _2260 & _2264;
    assign _2270 = _2265 & _2269;
    assign f_pkt_tx_req0 = _2270 & _2122;
    assign _2274 = f_pkt_tx_req0 | _2273;
    assign f_pkt_g0 = _2252 & _2274;
    assign _4915 = f_pkt_g0 & _2273;
    assign _4917 = _4915 | _4916;
    assign _4919 = _4917 | _4918;
    assign _302 = host_spec_locs_we;
    assign f_spec_we = _302 & _1456;
    assign _4921 = f_spec_we ? _1274 : _4919;
    assign _303 = _4921;
    always @(posedge _405) begin
        if (_403)
            _1770 <= _1274;
        else
            _1770 <= _303;
    end
    assign _2251 = ~ _1770;
    assign _1776 = ~ f_sweeping;
    assign _305 = host_rec_we;
    assign _1775 = _305 & _1456;
    assign f_store_we = _1775 & _1776;
    assign _1772 = f_beat < _2384;
    assign f_fetch_rd = f_in_fetch & _1772;
    assign _1774 = f_fetch_rd | f_sweeping;
    assign _1778 = _1774 | f_store_we;
    assign _2250 = ~ _1778;
    assign _2252 = _2250 & _2251;
    assign _2278 = _2252 & _2277;
    assign f_pkt_g1 = _2278 & _2300;
    assign _4922 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4924 = _4666 ? _1274 : _4922;
    assign _4926 = _4681 ? _1274 : _4924;
    assign _306 = _4926;
    always @(posedge _405) begin
        if (_403)
            _2294 <= _1274;
        else
            _2294 <= _306;
    end
    assign _4931 = _2294 ? _2645 : _2289;
    assign _4927 = ~ _322;
    assign _4928 = _310 & _4927;
    assign _4929 = _4928 & _2635;
    assign _4933 = _4929 ? _1274 : _4931;
    assign _4666 = _377 == _2690;
    assign _4935 = _4666 ? _1274 : _4933;
    assign _4679 = _377 == _2384;
    assign _4677 = _377 == _2689;
    assign _4680 = _4677 | _4679;
    assign _4681 = _4680 | _412;
    assign _4937 = _4681 ? _1274 : _4935;
    assign _307 = _4937;
    always @(posedge _405) begin
        if (_403)
            _2289 <= _1274;
        else
            _2289 <= _307;
    end
    assign _4939 = _2289 | _4938;
    assign _308 = _4939;
    assign _1720 = ~ _322;
    assign _310 = host_pkt1_en;
    assign _1721 = _310 & _1720;
    assign _1722 = _1517 & _1721;
    assign _1723 = _1722 & _308;
    assign _4563 = _1517 & _1515;
    assign _4562 = _1495 | _832;
    assign _4564 = _4562 | _4563;
    assign _4565 = _4564 | _1723;
    assign _4567 = _4565 & _4566;
    assign _4950 = _4567 ? _4949 : g_ph;
    assign _4952 = _2407 ? _1381 : _4950;
    assign _311 = _4952;
    always @(posedge _405) begin
        if (_403)
            g_ph <= _1381;
        else
            g_ph <= _311;
    end
    assign _1627 = g_ph < _1612;
    assign _1557 = _1549[7:7];
    assign _1556 = _1549[6:6];
    assign _1555 = _1549[5:5];
    assign _1554 = _1549[4:4];
    assign _1553 = _1549[3:3];
    assign _1552 = _1549[2:2];
    assign _1551 = _1549[1:1];
    assign _1550 = _1549[0:0];
    always @* begin
        case (_318)
        0:
            _1558 <= _1550;
        1:
            _1558 <= _1551;
        2:
            _1558 <= _1552;
        3:
            _1558 <= _1553;
        4:
            _1558 <= _1554;
        5:
            _1558 <= _1555;
        6:
            _1558 <= _1556;
        default:
            _1558 <= _1557;
        endcase
    end
    always @(posedge _405) begin
        if (_403)
            _1561 <= _1274;
        else
            _1561 <= _1558;
    end
    assign _1562 = _1561 == _1508;
    assign _1581 = ~ g_hoff;
    assign _1582 = _1581 & _1562;
    assign _1630 = _1582 ? _1629 : _1627;
    assign _1621 = _1586[17:0];
    assign _1619 = _1586[18:18];
    assign _1620 = ~ _1619;
    assign _1622 = { _1620,
                     _1621 };
    assign _1617 = _1614[17:0];
    assign _1608 = _314[15:1];
    assign _1609 = { _1274,
                     _1608 };
    always @(posedge _405) begin
        if (_403)
            _1612 <= _1381;
        else
            _1612 <= _1609;
    end
    assign _1614 = { gnd,
                     _1612,
                     _1422 };
    assign _1615 = _1614[18:18];
    assign _1616 = ~ _1615;
    assign _1618 = { _1616,
                     _1617 };
    assign _1623 = _1618 < _1622;
    assign _4953 = _1623 | _1630;
    assign _4954 = _1606 & _4953;
    assign _4959 = _4954 ? _4958 : _4957;
    assign _4961 = _2407 ? _1274 : _4959;
    assign _312 = _4961;
    always @(posedge _405) begin
        if (_403)
            g_hoff <= _1274;
        else
            g_hoff <= _312;
    end
    assign _1564 = g_hoff & _1563;
    assign _1580 = _1564 ? _1579 : _1578;
    assign _1586 = { _1580,
                     _1585,
                     vdd };
    assign _1587 = _1586[18:18];
    assign _1588 = ~ _1587;
    assign _1590 = { _1588,
                     _1589 };
    assign _1542 = _1539[17:0];
    assign _1535 = { _1282,
                     _314 };
    assign _314 = host_lane1_div_int;
    assign _1528 = _314[15:1];
    assign _1529 = { _1274,
                     _1528 };
    assign _1530 = { _1282,
                     _1529 };
    assign _1531 = _1530[16:0];
    assign _1533 = { _1531,
                     _3597 };
    assign _1536 = _1533 - _1535;
    always @(posedge _405) begin
        if (_403)
            _1539 <= _1935;
        else
            _1539 <= _1536;
    end
    assign _1540 = _1539[18:18];
    assign _1541 = ~ _1540;
    assign _1543 = { _1541,
                     _1542 };
    assign _1591 = _1543 < _1590;
    assign _1605 = _1591 & _1604;
    assign _832 = g_mode == _2797;
    assign _1524 = _1495 | _832;
    assign _1523 = _1515 & _1519;
    assign _1525 = _1523 & _1524;
    assign _1606 = _1525 & _1605;
    assign _1624 = _1606 & _1623;
    assign _1626 = _1624 & _1625;
    assign _1652 = _1626 ? _1651 : _1650;
    assign _316 = host_lane1_code;
    assign _1519 = _316 == _1423;
    assign _1520 = ~ _1519;
    assign _1517 = g_mode == _1422;
    assign _1521 = _1517 | _1520;
    assign _1514 = ~ _320;
    always @(posedge _405) begin
        if (_403)
            _1511 <= _1274;
        else
            _1511 <= _1508;
    end
    assign _1504 = _447[7:7];
    assign _1503 = _447[6:6];
    assign _1502 = _447[5:5];
    assign _1501 = _447[4:4];
    assign _1500 = _447[3:3];
    assign _1499 = _447[2:2];
    assign _1498 = _447[1:1];
    assign _1497 = _447[0:0];
    assign _318 = host_lane1_data_pin;
    always @* begin
        case (_318)
        0:
            _1505 <= _1497;
        1:
            _1505 <= _1498;
        2:
            _1505 <= _1499;
        3:
            _1505 <= _1500;
        4:
            _1505 <= _1501;
        5:
            _1505 <= _1502;
        6:
            _1505 <= _1503;
        default:
            _1505 <= _1504;
        endcase
    end
    always @(posedge _405) begin
        if (_403)
            _1508 <= _1274;
        else
            _1508 <= _1505;
    end
    assign _1512 = _1508 ^ _1511;
    assign _1513 = _322 & _1512;
    assign _1515 = _1513 & _1514;
    assign _1522 = _1515 & _1521;
    assign _1655 = _1522 ? _1654 : _1652;
    assign _320 = host_lane1_clk_pin_en;
    assign _1676 = _320 ? _1675 : _1655;
    assign _322 = host_lane1_dir;
    assign _1496 = _1495 & _322;
    assign _1677 = _1496 & _1676;
    assign _5023 = _1677 ? _5022 : _4971;
    assign _1718 = _377 == _2689;
    assign _5025 = _1718 ? _3597 : _5023;
    assign _4731 = _377 == _2688;
    assign _5032 = _4731 ? _5031 : _5025;
    assign _2407 = _377 == _2690;
    assign _5039 = _2407 ? _5038 : _5032;
    assign _2404 = _377 == _2384;
    assign _2405 = _2404 | _412;
    assign _5041 = _2405 ? _3597 : _5039;
    assign _323 = _5041;
    always @(posedge _405) begin
        if (_403)
            g_mode <= _3597;
        else
            g_mode <= _323;
    end
    assign _1495 = g_mode == _1423;
    assign _1724 = _1495 | _1723;
    assign _1726 = _1724 & _1725;
    assign _1735 = _1726 & _1734;
    assign _2629 = _1735 & _2628;
    assign _2635 = _2629 & _2634;
    assign _2639 = _2635 & _2638;
    assign _2620 = ~ _376;
    assign _2621 = _360 & _2620;
    assign _2622 = ~ _2621;
    assign _2623 = _2619 & _2622;
    assign _2640 = _2623 | _2639;
    assign _2605 = _2601 == _1423;
    assign _2603 = _2601 == _1422;
    assign _2606 = _2603 | _2605;
    assign _5042 = f_act_en & _2606;
    assign _5043 = _5042 | _2640;
    assign _324 = _5043;
    assign _5045 = _324 & _5044;
    assign _5048 = _5045 ? _5047 : _4100;
    assign _325 = _5048;
    always @(posedge _405) begin
        if (_403)
            _4100 <= _2808;
        else
            _4100 <= _325;
    end
    always @* begin
        case (_4100)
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
    assign _4096 = ~ _376;
    assign _4097 = _360 & _4096;
    assign _4303 = _4097 ? _202 : _4302;
    assign _326 = _2263;
    assign _2616 = ~ _326;
    assign _2614 = ~ _376;
    assign _2615 = _360 & _2614;
    assign _2617 = _2615 ? _2616 : _793;
    assign _4305 = _2617 ? _1429 : _4303;
    assign _2150 = g_byte_0[7:1];
    assign _2151 = { _2148,
                     _2150 };
    assign _2130 = g_byte_0[6:0];
    assign _2149 = { _2130,
                     _2148 };
    assign _2152 = _329 ? _2151 : _2149;
    assign _5053 = _2047 ? _2152 : _5052;
    assign _5054 = _2038 ? _5053 : _5052;
    assign _5055 = _2023 ? _5054 : _5052;
    assign _5056 = _2395 ? _5052 : _5055;
    assign _5049 = g_data_left_0 ? _4306 : g_byte_0;
    assign _5050 = _2022 ? g_byte_0 : _5049;
    assign _5051 = _2080 ? _5050 : g_byte_0;
    assign _5052 = _2072 ? _5051 : g_byte_0;
    assign _5057 = _2014 ? _5056 : _5052;
    assign _327 = _5057;
    always @(posedge _405) begin
        if (_403)
            g_byte_0 <= _1431;
        else
            g_byte_0 <= _327;
    end
    assign _4306 = _2612 ? _4305 : g_byte_0;
    assign _4307 = _4306[0:0];
    assign _4315 = { _4307,
                     _4308,
                     _4309,
                     _4310,
                     _4311,
                     _4312,
                     _4313,
                     _4314 };
    assign _329 = host_lane0_lsb_first;
    assign _4316 = _329 ? _4306 : _4315;
    assign _4317 = _4316[0:0];
    assign _5065 = g_bitpos_0 + _2396;
    assign _5066 = _2047 ? _5065 : _5063;
    assign _5067 = _2038 ? _5066 : _5063;
    assign _5068 = _2023 ? _5067 : _5063;
    assign _5069 = _2395 ? _5063 : _5068;
    assign _5059 = g_bitpos_0 + _2396;
    assign _5060 = g_data_left_0 ? _5059 : g_bitpos_0;
    assign _5061 = _2022 ? g_bitpos_0 : _5060;
    assign _5062 = _2080 ? _5061 : g_bitpos_0;
    assign _5063 = _2072 ? _5062 : g_bitpos_0;
    assign _5070 = _2014 ? _5069 : _5063;
    assign _5072 = _2364 ? _1282 : _5070;
    assign _330 = _5072;
    always @(posedge _405) begin
        if (_403)
            g_bitpos_0 <= _1282;
        else
            g_bitpos_0 <= _330;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4325 <= _4317;
        1:
            _4325 <= _4318;
        2:
            _4325 <= _4319;
        3:
            _4325 <= _4320;
        4:
            _4325 <= _4321;
        5:
            _4325 <= _4322;
        6:
            _4325 <= _4323;
        default:
            _4325 <= _4324;
        endcase
    end
    assign _332 = host_lane0_crc_inv;
    assign _334 = host_lane0_init;
    assign _5125 = g_crc_0[30:0];
    assign _5127 = { _5125,
                     _1274 };
    assign _5118 = g_crc_0[31:31];
    assign _5119 = _2148 ^ _5118;
    assign _5121 = _5119 ? _343 : _2828;
    assign _5115 = g_crc_0[30:0];
    assign _5117 = { _5115,
                     _1274 };
    assign _5122 = _5117 ^ _5121;
    assign _336 = host_lane0_len_pos;
    assign _5111 = g_cnt_0[5:0];
    assign _5112 = _5111 < _336;
    assign _5113 = ~ _5112;
    assign _5106 = g_cnt_0[15:6];
    assign _5108 = _5106 == _1286;
    assign _5109 = ~ _5108;
    assign _338 = host_lane0_crc_resid;
    assign _5105 = ~ _338;
    assign _5110 = _5105 | _5109;
    assign _5114 = _5110 | _5113;
    assign _5123 = _5114 ? _5122 : _5104;
    assign _5124 = _2038 ? _5123 : _5104;
    assign _340 = host_lane0_crc_width;
    assign _5082 = g_left_0 - _3981;
    assign _5083 = _4034 ? _5082 : _5080;
    assign _5084 = _2023 ? _5083 : _5080;
    assign _5085 = _2395 ? _5080 : _5084;
    assign _5076 = g_left_0 - _3981;
    assign _5077 = g_data_left_0 ? g_left_0 : _5076;
    assign _5078 = _2022 ? g_left_0 : _5077;
    assign _5079 = _2080 ? _5078 : g_left_0;
    assign _5080 = _2072 ? _5079 : g_left_0;
    assign _5086 = _2014 ? _5085 : _5080;
    assign _5087 = _5074 ? _340 : _5086;
    assign _5089 = _2364 ? _1405 : _5087;
    assign _341 = _5089;
    always @(posedge _405) begin
        if (_403)
            g_left_0 <= _1405;
        else
            g_left_0 <= _341;
    end
    assign _2078 = g_left_0 == _1405;
    assign _2079 = ~ _2078;
    assign _4032 = ~ g_data_left_0;
    assign _4031 = _2014 & _2023;
    assign _4033 = _4031 & _4032;
    assign _4034 = _4033 & _2079;
    assign _5128 = _4034 ? _5127 : _5124;
    assign _2023 = ~ _2022;
    assign _5129 = _2023 ? _5128 : _5104;
    assign _5130 = _2395 ? _5104 : _5129;
    assign _343 = host_lane0_poly;
    assign _5096 = g_crc_0[31:31];
    assign _5097 = _4327 ^ _5096;
    assign _5099 = _5097 ? _343 : _2828;
    assign _5093 = g_crc_0[30:0];
    assign _5095 = { _5093,
                     _1274 };
    assign _5100 = _5095 ^ _5099;
    assign _5090 = g_crc_0[30:0];
    assign _5092 = { _5090,
                     _1274 };
    assign _5101 = g_data_left_0 ? _5100 : _5092;
    assign _5102 = _2022 ? g_crc_0 : _5101;
    assign _5103 = _2080 ? _5102 : g_crc_0;
    assign _5104 = _2072 ? _5103 : g_crc_0;
    assign _5131 = _2014 ? _5130 : _5104;
    assign _5132 = _2364 ? _334 : _5131;
    assign _5134 = _2362 ? _2828 : _5132;
    assign _344 = _5134;
    always @(posedge _405) begin
        if (_403)
            g_crc_0 <= _2828;
        else
            g_crc_0 <= _344;
    end
    assign _4038 = g_crc_0[31:31];
    assign _4039 = _4038 ^ _332;
    assign _4326 = g_data_left_0 ? _4325 : _4039;
    assign _4327 = _2022 ? _2392 : _4326;
    assign _5135 = _2080 ? _4327 : g_last_0;
    assign _5136 = _2072 ? _5135 : g_last_0;
    assign _5138 = _2014 ? _5137 : _5136;
    assign _5140 = _2364 ? _2645 : _5138;
    assign _345 = _5140;
    always @(posedge _405) begin
        if (_403)
            g_last_0 <= vdd;
        else
            g_last_0 <= _345;
    end
    assign _2391 = ~ g_last_0;
    assign _2388 = _352 == _1422;
    assign _2392 = _2388 ? _2391 : gnd;
    assign _5142 = _370 == _1422;
    assign _5143 = _5142 ? _1848 : g_prev_0;
    assign _5144 = _2014 ? _5143 : g_prev_0;
    assign _5146 = _2364 ? _2645 : _5144;
    assign _346 = _5146;
    always @(posedge _405) begin
        if (_403)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _346;
    end
    assign _2147 = _1848 == g_prev_0;
    assign _5147 = _1943 ? _1848 : _2143;
    assign _5148 = _2014 ? _2143 : _5147;
    assign _347 = _5148;
    always @(posedge _405) begin
        if (_403)
            _2143 <= _1274;
        else
            _2143 <= _347;
    end
    assign _2139 = ~ _1943;
    assign _5150 = _1943 ? _2645 : _2137;
    assign _5152 = _2014 ? _1274 : _5150;
    assign _5154 = _2364 ? _1274 : _5152;
    assign _348 = _5154;
    always @(posedge _405) begin
        if (_403)
            _2137 <= _1274;
        else
            _2137 <= _348;
    end
    assign _2133 = ~ _372;
    assign _2134 = _1859 & _2133;
    assign _2138 = _2134 & _2137;
    assign _2140 = _2138 & _2139;
    assign _2144 = _2140 ? _2143 : _1848;
    assign _2132 = _370 == _1422;
    assign _2148 = _2132 ? _2147 : _2144;
    assign _2393 = _2148 == _2392;
    assign _2394 = ~ _2393;
    assign _2395 = _2022 & _2394;
    assign _5165 = _2395 ? _5160 : _5164;
    assign _5156 = g_cnt_0 + _5474;
    assign _5157 = g_data_left_0 ? _5156 : g_cnt_0;
    assign _5158 = _2022 ? g_cnt_0 : _5157;
    assign _5159 = _2080 ? _5158 : g_cnt_0;
    assign _5160 = _2072 ? _5159 : g_cnt_0;
    assign _5166 = _2014 ? _5165 : _5160;
    assign _5168 = _2364 ? _1381 : _5166;
    assign _349 = _5168;
    always @(posedge _405) begin
        if (_403)
            g_cnt_0 <= _1381;
        else
            g_cnt_0 <= _349;
    end
    assign g_data_left_0 = g_cnt_0 < _2036;
    assign _2073 = _2022 | g_data_left_0;
    assign _2080 = _2073 | _2079;
    assign _5185 = _2080 ? _5184 : g_run_0;
    assign _5186 = _2072 ? _5185 : g_run_0;
    assign _5204 = _2014 ? _5203 : _5186;
    assign _5206 = _2364 ? _1282 : _5204;
    assign _350 = _5206;
    always @(posedge _405) begin
        if (_403)
            g_run_0 <= _1282;
        else
            g_run_0 <= _350;
    end
    assign _2021 = g_run_0 == _188;
    assign _352 = host_lane0_stuff;
    assign _2016 = _352 == _3597;
    assign _2017 = ~ _2016;
    assign _2022 = _2017 & _2021;
    assign _2608 = ~ _2022;
    assign _2609 = _2608 & g_data_left_0;
    assign _2612 = _2609 & _2611;
    assign _2010 = ~ _2004;
    assign _2011 = _2007 & _2010;
    always @(posedge _405) begin
        if (_403)
            _2007 <= _1274;
        else
            _2007 <= _2004;
    end
    assign _2008 = ~ _2007;
    assign _2000 = _447[7:7];
    assign _1999 = _447[6:6];
    assign _1998 = _447[5:5];
    assign _1997 = _447[4:4];
    assign _1996 = _447[3:3];
    assign _1995 = _447[2:2];
    assign _1994 = _447[1:1];
    assign _1993 = _447[0:0];
    assign _354 = host_lane0_clk_pin;
    always @* begin
        case (_354)
        0:
            _2001 <= _1993;
        1:
            _2001 <= _1994;
        2:
            _2001 <= _1995;
        3:
            _2001 <= _1996;
        4:
            _2001 <= _1997;
        5:
            _2001 <= _1998;
        6:
            _2001 <= _1999;
        default:
            _2001 <= _2000;
        endcase
    end
    always @(posedge _405) begin
        if (_403)
            _2004 <= _1274;
        else
            _2004 <= _2001;
    end
    assign _2009 = _2004 & _2008;
    assign _356 = host_lane0_clk_edge;
    assign _2012 = _356 ? _2011 : _2009;
    assign _2068 = g_ph_0 == _1381;
    assign _1968 = _1943 & _1967;
    assign _1969 = _1968 & g_hoff_0;
    assign _2065 = ~ _1969;
    assign _2064 = ~ _1963;
    assign _2066 = _2064 & _2065;
    assign _2069 = _2066 & _2068;
    assign _2070 = _1862 ? vdd : _2069;
    assign _2071 = _372 ? _2012 : _2070;
    assign _2062 = ~ _376;
    assign _2061 = _1835 | _2060;
    assign _2063 = _2061 & _2062;
    assign _2072 = _2063 & _2071;
    assign _2613 = _2072 & _2612;
    assign _2619 = _2613 & _2618;
    assign _5207 = ~ _376;
    assign _5208 = _360 & _5207;
    assign _5209 = _5208 & _2619;
    assign _5213 = _5209 ? _1274 : _5211;
    assign _4890 = _377 == _2396;
    assign _5215 = _4890 ? _1274 : _5213;
    assign _4903 = _377 == _2384;
    assign _4901 = _377 == _2383;
    assign _4904 = _4901 | _4903;
    assign _4905 = _4904 | _412;
    assign _5217 = _4905 ? _1274 : _5215;
    assign _357 = _5217;
    always @(posedge _405) begin
        if (_403)
            _2263 <= _1274;
        else
            _2263 <= _357;
    end
    assign _5219 = _2263 | _5218;
    assign _358 = _5219;
    assign _2057 = ~ _376;
    assign _360 = host_pkt0_en;
    assign _2058 = _360 & _2057;
    assign _2059 = _1857 & _2058;
    assign _2060 = _2059 & _358;
    assign _4355 = _1857 & _1855;
    assign _4354 = _1835 | _818;
    assign _4356 = _4354 | _4355;
    assign _4357 = _4356 | _2060;
    assign _4359 = _4357 & _4358;
    assign _5230 = _4359 ? _5229 : g_ph_0;
    assign _5232 = _2364 ? _1381 : _5230;
    assign _361 = _5232;
    always @(posedge _405) begin
        if (_403)
            g_ph_0 <= _1381;
        else
            g_ph_0 <= _361;
    end
    assign _1964 = g_ph_0 < _1949;
    assign _1894 = _1549[7:7];
    assign _1893 = _1549[6:6];
    assign _1892 = _1549[5:5];
    assign _1891 = _1549[4:4];
    assign _1890 = _1549[3:3];
    assign _1889 = _1549[2:2];
    assign _1888 = _1549[1:1];
    assign _363 = pins_hn;
    always @(posedge _405) begin
        if (_403)
            _1549 <= _1431;
        else
            _1549 <= _363;
    end
    assign _1887 = _1549[0:0];
    always @* begin
        case (_368)
        0:
            _1895 <= _1887;
        1:
            _1895 <= _1888;
        2:
            _1895 <= _1889;
        3:
            _1895 <= _1890;
        4:
            _1895 <= _1891;
        5:
            _1895 <= _1892;
        6:
            _1895 <= _1893;
        default:
            _1895 <= _1894;
        endcase
    end
    always @(posedge _405) begin
        if (_403)
            _1898 <= _1274;
        else
            _1898 <= _1895;
    end
    assign _1899 = _1898 == _1848;
    assign _1918 = ~ g_hoff_0;
    assign _1919 = _1918 & _1899;
    assign _1967 = _1919 ? _1966 : _1964;
    assign _1958 = _1923[17:0];
    assign _1956 = _1923[18:18];
    assign _1957 = ~ _1956;
    assign _1959 = { _1957,
                     _1958 };
    assign _1954 = _1951[17:0];
    assign _1945 = _366[15:1];
    assign _1946 = { _1274,
                     _1945 };
    always @(posedge _405) begin
        if (_403)
            _1949 <= _1381;
        else
            _1949 <= _1946;
    end
    assign _1951 = { gnd,
                     _1949,
                     _1422 };
    assign _1952 = _1951[18:18];
    assign _1953 = ~ _1952;
    assign _1955 = { _1953,
                     _1954 };
    assign _1960 = _1955 < _1959;
    assign _5233 = _1960 | _1967;
    assign _5234 = _1943 & _5233;
    assign _5239 = _5234 ? _5238 : _5237;
    assign _5241 = _2364 ? _1274 : _5239;
    assign _364 = _5241;
    always @(posedge _405) begin
        if (_403)
            g_hoff_0 <= _1274;
        else
            g_hoff_0 <= _364;
    end
    assign _1901 = g_hoff_0 & _1900;
    assign _1917 = _1901 ? _1916 : _1915;
    assign _1923 = { _1917,
                     _1922,
                     vdd };
    assign _1924 = _1923[18:18];
    assign _1925 = ~ _1924;
    assign _1927 = { _1925,
                     _1926 };
    assign _1882 = _1879[17:0];
    assign _1875 = { _1282,
                     _366 };
    assign _366 = host_lane0_div_int;
    assign _1868 = _366[15:1];
    assign _1869 = { _1274,
                     _1868 };
    assign _1870 = { _1282,
                     _1869 };
    assign _1871 = _1870[16:0];
    assign _1873 = { _1871,
                     _3597 };
    assign _1876 = _1873 - _1875;
    always @(posedge _405) begin
        if (_403)
            _1879 <= _1935;
        else
            _1879 <= _1876;
    end
    assign _1880 = _1879[18:18];
    assign _1881 = ~ _1880;
    assign _1883 = { _1881,
                     _1882 };
    assign _1928 = _1883 < _1927;
    assign _1942 = _1928 & _1941;
    assign _818 = g_mode_0 == _2797;
    assign _1864 = _1835 | _818;
    assign _1863 = _1855 & _1859;
    assign _1865 = _1863 & _1864;
    assign _1943 = _1865 & _1942;
    assign _1961 = _1943 & _1960;
    assign _1963 = _1961 & _1962;
    assign _1989 = _1963 ? _1988 : _1987;
    assign _1859 = _370 == _1423;
    assign _1860 = ~ _1859;
    assign _1857 = g_mode_0 == _1422;
    assign _1861 = _1857 | _1860;
    assign _1854 = ~ _372;
    always @(posedge _405) begin
        if (_403)
            _1851 <= _1274;
        else
            _1851 <= _1848;
    end
    assign _1844 = _447[7:7];
    assign _1843 = _447[6:6];
    assign _1842 = _447[5:5];
    assign _1841 = _447[4:4];
    assign _1840 = _447[3:3];
    assign _1839 = _447[2:2];
    assign _1838 = _447[1:1];
    assign _1837 = _447[0:0];
    assign _368 = host_lane0_data_pin;
    always @* begin
        case (_368)
        0:
            _1845 <= _1837;
        1:
            _1845 <= _1838;
        2:
            _1845 <= _1839;
        3:
            _1845 <= _1840;
        4:
            _1845 <= _1841;
        5:
            _1845 <= _1842;
        6:
            _1845 <= _1843;
        default:
            _1845 <= _1844;
        endcase
    end
    always @(posedge _405) begin
        if (_403)
            _1848 <= _1274;
        else
            _1848 <= _1845;
    end
    assign _1852 = _1848 ^ _1851;
    assign _1853 = _376 & _1852;
    assign _1855 = _1853 & _1854;
    assign _1862 = _1855 & _1861;
    assign _1992 = _1862 ? _1991 : _1989;
    assign _2013 = _372 ? _2012 : _1992;
    assign _370 = host_lane0_code;
    assign _2371 = _370 == _1423;
    assign _2372 = ~ _2371;
    assign _372 = host_lane0_clk_pin_en;
    assign _2368 = ~ _372;
    assign _374 = host_lane0_readback;
    assign _376 = host_lane0_dir;
    assign _2365 = ~ _376;
    assign _2366 = _1835 & _2365;
    assign _2367 = _2366 & _374;
    assign _2369 = _2367 & _2368;
    assign _2373 = _2369 & _2372;
    assign _2374 = _2373 & _2013;
    assign _2379 = _2374 & _2378;
    assign _5255 = _2379 ? _3597 : _5253;
    assign _5307 = _2014 ? _5306 : _5255;
    assign _2055 = _377 == _2383;
    assign _5309 = _2055 ? _3597 : _5307;
    assign _5074 = _377 == _2694;
    assign _5316 = _5074 ? _5315 : _5309;
    assign _2364 = _377 == _2396;
    assign _5323 = _2364 ? _5322 : _5316;
    assign _3647 = _919[90:88];
    assign _3646 = _913[90:88];
    assign _3645 = _907[90:88];
    assign _3644 = _443[90:88];
    always @* begin
        case (f_winner)
        0:
            _3648 <= _3644;
        1:
            _3648 <= _3645;
        2:
            _3648 <= _3646;
        default:
            _3648 <= _3647;
        endcase
    end
    assign _3640 = _919[87:87];
    assign _3639 = _913[87:87];
    assign _3638 = _907[87:87];
    assign _3637 = _443[87:87];
    always @* begin
        case (f_winner)
        0:
            _3641 <= _3637;
        1:
            _3641 <= _3638;
        2:
            _3641 <= _3639;
        default:
            _3641 <= _3640;
        endcase
    end
    assign _5242 = ~ _3641;
    assign _5243 = _1398 & _5242;
    assign _5245 = _5243 ? _3648 : _1282;
    assign _377 = _5245;
    assign _2361 = _377 == _2384;
    assign _2362 = _2361 | _412;
    assign _5325 = _2362 ? _3597 : _5323;
    assign _378 = _5325;
    always @(posedge _405) begin
        if (_403)
            g_mode_0 <= _3597;
        else
            g_mode_0 <= _378;
    end
    assign _1835 = g_mode_0 == _1423;
    assign _1836 = _1835 & _376;
    assign _2014 = _1836 & _2013;
    assign _2024 = _2014 & _2023;
    assign _2038 = _2024 & g_data_left_0;
    assign _2047 = _2038 & _2046;
    assign _2053 = _2047 & _2052;
    assign _2098 = _2053 | _2097;
    assign _2451 = _2098 & _2450;
    assign _4079 = _2451 | _2490;
    assign _380 = host_rx_to_tx;
    assign _4080 = _380 & _4079;
    assign _381 = _4080;
    assign _4106 = _381 | _4105;
    assign _4108 = _4106 & _4107;
    assign _5326 = _4108 ^ _5045;
    assign _5332 = _5326 ? _5331 : _382;
    always @(posedge _405) begin
        if (_403)
            _5335 <= _1405;
        else
            _5335 <= _5332;
    end
    assign _382 = _5335;
    assign _793 = _382 == _1405;
    assign _5337 = _793 ? _1429 : _4302;
    assign _2600 = _534[28:27];
    assign _2598 = _919[95:94];
    assign _2597 = _913[95:94];
    assign _2596 = _907[95:94];
    assign _2595 = _443[95:94];
    always @* begin
        case (f_winner)
        0:
            _2599 <= _2595;
        1:
            _2599 <= _2596;
        2:
            _2599 <= _2597;
        default:
            _2599 <= _2598;
        endcase
    end
    assign _2601 = f_entry_now ? _2600 : _2599;
    always @* begin
        case (_2601)
        0:
            _5349 <= _786;
        1:
            _5349 <= _5337;
        2:
            _5349 <= _5346;
        default:
            _5349 <= _5348;
        endcase
    end
    assign _5350 = f_act_en ? _5349 : _786;
    assign _383 = _5350;
    always @(posedge _405) begin
        if (_403)
            _786 <= _1431;
        else
            _786 <= _383;
    end
    assign _787 = _786[0:0];
    assign _5361 = 8'b00001000;
    assign _5360 = 8'b00000111;
    assign _5359 = _781 - _2476;
    assign _5356 = _534[30:29];
    assign _919 = _442[511:400];
    assign _5354 = _919[99:98];
    assign _913 = _442[399:288];
    assign _5353 = _913[99:98];
    assign _5352 = _907[99:98];
    assign _5351 = _443[99:98];
    always @* begin
        case (f_winner)
        0:
            _5355 <= _5351;
        1:
            _5355 <= _5352;
        2:
            _5355 <= _5353;
        default:
            _5355 <= _5354;
        endcase
    end
    assign _5357 = f_entry_now ? _5356 : _5355;
    always @* begin
        case (_5357)
        0:
            _5362 <= _781;
        1:
            _5362 <= _5359;
        2:
            _5362 <= _5360;
        default:
            _5362 <= _5361;
        endcase
    end
    assign _5363 = f_act_en ? _5362 : _781;
    assign _384 = _5363;
    always @(posedge _405) begin
        if (_403)
            _781 <= _1431;
        else
            _781 <= _384;
    end
    assign _783 = _781 == _1431;
    assign _1024 = _907[61:58];
    always @* begin
        case (_1024)
        0:
            _1025 <= vdd;
        1:
            _1025 <= _783;
        2:
            _1025 <= _787;
        3:
            _1025 <= _791;
        4:
            _1025 <= _793;
        5:
            _1025 <= _795;
        6:
            _1025 <= f_flag6;
        7:
            _1025 <= _813;
        8:
            _1025 <= _818;
        9:
            _1025 <= _821;
        10:
            _1025 <= _824;
        11:
            _1025 <= _827;
        12:
            _1025 <= _832;
        13:
            _1025 <= _835;
        14:
            _1025 <= _838;
        default:
            _1025 <= _841;
        endcase
    end
    assign _1027 = _1025 ^ _1026;
    assign _1019 = _907[57:42];
    assign _1021 = _1019 == _1271;
    assign _1010 = _956[57:42];
    assign _1011 = { gnd,
                     _1010 };
    assign _1012 = _1011 + _999;
    always @(posedge _405) begin
        if (_403)
            _1015 <= _1341;
        else
            _1015 <= _1012;
    end
    assign _1016 = _1015 < _955;
    assign _1017 = ~ _1016;
    assign _1006 = _907[41:26];
    assign _1008 = _1006 == _1381;
    assign _999 = { _1325,
                    _998 };
    assign _957 = _956[41:26];
    assign _958 = { gnd,
                    _957 };
    assign _1000 = _958 + _999;
    always @(posedge _405) begin
        if (_403)
            _1003 <= _1341;
        else
            _1003 <= _1000;
    end
    assign gnd = 1'b0;
    assign _955 = { gnd,
                    _952 };
    assign _1004 = _955 < _1003;
    assign _1005 = ~ _1004;
    assign _1009 = _1005 | _1008;
    assign _1018 = _1009 & _1017;
    assign _5384 = { _1289,
                     _5383 };
    assign _5378 = _484 + _5474;
    assign _5374 = _484 == _1271;
    assign _5375 = ~ _5374;
    assign _5376 = f_tick & _5375;
    assign _5379 = _5376 ? _5378 : _484;
    assign _5371 = f_a_rst[2:2];
    assign _5372 = f_act_en & _5371;
    assign _5385 = _5372 ? _5384 : _5379;
    assign _5387 = _2723 ? _1381 : _5385;
    assign _385 = _5387;
    always @(posedge _405) begin
        if (_403)
            _484 <= _1381;
        else
            _484 <= _385;
    end
    assign _1250 = _1220[0:0];
    assign _1252 = _1250 ? _745 : _1282;
    assign _1247 = _1220[1:1];
    assign _1249 = _1247 ? _719 : _1282;
    assign _1253 = _1249 < _1252;
    assign _1254 = _1253 ? _1252 : _1249;
    assign _1242 = _1220[2:2];
    assign _1244 = _1242 ? _691 : _1282;
    assign _1239 = _1220[3:3];
    assign _1241 = _1239 ? _665 : _1282;
    assign _1245 = _1241 < _1244;
    assign _1246 = _1245 ? _1244 : _1241;
    assign _1255 = _1246 < _1254;
    assign _1256 = _1255 ? _1254 : _1246;
    assign _1232 = _1220[4:4];
    assign _1234 = _1232 ? _635 : _1282;
    assign _1229 = _1220[5:5];
    assign _1231 = _1229 ? _609 : _1282;
    assign _1235 = _1231 < _1234;
    assign _1236 = _1235 ? _1234 : _1231;
    assign _1224 = _1220[6:6];
    assign _1226 = _1224 ? _581 : _1282;
    assign _1219 = _511[511:400];
    assign _1220 = _1219[23:16];
    assign _1221 = _1220[7:7];
    assign _1223 = _1221 ? _555 : _1282;
    assign _1227 = _1223 < _1226;
    assign _1228 = _1227 ? _1226 : _1223;
    assign _1237 = _1228 < _1236;
    assign _1238 = _1237 ? _1236 : _1228;
    assign _1257 = _1238 < _1256;
    assign _1258 = _1257 ? _1256 : _1238;
    always @(posedge _405) begin
        if (_403)
            _1261 <= _1282;
        else
            _1261 <= _1258;
    end
    assign _1128 = _1098[0:0];
    assign _1130 = _1128 ? _745 : _1282;
    assign _1125 = _1098[1:1];
    assign _1127 = _1125 ? _719 : _1282;
    assign _1131 = _1127 < _1130;
    assign _1132 = _1131 ? _1130 : _1127;
    assign _1120 = _1098[2:2];
    assign _1122 = _1120 ? _691 : _1282;
    assign _1117 = _1098[3:3];
    assign _1119 = _1117 ? _665 : _1282;
    assign _1123 = _1119 < _1122;
    assign _1124 = _1123 ? _1122 : _1119;
    assign _1133 = _1124 < _1132;
    assign _1134 = _1133 ? _1132 : _1124;
    assign _1110 = _1098[4:4];
    assign _1112 = _1110 ? _635 : _1282;
    assign _1107 = _1098[5:5];
    assign _1109 = _1107 ? _609 : _1282;
    assign _1113 = _1109 < _1112;
    assign _1114 = _1113 ? _1112 : _1109;
    assign _1102 = _1098[6:6];
    assign _1104 = _1102 ? _581 : _1282;
    assign _1094 = _511[399:288];
    assign _1098 = _1094[23:16];
    assign _1099 = _1098[7:7];
    assign _1101 = _1099 ? _555 : _1282;
    assign _1105 = _1101 < _1104;
    assign _1106 = _1105 ? _1104 : _1101;
    assign _1115 = _1106 < _1114;
    assign _1116 = _1115 ? _1114 : _1106;
    assign _1135 = _1116 < _1134;
    assign _1136 = _1135 ? _1134 : _1116;
    always @(posedge _405) begin
        if (_403)
            _1175 <= _1282;
        else
            _1175 <= _1136;
    end
    assign _990 = _960[0:0];
    assign _992 = _990 ? _745 : _1282;
    assign _987 = _960[1:1];
    assign _989 = _987 ? _719 : _1282;
    assign _993 = _989 < _992;
    assign _994 = _993 ? _992 : _989;
    assign _982 = _960[2:2];
    assign _984 = _982 ? _691 : _1282;
    assign _979 = _960[3:3];
    assign _981 = _979 ? _665 : _1282;
    assign _985 = _981 < _984;
    assign _986 = _985 ? _984 : _981;
    assign _995 = _986 < _994;
    assign _996 = _995 ? _994 : _986;
    assign _972 = _960[4:4];
    assign _974 = _972 ? _635 : _1282;
    assign _969 = _960[5:5];
    assign _971 = _969 ? _609 : _1282;
    assign _975 = _971 < _974;
    assign _976 = _975 ? _974 : _971;
    assign _964 = _960[6:6];
    assign _966 = _964 ? _581 : _1282;
    assign _956 = _511[287:176];
    assign _960 = _956[23:16];
    assign _961 = _960[7:7];
    assign _963 = _961 ? _555 : _1282;
    assign _967 = _963 < _966;
    assign _968 = _967 ? _966 : _963;
    assign _977 = _968 < _976;
    assign _978 = _977 ? _976 : _968;
    assign _997 = _978 < _996;
    assign _998 = _997 ? _996 : _978;
    always @(posedge _405) begin
        if (_403)
            _1037 <= _1282;
        else
            _1037 <= _998;
    end
    assign _743 = { _3597,
                    f_tick };
    assign _740 = f_tage0 + _2396;
    assign _5389 = _427 == _1423;
    assign _5391 = _5389 ? _1282 : f_tage0;
    assign _5388 = _427 == _1422;
    assign _5392 = _5388 ? _744 : _5391;
    assign _386 = _5392;
    always @(posedge _405) begin
        if (_403)
            f_tage0 <= _1282;
        else
            f_tage0 <= _386;
    end
    assign _735 = f_tage0 == _2688;
    assign _736 = ~ _735;
    assign _730 = f_changed[0:0];
    assign _737 = _730 & _736;
    assign _738 = _737 & f_tick;
    assign _741 = _738 ? _740 : f_tage0;
    assign _727 = f_changed[0:0];
    assign _728 = ~ _727;
    assign _726 = f_chg_now[0:0];
    assign _729 = _726 & _728;
    assign _744 = _729 ? _743 : _741;
    assign _723 = f_changed_all[0:0];
    assign _724 = f_in_fetch & _723;
    assign _745 = _724 ? _744 : _1282;
    assign _721 = _516[0:0];
    assign _746 = _721 ? _745 : _1282;
    assign _717 = { _3597,
                    f_tick };
    assign _714 = f_tage1 + _2396;
    assign _5394 = _427 == _1423;
    assign _5396 = _5394 ? _1282 : f_tage1;
    assign _5393 = _427 == _1422;
    assign _5397 = _5393 ? _718 : _5396;
    assign _387 = _5397;
    always @(posedge _405) begin
        if (_403)
            f_tage1 <= _1282;
        else
            f_tage1 <= _387;
    end
    assign _709 = f_tage1 == _2688;
    assign _710 = ~ _709;
    assign _704 = f_changed[1:1];
    assign _711 = _704 & _710;
    assign _712 = _711 & f_tick;
    assign _715 = _712 ? _714 : f_tage1;
    assign _701 = f_changed[1:1];
    assign _702 = ~ _701;
    assign _700 = f_chg_now[1:1];
    assign _703 = _700 & _702;
    assign _718 = _703 ? _717 : _715;
    assign _697 = f_changed_all[1:1];
    assign _698 = f_in_fetch & _697;
    assign _719 = _698 ? _718 : _1282;
    assign _695 = _516[1:1];
    assign _720 = _695 ? _719 : _1282;
    assign _747 = _720 < _746;
    assign _748 = _747 ? _746 : _720;
    assign _689 = { _3597,
                    f_tick };
    assign _686 = f_tage2 + _2396;
    assign _5399 = _427 == _1423;
    assign _5401 = _5399 ? _1282 : f_tage2;
    assign _5398 = _427 == _1422;
    assign _5402 = _5398 ? _690 : _5401;
    assign _388 = _5402;
    always @(posedge _405) begin
        if (_403)
            f_tage2 <= _1282;
        else
            f_tage2 <= _388;
    end
    assign _681 = f_tage2 == _2688;
    assign _682 = ~ _681;
    assign _676 = f_changed[2:2];
    assign _683 = _676 & _682;
    assign _684 = _683 & f_tick;
    assign _687 = _684 ? _686 : f_tage2;
    assign _673 = f_changed[2:2];
    assign _674 = ~ _673;
    assign _672 = f_chg_now[2:2];
    assign _675 = _672 & _674;
    assign _690 = _675 ? _689 : _687;
    assign _669 = f_changed_all[2:2];
    assign _670 = f_in_fetch & _669;
    assign _691 = _670 ? _690 : _1282;
    assign _667 = _516[2:2];
    assign _692 = _667 ? _691 : _1282;
    assign _663 = { _3597,
                    f_tick };
    assign _660 = f_tage3 + _2396;
    assign _5404 = _427 == _1423;
    assign _5406 = _5404 ? _1282 : f_tage3;
    assign _5403 = _427 == _1422;
    assign _5407 = _5403 ? _664 : _5406;
    assign _389 = _5407;
    always @(posedge _405) begin
        if (_403)
            f_tage3 <= _1282;
        else
            f_tage3 <= _389;
    end
    assign _655 = f_tage3 == _2688;
    assign _656 = ~ _655;
    assign _650 = f_changed[3:3];
    assign _657 = _650 & _656;
    assign _658 = _657 & f_tick;
    assign _661 = _658 ? _660 : f_tage3;
    assign _647 = f_changed[3:3];
    assign _648 = ~ _647;
    assign _646 = f_chg_now[3:3];
    assign _649 = _646 & _648;
    assign _664 = _649 ? _663 : _661;
    assign _643 = f_changed_all[3:3];
    assign _644 = f_in_fetch & _643;
    assign _665 = _644 ? _664 : _1282;
    assign _641 = _516[3:3];
    assign _666 = _641 ? _665 : _1282;
    assign _693 = _666 < _692;
    assign _694 = _693 ? _692 : _666;
    assign _749 = _694 < _748;
    assign _750 = _749 ? _748 : _694;
    assign _633 = { _3597,
                    f_tick };
    assign _630 = f_tage4 + _2396;
    assign _5409 = _427 == _1423;
    assign _5411 = _5409 ? _1282 : f_tage4;
    assign _5408 = _427 == _1422;
    assign _5412 = _5408 ? _634 : _5411;
    assign _390 = _5412;
    always @(posedge _405) begin
        if (_403)
            f_tage4 <= _1282;
        else
            f_tage4 <= _390;
    end
    assign _625 = f_tage4 == _2688;
    assign _626 = ~ _625;
    assign _620 = f_changed[4:4];
    assign _627 = _620 & _626;
    assign _628 = _627 & f_tick;
    assign _631 = _628 ? _630 : f_tage4;
    assign _617 = f_changed[4:4];
    assign _618 = ~ _617;
    assign _616 = f_chg_now[4:4];
    assign _619 = _616 & _618;
    assign _634 = _619 ? _633 : _631;
    assign _613 = f_changed_all[4:4];
    assign _614 = f_in_fetch & _613;
    assign _635 = _614 ? _634 : _1282;
    assign _611 = _516[4:4];
    assign _636 = _611 ? _635 : _1282;
    assign _607 = { _3597,
                    f_tick };
    assign _604 = f_tage5 + _2396;
    assign _5414 = _427 == _1423;
    assign _5416 = _5414 ? _1282 : f_tage5;
    assign _5413 = _427 == _1422;
    assign _5417 = _5413 ? _608 : _5416;
    assign _391 = _5417;
    always @(posedge _405) begin
        if (_403)
            f_tage5 <= _1282;
        else
            f_tage5 <= _391;
    end
    assign _599 = f_tage5 == _2688;
    assign _600 = ~ _599;
    assign _594 = f_changed[5:5];
    assign _601 = _594 & _600;
    assign _602 = _601 & f_tick;
    assign _605 = _602 ? _604 : f_tage5;
    assign _591 = f_changed[5:5];
    assign _592 = ~ _591;
    assign _590 = f_chg_now[5:5];
    assign _593 = _590 & _592;
    assign _608 = _593 ? _607 : _605;
    assign _587 = f_changed_all[5:5];
    assign _588 = f_in_fetch & _587;
    assign _609 = _588 ? _608 : _1282;
    assign _585 = _516[5:5];
    assign _610 = _585 ? _609 : _1282;
    assign _637 = _610 < _636;
    assign _638 = _637 ? _636 : _610;
    assign _579 = { _3597,
                    f_tick };
    assign _576 = f_tage6 + _2396;
    assign _5419 = _427 == _1423;
    assign _5421 = _5419 ? _1282 : f_tage6;
    assign _5418 = _427 == _1422;
    assign _5422 = _5418 ? _580 : _5421;
    assign _392 = _5422;
    always @(posedge _405) begin
        if (_403)
            f_tage6 <= _1282;
        else
            f_tage6 <= _392;
    end
    assign _571 = f_tage6 == _2688;
    assign _572 = ~ _571;
    assign _566 = f_changed[6:6];
    assign _573 = _566 & _572;
    assign _574 = _573 & f_tick;
    assign _577 = _574 ? _576 : f_tage6;
    assign _563 = f_changed[6:6];
    assign _564 = ~ _563;
    assign _562 = f_chg_now[6:6];
    assign _565 = _562 & _564;
    assign _580 = _565 ? _579 : _577;
    assign _559 = f_changed_all[6:6];
    assign _560 = f_in_fetch & _559;
    assign _581 = _560 ? _580 : _1282;
    assign _557 = _516[6:6];
    assign _582 = _557 ? _581 : _1282;
    assign _553 = { _3597,
                    f_tick };
    assign _550 = f_tage7 + _2396;
    assign _5424 = _427 == _1423;
    assign _5426 = _5424 ? _1282 : f_tage7;
    assign _5423 = _427 == _1422;
    assign _5427 = _5423 ? _554 : _5426;
    assign _393 = _5427;
    always @(posedge _405) begin
        if (_403)
            f_tage7 <= _1282;
        else
            f_tage7 <= _393;
    end
    assign _531 = f_tage7 == _2688;
    assign _532 = ~ _531;
    assign _526 = f_changed[7:7];
    assign _533 = _526 & _532;
    assign _548 = _533 & f_tick;
    assign _551 = _548 ? _550 : f_tage7;
    assign _523 = f_changed[7:7];
    assign _524 = ~ _523;
    assign _522 = f_chg_now[7:7];
    assign _525 = _522 & _524;
    assign _554 = _525 ? _553 : _551;
    assign _519 = f_changed_all[7:7];
    assign _520 = f_in_fetch & _519;
    assign _555 = _520 ? _554 : _1282;
    assign _5430 = f_beat == _2396;
    assign _5431 = _5430 ? _398 : _441;
    assign _5428 = _427 == _1422;
    assign _5432 = _5428 ? _5431 : _441;
    assign _394 = _5432;
    always @(posedge _405) begin
        if (_403)
            _441 <= _431;
        else
            _441 <= _394;
    end
    assign _508 = f_beat == _2396;
    assign _509 = f_in_fetch & _508;
    assign _510 = _509 ? _398 : _441;
    assign _5435 = f_beat == _2383;
    assign _5436 = _5435 ? _398 : _438;
    assign _5433 = _427 == _1422;
    assign _5437 = _5433 ? _5436 : _438;
    assign _395 = _5437;
    always @(posedge _405) begin
        if (_403)
            _438 <= _431;
        else
            _438 <= _395;
    end
    assign _504 = f_beat == _2383;
    assign _505 = f_in_fetch & _504;
    assign _506 = _505 ? _398 : _438;
    assign _5440 = f_beat == _2694;
    assign _5441 = _5440 ? _398 : _435;
    assign _5438 = _427 == _1422;
    assign _5442 = _5438 ? _5441 : _435;
    assign _396 = _5442;
    always @(posedge _405) begin
        if (_403)
            _435 <= _431;
        else
            _435 <= _396;
    end
    assign _500 = f_beat == _2694;
    assign _501 = f_in_fetch & _500;
    assign _502 = _501 ? _398 : _435;
    assign _398 = ram_rec_rdata;
    assign _496 = f_beat == _2384;
    assign _497 = f_in_fetch & _496;
    assign _498 = _497 ? _398 : _432;
    assign _511 = { _498,
                    _502,
                    _506,
                    _510 };
    assign _512 = _511[175:64];
    assign _516 = _512[23:16];
    assign _517 = _516[7:7];
    assign _556 = _517 ? _555 : _1282;
    assign _583 = _556 < _582;
    assign _584 = _583 ? _582 : _556;
    assign _639 = _584 < _638;
    assign _640 = _639 ? _638 : _584;
    assign _751 = _640 < _750;
    assign _752 = _751 ? _750 : _640;
    always @(posedge _405) begin
        if (_403)
            _859 <= _1282;
        else
            _859 <= _752;
    end
    always @* begin
        case (f_winner)
        0:
            _5381 <= _859;
        1:
            _5381 <= _1037;
        2:
            _5381 <= _1175;
        default:
            _5381 <= _1261;
        endcase
    end
    assign _5383 = f_entry_now ? _1282 : _5381;
    assign _5457 = { _1289,
                     _5383 };
    assign _5454 = _481 + _5474;
    assign _5450 = _481 == _1271;
    assign _5451 = ~ _5450;
    assign _545 = 9'b111111111;
    assign _546 = _538 == _545;
    assign _543 = 6'b111111;
    assign _542 = _538[5:0];
    assign _544 = _542 == _543;
    assign _537 = 9'b000000000;
    assign _5443 = 9'b000000001;
    assign _5444 = _538 + _5443;
    assign _5446 = _2723 ? _537 : _5444;
    assign _399 = _5446;
    always @(posedge _405) begin
        if (_403)
            _538 <= _537;
        else
            _538 <= _399;
    end
    assign _539 = _538[2:0];
    assign _541 = _539 == _2688;
    assign _535 = _534[63:62];
    always @* begin
        case (_535)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _541;
        2:
            f_tick <= _544;
        default:
            f_tick <= _546;
        endcase
    end
    assign _5452 = f_tick & _5451;
    assign _5455 = _5452 ? _5454 : _481;
    assign _5447 = f_a_rst[1:1];
    assign _5448 = f_act_en & _5447;
    assign _5458 = _5448 ? _5457 : _5455;
    assign _5460 = _2723 ? _1381 : _5458;
    assign _400 = _5460;
    always @(posedge _405) begin
        if (_403)
            _481 <= _1381;
        else
            _481 <= _400;
    end
    assign _951 = _907[25:24];
    always @* begin
        case (_951)
        0:
            _952 <= f_clk0;
        1:
            _952 <= _481;
        2:
            _952 <= _484;
        default:
            _952 <= _484;
        endcase
    end
    assign _954 = _952 == _1271;
    assign _1022 = _954 ? _1021 : _1018;
    always @(posedge _405) begin
        if (_403)
            _466 <= _1431;
        else
            _466 <= _450;
    end
    assign f_chg_now = _450 ^ _466;
    assign _5462 = _427 == _1423;
    assign _5464 = _5462 ? _1431 : f_changed;
    assign _5461 = _427 == _1422;
    assign _5465 = _5461 ? f_changed_all : _5464;
    assign _5467 = _2723 ? _1431 : _5465;
    assign _401 = _5467;
    always @(posedge _405) begin
        if (_403)
            f_changed <= _1431;
        else
            f_changed <= _401;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _945 = f_changed_all & f_chgmask1;
    assign _947 = _945 == _1431;
    assign _948 = ~ _947;
    assign f_chgmask1 = _907[23:16];
    assign _944 = f_chgmask1 == _1431;
    assign _949 = _944 | _948;
    assign _938 = _907[7:0];
    assign _936 = _907[15:8];
    assign vdd = 1'b1;
    assign _403 = clear;
    assign _405 = clock;
    assign _407 = pins_in;
    always @(posedge _405) begin
        if (_403)
            _447 <= _1431;
        else
            _447 <= _407;
    end
    always @(posedge _405) begin
        if (_403)
            _450 <= _1431;
        else
            _450 <= _447;
    end
    assign _937 = _450 ^ _936;
    assign _939 = _937 & _938;
    assign _941 = _939 == _1431;
    assign _907 = _442[287:176];
    assign f_valid1 = _907[111:111];
    assign _942 = f_valid1 & _941;
    assign _950 = _942 & _949;
    assign _1023 = _950 & _1022;
    assign _1028 = _1023 & _1027;
    assign _1067 = _1028 & _1066;
    assign _1068 = f_in_eval & _1067;
    assign _1072 = _1068 & _1071;
    assign f_fire1 = _1072 & _934;
    assign _1216 = f_fire1 ? _1422 : _1214;
    assign f_winner = f_fire0 ? _3597 : _1216;
    always @* begin
        case (f_winner)
        0:
            _5368 <= _5364;
        1:
            _5368 <= _5365;
        2:
            _5368 <= _5366;
        default:
            _5368 <= _5367;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5369 : _5368;
    assign _5468 = f_a_rst[0:0];
    assign _2524 = f_beat == _2384;
    assign f_in_fetch = _427 == _1422;
    assign f_entry_now = f_in_fetch & _2524;
    assign f_act_en = f_entry_now | _1398;
    assign _5469 = f_act_en & _5468;
    assign _5479 = _5469 ? _5478 : _5476;
    assign _5481 = _2723 ? _1381 : _5479;
    assign _408 = _5481;
    always @(posedge _405) begin
        if (_403)
            f_clk0 <= _1381;
        else
            f_clk0 <= _408;
    end
    assign _2777 = _534[33:32];
    always @* begin
        case (_2777)
        0:
            _2778 <= f_clk0;
        1:
            _2778 <= _481;
        2:
            _2778 <= _484;
        default:
            _2778 <= _484;
        endcase
    end
    assign _2776 = _534[49:34];
    assign _2779 = _2776 < _2778;
    assign _534 = _442[63:0];
    assign _2774 = _534[31:31];
    assign _2772 = ~ _1398;
    assign _2773 = f_in_eval & _2772;
    assign _2775 = _2773 & _2774;
    assign _2780 = _2775 & _2779;
    assign _2785 = _2780 & _2784;
    assign _2793 = _2785 | f_unexp_now;
    assign f_viol_now = _2793 | f_amb_now;
    assign _5487 = f_viol_now ? _5486 : f_beat;
    assign _5490 = _1398 ? _5489 : _5487;
    assign _5483 = _427 == _1423;
    assign _5491 = _5483 ? _5490 : f_beat;
    assign _5482 = _427 == _1422;
    assign _5494 = _5482 ? _5493 : _5491;
    assign _5496 = _2723 ? _1282 : _5494;
    assign _409 = _5496;
    always @(posedge _405) begin
        if (_403)
            f_beat <= _1282;
        else
            f_beat <= _409;
    end
    assign _5499 = f_beat == _2384;
    assign _5500 = _5499 ? _398 : _432;
    assign _5497 = _427 == _1422;
    assign _5501 = _5497 ? _5500 : _432;
    assign _410 = _5501;
    always @(posedge _405) begin
        if (_403)
            _432 <= _431;
        else
            _432 <= _410;
    end
    assign _442 = { _432,
                    _435,
                    _438,
                    _441 };
    assign _443 = _442[175:64];
    assign f_valid0 = _443[111:111];
    assign _457 = f_valid0 & _456;
    assign _474 = _457 & _473;
    assign _777 = _474 & _776;
    assign _845 = _777 & _844;
    assign _892 = _845 & _891;
    assign f_in_eval = _427 == _1423;
    assign _893 = f_in_eval & _892;
    assign _902 = _893 & _901;
    assign f_fire0 = _902 & _934;
    assign _1302 = f_fire0 | f_fire1;
    assign _1303 = _1302 | f_fire2;
    assign _1398 = _1303 | f_fire3;
    assign _5520 = _1398 ? _5519 : _5517;
    assign _5505 = _427 == _2797;
    assign _5507 = _5505 ? _3597 : _427;
    assign _5503 = _427 == _1423;
    assign _5521 = _5503 ? _5520 : _5507;
    assign _5502 = _427 == _1422;
    assign _5524 = _5502 ? _5523 : _5521;
    assign _412 = host_stop;
    assign _5526 = _412 ? _3597 : _5524;
    assign _5528 = _2723 ? _1422 : _5526;
    assign _413 = _5528;
    always @(posedge _405) begin
        if (_403)
            _427 <= _3597;
        else
            _427 <= _413;
    end
    assign _1456 = _427 == _3597;
    assign _415 = host_verify;
    assign _3754 = _415 & _1456;
    assign _3756 = _3754 & _3755;
    assign _5530 = _3756 ? _2645 : f_sweeping;
    assign _5540 = f_sweeping ? _5539 : _5530;
    assign _416 = _5540;
    always @(posedge _405) begin
        if (_403)
            f_sweeping <= _1274;
        else
            f_sweeping <= _416;
    end
    assign _5553 = f_sweeping ? _5552 : _5546;
    assign _417 = _5553;
    always @(posedge _405) begin
        if (_403)
            f_image_valid <= _1274;
        else
            f_image_valid <= _417;
    end
    assign _419 = host_start;
    assign _2722 = _419 & f_image_valid;
    assign _2723 = _2722 & _2673;
    assign _5577 = _2723 ? _1431 : _5575;
    assign _420 = _5577;
    always @(posedge _405) begin
        if (_403)
            f_pout <= _1431;
        else
            f_pout <= _420;
    end
    assign _3679 = f_pout[7:7];
    assign _422 = host_pin_src;
    assign _3675 = _422[23:21];
    always @* begin
        case (_3675)
        0:
            _3686 <= _3679;
        1:
            _3686 <= f_lane0_out;
        2:
            _3686 <= _3680;
        3:
            _3686 <= _3681;
        4:
            _3686 <= _3683;
        5:
            _3686 <= f_lane1_out;
        6:
            _3686 <= _3684;
        default:
            _3686 <= _3685;
        endcase
    end
    assign _3750 = { _3686,
                     _3695,
                     _3704,
                     _3713,
                     _3722,
                     _3731,
                     _3740,
                     _3749 };
    assign _5579 = _3750 & _5578;
    assign pins_out = _5579;
    assign pins_oe = _3753;
    assign st_running = _3610;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1406;
    assign st_accepting = _3609;
    assign st_taken = _3607;
    assign st_taken_edge = _3604;
    assign st_viol = _3601;
    assign st_viol_kind = _3598;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2453;
    assign st_tx_empty = _793;
    assign st_rx_data = _3593;
    assign st_rx_empty = _3384;
    assign st_vlog_data = _3382;
    assign st_vlog_empty = _2821;
    assign st_cov_rdata = _2829;
    assign st_irq = _2825;
    assign st_halted_viol = _2758;
    assign st_rx_overflow = _2751;
    assign st_vlog_overflow = _2733;
    assign st_cov_overrun = _2726;
    assign st_host_err = _2707;
    assign st_host_err_cause = _2712;
    assign st_lane_active = _2652;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2644;
    assign st_drops = _2594;
    assign st_lane_status = _2448;
    assign st_pkt_busy = _254;
    assign st_pkt_rdata = _2338;
    assign st_pkt_cnt = _2332;
    assign st_spec_locs = _1479;
    assign ram_rec_addr = _2331;
    assign ram_rec_re = _2314;
    assign ram_rec_we = _2248;
    assign ram_rec_wdata = _2247;
    assign ram_cov_addr = _1475;
    assign ram_cov_re = _1470;
    assign ram_cov_we = _1467;
    assign ram_cov_wdata = _1454;

endmodule
