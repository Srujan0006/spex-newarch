module spex_sim_top (
    host_drop_clear,
    host_lane_we,
    host_cov_re,
    host_err_clear,
    host_irq_ack,
    host_tx_wm,
    host_tx_wm_en,
    host_rx_wm,
    host_cov_we,
    host_cov_wdata,
    host_cov_addr,
    host_cover_en,
    host_vlog_pop,
    host_open_drain,
    host_crc_expect,
    host_crc_expect_we,
    host_role,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_rx_pop,
    host_rec_wdata,
    host_pkt_wdata,
    host_start_loc,
    host_recover_loc,
    host_rec_waddr,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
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
    host_pkt1_start,
    host_pkt1_len,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_tx_data,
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
    st_spec_locs
);

    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_err_clear;
    input host_irq_ack;
    input [4:0] host_tx_wm;
    input host_tx_wm_en;
    input [4:0] host_rx_wm;
    input host_cov_we;
    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
    input host_cover_en;
    input host_vlog_pop;
    input [7:0] host_open_drain;
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [1:0] host_role;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_addr;
    input host_rx_pop;
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
    input [7:0] host_rec_waddr;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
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
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input [7:0] host_tx_data;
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

    wire [23:0] _416;
    wire [7:0] _421;
    wire [7:0] _443;
    wire [7:0] _3;
    reg [7:0] _422;
    wire [2:0] _658;
    wire [2:0] _699;
    wire [2:0] _700;
    wire [2:0] _661;
    wire [2:0] _660;
    wire [2:0] _662;
    wire [2:0] _663;
    wire [2:0] _701;
    wire [2:0] _703;
    wire [2:0] _705;
    wire [2:0] _6;
    reg [2:0] _659;
    wire [7:0] _980;
    wire [2:0] _955;
    wire [2:0] _917;
    wire [2:0] _918;
    wire [2:0] _956;
    wire [2:0] _958;
    wire [2:0] _960;
    wire [2:0] _7;
    reg [2:0] _914;
    wire [7:0] _970;
    wire [15:0] _981;
    wire [7:0] _1087;
    wire [7:0] _1088;
    wire [7:0] _1083;
    wire _1084;
    wire _1085;
    wire _1076;
    wire _1073;
    wire _1074;
    wire _1070;
    wire _1067;
    wire _1068;
    wire _1069;
    wire _1071;
    wire _1075;
    wire _1077;
    wire _1066;
    wire _1078;
    wire _1079;
    wire _1086;
    wire [7:0] _1089;
    wire [7:0] _1091;
    wire [7:0] _9;
    reg [7:0] _1082;
    wire [7:0] _1203;
    wire _1199;
    wire _1200;
    wire _1191;
    wire _1188;
    wire _1189;
    wire _1185;
    wire _1182;
    wire _1183;
    wire _1184;
    wire _1186;
    wire _1190;
    wire _1192;
    wire _1065;
    wire _1180;
    wire _1181;
    wire _1193;
    wire _1194;
    wire _1201;
    wire [7:0] _1204;
    wire [7:0] _1206;
    wire [7:0] _10;
    reg [7:0] _1197;
    wire [7:0] _2094;
    wire _2090;
    wire _2091;
    wire _2084;
    wire _2085;
    wire _2092;
    wire [7:0] _2095;
    wire [7:0] _2097;
    wire [7:0] _11;
    reg [7:0] _2088;
    wire [7:0] _2109;
    wire _2105;
    wire _2106;
    wire _2107;
    wire [7:0] _2110;
    wire [7:0] _2112;
    wire [7:0] _12;
    reg [7:0] _2103;
    wire [7:0] _2136;
    wire _2132;
    wire _2133;
    wire _2134;
    wire [7:0] _2137;
    wire _14;
    wire [7:0] _2139;
    wire [7:0] _15;
    reg [7:0] _2130;
    wire [39:0] _2140;
    wire _2189;
    wire _2191;
    wire _2153;
    wire _2187;
    wire _2192;
    wire _2194;
    wire _17;
    reg _2190;
    wire [1:0] _2203;
    wire [2:0] _2276;
    wire [2:0] _2278;
    wire [2:0] _22;
    reg [2:0] _2275;
    wire _2271;
    wire [2:0] _2261;
    wire [2:0] _2257;
    wire [2:0] _2258;
    wire [2:0] _2262;
    wire [2:0] _2253;
    wire [2:0] _2252;
    wire [2:0] _2254;
    wire [2:0] _2251;
    wire [2:0] _2255;
    wire [2:0] _2263;
    wire _2239;
    wire _2235;
    wire _2236;
    wire _2237;
    wire _2238;
    wire _2240;
    wire _2248;
    wire _2230;
    wire _2231;
    wire _2232;
    wire _2222;
    wire _2223;
    wire [1:0] _25;
    wire _2220;
    wire _2221;
    wire _2224;
    wire _2233;
    wire _2216;
    wire _2212;
    wire _2217;
    wire _2210;
    wire _27;
    wire _2209;
    wire _2211;
    wire _2218;
    wire _2207;
    wire _2204;
    wire _2208;
    wire _2219;
    wire _2234;
    wire _2249;
    wire [2:0] _2264;
    wire _2266;
    wire _2267;
    wire _2272;
    wire _2280;
    wire _29;
    wire _2282;
    wire _30;
    reg _2270;
    wire _2125;
    wire _2126;
    wire _2117;
    wire _2127;
    wire _2289;
    wire _2291;
    wire _32;
    reg _2287;
    wire _2100;
    wire _2296;
    wire _2298;
    wire _34;
    reg _2294;
    wire _2337;
    wire f_pkt_drop1;
    wire _36;
    wire _2361;
    wire f_pkt_drop0;
    wire _37;
    wire _2368;
    wire _2366;
    wire _2082;
    wire _2075;
    wire _2083;
    wire _1178;
    wire _1174;
    wire _1179;
    wire _2363;
    wire _38;
    wire _2364;
    wire _2365;
    wire _2367;
    wire _2369;
    wire _2374;
    wire _2376;
    wire _39;
    reg _2372;
    wire _2380;
    wire _2381;
    wire _2386;
    wire _43;
    wire _2388;
    wire _2390;
    wire _44;
    reg _2384;
    wire _2419;
    wire _2421;
    wire _2417;
    wire _2423;
    wire _2424;
    wire _2425;
    wire _2392;
    wire _2426;
    wire _2428;
    wire _45;
    reg _2379;
    wire _2443;
    wire [4:0] _47;
    wire [5:0] _2436;
    wire _2437;
    wire _2438;
    wire _49;
    wire _2439;
    wire [4:0] _2431;
    wire [4:0] _2429;
    wire [4:0] _51;
    wire _2430;
    wire [4:0] _2432;
    wire [5:0] _2433;
    wire _2434;
    wire _2435;
    wire _2440;
    wire _2444;
    wire _2445;
    wire _2446;
    wire _2548;
    wire _2547;
    wire _2549;
    wire [31:0] _2546;
    wire _2540;
    wire _2538;
    wire _2536;
    wire _54;
    wire _2535;
    wire _2537;
    wire _2539;
    wire f_host_cov_we;
    wire _2542;
    wire [11:0] _2529;
    wire _2526;
    wire _2527;
    wire [11:0] _2528;
    wire _2530;
    wire [11:0] _2531;
    wire [11:0] _2532;
    wire [11:0] _2518;
    wire [11:0] _2479;
    wire [11:0] _2476;
    wire [12:0] _2473;
    wire [9:0] _2470;
    wire [12:0] _2471;
    wire [12:0] _2472;
    reg [2:0] _2447;
    wire [2:0] _55;
    reg [2:0] _2467;
    wire [12:0] _2468;
    wire [12:0] _2453;
    wire [12:0] _2452;
    wire [15:0] _2448;
    wire _2451;
    wire [12:0] _2454;
    wire [12:0] _56;
    reg [12:0] _2463;
    wire _2469;
    wire [12:0] _2474;
    wire [12:0] _2460;
    wire _2475;
    wire [11:0] _2478;
    wire [15:0] _2455;
    wire _2456;
    wire _57;
    reg _2459;
    wire [11:0] _2480;
    wire [11:0] _58;
    reg [11:0] _2519;
    wire [11:0] _2483;
    reg [1:0] _2449;
    reg [15:0] _2450;
    wire [15:0] _2481;
    wire _2482;
    wire [11:0] _2485;
    wire [11:0] _59;
    reg [11:0] _2516;
    wire _2520;
    wire _2521;
    wire [11:0] _2522;
    wire [11:0] _2513;
    wire _2523;
    wire [11:0] _2524;
    wire _2512;
    wire [11:0] _2525;
    wire [7:0] _2508;
    wire [1:0] _2503;
    wire [1:0] _2502;
    wire _2487;
    wire _2486;
    wire _2488;
    wire _60;
    reg _2501;
    wire [1:0] _2504;
    wire [6:0] _2498;
    wire [8:0] _2505;
    wire [7:0] _2496;
    wire [8:0] _2497;
    wire [8:0] _2506;
    wire _2507;
    wire [7:0] _2510;
    wire [31:0] _2533;
    wire [31:0] _62;
    wire [31:0] _2534;
    reg [31:0] _2543[0:255];
    wire [7:0] _63;
    reg [7:0] _2494;
    wire [7:0] _2121;
    wire [7:0] _64;
    reg [7:0] _2124;
    wire [7:0] _66;
    wire [7:0] _2491;
    wire _2489;
    wire _68;
    wire _2113;
    wire _2490;
    wire _69;
    reg _2116;
    wire _70;
    reg _2215;
    wire [7:0] _2495;
    wire [31:0] _2544;
    reg [31:0] _2550;
    wire [31:0] _71;
    wire _2551;
    wire _2552;
    wire [31:0] _2554;
    wire _2928;
    wire _2929;
    wire [47:0] _2926;
    reg [47:0] _2930;
    wire _2922;
    wire _2923;
    reg [47:0] _2924;
    wire _2916;
    wire _2917;
    reg [47:0] _2918;
    wire _2910;
    wire _2911;
    reg [47:0] _2912;
    wire _2904;
    wire _2905;
    reg [47:0] _2906;
    wire _2898;
    wire _2899;
    reg [47:0] _2900;
    wire _2892;
    wire _2893;
    reg [47:0] _2894;
    wire [2:0] _2561;
    wire [2:0] _2562;
    wire [2:0] _74;
    reg [2:0] _2559;
    wire _2886;
    wire _2887;
    wire [2:0] _2853;
    wire [28:0] _2570;
    wire [28:0] _2569;
    wire [28:0] _2572;
    wire [28:0] _2573;
    wire [2:0] _2566;
    wire _2568;
    wire [28:0] _2574;
    wire [28:0] _75;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2851;
    wire [2:0] _2592;
    wire _2588;
    wire _2589;
    wire _2586;
    wire _2590;
    wire [2:0] _2593;
    wire _2583;
    wire _2584;
    wire _2581;
    wire _2580;
    wire _2582;
    wire _2585;
    wire [2:0] _2595;
    wire _2576;
    wire [2:0] _2596;
    wire [2:0] _76;
    reg [2:0] _2579;
    wire _2842;
    wire [2:0] _2844;
    wire [2:0] _2613;
    wire _2609;
    wire _2610;
    wire _2607;
    wire _2611;
    wire [2:0] _2614;
    wire _2604;
    wire _2605;
    wire _2602;
    wire _2601;
    wire _2603;
    wire _2606;
    wire [2:0] _2616;
    wire _2597;
    wire [2:0] _2617;
    wire [2:0] _77;
    reg [2:0] _2600;
    wire _2839;
    wire [2:0] _2841;
    wire [2:0] _2845;
    wire [2:0] _2634;
    wire _2630;
    wire _2631;
    wire _2628;
    wire _2632;
    wire [2:0] _2635;
    wire _2625;
    wire _2626;
    wire _2623;
    wire _2622;
    wire _2624;
    wire _2627;
    wire [2:0] _2637;
    wire _2618;
    wire [2:0] _2638;
    wire [2:0] _78;
    reg [2:0] _2621;
    wire _2835;
    wire [2:0] _2837;
    wire [2:0] _2655;
    wire _2651;
    wire _2652;
    wire _2649;
    wire _2653;
    wire [2:0] _2656;
    wire _2646;
    wire _2647;
    wire _2644;
    wire _2643;
    wire _2645;
    wire _2648;
    wire [2:0] _2658;
    wire _2639;
    wire [2:0] _2659;
    wire [2:0] _79;
    reg [2:0] _2642;
    wire _2832;
    wire [2:0] _2834;
    wire [2:0] _2838;
    wire [2:0] _2846;
    wire [2:0] _2676;
    wire _2672;
    wire _2673;
    wire _2670;
    wire _2674;
    wire [2:0] _2677;
    wire _2667;
    wire _2668;
    wire _2665;
    wire _2664;
    wire _2666;
    wire _2669;
    wire [2:0] _2679;
    wire _2660;
    wire [2:0] _2680;
    wire [2:0] _80;
    reg [2:0] _2663;
    wire _2827;
    wire [2:0] _2829;
    wire [2:0] _2697;
    wire _2693;
    wire _2694;
    wire _2691;
    wire _2695;
    wire [2:0] _2698;
    wire _2688;
    wire _2689;
    wire _2686;
    wire _2685;
    wire _2687;
    wire _2690;
    wire [2:0] _2700;
    wire _2681;
    wire [2:0] _2701;
    wire [2:0] _81;
    reg [2:0] _2684;
    wire _2824;
    wire [2:0] _2826;
    wire [2:0] _2830;
    wire [2:0] _2718;
    wire _2714;
    wire _2715;
    wire _2712;
    wire _2716;
    wire [2:0] _2719;
    wire _2709;
    wire _2710;
    wire _2707;
    wire _2706;
    wire _2708;
    wire _2711;
    wire [2:0] _2721;
    wire _2702;
    wire [2:0] _2722;
    wire [2:0] _82;
    reg [2:0] _2705;
    wire _2820;
    wire [2:0] _2822;
    wire [2:0] _2739;
    wire _2735;
    wire _2736;
    wire _2733;
    wire _2737;
    wire [2:0] _2740;
    wire _2730;
    wire _2731;
    wire _2728;
    wire _2727;
    wire _2729;
    wire _2732;
    wire [2:0] _2742;
    wire _2723;
    wire [2:0] _2743;
    wire [2:0] _83;
    reg [2:0] _2726;
    wire _2817;
    wire [2:0] _2819;
    wire [2:0] _2823;
    wire [2:0] _2831;
    wire [2:0] _2847;
    wire _2812;
    wire _2811;
    wire _2813;
    wire _2809;
    wire _2808;
    wire _2810;
    wire _2814;
    wire _2805;
    wire _2804;
    wire _2806;
    wire _2802;
    wire _2801;
    wire _2803;
    wire _2807;
    wire _2815;
    wire [2:0] _2848;
    wire _2790;
    wire _2789;
    wire _2791;
    wire [2:0] _2793;
    wire _2785;
    wire _2784;
    wire _2786;
    wire [2:0] _2788;
    wire _2794;
    wire [2:0] _2795;
    wire _2778;
    wire _2777;
    wire _2779;
    wire [2:0] _2781;
    wire _2773;
    wire _2772;
    wire _2774;
    wire [2:0] _2776;
    wire _2782;
    wire [2:0] _2783;
    wire _2796;
    wire [2:0] _2797;
    wire _2764;
    wire _2763;
    wire _2765;
    wire [2:0] _2767;
    wire _2759;
    wire _2758;
    wire _2760;
    wire [2:0] _2762;
    wire _2768;
    wire [2:0] _2769;
    wire _2752;
    wire _2751;
    wire _2753;
    wire [2:0] _2755;
    wire _2747;
    wire _2746;
    wire _2748;
    wire [2:0] _2750;
    wire _2756;
    wire [2:0] _2757;
    wire _2770;
    wire [2:0] _2771;
    wire _2798;
    wire [2:0] _2799;
    wire [2:0] _2800;
    wire [2:0] _2849;
    wire [2:0] _2744;
    wire _2850;
    wire [28:0] _2852;
    wire [31:0] _2854;
    wire [47:0] _2858;
    reg [47:0] _2861;
    wire [47:0] _84;
    reg [47:0] _2888;
    wire [2:0] _2881;
    wire [3:0] _2441;
    wire [3:0] _2870;
    wire [3:0] _2871;
    wire [3:0] _2869;
    wire [3:0] _2872;
    wire [3:0] _2098;
    wire _2099;
    wire _2555;
    reg _2864;
    wire _85;
    wire _2556;
    wire _2867;
    wire [3:0] _2873;
    reg [3:0] _2876;
    wire [3:0] _86;
    wire _2442;
    wire _2865;
    wire _88;
    wire _2866;
    wire [2:0] _2882;
    wire [2:0] _89;
    reg [2:0] _2879;
    reg [47:0] _2931;
    wire [4:0] _3138;
    wire _3139;
    wire _3140;
    reg [7:0] _3141;
    wire [4:0] _3132;
    wire _3133;
    wire _3134;
    reg [7:0] _3135;
    wire [4:0] _3126;
    wire _3127;
    wire _3128;
    reg [7:0] _3129;
    wire [4:0] _3120;
    wire _3121;
    wire _3122;
    reg [7:0] _3123;
    wire [4:0] _3114;
    wire _3115;
    wire _3116;
    reg [7:0] _3117;
    wire [4:0] _3108;
    wire _3109;
    wire _3110;
    reg [7:0] _3111;
    wire [4:0] _3102;
    wire _3103;
    wire _3104;
    reg [7:0] _3105;
    wire [4:0] _3096;
    wire _3097;
    wire _3098;
    reg [7:0] _3099;
    wire [4:0] _3090;
    wire _3091;
    wire _3092;
    reg [7:0] _3093;
    wire [4:0] _3084;
    wire _3085;
    wire _3086;
    reg [7:0] _3087;
    wire [4:0] _3078;
    wire _3079;
    wire _3080;
    reg [7:0] _3081;
    wire [4:0] _3072;
    wire _3073;
    wire _3074;
    reg [7:0] _3075;
    wire [4:0] _3066;
    wire _3067;
    wire _3068;
    reg [7:0] _3069;
    wire [4:0] _3060;
    wire _3061;
    wire _3062;
    reg [7:0] _3063;
    wire [4:0] _3054;
    wire _3055;
    wire _3056;
    reg [7:0] _3057;
    wire [4:0] _3048;
    wire _3049;
    wire _3050;
    reg [7:0] _3051;
    wire [4:0] _3042;
    wire _3043;
    wire _3044;
    reg [7:0] _3045;
    wire [4:0] _3036;
    wire _3037;
    wire _3038;
    reg [7:0] _3039;
    wire [4:0] _3030;
    wire _3031;
    wire _3032;
    reg [7:0] _3033;
    wire [4:0] _3024;
    wire _3025;
    wire _3026;
    reg [7:0] _3027;
    wire [4:0] _3018;
    wire _3019;
    wire _3020;
    reg [7:0] _3021;
    wire [4:0] _3012;
    wire _3013;
    wire _3014;
    reg [7:0] _3015;
    wire [4:0] _3006;
    wire _3007;
    wire _3008;
    reg [7:0] _3009;
    wire [4:0] _3000;
    wire _3001;
    wire _3002;
    reg [7:0] _3003;
    wire [4:0] _2994;
    wire _2995;
    wire _2996;
    reg [7:0] _2997;
    wire [4:0] _2988;
    wire _2989;
    wire _2990;
    reg [7:0] _2991;
    wire [4:0] _2982;
    wire _2983;
    wire _2984;
    reg [7:0] _2985;
    wire [4:0] _2976;
    wire _2977;
    wire _2978;
    reg [7:0] _2979;
    wire [4:0] _2970;
    wire _2971;
    wire _2972;
    reg [7:0] _2973;
    wire [4:0] _2964;
    wire _2965;
    wire _2966;
    reg [7:0] _2967;
    wire _2959;
    wire _2960;
    reg [7:0] _2961;
    wire [4:0] _2940;
    wire [4:0] _2941;
    wire [4:0] _92;
    reg [4:0] _2938;
    wire _2953;
    wire _2954;
    reg [7:0] _2955;
    wire [4:0] _2948;
    wire [4:0] _2949;
    wire [4:0] _93;
    reg [4:0] _2946;
    reg [7:0] _3142;
    wire [31:0] _3143;
    wire [31:0] _3144;
    wire [31:0] _97;
    reg [31:0] ts_reg;
    wire [1:0] _3146;
    wire [1:0] _2855;
    wire [1:0] _2857;
    reg [1:0] _3147;
    reg _3150;
    reg [1:0] _3153;
    reg _3156;
    wire _3157;
    wire _3158;
    wire _3159;
    wire [7:0] _3300;
    wire [7:0] _3301;
    wire [7:0] _3181;
    wire [7:0] _3179;
    wire [7:0] _3178;
    wire [7:0] _3177;
    wire [7:0] _3176;
    reg [7:0] _3180;
    wire [7:0] _3182;
    wire [7:0] _3183;
    wire [7:0] _3174;
    wire [7:0] _3175;
    wire [7:0] _3184;
    wire [7:0] _3218;
    wire [7:0] _3219;
    wire [7:0] _3221;
    wire [7:0] _3223;
    wire [7:0] _107;
    reg [7:0] f_poe;
    wire [7:0] _3302;
    wire [7:0] _110;
    wire [7:0] _5460;
    wire _3297;
    wire _3296;
    wire _3294;
    wire _3295;
    wire _3293;
    wire _3292;
    wire _3291;
    wire [2:0] _3290;
    reg _3298;
    wire _3288;
    wire _3287;
    wire _3285;
    wire _3286;
    wire _3284;
    wire _3283;
    wire _3282;
    wire [2:0] _3281;
    reg _3289;
    wire _3279;
    wire _3278;
    wire _3276;
    wire _3277;
    wire _3275;
    wire _3274;
    wire _3273;
    wire [2:0] _3272;
    reg _3280;
    wire _3270;
    wire _3269;
    wire _3267;
    wire _3268;
    wire _3266;
    wire _3265;
    wire _3264;
    wire [2:0] _3263;
    reg _3271;
    wire _3261;
    wire _3260;
    wire _3258;
    wire _3259;
    wire _3257;
    wire _3256;
    wire _3255;
    wire [2:0] _3254;
    reg _3262;
    wire _3252;
    wire _3251;
    wire _3249;
    wire _3250;
    wire _3248;
    wire _3247;
    wire _3246;
    wire [2:0] _3245;
    reg _3253;
    wire _3243;
    wire _3242;
    wire _3240;
    wire _3241;
    wire _3239;
    wire _3238;
    wire _3237;
    wire [2:0] _3236;
    reg _3244;
    wire _3234;
    wire _3233;
    wire _3231;
    wire _3232;
    wire _3230;
    wire _3229;
    wire [2:0] _5452;
    wire _5449;
    wire [1:0] _5450;
    wire [3:0] _5451;
    wire [6:0] _5453;
    wire [7:0] _5454;
    wire [7:0] _5455;
    wire _3215;
    wire _3214;
    wire _3213;
    wire _3211;
    wire _3212;
    wire _3209;
    wire _3210;
    wire _3206;
    wire _3207;
    wire _3208;
    wire _3203;
    wire _3204;
    wire _3205;
    wire _3200;
    wire _3199;
    wire _3201;
    wire _3198;
    wire _3202;
    wire [7:0] _3216;
    wire _3185;
    wire _3191;
    wire [7:0] _3217;
    wire [7:0] _5447;
    wire [7:0] _5443;
    wire [7:0] _5441;
    wire [7:0] _5440;
    wire [7:0] _5439;
    wire [7:0] _5438;
    reg [7:0] _5442;
    wire [7:0] _5444;
    wire [7:0] _5445;
    wire [7:0] _3172;
    wire [7:0] _3170;
    wire [7:0] _3169;
    wire [7:0] _3168;
    wire [7:0] _3167;
    reg [7:0] _3171;
    wire [7:0] _3173;
    wire [7:0] _5436;
    wire [7:0] _5437;
    wire [7:0] _5446;
    wire [7:0] _5448;
    wire [7:0] _5456;
    wire _3161;
    wire _3162;
    wire _3163;
    wire [7:0] _5457;
    wire [6:0] _2227;
    wire _2228;
    wire [6:0] _2225;
    wire _2226;
    wire _2229;
    wire [31:0] _112;
    wire [31:0] _5429;
    wire [31:0] _3417;
    wire [30:0] _3415;
    wire [31:0] _3416;
    wire [31:0] _3418;
    wire [30:0] _3412;
    wire [31:0] _3413;
    wire [30:0] _3405;
    wire [31:0] _3406;
    wire [31:0] _3408;
    wire [30:0] _3402;
    wire [31:0] _3403;
    wire [30:0] _3395;
    wire [31:0] _3396;
    wire [31:0] _3398;
    wire [30:0] _3392;
    wire [31:0] _3393;
    wire [30:0] _3385;
    wire [31:0] _3386;
    wire [31:0] _3388;
    wire [30:0] _3382;
    wire [31:0] _3383;
    wire [30:0] _3375;
    wire [31:0] _3376;
    wire [31:0] _3378;
    wire [30:0] _3372;
    wire [31:0] _3373;
    wire [30:0] _3365;
    wire [31:0] _3366;
    wire [31:0] _3368;
    wire [30:0] _3362;
    wire [31:0] _3363;
    wire [30:0] _3355;
    wire [31:0] _3356;
    wire [31:0] _3358;
    wire [30:0] _3352;
    wire [31:0] _3353;
    wire [30:0] _3345;
    wire [31:0] _3346;
    wire [31:0] _3348;
    wire [30:0] _3342;
    wire [31:0] _3343;
    wire [7:0] _3336;
    wire [7:0] _3335;
    wire [7:0] _3334;
    wire [7:0] _3333;
    wire [7:0] _3332;
    wire [7:0] _3331;
    wire [7:0] _3330;
    wire [7:0] _3329;
    wire [7:0] _3328;
    wire [7:0] _3327;
    wire [7:0] _3326;
    wire [7:0] _3325;
    wire [7:0] _3324;
    wire [7:0] _3323;
    wire [7:0] _3322;
    wire [7:0] _3321;
    wire [12:0] _3318;
    wire [12:0] _3319;
    wire [3:0] _3320;
    reg [7:0] _3337;
    wire [23:0] _3317;
    wire [31:0] _3338;
    wire _3315;
    wire _3316;
    wire [31:0] _3420;
    wire [31:0] _3310;
    wire [31:0] _3421;
    wire [31:0] _113;
    reg [31:0] _3308;
    wire [31:0] _3339;
    wire _3340;
    wire [31:0] _3349;
    wire _3350;
    wire [31:0] _3359;
    wire _3360;
    wire [31:0] _3369;
    wire _3370;
    wire [31:0] _3379;
    wire _3380;
    wire [31:0] _3389;
    wire _3390;
    wire [31:0] _3399;
    wire _3400;
    wire [31:0] _3409;
    wire _3410;
    wire [31:0] _3419;
    wire [31:0] _5430;
    wire f_sw_match;
    wire _5432;
    wire _5434;
    wire _5423;
    wire _5424;
    wire _5426;
    wire _5428;
    wire f_sw_last;
    wire _5419;
    wire _115;
    wire _5413;
    wire _5414;
    wire _5415;
    wire _5416;
    wire _5421;
    wire _3304;
    wire [1:0] _5405;
    wire [1:0] _5401;
    wire [1:0] _2418;
    wire _5392;
    wire [1:0] _5394;
    wire _5391;
    wire [1:0] _5396;
    wire _5390;
    wire [1:0] _5398;
    wire [1:0] _5399;
    wire [7:0] _2048;
    wire _2050;
    wire _2041;
    wire [15:0] _2036;
    wire _2037;
    wire _2038;
    wire _2035;
    wire _2039;
    wire _2042;
    wire [3:0] _2032;
    wire _2034;
    wire _2043;
    wire _2030;
    wire _2026;
    wire _2027;
    wire _2024;
    wire _2028;
    wire _2031;
    wire _2022;
    reg [2:0] _2016;
    wire [15:0] _2017;
    wire _2018;
    wire _2012;
    wire _2019;
    wire _2010;
    wire _2020;
    wire _2023;
    wire [1:0] _2009;
    reg _2044;
    wire _2008;
    wire _2045;
    wire _2005;
    wire [3:0] _2003;
    reg _2004;
    wire _2006;
    wire [15:0] _1998;
    wire _2000;
    wire [16:0] _1993;
    wire [15:0] _1989;
    wire [16:0] _1990;
    wire [16:0] _1991;
    reg [16:0] _1994;
    wire _1995;
    wire _1996;
    wire [15:0] _1985;
    wire _1987;
    wire _1969;
    wire [2:0] _1971;
    wire _1966;
    wire [2:0] _1968;
    wire _1972;
    wire [2:0] _1973;
    wire _1961;
    wire [2:0] _1963;
    wire _1958;
    wire [2:0] _1960;
    wire _1964;
    wire [2:0] _1965;
    wire _1974;
    wire [2:0] _1975;
    wire _1951;
    wire [2:0] _1953;
    wire _1948;
    wire [2:0] _1950;
    wire _1954;
    wire [2:0] _1955;
    wire _1943;
    wire [2:0] _1945;
    wire [7:0] _1939;
    wire _1940;
    wire [2:0] _1942;
    wire _1946;
    wire [2:0] _1947;
    wire _1956;
    wire [2:0] _1957;
    wire _1976;
    wire [2:0] _1977;
    wire [13:0] _1938;
    wire [16:0] _1978;
    wire [111:0] _1935;
    wire [15:0] _1936;
    wire [16:0] _1937;
    wire [16:0] _1979;
    reg [16:0] _1982;
    wire [16:0] _1934;
    wire _1983;
    wire _1984;
    wire _1988;
    wire _1997;
    wire [1:0] _1930;
    reg [15:0] _1931;
    wire _1933;
    wire _2001;
    wire [7:0] _1924;
    wire _1926;
    wire _1927;
    wire _1923;
    wire _1928;
    wire [7:0] _1917;
    wire [7:0] _1915;
    wire [7:0] _1916;
    wire [7:0] _1918;
    wire _1920;
    wire _1921;
    wire _1929;
    wire _2002;
    wire _2007;
    wire _2046;
    wire _2047;
    wire _2051;
    wire f_fire3;
    wire [7:0] _1599;
    wire _1601;
    wire _1587;
    wire _1583;
    wire _1584;
    wire _1581;
    wire _1585;
    wire _1588;
    wire [3:0] _1578;
    wire _1580;
    wire _1589;
    wire _1573;
    wire _1569;
    wire _1570;
    wire _1567;
    wire _1571;
    wire _1574;
    wire _1565;
    reg [2:0] _1559;
    wire [15:0] _1560;
    wire _1561;
    wire _1555;
    wire _1562;
    wire _1553;
    wire _1563;
    wire _1566;
    wire [1:0] _1552;
    reg _1590;
    wire _1551;
    wire _1591;
    wire _1543;
    wire [3:0] _1508;
    reg _1542;
    wire _1544;
    wire [15:0] _1503;
    wire _1505;
    wire [15:0] _1494;
    wire [16:0] _1495;
    wire [16:0] _1496;
    reg [16:0] _1499;
    wire _1500;
    wire _1501;
    wire [15:0] _1490;
    wire _1492;
    wire _1456;
    wire [2:0] _1476;
    wire _1435;
    wire [2:0] _1455;
    wire _1477;
    wire [2:0] _1478;
    wire _1412;
    wire [2:0] _1432;
    wire _1391;
    wire [2:0] _1411;
    wire _1433;
    wire [2:0] _1434;
    wire _1479;
    wire [2:0] _1480;
    wire _1366;
    wire [2:0] _1386;
    wire _1345;
    wire [2:0] _1365;
    wire _1387;
    wire [2:0] _1388;
    wire _1322;
    wire [2:0] _1342;
    wire [7:0] _1300;
    wire _1301;
    wire [2:0] _1321;
    wire _1343;
    wire [2:0] _1344;
    wire _1389;
    wire [2:0] _1390;
    wire _1481;
    wire [2:0] _1482;
    wire [16:0] _1483;
    wire [111:0] _1296;
    wire [15:0] _1297;
    wire [16:0] _1298;
    wire [16:0] _1484;
    reg [16:0] _1487;
    wire [16:0] _1278;
    wire _1488;
    wire _1489;
    wire _1493;
    wire _1502;
    wire [1:0] _1265;
    reg [15:0] _1275;
    wire _1277;
    wire _1506;
    wire [7:0] _1259;
    wire _1261;
    wire _1262;
    wire _1250;
    wire _1263;
    wire [7:0] _1243;
    wire [7:0] _1241;
    wire [7:0] _1242;
    wire [7:0] _1244;
    wire _1246;
    wire [127:0] _1224;
    wire [2:0] _5375;
    wire [2:0] _5371;
    wire _5366;
    wire [2:0] _5368;
    wire [7:0] _2409;
    wire _2411;
    wire _2412;
    wire _2407;
    wire _2408;
    wire f_unexp_now;
    wire _3425;
    wire _3426;
    wire _3428;
    wire _3429;
    wire _3424;
    wire _3422;
    wire _3430;
    wire _116;
    reg _2404;
    wire _2405;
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
    wire [7:0] _1909;
    wire _1911;
    wire _1902;
    wire _1898;
    wire _1899;
    wire _1896;
    wire _1900;
    wire _1903;
    wire [3:0] _1893;
    wire _1895;
    wire _1904;
    wire _1891;
    wire _1887;
    wire _1888;
    wire _1885;
    wire _1889;
    wire _1892;
    wire _1883;
    reg [2:0] _1877;
    wire [15:0] _1878;
    wire _1879;
    wire _1873;
    wire _1880;
    wire _1871;
    wire _1881;
    wire _1884;
    wire [1:0] _1870;
    reg _1905;
    wire _1869;
    wire _1906;
    wire _1866;
    wire [3:0] _1864;
    reg _1865;
    wire _1867;
    wire [15:0] _1859;
    wire _1861;
    wire [15:0] _1850;
    wire [16:0] _1851;
    wire [16:0] _1852;
    reg [16:0] _1855;
    wire _1856;
    wire _1857;
    wire [15:0] _1846;
    wire _1848;
    wire _1830;
    wire [2:0] _1832;
    wire _1827;
    wire [2:0] _1829;
    wire _1833;
    wire [2:0] _1834;
    wire _1822;
    wire [2:0] _1824;
    wire _1819;
    wire [2:0] _1821;
    wire _1825;
    wire [2:0] _1826;
    wire _1835;
    wire [2:0] _1836;
    wire _1812;
    wire [2:0] _1814;
    wire _1809;
    wire [2:0] _1811;
    wire _1815;
    wire [2:0] _1816;
    wire _1804;
    wire [2:0] _1806;
    wire [7:0] _1800;
    wire _1801;
    wire [2:0] _1803;
    wire _1807;
    wire [2:0] _1808;
    wire _1817;
    wire [2:0] _1818;
    wire _1837;
    wire [2:0] _1838;
    wire [16:0] _1839;
    wire [111:0] _1796;
    wire [15:0] _1797;
    wire [16:0] _1798;
    wire [16:0] _1840;
    reg [16:0] _1843;
    wire [16:0] _1795;
    wire _1844;
    wire _1845;
    wire _1849;
    wire _1858;
    wire [1:0] _1791;
    reg [15:0] _1792;
    wire _1794;
    wire _1862;
    wire [7:0] _1785;
    wire _1787;
    wire _1788;
    wire _1784;
    wire _1789;
    wire [7:0] _1778;
    wire [7:0] _1776;
    wire [7:0] _1777;
    wire [7:0] _1779;
    wire _1781;
    wire _1782;
    wire _1790;
    wire _1863;
    wire _1868;
    wire _1907;
    wire _1908;
    wire _1912;
    wire f_fire2;
    wire [1:0] _2057;
    wire _1634;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1624;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1618;
    wire [7:0] _1612;
    wire [7:0] f_chgmask0;
    wire [7:0] _1606;
    wire [7:0] f_watch;
    wire [7:0] _1607;
    wire [7:0] _1613;
    wire [7:0] _1619;
    wire [7:0] f_relevant;
    wire [7:0] _1626;
    wire _1628;
    wire _1629;
    wire f_amb_now;
    wire _1631;
    wire _1635;
    wire [7:0] _1597;
    wire [7:0] _3435;
    wire [7:0] _3436;
    wire _3432;
    wire [7:0] _3434;
    wire _3431;
    wire [7:0] _3437;
    wire [7:0] _3439;
    wire [7:0] _117;
    reg [7:0] _1596;
    wire [7:0] f_multi_eff;
    wire [7:0] _1770;
    wire _1772;
    wire _1763;
    wire _1759;
    wire _1760;
    wire _1757;
    wire _1761;
    wire _1764;
    wire [15:0] _1576;
    wire _3444;
    wire _3443;
    wire _3445;
    wire _3442;
    wire _3446;
    wire _3441;
    wire _3447;
    wire [14:0] _3440;
    wire [15:0] _3448;
    wire [15:0] _118;
    reg [15:0] _1577;
    wire [3:0] _1754;
    wire _1756;
    wire _1765;
    wire _1752;
    wire _1748;
    wire _1749;
    wire _1746;
    wire _1750;
    wire _1753;
    wire _1744;
    reg [2:0] _1738;
    wire [15:0] _1739;
    wire _1740;
    wire _1734;
    wire _1741;
    wire _1732;
    wire _1742;
    wire _1745;
    wire [1:0] _1731;
    reg _1766;
    wire [1:0] _120;
    wire [1:0] _3449;
    wire [1:0] _121;
    reg [1:0] _1548;
    wire _1550;
    wire _1730;
    wire _1767;
    wire _1727;
    wire _3453;
    wire _3451;
    wire _3454;
    wire _3456;
    wire _3458;
    wire _122;
    reg _969;
    wire [15:0] _3465;
    wire [15:0] _3466;
    wire _3468;
    wire _3459;
    wire _3469;
    wire _3471;
    wire _3472;
    wire _3473;
    wire _3474;
    wire _3476;
    wire _3478;
    wire _123;
    reg _966;
    wire [15:0] _125;
    wire [15:0] _127;
    wire [15:0] _3516;
    wire [15:0] _3517;
    wire [15:0] _3518;
    wire _3520;
    wire _3491;
    wire _3492;
    wire _3494;
    wire _3495;
    wire _3496;
    wire _3497;
    wire _3499;
    wire _128;
    reg g_crc_bad;
    wire _3493;
    wire _3510;
    wire [5:0] _3508;
    wire _3509;
    wire _3511;
    wire _3512;
    wire _3513;
    wire _3514;
    wire _3515;
    wire _3503;
    wire _3501;
    wire _3500;
    wire _3502;
    wire _3504;
    wire _129;
    reg g_resid_chk;
    wire _3521;
    wire _3523;
    wire _3525;
    wire _130;
    reg _963;
    wire _3529;
    wire _3527;
    wire _3530;
    wire _3532;
    wire _3534;
    wire _131;
    reg _979;
    wire [15:0] _3541;
    wire [15:0] _3542;
    wire _3544;
    wire _3535;
    wire _3545;
    wire _3547;
    wire _3548;
    wire _3549;
    wire _3550;
    wire _3552;
    wire _3554;
    wire _132;
    reg _976;
    wire [15:0] _134;
    wire [15:0] _136;
    wire [15:0] _3592;
    wire [15:0] _3593;
    wire [15:0] _3594;
    wire _3596;
    wire _3567;
    wire _3568;
    wire _3570;
    wire _3571;
    wire _3572;
    wire _3573;
    wire _3575;
    wire _137;
    reg g_crc_bad_0;
    wire _3569;
    wire _3586;
    wire _3585;
    wire _3587;
    wire _3588;
    wire _3589;
    wire _3590;
    wire _3591;
    wire _3579;
    wire _3577;
    wire _3576;
    wire _3578;
    wire _3580;
    wire _138;
    reg g_resid_chk_0;
    wire _3597;
    wire _3599;
    wire _3601;
    wire _139;
    reg _973;
    wire [7:0] _141;
    wire [6:0] _1540;
    wire [6:0] _1539;
    wire _1541;
    wire _1537;
    wire _1535;
    wire _1533;
    wire _1531;
    wire _1529;
    wire _1527;
    wire _1525;
    wire _1524;
    wire _1526;
    wire _1528;
    wire _1530;
    wire _1532;
    wire _1534;
    wire _1536;
    wire f_flag6;
    wire [5:0] _1061;
    wire [5:0] _3618;
    wire [5:0] _3614;
    wire [5:0] _3612;
    wire [5:0] _3615;
    wire _2933;
    wire _2942;
    wire _143;
    wire _2943;
    wire _2934;
    wire _3608;
    wire _3604;
    wire _3602;
    wire _3603;
    wire _3605;
    wire _3609;
    wire f_rx_push;
    wire _2935;
    wire _3610;
    wire [5:0] _3616;
    reg [5:0] _3619;
    wire [5:0] _145;
    wire _1062;
    wire _1521;
    wire [6:0] _3836;
    wire [7:0] _3837;
    wire _3834;
    wire _3833;
    wire _3832;
    wire _3831;
    wire _3830;
    wire _3829;
    wire _3828;
    wire _3827;
    wire [7:0] _3835;
    wire [7:0] _3826;
    reg [7:0] _3838;
    wire [7:0] _3839;
    wire [7:0] _146;
    reg [7:0] _1516;
    wire _1517;
    wire [7:0] _3850;
    wire [7:0] _3849;
    wire [7:0] _3848;
    wire [1:0] _3845;
    wire [1:0] _3843;
    wire [1:0] _3842;
    wire [1:0] _3841;
    wire [1:0] _3840;
    reg [1:0] _3844;
    wire [1:0] _3846;
    reg [7:0] _3851;
    wire [7:0] _3852;
    wire [7:0] _147;
    reg [7:0] _1511;
    wire _1513;
    wire [3:0] _1725;
    reg _1726;
    wire _1728;
    wire [15:0] _1720;
    wire _1722;
    wire [15:0] _1711;
    wire [16:0] _1712;
    wire [16:0] _1713;
    reg [16:0] _1716;
    wire _1717;
    wire _1718;
    wire [15:0] _1707;
    wire _1709;
    wire [2:0] _1471;
    wire [2:0] _3867;
    wire _3863;
    wire _3864;
    wire _3861;
    wire _3865;
    wire [2:0] _3868;
    wire _3858;
    wire _3859;
    wire _3857;
    wire _3860;
    wire [2:0] _3870;
    wire _3854;
    wire [2:0] _3856;
    wire _3853;
    wire [2:0] _3871;
    wire [2:0] _148;
    reg [2:0] _1467;
    wire _1469;
    wire [2:0] _1472;
    wire _1462;
    wire _1463;
    wire _1461;
    wire _1464;
    wire [2:0] _1474;
    wire _1458;
    wire _1459;
    wire [2:0] _1475;
    wire _1691;
    wire [2:0] _1693;
    wire [2:0] _1450;
    wire [2:0] _3886;
    wire _3882;
    wire _3883;
    wire _3880;
    wire _3884;
    wire [2:0] _3887;
    wire _3877;
    wire _3878;
    wire _3876;
    wire _3879;
    wire [2:0] _3889;
    wire _3873;
    wire [2:0] _3875;
    wire _3872;
    wire [2:0] _3890;
    wire [2:0] _149;
    reg [2:0] _1446;
    wire _1448;
    wire [2:0] _1451;
    wire _1441;
    wire _1442;
    wire _1440;
    wire _1443;
    wire [2:0] _1453;
    wire _1437;
    wire _1438;
    wire [2:0] _1454;
    wire _1688;
    wire [2:0] _1690;
    wire _1694;
    wire [2:0] _1695;
    wire [2:0] _1427;
    wire [2:0] _3905;
    wire _3901;
    wire _3902;
    wire _3899;
    wire _3903;
    wire [2:0] _3906;
    wire _3896;
    wire _3897;
    wire _3895;
    wire _3898;
    wire [2:0] _3908;
    wire _3892;
    wire [2:0] _3894;
    wire _3891;
    wire [2:0] _3909;
    wire [2:0] _150;
    reg [2:0] _1423;
    wire _1425;
    wire [2:0] _1428;
    wire _1418;
    wire _1419;
    wire _1417;
    wire _1420;
    wire [2:0] _1430;
    wire _1414;
    wire _1415;
    wire [2:0] _1431;
    wire _1683;
    wire [2:0] _1685;
    wire [2:0] _1406;
    wire [2:0] _3924;
    wire _3920;
    wire _3921;
    wire _3918;
    wire _3922;
    wire [2:0] _3925;
    wire _3915;
    wire _3916;
    wire _3914;
    wire _3917;
    wire [2:0] _3927;
    wire _3911;
    wire [2:0] _3913;
    wire _3910;
    wire [2:0] _3928;
    wire [2:0] _151;
    reg [2:0] _1402;
    wire _1404;
    wire [2:0] _1407;
    wire _1397;
    wire _1398;
    wire _1396;
    wire _1399;
    wire [2:0] _1409;
    wire _1393;
    wire _1394;
    wire [2:0] _1410;
    wire _1680;
    wire [2:0] _1682;
    wire _1686;
    wire [2:0] _1687;
    wire _1696;
    wire [2:0] _1697;
    wire [2:0] _1381;
    wire [2:0] _3943;
    wire _3939;
    wire _3940;
    wire _3937;
    wire _3941;
    wire [2:0] _3944;
    wire _3934;
    wire _3935;
    wire _3933;
    wire _3936;
    wire [2:0] _3946;
    wire _3930;
    wire [2:0] _3932;
    wire _3929;
    wire [2:0] _3947;
    wire [2:0] _152;
    reg [2:0] _1377;
    wire _1379;
    wire [2:0] _1382;
    wire _1372;
    wire _1373;
    wire _1371;
    wire _1374;
    wire [2:0] _1384;
    wire _1368;
    wire _1369;
    wire [2:0] _1385;
    wire _1673;
    wire [2:0] _1675;
    wire [2:0] _1360;
    wire [2:0] _3962;
    wire _3958;
    wire _3959;
    wire _3956;
    wire _3960;
    wire [2:0] _3963;
    wire _3953;
    wire _3954;
    wire _3952;
    wire _3955;
    wire [2:0] _3965;
    wire _3949;
    wire [2:0] _3951;
    wire _3948;
    wire [2:0] _3966;
    wire [2:0] _153;
    reg [2:0] _1356;
    wire _1358;
    wire [2:0] _1361;
    wire _1351;
    wire _1352;
    wire _1350;
    wire _1353;
    wire [2:0] _1363;
    wire _1347;
    wire _1348;
    wire [2:0] _1364;
    wire _1670;
    wire [2:0] _1672;
    wire _1676;
    wire [2:0] _1677;
    wire [2:0] _1337;
    wire [2:0] _3981;
    wire _3977;
    wire _3978;
    wire _3975;
    wire _3979;
    wire [2:0] _3982;
    wire _3972;
    wire _3973;
    wire _3971;
    wire _3974;
    wire [2:0] _3984;
    wire _3968;
    wire [2:0] _3970;
    wire _3967;
    wire [2:0] _3985;
    wire [2:0] _154;
    reg [2:0] _1333;
    wire _1335;
    wire [2:0] _1338;
    wire _1328;
    wire _1329;
    wire _1327;
    wire _1330;
    wire [2:0] _1340;
    wire _1324;
    wire _1325;
    wire [2:0] _1341;
    wire _1665;
    wire [2:0] _1667;
    wire [2:0] _1316;
    wire [2:0] _4000;
    wire _3996;
    wire _3997;
    wire _3994;
    wire _3998;
    wire [2:0] _4001;
    wire _3991;
    wire _3992;
    wire _3990;
    wire _3993;
    wire [2:0] _4003;
    wire _3987;
    wire [2:0] _3989;
    wire _3986;
    wire [2:0] _4004;
    wire [2:0] _155;
    reg [2:0] _1312;
    wire _1314;
    wire [2:0] _1317;
    wire _1307;
    wire _1308;
    wire _1306;
    wire _1309;
    wire [2:0] _1319;
    wire _1303;
    wire _1304;
    wire [2:0] _1320;
    wire [7:0] _1661;
    wire _1662;
    wire [2:0] _1664;
    wire _1668;
    wire [2:0] _1669;
    wire _1678;
    wire [2:0] _1679;
    wire _1698;
    wire [2:0] _1699;
    wire [16:0] _1700;
    wire _4007;
    wire [127:0] _4008;
    wire _4005;
    wire [127:0] _4009;
    wire [127:0] _156;
    reg [127:0] _1234;
    wire _1292;
    wire _1293;
    wire [127:0] _1294;
    wire _4012;
    wire [127:0] _4013;
    wire _4010;
    wire [127:0] _4014;
    wire [127:0] _157;
    reg [127:0] _1231;
    wire _1288;
    wire _1289;
    wire [127:0] _1290;
    wire _4017;
    wire [127:0] _4018;
    wire _4015;
    wire [127:0] _4019;
    wire [127:0] _158;
    reg [127:0] _1228;
    wire _1284;
    wire _1285;
    wire [127:0] _1286;
    wire _5290;
    wire _5291;
    wire _5289;
    wire _5292;
    wire _5284;
    wire [127:0] _160;
    wire [7:0] _5280;
    wire [3:0] _5277;
    wire _5279;
    wire [7:0] _5281;
    wire [7:0] _5275;
    wire [3:0] _5272;
    wire _5274;
    wire [7:0] _5276;
    wire [7:0] _5270;
    wire [3:0] _5268;
    wire [3:0] _5267;
    wire _5269;
    wire [7:0] _5271;
    wire [7:0] _5265;
    wire [3:0] _5263;
    wire [3:0] _5262;
    wire _5264;
    wire [7:0] _5266;
    wire [7:0] _5260;
    wire [3:0] _5258;
    wire [3:0] _5257;
    wire _5259;
    wire [7:0] _5261;
    wire [7:0] _5255;
    wire [3:0] _5253;
    wire [3:0] _5252;
    wire _5254;
    wire [7:0] _5256;
    wire [7:0] _5250;
    wire [3:0] _5248;
    wire [3:0] _5247;
    wire _5249;
    wire [7:0] _5251;
    wire [7:0] _5245;
    wire [3:0] _5243;
    wire [3:0] _5242;
    wire _5244;
    wire [7:0] _5246;
    wire [7:0] _5240;
    wire [3:0] _5237;
    wire _5239;
    wire [7:0] _5241;
    wire [7:0] _5235;
    wire [3:0] _5233;
    wire [3:0] _5232;
    wire _5234;
    wire [7:0] _5236;
    wire [7:0] _5230;
    wire [3:0] _5228;
    wire [3:0] _5227;
    wire _5229;
    wire [7:0] _5231;
    wire [7:0] _5225;
    wire [3:0] _5223;
    wire [3:0] _5222;
    wire _5224;
    wire [7:0] _5226;
    wire [7:0] _5220;
    wire [3:0] _5218;
    wire [3:0] _5217;
    wire _5219;
    wire [7:0] _5221;
    wire [7:0] _5215;
    wire [3:0] _5213;
    wire [3:0] _5212;
    wire _5214;
    wire [7:0] _5216;
    wire [7:0] _5210;
    wire [3:0] _5208;
    wire [3:0] _5207;
    wire _5209;
    wire [7:0] _5211;
    wire [7:0] _162;
    wire [7:0] _4027;
    wire [7:0] _163;
    reg [7:0] _4026;
    wire [7:0] _4040;
    wire [7:0] _164;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _4053;
    wire [7:0] _165;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5205;
    wire [7:0] _5204;
    wire [3:0] _5202;
    wire [3:0] _5201;
    wire _5203;
    wire [7:0] _5206;
    wire [127:0] _5282;
    wire [127:0] _5283;
    reg [127:0] _5285[0:255];
    wire [1:0] _5198;
    wire [5:0] _167;
    wire [5:0] _4066;
    wire [5:0] _4065;
    wire [5:0] _4064;
    wire [5:0] _4063;
    reg [5:0] _4067;
    wire _4068;
    wire _4069;
    wire [5:0] _4070;
    wire [5:0] _169;
    wire [5:0] _4057;
    wire [5:0] _170;
    reg [5:0] _4056;
    wire [1:0] f_policy;
    wire _4060;
    wire [5:0] _4061;
    wire [5:0] _4062;
    wire [5:0] _4071;
    wire _4058;
    wire [5:0] _4072;
    wire [5:0] _4073;
    wire [5:0] _171;
    reg [5:0] _2120;
    wire [7:0] _5199;
    wire [12:0] _4077;
    wire [12:0] _4075;
    wire [12:0] _4078;
    wire [12:0] _172;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5196;
    wire [7:0] _174;
    reg [11:0] _4494;
    wire [11:0] _4491;
    wire [11:0] _4082;
    wire [11:0] _4083;
    wire [11:0] _175;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4492;
    wire [11:0] _4488;
    wire [11:0] _4087;
    wire [11:0] _4088;
    wire [11:0] _176;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4489;
    wire [11:0] _4092;
    wire [11:0] _177;
    reg [11:0] _4091;
    wire [11:0] _4490;
    wire [11:0] _4493;
    wire _2316;
    wire _4157;
    wire _4158;
    wire _4154;
    wire _4155;
    wire _4159;
    wire _4161;
    wire _4022;
    wire [11:0] _179;
    wire [12:0] _2241;
    wire _2244;
    wire _2245;
    wire _181;
    wire _4096;
    wire _182;
    reg _4095;
    wire _4150;
    wire _4151;
    wire _183;
    reg _419;
    wire _4152;
    wire _184;
    wire _2246;
    wire _2247;
    wire _4020;
    wire _186;
    wire _4021;
    wire _4023;
    wire _4163;
    wire _4165;
    wire _187;
    reg _4148;
    wire _4143;
    wire _4144;
    wire _4120;
    wire _4121;
    wire _4122;
    wire _4145;
    wire f_pkt_gh;
    wire _5190;
    wire _5188;
    wire _4115;
    wire _4110;
    wire _5170;
    wire _5171;
    wire _5172;
    wire [1:0] _5175;
    wire _5163;
    wire _5164;
    wire _5165;
    wire _5166;
    wire [1:0] _5168;
    wire [2:0] _5149;
    wire [2:0] _5146;
    wire _5142;
    wire _5140;
    wire _5141;
    wire _5143;
    wire [2:0] _5147;
    wire _5138;
    wire [2:0] _5150;
    wire _5151;
    wire [2:0] _5132;
    wire _5128;
    wire _5126;
    wire _5127;
    wire _5129;
    wire [2:0] _5133;
    wire _5124;
    wire [2:0] _5135;
    wire _5136;
    wire _5152;
    wire _5153;
    wire _5154;
    wire _5120;
    wire _5118;
    wire _5121;
    wire [15:0] _5113;
    wire _5114;
    wire _5111;
    wire _5115;
    wire _5109;
    wire _5110;
    wire _5116;
    wire _5122;
    wire _5155;
    wire [1:0] _5157;
    wire [1:0] _5159;
    wire [1:0] _5105;
    wire _5099;
    wire [1:0] _5101;
    wire [1:0] _5103;
    wire [1:0] _5106;
    wire _4196;
    wire _4197;
    wire _188;
    reg _4168;
    wire _4209;
    wire _4207;
    wire _4208;
    reg _4210;
    wire _4211;
    wire _4212;
    wire _4204;
    wire _4201;
    wire _4198;
    wire _4199;
    wire _4202;
    wire _4203;
    wire _4205;
    wire _4213;
    wire _4215;
    wire _4217;
    wire _4219;
    wire _4221;
    wire _189;
    reg f_lane0_out;
    wire _654;
    wire _655;
    wire _648;
    wire _649;
    wire _645;
    wire _191;
    wire _642;
    wire _643;
    wire _644;
    wire _646;
    wire _650;
    wire _651;
    wire _656;
    wire [1:0] _5108;
    wire _618;
    wire _615;
    wire [13:0] _606;
    wire [15:0] _607;
    wire [14:0] _603;
    wire [15:0] _604;
    wire [15:0] _608;
    wire [14:0] _600;
    wire [15:0] _601;
    wire _598;
    wire [15:0] _609;
    reg [15:0] _612;
    wire _613;
    wire _597;
    wire _614;
    wire _589;
    wire [17:0] _566;
    wire [18:0] _562;
    wire [18:0] _560;
    reg [18:0] _563;
    wire _564;
    wire _565;
    wire [18:0] _567;
    wire [17:0] _558;
    wire _556;
    wire _557;
    wire [18:0] _559;
    wire _568;
    wire [17:0] _553;
    wire _548;
    wire _547;
    wire _549;
    wire [16:0] _543;
    wire _536;
    wire [1:0] _537;
    wire [3:0] _538;
    wire [7:0] _539;
    wire [15:0] _540;
    wire [16:0] _541;
    wire [16:0] _534;
    wire [16:0] _542;
    wire _526;
    wire _5095;
    wire _5092;
    wire _5093;
    wire _5094;
    wire _592;
    wire _593;
    wire [15:0] _533;
    wire [15:0] _5078;
    wire [15:0] _5079;
    wire [15:0] _5080;
    wire [15:0] _5082;
    wire [15:0] _5084;
    wire _4253;
    wire [16:0] _4245;
    reg [16:0] _4248;
    wire [16:0] _4240;
    wire [16:0] _4239;
    wire [16:0] _4241;
    reg [16:0] _4244;
    wire [7:0] _193;
    wire [8:0] _4257;
    wire [7:0] _4259;
    wire [7:0] _4260;
    wire [7:0] _4261;
    wire [7:0] _4263;
    wire [7:0] _194;
    reg [7:0] _4230;
    wire [8:0] _4256;
    wire [8:0] _4258;
    wire _4264;
    wire _4265;
    wire _4266;
    wire _4268;
    wire _195;
    reg g_extra;
    wire [16:0] _4249;
    wire [16:0] _4235;
    wire _4250;
    wire _4233;
    wire _4232;
    wire _4234;
    wire _4251;
    wire _4254;
    wire _4231;
    wire _4255;
    wire [15:0] _5086;
    wire _4226;
    wire _5075;
    wire _5068;
    wire _2164;
    wire _2157;
    wire [2:0] _197;
    wire [2:0] _5057;
    wire [2:0] _5058;
    wire [2:0] _5053;
    wire _5049;
    wire _5047;
    wire _5048;
    wire _5050;
    wire [2:0] _5054;
    wire _5045;
    wire [2:0] _5059;
    wire [2:0] _5060;
    wire [2:0] _5039;
    wire [2:0] _5040;
    wire [2:0] _5035;
    wire _5031;
    wire _5029;
    wire _5030;
    wire _5032;
    wire [2:0] _5036;
    wire _5027;
    wire [2:0] _5041;
    wire [7:0] _4284;
    wire [7:0] _4285;
    wire [7:0] _198;
    reg [7:0] g_lim;
    wire [15:0] _994;
    wire [15:0] _200;
    wire [14:0] _3539;
    wire [15:0] _3540;
    wire [15:0] _4286;
    wire [15:0] _4287;
    wire [15:0] _4288;
    wire [15:0] _4290;
    wire [15:0] _201;
    reg [15:0] g_sr;
    wire [3:0] _4276;
    wire [3:0] _203;
    wire _4277;
    wire [3:0] _4278;
    wire [7:0] _4280;
    wire [7:0] _4274;
    wire [7:0] _4281;
    wire [15:0] _4282;
    wire _4283;
    wire _4311;
    wire [5:0] _4297;
    wire _4298;
    wire [9:0] _4293;
    wire _4295;
    wire _4291;
    wire _205;
    wire _4292;
    wire _4296;
    wire _4299;
    wire _4301;
    wire _4302;
    wire _4303;
    wire _4304;
    wire _4305;
    wire _4307;
    wire _4309;
    wire _206;
    reg g_len_cap;
    wire _4312;
    wire _4314;
    wire _207;
    reg g_len_known;
    wire [15:0] _995;
    wire [15:0] _5019;
    wire [15:0] _5020;
    wire [15:0] _5021;
    wire _4994;
    wire _4192;
    wire _4191;
    wire _4190;
    wire _4189;
    wire _4188;
    wire _4187;
    wire _4186;
    wire _4182;
    wire _4181;
    wire _4180;
    wire _4179;
    wire _4178;
    wire _4177;
    wire _4176;
    wire _4325;
    wire _4327;
    wire _4329;
    wire _208;
    reg _4114;
    wire [7:0] _4333;
    wire [7:0] _209;
    reg [7:0] _4332;
    wire [7:0] _210;
    wire _4169;
    wire _4170;
    wire [7:0] _4171;
    wire _211;
    wire _2162;
    wire [5:0] _4900;
    wire [5:0] _4898;
    wire [5:0] _4901;
    wire _1064;
    wire _3629;
    wire _3626;
    wire _213;
    wire _3627;
    wire _4894;
    wire _1171;
    wire _1172;
    wire _1165;
    wire [2:0] _1159;
    wire _1154;
    wire g_tx_bit;
    wire _1155;
    wire _1156;
    wire _1157;
    wire [2:0] _1160;
    wire _1162;
    wire _1163;
    wire _1128;
    wire _1164;
    wire _1166;
    reg _1169;
    wire _1124;
    wire [5:0] _1115;
    wire _1116;
    wire _1117;
    wire [9:0] _1111;
    wire _1113;
    wire _1114;
    wire _1118;
    wire _4882;
    wire _4883;
    wire _4884;
    wire [1:0] _4887;
    wire _4875;
    wire _4876;
    wire _4877;
    wire _4878;
    wire [1:0] _4880;
    wire [2:0] _4861;
    wire [2:0] _4858;
    wire _4854;
    wire _4852;
    wire _4853;
    wire _4855;
    wire [2:0] _4859;
    wire _4850;
    wire [2:0] _4862;
    wire _4863;
    wire [2:0] _4844;
    wire _4840;
    wire _4838;
    wire _4839;
    wire _4841;
    wire [2:0] _4845;
    wire _4836;
    wire [2:0] _4847;
    wire _4848;
    wire _4864;
    wire _4865;
    wire _4866;
    wire _4832;
    wire _4830;
    wire _4833;
    wire [15:0] _4825;
    wire _4826;
    wire _4823;
    wire _4827;
    wire _4821;
    wire _4822;
    wire _4828;
    wire _4834;
    wire _4867;
    wire [1:0] _4869;
    wire [1:0] _4871;
    wire [1:0] _4817;
    wire _4811;
    wire [1:0] _4813;
    wire [1:0] _4815;
    wire [1:0] _4818;
    wire _4364;
    wire _4365;
    wire _214;
    reg _4336;
    wire _4377;
    wire _4375;
    wire _4376;
    reg _4378;
    wire _4379;
    wire _4380;
    wire _4372;
    wire _4369;
    wire _4366;
    wire _4367;
    wire _4370;
    wire _4371;
    wire _4373;
    wire _4381;
    wire _4383;
    wire _4385;
    wire _4387;
    wire _4389;
    wire _215;
    reg f_lane1_out;
    wire _909;
    wire _910;
    wire _873;
    wire _870;
    wire [13:0] _861;
    wire [15:0] _862;
    wire [14:0] _858;
    wire [15:0] _859;
    wire [15:0] _863;
    wire [14:0] _855;
    wire [15:0] _856;
    wire _853;
    wire [15:0] _864;
    reg [15:0] _867;
    wire _868;
    wire _852;
    wire _869;
    wire _844;
    wire [17:0] _821;
    wire [18:0] _815;
    reg [18:0] _818;
    wire _819;
    wire _820;
    wire [18:0] _822;
    wire [17:0] _813;
    wire _811;
    wire _812;
    wire [18:0] _814;
    wire _823;
    wire [17:0] _808;
    wire _803;
    wire _802;
    wire _804;
    wire [16:0] _798;
    wire _791;
    wire [1:0] _792;
    wire [3:0] _793;
    wire [7:0] _794;
    wire [15:0] _795;
    wire [16:0] _796;
    wire [16:0] _789;
    wire [16:0] _797;
    wire _782;
    wire _4807;
    wire _4804;
    wire _4805;
    wire _4806;
    wire _847;
    wire _848;
    wire [15:0] _788;
    wire [15:0] _4790;
    wire [15:0] _4791;
    wire [15:0] _4792;
    wire [15:0] _4794;
    wire [15:0] _4796;
    wire _4421;
    wire [16:0] _4413;
    reg [16:0] _4416;
    wire [16:0] _4407;
    wire [16:0] _4409;
    reg [16:0] _4412;
    wire [7:0] _217;
    wire [8:0] _4425;
    wire [7:0] _4427;
    wire [7:0] _4428;
    wire [7:0] _4429;
    wire [7:0] _4431;
    wire [7:0] _218;
    reg [7:0] _4398;
    wire [8:0] _4424;
    wire [8:0] _4426;
    wire _4432;
    wire _4433;
    wire _4434;
    wire _4436;
    wire _219;
    reg g_extra_0;
    wire [16:0] _4417;
    wire [16:0] _4403;
    wire _4418;
    wire _4401;
    wire _4400;
    wire _4402;
    wire _4419;
    wire _4422;
    wire _4399;
    wire _4423;
    wire [15:0] _4798;
    wire _4394;
    wire _4787;
    wire _4780;
    wire _2180;
    wire _2173;
    wire [2:0] _221;
    wire [2:0] _4769;
    wire [2:0] _4770;
    wire [2:0] _4765;
    wire _4761;
    wire _4759;
    wire _4760;
    wire _4762;
    wire [2:0] _4766;
    wire _4757;
    wire [2:0] _4771;
    wire [2:0] _4772;
    wire [2:0] _4751;
    wire [2:0] _4752;
    wire [2:0] _4747;
    wire _4743;
    wire _4741;
    wire _4742;
    wire _4744;
    wire [2:0] _4748;
    wire _4739;
    wire [2:0] _4753;
    wire [7:0] _4452;
    wire [7:0] _4453;
    wire [7:0] _222;
    reg [7:0] g_lim_0;
    wire [15:0] _1107;
    wire [15:0] _224;
    wire [14:0] _3463;
    wire [15:0] _3464;
    wire [15:0] _4454;
    wire [15:0] _4455;
    wire [15:0] _4456;
    wire [15:0] _4458;
    wire [15:0] _225;
    reg [15:0] g_sr_0;
    wire [3:0] _4444;
    wire [3:0] _227;
    wire _4445;
    wire [3:0] _4446;
    wire [7:0] _4448;
    wire [5:0] _229;
    wire [7:0] _4442;
    wire [7:0] _4449;
    wire [15:0] _4450;
    wire _4451;
    wire _4479;
    wire [5:0] _4465;
    wire _4466;
    wire [9:0] _4461;
    wire _4463;
    wire _4459;
    wire _231;
    wire _4460;
    wire _4464;
    wire _4467;
    wire _4469;
    wire _4470;
    wire _4471;
    wire _4472;
    wire _4473;
    wire _4475;
    wire _4477;
    wire _232;
    reg g_len_cap_0;
    wire _4480;
    wire _4482;
    wire _233;
    reg g_len_known_0;
    wire [15:0] _1108;
    wire [15:0] _4731;
    wire [15:0] _4732;
    wire [15:0] _4733;
    wire _4706;
    wire _4360;
    wire _4359;
    wire _4358;
    wire _4357;
    wire _4356;
    wire _4355;
    wire _4354;
    wire _4350;
    wire _4349;
    wire _4348;
    wire _4347;
    wire _4346;
    wire _4345;
    wire _4344;
    wire [7:0] _441;
    wire [7:0] _440;
    wire [7:0] _439;
    wire [7:0] _438;
    wire [7:0] _437;
    wire [7:0] _436;
    wire [7:0] _435;
    wire [7:0] _434;
    wire [7:0] _433;
    wire [7:0] _432;
    wire [7:0] _431;
    wire [7:0] _430;
    wire [7:0] _429;
    wire [7:0] _428;
    wire [7:0] _427;
    wire [7:0] _426;
    wire [3:0] _4496;
    wire [3:0] _234;
    reg [3:0] _425;
    reg [7:0] _442;
    wire _4141;
    wire _4142;
    wire _2333;
    wire _2334;
    wire [12:0] _2328;
    wire [11:0] _236;
    wire [12:0] _2327;
    wire [12:0] f_pkt_addr1;
    wire _2330;
    wire _2331;
    wire [11:0] _238;
    wire [11:0] _4509;
    wire [11:0] _4510;
    wire [11:0] _4507;
    wire _4505;
    wire [11:0] _4508;
    wire _2322;
    wire f_pkt_wr1;
    wire _4498;
    wire _4500;
    wire _4502;
    wire _239;
    reg f_pkt_wv1;
    wire _2304;
    wire _2324;
    wire _2299;
    wire f_pkt_push1;
    wire _2325;
    wire f_pkt_acc1;
    wire [11:0] _4511;
    wire [11:0] _4513;
    wire [11:0] _240;
    reg [11:0] _412;
    wire _2326;
    wire _2332;
    wire _2335;
    wire _4138;
    wire _4133;
    wire _2201;
    wire _4521;
    wire _4523;
    wire _241;
    reg _4127;
    wire _4123;
    wire _4124;
    wire _4128;
    wire _4129;
    wire _4134;
    wire _4139;
    wire f_pkt_tx_req1;
    wire _4486;
    wire _4547;
    wire [6:0] _407;
    wire _4527;
    wire [6:0] _243;
    wire _4525;
    wire _4528;
    wire [6:0] _4530;
    wire [6:0] _4531;
    wire [6:0] _244;
    reg [6:0] _409;
    wire [12:0] _2243;
    wire _2357;
    wire _2358;
    wire [12:0] _2352;
    wire [11:0] _246;
    wire [12:0] _2351;
    wire [12:0] f_pkt_addr0;
    wire _2354;
    wire _2355;
    wire [11:0] _248;
    wire [11:0] _4537;
    wire [11:0] _4534;
    wire _4532;
    wire [11:0] _4535;
    wire [11:0] _4538;
    wire [11:0] _4540;
    wire [11:0] _249;
    reg [11:0] _415;
    wire _2350;
    wire _2356;
    wire _2359;
    wire [1:0] _4543;
    wire [1:0] _4545;
    wire [1:0] _250;
    reg [1:0] _2320;
    wire _2346;
    wire f_pkt_wr0;
    wire _2344;
    wire _2348;
    wire _2339;
    wire f_pkt_push0;
    wire _2349;
    wire f_pkt_acc0;
    wire _4549;
    wire _4551;
    wire _251;
    reg f_pkt_wv0;
    wire _4118;
    wire _4119;
    wire _4483;
    wire _4484;
    wire _4485;
    wire f_pkt_g1;
    wire _4552;
    wire _4554;
    wire _4556;
    wire _252;
    reg _4137;
    wire [7:0] _4560;
    wire [7:0] _253;
    reg [7:0] _4559;
    wire [7:0] _254;
    wire _3821;
    wire _3822;
    reg [7:0] _3823;
    wire _3815;
    wire _3816;
    reg [7:0] _3817;
    wire _3809;
    wire _3810;
    reg [7:0] _3811;
    wire _3803;
    wire _3804;
    reg [7:0] _3805;
    wire _3797;
    wire _3798;
    reg [7:0] _3799;
    wire _3791;
    wire _3792;
    reg [7:0] _3793;
    wire _3785;
    wire _3786;
    reg [7:0] _3787;
    wire _3779;
    wire _3780;
    reg [7:0] _3781;
    wire _3773;
    wire _3774;
    reg [7:0] _3775;
    wire _3767;
    wire _3768;
    reg [7:0] _3769;
    wire _3761;
    wire _3762;
    reg [7:0] _3763;
    wire _3755;
    wire _3756;
    reg [7:0] _3757;
    wire _3749;
    wire _3750;
    reg [7:0] _3751;
    wire _3743;
    wire _3744;
    reg [7:0] _3745;
    wire _3737;
    wire _3738;
    reg [7:0] _3739;
    wire _3731;
    wire _3732;
    reg [7:0] _3733;
    wire _3725;
    wire _3726;
    reg [7:0] _3727;
    wire _3719;
    wire _3720;
    reg [7:0] _3721;
    wire _3713;
    wire _3714;
    reg [7:0] _3715;
    wire _3707;
    wire _3708;
    reg [7:0] _3709;
    wire _3701;
    wire _3702;
    reg [7:0] _3703;
    wire _3695;
    wire _3696;
    reg [7:0] _3697;
    wire _3689;
    wire _3690;
    reg [7:0] _3691;
    wire _3683;
    wire _3684;
    reg [7:0] _3685;
    wire _3677;
    wire _3678;
    reg [7:0] _3679;
    wire _3671;
    wire _3672;
    reg [7:0] _3673;
    wire _3665;
    wire _3666;
    reg [7:0] _3667;
    wire _3659;
    wire _3660;
    reg [7:0] _3661;
    wire _3653;
    wire _3654;
    reg [7:0] _3655;
    wire _3647;
    wire _3648;
    reg [7:0] _3649;
    wire _3641;
    wire _3642;
    reg [7:0] _3643;
    wire [4:0] _4562;
    wire [4:0] _4563;
    wire [4:0] _255;
    reg [4:0] _3633;
    wire _3635;
    wire _3636;
    wire [7:0] f_pkt_pd0;
    wire _4570;
    wire [7:0] _4571;
    wire [7:0] _4569;
    wire [7:0] _4572;
    wire [7:0] _256;
    reg [7:0] _4568;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4608;
    wire [7:0] _4580;
    wire [7:0] _4578;
    wire [7:0] _4581;
    wire [7:0] _257;
    reg [7:0] _4577;
    wire [6:0] _4598;
    wire [7:0] _4599;
    wire [6:0] _4596;
    wire _4594;
    wire _4593;
    wire _4592;
    wire _4591;
    wire _4590;
    wire _4589;
    wire _4588;
    wire _4587;
    wire [2:0] _4585;
    wire [2:0] _4584;
    wire [2:0] _4583;
    wire [2:0] _4582;
    reg [2:0] _4586;
    reg _4595;
    wire [7:0] _4597;
    reg [7:0] _4600;
    wire [7:0] _4601;
    wire [7:0] _258;
    reg [7:0] f_rx_sr;
    wire _4579;
    wire _4605;
    wire _4573;
    wire _4574;
    wire _4603;
    wire [1:0] _2065;
    wire [1:0] _2064;
    wire [1:0] _2063;
    wire [1:0] _2062;
    reg [1:0] _2066;
    wire [1:0] _2068;
    wire _2070;
    wire _2071;
    reg f_eng_push;
    wire _2080;
    wire _2077;
    wire _2078;
    wire _2076;
    wire _2079;
    wire _2081;
    wire _4606;
    wire _259;
    reg _1209;
    wire [7:0] _4607;
    wire [7:0] _4609;
    wire [7:0] _4610;
    wire [7:0] _260;
    wire [7:0] _261;
    wire [7:0] _263;
    wire [7:0] _3623;
    reg [7:0] _3637;
    wire [4:0] _4616;
    wire _4613;
    wire _2182;
    wire _2183;
    wire _2184;
    wire _2185;
    wire _2166;
    wire _2167;
    wire _2168;
    wire _2169;
    wire _2186;
    wire _2151;
    wire [1:0] _2146;
    wire [1:0] _2144;
    wire [1:0] _2143;
    wire [1:0] _2142;
    wire [1:0] _2141;
    reg [1:0] _2145;
    wire [1:0] _2147;
    wire _2149;
    wire _2152;
    wire _4611;
    wire _4612;
    wire _264;
    wire _4614;
    wire [4:0] _4617;
    wire [4:0] _265;
    reg [4:0] _3622;
    reg [7:0] _3824;
    wire _4337;
    wire _4338;
    wire [7:0] _4339;
    wire _266;
    wire _2178;
    wire _2176;
    wire _2177;
    wire _2179;
    wire [7:0] _4341;
    wire [6:0] _4036;
    wire [7:0] _4037;
    wire [6:0] _4034;
    wire [7:0] _4035;
    wire [7:0] _4038;
    wire [7:0] _4622;
    wire [7:0] _4623;
    wire [7:0] _4624;
    wire [7:0] _4625;
    wire [7:0] _4618;
    wire [7:0] _4619;
    wire [7:0] _4620;
    wire [7:0] _4621;
    wire [7:0] _4626;
    wire [7:0] _267;
    reg [7:0] g_byte;
    wire [7:0] _4342;
    wire _4343;
    wire [7:0] _4351;
    wire _269;
    wire [7:0] _4352;
    wire _4353;
    wire [2:0] _4634;
    wire [2:0] _4635;
    wire [2:0] _4636;
    wire [2:0] _4637;
    wire [2:0] _4638;
    wire [2:0] _4628;
    wire [2:0] _4629;
    wire [2:0] _4630;
    wire [2:0] _4631;
    wire [2:0] _4632;
    wire [2:0] _4639;
    wire [2:0] _4641;
    wire [2:0] _270;
    reg [2:0] g_bitpos;
    reg _4361;
    wire _272;
    wire [31:0] _274;
    wire [30:0] _4694;
    wire [31:0] _4696;
    wire _4687;
    wire _4688;
    wire [31:0] _4690;
    wire [30:0] _4684;
    wire [31:0] _4686;
    wire [31:0] _4691;
    wire [5:0] _276;
    wire [5:0] _4680;
    wire _4681;
    wire _4682;
    wire [9:0] _4675;
    wire _4677;
    wire _4678;
    wire _278;
    wire _4674;
    wire _4679;
    wire _4683;
    wire [31:0] _4692;
    wire [31:0] _4693;
    wire [5:0] _280;
    wire [5:0] _4651;
    wire [5:0] _4652;
    wire [5:0] _4653;
    wire [5:0] _4654;
    wire [5:0] _4645;
    wire [5:0] _4646;
    wire [5:0] _4647;
    wire [5:0] _4648;
    wire [5:0] _4649;
    wire [5:0] _4655;
    wire [5:0] _4656;
    wire [5:0] _4658;
    wire [5:0] _281;
    reg [5:0] g_left;
    wire _1150;
    wire _1151;
    wire _3483;
    wire _3482;
    wire _3484;
    wire _3485;
    wire [31:0] _4697;
    wire _1095;
    wire [31:0] _4698;
    wire [31:0] _4699;
    wire [31:0] _283;
    wire _4665;
    wire _4666;
    wire [31:0] _4668;
    wire [30:0] _4662;
    wire [31:0] _4664;
    wire [31:0] _4669;
    wire [30:0] _4659;
    wire [31:0] _4661;
    wire [31:0] _4670;
    wire [31:0] _4671;
    wire [31:0] _4672;
    wire [31:0] _4673;
    wire [31:0] _4700;
    wire [31:0] _4701;
    wire [31:0] _4703;
    wire [31:0] _284;
    reg [31:0] g_crc;
    wire _3489;
    wire _3490;
    wire _4362;
    wire _4363;
    wire _4704;
    wire _4705;
    wire _4707;
    wire _4709;
    wire _285;
    reg g_last;
    wire _949;
    wire _946;
    wire _950;
    wire _4711;
    wire _4712;
    wire _4713;
    wire _4715;
    wire _286;
    reg g_prev;
    wire _943;
    wire _4716;
    wire _4717;
    wire _287;
    reg _939;
    wire _935;
    wire _4719;
    wire _4721;
    wire _4723;
    wire _288;
    reg _933;
    wire _929;
    wire _930;
    wire _934;
    wire _936;
    wire _940;
    wire _928;
    wire _944;
    wire _951;
    wire _952;
    wire _953;
    wire [15:0] _4734;
    wire [15:0] _4725;
    wire [15:0] _4726;
    wire [15:0] _4727;
    wire [15:0] _4728;
    wire [15:0] _4729;
    wire [15:0] _4735;
    wire [15:0] _4737;
    wire [15:0] _289;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1145;
    wire _1152;
    wire [2:0] _4754;
    wire [2:0] _4755;
    wire [2:0] _4773;
    wire [2:0] _4775;
    wire [2:0] _290;
    reg [2:0] g_run;
    wire _925;
    wire [1:0] _292;
    wire _920;
    wire _921;
    wire _926;
    wire _2170;
    wire _2171;
    wire _2174;
    wire _892;
    wire _893;
    reg _889;
    wire _890;
    wire _882;
    wire _881;
    wire _880;
    wire _879;
    wire _878;
    wire _877;
    wire _876;
    wire _875;
    wire [2:0] _294;
    reg _883;
    reg _886;
    wire _891;
    wire _296;
    wire _894;
    wire _1140;
    wire _850;
    wire _851;
    wire _1137;
    wire _1136;
    wire _1138;
    wire _1141;
    wire _1142;
    wire _1143;
    wire _1134;
    wire _1133;
    wire _1135;
    wire _1144;
    wire _2175;
    wire _2181;
    wire _4776;
    wire _4777;
    wire _4778;
    wire _4782;
    wire _4504;
    wire _4784;
    wire _4517;
    wire _4515;
    wire _4518;
    wire _4519;
    wire _4786;
    wire _297;
    reg _4132;
    wire _4788;
    wire _298;
    wire _1129;
    wire _300;
    wire _1130;
    wire _1131;
    wire _1132;
    wire _4391;
    wire _4390;
    wire _4392;
    wire _4393;
    wire _4395;
    wire [15:0] _4799;
    wire [15:0] _4801;
    wire [15:0] _301;
    reg [15:0] g_ph;
    wire _846;
    wire _776;
    wire _775;
    wire _774;
    wire _773;
    wire _772;
    wire _771;
    wire _770;
    wire _769;
    reg _777;
    reg _780;
    wire _781;
    wire _800;
    wire _801;
    wire _849;
    wire [17:0] _840;
    wire _838;
    wire _839;
    wire [18:0] _841;
    wire [17:0] _836;
    wire [14:0] _827;
    wire [15:0] _828;
    reg [15:0] _831;
    wire [18:0] _833;
    wire _834;
    wire _835;
    wire [18:0] _837;
    wire _842;
    wire _4802;
    wire _4803;
    wire _4808;
    wire _4810;
    wire _302;
    reg g_hoff;
    wire _783;
    wire [16:0] _799;
    wire [18:0] _805;
    wire _806;
    wire _807;
    wire [18:0] _809;
    wire [17:0] _764;
    wire [18:0] _757;
    wire [15:0] _304;
    wire [14:0] _750;
    wire [15:0] _751;
    wire [18:0] _752;
    wire [16:0] _753;
    wire [18:0] _755;
    wire [18:0] _758;
    reg [18:0] _761;
    wire _762;
    wire _763;
    wire [18:0] _765;
    wire _810;
    wire _824;
    wire _745;
    wire _746;
    wire _743;
    wire _747;
    wire _825;
    wire _843;
    wire _845;
    wire _871;
    wire _739;
    wire _740;
    wire _737;
    wire _741;
    wire _734;
    reg _731;
    wire _724;
    wire _723;
    wire _722;
    wire _721;
    wire _720;
    wire _719;
    wire _718;
    wire _717;
    wire [2:0] _306;
    reg _725;
    reg _728;
    wire _732;
    wire _733;
    wire _735;
    wire _742;
    wire _874;
    wire _895;
    wire [1:0] _308;
    wire _903;
    wire _904;
    wire _310;
    wire _900;
    wire _312;
    wire _314;
    wire _897;
    wire _898;
    wire _899;
    wire _901;
    wire _905;
    wire _906;
    wire _911;
    wire [1:0] _4820;
    wire [1:0] _4872;
    wire _1127;
    wire [1:0] _4874;
    wire _4643;
    wire [1:0] _4881;
    wire _710;
    wire [1:0] _4888;
    wire _707;
    wire _708;
    wire [1:0] _4890;
    wire [1:0] _315;
    reg [1:0] g_mode;
    wire _715;
    wire _716;
    wire _896;
    wire _1096;
    wire _1110;
    wire _1119;
    wire _1125;
    wire _1170;
    wire _1173;
    wire _4564;
    wire _4565;
    wire _4892;
    wire _4895;
    wire _316;
    reg _1094;
    wire _1176;
    wire _1175;
    wire _1177;
    wire _1058;
    wire _1059;
    wire _1052;
    wire [2:0] _1046;
    wire _1041;
    wire g_tx_bit_0;
    wire _1042;
    wire _1043;
    wire _1044;
    wire [2:0] _1047;
    wire _1049;
    wire _1050;
    wire _1015;
    wire _1051;
    wire _1053;
    reg _1056;
    wire _1011;
    wire _1012;
    wire _1057;
    wire _1060;
    wire _3606;
    wire _318;
    wire _3607;
    wire _319;
    wire _3628;
    wire _3630;
    wire _4896;
    wire [5:0] _4902;
    reg [5:0] _4905;
    wire [5:0] _320;
    wire _1523;
    wire _2160;
    wire _2161;
    wire _2163;
    wire [7:0] _4173;
    wire [6:0] _4049;
    wire [7:0] _4050;
    wire [6:0] _4047;
    wire [7:0] _4048;
    wire [7:0] _4051;
    wire [7:0] _4910;
    wire [7:0] _4911;
    wire [7:0] _4912;
    wire [7:0] _4913;
    wire [7:0] _4906;
    wire [7:0] _4907;
    wire [7:0] _4908;
    wire [7:0] _4909;
    wire [7:0] _4914;
    wire [7:0] _321;
    reg [7:0] g_byte_0;
    wire [7:0] _4174;
    wire _4175;
    wire [7:0] _4183;
    wire _323;
    wire [7:0] _4184;
    wire _4185;
    wire [2:0] _4922;
    wire [5:0] _325;
    wire [5:0] _1002;
    wire _1003;
    wire _1004;
    wire [9:0] _998;
    wire _1000;
    wire _1001;
    wire _1005;
    wire _1006;
    wire [2:0] _4923;
    wire [2:0] _4924;
    wire [2:0] _4925;
    wire [2:0] _4926;
    wire [2:0] _4916;
    wire [2:0] _4917;
    wire [2:0] _4918;
    wire [2:0] _4919;
    wire [2:0] _4920;
    wire [2:0] _4927;
    wire [2:0] _4929;
    wire [2:0] _326;
    reg [2:0] g_bitpos_0;
    reg _4193;
    wire _328;
    wire [31:0] _330;
    wire [30:0] _4982;
    wire [31:0] _4984;
    wire _4975;
    wire _4976;
    wire [31:0] _4978;
    wire [30:0] _4972;
    wire [31:0] _4974;
    wire [31:0] _4979;
    wire [5:0] _332;
    wire [5:0] _4968;
    wire _4969;
    wire _4970;
    wire [9:0] _4963;
    wire _4965;
    wire _4966;
    wire _334;
    wire _4962;
    wire _4967;
    wire _4971;
    wire [31:0] _4980;
    wire _983;
    wire _997;
    wire [31:0] _4981;
    wire [5:0] _336;
    wire [5:0] _4939;
    wire [5:0] _4940;
    wire [5:0] _4941;
    wire [5:0] _4942;
    wire [5:0] _4933;
    wire [5:0] _4934;
    wire [5:0] _4935;
    wire [5:0] _4936;
    wire [5:0] _4937;
    wire [5:0] _4943;
    wire [5:0] _4944;
    wire [5:0] _4946;
    wire [5:0] _337;
    reg [5:0] g_left_0;
    wire _1037;
    wire _1038;
    wire _3559;
    wire _3558;
    wire _3560;
    wire _3561;
    wire [31:0] _4985;
    wire _982;
    wire [31:0] _4986;
    wire [31:0] _4987;
    wire [31:0] _339;
    wire _4953;
    wire _4954;
    wire [31:0] _4956;
    wire [30:0] _4950;
    wire [31:0] _4952;
    wire [31:0] _4957;
    wire [30:0] _4947;
    wire [31:0] _4949;
    wire [31:0] _4958;
    wire [31:0] _4959;
    wire [31:0] _4960;
    wire [31:0] _4961;
    wire [31:0] _4988;
    wire [31:0] _4989;
    wire [31:0] _4991;
    wire [31:0] _340;
    reg [31:0] g_crc_0;
    wire _3565;
    wire _3566;
    wire _4194;
    wire _4195;
    wire _4992;
    wire _4993;
    wire _4995;
    wire _4997;
    wire _341;
    reg g_last_0;
    wire _694;
    wire _691;
    wire _695;
    wire _4999;
    wire _5000;
    wire _5001;
    wire _5003;
    wire _342;
    reg g_prev_0;
    wire _688;
    wire _5004;
    wire _5005;
    wire _343;
    reg _684;
    wire _680;
    wire _5007;
    wire _5009;
    wire _5011;
    wire _344;
    reg _678;
    wire _674;
    wire _675;
    wire _679;
    wire _681;
    wire _685;
    wire _673;
    wire _689;
    wire _696;
    wire _697;
    wire _698;
    wire [15:0] _5022;
    wire [15:0] _5013;
    wire [15:0] _5014;
    wire [15:0] _5015;
    wire [15:0] _5016;
    wire [15:0] _5017;
    wire [15:0] _5023;
    wire [15:0] _5025;
    wire [15:0] _345;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1032;
    wire _1039;
    wire [2:0] _5042;
    wire [2:0] _5043;
    wire [2:0] _5061;
    wire [2:0] _5063;
    wire [2:0] _346;
    reg [2:0] g_run_0;
    wire _670;
    wire [1:0] _348;
    wire _665;
    wire _666;
    wire _671;
    wire _2154;
    wire _2155;
    wire _2158;
    wire _637;
    wire _638;
    reg _634;
    wire _635;
    wire _627;
    wire _626;
    wire _625;
    wire _624;
    wire _623;
    wire _622;
    wire _621;
    wire _620;
    wire [2:0] _350;
    reg _628;
    reg _631;
    wire _636;
    wire _352;
    wire _639;
    wire _1027;
    wire _595;
    wire _596;
    wire _1024;
    wire _1023;
    wire _1025;
    wire _1028;
    wire _1029;
    wire _1030;
    wire _1021;
    wire _1020;
    wire _1022;
    wire _1031;
    wire _2159;
    wire _2165;
    wire _5064;
    wire _5065;
    wire _5066;
    wire _5070;
    wire _5072;
    wire _5074;
    wire _353;
    reg _4109;
    wire _5076;
    wire _354;
    wire _1016;
    wire _1017;
    wire _1018;
    wire _1019;
    wire _4223;
    wire _4222;
    wire _4224;
    wire _4225;
    wire _4227;
    wire [15:0] _5087;
    wire [15:0] _5089;
    wire [15:0] _355;
    reg [15:0] g_ph_0;
    wire _591;
    wire _520;
    wire _519;
    wire _518;
    wire _517;
    wire _516;
    wire _515;
    wire _514;
    wire [7:0] _357;
    reg [7:0] _512;
    wire _513;
    reg _521;
    reg _524;
    wire _525;
    wire _545;
    wire _546;
    wire _594;
    wire [17:0] _585;
    wire _583;
    wire _584;
    wire [18:0] _586;
    wire [17:0] _581;
    wire [14:0] _572;
    wire [15:0] _573;
    reg [15:0] _576;
    wire [18:0] _578;
    wire _579;
    wire _580;
    wire [18:0] _582;
    wire _587;
    wire _5090;
    wire _5091;
    wire _5096;
    wire _5098;
    wire _358;
    reg g_hoff_0;
    wire _527;
    wire [16:0] _544;
    wire [18:0] _550;
    wire _551;
    wire _552;
    wire [18:0] _554;
    wire [17:0] _505;
    wire [18:0] _498;
    wire [15:0] _360;
    wire [14:0] _491;
    wire [15:0] _492;
    wire [18:0] _493;
    wire [16:0] _494;
    wire [18:0] _496;
    wire [18:0] _499;
    reg [18:0] _502;
    wire _503;
    wire _504;
    wire [18:0] _506;
    wire _555;
    wire _569;
    wire _486;
    wire _487;
    wire _484;
    wire _488;
    wire _570;
    wire _588;
    wire _590;
    wire _616;
    wire [1:0] _362;
    wire _480;
    wire _481;
    wire _482;
    wire _475;
    reg _472;
    wire _465;
    wire _464;
    wire _463;
    wire _462;
    wire _461;
    wire _460;
    wire _459;
    wire _458;
    wire [2:0] _364;
    reg _466;
    reg _469;
    wire _473;
    wire _474;
    wire _476;
    wire _483;
    wire _619;
    wire _366;
    wire _640;
    wire _453;
    wire _454;
    wire _641;
    wire [1:0] _5160;
    wire _1014;
    wire [1:0] _5162;
    wire _4931;
    wire [1:0] _5169;
    wire _448;
    wire [1:0] _5176;
    wire _445;
    wire _446;
    wire [1:0] _5178;
    wire [1:0] _367;
    reg [1:0] g_mode_0;
    wire _478;
    wire _2202;
    wire _4322;
    wire _5184;
    wire _4318;
    wire [2:0] _3196;
    wire [2:0] _3195;
    wire [2:0] _3194;
    wire [2:0] _3193;
    reg [2:0] _3197;
    wire [111:0] _1620;
    wire _3189;
    wire [111:0] _1614;
    wire _3188;
    wire _3187;
    wire _3186;
    reg _3190;
    wire _5179;
    wire _5180;
    wire [2:0] _5182;
    wire [2:0] _368;
    wire _4316;
    wire _4319;
    wire _4320;
    wire _5186;
    wire _369;
    reg _4104;
    wire _371;
    wire _4100;
    wire _373;
    wire _4101;
    wire _4105;
    wire _4106;
    wire _4111;
    wire _4116;
    wire f_pkt_tx_req0;
    wire _4323;
    wire _4098;
    wire _2311;
    wire _2315;
    wire _4097;
    wire _4099;
    wire f_pkt_g0;
    wire _5187;
    wire _5189;
    wire _5191;
    wire _375;
    wire f_spec_we;
    wire _5193;
    wire _376;
    reg _2307;
    wire f_rmw_go;
    wire [11:0] _4495;
    wire [7:0] _5194;
    wire _2313;
    wire _378;
    wire _2312;
    wire f_store_we;
    wire [7:0] _5195;
    wire [7:0] _5197;
    wire _2309;
    wire f_fetch_rd;
    wire [7:0] _5200;
    wire [127:0] _5286;
    reg [127:0] _5293;
    wire [127:0] _379;
    wire _1280;
    wire _1281;
    wire [127:0] _1282;
    wire [511:0] _1295;
    wire [111:0] _1657;
    wire [15:0] _1658;
    wire [16:0] _1659;
    wire [16:0] _1701;
    reg [16:0] _1704;
    wire gnd;
    wire [16:0] _1656;
    wire _1705;
    wire _1706;
    wire _1710;
    wire _1719;
    wire [15:0] _5321;
    wire _5317;
    wire _5318;
    wire _5319;
    wire [15:0] _5322;
    wire _5301;
    wire _5302;
    wire [15:0] _5324;
    wire [15:0] _5326;
    wire [15:0] _380;
    reg [15:0] _1274;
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
    wire [8:0] _381;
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
    wire [15:0] _382;
    reg [15:0] _1271;
    wire [1:0] _1652;
    reg [15:0] _1653;
    wire _1655;
    wire _1723;
    reg [7:0] _1256;
    wire [7:0] f_chg_now;
    wire _5345;
    wire [7:0] _5347;
    wire _5344;
    wire [7:0] _5348;
    wire [7:0] _5350;
    wire [7:0] _383;
    reg [7:0] _1253;
    wire [7:0] f_changed_all;
    wire [7:0] _1646;
    wire _1648;
    wire _1649;
    wire [7:0] f_chgmask1;
    wire _1645;
    wire _1650;
    wire [7:0] _1639;
    wire [7:0] _1637;
    wire vdd;
    wire _385;
    wire _387;
    wire [7:0] _389;
    reg [7:0] _457;
    reg [7:0] _1240;
    wire [7:0] _1638;
    wire [7:0] _1640;
    wire _1642;
    wire [111:0] _1608;
    wire f_valid1;
    wire _1643;
    wire _1651;
    wire _1724;
    wire _1729;
    wire _1768;
    wire _1769;
    wire _1773;
    wire f_fire1;
    wire [1:0] _2059;
    wire [1:0] f_winner;
    reg [2:0] _5298;
    wire [2:0] _5300;
    wire _5351;
    wire _1219;
    wire f_in_fetch;
    wire _1220;
    wire _2054;
    wire _5352;
    wire [15:0] _5361;
    wire [15:0] _5363;
    wire [15:0] _390;
    reg [15:0] _1268;
    wire [1:0] _2398;
    reg [15:0] _2399;
    wire [15:0] _2397;
    wire _2400;
    wire [63:0] _1603;
    wire _2395;
    wire _2393;
    wire _2394;
    wire _2396;
    wire _2401;
    wire _2406;
    wire _2414;
    wire f_viol_now;
    wire [2:0] _5369;
    wire [2:0] _5372;
    wire _5365;
    wire [2:0] _5373;
    wire _5364;
    wire [2:0] _5376;
    wire [2:0] _5378;
    wire [2:0] _391;
    reg [2:0] f_beat;
    wire _5381;
    wire [127:0] _5382;
    wire _5379;
    wire [127:0] _5383;
    wire [127:0] _392;
    reg [127:0] _1225;
    wire [511:0] _1235;
    wire [111:0] _1236;
    wire f_valid0;
    wire _1247;
    wire _1264;
    wire _1507;
    wire _1545;
    wire _1592;
    wire f_in_eval;
    wire _1593;
    wire _1602;
    wire f_fire0;
    wire _1775;
    wire _1914;
    wire _2053;
    wire [1:0] _5402;
    wire _5387;
    wire [1:0] _5389;
    wire _5385;
    wire [1:0] _5403;
    wire _5384;
    wire [1:0] _5406;
    wire _394;
    wire [1:0] _5408;
    wire [1:0] _5410;
    wire [1:0] _395;
    reg [1:0] _1212;
    wire _2206;
    wire _397;
    wire _3303;
    wire _3305;
    wire _5412;
    wire _5422;
    wire _398;
    reg f_sweeping;
    wire _5435;
    wire _399;
    reg f_image_valid;
    wire _401;
    wire _2283;
    wire _2284;
    wire [7:0] _5459;
    wire [7:0] _402;
    reg [7:0] f_pout;
    wire _3228;
    wire [23:0] _404;
    wire [2:0] _3224;
    reg _3235;
    wire [7:0] _3299;
    wire [7:0] _5461;
    assign _416 = { _412,
                    _415 };
    assign _421 = 8'b00000000;
    assign _443 = _419 ? _442 : _422;
    assign _3 = _443;
    always @(posedge _387) begin
        if (_385)
            _422 <= _421;
        else
            _422 <= _3;
    end
    assign _658 = 3'b000;
    assign _699 = 3'b001;
    assign _700 = _698 ? _699 : _663;
    assign _661 = 3'b100;
    assign _660 = 3'b010;
    assign _662 = f_lane0_out ? _661 : _660;
    assign _663 = _656 ? _662 : _659;
    assign _701 = _641 ? _700 : _663;
    assign _703 = _448 ? _658 : _701;
    assign _705 = _446 ? _658 : _703;
    assign _6 = _705;
    always @(posedge _387) begin
        if (_385)
            _659 <= _658;
        else
            _659 <= _6;
    end
    assign _980 = { _486,
                    _973,
                    _976,
                    _979,
                    gnd,
                    _659 };
    assign _955 = _953 ? _699 : _918;
    assign _917 = f_lane1_out ? _661 : _660;
    assign _918 = _911 ? _917 : _914;
    assign _956 = _896 ? _955 : _918;
    assign _958 = _710 ? _658 : _956;
    assign _960 = _708 ? _658 : _958;
    assign _7 = _960;
    always @(posedge _387) begin
        if (_385)
            _914 <= _658;
        else
            _914 <= _7;
    end
    assign _970 = { _745,
                    _963,
                    _966,
                    _969,
                    gnd,
                    _914 };
    assign _981 = { _970,
                    _980 };
    assign _1087 = 8'b00000001;
    assign _1088 = _1082 + _1087;
    assign _1083 = 8'b11111111;
    assign _1084 = _1082 == _1083;
    assign _1085 = ~ _1084;
    assign _1076 = ~ _1012;
    assign _1073 = _1047 == _658;
    assign _1074 = ~ _1073;
    assign _1070 = _453 | _486;
    assign _1067 = ~ _1014;
    assign _1068 = _446 & _1067;
    assign _1069 = _1068 & _371;
    assign _1071 = _1069 & _1070;
    assign _1075 = _1071 & _1074;
    assign _1077 = _1075 & _1076;
    assign _1066 = _1060 & _1065;
    assign _1078 = _1066 | _1077;
    assign _1079 = _1078 | _37;
    assign _1086 = _1079 & _1085;
    assign _1089 = _1086 ? _1088 : _1082;
    assign _1091 = _14 ? _421 : _1089;
    assign _9 = _1091;
    always @(posedge _387) begin
        if (_385)
            _1082 <= _421;
        else
            _1082 <= _9;
    end
    assign _1203 = _1197 + _1087;
    assign _1199 = _1197 == _1083;
    assign _1200 = ~ _1199;
    assign _1191 = ~ _1125;
    assign _1188 = _1160 == _658;
    assign _1189 = ~ _1188;
    assign _1185 = _715 | _745;
    assign _1182 = ~ _1127;
    assign _1183 = _708 & _1182;
    assign _1184 = _1183 & _314;
    assign _1186 = _1184 & _1185;
    assign _1190 = _1186 & _1189;
    assign _1192 = _1190 & _1191;
    assign _1065 = _318 ? _1064 : _1062;
    assign _1180 = _1177 & _1065;
    assign _1181 = _1179 | _1180;
    assign _1193 = _1181 | _1192;
    assign _1194 = _1193 | _36;
    assign _1201 = _1194 & _1200;
    assign _1204 = _1201 ? _1203 : _1197;
    assign _1206 = _14 ? _421 : _1204;
    assign _10 = _1206;
    always @(posedge _387) begin
        if (_385)
            _1197 <= _421;
        else
            _1197 <= _10;
    end
    assign _2094 = _2088 + _1087;
    assign _2090 = _2088 == _1083;
    assign _2091 = ~ _2090;
    assign _2084 = _2081 & _1062;
    assign _2085 = _2083 | _2084;
    assign _2092 = _2085 & _2091;
    assign _2095 = _2092 ? _2094 : _2088;
    assign _2097 = _14 ? _421 : _2095;
    assign _11 = _2097;
    always @(posedge _387) begin
        if (_385)
            _2088 <= _421;
        else
            _2088 <= _11;
    end
    assign _2109 = _2103 + _1087;
    assign _2105 = _2103 == _1083;
    assign _2106 = ~ _2105;
    assign _2107 = _2100 & _2106;
    assign _2110 = _2107 ? _2109 : _2103;
    assign _2112 = _14 ? _421 : _2110;
    assign _12 = _2112;
    always @(posedge _387) begin
        if (_385)
            _2103 <= _421;
        else
            _2103 <= _12;
    end
    assign _2136 = _2130 + _1087;
    assign _2132 = _2130 == _1083;
    assign _2133 = ~ _2132;
    assign _2134 = _2127 & _2133;
    assign _2137 = _2134 ? _2136 : _2130;
    assign _14 = host_drop_clear;
    assign _2139 = _14 ? _421 : _2137;
    assign _15 = _2139;
    always @(posedge _387) begin
        if (_385)
            _2130 <= _421;
        else
            _2130 <= _15;
    end
    assign _2140 = { _2130,
                     _2103,
                     _2088,
                     _1197,
                     _1082 };
    assign _2189 = 1'b0;
    assign _2191 = 1'b1;
    assign _2153 = _2054 & _2152;
    assign _2187 = _2153 & _2186;
    assign _2192 = _2187 ? _2191 : _2190;
    assign _2194 = _29 ? _2189 : _2192;
    assign _17 = _2194;
    always @(posedge _387) begin
        if (_385)
            _2190 <= _2189;
        else
            _2190 <= _17;
    end
    assign _2203 = { _2201,
                     _2202 };
    assign _2276 = _2272 ? _2264 : _2275;
    assign _2278 = _29 ? _658 : _2276;
    assign _22 = _2278;
    always @(posedge _387) begin
        if (_385)
            _2275 <= _658;
        else
            _2275 <= _22;
    end
    assign _2271 = ~ _2270;
    assign _2261 = _2208 ? _699 : _660;
    assign _2257 = 3'b011;
    assign _2258 = _2224 ? _2257 : _661;
    assign _2262 = _2219 ? _2261 : _2258;
    assign _2253 = 3'b101;
    assign _2252 = 3'b110;
    assign _2254 = _2238 ? _2253 : _2252;
    assign _2251 = 3'b111;
    assign _2255 = _2240 ? _2254 : _2251;
    assign _2263 = _2234 ? _2262 : _2255;
    assign _2239 = _213 & _318;
    assign _2235 = _378 | _54;
    assign _2236 = _2235 | _27;
    assign _2237 = _2236 | _186;
    assign _2238 = f_sweeping & _2237;
    assign _2240 = _2238 | _2239;
    assign _2248 = _2240 | _2247;
    assign _2230 = f_image_valid & _2229;
    assign _2231 = ~ _2230;
    assign _2232 = _401 & _2231;
    assign _2222 = _25[1:1];
    assign _2223 = _2222 & _2201;
    assign _25 = host_lane_we;
    assign _2220 = _25[0:0];
    assign _2221 = _2220 & _2202;
    assign _2224 = _2221 | _2223;
    assign _2233 = _2224 | _2232;
    assign _2216 = _2116 | _2215;
    assign _2212 = _54 & _2206;
    assign _2217 = _2212 & _2216;
    assign _2210 = ~ _2206;
    assign _27 = host_cov_re;
    assign _2209 = _54 | _27;
    assign _2211 = _2209 & _2210;
    assign _2218 = _2211 | _2217;
    assign _2207 = ~ _2206;
    assign _2204 = _378 | _375;
    assign _2208 = _2204 & _2207;
    assign _2219 = _2208 | _2218;
    assign _2234 = _2219 | _2233;
    assign _2249 = _2234 | _2248;
    assign _2264 = _2249 ? _2263 : _658;
    assign _2266 = _2264 == _658;
    assign _2267 = ~ _2266;
    assign _2272 = _2267 & _2271;
    assign _2280 = _2272 ? _2191 : _2270;
    assign _29 = host_err_clear;
    assign _2282 = _29 ? _2189 : _2280;
    assign _30 = _2282;
    always @(posedge _387) begin
        if (_385)
            _2270 <= _2189;
        else
            _2270 <= _30;
    end
    assign _2125 = _2121 == _2124;
    assign _2126 = ~ _2125;
    assign _2117 = _2113 & _2116;
    assign _2127 = _2117 & _2126;
    assign _2289 = _2127 ? _2191 : _2287;
    assign _2291 = _2284 ? _2189 : _2289;
    assign _32 = _2291;
    always @(posedge _387) begin
        if (_385)
            _2287 <= _2189;
        else
            _2287 <= _32;
    end
    assign _2100 = _85 & _2099;
    assign _2296 = _2100 ? _2191 : _2294;
    assign _2298 = _2284 ? _2189 : _2296;
    assign _34 = _2298;
    always @(posedge _387) begin
        if (_385)
            _2294 <= _2189;
        else
            _2294 <= _34;
    end
    assign _2337 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2337;
    assign _36 = f_pkt_drop1;
    assign _2361 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2361;
    assign _37 = f_pkt_drop0;
    assign _2368 = _37 | _36;
    assign _2366 = _319 & _1064;
    assign _2082 = ~ _2081;
    assign _2075 = _1209 & f_eng_push;
    assign _2083 = _2075 & _2082;
    assign _1178 = ~ _1177;
    assign _1174 = _1094 & _1173;
    assign _1179 = _1174 & _1178;
    assign _2363 = _1179 | _2083;
    assign _38 = _2363;
    assign _2364 = f_rx_push & _1062;
    assign _2365 = _2364 | _38;
    assign _2367 = _2365 | _2366;
    assign _2369 = _2367 | _2368;
    assign _2374 = _2369 ? _2191 : _2372;
    assign _2376 = _2284 ? _2189 : _2374;
    assign _39 = _2376;
    always @(posedge _387) begin
        if (_385)
            _2372 <= _2189;
        else
            _2372 <= _39;
    end
    assign _2380 = _1603[61:61];
    assign _2381 = _1220 & _2380;
    assign _2386 = _2381 ? _2191 : _2384;
    assign _43 = host_irq_ack;
    assign _2388 = _43 ? _2189 : _2386;
    assign _2390 = _2284 ? _2189 : _2388;
    assign _44 = _2390;
    always @(posedge _387) begin
        if (_385)
            _2384 <= _2189;
        else
            _2384 <= _44;
    end
    assign _2419 = f_policy == _2418;
    assign _2421 = _2419 ? _2191 : _2379;
    assign _2417 = f_policy == _3146;
    assign _2423 = _2417 ? _2191 : _2421;
    assign _2424 = f_viol_now ? _2423 : _2379;
    assign _2425 = _2053 ? _2379 : _2424;
    assign _2392 = _1212 == _2503;
    assign _2426 = _2392 ? _2425 : _2379;
    assign _2428 = _2284 ? _2189 : _2426;
    assign _45 = _2428;
    always @(posedge _387) begin
        if (_385)
            _2379 <= _2189;
        else
            _2379 <= _45;
    end
    assign _2443 = ~ _2442;
    assign _47 = host_tx_wm;
    assign _2436 = { gnd,
                     _47 };
    assign _2437 = _2436 < _320;
    assign _2438 = ~ _2437;
    assign _49 = host_tx_wm_en;
    assign _2439 = _49 & _2438;
    assign _2431 = 5'b00001;
    assign _2429 = 5'b00000;
    assign _51 = host_rx_wm;
    assign _2430 = _51 == _2429;
    assign _2432 = _2430 ? _2431 : _51;
    assign _2433 = { gnd,
                     _2432 };
    assign _2434 = _145 < _2433;
    assign _2435 = ~ _2434;
    assign _2440 = _2435 | _2439;
    assign _2444 = _2440 | _2443;
    assign _2445 = _2444 | _2379;
    assign _2446 = _2445 | _2384;
    assign _2548 = ~ f_host_cov_we;
    assign _2547 = ~ _2215;
    assign _2549 = _2547 & _2548;
    assign _2546 = 32'b00000000000000000000000000000000;
    assign _2540 = ~ f_sweeping;
    assign _2538 = ~ _2116;
    assign _2536 = ~ _2215;
    assign _54 = host_cov_we;
    assign _2535 = _54 & _2206;
    assign _2537 = _2535 & _2536;
    assign _2539 = _2537 & _2538;
    assign f_host_cov_we = _2539 & _2540;
    assign _2542 = _2215 | f_host_cov_we;
    assign _2529 = _71[11:0];
    assign _2526 = _2519 < _2516;
    assign _2527 = _2501 & _2526;
    assign _2528 = _2527 ? _2516 : _2519;
    assign _2530 = _2528 < _2529;
    assign _2531 = _2530 ? _2529 : _2528;
    assign _2532 = _2512 ? _2528 : _2531;
    assign _2518 = 12'b000000000000;
    assign _2479 = 12'b111111111111;
    assign _2476 = _2474[11:0];
    assign _2473 = 13'b0000000000000;
    assign _2470 = 10'b0000000000;
    assign _2471 = { _2470,
                     _2467 };
    assign _2472 = _2463 - _2471;
    always @* begin
        case (f_winner)
        0:
            _2447 <= _1559;
        1:
            _2447 <= _1738;
        2:
            _2447 <= _1877;
        default:
            _2447 <= _2016;
        endcase
    end
    assign _55 = _2447;
    always @(posedge _387) begin
        if (_385)
            _2467 <= _658;
        else
            _2467 <= _55;
    end
    assign _2468 = { _2470,
                     _2467 };
    assign _2453 = 13'b1111111111111;
    assign _2452 = _2450[12:0];
    assign _2448 = 16'b0001111111111111;
    assign _2451 = _2448 < _2450;
    assign _2454 = _2451 ? _2453 : _2452;
    assign _56 = _2454;
    always @(posedge _387) begin
        if (_385)
            _2463 <= _2473;
        else
            _2463 <= _56;
    end
    assign _2469 = _2463 < _2468;
    assign _2474 = _2469 ? _2473 : _2472;
    assign _2460 = 13'b0111111111111;
    assign _2475 = _2460 < _2474;
    assign _2478 = _2475 ? _2479 : _2476;
    assign _2455 = 16'b1111111111111111;
    assign _2456 = _2450 == _2455;
    assign _57 = _2456;
    always @(posedge _387) begin
        if (_385)
            _2459 <= _2189;
        else
            _2459 <= _57;
    end
    assign _2480 = _2459 ? _2479 : _2478;
    assign _58 = _2480;
    always @(posedge _387) begin
        if (_385)
            _2519 <= _2518;
        else
            _2519 <= _58;
    end
    assign _2483 = _2450[11:0];
    always @* begin
        case (f_winner)
        0:
            _2449 <= _1265;
        1:
            _2449 <= _1652;
        2:
            _2449 <= _1791;
        default:
            _2449 <= _1930;
        endcase
    end
    always @* begin
        case (_2449)
        0:
            _2450 <= _1268;
        1:
            _2450 <= _1271;
        2:
            _2450 <= _1274;
        default:
            _2450 <= _1274;
        endcase
    end
    assign _2481 = 16'b0000111111111111;
    assign _2482 = _2481 < _2450;
    assign _2485 = _2482 ? _2479 : _2483;
    assign _59 = _2485;
    always @(posedge _387) begin
        if (_385)
            _2516 <= _2518;
        else
            _2516 <= _59;
    end
    assign _2520 = _2516 < _2519;
    assign _2521 = _2501 & _2520;
    assign _2522 = _2521 ? _2516 : _2519;
    assign _2513 = _71[23:12];
    assign _2523 = _2513 < _2522;
    assign _2524 = _2523 ? _2513 : _2522;
    assign _2512 = _2496 == _421;
    assign _2525 = _2512 ? _2522 : _2524;
    assign _2508 = _2506[7:0];
    assign _2503 = 2'b10;
    assign _2502 = 2'b01;
    assign _2487 = _2121 == _2124;
    assign _2486 = _2113 & _2116;
    assign _2488 = _2486 & _2487;
    assign _60 = _2488;
    always @(posedge _387) begin
        if (_385)
            _2501 <= _2189;
        else
            _2501 <= _60;
    end
    assign _2504 = _2501 ? _2503 : _2502;
    assign _2498 = 7'b0000000;
    assign _2505 = { _2498,
                     _2504 };
    assign _2496 = _71[31:24];
    assign _2497 = { gnd,
                     _2496 };
    assign _2506 = _2497 + _2505;
    assign _2507 = _2506[8:8];
    assign _2510 = _2507 ? _1083 : _2508;
    assign _2533 = { _2510,
                     _2525,
                     _2532 };
    assign _62 = host_cov_wdata;
    assign _2534 = _2215 ? _2533 : _62;
    always @(posedge _387) begin
        if (_2542)
            _2543[_2495] <= _2534;
    end
    assign _63 = _2124;
    always @(posedge _387) begin
        if (_385)
            _2494 <= _421;
        else
            _2494 <= _63;
    end
    assign _2121 = { _2120,
                     f_winner };
    assign _64 = _2121;
    always @(posedge _387) begin
        if (_385)
            _2124 <= _421;
        else
            _2124 <= _64;
    end
    assign _66 = host_cov_addr;
    assign _2491 = _2116 ? _2124 : _66;
    assign _2489 = ~ _2116;
    assign _68 = host_cover_en;
    assign _2113 = _2053 & _68;
    assign _2490 = _2113 & _2489;
    assign _69 = _2490;
    always @(posedge _387) begin
        if (_385)
            _2116 <= _2189;
        else
            _2116 <= _69;
    end
    assign _70 = _2116;
    always @(posedge _387) begin
        if (_385)
            _2215 <= _2189;
        else
            _2215 <= _70;
    end
    assign _2495 = _2215 ? _2494 : _2491;
    assign _2544 = _2543[_2495];
    always @(posedge _387) begin
        if (_2549)
            _2550 <= _2544;
    end
    assign _71 = _2550;
    assign _2551 = ~ f_sweeping;
    assign _2552 = _2206 & _2551;
    assign _2554 = _2552 ? _71 : _2546;
    assign _2928 = _2559 == _2251;
    assign _2929 = _2556 & _2928;
    assign _2926 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _387) begin
        if (_385)
            _2930 <= _2926;
        else
            if (_2929)
                _2930 <= _84;
    end
    assign _2922 = _2559 == _2252;
    assign _2923 = _2556 & _2922;
    always @(posedge _387) begin
        if (_385)
            _2924 <= _2926;
        else
            if (_2923)
                _2924 <= _84;
    end
    assign _2916 = _2559 == _2253;
    assign _2917 = _2556 & _2916;
    always @(posedge _387) begin
        if (_385)
            _2918 <= _2926;
        else
            if (_2917)
                _2918 <= _84;
    end
    assign _2910 = _2559 == _661;
    assign _2911 = _2556 & _2910;
    always @(posedge _387) begin
        if (_385)
            _2912 <= _2926;
        else
            if (_2911)
                _2912 <= _84;
    end
    assign _2904 = _2559 == _2257;
    assign _2905 = _2556 & _2904;
    always @(posedge _387) begin
        if (_385)
            _2906 <= _2926;
        else
            if (_2905)
                _2906 <= _84;
    end
    assign _2898 = _2559 == _660;
    assign _2899 = _2556 & _2898;
    always @(posedge _387) begin
        if (_385)
            _2900 <= _2926;
        else
            if (_2899)
                _2900 <= _84;
    end
    assign _2892 = _2559 == _699;
    assign _2893 = _2556 & _2892;
    always @(posedge _387) begin
        if (_385)
            _2894 <= _2926;
        else
            if (_2893)
                _2894 <= _84;
    end
    assign _2561 = _2559 + _699;
    assign _2562 = _2556 ? _2561 : _2559;
    assign _74 = _2562;
    always @(posedge _387) begin
        if (_385)
            _2559 <= _658;
        else
            _2559 <= _74;
    end
    assign _2886 = _2559 == _658;
    assign _2887 = _2556 & _2886;
    assign _2853 = _2744 - _2849;
    assign _2570 = 29'b11111111111111111111111111111;
    assign _2569 = 29'b00000000000000000000000000000;
    assign _2572 = 29'b00000000000000000000000000001;
    assign _2573 = ts_hi_m1 + _2572;
    assign _2566 = ts_reg[2:0];
    assign _2568 = _2566 == _2251;
    assign _2574 = _2568 ? _2573 : ts_hi_m1;
    assign _75 = _2574;
    always @(posedge _387) begin
        if (_385)
            ts_hi_m1 <= _2570;
        else
            ts_hi_m1 <= _75;
    end
    assign _2851 = ts_reg[31:3];
    assign _2592 = _2579 + _699;
    assign _2588 = _2579 == _2251;
    assign _2589 = ~ _2588;
    assign _2586 = _1596[0:0];
    assign _2590 = _2586 & _2589;
    assign _2593 = _2590 ? _2592 : _2579;
    assign _2583 = _1596[0:0];
    assign _2584 = ~ _2583;
    assign _2581 = _1253[0:0];
    assign _2580 = f_chg_now[0:0];
    assign _2582 = _2580 & _2581;
    assign _2585 = _2582 & _2584;
    assign _2595 = _2585 ? _699 : _2593;
    assign _2576 = _1212 == _2502;
    assign _2596 = _2576 ? _2595 : _2579;
    assign _76 = _2596;
    always @(posedge _387) begin
        if (_385)
            _2579 <= _658;
        else
            _2579 <= _76;
    end
    assign _2842 = _1596[0:0];
    assign _2844 = _2842 ? _2579 : _658;
    assign _2613 = _2600 + _699;
    assign _2609 = _2600 == _2251;
    assign _2610 = ~ _2609;
    assign _2607 = _1596[1:1];
    assign _2611 = _2607 & _2610;
    assign _2614 = _2611 ? _2613 : _2600;
    assign _2604 = _1596[1:1];
    assign _2605 = ~ _2604;
    assign _2602 = _1253[1:1];
    assign _2601 = f_chg_now[1:1];
    assign _2603 = _2601 & _2602;
    assign _2606 = _2603 & _2605;
    assign _2616 = _2606 ? _699 : _2614;
    assign _2597 = _1212 == _2502;
    assign _2617 = _2597 ? _2616 : _2600;
    assign _77 = _2617;
    always @(posedge _387) begin
        if (_385)
            _2600 <= _658;
        else
            _2600 <= _77;
    end
    assign _2839 = _1596[1:1];
    assign _2841 = _2839 ? _2600 : _658;
    assign _2845 = _2801 ? _2844 : _2841;
    assign _2634 = _2621 + _699;
    assign _2630 = _2621 == _2251;
    assign _2631 = ~ _2630;
    assign _2628 = _1596[2:2];
    assign _2632 = _2628 & _2631;
    assign _2635 = _2632 ? _2634 : _2621;
    assign _2625 = _1596[2:2];
    assign _2626 = ~ _2625;
    assign _2623 = _1253[2:2];
    assign _2622 = f_chg_now[2:2];
    assign _2624 = _2622 & _2623;
    assign _2627 = _2624 & _2626;
    assign _2637 = _2627 ? _699 : _2635;
    assign _2618 = _1212 == _2502;
    assign _2638 = _2618 ? _2637 : _2621;
    assign _78 = _2638;
    always @(posedge _387) begin
        if (_385)
            _2621 <= _658;
        else
            _2621 <= _78;
    end
    assign _2835 = _1596[2:2];
    assign _2837 = _2835 ? _2621 : _658;
    assign _2655 = _2642 + _699;
    assign _2651 = _2642 == _2251;
    assign _2652 = ~ _2651;
    assign _2649 = _1596[3:3];
    assign _2653 = _2649 & _2652;
    assign _2656 = _2653 ? _2655 : _2642;
    assign _2646 = _1596[3:3];
    assign _2647 = ~ _2646;
    assign _2644 = _1253[3:3];
    assign _2643 = f_chg_now[3:3];
    assign _2645 = _2643 & _2644;
    assign _2648 = _2645 & _2647;
    assign _2658 = _2648 ? _699 : _2656;
    assign _2639 = _1212 == _2502;
    assign _2659 = _2639 ? _2658 : _2642;
    assign _79 = _2659;
    always @(posedge _387) begin
        if (_385)
            _2642 <= _658;
        else
            _2642 <= _79;
    end
    assign _2832 = _1596[3:3];
    assign _2834 = _2832 ? _2642 : _658;
    assign _2838 = _2804 ? _2837 : _2834;
    assign _2846 = _2803 ? _2845 : _2838;
    assign _2676 = _2663 + _699;
    assign _2672 = _2663 == _2251;
    assign _2673 = ~ _2672;
    assign _2670 = _1596[4:4];
    assign _2674 = _2670 & _2673;
    assign _2677 = _2674 ? _2676 : _2663;
    assign _2667 = _1596[4:4];
    assign _2668 = ~ _2667;
    assign _2665 = _1253[4:4];
    assign _2664 = f_chg_now[4:4];
    assign _2666 = _2664 & _2665;
    assign _2669 = _2666 & _2668;
    assign _2679 = _2669 ? _699 : _2677;
    assign _2660 = _1212 == _2502;
    assign _2680 = _2660 ? _2679 : _2663;
    assign _80 = _2680;
    always @(posedge _387) begin
        if (_385)
            _2663 <= _658;
        else
            _2663 <= _80;
    end
    assign _2827 = _1596[4:4];
    assign _2829 = _2827 ? _2663 : _658;
    assign _2697 = _2684 + _699;
    assign _2693 = _2684 == _2251;
    assign _2694 = ~ _2693;
    assign _2691 = _1596[5:5];
    assign _2695 = _2691 & _2694;
    assign _2698 = _2695 ? _2697 : _2684;
    assign _2688 = _1596[5:5];
    assign _2689 = ~ _2688;
    assign _2686 = _1253[5:5];
    assign _2685 = f_chg_now[5:5];
    assign _2687 = _2685 & _2686;
    assign _2690 = _2687 & _2689;
    assign _2700 = _2690 ? _699 : _2698;
    assign _2681 = _1212 == _2502;
    assign _2701 = _2681 ? _2700 : _2684;
    assign _81 = _2701;
    always @(posedge _387) begin
        if (_385)
            _2684 <= _658;
        else
            _2684 <= _81;
    end
    assign _2824 = _1596[5:5];
    assign _2826 = _2824 ? _2684 : _658;
    assign _2830 = _2808 ? _2829 : _2826;
    assign _2718 = _2705 + _699;
    assign _2714 = _2705 == _2251;
    assign _2715 = ~ _2714;
    assign _2712 = _1596[6:6];
    assign _2716 = _2712 & _2715;
    assign _2719 = _2716 ? _2718 : _2705;
    assign _2709 = _1596[6:6];
    assign _2710 = ~ _2709;
    assign _2707 = _1253[6:6];
    assign _2706 = f_chg_now[6:6];
    assign _2708 = _2706 & _2707;
    assign _2711 = _2708 & _2710;
    assign _2721 = _2711 ? _699 : _2719;
    assign _2702 = _1212 == _2502;
    assign _2722 = _2702 ? _2721 : _2705;
    assign _82 = _2722;
    always @(posedge _387) begin
        if (_385)
            _2705 <= _658;
        else
            _2705 <= _82;
    end
    assign _2820 = _1596[6:6];
    assign _2822 = _2820 ? _2705 : _658;
    assign _2739 = _2726 + _699;
    assign _2735 = _2726 == _2251;
    assign _2736 = ~ _2735;
    assign _2733 = _1596[7:7];
    assign _2737 = _2733 & _2736;
    assign _2740 = _2737 ? _2739 : _2726;
    assign _2730 = _1596[7:7];
    assign _2731 = ~ _2730;
    assign _2728 = _1253[7:7];
    assign _2727 = f_chg_now[7:7];
    assign _2729 = _2727 & _2728;
    assign _2732 = _2729 & _2731;
    assign _2742 = _2732 ? _699 : _2740;
    assign _2723 = _1212 == _2502;
    assign _2743 = _2723 ? _2742 : _2726;
    assign _83 = _2743;
    always @(posedge _387) begin
        if (_385)
            _2726 <= _658;
        else
            _2726 <= _83;
    end
    assign _2817 = _1596[7:7];
    assign _2819 = _2817 ? _2726 : _658;
    assign _2823 = _2811 ? _2822 : _2819;
    assign _2831 = _2810 ? _2830 : _2823;
    assign _2847 = _2807 ? _2846 : _2831;
    assign _2812 = _1626[7:7];
    assign _2811 = _1626[6:6];
    assign _2813 = _2811 | _2812;
    assign _2809 = _1626[5:5];
    assign _2808 = _1626[4:4];
    assign _2810 = _2808 | _2809;
    assign _2814 = _2810 | _2813;
    assign _2805 = _1626[3:3];
    assign _2804 = _1626[2:2];
    assign _2806 = _2804 | _2805;
    assign _2802 = _1626[1:1];
    assign _2801 = _1626[0:0];
    assign _2803 = _2801 | _2802;
    assign _2807 = _2803 | _2806;
    assign _2815 = _2807 | _2814;
    assign _2848 = _2815 ? _2847 : _658;
    assign _2790 = f_watch[0:0];
    assign _2789 = _1253[0:0];
    assign _2791 = _2789 & _2790;
    assign _2793 = _2791 ? _1467 : _658;
    assign _2785 = f_watch[1:1];
    assign _2784 = _1253[1:1];
    assign _2786 = _2784 & _2785;
    assign _2788 = _2786 ? _1446 : _658;
    assign _2794 = _2788 < _2793;
    assign _2795 = _2794 ? _2793 : _2788;
    assign _2778 = f_watch[2:2];
    assign _2777 = _1253[2:2];
    assign _2779 = _2777 & _2778;
    assign _2781 = _2779 ? _1423 : _658;
    assign _2773 = f_watch[3:3];
    assign _2772 = _1253[3:3];
    assign _2774 = _2772 & _2773;
    assign _2776 = _2774 ? _1402 : _658;
    assign _2782 = _2776 < _2781;
    assign _2783 = _2782 ? _2781 : _2776;
    assign _2796 = _2783 < _2795;
    assign _2797 = _2796 ? _2795 : _2783;
    assign _2764 = f_watch[4:4];
    assign _2763 = _1253[4:4];
    assign _2765 = _2763 & _2764;
    assign _2767 = _2765 ? _1377 : _658;
    assign _2759 = f_watch[5:5];
    assign _2758 = _1253[5:5];
    assign _2760 = _2758 & _2759;
    assign _2762 = _2760 ? _1356 : _658;
    assign _2768 = _2762 < _2767;
    assign _2769 = _2768 ? _2767 : _2762;
    assign _2752 = f_watch[6:6];
    assign _2751 = _1253[6:6];
    assign _2753 = _2751 & _2752;
    assign _2755 = _2753 ? _1333 : _658;
    assign _2747 = f_watch[7:7];
    assign _2746 = _1253[7:7];
    assign _2748 = _2746 & _2747;
    assign _2750 = _2748 ? _1312 : _658;
    assign _2756 = _2750 < _2755;
    assign _2757 = _2756 ? _2755 : _2750;
    assign _2770 = _2757 < _2769;
    assign _2771 = _2770 ? _2769 : _2757;
    assign _2798 = _2771 < _2797;
    assign _2799 = _2798 ? _2797 : _2771;
    assign _2800 = f_unexp_now ? _2799 : _658;
    assign _2849 = f_amb_now ? _2848 : _2800;
    assign _2744 = ts_reg[2:0];
    assign _2850 = _2744 < _2849;
    assign _2852 = _2850 ? ts_hi_m1 : _2851;
    assign _2854 = { _2852,
                     _2853 };
    assign _2858 = { _2854,
                     _2120,
                     _2857,
                     _1240 };
    always @(posedge _387) begin
        if (_385)
            _2861 <= _2926;
        else
            _2861 <= _2858;
    end
    assign _84 = _2861;
    always @(posedge _387) begin
        if (_385)
            _2888 <= _2926;
        else
            if (_2887)
                _2888 <= _84;
    end
    assign _2881 = _2879 + _699;
    assign _2441 = 4'b0000;
    assign _2870 = 4'b0001;
    assign _2871 = _86 + _2870;
    assign _2869 = _86 - _2870;
    assign _2872 = _2556 ? _2871 : _2869;
    assign _2098 = 4'b1000;
    assign _2099 = _86 == _2098;
    assign _2555 = ~ _2099;
    always @(posedge _387) begin
        if (_385)
            _2864 <= _2189;
        else
            _2864 <= f_viol_now;
    end
    assign _85 = _2864;
    assign _2556 = _85 & _2555;
    assign _2867 = _2556 ^ _2866;
    assign _2873 = _2867 ? _2872 : _86;
    always @(posedge _387) begin
        if (_385)
            _2876 <= _2441;
        else
            _2876 <= _2873;
    end
    assign _86 = _2876;
    assign _2442 = _86 == _2441;
    assign _2865 = ~ _2442;
    assign _88 = host_vlog_pop;
    assign _2866 = _88 & _2865;
    assign _2882 = _2866 ? _2881 : _2879;
    assign _89 = _2882;
    always @(posedge _387) begin
        if (_385)
            _2879 <= _658;
        else
            _2879 <= _89;
    end
    always @* begin
        case (_2879)
        0:
            _2931 <= _2888;
        1:
            _2931 <= _2894;
        2:
            _2931 <= _2900;
        3:
            _2931 <= _2906;
        4:
            _2931 <= _2912;
        5:
            _2931 <= _2918;
        6:
            _2931 <= _2924;
        default:
            _2931 <= _2930;
        endcase
    end
    assign _3138 = 5'b11111;
    assign _3139 = _2938 == _3138;
    assign _3140 = _2935 & _3139;
    always @(posedge _387) begin
        if (_385)
            _3141 <= _421;
        else
            if (_3140)
                _3141 <= _260;
    end
    assign _3132 = 5'b11110;
    assign _3133 = _2938 == _3132;
    assign _3134 = _2935 & _3133;
    always @(posedge _387) begin
        if (_385)
            _3135 <= _421;
        else
            if (_3134)
                _3135 <= _260;
    end
    assign _3126 = 5'b11101;
    assign _3127 = _2938 == _3126;
    assign _3128 = _2935 & _3127;
    always @(posedge _387) begin
        if (_385)
            _3129 <= _421;
        else
            if (_3128)
                _3129 <= _260;
    end
    assign _3120 = 5'b11100;
    assign _3121 = _2938 == _3120;
    assign _3122 = _2935 & _3121;
    always @(posedge _387) begin
        if (_385)
            _3123 <= _421;
        else
            if (_3122)
                _3123 <= _260;
    end
    assign _3114 = 5'b11011;
    assign _3115 = _2938 == _3114;
    assign _3116 = _2935 & _3115;
    always @(posedge _387) begin
        if (_385)
            _3117 <= _421;
        else
            if (_3116)
                _3117 <= _260;
    end
    assign _3108 = 5'b11010;
    assign _3109 = _2938 == _3108;
    assign _3110 = _2935 & _3109;
    always @(posedge _387) begin
        if (_385)
            _3111 <= _421;
        else
            if (_3110)
                _3111 <= _260;
    end
    assign _3102 = 5'b11001;
    assign _3103 = _2938 == _3102;
    assign _3104 = _2935 & _3103;
    always @(posedge _387) begin
        if (_385)
            _3105 <= _421;
        else
            if (_3104)
                _3105 <= _260;
    end
    assign _3096 = 5'b11000;
    assign _3097 = _2938 == _3096;
    assign _3098 = _2935 & _3097;
    always @(posedge _387) begin
        if (_385)
            _3099 <= _421;
        else
            if (_3098)
                _3099 <= _260;
    end
    assign _3090 = 5'b10111;
    assign _3091 = _2938 == _3090;
    assign _3092 = _2935 & _3091;
    always @(posedge _387) begin
        if (_385)
            _3093 <= _421;
        else
            if (_3092)
                _3093 <= _260;
    end
    assign _3084 = 5'b10110;
    assign _3085 = _2938 == _3084;
    assign _3086 = _2935 & _3085;
    always @(posedge _387) begin
        if (_385)
            _3087 <= _421;
        else
            if (_3086)
                _3087 <= _260;
    end
    assign _3078 = 5'b10101;
    assign _3079 = _2938 == _3078;
    assign _3080 = _2935 & _3079;
    always @(posedge _387) begin
        if (_385)
            _3081 <= _421;
        else
            if (_3080)
                _3081 <= _260;
    end
    assign _3072 = 5'b10100;
    assign _3073 = _2938 == _3072;
    assign _3074 = _2935 & _3073;
    always @(posedge _387) begin
        if (_385)
            _3075 <= _421;
        else
            if (_3074)
                _3075 <= _260;
    end
    assign _3066 = 5'b10011;
    assign _3067 = _2938 == _3066;
    assign _3068 = _2935 & _3067;
    always @(posedge _387) begin
        if (_385)
            _3069 <= _421;
        else
            if (_3068)
                _3069 <= _260;
    end
    assign _3060 = 5'b10010;
    assign _3061 = _2938 == _3060;
    assign _3062 = _2935 & _3061;
    always @(posedge _387) begin
        if (_385)
            _3063 <= _421;
        else
            if (_3062)
                _3063 <= _260;
    end
    assign _3054 = 5'b10001;
    assign _3055 = _2938 == _3054;
    assign _3056 = _2935 & _3055;
    always @(posedge _387) begin
        if (_385)
            _3057 <= _421;
        else
            if (_3056)
                _3057 <= _260;
    end
    assign _3048 = 5'b10000;
    assign _3049 = _2938 == _3048;
    assign _3050 = _2935 & _3049;
    always @(posedge _387) begin
        if (_385)
            _3051 <= _421;
        else
            if (_3050)
                _3051 <= _260;
    end
    assign _3042 = 5'b01111;
    assign _3043 = _2938 == _3042;
    assign _3044 = _2935 & _3043;
    always @(posedge _387) begin
        if (_385)
            _3045 <= _421;
        else
            if (_3044)
                _3045 <= _260;
    end
    assign _3036 = 5'b01110;
    assign _3037 = _2938 == _3036;
    assign _3038 = _2935 & _3037;
    always @(posedge _387) begin
        if (_385)
            _3039 <= _421;
        else
            if (_3038)
                _3039 <= _260;
    end
    assign _3030 = 5'b01101;
    assign _3031 = _2938 == _3030;
    assign _3032 = _2935 & _3031;
    always @(posedge _387) begin
        if (_385)
            _3033 <= _421;
        else
            if (_3032)
                _3033 <= _260;
    end
    assign _3024 = 5'b01100;
    assign _3025 = _2938 == _3024;
    assign _3026 = _2935 & _3025;
    always @(posedge _387) begin
        if (_385)
            _3027 <= _421;
        else
            if (_3026)
                _3027 <= _260;
    end
    assign _3018 = 5'b01011;
    assign _3019 = _2938 == _3018;
    assign _3020 = _2935 & _3019;
    always @(posedge _387) begin
        if (_385)
            _3021 <= _421;
        else
            if (_3020)
                _3021 <= _260;
    end
    assign _3012 = 5'b01010;
    assign _3013 = _2938 == _3012;
    assign _3014 = _2935 & _3013;
    always @(posedge _387) begin
        if (_385)
            _3015 <= _421;
        else
            if (_3014)
                _3015 <= _260;
    end
    assign _3006 = 5'b01001;
    assign _3007 = _2938 == _3006;
    assign _3008 = _2935 & _3007;
    always @(posedge _387) begin
        if (_385)
            _3009 <= _421;
        else
            if (_3008)
                _3009 <= _260;
    end
    assign _3000 = 5'b01000;
    assign _3001 = _2938 == _3000;
    assign _3002 = _2935 & _3001;
    always @(posedge _387) begin
        if (_385)
            _3003 <= _421;
        else
            if (_3002)
                _3003 <= _260;
    end
    assign _2994 = 5'b00111;
    assign _2995 = _2938 == _2994;
    assign _2996 = _2935 & _2995;
    always @(posedge _387) begin
        if (_385)
            _2997 <= _421;
        else
            if (_2996)
                _2997 <= _260;
    end
    assign _2988 = 5'b00110;
    assign _2989 = _2938 == _2988;
    assign _2990 = _2935 & _2989;
    always @(posedge _387) begin
        if (_385)
            _2991 <= _421;
        else
            if (_2990)
                _2991 <= _260;
    end
    assign _2982 = 5'b00101;
    assign _2983 = _2938 == _2982;
    assign _2984 = _2935 & _2983;
    always @(posedge _387) begin
        if (_385)
            _2985 <= _421;
        else
            if (_2984)
                _2985 <= _260;
    end
    assign _2976 = 5'b00100;
    assign _2977 = _2938 == _2976;
    assign _2978 = _2935 & _2977;
    always @(posedge _387) begin
        if (_385)
            _2979 <= _421;
        else
            if (_2978)
                _2979 <= _260;
    end
    assign _2970 = 5'b00011;
    assign _2971 = _2938 == _2970;
    assign _2972 = _2935 & _2971;
    always @(posedge _387) begin
        if (_385)
            _2973 <= _421;
        else
            if (_2972)
                _2973 <= _260;
    end
    assign _2964 = 5'b00010;
    assign _2965 = _2938 == _2964;
    assign _2966 = _2935 & _2965;
    always @(posedge _387) begin
        if (_385)
            _2967 <= _421;
        else
            if (_2966)
                _2967 <= _260;
    end
    assign _2959 = _2938 == _2431;
    assign _2960 = _2935 & _2959;
    always @(posedge _387) begin
        if (_385)
            _2961 <= _421;
        else
            if (_2960)
                _2961 <= _260;
    end
    assign _2940 = _2938 + _2431;
    assign _2941 = _2935 ? _2940 : _2938;
    assign _92 = _2941;
    always @(posedge _387) begin
        if (_385)
            _2938 <= _2429;
        else
            _2938 <= _92;
    end
    assign _2953 = _2938 == _2429;
    assign _2954 = _2935 & _2953;
    always @(posedge _387) begin
        if (_385)
            _2955 <= _421;
        else
            if (_2954)
                _2955 <= _260;
    end
    assign _2948 = _2946 + _2431;
    assign _2949 = _2943 ? _2948 : _2946;
    assign _93 = _2949;
    always @(posedge _387) begin
        if (_385)
            _2946 <= _2429;
        else
            _2946 <= _93;
    end
    always @* begin
        case (_2946)
        0:
            _3142 <= _2955;
        1:
            _3142 <= _2961;
        2:
            _3142 <= _2967;
        3:
            _3142 <= _2973;
        4:
            _3142 <= _2979;
        5:
            _3142 <= _2985;
        6:
            _3142 <= _2991;
        7:
            _3142 <= _2997;
        8:
            _3142 <= _3003;
        9:
            _3142 <= _3009;
        10:
            _3142 <= _3015;
        11:
            _3142 <= _3021;
        12:
            _3142 <= _3027;
        13:
            _3142 <= _3033;
        14:
            _3142 <= _3039;
        15:
            _3142 <= _3045;
        16:
            _3142 <= _3051;
        17:
            _3142 <= _3057;
        18:
            _3142 <= _3063;
        19:
            _3142 <= _3069;
        20:
            _3142 <= _3075;
        21:
            _3142 <= _3081;
        22:
            _3142 <= _3087;
        23:
            _3142 <= _3093;
        24:
            _3142 <= _3099;
        25:
            _3142 <= _3105;
        26:
            _3142 <= _3111;
        27:
            _3142 <= _3117;
        28:
            _3142 <= _3123;
        29:
            _3142 <= _3129;
        30:
            _3142 <= _3135;
        default:
            _3142 <= _3141;
        endcase
    end
    assign _3143 = 32'b00000000000000000000000000000001;
    assign _3144 = ts_reg + _3143;
    assign _97 = _3144;
    always @(posedge _387) begin
        if (_385)
            ts_reg <= _2546;
        else
            ts_reg <= _97;
    end
    assign _3146 = 2'b00;
    assign _2855 = { _2406,
                     f_unexp_now };
    assign _2857 = f_amb_now ? _3146 : _2855;
    always @(posedge _387) begin
        if (_385)
            _3147 <= _3146;
        else
            _3147 <= _2857;
    end
    always @(posedge _387) begin
        if (_385)
            _3150 <= _2189;
        else
            _3150 <= f_viol_now;
    end
    always @(posedge _387) begin
        if (_385)
            _3153 <= _3146;
        else
            _3153 <= f_winner;
    end
    always @(posedge _387) begin
        if (_385)
            _3156 <= _2189;
        else
            _3156 <= _2053;
    end
    assign _3157 = _1603[60:60];
    assign _3158 = f_in_eval & _3157;
    assign _3159 = ~ _2206;
    assign _3300 = _110 & _3299;
    assign _3301 = ~ _3300;
    assign _3181 = _1603[23:16];
    assign _3179 = _1620[86:79];
    assign _3178 = _1614[86:79];
    assign _3177 = _1608[86:79];
    assign _3176 = _1236[86:79];
    always @* begin
        case (f_winner)
        0:
            _3180 <= _3176;
        1:
            _3180 <= _3177;
        2:
            _3180 <= _3178;
        default:
            _3180 <= _3179;
        endcase
    end
    assign _3182 = _1220 ? _3181 : _3180;
    assign _3183 = _3182 & _3173;
    assign _3174 = ~ _3173;
    assign _3175 = f_poe & _3174;
    assign _3184 = _3175 | _3183;
    assign _3218 = _3184 | _3217;
    assign _3219 = _3163 ? _3218 : f_poe;
    assign _3221 = _394 ? _421 : _3219;
    assign _3223 = _2284 ? _421 : _3221;
    assign _107 = _3223;
    always @(posedge _387) begin
        if (_385)
            f_poe <= _421;
        else
            f_poe <= _107;
    end
    assign _3302 = f_poe & _3301;
    assign _110 = host_open_drain;
    assign _5460 = ~ _110;
    assign _3297 = f_lane1_out & _3291;
    assign _3296 = ~ f_lane1_out;
    assign _3294 = ~ f_lane0_out;
    assign _3295 = _3294 & _3291;
    assign _3293 = f_lane0_out & _3291;
    assign _3292 = ~ f_lane0_out;
    assign _3291 = f_pout[0:0];
    assign _3290 = _404[2:0];
    always @* begin
        case (_3290)
        0:
            _3298 <= _3291;
        1:
            _3298 <= f_lane0_out;
        2:
            _3298 <= _3292;
        3:
            _3298 <= _3293;
        4:
            _3298 <= _3295;
        5:
            _3298 <= f_lane1_out;
        6:
            _3298 <= _3296;
        default:
            _3298 <= _3297;
        endcase
    end
    assign _3288 = f_lane1_out & _3282;
    assign _3287 = ~ f_lane1_out;
    assign _3285 = ~ f_lane0_out;
    assign _3286 = _3285 & _3282;
    assign _3284 = f_lane0_out & _3282;
    assign _3283 = ~ f_lane0_out;
    assign _3282 = f_pout[1:1];
    assign _3281 = _404[5:3];
    always @* begin
        case (_3281)
        0:
            _3289 <= _3282;
        1:
            _3289 <= f_lane0_out;
        2:
            _3289 <= _3283;
        3:
            _3289 <= _3284;
        4:
            _3289 <= _3286;
        5:
            _3289 <= f_lane1_out;
        6:
            _3289 <= _3287;
        default:
            _3289 <= _3288;
        endcase
    end
    assign _3279 = f_lane1_out & _3273;
    assign _3278 = ~ f_lane1_out;
    assign _3276 = ~ f_lane0_out;
    assign _3277 = _3276 & _3273;
    assign _3275 = f_lane0_out & _3273;
    assign _3274 = ~ f_lane0_out;
    assign _3273 = f_pout[2:2];
    assign _3272 = _404[8:6];
    always @* begin
        case (_3272)
        0:
            _3280 <= _3273;
        1:
            _3280 <= f_lane0_out;
        2:
            _3280 <= _3274;
        3:
            _3280 <= _3275;
        4:
            _3280 <= _3277;
        5:
            _3280 <= f_lane1_out;
        6:
            _3280 <= _3278;
        default:
            _3280 <= _3279;
        endcase
    end
    assign _3270 = f_lane1_out & _3264;
    assign _3269 = ~ f_lane1_out;
    assign _3267 = ~ f_lane0_out;
    assign _3268 = _3267 & _3264;
    assign _3266 = f_lane0_out & _3264;
    assign _3265 = ~ f_lane0_out;
    assign _3264 = f_pout[3:3];
    assign _3263 = _404[11:9];
    always @* begin
        case (_3263)
        0:
            _3271 <= _3264;
        1:
            _3271 <= f_lane0_out;
        2:
            _3271 <= _3265;
        3:
            _3271 <= _3266;
        4:
            _3271 <= _3268;
        5:
            _3271 <= f_lane1_out;
        6:
            _3271 <= _3269;
        default:
            _3271 <= _3270;
        endcase
    end
    assign _3261 = f_lane1_out & _3255;
    assign _3260 = ~ f_lane1_out;
    assign _3258 = ~ f_lane0_out;
    assign _3259 = _3258 & _3255;
    assign _3257 = f_lane0_out & _3255;
    assign _3256 = ~ f_lane0_out;
    assign _3255 = f_pout[4:4];
    assign _3254 = _404[14:12];
    always @* begin
        case (_3254)
        0:
            _3262 <= _3255;
        1:
            _3262 <= f_lane0_out;
        2:
            _3262 <= _3256;
        3:
            _3262 <= _3257;
        4:
            _3262 <= _3259;
        5:
            _3262 <= f_lane1_out;
        6:
            _3262 <= _3260;
        default:
            _3262 <= _3261;
        endcase
    end
    assign _3252 = f_lane1_out & _3246;
    assign _3251 = ~ f_lane1_out;
    assign _3249 = ~ f_lane0_out;
    assign _3250 = _3249 & _3246;
    assign _3248 = f_lane0_out & _3246;
    assign _3247 = ~ f_lane0_out;
    assign _3246 = f_pout[5:5];
    assign _3245 = _404[17:15];
    always @* begin
        case (_3245)
        0:
            _3253 <= _3246;
        1:
            _3253 <= f_lane0_out;
        2:
            _3253 <= _3247;
        3:
            _3253 <= _3248;
        4:
            _3253 <= _3250;
        5:
            _3253 <= f_lane1_out;
        6:
            _3253 <= _3251;
        default:
            _3253 <= _3252;
        endcase
    end
    assign _3243 = f_lane1_out & _3237;
    assign _3242 = ~ f_lane1_out;
    assign _3240 = ~ f_lane0_out;
    assign _3241 = _3240 & _3237;
    assign _3239 = f_lane0_out & _3237;
    assign _3238 = ~ f_lane0_out;
    assign _3237 = f_pout[6:6];
    assign _3236 = _404[20:18];
    always @* begin
        case (_3236)
        0:
            _3244 <= _3237;
        1:
            _3244 <= f_lane0_out;
        2:
            _3244 <= _3238;
        3:
            _3244 <= _3239;
        4:
            _3244 <= _3241;
        5:
            _3244 <= f_lane1_out;
        6:
            _3244 <= _3242;
        default:
            _3244 <= _3243;
        endcase
    end
    assign _3234 = f_lane1_out & _3228;
    assign _3233 = ~ f_lane1_out;
    assign _3231 = ~ f_lane0_out;
    assign _3232 = _3231 & _3228;
    assign _3230 = f_lane0_out & _3228;
    assign _3229 = ~ f_lane0_out;
    assign _5452 = { _5450,
                     _5449 };
    assign _5449 = _1516[0:0];
    assign _5450 = { _5449,
                     _5449 };
    assign _5451 = { _5450,
                     _5450 };
    assign _5453 = { _5451,
                     _5452 };
    assign _5454 = { _5453,
                     _5449 };
    assign _5455 = _5454 & _3217;
    assign _3215 = _3211 & _3209;
    assign _3214 = _3211 & _3207;
    assign _3213 = _3211 & _3204;
    assign _3211 = ~ _3198;
    assign _3212 = _3211 & _3201;
    assign _3209 = _3206 & _3203;
    assign _3210 = _3198 & _3209;
    assign _3206 = ~ _3199;
    assign _3207 = _3206 & _3200;
    assign _3208 = _3198 & _3207;
    assign _3203 = ~ _3200;
    assign _3204 = _3199 & _3203;
    assign _3205 = _3198 & _3204;
    assign _3200 = _3197[0:0];
    assign _3199 = _3197[1:1];
    assign _3201 = _3199 & _3200;
    assign _3198 = _3197[2:2];
    assign _3202 = _3198 & _3201;
    assign _3216 = { _3202,
                     _3205,
                     _3208,
                     _3210,
                     _3212,
                     _3213,
                     _3214,
                     _3215 };
    assign _3185 = ~ _1220;
    assign _3191 = _3185 & _3190;
    assign _3217 = _3191 ? _3216 : _421;
    assign _5447 = ~ _3217;
    assign _5443 = _1603[15:8];
    assign _5441 = _1620[78:71];
    assign _5440 = _1614[78:71];
    assign _5439 = _1608[78:71];
    assign _5438 = _1236[78:71];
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
    assign _5444 = _1220 ? _5443 : _5442;
    assign _5445 = _5444 & _3173;
    assign _3172 = _1603[7:0];
    assign _3170 = _1620[70:63];
    assign _3169 = _1614[70:63];
    assign _3168 = _1608[70:63];
    assign _3167 = _1236[70:63];
    always @* begin
        case (f_winner)
        0:
            _3171 <= _3167;
        1:
            _3171 <= _3168;
        2:
            _3171 <= _3169;
        default:
            _3171 <= _3170;
        endcase
    end
    assign _3173 = _1220 ? _3172 : _3171;
    assign _5436 = ~ _3173;
    assign _5437 = f_pout & _5436;
    assign _5446 = _5437 | _5445;
    assign _5448 = _5446 & _5447;
    assign _5456 = _5448 | _5455;
    assign _3161 = _1548 == _3146;
    assign _3162 = _3161 | _1550;
    assign _3163 = _2054 & _3162;
    assign _5457 = _3163 ? _5456 : f_pout;
    assign _2227 = { gnd,
                     _169 };
    assign _2228 = _2227 < _409;
    assign _2225 = { gnd,
                     _167 };
    assign _2226 = _2225 < _409;
    assign _2229 = _2226 & _2228;
    assign _112 = host_crc_expect;
    assign _5429 = 32'b11111111111111111111111111111111;
    assign _3417 = 32'b11101101101110001000001100100000;
    assign _3415 = _3409[31:1];
    assign _3416 = { _2189,
                     _3415 };
    assign _3418 = _3416 ^ _3417;
    assign _3412 = _3409[31:1];
    assign _3413 = { _2189,
                     _3412 };
    assign _3405 = _3399[31:1];
    assign _3406 = { _2189,
                     _3405 };
    assign _3408 = _3406 ^ _3417;
    assign _3402 = _3399[31:1];
    assign _3403 = { _2189,
                     _3402 };
    assign _3395 = _3389[31:1];
    assign _3396 = { _2189,
                     _3395 };
    assign _3398 = _3396 ^ _3417;
    assign _3392 = _3389[31:1];
    assign _3393 = { _2189,
                     _3392 };
    assign _3385 = _3379[31:1];
    assign _3386 = { _2189,
                     _3385 };
    assign _3388 = _3386 ^ _3417;
    assign _3382 = _3379[31:1];
    assign _3383 = { _2189,
                     _3382 };
    assign _3375 = _3369[31:1];
    assign _3376 = { _2189,
                     _3375 };
    assign _3378 = _3376 ^ _3417;
    assign _3372 = _3369[31:1];
    assign _3373 = { _2189,
                     _3372 };
    assign _3365 = _3359[31:1];
    assign _3366 = { _2189,
                     _3365 };
    assign _3368 = _3366 ^ _3417;
    assign _3362 = _3359[31:1];
    assign _3363 = { _2189,
                     _3362 };
    assign _3355 = _3349[31:1];
    assign _3356 = { _2189,
                     _3355 };
    assign _3358 = _3356 ^ _3417;
    assign _3352 = _3349[31:1];
    assign _3353 = { _2189,
                     _3352 };
    assign _3345 = _3339[31:1];
    assign _3346 = { _2189,
                     _3345 };
    assign _3348 = _3346 ^ _3417;
    assign _3342 = _3339[31:1];
    assign _3343 = { _2189,
                     _3342 };
    assign _3336 = _379[127:120];
    assign _3335 = _379[119:112];
    assign _3334 = _379[111:104];
    assign _3333 = _379[103:96];
    assign _3332 = _379[95:88];
    assign _3331 = _379[87:80];
    assign _3330 = _379[79:72];
    assign _3329 = _379[71:64];
    assign _3328 = _379[63:56];
    assign _3327 = _379[55:48];
    assign _3326 = _379[47:40];
    assign _3325 = _379[39:32];
    assign _3324 = _379[31:24];
    assign _3323 = _379[23:16];
    assign _3322 = _379[15:8];
    assign _3321 = _379[7:0];
    assign _3318 = 13'b0000000000001;
    assign _3319 = f_sw_cnt - _3318;
    assign _3320 = _3319[3:0];
    always @* begin
        case (_3320)
        0:
            _3337 <= _3321;
        1:
            _3337 <= _3322;
        2:
            _3337 <= _3323;
        3:
            _3337 <= _3324;
        4:
            _3337 <= _3325;
        5:
            _3337 <= _3326;
        6:
            _3337 <= _3327;
        7:
            _3337 <= _3328;
        8:
            _3337 <= _3329;
        9:
            _3337 <= _3330;
        10:
            _3337 <= _3331;
        11:
            _3337 <= _3332;
        12:
            _3337 <= _3333;
        13:
            _3337 <= _3334;
        14:
            _3337 <= _3335;
        default:
            _3337 <= _3336;
        endcase
    end
    assign _3317 = 24'b000000000000000000000000;
    assign _3338 = { _3317,
                     _3337 };
    assign _3315 = f_sw_cnt == _2473;
    assign _3316 = ~ _3315;
    assign _3420 = _3316 ? _3419 : _3310;
    assign _3310 = _3305 ? _5429 : _3308;
    assign _3421 = f_sweeping ? _3420 : _3310;
    assign _113 = _3421;
    always @(posedge _387) begin
        if (_385)
            _3308 <= _5429;
        else
            _3308 <= _113;
    end
    assign _3339 = _3308 ^ _3338;
    assign _3340 = _3339[0:0];
    assign _3349 = _3340 ? _3348 : _3343;
    assign _3350 = _3349[0:0];
    assign _3359 = _3350 ? _3358 : _3353;
    assign _3360 = _3359[0:0];
    assign _3369 = _3360 ? _3368 : _3363;
    assign _3370 = _3369[0:0];
    assign _3379 = _3370 ? _3378 : _3373;
    assign _3380 = _3379[0:0];
    assign _3389 = _3380 ? _3388 : _3383;
    assign _3390 = _3389[0:0];
    assign _3399 = _3390 ? _3398 : _3393;
    assign _3400 = _3399[0:0];
    assign _3409 = _3400 ? _3408 : _3403;
    assign _3410 = _3409[0:0];
    assign _3419 = _3410 ? _3418 : _3413;
    assign _5430 = _3419 ^ _5429;
    assign f_sw_match = _5430 == _112;
    assign _5432 = f_sw_last ? f_sw_match : _5428;
    assign _5434 = _5416 ? _2189 : _5432;
    assign _5423 = f_store_we | _115;
    assign _5424 = _5423 | f_spec_we;
    assign _5426 = _5424 ? _2189 : f_image_valid;
    assign _5428 = _3305 ? _2189 : _5426;
    assign f_sw_last = f_sw_cnt == _2243;
    assign _5419 = f_sw_last ? _2189 : _5412;
    assign _115 = host_crc_expect_we;
    assign _5413 = _401 | _378;
    assign _5414 = _5413 | _115;
    assign _5415 = _5414 | f_spec_we;
    assign _5416 = f_sweeping & _5415;
    assign _5421 = _5416 ? _2189 : _5419;
    assign _3304 = ~ f_sweeping;
    assign _5405 = _1220 ? _2503 : _1212;
    assign _5401 = _4069 ? _2502 : _1212;
    assign _2418 = 2'b11;
    assign _5392 = f_policy == _2418;
    assign _5394 = _5392 ? _3146 : _1212;
    assign _5391 = f_policy == _2503;
    assign _5396 = _5391 ? _2502 : _5394;
    assign _5390 = f_policy == _3146;
    assign _5398 = _5390 ? _3146 : _5396;
    assign _5399 = f_viol_now ? _5398 : _1212;
    assign _2048 = f_chgmask3 & f_multi_eff;
    assign _2050 = _2048 == _421;
    assign _2041 = _1998 == _2455;
    assign _2036 = 16'b0000000000000000;
    assign _2037 = _1998 == _2036;
    assign _2038 = _2037 & _2018;
    assign _2035 = _1934 == _1994;
    assign _2039 = _2035 | _2038;
    assign _2042 = _1933 ? _2041 : _2039;
    assign _2032 = _1577[3:0];
    assign _2034 = _2032 == _2441;
    assign _2043 = _2034 | _2042;
    assign _2030 = _1998 == _2455;
    assign _2026 = _1998 == _2036;
    assign _2027 = _2026 & _2018;
    assign _2024 = _1934 == _1994;
    assign _2028 = _2024 | _2027;
    assign _2031 = _1933 ? _2030 : _2028;
    assign _2022 = _1985 == _2455;
    always @(posedge _387) begin
        if (_385)
            _2016 <= _658;
        else
            _2016 <= _1977;
    end
    assign _2017 = { _2473,
                     _2016 };
    assign _2018 = _1931 < _2017;
    assign _2012 = _1985 == _2036;
    assign _2019 = _2012 & _2018;
    assign _2010 = _1934 == _1982;
    assign _2020 = _2010 | _2019;
    assign _2023 = _1933 ? _2022 : _2020;
    assign _2009 = _1620[104:103];
    always @* begin
        case (_2009)
        0:
            _2044 <= vdd;
        1:
            _2044 <= _2023;
        2:
            _2044 <= _2031;
        default:
            _2044 <= _2043;
        endcase
    end
    assign _2008 = ~ _1550;
    assign _2045 = _2008 | _2044;
    assign _2005 = _1620[62:62];
    assign _2003 = _1620[61:58];
    always @* begin
        case (_2003)
        0:
            _2004 <= vdd;
        1:
            _2004 <= _1513;
        2:
            _2004 <= _1517;
        3:
            _2004 <= _1521;
        4:
            _2004 <= _1523;
        5:
            _2004 <= _1062;
        6:
            _2004 <= f_flag6;
        7:
            _2004 <= _1541;
        8:
            _2004 <= _486;
        9:
            _2004 <= _973;
        10:
            _2004 <= _976;
        11:
            _2004 <= _979;
        12:
            _2004 <= _745;
        13:
            _2004 <= _963;
        14:
            _2004 <= _966;
        default:
            _2004 <= _969;
        endcase
    end
    assign _2006 = _2004 ^ _2005;
    assign _1998 = _1620[57:42];
    assign _2000 = _1998 == _2455;
    assign _1993 = 17'b00000000000000000;
    assign _1989 = _1935[57:42];
    assign _1990 = { gnd,
                     _1989 };
    assign _1991 = _1990 + _1978;
    always @(posedge _387) begin
        if (_385)
            _1994 <= _1993;
        else
            _1994 <= _1991;
    end
    assign _1995 = _1994 < _1934;
    assign _1996 = ~ _1995;
    assign _1985 = _1620[41:26];
    assign _1987 = _1985 == _2036;
    assign _1969 = _1939[0:0];
    assign _1971 = _1969 ? _1475 : _658;
    assign _1966 = _1939[1:1];
    assign _1968 = _1966 ? _1454 : _658;
    assign _1972 = _1968 < _1971;
    assign _1973 = _1972 ? _1971 : _1968;
    assign _1961 = _1939[2:2];
    assign _1963 = _1961 ? _1431 : _658;
    assign _1958 = _1939[3:3];
    assign _1960 = _1958 ? _1410 : _658;
    assign _1964 = _1960 < _1963;
    assign _1965 = _1964 ? _1963 : _1960;
    assign _1974 = _1965 < _1973;
    assign _1975 = _1974 ? _1973 : _1965;
    assign _1951 = _1939[4:4];
    assign _1953 = _1951 ? _1385 : _658;
    assign _1948 = _1939[5:5];
    assign _1950 = _1948 ? _1364 : _658;
    assign _1954 = _1950 < _1953;
    assign _1955 = _1954 ? _1953 : _1950;
    assign _1943 = _1939[6:6];
    assign _1945 = _1943 ? _1341 : _658;
    assign _1939 = _1935[23:16];
    assign _1940 = _1939[7:7];
    assign _1942 = _1940 ? _1320 : _658;
    assign _1946 = _1942 < _1945;
    assign _1947 = _1946 ? _1945 : _1942;
    assign _1956 = _1947 < _1955;
    assign _1957 = _1956 ? _1955 : _1947;
    assign _1976 = _1957 < _1975;
    assign _1977 = _1976 ? _1975 : _1957;
    assign _1938 = 14'b00000000000000;
    assign _1978 = { _1938,
                     _1977 };
    assign _1935 = _1295[511:400];
    assign _1936 = _1935[41:26];
    assign _1937 = { gnd,
                     _1936 };
    assign _1979 = _1937 + _1978;
    always @(posedge _387) begin
        if (_385)
            _1982 <= _1993;
        else
            _1982 <= _1979;
    end
    assign _1934 = { gnd,
                     _1931 };
    assign _1983 = _1934 < _1982;
    assign _1984 = ~ _1983;
    assign _1988 = _1984 | _1987;
    assign _1997 = _1988 & _1996;
    assign _1930 = _1620[25:24];
    always @* begin
        case (_1930)
        0:
            _1931 <= _1268;
        1:
            _1931 <= _1271;
        2:
            _1931 <= _1274;
        default:
            _1931 <= _1274;
        endcase
    end
    assign _1933 = _1931 == _2455;
    assign _2001 = _1933 ? _2000 : _1997;
    assign _1924 = f_changed_all & f_chgmask3;
    assign _1926 = _1924 == _421;
    assign _1927 = ~ _1926;
    assign _1923 = f_chgmask3 == _421;
    assign _1928 = _1923 | _1927;
    assign _1917 = _1620[7:0];
    assign _1915 = _1620[15:8];
    assign _1916 = _1240 ^ _1915;
    assign _1918 = _1916 & _1917;
    assign _1920 = _1918 == _421;
    assign _1921 = f_valid3 & _1920;
    assign _1929 = _1921 & _1928;
    assign _2002 = _1929 & _2001;
    assign _2007 = _2002 & _2006;
    assign _2046 = _2007 & _2045;
    assign _2047 = f_in_eval & _2046;
    assign _2051 = _2047 & _2050;
    assign f_fire3 = _2051 & _1635;
    assign _1599 = f_chgmask0 & f_multi_eff;
    assign _1601 = _1599 == _421;
    assign _1587 = _1503 == _2455;
    assign _1583 = _1503 == _2036;
    assign _1584 = _1583 & _1561;
    assign _1581 = _1278 == _1499;
    assign _1585 = _1581 | _1584;
    assign _1588 = _1277 ? _1587 : _1585;
    assign _1578 = _1577[3:0];
    assign _1580 = _1578 == _2441;
    assign _1589 = _1580 | _1588;
    assign _1573 = _1503 == _2455;
    assign _1569 = _1503 == _2036;
    assign _1570 = _1569 & _1561;
    assign _1567 = _1278 == _1499;
    assign _1571 = _1567 | _1570;
    assign _1574 = _1277 ? _1573 : _1571;
    assign _1565 = _1490 == _2455;
    always @(posedge _387) begin
        if (_385)
            _1559 <= _658;
        else
            _1559 <= _1482;
    end
    assign _1560 = { _2473,
                     _1559 };
    assign _1561 = _1275 < _1560;
    assign _1555 = _1490 == _2036;
    assign _1562 = _1555 & _1561;
    assign _1553 = _1278 == _1487;
    assign _1563 = _1553 | _1562;
    assign _1566 = _1277 ? _1565 : _1563;
    assign _1552 = _1236[104:103];
    always @* begin
        case (_1552)
        0:
            _1590 <= vdd;
        1:
            _1590 <= _1566;
        2:
            _1590 <= _1574;
        default:
            _1590 <= _1589;
        endcase
    end
    assign _1551 = ~ _1550;
    assign _1591 = _1551 | _1590;
    assign _1543 = _1236[62:62];
    assign _1508 = _1236[61:58];
    always @* begin
        case (_1508)
        0:
            _1542 <= vdd;
        1:
            _1542 <= _1513;
        2:
            _1542 <= _1517;
        3:
            _1542 <= _1521;
        4:
            _1542 <= _1523;
        5:
            _1542 <= _1062;
        6:
            _1542 <= f_flag6;
        7:
            _1542 <= _1541;
        8:
            _1542 <= _486;
        9:
            _1542 <= _973;
        10:
            _1542 <= _976;
        11:
            _1542 <= _979;
        12:
            _1542 <= _745;
        13:
            _1542 <= _963;
        14:
            _1542 <= _966;
        default:
            _1542 <= _969;
        endcase
    end
    assign _1544 = _1542 ^ _1543;
    assign _1503 = _1236[57:42];
    assign _1505 = _1503 == _2455;
    assign _1494 = _1296[57:42];
    assign _1495 = { gnd,
                     _1494 };
    assign _1496 = _1495 + _1483;
    always @(posedge _387) begin
        if (_385)
            _1499 <= _1993;
        else
            _1499 <= _1496;
    end
    assign _1500 = _1499 < _1278;
    assign _1501 = ~ _1500;
    assign _1490 = _1236[41:26];
    assign _1492 = _1490 == _2036;
    assign _1456 = _1300[0:0];
    assign _1476 = _1456 ? _1475 : _658;
    assign _1435 = _1300[1:1];
    assign _1455 = _1435 ? _1454 : _658;
    assign _1477 = _1455 < _1476;
    assign _1478 = _1477 ? _1476 : _1455;
    assign _1412 = _1300[2:2];
    assign _1432 = _1412 ? _1431 : _658;
    assign _1391 = _1300[3:3];
    assign _1411 = _1391 ? _1410 : _658;
    assign _1433 = _1411 < _1432;
    assign _1434 = _1433 ? _1432 : _1411;
    assign _1479 = _1434 < _1478;
    assign _1480 = _1479 ? _1478 : _1434;
    assign _1366 = _1300[4:4];
    assign _1386 = _1366 ? _1385 : _658;
    assign _1345 = _1300[5:5];
    assign _1365 = _1345 ? _1364 : _658;
    assign _1387 = _1365 < _1386;
    assign _1388 = _1387 ? _1386 : _1365;
    assign _1322 = _1300[6:6];
    assign _1342 = _1322 ? _1341 : _658;
    assign _1300 = _1296[23:16];
    assign _1301 = _1300[7:7];
    assign _1321 = _1301 ? _1320 : _658;
    assign _1343 = _1321 < _1342;
    assign _1344 = _1343 ? _1342 : _1321;
    assign _1389 = _1344 < _1388;
    assign _1390 = _1389 ? _1388 : _1344;
    assign _1481 = _1390 < _1480;
    assign _1482 = _1481 ? _1480 : _1390;
    assign _1483 = { _1938,
                     _1482 };
    assign _1296 = _1295[175:64];
    assign _1297 = _1296[41:26];
    assign _1298 = { gnd,
                     _1297 };
    assign _1484 = _1298 + _1483;
    always @(posedge _387) begin
        if (_385)
            _1487 <= _1993;
        else
            _1487 <= _1484;
    end
    assign _1278 = { gnd,
                     _1275 };
    assign _1488 = _1278 < _1487;
    assign _1489 = ~ _1488;
    assign _1493 = _1489 | _1492;
    assign _1502 = _1493 & _1501;
    assign _1265 = _1236[25:24];
    always @* begin
        case (_1265)
        0:
            _1275 <= _1268;
        1:
            _1275 <= _1271;
        2:
            _1275 <= _1274;
        default:
            _1275 <= _1274;
        endcase
    end
    assign _1277 = _1275 == _2455;
    assign _1506 = _1277 ? _1505 : _1502;
    assign _1259 = f_changed_all & f_chgmask0;
    assign _1261 = _1259 == _421;
    assign _1262 = ~ _1261;
    assign _1250 = f_chgmask0 == _421;
    assign _1263 = _1250 | _1262;
    assign _1243 = _1236[7:0];
    assign _1241 = _1236[15:8];
    assign _1242 = _1240 ^ _1241;
    assign _1244 = _1242 & _1243;
    assign _1246 = _1244 == _421;
    assign _1224 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5375 = f_beat + _699;
    assign _5371 = _4069 ? _658 : f_beat;
    assign _5366 = f_policy == _2503;
    assign _5368 = _5366 ? _658 : f_beat;
    assign _2409 = f_changed_all & f_watch;
    assign _2411 = _2409 == _421;
    assign _2412 = ~ _2411;
    assign _2407 = ~ _2053;
    assign _2408 = f_in_eval & _2407;
    assign f_unexp_now = _2408 & _2412;
    assign _3425 = ~ f_amb_now;
    assign _3426 = _2406 & _3425;
    assign _3428 = _3426 ? _2191 : _3424;
    assign _3429 = _2053 ? _3424 : _3428;
    assign _3424 = _2054 ? _2189 : _2404;
    assign _3422 = _1212 == _2503;
    assign _3430 = _3422 ? _3429 : _3424;
    assign _116 = _3430;
    always @(posedge _387) begin
        if (_385)
            _2404 <= _2189;
        else
            _2404 <= _116;
    end
    assign _2405 = ~ _2404;
    assign _5357 = 16'b0000000000000001;
    assign _5358 = _1268 + _5357;
    assign _5354 = _1268 == _2455;
    assign _5355 = ~ _5354;
    assign _5356 = _5315 & _5355;
    assign _5359 = _5356 ? _5358 : _1268;
    assign _5299 = _1603[26:24];
    assign _5297 = _1620[93:91];
    assign _5296 = _1614[93:91];
    assign _5295 = _1608[93:91];
    assign _5294 = _1236[93:91];
    assign _1909 = f_chgmask2 & f_multi_eff;
    assign _1911 = _1909 == _421;
    assign _1902 = _1859 == _2455;
    assign _1898 = _1859 == _2036;
    assign _1899 = _1898 & _1879;
    assign _1896 = _1795 == _1855;
    assign _1900 = _1896 | _1899;
    assign _1903 = _1794 ? _1902 : _1900;
    assign _1893 = _1577[3:0];
    assign _1895 = _1893 == _2441;
    assign _1904 = _1895 | _1903;
    assign _1891 = _1859 == _2455;
    assign _1887 = _1859 == _2036;
    assign _1888 = _1887 & _1879;
    assign _1885 = _1795 == _1855;
    assign _1889 = _1885 | _1888;
    assign _1892 = _1794 ? _1891 : _1889;
    assign _1883 = _1846 == _2455;
    always @(posedge _387) begin
        if (_385)
            _1877 <= _658;
        else
            _1877 <= _1838;
    end
    assign _1878 = { _2473,
                     _1877 };
    assign _1879 = _1792 < _1878;
    assign _1873 = _1846 == _2036;
    assign _1880 = _1873 & _1879;
    assign _1871 = _1795 == _1843;
    assign _1881 = _1871 | _1880;
    assign _1884 = _1794 ? _1883 : _1881;
    assign _1870 = _1614[104:103];
    always @* begin
        case (_1870)
        0:
            _1905 <= vdd;
        1:
            _1905 <= _1884;
        2:
            _1905 <= _1892;
        default:
            _1905 <= _1904;
        endcase
    end
    assign _1869 = ~ _1550;
    assign _1906 = _1869 | _1905;
    assign _1866 = _1614[62:62];
    assign _1864 = _1614[61:58];
    always @* begin
        case (_1864)
        0:
            _1865 <= vdd;
        1:
            _1865 <= _1513;
        2:
            _1865 <= _1517;
        3:
            _1865 <= _1521;
        4:
            _1865 <= _1523;
        5:
            _1865 <= _1062;
        6:
            _1865 <= f_flag6;
        7:
            _1865 <= _1541;
        8:
            _1865 <= _486;
        9:
            _1865 <= _973;
        10:
            _1865 <= _976;
        11:
            _1865 <= _979;
        12:
            _1865 <= _745;
        13:
            _1865 <= _963;
        14:
            _1865 <= _966;
        default:
            _1865 <= _969;
        endcase
    end
    assign _1867 = _1865 ^ _1866;
    assign _1859 = _1614[57:42];
    assign _1861 = _1859 == _2455;
    assign _1850 = _1796[57:42];
    assign _1851 = { gnd,
                     _1850 };
    assign _1852 = _1851 + _1839;
    always @(posedge _387) begin
        if (_385)
            _1855 <= _1993;
        else
            _1855 <= _1852;
    end
    assign _1856 = _1855 < _1795;
    assign _1857 = ~ _1856;
    assign _1846 = _1614[41:26];
    assign _1848 = _1846 == _2036;
    assign _1830 = _1800[0:0];
    assign _1832 = _1830 ? _1475 : _658;
    assign _1827 = _1800[1:1];
    assign _1829 = _1827 ? _1454 : _658;
    assign _1833 = _1829 < _1832;
    assign _1834 = _1833 ? _1832 : _1829;
    assign _1822 = _1800[2:2];
    assign _1824 = _1822 ? _1431 : _658;
    assign _1819 = _1800[3:3];
    assign _1821 = _1819 ? _1410 : _658;
    assign _1825 = _1821 < _1824;
    assign _1826 = _1825 ? _1824 : _1821;
    assign _1835 = _1826 < _1834;
    assign _1836 = _1835 ? _1834 : _1826;
    assign _1812 = _1800[4:4];
    assign _1814 = _1812 ? _1385 : _658;
    assign _1809 = _1800[5:5];
    assign _1811 = _1809 ? _1364 : _658;
    assign _1815 = _1811 < _1814;
    assign _1816 = _1815 ? _1814 : _1811;
    assign _1804 = _1800[6:6];
    assign _1806 = _1804 ? _1341 : _658;
    assign _1800 = _1796[23:16];
    assign _1801 = _1800[7:7];
    assign _1803 = _1801 ? _1320 : _658;
    assign _1807 = _1803 < _1806;
    assign _1808 = _1807 ? _1806 : _1803;
    assign _1817 = _1808 < _1816;
    assign _1818 = _1817 ? _1816 : _1808;
    assign _1837 = _1818 < _1836;
    assign _1838 = _1837 ? _1836 : _1818;
    assign _1839 = { _1938,
                     _1838 };
    assign _1796 = _1295[399:288];
    assign _1797 = _1796[41:26];
    assign _1798 = { gnd,
                     _1797 };
    assign _1840 = _1798 + _1839;
    always @(posedge _387) begin
        if (_385)
            _1843 <= _1993;
        else
            _1843 <= _1840;
    end
    assign _1795 = { gnd,
                     _1792 };
    assign _1844 = _1795 < _1843;
    assign _1845 = ~ _1844;
    assign _1849 = _1845 | _1848;
    assign _1858 = _1849 & _1857;
    assign _1791 = _1614[25:24];
    always @* begin
        case (_1791)
        0:
            _1792 <= _1268;
        1:
            _1792 <= _1271;
        2:
            _1792 <= _1274;
        default:
            _1792 <= _1274;
        endcase
    end
    assign _1794 = _1792 == _2455;
    assign _1862 = _1794 ? _1861 : _1858;
    assign _1785 = f_changed_all & f_chgmask2;
    assign _1787 = _1785 == _421;
    assign _1788 = ~ _1787;
    assign _1784 = f_chgmask2 == _421;
    assign _1789 = _1784 | _1788;
    assign _1778 = _1614[7:0];
    assign _1776 = _1614[15:8];
    assign _1777 = _1240 ^ _1776;
    assign _1779 = _1777 & _1778;
    assign _1781 = _1779 == _421;
    assign _1782 = f_valid2 & _1781;
    assign _1790 = _1782 & _1789;
    assign _1863 = _1790 & _1862;
    assign _1868 = _1863 & _1867;
    assign _1907 = _1868 & _1906;
    assign _1908 = f_in_eval & _1907;
    assign _1912 = _1908 & _1911;
    assign f_fire2 = _1912 & _1635;
    assign _2057 = f_fire2 ? _2503 : _2418;
    assign _1634 = f_policy == _2502;
    assign f_chgmask3 = _1620[23:16];
    assign f_valid3 = _1620[111:111];
    assign _1624 = f_valid3 ? f_chgmask3 : _421;
    assign f_chgmask2 = _1614[23:16];
    assign f_valid2 = _1614[111:111];
    assign _1618 = f_valid2 ? f_chgmask2 : _421;
    assign _1612 = f_valid1 ? f_chgmask1 : _421;
    assign f_chgmask0 = _1236[23:16];
    assign _1606 = f_valid0 ? f_chgmask0 : _421;
    assign f_watch = _1603[57:50];
    assign _1607 = f_watch | _1606;
    assign _1613 = _1607 | _1612;
    assign _1619 = _1613 | _1618;
    assign f_relevant = _1619 | _1624;
    assign _1626 = f_multi_eff & f_relevant;
    assign _1628 = _1626 == _421;
    assign _1629 = ~ _1628;
    assign f_amb_now = f_in_eval & _1629;
    assign _1631 = ~ f_amb_now;
    assign _1635 = _1631 | _1634;
    assign _1597 = _1253 & f_chg_now;
    assign _3435 = _1253 & f_chg_now;
    assign _3436 = _1596 | _3435;
    assign _3432 = _1212 == _2503;
    assign _3434 = _3432 ? _421 : _1596;
    assign _3431 = _1212 == _2502;
    assign _3437 = _3431 ? _3436 : _3434;
    assign _3439 = _2284 ? _421 : _3437;
    assign _117 = _3439;
    always @(posedge _387) begin
        if (_385)
            _1596 <= _421;
        else
            _1596 <= _117;
    end
    assign f_multi_eff = _1596 | _1597;
    assign _1770 = f_chgmask1 & f_multi_eff;
    assign _1772 = _1770 == _421;
    assign _1763 = _1720 == _2455;
    assign _1759 = _1720 == _2036;
    assign _1760 = _1759 & _1740;
    assign _1757 = _1656 == _1716;
    assign _1761 = _1757 | _1760;
    assign _1764 = _1655 ? _1763 : _1761;
    assign _1576 = 16'b1010110011100001;
    assign _3444 = _1577[10:10];
    assign _3443 = _1577[12:12];
    assign _3445 = _3443 ^ _3444;
    assign _3442 = _1577[13:13];
    assign _3446 = _3442 ^ _3445;
    assign _3441 = _1577[15:15];
    assign _3447 = _3441 ^ _3446;
    assign _3440 = _1577[14:0];
    assign _3448 = { _3440,
                     _3447 };
    assign _118 = _3448;
    always @(posedge _387) begin
        if (_385)
            _1577 <= _1576;
        else
            _1577 <= _118;
    end
    assign _1754 = _1577[3:0];
    assign _1756 = _1754 == _2441;
    assign _1765 = _1756 | _1764;
    assign _1752 = _1720 == _2455;
    assign _1748 = _1720 == _2036;
    assign _1749 = _1748 & _1740;
    assign _1746 = _1656 == _1716;
    assign _1750 = _1746 | _1749;
    assign _1753 = _1655 ? _1752 : _1750;
    assign _1744 = _1707 == _2455;
    always @(posedge _387) begin
        if (_385)
            _1738 <= _658;
        else
            _1738 <= _1699;
    end
    assign _1739 = { _2473,
                     _1738 };
    assign _1740 = _1653 < _1739;
    assign _1734 = _1707 == _2036;
    assign _1741 = _1734 & _1740;
    assign _1732 = _1656 == _1704;
    assign _1742 = _1732 | _1741;
    assign _1745 = _1655 ? _1744 : _1742;
    assign _1731 = _1608[104:103];
    always @* begin
        case (_1731)
        0:
            _1766 <= vdd;
        1:
            _1766 <= _1745;
        2:
            _1766 <= _1753;
        default:
            _1766 <= _1765;
        endcase
    end
    assign _120 = host_role;
    assign _3449 = _2284 ? _120 : _1548;
    assign _121 = _3449;
    always @(posedge _387) begin
        if (_385)
            _1548 <= _3146;
        else
            _1548 <= _121;
    end
    assign _1550 = _1548 == _2503;
    assign _1730 = ~ _1550;
    assign _1767 = _1730 | _1766;
    assign _1727 = _1608[62:62];
    assign _3453 = _953 ? _2191 : _3451;
    assign _3451 = _911 ? _2191 : _969;
    assign _3454 = _896 ? _3453 : _3451;
    assign _3456 = _710 ? _2189 : _3454;
    assign _3458 = _708 ? _2189 : _3456;
    assign _122 = _3458;
    always @(posedge _387) begin
        if (_385)
            _969 <= _2189;
        else
            _969 <= _122;
    end
    assign _3465 = _3464 ^ _127;
    assign _3466 = _3465 & _125;
    assign _3468 = _3466 == _2036;
    assign _3459 = ~ _278;
    assign _3469 = _3459 & _3468;
    assign _3471 = _3469 ? _2191 : _966;
    assign _3472 = _1095 ? _3471 : _966;
    assign _3473 = _953 ? _966 : _3472;
    assign _3474 = _896 ? _3473 : _966;
    assign _3476 = _710 ? _2189 : _3474;
    assign _3478 = _708 ? _2189 : _3476;
    assign _123 = _3478;
    always @(posedge _387) begin
        if (_385)
            _966 <= _2189;
        else
            _966 <= _123;
    end
    assign _125 = host_lane1_sync_mask;
    assign _127 = host_lane1_sync;
    assign _3516 = g_crc[31:16];
    assign _3517 = _3516 ^ _127;
    assign _3518 = _3517 & _125;
    assign _3520 = _3518 == _2036;
    assign _3491 = _944 == _3490;
    assign _3492 = ~ _3491;
    assign _3494 = _3485 ? _3493 : g_crc_bad;
    assign _3495 = _1095 ? _3494 : g_crc_bad;
    assign _3496 = _953 ? g_crc_bad : _3495;
    assign _3497 = _896 ? _3496 : g_crc_bad;
    assign _3499 = _710 ? _2189 : _3497;
    assign _128 = _3499;
    always @(posedge _387) begin
        if (_385)
            g_crc_bad <= _2189;
        else
            g_crc_bad <= _128;
    end
    assign _3493 = g_crc_bad | _3492;
    assign _3510 = ~ _3493;
    assign _3508 = 6'b000001;
    assign _3509 = g_left == _3508;
    assign _3511 = _3509 ? _3510 : _963;
    assign _3512 = _3485 ? _3511 : _963;
    assign _3513 = _1095 ? _3512 : _963;
    assign _3514 = _953 ? _963 : _3513;
    assign _3515 = _896 ? _3514 : _963;
    assign _3503 = ~ _708;
    assign _3501 = ~ _710;
    assign _3500 = _1125 & _278;
    assign _3502 = _3500 & _3501;
    assign _3504 = _3502 & _3503;
    assign _129 = _3504;
    always @(posedge _387) begin
        if (_385)
            g_resid_chk <= _2189;
        else
            g_resid_chk <= _129;
    end
    assign _3521 = g_resid_chk ? _3520 : _3515;
    assign _3523 = _710 ? _2189 : _3521;
    assign _3525 = _708 ? _2189 : _3523;
    assign _130 = _3525;
    always @(posedge _387) begin
        if (_385)
            _963 <= _2189;
        else
            _963 <= _130;
    end
    assign _3529 = _698 ? _2191 : _3527;
    assign _3527 = _656 ? _2191 : _979;
    assign _3530 = _641 ? _3529 : _3527;
    assign _3532 = _448 ? _2189 : _3530;
    assign _3534 = _446 ? _2189 : _3532;
    assign _131 = _3534;
    always @(posedge _387) begin
        if (_385)
            _979 <= _2189;
        else
            _979 <= _131;
    end
    assign _3541 = _3540 ^ _136;
    assign _3542 = _3541 & _134;
    assign _3544 = _3542 == _2036;
    assign _3535 = ~ _334;
    assign _3545 = _3535 & _3544;
    assign _3547 = _3545 ? _2191 : _976;
    assign _3548 = _982 ? _3547 : _976;
    assign _3549 = _698 ? _976 : _3548;
    assign _3550 = _641 ? _3549 : _976;
    assign _3552 = _448 ? _2189 : _3550;
    assign _3554 = _446 ? _2189 : _3552;
    assign _132 = _3554;
    always @(posedge _387) begin
        if (_385)
            _976 <= _2189;
        else
            _976 <= _132;
    end
    assign _134 = host_lane0_sync_mask;
    assign _136 = host_lane0_sync;
    assign _3592 = g_crc_0[31:16];
    assign _3593 = _3592 ^ _136;
    assign _3594 = _3593 & _134;
    assign _3596 = _3594 == _2036;
    assign _3567 = _689 == _3566;
    assign _3568 = ~ _3567;
    assign _3570 = _3561 ? _3569 : g_crc_bad_0;
    assign _3571 = _982 ? _3570 : g_crc_bad_0;
    assign _3572 = _698 ? g_crc_bad_0 : _3571;
    assign _3573 = _641 ? _3572 : g_crc_bad_0;
    assign _3575 = _448 ? _2189 : _3573;
    assign _137 = _3575;
    always @(posedge _387) begin
        if (_385)
            g_crc_bad_0 <= _2189;
        else
            g_crc_bad_0 <= _137;
    end
    assign _3569 = g_crc_bad_0 | _3568;
    assign _3586 = ~ _3569;
    assign _3585 = g_left_0 == _3508;
    assign _3587 = _3585 ? _3586 : _973;
    assign _3588 = _3561 ? _3587 : _973;
    assign _3589 = _982 ? _3588 : _973;
    assign _3590 = _698 ? _973 : _3589;
    assign _3591 = _641 ? _3590 : _973;
    assign _3579 = ~ _446;
    assign _3577 = ~ _448;
    assign _3576 = _1012 & _334;
    assign _3578 = _3576 & _3577;
    assign _3580 = _3578 & _3579;
    assign _138 = _3580;
    always @(posedge _387) begin
        if (_385)
            g_resid_chk_0 <= _2189;
        else
            g_resid_chk_0 <= _138;
    end
    assign _3597 = g_resid_chk_0 ? _3596 : _3591;
    assign _3599 = _448 ? _2189 : _3597;
    assign _3601 = _446 ? _2189 : _3599;
    assign _139 = _3601;
    always @(posedge _387) begin
        if (_385)
            _973 <= _2189;
        else
            _973 <= _139;
    end
    assign _141 = host_match_addr;
    assign _1540 = _141[6:0];
    assign _1539 = f_rx_sr[7:1];
    assign _1541 = _1539 == _1540;
    assign _1537 = f_rx_sr[7:7];
    assign _1535 = f_rx_sr[6:6];
    assign _1533 = f_rx_sr[5:5];
    assign _1531 = f_rx_sr[4:4];
    assign _1529 = f_rx_sr[3:3];
    assign _1527 = f_rx_sr[2:2];
    assign _1525 = f_rx_sr[1:1];
    assign _1524 = f_rx_sr[0:0];
    assign _1526 = _1524 ^ _1525;
    assign _1528 = _1526 ^ _1527;
    assign _1530 = _1528 ^ _1529;
    assign _1532 = _1530 ^ _1531;
    assign _1534 = _1532 ^ _1533;
    assign _1536 = _1534 ^ _1535;
    assign f_flag6 = _1536 ^ _1537;
    assign _1061 = 6'b100000;
    assign _3618 = 6'b000000;
    assign _3614 = _145 + _3508;
    assign _3612 = _145 - _3508;
    assign _3615 = _2935 ? _3614 : _3612;
    assign _2933 = _145 == _3618;
    assign _2942 = ~ _2933;
    assign _143 = host_rx_pop;
    assign _2943 = _143 & _2942;
    assign _2934 = ~ _1062;
    assign _3608 = ~ _3607;
    assign _3604 = _1209 | f_eng_push;
    assign _3602 = _1094 | _1173;
    assign _3603 = _1060 | _3602;
    assign _3605 = _3603 | _3604;
    assign _3609 = _3605 & _3608;
    assign f_rx_push = _3609;
    assign _2935 = f_rx_push & _2934;
    assign _3610 = _2935 ^ _2943;
    assign _3616 = _3610 ? _3615 : _145;
    always @(posedge _387) begin
        if (_385)
            _3619 <= _3618;
        else
            _3619 <= _3616;
    end
    assign _145 = _3619;
    assign _1062 = _145 == _1061;
    assign _1521 = f_rx_sr[0:0];
    assign _3836 = _1516[7:1];
    assign _3837 = { vdd,
                     _3836 };
    assign _3834 = _3826[7:7];
    assign _3833 = _3826[6:6];
    assign _3832 = _3826[5:5];
    assign _3831 = _3826[4:4];
    assign _3830 = _3826[3:3];
    assign _3829 = _3826[2:2];
    assign _3828 = _3826[1:1];
    assign _3827 = _3826[0:0];
    assign _3835 = { _3827,
                     _3828,
                     _3829,
                     _3830,
                     _3831,
                     _3832,
                     _3833,
                     _3834 };
    assign _3826 = _1523 ? _1083 : _3824;
    always @* begin
        case (_2147)
        0:
            _3838 <= _1516;
        1:
            _3838 <= _3826;
        2:
            _3838 <= _3835;
        default:
            _3838 <= _3837;
        endcase
    end
    assign _3839 = _2054 ? _3838 : _1516;
    assign _146 = _3839;
    always @(posedge _387) begin
        if (_385)
            _1516 <= _421;
        else
            _1516 <= _146;
    end
    assign _1517 = _1516[0:0];
    assign _3850 = 8'b00001000;
    assign _3849 = 8'b00000111;
    assign _3848 = _1511 - _1087;
    assign _3845 = _1603[30:29];
    assign _3843 = _1620[99:98];
    assign _3842 = _1614[99:98];
    assign _3841 = _1608[99:98];
    assign _3840 = _1236[99:98];
    always @* begin
        case (f_winner)
        0:
            _3844 <= _3840;
        1:
            _3844 <= _3841;
        2:
            _3844 <= _3842;
        default:
            _3844 <= _3843;
        endcase
    end
    assign _3846 = _1220 ? _3845 : _3844;
    always @* begin
        case (_3846)
        0:
            _3851 <= _1511;
        1:
            _3851 <= _3848;
        2:
            _3851 <= _3849;
        default:
            _3851 <= _3850;
        endcase
    end
    assign _3852 = _2054 ? _3851 : _1511;
    assign _147 = _3852;
    always @(posedge _387) begin
        if (_385)
            _1511 <= _421;
        else
            _1511 <= _147;
    end
    assign _1513 = _1511 == _421;
    assign _1725 = _1608[61:58];
    always @* begin
        case (_1725)
        0:
            _1726 <= vdd;
        1:
            _1726 <= _1513;
        2:
            _1726 <= _1517;
        3:
            _1726 <= _1521;
        4:
            _1726 <= _1523;
        5:
            _1726 <= _1062;
        6:
            _1726 <= f_flag6;
        7:
            _1726 <= _1541;
        8:
            _1726 <= _486;
        9:
            _1726 <= _973;
        10:
            _1726 <= _976;
        11:
            _1726 <= _979;
        12:
            _1726 <= _745;
        13:
            _1726 <= _963;
        14:
            _1726 <= _966;
        default:
            _1726 <= _969;
        endcase
    end
    assign _1728 = _1726 ^ _1727;
    assign _1720 = _1608[57:42];
    assign _1722 = _1720 == _2455;
    assign _1711 = _1657[57:42];
    assign _1712 = { gnd,
                     _1711 };
    assign _1713 = _1712 + _1700;
    always @(posedge _387) begin
        if (_385)
            _1716 <= _1993;
        else
            _1716 <= _1713;
    end
    assign _1717 = _1716 < _1656;
    assign _1718 = ~ _1717;
    assign _1707 = _1608[41:26];
    assign _1709 = _1707 == _2036;
    assign _1471 = _1467 + _699;
    assign _3867 = _1467 + _699;
    assign _3863 = _1467 == _2251;
    assign _3864 = ~ _3863;
    assign _3861 = _1253[0:0];
    assign _3865 = _3861 & _3864;
    assign _3868 = _3865 ? _3867 : _1467;
    assign _3858 = _1253[0:0];
    assign _3859 = ~ _3858;
    assign _3857 = f_chg_now[0:0];
    assign _3860 = _3857 & _3859;
    assign _3870 = _3860 ? _699 : _3868;
    assign _3854 = _1212 == _2503;
    assign _3856 = _3854 ? _658 : _1467;
    assign _3853 = _1212 == _2502;
    assign _3871 = _3853 ? _3870 : _3856;
    assign _148 = _3871;
    always @(posedge _387) begin
        if (_385)
            _1467 <= _658;
        else
            _1467 <= _148;
    end
    assign _1469 = _1467 == _2251;
    assign _1472 = _1469 ? _1467 : _1471;
    assign _1462 = _1253[0:0];
    assign _1463 = ~ _1462;
    assign _1461 = f_chg_now[0:0];
    assign _1464 = _1461 & _1463;
    assign _1474 = _1464 ? _699 : _1472;
    assign _1458 = f_changed_all[0:0];
    assign _1459 = f_in_fetch & _1458;
    assign _1475 = _1459 ? _1474 : _658;
    assign _1691 = _1661[0:0];
    assign _1693 = _1691 ? _1475 : _658;
    assign _1450 = _1446 + _699;
    assign _3886 = _1446 + _699;
    assign _3882 = _1446 == _2251;
    assign _3883 = ~ _3882;
    assign _3880 = _1253[1:1];
    assign _3884 = _3880 & _3883;
    assign _3887 = _3884 ? _3886 : _1446;
    assign _3877 = _1253[1:1];
    assign _3878 = ~ _3877;
    assign _3876 = f_chg_now[1:1];
    assign _3879 = _3876 & _3878;
    assign _3889 = _3879 ? _699 : _3887;
    assign _3873 = _1212 == _2503;
    assign _3875 = _3873 ? _658 : _1446;
    assign _3872 = _1212 == _2502;
    assign _3890 = _3872 ? _3889 : _3875;
    assign _149 = _3890;
    always @(posedge _387) begin
        if (_385)
            _1446 <= _658;
        else
            _1446 <= _149;
    end
    assign _1448 = _1446 == _2251;
    assign _1451 = _1448 ? _1446 : _1450;
    assign _1441 = _1253[1:1];
    assign _1442 = ~ _1441;
    assign _1440 = f_chg_now[1:1];
    assign _1443 = _1440 & _1442;
    assign _1453 = _1443 ? _699 : _1451;
    assign _1437 = f_changed_all[1:1];
    assign _1438 = f_in_fetch & _1437;
    assign _1454 = _1438 ? _1453 : _658;
    assign _1688 = _1661[1:1];
    assign _1690 = _1688 ? _1454 : _658;
    assign _1694 = _1690 < _1693;
    assign _1695 = _1694 ? _1693 : _1690;
    assign _1427 = _1423 + _699;
    assign _3905 = _1423 + _699;
    assign _3901 = _1423 == _2251;
    assign _3902 = ~ _3901;
    assign _3899 = _1253[2:2];
    assign _3903 = _3899 & _3902;
    assign _3906 = _3903 ? _3905 : _1423;
    assign _3896 = _1253[2:2];
    assign _3897 = ~ _3896;
    assign _3895 = f_chg_now[2:2];
    assign _3898 = _3895 & _3897;
    assign _3908 = _3898 ? _699 : _3906;
    assign _3892 = _1212 == _2503;
    assign _3894 = _3892 ? _658 : _1423;
    assign _3891 = _1212 == _2502;
    assign _3909 = _3891 ? _3908 : _3894;
    assign _150 = _3909;
    always @(posedge _387) begin
        if (_385)
            _1423 <= _658;
        else
            _1423 <= _150;
    end
    assign _1425 = _1423 == _2251;
    assign _1428 = _1425 ? _1423 : _1427;
    assign _1418 = _1253[2:2];
    assign _1419 = ~ _1418;
    assign _1417 = f_chg_now[2:2];
    assign _1420 = _1417 & _1419;
    assign _1430 = _1420 ? _699 : _1428;
    assign _1414 = f_changed_all[2:2];
    assign _1415 = f_in_fetch & _1414;
    assign _1431 = _1415 ? _1430 : _658;
    assign _1683 = _1661[2:2];
    assign _1685 = _1683 ? _1431 : _658;
    assign _1406 = _1402 + _699;
    assign _3924 = _1402 + _699;
    assign _3920 = _1402 == _2251;
    assign _3921 = ~ _3920;
    assign _3918 = _1253[3:3];
    assign _3922 = _3918 & _3921;
    assign _3925 = _3922 ? _3924 : _1402;
    assign _3915 = _1253[3:3];
    assign _3916 = ~ _3915;
    assign _3914 = f_chg_now[3:3];
    assign _3917 = _3914 & _3916;
    assign _3927 = _3917 ? _699 : _3925;
    assign _3911 = _1212 == _2503;
    assign _3913 = _3911 ? _658 : _1402;
    assign _3910 = _1212 == _2502;
    assign _3928 = _3910 ? _3927 : _3913;
    assign _151 = _3928;
    always @(posedge _387) begin
        if (_385)
            _1402 <= _658;
        else
            _1402 <= _151;
    end
    assign _1404 = _1402 == _2251;
    assign _1407 = _1404 ? _1402 : _1406;
    assign _1397 = _1253[3:3];
    assign _1398 = ~ _1397;
    assign _1396 = f_chg_now[3:3];
    assign _1399 = _1396 & _1398;
    assign _1409 = _1399 ? _699 : _1407;
    assign _1393 = f_changed_all[3:3];
    assign _1394 = f_in_fetch & _1393;
    assign _1410 = _1394 ? _1409 : _658;
    assign _1680 = _1661[3:3];
    assign _1682 = _1680 ? _1410 : _658;
    assign _1686 = _1682 < _1685;
    assign _1687 = _1686 ? _1685 : _1682;
    assign _1696 = _1687 < _1695;
    assign _1697 = _1696 ? _1695 : _1687;
    assign _1381 = _1377 + _699;
    assign _3943 = _1377 + _699;
    assign _3939 = _1377 == _2251;
    assign _3940 = ~ _3939;
    assign _3937 = _1253[4:4];
    assign _3941 = _3937 & _3940;
    assign _3944 = _3941 ? _3943 : _1377;
    assign _3934 = _1253[4:4];
    assign _3935 = ~ _3934;
    assign _3933 = f_chg_now[4:4];
    assign _3936 = _3933 & _3935;
    assign _3946 = _3936 ? _699 : _3944;
    assign _3930 = _1212 == _2503;
    assign _3932 = _3930 ? _658 : _1377;
    assign _3929 = _1212 == _2502;
    assign _3947 = _3929 ? _3946 : _3932;
    assign _152 = _3947;
    always @(posedge _387) begin
        if (_385)
            _1377 <= _658;
        else
            _1377 <= _152;
    end
    assign _1379 = _1377 == _2251;
    assign _1382 = _1379 ? _1377 : _1381;
    assign _1372 = _1253[4:4];
    assign _1373 = ~ _1372;
    assign _1371 = f_chg_now[4:4];
    assign _1374 = _1371 & _1373;
    assign _1384 = _1374 ? _699 : _1382;
    assign _1368 = f_changed_all[4:4];
    assign _1369 = f_in_fetch & _1368;
    assign _1385 = _1369 ? _1384 : _658;
    assign _1673 = _1661[4:4];
    assign _1675 = _1673 ? _1385 : _658;
    assign _1360 = _1356 + _699;
    assign _3962 = _1356 + _699;
    assign _3958 = _1356 == _2251;
    assign _3959 = ~ _3958;
    assign _3956 = _1253[5:5];
    assign _3960 = _3956 & _3959;
    assign _3963 = _3960 ? _3962 : _1356;
    assign _3953 = _1253[5:5];
    assign _3954 = ~ _3953;
    assign _3952 = f_chg_now[5:5];
    assign _3955 = _3952 & _3954;
    assign _3965 = _3955 ? _699 : _3963;
    assign _3949 = _1212 == _2503;
    assign _3951 = _3949 ? _658 : _1356;
    assign _3948 = _1212 == _2502;
    assign _3966 = _3948 ? _3965 : _3951;
    assign _153 = _3966;
    always @(posedge _387) begin
        if (_385)
            _1356 <= _658;
        else
            _1356 <= _153;
    end
    assign _1358 = _1356 == _2251;
    assign _1361 = _1358 ? _1356 : _1360;
    assign _1351 = _1253[5:5];
    assign _1352 = ~ _1351;
    assign _1350 = f_chg_now[5:5];
    assign _1353 = _1350 & _1352;
    assign _1363 = _1353 ? _699 : _1361;
    assign _1347 = f_changed_all[5:5];
    assign _1348 = f_in_fetch & _1347;
    assign _1364 = _1348 ? _1363 : _658;
    assign _1670 = _1661[5:5];
    assign _1672 = _1670 ? _1364 : _658;
    assign _1676 = _1672 < _1675;
    assign _1677 = _1676 ? _1675 : _1672;
    assign _1337 = _1333 + _699;
    assign _3981 = _1333 + _699;
    assign _3977 = _1333 == _2251;
    assign _3978 = ~ _3977;
    assign _3975 = _1253[6:6];
    assign _3979 = _3975 & _3978;
    assign _3982 = _3979 ? _3981 : _1333;
    assign _3972 = _1253[6:6];
    assign _3973 = ~ _3972;
    assign _3971 = f_chg_now[6:6];
    assign _3974 = _3971 & _3973;
    assign _3984 = _3974 ? _699 : _3982;
    assign _3968 = _1212 == _2503;
    assign _3970 = _3968 ? _658 : _1333;
    assign _3967 = _1212 == _2502;
    assign _3985 = _3967 ? _3984 : _3970;
    assign _154 = _3985;
    always @(posedge _387) begin
        if (_385)
            _1333 <= _658;
        else
            _1333 <= _154;
    end
    assign _1335 = _1333 == _2251;
    assign _1338 = _1335 ? _1333 : _1337;
    assign _1328 = _1253[6:6];
    assign _1329 = ~ _1328;
    assign _1327 = f_chg_now[6:6];
    assign _1330 = _1327 & _1329;
    assign _1340 = _1330 ? _699 : _1338;
    assign _1324 = f_changed_all[6:6];
    assign _1325 = f_in_fetch & _1324;
    assign _1341 = _1325 ? _1340 : _658;
    assign _1665 = _1661[6:6];
    assign _1667 = _1665 ? _1341 : _658;
    assign _1316 = _1312 + _699;
    assign _4000 = _1312 + _699;
    assign _3996 = _1312 == _2251;
    assign _3997 = ~ _3996;
    assign _3994 = _1253[7:7];
    assign _3998 = _3994 & _3997;
    assign _4001 = _3998 ? _4000 : _1312;
    assign _3991 = _1253[7:7];
    assign _3992 = ~ _3991;
    assign _3990 = f_chg_now[7:7];
    assign _3993 = _3990 & _3992;
    assign _4003 = _3993 ? _699 : _4001;
    assign _3987 = _1212 == _2503;
    assign _3989 = _3987 ? _658 : _1312;
    assign _3986 = _1212 == _2502;
    assign _4004 = _3986 ? _4003 : _3989;
    assign _155 = _4004;
    always @(posedge _387) begin
        if (_385)
            _1312 <= _658;
        else
            _1312 <= _155;
    end
    assign _1314 = _1312 == _2251;
    assign _1317 = _1314 ? _1312 : _1316;
    assign _1307 = _1253[7:7];
    assign _1308 = ~ _1307;
    assign _1306 = f_chg_now[7:7];
    assign _1309 = _1306 & _1308;
    assign _1319 = _1309 ? _699 : _1317;
    assign _1303 = f_changed_all[7:7];
    assign _1304 = f_in_fetch & _1303;
    assign _1320 = _1304 ? _1319 : _658;
    assign _1661 = _1657[23:16];
    assign _1662 = _1661[7:7];
    assign _1664 = _1662 ? _1320 : _658;
    assign _1668 = _1664 < _1667;
    assign _1669 = _1668 ? _1667 : _1664;
    assign _1678 = _1669 < _1677;
    assign _1679 = _1678 ? _1677 : _1669;
    assign _1698 = _1679 < _1697;
    assign _1699 = _1698 ? _1697 : _1679;
    assign _1700 = { _1938,
                     _1699 };
    assign _4007 = f_beat == _699;
    assign _4008 = _4007 ? _379 : _1234;
    assign _4005 = _1212 == _2502;
    assign _4009 = _4005 ? _4008 : _1234;
    assign _156 = _4009;
    always @(posedge _387) begin
        if (_385)
            _1234 <= _1224;
        else
            _1234 <= _156;
    end
    assign _1292 = f_beat == _699;
    assign _1293 = f_in_fetch & _1292;
    assign _1294 = _1293 ? _379 : _1234;
    assign _4012 = f_beat == _660;
    assign _4013 = _4012 ? _379 : _1231;
    assign _4010 = _1212 == _2502;
    assign _4014 = _4010 ? _4013 : _1231;
    assign _157 = _4014;
    always @(posedge _387) begin
        if (_385)
            _1231 <= _1224;
        else
            _1231 <= _157;
    end
    assign _1288 = f_beat == _660;
    assign _1289 = f_in_fetch & _1288;
    assign _1290 = _1289 ? _379 : _1231;
    assign _4017 = f_beat == _2257;
    assign _4018 = _4017 ? _379 : _1228;
    assign _4015 = _1212 == _2502;
    assign _4019 = _4015 ? _4018 : _1228;
    assign _158 = _4019;
    always @(posedge _387) begin
        if (_385)
            _1228 <= _1224;
        else
            _1228 <= _158;
    end
    assign _1284 = f_beat == _2257;
    assign _1285 = f_in_fetch & _1284;
    assign _1286 = _1285 ? _379 : _1228;
    assign _5290 = f_pkt_g0 | f_pkt_g1;
    assign _5291 = _5290 | f_pkt_gh;
    assign _5289 = f_fetch_rd | f_sweeping;
    assign _5292 = _5289 | _5291;
    assign _5284 = f_store_we | f_rmw_go;
    assign _160 = host_rec_wdata;
    assign _5280 = _379[7:0];
    assign _5277 = _4494[3:0];
    assign _5279 = _5277 == _2441;
    assign _5281 = _5279 ? _5205 : _5280;
    assign _5275 = _379[15:8];
    assign _5272 = _4494[3:0];
    assign _5274 = _5272 == _2870;
    assign _5276 = _5274 ? _5205 : _5275;
    assign _5270 = _379[23:16];
    assign _5268 = 4'b0010;
    assign _5267 = _4494[3:0];
    assign _5269 = _5267 == _5268;
    assign _5271 = _5269 ? _5205 : _5270;
    assign _5265 = _379[31:24];
    assign _5263 = 4'b0011;
    assign _5262 = _4494[3:0];
    assign _5264 = _5262 == _5263;
    assign _5266 = _5264 ? _5205 : _5265;
    assign _5260 = _379[39:32];
    assign _5258 = 4'b0100;
    assign _5257 = _4494[3:0];
    assign _5259 = _5257 == _5258;
    assign _5261 = _5259 ? _5205 : _5260;
    assign _5255 = _379[47:40];
    assign _5253 = 4'b0101;
    assign _5252 = _4494[3:0];
    assign _5254 = _5252 == _5253;
    assign _5256 = _5254 ? _5205 : _5255;
    assign _5250 = _379[55:48];
    assign _5248 = 4'b0110;
    assign _5247 = _4494[3:0];
    assign _5249 = _5247 == _5248;
    assign _5251 = _5249 ? _5205 : _5250;
    assign _5245 = _379[63:56];
    assign _5243 = 4'b0111;
    assign _5242 = _4494[3:0];
    assign _5244 = _5242 == _5243;
    assign _5246 = _5244 ? _5205 : _5245;
    assign _5240 = _379[71:64];
    assign _5237 = _4494[3:0];
    assign _5239 = _5237 == _2098;
    assign _5241 = _5239 ? _5205 : _5240;
    assign _5235 = _379[79:72];
    assign _5233 = 4'b1001;
    assign _5232 = _4494[3:0];
    assign _5234 = _5232 == _5233;
    assign _5236 = _5234 ? _5205 : _5235;
    assign _5230 = _379[87:80];
    assign _5228 = 4'b1010;
    assign _5227 = _4494[3:0];
    assign _5229 = _5227 == _5228;
    assign _5231 = _5229 ? _5205 : _5230;
    assign _5225 = _379[95:88];
    assign _5223 = 4'b1011;
    assign _5222 = _4494[3:0];
    assign _5224 = _5222 == _5223;
    assign _5226 = _5224 ? _5205 : _5225;
    assign _5220 = _379[103:96];
    assign _5218 = 4'b1100;
    assign _5217 = _4494[3:0];
    assign _5219 = _5217 == _5218;
    assign _5221 = _5219 ? _5205 : _5220;
    assign _5215 = _379[111:104];
    assign _5213 = 4'b1101;
    assign _5212 = _4494[3:0];
    assign _5214 = _5212 == _5213;
    assign _5216 = _5214 ? _5205 : _5215;
    assign _5210 = _379[119:112];
    assign _5208 = 4'b1110;
    assign _5207 = _4494[3:0];
    assign _5209 = _5207 == _5208;
    assign _5211 = _5209 ? _5205 : _5210;
    assign _162 = host_pkt_wdata;
    assign _4027 = _4023 ? _162 : _4026;
    assign _163 = _4027;
    always @(posedge _387) begin
        if (_385)
            _4026 <= _421;
        else
            _4026 <= _163;
    end
    assign _4040 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _164 = _4040;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wd1 <= _421;
        else
            f_pkt_wd1 <= _164;
    end
    assign _4053 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _165 = _4053;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wd0 <= _421;
        else
            f_pkt_wd0 <= _165;
    end
    always @* begin
        case (_2320)
        0:
            _5205 <= f_pkt_wd0;
        1:
            _5205 <= f_pkt_wd1;
        2:
            _5205 <= _4026;
        default:
            _5205 <= _4026;
        endcase
    end
    assign _5204 = _379[127:120];
    assign _5202 = 4'b1111;
    assign _5201 = _4494[3:0];
    assign _5203 = _5201 == _5202;
    assign _5206 = _5203 ? _5205 : _5204;
    assign _5282 = { _5206,
                     _5211,
                     _5216,
                     _5221,
                     _5226,
                     _5231,
                     _5236,
                     _5241,
                     _5246,
                     _5251,
                     _5256,
                     _5261,
                     _5266,
                     _5271,
                     _5276,
                     _5281 };
    assign _5283 = f_store_we ? _160 : _5282;
    always @(posedge _387) begin
        if (_5284)
            _5285[_5200] <= _5283;
    end
    assign _5198 = f_beat[1:0];
    assign _167 = host_start_loc;
    assign _4066 = _1620[110:105];
    assign _4065 = _1614[110:105];
    assign _4064 = _1608[110:105];
    assign _4063 = _1236[110:105];
    always @* begin
        case (f_winner)
        0:
            _4067 <= _4063;
        1:
            _4067 <= _4064;
        2:
            _4067 <= _4065;
        default:
            _4067 <= _4066;
        endcase
    end
    assign _4068 = _4067 == _2120;
    assign _4069 = ~ _4068;
    assign _4070 = _4069 ? _4067 : _2120;
    assign _169 = host_recover_loc;
    assign _4057 = _2284 ? _169 : _4056;
    assign _170 = _4057;
    always @(posedge _387) begin
        if (_385)
            _4056 <= _3618;
        else
            _4056 <= _170;
    end
    assign f_policy = _1603[59:58];
    assign _4060 = f_policy == _2503;
    assign _4061 = _4060 ? _4056 : _2120;
    assign _4062 = f_viol_now ? _4061 : _2120;
    assign _4071 = _2053 ? _4070 : _4062;
    assign _4058 = _1212 == _2503;
    assign _4072 = _4058 ? _4071 : _2120;
    assign _4073 = _2284 ? _167 : _4072;
    assign _171 = _4073;
    always @(posedge _387) begin
        if (_385)
            _2120 <= _3618;
        else
            _2120 <= _171;
    end
    assign _5199 = { _2120,
                     _5198 };
    assign _4077 = f_sw_cnt + _3318;
    assign _4075 = _3305 ? _2473 : f_sw_cnt;
    assign _4078 = f_sweeping ? _4077 : _4075;
    assign _172 = _4078;
    always @(posedge _387) begin
        if (_385)
            f_sw_cnt <= _2473;
        else
            f_sw_cnt <= _172;
    end
    assign _5196 = f_sw_cnt[11:4];
    assign _174 = host_rec_waddr;
    always @* begin
        case (_2320)
        0:
            _4494 <= f_pkt_wa0;
        1:
            _4494 <= f_pkt_wa1;
        2:
            _4494 <= _4091;
        default:
            _4494 <= _4091;
        endcase
    end
    assign _4491 = f_pkt_addr0[11:0];
    assign _4082 = f_pkt_addr0[11:0];
    assign _4083 = f_pkt_acc0 ? _4082 : f_pkt_wa0;
    assign _175 = _4083;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wa0 <= _2518;
        else
            f_pkt_wa0 <= _175;
    end
    assign _4492 = f_pkt_tx_req0 ? _4491 : f_pkt_wa0;
    assign _4488 = f_pkt_addr1[11:0];
    assign _4087 = f_pkt_addr1[11:0];
    assign _4088 = f_pkt_acc1 ? _4087 : f_pkt_wa1;
    assign _176 = _4088;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wa1 <= _2518;
        else
            f_pkt_wa1 <= _176;
    end
    assign _4489 = f_pkt_tx_req1 ? _4488 : f_pkt_wa1;
    assign _4092 = _4023 ? _179 : _4091;
    assign _177 = _4092;
    always @(posedge _387) begin
        if (_385)
            _4091 <= _2518;
        else
            _4091 <= _177;
    end
    assign _4490 = f_pkt_g1 ? _4489 : _4091;
    assign _4493 = f_pkt_g0 ? _4492 : _4490;
    assign _2316 = ~ _2315;
    assign _4157 = _2320 == _2503;
    assign _4158 = f_rmw_go & _4157;
    assign _4154 = ~ _4095;
    assign _4155 = f_pkt_gh & _4154;
    assign _4159 = _4155 | _4158;
    assign _4161 = _4159 ? _2189 : _4148;
    assign _4022 = ~ f_sweeping;
    assign _179 = host_pkt_addr;
    assign _2241 = { gnd,
                     _179 };
    assign _2244 = _2241 < _2243;
    assign _2245 = _181 & _2244;
    assign _181 = host_pkt_we;
    assign _4096 = _4023 ? _181 : _4095;
    assign _182 = _4096;
    always @(posedge _387) begin
        if (_385)
            _4095 <= _2189;
        else
            _4095 <= _182;
    end
    assign _4150 = ~ _4095;
    assign _4151 = f_pkt_gh & _4150;
    assign _183 = _4151;
    always @(posedge _387) begin
        if (_385)
            _419 <= _2189;
        else
            _419 <= _183;
    end
    assign _4152 = _4148 | _419;
    assign _184 = _4152;
    assign _2246 = _184 | _2245;
    assign _2247 = _186 & _2246;
    assign _4020 = ~ _2247;
    assign _186 = host_pkt_req;
    assign _4021 = _186 & _4020;
    assign _4023 = _4021 & _4022;
    assign _4163 = _4023 ? _2191 : _4161;
    assign _4165 = f_spec_we ? _2189 : _4163;
    assign _187 = _4165;
    always @(posedge _387) begin
        if (_385)
            _4148 <= _2189;
        else
            _4148 <= _187;
    end
    assign _4143 = f_pkt_tx_req1 | _4142;
    assign _4144 = ~ _4143;
    assign _4120 = f_pkt_tx_req0 | _4119;
    assign _4121 = ~ _4120;
    assign _4122 = _4099 & _4121;
    assign _4145 = _4122 & _4144;
    assign f_pkt_gh = _4145 & _4148;
    assign _5190 = f_pkt_gh & _4095;
    assign _5188 = f_pkt_g1 & _4142;
    assign _4115 = ~ _4114;
    assign _4110 = ~ _4109;
    assign _5170 = ~ _366;
    assign _5171 = _371 & _5170;
    assign _5172 = _5171 | _1017;
    assign _5175 = _5172 ? _2502 : _2503;
    assign _5163 = ~ _1039;
    assign _5164 = _1031 & _5163;
    assign _5165 = _486 | _5164;
    assign _5166 = _5165 | _5155;
    assign _5168 = _5166 ? _2503 : _5162;
    assign _5149 = g_run_0 + _699;
    assign _5146 = g_run_0 + _699;
    assign _5142 = vdd == g_last_0;
    assign _5140 = g_run_0 == _658;
    assign _5141 = ~ _5140;
    assign _5143 = _5141 & _5142;
    assign _5147 = _5143 ? _5146 : _699;
    assign _5138 = _348 == _2503;
    assign _5150 = _5138 ? _5149 : _5147;
    assign _5151 = _5150 == _197;
    assign _5132 = g_run_0 + _699;
    assign _5128 = gnd == g_last_0;
    assign _5126 = g_run_0 == _658;
    assign _5127 = ~ _5126;
    assign _5129 = _5127 & _5128;
    assign _5133 = _5129 ? _5132 : _699;
    assign _5124 = _348 == _2503;
    assign _5135 = _5124 ? _658 : _5133;
    assign _5136 = _5135 == _197;
    assign _5152 = _689 ? _5151 : _5136;
    assign _5153 = _666 & _5152;
    assign _5154 = ~ _5153;
    assign _5120 = g_left_0 == _3508;
    assign _5118 = g_left_0 == _3618;
    assign _5121 = _3561 ? _5120 : _5118;
    assign _5113 = g_cnt_0 + _5357;
    assign _5114 = _5113 == _995;
    assign _5111 = g_cnt_0 == _995;
    assign _5115 = _997 ? _5114 : _5111;
    assign _5109 = ~ _698;
    assign _5110 = _641 & _5109;
    assign _5116 = _5110 & _5115;
    assign _5122 = _5116 & _5121;
    assign _5155 = _5122 & _5154;
    assign _5157 = _5155 ? _2418 : _5108;
    assign _5159 = _698 ? _3146 : _5157;
    assign _5105 = _1039 ? _5103 : _2418;
    assign _5099 = _478 & _476;
    assign _5101 = _5099 ? _2503 : g_mode_0;
    assign _5103 = _1019 ? _2503 : _5101;
    assign _5106 = _1031 ? _5105 : _5103;
    assign _4196 = _1039 ? _4195 : _4168;
    assign _4197 = _1031 ? _4196 : _4168;
    assign _188 = _4197;
    always @(posedge _387) begin
        if (_385)
            _4168 <= _2189;
        else
            _4168 <= _188;
    end
    assign _4209 = ~ _4195;
    assign _4207 = ~ f_lane0_out;
    assign _4208 = _4195 ? f_lane0_out : _4207;
    always @* begin
        case (_362)
        0:
            _4210 <= _4195;
        1:
            _4210 <= _4208;
        2:
            _4210 <= _4209;
        default:
            _4210 <= _4195;
        endcase
    end
    assign _4211 = _1039 ? _4210 : _2191;
    assign _4212 = _1031 ? _4211 : f_lane0_out;
    assign _4204 = ~ _1030;
    assign _4201 = _362 == _2503;
    assign _4198 = ~ _371;
    assign _4199 = _453 & _4198;
    assign _4202 = _4199 & _4201;
    assign _4203 = _4202 & _640;
    assign _4205 = _4203 & _4204;
    assign _4213 = _4205 ? _4168 : _4212;
    assign _4215 = _656 ? _2191 : _4213;
    assign _4217 = _1014 ? _2191 : _4215;
    assign _4219 = _448 ? _2191 : _4217;
    assign _4221 = _446 ? _2191 : _4219;
    assign _189 = _4221;
    always @(posedge _387) begin
        if (_385)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _189;
    end
    assign _654 = _469 == f_lane0_out;
    assign _655 = ~ _654;
    assign _648 = _362 == _2503;
    assign _649 = ~ _648;
    assign _645 = ~ _366;
    assign _191 = host_lane0_readback;
    assign _642 = ~ _371;
    assign _643 = _453 & _642;
    assign _644 = _643 & _191;
    assign _646 = _644 & _645;
    assign _650 = _646 & _649;
    assign _651 = _650 & _640;
    assign _656 = _651 & _655;
    assign _5108 = _656 ? _3146 : _5106;
    assign _618 = _612 == _2036;
    assign _615 = _533 == _612;
    assign _606 = _360[15:2];
    assign _607 = { _3146,
                    _606 };
    assign _603 = _360[15:1];
    assign _604 = { _2189,
                    _603 };
    assign _608 = _604 + _607;
    assign _600 = _360[15:1];
    assign _601 = { _2189,
                    _600 };
    assign _598 = _371 & _480;
    assign _609 = _598 ? _608 : _601;
    always @(posedge _387) begin
        if (_385)
            _612 <= _2036;
        else
            _612 <= _609;
    end
    assign _613 = g_ph_0 == _612;
    assign _597 = ~ _596;
    assign _614 = _597 & _613;
    assign _589 = ~ g_hoff_0;
    assign _566 = _563[17:0];
    assign _562 = 19'b0000000000000000000;
    assign _560 = _496 + _498;
    always @(posedge _387) begin
        if (_385)
            _563 <= _562;
        else
            _563 <= _560;
    end
    assign _564 = _563[18:18];
    assign _565 = ~ _564;
    assign _567 = { _565,
                    _566 };
    assign _558 = _550[17:0];
    assign _556 = _550[18:18];
    assign _557 = ~ _556;
    assign _559 = { _557,
                    _558 };
    assign _568 = _559 < _567;
    assign _553 = _550[17:0];
    assign _548 = ~ _527;
    assign _547 = ~ _546;
    assign _549 = _547 & _548;
    assign _543 = { gnd,
                    g_ph_0 };
    assign _536 = g_ph_0 == _2036;
    assign _537 = { _536,
                    _536 };
    assign _538 = { _537,
                    _537 };
    assign _539 = { _538,
                    _538 };
    assign _540 = { _539,
                    _539 };
    assign _541 = { _540,
                    _536 };
    assign _534 = { gnd,
                    _533 };
    assign _542 = _534 | _541;
    assign _526 = ~ _525;
    assign _5095 = ~ g_hoff_0;
    assign _5092 = _478 & _476;
    assign _5093 = _5092 & _480;
    assign _5094 = _5093 ? _525 : g_hoff_0;
    assign _592 = _576 < g_ph_0;
    assign _593 = ~ _592;
    assign _533 = g_ph_0 - _5357;
    assign _5078 = g_ph_0 + _5357;
    assign _5079 = _596 ? _5078 : g_ph_0;
    assign _5080 = _590 ? _533 : _5079;
    assign _5082 = _483 ? _2036 : _5080;
    assign _5084 = _5082 + _5357;
    assign _4253 = _4249 == _1993;
    assign _4245 = { gnd,
                     _360 };
    always @(posedge _387) begin
        if (_385)
            _4248 <= _1993;
        else
            _4248 <= _4245;
    end
    assign _4240 = 17'b00000000000000001;
    assign _4239 = { gnd,
                     _360 };
    assign _4241 = _4239 - _4240;
    always @(posedge _387) begin
        if (_385)
            _4244 <= _1993;
        else
            _4244 <= _4241;
    end
    assign _193 = host_lane0_div_frac;
    assign _4257 = { gnd,
                     _193 };
    assign _4259 = _4258[7:0];
    assign _4260 = _4255 ? _4259 : _4230;
    assign _4261 = _4227 ? _4260 : _4230;
    assign _4263 = _448 ? _421 : _4261;
    assign _194 = _4263;
    always @(posedge _387) begin
        if (_385)
            _4230 <= _421;
        else
            _4230 <= _194;
    end
    assign _4256 = { gnd,
                     _4230 };
    assign _4258 = _4256 + _4257;
    assign _4264 = _4258[8:8];
    assign _4265 = _4255 ? _4264 : g_extra;
    assign _4266 = _4227 ? _4265 : g_extra;
    assign _4268 = _448 ? _2189 : _4266;
    assign _195 = _4268;
    always @(posedge _387) begin
        if (_385)
            g_extra <= _2189;
        else
            g_extra <= _195;
    end
    assign _4249 = g_extra ? _4248 : _4244;
    assign _4235 = { gnd,
                     g_ph_0 };
    assign _4250 = _4235 == _4249;
    assign _4233 = ~ _596;
    assign _4232 = ~ _590;
    assign _4234 = _4232 & _4233;
    assign _4251 = _4234 & _4250;
    assign _4254 = _483 ? _4253 : _4251;
    assign _4231 = ~ _366;
    assign _4255 = _4231 & _4254;
    assign _5086 = _4255 ? _2036 : _5084;
    assign _4226 = ~ _366;
    assign _5075 = ~ _2359;
    assign _5068 = _4114 ? _2191 : _4109;
    assign _2164 = ~ _2163;
    assign _2157 = g_bitpos_0 == _658;
    assign _197 = host_lane0_stuff_len;
    assign _5057 = g_run_0 + _699;
    assign _5058 = _689 ? _5057 : _658;
    assign _5053 = g_run_0 + _699;
    assign _5049 = _689 == g_last_0;
    assign _5047 = g_run_0 == _658;
    assign _5048 = ~ _5047;
    assign _5050 = _5048 & _5049;
    assign _5054 = _5050 ? _5053 : _699;
    assign _5045 = _348 == _2503;
    assign _5059 = _5045 ? _5058 : _5054;
    assign _5060 = _698 ? _5043 : _5059;
    assign _5039 = g_run_0 + _699;
    assign _5040 = _4195 ? _5039 : _658;
    assign _5035 = g_run_0 + _699;
    assign _5031 = _4195 == g_last_0;
    assign _5029 = g_run_0 == _658;
    assign _5030 = ~ _5029;
    assign _5032 = _5030 & _5031;
    assign _5036 = _5032 ? _5035 : _699;
    assign _5027 = _348 == _2503;
    assign _5041 = _5027 ? _5040 : _5036;
    assign _4284 = _4283 ? _4281 : g_lim;
    assign _4285 = g_len_cap ? _4284 : g_lim;
    assign _198 = _4285;
    always @(posedge _387) begin
        if (_385)
            g_lim <= _421;
        else
            g_lim <= _198;
    end
    assign _994 = { _421,
                    g_lim };
    assign _200 = host_lane0_frame_bits;
    assign _3539 = g_sr[14:0];
    assign _3540 = { _3539,
                     _689 };
    assign _4286 = _982 ? _3540 : g_sr;
    assign _4287 = _698 ? g_sr : _4286;
    assign _4288 = _641 ? _4287 : g_sr;
    assign _4290 = _448 ? _2036 : _4288;
    assign _201 = _4290;
    always @(posedge _387) begin
        if (_385)
            g_sr <= _2036;
        else
            g_sr <= _201;
    end
    assign _4276 = g_sr[3:0];
    assign _203 = host_lane0_len_max;
    assign _4277 = _203 < _4276;
    assign _4278 = _4277 ? _203 : _4276;
    assign _4280 = { _2189,
                     _4278,
                     _658 };
    assign _4274 = { _3146,
                     _325 };
    assign _4281 = _4274 + _4280;
    assign _4282 = { _421,
                     _4281 };
    assign _4283 = _4282 < _200;
    assign _4311 = _4283 ? _2191 : g_len_known;
    assign _4297 = g_cnt_0[5:0];
    assign _4298 = _4297 == _332;
    assign _4293 = g_cnt_0[15:6];
    assign _4295 = _4293 == _2470;
    assign _4291 = ~ _334;
    assign _205 = host_lane0_len_en;
    assign _4292 = _205 & _4291;
    assign _4296 = _4292 & _4295;
    assign _4299 = _4296 & _4298;
    assign _4301 = _4299 ? _2191 : g_len_cap;
    assign _4302 = _997 ? _4301 : g_len_cap;
    assign _4303 = _982 ? _4302 : g_len_cap;
    assign _4304 = _698 ? g_len_cap : _4303;
    assign _4305 = _641 ? _4304 : g_len_cap;
    assign _4307 = g_len_cap ? _2189 : _4305;
    assign _4309 = _448 ? _2189 : _4307;
    assign _206 = _4309;
    always @(posedge _387) begin
        if (_385)
            g_len_cap <= _2189;
        else
            g_len_cap <= _206;
    end
    assign _4312 = g_len_cap ? _4311 : g_len_known;
    assign _4314 = _448 ? _2189 : _4312;
    assign _207 = _4314;
    always @(posedge _387) begin
        if (_385)
            g_len_known <= _2189;
        else
            g_len_known <= _207;
    end
    assign _995 = g_len_known ? _994 : _200;
    assign _5019 = g_cnt_0 + _5357;
    assign _5020 = _997 ? _5019 : _5017;
    assign _5021 = _982 ? _5020 : _5017;
    assign _4994 = _698 ? _4993 : _689;
    assign _4192 = _4184[7:7];
    assign _4191 = _4184[6:6];
    assign _4190 = _4184[5:5];
    assign _4189 = _4184[4:4];
    assign _4188 = _4184[3:3];
    assign _4187 = _4184[2:2];
    assign _4186 = _4184[1:1];
    assign _4182 = _4174[7:7];
    assign _4181 = _4174[6:6];
    assign _4180 = _4174[5:5];
    assign _4179 = _4174[4:4];
    assign _4178 = _4174[3:3];
    assign _4177 = _4174[2:2];
    assign _4176 = _4174[1:1];
    assign _4325 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4327 = _4322 ? _2189 : _4325;
    assign _4329 = _4320 ? _2189 : _4327;
    assign _208 = _4329;
    always @(posedge _387) begin
        if (_385)
            _4114 <= _2189;
        else
            _4114 <= _208;
    end
    assign _4333 = _4114 ? _442 : _4332;
    assign _209 = _4333;
    always @(posedge _387) begin
        if (_385)
            _4332 <= _421;
        else
            _4332 <= _209;
    end
    assign _210 = _4332;
    assign _4169 = ~ _371;
    assign _4170 = _373 & _4169;
    assign _4171 = _4170 ? _210 : _3824;
    assign _211 = _4109;
    assign _2162 = ~ _211;
    assign _4900 = _320 + _3508;
    assign _4898 = _320 - _3508;
    assign _4901 = _3630 ? _4900 : _4898;
    assign _1064 = _320 == _1061;
    assign _3629 = ~ _1064;
    assign _3626 = ~ _318;
    assign _213 = host_tx_push;
    assign _3627 = _213 & _3626;
    assign _4894 = _4570 ? _1094 : _2189;
    assign _1171 = _300 & _314;
    assign _1172 = ~ _1171;
    assign _1165 = ~ _1125;
    assign _1159 = g_bitpos + _699;
    assign _1154 = ~ _926;
    assign g_tx_bit = _1144 & _1152;
    assign _1155 = g_tx_bit & _1154;
    assign _1156 = _1155 & g_data_left;
    assign _1157 = _1119 | _1156;
    assign _1160 = _1157 ? _1159 : g_bitpos;
    assign _1162 = _1160 == _658;
    assign _1163 = ~ _1162;
    assign _1128 = _1127 & _314;
    assign _1164 = _1128 & _1163;
    assign _1166 = _1164 & _1165;
    always @(posedge _387) begin
        if (_385)
            _1169 <= _2189;
        else
            _1169 <= _1166;
    end
    assign _1124 = g_bitpos == _2251;
    assign _1115 = g_cnt[5:0];
    assign _1116 = _1115 < _229;
    assign _1117 = ~ _1116;
    assign _1111 = g_cnt[15:6];
    assign _1113 = _1111 == _2470;
    assign _1114 = ~ _1113;
    assign _1118 = _1114 | _1117;
    assign _4882 = ~ _310;
    assign _4883 = _314 & _4882;
    assign _4884 = _4883 | _1130;
    assign _4887 = _4884 ? _2502 : _2503;
    assign _4875 = ~ _1152;
    assign _4876 = _1144 & _4875;
    assign _4877 = _745 | _4876;
    assign _4878 = _4877 | _4867;
    assign _4880 = _4878 ? _2503 : _4874;
    assign _4861 = g_run + _699;
    assign _4858 = g_run + _699;
    assign _4854 = vdd == g_last;
    assign _4852 = g_run == _658;
    assign _4853 = ~ _4852;
    assign _4855 = _4853 & _4854;
    assign _4859 = _4855 ? _4858 : _699;
    assign _4850 = _292 == _2503;
    assign _4862 = _4850 ? _4861 : _4859;
    assign _4863 = _4862 == _221;
    assign _4844 = g_run + _699;
    assign _4840 = gnd == g_last;
    assign _4838 = g_run == _658;
    assign _4839 = ~ _4838;
    assign _4841 = _4839 & _4840;
    assign _4845 = _4841 ? _4844 : _699;
    assign _4836 = _292 == _2503;
    assign _4847 = _4836 ? _658 : _4845;
    assign _4848 = _4847 == _221;
    assign _4864 = _944 ? _4863 : _4848;
    assign _4865 = _921 & _4864;
    assign _4866 = ~ _4865;
    assign _4832 = g_left == _3508;
    assign _4830 = g_left == _3618;
    assign _4833 = _3485 ? _4832 : _4830;
    assign _4825 = g_cnt + _5357;
    assign _4826 = _4825 == _1108;
    assign _4823 = g_cnt == _1108;
    assign _4827 = _1110 ? _4826 : _4823;
    assign _4821 = ~ _953;
    assign _4822 = _896 & _4821;
    assign _4828 = _4822 & _4827;
    assign _4834 = _4828 & _4833;
    assign _4867 = _4834 & _4866;
    assign _4869 = _4867 ? _2418 : _4820;
    assign _4871 = _953 ? _3146 : _4869;
    assign _4817 = _1152 ? _4815 : _2418;
    assign _4811 = _737 & _735;
    assign _4813 = _4811 ? _2503 : g_mode;
    assign _4815 = _1132 ? _2503 : _4813;
    assign _4818 = _1144 ? _4817 : _4815;
    assign _4364 = _1152 ? _4363 : _4336;
    assign _4365 = _1144 ? _4364 : _4336;
    assign _214 = _4365;
    always @(posedge _387) begin
        if (_385)
            _4336 <= _2189;
        else
            _4336 <= _214;
    end
    assign _4377 = ~ _4363;
    assign _4375 = ~ f_lane1_out;
    assign _4376 = _4363 ? f_lane1_out : _4375;
    always @* begin
        case (_308)
        0:
            _4378 <= _4363;
        1:
            _4378 <= _4376;
        2:
            _4378 <= _4377;
        default:
            _4378 <= _4363;
        endcase
    end
    assign _4379 = _1152 ? _4378 : _2191;
    assign _4380 = _1144 ? _4379 : f_lane1_out;
    assign _4372 = ~ _1143;
    assign _4369 = _308 == _2503;
    assign _4366 = ~ _314;
    assign _4367 = _715 & _4366;
    assign _4370 = _4367 & _4369;
    assign _4371 = _4370 & _895;
    assign _4373 = _4371 & _4372;
    assign _4381 = _4373 ? _4336 : _4380;
    assign _4383 = _911 ? _2191 : _4381;
    assign _4385 = _1127 ? _2191 : _4383;
    assign _4387 = _710 ? _2191 : _4385;
    assign _4389 = _708 ? _2191 : _4387;
    assign _215 = _4389;
    always @(posedge _387) begin
        if (_385)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _215;
    end
    assign _909 = _728 == f_lane1_out;
    assign _910 = ~ _909;
    assign _873 = _867 == _2036;
    assign _870 = _788 == _867;
    assign _861 = _304[15:2];
    assign _862 = { _3146,
                    _861 };
    assign _858 = _304[15:1];
    assign _859 = { _2189,
                    _858 };
    assign _863 = _859 + _862;
    assign _855 = _304[15:1];
    assign _856 = { _2189,
                    _855 };
    assign _853 = _314 & _739;
    assign _864 = _853 ? _863 : _856;
    always @(posedge _387) begin
        if (_385)
            _867 <= _2036;
        else
            _867 <= _864;
    end
    assign _868 = g_ph == _867;
    assign _852 = ~ _851;
    assign _869 = _852 & _868;
    assign _844 = ~ g_hoff;
    assign _821 = _818[17:0];
    assign _815 = _755 + _757;
    always @(posedge _387) begin
        if (_385)
            _818 <= _562;
        else
            _818 <= _815;
    end
    assign _819 = _818[18:18];
    assign _820 = ~ _819;
    assign _822 = { _820,
                    _821 };
    assign _813 = _805[17:0];
    assign _811 = _805[18:18];
    assign _812 = ~ _811;
    assign _814 = { _812,
                    _813 };
    assign _823 = _814 < _822;
    assign _808 = _805[17:0];
    assign _803 = ~ _783;
    assign _802 = ~ _801;
    assign _804 = _802 & _803;
    assign _798 = { gnd,
                    g_ph };
    assign _791 = g_ph == _2036;
    assign _792 = { _791,
                    _791 };
    assign _793 = { _792,
                    _792 };
    assign _794 = { _793,
                    _793 };
    assign _795 = { _794,
                    _794 };
    assign _796 = { _795,
                    _791 };
    assign _789 = { gnd,
                    _788 };
    assign _797 = _789 | _796;
    assign _782 = ~ _781;
    assign _4807 = ~ g_hoff;
    assign _4804 = _737 & _735;
    assign _4805 = _4804 & _739;
    assign _4806 = _4805 ? _781 : g_hoff;
    assign _847 = _831 < g_ph;
    assign _848 = ~ _847;
    assign _788 = g_ph - _5357;
    assign _4790 = g_ph + _5357;
    assign _4791 = _851 ? _4790 : g_ph;
    assign _4792 = _845 ? _788 : _4791;
    assign _4794 = _742 ? _2036 : _4792;
    assign _4796 = _4794 + _5357;
    assign _4421 = _4417 == _1993;
    assign _4413 = { gnd,
                     _304 };
    always @(posedge _387) begin
        if (_385)
            _4416 <= _1993;
        else
            _4416 <= _4413;
    end
    assign _4407 = { gnd,
                     _304 };
    assign _4409 = _4407 - _4240;
    always @(posedge _387) begin
        if (_385)
            _4412 <= _1993;
        else
            _4412 <= _4409;
    end
    assign _217 = host_lane1_div_frac;
    assign _4425 = { gnd,
                     _217 };
    assign _4427 = _4426[7:0];
    assign _4428 = _4423 ? _4427 : _4398;
    assign _4429 = _4395 ? _4428 : _4398;
    assign _4431 = _710 ? _421 : _4429;
    assign _218 = _4431;
    always @(posedge _387) begin
        if (_385)
            _4398 <= _421;
        else
            _4398 <= _218;
    end
    assign _4424 = { gnd,
                     _4398 };
    assign _4426 = _4424 + _4425;
    assign _4432 = _4426[8:8];
    assign _4433 = _4423 ? _4432 : g_extra_0;
    assign _4434 = _4395 ? _4433 : g_extra_0;
    assign _4436 = _710 ? _2189 : _4434;
    assign _219 = _4436;
    always @(posedge _387) begin
        if (_385)
            g_extra_0 <= _2189;
        else
            g_extra_0 <= _219;
    end
    assign _4417 = g_extra_0 ? _4416 : _4412;
    assign _4403 = { gnd,
                     g_ph };
    assign _4418 = _4403 == _4417;
    assign _4401 = ~ _851;
    assign _4400 = ~ _845;
    assign _4402 = _4400 & _4401;
    assign _4419 = _4402 & _4418;
    assign _4422 = _742 ? _4421 : _4419;
    assign _4399 = ~ _310;
    assign _4423 = _4399 & _4422;
    assign _4798 = _4423 ? _2036 : _4796;
    assign _4394 = ~ _310;
    assign _4787 = ~ _2335;
    assign _4780 = _4137 ? _2191 : _4132;
    assign _2180 = ~ _2179;
    assign _2173 = g_bitpos == _658;
    assign _221 = host_lane1_stuff_len;
    assign _4769 = g_run + _699;
    assign _4770 = _944 ? _4769 : _658;
    assign _4765 = g_run + _699;
    assign _4761 = _944 == g_last;
    assign _4759 = g_run == _658;
    assign _4760 = ~ _4759;
    assign _4762 = _4760 & _4761;
    assign _4766 = _4762 ? _4765 : _699;
    assign _4757 = _292 == _2503;
    assign _4771 = _4757 ? _4770 : _4766;
    assign _4772 = _953 ? _4755 : _4771;
    assign _4751 = g_run + _699;
    assign _4752 = _4363 ? _4751 : _658;
    assign _4747 = g_run + _699;
    assign _4743 = _4363 == g_last;
    assign _4741 = g_run == _658;
    assign _4742 = ~ _4741;
    assign _4744 = _4742 & _4743;
    assign _4748 = _4744 ? _4747 : _699;
    assign _4739 = _292 == _2503;
    assign _4753 = _4739 ? _4752 : _4748;
    assign _4452 = _4451 ? _4449 : g_lim_0;
    assign _4453 = g_len_cap_0 ? _4452 : g_lim_0;
    assign _222 = _4453;
    always @(posedge _387) begin
        if (_385)
            g_lim_0 <= _421;
        else
            g_lim_0 <= _222;
    end
    assign _1107 = { _421,
                     g_lim_0 };
    assign _224 = host_lane1_frame_bits;
    assign _3463 = g_sr_0[14:0];
    assign _3464 = { _3463,
                     _944 };
    assign _4454 = _1095 ? _3464 : g_sr_0;
    assign _4455 = _953 ? g_sr_0 : _4454;
    assign _4456 = _896 ? _4455 : g_sr_0;
    assign _4458 = _710 ? _2036 : _4456;
    assign _225 = _4458;
    always @(posedge _387) begin
        if (_385)
            g_sr_0 <= _2036;
        else
            g_sr_0 <= _225;
    end
    assign _4444 = g_sr_0[3:0];
    assign _227 = host_lane1_len_max;
    assign _4445 = _227 < _4444;
    assign _4446 = _4445 ? _227 : _4444;
    assign _4448 = { _2189,
                     _4446,
                     _658 };
    assign _229 = host_lane1_skip;
    assign _4442 = { _3146,
                     _229 };
    assign _4449 = _4442 + _4448;
    assign _4450 = { _421,
                     _4449 };
    assign _4451 = _4450 < _224;
    assign _4479 = _4451 ? _2191 : g_len_known_0;
    assign _4465 = g_cnt[5:0];
    assign _4466 = _4465 == _276;
    assign _4461 = g_cnt[15:6];
    assign _4463 = _4461 == _2470;
    assign _4459 = ~ _278;
    assign _231 = host_lane1_len_en;
    assign _4460 = _231 & _4459;
    assign _4464 = _4460 & _4463;
    assign _4467 = _4464 & _4466;
    assign _4469 = _4467 ? _2191 : g_len_cap_0;
    assign _4470 = _1110 ? _4469 : g_len_cap_0;
    assign _4471 = _1095 ? _4470 : g_len_cap_0;
    assign _4472 = _953 ? g_len_cap_0 : _4471;
    assign _4473 = _896 ? _4472 : g_len_cap_0;
    assign _4475 = g_len_cap_0 ? _2189 : _4473;
    assign _4477 = _710 ? _2189 : _4475;
    assign _232 = _4477;
    always @(posedge _387) begin
        if (_385)
            g_len_cap_0 <= _2189;
        else
            g_len_cap_0 <= _232;
    end
    assign _4480 = g_len_cap_0 ? _4479 : g_len_known_0;
    assign _4482 = _710 ? _2189 : _4480;
    assign _233 = _4482;
    always @(posedge _387) begin
        if (_385)
            g_len_known_0 <= _2189;
        else
            g_len_known_0 <= _233;
    end
    assign _1108 = g_len_known_0 ? _1107 : _224;
    assign _4731 = g_cnt + _5357;
    assign _4732 = _1110 ? _4731 : _4729;
    assign _4733 = _1095 ? _4732 : _4729;
    assign _4706 = _953 ? _4705 : _944;
    assign _4360 = _4352[7:7];
    assign _4359 = _4352[6:6];
    assign _4358 = _4352[5:5];
    assign _4357 = _4352[4:4];
    assign _4356 = _4352[3:3];
    assign _4355 = _4352[2:2];
    assign _4354 = _4352[1:1];
    assign _4350 = _4342[7:7];
    assign _4349 = _4342[6:6];
    assign _4348 = _4342[5:5];
    assign _4347 = _4342[4:4];
    assign _4346 = _4342[3:3];
    assign _4345 = _4342[2:2];
    assign _4344 = _4342[1:1];
    assign _441 = _379[127:120];
    assign _440 = _379[119:112];
    assign _439 = _379[111:104];
    assign _438 = _379[103:96];
    assign _437 = _379[95:88];
    assign _436 = _379[87:80];
    assign _435 = _379[79:72];
    assign _434 = _379[71:64];
    assign _433 = _379[63:56];
    assign _432 = _379[55:48];
    assign _431 = _379[47:40];
    assign _430 = _379[39:32];
    assign _429 = _379[31:24];
    assign _428 = _379[23:16];
    assign _427 = _379[15:8];
    assign _426 = _379[7:0];
    assign _4496 = _4495[3:0];
    assign _234 = _4496;
    always @(posedge _387) begin
        if (_385)
            _425 <= _2441;
        else
            _425 <= _234;
    end
    always @* begin
        case (_425)
        0:
            _442 <= _426;
        1:
            _442 <= _427;
        2:
            _442 <= _428;
        3:
            _442 <= _429;
        4:
            _442 <= _430;
        5:
            _442 <= _431;
        6:
            _442 <= _432;
        7:
            _442 <= _433;
        8:
            _442 <= _434;
        9:
            _442 <= _435;
        10:
            _442 <= _436;
        11:
            _442 <= _437;
        12:
            _442 <= _438;
        13:
            _442 <= _439;
        14:
            _442 <= _440;
        default:
            _442 <= _441;
        endcase
    end
    assign _4141 = _300 & _314;
    assign _4142 = _4141 & f_pkt_wv1;
    assign _2333 = f_pkt_addr1 < _2243;
    assign _2334 = ~ _2333;
    assign _2328 = { gnd,
                     _412 };
    assign _236 = host_pkt1_start;
    assign _2327 = { gnd,
                     _236 };
    assign f_pkt_addr1 = _2327 + _2328;
    assign _2330 = f_pkt_addr1[12:12];
    assign _2331 = ~ _2330;
    assign _238 = host_pkt1_len;
    assign _4509 = 12'b000000000001;
    assign _4510 = _412 + _4509;
    assign _4507 = _412 + _4509;
    assign _4505 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4508 = _4505 ? _4507 : _412;
    assign _2322 = _2320 == _2502;
    assign f_pkt_wr1 = f_rmw_go & _2322;
    assign _4498 = f_pkt_wr1 ? _2189 : f_pkt_wv1;
    assign _4500 = f_pkt_acc1 ? _2191 : _4498;
    assign _4502 = f_spec_we ? _2189 : _4500;
    assign _239 = _4502;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wv1 <= _2189;
        else
            f_pkt_wv1 <= _239;
    end
    assign _2304 = ~ f_pkt_wv1;
    assign _2324 = _2304 | f_pkt_wr1;
    assign _2299 = _300 & _314;
    assign f_pkt_push1 = _1170 & _2299;
    assign _2325 = f_pkt_push1 & _2324;
    assign f_pkt_acc1 = _2325 & _2335;
    assign _4511 = f_pkt_acc1 ? _4510 : _4508;
    assign _4513 = _4504 ? _2518 : _4511;
    assign _240 = _4513;
    always @(posedge _387) begin
        if (_385)
            _412 <= _2518;
        else
            _412 <= _240;
    end
    assign _2326 = _412 < _238;
    assign _2332 = _2326 & _2331;
    assign _2335 = _2332 & _2334;
    assign _4138 = ~ _4137;
    assign _4133 = ~ _4132;
    assign _2201 = _737 | _715;
    assign _4521 = _4504 ? _2191 : _4127;
    assign _4523 = _4519 ? _2189 : _4521;
    assign _241 = _4523;
    always @(posedge _387) begin
        if (_385)
            _4127 <= _2189;
        else
            _4127 <= _241;
    end
    assign _4123 = ~ _314;
    assign _4124 = _300 & _4123;
    assign _4128 = _4124 & _4127;
    assign _4129 = _4128 & _2201;
    assign _4134 = _4129 & _4133;
    assign _4139 = _4134 & _4138;
    assign f_pkt_tx_req1 = _4139 & _2335;
    assign _4486 = f_pkt_tx_req1 | _4142;
    assign _4547 = f_pkt_wr0 ? _2189 : f_pkt_wv0;
    assign _407 = 7'b1000000;
    assign _4527 = _407 < _243;
    assign _243 = host_spec_locs;
    assign _4525 = _243 == _2498;
    assign _4528 = _4525 | _4527;
    assign _4530 = _4528 ? _407 : _243;
    assign _4531 = f_spec_we ? _4530 : _409;
    assign _244 = _4531;
    always @(posedge _387) begin
        if (_385)
            _409 <= _407;
        else
            _409 <= _244;
    end
    assign _2243 = { _409,
                     _3618 };
    assign _2357 = f_pkt_addr0 < _2243;
    assign _2358 = ~ _2357;
    assign _2352 = { gnd,
                     _415 };
    assign _246 = host_pkt0_start;
    assign _2351 = { gnd,
                     _246 };
    assign f_pkt_addr0 = _2351 + _2352;
    assign _2354 = f_pkt_addr0[12:12];
    assign _2355 = ~ _2354;
    assign _248 = host_pkt0_len;
    assign _4537 = _415 + _4509;
    assign _4534 = _415 + _4509;
    assign _4532 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4535 = _4532 ? _4534 : _415;
    assign _4538 = f_pkt_acc0 ? _4537 : _4535;
    assign _4540 = _4322 ? _2518 : _4538;
    assign _249 = _4540;
    always @(posedge _387) begin
        if (_385)
            _415 <= _2518;
        else
            _415 <= _249;
    end
    assign _2350 = _415 < _248;
    assign _2356 = _2350 & _2355;
    assign _2359 = _2356 & _2358;
    assign _4543 = f_pkt_g1 ? _2502 : _2503;
    assign _4545 = f_pkt_g0 ? _3146 : _4543;
    assign _250 = _4545;
    always @(posedge _387) begin
        if (_385)
            _2320 <= _3146;
        else
            _2320 <= _250;
    end
    assign _2346 = _2320 == _3146;
    assign f_pkt_wr0 = f_rmw_go & _2346;
    assign _2344 = ~ f_pkt_wv0;
    assign _2348 = _2344 | f_pkt_wr0;
    assign _2339 = _373 & _371;
    assign f_pkt_push0 = _1057 & _2339;
    assign _2349 = f_pkt_push0 & _2348;
    assign f_pkt_acc0 = _2349 & _2359;
    assign _4549 = f_pkt_acc0 ? _2191 : _4547;
    assign _4551 = f_spec_we ? _2189 : _4549;
    assign _251 = _4551;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wv0 <= _2189;
        else
            f_pkt_wv0 <= _251;
    end
    assign _4118 = _373 & _371;
    assign _4119 = _4118 & f_pkt_wv0;
    assign _4483 = f_pkt_tx_req0 | _4119;
    assign _4484 = ~ _4483;
    assign _4485 = _4099 & _4484;
    assign f_pkt_g1 = _4485 & _4486;
    assign _4552 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4554 = _4504 ? _2189 : _4552;
    assign _4556 = _4519 ? _2189 : _4554;
    assign _252 = _4556;
    always @(posedge _387) begin
        if (_385)
            _4137 <= _2189;
        else
            _4137 <= _252;
    end
    assign _4560 = _4137 ? _442 : _4559;
    assign _253 = _4560;
    always @(posedge _387) begin
        if (_385)
            _4559 <= _421;
        else
            _4559 <= _253;
    end
    assign _254 = _4559;
    assign _3821 = _3633 == _3138;
    assign _3822 = _3630 & _3821;
    always @(posedge _387) begin
        if (_385)
            _3823 <= _421;
        else
            if (_3822)
                _3823 <= _3623;
    end
    assign _3815 = _3633 == _3132;
    assign _3816 = _3630 & _3815;
    always @(posedge _387) begin
        if (_385)
            _3817 <= _421;
        else
            if (_3816)
                _3817 <= _3623;
    end
    assign _3809 = _3633 == _3126;
    assign _3810 = _3630 & _3809;
    always @(posedge _387) begin
        if (_385)
            _3811 <= _421;
        else
            if (_3810)
                _3811 <= _3623;
    end
    assign _3803 = _3633 == _3120;
    assign _3804 = _3630 & _3803;
    always @(posedge _387) begin
        if (_385)
            _3805 <= _421;
        else
            if (_3804)
                _3805 <= _3623;
    end
    assign _3797 = _3633 == _3114;
    assign _3798 = _3630 & _3797;
    always @(posedge _387) begin
        if (_385)
            _3799 <= _421;
        else
            if (_3798)
                _3799 <= _3623;
    end
    assign _3791 = _3633 == _3108;
    assign _3792 = _3630 & _3791;
    always @(posedge _387) begin
        if (_385)
            _3793 <= _421;
        else
            if (_3792)
                _3793 <= _3623;
    end
    assign _3785 = _3633 == _3102;
    assign _3786 = _3630 & _3785;
    always @(posedge _387) begin
        if (_385)
            _3787 <= _421;
        else
            if (_3786)
                _3787 <= _3623;
    end
    assign _3779 = _3633 == _3096;
    assign _3780 = _3630 & _3779;
    always @(posedge _387) begin
        if (_385)
            _3781 <= _421;
        else
            if (_3780)
                _3781 <= _3623;
    end
    assign _3773 = _3633 == _3090;
    assign _3774 = _3630 & _3773;
    always @(posedge _387) begin
        if (_385)
            _3775 <= _421;
        else
            if (_3774)
                _3775 <= _3623;
    end
    assign _3767 = _3633 == _3084;
    assign _3768 = _3630 & _3767;
    always @(posedge _387) begin
        if (_385)
            _3769 <= _421;
        else
            if (_3768)
                _3769 <= _3623;
    end
    assign _3761 = _3633 == _3078;
    assign _3762 = _3630 & _3761;
    always @(posedge _387) begin
        if (_385)
            _3763 <= _421;
        else
            if (_3762)
                _3763 <= _3623;
    end
    assign _3755 = _3633 == _3072;
    assign _3756 = _3630 & _3755;
    always @(posedge _387) begin
        if (_385)
            _3757 <= _421;
        else
            if (_3756)
                _3757 <= _3623;
    end
    assign _3749 = _3633 == _3066;
    assign _3750 = _3630 & _3749;
    always @(posedge _387) begin
        if (_385)
            _3751 <= _421;
        else
            if (_3750)
                _3751 <= _3623;
    end
    assign _3743 = _3633 == _3060;
    assign _3744 = _3630 & _3743;
    always @(posedge _387) begin
        if (_385)
            _3745 <= _421;
        else
            if (_3744)
                _3745 <= _3623;
    end
    assign _3737 = _3633 == _3054;
    assign _3738 = _3630 & _3737;
    always @(posedge _387) begin
        if (_385)
            _3739 <= _421;
        else
            if (_3738)
                _3739 <= _3623;
    end
    assign _3731 = _3633 == _3048;
    assign _3732 = _3630 & _3731;
    always @(posedge _387) begin
        if (_385)
            _3733 <= _421;
        else
            if (_3732)
                _3733 <= _3623;
    end
    assign _3725 = _3633 == _3042;
    assign _3726 = _3630 & _3725;
    always @(posedge _387) begin
        if (_385)
            _3727 <= _421;
        else
            if (_3726)
                _3727 <= _3623;
    end
    assign _3719 = _3633 == _3036;
    assign _3720 = _3630 & _3719;
    always @(posedge _387) begin
        if (_385)
            _3721 <= _421;
        else
            if (_3720)
                _3721 <= _3623;
    end
    assign _3713 = _3633 == _3030;
    assign _3714 = _3630 & _3713;
    always @(posedge _387) begin
        if (_385)
            _3715 <= _421;
        else
            if (_3714)
                _3715 <= _3623;
    end
    assign _3707 = _3633 == _3024;
    assign _3708 = _3630 & _3707;
    always @(posedge _387) begin
        if (_385)
            _3709 <= _421;
        else
            if (_3708)
                _3709 <= _3623;
    end
    assign _3701 = _3633 == _3018;
    assign _3702 = _3630 & _3701;
    always @(posedge _387) begin
        if (_385)
            _3703 <= _421;
        else
            if (_3702)
                _3703 <= _3623;
    end
    assign _3695 = _3633 == _3012;
    assign _3696 = _3630 & _3695;
    always @(posedge _387) begin
        if (_385)
            _3697 <= _421;
        else
            if (_3696)
                _3697 <= _3623;
    end
    assign _3689 = _3633 == _3006;
    assign _3690 = _3630 & _3689;
    always @(posedge _387) begin
        if (_385)
            _3691 <= _421;
        else
            if (_3690)
                _3691 <= _3623;
    end
    assign _3683 = _3633 == _3000;
    assign _3684 = _3630 & _3683;
    always @(posedge _387) begin
        if (_385)
            _3685 <= _421;
        else
            if (_3684)
                _3685 <= _3623;
    end
    assign _3677 = _3633 == _2994;
    assign _3678 = _3630 & _3677;
    always @(posedge _387) begin
        if (_385)
            _3679 <= _421;
        else
            if (_3678)
                _3679 <= _3623;
    end
    assign _3671 = _3633 == _2988;
    assign _3672 = _3630 & _3671;
    always @(posedge _387) begin
        if (_385)
            _3673 <= _421;
        else
            if (_3672)
                _3673 <= _3623;
    end
    assign _3665 = _3633 == _2982;
    assign _3666 = _3630 & _3665;
    always @(posedge _387) begin
        if (_385)
            _3667 <= _421;
        else
            if (_3666)
                _3667 <= _3623;
    end
    assign _3659 = _3633 == _2976;
    assign _3660 = _3630 & _3659;
    always @(posedge _387) begin
        if (_385)
            _3661 <= _421;
        else
            if (_3660)
                _3661 <= _3623;
    end
    assign _3653 = _3633 == _2970;
    assign _3654 = _3630 & _3653;
    always @(posedge _387) begin
        if (_385)
            _3655 <= _421;
        else
            if (_3654)
                _3655 <= _3623;
    end
    assign _3647 = _3633 == _2964;
    assign _3648 = _3630 & _3647;
    always @(posedge _387) begin
        if (_385)
            _3649 <= _421;
        else
            if (_3648)
                _3649 <= _3623;
    end
    assign _3641 = _3633 == _2431;
    assign _3642 = _3630 & _3641;
    always @(posedge _387) begin
        if (_385)
            _3643 <= _421;
        else
            if (_3642)
                _3643 <= _3623;
    end
    assign _4562 = _3633 + _2431;
    assign _4563 = _3630 ? _4562 : _3633;
    assign _255 = _4563;
    always @(posedge _387) begin
        if (_385)
            _3633 <= _2429;
        else
            _3633 <= _255;
    end
    assign _3635 = _3633 == _2429;
    assign _3636 = _3630 & _3635;
    assign f_pkt_pd0 = _1012 ? _4051 : g_byte_0;
    assign _4570 = _1094 & _1173;
    assign _4571 = _4570 ? f_pkt_pd1 : _4568;
    assign _4569 = _4565 ? f_pkt_pd1 : _4568;
    assign _4572 = _1177 ? _4571 : _4569;
    assign _256 = _4572;
    always @(posedge _387) begin
        if (_385)
            _4568 <= _421;
        else
            _4568 <= _256;
    end
    assign f_pkt_pd1 = _1125 ? _4038 : g_byte;
    assign _4608 = _1094 ? _4568 : f_pkt_pd1;
    assign _4580 = _4579 ? f_rx_sr : _4577;
    assign _4578 = _4574 ? f_rx_sr : _4577;
    assign _4581 = _2081 ? _4580 : _4578;
    assign _257 = _4581;
    always @(posedge _387) begin
        if (_385)
            _4577 <= _421;
        else
            _4577 <= _257;
    end
    assign _4598 = f_rx_sr[6:0];
    assign _4599 = { _4598,
                     _4595 };
    assign _4596 = f_rx_sr[7:1];
    assign _4594 = _1240[7:7];
    assign _4593 = _1240[6:6];
    assign _4592 = _1240[5:5];
    assign _4591 = _1240[4:4];
    assign _4590 = _1240[3:3];
    assign _4589 = _1240[2:2];
    assign _4588 = _1240[1:1];
    assign _4587 = _1240[0:0];
    assign _4585 = _1620[102:100];
    assign _4584 = _1614[102:100];
    assign _4583 = _1608[102:100];
    assign _4582 = _1236[102:100];
    always @* begin
        case (f_winner)
        0:
            _4586 <= _4582;
        1:
            _4586 <= _4583;
        2:
            _4586 <= _4584;
        default:
            _4586 <= _4585;
        endcase
    end
    always @* begin
        case (_4586)
        0:
            _4595 <= _4587;
        1:
            _4595 <= _4588;
        2:
            _4595 <= _4589;
        3:
            _4595 <= _4590;
        4:
            _4595 <= _4591;
        5:
            _4595 <= _4592;
        6:
            _4595 <= _4593;
        default:
            _4595 <= _4594;
        endcase
    end
    assign _4597 = { _4595,
                     _4596 };
    always @* begin
        case (_2068)
        0:
            _4600 <= f_rx_sr;
        1:
            _4600 <= _4597;
        2:
            _4600 <= _4599;
        default:
            _4600 <= f_rx_sr;
        endcase
    end
    assign _4601 = _2054 ? _4600 : f_rx_sr;
    assign _258 = _4601;
    always @(posedge _387) begin
        if (_385)
            f_rx_sr <= _421;
        else
            f_rx_sr <= _258;
    end
    assign _4579 = _1209 & f_eng_push;
    assign _4605 = _4579 ? _1209 : _2189;
    assign _4573 = ~ _1209;
    assign _4574 = _4573 & f_eng_push;
    assign _4603 = _4574 ? _2191 : _1209;
    assign _2065 = _1620[97:96];
    assign _2064 = _1614[97:96];
    assign _2063 = _1608[97:96];
    assign _2062 = _1236[97:96];
    always @* begin
        case (f_winner)
        0:
            _2066 <= _2062;
        1:
            _2066 <= _2063;
        2:
            _2066 <= _2064;
        default:
            _2066 <= _2065;
        endcase
    end
    assign _2068 = _1220 ? _3146 : _2066;
    assign _2070 = _2068 == _2418;
    assign _2071 = _2054 & _2070;
    always @(posedge _387) begin
        if (_385)
            f_eng_push <= _2189;
        else
            f_eng_push <= _2071;
    end
    assign _2080 = _1209 | f_eng_push;
    assign _2077 = _1094 | _1173;
    assign _2078 = ~ _2077;
    assign _2076 = ~ _1060;
    assign _2079 = _2076 & _2078;
    assign _2081 = _2079 & _2080;
    assign _4606 = _2081 ? _4605 : _4603;
    assign _259 = _4606;
    always @(posedge _387) begin
        if (_385)
            _1209 <= _2189;
        else
            _1209 <= _259;
    end
    assign _4607 = _1209 ? _4577 : f_rx_sr;
    assign _4609 = _1177 ? _4608 : _4607;
    assign _4610 = _1060 ? f_pkt_pd0 : _4609;
    assign _260 = _4610;
    assign _261 = _260;
    assign _263 = host_tx_data;
    assign _3623 = _319 ? _261 : _263;
    always @(posedge _387) begin
        if (_385)
            _3637 <= _421;
        else
            if (_3636)
                _3637 <= _3623;
    end
    assign _4616 = _3622 + _2431;
    assign _4613 = ~ _1523;
    assign _2182 = ~ _314;
    assign _2183 = _300 & _2182;
    assign _2184 = ~ _2183;
    assign _2185 = _2181 & _2184;
    assign _2166 = ~ _371;
    assign _2167 = _373 & _2166;
    assign _2168 = ~ _2167;
    assign _2169 = _2165 & _2168;
    assign _2186 = _2169 | _2185;
    assign _2151 = _2147 == _2503;
    assign _2146 = _1603[28:27];
    assign _2144 = _1620[95:94];
    assign _2143 = _1614[95:94];
    assign _2142 = _1608[95:94];
    assign _2141 = _1236[95:94];
    always @* begin
        case (f_winner)
        0:
            _2145 <= _2141;
        1:
            _2145 <= _2142;
        2:
            _2145 <= _2143;
        default:
            _2145 <= _2144;
        endcase
    end
    assign _2147 = _1220 ? _2146 : _2145;
    assign _2149 = _2147 == _2502;
    assign _2152 = _2149 | _2151;
    assign _4611 = _2054 & _2152;
    assign _4612 = _4611 | _2186;
    assign _264 = _4612;
    assign _4614 = _264 & _4613;
    assign _4617 = _4614 ? _4616 : _3622;
    assign _265 = _4617;
    always @(posedge _387) begin
        if (_385)
            _3622 <= _2429;
        else
            _3622 <= _265;
    end
    always @* begin
        case (_3622)
        0:
            _3824 <= _3637;
        1:
            _3824 <= _3643;
        2:
            _3824 <= _3649;
        3:
            _3824 <= _3655;
        4:
            _3824 <= _3661;
        5:
            _3824 <= _3667;
        6:
            _3824 <= _3673;
        7:
            _3824 <= _3679;
        8:
            _3824 <= _3685;
        9:
            _3824 <= _3691;
        10:
            _3824 <= _3697;
        11:
            _3824 <= _3703;
        12:
            _3824 <= _3709;
        13:
            _3824 <= _3715;
        14:
            _3824 <= _3721;
        15:
            _3824 <= _3727;
        16:
            _3824 <= _3733;
        17:
            _3824 <= _3739;
        18:
            _3824 <= _3745;
        19:
            _3824 <= _3751;
        20:
            _3824 <= _3757;
        21:
            _3824 <= _3763;
        22:
            _3824 <= _3769;
        23:
            _3824 <= _3775;
        24:
            _3824 <= _3781;
        25:
            _3824 <= _3787;
        26:
            _3824 <= _3793;
        27:
            _3824 <= _3799;
        28:
            _3824 <= _3805;
        29:
            _3824 <= _3811;
        30:
            _3824 <= _3817;
        default:
            _3824 <= _3823;
        endcase
    end
    assign _4337 = ~ _314;
    assign _4338 = _300 & _4337;
    assign _4339 = _4338 ? _254 : _3824;
    assign _266 = _4132;
    assign _2178 = ~ _266;
    assign _2176 = ~ _314;
    assign _2177 = _300 & _2176;
    assign _2179 = _2177 ? _2178 : _1523;
    assign _4341 = _2179 ? _1083 : _4339;
    assign _4036 = g_byte[7:1];
    assign _4037 = { _944,
                     _4036 };
    assign _4034 = g_byte[6:0];
    assign _4035 = { _4034,
                     _944 };
    assign _4038 = _269 ? _4037 : _4035;
    assign _4622 = _1119 ? _4038 : _4621;
    assign _4623 = _1110 ? _4622 : _4621;
    assign _4624 = _1095 ? _4623 : _4621;
    assign _4625 = _953 ? _4621 : _4624;
    assign _4618 = g_data_left ? _4342 : g_byte;
    assign _4619 = _926 ? g_byte : _4618;
    assign _4620 = _1152 ? _4619 : g_byte;
    assign _4621 = _1144 ? _4620 : g_byte;
    assign _4626 = _896 ? _4625 : _4621;
    assign _267 = _4626;
    always @(posedge _387) begin
        if (_385)
            g_byte <= _421;
        else
            g_byte <= _267;
    end
    assign _4342 = _2174 ? _4341 : g_byte;
    assign _4343 = _4342[0:0];
    assign _4351 = { _4343,
                     _4344,
                     _4345,
                     _4346,
                     _4347,
                     _4348,
                     _4349,
                     _4350 };
    assign _269 = host_lane1_lsb_first;
    assign _4352 = _269 ? _4342 : _4351;
    assign _4353 = _4352[0:0];
    assign _4634 = g_bitpos + _699;
    assign _4635 = _1119 ? _4634 : _4632;
    assign _4636 = _1110 ? _4635 : _4632;
    assign _4637 = _1095 ? _4636 : _4632;
    assign _4638 = _953 ? _4632 : _4637;
    assign _4628 = g_bitpos + _699;
    assign _4629 = g_data_left ? _4628 : g_bitpos;
    assign _4630 = _926 ? g_bitpos : _4629;
    assign _4631 = _1152 ? _4630 : g_bitpos;
    assign _4632 = _1144 ? _4631 : g_bitpos;
    assign _4639 = _896 ? _4638 : _4632;
    assign _4641 = _710 ? _658 : _4639;
    assign _270 = _4641;
    always @(posedge _387) begin
        if (_385)
            g_bitpos <= _658;
        else
            g_bitpos <= _270;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4361 <= _4353;
        1:
            _4361 <= _4354;
        2:
            _4361 <= _4355;
        3:
            _4361 <= _4356;
        4:
            _4361 <= _4357;
        5:
            _4361 <= _4358;
        6:
            _4361 <= _4359;
        default:
            _4361 <= _4360;
        endcase
    end
    assign _272 = host_lane1_crc_inv;
    assign _274 = host_lane1_init;
    assign _4694 = g_crc[30:0];
    assign _4696 = { _4694,
                     _2189 };
    assign _4687 = g_crc[31:31];
    assign _4688 = _944 ^ _4687;
    assign _4690 = _4688 ? _283 : _2546;
    assign _4684 = g_crc[30:0];
    assign _4686 = { _4684,
                     _2189 };
    assign _4691 = _4686 ^ _4690;
    assign _276 = host_lane1_len_pos;
    assign _4680 = g_cnt[5:0];
    assign _4681 = _4680 < _276;
    assign _4682 = ~ _4681;
    assign _4675 = g_cnt[15:6];
    assign _4677 = _4675 == _2470;
    assign _4678 = ~ _4677;
    assign _278 = host_lane1_crc_resid;
    assign _4674 = ~ _278;
    assign _4679 = _4674 | _4678;
    assign _4683 = _4679 | _4682;
    assign _4692 = _4683 ? _4691 : _4673;
    assign _4693 = _1110 ? _4692 : _4673;
    assign _280 = host_lane1_crc_width;
    assign _4651 = g_left - _3508;
    assign _4652 = _3485 ? _4651 : _4649;
    assign _4653 = _1095 ? _4652 : _4649;
    assign _4654 = _953 ? _4649 : _4653;
    assign _4645 = g_left - _3508;
    assign _4646 = g_data_left ? g_left : _4645;
    assign _4647 = _926 ? g_left : _4646;
    assign _4648 = _1152 ? _4647 : g_left;
    assign _4649 = _1144 ? _4648 : g_left;
    assign _4655 = _896 ? _4654 : _4649;
    assign _4656 = _4643 ? _280 : _4655;
    assign _4658 = _710 ? _3618 : _4656;
    assign _281 = _4658;
    always @(posedge _387) begin
        if (_385)
            g_left <= _3618;
        else
            g_left <= _281;
    end
    assign _1150 = g_left == _3618;
    assign _1151 = ~ _1150;
    assign _3483 = ~ g_data_left;
    assign _3482 = _896 & _1095;
    assign _3484 = _3482 & _3483;
    assign _3485 = _3484 & _1151;
    assign _4697 = _3485 ? _4696 : _4693;
    assign _1095 = ~ _926;
    assign _4698 = _1095 ? _4697 : _4673;
    assign _4699 = _953 ? _4673 : _4698;
    assign _283 = host_lane1_poly;
    assign _4665 = g_crc[31:31];
    assign _4666 = _4363 ^ _4665;
    assign _4668 = _4666 ? _283 : _2546;
    assign _4662 = g_crc[30:0];
    assign _4664 = { _4662,
                     _2189 };
    assign _4669 = _4664 ^ _4668;
    assign _4659 = g_crc[30:0];
    assign _4661 = { _4659,
                     _2189 };
    assign _4670 = g_data_left ? _4669 : _4661;
    assign _4671 = _926 ? g_crc : _4670;
    assign _4672 = _1152 ? _4671 : g_crc;
    assign _4673 = _1144 ? _4672 : g_crc;
    assign _4700 = _896 ? _4699 : _4673;
    assign _4701 = _710 ? _274 : _4700;
    assign _4703 = _708 ? _2546 : _4701;
    assign _284 = _4703;
    always @(posedge _387) begin
        if (_385)
            g_crc <= _2546;
        else
            g_crc <= _284;
    end
    assign _3489 = g_crc[31:31];
    assign _3490 = _3489 ^ _272;
    assign _4362 = g_data_left ? _4361 : _3490;
    assign _4363 = _926 ? _950 : _4362;
    assign _4704 = _1152 ? _4363 : g_last;
    assign _4705 = _1144 ? _4704 : g_last;
    assign _4707 = _896 ? _4706 : _4705;
    assign _4709 = _710 ? _2191 : _4707;
    assign _285 = _4709;
    always @(posedge _387) begin
        if (_385)
            g_last <= vdd;
        else
            g_last <= _285;
    end
    assign _949 = ~ g_last;
    assign _946 = _292 == _2502;
    assign _950 = _946 ? _949 : gnd;
    assign _4711 = _308 == _2502;
    assign _4712 = _4711 ? _728 : g_prev;
    assign _4713 = _896 ? _4712 : g_prev;
    assign _4715 = _710 ? _2191 : _4713;
    assign _286 = _4715;
    always @(posedge _387) begin
        if (_385)
            g_prev <= vdd;
        else
            g_prev <= _286;
    end
    assign _943 = _728 == g_prev;
    assign _4716 = _825 ? _728 : _939;
    assign _4717 = _896 ? _939 : _4716;
    assign _287 = _4717;
    always @(posedge _387) begin
        if (_385)
            _939 <= _2189;
        else
            _939 <= _287;
    end
    assign _935 = ~ _825;
    assign _4719 = _825 ? _2191 : _933;
    assign _4721 = _896 ? _2189 : _4719;
    assign _4723 = _710 ? _2189 : _4721;
    assign _288 = _4723;
    always @(posedge _387) begin
        if (_385)
            _933 <= _2189;
        else
            _933 <= _288;
    end
    assign _929 = ~ _310;
    assign _930 = _739 & _929;
    assign _934 = _930 & _933;
    assign _936 = _934 & _935;
    assign _940 = _936 ? _939 : _728;
    assign _928 = _308 == _2502;
    assign _944 = _928 ? _943 : _940;
    assign _951 = _944 == _950;
    assign _952 = ~ _951;
    assign _953 = _926 & _952;
    assign _4734 = _953 ? _4729 : _4733;
    assign _4725 = g_cnt + _5357;
    assign _4726 = g_data_left ? _4725 : g_cnt;
    assign _4727 = _926 ? g_cnt : _4726;
    assign _4728 = _1152 ? _4727 : g_cnt;
    assign _4729 = _1144 ? _4728 : g_cnt;
    assign _4735 = _896 ? _4734 : _4729;
    assign _4737 = _710 ? _2036 : _4735;
    assign _289 = _4737;
    always @(posedge _387) begin
        if (_385)
            g_cnt <= _2036;
        else
            g_cnt <= _289;
    end
    assign g_data_left = g_cnt < _1108;
    assign _1145 = _926 | g_data_left;
    assign _1152 = _1145 | _1151;
    assign _4754 = _1152 ? _4753 : g_run;
    assign _4755 = _1144 ? _4754 : g_run;
    assign _4773 = _896 ? _4772 : _4755;
    assign _4775 = _710 ? _658 : _4773;
    assign _290 = _4775;
    always @(posedge _387) begin
        if (_385)
            g_run <= _658;
        else
            g_run <= _290;
    end
    assign _925 = g_run == _221;
    assign _292 = host_lane1_stuff;
    assign _920 = _292 == _3146;
    assign _921 = ~ _920;
    assign _926 = _921 & _925;
    assign _2170 = ~ _926;
    assign _2171 = _2170 & g_data_left;
    assign _2174 = _2171 & _2173;
    assign _892 = ~ _886;
    assign _893 = _889 & _892;
    always @(posedge _387) begin
        if (_385)
            _889 <= _2189;
        else
            _889 <= _886;
    end
    assign _890 = ~ _889;
    assign _882 = _457[7:7];
    assign _881 = _457[6:6];
    assign _880 = _457[5:5];
    assign _879 = _457[4:4];
    assign _878 = _457[3:3];
    assign _877 = _457[2:2];
    assign _876 = _457[1:1];
    assign _875 = _457[0:0];
    assign _294 = host_lane1_clk_pin;
    always @* begin
        case (_294)
        0:
            _883 <= _875;
        1:
            _883 <= _876;
        2:
            _883 <= _877;
        3:
            _883 <= _878;
        4:
            _883 <= _879;
        5:
            _883 <= _880;
        6:
            _883 <= _881;
        default:
            _883 <= _882;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _886 <= _2189;
        else
            _886 <= _883;
    end
    assign _891 = _886 & _890;
    assign _296 = host_lane1_clk_edge;
    assign _894 = _296 ? _893 : _891;
    assign _1140 = g_ph == _2036;
    assign _850 = _825 & _849;
    assign _851 = _850 & g_hoff;
    assign _1137 = ~ _851;
    assign _1136 = ~ _845;
    assign _1138 = _1136 & _1137;
    assign _1141 = _1138 & _1140;
    assign _1142 = _742 ? vdd : _1141;
    assign _1143 = _310 ? _894 : _1142;
    assign _1134 = ~ _314;
    assign _1133 = _715 | _1132;
    assign _1135 = _1133 & _1134;
    assign _1144 = _1135 & _1143;
    assign _2175 = _1144 & _2174;
    assign _2181 = _2175 & _2180;
    assign _4776 = ~ _314;
    assign _4777 = _300 & _4776;
    assign _4778 = _4777 & _2181;
    assign _4782 = _4778 ? _2189 : _4780;
    assign _4504 = _368 == _2253;
    assign _4784 = _4504 ? _2189 : _4782;
    assign _4517 = _368 == _661;
    assign _4515 = _368 == _2252;
    assign _4518 = _4515 | _4517;
    assign _4519 = _4518 | _394;
    assign _4786 = _4519 ? _2189 : _4784;
    assign _297 = _4786;
    always @(posedge _387) begin
        if (_385)
            _4132 <= _2189;
        else
            _4132 <= _297;
    end
    assign _4788 = _4132 | _4787;
    assign _298 = _4788;
    assign _1129 = ~ _314;
    assign _300 = host_pkt1_en;
    assign _1130 = _300 & _1129;
    assign _1131 = _737 & _1130;
    assign _1132 = _1131 & _298;
    assign _4391 = _737 & _735;
    assign _4390 = _715 | _745;
    assign _4392 = _4390 | _4391;
    assign _4393 = _4392 | _1132;
    assign _4395 = _4393 & _4394;
    assign _4799 = _4395 ? _4798 : g_ph;
    assign _4801 = _710 ? _2036 : _4799;
    assign _301 = _4801;
    always @(posedge _387) begin
        if (_385)
            g_ph <= _2036;
        else
            g_ph <= _301;
    end
    assign _846 = g_ph < _831;
    assign _776 = _512[7:7];
    assign _775 = _512[6:6];
    assign _774 = _512[5:5];
    assign _773 = _512[4:4];
    assign _772 = _512[3:3];
    assign _771 = _512[2:2];
    assign _770 = _512[1:1];
    assign _769 = _512[0:0];
    always @* begin
        case (_306)
        0:
            _777 <= _769;
        1:
            _777 <= _770;
        2:
            _777 <= _771;
        3:
            _777 <= _772;
        4:
            _777 <= _773;
        5:
            _777 <= _774;
        6:
            _777 <= _775;
        default:
            _777 <= _776;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _780 <= _2189;
        else
            _780 <= _777;
    end
    assign _781 = _780 == _728;
    assign _800 = ~ g_hoff;
    assign _801 = _800 & _781;
    assign _849 = _801 ? _848 : _846;
    assign _840 = _805[17:0];
    assign _838 = _805[18:18];
    assign _839 = ~ _838;
    assign _841 = { _839,
                    _840 };
    assign _836 = _833[17:0];
    assign _827 = _304[15:1];
    assign _828 = { _2189,
                    _827 };
    always @(posedge _387) begin
        if (_385)
            _831 <= _2036;
        else
            _831 <= _828;
    end
    assign _833 = { gnd,
                    _831,
                    _2502 };
    assign _834 = _833[18:18];
    assign _835 = ~ _834;
    assign _837 = { _835,
                    _836 };
    assign _842 = _837 < _841;
    assign _4802 = _842 | _849;
    assign _4803 = _825 & _4802;
    assign _4808 = _4803 ? _4807 : _4806;
    assign _4810 = _710 ? _2189 : _4808;
    assign _302 = _4810;
    always @(posedge _387) begin
        if (_385)
            g_hoff <= _2189;
        else
            g_hoff <= _302;
    end
    assign _783 = g_hoff & _782;
    assign _799 = _783 ? _798 : _797;
    assign _805 = { _799,
                    _804,
                    vdd };
    assign _806 = _805[18:18];
    assign _807 = ~ _806;
    assign _809 = { _807,
                    _808 };
    assign _764 = _761[17:0];
    assign _757 = { _658,
                    _304 };
    assign _304 = host_lane1_div_int;
    assign _750 = _304[15:1];
    assign _751 = { _2189,
                    _750 };
    assign _752 = { _658,
                    _751 };
    assign _753 = _752[16:0];
    assign _755 = { _753,
                    _3146 };
    assign _758 = _755 - _757;
    always @(posedge _387) begin
        if (_385)
            _761 <= _562;
        else
            _761 <= _758;
    end
    assign _762 = _761[18:18];
    assign _763 = ~ _762;
    assign _765 = { _763,
                    _764 };
    assign _810 = _765 < _809;
    assign _824 = _810 & _823;
    assign _745 = g_mode == _2418;
    assign _746 = _715 | _745;
    assign _743 = _735 & _739;
    assign _747 = _743 & _746;
    assign _825 = _747 & _824;
    assign _843 = _825 & _842;
    assign _845 = _843 & _844;
    assign _871 = _845 ? _870 : _869;
    assign _739 = _308 == _2503;
    assign _740 = ~ _739;
    assign _737 = g_mode == _2502;
    assign _741 = _737 | _740;
    assign _734 = ~ _310;
    always @(posedge _387) begin
        if (_385)
            _731 <= _2189;
        else
            _731 <= _728;
    end
    assign _724 = _457[7:7];
    assign _723 = _457[6:6];
    assign _722 = _457[5:5];
    assign _721 = _457[4:4];
    assign _720 = _457[3:3];
    assign _719 = _457[2:2];
    assign _718 = _457[1:1];
    assign _717 = _457[0:0];
    assign _306 = host_lane1_data_pin;
    always @* begin
        case (_306)
        0:
            _725 <= _717;
        1:
            _725 <= _718;
        2:
            _725 <= _719;
        3:
            _725 <= _720;
        4:
            _725 <= _721;
        5:
            _725 <= _722;
        6:
            _725 <= _723;
        default:
            _725 <= _724;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _728 <= _2189;
        else
            _728 <= _725;
    end
    assign _732 = _728 ^ _731;
    assign _733 = _314 & _732;
    assign _735 = _733 & _734;
    assign _742 = _735 & _741;
    assign _874 = _742 ? _873 : _871;
    assign _895 = _310 ? _894 : _874;
    assign _308 = host_lane1_code;
    assign _903 = _308 == _2503;
    assign _904 = ~ _903;
    assign _310 = host_lane1_clk_pin_en;
    assign _900 = ~ _310;
    assign _312 = host_lane1_readback;
    assign _314 = host_lane1_dir;
    assign _897 = ~ _314;
    assign _898 = _715 & _897;
    assign _899 = _898 & _312;
    assign _901 = _899 & _900;
    assign _905 = _901 & _904;
    assign _906 = _905 & _895;
    assign _911 = _906 & _910;
    assign _4820 = _911 ? _3146 : _4818;
    assign _4872 = _896 ? _4871 : _4820;
    assign _1127 = _368 == _2252;
    assign _4874 = _1127 ? _3146 : _4872;
    assign _4643 = _368 == _2251;
    assign _4881 = _4643 ? _4880 : _4874;
    assign _710 = _368 == _2253;
    assign _4888 = _710 ? _4887 : _4881;
    assign _707 = _368 == _661;
    assign _708 = _707 | _394;
    assign _4890 = _708 ? _3146 : _4888;
    assign _315 = _4890;
    always @(posedge _387) begin
        if (_385)
            g_mode <= _3146;
        else
            g_mode <= _315;
    end
    assign _715 = g_mode == _2503;
    assign _716 = _715 & _314;
    assign _896 = _716 & _895;
    assign _1096 = _896 & _1095;
    assign _1110 = _1096 & g_data_left;
    assign _1119 = _1110 & _1118;
    assign _1125 = _1119 & _1124;
    assign _1170 = _1125 | _1169;
    assign _1173 = _1170 & _1172;
    assign _4564 = ~ _1094;
    assign _4565 = _4564 & _1173;
    assign _4892 = _4565 ? _2191 : _1094;
    assign _4895 = _1177 ? _4894 : _4892;
    assign _316 = _4895;
    always @(posedge _387) begin
        if (_385)
            _1094 <= _2189;
        else
            _1094 <= _316;
    end
    assign _1176 = _1094 | _1173;
    assign _1175 = ~ _1060;
    assign _1177 = _1175 & _1176;
    assign _1058 = _373 & _371;
    assign _1059 = ~ _1058;
    assign _1052 = ~ _1012;
    assign _1046 = g_bitpos_0 + _699;
    assign _1041 = ~ _671;
    assign g_tx_bit_0 = _1031 & _1039;
    assign _1042 = g_tx_bit_0 & _1041;
    assign _1043 = _1042 & g_data_left_0;
    assign _1044 = _1006 | _1043;
    assign _1047 = _1044 ? _1046 : g_bitpos_0;
    assign _1049 = _1047 == _658;
    assign _1050 = ~ _1049;
    assign _1015 = _1014 & _371;
    assign _1051 = _1015 & _1050;
    assign _1053 = _1051 & _1052;
    always @(posedge _387) begin
        if (_385)
            _1056 <= _2189;
        else
            _1056 <= _1053;
    end
    assign _1011 = g_bitpos_0 == _2251;
    assign _1012 = _1006 & _1011;
    assign _1057 = _1012 | _1056;
    assign _1060 = _1057 & _1059;
    assign _3606 = _1060 | _1177;
    assign _318 = host_rx_to_tx;
    assign _3607 = _318 & _3606;
    assign _319 = _3607;
    assign _3628 = _319 | _3627;
    assign _3630 = _3628 & _3629;
    assign _4896 = _3630 ^ _4614;
    assign _4902 = _4896 ? _4901 : _320;
    always @(posedge _387) begin
        if (_385)
            _4905 <= _3618;
        else
            _4905 <= _4902;
    end
    assign _320 = _4905;
    assign _1523 = _320 == _3618;
    assign _2160 = ~ _371;
    assign _2161 = _373 & _2160;
    assign _2163 = _2161 ? _2162 : _1523;
    assign _4173 = _2163 ? _1083 : _4171;
    assign _4049 = g_byte_0[7:1];
    assign _4050 = { _689,
                     _4049 };
    assign _4047 = g_byte_0[6:0];
    assign _4048 = { _4047,
                     _689 };
    assign _4051 = _323 ? _4050 : _4048;
    assign _4910 = _1006 ? _4051 : _4909;
    assign _4911 = _997 ? _4910 : _4909;
    assign _4912 = _982 ? _4911 : _4909;
    assign _4913 = _698 ? _4909 : _4912;
    assign _4906 = g_data_left_0 ? _4174 : g_byte_0;
    assign _4907 = _671 ? g_byte_0 : _4906;
    assign _4908 = _1039 ? _4907 : g_byte_0;
    assign _4909 = _1031 ? _4908 : g_byte_0;
    assign _4914 = _641 ? _4913 : _4909;
    assign _321 = _4914;
    always @(posedge _387) begin
        if (_385)
            g_byte_0 <= _421;
        else
            g_byte_0 <= _321;
    end
    assign _4174 = _2158 ? _4173 : g_byte_0;
    assign _4175 = _4174[0:0];
    assign _4183 = { _4175,
                     _4176,
                     _4177,
                     _4178,
                     _4179,
                     _4180,
                     _4181,
                     _4182 };
    assign _323 = host_lane0_lsb_first;
    assign _4184 = _323 ? _4174 : _4183;
    assign _4185 = _4184[0:0];
    assign _4922 = g_bitpos_0 + _699;
    assign _325 = host_lane0_skip;
    assign _1002 = g_cnt_0[5:0];
    assign _1003 = _1002 < _325;
    assign _1004 = ~ _1003;
    assign _998 = g_cnt_0[15:6];
    assign _1000 = _998 == _2470;
    assign _1001 = ~ _1000;
    assign _1005 = _1001 | _1004;
    assign _1006 = _997 & _1005;
    assign _4923 = _1006 ? _4922 : _4920;
    assign _4924 = _997 ? _4923 : _4920;
    assign _4925 = _982 ? _4924 : _4920;
    assign _4926 = _698 ? _4920 : _4925;
    assign _4916 = g_bitpos_0 + _699;
    assign _4917 = g_data_left_0 ? _4916 : g_bitpos_0;
    assign _4918 = _671 ? g_bitpos_0 : _4917;
    assign _4919 = _1039 ? _4918 : g_bitpos_0;
    assign _4920 = _1031 ? _4919 : g_bitpos_0;
    assign _4927 = _641 ? _4926 : _4920;
    assign _4929 = _448 ? _658 : _4927;
    assign _326 = _4929;
    always @(posedge _387) begin
        if (_385)
            g_bitpos_0 <= _658;
        else
            g_bitpos_0 <= _326;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4193 <= _4185;
        1:
            _4193 <= _4186;
        2:
            _4193 <= _4187;
        3:
            _4193 <= _4188;
        4:
            _4193 <= _4189;
        5:
            _4193 <= _4190;
        6:
            _4193 <= _4191;
        default:
            _4193 <= _4192;
        endcase
    end
    assign _328 = host_lane0_crc_inv;
    assign _330 = host_lane0_init;
    assign _4982 = g_crc_0[30:0];
    assign _4984 = { _4982,
                     _2189 };
    assign _4975 = g_crc_0[31:31];
    assign _4976 = _689 ^ _4975;
    assign _4978 = _4976 ? _339 : _2546;
    assign _4972 = g_crc_0[30:0];
    assign _4974 = { _4972,
                     _2189 };
    assign _4979 = _4974 ^ _4978;
    assign _332 = host_lane0_len_pos;
    assign _4968 = g_cnt_0[5:0];
    assign _4969 = _4968 < _332;
    assign _4970 = ~ _4969;
    assign _4963 = g_cnt_0[15:6];
    assign _4965 = _4963 == _2470;
    assign _4966 = ~ _4965;
    assign _334 = host_lane0_crc_resid;
    assign _4962 = ~ _334;
    assign _4967 = _4962 | _4966;
    assign _4971 = _4967 | _4970;
    assign _4980 = _4971 ? _4979 : _4961;
    assign _983 = _641 & _982;
    assign _997 = _983 & g_data_left_0;
    assign _4981 = _997 ? _4980 : _4961;
    assign _336 = host_lane0_crc_width;
    assign _4939 = g_left_0 - _3508;
    assign _4940 = _3561 ? _4939 : _4937;
    assign _4941 = _982 ? _4940 : _4937;
    assign _4942 = _698 ? _4937 : _4941;
    assign _4933 = g_left_0 - _3508;
    assign _4934 = g_data_left_0 ? g_left_0 : _4933;
    assign _4935 = _671 ? g_left_0 : _4934;
    assign _4936 = _1039 ? _4935 : g_left_0;
    assign _4937 = _1031 ? _4936 : g_left_0;
    assign _4943 = _641 ? _4942 : _4937;
    assign _4944 = _4931 ? _336 : _4943;
    assign _4946 = _448 ? _3618 : _4944;
    assign _337 = _4946;
    always @(posedge _387) begin
        if (_385)
            g_left_0 <= _3618;
        else
            g_left_0 <= _337;
    end
    assign _1037 = g_left_0 == _3618;
    assign _1038 = ~ _1037;
    assign _3559 = ~ g_data_left_0;
    assign _3558 = _641 & _982;
    assign _3560 = _3558 & _3559;
    assign _3561 = _3560 & _1038;
    assign _4985 = _3561 ? _4984 : _4981;
    assign _982 = ~ _671;
    assign _4986 = _982 ? _4985 : _4961;
    assign _4987 = _698 ? _4961 : _4986;
    assign _339 = host_lane0_poly;
    assign _4953 = g_crc_0[31:31];
    assign _4954 = _4195 ^ _4953;
    assign _4956 = _4954 ? _339 : _2546;
    assign _4950 = g_crc_0[30:0];
    assign _4952 = { _4950,
                     _2189 };
    assign _4957 = _4952 ^ _4956;
    assign _4947 = g_crc_0[30:0];
    assign _4949 = { _4947,
                     _2189 };
    assign _4958 = g_data_left_0 ? _4957 : _4949;
    assign _4959 = _671 ? g_crc_0 : _4958;
    assign _4960 = _1039 ? _4959 : g_crc_0;
    assign _4961 = _1031 ? _4960 : g_crc_0;
    assign _4988 = _641 ? _4987 : _4961;
    assign _4989 = _448 ? _330 : _4988;
    assign _4991 = _446 ? _2546 : _4989;
    assign _340 = _4991;
    always @(posedge _387) begin
        if (_385)
            g_crc_0 <= _2546;
        else
            g_crc_0 <= _340;
    end
    assign _3565 = g_crc_0[31:31];
    assign _3566 = _3565 ^ _328;
    assign _4194 = g_data_left_0 ? _4193 : _3566;
    assign _4195 = _671 ? _695 : _4194;
    assign _4992 = _1039 ? _4195 : g_last_0;
    assign _4993 = _1031 ? _4992 : g_last_0;
    assign _4995 = _641 ? _4994 : _4993;
    assign _4997 = _448 ? _2191 : _4995;
    assign _341 = _4997;
    always @(posedge _387) begin
        if (_385)
            g_last_0 <= vdd;
        else
            g_last_0 <= _341;
    end
    assign _694 = ~ g_last_0;
    assign _691 = _348 == _2502;
    assign _695 = _691 ? _694 : gnd;
    assign _4999 = _362 == _2502;
    assign _5000 = _4999 ? _469 : g_prev_0;
    assign _5001 = _641 ? _5000 : g_prev_0;
    assign _5003 = _448 ? _2191 : _5001;
    assign _342 = _5003;
    always @(posedge _387) begin
        if (_385)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _342;
    end
    assign _688 = _469 == g_prev_0;
    assign _5004 = _570 ? _469 : _684;
    assign _5005 = _641 ? _684 : _5004;
    assign _343 = _5005;
    always @(posedge _387) begin
        if (_385)
            _684 <= _2189;
        else
            _684 <= _343;
    end
    assign _680 = ~ _570;
    assign _5007 = _570 ? _2191 : _678;
    assign _5009 = _641 ? _2189 : _5007;
    assign _5011 = _448 ? _2189 : _5009;
    assign _344 = _5011;
    always @(posedge _387) begin
        if (_385)
            _678 <= _2189;
        else
            _678 <= _344;
    end
    assign _674 = ~ _366;
    assign _675 = _480 & _674;
    assign _679 = _675 & _678;
    assign _681 = _679 & _680;
    assign _685 = _681 ? _684 : _469;
    assign _673 = _362 == _2502;
    assign _689 = _673 ? _688 : _685;
    assign _696 = _689 == _695;
    assign _697 = ~ _696;
    assign _698 = _671 & _697;
    assign _5022 = _698 ? _5017 : _5021;
    assign _5013 = g_cnt_0 + _5357;
    assign _5014 = g_data_left_0 ? _5013 : g_cnt_0;
    assign _5015 = _671 ? g_cnt_0 : _5014;
    assign _5016 = _1039 ? _5015 : g_cnt_0;
    assign _5017 = _1031 ? _5016 : g_cnt_0;
    assign _5023 = _641 ? _5022 : _5017;
    assign _5025 = _448 ? _2036 : _5023;
    assign _345 = _5025;
    always @(posedge _387) begin
        if (_385)
            g_cnt_0 <= _2036;
        else
            g_cnt_0 <= _345;
    end
    assign g_data_left_0 = g_cnt_0 < _995;
    assign _1032 = _671 | g_data_left_0;
    assign _1039 = _1032 | _1038;
    assign _5042 = _1039 ? _5041 : g_run_0;
    assign _5043 = _1031 ? _5042 : g_run_0;
    assign _5061 = _641 ? _5060 : _5043;
    assign _5063 = _448 ? _658 : _5061;
    assign _346 = _5063;
    always @(posedge _387) begin
        if (_385)
            g_run_0 <= _658;
        else
            g_run_0 <= _346;
    end
    assign _670 = g_run_0 == _197;
    assign _348 = host_lane0_stuff;
    assign _665 = _348 == _3146;
    assign _666 = ~ _665;
    assign _671 = _666 & _670;
    assign _2154 = ~ _671;
    assign _2155 = _2154 & g_data_left_0;
    assign _2158 = _2155 & _2157;
    assign _637 = ~ _631;
    assign _638 = _634 & _637;
    always @(posedge _387) begin
        if (_385)
            _634 <= _2189;
        else
            _634 <= _631;
    end
    assign _635 = ~ _634;
    assign _627 = _457[7:7];
    assign _626 = _457[6:6];
    assign _625 = _457[5:5];
    assign _624 = _457[4:4];
    assign _623 = _457[3:3];
    assign _622 = _457[2:2];
    assign _621 = _457[1:1];
    assign _620 = _457[0:0];
    assign _350 = host_lane0_clk_pin;
    always @* begin
        case (_350)
        0:
            _628 <= _620;
        1:
            _628 <= _621;
        2:
            _628 <= _622;
        3:
            _628 <= _623;
        4:
            _628 <= _624;
        5:
            _628 <= _625;
        6:
            _628 <= _626;
        default:
            _628 <= _627;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _631 <= _2189;
        else
            _631 <= _628;
    end
    assign _636 = _631 & _635;
    assign _352 = host_lane0_clk_edge;
    assign _639 = _352 ? _638 : _636;
    assign _1027 = g_ph_0 == _2036;
    assign _595 = _570 & _594;
    assign _596 = _595 & g_hoff_0;
    assign _1024 = ~ _596;
    assign _1023 = ~ _590;
    assign _1025 = _1023 & _1024;
    assign _1028 = _1025 & _1027;
    assign _1029 = _483 ? vdd : _1028;
    assign _1030 = _366 ? _639 : _1029;
    assign _1021 = ~ _371;
    assign _1020 = _453 | _1019;
    assign _1022 = _1020 & _1021;
    assign _1031 = _1022 & _1030;
    assign _2159 = _1031 & _2158;
    assign _2165 = _2159 & _2164;
    assign _5064 = ~ _371;
    assign _5065 = _373 & _5064;
    assign _5066 = _5065 & _2165;
    assign _5070 = _5066 ? _2189 : _5068;
    assign _5072 = _4322 ? _2189 : _5070;
    assign _5074 = _4320 ? _2189 : _5072;
    assign _353 = _5074;
    always @(posedge _387) begin
        if (_385)
            _4109 <= _2189;
        else
            _4109 <= _353;
    end
    assign _5076 = _4109 | _5075;
    assign _354 = _5076;
    assign _1016 = ~ _371;
    assign _1017 = _373 & _1016;
    assign _1018 = _478 & _1017;
    assign _1019 = _1018 & _354;
    assign _4223 = _478 & _476;
    assign _4222 = _453 | _486;
    assign _4224 = _4222 | _4223;
    assign _4225 = _4224 | _1019;
    assign _4227 = _4225 & _4226;
    assign _5087 = _4227 ? _5086 : g_ph_0;
    assign _5089 = _448 ? _2036 : _5087;
    assign _355 = _5089;
    always @(posedge _387) begin
        if (_385)
            g_ph_0 <= _2036;
        else
            g_ph_0 <= _355;
    end
    assign _591 = g_ph_0 < _576;
    assign _520 = _512[7:7];
    assign _519 = _512[6:6];
    assign _518 = _512[5:5];
    assign _517 = _512[4:4];
    assign _516 = _512[3:3];
    assign _515 = _512[2:2];
    assign _514 = _512[1:1];
    assign _357 = pins_hn;
    always @(posedge _387) begin
        if (_385)
            _512 <= _421;
        else
            _512 <= _357;
    end
    assign _513 = _512[0:0];
    always @* begin
        case (_364)
        0:
            _521 <= _513;
        1:
            _521 <= _514;
        2:
            _521 <= _515;
        3:
            _521 <= _516;
        4:
            _521 <= _517;
        5:
            _521 <= _518;
        6:
            _521 <= _519;
        default:
            _521 <= _520;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _524 <= _2189;
        else
            _524 <= _521;
    end
    assign _525 = _524 == _469;
    assign _545 = ~ g_hoff_0;
    assign _546 = _545 & _525;
    assign _594 = _546 ? _593 : _591;
    assign _585 = _550[17:0];
    assign _583 = _550[18:18];
    assign _584 = ~ _583;
    assign _586 = { _584,
                    _585 };
    assign _581 = _578[17:0];
    assign _572 = _360[15:1];
    assign _573 = { _2189,
                    _572 };
    always @(posedge _387) begin
        if (_385)
            _576 <= _2036;
        else
            _576 <= _573;
    end
    assign _578 = { gnd,
                    _576,
                    _2502 };
    assign _579 = _578[18:18];
    assign _580 = ~ _579;
    assign _582 = { _580,
                    _581 };
    assign _587 = _582 < _586;
    assign _5090 = _587 | _594;
    assign _5091 = _570 & _5090;
    assign _5096 = _5091 ? _5095 : _5094;
    assign _5098 = _448 ? _2189 : _5096;
    assign _358 = _5098;
    always @(posedge _387) begin
        if (_385)
            g_hoff_0 <= _2189;
        else
            g_hoff_0 <= _358;
    end
    assign _527 = g_hoff_0 & _526;
    assign _544 = _527 ? _543 : _542;
    assign _550 = { _544,
                    _549,
                    vdd };
    assign _551 = _550[18:18];
    assign _552 = ~ _551;
    assign _554 = { _552,
                    _553 };
    assign _505 = _502[17:0];
    assign _498 = { _658,
                    _360 };
    assign _360 = host_lane0_div_int;
    assign _491 = _360[15:1];
    assign _492 = { _2189,
                    _491 };
    assign _493 = { _658,
                    _492 };
    assign _494 = _493[16:0];
    assign _496 = { _494,
                    _3146 };
    assign _499 = _496 - _498;
    always @(posedge _387) begin
        if (_385)
            _502 <= _562;
        else
            _502 <= _499;
    end
    assign _503 = _502[18:18];
    assign _504 = ~ _503;
    assign _506 = { _504,
                    _505 };
    assign _555 = _506 < _554;
    assign _569 = _555 & _568;
    assign _486 = g_mode_0 == _2418;
    assign _487 = _453 | _486;
    assign _484 = _476 & _480;
    assign _488 = _484 & _487;
    assign _570 = _488 & _569;
    assign _588 = _570 & _587;
    assign _590 = _588 & _589;
    assign _616 = _590 ? _615 : _614;
    assign _362 = host_lane0_code;
    assign _480 = _362 == _2503;
    assign _481 = ~ _480;
    assign _482 = _478 | _481;
    assign _475 = ~ _366;
    always @(posedge _387) begin
        if (_385)
            _472 <= _2189;
        else
            _472 <= _469;
    end
    assign _465 = _457[7:7];
    assign _464 = _457[6:6];
    assign _463 = _457[5:5];
    assign _462 = _457[4:4];
    assign _461 = _457[3:3];
    assign _460 = _457[2:2];
    assign _459 = _457[1:1];
    assign _458 = _457[0:0];
    assign _364 = host_lane0_data_pin;
    always @* begin
        case (_364)
        0:
            _466 <= _458;
        1:
            _466 <= _459;
        2:
            _466 <= _460;
        3:
            _466 <= _461;
        4:
            _466 <= _462;
        5:
            _466 <= _463;
        6:
            _466 <= _464;
        default:
            _466 <= _465;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _469 <= _2189;
        else
            _469 <= _466;
    end
    assign _473 = _469 ^ _472;
    assign _474 = _371 & _473;
    assign _476 = _474 & _475;
    assign _483 = _476 & _482;
    assign _619 = _483 ? _618 : _616;
    assign _366 = host_lane0_clk_pin_en;
    assign _640 = _366 ? _639 : _619;
    assign _453 = g_mode_0 == _2503;
    assign _454 = _453 & _371;
    assign _641 = _454 & _640;
    assign _5160 = _641 ? _5159 : _5108;
    assign _1014 = _368 == _660;
    assign _5162 = _1014 ? _3146 : _5160;
    assign _4931 = _368 == _2257;
    assign _5169 = _4931 ? _5168 : _5162;
    assign _448 = _368 == _699;
    assign _5176 = _448 ? _5175 : _5169;
    assign _445 = _368 == _661;
    assign _446 = _445 | _394;
    assign _5178 = _446 ? _3146 : _5176;
    assign _367 = _5178;
    always @(posedge _387) begin
        if (_385)
            g_mode_0 <= _3146;
        else
            g_mode_0 <= _367;
    end
    assign _478 = g_mode_0 == _2502;
    assign _2202 = _478 | _453;
    assign _4322 = _368 == _699;
    assign _5184 = _4322 ? _2191 : _4104;
    assign _4318 = _368 == _661;
    assign _3196 = _1620[90:88];
    assign _3195 = _1614[90:88];
    assign _3194 = _1608[90:88];
    assign _3193 = _1236[90:88];
    always @* begin
        case (f_winner)
        0:
            _3197 <= _3193;
        1:
            _3197 <= _3194;
        2:
            _3197 <= _3195;
        default:
            _3197 <= _3196;
        endcase
    end
    assign _1620 = _1235[511:400];
    assign _3189 = _1620[87:87];
    assign _1614 = _1235[399:288];
    assign _3188 = _1614[87:87];
    assign _3187 = _1608[87:87];
    assign _3186 = _1236[87:87];
    always @* begin
        case (f_winner)
        0:
            _3190 <= _3186;
        1:
            _3190 <= _3187;
        2:
            _3190 <= _3188;
        default:
            _3190 <= _3189;
        endcase
    end
    assign _5179 = ~ _3190;
    assign _5180 = _2053 & _5179;
    assign _5182 = _5180 ? _3197 : _658;
    assign _368 = _5182;
    assign _4316 = _368 == _660;
    assign _4319 = _4316 | _4318;
    assign _4320 = _4319 | _394;
    assign _5186 = _4320 ? _2189 : _5184;
    assign _369 = _5186;
    always @(posedge _387) begin
        if (_385)
            _4104 <= _2189;
        else
            _4104 <= _369;
    end
    assign _371 = host_lane0_dir;
    assign _4100 = ~ _371;
    assign _373 = host_pkt0_en;
    assign _4101 = _373 & _4100;
    assign _4105 = _4101 & _4104;
    assign _4106 = _4105 & _2202;
    assign _4111 = _4106 & _4110;
    assign _4116 = _4111 & _4115;
    assign f_pkt_tx_req0 = _4116 & _2359;
    assign _4323 = f_pkt_tx_req0 | _4119;
    assign _4098 = ~ _2307;
    assign _2311 = f_fetch_rd | f_sweeping;
    assign _2315 = _2311 | f_store_we;
    assign _4097 = ~ _2315;
    assign _4099 = _4097 & _4098;
    assign f_pkt_g0 = _4099 & _4323;
    assign _5187 = f_pkt_g0 & _4119;
    assign _5189 = _5187 | _5188;
    assign _5191 = _5189 | _5190;
    assign _375 = host_spec_locs_we;
    assign f_spec_we = _375 & _2206;
    assign _5193 = f_spec_we ? _2189 : _5191;
    assign _376 = _5193;
    always @(posedge _387) begin
        if (_385)
            _2307 <= _2189;
        else
            _2307 <= _376;
    end
    assign f_rmw_go = _2307 & _2316;
    assign _4495 = f_rmw_go ? _4494 : _4493;
    assign _5194 = _4495[11:4];
    assign _2313 = ~ f_sweeping;
    assign _378 = host_rec_we;
    assign _2312 = _378 & _2206;
    assign f_store_we = _2312 & _2313;
    assign _5195 = f_store_we ? _174 : _5194;
    assign _5197 = f_sweeping ? _5196 : _5195;
    assign _2309 = f_beat < _661;
    assign f_fetch_rd = f_in_fetch & _2309;
    assign _5200 = f_fetch_rd ? _5199 : _5197;
    assign _5286 = _5285[_5200];
    always @(posedge _387) begin
        if (_5292)
            _5293 <= _5286;
    end
    assign _379 = _5293;
    assign _1280 = f_beat == _661;
    assign _1281 = f_in_fetch & _1280;
    assign _1282 = _1281 ? _379 : _1225;
    assign _1295 = { _1282,
                     _1286,
                     _1290,
                     _1294 };
    assign _1657 = _1295[287:176];
    assign _1658 = _1657[41:26];
    assign _1659 = { gnd,
                     _1658 };
    assign _1701 = _1659 + _1700;
    always @(posedge _387) begin
        if (_385)
            _1704 <= _1993;
        else
            _1704 <= _1701;
    end
    assign gnd = 1'b0;
    assign _1656 = { gnd,
                     _1653 };
    assign _1705 = _1656 < _1704;
    assign _1706 = ~ _1705;
    assign _1710 = _1706 | _1709;
    assign _1719 = _1710 & _1718;
    assign _5321 = _1274 + _5357;
    assign _5317 = _1274 == _2455;
    assign _5318 = ~ _5317;
    assign _5319 = _5315 & _5318;
    assign _5322 = _5319 ? _5321 : _1274;
    assign _5301 = _5300[2:2];
    assign _5302 = _2054 & _5301;
    assign _5324 = _5302 ? _2036 : _5322;
    assign _5326 = _2284 ? _2036 : _5324;
    assign _380 = _5326;
    always @(posedge _387) begin
        if (_385)
            _1274 <= _2036;
        else
            _1274 <= _380;
    end
    assign _5338 = _1271 + _5357;
    assign _5334 = _1271 == _2455;
    assign _5335 = ~ _5334;
    assign _5313 = 9'b111111111;
    assign _5314 = _5306 == _5313;
    assign _5311 = 6'b111111;
    assign _5310 = _5306[5:0];
    assign _5312 = _5310 == _5311;
    assign _5305 = 9'b000000000;
    assign _5327 = 9'b000000001;
    assign _5328 = _5306 + _5327;
    assign _5330 = _2284 ? _5305 : _5328;
    assign _381 = _5330;
    always @(posedge _387) begin
        if (_385)
            _5306 <= _5305;
        else
            _5306 <= _381;
    end
    assign _5307 = _5306[2:0];
    assign _5309 = _5307 == _2251;
    assign _5303 = _1603[63:62];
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
    assign _5339 = _5336 ? _5338 : _1271;
    assign _5331 = _5300[1:1];
    assign _5332 = _2054 & _5331;
    assign _5341 = _5332 ? _2036 : _5339;
    assign _5343 = _2284 ? _2036 : _5341;
    assign _382 = _5343;
    always @(posedge _387) begin
        if (_385)
            _1271 <= _2036;
        else
            _1271 <= _382;
    end
    assign _1652 = _1608[25:24];
    always @* begin
        case (_1652)
        0:
            _1653 <= _1268;
        1:
            _1653 <= _1271;
        2:
            _1653 <= _1274;
        default:
            _1653 <= _1274;
        endcase
    end
    assign _1655 = _1653 == _2455;
    assign _1723 = _1655 ? _1722 : _1719;
    always @(posedge _387) begin
        if (_385)
            _1256 <= _421;
        else
            _1256 <= _1240;
    end
    assign f_chg_now = _1240 ^ _1256;
    assign _5345 = _1212 == _2503;
    assign _5347 = _5345 ? _421 : _1253;
    assign _5344 = _1212 == _2502;
    assign _5348 = _5344 ? f_changed_all : _5347;
    assign _5350 = _2284 ? _421 : _5348;
    assign _383 = _5350;
    always @(posedge _387) begin
        if (_385)
            _1253 <= _421;
        else
            _1253 <= _383;
    end
    assign f_changed_all = _1253 | f_chg_now;
    assign _1646 = f_changed_all & f_chgmask1;
    assign _1648 = _1646 == _421;
    assign _1649 = ~ _1648;
    assign f_chgmask1 = _1608[23:16];
    assign _1645 = f_chgmask1 == _421;
    assign _1650 = _1645 | _1649;
    assign _1639 = _1608[7:0];
    assign _1637 = _1608[15:8];
    assign vdd = 1'b1;
    assign _385 = clear;
    assign _387 = clock;
    assign _389 = pins_in;
    always @(posedge _387) begin
        if (_385)
            _457 <= _421;
        else
            _457 <= _389;
    end
    always @(posedge _387) begin
        if (_385)
            _1240 <= _421;
        else
            _1240 <= _457;
    end
    assign _1638 = _1240 ^ _1637;
    assign _1640 = _1638 & _1639;
    assign _1642 = _1640 == _421;
    assign _1608 = _1235[287:176];
    assign f_valid1 = _1608[111:111];
    assign _1643 = f_valid1 & _1642;
    assign _1651 = _1643 & _1650;
    assign _1724 = _1651 & _1723;
    assign _1729 = _1724 & _1728;
    assign _1768 = _1729 & _1767;
    assign _1769 = f_in_eval & _1768;
    assign _1773 = _1769 & _1772;
    assign f_fire1 = _1773 & _1635;
    assign _2059 = f_fire1 ? _2502 : _2057;
    assign f_winner = f_fire0 ? _3146 : _2059;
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
    assign _5300 = _1220 ? _5299 : _5298;
    assign _5351 = _5300[0:0];
    assign _1219 = f_beat == _661;
    assign f_in_fetch = _1212 == _2502;
    assign _1220 = f_in_fetch & _1219;
    assign _2054 = _1220 | _2053;
    assign _5352 = _2054 & _5351;
    assign _5361 = _5352 ? _2036 : _5359;
    assign _5363 = _2284 ? _2036 : _5361;
    assign _390 = _5363;
    always @(posedge _387) begin
        if (_385)
            _1268 <= _2036;
        else
            _1268 <= _390;
    end
    assign _2398 = _1603[33:32];
    always @* begin
        case (_2398)
        0:
            _2399 <= _1268;
        1:
            _2399 <= _1271;
        2:
            _2399 <= _1274;
        default:
            _2399 <= _1274;
        endcase
    end
    assign _2397 = _1603[49:34];
    assign _2400 = _2397 < _2399;
    assign _1603 = _1235[63:0];
    assign _2395 = _1603[31:31];
    assign _2393 = ~ _2053;
    assign _2394 = f_in_eval & _2393;
    assign _2396 = _2394 & _2395;
    assign _2401 = _2396 & _2400;
    assign _2406 = _2401 & _2405;
    assign _2414 = _2406 | f_unexp_now;
    assign f_viol_now = _2414 | f_amb_now;
    assign _5369 = f_viol_now ? _5368 : f_beat;
    assign _5372 = _2053 ? _5371 : _5369;
    assign _5365 = _1212 == _2503;
    assign _5373 = _5365 ? _5372 : f_beat;
    assign _5364 = _1212 == _2502;
    assign _5376 = _5364 ? _5375 : _5373;
    assign _5378 = _2284 ? _658 : _5376;
    assign _391 = _5378;
    always @(posedge _387) begin
        if (_385)
            f_beat <= _658;
        else
            f_beat <= _391;
    end
    assign _5381 = f_beat == _661;
    assign _5382 = _5381 ? _379 : _1225;
    assign _5379 = _1212 == _2502;
    assign _5383 = _5379 ? _5382 : _1225;
    assign _392 = _5383;
    always @(posedge _387) begin
        if (_385)
            _1225 <= _1224;
        else
            _1225 <= _392;
    end
    assign _1235 = { _1225,
                     _1228,
                     _1231,
                     _1234 };
    assign _1236 = _1235[175:64];
    assign f_valid0 = _1236[111:111];
    assign _1247 = f_valid0 & _1246;
    assign _1264 = _1247 & _1263;
    assign _1507 = _1264 & _1506;
    assign _1545 = _1507 & _1544;
    assign _1592 = _1545 & _1591;
    assign f_in_eval = _1212 == _2503;
    assign _1593 = f_in_eval & _1592;
    assign _1602 = _1593 & _1601;
    assign f_fire0 = _1602 & _1635;
    assign _1775 = f_fire0 | f_fire1;
    assign _1914 = _1775 | f_fire2;
    assign _2053 = _1914 | f_fire3;
    assign _5402 = _2053 ? _5401 : _5399;
    assign _5387 = _1212 == _2418;
    assign _5389 = _5387 ? _3146 : _1212;
    assign _5385 = _1212 == _2503;
    assign _5403 = _5385 ? _5402 : _5389;
    assign _5384 = _1212 == _2502;
    assign _5406 = _5384 ? _5405 : _5403;
    assign _394 = host_stop;
    assign _5408 = _394 ? _3146 : _5406;
    assign _5410 = _2284 ? _2502 : _5408;
    assign _395 = _5410;
    always @(posedge _387) begin
        if (_385)
            _1212 <= _3146;
        else
            _1212 <= _395;
    end
    assign _2206 = _1212 == _3146;
    assign _397 = host_verify;
    assign _3303 = _397 & _2206;
    assign _3305 = _3303 & _3304;
    assign _5412 = _3305 ? _2191 : f_sweeping;
    assign _5422 = f_sweeping ? _5421 : _5412;
    assign _398 = _5422;
    always @(posedge _387) begin
        if (_385)
            f_sweeping <= _2189;
        else
            f_sweeping <= _398;
    end
    assign _5435 = f_sweeping ? _5434 : _5428;
    assign _399 = _5435;
    always @(posedge _387) begin
        if (_385)
            f_image_valid <= _2189;
        else
            f_image_valid <= _399;
    end
    assign _401 = host_start;
    assign _2283 = _401 & f_image_valid;
    assign _2284 = _2283 & _2229;
    assign _5459 = _2284 ? _421 : _5457;
    assign _402 = _5459;
    always @(posedge _387) begin
        if (_385)
            f_pout <= _421;
        else
            f_pout <= _402;
    end
    assign _3228 = f_pout[7:7];
    assign _404 = host_pin_src;
    assign _3224 = _404[23:21];
    always @* begin
        case (_3224)
        0:
            _3235 <= _3228;
        1:
            _3235 <= f_lane0_out;
        2:
            _3235 <= _3229;
        3:
            _3235 <= _3230;
        4:
            _3235 <= _3232;
        5:
            _3235 <= f_lane1_out;
        6:
            _3235 <= _3233;
        default:
            _3235 <= _3234;
        endcase
    end
    assign _3299 = { _3235,
                     _3244,
                     _3253,
                     _3262,
                     _3271,
                     _3280,
                     _3289,
                     _3298 };
    assign _5461 = _3299 & _5460;
    assign pins_out = _5461;
    assign pins_oe = _3302;
    assign st_running = _3159;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2120;
    assign st_accepting = _3158;
    assign st_taken = _3156;
    assign st_taken_edge = _3153;
    assign st_viol = _3150;
    assign st_viol_kind = _3147;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1064;
    assign st_tx_empty = _1523;
    assign st_rx_data = _3142;
    assign st_rx_empty = _2933;
    assign st_vlog_data = _2931;
    assign st_vlog_empty = _2442;
    assign st_cov_rdata = _2554;
    assign st_irq = _2446;
    assign st_halted_viol = _2379;
    assign st_rx_overflow = _2372;
    assign st_vlog_overflow = _2294;
    assign st_cov_overrun = _2287;
    assign st_host_err = _2270;
    assign st_host_err_cause = _2275;
    assign st_lane_active = _2203;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2190;
    assign st_drops = _2140;
    assign st_lane_status = _981;
    assign st_pkt_busy = _184;
    assign st_pkt_rdata = _422;
    assign st_pkt_cnt = _416;
    assign st_spec_locs = _409;

endmodule
