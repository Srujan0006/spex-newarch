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
    output [6:0] st_spec_locs;
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1479;
    wire _1476;
    wire _1477;
    wire [11:0] _1478;
    wire _1480;
    wire [11:0] _1481;
    wire [11:0] _1482;
    wire [11:0] _1468;
    wire [11:0] _1320;
    wire [11:0] _1317;
    wire [12:0] _1314;
    wire [9:0] _1311;
    wire [12:0] _1312;
    wire [12:0] _1313;
    wire [2:0] _1307;
    reg [2:0] _1287;
    wire [2:0] _1;
    reg [2:0] _1308;
    wire [12:0] _1309;
    wire [12:0] _1294;
    wire [12:0] _1293;
    wire [15:0] _1288;
    wire _1292;
    wire [12:0] _1295;
    wire [12:0] _2;
    reg [12:0] _1304;
    wire _1310;
    wire [12:0] _1315;
    wire [12:0] _1301;
    wire _1316;
    wire [11:0] _1319;
    wire _1299;
    wire [15:0] _1296;
    wire _1297;
    wire _3;
    reg _1300;
    wire [11:0] _1321;
    wire [11:0] _4;
    reg [11:0] _1469;
    wire [11:0] _1324;
    reg [1:0] _1290;
    reg [15:0] _1291;
    wire [15:0] _1322;
    wire _1323;
    wire [11:0] _1326;
    wire [11:0] _5;
    reg [11:0] _1466;
    wire _1470;
    wire _1471;
    wire [11:0] _1472;
    wire [11:0] _1463;
    wire _1473;
    wire [11:0] _1474;
    wire [7:0] _1461;
    wire _1462;
    wire [11:0] _1475;
    wire [7:0] _1459;
    wire [7:0] _1458;
    wire [1:0] _1453;
    wire [1:0] _1452;
    wire _1441;
    wire _1433;
    wire _1442;
    wire _6;
    reg _1451;
    wire [1:0] _1454;
    wire [6:0] _1448;
    wire [8:0] _1455;
    wire [7:0] _1446;
    wire [8:0] _1447;
    wire [8:0] _1456;
    wire _1457;
    wire [7:0] _1460;
    wire [31:0] _1483;
    wire [31:0] _8;
    wire [31:0] _1484;
    wire _1497;
    wire _1495;
    wire _1490;
    wire _1488;
    wire _1487;
    wire _1489;
    wire _1491;
    wire f_host_cov_we;
    wire _1499;
    wire _1498;
    wire _1500;
    wire [7:0] _12;
    reg [7:0] _1504;
    wire [7:0] _14;
    wire [7:0] _1501;
    wire [7:0] _1505;
    wire [127:0] _17;
    wire [7:0] _2232;
    wire [3:0] _2230;
    wire [3:0] _2229;
    wire _2231;
    wire [7:0] _2233;
    wire [7:0] _2227;
    wire [3:0] _2225;
    wire [3:0] _2224;
    wire _2226;
    wire [7:0] _2228;
    wire [7:0] _2222;
    wire [3:0] _2220;
    wire [3:0] _2219;
    wire _2221;
    wire [7:0] _2223;
    wire [7:0] _2217;
    wire [3:0] _2215;
    wire [3:0] _2214;
    wire _2216;
    wire [7:0] _2218;
    wire [7:0] _2212;
    wire [3:0] _2210;
    wire [3:0] _2209;
    wire _2211;
    wire [7:0] _2213;
    wire [7:0] _2207;
    wire [3:0] _2205;
    wire [3:0] _2204;
    wire _2206;
    wire [7:0] _2208;
    wire [7:0] _2202;
    wire [3:0] _2200;
    wire [3:0] _2199;
    wire _2201;
    wire [7:0] _2203;
    wire [7:0] _2197;
    wire [3:0] _2195;
    wire [3:0] _2194;
    wire _2196;
    wire [7:0] _2198;
    wire [7:0] _2192;
    wire [3:0] _2190;
    wire [3:0] _2189;
    wire _2191;
    wire [7:0] _2193;
    wire [7:0] _2187;
    wire [3:0] _2185;
    wire [3:0] _2184;
    wire _2186;
    wire [7:0] _2188;
    wire [7:0] _2182;
    wire [3:0] _2180;
    wire [3:0] _2179;
    wire _2181;
    wire [7:0] _2183;
    wire [7:0] _2177;
    wire [3:0] _2175;
    wire [3:0] _2174;
    wire _2176;
    wire [7:0] _2178;
    wire [7:0] _2172;
    wire [3:0] _2170;
    wire [3:0] _2169;
    wire _2171;
    wire [7:0] _2173;
    wire [7:0] _2167;
    wire [3:0] _2165;
    wire [3:0] _2164;
    wire _2166;
    wire [7:0] _2168;
    wire [7:0] _2162;
    wire [3:0] _2160;
    wire [3:0] _2159;
    wire _2161;
    wire [7:0] _2163;
    wire [7:0] _19;
    wire [7:0] _1523;
    wire [7:0] _20;
    reg [7:0] _1522;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1842;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2142;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2157;
    wire [7:0] _2156;
    wire [3:0] _2154;
    wire [3:0] _2153;
    wire _2155;
    wire [7:0] _2158;
    wire [127:0] _2234;
    wire [127:0] _2235;
    wire _2236;
    wire _2290;
    wire _2301;
    wire _2237;
    wire _2302;
    wire [1:0] _2317;
    wire [7:0] _2318;
    wire [7:0] _2315;
    wire [7:0] _29;
    wire [7:0] _2310;
    wire [7:0] _2311;
    wire [7:0] _2316;
    wire [7:0] _2319;
    wire [23:0] _2320;
    wire [7:0] _2347;
    wire [7:0] _33;
    reg [7:0] _2326;
    wire [2:0] _2402;
    wire [2:0] _2403;
    wire [2:0] _2372;
    wire [2:0] _2371;
    wire [2:0] _2373;
    wire [2:0] _2374;
    wire [2:0] _2404;
    wire [2:0] _2406;
    wire [2:0] _2408;
    wire [2:0] _36;
    reg [2:0] _2370;
    wire [7:0] _2471;
    wire [2:0] _2464;
    wire [2:0] _2434;
    wire [2:0] _2435;
    wire [2:0] _2465;
    wire [2:0] _2467;
    wire [2:0] _2469;
    wire [2:0] _37;
    reg [2:0] _2431;
    wire [7:0] _2470;
    wire [15:0] _2472;
    wire [7:0] _2500;
    wire [7:0] _2501;
    wire _2497;
    wire _2498;
    wire _2489;
    wire _2486;
    wire _2487;
    wire _2483;
    wire _2480;
    wire _2481;
    wire _2482;
    wire _2484;
    wire _2488;
    wire _2490;
    wire _2479;
    wire _2491;
    wire _2492;
    wire _2499;
    wire [7:0] _2502;
    wire [7:0] _2504;
    wire [7:0] _39;
    reg [7:0] _2495;
    wire [7:0] _2540;
    wire _2536;
    wire _2537;
    wire _2528;
    wire _2525;
    wire _2526;
    wire _2522;
    wire _2519;
    wire _2520;
    wire _2521;
    wire _2523;
    wire _2527;
    wire _2529;
    wire _2478;
    wire _2517;
    wire _2518;
    wire _2530;
    wire _2531;
    wire _2538;
    wire [7:0] _2541;
    wire [7:0] _2543;
    wire [7:0] _40;
    reg [7:0] _2534;
    wire [7:0] _2600;
    wire _2596;
    wire _2597;
    wire _2590;
    wire _2591;
    wire _2598;
    wire [7:0] _2601;
    wire [7:0] _2603;
    wire [7:0] _41;
    reg [7:0] _2594;
    wire [7:0] _2615;
    wire _2611;
    wire _2612;
    wire _2613;
    wire [7:0] _2616;
    wire [7:0] _2618;
    wire [7:0] _42;
    reg [7:0] _2609;
    wire [7:0] _2631;
    wire _2627;
    wire _2628;
    wire _2629;
    wire [7:0] _2632;
    wire _44;
    wire [7:0] _2634;
    wire [7:0] _45;
    reg [7:0] _2625;
    wire [39:0] _2635;
    wire _2686;
    wire _2648;
    wire _2682;
    wire _2687;
    wire _2689;
    wire _47;
    reg _2685;
    wire [1:0] _2693;
    wire [2:0] _2754;
    wire [2:0] _2756;
    wire [2:0] _52;
    reg [2:0] _2753;
    wire _2749;
    wire [2:0] _2739;
    wire [2:0] _2735;
    wire [2:0] _2736;
    wire [2:0] _2740;
    wire [2:0] _2731;
    wire [2:0] _2730;
    wire [2:0] _2732;
    wire [2:0] _2729;
    wire [2:0] _2733;
    wire [2:0] _2741;
    wire _2724;
    wire _2720;
    wire _2721;
    wire _2722;
    wire _2723;
    wire _2725;
    wire _2726;
    wire _2715;
    wire _2716;
    wire _2717;
    wire _2707;
    wire _2708;
    wire [1:0] _55;
    wire _2705;
    wire _2706;
    wire _2709;
    wire _2718;
    wire _56;
    reg _1445;
    wire _2701;
    wire _2700;
    wire _2702;
    wire _2698;
    wire _58;
    wire _60;
    wire _2697;
    wire _2699;
    wire _2703;
    wire _2695;
    wire _2694;
    wire _2696;
    wire _2704;
    wire _2719;
    wire _2727;
    wire [2:0] _2742;
    wire _2744;
    wire _2745;
    wire _2750;
    wire _2758;
    wire _62;
    wire _2760;
    wire _63;
    reg _2748;
    wire [7:0] _65;
    reg [7:0] _1440;
    wire [7:0] _1437;
    wire _2620;
    wire _2621;
    wire _2761;
    wire _2762;
    wire _66;
    reg _1432;
    wire _68;
    wire _1429;
    wire _2619;
    wire _2622;
    wire _2769;
    wire _2771;
    wire _69;
    reg _2767;
    wire _2606;
    wire _2776;
    wire _2778;
    wire _71;
    reg _2774;
    wire _2779;
    wire f_pkt_drop1;
    wire _73;
    wire _2781;
    wire f_pkt_drop0;
    wire _74;
    wire _2788;
    wire _2786;
    wire _2588;
    wire _2581;
    wire _2589;
    wire _2515;
    wire _2511;
    wire _2516;
    wire _2783;
    wire _75;
    wire _2784;
    wire _2785;
    wire _2787;
    wire _2789;
    wire _2794;
    wire _2796;
    wire _76;
    reg _2792;
    wire _2800;
    wire _2801;
    wire _2806;
    wire _80;
    wire _2808;
    wire _2810;
    wire _81;
    reg _2804;
    wire _2839;
    wire _2841;
    wire _2837;
    wire _2843;
    wire _2844;
    wire _2845;
    wire _2812;
    wire _2846;
    wire _2848;
    wire _82;
    reg _2799;
    wire _2863;
    wire [4:0] _84;
    wire [5:0] _2856;
    wire _2857;
    wire _2858;
    wire _86;
    wire _2859;
    wire [4:0] _2851;
    wire [4:0] _2849;
    wire [4:0] _88;
    wire _2850;
    wire [4:0] _2852;
    wire [5:0] _2853;
    wire _2854;
    wire _2855;
    wire _2860;
    wire _2864;
    wire _2865;
    wire _2866;
    wire [31:0] _91;
    wire [31:0] _2869;
    wire _2867;
    wire _2868;
    wire [31:0] _2870;
    wire _3420;
    wire _3421;
    wire [47:0] _3418;
    reg [47:0] _3422;
    wire _3414;
    wire _3415;
    reg [47:0] _3416;
    wire _3408;
    wire _3409;
    reg [47:0] _3410;
    wire _3402;
    wire _3403;
    reg [47:0] _3404;
    wire _3396;
    wire _3397;
    reg [47:0] _3398;
    wire _3390;
    wire _3391;
    reg [47:0] _3392;
    wire _3384;
    wire _3385;
    reg [47:0] _3386;
    wire [2:0] _2877;
    wire [2:0] _2878;
    wire [2:0] _94;
    reg [2:0] _2875;
    wire _3378;
    wire _3379;
    wire [2:0] _3345;
    wire [28:0] _2886;
    wire [28:0] _2885;
    wire [28:0] _2888;
    wire [28:0] _2889;
    wire [2:0] _2882;
    wire _2884;
    wire [28:0] _2890;
    wire [28:0] _95;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3343;
    wire [2:0] _2908;
    wire _2904;
    wire _2905;
    wire _2902;
    wire _2906;
    wire [2:0] _2909;
    wire _2899;
    wire _2900;
    wire _2897;
    wire _2896;
    wire _2898;
    wire _2901;
    wire [2:0] _2911;
    wire _2892;
    wire [2:0] _2912;
    wire [2:0] _96;
    reg [2:0] _2895;
    wire _3334;
    wire [2:0] _3336;
    wire [2:0] _2929;
    wire _2925;
    wire _2926;
    wire _2923;
    wire _2927;
    wire [2:0] _2930;
    wire _2920;
    wire _2921;
    wire _2918;
    wire _2917;
    wire _2919;
    wire _2922;
    wire [2:0] _2932;
    wire _2913;
    wire [2:0] _2933;
    wire [2:0] _97;
    reg [2:0] _2916;
    wire _3331;
    wire [2:0] _3333;
    wire [2:0] _3337;
    wire [2:0] _2950;
    wire _2946;
    wire _2947;
    wire _2944;
    wire _2948;
    wire [2:0] _2951;
    wire _2941;
    wire _2942;
    wire _2939;
    wire _2938;
    wire _2940;
    wire _2943;
    wire [2:0] _2953;
    wire _2934;
    wire [2:0] _2954;
    wire [2:0] _98;
    reg [2:0] _2937;
    wire _3327;
    wire [2:0] _3329;
    wire [2:0] _2971;
    wire _2967;
    wire _2968;
    wire _2965;
    wire _2969;
    wire [2:0] _2972;
    wire _2962;
    wire _2963;
    wire _2960;
    wire _2959;
    wire _2961;
    wire _2964;
    wire [2:0] _2974;
    wire _2955;
    wire [2:0] _2975;
    wire [2:0] _99;
    reg [2:0] _2958;
    wire _3324;
    wire [2:0] _3326;
    wire [2:0] _3330;
    wire [2:0] _3338;
    wire [2:0] _2992;
    wire _2988;
    wire _2989;
    wire _2986;
    wire _2990;
    wire [2:0] _2993;
    wire _2983;
    wire _2984;
    wire _2981;
    wire _2980;
    wire _2982;
    wire _2985;
    wire [2:0] _2995;
    wire _2976;
    wire [2:0] _2996;
    wire [2:0] _100;
    reg [2:0] _2979;
    wire _3319;
    wire [2:0] _3321;
    wire [2:0] _3013;
    wire _3009;
    wire _3010;
    wire _3007;
    wire _3011;
    wire [2:0] _3014;
    wire _3004;
    wire _3005;
    wire _3002;
    wire _3001;
    wire _3003;
    wire _3006;
    wire [2:0] _3016;
    wire _2997;
    wire [2:0] _3017;
    wire [2:0] _101;
    reg [2:0] _3000;
    wire _3316;
    wire [2:0] _3318;
    wire [2:0] _3322;
    wire [2:0] _3034;
    wire _3030;
    wire _3031;
    wire _3028;
    wire _3032;
    wire [2:0] _3035;
    wire _3025;
    wire _3026;
    wire _3023;
    wire _3022;
    wire _3024;
    wire _3027;
    wire [2:0] _3037;
    wire _3018;
    wire [2:0] _3038;
    wire [2:0] _102;
    reg [2:0] _3021;
    wire _3312;
    wire [2:0] _3314;
    wire [2:0] _3055;
    wire _3051;
    wire _3052;
    wire _3049;
    wire _3053;
    wire [2:0] _3056;
    wire _3046;
    wire _3047;
    wire _3044;
    wire _3043;
    wire _3045;
    wire _3048;
    wire [2:0] _3058;
    wire _3039;
    wire [2:0] _3059;
    wire [2:0] _103;
    reg [2:0] _3042;
    wire _3309;
    wire [2:0] _3311;
    wire [2:0] _3315;
    wire [2:0] _3323;
    wire [2:0] _3339;
    wire _3304;
    wire _3303;
    wire _3305;
    wire _3301;
    wire _3300;
    wire _3302;
    wire _3306;
    wire _3297;
    wire _3296;
    wire _3298;
    wire _3294;
    wire _3293;
    wire _3295;
    wire _3299;
    wire _3307;
    wire [2:0] _3340;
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
    wire [2:0] _104;
    reg [2:0] _3064;
    wire _3282;
    wire _3281;
    wire _3283;
    wire [2:0] _3285;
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
    wire [2:0] _105;
    reg [2:0] _3086;
    wire _3277;
    wire _3276;
    wire _3278;
    wire [2:0] _3280;
    wire _3286;
    wire [2:0] _3287;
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
    wire [2:0] _106;
    reg [2:0] _3108;
    wire _3270;
    wire _3269;
    wire _3271;
    wire [2:0] _3273;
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
    wire [2:0] _107;
    reg [2:0] _3130;
    wire _3265;
    wire _3264;
    wire _3266;
    wire [2:0] _3268;
    wire _3274;
    wire [2:0] _3275;
    wire _3288;
    wire [2:0] _3289;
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
    wire [2:0] _108;
    reg [2:0] _3152;
    wire _3256;
    wire _3255;
    wire _3257;
    wire [2:0] _3259;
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
    wire [2:0] _109;
    reg [2:0] _3174;
    wire _3251;
    wire _3250;
    wire _3252;
    wire [2:0] _3254;
    wire _3260;
    wire [2:0] _3261;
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
    wire [2:0] _110;
    reg [2:0] _3196;
    wire _3244;
    wire _3243;
    wire _3245;
    wire [2:0] _3247;
    wire [2:0] _3231;
    wire _3227;
    wire _3228;
    wire _3225;
    wire _3229;
    wire [2:0] _3232;
    wire _3222;
    wire _3223;
    wire _3221;
    wire _3224;
    wire [2:0] _3234;
    wire _3215;
    wire [2:0] _3220;
    wire _3214;
    wire [2:0] _3235;
    wire [2:0] _111;
    reg [2:0] _3218;
    wire _3239;
    wire _3238;
    wire _3240;
    wire [2:0] _3242;
    wire _3248;
    wire [2:0] _3249;
    wire _3262;
    wire [2:0] _3263;
    wire _3290;
    wire [2:0] _3291;
    wire [2:0] _3292;
    wire [2:0] _3341;
    wire [2:0] _3236;
    wire _3342;
    wire [28:0] _3344;
    wire [31:0] _3346;
    wire [47:0] _3350;
    reg [47:0] _3353;
    wire [47:0] _112;
    reg [47:0] _3380;
    wire [2:0] _3373;
    wire [3:0] _3363;
    wire [3:0] _3361;
    wire [3:0] _3364;
    wire _2605;
    wire _2871;
    reg _3356;
    wire _113;
    wire _2872;
    wire _3359;
    wire [3:0] _3365;
    reg [3:0] _3368;
    wire [3:0] _114;
    wire _2862;
    wire _3357;
    wire _116;
    wire _3358;
    wire [2:0] _3374;
    wire [2:0] _117;
    reg [2:0] _3371;
    reg [47:0] _3423;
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
    wire [4:0] _3582;
    wire _3583;
    wire _3584;
    reg [7:0] _3585;
    wire [4:0] _3576;
    wire _3577;
    wire _3578;
    reg [7:0] _3579;
    wire [4:0] _3570;
    wire _3571;
    wire _3572;
    reg [7:0] _3573;
    wire [4:0] _3564;
    wire _3565;
    wire _3566;
    reg [7:0] _3567;
    wire [4:0] _3558;
    wire _3559;
    wire _3560;
    reg [7:0] _3561;
    wire [4:0] _3552;
    wire _3553;
    wire _3554;
    reg [7:0] _3555;
    wire [4:0] _3546;
    wire _3547;
    wire _3548;
    reg [7:0] _3549;
    wire [4:0] _3540;
    wire _3541;
    wire _3542;
    reg [7:0] _3543;
    wire [4:0] _3534;
    wire _3535;
    wire _3536;
    reg [7:0] _3537;
    wire [4:0] _3528;
    wire _3529;
    wire _3530;
    reg [7:0] _3531;
    wire [4:0] _3522;
    wire _3523;
    wire _3524;
    reg [7:0] _3525;
    wire [4:0] _3516;
    wire _3517;
    wire _3518;
    reg [7:0] _3519;
    wire [4:0] _3510;
    wire _3511;
    wire _3512;
    reg [7:0] _3513;
    wire [4:0] _3504;
    wire _3505;
    wire _3506;
    reg [7:0] _3507;
    wire [4:0] _3498;
    wire _3499;
    wire _3500;
    reg [7:0] _3501;
    wire [4:0] _3492;
    wire _3493;
    wire _3494;
    reg [7:0] _3495;
    wire [4:0] _3486;
    wire _3487;
    wire _3488;
    reg [7:0] _3489;
    wire [4:0] _3480;
    wire _3481;
    wire _3482;
    reg [7:0] _3483;
    wire [4:0] _3474;
    wire _3475;
    wire _3476;
    reg [7:0] _3477;
    wire [4:0] _3468;
    wire _3469;
    wire _3470;
    reg [7:0] _3471;
    wire [4:0] _3462;
    wire _3463;
    wire _3464;
    reg [7:0] _3465;
    wire [4:0] _3456;
    wire _3457;
    wire _3458;
    reg [7:0] _3459;
    wire _3451;
    wire _3452;
    reg [7:0] _3453;
    wire [4:0] _3432;
    wire [4:0] _3433;
    wire [4:0] _120;
    reg [4:0] _3430;
    wire _3445;
    wire _3446;
    reg [7:0] _3447;
    wire [4:0] _3440;
    wire [4:0] _3441;
    wire [4:0] _121;
    reg [4:0] _3438;
    reg [7:0] _3634;
    wire [31:0] _3635;
    wire [31:0] _3636;
    wire [31:0] _125;
    reg [31:0] ts_reg;
    wire [1:0] _3638;
    wire [1:0] _3347;
    wire [1:0] _3349;
    reg [1:0] _3639;
    reg _3642;
    reg [1:0] _3645;
    reg _3648;
    wire _3649;
    wire _3650;
    wire _3651;
    wire [7:0] _3792;
    wire [7:0] _3793;
    wire [7:0] _3673;
    wire [7:0] _3671;
    wire [7:0] _3670;
    wire [7:0] _3669;
    wire [7:0] _3668;
    reg [7:0] _3672;
    wire [7:0] _3674;
    wire [7:0] _3675;
    wire [7:0] _3666;
    wire [7:0] _3667;
    wire [7:0] _3676;
    wire [7:0] _3710;
    wire [7:0] _3711;
    wire [7:0] _3713;
    wire [7:0] _3715;
    wire [7:0] _135;
    reg [7:0] f_poe;
    wire [7:0] _3794;
    wire [7:0] _138;
    wire [7:0] _5728;
    wire _3789;
    wire _3788;
    wire _3786;
    wire _3787;
    wire _3785;
    wire _3784;
    wire _3783;
    wire [2:0] _3782;
    reg _3790;
    wire _3780;
    wire _3779;
    wire _3777;
    wire _3778;
    wire _3776;
    wire _3775;
    wire _3774;
    wire [2:0] _3773;
    reg _3781;
    wire _3771;
    wire _3770;
    wire _3768;
    wire _3769;
    wire _3767;
    wire _3766;
    wire _3765;
    wire [2:0] _3764;
    reg _3772;
    wire _3762;
    wire _3761;
    wire _3759;
    wire _3760;
    wire _3758;
    wire _3757;
    wire _3756;
    wire [2:0] _3755;
    reg _3763;
    wire _3753;
    wire _3752;
    wire _3750;
    wire _3751;
    wire _3749;
    wire _3748;
    wire _3747;
    wire [2:0] _3746;
    reg _3754;
    wire _3744;
    wire _3743;
    wire _3741;
    wire _3742;
    wire _3740;
    wire _3739;
    wire _3738;
    wire [2:0] _3737;
    reg _3745;
    wire _3735;
    wire _3734;
    wire _3732;
    wire _3733;
    wire _3731;
    wire _3730;
    wire _3729;
    wire [2:0] _3728;
    reg _3736;
    wire _3726;
    wire _3725;
    wire _3723;
    wire _3724;
    wire _3722;
    wire _3721;
    wire [2:0] _5720;
    wire _5717;
    wire [1:0] _5718;
    wire [3:0] _5719;
    wire [6:0] _5721;
    wire [7:0] _5722;
    wire [7:0] _5723;
    wire _3707;
    wire _3706;
    wire _3705;
    wire _3703;
    wire _3704;
    wire _3701;
    wire _3702;
    wire _3698;
    wire _3699;
    wire _3700;
    wire _3695;
    wire _3696;
    wire _3697;
    wire _3692;
    wire _3691;
    wire _3693;
    wire _3690;
    wire _3694;
    wire [7:0] _3708;
    wire _3677;
    wire _3683;
    wire [7:0] _3709;
    wire [7:0] _5715;
    wire [7:0] _5711;
    wire [7:0] _5709;
    wire [7:0] _5708;
    wire [7:0] _5707;
    wire [7:0] _5706;
    reg [7:0] _5710;
    wire [7:0] _5712;
    wire [7:0] _5713;
    wire [7:0] _3664;
    wire [7:0] _3662;
    wire [7:0] _3661;
    wire [7:0] _3660;
    wire [7:0] _3659;
    reg [7:0] _3663;
    wire [7:0] _3665;
    wire [7:0] _5704;
    wire [7:0] _5705;
    wire [7:0] _5714;
    wire [7:0] _5716;
    wire [7:0] _5724;
    wire _3653;
    wire _3654;
    wire _3655;
    wire [7:0] _5725;
    wire [6:0] _2712;
    wire _2713;
    wire [6:0] _2710;
    wire _2711;
    wire _2714;
    wire [31:0] _140;
    wire [31:0] _5697;
    wire [31:0] _3906;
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
    wire [30:0] _3864;
    wire [31:0] _3865;
    wire [31:0] _3867;
    wire [30:0] _3861;
    wire [31:0] _3862;
    wire [30:0] _3854;
    wire [31:0] _3855;
    wire [31:0] _3857;
    wire [30:0] _3851;
    wire [31:0] _3852;
    wire [30:0] _3844;
    wire [31:0] _3845;
    wire [31:0] _3847;
    wire [30:0] _3841;
    wire [31:0] _3842;
    wire [30:0] _3834;
    wire [31:0] _3835;
    wire [31:0] _3837;
    wire [30:0] _3831;
    wire [31:0] _3832;
    wire [7:0] _3825;
    wire [7:0] _3824;
    wire [7:0] _3823;
    wire [7:0] _3822;
    wire [7:0] _3821;
    wire [7:0] _3820;
    wire [7:0] _3819;
    wire [7:0] _3818;
    wire [7:0] _3817;
    wire [7:0] _3816;
    wire [7:0] _3815;
    wire [7:0] _3814;
    wire [7:0] _3813;
    wire [7:0] _3812;
    wire [7:0] _3811;
    wire [7:0] _3810;
    wire [12:0] _3807;
    wire [12:0] _3808;
    wire [3:0] _3809;
    reg [7:0] _3826;
    wire [23:0] _3806;
    wire [31:0] _3827;
    wire _3804;
    wire _3805;
    wire [31:0] _3909;
    wire [31:0] _3802;
    wire [31:0] _3910;
    wire [31:0] _141;
    reg [31:0] _3800;
    wire [31:0] _3828;
    wire _3829;
    wire [31:0] _3838;
    wire _3839;
    wire [31:0] _3848;
    wire _3849;
    wire [31:0] _3858;
    wire _3859;
    wire [31:0] _3868;
    wire _3869;
    wire [31:0] _3878;
    wire _3879;
    wire [31:0] _3888;
    wire _3889;
    wire [31:0] _3898;
    wire _3899;
    wire [31:0] _3908;
    wire [31:0] _5698;
    wire f_sw_match;
    wire _5700;
    wire _5702;
    wire _5691;
    wire _5692;
    wire _5694;
    wire _5696;
    wire [12:0] _3914;
    wire [12:0] _3912;
    wire [12:0] _3915;
    wire [12:0] _142;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5687;
    wire _144;
    wire _5681;
    wire _5682;
    wire _5683;
    wire _5684;
    wire _5689;
    wire _3796;
    wire [1:0] _5673;
    wire [1:0] _5669;
    wire [1:0] _2838;
    wire _5660;
    wire [1:0] _5662;
    wire _5659;
    wire [1:0] _5664;
    wire _5658;
    wire [1:0] _5666;
    wire [1:0] _5667;
    wire [7:0] _1423;
    wire _1425;
    wire _1416;
    wire [15:0] _1411;
    wire _1412;
    wire _1413;
    wire _1410;
    wire _1414;
    wire _1417;
    wire [3:0] _1407;
    wire _1409;
    wire _1418;
    wire _1405;
    wire _1401;
    wire _1402;
    wire _1399;
    wire _1403;
    wire _1406;
    wire _1397;
    wire [15:0] _1392;
    wire _1393;
    wire _1390;
    wire _1394;
    wire _1388;
    wire _1395;
    wire _1398;
    wire [1:0] _1387;
    reg _1419;
    wire _1386;
    wire _1420;
    wire _1379;
    wire _1378;
    wire _1380;
    wire _1381;
    wire _1382;
    wire [3:0] _1376;
    reg _1383;
    wire _1384;
    wire [15:0] _1371;
    wire _1373;
    wire [16:0] _1366;
    wire [15:0] _1362;
    wire [16:0] _1363;
    wire [16:0] _1364;
    reg [16:0] _1367;
    wire _1368;
    wire _1369;
    wire [15:0] _1358;
    wire _1360;
    wire [13:0] _1350;
    wire [16:0] _1351;
    wire [15:0] _1348;
    wire [16:0] _1349;
    wire [16:0] _1352;
    reg [16:0] _1355;
    wire [16:0] _1347;
    wire _1356;
    wire _1357;
    wire _1361;
    wire _1370;
    wire [1:0] _1289;
    reg [15:0] _1344;
    wire _1346;
    wire _1374;
    wire [7:0] _1338;
    wire _1340;
    wire _1341;
    wire _1337;
    wire _1342;
    wire [7:0] _1331;
    wire [7:0] _1329;
    wire [7:0] _1330;
    wire [7:0] _1332;
    wire _1334;
    wire _1335;
    wire _1343;
    wire _1375;
    wire _1385;
    wire _1421;
    wire _1422;
    wire _1426;
    wire f_fire3;
    wire [7:0] _914;
    wire _916;
    wire _902;
    wire _898;
    wire _899;
    wire _896;
    wire _900;
    wire _903;
    wire [3:0] _893;
    wire _895;
    wire _904;
    wire _888;
    wire _884;
    wire _885;
    wire _882;
    wire _886;
    wire _889;
    wire _880;
    wire [15:0] _875;
    wire _876;
    wire _870;
    wire _877;
    wire _868;
    wire _878;
    wire _881;
    wire [1:0] _867;
    reg _905;
    wire _866;
    wire _906;
    wire _788;
    wire _787;
    wire _789;
    wire _793;
    wire _794;
    wire [3:0] _785;
    reg _858;
    wire _859;
    wire [15:0] _780;
    wire _782;
    wire [15:0] _771;
    wire [16:0] _772;
    wire [16:0] _773;
    reg [16:0] _776;
    wire _777;
    wire _778;
    wire [15:0] _767;
    wire _769;
    wire [16:0] _760;
    wire [15:0] _520;
    wire [16:0] _521;
    wire [16:0] _761;
    reg [16:0] _764;
    wire [16:0] _496;
    wire _765;
    wire _766;
    wire _770;
    wire _779;
    wire [1:0] _482;
    reg [15:0] _492;
    wire _494;
    wire _783;
    wire [7:0] _476;
    wire _478;
    wire _479;
    wire _467;
    wire _480;
    wire [7:0] _460;
    wire [7:0] _458;
    wire [7:0] _459;
    wire [7:0] _461;
    wire _463;
    wire [127:0] _438;
    wire [2:0] _5643;
    wire [5:0] _1435;
    wire [5:0] _146;
    wire [5:0] _3932;
    wire [5:0] _148;
    wire [5:0] _3919;
    wire [5:0] _149;
    reg [5:0] _3918;
    wire _3922;
    wire [5:0] _3923;
    wire [5:0] _3924;
    wire [5:0] _3933;
    wire _3920;
    wire [5:0] _3934;
    wire [5:0] _3935;
    wire [5:0] _150;
    reg [5:0] _1436;
    wire [5:0] _3928;
    wire [5:0] _3927;
    wire [5:0] _3926;
    wire [5:0] _3925;
    reg [5:0] _3929;
    wire _3930;
    wire _3931;
    wire [2:0] _5639;
    wire _5634;
    wire [2:0] _5636;
    wire [7:0] _2829;
    wire _2831;
    wire _2832;
    wire _2827;
    wire _2828;
    wire f_unexp_now;
    wire _3939;
    wire _3940;
    wire _3942;
    wire _3943;
    wire _3938;
    wire _3936;
    wire _3944;
    wire _151;
    reg _2824;
    wire _2825;
    wire [15:0] _5628;
    wire [15:0] _5624;
    wire [15:0] _5625;
    wire _5621;
    wire _5622;
    wire _5623;
    wire [15:0] _5626;
    wire [2:0] _5519;
    wire [2:0] _5517;
    wire [2:0] _5516;
    wire [2:0] _5515;
    wire [2:0] _5514;
    wire [7:0] _1232;
    wire _1234;
    wire _1225;
    wire _1221;
    wire _1222;
    wire _1219;
    wire _1223;
    wire _1226;
    wire [3:0] _1216;
    wire _1218;
    wire _1227;
    wire _1214;
    wire _1210;
    wire _1211;
    wire _1208;
    wire _1212;
    wire _1215;
    wire _1206;
    wire [15:0] _1201;
    wire _1202;
    wire _1196;
    wire _1203;
    wire _1194;
    wire _1204;
    wire _1207;
    wire [1:0] _1193;
    reg _1228;
    wire _1192;
    wire _1229;
    wire _1185;
    wire _1184;
    wire _1186;
    wire _1187;
    wire _1188;
    wire [3:0] _1182;
    reg _1189;
    wire _1190;
    wire [15:0] _1177;
    wire _1179;
    wire [15:0] _1168;
    wire [16:0] _1169;
    wire [16:0] _1170;
    reg [16:0] _1173;
    wire _1174;
    wire _1175;
    wire [15:0] _1164;
    wire _1166;
    wire [16:0] _1157;
    wire [15:0] _1115;
    wire [16:0] _1116;
    wire [16:0] _1158;
    reg [16:0] _1161;
    wire [16:0] _1113;
    wire _1162;
    wire _1163;
    wire _1167;
    wire _1176;
    wire [1:0] _1109;
    reg [15:0] _1110;
    wire _1112;
    wire _1180;
    wire [7:0] _1103;
    wire _1105;
    wire _1106;
    wire _1102;
    wire _1107;
    wire [7:0] _1096;
    wire [7:0] _1094;
    wire [7:0] _1095;
    wire [7:0] _1097;
    wire _1099;
    wire _1100;
    wire _1108;
    wire _1181;
    wire _1191;
    wire _1230;
    wire _1231;
    wire _1235;
    wire f_fire2;
    wire [1:0] _1239;
    wire [1:0] f_policy;
    wire _948;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _938;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _932;
    wire [7:0] _926;
    wire [7:0] f_chgmask0;
    wire [7:0] _920;
    wire [7:0] f_watch;
    wire [7:0] _921;
    wire [7:0] _927;
    wire [7:0] _933;
    wire [7:0] f_relevant;
    wire [7:0] _940;
    wire _942;
    wire _943;
    wire f_amb_now;
    wire _945;
    wire _949;
    wire [7:0] _912;
    wire [7:0] _3949;
    wire [7:0] _3950;
    wire _3946;
    wire [7:0] _3948;
    wire _3945;
    wire [7:0] _3951;
    wire [7:0] _3953;
    wire [7:0] _152;
    reg [7:0] _911;
    wire [7:0] f_multi_eff;
    wire [7:0] _1089;
    wire _1091;
    wire _1082;
    wire _1078;
    wire _1079;
    wire _1076;
    wire _1080;
    wire _1083;
    wire [15:0] _891;
    wire _3958;
    wire _3957;
    wire _3959;
    wire _3956;
    wire _3960;
    wire _3955;
    wire _3961;
    wire [14:0] _3954;
    wire [15:0] _3962;
    wire [15:0] _153;
    reg [15:0] _892;
    wire [3:0] _1073;
    wire _1075;
    wire _1084;
    wire _1071;
    wire _1067;
    wire _1068;
    wire _1065;
    wire _1069;
    wire _1072;
    wire _1063;
    wire [15:0] _1058;
    wire _1059;
    wire _1053;
    wire _1060;
    wire _1051;
    wire _1061;
    wire _1064;
    wire [1:0] _1050;
    reg _1085;
    wire [1:0] _155;
    wire [1:0] _3963;
    wire [1:0] _156;
    reg [1:0] _863;
    wire _865;
    wire _1049;
    wire _1086;
    wire _3967;
    wire _3965;
    wire _3968;
    wire _3970;
    wire _3972;
    wire _157;
    reg _857;
    wire [15:0] _3979;
    wire [15:0] _3980;
    wire _3982;
    wire _3973;
    wire _3983;
    wire _3985;
    wire _3986;
    wire _3987;
    wire _3988;
    wire _3990;
    wire _3992;
    wire _158;
    reg _854;
    wire [15:0] _160;
    wire [15:0] _162;
    wire [15:0] _4030;
    wire [15:0] _4031;
    wire [15:0] _4032;
    wire _4034;
    wire _4005;
    wire _4006;
    wire _4008;
    wire _4009;
    wire _4010;
    wire _4011;
    wire _4013;
    wire _163;
    reg g_crc_bad;
    wire _4007;
    wire _4024;
    wire [5:0] _4022;
    wire _4023;
    wire _4025;
    wire _4026;
    wire _4027;
    wire _4028;
    wire _4029;
    wire _4017;
    wire _4015;
    wire _4014;
    wire _4016;
    wire _4018;
    wire _164;
    reg g_resid_chk;
    wire _4035;
    wire _4037;
    wire _4039;
    wire _165;
    reg _851;
    wire _4043;
    wire _4041;
    wire _4044;
    wire _4046;
    wire _4048;
    wire _166;
    reg _843;
    wire [15:0] _4055;
    wire [15:0] _4056;
    wire _4058;
    wire _4049;
    wire _4059;
    wire _4061;
    wire _4062;
    wire _4063;
    wire _4064;
    wire _4066;
    wire _4068;
    wire _167;
    reg _840;
    wire [15:0] _169;
    wire [15:0] _171;
    wire [15:0] _4106;
    wire [15:0] _4107;
    wire [15:0] _4108;
    wire _4110;
    wire _4081;
    wire _4082;
    wire _4084;
    wire _4085;
    wire _4086;
    wire _4087;
    wire _4089;
    wire _172;
    reg g_crc_bad_0;
    wire _4083;
    wire _4100;
    wire _4099;
    wire _4101;
    wire _4102;
    wire _4103;
    wire _4104;
    wire _4105;
    wire _4093;
    wire _4091;
    wire _4090;
    wire _4092;
    wire _4094;
    wire _173;
    reg g_resid_chk_0;
    wire _4111;
    wire _4113;
    wire _4115;
    wire _174;
    reg _837;
    wire [7:0] _176;
    wire [6:0] _828;
    wire [6:0] _827;
    wire _829;
    wire _825;
    wire _823;
    wire _821;
    wire _819;
    wire _817;
    wire _815;
    wire _813;
    wire _812;
    wire _814;
    wire _816;
    wire _818;
    wire _820;
    wire _822;
    wire _824;
    wire f_flag6;
    wire [5:0] _810;
    wire [5:0] _4128;
    wire [5:0] _4126;
    wire [5:0] _4129;
    wire _3425;
    wire _3434;
    wire _178;
    wire _3435;
    wire _3426;
    wire _4122;
    wire _4118;
    wire _4116;
    wire _4117;
    wire _4119;
    wire _4123;
    wire f_rx_push;
    wire _3427;
    wire _4124;
    wire [5:0] _4130;
    reg [5:0] _4133;
    wire [5:0] _180;
    wire _811;
    wire _807;
    wire [6:0] _4353;
    wire [7:0] _4354;
    wire _4351;
    wire _4350;
    wire _4349;
    wire _4348;
    wire _4347;
    wire _4346;
    wire _4345;
    wire _4344;
    wire [7:0] _4352;
    wire [7:0] _4343;
    reg [7:0] _4355;
    wire [7:0] _4356;
    wire [7:0] _181;
    reg [7:0] _802;
    wire _803;
    wire [7:0] _4367;
    wire [7:0] _4366;
    wire [7:0] _4365;
    wire [1:0] _4362;
    wire [1:0] _4360;
    wire [1:0] _4359;
    wire [1:0] _4358;
    wire [1:0] _4357;
    reg [1:0] _4361;
    wire [1:0] _4363;
    reg [7:0] _4368;
    wire [7:0] _4369;
    wire [7:0] _182;
    reg [7:0] _797;
    wire _799;
    wire f_tx_head_mark;
    wire [5:0] _5498;
    wire [5:0] _5496;
    wire [5:0] _5499;
    wire _2477;
    wire _4145;
    wire _4142;
    wire _184;
    wire _4143;
    wire _2473;
    wire _2474;
    wire _2108;
    wire [2:0] _2102;
    wire _2097;
    wire g_tx_bit;
    wire _2098;
    wire _2099;
    wire _2100;
    wire [2:0] _2103;
    wire _2105;
    wire _2106;
    wire _2071;
    wire _2107;
    wire _2109;
    reg _2112;
    wire _2064;
    wire [5:0] _2055;
    wire _2056;
    wire _2057;
    wire [9:0] _2051;
    wire _2053;
    wire _2054;
    wire _2058;
    wire _5485;
    wire _5486;
    wire _5487;
    wire [1:0] _5490;
    wire _5478;
    wire _5479;
    wire _5480;
    wire _5481;
    wire [1:0] _5483;
    wire [2:0] _5464;
    wire [2:0] _5461;
    wire _5457;
    wire _5455;
    wire _5456;
    wire _5458;
    wire [2:0] _5462;
    wire _5453;
    wire [2:0] _5465;
    wire _5466;
    wire [2:0] _5447;
    wire _5443;
    wire _5441;
    wire _5442;
    wire _5444;
    wire [2:0] _5448;
    wire _5439;
    wire [2:0] _5450;
    wire _5451;
    wire _5467;
    wire _5468;
    wire _5469;
    wire _5435;
    wire _5433;
    wire _5436;
    wire [15:0] _5428;
    wire _5429;
    wire _5426;
    wire _5430;
    wire _5424;
    wire _5425;
    wire _5431;
    wire _5437;
    wire _5470;
    wire [1:0] _5472;
    wire [1:0] _5474;
    wire [1:0] _5420;
    wire _5414;
    wire [1:0] _5416;
    wire [1:0] _5418;
    wire [1:0] _5421;
    wire _4400;
    wire _4401;
    wire _185;
    reg _4372;
    wire _4413;
    wire _4411;
    wire _4412;
    reg _4414;
    wire _4415;
    wire _4416;
    wire _4408;
    wire _4405;
    wire _4402;
    wire _4403;
    wire _4406;
    wire _4407;
    wire _4409;
    wire _4417;
    wire _4419;
    wire _4421;
    wire _4423;
    wire _4425;
    wire _186;
    reg f_lane0_out;
    wire _2365;
    wire _2366;
    wire _2003;
    wire _2000;
    wire [13:0] _1991;
    wire [15:0] _1992;
    wire [14:0] _1988;
    wire [15:0] _1989;
    wire [15:0] _1993;
    wire [14:0] _1985;
    wire [15:0] _1986;
    wire _1983;
    wire [15:0] _1994;
    reg [15:0] _1997;
    wire _1998;
    wire _1982;
    wire _1999;
    wire _1974;
    wire [17:0] _1951;
    wire [18:0] _1947;
    wire [18:0] _1945;
    reg [18:0] _1948;
    wire _1949;
    wire _1950;
    wire [18:0] _1952;
    wire [17:0] _1943;
    wire _1941;
    wire _1942;
    wire [18:0] _1944;
    wire _1953;
    wire [17:0] _1938;
    wire _1933;
    wire _1932;
    wire _1934;
    wire [16:0] _1928;
    wire _1921;
    wire [1:0] _1922;
    wire [3:0] _1923;
    wire [7:0] _1924;
    wire [15:0] _1925;
    wire [16:0] _1926;
    wire [16:0] _1919;
    wire [16:0] _1927;
    wire _1912;
    wire _5406;
    wire _5403;
    wire _5404;
    wire _5405;
    wire _1977;
    wire _1978;
    wire [15:0] _1918;
    wire [15:0] _5389;
    wire [15:0] _5390;
    wire [15:0] _5391;
    wire [15:0] _5393;
    wire [15:0] _5395;
    wire _4457;
    wire [16:0] _4449;
    reg [16:0] _4452;
    wire [16:0] _4444;
    wire [16:0] _4443;
    wire [16:0] _4445;
    reg [16:0] _4448;
    wire [7:0] _188;
    wire [8:0] _4461;
    wire [7:0] _4463;
    wire [7:0] _4464;
    wire [7:0] _4465;
    wire [7:0] _4467;
    wire [7:0] _189;
    reg [7:0] _4434;
    wire [8:0] _4460;
    wire [8:0] _4462;
    wire _4468;
    wire _4469;
    wire _4470;
    wire _4472;
    wire _190;
    reg g_extra;
    wire [16:0] _4453;
    wire [16:0] _4439;
    wire _4454;
    wire _4437;
    wire _4436;
    wire _4438;
    wire _4455;
    wire _4458;
    wire _4435;
    wire _4459;
    wire [15:0] _5397;
    wire _4430;
    wire _5386;
    wire _5379;
    wire _2659;
    wire _2652;
    wire [2:0] _192;
    wire [2:0] _5368;
    wire [2:0] _5369;
    wire [2:0] _5364;
    wire _5360;
    wire _5358;
    wire _5359;
    wire _5361;
    wire [2:0] _5365;
    wire _5356;
    wire [2:0] _5370;
    wire [2:0] _5371;
    wire [2:0] _5350;
    wire [2:0] _5351;
    wire [2:0] _5346;
    wire _5342;
    wire _5340;
    wire _5341;
    wire _5343;
    wire [2:0] _5347;
    wire _5338;
    wire [2:0] _5352;
    wire [7:0] _4488;
    wire [7:0] _4489;
    wire [7:0] _193;
    reg [7:0] g_lim;
    wire [15:0] _2047;
    wire [15:0] _195;
    wire [14:0] _4053;
    wire [15:0] _4054;
    wire [15:0] _4490;
    wire [15:0] _4491;
    wire [15:0] _4492;
    wire [15:0] _4494;
    wire [15:0] _196;
    reg [15:0] g_sr;
    wire [3:0] _4480;
    wire [3:0] _198;
    wire _4481;
    wire [3:0] _4482;
    wire [7:0] _4484;
    wire [5:0] _200;
    wire [7:0] _4478;
    wire [7:0] _4485;
    wire [15:0] _4486;
    wire _4487;
    wire _4515;
    wire [5:0] _4501;
    wire _4502;
    wire [9:0] _4497;
    wire _4499;
    wire _4495;
    wire _202;
    wire _4496;
    wire _4500;
    wire _4503;
    wire _4505;
    wire _4506;
    wire _4507;
    wire _4508;
    wire _4509;
    wire _4511;
    wire _4513;
    wire _203;
    reg g_len_cap;
    wire _4516;
    wire _4518;
    wire _204;
    reg g_len_known;
    wire [15:0] _2048;
    wire [15:0] _5330;
    wire [15:0] _5331;
    wire [15:0] _5332;
    wire _5305;
    wire _4396;
    wire _4395;
    wire _4394;
    wire _4393;
    wire _4392;
    wire _4391;
    wire _4390;
    wire _4386;
    wire _4385;
    wire _4384;
    wire _4383;
    wire _4382;
    wire _4381;
    wire _4380;
    wire [7:0] _4522;
    wire [7:0] _205;
    reg [7:0] _4521;
    wire [7:0] _206;
    wire _4337;
    wire _4338;
    wire [8:0] _4335;
    reg [8:0] _4339;
    wire _4331;
    wire _4332;
    reg [8:0] _4333;
    wire _4325;
    wire _4326;
    reg [8:0] _4327;
    wire _4319;
    wire _4320;
    reg [8:0] _4321;
    wire _4313;
    wire _4314;
    reg [8:0] _4315;
    wire _4307;
    wire _4308;
    reg [8:0] _4309;
    wire _4301;
    wire _4302;
    reg [8:0] _4303;
    wire _4295;
    wire _4296;
    reg [8:0] _4297;
    wire _4289;
    wire _4290;
    reg [8:0] _4291;
    wire _4283;
    wire _4284;
    reg [8:0] _4285;
    wire _4277;
    wire _4278;
    reg [8:0] _4279;
    wire _4271;
    wire _4272;
    reg [8:0] _4273;
    wire _4265;
    wire _4266;
    reg [8:0] _4267;
    wire _4259;
    wire _4260;
    reg [8:0] _4261;
    wire _4253;
    wire _4254;
    reg [8:0] _4255;
    wire _4247;
    wire _4248;
    reg [8:0] _4249;
    wire _4241;
    wire _4242;
    reg [8:0] _4243;
    wire _4235;
    wire _4236;
    reg [8:0] _4237;
    wire _4229;
    wire _4230;
    reg [8:0] _4231;
    wire _4223;
    wire _4224;
    reg [8:0] _4225;
    wire _4217;
    wire _4218;
    reg [8:0] _4219;
    wire _4211;
    wire _4212;
    reg [8:0] _4213;
    wire _4205;
    wire _4206;
    reg [8:0] _4207;
    wire _4199;
    wire _4200;
    reg [8:0] _4201;
    wire _4193;
    wire _4194;
    reg [8:0] _4195;
    wire _4187;
    wire _4188;
    reg [8:0] _4189;
    wire _4181;
    wire _4182;
    reg [8:0] _4183;
    wire _4175;
    wire _4176;
    reg [8:0] _4177;
    wire _4169;
    wire _4170;
    reg [8:0] _4171;
    wire _4163;
    wire _4164;
    reg [8:0] _4165;
    wire _4157;
    wire _4158;
    reg [8:0] _4159;
    wire [4:0] _4524;
    wire [4:0] _4525;
    wire [4:0] _207;
    reg [4:0] _4149;
    wire _4151;
    wire _4152;
    wire [7:0] _4533;
    wire [7:0] _4531;
    wire [7:0] _4534;
    wire [7:0] _208;
    reg [7:0] _4530;
    wire [7:0] _4661;
    wire [7:0] _4603;
    wire [7:0] _4601;
    wire [7:0] _4604;
    wire [7:0] _209;
    reg [7:0] _4539;
    wire _4592;
    wire [7:0] _4594;
    wire _4590;
    wire [7:0] _4591;
    wire [7:0] _4595;
    wire [1:0] _4585;
    wire [7:0] _4587;
    wire [1:0] _4583;
    wire [7:0] _4584;
    wire [7:0] _4588;
    wire [2:0] _4578;
    wire [7:0] _4580;
    wire [2:0] _4576;
    wire [7:0] _4577;
    wire [7:0] _4581;
    wire [3:0] _4571;
    wire [7:0] _4573;
    wire [3:0] _4569;
    wire [7:0] _4570;
    wire [7:0] _4574;
    wire [4:0] _4564;
    wire [7:0] _4566;
    wire [4:0] _4562;
    wire [7:0] _4563;
    wire [7:0] _4567;
    wire [5:0] _4557;
    wire [7:0] _4559;
    wire [5:0] _4555;
    wire [7:0] _4556;
    wire [7:0] _4560;
    wire [6:0] _4550;
    wire [7:0] _4552;
    wire [6:0] _4548;
    wire [7:0] _4549;
    wire [7:0] _4553;
    wire _4608;
    wire _4610;
    wire _4606;
    wire _4612;
    wire _4613;
    wire _210;
    reg f_rx_msb;
    wire [7:0] _4546;
    wire [3:0] _4541;
    wire [2:0] _4542;
    reg [7:0] _4596;
    wire [6:0] _4625;
    wire [7:0] _4626;
    wire [6:0] _4623;
    wire _4621;
    wire _4620;
    wire _4619;
    wire _4618;
    wire _4617;
    wire _4616;
    wire _4615;
    wire _4614;
    reg _4622;
    wire [7:0] _4624;
    reg [7:0] _4627;
    wire [7:0] _4628;
    wire [7:0] _211;
    reg [7:0] f_rx_sr;
    wire [7:0] _4597;
    reg [7:0] f_eng_d;
    wire _4602;
    wire _4653;
    wire _4535;
    wire _4536;
    wire _4651;
    wire [3:0] _4646;
    wire _4643;
    wire _4644;
    wire [3:0] _4647;
    wire [3:0] _4639;
    wire _4636;
    wire _4637;
    wire [3:0] _4640;
    wire _4632;
    wire [3:0] _4634;
    wire _4630;
    wire [3:0] _4641;
    wire _4629;
    wire [3:0] _4648;
    wire [3:0] _4649;
    wire [3:0] _212;
    reg [3:0] f_rx_n;
    wire _2574;
    wire _2575;
    wire [2:0] _2565;
    wire [2:0] _2564;
    wire [2:0] _2563;
    wire [2:0] _2562;
    reg [2:0] _2566;
    wire _2567;
    wire _2561;
    wire f_partial;
    wire _2569;
    wire _2576;
    wire [1:0] _2554;
    wire [1:0] _2553;
    wire [1:0] _2552;
    wire [1:0] _2551;
    reg [1:0] _2555;
    wire [1:0] f_a_rx_op;
    wire _2559;
    wire _2560;
    wire _2577;
    reg f_eng_push;
    wire _2586;
    wire _2583;
    wire _2584;
    wire _2582;
    wire _2585;
    wire _2587;
    wire _4654;
    wire _213;
    reg _2546;
    wire [7:0] _4660;
    wire _4532;
    wire _4658;
    wire _2508;
    wire _2509;
    wire _2510;
    wire _4526;
    wire _4527;
    wire _4656;
    wire _4659;
    wire _214;
    reg _2507;
    wire _2513;
    wire _2512;
    wire _2514;
    wire [7:0] _4662;
    wire [7:0] _4663;
    wire [7:0] _215;
    wire [7:0] _216;
    wire [8:0] _4138;
    wire [7:0] _218;
    wire _220;
    wire [8:0] _4137;
    wire [8:0] _4139;
    reg [8:0] _4153;
    wire [4:0] _5210;
    wire _5207;
    wire _2677;
    wire _2678;
    wire _2679;
    wire _2675;
    wire _1761;
    wire _5196;
    wire _5197;
    wire _5198;
    wire [1:0] _5201;
    wire _5189;
    wire _5190;
    wire _5191;
    wire _5192;
    wire [1:0] _5194;
    wire [2:0] _5175;
    wire [2:0] _5172;
    wire _5168;
    wire _5166;
    wire _5167;
    wire _5169;
    wire [2:0] _5173;
    wire _5164;
    wire [2:0] _5176;
    wire _5177;
    wire [2:0] _5158;
    wire _5154;
    wire _5152;
    wire _5153;
    wire _5155;
    wire [2:0] _5159;
    wire _5150;
    wire [2:0] _5161;
    wire _5162;
    wire _5178;
    wire _5179;
    wire _5180;
    wire _5146;
    wire _5144;
    wire _5147;
    wire [15:0] _5139;
    wire _5140;
    wire _5137;
    wire _5141;
    wire _5135;
    wire _5136;
    wire _5142;
    wire _5148;
    wire _5181;
    wire [1:0] _5183;
    wire [1:0] _5185;
    wire [1:0] _5131;
    wire _5125;
    wire [1:0] _5127;
    wire [1:0] _5129;
    wire [1:0] _5132;
    wire _4694;
    wire _4695;
    wire _221;
    reg _4666;
    wire _4707;
    wire _4705;
    wire _4706;
    reg _4708;
    wire _4709;
    wire _4710;
    wire _1767;
    wire _1764;
    wire _1763;
    wire _1765;
    wire _1768;
    wire _1769;
    wire _1770;
    wire _4702;
    wire _4699;
    wire _4696;
    wire _4697;
    wire _4700;
    wire _4701;
    wire _4703;
    wire _4711;
    wire _4713;
    wire _4715;
    wire _4717;
    wire _4719;
    wire _222;
    reg f_lane1_out;
    wire _2426;
    wire _2427;
    wire _2420;
    wire _2421;
    wire _2417;
    wire _224;
    wire _2414;
    wire _2415;
    wire _2416;
    wire _2418;
    wire _2422;
    wire _2423;
    wire _2428;
    wire [1:0] _5134;
    wire _1706;
    wire _1707;
    reg _1703;
    wire _1704;
    wire _1696;
    wire _1695;
    wire _1694;
    wire _1693;
    wire _1692;
    wire _1691;
    wire _1690;
    wire _1689;
    wire [2:0] _226;
    reg _1697;
    reg _1700;
    wire _1705;
    wire _228;
    wire _1708;
    wire _1687;
    wire _1684;
    wire [13:0] _1675;
    wire [15:0] _1676;
    wire [14:0] _1672;
    wire [15:0] _1673;
    wire [15:0] _1677;
    wire [14:0] _1669;
    wire [15:0] _1670;
    wire _1667;
    wire [15:0] _1678;
    reg [15:0] _1681;
    wire _1682;
    wire _1666;
    wire _1683;
    wire _1658;
    wire [17:0] _1635;
    wire [18:0] _1629;
    reg [18:0] _1632;
    wire _1633;
    wire _1634;
    wire [18:0] _1636;
    wire [17:0] _1627;
    wire _1625;
    wire _1626;
    wire [18:0] _1628;
    wire _1637;
    wire [17:0] _1622;
    wire _1617;
    wire _1616;
    wire _1618;
    wire [16:0] _1612;
    wire _1605;
    wire [1:0] _1606;
    wire [3:0] _1607;
    wire [7:0] _1608;
    wire [15:0] _1609;
    wire [16:0] _1610;
    wire [16:0] _1603;
    wire [16:0] _1611;
    wire _1596;
    wire _5121;
    wire _5118;
    wire _5119;
    wire _5120;
    wire _1661;
    wire _1662;
    wire [15:0] _1602;
    wire [15:0] _5104;
    wire [15:0] _5105;
    wire [15:0] _5106;
    wire [15:0] _5108;
    wire [15:0] _5110;
    wire _4751;
    wire [16:0] _4743;
    reg [16:0] _4746;
    wire [16:0] _4737;
    wire [16:0] _4739;
    reg [16:0] _4742;
    wire [7:0] _230;
    wire [8:0] _4755;
    wire [7:0] _4757;
    wire [7:0] _4758;
    wire [7:0] _4759;
    wire [7:0] _4761;
    wire [7:0] _231;
    reg [7:0] _4728;
    wire [8:0] _4754;
    wire [8:0] _4756;
    wire _4762;
    wire _4763;
    wire _4764;
    wire _4766;
    wire _232;
    reg g_extra_0;
    wire [16:0] _4747;
    wire [16:0] _4733;
    wire _4748;
    wire _1664;
    wire _1665;
    wire _4731;
    wire _4730;
    wire _4732;
    wire _4749;
    wire _4752;
    wire _4729;
    wire _4753;
    wire [15:0] _5112;
    wire _4724;
    wire _5101;
    wire _2288;
    wire _2264;
    wire _2265;
    wire _5081;
    wire _5028;
    wire _1821;
    wire f_pkt_wr1;
    wire _1803;
    wire _1823;
    wire _1798;
    wire _1792;
    wire [2:0] _1786;
    wire _1781;
    wire g_tx_bit_0;
    wire _1782;
    wire _1783;
    wire _1784;
    wire [2:0] _1787;
    wire _1789;
    wire _1790;
    wire _1755;
    wire _1791;
    wire _1793;
    reg _1796;
    wire _1748;
    wire [5:0] _1739;
    wire _1740;
    wire _1741;
    wire [9:0] _1735;
    wire _1737;
    wire _1738;
    wire _1742;
    wire [2:0] _234;
    wire [2:0] _5020;
    wire [2:0] _5021;
    wire [2:0] _5016;
    wire _5012;
    wire _5010;
    wire _5011;
    wire _5013;
    wire [2:0] _5017;
    wire _5008;
    wire [2:0] _5022;
    wire [2:0] _5023;
    wire [2:0] _5002;
    wire [2:0] _5003;
    wire [2:0] _4998;
    wire _4994;
    wire _4992;
    wire _4993;
    wire _4995;
    wire [2:0] _4999;
    wire _4990;
    wire [2:0] _5004;
    wire [7:0] _4782;
    wire [7:0] _4783;
    wire [7:0] _235;
    reg [7:0] g_lim_0;
    wire [15:0] _1731;
    wire [15:0] _237;
    wire [14:0] _3977;
    wire [15:0] _3978;
    wire [15:0] _4784;
    wire [15:0] _4785;
    wire [15:0] _4786;
    wire [15:0] _4788;
    wire [15:0] _238;
    reg [15:0] g_sr_0;
    wire [3:0] _4774;
    wire [3:0] _240;
    wire _4775;
    wire [3:0] _4776;
    wire [7:0] _4778;
    wire [5:0] _242;
    wire [7:0] _4772;
    wire [7:0] _4779;
    wire [15:0] _4780;
    wire _4781;
    wire _4809;
    wire [5:0] _4795;
    wire _4796;
    wire [9:0] _4791;
    wire _4793;
    wire _4789;
    wire _244;
    wire _4790;
    wire _4794;
    wire _4797;
    wire _4799;
    wire _4800;
    wire _4801;
    wire _4802;
    wire _4803;
    wire _4805;
    wire _4807;
    wire _245;
    reg g_len_cap_0;
    wire _4810;
    wire _4812;
    wire _246;
    reg g_len_known_0;
    wire [15:0] _1732;
    wire [15:0] _4982;
    wire [15:0] _4983;
    wire [15:0] _4984;
    wire _4957;
    wire _4690;
    wire _4689;
    wire _4688;
    wire _4687;
    wire _4686;
    wire _4685;
    wire _4684;
    wire _4680;
    wire _4679;
    wire _4678;
    wire _4677;
    wire _4676;
    wire _4675;
    wire _4674;
    wire [7:0] _2345;
    wire [7:0] _2344;
    wire [7:0] _2343;
    wire [7:0] _2342;
    wire [7:0] _2341;
    wire [7:0] _2340;
    wire [7:0] _2339;
    wire [7:0] _2338;
    wire [7:0] _2337;
    wire [7:0] _2336;
    wire [7:0] _2335;
    wire [7:0] _2334;
    wire [7:0] _2333;
    wire [7:0] _2332;
    wire [7:0] _2331;
    wire [7:0] _2330;
    reg [11:0] _2152;
    wire [11:0] _2306;
    wire [11:0] _4813;
    wire [11:0] _4814;
    wire [11:0] _247;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2307;
    wire [11:0] _2303;
    wire [11:0] _4815;
    wire [11:0] _4816;
    wire [11:0] _248;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2304;
    wire _1518;
    wire [11:0] _250;
    wire [12:0] _1506;
    wire _1512;
    wire _1513;
    wire _4820;
    wire _4821;
    wire _251;
    reg _2323;
    wire _4848;
    wire _4849;
    wire _253;
    wire _4822;
    wire _254;
    reg _4819;
    wire _4845;
    wire _1835;
    wire _1836;
    wire [12:0] _1830;
    wire [11:0] _256;
    wire [12:0] _1829;
    wire [12:0] f_pkt_addr1;
    wire _1832;
    wire _1833;
    wire [11:0] _258;
    wire [11:0] _4829;
    wire [11:0] _4830;
    wire [11:0] _4827;
    wire _4825;
    wire [11:0] _4828;
    wire [11:0] _4831;
    wire [11:0] _4833;
    wire [11:0] _259;
    reg [11:0] _1827;
    wire _1828;
    wire _1834;
    wire _1837;
    wire _2283;
    wire _2278;
    wire _2273;
    wire _4841;
    wire _4843;
    wire _260;
    reg _2271;
    wire _2267;
    wire _2268;
    wire _2272;
    wire _2274;
    wire _2279;
    wire _2284;
    wire f_pkt_tx_req1;
    wire _2294;
    wire _2295;
    wire _2291;
    wire _2292;
    wire _2293;
    wire _2296;
    wire f_pkt_gh;
    wire _4846;
    wire _4850;
    wire _4852;
    wire _4854;
    wire _4856;
    wire _261;
    reg _2299;
    wire _4857;
    wire _262;
    wire _1514;
    wire _1515;
    wire _1516;
    wire _264;
    wire _1517;
    wire _1519;
    wire [11:0] _4858;
    wire [11:0] _265;
    reg [11:0] _2151;
    wire [11:0] _2305;
    wire [11:0] _2308;
    wire [11:0] _2309;
    wire [3:0] _4859;
    wire [3:0] _266;
    reg [3:0] _2329;
    reg [7:0] _2346;
    wire [7:0] _4863;
    wire [7:0] _267;
    reg [7:0] _4862;
    wire [7:0] _268;
    wire _4667;
    wire _4668;
    wire [7:0] _4669;
    wire _269;
    wire _2673;
    wire _2671;
    wire _2672;
    wire _2674;
    wire [7:0] _4671;
    wire [6:0] _4870;
    wire [7:0] _4871;
    wire [6:0] _4868;
    wire [7:0] _4869;
    wire [7:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _4874;
    wire [7:0] _4875;
    wire [7:0] _4876;
    wire [7:0] _4864;
    wire [7:0] _4865;
    wire [7:0] _4866;
    wire [7:0] _4867;
    wire [7:0] _4877;
    wire [7:0] _270;
    reg [7:0] g_byte;
    wire _2668;
    wire _2665;
    wire _2666;
    wire _2669;
    wire [7:0] _4672;
    wire _4673;
    wire [7:0] _4681;
    wire _272;
    wire [7:0] _4682;
    wire _4683;
    wire [2:0] _4885;
    wire [2:0] _4886;
    wire [2:0] _4887;
    wire [2:0] _4888;
    wire [2:0] _4889;
    wire [2:0] _4879;
    wire [2:0] _4880;
    wire [2:0] _4881;
    wire [2:0] _4882;
    wire [2:0] _4883;
    wire [2:0] _4890;
    wire [2:0] _4892;
    wire [2:0] _273;
    reg [2:0] g_bitpos;
    reg _4691;
    wire _275;
    wire [31:0] _277;
    wire [30:0] _4945;
    wire [31:0] _4947;
    wire _4938;
    wire _4939;
    wire [31:0] _4941;
    wire [30:0] _4935;
    wire [31:0] _4937;
    wire [31:0] _4942;
    wire [5:0] _279;
    wire [5:0] _4931;
    wire _4932;
    wire _4933;
    wire [9:0] _4926;
    wire _4928;
    wire _4929;
    wire _281;
    wire _4925;
    wire _4930;
    wire _4934;
    wire [31:0] _4943;
    wire [31:0] _4944;
    wire [5:0] _283;
    wire [5:0] _4902;
    wire [5:0] _4903;
    wire [5:0] _4904;
    wire [5:0] _4905;
    wire [5:0] _4896;
    wire [5:0] _4897;
    wire [5:0] _4898;
    wire [5:0] _4899;
    wire [5:0] _4900;
    wire [5:0] _4906;
    wire [5:0] _4907;
    wire [5:0] _4909;
    wire [5:0] _284;
    reg [5:0] g_left;
    wire _1777;
    wire _1778;
    wire _3997;
    wire _3996;
    wire _3998;
    wire _3999;
    wire [31:0] _4948;
    wire [31:0] _4949;
    wire [31:0] _4950;
    wire [31:0] _286;
    wire _4916;
    wire _4917;
    wire [31:0] _4919;
    wire [30:0] _4913;
    wire [31:0] _4915;
    wire [31:0] _4920;
    wire [30:0] _4910;
    wire [31:0] _4912;
    wire [31:0] _4921;
    wire [31:0] _4922;
    wire [31:0] _4923;
    wire [31:0] _4924;
    wire [31:0] _4951;
    wire [31:0] _4952;
    wire [31:0] _4954;
    wire [31:0] _287;
    reg [31:0] g_crc;
    wire _4003;
    wire _4004;
    wire _4692;
    wire _4693;
    wire _4955;
    wire _4956;
    wire _4958;
    wire _4960;
    wire _288;
    reg g_last;
    wire _2458;
    wire _2455;
    wire _2459;
    wire _4962;
    wire _4963;
    wire _4964;
    wire _4966;
    wire _289;
    reg g_prev;
    wire _2452;
    wire _4967;
    wire _4968;
    wire _290;
    reg _2448;
    wire _2444;
    wire _4970;
    wire _4972;
    wire _4974;
    wire _291;
    reg _2442;
    wire _2438;
    wire _2439;
    wire _2443;
    wire _2445;
    wire _2449;
    wire _2437;
    wire _2453;
    wire _2460;
    wire _2461;
    wire _2462;
    wire [15:0] _4985;
    wire [15:0] _4976;
    wire [15:0] _4977;
    wire [15:0] _4978;
    wire [15:0] _4979;
    wire [15:0] _4980;
    wire [15:0] _4986;
    wire [15:0] _4988;
    wire [15:0] _292;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1772;
    wire _1779;
    wire [2:0] _5005;
    wire [2:0] _5006;
    wire [2:0] _5024;
    wire [2:0] _5026;
    wire [2:0] _293;
    reg [2:0] g_run;
    wire _1717;
    wire [1:0] _295;
    wire _1712;
    wire _1713;
    wire _1718;
    wire _1719;
    wire _1720;
    wire _1734;
    wire _1743;
    wire g_rx_push;
    reg _1752;
    wire _1797;
    wire f_pkt_push1;
    wire _1824;
    wire f_pkt_acc1;
    wire _5030;
    wire _5032;
    wire _296;
    reg f_pkt_wv1;
    wire _2286;
    wire _2287;
    wire _5079;
    wire _2260;
    wire _2261;
    wire [6:0] _1508;
    wire _5036;
    wire [6:0] _298;
    wire _5034;
    wire _5037;
    wire [6:0] _5039;
    wire [6:0] _5040;
    wire [6:0] _299;
    reg [6:0] _1509;
    wire [12:0] _1511;
    wire _2135;
    wire _2136;
    wire [12:0] _2130;
    wire [11:0] _301;
    wire [12:0] _2129;
    wire [12:0] f_pkt_addr0;
    wire _2132;
    wire _2133;
    wire [11:0] _303;
    wire [11:0] _5059;
    wire [11:0] _5056;
    wire _5054;
    wire [11:0] _5057;
    wire [1:0] _5043;
    wire [1:0] _5045;
    wire [1:0] _304;
    reg [1:0] _1819;
    wire _2121;
    wire _1815;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _5047;
    wire _5049;
    wire _5051;
    wire _305;
    reg f_pkt_wv0;
    wire _2119;
    wire _2123;
    wire _2114;
    wire f_pkt_push0;
    wire _2124;
    wire f_pkt_acc0;
    wire [11:0] _5060;
    wire [11:0] _5062;
    wire [11:0] _306;
    reg [11:0] _2127;
    wire _2128;
    wire _2134;
    wire _2137;
    wire _5069;
    wire _5071;
    wire _5073;
    wire _307;
    reg _2256;
    wire _2257;
    wire _2252;
    wire _2247;
    wire _5075;
    wire _5077;
    wire _308;
    reg _2245;
    wire _2241;
    wire _2242;
    wire _2246;
    wire _2248;
    wire _2253;
    wire _2258;
    wire f_pkt_tx_req0;
    wire _2262;
    wire f_pkt_g0;
    wire _5078;
    wire _5080;
    wire _5082;
    wire _310;
    wire f_spec_we;
    wire _5084;
    wire _311;
    reg _1806;
    wire _2239;
    wire _1812;
    wire _313;
    wire _1811;
    wire f_store_we;
    wire _1808;
    wire f_fetch_rd;
    wire _1810;
    wire _1814;
    wire _2238;
    wire _2240;
    wire _2266;
    wire f_pkt_g1;
    wire _5085;
    wire _5087;
    wire _5089;
    wire _314;
    reg _2282;
    wire _5094;
    wire _5090;
    wire _5091;
    wire _5092;
    wire _5096;
    wire _4824;
    wire _5098;
    wire _4837;
    wire _4835;
    wire _4838;
    wire _4839;
    wire _5100;
    wire _315;
    reg _2277;
    wire _5102;
    wire _316;
    wire _1756;
    wire _318;
    wire _1757;
    wire _1758;
    wire _1759;
    wire _4721;
    wire _4720;
    wire _4722;
    wire _4723;
    wire _4725;
    wire [15:0] _5113;
    wire [15:0] _5115;
    wire [15:0] _319;
    reg [15:0] g_ph;
    wire _1660;
    wire _1590;
    wire _1589;
    wire _1588;
    wire _1587;
    wire _1586;
    wire _1585;
    wire _1584;
    wire _1583;
    reg _1591;
    reg _1594;
    wire _1595;
    wire _1614;
    wire _1615;
    wire _1663;
    wire [17:0] _1654;
    wire _1652;
    wire _1653;
    wire [18:0] _1655;
    wire [17:0] _1650;
    wire [14:0] _1641;
    wire [15:0] _1642;
    reg [15:0] _1645;
    wire [18:0] _1647;
    wire _1648;
    wire _1649;
    wire [18:0] _1651;
    wire _1656;
    wire _5116;
    wire _5117;
    wire _5122;
    wire _5124;
    wire _320;
    reg g_hoff;
    wire _1597;
    wire [16:0] _1613;
    wire [18:0] _1619;
    wire _1620;
    wire _1621;
    wire [18:0] _1623;
    wire [17:0] _1575;
    wire [18:0] _1568;
    wire [15:0] _322;
    wire [14:0] _1561;
    wire [15:0] _1562;
    wire [18:0] _1563;
    wire [16:0] _1564;
    wire [18:0] _1566;
    wire [18:0] _1569;
    reg [18:0] _1572;
    wire _1573;
    wire _1574;
    wire [18:0] _1576;
    wire _1624;
    wire _1638;
    wire _848;
    wire _1557;
    wire _1556;
    wire _1558;
    wire _1639;
    wire _1657;
    wire _1659;
    wire _1685;
    wire [1:0] _324;
    wire _1552;
    wire _1553;
    wire _1550;
    wire _1554;
    wire _1547;
    reg _1544;
    wire _1537;
    wire _1536;
    wire _1535;
    wire _1534;
    wire _1533;
    wire _1532;
    wire _1531;
    wire _1530;
    wire [2:0] _326;
    reg _1538;
    reg _1541;
    wire _1545;
    wire _1546;
    wire _1548;
    wire _1555;
    wire _1688;
    wire _328;
    wire _1709;
    wire _330;
    wire _1529;
    wire _1710;
    wire [1:0] _5186;
    wire _1754;
    wire [1:0] _5188;
    wire _4894;
    wire [1:0] _5195;
    wire _2413;
    wire [1:0] _5202;
    wire _2410;
    wire _2411;
    wire [1:0] _5204;
    wire [1:0] _331;
    reg [1:0] g_mode;
    wire _1528;
    wire _1760;
    wire _1762;
    wire _1771;
    wire _2670;
    wire _2676;
    wire _2680;
    wire _2661;
    wire _2662;
    wire _2663;
    wire _2664;
    wire _2681;
    wire _2646;
    wire _2644;
    wire _2647;
    wire _5205;
    wire _5206;
    wire _332;
    wire _5208;
    wire [4:0] _5211;
    wire [4:0] _333;
    reg [4:0] _4136;
    reg [8:0] _4340;
    wire [7:0] _4341;
    wire _4373;
    wire _4374;
    wire [7:0] _4375;
    wire _334;
    wire _2657;
    wire _2655;
    wire _2656;
    wire _2658;
    wire [7:0] _4377;
    wire [6:0] _5218;
    wire [7:0] _5219;
    wire [6:0] _5216;
    wire [7:0] _5217;
    wire [7:0] _5220;
    wire [7:0] _5221;
    wire [7:0] _5222;
    wire [7:0] _5223;
    wire [7:0] _5224;
    wire [7:0] _5212;
    wire [7:0] _5213;
    wire [7:0] _5214;
    wire [7:0] _5215;
    wire [7:0] _5225;
    wire [7:0] _335;
    reg [7:0] g_byte_0;
    wire [7:0] _4378;
    wire _4379;
    wire [7:0] _4387;
    wire _337;
    wire [7:0] _4388;
    wire _4389;
    wire [2:0] _5233;
    wire [2:0] _5234;
    wire [2:0] _5235;
    wire [2:0] _5236;
    wire [2:0] _5237;
    wire [2:0] _5227;
    wire [2:0] _5228;
    wire [2:0] _5229;
    wire [2:0] _5230;
    wire [2:0] _5231;
    wire [2:0] _5238;
    wire [2:0] _5240;
    wire [2:0] _338;
    reg [2:0] g_bitpos_0;
    reg _4397;
    wire _340;
    wire [31:0] _342;
    wire [30:0] _5293;
    wire [31:0] _5295;
    wire _5286;
    wire _5287;
    wire [31:0] _5289;
    wire [30:0] _5283;
    wire [31:0] _5285;
    wire [31:0] _5290;
    wire [5:0] _344;
    wire [5:0] _5279;
    wire _5280;
    wire _5281;
    wire [9:0] _5274;
    wire _5276;
    wire _5277;
    wire _346;
    wire _5273;
    wire _5278;
    wire _5282;
    wire [31:0] _5291;
    wire [31:0] _5292;
    wire [5:0] _348;
    wire [5:0] _5250;
    wire [5:0] _5251;
    wire [5:0] _5252;
    wire [5:0] _5253;
    wire [5:0] _5244;
    wire [5:0] _5245;
    wire [5:0] _5246;
    wire [5:0] _5247;
    wire [5:0] _5248;
    wire [5:0] _5254;
    wire [5:0] _5255;
    wire [5:0] _5257;
    wire [5:0] _349;
    reg [5:0] g_left_0;
    wire _2093;
    wire _2094;
    wire _4073;
    wire _4072;
    wire _4074;
    wire _4075;
    wire [31:0] _5296;
    wire _2035;
    wire [31:0] _5297;
    wire [31:0] _5298;
    wire [31:0] _351;
    wire _5264;
    wire _5265;
    wire [31:0] _5267;
    wire [30:0] _5261;
    wire [31:0] _5263;
    wire [31:0] _5268;
    wire [30:0] _5258;
    wire [31:0] _5260;
    wire [31:0] _5269;
    wire [31:0] _5270;
    wire [31:0] _5271;
    wire [31:0] _5272;
    wire [31:0] _5299;
    wire [31:0] _5300;
    wire [31:0] _5302;
    wire [31:0] _352;
    reg [31:0] g_crc_0;
    wire _4079;
    wire _4080;
    wire _4398;
    wire _4399;
    wire _5303;
    wire _5304;
    wire _5306;
    wire _5308;
    wire _353;
    reg g_last_0;
    wire _2397;
    wire _2394;
    wire _2398;
    wire _5310;
    wire _5311;
    wire _5312;
    wire _5314;
    wire _354;
    reg g_prev_0;
    wire _2391;
    wire _5315;
    wire _5316;
    wire _355;
    reg _2387;
    wire _2383;
    wire _5318;
    wire _5320;
    wire _5322;
    wire _356;
    reg _2381;
    wire _2377;
    wire _2378;
    wire _2382;
    wire _2384;
    wire _2388;
    wire _2376;
    wire _2392;
    wire _2399;
    wire _2400;
    wire _2401;
    wire [15:0] _5333;
    wire [15:0] _5324;
    wire [15:0] _5325;
    wire [15:0] _5326;
    wire [15:0] _5327;
    wire [15:0] _5328;
    wire [15:0] _5334;
    wire [15:0] _5336;
    wire [15:0] _357;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2088;
    wire _2095;
    wire [2:0] _5353;
    wire [2:0] _5354;
    wire [2:0] _5372;
    wire [2:0] _5374;
    wire [2:0] _358;
    reg [2:0] g_run_0;
    wire _2033;
    wire [1:0] _360;
    wire _2028;
    wire _2029;
    wire _2034;
    wire _2649;
    wire _2650;
    wire _2653;
    wire _2022;
    wire _2023;
    reg _2019;
    wire _2020;
    wire _2012;
    wire _2011;
    wire _2010;
    wire _2009;
    wire _2008;
    wire _2007;
    wire _2006;
    wire _2005;
    wire [2:0] _362;
    reg _2013;
    reg _2016;
    wire _2021;
    wire _364;
    wire _2024;
    wire _2083;
    wire _1980;
    wire _1981;
    wire _2080;
    wire _2079;
    wire _2081;
    wire _2084;
    wire _2085;
    wire _2086;
    wire _2077;
    wire _2076;
    wire _2078;
    wire _2087;
    wire _2654;
    wire _2660;
    wire _5375;
    wire _5376;
    wire _5377;
    wire _5381;
    wire _5053;
    wire _5383;
    wire _5066;
    wire _5064;
    wire _5067;
    wire _5068;
    wire _5385;
    wire _365;
    reg _2251;
    wire _5387;
    wire _366;
    wire _2072;
    wire _368;
    wire _2073;
    wire _2074;
    wire _2075;
    wire _4427;
    wire _4426;
    wire _4428;
    wire _4429;
    wire _4431;
    wire [15:0] _5398;
    wire [15:0] _5400;
    wire [15:0] _369;
    reg [15:0] g_ph_0;
    wire _1976;
    wire _1906;
    wire _1905;
    wire _1904;
    wire _1903;
    wire _1902;
    wire _1901;
    wire _1900;
    wire [7:0] _371;
    reg [7:0] _1582;
    wire _1899;
    reg _1907;
    reg _1910;
    wire _1911;
    wire _1930;
    wire _1931;
    wire _1979;
    wire [17:0] _1970;
    wire _1968;
    wire _1969;
    wire [18:0] _1971;
    wire [17:0] _1966;
    wire [14:0] _1957;
    wire [15:0] _1958;
    reg [15:0] _1961;
    wire [18:0] _1963;
    wire _1964;
    wire _1965;
    wire [18:0] _1967;
    wire _1972;
    wire _5401;
    wire _5402;
    wire _5407;
    wire _5409;
    wire _372;
    reg g_hoff_0;
    wire _1913;
    wire [16:0] _1929;
    wire [18:0] _1935;
    wire _1936;
    wire _1937;
    wire [18:0] _1939;
    wire [17:0] _1894;
    wire [18:0] _1887;
    wire [15:0] _374;
    wire [14:0] _1880;
    wire [15:0] _1881;
    wire [18:0] _1882;
    wire [16:0] _1883;
    wire [18:0] _1885;
    wire [18:0] _1888;
    reg [18:0] _1891;
    wire _1892;
    wire _1893;
    wire [18:0] _1895;
    wire _1940;
    wire _1954;
    wire _834;
    wire _1876;
    wire _1875;
    wire _1877;
    wire _1955;
    wire _1973;
    wire _1975;
    wire _2001;
    wire _1871;
    wire _1872;
    wire _1869;
    wire _1873;
    wire _1866;
    reg _1863;
    wire _1856;
    wire _1855;
    wire _1854;
    wire _1853;
    wire _1852;
    wire _1851;
    wire _1850;
    wire _1849;
    wire [2:0] _376;
    reg _1857;
    reg _1860;
    wire _1864;
    wire _1865;
    wire _1867;
    wire _1874;
    wire _2004;
    wire _2025;
    wire [1:0] _378;
    wire _2359;
    wire _2360;
    wire _380;
    wire _2356;
    wire _382;
    wire _384;
    wire _2353;
    wire _2354;
    wire _2355;
    wire _2357;
    wire _2361;
    wire _2362;
    wire _2367;
    wire [1:0] _5423;
    wire [1:0] _5475;
    wire _2070;
    wire [1:0] _5477;
    wire _5242;
    wire [1:0] _5484;
    wire _2352;
    wire [1:0] _5491;
    wire [2:0] _3688;
    wire [2:0] _3687;
    wire [2:0] _3686;
    wire [2:0] _3685;
    reg [2:0] _3689;
    wire _3681;
    wire _3680;
    wire _3679;
    wire _3678;
    reg _3682;
    wire _5410;
    wire _5411;
    wire [2:0] _5413;
    wire [2:0] _385;
    wire _2349;
    wire _2350;
    wire [1:0] _5493;
    wire [1:0] _386;
    reg [1:0] g_mode_0;
    wire _1847;
    wire _1848;
    wire _2026;
    wire _2036;
    wire _2050;
    wire _2059;
    wire g_rx_push_0;
    reg _2068;
    wire _2113;
    wire _2475;
    wire _4120;
    wire _388;
    wire _4121;
    wire _389;
    wire _4144;
    wire _4146;
    wire _5494;
    wire [5:0] _5500;
    reg [5:0] _5503;
    wire [5:0] _390;
    wire f_tx_empty;
    wire _5510;
    wire _5512;
    wire _5507;
    wire [1:0] _2641;
    wire [111:0] _934;
    wire [1:0] _2639;
    wire [111:0] _928;
    wire [1:0] _2638;
    wire [1:0] _2637;
    wire [1:0] _2636;
    reg [1:0] _2640;
    wire [1:0] f_a_tx_op;
    wire _5505;
    wire _5508;
    wire _5509;
    wire _5513;
    wire _391;
    reg f_tx_last;
    wire _1042;
    wire _1041;
    wire _1043;
    wire _1044;
    wire _1045;
    wire [3:0] _1039;
    reg _1046;
    wire _1047;
    wire [15:0] _1034;
    wire _1036;
    wire [15:0] _1025;
    wire [16:0] _1026;
    wire [16:0] _1027;
    reg [16:0] _1030;
    wire _1031;
    wire _1032;
    wire [15:0] _1021;
    wire _1023;
    wire [16:0] _1014;
    wire [15:0] _972;
    wire [16:0] _973;
    wire [16:0] _1015;
    reg [16:0] _1018;
    wire gnd;
    wire [16:0] _970;
    wire _1019;
    wire _1020;
    wire _1024;
    wire _1033;
    wire [15:0] _5534;
    wire [15:0] _5528;
    wire _5524;
    wire _5525;
    wire _5526;
    wire [15:0] _5529;
    wire _5521;
    wire _5522;
    wire [15:0] _5535;
    wire [15:0] _5537;
    wire [15:0] _392;
    reg [15:0] _491;
    wire _1275;
    wire [2:0] _1277;
    wire _1272;
    wire [2:0] _1274;
    wire _1278;
    wire [2:0] _1279;
    wire _1267;
    wire [2:0] _1269;
    wire _1264;
    wire [2:0] _1266;
    wire _1270;
    wire [2:0] _1271;
    wire _1280;
    wire [2:0] _1281;
    wire _1257;
    wire [2:0] _1259;
    wire _1254;
    wire [2:0] _1256;
    wire _1260;
    wire [2:0] _1261;
    wire _1249;
    wire [2:0] _1251;
    wire [111:0] _1244;
    wire [7:0] _1245;
    wire _1246;
    wire [2:0] _1248;
    wire _1252;
    wire [2:0] _1253;
    wire _1262;
    wire [2:0] _1263;
    wire _1282;
    wire [2:0] _1283;
    reg [2:0] f_adjage3;
    wire _1148;
    wire [2:0] _1150;
    wire _1145;
    wire [2:0] _1147;
    wire _1151;
    wire [2:0] _1152;
    wire _1140;
    wire [2:0] _1142;
    wire _1137;
    wire [2:0] _1139;
    wire _1143;
    wire [2:0] _1144;
    wire _1153;
    wire [2:0] _1154;
    wire _1130;
    wire [2:0] _1132;
    wire _1127;
    wire [2:0] _1129;
    wire _1133;
    wire [2:0] _1134;
    wire _1122;
    wire [2:0] _1124;
    wire [111:0] _1114;
    wire [7:0] _1118;
    wire _1119;
    wire [2:0] _1121;
    wire _1125;
    wire [2:0] _1126;
    wire _1135;
    wire [2:0] _1136;
    wire _1155;
    wire [2:0] _1156;
    reg [2:0] f_adjage2;
    wire _1005;
    wire [2:0] _1007;
    wire _1002;
    wire [2:0] _1004;
    wire _1008;
    wire [2:0] _1009;
    wire _997;
    wire [2:0] _999;
    wire _994;
    wire [2:0] _996;
    wire _1000;
    wire [2:0] _1001;
    wire _1010;
    wire [2:0] _1011;
    wire _987;
    wire [2:0] _989;
    wire _984;
    wire [2:0] _986;
    wire _990;
    wire [2:0] _991;
    wire _979;
    wire [2:0] _981;
    wire [111:0] _971;
    wire [7:0] _975;
    wire _976;
    wire [2:0] _978;
    wire _982;
    wire [2:0] _983;
    wire _992;
    wire [2:0] _993;
    wire _1012;
    wire [2:0] _1013;
    reg [2:0] f_adjage1;
    wire [2:0] _750;
    wire [2:0] _747;
    wire _5539;
    wire [2:0] _5541;
    wire _5538;
    wire [2:0] _5542;
    wire [2:0] _393;
    reg [2:0] f_tage0;
    wire _742;
    wire _743;
    wire _737;
    wire _744;
    wire _745;
    wire [2:0] _748;
    wire _734;
    wire _735;
    wire _733;
    wire _736;
    wire [2:0] _751;
    wire _730;
    wire _731;
    wire [2:0] _752;
    wire _728;
    wire [2:0] _753;
    wire [2:0] _724;
    wire [2:0] _721;
    wire _5544;
    wire [2:0] _5546;
    wire _5543;
    wire [2:0] _5547;
    wire [2:0] _394;
    reg [2:0] f_tage1;
    wire _716;
    wire _717;
    wire _711;
    wire _718;
    wire _719;
    wire [2:0] _722;
    wire _708;
    wire _709;
    wire _707;
    wire _710;
    wire [2:0] _725;
    wire _704;
    wire _705;
    wire [2:0] _726;
    wire _702;
    wire [2:0] _727;
    wire _754;
    wire [2:0] _755;
    wire [2:0] _696;
    wire [2:0] _693;
    wire _5549;
    wire [2:0] _5551;
    wire _5548;
    wire [2:0] _5552;
    wire [2:0] _395;
    reg [2:0] f_tage2;
    wire _688;
    wire _689;
    wire _683;
    wire _690;
    wire _691;
    wire [2:0] _694;
    wire _680;
    wire _681;
    wire _679;
    wire _682;
    wire [2:0] _697;
    wire _676;
    wire _677;
    wire [2:0] _698;
    wire _674;
    wire [2:0] _699;
    wire [2:0] _670;
    wire [2:0] _667;
    wire _5554;
    wire [2:0] _5556;
    wire _5553;
    wire [2:0] _5557;
    wire [2:0] _396;
    reg [2:0] f_tage3;
    wire _662;
    wire _663;
    wire _657;
    wire _664;
    wire _665;
    wire [2:0] _668;
    wire _654;
    wire _655;
    wire _653;
    wire _656;
    wire [2:0] _671;
    wire _650;
    wire _651;
    wire [2:0] _672;
    wire _648;
    wire [2:0] _673;
    wire _700;
    wire [2:0] _701;
    wire _756;
    wire [2:0] _757;
    wire [2:0] _640;
    wire [2:0] _637;
    wire _5559;
    wire [2:0] _5561;
    wire _5558;
    wire [2:0] _5562;
    wire [2:0] _397;
    reg [2:0] f_tage4;
    wire _632;
    wire _633;
    wire _627;
    wire _634;
    wire _635;
    wire [2:0] _638;
    wire _624;
    wire _625;
    wire _623;
    wire _626;
    wire [2:0] _641;
    wire _620;
    wire _621;
    wire [2:0] _642;
    wire _618;
    wire [2:0] _643;
    wire [2:0] _614;
    wire [2:0] _611;
    wire _5564;
    wire [2:0] _5566;
    wire _5563;
    wire [2:0] _5567;
    wire [2:0] _398;
    reg [2:0] f_tage5;
    wire _606;
    wire _607;
    wire _601;
    wire _608;
    wire _609;
    wire [2:0] _612;
    wire _598;
    wire _599;
    wire _597;
    wire _600;
    wire [2:0] _615;
    wire _594;
    wire _595;
    wire [2:0] _616;
    wire _592;
    wire [2:0] _617;
    wire _644;
    wire [2:0] _645;
    wire [2:0] _586;
    wire [2:0] _583;
    wire _5569;
    wire [2:0] _5571;
    wire _5568;
    wire [2:0] _5572;
    wire [2:0] _399;
    reg [2:0] f_tage6;
    wire _578;
    wire _579;
    wire _573;
    wire _580;
    wire _581;
    wire [2:0] _584;
    wire _570;
    wire _571;
    wire _569;
    wire _572;
    wire [2:0] _587;
    wire _566;
    wire _567;
    wire [2:0] _588;
    wire _564;
    wire [2:0] _589;
    wire [2:0] _560;
    wire [2:0] _557;
    wire _5574;
    wire [2:0] _5576;
    wire _5573;
    wire [2:0] _5577;
    wire [2:0] _400;
    reg [2:0] f_tage7;
    wire _538;
    wire _539;
    wire _533;
    wire _540;
    wire _555;
    wire [2:0] _558;
    wire _530;
    wire _531;
    wire _529;
    wire _532;
    wire [2:0] _561;
    wire _526;
    wire _527;
    wire [2:0] _562;
    wire _5580;
    wire [127:0] _5581;
    wire _5578;
    wire [127:0] _5582;
    wire [127:0] _401;
    reg [127:0] _448;
    wire _515;
    wire _516;
    wire [127:0] _517;
    wire _5585;
    wire [127:0] _5586;
    wire _5583;
    wire [127:0] _5587;
    wire [127:0] _402;
    reg [127:0] _445;
    wire _511;
    wire _512;
    wire [127:0] _513;
    wire _5590;
    wire [127:0] _5591;
    wire _5588;
    wire [127:0] _5592;
    wire [127:0] _403;
    reg [127:0] _442;
    wire _507;
    wire _508;
    wire [127:0] _509;
    wire [127:0] _405;
    wire _503;
    wire _504;
    wire [127:0] _505;
    wire [511:0] _518;
    wire [111:0] _519;
    wire [7:0] _523;
    wire _524;
    wire [2:0] _563;
    wire _590;
    wire [2:0] _591;
    wire _646;
    wire [2:0] _647;
    wire _758;
    wire [2:0] _759;
    reg [2:0] f_adjage0;
    reg [2:0] _5531;
    wire [2:0] _5533;
    wire [15:0] _5607;
    wire [15:0] _5604;
    wire _5600;
    wire _5601;
    wire [8:0] _552;
    wire _553;
    wire [5:0] _550;
    wire [5:0] _549;
    wire _551;
    wire [8:0] _5593;
    wire [8:0] _5594;
    wire [8:0] _5596;
    wire [8:0] _406;
    reg [8:0] _545;
    wire [2:0] _546;
    wire _548;
    wire [1:0] _542;
    reg f_tick;
    wire _5602;
    wire [15:0] _5605;
    wire _5597;
    wire _5598;
    wire [15:0] _5608;
    wire [15:0] _5610;
    wire [15:0] _407;
    reg [15:0] _488;
    wire [1:0] _966;
    reg [15:0] _967;
    wire _969;
    wire _1037;
    reg [7:0] _473;
    wire [7:0] f_chg_now;
    wire _5612;
    wire [7:0] _5614;
    wire _5611;
    wire [7:0] _5615;
    wire [7:0] _5617;
    wire [7:0] _408;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _960;
    wire _962;
    wire _963;
    wire [7:0] f_chgmask1;
    wire _959;
    wire _964;
    wire [7:0] _953;
    wire [7:0] _951;
    wire vdd;
    wire _410;
    wire _412;
    wire [7:0] _414;
    reg [7:0] _454;
    reg [7:0] _457;
    wire [7:0] _952;
    wire [7:0] _954;
    wire _956;
    wire [111:0] _922;
    wire f_valid1;
    wire _957;
    wire _965;
    wire _1038;
    wire _1048;
    wire _1087;
    wire _1088;
    wire _1092;
    wire f_fire1;
    wire [1:0] _1241;
    wire [1:0] f_winner;
    reg [2:0] _5518;
    wire [2:0] f_a_rst;
    wire _5618;
    wire _2548;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5619;
    wire [15:0] _5629;
    wire [15:0] _5631;
    wire [15:0] _415;
    reg [15:0] f_clk0;
    wire [1:0] _2818;
    reg [15:0] _2819;
    wire [15:0] _2817;
    wire _2820;
    wire [63:0] _541;
    wire _2815;
    wire _2813;
    wire _2814;
    wire _2816;
    wire _2821;
    wire _2826;
    wire _2834;
    wire f_viol_now;
    wire [2:0] _5637;
    wire [2:0] _5640;
    wire _5633;
    wire [2:0] _5641;
    wire _5632;
    wire [2:0] _5644;
    wire [2:0] _5646;
    wire [2:0] _416;
    reg [2:0] f_beat;
    wire _5649;
    wire [127:0] _5650;
    wire _5647;
    wire [127:0] _5651;
    wire [127:0] _417;
    reg [127:0] _439;
    wire [511:0] _449;
    wire [111:0] _450;
    wire f_valid0;
    wire _464;
    wire _481;
    wire _784;
    wire _860;
    wire _907;
    wire f_in_eval;
    wire _908;
    wire _917;
    wire f_fire0;
    wire _1327;
    wire _1328;
    wire _1428;
    wire [1:0] _5670;
    wire _5655;
    wire [1:0] _5657;
    wire _5653;
    wire [1:0] _5671;
    wire _5652;
    wire [1:0] _5674;
    wire _419;
    wire [1:0] _5676;
    wire [1:0] _5678;
    wire [1:0] _420;
    reg [1:0] _434;
    wire _1486;
    wire _422;
    wire _3795;
    wire _3797;
    wire _5680;
    wire _5690;
    wire _423;
    reg f_sweeping;
    wire _5703;
    wire _424;
    reg f_image_valid;
    wire _426;
    wire _2763;
    wire _2764;
    wire [7:0] _5727;
    wire [7:0] _427;
    reg [7:0] f_pout;
    wire _3720;
    wire [23:0] _429;
    wire [2:0] _3716;
    reg _3727;
    wire [7:0] _3791;
    wire [7:0] _5729;
    assign _1479 = _91[11:0];
    assign _1476 = _1469 < _1466;
    assign _1477 = _1451 & _1476;
    assign _1478 = _1477 ? _1466 : _1469;
    assign _1480 = _1478 < _1479;
    assign _1481 = _1480 ? _1479 : _1478;
    assign _1482 = _1462 ? _1478 : _1481;
    assign _1468 = 12'b000000000000;
    assign _1320 = 12'b111111111111;
    assign _1317 = _1315[11:0];
    assign _1314 = 13'b0000000000000;
    assign _1311 = 10'b0000000000;
    assign _1312 = { _1311,
                     _1308 };
    assign _1313 = _1304 - _1312;
    assign _1307 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1287 <= f_adjage0;
        1:
            _1287 <= f_adjage1;
        2:
            _1287 <= f_adjage2;
        default:
            _1287 <= f_adjage3;
        endcase
    end
    assign _1 = _1287;
    always @(posedge _412) begin
        if (_410)
            _1308 <= _1307;
        else
            _1308 <= _1;
    end
    assign _1309 = { _1311,
                     _1308 };
    assign _1294 = 13'b1111111111111;
    assign _1293 = _1291[12:0];
    assign _1288 = 16'b0001111111111111;
    assign _1292 = _1288 < _1291;
    assign _1295 = _1292 ? _1294 : _1293;
    assign _2 = _1295;
    always @(posedge _412) begin
        if (_410)
            _1304 <= _1314;
        else
            _1304 <= _2;
    end
    assign _1310 = _1304 < _1309;
    assign _1315 = _1310 ? _1314 : _1313;
    assign _1301 = 13'b0111111111111;
    assign _1316 = _1301 < _1315;
    assign _1319 = _1316 ? _1320 : _1317;
    assign _1299 = 1'b0;
    assign _1296 = 16'b1111111111111111;
    assign _1297 = _1291 == _1296;
    assign _3 = _1297;
    always @(posedge _412) begin
        if (_410)
            _1300 <= _1299;
        else
            _1300 <= _3;
    end
    assign _1321 = _1300 ? _1320 : _1319;
    assign _4 = _1321;
    always @(posedge _412) begin
        if (_410)
            _1469 <= _1468;
        else
            _1469 <= _4;
    end
    assign _1324 = _1291[11:0];
    always @* begin
        case (f_winner)
        0:
            _1290 <= _482;
        1:
            _1290 <= _966;
        2:
            _1290 <= _1109;
        default:
            _1290 <= _1289;
        endcase
    end
    always @* begin
        case (_1290)
        0:
            _1291 <= f_clk0;
        1:
            _1291 <= _488;
        2:
            _1291 <= _491;
        default:
            _1291 <= _491;
        endcase
    end
    assign _1322 = 16'b0000111111111111;
    assign _1323 = _1322 < _1291;
    assign _1326 = _1323 ? _1320 : _1324;
    assign _5 = _1326;
    always @(posedge _412) begin
        if (_410)
            _1466 <= _1468;
        else
            _1466 <= _5;
    end
    assign _1470 = _1466 < _1469;
    assign _1471 = _1451 & _1470;
    assign _1472 = _1471 ? _1466 : _1469;
    assign _1463 = _91[23:12];
    assign _1473 = _1463 < _1472;
    assign _1474 = _1473 ? _1463 : _1472;
    assign _1461 = 8'b00000000;
    assign _1462 = _1446 == _1461;
    assign _1475 = _1462 ? _1472 : _1474;
    assign _1459 = 8'b11111111;
    assign _1458 = _1456[7:0];
    assign _1453 = 2'b10;
    assign _1452 = 2'b01;
    assign _1441 = _1437 == _1440;
    assign _1433 = _1429 & _1432;
    assign _1442 = _1433 & _1441;
    assign _6 = _1442;
    always @(posedge _412) begin
        if (_410)
            _1451 <= _1299;
        else
            _1451 <= _6;
    end
    assign _1454 = _1451 ? _1453 : _1452;
    assign _1448 = 7'b0000000;
    assign _1455 = { _1448,
                     _1454 };
    assign _1446 = _91[31:24];
    assign _1447 = { gnd,
                     _1446 };
    assign _1456 = _1447 + _1455;
    assign _1457 = _1456[8:8];
    assign _1460 = _1457 ? _1459 : _1458;
    assign _1483 = { _1460,
                     _1475,
                     _1482 };
    assign _8 = host_cov_wdata;
    assign _1484 = _1445 ? _1483 : _8;
    assign _1497 = _1445 | f_host_cov_we;
    assign _1495 = ~ f_sweeping;
    assign _1490 = ~ _1432;
    assign _1488 = ~ _1445;
    assign _1487 = _60 & _1486;
    assign _1489 = _1487 & _1488;
    assign _1491 = _1489 & _1490;
    assign f_host_cov_we = _1491 & _1495;
    assign _1499 = ~ f_host_cov_we;
    assign _1498 = ~ _1445;
    assign _1500 = _1498 & _1499;
    assign _12 = _1440;
    always @(posedge _412) begin
        if (_410)
            _1504 <= _1461;
        else
            _1504 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1501 = _1432 ? _1440 : _14;
    assign _1505 = _1445 ? _1504 : _1501;
    assign _17 = host_rec_wdata;
    assign _2232 = _405[7:0];
    assign _2230 = 4'b0000;
    assign _2229 = _2152[3:0];
    assign _2231 = _2229 == _2230;
    assign _2233 = _2231 ? _2157 : _2232;
    assign _2227 = _405[15:8];
    assign _2225 = 4'b0001;
    assign _2224 = _2152[3:0];
    assign _2226 = _2224 == _2225;
    assign _2228 = _2226 ? _2157 : _2227;
    assign _2222 = _405[23:16];
    assign _2220 = 4'b0010;
    assign _2219 = _2152[3:0];
    assign _2221 = _2219 == _2220;
    assign _2223 = _2221 ? _2157 : _2222;
    assign _2217 = _405[31:24];
    assign _2215 = 4'b0011;
    assign _2214 = _2152[3:0];
    assign _2216 = _2214 == _2215;
    assign _2218 = _2216 ? _2157 : _2217;
    assign _2212 = _405[39:32];
    assign _2210 = 4'b0100;
    assign _2209 = _2152[3:0];
    assign _2211 = _2209 == _2210;
    assign _2213 = _2211 ? _2157 : _2212;
    assign _2207 = _405[47:40];
    assign _2205 = 4'b0101;
    assign _2204 = _2152[3:0];
    assign _2206 = _2204 == _2205;
    assign _2208 = _2206 ? _2157 : _2207;
    assign _2202 = _405[55:48];
    assign _2200 = 4'b0110;
    assign _2199 = _2152[3:0];
    assign _2201 = _2199 == _2200;
    assign _2203 = _2201 ? _2157 : _2202;
    assign _2197 = _405[63:56];
    assign _2195 = 4'b0111;
    assign _2194 = _2152[3:0];
    assign _2196 = _2194 == _2195;
    assign _2198 = _2196 ? _2157 : _2197;
    assign _2192 = _405[71:64];
    assign _2190 = 4'b1000;
    assign _2189 = _2152[3:0];
    assign _2191 = _2189 == _2190;
    assign _2193 = _2191 ? _2157 : _2192;
    assign _2187 = _405[79:72];
    assign _2185 = 4'b1001;
    assign _2184 = _2152[3:0];
    assign _2186 = _2184 == _2185;
    assign _2188 = _2186 ? _2157 : _2187;
    assign _2182 = _405[87:80];
    assign _2180 = 4'b1010;
    assign _2179 = _2152[3:0];
    assign _2181 = _2179 == _2180;
    assign _2183 = _2181 ? _2157 : _2182;
    assign _2177 = _405[95:88];
    assign _2175 = 4'b1011;
    assign _2174 = _2152[3:0];
    assign _2176 = _2174 == _2175;
    assign _2178 = _2176 ? _2157 : _2177;
    assign _2172 = _405[103:96];
    assign _2170 = 4'b1100;
    assign _2169 = _2152[3:0];
    assign _2171 = _2169 == _2170;
    assign _2173 = _2171 ? _2157 : _2172;
    assign _2167 = _405[111:104];
    assign _2165 = 4'b1101;
    assign _2164 = _2152[3:0];
    assign _2166 = _2164 == _2165;
    assign _2168 = _2166 ? _2157 : _2167;
    assign _2162 = _405[119:112];
    assign _2160 = 4'b1110;
    assign _2159 = _2152[3:0];
    assign _2161 = _2159 == _2160;
    assign _2163 = _2161 ? _2157 : _2162;
    assign _19 = host_pkt_wdata;
    assign _1523 = _1519 ? _19 : _1522;
    assign _20 = _1523;
    always @(posedge _412) begin
        if (_410)
            _1522 <= _1461;
        else
            _1522 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1842 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1842;
    always @(posedge _412) begin
        if (_410)
            f_pkt_wd1 <= _1461;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2142 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2142;
    always @(posedge _412) begin
        if (_410)
            f_pkt_wd0 <= _1461;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1819)
        0:
            _2157 <= f_pkt_wd0;
        1:
            _2157 <= f_pkt_wd1;
        2:
            _2157 <= _1522;
        default:
            _2157 <= _1522;
        endcase
    end
    assign _2156 = _405[127:120];
    assign _2154 = 4'b1111;
    assign _2153 = _2152[3:0];
    assign _2155 = _2153 == _2154;
    assign _2158 = _2155 ? _2157 : _2156;
    assign _2234 = { _2158,
                     _2163,
                     _2168,
                     _2173,
                     _2178,
                     _2183,
                     _2188,
                     _2193,
                     _2198,
                     _2203,
                     _2208,
                     _2213,
                     _2218,
                     _2223,
                     _2228,
                     _2233 };
    assign _2235 = f_store_we ? _17 : _2234;
    assign _2236 = f_store_we | f_rmw_go;
    assign _2290 = f_pkt_g0 | f_pkt_g1;
    assign _2301 = _2290 | f_pkt_gh;
    assign _2237 = f_fetch_rd | f_sweeping;
    assign _2302 = _2237 | _2301;
    assign _2317 = f_beat[1:0];
    assign _2318 = { _1436,
                     _2317 };
    assign _2315 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2310 = _2309[11:4];
    assign _2311 = f_store_we ? _29 : _2310;
    assign _2316 = f_sweeping ? _2315 : _2311;
    assign _2319 = f_fetch_rd ? _2318 : _2316;
    assign _2320 = { _1827,
                     _2127 };
    assign _2347 = _2323 ? _2346 : _2326;
    assign _33 = _2347;
    always @(posedge _412) begin
        if (_410)
            _2326 <= _1461;
        else
            _2326 <= _33;
    end
    assign _2402 = 3'b001;
    assign _2403 = _2401 ? _2402 : _2374;
    assign _2372 = 3'b100;
    assign _2371 = 3'b010;
    assign _2373 = f_lane0_out ? _2372 : _2371;
    assign _2374 = _2367 ? _2373 : _2370;
    assign _2404 = _2026 ? _2403 : _2374;
    assign _2406 = _2352 ? _1307 : _2404;
    assign _2408 = _2350 ? _1307 : _2406;
    assign _36 = _2408;
    always @(posedge _412) begin
        if (_410)
            _2370 <= _1307;
        else
            _2370 <= _36;
    end
    assign _2471 = { _834,
                     _837,
                     _840,
                     _843,
                     gnd,
                     _2370 };
    assign _2464 = _2462 ? _2402 : _2435;
    assign _2434 = f_lane1_out ? _2372 : _2371;
    assign _2435 = _2428 ? _2434 : _2431;
    assign _2465 = _1710 ? _2464 : _2435;
    assign _2467 = _2413 ? _1307 : _2465;
    assign _2469 = _2411 ? _1307 : _2467;
    assign _37 = _2469;
    always @(posedge _412) begin
        if (_410)
            _2431 <= _1307;
        else
            _2431 <= _37;
    end
    assign _2470 = { _848,
                     _851,
                     _854,
                     _857,
                     gnd,
                     _2431 };
    assign _2472 = { _2470,
                     _2471 };
    assign _2500 = 8'b00000001;
    assign _2501 = _2495 + _2500;
    assign _2497 = _2495 == _1459;
    assign _2498 = ~ _2497;
    assign _2489 = ~ g_rx_push_0;
    assign _2486 = _2103 == _1307;
    assign _2487 = ~ _2486;
    assign _2483 = _1847 | _834;
    assign _2480 = ~ _2070;
    assign _2481 = _2350 & _2480;
    assign _2482 = _2481 & _384;
    assign _2484 = _2482 & _2483;
    assign _2488 = _2484 & _2487;
    assign _2490 = _2488 & _2489;
    assign _2479 = _2475 & _2478;
    assign _2491 = _2479 | _2490;
    assign _2492 = _2491 | _74;
    assign _2499 = _2492 & _2498;
    assign _2502 = _2499 ? _2501 : _2495;
    assign _2504 = _44 ? _1461 : _2502;
    assign _39 = _2504;
    always @(posedge _412) begin
        if (_410)
            _2495 <= _1461;
        else
            _2495 <= _39;
    end
    assign _2540 = _2534 + _2500;
    assign _2536 = _2534 == _1459;
    assign _2537 = ~ _2536;
    assign _2528 = ~ g_rx_push;
    assign _2525 = _1787 == _1307;
    assign _2526 = ~ _2525;
    assign _2522 = _1528 | _848;
    assign _2519 = ~ _1754;
    assign _2520 = _2411 & _2519;
    assign _2521 = _2520 & _330;
    assign _2523 = _2521 & _2522;
    assign _2527 = _2523 & _2526;
    assign _2529 = _2527 & _2528;
    assign _2478 = _388 ? _2477 : _811;
    assign _2517 = _2514 & _2478;
    assign _2518 = _2516 | _2517;
    assign _2530 = _2518 | _2529;
    assign _2531 = _2530 | _73;
    assign _2538 = _2531 & _2537;
    assign _2541 = _2538 ? _2540 : _2534;
    assign _2543 = _44 ? _1461 : _2541;
    assign _40 = _2543;
    always @(posedge _412) begin
        if (_410)
            _2534 <= _1461;
        else
            _2534 <= _40;
    end
    assign _2600 = _2594 + _2500;
    assign _2596 = _2594 == _1459;
    assign _2597 = ~ _2596;
    assign _2590 = _2587 & _811;
    assign _2591 = _2589 | _2590;
    assign _2598 = _2591 & _2597;
    assign _2601 = _2598 ? _2600 : _2594;
    assign _2603 = _44 ? _1461 : _2601;
    assign _41 = _2603;
    always @(posedge _412) begin
        if (_410)
            _2594 <= _1461;
        else
            _2594 <= _41;
    end
    assign _2615 = _2609 + _2500;
    assign _2611 = _2609 == _1459;
    assign _2612 = ~ _2611;
    assign _2613 = _2606 & _2612;
    assign _2616 = _2613 ? _2615 : _2609;
    assign _2618 = _44 ? _1461 : _2616;
    assign _42 = _2618;
    always @(posedge _412) begin
        if (_410)
            _2609 <= _1461;
        else
            _2609 <= _42;
    end
    assign _2631 = _2625 + _2500;
    assign _2627 = _2625 == _1459;
    assign _2628 = ~ _2627;
    assign _2629 = _2622 & _2628;
    assign _2632 = _2629 ? _2631 : _2625;
    assign _44 = host_drop_clear;
    assign _2634 = _44 ? _1461 : _2632;
    assign _45 = _2634;
    always @(posedge _412) begin
        if (_410)
            _2625 <= _1461;
        else
            _2625 <= _45;
    end
    assign _2635 = { _2625,
                     _2609,
                     _2594,
                     _2534,
                     _2495 };
    assign _2686 = 1'b1;
    assign _2648 = f_act_en & _2647;
    assign _2682 = _2648 & _2681;
    assign _2687 = _2682 ? _2686 : _2685;
    assign _2689 = _62 ? _1299 : _2687;
    assign _47 = _2689;
    always @(posedge _412) begin
        if (_410)
            _2685 <= _1299;
        else
            _2685 <= _47;
    end
    assign _2693 = { _2273,
                     _2247 };
    assign _2754 = _2750 ? _2742 : _2753;
    assign _2756 = _62 ? _1307 : _2754;
    assign _52 = _2756;
    always @(posedge _412) begin
        if (_410)
            _2753 <= _1307;
        else
            _2753 <= _52;
    end
    assign _2749 = ~ _2748;
    assign _2739 = _2696 ? _2402 : _2371;
    assign _2735 = 3'b011;
    assign _2736 = _2709 ? _2735 : _2372;
    assign _2740 = _2704 ? _2739 : _2736;
    assign _2731 = 3'b101;
    assign _2730 = 3'b110;
    assign _2732 = _2723 ? _2731 : _2730;
    assign _2729 = 3'b111;
    assign _2733 = _2725 ? _2732 : _2729;
    assign _2741 = _2719 ? _2740 : _2733;
    assign _2724 = _184 & _388;
    assign _2720 = _313 | _60;
    assign _2721 = _2720 | _58;
    assign _2722 = _2721 | _264;
    assign _2723 = f_sweeping & _2722;
    assign _2725 = _2723 | _2724;
    assign _2726 = _2725 | _1515;
    assign _2715 = f_image_valid & _2714;
    assign _2716 = ~ _2715;
    assign _2717 = _426 & _2716;
    assign _2707 = _55[1:1];
    assign _2708 = _2707 & _2273;
    assign _55 = host_lane_we;
    assign _2705 = _55[0:0];
    assign _2706 = _2705 & _2247;
    assign _2709 = _2706 | _2708;
    assign _2718 = _2709 | _2717;
    assign _56 = _1432;
    always @(posedge _412) begin
        if (_410)
            _1445 <= _1299;
        else
            _1445 <= _56;
    end
    assign _2701 = _1432 | _1445;
    assign _2700 = _60 & _1486;
    assign _2702 = _2700 & _2701;
    assign _2698 = ~ _1486;
    assign _58 = host_cov_re;
    assign _60 = host_cov_we;
    assign _2697 = _60 | _58;
    assign _2699 = _2697 & _2698;
    assign _2703 = _2699 | _2702;
    assign _2695 = ~ _1486;
    assign _2694 = _313 | _310;
    assign _2696 = _2694 & _2695;
    assign _2704 = _2696 | _2703;
    assign _2719 = _2704 | _2718;
    assign _2727 = _2719 | _2726;
    assign _2742 = _2727 ? _2741 : _1307;
    assign _2744 = _2742 == _1307;
    assign _2745 = ~ _2744;
    assign _2750 = _2745 & _2749;
    assign _2758 = _2750 ? _2686 : _2748;
    assign _62 = host_err_clear;
    assign _2760 = _62 ? _1299 : _2758;
    assign _63 = _2760;
    always @(posedge _412) begin
        if (_410)
            _2748 <= _1299;
        else
            _2748 <= _63;
    end
    assign _65 = _1437;
    always @(posedge _412) begin
        if (_410)
            _1440 <= _1461;
        else
            _1440 <= _65;
    end
    assign _1437 = { _1436,
                     f_winner };
    assign _2620 = _1437 == _1440;
    assign _2621 = ~ _2620;
    assign _2761 = ~ _1432;
    assign _2762 = _1429 & _2761;
    assign _66 = _2762;
    always @(posedge _412) begin
        if (_410)
            _1432 <= _1299;
        else
            _1432 <= _66;
    end
    assign _68 = host_cover_en;
    assign _1429 = _1428 & _68;
    assign _2619 = _1429 & _1432;
    assign _2622 = _2619 & _2621;
    assign _2769 = _2622 ? _2686 : _2767;
    assign _2771 = _2764 ? _1299 : _2769;
    assign _69 = _2771;
    always @(posedge _412) begin
        if (_410)
            _2767 <= _1299;
        else
            _2767 <= _69;
    end
    assign _2606 = _113 & _2605;
    assign _2776 = _2606 ? _2686 : _2774;
    assign _2778 = _2764 ? _1299 : _2776;
    assign _71 = _2778;
    always @(posedge _412) begin
        if (_410)
            _2774 <= _1299;
        else
            _2774 <= _71;
    end
    assign _2779 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2779;
    assign _73 = f_pkt_drop1;
    assign _2781 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2781;
    assign _74 = f_pkt_drop0;
    assign _2788 = _74 | _73;
    assign _2786 = _389 & _2477;
    assign _2588 = ~ _2587;
    assign _2581 = _2546 & f_eng_push;
    assign _2589 = _2581 & _2588;
    assign _2515 = ~ _2514;
    assign _2511 = _2507 & _2510;
    assign _2516 = _2511 & _2515;
    assign _2783 = _2516 | _2589;
    assign _75 = _2783;
    assign _2784 = f_rx_push & _811;
    assign _2785 = _2784 | _75;
    assign _2787 = _2785 | _2786;
    assign _2789 = _2787 | _2788;
    assign _2794 = _2789 ? _2686 : _2792;
    assign _2796 = _2764 ? _1299 : _2794;
    assign _76 = _2796;
    always @(posedge _412) begin
        if (_410)
            _2792 <= _1299;
        else
            _2792 <= _76;
    end
    assign _2800 = _541[61:61];
    assign _2801 = f_entry_now & _2800;
    assign _2806 = _2801 ? _2686 : _2804;
    assign _80 = host_irq_ack;
    assign _2808 = _80 ? _1299 : _2806;
    assign _2810 = _2764 ? _1299 : _2808;
    assign _81 = _2810;
    always @(posedge _412) begin
        if (_410)
            _2804 <= _1299;
        else
            _2804 <= _81;
    end
    assign _2839 = f_policy == _2838;
    assign _2841 = _2839 ? _2686 : _2799;
    assign _2837 = f_policy == _3638;
    assign _2843 = _2837 ? _2686 : _2841;
    assign _2844 = f_viol_now ? _2843 : _2799;
    assign _2845 = _1428 ? _2799 : _2844;
    assign _2812 = _434 == _1453;
    assign _2846 = _2812 ? _2845 : _2799;
    assign _2848 = _2764 ? _1299 : _2846;
    assign _82 = _2848;
    always @(posedge _412) begin
        if (_410)
            _2799 <= _1299;
        else
            _2799 <= _82;
    end
    assign _2863 = ~ _2862;
    assign _84 = host_tx_wm;
    assign _2856 = { gnd,
                     _84 };
    assign _2857 = _2856 < _390;
    assign _2858 = ~ _2857;
    assign _86 = host_tx_wm_en;
    assign _2859 = _86 & _2858;
    assign _2851 = 5'b00001;
    assign _2849 = 5'b00000;
    assign _88 = host_rx_wm;
    assign _2850 = _88 == _2849;
    assign _2852 = _2850 ? _2851 : _88;
    assign _2853 = { gnd,
                     _2852 };
    assign _2854 = _180 < _2853;
    assign _2855 = ~ _2854;
    assign _2860 = _2855 | _2859;
    assign _2864 = _2860 | _2863;
    assign _2865 = _2864 | _2799;
    assign _2866 = _2865 | _2804;
    assign _91 = ram_cov_rdata;
    assign _2869 = 32'b00000000000000000000000000000000;
    assign _2867 = ~ f_sweeping;
    assign _2868 = _1486 & _2867;
    assign _2870 = _2868 ? _91 : _2869;
    assign _3420 = _2875 == _2729;
    assign _3421 = _2872 & _3420;
    assign _3418 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _412) begin
        if (_410)
            _3422 <= _3418;
        else
            if (_3421)
                _3422 <= _112;
    end
    assign _3414 = _2875 == _2730;
    assign _3415 = _2872 & _3414;
    always @(posedge _412) begin
        if (_410)
            _3416 <= _3418;
        else
            if (_3415)
                _3416 <= _112;
    end
    assign _3408 = _2875 == _2731;
    assign _3409 = _2872 & _3408;
    always @(posedge _412) begin
        if (_410)
            _3410 <= _3418;
        else
            if (_3409)
                _3410 <= _112;
    end
    assign _3402 = _2875 == _2372;
    assign _3403 = _2872 & _3402;
    always @(posedge _412) begin
        if (_410)
            _3404 <= _3418;
        else
            if (_3403)
                _3404 <= _112;
    end
    assign _3396 = _2875 == _2735;
    assign _3397 = _2872 & _3396;
    always @(posedge _412) begin
        if (_410)
            _3398 <= _3418;
        else
            if (_3397)
                _3398 <= _112;
    end
    assign _3390 = _2875 == _2371;
    assign _3391 = _2872 & _3390;
    always @(posedge _412) begin
        if (_410)
            _3392 <= _3418;
        else
            if (_3391)
                _3392 <= _112;
    end
    assign _3384 = _2875 == _2402;
    assign _3385 = _2872 & _3384;
    always @(posedge _412) begin
        if (_410)
            _3386 <= _3418;
        else
            if (_3385)
                _3386 <= _112;
    end
    assign _2877 = _2875 + _2402;
    assign _2878 = _2872 ? _2877 : _2875;
    assign _94 = _2878;
    always @(posedge _412) begin
        if (_410)
            _2875 <= _1307;
        else
            _2875 <= _94;
    end
    assign _3378 = _2875 == _1307;
    assign _3379 = _2872 & _3378;
    assign _3345 = _3236 - _3341;
    assign _2886 = 29'b11111111111111111111111111111;
    assign _2885 = 29'b00000000000000000000000000000;
    assign _2888 = 29'b00000000000000000000000000001;
    assign _2889 = ts_hi_m1 + _2888;
    assign _2882 = ts_reg[2:0];
    assign _2884 = _2882 == _2729;
    assign _2890 = _2884 ? _2889 : ts_hi_m1;
    assign _95 = _2890;
    always @(posedge _412) begin
        if (_410)
            ts_hi_m1 <= _2886;
        else
            ts_hi_m1 <= _95;
    end
    assign _3343 = ts_reg[31:3];
    assign _2908 = _2895 + _2402;
    assign _2904 = _2895 == _2729;
    assign _2905 = ~ _2904;
    assign _2902 = _911[0:0];
    assign _2906 = _2902 & _2905;
    assign _2909 = _2906 ? _2908 : _2895;
    assign _2899 = _911[0:0];
    assign _2900 = ~ _2899;
    assign _2897 = f_changed[0:0];
    assign _2896 = f_chg_now[0:0];
    assign _2898 = _2896 & _2897;
    assign _2901 = _2898 & _2900;
    assign _2911 = _2901 ? _2402 : _2909;
    assign _2892 = _434 == _1452;
    assign _2912 = _2892 ? _2911 : _2895;
    assign _96 = _2912;
    always @(posedge _412) begin
        if (_410)
            _2895 <= _1307;
        else
            _2895 <= _96;
    end
    assign _3334 = _911[0:0];
    assign _3336 = _3334 ? _2895 : _1307;
    assign _2929 = _2916 + _2402;
    assign _2925 = _2916 == _2729;
    assign _2926 = ~ _2925;
    assign _2923 = _911[1:1];
    assign _2927 = _2923 & _2926;
    assign _2930 = _2927 ? _2929 : _2916;
    assign _2920 = _911[1:1];
    assign _2921 = ~ _2920;
    assign _2918 = f_changed[1:1];
    assign _2917 = f_chg_now[1:1];
    assign _2919 = _2917 & _2918;
    assign _2922 = _2919 & _2921;
    assign _2932 = _2922 ? _2402 : _2930;
    assign _2913 = _434 == _1452;
    assign _2933 = _2913 ? _2932 : _2916;
    assign _97 = _2933;
    always @(posedge _412) begin
        if (_410)
            _2916 <= _1307;
        else
            _2916 <= _97;
    end
    assign _3331 = _911[1:1];
    assign _3333 = _3331 ? _2916 : _1307;
    assign _3337 = _3293 ? _3336 : _3333;
    assign _2950 = _2937 + _2402;
    assign _2946 = _2937 == _2729;
    assign _2947 = ~ _2946;
    assign _2944 = _911[2:2];
    assign _2948 = _2944 & _2947;
    assign _2951 = _2948 ? _2950 : _2937;
    assign _2941 = _911[2:2];
    assign _2942 = ~ _2941;
    assign _2939 = f_changed[2:2];
    assign _2938 = f_chg_now[2:2];
    assign _2940 = _2938 & _2939;
    assign _2943 = _2940 & _2942;
    assign _2953 = _2943 ? _2402 : _2951;
    assign _2934 = _434 == _1452;
    assign _2954 = _2934 ? _2953 : _2937;
    assign _98 = _2954;
    always @(posedge _412) begin
        if (_410)
            _2937 <= _1307;
        else
            _2937 <= _98;
    end
    assign _3327 = _911[2:2];
    assign _3329 = _3327 ? _2937 : _1307;
    assign _2971 = _2958 + _2402;
    assign _2967 = _2958 == _2729;
    assign _2968 = ~ _2967;
    assign _2965 = _911[3:3];
    assign _2969 = _2965 & _2968;
    assign _2972 = _2969 ? _2971 : _2958;
    assign _2962 = _911[3:3];
    assign _2963 = ~ _2962;
    assign _2960 = f_changed[3:3];
    assign _2959 = f_chg_now[3:3];
    assign _2961 = _2959 & _2960;
    assign _2964 = _2961 & _2963;
    assign _2974 = _2964 ? _2402 : _2972;
    assign _2955 = _434 == _1452;
    assign _2975 = _2955 ? _2974 : _2958;
    assign _99 = _2975;
    always @(posedge _412) begin
        if (_410)
            _2958 <= _1307;
        else
            _2958 <= _99;
    end
    assign _3324 = _911[3:3];
    assign _3326 = _3324 ? _2958 : _1307;
    assign _3330 = _3296 ? _3329 : _3326;
    assign _3338 = _3295 ? _3337 : _3330;
    assign _2992 = _2979 + _2402;
    assign _2988 = _2979 == _2729;
    assign _2989 = ~ _2988;
    assign _2986 = _911[4:4];
    assign _2990 = _2986 & _2989;
    assign _2993 = _2990 ? _2992 : _2979;
    assign _2983 = _911[4:4];
    assign _2984 = ~ _2983;
    assign _2981 = f_changed[4:4];
    assign _2980 = f_chg_now[4:4];
    assign _2982 = _2980 & _2981;
    assign _2985 = _2982 & _2984;
    assign _2995 = _2985 ? _2402 : _2993;
    assign _2976 = _434 == _1452;
    assign _2996 = _2976 ? _2995 : _2979;
    assign _100 = _2996;
    always @(posedge _412) begin
        if (_410)
            _2979 <= _1307;
        else
            _2979 <= _100;
    end
    assign _3319 = _911[4:4];
    assign _3321 = _3319 ? _2979 : _1307;
    assign _3013 = _3000 + _2402;
    assign _3009 = _3000 == _2729;
    assign _3010 = ~ _3009;
    assign _3007 = _911[5:5];
    assign _3011 = _3007 & _3010;
    assign _3014 = _3011 ? _3013 : _3000;
    assign _3004 = _911[5:5];
    assign _3005 = ~ _3004;
    assign _3002 = f_changed[5:5];
    assign _3001 = f_chg_now[5:5];
    assign _3003 = _3001 & _3002;
    assign _3006 = _3003 & _3005;
    assign _3016 = _3006 ? _2402 : _3014;
    assign _2997 = _434 == _1452;
    assign _3017 = _2997 ? _3016 : _3000;
    assign _101 = _3017;
    always @(posedge _412) begin
        if (_410)
            _3000 <= _1307;
        else
            _3000 <= _101;
    end
    assign _3316 = _911[5:5];
    assign _3318 = _3316 ? _3000 : _1307;
    assign _3322 = _3300 ? _3321 : _3318;
    assign _3034 = _3021 + _2402;
    assign _3030 = _3021 == _2729;
    assign _3031 = ~ _3030;
    assign _3028 = _911[6:6];
    assign _3032 = _3028 & _3031;
    assign _3035 = _3032 ? _3034 : _3021;
    assign _3025 = _911[6:6];
    assign _3026 = ~ _3025;
    assign _3023 = f_changed[6:6];
    assign _3022 = f_chg_now[6:6];
    assign _3024 = _3022 & _3023;
    assign _3027 = _3024 & _3026;
    assign _3037 = _3027 ? _2402 : _3035;
    assign _3018 = _434 == _1452;
    assign _3038 = _3018 ? _3037 : _3021;
    assign _102 = _3038;
    always @(posedge _412) begin
        if (_410)
            _3021 <= _1307;
        else
            _3021 <= _102;
    end
    assign _3312 = _911[6:6];
    assign _3314 = _3312 ? _3021 : _1307;
    assign _3055 = _3042 + _2402;
    assign _3051 = _3042 == _2729;
    assign _3052 = ~ _3051;
    assign _3049 = _911[7:7];
    assign _3053 = _3049 & _3052;
    assign _3056 = _3053 ? _3055 : _3042;
    assign _3046 = _911[7:7];
    assign _3047 = ~ _3046;
    assign _3044 = f_changed[7:7];
    assign _3043 = f_chg_now[7:7];
    assign _3045 = _3043 & _3044;
    assign _3048 = _3045 & _3047;
    assign _3058 = _3048 ? _2402 : _3056;
    assign _3039 = _434 == _1452;
    assign _3059 = _3039 ? _3058 : _3042;
    assign _103 = _3059;
    always @(posedge _412) begin
        if (_410)
            _3042 <= _1307;
        else
            _3042 <= _103;
    end
    assign _3309 = _911[7:7];
    assign _3311 = _3309 ? _3042 : _1307;
    assign _3315 = _3303 ? _3314 : _3311;
    assign _3323 = _3302 ? _3322 : _3315;
    assign _3339 = _3299 ? _3338 : _3323;
    assign _3304 = _940[7:7];
    assign _3303 = _940[6:6];
    assign _3305 = _3303 | _3304;
    assign _3301 = _940[5:5];
    assign _3300 = _940[4:4];
    assign _3302 = _3300 | _3301;
    assign _3306 = _3302 | _3305;
    assign _3297 = _940[3:3];
    assign _3296 = _940[2:2];
    assign _3298 = _3296 | _3297;
    assign _3294 = _940[1:1];
    assign _3293 = _940[0:0];
    assign _3295 = _3293 | _3294;
    assign _3299 = _3295 | _3298;
    assign _3307 = _3299 | _3306;
    assign _3340 = _3307 ? _3339 : _1307;
    assign _3077 = _3064 + _2402;
    assign _3073 = _3064 == _2729;
    assign _3074 = ~ _3073;
    assign _3071 = f_changed[0:0];
    assign _3075 = _3071 & _3074;
    assign _3078 = _3075 ? _3077 : _3064;
    assign _3068 = f_changed[0:0];
    assign _3069 = ~ _3068;
    assign _3067 = f_chg_now[0:0];
    assign _3070 = _3067 & _3069;
    assign _3080 = _3070 ? _2402 : _3078;
    assign _3061 = _434 == _1453;
    assign _3066 = _3061 ? _1307 : _3064;
    assign _3060 = _434 == _1452;
    assign _3081 = _3060 ? _3080 : _3066;
    assign _104 = _3081;
    always @(posedge _412) begin
        if (_410)
            _3064 <= _1307;
        else
            _3064 <= _104;
    end
    assign _3282 = f_watch[0:0];
    assign _3281 = f_changed[0:0];
    assign _3283 = _3281 & _3282;
    assign _3285 = _3283 ? _3064 : _1307;
    assign _3099 = _3086 + _2402;
    assign _3095 = _3086 == _2729;
    assign _3096 = ~ _3095;
    assign _3093 = f_changed[1:1];
    assign _3097 = _3093 & _3096;
    assign _3100 = _3097 ? _3099 : _3086;
    assign _3090 = f_changed[1:1];
    assign _3091 = ~ _3090;
    assign _3089 = f_chg_now[1:1];
    assign _3092 = _3089 & _3091;
    assign _3102 = _3092 ? _2402 : _3100;
    assign _3083 = _434 == _1453;
    assign _3088 = _3083 ? _1307 : _3086;
    assign _3082 = _434 == _1452;
    assign _3103 = _3082 ? _3102 : _3088;
    assign _105 = _3103;
    always @(posedge _412) begin
        if (_410)
            _3086 <= _1307;
        else
            _3086 <= _105;
    end
    assign _3277 = f_watch[1:1];
    assign _3276 = f_changed[1:1];
    assign _3278 = _3276 & _3277;
    assign _3280 = _3278 ? _3086 : _1307;
    assign _3286 = _3280 < _3285;
    assign _3287 = _3286 ? _3285 : _3280;
    assign _3121 = _3108 + _2402;
    assign _3117 = _3108 == _2729;
    assign _3118 = ~ _3117;
    assign _3115 = f_changed[2:2];
    assign _3119 = _3115 & _3118;
    assign _3122 = _3119 ? _3121 : _3108;
    assign _3112 = f_changed[2:2];
    assign _3113 = ~ _3112;
    assign _3111 = f_chg_now[2:2];
    assign _3114 = _3111 & _3113;
    assign _3124 = _3114 ? _2402 : _3122;
    assign _3105 = _434 == _1453;
    assign _3110 = _3105 ? _1307 : _3108;
    assign _3104 = _434 == _1452;
    assign _3125 = _3104 ? _3124 : _3110;
    assign _106 = _3125;
    always @(posedge _412) begin
        if (_410)
            _3108 <= _1307;
        else
            _3108 <= _106;
    end
    assign _3270 = f_watch[2:2];
    assign _3269 = f_changed[2:2];
    assign _3271 = _3269 & _3270;
    assign _3273 = _3271 ? _3108 : _1307;
    assign _3143 = _3130 + _2402;
    assign _3139 = _3130 == _2729;
    assign _3140 = ~ _3139;
    assign _3137 = f_changed[3:3];
    assign _3141 = _3137 & _3140;
    assign _3144 = _3141 ? _3143 : _3130;
    assign _3134 = f_changed[3:3];
    assign _3135 = ~ _3134;
    assign _3133 = f_chg_now[3:3];
    assign _3136 = _3133 & _3135;
    assign _3146 = _3136 ? _2402 : _3144;
    assign _3127 = _434 == _1453;
    assign _3132 = _3127 ? _1307 : _3130;
    assign _3126 = _434 == _1452;
    assign _3147 = _3126 ? _3146 : _3132;
    assign _107 = _3147;
    always @(posedge _412) begin
        if (_410)
            _3130 <= _1307;
        else
            _3130 <= _107;
    end
    assign _3265 = f_watch[3:3];
    assign _3264 = f_changed[3:3];
    assign _3266 = _3264 & _3265;
    assign _3268 = _3266 ? _3130 : _1307;
    assign _3274 = _3268 < _3273;
    assign _3275 = _3274 ? _3273 : _3268;
    assign _3288 = _3275 < _3287;
    assign _3289 = _3288 ? _3287 : _3275;
    assign _3165 = _3152 + _2402;
    assign _3161 = _3152 == _2729;
    assign _3162 = ~ _3161;
    assign _3159 = f_changed[4:4];
    assign _3163 = _3159 & _3162;
    assign _3166 = _3163 ? _3165 : _3152;
    assign _3156 = f_changed[4:4];
    assign _3157 = ~ _3156;
    assign _3155 = f_chg_now[4:4];
    assign _3158 = _3155 & _3157;
    assign _3168 = _3158 ? _2402 : _3166;
    assign _3149 = _434 == _1453;
    assign _3154 = _3149 ? _1307 : _3152;
    assign _3148 = _434 == _1452;
    assign _3169 = _3148 ? _3168 : _3154;
    assign _108 = _3169;
    always @(posedge _412) begin
        if (_410)
            _3152 <= _1307;
        else
            _3152 <= _108;
    end
    assign _3256 = f_watch[4:4];
    assign _3255 = f_changed[4:4];
    assign _3257 = _3255 & _3256;
    assign _3259 = _3257 ? _3152 : _1307;
    assign _3187 = _3174 + _2402;
    assign _3183 = _3174 == _2729;
    assign _3184 = ~ _3183;
    assign _3181 = f_changed[5:5];
    assign _3185 = _3181 & _3184;
    assign _3188 = _3185 ? _3187 : _3174;
    assign _3178 = f_changed[5:5];
    assign _3179 = ~ _3178;
    assign _3177 = f_chg_now[5:5];
    assign _3180 = _3177 & _3179;
    assign _3190 = _3180 ? _2402 : _3188;
    assign _3171 = _434 == _1453;
    assign _3176 = _3171 ? _1307 : _3174;
    assign _3170 = _434 == _1452;
    assign _3191 = _3170 ? _3190 : _3176;
    assign _109 = _3191;
    always @(posedge _412) begin
        if (_410)
            _3174 <= _1307;
        else
            _3174 <= _109;
    end
    assign _3251 = f_watch[5:5];
    assign _3250 = f_changed[5:5];
    assign _3252 = _3250 & _3251;
    assign _3254 = _3252 ? _3174 : _1307;
    assign _3260 = _3254 < _3259;
    assign _3261 = _3260 ? _3259 : _3254;
    assign _3209 = _3196 + _2402;
    assign _3205 = _3196 == _2729;
    assign _3206 = ~ _3205;
    assign _3203 = f_changed[6:6];
    assign _3207 = _3203 & _3206;
    assign _3210 = _3207 ? _3209 : _3196;
    assign _3200 = f_changed[6:6];
    assign _3201 = ~ _3200;
    assign _3199 = f_chg_now[6:6];
    assign _3202 = _3199 & _3201;
    assign _3212 = _3202 ? _2402 : _3210;
    assign _3193 = _434 == _1453;
    assign _3198 = _3193 ? _1307 : _3196;
    assign _3192 = _434 == _1452;
    assign _3213 = _3192 ? _3212 : _3198;
    assign _110 = _3213;
    always @(posedge _412) begin
        if (_410)
            _3196 <= _1307;
        else
            _3196 <= _110;
    end
    assign _3244 = f_watch[6:6];
    assign _3243 = f_changed[6:6];
    assign _3245 = _3243 & _3244;
    assign _3247 = _3245 ? _3196 : _1307;
    assign _3231 = _3218 + _2402;
    assign _3227 = _3218 == _2729;
    assign _3228 = ~ _3227;
    assign _3225 = f_changed[7:7];
    assign _3229 = _3225 & _3228;
    assign _3232 = _3229 ? _3231 : _3218;
    assign _3222 = f_changed[7:7];
    assign _3223 = ~ _3222;
    assign _3221 = f_chg_now[7:7];
    assign _3224 = _3221 & _3223;
    assign _3234 = _3224 ? _2402 : _3232;
    assign _3215 = _434 == _1453;
    assign _3220 = _3215 ? _1307 : _3218;
    assign _3214 = _434 == _1452;
    assign _3235 = _3214 ? _3234 : _3220;
    assign _111 = _3235;
    always @(posedge _412) begin
        if (_410)
            _3218 <= _1307;
        else
            _3218 <= _111;
    end
    assign _3239 = f_watch[7:7];
    assign _3238 = f_changed[7:7];
    assign _3240 = _3238 & _3239;
    assign _3242 = _3240 ? _3218 : _1307;
    assign _3248 = _3242 < _3247;
    assign _3249 = _3248 ? _3247 : _3242;
    assign _3262 = _3249 < _3261;
    assign _3263 = _3262 ? _3261 : _3249;
    assign _3290 = _3263 < _3289;
    assign _3291 = _3290 ? _3289 : _3263;
    assign _3292 = f_unexp_now ? _3291 : _1307;
    assign _3341 = f_amb_now ? _3340 : _3292;
    assign _3236 = ts_reg[2:0];
    assign _3342 = _3236 < _3341;
    assign _3344 = _3342 ? ts_hi_m1 : _3343;
    assign _3346 = { _3344,
                     _3345 };
    assign _3350 = { _3346,
                     _1436,
                     _3349,
                     _457 };
    always @(posedge _412) begin
        if (_410)
            _3353 <= _3418;
        else
            _3353 <= _3350;
    end
    assign _112 = _3353;
    always @(posedge _412) begin
        if (_410)
            _3380 <= _3418;
        else
            if (_3379)
                _3380 <= _112;
    end
    assign _3373 = _3371 + _2402;
    assign _3363 = _114 + _2225;
    assign _3361 = _114 - _2225;
    assign _3364 = _2872 ? _3363 : _3361;
    assign _2605 = _114 == _2190;
    assign _2871 = ~ _2605;
    always @(posedge _412) begin
        if (_410)
            _3356 <= _1299;
        else
            _3356 <= f_viol_now;
    end
    assign _113 = _3356;
    assign _2872 = _113 & _2871;
    assign _3359 = _2872 ^ _3358;
    assign _3365 = _3359 ? _3364 : _114;
    always @(posedge _412) begin
        if (_410)
            _3368 <= _2230;
        else
            _3368 <= _3365;
    end
    assign _114 = _3368;
    assign _2862 = _114 == _2230;
    assign _3357 = ~ _2862;
    assign _116 = host_vlog_pop;
    assign _3358 = _116 & _3357;
    assign _3374 = _3358 ? _3373 : _3371;
    assign _117 = _3374;
    always @(posedge _412) begin
        if (_410)
            _3371 <= _1307;
        else
            _3371 <= _117;
    end
    always @* begin
        case (_3371)
        0:
            _3423 <= _3380;
        1:
            _3423 <= _3386;
        2:
            _3423 <= _3392;
        3:
            _3423 <= _3398;
        4:
            _3423 <= _3404;
        5:
            _3423 <= _3410;
        6:
            _3423 <= _3416;
        default:
            _3423 <= _3422;
        endcase
    end
    assign _3630 = 5'b11111;
    assign _3631 = _3430 == _3630;
    assign _3632 = _3427 & _3631;
    always @(posedge _412) begin
        if (_410)
            _3633 <= _1461;
        else
            if (_3632)
                _3633 <= _215;
    end
    assign _3624 = 5'b11110;
    assign _3625 = _3430 == _3624;
    assign _3626 = _3427 & _3625;
    always @(posedge _412) begin
        if (_410)
            _3627 <= _1461;
        else
            if (_3626)
                _3627 <= _215;
    end
    assign _3618 = 5'b11101;
    assign _3619 = _3430 == _3618;
    assign _3620 = _3427 & _3619;
    always @(posedge _412) begin
        if (_410)
            _3621 <= _1461;
        else
            if (_3620)
                _3621 <= _215;
    end
    assign _3612 = 5'b11100;
    assign _3613 = _3430 == _3612;
    assign _3614 = _3427 & _3613;
    always @(posedge _412) begin
        if (_410)
            _3615 <= _1461;
        else
            if (_3614)
                _3615 <= _215;
    end
    assign _3606 = 5'b11011;
    assign _3607 = _3430 == _3606;
    assign _3608 = _3427 & _3607;
    always @(posedge _412) begin
        if (_410)
            _3609 <= _1461;
        else
            if (_3608)
                _3609 <= _215;
    end
    assign _3600 = 5'b11010;
    assign _3601 = _3430 == _3600;
    assign _3602 = _3427 & _3601;
    always @(posedge _412) begin
        if (_410)
            _3603 <= _1461;
        else
            if (_3602)
                _3603 <= _215;
    end
    assign _3594 = 5'b11001;
    assign _3595 = _3430 == _3594;
    assign _3596 = _3427 & _3595;
    always @(posedge _412) begin
        if (_410)
            _3597 <= _1461;
        else
            if (_3596)
                _3597 <= _215;
    end
    assign _3588 = 5'b11000;
    assign _3589 = _3430 == _3588;
    assign _3590 = _3427 & _3589;
    always @(posedge _412) begin
        if (_410)
            _3591 <= _1461;
        else
            if (_3590)
                _3591 <= _215;
    end
    assign _3582 = 5'b10111;
    assign _3583 = _3430 == _3582;
    assign _3584 = _3427 & _3583;
    always @(posedge _412) begin
        if (_410)
            _3585 <= _1461;
        else
            if (_3584)
                _3585 <= _215;
    end
    assign _3576 = 5'b10110;
    assign _3577 = _3430 == _3576;
    assign _3578 = _3427 & _3577;
    always @(posedge _412) begin
        if (_410)
            _3579 <= _1461;
        else
            if (_3578)
                _3579 <= _215;
    end
    assign _3570 = 5'b10101;
    assign _3571 = _3430 == _3570;
    assign _3572 = _3427 & _3571;
    always @(posedge _412) begin
        if (_410)
            _3573 <= _1461;
        else
            if (_3572)
                _3573 <= _215;
    end
    assign _3564 = 5'b10100;
    assign _3565 = _3430 == _3564;
    assign _3566 = _3427 & _3565;
    always @(posedge _412) begin
        if (_410)
            _3567 <= _1461;
        else
            if (_3566)
                _3567 <= _215;
    end
    assign _3558 = 5'b10011;
    assign _3559 = _3430 == _3558;
    assign _3560 = _3427 & _3559;
    always @(posedge _412) begin
        if (_410)
            _3561 <= _1461;
        else
            if (_3560)
                _3561 <= _215;
    end
    assign _3552 = 5'b10010;
    assign _3553 = _3430 == _3552;
    assign _3554 = _3427 & _3553;
    always @(posedge _412) begin
        if (_410)
            _3555 <= _1461;
        else
            if (_3554)
                _3555 <= _215;
    end
    assign _3546 = 5'b10001;
    assign _3547 = _3430 == _3546;
    assign _3548 = _3427 & _3547;
    always @(posedge _412) begin
        if (_410)
            _3549 <= _1461;
        else
            if (_3548)
                _3549 <= _215;
    end
    assign _3540 = 5'b10000;
    assign _3541 = _3430 == _3540;
    assign _3542 = _3427 & _3541;
    always @(posedge _412) begin
        if (_410)
            _3543 <= _1461;
        else
            if (_3542)
                _3543 <= _215;
    end
    assign _3534 = 5'b01111;
    assign _3535 = _3430 == _3534;
    assign _3536 = _3427 & _3535;
    always @(posedge _412) begin
        if (_410)
            _3537 <= _1461;
        else
            if (_3536)
                _3537 <= _215;
    end
    assign _3528 = 5'b01110;
    assign _3529 = _3430 == _3528;
    assign _3530 = _3427 & _3529;
    always @(posedge _412) begin
        if (_410)
            _3531 <= _1461;
        else
            if (_3530)
                _3531 <= _215;
    end
    assign _3522 = 5'b01101;
    assign _3523 = _3430 == _3522;
    assign _3524 = _3427 & _3523;
    always @(posedge _412) begin
        if (_410)
            _3525 <= _1461;
        else
            if (_3524)
                _3525 <= _215;
    end
    assign _3516 = 5'b01100;
    assign _3517 = _3430 == _3516;
    assign _3518 = _3427 & _3517;
    always @(posedge _412) begin
        if (_410)
            _3519 <= _1461;
        else
            if (_3518)
                _3519 <= _215;
    end
    assign _3510 = 5'b01011;
    assign _3511 = _3430 == _3510;
    assign _3512 = _3427 & _3511;
    always @(posedge _412) begin
        if (_410)
            _3513 <= _1461;
        else
            if (_3512)
                _3513 <= _215;
    end
    assign _3504 = 5'b01010;
    assign _3505 = _3430 == _3504;
    assign _3506 = _3427 & _3505;
    always @(posedge _412) begin
        if (_410)
            _3507 <= _1461;
        else
            if (_3506)
                _3507 <= _215;
    end
    assign _3498 = 5'b01001;
    assign _3499 = _3430 == _3498;
    assign _3500 = _3427 & _3499;
    always @(posedge _412) begin
        if (_410)
            _3501 <= _1461;
        else
            if (_3500)
                _3501 <= _215;
    end
    assign _3492 = 5'b01000;
    assign _3493 = _3430 == _3492;
    assign _3494 = _3427 & _3493;
    always @(posedge _412) begin
        if (_410)
            _3495 <= _1461;
        else
            if (_3494)
                _3495 <= _215;
    end
    assign _3486 = 5'b00111;
    assign _3487 = _3430 == _3486;
    assign _3488 = _3427 & _3487;
    always @(posedge _412) begin
        if (_410)
            _3489 <= _1461;
        else
            if (_3488)
                _3489 <= _215;
    end
    assign _3480 = 5'b00110;
    assign _3481 = _3430 == _3480;
    assign _3482 = _3427 & _3481;
    always @(posedge _412) begin
        if (_410)
            _3483 <= _1461;
        else
            if (_3482)
                _3483 <= _215;
    end
    assign _3474 = 5'b00101;
    assign _3475 = _3430 == _3474;
    assign _3476 = _3427 & _3475;
    always @(posedge _412) begin
        if (_410)
            _3477 <= _1461;
        else
            if (_3476)
                _3477 <= _215;
    end
    assign _3468 = 5'b00100;
    assign _3469 = _3430 == _3468;
    assign _3470 = _3427 & _3469;
    always @(posedge _412) begin
        if (_410)
            _3471 <= _1461;
        else
            if (_3470)
                _3471 <= _215;
    end
    assign _3462 = 5'b00011;
    assign _3463 = _3430 == _3462;
    assign _3464 = _3427 & _3463;
    always @(posedge _412) begin
        if (_410)
            _3465 <= _1461;
        else
            if (_3464)
                _3465 <= _215;
    end
    assign _3456 = 5'b00010;
    assign _3457 = _3430 == _3456;
    assign _3458 = _3427 & _3457;
    always @(posedge _412) begin
        if (_410)
            _3459 <= _1461;
        else
            if (_3458)
                _3459 <= _215;
    end
    assign _3451 = _3430 == _2851;
    assign _3452 = _3427 & _3451;
    always @(posedge _412) begin
        if (_410)
            _3453 <= _1461;
        else
            if (_3452)
                _3453 <= _215;
    end
    assign _3432 = _3430 + _2851;
    assign _3433 = _3427 ? _3432 : _3430;
    assign _120 = _3433;
    always @(posedge _412) begin
        if (_410)
            _3430 <= _2849;
        else
            _3430 <= _120;
    end
    assign _3445 = _3430 == _2849;
    assign _3446 = _3427 & _3445;
    always @(posedge _412) begin
        if (_410)
            _3447 <= _1461;
        else
            if (_3446)
                _3447 <= _215;
    end
    assign _3440 = _3438 + _2851;
    assign _3441 = _3435 ? _3440 : _3438;
    assign _121 = _3441;
    always @(posedge _412) begin
        if (_410)
            _3438 <= _2849;
        else
            _3438 <= _121;
    end
    always @* begin
        case (_3438)
        0:
            _3634 <= _3447;
        1:
            _3634 <= _3453;
        2:
            _3634 <= _3459;
        3:
            _3634 <= _3465;
        4:
            _3634 <= _3471;
        5:
            _3634 <= _3477;
        6:
            _3634 <= _3483;
        7:
            _3634 <= _3489;
        8:
            _3634 <= _3495;
        9:
            _3634 <= _3501;
        10:
            _3634 <= _3507;
        11:
            _3634 <= _3513;
        12:
            _3634 <= _3519;
        13:
            _3634 <= _3525;
        14:
            _3634 <= _3531;
        15:
            _3634 <= _3537;
        16:
            _3634 <= _3543;
        17:
            _3634 <= _3549;
        18:
            _3634 <= _3555;
        19:
            _3634 <= _3561;
        20:
            _3634 <= _3567;
        21:
            _3634 <= _3573;
        22:
            _3634 <= _3579;
        23:
            _3634 <= _3585;
        24:
            _3634 <= _3591;
        25:
            _3634 <= _3597;
        26:
            _3634 <= _3603;
        27:
            _3634 <= _3609;
        28:
            _3634 <= _3615;
        29:
            _3634 <= _3621;
        30:
            _3634 <= _3627;
        default:
            _3634 <= _3633;
        endcase
    end
    assign _3635 = 32'b00000000000000000000000000000001;
    assign _3636 = ts_reg + _3635;
    assign _125 = _3636;
    always @(posedge _412) begin
        if (_410)
            ts_reg <= _2869;
        else
            ts_reg <= _125;
    end
    assign _3638 = 2'b00;
    assign _3347 = { _2826,
                     f_unexp_now };
    assign _3349 = f_amb_now ? _3638 : _3347;
    always @(posedge _412) begin
        if (_410)
            _3639 <= _3638;
        else
            _3639 <= _3349;
    end
    always @(posedge _412) begin
        if (_410)
            _3642 <= _1299;
        else
            _3642 <= f_viol_now;
    end
    always @(posedge _412) begin
        if (_410)
            _3645 <= _3638;
        else
            _3645 <= f_winner;
    end
    always @(posedge _412) begin
        if (_410)
            _3648 <= _1299;
        else
            _3648 <= _1428;
    end
    assign _3649 = _541[60:60];
    assign _3650 = f_in_eval & _3649;
    assign _3651 = ~ _1486;
    assign _3792 = _138 & _3791;
    assign _3793 = ~ _3792;
    assign _3673 = _541[23:16];
    assign _3671 = _934[86:79];
    assign _3670 = _928[86:79];
    assign _3669 = _922[86:79];
    assign _3668 = _450[86:79];
    always @* begin
        case (f_winner)
        0:
            _3672 <= _3668;
        1:
            _3672 <= _3669;
        2:
            _3672 <= _3670;
        default:
            _3672 <= _3671;
        endcase
    end
    assign _3674 = f_entry_now ? _3673 : _3672;
    assign _3675 = _3674 & _3665;
    assign _3666 = ~ _3665;
    assign _3667 = f_poe & _3666;
    assign _3676 = _3667 | _3675;
    assign _3710 = _3676 | _3709;
    assign _3711 = _3655 ? _3710 : f_poe;
    assign _3713 = _419 ? _1461 : _3711;
    assign _3715 = _2764 ? _1461 : _3713;
    assign _135 = _3715;
    always @(posedge _412) begin
        if (_410)
            f_poe <= _1461;
        else
            f_poe <= _135;
    end
    assign _3794 = f_poe & _3793;
    assign _138 = host_open_drain;
    assign _5728 = ~ _138;
    assign _3789 = f_lane1_out & _3783;
    assign _3788 = ~ f_lane1_out;
    assign _3786 = ~ f_lane0_out;
    assign _3787 = _3786 & _3783;
    assign _3785 = f_lane0_out & _3783;
    assign _3784 = ~ f_lane0_out;
    assign _3783 = f_pout[0:0];
    assign _3782 = _429[2:0];
    always @* begin
        case (_3782)
        0:
            _3790 <= _3783;
        1:
            _3790 <= f_lane0_out;
        2:
            _3790 <= _3784;
        3:
            _3790 <= _3785;
        4:
            _3790 <= _3787;
        5:
            _3790 <= f_lane1_out;
        6:
            _3790 <= _3788;
        default:
            _3790 <= _3789;
        endcase
    end
    assign _3780 = f_lane1_out & _3774;
    assign _3779 = ~ f_lane1_out;
    assign _3777 = ~ f_lane0_out;
    assign _3778 = _3777 & _3774;
    assign _3776 = f_lane0_out & _3774;
    assign _3775 = ~ f_lane0_out;
    assign _3774 = f_pout[1:1];
    assign _3773 = _429[5:3];
    always @* begin
        case (_3773)
        0:
            _3781 <= _3774;
        1:
            _3781 <= f_lane0_out;
        2:
            _3781 <= _3775;
        3:
            _3781 <= _3776;
        4:
            _3781 <= _3778;
        5:
            _3781 <= f_lane1_out;
        6:
            _3781 <= _3779;
        default:
            _3781 <= _3780;
        endcase
    end
    assign _3771 = f_lane1_out & _3765;
    assign _3770 = ~ f_lane1_out;
    assign _3768 = ~ f_lane0_out;
    assign _3769 = _3768 & _3765;
    assign _3767 = f_lane0_out & _3765;
    assign _3766 = ~ f_lane0_out;
    assign _3765 = f_pout[2:2];
    assign _3764 = _429[8:6];
    always @* begin
        case (_3764)
        0:
            _3772 <= _3765;
        1:
            _3772 <= f_lane0_out;
        2:
            _3772 <= _3766;
        3:
            _3772 <= _3767;
        4:
            _3772 <= _3769;
        5:
            _3772 <= f_lane1_out;
        6:
            _3772 <= _3770;
        default:
            _3772 <= _3771;
        endcase
    end
    assign _3762 = f_lane1_out & _3756;
    assign _3761 = ~ f_lane1_out;
    assign _3759 = ~ f_lane0_out;
    assign _3760 = _3759 & _3756;
    assign _3758 = f_lane0_out & _3756;
    assign _3757 = ~ f_lane0_out;
    assign _3756 = f_pout[3:3];
    assign _3755 = _429[11:9];
    always @* begin
        case (_3755)
        0:
            _3763 <= _3756;
        1:
            _3763 <= f_lane0_out;
        2:
            _3763 <= _3757;
        3:
            _3763 <= _3758;
        4:
            _3763 <= _3760;
        5:
            _3763 <= f_lane1_out;
        6:
            _3763 <= _3761;
        default:
            _3763 <= _3762;
        endcase
    end
    assign _3753 = f_lane1_out & _3747;
    assign _3752 = ~ f_lane1_out;
    assign _3750 = ~ f_lane0_out;
    assign _3751 = _3750 & _3747;
    assign _3749 = f_lane0_out & _3747;
    assign _3748 = ~ f_lane0_out;
    assign _3747 = f_pout[4:4];
    assign _3746 = _429[14:12];
    always @* begin
        case (_3746)
        0:
            _3754 <= _3747;
        1:
            _3754 <= f_lane0_out;
        2:
            _3754 <= _3748;
        3:
            _3754 <= _3749;
        4:
            _3754 <= _3751;
        5:
            _3754 <= f_lane1_out;
        6:
            _3754 <= _3752;
        default:
            _3754 <= _3753;
        endcase
    end
    assign _3744 = f_lane1_out & _3738;
    assign _3743 = ~ f_lane1_out;
    assign _3741 = ~ f_lane0_out;
    assign _3742 = _3741 & _3738;
    assign _3740 = f_lane0_out & _3738;
    assign _3739 = ~ f_lane0_out;
    assign _3738 = f_pout[5:5];
    assign _3737 = _429[17:15];
    always @* begin
        case (_3737)
        0:
            _3745 <= _3738;
        1:
            _3745 <= f_lane0_out;
        2:
            _3745 <= _3739;
        3:
            _3745 <= _3740;
        4:
            _3745 <= _3742;
        5:
            _3745 <= f_lane1_out;
        6:
            _3745 <= _3743;
        default:
            _3745 <= _3744;
        endcase
    end
    assign _3735 = f_lane1_out & _3729;
    assign _3734 = ~ f_lane1_out;
    assign _3732 = ~ f_lane0_out;
    assign _3733 = _3732 & _3729;
    assign _3731 = f_lane0_out & _3729;
    assign _3730 = ~ f_lane0_out;
    assign _3729 = f_pout[6:6];
    assign _3728 = _429[20:18];
    always @* begin
        case (_3728)
        0:
            _3736 <= _3729;
        1:
            _3736 <= f_lane0_out;
        2:
            _3736 <= _3730;
        3:
            _3736 <= _3731;
        4:
            _3736 <= _3733;
        5:
            _3736 <= f_lane1_out;
        6:
            _3736 <= _3734;
        default:
            _3736 <= _3735;
        endcase
    end
    assign _3726 = f_lane1_out & _3720;
    assign _3725 = ~ f_lane1_out;
    assign _3723 = ~ f_lane0_out;
    assign _3724 = _3723 & _3720;
    assign _3722 = f_lane0_out & _3720;
    assign _3721 = ~ f_lane0_out;
    assign _5720 = { _5718,
                     _5717 };
    assign _5717 = _802[0:0];
    assign _5718 = { _5717,
                     _5717 };
    assign _5719 = { _5718,
                     _5718 };
    assign _5721 = { _5719,
                     _5720 };
    assign _5722 = { _5721,
                     _5717 };
    assign _5723 = _5722 & _3709;
    assign _3707 = _3703 & _3701;
    assign _3706 = _3703 & _3699;
    assign _3705 = _3703 & _3696;
    assign _3703 = ~ _3690;
    assign _3704 = _3703 & _3693;
    assign _3701 = _3698 & _3695;
    assign _3702 = _3690 & _3701;
    assign _3698 = ~ _3691;
    assign _3699 = _3698 & _3692;
    assign _3700 = _3690 & _3699;
    assign _3695 = ~ _3692;
    assign _3696 = _3691 & _3695;
    assign _3697 = _3690 & _3696;
    assign _3692 = _3689[0:0];
    assign _3691 = _3689[1:1];
    assign _3693 = _3691 & _3692;
    assign _3690 = _3689[2:2];
    assign _3694 = _3690 & _3693;
    assign _3708 = { _3694,
                     _3697,
                     _3700,
                     _3702,
                     _3704,
                     _3705,
                     _3706,
                     _3707 };
    assign _3677 = ~ f_entry_now;
    assign _3683 = _3677 & _3682;
    assign _3709 = _3683 ? _3708 : _1461;
    assign _5715 = ~ _3709;
    assign _5711 = _541[15:8];
    assign _5709 = _934[78:71];
    assign _5708 = _928[78:71];
    assign _5707 = _922[78:71];
    assign _5706 = _450[78:71];
    always @* begin
        case (f_winner)
        0:
            _5710 <= _5706;
        1:
            _5710 <= _5707;
        2:
            _5710 <= _5708;
        default:
            _5710 <= _5709;
        endcase
    end
    assign _5712 = f_entry_now ? _5711 : _5710;
    assign _5713 = _5712 & _3665;
    assign _3664 = _541[7:0];
    assign _3662 = _934[70:63];
    assign _3661 = _928[70:63];
    assign _3660 = _922[70:63];
    assign _3659 = _450[70:63];
    always @* begin
        case (f_winner)
        0:
            _3663 <= _3659;
        1:
            _3663 <= _3660;
        2:
            _3663 <= _3661;
        default:
            _3663 <= _3662;
        endcase
    end
    assign _3665 = f_entry_now ? _3664 : _3663;
    assign _5704 = ~ _3665;
    assign _5705 = f_pout & _5704;
    assign _5714 = _5705 | _5713;
    assign _5716 = _5714 & _5715;
    assign _5724 = _5716 | _5723;
    assign _3653 = _863 == _3638;
    assign _3654 = _3653 | _865;
    assign _3655 = f_act_en & _3654;
    assign _5725 = _3655 ? _5724 : f_pout;
    assign _2712 = { gnd,
                     _148 };
    assign _2713 = _2712 < _1509;
    assign _2710 = { gnd,
                     _146 };
    assign _2711 = _2710 < _1509;
    assign _2714 = _2711 & _2713;
    assign _140 = host_crc_expect;
    assign _5697 = 32'b11111111111111111111111111111111;
    assign _3906 = 32'b11101101101110001000001100100000;
    assign _3904 = _3898[31:1];
    assign _3905 = { _1299,
                     _3904 };
    assign _3907 = _3905 ^ _3906;
    assign _3901 = _3898[31:1];
    assign _3902 = { _1299,
                     _3901 };
    assign _3894 = _3888[31:1];
    assign _3895 = { _1299,
                     _3894 };
    assign _3897 = _3895 ^ _3906;
    assign _3891 = _3888[31:1];
    assign _3892 = { _1299,
                     _3891 };
    assign _3884 = _3878[31:1];
    assign _3885 = { _1299,
                     _3884 };
    assign _3887 = _3885 ^ _3906;
    assign _3881 = _3878[31:1];
    assign _3882 = { _1299,
                     _3881 };
    assign _3874 = _3868[31:1];
    assign _3875 = { _1299,
                     _3874 };
    assign _3877 = _3875 ^ _3906;
    assign _3871 = _3868[31:1];
    assign _3872 = { _1299,
                     _3871 };
    assign _3864 = _3858[31:1];
    assign _3865 = { _1299,
                     _3864 };
    assign _3867 = _3865 ^ _3906;
    assign _3861 = _3858[31:1];
    assign _3862 = { _1299,
                     _3861 };
    assign _3854 = _3848[31:1];
    assign _3855 = { _1299,
                     _3854 };
    assign _3857 = _3855 ^ _3906;
    assign _3851 = _3848[31:1];
    assign _3852 = { _1299,
                     _3851 };
    assign _3844 = _3838[31:1];
    assign _3845 = { _1299,
                     _3844 };
    assign _3847 = _3845 ^ _3906;
    assign _3841 = _3838[31:1];
    assign _3842 = { _1299,
                     _3841 };
    assign _3834 = _3828[31:1];
    assign _3835 = { _1299,
                     _3834 };
    assign _3837 = _3835 ^ _3906;
    assign _3831 = _3828[31:1];
    assign _3832 = { _1299,
                     _3831 };
    assign _3825 = _405[127:120];
    assign _3824 = _405[119:112];
    assign _3823 = _405[111:104];
    assign _3822 = _405[103:96];
    assign _3821 = _405[95:88];
    assign _3820 = _405[87:80];
    assign _3819 = _405[79:72];
    assign _3818 = _405[71:64];
    assign _3817 = _405[63:56];
    assign _3816 = _405[55:48];
    assign _3815 = _405[47:40];
    assign _3814 = _405[39:32];
    assign _3813 = _405[31:24];
    assign _3812 = _405[23:16];
    assign _3811 = _405[15:8];
    assign _3810 = _405[7:0];
    assign _3807 = 13'b0000000000001;
    assign _3808 = f_sw_cnt - _3807;
    assign _3809 = _3808[3:0];
    always @* begin
        case (_3809)
        0:
            _3826 <= _3810;
        1:
            _3826 <= _3811;
        2:
            _3826 <= _3812;
        3:
            _3826 <= _3813;
        4:
            _3826 <= _3814;
        5:
            _3826 <= _3815;
        6:
            _3826 <= _3816;
        7:
            _3826 <= _3817;
        8:
            _3826 <= _3818;
        9:
            _3826 <= _3819;
        10:
            _3826 <= _3820;
        11:
            _3826 <= _3821;
        12:
            _3826 <= _3822;
        13:
            _3826 <= _3823;
        14:
            _3826 <= _3824;
        default:
            _3826 <= _3825;
        endcase
    end
    assign _3806 = 24'b000000000000000000000000;
    assign _3827 = { _3806,
                     _3826 };
    assign _3804 = f_sw_cnt == _1314;
    assign _3805 = ~ _3804;
    assign _3909 = _3805 ? _3908 : _3802;
    assign _3802 = _3797 ? _5697 : _3800;
    assign _3910 = f_sweeping ? _3909 : _3802;
    assign _141 = _3910;
    always @(posedge _412) begin
        if (_410)
            _3800 <= _5697;
        else
            _3800 <= _141;
    end
    assign _3828 = _3800 ^ _3827;
    assign _3829 = _3828[0:0];
    assign _3838 = _3829 ? _3837 : _3832;
    assign _3839 = _3838[0:0];
    assign _3848 = _3839 ? _3847 : _3842;
    assign _3849 = _3848[0:0];
    assign _3858 = _3849 ? _3857 : _3852;
    assign _3859 = _3858[0:0];
    assign _3868 = _3859 ? _3867 : _3862;
    assign _3869 = _3868[0:0];
    assign _3878 = _3869 ? _3877 : _3872;
    assign _3879 = _3878[0:0];
    assign _3888 = _3879 ? _3887 : _3882;
    assign _3889 = _3888[0:0];
    assign _3898 = _3889 ? _3897 : _3892;
    assign _3899 = _3898[0:0];
    assign _3908 = _3899 ? _3907 : _3902;
    assign _5698 = _3908 ^ _5697;
    assign f_sw_match = _5698 == _140;
    assign _5700 = f_sw_last ? f_sw_match : _5696;
    assign _5702 = _5684 ? _1299 : _5700;
    assign _5691 = f_store_we | _144;
    assign _5692 = _5691 | f_spec_we;
    assign _5694 = _5692 ? _1299 : f_image_valid;
    assign _5696 = _3797 ? _1299 : _5694;
    assign _3914 = f_sw_cnt + _3807;
    assign _3912 = _3797 ? _1314 : f_sw_cnt;
    assign _3915 = f_sweeping ? _3914 : _3912;
    assign _142 = _3915;
    always @(posedge _412) begin
        if (_410)
            f_sw_cnt <= _1314;
        else
            f_sw_cnt <= _142;
    end
    assign f_sw_last = f_sw_cnt == _1511;
    assign _5687 = f_sw_last ? _1299 : _5680;
    assign _144 = host_crc_expect_we;
    assign _5681 = _426 | _313;
    assign _5682 = _5681 | _144;
    assign _5683 = _5682 | f_spec_we;
    assign _5684 = f_sweeping & _5683;
    assign _5689 = _5684 ? _1299 : _5687;
    assign _3796 = ~ f_sweeping;
    assign _5673 = f_entry_now ? _1453 : _434;
    assign _5669 = _3931 ? _1452 : _434;
    assign _2838 = 2'b11;
    assign _5660 = f_policy == _2838;
    assign _5662 = _5660 ? _3638 : _434;
    assign _5659 = f_policy == _1453;
    assign _5664 = _5659 ? _1452 : _5662;
    assign _5658 = f_policy == _3638;
    assign _5666 = _5658 ? _3638 : _5664;
    assign _5667 = f_viol_now ? _5666 : _434;
    assign _1423 = f_chgmask3 & f_multi_eff;
    assign _1425 = _1423 == _1461;
    assign _1416 = _1371 == _1296;
    assign _1411 = 16'b0000000000000000;
    assign _1412 = _1371 == _1411;
    assign _1413 = _1412 & _1393;
    assign _1410 = _1347 == _1367;
    assign _1414 = _1410 | _1413;
    assign _1417 = _1346 ? _1416 : _1414;
    assign _1407 = _892[3:0];
    assign _1409 = _1407 == _2230;
    assign _1418 = _1409 | _1417;
    assign _1405 = _1371 == _1296;
    assign _1401 = _1371 == _1411;
    assign _1402 = _1401 & _1393;
    assign _1399 = _1347 == _1367;
    assign _1403 = _1399 | _1402;
    assign _1406 = _1346 ? _1405 : _1403;
    assign _1397 = _1358 == _1296;
    assign _1392 = { _1314,
                     f_adjage3 };
    assign _1393 = _1344 < _1392;
    assign _1390 = _1358 == _1411;
    assign _1394 = _1390 & _1393;
    assign _1388 = _1347 == _1355;
    assign _1395 = _1388 | _1394;
    assign _1398 = _1346 ? _1397 : _1395;
    assign _1387 = _934[104:103];
    always @* begin
        case (_1387)
        0:
            _1419 <= vdd;
        1:
            _1419 <= _1398;
        2:
            _1419 <= _1406;
        default:
            _1419 <= _1418;
        endcase
    end
    assign _1386 = ~ _865;
    assign _1420 = _1386 | _1419;
    assign _1379 = _934[62:62];
    assign _1378 = _1376 == _2230;
    assign _1380 = _1378 & _1379;
    assign _1381 = _1380 & f_tx_last;
    assign _1382 = ~ _1381;
    assign _1376 = _934[61:58];
    always @* begin
        case (_1376)
        0:
            _1383 <= _1382;
        1:
            _1383 <= _799;
        2:
            _1383 <= _803;
        3:
            _1383 <= _807;
        4:
            _1383 <= f_tx_empty;
        5:
            _1383 <= _811;
        6:
            _1383 <= f_flag6;
        7:
            _1383 <= _829;
        8:
            _1383 <= _834;
        9:
            _1383 <= _837;
        10:
            _1383 <= _840;
        11:
            _1383 <= _843;
        12:
            _1383 <= _848;
        13:
            _1383 <= _851;
        14:
            _1383 <= _854;
        default:
            _1383 <= _857;
        endcase
    end
    assign _1384 = _1383 ^ _1379;
    assign _1371 = _934[57:42];
    assign _1373 = _1371 == _1296;
    assign _1366 = 17'b00000000000000000;
    assign _1362 = _1244[57:42];
    assign _1363 = { gnd,
                     _1362 };
    assign _1364 = _1363 + _1351;
    always @(posedge _412) begin
        if (_410)
            _1367 <= _1366;
        else
            _1367 <= _1364;
    end
    assign _1368 = _1367 < _1347;
    assign _1369 = ~ _1368;
    assign _1358 = _934[41:26];
    assign _1360 = _1358 == _1411;
    assign _1350 = 14'b00000000000000;
    assign _1351 = { _1350,
                     _1283 };
    assign _1348 = _1244[41:26];
    assign _1349 = { gnd,
                     _1348 };
    assign _1352 = _1349 + _1351;
    always @(posedge _412) begin
        if (_410)
            _1355 <= _1366;
        else
            _1355 <= _1352;
    end
    assign _1347 = { gnd,
                     _1344 };
    assign _1356 = _1347 < _1355;
    assign _1357 = ~ _1356;
    assign _1361 = _1357 | _1360;
    assign _1370 = _1361 & _1369;
    assign _1289 = _934[25:24];
    always @* begin
        case (_1289)
        0:
            _1344 <= f_clk0;
        1:
            _1344 <= _488;
        2:
            _1344 <= _491;
        default:
            _1344 <= _491;
        endcase
    end
    assign _1346 = _1344 == _1296;
    assign _1374 = _1346 ? _1373 : _1370;
    assign _1338 = f_changed_all & f_chgmask3;
    assign _1340 = _1338 == _1461;
    assign _1341 = ~ _1340;
    assign _1337 = f_chgmask3 == _1461;
    assign _1342 = _1337 | _1341;
    assign _1331 = _934[7:0];
    assign _1329 = _934[15:8];
    assign _1330 = _457 ^ _1329;
    assign _1332 = _1330 & _1331;
    assign _1334 = _1332 == _1461;
    assign _1335 = f_valid3 & _1334;
    assign _1343 = _1335 & _1342;
    assign _1375 = _1343 & _1374;
    assign _1385 = _1375 & _1384;
    assign _1421 = _1385 & _1420;
    assign _1422 = f_in_eval & _1421;
    assign _1426 = _1422 & _1425;
    assign f_fire3 = _1426 & _949;
    assign _914 = f_chgmask0 & f_multi_eff;
    assign _916 = _914 == _1461;
    assign _902 = _780 == _1296;
    assign _898 = _780 == _1411;
    assign _899 = _898 & _876;
    assign _896 = _496 == _776;
    assign _900 = _896 | _899;
    assign _903 = _494 ? _902 : _900;
    assign _893 = _892[3:0];
    assign _895 = _893 == _2230;
    assign _904 = _895 | _903;
    assign _888 = _780 == _1296;
    assign _884 = _780 == _1411;
    assign _885 = _884 & _876;
    assign _882 = _496 == _776;
    assign _886 = _882 | _885;
    assign _889 = _494 ? _888 : _886;
    assign _880 = _767 == _1296;
    assign _875 = { _1314,
                    f_adjage0 };
    assign _876 = _492 < _875;
    assign _870 = _767 == _1411;
    assign _877 = _870 & _876;
    assign _868 = _496 == _764;
    assign _878 = _868 | _877;
    assign _881 = _494 ? _880 : _878;
    assign _867 = _450[104:103];
    always @* begin
        case (_867)
        0:
            _905 <= vdd;
        1:
            _905 <= _881;
        2:
            _905 <= _889;
        default:
            _905 <= _904;
        endcase
    end
    assign _866 = ~ _865;
    assign _906 = _866 | _905;
    assign _788 = _450[62:62];
    assign _787 = _785 == _2230;
    assign _789 = _787 & _788;
    assign _793 = _789 & f_tx_last;
    assign _794 = ~ _793;
    assign _785 = _450[61:58];
    always @* begin
        case (_785)
        0:
            _858 <= _794;
        1:
            _858 <= _799;
        2:
            _858 <= _803;
        3:
            _858 <= _807;
        4:
            _858 <= f_tx_empty;
        5:
            _858 <= _811;
        6:
            _858 <= f_flag6;
        7:
            _858 <= _829;
        8:
            _858 <= _834;
        9:
            _858 <= _837;
        10:
            _858 <= _840;
        11:
            _858 <= _843;
        12:
            _858 <= _848;
        13:
            _858 <= _851;
        14:
            _858 <= _854;
        default:
            _858 <= _857;
        endcase
    end
    assign _859 = _858 ^ _788;
    assign _780 = _450[57:42];
    assign _782 = _780 == _1296;
    assign _771 = _519[57:42];
    assign _772 = { gnd,
                    _771 };
    assign _773 = _772 + _760;
    always @(posedge _412) begin
        if (_410)
            _776 <= _1366;
        else
            _776 <= _773;
    end
    assign _777 = _776 < _496;
    assign _778 = ~ _777;
    assign _767 = _450[41:26];
    assign _769 = _767 == _1411;
    assign _760 = { _1350,
                    _759 };
    assign _520 = _519[41:26];
    assign _521 = { gnd,
                    _520 };
    assign _761 = _521 + _760;
    always @(posedge _412) begin
        if (_410)
            _764 <= _1366;
        else
            _764 <= _761;
    end
    assign _496 = { gnd,
                    _492 };
    assign _765 = _496 < _764;
    assign _766 = ~ _765;
    assign _770 = _766 | _769;
    assign _779 = _770 & _778;
    assign _482 = _450[25:24];
    always @* begin
        case (_482)
        0:
            _492 <= f_clk0;
        1:
            _492 <= _488;
        2:
            _492 <= _491;
        default:
            _492 <= _491;
        endcase
    end
    assign _494 = _492 == _1296;
    assign _783 = _494 ? _782 : _779;
    assign _476 = f_changed_all & f_chgmask0;
    assign _478 = _476 == _1461;
    assign _479 = ~ _478;
    assign _467 = f_chgmask0 == _1461;
    assign _480 = _467 | _479;
    assign _460 = _450[7:0];
    assign _458 = _450[15:8];
    assign _459 = _457 ^ _458;
    assign _461 = _459 & _460;
    assign _463 = _461 == _1461;
    assign _438 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5643 = f_beat + _2402;
    assign _1435 = 6'b000000;
    assign _146 = host_start_loc;
    assign _3932 = _3931 ? _3929 : _1436;
    assign _148 = host_recover_loc;
    assign _3919 = _2764 ? _148 : _3918;
    assign _149 = _3919;
    always @(posedge _412) begin
        if (_410)
            _3918 <= _1435;
        else
            _3918 <= _149;
    end
    assign _3922 = f_policy == _1453;
    assign _3923 = _3922 ? _3918 : _1436;
    assign _3924 = f_viol_now ? _3923 : _1436;
    assign _3933 = _1428 ? _3932 : _3924;
    assign _3920 = _434 == _1453;
    assign _3934 = _3920 ? _3933 : _1436;
    assign _3935 = _2764 ? _146 : _3934;
    assign _150 = _3935;
    always @(posedge _412) begin
        if (_410)
            _1436 <= _1435;
        else
            _1436 <= _150;
    end
    assign _3928 = _934[110:105];
    assign _3927 = _928[110:105];
    assign _3926 = _922[110:105];
    assign _3925 = _450[110:105];
    always @* begin
        case (f_winner)
        0:
            _3929 <= _3925;
        1:
            _3929 <= _3926;
        2:
            _3929 <= _3927;
        default:
            _3929 <= _3928;
        endcase
    end
    assign _3930 = _3929 == _1436;
    assign _3931 = ~ _3930;
    assign _5639 = _3931 ? _1307 : f_beat;
    assign _5634 = f_policy == _1453;
    assign _5636 = _5634 ? _1307 : f_beat;
    assign _2829 = f_changed_all & f_watch;
    assign _2831 = _2829 == _1461;
    assign _2832 = ~ _2831;
    assign _2827 = ~ _1428;
    assign _2828 = f_in_eval & _2827;
    assign f_unexp_now = _2828 & _2832;
    assign _3939 = ~ f_amb_now;
    assign _3940 = _2826 & _3939;
    assign _3942 = _3940 ? _2686 : _3938;
    assign _3943 = _1428 ? _3938 : _3942;
    assign _3938 = f_act_en ? _1299 : _2824;
    assign _3936 = _434 == _1453;
    assign _3944 = _3936 ? _3943 : _3938;
    assign _151 = _3944;
    always @(posedge _412) begin
        if (_410)
            _2824 <= _1299;
        else
            _2824 <= _151;
    end
    assign _2825 = ~ _2824;
    assign _5628 = { _1314,
                     _5533 };
    assign _5624 = 16'b0000000000000001;
    assign _5625 = f_clk0 + _5624;
    assign _5621 = f_clk0 == _1296;
    assign _5622 = ~ _5621;
    assign _5623 = f_tick & _5622;
    assign _5626 = _5623 ? _5625 : f_clk0;
    assign _5519 = _541[26:24];
    assign _5517 = _934[93:91];
    assign _5516 = _928[93:91];
    assign _5515 = _922[93:91];
    assign _5514 = _450[93:91];
    assign _1232 = f_chgmask2 & f_multi_eff;
    assign _1234 = _1232 == _1461;
    assign _1225 = _1177 == _1296;
    assign _1221 = _1177 == _1411;
    assign _1222 = _1221 & _1202;
    assign _1219 = _1113 == _1173;
    assign _1223 = _1219 | _1222;
    assign _1226 = _1112 ? _1225 : _1223;
    assign _1216 = _892[3:0];
    assign _1218 = _1216 == _2230;
    assign _1227 = _1218 | _1226;
    assign _1214 = _1177 == _1296;
    assign _1210 = _1177 == _1411;
    assign _1211 = _1210 & _1202;
    assign _1208 = _1113 == _1173;
    assign _1212 = _1208 | _1211;
    assign _1215 = _1112 ? _1214 : _1212;
    assign _1206 = _1164 == _1296;
    assign _1201 = { _1314,
                     f_adjage2 };
    assign _1202 = _1110 < _1201;
    assign _1196 = _1164 == _1411;
    assign _1203 = _1196 & _1202;
    assign _1194 = _1113 == _1161;
    assign _1204 = _1194 | _1203;
    assign _1207 = _1112 ? _1206 : _1204;
    assign _1193 = _928[104:103];
    always @* begin
        case (_1193)
        0:
            _1228 <= vdd;
        1:
            _1228 <= _1207;
        2:
            _1228 <= _1215;
        default:
            _1228 <= _1227;
        endcase
    end
    assign _1192 = ~ _865;
    assign _1229 = _1192 | _1228;
    assign _1185 = _928[62:62];
    assign _1184 = _1182 == _2230;
    assign _1186 = _1184 & _1185;
    assign _1187 = _1186 & f_tx_last;
    assign _1188 = ~ _1187;
    assign _1182 = _928[61:58];
    always @* begin
        case (_1182)
        0:
            _1189 <= _1188;
        1:
            _1189 <= _799;
        2:
            _1189 <= _803;
        3:
            _1189 <= _807;
        4:
            _1189 <= f_tx_empty;
        5:
            _1189 <= _811;
        6:
            _1189 <= f_flag6;
        7:
            _1189 <= _829;
        8:
            _1189 <= _834;
        9:
            _1189 <= _837;
        10:
            _1189 <= _840;
        11:
            _1189 <= _843;
        12:
            _1189 <= _848;
        13:
            _1189 <= _851;
        14:
            _1189 <= _854;
        default:
            _1189 <= _857;
        endcase
    end
    assign _1190 = _1189 ^ _1185;
    assign _1177 = _928[57:42];
    assign _1179 = _1177 == _1296;
    assign _1168 = _1114[57:42];
    assign _1169 = { gnd,
                     _1168 };
    assign _1170 = _1169 + _1157;
    always @(posedge _412) begin
        if (_410)
            _1173 <= _1366;
        else
            _1173 <= _1170;
    end
    assign _1174 = _1173 < _1113;
    assign _1175 = ~ _1174;
    assign _1164 = _928[41:26];
    assign _1166 = _1164 == _1411;
    assign _1157 = { _1350,
                     _1156 };
    assign _1115 = _1114[41:26];
    assign _1116 = { gnd,
                     _1115 };
    assign _1158 = _1116 + _1157;
    always @(posedge _412) begin
        if (_410)
            _1161 <= _1366;
        else
            _1161 <= _1158;
    end
    assign _1113 = { gnd,
                     _1110 };
    assign _1162 = _1113 < _1161;
    assign _1163 = ~ _1162;
    assign _1167 = _1163 | _1166;
    assign _1176 = _1167 & _1175;
    assign _1109 = _928[25:24];
    always @* begin
        case (_1109)
        0:
            _1110 <= f_clk0;
        1:
            _1110 <= _488;
        2:
            _1110 <= _491;
        default:
            _1110 <= _491;
        endcase
    end
    assign _1112 = _1110 == _1296;
    assign _1180 = _1112 ? _1179 : _1176;
    assign _1103 = f_changed_all & f_chgmask2;
    assign _1105 = _1103 == _1461;
    assign _1106 = ~ _1105;
    assign _1102 = f_chgmask2 == _1461;
    assign _1107 = _1102 | _1106;
    assign _1096 = _928[7:0];
    assign _1094 = _928[15:8];
    assign _1095 = _457 ^ _1094;
    assign _1097 = _1095 & _1096;
    assign _1099 = _1097 == _1461;
    assign _1100 = f_valid2 & _1099;
    assign _1108 = _1100 & _1107;
    assign _1181 = _1108 & _1180;
    assign _1191 = _1181 & _1190;
    assign _1230 = _1191 & _1229;
    assign _1231 = f_in_eval & _1230;
    assign _1235 = _1231 & _1234;
    assign f_fire2 = _1235 & _949;
    assign _1239 = f_fire2 ? _1453 : _2838;
    assign f_policy = _541[59:58];
    assign _948 = f_policy == _1452;
    assign f_chgmask3 = _934[23:16];
    assign f_valid3 = _934[111:111];
    assign _938 = f_valid3 ? f_chgmask3 : _1461;
    assign f_chgmask2 = _928[23:16];
    assign f_valid2 = _928[111:111];
    assign _932 = f_valid2 ? f_chgmask2 : _1461;
    assign _926 = f_valid1 ? f_chgmask1 : _1461;
    assign f_chgmask0 = _450[23:16];
    assign _920 = f_valid0 ? f_chgmask0 : _1461;
    assign f_watch = _541[57:50];
    assign _921 = f_watch | _920;
    assign _927 = _921 | _926;
    assign _933 = _927 | _932;
    assign f_relevant = _933 | _938;
    assign _940 = f_multi_eff & f_relevant;
    assign _942 = _940 == _1461;
    assign _943 = ~ _942;
    assign f_amb_now = f_in_eval & _943;
    assign _945 = ~ f_amb_now;
    assign _949 = _945 | _948;
    assign _912 = f_changed & f_chg_now;
    assign _3949 = f_changed & f_chg_now;
    assign _3950 = _911 | _3949;
    assign _3946 = _434 == _1453;
    assign _3948 = _3946 ? _1461 : _911;
    assign _3945 = _434 == _1452;
    assign _3951 = _3945 ? _3950 : _3948;
    assign _3953 = _2764 ? _1461 : _3951;
    assign _152 = _3953;
    always @(posedge _412) begin
        if (_410)
            _911 <= _1461;
        else
            _911 <= _152;
    end
    assign f_multi_eff = _911 | _912;
    assign _1089 = f_chgmask1 & f_multi_eff;
    assign _1091 = _1089 == _1461;
    assign _1082 = _1034 == _1296;
    assign _1078 = _1034 == _1411;
    assign _1079 = _1078 & _1059;
    assign _1076 = _970 == _1030;
    assign _1080 = _1076 | _1079;
    assign _1083 = _969 ? _1082 : _1080;
    assign _891 = 16'b1010110011100001;
    assign _3958 = _892[10:10];
    assign _3957 = _892[12:12];
    assign _3959 = _3957 ^ _3958;
    assign _3956 = _892[13:13];
    assign _3960 = _3956 ^ _3959;
    assign _3955 = _892[15:15];
    assign _3961 = _3955 ^ _3960;
    assign _3954 = _892[14:0];
    assign _3962 = { _3954,
                     _3961 };
    assign _153 = _3962;
    always @(posedge _412) begin
        if (_410)
            _892 <= _891;
        else
            _892 <= _153;
    end
    assign _1073 = _892[3:0];
    assign _1075 = _1073 == _2230;
    assign _1084 = _1075 | _1083;
    assign _1071 = _1034 == _1296;
    assign _1067 = _1034 == _1411;
    assign _1068 = _1067 & _1059;
    assign _1065 = _970 == _1030;
    assign _1069 = _1065 | _1068;
    assign _1072 = _969 ? _1071 : _1069;
    assign _1063 = _1021 == _1296;
    assign _1058 = { _1314,
                     f_adjage1 };
    assign _1059 = _967 < _1058;
    assign _1053 = _1021 == _1411;
    assign _1060 = _1053 & _1059;
    assign _1051 = _970 == _1018;
    assign _1061 = _1051 | _1060;
    assign _1064 = _969 ? _1063 : _1061;
    assign _1050 = _922[104:103];
    always @* begin
        case (_1050)
        0:
            _1085 <= vdd;
        1:
            _1085 <= _1064;
        2:
            _1085 <= _1072;
        default:
            _1085 <= _1084;
        endcase
    end
    assign _155 = host_role;
    assign _3963 = _2764 ? _155 : _863;
    assign _156 = _3963;
    always @(posedge _412) begin
        if (_410)
            _863 <= _3638;
        else
            _863 <= _156;
    end
    assign _865 = _863 == _1453;
    assign _1049 = ~ _865;
    assign _1086 = _1049 | _1085;
    assign _3967 = _2462 ? _2686 : _3965;
    assign _3965 = _2428 ? _2686 : _857;
    assign _3968 = _1710 ? _3967 : _3965;
    assign _3970 = _2413 ? _1299 : _3968;
    assign _3972 = _2411 ? _1299 : _3970;
    assign _157 = _3972;
    always @(posedge _412) begin
        if (_410)
            _857 <= _1299;
        else
            _857 <= _157;
    end
    assign _3979 = _3978 ^ _162;
    assign _3980 = _3979 & _160;
    assign _3982 = _3980 == _1411;
    assign _3973 = ~ _281;
    assign _3983 = _3973 & _3982;
    assign _3985 = _3983 ? _2686 : _854;
    assign _3986 = _1719 ? _3985 : _854;
    assign _3987 = _2462 ? _854 : _3986;
    assign _3988 = _1710 ? _3987 : _854;
    assign _3990 = _2413 ? _1299 : _3988;
    assign _3992 = _2411 ? _1299 : _3990;
    assign _158 = _3992;
    always @(posedge _412) begin
        if (_410)
            _854 <= _1299;
        else
            _854 <= _158;
    end
    assign _160 = host_lane1_sync_mask;
    assign _162 = host_lane1_sync;
    assign _4030 = g_crc[31:16];
    assign _4031 = _4030 ^ _162;
    assign _4032 = _4031 & _160;
    assign _4034 = _4032 == _1411;
    assign _4005 = _2453 == _4004;
    assign _4006 = ~ _4005;
    assign _4008 = _3999 ? _4007 : g_crc_bad;
    assign _4009 = _1719 ? _4008 : g_crc_bad;
    assign _4010 = _2462 ? g_crc_bad : _4009;
    assign _4011 = _1710 ? _4010 : g_crc_bad;
    assign _4013 = _2413 ? _1299 : _4011;
    assign _163 = _4013;
    always @(posedge _412) begin
        if (_410)
            g_crc_bad <= _1299;
        else
            g_crc_bad <= _163;
    end
    assign _4007 = g_crc_bad | _4006;
    assign _4024 = ~ _4007;
    assign _4022 = 6'b000001;
    assign _4023 = g_left == _4022;
    assign _4025 = _4023 ? _4024 : _851;
    assign _4026 = _3999 ? _4025 : _851;
    assign _4027 = _1719 ? _4026 : _851;
    assign _4028 = _2462 ? _851 : _4027;
    assign _4029 = _1710 ? _4028 : _851;
    assign _4017 = ~ _2411;
    assign _4015 = ~ _2413;
    assign _4014 = g_rx_push & _281;
    assign _4016 = _4014 & _4015;
    assign _4018 = _4016 & _4017;
    assign _164 = _4018;
    always @(posedge _412) begin
        if (_410)
            g_resid_chk <= _1299;
        else
            g_resid_chk <= _164;
    end
    assign _4035 = g_resid_chk ? _4034 : _4029;
    assign _4037 = _2413 ? _1299 : _4035;
    assign _4039 = _2411 ? _1299 : _4037;
    assign _165 = _4039;
    always @(posedge _412) begin
        if (_410)
            _851 <= _1299;
        else
            _851 <= _165;
    end
    assign _4043 = _2401 ? _2686 : _4041;
    assign _4041 = _2367 ? _2686 : _843;
    assign _4044 = _2026 ? _4043 : _4041;
    assign _4046 = _2352 ? _1299 : _4044;
    assign _4048 = _2350 ? _1299 : _4046;
    assign _166 = _4048;
    always @(posedge _412) begin
        if (_410)
            _843 <= _1299;
        else
            _843 <= _166;
    end
    assign _4055 = _4054 ^ _171;
    assign _4056 = _4055 & _169;
    assign _4058 = _4056 == _1411;
    assign _4049 = ~ _346;
    assign _4059 = _4049 & _4058;
    assign _4061 = _4059 ? _2686 : _840;
    assign _4062 = _2035 ? _4061 : _840;
    assign _4063 = _2401 ? _840 : _4062;
    assign _4064 = _2026 ? _4063 : _840;
    assign _4066 = _2352 ? _1299 : _4064;
    assign _4068 = _2350 ? _1299 : _4066;
    assign _167 = _4068;
    always @(posedge _412) begin
        if (_410)
            _840 <= _1299;
        else
            _840 <= _167;
    end
    assign _169 = host_lane0_sync_mask;
    assign _171 = host_lane0_sync;
    assign _4106 = g_crc_0[31:16];
    assign _4107 = _4106 ^ _171;
    assign _4108 = _4107 & _169;
    assign _4110 = _4108 == _1411;
    assign _4081 = _2392 == _4080;
    assign _4082 = ~ _4081;
    assign _4084 = _4075 ? _4083 : g_crc_bad_0;
    assign _4085 = _2035 ? _4084 : g_crc_bad_0;
    assign _4086 = _2401 ? g_crc_bad_0 : _4085;
    assign _4087 = _2026 ? _4086 : g_crc_bad_0;
    assign _4089 = _2352 ? _1299 : _4087;
    assign _172 = _4089;
    always @(posedge _412) begin
        if (_410)
            g_crc_bad_0 <= _1299;
        else
            g_crc_bad_0 <= _172;
    end
    assign _4083 = g_crc_bad_0 | _4082;
    assign _4100 = ~ _4083;
    assign _4099 = g_left_0 == _4022;
    assign _4101 = _4099 ? _4100 : _837;
    assign _4102 = _4075 ? _4101 : _837;
    assign _4103 = _2035 ? _4102 : _837;
    assign _4104 = _2401 ? _837 : _4103;
    assign _4105 = _2026 ? _4104 : _837;
    assign _4093 = ~ _2350;
    assign _4091 = ~ _2352;
    assign _4090 = g_rx_push_0 & _346;
    assign _4092 = _4090 & _4091;
    assign _4094 = _4092 & _4093;
    assign _173 = _4094;
    always @(posedge _412) begin
        if (_410)
            g_resid_chk_0 <= _1299;
        else
            g_resid_chk_0 <= _173;
    end
    assign _4111 = g_resid_chk_0 ? _4110 : _4105;
    assign _4113 = _2352 ? _1299 : _4111;
    assign _4115 = _2350 ? _1299 : _4113;
    assign _174 = _4115;
    always @(posedge _412) begin
        if (_410)
            _837 <= _1299;
        else
            _837 <= _174;
    end
    assign _176 = host_match_addr;
    assign _828 = _176[6:0];
    assign _827 = f_rx_sr[7:1];
    assign _829 = _827 == _828;
    assign _825 = f_rx_sr[7:7];
    assign _823 = f_rx_sr[6:6];
    assign _821 = f_rx_sr[5:5];
    assign _819 = f_rx_sr[4:4];
    assign _817 = f_rx_sr[3:3];
    assign _815 = f_rx_sr[2:2];
    assign _813 = f_rx_sr[1:1];
    assign _812 = f_rx_sr[0:0];
    assign _814 = _812 ^ _813;
    assign _816 = _814 ^ _815;
    assign _818 = _816 ^ _817;
    assign _820 = _818 ^ _819;
    assign _822 = _820 ^ _821;
    assign _824 = _822 ^ _823;
    assign f_flag6 = _824 ^ _825;
    assign _810 = 6'b100000;
    assign _4128 = _180 + _4022;
    assign _4126 = _180 - _4022;
    assign _4129 = _3427 ? _4128 : _4126;
    assign _3425 = _180 == _1435;
    assign _3434 = ~ _3425;
    assign _178 = host_rx_pop;
    assign _3435 = _178 & _3434;
    assign _3426 = ~ _811;
    assign _4122 = ~ _4121;
    assign _4118 = _2546 | f_eng_push;
    assign _4116 = _2507 | _2510;
    assign _4117 = _2475 | _4116;
    assign _4119 = _4117 | _4118;
    assign _4123 = _4119 & _4122;
    assign f_rx_push = _4123;
    assign _3427 = f_rx_push & _3426;
    assign _4124 = _3427 ^ _3435;
    assign _4130 = _4124 ? _4129 : _180;
    always @(posedge _412) begin
        if (_410)
            _4133 <= _1435;
        else
            _4133 <= _4130;
    end
    assign _180 = _4133;
    assign _811 = _180 == _810;
    assign _807 = f_rx_sr[0:0];
    assign _4353 = _802[7:1];
    assign _4354 = { vdd,
                     _4353 };
    assign _4351 = _4343[7:7];
    assign _4350 = _4343[6:6];
    assign _4349 = _4343[5:5];
    assign _4348 = _4343[4:4];
    assign _4347 = _4343[3:3];
    assign _4346 = _4343[2:2];
    assign _4345 = _4343[1:1];
    assign _4344 = _4343[0:0];
    assign _4352 = { _4344,
                     _4345,
                     _4346,
                     _4347,
                     _4348,
                     _4349,
                     _4350,
                     _4351 };
    assign _4343 = f_tx_empty ? _1459 : _4341;
    always @* begin
        case (f_a_tx_op)
        0:
            _4355 <= _802;
        1:
            _4355 <= _4343;
        2:
            _4355 <= _4352;
        default:
            _4355 <= _4354;
        endcase
    end
    assign _4356 = f_act_en ? _4355 : _802;
    assign _181 = _4356;
    always @(posedge _412) begin
        if (_410)
            _802 <= _1461;
        else
            _802 <= _181;
    end
    assign _803 = _802[0:0];
    assign _4367 = 8'b00001000;
    assign _4366 = 8'b00000111;
    assign _4365 = _797 - _2500;
    assign _4362 = _541[30:29];
    assign _4360 = _934[99:98];
    assign _4359 = _928[99:98];
    assign _4358 = _922[99:98];
    assign _4357 = _450[99:98];
    always @* begin
        case (f_winner)
        0:
            _4361 <= _4357;
        1:
            _4361 <= _4358;
        2:
            _4361 <= _4359;
        default:
            _4361 <= _4360;
        endcase
    end
    assign _4363 = f_entry_now ? _4362 : _4361;
    always @* begin
        case (_4363)
        0:
            _4368 <= _797;
        1:
            _4368 <= _4365;
        2:
            _4368 <= _4366;
        default:
            _4368 <= _4367;
        endcase
    end
    assign _4369 = f_act_en ? _4368 : _797;
    assign _182 = _4369;
    always @(posedge _412) begin
        if (_410)
            _797 <= _1461;
        else
            _797 <= _182;
    end
    assign _799 = _797 == _1461;
    assign f_tx_head_mark = _4340[8:8];
    assign _5498 = _390 + _4022;
    assign _5496 = _390 - _4022;
    assign _5499 = _4146 ? _5498 : _5496;
    assign _2477 = _390 == _810;
    assign _4145 = ~ _2477;
    assign _4142 = ~ _388;
    assign _184 = host_tx_push;
    assign _4143 = _184 & _4142;
    assign _2473 = _368 & _384;
    assign _2474 = ~ _2473;
    assign _2108 = ~ g_rx_push_0;
    assign _2102 = g_bitpos_0 + _2402;
    assign _2097 = ~ _2034;
    assign g_tx_bit = _2087 & _2095;
    assign _2098 = g_tx_bit & _2097;
    assign _2099 = _2098 & g_data_left_0;
    assign _2100 = _2059 | _2099;
    assign _2103 = _2100 ? _2102 : g_bitpos_0;
    assign _2105 = _2103 == _1307;
    assign _2106 = ~ _2105;
    assign _2071 = _2070 & _384;
    assign _2107 = _2071 & _2106;
    assign _2109 = _2107 & _2108;
    always @(posedge _412) begin
        if (_410)
            _2112 <= _1299;
        else
            _2112 <= _2109;
    end
    assign _2064 = g_bitpos_0 == _2729;
    assign _2055 = g_cnt_0[5:0];
    assign _2056 = _2055 < _200;
    assign _2057 = ~ _2056;
    assign _2051 = g_cnt_0[15:6];
    assign _2053 = _2051 == _1311;
    assign _2054 = ~ _2053;
    assign _2058 = _2054 | _2057;
    assign _5485 = ~ _380;
    assign _5486 = _384 & _5485;
    assign _5487 = _5486 | _2073;
    assign _5490 = _5487 ? _1452 : _1453;
    assign _5478 = ~ _2095;
    assign _5479 = _2087 & _5478;
    assign _5480 = _834 | _5479;
    assign _5481 = _5480 | _5470;
    assign _5483 = _5481 ? _1453 : _5477;
    assign _5464 = g_run_0 + _2402;
    assign _5461 = g_run_0 + _2402;
    assign _5457 = vdd == g_last_0;
    assign _5455 = g_run_0 == _1307;
    assign _5456 = ~ _5455;
    assign _5458 = _5456 & _5457;
    assign _5462 = _5458 ? _5461 : _2402;
    assign _5453 = _360 == _1453;
    assign _5465 = _5453 ? _5464 : _5462;
    assign _5466 = _5465 == _192;
    assign _5447 = g_run_0 + _2402;
    assign _5443 = gnd == g_last_0;
    assign _5441 = g_run_0 == _1307;
    assign _5442 = ~ _5441;
    assign _5444 = _5442 & _5443;
    assign _5448 = _5444 ? _5447 : _2402;
    assign _5439 = _360 == _1453;
    assign _5450 = _5439 ? _1307 : _5448;
    assign _5451 = _5450 == _192;
    assign _5467 = _2392 ? _5466 : _5451;
    assign _5468 = _2029 & _5467;
    assign _5469 = ~ _5468;
    assign _5435 = g_left_0 == _4022;
    assign _5433 = g_left_0 == _1435;
    assign _5436 = _4075 ? _5435 : _5433;
    assign _5428 = g_cnt_0 + _5624;
    assign _5429 = _5428 == _2048;
    assign _5426 = g_cnt_0 == _2048;
    assign _5430 = _2050 ? _5429 : _5426;
    assign _5424 = ~ _2401;
    assign _5425 = _2026 & _5424;
    assign _5431 = _5425 & _5430;
    assign _5437 = _5431 & _5436;
    assign _5470 = _5437 & _5469;
    assign _5472 = _5470 ? _2838 : _5423;
    assign _5474 = _2401 ? _3638 : _5472;
    assign _5420 = _2095 ? _5418 : _2838;
    assign _5414 = _1869 & _1867;
    assign _5416 = _5414 ? _1453 : g_mode_0;
    assign _5418 = _2075 ? _1453 : _5416;
    assign _5421 = _2087 ? _5420 : _5418;
    assign _4400 = _2095 ? _4399 : _4372;
    assign _4401 = _2087 ? _4400 : _4372;
    assign _185 = _4401;
    always @(posedge _412) begin
        if (_410)
            _4372 <= _1299;
        else
            _4372 <= _185;
    end
    assign _4413 = ~ _4399;
    assign _4411 = ~ f_lane0_out;
    assign _4412 = _4399 ? f_lane0_out : _4411;
    always @* begin
        case (_378)
        0:
            _4414 <= _4399;
        1:
            _4414 <= _4412;
        2:
            _4414 <= _4413;
        default:
            _4414 <= _4399;
        endcase
    end
    assign _4415 = _2095 ? _4414 : _2686;
    assign _4416 = _2087 ? _4415 : f_lane0_out;
    assign _4408 = ~ _2086;
    assign _4405 = _378 == _1453;
    assign _4402 = ~ _384;
    assign _4403 = _1847 & _4402;
    assign _4406 = _4403 & _4405;
    assign _4407 = _4406 & _2025;
    assign _4409 = _4407 & _4408;
    assign _4417 = _4409 ? _4372 : _4416;
    assign _4419 = _2367 ? _2686 : _4417;
    assign _4421 = _2070 ? _2686 : _4419;
    assign _4423 = _2352 ? _2686 : _4421;
    assign _4425 = _2350 ? _2686 : _4423;
    assign _186 = _4425;
    always @(posedge _412) begin
        if (_410)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _186;
    end
    assign _2365 = _1860 == f_lane0_out;
    assign _2366 = ~ _2365;
    assign _2003 = _1997 == _1411;
    assign _2000 = _1918 == _1997;
    assign _1991 = _374[15:2];
    assign _1992 = { _3638,
                     _1991 };
    assign _1988 = _374[15:1];
    assign _1989 = { _1299,
                     _1988 };
    assign _1993 = _1989 + _1992;
    assign _1985 = _374[15:1];
    assign _1986 = { _1299,
                     _1985 };
    assign _1983 = _384 & _1871;
    assign _1994 = _1983 ? _1993 : _1986;
    always @(posedge _412) begin
        if (_410)
            _1997 <= _1411;
        else
            _1997 <= _1994;
    end
    assign _1998 = g_ph_0 == _1997;
    assign _1982 = ~ _1981;
    assign _1999 = _1982 & _1998;
    assign _1974 = ~ g_hoff_0;
    assign _1951 = _1948[17:0];
    assign _1947 = 19'b0000000000000000000;
    assign _1945 = _1885 + _1887;
    always @(posedge _412) begin
        if (_410)
            _1948 <= _1947;
        else
            _1948 <= _1945;
    end
    assign _1949 = _1948[18:18];
    assign _1950 = ~ _1949;
    assign _1952 = { _1950,
                     _1951 };
    assign _1943 = _1935[17:0];
    assign _1941 = _1935[18:18];
    assign _1942 = ~ _1941;
    assign _1944 = { _1942,
                     _1943 };
    assign _1953 = _1944 < _1952;
    assign _1938 = _1935[17:0];
    assign _1933 = ~ _1913;
    assign _1932 = ~ _1931;
    assign _1934 = _1932 & _1933;
    assign _1928 = { gnd,
                     g_ph_0 };
    assign _1921 = g_ph_0 == _1411;
    assign _1922 = { _1921,
                     _1921 };
    assign _1923 = { _1922,
                     _1922 };
    assign _1924 = { _1923,
                     _1923 };
    assign _1925 = { _1924,
                     _1924 };
    assign _1926 = { _1925,
                     _1921 };
    assign _1919 = { gnd,
                     _1918 };
    assign _1927 = _1919 | _1926;
    assign _1912 = ~ _1911;
    assign _5406 = ~ g_hoff_0;
    assign _5403 = _1869 & _1867;
    assign _5404 = _5403 & _1871;
    assign _5405 = _5404 ? _1911 : g_hoff_0;
    assign _1977 = _1961 < g_ph_0;
    assign _1978 = ~ _1977;
    assign _1918 = g_ph_0 - _5624;
    assign _5389 = g_ph_0 + _5624;
    assign _5390 = _1981 ? _5389 : g_ph_0;
    assign _5391 = _1975 ? _1918 : _5390;
    assign _5393 = _1874 ? _1411 : _5391;
    assign _5395 = _5393 + _5624;
    assign _4457 = _4453 == _1366;
    assign _4449 = { gnd,
                     _374 };
    always @(posedge _412) begin
        if (_410)
            _4452 <= _1366;
        else
            _4452 <= _4449;
    end
    assign _4444 = 17'b00000000000000001;
    assign _4443 = { gnd,
                     _374 };
    assign _4445 = _4443 - _4444;
    always @(posedge _412) begin
        if (_410)
            _4448 <= _1366;
        else
            _4448 <= _4445;
    end
    assign _188 = host_lane0_div_frac;
    assign _4461 = { gnd,
                     _188 };
    assign _4463 = _4462[7:0];
    assign _4464 = _4459 ? _4463 : _4434;
    assign _4465 = _4431 ? _4464 : _4434;
    assign _4467 = _2352 ? _1461 : _4465;
    assign _189 = _4467;
    always @(posedge _412) begin
        if (_410)
            _4434 <= _1461;
        else
            _4434 <= _189;
    end
    assign _4460 = { gnd,
                     _4434 };
    assign _4462 = _4460 + _4461;
    assign _4468 = _4462[8:8];
    assign _4469 = _4459 ? _4468 : g_extra;
    assign _4470 = _4431 ? _4469 : g_extra;
    assign _4472 = _2352 ? _1299 : _4470;
    assign _190 = _4472;
    always @(posedge _412) begin
        if (_410)
            g_extra <= _1299;
        else
            g_extra <= _190;
    end
    assign _4453 = g_extra ? _4452 : _4448;
    assign _4439 = { gnd,
                     g_ph_0 };
    assign _4454 = _4439 == _4453;
    assign _4437 = ~ _1981;
    assign _4436 = ~ _1975;
    assign _4438 = _4436 & _4437;
    assign _4455 = _4438 & _4454;
    assign _4458 = _1874 ? _4457 : _4455;
    assign _4435 = ~ _380;
    assign _4459 = _4435 & _4458;
    assign _5397 = _4459 ? _1411 : _5395;
    assign _4430 = ~ _380;
    assign _5386 = ~ _2137;
    assign _5379 = _2256 ? _2686 : _2251;
    assign _2659 = ~ _2658;
    assign _2652 = g_bitpos_0 == _1307;
    assign _192 = host_lane0_stuff_len;
    assign _5368 = g_run_0 + _2402;
    assign _5369 = _2392 ? _5368 : _1307;
    assign _5364 = g_run_0 + _2402;
    assign _5360 = _2392 == g_last_0;
    assign _5358 = g_run_0 == _1307;
    assign _5359 = ~ _5358;
    assign _5361 = _5359 & _5360;
    assign _5365 = _5361 ? _5364 : _2402;
    assign _5356 = _360 == _1453;
    assign _5370 = _5356 ? _5369 : _5365;
    assign _5371 = _2401 ? _5354 : _5370;
    assign _5350 = g_run_0 + _2402;
    assign _5351 = _4399 ? _5350 : _1307;
    assign _5346 = g_run_0 + _2402;
    assign _5342 = _4399 == g_last_0;
    assign _5340 = g_run_0 == _1307;
    assign _5341 = ~ _5340;
    assign _5343 = _5341 & _5342;
    assign _5347 = _5343 ? _5346 : _2402;
    assign _5338 = _360 == _1453;
    assign _5352 = _5338 ? _5351 : _5347;
    assign _4488 = _4487 ? _4485 : g_lim;
    assign _4489 = g_len_cap ? _4488 : g_lim;
    assign _193 = _4489;
    always @(posedge _412) begin
        if (_410)
            g_lim <= _1461;
        else
            g_lim <= _193;
    end
    assign _2047 = { _1461,
                     g_lim };
    assign _195 = host_lane0_frame_bits;
    assign _4053 = g_sr[14:0];
    assign _4054 = { _4053,
                     _2392 };
    assign _4490 = _2035 ? _4054 : g_sr;
    assign _4491 = _2401 ? g_sr : _4490;
    assign _4492 = _2026 ? _4491 : g_sr;
    assign _4494 = _2352 ? _1411 : _4492;
    assign _196 = _4494;
    always @(posedge _412) begin
        if (_410)
            g_sr <= _1411;
        else
            g_sr <= _196;
    end
    assign _4480 = g_sr[3:0];
    assign _198 = host_lane0_len_max;
    assign _4481 = _198 < _4480;
    assign _4482 = _4481 ? _198 : _4480;
    assign _4484 = { _1299,
                     _4482,
                     _1307 };
    assign _200 = host_lane0_skip;
    assign _4478 = { _3638,
                     _200 };
    assign _4485 = _4478 + _4484;
    assign _4486 = { _1461,
                     _4485 };
    assign _4487 = _4486 < _195;
    assign _4515 = _4487 ? _2686 : g_len_known;
    assign _4501 = g_cnt_0[5:0];
    assign _4502 = _4501 == _344;
    assign _4497 = g_cnt_0[15:6];
    assign _4499 = _4497 == _1311;
    assign _4495 = ~ _346;
    assign _202 = host_lane0_len_en;
    assign _4496 = _202 & _4495;
    assign _4500 = _4496 & _4499;
    assign _4503 = _4500 & _4502;
    assign _4505 = _4503 ? _2686 : g_len_cap;
    assign _4506 = _2050 ? _4505 : g_len_cap;
    assign _4507 = _2035 ? _4506 : g_len_cap;
    assign _4508 = _2401 ? g_len_cap : _4507;
    assign _4509 = _2026 ? _4508 : g_len_cap;
    assign _4511 = g_len_cap ? _1299 : _4509;
    assign _4513 = _2352 ? _1299 : _4511;
    assign _203 = _4513;
    always @(posedge _412) begin
        if (_410)
            g_len_cap <= _1299;
        else
            g_len_cap <= _203;
    end
    assign _4516 = g_len_cap ? _4515 : g_len_known;
    assign _4518 = _2352 ? _1299 : _4516;
    assign _204 = _4518;
    always @(posedge _412) begin
        if (_410)
            g_len_known <= _1299;
        else
            g_len_known <= _204;
    end
    assign _2048 = g_len_known ? _2047 : _195;
    assign _5330 = g_cnt_0 + _5624;
    assign _5331 = _2050 ? _5330 : _5328;
    assign _5332 = _2035 ? _5331 : _5328;
    assign _5305 = _2401 ? _5304 : _2392;
    assign _4396 = _4388[7:7];
    assign _4395 = _4388[6:6];
    assign _4394 = _4388[5:5];
    assign _4393 = _4388[4:4];
    assign _4392 = _4388[3:3];
    assign _4391 = _4388[2:2];
    assign _4390 = _4388[1:1];
    assign _4386 = _4378[7:7];
    assign _4385 = _4378[6:6];
    assign _4384 = _4378[5:5];
    assign _4383 = _4378[4:4];
    assign _4382 = _4378[3:3];
    assign _4381 = _4378[2:2];
    assign _4380 = _4378[1:1];
    assign _4522 = _2256 ? _2346 : _4521;
    assign _205 = _4522;
    always @(posedge _412) begin
        if (_410)
            _4521 <= _1461;
        else
            _4521 <= _205;
    end
    assign _206 = _4521;
    assign _4337 = _4149 == _3630;
    assign _4338 = _4146 & _4337;
    assign _4335 = 9'b000000000;
    always @(posedge _412) begin
        if (_410)
            _4339 <= _4335;
        else
            if (_4338)
                _4339 <= _4139;
    end
    assign _4331 = _4149 == _3624;
    assign _4332 = _4146 & _4331;
    always @(posedge _412) begin
        if (_410)
            _4333 <= _4335;
        else
            if (_4332)
                _4333 <= _4139;
    end
    assign _4325 = _4149 == _3618;
    assign _4326 = _4146 & _4325;
    always @(posedge _412) begin
        if (_410)
            _4327 <= _4335;
        else
            if (_4326)
                _4327 <= _4139;
    end
    assign _4319 = _4149 == _3612;
    assign _4320 = _4146 & _4319;
    always @(posedge _412) begin
        if (_410)
            _4321 <= _4335;
        else
            if (_4320)
                _4321 <= _4139;
    end
    assign _4313 = _4149 == _3606;
    assign _4314 = _4146 & _4313;
    always @(posedge _412) begin
        if (_410)
            _4315 <= _4335;
        else
            if (_4314)
                _4315 <= _4139;
    end
    assign _4307 = _4149 == _3600;
    assign _4308 = _4146 & _4307;
    always @(posedge _412) begin
        if (_410)
            _4309 <= _4335;
        else
            if (_4308)
                _4309 <= _4139;
    end
    assign _4301 = _4149 == _3594;
    assign _4302 = _4146 & _4301;
    always @(posedge _412) begin
        if (_410)
            _4303 <= _4335;
        else
            if (_4302)
                _4303 <= _4139;
    end
    assign _4295 = _4149 == _3588;
    assign _4296 = _4146 & _4295;
    always @(posedge _412) begin
        if (_410)
            _4297 <= _4335;
        else
            if (_4296)
                _4297 <= _4139;
    end
    assign _4289 = _4149 == _3582;
    assign _4290 = _4146 & _4289;
    always @(posedge _412) begin
        if (_410)
            _4291 <= _4335;
        else
            if (_4290)
                _4291 <= _4139;
    end
    assign _4283 = _4149 == _3576;
    assign _4284 = _4146 & _4283;
    always @(posedge _412) begin
        if (_410)
            _4285 <= _4335;
        else
            if (_4284)
                _4285 <= _4139;
    end
    assign _4277 = _4149 == _3570;
    assign _4278 = _4146 & _4277;
    always @(posedge _412) begin
        if (_410)
            _4279 <= _4335;
        else
            if (_4278)
                _4279 <= _4139;
    end
    assign _4271 = _4149 == _3564;
    assign _4272 = _4146 & _4271;
    always @(posedge _412) begin
        if (_410)
            _4273 <= _4335;
        else
            if (_4272)
                _4273 <= _4139;
    end
    assign _4265 = _4149 == _3558;
    assign _4266 = _4146 & _4265;
    always @(posedge _412) begin
        if (_410)
            _4267 <= _4335;
        else
            if (_4266)
                _4267 <= _4139;
    end
    assign _4259 = _4149 == _3552;
    assign _4260 = _4146 & _4259;
    always @(posedge _412) begin
        if (_410)
            _4261 <= _4335;
        else
            if (_4260)
                _4261 <= _4139;
    end
    assign _4253 = _4149 == _3546;
    assign _4254 = _4146 & _4253;
    always @(posedge _412) begin
        if (_410)
            _4255 <= _4335;
        else
            if (_4254)
                _4255 <= _4139;
    end
    assign _4247 = _4149 == _3540;
    assign _4248 = _4146 & _4247;
    always @(posedge _412) begin
        if (_410)
            _4249 <= _4335;
        else
            if (_4248)
                _4249 <= _4139;
    end
    assign _4241 = _4149 == _3534;
    assign _4242 = _4146 & _4241;
    always @(posedge _412) begin
        if (_410)
            _4243 <= _4335;
        else
            if (_4242)
                _4243 <= _4139;
    end
    assign _4235 = _4149 == _3528;
    assign _4236 = _4146 & _4235;
    always @(posedge _412) begin
        if (_410)
            _4237 <= _4335;
        else
            if (_4236)
                _4237 <= _4139;
    end
    assign _4229 = _4149 == _3522;
    assign _4230 = _4146 & _4229;
    always @(posedge _412) begin
        if (_410)
            _4231 <= _4335;
        else
            if (_4230)
                _4231 <= _4139;
    end
    assign _4223 = _4149 == _3516;
    assign _4224 = _4146 & _4223;
    always @(posedge _412) begin
        if (_410)
            _4225 <= _4335;
        else
            if (_4224)
                _4225 <= _4139;
    end
    assign _4217 = _4149 == _3510;
    assign _4218 = _4146 & _4217;
    always @(posedge _412) begin
        if (_410)
            _4219 <= _4335;
        else
            if (_4218)
                _4219 <= _4139;
    end
    assign _4211 = _4149 == _3504;
    assign _4212 = _4146 & _4211;
    always @(posedge _412) begin
        if (_410)
            _4213 <= _4335;
        else
            if (_4212)
                _4213 <= _4139;
    end
    assign _4205 = _4149 == _3498;
    assign _4206 = _4146 & _4205;
    always @(posedge _412) begin
        if (_410)
            _4207 <= _4335;
        else
            if (_4206)
                _4207 <= _4139;
    end
    assign _4199 = _4149 == _3492;
    assign _4200 = _4146 & _4199;
    always @(posedge _412) begin
        if (_410)
            _4201 <= _4335;
        else
            if (_4200)
                _4201 <= _4139;
    end
    assign _4193 = _4149 == _3486;
    assign _4194 = _4146 & _4193;
    always @(posedge _412) begin
        if (_410)
            _4195 <= _4335;
        else
            if (_4194)
                _4195 <= _4139;
    end
    assign _4187 = _4149 == _3480;
    assign _4188 = _4146 & _4187;
    always @(posedge _412) begin
        if (_410)
            _4189 <= _4335;
        else
            if (_4188)
                _4189 <= _4139;
    end
    assign _4181 = _4149 == _3474;
    assign _4182 = _4146 & _4181;
    always @(posedge _412) begin
        if (_410)
            _4183 <= _4335;
        else
            if (_4182)
                _4183 <= _4139;
    end
    assign _4175 = _4149 == _3468;
    assign _4176 = _4146 & _4175;
    always @(posedge _412) begin
        if (_410)
            _4177 <= _4335;
        else
            if (_4176)
                _4177 <= _4139;
    end
    assign _4169 = _4149 == _3462;
    assign _4170 = _4146 & _4169;
    always @(posedge _412) begin
        if (_410)
            _4171 <= _4335;
        else
            if (_4170)
                _4171 <= _4139;
    end
    assign _4163 = _4149 == _3456;
    assign _4164 = _4146 & _4163;
    always @(posedge _412) begin
        if (_410)
            _4165 <= _4335;
        else
            if (_4164)
                _4165 <= _4139;
    end
    assign _4157 = _4149 == _2851;
    assign _4158 = _4146 & _4157;
    always @(posedge _412) begin
        if (_410)
            _4159 <= _4335;
        else
            if (_4158)
                _4159 <= _4139;
    end
    assign _4524 = _4149 + _2851;
    assign _4525 = _4146 ? _4524 : _4149;
    assign _207 = _4525;
    always @(posedge _412) begin
        if (_410)
            _4149 <= _2849;
        else
            _4149 <= _207;
    end
    assign _4151 = _4149 == _2849;
    assign _4152 = _4146 & _4151;
    assign _4533 = _4532 ? g_byte : _4530;
    assign _4531 = _4527 ? g_byte : _4530;
    assign _4534 = _2514 ? _4533 : _4531;
    assign _208 = _4534;
    always @(posedge _412) begin
        if (_410)
            _4530 <= _1461;
        else
            _4530 <= _208;
    end
    assign _4661 = _2507 ? _4530 : g_byte;
    assign _4603 = _4602 ? f_eng_d : _4539;
    assign _4601 = _4536 ? f_eng_d : _4539;
    assign _4604 = _2587 ? _4603 : _4601;
    assign _209 = _4604;
    always @(posedge _412) begin
        if (_410)
            _4539 <= _1461;
        else
            _4539 <= _209;
    end
    assign _4592 = f_rx_sr[0:0];
    assign _4594 = { _4592,
                     _1448 };
    assign _4590 = f_rx_sr[7:7];
    assign _4591 = { _1448,
                     _4590 };
    assign _4595 = f_rx_msb ? _4594 : _4591;
    assign _4585 = f_rx_sr[1:0];
    assign _4587 = { _4585,
                     _1435 };
    assign _4583 = f_rx_sr[7:6];
    assign _4584 = { _1435,
                     _4583 };
    assign _4588 = f_rx_msb ? _4587 : _4584;
    assign _4578 = f_rx_sr[2:0];
    assign _4580 = { _4578,
                     _2849 };
    assign _4576 = f_rx_sr[7:5];
    assign _4577 = { _2849,
                     _4576 };
    assign _4581 = f_rx_msb ? _4580 : _4577;
    assign _4571 = f_rx_sr[3:0];
    assign _4573 = { _4571,
                     _2230 };
    assign _4569 = f_rx_sr[7:4];
    assign _4570 = { _2230,
                     _4569 };
    assign _4574 = f_rx_msb ? _4573 : _4570;
    assign _4564 = f_rx_sr[4:0];
    assign _4566 = { _4564,
                     _1307 };
    assign _4562 = f_rx_sr[7:3];
    assign _4563 = { _1307,
                     _4562 };
    assign _4567 = f_rx_msb ? _4566 : _4563;
    assign _4557 = f_rx_sr[5:0];
    assign _4559 = { _4557,
                     _3638 };
    assign _4555 = f_rx_sr[7:2];
    assign _4556 = { _3638,
                     _4555 };
    assign _4560 = f_rx_msb ? _4559 : _4556;
    assign _4550 = f_rx_sr[6:0];
    assign _4552 = { _4550,
                     _1299 };
    assign _4548 = f_rx_sr[7:1];
    assign _4549 = { _1299,
                     _4548 };
    assign _4553 = f_rx_msb ? _4552 : _4549;
    assign _4608 = f_a_rx_op == _1453;
    assign _4610 = _4608 ? _2686 : f_rx_msb;
    assign _4606 = f_a_rx_op == _1452;
    assign _4612 = _4606 ? _1299 : _4610;
    assign _4613 = f_act_en ? _4612 : f_rx_msb;
    assign _210 = _4613;
    always @(posedge _412) begin
        if (_410)
            f_rx_msb <= _1299;
        else
            f_rx_msb <= _210;
    end
    assign _4546 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4541 = _2190 - f_rx_n;
    assign _4542 = _4541[2:0];
    always @* begin
        case (_4542)
        0:
            _4596 <= _4546;
        1:
            _4596 <= _4553;
        2:
            _4596 <= _4560;
        3:
            _4596 <= _4567;
        4:
            _4596 <= _4574;
        5:
            _4596 <= _4581;
        6:
            _4596 <= _4588;
        default:
            _4596 <= _4595;
        endcase
    end
    assign _4625 = f_rx_sr[6:0];
    assign _4626 = { _4625,
                     _4622 };
    assign _4623 = f_rx_sr[7:1];
    assign _4621 = _457[7:7];
    assign _4620 = _457[6:6];
    assign _4619 = _457[5:5];
    assign _4618 = _457[4:4];
    assign _4617 = _457[3:3];
    assign _4616 = _457[2:2];
    assign _4615 = _457[1:1];
    assign _4614 = _457[0:0];
    always @* begin
        case (_2566)
        0:
            _4622 <= _4614;
        1:
            _4622 <= _4615;
        2:
            _4622 <= _4616;
        3:
            _4622 <= _4617;
        4:
            _4622 <= _4618;
        5:
            _4622 <= _4619;
        6:
            _4622 <= _4620;
        default:
            _4622 <= _4621;
        endcase
    end
    assign _4624 = { _4622,
                     _4623 };
    always @* begin
        case (f_a_rx_op)
        0:
            _4627 <= f_rx_sr;
        1:
            _4627 <= _4624;
        2:
            _4627 <= _4626;
        default:
            _4627 <= f_rx_sr;
        endcase
    end
    assign _4628 = f_act_en ? _4627 : f_rx_sr;
    assign _211 = _4628;
    always @(posedge _412) begin
        if (_410)
            f_rx_sr <= _1461;
        else
            f_rx_sr <= _211;
    end
    assign _4597 = f_partial ? _4596 : f_rx_sr;
    always @(posedge _412) begin
        if (_410)
            f_eng_d <= _1461;
        else
            f_eng_d <= _4597;
    end
    assign _4602 = _2546 & f_eng_push;
    assign _4653 = _4602 ? _2546 : _1299;
    assign _4535 = ~ _2546;
    assign _4536 = _4535 & f_eng_push;
    assign _4651 = _4536 ? _2686 : _2546;
    assign _4646 = f_rx_n + _2225;
    assign _4643 = f_rx_n == _2190;
    assign _4644 = ~ _4643;
    assign _4647 = _4644 ? _4646 : f_rx_n;
    assign _4639 = f_rx_n + _2225;
    assign _4636 = f_rx_n == _2190;
    assign _4637 = ~ _4636;
    assign _4640 = _4637 ? _4639 : f_rx_n;
    assign _4632 = f_a_rx_op == _2838;
    assign _4634 = _4632 ? _2230 : f_rx_n;
    assign _4630 = f_a_rx_op == _1453;
    assign _4641 = _4630 ? _4640 : _4634;
    assign _4629 = f_a_rx_op == _1452;
    assign _4648 = _4629 ? _4647 : _4641;
    assign _4649 = f_act_en ? _4648 : f_rx_n;
    assign _212 = _4649;
    always @(posedge _412) begin
        if (_410)
            f_rx_n <= _2230;
        else
            f_rx_n <= _212;
    end
    assign _2574 = f_rx_n == _2230;
    assign _2575 = ~ _2574;
    assign _2565 = _934[102:100];
    assign _2564 = _928[102:100];
    assign _2563 = _922[102:100];
    assign _2562 = _450[102:100];
    always @* begin
        case (f_winner)
        0:
            _2566 <= _2562;
        1:
            _2566 <= _2563;
        2:
            _2566 <= _2564;
        default:
            _2566 <= _2565;
        endcase
    end
    assign _2567 = _2566[0:0];
    assign _2561 = ~ f_entry_now;
    assign f_partial = _2561 & _2567;
    assign _2569 = ~ f_partial;
    assign _2576 = _2569 | _2575;
    assign _2554 = _934[97:96];
    assign _2553 = _928[97:96];
    assign _2552 = _922[97:96];
    assign _2551 = _450[97:96];
    always @* begin
        case (f_winner)
        0:
            _2555 <= _2551;
        1:
            _2555 <= _2552;
        2:
            _2555 <= _2553;
        default:
            _2555 <= _2554;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3638 : _2555;
    assign _2559 = f_a_rx_op == _2838;
    assign _2560 = f_act_en & _2559;
    assign _2577 = _2560 & _2576;
    always @(posedge _412) begin
        if (_410)
            f_eng_push <= _1299;
        else
            f_eng_push <= _2577;
    end
    assign _2586 = _2546 | f_eng_push;
    assign _2583 = _2507 | _2510;
    assign _2584 = ~ _2583;
    assign _2582 = ~ _2475;
    assign _2585 = _2582 & _2584;
    assign _2587 = _2585 & _2586;
    assign _4654 = _2587 ? _4653 : _4651;
    assign _213 = _4654;
    always @(posedge _412) begin
        if (_410)
            _2546 <= _1299;
        else
            _2546 <= _213;
    end
    assign _4660 = _2546 ? _4539 : f_eng_d;
    assign _4532 = _2507 & _2510;
    assign _4658 = _4532 ? _2507 : _1299;
    assign _2508 = _318 & _330;
    assign _2509 = ~ _2508;
    assign _2510 = _1797 & _2509;
    assign _4526 = ~ _2507;
    assign _4527 = _4526 & _2510;
    assign _4656 = _4527 ? _2686 : _2507;
    assign _4659 = _2514 ? _4658 : _4656;
    assign _214 = _4659;
    always @(posedge _412) begin
        if (_410)
            _2507 <= _1299;
        else
            _2507 <= _214;
    end
    assign _2513 = _2507 | _2510;
    assign _2512 = ~ _2475;
    assign _2514 = _2512 & _2513;
    assign _4662 = _2514 ? _4661 : _4660;
    assign _4663 = _2475 ? g_byte_0 : _4662;
    assign _215 = _4663;
    assign _216 = _215;
    assign _4138 = { gnd,
                     _216 };
    assign _218 = host_tx_data;
    assign _220 = host_tx_mark;
    assign _4137 = { _220,
                     _218 };
    assign _4139 = _389 ? _4138 : _4137;
    always @(posedge _412) begin
        if (_410)
            _4153 <= _4335;
        else
            if (_4152)
                _4153 <= _4139;
    end
    assign _5210 = _4136 + _2851;
    assign _5207 = ~ f_tx_empty;
    assign _2677 = ~ _330;
    assign _2678 = _318 & _2677;
    assign _2679 = ~ _2678;
    assign _2675 = ~ _2674;
    assign _1761 = ~ _330;
    assign _5196 = ~ _328;
    assign _5197 = _330 & _5196;
    assign _5198 = _5197 | _1757;
    assign _5201 = _5198 ? _1452 : _1453;
    assign _5189 = ~ _1779;
    assign _5190 = _1771 & _5189;
    assign _5191 = _848 | _5190;
    assign _5192 = _5191 | _5181;
    assign _5194 = _5192 ? _1453 : _5188;
    assign _5175 = g_run + _2402;
    assign _5172 = g_run + _2402;
    assign _5168 = vdd == g_last;
    assign _5166 = g_run == _1307;
    assign _5167 = ~ _5166;
    assign _5169 = _5167 & _5168;
    assign _5173 = _5169 ? _5172 : _2402;
    assign _5164 = _295 == _1453;
    assign _5176 = _5164 ? _5175 : _5173;
    assign _5177 = _5176 == _234;
    assign _5158 = g_run + _2402;
    assign _5154 = gnd == g_last;
    assign _5152 = g_run == _1307;
    assign _5153 = ~ _5152;
    assign _5155 = _5153 & _5154;
    assign _5159 = _5155 ? _5158 : _2402;
    assign _5150 = _295 == _1453;
    assign _5161 = _5150 ? _1307 : _5159;
    assign _5162 = _5161 == _234;
    assign _5178 = _2453 ? _5177 : _5162;
    assign _5179 = _1713 & _5178;
    assign _5180 = ~ _5179;
    assign _5146 = g_left == _4022;
    assign _5144 = g_left == _1435;
    assign _5147 = _3999 ? _5146 : _5144;
    assign _5139 = g_cnt + _5624;
    assign _5140 = _5139 == _1732;
    assign _5137 = g_cnt == _1732;
    assign _5141 = _1734 ? _5140 : _5137;
    assign _5135 = ~ _2462;
    assign _5136 = _1710 & _5135;
    assign _5142 = _5136 & _5141;
    assign _5148 = _5142 & _5147;
    assign _5181 = _5148 & _5180;
    assign _5183 = _5181 ? _2838 : _5134;
    assign _5185 = _2462 ? _3638 : _5183;
    assign _5131 = _1779 ? _5129 : _2838;
    assign _5125 = _1550 & _1548;
    assign _5127 = _5125 ? _1453 : g_mode;
    assign _5129 = _1759 ? _1453 : _5127;
    assign _5132 = _1771 ? _5131 : _5129;
    assign _4694 = _1779 ? _4693 : _4666;
    assign _4695 = _1771 ? _4694 : _4666;
    assign _221 = _4695;
    always @(posedge _412) begin
        if (_410)
            _4666 <= _1299;
        else
            _4666 <= _221;
    end
    assign _4707 = ~ _4693;
    assign _4705 = ~ f_lane1_out;
    assign _4706 = _4693 ? f_lane1_out : _4705;
    always @* begin
        case (_324)
        0:
            _4708 <= _4693;
        1:
            _4708 <= _4706;
        2:
            _4708 <= _4707;
        default:
            _4708 <= _4693;
        endcase
    end
    assign _4709 = _1779 ? _4708 : _2686;
    assign _4710 = _1771 ? _4709 : f_lane1_out;
    assign _1767 = g_ph == _1411;
    assign _1764 = ~ _1665;
    assign _1763 = ~ _1659;
    assign _1765 = _1763 & _1764;
    assign _1768 = _1765 & _1767;
    assign _1769 = _1555 ? vdd : _1768;
    assign _1770 = _328 ? _1708 : _1769;
    assign _4702 = ~ _1770;
    assign _4699 = _324 == _1453;
    assign _4696 = ~ _330;
    assign _4697 = _1528 & _4696;
    assign _4700 = _4697 & _4699;
    assign _4701 = _4700 & _1709;
    assign _4703 = _4701 & _4702;
    assign _4711 = _4703 ? _4666 : _4710;
    assign _4713 = _2428 ? _2686 : _4711;
    assign _4715 = _1754 ? _2686 : _4713;
    assign _4717 = _2413 ? _2686 : _4715;
    assign _4719 = _2411 ? _2686 : _4717;
    assign _222 = _4719;
    always @(posedge _412) begin
        if (_410)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _222;
    end
    assign _2426 = _1541 == f_lane1_out;
    assign _2427 = ~ _2426;
    assign _2420 = _324 == _1453;
    assign _2421 = ~ _2420;
    assign _2417 = ~ _328;
    assign _224 = host_lane1_readback;
    assign _2414 = ~ _330;
    assign _2415 = _1528 & _2414;
    assign _2416 = _2415 & _224;
    assign _2418 = _2416 & _2417;
    assign _2422 = _2418 & _2421;
    assign _2423 = _2422 & _1709;
    assign _2428 = _2423 & _2427;
    assign _5134 = _2428 ? _3638 : _5132;
    assign _1706 = ~ _1700;
    assign _1707 = _1703 & _1706;
    always @(posedge _412) begin
        if (_410)
            _1703 <= _1299;
        else
            _1703 <= _1700;
    end
    assign _1704 = ~ _1703;
    assign _1696 = _454[7:7];
    assign _1695 = _454[6:6];
    assign _1694 = _454[5:5];
    assign _1693 = _454[4:4];
    assign _1692 = _454[3:3];
    assign _1691 = _454[2:2];
    assign _1690 = _454[1:1];
    assign _1689 = _454[0:0];
    assign _226 = host_lane1_clk_pin;
    always @* begin
        case (_226)
        0:
            _1697 <= _1689;
        1:
            _1697 <= _1690;
        2:
            _1697 <= _1691;
        3:
            _1697 <= _1692;
        4:
            _1697 <= _1693;
        5:
            _1697 <= _1694;
        6:
            _1697 <= _1695;
        default:
            _1697 <= _1696;
        endcase
    end
    always @(posedge _412) begin
        if (_410)
            _1700 <= _1299;
        else
            _1700 <= _1697;
    end
    assign _1705 = _1700 & _1704;
    assign _228 = host_lane1_clk_edge;
    assign _1708 = _228 ? _1707 : _1705;
    assign _1687 = _1681 == _1411;
    assign _1684 = _1602 == _1681;
    assign _1675 = _322[15:2];
    assign _1676 = { _3638,
                     _1675 };
    assign _1672 = _322[15:1];
    assign _1673 = { _1299,
                     _1672 };
    assign _1677 = _1673 + _1676;
    assign _1669 = _322[15:1];
    assign _1670 = { _1299,
                     _1669 };
    assign _1667 = _330 & _1552;
    assign _1678 = _1667 ? _1677 : _1670;
    always @(posedge _412) begin
        if (_410)
            _1681 <= _1411;
        else
            _1681 <= _1678;
    end
    assign _1682 = g_ph == _1681;
    assign _1666 = ~ _1665;
    assign _1683 = _1666 & _1682;
    assign _1658 = ~ g_hoff;
    assign _1635 = _1632[17:0];
    assign _1629 = _1566 + _1568;
    always @(posedge _412) begin
        if (_410)
            _1632 <= _1947;
        else
            _1632 <= _1629;
    end
    assign _1633 = _1632[18:18];
    assign _1634 = ~ _1633;
    assign _1636 = { _1634,
                     _1635 };
    assign _1627 = _1619[17:0];
    assign _1625 = _1619[18:18];
    assign _1626 = ~ _1625;
    assign _1628 = { _1626,
                     _1627 };
    assign _1637 = _1628 < _1636;
    assign _1622 = _1619[17:0];
    assign _1617 = ~ _1597;
    assign _1616 = ~ _1615;
    assign _1618 = _1616 & _1617;
    assign _1612 = { gnd,
                     g_ph };
    assign _1605 = g_ph == _1411;
    assign _1606 = { _1605,
                     _1605 };
    assign _1607 = { _1606,
                     _1606 };
    assign _1608 = { _1607,
                     _1607 };
    assign _1609 = { _1608,
                     _1608 };
    assign _1610 = { _1609,
                     _1605 };
    assign _1603 = { gnd,
                     _1602 };
    assign _1611 = _1603 | _1610;
    assign _1596 = ~ _1595;
    assign _5121 = ~ g_hoff;
    assign _5118 = _1550 & _1548;
    assign _5119 = _5118 & _1552;
    assign _5120 = _5119 ? _1595 : g_hoff;
    assign _1661 = _1645 < g_ph;
    assign _1662 = ~ _1661;
    assign _1602 = g_ph - _5624;
    assign _5104 = g_ph + _5624;
    assign _5105 = _1665 ? _5104 : g_ph;
    assign _5106 = _1659 ? _1602 : _5105;
    assign _5108 = _1555 ? _1411 : _5106;
    assign _5110 = _5108 + _5624;
    assign _4751 = _4747 == _1366;
    assign _4743 = { gnd,
                     _322 };
    always @(posedge _412) begin
        if (_410)
            _4746 <= _1366;
        else
            _4746 <= _4743;
    end
    assign _4737 = { gnd,
                     _322 };
    assign _4739 = _4737 - _4444;
    always @(posedge _412) begin
        if (_410)
            _4742 <= _1366;
        else
            _4742 <= _4739;
    end
    assign _230 = host_lane1_div_frac;
    assign _4755 = { gnd,
                     _230 };
    assign _4757 = _4756[7:0];
    assign _4758 = _4753 ? _4757 : _4728;
    assign _4759 = _4725 ? _4758 : _4728;
    assign _4761 = _2413 ? _1461 : _4759;
    assign _231 = _4761;
    always @(posedge _412) begin
        if (_410)
            _4728 <= _1461;
        else
            _4728 <= _231;
    end
    assign _4754 = { gnd,
                     _4728 };
    assign _4756 = _4754 + _4755;
    assign _4762 = _4756[8:8];
    assign _4763 = _4753 ? _4762 : g_extra_0;
    assign _4764 = _4725 ? _4763 : g_extra_0;
    assign _4766 = _2413 ? _1299 : _4764;
    assign _232 = _4766;
    always @(posedge _412) begin
        if (_410)
            g_extra_0 <= _1299;
        else
            g_extra_0 <= _232;
    end
    assign _4747 = g_extra_0 ? _4746 : _4742;
    assign _4733 = { gnd,
                     g_ph };
    assign _4748 = _4733 == _4747;
    assign _1664 = _1639 & _1663;
    assign _1665 = _1664 & g_hoff;
    assign _4731 = ~ _1665;
    assign _4730 = ~ _1659;
    assign _4732 = _4730 & _4731;
    assign _4749 = _4732 & _4748;
    assign _4752 = _1555 ? _4751 : _4749;
    assign _4729 = ~ _328;
    assign _4753 = _4729 & _4752;
    assign _5112 = _4753 ? _1411 : _5110;
    assign _4724 = ~ _328;
    assign _5101 = ~ _1837;
    assign _2288 = f_pkt_tx_req1 | _2287;
    assign _2264 = f_pkt_tx_req0 | _2261;
    assign _2265 = ~ _2264;
    assign _5081 = f_pkt_gh & _4819;
    assign _5028 = f_pkt_wr1 ? _1299 : f_pkt_wv1;
    assign _1821 = _1819 == _1452;
    assign f_pkt_wr1 = f_rmw_go & _1821;
    assign _1803 = ~ f_pkt_wv1;
    assign _1823 = _1803 | f_pkt_wr1;
    assign _1798 = _318 & _330;
    assign _1792 = ~ g_rx_push;
    assign _1786 = g_bitpos + _2402;
    assign _1781 = ~ _1718;
    assign g_tx_bit_0 = _1771 & _1779;
    assign _1782 = g_tx_bit_0 & _1781;
    assign _1783 = _1782 & g_data_left;
    assign _1784 = _1743 | _1783;
    assign _1787 = _1784 ? _1786 : g_bitpos;
    assign _1789 = _1787 == _1307;
    assign _1790 = ~ _1789;
    assign _1755 = _1754 & _330;
    assign _1791 = _1755 & _1790;
    assign _1793 = _1791 & _1792;
    always @(posedge _412) begin
        if (_410)
            _1796 <= _1299;
        else
            _1796 <= _1793;
    end
    assign _1748 = g_bitpos == _2729;
    assign _1739 = g_cnt[5:0];
    assign _1740 = _1739 < _242;
    assign _1741 = ~ _1740;
    assign _1735 = g_cnt[15:6];
    assign _1737 = _1735 == _1311;
    assign _1738 = ~ _1737;
    assign _1742 = _1738 | _1741;
    assign _234 = host_lane1_stuff_len;
    assign _5020 = g_run + _2402;
    assign _5021 = _2453 ? _5020 : _1307;
    assign _5016 = g_run + _2402;
    assign _5012 = _2453 == g_last;
    assign _5010 = g_run == _1307;
    assign _5011 = ~ _5010;
    assign _5013 = _5011 & _5012;
    assign _5017 = _5013 ? _5016 : _2402;
    assign _5008 = _295 == _1453;
    assign _5022 = _5008 ? _5021 : _5017;
    assign _5023 = _2462 ? _5006 : _5022;
    assign _5002 = g_run + _2402;
    assign _5003 = _4693 ? _5002 : _1307;
    assign _4998 = g_run + _2402;
    assign _4994 = _4693 == g_last;
    assign _4992 = g_run == _1307;
    assign _4993 = ~ _4992;
    assign _4995 = _4993 & _4994;
    assign _4999 = _4995 ? _4998 : _2402;
    assign _4990 = _295 == _1453;
    assign _5004 = _4990 ? _5003 : _4999;
    assign _4782 = _4781 ? _4779 : g_lim_0;
    assign _4783 = g_len_cap_0 ? _4782 : g_lim_0;
    assign _235 = _4783;
    always @(posedge _412) begin
        if (_410)
            g_lim_0 <= _1461;
        else
            g_lim_0 <= _235;
    end
    assign _1731 = { _1461,
                     g_lim_0 };
    assign _237 = host_lane1_frame_bits;
    assign _3977 = g_sr_0[14:0];
    assign _3978 = { _3977,
                     _2453 };
    assign _4784 = _1719 ? _3978 : g_sr_0;
    assign _4785 = _2462 ? g_sr_0 : _4784;
    assign _4786 = _1710 ? _4785 : g_sr_0;
    assign _4788 = _2413 ? _1411 : _4786;
    assign _238 = _4788;
    always @(posedge _412) begin
        if (_410)
            g_sr_0 <= _1411;
        else
            g_sr_0 <= _238;
    end
    assign _4774 = g_sr_0[3:0];
    assign _240 = host_lane1_len_max;
    assign _4775 = _240 < _4774;
    assign _4776 = _4775 ? _240 : _4774;
    assign _4778 = { _1299,
                     _4776,
                     _1307 };
    assign _242 = host_lane1_skip;
    assign _4772 = { _3638,
                     _242 };
    assign _4779 = _4772 + _4778;
    assign _4780 = { _1461,
                     _4779 };
    assign _4781 = _4780 < _237;
    assign _4809 = _4781 ? _2686 : g_len_known_0;
    assign _4795 = g_cnt[5:0];
    assign _4796 = _4795 == _279;
    assign _4791 = g_cnt[15:6];
    assign _4793 = _4791 == _1311;
    assign _4789 = ~ _281;
    assign _244 = host_lane1_len_en;
    assign _4790 = _244 & _4789;
    assign _4794 = _4790 & _4793;
    assign _4797 = _4794 & _4796;
    assign _4799 = _4797 ? _2686 : g_len_cap_0;
    assign _4800 = _1734 ? _4799 : g_len_cap_0;
    assign _4801 = _1719 ? _4800 : g_len_cap_0;
    assign _4802 = _2462 ? g_len_cap_0 : _4801;
    assign _4803 = _1710 ? _4802 : g_len_cap_0;
    assign _4805 = g_len_cap_0 ? _1299 : _4803;
    assign _4807 = _2413 ? _1299 : _4805;
    assign _245 = _4807;
    always @(posedge _412) begin
        if (_410)
            g_len_cap_0 <= _1299;
        else
            g_len_cap_0 <= _245;
    end
    assign _4810 = g_len_cap_0 ? _4809 : g_len_known_0;
    assign _4812 = _2413 ? _1299 : _4810;
    assign _246 = _4812;
    always @(posedge _412) begin
        if (_410)
            g_len_known_0 <= _1299;
        else
            g_len_known_0 <= _246;
    end
    assign _1732 = g_len_known_0 ? _1731 : _237;
    assign _4982 = g_cnt + _5624;
    assign _4983 = _1734 ? _4982 : _4980;
    assign _4984 = _1719 ? _4983 : _4980;
    assign _4957 = _2462 ? _4956 : _2453;
    assign _4690 = _4682[7:7];
    assign _4689 = _4682[6:6];
    assign _4688 = _4682[5:5];
    assign _4687 = _4682[4:4];
    assign _4686 = _4682[3:3];
    assign _4685 = _4682[2:2];
    assign _4684 = _4682[1:1];
    assign _4680 = _4672[7:7];
    assign _4679 = _4672[6:6];
    assign _4678 = _4672[5:5];
    assign _4677 = _4672[4:4];
    assign _4676 = _4672[3:3];
    assign _4675 = _4672[2:2];
    assign _4674 = _4672[1:1];
    assign _2345 = _405[127:120];
    assign _2344 = _405[119:112];
    assign _2343 = _405[111:104];
    assign _2342 = _405[103:96];
    assign _2341 = _405[95:88];
    assign _2340 = _405[87:80];
    assign _2339 = _405[79:72];
    assign _2338 = _405[71:64];
    assign _2337 = _405[63:56];
    assign _2336 = _405[55:48];
    assign _2335 = _405[47:40];
    assign _2334 = _405[39:32];
    assign _2333 = _405[31:24];
    assign _2332 = _405[23:16];
    assign _2331 = _405[15:8];
    assign _2330 = _405[7:0];
    always @* begin
        case (_1819)
        0:
            _2152 <= f_pkt_wa0;
        1:
            _2152 <= f_pkt_wa1;
        2:
            _2152 <= _2151;
        default:
            _2152 <= _2151;
        endcase
    end
    assign _2306 = f_pkt_addr0[11:0];
    assign _4813 = f_pkt_addr0[11:0];
    assign _4814 = f_pkt_acc0 ? _4813 : f_pkt_wa0;
    assign _247 = _4814;
    always @(posedge _412) begin
        if (_410)
            f_pkt_wa0 <= _1468;
        else
            f_pkt_wa0 <= _247;
    end
    assign _2307 = f_pkt_tx_req0 ? _2306 : f_pkt_wa0;
    assign _2303 = f_pkt_addr1[11:0];
    assign _4815 = f_pkt_addr1[11:0];
    assign _4816 = f_pkt_acc1 ? _4815 : f_pkt_wa1;
    assign _248 = _4816;
    always @(posedge _412) begin
        if (_410)
            f_pkt_wa1 <= _1468;
        else
            f_pkt_wa1 <= _248;
    end
    assign _2304 = f_pkt_tx_req1 ? _2303 : f_pkt_wa1;
    assign _1518 = ~ f_sweeping;
    assign _250 = host_pkt_addr;
    assign _1506 = { gnd,
                     _250 };
    assign _1512 = _1506 < _1511;
    assign _1513 = _253 & _1512;
    assign _4820 = ~ _4819;
    assign _4821 = f_pkt_gh & _4820;
    assign _251 = _4821;
    always @(posedge _412) begin
        if (_410)
            _2323 <= _1299;
        else
            _2323 <= _251;
    end
    assign _4848 = _1819 == _1453;
    assign _4849 = f_rmw_go & _4848;
    assign _253 = host_pkt_we;
    assign _4822 = _1519 ? _253 : _4819;
    assign _254 = _4822;
    always @(posedge _412) begin
        if (_410)
            _4819 <= _1299;
        else
            _4819 <= _254;
    end
    assign _4845 = ~ _4819;
    assign _1835 = f_pkt_addr1 < _1511;
    assign _1836 = ~ _1835;
    assign _1830 = { gnd,
                     _1827 };
    assign _256 = host_pkt1_start;
    assign _1829 = { gnd,
                     _256 };
    assign f_pkt_addr1 = _1829 + _1830;
    assign _1832 = f_pkt_addr1[12:12];
    assign _1833 = ~ _1832;
    assign _258 = host_pkt1_len;
    assign _4829 = 12'b000000000001;
    assign _4830 = _1827 + _4829;
    assign _4827 = _1827 + _4829;
    assign _4825 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4828 = _4825 ? _4827 : _1827;
    assign _4831 = f_pkt_acc1 ? _4830 : _4828;
    assign _4833 = _4824 ? _1468 : _4831;
    assign _259 = _4833;
    always @(posedge _412) begin
        if (_410)
            _1827 <= _1468;
        else
            _1827 <= _259;
    end
    assign _1828 = _1827 < _258;
    assign _1834 = _1828 & _1833;
    assign _1837 = _1834 & _1836;
    assign _2283 = ~ _2282;
    assign _2278 = ~ _2277;
    assign _2273 = _1550 | _1528;
    assign _4841 = _4824 ? _2686 : _2271;
    assign _4843 = _4839 ? _1299 : _4841;
    assign _260 = _4843;
    always @(posedge _412) begin
        if (_410)
            _2271 <= _1299;
        else
            _2271 <= _260;
    end
    assign _2267 = ~ _330;
    assign _2268 = _318 & _2267;
    assign _2272 = _2268 & _2271;
    assign _2274 = _2272 & _2273;
    assign _2279 = _2274 & _2278;
    assign _2284 = _2279 & _2283;
    assign f_pkt_tx_req1 = _2284 & _1837;
    assign _2294 = f_pkt_tx_req1 | _2287;
    assign _2295 = ~ _2294;
    assign _2291 = f_pkt_tx_req0 | _2261;
    assign _2292 = ~ _2291;
    assign _2293 = _2240 & _2292;
    assign _2296 = _2293 & _2295;
    assign f_pkt_gh = _2296 & _2299;
    assign _4846 = f_pkt_gh & _4845;
    assign _4850 = _4846 | _4849;
    assign _4852 = _4850 ? _1299 : _2299;
    assign _4854 = _1519 ? _2686 : _4852;
    assign _4856 = f_spec_we ? _1299 : _4854;
    assign _261 = _4856;
    always @(posedge _412) begin
        if (_410)
            _2299 <= _1299;
        else
            _2299 <= _261;
    end
    assign _4857 = _2299 | _2323;
    assign _262 = _4857;
    assign _1514 = _262 | _1513;
    assign _1515 = _264 & _1514;
    assign _1516 = ~ _1515;
    assign _264 = host_pkt_req;
    assign _1517 = _264 & _1516;
    assign _1519 = _1517 & _1518;
    assign _4858 = _1519 ? _250 : _2151;
    assign _265 = _4858;
    always @(posedge _412) begin
        if (_410)
            _2151 <= _1468;
        else
            _2151 <= _265;
    end
    assign _2305 = f_pkt_g1 ? _2304 : _2151;
    assign _2308 = f_pkt_g0 ? _2307 : _2305;
    assign _2309 = f_rmw_go ? _2152 : _2308;
    assign _4859 = _2309[3:0];
    assign _266 = _4859;
    always @(posedge _412) begin
        if (_410)
            _2329 <= _2230;
        else
            _2329 <= _266;
    end
    always @* begin
        case (_2329)
        0:
            _2346 <= _2330;
        1:
            _2346 <= _2331;
        2:
            _2346 <= _2332;
        3:
            _2346 <= _2333;
        4:
            _2346 <= _2334;
        5:
            _2346 <= _2335;
        6:
            _2346 <= _2336;
        7:
            _2346 <= _2337;
        8:
            _2346 <= _2338;
        9:
            _2346 <= _2339;
        10:
            _2346 <= _2340;
        11:
            _2346 <= _2341;
        12:
            _2346 <= _2342;
        13:
            _2346 <= _2343;
        14:
            _2346 <= _2344;
        default:
            _2346 <= _2345;
        endcase
    end
    assign _4863 = _2282 ? _2346 : _4862;
    assign _267 = _4863;
    always @(posedge _412) begin
        if (_410)
            _4862 <= _1461;
        else
            _4862 <= _267;
    end
    assign _268 = _4862;
    assign _4667 = ~ _330;
    assign _4668 = _318 & _4667;
    assign _4669 = _4668 ? _268 : _4341;
    assign _269 = _2277;
    assign _2673 = ~ _269;
    assign _2671 = ~ _330;
    assign _2672 = _318 & _2671;
    assign _2674 = _2672 ? _2673 : f_tx_empty;
    assign _4671 = _2674 ? _1459 : _4669;
    assign _4870 = g_byte[7:1];
    assign _4871 = { _2453,
                     _4870 };
    assign _4868 = g_byte[6:0];
    assign _4869 = { _4868,
                     _2453 };
    assign _4872 = _272 ? _4871 : _4869;
    assign _4873 = _1743 ? _4872 : _4867;
    assign _4874 = _1734 ? _4873 : _4867;
    assign _4875 = _1719 ? _4874 : _4867;
    assign _4876 = _2462 ? _4867 : _4875;
    assign _4864 = g_data_left ? _4672 : g_byte;
    assign _4865 = _1718 ? g_byte : _4864;
    assign _4866 = _1779 ? _4865 : g_byte;
    assign _4867 = _1771 ? _4866 : g_byte;
    assign _4877 = _1710 ? _4876 : _4867;
    assign _270 = _4877;
    always @(posedge _412) begin
        if (_410)
            g_byte <= _1461;
        else
            g_byte <= _270;
    end
    assign _2668 = g_bitpos == _1307;
    assign _2665 = ~ _1718;
    assign _2666 = _2665 & g_data_left;
    assign _2669 = _2666 & _2668;
    assign _4672 = _2669 ? _4671 : g_byte;
    assign _4673 = _4672[0:0];
    assign _4681 = { _4673,
                     _4674,
                     _4675,
                     _4676,
                     _4677,
                     _4678,
                     _4679,
                     _4680 };
    assign _272 = host_lane1_lsb_first;
    assign _4682 = _272 ? _4672 : _4681;
    assign _4683 = _4682[0:0];
    assign _4885 = g_bitpos + _2402;
    assign _4886 = _1743 ? _4885 : _4883;
    assign _4887 = _1734 ? _4886 : _4883;
    assign _4888 = _1719 ? _4887 : _4883;
    assign _4889 = _2462 ? _4883 : _4888;
    assign _4879 = g_bitpos + _2402;
    assign _4880 = g_data_left ? _4879 : g_bitpos;
    assign _4881 = _1718 ? g_bitpos : _4880;
    assign _4882 = _1779 ? _4881 : g_bitpos;
    assign _4883 = _1771 ? _4882 : g_bitpos;
    assign _4890 = _1710 ? _4889 : _4883;
    assign _4892 = _2413 ? _1307 : _4890;
    assign _273 = _4892;
    always @(posedge _412) begin
        if (_410)
            g_bitpos <= _1307;
        else
            g_bitpos <= _273;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4691 <= _4683;
        1:
            _4691 <= _4684;
        2:
            _4691 <= _4685;
        3:
            _4691 <= _4686;
        4:
            _4691 <= _4687;
        5:
            _4691 <= _4688;
        6:
            _4691 <= _4689;
        default:
            _4691 <= _4690;
        endcase
    end
    assign _275 = host_lane1_crc_inv;
    assign _277 = host_lane1_init;
    assign _4945 = g_crc[30:0];
    assign _4947 = { _4945,
                     _1299 };
    assign _4938 = g_crc[31:31];
    assign _4939 = _2453 ^ _4938;
    assign _4941 = _4939 ? _286 : _2869;
    assign _4935 = g_crc[30:0];
    assign _4937 = { _4935,
                     _1299 };
    assign _4942 = _4937 ^ _4941;
    assign _279 = host_lane1_len_pos;
    assign _4931 = g_cnt[5:0];
    assign _4932 = _4931 < _279;
    assign _4933 = ~ _4932;
    assign _4926 = g_cnt[15:6];
    assign _4928 = _4926 == _1311;
    assign _4929 = ~ _4928;
    assign _281 = host_lane1_crc_resid;
    assign _4925 = ~ _281;
    assign _4930 = _4925 | _4929;
    assign _4934 = _4930 | _4933;
    assign _4943 = _4934 ? _4942 : _4924;
    assign _4944 = _1734 ? _4943 : _4924;
    assign _283 = host_lane1_crc_width;
    assign _4902 = g_left - _4022;
    assign _4903 = _3999 ? _4902 : _4900;
    assign _4904 = _1719 ? _4903 : _4900;
    assign _4905 = _2462 ? _4900 : _4904;
    assign _4896 = g_left - _4022;
    assign _4897 = g_data_left ? g_left : _4896;
    assign _4898 = _1718 ? g_left : _4897;
    assign _4899 = _1779 ? _4898 : g_left;
    assign _4900 = _1771 ? _4899 : g_left;
    assign _4906 = _1710 ? _4905 : _4900;
    assign _4907 = _4894 ? _283 : _4906;
    assign _4909 = _2413 ? _1435 : _4907;
    assign _284 = _4909;
    always @(posedge _412) begin
        if (_410)
            g_left <= _1435;
        else
            g_left <= _284;
    end
    assign _1777 = g_left == _1435;
    assign _1778 = ~ _1777;
    assign _3997 = ~ g_data_left;
    assign _3996 = _1710 & _1719;
    assign _3998 = _3996 & _3997;
    assign _3999 = _3998 & _1778;
    assign _4948 = _3999 ? _4947 : _4944;
    assign _4949 = _1719 ? _4948 : _4924;
    assign _4950 = _2462 ? _4924 : _4949;
    assign _286 = host_lane1_poly;
    assign _4916 = g_crc[31:31];
    assign _4917 = _4693 ^ _4916;
    assign _4919 = _4917 ? _286 : _2869;
    assign _4913 = g_crc[30:0];
    assign _4915 = { _4913,
                     _1299 };
    assign _4920 = _4915 ^ _4919;
    assign _4910 = g_crc[30:0];
    assign _4912 = { _4910,
                     _1299 };
    assign _4921 = g_data_left ? _4920 : _4912;
    assign _4922 = _1718 ? g_crc : _4921;
    assign _4923 = _1779 ? _4922 : g_crc;
    assign _4924 = _1771 ? _4923 : g_crc;
    assign _4951 = _1710 ? _4950 : _4924;
    assign _4952 = _2413 ? _277 : _4951;
    assign _4954 = _2411 ? _2869 : _4952;
    assign _287 = _4954;
    always @(posedge _412) begin
        if (_410)
            g_crc <= _2869;
        else
            g_crc <= _287;
    end
    assign _4003 = g_crc[31:31];
    assign _4004 = _4003 ^ _275;
    assign _4692 = g_data_left ? _4691 : _4004;
    assign _4693 = _1718 ? _2459 : _4692;
    assign _4955 = _1779 ? _4693 : g_last;
    assign _4956 = _1771 ? _4955 : g_last;
    assign _4958 = _1710 ? _4957 : _4956;
    assign _4960 = _2413 ? _2686 : _4958;
    assign _288 = _4960;
    always @(posedge _412) begin
        if (_410)
            g_last <= vdd;
        else
            g_last <= _288;
    end
    assign _2458 = ~ g_last;
    assign _2455 = _295 == _1452;
    assign _2459 = _2455 ? _2458 : gnd;
    assign _4962 = _324 == _1452;
    assign _4963 = _4962 ? _1541 : g_prev;
    assign _4964 = _1710 ? _4963 : g_prev;
    assign _4966 = _2413 ? _2686 : _4964;
    assign _289 = _4966;
    always @(posedge _412) begin
        if (_410)
            g_prev <= vdd;
        else
            g_prev <= _289;
    end
    assign _2452 = _1541 == g_prev;
    assign _4967 = _1639 ? _1541 : _2448;
    assign _4968 = _1710 ? _2448 : _4967;
    assign _290 = _4968;
    always @(posedge _412) begin
        if (_410)
            _2448 <= _1299;
        else
            _2448 <= _290;
    end
    assign _2444 = ~ _1639;
    assign _4970 = _1639 ? _2686 : _2442;
    assign _4972 = _1710 ? _1299 : _4970;
    assign _4974 = _2413 ? _1299 : _4972;
    assign _291 = _4974;
    always @(posedge _412) begin
        if (_410)
            _2442 <= _1299;
        else
            _2442 <= _291;
    end
    assign _2438 = ~ _328;
    assign _2439 = _1552 & _2438;
    assign _2443 = _2439 & _2442;
    assign _2445 = _2443 & _2444;
    assign _2449 = _2445 ? _2448 : _1541;
    assign _2437 = _324 == _1452;
    assign _2453 = _2437 ? _2452 : _2449;
    assign _2460 = _2453 == _2459;
    assign _2461 = ~ _2460;
    assign _2462 = _1718 & _2461;
    assign _4985 = _2462 ? _4980 : _4984;
    assign _4976 = g_cnt + _5624;
    assign _4977 = g_data_left ? _4976 : g_cnt;
    assign _4978 = _1718 ? g_cnt : _4977;
    assign _4979 = _1779 ? _4978 : g_cnt;
    assign _4980 = _1771 ? _4979 : g_cnt;
    assign _4986 = _1710 ? _4985 : _4980;
    assign _4988 = _2413 ? _1411 : _4986;
    assign _292 = _4988;
    always @(posedge _412) begin
        if (_410)
            g_cnt <= _1411;
        else
            g_cnt <= _292;
    end
    assign g_data_left = g_cnt < _1732;
    assign _1772 = _1718 | g_data_left;
    assign _1779 = _1772 | _1778;
    assign _5005 = _1779 ? _5004 : g_run;
    assign _5006 = _1771 ? _5005 : g_run;
    assign _5024 = _1710 ? _5023 : _5006;
    assign _5026 = _2413 ? _1307 : _5024;
    assign _293 = _5026;
    always @(posedge _412) begin
        if (_410)
            g_run <= _1307;
        else
            g_run <= _293;
    end
    assign _1717 = g_run == _234;
    assign _295 = host_lane1_stuff;
    assign _1712 = _295 == _3638;
    assign _1713 = ~ _1712;
    assign _1718 = _1713 & _1717;
    assign _1719 = ~ _1718;
    assign _1720 = _1710 & _1719;
    assign _1734 = _1720 & g_data_left;
    assign _1743 = _1734 & _1742;
    assign g_rx_push = _1743 & _1748;
    always @(posedge _412) begin
        if (_410)
            _1752 <= _1299;
        else
            _1752 <= g_rx_push;
    end
    assign _1797 = _1752 | _1796;
    assign f_pkt_push1 = _1797 & _1798;
    assign _1824 = f_pkt_push1 & _1823;
    assign f_pkt_acc1 = _1824 & _1837;
    assign _5030 = f_pkt_acc1 ? _2686 : _5028;
    assign _5032 = f_spec_we ? _1299 : _5030;
    assign _296 = _5032;
    always @(posedge _412) begin
        if (_410)
            f_pkt_wv1 <= _1299;
        else
            f_pkt_wv1 <= _296;
    end
    assign _2286 = _318 & _330;
    assign _2287 = _2286 & f_pkt_wv1;
    assign _5079 = f_pkt_g1 & _2287;
    assign _2260 = _368 & _384;
    assign _2261 = _2260 & f_pkt_wv0;
    assign _1508 = 7'b1000000;
    assign _5036 = _1508 < _298;
    assign _298 = host_spec_locs;
    assign _5034 = _298 == _1448;
    assign _5037 = _5034 | _5036;
    assign _5039 = _5037 ? _1508 : _298;
    assign _5040 = f_spec_we ? _5039 : _1509;
    assign _299 = _5040;
    always @(posedge _412) begin
        if (_410)
            _1509 <= _1508;
        else
            _1509 <= _299;
    end
    assign _1511 = { _1509,
                     _1435 };
    assign _2135 = f_pkt_addr0 < _1511;
    assign _2136 = ~ _2135;
    assign _2130 = { gnd,
                     _2127 };
    assign _301 = host_pkt0_start;
    assign _2129 = { gnd,
                     _301 };
    assign f_pkt_addr0 = _2129 + _2130;
    assign _2132 = f_pkt_addr0[12:12];
    assign _2133 = ~ _2132;
    assign _303 = host_pkt0_len;
    assign _5059 = _2127 + _4829;
    assign _5056 = _2127 + _4829;
    assign _5054 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5057 = _5054 ? _5056 : _2127;
    assign _5043 = f_pkt_g1 ? _1452 : _1453;
    assign _5045 = f_pkt_g0 ? _3638 : _5043;
    assign _304 = _5045;
    always @(posedge _412) begin
        if (_410)
            _1819 <= _3638;
        else
            _1819 <= _304;
    end
    assign _2121 = _1819 == _3638;
    assign _1815 = ~ _1814;
    assign f_rmw_go = _1806 & _1815;
    assign f_pkt_wr0 = f_rmw_go & _2121;
    assign _5047 = f_pkt_wr0 ? _1299 : f_pkt_wv0;
    assign _5049 = f_pkt_acc0 ? _2686 : _5047;
    assign _5051 = f_spec_we ? _1299 : _5049;
    assign _305 = _5051;
    always @(posedge _412) begin
        if (_410)
            f_pkt_wv0 <= _1299;
        else
            f_pkt_wv0 <= _305;
    end
    assign _2119 = ~ f_pkt_wv0;
    assign _2123 = _2119 | f_pkt_wr0;
    assign _2114 = _368 & _384;
    assign f_pkt_push0 = _2113 & _2114;
    assign _2124 = f_pkt_push0 & _2123;
    assign f_pkt_acc0 = _2124 & _2137;
    assign _5060 = f_pkt_acc0 ? _5059 : _5057;
    assign _5062 = _5053 ? _1468 : _5060;
    assign _306 = _5062;
    always @(posedge _412) begin
        if (_410)
            _2127 <= _1468;
        else
            _2127 <= _306;
    end
    assign _2128 = _2127 < _303;
    assign _2134 = _2128 & _2133;
    assign _2137 = _2134 & _2136;
    assign _5069 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5071 = _5053 ? _1299 : _5069;
    assign _5073 = _5068 ? _1299 : _5071;
    assign _307 = _5073;
    always @(posedge _412) begin
        if (_410)
            _2256 <= _1299;
        else
            _2256 <= _307;
    end
    assign _2257 = ~ _2256;
    assign _2252 = ~ _2251;
    assign _2247 = _1869 | _1847;
    assign _5075 = _5053 ? _2686 : _2245;
    assign _5077 = _5068 ? _1299 : _5075;
    assign _308 = _5077;
    always @(posedge _412) begin
        if (_410)
            _2245 <= _1299;
        else
            _2245 <= _308;
    end
    assign _2241 = ~ _384;
    assign _2242 = _368 & _2241;
    assign _2246 = _2242 & _2245;
    assign _2248 = _2246 & _2247;
    assign _2253 = _2248 & _2252;
    assign _2258 = _2253 & _2257;
    assign f_pkt_tx_req0 = _2258 & _2137;
    assign _2262 = f_pkt_tx_req0 | _2261;
    assign f_pkt_g0 = _2240 & _2262;
    assign _5078 = f_pkt_g0 & _2261;
    assign _5080 = _5078 | _5079;
    assign _5082 = _5080 | _5081;
    assign _310 = host_spec_locs_we;
    assign f_spec_we = _310 & _1486;
    assign _5084 = f_spec_we ? _1299 : _5082;
    assign _311 = _5084;
    always @(posedge _412) begin
        if (_410)
            _1806 <= _1299;
        else
            _1806 <= _311;
    end
    assign _2239 = ~ _1806;
    assign _1812 = ~ f_sweeping;
    assign _313 = host_rec_we;
    assign _1811 = _313 & _1486;
    assign f_store_we = _1811 & _1812;
    assign _1808 = f_beat < _2372;
    assign f_fetch_rd = f_in_fetch & _1808;
    assign _1810 = f_fetch_rd | f_sweeping;
    assign _1814 = _1810 | f_store_we;
    assign _2238 = ~ _1814;
    assign _2240 = _2238 & _2239;
    assign _2266 = _2240 & _2265;
    assign f_pkt_g1 = _2266 & _2288;
    assign _5085 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5087 = _4824 ? _1299 : _5085;
    assign _5089 = _4839 ? _1299 : _5087;
    assign _314 = _5089;
    always @(posedge _412) begin
        if (_410)
            _2282 <= _1299;
        else
            _2282 <= _314;
    end
    assign _5094 = _2282 ? _2686 : _2277;
    assign _5090 = ~ _330;
    assign _5091 = _318 & _5090;
    assign _5092 = _5091 & _2676;
    assign _5096 = _5092 ? _1299 : _5094;
    assign _4824 = _385 == _2731;
    assign _5098 = _4824 ? _1299 : _5096;
    assign _4837 = _385 == _2372;
    assign _4835 = _385 == _2730;
    assign _4838 = _4835 | _4837;
    assign _4839 = _4838 | _419;
    assign _5100 = _4839 ? _1299 : _5098;
    assign _315 = _5100;
    always @(posedge _412) begin
        if (_410)
            _2277 <= _1299;
        else
            _2277 <= _315;
    end
    assign _5102 = _2277 | _5101;
    assign _316 = _5102;
    assign _1756 = ~ _330;
    assign _318 = host_pkt1_en;
    assign _1757 = _318 & _1756;
    assign _1758 = _1550 & _1757;
    assign _1759 = _1758 & _316;
    assign _4721 = _1550 & _1548;
    assign _4720 = _1528 | _848;
    assign _4722 = _4720 | _4721;
    assign _4723 = _4722 | _1759;
    assign _4725 = _4723 & _4724;
    assign _5113 = _4725 ? _5112 : g_ph;
    assign _5115 = _2413 ? _1411 : _5113;
    assign _319 = _5115;
    always @(posedge _412) begin
        if (_410)
            g_ph <= _1411;
        else
            g_ph <= _319;
    end
    assign _1660 = g_ph < _1645;
    assign _1590 = _1582[7:7];
    assign _1589 = _1582[6:6];
    assign _1588 = _1582[5:5];
    assign _1587 = _1582[4:4];
    assign _1586 = _1582[3:3];
    assign _1585 = _1582[2:2];
    assign _1584 = _1582[1:1];
    assign _1583 = _1582[0:0];
    always @* begin
        case (_326)
        0:
            _1591 <= _1583;
        1:
            _1591 <= _1584;
        2:
            _1591 <= _1585;
        3:
            _1591 <= _1586;
        4:
            _1591 <= _1587;
        5:
            _1591 <= _1588;
        6:
            _1591 <= _1589;
        default:
            _1591 <= _1590;
        endcase
    end
    always @(posedge _412) begin
        if (_410)
            _1594 <= _1299;
        else
            _1594 <= _1591;
    end
    assign _1595 = _1594 == _1541;
    assign _1614 = ~ g_hoff;
    assign _1615 = _1614 & _1595;
    assign _1663 = _1615 ? _1662 : _1660;
    assign _1654 = _1619[17:0];
    assign _1652 = _1619[18:18];
    assign _1653 = ~ _1652;
    assign _1655 = { _1653,
                     _1654 };
    assign _1650 = _1647[17:0];
    assign _1641 = _322[15:1];
    assign _1642 = { _1299,
                     _1641 };
    always @(posedge _412) begin
        if (_410)
            _1645 <= _1411;
        else
            _1645 <= _1642;
    end
    assign _1647 = { gnd,
                     _1645,
                     _1452 };
    assign _1648 = _1647[18:18];
    assign _1649 = ~ _1648;
    assign _1651 = { _1649,
                     _1650 };
    assign _1656 = _1651 < _1655;
    assign _5116 = _1656 | _1663;
    assign _5117 = _1639 & _5116;
    assign _5122 = _5117 ? _5121 : _5120;
    assign _5124 = _2413 ? _1299 : _5122;
    assign _320 = _5124;
    always @(posedge _412) begin
        if (_410)
            g_hoff <= _1299;
        else
            g_hoff <= _320;
    end
    assign _1597 = g_hoff & _1596;
    assign _1613 = _1597 ? _1612 : _1611;
    assign _1619 = { _1613,
                     _1618,
                     vdd };
    assign _1620 = _1619[18:18];
    assign _1621 = ~ _1620;
    assign _1623 = { _1621,
                     _1622 };
    assign _1575 = _1572[17:0];
    assign _1568 = { _1307,
                     _322 };
    assign _322 = host_lane1_div_int;
    assign _1561 = _322[15:1];
    assign _1562 = { _1299,
                     _1561 };
    assign _1563 = { _1307,
                     _1562 };
    assign _1564 = _1563[16:0];
    assign _1566 = { _1564,
                     _3638 };
    assign _1569 = _1566 - _1568;
    always @(posedge _412) begin
        if (_410)
            _1572 <= _1947;
        else
            _1572 <= _1569;
    end
    assign _1573 = _1572[18:18];
    assign _1574 = ~ _1573;
    assign _1576 = { _1574,
                     _1575 };
    assign _1624 = _1576 < _1623;
    assign _1638 = _1624 & _1637;
    assign _848 = g_mode == _2838;
    assign _1557 = _1528 | _848;
    assign _1556 = _1548 & _1552;
    assign _1558 = _1556 & _1557;
    assign _1639 = _1558 & _1638;
    assign _1657 = _1639 & _1656;
    assign _1659 = _1657 & _1658;
    assign _1685 = _1659 ? _1684 : _1683;
    assign _324 = host_lane1_code;
    assign _1552 = _324 == _1453;
    assign _1553 = ~ _1552;
    assign _1550 = g_mode == _1452;
    assign _1554 = _1550 | _1553;
    assign _1547 = ~ _328;
    always @(posedge _412) begin
        if (_410)
            _1544 <= _1299;
        else
            _1544 <= _1541;
    end
    assign _1537 = _454[7:7];
    assign _1536 = _454[6:6];
    assign _1535 = _454[5:5];
    assign _1534 = _454[4:4];
    assign _1533 = _454[3:3];
    assign _1532 = _454[2:2];
    assign _1531 = _454[1:1];
    assign _1530 = _454[0:0];
    assign _326 = host_lane1_data_pin;
    always @* begin
        case (_326)
        0:
            _1538 <= _1530;
        1:
            _1538 <= _1531;
        2:
            _1538 <= _1532;
        3:
            _1538 <= _1533;
        4:
            _1538 <= _1534;
        5:
            _1538 <= _1535;
        6:
            _1538 <= _1536;
        default:
            _1538 <= _1537;
        endcase
    end
    always @(posedge _412) begin
        if (_410)
            _1541 <= _1299;
        else
            _1541 <= _1538;
    end
    assign _1545 = _1541 ^ _1544;
    assign _1546 = _330 & _1545;
    assign _1548 = _1546 & _1547;
    assign _1555 = _1548 & _1554;
    assign _1688 = _1555 ? _1687 : _1685;
    assign _328 = host_lane1_clk_pin_en;
    assign _1709 = _328 ? _1708 : _1688;
    assign _330 = host_lane1_dir;
    assign _1529 = _1528 & _330;
    assign _1710 = _1529 & _1709;
    assign _5186 = _1710 ? _5185 : _5134;
    assign _1754 = _385 == _2730;
    assign _5188 = _1754 ? _3638 : _5186;
    assign _4894 = _385 == _2729;
    assign _5195 = _4894 ? _5194 : _5188;
    assign _2413 = _385 == _2731;
    assign _5202 = _2413 ? _5201 : _5195;
    assign _2410 = _385 == _2372;
    assign _2411 = _2410 | _419;
    assign _5204 = _2411 ? _3638 : _5202;
    assign _331 = _5204;
    always @(posedge _412) begin
        if (_410)
            g_mode <= _3638;
        else
            g_mode <= _331;
    end
    assign _1528 = g_mode == _1453;
    assign _1760 = _1528 | _1759;
    assign _1762 = _1760 & _1761;
    assign _1771 = _1762 & _1770;
    assign _2670 = _1771 & _2669;
    assign _2676 = _2670 & _2675;
    assign _2680 = _2676 & _2679;
    assign _2661 = ~ _384;
    assign _2662 = _368 & _2661;
    assign _2663 = ~ _2662;
    assign _2664 = _2660 & _2663;
    assign _2681 = _2664 | _2680;
    assign _2646 = f_a_tx_op == _1453;
    assign _2644 = f_a_tx_op == _1452;
    assign _2647 = _2644 | _2646;
    assign _5205 = f_act_en & _2647;
    assign _5206 = _5205 | _2681;
    assign _332 = _5206;
    assign _5208 = _332 & _5207;
    assign _5211 = _5208 ? _5210 : _4136;
    assign _333 = _5211;
    always @(posedge _412) begin
        if (_410)
            _4136 <= _2849;
        else
            _4136 <= _333;
    end
    always @* begin
        case (_4136)
        0:
            _4340 <= _4153;
        1:
            _4340 <= _4159;
        2:
            _4340 <= _4165;
        3:
            _4340 <= _4171;
        4:
            _4340 <= _4177;
        5:
            _4340 <= _4183;
        6:
            _4340 <= _4189;
        7:
            _4340 <= _4195;
        8:
            _4340 <= _4201;
        9:
            _4340 <= _4207;
        10:
            _4340 <= _4213;
        11:
            _4340 <= _4219;
        12:
            _4340 <= _4225;
        13:
            _4340 <= _4231;
        14:
            _4340 <= _4237;
        15:
            _4340 <= _4243;
        16:
            _4340 <= _4249;
        17:
            _4340 <= _4255;
        18:
            _4340 <= _4261;
        19:
            _4340 <= _4267;
        20:
            _4340 <= _4273;
        21:
            _4340 <= _4279;
        22:
            _4340 <= _4285;
        23:
            _4340 <= _4291;
        24:
            _4340 <= _4297;
        25:
            _4340 <= _4303;
        26:
            _4340 <= _4309;
        27:
            _4340 <= _4315;
        28:
            _4340 <= _4321;
        29:
            _4340 <= _4327;
        30:
            _4340 <= _4333;
        default:
            _4340 <= _4339;
        endcase
    end
    assign _4341 = _4340[7:0];
    assign _4373 = ~ _384;
    assign _4374 = _368 & _4373;
    assign _4375 = _4374 ? _206 : _4341;
    assign _334 = _2251;
    assign _2657 = ~ _334;
    assign _2655 = ~ _384;
    assign _2656 = _368 & _2655;
    assign _2658 = _2656 ? _2657 : f_tx_empty;
    assign _4377 = _2658 ? _1459 : _4375;
    assign _5218 = g_byte_0[7:1];
    assign _5219 = { _2392,
                     _5218 };
    assign _5216 = g_byte_0[6:0];
    assign _5217 = { _5216,
                     _2392 };
    assign _5220 = _337 ? _5219 : _5217;
    assign _5221 = _2059 ? _5220 : _5215;
    assign _5222 = _2050 ? _5221 : _5215;
    assign _5223 = _2035 ? _5222 : _5215;
    assign _5224 = _2401 ? _5215 : _5223;
    assign _5212 = g_data_left_0 ? _4378 : g_byte_0;
    assign _5213 = _2034 ? g_byte_0 : _5212;
    assign _5214 = _2095 ? _5213 : g_byte_0;
    assign _5215 = _2087 ? _5214 : g_byte_0;
    assign _5225 = _2026 ? _5224 : _5215;
    assign _335 = _5225;
    always @(posedge _412) begin
        if (_410)
            g_byte_0 <= _1461;
        else
            g_byte_0 <= _335;
    end
    assign _4378 = _2653 ? _4377 : g_byte_0;
    assign _4379 = _4378[0:0];
    assign _4387 = { _4379,
                     _4380,
                     _4381,
                     _4382,
                     _4383,
                     _4384,
                     _4385,
                     _4386 };
    assign _337 = host_lane0_lsb_first;
    assign _4388 = _337 ? _4378 : _4387;
    assign _4389 = _4388[0:0];
    assign _5233 = g_bitpos_0 + _2402;
    assign _5234 = _2059 ? _5233 : _5231;
    assign _5235 = _2050 ? _5234 : _5231;
    assign _5236 = _2035 ? _5235 : _5231;
    assign _5237 = _2401 ? _5231 : _5236;
    assign _5227 = g_bitpos_0 + _2402;
    assign _5228 = g_data_left_0 ? _5227 : g_bitpos_0;
    assign _5229 = _2034 ? g_bitpos_0 : _5228;
    assign _5230 = _2095 ? _5229 : g_bitpos_0;
    assign _5231 = _2087 ? _5230 : g_bitpos_0;
    assign _5238 = _2026 ? _5237 : _5231;
    assign _5240 = _2352 ? _1307 : _5238;
    assign _338 = _5240;
    always @(posedge _412) begin
        if (_410)
            g_bitpos_0 <= _1307;
        else
            g_bitpos_0 <= _338;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4397 <= _4389;
        1:
            _4397 <= _4390;
        2:
            _4397 <= _4391;
        3:
            _4397 <= _4392;
        4:
            _4397 <= _4393;
        5:
            _4397 <= _4394;
        6:
            _4397 <= _4395;
        default:
            _4397 <= _4396;
        endcase
    end
    assign _340 = host_lane0_crc_inv;
    assign _342 = host_lane0_init;
    assign _5293 = g_crc_0[30:0];
    assign _5295 = { _5293,
                     _1299 };
    assign _5286 = g_crc_0[31:31];
    assign _5287 = _2392 ^ _5286;
    assign _5289 = _5287 ? _351 : _2869;
    assign _5283 = g_crc_0[30:0];
    assign _5285 = { _5283,
                     _1299 };
    assign _5290 = _5285 ^ _5289;
    assign _344 = host_lane0_len_pos;
    assign _5279 = g_cnt_0[5:0];
    assign _5280 = _5279 < _344;
    assign _5281 = ~ _5280;
    assign _5274 = g_cnt_0[15:6];
    assign _5276 = _5274 == _1311;
    assign _5277 = ~ _5276;
    assign _346 = host_lane0_crc_resid;
    assign _5273 = ~ _346;
    assign _5278 = _5273 | _5277;
    assign _5282 = _5278 | _5281;
    assign _5291 = _5282 ? _5290 : _5272;
    assign _5292 = _2050 ? _5291 : _5272;
    assign _348 = host_lane0_crc_width;
    assign _5250 = g_left_0 - _4022;
    assign _5251 = _4075 ? _5250 : _5248;
    assign _5252 = _2035 ? _5251 : _5248;
    assign _5253 = _2401 ? _5248 : _5252;
    assign _5244 = g_left_0 - _4022;
    assign _5245 = g_data_left_0 ? g_left_0 : _5244;
    assign _5246 = _2034 ? g_left_0 : _5245;
    assign _5247 = _2095 ? _5246 : g_left_0;
    assign _5248 = _2087 ? _5247 : g_left_0;
    assign _5254 = _2026 ? _5253 : _5248;
    assign _5255 = _5242 ? _348 : _5254;
    assign _5257 = _2352 ? _1435 : _5255;
    assign _349 = _5257;
    always @(posedge _412) begin
        if (_410)
            g_left_0 <= _1435;
        else
            g_left_0 <= _349;
    end
    assign _2093 = g_left_0 == _1435;
    assign _2094 = ~ _2093;
    assign _4073 = ~ g_data_left_0;
    assign _4072 = _2026 & _2035;
    assign _4074 = _4072 & _4073;
    assign _4075 = _4074 & _2094;
    assign _5296 = _4075 ? _5295 : _5292;
    assign _2035 = ~ _2034;
    assign _5297 = _2035 ? _5296 : _5272;
    assign _5298 = _2401 ? _5272 : _5297;
    assign _351 = host_lane0_poly;
    assign _5264 = g_crc_0[31:31];
    assign _5265 = _4399 ^ _5264;
    assign _5267 = _5265 ? _351 : _2869;
    assign _5261 = g_crc_0[30:0];
    assign _5263 = { _5261,
                     _1299 };
    assign _5268 = _5263 ^ _5267;
    assign _5258 = g_crc_0[30:0];
    assign _5260 = { _5258,
                     _1299 };
    assign _5269 = g_data_left_0 ? _5268 : _5260;
    assign _5270 = _2034 ? g_crc_0 : _5269;
    assign _5271 = _2095 ? _5270 : g_crc_0;
    assign _5272 = _2087 ? _5271 : g_crc_0;
    assign _5299 = _2026 ? _5298 : _5272;
    assign _5300 = _2352 ? _342 : _5299;
    assign _5302 = _2350 ? _2869 : _5300;
    assign _352 = _5302;
    always @(posedge _412) begin
        if (_410)
            g_crc_0 <= _2869;
        else
            g_crc_0 <= _352;
    end
    assign _4079 = g_crc_0[31:31];
    assign _4080 = _4079 ^ _340;
    assign _4398 = g_data_left_0 ? _4397 : _4080;
    assign _4399 = _2034 ? _2398 : _4398;
    assign _5303 = _2095 ? _4399 : g_last_0;
    assign _5304 = _2087 ? _5303 : g_last_0;
    assign _5306 = _2026 ? _5305 : _5304;
    assign _5308 = _2352 ? _2686 : _5306;
    assign _353 = _5308;
    always @(posedge _412) begin
        if (_410)
            g_last_0 <= vdd;
        else
            g_last_0 <= _353;
    end
    assign _2397 = ~ g_last_0;
    assign _2394 = _360 == _1452;
    assign _2398 = _2394 ? _2397 : gnd;
    assign _5310 = _378 == _1452;
    assign _5311 = _5310 ? _1860 : g_prev_0;
    assign _5312 = _2026 ? _5311 : g_prev_0;
    assign _5314 = _2352 ? _2686 : _5312;
    assign _354 = _5314;
    always @(posedge _412) begin
        if (_410)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _354;
    end
    assign _2391 = _1860 == g_prev_0;
    assign _5315 = _1955 ? _1860 : _2387;
    assign _5316 = _2026 ? _2387 : _5315;
    assign _355 = _5316;
    always @(posedge _412) begin
        if (_410)
            _2387 <= _1299;
        else
            _2387 <= _355;
    end
    assign _2383 = ~ _1955;
    assign _5318 = _1955 ? _2686 : _2381;
    assign _5320 = _2026 ? _1299 : _5318;
    assign _5322 = _2352 ? _1299 : _5320;
    assign _356 = _5322;
    always @(posedge _412) begin
        if (_410)
            _2381 <= _1299;
        else
            _2381 <= _356;
    end
    assign _2377 = ~ _380;
    assign _2378 = _1871 & _2377;
    assign _2382 = _2378 & _2381;
    assign _2384 = _2382 & _2383;
    assign _2388 = _2384 ? _2387 : _1860;
    assign _2376 = _378 == _1452;
    assign _2392 = _2376 ? _2391 : _2388;
    assign _2399 = _2392 == _2398;
    assign _2400 = ~ _2399;
    assign _2401 = _2034 & _2400;
    assign _5333 = _2401 ? _5328 : _5332;
    assign _5324 = g_cnt_0 + _5624;
    assign _5325 = g_data_left_0 ? _5324 : g_cnt_0;
    assign _5326 = _2034 ? g_cnt_0 : _5325;
    assign _5327 = _2095 ? _5326 : g_cnt_0;
    assign _5328 = _2087 ? _5327 : g_cnt_0;
    assign _5334 = _2026 ? _5333 : _5328;
    assign _5336 = _2352 ? _1411 : _5334;
    assign _357 = _5336;
    always @(posedge _412) begin
        if (_410)
            g_cnt_0 <= _1411;
        else
            g_cnt_0 <= _357;
    end
    assign g_data_left_0 = g_cnt_0 < _2048;
    assign _2088 = _2034 | g_data_left_0;
    assign _2095 = _2088 | _2094;
    assign _5353 = _2095 ? _5352 : g_run_0;
    assign _5354 = _2087 ? _5353 : g_run_0;
    assign _5372 = _2026 ? _5371 : _5354;
    assign _5374 = _2352 ? _1307 : _5372;
    assign _358 = _5374;
    always @(posedge _412) begin
        if (_410)
            g_run_0 <= _1307;
        else
            g_run_0 <= _358;
    end
    assign _2033 = g_run_0 == _192;
    assign _360 = host_lane0_stuff;
    assign _2028 = _360 == _3638;
    assign _2029 = ~ _2028;
    assign _2034 = _2029 & _2033;
    assign _2649 = ~ _2034;
    assign _2650 = _2649 & g_data_left_0;
    assign _2653 = _2650 & _2652;
    assign _2022 = ~ _2016;
    assign _2023 = _2019 & _2022;
    always @(posedge _412) begin
        if (_410)
            _2019 <= _1299;
        else
            _2019 <= _2016;
    end
    assign _2020 = ~ _2019;
    assign _2012 = _454[7:7];
    assign _2011 = _454[6:6];
    assign _2010 = _454[5:5];
    assign _2009 = _454[4:4];
    assign _2008 = _454[3:3];
    assign _2007 = _454[2:2];
    assign _2006 = _454[1:1];
    assign _2005 = _454[0:0];
    assign _362 = host_lane0_clk_pin;
    always @* begin
        case (_362)
        0:
            _2013 <= _2005;
        1:
            _2013 <= _2006;
        2:
            _2013 <= _2007;
        3:
            _2013 <= _2008;
        4:
            _2013 <= _2009;
        5:
            _2013 <= _2010;
        6:
            _2013 <= _2011;
        default:
            _2013 <= _2012;
        endcase
    end
    always @(posedge _412) begin
        if (_410)
            _2016 <= _1299;
        else
            _2016 <= _2013;
    end
    assign _2021 = _2016 & _2020;
    assign _364 = host_lane0_clk_edge;
    assign _2024 = _364 ? _2023 : _2021;
    assign _2083 = g_ph_0 == _1411;
    assign _1980 = _1955 & _1979;
    assign _1981 = _1980 & g_hoff_0;
    assign _2080 = ~ _1981;
    assign _2079 = ~ _1975;
    assign _2081 = _2079 & _2080;
    assign _2084 = _2081 & _2083;
    assign _2085 = _1874 ? vdd : _2084;
    assign _2086 = _380 ? _2024 : _2085;
    assign _2077 = ~ _384;
    assign _2076 = _1847 | _2075;
    assign _2078 = _2076 & _2077;
    assign _2087 = _2078 & _2086;
    assign _2654 = _2087 & _2653;
    assign _2660 = _2654 & _2659;
    assign _5375 = ~ _384;
    assign _5376 = _368 & _5375;
    assign _5377 = _5376 & _2660;
    assign _5381 = _5377 ? _1299 : _5379;
    assign _5053 = _385 == _2402;
    assign _5383 = _5053 ? _1299 : _5381;
    assign _5066 = _385 == _2372;
    assign _5064 = _385 == _2371;
    assign _5067 = _5064 | _5066;
    assign _5068 = _5067 | _419;
    assign _5385 = _5068 ? _1299 : _5383;
    assign _365 = _5385;
    always @(posedge _412) begin
        if (_410)
            _2251 <= _1299;
        else
            _2251 <= _365;
    end
    assign _5387 = _2251 | _5386;
    assign _366 = _5387;
    assign _2072 = ~ _384;
    assign _368 = host_pkt0_en;
    assign _2073 = _368 & _2072;
    assign _2074 = _1869 & _2073;
    assign _2075 = _2074 & _366;
    assign _4427 = _1869 & _1867;
    assign _4426 = _1847 | _834;
    assign _4428 = _4426 | _4427;
    assign _4429 = _4428 | _2075;
    assign _4431 = _4429 & _4430;
    assign _5398 = _4431 ? _5397 : g_ph_0;
    assign _5400 = _2352 ? _1411 : _5398;
    assign _369 = _5400;
    always @(posedge _412) begin
        if (_410)
            g_ph_0 <= _1411;
        else
            g_ph_0 <= _369;
    end
    assign _1976 = g_ph_0 < _1961;
    assign _1906 = _1582[7:7];
    assign _1905 = _1582[6:6];
    assign _1904 = _1582[5:5];
    assign _1903 = _1582[4:4];
    assign _1902 = _1582[3:3];
    assign _1901 = _1582[2:2];
    assign _1900 = _1582[1:1];
    assign _371 = pins_hn;
    always @(posedge _412) begin
        if (_410)
            _1582 <= _1461;
        else
            _1582 <= _371;
    end
    assign _1899 = _1582[0:0];
    always @* begin
        case (_376)
        0:
            _1907 <= _1899;
        1:
            _1907 <= _1900;
        2:
            _1907 <= _1901;
        3:
            _1907 <= _1902;
        4:
            _1907 <= _1903;
        5:
            _1907 <= _1904;
        6:
            _1907 <= _1905;
        default:
            _1907 <= _1906;
        endcase
    end
    always @(posedge _412) begin
        if (_410)
            _1910 <= _1299;
        else
            _1910 <= _1907;
    end
    assign _1911 = _1910 == _1860;
    assign _1930 = ~ g_hoff_0;
    assign _1931 = _1930 & _1911;
    assign _1979 = _1931 ? _1978 : _1976;
    assign _1970 = _1935[17:0];
    assign _1968 = _1935[18:18];
    assign _1969 = ~ _1968;
    assign _1971 = { _1969,
                     _1970 };
    assign _1966 = _1963[17:0];
    assign _1957 = _374[15:1];
    assign _1958 = { _1299,
                     _1957 };
    always @(posedge _412) begin
        if (_410)
            _1961 <= _1411;
        else
            _1961 <= _1958;
    end
    assign _1963 = { gnd,
                     _1961,
                     _1452 };
    assign _1964 = _1963[18:18];
    assign _1965 = ~ _1964;
    assign _1967 = { _1965,
                     _1966 };
    assign _1972 = _1967 < _1971;
    assign _5401 = _1972 | _1979;
    assign _5402 = _1955 & _5401;
    assign _5407 = _5402 ? _5406 : _5405;
    assign _5409 = _2352 ? _1299 : _5407;
    assign _372 = _5409;
    always @(posedge _412) begin
        if (_410)
            g_hoff_0 <= _1299;
        else
            g_hoff_0 <= _372;
    end
    assign _1913 = g_hoff_0 & _1912;
    assign _1929 = _1913 ? _1928 : _1927;
    assign _1935 = { _1929,
                     _1934,
                     vdd };
    assign _1936 = _1935[18:18];
    assign _1937 = ~ _1936;
    assign _1939 = { _1937,
                     _1938 };
    assign _1894 = _1891[17:0];
    assign _1887 = { _1307,
                     _374 };
    assign _374 = host_lane0_div_int;
    assign _1880 = _374[15:1];
    assign _1881 = { _1299,
                     _1880 };
    assign _1882 = { _1307,
                     _1881 };
    assign _1883 = _1882[16:0];
    assign _1885 = { _1883,
                     _3638 };
    assign _1888 = _1885 - _1887;
    always @(posedge _412) begin
        if (_410)
            _1891 <= _1947;
        else
            _1891 <= _1888;
    end
    assign _1892 = _1891[18:18];
    assign _1893 = ~ _1892;
    assign _1895 = { _1893,
                     _1894 };
    assign _1940 = _1895 < _1939;
    assign _1954 = _1940 & _1953;
    assign _834 = g_mode_0 == _2838;
    assign _1876 = _1847 | _834;
    assign _1875 = _1867 & _1871;
    assign _1877 = _1875 & _1876;
    assign _1955 = _1877 & _1954;
    assign _1973 = _1955 & _1972;
    assign _1975 = _1973 & _1974;
    assign _2001 = _1975 ? _2000 : _1999;
    assign _1871 = _378 == _1453;
    assign _1872 = ~ _1871;
    assign _1869 = g_mode_0 == _1452;
    assign _1873 = _1869 | _1872;
    assign _1866 = ~ _380;
    always @(posedge _412) begin
        if (_410)
            _1863 <= _1299;
        else
            _1863 <= _1860;
    end
    assign _1856 = _454[7:7];
    assign _1855 = _454[6:6];
    assign _1854 = _454[5:5];
    assign _1853 = _454[4:4];
    assign _1852 = _454[3:3];
    assign _1851 = _454[2:2];
    assign _1850 = _454[1:1];
    assign _1849 = _454[0:0];
    assign _376 = host_lane0_data_pin;
    always @* begin
        case (_376)
        0:
            _1857 <= _1849;
        1:
            _1857 <= _1850;
        2:
            _1857 <= _1851;
        3:
            _1857 <= _1852;
        4:
            _1857 <= _1853;
        5:
            _1857 <= _1854;
        6:
            _1857 <= _1855;
        default:
            _1857 <= _1856;
        endcase
    end
    always @(posedge _412) begin
        if (_410)
            _1860 <= _1299;
        else
            _1860 <= _1857;
    end
    assign _1864 = _1860 ^ _1863;
    assign _1865 = _384 & _1864;
    assign _1867 = _1865 & _1866;
    assign _1874 = _1867 & _1873;
    assign _2004 = _1874 ? _2003 : _2001;
    assign _2025 = _380 ? _2024 : _2004;
    assign _378 = host_lane0_code;
    assign _2359 = _378 == _1453;
    assign _2360 = ~ _2359;
    assign _380 = host_lane0_clk_pin_en;
    assign _2356 = ~ _380;
    assign _382 = host_lane0_readback;
    assign _384 = host_lane0_dir;
    assign _2353 = ~ _384;
    assign _2354 = _1847 & _2353;
    assign _2355 = _2354 & _382;
    assign _2357 = _2355 & _2356;
    assign _2361 = _2357 & _2360;
    assign _2362 = _2361 & _2025;
    assign _2367 = _2362 & _2366;
    assign _5423 = _2367 ? _3638 : _5421;
    assign _5475 = _2026 ? _5474 : _5423;
    assign _2070 = _385 == _2371;
    assign _5477 = _2070 ? _3638 : _5475;
    assign _5242 = _385 == _2735;
    assign _5484 = _5242 ? _5483 : _5477;
    assign _2352 = _385 == _2402;
    assign _5491 = _2352 ? _5490 : _5484;
    assign _3688 = _934[90:88];
    assign _3687 = _928[90:88];
    assign _3686 = _922[90:88];
    assign _3685 = _450[90:88];
    always @* begin
        case (f_winner)
        0:
            _3689 <= _3685;
        1:
            _3689 <= _3686;
        2:
            _3689 <= _3687;
        default:
            _3689 <= _3688;
        endcase
    end
    assign _3681 = _934[87:87];
    assign _3680 = _928[87:87];
    assign _3679 = _922[87:87];
    assign _3678 = _450[87:87];
    always @* begin
        case (f_winner)
        0:
            _3682 <= _3678;
        1:
            _3682 <= _3679;
        2:
            _3682 <= _3680;
        default:
            _3682 <= _3681;
        endcase
    end
    assign _5410 = ~ _3682;
    assign _5411 = _1428 & _5410;
    assign _5413 = _5411 ? _3689 : _1307;
    assign _385 = _5413;
    assign _2349 = _385 == _2372;
    assign _2350 = _2349 | _419;
    assign _5493 = _2350 ? _3638 : _5491;
    assign _386 = _5493;
    always @(posedge _412) begin
        if (_410)
            g_mode_0 <= _3638;
        else
            g_mode_0 <= _386;
    end
    assign _1847 = g_mode_0 == _1453;
    assign _1848 = _1847 & _384;
    assign _2026 = _1848 & _2025;
    assign _2036 = _2026 & _2035;
    assign _2050 = _2036 & g_data_left_0;
    assign _2059 = _2050 & _2058;
    assign g_rx_push_0 = _2059 & _2064;
    always @(posedge _412) begin
        if (_410)
            _2068 <= _1299;
        else
            _2068 <= g_rx_push_0;
    end
    assign _2113 = _2068 | _2112;
    assign _2475 = _2113 & _2474;
    assign _4120 = _2475 | _2514;
    assign _388 = host_rx_to_tx;
    assign _4121 = _388 & _4120;
    assign _389 = _4121;
    assign _4144 = _389 | _4143;
    assign _4146 = _4144 & _4145;
    assign _5494 = _4146 ^ _5208;
    assign _5500 = _5494 ? _5499 : _390;
    always @(posedge _412) begin
        if (_410)
            _5503 <= _1435;
        else
            _5503 <= _5500;
    end
    assign _390 = _5503;
    assign f_tx_empty = _390 == _1435;
    assign _5510 = ~ f_tx_empty;
    assign _5512 = _5510 & f_tx_head_mark;
    assign _5507 = f_a_tx_op == _1453;
    assign _2641 = _541[28:27];
    assign _934 = _449[511:400];
    assign _2639 = _934[95:94];
    assign _928 = _449[399:288];
    assign _2638 = _928[95:94];
    assign _2637 = _922[95:94];
    assign _2636 = _450[95:94];
    always @* begin
        case (f_winner)
        0:
            _2640 <= _2636;
        1:
            _2640 <= _2637;
        2:
            _2640 <= _2638;
        default:
            _2640 <= _2639;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2641 : _2640;
    assign _5505 = f_a_tx_op == _1452;
    assign _5508 = _5505 | _5507;
    assign _5509 = f_act_en & _5508;
    assign _5513 = _5509 ? _5512 : f_tx_last;
    assign _391 = _5513;
    always @(posedge _412) begin
        if (_410)
            f_tx_last <= _1299;
        else
            f_tx_last <= _391;
    end
    assign _1042 = _922[62:62];
    assign _1041 = _1039 == _2230;
    assign _1043 = _1041 & _1042;
    assign _1044 = _1043 & f_tx_last;
    assign _1045 = ~ _1044;
    assign _1039 = _922[61:58];
    always @* begin
        case (_1039)
        0:
            _1046 <= _1045;
        1:
            _1046 <= _799;
        2:
            _1046 <= _803;
        3:
            _1046 <= _807;
        4:
            _1046 <= f_tx_empty;
        5:
            _1046 <= _811;
        6:
            _1046 <= f_flag6;
        7:
            _1046 <= _829;
        8:
            _1046 <= _834;
        9:
            _1046 <= _837;
        10:
            _1046 <= _840;
        11:
            _1046 <= _843;
        12:
            _1046 <= _848;
        13:
            _1046 <= _851;
        14:
            _1046 <= _854;
        default:
            _1046 <= _857;
        endcase
    end
    assign _1047 = _1046 ^ _1042;
    assign _1034 = _922[57:42];
    assign _1036 = _1034 == _1296;
    assign _1025 = _971[57:42];
    assign _1026 = { gnd,
                     _1025 };
    assign _1027 = _1026 + _1014;
    always @(posedge _412) begin
        if (_410)
            _1030 <= _1366;
        else
            _1030 <= _1027;
    end
    assign _1031 = _1030 < _970;
    assign _1032 = ~ _1031;
    assign _1021 = _922[41:26];
    assign _1023 = _1021 == _1411;
    assign _1014 = { _1350,
                     _1013 };
    assign _972 = _971[41:26];
    assign _973 = { gnd,
                    _972 };
    assign _1015 = _973 + _1014;
    always @(posedge _412) begin
        if (_410)
            _1018 <= _1366;
        else
            _1018 <= _1015;
    end
    assign gnd = 1'b0;
    assign _970 = { gnd,
                    _967 };
    assign _1019 = _970 < _1018;
    assign _1020 = ~ _1019;
    assign _1024 = _1020 | _1023;
    assign _1033 = _1024 & _1032;
    assign _5534 = { _1314,
                     _5533 };
    assign _5528 = _491 + _5624;
    assign _5524 = _491 == _1296;
    assign _5525 = ~ _5524;
    assign _5526 = f_tick & _5525;
    assign _5529 = _5526 ? _5528 : _491;
    assign _5521 = f_a_rst[2:2];
    assign _5522 = f_act_en & _5521;
    assign _5535 = _5522 ? _5534 : _5529;
    assign _5537 = _2764 ? _1411 : _5535;
    assign _392 = _5537;
    always @(posedge _412) begin
        if (_410)
            _491 <= _1411;
        else
            _491 <= _392;
    end
    assign _1275 = _1245[0:0];
    assign _1277 = _1275 ? _752 : _1307;
    assign _1272 = _1245[1:1];
    assign _1274 = _1272 ? _726 : _1307;
    assign _1278 = _1274 < _1277;
    assign _1279 = _1278 ? _1277 : _1274;
    assign _1267 = _1245[2:2];
    assign _1269 = _1267 ? _698 : _1307;
    assign _1264 = _1245[3:3];
    assign _1266 = _1264 ? _672 : _1307;
    assign _1270 = _1266 < _1269;
    assign _1271 = _1270 ? _1269 : _1266;
    assign _1280 = _1271 < _1279;
    assign _1281 = _1280 ? _1279 : _1271;
    assign _1257 = _1245[4:4];
    assign _1259 = _1257 ? _642 : _1307;
    assign _1254 = _1245[5:5];
    assign _1256 = _1254 ? _616 : _1307;
    assign _1260 = _1256 < _1259;
    assign _1261 = _1260 ? _1259 : _1256;
    assign _1249 = _1245[6:6];
    assign _1251 = _1249 ? _588 : _1307;
    assign _1244 = _518[511:400];
    assign _1245 = _1244[23:16];
    assign _1246 = _1245[7:7];
    assign _1248 = _1246 ? _562 : _1307;
    assign _1252 = _1248 < _1251;
    assign _1253 = _1252 ? _1251 : _1248;
    assign _1262 = _1253 < _1261;
    assign _1263 = _1262 ? _1261 : _1253;
    assign _1282 = _1263 < _1281;
    assign _1283 = _1282 ? _1281 : _1263;
    always @(posedge _412) begin
        if (_410)
            f_adjage3 <= _1307;
        else
            f_adjage3 <= _1283;
    end
    assign _1148 = _1118[0:0];
    assign _1150 = _1148 ? _752 : _1307;
    assign _1145 = _1118[1:1];
    assign _1147 = _1145 ? _726 : _1307;
    assign _1151 = _1147 < _1150;
    assign _1152 = _1151 ? _1150 : _1147;
    assign _1140 = _1118[2:2];
    assign _1142 = _1140 ? _698 : _1307;
    assign _1137 = _1118[3:3];
    assign _1139 = _1137 ? _672 : _1307;
    assign _1143 = _1139 < _1142;
    assign _1144 = _1143 ? _1142 : _1139;
    assign _1153 = _1144 < _1152;
    assign _1154 = _1153 ? _1152 : _1144;
    assign _1130 = _1118[4:4];
    assign _1132 = _1130 ? _642 : _1307;
    assign _1127 = _1118[5:5];
    assign _1129 = _1127 ? _616 : _1307;
    assign _1133 = _1129 < _1132;
    assign _1134 = _1133 ? _1132 : _1129;
    assign _1122 = _1118[6:6];
    assign _1124 = _1122 ? _588 : _1307;
    assign _1114 = _518[399:288];
    assign _1118 = _1114[23:16];
    assign _1119 = _1118[7:7];
    assign _1121 = _1119 ? _562 : _1307;
    assign _1125 = _1121 < _1124;
    assign _1126 = _1125 ? _1124 : _1121;
    assign _1135 = _1126 < _1134;
    assign _1136 = _1135 ? _1134 : _1126;
    assign _1155 = _1136 < _1154;
    assign _1156 = _1155 ? _1154 : _1136;
    always @(posedge _412) begin
        if (_410)
            f_adjage2 <= _1307;
        else
            f_adjage2 <= _1156;
    end
    assign _1005 = _975[0:0];
    assign _1007 = _1005 ? _752 : _1307;
    assign _1002 = _975[1:1];
    assign _1004 = _1002 ? _726 : _1307;
    assign _1008 = _1004 < _1007;
    assign _1009 = _1008 ? _1007 : _1004;
    assign _997 = _975[2:2];
    assign _999 = _997 ? _698 : _1307;
    assign _994 = _975[3:3];
    assign _996 = _994 ? _672 : _1307;
    assign _1000 = _996 < _999;
    assign _1001 = _1000 ? _999 : _996;
    assign _1010 = _1001 < _1009;
    assign _1011 = _1010 ? _1009 : _1001;
    assign _987 = _975[4:4];
    assign _989 = _987 ? _642 : _1307;
    assign _984 = _975[5:5];
    assign _986 = _984 ? _616 : _1307;
    assign _990 = _986 < _989;
    assign _991 = _990 ? _989 : _986;
    assign _979 = _975[6:6];
    assign _981 = _979 ? _588 : _1307;
    assign _971 = _518[287:176];
    assign _975 = _971[23:16];
    assign _976 = _975[7:7];
    assign _978 = _976 ? _562 : _1307;
    assign _982 = _978 < _981;
    assign _983 = _982 ? _981 : _978;
    assign _992 = _983 < _991;
    assign _993 = _992 ? _991 : _983;
    assign _1012 = _993 < _1011;
    assign _1013 = _1012 ? _1011 : _993;
    always @(posedge _412) begin
        if (_410)
            f_adjage1 <= _1307;
        else
            f_adjage1 <= _1013;
    end
    assign _750 = { _3638,
                    f_tick };
    assign _747 = f_tage0 + _2402;
    assign _5539 = _434 == _1453;
    assign _5541 = _5539 ? _1307 : f_tage0;
    assign _5538 = _434 == _1452;
    assign _5542 = _5538 ? _751 : _5541;
    assign _393 = _5542;
    always @(posedge _412) begin
        if (_410)
            f_tage0 <= _1307;
        else
            f_tage0 <= _393;
    end
    assign _742 = f_tage0 == _2729;
    assign _743 = ~ _742;
    assign _737 = f_changed[0:0];
    assign _744 = _737 & _743;
    assign _745 = _744 & f_tick;
    assign _748 = _745 ? _747 : f_tage0;
    assign _734 = f_changed[0:0];
    assign _735 = ~ _734;
    assign _733 = f_chg_now[0:0];
    assign _736 = _733 & _735;
    assign _751 = _736 ? _750 : _748;
    assign _730 = f_changed_all[0:0];
    assign _731 = f_in_fetch & _730;
    assign _752 = _731 ? _751 : _1307;
    assign _728 = _523[0:0];
    assign _753 = _728 ? _752 : _1307;
    assign _724 = { _3638,
                    f_tick };
    assign _721 = f_tage1 + _2402;
    assign _5544 = _434 == _1453;
    assign _5546 = _5544 ? _1307 : f_tage1;
    assign _5543 = _434 == _1452;
    assign _5547 = _5543 ? _725 : _5546;
    assign _394 = _5547;
    always @(posedge _412) begin
        if (_410)
            f_tage1 <= _1307;
        else
            f_tage1 <= _394;
    end
    assign _716 = f_tage1 == _2729;
    assign _717 = ~ _716;
    assign _711 = f_changed[1:1];
    assign _718 = _711 & _717;
    assign _719 = _718 & f_tick;
    assign _722 = _719 ? _721 : f_tage1;
    assign _708 = f_changed[1:1];
    assign _709 = ~ _708;
    assign _707 = f_chg_now[1:1];
    assign _710 = _707 & _709;
    assign _725 = _710 ? _724 : _722;
    assign _704 = f_changed_all[1:1];
    assign _705 = f_in_fetch & _704;
    assign _726 = _705 ? _725 : _1307;
    assign _702 = _523[1:1];
    assign _727 = _702 ? _726 : _1307;
    assign _754 = _727 < _753;
    assign _755 = _754 ? _753 : _727;
    assign _696 = { _3638,
                    f_tick };
    assign _693 = f_tage2 + _2402;
    assign _5549 = _434 == _1453;
    assign _5551 = _5549 ? _1307 : f_tage2;
    assign _5548 = _434 == _1452;
    assign _5552 = _5548 ? _697 : _5551;
    assign _395 = _5552;
    always @(posedge _412) begin
        if (_410)
            f_tage2 <= _1307;
        else
            f_tage2 <= _395;
    end
    assign _688 = f_tage2 == _2729;
    assign _689 = ~ _688;
    assign _683 = f_changed[2:2];
    assign _690 = _683 & _689;
    assign _691 = _690 & f_tick;
    assign _694 = _691 ? _693 : f_tage2;
    assign _680 = f_changed[2:2];
    assign _681 = ~ _680;
    assign _679 = f_chg_now[2:2];
    assign _682 = _679 & _681;
    assign _697 = _682 ? _696 : _694;
    assign _676 = f_changed_all[2:2];
    assign _677 = f_in_fetch & _676;
    assign _698 = _677 ? _697 : _1307;
    assign _674 = _523[2:2];
    assign _699 = _674 ? _698 : _1307;
    assign _670 = { _3638,
                    f_tick };
    assign _667 = f_tage3 + _2402;
    assign _5554 = _434 == _1453;
    assign _5556 = _5554 ? _1307 : f_tage3;
    assign _5553 = _434 == _1452;
    assign _5557 = _5553 ? _671 : _5556;
    assign _396 = _5557;
    always @(posedge _412) begin
        if (_410)
            f_tage3 <= _1307;
        else
            f_tage3 <= _396;
    end
    assign _662 = f_tage3 == _2729;
    assign _663 = ~ _662;
    assign _657 = f_changed[3:3];
    assign _664 = _657 & _663;
    assign _665 = _664 & f_tick;
    assign _668 = _665 ? _667 : f_tage3;
    assign _654 = f_changed[3:3];
    assign _655 = ~ _654;
    assign _653 = f_chg_now[3:3];
    assign _656 = _653 & _655;
    assign _671 = _656 ? _670 : _668;
    assign _650 = f_changed_all[3:3];
    assign _651 = f_in_fetch & _650;
    assign _672 = _651 ? _671 : _1307;
    assign _648 = _523[3:3];
    assign _673 = _648 ? _672 : _1307;
    assign _700 = _673 < _699;
    assign _701 = _700 ? _699 : _673;
    assign _756 = _701 < _755;
    assign _757 = _756 ? _755 : _701;
    assign _640 = { _3638,
                    f_tick };
    assign _637 = f_tage4 + _2402;
    assign _5559 = _434 == _1453;
    assign _5561 = _5559 ? _1307 : f_tage4;
    assign _5558 = _434 == _1452;
    assign _5562 = _5558 ? _641 : _5561;
    assign _397 = _5562;
    always @(posedge _412) begin
        if (_410)
            f_tage4 <= _1307;
        else
            f_tage4 <= _397;
    end
    assign _632 = f_tage4 == _2729;
    assign _633 = ~ _632;
    assign _627 = f_changed[4:4];
    assign _634 = _627 & _633;
    assign _635 = _634 & f_tick;
    assign _638 = _635 ? _637 : f_tage4;
    assign _624 = f_changed[4:4];
    assign _625 = ~ _624;
    assign _623 = f_chg_now[4:4];
    assign _626 = _623 & _625;
    assign _641 = _626 ? _640 : _638;
    assign _620 = f_changed_all[4:4];
    assign _621 = f_in_fetch & _620;
    assign _642 = _621 ? _641 : _1307;
    assign _618 = _523[4:4];
    assign _643 = _618 ? _642 : _1307;
    assign _614 = { _3638,
                    f_tick };
    assign _611 = f_tage5 + _2402;
    assign _5564 = _434 == _1453;
    assign _5566 = _5564 ? _1307 : f_tage5;
    assign _5563 = _434 == _1452;
    assign _5567 = _5563 ? _615 : _5566;
    assign _398 = _5567;
    always @(posedge _412) begin
        if (_410)
            f_tage5 <= _1307;
        else
            f_tage5 <= _398;
    end
    assign _606 = f_tage5 == _2729;
    assign _607 = ~ _606;
    assign _601 = f_changed[5:5];
    assign _608 = _601 & _607;
    assign _609 = _608 & f_tick;
    assign _612 = _609 ? _611 : f_tage5;
    assign _598 = f_changed[5:5];
    assign _599 = ~ _598;
    assign _597 = f_chg_now[5:5];
    assign _600 = _597 & _599;
    assign _615 = _600 ? _614 : _612;
    assign _594 = f_changed_all[5:5];
    assign _595 = f_in_fetch & _594;
    assign _616 = _595 ? _615 : _1307;
    assign _592 = _523[5:5];
    assign _617 = _592 ? _616 : _1307;
    assign _644 = _617 < _643;
    assign _645 = _644 ? _643 : _617;
    assign _586 = { _3638,
                    f_tick };
    assign _583 = f_tage6 + _2402;
    assign _5569 = _434 == _1453;
    assign _5571 = _5569 ? _1307 : f_tage6;
    assign _5568 = _434 == _1452;
    assign _5572 = _5568 ? _587 : _5571;
    assign _399 = _5572;
    always @(posedge _412) begin
        if (_410)
            f_tage6 <= _1307;
        else
            f_tage6 <= _399;
    end
    assign _578 = f_tage6 == _2729;
    assign _579 = ~ _578;
    assign _573 = f_changed[6:6];
    assign _580 = _573 & _579;
    assign _581 = _580 & f_tick;
    assign _584 = _581 ? _583 : f_tage6;
    assign _570 = f_changed[6:6];
    assign _571 = ~ _570;
    assign _569 = f_chg_now[6:6];
    assign _572 = _569 & _571;
    assign _587 = _572 ? _586 : _584;
    assign _566 = f_changed_all[6:6];
    assign _567 = f_in_fetch & _566;
    assign _588 = _567 ? _587 : _1307;
    assign _564 = _523[6:6];
    assign _589 = _564 ? _588 : _1307;
    assign _560 = { _3638,
                    f_tick };
    assign _557 = f_tage7 + _2402;
    assign _5574 = _434 == _1453;
    assign _5576 = _5574 ? _1307 : f_tage7;
    assign _5573 = _434 == _1452;
    assign _5577 = _5573 ? _561 : _5576;
    assign _400 = _5577;
    always @(posedge _412) begin
        if (_410)
            f_tage7 <= _1307;
        else
            f_tage7 <= _400;
    end
    assign _538 = f_tage7 == _2729;
    assign _539 = ~ _538;
    assign _533 = f_changed[7:7];
    assign _540 = _533 & _539;
    assign _555 = _540 & f_tick;
    assign _558 = _555 ? _557 : f_tage7;
    assign _530 = f_changed[7:7];
    assign _531 = ~ _530;
    assign _529 = f_chg_now[7:7];
    assign _532 = _529 & _531;
    assign _561 = _532 ? _560 : _558;
    assign _526 = f_changed_all[7:7];
    assign _527 = f_in_fetch & _526;
    assign _562 = _527 ? _561 : _1307;
    assign _5580 = f_beat == _2402;
    assign _5581 = _5580 ? _405 : _448;
    assign _5578 = _434 == _1452;
    assign _5582 = _5578 ? _5581 : _448;
    assign _401 = _5582;
    always @(posedge _412) begin
        if (_410)
            _448 <= _438;
        else
            _448 <= _401;
    end
    assign _515 = f_beat == _2402;
    assign _516 = f_in_fetch & _515;
    assign _517 = _516 ? _405 : _448;
    assign _5585 = f_beat == _2371;
    assign _5586 = _5585 ? _405 : _445;
    assign _5583 = _434 == _1452;
    assign _5587 = _5583 ? _5586 : _445;
    assign _402 = _5587;
    always @(posedge _412) begin
        if (_410)
            _445 <= _438;
        else
            _445 <= _402;
    end
    assign _511 = f_beat == _2371;
    assign _512 = f_in_fetch & _511;
    assign _513 = _512 ? _405 : _445;
    assign _5590 = f_beat == _2735;
    assign _5591 = _5590 ? _405 : _442;
    assign _5588 = _434 == _1452;
    assign _5592 = _5588 ? _5591 : _442;
    assign _403 = _5592;
    always @(posedge _412) begin
        if (_410)
            _442 <= _438;
        else
            _442 <= _403;
    end
    assign _507 = f_beat == _2735;
    assign _508 = f_in_fetch & _507;
    assign _509 = _508 ? _405 : _442;
    assign _405 = ram_rec_rdata;
    assign _503 = f_beat == _2372;
    assign _504 = f_in_fetch & _503;
    assign _505 = _504 ? _405 : _439;
    assign _518 = { _505,
                    _509,
                    _513,
                    _517 };
    assign _519 = _518[175:64];
    assign _523 = _519[23:16];
    assign _524 = _523[7:7];
    assign _563 = _524 ? _562 : _1307;
    assign _590 = _563 < _589;
    assign _591 = _590 ? _589 : _563;
    assign _646 = _591 < _645;
    assign _647 = _646 ? _645 : _591;
    assign _758 = _647 < _757;
    assign _759 = _758 ? _757 : _647;
    always @(posedge _412) begin
        if (_410)
            f_adjage0 <= _1307;
        else
            f_adjage0 <= _759;
    end
    always @* begin
        case (f_winner)
        0:
            _5531 <= f_adjage0;
        1:
            _5531 <= f_adjage1;
        2:
            _5531 <= f_adjage2;
        default:
            _5531 <= f_adjage3;
        endcase
    end
    assign _5533 = f_entry_now ? _1307 : _5531;
    assign _5607 = { _1314,
                     _5533 };
    assign _5604 = _488 + _5624;
    assign _5600 = _488 == _1296;
    assign _5601 = ~ _5600;
    assign _552 = 9'b111111111;
    assign _553 = _545 == _552;
    assign _550 = 6'b111111;
    assign _549 = _545[5:0];
    assign _551 = _549 == _550;
    assign _5593 = 9'b000000001;
    assign _5594 = _545 + _5593;
    assign _5596 = _2764 ? _4335 : _5594;
    assign _406 = _5596;
    always @(posedge _412) begin
        if (_410)
            _545 <= _4335;
        else
            _545 <= _406;
    end
    assign _546 = _545[2:0];
    assign _548 = _546 == _2729;
    assign _542 = _541[63:62];
    always @* begin
        case (_542)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _548;
        2:
            f_tick <= _551;
        default:
            f_tick <= _553;
        endcase
    end
    assign _5602 = f_tick & _5601;
    assign _5605 = _5602 ? _5604 : _488;
    assign _5597 = f_a_rst[1:1];
    assign _5598 = f_act_en & _5597;
    assign _5608 = _5598 ? _5607 : _5605;
    assign _5610 = _2764 ? _1411 : _5608;
    assign _407 = _5610;
    always @(posedge _412) begin
        if (_410)
            _488 <= _1411;
        else
            _488 <= _407;
    end
    assign _966 = _922[25:24];
    always @* begin
        case (_966)
        0:
            _967 <= f_clk0;
        1:
            _967 <= _488;
        2:
            _967 <= _491;
        default:
            _967 <= _491;
        endcase
    end
    assign _969 = _967 == _1296;
    assign _1037 = _969 ? _1036 : _1033;
    always @(posedge _412) begin
        if (_410)
            _473 <= _1461;
        else
            _473 <= _457;
    end
    assign f_chg_now = _457 ^ _473;
    assign _5612 = _434 == _1453;
    assign _5614 = _5612 ? _1461 : f_changed;
    assign _5611 = _434 == _1452;
    assign _5615 = _5611 ? f_changed_all : _5614;
    assign _5617 = _2764 ? _1461 : _5615;
    assign _408 = _5617;
    always @(posedge _412) begin
        if (_410)
            f_changed <= _1461;
        else
            f_changed <= _408;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _960 = f_changed_all & f_chgmask1;
    assign _962 = _960 == _1461;
    assign _963 = ~ _962;
    assign f_chgmask1 = _922[23:16];
    assign _959 = f_chgmask1 == _1461;
    assign _964 = _959 | _963;
    assign _953 = _922[7:0];
    assign _951 = _922[15:8];
    assign vdd = 1'b1;
    assign _410 = clear;
    assign _412 = clock;
    assign _414 = pins_in;
    always @(posedge _412) begin
        if (_410)
            _454 <= _1461;
        else
            _454 <= _414;
    end
    always @(posedge _412) begin
        if (_410)
            _457 <= _1461;
        else
            _457 <= _454;
    end
    assign _952 = _457 ^ _951;
    assign _954 = _952 & _953;
    assign _956 = _954 == _1461;
    assign _922 = _449[287:176];
    assign f_valid1 = _922[111:111];
    assign _957 = f_valid1 & _956;
    assign _965 = _957 & _964;
    assign _1038 = _965 & _1037;
    assign _1048 = _1038 & _1047;
    assign _1087 = _1048 & _1086;
    assign _1088 = f_in_eval & _1087;
    assign _1092 = _1088 & _1091;
    assign f_fire1 = _1092 & _949;
    assign _1241 = f_fire1 ? _1452 : _1239;
    assign f_winner = f_fire0 ? _3638 : _1241;
    always @* begin
        case (f_winner)
        0:
            _5518 <= _5514;
        1:
            _5518 <= _5515;
        2:
            _5518 <= _5516;
        default:
            _5518 <= _5517;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5519 : _5518;
    assign _5618 = f_a_rst[0:0];
    assign _2548 = f_beat == _2372;
    assign f_in_fetch = _434 == _1452;
    assign f_entry_now = f_in_fetch & _2548;
    assign f_act_en = f_entry_now | _1428;
    assign _5619 = f_act_en & _5618;
    assign _5629 = _5619 ? _5628 : _5626;
    assign _5631 = _2764 ? _1411 : _5629;
    assign _415 = _5631;
    always @(posedge _412) begin
        if (_410)
            f_clk0 <= _1411;
        else
            f_clk0 <= _415;
    end
    assign _2818 = _541[33:32];
    always @* begin
        case (_2818)
        0:
            _2819 <= f_clk0;
        1:
            _2819 <= _488;
        2:
            _2819 <= _491;
        default:
            _2819 <= _491;
        endcase
    end
    assign _2817 = _541[49:34];
    assign _2820 = _2817 < _2819;
    assign _541 = _449[63:0];
    assign _2815 = _541[31:31];
    assign _2813 = ~ _1428;
    assign _2814 = f_in_eval & _2813;
    assign _2816 = _2814 & _2815;
    assign _2821 = _2816 & _2820;
    assign _2826 = _2821 & _2825;
    assign _2834 = _2826 | f_unexp_now;
    assign f_viol_now = _2834 | f_amb_now;
    assign _5637 = f_viol_now ? _5636 : f_beat;
    assign _5640 = _1428 ? _5639 : _5637;
    assign _5633 = _434 == _1453;
    assign _5641 = _5633 ? _5640 : f_beat;
    assign _5632 = _434 == _1452;
    assign _5644 = _5632 ? _5643 : _5641;
    assign _5646 = _2764 ? _1307 : _5644;
    assign _416 = _5646;
    always @(posedge _412) begin
        if (_410)
            f_beat <= _1307;
        else
            f_beat <= _416;
    end
    assign _5649 = f_beat == _2372;
    assign _5650 = _5649 ? _405 : _439;
    assign _5647 = _434 == _1452;
    assign _5651 = _5647 ? _5650 : _439;
    assign _417 = _5651;
    always @(posedge _412) begin
        if (_410)
            _439 <= _438;
        else
            _439 <= _417;
    end
    assign _449 = { _439,
                    _442,
                    _445,
                    _448 };
    assign _450 = _449[175:64];
    assign f_valid0 = _450[111:111];
    assign _464 = f_valid0 & _463;
    assign _481 = _464 & _480;
    assign _784 = _481 & _783;
    assign _860 = _784 & _859;
    assign _907 = _860 & _906;
    assign f_in_eval = _434 == _1453;
    assign _908 = f_in_eval & _907;
    assign _917 = _908 & _916;
    assign f_fire0 = _917 & _949;
    assign _1327 = f_fire0 | f_fire1;
    assign _1328 = _1327 | f_fire2;
    assign _1428 = _1328 | f_fire3;
    assign _5670 = _1428 ? _5669 : _5667;
    assign _5655 = _434 == _2838;
    assign _5657 = _5655 ? _3638 : _434;
    assign _5653 = _434 == _1453;
    assign _5671 = _5653 ? _5670 : _5657;
    assign _5652 = _434 == _1452;
    assign _5674 = _5652 ? _5673 : _5671;
    assign _419 = host_stop;
    assign _5676 = _419 ? _3638 : _5674;
    assign _5678 = _2764 ? _1452 : _5676;
    assign _420 = _5678;
    always @(posedge _412) begin
        if (_410)
            _434 <= _3638;
        else
            _434 <= _420;
    end
    assign _1486 = _434 == _3638;
    assign _422 = host_verify;
    assign _3795 = _422 & _1486;
    assign _3797 = _3795 & _3796;
    assign _5680 = _3797 ? _2686 : f_sweeping;
    assign _5690 = f_sweeping ? _5689 : _5680;
    assign _423 = _5690;
    always @(posedge _412) begin
        if (_410)
            f_sweeping <= _1299;
        else
            f_sweeping <= _423;
    end
    assign _5703 = f_sweeping ? _5702 : _5696;
    assign _424 = _5703;
    always @(posedge _412) begin
        if (_410)
            f_image_valid <= _1299;
        else
            f_image_valid <= _424;
    end
    assign _426 = host_start;
    assign _2763 = _426 & f_image_valid;
    assign _2764 = _2763 & _2714;
    assign _5727 = _2764 ? _1461 : _5725;
    assign _427 = _5727;
    always @(posedge _412) begin
        if (_410)
            f_pout <= _1461;
        else
            f_pout <= _427;
    end
    assign _3720 = f_pout[7:7];
    assign _429 = host_pin_src;
    assign _3716 = _429[23:21];
    always @* begin
        case (_3716)
        0:
            _3727 <= _3720;
        1:
            _3727 <= f_lane0_out;
        2:
            _3727 <= _3721;
        3:
            _3727 <= _3722;
        4:
            _3727 <= _3724;
        5:
            _3727 <= f_lane1_out;
        6:
            _3727 <= _3725;
        default:
            _3727 <= _3726;
        endcase
    end
    assign _3791 = { _3727,
                     _3736,
                     _3745,
                     _3754,
                     _3763,
                     _3772,
                     _3781,
                     _3790 };
    assign _5729 = _3791 & _5728;
    assign pins_out = _5729;
    assign pins_oe = _3794;
    assign st_running = _3651;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1436;
    assign st_accepting = _3650;
    assign st_taken = _3648;
    assign st_taken_edge = _3645;
    assign st_viol = _3642;
    assign st_viol_kind = _3639;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2477;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3634;
    assign st_rx_empty = _3425;
    assign st_vlog_data = _3423;
    assign st_vlog_empty = _2862;
    assign st_cov_rdata = _2870;
    assign st_irq = _2866;
    assign st_halted_viol = _2799;
    assign st_rx_overflow = _2792;
    assign st_vlog_overflow = _2774;
    assign st_cov_overrun = _2767;
    assign st_host_err = _2748;
    assign st_host_err_cause = _2753;
    assign st_lane_active = _2693;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2685;
    assign st_drops = _2635;
    assign st_lane_status = _2472;
    assign st_pkt_busy = _262;
    assign st_pkt_rdata = _2326;
    assign st_pkt_cnt = _2320;
    assign st_spec_locs = _1509;
    assign ram_rec_addr = _2319;
    assign ram_rec_re = _2302;
    assign ram_rec_we = _2236;
    assign ram_rec_wdata = _2235;
    assign ram_cov_addr = _1505;
    assign ram_cov_re = _1500;
    assign ram_cov_we = _1497;
    assign ram_cov_wdata = _1484;

endmodule
