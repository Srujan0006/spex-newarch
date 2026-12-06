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

    wire [11:0] _1451;
    wire _1448;
    wire _1449;
    wire [11:0] _1450;
    wire _1452;
    wire [11:0] _1453;
    wire [11:0] _1454;
    wire [11:0] _1440;
    wire [11:0] _1297;
    wire [11:0] _1294;
    wire [12:0] _1291;
    wire [9:0] _1288;
    wire [12:0] _1289;
    wire [12:0] _1290;
    wire [2:0] _1284;
    reg [2:0] _1264;
    wire [2:0] _1;
    reg [2:0] _1285;
    wire [12:0] _1286;
    wire [12:0] _1271;
    wire [12:0] _1270;
    wire [15:0] _1265;
    wire _1269;
    wire [12:0] _1272;
    wire [12:0] _2;
    reg [12:0] _1281;
    wire _1287;
    wire [12:0] _1292;
    wire [12:0] _1278;
    wire _1293;
    wire [11:0] _1296;
    wire _1276;
    wire [15:0] _1273;
    wire _1274;
    wire _3;
    reg _1277;
    wire [11:0] _1298;
    wire [11:0] _4;
    reg [11:0] _1441;
    wire [11:0] _1301;
    reg [1:0] _1267;
    reg [15:0] _1268;
    wire [15:0] _1299;
    wire _1300;
    wire [11:0] _1303;
    wire [11:0] _5;
    reg [11:0] _1438;
    wire _1442;
    wire _1443;
    wire [11:0] _1444;
    wire [11:0] _1435;
    wire _1445;
    wire [11:0] _1446;
    wire [7:0] _1433;
    wire _1434;
    wire [11:0] _1447;
    wire [7:0] _1431;
    wire [7:0] _1430;
    wire [1:0] _1425;
    wire [1:0] _1424;
    wire _1413;
    wire _1405;
    wire _1414;
    wire _6;
    reg _1423;
    wire [1:0] _1426;
    wire [6:0] _1420;
    wire [8:0] _1427;
    wire [7:0] _1418;
    wire [8:0] _1419;
    wire [8:0] _1428;
    wire _1429;
    wire [7:0] _1432;
    wire [31:0] _1455;
    wire [31:0] _8;
    wire [31:0] _1456;
    wire _1469;
    wire _1467;
    wire _1462;
    wire _1460;
    wire _1459;
    wire _1461;
    wire _1463;
    wire f_host_cov_we;
    wire _1471;
    wire _1470;
    wire _1472;
    wire [7:0] _12;
    reg [7:0] _1476;
    wire [7:0] _14;
    wire [7:0] _1473;
    wire [7:0] _1477;
    wire [127:0] _17;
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
    wire [7:0] _2186;
    wire [3:0] _2184;
    wire [3:0] _2183;
    wire _2185;
    wire [7:0] _2187;
    wire [7:0] _2181;
    wire [3:0] _2179;
    wire [3:0] _2178;
    wire _2180;
    wire [7:0] _2182;
    wire [7:0] _2176;
    wire [3:0] _2174;
    wire [3:0] _2173;
    wire _2175;
    wire [7:0] _2177;
    wire [7:0] _19;
    wire [7:0] _1495;
    wire [7:0] _20;
    reg [7:0] _1494;
    wire [7:0] _1835;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2156;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2171;
    wire [7:0] _2170;
    wire [3:0] _2168;
    wire [3:0] _2167;
    wire _2169;
    wire [7:0] _2172;
    wire [127:0] _2248;
    wire [127:0] _2249;
    wire _2250;
    wire _2304;
    wire _2315;
    wire _2251;
    wire _2316;
    wire [1:0] _2331;
    wire [7:0] _2332;
    wire [7:0] _2329;
    wire [7:0] _27;
    wire [7:0] _2324;
    wire [7:0] _2325;
    wire [7:0] _2330;
    wire [7:0] _2333;
    wire [23:0] _2334;
    wire [7:0] _2361;
    wire [7:0] _31;
    reg [7:0] _2340;
    wire [2:0] _2398;
    wire [2:0] _2399;
    wire [2:0] _2386;
    wire [2:0] _2385;
    wire [2:0] _2387;
    wire [2:0] _2388;
    wire [2:0] _2400;
    wire [2:0] _2402;
    wire [2:0] _2404;
    wire [2:0] _34;
    reg [2:0] _2384;
    wire [7:0] _2449;
    wire [2:0] _2442;
    wire [2:0] _2430;
    wire [2:0] _2431;
    wire [2:0] _2443;
    wire [2:0] _2445;
    wire [2:0] _2447;
    wire [2:0] _35;
    reg [2:0] _2427;
    wire [7:0] _2448;
    wire [15:0] _2450;
    wire [7:0] _2478;
    wire [7:0] _2479;
    wire _2475;
    wire _2476;
    wire _2467;
    wire _2464;
    wire _2465;
    wire _2461;
    wire _2458;
    wire _2459;
    wire _2460;
    wire _2462;
    wire _2466;
    wire _2468;
    wire _2457;
    wire _2469;
    wire _2470;
    wire _2477;
    wire [7:0] _2480;
    wire [7:0] _2482;
    wire [7:0] _37;
    reg [7:0] _2473;
    wire [7:0] _2518;
    wire _2514;
    wire _2515;
    wire _2506;
    wire _2503;
    wire _2504;
    wire _2500;
    wire _2497;
    wire _2498;
    wire _2499;
    wire _2501;
    wire _2505;
    wire _2507;
    wire _2456;
    wire _2495;
    wire _2496;
    wire _2508;
    wire _2509;
    wire _2516;
    wire [7:0] _2519;
    wire [7:0] _2521;
    wire [7:0] _38;
    reg [7:0] _2512;
    wire [7:0] _2578;
    wire _2574;
    wire _2575;
    wire _2568;
    wire _2569;
    wire _2576;
    wire [7:0] _2579;
    wire [7:0] _2581;
    wire [7:0] _39;
    reg [7:0] _2572;
    wire [7:0] _2593;
    wire _2589;
    wire _2590;
    wire _2591;
    wire [7:0] _2594;
    wire [7:0] _2596;
    wire [7:0] _40;
    reg [7:0] _2587;
    wire [7:0] _2609;
    wire _2605;
    wire _2606;
    wire _2607;
    wire [7:0] _2610;
    wire _42;
    wire [7:0] _2612;
    wire [7:0] _43;
    reg [7:0] _2603;
    wire [39:0] _2613;
    wire _2664;
    wire _2626;
    wire _2660;
    wire _2665;
    wire _2667;
    wire _45;
    reg _2663;
    wire [1:0] _2671;
    wire [2:0] _2732;
    wire [2:0] _2734;
    wire [2:0] _50;
    reg [2:0] _2731;
    wire _2727;
    wire [2:0] _2717;
    wire [2:0] _2713;
    wire [2:0] _2714;
    wire [2:0] _2718;
    wire [2:0] _2709;
    wire [2:0] _2708;
    wire [2:0] _2710;
    wire [2:0] _2707;
    wire [2:0] _2711;
    wire [2:0] _2719;
    wire _2702;
    wire _2698;
    wire _2699;
    wire _2700;
    wire _2701;
    wire _2703;
    wire _2704;
    wire _2693;
    wire _2694;
    wire _2695;
    wire _2685;
    wire _2686;
    wire [1:0] _53;
    wire _2683;
    wire _2684;
    wire _2687;
    wire _2696;
    wire _54;
    reg _1417;
    wire _2679;
    wire _2678;
    wire _2680;
    wire _2676;
    wire _56;
    wire _58;
    wire _2675;
    wire _2677;
    wire _2681;
    wire _2673;
    wire _2672;
    wire _2674;
    wire _2682;
    wire _2697;
    wire _2705;
    wire [2:0] _2720;
    wire _2722;
    wire _2723;
    wire _2728;
    wire _2736;
    wire _60;
    wire _2738;
    wire _61;
    reg _2726;
    wire [7:0] _63;
    reg [7:0] _1412;
    wire [7:0] _1409;
    wire _2598;
    wire _2599;
    wire _2739;
    wire _2740;
    wire _64;
    reg _1404;
    wire _66;
    wire _1401;
    wire _2597;
    wire _2600;
    wire _2747;
    wire _2749;
    wire _67;
    reg _2745;
    wire _2584;
    wire _2754;
    wire _2756;
    wire _69;
    reg _2752;
    wire _2757;
    wire f_pkt_drop1;
    wire _71;
    wire _2759;
    wire f_pkt_drop0;
    wire _72;
    wire _2766;
    wire _2764;
    wire _2566;
    wire _2559;
    wire _2567;
    wire _2493;
    wire _2489;
    wire _2494;
    wire _2761;
    wire _73;
    wire _2762;
    wire _2763;
    wire _2765;
    wire _2767;
    wire _2772;
    wire _2774;
    wire _74;
    reg _2770;
    wire _2778;
    wire _2779;
    wire _2784;
    wire _78;
    wire _2786;
    wire _2788;
    wire _79;
    reg _2782;
    wire _2817;
    wire _2819;
    wire _2815;
    wire _2821;
    wire _2822;
    wire _2823;
    wire _2790;
    wire _2824;
    wire _2826;
    wire _80;
    reg _2777;
    wire _2841;
    wire [4:0] _82;
    wire [5:0] _2834;
    wire _2835;
    wire _2836;
    wire _84;
    wire _2837;
    wire [4:0] _2829;
    wire [4:0] _2827;
    wire [4:0] _86;
    wire _2828;
    wire [4:0] _2830;
    wire [5:0] _2831;
    wire _2832;
    wire _2833;
    wire _2838;
    wire _2842;
    wire _2843;
    wire _2844;
    wire [31:0] _89;
    wire [31:0] _2847;
    wire _2845;
    wire _2846;
    wire [31:0] _2848;
    wire _3398;
    wire _3399;
    wire [47:0] _3396;
    reg [47:0] _3400;
    wire _3392;
    wire _3393;
    reg [47:0] _3394;
    wire _3386;
    wire _3387;
    reg [47:0] _3388;
    wire _3380;
    wire _3381;
    reg [47:0] _3382;
    wire _3374;
    wire _3375;
    reg [47:0] _3376;
    wire _3368;
    wire _3369;
    reg [47:0] _3370;
    wire _3362;
    wire _3363;
    reg [47:0] _3364;
    wire [2:0] _2855;
    wire [2:0] _2856;
    wire [2:0] _92;
    reg [2:0] _2853;
    wire _3356;
    wire _3357;
    wire [2:0] _3323;
    wire [28:0] _2864;
    wire [28:0] _2863;
    wire [28:0] _2866;
    wire [28:0] _2867;
    wire [2:0] _2860;
    wire _2862;
    wire [28:0] _2868;
    wire [28:0] _93;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3321;
    wire [2:0] _2886;
    wire _2882;
    wire _2883;
    wire _2880;
    wire _2884;
    wire [2:0] _2887;
    wire _2877;
    wire _2878;
    wire _2875;
    wire _2874;
    wire _2876;
    wire _2879;
    wire [2:0] _2889;
    wire _2870;
    wire [2:0] _2890;
    wire [2:0] _94;
    reg [2:0] _2873;
    wire _3312;
    wire [2:0] _3314;
    wire [2:0] _2907;
    wire _2903;
    wire _2904;
    wire _2901;
    wire _2905;
    wire [2:0] _2908;
    wire _2898;
    wire _2899;
    wire _2896;
    wire _2895;
    wire _2897;
    wire _2900;
    wire [2:0] _2910;
    wire _2891;
    wire [2:0] _2911;
    wire [2:0] _95;
    reg [2:0] _2894;
    wire _3309;
    wire [2:0] _3311;
    wire [2:0] _3315;
    wire [2:0] _2928;
    wire _2924;
    wire _2925;
    wire _2922;
    wire _2926;
    wire [2:0] _2929;
    wire _2919;
    wire _2920;
    wire _2917;
    wire _2916;
    wire _2918;
    wire _2921;
    wire [2:0] _2931;
    wire _2912;
    wire [2:0] _2932;
    wire [2:0] _96;
    reg [2:0] _2915;
    wire _3305;
    wire [2:0] _3307;
    wire [2:0] _2949;
    wire _2945;
    wire _2946;
    wire _2943;
    wire _2947;
    wire [2:0] _2950;
    wire _2940;
    wire _2941;
    wire _2938;
    wire _2937;
    wire _2939;
    wire _2942;
    wire [2:0] _2952;
    wire _2933;
    wire [2:0] _2953;
    wire [2:0] _97;
    reg [2:0] _2936;
    wire _3302;
    wire [2:0] _3304;
    wire [2:0] _3308;
    wire [2:0] _3316;
    wire [2:0] _2970;
    wire _2966;
    wire _2967;
    wire _2964;
    wire _2968;
    wire [2:0] _2971;
    wire _2961;
    wire _2962;
    wire _2959;
    wire _2958;
    wire _2960;
    wire _2963;
    wire [2:0] _2973;
    wire _2954;
    wire [2:0] _2974;
    wire [2:0] _98;
    reg [2:0] _2957;
    wire _3297;
    wire [2:0] _3299;
    wire [2:0] _2991;
    wire _2987;
    wire _2988;
    wire _2985;
    wire _2989;
    wire [2:0] _2992;
    wire _2982;
    wire _2983;
    wire _2980;
    wire _2979;
    wire _2981;
    wire _2984;
    wire [2:0] _2994;
    wire _2975;
    wire [2:0] _2995;
    wire [2:0] _99;
    reg [2:0] _2978;
    wire _3294;
    wire [2:0] _3296;
    wire [2:0] _3300;
    wire [2:0] _3012;
    wire _3008;
    wire _3009;
    wire _3006;
    wire _3010;
    wire [2:0] _3013;
    wire _3003;
    wire _3004;
    wire _3001;
    wire _3000;
    wire _3002;
    wire _3005;
    wire [2:0] _3015;
    wire _2996;
    wire [2:0] _3016;
    wire [2:0] _100;
    reg [2:0] _2999;
    wire _3290;
    wire [2:0] _3292;
    wire [2:0] _3033;
    wire _3029;
    wire _3030;
    wire _3027;
    wire _3031;
    wire [2:0] _3034;
    wire _3024;
    wire _3025;
    wire _3022;
    wire _3021;
    wire _3023;
    wire _3026;
    wire [2:0] _3036;
    wire _3017;
    wire [2:0] _3037;
    wire [2:0] _101;
    reg [2:0] _3020;
    wire _3287;
    wire [2:0] _3289;
    wire [2:0] _3293;
    wire [2:0] _3301;
    wire [2:0] _3317;
    wire _3282;
    wire _3281;
    wire _3283;
    wire _3279;
    wire _3278;
    wire _3280;
    wire _3284;
    wire _3275;
    wire _3274;
    wire _3276;
    wire _3272;
    wire _3271;
    wire _3273;
    wire _3277;
    wire _3285;
    wire [2:0] _3318;
    wire [2:0] _3055;
    wire _3051;
    wire _3052;
    wire _3049;
    wire _3053;
    wire [2:0] _3056;
    wire _3046;
    wire _3047;
    wire _3045;
    wire _3048;
    wire [2:0] _3058;
    wire _3039;
    wire [2:0] _3044;
    wire _3038;
    wire [2:0] _3059;
    wire [2:0] _102;
    reg [2:0] _3042;
    wire _3260;
    wire _3259;
    wire _3261;
    wire [2:0] _3263;
    wire [2:0] _3077;
    wire _3073;
    wire _3074;
    wire _3071;
    wire _3075;
    wire [2:0] _3078;
    wire _3068;
    wire _3069;
    wire _3067;
    wire _3070;
    wire [2:0] _3080;
    wire _3061;
    wire [2:0] _3066;
    wire _3060;
    wire [2:0] _3081;
    wire [2:0] _103;
    reg [2:0] _3064;
    wire _3255;
    wire _3254;
    wire _3256;
    wire [2:0] _3258;
    wire _3264;
    wire [2:0] _3265;
    wire [2:0] _3099;
    wire _3095;
    wire _3096;
    wire _3093;
    wire _3097;
    wire [2:0] _3100;
    wire _3090;
    wire _3091;
    wire _3089;
    wire _3092;
    wire [2:0] _3102;
    wire _3083;
    wire [2:0] _3088;
    wire _3082;
    wire [2:0] _3103;
    wire [2:0] _104;
    reg [2:0] _3086;
    wire _3248;
    wire _3247;
    wire _3249;
    wire [2:0] _3251;
    wire [2:0] _3121;
    wire _3117;
    wire _3118;
    wire _3115;
    wire _3119;
    wire [2:0] _3122;
    wire _3112;
    wire _3113;
    wire _3111;
    wire _3114;
    wire [2:0] _3124;
    wire _3105;
    wire [2:0] _3110;
    wire _3104;
    wire [2:0] _3125;
    wire [2:0] _105;
    reg [2:0] _3108;
    wire _3243;
    wire _3242;
    wire _3244;
    wire [2:0] _3246;
    wire _3252;
    wire [2:0] _3253;
    wire _3266;
    wire [2:0] _3267;
    wire [2:0] _3143;
    wire _3139;
    wire _3140;
    wire _3137;
    wire _3141;
    wire [2:0] _3144;
    wire _3134;
    wire _3135;
    wire _3133;
    wire _3136;
    wire [2:0] _3146;
    wire _3127;
    wire [2:0] _3132;
    wire _3126;
    wire [2:0] _3147;
    wire [2:0] _106;
    reg [2:0] _3130;
    wire _3234;
    wire _3233;
    wire _3235;
    wire [2:0] _3237;
    wire [2:0] _3165;
    wire _3161;
    wire _3162;
    wire _3159;
    wire _3163;
    wire [2:0] _3166;
    wire _3156;
    wire _3157;
    wire _3155;
    wire _3158;
    wire [2:0] _3168;
    wire _3149;
    wire [2:0] _3154;
    wire _3148;
    wire [2:0] _3169;
    wire [2:0] _107;
    reg [2:0] _3152;
    wire _3229;
    wire _3228;
    wire _3230;
    wire [2:0] _3232;
    wire _3238;
    wire [2:0] _3239;
    wire [2:0] _3187;
    wire _3183;
    wire _3184;
    wire _3181;
    wire _3185;
    wire [2:0] _3188;
    wire _3178;
    wire _3179;
    wire _3177;
    wire _3180;
    wire [2:0] _3190;
    wire _3171;
    wire [2:0] _3176;
    wire _3170;
    wire [2:0] _3191;
    wire [2:0] _108;
    reg [2:0] _3174;
    wire _3222;
    wire _3221;
    wire _3223;
    wire [2:0] _3225;
    wire [2:0] _3209;
    wire _3205;
    wire _3206;
    wire _3203;
    wire _3207;
    wire [2:0] _3210;
    wire _3200;
    wire _3201;
    wire _3199;
    wire _3202;
    wire [2:0] _3212;
    wire _3193;
    wire [2:0] _3198;
    wire _3192;
    wire [2:0] _3213;
    wire [2:0] _109;
    reg [2:0] _3196;
    wire _3217;
    wire _3216;
    wire _3218;
    wire [2:0] _3220;
    wire _3226;
    wire [2:0] _3227;
    wire _3240;
    wire [2:0] _3241;
    wire _3268;
    wire [2:0] _3269;
    wire [2:0] _3270;
    wire [2:0] _3319;
    wire [2:0] _3214;
    wire _3320;
    wire [28:0] _3322;
    wire [31:0] _3324;
    wire [47:0] _3328;
    reg [47:0] _3331;
    wire [47:0] _110;
    reg [47:0] _3358;
    wire [2:0] _3351;
    wire [3:0] _3341;
    wire [3:0] _3339;
    wire [3:0] _3342;
    wire _2583;
    wire _2849;
    reg _3334;
    wire _111;
    wire _2850;
    wire _3337;
    wire [3:0] _3343;
    reg [3:0] _3346;
    wire [3:0] _112;
    wire _2840;
    wire _3335;
    wire _114;
    wire _3336;
    wire [2:0] _3352;
    wire [2:0] _115;
    reg [2:0] _3349;
    reg [47:0] _3401;
    wire [4:0] _3608;
    wire _3609;
    wire _3610;
    reg [7:0] _3611;
    wire [4:0] _3602;
    wire _3603;
    wire _3604;
    reg [7:0] _3605;
    wire [4:0] _3596;
    wire _3597;
    wire _3598;
    reg [7:0] _3599;
    wire [4:0] _3590;
    wire _3591;
    wire _3592;
    reg [7:0] _3593;
    wire [4:0] _3584;
    wire _3585;
    wire _3586;
    reg [7:0] _3587;
    wire [4:0] _3578;
    wire _3579;
    wire _3580;
    reg [7:0] _3581;
    wire [4:0] _3572;
    wire _3573;
    wire _3574;
    reg [7:0] _3575;
    wire [4:0] _3566;
    wire _3567;
    wire _3568;
    reg [7:0] _3569;
    wire [4:0] _3560;
    wire _3561;
    wire _3562;
    reg [7:0] _3563;
    wire [4:0] _3554;
    wire _3555;
    wire _3556;
    reg [7:0] _3557;
    wire [4:0] _3548;
    wire _3549;
    wire _3550;
    reg [7:0] _3551;
    wire [4:0] _3542;
    wire _3543;
    wire _3544;
    reg [7:0] _3545;
    wire [4:0] _3536;
    wire _3537;
    wire _3538;
    reg [7:0] _3539;
    wire [4:0] _3530;
    wire _3531;
    wire _3532;
    reg [7:0] _3533;
    wire [4:0] _3524;
    wire _3525;
    wire _3526;
    reg [7:0] _3527;
    wire [4:0] _3518;
    wire _3519;
    wire _3520;
    reg [7:0] _3521;
    wire [4:0] _3512;
    wire _3513;
    wire _3514;
    reg [7:0] _3515;
    wire [4:0] _3506;
    wire _3507;
    wire _3508;
    reg [7:0] _3509;
    wire [4:0] _3500;
    wire _3501;
    wire _3502;
    reg [7:0] _3503;
    wire [4:0] _3494;
    wire _3495;
    wire _3496;
    reg [7:0] _3497;
    wire [4:0] _3488;
    wire _3489;
    wire _3490;
    reg [7:0] _3491;
    wire [4:0] _3482;
    wire _3483;
    wire _3484;
    reg [7:0] _3485;
    wire [4:0] _3476;
    wire _3477;
    wire _3478;
    reg [7:0] _3479;
    wire [4:0] _3470;
    wire _3471;
    wire _3472;
    reg [7:0] _3473;
    wire [4:0] _3464;
    wire _3465;
    wire _3466;
    reg [7:0] _3467;
    wire [4:0] _3458;
    wire _3459;
    wire _3460;
    reg [7:0] _3461;
    wire [4:0] _3452;
    wire _3453;
    wire _3454;
    reg [7:0] _3455;
    wire [4:0] _3446;
    wire _3447;
    wire _3448;
    reg [7:0] _3449;
    wire [4:0] _3440;
    wire _3441;
    wire _3442;
    reg [7:0] _3443;
    wire [4:0] _3434;
    wire _3435;
    wire _3436;
    reg [7:0] _3437;
    wire _3429;
    wire _3430;
    reg [7:0] _3431;
    wire [4:0] _3410;
    wire [4:0] _3411;
    wire [4:0] _118;
    reg [4:0] _3408;
    wire _3423;
    wire _3424;
    reg [7:0] _3425;
    wire [4:0] _3418;
    wire [4:0] _3419;
    wire [4:0] _119;
    reg [4:0] _3416;
    reg [7:0] _3612;
    wire [31:0] _3613;
    wire [31:0] _3614;
    wire [31:0] _123;
    reg [31:0] ts_reg;
    wire [1:0] _3616;
    wire [1:0] _3325;
    wire [1:0] _3327;
    reg [1:0] _3617;
    reg _3620;
    reg [1:0] _3623;
    reg _3626;
    wire _3627;
    wire _3628;
    wire _3629;
    wire [7:0] _3770;
    wire [7:0] _3771;
    wire [7:0] _3651;
    wire [7:0] _3649;
    wire [7:0] _3648;
    wire [7:0] _3647;
    wire [7:0] _3646;
    reg [7:0] _3650;
    wire [7:0] _3652;
    wire [7:0] _3653;
    wire [7:0] _3644;
    wire [7:0] _3645;
    wire [7:0] _3654;
    wire [7:0] _3688;
    wire [7:0] _3689;
    wire [7:0] _3691;
    wire [7:0] _3693;
    wire [7:0] _133;
    reg [7:0] f_poe;
    wire [7:0] _3772;
    wire [7:0] _136;
    wire [7:0] _5683;
    wire _3767;
    wire _3766;
    wire _3764;
    wire _3765;
    wire _3763;
    wire _3762;
    wire _3761;
    wire [2:0] _3760;
    reg _3768;
    wire _3758;
    wire _3757;
    wire _3755;
    wire _3756;
    wire _3754;
    wire _3753;
    wire _3752;
    wire [2:0] _3751;
    reg _3759;
    wire _3749;
    wire _3748;
    wire _3746;
    wire _3747;
    wire _3745;
    wire _3744;
    wire _3743;
    wire [2:0] _3742;
    reg _3750;
    wire _3740;
    wire _3739;
    wire _3737;
    wire _3738;
    wire _3736;
    wire _3735;
    wire _3734;
    wire [2:0] _3733;
    reg _3741;
    wire _3731;
    wire _3730;
    wire _3728;
    wire _3729;
    wire _3727;
    wire _3726;
    wire _3725;
    wire [2:0] _3724;
    reg _3732;
    wire _3722;
    wire _3721;
    wire _3719;
    wire _3720;
    wire _3718;
    wire _3717;
    wire _3716;
    wire [2:0] _3715;
    reg _3723;
    wire _3713;
    wire _3712;
    wire _3710;
    wire _3711;
    wire _3709;
    wire _3708;
    wire _3707;
    wire [2:0] _3706;
    reg _3714;
    wire _3704;
    wire _3703;
    wire _3701;
    wire _3702;
    wire _3700;
    wire _3699;
    wire [2:0] _5675;
    wire _5672;
    wire [1:0] _5673;
    wire [3:0] _5674;
    wire [6:0] _5676;
    wire [7:0] _5677;
    wire [7:0] _5678;
    wire _3685;
    wire _3684;
    wire _3683;
    wire _3681;
    wire _3682;
    wire _3679;
    wire _3680;
    wire _3676;
    wire _3677;
    wire _3678;
    wire _3673;
    wire _3674;
    wire _3675;
    wire _3670;
    wire _3669;
    wire _3671;
    wire _3668;
    wire _3672;
    wire [7:0] _3686;
    wire _3655;
    wire _3661;
    wire [7:0] _3687;
    wire [7:0] _5670;
    wire [7:0] _5666;
    wire [7:0] _5664;
    wire [7:0] _5663;
    wire [7:0] _5662;
    wire [7:0] _5661;
    reg [7:0] _5665;
    wire [7:0] _5667;
    wire [7:0] _5668;
    wire [7:0] _3642;
    wire [7:0] _3640;
    wire [7:0] _3639;
    wire [7:0] _3638;
    wire [7:0] _3637;
    reg [7:0] _3641;
    wire [7:0] _3643;
    wire [7:0] _5659;
    wire [7:0] _5660;
    wire [7:0] _5669;
    wire [7:0] _5671;
    wire [7:0] _5679;
    wire _3631;
    wire _3632;
    wire _3633;
    wire [7:0] _5680;
    wire [6:0] _2690;
    wire _2691;
    wire [6:0] _2688;
    wire _2689;
    wire _2692;
    wire [31:0] _138;
    wire [31:0] _5652;
    wire [31:0] _3884;
    wire [30:0] _3882;
    wire [31:0] _3883;
    wire [31:0] _3885;
    wire [30:0] _3879;
    wire [31:0] _3880;
    wire [30:0] _3872;
    wire [31:0] _3873;
    wire [31:0] _3875;
    wire [30:0] _3869;
    wire [31:0] _3870;
    wire [30:0] _3862;
    wire [31:0] _3863;
    wire [31:0] _3865;
    wire [30:0] _3859;
    wire [31:0] _3860;
    wire [30:0] _3852;
    wire [31:0] _3853;
    wire [31:0] _3855;
    wire [30:0] _3849;
    wire [31:0] _3850;
    wire [30:0] _3842;
    wire [31:0] _3843;
    wire [31:0] _3845;
    wire [30:0] _3839;
    wire [31:0] _3840;
    wire [30:0] _3832;
    wire [31:0] _3833;
    wire [31:0] _3835;
    wire [30:0] _3829;
    wire [31:0] _3830;
    wire [30:0] _3822;
    wire [31:0] _3823;
    wire [31:0] _3825;
    wire [30:0] _3819;
    wire [31:0] _3820;
    wire [30:0] _3812;
    wire [31:0] _3813;
    wire [31:0] _3815;
    wire [30:0] _3809;
    wire [31:0] _3810;
    wire [7:0] _3803;
    wire [7:0] _3802;
    wire [7:0] _3801;
    wire [7:0] _3800;
    wire [7:0] _3799;
    wire [7:0] _3798;
    wire [7:0] _3797;
    wire [7:0] _3796;
    wire [7:0] _3795;
    wire [7:0] _3794;
    wire [7:0] _3793;
    wire [7:0] _3792;
    wire [7:0] _3791;
    wire [7:0] _3790;
    wire [7:0] _3789;
    wire [7:0] _3788;
    wire [12:0] _3785;
    wire [12:0] _3786;
    wire [3:0] _3787;
    reg [7:0] _3804;
    wire [23:0] _3784;
    wire [31:0] _3805;
    wire _3782;
    wire _3783;
    wire [31:0] _3887;
    wire [31:0] _3780;
    wire [31:0] _3888;
    wire [31:0] _139;
    reg [31:0] _3778;
    wire [31:0] _3806;
    wire _3807;
    wire [31:0] _3816;
    wire _3817;
    wire [31:0] _3826;
    wire _3827;
    wire [31:0] _3836;
    wire _3837;
    wire [31:0] _3846;
    wire _3847;
    wire [31:0] _3856;
    wire _3857;
    wire [31:0] _3866;
    wire _3867;
    wire [31:0] _3876;
    wire _3877;
    wire [31:0] _3886;
    wire [31:0] _5653;
    wire f_sw_match;
    wire _5655;
    wire _5657;
    wire _5646;
    wire _5647;
    wire _5649;
    wire _5651;
    wire [12:0] _3892;
    wire [12:0] _3890;
    wire [12:0] _3893;
    wire [12:0] _140;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5642;
    wire _142;
    wire _5636;
    wire _5637;
    wire _5638;
    wire _5639;
    wire _5644;
    wire _3774;
    wire [1:0] _5628;
    wire [1:0] _5624;
    wire [1:0] _2816;
    wire _5615;
    wire [1:0] _5617;
    wire _5614;
    wire [1:0] _5619;
    wire _5613;
    wire [1:0] _5621;
    wire [1:0] _5622;
    wire [7:0] _1395;
    wire _1397;
    wire _1388;
    wire [15:0] _1383;
    wire _1384;
    wire _1385;
    wire _1382;
    wire _1386;
    wire _1389;
    wire [3:0] _1379;
    wire _1381;
    wire _1390;
    wire _1377;
    wire _1373;
    wire _1374;
    wire _1371;
    wire _1375;
    wire _1378;
    wire _1369;
    wire [15:0] _1364;
    wire _1365;
    wire _1362;
    wire _1366;
    wire _1360;
    wire _1367;
    wire _1370;
    wire [1:0] _1359;
    reg _1391;
    wire _1358;
    wire _1392;
    wire _1355;
    wire [3:0] _1353;
    reg _1354;
    wire _1356;
    wire [15:0] _1348;
    wire _1350;
    wire [16:0] _1343;
    wire [15:0] _1339;
    wire [16:0] _1340;
    wire [16:0] _1341;
    reg [16:0] _1344;
    wire _1345;
    wire _1346;
    wire [15:0] _1335;
    wire _1337;
    wire [13:0] _1327;
    wire [16:0] _1328;
    wire [15:0] _1325;
    wire [16:0] _1326;
    wire [16:0] _1329;
    reg [16:0] _1332;
    wire [16:0] _1324;
    wire _1333;
    wire _1334;
    wire _1338;
    wire _1347;
    wire [1:0] _1266;
    reg [15:0] _1321;
    wire _1323;
    wire _1351;
    wire [7:0] _1315;
    wire _1317;
    wire _1318;
    wire _1314;
    wire _1319;
    wire [7:0] _1308;
    wire [7:0] _1306;
    wire [7:0] _1307;
    wire [7:0] _1309;
    wire _1311;
    wire _1312;
    wire _1320;
    wire _1352;
    wire _1357;
    wire _1393;
    wire _1394;
    wire _1398;
    wire f_fire3;
    wire [7:0] _901;
    wire _903;
    wire _889;
    wire _885;
    wire _886;
    wire _883;
    wire _887;
    wire _890;
    wire [3:0] _880;
    wire _882;
    wire _891;
    wire _875;
    wire _871;
    wire _872;
    wire _869;
    wire _873;
    wire _876;
    wire _867;
    wire [15:0] _862;
    wire _863;
    wire _857;
    wire _864;
    wire _855;
    wire _865;
    wire _868;
    wire [1:0] _854;
    reg _892;
    wire _853;
    wire _893;
    wire _845;
    wire [3:0] _780;
    reg _844;
    wire _846;
    wire [15:0] _775;
    wire _777;
    wire [15:0] _766;
    wire [16:0] _767;
    wire [16:0] _768;
    reg [16:0] _771;
    wire _772;
    wire _773;
    wire [15:0] _762;
    wire _764;
    wire [16:0] _755;
    wire [15:0] _515;
    wire [16:0] _516;
    wire [16:0] _756;
    reg [16:0] _759;
    wire [16:0] _491;
    wire _760;
    wire _761;
    wire _765;
    wire _774;
    wire [1:0] _477;
    reg [15:0] _487;
    wire _489;
    wire _778;
    wire [7:0] _471;
    wire _473;
    wire _474;
    wire _462;
    wire _475;
    wire [7:0] _455;
    wire [7:0] _453;
    wire [7:0] _454;
    wire [7:0] _456;
    wire _458;
    wire [127:0] _433;
    wire [2:0] _5598;
    wire [5:0] _1407;
    wire [5:0] _144;
    wire [5:0] _3910;
    wire [5:0] _146;
    wire [5:0] _3897;
    wire [5:0] _147;
    reg [5:0] _3896;
    wire _3900;
    wire [5:0] _3901;
    wire [5:0] _3902;
    wire [5:0] _3911;
    wire _3898;
    wire [5:0] _3912;
    wire [5:0] _3913;
    wire [5:0] _148;
    reg [5:0] _1408;
    wire [5:0] _3906;
    wire [5:0] _3905;
    wire [5:0] _3904;
    wire [5:0] _3903;
    reg [5:0] _3907;
    wire _3908;
    wire _3909;
    wire [2:0] _5594;
    wire _5589;
    wire [2:0] _5591;
    wire [7:0] _2807;
    wire _2809;
    wire _2810;
    wire _2805;
    wire _2806;
    wire f_unexp_now;
    wire _3917;
    wire _3918;
    wire _3920;
    wire _3921;
    wire _3916;
    wire _3914;
    wire _3922;
    wire _149;
    reg _2802;
    wire _2803;
    wire [15:0] _5583;
    wire [15:0] _5579;
    wire [15:0] _5580;
    wire _5576;
    wire _5577;
    wire _5578;
    wire [15:0] _5581;
    wire [2:0] _5474;
    wire [2:0] _5472;
    wire [2:0] _5471;
    wire [2:0] _5470;
    wire [2:0] _5469;
    wire [7:0] _1209;
    wire _1211;
    wire _1202;
    wire _1198;
    wire _1199;
    wire _1196;
    wire _1200;
    wire _1203;
    wire [3:0] _1193;
    wire _1195;
    wire _1204;
    wire _1191;
    wire _1187;
    wire _1188;
    wire _1185;
    wire _1189;
    wire _1192;
    wire _1183;
    wire [15:0] _1178;
    wire _1179;
    wire _1173;
    wire _1180;
    wire _1171;
    wire _1181;
    wire _1184;
    wire [1:0] _1170;
    reg _1205;
    wire _1169;
    wire _1206;
    wire _1166;
    wire [3:0] _1164;
    reg _1165;
    wire _1167;
    wire [15:0] _1159;
    wire _1161;
    wire [15:0] _1150;
    wire [16:0] _1151;
    wire [16:0] _1152;
    reg [16:0] _1155;
    wire _1156;
    wire _1157;
    wire [15:0] _1146;
    wire _1148;
    wire [16:0] _1139;
    wire [15:0] _1097;
    wire [16:0] _1098;
    wire [16:0] _1140;
    reg [16:0] _1143;
    wire [16:0] _1095;
    wire _1144;
    wire _1145;
    wire _1149;
    wire _1158;
    wire [1:0] _1091;
    reg [15:0] _1092;
    wire _1094;
    wire _1162;
    wire [7:0] _1085;
    wire _1087;
    wire _1088;
    wire _1084;
    wire _1089;
    wire [7:0] _1078;
    wire [7:0] _1076;
    wire [7:0] _1077;
    wire [7:0] _1079;
    wire _1081;
    wire _1082;
    wire _1090;
    wire _1163;
    wire _1168;
    wire _1207;
    wire _1208;
    wire _1212;
    wire f_fire2;
    wire [1:0] _1216;
    wire [1:0] f_policy;
    wire _935;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _925;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _919;
    wire [7:0] _913;
    wire [7:0] f_chgmask0;
    wire [7:0] _907;
    wire [7:0] f_watch;
    wire [7:0] _908;
    wire [7:0] _914;
    wire [7:0] _920;
    wire [7:0] f_relevant;
    wire [7:0] _927;
    wire _929;
    wire _930;
    wire f_amb_now;
    wire _932;
    wire _936;
    wire [7:0] _899;
    wire [7:0] _3927;
    wire [7:0] _3928;
    wire _3924;
    wire [7:0] _3926;
    wire _3923;
    wire [7:0] _3929;
    wire [7:0] _3931;
    wire [7:0] _150;
    reg [7:0] _898;
    wire [7:0] f_multi_eff;
    wire [7:0] _1071;
    wire _1073;
    wire _1064;
    wire _1060;
    wire _1061;
    wire _1058;
    wire _1062;
    wire _1065;
    wire [15:0] _878;
    wire _3936;
    wire _3935;
    wire _3937;
    wire _3934;
    wire _3938;
    wire _3933;
    wire _3939;
    wire [14:0] _3932;
    wire [15:0] _3940;
    wire [15:0] _151;
    reg [15:0] _879;
    wire [3:0] _1055;
    wire _1057;
    wire _1066;
    wire _1053;
    wire _1049;
    wire _1050;
    wire _1047;
    wire _1051;
    wire _1054;
    wire _1045;
    wire [15:0] _1040;
    wire _1041;
    wire _1035;
    wire _1042;
    wire _1033;
    wire _1043;
    wire _1046;
    wire [1:0] _1032;
    reg _1067;
    wire [1:0] _153;
    wire [1:0] _3941;
    wire [1:0] _154;
    reg [1:0] _850;
    wire _852;
    wire _1031;
    wire _1068;
    wire _1028;
    wire _3945;
    wire _3943;
    wire _3946;
    wire _3948;
    wire _3950;
    wire _155;
    reg _843;
    wire [15:0] _3957;
    wire [15:0] _3958;
    wire _3960;
    wire _3951;
    wire _3961;
    wire _3963;
    wire _3964;
    wire _3965;
    wire _3966;
    wire _3968;
    wire _3970;
    wire _156;
    reg _840;
    wire [15:0] _158;
    wire [15:0] _160;
    wire [15:0] _4008;
    wire [15:0] _4009;
    wire [15:0] _4010;
    wire _4012;
    wire _3983;
    wire _3984;
    wire _3986;
    wire _3987;
    wire _3988;
    wire _3989;
    wire _3991;
    wire _161;
    reg g_crc_bad;
    wire _3985;
    wire _4002;
    wire [5:0] _4000;
    wire _4001;
    wire _4003;
    wire _4004;
    wire _4005;
    wire _4006;
    wire _4007;
    wire _3995;
    wire _3993;
    wire _3992;
    wire _3994;
    wire _3996;
    wire _162;
    reg g_resid_chk;
    wire _4013;
    wire _4015;
    wire _4017;
    wire _163;
    reg _837;
    wire _4021;
    wire _4019;
    wire _4022;
    wire _4024;
    wire _4026;
    wire _164;
    reg _829;
    wire [15:0] _4033;
    wire [15:0] _4034;
    wire _4036;
    wire _4027;
    wire _4037;
    wire _4039;
    wire _4040;
    wire _4041;
    wire _4042;
    wire _4044;
    wire _4046;
    wire _165;
    reg _826;
    wire [15:0] _167;
    wire [15:0] _169;
    wire [15:0] _4084;
    wire [15:0] _4085;
    wire [15:0] _4086;
    wire _4088;
    wire _4059;
    wire _4060;
    wire _4062;
    wire _4063;
    wire _4064;
    wire _4065;
    wire _4067;
    wire _170;
    reg g_crc_bad_0;
    wire _4061;
    wire _4078;
    wire _4077;
    wire _4079;
    wire _4080;
    wire _4081;
    wire _4082;
    wire _4083;
    wire _4071;
    wire _4069;
    wire _4068;
    wire _4070;
    wire _4072;
    wire _171;
    reg g_resid_chk_0;
    wire _4089;
    wire _4091;
    wire _4093;
    wire _172;
    reg _823;
    wire [7:0] _174;
    wire [6:0] _814;
    wire [6:0] _813;
    wire _815;
    wire _811;
    wire _809;
    wire _807;
    wire _805;
    wire _803;
    wire _801;
    wire _799;
    wire _798;
    wire _800;
    wire _802;
    wire _804;
    wire _806;
    wire _808;
    wire _810;
    wire f_flag6;
    wire [5:0] _796;
    wire [5:0] _4106;
    wire [5:0] _4104;
    wire [5:0] _4107;
    wire _3403;
    wire _3412;
    wire _176;
    wire _3413;
    wire _3404;
    wire _4100;
    wire _4096;
    wire _4094;
    wire _4095;
    wire _4097;
    wire _4101;
    wire f_rx_push;
    wire _3405;
    wire _4102;
    wire [5:0] _4108;
    reg [5:0] _4111;
    wire [5:0] _178;
    wire _797;
    wire _793;
    wire [6:0] _5452;
    wire [7:0] _5453;
    wire _5450;
    wire _5449;
    wire _5448;
    wire _5447;
    wire _5446;
    wire _5445;
    wire _5444;
    wire _5443;
    wire [7:0] _5451;
    wire [5:0] _5435;
    wire [5:0] _5433;
    wire [5:0] _5436;
    wire _2455;
    wire _4126;
    wire _4123;
    wire _180;
    wire _4124;
    wire _2451;
    wire _2452;
    wire _2095;
    wire [2:0] _2089;
    wire _2084;
    wire g_tx_bit;
    wire _2085;
    wire _2086;
    wire _2087;
    wire [2:0] _2090;
    wire _2092;
    wire _2093;
    wire _2058;
    wire _2094;
    wire _2096;
    reg _2099;
    wire _2054;
    wire [5:0] _2045;
    wire _2046;
    wire _2047;
    wire [9:0] _2041;
    wire _2043;
    wire _2044;
    wire _2048;
    wire _5422;
    wire _5423;
    wire _5424;
    wire [1:0] _5427;
    wire _5415;
    wire _5416;
    wire _5417;
    wire _5418;
    wire [1:0] _5420;
    wire [2:0] _5401;
    wire [2:0] _5398;
    wire _5394;
    wire _5392;
    wire _5393;
    wire _5395;
    wire [2:0] _5399;
    wire _5390;
    wire [2:0] _5402;
    wire _5403;
    wire [2:0] _5384;
    wire _5380;
    wire _5378;
    wire _5379;
    wire _5381;
    wire [2:0] _5385;
    wire _5376;
    wire [2:0] _5387;
    wire _5388;
    wire _5404;
    wire _5405;
    wire _5406;
    wire _5372;
    wire _5370;
    wire _5373;
    wire [15:0] _5365;
    wire _5366;
    wire _5363;
    wire _5367;
    wire _5361;
    wire _5362;
    wire _5368;
    wire _5374;
    wire _5407;
    wire [1:0] _5409;
    wire [1:0] _5411;
    wire [1:0] _5357;
    wire _5351;
    wire [1:0] _5353;
    wire [1:0] _5355;
    wire [1:0] _5358;
    wire _4347;
    wire _4348;
    wire _181;
    reg _4114;
    wire _4360;
    wire _4358;
    wire _4359;
    reg _4361;
    wire _4362;
    wire _4363;
    wire _4355;
    wire _4352;
    wire _4349;
    wire _4350;
    wire _4353;
    wire _4354;
    wire _4356;
    wire _4364;
    wire _4366;
    wire _4368;
    wire _4370;
    wire _4372;
    wire _182;
    reg f_lane0_out;
    wire _2379;
    wire _2380;
    wire _1993;
    wire _1990;
    wire [13:0] _1981;
    wire [15:0] _1982;
    wire [14:0] _1978;
    wire [15:0] _1979;
    wire [15:0] _1983;
    wire [14:0] _1975;
    wire [15:0] _1976;
    wire _1973;
    wire [15:0] _1984;
    reg [15:0] _1987;
    wire _1988;
    wire _1972;
    wire _1989;
    wire _1964;
    wire [17:0] _1941;
    wire [18:0] _1937;
    wire [18:0] _1935;
    reg [18:0] _1938;
    wire _1939;
    wire _1940;
    wire [18:0] _1942;
    wire [17:0] _1933;
    wire _1931;
    wire _1932;
    wire [18:0] _1934;
    wire _1943;
    wire [17:0] _1928;
    wire _1923;
    wire _1922;
    wire _1924;
    wire [16:0] _1918;
    wire _1911;
    wire [1:0] _1912;
    wire [3:0] _1913;
    wire [7:0] _1914;
    wire [15:0] _1915;
    wire [16:0] _1916;
    wire [16:0] _1909;
    wire [16:0] _1917;
    wire _1902;
    wire _5343;
    wire _5340;
    wire _5341;
    wire _5342;
    wire _1967;
    wire _1968;
    wire [15:0] _1908;
    wire [15:0] _5326;
    wire [15:0] _5327;
    wire [15:0] _5328;
    wire [15:0] _5330;
    wire [15:0] _5332;
    wire _4404;
    wire [16:0] _4396;
    reg [16:0] _4399;
    wire [16:0] _4391;
    wire [16:0] _4390;
    wire [16:0] _4392;
    reg [16:0] _4395;
    wire [7:0] _184;
    wire [8:0] _4408;
    wire [7:0] _4410;
    wire [7:0] _4411;
    wire [7:0] _4412;
    wire [7:0] _4414;
    wire [7:0] _185;
    reg [7:0] _4381;
    wire [8:0] _4407;
    wire [8:0] _4409;
    wire _4415;
    wire _4416;
    wire _4417;
    wire _4419;
    wire _186;
    reg g_extra;
    wire [16:0] _4400;
    wire [16:0] _4386;
    wire _4401;
    wire _4384;
    wire _4383;
    wire _4385;
    wire _4402;
    wire _4405;
    wire _4382;
    wire _4406;
    wire [15:0] _5334;
    wire _4377;
    wire _5323;
    wire _5316;
    wire _2637;
    wire _2630;
    wire [2:0] _188;
    wire [2:0] _5305;
    wire [2:0] _5306;
    wire [2:0] _5301;
    wire _5297;
    wire _5295;
    wire _5296;
    wire _5298;
    wire [2:0] _5302;
    wire _5293;
    wire [2:0] _5307;
    wire [2:0] _5308;
    wire [2:0] _5287;
    wire [2:0] _5288;
    wire [2:0] _5283;
    wire _5279;
    wire _5277;
    wire _5278;
    wire _5280;
    wire [2:0] _5284;
    wire _5275;
    wire [2:0] _5289;
    wire [7:0] _4435;
    wire [7:0] _4436;
    wire [7:0] _189;
    reg [7:0] g_lim;
    wire [15:0] _2037;
    wire [15:0] _191;
    wire [14:0] _4031;
    wire [15:0] _4032;
    wire [15:0] _4437;
    wire [15:0] _4438;
    wire [15:0] _4439;
    wire [15:0] _4441;
    wire [15:0] _192;
    reg [15:0] g_sr;
    wire [3:0] _4427;
    wire [3:0] _194;
    wire _4428;
    wire [3:0] _4429;
    wire [7:0] _4431;
    wire [5:0] _196;
    wire [7:0] _4425;
    wire [7:0] _4432;
    wire [15:0] _4433;
    wire _4434;
    wire _4462;
    wire [5:0] _4448;
    wire _4449;
    wire [9:0] _4444;
    wire _4446;
    wire _4442;
    wire _198;
    wire _4443;
    wire _4447;
    wire _4450;
    wire _4452;
    wire _4453;
    wire _4454;
    wire _4455;
    wire _4456;
    wire _4458;
    wire _4460;
    wire _199;
    reg g_len_cap;
    wire _4463;
    wire _4465;
    wire _200;
    reg g_len_known;
    wire [15:0] _2038;
    wire [15:0] _5267;
    wire [15:0] _5268;
    wire [15:0] _5269;
    wire _5242;
    wire _4343;
    wire _4342;
    wire _4341;
    wire _4340;
    wire _4339;
    wire _4338;
    wire _4337;
    wire _4333;
    wire _4332;
    wire _4331;
    wire _4330;
    wire _4329;
    wire _4328;
    wire _4327;
    wire [7:0] _4469;
    wire [7:0] _201;
    reg [7:0] _4468;
    wire [7:0] _202;
    wire _4318;
    wire _4319;
    reg [7:0] _4320;
    wire _4312;
    wire _4313;
    reg [7:0] _4314;
    wire _4306;
    wire _4307;
    reg [7:0] _4308;
    wire _4300;
    wire _4301;
    reg [7:0] _4302;
    wire _4294;
    wire _4295;
    reg [7:0] _4296;
    wire _4288;
    wire _4289;
    reg [7:0] _4290;
    wire _4282;
    wire _4283;
    reg [7:0] _4284;
    wire _4276;
    wire _4277;
    reg [7:0] _4278;
    wire _4270;
    wire _4271;
    reg [7:0] _4272;
    wire _4264;
    wire _4265;
    reg [7:0] _4266;
    wire _4258;
    wire _4259;
    reg [7:0] _4260;
    wire _4252;
    wire _4253;
    reg [7:0] _4254;
    wire _4246;
    wire _4247;
    reg [7:0] _4248;
    wire _4240;
    wire _4241;
    reg [7:0] _4242;
    wire _4234;
    wire _4235;
    reg [7:0] _4236;
    wire _4228;
    wire _4229;
    reg [7:0] _4230;
    wire _4222;
    wire _4223;
    reg [7:0] _4224;
    wire _4216;
    wire _4217;
    reg [7:0] _4218;
    wire _4210;
    wire _4211;
    reg [7:0] _4212;
    wire _4204;
    wire _4205;
    reg [7:0] _4206;
    wire _4198;
    wire _4199;
    reg [7:0] _4200;
    wire _4192;
    wire _4193;
    reg [7:0] _4194;
    wire _4186;
    wire _4187;
    reg [7:0] _4188;
    wire _4180;
    wire _4181;
    reg [7:0] _4182;
    wire _4174;
    wire _4175;
    reg [7:0] _4176;
    wire _4168;
    wire _4169;
    reg [7:0] _4170;
    wire _4162;
    wire _4163;
    reg [7:0] _4164;
    wire _4156;
    wire _4157;
    reg [7:0] _4158;
    wire _4150;
    wire _4151;
    reg [7:0] _4152;
    wire _4144;
    wire _4145;
    reg [7:0] _4146;
    wire _4138;
    wire _4139;
    reg [7:0] _4140;
    wire [4:0] _4471;
    wire [4:0] _4472;
    wire [4:0] _203;
    reg [4:0] _4130;
    wire _4132;
    wire _4133;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4480;
    wire [7:0] _4478;
    wire [7:0] _4481;
    wire [7:0] _204;
    reg [7:0] _4477;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4608;
    wire [7:0] _4550;
    wire [7:0] _4548;
    wire [7:0] _4551;
    wire [7:0] _205;
    reg [7:0] _4486;
    wire _4539;
    wire [7:0] _4541;
    wire _4537;
    wire [7:0] _4538;
    wire [7:0] _4542;
    wire [1:0] _4532;
    wire [7:0] _4534;
    wire [1:0] _4530;
    wire [7:0] _4531;
    wire [7:0] _4535;
    wire [2:0] _4525;
    wire [7:0] _4527;
    wire [2:0] _4523;
    wire [7:0] _4524;
    wire [7:0] _4528;
    wire [3:0] _4518;
    wire [7:0] _4520;
    wire [3:0] _4516;
    wire [7:0] _4517;
    wire [7:0] _4521;
    wire [4:0] _4511;
    wire [7:0] _4513;
    wire [4:0] _4509;
    wire [7:0] _4510;
    wire [7:0] _4514;
    wire [5:0] _4504;
    wire [7:0] _4506;
    wire [5:0] _4502;
    wire [7:0] _4503;
    wire [7:0] _4507;
    wire [6:0] _4497;
    wire [7:0] _4499;
    wire [6:0] _4495;
    wire [7:0] _4496;
    wire [7:0] _4500;
    wire _4555;
    wire _4557;
    wire _4553;
    wire _4559;
    wire _4560;
    wire _206;
    reg f_rx_msb;
    wire [7:0] _4493;
    wire [3:0] _4488;
    wire [2:0] _4489;
    reg [7:0] _4543;
    wire [6:0] _4572;
    wire [7:0] _4573;
    wire [6:0] _4570;
    wire _4568;
    wire _4567;
    wire _4566;
    wire _4565;
    wire _4564;
    wire _4563;
    wire _4562;
    wire _4561;
    reg _4569;
    wire [7:0] _4571;
    reg [7:0] _4574;
    wire [7:0] _4575;
    wire [7:0] _207;
    reg [7:0] f_rx_sr;
    wire [7:0] _4544;
    reg [7:0] f_eng_d;
    wire _4549;
    wire _4600;
    wire _4482;
    wire _4483;
    wire _4598;
    wire [3:0] _4593;
    wire _4590;
    wire _4591;
    wire [3:0] _4594;
    wire [3:0] _4586;
    wire _4583;
    wire _4584;
    wire [3:0] _4587;
    wire _4579;
    wire [3:0] _4581;
    wire _4577;
    wire [3:0] _4588;
    wire _4576;
    wire [3:0] _4595;
    wire [3:0] _4596;
    wire [3:0] _208;
    reg [3:0] f_rx_n;
    wire _2552;
    wire _2553;
    wire [2:0] _2543;
    wire [2:0] _2542;
    wire [2:0] _2541;
    wire [2:0] _2540;
    reg [2:0] _2544;
    wire _2545;
    wire _2539;
    wire f_partial;
    wire _2547;
    wire _2554;
    wire [1:0] _2532;
    wire [1:0] _2531;
    wire [1:0] _2530;
    wire [1:0] _2529;
    reg [1:0] _2533;
    wire [1:0] f_a_rx_op;
    wire _2537;
    wire _2538;
    wire _2555;
    reg f_eng_push;
    wire _2564;
    wire _2561;
    wire _2562;
    wire _2560;
    wire _2563;
    wire _2565;
    wire _4601;
    wire _209;
    reg _2524;
    wire [7:0] _4607;
    wire _4479;
    wire _4605;
    wire _2486;
    wire _2487;
    wire _2488;
    wire _4473;
    wire _4474;
    wire _4603;
    wire _4606;
    wire _210;
    reg _2485;
    wire _2491;
    wire _2490;
    wire _2492;
    wire [7:0] _4609;
    wire [7:0] _4610;
    wire [7:0] _211;
    wire [7:0] _212;
    wire [7:0] _214;
    wire [7:0] _4120;
    reg [7:0] _4134;
    wire [4:0] _5152;
    wire _5149;
    wire _2655;
    wire _2656;
    wire _2657;
    wire _2653;
    wire _1727;
    wire _5138;
    wire _5139;
    wire _5140;
    wire [1:0] _5143;
    wire _5131;
    wire _5132;
    wire _5133;
    wire _5134;
    wire [1:0] _5136;
    wire [2:0] _5117;
    wire [2:0] _5114;
    wire _5110;
    wire _5108;
    wire _5109;
    wire _5111;
    wire [2:0] _5115;
    wire _5106;
    wire [2:0] _5118;
    wire _5119;
    wire [2:0] _5100;
    wire _5096;
    wire _5094;
    wire _5095;
    wire _5097;
    wire [2:0] _5101;
    wire _5092;
    wire [2:0] _5103;
    wire _5104;
    wire _5120;
    wire _5121;
    wire _5122;
    wire _5088;
    wire _5086;
    wire _5089;
    wire [15:0] _5081;
    wire _5082;
    wire _5079;
    wire _5083;
    wire _5077;
    wire _5078;
    wire _5084;
    wire _5090;
    wire _5123;
    wire [1:0] _5125;
    wire [1:0] _5127;
    wire [1:0] _5073;
    wire _5067;
    wire [1:0] _5069;
    wire [1:0] _5071;
    wire [1:0] _5074;
    wire _4641;
    wire _4642;
    wire _215;
    reg _4613;
    wire _4654;
    wire _4652;
    wire _4653;
    reg _4655;
    wire _4656;
    wire _4657;
    wire _1733;
    wire _1730;
    wire _1729;
    wire _1731;
    wire _1734;
    wire _1735;
    wire _1736;
    wire _4649;
    wire _4646;
    wire _4643;
    wire _4644;
    wire _4647;
    wire _4648;
    wire _4650;
    wire _4658;
    wire _4660;
    wire _4662;
    wire _4664;
    wire _4666;
    wire _216;
    reg f_lane1_out;
    wire _2422;
    wire _2423;
    wire _2416;
    wire _2417;
    wire _2413;
    wire _218;
    wire _2410;
    wire _2411;
    wire _2412;
    wire _2414;
    wire _2418;
    wire _2419;
    wire _2424;
    wire [1:0] _5076;
    wire _1675;
    wire _1676;
    reg _1672;
    wire _1673;
    wire _1665;
    wire _1664;
    wire _1663;
    wire _1662;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire [2:0] _220;
    reg _1666;
    reg _1669;
    wire _1674;
    wire _222;
    wire _1677;
    wire _1656;
    wire _1653;
    wire [13:0] _1644;
    wire [15:0] _1645;
    wire [14:0] _1641;
    wire [15:0] _1642;
    wire [15:0] _1646;
    wire [14:0] _1638;
    wire [15:0] _1639;
    wire _1636;
    wire [15:0] _1647;
    reg [15:0] _1650;
    wire _1651;
    wire _1635;
    wire _1652;
    wire _1627;
    wire [17:0] _1604;
    wire [18:0] _1598;
    reg [18:0] _1601;
    wire _1602;
    wire _1603;
    wire [18:0] _1605;
    wire [17:0] _1596;
    wire _1594;
    wire _1595;
    wire [18:0] _1597;
    wire _1606;
    wire [17:0] _1591;
    wire _1586;
    wire _1585;
    wire _1587;
    wire [16:0] _1581;
    wire _1574;
    wire [1:0] _1575;
    wire [3:0] _1576;
    wire [7:0] _1577;
    wire [15:0] _1578;
    wire [16:0] _1579;
    wire [16:0] _1572;
    wire [16:0] _1580;
    wire _1565;
    wire _5063;
    wire _5060;
    wire _5061;
    wire _5062;
    wire _1630;
    wire _1631;
    wire [15:0] _1571;
    wire [15:0] _5046;
    wire [15:0] _5047;
    wire [15:0] _5048;
    wire [15:0] _5050;
    wire [15:0] _5052;
    wire _4698;
    wire [16:0] _4690;
    reg [16:0] _4693;
    wire [16:0] _4684;
    wire [16:0] _4686;
    reg [16:0] _4689;
    wire [7:0] _224;
    wire [8:0] _4702;
    wire [7:0] _4704;
    wire [7:0] _4705;
    wire [7:0] _4706;
    wire [7:0] _4708;
    wire [7:0] _225;
    reg [7:0] _4675;
    wire [8:0] _4701;
    wire [8:0] _4703;
    wire _4709;
    wire _4710;
    wire _4711;
    wire _4713;
    wire _226;
    reg g_extra_0;
    wire [16:0] _4694;
    wire [16:0] _4680;
    wire _4695;
    wire _1633;
    wire _1634;
    wire _4678;
    wire _4677;
    wire _4679;
    wire _4696;
    wire _4699;
    wire _4676;
    wire _4700;
    wire [15:0] _5054;
    wire _4671;
    wire _5043;
    wire _2302;
    wire _2278;
    wire _2279;
    wire _5023;
    wire _4970;
    wire _1787;
    wire f_pkt_wr1;
    wire _1769;
    wire _1789;
    wire _1764;
    wire _1758;
    wire [2:0] _1752;
    wire _1747;
    wire g_tx_bit_0;
    wire _1748;
    wire _1749;
    wire _1750;
    wire [2:0] _1753;
    wire _1755;
    wire _1756;
    wire _1721;
    wire _1757;
    wire _1759;
    reg _1762;
    wire _1717;
    wire [5:0] _1708;
    wire _1709;
    wire _1710;
    wire [9:0] _1704;
    wire _1706;
    wire _1707;
    wire _1711;
    wire [2:0] _228;
    wire [2:0] _4962;
    wire [2:0] _4963;
    wire [2:0] _4958;
    wire _4954;
    wire _4952;
    wire _4953;
    wire _4955;
    wire [2:0] _4959;
    wire _4950;
    wire [2:0] _4964;
    wire [2:0] _4965;
    wire [2:0] _4944;
    wire [2:0] _4945;
    wire [2:0] _4940;
    wire _4936;
    wire _4934;
    wire _4935;
    wire _4937;
    wire [2:0] _4941;
    wire _4932;
    wire [2:0] _4946;
    wire [7:0] _4729;
    wire [7:0] _4730;
    wire [7:0] _229;
    reg [7:0] g_lim_0;
    wire [15:0] _1700;
    wire [15:0] _231;
    wire [14:0] _3955;
    wire [15:0] _3956;
    wire [15:0] _4731;
    wire [15:0] _4732;
    wire [15:0] _4733;
    wire [15:0] _4735;
    wire [15:0] _232;
    reg [15:0] g_sr_0;
    wire [3:0] _4721;
    wire [3:0] _234;
    wire _4722;
    wire [3:0] _4723;
    wire [7:0] _4725;
    wire [5:0] _236;
    wire [7:0] _4719;
    wire [7:0] _4726;
    wire [15:0] _4727;
    wire _4728;
    wire _4756;
    wire [5:0] _4742;
    wire _4743;
    wire [9:0] _4738;
    wire _4740;
    wire _4736;
    wire _238;
    wire _4737;
    wire _4741;
    wire _4744;
    wire _4746;
    wire _4747;
    wire _4748;
    wire _4749;
    wire _4750;
    wire _4752;
    wire _4754;
    wire _239;
    reg g_len_cap_0;
    wire _4757;
    wire _4759;
    wire _240;
    reg g_len_known_0;
    wire [15:0] _1701;
    wire [15:0] _4924;
    wire [15:0] _4925;
    wire [15:0] _4926;
    wire _4899;
    wire _4637;
    wire _4636;
    wire _4635;
    wire _4634;
    wire _4633;
    wire _4632;
    wire _4631;
    wire _4627;
    wire _4626;
    wire _4625;
    wire _4624;
    wire _4623;
    wire _4622;
    wire _4621;
    wire [7:0] _2359;
    wire [7:0] _2358;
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
    reg [11:0] _2166;
    wire [11:0] _2320;
    wire [11:0] _4760;
    wire [11:0] _4761;
    wire [11:0] _241;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2321;
    wire [11:0] _2317;
    wire [11:0] _4762;
    wire [11:0] _4763;
    wire [11:0] _242;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2318;
    wire _1490;
    wire [11:0] _244;
    wire [12:0] _1478;
    wire _1484;
    wire _1485;
    wire _4767;
    wire _4768;
    wire _245;
    reg _2337;
    wire _4795;
    wire _4796;
    wire _247;
    wire _4769;
    wire _248;
    reg _4766;
    wire _4792;
    wire _1801;
    wire _1802;
    wire [12:0] _1796;
    wire [11:0] _250;
    wire [12:0] _1795;
    wire [12:0] f_pkt_addr1;
    wire _1798;
    wire _1799;
    wire [11:0] _252;
    wire [11:0] _4776;
    wire [11:0] _4777;
    wire [11:0] _4774;
    wire _4772;
    wire [11:0] _4775;
    wire [11:0] _4778;
    wire [11:0] _4780;
    wire [11:0] _253;
    reg [11:0] _1793;
    wire _1794;
    wire _1800;
    wire _1803;
    wire _2297;
    wire _2292;
    wire _2287;
    wire _4788;
    wire _4790;
    wire _254;
    reg _2285;
    wire _2281;
    wire _2282;
    wire _2286;
    wire _2288;
    wire _2293;
    wire _2298;
    wire f_pkt_tx_req1;
    wire _2308;
    wire _2309;
    wire _2305;
    wire _2306;
    wire _2307;
    wire _2310;
    wire f_pkt_gh;
    wire _4793;
    wire _4797;
    wire _4799;
    wire _4801;
    wire _4803;
    wire _255;
    reg _2313;
    wire _4804;
    wire _256;
    wire _1486;
    wire _1487;
    wire _1488;
    wire _258;
    wire _1489;
    wire _1491;
    wire [11:0] _4805;
    wire [11:0] _259;
    reg [11:0] _2165;
    wire [11:0] _2319;
    wire [11:0] _2322;
    wire [11:0] _2323;
    wire [3:0] _4806;
    wire [3:0] _260;
    reg [3:0] _2343;
    reg [7:0] _2360;
    wire [7:0] _4810;
    wire [7:0] _261;
    reg [7:0] _4809;
    wire [7:0] _262;
    wire _4614;
    wire _4615;
    wire [7:0] _4616;
    wire _263;
    wire _2651;
    wire _2649;
    wire _2650;
    wire _2652;
    wire [7:0] _4618;
    wire [6:0] _1831;
    wire [7:0] _1832;
    wire [6:0] _1811;
    wire [7:0] _1830;
    wire [7:0] _1833;
    wire [7:0] _4815;
    wire [7:0] _4816;
    wire [7:0] _4817;
    wire [7:0] _4818;
    wire [7:0] _4811;
    wire [7:0] _4812;
    wire [7:0] _4813;
    wire [7:0] _4814;
    wire [7:0] _4819;
    wire [7:0] _264;
    reg [7:0] g_byte;
    wire _2646;
    wire _2643;
    wire _2644;
    wire _2647;
    wire [7:0] _4619;
    wire _4620;
    wire [7:0] _4628;
    wire _266;
    wire [7:0] _4629;
    wire _4630;
    wire [2:0] _4827;
    wire [2:0] _4828;
    wire [2:0] _4829;
    wire [2:0] _4830;
    wire [2:0] _4831;
    wire [2:0] _4821;
    wire [2:0] _4822;
    wire [2:0] _4823;
    wire [2:0] _4824;
    wire [2:0] _4825;
    wire [2:0] _4832;
    wire [2:0] _4834;
    wire [2:0] _267;
    reg [2:0] g_bitpos;
    reg _4638;
    wire _269;
    wire [31:0] _271;
    wire [30:0] _4887;
    wire [31:0] _4889;
    wire _4880;
    wire _4881;
    wire [31:0] _4883;
    wire [30:0] _4877;
    wire [31:0] _4879;
    wire [31:0] _4884;
    wire [5:0] _273;
    wire [5:0] _4873;
    wire _4874;
    wire _4875;
    wire [9:0] _4868;
    wire _4870;
    wire _4871;
    wire _275;
    wire _4867;
    wire _4872;
    wire _4876;
    wire [31:0] _4885;
    wire [31:0] _4886;
    wire [5:0] _277;
    wire [5:0] _4844;
    wire [5:0] _4845;
    wire [5:0] _4846;
    wire [5:0] _4847;
    wire [5:0] _4838;
    wire [5:0] _4839;
    wire [5:0] _4840;
    wire [5:0] _4841;
    wire [5:0] _4842;
    wire [5:0] _4848;
    wire [5:0] _4849;
    wire [5:0] _4851;
    wire [5:0] _278;
    reg [5:0] g_left;
    wire _1743;
    wire _1744;
    wire _3975;
    wire _3974;
    wire _3976;
    wire _3977;
    wire [31:0] _4890;
    wire [31:0] _4891;
    wire [31:0] _4892;
    wire [31:0] _280;
    wire _4858;
    wire _4859;
    wire [31:0] _4861;
    wire [30:0] _4855;
    wire [31:0] _4857;
    wire [31:0] _4862;
    wire [30:0] _4852;
    wire [31:0] _4854;
    wire [31:0] _4863;
    wire [31:0] _4864;
    wire [31:0] _4865;
    wire [31:0] _4866;
    wire [31:0] _4893;
    wire [31:0] _4894;
    wire [31:0] _4896;
    wire [31:0] _281;
    reg [31:0] g_crc;
    wire _3981;
    wire _3982;
    wire _4639;
    wire _4640;
    wire _4897;
    wire _4898;
    wire _4900;
    wire _4902;
    wire _282;
    reg g_last;
    wire _2436;
    wire _2433;
    wire _2437;
    wire _4904;
    wire _4905;
    wire _4906;
    wire _4908;
    wire _283;
    reg g_prev;
    wire _1828;
    wire _4909;
    wire _4910;
    wire _284;
    reg _1824;
    wire _1820;
    wire _4912;
    wire _4914;
    wire _4916;
    wire _285;
    reg _1818;
    wire _1814;
    wire _1815;
    wire _1819;
    wire _1821;
    wire _1825;
    wire _1813;
    wire _1829;
    wire _2438;
    wire _2439;
    wire _2440;
    wire [15:0] _4927;
    wire [15:0] _4918;
    wire [15:0] _4919;
    wire [15:0] _4920;
    wire [15:0] _4921;
    wire [15:0] _4922;
    wire [15:0] _4928;
    wire [15:0] _4930;
    wire [15:0] _286;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1738;
    wire _1745;
    wire [2:0] _4947;
    wire [2:0] _4948;
    wire [2:0] _4966;
    wire [2:0] _4968;
    wire [2:0] _287;
    reg [2:0] g_run;
    wire _1686;
    wire [1:0] _289;
    wire _1681;
    wire _1682;
    wire _1687;
    wire _1688;
    wire _1689;
    wire _1703;
    wire _1712;
    wire _1718;
    wire _1763;
    wire f_pkt_push1;
    wire _1790;
    wire f_pkt_acc1;
    wire _4972;
    wire _4974;
    wire _290;
    reg f_pkt_wv1;
    wire _2300;
    wire _2301;
    wire _5021;
    wire _2274;
    wire _2275;
    wire [6:0] _1480;
    wire _4978;
    wire [6:0] _292;
    wire _4976;
    wire _4979;
    wire [6:0] _4981;
    wire [6:0] _4982;
    wire [6:0] _293;
    reg [6:0] _1481;
    wire [12:0] _1483;
    wire _2122;
    wire _2123;
    wire [12:0] _2117;
    wire [11:0] _295;
    wire [12:0] _2116;
    wire [12:0] f_pkt_addr0;
    wire _2119;
    wire _2120;
    wire [11:0] _297;
    wire [11:0] _5001;
    wire [11:0] _4998;
    wire _4996;
    wire [11:0] _4999;
    wire [1:0] _4985;
    wire [1:0] _4987;
    wire [1:0] _298;
    reg [1:0] _1785;
    wire _2108;
    wire _1781;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _4989;
    wire _4991;
    wire _4993;
    wire _299;
    reg f_pkt_wv0;
    wire _2106;
    wire _2110;
    wire _2101;
    wire f_pkt_push0;
    wire _2111;
    wire f_pkt_acc0;
    wire [11:0] _5002;
    wire [11:0] _5004;
    wire [11:0] _300;
    reg [11:0] _2114;
    wire _2115;
    wire _2121;
    wire _2124;
    wire _5011;
    wire _5013;
    wire _5015;
    wire _301;
    reg _2270;
    wire _2271;
    wire _2266;
    wire _2261;
    wire _5017;
    wire _5019;
    wire _302;
    reg _2259;
    wire _2255;
    wire _2256;
    wire _2260;
    wire _2262;
    wire _2267;
    wire _2272;
    wire f_pkt_tx_req0;
    wire _2276;
    wire f_pkt_g0;
    wire _5020;
    wire _5022;
    wire _5024;
    wire _304;
    wire f_spec_we;
    wire _5026;
    wire _305;
    reg _1772;
    wire _2253;
    wire _1778;
    wire _307;
    wire _1777;
    wire f_store_we;
    wire _1774;
    wire f_fetch_rd;
    wire _1776;
    wire _1780;
    wire _2252;
    wire _2254;
    wire _2280;
    wire f_pkt_g1;
    wire _5027;
    wire _5029;
    wire _5031;
    wire _308;
    reg _2296;
    wire _5036;
    wire _5032;
    wire _5033;
    wire _5034;
    wire _5038;
    wire _4771;
    wire _5040;
    wire _4784;
    wire _4782;
    wire _4785;
    wire _4786;
    wire _5042;
    wire _309;
    reg _2291;
    wire _5044;
    wire _310;
    wire _1722;
    wire _312;
    wire _1723;
    wire _1724;
    wire _1725;
    wire _4668;
    wire _4667;
    wire _4669;
    wire _4670;
    wire _4672;
    wire [15:0] _5055;
    wire [15:0] _5057;
    wire [15:0] _313;
    reg [15:0] g_ph;
    wire _1629;
    wire _1559;
    wire _1558;
    wire _1557;
    wire _1556;
    wire _1555;
    wire _1554;
    wire _1553;
    wire _1552;
    reg _1560;
    reg _1563;
    wire _1564;
    wire _1583;
    wire _1584;
    wire _1632;
    wire [17:0] _1623;
    wire _1621;
    wire _1622;
    wire [18:0] _1624;
    wire [17:0] _1619;
    wire [14:0] _1610;
    wire [15:0] _1611;
    reg [15:0] _1614;
    wire [18:0] _1616;
    wire _1617;
    wire _1618;
    wire [18:0] _1620;
    wire _1625;
    wire _5058;
    wire _5059;
    wire _5064;
    wire _5066;
    wire _314;
    reg g_hoff;
    wire _1566;
    wire [16:0] _1582;
    wire [18:0] _1588;
    wire _1589;
    wire _1590;
    wire [18:0] _1592;
    wire [17:0] _1544;
    wire [18:0] _1537;
    wire [15:0] _316;
    wire [14:0] _1530;
    wire [15:0] _1531;
    wire [18:0] _1532;
    wire [16:0] _1533;
    wire [18:0] _1535;
    wire [18:0] _1538;
    reg [18:0] _1541;
    wire _1542;
    wire _1543;
    wire [18:0] _1545;
    wire _1593;
    wire _1607;
    wire _834;
    wire _1526;
    wire _1525;
    wire _1527;
    wire _1608;
    wire _1626;
    wire _1628;
    wire _1654;
    wire [1:0] _318;
    wire _1521;
    wire _1522;
    wire _1519;
    wire _1523;
    wire _1516;
    reg _1513;
    wire _1506;
    wire _1505;
    wire _1504;
    wire _1503;
    wire _1502;
    wire _1501;
    wire _1500;
    wire _1499;
    wire [2:0] _320;
    reg _1507;
    reg _1510;
    wire _1514;
    wire _1515;
    wire _1517;
    wire _1524;
    wire _1657;
    wire _322;
    wire _1678;
    wire _324;
    wire _1498;
    wire _1679;
    wire [1:0] _5128;
    wire _1720;
    wire [1:0] _5130;
    wire _4836;
    wire [1:0] _5137;
    wire _2409;
    wire [1:0] _5144;
    wire _2406;
    wire _2407;
    wire [1:0] _5146;
    wire [1:0] _325;
    reg [1:0] g_mode;
    wire _1497;
    wire _1726;
    wire _1728;
    wire _1737;
    wire _2648;
    wire _2654;
    wire _2658;
    wire _2639;
    wire _2640;
    wire _2641;
    wire _2642;
    wire _2659;
    wire _2624;
    wire _2622;
    wire _2625;
    wire _5147;
    wire _5148;
    wire _326;
    wire _5150;
    wire [4:0] _5153;
    wire [4:0] _327;
    reg [4:0] _4119;
    reg [7:0] _4321;
    wire _4115;
    wire _4116;
    wire [7:0] _4322;
    wire _328;
    wire _2635;
    wire _2633;
    wire _2634;
    wire _2636;
    wire [7:0] _4324;
    wire [6:0] _2152;
    wire [7:0] _2153;
    wire [6:0] _2132;
    wire [7:0] _2151;
    wire [7:0] _2154;
    wire [7:0] _5158;
    wire [7:0] _5159;
    wire [7:0] _5160;
    wire [7:0] _5161;
    wire [7:0] _5154;
    wire [7:0] _5155;
    wire [7:0] _5156;
    wire [7:0] _5157;
    wire [7:0] _5162;
    wire [7:0] _329;
    reg [7:0] g_byte_0;
    wire [7:0] _4325;
    wire _4326;
    wire [7:0] _4334;
    wire _331;
    wire [7:0] _4335;
    wire _4336;
    wire [2:0] _5170;
    wire [2:0] _5171;
    wire [2:0] _5172;
    wire [2:0] _5173;
    wire [2:0] _5174;
    wire [2:0] _5164;
    wire [2:0] _5165;
    wire [2:0] _5166;
    wire [2:0] _5167;
    wire [2:0] _5168;
    wire [2:0] _5175;
    wire [2:0] _5177;
    wire [2:0] _332;
    reg [2:0] g_bitpos_0;
    reg _4344;
    wire _334;
    wire [31:0] _336;
    wire [30:0] _5230;
    wire [31:0] _5232;
    wire _5223;
    wire _5224;
    wire [31:0] _5226;
    wire [30:0] _5220;
    wire [31:0] _5222;
    wire [31:0] _5227;
    wire [5:0] _338;
    wire [5:0] _5216;
    wire _5217;
    wire _5218;
    wire [9:0] _5211;
    wire _5213;
    wire _5214;
    wire _340;
    wire _5210;
    wire _5215;
    wire _5219;
    wire [31:0] _5228;
    wire [31:0] _5229;
    wire [5:0] _342;
    wire [5:0] _5187;
    wire [5:0] _5188;
    wire [5:0] _5189;
    wire [5:0] _5190;
    wire [5:0] _5181;
    wire [5:0] _5182;
    wire [5:0] _5183;
    wire [5:0] _5184;
    wire [5:0] _5185;
    wire [5:0] _5191;
    wire [5:0] _5192;
    wire [5:0] _5194;
    wire [5:0] _343;
    reg [5:0] g_left_0;
    wire _2080;
    wire _2081;
    wire _4051;
    wire _4050;
    wire _4052;
    wire _4053;
    wire [31:0] _5233;
    wire _2025;
    wire [31:0] _5234;
    wire [31:0] _5235;
    wire [31:0] _345;
    wire _5201;
    wire _5202;
    wire [31:0] _5204;
    wire [30:0] _5198;
    wire [31:0] _5200;
    wire [31:0] _5205;
    wire [30:0] _5195;
    wire [31:0] _5197;
    wire [31:0] _5206;
    wire [31:0] _5207;
    wire [31:0] _5208;
    wire [31:0] _5209;
    wire [31:0] _5236;
    wire [31:0] _5237;
    wire [31:0] _5239;
    wire [31:0] _346;
    reg [31:0] g_crc_0;
    wire _4057;
    wire _4058;
    wire _4345;
    wire _4346;
    wire _5240;
    wire _5241;
    wire _5243;
    wire _5245;
    wire _347;
    reg g_last_0;
    wire _2393;
    wire _2390;
    wire _2394;
    wire _5247;
    wire _5248;
    wire _5249;
    wire _5251;
    wire _348;
    reg g_prev_0;
    wire _2149;
    wire _5252;
    wire _5253;
    wire _349;
    reg _2145;
    wire _2141;
    wire _5255;
    wire _5257;
    wire _5259;
    wire _350;
    reg _2139;
    wire _2135;
    wire _2136;
    wire _2140;
    wire _2142;
    wire _2146;
    wire _2134;
    wire _2150;
    wire _2395;
    wire _2396;
    wire _2397;
    wire [15:0] _5270;
    wire [15:0] _5261;
    wire [15:0] _5262;
    wire [15:0] _5263;
    wire [15:0] _5264;
    wire [15:0] _5265;
    wire [15:0] _5271;
    wire [15:0] _5273;
    wire [15:0] _351;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2075;
    wire _2082;
    wire [2:0] _5290;
    wire [2:0] _5291;
    wire [2:0] _5309;
    wire [2:0] _5311;
    wire [2:0] _352;
    reg [2:0] g_run_0;
    wire _2023;
    wire [1:0] _354;
    wire _2018;
    wire _2019;
    wire _2024;
    wire _2627;
    wire _2628;
    wire _2631;
    wire _2012;
    wire _2013;
    reg _2009;
    wire _2010;
    wire _2002;
    wire _2001;
    wire _2000;
    wire _1999;
    wire _1998;
    wire _1997;
    wire _1996;
    wire _1995;
    wire [2:0] _356;
    reg _2003;
    reg _2006;
    wire _2011;
    wire _358;
    wire _2014;
    wire _2070;
    wire _1970;
    wire _1971;
    wire _2067;
    wire _2066;
    wire _2068;
    wire _2071;
    wire _2072;
    wire _2073;
    wire _2064;
    wire _2063;
    wire _2065;
    wire _2074;
    wire _2632;
    wire _2638;
    wire _5312;
    wire _5313;
    wire _5314;
    wire _5318;
    wire _4995;
    wire _5320;
    wire _5008;
    wire _5006;
    wire _5009;
    wire _5010;
    wire _5322;
    wire _359;
    reg _2265;
    wire _5324;
    wire _360;
    wire _2059;
    wire _362;
    wire _2060;
    wire _2061;
    wire _2062;
    wire _4374;
    wire _4373;
    wire _4375;
    wire _4376;
    wire _4378;
    wire [15:0] _5335;
    wire [15:0] _5337;
    wire [15:0] _363;
    reg [15:0] g_ph_0;
    wire _1966;
    wire _1896;
    wire _1895;
    wire _1894;
    wire _1893;
    wire _1892;
    wire _1891;
    wire _1890;
    wire [7:0] _365;
    reg [7:0] _1551;
    wire _1889;
    reg _1897;
    reg _1900;
    wire _1901;
    wire _1920;
    wire _1921;
    wire _1969;
    wire [17:0] _1960;
    wire _1958;
    wire _1959;
    wire [18:0] _1961;
    wire [17:0] _1956;
    wire [14:0] _1947;
    wire [15:0] _1948;
    reg [15:0] _1951;
    wire [18:0] _1953;
    wire _1954;
    wire _1955;
    wire [18:0] _1957;
    wire _1962;
    wire _5338;
    wire _5339;
    wire _5344;
    wire _5346;
    wire _366;
    reg g_hoff_0;
    wire _1903;
    wire [16:0] _1919;
    wire [18:0] _1925;
    wire _1926;
    wire _1927;
    wire [18:0] _1929;
    wire [17:0] _1884;
    wire [18:0] _1877;
    wire [15:0] _368;
    wire [14:0] _1870;
    wire [15:0] _1871;
    wire [18:0] _1872;
    wire [16:0] _1873;
    wire [18:0] _1875;
    wire [18:0] _1878;
    reg [18:0] _1881;
    wire _1882;
    wire _1883;
    wire [18:0] _1885;
    wire _1930;
    wire _1944;
    wire _820;
    wire _1866;
    wire _1865;
    wire _1867;
    wire _1945;
    wire _1963;
    wire _1965;
    wire _1991;
    wire _1861;
    wire _1862;
    wire _1859;
    wire _1863;
    wire _1856;
    reg _1853;
    wire _1846;
    wire _1845;
    wire _1844;
    wire _1843;
    wire _1842;
    wire _1841;
    wire _1840;
    wire _1839;
    wire [2:0] _370;
    reg _1847;
    reg _1850;
    wire _1854;
    wire _1855;
    wire _1857;
    wire _1864;
    wire _1994;
    wire _2015;
    wire [1:0] _372;
    wire _2373;
    wire _2374;
    wire _374;
    wire _2370;
    wire _376;
    wire _378;
    wire _2367;
    wire _2368;
    wire _2369;
    wire _2371;
    wire _2375;
    wire _2376;
    wire _2381;
    wire [1:0] _5360;
    wire [1:0] _5412;
    wire _2057;
    wire [1:0] _5414;
    wire _5179;
    wire [1:0] _5421;
    wire _2366;
    wire [1:0] _5428;
    wire [2:0] _3666;
    wire [2:0] _3665;
    wire [2:0] _3664;
    wire [2:0] _3663;
    reg [2:0] _3667;
    wire _3659;
    wire _3658;
    wire _3657;
    wire _3656;
    reg _3660;
    wire _5347;
    wire _5348;
    wire [2:0] _5350;
    wire [2:0] _379;
    wire _2363;
    wire _2364;
    wire [1:0] _5430;
    wire [1:0] _380;
    reg [1:0] g_mode_0;
    wire _1837;
    wire _1838;
    wire _2016;
    wire _2026;
    wire _2040;
    wire _2049;
    wire _2055;
    wire _2100;
    wire _2453;
    wire _4098;
    wire _382;
    wire _4099;
    wire _383;
    wire _4125;
    wire _4127;
    wire _5431;
    wire [5:0] _5437;
    reg [5:0] _5440;
    wire [5:0] _384;
    wire _795;
    wire [7:0] _5442;
    wire [1:0] _2619;
    wire [1:0] _2617;
    wire [1:0] _2616;
    wire [1:0] _2615;
    wire [1:0] _2614;
    reg [1:0] _2618;
    wire [1:0] _2620;
    reg [7:0] _5454;
    wire [7:0] _5455;
    wire [7:0] _385;
    reg [7:0] _788;
    wire _789;
    wire [7:0] _5466;
    wire [7:0] _5465;
    wire [7:0] _5464;
    wire [1:0] _5461;
    wire [111:0] _921;
    wire [1:0] _5459;
    wire [111:0] _915;
    wire [1:0] _5458;
    wire [1:0] _5457;
    wire [1:0] _5456;
    reg [1:0] _5460;
    wire [1:0] _5462;
    reg [7:0] _5467;
    wire [7:0] _5468;
    wire [7:0] _386;
    reg [7:0] _783;
    wire _785;
    wire [3:0] _1026;
    reg _1027;
    wire _1029;
    wire [15:0] _1021;
    wire _1023;
    wire [15:0] _1012;
    wire [16:0] _1013;
    wire [16:0] _1014;
    reg [16:0] _1017;
    wire _1018;
    wire _1019;
    wire [15:0] _1008;
    wire _1010;
    wire [16:0] _1001;
    wire [15:0] _959;
    wire [16:0] _960;
    wire [16:0] _1002;
    reg [16:0] _1005;
    wire gnd;
    wire [16:0] _957;
    wire _1006;
    wire _1007;
    wire _1011;
    wire _1020;
    wire [15:0] _5489;
    wire [15:0] _5483;
    wire _5479;
    wire _5480;
    wire _5481;
    wire [15:0] _5484;
    wire _5476;
    wire _5477;
    wire [15:0] _5490;
    wire [15:0] _5492;
    wire [15:0] _387;
    reg [15:0] _486;
    wire _1252;
    wire [2:0] _1254;
    wire _1249;
    wire [2:0] _1251;
    wire _1255;
    wire [2:0] _1256;
    wire _1244;
    wire [2:0] _1246;
    wire _1241;
    wire [2:0] _1243;
    wire _1247;
    wire [2:0] _1248;
    wire _1257;
    wire [2:0] _1258;
    wire _1234;
    wire [2:0] _1236;
    wire _1231;
    wire [2:0] _1233;
    wire _1237;
    wire [2:0] _1238;
    wire _1226;
    wire [2:0] _1228;
    wire [111:0] _1221;
    wire [7:0] _1222;
    wire _1223;
    wire [2:0] _1225;
    wire _1229;
    wire [2:0] _1230;
    wire _1239;
    wire [2:0] _1240;
    wire _1259;
    wire [2:0] _1260;
    reg [2:0] f_adjage3;
    wire _1130;
    wire [2:0] _1132;
    wire _1127;
    wire [2:0] _1129;
    wire _1133;
    wire [2:0] _1134;
    wire _1122;
    wire [2:0] _1124;
    wire _1119;
    wire [2:0] _1121;
    wire _1125;
    wire [2:0] _1126;
    wire _1135;
    wire [2:0] _1136;
    wire _1112;
    wire [2:0] _1114;
    wire _1109;
    wire [2:0] _1111;
    wire _1115;
    wire [2:0] _1116;
    wire _1104;
    wire [2:0] _1106;
    wire [111:0] _1096;
    wire [7:0] _1100;
    wire _1101;
    wire [2:0] _1103;
    wire _1107;
    wire [2:0] _1108;
    wire _1117;
    wire [2:0] _1118;
    wire _1137;
    wire [2:0] _1138;
    reg [2:0] f_adjage2;
    wire _992;
    wire [2:0] _994;
    wire _989;
    wire [2:0] _991;
    wire _995;
    wire [2:0] _996;
    wire _984;
    wire [2:0] _986;
    wire _981;
    wire [2:0] _983;
    wire _987;
    wire [2:0] _988;
    wire _997;
    wire [2:0] _998;
    wire _974;
    wire [2:0] _976;
    wire _971;
    wire [2:0] _973;
    wire _977;
    wire [2:0] _978;
    wire _966;
    wire [2:0] _968;
    wire [111:0] _958;
    wire [7:0] _962;
    wire _963;
    wire [2:0] _965;
    wire _969;
    wire [2:0] _970;
    wire _979;
    wire [2:0] _980;
    wire _999;
    wire [2:0] _1000;
    reg [2:0] f_adjage1;
    wire [2:0] _745;
    wire [2:0] _742;
    wire _5494;
    wire [2:0] _5496;
    wire _5493;
    wire [2:0] _5497;
    wire [2:0] _388;
    reg [2:0] f_tage0;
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
    wire [2:0] _719;
    wire [2:0] _716;
    wire _5499;
    wire [2:0] _5501;
    wire _5498;
    wire [2:0] _5502;
    wire [2:0] _389;
    reg [2:0] f_tage1;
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
    wire _749;
    wire [2:0] _750;
    wire [2:0] _691;
    wire [2:0] _688;
    wire _5504;
    wire [2:0] _5506;
    wire _5503;
    wire [2:0] _5507;
    wire [2:0] _390;
    reg [2:0] f_tage2;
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
    wire [2:0] _665;
    wire [2:0] _662;
    wire _5509;
    wire [2:0] _5511;
    wire _5508;
    wire [2:0] _5512;
    wire [2:0] _391;
    reg [2:0] f_tage3;
    wire _657;
    wire _658;
    wire _652;
    wire _659;
    wire _660;
    wire [2:0] _663;
    wire _649;
    wire _650;
    wire _648;
    wire _651;
    wire [2:0] _666;
    wire _645;
    wire _646;
    wire [2:0] _667;
    wire _643;
    wire [2:0] _668;
    wire _695;
    wire [2:0] _696;
    wire _751;
    wire [2:0] _752;
    wire [2:0] _635;
    wire [2:0] _632;
    wire _5514;
    wire [2:0] _5516;
    wire _5513;
    wire [2:0] _5517;
    wire [2:0] _392;
    reg [2:0] f_tage4;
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
    wire [2:0] _609;
    wire [2:0] _606;
    wire _5519;
    wire [2:0] _5521;
    wire _5518;
    wire [2:0] _5522;
    wire [2:0] _393;
    reg [2:0] f_tage5;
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
    wire _639;
    wire [2:0] _640;
    wire [2:0] _581;
    wire [2:0] _578;
    wire _5524;
    wire [2:0] _5526;
    wire _5523;
    wire [2:0] _5527;
    wire [2:0] _394;
    reg [2:0] f_tage6;
    wire _573;
    wire _574;
    wire _568;
    wire _575;
    wire _576;
    wire [2:0] _579;
    wire _565;
    wire _566;
    wire _564;
    wire _567;
    wire [2:0] _582;
    wire _561;
    wire _562;
    wire [2:0] _583;
    wire _559;
    wire [2:0] _584;
    wire [2:0] _555;
    wire [2:0] _552;
    wire _5529;
    wire [2:0] _5531;
    wire _5528;
    wire [2:0] _5532;
    wire [2:0] _395;
    reg [2:0] f_tage7;
    wire _533;
    wire _534;
    wire _528;
    wire _535;
    wire _550;
    wire [2:0] _553;
    wire _525;
    wire _526;
    wire _524;
    wire _527;
    wire [2:0] _556;
    wire _521;
    wire _522;
    wire [2:0] _557;
    wire _5535;
    wire [127:0] _5536;
    wire _5533;
    wire [127:0] _5537;
    wire [127:0] _396;
    reg [127:0] _443;
    wire _510;
    wire _511;
    wire [127:0] _512;
    wire _5540;
    wire [127:0] _5541;
    wire _5538;
    wire [127:0] _5542;
    wire [127:0] _397;
    reg [127:0] _440;
    wire _506;
    wire _507;
    wire [127:0] _508;
    wire _5545;
    wire [127:0] _5546;
    wire _5543;
    wire [127:0] _5547;
    wire [127:0] _398;
    reg [127:0] _437;
    wire _502;
    wire _503;
    wire [127:0] _504;
    wire [127:0] _400;
    wire _498;
    wire _499;
    wire [127:0] _500;
    wire [511:0] _513;
    wire [111:0] _514;
    wire [7:0] _518;
    wire _519;
    wire [2:0] _558;
    wire _585;
    wire [2:0] _586;
    wire _641;
    wire [2:0] _642;
    wire _753;
    wire [2:0] _754;
    reg [2:0] f_adjage0;
    reg [2:0] _5486;
    wire [2:0] _5488;
    wire [15:0] _5562;
    wire [15:0] _5559;
    wire _5555;
    wire _5556;
    wire [8:0] _547;
    wire _548;
    wire [5:0] _545;
    wire [5:0] _544;
    wire _546;
    wire [8:0] _539;
    wire [8:0] _5548;
    wire [8:0] _5549;
    wire [8:0] _5551;
    wire [8:0] _401;
    reg [8:0] _540;
    wire [2:0] _541;
    wire _543;
    wire [1:0] _537;
    reg f_tick;
    wire _5557;
    wire [15:0] _5560;
    wire _5552;
    wire _5553;
    wire [15:0] _5563;
    wire [15:0] _5565;
    wire [15:0] _402;
    reg [15:0] _483;
    wire [1:0] _953;
    reg [15:0] _954;
    wire _956;
    wire _1024;
    reg [7:0] _468;
    wire [7:0] f_chg_now;
    wire _5567;
    wire [7:0] _5569;
    wire _5566;
    wire [7:0] _5570;
    wire [7:0] _5572;
    wire [7:0] _403;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _947;
    wire _949;
    wire _950;
    wire [7:0] f_chgmask1;
    wire _946;
    wire _951;
    wire [7:0] _940;
    wire [7:0] _938;
    wire vdd;
    wire _405;
    wire _407;
    wire [7:0] _409;
    reg [7:0] _449;
    reg [7:0] _452;
    wire [7:0] _939;
    wire [7:0] _941;
    wire _943;
    wire [111:0] _909;
    wire f_valid1;
    wire _944;
    wire _952;
    wire _1025;
    wire _1030;
    wire _1069;
    wire _1070;
    wire _1074;
    wire f_fire1;
    wire [1:0] _1218;
    wire [1:0] f_winner;
    reg [2:0] _5473;
    wire [2:0] f_a_rst;
    wire _5573;
    wire _2526;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5574;
    wire [15:0] _5584;
    wire [15:0] _5586;
    wire [15:0] _410;
    reg [15:0] f_clk0;
    wire [1:0] _2796;
    reg [15:0] _2797;
    wire [15:0] _2795;
    wire _2798;
    wire [63:0] _536;
    wire _2793;
    wire _2791;
    wire _2792;
    wire _2794;
    wire _2799;
    wire _2804;
    wire _2812;
    wire f_viol_now;
    wire [2:0] _5592;
    wire [2:0] _5595;
    wire _5588;
    wire [2:0] _5596;
    wire _5587;
    wire [2:0] _5599;
    wire [2:0] _5601;
    wire [2:0] _411;
    reg [2:0] f_beat;
    wire _5604;
    wire [127:0] _5605;
    wire _5602;
    wire [127:0] _5606;
    wire [127:0] _412;
    reg [127:0] _434;
    wire [511:0] _444;
    wire [111:0] _445;
    wire f_valid0;
    wire _459;
    wire _476;
    wire _779;
    wire _847;
    wire _894;
    wire f_in_eval;
    wire _895;
    wire _904;
    wire f_fire0;
    wire _1304;
    wire _1305;
    wire _1400;
    wire [1:0] _5625;
    wire _5610;
    wire [1:0] _5612;
    wire _5608;
    wire [1:0] _5626;
    wire _5607;
    wire [1:0] _5629;
    wire _414;
    wire [1:0] _5631;
    wire [1:0] _5633;
    wire [1:0] _415;
    reg [1:0] _429;
    wire _1458;
    wire _417;
    wire _3773;
    wire _3775;
    wire _5635;
    wire _5645;
    wire _418;
    reg f_sweeping;
    wire _5658;
    wire _419;
    reg f_image_valid;
    wire _421;
    wire _2741;
    wire _2742;
    wire [7:0] _5682;
    wire [7:0] _422;
    reg [7:0] f_pout;
    wire _3698;
    wire [23:0] _424;
    wire [2:0] _3694;
    reg _3705;
    wire [7:0] _3769;
    wire [7:0] _5684;
    assign _1451 = _89[11:0];
    assign _1448 = _1441 < _1438;
    assign _1449 = _1423 & _1448;
    assign _1450 = _1449 ? _1438 : _1441;
    assign _1452 = _1450 < _1451;
    assign _1453 = _1452 ? _1451 : _1450;
    assign _1454 = _1434 ? _1450 : _1453;
    assign _1440 = 12'b000000000000;
    assign _1297 = 12'b111111111111;
    assign _1294 = _1292[11:0];
    assign _1291 = 13'b0000000000000;
    assign _1288 = 10'b0000000000;
    assign _1289 = { _1288,
                     _1285 };
    assign _1290 = _1281 - _1289;
    assign _1284 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1264 <= f_adjage0;
        1:
            _1264 <= f_adjage1;
        2:
            _1264 <= f_adjage2;
        default:
            _1264 <= f_adjage3;
        endcase
    end
    assign _1 = _1264;
    always @(posedge _407) begin
        if (_405)
            _1285 <= _1284;
        else
            _1285 <= _1;
    end
    assign _1286 = { _1288,
                     _1285 };
    assign _1271 = 13'b1111111111111;
    assign _1270 = _1268[12:0];
    assign _1265 = 16'b0001111111111111;
    assign _1269 = _1265 < _1268;
    assign _1272 = _1269 ? _1271 : _1270;
    assign _2 = _1272;
    always @(posedge _407) begin
        if (_405)
            _1281 <= _1291;
        else
            _1281 <= _2;
    end
    assign _1287 = _1281 < _1286;
    assign _1292 = _1287 ? _1291 : _1290;
    assign _1278 = 13'b0111111111111;
    assign _1293 = _1278 < _1292;
    assign _1296 = _1293 ? _1297 : _1294;
    assign _1276 = 1'b0;
    assign _1273 = 16'b1111111111111111;
    assign _1274 = _1268 == _1273;
    assign _3 = _1274;
    always @(posedge _407) begin
        if (_405)
            _1277 <= _1276;
        else
            _1277 <= _3;
    end
    assign _1298 = _1277 ? _1297 : _1296;
    assign _4 = _1298;
    always @(posedge _407) begin
        if (_405)
            _1441 <= _1440;
        else
            _1441 <= _4;
    end
    assign _1301 = _1268[11:0];
    always @* begin
        case (f_winner)
        0:
            _1267 <= _477;
        1:
            _1267 <= _953;
        2:
            _1267 <= _1091;
        default:
            _1267 <= _1266;
        endcase
    end
    always @* begin
        case (_1267)
        0:
            _1268 <= f_clk0;
        1:
            _1268 <= _483;
        2:
            _1268 <= _486;
        default:
            _1268 <= _486;
        endcase
    end
    assign _1299 = 16'b0000111111111111;
    assign _1300 = _1299 < _1268;
    assign _1303 = _1300 ? _1297 : _1301;
    assign _5 = _1303;
    always @(posedge _407) begin
        if (_405)
            _1438 <= _1440;
        else
            _1438 <= _5;
    end
    assign _1442 = _1438 < _1441;
    assign _1443 = _1423 & _1442;
    assign _1444 = _1443 ? _1438 : _1441;
    assign _1435 = _89[23:12];
    assign _1445 = _1435 < _1444;
    assign _1446 = _1445 ? _1435 : _1444;
    assign _1433 = 8'b00000000;
    assign _1434 = _1418 == _1433;
    assign _1447 = _1434 ? _1444 : _1446;
    assign _1431 = 8'b11111111;
    assign _1430 = _1428[7:0];
    assign _1425 = 2'b10;
    assign _1424 = 2'b01;
    assign _1413 = _1409 == _1412;
    assign _1405 = _1401 & _1404;
    assign _1414 = _1405 & _1413;
    assign _6 = _1414;
    always @(posedge _407) begin
        if (_405)
            _1423 <= _1276;
        else
            _1423 <= _6;
    end
    assign _1426 = _1423 ? _1425 : _1424;
    assign _1420 = 7'b0000000;
    assign _1427 = { _1420,
                     _1426 };
    assign _1418 = _89[31:24];
    assign _1419 = { gnd,
                     _1418 };
    assign _1428 = _1419 + _1427;
    assign _1429 = _1428[8:8];
    assign _1432 = _1429 ? _1431 : _1430;
    assign _1455 = { _1432,
                     _1447,
                     _1454 };
    assign _8 = host_cov_wdata;
    assign _1456 = _1417 ? _1455 : _8;
    assign _1469 = _1417 | f_host_cov_we;
    assign _1467 = ~ f_sweeping;
    assign _1462 = ~ _1404;
    assign _1460 = ~ _1417;
    assign _1459 = _58 & _1458;
    assign _1461 = _1459 & _1460;
    assign _1463 = _1461 & _1462;
    assign f_host_cov_we = _1463 & _1467;
    assign _1471 = ~ f_host_cov_we;
    assign _1470 = ~ _1417;
    assign _1472 = _1470 & _1471;
    assign _12 = _1412;
    always @(posedge _407) begin
        if (_405)
            _1476 <= _1433;
        else
            _1476 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1473 = _1404 ? _1412 : _14;
    assign _1477 = _1417 ? _1476 : _1473;
    assign _17 = host_rec_wdata;
    assign _2246 = _400[7:0];
    assign _2244 = 4'b0000;
    assign _2243 = _2166[3:0];
    assign _2245 = _2243 == _2244;
    assign _2247 = _2245 ? _2171 : _2246;
    assign _2241 = _400[15:8];
    assign _2239 = 4'b0001;
    assign _2238 = _2166[3:0];
    assign _2240 = _2238 == _2239;
    assign _2242 = _2240 ? _2171 : _2241;
    assign _2236 = _400[23:16];
    assign _2234 = 4'b0010;
    assign _2233 = _2166[3:0];
    assign _2235 = _2233 == _2234;
    assign _2237 = _2235 ? _2171 : _2236;
    assign _2231 = _400[31:24];
    assign _2229 = 4'b0011;
    assign _2228 = _2166[3:0];
    assign _2230 = _2228 == _2229;
    assign _2232 = _2230 ? _2171 : _2231;
    assign _2226 = _400[39:32];
    assign _2224 = 4'b0100;
    assign _2223 = _2166[3:0];
    assign _2225 = _2223 == _2224;
    assign _2227 = _2225 ? _2171 : _2226;
    assign _2221 = _400[47:40];
    assign _2219 = 4'b0101;
    assign _2218 = _2166[3:0];
    assign _2220 = _2218 == _2219;
    assign _2222 = _2220 ? _2171 : _2221;
    assign _2216 = _400[55:48];
    assign _2214 = 4'b0110;
    assign _2213 = _2166[3:0];
    assign _2215 = _2213 == _2214;
    assign _2217 = _2215 ? _2171 : _2216;
    assign _2211 = _400[63:56];
    assign _2209 = 4'b0111;
    assign _2208 = _2166[3:0];
    assign _2210 = _2208 == _2209;
    assign _2212 = _2210 ? _2171 : _2211;
    assign _2206 = _400[71:64];
    assign _2204 = 4'b1000;
    assign _2203 = _2166[3:0];
    assign _2205 = _2203 == _2204;
    assign _2207 = _2205 ? _2171 : _2206;
    assign _2201 = _400[79:72];
    assign _2199 = 4'b1001;
    assign _2198 = _2166[3:0];
    assign _2200 = _2198 == _2199;
    assign _2202 = _2200 ? _2171 : _2201;
    assign _2196 = _400[87:80];
    assign _2194 = 4'b1010;
    assign _2193 = _2166[3:0];
    assign _2195 = _2193 == _2194;
    assign _2197 = _2195 ? _2171 : _2196;
    assign _2191 = _400[95:88];
    assign _2189 = 4'b1011;
    assign _2188 = _2166[3:0];
    assign _2190 = _2188 == _2189;
    assign _2192 = _2190 ? _2171 : _2191;
    assign _2186 = _400[103:96];
    assign _2184 = 4'b1100;
    assign _2183 = _2166[3:0];
    assign _2185 = _2183 == _2184;
    assign _2187 = _2185 ? _2171 : _2186;
    assign _2181 = _400[111:104];
    assign _2179 = 4'b1101;
    assign _2178 = _2166[3:0];
    assign _2180 = _2178 == _2179;
    assign _2182 = _2180 ? _2171 : _2181;
    assign _2176 = _400[119:112];
    assign _2174 = 4'b1110;
    assign _2173 = _2166[3:0];
    assign _2175 = _2173 == _2174;
    assign _2177 = _2175 ? _2171 : _2176;
    assign _19 = host_pkt_wdata;
    assign _1495 = _1491 ? _19 : _1494;
    assign _20 = _1495;
    always @(posedge _407) begin
        if (_405)
            _1494 <= _1433;
        else
            _1494 <= _20;
    end
    assign _1835 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _1835;
    always @(posedge _407) begin
        if (_405)
            f_pkt_wd1 <= _1433;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2156 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2156;
    always @(posedge _407) begin
        if (_405)
            f_pkt_wd0 <= _1433;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_1785)
        0:
            _2171 <= f_pkt_wd0;
        1:
            _2171 <= f_pkt_wd1;
        2:
            _2171 <= _1494;
        default:
            _2171 <= _1494;
        endcase
    end
    assign _2170 = _400[127:120];
    assign _2168 = 4'b1111;
    assign _2167 = _2166[3:0];
    assign _2169 = _2167 == _2168;
    assign _2172 = _2169 ? _2171 : _2170;
    assign _2248 = { _2172,
                     _2177,
                     _2182,
                     _2187,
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
                     _2247 };
    assign _2249 = f_store_we ? _17 : _2248;
    assign _2250 = f_store_we | f_rmw_go;
    assign _2304 = f_pkt_g0 | f_pkt_g1;
    assign _2315 = _2304 | f_pkt_gh;
    assign _2251 = f_fetch_rd | f_sweeping;
    assign _2316 = _2251 | _2315;
    assign _2331 = f_beat[1:0];
    assign _2332 = { _1408,
                     _2331 };
    assign _2329 = f_sw_cnt[11:4];
    assign _27 = host_rec_waddr;
    assign _2324 = _2323[11:4];
    assign _2325 = f_store_we ? _27 : _2324;
    assign _2330 = f_sweeping ? _2329 : _2325;
    assign _2333 = f_fetch_rd ? _2332 : _2330;
    assign _2334 = { _1793,
                     _2114 };
    assign _2361 = _2337 ? _2360 : _2340;
    assign _31 = _2361;
    always @(posedge _407) begin
        if (_405)
            _2340 <= _1433;
        else
            _2340 <= _31;
    end
    assign _2398 = 3'b001;
    assign _2399 = _2397 ? _2398 : _2388;
    assign _2386 = 3'b100;
    assign _2385 = 3'b010;
    assign _2387 = f_lane0_out ? _2386 : _2385;
    assign _2388 = _2381 ? _2387 : _2384;
    assign _2400 = _2016 ? _2399 : _2388;
    assign _2402 = _2366 ? _1284 : _2400;
    assign _2404 = _2364 ? _1284 : _2402;
    assign _34 = _2404;
    always @(posedge _407) begin
        if (_405)
            _2384 <= _1284;
        else
            _2384 <= _34;
    end
    assign _2449 = { _820,
                     _823,
                     _826,
                     _829,
                     gnd,
                     _2384 };
    assign _2442 = _2440 ? _2398 : _2431;
    assign _2430 = f_lane1_out ? _2386 : _2385;
    assign _2431 = _2424 ? _2430 : _2427;
    assign _2443 = _1679 ? _2442 : _2431;
    assign _2445 = _2409 ? _1284 : _2443;
    assign _2447 = _2407 ? _1284 : _2445;
    assign _35 = _2447;
    always @(posedge _407) begin
        if (_405)
            _2427 <= _1284;
        else
            _2427 <= _35;
    end
    assign _2448 = { _834,
                     _837,
                     _840,
                     _843,
                     gnd,
                     _2427 };
    assign _2450 = { _2448,
                     _2449 };
    assign _2478 = 8'b00000001;
    assign _2479 = _2473 + _2478;
    assign _2475 = _2473 == _1431;
    assign _2476 = ~ _2475;
    assign _2467 = ~ _2055;
    assign _2464 = _2090 == _1284;
    assign _2465 = ~ _2464;
    assign _2461 = _1837 | _820;
    assign _2458 = ~ _2057;
    assign _2459 = _2364 & _2458;
    assign _2460 = _2459 & _378;
    assign _2462 = _2460 & _2461;
    assign _2466 = _2462 & _2465;
    assign _2468 = _2466 & _2467;
    assign _2457 = _2453 & _2456;
    assign _2469 = _2457 | _2468;
    assign _2470 = _2469 | _72;
    assign _2477 = _2470 & _2476;
    assign _2480 = _2477 ? _2479 : _2473;
    assign _2482 = _42 ? _1433 : _2480;
    assign _37 = _2482;
    always @(posedge _407) begin
        if (_405)
            _2473 <= _1433;
        else
            _2473 <= _37;
    end
    assign _2518 = _2512 + _2478;
    assign _2514 = _2512 == _1431;
    assign _2515 = ~ _2514;
    assign _2506 = ~ _1718;
    assign _2503 = _1753 == _1284;
    assign _2504 = ~ _2503;
    assign _2500 = _1497 | _834;
    assign _2497 = ~ _1720;
    assign _2498 = _2407 & _2497;
    assign _2499 = _2498 & _324;
    assign _2501 = _2499 & _2500;
    assign _2505 = _2501 & _2504;
    assign _2507 = _2505 & _2506;
    assign _2456 = _382 ? _2455 : _797;
    assign _2495 = _2492 & _2456;
    assign _2496 = _2494 | _2495;
    assign _2508 = _2496 | _2507;
    assign _2509 = _2508 | _71;
    assign _2516 = _2509 & _2515;
    assign _2519 = _2516 ? _2518 : _2512;
    assign _2521 = _42 ? _1433 : _2519;
    assign _38 = _2521;
    always @(posedge _407) begin
        if (_405)
            _2512 <= _1433;
        else
            _2512 <= _38;
    end
    assign _2578 = _2572 + _2478;
    assign _2574 = _2572 == _1431;
    assign _2575 = ~ _2574;
    assign _2568 = _2565 & _797;
    assign _2569 = _2567 | _2568;
    assign _2576 = _2569 & _2575;
    assign _2579 = _2576 ? _2578 : _2572;
    assign _2581 = _42 ? _1433 : _2579;
    assign _39 = _2581;
    always @(posedge _407) begin
        if (_405)
            _2572 <= _1433;
        else
            _2572 <= _39;
    end
    assign _2593 = _2587 + _2478;
    assign _2589 = _2587 == _1431;
    assign _2590 = ~ _2589;
    assign _2591 = _2584 & _2590;
    assign _2594 = _2591 ? _2593 : _2587;
    assign _2596 = _42 ? _1433 : _2594;
    assign _40 = _2596;
    always @(posedge _407) begin
        if (_405)
            _2587 <= _1433;
        else
            _2587 <= _40;
    end
    assign _2609 = _2603 + _2478;
    assign _2605 = _2603 == _1431;
    assign _2606 = ~ _2605;
    assign _2607 = _2600 & _2606;
    assign _2610 = _2607 ? _2609 : _2603;
    assign _42 = host_drop_clear;
    assign _2612 = _42 ? _1433 : _2610;
    assign _43 = _2612;
    always @(posedge _407) begin
        if (_405)
            _2603 <= _1433;
        else
            _2603 <= _43;
    end
    assign _2613 = { _2603,
                     _2587,
                     _2572,
                     _2512,
                     _2473 };
    assign _2664 = 1'b1;
    assign _2626 = f_act_en & _2625;
    assign _2660 = _2626 & _2659;
    assign _2665 = _2660 ? _2664 : _2663;
    assign _2667 = _60 ? _1276 : _2665;
    assign _45 = _2667;
    always @(posedge _407) begin
        if (_405)
            _2663 <= _1276;
        else
            _2663 <= _45;
    end
    assign _2671 = { _2287,
                     _2261 };
    assign _2732 = _2728 ? _2720 : _2731;
    assign _2734 = _60 ? _1284 : _2732;
    assign _50 = _2734;
    always @(posedge _407) begin
        if (_405)
            _2731 <= _1284;
        else
            _2731 <= _50;
    end
    assign _2727 = ~ _2726;
    assign _2717 = _2674 ? _2398 : _2385;
    assign _2713 = 3'b011;
    assign _2714 = _2687 ? _2713 : _2386;
    assign _2718 = _2682 ? _2717 : _2714;
    assign _2709 = 3'b101;
    assign _2708 = 3'b110;
    assign _2710 = _2701 ? _2709 : _2708;
    assign _2707 = 3'b111;
    assign _2711 = _2703 ? _2710 : _2707;
    assign _2719 = _2697 ? _2718 : _2711;
    assign _2702 = _180 & _382;
    assign _2698 = _307 | _58;
    assign _2699 = _2698 | _56;
    assign _2700 = _2699 | _258;
    assign _2701 = f_sweeping & _2700;
    assign _2703 = _2701 | _2702;
    assign _2704 = _2703 | _1487;
    assign _2693 = f_image_valid & _2692;
    assign _2694 = ~ _2693;
    assign _2695 = _421 & _2694;
    assign _2685 = _53[1:1];
    assign _2686 = _2685 & _2287;
    assign _53 = host_lane_we;
    assign _2683 = _53[0:0];
    assign _2684 = _2683 & _2261;
    assign _2687 = _2684 | _2686;
    assign _2696 = _2687 | _2695;
    assign _54 = _1404;
    always @(posedge _407) begin
        if (_405)
            _1417 <= _1276;
        else
            _1417 <= _54;
    end
    assign _2679 = _1404 | _1417;
    assign _2678 = _58 & _1458;
    assign _2680 = _2678 & _2679;
    assign _2676 = ~ _1458;
    assign _56 = host_cov_re;
    assign _58 = host_cov_we;
    assign _2675 = _58 | _56;
    assign _2677 = _2675 & _2676;
    assign _2681 = _2677 | _2680;
    assign _2673 = ~ _1458;
    assign _2672 = _307 | _304;
    assign _2674 = _2672 & _2673;
    assign _2682 = _2674 | _2681;
    assign _2697 = _2682 | _2696;
    assign _2705 = _2697 | _2704;
    assign _2720 = _2705 ? _2719 : _1284;
    assign _2722 = _2720 == _1284;
    assign _2723 = ~ _2722;
    assign _2728 = _2723 & _2727;
    assign _2736 = _2728 ? _2664 : _2726;
    assign _60 = host_err_clear;
    assign _2738 = _60 ? _1276 : _2736;
    assign _61 = _2738;
    always @(posedge _407) begin
        if (_405)
            _2726 <= _1276;
        else
            _2726 <= _61;
    end
    assign _63 = _1409;
    always @(posedge _407) begin
        if (_405)
            _1412 <= _1433;
        else
            _1412 <= _63;
    end
    assign _1409 = { _1408,
                     f_winner };
    assign _2598 = _1409 == _1412;
    assign _2599 = ~ _2598;
    assign _2739 = ~ _1404;
    assign _2740 = _1401 & _2739;
    assign _64 = _2740;
    always @(posedge _407) begin
        if (_405)
            _1404 <= _1276;
        else
            _1404 <= _64;
    end
    assign _66 = host_cover_en;
    assign _1401 = _1400 & _66;
    assign _2597 = _1401 & _1404;
    assign _2600 = _2597 & _2599;
    assign _2747 = _2600 ? _2664 : _2745;
    assign _2749 = _2742 ? _1276 : _2747;
    assign _67 = _2749;
    always @(posedge _407) begin
        if (_405)
            _2745 <= _1276;
        else
            _2745 <= _67;
    end
    assign _2584 = _111 & _2583;
    assign _2754 = _2584 ? _2664 : _2752;
    assign _2756 = _2742 ? _1276 : _2754;
    assign _69 = _2756;
    always @(posedge _407) begin
        if (_405)
            _2752 <= _1276;
        else
            _2752 <= _69;
    end
    assign _2757 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2757;
    assign _71 = f_pkt_drop1;
    assign _2759 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2759;
    assign _72 = f_pkt_drop0;
    assign _2766 = _72 | _71;
    assign _2764 = _383 & _2455;
    assign _2566 = ~ _2565;
    assign _2559 = _2524 & f_eng_push;
    assign _2567 = _2559 & _2566;
    assign _2493 = ~ _2492;
    assign _2489 = _2485 & _2488;
    assign _2494 = _2489 & _2493;
    assign _2761 = _2494 | _2567;
    assign _73 = _2761;
    assign _2762 = f_rx_push & _797;
    assign _2763 = _2762 | _73;
    assign _2765 = _2763 | _2764;
    assign _2767 = _2765 | _2766;
    assign _2772 = _2767 ? _2664 : _2770;
    assign _2774 = _2742 ? _1276 : _2772;
    assign _74 = _2774;
    always @(posedge _407) begin
        if (_405)
            _2770 <= _1276;
        else
            _2770 <= _74;
    end
    assign _2778 = _536[61:61];
    assign _2779 = f_entry_now & _2778;
    assign _2784 = _2779 ? _2664 : _2782;
    assign _78 = host_irq_ack;
    assign _2786 = _78 ? _1276 : _2784;
    assign _2788 = _2742 ? _1276 : _2786;
    assign _79 = _2788;
    always @(posedge _407) begin
        if (_405)
            _2782 <= _1276;
        else
            _2782 <= _79;
    end
    assign _2817 = f_policy == _2816;
    assign _2819 = _2817 ? _2664 : _2777;
    assign _2815 = f_policy == _3616;
    assign _2821 = _2815 ? _2664 : _2819;
    assign _2822 = f_viol_now ? _2821 : _2777;
    assign _2823 = _1400 ? _2777 : _2822;
    assign _2790 = _429 == _1425;
    assign _2824 = _2790 ? _2823 : _2777;
    assign _2826 = _2742 ? _1276 : _2824;
    assign _80 = _2826;
    always @(posedge _407) begin
        if (_405)
            _2777 <= _1276;
        else
            _2777 <= _80;
    end
    assign _2841 = ~ _2840;
    assign _82 = host_tx_wm;
    assign _2834 = { gnd,
                     _82 };
    assign _2835 = _2834 < _384;
    assign _2836 = ~ _2835;
    assign _84 = host_tx_wm_en;
    assign _2837 = _84 & _2836;
    assign _2829 = 5'b00001;
    assign _2827 = 5'b00000;
    assign _86 = host_rx_wm;
    assign _2828 = _86 == _2827;
    assign _2830 = _2828 ? _2829 : _86;
    assign _2831 = { gnd,
                     _2830 };
    assign _2832 = _178 < _2831;
    assign _2833 = ~ _2832;
    assign _2838 = _2833 | _2837;
    assign _2842 = _2838 | _2841;
    assign _2843 = _2842 | _2777;
    assign _2844 = _2843 | _2782;
    assign _89 = ram_cov_rdata;
    assign _2847 = 32'b00000000000000000000000000000000;
    assign _2845 = ~ f_sweeping;
    assign _2846 = _1458 & _2845;
    assign _2848 = _2846 ? _89 : _2847;
    assign _3398 = _2853 == _2707;
    assign _3399 = _2850 & _3398;
    assign _3396 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _407) begin
        if (_405)
            _3400 <= _3396;
        else
            if (_3399)
                _3400 <= _110;
    end
    assign _3392 = _2853 == _2708;
    assign _3393 = _2850 & _3392;
    always @(posedge _407) begin
        if (_405)
            _3394 <= _3396;
        else
            if (_3393)
                _3394 <= _110;
    end
    assign _3386 = _2853 == _2709;
    assign _3387 = _2850 & _3386;
    always @(posedge _407) begin
        if (_405)
            _3388 <= _3396;
        else
            if (_3387)
                _3388 <= _110;
    end
    assign _3380 = _2853 == _2386;
    assign _3381 = _2850 & _3380;
    always @(posedge _407) begin
        if (_405)
            _3382 <= _3396;
        else
            if (_3381)
                _3382 <= _110;
    end
    assign _3374 = _2853 == _2713;
    assign _3375 = _2850 & _3374;
    always @(posedge _407) begin
        if (_405)
            _3376 <= _3396;
        else
            if (_3375)
                _3376 <= _110;
    end
    assign _3368 = _2853 == _2385;
    assign _3369 = _2850 & _3368;
    always @(posedge _407) begin
        if (_405)
            _3370 <= _3396;
        else
            if (_3369)
                _3370 <= _110;
    end
    assign _3362 = _2853 == _2398;
    assign _3363 = _2850 & _3362;
    always @(posedge _407) begin
        if (_405)
            _3364 <= _3396;
        else
            if (_3363)
                _3364 <= _110;
    end
    assign _2855 = _2853 + _2398;
    assign _2856 = _2850 ? _2855 : _2853;
    assign _92 = _2856;
    always @(posedge _407) begin
        if (_405)
            _2853 <= _1284;
        else
            _2853 <= _92;
    end
    assign _3356 = _2853 == _1284;
    assign _3357 = _2850 & _3356;
    assign _3323 = _3214 - _3319;
    assign _2864 = 29'b11111111111111111111111111111;
    assign _2863 = 29'b00000000000000000000000000000;
    assign _2866 = 29'b00000000000000000000000000001;
    assign _2867 = ts_hi_m1 + _2866;
    assign _2860 = ts_reg[2:0];
    assign _2862 = _2860 == _2707;
    assign _2868 = _2862 ? _2867 : ts_hi_m1;
    assign _93 = _2868;
    always @(posedge _407) begin
        if (_405)
            ts_hi_m1 <= _2864;
        else
            ts_hi_m1 <= _93;
    end
    assign _3321 = ts_reg[31:3];
    assign _2886 = _2873 + _2398;
    assign _2882 = _2873 == _2707;
    assign _2883 = ~ _2882;
    assign _2880 = _898[0:0];
    assign _2884 = _2880 & _2883;
    assign _2887 = _2884 ? _2886 : _2873;
    assign _2877 = _898[0:0];
    assign _2878 = ~ _2877;
    assign _2875 = f_changed[0:0];
    assign _2874 = f_chg_now[0:0];
    assign _2876 = _2874 & _2875;
    assign _2879 = _2876 & _2878;
    assign _2889 = _2879 ? _2398 : _2887;
    assign _2870 = _429 == _1424;
    assign _2890 = _2870 ? _2889 : _2873;
    assign _94 = _2890;
    always @(posedge _407) begin
        if (_405)
            _2873 <= _1284;
        else
            _2873 <= _94;
    end
    assign _3312 = _898[0:0];
    assign _3314 = _3312 ? _2873 : _1284;
    assign _2907 = _2894 + _2398;
    assign _2903 = _2894 == _2707;
    assign _2904 = ~ _2903;
    assign _2901 = _898[1:1];
    assign _2905 = _2901 & _2904;
    assign _2908 = _2905 ? _2907 : _2894;
    assign _2898 = _898[1:1];
    assign _2899 = ~ _2898;
    assign _2896 = f_changed[1:1];
    assign _2895 = f_chg_now[1:1];
    assign _2897 = _2895 & _2896;
    assign _2900 = _2897 & _2899;
    assign _2910 = _2900 ? _2398 : _2908;
    assign _2891 = _429 == _1424;
    assign _2911 = _2891 ? _2910 : _2894;
    assign _95 = _2911;
    always @(posedge _407) begin
        if (_405)
            _2894 <= _1284;
        else
            _2894 <= _95;
    end
    assign _3309 = _898[1:1];
    assign _3311 = _3309 ? _2894 : _1284;
    assign _3315 = _3271 ? _3314 : _3311;
    assign _2928 = _2915 + _2398;
    assign _2924 = _2915 == _2707;
    assign _2925 = ~ _2924;
    assign _2922 = _898[2:2];
    assign _2926 = _2922 & _2925;
    assign _2929 = _2926 ? _2928 : _2915;
    assign _2919 = _898[2:2];
    assign _2920 = ~ _2919;
    assign _2917 = f_changed[2:2];
    assign _2916 = f_chg_now[2:2];
    assign _2918 = _2916 & _2917;
    assign _2921 = _2918 & _2920;
    assign _2931 = _2921 ? _2398 : _2929;
    assign _2912 = _429 == _1424;
    assign _2932 = _2912 ? _2931 : _2915;
    assign _96 = _2932;
    always @(posedge _407) begin
        if (_405)
            _2915 <= _1284;
        else
            _2915 <= _96;
    end
    assign _3305 = _898[2:2];
    assign _3307 = _3305 ? _2915 : _1284;
    assign _2949 = _2936 + _2398;
    assign _2945 = _2936 == _2707;
    assign _2946 = ~ _2945;
    assign _2943 = _898[3:3];
    assign _2947 = _2943 & _2946;
    assign _2950 = _2947 ? _2949 : _2936;
    assign _2940 = _898[3:3];
    assign _2941 = ~ _2940;
    assign _2938 = f_changed[3:3];
    assign _2937 = f_chg_now[3:3];
    assign _2939 = _2937 & _2938;
    assign _2942 = _2939 & _2941;
    assign _2952 = _2942 ? _2398 : _2950;
    assign _2933 = _429 == _1424;
    assign _2953 = _2933 ? _2952 : _2936;
    assign _97 = _2953;
    always @(posedge _407) begin
        if (_405)
            _2936 <= _1284;
        else
            _2936 <= _97;
    end
    assign _3302 = _898[3:3];
    assign _3304 = _3302 ? _2936 : _1284;
    assign _3308 = _3274 ? _3307 : _3304;
    assign _3316 = _3273 ? _3315 : _3308;
    assign _2970 = _2957 + _2398;
    assign _2966 = _2957 == _2707;
    assign _2967 = ~ _2966;
    assign _2964 = _898[4:4];
    assign _2968 = _2964 & _2967;
    assign _2971 = _2968 ? _2970 : _2957;
    assign _2961 = _898[4:4];
    assign _2962 = ~ _2961;
    assign _2959 = f_changed[4:4];
    assign _2958 = f_chg_now[4:4];
    assign _2960 = _2958 & _2959;
    assign _2963 = _2960 & _2962;
    assign _2973 = _2963 ? _2398 : _2971;
    assign _2954 = _429 == _1424;
    assign _2974 = _2954 ? _2973 : _2957;
    assign _98 = _2974;
    always @(posedge _407) begin
        if (_405)
            _2957 <= _1284;
        else
            _2957 <= _98;
    end
    assign _3297 = _898[4:4];
    assign _3299 = _3297 ? _2957 : _1284;
    assign _2991 = _2978 + _2398;
    assign _2987 = _2978 == _2707;
    assign _2988 = ~ _2987;
    assign _2985 = _898[5:5];
    assign _2989 = _2985 & _2988;
    assign _2992 = _2989 ? _2991 : _2978;
    assign _2982 = _898[5:5];
    assign _2983 = ~ _2982;
    assign _2980 = f_changed[5:5];
    assign _2979 = f_chg_now[5:5];
    assign _2981 = _2979 & _2980;
    assign _2984 = _2981 & _2983;
    assign _2994 = _2984 ? _2398 : _2992;
    assign _2975 = _429 == _1424;
    assign _2995 = _2975 ? _2994 : _2978;
    assign _99 = _2995;
    always @(posedge _407) begin
        if (_405)
            _2978 <= _1284;
        else
            _2978 <= _99;
    end
    assign _3294 = _898[5:5];
    assign _3296 = _3294 ? _2978 : _1284;
    assign _3300 = _3278 ? _3299 : _3296;
    assign _3012 = _2999 + _2398;
    assign _3008 = _2999 == _2707;
    assign _3009 = ~ _3008;
    assign _3006 = _898[6:6];
    assign _3010 = _3006 & _3009;
    assign _3013 = _3010 ? _3012 : _2999;
    assign _3003 = _898[6:6];
    assign _3004 = ~ _3003;
    assign _3001 = f_changed[6:6];
    assign _3000 = f_chg_now[6:6];
    assign _3002 = _3000 & _3001;
    assign _3005 = _3002 & _3004;
    assign _3015 = _3005 ? _2398 : _3013;
    assign _2996 = _429 == _1424;
    assign _3016 = _2996 ? _3015 : _2999;
    assign _100 = _3016;
    always @(posedge _407) begin
        if (_405)
            _2999 <= _1284;
        else
            _2999 <= _100;
    end
    assign _3290 = _898[6:6];
    assign _3292 = _3290 ? _2999 : _1284;
    assign _3033 = _3020 + _2398;
    assign _3029 = _3020 == _2707;
    assign _3030 = ~ _3029;
    assign _3027 = _898[7:7];
    assign _3031 = _3027 & _3030;
    assign _3034 = _3031 ? _3033 : _3020;
    assign _3024 = _898[7:7];
    assign _3025 = ~ _3024;
    assign _3022 = f_changed[7:7];
    assign _3021 = f_chg_now[7:7];
    assign _3023 = _3021 & _3022;
    assign _3026 = _3023 & _3025;
    assign _3036 = _3026 ? _2398 : _3034;
    assign _3017 = _429 == _1424;
    assign _3037 = _3017 ? _3036 : _3020;
    assign _101 = _3037;
    always @(posedge _407) begin
        if (_405)
            _3020 <= _1284;
        else
            _3020 <= _101;
    end
    assign _3287 = _898[7:7];
    assign _3289 = _3287 ? _3020 : _1284;
    assign _3293 = _3281 ? _3292 : _3289;
    assign _3301 = _3280 ? _3300 : _3293;
    assign _3317 = _3277 ? _3316 : _3301;
    assign _3282 = _927[7:7];
    assign _3281 = _927[6:6];
    assign _3283 = _3281 | _3282;
    assign _3279 = _927[5:5];
    assign _3278 = _927[4:4];
    assign _3280 = _3278 | _3279;
    assign _3284 = _3280 | _3283;
    assign _3275 = _927[3:3];
    assign _3274 = _927[2:2];
    assign _3276 = _3274 | _3275;
    assign _3272 = _927[1:1];
    assign _3271 = _927[0:0];
    assign _3273 = _3271 | _3272;
    assign _3277 = _3273 | _3276;
    assign _3285 = _3277 | _3284;
    assign _3318 = _3285 ? _3317 : _1284;
    assign _3055 = _3042 + _2398;
    assign _3051 = _3042 == _2707;
    assign _3052 = ~ _3051;
    assign _3049 = f_changed[0:0];
    assign _3053 = _3049 & _3052;
    assign _3056 = _3053 ? _3055 : _3042;
    assign _3046 = f_changed[0:0];
    assign _3047 = ~ _3046;
    assign _3045 = f_chg_now[0:0];
    assign _3048 = _3045 & _3047;
    assign _3058 = _3048 ? _2398 : _3056;
    assign _3039 = _429 == _1425;
    assign _3044 = _3039 ? _1284 : _3042;
    assign _3038 = _429 == _1424;
    assign _3059 = _3038 ? _3058 : _3044;
    assign _102 = _3059;
    always @(posedge _407) begin
        if (_405)
            _3042 <= _1284;
        else
            _3042 <= _102;
    end
    assign _3260 = f_watch[0:0];
    assign _3259 = f_changed[0:0];
    assign _3261 = _3259 & _3260;
    assign _3263 = _3261 ? _3042 : _1284;
    assign _3077 = _3064 + _2398;
    assign _3073 = _3064 == _2707;
    assign _3074 = ~ _3073;
    assign _3071 = f_changed[1:1];
    assign _3075 = _3071 & _3074;
    assign _3078 = _3075 ? _3077 : _3064;
    assign _3068 = f_changed[1:1];
    assign _3069 = ~ _3068;
    assign _3067 = f_chg_now[1:1];
    assign _3070 = _3067 & _3069;
    assign _3080 = _3070 ? _2398 : _3078;
    assign _3061 = _429 == _1425;
    assign _3066 = _3061 ? _1284 : _3064;
    assign _3060 = _429 == _1424;
    assign _3081 = _3060 ? _3080 : _3066;
    assign _103 = _3081;
    always @(posedge _407) begin
        if (_405)
            _3064 <= _1284;
        else
            _3064 <= _103;
    end
    assign _3255 = f_watch[1:1];
    assign _3254 = f_changed[1:1];
    assign _3256 = _3254 & _3255;
    assign _3258 = _3256 ? _3064 : _1284;
    assign _3264 = _3258 < _3263;
    assign _3265 = _3264 ? _3263 : _3258;
    assign _3099 = _3086 + _2398;
    assign _3095 = _3086 == _2707;
    assign _3096 = ~ _3095;
    assign _3093 = f_changed[2:2];
    assign _3097 = _3093 & _3096;
    assign _3100 = _3097 ? _3099 : _3086;
    assign _3090 = f_changed[2:2];
    assign _3091 = ~ _3090;
    assign _3089 = f_chg_now[2:2];
    assign _3092 = _3089 & _3091;
    assign _3102 = _3092 ? _2398 : _3100;
    assign _3083 = _429 == _1425;
    assign _3088 = _3083 ? _1284 : _3086;
    assign _3082 = _429 == _1424;
    assign _3103 = _3082 ? _3102 : _3088;
    assign _104 = _3103;
    always @(posedge _407) begin
        if (_405)
            _3086 <= _1284;
        else
            _3086 <= _104;
    end
    assign _3248 = f_watch[2:2];
    assign _3247 = f_changed[2:2];
    assign _3249 = _3247 & _3248;
    assign _3251 = _3249 ? _3086 : _1284;
    assign _3121 = _3108 + _2398;
    assign _3117 = _3108 == _2707;
    assign _3118 = ~ _3117;
    assign _3115 = f_changed[3:3];
    assign _3119 = _3115 & _3118;
    assign _3122 = _3119 ? _3121 : _3108;
    assign _3112 = f_changed[3:3];
    assign _3113 = ~ _3112;
    assign _3111 = f_chg_now[3:3];
    assign _3114 = _3111 & _3113;
    assign _3124 = _3114 ? _2398 : _3122;
    assign _3105 = _429 == _1425;
    assign _3110 = _3105 ? _1284 : _3108;
    assign _3104 = _429 == _1424;
    assign _3125 = _3104 ? _3124 : _3110;
    assign _105 = _3125;
    always @(posedge _407) begin
        if (_405)
            _3108 <= _1284;
        else
            _3108 <= _105;
    end
    assign _3243 = f_watch[3:3];
    assign _3242 = f_changed[3:3];
    assign _3244 = _3242 & _3243;
    assign _3246 = _3244 ? _3108 : _1284;
    assign _3252 = _3246 < _3251;
    assign _3253 = _3252 ? _3251 : _3246;
    assign _3266 = _3253 < _3265;
    assign _3267 = _3266 ? _3265 : _3253;
    assign _3143 = _3130 + _2398;
    assign _3139 = _3130 == _2707;
    assign _3140 = ~ _3139;
    assign _3137 = f_changed[4:4];
    assign _3141 = _3137 & _3140;
    assign _3144 = _3141 ? _3143 : _3130;
    assign _3134 = f_changed[4:4];
    assign _3135 = ~ _3134;
    assign _3133 = f_chg_now[4:4];
    assign _3136 = _3133 & _3135;
    assign _3146 = _3136 ? _2398 : _3144;
    assign _3127 = _429 == _1425;
    assign _3132 = _3127 ? _1284 : _3130;
    assign _3126 = _429 == _1424;
    assign _3147 = _3126 ? _3146 : _3132;
    assign _106 = _3147;
    always @(posedge _407) begin
        if (_405)
            _3130 <= _1284;
        else
            _3130 <= _106;
    end
    assign _3234 = f_watch[4:4];
    assign _3233 = f_changed[4:4];
    assign _3235 = _3233 & _3234;
    assign _3237 = _3235 ? _3130 : _1284;
    assign _3165 = _3152 + _2398;
    assign _3161 = _3152 == _2707;
    assign _3162 = ~ _3161;
    assign _3159 = f_changed[5:5];
    assign _3163 = _3159 & _3162;
    assign _3166 = _3163 ? _3165 : _3152;
    assign _3156 = f_changed[5:5];
    assign _3157 = ~ _3156;
    assign _3155 = f_chg_now[5:5];
    assign _3158 = _3155 & _3157;
    assign _3168 = _3158 ? _2398 : _3166;
    assign _3149 = _429 == _1425;
    assign _3154 = _3149 ? _1284 : _3152;
    assign _3148 = _429 == _1424;
    assign _3169 = _3148 ? _3168 : _3154;
    assign _107 = _3169;
    always @(posedge _407) begin
        if (_405)
            _3152 <= _1284;
        else
            _3152 <= _107;
    end
    assign _3229 = f_watch[5:5];
    assign _3228 = f_changed[5:5];
    assign _3230 = _3228 & _3229;
    assign _3232 = _3230 ? _3152 : _1284;
    assign _3238 = _3232 < _3237;
    assign _3239 = _3238 ? _3237 : _3232;
    assign _3187 = _3174 + _2398;
    assign _3183 = _3174 == _2707;
    assign _3184 = ~ _3183;
    assign _3181 = f_changed[6:6];
    assign _3185 = _3181 & _3184;
    assign _3188 = _3185 ? _3187 : _3174;
    assign _3178 = f_changed[6:6];
    assign _3179 = ~ _3178;
    assign _3177 = f_chg_now[6:6];
    assign _3180 = _3177 & _3179;
    assign _3190 = _3180 ? _2398 : _3188;
    assign _3171 = _429 == _1425;
    assign _3176 = _3171 ? _1284 : _3174;
    assign _3170 = _429 == _1424;
    assign _3191 = _3170 ? _3190 : _3176;
    assign _108 = _3191;
    always @(posedge _407) begin
        if (_405)
            _3174 <= _1284;
        else
            _3174 <= _108;
    end
    assign _3222 = f_watch[6:6];
    assign _3221 = f_changed[6:6];
    assign _3223 = _3221 & _3222;
    assign _3225 = _3223 ? _3174 : _1284;
    assign _3209 = _3196 + _2398;
    assign _3205 = _3196 == _2707;
    assign _3206 = ~ _3205;
    assign _3203 = f_changed[7:7];
    assign _3207 = _3203 & _3206;
    assign _3210 = _3207 ? _3209 : _3196;
    assign _3200 = f_changed[7:7];
    assign _3201 = ~ _3200;
    assign _3199 = f_chg_now[7:7];
    assign _3202 = _3199 & _3201;
    assign _3212 = _3202 ? _2398 : _3210;
    assign _3193 = _429 == _1425;
    assign _3198 = _3193 ? _1284 : _3196;
    assign _3192 = _429 == _1424;
    assign _3213 = _3192 ? _3212 : _3198;
    assign _109 = _3213;
    always @(posedge _407) begin
        if (_405)
            _3196 <= _1284;
        else
            _3196 <= _109;
    end
    assign _3217 = f_watch[7:7];
    assign _3216 = f_changed[7:7];
    assign _3218 = _3216 & _3217;
    assign _3220 = _3218 ? _3196 : _1284;
    assign _3226 = _3220 < _3225;
    assign _3227 = _3226 ? _3225 : _3220;
    assign _3240 = _3227 < _3239;
    assign _3241 = _3240 ? _3239 : _3227;
    assign _3268 = _3241 < _3267;
    assign _3269 = _3268 ? _3267 : _3241;
    assign _3270 = f_unexp_now ? _3269 : _1284;
    assign _3319 = f_amb_now ? _3318 : _3270;
    assign _3214 = ts_reg[2:0];
    assign _3320 = _3214 < _3319;
    assign _3322 = _3320 ? ts_hi_m1 : _3321;
    assign _3324 = { _3322,
                     _3323 };
    assign _3328 = { _3324,
                     _1408,
                     _3327,
                     _452 };
    always @(posedge _407) begin
        if (_405)
            _3331 <= _3396;
        else
            _3331 <= _3328;
    end
    assign _110 = _3331;
    always @(posedge _407) begin
        if (_405)
            _3358 <= _3396;
        else
            if (_3357)
                _3358 <= _110;
    end
    assign _3351 = _3349 + _2398;
    assign _3341 = _112 + _2239;
    assign _3339 = _112 - _2239;
    assign _3342 = _2850 ? _3341 : _3339;
    assign _2583 = _112 == _2204;
    assign _2849 = ~ _2583;
    always @(posedge _407) begin
        if (_405)
            _3334 <= _1276;
        else
            _3334 <= f_viol_now;
    end
    assign _111 = _3334;
    assign _2850 = _111 & _2849;
    assign _3337 = _2850 ^ _3336;
    assign _3343 = _3337 ? _3342 : _112;
    always @(posedge _407) begin
        if (_405)
            _3346 <= _2244;
        else
            _3346 <= _3343;
    end
    assign _112 = _3346;
    assign _2840 = _112 == _2244;
    assign _3335 = ~ _2840;
    assign _114 = host_vlog_pop;
    assign _3336 = _114 & _3335;
    assign _3352 = _3336 ? _3351 : _3349;
    assign _115 = _3352;
    always @(posedge _407) begin
        if (_405)
            _3349 <= _1284;
        else
            _3349 <= _115;
    end
    always @* begin
        case (_3349)
        0:
            _3401 <= _3358;
        1:
            _3401 <= _3364;
        2:
            _3401 <= _3370;
        3:
            _3401 <= _3376;
        4:
            _3401 <= _3382;
        5:
            _3401 <= _3388;
        6:
            _3401 <= _3394;
        default:
            _3401 <= _3400;
        endcase
    end
    assign _3608 = 5'b11111;
    assign _3609 = _3408 == _3608;
    assign _3610 = _3405 & _3609;
    always @(posedge _407) begin
        if (_405)
            _3611 <= _1433;
        else
            if (_3610)
                _3611 <= _211;
    end
    assign _3602 = 5'b11110;
    assign _3603 = _3408 == _3602;
    assign _3604 = _3405 & _3603;
    always @(posedge _407) begin
        if (_405)
            _3605 <= _1433;
        else
            if (_3604)
                _3605 <= _211;
    end
    assign _3596 = 5'b11101;
    assign _3597 = _3408 == _3596;
    assign _3598 = _3405 & _3597;
    always @(posedge _407) begin
        if (_405)
            _3599 <= _1433;
        else
            if (_3598)
                _3599 <= _211;
    end
    assign _3590 = 5'b11100;
    assign _3591 = _3408 == _3590;
    assign _3592 = _3405 & _3591;
    always @(posedge _407) begin
        if (_405)
            _3593 <= _1433;
        else
            if (_3592)
                _3593 <= _211;
    end
    assign _3584 = 5'b11011;
    assign _3585 = _3408 == _3584;
    assign _3586 = _3405 & _3585;
    always @(posedge _407) begin
        if (_405)
            _3587 <= _1433;
        else
            if (_3586)
                _3587 <= _211;
    end
    assign _3578 = 5'b11010;
    assign _3579 = _3408 == _3578;
    assign _3580 = _3405 & _3579;
    always @(posedge _407) begin
        if (_405)
            _3581 <= _1433;
        else
            if (_3580)
                _3581 <= _211;
    end
    assign _3572 = 5'b11001;
    assign _3573 = _3408 == _3572;
    assign _3574 = _3405 & _3573;
    always @(posedge _407) begin
        if (_405)
            _3575 <= _1433;
        else
            if (_3574)
                _3575 <= _211;
    end
    assign _3566 = 5'b11000;
    assign _3567 = _3408 == _3566;
    assign _3568 = _3405 & _3567;
    always @(posedge _407) begin
        if (_405)
            _3569 <= _1433;
        else
            if (_3568)
                _3569 <= _211;
    end
    assign _3560 = 5'b10111;
    assign _3561 = _3408 == _3560;
    assign _3562 = _3405 & _3561;
    always @(posedge _407) begin
        if (_405)
            _3563 <= _1433;
        else
            if (_3562)
                _3563 <= _211;
    end
    assign _3554 = 5'b10110;
    assign _3555 = _3408 == _3554;
    assign _3556 = _3405 & _3555;
    always @(posedge _407) begin
        if (_405)
            _3557 <= _1433;
        else
            if (_3556)
                _3557 <= _211;
    end
    assign _3548 = 5'b10101;
    assign _3549 = _3408 == _3548;
    assign _3550 = _3405 & _3549;
    always @(posedge _407) begin
        if (_405)
            _3551 <= _1433;
        else
            if (_3550)
                _3551 <= _211;
    end
    assign _3542 = 5'b10100;
    assign _3543 = _3408 == _3542;
    assign _3544 = _3405 & _3543;
    always @(posedge _407) begin
        if (_405)
            _3545 <= _1433;
        else
            if (_3544)
                _3545 <= _211;
    end
    assign _3536 = 5'b10011;
    assign _3537 = _3408 == _3536;
    assign _3538 = _3405 & _3537;
    always @(posedge _407) begin
        if (_405)
            _3539 <= _1433;
        else
            if (_3538)
                _3539 <= _211;
    end
    assign _3530 = 5'b10010;
    assign _3531 = _3408 == _3530;
    assign _3532 = _3405 & _3531;
    always @(posedge _407) begin
        if (_405)
            _3533 <= _1433;
        else
            if (_3532)
                _3533 <= _211;
    end
    assign _3524 = 5'b10001;
    assign _3525 = _3408 == _3524;
    assign _3526 = _3405 & _3525;
    always @(posedge _407) begin
        if (_405)
            _3527 <= _1433;
        else
            if (_3526)
                _3527 <= _211;
    end
    assign _3518 = 5'b10000;
    assign _3519 = _3408 == _3518;
    assign _3520 = _3405 & _3519;
    always @(posedge _407) begin
        if (_405)
            _3521 <= _1433;
        else
            if (_3520)
                _3521 <= _211;
    end
    assign _3512 = 5'b01111;
    assign _3513 = _3408 == _3512;
    assign _3514 = _3405 & _3513;
    always @(posedge _407) begin
        if (_405)
            _3515 <= _1433;
        else
            if (_3514)
                _3515 <= _211;
    end
    assign _3506 = 5'b01110;
    assign _3507 = _3408 == _3506;
    assign _3508 = _3405 & _3507;
    always @(posedge _407) begin
        if (_405)
            _3509 <= _1433;
        else
            if (_3508)
                _3509 <= _211;
    end
    assign _3500 = 5'b01101;
    assign _3501 = _3408 == _3500;
    assign _3502 = _3405 & _3501;
    always @(posedge _407) begin
        if (_405)
            _3503 <= _1433;
        else
            if (_3502)
                _3503 <= _211;
    end
    assign _3494 = 5'b01100;
    assign _3495 = _3408 == _3494;
    assign _3496 = _3405 & _3495;
    always @(posedge _407) begin
        if (_405)
            _3497 <= _1433;
        else
            if (_3496)
                _3497 <= _211;
    end
    assign _3488 = 5'b01011;
    assign _3489 = _3408 == _3488;
    assign _3490 = _3405 & _3489;
    always @(posedge _407) begin
        if (_405)
            _3491 <= _1433;
        else
            if (_3490)
                _3491 <= _211;
    end
    assign _3482 = 5'b01010;
    assign _3483 = _3408 == _3482;
    assign _3484 = _3405 & _3483;
    always @(posedge _407) begin
        if (_405)
            _3485 <= _1433;
        else
            if (_3484)
                _3485 <= _211;
    end
    assign _3476 = 5'b01001;
    assign _3477 = _3408 == _3476;
    assign _3478 = _3405 & _3477;
    always @(posedge _407) begin
        if (_405)
            _3479 <= _1433;
        else
            if (_3478)
                _3479 <= _211;
    end
    assign _3470 = 5'b01000;
    assign _3471 = _3408 == _3470;
    assign _3472 = _3405 & _3471;
    always @(posedge _407) begin
        if (_405)
            _3473 <= _1433;
        else
            if (_3472)
                _3473 <= _211;
    end
    assign _3464 = 5'b00111;
    assign _3465 = _3408 == _3464;
    assign _3466 = _3405 & _3465;
    always @(posedge _407) begin
        if (_405)
            _3467 <= _1433;
        else
            if (_3466)
                _3467 <= _211;
    end
    assign _3458 = 5'b00110;
    assign _3459 = _3408 == _3458;
    assign _3460 = _3405 & _3459;
    always @(posedge _407) begin
        if (_405)
            _3461 <= _1433;
        else
            if (_3460)
                _3461 <= _211;
    end
    assign _3452 = 5'b00101;
    assign _3453 = _3408 == _3452;
    assign _3454 = _3405 & _3453;
    always @(posedge _407) begin
        if (_405)
            _3455 <= _1433;
        else
            if (_3454)
                _3455 <= _211;
    end
    assign _3446 = 5'b00100;
    assign _3447 = _3408 == _3446;
    assign _3448 = _3405 & _3447;
    always @(posedge _407) begin
        if (_405)
            _3449 <= _1433;
        else
            if (_3448)
                _3449 <= _211;
    end
    assign _3440 = 5'b00011;
    assign _3441 = _3408 == _3440;
    assign _3442 = _3405 & _3441;
    always @(posedge _407) begin
        if (_405)
            _3443 <= _1433;
        else
            if (_3442)
                _3443 <= _211;
    end
    assign _3434 = 5'b00010;
    assign _3435 = _3408 == _3434;
    assign _3436 = _3405 & _3435;
    always @(posedge _407) begin
        if (_405)
            _3437 <= _1433;
        else
            if (_3436)
                _3437 <= _211;
    end
    assign _3429 = _3408 == _2829;
    assign _3430 = _3405 & _3429;
    always @(posedge _407) begin
        if (_405)
            _3431 <= _1433;
        else
            if (_3430)
                _3431 <= _211;
    end
    assign _3410 = _3408 + _2829;
    assign _3411 = _3405 ? _3410 : _3408;
    assign _118 = _3411;
    always @(posedge _407) begin
        if (_405)
            _3408 <= _2827;
        else
            _3408 <= _118;
    end
    assign _3423 = _3408 == _2827;
    assign _3424 = _3405 & _3423;
    always @(posedge _407) begin
        if (_405)
            _3425 <= _1433;
        else
            if (_3424)
                _3425 <= _211;
    end
    assign _3418 = _3416 + _2829;
    assign _3419 = _3413 ? _3418 : _3416;
    assign _119 = _3419;
    always @(posedge _407) begin
        if (_405)
            _3416 <= _2827;
        else
            _3416 <= _119;
    end
    always @* begin
        case (_3416)
        0:
            _3612 <= _3425;
        1:
            _3612 <= _3431;
        2:
            _3612 <= _3437;
        3:
            _3612 <= _3443;
        4:
            _3612 <= _3449;
        5:
            _3612 <= _3455;
        6:
            _3612 <= _3461;
        7:
            _3612 <= _3467;
        8:
            _3612 <= _3473;
        9:
            _3612 <= _3479;
        10:
            _3612 <= _3485;
        11:
            _3612 <= _3491;
        12:
            _3612 <= _3497;
        13:
            _3612 <= _3503;
        14:
            _3612 <= _3509;
        15:
            _3612 <= _3515;
        16:
            _3612 <= _3521;
        17:
            _3612 <= _3527;
        18:
            _3612 <= _3533;
        19:
            _3612 <= _3539;
        20:
            _3612 <= _3545;
        21:
            _3612 <= _3551;
        22:
            _3612 <= _3557;
        23:
            _3612 <= _3563;
        24:
            _3612 <= _3569;
        25:
            _3612 <= _3575;
        26:
            _3612 <= _3581;
        27:
            _3612 <= _3587;
        28:
            _3612 <= _3593;
        29:
            _3612 <= _3599;
        30:
            _3612 <= _3605;
        default:
            _3612 <= _3611;
        endcase
    end
    assign _3613 = 32'b00000000000000000000000000000001;
    assign _3614 = ts_reg + _3613;
    assign _123 = _3614;
    always @(posedge _407) begin
        if (_405)
            ts_reg <= _2847;
        else
            ts_reg <= _123;
    end
    assign _3616 = 2'b00;
    assign _3325 = { _2804,
                     f_unexp_now };
    assign _3327 = f_amb_now ? _3616 : _3325;
    always @(posedge _407) begin
        if (_405)
            _3617 <= _3616;
        else
            _3617 <= _3327;
    end
    always @(posedge _407) begin
        if (_405)
            _3620 <= _1276;
        else
            _3620 <= f_viol_now;
    end
    always @(posedge _407) begin
        if (_405)
            _3623 <= _3616;
        else
            _3623 <= f_winner;
    end
    always @(posedge _407) begin
        if (_405)
            _3626 <= _1276;
        else
            _3626 <= _1400;
    end
    assign _3627 = _536[60:60];
    assign _3628 = f_in_eval & _3627;
    assign _3629 = ~ _1458;
    assign _3770 = _136 & _3769;
    assign _3771 = ~ _3770;
    assign _3651 = _536[23:16];
    assign _3649 = _921[86:79];
    assign _3648 = _915[86:79];
    assign _3647 = _909[86:79];
    assign _3646 = _445[86:79];
    always @* begin
        case (f_winner)
        0:
            _3650 <= _3646;
        1:
            _3650 <= _3647;
        2:
            _3650 <= _3648;
        default:
            _3650 <= _3649;
        endcase
    end
    assign _3652 = f_entry_now ? _3651 : _3650;
    assign _3653 = _3652 & _3643;
    assign _3644 = ~ _3643;
    assign _3645 = f_poe & _3644;
    assign _3654 = _3645 | _3653;
    assign _3688 = _3654 | _3687;
    assign _3689 = _3633 ? _3688 : f_poe;
    assign _3691 = _414 ? _1433 : _3689;
    assign _3693 = _2742 ? _1433 : _3691;
    assign _133 = _3693;
    always @(posedge _407) begin
        if (_405)
            f_poe <= _1433;
        else
            f_poe <= _133;
    end
    assign _3772 = f_poe & _3771;
    assign _136 = host_open_drain;
    assign _5683 = ~ _136;
    assign _3767 = f_lane1_out & _3761;
    assign _3766 = ~ f_lane1_out;
    assign _3764 = ~ f_lane0_out;
    assign _3765 = _3764 & _3761;
    assign _3763 = f_lane0_out & _3761;
    assign _3762 = ~ f_lane0_out;
    assign _3761 = f_pout[0:0];
    assign _3760 = _424[2:0];
    always @* begin
        case (_3760)
        0:
            _3768 <= _3761;
        1:
            _3768 <= f_lane0_out;
        2:
            _3768 <= _3762;
        3:
            _3768 <= _3763;
        4:
            _3768 <= _3765;
        5:
            _3768 <= f_lane1_out;
        6:
            _3768 <= _3766;
        default:
            _3768 <= _3767;
        endcase
    end
    assign _3758 = f_lane1_out & _3752;
    assign _3757 = ~ f_lane1_out;
    assign _3755 = ~ f_lane0_out;
    assign _3756 = _3755 & _3752;
    assign _3754 = f_lane0_out & _3752;
    assign _3753 = ~ f_lane0_out;
    assign _3752 = f_pout[1:1];
    assign _3751 = _424[5:3];
    always @* begin
        case (_3751)
        0:
            _3759 <= _3752;
        1:
            _3759 <= f_lane0_out;
        2:
            _3759 <= _3753;
        3:
            _3759 <= _3754;
        4:
            _3759 <= _3756;
        5:
            _3759 <= f_lane1_out;
        6:
            _3759 <= _3757;
        default:
            _3759 <= _3758;
        endcase
    end
    assign _3749 = f_lane1_out & _3743;
    assign _3748 = ~ f_lane1_out;
    assign _3746 = ~ f_lane0_out;
    assign _3747 = _3746 & _3743;
    assign _3745 = f_lane0_out & _3743;
    assign _3744 = ~ f_lane0_out;
    assign _3743 = f_pout[2:2];
    assign _3742 = _424[8:6];
    always @* begin
        case (_3742)
        0:
            _3750 <= _3743;
        1:
            _3750 <= f_lane0_out;
        2:
            _3750 <= _3744;
        3:
            _3750 <= _3745;
        4:
            _3750 <= _3747;
        5:
            _3750 <= f_lane1_out;
        6:
            _3750 <= _3748;
        default:
            _3750 <= _3749;
        endcase
    end
    assign _3740 = f_lane1_out & _3734;
    assign _3739 = ~ f_lane1_out;
    assign _3737 = ~ f_lane0_out;
    assign _3738 = _3737 & _3734;
    assign _3736 = f_lane0_out & _3734;
    assign _3735 = ~ f_lane0_out;
    assign _3734 = f_pout[3:3];
    assign _3733 = _424[11:9];
    always @* begin
        case (_3733)
        0:
            _3741 <= _3734;
        1:
            _3741 <= f_lane0_out;
        2:
            _3741 <= _3735;
        3:
            _3741 <= _3736;
        4:
            _3741 <= _3738;
        5:
            _3741 <= f_lane1_out;
        6:
            _3741 <= _3739;
        default:
            _3741 <= _3740;
        endcase
    end
    assign _3731 = f_lane1_out & _3725;
    assign _3730 = ~ f_lane1_out;
    assign _3728 = ~ f_lane0_out;
    assign _3729 = _3728 & _3725;
    assign _3727 = f_lane0_out & _3725;
    assign _3726 = ~ f_lane0_out;
    assign _3725 = f_pout[4:4];
    assign _3724 = _424[14:12];
    always @* begin
        case (_3724)
        0:
            _3732 <= _3725;
        1:
            _3732 <= f_lane0_out;
        2:
            _3732 <= _3726;
        3:
            _3732 <= _3727;
        4:
            _3732 <= _3729;
        5:
            _3732 <= f_lane1_out;
        6:
            _3732 <= _3730;
        default:
            _3732 <= _3731;
        endcase
    end
    assign _3722 = f_lane1_out & _3716;
    assign _3721 = ~ f_lane1_out;
    assign _3719 = ~ f_lane0_out;
    assign _3720 = _3719 & _3716;
    assign _3718 = f_lane0_out & _3716;
    assign _3717 = ~ f_lane0_out;
    assign _3716 = f_pout[5:5];
    assign _3715 = _424[17:15];
    always @* begin
        case (_3715)
        0:
            _3723 <= _3716;
        1:
            _3723 <= f_lane0_out;
        2:
            _3723 <= _3717;
        3:
            _3723 <= _3718;
        4:
            _3723 <= _3720;
        5:
            _3723 <= f_lane1_out;
        6:
            _3723 <= _3721;
        default:
            _3723 <= _3722;
        endcase
    end
    assign _3713 = f_lane1_out & _3707;
    assign _3712 = ~ f_lane1_out;
    assign _3710 = ~ f_lane0_out;
    assign _3711 = _3710 & _3707;
    assign _3709 = f_lane0_out & _3707;
    assign _3708 = ~ f_lane0_out;
    assign _3707 = f_pout[6:6];
    assign _3706 = _424[20:18];
    always @* begin
        case (_3706)
        0:
            _3714 <= _3707;
        1:
            _3714 <= f_lane0_out;
        2:
            _3714 <= _3708;
        3:
            _3714 <= _3709;
        4:
            _3714 <= _3711;
        5:
            _3714 <= f_lane1_out;
        6:
            _3714 <= _3712;
        default:
            _3714 <= _3713;
        endcase
    end
    assign _3704 = f_lane1_out & _3698;
    assign _3703 = ~ f_lane1_out;
    assign _3701 = ~ f_lane0_out;
    assign _3702 = _3701 & _3698;
    assign _3700 = f_lane0_out & _3698;
    assign _3699 = ~ f_lane0_out;
    assign _5675 = { _5673,
                     _5672 };
    assign _5672 = _788[0:0];
    assign _5673 = { _5672,
                     _5672 };
    assign _5674 = { _5673,
                     _5673 };
    assign _5676 = { _5674,
                     _5675 };
    assign _5677 = { _5676,
                     _5672 };
    assign _5678 = _5677 & _3687;
    assign _3685 = _3681 & _3679;
    assign _3684 = _3681 & _3677;
    assign _3683 = _3681 & _3674;
    assign _3681 = ~ _3668;
    assign _3682 = _3681 & _3671;
    assign _3679 = _3676 & _3673;
    assign _3680 = _3668 & _3679;
    assign _3676 = ~ _3669;
    assign _3677 = _3676 & _3670;
    assign _3678 = _3668 & _3677;
    assign _3673 = ~ _3670;
    assign _3674 = _3669 & _3673;
    assign _3675 = _3668 & _3674;
    assign _3670 = _3667[0:0];
    assign _3669 = _3667[1:1];
    assign _3671 = _3669 & _3670;
    assign _3668 = _3667[2:2];
    assign _3672 = _3668 & _3671;
    assign _3686 = { _3672,
                     _3675,
                     _3678,
                     _3680,
                     _3682,
                     _3683,
                     _3684,
                     _3685 };
    assign _3655 = ~ f_entry_now;
    assign _3661 = _3655 & _3660;
    assign _3687 = _3661 ? _3686 : _1433;
    assign _5670 = ~ _3687;
    assign _5666 = _536[15:8];
    assign _5664 = _921[78:71];
    assign _5663 = _915[78:71];
    assign _5662 = _909[78:71];
    assign _5661 = _445[78:71];
    always @* begin
        case (f_winner)
        0:
            _5665 <= _5661;
        1:
            _5665 <= _5662;
        2:
            _5665 <= _5663;
        default:
            _5665 <= _5664;
        endcase
    end
    assign _5667 = f_entry_now ? _5666 : _5665;
    assign _5668 = _5667 & _3643;
    assign _3642 = _536[7:0];
    assign _3640 = _921[70:63];
    assign _3639 = _915[70:63];
    assign _3638 = _909[70:63];
    assign _3637 = _445[70:63];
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
    assign _3643 = f_entry_now ? _3642 : _3641;
    assign _5659 = ~ _3643;
    assign _5660 = f_pout & _5659;
    assign _5669 = _5660 | _5668;
    assign _5671 = _5669 & _5670;
    assign _5679 = _5671 | _5678;
    assign _3631 = _850 == _3616;
    assign _3632 = _3631 | _852;
    assign _3633 = f_act_en & _3632;
    assign _5680 = _3633 ? _5679 : f_pout;
    assign _2690 = { gnd,
                     _146 };
    assign _2691 = _2690 < _1481;
    assign _2688 = { gnd,
                     _144 };
    assign _2689 = _2688 < _1481;
    assign _2692 = _2689 & _2691;
    assign _138 = host_crc_expect;
    assign _5652 = 32'b11111111111111111111111111111111;
    assign _3884 = 32'b11101101101110001000001100100000;
    assign _3882 = _3876[31:1];
    assign _3883 = { _1276,
                     _3882 };
    assign _3885 = _3883 ^ _3884;
    assign _3879 = _3876[31:1];
    assign _3880 = { _1276,
                     _3879 };
    assign _3872 = _3866[31:1];
    assign _3873 = { _1276,
                     _3872 };
    assign _3875 = _3873 ^ _3884;
    assign _3869 = _3866[31:1];
    assign _3870 = { _1276,
                     _3869 };
    assign _3862 = _3856[31:1];
    assign _3863 = { _1276,
                     _3862 };
    assign _3865 = _3863 ^ _3884;
    assign _3859 = _3856[31:1];
    assign _3860 = { _1276,
                     _3859 };
    assign _3852 = _3846[31:1];
    assign _3853 = { _1276,
                     _3852 };
    assign _3855 = _3853 ^ _3884;
    assign _3849 = _3846[31:1];
    assign _3850 = { _1276,
                     _3849 };
    assign _3842 = _3836[31:1];
    assign _3843 = { _1276,
                     _3842 };
    assign _3845 = _3843 ^ _3884;
    assign _3839 = _3836[31:1];
    assign _3840 = { _1276,
                     _3839 };
    assign _3832 = _3826[31:1];
    assign _3833 = { _1276,
                     _3832 };
    assign _3835 = _3833 ^ _3884;
    assign _3829 = _3826[31:1];
    assign _3830 = { _1276,
                     _3829 };
    assign _3822 = _3816[31:1];
    assign _3823 = { _1276,
                     _3822 };
    assign _3825 = _3823 ^ _3884;
    assign _3819 = _3816[31:1];
    assign _3820 = { _1276,
                     _3819 };
    assign _3812 = _3806[31:1];
    assign _3813 = { _1276,
                     _3812 };
    assign _3815 = _3813 ^ _3884;
    assign _3809 = _3806[31:1];
    assign _3810 = { _1276,
                     _3809 };
    assign _3803 = _400[127:120];
    assign _3802 = _400[119:112];
    assign _3801 = _400[111:104];
    assign _3800 = _400[103:96];
    assign _3799 = _400[95:88];
    assign _3798 = _400[87:80];
    assign _3797 = _400[79:72];
    assign _3796 = _400[71:64];
    assign _3795 = _400[63:56];
    assign _3794 = _400[55:48];
    assign _3793 = _400[47:40];
    assign _3792 = _400[39:32];
    assign _3791 = _400[31:24];
    assign _3790 = _400[23:16];
    assign _3789 = _400[15:8];
    assign _3788 = _400[7:0];
    assign _3785 = 13'b0000000000001;
    assign _3786 = f_sw_cnt - _3785;
    assign _3787 = _3786[3:0];
    always @* begin
        case (_3787)
        0:
            _3804 <= _3788;
        1:
            _3804 <= _3789;
        2:
            _3804 <= _3790;
        3:
            _3804 <= _3791;
        4:
            _3804 <= _3792;
        5:
            _3804 <= _3793;
        6:
            _3804 <= _3794;
        7:
            _3804 <= _3795;
        8:
            _3804 <= _3796;
        9:
            _3804 <= _3797;
        10:
            _3804 <= _3798;
        11:
            _3804 <= _3799;
        12:
            _3804 <= _3800;
        13:
            _3804 <= _3801;
        14:
            _3804 <= _3802;
        default:
            _3804 <= _3803;
        endcase
    end
    assign _3784 = 24'b000000000000000000000000;
    assign _3805 = { _3784,
                     _3804 };
    assign _3782 = f_sw_cnt == _1291;
    assign _3783 = ~ _3782;
    assign _3887 = _3783 ? _3886 : _3780;
    assign _3780 = _3775 ? _5652 : _3778;
    assign _3888 = f_sweeping ? _3887 : _3780;
    assign _139 = _3888;
    always @(posedge _407) begin
        if (_405)
            _3778 <= _5652;
        else
            _3778 <= _139;
    end
    assign _3806 = _3778 ^ _3805;
    assign _3807 = _3806[0:0];
    assign _3816 = _3807 ? _3815 : _3810;
    assign _3817 = _3816[0:0];
    assign _3826 = _3817 ? _3825 : _3820;
    assign _3827 = _3826[0:0];
    assign _3836 = _3827 ? _3835 : _3830;
    assign _3837 = _3836[0:0];
    assign _3846 = _3837 ? _3845 : _3840;
    assign _3847 = _3846[0:0];
    assign _3856 = _3847 ? _3855 : _3850;
    assign _3857 = _3856[0:0];
    assign _3866 = _3857 ? _3865 : _3860;
    assign _3867 = _3866[0:0];
    assign _3876 = _3867 ? _3875 : _3870;
    assign _3877 = _3876[0:0];
    assign _3886 = _3877 ? _3885 : _3880;
    assign _5653 = _3886 ^ _5652;
    assign f_sw_match = _5653 == _138;
    assign _5655 = f_sw_last ? f_sw_match : _5651;
    assign _5657 = _5639 ? _1276 : _5655;
    assign _5646 = f_store_we | _142;
    assign _5647 = _5646 | f_spec_we;
    assign _5649 = _5647 ? _1276 : f_image_valid;
    assign _5651 = _3775 ? _1276 : _5649;
    assign _3892 = f_sw_cnt + _3785;
    assign _3890 = _3775 ? _1291 : f_sw_cnt;
    assign _3893 = f_sweeping ? _3892 : _3890;
    assign _140 = _3893;
    always @(posedge _407) begin
        if (_405)
            f_sw_cnt <= _1291;
        else
            f_sw_cnt <= _140;
    end
    assign f_sw_last = f_sw_cnt == _1483;
    assign _5642 = f_sw_last ? _1276 : _5635;
    assign _142 = host_crc_expect_we;
    assign _5636 = _421 | _307;
    assign _5637 = _5636 | _142;
    assign _5638 = _5637 | f_spec_we;
    assign _5639 = f_sweeping & _5638;
    assign _5644 = _5639 ? _1276 : _5642;
    assign _3774 = ~ f_sweeping;
    assign _5628 = f_entry_now ? _1425 : _429;
    assign _5624 = _3909 ? _1424 : _429;
    assign _2816 = 2'b11;
    assign _5615 = f_policy == _2816;
    assign _5617 = _5615 ? _3616 : _429;
    assign _5614 = f_policy == _1425;
    assign _5619 = _5614 ? _1424 : _5617;
    assign _5613 = f_policy == _3616;
    assign _5621 = _5613 ? _3616 : _5619;
    assign _5622 = f_viol_now ? _5621 : _429;
    assign _1395 = f_chgmask3 & f_multi_eff;
    assign _1397 = _1395 == _1433;
    assign _1388 = _1348 == _1273;
    assign _1383 = 16'b0000000000000000;
    assign _1384 = _1348 == _1383;
    assign _1385 = _1384 & _1365;
    assign _1382 = _1324 == _1344;
    assign _1386 = _1382 | _1385;
    assign _1389 = _1323 ? _1388 : _1386;
    assign _1379 = _879[3:0];
    assign _1381 = _1379 == _2244;
    assign _1390 = _1381 | _1389;
    assign _1377 = _1348 == _1273;
    assign _1373 = _1348 == _1383;
    assign _1374 = _1373 & _1365;
    assign _1371 = _1324 == _1344;
    assign _1375 = _1371 | _1374;
    assign _1378 = _1323 ? _1377 : _1375;
    assign _1369 = _1335 == _1273;
    assign _1364 = { _1291,
                     f_adjage3 };
    assign _1365 = _1321 < _1364;
    assign _1362 = _1335 == _1383;
    assign _1366 = _1362 & _1365;
    assign _1360 = _1324 == _1332;
    assign _1367 = _1360 | _1366;
    assign _1370 = _1323 ? _1369 : _1367;
    assign _1359 = _921[104:103];
    always @* begin
        case (_1359)
        0:
            _1391 <= vdd;
        1:
            _1391 <= _1370;
        2:
            _1391 <= _1378;
        default:
            _1391 <= _1390;
        endcase
    end
    assign _1358 = ~ _852;
    assign _1392 = _1358 | _1391;
    assign _1355 = _921[62:62];
    assign _1353 = _921[61:58];
    always @* begin
        case (_1353)
        0:
            _1354 <= vdd;
        1:
            _1354 <= _785;
        2:
            _1354 <= _789;
        3:
            _1354 <= _793;
        4:
            _1354 <= _795;
        5:
            _1354 <= _797;
        6:
            _1354 <= f_flag6;
        7:
            _1354 <= _815;
        8:
            _1354 <= _820;
        9:
            _1354 <= _823;
        10:
            _1354 <= _826;
        11:
            _1354 <= _829;
        12:
            _1354 <= _834;
        13:
            _1354 <= _837;
        14:
            _1354 <= _840;
        default:
            _1354 <= _843;
        endcase
    end
    assign _1356 = _1354 ^ _1355;
    assign _1348 = _921[57:42];
    assign _1350 = _1348 == _1273;
    assign _1343 = 17'b00000000000000000;
    assign _1339 = _1221[57:42];
    assign _1340 = { gnd,
                     _1339 };
    assign _1341 = _1340 + _1328;
    always @(posedge _407) begin
        if (_405)
            _1344 <= _1343;
        else
            _1344 <= _1341;
    end
    assign _1345 = _1344 < _1324;
    assign _1346 = ~ _1345;
    assign _1335 = _921[41:26];
    assign _1337 = _1335 == _1383;
    assign _1327 = 14'b00000000000000;
    assign _1328 = { _1327,
                     _1260 };
    assign _1325 = _1221[41:26];
    assign _1326 = { gnd,
                     _1325 };
    assign _1329 = _1326 + _1328;
    always @(posedge _407) begin
        if (_405)
            _1332 <= _1343;
        else
            _1332 <= _1329;
    end
    assign _1324 = { gnd,
                     _1321 };
    assign _1333 = _1324 < _1332;
    assign _1334 = ~ _1333;
    assign _1338 = _1334 | _1337;
    assign _1347 = _1338 & _1346;
    assign _1266 = _921[25:24];
    always @* begin
        case (_1266)
        0:
            _1321 <= f_clk0;
        1:
            _1321 <= _483;
        2:
            _1321 <= _486;
        default:
            _1321 <= _486;
        endcase
    end
    assign _1323 = _1321 == _1273;
    assign _1351 = _1323 ? _1350 : _1347;
    assign _1315 = f_changed_all & f_chgmask3;
    assign _1317 = _1315 == _1433;
    assign _1318 = ~ _1317;
    assign _1314 = f_chgmask3 == _1433;
    assign _1319 = _1314 | _1318;
    assign _1308 = _921[7:0];
    assign _1306 = _921[15:8];
    assign _1307 = _452 ^ _1306;
    assign _1309 = _1307 & _1308;
    assign _1311 = _1309 == _1433;
    assign _1312 = f_valid3 & _1311;
    assign _1320 = _1312 & _1319;
    assign _1352 = _1320 & _1351;
    assign _1357 = _1352 & _1356;
    assign _1393 = _1357 & _1392;
    assign _1394 = f_in_eval & _1393;
    assign _1398 = _1394 & _1397;
    assign f_fire3 = _1398 & _936;
    assign _901 = f_chgmask0 & f_multi_eff;
    assign _903 = _901 == _1433;
    assign _889 = _775 == _1273;
    assign _885 = _775 == _1383;
    assign _886 = _885 & _863;
    assign _883 = _491 == _771;
    assign _887 = _883 | _886;
    assign _890 = _489 ? _889 : _887;
    assign _880 = _879[3:0];
    assign _882 = _880 == _2244;
    assign _891 = _882 | _890;
    assign _875 = _775 == _1273;
    assign _871 = _775 == _1383;
    assign _872 = _871 & _863;
    assign _869 = _491 == _771;
    assign _873 = _869 | _872;
    assign _876 = _489 ? _875 : _873;
    assign _867 = _762 == _1273;
    assign _862 = { _1291,
                    f_adjage0 };
    assign _863 = _487 < _862;
    assign _857 = _762 == _1383;
    assign _864 = _857 & _863;
    assign _855 = _491 == _759;
    assign _865 = _855 | _864;
    assign _868 = _489 ? _867 : _865;
    assign _854 = _445[104:103];
    always @* begin
        case (_854)
        0:
            _892 <= vdd;
        1:
            _892 <= _868;
        2:
            _892 <= _876;
        default:
            _892 <= _891;
        endcase
    end
    assign _853 = ~ _852;
    assign _893 = _853 | _892;
    assign _845 = _445[62:62];
    assign _780 = _445[61:58];
    always @* begin
        case (_780)
        0:
            _844 <= vdd;
        1:
            _844 <= _785;
        2:
            _844 <= _789;
        3:
            _844 <= _793;
        4:
            _844 <= _795;
        5:
            _844 <= _797;
        6:
            _844 <= f_flag6;
        7:
            _844 <= _815;
        8:
            _844 <= _820;
        9:
            _844 <= _823;
        10:
            _844 <= _826;
        11:
            _844 <= _829;
        12:
            _844 <= _834;
        13:
            _844 <= _837;
        14:
            _844 <= _840;
        default:
            _844 <= _843;
        endcase
    end
    assign _846 = _844 ^ _845;
    assign _775 = _445[57:42];
    assign _777 = _775 == _1273;
    assign _766 = _514[57:42];
    assign _767 = { gnd,
                    _766 };
    assign _768 = _767 + _755;
    always @(posedge _407) begin
        if (_405)
            _771 <= _1343;
        else
            _771 <= _768;
    end
    assign _772 = _771 < _491;
    assign _773 = ~ _772;
    assign _762 = _445[41:26];
    assign _764 = _762 == _1383;
    assign _755 = { _1327,
                    _754 };
    assign _515 = _514[41:26];
    assign _516 = { gnd,
                    _515 };
    assign _756 = _516 + _755;
    always @(posedge _407) begin
        if (_405)
            _759 <= _1343;
        else
            _759 <= _756;
    end
    assign _491 = { gnd,
                    _487 };
    assign _760 = _491 < _759;
    assign _761 = ~ _760;
    assign _765 = _761 | _764;
    assign _774 = _765 & _773;
    assign _477 = _445[25:24];
    always @* begin
        case (_477)
        0:
            _487 <= f_clk0;
        1:
            _487 <= _483;
        2:
            _487 <= _486;
        default:
            _487 <= _486;
        endcase
    end
    assign _489 = _487 == _1273;
    assign _778 = _489 ? _777 : _774;
    assign _471 = f_changed_all & f_chgmask0;
    assign _473 = _471 == _1433;
    assign _474 = ~ _473;
    assign _462 = f_chgmask0 == _1433;
    assign _475 = _462 | _474;
    assign _455 = _445[7:0];
    assign _453 = _445[15:8];
    assign _454 = _452 ^ _453;
    assign _456 = _454 & _455;
    assign _458 = _456 == _1433;
    assign _433 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5598 = f_beat + _2398;
    assign _1407 = 6'b000000;
    assign _144 = host_start_loc;
    assign _3910 = _3909 ? _3907 : _1408;
    assign _146 = host_recover_loc;
    assign _3897 = _2742 ? _146 : _3896;
    assign _147 = _3897;
    always @(posedge _407) begin
        if (_405)
            _3896 <= _1407;
        else
            _3896 <= _147;
    end
    assign _3900 = f_policy == _1425;
    assign _3901 = _3900 ? _3896 : _1408;
    assign _3902 = f_viol_now ? _3901 : _1408;
    assign _3911 = _1400 ? _3910 : _3902;
    assign _3898 = _429 == _1425;
    assign _3912 = _3898 ? _3911 : _1408;
    assign _3913 = _2742 ? _144 : _3912;
    assign _148 = _3913;
    always @(posedge _407) begin
        if (_405)
            _1408 <= _1407;
        else
            _1408 <= _148;
    end
    assign _3906 = _921[110:105];
    assign _3905 = _915[110:105];
    assign _3904 = _909[110:105];
    assign _3903 = _445[110:105];
    always @* begin
        case (f_winner)
        0:
            _3907 <= _3903;
        1:
            _3907 <= _3904;
        2:
            _3907 <= _3905;
        default:
            _3907 <= _3906;
        endcase
    end
    assign _3908 = _3907 == _1408;
    assign _3909 = ~ _3908;
    assign _5594 = _3909 ? _1284 : f_beat;
    assign _5589 = f_policy == _1425;
    assign _5591 = _5589 ? _1284 : f_beat;
    assign _2807 = f_changed_all & f_watch;
    assign _2809 = _2807 == _1433;
    assign _2810 = ~ _2809;
    assign _2805 = ~ _1400;
    assign _2806 = f_in_eval & _2805;
    assign f_unexp_now = _2806 & _2810;
    assign _3917 = ~ f_amb_now;
    assign _3918 = _2804 & _3917;
    assign _3920 = _3918 ? _2664 : _3916;
    assign _3921 = _1400 ? _3916 : _3920;
    assign _3916 = f_act_en ? _1276 : _2802;
    assign _3914 = _429 == _1425;
    assign _3922 = _3914 ? _3921 : _3916;
    assign _149 = _3922;
    always @(posedge _407) begin
        if (_405)
            _2802 <= _1276;
        else
            _2802 <= _149;
    end
    assign _2803 = ~ _2802;
    assign _5583 = { _1291,
                     _5488 };
    assign _5579 = 16'b0000000000000001;
    assign _5580 = f_clk0 + _5579;
    assign _5576 = f_clk0 == _1273;
    assign _5577 = ~ _5576;
    assign _5578 = f_tick & _5577;
    assign _5581 = _5578 ? _5580 : f_clk0;
    assign _5474 = _536[26:24];
    assign _5472 = _921[93:91];
    assign _5471 = _915[93:91];
    assign _5470 = _909[93:91];
    assign _5469 = _445[93:91];
    assign _1209 = f_chgmask2 & f_multi_eff;
    assign _1211 = _1209 == _1433;
    assign _1202 = _1159 == _1273;
    assign _1198 = _1159 == _1383;
    assign _1199 = _1198 & _1179;
    assign _1196 = _1095 == _1155;
    assign _1200 = _1196 | _1199;
    assign _1203 = _1094 ? _1202 : _1200;
    assign _1193 = _879[3:0];
    assign _1195 = _1193 == _2244;
    assign _1204 = _1195 | _1203;
    assign _1191 = _1159 == _1273;
    assign _1187 = _1159 == _1383;
    assign _1188 = _1187 & _1179;
    assign _1185 = _1095 == _1155;
    assign _1189 = _1185 | _1188;
    assign _1192 = _1094 ? _1191 : _1189;
    assign _1183 = _1146 == _1273;
    assign _1178 = { _1291,
                     f_adjage2 };
    assign _1179 = _1092 < _1178;
    assign _1173 = _1146 == _1383;
    assign _1180 = _1173 & _1179;
    assign _1171 = _1095 == _1143;
    assign _1181 = _1171 | _1180;
    assign _1184 = _1094 ? _1183 : _1181;
    assign _1170 = _915[104:103];
    always @* begin
        case (_1170)
        0:
            _1205 <= vdd;
        1:
            _1205 <= _1184;
        2:
            _1205 <= _1192;
        default:
            _1205 <= _1204;
        endcase
    end
    assign _1169 = ~ _852;
    assign _1206 = _1169 | _1205;
    assign _1166 = _915[62:62];
    assign _1164 = _915[61:58];
    always @* begin
        case (_1164)
        0:
            _1165 <= vdd;
        1:
            _1165 <= _785;
        2:
            _1165 <= _789;
        3:
            _1165 <= _793;
        4:
            _1165 <= _795;
        5:
            _1165 <= _797;
        6:
            _1165 <= f_flag6;
        7:
            _1165 <= _815;
        8:
            _1165 <= _820;
        9:
            _1165 <= _823;
        10:
            _1165 <= _826;
        11:
            _1165 <= _829;
        12:
            _1165 <= _834;
        13:
            _1165 <= _837;
        14:
            _1165 <= _840;
        default:
            _1165 <= _843;
        endcase
    end
    assign _1167 = _1165 ^ _1166;
    assign _1159 = _915[57:42];
    assign _1161 = _1159 == _1273;
    assign _1150 = _1096[57:42];
    assign _1151 = { gnd,
                     _1150 };
    assign _1152 = _1151 + _1139;
    always @(posedge _407) begin
        if (_405)
            _1155 <= _1343;
        else
            _1155 <= _1152;
    end
    assign _1156 = _1155 < _1095;
    assign _1157 = ~ _1156;
    assign _1146 = _915[41:26];
    assign _1148 = _1146 == _1383;
    assign _1139 = { _1327,
                     _1138 };
    assign _1097 = _1096[41:26];
    assign _1098 = { gnd,
                     _1097 };
    assign _1140 = _1098 + _1139;
    always @(posedge _407) begin
        if (_405)
            _1143 <= _1343;
        else
            _1143 <= _1140;
    end
    assign _1095 = { gnd,
                     _1092 };
    assign _1144 = _1095 < _1143;
    assign _1145 = ~ _1144;
    assign _1149 = _1145 | _1148;
    assign _1158 = _1149 & _1157;
    assign _1091 = _915[25:24];
    always @* begin
        case (_1091)
        0:
            _1092 <= f_clk0;
        1:
            _1092 <= _483;
        2:
            _1092 <= _486;
        default:
            _1092 <= _486;
        endcase
    end
    assign _1094 = _1092 == _1273;
    assign _1162 = _1094 ? _1161 : _1158;
    assign _1085 = f_changed_all & f_chgmask2;
    assign _1087 = _1085 == _1433;
    assign _1088 = ~ _1087;
    assign _1084 = f_chgmask2 == _1433;
    assign _1089 = _1084 | _1088;
    assign _1078 = _915[7:0];
    assign _1076 = _915[15:8];
    assign _1077 = _452 ^ _1076;
    assign _1079 = _1077 & _1078;
    assign _1081 = _1079 == _1433;
    assign _1082 = f_valid2 & _1081;
    assign _1090 = _1082 & _1089;
    assign _1163 = _1090 & _1162;
    assign _1168 = _1163 & _1167;
    assign _1207 = _1168 & _1206;
    assign _1208 = f_in_eval & _1207;
    assign _1212 = _1208 & _1211;
    assign f_fire2 = _1212 & _936;
    assign _1216 = f_fire2 ? _1425 : _2816;
    assign f_policy = _536[59:58];
    assign _935 = f_policy == _1424;
    assign f_chgmask3 = _921[23:16];
    assign f_valid3 = _921[111:111];
    assign _925 = f_valid3 ? f_chgmask3 : _1433;
    assign f_chgmask2 = _915[23:16];
    assign f_valid2 = _915[111:111];
    assign _919 = f_valid2 ? f_chgmask2 : _1433;
    assign _913 = f_valid1 ? f_chgmask1 : _1433;
    assign f_chgmask0 = _445[23:16];
    assign _907 = f_valid0 ? f_chgmask0 : _1433;
    assign f_watch = _536[57:50];
    assign _908 = f_watch | _907;
    assign _914 = _908 | _913;
    assign _920 = _914 | _919;
    assign f_relevant = _920 | _925;
    assign _927 = f_multi_eff & f_relevant;
    assign _929 = _927 == _1433;
    assign _930 = ~ _929;
    assign f_amb_now = f_in_eval & _930;
    assign _932 = ~ f_amb_now;
    assign _936 = _932 | _935;
    assign _899 = f_changed & f_chg_now;
    assign _3927 = f_changed & f_chg_now;
    assign _3928 = _898 | _3927;
    assign _3924 = _429 == _1425;
    assign _3926 = _3924 ? _1433 : _898;
    assign _3923 = _429 == _1424;
    assign _3929 = _3923 ? _3928 : _3926;
    assign _3931 = _2742 ? _1433 : _3929;
    assign _150 = _3931;
    always @(posedge _407) begin
        if (_405)
            _898 <= _1433;
        else
            _898 <= _150;
    end
    assign f_multi_eff = _898 | _899;
    assign _1071 = f_chgmask1 & f_multi_eff;
    assign _1073 = _1071 == _1433;
    assign _1064 = _1021 == _1273;
    assign _1060 = _1021 == _1383;
    assign _1061 = _1060 & _1041;
    assign _1058 = _957 == _1017;
    assign _1062 = _1058 | _1061;
    assign _1065 = _956 ? _1064 : _1062;
    assign _878 = 16'b1010110011100001;
    assign _3936 = _879[10:10];
    assign _3935 = _879[12:12];
    assign _3937 = _3935 ^ _3936;
    assign _3934 = _879[13:13];
    assign _3938 = _3934 ^ _3937;
    assign _3933 = _879[15:15];
    assign _3939 = _3933 ^ _3938;
    assign _3932 = _879[14:0];
    assign _3940 = { _3932,
                     _3939 };
    assign _151 = _3940;
    always @(posedge _407) begin
        if (_405)
            _879 <= _878;
        else
            _879 <= _151;
    end
    assign _1055 = _879[3:0];
    assign _1057 = _1055 == _2244;
    assign _1066 = _1057 | _1065;
    assign _1053 = _1021 == _1273;
    assign _1049 = _1021 == _1383;
    assign _1050 = _1049 & _1041;
    assign _1047 = _957 == _1017;
    assign _1051 = _1047 | _1050;
    assign _1054 = _956 ? _1053 : _1051;
    assign _1045 = _1008 == _1273;
    assign _1040 = { _1291,
                     f_adjage1 };
    assign _1041 = _954 < _1040;
    assign _1035 = _1008 == _1383;
    assign _1042 = _1035 & _1041;
    assign _1033 = _957 == _1005;
    assign _1043 = _1033 | _1042;
    assign _1046 = _956 ? _1045 : _1043;
    assign _1032 = _909[104:103];
    always @* begin
        case (_1032)
        0:
            _1067 <= vdd;
        1:
            _1067 <= _1046;
        2:
            _1067 <= _1054;
        default:
            _1067 <= _1066;
        endcase
    end
    assign _153 = host_role;
    assign _3941 = _2742 ? _153 : _850;
    assign _154 = _3941;
    always @(posedge _407) begin
        if (_405)
            _850 <= _3616;
        else
            _850 <= _154;
    end
    assign _852 = _850 == _1425;
    assign _1031 = ~ _852;
    assign _1068 = _1031 | _1067;
    assign _1028 = _909[62:62];
    assign _3945 = _2440 ? _2664 : _3943;
    assign _3943 = _2424 ? _2664 : _843;
    assign _3946 = _1679 ? _3945 : _3943;
    assign _3948 = _2409 ? _1276 : _3946;
    assign _3950 = _2407 ? _1276 : _3948;
    assign _155 = _3950;
    always @(posedge _407) begin
        if (_405)
            _843 <= _1276;
        else
            _843 <= _155;
    end
    assign _3957 = _3956 ^ _160;
    assign _3958 = _3957 & _158;
    assign _3960 = _3958 == _1383;
    assign _3951 = ~ _275;
    assign _3961 = _3951 & _3960;
    assign _3963 = _3961 ? _2664 : _840;
    assign _3964 = _1688 ? _3963 : _840;
    assign _3965 = _2440 ? _840 : _3964;
    assign _3966 = _1679 ? _3965 : _840;
    assign _3968 = _2409 ? _1276 : _3966;
    assign _3970 = _2407 ? _1276 : _3968;
    assign _156 = _3970;
    always @(posedge _407) begin
        if (_405)
            _840 <= _1276;
        else
            _840 <= _156;
    end
    assign _158 = host_lane1_sync_mask;
    assign _160 = host_lane1_sync;
    assign _4008 = g_crc[31:16];
    assign _4009 = _4008 ^ _160;
    assign _4010 = _4009 & _158;
    assign _4012 = _4010 == _1383;
    assign _3983 = _1829 == _3982;
    assign _3984 = ~ _3983;
    assign _3986 = _3977 ? _3985 : g_crc_bad;
    assign _3987 = _1688 ? _3986 : g_crc_bad;
    assign _3988 = _2440 ? g_crc_bad : _3987;
    assign _3989 = _1679 ? _3988 : g_crc_bad;
    assign _3991 = _2409 ? _1276 : _3989;
    assign _161 = _3991;
    always @(posedge _407) begin
        if (_405)
            g_crc_bad <= _1276;
        else
            g_crc_bad <= _161;
    end
    assign _3985 = g_crc_bad | _3984;
    assign _4002 = ~ _3985;
    assign _4000 = 6'b000001;
    assign _4001 = g_left == _4000;
    assign _4003 = _4001 ? _4002 : _837;
    assign _4004 = _3977 ? _4003 : _837;
    assign _4005 = _1688 ? _4004 : _837;
    assign _4006 = _2440 ? _837 : _4005;
    assign _4007 = _1679 ? _4006 : _837;
    assign _3995 = ~ _2407;
    assign _3993 = ~ _2409;
    assign _3992 = _1718 & _275;
    assign _3994 = _3992 & _3993;
    assign _3996 = _3994 & _3995;
    assign _162 = _3996;
    always @(posedge _407) begin
        if (_405)
            g_resid_chk <= _1276;
        else
            g_resid_chk <= _162;
    end
    assign _4013 = g_resid_chk ? _4012 : _4007;
    assign _4015 = _2409 ? _1276 : _4013;
    assign _4017 = _2407 ? _1276 : _4015;
    assign _163 = _4017;
    always @(posedge _407) begin
        if (_405)
            _837 <= _1276;
        else
            _837 <= _163;
    end
    assign _4021 = _2397 ? _2664 : _4019;
    assign _4019 = _2381 ? _2664 : _829;
    assign _4022 = _2016 ? _4021 : _4019;
    assign _4024 = _2366 ? _1276 : _4022;
    assign _4026 = _2364 ? _1276 : _4024;
    assign _164 = _4026;
    always @(posedge _407) begin
        if (_405)
            _829 <= _1276;
        else
            _829 <= _164;
    end
    assign _4033 = _4032 ^ _169;
    assign _4034 = _4033 & _167;
    assign _4036 = _4034 == _1383;
    assign _4027 = ~ _340;
    assign _4037 = _4027 & _4036;
    assign _4039 = _4037 ? _2664 : _826;
    assign _4040 = _2025 ? _4039 : _826;
    assign _4041 = _2397 ? _826 : _4040;
    assign _4042 = _2016 ? _4041 : _826;
    assign _4044 = _2366 ? _1276 : _4042;
    assign _4046 = _2364 ? _1276 : _4044;
    assign _165 = _4046;
    always @(posedge _407) begin
        if (_405)
            _826 <= _1276;
        else
            _826 <= _165;
    end
    assign _167 = host_lane0_sync_mask;
    assign _169 = host_lane0_sync;
    assign _4084 = g_crc_0[31:16];
    assign _4085 = _4084 ^ _169;
    assign _4086 = _4085 & _167;
    assign _4088 = _4086 == _1383;
    assign _4059 = _2150 == _4058;
    assign _4060 = ~ _4059;
    assign _4062 = _4053 ? _4061 : g_crc_bad_0;
    assign _4063 = _2025 ? _4062 : g_crc_bad_0;
    assign _4064 = _2397 ? g_crc_bad_0 : _4063;
    assign _4065 = _2016 ? _4064 : g_crc_bad_0;
    assign _4067 = _2366 ? _1276 : _4065;
    assign _170 = _4067;
    always @(posedge _407) begin
        if (_405)
            g_crc_bad_0 <= _1276;
        else
            g_crc_bad_0 <= _170;
    end
    assign _4061 = g_crc_bad_0 | _4060;
    assign _4078 = ~ _4061;
    assign _4077 = g_left_0 == _4000;
    assign _4079 = _4077 ? _4078 : _823;
    assign _4080 = _4053 ? _4079 : _823;
    assign _4081 = _2025 ? _4080 : _823;
    assign _4082 = _2397 ? _823 : _4081;
    assign _4083 = _2016 ? _4082 : _823;
    assign _4071 = ~ _2364;
    assign _4069 = ~ _2366;
    assign _4068 = _2055 & _340;
    assign _4070 = _4068 & _4069;
    assign _4072 = _4070 & _4071;
    assign _171 = _4072;
    always @(posedge _407) begin
        if (_405)
            g_resid_chk_0 <= _1276;
        else
            g_resid_chk_0 <= _171;
    end
    assign _4089 = g_resid_chk_0 ? _4088 : _4083;
    assign _4091 = _2366 ? _1276 : _4089;
    assign _4093 = _2364 ? _1276 : _4091;
    assign _172 = _4093;
    always @(posedge _407) begin
        if (_405)
            _823 <= _1276;
        else
            _823 <= _172;
    end
    assign _174 = host_match_addr;
    assign _814 = _174[6:0];
    assign _813 = f_rx_sr[7:1];
    assign _815 = _813 == _814;
    assign _811 = f_rx_sr[7:7];
    assign _809 = f_rx_sr[6:6];
    assign _807 = f_rx_sr[5:5];
    assign _805 = f_rx_sr[4:4];
    assign _803 = f_rx_sr[3:3];
    assign _801 = f_rx_sr[2:2];
    assign _799 = f_rx_sr[1:1];
    assign _798 = f_rx_sr[0:0];
    assign _800 = _798 ^ _799;
    assign _802 = _800 ^ _801;
    assign _804 = _802 ^ _803;
    assign _806 = _804 ^ _805;
    assign _808 = _806 ^ _807;
    assign _810 = _808 ^ _809;
    assign f_flag6 = _810 ^ _811;
    assign _796 = 6'b100000;
    assign _4106 = _178 + _4000;
    assign _4104 = _178 - _4000;
    assign _4107 = _3405 ? _4106 : _4104;
    assign _3403 = _178 == _1407;
    assign _3412 = ~ _3403;
    assign _176 = host_rx_pop;
    assign _3413 = _176 & _3412;
    assign _3404 = ~ _797;
    assign _4100 = ~ _4099;
    assign _4096 = _2524 | f_eng_push;
    assign _4094 = _2485 | _2488;
    assign _4095 = _2453 | _4094;
    assign _4097 = _4095 | _4096;
    assign _4101 = _4097 & _4100;
    assign f_rx_push = _4101;
    assign _3405 = f_rx_push & _3404;
    assign _4102 = _3405 ^ _3413;
    assign _4108 = _4102 ? _4107 : _178;
    always @(posedge _407) begin
        if (_405)
            _4111 <= _1407;
        else
            _4111 <= _4108;
    end
    assign _178 = _4111;
    assign _797 = _178 == _796;
    assign _793 = f_rx_sr[0:0];
    assign _5452 = _788[7:1];
    assign _5453 = { vdd,
                     _5452 };
    assign _5450 = _5442[7:7];
    assign _5449 = _5442[6:6];
    assign _5448 = _5442[5:5];
    assign _5447 = _5442[4:4];
    assign _5446 = _5442[3:3];
    assign _5445 = _5442[2:2];
    assign _5444 = _5442[1:1];
    assign _5443 = _5442[0:0];
    assign _5451 = { _5443,
                     _5444,
                     _5445,
                     _5446,
                     _5447,
                     _5448,
                     _5449,
                     _5450 };
    assign _5435 = _384 + _4000;
    assign _5433 = _384 - _4000;
    assign _5436 = _4127 ? _5435 : _5433;
    assign _2455 = _384 == _796;
    assign _4126 = ~ _2455;
    assign _4123 = ~ _382;
    assign _180 = host_tx_push;
    assign _4124 = _180 & _4123;
    assign _2451 = _362 & _378;
    assign _2452 = ~ _2451;
    assign _2095 = ~ _2055;
    assign _2089 = g_bitpos_0 + _2398;
    assign _2084 = ~ _2024;
    assign g_tx_bit = _2074 & _2082;
    assign _2085 = g_tx_bit & _2084;
    assign _2086 = _2085 & g_data_left_0;
    assign _2087 = _2049 | _2086;
    assign _2090 = _2087 ? _2089 : g_bitpos_0;
    assign _2092 = _2090 == _1284;
    assign _2093 = ~ _2092;
    assign _2058 = _2057 & _378;
    assign _2094 = _2058 & _2093;
    assign _2096 = _2094 & _2095;
    always @(posedge _407) begin
        if (_405)
            _2099 <= _1276;
        else
            _2099 <= _2096;
    end
    assign _2054 = g_bitpos_0 == _2707;
    assign _2045 = g_cnt_0[5:0];
    assign _2046 = _2045 < _196;
    assign _2047 = ~ _2046;
    assign _2041 = g_cnt_0[15:6];
    assign _2043 = _2041 == _1288;
    assign _2044 = ~ _2043;
    assign _2048 = _2044 | _2047;
    assign _5422 = ~ _374;
    assign _5423 = _378 & _5422;
    assign _5424 = _5423 | _2060;
    assign _5427 = _5424 ? _1424 : _1425;
    assign _5415 = ~ _2082;
    assign _5416 = _2074 & _5415;
    assign _5417 = _820 | _5416;
    assign _5418 = _5417 | _5407;
    assign _5420 = _5418 ? _1425 : _5414;
    assign _5401 = g_run_0 + _2398;
    assign _5398 = g_run_0 + _2398;
    assign _5394 = vdd == g_last_0;
    assign _5392 = g_run_0 == _1284;
    assign _5393 = ~ _5392;
    assign _5395 = _5393 & _5394;
    assign _5399 = _5395 ? _5398 : _2398;
    assign _5390 = _354 == _1425;
    assign _5402 = _5390 ? _5401 : _5399;
    assign _5403 = _5402 == _188;
    assign _5384 = g_run_0 + _2398;
    assign _5380 = gnd == g_last_0;
    assign _5378 = g_run_0 == _1284;
    assign _5379 = ~ _5378;
    assign _5381 = _5379 & _5380;
    assign _5385 = _5381 ? _5384 : _2398;
    assign _5376 = _354 == _1425;
    assign _5387 = _5376 ? _1284 : _5385;
    assign _5388 = _5387 == _188;
    assign _5404 = _2150 ? _5403 : _5388;
    assign _5405 = _2019 & _5404;
    assign _5406 = ~ _5405;
    assign _5372 = g_left_0 == _4000;
    assign _5370 = g_left_0 == _1407;
    assign _5373 = _4053 ? _5372 : _5370;
    assign _5365 = g_cnt_0 + _5579;
    assign _5366 = _5365 == _2038;
    assign _5363 = g_cnt_0 == _2038;
    assign _5367 = _2040 ? _5366 : _5363;
    assign _5361 = ~ _2397;
    assign _5362 = _2016 & _5361;
    assign _5368 = _5362 & _5367;
    assign _5374 = _5368 & _5373;
    assign _5407 = _5374 & _5406;
    assign _5409 = _5407 ? _2816 : _5360;
    assign _5411 = _2397 ? _3616 : _5409;
    assign _5357 = _2082 ? _5355 : _2816;
    assign _5351 = _1859 & _1857;
    assign _5353 = _5351 ? _1425 : g_mode_0;
    assign _5355 = _2062 ? _1425 : _5353;
    assign _5358 = _2074 ? _5357 : _5355;
    assign _4347 = _2082 ? _4346 : _4114;
    assign _4348 = _2074 ? _4347 : _4114;
    assign _181 = _4348;
    always @(posedge _407) begin
        if (_405)
            _4114 <= _1276;
        else
            _4114 <= _181;
    end
    assign _4360 = ~ _4346;
    assign _4358 = ~ f_lane0_out;
    assign _4359 = _4346 ? f_lane0_out : _4358;
    always @* begin
        case (_372)
        0:
            _4361 <= _4346;
        1:
            _4361 <= _4359;
        2:
            _4361 <= _4360;
        default:
            _4361 <= _4346;
        endcase
    end
    assign _4362 = _2082 ? _4361 : _2664;
    assign _4363 = _2074 ? _4362 : f_lane0_out;
    assign _4355 = ~ _2073;
    assign _4352 = _372 == _1425;
    assign _4349 = ~ _378;
    assign _4350 = _1837 & _4349;
    assign _4353 = _4350 & _4352;
    assign _4354 = _4353 & _2015;
    assign _4356 = _4354 & _4355;
    assign _4364 = _4356 ? _4114 : _4363;
    assign _4366 = _2381 ? _2664 : _4364;
    assign _4368 = _2057 ? _2664 : _4366;
    assign _4370 = _2366 ? _2664 : _4368;
    assign _4372 = _2364 ? _2664 : _4370;
    assign _182 = _4372;
    always @(posedge _407) begin
        if (_405)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _182;
    end
    assign _2379 = _1850 == f_lane0_out;
    assign _2380 = ~ _2379;
    assign _1993 = _1987 == _1383;
    assign _1990 = _1908 == _1987;
    assign _1981 = _368[15:2];
    assign _1982 = { _3616,
                     _1981 };
    assign _1978 = _368[15:1];
    assign _1979 = { _1276,
                     _1978 };
    assign _1983 = _1979 + _1982;
    assign _1975 = _368[15:1];
    assign _1976 = { _1276,
                     _1975 };
    assign _1973 = _378 & _1861;
    assign _1984 = _1973 ? _1983 : _1976;
    always @(posedge _407) begin
        if (_405)
            _1987 <= _1383;
        else
            _1987 <= _1984;
    end
    assign _1988 = g_ph_0 == _1987;
    assign _1972 = ~ _1971;
    assign _1989 = _1972 & _1988;
    assign _1964 = ~ g_hoff_0;
    assign _1941 = _1938[17:0];
    assign _1937 = 19'b0000000000000000000;
    assign _1935 = _1875 + _1877;
    always @(posedge _407) begin
        if (_405)
            _1938 <= _1937;
        else
            _1938 <= _1935;
    end
    assign _1939 = _1938[18:18];
    assign _1940 = ~ _1939;
    assign _1942 = { _1940,
                     _1941 };
    assign _1933 = _1925[17:0];
    assign _1931 = _1925[18:18];
    assign _1932 = ~ _1931;
    assign _1934 = { _1932,
                     _1933 };
    assign _1943 = _1934 < _1942;
    assign _1928 = _1925[17:0];
    assign _1923 = ~ _1903;
    assign _1922 = ~ _1921;
    assign _1924 = _1922 & _1923;
    assign _1918 = { gnd,
                     g_ph_0 };
    assign _1911 = g_ph_0 == _1383;
    assign _1912 = { _1911,
                     _1911 };
    assign _1913 = { _1912,
                     _1912 };
    assign _1914 = { _1913,
                     _1913 };
    assign _1915 = { _1914,
                     _1914 };
    assign _1916 = { _1915,
                     _1911 };
    assign _1909 = { gnd,
                     _1908 };
    assign _1917 = _1909 | _1916;
    assign _1902 = ~ _1901;
    assign _5343 = ~ g_hoff_0;
    assign _5340 = _1859 & _1857;
    assign _5341 = _5340 & _1861;
    assign _5342 = _5341 ? _1901 : g_hoff_0;
    assign _1967 = _1951 < g_ph_0;
    assign _1968 = ~ _1967;
    assign _1908 = g_ph_0 - _5579;
    assign _5326 = g_ph_0 + _5579;
    assign _5327 = _1971 ? _5326 : g_ph_0;
    assign _5328 = _1965 ? _1908 : _5327;
    assign _5330 = _1864 ? _1383 : _5328;
    assign _5332 = _5330 + _5579;
    assign _4404 = _4400 == _1343;
    assign _4396 = { gnd,
                     _368 };
    always @(posedge _407) begin
        if (_405)
            _4399 <= _1343;
        else
            _4399 <= _4396;
    end
    assign _4391 = 17'b00000000000000001;
    assign _4390 = { gnd,
                     _368 };
    assign _4392 = _4390 - _4391;
    always @(posedge _407) begin
        if (_405)
            _4395 <= _1343;
        else
            _4395 <= _4392;
    end
    assign _184 = host_lane0_div_frac;
    assign _4408 = { gnd,
                     _184 };
    assign _4410 = _4409[7:0];
    assign _4411 = _4406 ? _4410 : _4381;
    assign _4412 = _4378 ? _4411 : _4381;
    assign _4414 = _2366 ? _1433 : _4412;
    assign _185 = _4414;
    always @(posedge _407) begin
        if (_405)
            _4381 <= _1433;
        else
            _4381 <= _185;
    end
    assign _4407 = { gnd,
                     _4381 };
    assign _4409 = _4407 + _4408;
    assign _4415 = _4409[8:8];
    assign _4416 = _4406 ? _4415 : g_extra;
    assign _4417 = _4378 ? _4416 : g_extra;
    assign _4419 = _2366 ? _1276 : _4417;
    assign _186 = _4419;
    always @(posedge _407) begin
        if (_405)
            g_extra <= _1276;
        else
            g_extra <= _186;
    end
    assign _4400 = g_extra ? _4399 : _4395;
    assign _4386 = { gnd,
                     g_ph_0 };
    assign _4401 = _4386 == _4400;
    assign _4384 = ~ _1971;
    assign _4383 = ~ _1965;
    assign _4385 = _4383 & _4384;
    assign _4402 = _4385 & _4401;
    assign _4405 = _1864 ? _4404 : _4402;
    assign _4382 = ~ _374;
    assign _4406 = _4382 & _4405;
    assign _5334 = _4406 ? _1383 : _5332;
    assign _4377 = ~ _374;
    assign _5323 = ~ _2124;
    assign _5316 = _2270 ? _2664 : _2265;
    assign _2637 = ~ _2636;
    assign _2630 = g_bitpos_0 == _1284;
    assign _188 = host_lane0_stuff_len;
    assign _5305 = g_run_0 + _2398;
    assign _5306 = _2150 ? _5305 : _1284;
    assign _5301 = g_run_0 + _2398;
    assign _5297 = _2150 == g_last_0;
    assign _5295 = g_run_0 == _1284;
    assign _5296 = ~ _5295;
    assign _5298 = _5296 & _5297;
    assign _5302 = _5298 ? _5301 : _2398;
    assign _5293 = _354 == _1425;
    assign _5307 = _5293 ? _5306 : _5302;
    assign _5308 = _2397 ? _5291 : _5307;
    assign _5287 = g_run_0 + _2398;
    assign _5288 = _4346 ? _5287 : _1284;
    assign _5283 = g_run_0 + _2398;
    assign _5279 = _4346 == g_last_0;
    assign _5277 = g_run_0 == _1284;
    assign _5278 = ~ _5277;
    assign _5280 = _5278 & _5279;
    assign _5284 = _5280 ? _5283 : _2398;
    assign _5275 = _354 == _1425;
    assign _5289 = _5275 ? _5288 : _5284;
    assign _4435 = _4434 ? _4432 : g_lim;
    assign _4436 = g_len_cap ? _4435 : g_lim;
    assign _189 = _4436;
    always @(posedge _407) begin
        if (_405)
            g_lim <= _1433;
        else
            g_lim <= _189;
    end
    assign _2037 = { _1433,
                     g_lim };
    assign _191 = host_lane0_frame_bits;
    assign _4031 = g_sr[14:0];
    assign _4032 = { _4031,
                     _2150 };
    assign _4437 = _2025 ? _4032 : g_sr;
    assign _4438 = _2397 ? g_sr : _4437;
    assign _4439 = _2016 ? _4438 : g_sr;
    assign _4441 = _2366 ? _1383 : _4439;
    assign _192 = _4441;
    always @(posedge _407) begin
        if (_405)
            g_sr <= _1383;
        else
            g_sr <= _192;
    end
    assign _4427 = g_sr[3:0];
    assign _194 = host_lane0_len_max;
    assign _4428 = _194 < _4427;
    assign _4429 = _4428 ? _194 : _4427;
    assign _4431 = { _1276,
                     _4429,
                     _1284 };
    assign _196 = host_lane0_skip;
    assign _4425 = { _3616,
                     _196 };
    assign _4432 = _4425 + _4431;
    assign _4433 = { _1433,
                     _4432 };
    assign _4434 = _4433 < _191;
    assign _4462 = _4434 ? _2664 : g_len_known;
    assign _4448 = g_cnt_0[5:0];
    assign _4449 = _4448 == _338;
    assign _4444 = g_cnt_0[15:6];
    assign _4446 = _4444 == _1288;
    assign _4442 = ~ _340;
    assign _198 = host_lane0_len_en;
    assign _4443 = _198 & _4442;
    assign _4447 = _4443 & _4446;
    assign _4450 = _4447 & _4449;
    assign _4452 = _4450 ? _2664 : g_len_cap;
    assign _4453 = _2040 ? _4452 : g_len_cap;
    assign _4454 = _2025 ? _4453 : g_len_cap;
    assign _4455 = _2397 ? g_len_cap : _4454;
    assign _4456 = _2016 ? _4455 : g_len_cap;
    assign _4458 = g_len_cap ? _1276 : _4456;
    assign _4460 = _2366 ? _1276 : _4458;
    assign _199 = _4460;
    always @(posedge _407) begin
        if (_405)
            g_len_cap <= _1276;
        else
            g_len_cap <= _199;
    end
    assign _4463 = g_len_cap ? _4462 : g_len_known;
    assign _4465 = _2366 ? _1276 : _4463;
    assign _200 = _4465;
    always @(posedge _407) begin
        if (_405)
            g_len_known <= _1276;
        else
            g_len_known <= _200;
    end
    assign _2038 = g_len_known ? _2037 : _191;
    assign _5267 = g_cnt_0 + _5579;
    assign _5268 = _2040 ? _5267 : _5265;
    assign _5269 = _2025 ? _5268 : _5265;
    assign _5242 = _2397 ? _5241 : _2150;
    assign _4343 = _4335[7:7];
    assign _4342 = _4335[6:6];
    assign _4341 = _4335[5:5];
    assign _4340 = _4335[4:4];
    assign _4339 = _4335[3:3];
    assign _4338 = _4335[2:2];
    assign _4337 = _4335[1:1];
    assign _4333 = _4325[7:7];
    assign _4332 = _4325[6:6];
    assign _4331 = _4325[5:5];
    assign _4330 = _4325[4:4];
    assign _4329 = _4325[3:3];
    assign _4328 = _4325[2:2];
    assign _4327 = _4325[1:1];
    assign _4469 = _2270 ? _2360 : _4468;
    assign _201 = _4469;
    always @(posedge _407) begin
        if (_405)
            _4468 <= _1433;
        else
            _4468 <= _201;
    end
    assign _202 = _4468;
    assign _4318 = _4130 == _3608;
    assign _4319 = _4127 & _4318;
    always @(posedge _407) begin
        if (_405)
            _4320 <= _1433;
        else
            if (_4319)
                _4320 <= _4120;
    end
    assign _4312 = _4130 == _3602;
    assign _4313 = _4127 & _4312;
    always @(posedge _407) begin
        if (_405)
            _4314 <= _1433;
        else
            if (_4313)
                _4314 <= _4120;
    end
    assign _4306 = _4130 == _3596;
    assign _4307 = _4127 & _4306;
    always @(posedge _407) begin
        if (_405)
            _4308 <= _1433;
        else
            if (_4307)
                _4308 <= _4120;
    end
    assign _4300 = _4130 == _3590;
    assign _4301 = _4127 & _4300;
    always @(posedge _407) begin
        if (_405)
            _4302 <= _1433;
        else
            if (_4301)
                _4302 <= _4120;
    end
    assign _4294 = _4130 == _3584;
    assign _4295 = _4127 & _4294;
    always @(posedge _407) begin
        if (_405)
            _4296 <= _1433;
        else
            if (_4295)
                _4296 <= _4120;
    end
    assign _4288 = _4130 == _3578;
    assign _4289 = _4127 & _4288;
    always @(posedge _407) begin
        if (_405)
            _4290 <= _1433;
        else
            if (_4289)
                _4290 <= _4120;
    end
    assign _4282 = _4130 == _3572;
    assign _4283 = _4127 & _4282;
    always @(posedge _407) begin
        if (_405)
            _4284 <= _1433;
        else
            if (_4283)
                _4284 <= _4120;
    end
    assign _4276 = _4130 == _3566;
    assign _4277 = _4127 & _4276;
    always @(posedge _407) begin
        if (_405)
            _4278 <= _1433;
        else
            if (_4277)
                _4278 <= _4120;
    end
    assign _4270 = _4130 == _3560;
    assign _4271 = _4127 & _4270;
    always @(posedge _407) begin
        if (_405)
            _4272 <= _1433;
        else
            if (_4271)
                _4272 <= _4120;
    end
    assign _4264 = _4130 == _3554;
    assign _4265 = _4127 & _4264;
    always @(posedge _407) begin
        if (_405)
            _4266 <= _1433;
        else
            if (_4265)
                _4266 <= _4120;
    end
    assign _4258 = _4130 == _3548;
    assign _4259 = _4127 & _4258;
    always @(posedge _407) begin
        if (_405)
            _4260 <= _1433;
        else
            if (_4259)
                _4260 <= _4120;
    end
    assign _4252 = _4130 == _3542;
    assign _4253 = _4127 & _4252;
    always @(posedge _407) begin
        if (_405)
            _4254 <= _1433;
        else
            if (_4253)
                _4254 <= _4120;
    end
    assign _4246 = _4130 == _3536;
    assign _4247 = _4127 & _4246;
    always @(posedge _407) begin
        if (_405)
            _4248 <= _1433;
        else
            if (_4247)
                _4248 <= _4120;
    end
    assign _4240 = _4130 == _3530;
    assign _4241 = _4127 & _4240;
    always @(posedge _407) begin
        if (_405)
            _4242 <= _1433;
        else
            if (_4241)
                _4242 <= _4120;
    end
    assign _4234 = _4130 == _3524;
    assign _4235 = _4127 & _4234;
    always @(posedge _407) begin
        if (_405)
            _4236 <= _1433;
        else
            if (_4235)
                _4236 <= _4120;
    end
    assign _4228 = _4130 == _3518;
    assign _4229 = _4127 & _4228;
    always @(posedge _407) begin
        if (_405)
            _4230 <= _1433;
        else
            if (_4229)
                _4230 <= _4120;
    end
    assign _4222 = _4130 == _3512;
    assign _4223 = _4127 & _4222;
    always @(posedge _407) begin
        if (_405)
            _4224 <= _1433;
        else
            if (_4223)
                _4224 <= _4120;
    end
    assign _4216 = _4130 == _3506;
    assign _4217 = _4127 & _4216;
    always @(posedge _407) begin
        if (_405)
            _4218 <= _1433;
        else
            if (_4217)
                _4218 <= _4120;
    end
    assign _4210 = _4130 == _3500;
    assign _4211 = _4127 & _4210;
    always @(posedge _407) begin
        if (_405)
            _4212 <= _1433;
        else
            if (_4211)
                _4212 <= _4120;
    end
    assign _4204 = _4130 == _3494;
    assign _4205 = _4127 & _4204;
    always @(posedge _407) begin
        if (_405)
            _4206 <= _1433;
        else
            if (_4205)
                _4206 <= _4120;
    end
    assign _4198 = _4130 == _3488;
    assign _4199 = _4127 & _4198;
    always @(posedge _407) begin
        if (_405)
            _4200 <= _1433;
        else
            if (_4199)
                _4200 <= _4120;
    end
    assign _4192 = _4130 == _3482;
    assign _4193 = _4127 & _4192;
    always @(posedge _407) begin
        if (_405)
            _4194 <= _1433;
        else
            if (_4193)
                _4194 <= _4120;
    end
    assign _4186 = _4130 == _3476;
    assign _4187 = _4127 & _4186;
    always @(posedge _407) begin
        if (_405)
            _4188 <= _1433;
        else
            if (_4187)
                _4188 <= _4120;
    end
    assign _4180 = _4130 == _3470;
    assign _4181 = _4127 & _4180;
    always @(posedge _407) begin
        if (_405)
            _4182 <= _1433;
        else
            if (_4181)
                _4182 <= _4120;
    end
    assign _4174 = _4130 == _3464;
    assign _4175 = _4127 & _4174;
    always @(posedge _407) begin
        if (_405)
            _4176 <= _1433;
        else
            if (_4175)
                _4176 <= _4120;
    end
    assign _4168 = _4130 == _3458;
    assign _4169 = _4127 & _4168;
    always @(posedge _407) begin
        if (_405)
            _4170 <= _1433;
        else
            if (_4169)
                _4170 <= _4120;
    end
    assign _4162 = _4130 == _3452;
    assign _4163 = _4127 & _4162;
    always @(posedge _407) begin
        if (_405)
            _4164 <= _1433;
        else
            if (_4163)
                _4164 <= _4120;
    end
    assign _4156 = _4130 == _3446;
    assign _4157 = _4127 & _4156;
    always @(posedge _407) begin
        if (_405)
            _4158 <= _1433;
        else
            if (_4157)
                _4158 <= _4120;
    end
    assign _4150 = _4130 == _3440;
    assign _4151 = _4127 & _4150;
    always @(posedge _407) begin
        if (_405)
            _4152 <= _1433;
        else
            if (_4151)
                _4152 <= _4120;
    end
    assign _4144 = _4130 == _3434;
    assign _4145 = _4127 & _4144;
    always @(posedge _407) begin
        if (_405)
            _4146 <= _1433;
        else
            if (_4145)
                _4146 <= _4120;
    end
    assign _4138 = _4130 == _2829;
    assign _4139 = _4127 & _4138;
    always @(posedge _407) begin
        if (_405)
            _4140 <= _1433;
        else
            if (_4139)
                _4140 <= _4120;
    end
    assign _4471 = _4130 + _2829;
    assign _4472 = _4127 ? _4471 : _4130;
    assign _203 = _4472;
    always @(posedge _407) begin
        if (_405)
            _4130 <= _2827;
        else
            _4130 <= _203;
    end
    assign _4132 = _4130 == _2827;
    assign _4133 = _4127 & _4132;
    assign f_pkt_pd0 = _2055 ? _2154 : g_byte_0;
    assign _4480 = _4479 ? f_pkt_pd1 : _4477;
    assign _4478 = _4474 ? f_pkt_pd1 : _4477;
    assign _4481 = _2492 ? _4480 : _4478;
    assign _204 = _4481;
    always @(posedge _407) begin
        if (_405)
            _4477 <= _1433;
        else
            _4477 <= _204;
    end
    assign f_pkt_pd1 = _1718 ? _1833 : g_byte;
    assign _4608 = _2485 ? _4477 : f_pkt_pd1;
    assign _4550 = _4549 ? f_eng_d : _4486;
    assign _4548 = _4483 ? f_eng_d : _4486;
    assign _4551 = _2565 ? _4550 : _4548;
    assign _205 = _4551;
    always @(posedge _407) begin
        if (_405)
            _4486 <= _1433;
        else
            _4486 <= _205;
    end
    assign _4539 = f_rx_sr[0:0];
    assign _4541 = { _4539,
                     _1420 };
    assign _4537 = f_rx_sr[7:7];
    assign _4538 = { _1420,
                     _4537 };
    assign _4542 = f_rx_msb ? _4541 : _4538;
    assign _4532 = f_rx_sr[1:0];
    assign _4534 = { _4532,
                     _1407 };
    assign _4530 = f_rx_sr[7:6];
    assign _4531 = { _1407,
                     _4530 };
    assign _4535 = f_rx_msb ? _4534 : _4531;
    assign _4525 = f_rx_sr[2:0];
    assign _4527 = { _4525,
                     _2827 };
    assign _4523 = f_rx_sr[7:5];
    assign _4524 = { _2827,
                     _4523 };
    assign _4528 = f_rx_msb ? _4527 : _4524;
    assign _4518 = f_rx_sr[3:0];
    assign _4520 = { _4518,
                     _2244 };
    assign _4516 = f_rx_sr[7:4];
    assign _4517 = { _2244,
                     _4516 };
    assign _4521 = f_rx_msb ? _4520 : _4517;
    assign _4511 = f_rx_sr[4:0];
    assign _4513 = { _4511,
                     _1284 };
    assign _4509 = f_rx_sr[7:3];
    assign _4510 = { _1284,
                     _4509 };
    assign _4514 = f_rx_msb ? _4513 : _4510;
    assign _4504 = f_rx_sr[5:0];
    assign _4506 = { _4504,
                     _3616 };
    assign _4502 = f_rx_sr[7:2];
    assign _4503 = { _3616,
                     _4502 };
    assign _4507 = f_rx_msb ? _4506 : _4503;
    assign _4497 = f_rx_sr[6:0];
    assign _4499 = { _4497,
                     _1276 };
    assign _4495 = f_rx_sr[7:1];
    assign _4496 = { _1276,
                     _4495 };
    assign _4500 = f_rx_msb ? _4499 : _4496;
    assign _4555 = f_a_rx_op == _1425;
    assign _4557 = _4555 ? _2664 : f_rx_msb;
    assign _4553 = f_a_rx_op == _1424;
    assign _4559 = _4553 ? _1276 : _4557;
    assign _4560 = f_act_en ? _4559 : f_rx_msb;
    assign _206 = _4560;
    always @(posedge _407) begin
        if (_405)
            f_rx_msb <= _1276;
        else
            f_rx_msb <= _206;
    end
    assign _4493 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4488 = _2204 - f_rx_n;
    assign _4489 = _4488[2:0];
    always @* begin
        case (_4489)
        0:
            _4543 <= _4493;
        1:
            _4543 <= _4500;
        2:
            _4543 <= _4507;
        3:
            _4543 <= _4514;
        4:
            _4543 <= _4521;
        5:
            _4543 <= _4528;
        6:
            _4543 <= _4535;
        default:
            _4543 <= _4542;
        endcase
    end
    assign _4572 = f_rx_sr[6:0];
    assign _4573 = { _4572,
                     _4569 };
    assign _4570 = f_rx_sr[7:1];
    assign _4568 = _452[7:7];
    assign _4567 = _452[6:6];
    assign _4566 = _452[5:5];
    assign _4565 = _452[4:4];
    assign _4564 = _452[3:3];
    assign _4563 = _452[2:2];
    assign _4562 = _452[1:1];
    assign _4561 = _452[0:0];
    always @* begin
        case (_2544)
        0:
            _4569 <= _4561;
        1:
            _4569 <= _4562;
        2:
            _4569 <= _4563;
        3:
            _4569 <= _4564;
        4:
            _4569 <= _4565;
        5:
            _4569 <= _4566;
        6:
            _4569 <= _4567;
        default:
            _4569 <= _4568;
        endcase
    end
    assign _4571 = { _4569,
                     _4570 };
    always @* begin
        case (f_a_rx_op)
        0:
            _4574 <= f_rx_sr;
        1:
            _4574 <= _4571;
        2:
            _4574 <= _4573;
        default:
            _4574 <= f_rx_sr;
        endcase
    end
    assign _4575 = f_act_en ? _4574 : f_rx_sr;
    assign _207 = _4575;
    always @(posedge _407) begin
        if (_405)
            f_rx_sr <= _1433;
        else
            f_rx_sr <= _207;
    end
    assign _4544 = f_partial ? _4543 : f_rx_sr;
    always @(posedge _407) begin
        if (_405)
            f_eng_d <= _1433;
        else
            f_eng_d <= _4544;
    end
    assign _4549 = _2524 & f_eng_push;
    assign _4600 = _4549 ? _2524 : _1276;
    assign _4482 = ~ _2524;
    assign _4483 = _4482 & f_eng_push;
    assign _4598 = _4483 ? _2664 : _2524;
    assign _4593 = f_rx_n + _2239;
    assign _4590 = f_rx_n == _2204;
    assign _4591 = ~ _4590;
    assign _4594 = _4591 ? _4593 : f_rx_n;
    assign _4586 = f_rx_n + _2239;
    assign _4583 = f_rx_n == _2204;
    assign _4584 = ~ _4583;
    assign _4587 = _4584 ? _4586 : f_rx_n;
    assign _4579 = f_a_rx_op == _2816;
    assign _4581 = _4579 ? _2244 : f_rx_n;
    assign _4577 = f_a_rx_op == _1425;
    assign _4588 = _4577 ? _4587 : _4581;
    assign _4576 = f_a_rx_op == _1424;
    assign _4595 = _4576 ? _4594 : _4588;
    assign _4596 = f_act_en ? _4595 : f_rx_n;
    assign _208 = _4596;
    always @(posedge _407) begin
        if (_405)
            f_rx_n <= _2244;
        else
            f_rx_n <= _208;
    end
    assign _2552 = f_rx_n == _2244;
    assign _2553 = ~ _2552;
    assign _2543 = _921[102:100];
    assign _2542 = _915[102:100];
    assign _2541 = _909[102:100];
    assign _2540 = _445[102:100];
    always @* begin
        case (f_winner)
        0:
            _2544 <= _2540;
        1:
            _2544 <= _2541;
        2:
            _2544 <= _2542;
        default:
            _2544 <= _2543;
        endcase
    end
    assign _2545 = _2544[0:0];
    assign _2539 = ~ f_entry_now;
    assign f_partial = _2539 & _2545;
    assign _2547 = ~ f_partial;
    assign _2554 = _2547 | _2553;
    assign _2532 = _921[97:96];
    assign _2531 = _915[97:96];
    assign _2530 = _909[97:96];
    assign _2529 = _445[97:96];
    always @* begin
        case (f_winner)
        0:
            _2533 <= _2529;
        1:
            _2533 <= _2530;
        2:
            _2533 <= _2531;
        default:
            _2533 <= _2532;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3616 : _2533;
    assign _2537 = f_a_rx_op == _2816;
    assign _2538 = f_act_en & _2537;
    assign _2555 = _2538 & _2554;
    always @(posedge _407) begin
        if (_405)
            f_eng_push <= _1276;
        else
            f_eng_push <= _2555;
    end
    assign _2564 = _2524 | f_eng_push;
    assign _2561 = _2485 | _2488;
    assign _2562 = ~ _2561;
    assign _2560 = ~ _2453;
    assign _2563 = _2560 & _2562;
    assign _2565 = _2563 & _2564;
    assign _4601 = _2565 ? _4600 : _4598;
    assign _209 = _4601;
    always @(posedge _407) begin
        if (_405)
            _2524 <= _1276;
        else
            _2524 <= _209;
    end
    assign _4607 = _2524 ? _4486 : f_eng_d;
    assign _4479 = _2485 & _2488;
    assign _4605 = _4479 ? _2485 : _1276;
    assign _2486 = _312 & _324;
    assign _2487 = ~ _2486;
    assign _2488 = _1763 & _2487;
    assign _4473 = ~ _2485;
    assign _4474 = _4473 & _2488;
    assign _4603 = _4474 ? _2664 : _2485;
    assign _4606 = _2492 ? _4605 : _4603;
    assign _210 = _4606;
    always @(posedge _407) begin
        if (_405)
            _2485 <= _1276;
        else
            _2485 <= _210;
    end
    assign _2491 = _2485 | _2488;
    assign _2490 = ~ _2453;
    assign _2492 = _2490 & _2491;
    assign _4609 = _2492 ? _4608 : _4607;
    assign _4610 = _2453 ? f_pkt_pd0 : _4609;
    assign _211 = _4610;
    assign _212 = _211;
    assign _214 = host_tx_data;
    assign _4120 = _383 ? _212 : _214;
    always @(posedge _407) begin
        if (_405)
            _4134 <= _1433;
        else
            if (_4133)
                _4134 <= _4120;
    end
    assign _5152 = _4119 + _2829;
    assign _5149 = ~ _795;
    assign _2655 = ~ _324;
    assign _2656 = _312 & _2655;
    assign _2657 = ~ _2656;
    assign _2653 = ~ _2652;
    assign _1727 = ~ _324;
    assign _5138 = ~ _322;
    assign _5139 = _324 & _5138;
    assign _5140 = _5139 | _1723;
    assign _5143 = _5140 ? _1424 : _1425;
    assign _5131 = ~ _1745;
    assign _5132 = _1737 & _5131;
    assign _5133 = _834 | _5132;
    assign _5134 = _5133 | _5123;
    assign _5136 = _5134 ? _1425 : _5130;
    assign _5117 = g_run + _2398;
    assign _5114 = g_run + _2398;
    assign _5110 = vdd == g_last;
    assign _5108 = g_run == _1284;
    assign _5109 = ~ _5108;
    assign _5111 = _5109 & _5110;
    assign _5115 = _5111 ? _5114 : _2398;
    assign _5106 = _289 == _1425;
    assign _5118 = _5106 ? _5117 : _5115;
    assign _5119 = _5118 == _228;
    assign _5100 = g_run + _2398;
    assign _5096 = gnd == g_last;
    assign _5094 = g_run == _1284;
    assign _5095 = ~ _5094;
    assign _5097 = _5095 & _5096;
    assign _5101 = _5097 ? _5100 : _2398;
    assign _5092 = _289 == _1425;
    assign _5103 = _5092 ? _1284 : _5101;
    assign _5104 = _5103 == _228;
    assign _5120 = _1829 ? _5119 : _5104;
    assign _5121 = _1682 & _5120;
    assign _5122 = ~ _5121;
    assign _5088 = g_left == _4000;
    assign _5086 = g_left == _1407;
    assign _5089 = _3977 ? _5088 : _5086;
    assign _5081 = g_cnt + _5579;
    assign _5082 = _5081 == _1701;
    assign _5079 = g_cnt == _1701;
    assign _5083 = _1703 ? _5082 : _5079;
    assign _5077 = ~ _2440;
    assign _5078 = _1679 & _5077;
    assign _5084 = _5078 & _5083;
    assign _5090 = _5084 & _5089;
    assign _5123 = _5090 & _5122;
    assign _5125 = _5123 ? _2816 : _5076;
    assign _5127 = _2440 ? _3616 : _5125;
    assign _5073 = _1745 ? _5071 : _2816;
    assign _5067 = _1519 & _1517;
    assign _5069 = _5067 ? _1425 : g_mode;
    assign _5071 = _1725 ? _1425 : _5069;
    assign _5074 = _1737 ? _5073 : _5071;
    assign _4641 = _1745 ? _4640 : _4613;
    assign _4642 = _1737 ? _4641 : _4613;
    assign _215 = _4642;
    always @(posedge _407) begin
        if (_405)
            _4613 <= _1276;
        else
            _4613 <= _215;
    end
    assign _4654 = ~ _4640;
    assign _4652 = ~ f_lane1_out;
    assign _4653 = _4640 ? f_lane1_out : _4652;
    always @* begin
        case (_318)
        0:
            _4655 <= _4640;
        1:
            _4655 <= _4653;
        2:
            _4655 <= _4654;
        default:
            _4655 <= _4640;
        endcase
    end
    assign _4656 = _1745 ? _4655 : _2664;
    assign _4657 = _1737 ? _4656 : f_lane1_out;
    assign _1733 = g_ph == _1383;
    assign _1730 = ~ _1634;
    assign _1729 = ~ _1628;
    assign _1731 = _1729 & _1730;
    assign _1734 = _1731 & _1733;
    assign _1735 = _1524 ? vdd : _1734;
    assign _1736 = _322 ? _1677 : _1735;
    assign _4649 = ~ _1736;
    assign _4646 = _318 == _1425;
    assign _4643 = ~ _324;
    assign _4644 = _1497 & _4643;
    assign _4647 = _4644 & _4646;
    assign _4648 = _4647 & _1678;
    assign _4650 = _4648 & _4649;
    assign _4658 = _4650 ? _4613 : _4657;
    assign _4660 = _2424 ? _2664 : _4658;
    assign _4662 = _1720 ? _2664 : _4660;
    assign _4664 = _2409 ? _2664 : _4662;
    assign _4666 = _2407 ? _2664 : _4664;
    assign _216 = _4666;
    always @(posedge _407) begin
        if (_405)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _216;
    end
    assign _2422 = _1510 == f_lane1_out;
    assign _2423 = ~ _2422;
    assign _2416 = _318 == _1425;
    assign _2417 = ~ _2416;
    assign _2413 = ~ _322;
    assign _218 = host_lane1_readback;
    assign _2410 = ~ _324;
    assign _2411 = _1497 & _2410;
    assign _2412 = _2411 & _218;
    assign _2414 = _2412 & _2413;
    assign _2418 = _2414 & _2417;
    assign _2419 = _2418 & _1678;
    assign _2424 = _2419 & _2423;
    assign _5076 = _2424 ? _3616 : _5074;
    assign _1675 = ~ _1669;
    assign _1676 = _1672 & _1675;
    always @(posedge _407) begin
        if (_405)
            _1672 <= _1276;
        else
            _1672 <= _1669;
    end
    assign _1673 = ~ _1672;
    assign _1665 = _449[7:7];
    assign _1664 = _449[6:6];
    assign _1663 = _449[5:5];
    assign _1662 = _449[4:4];
    assign _1661 = _449[3:3];
    assign _1660 = _449[2:2];
    assign _1659 = _449[1:1];
    assign _1658 = _449[0:0];
    assign _220 = host_lane1_clk_pin;
    always @* begin
        case (_220)
        0:
            _1666 <= _1658;
        1:
            _1666 <= _1659;
        2:
            _1666 <= _1660;
        3:
            _1666 <= _1661;
        4:
            _1666 <= _1662;
        5:
            _1666 <= _1663;
        6:
            _1666 <= _1664;
        default:
            _1666 <= _1665;
        endcase
    end
    always @(posedge _407) begin
        if (_405)
            _1669 <= _1276;
        else
            _1669 <= _1666;
    end
    assign _1674 = _1669 & _1673;
    assign _222 = host_lane1_clk_edge;
    assign _1677 = _222 ? _1676 : _1674;
    assign _1656 = _1650 == _1383;
    assign _1653 = _1571 == _1650;
    assign _1644 = _316[15:2];
    assign _1645 = { _3616,
                     _1644 };
    assign _1641 = _316[15:1];
    assign _1642 = { _1276,
                     _1641 };
    assign _1646 = _1642 + _1645;
    assign _1638 = _316[15:1];
    assign _1639 = { _1276,
                     _1638 };
    assign _1636 = _324 & _1521;
    assign _1647 = _1636 ? _1646 : _1639;
    always @(posedge _407) begin
        if (_405)
            _1650 <= _1383;
        else
            _1650 <= _1647;
    end
    assign _1651 = g_ph == _1650;
    assign _1635 = ~ _1634;
    assign _1652 = _1635 & _1651;
    assign _1627 = ~ g_hoff;
    assign _1604 = _1601[17:0];
    assign _1598 = _1535 + _1537;
    always @(posedge _407) begin
        if (_405)
            _1601 <= _1937;
        else
            _1601 <= _1598;
    end
    assign _1602 = _1601[18:18];
    assign _1603 = ~ _1602;
    assign _1605 = { _1603,
                     _1604 };
    assign _1596 = _1588[17:0];
    assign _1594 = _1588[18:18];
    assign _1595 = ~ _1594;
    assign _1597 = { _1595,
                     _1596 };
    assign _1606 = _1597 < _1605;
    assign _1591 = _1588[17:0];
    assign _1586 = ~ _1566;
    assign _1585 = ~ _1584;
    assign _1587 = _1585 & _1586;
    assign _1581 = { gnd,
                     g_ph };
    assign _1574 = g_ph == _1383;
    assign _1575 = { _1574,
                     _1574 };
    assign _1576 = { _1575,
                     _1575 };
    assign _1577 = { _1576,
                     _1576 };
    assign _1578 = { _1577,
                     _1577 };
    assign _1579 = { _1578,
                     _1574 };
    assign _1572 = { gnd,
                     _1571 };
    assign _1580 = _1572 | _1579;
    assign _1565 = ~ _1564;
    assign _5063 = ~ g_hoff;
    assign _5060 = _1519 & _1517;
    assign _5061 = _5060 & _1521;
    assign _5062 = _5061 ? _1564 : g_hoff;
    assign _1630 = _1614 < g_ph;
    assign _1631 = ~ _1630;
    assign _1571 = g_ph - _5579;
    assign _5046 = g_ph + _5579;
    assign _5047 = _1634 ? _5046 : g_ph;
    assign _5048 = _1628 ? _1571 : _5047;
    assign _5050 = _1524 ? _1383 : _5048;
    assign _5052 = _5050 + _5579;
    assign _4698 = _4694 == _1343;
    assign _4690 = { gnd,
                     _316 };
    always @(posedge _407) begin
        if (_405)
            _4693 <= _1343;
        else
            _4693 <= _4690;
    end
    assign _4684 = { gnd,
                     _316 };
    assign _4686 = _4684 - _4391;
    always @(posedge _407) begin
        if (_405)
            _4689 <= _1343;
        else
            _4689 <= _4686;
    end
    assign _224 = host_lane1_div_frac;
    assign _4702 = { gnd,
                     _224 };
    assign _4704 = _4703[7:0];
    assign _4705 = _4700 ? _4704 : _4675;
    assign _4706 = _4672 ? _4705 : _4675;
    assign _4708 = _2409 ? _1433 : _4706;
    assign _225 = _4708;
    always @(posedge _407) begin
        if (_405)
            _4675 <= _1433;
        else
            _4675 <= _225;
    end
    assign _4701 = { gnd,
                     _4675 };
    assign _4703 = _4701 + _4702;
    assign _4709 = _4703[8:8];
    assign _4710 = _4700 ? _4709 : g_extra_0;
    assign _4711 = _4672 ? _4710 : g_extra_0;
    assign _4713 = _2409 ? _1276 : _4711;
    assign _226 = _4713;
    always @(posedge _407) begin
        if (_405)
            g_extra_0 <= _1276;
        else
            g_extra_0 <= _226;
    end
    assign _4694 = g_extra_0 ? _4693 : _4689;
    assign _4680 = { gnd,
                     g_ph };
    assign _4695 = _4680 == _4694;
    assign _1633 = _1608 & _1632;
    assign _1634 = _1633 & g_hoff;
    assign _4678 = ~ _1634;
    assign _4677 = ~ _1628;
    assign _4679 = _4677 & _4678;
    assign _4696 = _4679 & _4695;
    assign _4699 = _1524 ? _4698 : _4696;
    assign _4676 = ~ _322;
    assign _4700 = _4676 & _4699;
    assign _5054 = _4700 ? _1383 : _5052;
    assign _4671 = ~ _322;
    assign _5043 = ~ _1803;
    assign _2302 = f_pkt_tx_req1 | _2301;
    assign _2278 = f_pkt_tx_req0 | _2275;
    assign _2279 = ~ _2278;
    assign _5023 = f_pkt_gh & _4766;
    assign _4970 = f_pkt_wr1 ? _1276 : f_pkt_wv1;
    assign _1787 = _1785 == _1424;
    assign f_pkt_wr1 = f_rmw_go & _1787;
    assign _1769 = ~ f_pkt_wv1;
    assign _1789 = _1769 | f_pkt_wr1;
    assign _1764 = _312 & _324;
    assign _1758 = ~ _1718;
    assign _1752 = g_bitpos + _2398;
    assign _1747 = ~ _1687;
    assign g_tx_bit_0 = _1737 & _1745;
    assign _1748 = g_tx_bit_0 & _1747;
    assign _1749 = _1748 & g_data_left;
    assign _1750 = _1712 | _1749;
    assign _1753 = _1750 ? _1752 : g_bitpos;
    assign _1755 = _1753 == _1284;
    assign _1756 = ~ _1755;
    assign _1721 = _1720 & _324;
    assign _1757 = _1721 & _1756;
    assign _1759 = _1757 & _1758;
    always @(posedge _407) begin
        if (_405)
            _1762 <= _1276;
        else
            _1762 <= _1759;
    end
    assign _1717 = g_bitpos == _2707;
    assign _1708 = g_cnt[5:0];
    assign _1709 = _1708 < _236;
    assign _1710 = ~ _1709;
    assign _1704 = g_cnt[15:6];
    assign _1706 = _1704 == _1288;
    assign _1707 = ~ _1706;
    assign _1711 = _1707 | _1710;
    assign _228 = host_lane1_stuff_len;
    assign _4962 = g_run + _2398;
    assign _4963 = _1829 ? _4962 : _1284;
    assign _4958 = g_run + _2398;
    assign _4954 = _1829 == g_last;
    assign _4952 = g_run == _1284;
    assign _4953 = ~ _4952;
    assign _4955 = _4953 & _4954;
    assign _4959 = _4955 ? _4958 : _2398;
    assign _4950 = _289 == _1425;
    assign _4964 = _4950 ? _4963 : _4959;
    assign _4965 = _2440 ? _4948 : _4964;
    assign _4944 = g_run + _2398;
    assign _4945 = _4640 ? _4944 : _1284;
    assign _4940 = g_run + _2398;
    assign _4936 = _4640 == g_last;
    assign _4934 = g_run == _1284;
    assign _4935 = ~ _4934;
    assign _4937 = _4935 & _4936;
    assign _4941 = _4937 ? _4940 : _2398;
    assign _4932 = _289 == _1425;
    assign _4946 = _4932 ? _4945 : _4941;
    assign _4729 = _4728 ? _4726 : g_lim_0;
    assign _4730 = g_len_cap_0 ? _4729 : g_lim_0;
    assign _229 = _4730;
    always @(posedge _407) begin
        if (_405)
            g_lim_0 <= _1433;
        else
            g_lim_0 <= _229;
    end
    assign _1700 = { _1433,
                     g_lim_0 };
    assign _231 = host_lane1_frame_bits;
    assign _3955 = g_sr_0[14:0];
    assign _3956 = { _3955,
                     _1829 };
    assign _4731 = _1688 ? _3956 : g_sr_0;
    assign _4732 = _2440 ? g_sr_0 : _4731;
    assign _4733 = _1679 ? _4732 : g_sr_0;
    assign _4735 = _2409 ? _1383 : _4733;
    assign _232 = _4735;
    always @(posedge _407) begin
        if (_405)
            g_sr_0 <= _1383;
        else
            g_sr_0 <= _232;
    end
    assign _4721 = g_sr_0[3:0];
    assign _234 = host_lane1_len_max;
    assign _4722 = _234 < _4721;
    assign _4723 = _4722 ? _234 : _4721;
    assign _4725 = { _1276,
                     _4723,
                     _1284 };
    assign _236 = host_lane1_skip;
    assign _4719 = { _3616,
                     _236 };
    assign _4726 = _4719 + _4725;
    assign _4727 = { _1433,
                     _4726 };
    assign _4728 = _4727 < _231;
    assign _4756 = _4728 ? _2664 : g_len_known_0;
    assign _4742 = g_cnt[5:0];
    assign _4743 = _4742 == _273;
    assign _4738 = g_cnt[15:6];
    assign _4740 = _4738 == _1288;
    assign _4736 = ~ _275;
    assign _238 = host_lane1_len_en;
    assign _4737 = _238 & _4736;
    assign _4741 = _4737 & _4740;
    assign _4744 = _4741 & _4743;
    assign _4746 = _4744 ? _2664 : g_len_cap_0;
    assign _4747 = _1703 ? _4746 : g_len_cap_0;
    assign _4748 = _1688 ? _4747 : g_len_cap_0;
    assign _4749 = _2440 ? g_len_cap_0 : _4748;
    assign _4750 = _1679 ? _4749 : g_len_cap_0;
    assign _4752 = g_len_cap_0 ? _1276 : _4750;
    assign _4754 = _2409 ? _1276 : _4752;
    assign _239 = _4754;
    always @(posedge _407) begin
        if (_405)
            g_len_cap_0 <= _1276;
        else
            g_len_cap_0 <= _239;
    end
    assign _4757 = g_len_cap_0 ? _4756 : g_len_known_0;
    assign _4759 = _2409 ? _1276 : _4757;
    assign _240 = _4759;
    always @(posedge _407) begin
        if (_405)
            g_len_known_0 <= _1276;
        else
            g_len_known_0 <= _240;
    end
    assign _1701 = g_len_known_0 ? _1700 : _231;
    assign _4924 = g_cnt + _5579;
    assign _4925 = _1703 ? _4924 : _4922;
    assign _4926 = _1688 ? _4925 : _4922;
    assign _4899 = _2440 ? _4898 : _1829;
    assign _4637 = _4629[7:7];
    assign _4636 = _4629[6:6];
    assign _4635 = _4629[5:5];
    assign _4634 = _4629[4:4];
    assign _4633 = _4629[3:3];
    assign _4632 = _4629[2:2];
    assign _4631 = _4629[1:1];
    assign _4627 = _4619[7:7];
    assign _4626 = _4619[6:6];
    assign _4625 = _4619[5:5];
    assign _4624 = _4619[4:4];
    assign _4623 = _4619[3:3];
    assign _4622 = _4619[2:2];
    assign _4621 = _4619[1:1];
    assign _2359 = _400[127:120];
    assign _2358 = _400[119:112];
    assign _2357 = _400[111:104];
    assign _2356 = _400[103:96];
    assign _2355 = _400[95:88];
    assign _2354 = _400[87:80];
    assign _2353 = _400[79:72];
    assign _2352 = _400[71:64];
    assign _2351 = _400[63:56];
    assign _2350 = _400[55:48];
    assign _2349 = _400[47:40];
    assign _2348 = _400[39:32];
    assign _2347 = _400[31:24];
    assign _2346 = _400[23:16];
    assign _2345 = _400[15:8];
    assign _2344 = _400[7:0];
    always @* begin
        case (_1785)
        0:
            _2166 <= f_pkt_wa0;
        1:
            _2166 <= f_pkt_wa1;
        2:
            _2166 <= _2165;
        default:
            _2166 <= _2165;
        endcase
    end
    assign _2320 = f_pkt_addr0[11:0];
    assign _4760 = f_pkt_addr0[11:0];
    assign _4761 = f_pkt_acc0 ? _4760 : f_pkt_wa0;
    assign _241 = _4761;
    always @(posedge _407) begin
        if (_405)
            f_pkt_wa0 <= _1440;
        else
            f_pkt_wa0 <= _241;
    end
    assign _2321 = f_pkt_tx_req0 ? _2320 : f_pkt_wa0;
    assign _2317 = f_pkt_addr1[11:0];
    assign _4762 = f_pkt_addr1[11:0];
    assign _4763 = f_pkt_acc1 ? _4762 : f_pkt_wa1;
    assign _242 = _4763;
    always @(posedge _407) begin
        if (_405)
            f_pkt_wa1 <= _1440;
        else
            f_pkt_wa1 <= _242;
    end
    assign _2318 = f_pkt_tx_req1 ? _2317 : f_pkt_wa1;
    assign _1490 = ~ f_sweeping;
    assign _244 = host_pkt_addr;
    assign _1478 = { gnd,
                     _244 };
    assign _1484 = _1478 < _1483;
    assign _1485 = _247 & _1484;
    assign _4767 = ~ _4766;
    assign _4768 = f_pkt_gh & _4767;
    assign _245 = _4768;
    always @(posedge _407) begin
        if (_405)
            _2337 <= _1276;
        else
            _2337 <= _245;
    end
    assign _4795 = _1785 == _1425;
    assign _4796 = f_rmw_go & _4795;
    assign _247 = host_pkt_we;
    assign _4769 = _1491 ? _247 : _4766;
    assign _248 = _4769;
    always @(posedge _407) begin
        if (_405)
            _4766 <= _1276;
        else
            _4766 <= _248;
    end
    assign _4792 = ~ _4766;
    assign _1801 = f_pkt_addr1 < _1483;
    assign _1802 = ~ _1801;
    assign _1796 = { gnd,
                     _1793 };
    assign _250 = host_pkt1_start;
    assign _1795 = { gnd,
                     _250 };
    assign f_pkt_addr1 = _1795 + _1796;
    assign _1798 = f_pkt_addr1[12:12];
    assign _1799 = ~ _1798;
    assign _252 = host_pkt1_len;
    assign _4776 = 12'b000000000001;
    assign _4777 = _1793 + _4776;
    assign _4774 = _1793 + _4776;
    assign _4772 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4775 = _4772 ? _4774 : _1793;
    assign _4778 = f_pkt_acc1 ? _4777 : _4775;
    assign _4780 = _4771 ? _1440 : _4778;
    assign _253 = _4780;
    always @(posedge _407) begin
        if (_405)
            _1793 <= _1440;
        else
            _1793 <= _253;
    end
    assign _1794 = _1793 < _252;
    assign _1800 = _1794 & _1799;
    assign _1803 = _1800 & _1802;
    assign _2297 = ~ _2296;
    assign _2292 = ~ _2291;
    assign _2287 = _1519 | _1497;
    assign _4788 = _4771 ? _2664 : _2285;
    assign _4790 = _4786 ? _1276 : _4788;
    assign _254 = _4790;
    always @(posedge _407) begin
        if (_405)
            _2285 <= _1276;
        else
            _2285 <= _254;
    end
    assign _2281 = ~ _324;
    assign _2282 = _312 & _2281;
    assign _2286 = _2282 & _2285;
    assign _2288 = _2286 & _2287;
    assign _2293 = _2288 & _2292;
    assign _2298 = _2293 & _2297;
    assign f_pkt_tx_req1 = _2298 & _1803;
    assign _2308 = f_pkt_tx_req1 | _2301;
    assign _2309 = ~ _2308;
    assign _2305 = f_pkt_tx_req0 | _2275;
    assign _2306 = ~ _2305;
    assign _2307 = _2254 & _2306;
    assign _2310 = _2307 & _2309;
    assign f_pkt_gh = _2310 & _2313;
    assign _4793 = f_pkt_gh & _4792;
    assign _4797 = _4793 | _4796;
    assign _4799 = _4797 ? _1276 : _2313;
    assign _4801 = _1491 ? _2664 : _4799;
    assign _4803 = f_spec_we ? _1276 : _4801;
    assign _255 = _4803;
    always @(posedge _407) begin
        if (_405)
            _2313 <= _1276;
        else
            _2313 <= _255;
    end
    assign _4804 = _2313 | _2337;
    assign _256 = _4804;
    assign _1486 = _256 | _1485;
    assign _1487 = _258 & _1486;
    assign _1488 = ~ _1487;
    assign _258 = host_pkt_req;
    assign _1489 = _258 & _1488;
    assign _1491 = _1489 & _1490;
    assign _4805 = _1491 ? _244 : _2165;
    assign _259 = _4805;
    always @(posedge _407) begin
        if (_405)
            _2165 <= _1440;
        else
            _2165 <= _259;
    end
    assign _2319 = f_pkt_g1 ? _2318 : _2165;
    assign _2322 = f_pkt_g0 ? _2321 : _2319;
    assign _2323 = f_rmw_go ? _2166 : _2322;
    assign _4806 = _2323[3:0];
    assign _260 = _4806;
    always @(posedge _407) begin
        if (_405)
            _2343 <= _2244;
        else
            _2343 <= _260;
    end
    always @* begin
        case (_2343)
        0:
            _2360 <= _2344;
        1:
            _2360 <= _2345;
        2:
            _2360 <= _2346;
        3:
            _2360 <= _2347;
        4:
            _2360 <= _2348;
        5:
            _2360 <= _2349;
        6:
            _2360 <= _2350;
        7:
            _2360 <= _2351;
        8:
            _2360 <= _2352;
        9:
            _2360 <= _2353;
        10:
            _2360 <= _2354;
        11:
            _2360 <= _2355;
        12:
            _2360 <= _2356;
        13:
            _2360 <= _2357;
        14:
            _2360 <= _2358;
        default:
            _2360 <= _2359;
        endcase
    end
    assign _4810 = _2296 ? _2360 : _4809;
    assign _261 = _4810;
    always @(posedge _407) begin
        if (_405)
            _4809 <= _1433;
        else
            _4809 <= _261;
    end
    assign _262 = _4809;
    assign _4614 = ~ _324;
    assign _4615 = _312 & _4614;
    assign _4616 = _4615 ? _262 : _4321;
    assign _263 = _2291;
    assign _2651 = ~ _263;
    assign _2649 = ~ _324;
    assign _2650 = _312 & _2649;
    assign _2652 = _2650 ? _2651 : _795;
    assign _4618 = _2652 ? _1431 : _4616;
    assign _1831 = g_byte[7:1];
    assign _1832 = { _1829,
                     _1831 };
    assign _1811 = g_byte[6:0];
    assign _1830 = { _1811,
                     _1829 };
    assign _1833 = _266 ? _1832 : _1830;
    assign _4815 = _1712 ? _1833 : _4814;
    assign _4816 = _1703 ? _4815 : _4814;
    assign _4817 = _1688 ? _4816 : _4814;
    assign _4818 = _2440 ? _4814 : _4817;
    assign _4811 = g_data_left ? _4619 : g_byte;
    assign _4812 = _1687 ? g_byte : _4811;
    assign _4813 = _1745 ? _4812 : g_byte;
    assign _4814 = _1737 ? _4813 : g_byte;
    assign _4819 = _1679 ? _4818 : _4814;
    assign _264 = _4819;
    always @(posedge _407) begin
        if (_405)
            g_byte <= _1433;
        else
            g_byte <= _264;
    end
    assign _2646 = g_bitpos == _1284;
    assign _2643 = ~ _1687;
    assign _2644 = _2643 & g_data_left;
    assign _2647 = _2644 & _2646;
    assign _4619 = _2647 ? _4618 : g_byte;
    assign _4620 = _4619[0:0];
    assign _4628 = { _4620,
                     _4621,
                     _4622,
                     _4623,
                     _4624,
                     _4625,
                     _4626,
                     _4627 };
    assign _266 = host_lane1_lsb_first;
    assign _4629 = _266 ? _4619 : _4628;
    assign _4630 = _4629[0:0];
    assign _4827 = g_bitpos + _2398;
    assign _4828 = _1712 ? _4827 : _4825;
    assign _4829 = _1703 ? _4828 : _4825;
    assign _4830 = _1688 ? _4829 : _4825;
    assign _4831 = _2440 ? _4825 : _4830;
    assign _4821 = g_bitpos + _2398;
    assign _4822 = g_data_left ? _4821 : g_bitpos;
    assign _4823 = _1687 ? g_bitpos : _4822;
    assign _4824 = _1745 ? _4823 : g_bitpos;
    assign _4825 = _1737 ? _4824 : g_bitpos;
    assign _4832 = _1679 ? _4831 : _4825;
    assign _4834 = _2409 ? _1284 : _4832;
    assign _267 = _4834;
    always @(posedge _407) begin
        if (_405)
            g_bitpos <= _1284;
        else
            g_bitpos <= _267;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4638 <= _4630;
        1:
            _4638 <= _4631;
        2:
            _4638 <= _4632;
        3:
            _4638 <= _4633;
        4:
            _4638 <= _4634;
        5:
            _4638 <= _4635;
        6:
            _4638 <= _4636;
        default:
            _4638 <= _4637;
        endcase
    end
    assign _269 = host_lane1_crc_inv;
    assign _271 = host_lane1_init;
    assign _4887 = g_crc[30:0];
    assign _4889 = { _4887,
                     _1276 };
    assign _4880 = g_crc[31:31];
    assign _4881 = _1829 ^ _4880;
    assign _4883 = _4881 ? _280 : _2847;
    assign _4877 = g_crc[30:0];
    assign _4879 = { _4877,
                     _1276 };
    assign _4884 = _4879 ^ _4883;
    assign _273 = host_lane1_len_pos;
    assign _4873 = g_cnt[5:0];
    assign _4874 = _4873 < _273;
    assign _4875 = ~ _4874;
    assign _4868 = g_cnt[15:6];
    assign _4870 = _4868 == _1288;
    assign _4871 = ~ _4870;
    assign _275 = host_lane1_crc_resid;
    assign _4867 = ~ _275;
    assign _4872 = _4867 | _4871;
    assign _4876 = _4872 | _4875;
    assign _4885 = _4876 ? _4884 : _4866;
    assign _4886 = _1703 ? _4885 : _4866;
    assign _277 = host_lane1_crc_width;
    assign _4844 = g_left - _4000;
    assign _4845 = _3977 ? _4844 : _4842;
    assign _4846 = _1688 ? _4845 : _4842;
    assign _4847 = _2440 ? _4842 : _4846;
    assign _4838 = g_left - _4000;
    assign _4839 = g_data_left ? g_left : _4838;
    assign _4840 = _1687 ? g_left : _4839;
    assign _4841 = _1745 ? _4840 : g_left;
    assign _4842 = _1737 ? _4841 : g_left;
    assign _4848 = _1679 ? _4847 : _4842;
    assign _4849 = _4836 ? _277 : _4848;
    assign _4851 = _2409 ? _1407 : _4849;
    assign _278 = _4851;
    always @(posedge _407) begin
        if (_405)
            g_left <= _1407;
        else
            g_left <= _278;
    end
    assign _1743 = g_left == _1407;
    assign _1744 = ~ _1743;
    assign _3975 = ~ g_data_left;
    assign _3974 = _1679 & _1688;
    assign _3976 = _3974 & _3975;
    assign _3977 = _3976 & _1744;
    assign _4890 = _3977 ? _4889 : _4886;
    assign _4891 = _1688 ? _4890 : _4866;
    assign _4892 = _2440 ? _4866 : _4891;
    assign _280 = host_lane1_poly;
    assign _4858 = g_crc[31:31];
    assign _4859 = _4640 ^ _4858;
    assign _4861 = _4859 ? _280 : _2847;
    assign _4855 = g_crc[30:0];
    assign _4857 = { _4855,
                     _1276 };
    assign _4862 = _4857 ^ _4861;
    assign _4852 = g_crc[30:0];
    assign _4854 = { _4852,
                     _1276 };
    assign _4863 = g_data_left ? _4862 : _4854;
    assign _4864 = _1687 ? g_crc : _4863;
    assign _4865 = _1745 ? _4864 : g_crc;
    assign _4866 = _1737 ? _4865 : g_crc;
    assign _4893 = _1679 ? _4892 : _4866;
    assign _4894 = _2409 ? _271 : _4893;
    assign _4896 = _2407 ? _2847 : _4894;
    assign _281 = _4896;
    always @(posedge _407) begin
        if (_405)
            g_crc <= _2847;
        else
            g_crc <= _281;
    end
    assign _3981 = g_crc[31:31];
    assign _3982 = _3981 ^ _269;
    assign _4639 = g_data_left ? _4638 : _3982;
    assign _4640 = _1687 ? _2437 : _4639;
    assign _4897 = _1745 ? _4640 : g_last;
    assign _4898 = _1737 ? _4897 : g_last;
    assign _4900 = _1679 ? _4899 : _4898;
    assign _4902 = _2409 ? _2664 : _4900;
    assign _282 = _4902;
    always @(posedge _407) begin
        if (_405)
            g_last <= vdd;
        else
            g_last <= _282;
    end
    assign _2436 = ~ g_last;
    assign _2433 = _289 == _1424;
    assign _2437 = _2433 ? _2436 : gnd;
    assign _4904 = _318 == _1424;
    assign _4905 = _4904 ? _1510 : g_prev;
    assign _4906 = _1679 ? _4905 : g_prev;
    assign _4908 = _2409 ? _2664 : _4906;
    assign _283 = _4908;
    always @(posedge _407) begin
        if (_405)
            g_prev <= vdd;
        else
            g_prev <= _283;
    end
    assign _1828 = _1510 == g_prev;
    assign _4909 = _1608 ? _1510 : _1824;
    assign _4910 = _1679 ? _1824 : _4909;
    assign _284 = _4910;
    always @(posedge _407) begin
        if (_405)
            _1824 <= _1276;
        else
            _1824 <= _284;
    end
    assign _1820 = ~ _1608;
    assign _4912 = _1608 ? _2664 : _1818;
    assign _4914 = _1679 ? _1276 : _4912;
    assign _4916 = _2409 ? _1276 : _4914;
    assign _285 = _4916;
    always @(posedge _407) begin
        if (_405)
            _1818 <= _1276;
        else
            _1818 <= _285;
    end
    assign _1814 = ~ _322;
    assign _1815 = _1521 & _1814;
    assign _1819 = _1815 & _1818;
    assign _1821 = _1819 & _1820;
    assign _1825 = _1821 ? _1824 : _1510;
    assign _1813 = _318 == _1424;
    assign _1829 = _1813 ? _1828 : _1825;
    assign _2438 = _1829 == _2437;
    assign _2439 = ~ _2438;
    assign _2440 = _1687 & _2439;
    assign _4927 = _2440 ? _4922 : _4926;
    assign _4918 = g_cnt + _5579;
    assign _4919 = g_data_left ? _4918 : g_cnt;
    assign _4920 = _1687 ? g_cnt : _4919;
    assign _4921 = _1745 ? _4920 : g_cnt;
    assign _4922 = _1737 ? _4921 : g_cnt;
    assign _4928 = _1679 ? _4927 : _4922;
    assign _4930 = _2409 ? _1383 : _4928;
    assign _286 = _4930;
    always @(posedge _407) begin
        if (_405)
            g_cnt <= _1383;
        else
            g_cnt <= _286;
    end
    assign g_data_left = g_cnt < _1701;
    assign _1738 = _1687 | g_data_left;
    assign _1745 = _1738 | _1744;
    assign _4947 = _1745 ? _4946 : g_run;
    assign _4948 = _1737 ? _4947 : g_run;
    assign _4966 = _1679 ? _4965 : _4948;
    assign _4968 = _2409 ? _1284 : _4966;
    assign _287 = _4968;
    always @(posedge _407) begin
        if (_405)
            g_run <= _1284;
        else
            g_run <= _287;
    end
    assign _1686 = g_run == _228;
    assign _289 = host_lane1_stuff;
    assign _1681 = _289 == _3616;
    assign _1682 = ~ _1681;
    assign _1687 = _1682 & _1686;
    assign _1688 = ~ _1687;
    assign _1689 = _1679 & _1688;
    assign _1703 = _1689 & g_data_left;
    assign _1712 = _1703 & _1711;
    assign _1718 = _1712 & _1717;
    assign _1763 = _1718 | _1762;
    assign f_pkt_push1 = _1763 & _1764;
    assign _1790 = f_pkt_push1 & _1789;
    assign f_pkt_acc1 = _1790 & _1803;
    assign _4972 = f_pkt_acc1 ? _2664 : _4970;
    assign _4974 = f_spec_we ? _1276 : _4972;
    assign _290 = _4974;
    always @(posedge _407) begin
        if (_405)
            f_pkt_wv1 <= _1276;
        else
            f_pkt_wv1 <= _290;
    end
    assign _2300 = _312 & _324;
    assign _2301 = _2300 & f_pkt_wv1;
    assign _5021 = f_pkt_g1 & _2301;
    assign _2274 = _362 & _378;
    assign _2275 = _2274 & f_pkt_wv0;
    assign _1480 = 7'b1000000;
    assign _4978 = _1480 < _292;
    assign _292 = host_spec_locs;
    assign _4976 = _292 == _1420;
    assign _4979 = _4976 | _4978;
    assign _4981 = _4979 ? _1480 : _292;
    assign _4982 = f_spec_we ? _4981 : _1481;
    assign _293 = _4982;
    always @(posedge _407) begin
        if (_405)
            _1481 <= _1480;
        else
            _1481 <= _293;
    end
    assign _1483 = { _1481,
                     _1407 };
    assign _2122 = f_pkt_addr0 < _1483;
    assign _2123 = ~ _2122;
    assign _2117 = { gnd,
                     _2114 };
    assign _295 = host_pkt0_start;
    assign _2116 = { gnd,
                     _295 };
    assign f_pkt_addr0 = _2116 + _2117;
    assign _2119 = f_pkt_addr0[12:12];
    assign _2120 = ~ _2119;
    assign _297 = host_pkt0_len;
    assign _5001 = _2114 + _4776;
    assign _4998 = _2114 + _4776;
    assign _4996 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4999 = _4996 ? _4998 : _2114;
    assign _4985 = f_pkt_g1 ? _1424 : _1425;
    assign _4987 = f_pkt_g0 ? _3616 : _4985;
    assign _298 = _4987;
    always @(posedge _407) begin
        if (_405)
            _1785 <= _3616;
        else
            _1785 <= _298;
    end
    assign _2108 = _1785 == _3616;
    assign _1781 = ~ _1780;
    assign f_rmw_go = _1772 & _1781;
    assign f_pkt_wr0 = f_rmw_go & _2108;
    assign _4989 = f_pkt_wr0 ? _1276 : f_pkt_wv0;
    assign _4991 = f_pkt_acc0 ? _2664 : _4989;
    assign _4993 = f_spec_we ? _1276 : _4991;
    assign _299 = _4993;
    always @(posedge _407) begin
        if (_405)
            f_pkt_wv0 <= _1276;
        else
            f_pkt_wv0 <= _299;
    end
    assign _2106 = ~ f_pkt_wv0;
    assign _2110 = _2106 | f_pkt_wr0;
    assign _2101 = _362 & _378;
    assign f_pkt_push0 = _2100 & _2101;
    assign _2111 = f_pkt_push0 & _2110;
    assign f_pkt_acc0 = _2111 & _2124;
    assign _5002 = f_pkt_acc0 ? _5001 : _4999;
    assign _5004 = _4995 ? _1440 : _5002;
    assign _300 = _5004;
    always @(posedge _407) begin
        if (_405)
            _2114 <= _1440;
        else
            _2114 <= _300;
    end
    assign _2115 = _2114 < _297;
    assign _2121 = _2115 & _2120;
    assign _2124 = _2121 & _2123;
    assign _5011 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5013 = _4995 ? _1276 : _5011;
    assign _5015 = _5010 ? _1276 : _5013;
    assign _301 = _5015;
    always @(posedge _407) begin
        if (_405)
            _2270 <= _1276;
        else
            _2270 <= _301;
    end
    assign _2271 = ~ _2270;
    assign _2266 = ~ _2265;
    assign _2261 = _1859 | _1837;
    assign _5017 = _4995 ? _2664 : _2259;
    assign _5019 = _5010 ? _1276 : _5017;
    assign _302 = _5019;
    always @(posedge _407) begin
        if (_405)
            _2259 <= _1276;
        else
            _2259 <= _302;
    end
    assign _2255 = ~ _378;
    assign _2256 = _362 & _2255;
    assign _2260 = _2256 & _2259;
    assign _2262 = _2260 & _2261;
    assign _2267 = _2262 & _2266;
    assign _2272 = _2267 & _2271;
    assign f_pkt_tx_req0 = _2272 & _2124;
    assign _2276 = f_pkt_tx_req0 | _2275;
    assign f_pkt_g0 = _2254 & _2276;
    assign _5020 = f_pkt_g0 & _2275;
    assign _5022 = _5020 | _5021;
    assign _5024 = _5022 | _5023;
    assign _304 = host_spec_locs_we;
    assign f_spec_we = _304 & _1458;
    assign _5026 = f_spec_we ? _1276 : _5024;
    assign _305 = _5026;
    always @(posedge _407) begin
        if (_405)
            _1772 <= _1276;
        else
            _1772 <= _305;
    end
    assign _2253 = ~ _1772;
    assign _1778 = ~ f_sweeping;
    assign _307 = host_rec_we;
    assign _1777 = _307 & _1458;
    assign f_store_we = _1777 & _1778;
    assign _1774 = f_beat < _2386;
    assign f_fetch_rd = f_in_fetch & _1774;
    assign _1776 = f_fetch_rd | f_sweeping;
    assign _1780 = _1776 | f_store_we;
    assign _2252 = ~ _1780;
    assign _2254 = _2252 & _2253;
    assign _2280 = _2254 & _2279;
    assign f_pkt_g1 = _2280 & _2302;
    assign _5027 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5029 = _4771 ? _1276 : _5027;
    assign _5031 = _4786 ? _1276 : _5029;
    assign _308 = _5031;
    always @(posedge _407) begin
        if (_405)
            _2296 <= _1276;
        else
            _2296 <= _308;
    end
    assign _5036 = _2296 ? _2664 : _2291;
    assign _5032 = ~ _324;
    assign _5033 = _312 & _5032;
    assign _5034 = _5033 & _2654;
    assign _5038 = _5034 ? _1276 : _5036;
    assign _4771 = _379 == _2709;
    assign _5040 = _4771 ? _1276 : _5038;
    assign _4784 = _379 == _2386;
    assign _4782 = _379 == _2708;
    assign _4785 = _4782 | _4784;
    assign _4786 = _4785 | _414;
    assign _5042 = _4786 ? _1276 : _5040;
    assign _309 = _5042;
    always @(posedge _407) begin
        if (_405)
            _2291 <= _1276;
        else
            _2291 <= _309;
    end
    assign _5044 = _2291 | _5043;
    assign _310 = _5044;
    assign _1722 = ~ _324;
    assign _312 = host_pkt1_en;
    assign _1723 = _312 & _1722;
    assign _1724 = _1519 & _1723;
    assign _1725 = _1724 & _310;
    assign _4668 = _1519 & _1517;
    assign _4667 = _1497 | _834;
    assign _4669 = _4667 | _4668;
    assign _4670 = _4669 | _1725;
    assign _4672 = _4670 & _4671;
    assign _5055 = _4672 ? _5054 : g_ph;
    assign _5057 = _2409 ? _1383 : _5055;
    assign _313 = _5057;
    always @(posedge _407) begin
        if (_405)
            g_ph <= _1383;
        else
            g_ph <= _313;
    end
    assign _1629 = g_ph < _1614;
    assign _1559 = _1551[7:7];
    assign _1558 = _1551[6:6];
    assign _1557 = _1551[5:5];
    assign _1556 = _1551[4:4];
    assign _1555 = _1551[3:3];
    assign _1554 = _1551[2:2];
    assign _1553 = _1551[1:1];
    assign _1552 = _1551[0:0];
    always @* begin
        case (_320)
        0:
            _1560 <= _1552;
        1:
            _1560 <= _1553;
        2:
            _1560 <= _1554;
        3:
            _1560 <= _1555;
        4:
            _1560 <= _1556;
        5:
            _1560 <= _1557;
        6:
            _1560 <= _1558;
        default:
            _1560 <= _1559;
        endcase
    end
    always @(posedge _407) begin
        if (_405)
            _1563 <= _1276;
        else
            _1563 <= _1560;
    end
    assign _1564 = _1563 == _1510;
    assign _1583 = ~ g_hoff;
    assign _1584 = _1583 & _1564;
    assign _1632 = _1584 ? _1631 : _1629;
    assign _1623 = _1588[17:0];
    assign _1621 = _1588[18:18];
    assign _1622 = ~ _1621;
    assign _1624 = { _1622,
                     _1623 };
    assign _1619 = _1616[17:0];
    assign _1610 = _316[15:1];
    assign _1611 = { _1276,
                     _1610 };
    always @(posedge _407) begin
        if (_405)
            _1614 <= _1383;
        else
            _1614 <= _1611;
    end
    assign _1616 = { gnd,
                     _1614,
                     _1424 };
    assign _1617 = _1616[18:18];
    assign _1618 = ~ _1617;
    assign _1620 = { _1618,
                     _1619 };
    assign _1625 = _1620 < _1624;
    assign _5058 = _1625 | _1632;
    assign _5059 = _1608 & _5058;
    assign _5064 = _5059 ? _5063 : _5062;
    assign _5066 = _2409 ? _1276 : _5064;
    assign _314 = _5066;
    always @(posedge _407) begin
        if (_405)
            g_hoff <= _1276;
        else
            g_hoff <= _314;
    end
    assign _1566 = g_hoff & _1565;
    assign _1582 = _1566 ? _1581 : _1580;
    assign _1588 = { _1582,
                     _1587,
                     vdd };
    assign _1589 = _1588[18:18];
    assign _1590 = ~ _1589;
    assign _1592 = { _1590,
                     _1591 };
    assign _1544 = _1541[17:0];
    assign _1537 = { _1284,
                     _316 };
    assign _316 = host_lane1_div_int;
    assign _1530 = _316[15:1];
    assign _1531 = { _1276,
                     _1530 };
    assign _1532 = { _1284,
                     _1531 };
    assign _1533 = _1532[16:0];
    assign _1535 = { _1533,
                     _3616 };
    assign _1538 = _1535 - _1537;
    always @(posedge _407) begin
        if (_405)
            _1541 <= _1937;
        else
            _1541 <= _1538;
    end
    assign _1542 = _1541[18:18];
    assign _1543 = ~ _1542;
    assign _1545 = { _1543,
                     _1544 };
    assign _1593 = _1545 < _1592;
    assign _1607 = _1593 & _1606;
    assign _834 = g_mode == _2816;
    assign _1526 = _1497 | _834;
    assign _1525 = _1517 & _1521;
    assign _1527 = _1525 & _1526;
    assign _1608 = _1527 & _1607;
    assign _1626 = _1608 & _1625;
    assign _1628 = _1626 & _1627;
    assign _1654 = _1628 ? _1653 : _1652;
    assign _318 = host_lane1_code;
    assign _1521 = _318 == _1425;
    assign _1522 = ~ _1521;
    assign _1519 = g_mode == _1424;
    assign _1523 = _1519 | _1522;
    assign _1516 = ~ _322;
    always @(posedge _407) begin
        if (_405)
            _1513 <= _1276;
        else
            _1513 <= _1510;
    end
    assign _1506 = _449[7:7];
    assign _1505 = _449[6:6];
    assign _1504 = _449[5:5];
    assign _1503 = _449[4:4];
    assign _1502 = _449[3:3];
    assign _1501 = _449[2:2];
    assign _1500 = _449[1:1];
    assign _1499 = _449[0:0];
    assign _320 = host_lane1_data_pin;
    always @* begin
        case (_320)
        0:
            _1507 <= _1499;
        1:
            _1507 <= _1500;
        2:
            _1507 <= _1501;
        3:
            _1507 <= _1502;
        4:
            _1507 <= _1503;
        5:
            _1507 <= _1504;
        6:
            _1507 <= _1505;
        default:
            _1507 <= _1506;
        endcase
    end
    always @(posedge _407) begin
        if (_405)
            _1510 <= _1276;
        else
            _1510 <= _1507;
    end
    assign _1514 = _1510 ^ _1513;
    assign _1515 = _324 & _1514;
    assign _1517 = _1515 & _1516;
    assign _1524 = _1517 & _1523;
    assign _1657 = _1524 ? _1656 : _1654;
    assign _322 = host_lane1_clk_pin_en;
    assign _1678 = _322 ? _1677 : _1657;
    assign _324 = host_lane1_dir;
    assign _1498 = _1497 & _324;
    assign _1679 = _1498 & _1678;
    assign _5128 = _1679 ? _5127 : _5076;
    assign _1720 = _379 == _2708;
    assign _5130 = _1720 ? _3616 : _5128;
    assign _4836 = _379 == _2707;
    assign _5137 = _4836 ? _5136 : _5130;
    assign _2409 = _379 == _2709;
    assign _5144 = _2409 ? _5143 : _5137;
    assign _2406 = _379 == _2386;
    assign _2407 = _2406 | _414;
    assign _5146 = _2407 ? _3616 : _5144;
    assign _325 = _5146;
    always @(posedge _407) begin
        if (_405)
            g_mode <= _3616;
        else
            g_mode <= _325;
    end
    assign _1497 = g_mode == _1425;
    assign _1726 = _1497 | _1725;
    assign _1728 = _1726 & _1727;
    assign _1737 = _1728 & _1736;
    assign _2648 = _1737 & _2647;
    assign _2654 = _2648 & _2653;
    assign _2658 = _2654 & _2657;
    assign _2639 = ~ _378;
    assign _2640 = _362 & _2639;
    assign _2641 = ~ _2640;
    assign _2642 = _2638 & _2641;
    assign _2659 = _2642 | _2658;
    assign _2624 = _2620 == _1425;
    assign _2622 = _2620 == _1424;
    assign _2625 = _2622 | _2624;
    assign _5147 = f_act_en & _2625;
    assign _5148 = _5147 | _2659;
    assign _326 = _5148;
    assign _5150 = _326 & _5149;
    assign _5153 = _5150 ? _5152 : _4119;
    assign _327 = _5153;
    always @(posedge _407) begin
        if (_405)
            _4119 <= _2827;
        else
            _4119 <= _327;
    end
    always @* begin
        case (_4119)
        0:
            _4321 <= _4134;
        1:
            _4321 <= _4140;
        2:
            _4321 <= _4146;
        3:
            _4321 <= _4152;
        4:
            _4321 <= _4158;
        5:
            _4321 <= _4164;
        6:
            _4321 <= _4170;
        7:
            _4321 <= _4176;
        8:
            _4321 <= _4182;
        9:
            _4321 <= _4188;
        10:
            _4321 <= _4194;
        11:
            _4321 <= _4200;
        12:
            _4321 <= _4206;
        13:
            _4321 <= _4212;
        14:
            _4321 <= _4218;
        15:
            _4321 <= _4224;
        16:
            _4321 <= _4230;
        17:
            _4321 <= _4236;
        18:
            _4321 <= _4242;
        19:
            _4321 <= _4248;
        20:
            _4321 <= _4254;
        21:
            _4321 <= _4260;
        22:
            _4321 <= _4266;
        23:
            _4321 <= _4272;
        24:
            _4321 <= _4278;
        25:
            _4321 <= _4284;
        26:
            _4321 <= _4290;
        27:
            _4321 <= _4296;
        28:
            _4321 <= _4302;
        29:
            _4321 <= _4308;
        30:
            _4321 <= _4314;
        default:
            _4321 <= _4320;
        endcase
    end
    assign _4115 = ~ _378;
    assign _4116 = _362 & _4115;
    assign _4322 = _4116 ? _202 : _4321;
    assign _328 = _2265;
    assign _2635 = ~ _328;
    assign _2633 = ~ _378;
    assign _2634 = _362 & _2633;
    assign _2636 = _2634 ? _2635 : _795;
    assign _4324 = _2636 ? _1431 : _4322;
    assign _2152 = g_byte_0[7:1];
    assign _2153 = { _2150,
                     _2152 };
    assign _2132 = g_byte_0[6:0];
    assign _2151 = { _2132,
                     _2150 };
    assign _2154 = _331 ? _2153 : _2151;
    assign _5158 = _2049 ? _2154 : _5157;
    assign _5159 = _2040 ? _5158 : _5157;
    assign _5160 = _2025 ? _5159 : _5157;
    assign _5161 = _2397 ? _5157 : _5160;
    assign _5154 = g_data_left_0 ? _4325 : g_byte_0;
    assign _5155 = _2024 ? g_byte_0 : _5154;
    assign _5156 = _2082 ? _5155 : g_byte_0;
    assign _5157 = _2074 ? _5156 : g_byte_0;
    assign _5162 = _2016 ? _5161 : _5157;
    assign _329 = _5162;
    always @(posedge _407) begin
        if (_405)
            g_byte_0 <= _1433;
        else
            g_byte_0 <= _329;
    end
    assign _4325 = _2631 ? _4324 : g_byte_0;
    assign _4326 = _4325[0:0];
    assign _4334 = { _4326,
                     _4327,
                     _4328,
                     _4329,
                     _4330,
                     _4331,
                     _4332,
                     _4333 };
    assign _331 = host_lane0_lsb_first;
    assign _4335 = _331 ? _4325 : _4334;
    assign _4336 = _4335[0:0];
    assign _5170 = g_bitpos_0 + _2398;
    assign _5171 = _2049 ? _5170 : _5168;
    assign _5172 = _2040 ? _5171 : _5168;
    assign _5173 = _2025 ? _5172 : _5168;
    assign _5174 = _2397 ? _5168 : _5173;
    assign _5164 = g_bitpos_0 + _2398;
    assign _5165 = g_data_left_0 ? _5164 : g_bitpos_0;
    assign _5166 = _2024 ? g_bitpos_0 : _5165;
    assign _5167 = _2082 ? _5166 : g_bitpos_0;
    assign _5168 = _2074 ? _5167 : g_bitpos_0;
    assign _5175 = _2016 ? _5174 : _5168;
    assign _5177 = _2366 ? _1284 : _5175;
    assign _332 = _5177;
    always @(posedge _407) begin
        if (_405)
            g_bitpos_0 <= _1284;
        else
            g_bitpos_0 <= _332;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4344 <= _4336;
        1:
            _4344 <= _4337;
        2:
            _4344 <= _4338;
        3:
            _4344 <= _4339;
        4:
            _4344 <= _4340;
        5:
            _4344 <= _4341;
        6:
            _4344 <= _4342;
        default:
            _4344 <= _4343;
        endcase
    end
    assign _334 = host_lane0_crc_inv;
    assign _336 = host_lane0_init;
    assign _5230 = g_crc_0[30:0];
    assign _5232 = { _5230,
                     _1276 };
    assign _5223 = g_crc_0[31:31];
    assign _5224 = _2150 ^ _5223;
    assign _5226 = _5224 ? _345 : _2847;
    assign _5220 = g_crc_0[30:0];
    assign _5222 = { _5220,
                     _1276 };
    assign _5227 = _5222 ^ _5226;
    assign _338 = host_lane0_len_pos;
    assign _5216 = g_cnt_0[5:0];
    assign _5217 = _5216 < _338;
    assign _5218 = ~ _5217;
    assign _5211 = g_cnt_0[15:6];
    assign _5213 = _5211 == _1288;
    assign _5214 = ~ _5213;
    assign _340 = host_lane0_crc_resid;
    assign _5210 = ~ _340;
    assign _5215 = _5210 | _5214;
    assign _5219 = _5215 | _5218;
    assign _5228 = _5219 ? _5227 : _5209;
    assign _5229 = _2040 ? _5228 : _5209;
    assign _342 = host_lane0_crc_width;
    assign _5187 = g_left_0 - _4000;
    assign _5188 = _4053 ? _5187 : _5185;
    assign _5189 = _2025 ? _5188 : _5185;
    assign _5190 = _2397 ? _5185 : _5189;
    assign _5181 = g_left_0 - _4000;
    assign _5182 = g_data_left_0 ? g_left_0 : _5181;
    assign _5183 = _2024 ? g_left_0 : _5182;
    assign _5184 = _2082 ? _5183 : g_left_0;
    assign _5185 = _2074 ? _5184 : g_left_0;
    assign _5191 = _2016 ? _5190 : _5185;
    assign _5192 = _5179 ? _342 : _5191;
    assign _5194 = _2366 ? _1407 : _5192;
    assign _343 = _5194;
    always @(posedge _407) begin
        if (_405)
            g_left_0 <= _1407;
        else
            g_left_0 <= _343;
    end
    assign _2080 = g_left_0 == _1407;
    assign _2081 = ~ _2080;
    assign _4051 = ~ g_data_left_0;
    assign _4050 = _2016 & _2025;
    assign _4052 = _4050 & _4051;
    assign _4053 = _4052 & _2081;
    assign _5233 = _4053 ? _5232 : _5229;
    assign _2025 = ~ _2024;
    assign _5234 = _2025 ? _5233 : _5209;
    assign _5235 = _2397 ? _5209 : _5234;
    assign _345 = host_lane0_poly;
    assign _5201 = g_crc_0[31:31];
    assign _5202 = _4346 ^ _5201;
    assign _5204 = _5202 ? _345 : _2847;
    assign _5198 = g_crc_0[30:0];
    assign _5200 = { _5198,
                     _1276 };
    assign _5205 = _5200 ^ _5204;
    assign _5195 = g_crc_0[30:0];
    assign _5197 = { _5195,
                     _1276 };
    assign _5206 = g_data_left_0 ? _5205 : _5197;
    assign _5207 = _2024 ? g_crc_0 : _5206;
    assign _5208 = _2082 ? _5207 : g_crc_0;
    assign _5209 = _2074 ? _5208 : g_crc_0;
    assign _5236 = _2016 ? _5235 : _5209;
    assign _5237 = _2366 ? _336 : _5236;
    assign _5239 = _2364 ? _2847 : _5237;
    assign _346 = _5239;
    always @(posedge _407) begin
        if (_405)
            g_crc_0 <= _2847;
        else
            g_crc_0 <= _346;
    end
    assign _4057 = g_crc_0[31:31];
    assign _4058 = _4057 ^ _334;
    assign _4345 = g_data_left_0 ? _4344 : _4058;
    assign _4346 = _2024 ? _2394 : _4345;
    assign _5240 = _2082 ? _4346 : g_last_0;
    assign _5241 = _2074 ? _5240 : g_last_0;
    assign _5243 = _2016 ? _5242 : _5241;
    assign _5245 = _2366 ? _2664 : _5243;
    assign _347 = _5245;
    always @(posedge _407) begin
        if (_405)
            g_last_0 <= vdd;
        else
            g_last_0 <= _347;
    end
    assign _2393 = ~ g_last_0;
    assign _2390 = _354 == _1424;
    assign _2394 = _2390 ? _2393 : gnd;
    assign _5247 = _372 == _1424;
    assign _5248 = _5247 ? _1850 : g_prev_0;
    assign _5249 = _2016 ? _5248 : g_prev_0;
    assign _5251 = _2366 ? _2664 : _5249;
    assign _348 = _5251;
    always @(posedge _407) begin
        if (_405)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _348;
    end
    assign _2149 = _1850 == g_prev_0;
    assign _5252 = _1945 ? _1850 : _2145;
    assign _5253 = _2016 ? _2145 : _5252;
    assign _349 = _5253;
    always @(posedge _407) begin
        if (_405)
            _2145 <= _1276;
        else
            _2145 <= _349;
    end
    assign _2141 = ~ _1945;
    assign _5255 = _1945 ? _2664 : _2139;
    assign _5257 = _2016 ? _1276 : _5255;
    assign _5259 = _2366 ? _1276 : _5257;
    assign _350 = _5259;
    always @(posedge _407) begin
        if (_405)
            _2139 <= _1276;
        else
            _2139 <= _350;
    end
    assign _2135 = ~ _374;
    assign _2136 = _1861 & _2135;
    assign _2140 = _2136 & _2139;
    assign _2142 = _2140 & _2141;
    assign _2146 = _2142 ? _2145 : _1850;
    assign _2134 = _372 == _1424;
    assign _2150 = _2134 ? _2149 : _2146;
    assign _2395 = _2150 == _2394;
    assign _2396 = ~ _2395;
    assign _2397 = _2024 & _2396;
    assign _5270 = _2397 ? _5265 : _5269;
    assign _5261 = g_cnt_0 + _5579;
    assign _5262 = g_data_left_0 ? _5261 : g_cnt_0;
    assign _5263 = _2024 ? g_cnt_0 : _5262;
    assign _5264 = _2082 ? _5263 : g_cnt_0;
    assign _5265 = _2074 ? _5264 : g_cnt_0;
    assign _5271 = _2016 ? _5270 : _5265;
    assign _5273 = _2366 ? _1383 : _5271;
    assign _351 = _5273;
    always @(posedge _407) begin
        if (_405)
            g_cnt_0 <= _1383;
        else
            g_cnt_0 <= _351;
    end
    assign g_data_left_0 = g_cnt_0 < _2038;
    assign _2075 = _2024 | g_data_left_0;
    assign _2082 = _2075 | _2081;
    assign _5290 = _2082 ? _5289 : g_run_0;
    assign _5291 = _2074 ? _5290 : g_run_0;
    assign _5309 = _2016 ? _5308 : _5291;
    assign _5311 = _2366 ? _1284 : _5309;
    assign _352 = _5311;
    always @(posedge _407) begin
        if (_405)
            g_run_0 <= _1284;
        else
            g_run_0 <= _352;
    end
    assign _2023 = g_run_0 == _188;
    assign _354 = host_lane0_stuff;
    assign _2018 = _354 == _3616;
    assign _2019 = ~ _2018;
    assign _2024 = _2019 & _2023;
    assign _2627 = ~ _2024;
    assign _2628 = _2627 & g_data_left_0;
    assign _2631 = _2628 & _2630;
    assign _2012 = ~ _2006;
    assign _2013 = _2009 & _2012;
    always @(posedge _407) begin
        if (_405)
            _2009 <= _1276;
        else
            _2009 <= _2006;
    end
    assign _2010 = ~ _2009;
    assign _2002 = _449[7:7];
    assign _2001 = _449[6:6];
    assign _2000 = _449[5:5];
    assign _1999 = _449[4:4];
    assign _1998 = _449[3:3];
    assign _1997 = _449[2:2];
    assign _1996 = _449[1:1];
    assign _1995 = _449[0:0];
    assign _356 = host_lane0_clk_pin;
    always @* begin
        case (_356)
        0:
            _2003 <= _1995;
        1:
            _2003 <= _1996;
        2:
            _2003 <= _1997;
        3:
            _2003 <= _1998;
        4:
            _2003 <= _1999;
        5:
            _2003 <= _2000;
        6:
            _2003 <= _2001;
        default:
            _2003 <= _2002;
        endcase
    end
    always @(posedge _407) begin
        if (_405)
            _2006 <= _1276;
        else
            _2006 <= _2003;
    end
    assign _2011 = _2006 & _2010;
    assign _358 = host_lane0_clk_edge;
    assign _2014 = _358 ? _2013 : _2011;
    assign _2070 = g_ph_0 == _1383;
    assign _1970 = _1945 & _1969;
    assign _1971 = _1970 & g_hoff_0;
    assign _2067 = ~ _1971;
    assign _2066 = ~ _1965;
    assign _2068 = _2066 & _2067;
    assign _2071 = _2068 & _2070;
    assign _2072 = _1864 ? vdd : _2071;
    assign _2073 = _374 ? _2014 : _2072;
    assign _2064 = ~ _378;
    assign _2063 = _1837 | _2062;
    assign _2065 = _2063 & _2064;
    assign _2074 = _2065 & _2073;
    assign _2632 = _2074 & _2631;
    assign _2638 = _2632 & _2637;
    assign _5312 = ~ _378;
    assign _5313 = _362 & _5312;
    assign _5314 = _5313 & _2638;
    assign _5318 = _5314 ? _1276 : _5316;
    assign _4995 = _379 == _2398;
    assign _5320 = _4995 ? _1276 : _5318;
    assign _5008 = _379 == _2386;
    assign _5006 = _379 == _2385;
    assign _5009 = _5006 | _5008;
    assign _5010 = _5009 | _414;
    assign _5322 = _5010 ? _1276 : _5320;
    assign _359 = _5322;
    always @(posedge _407) begin
        if (_405)
            _2265 <= _1276;
        else
            _2265 <= _359;
    end
    assign _5324 = _2265 | _5323;
    assign _360 = _5324;
    assign _2059 = ~ _378;
    assign _362 = host_pkt0_en;
    assign _2060 = _362 & _2059;
    assign _2061 = _1859 & _2060;
    assign _2062 = _2061 & _360;
    assign _4374 = _1859 & _1857;
    assign _4373 = _1837 | _820;
    assign _4375 = _4373 | _4374;
    assign _4376 = _4375 | _2062;
    assign _4378 = _4376 & _4377;
    assign _5335 = _4378 ? _5334 : g_ph_0;
    assign _5337 = _2366 ? _1383 : _5335;
    assign _363 = _5337;
    always @(posedge _407) begin
        if (_405)
            g_ph_0 <= _1383;
        else
            g_ph_0 <= _363;
    end
    assign _1966 = g_ph_0 < _1951;
    assign _1896 = _1551[7:7];
    assign _1895 = _1551[6:6];
    assign _1894 = _1551[5:5];
    assign _1893 = _1551[4:4];
    assign _1892 = _1551[3:3];
    assign _1891 = _1551[2:2];
    assign _1890 = _1551[1:1];
    assign _365 = pins_hn;
    always @(posedge _407) begin
        if (_405)
            _1551 <= _1433;
        else
            _1551 <= _365;
    end
    assign _1889 = _1551[0:0];
    always @* begin
        case (_370)
        0:
            _1897 <= _1889;
        1:
            _1897 <= _1890;
        2:
            _1897 <= _1891;
        3:
            _1897 <= _1892;
        4:
            _1897 <= _1893;
        5:
            _1897 <= _1894;
        6:
            _1897 <= _1895;
        default:
            _1897 <= _1896;
        endcase
    end
    always @(posedge _407) begin
        if (_405)
            _1900 <= _1276;
        else
            _1900 <= _1897;
    end
    assign _1901 = _1900 == _1850;
    assign _1920 = ~ g_hoff_0;
    assign _1921 = _1920 & _1901;
    assign _1969 = _1921 ? _1968 : _1966;
    assign _1960 = _1925[17:0];
    assign _1958 = _1925[18:18];
    assign _1959 = ~ _1958;
    assign _1961 = { _1959,
                     _1960 };
    assign _1956 = _1953[17:0];
    assign _1947 = _368[15:1];
    assign _1948 = { _1276,
                     _1947 };
    always @(posedge _407) begin
        if (_405)
            _1951 <= _1383;
        else
            _1951 <= _1948;
    end
    assign _1953 = { gnd,
                     _1951,
                     _1424 };
    assign _1954 = _1953[18:18];
    assign _1955 = ~ _1954;
    assign _1957 = { _1955,
                     _1956 };
    assign _1962 = _1957 < _1961;
    assign _5338 = _1962 | _1969;
    assign _5339 = _1945 & _5338;
    assign _5344 = _5339 ? _5343 : _5342;
    assign _5346 = _2366 ? _1276 : _5344;
    assign _366 = _5346;
    always @(posedge _407) begin
        if (_405)
            g_hoff_0 <= _1276;
        else
            g_hoff_0 <= _366;
    end
    assign _1903 = g_hoff_0 & _1902;
    assign _1919 = _1903 ? _1918 : _1917;
    assign _1925 = { _1919,
                     _1924,
                     vdd };
    assign _1926 = _1925[18:18];
    assign _1927 = ~ _1926;
    assign _1929 = { _1927,
                     _1928 };
    assign _1884 = _1881[17:0];
    assign _1877 = { _1284,
                     _368 };
    assign _368 = host_lane0_div_int;
    assign _1870 = _368[15:1];
    assign _1871 = { _1276,
                     _1870 };
    assign _1872 = { _1284,
                     _1871 };
    assign _1873 = _1872[16:0];
    assign _1875 = { _1873,
                     _3616 };
    assign _1878 = _1875 - _1877;
    always @(posedge _407) begin
        if (_405)
            _1881 <= _1937;
        else
            _1881 <= _1878;
    end
    assign _1882 = _1881[18:18];
    assign _1883 = ~ _1882;
    assign _1885 = { _1883,
                     _1884 };
    assign _1930 = _1885 < _1929;
    assign _1944 = _1930 & _1943;
    assign _820 = g_mode_0 == _2816;
    assign _1866 = _1837 | _820;
    assign _1865 = _1857 & _1861;
    assign _1867 = _1865 & _1866;
    assign _1945 = _1867 & _1944;
    assign _1963 = _1945 & _1962;
    assign _1965 = _1963 & _1964;
    assign _1991 = _1965 ? _1990 : _1989;
    assign _1861 = _372 == _1425;
    assign _1862 = ~ _1861;
    assign _1859 = g_mode_0 == _1424;
    assign _1863 = _1859 | _1862;
    assign _1856 = ~ _374;
    always @(posedge _407) begin
        if (_405)
            _1853 <= _1276;
        else
            _1853 <= _1850;
    end
    assign _1846 = _449[7:7];
    assign _1845 = _449[6:6];
    assign _1844 = _449[5:5];
    assign _1843 = _449[4:4];
    assign _1842 = _449[3:3];
    assign _1841 = _449[2:2];
    assign _1840 = _449[1:1];
    assign _1839 = _449[0:0];
    assign _370 = host_lane0_data_pin;
    always @* begin
        case (_370)
        0:
            _1847 <= _1839;
        1:
            _1847 <= _1840;
        2:
            _1847 <= _1841;
        3:
            _1847 <= _1842;
        4:
            _1847 <= _1843;
        5:
            _1847 <= _1844;
        6:
            _1847 <= _1845;
        default:
            _1847 <= _1846;
        endcase
    end
    always @(posedge _407) begin
        if (_405)
            _1850 <= _1276;
        else
            _1850 <= _1847;
    end
    assign _1854 = _1850 ^ _1853;
    assign _1855 = _378 & _1854;
    assign _1857 = _1855 & _1856;
    assign _1864 = _1857 & _1863;
    assign _1994 = _1864 ? _1993 : _1991;
    assign _2015 = _374 ? _2014 : _1994;
    assign _372 = host_lane0_code;
    assign _2373 = _372 == _1425;
    assign _2374 = ~ _2373;
    assign _374 = host_lane0_clk_pin_en;
    assign _2370 = ~ _374;
    assign _376 = host_lane0_readback;
    assign _378 = host_lane0_dir;
    assign _2367 = ~ _378;
    assign _2368 = _1837 & _2367;
    assign _2369 = _2368 & _376;
    assign _2371 = _2369 & _2370;
    assign _2375 = _2371 & _2374;
    assign _2376 = _2375 & _2015;
    assign _2381 = _2376 & _2380;
    assign _5360 = _2381 ? _3616 : _5358;
    assign _5412 = _2016 ? _5411 : _5360;
    assign _2057 = _379 == _2385;
    assign _5414 = _2057 ? _3616 : _5412;
    assign _5179 = _379 == _2713;
    assign _5421 = _5179 ? _5420 : _5414;
    assign _2366 = _379 == _2398;
    assign _5428 = _2366 ? _5427 : _5421;
    assign _3666 = _921[90:88];
    assign _3665 = _915[90:88];
    assign _3664 = _909[90:88];
    assign _3663 = _445[90:88];
    always @* begin
        case (f_winner)
        0:
            _3667 <= _3663;
        1:
            _3667 <= _3664;
        2:
            _3667 <= _3665;
        default:
            _3667 <= _3666;
        endcase
    end
    assign _3659 = _921[87:87];
    assign _3658 = _915[87:87];
    assign _3657 = _909[87:87];
    assign _3656 = _445[87:87];
    always @* begin
        case (f_winner)
        0:
            _3660 <= _3656;
        1:
            _3660 <= _3657;
        2:
            _3660 <= _3658;
        default:
            _3660 <= _3659;
        endcase
    end
    assign _5347 = ~ _3660;
    assign _5348 = _1400 & _5347;
    assign _5350 = _5348 ? _3667 : _1284;
    assign _379 = _5350;
    assign _2363 = _379 == _2386;
    assign _2364 = _2363 | _414;
    assign _5430 = _2364 ? _3616 : _5428;
    assign _380 = _5430;
    always @(posedge _407) begin
        if (_405)
            g_mode_0 <= _3616;
        else
            g_mode_0 <= _380;
    end
    assign _1837 = g_mode_0 == _1425;
    assign _1838 = _1837 & _378;
    assign _2016 = _1838 & _2015;
    assign _2026 = _2016 & _2025;
    assign _2040 = _2026 & g_data_left_0;
    assign _2049 = _2040 & _2048;
    assign _2055 = _2049 & _2054;
    assign _2100 = _2055 | _2099;
    assign _2453 = _2100 & _2452;
    assign _4098 = _2453 | _2492;
    assign _382 = host_rx_to_tx;
    assign _4099 = _382 & _4098;
    assign _383 = _4099;
    assign _4125 = _383 | _4124;
    assign _4127 = _4125 & _4126;
    assign _5431 = _4127 ^ _5150;
    assign _5437 = _5431 ? _5436 : _384;
    always @(posedge _407) begin
        if (_405)
            _5440 <= _1407;
        else
            _5440 <= _5437;
    end
    assign _384 = _5440;
    assign _795 = _384 == _1407;
    assign _5442 = _795 ? _1431 : _4321;
    assign _2619 = _536[28:27];
    assign _2617 = _921[95:94];
    assign _2616 = _915[95:94];
    assign _2615 = _909[95:94];
    assign _2614 = _445[95:94];
    always @* begin
        case (f_winner)
        0:
            _2618 <= _2614;
        1:
            _2618 <= _2615;
        2:
            _2618 <= _2616;
        default:
            _2618 <= _2617;
        endcase
    end
    assign _2620 = f_entry_now ? _2619 : _2618;
    always @* begin
        case (_2620)
        0:
            _5454 <= _788;
        1:
            _5454 <= _5442;
        2:
            _5454 <= _5451;
        default:
            _5454 <= _5453;
        endcase
    end
    assign _5455 = f_act_en ? _5454 : _788;
    assign _385 = _5455;
    always @(posedge _407) begin
        if (_405)
            _788 <= _1433;
        else
            _788 <= _385;
    end
    assign _789 = _788[0:0];
    assign _5466 = 8'b00001000;
    assign _5465 = 8'b00000111;
    assign _5464 = _783 - _2478;
    assign _5461 = _536[30:29];
    assign _921 = _444[511:400];
    assign _5459 = _921[99:98];
    assign _915 = _444[399:288];
    assign _5458 = _915[99:98];
    assign _5457 = _909[99:98];
    assign _5456 = _445[99:98];
    always @* begin
        case (f_winner)
        0:
            _5460 <= _5456;
        1:
            _5460 <= _5457;
        2:
            _5460 <= _5458;
        default:
            _5460 <= _5459;
        endcase
    end
    assign _5462 = f_entry_now ? _5461 : _5460;
    always @* begin
        case (_5462)
        0:
            _5467 <= _783;
        1:
            _5467 <= _5464;
        2:
            _5467 <= _5465;
        default:
            _5467 <= _5466;
        endcase
    end
    assign _5468 = f_act_en ? _5467 : _783;
    assign _386 = _5468;
    always @(posedge _407) begin
        if (_405)
            _783 <= _1433;
        else
            _783 <= _386;
    end
    assign _785 = _783 == _1433;
    assign _1026 = _909[61:58];
    always @* begin
        case (_1026)
        0:
            _1027 <= vdd;
        1:
            _1027 <= _785;
        2:
            _1027 <= _789;
        3:
            _1027 <= _793;
        4:
            _1027 <= _795;
        5:
            _1027 <= _797;
        6:
            _1027 <= f_flag6;
        7:
            _1027 <= _815;
        8:
            _1027 <= _820;
        9:
            _1027 <= _823;
        10:
            _1027 <= _826;
        11:
            _1027 <= _829;
        12:
            _1027 <= _834;
        13:
            _1027 <= _837;
        14:
            _1027 <= _840;
        default:
            _1027 <= _843;
        endcase
    end
    assign _1029 = _1027 ^ _1028;
    assign _1021 = _909[57:42];
    assign _1023 = _1021 == _1273;
    assign _1012 = _958[57:42];
    assign _1013 = { gnd,
                     _1012 };
    assign _1014 = _1013 + _1001;
    always @(posedge _407) begin
        if (_405)
            _1017 <= _1343;
        else
            _1017 <= _1014;
    end
    assign _1018 = _1017 < _957;
    assign _1019 = ~ _1018;
    assign _1008 = _909[41:26];
    assign _1010 = _1008 == _1383;
    assign _1001 = { _1327,
                     _1000 };
    assign _959 = _958[41:26];
    assign _960 = { gnd,
                    _959 };
    assign _1002 = _960 + _1001;
    always @(posedge _407) begin
        if (_405)
            _1005 <= _1343;
        else
            _1005 <= _1002;
    end
    assign gnd = 1'b0;
    assign _957 = { gnd,
                    _954 };
    assign _1006 = _957 < _1005;
    assign _1007 = ~ _1006;
    assign _1011 = _1007 | _1010;
    assign _1020 = _1011 & _1019;
    assign _5489 = { _1291,
                     _5488 };
    assign _5483 = _486 + _5579;
    assign _5479 = _486 == _1273;
    assign _5480 = ~ _5479;
    assign _5481 = f_tick & _5480;
    assign _5484 = _5481 ? _5483 : _486;
    assign _5476 = f_a_rst[2:2];
    assign _5477 = f_act_en & _5476;
    assign _5490 = _5477 ? _5489 : _5484;
    assign _5492 = _2742 ? _1383 : _5490;
    assign _387 = _5492;
    always @(posedge _407) begin
        if (_405)
            _486 <= _1383;
        else
            _486 <= _387;
    end
    assign _1252 = _1222[0:0];
    assign _1254 = _1252 ? _747 : _1284;
    assign _1249 = _1222[1:1];
    assign _1251 = _1249 ? _721 : _1284;
    assign _1255 = _1251 < _1254;
    assign _1256 = _1255 ? _1254 : _1251;
    assign _1244 = _1222[2:2];
    assign _1246 = _1244 ? _693 : _1284;
    assign _1241 = _1222[3:3];
    assign _1243 = _1241 ? _667 : _1284;
    assign _1247 = _1243 < _1246;
    assign _1248 = _1247 ? _1246 : _1243;
    assign _1257 = _1248 < _1256;
    assign _1258 = _1257 ? _1256 : _1248;
    assign _1234 = _1222[4:4];
    assign _1236 = _1234 ? _637 : _1284;
    assign _1231 = _1222[5:5];
    assign _1233 = _1231 ? _611 : _1284;
    assign _1237 = _1233 < _1236;
    assign _1238 = _1237 ? _1236 : _1233;
    assign _1226 = _1222[6:6];
    assign _1228 = _1226 ? _583 : _1284;
    assign _1221 = _513[511:400];
    assign _1222 = _1221[23:16];
    assign _1223 = _1222[7:7];
    assign _1225 = _1223 ? _557 : _1284;
    assign _1229 = _1225 < _1228;
    assign _1230 = _1229 ? _1228 : _1225;
    assign _1239 = _1230 < _1238;
    assign _1240 = _1239 ? _1238 : _1230;
    assign _1259 = _1240 < _1258;
    assign _1260 = _1259 ? _1258 : _1240;
    always @(posedge _407) begin
        if (_405)
            f_adjage3 <= _1284;
        else
            f_adjage3 <= _1260;
    end
    assign _1130 = _1100[0:0];
    assign _1132 = _1130 ? _747 : _1284;
    assign _1127 = _1100[1:1];
    assign _1129 = _1127 ? _721 : _1284;
    assign _1133 = _1129 < _1132;
    assign _1134 = _1133 ? _1132 : _1129;
    assign _1122 = _1100[2:2];
    assign _1124 = _1122 ? _693 : _1284;
    assign _1119 = _1100[3:3];
    assign _1121 = _1119 ? _667 : _1284;
    assign _1125 = _1121 < _1124;
    assign _1126 = _1125 ? _1124 : _1121;
    assign _1135 = _1126 < _1134;
    assign _1136 = _1135 ? _1134 : _1126;
    assign _1112 = _1100[4:4];
    assign _1114 = _1112 ? _637 : _1284;
    assign _1109 = _1100[5:5];
    assign _1111 = _1109 ? _611 : _1284;
    assign _1115 = _1111 < _1114;
    assign _1116 = _1115 ? _1114 : _1111;
    assign _1104 = _1100[6:6];
    assign _1106 = _1104 ? _583 : _1284;
    assign _1096 = _513[399:288];
    assign _1100 = _1096[23:16];
    assign _1101 = _1100[7:7];
    assign _1103 = _1101 ? _557 : _1284;
    assign _1107 = _1103 < _1106;
    assign _1108 = _1107 ? _1106 : _1103;
    assign _1117 = _1108 < _1116;
    assign _1118 = _1117 ? _1116 : _1108;
    assign _1137 = _1118 < _1136;
    assign _1138 = _1137 ? _1136 : _1118;
    always @(posedge _407) begin
        if (_405)
            f_adjage2 <= _1284;
        else
            f_adjage2 <= _1138;
    end
    assign _992 = _962[0:0];
    assign _994 = _992 ? _747 : _1284;
    assign _989 = _962[1:1];
    assign _991 = _989 ? _721 : _1284;
    assign _995 = _991 < _994;
    assign _996 = _995 ? _994 : _991;
    assign _984 = _962[2:2];
    assign _986 = _984 ? _693 : _1284;
    assign _981 = _962[3:3];
    assign _983 = _981 ? _667 : _1284;
    assign _987 = _983 < _986;
    assign _988 = _987 ? _986 : _983;
    assign _997 = _988 < _996;
    assign _998 = _997 ? _996 : _988;
    assign _974 = _962[4:4];
    assign _976 = _974 ? _637 : _1284;
    assign _971 = _962[5:5];
    assign _973 = _971 ? _611 : _1284;
    assign _977 = _973 < _976;
    assign _978 = _977 ? _976 : _973;
    assign _966 = _962[6:6];
    assign _968 = _966 ? _583 : _1284;
    assign _958 = _513[287:176];
    assign _962 = _958[23:16];
    assign _963 = _962[7:7];
    assign _965 = _963 ? _557 : _1284;
    assign _969 = _965 < _968;
    assign _970 = _969 ? _968 : _965;
    assign _979 = _970 < _978;
    assign _980 = _979 ? _978 : _970;
    assign _999 = _980 < _998;
    assign _1000 = _999 ? _998 : _980;
    always @(posedge _407) begin
        if (_405)
            f_adjage1 <= _1284;
        else
            f_adjage1 <= _1000;
    end
    assign _745 = { _3616,
                    f_tick };
    assign _742 = f_tage0 + _2398;
    assign _5494 = _429 == _1425;
    assign _5496 = _5494 ? _1284 : f_tage0;
    assign _5493 = _429 == _1424;
    assign _5497 = _5493 ? _746 : _5496;
    assign _388 = _5497;
    always @(posedge _407) begin
        if (_405)
            f_tage0 <= _1284;
        else
            f_tage0 <= _388;
    end
    assign _737 = f_tage0 == _2707;
    assign _738 = ~ _737;
    assign _732 = f_changed[0:0];
    assign _739 = _732 & _738;
    assign _740 = _739 & f_tick;
    assign _743 = _740 ? _742 : f_tage0;
    assign _729 = f_changed[0:0];
    assign _730 = ~ _729;
    assign _728 = f_chg_now[0:0];
    assign _731 = _728 & _730;
    assign _746 = _731 ? _745 : _743;
    assign _725 = f_changed_all[0:0];
    assign _726 = f_in_fetch & _725;
    assign _747 = _726 ? _746 : _1284;
    assign _723 = _518[0:0];
    assign _748 = _723 ? _747 : _1284;
    assign _719 = { _3616,
                    f_tick };
    assign _716 = f_tage1 + _2398;
    assign _5499 = _429 == _1425;
    assign _5501 = _5499 ? _1284 : f_tage1;
    assign _5498 = _429 == _1424;
    assign _5502 = _5498 ? _720 : _5501;
    assign _389 = _5502;
    always @(posedge _407) begin
        if (_405)
            f_tage1 <= _1284;
        else
            f_tage1 <= _389;
    end
    assign _711 = f_tage1 == _2707;
    assign _712 = ~ _711;
    assign _706 = f_changed[1:1];
    assign _713 = _706 & _712;
    assign _714 = _713 & f_tick;
    assign _717 = _714 ? _716 : f_tage1;
    assign _703 = f_changed[1:1];
    assign _704 = ~ _703;
    assign _702 = f_chg_now[1:1];
    assign _705 = _702 & _704;
    assign _720 = _705 ? _719 : _717;
    assign _699 = f_changed_all[1:1];
    assign _700 = f_in_fetch & _699;
    assign _721 = _700 ? _720 : _1284;
    assign _697 = _518[1:1];
    assign _722 = _697 ? _721 : _1284;
    assign _749 = _722 < _748;
    assign _750 = _749 ? _748 : _722;
    assign _691 = { _3616,
                    f_tick };
    assign _688 = f_tage2 + _2398;
    assign _5504 = _429 == _1425;
    assign _5506 = _5504 ? _1284 : f_tage2;
    assign _5503 = _429 == _1424;
    assign _5507 = _5503 ? _692 : _5506;
    assign _390 = _5507;
    always @(posedge _407) begin
        if (_405)
            f_tage2 <= _1284;
        else
            f_tage2 <= _390;
    end
    assign _683 = f_tage2 == _2707;
    assign _684 = ~ _683;
    assign _678 = f_changed[2:2];
    assign _685 = _678 & _684;
    assign _686 = _685 & f_tick;
    assign _689 = _686 ? _688 : f_tage2;
    assign _675 = f_changed[2:2];
    assign _676 = ~ _675;
    assign _674 = f_chg_now[2:2];
    assign _677 = _674 & _676;
    assign _692 = _677 ? _691 : _689;
    assign _671 = f_changed_all[2:2];
    assign _672 = f_in_fetch & _671;
    assign _693 = _672 ? _692 : _1284;
    assign _669 = _518[2:2];
    assign _694 = _669 ? _693 : _1284;
    assign _665 = { _3616,
                    f_tick };
    assign _662 = f_tage3 + _2398;
    assign _5509 = _429 == _1425;
    assign _5511 = _5509 ? _1284 : f_tage3;
    assign _5508 = _429 == _1424;
    assign _5512 = _5508 ? _666 : _5511;
    assign _391 = _5512;
    always @(posedge _407) begin
        if (_405)
            f_tage3 <= _1284;
        else
            f_tage3 <= _391;
    end
    assign _657 = f_tage3 == _2707;
    assign _658 = ~ _657;
    assign _652 = f_changed[3:3];
    assign _659 = _652 & _658;
    assign _660 = _659 & f_tick;
    assign _663 = _660 ? _662 : f_tage3;
    assign _649 = f_changed[3:3];
    assign _650 = ~ _649;
    assign _648 = f_chg_now[3:3];
    assign _651 = _648 & _650;
    assign _666 = _651 ? _665 : _663;
    assign _645 = f_changed_all[3:3];
    assign _646 = f_in_fetch & _645;
    assign _667 = _646 ? _666 : _1284;
    assign _643 = _518[3:3];
    assign _668 = _643 ? _667 : _1284;
    assign _695 = _668 < _694;
    assign _696 = _695 ? _694 : _668;
    assign _751 = _696 < _750;
    assign _752 = _751 ? _750 : _696;
    assign _635 = { _3616,
                    f_tick };
    assign _632 = f_tage4 + _2398;
    assign _5514 = _429 == _1425;
    assign _5516 = _5514 ? _1284 : f_tage4;
    assign _5513 = _429 == _1424;
    assign _5517 = _5513 ? _636 : _5516;
    assign _392 = _5517;
    always @(posedge _407) begin
        if (_405)
            f_tage4 <= _1284;
        else
            f_tage4 <= _392;
    end
    assign _627 = f_tage4 == _2707;
    assign _628 = ~ _627;
    assign _622 = f_changed[4:4];
    assign _629 = _622 & _628;
    assign _630 = _629 & f_tick;
    assign _633 = _630 ? _632 : f_tage4;
    assign _619 = f_changed[4:4];
    assign _620 = ~ _619;
    assign _618 = f_chg_now[4:4];
    assign _621 = _618 & _620;
    assign _636 = _621 ? _635 : _633;
    assign _615 = f_changed_all[4:4];
    assign _616 = f_in_fetch & _615;
    assign _637 = _616 ? _636 : _1284;
    assign _613 = _518[4:4];
    assign _638 = _613 ? _637 : _1284;
    assign _609 = { _3616,
                    f_tick };
    assign _606 = f_tage5 + _2398;
    assign _5519 = _429 == _1425;
    assign _5521 = _5519 ? _1284 : f_tage5;
    assign _5518 = _429 == _1424;
    assign _5522 = _5518 ? _610 : _5521;
    assign _393 = _5522;
    always @(posedge _407) begin
        if (_405)
            f_tage5 <= _1284;
        else
            f_tage5 <= _393;
    end
    assign _601 = f_tage5 == _2707;
    assign _602 = ~ _601;
    assign _596 = f_changed[5:5];
    assign _603 = _596 & _602;
    assign _604 = _603 & f_tick;
    assign _607 = _604 ? _606 : f_tage5;
    assign _593 = f_changed[5:5];
    assign _594 = ~ _593;
    assign _592 = f_chg_now[5:5];
    assign _595 = _592 & _594;
    assign _610 = _595 ? _609 : _607;
    assign _589 = f_changed_all[5:5];
    assign _590 = f_in_fetch & _589;
    assign _611 = _590 ? _610 : _1284;
    assign _587 = _518[5:5];
    assign _612 = _587 ? _611 : _1284;
    assign _639 = _612 < _638;
    assign _640 = _639 ? _638 : _612;
    assign _581 = { _3616,
                    f_tick };
    assign _578 = f_tage6 + _2398;
    assign _5524 = _429 == _1425;
    assign _5526 = _5524 ? _1284 : f_tage6;
    assign _5523 = _429 == _1424;
    assign _5527 = _5523 ? _582 : _5526;
    assign _394 = _5527;
    always @(posedge _407) begin
        if (_405)
            f_tage6 <= _1284;
        else
            f_tage6 <= _394;
    end
    assign _573 = f_tage6 == _2707;
    assign _574 = ~ _573;
    assign _568 = f_changed[6:6];
    assign _575 = _568 & _574;
    assign _576 = _575 & f_tick;
    assign _579 = _576 ? _578 : f_tage6;
    assign _565 = f_changed[6:6];
    assign _566 = ~ _565;
    assign _564 = f_chg_now[6:6];
    assign _567 = _564 & _566;
    assign _582 = _567 ? _581 : _579;
    assign _561 = f_changed_all[6:6];
    assign _562 = f_in_fetch & _561;
    assign _583 = _562 ? _582 : _1284;
    assign _559 = _518[6:6];
    assign _584 = _559 ? _583 : _1284;
    assign _555 = { _3616,
                    f_tick };
    assign _552 = f_tage7 + _2398;
    assign _5529 = _429 == _1425;
    assign _5531 = _5529 ? _1284 : f_tage7;
    assign _5528 = _429 == _1424;
    assign _5532 = _5528 ? _556 : _5531;
    assign _395 = _5532;
    always @(posedge _407) begin
        if (_405)
            f_tage7 <= _1284;
        else
            f_tage7 <= _395;
    end
    assign _533 = f_tage7 == _2707;
    assign _534 = ~ _533;
    assign _528 = f_changed[7:7];
    assign _535 = _528 & _534;
    assign _550 = _535 & f_tick;
    assign _553 = _550 ? _552 : f_tage7;
    assign _525 = f_changed[7:7];
    assign _526 = ~ _525;
    assign _524 = f_chg_now[7:7];
    assign _527 = _524 & _526;
    assign _556 = _527 ? _555 : _553;
    assign _521 = f_changed_all[7:7];
    assign _522 = f_in_fetch & _521;
    assign _557 = _522 ? _556 : _1284;
    assign _5535 = f_beat == _2398;
    assign _5536 = _5535 ? _400 : _443;
    assign _5533 = _429 == _1424;
    assign _5537 = _5533 ? _5536 : _443;
    assign _396 = _5537;
    always @(posedge _407) begin
        if (_405)
            _443 <= _433;
        else
            _443 <= _396;
    end
    assign _510 = f_beat == _2398;
    assign _511 = f_in_fetch & _510;
    assign _512 = _511 ? _400 : _443;
    assign _5540 = f_beat == _2385;
    assign _5541 = _5540 ? _400 : _440;
    assign _5538 = _429 == _1424;
    assign _5542 = _5538 ? _5541 : _440;
    assign _397 = _5542;
    always @(posedge _407) begin
        if (_405)
            _440 <= _433;
        else
            _440 <= _397;
    end
    assign _506 = f_beat == _2385;
    assign _507 = f_in_fetch & _506;
    assign _508 = _507 ? _400 : _440;
    assign _5545 = f_beat == _2713;
    assign _5546 = _5545 ? _400 : _437;
    assign _5543 = _429 == _1424;
    assign _5547 = _5543 ? _5546 : _437;
    assign _398 = _5547;
    always @(posedge _407) begin
        if (_405)
            _437 <= _433;
        else
            _437 <= _398;
    end
    assign _502 = f_beat == _2713;
    assign _503 = f_in_fetch & _502;
    assign _504 = _503 ? _400 : _437;
    assign _400 = ram_rec_rdata;
    assign _498 = f_beat == _2386;
    assign _499 = f_in_fetch & _498;
    assign _500 = _499 ? _400 : _434;
    assign _513 = { _500,
                    _504,
                    _508,
                    _512 };
    assign _514 = _513[175:64];
    assign _518 = _514[23:16];
    assign _519 = _518[7:7];
    assign _558 = _519 ? _557 : _1284;
    assign _585 = _558 < _584;
    assign _586 = _585 ? _584 : _558;
    assign _641 = _586 < _640;
    assign _642 = _641 ? _640 : _586;
    assign _753 = _642 < _752;
    assign _754 = _753 ? _752 : _642;
    always @(posedge _407) begin
        if (_405)
            f_adjage0 <= _1284;
        else
            f_adjage0 <= _754;
    end
    always @* begin
        case (f_winner)
        0:
            _5486 <= f_adjage0;
        1:
            _5486 <= f_adjage1;
        2:
            _5486 <= f_adjage2;
        default:
            _5486 <= f_adjage3;
        endcase
    end
    assign _5488 = f_entry_now ? _1284 : _5486;
    assign _5562 = { _1291,
                     _5488 };
    assign _5559 = _483 + _5579;
    assign _5555 = _483 == _1273;
    assign _5556 = ~ _5555;
    assign _547 = 9'b111111111;
    assign _548 = _540 == _547;
    assign _545 = 6'b111111;
    assign _544 = _540[5:0];
    assign _546 = _544 == _545;
    assign _539 = 9'b000000000;
    assign _5548 = 9'b000000001;
    assign _5549 = _540 + _5548;
    assign _5551 = _2742 ? _539 : _5549;
    assign _401 = _5551;
    always @(posedge _407) begin
        if (_405)
            _540 <= _539;
        else
            _540 <= _401;
    end
    assign _541 = _540[2:0];
    assign _543 = _541 == _2707;
    assign _537 = _536[63:62];
    always @* begin
        case (_537)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _543;
        2:
            f_tick <= _546;
        default:
            f_tick <= _548;
        endcase
    end
    assign _5557 = f_tick & _5556;
    assign _5560 = _5557 ? _5559 : _483;
    assign _5552 = f_a_rst[1:1];
    assign _5553 = f_act_en & _5552;
    assign _5563 = _5553 ? _5562 : _5560;
    assign _5565 = _2742 ? _1383 : _5563;
    assign _402 = _5565;
    always @(posedge _407) begin
        if (_405)
            _483 <= _1383;
        else
            _483 <= _402;
    end
    assign _953 = _909[25:24];
    always @* begin
        case (_953)
        0:
            _954 <= f_clk0;
        1:
            _954 <= _483;
        2:
            _954 <= _486;
        default:
            _954 <= _486;
        endcase
    end
    assign _956 = _954 == _1273;
    assign _1024 = _956 ? _1023 : _1020;
    always @(posedge _407) begin
        if (_405)
            _468 <= _1433;
        else
            _468 <= _452;
    end
    assign f_chg_now = _452 ^ _468;
    assign _5567 = _429 == _1425;
    assign _5569 = _5567 ? _1433 : f_changed;
    assign _5566 = _429 == _1424;
    assign _5570 = _5566 ? f_changed_all : _5569;
    assign _5572 = _2742 ? _1433 : _5570;
    assign _403 = _5572;
    always @(posedge _407) begin
        if (_405)
            f_changed <= _1433;
        else
            f_changed <= _403;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _947 = f_changed_all & f_chgmask1;
    assign _949 = _947 == _1433;
    assign _950 = ~ _949;
    assign f_chgmask1 = _909[23:16];
    assign _946 = f_chgmask1 == _1433;
    assign _951 = _946 | _950;
    assign _940 = _909[7:0];
    assign _938 = _909[15:8];
    assign vdd = 1'b1;
    assign _405 = clear;
    assign _407 = clock;
    assign _409 = pins_in;
    always @(posedge _407) begin
        if (_405)
            _449 <= _1433;
        else
            _449 <= _409;
    end
    always @(posedge _407) begin
        if (_405)
            _452 <= _1433;
        else
            _452 <= _449;
    end
    assign _939 = _452 ^ _938;
    assign _941 = _939 & _940;
    assign _943 = _941 == _1433;
    assign _909 = _444[287:176];
    assign f_valid1 = _909[111:111];
    assign _944 = f_valid1 & _943;
    assign _952 = _944 & _951;
    assign _1025 = _952 & _1024;
    assign _1030 = _1025 & _1029;
    assign _1069 = _1030 & _1068;
    assign _1070 = f_in_eval & _1069;
    assign _1074 = _1070 & _1073;
    assign f_fire1 = _1074 & _936;
    assign _1218 = f_fire1 ? _1424 : _1216;
    assign f_winner = f_fire0 ? _3616 : _1218;
    always @* begin
        case (f_winner)
        0:
            _5473 <= _5469;
        1:
            _5473 <= _5470;
        2:
            _5473 <= _5471;
        default:
            _5473 <= _5472;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5474 : _5473;
    assign _5573 = f_a_rst[0:0];
    assign _2526 = f_beat == _2386;
    assign f_in_fetch = _429 == _1424;
    assign f_entry_now = f_in_fetch & _2526;
    assign f_act_en = f_entry_now | _1400;
    assign _5574 = f_act_en & _5573;
    assign _5584 = _5574 ? _5583 : _5581;
    assign _5586 = _2742 ? _1383 : _5584;
    assign _410 = _5586;
    always @(posedge _407) begin
        if (_405)
            f_clk0 <= _1383;
        else
            f_clk0 <= _410;
    end
    assign _2796 = _536[33:32];
    always @* begin
        case (_2796)
        0:
            _2797 <= f_clk0;
        1:
            _2797 <= _483;
        2:
            _2797 <= _486;
        default:
            _2797 <= _486;
        endcase
    end
    assign _2795 = _536[49:34];
    assign _2798 = _2795 < _2797;
    assign _536 = _444[63:0];
    assign _2793 = _536[31:31];
    assign _2791 = ~ _1400;
    assign _2792 = f_in_eval & _2791;
    assign _2794 = _2792 & _2793;
    assign _2799 = _2794 & _2798;
    assign _2804 = _2799 & _2803;
    assign _2812 = _2804 | f_unexp_now;
    assign f_viol_now = _2812 | f_amb_now;
    assign _5592 = f_viol_now ? _5591 : f_beat;
    assign _5595 = _1400 ? _5594 : _5592;
    assign _5588 = _429 == _1425;
    assign _5596 = _5588 ? _5595 : f_beat;
    assign _5587 = _429 == _1424;
    assign _5599 = _5587 ? _5598 : _5596;
    assign _5601 = _2742 ? _1284 : _5599;
    assign _411 = _5601;
    always @(posedge _407) begin
        if (_405)
            f_beat <= _1284;
        else
            f_beat <= _411;
    end
    assign _5604 = f_beat == _2386;
    assign _5605 = _5604 ? _400 : _434;
    assign _5602 = _429 == _1424;
    assign _5606 = _5602 ? _5605 : _434;
    assign _412 = _5606;
    always @(posedge _407) begin
        if (_405)
            _434 <= _433;
        else
            _434 <= _412;
    end
    assign _444 = { _434,
                    _437,
                    _440,
                    _443 };
    assign _445 = _444[175:64];
    assign f_valid0 = _445[111:111];
    assign _459 = f_valid0 & _458;
    assign _476 = _459 & _475;
    assign _779 = _476 & _778;
    assign _847 = _779 & _846;
    assign _894 = _847 & _893;
    assign f_in_eval = _429 == _1425;
    assign _895 = f_in_eval & _894;
    assign _904 = _895 & _903;
    assign f_fire0 = _904 & _936;
    assign _1304 = f_fire0 | f_fire1;
    assign _1305 = _1304 | f_fire2;
    assign _1400 = _1305 | f_fire3;
    assign _5625 = _1400 ? _5624 : _5622;
    assign _5610 = _429 == _2816;
    assign _5612 = _5610 ? _3616 : _429;
    assign _5608 = _429 == _1425;
    assign _5626 = _5608 ? _5625 : _5612;
    assign _5607 = _429 == _1424;
    assign _5629 = _5607 ? _5628 : _5626;
    assign _414 = host_stop;
    assign _5631 = _414 ? _3616 : _5629;
    assign _5633 = _2742 ? _1424 : _5631;
    assign _415 = _5633;
    always @(posedge _407) begin
        if (_405)
            _429 <= _3616;
        else
            _429 <= _415;
    end
    assign _1458 = _429 == _3616;
    assign _417 = host_verify;
    assign _3773 = _417 & _1458;
    assign _3775 = _3773 & _3774;
    assign _5635 = _3775 ? _2664 : f_sweeping;
    assign _5645 = f_sweeping ? _5644 : _5635;
    assign _418 = _5645;
    always @(posedge _407) begin
        if (_405)
            f_sweeping <= _1276;
        else
            f_sweeping <= _418;
    end
    assign _5658 = f_sweeping ? _5657 : _5651;
    assign _419 = _5658;
    always @(posedge _407) begin
        if (_405)
            f_image_valid <= _1276;
        else
            f_image_valid <= _419;
    end
    assign _421 = host_start;
    assign _2741 = _421 & f_image_valid;
    assign _2742 = _2741 & _2692;
    assign _5682 = _2742 ? _1433 : _5680;
    assign _422 = _5682;
    always @(posedge _407) begin
        if (_405)
            f_pout <= _1433;
        else
            f_pout <= _422;
    end
    assign _3698 = f_pout[7:7];
    assign _424 = host_pin_src;
    assign _3694 = _424[23:21];
    always @* begin
        case (_3694)
        0:
            _3705 <= _3698;
        1:
            _3705 <= f_lane0_out;
        2:
            _3705 <= _3699;
        3:
            _3705 <= _3700;
        4:
            _3705 <= _3702;
        5:
            _3705 <= f_lane1_out;
        6:
            _3705 <= _3703;
        default:
            _3705 <= _3704;
        endcase
    end
    assign _3769 = { _3705,
                     _3714,
                     _3723,
                     _3732,
                     _3741,
                     _3750,
                     _3759,
                     _3768 };
    assign _5684 = _3769 & _5683;
    assign pins_out = _5684;
    assign pins_oe = _3772;
    assign st_running = _3629;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1408;
    assign st_accepting = _3628;
    assign st_taken = _3626;
    assign st_taken_edge = _3623;
    assign st_viol = _3620;
    assign st_viol_kind = _3617;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2455;
    assign st_tx_empty = _795;
    assign st_rx_data = _3612;
    assign st_rx_empty = _3403;
    assign st_vlog_data = _3401;
    assign st_vlog_empty = _2840;
    assign st_cov_rdata = _2848;
    assign st_irq = _2844;
    assign st_halted_viol = _2777;
    assign st_rx_overflow = _2770;
    assign st_vlog_overflow = _2752;
    assign st_cov_overrun = _2745;
    assign st_host_err = _2726;
    assign st_host_err_cause = _2731;
    assign st_lane_active = _2671;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2663;
    assign st_drops = _2613;
    assign st_lane_status = _2450;
    assign st_pkt_busy = _256;
    assign st_pkt_rdata = _2340;
    assign st_pkt_cnt = _2334;
    assign st_spec_locs = _1481;
    assign ram_rec_addr = _2333;
    assign ram_rec_re = _2316;
    assign ram_rec_we = _2250;
    assign ram_rec_wdata = _2249;
    assign ram_cov_addr = _1477;
    assign ram_cov_re = _1472;
    assign ram_cov_we = _1469;
    assign ram_cov_wdata = _1456;

endmodule
