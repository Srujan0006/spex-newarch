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

    wire [11:0] _1388;
    wire _1385;
    wire _1386;
    wire [11:0] _1387;
    wire _1389;
    wire [11:0] _1390;
    wire [11:0] _1391;
    wire [11:0] _1377;
    wire [11:0] _1234;
    wire [11:0] _1231;
    wire [12:0] _1228;
    wire [9:0] _1225;
    wire [12:0] _1226;
    wire [12:0] _1227;
    wire [2:0] _1221;
    reg [2:0] _1201;
    wire [2:0] _1;
    reg [2:0] _1222;
    wire [12:0] _1223;
    wire [12:0] _1208;
    wire [12:0] _1207;
    wire [15:0] _1202;
    wire _1206;
    wire [12:0] _1209;
    wire [12:0] _2;
    reg [12:0] _1218;
    wire _1224;
    wire [12:0] _1229;
    wire [12:0] _1215;
    wire _1230;
    wire [11:0] _1233;
    wire _1213;
    wire [15:0] _1210;
    wire _1211;
    wire _3;
    reg _1214;
    wire [11:0] _1235;
    wire [11:0] _4;
    reg [11:0] _1378;
    wire [11:0] _1238;
    reg [1:0] _1204;
    reg [15:0] _1205;
    wire [15:0] _1236;
    wire _1237;
    wire [11:0] _1240;
    wire [11:0] _5;
    reg [11:0] _1375;
    wire _1379;
    wire _1380;
    wire [11:0] _1381;
    wire [11:0] _1372;
    wire _1382;
    wire [11:0] _1383;
    wire [7:0] _1370;
    wire _1371;
    wire [11:0] _1384;
    wire [7:0] _1368;
    wire [7:0] _1367;
    wire [1:0] _1362;
    wire [1:0] _1361;
    wire _1350;
    wire _1342;
    wire _1351;
    wire _6;
    reg _1360;
    wire [1:0] _1363;
    wire [6:0] _1357;
    wire [8:0] _1364;
    wire [7:0] _1355;
    wire [8:0] _1356;
    wire [8:0] _1365;
    wire _1366;
    wire [7:0] _1369;
    wire [31:0] _1392;
    wire [31:0] _8;
    wire [31:0] _1393;
    wire _1406;
    wire _1404;
    wire _1399;
    wire _1397;
    wire _1396;
    wire _1398;
    wire _1400;
    wire f_host_cov_we;
    wire _1408;
    wire _1407;
    wire _1409;
    wire [7:0] _12;
    reg [7:0] _1413;
    wire [7:0] _14;
    wire [7:0] _1410;
    wire [7:0] _1414;
    wire [127:0] _17;
    wire [7:0] _2183;
    wire [3:0] _2181;
    wire [3:0] _2180;
    wire _2182;
    wire [7:0] _2184;
    wire [7:0] _2178;
    wire [3:0] _2176;
    wire [3:0] _2175;
    wire _2177;
    wire [7:0] _2179;
    wire [7:0] _2173;
    wire [3:0] _2171;
    wire [3:0] _2170;
    wire _2172;
    wire [7:0] _2174;
    wire [7:0] _2168;
    wire [3:0] _2166;
    wire [3:0] _2165;
    wire _2167;
    wire [7:0] _2169;
    wire [7:0] _2163;
    wire [3:0] _2161;
    wire [3:0] _2160;
    wire _2162;
    wire [7:0] _2164;
    wire [7:0] _2158;
    wire [3:0] _2156;
    wire [3:0] _2155;
    wire _2157;
    wire [7:0] _2159;
    wire [7:0] _2153;
    wire [3:0] _2151;
    wire [3:0] _2150;
    wire _2152;
    wire [7:0] _2154;
    wire [7:0] _2148;
    wire [3:0] _2146;
    wire [3:0] _2145;
    wire _2147;
    wire [7:0] _2149;
    wire [7:0] _2143;
    wire [3:0] _2141;
    wire [3:0] _2140;
    wire _2142;
    wire [7:0] _2144;
    wire [7:0] _2138;
    wire [3:0] _2136;
    wire [3:0] _2135;
    wire _2137;
    wire [7:0] _2139;
    wire [7:0] _2133;
    wire [3:0] _2131;
    wire [3:0] _2130;
    wire _2132;
    wire [7:0] _2134;
    wire [7:0] _2128;
    wire [3:0] _2126;
    wire [3:0] _2125;
    wire _2127;
    wire [7:0] _2129;
    wire [7:0] _2123;
    wire [3:0] _2121;
    wire [3:0] _2120;
    wire _2122;
    wire [7:0] _2124;
    wire [7:0] _2118;
    wire [3:0] _2116;
    wire [3:0] _2115;
    wire _2117;
    wire [7:0] _2119;
    wire [7:0] _2113;
    wire [3:0] _2111;
    wire [3:0] _2110;
    wire _2112;
    wire [7:0] _2114;
    wire [7:0] _19;
    wire [7:0] _1432;
    wire [7:0] _20;
    reg [7:0] _1431;
    wire [7:0] _1772;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2093;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2108;
    wire [7:0] _2107;
    wire [3:0] _2105;
    wire [3:0] _2104;
    wire _2106;
    wire [7:0] _2109;
    wire [127:0] _2185;
    wire [127:0] _2186;
    wire _2187;
    wire _2241;
    wire _2252;
    wire _2188;
    wire _2253;
    wire [1:0] _2268;
    wire [7:0] _2269;
    wire [7:0] _2266;
    wire [7:0] _27;
    wire [7:0] _2261;
    wire [7:0] _2262;
    wire [7:0] _2267;
    wire [7:0] _2270;
    wire [23:0] _2271;
    wire [7:0] _2298;
    wire [7:0] _31;
    reg [7:0] _2277;
    wire [2:0] _2335;
    wire [2:0] _2336;
    wire [2:0] _2323;
    wire [2:0] _2322;
    wire [2:0] _2324;
    wire [2:0] _2325;
    wire [2:0] _2337;
    wire [2:0] _2339;
    wire [2:0] _2341;
    wire [2:0] _34;
    reg [2:0] _2321;
    wire [7:0] _2386;
    wire [2:0] _2379;
    wire [2:0] _2367;
    wire [2:0] _2368;
    wire [2:0] _2380;
    wire [2:0] _2382;
    wire [2:0] _2384;
    wire [2:0] _35;
    reg [2:0] _2364;
    wire [7:0] _2385;
    wire [15:0] _2387;
    wire [7:0] _2415;
    wire [7:0] _2416;
    wire _2412;
    wire _2413;
    wire _2404;
    wire _2401;
    wire _2402;
    wire _2398;
    wire _2395;
    wire _2396;
    wire _2397;
    wire _2399;
    wire _2403;
    wire _2405;
    wire _2394;
    wire _2406;
    wire _2407;
    wire _2414;
    wire [7:0] _2417;
    wire [7:0] _2419;
    wire [7:0] _37;
    reg [7:0] _2410;
    wire [7:0] _2455;
    wire _2451;
    wire _2452;
    wire _2443;
    wire _2440;
    wire _2441;
    wire _2437;
    wire _2434;
    wire _2435;
    wire _2436;
    wire _2438;
    wire _2442;
    wire _2444;
    wire _2393;
    wire _2432;
    wire _2433;
    wire _2445;
    wire _2446;
    wire _2453;
    wire [7:0] _2456;
    wire [7:0] _2458;
    wire [7:0] _38;
    reg [7:0] _2449;
    wire [7:0] _2498;
    wire _2494;
    wire _2495;
    wire _2488;
    wire _2489;
    wire _2496;
    wire [7:0] _2499;
    wire [7:0] _2501;
    wire [7:0] _39;
    reg [7:0] _2492;
    wire [7:0] _2513;
    wire _2509;
    wire _2510;
    wire _2511;
    wire [7:0] _2514;
    wire [7:0] _2516;
    wire [7:0] _40;
    reg [7:0] _2507;
    wire [7:0] _2529;
    wire _2525;
    wire _2526;
    wire _2527;
    wire [7:0] _2530;
    wire _42;
    wire [7:0] _2532;
    wire [7:0] _43;
    reg [7:0] _2523;
    wire [39:0] _2533;
    wire _2584;
    wire _2546;
    wire _2580;
    wire _2585;
    wire _2587;
    wire _45;
    reg _2583;
    wire [1:0] _2591;
    wire [2:0] _2652;
    wire [2:0] _2654;
    wire [2:0] _50;
    reg [2:0] _2651;
    wire _2647;
    wire [2:0] _2637;
    wire [2:0] _2633;
    wire [2:0] _2634;
    wire [2:0] _2638;
    wire [2:0] _2629;
    wire [2:0] _2628;
    wire [2:0] _2630;
    wire [2:0] _2627;
    wire [2:0] _2631;
    wire [2:0] _2639;
    wire _2622;
    wire _2618;
    wire _2619;
    wire _2620;
    wire _2621;
    wire _2623;
    wire _2624;
    wire _2613;
    wire _2614;
    wire _2615;
    wire _2605;
    wire _2606;
    wire [1:0] _53;
    wire _2603;
    wire _2604;
    wire _2607;
    wire _2616;
    wire _54;
    reg _1354;
    wire _2599;
    wire _2598;
    wire _2600;
    wire _2596;
    wire _56;
    wire _58;
    wire _2595;
    wire _2597;
    wire _2601;
    wire _2593;
    wire _2592;
    wire _2594;
    wire _2602;
    wire _2617;
    wire _2625;
    wire [2:0] _2640;
    wire _2642;
    wire _2643;
    wire _2648;
    wire _2656;
    wire _60;
    wire _2658;
    wire _61;
    reg _2646;
    wire [7:0] _63;
    reg [7:0] _1349;
    wire [7:0] _1346;
    wire _2518;
    wire _2519;
    wire _2659;
    wire _2660;
    wire _64;
    reg _1341;
    wire _66;
    wire _1338;
    wire _2517;
    wire _2520;
    wire _2667;
    wire _2669;
    wire _67;
    reg _2665;
    wire _2504;
    wire _2674;
    wire _2676;
    wire _69;
    reg _2672;
    wire _2677;
    wire f_pkt_drop1;
    wire _71;
    wire _2679;
    wire f_pkt_drop0;
    wire _72;
    wire _2686;
    wire _2684;
    wire _2486;
    wire _2479;
    wire _2487;
    wire _2430;
    wire _2426;
    wire _2431;
    wire _2681;
    wire _73;
    wire _2682;
    wire _2683;
    wire _2685;
    wire _2687;
    wire _2692;
    wire _2694;
    wire _74;
    reg _2690;
    wire _2698;
    wire _2699;
    wire _2704;
    wire _78;
    wire _2706;
    wire _2708;
    wire _79;
    reg _2702;
    wire _2737;
    wire _2739;
    wire _2735;
    wire _2741;
    wire _2742;
    wire _2743;
    wire _2710;
    wire _2744;
    wire _2746;
    wire _80;
    reg _2697;
    wire _2761;
    wire [4:0] _82;
    wire [5:0] _2754;
    wire _2755;
    wire _2756;
    wire _84;
    wire _2757;
    wire [4:0] _2749;
    wire [4:0] _2747;
    wire [4:0] _86;
    wire _2748;
    wire [4:0] _2750;
    wire [5:0] _2751;
    wire _2752;
    wire _2753;
    wire _2758;
    wire _2762;
    wire _2763;
    wire _2764;
    wire [31:0] _89;
    wire [31:0] _2767;
    wire _2765;
    wire _2766;
    wire [31:0] _2768;
    wire _3142;
    wire _3143;
    wire [47:0] _3140;
    reg [47:0] _3144;
    wire _3136;
    wire _3137;
    reg [47:0] _3138;
    wire _3130;
    wire _3131;
    reg [47:0] _3132;
    wire _3124;
    wire _3125;
    reg [47:0] _3126;
    wire _3118;
    wire _3119;
    reg [47:0] _3120;
    wire _3112;
    wire _3113;
    reg [47:0] _3114;
    wire _3106;
    wire _3107;
    reg [47:0] _3108;
    wire [2:0] _2775;
    wire [2:0] _2776;
    wire [2:0] _92;
    reg [2:0] _2773;
    wire _3100;
    wire _3101;
    wire [2:0] _3067;
    wire [28:0] _2784;
    wire [28:0] _2783;
    wire [28:0] _2786;
    wire [28:0] _2787;
    wire [2:0] _2780;
    wire _2782;
    wire [28:0] _2788;
    wire [28:0] _93;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3065;
    wire [2:0] _2806;
    wire _2802;
    wire _2803;
    wire _2800;
    wire _2804;
    wire [2:0] _2807;
    wire _2797;
    wire _2798;
    wire _2795;
    wire _2794;
    wire _2796;
    wire _2799;
    wire [2:0] _2809;
    wire _2790;
    wire [2:0] _2810;
    wire [2:0] _94;
    reg [2:0] _2793;
    wire _3056;
    wire [2:0] _3058;
    wire [2:0] _2827;
    wire _2823;
    wire _2824;
    wire _2821;
    wire _2825;
    wire [2:0] _2828;
    wire _2818;
    wire _2819;
    wire _2816;
    wire _2815;
    wire _2817;
    wire _2820;
    wire [2:0] _2830;
    wire _2811;
    wire [2:0] _2831;
    wire [2:0] _95;
    reg [2:0] _2814;
    wire _3053;
    wire [2:0] _3055;
    wire [2:0] _3059;
    wire [2:0] _2848;
    wire _2844;
    wire _2845;
    wire _2842;
    wire _2846;
    wire [2:0] _2849;
    wire _2839;
    wire _2840;
    wire _2837;
    wire _2836;
    wire _2838;
    wire _2841;
    wire [2:0] _2851;
    wire _2832;
    wire [2:0] _2852;
    wire [2:0] _96;
    reg [2:0] _2835;
    wire _3049;
    wire [2:0] _3051;
    wire [2:0] _2869;
    wire _2865;
    wire _2866;
    wire _2863;
    wire _2867;
    wire [2:0] _2870;
    wire _2860;
    wire _2861;
    wire _2858;
    wire _2857;
    wire _2859;
    wire _2862;
    wire [2:0] _2872;
    wire _2853;
    wire [2:0] _2873;
    wire [2:0] _97;
    reg [2:0] _2856;
    wire _3046;
    wire [2:0] _3048;
    wire [2:0] _3052;
    wire [2:0] _3060;
    wire [2:0] _2890;
    wire _2886;
    wire _2887;
    wire _2884;
    wire _2888;
    wire [2:0] _2891;
    wire _2881;
    wire _2882;
    wire _2879;
    wire _2878;
    wire _2880;
    wire _2883;
    wire [2:0] _2893;
    wire _2874;
    wire [2:0] _2894;
    wire [2:0] _98;
    reg [2:0] _2877;
    wire _3041;
    wire [2:0] _3043;
    wire [2:0] _2911;
    wire _2907;
    wire _2908;
    wire _2905;
    wire _2909;
    wire [2:0] _2912;
    wire _2902;
    wire _2903;
    wire _2900;
    wire _2899;
    wire _2901;
    wire _2904;
    wire [2:0] _2914;
    wire _2895;
    wire [2:0] _2915;
    wire [2:0] _99;
    reg [2:0] _2898;
    wire _3038;
    wire [2:0] _3040;
    wire [2:0] _3044;
    wire [2:0] _2932;
    wire _2928;
    wire _2929;
    wire _2926;
    wire _2930;
    wire [2:0] _2933;
    wire _2923;
    wire _2924;
    wire _2921;
    wire _2920;
    wire _2922;
    wire _2925;
    wire [2:0] _2935;
    wire _2916;
    wire [2:0] _2936;
    wire [2:0] _100;
    reg [2:0] _2919;
    wire _3034;
    wire [2:0] _3036;
    wire [2:0] _2953;
    wire _2949;
    wire _2950;
    wire _2947;
    wire _2951;
    wire [2:0] _2954;
    wire _2944;
    wire _2945;
    wire _2942;
    wire _2941;
    wire _2943;
    wire _2946;
    wire [2:0] _2956;
    wire _2937;
    wire [2:0] _2957;
    wire [2:0] _101;
    reg [2:0] _2940;
    wire _3031;
    wire [2:0] _3033;
    wire [2:0] _3037;
    wire [2:0] _3045;
    wire [2:0] _3061;
    wire _3026;
    wire _3025;
    wire _3027;
    wire _3023;
    wire _3022;
    wire _3024;
    wire _3028;
    wire _3019;
    wire _3018;
    wire _3020;
    wire _3016;
    wire _3015;
    wire _3017;
    wire _3021;
    wire _3029;
    wire [2:0] _3062;
    wire _3004;
    wire _3003;
    wire _3005;
    wire [2:0] _3007;
    wire _2999;
    wire _2998;
    wire _3000;
    wire [2:0] _3002;
    wire _3008;
    wire [2:0] _3009;
    wire _2992;
    wire _2991;
    wire _2993;
    wire [2:0] _2995;
    wire _2987;
    wire _2986;
    wire _2988;
    wire [2:0] _2990;
    wire _2996;
    wire [2:0] _2997;
    wire _3010;
    wire [2:0] _3011;
    wire _2978;
    wire _2977;
    wire _2979;
    wire [2:0] _2981;
    wire _2973;
    wire _2972;
    wire _2974;
    wire [2:0] _2976;
    wire _2982;
    wire [2:0] _2983;
    wire _2966;
    wire _2965;
    wire _2967;
    wire [2:0] _2969;
    wire _2961;
    wire _2960;
    wire _2962;
    wire [2:0] _2964;
    wire _2970;
    wire [2:0] _2971;
    wire _2984;
    wire [2:0] _2985;
    wire _3012;
    wire [2:0] _3013;
    wire [2:0] _3014;
    wire [2:0] _3063;
    wire [2:0] _2958;
    wire _3064;
    wire [28:0] _3066;
    wire [31:0] _3068;
    wire [47:0] _3072;
    reg [47:0] _3075;
    wire [47:0] _102;
    reg [47:0] _3102;
    wire [2:0] _3095;
    wire [3:0] _3085;
    wire [3:0] _3083;
    wire [3:0] _3086;
    wire _2503;
    wire _2769;
    reg _3078;
    wire _103;
    wire _2770;
    wire _3081;
    wire [3:0] _3087;
    reg [3:0] _3090;
    wire [3:0] _104;
    wire _2760;
    wire _3079;
    wire _106;
    wire _3080;
    wire [2:0] _3096;
    wire [2:0] _107;
    reg [2:0] _3093;
    reg [47:0] _3145;
    wire [4:0] _3352;
    wire _3353;
    wire _3354;
    reg [7:0] _3355;
    wire [4:0] _3346;
    wire _3347;
    wire _3348;
    reg [7:0] _3349;
    wire [4:0] _3340;
    wire _3341;
    wire _3342;
    reg [7:0] _3343;
    wire [4:0] _3334;
    wire _3335;
    wire _3336;
    reg [7:0] _3337;
    wire [4:0] _3328;
    wire _3329;
    wire _3330;
    reg [7:0] _3331;
    wire [4:0] _3322;
    wire _3323;
    wire _3324;
    reg [7:0] _3325;
    wire [4:0] _3316;
    wire _3317;
    wire _3318;
    reg [7:0] _3319;
    wire [4:0] _3310;
    wire _3311;
    wire _3312;
    reg [7:0] _3313;
    wire [4:0] _3304;
    wire _3305;
    wire _3306;
    reg [7:0] _3307;
    wire [4:0] _3298;
    wire _3299;
    wire _3300;
    reg [7:0] _3301;
    wire [4:0] _3292;
    wire _3293;
    wire _3294;
    reg [7:0] _3295;
    wire [4:0] _3286;
    wire _3287;
    wire _3288;
    reg [7:0] _3289;
    wire [4:0] _3280;
    wire _3281;
    wire _3282;
    reg [7:0] _3283;
    wire [4:0] _3274;
    wire _3275;
    wire _3276;
    reg [7:0] _3277;
    wire [4:0] _3268;
    wire _3269;
    wire _3270;
    reg [7:0] _3271;
    wire [4:0] _3262;
    wire _3263;
    wire _3264;
    reg [7:0] _3265;
    wire [4:0] _3256;
    wire _3257;
    wire _3258;
    reg [7:0] _3259;
    wire [4:0] _3250;
    wire _3251;
    wire _3252;
    reg [7:0] _3253;
    wire [4:0] _3244;
    wire _3245;
    wire _3246;
    reg [7:0] _3247;
    wire [4:0] _3238;
    wire _3239;
    wire _3240;
    reg [7:0] _3241;
    wire [4:0] _3232;
    wire _3233;
    wire _3234;
    reg [7:0] _3235;
    wire [4:0] _3226;
    wire _3227;
    wire _3228;
    reg [7:0] _3229;
    wire [4:0] _3220;
    wire _3221;
    wire _3222;
    reg [7:0] _3223;
    wire [4:0] _3214;
    wire _3215;
    wire _3216;
    reg [7:0] _3217;
    wire [4:0] _3208;
    wire _3209;
    wire _3210;
    reg [7:0] _3211;
    wire [4:0] _3202;
    wire _3203;
    wire _3204;
    reg [7:0] _3205;
    wire [4:0] _3196;
    wire _3197;
    wire _3198;
    reg [7:0] _3199;
    wire [4:0] _3190;
    wire _3191;
    wire _3192;
    reg [7:0] _3193;
    wire [4:0] _3184;
    wire _3185;
    wire _3186;
    reg [7:0] _3187;
    wire [4:0] _3178;
    wire _3179;
    wire _3180;
    reg [7:0] _3181;
    wire _3173;
    wire _3174;
    reg [7:0] _3175;
    wire [4:0] _3154;
    wire [4:0] _3155;
    wire [4:0] _110;
    reg [4:0] _3152;
    wire _3167;
    wire _3168;
    reg [7:0] _3169;
    wire [4:0] _3162;
    wire [4:0] _3163;
    wire [4:0] _111;
    reg [4:0] _3160;
    reg [7:0] _3356;
    wire [31:0] _3357;
    wire [31:0] _3358;
    wire [31:0] _115;
    reg [31:0] ts_reg;
    wire [1:0] _3360;
    wire [1:0] _3069;
    wire [1:0] _3071;
    reg [1:0] _3361;
    reg _3364;
    reg [1:0] _3367;
    reg _3370;
    wire _3371;
    wire _3372;
    wire _3373;
    wire [7:0] _3514;
    wire [7:0] _3515;
    wire [7:0] _3395;
    wire [7:0] _3393;
    wire [7:0] _3392;
    wire [7:0] _3391;
    wire [7:0] _3390;
    reg [7:0] _3394;
    wire [7:0] _3396;
    wire [7:0] _3397;
    wire [7:0] _3388;
    wire [7:0] _3389;
    wire [7:0] _3398;
    wire [7:0] _3432;
    wire [7:0] _3433;
    wire [7:0] _3435;
    wire [7:0] _3437;
    wire [7:0] _125;
    reg [7:0] f_poe;
    wire [7:0] _3516;
    wire [7:0] _128;
    wire [7:0] _5460;
    wire _3511;
    wire _3510;
    wire _3508;
    wire _3509;
    wire _3507;
    wire _3506;
    wire _3505;
    wire [2:0] _3504;
    reg _3512;
    wire _3502;
    wire _3501;
    wire _3499;
    wire _3500;
    wire _3498;
    wire _3497;
    wire _3496;
    wire [2:0] _3495;
    reg _3503;
    wire _3493;
    wire _3492;
    wire _3490;
    wire _3491;
    wire _3489;
    wire _3488;
    wire _3487;
    wire [2:0] _3486;
    reg _3494;
    wire _3484;
    wire _3483;
    wire _3481;
    wire _3482;
    wire _3480;
    wire _3479;
    wire _3478;
    wire [2:0] _3477;
    reg _3485;
    wire _3475;
    wire _3474;
    wire _3472;
    wire _3473;
    wire _3471;
    wire _3470;
    wire _3469;
    wire [2:0] _3468;
    reg _3476;
    wire _3466;
    wire _3465;
    wire _3463;
    wire _3464;
    wire _3462;
    wire _3461;
    wire _3460;
    wire [2:0] _3459;
    reg _3467;
    wire _3457;
    wire _3456;
    wire _3454;
    wire _3455;
    wire _3453;
    wire _3452;
    wire _3451;
    wire [2:0] _3450;
    reg _3458;
    wire _3448;
    wire _3447;
    wire _3445;
    wire _3446;
    wire _3444;
    wire _3443;
    wire [2:0] _5452;
    wire _5449;
    wire [1:0] _5450;
    wire [3:0] _5451;
    wire [6:0] _5453;
    wire [7:0] _5454;
    wire [7:0] _5455;
    wire _3429;
    wire _3428;
    wire _3427;
    wire _3425;
    wire _3426;
    wire _3423;
    wire _3424;
    wire _3420;
    wire _3421;
    wire _3422;
    wire _3417;
    wire _3418;
    wire _3419;
    wire _3414;
    wire _3413;
    wire _3415;
    wire _3412;
    wire _3416;
    wire [7:0] _3430;
    wire _3399;
    wire _3405;
    wire [7:0] _3431;
    wire [7:0] _5447;
    wire [7:0] _5443;
    wire [7:0] _5441;
    wire [7:0] _5440;
    wire [7:0] _5439;
    wire [7:0] _5438;
    reg [7:0] _5442;
    wire [7:0] _5444;
    wire [7:0] _5445;
    wire [7:0] _3386;
    wire [7:0] _3384;
    wire [7:0] _3383;
    wire [7:0] _3382;
    wire [7:0] _3381;
    reg [7:0] _3385;
    wire [7:0] _3387;
    wire [7:0] _5436;
    wire [7:0] _5437;
    wire [7:0] _5446;
    wire [7:0] _5448;
    wire [7:0] _5456;
    wire _3375;
    wire _3376;
    wire _3377;
    wire [7:0] _5457;
    wire [6:0] _2610;
    wire _2611;
    wire [6:0] _2608;
    wire _2609;
    wire _2612;
    wire [31:0] _130;
    wire [31:0] _5429;
    wire [31:0] _3628;
    wire [30:0] _3626;
    wire [31:0] _3627;
    wire [31:0] _3629;
    wire [30:0] _3623;
    wire [31:0] _3624;
    wire [30:0] _3616;
    wire [31:0] _3617;
    wire [31:0] _3619;
    wire [30:0] _3613;
    wire [31:0] _3614;
    wire [30:0] _3606;
    wire [31:0] _3607;
    wire [31:0] _3609;
    wire [30:0] _3603;
    wire [31:0] _3604;
    wire [30:0] _3596;
    wire [31:0] _3597;
    wire [31:0] _3599;
    wire [30:0] _3593;
    wire [31:0] _3594;
    wire [30:0] _3586;
    wire [31:0] _3587;
    wire [31:0] _3589;
    wire [30:0] _3583;
    wire [31:0] _3584;
    wire [30:0] _3576;
    wire [31:0] _3577;
    wire [31:0] _3579;
    wire [30:0] _3573;
    wire [31:0] _3574;
    wire [30:0] _3566;
    wire [31:0] _3567;
    wire [31:0] _3569;
    wire [30:0] _3563;
    wire [31:0] _3564;
    wire [30:0] _3556;
    wire [31:0] _3557;
    wire [31:0] _3559;
    wire [30:0] _3553;
    wire [31:0] _3554;
    wire [7:0] _3547;
    wire [7:0] _3546;
    wire [7:0] _3545;
    wire [7:0] _3544;
    wire [7:0] _3543;
    wire [7:0] _3542;
    wire [7:0] _3541;
    wire [7:0] _3540;
    wire [7:0] _3539;
    wire [7:0] _3538;
    wire [7:0] _3537;
    wire [7:0] _3536;
    wire [7:0] _3535;
    wire [7:0] _3534;
    wire [7:0] _3533;
    wire [7:0] _3532;
    wire [12:0] _3529;
    wire [12:0] _3530;
    wire [3:0] _3531;
    reg [7:0] _3548;
    wire [23:0] _3528;
    wire [31:0] _3549;
    wire _3526;
    wire _3527;
    wire [31:0] _3631;
    wire [31:0] _3524;
    wire [31:0] _3632;
    wire [31:0] _131;
    reg [31:0] _3522;
    wire [31:0] _3550;
    wire _3551;
    wire [31:0] _3560;
    wire _3561;
    wire [31:0] _3570;
    wire _3571;
    wire [31:0] _3580;
    wire _3581;
    wire [31:0] _3590;
    wire _3591;
    wire [31:0] _3600;
    wire _3601;
    wire [31:0] _3610;
    wire _3611;
    wire [31:0] _3620;
    wire _3621;
    wire [31:0] _3630;
    wire [31:0] _5430;
    wire f_sw_match;
    wire _5432;
    wire _5434;
    wire _5423;
    wire _5424;
    wire _5426;
    wire _5428;
    wire [12:0] _3636;
    wire [12:0] _3634;
    wire [12:0] _3637;
    wire [12:0] _132;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5419;
    wire _134;
    wire _5413;
    wire _5414;
    wire _5415;
    wire _5416;
    wire _5421;
    wire _3518;
    wire [1:0] _5405;
    wire [1:0] _5401;
    wire [1:0] _2736;
    wire _5392;
    wire [1:0] _5394;
    wire _5391;
    wire [1:0] _5396;
    wire _5390;
    wire [1:0] _5398;
    wire [1:0] _5399;
    wire [7:0] _1332;
    wire _1334;
    wire _1325;
    wire [15:0] _1320;
    wire _1321;
    wire _1322;
    wire _1319;
    wire _1323;
    wire _1326;
    wire [3:0] _1316;
    wire _1318;
    wire _1327;
    wire _1314;
    wire _1310;
    wire _1311;
    wire _1308;
    wire _1312;
    wire _1315;
    wire _1306;
    reg [2:0] _1200;
    wire [15:0] _1301;
    wire _1302;
    wire _1299;
    wire _1303;
    wire _1297;
    wire _1304;
    wire _1307;
    wire [1:0] _1296;
    reg _1328;
    wire _1295;
    wire _1329;
    wire _1292;
    wire [3:0] _1290;
    reg _1291;
    wire _1293;
    wire [15:0] _1285;
    wire _1287;
    wire [16:0] _1280;
    wire [15:0] _1276;
    wire [16:0] _1277;
    wire [16:0] _1278;
    reg [16:0] _1281;
    wire _1282;
    wire _1283;
    wire [15:0] _1272;
    wire _1274;
    wire _1189;
    wire [2:0] _1191;
    wire _1186;
    wire [2:0] _1188;
    wire _1192;
    wire [2:0] _1193;
    wire _1181;
    wire [2:0] _1183;
    wire _1178;
    wire [2:0] _1180;
    wire _1184;
    wire [2:0] _1185;
    wire _1194;
    wire [2:0] _1195;
    wire _1171;
    wire [2:0] _1173;
    wire _1168;
    wire [2:0] _1170;
    wire _1174;
    wire [2:0] _1175;
    wire _1163;
    wire [2:0] _1165;
    wire [7:0] _1159;
    wire _1160;
    wire [2:0] _1162;
    wire _1166;
    wire [2:0] _1167;
    wire _1176;
    wire [2:0] _1177;
    wire _1196;
    wire [2:0] _1197;
    wire [13:0] _1264;
    wire [16:0] _1265;
    wire [111:0] _1158;
    wire [15:0] _1262;
    wire [16:0] _1263;
    wire [16:0] _1266;
    reg [16:0] _1269;
    wire [16:0] _1261;
    wire _1270;
    wire _1271;
    wire _1275;
    wire _1284;
    wire [1:0] _1203;
    reg [15:0] _1258;
    wire _1260;
    wire _1288;
    wire [7:0] _1252;
    wire _1254;
    wire _1255;
    wire _1251;
    wire _1256;
    wire [7:0] _1245;
    wire [7:0] _1243;
    wire [7:0] _1244;
    wire [7:0] _1246;
    wire _1248;
    wire _1249;
    wire _1257;
    wire _1289;
    wire _1294;
    wire _1330;
    wire _1331;
    wire _1335;
    wire f_fire3;
    wire [7:0] _837;
    wire _839;
    wire _825;
    wire _821;
    wire _822;
    wire _819;
    wire _823;
    wire _826;
    wire [3:0] _816;
    wire _818;
    wire _827;
    wire _811;
    wire _807;
    wire _808;
    wire _805;
    wire _809;
    wire _812;
    wire _803;
    reg [2:0] _797;
    wire [15:0] _798;
    wire _799;
    wire _793;
    wire _800;
    wire _791;
    wire _801;
    wire _804;
    wire [1:0] _790;
    reg _828;
    wire _789;
    wire _829;
    wire _781;
    wire [3:0] _716;
    reg _780;
    wire _782;
    wire [15:0] _711;
    wire _713;
    wire [15:0] _702;
    wire [16:0] _703;
    wire [16:0] _704;
    reg [16:0] _707;
    wire _708;
    wire _709;
    wire [15:0] _698;
    wire _700;
    wire _664;
    wire [2:0] _684;
    wire _643;
    wire [2:0] _663;
    wire _685;
    wire [2:0] _686;
    wire _620;
    wire [2:0] _640;
    wire _599;
    wire [2:0] _619;
    wire _641;
    wire [2:0] _642;
    wire _687;
    wire [2:0] _688;
    wire _574;
    wire [2:0] _594;
    wire _553;
    wire [2:0] _573;
    wire _595;
    wire [2:0] _596;
    wire _530;
    wire [2:0] _550;
    wire [7:0] _508;
    wire _509;
    wire [2:0] _529;
    wire _551;
    wire [2:0] _552;
    wire _597;
    wire [2:0] _598;
    wire _689;
    wire [2:0] _690;
    wire [16:0] _691;
    wire [111:0] _504;
    wire [15:0] _505;
    wire [16:0] _506;
    wire [16:0] _692;
    reg [16:0] _695;
    wire [16:0] _481;
    wire _696;
    wire _697;
    wire _701;
    wire _710;
    wire [1:0] _467;
    reg [15:0] _477;
    wire _479;
    wire _714;
    wire [7:0] _461;
    wire _463;
    wire _464;
    wire _452;
    wire _465;
    wire [7:0] _445;
    wire [7:0] _443;
    wire [7:0] _444;
    wire [7:0] _446;
    wire _448;
    wire [127:0] _423;
    wire [2:0] _5375;
    wire [5:0] _1344;
    wire [5:0] _136;
    wire [5:0] _3654;
    wire [5:0] _138;
    wire [5:0] _3641;
    wire [5:0] _139;
    reg [5:0] _3640;
    wire _3644;
    wire [5:0] _3645;
    wire [5:0] _3646;
    wire [5:0] _3655;
    wire _3642;
    wire [5:0] _3656;
    wire [5:0] _3657;
    wire [5:0] _140;
    reg [5:0] _1345;
    wire [5:0] _3650;
    wire [5:0] _3649;
    wire [5:0] _3648;
    wire [5:0] _3647;
    reg [5:0] _3651;
    wire _3652;
    wire _3653;
    wire [2:0] _5371;
    wire _5366;
    wire [2:0] _5368;
    wire [7:0] _2727;
    wire _2729;
    wire _2730;
    wire _2725;
    wire _2726;
    wire f_unexp_now;
    wire _3661;
    wire _3662;
    wire _3664;
    wire _3665;
    wire _3660;
    wire _3658;
    wire _3666;
    wire _141;
    reg _2722;
    wire _2723;
    wire [15:0] _5357;
    wire [15:0] _5358;
    wire _5354;
    wire _5355;
    wire _5356;
    wire [15:0] _5359;
    wire [2:0] _5299;
    wire [2:0] _5297;
    wire [2:0] _5296;
    wire [2:0] _5295;
    wire [2:0] _5294;
    wire [7:0] _1146;
    wire _1148;
    wire _1139;
    wire _1135;
    wire _1136;
    wire _1133;
    wire _1137;
    wire _1140;
    wire [3:0] _1130;
    wire _1132;
    wire _1141;
    wire _1128;
    wire _1124;
    wire _1125;
    wire _1122;
    wire _1126;
    wire _1129;
    wire _1120;
    reg [2:0] _1114;
    wire [15:0] _1115;
    wire _1116;
    wire _1110;
    wire _1117;
    wire _1108;
    wire _1118;
    wire _1121;
    wire [1:0] _1107;
    reg _1142;
    wire _1106;
    wire _1143;
    wire _1103;
    wire [3:0] _1101;
    reg _1102;
    wire _1104;
    wire [15:0] _1096;
    wire _1098;
    wire [15:0] _1087;
    wire [16:0] _1088;
    wire [16:0] _1089;
    reg [16:0] _1092;
    wire _1093;
    wire _1094;
    wire [15:0] _1083;
    wire _1085;
    wire _1067;
    wire [2:0] _1069;
    wire _1064;
    wire [2:0] _1066;
    wire _1070;
    wire [2:0] _1071;
    wire _1059;
    wire [2:0] _1061;
    wire _1056;
    wire [2:0] _1058;
    wire _1062;
    wire [2:0] _1063;
    wire _1072;
    wire [2:0] _1073;
    wire _1049;
    wire [2:0] _1051;
    wire _1046;
    wire [2:0] _1048;
    wire _1052;
    wire [2:0] _1053;
    wire _1041;
    wire [2:0] _1043;
    wire [7:0] _1037;
    wire _1038;
    wire [2:0] _1040;
    wire _1044;
    wire [2:0] _1045;
    wire _1054;
    wire [2:0] _1055;
    wire _1074;
    wire [2:0] _1075;
    wire [16:0] _1076;
    wire [111:0] _1033;
    wire [15:0] _1034;
    wire [16:0] _1035;
    wire [16:0] _1077;
    reg [16:0] _1080;
    wire [16:0] _1032;
    wire _1081;
    wire _1082;
    wire _1086;
    wire _1095;
    wire [1:0] _1028;
    reg [15:0] _1029;
    wire _1031;
    wire _1099;
    wire [7:0] _1022;
    wire _1024;
    wire _1025;
    wire _1021;
    wire _1026;
    wire [7:0] _1015;
    wire [7:0] _1013;
    wire [7:0] _1014;
    wire [7:0] _1016;
    wire _1018;
    wire _1019;
    wire _1027;
    wire _1100;
    wire _1105;
    wire _1144;
    wire _1145;
    wire _1149;
    wire f_fire2;
    wire [1:0] _1153;
    wire [1:0] f_policy;
    wire _872;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _862;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _856;
    wire [7:0] _850;
    wire [7:0] f_chgmask0;
    wire [7:0] _844;
    wire [7:0] f_watch;
    wire [7:0] _845;
    wire [7:0] _851;
    wire [7:0] _857;
    wire [7:0] f_relevant;
    wire [7:0] _864;
    wire _866;
    wire _867;
    wire f_amb_now;
    wire _869;
    wire _873;
    wire [7:0] _835;
    wire [7:0] _3671;
    wire [7:0] _3672;
    wire _3668;
    wire [7:0] _3670;
    wire _3667;
    wire [7:0] _3673;
    wire [7:0] _3675;
    wire [7:0] _142;
    reg [7:0] _834;
    wire [7:0] f_multi_eff;
    wire [7:0] _1008;
    wire _1010;
    wire _1001;
    wire _997;
    wire _998;
    wire _995;
    wire _999;
    wire _1002;
    wire [15:0] _814;
    wire _3680;
    wire _3679;
    wire _3681;
    wire _3678;
    wire _3682;
    wire _3677;
    wire _3683;
    wire [14:0] _3676;
    wire [15:0] _3684;
    wire [15:0] _143;
    reg [15:0] _815;
    wire [3:0] _992;
    wire _994;
    wire _1003;
    wire _990;
    wire _986;
    wire _987;
    wire _984;
    wire _988;
    wire _991;
    wire _982;
    reg [2:0] _976;
    wire [15:0] _977;
    wire _978;
    wire _972;
    wire _979;
    wire _970;
    wire _980;
    wire _983;
    wire [1:0] _969;
    reg _1004;
    wire [1:0] _145;
    wire [1:0] _3685;
    wire [1:0] _146;
    reg [1:0] _786;
    wire _788;
    wire _968;
    wire _1005;
    wire _965;
    wire _3689;
    wire _3687;
    wire _3690;
    wire _3692;
    wire _3694;
    wire _147;
    reg _779;
    wire [15:0] _3701;
    wire [15:0] _3702;
    wire _3704;
    wire _3695;
    wire _3705;
    wire _3707;
    wire _3708;
    wire _3709;
    wire _3710;
    wire _3712;
    wire _3714;
    wire _148;
    reg _776;
    wire [15:0] _150;
    wire [15:0] _152;
    wire [15:0] _3752;
    wire [15:0] _3753;
    wire [15:0] _3754;
    wire _3756;
    wire _3727;
    wire _3728;
    wire _3730;
    wire _3731;
    wire _3732;
    wire _3733;
    wire _3735;
    wire _153;
    reg g_crc_bad;
    wire _3729;
    wire _3746;
    wire [5:0] _3744;
    wire _3745;
    wire _3747;
    wire _3748;
    wire _3749;
    wire _3750;
    wire _3751;
    wire _3739;
    wire _3737;
    wire _3736;
    wire _3738;
    wire _3740;
    wire _154;
    reg g_resid_chk;
    wire _3757;
    wire _3759;
    wire _3761;
    wire _155;
    reg _773;
    wire _3765;
    wire _3763;
    wire _3766;
    wire _3768;
    wire _3770;
    wire _156;
    reg _765;
    wire [15:0] _3777;
    wire [15:0] _3778;
    wire _3780;
    wire _3771;
    wire _3781;
    wire _3783;
    wire _3784;
    wire _3785;
    wire _3786;
    wire _3788;
    wire _3790;
    wire _157;
    reg _762;
    wire [15:0] _159;
    wire [15:0] _161;
    wire [15:0] _3828;
    wire [15:0] _3829;
    wire [15:0] _3830;
    wire _3832;
    wire _3803;
    wire _3804;
    wire _3806;
    wire _3807;
    wire _3808;
    wire _3809;
    wire _3811;
    wire _162;
    reg g_crc_bad_0;
    wire _3805;
    wire _3822;
    wire _3821;
    wire _3823;
    wire _3824;
    wire _3825;
    wire _3826;
    wire _3827;
    wire _3815;
    wire _3813;
    wire _3812;
    wire _3814;
    wire _3816;
    wire _163;
    reg g_resid_chk_0;
    wire _3833;
    wire _3835;
    wire _3837;
    wire _164;
    reg _759;
    wire [7:0] _166;
    wire [6:0] _750;
    wire [6:0] _749;
    wire _751;
    wire _747;
    wire _745;
    wire _743;
    wire _741;
    wire _739;
    wire _737;
    wire _735;
    wire _734;
    wire _736;
    wire _738;
    wire _740;
    wire _742;
    wire _744;
    wire _746;
    wire f_flag6;
    wire [5:0] _732;
    wire [5:0] _3850;
    wire [5:0] _3848;
    wire [5:0] _3851;
    wire _3147;
    wire _3156;
    wire _168;
    wire _3157;
    wire _3148;
    wire _3844;
    wire _3840;
    wire _3838;
    wire _3839;
    wire _3841;
    wire _3845;
    wire f_rx_push;
    wire _3149;
    wire _3846;
    wire [5:0] _3852;
    reg [5:0] _3855;
    wire [5:0] _170;
    wire _733;
    wire _729;
    wire [6:0] _5110;
    wire [7:0] _5111;
    wire _5108;
    wire _5107;
    wire _5106;
    wire _5105;
    wire _5104;
    wire _5103;
    wire _5102;
    wire _5101;
    wire [7:0] _5109;
    wire [5:0] _5093;
    wire [5:0] _5091;
    wire [5:0] _5094;
    wire _2392;
    wire _3870;
    wire _3867;
    wire _172;
    wire _3868;
    wire _2388;
    wire _2389;
    wire _2032;
    wire [2:0] _2026;
    wire _2021;
    wire g_tx_bit;
    wire _2022;
    wire _2023;
    wire _2024;
    wire [2:0] _2027;
    wire _2029;
    wire _2030;
    wire _1995;
    wire _2031;
    wire _2033;
    reg _2036;
    wire _1991;
    wire [5:0] _1982;
    wire _1983;
    wire _1984;
    wire [9:0] _1978;
    wire _1980;
    wire _1981;
    wire _1985;
    wire _5080;
    wire _5081;
    wire _5082;
    wire [1:0] _5085;
    wire _5073;
    wire _5074;
    wire _5075;
    wire _5076;
    wire [1:0] _5078;
    wire [2:0] _5059;
    wire [2:0] _5056;
    wire _5052;
    wire _5050;
    wire _5051;
    wire _5053;
    wire [2:0] _5057;
    wire _5048;
    wire [2:0] _5060;
    wire _5061;
    wire [2:0] _5042;
    wire _5038;
    wire _5036;
    wire _5037;
    wire _5039;
    wire [2:0] _5043;
    wire _5034;
    wire [2:0] _5045;
    wire _5046;
    wire _5062;
    wire _5063;
    wire _5064;
    wire _5030;
    wire _5028;
    wire _5031;
    wire [15:0] _5023;
    wire _5024;
    wire _5021;
    wire _5025;
    wire _5019;
    wire _5020;
    wire _5026;
    wire _5032;
    wire _5065;
    wire [1:0] _5067;
    wire [1:0] _5069;
    wire [1:0] _5015;
    wire _5009;
    wire [1:0] _5011;
    wire [1:0] _5013;
    wire [1:0] _5016;
    wire _4091;
    wire _4092;
    wire _173;
    reg _3858;
    wire _4104;
    wire _4102;
    wire _4103;
    reg _4105;
    wire _4106;
    wire _4107;
    wire _4099;
    wire _4096;
    wire _4093;
    wire _4094;
    wire _4097;
    wire _4098;
    wire _4100;
    wire _4108;
    wire _4110;
    wire _4112;
    wire _4114;
    wire _4116;
    wire _174;
    reg f_lane0_out;
    wire _2316;
    wire _2317;
    wire _1930;
    wire _1927;
    wire [13:0] _1918;
    wire [15:0] _1919;
    wire [14:0] _1915;
    wire [15:0] _1916;
    wire [15:0] _1920;
    wire [14:0] _1912;
    wire [15:0] _1913;
    wire _1910;
    wire [15:0] _1921;
    reg [15:0] _1924;
    wire _1925;
    wire _1909;
    wire _1926;
    wire _1901;
    wire [17:0] _1878;
    wire [18:0] _1874;
    wire [18:0] _1872;
    reg [18:0] _1875;
    wire _1876;
    wire _1877;
    wire [18:0] _1879;
    wire [17:0] _1870;
    wire _1868;
    wire _1869;
    wire [18:0] _1871;
    wire _1880;
    wire [17:0] _1865;
    wire _1860;
    wire _1859;
    wire _1861;
    wire [16:0] _1855;
    wire _1848;
    wire [1:0] _1849;
    wire [3:0] _1850;
    wire [7:0] _1851;
    wire [15:0] _1852;
    wire [16:0] _1853;
    wire [16:0] _1846;
    wire [16:0] _1854;
    wire _1839;
    wire _5001;
    wire _4998;
    wire _4999;
    wire _5000;
    wire _1904;
    wire _1905;
    wire [15:0] _1845;
    wire [15:0] _4984;
    wire [15:0] _4985;
    wire [15:0] _4986;
    wire [15:0] _4988;
    wire [15:0] _4990;
    wire _4148;
    wire [16:0] _4140;
    reg [16:0] _4143;
    wire [16:0] _4135;
    wire [16:0] _4134;
    wire [16:0] _4136;
    reg [16:0] _4139;
    wire [7:0] _176;
    wire [8:0] _4152;
    wire [7:0] _4154;
    wire [7:0] _4155;
    wire [7:0] _4156;
    wire [7:0] _4158;
    wire [7:0] _177;
    reg [7:0] _4125;
    wire [8:0] _4151;
    wire [8:0] _4153;
    wire _4159;
    wire _4160;
    wire _4161;
    wire _4163;
    wire _178;
    reg g_extra;
    wire [16:0] _4144;
    wire [16:0] _4130;
    wire _4145;
    wire _4128;
    wire _4127;
    wire _4129;
    wire _4146;
    wire _4149;
    wire _4126;
    wire _4150;
    wire [15:0] _4992;
    wire _4121;
    wire _4981;
    wire _4974;
    wire _2557;
    wire _2550;
    wire [2:0] _180;
    wire [2:0] _4963;
    wire [2:0] _4964;
    wire [2:0] _4959;
    wire _4955;
    wire _4953;
    wire _4954;
    wire _4956;
    wire [2:0] _4960;
    wire _4951;
    wire [2:0] _4965;
    wire [2:0] _4966;
    wire [2:0] _4945;
    wire [2:0] _4946;
    wire [2:0] _4941;
    wire _4937;
    wire _4935;
    wire _4936;
    wire _4938;
    wire [2:0] _4942;
    wire _4933;
    wire [2:0] _4947;
    wire [7:0] _4179;
    wire [7:0] _4180;
    wire [7:0] _181;
    reg [7:0] g_lim;
    wire [15:0] _1974;
    wire [15:0] _183;
    wire [14:0] _3775;
    wire [15:0] _3776;
    wire [15:0] _4181;
    wire [15:0] _4182;
    wire [15:0] _4183;
    wire [15:0] _4185;
    wire [15:0] _184;
    reg [15:0] g_sr;
    wire [3:0] _4171;
    wire [3:0] _186;
    wire _4172;
    wire [3:0] _4173;
    wire [7:0] _4175;
    wire [5:0] _188;
    wire [7:0] _4169;
    wire [7:0] _4176;
    wire [15:0] _4177;
    wire _4178;
    wire _4206;
    wire [5:0] _4192;
    wire _4193;
    wire [9:0] _4188;
    wire _4190;
    wire _4186;
    wire _190;
    wire _4187;
    wire _4191;
    wire _4194;
    wire _4196;
    wire _4197;
    wire _4198;
    wire _4199;
    wire _4200;
    wire _4202;
    wire _4204;
    wire _191;
    reg g_len_cap;
    wire _4207;
    wire _4209;
    wire _192;
    reg g_len_known;
    wire [15:0] _1975;
    wire [15:0] _4925;
    wire [15:0] _4926;
    wire [15:0] _4927;
    wire _4900;
    wire _4087;
    wire _4086;
    wire _4085;
    wire _4084;
    wire _4083;
    wire _4082;
    wire _4081;
    wire _4077;
    wire _4076;
    wire _4075;
    wire _4074;
    wire _4073;
    wire _4072;
    wire _4071;
    wire [7:0] _4213;
    wire [7:0] _193;
    reg [7:0] _4212;
    wire [7:0] _194;
    wire _4062;
    wire _4063;
    reg [7:0] _4064;
    wire _4056;
    wire _4057;
    reg [7:0] _4058;
    wire _4050;
    wire _4051;
    reg [7:0] _4052;
    wire _4044;
    wire _4045;
    reg [7:0] _4046;
    wire _4038;
    wire _4039;
    reg [7:0] _4040;
    wire _4032;
    wire _4033;
    reg [7:0] _4034;
    wire _4026;
    wire _4027;
    reg [7:0] _4028;
    wire _4020;
    wire _4021;
    reg [7:0] _4022;
    wire _4014;
    wire _4015;
    reg [7:0] _4016;
    wire _4008;
    wire _4009;
    reg [7:0] _4010;
    wire _4002;
    wire _4003;
    reg [7:0] _4004;
    wire _3996;
    wire _3997;
    reg [7:0] _3998;
    wire _3990;
    wire _3991;
    reg [7:0] _3992;
    wire _3984;
    wire _3985;
    reg [7:0] _3986;
    wire _3978;
    wire _3979;
    reg [7:0] _3980;
    wire _3972;
    wire _3973;
    reg [7:0] _3974;
    wire _3966;
    wire _3967;
    reg [7:0] _3968;
    wire _3960;
    wire _3961;
    reg [7:0] _3962;
    wire _3954;
    wire _3955;
    reg [7:0] _3956;
    wire _3948;
    wire _3949;
    reg [7:0] _3950;
    wire _3942;
    wire _3943;
    reg [7:0] _3944;
    wire _3936;
    wire _3937;
    reg [7:0] _3938;
    wire _3930;
    wire _3931;
    reg [7:0] _3932;
    wire _3924;
    wire _3925;
    reg [7:0] _3926;
    wire _3918;
    wire _3919;
    reg [7:0] _3920;
    wire _3912;
    wire _3913;
    reg [7:0] _3914;
    wire _3906;
    wire _3907;
    reg [7:0] _3908;
    wire _3900;
    wire _3901;
    reg [7:0] _3902;
    wire _3894;
    wire _3895;
    reg [7:0] _3896;
    wire _3888;
    wire _3889;
    reg [7:0] _3890;
    wire _3882;
    wire _3883;
    reg [7:0] _3884;
    wire [4:0] _4215;
    wire [4:0] _4216;
    wire [4:0] _195;
    reg [4:0] _3874;
    wire _3876;
    wire _3877;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4224;
    wire [7:0] _4222;
    wire [7:0] _4225;
    wire [7:0] _196;
    reg [7:0] _4221;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4266;
    wire [7:0] _4233;
    wire [7:0] _4231;
    wire [7:0] _4234;
    wire [7:0] _197;
    reg [7:0] _4230;
    wire [6:0] _4251;
    wire [7:0] _4252;
    wire [6:0] _4249;
    wire _4247;
    wire _4246;
    wire _4245;
    wire _4244;
    wire _4243;
    wire _4242;
    wire _4241;
    wire _4240;
    wire [2:0] _4238;
    wire [2:0] _4237;
    wire [2:0] _4236;
    wire [2:0] _4235;
    reg [2:0] _4239;
    reg _4248;
    wire [7:0] _4250;
    reg [7:0] _4253;
    wire [7:0] _4254;
    wire [7:0] _198;
    reg [7:0] f_rx_sr;
    wire _4232;
    wire _4258;
    wire _4226;
    wire _4227;
    wire _4256;
    wire [1:0] _2469;
    wire [1:0] _2468;
    wire [1:0] _2467;
    wire [1:0] _2466;
    reg [1:0] _2470;
    wire [1:0] _2472;
    wire _2474;
    wire _2475;
    reg f_eng_push;
    wire _2484;
    wire _2481;
    wire _2482;
    wire _2480;
    wire _2483;
    wire _2485;
    wire _4259;
    wire _199;
    reg _2461;
    wire [7:0] _4265;
    wire _4223;
    wire _4263;
    wire _2423;
    wire _2424;
    wire _2425;
    wire _4217;
    wire _4218;
    wire _4261;
    wire _4264;
    wire _200;
    reg _2422;
    wire _2428;
    wire _2427;
    wire _2429;
    wire [7:0] _4267;
    wire [7:0] _4268;
    wire [7:0] _201;
    wire [7:0] _202;
    wire [7:0] _204;
    wire [7:0] _3864;
    reg [7:0] _3878;
    wire [4:0] _4810;
    wire _4807;
    wire _2575;
    wire _2576;
    wire _2577;
    wire _2573;
    wire _1664;
    wire _4796;
    wire _4797;
    wire _4798;
    wire [1:0] _4801;
    wire _4789;
    wire _4790;
    wire _4791;
    wire _4792;
    wire [1:0] _4794;
    wire [2:0] _4775;
    wire [2:0] _4772;
    wire _4768;
    wire _4766;
    wire _4767;
    wire _4769;
    wire [2:0] _4773;
    wire _4764;
    wire [2:0] _4776;
    wire _4777;
    wire [2:0] _4758;
    wire _4754;
    wire _4752;
    wire _4753;
    wire _4755;
    wire [2:0] _4759;
    wire _4750;
    wire [2:0] _4761;
    wire _4762;
    wire _4778;
    wire _4779;
    wire _4780;
    wire _4746;
    wire _4744;
    wire _4747;
    wire [15:0] _4739;
    wire _4740;
    wire _4737;
    wire _4741;
    wire _4735;
    wire _4736;
    wire _4742;
    wire _4748;
    wire _4781;
    wire [1:0] _4783;
    wire [1:0] _4785;
    wire [1:0] _4731;
    wire _4725;
    wire [1:0] _4727;
    wire [1:0] _4729;
    wire [1:0] _4732;
    wire _4299;
    wire _4300;
    wire _205;
    reg _4271;
    wire _4312;
    wire _4310;
    wire _4311;
    reg _4313;
    wire _4314;
    wire _4315;
    wire _1670;
    wire _1667;
    wire _1666;
    wire _1668;
    wire _1671;
    wire _1672;
    wire _1673;
    wire _4307;
    wire _4304;
    wire _4301;
    wire _4302;
    wire _4305;
    wire _4306;
    wire _4308;
    wire _4316;
    wire _4318;
    wire _4320;
    wire _4322;
    wire _4324;
    wire _206;
    reg f_lane1_out;
    wire _2359;
    wire _2360;
    wire _2353;
    wire _2354;
    wire _2350;
    wire _208;
    wire _2347;
    wire _2348;
    wire _2349;
    wire _2351;
    wire _2355;
    wire _2356;
    wire _2361;
    wire [1:0] _4734;
    wire _1612;
    wire _1613;
    reg _1609;
    wire _1610;
    wire _1602;
    wire _1601;
    wire _1600;
    wire _1599;
    wire _1598;
    wire _1597;
    wire _1596;
    wire _1595;
    wire [2:0] _210;
    reg _1603;
    reg _1606;
    wire _1611;
    wire _212;
    wire _1614;
    wire _1593;
    wire _1590;
    wire [13:0] _1581;
    wire [15:0] _1582;
    wire [14:0] _1578;
    wire [15:0] _1579;
    wire [15:0] _1583;
    wire [14:0] _1575;
    wire [15:0] _1576;
    wire _1573;
    wire [15:0] _1584;
    reg [15:0] _1587;
    wire _1588;
    wire _1572;
    wire _1589;
    wire _1564;
    wire [17:0] _1541;
    wire [18:0] _1535;
    reg [18:0] _1538;
    wire _1539;
    wire _1540;
    wire [18:0] _1542;
    wire [17:0] _1533;
    wire _1531;
    wire _1532;
    wire [18:0] _1534;
    wire _1543;
    wire [17:0] _1528;
    wire _1523;
    wire _1522;
    wire _1524;
    wire [16:0] _1518;
    wire _1511;
    wire [1:0] _1512;
    wire [3:0] _1513;
    wire [7:0] _1514;
    wire [15:0] _1515;
    wire [16:0] _1516;
    wire [16:0] _1509;
    wire [16:0] _1517;
    wire _1502;
    wire _4721;
    wire _4718;
    wire _4719;
    wire _4720;
    wire _1567;
    wire _1568;
    wire [15:0] _1508;
    wire [15:0] _4704;
    wire [15:0] _4705;
    wire [15:0] _4706;
    wire [15:0] _4708;
    wire [15:0] _4710;
    wire _4356;
    wire [16:0] _4348;
    reg [16:0] _4351;
    wire [16:0] _4342;
    wire [16:0] _4344;
    reg [16:0] _4347;
    wire [7:0] _214;
    wire [8:0] _4360;
    wire [7:0] _4362;
    wire [7:0] _4363;
    wire [7:0] _4364;
    wire [7:0] _4366;
    wire [7:0] _215;
    reg [7:0] _4333;
    wire [8:0] _4359;
    wire [8:0] _4361;
    wire _4367;
    wire _4368;
    wire _4369;
    wire _4371;
    wire _216;
    reg g_extra_0;
    wire [16:0] _4352;
    wire [16:0] _4338;
    wire _4353;
    wire _1570;
    wire _1571;
    wire _4336;
    wire _4335;
    wire _4337;
    wire _4354;
    wire _4357;
    wire _4334;
    wire _4358;
    wire [15:0] _4712;
    wire _4329;
    wire _4701;
    wire _2239;
    wire _2215;
    wire _2216;
    wire _4681;
    wire _4628;
    wire _1724;
    wire f_pkt_wr1;
    wire _1706;
    wire _1726;
    wire _1701;
    wire _1695;
    wire [2:0] _1689;
    wire _1684;
    wire g_tx_bit_0;
    wire _1685;
    wire _1686;
    wire _1687;
    wire [2:0] _1690;
    wire _1692;
    wire _1693;
    wire _1658;
    wire _1694;
    wire _1696;
    reg _1699;
    wire _1654;
    wire [5:0] _1645;
    wire _1646;
    wire _1647;
    wire [9:0] _1641;
    wire _1643;
    wire _1644;
    wire _1648;
    wire [2:0] _218;
    wire [2:0] _4620;
    wire [2:0] _4621;
    wire [2:0] _4616;
    wire _4612;
    wire _4610;
    wire _4611;
    wire _4613;
    wire [2:0] _4617;
    wire _4608;
    wire [2:0] _4622;
    wire [2:0] _4623;
    wire [2:0] _4602;
    wire [2:0] _4603;
    wire [2:0] _4598;
    wire _4594;
    wire _4592;
    wire _4593;
    wire _4595;
    wire [2:0] _4599;
    wire _4590;
    wire [2:0] _4604;
    wire [7:0] _4387;
    wire [7:0] _4388;
    wire [7:0] _219;
    reg [7:0] g_lim_0;
    wire [15:0] _1637;
    wire [15:0] _221;
    wire [14:0] _3699;
    wire [15:0] _3700;
    wire [15:0] _4389;
    wire [15:0] _4390;
    wire [15:0] _4391;
    wire [15:0] _4393;
    wire [15:0] _222;
    reg [15:0] g_sr_0;
    wire [3:0] _4379;
    wire [3:0] _224;
    wire _4380;
    wire [3:0] _4381;
    wire [7:0] _4383;
    wire [5:0] _226;
    wire [7:0] _4377;
    wire [7:0] _4384;
    wire [15:0] _4385;
    wire _4386;
    wire _4414;
    wire [5:0] _4400;
    wire _4401;
    wire [9:0] _4396;
    wire _4398;
    wire _4394;
    wire _228;
    wire _4395;
    wire _4399;
    wire _4402;
    wire _4404;
    wire _4405;
    wire _4406;
    wire _4407;
    wire _4408;
    wire _4410;
    wire _4412;
    wire _229;
    reg g_len_cap_0;
    wire _4415;
    wire _4417;
    wire _230;
    reg g_len_known_0;
    wire [15:0] _1638;
    wire [15:0] _4582;
    wire [15:0] _4583;
    wire [15:0] _4584;
    wire _4557;
    wire _4295;
    wire _4294;
    wire _4293;
    wire _4292;
    wire _4291;
    wire _4290;
    wire _4289;
    wire _4285;
    wire _4284;
    wire _4283;
    wire _4282;
    wire _4281;
    wire _4280;
    wire _4279;
    wire [7:0] _2296;
    wire [7:0] _2295;
    wire [7:0] _2294;
    wire [7:0] _2293;
    wire [7:0] _2292;
    wire [7:0] _2291;
    wire [7:0] _2290;
    wire [7:0] _2289;
    wire [7:0] _2288;
    wire [7:0] _2287;
    wire [7:0] _2286;
    wire [7:0] _2285;
    wire [7:0] _2284;
    wire [7:0] _2283;
    wire [7:0] _2282;
    wire [7:0] _2281;
    reg [11:0] _2103;
    wire [11:0] _2257;
    wire [11:0] _4418;
    wire [11:0] _4419;
    wire [11:0] _231;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2258;
    wire [11:0] _2254;
    wire [11:0] _4420;
    wire [11:0] _4421;
    wire [11:0] _232;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2255;
    wire _1427;
    wire [11:0] _234;
    wire [12:0] _1415;
    wire _1421;
    wire _1422;
    wire _4425;
    wire _4426;
    wire _235;
    reg _2274;
    wire _4453;
    wire _4454;
    wire _237;
    wire _4427;
    wire _238;
    reg _4424;
    wire _4450;
    wire _1738;
    wire _1739;
    wire [12:0] _1733;
    wire [11:0] _240;
    wire [12:0] _1732;
    wire [12:0] f_pkt_addr1;
    wire _1735;
    wire _1736;
    wire [11:0] _242;
    wire [11:0] _4434;
    wire [11:0] _4435;
    wire [11:0] _4432;
    wire _4430;
    wire [11:0] _4433;
    wire [11:0] _4436;
    wire [11:0] _4438;
    wire [11:0] _243;
    reg [11:0] _1730;
    wire _1731;
    wire _1737;
    wire _1740;
    wire _2234;
    wire _2229;
    wire _2224;
    wire _4446;
    wire _4448;
    wire _244;
    reg _2222;
    wire _2218;
    wire _2219;
    wire _2223;
    wire _2225;
    wire _2230;
    wire _2235;
    wire f_pkt_tx_req1;
    wire _2245;
    wire _2246;
    wire _2242;
    wire _2243;
    wire _2244;
    wire _2247;
    wire f_pkt_gh;
    wire _4451;
    wire _4455;
    wire _4457;
    wire _4459;
    wire _4461;
    wire _245;
    reg _2250;
    wire _4462;
    wire _246;
    wire _1423;
    wire _1424;
    wire _1425;
    wire _248;
    wire _1426;
    wire _1428;
    wire [11:0] _4463;
    wire [11:0] _249;
    reg [11:0] _2102;
    wire [11:0] _2256;
    wire [11:0] _2259;
    wire [11:0] _2260;
    wire [3:0] _4464;
    wire [3:0] _250;
    reg [3:0] _2280;
    reg [7:0] _2297;
    wire [7:0] _4468;
    wire [7:0] _251;
    reg [7:0] _4467;
    wire [7:0] _252;
    wire _4272;
    wire _4273;
    wire [7:0] _4274;
    wire _253;
    wire _2571;
    wire _2569;
    wire _2570;
    wire _2572;
    wire [7:0] _4276;
    wire [6:0] _1768;
    wire [7:0] _1769;
    wire [6:0] _1748;
    wire [7:0] _1767;
    wire [7:0] _1770;
    wire [7:0] _4473;
    wire [7:0] _4474;
    wire [7:0] _4475;
    wire [7:0] _4476;
    wire [7:0] _4469;
    wire [7:0] _4470;
    wire [7:0] _4471;
    wire [7:0] _4472;
    wire [7:0] _4477;
    wire [7:0] _254;
    reg [7:0] g_byte;
    wire _2566;
    wire _2563;
    wire _2564;
    wire _2567;
    wire [7:0] _4277;
    wire _4278;
    wire [7:0] _4286;
    wire _256;
    wire [7:0] _4287;
    wire _4288;
    wire [2:0] _4485;
    wire [2:0] _4486;
    wire [2:0] _4487;
    wire [2:0] _4488;
    wire [2:0] _4489;
    wire [2:0] _4479;
    wire [2:0] _4480;
    wire [2:0] _4481;
    wire [2:0] _4482;
    wire [2:0] _4483;
    wire [2:0] _4490;
    wire [2:0] _4492;
    wire [2:0] _257;
    reg [2:0] g_bitpos;
    reg _4296;
    wire _259;
    wire [31:0] _261;
    wire [30:0] _4545;
    wire [31:0] _4547;
    wire _4538;
    wire _4539;
    wire [31:0] _4541;
    wire [30:0] _4535;
    wire [31:0] _4537;
    wire [31:0] _4542;
    wire [5:0] _263;
    wire [5:0] _4531;
    wire _4532;
    wire _4533;
    wire [9:0] _4526;
    wire _4528;
    wire _4529;
    wire _265;
    wire _4525;
    wire _4530;
    wire _4534;
    wire [31:0] _4543;
    wire [31:0] _4544;
    wire [5:0] _267;
    wire [5:0] _4502;
    wire [5:0] _4503;
    wire [5:0] _4504;
    wire [5:0] _4505;
    wire [5:0] _4496;
    wire [5:0] _4497;
    wire [5:0] _4498;
    wire [5:0] _4499;
    wire [5:0] _4500;
    wire [5:0] _4506;
    wire [5:0] _4507;
    wire [5:0] _4509;
    wire [5:0] _268;
    reg [5:0] g_left;
    wire _1680;
    wire _1681;
    wire _3719;
    wire _3718;
    wire _3720;
    wire _3721;
    wire [31:0] _4548;
    wire [31:0] _4549;
    wire [31:0] _4550;
    wire [31:0] _270;
    wire _4516;
    wire _4517;
    wire [31:0] _4519;
    wire [30:0] _4513;
    wire [31:0] _4515;
    wire [31:0] _4520;
    wire [30:0] _4510;
    wire [31:0] _4512;
    wire [31:0] _4521;
    wire [31:0] _4522;
    wire [31:0] _4523;
    wire [31:0] _4524;
    wire [31:0] _4551;
    wire [31:0] _4552;
    wire [31:0] _4554;
    wire [31:0] _271;
    reg [31:0] g_crc;
    wire _3725;
    wire _3726;
    wire _4297;
    wire _4298;
    wire _4555;
    wire _4556;
    wire _4558;
    wire _4560;
    wire _272;
    reg g_last;
    wire _2373;
    wire _2370;
    wire _2374;
    wire _4562;
    wire _4563;
    wire _4564;
    wire _4566;
    wire _273;
    reg g_prev;
    wire _1765;
    wire _4567;
    wire _4568;
    wire _274;
    reg _1761;
    wire _1757;
    wire _4570;
    wire _4572;
    wire _4574;
    wire _275;
    reg _1755;
    wire _1751;
    wire _1752;
    wire _1756;
    wire _1758;
    wire _1762;
    wire _1750;
    wire _1766;
    wire _2375;
    wire _2376;
    wire _2377;
    wire [15:0] _4585;
    wire [15:0] _4576;
    wire [15:0] _4577;
    wire [15:0] _4578;
    wire [15:0] _4579;
    wire [15:0] _4580;
    wire [15:0] _4586;
    wire [15:0] _4588;
    wire [15:0] _276;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1675;
    wire _1682;
    wire [2:0] _4605;
    wire [2:0] _4606;
    wire [2:0] _4624;
    wire [2:0] _4626;
    wire [2:0] _277;
    reg [2:0] g_run;
    wire _1623;
    wire [1:0] _279;
    wire _1618;
    wire _1619;
    wire _1624;
    wire _1625;
    wire _1626;
    wire _1640;
    wire _1649;
    wire _1655;
    wire _1700;
    wire f_pkt_push1;
    wire _1727;
    wire f_pkt_acc1;
    wire _4630;
    wire _4632;
    wire _280;
    reg f_pkt_wv1;
    wire _2237;
    wire _2238;
    wire _4679;
    wire _2211;
    wire _2212;
    wire [6:0] _1417;
    wire _4636;
    wire [6:0] _282;
    wire _4634;
    wire _4637;
    wire [6:0] _4639;
    wire [6:0] _4640;
    wire [6:0] _283;
    reg [6:0] _1418;
    wire [12:0] _1420;
    wire _2059;
    wire _2060;
    wire [12:0] _2054;
    wire [11:0] _285;
    wire [12:0] _2053;
    wire [12:0] f_pkt_addr0;
    wire _2056;
    wire _2057;
    wire [11:0] _287;
    wire [11:0] _4659;
    wire [11:0] _4656;
    wire _4654;
    wire [11:0] _4657;
    wire [1:0] _4643;
    wire [1:0] _4645;
    wire [1:0] _288;
    reg [1:0] _1722;
    wire _2045;
    wire _1718;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _4647;
    wire _4649;
    wire _4651;
    wire _289;
    reg f_pkt_wv0;
    wire _2043;
    wire _2047;
    wire _2038;
    wire f_pkt_push0;
    wire _2048;
    wire f_pkt_acc0;
    wire [11:0] _4660;
    wire [11:0] _4662;
    wire [11:0] _290;
    reg [11:0] _2051;
    wire _2052;
    wire _2058;
    wire _2061;
    wire _4669;
    wire _4671;
    wire _4673;
    wire _291;
    reg _2207;
    wire _2208;
    wire _2203;
    wire _2198;
    wire _4675;
    wire _4677;
    wire _292;
    reg _2196;
    wire _2192;
    wire _2193;
    wire _2197;
    wire _2199;
    wire _2204;
    wire _2209;
    wire f_pkt_tx_req0;
    wire _2213;
    wire f_pkt_g0;
    wire _4678;
    wire _4680;
    wire _4682;
    wire _294;
    wire f_spec_we;
    wire _4684;
    wire _295;
    reg _1709;
    wire _2190;
    wire _1715;
    wire _297;
    wire _1714;
    wire f_store_we;
    wire _1711;
    wire f_fetch_rd;
    wire _1713;
    wire _1717;
    wire _2189;
    wire _2191;
    wire _2217;
    wire f_pkt_g1;
    wire _4685;
    wire _4687;
    wire _4689;
    wire _298;
    reg _2233;
    wire _4694;
    wire _4690;
    wire _4691;
    wire _4692;
    wire _4696;
    wire _4429;
    wire _4698;
    wire _4442;
    wire _4440;
    wire _4443;
    wire _4444;
    wire _4700;
    wire _299;
    reg _2228;
    wire _4702;
    wire _300;
    wire _1659;
    wire _302;
    wire _1660;
    wire _1661;
    wire _1662;
    wire _4326;
    wire _4325;
    wire _4327;
    wire _4328;
    wire _4330;
    wire [15:0] _4713;
    wire [15:0] _4715;
    wire [15:0] _303;
    reg [15:0] g_ph;
    wire _1566;
    wire _1496;
    wire _1495;
    wire _1494;
    wire _1493;
    wire _1492;
    wire _1491;
    wire _1490;
    wire _1489;
    reg _1497;
    reg _1500;
    wire _1501;
    wire _1520;
    wire _1521;
    wire _1569;
    wire [17:0] _1560;
    wire _1558;
    wire _1559;
    wire [18:0] _1561;
    wire [17:0] _1556;
    wire [14:0] _1547;
    wire [15:0] _1548;
    reg [15:0] _1551;
    wire [18:0] _1553;
    wire _1554;
    wire _1555;
    wire [18:0] _1557;
    wire _1562;
    wire _4716;
    wire _4717;
    wire _4722;
    wire _4724;
    wire _304;
    reg g_hoff;
    wire _1503;
    wire [16:0] _1519;
    wire [18:0] _1525;
    wire _1526;
    wire _1527;
    wire [18:0] _1529;
    wire [17:0] _1481;
    wire [18:0] _1474;
    wire [15:0] _306;
    wire [14:0] _1467;
    wire [15:0] _1468;
    wire [18:0] _1469;
    wire [16:0] _1470;
    wire [18:0] _1472;
    wire [18:0] _1475;
    reg [18:0] _1478;
    wire _1479;
    wire _1480;
    wire [18:0] _1482;
    wire _1530;
    wire _1544;
    wire _770;
    wire _1463;
    wire _1462;
    wire _1464;
    wire _1545;
    wire _1563;
    wire _1565;
    wire _1591;
    wire [1:0] _308;
    wire _1458;
    wire _1459;
    wire _1456;
    wire _1460;
    wire _1453;
    reg _1450;
    wire _1443;
    wire _1442;
    wire _1441;
    wire _1440;
    wire _1439;
    wire _1438;
    wire _1437;
    wire _1436;
    wire [2:0] _310;
    reg _1444;
    reg _1447;
    wire _1451;
    wire _1452;
    wire _1454;
    wire _1461;
    wire _1594;
    wire _312;
    wire _1615;
    wire _314;
    wire _1435;
    wire _1616;
    wire [1:0] _4786;
    wire _1657;
    wire [1:0] _4788;
    wire _4494;
    wire [1:0] _4795;
    wire _2346;
    wire [1:0] _4802;
    wire _2343;
    wire _2344;
    wire [1:0] _4804;
    wire [1:0] _315;
    reg [1:0] g_mode;
    wire _1434;
    wire _1663;
    wire _1665;
    wire _1674;
    wire _2568;
    wire _2574;
    wire _2578;
    wire _2559;
    wire _2560;
    wire _2561;
    wire _2562;
    wire _2579;
    wire _2544;
    wire _2542;
    wire _2545;
    wire _4805;
    wire _4806;
    wire _316;
    wire _4808;
    wire [4:0] _4811;
    wire [4:0] _317;
    reg [4:0] _3863;
    reg [7:0] _4065;
    wire _3859;
    wire _3860;
    wire [7:0] _4066;
    wire _318;
    wire _2555;
    wire _2553;
    wire _2554;
    wire _2556;
    wire [7:0] _4068;
    wire [6:0] _2089;
    wire [7:0] _2090;
    wire [6:0] _2069;
    wire [7:0] _2088;
    wire [7:0] _2091;
    wire [7:0] _4816;
    wire [7:0] _4817;
    wire [7:0] _4818;
    wire [7:0] _4819;
    wire [7:0] _4812;
    wire [7:0] _4813;
    wire [7:0] _4814;
    wire [7:0] _4815;
    wire [7:0] _4820;
    wire [7:0] _319;
    reg [7:0] g_byte_0;
    wire [7:0] _4069;
    wire _4070;
    wire [7:0] _4078;
    wire _321;
    wire [7:0] _4079;
    wire _4080;
    wire [2:0] _4828;
    wire [2:0] _4829;
    wire [2:0] _4830;
    wire [2:0] _4831;
    wire [2:0] _4832;
    wire [2:0] _4822;
    wire [2:0] _4823;
    wire [2:0] _4824;
    wire [2:0] _4825;
    wire [2:0] _4826;
    wire [2:0] _4833;
    wire [2:0] _4835;
    wire [2:0] _322;
    reg [2:0] g_bitpos_0;
    reg _4088;
    wire _324;
    wire [31:0] _326;
    wire [30:0] _4888;
    wire [31:0] _4890;
    wire _4881;
    wire _4882;
    wire [31:0] _4884;
    wire [30:0] _4878;
    wire [31:0] _4880;
    wire [31:0] _4885;
    wire [5:0] _328;
    wire [5:0] _4874;
    wire _4875;
    wire _4876;
    wire [9:0] _4869;
    wire _4871;
    wire _4872;
    wire _330;
    wire _4868;
    wire _4873;
    wire _4877;
    wire [31:0] _4886;
    wire [31:0] _4887;
    wire [5:0] _332;
    wire [5:0] _4845;
    wire [5:0] _4846;
    wire [5:0] _4847;
    wire [5:0] _4848;
    wire [5:0] _4839;
    wire [5:0] _4840;
    wire [5:0] _4841;
    wire [5:0] _4842;
    wire [5:0] _4843;
    wire [5:0] _4849;
    wire [5:0] _4850;
    wire [5:0] _4852;
    wire [5:0] _333;
    reg [5:0] g_left_0;
    wire _2017;
    wire _2018;
    wire _3795;
    wire _3794;
    wire _3796;
    wire _3797;
    wire [31:0] _4891;
    wire _1962;
    wire [31:0] _4892;
    wire [31:0] _4893;
    wire [31:0] _335;
    wire _4859;
    wire _4860;
    wire [31:0] _4862;
    wire [30:0] _4856;
    wire [31:0] _4858;
    wire [31:0] _4863;
    wire [30:0] _4853;
    wire [31:0] _4855;
    wire [31:0] _4864;
    wire [31:0] _4865;
    wire [31:0] _4866;
    wire [31:0] _4867;
    wire [31:0] _4894;
    wire [31:0] _4895;
    wire [31:0] _4897;
    wire [31:0] _336;
    reg [31:0] g_crc_0;
    wire _3801;
    wire _3802;
    wire _4089;
    wire _4090;
    wire _4898;
    wire _4899;
    wire _4901;
    wire _4903;
    wire _337;
    reg g_last_0;
    wire _2330;
    wire _2327;
    wire _2331;
    wire _4905;
    wire _4906;
    wire _4907;
    wire _4909;
    wire _338;
    reg g_prev_0;
    wire _2086;
    wire _4910;
    wire _4911;
    wire _339;
    reg _2082;
    wire _2078;
    wire _4913;
    wire _4915;
    wire _4917;
    wire _340;
    reg _2076;
    wire _2072;
    wire _2073;
    wire _2077;
    wire _2079;
    wire _2083;
    wire _2071;
    wire _2087;
    wire _2332;
    wire _2333;
    wire _2334;
    wire [15:0] _4928;
    wire [15:0] _4919;
    wire [15:0] _4920;
    wire [15:0] _4921;
    wire [15:0] _4922;
    wire [15:0] _4923;
    wire [15:0] _4929;
    wire [15:0] _4931;
    wire [15:0] _341;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2012;
    wire _2019;
    wire [2:0] _4948;
    wire [2:0] _4949;
    wire [2:0] _4967;
    wire [2:0] _4969;
    wire [2:0] _342;
    reg [2:0] g_run_0;
    wire _1960;
    wire [1:0] _344;
    wire _1955;
    wire _1956;
    wire _1961;
    wire _2547;
    wire _2548;
    wire _2551;
    wire _1949;
    wire _1950;
    reg _1946;
    wire _1947;
    wire _1939;
    wire _1938;
    wire _1937;
    wire _1936;
    wire _1935;
    wire _1934;
    wire _1933;
    wire _1932;
    wire [2:0] _346;
    reg _1940;
    reg _1943;
    wire _1948;
    wire _348;
    wire _1951;
    wire _2007;
    wire _1907;
    wire _1908;
    wire _2004;
    wire _2003;
    wire _2005;
    wire _2008;
    wire _2009;
    wire _2010;
    wire _2001;
    wire _2000;
    wire _2002;
    wire _2011;
    wire _2552;
    wire _2558;
    wire _4970;
    wire _4971;
    wire _4972;
    wire _4976;
    wire _4653;
    wire _4978;
    wire _4666;
    wire _4664;
    wire _4667;
    wire _4668;
    wire _4980;
    wire _349;
    reg _2202;
    wire _4982;
    wire _350;
    wire _1996;
    wire _352;
    wire _1997;
    wire _1998;
    wire _1999;
    wire _4118;
    wire _4117;
    wire _4119;
    wire _4120;
    wire _4122;
    wire [15:0] _4993;
    wire [15:0] _4995;
    wire [15:0] _353;
    reg [15:0] g_ph_0;
    wire _1903;
    wire _1833;
    wire _1832;
    wire _1831;
    wire _1830;
    wire _1829;
    wire _1828;
    wire _1827;
    wire [7:0] _355;
    reg [7:0] _1488;
    wire _1826;
    reg _1834;
    reg _1837;
    wire _1838;
    wire _1857;
    wire _1858;
    wire _1906;
    wire [17:0] _1897;
    wire _1895;
    wire _1896;
    wire [18:0] _1898;
    wire [17:0] _1893;
    wire [14:0] _1884;
    wire [15:0] _1885;
    reg [15:0] _1888;
    wire [18:0] _1890;
    wire _1891;
    wire _1892;
    wire [18:0] _1894;
    wire _1899;
    wire _4996;
    wire _4997;
    wire _5002;
    wire _5004;
    wire _356;
    reg g_hoff_0;
    wire _1840;
    wire [16:0] _1856;
    wire [18:0] _1862;
    wire _1863;
    wire _1864;
    wire [18:0] _1866;
    wire [17:0] _1821;
    wire [18:0] _1814;
    wire [15:0] _358;
    wire [14:0] _1807;
    wire [15:0] _1808;
    wire [18:0] _1809;
    wire [16:0] _1810;
    wire [18:0] _1812;
    wire [18:0] _1815;
    reg [18:0] _1818;
    wire _1819;
    wire _1820;
    wire [18:0] _1822;
    wire _1867;
    wire _1881;
    wire _756;
    wire _1803;
    wire _1802;
    wire _1804;
    wire _1882;
    wire _1900;
    wire _1902;
    wire _1928;
    wire _1798;
    wire _1799;
    wire _1796;
    wire _1800;
    wire _1793;
    reg _1790;
    wire _1783;
    wire _1782;
    wire _1781;
    wire _1780;
    wire _1779;
    wire _1778;
    wire _1777;
    wire _1776;
    wire [2:0] _360;
    reg _1784;
    reg _1787;
    wire _1791;
    wire _1792;
    wire _1794;
    wire _1801;
    wire _1931;
    wire _1952;
    wire [1:0] _362;
    wire _2310;
    wire _2311;
    wire _364;
    wire _2307;
    wire _366;
    wire _368;
    wire _2304;
    wire _2305;
    wire _2306;
    wire _2308;
    wire _2312;
    wire _2313;
    wire _2318;
    wire [1:0] _5018;
    wire [1:0] _5070;
    wire _1994;
    wire [1:0] _5072;
    wire _4837;
    wire [1:0] _5079;
    wire _2303;
    wire [1:0] _5086;
    wire [2:0] _3410;
    wire [2:0] _3409;
    wire [2:0] _3408;
    wire [2:0] _3407;
    reg [2:0] _3411;
    wire _3403;
    wire _3402;
    wire _3401;
    wire _3400;
    reg _3404;
    wire _5005;
    wire _5006;
    wire [2:0] _5008;
    wire [2:0] _369;
    wire _2300;
    wire _2301;
    wire [1:0] _5088;
    wire [1:0] _370;
    reg [1:0] g_mode_0;
    wire _1774;
    wire _1775;
    wire _1953;
    wire _1963;
    wire _1977;
    wire _1986;
    wire _1992;
    wire _2037;
    wire _2390;
    wire _3842;
    wire _372;
    wire _3843;
    wire _373;
    wire _3869;
    wire _3871;
    wire _5089;
    wire [5:0] _5095;
    reg [5:0] _5098;
    wire [5:0] _374;
    wire _731;
    wire [7:0] _5100;
    wire [1:0] _2539;
    wire [1:0] _2537;
    wire [1:0] _2536;
    wire [1:0] _2535;
    wire [1:0] _2534;
    reg [1:0] _2538;
    wire [1:0] _2540;
    reg [7:0] _5112;
    wire [7:0] _5113;
    wire [7:0] _375;
    reg [7:0] _724;
    wire _725;
    wire [7:0] _5124;
    wire [7:0] _5123;
    wire [7:0] _5122;
    wire [1:0] _5119;
    wire [111:0] _858;
    wire [1:0] _5117;
    wire [111:0] _852;
    wire [1:0] _5116;
    wire [1:0] _5115;
    wire [1:0] _5114;
    reg [1:0] _5118;
    wire [1:0] _5120;
    reg [7:0] _5125;
    wire [7:0] _5126;
    wire [7:0] _376;
    reg [7:0] _719;
    wire _721;
    wire [3:0] _963;
    reg _964;
    wire _966;
    wire [15:0] _958;
    wire _960;
    wire [15:0] _949;
    wire [16:0] _950;
    wire [16:0] _951;
    reg [16:0] _954;
    wire _955;
    wire _956;
    wire [15:0] _945;
    wire _947;
    wire [2:0] _679;
    wire [2:0] _5141;
    wire _5137;
    wire _5138;
    wire _5135;
    wire _5139;
    wire [2:0] _5142;
    wire _5132;
    wire _5133;
    wire _5131;
    wire _5134;
    wire [2:0] _5144;
    wire _5128;
    wire [2:0] _5130;
    wire _5127;
    wire [2:0] _5145;
    wire [2:0] _377;
    reg [2:0] _675;
    wire _677;
    wire [2:0] _680;
    wire _670;
    wire _671;
    wire _669;
    wire _672;
    wire [2:0] _682;
    wire _666;
    wire _667;
    wire [2:0] _683;
    wire _929;
    wire [2:0] _931;
    wire [2:0] _658;
    wire [2:0] _5160;
    wire _5156;
    wire _5157;
    wire _5154;
    wire _5158;
    wire [2:0] _5161;
    wire _5151;
    wire _5152;
    wire _5150;
    wire _5153;
    wire [2:0] _5163;
    wire _5147;
    wire [2:0] _5149;
    wire _5146;
    wire [2:0] _5164;
    wire [2:0] _378;
    reg [2:0] _654;
    wire _656;
    wire [2:0] _659;
    wire _649;
    wire _650;
    wire _648;
    wire _651;
    wire [2:0] _661;
    wire _645;
    wire _646;
    wire [2:0] _662;
    wire _926;
    wire [2:0] _928;
    wire _932;
    wire [2:0] _933;
    wire [2:0] _635;
    wire [2:0] _5179;
    wire _5175;
    wire _5176;
    wire _5173;
    wire _5177;
    wire [2:0] _5180;
    wire _5170;
    wire _5171;
    wire _5169;
    wire _5172;
    wire [2:0] _5182;
    wire _5166;
    wire [2:0] _5168;
    wire _5165;
    wire [2:0] _5183;
    wire [2:0] _379;
    reg [2:0] _631;
    wire _633;
    wire [2:0] _636;
    wire _626;
    wire _627;
    wire _625;
    wire _628;
    wire [2:0] _638;
    wire _622;
    wire _623;
    wire [2:0] _639;
    wire _921;
    wire [2:0] _923;
    wire [2:0] _614;
    wire [2:0] _5198;
    wire _5194;
    wire _5195;
    wire _5192;
    wire _5196;
    wire [2:0] _5199;
    wire _5189;
    wire _5190;
    wire _5188;
    wire _5191;
    wire [2:0] _5201;
    wire _5185;
    wire [2:0] _5187;
    wire _5184;
    wire [2:0] _5202;
    wire [2:0] _380;
    reg [2:0] _610;
    wire _612;
    wire [2:0] _615;
    wire _605;
    wire _606;
    wire _604;
    wire _607;
    wire [2:0] _617;
    wire _601;
    wire _602;
    wire [2:0] _618;
    wire _918;
    wire [2:0] _920;
    wire _924;
    wire [2:0] _925;
    wire _934;
    wire [2:0] _935;
    wire [2:0] _589;
    wire [2:0] _5217;
    wire _5213;
    wire _5214;
    wire _5211;
    wire _5215;
    wire [2:0] _5218;
    wire _5208;
    wire _5209;
    wire _5207;
    wire _5210;
    wire [2:0] _5220;
    wire _5204;
    wire [2:0] _5206;
    wire _5203;
    wire [2:0] _5221;
    wire [2:0] _381;
    reg [2:0] _585;
    wire _587;
    wire [2:0] _590;
    wire _580;
    wire _581;
    wire _579;
    wire _582;
    wire [2:0] _592;
    wire _576;
    wire _577;
    wire [2:0] _593;
    wire _911;
    wire [2:0] _913;
    wire [2:0] _568;
    wire [2:0] _5236;
    wire _5232;
    wire _5233;
    wire _5230;
    wire _5234;
    wire [2:0] _5237;
    wire _5227;
    wire _5228;
    wire _5226;
    wire _5229;
    wire [2:0] _5239;
    wire _5223;
    wire [2:0] _5225;
    wire _5222;
    wire [2:0] _5240;
    wire [2:0] _382;
    reg [2:0] _564;
    wire _566;
    wire [2:0] _569;
    wire _559;
    wire _560;
    wire _558;
    wire _561;
    wire [2:0] _571;
    wire _555;
    wire _556;
    wire [2:0] _572;
    wire _908;
    wire [2:0] _910;
    wire _914;
    wire [2:0] _915;
    wire [2:0] _545;
    wire [2:0] _5255;
    wire _5251;
    wire _5252;
    wire _5249;
    wire _5253;
    wire [2:0] _5256;
    wire _5246;
    wire _5247;
    wire _5245;
    wire _5248;
    wire [2:0] _5258;
    wire _5242;
    wire [2:0] _5244;
    wire _5241;
    wire [2:0] _5259;
    wire [2:0] _383;
    reg [2:0] _541;
    wire _543;
    wire [2:0] _546;
    wire _536;
    wire _537;
    wire _535;
    wire _538;
    wire [2:0] _548;
    wire _532;
    wire _533;
    wire [2:0] _549;
    wire _903;
    wire [2:0] _905;
    wire [2:0] _524;
    wire [2:0] _5274;
    wire _5270;
    wire _5271;
    wire _5268;
    wire _5272;
    wire [2:0] _5275;
    wire _5265;
    wire _5266;
    wire _5264;
    wire _5267;
    wire [2:0] _5277;
    wire _5261;
    wire [2:0] _5263;
    wire _5260;
    wire [2:0] _5278;
    wire [2:0] _384;
    reg [2:0] _520;
    wire _522;
    wire [2:0] _525;
    wire _515;
    wire _516;
    wire _514;
    wire _517;
    wire [2:0] _527;
    wire _511;
    wire _512;
    wire [2:0] _528;
    wire [7:0] _899;
    wire _900;
    wire [2:0] _902;
    wire _906;
    wire [2:0] _907;
    wire _916;
    wire [2:0] _917;
    wire _936;
    wire [2:0] _937;
    wire [16:0] _938;
    wire _5281;
    wire [127:0] _5282;
    wire _5279;
    wire [127:0] _5283;
    wire [127:0] _385;
    reg [127:0] _433;
    wire _500;
    wire _501;
    wire [127:0] _502;
    wire _5286;
    wire [127:0] _5287;
    wire _5284;
    wire [127:0] _5288;
    wire [127:0] _386;
    reg [127:0] _430;
    wire _496;
    wire _497;
    wire [127:0] _498;
    wire _5291;
    wire [127:0] _5292;
    wire _5289;
    wire [127:0] _5293;
    wire [127:0] _387;
    reg [127:0] _427;
    wire _492;
    wire _493;
    wire [127:0] _494;
    wire [127:0] _389;
    wire _488;
    wire _489;
    wire [127:0] _490;
    wire [511:0] _503;
    wire [111:0] _895;
    wire [15:0] _896;
    wire [16:0] _897;
    wire [16:0] _939;
    reg [16:0] _942;
    wire gnd;
    wire [16:0] _894;
    wire _943;
    wire _944;
    wire _948;
    wire _957;
    wire [15:0] _5321;
    wire _5317;
    wire _5318;
    wire _5319;
    wire [15:0] _5322;
    wire _5301;
    wire _5302;
    wire [15:0] _5324;
    wire [15:0] _5326;
    wire [15:0] _390;
    reg [15:0] _476;
    wire [15:0] _5338;
    wire _5334;
    wire _5335;
    wire [8:0] _5313;
    wire _5314;
    wire [5:0] _5311;
    wire [5:0] _5310;
    wire _5312;
    wire [8:0] _5305;
    wire [8:0] _5327;
    wire [8:0] _5328;
    wire [8:0] _5330;
    wire [8:0] _391;
    reg [8:0] _5306;
    wire [2:0] _5307;
    wire _5309;
    wire [1:0] _5303;
    reg _5315;
    wire _5336;
    wire [15:0] _5339;
    wire _5331;
    wire _5332;
    wire [15:0] _5341;
    wire [15:0] _5343;
    wire [15:0] _392;
    reg [15:0] _473;
    wire [1:0] _890;
    reg [15:0] _891;
    wire _893;
    wire _961;
    reg [7:0] _458;
    wire [7:0] f_chg_now;
    wire _5345;
    wire [7:0] _5347;
    wire _5344;
    wire [7:0] _5348;
    wire [7:0] _5350;
    wire [7:0] _393;
    reg [7:0] _455;
    wire [7:0] f_changed_all;
    wire [7:0] _884;
    wire _886;
    wire _887;
    wire [7:0] f_chgmask1;
    wire _883;
    wire _888;
    wire [7:0] _877;
    wire [7:0] _875;
    wire vdd;
    wire _395;
    wire _397;
    wire [7:0] _399;
    reg [7:0] _439;
    reg [7:0] _442;
    wire [7:0] _876;
    wire [7:0] _878;
    wire _880;
    wire [111:0] _846;
    wire f_valid1;
    wire _881;
    wire _889;
    wire _962;
    wire _967;
    wire _1006;
    wire _1007;
    wire _1011;
    wire f_fire1;
    wire [1:0] _1155;
    wire [1:0] f_winner;
    reg [2:0] _5298;
    wire [2:0] _5300;
    wire _5351;
    wire _2463;
    wire f_in_fetch;
    wire _2464;
    wire _2465;
    wire _5352;
    wire [15:0] _5361;
    wire [15:0] _5363;
    wire [15:0] _400;
    reg [15:0] _470;
    wire [1:0] _2716;
    reg [15:0] _2717;
    wire [15:0] _2715;
    wire _2718;
    wire [63:0] _841;
    wire _2713;
    wire _2711;
    wire _2712;
    wire _2714;
    wire _2719;
    wire _2724;
    wire _2732;
    wire f_viol_now;
    wire [2:0] _5369;
    wire [2:0] _5372;
    wire _5365;
    wire [2:0] _5373;
    wire _5364;
    wire [2:0] _5376;
    wire [2:0] _5378;
    wire [2:0] _401;
    reg [2:0] f_beat;
    wire _5381;
    wire [127:0] _5382;
    wire _5379;
    wire [127:0] _5383;
    wire [127:0] _402;
    reg [127:0] _424;
    wire [511:0] _434;
    wire [111:0] _435;
    wire f_valid0;
    wire _449;
    wire _466;
    wire _715;
    wire _783;
    wire _830;
    wire f_in_eval;
    wire _831;
    wire _840;
    wire f_fire0;
    wire _1241;
    wire _1242;
    wire _1337;
    wire [1:0] _5402;
    wire _5387;
    wire [1:0] _5389;
    wire _5385;
    wire [1:0] _5403;
    wire _5384;
    wire [1:0] _5406;
    wire _404;
    wire [1:0] _5408;
    wire [1:0] _5410;
    wire [1:0] _405;
    reg [1:0] _419;
    wire _1395;
    wire _407;
    wire _3517;
    wire _3519;
    wire _5412;
    wire _5422;
    wire _408;
    reg f_sweeping;
    wire _5435;
    wire _409;
    reg f_image_valid;
    wire _411;
    wire _2661;
    wire _2662;
    wire [7:0] _5459;
    wire [7:0] _412;
    reg [7:0] f_pout;
    wire _3442;
    wire [23:0] _414;
    wire [2:0] _3438;
    reg _3449;
    wire [7:0] _3513;
    wire [7:0] _5461;
    assign _1388 = _89[11:0];
    assign _1385 = _1378 < _1375;
    assign _1386 = _1360 & _1385;
    assign _1387 = _1386 ? _1375 : _1378;
    assign _1389 = _1387 < _1388;
    assign _1390 = _1389 ? _1388 : _1387;
    assign _1391 = _1371 ? _1387 : _1390;
    assign _1377 = 12'b000000000000;
    assign _1234 = 12'b111111111111;
    assign _1231 = _1229[11:0];
    assign _1228 = 13'b0000000000000;
    assign _1225 = 10'b0000000000;
    assign _1226 = { _1225,
                     _1222 };
    assign _1227 = _1218 - _1226;
    assign _1221 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1201 <= _797;
        1:
            _1201 <= _976;
        2:
            _1201 <= _1114;
        default:
            _1201 <= _1200;
        endcase
    end
    assign _1 = _1201;
    always @(posedge _397) begin
        if (_395)
            _1222 <= _1221;
        else
            _1222 <= _1;
    end
    assign _1223 = { _1225,
                     _1222 };
    assign _1208 = 13'b1111111111111;
    assign _1207 = _1205[12:0];
    assign _1202 = 16'b0001111111111111;
    assign _1206 = _1202 < _1205;
    assign _1209 = _1206 ? _1208 : _1207;
    assign _2 = _1209;
    always @(posedge _397) begin
        if (_395)
            _1218 <= _1228;
        else
            _1218 <= _2;
    end
    assign _1224 = _1218 < _1223;
    assign _1229 = _1224 ? _1228 : _1227;
    assign _1215 = 13'b0111111111111;
    assign _1230 = _1215 < _1229;
    assign _1233 = _1230 ? _1234 : _1231;
    assign _1213 = 1'b0;
    assign _1210 = 16'b1111111111111111;
    assign _1211 = _1205 == _1210;
    assign _3 = _1211;
    always @(posedge _397) begin
        if (_395)
            _1214 <= _1213;
        else
            _1214 <= _3;
    end
    assign _1235 = _1214 ? _1234 : _1233;
    assign _4 = _1235;
    always @(posedge _397) begin
        if (_395)
            _1378 <= _1377;
        else
            _1378 <= _4;
    end
    assign _1238 = _1205[11:0];
    always @* begin
        case (f_winner)
        0:
            _1204 <= _467;
        1:
            _1204 <= _890;
        2:
            _1204 <= _1028;
        default:
            _1204 <= _1203;
        endcase
    end
    always @* begin
        case (_1204)
        0:
            _1205 <= _470;
        1:
            _1205 <= _473;
        2:
            _1205 <= _476;
        default:
            _1205 <= _476;
        endcase
    end
    assign _1236 = 16'b0000111111111111;
    assign _1237 = _1236 < _1205;
    assign _1240 = _1237 ? _1234 : _1238;
    assign _5 = _1240;
    always @(posedge _397) begin
        if (_395)
            _1375 <= _1377;
        else
            _1375 <= _5;
    end
    assign _1379 = _1375 < _1378;
    assign _1380 = _1360 & _1379;
    assign _1381 = _1380 ? _1375 : _1378;
    assign _1372 = _89[23:12];
    assign _1382 = _1372 < _1381;
    assign _1383 = _1382 ? _1372 : _1381;
    assign _1370 = 8'b00000000;
    assign _1371 = _1355 == _1370;
    assign _1384 = _1371 ? _1381 : _1383;
    assign _1368 = 8'b11111111;
    assign _1367 = _1365[7:0];
    assign _1362 = 2'b10;
    assign _1361 = 2'b01;
    assign _1350 = _1346 == _1349;
    assign _1342 = _1338 & _1341;
    assign _1351 = _1342 & _1350;
    assign _6 = _1351;
    always @(posedge _397) begin
        if (_395)
            _1360 <= _1213;
        else
            _1360 <= _6;
    end
    assign _1363 = _1360 ? _1362 : _1361;
    assign _1357 = 7'b0000000;
    assign _1364 = { _1357,
                     _1363 };
    assign _1355 = _89[31:24];
    assign _1356 = { gnd,
                     _1355 };
    assign _1365 = _1356 + _1364;
    assign _1366 = _1365[8:8];
    assign _1369 = _1366 ? _1368 : _1367;
    assign _1392 = { _1369,
                     _1384,
                     _1391 };
    assign _8 = host_cov_wdata;
    assign _1393 = _1354 ? _1392 : _8;
    assign _1406 = _1354 | f_host_cov_we;
    assign _1404 = ~ f_sweeping;
    assign _1399 = ~ _1341;
    assign _1397 = ~ _1354;
    assign _1396 = _58 & _1395;
    assign _1398 = _1396 & _1397;
    assign _1400 = _1398 & _1399;
    assign f_host_cov_we = _1400 & _1404;
    assign _1408 = ~ f_host_cov_we;
    assign _1407 = ~ _1354;
    assign _1409 = _1407 & _1408;
    assign _12 = _1349;
    always @(posedge _397) begin
        if (_395)
            _1413 <= _1370;
        else
            _1413 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1410 = _1341 ? _1349 : _14;
    assign _1414 = _1354 ? _1413 : _1410;
    assign _17 = host_rec_wdata;
    assign _2183 = _389[7:0];
    assign _2181 = 4'b0000;
    assign _2180 = _2103[3:0];
    assign _2182 = _2180 == _2181;
    assign _2184 = _2182 ? _2108 : _2183;
    assign _2178 = _389[15:8];
    assign _2176 = 4'b0001;
    assign _2175 = _2103[3:0];
    assign _2177 = _2175 == _2176;
    assign _2179 = _2177 ? _2108 : _2178;
    assign _2173 = _389[23:16];
    assign _2171 = 4'b0010;
    assign _2170 = _2103[3:0];
    assign _2172 = _2170 == _2171;
    assign _2174 = _2172 ? _2108 : _2173;
    assign _2168 = _389[31:24];
    assign _2166 = 4'b0011;
    assign _2165 = _2103[3:0];
    assign _2167 = _2165 == _2166;
    assign _2169 = _2167 ? _2108 : _2168;
    assign _2163 = _389[39:32];
    assign _2161 = 4'b0100;
    assign _2160 = _2103[3:0];
    assign _2162 = _2160 == _2161;
    assign _2164 = _2162 ? _2108 : _2163;
    assign _2158 = _389[47:40];
    assign _2156 = 4'b0101;
    assign _2155 = _2103[3:0];
    assign _2157 = _2155 == _2156;
    assign _2159 = _2157 ? _2108 : _2158;
    assign _2153 = _389[55:48];
    assign _2151 = 4'b0110;
    assign _2150 = _2103[3:0];
    assign _2152 = _2150 == _2151;
    assign _2154 = _2152 ? _2108 : _2153;
    assign _2148 = _389[63:56];
    assign _2146 = 4'b0111;
    assign _2145 = _2103[3:0];
    assign _2147 = _2145 == _2146;
    assign _2149 = _2147 ? _2108 : _2148;
    assign _2143 = _389[71:64];
    assign _2141 = 4'b1000;
    assign _2140 = _2103[3:0];
    assign _2142 = _2140 == _2141;
    assign _2144 = _2142 ? _2108 : _2143;
    assign _2138 = _389[79:72];
    assign _2136 = 4'b1001;
    assign _2135 = _2103[3:0];
    assign _2137 = _2135 == _2136;
    assign _2139 = _2137 ? _2108 : _2138;
    assign _2133 = _389[87:80];
    assign _2131 = 4'b1010;
    assign _2130 = _2103[3:0];
    assign _2132 = _2130 == _2131;
    assign _2134 = _2132 ? _2108 : _2133;
    assign _2128 = _389[95:88];
    assign _2126 = 4'b1011;
    assign _2125 = _2103[3:0];
    assign _2127 = _2125 == _2126;
    assign _2129 = _2127 ? _2108 : _2128;
    assign _2123 = _389[103:96];
    assign _2121 = 4'b1100;
    assign _2120 = _2103[3:0];
    assign _2122 = _2120 == _2121;
    assign _2124 = _2122 ? _2108 : _2123;
    assign _2118 = _389[111:104];
    assign _2116 = 4'b1101;
    assign _2115 = _2103[3:0];
    assign _2117 = _2115 == _2116;
    assign _2119 = _2117 ? _2108 : _2118;
    assign _2113 = _389[119:112];
    assign _2111 = 4'b1110;
    assign _2110 = _2103[3:0];
    assign _2112 = _2110 == _2111;
    assign _2114 = _2112 ? _2108 : _2113;
    assign _19 = host_pkt_wdata;
    assign _1432 = _1428 ? _19 : _1431;
    assign _20 = _1432;
    always @(posedge _397) begin
        if (_395)
            _1431 <= _1370;
        else
            _1431 <= _20;
    end
    assign _1772 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _1772;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wd1 <= _1370;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2093 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2093;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wd0 <= _1370;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_1722)
        0:
            _2108 <= f_pkt_wd0;
        1:
            _2108 <= f_pkt_wd1;
        2:
            _2108 <= _1431;
        default:
            _2108 <= _1431;
        endcase
    end
    assign _2107 = _389[127:120];
    assign _2105 = 4'b1111;
    assign _2104 = _2103[3:0];
    assign _2106 = _2104 == _2105;
    assign _2109 = _2106 ? _2108 : _2107;
    assign _2185 = { _2109,
                     _2114,
                     _2119,
                     _2124,
                     _2129,
                     _2134,
                     _2139,
                     _2144,
                     _2149,
                     _2154,
                     _2159,
                     _2164,
                     _2169,
                     _2174,
                     _2179,
                     _2184 };
    assign _2186 = f_store_we ? _17 : _2185;
    assign _2187 = f_store_we | f_rmw_go;
    assign _2241 = f_pkt_g0 | f_pkt_g1;
    assign _2252 = _2241 | f_pkt_gh;
    assign _2188 = f_fetch_rd | f_sweeping;
    assign _2253 = _2188 | _2252;
    assign _2268 = f_beat[1:0];
    assign _2269 = { _1345,
                     _2268 };
    assign _2266 = f_sw_cnt[11:4];
    assign _27 = host_rec_waddr;
    assign _2261 = _2260[11:4];
    assign _2262 = f_store_we ? _27 : _2261;
    assign _2267 = f_sweeping ? _2266 : _2262;
    assign _2270 = f_fetch_rd ? _2269 : _2267;
    assign _2271 = { _1730,
                     _2051 };
    assign _2298 = _2274 ? _2297 : _2277;
    assign _31 = _2298;
    always @(posedge _397) begin
        if (_395)
            _2277 <= _1370;
        else
            _2277 <= _31;
    end
    assign _2335 = 3'b001;
    assign _2336 = _2334 ? _2335 : _2325;
    assign _2323 = 3'b100;
    assign _2322 = 3'b010;
    assign _2324 = f_lane0_out ? _2323 : _2322;
    assign _2325 = _2318 ? _2324 : _2321;
    assign _2337 = _1953 ? _2336 : _2325;
    assign _2339 = _2303 ? _1221 : _2337;
    assign _2341 = _2301 ? _1221 : _2339;
    assign _34 = _2341;
    always @(posedge _397) begin
        if (_395)
            _2321 <= _1221;
        else
            _2321 <= _34;
    end
    assign _2386 = { _756,
                     _759,
                     _762,
                     _765,
                     gnd,
                     _2321 };
    assign _2379 = _2377 ? _2335 : _2368;
    assign _2367 = f_lane1_out ? _2323 : _2322;
    assign _2368 = _2361 ? _2367 : _2364;
    assign _2380 = _1616 ? _2379 : _2368;
    assign _2382 = _2346 ? _1221 : _2380;
    assign _2384 = _2344 ? _1221 : _2382;
    assign _35 = _2384;
    always @(posedge _397) begin
        if (_395)
            _2364 <= _1221;
        else
            _2364 <= _35;
    end
    assign _2385 = { _770,
                     _773,
                     _776,
                     _779,
                     gnd,
                     _2364 };
    assign _2387 = { _2385,
                     _2386 };
    assign _2415 = 8'b00000001;
    assign _2416 = _2410 + _2415;
    assign _2412 = _2410 == _1368;
    assign _2413 = ~ _2412;
    assign _2404 = ~ _1992;
    assign _2401 = _2027 == _1221;
    assign _2402 = ~ _2401;
    assign _2398 = _1774 | _756;
    assign _2395 = ~ _1994;
    assign _2396 = _2301 & _2395;
    assign _2397 = _2396 & _368;
    assign _2399 = _2397 & _2398;
    assign _2403 = _2399 & _2402;
    assign _2405 = _2403 & _2404;
    assign _2394 = _2390 & _2393;
    assign _2406 = _2394 | _2405;
    assign _2407 = _2406 | _72;
    assign _2414 = _2407 & _2413;
    assign _2417 = _2414 ? _2416 : _2410;
    assign _2419 = _42 ? _1370 : _2417;
    assign _37 = _2419;
    always @(posedge _397) begin
        if (_395)
            _2410 <= _1370;
        else
            _2410 <= _37;
    end
    assign _2455 = _2449 + _2415;
    assign _2451 = _2449 == _1368;
    assign _2452 = ~ _2451;
    assign _2443 = ~ _1655;
    assign _2440 = _1690 == _1221;
    assign _2441 = ~ _2440;
    assign _2437 = _1434 | _770;
    assign _2434 = ~ _1657;
    assign _2435 = _2344 & _2434;
    assign _2436 = _2435 & _314;
    assign _2438 = _2436 & _2437;
    assign _2442 = _2438 & _2441;
    assign _2444 = _2442 & _2443;
    assign _2393 = _372 ? _2392 : _733;
    assign _2432 = _2429 & _2393;
    assign _2433 = _2431 | _2432;
    assign _2445 = _2433 | _2444;
    assign _2446 = _2445 | _71;
    assign _2453 = _2446 & _2452;
    assign _2456 = _2453 ? _2455 : _2449;
    assign _2458 = _42 ? _1370 : _2456;
    assign _38 = _2458;
    always @(posedge _397) begin
        if (_395)
            _2449 <= _1370;
        else
            _2449 <= _38;
    end
    assign _2498 = _2492 + _2415;
    assign _2494 = _2492 == _1368;
    assign _2495 = ~ _2494;
    assign _2488 = _2485 & _733;
    assign _2489 = _2487 | _2488;
    assign _2496 = _2489 & _2495;
    assign _2499 = _2496 ? _2498 : _2492;
    assign _2501 = _42 ? _1370 : _2499;
    assign _39 = _2501;
    always @(posedge _397) begin
        if (_395)
            _2492 <= _1370;
        else
            _2492 <= _39;
    end
    assign _2513 = _2507 + _2415;
    assign _2509 = _2507 == _1368;
    assign _2510 = ~ _2509;
    assign _2511 = _2504 & _2510;
    assign _2514 = _2511 ? _2513 : _2507;
    assign _2516 = _42 ? _1370 : _2514;
    assign _40 = _2516;
    always @(posedge _397) begin
        if (_395)
            _2507 <= _1370;
        else
            _2507 <= _40;
    end
    assign _2529 = _2523 + _2415;
    assign _2525 = _2523 == _1368;
    assign _2526 = ~ _2525;
    assign _2527 = _2520 & _2526;
    assign _2530 = _2527 ? _2529 : _2523;
    assign _42 = host_drop_clear;
    assign _2532 = _42 ? _1370 : _2530;
    assign _43 = _2532;
    always @(posedge _397) begin
        if (_395)
            _2523 <= _1370;
        else
            _2523 <= _43;
    end
    assign _2533 = { _2523,
                     _2507,
                     _2492,
                     _2449,
                     _2410 };
    assign _2584 = 1'b1;
    assign _2546 = _2465 & _2545;
    assign _2580 = _2546 & _2579;
    assign _2585 = _2580 ? _2584 : _2583;
    assign _2587 = _60 ? _1213 : _2585;
    assign _45 = _2587;
    always @(posedge _397) begin
        if (_395)
            _2583 <= _1213;
        else
            _2583 <= _45;
    end
    assign _2591 = { _2224,
                     _2198 };
    assign _2652 = _2648 ? _2640 : _2651;
    assign _2654 = _60 ? _1221 : _2652;
    assign _50 = _2654;
    always @(posedge _397) begin
        if (_395)
            _2651 <= _1221;
        else
            _2651 <= _50;
    end
    assign _2647 = ~ _2646;
    assign _2637 = _2594 ? _2335 : _2322;
    assign _2633 = 3'b011;
    assign _2634 = _2607 ? _2633 : _2323;
    assign _2638 = _2602 ? _2637 : _2634;
    assign _2629 = 3'b101;
    assign _2628 = 3'b110;
    assign _2630 = _2621 ? _2629 : _2628;
    assign _2627 = 3'b111;
    assign _2631 = _2623 ? _2630 : _2627;
    assign _2639 = _2617 ? _2638 : _2631;
    assign _2622 = _172 & _372;
    assign _2618 = _297 | _58;
    assign _2619 = _2618 | _56;
    assign _2620 = _2619 | _248;
    assign _2621 = f_sweeping & _2620;
    assign _2623 = _2621 | _2622;
    assign _2624 = _2623 | _1424;
    assign _2613 = f_image_valid & _2612;
    assign _2614 = ~ _2613;
    assign _2615 = _411 & _2614;
    assign _2605 = _53[1:1];
    assign _2606 = _2605 & _2224;
    assign _53 = host_lane_we;
    assign _2603 = _53[0:0];
    assign _2604 = _2603 & _2198;
    assign _2607 = _2604 | _2606;
    assign _2616 = _2607 | _2615;
    assign _54 = _1341;
    always @(posedge _397) begin
        if (_395)
            _1354 <= _1213;
        else
            _1354 <= _54;
    end
    assign _2599 = _1341 | _1354;
    assign _2598 = _58 & _1395;
    assign _2600 = _2598 & _2599;
    assign _2596 = ~ _1395;
    assign _56 = host_cov_re;
    assign _58 = host_cov_we;
    assign _2595 = _58 | _56;
    assign _2597 = _2595 & _2596;
    assign _2601 = _2597 | _2600;
    assign _2593 = ~ _1395;
    assign _2592 = _297 | _294;
    assign _2594 = _2592 & _2593;
    assign _2602 = _2594 | _2601;
    assign _2617 = _2602 | _2616;
    assign _2625 = _2617 | _2624;
    assign _2640 = _2625 ? _2639 : _1221;
    assign _2642 = _2640 == _1221;
    assign _2643 = ~ _2642;
    assign _2648 = _2643 & _2647;
    assign _2656 = _2648 ? _2584 : _2646;
    assign _60 = host_err_clear;
    assign _2658 = _60 ? _1213 : _2656;
    assign _61 = _2658;
    always @(posedge _397) begin
        if (_395)
            _2646 <= _1213;
        else
            _2646 <= _61;
    end
    assign _63 = _1346;
    always @(posedge _397) begin
        if (_395)
            _1349 <= _1370;
        else
            _1349 <= _63;
    end
    assign _1346 = { _1345,
                     f_winner };
    assign _2518 = _1346 == _1349;
    assign _2519 = ~ _2518;
    assign _2659 = ~ _1341;
    assign _2660 = _1338 & _2659;
    assign _64 = _2660;
    always @(posedge _397) begin
        if (_395)
            _1341 <= _1213;
        else
            _1341 <= _64;
    end
    assign _66 = host_cover_en;
    assign _1338 = _1337 & _66;
    assign _2517 = _1338 & _1341;
    assign _2520 = _2517 & _2519;
    assign _2667 = _2520 ? _2584 : _2665;
    assign _2669 = _2662 ? _1213 : _2667;
    assign _67 = _2669;
    always @(posedge _397) begin
        if (_395)
            _2665 <= _1213;
        else
            _2665 <= _67;
    end
    assign _2504 = _103 & _2503;
    assign _2674 = _2504 ? _2584 : _2672;
    assign _2676 = _2662 ? _1213 : _2674;
    assign _69 = _2676;
    always @(posedge _397) begin
        if (_395)
            _2672 <= _1213;
        else
            _2672 <= _69;
    end
    assign _2677 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2677;
    assign _71 = f_pkt_drop1;
    assign _2679 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2679;
    assign _72 = f_pkt_drop0;
    assign _2686 = _72 | _71;
    assign _2684 = _373 & _2392;
    assign _2486 = ~ _2485;
    assign _2479 = _2461 & f_eng_push;
    assign _2487 = _2479 & _2486;
    assign _2430 = ~ _2429;
    assign _2426 = _2422 & _2425;
    assign _2431 = _2426 & _2430;
    assign _2681 = _2431 | _2487;
    assign _73 = _2681;
    assign _2682 = f_rx_push & _733;
    assign _2683 = _2682 | _73;
    assign _2685 = _2683 | _2684;
    assign _2687 = _2685 | _2686;
    assign _2692 = _2687 ? _2584 : _2690;
    assign _2694 = _2662 ? _1213 : _2692;
    assign _74 = _2694;
    always @(posedge _397) begin
        if (_395)
            _2690 <= _1213;
        else
            _2690 <= _74;
    end
    assign _2698 = _841[61:61];
    assign _2699 = _2464 & _2698;
    assign _2704 = _2699 ? _2584 : _2702;
    assign _78 = host_irq_ack;
    assign _2706 = _78 ? _1213 : _2704;
    assign _2708 = _2662 ? _1213 : _2706;
    assign _79 = _2708;
    always @(posedge _397) begin
        if (_395)
            _2702 <= _1213;
        else
            _2702 <= _79;
    end
    assign _2737 = f_policy == _2736;
    assign _2739 = _2737 ? _2584 : _2697;
    assign _2735 = f_policy == _3360;
    assign _2741 = _2735 ? _2584 : _2739;
    assign _2742 = f_viol_now ? _2741 : _2697;
    assign _2743 = _1337 ? _2697 : _2742;
    assign _2710 = _419 == _1362;
    assign _2744 = _2710 ? _2743 : _2697;
    assign _2746 = _2662 ? _1213 : _2744;
    assign _80 = _2746;
    always @(posedge _397) begin
        if (_395)
            _2697 <= _1213;
        else
            _2697 <= _80;
    end
    assign _2761 = ~ _2760;
    assign _82 = host_tx_wm;
    assign _2754 = { gnd,
                     _82 };
    assign _2755 = _2754 < _374;
    assign _2756 = ~ _2755;
    assign _84 = host_tx_wm_en;
    assign _2757 = _84 & _2756;
    assign _2749 = 5'b00001;
    assign _2747 = 5'b00000;
    assign _86 = host_rx_wm;
    assign _2748 = _86 == _2747;
    assign _2750 = _2748 ? _2749 : _86;
    assign _2751 = { gnd,
                     _2750 };
    assign _2752 = _170 < _2751;
    assign _2753 = ~ _2752;
    assign _2758 = _2753 | _2757;
    assign _2762 = _2758 | _2761;
    assign _2763 = _2762 | _2697;
    assign _2764 = _2763 | _2702;
    assign _89 = ram_cov_rdata;
    assign _2767 = 32'b00000000000000000000000000000000;
    assign _2765 = ~ f_sweeping;
    assign _2766 = _1395 & _2765;
    assign _2768 = _2766 ? _89 : _2767;
    assign _3142 = _2773 == _2627;
    assign _3143 = _2770 & _3142;
    assign _3140 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _397) begin
        if (_395)
            _3144 <= _3140;
        else
            if (_3143)
                _3144 <= _102;
    end
    assign _3136 = _2773 == _2628;
    assign _3137 = _2770 & _3136;
    always @(posedge _397) begin
        if (_395)
            _3138 <= _3140;
        else
            if (_3137)
                _3138 <= _102;
    end
    assign _3130 = _2773 == _2629;
    assign _3131 = _2770 & _3130;
    always @(posedge _397) begin
        if (_395)
            _3132 <= _3140;
        else
            if (_3131)
                _3132 <= _102;
    end
    assign _3124 = _2773 == _2323;
    assign _3125 = _2770 & _3124;
    always @(posedge _397) begin
        if (_395)
            _3126 <= _3140;
        else
            if (_3125)
                _3126 <= _102;
    end
    assign _3118 = _2773 == _2633;
    assign _3119 = _2770 & _3118;
    always @(posedge _397) begin
        if (_395)
            _3120 <= _3140;
        else
            if (_3119)
                _3120 <= _102;
    end
    assign _3112 = _2773 == _2322;
    assign _3113 = _2770 & _3112;
    always @(posedge _397) begin
        if (_395)
            _3114 <= _3140;
        else
            if (_3113)
                _3114 <= _102;
    end
    assign _3106 = _2773 == _2335;
    assign _3107 = _2770 & _3106;
    always @(posedge _397) begin
        if (_395)
            _3108 <= _3140;
        else
            if (_3107)
                _3108 <= _102;
    end
    assign _2775 = _2773 + _2335;
    assign _2776 = _2770 ? _2775 : _2773;
    assign _92 = _2776;
    always @(posedge _397) begin
        if (_395)
            _2773 <= _1221;
        else
            _2773 <= _92;
    end
    assign _3100 = _2773 == _1221;
    assign _3101 = _2770 & _3100;
    assign _3067 = _2958 - _3063;
    assign _2784 = 29'b11111111111111111111111111111;
    assign _2783 = 29'b00000000000000000000000000000;
    assign _2786 = 29'b00000000000000000000000000001;
    assign _2787 = ts_hi_m1 + _2786;
    assign _2780 = ts_reg[2:0];
    assign _2782 = _2780 == _2627;
    assign _2788 = _2782 ? _2787 : ts_hi_m1;
    assign _93 = _2788;
    always @(posedge _397) begin
        if (_395)
            ts_hi_m1 <= _2784;
        else
            ts_hi_m1 <= _93;
    end
    assign _3065 = ts_reg[31:3];
    assign _2806 = _2793 + _2335;
    assign _2802 = _2793 == _2627;
    assign _2803 = ~ _2802;
    assign _2800 = _834[0:0];
    assign _2804 = _2800 & _2803;
    assign _2807 = _2804 ? _2806 : _2793;
    assign _2797 = _834[0:0];
    assign _2798 = ~ _2797;
    assign _2795 = _455[0:0];
    assign _2794 = f_chg_now[0:0];
    assign _2796 = _2794 & _2795;
    assign _2799 = _2796 & _2798;
    assign _2809 = _2799 ? _2335 : _2807;
    assign _2790 = _419 == _1361;
    assign _2810 = _2790 ? _2809 : _2793;
    assign _94 = _2810;
    always @(posedge _397) begin
        if (_395)
            _2793 <= _1221;
        else
            _2793 <= _94;
    end
    assign _3056 = _834[0:0];
    assign _3058 = _3056 ? _2793 : _1221;
    assign _2827 = _2814 + _2335;
    assign _2823 = _2814 == _2627;
    assign _2824 = ~ _2823;
    assign _2821 = _834[1:1];
    assign _2825 = _2821 & _2824;
    assign _2828 = _2825 ? _2827 : _2814;
    assign _2818 = _834[1:1];
    assign _2819 = ~ _2818;
    assign _2816 = _455[1:1];
    assign _2815 = f_chg_now[1:1];
    assign _2817 = _2815 & _2816;
    assign _2820 = _2817 & _2819;
    assign _2830 = _2820 ? _2335 : _2828;
    assign _2811 = _419 == _1361;
    assign _2831 = _2811 ? _2830 : _2814;
    assign _95 = _2831;
    always @(posedge _397) begin
        if (_395)
            _2814 <= _1221;
        else
            _2814 <= _95;
    end
    assign _3053 = _834[1:1];
    assign _3055 = _3053 ? _2814 : _1221;
    assign _3059 = _3015 ? _3058 : _3055;
    assign _2848 = _2835 + _2335;
    assign _2844 = _2835 == _2627;
    assign _2845 = ~ _2844;
    assign _2842 = _834[2:2];
    assign _2846 = _2842 & _2845;
    assign _2849 = _2846 ? _2848 : _2835;
    assign _2839 = _834[2:2];
    assign _2840 = ~ _2839;
    assign _2837 = _455[2:2];
    assign _2836 = f_chg_now[2:2];
    assign _2838 = _2836 & _2837;
    assign _2841 = _2838 & _2840;
    assign _2851 = _2841 ? _2335 : _2849;
    assign _2832 = _419 == _1361;
    assign _2852 = _2832 ? _2851 : _2835;
    assign _96 = _2852;
    always @(posedge _397) begin
        if (_395)
            _2835 <= _1221;
        else
            _2835 <= _96;
    end
    assign _3049 = _834[2:2];
    assign _3051 = _3049 ? _2835 : _1221;
    assign _2869 = _2856 + _2335;
    assign _2865 = _2856 == _2627;
    assign _2866 = ~ _2865;
    assign _2863 = _834[3:3];
    assign _2867 = _2863 & _2866;
    assign _2870 = _2867 ? _2869 : _2856;
    assign _2860 = _834[3:3];
    assign _2861 = ~ _2860;
    assign _2858 = _455[3:3];
    assign _2857 = f_chg_now[3:3];
    assign _2859 = _2857 & _2858;
    assign _2862 = _2859 & _2861;
    assign _2872 = _2862 ? _2335 : _2870;
    assign _2853 = _419 == _1361;
    assign _2873 = _2853 ? _2872 : _2856;
    assign _97 = _2873;
    always @(posedge _397) begin
        if (_395)
            _2856 <= _1221;
        else
            _2856 <= _97;
    end
    assign _3046 = _834[3:3];
    assign _3048 = _3046 ? _2856 : _1221;
    assign _3052 = _3018 ? _3051 : _3048;
    assign _3060 = _3017 ? _3059 : _3052;
    assign _2890 = _2877 + _2335;
    assign _2886 = _2877 == _2627;
    assign _2887 = ~ _2886;
    assign _2884 = _834[4:4];
    assign _2888 = _2884 & _2887;
    assign _2891 = _2888 ? _2890 : _2877;
    assign _2881 = _834[4:4];
    assign _2882 = ~ _2881;
    assign _2879 = _455[4:4];
    assign _2878 = f_chg_now[4:4];
    assign _2880 = _2878 & _2879;
    assign _2883 = _2880 & _2882;
    assign _2893 = _2883 ? _2335 : _2891;
    assign _2874 = _419 == _1361;
    assign _2894 = _2874 ? _2893 : _2877;
    assign _98 = _2894;
    always @(posedge _397) begin
        if (_395)
            _2877 <= _1221;
        else
            _2877 <= _98;
    end
    assign _3041 = _834[4:4];
    assign _3043 = _3041 ? _2877 : _1221;
    assign _2911 = _2898 + _2335;
    assign _2907 = _2898 == _2627;
    assign _2908 = ~ _2907;
    assign _2905 = _834[5:5];
    assign _2909 = _2905 & _2908;
    assign _2912 = _2909 ? _2911 : _2898;
    assign _2902 = _834[5:5];
    assign _2903 = ~ _2902;
    assign _2900 = _455[5:5];
    assign _2899 = f_chg_now[5:5];
    assign _2901 = _2899 & _2900;
    assign _2904 = _2901 & _2903;
    assign _2914 = _2904 ? _2335 : _2912;
    assign _2895 = _419 == _1361;
    assign _2915 = _2895 ? _2914 : _2898;
    assign _99 = _2915;
    always @(posedge _397) begin
        if (_395)
            _2898 <= _1221;
        else
            _2898 <= _99;
    end
    assign _3038 = _834[5:5];
    assign _3040 = _3038 ? _2898 : _1221;
    assign _3044 = _3022 ? _3043 : _3040;
    assign _2932 = _2919 + _2335;
    assign _2928 = _2919 == _2627;
    assign _2929 = ~ _2928;
    assign _2926 = _834[6:6];
    assign _2930 = _2926 & _2929;
    assign _2933 = _2930 ? _2932 : _2919;
    assign _2923 = _834[6:6];
    assign _2924 = ~ _2923;
    assign _2921 = _455[6:6];
    assign _2920 = f_chg_now[6:6];
    assign _2922 = _2920 & _2921;
    assign _2925 = _2922 & _2924;
    assign _2935 = _2925 ? _2335 : _2933;
    assign _2916 = _419 == _1361;
    assign _2936 = _2916 ? _2935 : _2919;
    assign _100 = _2936;
    always @(posedge _397) begin
        if (_395)
            _2919 <= _1221;
        else
            _2919 <= _100;
    end
    assign _3034 = _834[6:6];
    assign _3036 = _3034 ? _2919 : _1221;
    assign _2953 = _2940 + _2335;
    assign _2949 = _2940 == _2627;
    assign _2950 = ~ _2949;
    assign _2947 = _834[7:7];
    assign _2951 = _2947 & _2950;
    assign _2954 = _2951 ? _2953 : _2940;
    assign _2944 = _834[7:7];
    assign _2945 = ~ _2944;
    assign _2942 = _455[7:7];
    assign _2941 = f_chg_now[7:7];
    assign _2943 = _2941 & _2942;
    assign _2946 = _2943 & _2945;
    assign _2956 = _2946 ? _2335 : _2954;
    assign _2937 = _419 == _1361;
    assign _2957 = _2937 ? _2956 : _2940;
    assign _101 = _2957;
    always @(posedge _397) begin
        if (_395)
            _2940 <= _1221;
        else
            _2940 <= _101;
    end
    assign _3031 = _834[7:7];
    assign _3033 = _3031 ? _2940 : _1221;
    assign _3037 = _3025 ? _3036 : _3033;
    assign _3045 = _3024 ? _3044 : _3037;
    assign _3061 = _3021 ? _3060 : _3045;
    assign _3026 = _864[7:7];
    assign _3025 = _864[6:6];
    assign _3027 = _3025 | _3026;
    assign _3023 = _864[5:5];
    assign _3022 = _864[4:4];
    assign _3024 = _3022 | _3023;
    assign _3028 = _3024 | _3027;
    assign _3019 = _864[3:3];
    assign _3018 = _864[2:2];
    assign _3020 = _3018 | _3019;
    assign _3016 = _864[1:1];
    assign _3015 = _864[0:0];
    assign _3017 = _3015 | _3016;
    assign _3021 = _3017 | _3020;
    assign _3029 = _3021 | _3028;
    assign _3062 = _3029 ? _3061 : _1221;
    assign _3004 = f_watch[0:0];
    assign _3003 = _455[0:0];
    assign _3005 = _3003 & _3004;
    assign _3007 = _3005 ? _675 : _1221;
    assign _2999 = f_watch[1:1];
    assign _2998 = _455[1:1];
    assign _3000 = _2998 & _2999;
    assign _3002 = _3000 ? _654 : _1221;
    assign _3008 = _3002 < _3007;
    assign _3009 = _3008 ? _3007 : _3002;
    assign _2992 = f_watch[2:2];
    assign _2991 = _455[2:2];
    assign _2993 = _2991 & _2992;
    assign _2995 = _2993 ? _631 : _1221;
    assign _2987 = f_watch[3:3];
    assign _2986 = _455[3:3];
    assign _2988 = _2986 & _2987;
    assign _2990 = _2988 ? _610 : _1221;
    assign _2996 = _2990 < _2995;
    assign _2997 = _2996 ? _2995 : _2990;
    assign _3010 = _2997 < _3009;
    assign _3011 = _3010 ? _3009 : _2997;
    assign _2978 = f_watch[4:4];
    assign _2977 = _455[4:4];
    assign _2979 = _2977 & _2978;
    assign _2981 = _2979 ? _585 : _1221;
    assign _2973 = f_watch[5:5];
    assign _2972 = _455[5:5];
    assign _2974 = _2972 & _2973;
    assign _2976 = _2974 ? _564 : _1221;
    assign _2982 = _2976 < _2981;
    assign _2983 = _2982 ? _2981 : _2976;
    assign _2966 = f_watch[6:6];
    assign _2965 = _455[6:6];
    assign _2967 = _2965 & _2966;
    assign _2969 = _2967 ? _541 : _1221;
    assign _2961 = f_watch[7:7];
    assign _2960 = _455[7:7];
    assign _2962 = _2960 & _2961;
    assign _2964 = _2962 ? _520 : _1221;
    assign _2970 = _2964 < _2969;
    assign _2971 = _2970 ? _2969 : _2964;
    assign _2984 = _2971 < _2983;
    assign _2985 = _2984 ? _2983 : _2971;
    assign _3012 = _2985 < _3011;
    assign _3013 = _3012 ? _3011 : _2985;
    assign _3014 = f_unexp_now ? _3013 : _1221;
    assign _3063 = f_amb_now ? _3062 : _3014;
    assign _2958 = ts_reg[2:0];
    assign _3064 = _2958 < _3063;
    assign _3066 = _3064 ? ts_hi_m1 : _3065;
    assign _3068 = { _3066,
                     _3067 };
    assign _3072 = { _3068,
                     _1345,
                     _3071,
                     _442 };
    always @(posedge _397) begin
        if (_395)
            _3075 <= _3140;
        else
            _3075 <= _3072;
    end
    assign _102 = _3075;
    always @(posedge _397) begin
        if (_395)
            _3102 <= _3140;
        else
            if (_3101)
                _3102 <= _102;
    end
    assign _3095 = _3093 + _2335;
    assign _3085 = _104 + _2176;
    assign _3083 = _104 - _2176;
    assign _3086 = _2770 ? _3085 : _3083;
    assign _2503 = _104 == _2141;
    assign _2769 = ~ _2503;
    always @(posedge _397) begin
        if (_395)
            _3078 <= _1213;
        else
            _3078 <= f_viol_now;
    end
    assign _103 = _3078;
    assign _2770 = _103 & _2769;
    assign _3081 = _2770 ^ _3080;
    assign _3087 = _3081 ? _3086 : _104;
    always @(posedge _397) begin
        if (_395)
            _3090 <= _2181;
        else
            _3090 <= _3087;
    end
    assign _104 = _3090;
    assign _2760 = _104 == _2181;
    assign _3079 = ~ _2760;
    assign _106 = host_vlog_pop;
    assign _3080 = _106 & _3079;
    assign _3096 = _3080 ? _3095 : _3093;
    assign _107 = _3096;
    always @(posedge _397) begin
        if (_395)
            _3093 <= _1221;
        else
            _3093 <= _107;
    end
    always @* begin
        case (_3093)
        0:
            _3145 <= _3102;
        1:
            _3145 <= _3108;
        2:
            _3145 <= _3114;
        3:
            _3145 <= _3120;
        4:
            _3145 <= _3126;
        5:
            _3145 <= _3132;
        6:
            _3145 <= _3138;
        default:
            _3145 <= _3144;
        endcase
    end
    assign _3352 = 5'b11111;
    assign _3353 = _3152 == _3352;
    assign _3354 = _3149 & _3353;
    always @(posedge _397) begin
        if (_395)
            _3355 <= _1370;
        else
            if (_3354)
                _3355 <= _201;
    end
    assign _3346 = 5'b11110;
    assign _3347 = _3152 == _3346;
    assign _3348 = _3149 & _3347;
    always @(posedge _397) begin
        if (_395)
            _3349 <= _1370;
        else
            if (_3348)
                _3349 <= _201;
    end
    assign _3340 = 5'b11101;
    assign _3341 = _3152 == _3340;
    assign _3342 = _3149 & _3341;
    always @(posedge _397) begin
        if (_395)
            _3343 <= _1370;
        else
            if (_3342)
                _3343 <= _201;
    end
    assign _3334 = 5'b11100;
    assign _3335 = _3152 == _3334;
    assign _3336 = _3149 & _3335;
    always @(posedge _397) begin
        if (_395)
            _3337 <= _1370;
        else
            if (_3336)
                _3337 <= _201;
    end
    assign _3328 = 5'b11011;
    assign _3329 = _3152 == _3328;
    assign _3330 = _3149 & _3329;
    always @(posedge _397) begin
        if (_395)
            _3331 <= _1370;
        else
            if (_3330)
                _3331 <= _201;
    end
    assign _3322 = 5'b11010;
    assign _3323 = _3152 == _3322;
    assign _3324 = _3149 & _3323;
    always @(posedge _397) begin
        if (_395)
            _3325 <= _1370;
        else
            if (_3324)
                _3325 <= _201;
    end
    assign _3316 = 5'b11001;
    assign _3317 = _3152 == _3316;
    assign _3318 = _3149 & _3317;
    always @(posedge _397) begin
        if (_395)
            _3319 <= _1370;
        else
            if (_3318)
                _3319 <= _201;
    end
    assign _3310 = 5'b11000;
    assign _3311 = _3152 == _3310;
    assign _3312 = _3149 & _3311;
    always @(posedge _397) begin
        if (_395)
            _3313 <= _1370;
        else
            if (_3312)
                _3313 <= _201;
    end
    assign _3304 = 5'b10111;
    assign _3305 = _3152 == _3304;
    assign _3306 = _3149 & _3305;
    always @(posedge _397) begin
        if (_395)
            _3307 <= _1370;
        else
            if (_3306)
                _3307 <= _201;
    end
    assign _3298 = 5'b10110;
    assign _3299 = _3152 == _3298;
    assign _3300 = _3149 & _3299;
    always @(posedge _397) begin
        if (_395)
            _3301 <= _1370;
        else
            if (_3300)
                _3301 <= _201;
    end
    assign _3292 = 5'b10101;
    assign _3293 = _3152 == _3292;
    assign _3294 = _3149 & _3293;
    always @(posedge _397) begin
        if (_395)
            _3295 <= _1370;
        else
            if (_3294)
                _3295 <= _201;
    end
    assign _3286 = 5'b10100;
    assign _3287 = _3152 == _3286;
    assign _3288 = _3149 & _3287;
    always @(posedge _397) begin
        if (_395)
            _3289 <= _1370;
        else
            if (_3288)
                _3289 <= _201;
    end
    assign _3280 = 5'b10011;
    assign _3281 = _3152 == _3280;
    assign _3282 = _3149 & _3281;
    always @(posedge _397) begin
        if (_395)
            _3283 <= _1370;
        else
            if (_3282)
                _3283 <= _201;
    end
    assign _3274 = 5'b10010;
    assign _3275 = _3152 == _3274;
    assign _3276 = _3149 & _3275;
    always @(posedge _397) begin
        if (_395)
            _3277 <= _1370;
        else
            if (_3276)
                _3277 <= _201;
    end
    assign _3268 = 5'b10001;
    assign _3269 = _3152 == _3268;
    assign _3270 = _3149 & _3269;
    always @(posedge _397) begin
        if (_395)
            _3271 <= _1370;
        else
            if (_3270)
                _3271 <= _201;
    end
    assign _3262 = 5'b10000;
    assign _3263 = _3152 == _3262;
    assign _3264 = _3149 & _3263;
    always @(posedge _397) begin
        if (_395)
            _3265 <= _1370;
        else
            if (_3264)
                _3265 <= _201;
    end
    assign _3256 = 5'b01111;
    assign _3257 = _3152 == _3256;
    assign _3258 = _3149 & _3257;
    always @(posedge _397) begin
        if (_395)
            _3259 <= _1370;
        else
            if (_3258)
                _3259 <= _201;
    end
    assign _3250 = 5'b01110;
    assign _3251 = _3152 == _3250;
    assign _3252 = _3149 & _3251;
    always @(posedge _397) begin
        if (_395)
            _3253 <= _1370;
        else
            if (_3252)
                _3253 <= _201;
    end
    assign _3244 = 5'b01101;
    assign _3245 = _3152 == _3244;
    assign _3246 = _3149 & _3245;
    always @(posedge _397) begin
        if (_395)
            _3247 <= _1370;
        else
            if (_3246)
                _3247 <= _201;
    end
    assign _3238 = 5'b01100;
    assign _3239 = _3152 == _3238;
    assign _3240 = _3149 & _3239;
    always @(posedge _397) begin
        if (_395)
            _3241 <= _1370;
        else
            if (_3240)
                _3241 <= _201;
    end
    assign _3232 = 5'b01011;
    assign _3233 = _3152 == _3232;
    assign _3234 = _3149 & _3233;
    always @(posedge _397) begin
        if (_395)
            _3235 <= _1370;
        else
            if (_3234)
                _3235 <= _201;
    end
    assign _3226 = 5'b01010;
    assign _3227 = _3152 == _3226;
    assign _3228 = _3149 & _3227;
    always @(posedge _397) begin
        if (_395)
            _3229 <= _1370;
        else
            if (_3228)
                _3229 <= _201;
    end
    assign _3220 = 5'b01001;
    assign _3221 = _3152 == _3220;
    assign _3222 = _3149 & _3221;
    always @(posedge _397) begin
        if (_395)
            _3223 <= _1370;
        else
            if (_3222)
                _3223 <= _201;
    end
    assign _3214 = 5'b01000;
    assign _3215 = _3152 == _3214;
    assign _3216 = _3149 & _3215;
    always @(posedge _397) begin
        if (_395)
            _3217 <= _1370;
        else
            if (_3216)
                _3217 <= _201;
    end
    assign _3208 = 5'b00111;
    assign _3209 = _3152 == _3208;
    assign _3210 = _3149 & _3209;
    always @(posedge _397) begin
        if (_395)
            _3211 <= _1370;
        else
            if (_3210)
                _3211 <= _201;
    end
    assign _3202 = 5'b00110;
    assign _3203 = _3152 == _3202;
    assign _3204 = _3149 & _3203;
    always @(posedge _397) begin
        if (_395)
            _3205 <= _1370;
        else
            if (_3204)
                _3205 <= _201;
    end
    assign _3196 = 5'b00101;
    assign _3197 = _3152 == _3196;
    assign _3198 = _3149 & _3197;
    always @(posedge _397) begin
        if (_395)
            _3199 <= _1370;
        else
            if (_3198)
                _3199 <= _201;
    end
    assign _3190 = 5'b00100;
    assign _3191 = _3152 == _3190;
    assign _3192 = _3149 & _3191;
    always @(posedge _397) begin
        if (_395)
            _3193 <= _1370;
        else
            if (_3192)
                _3193 <= _201;
    end
    assign _3184 = 5'b00011;
    assign _3185 = _3152 == _3184;
    assign _3186 = _3149 & _3185;
    always @(posedge _397) begin
        if (_395)
            _3187 <= _1370;
        else
            if (_3186)
                _3187 <= _201;
    end
    assign _3178 = 5'b00010;
    assign _3179 = _3152 == _3178;
    assign _3180 = _3149 & _3179;
    always @(posedge _397) begin
        if (_395)
            _3181 <= _1370;
        else
            if (_3180)
                _3181 <= _201;
    end
    assign _3173 = _3152 == _2749;
    assign _3174 = _3149 & _3173;
    always @(posedge _397) begin
        if (_395)
            _3175 <= _1370;
        else
            if (_3174)
                _3175 <= _201;
    end
    assign _3154 = _3152 + _2749;
    assign _3155 = _3149 ? _3154 : _3152;
    assign _110 = _3155;
    always @(posedge _397) begin
        if (_395)
            _3152 <= _2747;
        else
            _3152 <= _110;
    end
    assign _3167 = _3152 == _2747;
    assign _3168 = _3149 & _3167;
    always @(posedge _397) begin
        if (_395)
            _3169 <= _1370;
        else
            if (_3168)
                _3169 <= _201;
    end
    assign _3162 = _3160 + _2749;
    assign _3163 = _3157 ? _3162 : _3160;
    assign _111 = _3163;
    always @(posedge _397) begin
        if (_395)
            _3160 <= _2747;
        else
            _3160 <= _111;
    end
    always @* begin
        case (_3160)
        0:
            _3356 <= _3169;
        1:
            _3356 <= _3175;
        2:
            _3356 <= _3181;
        3:
            _3356 <= _3187;
        4:
            _3356 <= _3193;
        5:
            _3356 <= _3199;
        6:
            _3356 <= _3205;
        7:
            _3356 <= _3211;
        8:
            _3356 <= _3217;
        9:
            _3356 <= _3223;
        10:
            _3356 <= _3229;
        11:
            _3356 <= _3235;
        12:
            _3356 <= _3241;
        13:
            _3356 <= _3247;
        14:
            _3356 <= _3253;
        15:
            _3356 <= _3259;
        16:
            _3356 <= _3265;
        17:
            _3356 <= _3271;
        18:
            _3356 <= _3277;
        19:
            _3356 <= _3283;
        20:
            _3356 <= _3289;
        21:
            _3356 <= _3295;
        22:
            _3356 <= _3301;
        23:
            _3356 <= _3307;
        24:
            _3356 <= _3313;
        25:
            _3356 <= _3319;
        26:
            _3356 <= _3325;
        27:
            _3356 <= _3331;
        28:
            _3356 <= _3337;
        29:
            _3356 <= _3343;
        30:
            _3356 <= _3349;
        default:
            _3356 <= _3355;
        endcase
    end
    assign _3357 = 32'b00000000000000000000000000000001;
    assign _3358 = ts_reg + _3357;
    assign _115 = _3358;
    always @(posedge _397) begin
        if (_395)
            ts_reg <= _2767;
        else
            ts_reg <= _115;
    end
    assign _3360 = 2'b00;
    assign _3069 = { _2724,
                     f_unexp_now };
    assign _3071 = f_amb_now ? _3360 : _3069;
    always @(posedge _397) begin
        if (_395)
            _3361 <= _3360;
        else
            _3361 <= _3071;
    end
    always @(posedge _397) begin
        if (_395)
            _3364 <= _1213;
        else
            _3364 <= f_viol_now;
    end
    always @(posedge _397) begin
        if (_395)
            _3367 <= _3360;
        else
            _3367 <= f_winner;
    end
    always @(posedge _397) begin
        if (_395)
            _3370 <= _1213;
        else
            _3370 <= _1337;
    end
    assign _3371 = _841[60:60];
    assign _3372 = f_in_eval & _3371;
    assign _3373 = ~ _1395;
    assign _3514 = _128 & _3513;
    assign _3515 = ~ _3514;
    assign _3395 = _841[23:16];
    assign _3393 = _858[86:79];
    assign _3392 = _852[86:79];
    assign _3391 = _846[86:79];
    assign _3390 = _435[86:79];
    always @* begin
        case (f_winner)
        0:
            _3394 <= _3390;
        1:
            _3394 <= _3391;
        2:
            _3394 <= _3392;
        default:
            _3394 <= _3393;
        endcase
    end
    assign _3396 = _2464 ? _3395 : _3394;
    assign _3397 = _3396 & _3387;
    assign _3388 = ~ _3387;
    assign _3389 = f_poe & _3388;
    assign _3398 = _3389 | _3397;
    assign _3432 = _3398 | _3431;
    assign _3433 = _3377 ? _3432 : f_poe;
    assign _3435 = _404 ? _1370 : _3433;
    assign _3437 = _2662 ? _1370 : _3435;
    assign _125 = _3437;
    always @(posedge _397) begin
        if (_395)
            f_poe <= _1370;
        else
            f_poe <= _125;
    end
    assign _3516 = f_poe & _3515;
    assign _128 = host_open_drain;
    assign _5460 = ~ _128;
    assign _3511 = f_lane1_out & _3505;
    assign _3510 = ~ f_lane1_out;
    assign _3508 = ~ f_lane0_out;
    assign _3509 = _3508 & _3505;
    assign _3507 = f_lane0_out & _3505;
    assign _3506 = ~ f_lane0_out;
    assign _3505 = f_pout[0:0];
    assign _3504 = _414[2:0];
    always @* begin
        case (_3504)
        0:
            _3512 <= _3505;
        1:
            _3512 <= f_lane0_out;
        2:
            _3512 <= _3506;
        3:
            _3512 <= _3507;
        4:
            _3512 <= _3509;
        5:
            _3512 <= f_lane1_out;
        6:
            _3512 <= _3510;
        default:
            _3512 <= _3511;
        endcase
    end
    assign _3502 = f_lane1_out & _3496;
    assign _3501 = ~ f_lane1_out;
    assign _3499 = ~ f_lane0_out;
    assign _3500 = _3499 & _3496;
    assign _3498 = f_lane0_out & _3496;
    assign _3497 = ~ f_lane0_out;
    assign _3496 = f_pout[1:1];
    assign _3495 = _414[5:3];
    always @* begin
        case (_3495)
        0:
            _3503 <= _3496;
        1:
            _3503 <= f_lane0_out;
        2:
            _3503 <= _3497;
        3:
            _3503 <= _3498;
        4:
            _3503 <= _3500;
        5:
            _3503 <= f_lane1_out;
        6:
            _3503 <= _3501;
        default:
            _3503 <= _3502;
        endcase
    end
    assign _3493 = f_lane1_out & _3487;
    assign _3492 = ~ f_lane1_out;
    assign _3490 = ~ f_lane0_out;
    assign _3491 = _3490 & _3487;
    assign _3489 = f_lane0_out & _3487;
    assign _3488 = ~ f_lane0_out;
    assign _3487 = f_pout[2:2];
    assign _3486 = _414[8:6];
    always @* begin
        case (_3486)
        0:
            _3494 <= _3487;
        1:
            _3494 <= f_lane0_out;
        2:
            _3494 <= _3488;
        3:
            _3494 <= _3489;
        4:
            _3494 <= _3491;
        5:
            _3494 <= f_lane1_out;
        6:
            _3494 <= _3492;
        default:
            _3494 <= _3493;
        endcase
    end
    assign _3484 = f_lane1_out & _3478;
    assign _3483 = ~ f_lane1_out;
    assign _3481 = ~ f_lane0_out;
    assign _3482 = _3481 & _3478;
    assign _3480 = f_lane0_out & _3478;
    assign _3479 = ~ f_lane0_out;
    assign _3478 = f_pout[3:3];
    assign _3477 = _414[11:9];
    always @* begin
        case (_3477)
        0:
            _3485 <= _3478;
        1:
            _3485 <= f_lane0_out;
        2:
            _3485 <= _3479;
        3:
            _3485 <= _3480;
        4:
            _3485 <= _3482;
        5:
            _3485 <= f_lane1_out;
        6:
            _3485 <= _3483;
        default:
            _3485 <= _3484;
        endcase
    end
    assign _3475 = f_lane1_out & _3469;
    assign _3474 = ~ f_lane1_out;
    assign _3472 = ~ f_lane0_out;
    assign _3473 = _3472 & _3469;
    assign _3471 = f_lane0_out & _3469;
    assign _3470 = ~ f_lane0_out;
    assign _3469 = f_pout[4:4];
    assign _3468 = _414[14:12];
    always @* begin
        case (_3468)
        0:
            _3476 <= _3469;
        1:
            _3476 <= f_lane0_out;
        2:
            _3476 <= _3470;
        3:
            _3476 <= _3471;
        4:
            _3476 <= _3473;
        5:
            _3476 <= f_lane1_out;
        6:
            _3476 <= _3474;
        default:
            _3476 <= _3475;
        endcase
    end
    assign _3466 = f_lane1_out & _3460;
    assign _3465 = ~ f_lane1_out;
    assign _3463 = ~ f_lane0_out;
    assign _3464 = _3463 & _3460;
    assign _3462 = f_lane0_out & _3460;
    assign _3461 = ~ f_lane0_out;
    assign _3460 = f_pout[5:5];
    assign _3459 = _414[17:15];
    always @* begin
        case (_3459)
        0:
            _3467 <= _3460;
        1:
            _3467 <= f_lane0_out;
        2:
            _3467 <= _3461;
        3:
            _3467 <= _3462;
        4:
            _3467 <= _3464;
        5:
            _3467 <= f_lane1_out;
        6:
            _3467 <= _3465;
        default:
            _3467 <= _3466;
        endcase
    end
    assign _3457 = f_lane1_out & _3451;
    assign _3456 = ~ f_lane1_out;
    assign _3454 = ~ f_lane0_out;
    assign _3455 = _3454 & _3451;
    assign _3453 = f_lane0_out & _3451;
    assign _3452 = ~ f_lane0_out;
    assign _3451 = f_pout[6:6];
    assign _3450 = _414[20:18];
    always @* begin
        case (_3450)
        0:
            _3458 <= _3451;
        1:
            _3458 <= f_lane0_out;
        2:
            _3458 <= _3452;
        3:
            _3458 <= _3453;
        4:
            _3458 <= _3455;
        5:
            _3458 <= f_lane1_out;
        6:
            _3458 <= _3456;
        default:
            _3458 <= _3457;
        endcase
    end
    assign _3448 = f_lane1_out & _3442;
    assign _3447 = ~ f_lane1_out;
    assign _3445 = ~ f_lane0_out;
    assign _3446 = _3445 & _3442;
    assign _3444 = f_lane0_out & _3442;
    assign _3443 = ~ f_lane0_out;
    assign _5452 = { _5450,
                     _5449 };
    assign _5449 = _724[0:0];
    assign _5450 = { _5449,
                     _5449 };
    assign _5451 = { _5450,
                     _5450 };
    assign _5453 = { _5451,
                     _5452 };
    assign _5454 = { _5453,
                     _5449 };
    assign _5455 = _5454 & _3431;
    assign _3429 = _3425 & _3423;
    assign _3428 = _3425 & _3421;
    assign _3427 = _3425 & _3418;
    assign _3425 = ~ _3412;
    assign _3426 = _3425 & _3415;
    assign _3423 = _3420 & _3417;
    assign _3424 = _3412 & _3423;
    assign _3420 = ~ _3413;
    assign _3421 = _3420 & _3414;
    assign _3422 = _3412 & _3421;
    assign _3417 = ~ _3414;
    assign _3418 = _3413 & _3417;
    assign _3419 = _3412 & _3418;
    assign _3414 = _3411[0:0];
    assign _3413 = _3411[1:1];
    assign _3415 = _3413 & _3414;
    assign _3412 = _3411[2:2];
    assign _3416 = _3412 & _3415;
    assign _3430 = { _3416,
                     _3419,
                     _3422,
                     _3424,
                     _3426,
                     _3427,
                     _3428,
                     _3429 };
    assign _3399 = ~ _2464;
    assign _3405 = _3399 & _3404;
    assign _3431 = _3405 ? _3430 : _1370;
    assign _5447 = ~ _3431;
    assign _5443 = _841[15:8];
    assign _5441 = _858[78:71];
    assign _5440 = _852[78:71];
    assign _5439 = _846[78:71];
    assign _5438 = _435[78:71];
    always @* begin
        case (f_winner)
        0:
            _5442 <= _5438;
        1:
            _5442 <= _5439;
        2:
            _5442 <= _5440;
        default:
            _5442 <= _5441;
        endcase
    end
    assign _5444 = _2464 ? _5443 : _5442;
    assign _5445 = _5444 & _3387;
    assign _3386 = _841[7:0];
    assign _3384 = _858[70:63];
    assign _3383 = _852[70:63];
    assign _3382 = _846[70:63];
    assign _3381 = _435[70:63];
    always @* begin
        case (f_winner)
        0:
            _3385 <= _3381;
        1:
            _3385 <= _3382;
        2:
            _3385 <= _3383;
        default:
            _3385 <= _3384;
        endcase
    end
    assign _3387 = _2464 ? _3386 : _3385;
    assign _5436 = ~ _3387;
    assign _5437 = f_pout & _5436;
    assign _5446 = _5437 | _5445;
    assign _5448 = _5446 & _5447;
    assign _5456 = _5448 | _5455;
    assign _3375 = _786 == _3360;
    assign _3376 = _3375 | _788;
    assign _3377 = _2465 & _3376;
    assign _5457 = _3377 ? _5456 : f_pout;
    assign _2610 = { gnd,
                     _138 };
    assign _2611 = _2610 < _1418;
    assign _2608 = { gnd,
                     _136 };
    assign _2609 = _2608 < _1418;
    assign _2612 = _2609 & _2611;
    assign _130 = host_crc_expect;
    assign _5429 = 32'b11111111111111111111111111111111;
    assign _3628 = 32'b11101101101110001000001100100000;
    assign _3626 = _3620[31:1];
    assign _3627 = { _1213,
                     _3626 };
    assign _3629 = _3627 ^ _3628;
    assign _3623 = _3620[31:1];
    assign _3624 = { _1213,
                     _3623 };
    assign _3616 = _3610[31:1];
    assign _3617 = { _1213,
                     _3616 };
    assign _3619 = _3617 ^ _3628;
    assign _3613 = _3610[31:1];
    assign _3614 = { _1213,
                     _3613 };
    assign _3606 = _3600[31:1];
    assign _3607 = { _1213,
                     _3606 };
    assign _3609 = _3607 ^ _3628;
    assign _3603 = _3600[31:1];
    assign _3604 = { _1213,
                     _3603 };
    assign _3596 = _3590[31:1];
    assign _3597 = { _1213,
                     _3596 };
    assign _3599 = _3597 ^ _3628;
    assign _3593 = _3590[31:1];
    assign _3594 = { _1213,
                     _3593 };
    assign _3586 = _3580[31:1];
    assign _3587 = { _1213,
                     _3586 };
    assign _3589 = _3587 ^ _3628;
    assign _3583 = _3580[31:1];
    assign _3584 = { _1213,
                     _3583 };
    assign _3576 = _3570[31:1];
    assign _3577 = { _1213,
                     _3576 };
    assign _3579 = _3577 ^ _3628;
    assign _3573 = _3570[31:1];
    assign _3574 = { _1213,
                     _3573 };
    assign _3566 = _3560[31:1];
    assign _3567 = { _1213,
                     _3566 };
    assign _3569 = _3567 ^ _3628;
    assign _3563 = _3560[31:1];
    assign _3564 = { _1213,
                     _3563 };
    assign _3556 = _3550[31:1];
    assign _3557 = { _1213,
                     _3556 };
    assign _3559 = _3557 ^ _3628;
    assign _3553 = _3550[31:1];
    assign _3554 = { _1213,
                     _3553 };
    assign _3547 = _389[127:120];
    assign _3546 = _389[119:112];
    assign _3545 = _389[111:104];
    assign _3544 = _389[103:96];
    assign _3543 = _389[95:88];
    assign _3542 = _389[87:80];
    assign _3541 = _389[79:72];
    assign _3540 = _389[71:64];
    assign _3539 = _389[63:56];
    assign _3538 = _389[55:48];
    assign _3537 = _389[47:40];
    assign _3536 = _389[39:32];
    assign _3535 = _389[31:24];
    assign _3534 = _389[23:16];
    assign _3533 = _389[15:8];
    assign _3532 = _389[7:0];
    assign _3529 = 13'b0000000000001;
    assign _3530 = f_sw_cnt - _3529;
    assign _3531 = _3530[3:0];
    always @* begin
        case (_3531)
        0:
            _3548 <= _3532;
        1:
            _3548 <= _3533;
        2:
            _3548 <= _3534;
        3:
            _3548 <= _3535;
        4:
            _3548 <= _3536;
        5:
            _3548 <= _3537;
        6:
            _3548 <= _3538;
        7:
            _3548 <= _3539;
        8:
            _3548 <= _3540;
        9:
            _3548 <= _3541;
        10:
            _3548 <= _3542;
        11:
            _3548 <= _3543;
        12:
            _3548 <= _3544;
        13:
            _3548 <= _3545;
        14:
            _3548 <= _3546;
        default:
            _3548 <= _3547;
        endcase
    end
    assign _3528 = 24'b000000000000000000000000;
    assign _3549 = { _3528,
                     _3548 };
    assign _3526 = f_sw_cnt == _1228;
    assign _3527 = ~ _3526;
    assign _3631 = _3527 ? _3630 : _3524;
    assign _3524 = _3519 ? _5429 : _3522;
    assign _3632 = f_sweeping ? _3631 : _3524;
    assign _131 = _3632;
    always @(posedge _397) begin
        if (_395)
            _3522 <= _5429;
        else
            _3522 <= _131;
    end
    assign _3550 = _3522 ^ _3549;
    assign _3551 = _3550[0:0];
    assign _3560 = _3551 ? _3559 : _3554;
    assign _3561 = _3560[0:0];
    assign _3570 = _3561 ? _3569 : _3564;
    assign _3571 = _3570[0:0];
    assign _3580 = _3571 ? _3579 : _3574;
    assign _3581 = _3580[0:0];
    assign _3590 = _3581 ? _3589 : _3584;
    assign _3591 = _3590[0:0];
    assign _3600 = _3591 ? _3599 : _3594;
    assign _3601 = _3600[0:0];
    assign _3610 = _3601 ? _3609 : _3604;
    assign _3611 = _3610[0:0];
    assign _3620 = _3611 ? _3619 : _3614;
    assign _3621 = _3620[0:0];
    assign _3630 = _3621 ? _3629 : _3624;
    assign _5430 = _3630 ^ _5429;
    assign f_sw_match = _5430 == _130;
    assign _5432 = f_sw_last ? f_sw_match : _5428;
    assign _5434 = _5416 ? _1213 : _5432;
    assign _5423 = f_store_we | _134;
    assign _5424 = _5423 | f_spec_we;
    assign _5426 = _5424 ? _1213 : f_image_valid;
    assign _5428 = _3519 ? _1213 : _5426;
    assign _3636 = f_sw_cnt + _3529;
    assign _3634 = _3519 ? _1228 : f_sw_cnt;
    assign _3637 = f_sweeping ? _3636 : _3634;
    assign _132 = _3637;
    always @(posedge _397) begin
        if (_395)
            f_sw_cnt <= _1228;
        else
            f_sw_cnt <= _132;
    end
    assign f_sw_last = f_sw_cnt == _1420;
    assign _5419 = f_sw_last ? _1213 : _5412;
    assign _134 = host_crc_expect_we;
    assign _5413 = _411 | _297;
    assign _5414 = _5413 | _134;
    assign _5415 = _5414 | f_spec_we;
    assign _5416 = f_sweeping & _5415;
    assign _5421 = _5416 ? _1213 : _5419;
    assign _3518 = ~ f_sweeping;
    assign _5405 = _2464 ? _1362 : _419;
    assign _5401 = _3653 ? _1361 : _419;
    assign _2736 = 2'b11;
    assign _5392 = f_policy == _2736;
    assign _5394 = _5392 ? _3360 : _419;
    assign _5391 = f_policy == _1362;
    assign _5396 = _5391 ? _1361 : _5394;
    assign _5390 = f_policy == _3360;
    assign _5398 = _5390 ? _3360 : _5396;
    assign _5399 = f_viol_now ? _5398 : _419;
    assign _1332 = f_chgmask3 & f_multi_eff;
    assign _1334 = _1332 == _1370;
    assign _1325 = _1285 == _1210;
    assign _1320 = 16'b0000000000000000;
    assign _1321 = _1285 == _1320;
    assign _1322 = _1321 & _1302;
    assign _1319 = _1261 == _1281;
    assign _1323 = _1319 | _1322;
    assign _1326 = _1260 ? _1325 : _1323;
    assign _1316 = _815[3:0];
    assign _1318 = _1316 == _2181;
    assign _1327 = _1318 | _1326;
    assign _1314 = _1285 == _1210;
    assign _1310 = _1285 == _1320;
    assign _1311 = _1310 & _1302;
    assign _1308 = _1261 == _1281;
    assign _1312 = _1308 | _1311;
    assign _1315 = _1260 ? _1314 : _1312;
    assign _1306 = _1272 == _1210;
    always @(posedge _397) begin
        if (_395)
            _1200 <= _1221;
        else
            _1200 <= _1197;
    end
    assign _1301 = { _1228,
                     _1200 };
    assign _1302 = _1258 < _1301;
    assign _1299 = _1272 == _1320;
    assign _1303 = _1299 & _1302;
    assign _1297 = _1261 == _1269;
    assign _1304 = _1297 | _1303;
    assign _1307 = _1260 ? _1306 : _1304;
    assign _1296 = _858[104:103];
    always @* begin
        case (_1296)
        0:
            _1328 <= vdd;
        1:
            _1328 <= _1307;
        2:
            _1328 <= _1315;
        default:
            _1328 <= _1327;
        endcase
    end
    assign _1295 = ~ _788;
    assign _1329 = _1295 | _1328;
    assign _1292 = _858[62:62];
    assign _1290 = _858[61:58];
    always @* begin
        case (_1290)
        0:
            _1291 <= vdd;
        1:
            _1291 <= _721;
        2:
            _1291 <= _725;
        3:
            _1291 <= _729;
        4:
            _1291 <= _731;
        5:
            _1291 <= _733;
        6:
            _1291 <= f_flag6;
        7:
            _1291 <= _751;
        8:
            _1291 <= _756;
        9:
            _1291 <= _759;
        10:
            _1291 <= _762;
        11:
            _1291 <= _765;
        12:
            _1291 <= _770;
        13:
            _1291 <= _773;
        14:
            _1291 <= _776;
        default:
            _1291 <= _779;
        endcase
    end
    assign _1293 = _1291 ^ _1292;
    assign _1285 = _858[57:42];
    assign _1287 = _1285 == _1210;
    assign _1280 = 17'b00000000000000000;
    assign _1276 = _1158[57:42];
    assign _1277 = { gnd,
                     _1276 };
    assign _1278 = _1277 + _1265;
    always @(posedge _397) begin
        if (_395)
            _1281 <= _1280;
        else
            _1281 <= _1278;
    end
    assign _1282 = _1281 < _1261;
    assign _1283 = ~ _1282;
    assign _1272 = _858[41:26];
    assign _1274 = _1272 == _1320;
    assign _1189 = _1159[0:0];
    assign _1191 = _1189 ? _683 : _1221;
    assign _1186 = _1159[1:1];
    assign _1188 = _1186 ? _662 : _1221;
    assign _1192 = _1188 < _1191;
    assign _1193 = _1192 ? _1191 : _1188;
    assign _1181 = _1159[2:2];
    assign _1183 = _1181 ? _639 : _1221;
    assign _1178 = _1159[3:3];
    assign _1180 = _1178 ? _618 : _1221;
    assign _1184 = _1180 < _1183;
    assign _1185 = _1184 ? _1183 : _1180;
    assign _1194 = _1185 < _1193;
    assign _1195 = _1194 ? _1193 : _1185;
    assign _1171 = _1159[4:4];
    assign _1173 = _1171 ? _593 : _1221;
    assign _1168 = _1159[5:5];
    assign _1170 = _1168 ? _572 : _1221;
    assign _1174 = _1170 < _1173;
    assign _1175 = _1174 ? _1173 : _1170;
    assign _1163 = _1159[6:6];
    assign _1165 = _1163 ? _549 : _1221;
    assign _1159 = _1158[23:16];
    assign _1160 = _1159[7:7];
    assign _1162 = _1160 ? _528 : _1221;
    assign _1166 = _1162 < _1165;
    assign _1167 = _1166 ? _1165 : _1162;
    assign _1176 = _1167 < _1175;
    assign _1177 = _1176 ? _1175 : _1167;
    assign _1196 = _1177 < _1195;
    assign _1197 = _1196 ? _1195 : _1177;
    assign _1264 = 14'b00000000000000;
    assign _1265 = { _1264,
                     _1197 };
    assign _1158 = _503[511:400];
    assign _1262 = _1158[41:26];
    assign _1263 = { gnd,
                     _1262 };
    assign _1266 = _1263 + _1265;
    always @(posedge _397) begin
        if (_395)
            _1269 <= _1280;
        else
            _1269 <= _1266;
    end
    assign _1261 = { gnd,
                     _1258 };
    assign _1270 = _1261 < _1269;
    assign _1271 = ~ _1270;
    assign _1275 = _1271 | _1274;
    assign _1284 = _1275 & _1283;
    assign _1203 = _858[25:24];
    always @* begin
        case (_1203)
        0:
            _1258 <= _470;
        1:
            _1258 <= _473;
        2:
            _1258 <= _476;
        default:
            _1258 <= _476;
        endcase
    end
    assign _1260 = _1258 == _1210;
    assign _1288 = _1260 ? _1287 : _1284;
    assign _1252 = f_changed_all & f_chgmask3;
    assign _1254 = _1252 == _1370;
    assign _1255 = ~ _1254;
    assign _1251 = f_chgmask3 == _1370;
    assign _1256 = _1251 | _1255;
    assign _1245 = _858[7:0];
    assign _1243 = _858[15:8];
    assign _1244 = _442 ^ _1243;
    assign _1246 = _1244 & _1245;
    assign _1248 = _1246 == _1370;
    assign _1249 = f_valid3 & _1248;
    assign _1257 = _1249 & _1256;
    assign _1289 = _1257 & _1288;
    assign _1294 = _1289 & _1293;
    assign _1330 = _1294 & _1329;
    assign _1331 = f_in_eval & _1330;
    assign _1335 = _1331 & _1334;
    assign f_fire3 = _1335 & _873;
    assign _837 = f_chgmask0 & f_multi_eff;
    assign _839 = _837 == _1370;
    assign _825 = _711 == _1210;
    assign _821 = _711 == _1320;
    assign _822 = _821 & _799;
    assign _819 = _481 == _707;
    assign _823 = _819 | _822;
    assign _826 = _479 ? _825 : _823;
    assign _816 = _815[3:0];
    assign _818 = _816 == _2181;
    assign _827 = _818 | _826;
    assign _811 = _711 == _1210;
    assign _807 = _711 == _1320;
    assign _808 = _807 & _799;
    assign _805 = _481 == _707;
    assign _809 = _805 | _808;
    assign _812 = _479 ? _811 : _809;
    assign _803 = _698 == _1210;
    always @(posedge _397) begin
        if (_395)
            _797 <= _1221;
        else
            _797 <= _690;
    end
    assign _798 = { _1228,
                    _797 };
    assign _799 = _477 < _798;
    assign _793 = _698 == _1320;
    assign _800 = _793 & _799;
    assign _791 = _481 == _695;
    assign _801 = _791 | _800;
    assign _804 = _479 ? _803 : _801;
    assign _790 = _435[104:103];
    always @* begin
        case (_790)
        0:
            _828 <= vdd;
        1:
            _828 <= _804;
        2:
            _828 <= _812;
        default:
            _828 <= _827;
        endcase
    end
    assign _789 = ~ _788;
    assign _829 = _789 | _828;
    assign _781 = _435[62:62];
    assign _716 = _435[61:58];
    always @* begin
        case (_716)
        0:
            _780 <= vdd;
        1:
            _780 <= _721;
        2:
            _780 <= _725;
        3:
            _780 <= _729;
        4:
            _780 <= _731;
        5:
            _780 <= _733;
        6:
            _780 <= f_flag6;
        7:
            _780 <= _751;
        8:
            _780 <= _756;
        9:
            _780 <= _759;
        10:
            _780 <= _762;
        11:
            _780 <= _765;
        12:
            _780 <= _770;
        13:
            _780 <= _773;
        14:
            _780 <= _776;
        default:
            _780 <= _779;
        endcase
    end
    assign _782 = _780 ^ _781;
    assign _711 = _435[57:42];
    assign _713 = _711 == _1210;
    assign _702 = _504[57:42];
    assign _703 = { gnd,
                    _702 };
    assign _704 = _703 + _691;
    always @(posedge _397) begin
        if (_395)
            _707 <= _1280;
        else
            _707 <= _704;
    end
    assign _708 = _707 < _481;
    assign _709 = ~ _708;
    assign _698 = _435[41:26];
    assign _700 = _698 == _1320;
    assign _664 = _508[0:0];
    assign _684 = _664 ? _683 : _1221;
    assign _643 = _508[1:1];
    assign _663 = _643 ? _662 : _1221;
    assign _685 = _663 < _684;
    assign _686 = _685 ? _684 : _663;
    assign _620 = _508[2:2];
    assign _640 = _620 ? _639 : _1221;
    assign _599 = _508[3:3];
    assign _619 = _599 ? _618 : _1221;
    assign _641 = _619 < _640;
    assign _642 = _641 ? _640 : _619;
    assign _687 = _642 < _686;
    assign _688 = _687 ? _686 : _642;
    assign _574 = _508[4:4];
    assign _594 = _574 ? _593 : _1221;
    assign _553 = _508[5:5];
    assign _573 = _553 ? _572 : _1221;
    assign _595 = _573 < _594;
    assign _596 = _595 ? _594 : _573;
    assign _530 = _508[6:6];
    assign _550 = _530 ? _549 : _1221;
    assign _508 = _504[23:16];
    assign _509 = _508[7:7];
    assign _529 = _509 ? _528 : _1221;
    assign _551 = _529 < _550;
    assign _552 = _551 ? _550 : _529;
    assign _597 = _552 < _596;
    assign _598 = _597 ? _596 : _552;
    assign _689 = _598 < _688;
    assign _690 = _689 ? _688 : _598;
    assign _691 = { _1264,
                    _690 };
    assign _504 = _503[175:64];
    assign _505 = _504[41:26];
    assign _506 = { gnd,
                    _505 };
    assign _692 = _506 + _691;
    always @(posedge _397) begin
        if (_395)
            _695 <= _1280;
        else
            _695 <= _692;
    end
    assign _481 = { gnd,
                    _477 };
    assign _696 = _481 < _695;
    assign _697 = ~ _696;
    assign _701 = _697 | _700;
    assign _710 = _701 & _709;
    assign _467 = _435[25:24];
    always @* begin
        case (_467)
        0:
            _477 <= _470;
        1:
            _477 <= _473;
        2:
            _477 <= _476;
        default:
            _477 <= _476;
        endcase
    end
    assign _479 = _477 == _1210;
    assign _714 = _479 ? _713 : _710;
    assign _461 = f_changed_all & f_chgmask0;
    assign _463 = _461 == _1370;
    assign _464 = ~ _463;
    assign _452 = f_chgmask0 == _1370;
    assign _465 = _452 | _464;
    assign _445 = _435[7:0];
    assign _443 = _435[15:8];
    assign _444 = _442 ^ _443;
    assign _446 = _444 & _445;
    assign _448 = _446 == _1370;
    assign _423 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5375 = f_beat + _2335;
    assign _1344 = 6'b000000;
    assign _136 = host_start_loc;
    assign _3654 = _3653 ? _3651 : _1345;
    assign _138 = host_recover_loc;
    assign _3641 = _2662 ? _138 : _3640;
    assign _139 = _3641;
    always @(posedge _397) begin
        if (_395)
            _3640 <= _1344;
        else
            _3640 <= _139;
    end
    assign _3644 = f_policy == _1362;
    assign _3645 = _3644 ? _3640 : _1345;
    assign _3646 = f_viol_now ? _3645 : _1345;
    assign _3655 = _1337 ? _3654 : _3646;
    assign _3642 = _419 == _1362;
    assign _3656 = _3642 ? _3655 : _1345;
    assign _3657 = _2662 ? _136 : _3656;
    assign _140 = _3657;
    always @(posedge _397) begin
        if (_395)
            _1345 <= _1344;
        else
            _1345 <= _140;
    end
    assign _3650 = _858[110:105];
    assign _3649 = _852[110:105];
    assign _3648 = _846[110:105];
    assign _3647 = _435[110:105];
    always @* begin
        case (f_winner)
        0:
            _3651 <= _3647;
        1:
            _3651 <= _3648;
        2:
            _3651 <= _3649;
        default:
            _3651 <= _3650;
        endcase
    end
    assign _3652 = _3651 == _1345;
    assign _3653 = ~ _3652;
    assign _5371 = _3653 ? _1221 : f_beat;
    assign _5366 = f_policy == _1362;
    assign _5368 = _5366 ? _1221 : f_beat;
    assign _2727 = f_changed_all & f_watch;
    assign _2729 = _2727 == _1370;
    assign _2730 = ~ _2729;
    assign _2725 = ~ _1337;
    assign _2726 = f_in_eval & _2725;
    assign f_unexp_now = _2726 & _2730;
    assign _3661 = ~ f_amb_now;
    assign _3662 = _2724 & _3661;
    assign _3664 = _3662 ? _2584 : _3660;
    assign _3665 = _1337 ? _3660 : _3664;
    assign _3660 = _2465 ? _1213 : _2722;
    assign _3658 = _419 == _1362;
    assign _3666 = _3658 ? _3665 : _3660;
    assign _141 = _3666;
    always @(posedge _397) begin
        if (_395)
            _2722 <= _1213;
        else
            _2722 <= _141;
    end
    assign _2723 = ~ _2722;
    assign _5357 = 16'b0000000000000001;
    assign _5358 = _470 + _5357;
    assign _5354 = _470 == _1210;
    assign _5355 = ~ _5354;
    assign _5356 = _5315 & _5355;
    assign _5359 = _5356 ? _5358 : _470;
    assign _5299 = _841[26:24];
    assign _5297 = _858[93:91];
    assign _5296 = _852[93:91];
    assign _5295 = _846[93:91];
    assign _5294 = _435[93:91];
    assign _1146 = f_chgmask2 & f_multi_eff;
    assign _1148 = _1146 == _1370;
    assign _1139 = _1096 == _1210;
    assign _1135 = _1096 == _1320;
    assign _1136 = _1135 & _1116;
    assign _1133 = _1032 == _1092;
    assign _1137 = _1133 | _1136;
    assign _1140 = _1031 ? _1139 : _1137;
    assign _1130 = _815[3:0];
    assign _1132 = _1130 == _2181;
    assign _1141 = _1132 | _1140;
    assign _1128 = _1096 == _1210;
    assign _1124 = _1096 == _1320;
    assign _1125 = _1124 & _1116;
    assign _1122 = _1032 == _1092;
    assign _1126 = _1122 | _1125;
    assign _1129 = _1031 ? _1128 : _1126;
    assign _1120 = _1083 == _1210;
    always @(posedge _397) begin
        if (_395)
            _1114 <= _1221;
        else
            _1114 <= _1075;
    end
    assign _1115 = { _1228,
                     _1114 };
    assign _1116 = _1029 < _1115;
    assign _1110 = _1083 == _1320;
    assign _1117 = _1110 & _1116;
    assign _1108 = _1032 == _1080;
    assign _1118 = _1108 | _1117;
    assign _1121 = _1031 ? _1120 : _1118;
    assign _1107 = _852[104:103];
    always @* begin
        case (_1107)
        0:
            _1142 <= vdd;
        1:
            _1142 <= _1121;
        2:
            _1142 <= _1129;
        default:
            _1142 <= _1141;
        endcase
    end
    assign _1106 = ~ _788;
    assign _1143 = _1106 | _1142;
    assign _1103 = _852[62:62];
    assign _1101 = _852[61:58];
    always @* begin
        case (_1101)
        0:
            _1102 <= vdd;
        1:
            _1102 <= _721;
        2:
            _1102 <= _725;
        3:
            _1102 <= _729;
        4:
            _1102 <= _731;
        5:
            _1102 <= _733;
        6:
            _1102 <= f_flag6;
        7:
            _1102 <= _751;
        8:
            _1102 <= _756;
        9:
            _1102 <= _759;
        10:
            _1102 <= _762;
        11:
            _1102 <= _765;
        12:
            _1102 <= _770;
        13:
            _1102 <= _773;
        14:
            _1102 <= _776;
        default:
            _1102 <= _779;
        endcase
    end
    assign _1104 = _1102 ^ _1103;
    assign _1096 = _852[57:42];
    assign _1098 = _1096 == _1210;
    assign _1087 = _1033[57:42];
    assign _1088 = { gnd,
                     _1087 };
    assign _1089 = _1088 + _1076;
    always @(posedge _397) begin
        if (_395)
            _1092 <= _1280;
        else
            _1092 <= _1089;
    end
    assign _1093 = _1092 < _1032;
    assign _1094 = ~ _1093;
    assign _1083 = _852[41:26];
    assign _1085 = _1083 == _1320;
    assign _1067 = _1037[0:0];
    assign _1069 = _1067 ? _683 : _1221;
    assign _1064 = _1037[1:1];
    assign _1066 = _1064 ? _662 : _1221;
    assign _1070 = _1066 < _1069;
    assign _1071 = _1070 ? _1069 : _1066;
    assign _1059 = _1037[2:2];
    assign _1061 = _1059 ? _639 : _1221;
    assign _1056 = _1037[3:3];
    assign _1058 = _1056 ? _618 : _1221;
    assign _1062 = _1058 < _1061;
    assign _1063 = _1062 ? _1061 : _1058;
    assign _1072 = _1063 < _1071;
    assign _1073 = _1072 ? _1071 : _1063;
    assign _1049 = _1037[4:4];
    assign _1051 = _1049 ? _593 : _1221;
    assign _1046 = _1037[5:5];
    assign _1048 = _1046 ? _572 : _1221;
    assign _1052 = _1048 < _1051;
    assign _1053 = _1052 ? _1051 : _1048;
    assign _1041 = _1037[6:6];
    assign _1043 = _1041 ? _549 : _1221;
    assign _1037 = _1033[23:16];
    assign _1038 = _1037[7:7];
    assign _1040 = _1038 ? _528 : _1221;
    assign _1044 = _1040 < _1043;
    assign _1045 = _1044 ? _1043 : _1040;
    assign _1054 = _1045 < _1053;
    assign _1055 = _1054 ? _1053 : _1045;
    assign _1074 = _1055 < _1073;
    assign _1075 = _1074 ? _1073 : _1055;
    assign _1076 = { _1264,
                     _1075 };
    assign _1033 = _503[399:288];
    assign _1034 = _1033[41:26];
    assign _1035 = { gnd,
                     _1034 };
    assign _1077 = _1035 + _1076;
    always @(posedge _397) begin
        if (_395)
            _1080 <= _1280;
        else
            _1080 <= _1077;
    end
    assign _1032 = { gnd,
                     _1029 };
    assign _1081 = _1032 < _1080;
    assign _1082 = ~ _1081;
    assign _1086 = _1082 | _1085;
    assign _1095 = _1086 & _1094;
    assign _1028 = _852[25:24];
    always @* begin
        case (_1028)
        0:
            _1029 <= _470;
        1:
            _1029 <= _473;
        2:
            _1029 <= _476;
        default:
            _1029 <= _476;
        endcase
    end
    assign _1031 = _1029 == _1210;
    assign _1099 = _1031 ? _1098 : _1095;
    assign _1022 = f_changed_all & f_chgmask2;
    assign _1024 = _1022 == _1370;
    assign _1025 = ~ _1024;
    assign _1021 = f_chgmask2 == _1370;
    assign _1026 = _1021 | _1025;
    assign _1015 = _852[7:0];
    assign _1013 = _852[15:8];
    assign _1014 = _442 ^ _1013;
    assign _1016 = _1014 & _1015;
    assign _1018 = _1016 == _1370;
    assign _1019 = f_valid2 & _1018;
    assign _1027 = _1019 & _1026;
    assign _1100 = _1027 & _1099;
    assign _1105 = _1100 & _1104;
    assign _1144 = _1105 & _1143;
    assign _1145 = f_in_eval & _1144;
    assign _1149 = _1145 & _1148;
    assign f_fire2 = _1149 & _873;
    assign _1153 = f_fire2 ? _1362 : _2736;
    assign f_policy = _841[59:58];
    assign _872 = f_policy == _1361;
    assign f_chgmask3 = _858[23:16];
    assign f_valid3 = _858[111:111];
    assign _862 = f_valid3 ? f_chgmask3 : _1370;
    assign f_chgmask2 = _852[23:16];
    assign f_valid2 = _852[111:111];
    assign _856 = f_valid2 ? f_chgmask2 : _1370;
    assign _850 = f_valid1 ? f_chgmask1 : _1370;
    assign f_chgmask0 = _435[23:16];
    assign _844 = f_valid0 ? f_chgmask0 : _1370;
    assign f_watch = _841[57:50];
    assign _845 = f_watch | _844;
    assign _851 = _845 | _850;
    assign _857 = _851 | _856;
    assign f_relevant = _857 | _862;
    assign _864 = f_multi_eff & f_relevant;
    assign _866 = _864 == _1370;
    assign _867 = ~ _866;
    assign f_amb_now = f_in_eval & _867;
    assign _869 = ~ f_amb_now;
    assign _873 = _869 | _872;
    assign _835 = _455 & f_chg_now;
    assign _3671 = _455 & f_chg_now;
    assign _3672 = _834 | _3671;
    assign _3668 = _419 == _1362;
    assign _3670 = _3668 ? _1370 : _834;
    assign _3667 = _419 == _1361;
    assign _3673 = _3667 ? _3672 : _3670;
    assign _3675 = _2662 ? _1370 : _3673;
    assign _142 = _3675;
    always @(posedge _397) begin
        if (_395)
            _834 <= _1370;
        else
            _834 <= _142;
    end
    assign f_multi_eff = _834 | _835;
    assign _1008 = f_chgmask1 & f_multi_eff;
    assign _1010 = _1008 == _1370;
    assign _1001 = _958 == _1210;
    assign _997 = _958 == _1320;
    assign _998 = _997 & _978;
    assign _995 = _894 == _954;
    assign _999 = _995 | _998;
    assign _1002 = _893 ? _1001 : _999;
    assign _814 = 16'b1010110011100001;
    assign _3680 = _815[10:10];
    assign _3679 = _815[12:12];
    assign _3681 = _3679 ^ _3680;
    assign _3678 = _815[13:13];
    assign _3682 = _3678 ^ _3681;
    assign _3677 = _815[15:15];
    assign _3683 = _3677 ^ _3682;
    assign _3676 = _815[14:0];
    assign _3684 = { _3676,
                     _3683 };
    assign _143 = _3684;
    always @(posedge _397) begin
        if (_395)
            _815 <= _814;
        else
            _815 <= _143;
    end
    assign _992 = _815[3:0];
    assign _994 = _992 == _2181;
    assign _1003 = _994 | _1002;
    assign _990 = _958 == _1210;
    assign _986 = _958 == _1320;
    assign _987 = _986 & _978;
    assign _984 = _894 == _954;
    assign _988 = _984 | _987;
    assign _991 = _893 ? _990 : _988;
    assign _982 = _945 == _1210;
    always @(posedge _397) begin
        if (_395)
            _976 <= _1221;
        else
            _976 <= _937;
    end
    assign _977 = { _1228,
                    _976 };
    assign _978 = _891 < _977;
    assign _972 = _945 == _1320;
    assign _979 = _972 & _978;
    assign _970 = _894 == _942;
    assign _980 = _970 | _979;
    assign _983 = _893 ? _982 : _980;
    assign _969 = _846[104:103];
    always @* begin
        case (_969)
        0:
            _1004 <= vdd;
        1:
            _1004 <= _983;
        2:
            _1004 <= _991;
        default:
            _1004 <= _1003;
        endcase
    end
    assign _145 = host_role;
    assign _3685 = _2662 ? _145 : _786;
    assign _146 = _3685;
    always @(posedge _397) begin
        if (_395)
            _786 <= _3360;
        else
            _786 <= _146;
    end
    assign _788 = _786 == _1362;
    assign _968 = ~ _788;
    assign _1005 = _968 | _1004;
    assign _965 = _846[62:62];
    assign _3689 = _2377 ? _2584 : _3687;
    assign _3687 = _2361 ? _2584 : _779;
    assign _3690 = _1616 ? _3689 : _3687;
    assign _3692 = _2346 ? _1213 : _3690;
    assign _3694 = _2344 ? _1213 : _3692;
    assign _147 = _3694;
    always @(posedge _397) begin
        if (_395)
            _779 <= _1213;
        else
            _779 <= _147;
    end
    assign _3701 = _3700 ^ _152;
    assign _3702 = _3701 & _150;
    assign _3704 = _3702 == _1320;
    assign _3695 = ~ _265;
    assign _3705 = _3695 & _3704;
    assign _3707 = _3705 ? _2584 : _776;
    assign _3708 = _1625 ? _3707 : _776;
    assign _3709 = _2377 ? _776 : _3708;
    assign _3710 = _1616 ? _3709 : _776;
    assign _3712 = _2346 ? _1213 : _3710;
    assign _3714 = _2344 ? _1213 : _3712;
    assign _148 = _3714;
    always @(posedge _397) begin
        if (_395)
            _776 <= _1213;
        else
            _776 <= _148;
    end
    assign _150 = host_lane1_sync_mask;
    assign _152 = host_lane1_sync;
    assign _3752 = g_crc[31:16];
    assign _3753 = _3752 ^ _152;
    assign _3754 = _3753 & _150;
    assign _3756 = _3754 == _1320;
    assign _3727 = _1766 == _3726;
    assign _3728 = ~ _3727;
    assign _3730 = _3721 ? _3729 : g_crc_bad;
    assign _3731 = _1625 ? _3730 : g_crc_bad;
    assign _3732 = _2377 ? g_crc_bad : _3731;
    assign _3733 = _1616 ? _3732 : g_crc_bad;
    assign _3735 = _2346 ? _1213 : _3733;
    assign _153 = _3735;
    always @(posedge _397) begin
        if (_395)
            g_crc_bad <= _1213;
        else
            g_crc_bad <= _153;
    end
    assign _3729 = g_crc_bad | _3728;
    assign _3746 = ~ _3729;
    assign _3744 = 6'b000001;
    assign _3745 = g_left == _3744;
    assign _3747 = _3745 ? _3746 : _773;
    assign _3748 = _3721 ? _3747 : _773;
    assign _3749 = _1625 ? _3748 : _773;
    assign _3750 = _2377 ? _773 : _3749;
    assign _3751 = _1616 ? _3750 : _773;
    assign _3739 = ~ _2344;
    assign _3737 = ~ _2346;
    assign _3736 = _1655 & _265;
    assign _3738 = _3736 & _3737;
    assign _3740 = _3738 & _3739;
    assign _154 = _3740;
    always @(posedge _397) begin
        if (_395)
            g_resid_chk <= _1213;
        else
            g_resid_chk <= _154;
    end
    assign _3757 = g_resid_chk ? _3756 : _3751;
    assign _3759 = _2346 ? _1213 : _3757;
    assign _3761 = _2344 ? _1213 : _3759;
    assign _155 = _3761;
    always @(posedge _397) begin
        if (_395)
            _773 <= _1213;
        else
            _773 <= _155;
    end
    assign _3765 = _2334 ? _2584 : _3763;
    assign _3763 = _2318 ? _2584 : _765;
    assign _3766 = _1953 ? _3765 : _3763;
    assign _3768 = _2303 ? _1213 : _3766;
    assign _3770 = _2301 ? _1213 : _3768;
    assign _156 = _3770;
    always @(posedge _397) begin
        if (_395)
            _765 <= _1213;
        else
            _765 <= _156;
    end
    assign _3777 = _3776 ^ _161;
    assign _3778 = _3777 & _159;
    assign _3780 = _3778 == _1320;
    assign _3771 = ~ _330;
    assign _3781 = _3771 & _3780;
    assign _3783 = _3781 ? _2584 : _762;
    assign _3784 = _1962 ? _3783 : _762;
    assign _3785 = _2334 ? _762 : _3784;
    assign _3786 = _1953 ? _3785 : _762;
    assign _3788 = _2303 ? _1213 : _3786;
    assign _3790 = _2301 ? _1213 : _3788;
    assign _157 = _3790;
    always @(posedge _397) begin
        if (_395)
            _762 <= _1213;
        else
            _762 <= _157;
    end
    assign _159 = host_lane0_sync_mask;
    assign _161 = host_lane0_sync;
    assign _3828 = g_crc_0[31:16];
    assign _3829 = _3828 ^ _161;
    assign _3830 = _3829 & _159;
    assign _3832 = _3830 == _1320;
    assign _3803 = _2087 == _3802;
    assign _3804 = ~ _3803;
    assign _3806 = _3797 ? _3805 : g_crc_bad_0;
    assign _3807 = _1962 ? _3806 : g_crc_bad_0;
    assign _3808 = _2334 ? g_crc_bad_0 : _3807;
    assign _3809 = _1953 ? _3808 : g_crc_bad_0;
    assign _3811 = _2303 ? _1213 : _3809;
    assign _162 = _3811;
    always @(posedge _397) begin
        if (_395)
            g_crc_bad_0 <= _1213;
        else
            g_crc_bad_0 <= _162;
    end
    assign _3805 = g_crc_bad_0 | _3804;
    assign _3822 = ~ _3805;
    assign _3821 = g_left_0 == _3744;
    assign _3823 = _3821 ? _3822 : _759;
    assign _3824 = _3797 ? _3823 : _759;
    assign _3825 = _1962 ? _3824 : _759;
    assign _3826 = _2334 ? _759 : _3825;
    assign _3827 = _1953 ? _3826 : _759;
    assign _3815 = ~ _2301;
    assign _3813 = ~ _2303;
    assign _3812 = _1992 & _330;
    assign _3814 = _3812 & _3813;
    assign _3816 = _3814 & _3815;
    assign _163 = _3816;
    always @(posedge _397) begin
        if (_395)
            g_resid_chk_0 <= _1213;
        else
            g_resid_chk_0 <= _163;
    end
    assign _3833 = g_resid_chk_0 ? _3832 : _3827;
    assign _3835 = _2303 ? _1213 : _3833;
    assign _3837 = _2301 ? _1213 : _3835;
    assign _164 = _3837;
    always @(posedge _397) begin
        if (_395)
            _759 <= _1213;
        else
            _759 <= _164;
    end
    assign _166 = host_match_addr;
    assign _750 = _166[6:0];
    assign _749 = f_rx_sr[7:1];
    assign _751 = _749 == _750;
    assign _747 = f_rx_sr[7:7];
    assign _745 = f_rx_sr[6:6];
    assign _743 = f_rx_sr[5:5];
    assign _741 = f_rx_sr[4:4];
    assign _739 = f_rx_sr[3:3];
    assign _737 = f_rx_sr[2:2];
    assign _735 = f_rx_sr[1:1];
    assign _734 = f_rx_sr[0:0];
    assign _736 = _734 ^ _735;
    assign _738 = _736 ^ _737;
    assign _740 = _738 ^ _739;
    assign _742 = _740 ^ _741;
    assign _744 = _742 ^ _743;
    assign _746 = _744 ^ _745;
    assign f_flag6 = _746 ^ _747;
    assign _732 = 6'b100000;
    assign _3850 = _170 + _3744;
    assign _3848 = _170 - _3744;
    assign _3851 = _3149 ? _3850 : _3848;
    assign _3147 = _170 == _1344;
    assign _3156 = ~ _3147;
    assign _168 = host_rx_pop;
    assign _3157 = _168 & _3156;
    assign _3148 = ~ _733;
    assign _3844 = ~ _3843;
    assign _3840 = _2461 | f_eng_push;
    assign _3838 = _2422 | _2425;
    assign _3839 = _2390 | _3838;
    assign _3841 = _3839 | _3840;
    assign _3845 = _3841 & _3844;
    assign f_rx_push = _3845;
    assign _3149 = f_rx_push & _3148;
    assign _3846 = _3149 ^ _3157;
    assign _3852 = _3846 ? _3851 : _170;
    always @(posedge _397) begin
        if (_395)
            _3855 <= _1344;
        else
            _3855 <= _3852;
    end
    assign _170 = _3855;
    assign _733 = _170 == _732;
    assign _729 = f_rx_sr[0:0];
    assign _5110 = _724[7:1];
    assign _5111 = { vdd,
                     _5110 };
    assign _5108 = _5100[7:7];
    assign _5107 = _5100[6:6];
    assign _5106 = _5100[5:5];
    assign _5105 = _5100[4:4];
    assign _5104 = _5100[3:3];
    assign _5103 = _5100[2:2];
    assign _5102 = _5100[1:1];
    assign _5101 = _5100[0:0];
    assign _5109 = { _5101,
                     _5102,
                     _5103,
                     _5104,
                     _5105,
                     _5106,
                     _5107,
                     _5108 };
    assign _5093 = _374 + _3744;
    assign _5091 = _374 - _3744;
    assign _5094 = _3871 ? _5093 : _5091;
    assign _2392 = _374 == _732;
    assign _3870 = ~ _2392;
    assign _3867 = ~ _372;
    assign _172 = host_tx_push;
    assign _3868 = _172 & _3867;
    assign _2388 = _352 & _368;
    assign _2389 = ~ _2388;
    assign _2032 = ~ _1992;
    assign _2026 = g_bitpos_0 + _2335;
    assign _2021 = ~ _1961;
    assign g_tx_bit = _2011 & _2019;
    assign _2022 = g_tx_bit & _2021;
    assign _2023 = _2022 & g_data_left_0;
    assign _2024 = _1986 | _2023;
    assign _2027 = _2024 ? _2026 : g_bitpos_0;
    assign _2029 = _2027 == _1221;
    assign _2030 = ~ _2029;
    assign _1995 = _1994 & _368;
    assign _2031 = _1995 & _2030;
    assign _2033 = _2031 & _2032;
    always @(posedge _397) begin
        if (_395)
            _2036 <= _1213;
        else
            _2036 <= _2033;
    end
    assign _1991 = g_bitpos_0 == _2627;
    assign _1982 = g_cnt_0[5:0];
    assign _1983 = _1982 < _188;
    assign _1984 = ~ _1983;
    assign _1978 = g_cnt_0[15:6];
    assign _1980 = _1978 == _1225;
    assign _1981 = ~ _1980;
    assign _1985 = _1981 | _1984;
    assign _5080 = ~ _364;
    assign _5081 = _368 & _5080;
    assign _5082 = _5081 | _1997;
    assign _5085 = _5082 ? _1361 : _1362;
    assign _5073 = ~ _2019;
    assign _5074 = _2011 & _5073;
    assign _5075 = _756 | _5074;
    assign _5076 = _5075 | _5065;
    assign _5078 = _5076 ? _1362 : _5072;
    assign _5059 = g_run_0 + _2335;
    assign _5056 = g_run_0 + _2335;
    assign _5052 = vdd == g_last_0;
    assign _5050 = g_run_0 == _1221;
    assign _5051 = ~ _5050;
    assign _5053 = _5051 & _5052;
    assign _5057 = _5053 ? _5056 : _2335;
    assign _5048 = _344 == _1362;
    assign _5060 = _5048 ? _5059 : _5057;
    assign _5061 = _5060 == _180;
    assign _5042 = g_run_0 + _2335;
    assign _5038 = gnd == g_last_0;
    assign _5036 = g_run_0 == _1221;
    assign _5037 = ~ _5036;
    assign _5039 = _5037 & _5038;
    assign _5043 = _5039 ? _5042 : _2335;
    assign _5034 = _344 == _1362;
    assign _5045 = _5034 ? _1221 : _5043;
    assign _5046 = _5045 == _180;
    assign _5062 = _2087 ? _5061 : _5046;
    assign _5063 = _1956 & _5062;
    assign _5064 = ~ _5063;
    assign _5030 = g_left_0 == _3744;
    assign _5028 = g_left_0 == _1344;
    assign _5031 = _3797 ? _5030 : _5028;
    assign _5023 = g_cnt_0 + _5357;
    assign _5024 = _5023 == _1975;
    assign _5021 = g_cnt_0 == _1975;
    assign _5025 = _1977 ? _5024 : _5021;
    assign _5019 = ~ _2334;
    assign _5020 = _1953 & _5019;
    assign _5026 = _5020 & _5025;
    assign _5032 = _5026 & _5031;
    assign _5065 = _5032 & _5064;
    assign _5067 = _5065 ? _2736 : _5018;
    assign _5069 = _2334 ? _3360 : _5067;
    assign _5015 = _2019 ? _5013 : _2736;
    assign _5009 = _1796 & _1794;
    assign _5011 = _5009 ? _1362 : g_mode_0;
    assign _5013 = _1999 ? _1362 : _5011;
    assign _5016 = _2011 ? _5015 : _5013;
    assign _4091 = _2019 ? _4090 : _3858;
    assign _4092 = _2011 ? _4091 : _3858;
    assign _173 = _4092;
    always @(posedge _397) begin
        if (_395)
            _3858 <= _1213;
        else
            _3858 <= _173;
    end
    assign _4104 = ~ _4090;
    assign _4102 = ~ f_lane0_out;
    assign _4103 = _4090 ? f_lane0_out : _4102;
    always @* begin
        case (_362)
        0:
            _4105 <= _4090;
        1:
            _4105 <= _4103;
        2:
            _4105 <= _4104;
        default:
            _4105 <= _4090;
        endcase
    end
    assign _4106 = _2019 ? _4105 : _2584;
    assign _4107 = _2011 ? _4106 : f_lane0_out;
    assign _4099 = ~ _2010;
    assign _4096 = _362 == _1362;
    assign _4093 = ~ _368;
    assign _4094 = _1774 & _4093;
    assign _4097 = _4094 & _4096;
    assign _4098 = _4097 & _1952;
    assign _4100 = _4098 & _4099;
    assign _4108 = _4100 ? _3858 : _4107;
    assign _4110 = _2318 ? _2584 : _4108;
    assign _4112 = _1994 ? _2584 : _4110;
    assign _4114 = _2303 ? _2584 : _4112;
    assign _4116 = _2301 ? _2584 : _4114;
    assign _174 = _4116;
    always @(posedge _397) begin
        if (_395)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _174;
    end
    assign _2316 = _1787 == f_lane0_out;
    assign _2317 = ~ _2316;
    assign _1930 = _1924 == _1320;
    assign _1927 = _1845 == _1924;
    assign _1918 = _358[15:2];
    assign _1919 = { _3360,
                     _1918 };
    assign _1915 = _358[15:1];
    assign _1916 = { _1213,
                     _1915 };
    assign _1920 = _1916 + _1919;
    assign _1912 = _358[15:1];
    assign _1913 = { _1213,
                     _1912 };
    assign _1910 = _368 & _1798;
    assign _1921 = _1910 ? _1920 : _1913;
    always @(posedge _397) begin
        if (_395)
            _1924 <= _1320;
        else
            _1924 <= _1921;
    end
    assign _1925 = g_ph_0 == _1924;
    assign _1909 = ~ _1908;
    assign _1926 = _1909 & _1925;
    assign _1901 = ~ g_hoff_0;
    assign _1878 = _1875[17:0];
    assign _1874 = 19'b0000000000000000000;
    assign _1872 = _1812 + _1814;
    always @(posedge _397) begin
        if (_395)
            _1875 <= _1874;
        else
            _1875 <= _1872;
    end
    assign _1876 = _1875[18:18];
    assign _1877 = ~ _1876;
    assign _1879 = { _1877,
                     _1878 };
    assign _1870 = _1862[17:0];
    assign _1868 = _1862[18:18];
    assign _1869 = ~ _1868;
    assign _1871 = { _1869,
                     _1870 };
    assign _1880 = _1871 < _1879;
    assign _1865 = _1862[17:0];
    assign _1860 = ~ _1840;
    assign _1859 = ~ _1858;
    assign _1861 = _1859 & _1860;
    assign _1855 = { gnd,
                     g_ph_0 };
    assign _1848 = g_ph_0 == _1320;
    assign _1849 = { _1848,
                     _1848 };
    assign _1850 = { _1849,
                     _1849 };
    assign _1851 = { _1850,
                     _1850 };
    assign _1852 = { _1851,
                     _1851 };
    assign _1853 = { _1852,
                     _1848 };
    assign _1846 = { gnd,
                     _1845 };
    assign _1854 = _1846 | _1853;
    assign _1839 = ~ _1838;
    assign _5001 = ~ g_hoff_0;
    assign _4998 = _1796 & _1794;
    assign _4999 = _4998 & _1798;
    assign _5000 = _4999 ? _1838 : g_hoff_0;
    assign _1904 = _1888 < g_ph_0;
    assign _1905 = ~ _1904;
    assign _1845 = g_ph_0 - _5357;
    assign _4984 = g_ph_0 + _5357;
    assign _4985 = _1908 ? _4984 : g_ph_0;
    assign _4986 = _1902 ? _1845 : _4985;
    assign _4988 = _1801 ? _1320 : _4986;
    assign _4990 = _4988 + _5357;
    assign _4148 = _4144 == _1280;
    assign _4140 = { gnd,
                     _358 };
    always @(posedge _397) begin
        if (_395)
            _4143 <= _1280;
        else
            _4143 <= _4140;
    end
    assign _4135 = 17'b00000000000000001;
    assign _4134 = { gnd,
                     _358 };
    assign _4136 = _4134 - _4135;
    always @(posedge _397) begin
        if (_395)
            _4139 <= _1280;
        else
            _4139 <= _4136;
    end
    assign _176 = host_lane0_div_frac;
    assign _4152 = { gnd,
                     _176 };
    assign _4154 = _4153[7:0];
    assign _4155 = _4150 ? _4154 : _4125;
    assign _4156 = _4122 ? _4155 : _4125;
    assign _4158 = _2303 ? _1370 : _4156;
    assign _177 = _4158;
    always @(posedge _397) begin
        if (_395)
            _4125 <= _1370;
        else
            _4125 <= _177;
    end
    assign _4151 = { gnd,
                     _4125 };
    assign _4153 = _4151 + _4152;
    assign _4159 = _4153[8:8];
    assign _4160 = _4150 ? _4159 : g_extra;
    assign _4161 = _4122 ? _4160 : g_extra;
    assign _4163 = _2303 ? _1213 : _4161;
    assign _178 = _4163;
    always @(posedge _397) begin
        if (_395)
            g_extra <= _1213;
        else
            g_extra <= _178;
    end
    assign _4144 = g_extra ? _4143 : _4139;
    assign _4130 = { gnd,
                     g_ph_0 };
    assign _4145 = _4130 == _4144;
    assign _4128 = ~ _1908;
    assign _4127 = ~ _1902;
    assign _4129 = _4127 & _4128;
    assign _4146 = _4129 & _4145;
    assign _4149 = _1801 ? _4148 : _4146;
    assign _4126 = ~ _364;
    assign _4150 = _4126 & _4149;
    assign _4992 = _4150 ? _1320 : _4990;
    assign _4121 = ~ _364;
    assign _4981 = ~ _2061;
    assign _4974 = _2207 ? _2584 : _2202;
    assign _2557 = ~ _2556;
    assign _2550 = g_bitpos_0 == _1221;
    assign _180 = host_lane0_stuff_len;
    assign _4963 = g_run_0 + _2335;
    assign _4964 = _2087 ? _4963 : _1221;
    assign _4959 = g_run_0 + _2335;
    assign _4955 = _2087 == g_last_0;
    assign _4953 = g_run_0 == _1221;
    assign _4954 = ~ _4953;
    assign _4956 = _4954 & _4955;
    assign _4960 = _4956 ? _4959 : _2335;
    assign _4951 = _344 == _1362;
    assign _4965 = _4951 ? _4964 : _4960;
    assign _4966 = _2334 ? _4949 : _4965;
    assign _4945 = g_run_0 + _2335;
    assign _4946 = _4090 ? _4945 : _1221;
    assign _4941 = g_run_0 + _2335;
    assign _4937 = _4090 == g_last_0;
    assign _4935 = g_run_0 == _1221;
    assign _4936 = ~ _4935;
    assign _4938 = _4936 & _4937;
    assign _4942 = _4938 ? _4941 : _2335;
    assign _4933 = _344 == _1362;
    assign _4947 = _4933 ? _4946 : _4942;
    assign _4179 = _4178 ? _4176 : g_lim;
    assign _4180 = g_len_cap ? _4179 : g_lim;
    assign _181 = _4180;
    always @(posedge _397) begin
        if (_395)
            g_lim <= _1370;
        else
            g_lim <= _181;
    end
    assign _1974 = { _1370,
                     g_lim };
    assign _183 = host_lane0_frame_bits;
    assign _3775 = g_sr[14:0];
    assign _3776 = { _3775,
                     _2087 };
    assign _4181 = _1962 ? _3776 : g_sr;
    assign _4182 = _2334 ? g_sr : _4181;
    assign _4183 = _1953 ? _4182 : g_sr;
    assign _4185 = _2303 ? _1320 : _4183;
    assign _184 = _4185;
    always @(posedge _397) begin
        if (_395)
            g_sr <= _1320;
        else
            g_sr <= _184;
    end
    assign _4171 = g_sr[3:0];
    assign _186 = host_lane0_len_max;
    assign _4172 = _186 < _4171;
    assign _4173 = _4172 ? _186 : _4171;
    assign _4175 = { _1213,
                     _4173,
                     _1221 };
    assign _188 = host_lane0_skip;
    assign _4169 = { _3360,
                     _188 };
    assign _4176 = _4169 + _4175;
    assign _4177 = { _1370,
                     _4176 };
    assign _4178 = _4177 < _183;
    assign _4206 = _4178 ? _2584 : g_len_known;
    assign _4192 = g_cnt_0[5:0];
    assign _4193 = _4192 == _328;
    assign _4188 = g_cnt_0[15:6];
    assign _4190 = _4188 == _1225;
    assign _4186 = ~ _330;
    assign _190 = host_lane0_len_en;
    assign _4187 = _190 & _4186;
    assign _4191 = _4187 & _4190;
    assign _4194 = _4191 & _4193;
    assign _4196 = _4194 ? _2584 : g_len_cap;
    assign _4197 = _1977 ? _4196 : g_len_cap;
    assign _4198 = _1962 ? _4197 : g_len_cap;
    assign _4199 = _2334 ? g_len_cap : _4198;
    assign _4200 = _1953 ? _4199 : g_len_cap;
    assign _4202 = g_len_cap ? _1213 : _4200;
    assign _4204 = _2303 ? _1213 : _4202;
    assign _191 = _4204;
    always @(posedge _397) begin
        if (_395)
            g_len_cap <= _1213;
        else
            g_len_cap <= _191;
    end
    assign _4207 = g_len_cap ? _4206 : g_len_known;
    assign _4209 = _2303 ? _1213 : _4207;
    assign _192 = _4209;
    always @(posedge _397) begin
        if (_395)
            g_len_known <= _1213;
        else
            g_len_known <= _192;
    end
    assign _1975 = g_len_known ? _1974 : _183;
    assign _4925 = g_cnt_0 + _5357;
    assign _4926 = _1977 ? _4925 : _4923;
    assign _4927 = _1962 ? _4926 : _4923;
    assign _4900 = _2334 ? _4899 : _2087;
    assign _4087 = _4079[7:7];
    assign _4086 = _4079[6:6];
    assign _4085 = _4079[5:5];
    assign _4084 = _4079[4:4];
    assign _4083 = _4079[3:3];
    assign _4082 = _4079[2:2];
    assign _4081 = _4079[1:1];
    assign _4077 = _4069[7:7];
    assign _4076 = _4069[6:6];
    assign _4075 = _4069[5:5];
    assign _4074 = _4069[4:4];
    assign _4073 = _4069[3:3];
    assign _4072 = _4069[2:2];
    assign _4071 = _4069[1:1];
    assign _4213 = _2207 ? _2297 : _4212;
    assign _193 = _4213;
    always @(posedge _397) begin
        if (_395)
            _4212 <= _1370;
        else
            _4212 <= _193;
    end
    assign _194 = _4212;
    assign _4062 = _3874 == _3352;
    assign _4063 = _3871 & _4062;
    always @(posedge _397) begin
        if (_395)
            _4064 <= _1370;
        else
            if (_4063)
                _4064 <= _3864;
    end
    assign _4056 = _3874 == _3346;
    assign _4057 = _3871 & _4056;
    always @(posedge _397) begin
        if (_395)
            _4058 <= _1370;
        else
            if (_4057)
                _4058 <= _3864;
    end
    assign _4050 = _3874 == _3340;
    assign _4051 = _3871 & _4050;
    always @(posedge _397) begin
        if (_395)
            _4052 <= _1370;
        else
            if (_4051)
                _4052 <= _3864;
    end
    assign _4044 = _3874 == _3334;
    assign _4045 = _3871 & _4044;
    always @(posedge _397) begin
        if (_395)
            _4046 <= _1370;
        else
            if (_4045)
                _4046 <= _3864;
    end
    assign _4038 = _3874 == _3328;
    assign _4039 = _3871 & _4038;
    always @(posedge _397) begin
        if (_395)
            _4040 <= _1370;
        else
            if (_4039)
                _4040 <= _3864;
    end
    assign _4032 = _3874 == _3322;
    assign _4033 = _3871 & _4032;
    always @(posedge _397) begin
        if (_395)
            _4034 <= _1370;
        else
            if (_4033)
                _4034 <= _3864;
    end
    assign _4026 = _3874 == _3316;
    assign _4027 = _3871 & _4026;
    always @(posedge _397) begin
        if (_395)
            _4028 <= _1370;
        else
            if (_4027)
                _4028 <= _3864;
    end
    assign _4020 = _3874 == _3310;
    assign _4021 = _3871 & _4020;
    always @(posedge _397) begin
        if (_395)
            _4022 <= _1370;
        else
            if (_4021)
                _4022 <= _3864;
    end
    assign _4014 = _3874 == _3304;
    assign _4015 = _3871 & _4014;
    always @(posedge _397) begin
        if (_395)
            _4016 <= _1370;
        else
            if (_4015)
                _4016 <= _3864;
    end
    assign _4008 = _3874 == _3298;
    assign _4009 = _3871 & _4008;
    always @(posedge _397) begin
        if (_395)
            _4010 <= _1370;
        else
            if (_4009)
                _4010 <= _3864;
    end
    assign _4002 = _3874 == _3292;
    assign _4003 = _3871 & _4002;
    always @(posedge _397) begin
        if (_395)
            _4004 <= _1370;
        else
            if (_4003)
                _4004 <= _3864;
    end
    assign _3996 = _3874 == _3286;
    assign _3997 = _3871 & _3996;
    always @(posedge _397) begin
        if (_395)
            _3998 <= _1370;
        else
            if (_3997)
                _3998 <= _3864;
    end
    assign _3990 = _3874 == _3280;
    assign _3991 = _3871 & _3990;
    always @(posedge _397) begin
        if (_395)
            _3992 <= _1370;
        else
            if (_3991)
                _3992 <= _3864;
    end
    assign _3984 = _3874 == _3274;
    assign _3985 = _3871 & _3984;
    always @(posedge _397) begin
        if (_395)
            _3986 <= _1370;
        else
            if (_3985)
                _3986 <= _3864;
    end
    assign _3978 = _3874 == _3268;
    assign _3979 = _3871 & _3978;
    always @(posedge _397) begin
        if (_395)
            _3980 <= _1370;
        else
            if (_3979)
                _3980 <= _3864;
    end
    assign _3972 = _3874 == _3262;
    assign _3973 = _3871 & _3972;
    always @(posedge _397) begin
        if (_395)
            _3974 <= _1370;
        else
            if (_3973)
                _3974 <= _3864;
    end
    assign _3966 = _3874 == _3256;
    assign _3967 = _3871 & _3966;
    always @(posedge _397) begin
        if (_395)
            _3968 <= _1370;
        else
            if (_3967)
                _3968 <= _3864;
    end
    assign _3960 = _3874 == _3250;
    assign _3961 = _3871 & _3960;
    always @(posedge _397) begin
        if (_395)
            _3962 <= _1370;
        else
            if (_3961)
                _3962 <= _3864;
    end
    assign _3954 = _3874 == _3244;
    assign _3955 = _3871 & _3954;
    always @(posedge _397) begin
        if (_395)
            _3956 <= _1370;
        else
            if (_3955)
                _3956 <= _3864;
    end
    assign _3948 = _3874 == _3238;
    assign _3949 = _3871 & _3948;
    always @(posedge _397) begin
        if (_395)
            _3950 <= _1370;
        else
            if (_3949)
                _3950 <= _3864;
    end
    assign _3942 = _3874 == _3232;
    assign _3943 = _3871 & _3942;
    always @(posedge _397) begin
        if (_395)
            _3944 <= _1370;
        else
            if (_3943)
                _3944 <= _3864;
    end
    assign _3936 = _3874 == _3226;
    assign _3937 = _3871 & _3936;
    always @(posedge _397) begin
        if (_395)
            _3938 <= _1370;
        else
            if (_3937)
                _3938 <= _3864;
    end
    assign _3930 = _3874 == _3220;
    assign _3931 = _3871 & _3930;
    always @(posedge _397) begin
        if (_395)
            _3932 <= _1370;
        else
            if (_3931)
                _3932 <= _3864;
    end
    assign _3924 = _3874 == _3214;
    assign _3925 = _3871 & _3924;
    always @(posedge _397) begin
        if (_395)
            _3926 <= _1370;
        else
            if (_3925)
                _3926 <= _3864;
    end
    assign _3918 = _3874 == _3208;
    assign _3919 = _3871 & _3918;
    always @(posedge _397) begin
        if (_395)
            _3920 <= _1370;
        else
            if (_3919)
                _3920 <= _3864;
    end
    assign _3912 = _3874 == _3202;
    assign _3913 = _3871 & _3912;
    always @(posedge _397) begin
        if (_395)
            _3914 <= _1370;
        else
            if (_3913)
                _3914 <= _3864;
    end
    assign _3906 = _3874 == _3196;
    assign _3907 = _3871 & _3906;
    always @(posedge _397) begin
        if (_395)
            _3908 <= _1370;
        else
            if (_3907)
                _3908 <= _3864;
    end
    assign _3900 = _3874 == _3190;
    assign _3901 = _3871 & _3900;
    always @(posedge _397) begin
        if (_395)
            _3902 <= _1370;
        else
            if (_3901)
                _3902 <= _3864;
    end
    assign _3894 = _3874 == _3184;
    assign _3895 = _3871 & _3894;
    always @(posedge _397) begin
        if (_395)
            _3896 <= _1370;
        else
            if (_3895)
                _3896 <= _3864;
    end
    assign _3888 = _3874 == _3178;
    assign _3889 = _3871 & _3888;
    always @(posedge _397) begin
        if (_395)
            _3890 <= _1370;
        else
            if (_3889)
                _3890 <= _3864;
    end
    assign _3882 = _3874 == _2749;
    assign _3883 = _3871 & _3882;
    always @(posedge _397) begin
        if (_395)
            _3884 <= _1370;
        else
            if (_3883)
                _3884 <= _3864;
    end
    assign _4215 = _3874 + _2749;
    assign _4216 = _3871 ? _4215 : _3874;
    assign _195 = _4216;
    always @(posedge _397) begin
        if (_395)
            _3874 <= _2747;
        else
            _3874 <= _195;
    end
    assign _3876 = _3874 == _2747;
    assign _3877 = _3871 & _3876;
    assign f_pkt_pd0 = _1992 ? _2091 : g_byte_0;
    assign _4224 = _4223 ? f_pkt_pd1 : _4221;
    assign _4222 = _4218 ? f_pkt_pd1 : _4221;
    assign _4225 = _2429 ? _4224 : _4222;
    assign _196 = _4225;
    always @(posedge _397) begin
        if (_395)
            _4221 <= _1370;
        else
            _4221 <= _196;
    end
    assign f_pkt_pd1 = _1655 ? _1770 : g_byte;
    assign _4266 = _2422 ? _4221 : f_pkt_pd1;
    assign _4233 = _4232 ? f_rx_sr : _4230;
    assign _4231 = _4227 ? f_rx_sr : _4230;
    assign _4234 = _2485 ? _4233 : _4231;
    assign _197 = _4234;
    always @(posedge _397) begin
        if (_395)
            _4230 <= _1370;
        else
            _4230 <= _197;
    end
    assign _4251 = f_rx_sr[6:0];
    assign _4252 = { _4251,
                     _4248 };
    assign _4249 = f_rx_sr[7:1];
    assign _4247 = _442[7:7];
    assign _4246 = _442[6:6];
    assign _4245 = _442[5:5];
    assign _4244 = _442[4:4];
    assign _4243 = _442[3:3];
    assign _4242 = _442[2:2];
    assign _4241 = _442[1:1];
    assign _4240 = _442[0:0];
    assign _4238 = _858[102:100];
    assign _4237 = _852[102:100];
    assign _4236 = _846[102:100];
    assign _4235 = _435[102:100];
    always @* begin
        case (f_winner)
        0:
            _4239 <= _4235;
        1:
            _4239 <= _4236;
        2:
            _4239 <= _4237;
        default:
            _4239 <= _4238;
        endcase
    end
    always @* begin
        case (_4239)
        0:
            _4248 <= _4240;
        1:
            _4248 <= _4241;
        2:
            _4248 <= _4242;
        3:
            _4248 <= _4243;
        4:
            _4248 <= _4244;
        5:
            _4248 <= _4245;
        6:
            _4248 <= _4246;
        default:
            _4248 <= _4247;
        endcase
    end
    assign _4250 = { _4248,
                     _4249 };
    always @* begin
        case (_2472)
        0:
            _4253 <= f_rx_sr;
        1:
            _4253 <= _4250;
        2:
            _4253 <= _4252;
        default:
            _4253 <= f_rx_sr;
        endcase
    end
    assign _4254 = _2465 ? _4253 : f_rx_sr;
    assign _198 = _4254;
    always @(posedge _397) begin
        if (_395)
            f_rx_sr <= _1370;
        else
            f_rx_sr <= _198;
    end
    assign _4232 = _2461 & f_eng_push;
    assign _4258 = _4232 ? _2461 : _1213;
    assign _4226 = ~ _2461;
    assign _4227 = _4226 & f_eng_push;
    assign _4256 = _4227 ? _2584 : _2461;
    assign _2469 = _858[97:96];
    assign _2468 = _852[97:96];
    assign _2467 = _846[97:96];
    assign _2466 = _435[97:96];
    always @* begin
        case (f_winner)
        0:
            _2470 <= _2466;
        1:
            _2470 <= _2467;
        2:
            _2470 <= _2468;
        default:
            _2470 <= _2469;
        endcase
    end
    assign _2472 = _2464 ? _3360 : _2470;
    assign _2474 = _2472 == _2736;
    assign _2475 = _2465 & _2474;
    always @(posedge _397) begin
        if (_395)
            f_eng_push <= _1213;
        else
            f_eng_push <= _2475;
    end
    assign _2484 = _2461 | f_eng_push;
    assign _2481 = _2422 | _2425;
    assign _2482 = ~ _2481;
    assign _2480 = ~ _2390;
    assign _2483 = _2480 & _2482;
    assign _2485 = _2483 & _2484;
    assign _4259 = _2485 ? _4258 : _4256;
    assign _199 = _4259;
    always @(posedge _397) begin
        if (_395)
            _2461 <= _1213;
        else
            _2461 <= _199;
    end
    assign _4265 = _2461 ? _4230 : f_rx_sr;
    assign _4223 = _2422 & _2425;
    assign _4263 = _4223 ? _2422 : _1213;
    assign _2423 = _302 & _314;
    assign _2424 = ~ _2423;
    assign _2425 = _1700 & _2424;
    assign _4217 = ~ _2422;
    assign _4218 = _4217 & _2425;
    assign _4261 = _4218 ? _2584 : _2422;
    assign _4264 = _2429 ? _4263 : _4261;
    assign _200 = _4264;
    always @(posedge _397) begin
        if (_395)
            _2422 <= _1213;
        else
            _2422 <= _200;
    end
    assign _2428 = _2422 | _2425;
    assign _2427 = ~ _2390;
    assign _2429 = _2427 & _2428;
    assign _4267 = _2429 ? _4266 : _4265;
    assign _4268 = _2390 ? f_pkt_pd0 : _4267;
    assign _201 = _4268;
    assign _202 = _201;
    assign _204 = host_tx_data;
    assign _3864 = _373 ? _202 : _204;
    always @(posedge _397) begin
        if (_395)
            _3878 <= _1370;
        else
            if (_3877)
                _3878 <= _3864;
    end
    assign _4810 = _3863 + _2749;
    assign _4807 = ~ _731;
    assign _2575 = ~ _314;
    assign _2576 = _302 & _2575;
    assign _2577 = ~ _2576;
    assign _2573 = ~ _2572;
    assign _1664 = ~ _314;
    assign _4796 = ~ _312;
    assign _4797 = _314 & _4796;
    assign _4798 = _4797 | _1660;
    assign _4801 = _4798 ? _1361 : _1362;
    assign _4789 = ~ _1682;
    assign _4790 = _1674 & _4789;
    assign _4791 = _770 | _4790;
    assign _4792 = _4791 | _4781;
    assign _4794 = _4792 ? _1362 : _4788;
    assign _4775 = g_run + _2335;
    assign _4772 = g_run + _2335;
    assign _4768 = vdd == g_last;
    assign _4766 = g_run == _1221;
    assign _4767 = ~ _4766;
    assign _4769 = _4767 & _4768;
    assign _4773 = _4769 ? _4772 : _2335;
    assign _4764 = _279 == _1362;
    assign _4776 = _4764 ? _4775 : _4773;
    assign _4777 = _4776 == _218;
    assign _4758 = g_run + _2335;
    assign _4754 = gnd == g_last;
    assign _4752 = g_run == _1221;
    assign _4753 = ~ _4752;
    assign _4755 = _4753 & _4754;
    assign _4759 = _4755 ? _4758 : _2335;
    assign _4750 = _279 == _1362;
    assign _4761 = _4750 ? _1221 : _4759;
    assign _4762 = _4761 == _218;
    assign _4778 = _1766 ? _4777 : _4762;
    assign _4779 = _1619 & _4778;
    assign _4780 = ~ _4779;
    assign _4746 = g_left == _3744;
    assign _4744 = g_left == _1344;
    assign _4747 = _3721 ? _4746 : _4744;
    assign _4739 = g_cnt + _5357;
    assign _4740 = _4739 == _1638;
    assign _4737 = g_cnt == _1638;
    assign _4741 = _1640 ? _4740 : _4737;
    assign _4735 = ~ _2377;
    assign _4736 = _1616 & _4735;
    assign _4742 = _4736 & _4741;
    assign _4748 = _4742 & _4747;
    assign _4781 = _4748 & _4780;
    assign _4783 = _4781 ? _2736 : _4734;
    assign _4785 = _2377 ? _3360 : _4783;
    assign _4731 = _1682 ? _4729 : _2736;
    assign _4725 = _1456 & _1454;
    assign _4727 = _4725 ? _1362 : g_mode;
    assign _4729 = _1662 ? _1362 : _4727;
    assign _4732 = _1674 ? _4731 : _4729;
    assign _4299 = _1682 ? _4298 : _4271;
    assign _4300 = _1674 ? _4299 : _4271;
    assign _205 = _4300;
    always @(posedge _397) begin
        if (_395)
            _4271 <= _1213;
        else
            _4271 <= _205;
    end
    assign _4312 = ~ _4298;
    assign _4310 = ~ f_lane1_out;
    assign _4311 = _4298 ? f_lane1_out : _4310;
    always @* begin
        case (_308)
        0:
            _4313 <= _4298;
        1:
            _4313 <= _4311;
        2:
            _4313 <= _4312;
        default:
            _4313 <= _4298;
        endcase
    end
    assign _4314 = _1682 ? _4313 : _2584;
    assign _4315 = _1674 ? _4314 : f_lane1_out;
    assign _1670 = g_ph == _1320;
    assign _1667 = ~ _1571;
    assign _1666 = ~ _1565;
    assign _1668 = _1666 & _1667;
    assign _1671 = _1668 & _1670;
    assign _1672 = _1461 ? vdd : _1671;
    assign _1673 = _312 ? _1614 : _1672;
    assign _4307 = ~ _1673;
    assign _4304 = _308 == _1362;
    assign _4301 = ~ _314;
    assign _4302 = _1434 & _4301;
    assign _4305 = _4302 & _4304;
    assign _4306 = _4305 & _1615;
    assign _4308 = _4306 & _4307;
    assign _4316 = _4308 ? _4271 : _4315;
    assign _4318 = _2361 ? _2584 : _4316;
    assign _4320 = _1657 ? _2584 : _4318;
    assign _4322 = _2346 ? _2584 : _4320;
    assign _4324 = _2344 ? _2584 : _4322;
    assign _206 = _4324;
    always @(posedge _397) begin
        if (_395)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _206;
    end
    assign _2359 = _1447 == f_lane1_out;
    assign _2360 = ~ _2359;
    assign _2353 = _308 == _1362;
    assign _2354 = ~ _2353;
    assign _2350 = ~ _312;
    assign _208 = host_lane1_readback;
    assign _2347 = ~ _314;
    assign _2348 = _1434 & _2347;
    assign _2349 = _2348 & _208;
    assign _2351 = _2349 & _2350;
    assign _2355 = _2351 & _2354;
    assign _2356 = _2355 & _1615;
    assign _2361 = _2356 & _2360;
    assign _4734 = _2361 ? _3360 : _4732;
    assign _1612 = ~ _1606;
    assign _1613 = _1609 & _1612;
    always @(posedge _397) begin
        if (_395)
            _1609 <= _1213;
        else
            _1609 <= _1606;
    end
    assign _1610 = ~ _1609;
    assign _1602 = _439[7:7];
    assign _1601 = _439[6:6];
    assign _1600 = _439[5:5];
    assign _1599 = _439[4:4];
    assign _1598 = _439[3:3];
    assign _1597 = _439[2:2];
    assign _1596 = _439[1:1];
    assign _1595 = _439[0:0];
    assign _210 = host_lane1_clk_pin;
    always @* begin
        case (_210)
        0:
            _1603 <= _1595;
        1:
            _1603 <= _1596;
        2:
            _1603 <= _1597;
        3:
            _1603 <= _1598;
        4:
            _1603 <= _1599;
        5:
            _1603 <= _1600;
        6:
            _1603 <= _1601;
        default:
            _1603 <= _1602;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1606 <= _1213;
        else
            _1606 <= _1603;
    end
    assign _1611 = _1606 & _1610;
    assign _212 = host_lane1_clk_edge;
    assign _1614 = _212 ? _1613 : _1611;
    assign _1593 = _1587 == _1320;
    assign _1590 = _1508 == _1587;
    assign _1581 = _306[15:2];
    assign _1582 = { _3360,
                     _1581 };
    assign _1578 = _306[15:1];
    assign _1579 = { _1213,
                     _1578 };
    assign _1583 = _1579 + _1582;
    assign _1575 = _306[15:1];
    assign _1576 = { _1213,
                     _1575 };
    assign _1573 = _314 & _1458;
    assign _1584 = _1573 ? _1583 : _1576;
    always @(posedge _397) begin
        if (_395)
            _1587 <= _1320;
        else
            _1587 <= _1584;
    end
    assign _1588 = g_ph == _1587;
    assign _1572 = ~ _1571;
    assign _1589 = _1572 & _1588;
    assign _1564 = ~ g_hoff;
    assign _1541 = _1538[17:0];
    assign _1535 = _1472 + _1474;
    always @(posedge _397) begin
        if (_395)
            _1538 <= _1874;
        else
            _1538 <= _1535;
    end
    assign _1539 = _1538[18:18];
    assign _1540 = ~ _1539;
    assign _1542 = { _1540,
                     _1541 };
    assign _1533 = _1525[17:0];
    assign _1531 = _1525[18:18];
    assign _1532 = ~ _1531;
    assign _1534 = { _1532,
                     _1533 };
    assign _1543 = _1534 < _1542;
    assign _1528 = _1525[17:0];
    assign _1523 = ~ _1503;
    assign _1522 = ~ _1521;
    assign _1524 = _1522 & _1523;
    assign _1518 = { gnd,
                     g_ph };
    assign _1511 = g_ph == _1320;
    assign _1512 = { _1511,
                     _1511 };
    assign _1513 = { _1512,
                     _1512 };
    assign _1514 = { _1513,
                     _1513 };
    assign _1515 = { _1514,
                     _1514 };
    assign _1516 = { _1515,
                     _1511 };
    assign _1509 = { gnd,
                     _1508 };
    assign _1517 = _1509 | _1516;
    assign _1502 = ~ _1501;
    assign _4721 = ~ g_hoff;
    assign _4718 = _1456 & _1454;
    assign _4719 = _4718 & _1458;
    assign _4720 = _4719 ? _1501 : g_hoff;
    assign _1567 = _1551 < g_ph;
    assign _1568 = ~ _1567;
    assign _1508 = g_ph - _5357;
    assign _4704 = g_ph + _5357;
    assign _4705 = _1571 ? _4704 : g_ph;
    assign _4706 = _1565 ? _1508 : _4705;
    assign _4708 = _1461 ? _1320 : _4706;
    assign _4710 = _4708 + _5357;
    assign _4356 = _4352 == _1280;
    assign _4348 = { gnd,
                     _306 };
    always @(posedge _397) begin
        if (_395)
            _4351 <= _1280;
        else
            _4351 <= _4348;
    end
    assign _4342 = { gnd,
                     _306 };
    assign _4344 = _4342 - _4135;
    always @(posedge _397) begin
        if (_395)
            _4347 <= _1280;
        else
            _4347 <= _4344;
    end
    assign _214 = host_lane1_div_frac;
    assign _4360 = { gnd,
                     _214 };
    assign _4362 = _4361[7:0];
    assign _4363 = _4358 ? _4362 : _4333;
    assign _4364 = _4330 ? _4363 : _4333;
    assign _4366 = _2346 ? _1370 : _4364;
    assign _215 = _4366;
    always @(posedge _397) begin
        if (_395)
            _4333 <= _1370;
        else
            _4333 <= _215;
    end
    assign _4359 = { gnd,
                     _4333 };
    assign _4361 = _4359 + _4360;
    assign _4367 = _4361[8:8];
    assign _4368 = _4358 ? _4367 : g_extra_0;
    assign _4369 = _4330 ? _4368 : g_extra_0;
    assign _4371 = _2346 ? _1213 : _4369;
    assign _216 = _4371;
    always @(posedge _397) begin
        if (_395)
            g_extra_0 <= _1213;
        else
            g_extra_0 <= _216;
    end
    assign _4352 = g_extra_0 ? _4351 : _4347;
    assign _4338 = { gnd,
                     g_ph };
    assign _4353 = _4338 == _4352;
    assign _1570 = _1545 & _1569;
    assign _1571 = _1570 & g_hoff;
    assign _4336 = ~ _1571;
    assign _4335 = ~ _1565;
    assign _4337 = _4335 & _4336;
    assign _4354 = _4337 & _4353;
    assign _4357 = _1461 ? _4356 : _4354;
    assign _4334 = ~ _312;
    assign _4358 = _4334 & _4357;
    assign _4712 = _4358 ? _1320 : _4710;
    assign _4329 = ~ _312;
    assign _4701 = ~ _1740;
    assign _2239 = f_pkt_tx_req1 | _2238;
    assign _2215 = f_pkt_tx_req0 | _2212;
    assign _2216 = ~ _2215;
    assign _4681 = f_pkt_gh & _4424;
    assign _4628 = f_pkt_wr1 ? _1213 : f_pkt_wv1;
    assign _1724 = _1722 == _1361;
    assign f_pkt_wr1 = f_rmw_go & _1724;
    assign _1706 = ~ f_pkt_wv1;
    assign _1726 = _1706 | f_pkt_wr1;
    assign _1701 = _302 & _314;
    assign _1695 = ~ _1655;
    assign _1689 = g_bitpos + _2335;
    assign _1684 = ~ _1624;
    assign g_tx_bit_0 = _1674 & _1682;
    assign _1685 = g_tx_bit_0 & _1684;
    assign _1686 = _1685 & g_data_left;
    assign _1687 = _1649 | _1686;
    assign _1690 = _1687 ? _1689 : g_bitpos;
    assign _1692 = _1690 == _1221;
    assign _1693 = ~ _1692;
    assign _1658 = _1657 & _314;
    assign _1694 = _1658 & _1693;
    assign _1696 = _1694 & _1695;
    always @(posedge _397) begin
        if (_395)
            _1699 <= _1213;
        else
            _1699 <= _1696;
    end
    assign _1654 = g_bitpos == _2627;
    assign _1645 = g_cnt[5:0];
    assign _1646 = _1645 < _226;
    assign _1647 = ~ _1646;
    assign _1641 = g_cnt[15:6];
    assign _1643 = _1641 == _1225;
    assign _1644 = ~ _1643;
    assign _1648 = _1644 | _1647;
    assign _218 = host_lane1_stuff_len;
    assign _4620 = g_run + _2335;
    assign _4621 = _1766 ? _4620 : _1221;
    assign _4616 = g_run + _2335;
    assign _4612 = _1766 == g_last;
    assign _4610 = g_run == _1221;
    assign _4611 = ~ _4610;
    assign _4613 = _4611 & _4612;
    assign _4617 = _4613 ? _4616 : _2335;
    assign _4608 = _279 == _1362;
    assign _4622 = _4608 ? _4621 : _4617;
    assign _4623 = _2377 ? _4606 : _4622;
    assign _4602 = g_run + _2335;
    assign _4603 = _4298 ? _4602 : _1221;
    assign _4598 = g_run + _2335;
    assign _4594 = _4298 == g_last;
    assign _4592 = g_run == _1221;
    assign _4593 = ~ _4592;
    assign _4595 = _4593 & _4594;
    assign _4599 = _4595 ? _4598 : _2335;
    assign _4590 = _279 == _1362;
    assign _4604 = _4590 ? _4603 : _4599;
    assign _4387 = _4386 ? _4384 : g_lim_0;
    assign _4388 = g_len_cap_0 ? _4387 : g_lim_0;
    assign _219 = _4388;
    always @(posedge _397) begin
        if (_395)
            g_lim_0 <= _1370;
        else
            g_lim_0 <= _219;
    end
    assign _1637 = { _1370,
                     g_lim_0 };
    assign _221 = host_lane1_frame_bits;
    assign _3699 = g_sr_0[14:0];
    assign _3700 = { _3699,
                     _1766 };
    assign _4389 = _1625 ? _3700 : g_sr_0;
    assign _4390 = _2377 ? g_sr_0 : _4389;
    assign _4391 = _1616 ? _4390 : g_sr_0;
    assign _4393 = _2346 ? _1320 : _4391;
    assign _222 = _4393;
    always @(posedge _397) begin
        if (_395)
            g_sr_0 <= _1320;
        else
            g_sr_0 <= _222;
    end
    assign _4379 = g_sr_0[3:0];
    assign _224 = host_lane1_len_max;
    assign _4380 = _224 < _4379;
    assign _4381 = _4380 ? _224 : _4379;
    assign _4383 = { _1213,
                     _4381,
                     _1221 };
    assign _226 = host_lane1_skip;
    assign _4377 = { _3360,
                     _226 };
    assign _4384 = _4377 + _4383;
    assign _4385 = { _1370,
                     _4384 };
    assign _4386 = _4385 < _221;
    assign _4414 = _4386 ? _2584 : g_len_known_0;
    assign _4400 = g_cnt[5:0];
    assign _4401 = _4400 == _263;
    assign _4396 = g_cnt[15:6];
    assign _4398 = _4396 == _1225;
    assign _4394 = ~ _265;
    assign _228 = host_lane1_len_en;
    assign _4395 = _228 & _4394;
    assign _4399 = _4395 & _4398;
    assign _4402 = _4399 & _4401;
    assign _4404 = _4402 ? _2584 : g_len_cap_0;
    assign _4405 = _1640 ? _4404 : g_len_cap_0;
    assign _4406 = _1625 ? _4405 : g_len_cap_0;
    assign _4407 = _2377 ? g_len_cap_0 : _4406;
    assign _4408 = _1616 ? _4407 : g_len_cap_0;
    assign _4410 = g_len_cap_0 ? _1213 : _4408;
    assign _4412 = _2346 ? _1213 : _4410;
    assign _229 = _4412;
    always @(posedge _397) begin
        if (_395)
            g_len_cap_0 <= _1213;
        else
            g_len_cap_0 <= _229;
    end
    assign _4415 = g_len_cap_0 ? _4414 : g_len_known_0;
    assign _4417 = _2346 ? _1213 : _4415;
    assign _230 = _4417;
    always @(posedge _397) begin
        if (_395)
            g_len_known_0 <= _1213;
        else
            g_len_known_0 <= _230;
    end
    assign _1638 = g_len_known_0 ? _1637 : _221;
    assign _4582 = g_cnt + _5357;
    assign _4583 = _1640 ? _4582 : _4580;
    assign _4584 = _1625 ? _4583 : _4580;
    assign _4557 = _2377 ? _4556 : _1766;
    assign _4295 = _4287[7:7];
    assign _4294 = _4287[6:6];
    assign _4293 = _4287[5:5];
    assign _4292 = _4287[4:4];
    assign _4291 = _4287[3:3];
    assign _4290 = _4287[2:2];
    assign _4289 = _4287[1:1];
    assign _4285 = _4277[7:7];
    assign _4284 = _4277[6:6];
    assign _4283 = _4277[5:5];
    assign _4282 = _4277[4:4];
    assign _4281 = _4277[3:3];
    assign _4280 = _4277[2:2];
    assign _4279 = _4277[1:1];
    assign _2296 = _389[127:120];
    assign _2295 = _389[119:112];
    assign _2294 = _389[111:104];
    assign _2293 = _389[103:96];
    assign _2292 = _389[95:88];
    assign _2291 = _389[87:80];
    assign _2290 = _389[79:72];
    assign _2289 = _389[71:64];
    assign _2288 = _389[63:56];
    assign _2287 = _389[55:48];
    assign _2286 = _389[47:40];
    assign _2285 = _389[39:32];
    assign _2284 = _389[31:24];
    assign _2283 = _389[23:16];
    assign _2282 = _389[15:8];
    assign _2281 = _389[7:0];
    always @* begin
        case (_1722)
        0:
            _2103 <= f_pkt_wa0;
        1:
            _2103 <= f_pkt_wa1;
        2:
            _2103 <= _2102;
        default:
            _2103 <= _2102;
        endcase
    end
    assign _2257 = f_pkt_addr0[11:0];
    assign _4418 = f_pkt_addr0[11:0];
    assign _4419 = f_pkt_acc0 ? _4418 : f_pkt_wa0;
    assign _231 = _4419;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wa0 <= _1377;
        else
            f_pkt_wa0 <= _231;
    end
    assign _2258 = f_pkt_tx_req0 ? _2257 : f_pkt_wa0;
    assign _2254 = f_pkt_addr1[11:0];
    assign _4420 = f_pkt_addr1[11:0];
    assign _4421 = f_pkt_acc1 ? _4420 : f_pkt_wa1;
    assign _232 = _4421;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wa1 <= _1377;
        else
            f_pkt_wa1 <= _232;
    end
    assign _2255 = f_pkt_tx_req1 ? _2254 : f_pkt_wa1;
    assign _1427 = ~ f_sweeping;
    assign _234 = host_pkt_addr;
    assign _1415 = { gnd,
                     _234 };
    assign _1421 = _1415 < _1420;
    assign _1422 = _237 & _1421;
    assign _4425 = ~ _4424;
    assign _4426 = f_pkt_gh & _4425;
    assign _235 = _4426;
    always @(posedge _397) begin
        if (_395)
            _2274 <= _1213;
        else
            _2274 <= _235;
    end
    assign _4453 = _1722 == _1362;
    assign _4454 = f_rmw_go & _4453;
    assign _237 = host_pkt_we;
    assign _4427 = _1428 ? _237 : _4424;
    assign _238 = _4427;
    always @(posedge _397) begin
        if (_395)
            _4424 <= _1213;
        else
            _4424 <= _238;
    end
    assign _4450 = ~ _4424;
    assign _1738 = f_pkt_addr1 < _1420;
    assign _1739 = ~ _1738;
    assign _1733 = { gnd,
                     _1730 };
    assign _240 = host_pkt1_start;
    assign _1732 = { gnd,
                     _240 };
    assign f_pkt_addr1 = _1732 + _1733;
    assign _1735 = f_pkt_addr1[12:12];
    assign _1736 = ~ _1735;
    assign _242 = host_pkt1_len;
    assign _4434 = 12'b000000000001;
    assign _4435 = _1730 + _4434;
    assign _4432 = _1730 + _4434;
    assign _4430 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4433 = _4430 ? _4432 : _1730;
    assign _4436 = f_pkt_acc1 ? _4435 : _4433;
    assign _4438 = _4429 ? _1377 : _4436;
    assign _243 = _4438;
    always @(posedge _397) begin
        if (_395)
            _1730 <= _1377;
        else
            _1730 <= _243;
    end
    assign _1731 = _1730 < _242;
    assign _1737 = _1731 & _1736;
    assign _1740 = _1737 & _1739;
    assign _2234 = ~ _2233;
    assign _2229 = ~ _2228;
    assign _2224 = _1456 | _1434;
    assign _4446 = _4429 ? _2584 : _2222;
    assign _4448 = _4444 ? _1213 : _4446;
    assign _244 = _4448;
    always @(posedge _397) begin
        if (_395)
            _2222 <= _1213;
        else
            _2222 <= _244;
    end
    assign _2218 = ~ _314;
    assign _2219 = _302 & _2218;
    assign _2223 = _2219 & _2222;
    assign _2225 = _2223 & _2224;
    assign _2230 = _2225 & _2229;
    assign _2235 = _2230 & _2234;
    assign f_pkt_tx_req1 = _2235 & _1740;
    assign _2245 = f_pkt_tx_req1 | _2238;
    assign _2246 = ~ _2245;
    assign _2242 = f_pkt_tx_req0 | _2212;
    assign _2243 = ~ _2242;
    assign _2244 = _2191 & _2243;
    assign _2247 = _2244 & _2246;
    assign f_pkt_gh = _2247 & _2250;
    assign _4451 = f_pkt_gh & _4450;
    assign _4455 = _4451 | _4454;
    assign _4457 = _4455 ? _1213 : _2250;
    assign _4459 = _1428 ? _2584 : _4457;
    assign _4461 = f_spec_we ? _1213 : _4459;
    assign _245 = _4461;
    always @(posedge _397) begin
        if (_395)
            _2250 <= _1213;
        else
            _2250 <= _245;
    end
    assign _4462 = _2250 | _2274;
    assign _246 = _4462;
    assign _1423 = _246 | _1422;
    assign _1424 = _248 & _1423;
    assign _1425 = ~ _1424;
    assign _248 = host_pkt_req;
    assign _1426 = _248 & _1425;
    assign _1428 = _1426 & _1427;
    assign _4463 = _1428 ? _234 : _2102;
    assign _249 = _4463;
    always @(posedge _397) begin
        if (_395)
            _2102 <= _1377;
        else
            _2102 <= _249;
    end
    assign _2256 = f_pkt_g1 ? _2255 : _2102;
    assign _2259 = f_pkt_g0 ? _2258 : _2256;
    assign _2260 = f_rmw_go ? _2103 : _2259;
    assign _4464 = _2260[3:0];
    assign _250 = _4464;
    always @(posedge _397) begin
        if (_395)
            _2280 <= _2181;
        else
            _2280 <= _250;
    end
    always @* begin
        case (_2280)
        0:
            _2297 <= _2281;
        1:
            _2297 <= _2282;
        2:
            _2297 <= _2283;
        3:
            _2297 <= _2284;
        4:
            _2297 <= _2285;
        5:
            _2297 <= _2286;
        6:
            _2297 <= _2287;
        7:
            _2297 <= _2288;
        8:
            _2297 <= _2289;
        9:
            _2297 <= _2290;
        10:
            _2297 <= _2291;
        11:
            _2297 <= _2292;
        12:
            _2297 <= _2293;
        13:
            _2297 <= _2294;
        14:
            _2297 <= _2295;
        default:
            _2297 <= _2296;
        endcase
    end
    assign _4468 = _2233 ? _2297 : _4467;
    assign _251 = _4468;
    always @(posedge _397) begin
        if (_395)
            _4467 <= _1370;
        else
            _4467 <= _251;
    end
    assign _252 = _4467;
    assign _4272 = ~ _314;
    assign _4273 = _302 & _4272;
    assign _4274 = _4273 ? _252 : _4065;
    assign _253 = _2228;
    assign _2571 = ~ _253;
    assign _2569 = ~ _314;
    assign _2570 = _302 & _2569;
    assign _2572 = _2570 ? _2571 : _731;
    assign _4276 = _2572 ? _1368 : _4274;
    assign _1768 = g_byte[7:1];
    assign _1769 = { _1766,
                     _1768 };
    assign _1748 = g_byte[6:0];
    assign _1767 = { _1748,
                     _1766 };
    assign _1770 = _256 ? _1769 : _1767;
    assign _4473 = _1649 ? _1770 : _4472;
    assign _4474 = _1640 ? _4473 : _4472;
    assign _4475 = _1625 ? _4474 : _4472;
    assign _4476 = _2377 ? _4472 : _4475;
    assign _4469 = g_data_left ? _4277 : g_byte;
    assign _4470 = _1624 ? g_byte : _4469;
    assign _4471 = _1682 ? _4470 : g_byte;
    assign _4472 = _1674 ? _4471 : g_byte;
    assign _4477 = _1616 ? _4476 : _4472;
    assign _254 = _4477;
    always @(posedge _397) begin
        if (_395)
            g_byte <= _1370;
        else
            g_byte <= _254;
    end
    assign _2566 = g_bitpos == _1221;
    assign _2563 = ~ _1624;
    assign _2564 = _2563 & g_data_left;
    assign _2567 = _2564 & _2566;
    assign _4277 = _2567 ? _4276 : g_byte;
    assign _4278 = _4277[0:0];
    assign _4286 = { _4278,
                     _4279,
                     _4280,
                     _4281,
                     _4282,
                     _4283,
                     _4284,
                     _4285 };
    assign _256 = host_lane1_lsb_first;
    assign _4287 = _256 ? _4277 : _4286;
    assign _4288 = _4287[0:0];
    assign _4485 = g_bitpos + _2335;
    assign _4486 = _1649 ? _4485 : _4483;
    assign _4487 = _1640 ? _4486 : _4483;
    assign _4488 = _1625 ? _4487 : _4483;
    assign _4489 = _2377 ? _4483 : _4488;
    assign _4479 = g_bitpos + _2335;
    assign _4480 = g_data_left ? _4479 : g_bitpos;
    assign _4481 = _1624 ? g_bitpos : _4480;
    assign _4482 = _1682 ? _4481 : g_bitpos;
    assign _4483 = _1674 ? _4482 : g_bitpos;
    assign _4490 = _1616 ? _4489 : _4483;
    assign _4492 = _2346 ? _1221 : _4490;
    assign _257 = _4492;
    always @(posedge _397) begin
        if (_395)
            g_bitpos <= _1221;
        else
            g_bitpos <= _257;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4296 <= _4288;
        1:
            _4296 <= _4289;
        2:
            _4296 <= _4290;
        3:
            _4296 <= _4291;
        4:
            _4296 <= _4292;
        5:
            _4296 <= _4293;
        6:
            _4296 <= _4294;
        default:
            _4296 <= _4295;
        endcase
    end
    assign _259 = host_lane1_crc_inv;
    assign _261 = host_lane1_init;
    assign _4545 = g_crc[30:0];
    assign _4547 = { _4545,
                     _1213 };
    assign _4538 = g_crc[31:31];
    assign _4539 = _1766 ^ _4538;
    assign _4541 = _4539 ? _270 : _2767;
    assign _4535 = g_crc[30:0];
    assign _4537 = { _4535,
                     _1213 };
    assign _4542 = _4537 ^ _4541;
    assign _263 = host_lane1_len_pos;
    assign _4531 = g_cnt[5:0];
    assign _4532 = _4531 < _263;
    assign _4533 = ~ _4532;
    assign _4526 = g_cnt[15:6];
    assign _4528 = _4526 == _1225;
    assign _4529 = ~ _4528;
    assign _265 = host_lane1_crc_resid;
    assign _4525 = ~ _265;
    assign _4530 = _4525 | _4529;
    assign _4534 = _4530 | _4533;
    assign _4543 = _4534 ? _4542 : _4524;
    assign _4544 = _1640 ? _4543 : _4524;
    assign _267 = host_lane1_crc_width;
    assign _4502 = g_left - _3744;
    assign _4503 = _3721 ? _4502 : _4500;
    assign _4504 = _1625 ? _4503 : _4500;
    assign _4505 = _2377 ? _4500 : _4504;
    assign _4496 = g_left - _3744;
    assign _4497 = g_data_left ? g_left : _4496;
    assign _4498 = _1624 ? g_left : _4497;
    assign _4499 = _1682 ? _4498 : g_left;
    assign _4500 = _1674 ? _4499 : g_left;
    assign _4506 = _1616 ? _4505 : _4500;
    assign _4507 = _4494 ? _267 : _4506;
    assign _4509 = _2346 ? _1344 : _4507;
    assign _268 = _4509;
    always @(posedge _397) begin
        if (_395)
            g_left <= _1344;
        else
            g_left <= _268;
    end
    assign _1680 = g_left == _1344;
    assign _1681 = ~ _1680;
    assign _3719 = ~ g_data_left;
    assign _3718 = _1616 & _1625;
    assign _3720 = _3718 & _3719;
    assign _3721 = _3720 & _1681;
    assign _4548 = _3721 ? _4547 : _4544;
    assign _4549 = _1625 ? _4548 : _4524;
    assign _4550 = _2377 ? _4524 : _4549;
    assign _270 = host_lane1_poly;
    assign _4516 = g_crc[31:31];
    assign _4517 = _4298 ^ _4516;
    assign _4519 = _4517 ? _270 : _2767;
    assign _4513 = g_crc[30:0];
    assign _4515 = { _4513,
                     _1213 };
    assign _4520 = _4515 ^ _4519;
    assign _4510 = g_crc[30:0];
    assign _4512 = { _4510,
                     _1213 };
    assign _4521 = g_data_left ? _4520 : _4512;
    assign _4522 = _1624 ? g_crc : _4521;
    assign _4523 = _1682 ? _4522 : g_crc;
    assign _4524 = _1674 ? _4523 : g_crc;
    assign _4551 = _1616 ? _4550 : _4524;
    assign _4552 = _2346 ? _261 : _4551;
    assign _4554 = _2344 ? _2767 : _4552;
    assign _271 = _4554;
    always @(posedge _397) begin
        if (_395)
            g_crc <= _2767;
        else
            g_crc <= _271;
    end
    assign _3725 = g_crc[31:31];
    assign _3726 = _3725 ^ _259;
    assign _4297 = g_data_left ? _4296 : _3726;
    assign _4298 = _1624 ? _2374 : _4297;
    assign _4555 = _1682 ? _4298 : g_last;
    assign _4556 = _1674 ? _4555 : g_last;
    assign _4558 = _1616 ? _4557 : _4556;
    assign _4560 = _2346 ? _2584 : _4558;
    assign _272 = _4560;
    always @(posedge _397) begin
        if (_395)
            g_last <= vdd;
        else
            g_last <= _272;
    end
    assign _2373 = ~ g_last;
    assign _2370 = _279 == _1361;
    assign _2374 = _2370 ? _2373 : gnd;
    assign _4562 = _308 == _1361;
    assign _4563 = _4562 ? _1447 : g_prev;
    assign _4564 = _1616 ? _4563 : g_prev;
    assign _4566 = _2346 ? _2584 : _4564;
    assign _273 = _4566;
    always @(posedge _397) begin
        if (_395)
            g_prev <= vdd;
        else
            g_prev <= _273;
    end
    assign _1765 = _1447 == g_prev;
    assign _4567 = _1545 ? _1447 : _1761;
    assign _4568 = _1616 ? _1761 : _4567;
    assign _274 = _4568;
    always @(posedge _397) begin
        if (_395)
            _1761 <= _1213;
        else
            _1761 <= _274;
    end
    assign _1757 = ~ _1545;
    assign _4570 = _1545 ? _2584 : _1755;
    assign _4572 = _1616 ? _1213 : _4570;
    assign _4574 = _2346 ? _1213 : _4572;
    assign _275 = _4574;
    always @(posedge _397) begin
        if (_395)
            _1755 <= _1213;
        else
            _1755 <= _275;
    end
    assign _1751 = ~ _312;
    assign _1752 = _1458 & _1751;
    assign _1756 = _1752 & _1755;
    assign _1758 = _1756 & _1757;
    assign _1762 = _1758 ? _1761 : _1447;
    assign _1750 = _308 == _1361;
    assign _1766 = _1750 ? _1765 : _1762;
    assign _2375 = _1766 == _2374;
    assign _2376 = ~ _2375;
    assign _2377 = _1624 & _2376;
    assign _4585 = _2377 ? _4580 : _4584;
    assign _4576 = g_cnt + _5357;
    assign _4577 = g_data_left ? _4576 : g_cnt;
    assign _4578 = _1624 ? g_cnt : _4577;
    assign _4579 = _1682 ? _4578 : g_cnt;
    assign _4580 = _1674 ? _4579 : g_cnt;
    assign _4586 = _1616 ? _4585 : _4580;
    assign _4588 = _2346 ? _1320 : _4586;
    assign _276 = _4588;
    always @(posedge _397) begin
        if (_395)
            g_cnt <= _1320;
        else
            g_cnt <= _276;
    end
    assign g_data_left = g_cnt < _1638;
    assign _1675 = _1624 | g_data_left;
    assign _1682 = _1675 | _1681;
    assign _4605 = _1682 ? _4604 : g_run;
    assign _4606 = _1674 ? _4605 : g_run;
    assign _4624 = _1616 ? _4623 : _4606;
    assign _4626 = _2346 ? _1221 : _4624;
    assign _277 = _4626;
    always @(posedge _397) begin
        if (_395)
            g_run <= _1221;
        else
            g_run <= _277;
    end
    assign _1623 = g_run == _218;
    assign _279 = host_lane1_stuff;
    assign _1618 = _279 == _3360;
    assign _1619 = ~ _1618;
    assign _1624 = _1619 & _1623;
    assign _1625 = ~ _1624;
    assign _1626 = _1616 & _1625;
    assign _1640 = _1626 & g_data_left;
    assign _1649 = _1640 & _1648;
    assign _1655 = _1649 & _1654;
    assign _1700 = _1655 | _1699;
    assign f_pkt_push1 = _1700 & _1701;
    assign _1727 = f_pkt_push1 & _1726;
    assign f_pkt_acc1 = _1727 & _1740;
    assign _4630 = f_pkt_acc1 ? _2584 : _4628;
    assign _4632 = f_spec_we ? _1213 : _4630;
    assign _280 = _4632;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wv1 <= _1213;
        else
            f_pkt_wv1 <= _280;
    end
    assign _2237 = _302 & _314;
    assign _2238 = _2237 & f_pkt_wv1;
    assign _4679 = f_pkt_g1 & _2238;
    assign _2211 = _352 & _368;
    assign _2212 = _2211 & f_pkt_wv0;
    assign _1417 = 7'b1000000;
    assign _4636 = _1417 < _282;
    assign _282 = host_spec_locs;
    assign _4634 = _282 == _1357;
    assign _4637 = _4634 | _4636;
    assign _4639 = _4637 ? _1417 : _282;
    assign _4640 = f_spec_we ? _4639 : _1418;
    assign _283 = _4640;
    always @(posedge _397) begin
        if (_395)
            _1418 <= _1417;
        else
            _1418 <= _283;
    end
    assign _1420 = { _1418,
                     _1344 };
    assign _2059 = f_pkt_addr0 < _1420;
    assign _2060 = ~ _2059;
    assign _2054 = { gnd,
                     _2051 };
    assign _285 = host_pkt0_start;
    assign _2053 = { gnd,
                     _285 };
    assign f_pkt_addr0 = _2053 + _2054;
    assign _2056 = f_pkt_addr0[12:12];
    assign _2057 = ~ _2056;
    assign _287 = host_pkt0_len;
    assign _4659 = _2051 + _4434;
    assign _4656 = _2051 + _4434;
    assign _4654 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4657 = _4654 ? _4656 : _2051;
    assign _4643 = f_pkt_g1 ? _1361 : _1362;
    assign _4645 = f_pkt_g0 ? _3360 : _4643;
    assign _288 = _4645;
    always @(posedge _397) begin
        if (_395)
            _1722 <= _3360;
        else
            _1722 <= _288;
    end
    assign _2045 = _1722 == _3360;
    assign _1718 = ~ _1717;
    assign f_rmw_go = _1709 & _1718;
    assign f_pkt_wr0 = f_rmw_go & _2045;
    assign _4647 = f_pkt_wr0 ? _1213 : f_pkt_wv0;
    assign _4649 = f_pkt_acc0 ? _2584 : _4647;
    assign _4651 = f_spec_we ? _1213 : _4649;
    assign _289 = _4651;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wv0 <= _1213;
        else
            f_pkt_wv0 <= _289;
    end
    assign _2043 = ~ f_pkt_wv0;
    assign _2047 = _2043 | f_pkt_wr0;
    assign _2038 = _352 & _368;
    assign f_pkt_push0 = _2037 & _2038;
    assign _2048 = f_pkt_push0 & _2047;
    assign f_pkt_acc0 = _2048 & _2061;
    assign _4660 = f_pkt_acc0 ? _4659 : _4657;
    assign _4662 = _4653 ? _1377 : _4660;
    assign _290 = _4662;
    always @(posedge _397) begin
        if (_395)
            _2051 <= _1377;
        else
            _2051 <= _290;
    end
    assign _2052 = _2051 < _287;
    assign _2058 = _2052 & _2057;
    assign _2061 = _2058 & _2060;
    assign _4669 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4671 = _4653 ? _1213 : _4669;
    assign _4673 = _4668 ? _1213 : _4671;
    assign _291 = _4673;
    always @(posedge _397) begin
        if (_395)
            _2207 <= _1213;
        else
            _2207 <= _291;
    end
    assign _2208 = ~ _2207;
    assign _2203 = ~ _2202;
    assign _2198 = _1796 | _1774;
    assign _4675 = _4653 ? _2584 : _2196;
    assign _4677 = _4668 ? _1213 : _4675;
    assign _292 = _4677;
    always @(posedge _397) begin
        if (_395)
            _2196 <= _1213;
        else
            _2196 <= _292;
    end
    assign _2192 = ~ _368;
    assign _2193 = _352 & _2192;
    assign _2197 = _2193 & _2196;
    assign _2199 = _2197 & _2198;
    assign _2204 = _2199 & _2203;
    assign _2209 = _2204 & _2208;
    assign f_pkt_tx_req0 = _2209 & _2061;
    assign _2213 = f_pkt_tx_req0 | _2212;
    assign f_pkt_g0 = _2191 & _2213;
    assign _4678 = f_pkt_g0 & _2212;
    assign _4680 = _4678 | _4679;
    assign _4682 = _4680 | _4681;
    assign _294 = host_spec_locs_we;
    assign f_spec_we = _294 & _1395;
    assign _4684 = f_spec_we ? _1213 : _4682;
    assign _295 = _4684;
    always @(posedge _397) begin
        if (_395)
            _1709 <= _1213;
        else
            _1709 <= _295;
    end
    assign _2190 = ~ _1709;
    assign _1715 = ~ f_sweeping;
    assign _297 = host_rec_we;
    assign _1714 = _297 & _1395;
    assign f_store_we = _1714 & _1715;
    assign _1711 = f_beat < _2323;
    assign f_fetch_rd = f_in_fetch & _1711;
    assign _1713 = f_fetch_rd | f_sweeping;
    assign _1717 = _1713 | f_store_we;
    assign _2189 = ~ _1717;
    assign _2191 = _2189 & _2190;
    assign _2217 = _2191 & _2216;
    assign f_pkt_g1 = _2217 & _2239;
    assign _4685 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4687 = _4429 ? _1213 : _4685;
    assign _4689 = _4444 ? _1213 : _4687;
    assign _298 = _4689;
    always @(posedge _397) begin
        if (_395)
            _2233 <= _1213;
        else
            _2233 <= _298;
    end
    assign _4694 = _2233 ? _2584 : _2228;
    assign _4690 = ~ _314;
    assign _4691 = _302 & _4690;
    assign _4692 = _4691 & _2574;
    assign _4696 = _4692 ? _1213 : _4694;
    assign _4429 = _369 == _2629;
    assign _4698 = _4429 ? _1213 : _4696;
    assign _4442 = _369 == _2323;
    assign _4440 = _369 == _2628;
    assign _4443 = _4440 | _4442;
    assign _4444 = _4443 | _404;
    assign _4700 = _4444 ? _1213 : _4698;
    assign _299 = _4700;
    always @(posedge _397) begin
        if (_395)
            _2228 <= _1213;
        else
            _2228 <= _299;
    end
    assign _4702 = _2228 | _4701;
    assign _300 = _4702;
    assign _1659 = ~ _314;
    assign _302 = host_pkt1_en;
    assign _1660 = _302 & _1659;
    assign _1661 = _1456 & _1660;
    assign _1662 = _1661 & _300;
    assign _4326 = _1456 & _1454;
    assign _4325 = _1434 | _770;
    assign _4327 = _4325 | _4326;
    assign _4328 = _4327 | _1662;
    assign _4330 = _4328 & _4329;
    assign _4713 = _4330 ? _4712 : g_ph;
    assign _4715 = _2346 ? _1320 : _4713;
    assign _303 = _4715;
    always @(posedge _397) begin
        if (_395)
            g_ph <= _1320;
        else
            g_ph <= _303;
    end
    assign _1566 = g_ph < _1551;
    assign _1496 = _1488[7:7];
    assign _1495 = _1488[6:6];
    assign _1494 = _1488[5:5];
    assign _1493 = _1488[4:4];
    assign _1492 = _1488[3:3];
    assign _1491 = _1488[2:2];
    assign _1490 = _1488[1:1];
    assign _1489 = _1488[0:0];
    always @* begin
        case (_310)
        0:
            _1497 <= _1489;
        1:
            _1497 <= _1490;
        2:
            _1497 <= _1491;
        3:
            _1497 <= _1492;
        4:
            _1497 <= _1493;
        5:
            _1497 <= _1494;
        6:
            _1497 <= _1495;
        default:
            _1497 <= _1496;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1500 <= _1213;
        else
            _1500 <= _1497;
    end
    assign _1501 = _1500 == _1447;
    assign _1520 = ~ g_hoff;
    assign _1521 = _1520 & _1501;
    assign _1569 = _1521 ? _1568 : _1566;
    assign _1560 = _1525[17:0];
    assign _1558 = _1525[18:18];
    assign _1559 = ~ _1558;
    assign _1561 = { _1559,
                     _1560 };
    assign _1556 = _1553[17:0];
    assign _1547 = _306[15:1];
    assign _1548 = { _1213,
                     _1547 };
    always @(posedge _397) begin
        if (_395)
            _1551 <= _1320;
        else
            _1551 <= _1548;
    end
    assign _1553 = { gnd,
                     _1551,
                     _1361 };
    assign _1554 = _1553[18:18];
    assign _1555 = ~ _1554;
    assign _1557 = { _1555,
                     _1556 };
    assign _1562 = _1557 < _1561;
    assign _4716 = _1562 | _1569;
    assign _4717 = _1545 & _4716;
    assign _4722 = _4717 ? _4721 : _4720;
    assign _4724 = _2346 ? _1213 : _4722;
    assign _304 = _4724;
    always @(posedge _397) begin
        if (_395)
            g_hoff <= _1213;
        else
            g_hoff <= _304;
    end
    assign _1503 = g_hoff & _1502;
    assign _1519 = _1503 ? _1518 : _1517;
    assign _1525 = { _1519,
                     _1524,
                     vdd };
    assign _1526 = _1525[18:18];
    assign _1527 = ~ _1526;
    assign _1529 = { _1527,
                     _1528 };
    assign _1481 = _1478[17:0];
    assign _1474 = { _1221,
                     _306 };
    assign _306 = host_lane1_div_int;
    assign _1467 = _306[15:1];
    assign _1468 = { _1213,
                     _1467 };
    assign _1469 = { _1221,
                     _1468 };
    assign _1470 = _1469[16:0];
    assign _1472 = { _1470,
                     _3360 };
    assign _1475 = _1472 - _1474;
    always @(posedge _397) begin
        if (_395)
            _1478 <= _1874;
        else
            _1478 <= _1475;
    end
    assign _1479 = _1478[18:18];
    assign _1480 = ~ _1479;
    assign _1482 = { _1480,
                     _1481 };
    assign _1530 = _1482 < _1529;
    assign _1544 = _1530 & _1543;
    assign _770 = g_mode == _2736;
    assign _1463 = _1434 | _770;
    assign _1462 = _1454 & _1458;
    assign _1464 = _1462 & _1463;
    assign _1545 = _1464 & _1544;
    assign _1563 = _1545 & _1562;
    assign _1565 = _1563 & _1564;
    assign _1591 = _1565 ? _1590 : _1589;
    assign _308 = host_lane1_code;
    assign _1458 = _308 == _1362;
    assign _1459 = ~ _1458;
    assign _1456 = g_mode == _1361;
    assign _1460 = _1456 | _1459;
    assign _1453 = ~ _312;
    always @(posedge _397) begin
        if (_395)
            _1450 <= _1213;
        else
            _1450 <= _1447;
    end
    assign _1443 = _439[7:7];
    assign _1442 = _439[6:6];
    assign _1441 = _439[5:5];
    assign _1440 = _439[4:4];
    assign _1439 = _439[3:3];
    assign _1438 = _439[2:2];
    assign _1437 = _439[1:1];
    assign _1436 = _439[0:0];
    assign _310 = host_lane1_data_pin;
    always @* begin
        case (_310)
        0:
            _1444 <= _1436;
        1:
            _1444 <= _1437;
        2:
            _1444 <= _1438;
        3:
            _1444 <= _1439;
        4:
            _1444 <= _1440;
        5:
            _1444 <= _1441;
        6:
            _1444 <= _1442;
        default:
            _1444 <= _1443;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1447 <= _1213;
        else
            _1447 <= _1444;
    end
    assign _1451 = _1447 ^ _1450;
    assign _1452 = _314 & _1451;
    assign _1454 = _1452 & _1453;
    assign _1461 = _1454 & _1460;
    assign _1594 = _1461 ? _1593 : _1591;
    assign _312 = host_lane1_clk_pin_en;
    assign _1615 = _312 ? _1614 : _1594;
    assign _314 = host_lane1_dir;
    assign _1435 = _1434 & _314;
    assign _1616 = _1435 & _1615;
    assign _4786 = _1616 ? _4785 : _4734;
    assign _1657 = _369 == _2628;
    assign _4788 = _1657 ? _3360 : _4786;
    assign _4494 = _369 == _2627;
    assign _4795 = _4494 ? _4794 : _4788;
    assign _2346 = _369 == _2629;
    assign _4802 = _2346 ? _4801 : _4795;
    assign _2343 = _369 == _2323;
    assign _2344 = _2343 | _404;
    assign _4804 = _2344 ? _3360 : _4802;
    assign _315 = _4804;
    always @(posedge _397) begin
        if (_395)
            g_mode <= _3360;
        else
            g_mode <= _315;
    end
    assign _1434 = g_mode == _1362;
    assign _1663 = _1434 | _1662;
    assign _1665 = _1663 & _1664;
    assign _1674 = _1665 & _1673;
    assign _2568 = _1674 & _2567;
    assign _2574 = _2568 & _2573;
    assign _2578 = _2574 & _2577;
    assign _2559 = ~ _368;
    assign _2560 = _352 & _2559;
    assign _2561 = ~ _2560;
    assign _2562 = _2558 & _2561;
    assign _2579 = _2562 | _2578;
    assign _2544 = _2540 == _1362;
    assign _2542 = _2540 == _1361;
    assign _2545 = _2542 | _2544;
    assign _4805 = _2465 & _2545;
    assign _4806 = _4805 | _2579;
    assign _316 = _4806;
    assign _4808 = _316 & _4807;
    assign _4811 = _4808 ? _4810 : _3863;
    assign _317 = _4811;
    always @(posedge _397) begin
        if (_395)
            _3863 <= _2747;
        else
            _3863 <= _317;
    end
    always @* begin
        case (_3863)
        0:
            _4065 <= _3878;
        1:
            _4065 <= _3884;
        2:
            _4065 <= _3890;
        3:
            _4065 <= _3896;
        4:
            _4065 <= _3902;
        5:
            _4065 <= _3908;
        6:
            _4065 <= _3914;
        7:
            _4065 <= _3920;
        8:
            _4065 <= _3926;
        9:
            _4065 <= _3932;
        10:
            _4065 <= _3938;
        11:
            _4065 <= _3944;
        12:
            _4065 <= _3950;
        13:
            _4065 <= _3956;
        14:
            _4065 <= _3962;
        15:
            _4065 <= _3968;
        16:
            _4065 <= _3974;
        17:
            _4065 <= _3980;
        18:
            _4065 <= _3986;
        19:
            _4065 <= _3992;
        20:
            _4065 <= _3998;
        21:
            _4065 <= _4004;
        22:
            _4065 <= _4010;
        23:
            _4065 <= _4016;
        24:
            _4065 <= _4022;
        25:
            _4065 <= _4028;
        26:
            _4065 <= _4034;
        27:
            _4065 <= _4040;
        28:
            _4065 <= _4046;
        29:
            _4065 <= _4052;
        30:
            _4065 <= _4058;
        default:
            _4065 <= _4064;
        endcase
    end
    assign _3859 = ~ _368;
    assign _3860 = _352 & _3859;
    assign _4066 = _3860 ? _194 : _4065;
    assign _318 = _2202;
    assign _2555 = ~ _318;
    assign _2553 = ~ _368;
    assign _2554 = _352 & _2553;
    assign _2556 = _2554 ? _2555 : _731;
    assign _4068 = _2556 ? _1368 : _4066;
    assign _2089 = g_byte_0[7:1];
    assign _2090 = { _2087,
                     _2089 };
    assign _2069 = g_byte_0[6:0];
    assign _2088 = { _2069,
                     _2087 };
    assign _2091 = _321 ? _2090 : _2088;
    assign _4816 = _1986 ? _2091 : _4815;
    assign _4817 = _1977 ? _4816 : _4815;
    assign _4818 = _1962 ? _4817 : _4815;
    assign _4819 = _2334 ? _4815 : _4818;
    assign _4812 = g_data_left_0 ? _4069 : g_byte_0;
    assign _4813 = _1961 ? g_byte_0 : _4812;
    assign _4814 = _2019 ? _4813 : g_byte_0;
    assign _4815 = _2011 ? _4814 : g_byte_0;
    assign _4820 = _1953 ? _4819 : _4815;
    assign _319 = _4820;
    always @(posedge _397) begin
        if (_395)
            g_byte_0 <= _1370;
        else
            g_byte_0 <= _319;
    end
    assign _4069 = _2551 ? _4068 : g_byte_0;
    assign _4070 = _4069[0:0];
    assign _4078 = { _4070,
                     _4071,
                     _4072,
                     _4073,
                     _4074,
                     _4075,
                     _4076,
                     _4077 };
    assign _321 = host_lane0_lsb_first;
    assign _4079 = _321 ? _4069 : _4078;
    assign _4080 = _4079[0:0];
    assign _4828 = g_bitpos_0 + _2335;
    assign _4829 = _1986 ? _4828 : _4826;
    assign _4830 = _1977 ? _4829 : _4826;
    assign _4831 = _1962 ? _4830 : _4826;
    assign _4832 = _2334 ? _4826 : _4831;
    assign _4822 = g_bitpos_0 + _2335;
    assign _4823 = g_data_left_0 ? _4822 : g_bitpos_0;
    assign _4824 = _1961 ? g_bitpos_0 : _4823;
    assign _4825 = _2019 ? _4824 : g_bitpos_0;
    assign _4826 = _2011 ? _4825 : g_bitpos_0;
    assign _4833 = _1953 ? _4832 : _4826;
    assign _4835 = _2303 ? _1221 : _4833;
    assign _322 = _4835;
    always @(posedge _397) begin
        if (_395)
            g_bitpos_0 <= _1221;
        else
            g_bitpos_0 <= _322;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4088 <= _4080;
        1:
            _4088 <= _4081;
        2:
            _4088 <= _4082;
        3:
            _4088 <= _4083;
        4:
            _4088 <= _4084;
        5:
            _4088 <= _4085;
        6:
            _4088 <= _4086;
        default:
            _4088 <= _4087;
        endcase
    end
    assign _324 = host_lane0_crc_inv;
    assign _326 = host_lane0_init;
    assign _4888 = g_crc_0[30:0];
    assign _4890 = { _4888,
                     _1213 };
    assign _4881 = g_crc_0[31:31];
    assign _4882 = _2087 ^ _4881;
    assign _4884 = _4882 ? _335 : _2767;
    assign _4878 = g_crc_0[30:0];
    assign _4880 = { _4878,
                     _1213 };
    assign _4885 = _4880 ^ _4884;
    assign _328 = host_lane0_len_pos;
    assign _4874 = g_cnt_0[5:0];
    assign _4875 = _4874 < _328;
    assign _4876 = ~ _4875;
    assign _4869 = g_cnt_0[15:6];
    assign _4871 = _4869 == _1225;
    assign _4872 = ~ _4871;
    assign _330 = host_lane0_crc_resid;
    assign _4868 = ~ _330;
    assign _4873 = _4868 | _4872;
    assign _4877 = _4873 | _4876;
    assign _4886 = _4877 ? _4885 : _4867;
    assign _4887 = _1977 ? _4886 : _4867;
    assign _332 = host_lane0_crc_width;
    assign _4845 = g_left_0 - _3744;
    assign _4846 = _3797 ? _4845 : _4843;
    assign _4847 = _1962 ? _4846 : _4843;
    assign _4848 = _2334 ? _4843 : _4847;
    assign _4839 = g_left_0 - _3744;
    assign _4840 = g_data_left_0 ? g_left_0 : _4839;
    assign _4841 = _1961 ? g_left_0 : _4840;
    assign _4842 = _2019 ? _4841 : g_left_0;
    assign _4843 = _2011 ? _4842 : g_left_0;
    assign _4849 = _1953 ? _4848 : _4843;
    assign _4850 = _4837 ? _332 : _4849;
    assign _4852 = _2303 ? _1344 : _4850;
    assign _333 = _4852;
    always @(posedge _397) begin
        if (_395)
            g_left_0 <= _1344;
        else
            g_left_0 <= _333;
    end
    assign _2017 = g_left_0 == _1344;
    assign _2018 = ~ _2017;
    assign _3795 = ~ g_data_left_0;
    assign _3794 = _1953 & _1962;
    assign _3796 = _3794 & _3795;
    assign _3797 = _3796 & _2018;
    assign _4891 = _3797 ? _4890 : _4887;
    assign _1962 = ~ _1961;
    assign _4892 = _1962 ? _4891 : _4867;
    assign _4893 = _2334 ? _4867 : _4892;
    assign _335 = host_lane0_poly;
    assign _4859 = g_crc_0[31:31];
    assign _4860 = _4090 ^ _4859;
    assign _4862 = _4860 ? _335 : _2767;
    assign _4856 = g_crc_0[30:0];
    assign _4858 = { _4856,
                     _1213 };
    assign _4863 = _4858 ^ _4862;
    assign _4853 = g_crc_0[30:0];
    assign _4855 = { _4853,
                     _1213 };
    assign _4864 = g_data_left_0 ? _4863 : _4855;
    assign _4865 = _1961 ? g_crc_0 : _4864;
    assign _4866 = _2019 ? _4865 : g_crc_0;
    assign _4867 = _2011 ? _4866 : g_crc_0;
    assign _4894 = _1953 ? _4893 : _4867;
    assign _4895 = _2303 ? _326 : _4894;
    assign _4897 = _2301 ? _2767 : _4895;
    assign _336 = _4897;
    always @(posedge _397) begin
        if (_395)
            g_crc_0 <= _2767;
        else
            g_crc_0 <= _336;
    end
    assign _3801 = g_crc_0[31:31];
    assign _3802 = _3801 ^ _324;
    assign _4089 = g_data_left_0 ? _4088 : _3802;
    assign _4090 = _1961 ? _2331 : _4089;
    assign _4898 = _2019 ? _4090 : g_last_0;
    assign _4899 = _2011 ? _4898 : g_last_0;
    assign _4901 = _1953 ? _4900 : _4899;
    assign _4903 = _2303 ? _2584 : _4901;
    assign _337 = _4903;
    always @(posedge _397) begin
        if (_395)
            g_last_0 <= vdd;
        else
            g_last_0 <= _337;
    end
    assign _2330 = ~ g_last_0;
    assign _2327 = _344 == _1361;
    assign _2331 = _2327 ? _2330 : gnd;
    assign _4905 = _362 == _1361;
    assign _4906 = _4905 ? _1787 : g_prev_0;
    assign _4907 = _1953 ? _4906 : g_prev_0;
    assign _4909 = _2303 ? _2584 : _4907;
    assign _338 = _4909;
    always @(posedge _397) begin
        if (_395)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _338;
    end
    assign _2086 = _1787 == g_prev_0;
    assign _4910 = _1882 ? _1787 : _2082;
    assign _4911 = _1953 ? _2082 : _4910;
    assign _339 = _4911;
    always @(posedge _397) begin
        if (_395)
            _2082 <= _1213;
        else
            _2082 <= _339;
    end
    assign _2078 = ~ _1882;
    assign _4913 = _1882 ? _2584 : _2076;
    assign _4915 = _1953 ? _1213 : _4913;
    assign _4917 = _2303 ? _1213 : _4915;
    assign _340 = _4917;
    always @(posedge _397) begin
        if (_395)
            _2076 <= _1213;
        else
            _2076 <= _340;
    end
    assign _2072 = ~ _364;
    assign _2073 = _1798 & _2072;
    assign _2077 = _2073 & _2076;
    assign _2079 = _2077 & _2078;
    assign _2083 = _2079 ? _2082 : _1787;
    assign _2071 = _362 == _1361;
    assign _2087 = _2071 ? _2086 : _2083;
    assign _2332 = _2087 == _2331;
    assign _2333 = ~ _2332;
    assign _2334 = _1961 & _2333;
    assign _4928 = _2334 ? _4923 : _4927;
    assign _4919 = g_cnt_0 + _5357;
    assign _4920 = g_data_left_0 ? _4919 : g_cnt_0;
    assign _4921 = _1961 ? g_cnt_0 : _4920;
    assign _4922 = _2019 ? _4921 : g_cnt_0;
    assign _4923 = _2011 ? _4922 : g_cnt_0;
    assign _4929 = _1953 ? _4928 : _4923;
    assign _4931 = _2303 ? _1320 : _4929;
    assign _341 = _4931;
    always @(posedge _397) begin
        if (_395)
            g_cnt_0 <= _1320;
        else
            g_cnt_0 <= _341;
    end
    assign g_data_left_0 = g_cnt_0 < _1975;
    assign _2012 = _1961 | g_data_left_0;
    assign _2019 = _2012 | _2018;
    assign _4948 = _2019 ? _4947 : g_run_0;
    assign _4949 = _2011 ? _4948 : g_run_0;
    assign _4967 = _1953 ? _4966 : _4949;
    assign _4969 = _2303 ? _1221 : _4967;
    assign _342 = _4969;
    always @(posedge _397) begin
        if (_395)
            g_run_0 <= _1221;
        else
            g_run_0 <= _342;
    end
    assign _1960 = g_run_0 == _180;
    assign _344 = host_lane0_stuff;
    assign _1955 = _344 == _3360;
    assign _1956 = ~ _1955;
    assign _1961 = _1956 & _1960;
    assign _2547 = ~ _1961;
    assign _2548 = _2547 & g_data_left_0;
    assign _2551 = _2548 & _2550;
    assign _1949 = ~ _1943;
    assign _1950 = _1946 & _1949;
    always @(posedge _397) begin
        if (_395)
            _1946 <= _1213;
        else
            _1946 <= _1943;
    end
    assign _1947 = ~ _1946;
    assign _1939 = _439[7:7];
    assign _1938 = _439[6:6];
    assign _1937 = _439[5:5];
    assign _1936 = _439[4:4];
    assign _1935 = _439[3:3];
    assign _1934 = _439[2:2];
    assign _1933 = _439[1:1];
    assign _1932 = _439[0:0];
    assign _346 = host_lane0_clk_pin;
    always @* begin
        case (_346)
        0:
            _1940 <= _1932;
        1:
            _1940 <= _1933;
        2:
            _1940 <= _1934;
        3:
            _1940 <= _1935;
        4:
            _1940 <= _1936;
        5:
            _1940 <= _1937;
        6:
            _1940 <= _1938;
        default:
            _1940 <= _1939;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1943 <= _1213;
        else
            _1943 <= _1940;
    end
    assign _1948 = _1943 & _1947;
    assign _348 = host_lane0_clk_edge;
    assign _1951 = _348 ? _1950 : _1948;
    assign _2007 = g_ph_0 == _1320;
    assign _1907 = _1882 & _1906;
    assign _1908 = _1907 & g_hoff_0;
    assign _2004 = ~ _1908;
    assign _2003 = ~ _1902;
    assign _2005 = _2003 & _2004;
    assign _2008 = _2005 & _2007;
    assign _2009 = _1801 ? vdd : _2008;
    assign _2010 = _364 ? _1951 : _2009;
    assign _2001 = ~ _368;
    assign _2000 = _1774 | _1999;
    assign _2002 = _2000 & _2001;
    assign _2011 = _2002 & _2010;
    assign _2552 = _2011 & _2551;
    assign _2558 = _2552 & _2557;
    assign _4970 = ~ _368;
    assign _4971 = _352 & _4970;
    assign _4972 = _4971 & _2558;
    assign _4976 = _4972 ? _1213 : _4974;
    assign _4653 = _369 == _2335;
    assign _4978 = _4653 ? _1213 : _4976;
    assign _4666 = _369 == _2323;
    assign _4664 = _369 == _2322;
    assign _4667 = _4664 | _4666;
    assign _4668 = _4667 | _404;
    assign _4980 = _4668 ? _1213 : _4978;
    assign _349 = _4980;
    always @(posedge _397) begin
        if (_395)
            _2202 <= _1213;
        else
            _2202 <= _349;
    end
    assign _4982 = _2202 | _4981;
    assign _350 = _4982;
    assign _1996 = ~ _368;
    assign _352 = host_pkt0_en;
    assign _1997 = _352 & _1996;
    assign _1998 = _1796 & _1997;
    assign _1999 = _1998 & _350;
    assign _4118 = _1796 & _1794;
    assign _4117 = _1774 | _756;
    assign _4119 = _4117 | _4118;
    assign _4120 = _4119 | _1999;
    assign _4122 = _4120 & _4121;
    assign _4993 = _4122 ? _4992 : g_ph_0;
    assign _4995 = _2303 ? _1320 : _4993;
    assign _353 = _4995;
    always @(posedge _397) begin
        if (_395)
            g_ph_0 <= _1320;
        else
            g_ph_0 <= _353;
    end
    assign _1903 = g_ph_0 < _1888;
    assign _1833 = _1488[7:7];
    assign _1832 = _1488[6:6];
    assign _1831 = _1488[5:5];
    assign _1830 = _1488[4:4];
    assign _1829 = _1488[3:3];
    assign _1828 = _1488[2:2];
    assign _1827 = _1488[1:1];
    assign _355 = pins_hn;
    always @(posedge _397) begin
        if (_395)
            _1488 <= _1370;
        else
            _1488 <= _355;
    end
    assign _1826 = _1488[0:0];
    always @* begin
        case (_360)
        0:
            _1834 <= _1826;
        1:
            _1834 <= _1827;
        2:
            _1834 <= _1828;
        3:
            _1834 <= _1829;
        4:
            _1834 <= _1830;
        5:
            _1834 <= _1831;
        6:
            _1834 <= _1832;
        default:
            _1834 <= _1833;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1837 <= _1213;
        else
            _1837 <= _1834;
    end
    assign _1838 = _1837 == _1787;
    assign _1857 = ~ g_hoff_0;
    assign _1858 = _1857 & _1838;
    assign _1906 = _1858 ? _1905 : _1903;
    assign _1897 = _1862[17:0];
    assign _1895 = _1862[18:18];
    assign _1896 = ~ _1895;
    assign _1898 = { _1896,
                     _1897 };
    assign _1893 = _1890[17:0];
    assign _1884 = _358[15:1];
    assign _1885 = { _1213,
                     _1884 };
    always @(posedge _397) begin
        if (_395)
            _1888 <= _1320;
        else
            _1888 <= _1885;
    end
    assign _1890 = { gnd,
                     _1888,
                     _1361 };
    assign _1891 = _1890[18:18];
    assign _1892 = ~ _1891;
    assign _1894 = { _1892,
                     _1893 };
    assign _1899 = _1894 < _1898;
    assign _4996 = _1899 | _1906;
    assign _4997 = _1882 & _4996;
    assign _5002 = _4997 ? _5001 : _5000;
    assign _5004 = _2303 ? _1213 : _5002;
    assign _356 = _5004;
    always @(posedge _397) begin
        if (_395)
            g_hoff_0 <= _1213;
        else
            g_hoff_0 <= _356;
    end
    assign _1840 = g_hoff_0 & _1839;
    assign _1856 = _1840 ? _1855 : _1854;
    assign _1862 = { _1856,
                     _1861,
                     vdd };
    assign _1863 = _1862[18:18];
    assign _1864 = ~ _1863;
    assign _1866 = { _1864,
                     _1865 };
    assign _1821 = _1818[17:0];
    assign _1814 = { _1221,
                     _358 };
    assign _358 = host_lane0_div_int;
    assign _1807 = _358[15:1];
    assign _1808 = { _1213,
                     _1807 };
    assign _1809 = { _1221,
                     _1808 };
    assign _1810 = _1809[16:0];
    assign _1812 = { _1810,
                     _3360 };
    assign _1815 = _1812 - _1814;
    always @(posedge _397) begin
        if (_395)
            _1818 <= _1874;
        else
            _1818 <= _1815;
    end
    assign _1819 = _1818[18:18];
    assign _1820 = ~ _1819;
    assign _1822 = { _1820,
                     _1821 };
    assign _1867 = _1822 < _1866;
    assign _1881 = _1867 & _1880;
    assign _756 = g_mode_0 == _2736;
    assign _1803 = _1774 | _756;
    assign _1802 = _1794 & _1798;
    assign _1804 = _1802 & _1803;
    assign _1882 = _1804 & _1881;
    assign _1900 = _1882 & _1899;
    assign _1902 = _1900 & _1901;
    assign _1928 = _1902 ? _1927 : _1926;
    assign _1798 = _362 == _1362;
    assign _1799 = ~ _1798;
    assign _1796 = g_mode_0 == _1361;
    assign _1800 = _1796 | _1799;
    assign _1793 = ~ _364;
    always @(posedge _397) begin
        if (_395)
            _1790 <= _1213;
        else
            _1790 <= _1787;
    end
    assign _1783 = _439[7:7];
    assign _1782 = _439[6:6];
    assign _1781 = _439[5:5];
    assign _1780 = _439[4:4];
    assign _1779 = _439[3:3];
    assign _1778 = _439[2:2];
    assign _1777 = _439[1:1];
    assign _1776 = _439[0:0];
    assign _360 = host_lane0_data_pin;
    always @* begin
        case (_360)
        0:
            _1784 <= _1776;
        1:
            _1784 <= _1777;
        2:
            _1784 <= _1778;
        3:
            _1784 <= _1779;
        4:
            _1784 <= _1780;
        5:
            _1784 <= _1781;
        6:
            _1784 <= _1782;
        default:
            _1784 <= _1783;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1787 <= _1213;
        else
            _1787 <= _1784;
    end
    assign _1791 = _1787 ^ _1790;
    assign _1792 = _368 & _1791;
    assign _1794 = _1792 & _1793;
    assign _1801 = _1794 & _1800;
    assign _1931 = _1801 ? _1930 : _1928;
    assign _1952 = _364 ? _1951 : _1931;
    assign _362 = host_lane0_code;
    assign _2310 = _362 == _1362;
    assign _2311 = ~ _2310;
    assign _364 = host_lane0_clk_pin_en;
    assign _2307 = ~ _364;
    assign _366 = host_lane0_readback;
    assign _368 = host_lane0_dir;
    assign _2304 = ~ _368;
    assign _2305 = _1774 & _2304;
    assign _2306 = _2305 & _366;
    assign _2308 = _2306 & _2307;
    assign _2312 = _2308 & _2311;
    assign _2313 = _2312 & _1952;
    assign _2318 = _2313 & _2317;
    assign _5018 = _2318 ? _3360 : _5016;
    assign _5070 = _1953 ? _5069 : _5018;
    assign _1994 = _369 == _2322;
    assign _5072 = _1994 ? _3360 : _5070;
    assign _4837 = _369 == _2633;
    assign _5079 = _4837 ? _5078 : _5072;
    assign _2303 = _369 == _2335;
    assign _5086 = _2303 ? _5085 : _5079;
    assign _3410 = _858[90:88];
    assign _3409 = _852[90:88];
    assign _3408 = _846[90:88];
    assign _3407 = _435[90:88];
    always @* begin
        case (f_winner)
        0:
            _3411 <= _3407;
        1:
            _3411 <= _3408;
        2:
            _3411 <= _3409;
        default:
            _3411 <= _3410;
        endcase
    end
    assign _3403 = _858[87:87];
    assign _3402 = _852[87:87];
    assign _3401 = _846[87:87];
    assign _3400 = _435[87:87];
    always @* begin
        case (f_winner)
        0:
            _3404 <= _3400;
        1:
            _3404 <= _3401;
        2:
            _3404 <= _3402;
        default:
            _3404 <= _3403;
        endcase
    end
    assign _5005 = ~ _3404;
    assign _5006 = _1337 & _5005;
    assign _5008 = _5006 ? _3411 : _1221;
    assign _369 = _5008;
    assign _2300 = _369 == _2323;
    assign _2301 = _2300 | _404;
    assign _5088 = _2301 ? _3360 : _5086;
    assign _370 = _5088;
    always @(posedge _397) begin
        if (_395)
            g_mode_0 <= _3360;
        else
            g_mode_0 <= _370;
    end
    assign _1774 = g_mode_0 == _1362;
    assign _1775 = _1774 & _368;
    assign _1953 = _1775 & _1952;
    assign _1963 = _1953 & _1962;
    assign _1977 = _1963 & g_data_left_0;
    assign _1986 = _1977 & _1985;
    assign _1992 = _1986 & _1991;
    assign _2037 = _1992 | _2036;
    assign _2390 = _2037 & _2389;
    assign _3842 = _2390 | _2429;
    assign _372 = host_rx_to_tx;
    assign _3843 = _372 & _3842;
    assign _373 = _3843;
    assign _3869 = _373 | _3868;
    assign _3871 = _3869 & _3870;
    assign _5089 = _3871 ^ _4808;
    assign _5095 = _5089 ? _5094 : _374;
    always @(posedge _397) begin
        if (_395)
            _5098 <= _1344;
        else
            _5098 <= _5095;
    end
    assign _374 = _5098;
    assign _731 = _374 == _1344;
    assign _5100 = _731 ? _1368 : _4065;
    assign _2539 = _841[28:27];
    assign _2537 = _858[95:94];
    assign _2536 = _852[95:94];
    assign _2535 = _846[95:94];
    assign _2534 = _435[95:94];
    always @* begin
        case (f_winner)
        0:
            _2538 <= _2534;
        1:
            _2538 <= _2535;
        2:
            _2538 <= _2536;
        default:
            _2538 <= _2537;
        endcase
    end
    assign _2540 = _2464 ? _2539 : _2538;
    always @* begin
        case (_2540)
        0:
            _5112 <= _724;
        1:
            _5112 <= _5100;
        2:
            _5112 <= _5109;
        default:
            _5112 <= _5111;
        endcase
    end
    assign _5113 = _2465 ? _5112 : _724;
    assign _375 = _5113;
    always @(posedge _397) begin
        if (_395)
            _724 <= _1370;
        else
            _724 <= _375;
    end
    assign _725 = _724[0:0];
    assign _5124 = 8'b00001000;
    assign _5123 = 8'b00000111;
    assign _5122 = _719 - _2415;
    assign _5119 = _841[30:29];
    assign _858 = _434[511:400];
    assign _5117 = _858[99:98];
    assign _852 = _434[399:288];
    assign _5116 = _852[99:98];
    assign _5115 = _846[99:98];
    assign _5114 = _435[99:98];
    always @* begin
        case (f_winner)
        0:
            _5118 <= _5114;
        1:
            _5118 <= _5115;
        2:
            _5118 <= _5116;
        default:
            _5118 <= _5117;
        endcase
    end
    assign _5120 = _2464 ? _5119 : _5118;
    always @* begin
        case (_5120)
        0:
            _5125 <= _719;
        1:
            _5125 <= _5122;
        2:
            _5125 <= _5123;
        default:
            _5125 <= _5124;
        endcase
    end
    assign _5126 = _2465 ? _5125 : _719;
    assign _376 = _5126;
    always @(posedge _397) begin
        if (_395)
            _719 <= _1370;
        else
            _719 <= _376;
    end
    assign _721 = _719 == _1370;
    assign _963 = _846[61:58];
    always @* begin
        case (_963)
        0:
            _964 <= vdd;
        1:
            _964 <= _721;
        2:
            _964 <= _725;
        3:
            _964 <= _729;
        4:
            _964 <= _731;
        5:
            _964 <= _733;
        6:
            _964 <= f_flag6;
        7:
            _964 <= _751;
        8:
            _964 <= _756;
        9:
            _964 <= _759;
        10:
            _964 <= _762;
        11:
            _964 <= _765;
        12:
            _964 <= _770;
        13:
            _964 <= _773;
        14:
            _964 <= _776;
        default:
            _964 <= _779;
        endcase
    end
    assign _966 = _964 ^ _965;
    assign _958 = _846[57:42];
    assign _960 = _958 == _1210;
    assign _949 = _895[57:42];
    assign _950 = { gnd,
                    _949 };
    assign _951 = _950 + _938;
    always @(posedge _397) begin
        if (_395)
            _954 <= _1280;
        else
            _954 <= _951;
    end
    assign _955 = _954 < _894;
    assign _956 = ~ _955;
    assign _945 = _846[41:26];
    assign _947 = _945 == _1320;
    assign _679 = _675 + _2335;
    assign _5141 = _675 + _2335;
    assign _5137 = _675 == _2627;
    assign _5138 = ~ _5137;
    assign _5135 = _455[0:0];
    assign _5139 = _5135 & _5138;
    assign _5142 = _5139 ? _5141 : _675;
    assign _5132 = _455[0:0];
    assign _5133 = ~ _5132;
    assign _5131 = f_chg_now[0:0];
    assign _5134 = _5131 & _5133;
    assign _5144 = _5134 ? _2335 : _5142;
    assign _5128 = _419 == _1362;
    assign _5130 = _5128 ? _1221 : _675;
    assign _5127 = _419 == _1361;
    assign _5145 = _5127 ? _5144 : _5130;
    assign _377 = _5145;
    always @(posedge _397) begin
        if (_395)
            _675 <= _1221;
        else
            _675 <= _377;
    end
    assign _677 = _675 == _2627;
    assign _680 = _677 ? _675 : _679;
    assign _670 = _455[0:0];
    assign _671 = ~ _670;
    assign _669 = f_chg_now[0:0];
    assign _672 = _669 & _671;
    assign _682 = _672 ? _2335 : _680;
    assign _666 = f_changed_all[0:0];
    assign _667 = f_in_fetch & _666;
    assign _683 = _667 ? _682 : _1221;
    assign _929 = _899[0:0];
    assign _931 = _929 ? _683 : _1221;
    assign _658 = _654 + _2335;
    assign _5160 = _654 + _2335;
    assign _5156 = _654 == _2627;
    assign _5157 = ~ _5156;
    assign _5154 = _455[1:1];
    assign _5158 = _5154 & _5157;
    assign _5161 = _5158 ? _5160 : _654;
    assign _5151 = _455[1:1];
    assign _5152 = ~ _5151;
    assign _5150 = f_chg_now[1:1];
    assign _5153 = _5150 & _5152;
    assign _5163 = _5153 ? _2335 : _5161;
    assign _5147 = _419 == _1362;
    assign _5149 = _5147 ? _1221 : _654;
    assign _5146 = _419 == _1361;
    assign _5164 = _5146 ? _5163 : _5149;
    assign _378 = _5164;
    always @(posedge _397) begin
        if (_395)
            _654 <= _1221;
        else
            _654 <= _378;
    end
    assign _656 = _654 == _2627;
    assign _659 = _656 ? _654 : _658;
    assign _649 = _455[1:1];
    assign _650 = ~ _649;
    assign _648 = f_chg_now[1:1];
    assign _651 = _648 & _650;
    assign _661 = _651 ? _2335 : _659;
    assign _645 = f_changed_all[1:1];
    assign _646 = f_in_fetch & _645;
    assign _662 = _646 ? _661 : _1221;
    assign _926 = _899[1:1];
    assign _928 = _926 ? _662 : _1221;
    assign _932 = _928 < _931;
    assign _933 = _932 ? _931 : _928;
    assign _635 = _631 + _2335;
    assign _5179 = _631 + _2335;
    assign _5175 = _631 == _2627;
    assign _5176 = ~ _5175;
    assign _5173 = _455[2:2];
    assign _5177 = _5173 & _5176;
    assign _5180 = _5177 ? _5179 : _631;
    assign _5170 = _455[2:2];
    assign _5171 = ~ _5170;
    assign _5169 = f_chg_now[2:2];
    assign _5172 = _5169 & _5171;
    assign _5182 = _5172 ? _2335 : _5180;
    assign _5166 = _419 == _1362;
    assign _5168 = _5166 ? _1221 : _631;
    assign _5165 = _419 == _1361;
    assign _5183 = _5165 ? _5182 : _5168;
    assign _379 = _5183;
    always @(posedge _397) begin
        if (_395)
            _631 <= _1221;
        else
            _631 <= _379;
    end
    assign _633 = _631 == _2627;
    assign _636 = _633 ? _631 : _635;
    assign _626 = _455[2:2];
    assign _627 = ~ _626;
    assign _625 = f_chg_now[2:2];
    assign _628 = _625 & _627;
    assign _638 = _628 ? _2335 : _636;
    assign _622 = f_changed_all[2:2];
    assign _623 = f_in_fetch & _622;
    assign _639 = _623 ? _638 : _1221;
    assign _921 = _899[2:2];
    assign _923 = _921 ? _639 : _1221;
    assign _614 = _610 + _2335;
    assign _5198 = _610 + _2335;
    assign _5194 = _610 == _2627;
    assign _5195 = ~ _5194;
    assign _5192 = _455[3:3];
    assign _5196 = _5192 & _5195;
    assign _5199 = _5196 ? _5198 : _610;
    assign _5189 = _455[3:3];
    assign _5190 = ~ _5189;
    assign _5188 = f_chg_now[3:3];
    assign _5191 = _5188 & _5190;
    assign _5201 = _5191 ? _2335 : _5199;
    assign _5185 = _419 == _1362;
    assign _5187 = _5185 ? _1221 : _610;
    assign _5184 = _419 == _1361;
    assign _5202 = _5184 ? _5201 : _5187;
    assign _380 = _5202;
    always @(posedge _397) begin
        if (_395)
            _610 <= _1221;
        else
            _610 <= _380;
    end
    assign _612 = _610 == _2627;
    assign _615 = _612 ? _610 : _614;
    assign _605 = _455[3:3];
    assign _606 = ~ _605;
    assign _604 = f_chg_now[3:3];
    assign _607 = _604 & _606;
    assign _617 = _607 ? _2335 : _615;
    assign _601 = f_changed_all[3:3];
    assign _602 = f_in_fetch & _601;
    assign _618 = _602 ? _617 : _1221;
    assign _918 = _899[3:3];
    assign _920 = _918 ? _618 : _1221;
    assign _924 = _920 < _923;
    assign _925 = _924 ? _923 : _920;
    assign _934 = _925 < _933;
    assign _935 = _934 ? _933 : _925;
    assign _589 = _585 + _2335;
    assign _5217 = _585 + _2335;
    assign _5213 = _585 == _2627;
    assign _5214 = ~ _5213;
    assign _5211 = _455[4:4];
    assign _5215 = _5211 & _5214;
    assign _5218 = _5215 ? _5217 : _585;
    assign _5208 = _455[4:4];
    assign _5209 = ~ _5208;
    assign _5207 = f_chg_now[4:4];
    assign _5210 = _5207 & _5209;
    assign _5220 = _5210 ? _2335 : _5218;
    assign _5204 = _419 == _1362;
    assign _5206 = _5204 ? _1221 : _585;
    assign _5203 = _419 == _1361;
    assign _5221 = _5203 ? _5220 : _5206;
    assign _381 = _5221;
    always @(posedge _397) begin
        if (_395)
            _585 <= _1221;
        else
            _585 <= _381;
    end
    assign _587 = _585 == _2627;
    assign _590 = _587 ? _585 : _589;
    assign _580 = _455[4:4];
    assign _581 = ~ _580;
    assign _579 = f_chg_now[4:4];
    assign _582 = _579 & _581;
    assign _592 = _582 ? _2335 : _590;
    assign _576 = f_changed_all[4:4];
    assign _577 = f_in_fetch & _576;
    assign _593 = _577 ? _592 : _1221;
    assign _911 = _899[4:4];
    assign _913 = _911 ? _593 : _1221;
    assign _568 = _564 + _2335;
    assign _5236 = _564 + _2335;
    assign _5232 = _564 == _2627;
    assign _5233 = ~ _5232;
    assign _5230 = _455[5:5];
    assign _5234 = _5230 & _5233;
    assign _5237 = _5234 ? _5236 : _564;
    assign _5227 = _455[5:5];
    assign _5228 = ~ _5227;
    assign _5226 = f_chg_now[5:5];
    assign _5229 = _5226 & _5228;
    assign _5239 = _5229 ? _2335 : _5237;
    assign _5223 = _419 == _1362;
    assign _5225 = _5223 ? _1221 : _564;
    assign _5222 = _419 == _1361;
    assign _5240 = _5222 ? _5239 : _5225;
    assign _382 = _5240;
    always @(posedge _397) begin
        if (_395)
            _564 <= _1221;
        else
            _564 <= _382;
    end
    assign _566 = _564 == _2627;
    assign _569 = _566 ? _564 : _568;
    assign _559 = _455[5:5];
    assign _560 = ~ _559;
    assign _558 = f_chg_now[5:5];
    assign _561 = _558 & _560;
    assign _571 = _561 ? _2335 : _569;
    assign _555 = f_changed_all[5:5];
    assign _556 = f_in_fetch & _555;
    assign _572 = _556 ? _571 : _1221;
    assign _908 = _899[5:5];
    assign _910 = _908 ? _572 : _1221;
    assign _914 = _910 < _913;
    assign _915 = _914 ? _913 : _910;
    assign _545 = _541 + _2335;
    assign _5255 = _541 + _2335;
    assign _5251 = _541 == _2627;
    assign _5252 = ~ _5251;
    assign _5249 = _455[6:6];
    assign _5253 = _5249 & _5252;
    assign _5256 = _5253 ? _5255 : _541;
    assign _5246 = _455[6:6];
    assign _5247 = ~ _5246;
    assign _5245 = f_chg_now[6:6];
    assign _5248 = _5245 & _5247;
    assign _5258 = _5248 ? _2335 : _5256;
    assign _5242 = _419 == _1362;
    assign _5244 = _5242 ? _1221 : _541;
    assign _5241 = _419 == _1361;
    assign _5259 = _5241 ? _5258 : _5244;
    assign _383 = _5259;
    always @(posedge _397) begin
        if (_395)
            _541 <= _1221;
        else
            _541 <= _383;
    end
    assign _543 = _541 == _2627;
    assign _546 = _543 ? _541 : _545;
    assign _536 = _455[6:6];
    assign _537 = ~ _536;
    assign _535 = f_chg_now[6:6];
    assign _538 = _535 & _537;
    assign _548 = _538 ? _2335 : _546;
    assign _532 = f_changed_all[6:6];
    assign _533 = f_in_fetch & _532;
    assign _549 = _533 ? _548 : _1221;
    assign _903 = _899[6:6];
    assign _905 = _903 ? _549 : _1221;
    assign _524 = _520 + _2335;
    assign _5274 = _520 + _2335;
    assign _5270 = _520 == _2627;
    assign _5271 = ~ _5270;
    assign _5268 = _455[7:7];
    assign _5272 = _5268 & _5271;
    assign _5275 = _5272 ? _5274 : _520;
    assign _5265 = _455[7:7];
    assign _5266 = ~ _5265;
    assign _5264 = f_chg_now[7:7];
    assign _5267 = _5264 & _5266;
    assign _5277 = _5267 ? _2335 : _5275;
    assign _5261 = _419 == _1362;
    assign _5263 = _5261 ? _1221 : _520;
    assign _5260 = _419 == _1361;
    assign _5278 = _5260 ? _5277 : _5263;
    assign _384 = _5278;
    always @(posedge _397) begin
        if (_395)
            _520 <= _1221;
        else
            _520 <= _384;
    end
    assign _522 = _520 == _2627;
    assign _525 = _522 ? _520 : _524;
    assign _515 = _455[7:7];
    assign _516 = ~ _515;
    assign _514 = f_chg_now[7:7];
    assign _517 = _514 & _516;
    assign _527 = _517 ? _2335 : _525;
    assign _511 = f_changed_all[7:7];
    assign _512 = f_in_fetch & _511;
    assign _528 = _512 ? _527 : _1221;
    assign _899 = _895[23:16];
    assign _900 = _899[7:7];
    assign _902 = _900 ? _528 : _1221;
    assign _906 = _902 < _905;
    assign _907 = _906 ? _905 : _902;
    assign _916 = _907 < _915;
    assign _917 = _916 ? _915 : _907;
    assign _936 = _917 < _935;
    assign _937 = _936 ? _935 : _917;
    assign _938 = { _1264,
                    _937 };
    assign _5281 = f_beat == _2335;
    assign _5282 = _5281 ? _389 : _433;
    assign _5279 = _419 == _1361;
    assign _5283 = _5279 ? _5282 : _433;
    assign _385 = _5283;
    always @(posedge _397) begin
        if (_395)
            _433 <= _423;
        else
            _433 <= _385;
    end
    assign _500 = f_beat == _2335;
    assign _501 = f_in_fetch & _500;
    assign _502 = _501 ? _389 : _433;
    assign _5286 = f_beat == _2322;
    assign _5287 = _5286 ? _389 : _430;
    assign _5284 = _419 == _1361;
    assign _5288 = _5284 ? _5287 : _430;
    assign _386 = _5288;
    always @(posedge _397) begin
        if (_395)
            _430 <= _423;
        else
            _430 <= _386;
    end
    assign _496 = f_beat == _2322;
    assign _497 = f_in_fetch & _496;
    assign _498 = _497 ? _389 : _430;
    assign _5291 = f_beat == _2633;
    assign _5292 = _5291 ? _389 : _427;
    assign _5289 = _419 == _1361;
    assign _5293 = _5289 ? _5292 : _427;
    assign _387 = _5293;
    always @(posedge _397) begin
        if (_395)
            _427 <= _423;
        else
            _427 <= _387;
    end
    assign _492 = f_beat == _2633;
    assign _493 = f_in_fetch & _492;
    assign _494 = _493 ? _389 : _427;
    assign _389 = ram_rec_rdata;
    assign _488 = f_beat == _2323;
    assign _489 = f_in_fetch & _488;
    assign _490 = _489 ? _389 : _424;
    assign _503 = { _490,
                    _494,
                    _498,
                    _502 };
    assign _895 = _503[287:176];
    assign _896 = _895[41:26];
    assign _897 = { gnd,
                    _896 };
    assign _939 = _897 + _938;
    always @(posedge _397) begin
        if (_395)
            _942 <= _1280;
        else
            _942 <= _939;
    end
    assign gnd = 1'b0;
    assign _894 = { gnd,
                    _891 };
    assign _943 = _894 < _942;
    assign _944 = ~ _943;
    assign _948 = _944 | _947;
    assign _957 = _948 & _956;
    assign _5321 = _476 + _5357;
    assign _5317 = _476 == _1210;
    assign _5318 = ~ _5317;
    assign _5319 = _5315 & _5318;
    assign _5322 = _5319 ? _5321 : _476;
    assign _5301 = _5300[2:2];
    assign _5302 = _2465 & _5301;
    assign _5324 = _5302 ? _1320 : _5322;
    assign _5326 = _2662 ? _1320 : _5324;
    assign _390 = _5326;
    always @(posedge _397) begin
        if (_395)
            _476 <= _1320;
        else
            _476 <= _390;
    end
    assign _5338 = _473 + _5357;
    assign _5334 = _473 == _1210;
    assign _5335 = ~ _5334;
    assign _5313 = 9'b111111111;
    assign _5314 = _5306 == _5313;
    assign _5311 = 6'b111111;
    assign _5310 = _5306[5:0];
    assign _5312 = _5310 == _5311;
    assign _5305 = 9'b000000000;
    assign _5327 = 9'b000000001;
    assign _5328 = _5306 + _5327;
    assign _5330 = _2662 ? _5305 : _5328;
    assign _391 = _5330;
    always @(posedge _397) begin
        if (_395)
            _5306 <= _5305;
        else
            _5306 <= _391;
    end
    assign _5307 = _5306[2:0];
    assign _5309 = _5307 == _2627;
    assign _5303 = _841[63:62];
    always @* begin
        case (_5303)
        0:
            _5315 <= vdd;
        1:
            _5315 <= _5309;
        2:
            _5315 <= _5312;
        default:
            _5315 <= _5314;
        endcase
    end
    assign _5336 = _5315 & _5335;
    assign _5339 = _5336 ? _5338 : _473;
    assign _5331 = _5300[1:1];
    assign _5332 = _2465 & _5331;
    assign _5341 = _5332 ? _1320 : _5339;
    assign _5343 = _2662 ? _1320 : _5341;
    assign _392 = _5343;
    always @(posedge _397) begin
        if (_395)
            _473 <= _1320;
        else
            _473 <= _392;
    end
    assign _890 = _846[25:24];
    always @* begin
        case (_890)
        0:
            _891 <= _470;
        1:
            _891 <= _473;
        2:
            _891 <= _476;
        default:
            _891 <= _476;
        endcase
    end
    assign _893 = _891 == _1210;
    assign _961 = _893 ? _960 : _957;
    always @(posedge _397) begin
        if (_395)
            _458 <= _1370;
        else
            _458 <= _442;
    end
    assign f_chg_now = _442 ^ _458;
    assign _5345 = _419 == _1362;
    assign _5347 = _5345 ? _1370 : _455;
    assign _5344 = _419 == _1361;
    assign _5348 = _5344 ? f_changed_all : _5347;
    assign _5350 = _2662 ? _1370 : _5348;
    assign _393 = _5350;
    always @(posedge _397) begin
        if (_395)
            _455 <= _1370;
        else
            _455 <= _393;
    end
    assign f_changed_all = _455 | f_chg_now;
    assign _884 = f_changed_all & f_chgmask1;
    assign _886 = _884 == _1370;
    assign _887 = ~ _886;
    assign f_chgmask1 = _846[23:16];
    assign _883 = f_chgmask1 == _1370;
    assign _888 = _883 | _887;
    assign _877 = _846[7:0];
    assign _875 = _846[15:8];
    assign vdd = 1'b1;
    assign _395 = clear;
    assign _397 = clock;
    assign _399 = pins_in;
    always @(posedge _397) begin
        if (_395)
            _439 <= _1370;
        else
            _439 <= _399;
    end
    always @(posedge _397) begin
        if (_395)
            _442 <= _1370;
        else
            _442 <= _439;
    end
    assign _876 = _442 ^ _875;
    assign _878 = _876 & _877;
    assign _880 = _878 == _1370;
    assign _846 = _434[287:176];
    assign f_valid1 = _846[111:111];
    assign _881 = f_valid1 & _880;
    assign _889 = _881 & _888;
    assign _962 = _889 & _961;
    assign _967 = _962 & _966;
    assign _1006 = _967 & _1005;
    assign _1007 = f_in_eval & _1006;
    assign _1011 = _1007 & _1010;
    assign f_fire1 = _1011 & _873;
    assign _1155 = f_fire1 ? _1361 : _1153;
    assign f_winner = f_fire0 ? _3360 : _1155;
    always @* begin
        case (f_winner)
        0:
            _5298 <= _5294;
        1:
            _5298 <= _5295;
        2:
            _5298 <= _5296;
        default:
            _5298 <= _5297;
        endcase
    end
    assign _5300 = _2464 ? _5299 : _5298;
    assign _5351 = _5300[0:0];
    assign _2463 = f_beat == _2323;
    assign f_in_fetch = _419 == _1361;
    assign _2464 = f_in_fetch & _2463;
    assign _2465 = _2464 | _1337;
    assign _5352 = _2465 & _5351;
    assign _5361 = _5352 ? _1320 : _5359;
    assign _5363 = _2662 ? _1320 : _5361;
    assign _400 = _5363;
    always @(posedge _397) begin
        if (_395)
            _470 <= _1320;
        else
            _470 <= _400;
    end
    assign _2716 = _841[33:32];
    always @* begin
        case (_2716)
        0:
            _2717 <= _470;
        1:
            _2717 <= _473;
        2:
            _2717 <= _476;
        default:
            _2717 <= _476;
        endcase
    end
    assign _2715 = _841[49:34];
    assign _2718 = _2715 < _2717;
    assign _841 = _434[63:0];
    assign _2713 = _841[31:31];
    assign _2711 = ~ _1337;
    assign _2712 = f_in_eval & _2711;
    assign _2714 = _2712 & _2713;
    assign _2719 = _2714 & _2718;
    assign _2724 = _2719 & _2723;
    assign _2732 = _2724 | f_unexp_now;
    assign f_viol_now = _2732 | f_amb_now;
    assign _5369 = f_viol_now ? _5368 : f_beat;
    assign _5372 = _1337 ? _5371 : _5369;
    assign _5365 = _419 == _1362;
    assign _5373 = _5365 ? _5372 : f_beat;
    assign _5364 = _419 == _1361;
    assign _5376 = _5364 ? _5375 : _5373;
    assign _5378 = _2662 ? _1221 : _5376;
    assign _401 = _5378;
    always @(posedge _397) begin
        if (_395)
            f_beat <= _1221;
        else
            f_beat <= _401;
    end
    assign _5381 = f_beat == _2323;
    assign _5382 = _5381 ? _389 : _424;
    assign _5379 = _419 == _1361;
    assign _5383 = _5379 ? _5382 : _424;
    assign _402 = _5383;
    always @(posedge _397) begin
        if (_395)
            _424 <= _423;
        else
            _424 <= _402;
    end
    assign _434 = { _424,
                    _427,
                    _430,
                    _433 };
    assign _435 = _434[175:64];
    assign f_valid0 = _435[111:111];
    assign _449 = f_valid0 & _448;
    assign _466 = _449 & _465;
    assign _715 = _466 & _714;
    assign _783 = _715 & _782;
    assign _830 = _783 & _829;
    assign f_in_eval = _419 == _1362;
    assign _831 = f_in_eval & _830;
    assign _840 = _831 & _839;
    assign f_fire0 = _840 & _873;
    assign _1241 = f_fire0 | f_fire1;
    assign _1242 = _1241 | f_fire2;
    assign _1337 = _1242 | f_fire3;
    assign _5402 = _1337 ? _5401 : _5399;
    assign _5387 = _419 == _2736;
    assign _5389 = _5387 ? _3360 : _419;
    assign _5385 = _419 == _1362;
    assign _5403 = _5385 ? _5402 : _5389;
    assign _5384 = _419 == _1361;
    assign _5406 = _5384 ? _5405 : _5403;
    assign _404 = host_stop;
    assign _5408 = _404 ? _3360 : _5406;
    assign _5410 = _2662 ? _1361 : _5408;
    assign _405 = _5410;
    always @(posedge _397) begin
        if (_395)
            _419 <= _3360;
        else
            _419 <= _405;
    end
    assign _1395 = _419 == _3360;
    assign _407 = host_verify;
    assign _3517 = _407 & _1395;
    assign _3519 = _3517 & _3518;
    assign _5412 = _3519 ? _2584 : f_sweeping;
    assign _5422 = f_sweeping ? _5421 : _5412;
    assign _408 = _5422;
    always @(posedge _397) begin
        if (_395)
            f_sweeping <= _1213;
        else
            f_sweeping <= _408;
    end
    assign _5435 = f_sweeping ? _5434 : _5428;
    assign _409 = _5435;
    always @(posedge _397) begin
        if (_395)
            f_image_valid <= _1213;
        else
            f_image_valid <= _409;
    end
    assign _411 = host_start;
    assign _2661 = _411 & f_image_valid;
    assign _2662 = _2661 & _2612;
    assign _5459 = _2662 ? _1370 : _5457;
    assign _412 = _5459;
    always @(posedge _397) begin
        if (_395)
            f_pout <= _1370;
        else
            f_pout <= _412;
    end
    assign _3442 = f_pout[7:7];
    assign _414 = host_pin_src;
    assign _3438 = _414[23:21];
    always @* begin
        case (_3438)
        0:
            _3449 <= _3442;
        1:
            _3449 <= f_lane0_out;
        2:
            _3449 <= _3443;
        3:
            _3449 <= _3444;
        4:
            _3449 <= _3446;
        5:
            _3449 <= f_lane1_out;
        6:
            _3449 <= _3447;
        default:
            _3449 <= _3448;
        endcase
    end
    assign _3513 = { _3449,
                     _3458,
                     _3467,
                     _3476,
                     _3485,
                     _3494,
                     _3503,
                     _3512 };
    assign _5461 = _3513 & _5460;
    assign pins_out = _5461;
    assign pins_oe = _3516;
    assign st_running = _3373;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1345;
    assign st_accepting = _3372;
    assign st_taken = _3370;
    assign st_taken_edge = _3367;
    assign st_viol = _3364;
    assign st_viol_kind = _3361;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2392;
    assign st_tx_empty = _731;
    assign st_rx_data = _3356;
    assign st_rx_empty = _3147;
    assign st_vlog_data = _3145;
    assign st_vlog_empty = _2760;
    assign st_cov_rdata = _2768;
    assign st_irq = _2764;
    assign st_halted_viol = _2697;
    assign st_rx_overflow = _2690;
    assign st_vlog_overflow = _2672;
    assign st_cov_overrun = _2665;
    assign st_host_err = _2646;
    assign st_host_err_cause = _2651;
    assign st_lane_active = _2591;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2583;
    assign st_drops = _2533;
    assign st_lane_status = _2387;
    assign st_pkt_busy = _246;
    assign st_pkt_rdata = _2277;
    assign st_pkt_cnt = _2271;
    assign st_spec_locs = _1418;
    assign ram_rec_addr = _2270;
    assign ram_rec_re = _2253;
    assign ram_rec_we = _2187;
    assign ram_rec_wdata = _2186;
    assign ram_cov_addr = _1414;
    assign ram_cov_re = _1409;
    assign ram_cov_we = _1406;
    assign ram_cov_wdata = _1393;

endmodule
