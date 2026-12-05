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
    wire [7:0] _2080;
    wire _2076;
    wire _2077;
    wire _2070;
    wire _2071;
    wire _2078;
    wire [7:0] _2081;
    wire [7:0] _2083;
    wire [7:0] _11;
    reg [7:0] _2074;
    wire [7:0] _2095;
    wire _2091;
    wire _2092;
    wire _2093;
    wire [7:0] _2096;
    wire [7:0] _2098;
    wire [7:0] _12;
    reg [7:0] _2089;
    wire [7:0] _2122;
    wire _2118;
    wire _2119;
    wire _2120;
    wire [7:0] _2123;
    wire _14;
    wire [7:0] _2125;
    wire [7:0] _15;
    reg [7:0] _2116;
    wire [39:0] _2126;
    wire _2175;
    wire _2177;
    wire _2139;
    wire _2173;
    wire _2178;
    wire _2180;
    wire _17;
    reg _2176;
    wire [1:0] _2189;
    wire [2:0] _2262;
    wire [2:0] _2264;
    wire [2:0] _22;
    reg [2:0] _2261;
    wire _2257;
    wire [2:0] _2247;
    wire [2:0] _2243;
    wire [2:0] _2244;
    wire [2:0] _2248;
    wire [2:0] _2239;
    wire [2:0] _2238;
    wire [2:0] _2240;
    wire [2:0] _2237;
    wire [2:0] _2241;
    wire [2:0] _2249;
    wire _2225;
    wire _2221;
    wire _2222;
    wire _2223;
    wire _2224;
    wire _2226;
    wire _2234;
    wire _2216;
    wire _2217;
    wire _2218;
    wire _2208;
    wire _2209;
    wire [1:0] _25;
    wire _2206;
    wire _2207;
    wire _2210;
    wire _2219;
    wire _2202;
    wire _2198;
    wire _2203;
    wire _2196;
    wire _27;
    wire _2195;
    wire _2197;
    wire _2204;
    wire _2193;
    wire _2190;
    wire _2194;
    wire _2205;
    wire _2220;
    wire _2235;
    wire [2:0] _2250;
    wire _2252;
    wire _2253;
    wire _2258;
    wire _2266;
    wire _29;
    wire _2268;
    wire _30;
    reg _2256;
    wire _2111;
    wire _2112;
    wire _2103;
    wire _2113;
    wire _2275;
    wire _2277;
    wire _32;
    reg _2273;
    wire _2086;
    wire _2282;
    wire _2284;
    wire _34;
    reg _2280;
    wire _2323;
    wire f_pkt_drop1;
    wire _36;
    wire _2347;
    wire f_pkt_drop0;
    wire _37;
    wire _2354;
    wire _2352;
    wire _2068;
    wire _2061;
    wire _2069;
    wire _1178;
    wire _1174;
    wire _1179;
    wire _2349;
    wire _38;
    wire _2350;
    wire _2351;
    wire _2353;
    wire _2355;
    wire _2360;
    wire _2362;
    wire _39;
    reg _2358;
    wire _2366;
    wire _2367;
    wire _2372;
    wire _43;
    wire _2374;
    wire _2376;
    wire _44;
    reg _2370;
    wire _2405;
    wire _2407;
    wire _2403;
    wire _2409;
    wire _2410;
    wire _2411;
    wire _2378;
    wire _2412;
    wire _2414;
    wire _45;
    reg _2365;
    wire _2429;
    wire [4:0] _47;
    wire [5:0] _2422;
    wire _2423;
    wire _2424;
    wire _49;
    wire _2425;
    wire [4:0] _2417;
    wire [4:0] _2415;
    wire [4:0] _51;
    wire _2416;
    wire [4:0] _2418;
    wire [5:0] _2419;
    wire _2420;
    wire _2421;
    wire _2426;
    wire _2430;
    wire _2431;
    wire _2432;
    wire _2534;
    wire _2533;
    wire _2535;
    wire [31:0] _2532;
    wire _2526;
    wire _2524;
    wire _2522;
    wire _54;
    wire _2521;
    wire _2523;
    wire _2525;
    wire f_host_cov_we;
    wire _2528;
    wire [11:0] _2515;
    wire _2512;
    wire _2513;
    wire [11:0] _2514;
    wire _2516;
    wire [11:0] _2517;
    wire [11:0] _2518;
    wire [11:0] _2504;
    wire [11:0] _2465;
    wire [11:0] _2462;
    wire [12:0] _2459;
    wire [9:0] _2456;
    wire [12:0] _2457;
    wire [12:0] _2458;
    reg [2:0] _2433;
    wire [2:0] _55;
    reg [2:0] _2453;
    wire [12:0] _2454;
    wire [12:0] _2439;
    wire [12:0] _2438;
    wire [15:0] _2434;
    wire _2437;
    wire [12:0] _2440;
    wire [12:0] _56;
    reg [12:0] _2449;
    wire _2455;
    wire [12:0] _2460;
    wire [12:0] _2446;
    wire _2461;
    wire [11:0] _2464;
    wire [15:0] _2441;
    wire _2442;
    wire _57;
    reg _2445;
    wire [11:0] _2466;
    wire [11:0] _58;
    reg [11:0] _2505;
    wire [11:0] _2469;
    reg [1:0] _2435;
    reg [15:0] _2436;
    wire [15:0] _2467;
    wire _2468;
    wire [11:0] _2471;
    wire [11:0] _59;
    reg [11:0] _2502;
    wire _2506;
    wire _2507;
    wire [11:0] _2508;
    wire [11:0] _2499;
    wire _2509;
    wire [11:0] _2510;
    wire _2498;
    wire [11:0] _2511;
    wire [7:0] _2494;
    wire [1:0] _2489;
    wire [1:0] _2488;
    wire _2473;
    wire _2472;
    wire _2474;
    wire _60;
    reg _2487;
    wire [1:0] _2490;
    wire [6:0] _2484;
    wire [8:0] _2491;
    wire [7:0] _2482;
    wire [8:0] _2483;
    wire [8:0] _2492;
    wire _2493;
    wire [7:0] _2496;
    wire [31:0] _2519;
    wire [31:0] _62;
    wire [31:0] _2520;
    reg [31:0] _2529[0:255];
    wire [7:0] _63;
    reg [7:0] _2480;
    wire [7:0] _2107;
    wire [7:0] _64;
    reg [7:0] _2110;
    wire [7:0] _66;
    wire [7:0] _2477;
    wire _2475;
    wire _68;
    wire _2099;
    wire _2476;
    wire _69;
    reg _2102;
    wire _70;
    reg _2201;
    wire [7:0] _2481;
    wire [31:0] _2530;
    reg [31:0] _2536;
    wire [31:0] _71;
    wire _2537;
    wire _2538;
    wire [31:0] _2540;
    wire _2914;
    wire _2915;
    wire [47:0] _2912;
    reg [47:0] _2916;
    wire _2908;
    wire _2909;
    reg [47:0] _2910;
    wire _2902;
    wire _2903;
    reg [47:0] _2904;
    wire _2896;
    wire _2897;
    reg [47:0] _2898;
    wire _2890;
    wire _2891;
    reg [47:0] _2892;
    wire _2884;
    wire _2885;
    reg [47:0] _2886;
    wire _2878;
    wire _2879;
    reg [47:0] _2880;
    wire [2:0] _2547;
    wire [2:0] _2548;
    wire [2:0] _74;
    reg [2:0] _2545;
    wire _2872;
    wire _2873;
    wire [2:0] _2839;
    wire [28:0] _2556;
    wire [28:0] _2555;
    wire [28:0] _2558;
    wire [28:0] _2559;
    wire [2:0] _2552;
    wire _2554;
    wire [28:0] _2560;
    wire [28:0] _75;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2837;
    wire [2:0] _2578;
    wire _2574;
    wire _2575;
    wire _2572;
    wire _2576;
    wire [2:0] _2579;
    wire _2569;
    wire _2570;
    wire _2567;
    wire _2566;
    wire _2568;
    wire _2571;
    wire [2:0] _2581;
    wire _2562;
    wire [2:0] _2582;
    wire [2:0] _76;
    reg [2:0] _2565;
    wire _2828;
    wire [2:0] _2830;
    wire [2:0] _2599;
    wire _2595;
    wire _2596;
    wire _2593;
    wire _2597;
    wire [2:0] _2600;
    wire _2590;
    wire _2591;
    wire _2588;
    wire _2587;
    wire _2589;
    wire _2592;
    wire [2:0] _2602;
    wire _2583;
    wire [2:0] _2603;
    wire [2:0] _77;
    reg [2:0] _2586;
    wire _2825;
    wire [2:0] _2827;
    wire [2:0] _2831;
    wire [2:0] _2620;
    wire _2616;
    wire _2617;
    wire _2614;
    wire _2618;
    wire [2:0] _2621;
    wire _2611;
    wire _2612;
    wire _2609;
    wire _2608;
    wire _2610;
    wire _2613;
    wire [2:0] _2623;
    wire _2604;
    wire [2:0] _2624;
    wire [2:0] _78;
    reg [2:0] _2607;
    wire _2821;
    wire [2:0] _2823;
    wire [2:0] _2641;
    wire _2637;
    wire _2638;
    wire _2635;
    wire _2639;
    wire [2:0] _2642;
    wire _2632;
    wire _2633;
    wire _2630;
    wire _2629;
    wire _2631;
    wire _2634;
    wire [2:0] _2644;
    wire _2625;
    wire [2:0] _2645;
    wire [2:0] _79;
    reg [2:0] _2628;
    wire _2818;
    wire [2:0] _2820;
    wire [2:0] _2824;
    wire [2:0] _2832;
    wire [2:0] _2662;
    wire _2658;
    wire _2659;
    wire _2656;
    wire _2660;
    wire [2:0] _2663;
    wire _2653;
    wire _2654;
    wire _2651;
    wire _2650;
    wire _2652;
    wire _2655;
    wire [2:0] _2665;
    wire _2646;
    wire [2:0] _2666;
    wire [2:0] _80;
    reg [2:0] _2649;
    wire _2813;
    wire [2:0] _2815;
    wire [2:0] _2683;
    wire _2679;
    wire _2680;
    wire _2677;
    wire _2681;
    wire [2:0] _2684;
    wire _2674;
    wire _2675;
    wire _2672;
    wire _2671;
    wire _2673;
    wire _2676;
    wire [2:0] _2686;
    wire _2667;
    wire [2:0] _2687;
    wire [2:0] _81;
    reg [2:0] _2670;
    wire _2810;
    wire [2:0] _2812;
    wire [2:0] _2816;
    wire [2:0] _2704;
    wire _2700;
    wire _2701;
    wire _2698;
    wire _2702;
    wire [2:0] _2705;
    wire _2695;
    wire _2696;
    wire _2693;
    wire _2692;
    wire _2694;
    wire _2697;
    wire [2:0] _2707;
    wire _2688;
    wire [2:0] _2708;
    wire [2:0] _82;
    reg [2:0] _2691;
    wire _2806;
    wire [2:0] _2808;
    wire [2:0] _2725;
    wire _2721;
    wire _2722;
    wire _2719;
    wire _2723;
    wire [2:0] _2726;
    wire _2716;
    wire _2717;
    wire _2714;
    wire _2713;
    wire _2715;
    wire _2718;
    wire [2:0] _2728;
    wire _2709;
    wire [2:0] _2729;
    wire [2:0] _83;
    reg [2:0] _2712;
    wire _2803;
    wire [2:0] _2805;
    wire [2:0] _2809;
    wire [2:0] _2817;
    wire [2:0] _2833;
    wire _2798;
    wire _2797;
    wire _2799;
    wire _2795;
    wire _2794;
    wire _2796;
    wire _2800;
    wire _2791;
    wire _2790;
    wire _2792;
    wire _2788;
    wire _2787;
    wire _2789;
    wire _2793;
    wire _2801;
    wire [2:0] _2834;
    wire _2776;
    wire _2775;
    wire _2777;
    wire [2:0] _2779;
    wire _2771;
    wire _2770;
    wire _2772;
    wire [2:0] _2774;
    wire _2780;
    wire [2:0] _2781;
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
    wire _2782;
    wire [2:0] _2783;
    wire _2750;
    wire _2749;
    wire _2751;
    wire [2:0] _2753;
    wire _2745;
    wire _2744;
    wire _2746;
    wire [2:0] _2748;
    wire _2754;
    wire [2:0] _2755;
    wire _2738;
    wire _2737;
    wire _2739;
    wire [2:0] _2741;
    wire _2733;
    wire _2732;
    wire _2734;
    wire [2:0] _2736;
    wire _2742;
    wire [2:0] _2743;
    wire _2756;
    wire [2:0] _2757;
    wire _2784;
    wire [2:0] _2785;
    wire [2:0] _2786;
    wire [2:0] _2835;
    wire [2:0] _2730;
    wire _2836;
    wire [28:0] _2838;
    wire [31:0] _2840;
    wire [47:0] _2844;
    reg [47:0] _2847;
    wire [47:0] _84;
    reg [47:0] _2874;
    wire [2:0] _2867;
    wire [3:0] _2427;
    wire [3:0] _2856;
    wire [3:0] _2857;
    wire [3:0] _2855;
    wire [3:0] _2858;
    wire [3:0] _2084;
    wire _2085;
    wire _2541;
    reg _2850;
    wire _85;
    wire _2542;
    wire _2853;
    wire [3:0] _2859;
    reg [3:0] _2862;
    wire [3:0] _86;
    wire _2428;
    wire _2851;
    wire _88;
    wire _2852;
    wire [2:0] _2868;
    wire [2:0] _89;
    reg [2:0] _2865;
    reg [47:0] _2917;
    wire [4:0] _3124;
    wire _3125;
    wire _3126;
    reg [7:0] _3127;
    wire [4:0] _3118;
    wire _3119;
    wire _3120;
    reg [7:0] _3121;
    wire [4:0] _3112;
    wire _3113;
    wire _3114;
    reg [7:0] _3115;
    wire [4:0] _3106;
    wire _3107;
    wire _3108;
    reg [7:0] _3109;
    wire [4:0] _3100;
    wire _3101;
    wire _3102;
    reg [7:0] _3103;
    wire [4:0] _3094;
    wire _3095;
    wire _3096;
    reg [7:0] _3097;
    wire [4:0] _3088;
    wire _3089;
    wire _3090;
    reg [7:0] _3091;
    wire [4:0] _3082;
    wire _3083;
    wire _3084;
    reg [7:0] _3085;
    wire [4:0] _3076;
    wire _3077;
    wire _3078;
    reg [7:0] _3079;
    wire [4:0] _3070;
    wire _3071;
    wire _3072;
    reg [7:0] _3073;
    wire [4:0] _3064;
    wire _3065;
    wire _3066;
    reg [7:0] _3067;
    wire [4:0] _3058;
    wire _3059;
    wire _3060;
    reg [7:0] _3061;
    wire [4:0] _3052;
    wire _3053;
    wire _3054;
    reg [7:0] _3055;
    wire [4:0] _3046;
    wire _3047;
    wire _3048;
    reg [7:0] _3049;
    wire [4:0] _3040;
    wire _3041;
    wire _3042;
    reg [7:0] _3043;
    wire [4:0] _3034;
    wire _3035;
    wire _3036;
    reg [7:0] _3037;
    wire [4:0] _3028;
    wire _3029;
    wire _3030;
    reg [7:0] _3031;
    wire [4:0] _3022;
    wire _3023;
    wire _3024;
    reg [7:0] _3025;
    wire [4:0] _3016;
    wire _3017;
    wire _3018;
    reg [7:0] _3019;
    wire [4:0] _3010;
    wire _3011;
    wire _3012;
    reg [7:0] _3013;
    wire [4:0] _3004;
    wire _3005;
    wire _3006;
    reg [7:0] _3007;
    wire [4:0] _2998;
    wire _2999;
    wire _3000;
    reg [7:0] _3001;
    wire [4:0] _2992;
    wire _2993;
    wire _2994;
    reg [7:0] _2995;
    wire [4:0] _2986;
    wire _2987;
    wire _2988;
    reg [7:0] _2989;
    wire [4:0] _2980;
    wire _2981;
    wire _2982;
    reg [7:0] _2983;
    wire [4:0] _2974;
    wire _2975;
    wire _2976;
    reg [7:0] _2977;
    wire [4:0] _2968;
    wire _2969;
    wire _2970;
    reg [7:0] _2971;
    wire [4:0] _2962;
    wire _2963;
    wire _2964;
    reg [7:0] _2965;
    wire [4:0] _2956;
    wire _2957;
    wire _2958;
    reg [7:0] _2959;
    wire [4:0] _2950;
    wire _2951;
    wire _2952;
    reg [7:0] _2953;
    wire _2945;
    wire _2946;
    reg [7:0] _2947;
    wire [4:0] _2926;
    wire [4:0] _2927;
    wire [4:0] _92;
    reg [4:0] _2924;
    wire _2939;
    wire _2940;
    reg [7:0] _2941;
    wire [4:0] _2934;
    wire [4:0] _2935;
    wire [4:0] _93;
    reg [4:0] _2932;
    reg [7:0] _3128;
    wire [31:0] _3129;
    wire [31:0] _3130;
    wire [31:0] _97;
    reg [31:0] ts_reg;
    wire [1:0] _3132;
    wire [1:0] _2841;
    wire [1:0] _2843;
    reg [1:0] _3133;
    reg _3136;
    reg [1:0] _3139;
    reg _3142;
    wire _3143;
    wire _3144;
    wire _3145;
    wire [7:0] _3286;
    wire [7:0] _3287;
    wire [7:0] _3167;
    wire [7:0] _3165;
    wire [7:0] _3164;
    wire [7:0] _3163;
    wire [7:0] _3162;
    reg [7:0] _3166;
    wire [7:0] _3168;
    wire [7:0] _3169;
    wire [7:0] _3160;
    wire [7:0] _3161;
    wire [7:0] _3170;
    wire [7:0] _3204;
    wire [7:0] _3205;
    wire [7:0] _3207;
    wire [7:0] _3209;
    wire [7:0] _107;
    reg [7:0] f_poe;
    wire [7:0] _3288;
    wire [7:0] _110;
    wire [7:0] _5446;
    wire _3283;
    wire _3282;
    wire _3280;
    wire _3281;
    wire _3279;
    wire _3278;
    wire _3277;
    wire [2:0] _3276;
    reg _3284;
    wire _3274;
    wire _3273;
    wire _3271;
    wire _3272;
    wire _3270;
    wire _3269;
    wire _3268;
    wire [2:0] _3267;
    reg _3275;
    wire _3265;
    wire _3264;
    wire _3262;
    wire _3263;
    wire _3261;
    wire _3260;
    wire _3259;
    wire [2:0] _3258;
    reg _3266;
    wire _3256;
    wire _3255;
    wire _3253;
    wire _3254;
    wire _3252;
    wire _3251;
    wire _3250;
    wire [2:0] _3249;
    reg _3257;
    wire _3247;
    wire _3246;
    wire _3244;
    wire _3245;
    wire _3243;
    wire _3242;
    wire _3241;
    wire [2:0] _3240;
    reg _3248;
    wire _3238;
    wire _3237;
    wire _3235;
    wire _3236;
    wire _3234;
    wire _3233;
    wire _3232;
    wire [2:0] _3231;
    reg _3239;
    wire _3229;
    wire _3228;
    wire _3226;
    wire _3227;
    wire _3225;
    wire _3224;
    wire _3223;
    wire [2:0] _3222;
    reg _3230;
    wire _3220;
    wire _3219;
    wire _3217;
    wire _3218;
    wire _3216;
    wire _3215;
    wire [2:0] _5438;
    wire _5435;
    wire [1:0] _5436;
    wire [3:0] _5437;
    wire [6:0] _5439;
    wire [7:0] _5440;
    wire [7:0] _5441;
    wire _3201;
    wire _3200;
    wire _3199;
    wire _3197;
    wire _3198;
    wire _3195;
    wire _3196;
    wire _3192;
    wire _3193;
    wire _3194;
    wire _3189;
    wire _3190;
    wire _3191;
    wire _3186;
    wire _3185;
    wire _3187;
    wire _3184;
    wire _3188;
    wire [7:0] _3202;
    wire _3171;
    wire _3177;
    wire [7:0] _3203;
    wire [7:0] _5433;
    wire [7:0] _5429;
    wire [7:0] _5427;
    wire [7:0] _5426;
    wire [7:0] _5425;
    wire [7:0] _5424;
    reg [7:0] _5428;
    wire [7:0] _5430;
    wire [7:0] _5431;
    wire [7:0] _3158;
    wire [7:0] _3156;
    wire [7:0] _3155;
    wire [7:0] _3154;
    wire [7:0] _3153;
    reg [7:0] _3157;
    wire [7:0] _3159;
    wire [7:0] _5422;
    wire [7:0] _5423;
    wire [7:0] _5432;
    wire [7:0] _5434;
    wire [7:0] _5442;
    wire _3147;
    wire _3148;
    wire _3149;
    wire [7:0] _5443;
    wire [6:0] _2213;
    wire _2214;
    wire [6:0] _2211;
    wire _2212;
    wire _2215;
    wire [31:0] _112;
    wire [31:0] _5415;
    wire [31:0] _3403;
    wire [30:0] _3401;
    wire [31:0] _3402;
    wire [31:0] _3404;
    wire [30:0] _3398;
    wire [31:0] _3399;
    wire [30:0] _3391;
    wire [31:0] _3392;
    wire [31:0] _3394;
    wire [30:0] _3388;
    wire [31:0] _3389;
    wire [30:0] _3381;
    wire [31:0] _3382;
    wire [31:0] _3384;
    wire [30:0] _3378;
    wire [31:0] _3379;
    wire [30:0] _3371;
    wire [31:0] _3372;
    wire [31:0] _3374;
    wire [30:0] _3368;
    wire [31:0] _3369;
    wire [30:0] _3361;
    wire [31:0] _3362;
    wire [31:0] _3364;
    wire [30:0] _3358;
    wire [31:0] _3359;
    wire [30:0] _3351;
    wire [31:0] _3352;
    wire [31:0] _3354;
    wire [30:0] _3348;
    wire [31:0] _3349;
    wire [30:0] _3341;
    wire [31:0] _3342;
    wire [31:0] _3344;
    wire [30:0] _3338;
    wire [31:0] _3339;
    wire [30:0] _3331;
    wire [31:0] _3332;
    wire [31:0] _3334;
    wire [30:0] _3328;
    wire [31:0] _3329;
    wire [7:0] _3322;
    wire [7:0] _3321;
    wire [7:0] _3320;
    wire [7:0] _3319;
    wire [7:0] _3318;
    wire [7:0] _3317;
    wire [7:0] _3316;
    wire [7:0] _3315;
    wire [7:0] _3314;
    wire [7:0] _3313;
    wire [7:0] _3312;
    wire [7:0] _3311;
    wire [7:0] _3310;
    wire [7:0] _3309;
    wire [7:0] _3308;
    wire [7:0] _3307;
    wire [12:0] _3304;
    wire [12:0] _3305;
    wire [3:0] _3306;
    reg [7:0] _3323;
    wire [23:0] _3303;
    wire [31:0] _3324;
    wire _3301;
    wire _3302;
    wire [31:0] _3406;
    wire [31:0] _3296;
    wire [31:0] _3407;
    wire [31:0] _113;
    reg [31:0] _3294;
    wire [31:0] _3325;
    wire _3326;
    wire [31:0] _3335;
    wire _3336;
    wire [31:0] _3345;
    wire _3346;
    wire [31:0] _3355;
    wire _3356;
    wire [31:0] _3365;
    wire _3366;
    wire [31:0] _3375;
    wire _3376;
    wire [31:0] _3385;
    wire _3386;
    wire [31:0] _3395;
    wire _3396;
    wire [31:0] _3405;
    wire [31:0] _5416;
    wire f_sw_match;
    wire _5418;
    wire _5420;
    wire _5409;
    wire _5410;
    wire _5412;
    wire _5414;
    wire f_sw_last;
    wire _5405;
    wire _115;
    wire _5399;
    wire _5400;
    wire _5401;
    wire _5402;
    wire _5407;
    wire _3290;
    wire [1:0] _5391;
    wire [1:0] _5387;
    wire [1:0] _2404;
    wire _5378;
    wire [1:0] _5380;
    wire _5377;
    wire [1:0] _5382;
    wire _5376;
    wire [1:0] _5384;
    wire [1:0] _5385;
    wire [7:0] _2034;
    wire _2036;
    wire _2027;
    wire [15:0] _2022;
    wire _2023;
    wire _2024;
    wire _2021;
    wire _2025;
    wire _2028;
    wire [3:0] _2018;
    wire _2020;
    wire _2029;
    wire _2016;
    wire _2012;
    wire _2013;
    wire _2010;
    wire _2014;
    wire _2017;
    wire _2008;
    reg [2:0] _2002;
    wire [15:0] _2003;
    wire _2004;
    wire _1998;
    wire _2005;
    wire _1996;
    wire _2006;
    wire _2009;
    wire [1:0] _1995;
    reg _2030;
    wire _1994;
    wire _2031;
    wire _1991;
    wire [3:0] _1989;
    reg _1990;
    wire _1992;
    wire [15:0] _1984;
    wire _1986;
    wire [16:0] _1979;
    wire [15:0] _1975;
    wire [16:0] _1976;
    wire [16:0] _1977;
    reg [16:0] _1980;
    wire _1981;
    wire _1982;
    wire [15:0] _1971;
    wire _1973;
    wire _1955;
    wire [2:0] _1957;
    wire _1952;
    wire [2:0] _1954;
    wire _1958;
    wire [2:0] _1959;
    wire _1947;
    wire [2:0] _1949;
    wire _1944;
    wire [2:0] _1946;
    wire _1950;
    wire [2:0] _1951;
    wire _1960;
    wire [2:0] _1961;
    wire _1937;
    wire [2:0] _1939;
    wire _1934;
    wire [2:0] _1936;
    wire _1940;
    wire [2:0] _1941;
    wire _1929;
    wire [2:0] _1931;
    wire [7:0] _1925;
    wire _1926;
    wire [2:0] _1928;
    wire _1932;
    wire [2:0] _1933;
    wire _1942;
    wire [2:0] _1943;
    wire _1962;
    wire [2:0] _1963;
    wire [13:0] _1924;
    wire [16:0] _1964;
    wire [111:0] _1921;
    wire [15:0] _1922;
    wire [16:0] _1923;
    wire [16:0] _1965;
    reg [16:0] _1968;
    wire [16:0] _1920;
    wire _1969;
    wire _1970;
    wire _1974;
    wire _1983;
    wire [1:0] _1916;
    reg [15:0] _1917;
    wire _1919;
    wire _1987;
    wire [7:0] _1910;
    wire _1912;
    wire _1913;
    wire _1909;
    wire _1914;
    wire [7:0] _1903;
    wire [7:0] _1901;
    wire [7:0] _1902;
    wire [7:0] _1904;
    wire _1906;
    wire _1907;
    wire _1915;
    wire _1988;
    wire _1993;
    wire _2032;
    wire _2033;
    wire _2037;
    wire f_fire3;
    wire [7:0] _1585;
    wire _1587;
    wire _1573;
    wire _1569;
    wire _1570;
    wire _1567;
    wire _1571;
    wire _1574;
    wire [3:0] _1564;
    wire _1566;
    wire _1575;
    wire _1562;
    wire _1558;
    wire _1559;
    wire _1556;
    wire _1560;
    wire _1563;
    wire _1554;
    reg [2:0] _1548;
    wire [15:0] _1549;
    wire _1550;
    wire _1544;
    wire _1551;
    wire _1542;
    wire _1552;
    wire _1555;
    wire [1:0] _1541;
    reg _1576;
    wire _1540;
    wire _1577;
    wire _1532;
    wire [3:0] _1508;
    reg _1531;
    wire _1533;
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
    wire [2:0] _5361;
    wire [2:0] _5357;
    wire _5352;
    wire [2:0] _5354;
    wire [7:0] _2395;
    wire _2397;
    wire _2398;
    wire _2393;
    wire _2394;
    wire f_unexp_now;
    wire _3411;
    wire _3412;
    wire _3414;
    wire _3415;
    wire _3410;
    wire _3408;
    wire _3416;
    wire _116;
    reg _2390;
    wire _2391;
    wire [15:0] _5343;
    wire [15:0] _5344;
    wire _5340;
    wire _5341;
    wire _5342;
    wire [15:0] _5345;
    wire [2:0] _5285;
    wire [2:0] _5283;
    wire [2:0] _5282;
    wire [2:0] _5281;
    wire [2:0] _5280;
    wire [7:0] _1895;
    wire _1897;
    wire _1888;
    wire _1884;
    wire _1885;
    wire _1882;
    wire _1886;
    wire _1889;
    wire [3:0] _1879;
    wire _1881;
    wire _1890;
    wire _1877;
    wire _1873;
    wire _1874;
    wire _1871;
    wire _1875;
    wire _1878;
    wire _1869;
    reg [2:0] _1863;
    wire [15:0] _1864;
    wire _1865;
    wire _1859;
    wire _1866;
    wire _1857;
    wire _1867;
    wire _1870;
    wire [1:0] _1856;
    reg _1891;
    wire _1855;
    wire _1892;
    wire _1852;
    wire [3:0] _1850;
    reg _1851;
    wire _1853;
    wire [15:0] _1845;
    wire _1847;
    wire [15:0] _1836;
    wire [16:0] _1837;
    wire [16:0] _1838;
    reg [16:0] _1841;
    wire _1842;
    wire _1843;
    wire [15:0] _1832;
    wire _1834;
    wire _1816;
    wire [2:0] _1818;
    wire _1813;
    wire [2:0] _1815;
    wire _1819;
    wire [2:0] _1820;
    wire _1808;
    wire [2:0] _1810;
    wire _1805;
    wire [2:0] _1807;
    wire _1811;
    wire [2:0] _1812;
    wire _1821;
    wire [2:0] _1822;
    wire _1798;
    wire [2:0] _1800;
    wire _1795;
    wire [2:0] _1797;
    wire _1801;
    wire [2:0] _1802;
    wire _1790;
    wire [2:0] _1792;
    wire [7:0] _1786;
    wire _1787;
    wire [2:0] _1789;
    wire _1793;
    wire [2:0] _1794;
    wire _1803;
    wire [2:0] _1804;
    wire _1823;
    wire [2:0] _1824;
    wire [16:0] _1825;
    wire [111:0] _1782;
    wire [15:0] _1783;
    wire [16:0] _1784;
    wire [16:0] _1826;
    reg [16:0] _1829;
    wire [16:0] _1781;
    wire _1830;
    wire _1831;
    wire _1835;
    wire _1844;
    wire [1:0] _1777;
    reg [15:0] _1778;
    wire _1780;
    wire _1848;
    wire [7:0] _1771;
    wire _1773;
    wire _1774;
    wire _1770;
    wire _1775;
    wire [7:0] _1764;
    wire [7:0] _1762;
    wire [7:0] _1763;
    wire [7:0] _1765;
    wire _1767;
    wire _1768;
    wire _1776;
    wire _1849;
    wire _1854;
    wire _1893;
    wire _1894;
    wire _1898;
    wire f_fire2;
    wire [1:0] _2043;
    wire _1620;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1610;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1604;
    wire [7:0] _1598;
    wire [7:0] f_chgmask0;
    wire [7:0] _1592;
    wire [7:0] f_watch;
    wire [7:0] _1593;
    wire [7:0] _1599;
    wire [7:0] _1605;
    wire [7:0] f_relevant;
    wire [7:0] _1612;
    wire _1614;
    wire _1615;
    wire f_amb_now;
    wire _1617;
    wire _1621;
    wire [7:0] _1583;
    wire [7:0] _3421;
    wire [7:0] _3422;
    wire _3418;
    wire [7:0] _3420;
    wire _3417;
    wire [7:0] _3423;
    wire [7:0] _3425;
    wire [7:0] _117;
    reg [7:0] _1582;
    wire [7:0] f_multi_eff;
    wire [7:0] _1756;
    wire _1758;
    wire _1749;
    wire _1745;
    wire _1746;
    wire _1743;
    wire _1747;
    wire _1750;
    wire [3:0] _1740;
    wire _1742;
    wire _1751;
    wire _1738;
    wire _1734;
    wire _1735;
    wire _1732;
    wire _1736;
    wire _1739;
    wire _1730;
    reg [2:0] _1724;
    wire [15:0] _1725;
    wire _1726;
    wire _1720;
    wire _1727;
    wire _1718;
    wire _1728;
    wire _1731;
    wire [1:0] _1717;
    reg _1752;
    wire [1:0] _119;
    wire [1:0] _3426;
    wire [1:0] _120;
    reg [1:0] _1537;
    wire _1539;
    wire _1716;
    wire _1753;
    wire _1713;
    wire _3430;
    wire _3428;
    wire _3431;
    wire _3433;
    wire _3435;
    wire _121;
    reg _969;
    wire [15:0] _3442;
    wire [15:0] _3443;
    wire _3445;
    wire _3436;
    wire _3446;
    wire _3448;
    wire _3449;
    wire _3450;
    wire _3451;
    wire _3453;
    wire _3455;
    wire _122;
    reg _966;
    wire [15:0] _124;
    wire [15:0] _126;
    wire [15:0] _3493;
    wire [15:0] _3494;
    wire [15:0] _3495;
    wire _3497;
    wire _3468;
    wire _3469;
    wire _3471;
    wire _3472;
    wire _3473;
    wire _3474;
    wire _3476;
    wire _127;
    reg g_crc_bad;
    wire _3470;
    wire _3487;
    wire [5:0] _3485;
    wire _3486;
    wire _3488;
    wire _3489;
    wire _3490;
    wire _3491;
    wire _3492;
    wire _3480;
    wire _3478;
    wire _3477;
    wire _3479;
    wire _3481;
    wire _128;
    reg g_resid_chk;
    wire _3498;
    wire _3500;
    wire _3502;
    wire _129;
    reg _963;
    wire _3506;
    wire _3504;
    wire _3507;
    wire _3509;
    wire _3511;
    wire _130;
    reg _979;
    wire [15:0] _3518;
    wire [15:0] _3519;
    wire _3521;
    wire _3512;
    wire _3522;
    wire _3524;
    wire _3525;
    wire _3526;
    wire _3527;
    wire _3529;
    wire _3531;
    wire _131;
    reg _976;
    wire [15:0] _133;
    wire [15:0] _135;
    wire [15:0] _3569;
    wire [15:0] _3570;
    wire [15:0] _3571;
    wire _3573;
    wire _3544;
    wire _3545;
    wire _3547;
    wire _3548;
    wire _3549;
    wire _3550;
    wire _3552;
    wire _136;
    reg g_crc_bad_0;
    wire _3546;
    wire _3563;
    wire _3562;
    wire _3564;
    wire _3565;
    wire _3566;
    wire _3567;
    wire _3568;
    wire _3556;
    wire _3554;
    wire _3553;
    wire _3555;
    wire _3557;
    wire _137;
    reg g_resid_chk_0;
    wire _3574;
    wire _3576;
    wire _3578;
    wire _138;
    reg _973;
    wire [7:0] _140;
    wire [6:0] _1529;
    wire [6:0] _1528;
    wire _1530;
    wire [15:0] _1525;
    wire _3583;
    wire _3582;
    wire _3584;
    wire _3581;
    wire _3585;
    wire _3580;
    wire _3586;
    wire [14:0] _3579;
    wire [15:0] _3587;
    wire [15:0] _141;
    reg [15:0] _1526;
    wire _1527;
    wire [5:0] _1061;
    wire [5:0] _3604;
    wire [5:0] _3600;
    wire [5:0] _3598;
    wire [5:0] _3601;
    wire _2919;
    wire _2928;
    wire _143;
    wire _2929;
    wire _2920;
    wire _3594;
    wire _3590;
    wire _3588;
    wire _3589;
    wire _3591;
    wire _3595;
    wire f_rx_push;
    wire _2921;
    wire _3596;
    wire [5:0] _3602;
    reg [5:0] _3605;
    wire [5:0] _145;
    wire _1062;
    wire _1521;
    wire [6:0] _3822;
    wire [7:0] _3823;
    wire _3820;
    wire _3819;
    wire _3818;
    wire _3817;
    wire _3816;
    wire _3815;
    wire _3814;
    wire _3813;
    wire [7:0] _3821;
    wire [7:0] _3812;
    reg [7:0] _3824;
    wire [7:0] _3825;
    wire [7:0] _146;
    reg [7:0] _1516;
    wire _1517;
    wire [7:0] _3836;
    wire [7:0] _3835;
    wire [7:0] _3834;
    wire [1:0] _3831;
    wire [1:0] _3829;
    wire [1:0] _3828;
    wire [1:0] _3827;
    wire [1:0] _3826;
    reg [1:0] _3830;
    wire [1:0] _3832;
    reg [7:0] _3837;
    wire [7:0] _3838;
    wire [7:0] _147;
    reg [7:0] _1511;
    wire _1513;
    wire [3:0] _1711;
    reg _1712;
    wire _1714;
    wire [15:0] _1706;
    wire _1708;
    wire [15:0] _1697;
    wire [16:0] _1698;
    wire [16:0] _1699;
    reg [16:0] _1702;
    wire _1703;
    wire _1704;
    wire [15:0] _1693;
    wire _1695;
    wire [2:0] _1471;
    wire [2:0] _3853;
    wire _3849;
    wire _3850;
    wire _3847;
    wire _3851;
    wire [2:0] _3854;
    wire _3844;
    wire _3845;
    wire _3843;
    wire _3846;
    wire [2:0] _3856;
    wire _3840;
    wire [2:0] _3842;
    wire _3839;
    wire [2:0] _3857;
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
    wire _1677;
    wire [2:0] _1679;
    wire [2:0] _1450;
    wire [2:0] _3872;
    wire _3868;
    wire _3869;
    wire _3866;
    wire _3870;
    wire [2:0] _3873;
    wire _3863;
    wire _3864;
    wire _3862;
    wire _3865;
    wire [2:0] _3875;
    wire _3859;
    wire [2:0] _3861;
    wire _3858;
    wire [2:0] _3876;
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
    wire _1674;
    wire [2:0] _1676;
    wire _1680;
    wire [2:0] _1681;
    wire [2:0] _1427;
    wire [2:0] _3891;
    wire _3887;
    wire _3888;
    wire _3885;
    wire _3889;
    wire [2:0] _3892;
    wire _3882;
    wire _3883;
    wire _3881;
    wire _3884;
    wire [2:0] _3894;
    wire _3878;
    wire [2:0] _3880;
    wire _3877;
    wire [2:0] _3895;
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
    wire _1669;
    wire [2:0] _1671;
    wire [2:0] _1406;
    wire [2:0] _3910;
    wire _3906;
    wire _3907;
    wire _3904;
    wire _3908;
    wire [2:0] _3911;
    wire _3901;
    wire _3902;
    wire _3900;
    wire _3903;
    wire [2:0] _3913;
    wire _3897;
    wire [2:0] _3899;
    wire _3896;
    wire [2:0] _3914;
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
    wire _1666;
    wire [2:0] _1668;
    wire _1672;
    wire [2:0] _1673;
    wire _1682;
    wire [2:0] _1683;
    wire [2:0] _1381;
    wire [2:0] _3929;
    wire _3925;
    wire _3926;
    wire _3923;
    wire _3927;
    wire [2:0] _3930;
    wire _3920;
    wire _3921;
    wire _3919;
    wire _3922;
    wire [2:0] _3932;
    wire _3916;
    wire [2:0] _3918;
    wire _3915;
    wire [2:0] _3933;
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
    wire _1659;
    wire [2:0] _1661;
    wire [2:0] _1360;
    wire [2:0] _3948;
    wire _3944;
    wire _3945;
    wire _3942;
    wire _3946;
    wire [2:0] _3949;
    wire _3939;
    wire _3940;
    wire _3938;
    wire _3941;
    wire [2:0] _3951;
    wire _3935;
    wire [2:0] _3937;
    wire _3934;
    wire [2:0] _3952;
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
    wire _1656;
    wire [2:0] _1658;
    wire _1662;
    wire [2:0] _1663;
    wire [2:0] _1337;
    wire [2:0] _3967;
    wire _3963;
    wire _3964;
    wire _3961;
    wire _3965;
    wire [2:0] _3968;
    wire _3958;
    wire _3959;
    wire _3957;
    wire _3960;
    wire [2:0] _3970;
    wire _3954;
    wire [2:0] _3956;
    wire _3953;
    wire [2:0] _3971;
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
    wire _1651;
    wire [2:0] _1653;
    wire [2:0] _1316;
    wire [2:0] _3986;
    wire _3982;
    wire _3983;
    wire _3980;
    wire _3984;
    wire [2:0] _3987;
    wire _3977;
    wire _3978;
    wire _3976;
    wire _3979;
    wire [2:0] _3989;
    wire _3973;
    wire [2:0] _3975;
    wire _3972;
    wire [2:0] _3990;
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
    wire [7:0] _1647;
    wire _1648;
    wire [2:0] _1650;
    wire _1654;
    wire [2:0] _1655;
    wire _1664;
    wire [2:0] _1665;
    wire _1684;
    wire [2:0] _1685;
    wire [16:0] _1686;
    wire _3993;
    wire [127:0] _3994;
    wire _3991;
    wire [127:0] _3995;
    wire [127:0] _156;
    reg [127:0] _1234;
    wire _1292;
    wire _1293;
    wire [127:0] _1294;
    wire _3998;
    wire [127:0] _3999;
    wire _3996;
    wire [127:0] _4000;
    wire [127:0] _157;
    reg [127:0] _1231;
    wire _1288;
    wire _1289;
    wire [127:0] _1290;
    wire _4003;
    wire [127:0] _4004;
    wire _4001;
    wire [127:0] _4005;
    wire [127:0] _158;
    reg [127:0] _1228;
    wire _1284;
    wire _1285;
    wire [127:0] _1286;
    wire _5276;
    wire _5277;
    wire _5275;
    wire _5278;
    wire _5270;
    wire [127:0] _160;
    wire [7:0] _5266;
    wire [3:0] _5263;
    wire _5265;
    wire [7:0] _5267;
    wire [7:0] _5261;
    wire [3:0] _5258;
    wire _5260;
    wire [7:0] _5262;
    wire [7:0] _5256;
    wire [3:0] _5254;
    wire [3:0] _5253;
    wire _5255;
    wire [7:0] _5257;
    wire [7:0] _5251;
    wire [3:0] _5249;
    wire [3:0] _5248;
    wire _5250;
    wire [7:0] _5252;
    wire [7:0] _5246;
    wire [3:0] _5244;
    wire [3:0] _5243;
    wire _5245;
    wire [7:0] _5247;
    wire [7:0] _5241;
    wire [3:0] _5239;
    wire [3:0] _5238;
    wire _5240;
    wire [7:0] _5242;
    wire [7:0] _5236;
    wire [3:0] _5234;
    wire [3:0] _5233;
    wire _5235;
    wire [7:0] _5237;
    wire [7:0] _5231;
    wire [3:0] _5229;
    wire [3:0] _5228;
    wire _5230;
    wire [7:0] _5232;
    wire [7:0] _5226;
    wire [3:0] _5223;
    wire _5225;
    wire [7:0] _5227;
    wire [7:0] _5221;
    wire [3:0] _5219;
    wire [3:0] _5218;
    wire _5220;
    wire [7:0] _5222;
    wire [7:0] _5216;
    wire [3:0] _5214;
    wire [3:0] _5213;
    wire _5215;
    wire [7:0] _5217;
    wire [7:0] _5211;
    wire [3:0] _5209;
    wire [3:0] _5208;
    wire _5210;
    wire [7:0] _5212;
    wire [7:0] _5206;
    wire [3:0] _5204;
    wire [3:0] _5203;
    wire _5205;
    wire [7:0] _5207;
    wire [7:0] _5201;
    wire [3:0] _5199;
    wire [3:0] _5198;
    wire _5200;
    wire [7:0] _5202;
    wire [7:0] _5196;
    wire [3:0] _5194;
    wire [3:0] _5193;
    wire _5195;
    wire [7:0] _5197;
    wire [7:0] _162;
    wire [7:0] _4013;
    wire [7:0] _163;
    reg [7:0] _4012;
    wire [7:0] _4026;
    wire [7:0] _164;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _4039;
    wire [7:0] _165;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5191;
    wire [7:0] _5190;
    wire [3:0] _5188;
    wire [3:0] _5187;
    wire _5189;
    wire [7:0] _5192;
    wire [127:0] _5268;
    wire [127:0] _5269;
    reg [127:0] _5271[0:255];
    wire [1:0] _5184;
    wire [5:0] _167;
    wire [5:0] _4052;
    wire [5:0] _4051;
    wire [5:0] _4050;
    wire [5:0] _4049;
    reg [5:0] _4053;
    wire _4054;
    wire _4055;
    wire [5:0] _4056;
    wire [5:0] _169;
    wire [5:0] _4043;
    wire [5:0] _170;
    reg [5:0] _4042;
    wire [1:0] f_policy;
    wire _4046;
    wire [5:0] _4047;
    wire [5:0] _4048;
    wire [5:0] _4057;
    wire _4044;
    wire [5:0] _4058;
    wire [5:0] _4059;
    wire [5:0] _171;
    reg [5:0] _2106;
    wire [7:0] _5185;
    wire [12:0] _4063;
    wire [12:0] _4061;
    wire [12:0] _4064;
    wire [12:0] _172;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5182;
    wire [7:0] _174;
    reg [11:0] _4480;
    wire [11:0] _4477;
    wire [11:0] _4068;
    wire [11:0] _4069;
    wire [11:0] _175;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4478;
    wire [11:0] _4474;
    wire [11:0] _4073;
    wire [11:0] _4074;
    wire [11:0] _176;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4475;
    wire [11:0] _4078;
    wire [11:0] _177;
    reg [11:0] _4077;
    wire [11:0] _4476;
    wire [11:0] _4479;
    wire _2302;
    wire _4143;
    wire _4144;
    wire _4140;
    wire _4141;
    wire _4145;
    wire _4147;
    wire _4008;
    wire [11:0] _179;
    wire [12:0] _2227;
    wire _2230;
    wire _2231;
    wire _181;
    wire _4082;
    wire _182;
    reg _4081;
    wire _4136;
    wire _4137;
    wire _183;
    reg _419;
    wire _4138;
    wire _184;
    wire _2232;
    wire _2233;
    wire _4006;
    wire _186;
    wire _4007;
    wire _4009;
    wire _4149;
    wire _4151;
    wire _187;
    reg _4134;
    wire _4129;
    wire _4130;
    wire _4106;
    wire _4107;
    wire _4108;
    wire _4131;
    wire f_pkt_gh;
    wire _5176;
    wire _5174;
    wire _4101;
    wire _4096;
    wire _5156;
    wire _5157;
    wire _5158;
    wire [1:0] _5161;
    wire _5149;
    wire _5150;
    wire _5151;
    wire _5152;
    wire [1:0] _5154;
    wire [2:0] _5135;
    wire [2:0] _5132;
    wire _5128;
    wire _5126;
    wire _5127;
    wire _5129;
    wire [2:0] _5133;
    wire _5124;
    wire [2:0] _5136;
    wire _5137;
    wire [2:0] _5118;
    wire _5114;
    wire _5112;
    wire _5113;
    wire _5115;
    wire [2:0] _5119;
    wire _5110;
    wire [2:0] _5121;
    wire _5122;
    wire _5138;
    wire _5139;
    wire _5140;
    wire _5106;
    wire _5104;
    wire _5107;
    wire [15:0] _5099;
    wire _5100;
    wire _5097;
    wire _5101;
    wire _5095;
    wire _5096;
    wire _5102;
    wire _5108;
    wire _5141;
    wire [1:0] _5143;
    wire [1:0] _5145;
    wire [1:0] _5091;
    wire _5085;
    wire [1:0] _5087;
    wire [1:0] _5089;
    wire [1:0] _5092;
    wire _4182;
    wire _4183;
    wire _188;
    reg _4154;
    wire _4195;
    wire _4193;
    wire _4194;
    reg _4196;
    wire _4197;
    wire _4198;
    wire _4190;
    wire _4187;
    wire _4184;
    wire _4185;
    wire _4188;
    wire _4189;
    wire _4191;
    wire _4199;
    wire _4201;
    wire _4203;
    wire _4205;
    wire _4207;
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
    wire [1:0] _5094;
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
    wire _5081;
    wire _5078;
    wire _5079;
    wire _5080;
    wire _592;
    wire _593;
    wire [15:0] _533;
    wire [15:0] _5064;
    wire [15:0] _5065;
    wire [15:0] _5066;
    wire [15:0] _5068;
    wire [15:0] _5070;
    wire _4239;
    wire [16:0] _4231;
    reg [16:0] _4234;
    wire [16:0] _4226;
    wire [16:0] _4225;
    wire [16:0] _4227;
    reg [16:0] _4230;
    wire [7:0] _193;
    wire [8:0] _4243;
    wire [7:0] _4245;
    wire [7:0] _4246;
    wire [7:0] _4247;
    wire [7:0] _4249;
    wire [7:0] _194;
    reg [7:0] _4216;
    wire [8:0] _4242;
    wire [8:0] _4244;
    wire _4250;
    wire _4251;
    wire _4252;
    wire _4254;
    wire _195;
    reg g_extra;
    wire [16:0] _4235;
    wire [16:0] _4221;
    wire _4236;
    wire _4219;
    wire _4218;
    wire _4220;
    wire _4237;
    wire _4240;
    wire _4217;
    wire _4241;
    wire [15:0] _5072;
    wire _4212;
    wire _5061;
    wire _5054;
    wire _2150;
    wire _2143;
    wire [2:0] _197;
    wire [2:0] _5043;
    wire [2:0] _5044;
    wire [2:0] _5039;
    wire _5035;
    wire _5033;
    wire _5034;
    wire _5036;
    wire [2:0] _5040;
    wire _5031;
    wire [2:0] _5045;
    wire [2:0] _5046;
    wire [2:0] _5025;
    wire [2:0] _5026;
    wire [2:0] _5021;
    wire _5017;
    wire _5015;
    wire _5016;
    wire _5018;
    wire [2:0] _5022;
    wire _5013;
    wire [2:0] _5027;
    wire [7:0] _4270;
    wire [7:0] _4271;
    wire [7:0] _198;
    reg [7:0] g_lim;
    wire [15:0] _994;
    wire [15:0] _200;
    wire [14:0] _3516;
    wire [15:0] _3517;
    wire [15:0] _4272;
    wire [15:0] _4273;
    wire [15:0] _4274;
    wire [15:0] _4276;
    wire [15:0] _201;
    reg [15:0] g_sr;
    wire [3:0] _4262;
    wire [3:0] _203;
    wire _4263;
    wire [3:0] _4264;
    wire [7:0] _4266;
    wire [7:0] _4260;
    wire [7:0] _4267;
    wire [15:0] _4268;
    wire _4269;
    wire _4297;
    wire [5:0] _4283;
    wire _4284;
    wire [9:0] _4279;
    wire _4281;
    wire _4277;
    wire _205;
    wire _4278;
    wire _4282;
    wire _4285;
    wire _4287;
    wire _4288;
    wire _4289;
    wire _4290;
    wire _4291;
    wire _4293;
    wire _4295;
    wire _206;
    reg g_len_cap;
    wire _4298;
    wire _4300;
    wire _207;
    reg g_len_known;
    wire [15:0] _995;
    wire [15:0] _5005;
    wire [15:0] _5006;
    wire [15:0] _5007;
    wire _4980;
    wire _4178;
    wire _4177;
    wire _4176;
    wire _4175;
    wire _4174;
    wire _4173;
    wire _4172;
    wire _4168;
    wire _4167;
    wire _4166;
    wire _4165;
    wire _4164;
    wire _4163;
    wire _4162;
    wire _4311;
    wire _4313;
    wire _4315;
    wire _208;
    reg _4100;
    wire [7:0] _4319;
    wire [7:0] _209;
    reg [7:0] _4318;
    wire [7:0] _210;
    wire _4155;
    wire _4156;
    wire [7:0] _4157;
    wire _211;
    wire _2148;
    wire [5:0] _4886;
    wire [5:0] _4884;
    wire [5:0] _4887;
    wire _1064;
    wire _3615;
    wire _3612;
    wire _213;
    wire _3613;
    wire _4880;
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
    wire _4868;
    wire _4869;
    wire _4870;
    wire [1:0] _4873;
    wire _4861;
    wire _4862;
    wire _4863;
    wire _4864;
    wire [1:0] _4866;
    wire [2:0] _4847;
    wire [2:0] _4844;
    wire _4840;
    wire _4838;
    wire _4839;
    wire _4841;
    wire [2:0] _4845;
    wire _4836;
    wire [2:0] _4848;
    wire _4849;
    wire [2:0] _4830;
    wire _4826;
    wire _4824;
    wire _4825;
    wire _4827;
    wire [2:0] _4831;
    wire _4822;
    wire [2:0] _4833;
    wire _4834;
    wire _4850;
    wire _4851;
    wire _4852;
    wire _4818;
    wire _4816;
    wire _4819;
    wire [15:0] _4811;
    wire _4812;
    wire _4809;
    wire _4813;
    wire _4807;
    wire _4808;
    wire _4814;
    wire _4820;
    wire _4853;
    wire [1:0] _4855;
    wire [1:0] _4857;
    wire [1:0] _4803;
    wire _4797;
    wire [1:0] _4799;
    wire [1:0] _4801;
    wire [1:0] _4804;
    wire _4350;
    wire _4351;
    wire _214;
    reg _4322;
    wire _4363;
    wire _4361;
    wire _4362;
    reg _4364;
    wire _4365;
    wire _4366;
    wire _4358;
    wire _4355;
    wire _4352;
    wire _4353;
    wire _4356;
    wire _4357;
    wire _4359;
    wire _4367;
    wire _4369;
    wire _4371;
    wire _4373;
    wire _4375;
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
    wire _4793;
    wire _4790;
    wire _4791;
    wire _4792;
    wire _847;
    wire _848;
    wire [15:0] _788;
    wire [15:0] _4776;
    wire [15:0] _4777;
    wire [15:0] _4778;
    wire [15:0] _4780;
    wire [15:0] _4782;
    wire _4407;
    wire [16:0] _4399;
    reg [16:0] _4402;
    wire [16:0] _4393;
    wire [16:0] _4395;
    reg [16:0] _4398;
    wire [7:0] _217;
    wire [8:0] _4411;
    wire [7:0] _4413;
    wire [7:0] _4414;
    wire [7:0] _4415;
    wire [7:0] _4417;
    wire [7:0] _218;
    reg [7:0] _4384;
    wire [8:0] _4410;
    wire [8:0] _4412;
    wire _4418;
    wire _4419;
    wire _4420;
    wire _4422;
    wire _219;
    reg g_extra_0;
    wire [16:0] _4403;
    wire [16:0] _4389;
    wire _4404;
    wire _4387;
    wire _4386;
    wire _4388;
    wire _4405;
    wire _4408;
    wire _4385;
    wire _4409;
    wire [15:0] _4784;
    wire _4380;
    wire _4773;
    wire _4766;
    wire _2166;
    wire _2159;
    wire [2:0] _221;
    wire [2:0] _4755;
    wire [2:0] _4756;
    wire [2:0] _4751;
    wire _4747;
    wire _4745;
    wire _4746;
    wire _4748;
    wire [2:0] _4752;
    wire _4743;
    wire [2:0] _4757;
    wire [2:0] _4758;
    wire [2:0] _4737;
    wire [2:0] _4738;
    wire [2:0] _4733;
    wire _4729;
    wire _4727;
    wire _4728;
    wire _4730;
    wire [2:0] _4734;
    wire _4725;
    wire [2:0] _4739;
    wire [7:0] _4438;
    wire [7:0] _4439;
    wire [7:0] _222;
    reg [7:0] g_lim_0;
    wire [15:0] _1107;
    wire [15:0] _224;
    wire [14:0] _3440;
    wire [15:0] _3441;
    wire [15:0] _4440;
    wire [15:0] _4441;
    wire [15:0] _4442;
    wire [15:0] _4444;
    wire [15:0] _225;
    reg [15:0] g_sr_0;
    wire [3:0] _4430;
    wire [3:0] _227;
    wire _4431;
    wire [3:0] _4432;
    wire [7:0] _4434;
    wire [5:0] _229;
    wire [7:0] _4428;
    wire [7:0] _4435;
    wire [15:0] _4436;
    wire _4437;
    wire _4465;
    wire [5:0] _4451;
    wire _4452;
    wire [9:0] _4447;
    wire _4449;
    wire _4445;
    wire _231;
    wire _4446;
    wire _4450;
    wire _4453;
    wire _4455;
    wire _4456;
    wire _4457;
    wire _4458;
    wire _4459;
    wire _4461;
    wire _4463;
    wire _232;
    reg g_len_cap_0;
    wire _4466;
    wire _4468;
    wire _233;
    reg g_len_known_0;
    wire [15:0] _1108;
    wire [15:0] _4717;
    wire [15:0] _4718;
    wire [15:0] _4719;
    wire _4692;
    wire _4346;
    wire _4345;
    wire _4344;
    wire _4343;
    wire _4342;
    wire _4341;
    wire _4340;
    wire _4336;
    wire _4335;
    wire _4334;
    wire _4333;
    wire _4332;
    wire _4331;
    wire _4330;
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
    wire [3:0] _4482;
    wire [3:0] _234;
    reg [3:0] _425;
    reg [7:0] _442;
    wire _4127;
    wire _4128;
    wire _2319;
    wire _2320;
    wire [12:0] _2314;
    wire [11:0] _236;
    wire [12:0] _2313;
    wire [12:0] f_pkt_addr1;
    wire _2316;
    wire _2317;
    wire [11:0] _238;
    wire [11:0] _4495;
    wire [11:0] _4496;
    wire [11:0] _4493;
    wire _4491;
    wire [11:0] _4494;
    wire _2308;
    wire f_pkt_wr1;
    wire _4484;
    wire _4486;
    wire _4488;
    wire _239;
    reg f_pkt_wv1;
    wire _2290;
    wire _2310;
    wire _2285;
    wire f_pkt_push1;
    wire _2311;
    wire f_pkt_acc1;
    wire [11:0] _4497;
    wire [11:0] _4499;
    wire [11:0] _240;
    reg [11:0] _412;
    wire _2312;
    wire _2318;
    wire _2321;
    wire _4124;
    wire _4119;
    wire _2187;
    wire _4507;
    wire _4509;
    wire _241;
    reg _4113;
    wire _4109;
    wire _4110;
    wire _4114;
    wire _4115;
    wire _4120;
    wire _4125;
    wire f_pkt_tx_req1;
    wire _4472;
    wire _4533;
    wire [6:0] _407;
    wire _4513;
    wire [6:0] _243;
    wire _4511;
    wire _4514;
    wire [6:0] _4516;
    wire [6:0] _4517;
    wire [6:0] _244;
    reg [6:0] _409;
    wire [12:0] _2229;
    wire _2343;
    wire _2344;
    wire [12:0] _2338;
    wire [11:0] _246;
    wire [12:0] _2337;
    wire [12:0] f_pkt_addr0;
    wire _2340;
    wire _2341;
    wire [11:0] _248;
    wire [11:0] _4523;
    wire [11:0] _4520;
    wire _4518;
    wire [11:0] _4521;
    wire [11:0] _4524;
    wire [11:0] _4526;
    wire [11:0] _249;
    reg [11:0] _415;
    wire _2336;
    wire _2342;
    wire _2345;
    wire [1:0] _4529;
    wire [1:0] _4531;
    wire [1:0] _250;
    reg [1:0] _2306;
    wire _2332;
    wire f_pkt_wr0;
    wire _2330;
    wire _2334;
    wire _2325;
    wire f_pkt_push0;
    wire _2335;
    wire f_pkt_acc0;
    wire _4535;
    wire _4537;
    wire _251;
    reg f_pkt_wv0;
    wire _4104;
    wire _4105;
    wire _4469;
    wire _4470;
    wire _4471;
    wire f_pkt_g1;
    wire _4538;
    wire _4540;
    wire _4542;
    wire _252;
    reg _4123;
    wire [7:0] _4546;
    wire [7:0] _253;
    reg [7:0] _4545;
    wire [7:0] _254;
    wire _3807;
    wire _3808;
    reg [7:0] _3809;
    wire _3801;
    wire _3802;
    reg [7:0] _3803;
    wire _3795;
    wire _3796;
    reg [7:0] _3797;
    wire _3789;
    wire _3790;
    reg [7:0] _3791;
    wire _3783;
    wire _3784;
    reg [7:0] _3785;
    wire _3777;
    wire _3778;
    reg [7:0] _3779;
    wire _3771;
    wire _3772;
    reg [7:0] _3773;
    wire _3765;
    wire _3766;
    reg [7:0] _3767;
    wire _3759;
    wire _3760;
    reg [7:0] _3761;
    wire _3753;
    wire _3754;
    reg [7:0] _3755;
    wire _3747;
    wire _3748;
    reg [7:0] _3749;
    wire _3741;
    wire _3742;
    reg [7:0] _3743;
    wire _3735;
    wire _3736;
    reg [7:0] _3737;
    wire _3729;
    wire _3730;
    reg [7:0] _3731;
    wire _3723;
    wire _3724;
    reg [7:0] _3725;
    wire _3717;
    wire _3718;
    reg [7:0] _3719;
    wire _3711;
    wire _3712;
    reg [7:0] _3713;
    wire _3705;
    wire _3706;
    reg [7:0] _3707;
    wire _3699;
    wire _3700;
    reg [7:0] _3701;
    wire _3693;
    wire _3694;
    reg [7:0] _3695;
    wire _3687;
    wire _3688;
    reg [7:0] _3689;
    wire _3681;
    wire _3682;
    reg [7:0] _3683;
    wire _3675;
    wire _3676;
    reg [7:0] _3677;
    wire _3669;
    wire _3670;
    reg [7:0] _3671;
    wire _3663;
    wire _3664;
    reg [7:0] _3665;
    wire _3657;
    wire _3658;
    reg [7:0] _3659;
    wire _3651;
    wire _3652;
    reg [7:0] _3653;
    wire _3645;
    wire _3646;
    reg [7:0] _3647;
    wire _3639;
    wire _3640;
    reg [7:0] _3641;
    wire _3633;
    wire _3634;
    reg [7:0] _3635;
    wire _3627;
    wire _3628;
    reg [7:0] _3629;
    wire [4:0] _4548;
    wire [4:0] _4549;
    wire [4:0] _255;
    reg [4:0] _3619;
    wire _3621;
    wire _3622;
    wire [7:0] f_pkt_pd0;
    wire _4556;
    wire [7:0] _4557;
    wire [7:0] _4555;
    wire [7:0] _4558;
    wire [7:0] _256;
    reg [7:0] _4554;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4594;
    wire [7:0] _4566;
    wire [7:0] _4564;
    wire [7:0] _4567;
    wire [7:0] _257;
    reg [7:0] _4563;
    wire [6:0] _4584;
    wire [7:0] _4585;
    wire [6:0] _4582;
    wire _4580;
    wire _4579;
    wire _4578;
    wire _4577;
    wire _4576;
    wire _4575;
    wire _4574;
    wire _4573;
    wire [2:0] _4571;
    wire [2:0] _4570;
    wire [2:0] _4569;
    wire [2:0] _4568;
    reg [2:0] _4572;
    reg _4581;
    wire [7:0] _4583;
    reg [7:0] _4586;
    wire [7:0] _4587;
    wire [7:0] _258;
    reg [7:0] _1520;
    wire _4565;
    wire _4591;
    wire _4559;
    wire _4560;
    wire _4589;
    wire [1:0] _2051;
    wire [1:0] _2050;
    wire [1:0] _2049;
    wire [1:0] _2048;
    reg [1:0] _2052;
    wire [1:0] _2054;
    wire _2056;
    wire _2057;
    reg f_eng_push;
    wire _2066;
    wire _2063;
    wire _2064;
    wire _2062;
    wire _2065;
    wire _2067;
    wire _4592;
    wire _259;
    reg _1209;
    wire [7:0] _4593;
    wire [7:0] _4595;
    wire [7:0] _4596;
    wire [7:0] _260;
    wire [7:0] _261;
    wire [7:0] _263;
    wire [7:0] _3609;
    reg [7:0] _3623;
    wire [4:0] _4602;
    wire _4599;
    wire _2168;
    wire _2169;
    wire _2170;
    wire _2171;
    wire _2152;
    wire _2153;
    wire _2154;
    wire _2155;
    wire _2172;
    wire _2137;
    wire [1:0] _2132;
    wire [1:0] _2130;
    wire [1:0] _2129;
    wire [1:0] _2128;
    wire [1:0] _2127;
    reg [1:0] _2131;
    wire [1:0] _2133;
    wire _2135;
    wire _2138;
    wire _4597;
    wire _4598;
    wire _264;
    wire _4600;
    wire [4:0] _4603;
    wire [4:0] _265;
    reg [4:0] _3608;
    reg [7:0] _3810;
    wire _4323;
    wire _4324;
    wire [7:0] _4325;
    wire _266;
    wire _2164;
    wire _2162;
    wire _2163;
    wire _2165;
    wire [7:0] _4327;
    wire [6:0] _4022;
    wire [7:0] _4023;
    wire [6:0] _4020;
    wire [7:0] _4021;
    wire [7:0] _4024;
    wire [7:0] _4608;
    wire [7:0] _4609;
    wire [7:0] _4610;
    wire [7:0] _4611;
    wire [7:0] _4604;
    wire [7:0] _4605;
    wire [7:0] _4606;
    wire [7:0] _4607;
    wire [7:0] _4612;
    wire [7:0] _267;
    reg [7:0] g_byte;
    wire [7:0] _4328;
    wire _4329;
    wire [7:0] _4337;
    wire _269;
    wire [7:0] _4338;
    wire _4339;
    wire [2:0] _4620;
    wire [2:0] _4621;
    wire [2:0] _4622;
    wire [2:0] _4623;
    wire [2:0] _4624;
    wire [2:0] _4614;
    wire [2:0] _4615;
    wire [2:0] _4616;
    wire [2:0] _4617;
    wire [2:0] _4618;
    wire [2:0] _4625;
    wire [2:0] _4627;
    wire [2:0] _270;
    reg [2:0] g_bitpos;
    reg _4347;
    wire _272;
    wire [31:0] _274;
    wire [30:0] _4680;
    wire [31:0] _4682;
    wire _4673;
    wire _4674;
    wire [31:0] _4676;
    wire [30:0] _4670;
    wire [31:0] _4672;
    wire [31:0] _4677;
    wire [5:0] _276;
    wire [5:0] _4666;
    wire _4667;
    wire _4668;
    wire [9:0] _4661;
    wire _4663;
    wire _4664;
    wire _278;
    wire _4660;
    wire _4665;
    wire _4669;
    wire [31:0] _4678;
    wire [31:0] _4679;
    wire [5:0] _280;
    wire [5:0] _4637;
    wire [5:0] _4638;
    wire [5:0] _4639;
    wire [5:0] _4640;
    wire [5:0] _4631;
    wire [5:0] _4632;
    wire [5:0] _4633;
    wire [5:0] _4634;
    wire [5:0] _4635;
    wire [5:0] _4641;
    wire [5:0] _4642;
    wire [5:0] _4644;
    wire [5:0] _281;
    reg [5:0] g_left;
    wire _1150;
    wire _1151;
    wire _3460;
    wire _3459;
    wire _3461;
    wire _3462;
    wire [31:0] _4683;
    wire _1095;
    wire [31:0] _4684;
    wire [31:0] _4685;
    wire [31:0] _283;
    wire _4651;
    wire _4652;
    wire [31:0] _4654;
    wire [30:0] _4648;
    wire [31:0] _4650;
    wire [31:0] _4655;
    wire [30:0] _4645;
    wire [31:0] _4647;
    wire [31:0] _4656;
    wire [31:0] _4657;
    wire [31:0] _4658;
    wire [31:0] _4659;
    wire [31:0] _4686;
    wire [31:0] _4687;
    wire [31:0] _4689;
    wire [31:0] _284;
    reg [31:0] g_crc;
    wire _3466;
    wire _3467;
    wire _4348;
    wire _4349;
    wire _4690;
    wire _4691;
    wire _4693;
    wire _4695;
    wire _285;
    reg g_last;
    wire _949;
    wire _946;
    wire _950;
    wire _4697;
    wire _4698;
    wire _4699;
    wire _4701;
    wire _286;
    reg g_prev;
    wire _943;
    wire _4702;
    wire _4703;
    wire _287;
    reg _939;
    wire _935;
    wire _4705;
    wire _4707;
    wire _4709;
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
    wire [15:0] _4720;
    wire [15:0] _4711;
    wire [15:0] _4712;
    wire [15:0] _4713;
    wire [15:0] _4714;
    wire [15:0] _4715;
    wire [15:0] _4721;
    wire [15:0] _4723;
    wire [15:0] _289;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1145;
    wire _1152;
    wire [2:0] _4740;
    wire [2:0] _4741;
    wire [2:0] _4759;
    wire [2:0] _4761;
    wire [2:0] _290;
    reg [2:0] g_run;
    wire _925;
    wire [1:0] _292;
    wire _920;
    wire _921;
    wire _926;
    wire _2156;
    wire _2157;
    wire _2160;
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
    wire _2161;
    wire _2167;
    wire _4762;
    wire _4763;
    wire _4764;
    wire _4768;
    wire _4490;
    wire _4770;
    wire _4503;
    wire _4501;
    wire _4504;
    wire _4505;
    wire _4772;
    wire _297;
    reg _4118;
    wire _4774;
    wire _298;
    wire _1129;
    wire _300;
    wire _1130;
    wire _1131;
    wire _1132;
    wire _4377;
    wire _4376;
    wire _4378;
    wire _4379;
    wire _4381;
    wire [15:0] _4785;
    wire [15:0] _4787;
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
    wire _4788;
    wire _4789;
    wire _4794;
    wire _4796;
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
    wire [1:0] _4806;
    wire [1:0] _4858;
    wire _1127;
    wire [1:0] _4860;
    wire _4629;
    wire [1:0] _4867;
    wire _710;
    wire [1:0] _4874;
    wire _707;
    wire _708;
    wire [1:0] _4876;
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
    wire _4550;
    wire _4551;
    wire _4878;
    wire _4881;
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
    wire _3592;
    wire _318;
    wire _3593;
    wire _319;
    wire _3614;
    wire _3616;
    wire _4882;
    wire [5:0] _4888;
    reg [5:0] _4891;
    wire [5:0] _320;
    wire _1523;
    wire _2146;
    wire _2147;
    wire _2149;
    wire [7:0] _4159;
    wire [6:0] _4035;
    wire [7:0] _4036;
    wire [6:0] _4033;
    wire [7:0] _4034;
    wire [7:0] _4037;
    wire [7:0] _4896;
    wire [7:0] _4897;
    wire [7:0] _4898;
    wire [7:0] _4899;
    wire [7:0] _4892;
    wire [7:0] _4893;
    wire [7:0] _4894;
    wire [7:0] _4895;
    wire [7:0] _4900;
    wire [7:0] _321;
    reg [7:0] g_byte_0;
    wire [7:0] _4160;
    wire _4161;
    wire [7:0] _4169;
    wire _323;
    wire [7:0] _4170;
    wire _4171;
    wire [2:0] _4908;
    wire [5:0] _325;
    wire [5:0] _1002;
    wire _1003;
    wire _1004;
    wire [9:0] _998;
    wire _1000;
    wire _1001;
    wire _1005;
    wire _1006;
    wire [2:0] _4909;
    wire [2:0] _4910;
    wire [2:0] _4911;
    wire [2:0] _4912;
    wire [2:0] _4902;
    wire [2:0] _4903;
    wire [2:0] _4904;
    wire [2:0] _4905;
    wire [2:0] _4906;
    wire [2:0] _4913;
    wire [2:0] _4915;
    wire [2:0] _326;
    reg [2:0] g_bitpos_0;
    reg _4179;
    wire _328;
    wire [31:0] _330;
    wire [30:0] _4968;
    wire [31:0] _4970;
    wire _4961;
    wire _4962;
    wire [31:0] _4964;
    wire [30:0] _4958;
    wire [31:0] _4960;
    wire [31:0] _4965;
    wire [5:0] _332;
    wire [5:0] _4954;
    wire _4955;
    wire _4956;
    wire [9:0] _4949;
    wire _4951;
    wire _4952;
    wire _334;
    wire _4948;
    wire _4953;
    wire _4957;
    wire [31:0] _4966;
    wire _983;
    wire _997;
    wire [31:0] _4967;
    wire [5:0] _336;
    wire [5:0] _4925;
    wire [5:0] _4926;
    wire [5:0] _4927;
    wire [5:0] _4928;
    wire [5:0] _4919;
    wire [5:0] _4920;
    wire [5:0] _4921;
    wire [5:0] _4922;
    wire [5:0] _4923;
    wire [5:0] _4929;
    wire [5:0] _4930;
    wire [5:0] _4932;
    wire [5:0] _337;
    reg [5:0] g_left_0;
    wire _1037;
    wire _1038;
    wire _3536;
    wire _3535;
    wire _3537;
    wire _3538;
    wire [31:0] _4971;
    wire _982;
    wire [31:0] _4972;
    wire [31:0] _4973;
    wire [31:0] _339;
    wire _4939;
    wire _4940;
    wire [31:0] _4942;
    wire [30:0] _4936;
    wire [31:0] _4938;
    wire [31:0] _4943;
    wire [30:0] _4933;
    wire [31:0] _4935;
    wire [31:0] _4944;
    wire [31:0] _4945;
    wire [31:0] _4946;
    wire [31:0] _4947;
    wire [31:0] _4974;
    wire [31:0] _4975;
    wire [31:0] _4977;
    wire [31:0] _340;
    reg [31:0] g_crc_0;
    wire _3542;
    wire _3543;
    wire _4180;
    wire _4181;
    wire _4978;
    wire _4979;
    wire _4981;
    wire _4983;
    wire _341;
    reg g_last_0;
    wire _694;
    wire _691;
    wire _695;
    wire _4985;
    wire _4986;
    wire _4987;
    wire _4989;
    wire _342;
    reg g_prev_0;
    wire _688;
    wire _4990;
    wire _4991;
    wire _343;
    reg _684;
    wire _680;
    wire _4993;
    wire _4995;
    wire _4997;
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
    wire [15:0] _5008;
    wire [15:0] _4999;
    wire [15:0] _5000;
    wire [15:0] _5001;
    wire [15:0] _5002;
    wire [15:0] _5003;
    wire [15:0] _5009;
    wire [15:0] _5011;
    wire [15:0] _345;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1032;
    wire _1039;
    wire [2:0] _5028;
    wire [2:0] _5029;
    wire [2:0] _5047;
    wire [2:0] _5049;
    wire [2:0] _346;
    reg [2:0] g_run_0;
    wire _670;
    wire [1:0] _348;
    wire _665;
    wire _666;
    wire _671;
    wire _2140;
    wire _2141;
    wire _2144;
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
    wire _2145;
    wire _2151;
    wire _5050;
    wire _5051;
    wire _5052;
    wire _5056;
    wire _5058;
    wire _5060;
    wire _353;
    reg _4095;
    wire _5062;
    wire _354;
    wire _1016;
    wire _1017;
    wire _1018;
    wire _1019;
    wire _4209;
    wire _4208;
    wire _4210;
    wire _4211;
    wire _4213;
    wire [15:0] _5073;
    wire [15:0] _5075;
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
    wire _5076;
    wire _5077;
    wire _5082;
    wire _5084;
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
    wire [1:0] _5146;
    wire _1014;
    wire [1:0] _5148;
    wire _4917;
    wire [1:0] _5155;
    wire _448;
    wire [1:0] _5162;
    wire _445;
    wire _446;
    wire [1:0] _5164;
    wire [1:0] _367;
    reg [1:0] g_mode_0;
    wire _478;
    wire _2188;
    wire _4308;
    wire _5170;
    wire _4304;
    wire [2:0] _3182;
    wire [2:0] _3181;
    wire [2:0] _3180;
    wire [2:0] _3179;
    reg [2:0] _3183;
    wire [111:0] _1606;
    wire _3175;
    wire [111:0] _1600;
    wire _3174;
    wire _3173;
    wire _3172;
    reg _3176;
    wire _5165;
    wire _5166;
    wire [2:0] _5168;
    wire [2:0] _368;
    wire _4302;
    wire _4305;
    wire _4306;
    wire _5172;
    wire _369;
    reg _4090;
    wire _371;
    wire _4086;
    wire _373;
    wire _4087;
    wire _4091;
    wire _4092;
    wire _4097;
    wire _4102;
    wire f_pkt_tx_req0;
    wire _4309;
    wire _4084;
    wire _2297;
    wire _2301;
    wire _4083;
    wire _4085;
    wire f_pkt_g0;
    wire _5173;
    wire _5175;
    wire _5177;
    wire _375;
    wire f_spec_we;
    wire _5179;
    wire _376;
    reg _2293;
    wire f_rmw_go;
    wire [11:0] _4481;
    wire [7:0] _5180;
    wire _2299;
    wire _378;
    wire _2298;
    wire f_store_we;
    wire [7:0] _5181;
    wire [7:0] _5183;
    wire _2295;
    wire f_fetch_rd;
    wire [7:0] _5186;
    wire [127:0] _5272;
    reg [127:0] _5279;
    wire [127:0] _379;
    wire _1280;
    wire _1281;
    wire [127:0] _1282;
    wire [511:0] _1295;
    wire [111:0] _1643;
    wire [15:0] _1644;
    wire [16:0] _1645;
    wire [16:0] _1687;
    reg [16:0] _1690;
    wire gnd;
    wire [16:0] _1642;
    wire _1691;
    wire _1692;
    wire _1696;
    wire _1705;
    wire [15:0] _5307;
    wire _5303;
    wire _5304;
    wire _5305;
    wire [15:0] _5308;
    wire _5287;
    wire _5288;
    wire [15:0] _5310;
    wire [15:0] _5312;
    wire [15:0] _380;
    reg [15:0] _1274;
    wire [15:0] _5324;
    wire _5320;
    wire _5321;
    wire [8:0] _5299;
    wire _5300;
    wire [5:0] _5297;
    wire [5:0] _5296;
    wire _5298;
    wire [8:0] _5291;
    wire [8:0] _5313;
    wire [8:0] _5314;
    wire [8:0] _5316;
    wire [8:0] _381;
    reg [8:0] _5292;
    wire [2:0] _5293;
    wire _5295;
    wire [1:0] _5289;
    reg _5301;
    wire _5322;
    wire [15:0] _5325;
    wire _5317;
    wire _5318;
    wire [15:0] _5327;
    wire [15:0] _5329;
    wire [15:0] _382;
    reg [15:0] _1271;
    wire [1:0] _1638;
    reg [15:0] _1639;
    wire _1641;
    wire _1709;
    reg [7:0] _1256;
    wire [7:0] f_chg_now;
    wire _5331;
    wire [7:0] _5333;
    wire _5330;
    wire [7:0] _5334;
    wire [7:0] _5336;
    wire [7:0] _383;
    reg [7:0] _1253;
    wire [7:0] f_changed_all;
    wire [7:0] _1632;
    wire _1634;
    wire _1635;
    wire [7:0] f_chgmask1;
    wire _1631;
    wire _1636;
    wire [7:0] _1625;
    wire [7:0] _1623;
    wire vdd;
    wire _385;
    wire _387;
    wire [7:0] _389;
    reg [7:0] _457;
    reg [7:0] _1240;
    wire [7:0] _1624;
    wire [7:0] _1626;
    wire _1628;
    wire [111:0] _1594;
    wire f_valid1;
    wire _1629;
    wire _1637;
    wire _1710;
    wire _1715;
    wire _1754;
    wire _1755;
    wire _1759;
    wire f_fire1;
    wire [1:0] _2045;
    wire [1:0] f_winner;
    reg [2:0] _5284;
    wire [2:0] _5286;
    wire _5337;
    wire _1219;
    wire f_in_fetch;
    wire _1220;
    wire _2040;
    wire _5338;
    wire [15:0] _5347;
    wire [15:0] _5349;
    wire [15:0] _390;
    reg [15:0] _1268;
    wire [1:0] _2384;
    reg [15:0] _2385;
    wire [15:0] _2383;
    wire _2386;
    wire [63:0] _1589;
    wire _2381;
    wire _2379;
    wire _2380;
    wire _2382;
    wire _2387;
    wire _2392;
    wire _2400;
    wire f_viol_now;
    wire [2:0] _5355;
    wire [2:0] _5358;
    wire _5351;
    wire [2:0] _5359;
    wire _5350;
    wire [2:0] _5362;
    wire [2:0] _5364;
    wire [2:0] _391;
    reg [2:0] f_beat;
    wire _5367;
    wire [127:0] _5368;
    wire _5365;
    wire [127:0] _5369;
    wire [127:0] _392;
    reg [127:0] _1225;
    wire [511:0] _1235;
    wire [111:0] _1236;
    wire f_valid0;
    wire _1247;
    wire _1264;
    wire _1507;
    wire _1534;
    wire _1578;
    wire f_in_eval;
    wire _1579;
    wire _1588;
    wire f_fire0;
    wire _1761;
    wire _1900;
    wire _2039;
    wire [1:0] _5388;
    wire _5373;
    wire [1:0] _5375;
    wire _5371;
    wire [1:0] _5389;
    wire _5370;
    wire [1:0] _5392;
    wire _394;
    wire [1:0] _5394;
    wire [1:0] _5396;
    wire [1:0] _395;
    reg [1:0] _1212;
    wire _2192;
    wire _397;
    wire _3289;
    wire _3291;
    wire _5398;
    wire _5408;
    wire _398;
    reg f_sweeping;
    wire _5421;
    wire _399;
    reg f_image_valid;
    wire _401;
    wire _2269;
    wire _2270;
    wire [7:0] _5445;
    wire [7:0] _402;
    reg [7:0] f_pout;
    wire _3214;
    wire [23:0] _404;
    wire [2:0] _3210;
    reg _3221;
    wire [7:0] _3285;
    wire [7:0] _5447;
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
    assign _2080 = _2074 + _1087;
    assign _2076 = _2074 == _1083;
    assign _2077 = ~ _2076;
    assign _2070 = _2067 & _1062;
    assign _2071 = _2069 | _2070;
    assign _2078 = _2071 & _2077;
    assign _2081 = _2078 ? _2080 : _2074;
    assign _2083 = _14 ? _421 : _2081;
    assign _11 = _2083;
    always @(posedge _387) begin
        if (_385)
            _2074 <= _421;
        else
            _2074 <= _11;
    end
    assign _2095 = _2089 + _1087;
    assign _2091 = _2089 == _1083;
    assign _2092 = ~ _2091;
    assign _2093 = _2086 & _2092;
    assign _2096 = _2093 ? _2095 : _2089;
    assign _2098 = _14 ? _421 : _2096;
    assign _12 = _2098;
    always @(posedge _387) begin
        if (_385)
            _2089 <= _421;
        else
            _2089 <= _12;
    end
    assign _2122 = _2116 + _1087;
    assign _2118 = _2116 == _1083;
    assign _2119 = ~ _2118;
    assign _2120 = _2113 & _2119;
    assign _2123 = _2120 ? _2122 : _2116;
    assign _14 = host_drop_clear;
    assign _2125 = _14 ? _421 : _2123;
    assign _15 = _2125;
    always @(posedge _387) begin
        if (_385)
            _2116 <= _421;
        else
            _2116 <= _15;
    end
    assign _2126 = { _2116,
                     _2089,
                     _2074,
                     _1197,
                     _1082 };
    assign _2175 = 1'b0;
    assign _2177 = 1'b1;
    assign _2139 = _2040 & _2138;
    assign _2173 = _2139 & _2172;
    assign _2178 = _2173 ? _2177 : _2176;
    assign _2180 = _29 ? _2175 : _2178;
    assign _17 = _2180;
    always @(posedge _387) begin
        if (_385)
            _2176 <= _2175;
        else
            _2176 <= _17;
    end
    assign _2189 = { _2187,
                     _2188 };
    assign _2262 = _2258 ? _2250 : _2261;
    assign _2264 = _29 ? _658 : _2262;
    assign _22 = _2264;
    always @(posedge _387) begin
        if (_385)
            _2261 <= _658;
        else
            _2261 <= _22;
    end
    assign _2257 = ~ _2256;
    assign _2247 = _2194 ? _699 : _660;
    assign _2243 = 3'b011;
    assign _2244 = _2210 ? _2243 : _661;
    assign _2248 = _2205 ? _2247 : _2244;
    assign _2239 = 3'b101;
    assign _2238 = 3'b110;
    assign _2240 = _2224 ? _2239 : _2238;
    assign _2237 = 3'b111;
    assign _2241 = _2226 ? _2240 : _2237;
    assign _2249 = _2220 ? _2248 : _2241;
    assign _2225 = _213 & _318;
    assign _2221 = _378 | _54;
    assign _2222 = _2221 | _27;
    assign _2223 = _2222 | _186;
    assign _2224 = f_sweeping & _2223;
    assign _2226 = _2224 | _2225;
    assign _2234 = _2226 | _2233;
    assign _2216 = f_image_valid & _2215;
    assign _2217 = ~ _2216;
    assign _2218 = _401 & _2217;
    assign _2208 = _25[1:1];
    assign _2209 = _2208 & _2187;
    assign _25 = host_lane_we;
    assign _2206 = _25[0:0];
    assign _2207 = _2206 & _2188;
    assign _2210 = _2207 | _2209;
    assign _2219 = _2210 | _2218;
    assign _2202 = _2102 | _2201;
    assign _2198 = _54 & _2192;
    assign _2203 = _2198 & _2202;
    assign _2196 = ~ _2192;
    assign _27 = host_cov_re;
    assign _2195 = _54 | _27;
    assign _2197 = _2195 & _2196;
    assign _2204 = _2197 | _2203;
    assign _2193 = ~ _2192;
    assign _2190 = _378 | _375;
    assign _2194 = _2190 & _2193;
    assign _2205 = _2194 | _2204;
    assign _2220 = _2205 | _2219;
    assign _2235 = _2220 | _2234;
    assign _2250 = _2235 ? _2249 : _658;
    assign _2252 = _2250 == _658;
    assign _2253 = ~ _2252;
    assign _2258 = _2253 & _2257;
    assign _2266 = _2258 ? _2177 : _2256;
    assign _29 = host_err_clear;
    assign _2268 = _29 ? _2175 : _2266;
    assign _30 = _2268;
    always @(posedge _387) begin
        if (_385)
            _2256 <= _2175;
        else
            _2256 <= _30;
    end
    assign _2111 = _2107 == _2110;
    assign _2112 = ~ _2111;
    assign _2103 = _2099 & _2102;
    assign _2113 = _2103 & _2112;
    assign _2275 = _2113 ? _2177 : _2273;
    assign _2277 = _2270 ? _2175 : _2275;
    assign _32 = _2277;
    always @(posedge _387) begin
        if (_385)
            _2273 <= _2175;
        else
            _2273 <= _32;
    end
    assign _2086 = _85 & _2085;
    assign _2282 = _2086 ? _2177 : _2280;
    assign _2284 = _2270 ? _2175 : _2282;
    assign _34 = _2284;
    always @(posedge _387) begin
        if (_385)
            _2280 <= _2175;
        else
            _2280 <= _34;
    end
    assign _2323 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2323;
    assign _36 = f_pkt_drop1;
    assign _2347 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2347;
    assign _37 = f_pkt_drop0;
    assign _2354 = _37 | _36;
    assign _2352 = _319 & _1064;
    assign _2068 = ~ _2067;
    assign _2061 = _1209 & f_eng_push;
    assign _2069 = _2061 & _2068;
    assign _1178 = ~ _1177;
    assign _1174 = _1094 & _1173;
    assign _1179 = _1174 & _1178;
    assign _2349 = _1179 | _2069;
    assign _38 = _2349;
    assign _2350 = f_rx_push & _1062;
    assign _2351 = _2350 | _38;
    assign _2353 = _2351 | _2352;
    assign _2355 = _2353 | _2354;
    assign _2360 = _2355 ? _2177 : _2358;
    assign _2362 = _2270 ? _2175 : _2360;
    assign _39 = _2362;
    always @(posedge _387) begin
        if (_385)
            _2358 <= _2175;
        else
            _2358 <= _39;
    end
    assign _2366 = _1589[61:61];
    assign _2367 = _1220 & _2366;
    assign _2372 = _2367 ? _2177 : _2370;
    assign _43 = host_irq_ack;
    assign _2374 = _43 ? _2175 : _2372;
    assign _2376 = _2270 ? _2175 : _2374;
    assign _44 = _2376;
    always @(posedge _387) begin
        if (_385)
            _2370 <= _2175;
        else
            _2370 <= _44;
    end
    assign _2405 = f_policy == _2404;
    assign _2407 = _2405 ? _2177 : _2365;
    assign _2403 = f_policy == _3132;
    assign _2409 = _2403 ? _2177 : _2407;
    assign _2410 = f_viol_now ? _2409 : _2365;
    assign _2411 = _2039 ? _2365 : _2410;
    assign _2378 = _1212 == _2489;
    assign _2412 = _2378 ? _2411 : _2365;
    assign _2414 = _2270 ? _2175 : _2412;
    assign _45 = _2414;
    always @(posedge _387) begin
        if (_385)
            _2365 <= _2175;
        else
            _2365 <= _45;
    end
    assign _2429 = ~ _2428;
    assign _47 = host_tx_wm;
    assign _2422 = { gnd,
                     _47 };
    assign _2423 = _2422 < _320;
    assign _2424 = ~ _2423;
    assign _49 = host_tx_wm_en;
    assign _2425 = _49 & _2424;
    assign _2417 = 5'b00001;
    assign _2415 = 5'b00000;
    assign _51 = host_rx_wm;
    assign _2416 = _51 == _2415;
    assign _2418 = _2416 ? _2417 : _51;
    assign _2419 = { gnd,
                     _2418 };
    assign _2420 = _145 < _2419;
    assign _2421 = ~ _2420;
    assign _2426 = _2421 | _2425;
    assign _2430 = _2426 | _2429;
    assign _2431 = _2430 | _2365;
    assign _2432 = _2431 | _2370;
    assign _2534 = ~ f_host_cov_we;
    assign _2533 = ~ _2201;
    assign _2535 = _2533 & _2534;
    assign _2532 = 32'b00000000000000000000000000000000;
    assign _2526 = ~ f_sweeping;
    assign _2524 = ~ _2102;
    assign _2522 = ~ _2201;
    assign _54 = host_cov_we;
    assign _2521 = _54 & _2192;
    assign _2523 = _2521 & _2522;
    assign _2525 = _2523 & _2524;
    assign f_host_cov_we = _2525 & _2526;
    assign _2528 = _2201 | f_host_cov_we;
    assign _2515 = _71[11:0];
    assign _2512 = _2505 < _2502;
    assign _2513 = _2487 & _2512;
    assign _2514 = _2513 ? _2502 : _2505;
    assign _2516 = _2514 < _2515;
    assign _2517 = _2516 ? _2515 : _2514;
    assign _2518 = _2498 ? _2514 : _2517;
    assign _2504 = 12'b000000000000;
    assign _2465 = 12'b111111111111;
    assign _2462 = _2460[11:0];
    assign _2459 = 13'b0000000000000;
    assign _2456 = 10'b0000000000;
    assign _2457 = { _2456,
                     _2453 };
    assign _2458 = _2449 - _2457;
    always @* begin
        case (f_winner)
        0:
            _2433 <= _1548;
        1:
            _2433 <= _1724;
        2:
            _2433 <= _1863;
        default:
            _2433 <= _2002;
        endcase
    end
    assign _55 = _2433;
    always @(posedge _387) begin
        if (_385)
            _2453 <= _658;
        else
            _2453 <= _55;
    end
    assign _2454 = { _2456,
                     _2453 };
    assign _2439 = 13'b1111111111111;
    assign _2438 = _2436[12:0];
    assign _2434 = 16'b0001111111111111;
    assign _2437 = _2434 < _2436;
    assign _2440 = _2437 ? _2439 : _2438;
    assign _56 = _2440;
    always @(posedge _387) begin
        if (_385)
            _2449 <= _2459;
        else
            _2449 <= _56;
    end
    assign _2455 = _2449 < _2454;
    assign _2460 = _2455 ? _2459 : _2458;
    assign _2446 = 13'b0111111111111;
    assign _2461 = _2446 < _2460;
    assign _2464 = _2461 ? _2465 : _2462;
    assign _2441 = 16'b1111111111111111;
    assign _2442 = _2436 == _2441;
    assign _57 = _2442;
    always @(posedge _387) begin
        if (_385)
            _2445 <= _2175;
        else
            _2445 <= _57;
    end
    assign _2466 = _2445 ? _2465 : _2464;
    assign _58 = _2466;
    always @(posedge _387) begin
        if (_385)
            _2505 <= _2504;
        else
            _2505 <= _58;
    end
    assign _2469 = _2436[11:0];
    always @* begin
        case (f_winner)
        0:
            _2435 <= _1265;
        1:
            _2435 <= _1638;
        2:
            _2435 <= _1777;
        default:
            _2435 <= _1916;
        endcase
    end
    always @* begin
        case (_2435)
        0:
            _2436 <= _1268;
        1:
            _2436 <= _1271;
        2:
            _2436 <= _1274;
        default:
            _2436 <= _1274;
        endcase
    end
    assign _2467 = 16'b0000111111111111;
    assign _2468 = _2467 < _2436;
    assign _2471 = _2468 ? _2465 : _2469;
    assign _59 = _2471;
    always @(posedge _387) begin
        if (_385)
            _2502 <= _2504;
        else
            _2502 <= _59;
    end
    assign _2506 = _2502 < _2505;
    assign _2507 = _2487 & _2506;
    assign _2508 = _2507 ? _2502 : _2505;
    assign _2499 = _71[23:12];
    assign _2509 = _2499 < _2508;
    assign _2510 = _2509 ? _2499 : _2508;
    assign _2498 = _2482 == _421;
    assign _2511 = _2498 ? _2508 : _2510;
    assign _2494 = _2492[7:0];
    assign _2489 = 2'b10;
    assign _2488 = 2'b01;
    assign _2473 = _2107 == _2110;
    assign _2472 = _2099 & _2102;
    assign _2474 = _2472 & _2473;
    assign _60 = _2474;
    always @(posedge _387) begin
        if (_385)
            _2487 <= _2175;
        else
            _2487 <= _60;
    end
    assign _2490 = _2487 ? _2489 : _2488;
    assign _2484 = 7'b0000000;
    assign _2491 = { _2484,
                     _2490 };
    assign _2482 = _71[31:24];
    assign _2483 = { gnd,
                     _2482 };
    assign _2492 = _2483 + _2491;
    assign _2493 = _2492[8:8];
    assign _2496 = _2493 ? _1083 : _2494;
    assign _2519 = { _2496,
                     _2511,
                     _2518 };
    assign _62 = host_cov_wdata;
    assign _2520 = _2201 ? _2519 : _62;
    always @(posedge _387) begin
        if (_2528)
            _2529[_2481] <= _2520;
    end
    assign _63 = _2110;
    always @(posedge _387) begin
        if (_385)
            _2480 <= _421;
        else
            _2480 <= _63;
    end
    assign _2107 = { _2106,
                     f_winner };
    assign _64 = _2107;
    always @(posedge _387) begin
        if (_385)
            _2110 <= _421;
        else
            _2110 <= _64;
    end
    assign _66 = host_cov_addr;
    assign _2477 = _2102 ? _2110 : _66;
    assign _2475 = ~ _2102;
    assign _68 = host_cover_en;
    assign _2099 = _2039 & _68;
    assign _2476 = _2099 & _2475;
    assign _69 = _2476;
    always @(posedge _387) begin
        if (_385)
            _2102 <= _2175;
        else
            _2102 <= _69;
    end
    assign _70 = _2102;
    always @(posedge _387) begin
        if (_385)
            _2201 <= _2175;
        else
            _2201 <= _70;
    end
    assign _2481 = _2201 ? _2480 : _2477;
    assign _2530 = _2529[_2481];
    always @(posedge _387) begin
        if (_2535)
            _2536 <= _2530;
    end
    assign _71 = _2536;
    assign _2537 = ~ f_sweeping;
    assign _2538 = _2192 & _2537;
    assign _2540 = _2538 ? _71 : _2532;
    assign _2914 = _2545 == _2237;
    assign _2915 = _2542 & _2914;
    assign _2912 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _387) begin
        if (_385)
            _2916 <= _2912;
        else
            if (_2915)
                _2916 <= _84;
    end
    assign _2908 = _2545 == _2238;
    assign _2909 = _2542 & _2908;
    always @(posedge _387) begin
        if (_385)
            _2910 <= _2912;
        else
            if (_2909)
                _2910 <= _84;
    end
    assign _2902 = _2545 == _2239;
    assign _2903 = _2542 & _2902;
    always @(posedge _387) begin
        if (_385)
            _2904 <= _2912;
        else
            if (_2903)
                _2904 <= _84;
    end
    assign _2896 = _2545 == _661;
    assign _2897 = _2542 & _2896;
    always @(posedge _387) begin
        if (_385)
            _2898 <= _2912;
        else
            if (_2897)
                _2898 <= _84;
    end
    assign _2890 = _2545 == _2243;
    assign _2891 = _2542 & _2890;
    always @(posedge _387) begin
        if (_385)
            _2892 <= _2912;
        else
            if (_2891)
                _2892 <= _84;
    end
    assign _2884 = _2545 == _660;
    assign _2885 = _2542 & _2884;
    always @(posedge _387) begin
        if (_385)
            _2886 <= _2912;
        else
            if (_2885)
                _2886 <= _84;
    end
    assign _2878 = _2545 == _699;
    assign _2879 = _2542 & _2878;
    always @(posedge _387) begin
        if (_385)
            _2880 <= _2912;
        else
            if (_2879)
                _2880 <= _84;
    end
    assign _2547 = _2545 + _699;
    assign _2548 = _2542 ? _2547 : _2545;
    assign _74 = _2548;
    always @(posedge _387) begin
        if (_385)
            _2545 <= _658;
        else
            _2545 <= _74;
    end
    assign _2872 = _2545 == _658;
    assign _2873 = _2542 & _2872;
    assign _2839 = _2730 - _2835;
    assign _2556 = 29'b11111111111111111111111111111;
    assign _2555 = 29'b00000000000000000000000000000;
    assign _2558 = 29'b00000000000000000000000000001;
    assign _2559 = ts_hi_m1 + _2558;
    assign _2552 = ts_reg[2:0];
    assign _2554 = _2552 == _2237;
    assign _2560 = _2554 ? _2559 : ts_hi_m1;
    assign _75 = _2560;
    always @(posedge _387) begin
        if (_385)
            ts_hi_m1 <= _2556;
        else
            ts_hi_m1 <= _75;
    end
    assign _2837 = ts_reg[31:3];
    assign _2578 = _2565 + _699;
    assign _2574 = _2565 == _2237;
    assign _2575 = ~ _2574;
    assign _2572 = _1582[0:0];
    assign _2576 = _2572 & _2575;
    assign _2579 = _2576 ? _2578 : _2565;
    assign _2569 = _1582[0:0];
    assign _2570 = ~ _2569;
    assign _2567 = _1253[0:0];
    assign _2566 = f_chg_now[0:0];
    assign _2568 = _2566 & _2567;
    assign _2571 = _2568 & _2570;
    assign _2581 = _2571 ? _699 : _2579;
    assign _2562 = _1212 == _2488;
    assign _2582 = _2562 ? _2581 : _2565;
    assign _76 = _2582;
    always @(posedge _387) begin
        if (_385)
            _2565 <= _658;
        else
            _2565 <= _76;
    end
    assign _2828 = _1582[0:0];
    assign _2830 = _2828 ? _2565 : _658;
    assign _2599 = _2586 + _699;
    assign _2595 = _2586 == _2237;
    assign _2596 = ~ _2595;
    assign _2593 = _1582[1:1];
    assign _2597 = _2593 & _2596;
    assign _2600 = _2597 ? _2599 : _2586;
    assign _2590 = _1582[1:1];
    assign _2591 = ~ _2590;
    assign _2588 = _1253[1:1];
    assign _2587 = f_chg_now[1:1];
    assign _2589 = _2587 & _2588;
    assign _2592 = _2589 & _2591;
    assign _2602 = _2592 ? _699 : _2600;
    assign _2583 = _1212 == _2488;
    assign _2603 = _2583 ? _2602 : _2586;
    assign _77 = _2603;
    always @(posedge _387) begin
        if (_385)
            _2586 <= _658;
        else
            _2586 <= _77;
    end
    assign _2825 = _1582[1:1];
    assign _2827 = _2825 ? _2586 : _658;
    assign _2831 = _2787 ? _2830 : _2827;
    assign _2620 = _2607 + _699;
    assign _2616 = _2607 == _2237;
    assign _2617 = ~ _2616;
    assign _2614 = _1582[2:2];
    assign _2618 = _2614 & _2617;
    assign _2621 = _2618 ? _2620 : _2607;
    assign _2611 = _1582[2:2];
    assign _2612 = ~ _2611;
    assign _2609 = _1253[2:2];
    assign _2608 = f_chg_now[2:2];
    assign _2610 = _2608 & _2609;
    assign _2613 = _2610 & _2612;
    assign _2623 = _2613 ? _699 : _2621;
    assign _2604 = _1212 == _2488;
    assign _2624 = _2604 ? _2623 : _2607;
    assign _78 = _2624;
    always @(posedge _387) begin
        if (_385)
            _2607 <= _658;
        else
            _2607 <= _78;
    end
    assign _2821 = _1582[2:2];
    assign _2823 = _2821 ? _2607 : _658;
    assign _2641 = _2628 + _699;
    assign _2637 = _2628 == _2237;
    assign _2638 = ~ _2637;
    assign _2635 = _1582[3:3];
    assign _2639 = _2635 & _2638;
    assign _2642 = _2639 ? _2641 : _2628;
    assign _2632 = _1582[3:3];
    assign _2633 = ~ _2632;
    assign _2630 = _1253[3:3];
    assign _2629 = f_chg_now[3:3];
    assign _2631 = _2629 & _2630;
    assign _2634 = _2631 & _2633;
    assign _2644 = _2634 ? _699 : _2642;
    assign _2625 = _1212 == _2488;
    assign _2645 = _2625 ? _2644 : _2628;
    assign _79 = _2645;
    always @(posedge _387) begin
        if (_385)
            _2628 <= _658;
        else
            _2628 <= _79;
    end
    assign _2818 = _1582[3:3];
    assign _2820 = _2818 ? _2628 : _658;
    assign _2824 = _2790 ? _2823 : _2820;
    assign _2832 = _2789 ? _2831 : _2824;
    assign _2662 = _2649 + _699;
    assign _2658 = _2649 == _2237;
    assign _2659 = ~ _2658;
    assign _2656 = _1582[4:4];
    assign _2660 = _2656 & _2659;
    assign _2663 = _2660 ? _2662 : _2649;
    assign _2653 = _1582[4:4];
    assign _2654 = ~ _2653;
    assign _2651 = _1253[4:4];
    assign _2650 = f_chg_now[4:4];
    assign _2652 = _2650 & _2651;
    assign _2655 = _2652 & _2654;
    assign _2665 = _2655 ? _699 : _2663;
    assign _2646 = _1212 == _2488;
    assign _2666 = _2646 ? _2665 : _2649;
    assign _80 = _2666;
    always @(posedge _387) begin
        if (_385)
            _2649 <= _658;
        else
            _2649 <= _80;
    end
    assign _2813 = _1582[4:4];
    assign _2815 = _2813 ? _2649 : _658;
    assign _2683 = _2670 + _699;
    assign _2679 = _2670 == _2237;
    assign _2680 = ~ _2679;
    assign _2677 = _1582[5:5];
    assign _2681 = _2677 & _2680;
    assign _2684 = _2681 ? _2683 : _2670;
    assign _2674 = _1582[5:5];
    assign _2675 = ~ _2674;
    assign _2672 = _1253[5:5];
    assign _2671 = f_chg_now[5:5];
    assign _2673 = _2671 & _2672;
    assign _2676 = _2673 & _2675;
    assign _2686 = _2676 ? _699 : _2684;
    assign _2667 = _1212 == _2488;
    assign _2687 = _2667 ? _2686 : _2670;
    assign _81 = _2687;
    always @(posedge _387) begin
        if (_385)
            _2670 <= _658;
        else
            _2670 <= _81;
    end
    assign _2810 = _1582[5:5];
    assign _2812 = _2810 ? _2670 : _658;
    assign _2816 = _2794 ? _2815 : _2812;
    assign _2704 = _2691 + _699;
    assign _2700 = _2691 == _2237;
    assign _2701 = ~ _2700;
    assign _2698 = _1582[6:6];
    assign _2702 = _2698 & _2701;
    assign _2705 = _2702 ? _2704 : _2691;
    assign _2695 = _1582[6:6];
    assign _2696 = ~ _2695;
    assign _2693 = _1253[6:6];
    assign _2692 = f_chg_now[6:6];
    assign _2694 = _2692 & _2693;
    assign _2697 = _2694 & _2696;
    assign _2707 = _2697 ? _699 : _2705;
    assign _2688 = _1212 == _2488;
    assign _2708 = _2688 ? _2707 : _2691;
    assign _82 = _2708;
    always @(posedge _387) begin
        if (_385)
            _2691 <= _658;
        else
            _2691 <= _82;
    end
    assign _2806 = _1582[6:6];
    assign _2808 = _2806 ? _2691 : _658;
    assign _2725 = _2712 + _699;
    assign _2721 = _2712 == _2237;
    assign _2722 = ~ _2721;
    assign _2719 = _1582[7:7];
    assign _2723 = _2719 & _2722;
    assign _2726 = _2723 ? _2725 : _2712;
    assign _2716 = _1582[7:7];
    assign _2717 = ~ _2716;
    assign _2714 = _1253[7:7];
    assign _2713 = f_chg_now[7:7];
    assign _2715 = _2713 & _2714;
    assign _2718 = _2715 & _2717;
    assign _2728 = _2718 ? _699 : _2726;
    assign _2709 = _1212 == _2488;
    assign _2729 = _2709 ? _2728 : _2712;
    assign _83 = _2729;
    always @(posedge _387) begin
        if (_385)
            _2712 <= _658;
        else
            _2712 <= _83;
    end
    assign _2803 = _1582[7:7];
    assign _2805 = _2803 ? _2712 : _658;
    assign _2809 = _2797 ? _2808 : _2805;
    assign _2817 = _2796 ? _2816 : _2809;
    assign _2833 = _2793 ? _2832 : _2817;
    assign _2798 = _1612[7:7];
    assign _2797 = _1612[6:6];
    assign _2799 = _2797 | _2798;
    assign _2795 = _1612[5:5];
    assign _2794 = _1612[4:4];
    assign _2796 = _2794 | _2795;
    assign _2800 = _2796 | _2799;
    assign _2791 = _1612[3:3];
    assign _2790 = _1612[2:2];
    assign _2792 = _2790 | _2791;
    assign _2788 = _1612[1:1];
    assign _2787 = _1612[0:0];
    assign _2789 = _2787 | _2788;
    assign _2793 = _2789 | _2792;
    assign _2801 = _2793 | _2800;
    assign _2834 = _2801 ? _2833 : _658;
    assign _2776 = f_watch[0:0];
    assign _2775 = _1253[0:0];
    assign _2777 = _2775 & _2776;
    assign _2779 = _2777 ? _1467 : _658;
    assign _2771 = f_watch[1:1];
    assign _2770 = _1253[1:1];
    assign _2772 = _2770 & _2771;
    assign _2774 = _2772 ? _1446 : _658;
    assign _2780 = _2774 < _2779;
    assign _2781 = _2780 ? _2779 : _2774;
    assign _2764 = f_watch[2:2];
    assign _2763 = _1253[2:2];
    assign _2765 = _2763 & _2764;
    assign _2767 = _2765 ? _1423 : _658;
    assign _2759 = f_watch[3:3];
    assign _2758 = _1253[3:3];
    assign _2760 = _2758 & _2759;
    assign _2762 = _2760 ? _1402 : _658;
    assign _2768 = _2762 < _2767;
    assign _2769 = _2768 ? _2767 : _2762;
    assign _2782 = _2769 < _2781;
    assign _2783 = _2782 ? _2781 : _2769;
    assign _2750 = f_watch[4:4];
    assign _2749 = _1253[4:4];
    assign _2751 = _2749 & _2750;
    assign _2753 = _2751 ? _1377 : _658;
    assign _2745 = f_watch[5:5];
    assign _2744 = _1253[5:5];
    assign _2746 = _2744 & _2745;
    assign _2748 = _2746 ? _1356 : _658;
    assign _2754 = _2748 < _2753;
    assign _2755 = _2754 ? _2753 : _2748;
    assign _2738 = f_watch[6:6];
    assign _2737 = _1253[6:6];
    assign _2739 = _2737 & _2738;
    assign _2741 = _2739 ? _1333 : _658;
    assign _2733 = f_watch[7:7];
    assign _2732 = _1253[7:7];
    assign _2734 = _2732 & _2733;
    assign _2736 = _2734 ? _1312 : _658;
    assign _2742 = _2736 < _2741;
    assign _2743 = _2742 ? _2741 : _2736;
    assign _2756 = _2743 < _2755;
    assign _2757 = _2756 ? _2755 : _2743;
    assign _2784 = _2757 < _2783;
    assign _2785 = _2784 ? _2783 : _2757;
    assign _2786 = f_unexp_now ? _2785 : _658;
    assign _2835 = f_amb_now ? _2834 : _2786;
    assign _2730 = ts_reg[2:0];
    assign _2836 = _2730 < _2835;
    assign _2838 = _2836 ? ts_hi_m1 : _2837;
    assign _2840 = { _2838,
                     _2839 };
    assign _2844 = { _2840,
                     _2106,
                     _2843,
                     _1240 };
    always @(posedge _387) begin
        if (_385)
            _2847 <= _2912;
        else
            _2847 <= _2844;
    end
    assign _84 = _2847;
    always @(posedge _387) begin
        if (_385)
            _2874 <= _2912;
        else
            if (_2873)
                _2874 <= _84;
    end
    assign _2867 = _2865 + _699;
    assign _2427 = 4'b0000;
    assign _2856 = 4'b0001;
    assign _2857 = _86 + _2856;
    assign _2855 = _86 - _2856;
    assign _2858 = _2542 ? _2857 : _2855;
    assign _2084 = 4'b1000;
    assign _2085 = _86 == _2084;
    assign _2541 = ~ _2085;
    always @(posedge _387) begin
        if (_385)
            _2850 <= _2175;
        else
            _2850 <= f_viol_now;
    end
    assign _85 = _2850;
    assign _2542 = _85 & _2541;
    assign _2853 = _2542 ^ _2852;
    assign _2859 = _2853 ? _2858 : _86;
    always @(posedge _387) begin
        if (_385)
            _2862 <= _2427;
        else
            _2862 <= _2859;
    end
    assign _86 = _2862;
    assign _2428 = _86 == _2427;
    assign _2851 = ~ _2428;
    assign _88 = host_vlog_pop;
    assign _2852 = _88 & _2851;
    assign _2868 = _2852 ? _2867 : _2865;
    assign _89 = _2868;
    always @(posedge _387) begin
        if (_385)
            _2865 <= _658;
        else
            _2865 <= _89;
    end
    always @* begin
        case (_2865)
        0:
            _2917 <= _2874;
        1:
            _2917 <= _2880;
        2:
            _2917 <= _2886;
        3:
            _2917 <= _2892;
        4:
            _2917 <= _2898;
        5:
            _2917 <= _2904;
        6:
            _2917 <= _2910;
        default:
            _2917 <= _2916;
        endcase
    end
    assign _3124 = 5'b11111;
    assign _3125 = _2924 == _3124;
    assign _3126 = _2921 & _3125;
    always @(posedge _387) begin
        if (_385)
            _3127 <= _421;
        else
            if (_3126)
                _3127 <= _260;
    end
    assign _3118 = 5'b11110;
    assign _3119 = _2924 == _3118;
    assign _3120 = _2921 & _3119;
    always @(posedge _387) begin
        if (_385)
            _3121 <= _421;
        else
            if (_3120)
                _3121 <= _260;
    end
    assign _3112 = 5'b11101;
    assign _3113 = _2924 == _3112;
    assign _3114 = _2921 & _3113;
    always @(posedge _387) begin
        if (_385)
            _3115 <= _421;
        else
            if (_3114)
                _3115 <= _260;
    end
    assign _3106 = 5'b11100;
    assign _3107 = _2924 == _3106;
    assign _3108 = _2921 & _3107;
    always @(posedge _387) begin
        if (_385)
            _3109 <= _421;
        else
            if (_3108)
                _3109 <= _260;
    end
    assign _3100 = 5'b11011;
    assign _3101 = _2924 == _3100;
    assign _3102 = _2921 & _3101;
    always @(posedge _387) begin
        if (_385)
            _3103 <= _421;
        else
            if (_3102)
                _3103 <= _260;
    end
    assign _3094 = 5'b11010;
    assign _3095 = _2924 == _3094;
    assign _3096 = _2921 & _3095;
    always @(posedge _387) begin
        if (_385)
            _3097 <= _421;
        else
            if (_3096)
                _3097 <= _260;
    end
    assign _3088 = 5'b11001;
    assign _3089 = _2924 == _3088;
    assign _3090 = _2921 & _3089;
    always @(posedge _387) begin
        if (_385)
            _3091 <= _421;
        else
            if (_3090)
                _3091 <= _260;
    end
    assign _3082 = 5'b11000;
    assign _3083 = _2924 == _3082;
    assign _3084 = _2921 & _3083;
    always @(posedge _387) begin
        if (_385)
            _3085 <= _421;
        else
            if (_3084)
                _3085 <= _260;
    end
    assign _3076 = 5'b10111;
    assign _3077 = _2924 == _3076;
    assign _3078 = _2921 & _3077;
    always @(posedge _387) begin
        if (_385)
            _3079 <= _421;
        else
            if (_3078)
                _3079 <= _260;
    end
    assign _3070 = 5'b10110;
    assign _3071 = _2924 == _3070;
    assign _3072 = _2921 & _3071;
    always @(posedge _387) begin
        if (_385)
            _3073 <= _421;
        else
            if (_3072)
                _3073 <= _260;
    end
    assign _3064 = 5'b10101;
    assign _3065 = _2924 == _3064;
    assign _3066 = _2921 & _3065;
    always @(posedge _387) begin
        if (_385)
            _3067 <= _421;
        else
            if (_3066)
                _3067 <= _260;
    end
    assign _3058 = 5'b10100;
    assign _3059 = _2924 == _3058;
    assign _3060 = _2921 & _3059;
    always @(posedge _387) begin
        if (_385)
            _3061 <= _421;
        else
            if (_3060)
                _3061 <= _260;
    end
    assign _3052 = 5'b10011;
    assign _3053 = _2924 == _3052;
    assign _3054 = _2921 & _3053;
    always @(posedge _387) begin
        if (_385)
            _3055 <= _421;
        else
            if (_3054)
                _3055 <= _260;
    end
    assign _3046 = 5'b10010;
    assign _3047 = _2924 == _3046;
    assign _3048 = _2921 & _3047;
    always @(posedge _387) begin
        if (_385)
            _3049 <= _421;
        else
            if (_3048)
                _3049 <= _260;
    end
    assign _3040 = 5'b10001;
    assign _3041 = _2924 == _3040;
    assign _3042 = _2921 & _3041;
    always @(posedge _387) begin
        if (_385)
            _3043 <= _421;
        else
            if (_3042)
                _3043 <= _260;
    end
    assign _3034 = 5'b10000;
    assign _3035 = _2924 == _3034;
    assign _3036 = _2921 & _3035;
    always @(posedge _387) begin
        if (_385)
            _3037 <= _421;
        else
            if (_3036)
                _3037 <= _260;
    end
    assign _3028 = 5'b01111;
    assign _3029 = _2924 == _3028;
    assign _3030 = _2921 & _3029;
    always @(posedge _387) begin
        if (_385)
            _3031 <= _421;
        else
            if (_3030)
                _3031 <= _260;
    end
    assign _3022 = 5'b01110;
    assign _3023 = _2924 == _3022;
    assign _3024 = _2921 & _3023;
    always @(posedge _387) begin
        if (_385)
            _3025 <= _421;
        else
            if (_3024)
                _3025 <= _260;
    end
    assign _3016 = 5'b01101;
    assign _3017 = _2924 == _3016;
    assign _3018 = _2921 & _3017;
    always @(posedge _387) begin
        if (_385)
            _3019 <= _421;
        else
            if (_3018)
                _3019 <= _260;
    end
    assign _3010 = 5'b01100;
    assign _3011 = _2924 == _3010;
    assign _3012 = _2921 & _3011;
    always @(posedge _387) begin
        if (_385)
            _3013 <= _421;
        else
            if (_3012)
                _3013 <= _260;
    end
    assign _3004 = 5'b01011;
    assign _3005 = _2924 == _3004;
    assign _3006 = _2921 & _3005;
    always @(posedge _387) begin
        if (_385)
            _3007 <= _421;
        else
            if (_3006)
                _3007 <= _260;
    end
    assign _2998 = 5'b01010;
    assign _2999 = _2924 == _2998;
    assign _3000 = _2921 & _2999;
    always @(posedge _387) begin
        if (_385)
            _3001 <= _421;
        else
            if (_3000)
                _3001 <= _260;
    end
    assign _2992 = 5'b01001;
    assign _2993 = _2924 == _2992;
    assign _2994 = _2921 & _2993;
    always @(posedge _387) begin
        if (_385)
            _2995 <= _421;
        else
            if (_2994)
                _2995 <= _260;
    end
    assign _2986 = 5'b01000;
    assign _2987 = _2924 == _2986;
    assign _2988 = _2921 & _2987;
    always @(posedge _387) begin
        if (_385)
            _2989 <= _421;
        else
            if (_2988)
                _2989 <= _260;
    end
    assign _2980 = 5'b00111;
    assign _2981 = _2924 == _2980;
    assign _2982 = _2921 & _2981;
    always @(posedge _387) begin
        if (_385)
            _2983 <= _421;
        else
            if (_2982)
                _2983 <= _260;
    end
    assign _2974 = 5'b00110;
    assign _2975 = _2924 == _2974;
    assign _2976 = _2921 & _2975;
    always @(posedge _387) begin
        if (_385)
            _2977 <= _421;
        else
            if (_2976)
                _2977 <= _260;
    end
    assign _2968 = 5'b00101;
    assign _2969 = _2924 == _2968;
    assign _2970 = _2921 & _2969;
    always @(posedge _387) begin
        if (_385)
            _2971 <= _421;
        else
            if (_2970)
                _2971 <= _260;
    end
    assign _2962 = 5'b00100;
    assign _2963 = _2924 == _2962;
    assign _2964 = _2921 & _2963;
    always @(posedge _387) begin
        if (_385)
            _2965 <= _421;
        else
            if (_2964)
                _2965 <= _260;
    end
    assign _2956 = 5'b00011;
    assign _2957 = _2924 == _2956;
    assign _2958 = _2921 & _2957;
    always @(posedge _387) begin
        if (_385)
            _2959 <= _421;
        else
            if (_2958)
                _2959 <= _260;
    end
    assign _2950 = 5'b00010;
    assign _2951 = _2924 == _2950;
    assign _2952 = _2921 & _2951;
    always @(posedge _387) begin
        if (_385)
            _2953 <= _421;
        else
            if (_2952)
                _2953 <= _260;
    end
    assign _2945 = _2924 == _2417;
    assign _2946 = _2921 & _2945;
    always @(posedge _387) begin
        if (_385)
            _2947 <= _421;
        else
            if (_2946)
                _2947 <= _260;
    end
    assign _2926 = _2924 + _2417;
    assign _2927 = _2921 ? _2926 : _2924;
    assign _92 = _2927;
    always @(posedge _387) begin
        if (_385)
            _2924 <= _2415;
        else
            _2924 <= _92;
    end
    assign _2939 = _2924 == _2415;
    assign _2940 = _2921 & _2939;
    always @(posedge _387) begin
        if (_385)
            _2941 <= _421;
        else
            if (_2940)
                _2941 <= _260;
    end
    assign _2934 = _2932 + _2417;
    assign _2935 = _2929 ? _2934 : _2932;
    assign _93 = _2935;
    always @(posedge _387) begin
        if (_385)
            _2932 <= _2415;
        else
            _2932 <= _93;
    end
    always @* begin
        case (_2932)
        0:
            _3128 <= _2941;
        1:
            _3128 <= _2947;
        2:
            _3128 <= _2953;
        3:
            _3128 <= _2959;
        4:
            _3128 <= _2965;
        5:
            _3128 <= _2971;
        6:
            _3128 <= _2977;
        7:
            _3128 <= _2983;
        8:
            _3128 <= _2989;
        9:
            _3128 <= _2995;
        10:
            _3128 <= _3001;
        11:
            _3128 <= _3007;
        12:
            _3128 <= _3013;
        13:
            _3128 <= _3019;
        14:
            _3128 <= _3025;
        15:
            _3128 <= _3031;
        16:
            _3128 <= _3037;
        17:
            _3128 <= _3043;
        18:
            _3128 <= _3049;
        19:
            _3128 <= _3055;
        20:
            _3128 <= _3061;
        21:
            _3128 <= _3067;
        22:
            _3128 <= _3073;
        23:
            _3128 <= _3079;
        24:
            _3128 <= _3085;
        25:
            _3128 <= _3091;
        26:
            _3128 <= _3097;
        27:
            _3128 <= _3103;
        28:
            _3128 <= _3109;
        29:
            _3128 <= _3115;
        30:
            _3128 <= _3121;
        default:
            _3128 <= _3127;
        endcase
    end
    assign _3129 = 32'b00000000000000000000000000000001;
    assign _3130 = ts_reg + _3129;
    assign _97 = _3130;
    always @(posedge _387) begin
        if (_385)
            ts_reg <= _2532;
        else
            ts_reg <= _97;
    end
    assign _3132 = 2'b00;
    assign _2841 = { _2392,
                     f_unexp_now };
    assign _2843 = f_amb_now ? _3132 : _2841;
    always @(posedge _387) begin
        if (_385)
            _3133 <= _3132;
        else
            _3133 <= _2843;
    end
    always @(posedge _387) begin
        if (_385)
            _3136 <= _2175;
        else
            _3136 <= f_viol_now;
    end
    always @(posedge _387) begin
        if (_385)
            _3139 <= _3132;
        else
            _3139 <= f_winner;
    end
    always @(posedge _387) begin
        if (_385)
            _3142 <= _2175;
        else
            _3142 <= _2039;
    end
    assign _3143 = _1589[60:60];
    assign _3144 = f_in_eval & _3143;
    assign _3145 = ~ _2192;
    assign _3286 = _110 & _3285;
    assign _3287 = ~ _3286;
    assign _3167 = _1589[23:16];
    assign _3165 = _1606[86:79];
    assign _3164 = _1600[86:79];
    assign _3163 = _1594[86:79];
    assign _3162 = _1236[86:79];
    always @* begin
        case (f_winner)
        0:
            _3166 <= _3162;
        1:
            _3166 <= _3163;
        2:
            _3166 <= _3164;
        default:
            _3166 <= _3165;
        endcase
    end
    assign _3168 = _1220 ? _3167 : _3166;
    assign _3169 = _3168 & _3159;
    assign _3160 = ~ _3159;
    assign _3161 = f_poe & _3160;
    assign _3170 = _3161 | _3169;
    assign _3204 = _3170 | _3203;
    assign _3205 = _3149 ? _3204 : f_poe;
    assign _3207 = _394 ? _421 : _3205;
    assign _3209 = _2270 ? _421 : _3207;
    assign _107 = _3209;
    always @(posedge _387) begin
        if (_385)
            f_poe <= _421;
        else
            f_poe <= _107;
    end
    assign _3288 = f_poe & _3287;
    assign _110 = host_open_drain;
    assign _5446 = ~ _110;
    assign _3283 = f_lane1_out & _3277;
    assign _3282 = ~ f_lane1_out;
    assign _3280 = ~ f_lane0_out;
    assign _3281 = _3280 & _3277;
    assign _3279 = f_lane0_out & _3277;
    assign _3278 = ~ f_lane0_out;
    assign _3277 = f_pout[0:0];
    assign _3276 = _404[2:0];
    always @* begin
        case (_3276)
        0:
            _3284 <= _3277;
        1:
            _3284 <= f_lane0_out;
        2:
            _3284 <= _3278;
        3:
            _3284 <= _3279;
        4:
            _3284 <= _3281;
        5:
            _3284 <= f_lane1_out;
        6:
            _3284 <= _3282;
        default:
            _3284 <= _3283;
        endcase
    end
    assign _3274 = f_lane1_out & _3268;
    assign _3273 = ~ f_lane1_out;
    assign _3271 = ~ f_lane0_out;
    assign _3272 = _3271 & _3268;
    assign _3270 = f_lane0_out & _3268;
    assign _3269 = ~ f_lane0_out;
    assign _3268 = f_pout[1:1];
    assign _3267 = _404[5:3];
    always @* begin
        case (_3267)
        0:
            _3275 <= _3268;
        1:
            _3275 <= f_lane0_out;
        2:
            _3275 <= _3269;
        3:
            _3275 <= _3270;
        4:
            _3275 <= _3272;
        5:
            _3275 <= f_lane1_out;
        6:
            _3275 <= _3273;
        default:
            _3275 <= _3274;
        endcase
    end
    assign _3265 = f_lane1_out & _3259;
    assign _3264 = ~ f_lane1_out;
    assign _3262 = ~ f_lane0_out;
    assign _3263 = _3262 & _3259;
    assign _3261 = f_lane0_out & _3259;
    assign _3260 = ~ f_lane0_out;
    assign _3259 = f_pout[2:2];
    assign _3258 = _404[8:6];
    always @* begin
        case (_3258)
        0:
            _3266 <= _3259;
        1:
            _3266 <= f_lane0_out;
        2:
            _3266 <= _3260;
        3:
            _3266 <= _3261;
        4:
            _3266 <= _3263;
        5:
            _3266 <= f_lane1_out;
        6:
            _3266 <= _3264;
        default:
            _3266 <= _3265;
        endcase
    end
    assign _3256 = f_lane1_out & _3250;
    assign _3255 = ~ f_lane1_out;
    assign _3253 = ~ f_lane0_out;
    assign _3254 = _3253 & _3250;
    assign _3252 = f_lane0_out & _3250;
    assign _3251 = ~ f_lane0_out;
    assign _3250 = f_pout[3:3];
    assign _3249 = _404[11:9];
    always @* begin
        case (_3249)
        0:
            _3257 <= _3250;
        1:
            _3257 <= f_lane0_out;
        2:
            _3257 <= _3251;
        3:
            _3257 <= _3252;
        4:
            _3257 <= _3254;
        5:
            _3257 <= f_lane1_out;
        6:
            _3257 <= _3255;
        default:
            _3257 <= _3256;
        endcase
    end
    assign _3247 = f_lane1_out & _3241;
    assign _3246 = ~ f_lane1_out;
    assign _3244 = ~ f_lane0_out;
    assign _3245 = _3244 & _3241;
    assign _3243 = f_lane0_out & _3241;
    assign _3242 = ~ f_lane0_out;
    assign _3241 = f_pout[4:4];
    assign _3240 = _404[14:12];
    always @* begin
        case (_3240)
        0:
            _3248 <= _3241;
        1:
            _3248 <= f_lane0_out;
        2:
            _3248 <= _3242;
        3:
            _3248 <= _3243;
        4:
            _3248 <= _3245;
        5:
            _3248 <= f_lane1_out;
        6:
            _3248 <= _3246;
        default:
            _3248 <= _3247;
        endcase
    end
    assign _3238 = f_lane1_out & _3232;
    assign _3237 = ~ f_lane1_out;
    assign _3235 = ~ f_lane0_out;
    assign _3236 = _3235 & _3232;
    assign _3234 = f_lane0_out & _3232;
    assign _3233 = ~ f_lane0_out;
    assign _3232 = f_pout[5:5];
    assign _3231 = _404[17:15];
    always @* begin
        case (_3231)
        0:
            _3239 <= _3232;
        1:
            _3239 <= f_lane0_out;
        2:
            _3239 <= _3233;
        3:
            _3239 <= _3234;
        4:
            _3239 <= _3236;
        5:
            _3239 <= f_lane1_out;
        6:
            _3239 <= _3237;
        default:
            _3239 <= _3238;
        endcase
    end
    assign _3229 = f_lane1_out & _3223;
    assign _3228 = ~ f_lane1_out;
    assign _3226 = ~ f_lane0_out;
    assign _3227 = _3226 & _3223;
    assign _3225 = f_lane0_out & _3223;
    assign _3224 = ~ f_lane0_out;
    assign _3223 = f_pout[6:6];
    assign _3222 = _404[20:18];
    always @* begin
        case (_3222)
        0:
            _3230 <= _3223;
        1:
            _3230 <= f_lane0_out;
        2:
            _3230 <= _3224;
        3:
            _3230 <= _3225;
        4:
            _3230 <= _3227;
        5:
            _3230 <= f_lane1_out;
        6:
            _3230 <= _3228;
        default:
            _3230 <= _3229;
        endcase
    end
    assign _3220 = f_lane1_out & _3214;
    assign _3219 = ~ f_lane1_out;
    assign _3217 = ~ f_lane0_out;
    assign _3218 = _3217 & _3214;
    assign _3216 = f_lane0_out & _3214;
    assign _3215 = ~ f_lane0_out;
    assign _5438 = { _5436,
                     _5435 };
    assign _5435 = _1516[0:0];
    assign _5436 = { _5435,
                     _5435 };
    assign _5437 = { _5436,
                     _5436 };
    assign _5439 = { _5437,
                     _5438 };
    assign _5440 = { _5439,
                     _5435 };
    assign _5441 = _5440 & _3203;
    assign _3201 = _3197 & _3195;
    assign _3200 = _3197 & _3193;
    assign _3199 = _3197 & _3190;
    assign _3197 = ~ _3184;
    assign _3198 = _3197 & _3187;
    assign _3195 = _3192 & _3189;
    assign _3196 = _3184 & _3195;
    assign _3192 = ~ _3185;
    assign _3193 = _3192 & _3186;
    assign _3194 = _3184 & _3193;
    assign _3189 = ~ _3186;
    assign _3190 = _3185 & _3189;
    assign _3191 = _3184 & _3190;
    assign _3186 = _3183[0:0];
    assign _3185 = _3183[1:1];
    assign _3187 = _3185 & _3186;
    assign _3184 = _3183[2:2];
    assign _3188 = _3184 & _3187;
    assign _3202 = { _3188,
                     _3191,
                     _3194,
                     _3196,
                     _3198,
                     _3199,
                     _3200,
                     _3201 };
    assign _3171 = ~ _1220;
    assign _3177 = _3171 & _3176;
    assign _3203 = _3177 ? _3202 : _421;
    assign _5433 = ~ _3203;
    assign _5429 = _1589[15:8];
    assign _5427 = _1606[78:71];
    assign _5426 = _1600[78:71];
    assign _5425 = _1594[78:71];
    assign _5424 = _1236[78:71];
    always @* begin
        case (f_winner)
        0:
            _5428 <= _5424;
        1:
            _5428 <= _5425;
        2:
            _5428 <= _5426;
        default:
            _5428 <= _5427;
        endcase
    end
    assign _5430 = _1220 ? _5429 : _5428;
    assign _5431 = _5430 & _3159;
    assign _3158 = _1589[7:0];
    assign _3156 = _1606[70:63];
    assign _3155 = _1600[70:63];
    assign _3154 = _1594[70:63];
    assign _3153 = _1236[70:63];
    always @* begin
        case (f_winner)
        0:
            _3157 <= _3153;
        1:
            _3157 <= _3154;
        2:
            _3157 <= _3155;
        default:
            _3157 <= _3156;
        endcase
    end
    assign _3159 = _1220 ? _3158 : _3157;
    assign _5422 = ~ _3159;
    assign _5423 = f_pout & _5422;
    assign _5432 = _5423 | _5431;
    assign _5434 = _5432 & _5433;
    assign _5442 = _5434 | _5441;
    assign _3147 = _1537 == _3132;
    assign _3148 = _3147 | _1539;
    assign _3149 = _2040 & _3148;
    assign _5443 = _3149 ? _5442 : f_pout;
    assign _2213 = { gnd,
                     _169 };
    assign _2214 = _2213 < _409;
    assign _2211 = { gnd,
                     _167 };
    assign _2212 = _2211 < _409;
    assign _2215 = _2212 & _2214;
    assign _112 = host_crc_expect;
    assign _5415 = 32'b11111111111111111111111111111111;
    assign _3403 = 32'b11101101101110001000001100100000;
    assign _3401 = _3395[31:1];
    assign _3402 = { _2175,
                     _3401 };
    assign _3404 = _3402 ^ _3403;
    assign _3398 = _3395[31:1];
    assign _3399 = { _2175,
                     _3398 };
    assign _3391 = _3385[31:1];
    assign _3392 = { _2175,
                     _3391 };
    assign _3394 = _3392 ^ _3403;
    assign _3388 = _3385[31:1];
    assign _3389 = { _2175,
                     _3388 };
    assign _3381 = _3375[31:1];
    assign _3382 = { _2175,
                     _3381 };
    assign _3384 = _3382 ^ _3403;
    assign _3378 = _3375[31:1];
    assign _3379 = { _2175,
                     _3378 };
    assign _3371 = _3365[31:1];
    assign _3372 = { _2175,
                     _3371 };
    assign _3374 = _3372 ^ _3403;
    assign _3368 = _3365[31:1];
    assign _3369 = { _2175,
                     _3368 };
    assign _3361 = _3355[31:1];
    assign _3362 = { _2175,
                     _3361 };
    assign _3364 = _3362 ^ _3403;
    assign _3358 = _3355[31:1];
    assign _3359 = { _2175,
                     _3358 };
    assign _3351 = _3345[31:1];
    assign _3352 = { _2175,
                     _3351 };
    assign _3354 = _3352 ^ _3403;
    assign _3348 = _3345[31:1];
    assign _3349 = { _2175,
                     _3348 };
    assign _3341 = _3335[31:1];
    assign _3342 = { _2175,
                     _3341 };
    assign _3344 = _3342 ^ _3403;
    assign _3338 = _3335[31:1];
    assign _3339 = { _2175,
                     _3338 };
    assign _3331 = _3325[31:1];
    assign _3332 = { _2175,
                     _3331 };
    assign _3334 = _3332 ^ _3403;
    assign _3328 = _3325[31:1];
    assign _3329 = { _2175,
                     _3328 };
    assign _3322 = _379[127:120];
    assign _3321 = _379[119:112];
    assign _3320 = _379[111:104];
    assign _3319 = _379[103:96];
    assign _3318 = _379[95:88];
    assign _3317 = _379[87:80];
    assign _3316 = _379[79:72];
    assign _3315 = _379[71:64];
    assign _3314 = _379[63:56];
    assign _3313 = _379[55:48];
    assign _3312 = _379[47:40];
    assign _3311 = _379[39:32];
    assign _3310 = _379[31:24];
    assign _3309 = _379[23:16];
    assign _3308 = _379[15:8];
    assign _3307 = _379[7:0];
    assign _3304 = 13'b0000000000001;
    assign _3305 = f_sw_cnt - _3304;
    assign _3306 = _3305[3:0];
    always @* begin
        case (_3306)
        0:
            _3323 <= _3307;
        1:
            _3323 <= _3308;
        2:
            _3323 <= _3309;
        3:
            _3323 <= _3310;
        4:
            _3323 <= _3311;
        5:
            _3323 <= _3312;
        6:
            _3323 <= _3313;
        7:
            _3323 <= _3314;
        8:
            _3323 <= _3315;
        9:
            _3323 <= _3316;
        10:
            _3323 <= _3317;
        11:
            _3323 <= _3318;
        12:
            _3323 <= _3319;
        13:
            _3323 <= _3320;
        14:
            _3323 <= _3321;
        default:
            _3323 <= _3322;
        endcase
    end
    assign _3303 = 24'b000000000000000000000000;
    assign _3324 = { _3303,
                     _3323 };
    assign _3301 = f_sw_cnt == _2459;
    assign _3302 = ~ _3301;
    assign _3406 = _3302 ? _3405 : _3296;
    assign _3296 = _3291 ? _5415 : _3294;
    assign _3407 = f_sweeping ? _3406 : _3296;
    assign _113 = _3407;
    always @(posedge _387) begin
        if (_385)
            _3294 <= _5415;
        else
            _3294 <= _113;
    end
    assign _3325 = _3294 ^ _3324;
    assign _3326 = _3325[0:0];
    assign _3335 = _3326 ? _3334 : _3329;
    assign _3336 = _3335[0:0];
    assign _3345 = _3336 ? _3344 : _3339;
    assign _3346 = _3345[0:0];
    assign _3355 = _3346 ? _3354 : _3349;
    assign _3356 = _3355[0:0];
    assign _3365 = _3356 ? _3364 : _3359;
    assign _3366 = _3365[0:0];
    assign _3375 = _3366 ? _3374 : _3369;
    assign _3376 = _3375[0:0];
    assign _3385 = _3376 ? _3384 : _3379;
    assign _3386 = _3385[0:0];
    assign _3395 = _3386 ? _3394 : _3389;
    assign _3396 = _3395[0:0];
    assign _3405 = _3396 ? _3404 : _3399;
    assign _5416 = _3405 ^ _5415;
    assign f_sw_match = _5416 == _112;
    assign _5418 = f_sw_last ? f_sw_match : _5414;
    assign _5420 = _5402 ? _2175 : _5418;
    assign _5409 = f_store_we | _115;
    assign _5410 = _5409 | f_spec_we;
    assign _5412 = _5410 ? _2175 : f_image_valid;
    assign _5414 = _3291 ? _2175 : _5412;
    assign f_sw_last = f_sw_cnt == _2229;
    assign _5405 = f_sw_last ? _2175 : _5398;
    assign _115 = host_crc_expect_we;
    assign _5399 = _401 | _378;
    assign _5400 = _5399 | _115;
    assign _5401 = _5400 | f_spec_we;
    assign _5402 = f_sweeping & _5401;
    assign _5407 = _5402 ? _2175 : _5405;
    assign _3290 = ~ f_sweeping;
    assign _5391 = _1220 ? _2489 : _1212;
    assign _5387 = _4055 ? _2488 : _1212;
    assign _2404 = 2'b11;
    assign _5378 = f_policy == _2404;
    assign _5380 = _5378 ? _3132 : _1212;
    assign _5377 = f_policy == _2489;
    assign _5382 = _5377 ? _2488 : _5380;
    assign _5376 = f_policy == _3132;
    assign _5384 = _5376 ? _3132 : _5382;
    assign _5385 = f_viol_now ? _5384 : _1212;
    assign _2034 = f_chgmask3 & f_multi_eff;
    assign _2036 = _2034 == _421;
    assign _2027 = _1984 == _2441;
    assign _2022 = 16'b0000000000000000;
    assign _2023 = _1984 == _2022;
    assign _2024 = _2023 & _2004;
    assign _2021 = _1920 == _1980;
    assign _2025 = _2021 | _2024;
    assign _2028 = _1919 ? _2027 : _2025;
    assign _2018 = _1526[3:0];
    assign _2020 = _2018 == _2427;
    assign _2029 = _2020 | _2028;
    assign _2016 = _1984 == _2441;
    assign _2012 = _1984 == _2022;
    assign _2013 = _2012 & _2004;
    assign _2010 = _1920 == _1980;
    assign _2014 = _2010 | _2013;
    assign _2017 = _1919 ? _2016 : _2014;
    assign _2008 = _1971 == _2441;
    always @(posedge _387) begin
        if (_385)
            _2002 <= _658;
        else
            _2002 <= _1963;
    end
    assign _2003 = { _2459,
                     _2002 };
    assign _2004 = _1917 < _2003;
    assign _1998 = _1971 == _2022;
    assign _2005 = _1998 & _2004;
    assign _1996 = _1920 == _1968;
    assign _2006 = _1996 | _2005;
    assign _2009 = _1919 ? _2008 : _2006;
    assign _1995 = _1606[104:103];
    always @* begin
        case (_1995)
        0:
            _2030 <= vdd;
        1:
            _2030 <= _2009;
        2:
            _2030 <= _2017;
        default:
            _2030 <= _2029;
        endcase
    end
    assign _1994 = ~ _1539;
    assign _2031 = _1994 | _2030;
    assign _1991 = _1606[62:62];
    assign _1989 = _1606[61:58];
    always @* begin
        case (_1989)
        0:
            _1990 <= vdd;
        1:
            _1990 <= _1513;
        2:
            _1990 <= _1517;
        3:
            _1990 <= _1521;
        4:
            _1990 <= _1523;
        5:
            _1990 <= _1062;
        6:
            _1990 <= _1527;
        7:
            _1990 <= _1530;
        8:
            _1990 <= _486;
        9:
            _1990 <= _973;
        10:
            _1990 <= _976;
        11:
            _1990 <= _979;
        12:
            _1990 <= _745;
        13:
            _1990 <= _963;
        14:
            _1990 <= _966;
        default:
            _1990 <= _969;
        endcase
    end
    assign _1992 = _1990 ^ _1991;
    assign _1984 = _1606[57:42];
    assign _1986 = _1984 == _2441;
    assign _1979 = 17'b00000000000000000;
    assign _1975 = _1921[57:42];
    assign _1976 = { gnd,
                     _1975 };
    assign _1977 = _1976 + _1964;
    always @(posedge _387) begin
        if (_385)
            _1980 <= _1979;
        else
            _1980 <= _1977;
    end
    assign _1981 = _1980 < _1920;
    assign _1982 = ~ _1981;
    assign _1971 = _1606[41:26];
    assign _1973 = _1971 == _2022;
    assign _1955 = _1925[0:0];
    assign _1957 = _1955 ? _1475 : _658;
    assign _1952 = _1925[1:1];
    assign _1954 = _1952 ? _1454 : _658;
    assign _1958 = _1954 < _1957;
    assign _1959 = _1958 ? _1957 : _1954;
    assign _1947 = _1925[2:2];
    assign _1949 = _1947 ? _1431 : _658;
    assign _1944 = _1925[3:3];
    assign _1946 = _1944 ? _1410 : _658;
    assign _1950 = _1946 < _1949;
    assign _1951 = _1950 ? _1949 : _1946;
    assign _1960 = _1951 < _1959;
    assign _1961 = _1960 ? _1959 : _1951;
    assign _1937 = _1925[4:4];
    assign _1939 = _1937 ? _1385 : _658;
    assign _1934 = _1925[5:5];
    assign _1936 = _1934 ? _1364 : _658;
    assign _1940 = _1936 < _1939;
    assign _1941 = _1940 ? _1939 : _1936;
    assign _1929 = _1925[6:6];
    assign _1931 = _1929 ? _1341 : _658;
    assign _1925 = _1921[23:16];
    assign _1926 = _1925[7:7];
    assign _1928 = _1926 ? _1320 : _658;
    assign _1932 = _1928 < _1931;
    assign _1933 = _1932 ? _1931 : _1928;
    assign _1942 = _1933 < _1941;
    assign _1943 = _1942 ? _1941 : _1933;
    assign _1962 = _1943 < _1961;
    assign _1963 = _1962 ? _1961 : _1943;
    assign _1924 = 14'b00000000000000;
    assign _1964 = { _1924,
                     _1963 };
    assign _1921 = _1295[511:400];
    assign _1922 = _1921[41:26];
    assign _1923 = { gnd,
                     _1922 };
    assign _1965 = _1923 + _1964;
    always @(posedge _387) begin
        if (_385)
            _1968 <= _1979;
        else
            _1968 <= _1965;
    end
    assign _1920 = { gnd,
                     _1917 };
    assign _1969 = _1920 < _1968;
    assign _1970 = ~ _1969;
    assign _1974 = _1970 | _1973;
    assign _1983 = _1974 & _1982;
    assign _1916 = _1606[25:24];
    always @* begin
        case (_1916)
        0:
            _1917 <= _1268;
        1:
            _1917 <= _1271;
        2:
            _1917 <= _1274;
        default:
            _1917 <= _1274;
        endcase
    end
    assign _1919 = _1917 == _2441;
    assign _1987 = _1919 ? _1986 : _1983;
    assign _1910 = f_changed_all & f_chgmask3;
    assign _1912 = _1910 == _421;
    assign _1913 = ~ _1912;
    assign _1909 = f_chgmask3 == _421;
    assign _1914 = _1909 | _1913;
    assign _1903 = _1606[7:0];
    assign _1901 = _1606[15:8];
    assign _1902 = _1240 ^ _1901;
    assign _1904 = _1902 & _1903;
    assign _1906 = _1904 == _421;
    assign _1907 = f_valid3 & _1906;
    assign _1915 = _1907 & _1914;
    assign _1988 = _1915 & _1987;
    assign _1993 = _1988 & _1992;
    assign _2032 = _1993 & _2031;
    assign _2033 = f_in_eval & _2032;
    assign _2037 = _2033 & _2036;
    assign f_fire3 = _2037 & _1621;
    assign _1585 = f_chgmask0 & f_multi_eff;
    assign _1587 = _1585 == _421;
    assign _1573 = _1503 == _2441;
    assign _1569 = _1503 == _2022;
    assign _1570 = _1569 & _1550;
    assign _1567 = _1278 == _1499;
    assign _1571 = _1567 | _1570;
    assign _1574 = _1277 ? _1573 : _1571;
    assign _1564 = _1526[3:0];
    assign _1566 = _1564 == _2427;
    assign _1575 = _1566 | _1574;
    assign _1562 = _1503 == _2441;
    assign _1558 = _1503 == _2022;
    assign _1559 = _1558 & _1550;
    assign _1556 = _1278 == _1499;
    assign _1560 = _1556 | _1559;
    assign _1563 = _1277 ? _1562 : _1560;
    assign _1554 = _1490 == _2441;
    always @(posedge _387) begin
        if (_385)
            _1548 <= _658;
        else
            _1548 <= _1482;
    end
    assign _1549 = { _2459,
                     _1548 };
    assign _1550 = _1275 < _1549;
    assign _1544 = _1490 == _2022;
    assign _1551 = _1544 & _1550;
    assign _1542 = _1278 == _1487;
    assign _1552 = _1542 | _1551;
    assign _1555 = _1277 ? _1554 : _1552;
    assign _1541 = _1236[104:103];
    always @* begin
        case (_1541)
        0:
            _1576 <= vdd;
        1:
            _1576 <= _1555;
        2:
            _1576 <= _1563;
        default:
            _1576 <= _1575;
        endcase
    end
    assign _1540 = ~ _1539;
    assign _1577 = _1540 | _1576;
    assign _1532 = _1236[62:62];
    assign _1508 = _1236[61:58];
    always @* begin
        case (_1508)
        0:
            _1531 <= vdd;
        1:
            _1531 <= _1513;
        2:
            _1531 <= _1517;
        3:
            _1531 <= _1521;
        4:
            _1531 <= _1523;
        5:
            _1531 <= _1062;
        6:
            _1531 <= _1527;
        7:
            _1531 <= _1530;
        8:
            _1531 <= _486;
        9:
            _1531 <= _973;
        10:
            _1531 <= _976;
        11:
            _1531 <= _979;
        12:
            _1531 <= _745;
        13:
            _1531 <= _963;
        14:
            _1531 <= _966;
        default:
            _1531 <= _969;
        endcase
    end
    assign _1533 = _1531 ^ _1532;
    assign _1503 = _1236[57:42];
    assign _1505 = _1503 == _2441;
    assign _1494 = _1296[57:42];
    assign _1495 = { gnd,
                     _1494 };
    assign _1496 = _1495 + _1483;
    always @(posedge _387) begin
        if (_385)
            _1499 <= _1979;
        else
            _1499 <= _1496;
    end
    assign _1500 = _1499 < _1278;
    assign _1501 = ~ _1500;
    assign _1490 = _1236[41:26];
    assign _1492 = _1490 == _2022;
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
    assign _1483 = { _1924,
                     _1482 };
    assign _1296 = _1295[175:64];
    assign _1297 = _1296[41:26];
    assign _1298 = { gnd,
                     _1297 };
    assign _1484 = _1298 + _1483;
    always @(posedge _387) begin
        if (_385)
            _1487 <= _1979;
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
    assign _1277 = _1275 == _2441;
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
    assign _5361 = f_beat + _699;
    assign _5357 = _4055 ? _658 : f_beat;
    assign _5352 = f_policy == _2489;
    assign _5354 = _5352 ? _658 : f_beat;
    assign _2395 = f_changed_all & f_watch;
    assign _2397 = _2395 == _421;
    assign _2398 = ~ _2397;
    assign _2393 = ~ _2039;
    assign _2394 = f_in_eval & _2393;
    assign f_unexp_now = _2394 & _2398;
    assign _3411 = ~ f_amb_now;
    assign _3412 = _2392 & _3411;
    assign _3414 = _3412 ? _2177 : _3410;
    assign _3415 = _2039 ? _3410 : _3414;
    assign _3410 = _2040 ? _2175 : _2390;
    assign _3408 = _1212 == _2489;
    assign _3416 = _3408 ? _3415 : _3410;
    assign _116 = _3416;
    always @(posedge _387) begin
        if (_385)
            _2390 <= _2175;
        else
            _2390 <= _116;
    end
    assign _2391 = ~ _2390;
    assign _5343 = 16'b0000000000000001;
    assign _5344 = _1268 + _5343;
    assign _5340 = _1268 == _2441;
    assign _5341 = ~ _5340;
    assign _5342 = _5301 & _5341;
    assign _5345 = _5342 ? _5344 : _1268;
    assign _5285 = _1589[26:24];
    assign _5283 = _1606[93:91];
    assign _5282 = _1600[93:91];
    assign _5281 = _1594[93:91];
    assign _5280 = _1236[93:91];
    assign _1895 = f_chgmask2 & f_multi_eff;
    assign _1897 = _1895 == _421;
    assign _1888 = _1845 == _2441;
    assign _1884 = _1845 == _2022;
    assign _1885 = _1884 & _1865;
    assign _1882 = _1781 == _1841;
    assign _1886 = _1882 | _1885;
    assign _1889 = _1780 ? _1888 : _1886;
    assign _1879 = _1526[3:0];
    assign _1881 = _1879 == _2427;
    assign _1890 = _1881 | _1889;
    assign _1877 = _1845 == _2441;
    assign _1873 = _1845 == _2022;
    assign _1874 = _1873 & _1865;
    assign _1871 = _1781 == _1841;
    assign _1875 = _1871 | _1874;
    assign _1878 = _1780 ? _1877 : _1875;
    assign _1869 = _1832 == _2441;
    always @(posedge _387) begin
        if (_385)
            _1863 <= _658;
        else
            _1863 <= _1824;
    end
    assign _1864 = { _2459,
                     _1863 };
    assign _1865 = _1778 < _1864;
    assign _1859 = _1832 == _2022;
    assign _1866 = _1859 & _1865;
    assign _1857 = _1781 == _1829;
    assign _1867 = _1857 | _1866;
    assign _1870 = _1780 ? _1869 : _1867;
    assign _1856 = _1600[104:103];
    always @* begin
        case (_1856)
        0:
            _1891 <= vdd;
        1:
            _1891 <= _1870;
        2:
            _1891 <= _1878;
        default:
            _1891 <= _1890;
        endcase
    end
    assign _1855 = ~ _1539;
    assign _1892 = _1855 | _1891;
    assign _1852 = _1600[62:62];
    assign _1850 = _1600[61:58];
    always @* begin
        case (_1850)
        0:
            _1851 <= vdd;
        1:
            _1851 <= _1513;
        2:
            _1851 <= _1517;
        3:
            _1851 <= _1521;
        4:
            _1851 <= _1523;
        5:
            _1851 <= _1062;
        6:
            _1851 <= _1527;
        7:
            _1851 <= _1530;
        8:
            _1851 <= _486;
        9:
            _1851 <= _973;
        10:
            _1851 <= _976;
        11:
            _1851 <= _979;
        12:
            _1851 <= _745;
        13:
            _1851 <= _963;
        14:
            _1851 <= _966;
        default:
            _1851 <= _969;
        endcase
    end
    assign _1853 = _1851 ^ _1852;
    assign _1845 = _1600[57:42];
    assign _1847 = _1845 == _2441;
    assign _1836 = _1782[57:42];
    assign _1837 = { gnd,
                     _1836 };
    assign _1838 = _1837 + _1825;
    always @(posedge _387) begin
        if (_385)
            _1841 <= _1979;
        else
            _1841 <= _1838;
    end
    assign _1842 = _1841 < _1781;
    assign _1843 = ~ _1842;
    assign _1832 = _1600[41:26];
    assign _1834 = _1832 == _2022;
    assign _1816 = _1786[0:0];
    assign _1818 = _1816 ? _1475 : _658;
    assign _1813 = _1786[1:1];
    assign _1815 = _1813 ? _1454 : _658;
    assign _1819 = _1815 < _1818;
    assign _1820 = _1819 ? _1818 : _1815;
    assign _1808 = _1786[2:2];
    assign _1810 = _1808 ? _1431 : _658;
    assign _1805 = _1786[3:3];
    assign _1807 = _1805 ? _1410 : _658;
    assign _1811 = _1807 < _1810;
    assign _1812 = _1811 ? _1810 : _1807;
    assign _1821 = _1812 < _1820;
    assign _1822 = _1821 ? _1820 : _1812;
    assign _1798 = _1786[4:4];
    assign _1800 = _1798 ? _1385 : _658;
    assign _1795 = _1786[5:5];
    assign _1797 = _1795 ? _1364 : _658;
    assign _1801 = _1797 < _1800;
    assign _1802 = _1801 ? _1800 : _1797;
    assign _1790 = _1786[6:6];
    assign _1792 = _1790 ? _1341 : _658;
    assign _1786 = _1782[23:16];
    assign _1787 = _1786[7:7];
    assign _1789 = _1787 ? _1320 : _658;
    assign _1793 = _1789 < _1792;
    assign _1794 = _1793 ? _1792 : _1789;
    assign _1803 = _1794 < _1802;
    assign _1804 = _1803 ? _1802 : _1794;
    assign _1823 = _1804 < _1822;
    assign _1824 = _1823 ? _1822 : _1804;
    assign _1825 = { _1924,
                     _1824 };
    assign _1782 = _1295[399:288];
    assign _1783 = _1782[41:26];
    assign _1784 = { gnd,
                     _1783 };
    assign _1826 = _1784 + _1825;
    always @(posedge _387) begin
        if (_385)
            _1829 <= _1979;
        else
            _1829 <= _1826;
    end
    assign _1781 = { gnd,
                     _1778 };
    assign _1830 = _1781 < _1829;
    assign _1831 = ~ _1830;
    assign _1835 = _1831 | _1834;
    assign _1844 = _1835 & _1843;
    assign _1777 = _1600[25:24];
    always @* begin
        case (_1777)
        0:
            _1778 <= _1268;
        1:
            _1778 <= _1271;
        2:
            _1778 <= _1274;
        default:
            _1778 <= _1274;
        endcase
    end
    assign _1780 = _1778 == _2441;
    assign _1848 = _1780 ? _1847 : _1844;
    assign _1771 = f_changed_all & f_chgmask2;
    assign _1773 = _1771 == _421;
    assign _1774 = ~ _1773;
    assign _1770 = f_chgmask2 == _421;
    assign _1775 = _1770 | _1774;
    assign _1764 = _1600[7:0];
    assign _1762 = _1600[15:8];
    assign _1763 = _1240 ^ _1762;
    assign _1765 = _1763 & _1764;
    assign _1767 = _1765 == _421;
    assign _1768 = f_valid2 & _1767;
    assign _1776 = _1768 & _1775;
    assign _1849 = _1776 & _1848;
    assign _1854 = _1849 & _1853;
    assign _1893 = _1854 & _1892;
    assign _1894 = f_in_eval & _1893;
    assign _1898 = _1894 & _1897;
    assign f_fire2 = _1898 & _1621;
    assign _2043 = f_fire2 ? _2489 : _2404;
    assign _1620 = f_policy == _2488;
    assign f_chgmask3 = _1606[23:16];
    assign f_valid3 = _1606[111:111];
    assign _1610 = f_valid3 ? f_chgmask3 : _421;
    assign f_chgmask2 = _1600[23:16];
    assign f_valid2 = _1600[111:111];
    assign _1604 = f_valid2 ? f_chgmask2 : _421;
    assign _1598 = f_valid1 ? f_chgmask1 : _421;
    assign f_chgmask0 = _1236[23:16];
    assign _1592 = f_valid0 ? f_chgmask0 : _421;
    assign f_watch = _1589[57:50];
    assign _1593 = f_watch | _1592;
    assign _1599 = _1593 | _1598;
    assign _1605 = _1599 | _1604;
    assign f_relevant = _1605 | _1610;
    assign _1612 = f_multi_eff & f_relevant;
    assign _1614 = _1612 == _421;
    assign _1615 = ~ _1614;
    assign f_amb_now = f_in_eval & _1615;
    assign _1617 = ~ f_amb_now;
    assign _1621 = _1617 | _1620;
    assign _1583 = _1253 & f_chg_now;
    assign _3421 = _1253 & f_chg_now;
    assign _3422 = _1582 | _3421;
    assign _3418 = _1212 == _2489;
    assign _3420 = _3418 ? _421 : _1582;
    assign _3417 = _1212 == _2488;
    assign _3423 = _3417 ? _3422 : _3420;
    assign _3425 = _2270 ? _421 : _3423;
    assign _117 = _3425;
    always @(posedge _387) begin
        if (_385)
            _1582 <= _421;
        else
            _1582 <= _117;
    end
    assign f_multi_eff = _1582 | _1583;
    assign _1756 = f_chgmask1 & f_multi_eff;
    assign _1758 = _1756 == _421;
    assign _1749 = _1706 == _2441;
    assign _1745 = _1706 == _2022;
    assign _1746 = _1745 & _1726;
    assign _1743 = _1642 == _1702;
    assign _1747 = _1743 | _1746;
    assign _1750 = _1641 ? _1749 : _1747;
    assign _1740 = _1526[3:0];
    assign _1742 = _1740 == _2427;
    assign _1751 = _1742 | _1750;
    assign _1738 = _1706 == _2441;
    assign _1734 = _1706 == _2022;
    assign _1735 = _1734 & _1726;
    assign _1732 = _1642 == _1702;
    assign _1736 = _1732 | _1735;
    assign _1739 = _1641 ? _1738 : _1736;
    assign _1730 = _1693 == _2441;
    always @(posedge _387) begin
        if (_385)
            _1724 <= _658;
        else
            _1724 <= _1685;
    end
    assign _1725 = { _2459,
                     _1724 };
    assign _1726 = _1639 < _1725;
    assign _1720 = _1693 == _2022;
    assign _1727 = _1720 & _1726;
    assign _1718 = _1642 == _1690;
    assign _1728 = _1718 | _1727;
    assign _1731 = _1641 ? _1730 : _1728;
    assign _1717 = _1594[104:103];
    always @* begin
        case (_1717)
        0:
            _1752 <= vdd;
        1:
            _1752 <= _1731;
        2:
            _1752 <= _1739;
        default:
            _1752 <= _1751;
        endcase
    end
    assign _119 = host_role;
    assign _3426 = _2270 ? _119 : _1537;
    assign _120 = _3426;
    always @(posedge _387) begin
        if (_385)
            _1537 <= _3132;
        else
            _1537 <= _120;
    end
    assign _1539 = _1537 == _2489;
    assign _1716 = ~ _1539;
    assign _1753 = _1716 | _1752;
    assign _1713 = _1594[62:62];
    assign _3430 = _953 ? _2177 : _3428;
    assign _3428 = _911 ? _2177 : _969;
    assign _3431 = _896 ? _3430 : _3428;
    assign _3433 = _710 ? _2175 : _3431;
    assign _3435 = _708 ? _2175 : _3433;
    assign _121 = _3435;
    always @(posedge _387) begin
        if (_385)
            _969 <= _2175;
        else
            _969 <= _121;
    end
    assign _3442 = _3441 ^ _126;
    assign _3443 = _3442 & _124;
    assign _3445 = _3443 == _2022;
    assign _3436 = ~ _278;
    assign _3446 = _3436 & _3445;
    assign _3448 = _3446 ? _2177 : _966;
    assign _3449 = _1095 ? _3448 : _966;
    assign _3450 = _953 ? _966 : _3449;
    assign _3451 = _896 ? _3450 : _966;
    assign _3453 = _710 ? _2175 : _3451;
    assign _3455 = _708 ? _2175 : _3453;
    assign _122 = _3455;
    always @(posedge _387) begin
        if (_385)
            _966 <= _2175;
        else
            _966 <= _122;
    end
    assign _124 = host_lane1_sync_mask;
    assign _126 = host_lane1_sync;
    assign _3493 = g_crc[31:16];
    assign _3494 = _3493 ^ _126;
    assign _3495 = _3494 & _124;
    assign _3497 = _3495 == _2022;
    assign _3468 = _944 == _3467;
    assign _3469 = ~ _3468;
    assign _3471 = _3462 ? _3470 : g_crc_bad;
    assign _3472 = _1095 ? _3471 : g_crc_bad;
    assign _3473 = _953 ? g_crc_bad : _3472;
    assign _3474 = _896 ? _3473 : g_crc_bad;
    assign _3476 = _710 ? _2175 : _3474;
    assign _127 = _3476;
    always @(posedge _387) begin
        if (_385)
            g_crc_bad <= _2175;
        else
            g_crc_bad <= _127;
    end
    assign _3470 = g_crc_bad | _3469;
    assign _3487 = ~ _3470;
    assign _3485 = 6'b000001;
    assign _3486 = g_left == _3485;
    assign _3488 = _3486 ? _3487 : _963;
    assign _3489 = _3462 ? _3488 : _963;
    assign _3490 = _1095 ? _3489 : _963;
    assign _3491 = _953 ? _963 : _3490;
    assign _3492 = _896 ? _3491 : _963;
    assign _3480 = ~ _708;
    assign _3478 = ~ _710;
    assign _3477 = _1125 & _278;
    assign _3479 = _3477 & _3478;
    assign _3481 = _3479 & _3480;
    assign _128 = _3481;
    always @(posedge _387) begin
        if (_385)
            g_resid_chk <= _2175;
        else
            g_resid_chk <= _128;
    end
    assign _3498 = g_resid_chk ? _3497 : _3492;
    assign _3500 = _710 ? _2175 : _3498;
    assign _3502 = _708 ? _2175 : _3500;
    assign _129 = _3502;
    always @(posedge _387) begin
        if (_385)
            _963 <= _2175;
        else
            _963 <= _129;
    end
    assign _3506 = _698 ? _2177 : _3504;
    assign _3504 = _656 ? _2177 : _979;
    assign _3507 = _641 ? _3506 : _3504;
    assign _3509 = _448 ? _2175 : _3507;
    assign _3511 = _446 ? _2175 : _3509;
    assign _130 = _3511;
    always @(posedge _387) begin
        if (_385)
            _979 <= _2175;
        else
            _979 <= _130;
    end
    assign _3518 = _3517 ^ _135;
    assign _3519 = _3518 & _133;
    assign _3521 = _3519 == _2022;
    assign _3512 = ~ _334;
    assign _3522 = _3512 & _3521;
    assign _3524 = _3522 ? _2177 : _976;
    assign _3525 = _982 ? _3524 : _976;
    assign _3526 = _698 ? _976 : _3525;
    assign _3527 = _641 ? _3526 : _976;
    assign _3529 = _448 ? _2175 : _3527;
    assign _3531 = _446 ? _2175 : _3529;
    assign _131 = _3531;
    always @(posedge _387) begin
        if (_385)
            _976 <= _2175;
        else
            _976 <= _131;
    end
    assign _133 = host_lane0_sync_mask;
    assign _135 = host_lane0_sync;
    assign _3569 = g_crc_0[31:16];
    assign _3570 = _3569 ^ _135;
    assign _3571 = _3570 & _133;
    assign _3573 = _3571 == _2022;
    assign _3544 = _689 == _3543;
    assign _3545 = ~ _3544;
    assign _3547 = _3538 ? _3546 : g_crc_bad_0;
    assign _3548 = _982 ? _3547 : g_crc_bad_0;
    assign _3549 = _698 ? g_crc_bad_0 : _3548;
    assign _3550 = _641 ? _3549 : g_crc_bad_0;
    assign _3552 = _448 ? _2175 : _3550;
    assign _136 = _3552;
    always @(posedge _387) begin
        if (_385)
            g_crc_bad_0 <= _2175;
        else
            g_crc_bad_0 <= _136;
    end
    assign _3546 = g_crc_bad_0 | _3545;
    assign _3563 = ~ _3546;
    assign _3562 = g_left_0 == _3485;
    assign _3564 = _3562 ? _3563 : _973;
    assign _3565 = _3538 ? _3564 : _973;
    assign _3566 = _982 ? _3565 : _973;
    assign _3567 = _698 ? _973 : _3566;
    assign _3568 = _641 ? _3567 : _973;
    assign _3556 = ~ _446;
    assign _3554 = ~ _448;
    assign _3553 = _1012 & _334;
    assign _3555 = _3553 & _3554;
    assign _3557 = _3555 & _3556;
    assign _137 = _3557;
    always @(posedge _387) begin
        if (_385)
            g_resid_chk_0 <= _2175;
        else
            g_resid_chk_0 <= _137;
    end
    assign _3574 = g_resid_chk_0 ? _3573 : _3568;
    assign _3576 = _448 ? _2175 : _3574;
    assign _3578 = _446 ? _2175 : _3576;
    assign _138 = _3578;
    always @(posedge _387) begin
        if (_385)
            _973 <= _2175;
        else
            _973 <= _138;
    end
    assign _140 = host_match_addr;
    assign _1529 = _140[6:0];
    assign _1528 = _1520[7:1];
    assign _1530 = _1528 == _1529;
    assign _1525 = 16'b1010110011100001;
    assign _3583 = _1526[10:10];
    assign _3582 = _1526[12:12];
    assign _3584 = _3582 ^ _3583;
    assign _3581 = _1526[13:13];
    assign _3585 = _3581 ^ _3584;
    assign _3580 = _1526[15:15];
    assign _3586 = _3580 ^ _3585;
    assign _3579 = _1526[14:0];
    assign _3587 = { _3579,
                     _3586 };
    assign _141 = _3587;
    always @(posedge _387) begin
        if (_385)
            _1526 <= _1525;
        else
            _1526 <= _141;
    end
    assign _1527 = _1526[0:0];
    assign _1061 = 6'b100000;
    assign _3604 = 6'b000000;
    assign _3600 = _145 + _3485;
    assign _3598 = _145 - _3485;
    assign _3601 = _2921 ? _3600 : _3598;
    assign _2919 = _145 == _3604;
    assign _2928 = ~ _2919;
    assign _143 = host_rx_pop;
    assign _2929 = _143 & _2928;
    assign _2920 = ~ _1062;
    assign _3594 = ~ _3593;
    assign _3590 = _1209 | f_eng_push;
    assign _3588 = _1094 | _1173;
    assign _3589 = _1060 | _3588;
    assign _3591 = _3589 | _3590;
    assign _3595 = _3591 & _3594;
    assign f_rx_push = _3595;
    assign _2921 = f_rx_push & _2920;
    assign _3596 = _2921 ^ _2929;
    assign _3602 = _3596 ? _3601 : _145;
    always @(posedge _387) begin
        if (_385)
            _3605 <= _3604;
        else
            _3605 <= _3602;
    end
    assign _145 = _3605;
    assign _1062 = _145 == _1061;
    assign _1521 = _1520[0:0];
    assign _3822 = _1516[7:1];
    assign _3823 = { vdd,
                     _3822 };
    assign _3820 = _3812[7:7];
    assign _3819 = _3812[6:6];
    assign _3818 = _3812[5:5];
    assign _3817 = _3812[4:4];
    assign _3816 = _3812[3:3];
    assign _3815 = _3812[2:2];
    assign _3814 = _3812[1:1];
    assign _3813 = _3812[0:0];
    assign _3821 = { _3813,
                     _3814,
                     _3815,
                     _3816,
                     _3817,
                     _3818,
                     _3819,
                     _3820 };
    assign _3812 = _1523 ? _1083 : _3810;
    always @* begin
        case (_2133)
        0:
            _3824 <= _1516;
        1:
            _3824 <= _3812;
        2:
            _3824 <= _3821;
        default:
            _3824 <= _3823;
        endcase
    end
    assign _3825 = _2040 ? _3824 : _1516;
    assign _146 = _3825;
    always @(posedge _387) begin
        if (_385)
            _1516 <= _421;
        else
            _1516 <= _146;
    end
    assign _1517 = _1516[0:0];
    assign _3836 = 8'b00001000;
    assign _3835 = 8'b00000111;
    assign _3834 = _1511 - _1087;
    assign _3831 = _1589[30:29];
    assign _3829 = _1606[99:98];
    assign _3828 = _1600[99:98];
    assign _3827 = _1594[99:98];
    assign _3826 = _1236[99:98];
    always @* begin
        case (f_winner)
        0:
            _3830 <= _3826;
        1:
            _3830 <= _3827;
        2:
            _3830 <= _3828;
        default:
            _3830 <= _3829;
        endcase
    end
    assign _3832 = _1220 ? _3831 : _3830;
    always @* begin
        case (_3832)
        0:
            _3837 <= _1511;
        1:
            _3837 <= _3834;
        2:
            _3837 <= _3835;
        default:
            _3837 <= _3836;
        endcase
    end
    assign _3838 = _2040 ? _3837 : _1511;
    assign _147 = _3838;
    always @(posedge _387) begin
        if (_385)
            _1511 <= _421;
        else
            _1511 <= _147;
    end
    assign _1513 = _1511 == _421;
    assign _1711 = _1594[61:58];
    always @* begin
        case (_1711)
        0:
            _1712 <= vdd;
        1:
            _1712 <= _1513;
        2:
            _1712 <= _1517;
        3:
            _1712 <= _1521;
        4:
            _1712 <= _1523;
        5:
            _1712 <= _1062;
        6:
            _1712 <= _1527;
        7:
            _1712 <= _1530;
        8:
            _1712 <= _486;
        9:
            _1712 <= _973;
        10:
            _1712 <= _976;
        11:
            _1712 <= _979;
        12:
            _1712 <= _745;
        13:
            _1712 <= _963;
        14:
            _1712 <= _966;
        default:
            _1712 <= _969;
        endcase
    end
    assign _1714 = _1712 ^ _1713;
    assign _1706 = _1594[57:42];
    assign _1708 = _1706 == _2441;
    assign _1697 = _1643[57:42];
    assign _1698 = { gnd,
                     _1697 };
    assign _1699 = _1698 + _1686;
    always @(posedge _387) begin
        if (_385)
            _1702 <= _1979;
        else
            _1702 <= _1699;
    end
    assign _1703 = _1702 < _1642;
    assign _1704 = ~ _1703;
    assign _1693 = _1594[41:26];
    assign _1695 = _1693 == _2022;
    assign _1471 = _1467 + _699;
    assign _3853 = _1467 + _699;
    assign _3849 = _1467 == _2237;
    assign _3850 = ~ _3849;
    assign _3847 = _1253[0:0];
    assign _3851 = _3847 & _3850;
    assign _3854 = _3851 ? _3853 : _1467;
    assign _3844 = _1253[0:0];
    assign _3845 = ~ _3844;
    assign _3843 = f_chg_now[0:0];
    assign _3846 = _3843 & _3845;
    assign _3856 = _3846 ? _699 : _3854;
    assign _3840 = _1212 == _2489;
    assign _3842 = _3840 ? _658 : _1467;
    assign _3839 = _1212 == _2488;
    assign _3857 = _3839 ? _3856 : _3842;
    assign _148 = _3857;
    always @(posedge _387) begin
        if (_385)
            _1467 <= _658;
        else
            _1467 <= _148;
    end
    assign _1469 = _1467 == _2237;
    assign _1472 = _1469 ? _1467 : _1471;
    assign _1462 = _1253[0:0];
    assign _1463 = ~ _1462;
    assign _1461 = f_chg_now[0:0];
    assign _1464 = _1461 & _1463;
    assign _1474 = _1464 ? _699 : _1472;
    assign _1458 = f_changed_all[0:0];
    assign _1459 = f_in_fetch & _1458;
    assign _1475 = _1459 ? _1474 : _658;
    assign _1677 = _1647[0:0];
    assign _1679 = _1677 ? _1475 : _658;
    assign _1450 = _1446 + _699;
    assign _3872 = _1446 + _699;
    assign _3868 = _1446 == _2237;
    assign _3869 = ~ _3868;
    assign _3866 = _1253[1:1];
    assign _3870 = _3866 & _3869;
    assign _3873 = _3870 ? _3872 : _1446;
    assign _3863 = _1253[1:1];
    assign _3864 = ~ _3863;
    assign _3862 = f_chg_now[1:1];
    assign _3865 = _3862 & _3864;
    assign _3875 = _3865 ? _699 : _3873;
    assign _3859 = _1212 == _2489;
    assign _3861 = _3859 ? _658 : _1446;
    assign _3858 = _1212 == _2488;
    assign _3876 = _3858 ? _3875 : _3861;
    assign _149 = _3876;
    always @(posedge _387) begin
        if (_385)
            _1446 <= _658;
        else
            _1446 <= _149;
    end
    assign _1448 = _1446 == _2237;
    assign _1451 = _1448 ? _1446 : _1450;
    assign _1441 = _1253[1:1];
    assign _1442 = ~ _1441;
    assign _1440 = f_chg_now[1:1];
    assign _1443 = _1440 & _1442;
    assign _1453 = _1443 ? _699 : _1451;
    assign _1437 = f_changed_all[1:1];
    assign _1438 = f_in_fetch & _1437;
    assign _1454 = _1438 ? _1453 : _658;
    assign _1674 = _1647[1:1];
    assign _1676 = _1674 ? _1454 : _658;
    assign _1680 = _1676 < _1679;
    assign _1681 = _1680 ? _1679 : _1676;
    assign _1427 = _1423 + _699;
    assign _3891 = _1423 + _699;
    assign _3887 = _1423 == _2237;
    assign _3888 = ~ _3887;
    assign _3885 = _1253[2:2];
    assign _3889 = _3885 & _3888;
    assign _3892 = _3889 ? _3891 : _1423;
    assign _3882 = _1253[2:2];
    assign _3883 = ~ _3882;
    assign _3881 = f_chg_now[2:2];
    assign _3884 = _3881 & _3883;
    assign _3894 = _3884 ? _699 : _3892;
    assign _3878 = _1212 == _2489;
    assign _3880 = _3878 ? _658 : _1423;
    assign _3877 = _1212 == _2488;
    assign _3895 = _3877 ? _3894 : _3880;
    assign _150 = _3895;
    always @(posedge _387) begin
        if (_385)
            _1423 <= _658;
        else
            _1423 <= _150;
    end
    assign _1425 = _1423 == _2237;
    assign _1428 = _1425 ? _1423 : _1427;
    assign _1418 = _1253[2:2];
    assign _1419 = ~ _1418;
    assign _1417 = f_chg_now[2:2];
    assign _1420 = _1417 & _1419;
    assign _1430 = _1420 ? _699 : _1428;
    assign _1414 = f_changed_all[2:2];
    assign _1415 = f_in_fetch & _1414;
    assign _1431 = _1415 ? _1430 : _658;
    assign _1669 = _1647[2:2];
    assign _1671 = _1669 ? _1431 : _658;
    assign _1406 = _1402 + _699;
    assign _3910 = _1402 + _699;
    assign _3906 = _1402 == _2237;
    assign _3907 = ~ _3906;
    assign _3904 = _1253[3:3];
    assign _3908 = _3904 & _3907;
    assign _3911 = _3908 ? _3910 : _1402;
    assign _3901 = _1253[3:3];
    assign _3902 = ~ _3901;
    assign _3900 = f_chg_now[3:3];
    assign _3903 = _3900 & _3902;
    assign _3913 = _3903 ? _699 : _3911;
    assign _3897 = _1212 == _2489;
    assign _3899 = _3897 ? _658 : _1402;
    assign _3896 = _1212 == _2488;
    assign _3914 = _3896 ? _3913 : _3899;
    assign _151 = _3914;
    always @(posedge _387) begin
        if (_385)
            _1402 <= _658;
        else
            _1402 <= _151;
    end
    assign _1404 = _1402 == _2237;
    assign _1407 = _1404 ? _1402 : _1406;
    assign _1397 = _1253[3:3];
    assign _1398 = ~ _1397;
    assign _1396 = f_chg_now[3:3];
    assign _1399 = _1396 & _1398;
    assign _1409 = _1399 ? _699 : _1407;
    assign _1393 = f_changed_all[3:3];
    assign _1394 = f_in_fetch & _1393;
    assign _1410 = _1394 ? _1409 : _658;
    assign _1666 = _1647[3:3];
    assign _1668 = _1666 ? _1410 : _658;
    assign _1672 = _1668 < _1671;
    assign _1673 = _1672 ? _1671 : _1668;
    assign _1682 = _1673 < _1681;
    assign _1683 = _1682 ? _1681 : _1673;
    assign _1381 = _1377 + _699;
    assign _3929 = _1377 + _699;
    assign _3925 = _1377 == _2237;
    assign _3926 = ~ _3925;
    assign _3923 = _1253[4:4];
    assign _3927 = _3923 & _3926;
    assign _3930 = _3927 ? _3929 : _1377;
    assign _3920 = _1253[4:4];
    assign _3921 = ~ _3920;
    assign _3919 = f_chg_now[4:4];
    assign _3922 = _3919 & _3921;
    assign _3932 = _3922 ? _699 : _3930;
    assign _3916 = _1212 == _2489;
    assign _3918 = _3916 ? _658 : _1377;
    assign _3915 = _1212 == _2488;
    assign _3933 = _3915 ? _3932 : _3918;
    assign _152 = _3933;
    always @(posedge _387) begin
        if (_385)
            _1377 <= _658;
        else
            _1377 <= _152;
    end
    assign _1379 = _1377 == _2237;
    assign _1382 = _1379 ? _1377 : _1381;
    assign _1372 = _1253[4:4];
    assign _1373 = ~ _1372;
    assign _1371 = f_chg_now[4:4];
    assign _1374 = _1371 & _1373;
    assign _1384 = _1374 ? _699 : _1382;
    assign _1368 = f_changed_all[4:4];
    assign _1369 = f_in_fetch & _1368;
    assign _1385 = _1369 ? _1384 : _658;
    assign _1659 = _1647[4:4];
    assign _1661 = _1659 ? _1385 : _658;
    assign _1360 = _1356 + _699;
    assign _3948 = _1356 + _699;
    assign _3944 = _1356 == _2237;
    assign _3945 = ~ _3944;
    assign _3942 = _1253[5:5];
    assign _3946 = _3942 & _3945;
    assign _3949 = _3946 ? _3948 : _1356;
    assign _3939 = _1253[5:5];
    assign _3940 = ~ _3939;
    assign _3938 = f_chg_now[5:5];
    assign _3941 = _3938 & _3940;
    assign _3951 = _3941 ? _699 : _3949;
    assign _3935 = _1212 == _2489;
    assign _3937 = _3935 ? _658 : _1356;
    assign _3934 = _1212 == _2488;
    assign _3952 = _3934 ? _3951 : _3937;
    assign _153 = _3952;
    always @(posedge _387) begin
        if (_385)
            _1356 <= _658;
        else
            _1356 <= _153;
    end
    assign _1358 = _1356 == _2237;
    assign _1361 = _1358 ? _1356 : _1360;
    assign _1351 = _1253[5:5];
    assign _1352 = ~ _1351;
    assign _1350 = f_chg_now[5:5];
    assign _1353 = _1350 & _1352;
    assign _1363 = _1353 ? _699 : _1361;
    assign _1347 = f_changed_all[5:5];
    assign _1348 = f_in_fetch & _1347;
    assign _1364 = _1348 ? _1363 : _658;
    assign _1656 = _1647[5:5];
    assign _1658 = _1656 ? _1364 : _658;
    assign _1662 = _1658 < _1661;
    assign _1663 = _1662 ? _1661 : _1658;
    assign _1337 = _1333 + _699;
    assign _3967 = _1333 + _699;
    assign _3963 = _1333 == _2237;
    assign _3964 = ~ _3963;
    assign _3961 = _1253[6:6];
    assign _3965 = _3961 & _3964;
    assign _3968 = _3965 ? _3967 : _1333;
    assign _3958 = _1253[6:6];
    assign _3959 = ~ _3958;
    assign _3957 = f_chg_now[6:6];
    assign _3960 = _3957 & _3959;
    assign _3970 = _3960 ? _699 : _3968;
    assign _3954 = _1212 == _2489;
    assign _3956 = _3954 ? _658 : _1333;
    assign _3953 = _1212 == _2488;
    assign _3971 = _3953 ? _3970 : _3956;
    assign _154 = _3971;
    always @(posedge _387) begin
        if (_385)
            _1333 <= _658;
        else
            _1333 <= _154;
    end
    assign _1335 = _1333 == _2237;
    assign _1338 = _1335 ? _1333 : _1337;
    assign _1328 = _1253[6:6];
    assign _1329 = ~ _1328;
    assign _1327 = f_chg_now[6:6];
    assign _1330 = _1327 & _1329;
    assign _1340 = _1330 ? _699 : _1338;
    assign _1324 = f_changed_all[6:6];
    assign _1325 = f_in_fetch & _1324;
    assign _1341 = _1325 ? _1340 : _658;
    assign _1651 = _1647[6:6];
    assign _1653 = _1651 ? _1341 : _658;
    assign _1316 = _1312 + _699;
    assign _3986 = _1312 + _699;
    assign _3982 = _1312 == _2237;
    assign _3983 = ~ _3982;
    assign _3980 = _1253[7:7];
    assign _3984 = _3980 & _3983;
    assign _3987 = _3984 ? _3986 : _1312;
    assign _3977 = _1253[7:7];
    assign _3978 = ~ _3977;
    assign _3976 = f_chg_now[7:7];
    assign _3979 = _3976 & _3978;
    assign _3989 = _3979 ? _699 : _3987;
    assign _3973 = _1212 == _2489;
    assign _3975 = _3973 ? _658 : _1312;
    assign _3972 = _1212 == _2488;
    assign _3990 = _3972 ? _3989 : _3975;
    assign _155 = _3990;
    always @(posedge _387) begin
        if (_385)
            _1312 <= _658;
        else
            _1312 <= _155;
    end
    assign _1314 = _1312 == _2237;
    assign _1317 = _1314 ? _1312 : _1316;
    assign _1307 = _1253[7:7];
    assign _1308 = ~ _1307;
    assign _1306 = f_chg_now[7:7];
    assign _1309 = _1306 & _1308;
    assign _1319 = _1309 ? _699 : _1317;
    assign _1303 = f_changed_all[7:7];
    assign _1304 = f_in_fetch & _1303;
    assign _1320 = _1304 ? _1319 : _658;
    assign _1647 = _1643[23:16];
    assign _1648 = _1647[7:7];
    assign _1650 = _1648 ? _1320 : _658;
    assign _1654 = _1650 < _1653;
    assign _1655 = _1654 ? _1653 : _1650;
    assign _1664 = _1655 < _1663;
    assign _1665 = _1664 ? _1663 : _1655;
    assign _1684 = _1665 < _1683;
    assign _1685 = _1684 ? _1683 : _1665;
    assign _1686 = { _1924,
                     _1685 };
    assign _3993 = f_beat == _699;
    assign _3994 = _3993 ? _379 : _1234;
    assign _3991 = _1212 == _2488;
    assign _3995 = _3991 ? _3994 : _1234;
    assign _156 = _3995;
    always @(posedge _387) begin
        if (_385)
            _1234 <= _1224;
        else
            _1234 <= _156;
    end
    assign _1292 = f_beat == _699;
    assign _1293 = f_in_fetch & _1292;
    assign _1294 = _1293 ? _379 : _1234;
    assign _3998 = f_beat == _660;
    assign _3999 = _3998 ? _379 : _1231;
    assign _3996 = _1212 == _2488;
    assign _4000 = _3996 ? _3999 : _1231;
    assign _157 = _4000;
    always @(posedge _387) begin
        if (_385)
            _1231 <= _1224;
        else
            _1231 <= _157;
    end
    assign _1288 = f_beat == _660;
    assign _1289 = f_in_fetch & _1288;
    assign _1290 = _1289 ? _379 : _1231;
    assign _4003 = f_beat == _2243;
    assign _4004 = _4003 ? _379 : _1228;
    assign _4001 = _1212 == _2488;
    assign _4005 = _4001 ? _4004 : _1228;
    assign _158 = _4005;
    always @(posedge _387) begin
        if (_385)
            _1228 <= _1224;
        else
            _1228 <= _158;
    end
    assign _1284 = f_beat == _2243;
    assign _1285 = f_in_fetch & _1284;
    assign _1286 = _1285 ? _379 : _1228;
    assign _5276 = f_pkt_g0 | f_pkt_g1;
    assign _5277 = _5276 | f_pkt_gh;
    assign _5275 = f_fetch_rd | f_sweeping;
    assign _5278 = _5275 | _5277;
    assign _5270 = f_store_we | f_rmw_go;
    assign _160 = host_rec_wdata;
    assign _5266 = _379[7:0];
    assign _5263 = _4480[3:0];
    assign _5265 = _5263 == _2427;
    assign _5267 = _5265 ? _5191 : _5266;
    assign _5261 = _379[15:8];
    assign _5258 = _4480[3:0];
    assign _5260 = _5258 == _2856;
    assign _5262 = _5260 ? _5191 : _5261;
    assign _5256 = _379[23:16];
    assign _5254 = 4'b0010;
    assign _5253 = _4480[3:0];
    assign _5255 = _5253 == _5254;
    assign _5257 = _5255 ? _5191 : _5256;
    assign _5251 = _379[31:24];
    assign _5249 = 4'b0011;
    assign _5248 = _4480[3:0];
    assign _5250 = _5248 == _5249;
    assign _5252 = _5250 ? _5191 : _5251;
    assign _5246 = _379[39:32];
    assign _5244 = 4'b0100;
    assign _5243 = _4480[3:0];
    assign _5245 = _5243 == _5244;
    assign _5247 = _5245 ? _5191 : _5246;
    assign _5241 = _379[47:40];
    assign _5239 = 4'b0101;
    assign _5238 = _4480[3:0];
    assign _5240 = _5238 == _5239;
    assign _5242 = _5240 ? _5191 : _5241;
    assign _5236 = _379[55:48];
    assign _5234 = 4'b0110;
    assign _5233 = _4480[3:0];
    assign _5235 = _5233 == _5234;
    assign _5237 = _5235 ? _5191 : _5236;
    assign _5231 = _379[63:56];
    assign _5229 = 4'b0111;
    assign _5228 = _4480[3:0];
    assign _5230 = _5228 == _5229;
    assign _5232 = _5230 ? _5191 : _5231;
    assign _5226 = _379[71:64];
    assign _5223 = _4480[3:0];
    assign _5225 = _5223 == _2084;
    assign _5227 = _5225 ? _5191 : _5226;
    assign _5221 = _379[79:72];
    assign _5219 = 4'b1001;
    assign _5218 = _4480[3:0];
    assign _5220 = _5218 == _5219;
    assign _5222 = _5220 ? _5191 : _5221;
    assign _5216 = _379[87:80];
    assign _5214 = 4'b1010;
    assign _5213 = _4480[3:0];
    assign _5215 = _5213 == _5214;
    assign _5217 = _5215 ? _5191 : _5216;
    assign _5211 = _379[95:88];
    assign _5209 = 4'b1011;
    assign _5208 = _4480[3:0];
    assign _5210 = _5208 == _5209;
    assign _5212 = _5210 ? _5191 : _5211;
    assign _5206 = _379[103:96];
    assign _5204 = 4'b1100;
    assign _5203 = _4480[3:0];
    assign _5205 = _5203 == _5204;
    assign _5207 = _5205 ? _5191 : _5206;
    assign _5201 = _379[111:104];
    assign _5199 = 4'b1101;
    assign _5198 = _4480[3:0];
    assign _5200 = _5198 == _5199;
    assign _5202 = _5200 ? _5191 : _5201;
    assign _5196 = _379[119:112];
    assign _5194 = 4'b1110;
    assign _5193 = _4480[3:0];
    assign _5195 = _5193 == _5194;
    assign _5197 = _5195 ? _5191 : _5196;
    assign _162 = host_pkt_wdata;
    assign _4013 = _4009 ? _162 : _4012;
    assign _163 = _4013;
    always @(posedge _387) begin
        if (_385)
            _4012 <= _421;
        else
            _4012 <= _163;
    end
    assign _4026 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _164 = _4026;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wd1 <= _421;
        else
            f_pkt_wd1 <= _164;
    end
    assign _4039 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _165 = _4039;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wd0 <= _421;
        else
            f_pkt_wd0 <= _165;
    end
    always @* begin
        case (_2306)
        0:
            _5191 <= f_pkt_wd0;
        1:
            _5191 <= f_pkt_wd1;
        2:
            _5191 <= _4012;
        default:
            _5191 <= _4012;
        endcase
    end
    assign _5190 = _379[127:120];
    assign _5188 = 4'b1111;
    assign _5187 = _4480[3:0];
    assign _5189 = _5187 == _5188;
    assign _5192 = _5189 ? _5191 : _5190;
    assign _5268 = { _5192,
                     _5197,
                     _5202,
                     _5207,
                     _5212,
                     _5217,
                     _5222,
                     _5227,
                     _5232,
                     _5237,
                     _5242,
                     _5247,
                     _5252,
                     _5257,
                     _5262,
                     _5267 };
    assign _5269 = f_store_we ? _160 : _5268;
    always @(posedge _387) begin
        if (_5270)
            _5271[_5186] <= _5269;
    end
    assign _5184 = f_beat[1:0];
    assign _167 = host_start_loc;
    assign _4052 = _1606[110:105];
    assign _4051 = _1600[110:105];
    assign _4050 = _1594[110:105];
    assign _4049 = _1236[110:105];
    always @* begin
        case (f_winner)
        0:
            _4053 <= _4049;
        1:
            _4053 <= _4050;
        2:
            _4053 <= _4051;
        default:
            _4053 <= _4052;
        endcase
    end
    assign _4054 = _4053 == _2106;
    assign _4055 = ~ _4054;
    assign _4056 = _4055 ? _4053 : _2106;
    assign _169 = host_recover_loc;
    assign _4043 = _2270 ? _169 : _4042;
    assign _170 = _4043;
    always @(posedge _387) begin
        if (_385)
            _4042 <= _3604;
        else
            _4042 <= _170;
    end
    assign f_policy = _1589[59:58];
    assign _4046 = f_policy == _2489;
    assign _4047 = _4046 ? _4042 : _2106;
    assign _4048 = f_viol_now ? _4047 : _2106;
    assign _4057 = _2039 ? _4056 : _4048;
    assign _4044 = _1212 == _2489;
    assign _4058 = _4044 ? _4057 : _2106;
    assign _4059 = _2270 ? _167 : _4058;
    assign _171 = _4059;
    always @(posedge _387) begin
        if (_385)
            _2106 <= _3604;
        else
            _2106 <= _171;
    end
    assign _5185 = { _2106,
                     _5184 };
    assign _4063 = f_sw_cnt + _3304;
    assign _4061 = _3291 ? _2459 : f_sw_cnt;
    assign _4064 = f_sweeping ? _4063 : _4061;
    assign _172 = _4064;
    always @(posedge _387) begin
        if (_385)
            f_sw_cnt <= _2459;
        else
            f_sw_cnt <= _172;
    end
    assign _5182 = f_sw_cnt[11:4];
    assign _174 = host_rec_waddr;
    always @* begin
        case (_2306)
        0:
            _4480 <= f_pkt_wa0;
        1:
            _4480 <= f_pkt_wa1;
        2:
            _4480 <= _4077;
        default:
            _4480 <= _4077;
        endcase
    end
    assign _4477 = f_pkt_addr0[11:0];
    assign _4068 = f_pkt_addr0[11:0];
    assign _4069 = f_pkt_acc0 ? _4068 : f_pkt_wa0;
    assign _175 = _4069;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wa0 <= _2504;
        else
            f_pkt_wa0 <= _175;
    end
    assign _4478 = f_pkt_tx_req0 ? _4477 : f_pkt_wa0;
    assign _4474 = f_pkt_addr1[11:0];
    assign _4073 = f_pkt_addr1[11:0];
    assign _4074 = f_pkt_acc1 ? _4073 : f_pkt_wa1;
    assign _176 = _4074;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wa1 <= _2504;
        else
            f_pkt_wa1 <= _176;
    end
    assign _4475 = f_pkt_tx_req1 ? _4474 : f_pkt_wa1;
    assign _4078 = _4009 ? _179 : _4077;
    assign _177 = _4078;
    always @(posedge _387) begin
        if (_385)
            _4077 <= _2504;
        else
            _4077 <= _177;
    end
    assign _4476 = f_pkt_g1 ? _4475 : _4077;
    assign _4479 = f_pkt_g0 ? _4478 : _4476;
    assign _2302 = ~ _2301;
    assign _4143 = _2306 == _2489;
    assign _4144 = f_rmw_go & _4143;
    assign _4140 = ~ _4081;
    assign _4141 = f_pkt_gh & _4140;
    assign _4145 = _4141 | _4144;
    assign _4147 = _4145 ? _2175 : _4134;
    assign _4008 = ~ f_sweeping;
    assign _179 = host_pkt_addr;
    assign _2227 = { gnd,
                     _179 };
    assign _2230 = _2227 < _2229;
    assign _2231 = _181 & _2230;
    assign _181 = host_pkt_we;
    assign _4082 = _4009 ? _181 : _4081;
    assign _182 = _4082;
    always @(posedge _387) begin
        if (_385)
            _4081 <= _2175;
        else
            _4081 <= _182;
    end
    assign _4136 = ~ _4081;
    assign _4137 = f_pkt_gh & _4136;
    assign _183 = _4137;
    always @(posedge _387) begin
        if (_385)
            _419 <= _2175;
        else
            _419 <= _183;
    end
    assign _4138 = _4134 | _419;
    assign _184 = _4138;
    assign _2232 = _184 | _2231;
    assign _2233 = _186 & _2232;
    assign _4006 = ~ _2233;
    assign _186 = host_pkt_req;
    assign _4007 = _186 & _4006;
    assign _4009 = _4007 & _4008;
    assign _4149 = _4009 ? _2177 : _4147;
    assign _4151 = f_spec_we ? _2175 : _4149;
    assign _187 = _4151;
    always @(posedge _387) begin
        if (_385)
            _4134 <= _2175;
        else
            _4134 <= _187;
    end
    assign _4129 = f_pkt_tx_req1 | _4128;
    assign _4130 = ~ _4129;
    assign _4106 = f_pkt_tx_req0 | _4105;
    assign _4107 = ~ _4106;
    assign _4108 = _4085 & _4107;
    assign _4131 = _4108 & _4130;
    assign f_pkt_gh = _4131 & _4134;
    assign _5176 = f_pkt_gh & _4081;
    assign _5174 = f_pkt_g1 & _4128;
    assign _4101 = ~ _4100;
    assign _4096 = ~ _4095;
    assign _5156 = ~ _366;
    assign _5157 = _371 & _5156;
    assign _5158 = _5157 | _1017;
    assign _5161 = _5158 ? _2488 : _2489;
    assign _5149 = ~ _1039;
    assign _5150 = _1031 & _5149;
    assign _5151 = _486 | _5150;
    assign _5152 = _5151 | _5141;
    assign _5154 = _5152 ? _2489 : _5148;
    assign _5135 = g_run_0 + _699;
    assign _5132 = g_run_0 + _699;
    assign _5128 = vdd == g_last_0;
    assign _5126 = g_run_0 == _658;
    assign _5127 = ~ _5126;
    assign _5129 = _5127 & _5128;
    assign _5133 = _5129 ? _5132 : _699;
    assign _5124 = _348 == _2489;
    assign _5136 = _5124 ? _5135 : _5133;
    assign _5137 = _5136 == _197;
    assign _5118 = g_run_0 + _699;
    assign _5114 = gnd == g_last_0;
    assign _5112 = g_run_0 == _658;
    assign _5113 = ~ _5112;
    assign _5115 = _5113 & _5114;
    assign _5119 = _5115 ? _5118 : _699;
    assign _5110 = _348 == _2489;
    assign _5121 = _5110 ? _658 : _5119;
    assign _5122 = _5121 == _197;
    assign _5138 = _689 ? _5137 : _5122;
    assign _5139 = _666 & _5138;
    assign _5140 = ~ _5139;
    assign _5106 = g_left_0 == _3485;
    assign _5104 = g_left_0 == _3604;
    assign _5107 = _3538 ? _5106 : _5104;
    assign _5099 = g_cnt_0 + _5343;
    assign _5100 = _5099 == _995;
    assign _5097 = g_cnt_0 == _995;
    assign _5101 = _997 ? _5100 : _5097;
    assign _5095 = ~ _698;
    assign _5096 = _641 & _5095;
    assign _5102 = _5096 & _5101;
    assign _5108 = _5102 & _5107;
    assign _5141 = _5108 & _5140;
    assign _5143 = _5141 ? _2404 : _5094;
    assign _5145 = _698 ? _3132 : _5143;
    assign _5091 = _1039 ? _5089 : _2404;
    assign _5085 = _478 & _476;
    assign _5087 = _5085 ? _2489 : g_mode_0;
    assign _5089 = _1019 ? _2489 : _5087;
    assign _5092 = _1031 ? _5091 : _5089;
    assign _4182 = _1039 ? _4181 : _4154;
    assign _4183 = _1031 ? _4182 : _4154;
    assign _188 = _4183;
    always @(posedge _387) begin
        if (_385)
            _4154 <= _2175;
        else
            _4154 <= _188;
    end
    assign _4195 = ~ _4181;
    assign _4193 = ~ f_lane0_out;
    assign _4194 = _4181 ? f_lane0_out : _4193;
    always @* begin
        case (_362)
        0:
            _4196 <= _4181;
        1:
            _4196 <= _4194;
        2:
            _4196 <= _4195;
        default:
            _4196 <= _4181;
        endcase
    end
    assign _4197 = _1039 ? _4196 : _2177;
    assign _4198 = _1031 ? _4197 : f_lane0_out;
    assign _4190 = ~ _1030;
    assign _4187 = _362 == _2489;
    assign _4184 = ~ _371;
    assign _4185 = _453 & _4184;
    assign _4188 = _4185 & _4187;
    assign _4189 = _4188 & _640;
    assign _4191 = _4189 & _4190;
    assign _4199 = _4191 ? _4154 : _4198;
    assign _4201 = _656 ? _2177 : _4199;
    assign _4203 = _1014 ? _2177 : _4201;
    assign _4205 = _448 ? _2177 : _4203;
    assign _4207 = _446 ? _2177 : _4205;
    assign _189 = _4207;
    always @(posedge _387) begin
        if (_385)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _189;
    end
    assign _654 = _469 == f_lane0_out;
    assign _655 = ~ _654;
    assign _648 = _362 == _2489;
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
    assign _5094 = _656 ? _3132 : _5092;
    assign _618 = _612 == _2022;
    assign _615 = _533 == _612;
    assign _606 = _360[15:2];
    assign _607 = { _3132,
                    _606 };
    assign _603 = _360[15:1];
    assign _604 = { _2175,
                    _603 };
    assign _608 = _604 + _607;
    assign _600 = _360[15:1];
    assign _601 = { _2175,
                    _600 };
    assign _598 = _371 & _480;
    assign _609 = _598 ? _608 : _601;
    always @(posedge _387) begin
        if (_385)
            _612 <= _2022;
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
    assign _536 = g_ph_0 == _2022;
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
    assign _5081 = ~ g_hoff_0;
    assign _5078 = _478 & _476;
    assign _5079 = _5078 & _480;
    assign _5080 = _5079 ? _525 : g_hoff_0;
    assign _592 = _576 < g_ph_0;
    assign _593 = ~ _592;
    assign _533 = g_ph_0 - _5343;
    assign _5064 = g_ph_0 + _5343;
    assign _5065 = _596 ? _5064 : g_ph_0;
    assign _5066 = _590 ? _533 : _5065;
    assign _5068 = _483 ? _2022 : _5066;
    assign _5070 = _5068 + _5343;
    assign _4239 = _4235 == _1979;
    assign _4231 = { gnd,
                     _360 };
    always @(posedge _387) begin
        if (_385)
            _4234 <= _1979;
        else
            _4234 <= _4231;
    end
    assign _4226 = 17'b00000000000000001;
    assign _4225 = { gnd,
                     _360 };
    assign _4227 = _4225 - _4226;
    always @(posedge _387) begin
        if (_385)
            _4230 <= _1979;
        else
            _4230 <= _4227;
    end
    assign _193 = host_lane0_div_frac;
    assign _4243 = { gnd,
                     _193 };
    assign _4245 = _4244[7:0];
    assign _4246 = _4241 ? _4245 : _4216;
    assign _4247 = _4213 ? _4246 : _4216;
    assign _4249 = _448 ? _421 : _4247;
    assign _194 = _4249;
    always @(posedge _387) begin
        if (_385)
            _4216 <= _421;
        else
            _4216 <= _194;
    end
    assign _4242 = { gnd,
                     _4216 };
    assign _4244 = _4242 + _4243;
    assign _4250 = _4244[8:8];
    assign _4251 = _4241 ? _4250 : g_extra;
    assign _4252 = _4213 ? _4251 : g_extra;
    assign _4254 = _448 ? _2175 : _4252;
    assign _195 = _4254;
    always @(posedge _387) begin
        if (_385)
            g_extra <= _2175;
        else
            g_extra <= _195;
    end
    assign _4235 = g_extra ? _4234 : _4230;
    assign _4221 = { gnd,
                     g_ph_0 };
    assign _4236 = _4221 == _4235;
    assign _4219 = ~ _596;
    assign _4218 = ~ _590;
    assign _4220 = _4218 & _4219;
    assign _4237 = _4220 & _4236;
    assign _4240 = _483 ? _4239 : _4237;
    assign _4217 = ~ _366;
    assign _4241 = _4217 & _4240;
    assign _5072 = _4241 ? _2022 : _5070;
    assign _4212 = ~ _366;
    assign _5061 = ~ _2345;
    assign _5054 = _4100 ? _2177 : _4095;
    assign _2150 = ~ _2149;
    assign _2143 = g_bitpos_0 == _658;
    assign _197 = host_lane0_stuff_len;
    assign _5043 = g_run_0 + _699;
    assign _5044 = _689 ? _5043 : _658;
    assign _5039 = g_run_0 + _699;
    assign _5035 = _689 == g_last_0;
    assign _5033 = g_run_0 == _658;
    assign _5034 = ~ _5033;
    assign _5036 = _5034 & _5035;
    assign _5040 = _5036 ? _5039 : _699;
    assign _5031 = _348 == _2489;
    assign _5045 = _5031 ? _5044 : _5040;
    assign _5046 = _698 ? _5029 : _5045;
    assign _5025 = g_run_0 + _699;
    assign _5026 = _4181 ? _5025 : _658;
    assign _5021 = g_run_0 + _699;
    assign _5017 = _4181 == g_last_0;
    assign _5015 = g_run_0 == _658;
    assign _5016 = ~ _5015;
    assign _5018 = _5016 & _5017;
    assign _5022 = _5018 ? _5021 : _699;
    assign _5013 = _348 == _2489;
    assign _5027 = _5013 ? _5026 : _5022;
    assign _4270 = _4269 ? _4267 : g_lim;
    assign _4271 = g_len_cap ? _4270 : g_lim;
    assign _198 = _4271;
    always @(posedge _387) begin
        if (_385)
            g_lim <= _421;
        else
            g_lim <= _198;
    end
    assign _994 = { _421,
                    g_lim };
    assign _200 = host_lane0_frame_bits;
    assign _3516 = g_sr[14:0];
    assign _3517 = { _3516,
                     _689 };
    assign _4272 = _982 ? _3517 : g_sr;
    assign _4273 = _698 ? g_sr : _4272;
    assign _4274 = _641 ? _4273 : g_sr;
    assign _4276 = _448 ? _2022 : _4274;
    assign _201 = _4276;
    always @(posedge _387) begin
        if (_385)
            g_sr <= _2022;
        else
            g_sr <= _201;
    end
    assign _4262 = g_sr[3:0];
    assign _203 = host_lane0_len_max;
    assign _4263 = _203 < _4262;
    assign _4264 = _4263 ? _203 : _4262;
    assign _4266 = { _2175,
                     _4264,
                     _658 };
    assign _4260 = { _3132,
                     _325 };
    assign _4267 = _4260 + _4266;
    assign _4268 = { _421,
                     _4267 };
    assign _4269 = _4268 < _200;
    assign _4297 = _4269 ? _2177 : g_len_known;
    assign _4283 = g_cnt_0[5:0];
    assign _4284 = _4283 == _332;
    assign _4279 = g_cnt_0[15:6];
    assign _4281 = _4279 == _2456;
    assign _4277 = ~ _334;
    assign _205 = host_lane0_len_en;
    assign _4278 = _205 & _4277;
    assign _4282 = _4278 & _4281;
    assign _4285 = _4282 & _4284;
    assign _4287 = _4285 ? _2177 : g_len_cap;
    assign _4288 = _997 ? _4287 : g_len_cap;
    assign _4289 = _982 ? _4288 : g_len_cap;
    assign _4290 = _698 ? g_len_cap : _4289;
    assign _4291 = _641 ? _4290 : g_len_cap;
    assign _4293 = g_len_cap ? _2175 : _4291;
    assign _4295 = _448 ? _2175 : _4293;
    assign _206 = _4295;
    always @(posedge _387) begin
        if (_385)
            g_len_cap <= _2175;
        else
            g_len_cap <= _206;
    end
    assign _4298 = g_len_cap ? _4297 : g_len_known;
    assign _4300 = _448 ? _2175 : _4298;
    assign _207 = _4300;
    always @(posedge _387) begin
        if (_385)
            g_len_known <= _2175;
        else
            g_len_known <= _207;
    end
    assign _995 = g_len_known ? _994 : _200;
    assign _5005 = g_cnt_0 + _5343;
    assign _5006 = _997 ? _5005 : _5003;
    assign _5007 = _982 ? _5006 : _5003;
    assign _4980 = _698 ? _4979 : _689;
    assign _4178 = _4170[7:7];
    assign _4177 = _4170[6:6];
    assign _4176 = _4170[5:5];
    assign _4175 = _4170[4:4];
    assign _4174 = _4170[3:3];
    assign _4173 = _4170[2:2];
    assign _4172 = _4170[1:1];
    assign _4168 = _4160[7:7];
    assign _4167 = _4160[6:6];
    assign _4166 = _4160[5:5];
    assign _4165 = _4160[4:4];
    assign _4164 = _4160[3:3];
    assign _4163 = _4160[2:2];
    assign _4162 = _4160[1:1];
    assign _4311 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4313 = _4308 ? _2175 : _4311;
    assign _4315 = _4306 ? _2175 : _4313;
    assign _208 = _4315;
    always @(posedge _387) begin
        if (_385)
            _4100 <= _2175;
        else
            _4100 <= _208;
    end
    assign _4319 = _4100 ? _442 : _4318;
    assign _209 = _4319;
    always @(posedge _387) begin
        if (_385)
            _4318 <= _421;
        else
            _4318 <= _209;
    end
    assign _210 = _4318;
    assign _4155 = ~ _371;
    assign _4156 = _373 & _4155;
    assign _4157 = _4156 ? _210 : _3810;
    assign _211 = _4095;
    assign _2148 = ~ _211;
    assign _4886 = _320 + _3485;
    assign _4884 = _320 - _3485;
    assign _4887 = _3616 ? _4886 : _4884;
    assign _1064 = _320 == _1061;
    assign _3615 = ~ _1064;
    assign _3612 = ~ _318;
    assign _213 = host_tx_push;
    assign _3613 = _213 & _3612;
    assign _4880 = _4556 ? _1094 : _2175;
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
            _1169 <= _2175;
        else
            _1169 <= _1166;
    end
    assign _1124 = g_bitpos == _2237;
    assign _1115 = g_cnt[5:0];
    assign _1116 = _1115 < _229;
    assign _1117 = ~ _1116;
    assign _1111 = g_cnt[15:6];
    assign _1113 = _1111 == _2456;
    assign _1114 = ~ _1113;
    assign _1118 = _1114 | _1117;
    assign _4868 = ~ _310;
    assign _4869 = _314 & _4868;
    assign _4870 = _4869 | _1130;
    assign _4873 = _4870 ? _2488 : _2489;
    assign _4861 = ~ _1152;
    assign _4862 = _1144 & _4861;
    assign _4863 = _745 | _4862;
    assign _4864 = _4863 | _4853;
    assign _4866 = _4864 ? _2489 : _4860;
    assign _4847 = g_run + _699;
    assign _4844 = g_run + _699;
    assign _4840 = vdd == g_last;
    assign _4838 = g_run == _658;
    assign _4839 = ~ _4838;
    assign _4841 = _4839 & _4840;
    assign _4845 = _4841 ? _4844 : _699;
    assign _4836 = _292 == _2489;
    assign _4848 = _4836 ? _4847 : _4845;
    assign _4849 = _4848 == _221;
    assign _4830 = g_run + _699;
    assign _4826 = gnd == g_last;
    assign _4824 = g_run == _658;
    assign _4825 = ~ _4824;
    assign _4827 = _4825 & _4826;
    assign _4831 = _4827 ? _4830 : _699;
    assign _4822 = _292 == _2489;
    assign _4833 = _4822 ? _658 : _4831;
    assign _4834 = _4833 == _221;
    assign _4850 = _944 ? _4849 : _4834;
    assign _4851 = _921 & _4850;
    assign _4852 = ~ _4851;
    assign _4818 = g_left == _3485;
    assign _4816 = g_left == _3604;
    assign _4819 = _3462 ? _4818 : _4816;
    assign _4811 = g_cnt + _5343;
    assign _4812 = _4811 == _1108;
    assign _4809 = g_cnt == _1108;
    assign _4813 = _1110 ? _4812 : _4809;
    assign _4807 = ~ _953;
    assign _4808 = _896 & _4807;
    assign _4814 = _4808 & _4813;
    assign _4820 = _4814 & _4819;
    assign _4853 = _4820 & _4852;
    assign _4855 = _4853 ? _2404 : _4806;
    assign _4857 = _953 ? _3132 : _4855;
    assign _4803 = _1152 ? _4801 : _2404;
    assign _4797 = _737 & _735;
    assign _4799 = _4797 ? _2489 : g_mode;
    assign _4801 = _1132 ? _2489 : _4799;
    assign _4804 = _1144 ? _4803 : _4801;
    assign _4350 = _1152 ? _4349 : _4322;
    assign _4351 = _1144 ? _4350 : _4322;
    assign _214 = _4351;
    always @(posedge _387) begin
        if (_385)
            _4322 <= _2175;
        else
            _4322 <= _214;
    end
    assign _4363 = ~ _4349;
    assign _4361 = ~ f_lane1_out;
    assign _4362 = _4349 ? f_lane1_out : _4361;
    always @* begin
        case (_308)
        0:
            _4364 <= _4349;
        1:
            _4364 <= _4362;
        2:
            _4364 <= _4363;
        default:
            _4364 <= _4349;
        endcase
    end
    assign _4365 = _1152 ? _4364 : _2177;
    assign _4366 = _1144 ? _4365 : f_lane1_out;
    assign _4358 = ~ _1143;
    assign _4355 = _308 == _2489;
    assign _4352 = ~ _314;
    assign _4353 = _715 & _4352;
    assign _4356 = _4353 & _4355;
    assign _4357 = _4356 & _895;
    assign _4359 = _4357 & _4358;
    assign _4367 = _4359 ? _4322 : _4366;
    assign _4369 = _911 ? _2177 : _4367;
    assign _4371 = _1127 ? _2177 : _4369;
    assign _4373 = _710 ? _2177 : _4371;
    assign _4375 = _708 ? _2177 : _4373;
    assign _215 = _4375;
    always @(posedge _387) begin
        if (_385)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _215;
    end
    assign _909 = _728 == f_lane1_out;
    assign _910 = ~ _909;
    assign _873 = _867 == _2022;
    assign _870 = _788 == _867;
    assign _861 = _304[15:2];
    assign _862 = { _3132,
                    _861 };
    assign _858 = _304[15:1];
    assign _859 = { _2175,
                    _858 };
    assign _863 = _859 + _862;
    assign _855 = _304[15:1];
    assign _856 = { _2175,
                    _855 };
    assign _853 = _314 & _739;
    assign _864 = _853 ? _863 : _856;
    always @(posedge _387) begin
        if (_385)
            _867 <= _2022;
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
    assign _791 = g_ph == _2022;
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
    assign _4793 = ~ g_hoff;
    assign _4790 = _737 & _735;
    assign _4791 = _4790 & _739;
    assign _4792 = _4791 ? _781 : g_hoff;
    assign _847 = _831 < g_ph;
    assign _848 = ~ _847;
    assign _788 = g_ph - _5343;
    assign _4776 = g_ph + _5343;
    assign _4777 = _851 ? _4776 : g_ph;
    assign _4778 = _845 ? _788 : _4777;
    assign _4780 = _742 ? _2022 : _4778;
    assign _4782 = _4780 + _5343;
    assign _4407 = _4403 == _1979;
    assign _4399 = { gnd,
                     _304 };
    always @(posedge _387) begin
        if (_385)
            _4402 <= _1979;
        else
            _4402 <= _4399;
    end
    assign _4393 = { gnd,
                     _304 };
    assign _4395 = _4393 - _4226;
    always @(posedge _387) begin
        if (_385)
            _4398 <= _1979;
        else
            _4398 <= _4395;
    end
    assign _217 = host_lane1_div_frac;
    assign _4411 = { gnd,
                     _217 };
    assign _4413 = _4412[7:0];
    assign _4414 = _4409 ? _4413 : _4384;
    assign _4415 = _4381 ? _4414 : _4384;
    assign _4417 = _710 ? _421 : _4415;
    assign _218 = _4417;
    always @(posedge _387) begin
        if (_385)
            _4384 <= _421;
        else
            _4384 <= _218;
    end
    assign _4410 = { gnd,
                     _4384 };
    assign _4412 = _4410 + _4411;
    assign _4418 = _4412[8:8];
    assign _4419 = _4409 ? _4418 : g_extra_0;
    assign _4420 = _4381 ? _4419 : g_extra_0;
    assign _4422 = _710 ? _2175 : _4420;
    assign _219 = _4422;
    always @(posedge _387) begin
        if (_385)
            g_extra_0 <= _2175;
        else
            g_extra_0 <= _219;
    end
    assign _4403 = g_extra_0 ? _4402 : _4398;
    assign _4389 = { gnd,
                     g_ph };
    assign _4404 = _4389 == _4403;
    assign _4387 = ~ _851;
    assign _4386 = ~ _845;
    assign _4388 = _4386 & _4387;
    assign _4405 = _4388 & _4404;
    assign _4408 = _742 ? _4407 : _4405;
    assign _4385 = ~ _310;
    assign _4409 = _4385 & _4408;
    assign _4784 = _4409 ? _2022 : _4782;
    assign _4380 = ~ _310;
    assign _4773 = ~ _2321;
    assign _4766 = _4123 ? _2177 : _4118;
    assign _2166 = ~ _2165;
    assign _2159 = g_bitpos == _658;
    assign _221 = host_lane1_stuff_len;
    assign _4755 = g_run + _699;
    assign _4756 = _944 ? _4755 : _658;
    assign _4751 = g_run + _699;
    assign _4747 = _944 == g_last;
    assign _4745 = g_run == _658;
    assign _4746 = ~ _4745;
    assign _4748 = _4746 & _4747;
    assign _4752 = _4748 ? _4751 : _699;
    assign _4743 = _292 == _2489;
    assign _4757 = _4743 ? _4756 : _4752;
    assign _4758 = _953 ? _4741 : _4757;
    assign _4737 = g_run + _699;
    assign _4738 = _4349 ? _4737 : _658;
    assign _4733 = g_run + _699;
    assign _4729 = _4349 == g_last;
    assign _4727 = g_run == _658;
    assign _4728 = ~ _4727;
    assign _4730 = _4728 & _4729;
    assign _4734 = _4730 ? _4733 : _699;
    assign _4725 = _292 == _2489;
    assign _4739 = _4725 ? _4738 : _4734;
    assign _4438 = _4437 ? _4435 : g_lim_0;
    assign _4439 = g_len_cap_0 ? _4438 : g_lim_0;
    assign _222 = _4439;
    always @(posedge _387) begin
        if (_385)
            g_lim_0 <= _421;
        else
            g_lim_0 <= _222;
    end
    assign _1107 = { _421,
                     g_lim_0 };
    assign _224 = host_lane1_frame_bits;
    assign _3440 = g_sr_0[14:0];
    assign _3441 = { _3440,
                     _944 };
    assign _4440 = _1095 ? _3441 : g_sr_0;
    assign _4441 = _953 ? g_sr_0 : _4440;
    assign _4442 = _896 ? _4441 : g_sr_0;
    assign _4444 = _710 ? _2022 : _4442;
    assign _225 = _4444;
    always @(posedge _387) begin
        if (_385)
            g_sr_0 <= _2022;
        else
            g_sr_0 <= _225;
    end
    assign _4430 = g_sr_0[3:0];
    assign _227 = host_lane1_len_max;
    assign _4431 = _227 < _4430;
    assign _4432 = _4431 ? _227 : _4430;
    assign _4434 = { _2175,
                     _4432,
                     _658 };
    assign _229 = host_lane1_skip;
    assign _4428 = { _3132,
                     _229 };
    assign _4435 = _4428 + _4434;
    assign _4436 = { _421,
                     _4435 };
    assign _4437 = _4436 < _224;
    assign _4465 = _4437 ? _2177 : g_len_known_0;
    assign _4451 = g_cnt[5:0];
    assign _4452 = _4451 == _276;
    assign _4447 = g_cnt[15:6];
    assign _4449 = _4447 == _2456;
    assign _4445 = ~ _278;
    assign _231 = host_lane1_len_en;
    assign _4446 = _231 & _4445;
    assign _4450 = _4446 & _4449;
    assign _4453 = _4450 & _4452;
    assign _4455 = _4453 ? _2177 : g_len_cap_0;
    assign _4456 = _1110 ? _4455 : g_len_cap_0;
    assign _4457 = _1095 ? _4456 : g_len_cap_0;
    assign _4458 = _953 ? g_len_cap_0 : _4457;
    assign _4459 = _896 ? _4458 : g_len_cap_0;
    assign _4461 = g_len_cap_0 ? _2175 : _4459;
    assign _4463 = _710 ? _2175 : _4461;
    assign _232 = _4463;
    always @(posedge _387) begin
        if (_385)
            g_len_cap_0 <= _2175;
        else
            g_len_cap_0 <= _232;
    end
    assign _4466 = g_len_cap_0 ? _4465 : g_len_known_0;
    assign _4468 = _710 ? _2175 : _4466;
    assign _233 = _4468;
    always @(posedge _387) begin
        if (_385)
            g_len_known_0 <= _2175;
        else
            g_len_known_0 <= _233;
    end
    assign _1108 = g_len_known_0 ? _1107 : _224;
    assign _4717 = g_cnt + _5343;
    assign _4718 = _1110 ? _4717 : _4715;
    assign _4719 = _1095 ? _4718 : _4715;
    assign _4692 = _953 ? _4691 : _944;
    assign _4346 = _4338[7:7];
    assign _4345 = _4338[6:6];
    assign _4344 = _4338[5:5];
    assign _4343 = _4338[4:4];
    assign _4342 = _4338[3:3];
    assign _4341 = _4338[2:2];
    assign _4340 = _4338[1:1];
    assign _4336 = _4328[7:7];
    assign _4335 = _4328[6:6];
    assign _4334 = _4328[5:5];
    assign _4333 = _4328[4:4];
    assign _4332 = _4328[3:3];
    assign _4331 = _4328[2:2];
    assign _4330 = _4328[1:1];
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
    assign _4482 = _4481[3:0];
    assign _234 = _4482;
    always @(posedge _387) begin
        if (_385)
            _425 <= _2427;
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
    assign _4127 = _300 & _314;
    assign _4128 = _4127 & f_pkt_wv1;
    assign _2319 = f_pkt_addr1 < _2229;
    assign _2320 = ~ _2319;
    assign _2314 = { gnd,
                     _412 };
    assign _236 = host_pkt1_start;
    assign _2313 = { gnd,
                     _236 };
    assign f_pkt_addr1 = _2313 + _2314;
    assign _2316 = f_pkt_addr1[12:12];
    assign _2317 = ~ _2316;
    assign _238 = host_pkt1_len;
    assign _4495 = 12'b000000000001;
    assign _4496 = _412 + _4495;
    assign _4493 = _412 + _4495;
    assign _4491 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4494 = _4491 ? _4493 : _412;
    assign _2308 = _2306 == _2488;
    assign f_pkt_wr1 = f_rmw_go & _2308;
    assign _4484 = f_pkt_wr1 ? _2175 : f_pkt_wv1;
    assign _4486 = f_pkt_acc1 ? _2177 : _4484;
    assign _4488 = f_spec_we ? _2175 : _4486;
    assign _239 = _4488;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wv1 <= _2175;
        else
            f_pkt_wv1 <= _239;
    end
    assign _2290 = ~ f_pkt_wv1;
    assign _2310 = _2290 | f_pkt_wr1;
    assign _2285 = _300 & _314;
    assign f_pkt_push1 = _1170 & _2285;
    assign _2311 = f_pkt_push1 & _2310;
    assign f_pkt_acc1 = _2311 & _2321;
    assign _4497 = f_pkt_acc1 ? _4496 : _4494;
    assign _4499 = _4490 ? _2504 : _4497;
    assign _240 = _4499;
    always @(posedge _387) begin
        if (_385)
            _412 <= _2504;
        else
            _412 <= _240;
    end
    assign _2312 = _412 < _238;
    assign _2318 = _2312 & _2317;
    assign _2321 = _2318 & _2320;
    assign _4124 = ~ _4123;
    assign _4119 = ~ _4118;
    assign _2187 = _737 | _715;
    assign _4507 = _4490 ? _2177 : _4113;
    assign _4509 = _4505 ? _2175 : _4507;
    assign _241 = _4509;
    always @(posedge _387) begin
        if (_385)
            _4113 <= _2175;
        else
            _4113 <= _241;
    end
    assign _4109 = ~ _314;
    assign _4110 = _300 & _4109;
    assign _4114 = _4110 & _4113;
    assign _4115 = _4114 & _2187;
    assign _4120 = _4115 & _4119;
    assign _4125 = _4120 & _4124;
    assign f_pkt_tx_req1 = _4125 & _2321;
    assign _4472 = f_pkt_tx_req1 | _4128;
    assign _4533 = f_pkt_wr0 ? _2175 : f_pkt_wv0;
    assign _407 = 7'b1000000;
    assign _4513 = _407 < _243;
    assign _243 = host_spec_locs;
    assign _4511 = _243 == _2484;
    assign _4514 = _4511 | _4513;
    assign _4516 = _4514 ? _407 : _243;
    assign _4517 = f_spec_we ? _4516 : _409;
    assign _244 = _4517;
    always @(posedge _387) begin
        if (_385)
            _409 <= _407;
        else
            _409 <= _244;
    end
    assign _2229 = { _409,
                     _3604 };
    assign _2343 = f_pkt_addr0 < _2229;
    assign _2344 = ~ _2343;
    assign _2338 = { gnd,
                     _415 };
    assign _246 = host_pkt0_start;
    assign _2337 = { gnd,
                     _246 };
    assign f_pkt_addr0 = _2337 + _2338;
    assign _2340 = f_pkt_addr0[12:12];
    assign _2341 = ~ _2340;
    assign _248 = host_pkt0_len;
    assign _4523 = _415 + _4495;
    assign _4520 = _415 + _4495;
    assign _4518 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4521 = _4518 ? _4520 : _415;
    assign _4524 = f_pkt_acc0 ? _4523 : _4521;
    assign _4526 = _4308 ? _2504 : _4524;
    assign _249 = _4526;
    always @(posedge _387) begin
        if (_385)
            _415 <= _2504;
        else
            _415 <= _249;
    end
    assign _2336 = _415 < _248;
    assign _2342 = _2336 & _2341;
    assign _2345 = _2342 & _2344;
    assign _4529 = f_pkt_g1 ? _2488 : _2489;
    assign _4531 = f_pkt_g0 ? _3132 : _4529;
    assign _250 = _4531;
    always @(posedge _387) begin
        if (_385)
            _2306 <= _3132;
        else
            _2306 <= _250;
    end
    assign _2332 = _2306 == _3132;
    assign f_pkt_wr0 = f_rmw_go & _2332;
    assign _2330 = ~ f_pkt_wv0;
    assign _2334 = _2330 | f_pkt_wr0;
    assign _2325 = _373 & _371;
    assign f_pkt_push0 = _1057 & _2325;
    assign _2335 = f_pkt_push0 & _2334;
    assign f_pkt_acc0 = _2335 & _2345;
    assign _4535 = f_pkt_acc0 ? _2177 : _4533;
    assign _4537 = f_spec_we ? _2175 : _4535;
    assign _251 = _4537;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wv0 <= _2175;
        else
            f_pkt_wv0 <= _251;
    end
    assign _4104 = _373 & _371;
    assign _4105 = _4104 & f_pkt_wv0;
    assign _4469 = f_pkt_tx_req0 | _4105;
    assign _4470 = ~ _4469;
    assign _4471 = _4085 & _4470;
    assign f_pkt_g1 = _4471 & _4472;
    assign _4538 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4540 = _4490 ? _2175 : _4538;
    assign _4542 = _4505 ? _2175 : _4540;
    assign _252 = _4542;
    always @(posedge _387) begin
        if (_385)
            _4123 <= _2175;
        else
            _4123 <= _252;
    end
    assign _4546 = _4123 ? _442 : _4545;
    assign _253 = _4546;
    always @(posedge _387) begin
        if (_385)
            _4545 <= _421;
        else
            _4545 <= _253;
    end
    assign _254 = _4545;
    assign _3807 = _3619 == _3124;
    assign _3808 = _3616 & _3807;
    always @(posedge _387) begin
        if (_385)
            _3809 <= _421;
        else
            if (_3808)
                _3809 <= _3609;
    end
    assign _3801 = _3619 == _3118;
    assign _3802 = _3616 & _3801;
    always @(posedge _387) begin
        if (_385)
            _3803 <= _421;
        else
            if (_3802)
                _3803 <= _3609;
    end
    assign _3795 = _3619 == _3112;
    assign _3796 = _3616 & _3795;
    always @(posedge _387) begin
        if (_385)
            _3797 <= _421;
        else
            if (_3796)
                _3797 <= _3609;
    end
    assign _3789 = _3619 == _3106;
    assign _3790 = _3616 & _3789;
    always @(posedge _387) begin
        if (_385)
            _3791 <= _421;
        else
            if (_3790)
                _3791 <= _3609;
    end
    assign _3783 = _3619 == _3100;
    assign _3784 = _3616 & _3783;
    always @(posedge _387) begin
        if (_385)
            _3785 <= _421;
        else
            if (_3784)
                _3785 <= _3609;
    end
    assign _3777 = _3619 == _3094;
    assign _3778 = _3616 & _3777;
    always @(posedge _387) begin
        if (_385)
            _3779 <= _421;
        else
            if (_3778)
                _3779 <= _3609;
    end
    assign _3771 = _3619 == _3088;
    assign _3772 = _3616 & _3771;
    always @(posedge _387) begin
        if (_385)
            _3773 <= _421;
        else
            if (_3772)
                _3773 <= _3609;
    end
    assign _3765 = _3619 == _3082;
    assign _3766 = _3616 & _3765;
    always @(posedge _387) begin
        if (_385)
            _3767 <= _421;
        else
            if (_3766)
                _3767 <= _3609;
    end
    assign _3759 = _3619 == _3076;
    assign _3760 = _3616 & _3759;
    always @(posedge _387) begin
        if (_385)
            _3761 <= _421;
        else
            if (_3760)
                _3761 <= _3609;
    end
    assign _3753 = _3619 == _3070;
    assign _3754 = _3616 & _3753;
    always @(posedge _387) begin
        if (_385)
            _3755 <= _421;
        else
            if (_3754)
                _3755 <= _3609;
    end
    assign _3747 = _3619 == _3064;
    assign _3748 = _3616 & _3747;
    always @(posedge _387) begin
        if (_385)
            _3749 <= _421;
        else
            if (_3748)
                _3749 <= _3609;
    end
    assign _3741 = _3619 == _3058;
    assign _3742 = _3616 & _3741;
    always @(posedge _387) begin
        if (_385)
            _3743 <= _421;
        else
            if (_3742)
                _3743 <= _3609;
    end
    assign _3735 = _3619 == _3052;
    assign _3736 = _3616 & _3735;
    always @(posedge _387) begin
        if (_385)
            _3737 <= _421;
        else
            if (_3736)
                _3737 <= _3609;
    end
    assign _3729 = _3619 == _3046;
    assign _3730 = _3616 & _3729;
    always @(posedge _387) begin
        if (_385)
            _3731 <= _421;
        else
            if (_3730)
                _3731 <= _3609;
    end
    assign _3723 = _3619 == _3040;
    assign _3724 = _3616 & _3723;
    always @(posedge _387) begin
        if (_385)
            _3725 <= _421;
        else
            if (_3724)
                _3725 <= _3609;
    end
    assign _3717 = _3619 == _3034;
    assign _3718 = _3616 & _3717;
    always @(posedge _387) begin
        if (_385)
            _3719 <= _421;
        else
            if (_3718)
                _3719 <= _3609;
    end
    assign _3711 = _3619 == _3028;
    assign _3712 = _3616 & _3711;
    always @(posedge _387) begin
        if (_385)
            _3713 <= _421;
        else
            if (_3712)
                _3713 <= _3609;
    end
    assign _3705 = _3619 == _3022;
    assign _3706 = _3616 & _3705;
    always @(posedge _387) begin
        if (_385)
            _3707 <= _421;
        else
            if (_3706)
                _3707 <= _3609;
    end
    assign _3699 = _3619 == _3016;
    assign _3700 = _3616 & _3699;
    always @(posedge _387) begin
        if (_385)
            _3701 <= _421;
        else
            if (_3700)
                _3701 <= _3609;
    end
    assign _3693 = _3619 == _3010;
    assign _3694 = _3616 & _3693;
    always @(posedge _387) begin
        if (_385)
            _3695 <= _421;
        else
            if (_3694)
                _3695 <= _3609;
    end
    assign _3687 = _3619 == _3004;
    assign _3688 = _3616 & _3687;
    always @(posedge _387) begin
        if (_385)
            _3689 <= _421;
        else
            if (_3688)
                _3689 <= _3609;
    end
    assign _3681 = _3619 == _2998;
    assign _3682 = _3616 & _3681;
    always @(posedge _387) begin
        if (_385)
            _3683 <= _421;
        else
            if (_3682)
                _3683 <= _3609;
    end
    assign _3675 = _3619 == _2992;
    assign _3676 = _3616 & _3675;
    always @(posedge _387) begin
        if (_385)
            _3677 <= _421;
        else
            if (_3676)
                _3677 <= _3609;
    end
    assign _3669 = _3619 == _2986;
    assign _3670 = _3616 & _3669;
    always @(posedge _387) begin
        if (_385)
            _3671 <= _421;
        else
            if (_3670)
                _3671 <= _3609;
    end
    assign _3663 = _3619 == _2980;
    assign _3664 = _3616 & _3663;
    always @(posedge _387) begin
        if (_385)
            _3665 <= _421;
        else
            if (_3664)
                _3665 <= _3609;
    end
    assign _3657 = _3619 == _2974;
    assign _3658 = _3616 & _3657;
    always @(posedge _387) begin
        if (_385)
            _3659 <= _421;
        else
            if (_3658)
                _3659 <= _3609;
    end
    assign _3651 = _3619 == _2968;
    assign _3652 = _3616 & _3651;
    always @(posedge _387) begin
        if (_385)
            _3653 <= _421;
        else
            if (_3652)
                _3653 <= _3609;
    end
    assign _3645 = _3619 == _2962;
    assign _3646 = _3616 & _3645;
    always @(posedge _387) begin
        if (_385)
            _3647 <= _421;
        else
            if (_3646)
                _3647 <= _3609;
    end
    assign _3639 = _3619 == _2956;
    assign _3640 = _3616 & _3639;
    always @(posedge _387) begin
        if (_385)
            _3641 <= _421;
        else
            if (_3640)
                _3641 <= _3609;
    end
    assign _3633 = _3619 == _2950;
    assign _3634 = _3616 & _3633;
    always @(posedge _387) begin
        if (_385)
            _3635 <= _421;
        else
            if (_3634)
                _3635 <= _3609;
    end
    assign _3627 = _3619 == _2417;
    assign _3628 = _3616 & _3627;
    always @(posedge _387) begin
        if (_385)
            _3629 <= _421;
        else
            if (_3628)
                _3629 <= _3609;
    end
    assign _4548 = _3619 + _2417;
    assign _4549 = _3616 ? _4548 : _3619;
    assign _255 = _4549;
    always @(posedge _387) begin
        if (_385)
            _3619 <= _2415;
        else
            _3619 <= _255;
    end
    assign _3621 = _3619 == _2415;
    assign _3622 = _3616 & _3621;
    assign f_pkt_pd0 = _1012 ? _4037 : g_byte_0;
    assign _4556 = _1094 & _1173;
    assign _4557 = _4556 ? f_pkt_pd1 : _4554;
    assign _4555 = _4551 ? f_pkt_pd1 : _4554;
    assign _4558 = _1177 ? _4557 : _4555;
    assign _256 = _4558;
    always @(posedge _387) begin
        if (_385)
            _4554 <= _421;
        else
            _4554 <= _256;
    end
    assign f_pkt_pd1 = _1125 ? _4024 : g_byte;
    assign _4594 = _1094 ? _4554 : f_pkt_pd1;
    assign _4566 = _4565 ? _1520 : _4563;
    assign _4564 = _4560 ? _1520 : _4563;
    assign _4567 = _2067 ? _4566 : _4564;
    assign _257 = _4567;
    always @(posedge _387) begin
        if (_385)
            _4563 <= _421;
        else
            _4563 <= _257;
    end
    assign _4584 = _1520[6:0];
    assign _4585 = { _4584,
                     _4581 };
    assign _4582 = _1520[7:1];
    assign _4580 = _1240[7:7];
    assign _4579 = _1240[6:6];
    assign _4578 = _1240[5:5];
    assign _4577 = _1240[4:4];
    assign _4576 = _1240[3:3];
    assign _4575 = _1240[2:2];
    assign _4574 = _1240[1:1];
    assign _4573 = _1240[0:0];
    assign _4571 = _1606[102:100];
    assign _4570 = _1600[102:100];
    assign _4569 = _1594[102:100];
    assign _4568 = _1236[102:100];
    always @* begin
        case (f_winner)
        0:
            _4572 <= _4568;
        1:
            _4572 <= _4569;
        2:
            _4572 <= _4570;
        default:
            _4572 <= _4571;
        endcase
    end
    always @* begin
        case (_4572)
        0:
            _4581 <= _4573;
        1:
            _4581 <= _4574;
        2:
            _4581 <= _4575;
        3:
            _4581 <= _4576;
        4:
            _4581 <= _4577;
        5:
            _4581 <= _4578;
        6:
            _4581 <= _4579;
        default:
            _4581 <= _4580;
        endcase
    end
    assign _4583 = { _4581,
                     _4582 };
    always @* begin
        case (_2054)
        0:
            _4586 <= _1520;
        1:
            _4586 <= _4583;
        2:
            _4586 <= _4585;
        default:
            _4586 <= _1520;
        endcase
    end
    assign _4587 = _2040 ? _4586 : _1520;
    assign _258 = _4587;
    always @(posedge _387) begin
        if (_385)
            _1520 <= _421;
        else
            _1520 <= _258;
    end
    assign _4565 = _1209 & f_eng_push;
    assign _4591 = _4565 ? _1209 : _2175;
    assign _4559 = ~ _1209;
    assign _4560 = _4559 & f_eng_push;
    assign _4589 = _4560 ? _2177 : _1209;
    assign _2051 = _1606[97:96];
    assign _2050 = _1600[97:96];
    assign _2049 = _1594[97:96];
    assign _2048 = _1236[97:96];
    always @* begin
        case (f_winner)
        0:
            _2052 <= _2048;
        1:
            _2052 <= _2049;
        2:
            _2052 <= _2050;
        default:
            _2052 <= _2051;
        endcase
    end
    assign _2054 = _1220 ? _3132 : _2052;
    assign _2056 = _2054 == _2404;
    assign _2057 = _2040 & _2056;
    always @(posedge _387) begin
        if (_385)
            f_eng_push <= _2175;
        else
            f_eng_push <= _2057;
    end
    assign _2066 = _1209 | f_eng_push;
    assign _2063 = _1094 | _1173;
    assign _2064 = ~ _2063;
    assign _2062 = ~ _1060;
    assign _2065 = _2062 & _2064;
    assign _2067 = _2065 & _2066;
    assign _4592 = _2067 ? _4591 : _4589;
    assign _259 = _4592;
    always @(posedge _387) begin
        if (_385)
            _1209 <= _2175;
        else
            _1209 <= _259;
    end
    assign _4593 = _1209 ? _4563 : _1520;
    assign _4595 = _1177 ? _4594 : _4593;
    assign _4596 = _1060 ? f_pkt_pd0 : _4595;
    assign _260 = _4596;
    assign _261 = _260;
    assign _263 = host_tx_data;
    assign _3609 = _319 ? _261 : _263;
    always @(posedge _387) begin
        if (_385)
            _3623 <= _421;
        else
            if (_3622)
                _3623 <= _3609;
    end
    assign _4602 = _3608 + _2417;
    assign _4599 = ~ _1523;
    assign _2168 = ~ _314;
    assign _2169 = _300 & _2168;
    assign _2170 = ~ _2169;
    assign _2171 = _2167 & _2170;
    assign _2152 = ~ _371;
    assign _2153 = _373 & _2152;
    assign _2154 = ~ _2153;
    assign _2155 = _2151 & _2154;
    assign _2172 = _2155 | _2171;
    assign _2137 = _2133 == _2489;
    assign _2132 = _1589[28:27];
    assign _2130 = _1606[95:94];
    assign _2129 = _1600[95:94];
    assign _2128 = _1594[95:94];
    assign _2127 = _1236[95:94];
    always @* begin
        case (f_winner)
        0:
            _2131 <= _2127;
        1:
            _2131 <= _2128;
        2:
            _2131 <= _2129;
        default:
            _2131 <= _2130;
        endcase
    end
    assign _2133 = _1220 ? _2132 : _2131;
    assign _2135 = _2133 == _2488;
    assign _2138 = _2135 | _2137;
    assign _4597 = _2040 & _2138;
    assign _4598 = _4597 | _2172;
    assign _264 = _4598;
    assign _4600 = _264 & _4599;
    assign _4603 = _4600 ? _4602 : _3608;
    assign _265 = _4603;
    always @(posedge _387) begin
        if (_385)
            _3608 <= _2415;
        else
            _3608 <= _265;
    end
    always @* begin
        case (_3608)
        0:
            _3810 <= _3623;
        1:
            _3810 <= _3629;
        2:
            _3810 <= _3635;
        3:
            _3810 <= _3641;
        4:
            _3810 <= _3647;
        5:
            _3810 <= _3653;
        6:
            _3810 <= _3659;
        7:
            _3810 <= _3665;
        8:
            _3810 <= _3671;
        9:
            _3810 <= _3677;
        10:
            _3810 <= _3683;
        11:
            _3810 <= _3689;
        12:
            _3810 <= _3695;
        13:
            _3810 <= _3701;
        14:
            _3810 <= _3707;
        15:
            _3810 <= _3713;
        16:
            _3810 <= _3719;
        17:
            _3810 <= _3725;
        18:
            _3810 <= _3731;
        19:
            _3810 <= _3737;
        20:
            _3810 <= _3743;
        21:
            _3810 <= _3749;
        22:
            _3810 <= _3755;
        23:
            _3810 <= _3761;
        24:
            _3810 <= _3767;
        25:
            _3810 <= _3773;
        26:
            _3810 <= _3779;
        27:
            _3810 <= _3785;
        28:
            _3810 <= _3791;
        29:
            _3810 <= _3797;
        30:
            _3810 <= _3803;
        default:
            _3810 <= _3809;
        endcase
    end
    assign _4323 = ~ _314;
    assign _4324 = _300 & _4323;
    assign _4325 = _4324 ? _254 : _3810;
    assign _266 = _4118;
    assign _2164 = ~ _266;
    assign _2162 = ~ _314;
    assign _2163 = _300 & _2162;
    assign _2165 = _2163 ? _2164 : _1523;
    assign _4327 = _2165 ? _1083 : _4325;
    assign _4022 = g_byte[7:1];
    assign _4023 = { _944,
                     _4022 };
    assign _4020 = g_byte[6:0];
    assign _4021 = { _4020,
                     _944 };
    assign _4024 = _269 ? _4023 : _4021;
    assign _4608 = _1119 ? _4024 : _4607;
    assign _4609 = _1110 ? _4608 : _4607;
    assign _4610 = _1095 ? _4609 : _4607;
    assign _4611 = _953 ? _4607 : _4610;
    assign _4604 = g_data_left ? _4328 : g_byte;
    assign _4605 = _926 ? g_byte : _4604;
    assign _4606 = _1152 ? _4605 : g_byte;
    assign _4607 = _1144 ? _4606 : g_byte;
    assign _4612 = _896 ? _4611 : _4607;
    assign _267 = _4612;
    always @(posedge _387) begin
        if (_385)
            g_byte <= _421;
        else
            g_byte <= _267;
    end
    assign _4328 = _2160 ? _4327 : g_byte;
    assign _4329 = _4328[0:0];
    assign _4337 = { _4329,
                     _4330,
                     _4331,
                     _4332,
                     _4333,
                     _4334,
                     _4335,
                     _4336 };
    assign _269 = host_lane1_lsb_first;
    assign _4338 = _269 ? _4328 : _4337;
    assign _4339 = _4338[0:0];
    assign _4620 = g_bitpos + _699;
    assign _4621 = _1119 ? _4620 : _4618;
    assign _4622 = _1110 ? _4621 : _4618;
    assign _4623 = _1095 ? _4622 : _4618;
    assign _4624 = _953 ? _4618 : _4623;
    assign _4614 = g_bitpos + _699;
    assign _4615 = g_data_left ? _4614 : g_bitpos;
    assign _4616 = _926 ? g_bitpos : _4615;
    assign _4617 = _1152 ? _4616 : g_bitpos;
    assign _4618 = _1144 ? _4617 : g_bitpos;
    assign _4625 = _896 ? _4624 : _4618;
    assign _4627 = _710 ? _658 : _4625;
    assign _270 = _4627;
    always @(posedge _387) begin
        if (_385)
            g_bitpos <= _658;
        else
            g_bitpos <= _270;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4347 <= _4339;
        1:
            _4347 <= _4340;
        2:
            _4347 <= _4341;
        3:
            _4347 <= _4342;
        4:
            _4347 <= _4343;
        5:
            _4347 <= _4344;
        6:
            _4347 <= _4345;
        default:
            _4347 <= _4346;
        endcase
    end
    assign _272 = host_lane1_crc_inv;
    assign _274 = host_lane1_init;
    assign _4680 = g_crc[30:0];
    assign _4682 = { _4680,
                     _2175 };
    assign _4673 = g_crc[31:31];
    assign _4674 = _944 ^ _4673;
    assign _4676 = _4674 ? _283 : _2532;
    assign _4670 = g_crc[30:0];
    assign _4672 = { _4670,
                     _2175 };
    assign _4677 = _4672 ^ _4676;
    assign _276 = host_lane1_len_pos;
    assign _4666 = g_cnt[5:0];
    assign _4667 = _4666 < _276;
    assign _4668 = ~ _4667;
    assign _4661 = g_cnt[15:6];
    assign _4663 = _4661 == _2456;
    assign _4664 = ~ _4663;
    assign _278 = host_lane1_crc_resid;
    assign _4660 = ~ _278;
    assign _4665 = _4660 | _4664;
    assign _4669 = _4665 | _4668;
    assign _4678 = _4669 ? _4677 : _4659;
    assign _4679 = _1110 ? _4678 : _4659;
    assign _280 = host_lane1_crc_width;
    assign _4637 = g_left - _3485;
    assign _4638 = _3462 ? _4637 : _4635;
    assign _4639 = _1095 ? _4638 : _4635;
    assign _4640 = _953 ? _4635 : _4639;
    assign _4631 = g_left - _3485;
    assign _4632 = g_data_left ? g_left : _4631;
    assign _4633 = _926 ? g_left : _4632;
    assign _4634 = _1152 ? _4633 : g_left;
    assign _4635 = _1144 ? _4634 : g_left;
    assign _4641 = _896 ? _4640 : _4635;
    assign _4642 = _4629 ? _280 : _4641;
    assign _4644 = _710 ? _3604 : _4642;
    assign _281 = _4644;
    always @(posedge _387) begin
        if (_385)
            g_left <= _3604;
        else
            g_left <= _281;
    end
    assign _1150 = g_left == _3604;
    assign _1151 = ~ _1150;
    assign _3460 = ~ g_data_left;
    assign _3459 = _896 & _1095;
    assign _3461 = _3459 & _3460;
    assign _3462 = _3461 & _1151;
    assign _4683 = _3462 ? _4682 : _4679;
    assign _1095 = ~ _926;
    assign _4684 = _1095 ? _4683 : _4659;
    assign _4685 = _953 ? _4659 : _4684;
    assign _283 = host_lane1_poly;
    assign _4651 = g_crc[31:31];
    assign _4652 = _4349 ^ _4651;
    assign _4654 = _4652 ? _283 : _2532;
    assign _4648 = g_crc[30:0];
    assign _4650 = { _4648,
                     _2175 };
    assign _4655 = _4650 ^ _4654;
    assign _4645 = g_crc[30:0];
    assign _4647 = { _4645,
                     _2175 };
    assign _4656 = g_data_left ? _4655 : _4647;
    assign _4657 = _926 ? g_crc : _4656;
    assign _4658 = _1152 ? _4657 : g_crc;
    assign _4659 = _1144 ? _4658 : g_crc;
    assign _4686 = _896 ? _4685 : _4659;
    assign _4687 = _710 ? _274 : _4686;
    assign _4689 = _708 ? _2532 : _4687;
    assign _284 = _4689;
    always @(posedge _387) begin
        if (_385)
            g_crc <= _2532;
        else
            g_crc <= _284;
    end
    assign _3466 = g_crc[31:31];
    assign _3467 = _3466 ^ _272;
    assign _4348 = g_data_left ? _4347 : _3467;
    assign _4349 = _926 ? _950 : _4348;
    assign _4690 = _1152 ? _4349 : g_last;
    assign _4691 = _1144 ? _4690 : g_last;
    assign _4693 = _896 ? _4692 : _4691;
    assign _4695 = _710 ? _2177 : _4693;
    assign _285 = _4695;
    always @(posedge _387) begin
        if (_385)
            g_last <= vdd;
        else
            g_last <= _285;
    end
    assign _949 = ~ g_last;
    assign _946 = _292 == _2488;
    assign _950 = _946 ? _949 : gnd;
    assign _4697 = _308 == _2488;
    assign _4698 = _4697 ? _728 : g_prev;
    assign _4699 = _896 ? _4698 : g_prev;
    assign _4701 = _710 ? _2177 : _4699;
    assign _286 = _4701;
    always @(posedge _387) begin
        if (_385)
            g_prev <= vdd;
        else
            g_prev <= _286;
    end
    assign _943 = _728 == g_prev;
    assign _4702 = _825 ? _728 : _939;
    assign _4703 = _896 ? _939 : _4702;
    assign _287 = _4703;
    always @(posedge _387) begin
        if (_385)
            _939 <= _2175;
        else
            _939 <= _287;
    end
    assign _935 = ~ _825;
    assign _4705 = _825 ? _2177 : _933;
    assign _4707 = _896 ? _2175 : _4705;
    assign _4709 = _710 ? _2175 : _4707;
    assign _288 = _4709;
    always @(posedge _387) begin
        if (_385)
            _933 <= _2175;
        else
            _933 <= _288;
    end
    assign _929 = ~ _310;
    assign _930 = _739 & _929;
    assign _934 = _930 & _933;
    assign _936 = _934 & _935;
    assign _940 = _936 ? _939 : _728;
    assign _928 = _308 == _2488;
    assign _944 = _928 ? _943 : _940;
    assign _951 = _944 == _950;
    assign _952 = ~ _951;
    assign _953 = _926 & _952;
    assign _4720 = _953 ? _4715 : _4719;
    assign _4711 = g_cnt + _5343;
    assign _4712 = g_data_left ? _4711 : g_cnt;
    assign _4713 = _926 ? g_cnt : _4712;
    assign _4714 = _1152 ? _4713 : g_cnt;
    assign _4715 = _1144 ? _4714 : g_cnt;
    assign _4721 = _896 ? _4720 : _4715;
    assign _4723 = _710 ? _2022 : _4721;
    assign _289 = _4723;
    always @(posedge _387) begin
        if (_385)
            g_cnt <= _2022;
        else
            g_cnt <= _289;
    end
    assign g_data_left = g_cnt < _1108;
    assign _1145 = _926 | g_data_left;
    assign _1152 = _1145 | _1151;
    assign _4740 = _1152 ? _4739 : g_run;
    assign _4741 = _1144 ? _4740 : g_run;
    assign _4759 = _896 ? _4758 : _4741;
    assign _4761 = _710 ? _658 : _4759;
    assign _290 = _4761;
    always @(posedge _387) begin
        if (_385)
            g_run <= _658;
        else
            g_run <= _290;
    end
    assign _925 = g_run == _221;
    assign _292 = host_lane1_stuff;
    assign _920 = _292 == _3132;
    assign _921 = ~ _920;
    assign _926 = _921 & _925;
    assign _2156 = ~ _926;
    assign _2157 = _2156 & g_data_left;
    assign _2160 = _2157 & _2159;
    assign _892 = ~ _886;
    assign _893 = _889 & _892;
    always @(posedge _387) begin
        if (_385)
            _889 <= _2175;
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
            _886 <= _2175;
        else
            _886 <= _883;
    end
    assign _891 = _886 & _890;
    assign _296 = host_lane1_clk_edge;
    assign _894 = _296 ? _893 : _891;
    assign _1140 = g_ph == _2022;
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
    assign _2161 = _1144 & _2160;
    assign _2167 = _2161 & _2166;
    assign _4762 = ~ _314;
    assign _4763 = _300 & _4762;
    assign _4764 = _4763 & _2167;
    assign _4768 = _4764 ? _2175 : _4766;
    assign _4490 = _368 == _2239;
    assign _4770 = _4490 ? _2175 : _4768;
    assign _4503 = _368 == _661;
    assign _4501 = _368 == _2238;
    assign _4504 = _4501 | _4503;
    assign _4505 = _4504 | _394;
    assign _4772 = _4505 ? _2175 : _4770;
    assign _297 = _4772;
    always @(posedge _387) begin
        if (_385)
            _4118 <= _2175;
        else
            _4118 <= _297;
    end
    assign _4774 = _4118 | _4773;
    assign _298 = _4774;
    assign _1129 = ~ _314;
    assign _300 = host_pkt1_en;
    assign _1130 = _300 & _1129;
    assign _1131 = _737 & _1130;
    assign _1132 = _1131 & _298;
    assign _4377 = _737 & _735;
    assign _4376 = _715 | _745;
    assign _4378 = _4376 | _4377;
    assign _4379 = _4378 | _1132;
    assign _4381 = _4379 & _4380;
    assign _4785 = _4381 ? _4784 : g_ph;
    assign _4787 = _710 ? _2022 : _4785;
    assign _301 = _4787;
    always @(posedge _387) begin
        if (_385)
            g_ph <= _2022;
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
            _780 <= _2175;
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
    assign _828 = { _2175,
                    _827 };
    always @(posedge _387) begin
        if (_385)
            _831 <= _2022;
        else
            _831 <= _828;
    end
    assign _833 = { gnd,
                    _831,
                    _2488 };
    assign _834 = _833[18:18];
    assign _835 = ~ _834;
    assign _837 = { _835,
                    _836 };
    assign _842 = _837 < _841;
    assign _4788 = _842 | _849;
    assign _4789 = _825 & _4788;
    assign _4794 = _4789 ? _4793 : _4792;
    assign _4796 = _710 ? _2175 : _4794;
    assign _302 = _4796;
    always @(posedge _387) begin
        if (_385)
            g_hoff <= _2175;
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
    assign _751 = { _2175,
                    _750 };
    assign _752 = { _658,
                    _751 };
    assign _753 = _752[16:0];
    assign _755 = { _753,
                    _3132 };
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
    assign _745 = g_mode == _2404;
    assign _746 = _715 | _745;
    assign _743 = _735 & _739;
    assign _747 = _743 & _746;
    assign _825 = _747 & _824;
    assign _843 = _825 & _842;
    assign _845 = _843 & _844;
    assign _871 = _845 ? _870 : _869;
    assign _739 = _308 == _2489;
    assign _740 = ~ _739;
    assign _737 = g_mode == _2488;
    assign _741 = _737 | _740;
    assign _734 = ~ _310;
    always @(posedge _387) begin
        if (_385)
            _731 <= _2175;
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
            _728 <= _2175;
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
    assign _903 = _308 == _2489;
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
    assign _4806 = _911 ? _3132 : _4804;
    assign _4858 = _896 ? _4857 : _4806;
    assign _1127 = _368 == _2238;
    assign _4860 = _1127 ? _3132 : _4858;
    assign _4629 = _368 == _2237;
    assign _4867 = _4629 ? _4866 : _4860;
    assign _710 = _368 == _2239;
    assign _4874 = _710 ? _4873 : _4867;
    assign _707 = _368 == _661;
    assign _708 = _707 | _394;
    assign _4876 = _708 ? _3132 : _4874;
    assign _315 = _4876;
    always @(posedge _387) begin
        if (_385)
            g_mode <= _3132;
        else
            g_mode <= _315;
    end
    assign _715 = g_mode == _2489;
    assign _716 = _715 & _314;
    assign _896 = _716 & _895;
    assign _1096 = _896 & _1095;
    assign _1110 = _1096 & g_data_left;
    assign _1119 = _1110 & _1118;
    assign _1125 = _1119 & _1124;
    assign _1170 = _1125 | _1169;
    assign _1173 = _1170 & _1172;
    assign _4550 = ~ _1094;
    assign _4551 = _4550 & _1173;
    assign _4878 = _4551 ? _2177 : _1094;
    assign _4881 = _1177 ? _4880 : _4878;
    assign _316 = _4881;
    always @(posedge _387) begin
        if (_385)
            _1094 <= _2175;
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
            _1056 <= _2175;
        else
            _1056 <= _1053;
    end
    assign _1011 = g_bitpos_0 == _2237;
    assign _1012 = _1006 & _1011;
    assign _1057 = _1012 | _1056;
    assign _1060 = _1057 & _1059;
    assign _3592 = _1060 | _1177;
    assign _318 = host_rx_to_tx;
    assign _3593 = _318 & _3592;
    assign _319 = _3593;
    assign _3614 = _319 | _3613;
    assign _3616 = _3614 & _3615;
    assign _4882 = _3616 ^ _4600;
    assign _4888 = _4882 ? _4887 : _320;
    always @(posedge _387) begin
        if (_385)
            _4891 <= _3604;
        else
            _4891 <= _4888;
    end
    assign _320 = _4891;
    assign _1523 = _320 == _3604;
    assign _2146 = ~ _371;
    assign _2147 = _373 & _2146;
    assign _2149 = _2147 ? _2148 : _1523;
    assign _4159 = _2149 ? _1083 : _4157;
    assign _4035 = g_byte_0[7:1];
    assign _4036 = { _689,
                     _4035 };
    assign _4033 = g_byte_0[6:0];
    assign _4034 = { _4033,
                     _689 };
    assign _4037 = _323 ? _4036 : _4034;
    assign _4896 = _1006 ? _4037 : _4895;
    assign _4897 = _997 ? _4896 : _4895;
    assign _4898 = _982 ? _4897 : _4895;
    assign _4899 = _698 ? _4895 : _4898;
    assign _4892 = g_data_left_0 ? _4160 : g_byte_0;
    assign _4893 = _671 ? g_byte_0 : _4892;
    assign _4894 = _1039 ? _4893 : g_byte_0;
    assign _4895 = _1031 ? _4894 : g_byte_0;
    assign _4900 = _641 ? _4899 : _4895;
    assign _321 = _4900;
    always @(posedge _387) begin
        if (_385)
            g_byte_0 <= _421;
        else
            g_byte_0 <= _321;
    end
    assign _4160 = _2144 ? _4159 : g_byte_0;
    assign _4161 = _4160[0:0];
    assign _4169 = { _4161,
                     _4162,
                     _4163,
                     _4164,
                     _4165,
                     _4166,
                     _4167,
                     _4168 };
    assign _323 = host_lane0_lsb_first;
    assign _4170 = _323 ? _4160 : _4169;
    assign _4171 = _4170[0:0];
    assign _4908 = g_bitpos_0 + _699;
    assign _325 = host_lane0_skip;
    assign _1002 = g_cnt_0[5:0];
    assign _1003 = _1002 < _325;
    assign _1004 = ~ _1003;
    assign _998 = g_cnt_0[15:6];
    assign _1000 = _998 == _2456;
    assign _1001 = ~ _1000;
    assign _1005 = _1001 | _1004;
    assign _1006 = _997 & _1005;
    assign _4909 = _1006 ? _4908 : _4906;
    assign _4910 = _997 ? _4909 : _4906;
    assign _4911 = _982 ? _4910 : _4906;
    assign _4912 = _698 ? _4906 : _4911;
    assign _4902 = g_bitpos_0 + _699;
    assign _4903 = g_data_left_0 ? _4902 : g_bitpos_0;
    assign _4904 = _671 ? g_bitpos_0 : _4903;
    assign _4905 = _1039 ? _4904 : g_bitpos_0;
    assign _4906 = _1031 ? _4905 : g_bitpos_0;
    assign _4913 = _641 ? _4912 : _4906;
    assign _4915 = _448 ? _658 : _4913;
    assign _326 = _4915;
    always @(posedge _387) begin
        if (_385)
            g_bitpos_0 <= _658;
        else
            g_bitpos_0 <= _326;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4179 <= _4171;
        1:
            _4179 <= _4172;
        2:
            _4179 <= _4173;
        3:
            _4179 <= _4174;
        4:
            _4179 <= _4175;
        5:
            _4179 <= _4176;
        6:
            _4179 <= _4177;
        default:
            _4179 <= _4178;
        endcase
    end
    assign _328 = host_lane0_crc_inv;
    assign _330 = host_lane0_init;
    assign _4968 = g_crc_0[30:0];
    assign _4970 = { _4968,
                     _2175 };
    assign _4961 = g_crc_0[31:31];
    assign _4962 = _689 ^ _4961;
    assign _4964 = _4962 ? _339 : _2532;
    assign _4958 = g_crc_0[30:0];
    assign _4960 = { _4958,
                     _2175 };
    assign _4965 = _4960 ^ _4964;
    assign _332 = host_lane0_len_pos;
    assign _4954 = g_cnt_0[5:0];
    assign _4955 = _4954 < _332;
    assign _4956 = ~ _4955;
    assign _4949 = g_cnt_0[15:6];
    assign _4951 = _4949 == _2456;
    assign _4952 = ~ _4951;
    assign _334 = host_lane0_crc_resid;
    assign _4948 = ~ _334;
    assign _4953 = _4948 | _4952;
    assign _4957 = _4953 | _4956;
    assign _4966 = _4957 ? _4965 : _4947;
    assign _983 = _641 & _982;
    assign _997 = _983 & g_data_left_0;
    assign _4967 = _997 ? _4966 : _4947;
    assign _336 = host_lane0_crc_width;
    assign _4925 = g_left_0 - _3485;
    assign _4926 = _3538 ? _4925 : _4923;
    assign _4927 = _982 ? _4926 : _4923;
    assign _4928 = _698 ? _4923 : _4927;
    assign _4919 = g_left_0 - _3485;
    assign _4920 = g_data_left_0 ? g_left_0 : _4919;
    assign _4921 = _671 ? g_left_0 : _4920;
    assign _4922 = _1039 ? _4921 : g_left_0;
    assign _4923 = _1031 ? _4922 : g_left_0;
    assign _4929 = _641 ? _4928 : _4923;
    assign _4930 = _4917 ? _336 : _4929;
    assign _4932 = _448 ? _3604 : _4930;
    assign _337 = _4932;
    always @(posedge _387) begin
        if (_385)
            g_left_0 <= _3604;
        else
            g_left_0 <= _337;
    end
    assign _1037 = g_left_0 == _3604;
    assign _1038 = ~ _1037;
    assign _3536 = ~ g_data_left_0;
    assign _3535 = _641 & _982;
    assign _3537 = _3535 & _3536;
    assign _3538 = _3537 & _1038;
    assign _4971 = _3538 ? _4970 : _4967;
    assign _982 = ~ _671;
    assign _4972 = _982 ? _4971 : _4947;
    assign _4973 = _698 ? _4947 : _4972;
    assign _339 = host_lane0_poly;
    assign _4939 = g_crc_0[31:31];
    assign _4940 = _4181 ^ _4939;
    assign _4942 = _4940 ? _339 : _2532;
    assign _4936 = g_crc_0[30:0];
    assign _4938 = { _4936,
                     _2175 };
    assign _4943 = _4938 ^ _4942;
    assign _4933 = g_crc_0[30:0];
    assign _4935 = { _4933,
                     _2175 };
    assign _4944 = g_data_left_0 ? _4943 : _4935;
    assign _4945 = _671 ? g_crc_0 : _4944;
    assign _4946 = _1039 ? _4945 : g_crc_0;
    assign _4947 = _1031 ? _4946 : g_crc_0;
    assign _4974 = _641 ? _4973 : _4947;
    assign _4975 = _448 ? _330 : _4974;
    assign _4977 = _446 ? _2532 : _4975;
    assign _340 = _4977;
    always @(posedge _387) begin
        if (_385)
            g_crc_0 <= _2532;
        else
            g_crc_0 <= _340;
    end
    assign _3542 = g_crc_0[31:31];
    assign _3543 = _3542 ^ _328;
    assign _4180 = g_data_left_0 ? _4179 : _3543;
    assign _4181 = _671 ? _695 : _4180;
    assign _4978 = _1039 ? _4181 : g_last_0;
    assign _4979 = _1031 ? _4978 : g_last_0;
    assign _4981 = _641 ? _4980 : _4979;
    assign _4983 = _448 ? _2177 : _4981;
    assign _341 = _4983;
    always @(posedge _387) begin
        if (_385)
            g_last_0 <= vdd;
        else
            g_last_0 <= _341;
    end
    assign _694 = ~ g_last_0;
    assign _691 = _348 == _2488;
    assign _695 = _691 ? _694 : gnd;
    assign _4985 = _362 == _2488;
    assign _4986 = _4985 ? _469 : g_prev_0;
    assign _4987 = _641 ? _4986 : g_prev_0;
    assign _4989 = _448 ? _2177 : _4987;
    assign _342 = _4989;
    always @(posedge _387) begin
        if (_385)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _342;
    end
    assign _688 = _469 == g_prev_0;
    assign _4990 = _570 ? _469 : _684;
    assign _4991 = _641 ? _684 : _4990;
    assign _343 = _4991;
    always @(posedge _387) begin
        if (_385)
            _684 <= _2175;
        else
            _684 <= _343;
    end
    assign _680 = ~ _570;
    assign _4993 = _570 ? _2177 : _678;
    assign _4995 = _641 ? _2175 : _4993;
    assign _4997 = _448 ? _2175 : _4995;
    assign _344 = _4997;
    always @(posedge _387) begin
        if (_385)
            _678 <= _2175;
        else
            _678 <= _344;
    end
    assign _674 = ~ _366;
    assign _675 = _480 & _674;
    assign _679 = _675 & _678;
    assign _681 = _679 & _680;
    assign _685 = _681 ? _684 : _469;
    assign _673 = _362 == _2488;
    assign _689 = _673 ? _688 : _685;
    assign _696 = _689 == _695;
    assign _697 = ~ _696;
    assign _698 = _671 & _697;
    assign _5008 = _698 ? _5003 : _5007;
    assign _4999 = g_cnt_0 + _5343;
    assign _5000 = g_data_left_0 ? _4999 : g_cnt_0;
    assign _5001 = _671 ? g_cnt_0 : _5000;
    assign _5002 = _1039 ? _5001 : g_cnt_0;
    assign _5003 = _1031 ? _5002 : g_cnt_0;
    assign _5009 = _641 ? _5008 : _5003;
    assign _5011 = _448 ? _2022 : _5009;
    assign _345 = _5011;
    always @(posedge _387) begin
        if (_385)
            g_cnt_0 <= _2022;
        else
            g_cnt_0 <= _345;
    end
    assign g_data_left_0 = g_cnt_0 < _995;
    assign _1032 = _671 | g_data_left_0;
    assign _1039 = _1032 | _1038;
    assign _5028 = _1039 ? _5027 : g_run_0;
    assign _5029 = _1031 ? _5028 : g_run_0;
    assign _5047 = _641 ? _5046 : _5029;
    assign _5049 = _448 ? _658 : _5047;
    assign _346 = _5049;
    always @(posedge _387) begin
        if (_385)
            g_run_0 <= _658;
        else
            g_run_0 <= _346;
    end
    assign _670 = g_run_0 == _197;
    assign _348 = host_lane0_stuff;
    assign _665 = _348 == _3132;
    assign _666 = ~ _665;
    assign _671 = _666 & _670;
    assign _2140 = ~ _671;
    assign _2141 = _2140 & g_data_left_0;
    assign _2144 = _2141 & _2143;
    assign _637 = ~ _631;
    assign _638 = _634 & _637;
    always @(posedge _387) begin
        if (_385)
            _634 <= _2175;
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
            _631 <= _2175;
        else
            _631 <= _628;
    end
    assign _636 = _631 & _635;
    assign _352 = host_lane0_clk_edge;
    assign _639 = _352 ? _638 : _636;
    assign _1027 = g_ph_0 == _2022;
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
    assign _2145 = _1031 & _2144;
    assign _2151 = _2145 & _2150;
    assign _5050 = ~ _371;
    assign _5051 = _373 & _5050;
    assign _5052 = _5051 & _2151;
    assign _5056 = _5052 ? _2175 : _5054;
    assign _5058 = _4308 ? _2175 : _5056;
    assign _5060 = _4306 ? _2175 : _5058;
    assign _353 = _5060;
    always @(posedge _387) begin
        if (_385)
            _4095 <= _2175;
        else
            _4095 <= _353;
    end
    assign _5062 = _4095 | _5061;
    assign _354 = _5062;
    assign _1016 = ~ _371;
    assign _1017 = _373 & _1016;
    assign _1018 = _478 & _1017;
    assign _1019 = _1018 & _354;
    assign _4209 = _478 & _476;
    assign _4208 = _453 | _486;
    assign _4210 = _4208 | _4209;
    assign _4211 = _4210 | _1019;
    assign _4213 = _4211 & _4212;
    assign _5073 = _4213 ? _5072 : g_ph_0;
    assign _5075 = _448 ? _2022 : _5073;
    assign _355 = _5075;
    always @(posedge _387) begin
        if (_385)
            g_ph_0 <= _2022;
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
            _524 <= _2175;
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
    assign _573 = { _2175,
                    _572 };
    always @(posedge _387) begin
        if (_385)
            _576 <= _2022;
        else
            _576 <= _573;
    end
    assign _578 = { gnd,
                    _576,
                    _2488 };
    assign _579 = _578[18:18];
    assign _580 = ~ _579;
    assign _582 = { _580,
                    _581 };
    assign _587 = _582 < _586;
    assign _5076 = _587 | _594;
    assign _5077 = _570 & _5076;
    assign _5082 = _5077 ? _5081 : _5080;
    assign _5084 = _448 ? _2175 : _5082;
    assign _358 = _5084;
    always @(posedge _387) begin
        if (_385)
            g_hoff_0 <= _2175;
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
    assign _492 = { _2175,
                    _491 };
    assign _493 = { _658,
                    _492 };
    assign _494 = _493[16:0];
    assign _496 = { _494,
                    _3132 };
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
    assign _486 = g_mode_0 == _2404;
    assign _487 = _453 | _486;
    assign _484 = _476 & _480;
    assign _488 = _484 & _487;
    assign _570 = _488 & _569;
    assign _588 = _570 & _587;
    assign _590 = _588 & _589;
    assign _616 = _590 ? _615 : _614;
    assign _362 = host_lane0_code;
    assign _480 = _362 == _2489;
    assign _481 = ~ _480;
    assign _482 = _478 | _481;
    assign _475 = ~ _366;
    always @(posedge _387) begin
        if (_385)
            _472 <= _2175;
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
            _469 <= _2175;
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
    assign _453 = g_mode_0 == _2489;
    assign _454 = _453 & _371;
    assign _641 = _454 & _640;
    assign _5146 = _641 ? _5145 : _5094;
    assign _1014 = _368 == _660;
    assign _5148 = _1014 ? _3132 : _5146;
    assign _4917 = _368 == _2243;
    assign _5155 = _4917 ? _5154 : _5148;
    assign _448 = _368 == _699;
    assign _5162 = _448 ? _5161 : _5155;
    assign _445 = _368 == _661;
    assign _446 = _445 | _394;
    assign _5164 = _446 ? _3132 : _5162;
    assign _367 = _5164;
    always @(posedge _387) begin
        if (_385)
            g_mode_0 <= _3132;
        else
            g_mode_0 <= _367;
    end
    assign _478 = g_mode_0 == _2488;
    assign _2188 = _478 | _453;
    assign _4308 = _368 == _699;
    assign _5170 = _4308 ? _2177 : _4090;
    assign _4304 = _368 == _661;
    assign _3182 = _1606[90:88];
    assign _3181 = _1600[90:88];
    assign _3180 = _1594[90:88];
    assign _3179 = _1236[90:88];
    always @* begin
        case (f_winner)
        0:
            _3183 <= _3179;
        1:
            _3183 <= _3180;
        2:
            _3183 <= _3181;
        default:
            _3183 <= _3182;
        endcase
    end
    assign _1606 = _1235[511:400];
    assign _3175 = _1606[87:87];
    assign _1600 = _1235[399:288];
    assign _3174 = _1600[87:87];
    assign _3173 = _1594[87:87];
    assign _3172 = _1236[87:87];
    always @* begin
        case (f_winner)
        0:
            _3176 <= _3172;
        1:
            _3176 <= _3173;
        2:
            _3176 <= _3174;
        default:
            _3176 <= _3175;
        endcase
    end
    assign _5165 = ~ _3176;
    assign _5166 = _2039 & _5165;
    assign _5168 = _5166 ? _3183 : _658;
    assign _368 = _5168;
    assign _4302 = _368 == _660;
    assign _4305 = _4302 | _4304;
    assign _4306 = _4305 | _394;
    assign _5172 = _4306 ? _2175 : _5170;
    assign _369 = _5172;
    always @(posedge _387) begin
        if (_385)
            _4090 <= _2175;
        else
            _4090 <= _369;
    end
    assign _371 = host_lane0_dir;
    assign _4086 = ~ _371;
    assign _373 = host_pkt0_en;
    assign _4087 = _373 & _4086;
    assign _4091 = _4087 & _4090;
    assign _4092 = _4091 & _2188;
    assign _4097 = _4092 & _4096;
    assign _4102 = _4097 & _4101;
    assign f_pkt_tx_req0 = _4102 & _2345;
    assign _4309 = f_pkt_tx_req0 | _4105;
    assign _4084 = ~ _2293;
    assign _2297 = f_fetch_rd | f_sweeping;
    assign _2301 = _2297 | f_store_we;
    assign _4083 = ~ _2301;
    assign _4085 = _4083 & _4084;
    assign f_pkt_g0 = _4085 & _4309;
    assign _5173 = f_pkt_g0 & _4105;
    assign _5175 = _5173 | _5174;
    assign _5177 = _5175 | _5176;
    assign _375 = host_spec_locs_we;
    assign f_spec_we = _375 & _2192;
    assign _5179 = f_spec_we ? _2175 : _5177;
    assign _376 = _5179;
    always @(posedge _387) begin
        if (_385)
            _2293 <= _2175;
        else
            _2293 <= _376;
    end
    assign f_rmw_go = _2293 & _2302;
    assign _4481 = f_rmw_go ? _4480 : _4479;
    assign _5180 = _4481[11:4];
    assign _2299 = ~ f_sweeping;
    assign _378 = host_rec_we;
    assign _2298 = _378 & _2192;
    assign f_store_we = _2298 & _2299;
    assign _5181 = f_store_we ? _174 : _5180;
    assign _5183 = f_sweeping ? _5182 : _5181;
    assign _2295 = f_beat < _661;
    assign f_fetch_rd = f_in_fetch & _2295;
    assign _5186 = f_fetch_rd ? _5185 : _5183;
    assign _5272 = _5271[_5186];
    always @(posedge _387) begin
        if (_5278)
            _5279 <= _5272;
    end
    assign _379 = _5279;
    assign _1280 = f_beat == _661;
    assign _1281 = f_in_fetch & _1280;
    assign _1282 = _1281 ? _379 : _1225;
    assign _1295 = { _1282,
                     _1286,
                     _1290,
                     _1294 };
    assign _1643 = _1295[287:176];
    assign _1644 = _1643[41:26];
    assign _1645 = { gnd,
                     _1644 };
    assign _1687 = _1645 + _1686;
    always @(posedge _387) begin
        if (_385)
            _1690 <= _1979;
        else
            _1690 <= _1687;
    end
    assign gnd = 1'b0;
    assign _1642 = { gnd,
                     _1639 };
    assign _1691 = _1642 < _1690;
    assign _1692 = ~ _1691;
    assign _1696 = _1692 | _1695;
    assign _1705 = _1696 & _1704;
    assign _5307 = _1274 + _5343;
    assign _5303 = _1274 == _2441;
    assign _5304 = ~ _5303;
    assign _5305 = _5301 & _5304;
    assign _5308 = _5305 ? _5307 : _1274;
    assign _5287 = _5286[2:2];
    assign _5288 = _2040 & _5287;
    assign _5310 = _5288 ? _2022 : _5308;
    assign _5312 = _2270 ? _2022 : _5310;
    assign _380 = _5312;
    always @(posedge _387) begin
        if (_385)
            _1274 <= _2022;
        else
            _1274 <= _380;
    end
    assign _5324 = _1271 + _5343;
    assign _5320 = _1271 == _2441;
    assign _5321 = ~ _5320;
    assign _5299 = 9'b111111111;
    assign _5300 = _5292 == _5299;
    assign _5297 = 6'b111111;
    assign _5296 = _5292[5:0];
    assign _5298 = _5296 == _5297;
    assign _5291 = 9'b000000000;
    assign _5313 = 9'b000000001;
    assign _5314 = _5292 + _5313;
    assign _5316 = _2270 ? _5291 : _5314;
    assign _381 = _5316;
    always @(posedge _387) begin
        if (_385)
            _5292 <= _5291;
        else
            _5292 <= _381;
    end
    assign _5293 = _5292[2:0];
    assign _5295 = _5293 == _2237;
    assign _5289 = _1589[63:62];
    always @* begin
        case (_5289)
        0:
            _5301 <= vdd;
        1:
            _5301 <= _5295;
        2:
            _5301 <= _5298;
        default:
            _5301 <= _5300;
        endcase
    end
    assign _5322 = _5301 & _5321;
    assign _5325 = _5322 ? _5324 : _1271;
    assign _5317 = _5286[1:1];
    assign _5318 = _2040 & _5317;
    assign _5327 = _5318 ? _2022 : _5325;
    assign _5329 = _2270 ? _2022 : _5327;
    assign _382 = _5329;
    always @(posedge _387) begin
        if (_385)
            _1271 <= _2022;
        else
            _1271 <= _382;
    end
    assign _1638 = _1594[25:24];
    always @* begin
        case (_1638)
        0:
            _1639 <= _1268;
        1:
            _1639 <= _1271;
        2:
            _1639 <= _1274;
        default:
            _1639 <= _1274;
        endcase
    end
    assign _1641 = _1639 == _2441;
    assign _1709 = _1641 ? _1708 : _1705;
    always @(posedge _387) begin
        if (_385)
            _1256 <= _421;
        else
            _1256 <= _1240;
    end
    assign f_chg_now = _1240 ^ _1256;
    assign _5331 = _1212 == _2489;
    assign _5333 = _5331 ? _421 : _1253;
    assign _5330 = _1212 == _2488;
    assign _5334 = _5330 ? f_changed_all : _5333;
    assign _5336 = _2270 ? _421 : _5334;
    assign _383 = _5336;
    always @(posedge _387) begin
        if (_385)
            _1253 <= _421;
        else
            _1253 <= _383;
    end
    assign f_changed_all = _1253 | f_chg_now;
    assign _1632 = f_changed_all & f_chgmask1;
    assign _1634 = _1632 == _421;
    assign _1635 = ~ _1634;
    assign f_chgmask1 = _1594[23:16];
    assign _1631 = f_chgmask1 == _421;
    assign _1636 = _1631 | _1635;
    assign _1625 = _1594[7:0];
    assign _1623 = _1594[15:8];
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
    assign _1624 = _1240 ^ _1623;
    assign _1626 = _1624 & _1625;
    assign _1628 = _1626 == _421;
    assign _1594 = _1235[287:176];
    assign f_valid1 = _1594[111:111];
    assign _1629 = f_valid1 & _1628;
    assign _1637 = _1629 & _1636;
    assign _1710 = _1637 & _1709;
    assign _1715 = _1710 & _1714;
    assign _1754 = _1715 & _1753;
    assign _1755 = f_in_eval & _1754;
    assign _1759 = _1755 & _1758;
    assign f_fire1 = _1759 & _1621;
    assign _2045 = f_fire1 ? _2488 : _2043;
    assign f_winner = f_fire0 ? _3132 : _2045;
    always @* begin
        case (f_winner)
        0:
            _5284 <= _5280;
        1:
            _5284 <= _5281;
        2:
            _5284 <= _5282;
        default:
            _5284 <= _5283;
        endcase
    end
    assign _5286 = _1220 ? _5285 : _5284;
    assign _5337 = _5286[0:0];
    assign _1219 = f_beat == _661;
    assign f_in_fetch = _1212 == _2488;
    assign _1220 = f_in_fetch & _1219;
    assign _2040 = _1220 | _2039;
    assign _5338 = _2040 & _5337;
    assign _5347 = _5338 ? _2022 : _5345;
    assign _5349 = _2270 ? _2022 : _5347;
    assign _390 = _5349;
    always @(posedge _387) begin
        if (_385)
            _1268 <= _2022;
        else
            _1268 <= _390;
    end
    assign _2384 = _1589[33:32];
    always @* begin
        case (_2384)
        0:
            _2385 <= _1268;
        1:
            _2385 <= _1271;
        2:
            _2385 <= _1274;
        default:
            _2385 <= _1274;
        endcase
    end
    assign _2383 = _1589[49:34];
    assign _2386 = _2383 < _2385;
    assign _1589 = _1235[63:0];
    assign _2381 = _1589[31:31];
    assign _2379 = ~ _2039;
    assign _2380 = f_in_eval & _2379;
    assign _2382 = _2380 & _2381;
    assign _2387 = _2382 & _2386;
    assign _2392 = _2387 & _2391;
    assign _2400 = _2392 | f_unexp_now;
    assign f_viol_now = _2400 | f_amb_now;
    assign _5355 = f_viol_now ? _5354 : f_beat;
    assign _5358 = _2039 ? _5357 : _5355;
    assign _5351 = _1212 == _2489;
    assign _5359 = _5351 ? _5358 : f_beat;
    assign _5350 = _1212 == _2488;
    assign _5362 = _5350 ? _5361 : _5359;
    assign _5364 = _2270 ? _658 : _5362;
    assign _391 = _5364;
    always @(posedge _387) begin
        if (_385)
            f_beat <= _658;
        else
            f_beat <= _391;
    end
    assign _5367 = f_beat == _661;
    assign _5368 = _5367 ? _379 : _1225;
    assign _5365 = _1212 == _2488;
    assign _5369 = _5365 ? _5368 : _1225;
    assign _392 = _5369;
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
    assign _1534 = _1507 & _1533;
    assign _1578 = _1534 & _1577;
    assign f_in_eval = _1212 == _2489;
    assign _1579 = f_in_eval & _1578;
    assign _1588 = _1579 & _1587;
    assign f_fire0 = _1588 & _1621;
    assign _1761 = f_fire0 | f_fire1;
    assign _1900 = _1761 | f_fire2;
    assign _2039 = _1900 | f_fire3;
    assign _5388 = _2039 ? _5387 : _5385;
    assign _5373 = _1212 == _2404;
    assign _5375 = _5373 ? _3132 : _1212;
    assign _5371 = _1212 == _2489;
    assign _5389 = _5371 ? _5388 : _5375;
    assign _5370 = _1212 == _2488;
    assign _5392 = _5370 ? _5391 : _5389;
    assign _394 = host_stop;
    assign _5394 = _394 ? _3132 : _5392;
    assign _5396 = _2270 ? _2488 : _5394;
    assign _395 = _5396;
    always @(posedge _387) begin
        if (_385)
            _1212 <= _3132;
        else
            _1212 <= _395;
    end
    assign _2192 = _1212 == _3132;
    assign _397 = host_verify;
    assign _3289 = _397 & _2192;
    assign _3291 = _3289 & _3290;
    assign _5398 = _3291 ? _2177 : f_sweeping;
    assign _5408 = f_sweeping ? _5407 : _5398;
    assign _398 = _5408;
    always @(posedge _387) begin
        if (_385)
            f_sweeping <= _2175;
        else
            f_sweeping <= _398;
    end
    assign _5421 = f_sweeping ? _5420 : _5414;
    assign _399 = _5421;
    always @(posedge _387) begin
        if (_385)
            f_image_valid <= _2175;
        else
            f_image_valid <= _399;
    end
    assign _401 = host_start;
    assign _2269 = _401 & f_image_valid;
    assign _2270 = _2269 & _2215;
    assign _5445 = _2270 ? _421 : _5443;
    assign _402 = _5445;
    always @(posedge _387) begin
        if (_385)
            f_pout <= _421;
        else
            f_pout <= _402;
    end
    assign _3214 = f_pout[7:7];
    assign _404 = host_pin_src;
    assign _3210 = _404[23:21];
    always @* begin
        case (_3210)
        0:
            _3221 <= _3214;
        1:
            _3221 <= f_lane0_out;
        2:
            _3221 <= _3215;
        3:
            _3221 <= _3216;
        4:
            _3221 <= _3218;
        5:
            _3221 <= f_lane1_out;
        6:
            _3221 <= _3219;
        default:
            _3221 <= _3220;
        endcase
    end
    assign _3285 = { _3221,
                     _3230,
                     _3239,
                     _3248,
                     _3257,
                     _3266,
                     _3275,
                     _3284 };
    assign _5447 = _3285 & _5446;
    assign pins_out = _5447;
    assign pins_oe = _3288;
    assign st_running = _3145;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2106;
    assign st_accepting = _3144;
    assign st_taken = _3142;
    assign st_taken_edge = _3139;
    assign st_viol = _3136;
    assign st_viol_kind = _3133;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1064;
    assign st_tx_empty = _1523;
    assign st_rx_data = _3128;
    assign st_rx_empty = _2919;
    assign st_vlog_data = _2917;
    assign st_vlog_empty = _2428;
    assign st_cov_rdata = _2540;
    assign st_irq = _2432;
    assign st_halted_viol = _2365;
    assign st_rx_overflow = _2358;
    assign st_vlog_overflow = _2280;
    assign st_cov_overrun = _2273;
    assign st_host_err = _2256;
    assign st_host_err_cause = _2261;
    assign st_lane_active = _2189;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2176;
    assign st_drops = _2126;
    assign st_lane_status = _981;
    assign st_pkt_busy = _184;
    assign st_pkt_rdata = _422;
    assign st_pkt_cnt = _416;
    assign st_spec_locs = _409;

endmodule
