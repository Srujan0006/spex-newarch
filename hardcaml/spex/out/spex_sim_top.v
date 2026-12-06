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

    wire [23:0] _429;
    wire [7:0] _434;
    wire [7:0] _456;
    wire [7:0] _3;
    reg [7:0] _435;
    wire [2:0] _671;
    wire [2:0] _712;
    wire [2:0] _713;
    wire [2:0] _674;
    wire [2:0] _673;
    wire [2:0] _675;
    wire [2:0] _676;
    wire [2:0] _714;
    wire [2:0] _716;
    wire [2:0] _718;
    wire [2:0] _6;
    reg [2:0] _672;
    wire [7:0] _993;
    wire [2:0] _968;
    wire [2:0] _930;
    wire [2:0] _931;
    wire [2:0] _969;
    wire [2:0] _971;
    wire [2:0] _973;
    wire [2:0] _7;
    reg [2:0] _927;
    wire [7:0] _983;
    wire [15:0] _994;
    wire [7:0] _1100;
    wire [7:0] _1101;
    wire [7:0] _1096;
    wire _1097;
    wire _1098;
    wire _1089;
    wire _1086;
    wire _1087;
    wire _1083;
    wire _1080;
    wire _1081;
    wire _1082;
    wire _1084;
    wire _1088;
    wire _1090;
    wire _1079;
    wire _1091;
    wire _1092;
    wire _1099;
    wire [7:0] _1102;
    wire [7:0] _1104;
    wire [7:0] _9;
    reg [7:0] _1095;
    wire [7:0] _1216;
    wire _1212;
    wire _1213;
    wire _1204;
    wire _1201;
    wire _1202;
    wire _1198;
    wire _1195;
    wire _1196;
    wire _1197;
    wire _1199;
    wire _1203;
    wire _1205;
    wire _1078;
    wire _1193;
    wire _1194;
    wire _1206;
    wire _1207;
    wire _1214;
    wire [7:0] _1217;
    wire [7:0] _1219;
    wire [7:0] _10;
    reg [7:0] _1210;
    wire [7:0] _2200;
    wire _2196;
    wire _2197;
    wire _2190;
    wire _2191;
    wire _2198;
    wire [7:0] _2201;
    wire [7:0] _2203;
    wire [7:0] _11;
    reg [7:0] _2194;
    wire [7:0] _2215;
    wire _2211;
    wire _2212;
    wire _2213;
    wire [7:0] _2216;
    wire [7:0] _2218;
    wire [7:0] _12;
    reg [7:0] _2209;
    wire [7:0] _2242;
    wire _2238;
    wire _2239;
    wire _2240;
    wire [7:0] _2243;
    wire _14;
    wire [7:0] _2245;
    wire [7:0] _15;
    reg [7:0] _2236;
    wire [39:0] _2246;
    wire _2295;
    wire _2297;
    wire _2259;
    wire _2293;
    wire _2298;
    wire _2300;
    wire _17;
    reg _2296;
    wire [1:0] _2309;
    wire [2:0] _2382;
    wire [2:0] _2384;
    wire [2:0] _22;
    reg [2:0] _2381;
    wire _2377;
    wire [2:0] _2367;
    wire [2:0] _2363;
    wire [2:0] _2364;
    wire [2:0] _2368;
    wire [2:0] _2359;
    wire [2:0] _2358;
    wire [2:0] _2360;
    wire [2:0] _2357;
    wire [2:0] _2361;
    wire [2:0] _2369;
    wire _2345;
    wire _2341;
    wire _2342;
    wire _2343;
    wire _2344;
    wire _2346;
    wire _2354;
    wire _2336;
    wire _2337;
    wire _2338;
    wire _2328;
    wire _2329;
    wire [1:0] _25;
    wire _2326;
    wire _2327;
    wire _2330;
    wire _2339;
    wire _2322;
    wire _2318;
    wire _2323;
    wire _2316;
    wire _27;
    wire _2315;
    wire _2317;
    wire _2324;
    wire _2313;
    wire _2310;
    wire _2314;
    wire _2325;
    wire _2340;
    wire _2355;
    wire [2:0] _2370;
    wire _2372;
    wire _2373;
    wire _2378;
    wire _2386;
    wire _29;
    wire _2388;
    wire _30;
    reg _2376;
    wire _2231;
    wire _2232;
    wire _2223;
    wire _2233;
    wire _2395;
    wire _2397;
    wire _32;
    reg _2393;
    wire _2206;
    wire _2402;
    wire _2404;
    wire _34;
    reg _2400;
    wire _2443;
    wire f_pkt_drop1;
    wire _36;
    wire _2467;
    wire f_pkt_drop0;
    wire _37;
    wire _2474;
    wire _2472;
    wire _2188;
    wire _2181;
    wire _2189;
    wire _1191;
    wire _1187;
    wire _1192;
    wire _2469;
    wire _38;
    wire _2470;
    wire _2471;
    wire _2473;
    wire _2475;
    wire _2480;
    wire _2482;
    wire _39;
    reg _2478;
    wire _2486;
    wire _2487;
    wire _2492;
    wire _43;
    wire _2494;
    wire _2496;
    wire _44;
    reg _2490;
    wire _2525;
    wire _2527;
    wire _2523;
    wire _2529;
    wire _2530;
    wire _2531;
    wire _2498;
    wire _2532;
    wire _2534;
    wire _45;
    reg _2485;
    wire _2549;
    wire [4:0] _47;
    wire [5:0] _2542;
    wire _2543;
    wire _2544;
    wire _49;
    wire _2545;
    wire [4:0] _2537;
    wire [4:0] _2535;
    wire [4:0] _51;
    wire _2536;
    wire [4:0] _2538;
    wire [5:0] _2539;
    wire _2540;
    wire _2541;
    wire _2546;
    wire _2550;
    wire _2551;
    wire _2552;
    wire _2654;
    wire _2653;
    wire _2655;
    wire [31:0] _2652;
    wire _2646;
    wire _2644;
    wire _2642;
    wire _54;
    wire _2641;
    wire _2643;
    wire _2645;
    wire f_host_cov_we;
    wire _2648;
    wire [11:0] _2635;
    wire _2632;
    wire _2633;
    wire [11:0] _2634;
    wire _2636;
    wire [11:0] _2637;
    wire [11:0] _2638;
    wire [11:0] _2624;
    wire [11:0] _2585;
    wire [11:0] _2582;
    wire [12:0] _2579;
    wire [9:0] _2576;
    wire [12:0] _2577;
    wire [12:0] _2578;
    reg [2:0] _2553;
    wire [2:0] _55;
    reg [2:0] _2573;
    wire [12:0] _2574;
    wire [12:0] _2559;
    wire [12:0] _2558;
    wire [15:0] _2554;
    wire _2557;
    wire [12:0] _2560;
    wire [12:0] _56;
    reg [12:0] _2569;
    wire _2575;
    wire [12:0] _2580;
    wire [12:0] _2566;
    wire _2581;
    wire [11:0] _2584;
    wire [15:0] _2561;
    wire _2562;
    wire _57;
    reg _2565;
    wire [11:0] _2586;
    wire [11:0] _58;
    reg [11:0] _2625;
    wire [11:0] _2589;
    reg [1:0] _2555;
    reg [15:0] _2556;
    wire [15:0] _2587;
    wire _2588;
    wire [11:0] _2591;
    wire [11:0] _59;
    reg [11:0] _2622;
    wire _2626;
    wire _2627;
    wire [11:0] _2628;
    wire [11:0] _2619;
    wire _2629;
    wire [11:0] _2630;
    wire _2618;
    wire [11:0] _2631;
    wire [7:0] _2614;
    wire [1:0] _2609;
    wire [1:0] _2608;
    wire _2593;
    wire _2592;
    wire _2594;
    wire _60;
    reg _2607;
    wire [1:0] _2610;
    wire [6:0] _2604;
    wire [8:0] _2611;
    wire [7:0] _2602;
    wire [8:0] _2603;
    wire [8:0] _2612;
    wire _2613;
    wire [7:0] _2616;
    wire [31:0] _2639;
    wire [31:0] _62;
    wire [31:0] _2640;
    reg [31:0] _2649[0:255];
    wire [7:0] _63;
    reg [7:0] _2600;
    wire [7:0] _2227;
    wire [7:0] _64;
    reg [7:0] _2230;
    wire [7:0] _66;
    wire [7:0] _2597;
    wire _2595;
    wire _68;
    wire _2219;
    wire _2596;
    wire _69;
    reg _2222;
    wire _70;
    reg _2321;
    wire [7:0] _2601;
    wire [31:0] _2650;
    reg [31:0] _2656;
    wire [31:0] _71;
    wire _2657;
    wire _2658;
    wire [31:0] _2660;
    wire _3210;
    wire _3211;
    wire [47:0] _3208;
    reg [47:0] _3212;
    wire _3204;
    wire _3205;
    reg [47:0] _3206;
    wire _3198;
    wire _3199;
    reg [47:0] _3200;
    wire _3192;
    wire _3193;
    reg [47:0] _3194;
    wire _3186;
    wire _3187;
    reg [47:0] _3188;
    wire _3180;
    wire _3181;
    reg [47:0] _3182;
    wire _3174;
    wire _3175;
    reg [47:0] _3176;
    wire [2:0] _2667;
    wire [2:0] _2668;
    wire [2:0] _74;
    reg [2:0] _2665;
    wire _3168;
    wire _3169;
    wire [2:0] _3135;
    wire [28:0] _2676;
    wire [28:0] _2675;
    wire [28:0] _2678;
    wire [28:0] _2679;
    wire [2:0] _2672;
    wire _2674;
    wire [28:0] _2680;
    wire [28:0] _75;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3133;
    wire [2:0] _2698;
    wire _2694;
    wire _2695;
    wire _2692;
    wire _2696;
    wire [2:0] _2699;
    wire _2689;
    wire _2690;
    wire _2687;
    wire _2686;
    wire _2688;
    wire _2691;
    wire [2:0] _2701;
    wire _2682;
    wire [2:0] _2702;
    wire [2:0] _76;
    reg [2:0] _2685;
    wire _3124;
    wire [2:0] _3126;
    wire [2:0] _2719;
    wire _2715;
    wire _2716;
    wire _2713;
    wire _2717;
    wire [2:0] _2720;
    wire _2710;
    wire _2711;
    wire _2708;
    wire _2707;
    wire _2709;
    wire _2712;
    wire [2:0] _2722;
    wire _2703;
    wire [2:0] _2723;
    wire [2:0] _77;
    reg [2:0] _2706;
    wire _3121;
    wire [2:0] _3123;
    wire [2:0] _3127;
    wire [2:0] _2740;
    wire _2736;
    wire _2737;
    wire _2734;
    wire _2738;
    wire [2:0] _2741;
    wire _2731;
    wire _2732;
    wire _2729;
    wire _2728;
    wire _2730;
    wire _2733;
    wire [2:0] _2743;
    wire _2724;
    wire [2:0] _2744;
    wire [2:0] _78;
    reg [2:0] _2727;
    wire _3117;
    wire [2:0] _3119;
    wire [2:0] _2761;
    wire _2757;
    wire _2758;
    wire _2755;
    wire _2759;
    wire [2:0] _2762;
    wire _2752;
    wire _2753;
    wire _2750;
    wire _2749;
    wire _2751;
    wire _2754;
    wire [2:0] _2764;
    wire _2745;
    wire [2:0] _2765;
    wire [2:0] _79;
    reg [2:0] _2748;
    wire _3114;
    wire [2:0] _3116;
    wire [2:0] _3120;
    wire [2:0] _3128;
    wire [2:0] _2782;
    wire _2778;
    wire _2779;
    wire _2776;
    wire _2780;
    wire [2:0] _2783;
    wire _2773;
    wire _2774;
    wire _2771;
    wire _2770;
    wire _2772;
    wire _2775;
    wire [2:0] _2785;
    wire _2766;
    wire [2:0] _2786;
    wire [2:0] _80;
    reg [2:0] _2769;
    wire _3109;
    wire [2:0] _3111;
    wire [2:0] _2803;
    wire _2799;
    wire _2800;
    wire _2797;
    wire _2801;
    wire [2:0] _2804;
    wire _2794;
    wire _2795;
    wire _2792;
    wire _2791;
    wire _2793;
    wire _2796;
    wire [2:0] _2806;
    wire _2787;
    wire [2:0] _2807;
    wire [2:0] _81;
    reg [2:0] _2790;
    wire _3106;
    wire [2:0] _3108;
    wire [2:0] _3112;
    wire [2:0] _2824;
    wire _2820;
    wire _2821;
    wire _2818;
    wire _2822;
    wire [2:0] _2825;
    wire _2815;
    wire _2816;
    wire _2813;
    wire _2812;
    wire _2814;
    wire _2817;
    wire [2:0] _2827;
    wire _2808;
    wire [2:0] _2828;
    wire [2:0] _82;
    reg [2:0] _2811;
    wire _3102;
    wire [2:0] _3104;
    wire [2:0] _2845;
    wire _2841;
    wire _2842;
    wire _2839;
    wire _2843;
    wire [2:0] _2846;
    wire _2836;
    wire _2837;
    wire _2834;
    wire _2833;
    wire _2835;
    wire _2838;
    wire [2:0] _2848;
    wire _2829;
    wire [2:0] _2849;
    wire [2:0] _83;
    reg [2:0] _2832;
    wire _3099;
    wire [2:0] _3101;
    wire [2:0] _3105;
    wire [2:0] _3113;
    wire [2:0] _3129;
    wire _3094;
    wire _3093;
    wire _3095;
    wire _3091;
    wire _3090;
    wire _3092;
    wire _3096;
    wire _3087;
    wire _3086;
    wire _3088;
    wire _3084;
    wire _3083;
    wire _3085;
    wire _3089;
    wire _3097;
    wire [2:0] _3130;
    wire [2:0] _2867;
    wire _2863;
    wire _2864;
    wire _2861;
    wire _2865;
    wire [2:0] _2868;
    wire _2858;
    wire _2859;
    wire _2857;
    wire _2860;
    wire [2:0] _2870;
    wire _2851;
    wire [2:0] _2856;
    wire _2850;
    wire [2:0] _2871;
    wire [2:0] _84;
    reg [2:0] _2854;
    wire _3072;
    wire _3071;
    wire _3073;
    wire [2:0] _3075;
    wire [2:0] _2889;
    wire _2885;
    wire _2886;
    wire _2883;
    wire _2887;
    wire [2:0] _2890;
    wire _2880;
    wire _2881;
    wire _2879;
    wire _2882;
    wire [2:0] _2892;
    wire _2873;
    wire [2:0] _2878;
    wire _2872;
    wire [2:0] _2893;
    wire [2:0] _85;
    reg [2:0] _2876;
    wire _3067;
    wire _3066;
    wire _3068;
    wire [2:0] _3070;
    wire _3076;
    wire [2:0] _3077;
    wire [2:0] _2911;
    wire _2907;
    wire _2908;
    wire _2905;
    wire _2909;
    wire [2:0] _2912;
    wire _2902;
    wire _2903;
    wire _2901;
    wire _2904;
    wire [2:0] _2914;
    wire _2895;
    wire [2:0] _2900;
    wire _2894;
    wire [2:0] _2915;
    wire [2:0] _86;
    reg [2:0] _2898;
    wire _3060;
    wire _3059;
    wire _3061;
    wire [2:0] _3063;
    wire [2:0] _2933;
    wire _2929;
    wire _2930;
    wire _2927;
    wire _2931;
    wire [2:0] _2934;
    wire _2924;
    wire _2925;
    wire _2923;
    wire _2926;
    wire [2:0] _2936;
    wire _2917;
    wire [2:0] _2922;
    wire _2916;
    wire [2:0] _2937;
    wire [2:0] _87;
    reg [2:0] _2920;
    wire _3055;
    wire _3054;
    wire _3056;
    wire [2:0] _3058;
    wire _3064;
    wire [2:0] _3065;
    wire _3078;
    wire [2:0] _3079;
    wire [2:0] _2955;
    wire _2951;
    wire _2952;
    wire _2949;
    wire _2953;
    wire [2:0] _2956;
    wire _2946;
    wire _2947;
    wire _2945;
    wire _2948;
    wire [2:0] _2958;
    wire _2939;
    wire [2:0] _2944;
    wire _2938;
    wire [2:0] _2959;
    wire [2:0] _88;
    reg [2:0] _2942;
    wire _3046;
    wire _3045;
    wire _3047;
    wire [2:0] _3049;
    wire [2:0] _2977;
    wire _2973;
    wire _2974;
    wire _2971;
    wire _2975;
    wire [2:0] _2978;
    wire _2968;
    wire _2969;
    wire _2967;
    wire _2970;
    wire [2:0] _2980;
    wire _2961;
    wire [2:0] _2966;
    wire _2960;
    wire [2:0] _2981;
    wire [2:0] _89;
    reg [2:0] _2964;
    wire _3041;
    wire _3040;
    wire _3042;
    wire [2:0] _3044;
    wire _3050;
    wire [2:0] _3051;
    wire [2:0] _2999;
    wire _2995;
    wire _2996;
    wire _2993;
    wire _2997;
    wire [2:0] _3000;
    wire _2990;
    wire _2991;
    wire _2989;
    wire _2992;
    wire [2:0] _3002;
    wire _2983;
    wire [2:0] _2988;
    wire _2982;
    wire [2:0] _3003;
    wire [2:0] _90;
    reg [2:0] _2986;
    wire _3034;
    wire _3033;
    wire _3035;
    wire [2:0] _3037;
    wire [2:0] _3021;
    wire _3017;
    wire _3018;
    wire _3015;
    wire _3019;
    wire [2:0] _3022;
    wire _3012;
    wire _3013;
    wire _3011;
    wire _3014;
    wire [2:0] _3024;
    wire _3005;
    wire [2:0] _3010;
    wire _3004;
    wire [2:0] _3025;
    wire [2:0] _91;
    reg [2:0] _3008;
    wire _3029;
    wire _3028;
    wire _3030;
    wire [2:0] _3032;
    wire _3038;
    wire [2:0] _3039;
    wire _3052;
    wire [2:0] _3053;
    wire _3080;
    wire [2:0] _3081;
    wire [2:0] _3082;
    wire [2:0] _3131;
    wire [2:0] _3026;
    wire _3132;
    wire [28:0] _3134;
    wire [31:0] _3136;
    wire [47:0] _3140;
    reg [47:0] _3143;
    wire [47:0] _92;
    reg [47:0] _3170;
    wire [2:0] _3163;
    wire [3:0] _2547;
    wire [3:0] _3152;
    wire [3:0] _3153;
    wire [3:0] _3151;
    wire [3:0] _3154;
    wire [3:0] _2204;
    wire _2205;
    wire _2661;
    reg _3146;
    wire _93;
    wire _2662;
    wire _3149;
    wire [3:0] _3155;
    reg [3:0] _3158;
    wire [3:0] _94;
    wire _2548;
    wire _3147;
    wire _96;
    wire _3148;
    wire [2:0] _3164;
    wire [2:0] _97;
    reg [2:0] _3161;
    reg [47:0] _3213;
    wire [4:0] _3420;
    wire _3421;
    wire _3422;
    reg [7:0] _3423;
    wire [4:0] _3414;
    wire _3415;
    wire _3416;
    reg [7:0] _3417;
    wire [4:0] _3408;
    wire _3409;
    wire _3410;
    reg [7:0] _3411;
    wire [4:0] _3402;
    wire _3403;
    wire _3404;
    reg [7:0] _3405;
    wire [4:0] _3396;
    wire _3397;
    wire _3398;
    reg [7:0] _3399;
    wire [4:0] _3390;
    wire _3391;
    wire _3392;
    reg [7:0] _3393;
    wire [4:0] _3384;
    wire _3385;
    wire _3386;
    reg [7:0] _3387;
    wire [4:0] _3378;
    wire _3379;
    wire _3380;
    reg [7:0] _3381;
    wire [4:0] _3372;
    wire _3373;
    wire _3374;
    reg [7:0] _3375;
    wire [4:0] _3366;
    wire _3367;
    wire _3368;
    reg [7:0] _3369;
    wire [4:0] _3360;
    wire _3361;
    wire _3362;
    reg [7:0] _3363;
    wire [4:0] _3354;
    wire _3355;
    wire _3356;
    reg [7:0] _3357;
    wire [4:0] _3348;
    wire _3349;
    wire _3350;
    reg [7:0] _3351;
    wire [4:0] _3342;
    wire _3343;
    wire _3344;
    reg [7:0] _3345;
    wire [4:0] _3336;
    wire _3337;
    wire _3338;
    reg [7:0] _3339;
    wire [4:0] _3330;
    wire _3331;
    wire _3332;
    reg [7:0] _3333;
    wire [4:0] _3324;
    wire _3325;
    wire _3326;
    reg [7:0] _3327;
    wire [4:0] _3318;
    wire _3319;
    wire _3320;
    reg [7:0] _3321;
    wire [4:0] _3312;
    wire _3313;
    wire _3314;
    reg [7:0] _3315;
    wire [4:0] _3306;
    wire _3307;
    wire _3308;
    reg [7:0] _3309;
    wire [4:0] _3300;
    wire _3301;
    wire _3302;
    reg [7:0] _3303;
    wire [4:0] _3294;
    wire _3295;
    wire _3296;
    reg [7:0] _3297;
    wire [4:0] _3288;
    wire _3289;
    wire _3290;
    reg [7:0] _3291;
    wire [4:0] _3282;
    wire _3283;
    wire _3284;
    reg [7:0] _3285;
    wire [4:0] _3276;
    wire _3277;
    wire _3278;
    reg [7:0] _3279;
    wire [4:0] _3270;
    wire _3271;
    wire _3272;
    reg [7:0] _3273;
    wire [4:0] _3264;
    wire _3265;
    wire _3266;
    reg [7:0] _3267;
    wire [4:0] _3258;
    wire _3259;
    wire _3260;
    reg [7:0] _3261;
    wire [4:0] _3252;
    wire _3253;
    wire _3254;
    reg [7:0] _3255;
    wire [4:0] _3246;
    wire _3247;
    wire _3248;
    reg [7:0] _3249;
    wire _3241;
    wire _3242;
    reg [7:0] _3243;
    wire [4:0] _3222;
    wire [4:0] _3223;
    wire [4:0] _100;
    reg [4:0] _3220;
    wire _3235;
    wire _3236;
    reg [7:0] _3237;
    wire [4:0] _3230;
    wire [4:0] _3231;
    wire [4:0] _101;
    reg [4:0] _3228;
    reg [7:0] _3424;
    wire [31:0] _3425;
    wire [31:0] _3426;
    wire [31:0] _105;
    reg [31:0] ts_reg;
    wire [1:0] _3428;
    wire [1:0] _3137;
    wire [1:0] _3139;
    reg [1:0] _3429;
    reg _3432;
    reg [1:0] _3435;
    reg _3438;
    wire _3439;
    wire _3440;
    wire _3441;
    wire [7:0] _3582;
    wire [7:0] _3583;
    wire [7:0] _3463;
    wire [7:0] _3461;
    wire [7:0] _3460;
    wire [7:0] _3459;
    wire [7:0] _3458;
    reg [7:0] _3462;
    wire [7:0] _3464;
    wire [7:0] _3465;
    wire [7:0] _3456;
    wire [7:0] _3457;
    wire [7:0] _3466;
    wire [7:0] _3500;
    wire [7:0] _3501;
    wire [7:0] _3503;
    wire [7:0] _3505;
    wire [7:0] _115;
    reg [7:0] f_poe;
    wire [7:0] _3584;
    wire [7:0] _118;
    wire [7:0] _5722;
    wire _3579;
    wire _3578;
    wire _3576;
    wire _3577;
    wire _3575;
    wire _3574;
    wire _3573;
    wire [2:0] _3572;
    reg _3580;
    wire _3570;
    wire _3569;
    wire _3567;
    wire _3568;
    wire _3566;
    wire _3565;
    wire _3564;
    wire [2:0] _3563;
    reg _3571;
    wire _3561;
    wire _3560;
    wire _3558;
    wire _3559;
    wire _3557;
    wire _3556;
    wire _3555;
    wire [2:0] _3554;
    reg _3562;
    wire _3552;
    wire _3551;
    wire _3549;
    wire _3550;
    wire _3548;
    wire _3547;
    wire _3546;
    wire [2:0] _3545;
    reg _3553;
    wire _3543;
    wire _3542;
    wire _3540;
    wire _3541;
    wire _3539;
    wire _3538;
    wire _3537;
    wire [2:0] _3536;
    reg _3544;
    wire _3534;
    wire _3533;
    wire _3531;
    wire _3532;
    wire _3530;
    wire _3529;
    wire _3528;
    wire [2:0] _3527;
    reg _3535;
    wire _3525;
    wire _3524;
    wire _3522;
    wire _3523;
    wire _3521;
    wire _3520;
    wire _3519;
    wire [2:0] _3518;
    reg _3526;
    wire _3516;
    wire _3515;
    wire _3513;
    wire _3514;
    wire _3512;
    wire _3511;
    wire [2:0] _5714;
    wire _5711;
    wire [1:0] _5712;
    wire [3:0] _5713;
    wire [6:0] _5715;
    wire [7:0] _5716;
    wire [7:0] _5717;
    wire _3497;
    wire _3496;
    wire _3495;
    wire _3493;
    wire _3494;
    wire _3491;
    wire _3492;
    wire _3488;
    wire _3489;
    wire _3490;
    wire _3485;
    wire _3486;
    wire _3487;
    wire _3482;
    wire _3481;
    wire _3483;
    wire _3480;
    wire _3484;
    wire [7:0] _3498;
    wire _3467;
    wire _3473;
    wire [7:0] _3499;
    wire [7:0] _5709;
    wire [7:0] _5705;
    wire [7:0] _5703;
    wire [7:0] _5702;
    wire [7:0] _5701;
    wire [7:0] _5700;
    reg [7:0] _5704;
    wire [7:0] _5706;
    wire [7:0] _5707;
    wire [7:0] _3454;
    wire [7:0] _3452;
    wire [7:0] _3451;
    wire [7:0] _3450;
    wire [7:0] _3449;
    reg [7:0] _3453;
    wire [7:0] _3455;
    wire [7:0] _5698;
    wire [7:0] _5699;
    wire [7:0] _5708;
    wire [7:0] _5710;
    wire [7:0] _5718;
    wire _3443;
    wire _3444;
    wire _3445;
    wire [7:0] _5719;
    wire [6:0] _2333;
    wire _2334;
    wire [6:0] _2331;
    wire _2332;
    wire _2335;
    wire [31:0] _120;
    wire [31:0] _5691;
    wire [31:0] _3699;
    wire [30:0] _3697;
    wire [31:0] _3698;
    wire [31:0] _3700;
    wire [30:0] _3694;
    wire [31:0] _3695;
    wire [30:0] _3687;
    wire [31:0] _3688;
    wire [31:0] _3690;
    wire [30:0] _3684;
    wire [31:0] _3685;
    wire [30:0] _3677;
    wire [31:0] _3678;
    wire [31:0] _3680;
    wire [30:0] _3674;
    wire [31:0] _3675;
    wire [30:0] _3667;
    wire [31:0] _3668;
    wire [31:0] _3670;
    wire [30:0] _3664;
    wire [31:0] _3665;
    wire [30:0] _3657;
    wire [31:0] _3658;
    wire [31:0] _3660;
    wire [30:0] _3654;
    wire [31:0] _3655;
    wire [30:0] _3647;
    wire [31:0] _3648;
    wire [31:0] _3650;
    wire [30:0] _3644;
    wire [31:0] _3645;
    wire [30:0] _3637;
    wire [31:0] _3638;
    wire [31:0] _3640;
    wire [30:0] _3634;
    wire [31:0] _3635;
    wire [30:0] _3627;
    wire [31:0] _3628;
    wire [31:0] _3630;
    wire [30:0] _3624;
    wire [31:0] _3625;
    wire [7:0] _3618;
    wire [7:0] _3617;
    wire [7:0] _3616;
    wire [7:0] _3615;
    wire [7:0] _3614;
    wire [7:0] _3613;
    wire [7:0] _3612;
    wire [7:0] _3611;
    wire [7:0] _3610;
    wire [7:0] _3609;
    wire [7:0] _3608;
    wire [7:0] _3607;
    wire [7:0] _3606;
    wire [7:0] _3605;
    wire [7:0] _3604;
    wire [7:0] _3603;
    wire [12:0] _3600;
    wire [12:0] _3601;
    wire [3:0] _3602;
    reg [7:0] _3619;
    wire [23:0] _3599;
    wire [31:0] _3620;
    wire _3597;
    wire _3598;
    wire [31:0] _3702;
    wire [31:0] _3592;
    wire [31:0] _3703;
    wire [31:0] _121;
    reg [31:0] _3590;
    wire [31:0] _3621;
    wire _3622;
    wire [31:0] _3631;
    wire _3632;
    wire [31:0] _3641;
    wire _3642;
    wire [31:0] _3651;
    wire _3652;
    wire [31:0] _3661;
    wire _3662;
    wire [31:0] _3671;
    wire _3672;
    wire [31:0] _3681;
    wire _3682;
    wire [31:0] _3691;
    wire _3692;
    wire [31:0] _3701;
    wire [31:0] _5692;
    wire f_sw_match;
    wire _5694;
    wire _5696;
    wire _5685;
    wire _5686;
    wire _5688;
    wire _5690;
    wire f_sw_last;
    wire _5681;
    wire _123;
    wire _5675;
    wire _5676;
    wire _5677;
    wire _5678;
    wire _5683;
    wire _3586;
    wire [1:0] _5667;
    wire [1:0] _5663;
    wire [1:0] _2524;
    wire _5654;
    wire [1:0] _5656;
    wire _5653;
    wire [1:0] _5658;
    wire _5652;
    wire [1:0] _5660;
    wire [1:0] _5661;
    wire [7:0] _2137;
    wire _2139;
    wire _2130;
    wire [15:0] _2125;
    wire _2126;
    wire _2127;
    wire _2124;
    wire _2128;
    wire _2131;
    wire [3:0] _2121;
    wire _2123;
    wire _2132;
    wire _2119;
    wire _2115;
    wire _2116;
    wire _2113;
    wire _2117;
    wire _2120;
    wire _2111;
    wire [15:0] _2106;
    wire _2107;
    wire _2101;
    wire _2108;
    wire _2099;
    wire _2109;
    wire _2112;
    wire [1:0] _2098;
    reg _2133;
    wire _2097;
    wire _2134;
    wire _2090;
    wire _2089;
    wire _2091;
    wire _2092;
    wire _2093;
    wire [3:0] _2087;
    reg _2094;
    wire _2095;
    wire [15:0] _2082;
    wire _2084;
    wire [16:0] _2077;
    wire [15:0] _2073;
    wire [16:0] _2074;
    wire [16:0] _2075;
    reg [16:0] _2078;
    wire _2079;
    wire _2080;
    wire [15:0] _2069;
    wire _2071;
    wire [13:0] _2022;
    wire [16:0] _2062;
    wire [15:0] _2020;
    wire [16:0] _2021;
    wire [16:0] _2063;
    reg [16:0] _2066;
    wire [16:0] _2018;
    wire _2067;
    wire _2068;
    wire _2072;
    wire _2081;
    wire [1:0] _2014;
    reg [15:0] _2015;
    wire _2017;
    wire _2085;
    wire [7:0] _2008;
    wire _2010;
    wire _2011;
    wire _2007;
    wire _2012;
    wire [7:0] _2001;
    wire [7:0] _1999;
    wire [7:0] _2000;
    wire [7:0] _2002;
    wire _2004;
    wire _2005;
    wire _2013;
    wire _2086;
    wire _2096;
    wire _2135;
    wire _2136;
    wire _2140;
    wire f_fire3;
    wire [7:0] _1674;
    wire _1676;
    wire _1662;
    wire _1658;
    wire _1659;
    wire _1656;
    wire _1660;
    wire _1663;
    wire [3:0] _1653;
    wire _1655;
    wire _1664;
    wire _1648;
    wire _1644;
    wire _1645;
    wire _1642;
    wire _1646;
    wire _1649;
    wire _1640;
    wire [15:0] _1635;
    wire _1636;
    wire _1630;
    wire _1637;
    wire _1628;
    wire _1638;
    wire _1641;
    wire [1:0] _1627;
    reg _1665;
    wire _1626;
    wire _1666;
    wire _1578;
    wire _1577;
    wire _1579;
    wire _1583;
    wire _1584;
    wire [3:0] _1575;
    reg _1618;
    wire _1619;
    wire [15:0] _1570;
    wire _1572;
    wire [15:0] _1561;
    wire [16:0] _1562;
    wire [16:0] _1563;
    reg [16:0] _1566;
    wire _1567;
    wire _1568;
    wire [15:0] _1557;
    wire _1559;
    wire [16:0] _1550;
    wire [15:0] _1310;
    wire [16:0] _1311;
    wire [16:0] _1551;
    reg [16:0] _1554;
    wire [16:0] _1291;
    wire _1555;
    wire _1556;
    wire _1560;
    wire _1569;
    wire [1:0] _1278;
    reg [15:0] _1288;
    wire _1290;
    wire _1573;
    wire [7:0] _1272;
    wire _1274;
    wire _1275;
    wire _1263;
    wire _1276;
    wire [7:0] _1256;
    wire [7:0] _1254;
    wire [7:0] _1255;
    wire [7:0] _1257;
    wire _1259;
    wire [127:0] _1237;
    wire [2:0] _5637;
    wire [2:0] _5633;
    wire _5628;
    wire [2:0] _5630;
    wire [7:0] _2515;
    wire _2517;
    wire _2518;
    wire _2513;
    wire _2514;
    wire f_unexp_now;
    wire _3707;
    wire _3708;
    wire _3710;
    wire _3711;
    wire _3706;
    wire _3704;
    wire _3712;
    wire _124;
    reg _2510;
    wire _2511;
    wire [15:0] _5622;
    wire [15:0] _5618;
    wire [15:0] _5619;
    wire _5615;
    wire _5616;
    wire _5617;
    wire [15:0] _5620;
    wire [2:0] _4153;
    wire [2:0] _4151;
    wire [2:0] _4150;
    wire [2:0] _4149;
    wire [2:0] _4148;
    wire [7:0] _1993;
    wire _1995;
    wire _1986;
    wire _1982;
    wire _1983;
    wire _1980;
    wire _1984;
    wire _1987;
    wire [3:0] _1977;
    wire _1979;
    wire _1988;
    wire _1975;
    wire _1971;
    wire _1972;
    wire _1969;
    wire _1973;
    wire _1976;
    wire _1967;
    wire [15:0] _1962;
    wire _1963;
    wire _1957;
    wire _1964;
    wire _1955;
    wire _1965;
    wire _1968;
    wire [1:0] _1954;
    reg _1989;
    wire _1953;
    wire _1990;
    wire _1946;
    wire _1945;
    wire _1947;
    wire _1948;
    wire _1949;
    wire [3:0] _1943;
    reg _1950;
    wire _1951;
    wire [15:0] _1938;
    wire _1940;
    wire [15:0] _1929;
    wire [16:0] _1930;
    wire [16:0] _1931;
    reg [16:0] _1934;
    wire _1935;
    wire _1936;
    wire [15:0] _1925;
    wire _1927;
    wire [16:0] _1918;
    wire [15:0] _1876;
    wire [16:0] _1877;
    wire [16:0] _1919;
    reg [16:0] _1922;
    wire [16:0] _1874;
    wire _1923;
    wire _1924;
    wire _1928;
    wire _1937;
    wire [1:0] _1870;
    reg [15:0] _1871;
    wire _1873;
    wire _1941;
    wire [7:0] _1864;
    wire _1866;
    wire _1867;
    wire _1863;
    wire _1868;
    wire [7:0] _1857;
    wire [7:0] _1855;
    wire [7:0] _1856;
    wire [7:0] _1858;
    wire _1860;
    wire _1861;
    wire _1869;
    wire _1942;
    wire _1952;
    wire _1991;
    wire _1992;
    wire _1996;
    wire f_fire2;
    wire [1:0] _2146;
    wire _1708;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1698;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1692;
    wire [7:0] _1686;
    wire [7:0] f_chgmask0;
    wire [7:0] _1680;
    wire [7:0] f_watch;
    wire [7:0] _1681;
    wire [7:0] _1687;
    wire [7:0] _1693;
    wire [7:0] f_relevant;
    wire [7:0] _1700;
    wire _1702;
    wire _1703;
    wire f_amb_now;
    wire _1705;
    wire _1709;
    wire [7:0] _1672;
    wire [7:0] _3717;
    wire [7:0] _3718;
    wire _3714;
    wire [7:0] _3716;
    wire _3713;
    wire [7:0] _3719;
    wire [7:0] _3721;
    wire [7:0] _125;
    reg [7:0] _1671;
    wire [7:0] f_multi_eff;
    wire [7:0] _1849;
    wire _1851;
    wire _1842;
    wire _1838;
    wire _1839;
    wire _1836;
    wire _1840;
    wire _1843;
    wire [15:0] _1651;
    wire _3726;
    wire _3725;
    wire _3727;
    wire _3724;
    wire _3728;
    wire _3723;
    wire _3729;
    wire [14:0] _3722;
    wire [15:0] _3730;
    wire [15:0] _126;
    reg [15:0] _1652;
    wire [3:0] _1833;
    wire _1835;
    wire _1844;
    wire _1831;
    wire _1827;
    wire _1828;
    wire _1825;
    wire _1829;
    wire _1832;
    wire _1823;
    wire [15:0] _1818;
    wire _1819;
    wire _1813;
    wire _1820;
    wire _1811;
    wire _1821;
    wire _1824;
    wire [1:0] _1810;
    reg _1845;
    wire [1:0] _128;
    wire [1:0] _3731;
    wire [1:0] _129;
    reg [1:0] _1623;
    wire _1625;
    wire _1809;
    wire _1846;
    wire _3735;
    wire _3733;
    wire _3736;
    wire _3738;
    wire _3740;
    wire _130;
    reg _982;
    wire [15:0] _3747;
    wire [15:0] _3748;
    wire _3750;
    wire _3741;
    wire _3751;
    wire _3753;
    wire _3754;
    wire _3755;
    wire _3756;
    wire _3758;
    wire _3760;
    wire _131;
    reg _979;
    wire [15:0] _133;
    wire [15:0] _135;
    wire [15:0] _3798;
    wire [15:0] _3799;
    wire [15:0] _3800;
    wire _3802;
    wire _3773;
    wire _3774;
    wire _3776;
    wire _3777;
    wire _3778;
    wire _3779;
    wire _3781;
    wire _136;
    reg g_crc_bad;
    wire _3775;
    wire _3792;
    wire [5:0] _3790;
    wire _3791;
    wire _3793;
    wire _3794;
    wire _3795;
    wire _3796;
    wire _3797;
    wire _3785;
    wire _3783;
    wire _3782;
    wire _3784;
    wire _3786;
    wire _137;
    reg g_resid_chk;
    wire _3803;
    wire _3805;
    wire _3807;
    wire _138;
    reg _976;
    wire _3811;
    wire _3809;
    wire _3812;
    wire _3814;
    wire _3816;
    wire _139;
    reg _992;
    wire [15:0] _3823;
    wire [15:0] _3824;
    wire _3826;
    wire _3817;
    wire _3827;
    wire _3829;
    wire _3830;
    wire _3831;
    wire _3832;
    wire _3834;
    wire _3836;
    wire _140;
    reg _989;
    wire [15:0] _142;
    wire [15:0] _144;
    wire [15:0] _3874;
    wire [15:0] _3875;
    wire [15:0] _3876;
    wire _3878;
    wire _3849;
    wire _3850;
    wire _3852;
    wire _3853;
    wire _3854;
    wire _3855;
    wire _3857;
    wire _145;
    reg g_crc_bad_0;
    wire _3851;
    wire _3868;
    wire _3867;
    wire _3869;
    wire _3870;
    wire _3871;
    wire _3872;
    wire _3873;
    wire _3861;
    wire _3859;
    wire _3858;
    wire _3860;
    wire _3862;
    wire _146;
    reg g_resid_chk_0;
    wire _3879;
    wire _3881;
    wire _3883;
    wire _147;
    reg _986;
    wire [7:0] _149;
    wire [6:0] _1616;
    wire [6:0] _1615;
    wire _1617;
    wire _1613;
    wire _1611;
    wire _1609;
    wire _1607;
    wire _1605;
    wire _1603;
    wire _1601;
    wire _1600;
    wire _1602;
    wire _1604;
    wire _1606;
    wire _1608;
    wire _1610;
    wire _1612;
    wire f_flag6;
    wire [5:0] _1074;
    wire [5:0] _3900;
    wire [5:0] _3896;
    wire [5:0] _3894;
    wire [5:0] _3897;
    wire _3215;
    wire _3224;
    wire _151;
    wire _3225;
    wire _3216;
    wire _3890;
    wire _3886;
    wire _3884;
    wire _3885;
    wire _3887;
    wire _3891;
    wire f_rx_push;
    wire _3217;
    wire _3892;
    wire [5:0] _3898;
    reg [5:0] _3901;
    wire [5:0] _153;
    wire _1075;
    wire _1597;
    wire [6:0] _4121;
    wire [7:0] _4122;
    wire _4119;
    wire _4118;
    wire _4117;
    wire _4116;
    wire _4115;
    wire _4114;
    wire _4113;
    wire _4112;
    wire [7:0] _4120;
    wire [7:0] _4111;
    reg [7:0] _4123;
    wire [7:0] _4124;
    wire [7:0] _154;
    reg [7:0] _1592;
    wire _1593;
    wire [7:0] _4135;
    wire [7:0] _4134;
    wire [7:0] _4133;
    wire [1:0] _4130;
    wire [1:0] _4128;
    wire [1:0] _4127;
    wire [1:0] _4126;
    wire [1:0] _4125;
    reg [1:0] _4129;
    wire [1:0] _4131;
    reg [7:0] _4136;
    wire [7:0] _4137;
    wire [7:0] _155;
    reg [7:0] _1587;
    wire _1589;
    wire f_tx_head_mark;
    wire _4144;
    wire _4146;
    wire _4141;
    wire _4139;
    wire _4142;
    wire _4143;
    wire _4147;
    wire _156;
    reg f_tx_last;
    wire _1802;
    wire _1801;
    wire _1803;
    wire _1804;
    wire _1805;
    wire [3:0] _1799;
    reg _1806;
    wire _1807;
    wire [15:0] _1794;
    wire _1796;
    wire [15:0] _1785;
    wire [16:0] _1786;
    wire [16:0] _1787;
    reg [16:0] _1790;
    wire _1791;
    wire _1792;
    wire [15:0] _1781;
    wire _1783;
    wire [16:0] _1774;
    wire [15:0] _1732;
    wire [16:0] _1733;
    wire [16:0] _1775;
    reg [16:0] _1778;
    wire [16:0] _1730;
    wire _1779;
    wire _1780;
    wire _1784;
    wire _1793;
    wire [15:0] _4168;
    wire [15:0] _4162;
    wire _4158;
    wire _4159;
    wire _4160;
    wire [15:0] _4163;
    wire _4155;
    wire _4156;
    wire [15:0] _4169;
    wire [15:0] _4171;
    wire [15:0] _157;
    reg [15:0] _1287;
    wire _2053;
    wire [2:0] _2055;
    wire _2050;
    wire [2:0] _2052;
    wire _2056;
    wire [2:0] _2057;
    wire _2045;
    wire [2:0] _2047;
    wire _2042;
    wire [2:0] _2044;
    wire _2048;
    wire [2:0] _2049;
    wire _2058;
    wire [2:0] _2059;
    wire _2035;
    wire [2:0] _2037;
    wire _2032;
    wire [2:0] _2034;
    wire _2038;
    wire [2:0] _2039;
    wire _2027;
    wire [2:0] _2029;
    wire [111:0] _2019;
    wire [7:0] _2023;
    wire _2024;
    wire [2:0] _2026;
    wire _2030;
    wire [2:0] _2031;
    wire _2040;
    wire [2:0] _2041;
    wire _2060;
    wire [2:0] _2061;
    reg [2:0] f_adjage3;
    wire _1909;
    wire [2:0] _1911;
    wire _1906;
    wire [2:0] _1908;
    wire _1912;
    wire [2:0] _1913;
    wire _1901;
    wire [2:0] _1903;
    wire _1898;
    wire [2:0] _1900;
    wire _1904;
    wire [2:0] _1905;
    wire _1914;
    wire [2:0] _1915;
    wire _1891;
    wire [2:0] _1893;
    wire _1888;
    wire [2:0] _1890;
    wire _1894;
    wire [2:0] _1895;
    wire _1883;
    wire [2:0] _1885;
    wire [111:0] _1875;
    wire [7:0] _1879;
    wire _1880;
    wire [2:0] _1882;
    wire _1886;
    wire [2:0] _1887;
    wire _1896;
    wire [2:0] _1897;
    wire _1916;
    wire [2:0] _1917;
    reg [2:0] f_adjage2;
    wire _1765;
    wire [2:0] _1767;
    wire _1762;
    wire [2:0] _1764;
    wire _1768;
    wire [2:0] _1769;
    wire _1757;
    wire [2:0] _1759;
    wire _1754;
    wire [2:0] _1756;
    wire _1760;
    wire [2:0] _1761;
    wire _1770;
    wire [2:0] _1771;
    wire _1747;
    wire [2:0] _1749;
    wire _1744;
    wire [2:0] _1746;
    wire _1750;
    wire [2:0] _1751;
    wire _1739;
    wire [2:0] _1741;
    wire [111:0] _1731;
    wire [7:0] _1735;
    wire _1736;
    wire [2:0] _1738;
    wire _1742;
    wire [2:0] _1743;
    wire _1752;
    wire [2:0] _1753;
    wire _1772;
    wire [2:0] _1773;
    reg [2:0] f_adjage1;
    wire [2:0] _1540;
    wire [2:0] _1537;
    wire _4173;
    wire [2:0] _4175;
    wire _4172;
    wire [2:0] _4176;
    wire [2:0] _158;
    reg [2:0] f_tage0;
    wire _1532;
    wire _1533;
    wire _1527;
    wire _1534;
    wire _1535;
    wire [2:0] _1538;
    wire _1524;
    wire _1525;
    wire _1523;
    wire _1526;
    wire [2:0] _1541;
    wire _1520;
    wire _1521;
    wire [2:0] _1542;
    wire _1518;
    wire [2:0] _1543;
    wire [2:0] _1514;
    wire [2:0] _1511;
    wire _4178;
    wire [2:0] _4180;
    wire _4177;
    wire [2:0] _4181;
    wire [2:0] _159;
    reg [2:0] f_tage1;
    wire _1506;
    wire _1507;
    wire _1501;
    wire _1508;
    wire _1509;
    wire [2:0] _1512;
    wire _1498;
    wire _1499;
    wire _1497;
    wire _1500;
    wire [2:0] _1515;
    wire _1494;
    wire _1495;
    wire [2:0] _1516;
    wire _1492;
    wire [2:0] _1517;
    wire _1544;
    wire [2:0] _1545;
    wire [2:0] _1486;
    wire [2:0] _1483;
    wire _4183;
    wire [2:0] _4185;
    wire _4182;
    wire [2:0] _4186;
    wire [2:0] _160;
    reg [2:0] f_tage2;
    wire _1478;
    wire _1479;
    wire _1473;
    wire _1480;
    wire _1481;
    wire [2:0] _1484;
    wire _1470;
    wire _1471;
    wire _1469;
    wire _1472;
    wire [2:0] _1487;
    wire _1466;
    wire _1467;
    wire [2:0] _1488;
    wire _1464;
    wire [2:0] _1489;
    wire [2:0] _1460;
    wire [2:0] _1457;
    wire _4188;
    wire [2:0] _4190;
    wire _4187;
    wire [2:0] _4191;
    wire [2:0] _161;
    reg [2:0] f_tage3;
    wire _1452;
    wire _1453;
    wire _1447;
    wire _1454;
    wire _1455;
    wire [2:0] _1458;
    wire _1444;
    wire _1445;
    wire _1443;
    wire _1446;
    wire [2:0] _1461;
    wire _1440;
    wire _1441;
    wire [2:0] _1462;
    wire _1438;
    wire [2:0] _1463;
    wire _1490;
    wire [2:0] _1491;
    wire _1546;
    wire [2:0] _1547;
    wire [2:0] _1430;
    wire [2:0] _1427;
    wire _4193;
    wire [2:0] _4195;
    wire _4192;
    wire [2:0] _4196;
    wire [2:0] _162;
    reg [2:0] f_tage4;
    wire _1422;
    wire _1423;
    wire _1417;
    wire _1424;
    wire _1425;
    wire [2:0] _1428;
    wire _1414;
    wire _1415;
    wire _1413;
    wire _1416;
    wire [2:0] _1431;
    wire _1410;
    wire _1411;
    wire [2:0] _1432;
    wire _1408;
    wire [2:0] _1433;
    wire [2:0] _1404;
    wire [2:0] _1401;
    wire _4198;
    wire [2:0] _4200;
    wire _4197;
    wire [2:0] _4201;
    wire [2:0] _163;
    reg [2:0] f_tage5;
    wire _1396;
    wire _1397;
    wire _1391;
    wire _1398;
    wire _1399;
    wire [2:0] _1402;
    wire _1388;
    wire _1389;
    wire _1387;
    wire _1390;
    wire [2:0] _1405;
    wire _1384;
    wire _1385;
    wire [2:0] _1406;
    wire _1382;
    wire [2:0] _1407;
    wire _1434;
    wire [2:0] _1435;
    wire [2:0] _1376;
    wire [2:0] _1373;
    wire _4203;
    wire [2:0] _4205;
    wire _4202;
    wire [2:0] _4206;
    wire [2:0] _164;
    reg [2:0] f_tage6;
    wire _1368;
    wire _1369;
    wire _1363;
    wire _1370;
    wire _1371;
    wire [2:0] _1374;
    wire _1360;
    wire _1361;
    wire _1359;
    wire _1362;
    wire [2:0] _1377;
    wire _1356;
    wire _1357;
    wire [2:0] _1378;
    wire _1354;
    wire [2:0] _1379;
    wire [2:0] _1350;
    wire [2:0] _1347;
    wire _4208;
    wire [2:0] _4210;
    wire _4207;
    wire [2:0] _4211;
    wire [2:0] _165;
    reg [2:0] f_tage7;
    wire _1328;
    wire _1329;
    wire _1323;
    wire _1330;
    wire _1345;
    wire [2:0] _1348;
    wire _1320;
    wire _1321;
    wire _1319;
    wire _1322;
    wire [2:0] _1351;
    wire _1316;
    wire _1317;
    wire [2:0] _1352;
    wire _4214;
    wire [127:0] _4215;
    wire _4212;
    wire [127:0] _4216;
    wire [127:0] _166;
    reg [127:0] _1247;
    wire _1305;
    wire _1306;
    wire [127:0] _1307;
    wire _4219;
    wire [127:0] _4220;
    wire _4217;
    wire [127:0] _4221;
    wire [127:0] _167;
    reg [127:0] _1244;
    wire _1301;
    wire _1302;
    wire [127:0] _1303;
    wire _4224;
    wire [127:0] _4225;
    wire _4222;
    wire [127:0] _4226;
    wire [127:0] _168;
    reg [127:0] _1241;
    wire _1297;
    wire _1298;
    wire [127:0] _1299;
    wire _5583;
    wire _5584;
    wire _5582;
    wire _5585;
    wire _5577;
    wire [127:0] _170;
    wire [7:0] _5573;
    wire [3:0] _5570;
    wire _5572;
    wire [7:0] _5574;
    wire [7:0] _5568;
    wire [3:0] _5565;
    wire _5567;
    wire [7:0] _5569;
    wire [7:0] _5563;
    wire [3:0] _5561;
    wire [3:0] _5560;
    wire _5562;
    wire [7:0] _5564;
    wire [7:0] _5558;
    wire [3:0] _5556;
    wire [3:0] _5555;
    wire _5557;
    wire [7:0] _5559;
    wire [7:0] _5553;
    wire [3:0] _5551;
    wire [3:0] _5550;
    wire _5552;
    wire [7:0] _5554;
    wire [7:0] _5548;
    wire [3:0] _5546;
    wire [3:0] _5545;
    wire _5547;
    wire [7:0] _5549;
    wire [7:0] _5543;
    wire [3:0] _5541;
    wire [3:0] _5540;
    wire _5542;
    wire [7:0] _5544;
    wire [7:0] _5538;
    wire [3:0] _5536;
    wire [3:0] _5535;
    wire _5537;
    wire [7:0] _5539;
    wire [7:0] _5533;
    wire [3:0] _5530;
    wire _5532;
    wire [7:0] _5534;
    wire [7:0] _5528;
    wire [3:0] _5526;
    wire [3:0] _5525;
    wire _5527;
    wire [7:0] _5529;
    wire [7:0] _5523;
    wire [3:0] _5521;
    wire [3:0] _5520;
    wire _5522;
    wire [7:0] _5524;
    wire [7:0] _5518;
    wire [3:0] _5516;
    wire [3:0] _5515;
    wire _5517;
    wire [7:0] _5519;
    wire [7:0] _5513;
    wire [3:0] _5511;
    wire [3:0] _5510;
    wire _5512;
    wire [7:0] _5514;
    wire [7:0] _5508;
    wire [3:0] _5506;
    wire [3:0] _5505;
    wire _5507;
    wire [7:0] _5509;
    wire [7:0] _5503;
    wire [3:0] _5501;
    wire [3:0] _5500;
    wire _5502;
    wire [7:0] _5504;
    wire [7:0] _172;
    wire [7:0] _4234;
    wire [7:0] _173;
    reg [7:0] _4233;
    wire [7:0] _4247;
    wire [7:0] _174;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _4260;
    wire [7:0] _175;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5498;
    wire [7:0] _5497;
    wire [3:0] _5495;
    wire [3:0] _5494;
    wire _5496;
    wire [7:0] _5499;
    wire [127:0] _5575;
    wire [127:0] _5576;
    reg [127:0] _5578[0:255];
    wire [1:0] _5491;
    wire [5:0] _177;
    wire [5:0] _4273;
    wire [5:0] _4272;
    wire [5:0] _4271;
    wire [5:0] _4270;
    reg [5:0] _4274;
    wire _4275;
    wire _4276;
    wire [5:0] _4277;
    wire [5:0] _179;
    wire [5:0] _4264;
    wire [5:0] _180;
    reg [5:0] _4263;
    wire [1:0] f_policy;
    wire _4267;
    wire [5:0] _4268;
    wire [5:0] _4269;
    wire [5:0] _4278;
    wire _4265;
    wire [5:0] _4279;
    wire [5:0] _4280;
    wire [5:0] _181;
    reg [5:0] _2226;
    wire [7:0] _5492;
    wire [12:0] _4284;
    wire [12:0] _4282;
    wire [12:0] _4285;
    wire [12:0] _182;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5489;
    wire [7:0] _184;
    reg [11:0] _4701;
    wire [11:0] _4698;
    wire [11:0] _4289;
    wire [11:0] _4290;
    wire [11:0] _185;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4699;
    wire [11:0] _4695;
    wire [11:0] _4294;
    wire [11:0] _4295;
    wire [11:0] _186;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4696;
    wire [11:0] _4299;
    wire [11:0] _187;
    reg [11:0] _4298;
    wire [11:0] _4697;
    wire [11:0] _4700;
    wire _2422;
    wire _4364;
    wire _4365;
    wire _4361;
    wire _4362;
    wire _4366;
    wire _4368;
    wire _4229;
    wire [11:0] _189;
    wire [12:0] _2347;
    wire _2350;
    wire _2351;
    wire _191;
    wire _4303;
    wire _192;
    reg _4302;
    wire _4357;
    wire _4358;
    wire _193;
    reg _432;
    wire _4359;
    wire _194;
    wire _2352;
    wire _2353;
    wire _4227;
    wire _196;
    wire _4228;
    wire _4230;
    wire _4370;
    wire _4372;
    wire _197;
    reg _4355;
    wire _4350;
    wire _4351;
    wire _4327;
    wire _4328;
    wire _4329;
    wire _4352;
    wire f_pkt_gh;
    wire _5483;
    wire _5481;
    wire _4322;
    wire _4317;
    wire _5463;
    wire _5464;
    wire _5465;
    wire [1:0] _5468;
    wire _5456;
    wire _5457;
    wire _5458;
    wire _5459;
    wire [1:0] _5461;
    wire [2:0] _5442;
    wire [2:0] _5439;
    wire _5435;
    wire _5433;
    wire _5434;
    wire _5436;
    wire [2:0] _5440;
    wire _5431;
    wire [2:0] _5443;
    wire _5444;
    wire [2:0] _5425;
    wire _5421;
    wire _5419;
    wire _5420;
    wire _5422;
    wire [2:0] _5426;
    wire _5417;
    wire [2:0] _5428;
    wire _5429;
    wire _5445;
    wire _5446;
    wire _5447;
    wire _5413;
    wire _5411;
    wire _5414;
    wire [15:0] _5406;
    wire _5407;
    wire _5404;
    wire _5408;
    wire _5402;
    wire _5403;
    wire _5409;
    wire _5415;
    wire _5448;
    wire [1:0] _5450;
    wire [1:0] _5452;
    wire [1:0] _5398;
    wire _5392;
    wire [1:0] _5394;
    wire [1:0] _5396;
    wire [1:0] _5399;
    wire _4403;
    wire _4404;
    wire _198;
    reg _4375;
    wire _4416;
    wire _4414;
    wire _4415;
    reg _4417;
    wire _4418;
    wire _4419;
    wire _4411;
    wire _4408;
    wire _4405;
    wire _4406;
    wire _4409;
    wire _4410;
    wire _4412;
    wire _4420;
    wire _4422;
    wire _4424;
    wire _4426;
    wire _4428;
    wire _199;
    reg f_lane0_out;
    wire _667;
    wire _668;
    wire _661;
    wire _662;
    wire _658;
    wire _201;
    wire _655;
    wire _656;
    wire _657;
    wire _659;
    wire _663;
    wire _664;
    wire _669;
    wire [1:0] _5401;
    wire _631;
    wire _628;
    wire [13:0] _619;
    wire [15:0] _620;
    wire [14:0] _616;
    wire [15:0] _617;
    wire [15:0] _621;
    wire [14:0] _613;
    wire [15:0] _614;
    wire _611;
    wire [15:0] _622;
    reg [15:0] _625;
    wire _626;
    wire _610;
    wire _627;
    wire _602;
    wire [17:0] _579;
    wire [18:0] _575;
    wire [18:0] _573;
    reg [18:0] _576;
    wire _577;
    wire _578;
    wire [18:0] _580;
    wire [17:0] _571;
    wire _569;
    wire _570;
    wire [18:0] _572;
    wire _581;
    wire [17:0] _566;
    wire _561;
    wire _560;
    wire _562;
    wire [16:0] _556;
    wire _549;
    wire [1:0] _550;
    wire [3:0] _551;
    wire [7:0] _552;
    wire [15:0] _553;
    wire [16:0] _554;
    wire [16:0] _547;
    wire [16:0] _555;
    wire _539;
    wire _5388;
    wire _5385;
    wire _5386;
    wire _5387;
    wire _605;
    wire _606;
    wire [15:0] _546;
    wire [15:0] _5371;
    wire [15:0] _5372;
    wire [15:0] _5373;
    wire [15:0] _5375;
    wire [15:0] _5377;
    wire _4460;
    wire [16:0] _4452;
    reg [16:0] _4455;
    wire [16:0] _4447;
    wire [16:0] _4446;
    wire [16:0] _4448;
    reg [16:0] _4451;
    wire [7:0] _203;
    wire [8:0] _4464;
    wire [7:0] _4466;
    wire [7:0] _4467;
    wire [7:0] _4468;
    wire [7:0] _4470;
    wire [7:0] _204;
    reg [7:0] _4437;
    wire [8:0] _4463;
    wire [8:0] _4465;
    wire _4471;
    wire _4472;
    wire _4473;
    wire _4475;
    wire _205;
    reg g_extra;
    wire [16:0] _4456;
    wire [16:0] _4442;
    wire _4457;
    wire _4440;
    wire _4439;
    wire _4441;
    wire _4458;
    wire _4461;
    wire _4438;
    wire _4462;
    wire [15:0] _5379;
    wire _4433;
    wire _5368;
    wire _5361;
    wire _2270;
    wire _2263;
    wire [2:0] _207;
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
    wire [2:0] _5353;
    wire [2:0] _5332;
    wire [2:0] _5333;
    wire [2:0] _5328;
    wire _5324;
    wire _5322;
    wire _5323;
    wire _5325;
    wire [2:0] _5329;
    wire _5320;
    wire [2:0] _5334;
    wire [7:0] _4491;
    wire [7:0] _4492;
    wire [7:0] _208;
    reg [7:0] g_lim;
    wire [15:0] _1007;
    wire [15:0] _210;
    wire [14:0] _3821;
    wire [15:0] _3822;
    wire [15:0] _4493;
    wire [15:0] _4494;
    wire [15:0] _4495;
    wire [15:0] _4497;
    wire [15:0] _211;
    reg [15:0] g_sr;
    wire [3:0] _4483;
    wire [3:0] _213;
    wire _4484;
    wire [3:0] _4485;
    wire [7:0] _4487;
    wire [7:0] _4481;
    wire [7:0] _4488;
    wire [15:0] _4489;
    wire _4490;
    wire _4518;
    wire [5:0] _4504;
    wire _4505;
    wire [9:0] _4500;
    wire _4502;
    wire _4498;
    wire _215;
    wire _4499;
    wire _4503;
    wire _4506;
    wire _4508;
    wire _4509;
    wire _4510;
    wire _4511;
    wire _4512;
    wire _4514;
    wire _4516;
    wire _216;
    reg g_len_cap;
    wire _4519;
    wire _4521;
    wire _217;
    reg g_len_known;
    wire [15:0] _1008;
    wire [15:0] _5312;
    wire [15:0] _5313;
    wire [15:0] _5314;
    wire _5287;
    wire _4399;
    wire _4398;
    wire _4397;
    wire _4396;
    wire _4395;
    wire _4394;
    wire _4393;
    wire _4389;
    wire _4388;
    wire _4387;
    wire _4386;
    wire _4385;
    wire _4384;
    wire _4383;
    wire _4532;
    wire _4534;
    wire _4536;
    wire _218;
    reg _4321;
    wire [7:0] _4540;
    wire [7:0] _219;
    reg [7:0] _4539;
    wire [7:0] _220;
    wire _4376;
    wire _4377;
    wire [7:0] _4378;
    wire _221;
    wire _2268;
    wire [5:0] _5193;
    wire [5:0] _5191;
    wire [5:0] _5194;
    wire _1077;
    wire _3913;
    wire _3910;
    wire _223;
    wire _3911;
    wire _5187;
    wire _1184;
    wire _1185;
    wire _1178;
    wire [2:0] _1172;
    wire _1167;
    wire g_tx_bit;
    wire _1168;
    wire _1169;
    wire _1170;
    wire [2:0] _1173;
    wire _1175;
    wire _1176;
    wire _1141;
    wire _1177;
    wire _1179;
    reg _1182;
    wire _1137;
    wire [5:0] _1128;
    wire _1129;
    wire _1130;
    wire [9:0] _1124;
    wire _1126;
    wire _1127;
    wire _1131;
    wire _5175;
    wire _5176;
    wire _5177;
    wire [1:0] _5180;
    wire _5168;
    wire _5169;
    wire _5170;
    wire _5171;
    wire [1:0] _5173;
    wire [2:0] _5154;
    wire [2:0] _5151;
    wire _5147;
    wire _5145;
    wire _5146;
    wire _5148;
    wire [2:0] _5152;
    wire _5143;
    wire [2:0] _5155;
    wire _5156;
    wire [2:0] _5137;
    wire _5133;
    wire _5131;
    wire _5132;
    wire _5134;
    wire [2:0] _5138;
    wire _5129;
    wire [2:0] _5140;
    wire _5141;
    wire _5157;
    wire _5158;
    wire _5159;
    wire _5125;
    wire _5123;
    wire _5126;
    wire [15:0] _5118;
    wire _5119;
    wire _5116;
    wire _5120;
    wire _5114;
    wire _5115;
    wire _5121;
    wire _5127;
    wire _5160;
    wire [1:0] _5162;
    wire [1:0] _5164;
    wire [1:0] _5110;
    wire _5104;
    wire [1:0] _5106;
    wire [1:0] _5108;
    wire [1:0] _5111;
    wire _4571;
    wire _4572;
    wire _224;
    reg _4543;
    wire _4584;
    wire _4582;
    wire _4583;
    reg _4585;
    wire _4586;
    wire _4587;
    wire _4579;
    wire _4576;
    wire _4573;
    wire _4574;
    wire _4577;
    wire _4578;
    wire _4580;
    wire _4588;
    wire _4590;
    wire _4592;
    wire _4594;
    wire _4596;
    wire _225;
    reg f_lane1_out;
    wire _922;
    wire _923;
    wire _886;
    wire _883;
    wire [13:0] _874;
    wire [15:0] _875;
    wire [14:0] _871;
    wire [15:0] _872;
    wire [15:0] _876;
    wire [14:0] _868;
    wire [15:0] _869;
    wire _866;
    wire [15:0] _877;
    reg [15:0] _880;
    wire _881;
    wire _865;
    wire _882;
    wire _857;
    wire [17:0] _834;
    wire [18:0] _828;
    reg [18:0] _831;
    wire _832;
    wire _833;
    wire [18:0] _835;
    wire [17:0] _826;
    wire _824;
    wire _825;
    wire [18:0] _827;
    wire _836;
    wire [17:0] _821;
    wire _816;
    wire _815;
    wire _817;
    wire [16:0] _811;
    wire _804;
    wire [1:0] _805;
    wire [3:0] _806;
    wire [7:0] _807;
    wire [15:0] _808;
    wire [16:0] _809;
    wire [16:0] _802;
    wire [16:0] _810;
    wire _795;
    wire _5100;
    wire _5097;
    wire _5098;
    wire _5099;
    wire _860;
    wire _861;
    wire [15:0] _801;
    wire [15:0] _5083;
    wire [15:0] _5084;
    wire [15:0] _5085;
    wire [15:0] _5087;
    wire [15:0] _5089;
    wire _4628;
    wire [16:0] _4620;
    reg [16:0] _4623;
    wire [16:0] _4614;
    wire [16:0] _4616;
    reg [16:0] _4619;
    wire [7:0] _227;
    wire [8:0] _4632;
    wire [7:0] _4634;
    wire [7:0] _4635;
    wire [7:0] _4636;
    wire [7:0] _4638;
    wire [7:0] _228;
    reg [7:0] _4605;
    wire [8:0] _4631;
    wire [8:0] _4633;
    wire _4639;
    wire _4640;
    wire _4641;
    wire _4643;
    wire _229;
    reg g_extra_0;
    wire [16:0] _4624;
    wire [16:0] _4610;
    wire _4625;
    wire _4608;
    wire _4607;
    wire _4609;
    wire _4626;
    wire _4629;
    wire _4606;
    wire _4630;
    wire [15:0] _5091;
    wire _4601;
    wire _5080;
    wire _5073;
    wire _2286;
    wire _2279;
    wire [2:0] _231;
    wire [2:0] _5062;
    wire [2:0] _5063;
    wire [2:0] _5058;
    wire _5054;
    wire _5052;
    wire _5053;
    wire _5055;
    wire [2:0] _5059;
    wire _5050;
    wire [2:0] _5064;
    wire [2:0] _5065;
    wire [2:0] _5044;
    wire [2:0] _5045;
    wire [2:0] _5040;
    wire _5036;
    wire _5034;
    wire _5035;
    wire _5037;
    wire [2:0] _5041;
    wire _5032;
    wire [2:0] _5046;
    wire [7:0] _4659;
    wire [7:0] _4660;
    wire [7:0] _232;
    reg [7:0] g_lim_0;
    wire [15:0] _1120;
    wire [15:0] _234;
    wire [14:0] _3745;
    wire [15:0] _3746;
    wire [15:0] _4661;
    wire [15:0] _4662;
    wire [15:0] _4663;
    wire [15:0] _4665;
    wire [15:0] _235;
    reg [15:0] g_sr_0;
    wire [3:0] _4651;
    wire [3:0] _237;
    wire _4652;
    wire [3:0] _4653;
    wire [7:0] _4655;
    wire [5:0] _239;
    wire [7:0] _4649;
    wire [7:0] _4656;
    wire [15:0] _4657;
    wire _4658;
    wire _4686;
    wire [5:0] _4672;
    wire _4673;
    wire [9:0] _4668;
    wire _4670;
    wire _4666;
    wire _241;
    wire _4667;
    wire _4671;
    wire _4674;
    wire _4676;
    wire _4677;
    wire _4678;
    wire _4679;
    wire _4680;
    wire _4682;
    wire _4684;
    wire _242;
    reg g_len_cap_0;
    wire _4687;
    wire _4689;
    wire _243;
    reg g_len_known_0;
    wire [15:0] _1121;
    wire [15:0] _5024;
    wire [15:0] _5025;
    wire [15:0] _5026;
    wire _4999;
    wire _4567;
    wire _4566;
    wire _4565;
    wire _4564;
    wire _4563;
    wire _4562;
    wire _4561;
    wire _4557;
    wire _4556;
    wire _4555;
    wire _4554;
    wire _4553;
    wire _4552;
    wire _4551;
    wire [7:0] _454;
    wire [7:0] _453;
    wire [7:0] _452;
    wire [7:0] _451;
    wire [7:0] _450;
    wire [7:0] _449;
    wire [7:0] _448;
    wire [7:0] _447;
    wire [7:0] _446;
    wire [7:0] _445;
    wire [7:0] _444;
    wire [7:0] _443;
    wire [7:0] _442;
    wire [7:0] _441;
    wire [7:0] _440;
    wire [7:0] _439;
    wire [3:0] _4703;
    wire [3:0] _244;
    reg [3:0] _438;
    reg [7:0] _455;
    wire _4348;
    wire _4349;
    wire _2439;
    wire _2440;
    wire [12:0] _2434;
    wire [11:0] _246;
    wire [12:0] _2433;
    wire [12:0] f_pkt_addr1;
    wire _2436;
    wire _2437;
    wire [11:0] _248;
    wire [11:0] _4716;
    wire [11:0] _4717;
    wire [11:0] _4714;
    wire _4712;
    wire [11:0] _4715;
    wire _2428;
    wire f_pkt_wr1;
    wire _4705;
    wire _4707;
    wire _4709;
    wire _249;
    reg f_pkt_wv1;
    wire _2410;
    wire _2430;
    wire _2405;
    wire f_pkt_push1;
    wire _2431;
    wire f_pkt_acc1;
    wire [11:0] _4718;
    wire [11:0] _4720;
    wire [11:0] _250;
    reg [11:0] _425;
    wire _2432;
    wire _2438;
    wire _2441;
    wire _4345;
    wire _4340;
    wire _2307;
    wire _4728;
    wire _4730;
    wire _251;
    reg _4334;
    wire _4330;
    wire _4331;
    wire _4335;
    wire _4336;
    wire _4341;
    wire _4346;
    wire f_pkt_tx_req1;
    wire _4693;
    wire _4754;
    wire [6:0] _420;
    wire _4734;
    wire [6:0] _253;
    wire _4732;
    wire _4735;
    wire [6:0] _4737;
    wire [6:0] _4738;
    wire [6:0] _254;
    reg [6:0] _422;
    wire [12:0] _2349;
    wire _2463;
    wire _2464;
    wire [12:0] _2458;
    wire [11:0] _256;
    wire [12:0] _2457;
    wire [12:0] f_pkt_addr0;
    wire _2460;
    wire _2461;
    wire [11:0] _258;
    wire [11:0] _4744;
    wire [11:0] _4741;
    wire _4739;
    wire [11:0] _4742;
    wire [11:0] _4745;
    wire [11:0] _4747;
    wire [11:0] _259;
    reg [11:0] _428;
    wire _2456;
    wire _2462;
    wire _2465;
    wire [1:0] _4750;
    wire [1:0] _4752;
    wire [1:0] _260;
    reg [1:0] _2426;
    wire _2452;
    wire f_pkt_wr0;
    wire _2450;
    wire _2454;
    wire _2445;
    wire f_pkt_push0;
    wire _2455;
    wire f_pkt_acc0;
    wire _4756;
    wire _4758;
    wire _261;
    reg f_pkt_wv0;
    wire _4325;
    wire _4326;
    wire _4690;
    wire _4691;
    wire _4692;
    wire f_pkt_g1;
    wire _4759;
    wire _4761;
    wire _4763;
    wire _262;
    reg _4344;
    wire [7:0] _4767;
    wire [7:0] _263;
    reg [7:0] _4766;
    wire [7:0] _264;
    wire _4105;
    wire _4106;
    wire [8:0] _4103;
    reg [8:0] _4107;
    wire _4099;
    wire _4100;
    reg [8:0] _4101;
    wire _4093;
    wire _4094;
    reg [8:0] _4095;
    wire _4087;
    wire _4088;
    reg [8:0] _4089;
    wire _4081;
    wire _4082;
    reg [8:0] _4083;
    wire _4075;
    wire _4076;
    reg [8:0] _4077;
    wire _4069;
    wire _4070;
    reg [8:0] _4071;
    wire _4063;
    wire _4064;
    reg [8:0] _4065;
    wire _4057;
    wire _4058;
    reg [8:0] _4059;
    wire _4051;
    wire _4052;
    reg [8:0] _4053;
    wire _4045;
    wire _4046;
    reg [8:0] _4047;
    wire _4039;
    wire _4040;
    reg [8:0] _4041;
    wire _4033;
    wire _4034;
    reg [8:0] _4035;
    wire _4027;
    wire _4028;
    reg [8:0] _4029;
    wire _4021;
    wire _4022;
    reg [8:0] _4023;
    wire _4015;
    wire _4016;
    reg [8:0] _4017;
    wire _4009;
    wire _4010;
    reg [8:0] _4011;
    wire _4003;
    wire _4004;
    reg [8:0] _4005;
    wire _3997;
    wire _3998;
    reg [8:0] _3999;
    wire _3991;
    wire _3992;
    reg [8:0] _3993;
    wire _3985;
    wire _3986;
    reg [8:0] _3987;
    wire _3979;
    wire _3980;
    reg [8:0] _3981;
    wire _3973;
    wire _3974;
    reg [8:0] _3975;
    wire _3967;
    wire _3968;
    reg [8:0] _3969;
    wire _3961;
    wire _3962;
    reg [8:0] _3963;
    wire _3955;
    wire _3956;
    reg [8:0] _3957;
    wire _3949;
    wire _3950;
    reg [8:0] _3951;
    wire _3943;
    wire _3944;
    reg [8:0] _3945;
    wire _3937;
    wire _3938;
    reg [8:0] _3939;
    wire _3931;
    wire _3932;
    reg [8:0] _3933;
    wire _3925;
    wire _3926;
    reg [8:0] _3927;
    wire [4:0] _4769;
    wire [4:0] _4770;
    wire [4:0] _265;
    reg [4:0] _3917;
    wire _3919;
    wire _3920;
    wire [7:0] f_pkt_pd0;
    wire _4777;
    wire [7:0] _4778;
    wire [7:0] _4776;
    wire [7:0] _4779;
    wire [7:0] _266;
    reg [7:0] _4775;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4901;
    wire [7:0] _4848;
    wire [7:0] _4846;
    wire [7:0] _4849;
    wire [7:0] _267;
    reg [7:0] _4784;
    wire _4837;
    wire [7:0] _4839;
    wire _4835;
    wire [7:0] _4836;
    wire [7:0] _4840;
    wire [1:0] _4830;
    wire [7:0] _4832;
    wire [1:0] _4828;
    wire [7:0] _4829;
    wire [7:0] _4833;
    wire [2:0] _4823;
    wire [7:0] _4825;
    wire [2:0] _4821;
    wire [7:0] _4822;
    wire [7:0] _4826;
    wire [3:0] _4816;
    wire [7:0] _4818;
    wire [3:0] _4814;
    wire [7:0] _4815;
    wire [7:0] _4819;
    wire [4:0] _4809;
    wire [7:0] _4811;
    wire [4:0] _4807;
    wire [7:0] _4808;
    wire [7:0] _4812;
    wire [5:0] _4802;
    wire [7:0] _4804;
    wire [5:0] _4800;
    wire [7:0] _4801;
    wire [7:0] _4805;
    wire [6:0] _4795;
    wire [7:0] _4797;
    wire [6:0] _4793;
    wire [7:0] _4794;
    wire [7:0] _4798;
    wire _4853;
    wire _4855;
    wire _4851;
    wire _4857;
    wire _4858;
    wire _268;
    reg f_rx_msb;
    wire [7:0] _4791;
    wire [3:0] _4786;
    wire [2:0] _4787;
    reg [7:0] _4841;
    wire [6:0] _4870;
    wire [7:0] _4871;
    wire [6:0] _4868;
    wire _4866;
    wire _4865;
    wire _4864;
    wire _4863;
    wire _4862;
    wire _4861;
    wire _4860;
    wire _4859;
    reg _4867;
    wire [7:0] _4869;
    reg [7:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _269;
    reg [7:0] f_rx_sr;
    wire [7:0] _4842;
    reg [7:0] f_eng_d;
    wire _4847;
    wire _4898;
    wire _4780;
    wire _4781;
    wire _4896;
    wire [3:0] _4891;
    wire _4888;
    wire _4889;
    wire [3:0] _4892;
    wire [3:0] _4884;
    wire _4881;
    wire _4882;
    wire [3:0] _4885;
    wire _4877;
    wire [3:0] _4879;
    wire _4875;
    wire [3:0] _4886;
    wire _4874;
    wire [3:0] _4893;
    wire [3:0] _4894;
    wire [3:0] _270;
    reg [3:0] f_rx_n;
    wire _2174;
    wire _2175;
    wire [2:0] _2165;
    wire [2:0] _2164;
    wire [2:0] _2163;
    wire [2:0] _2162;
    reg [2:0] _2166;
    wire _2167;
    wire _2161;
    wire f_partial;
    wire _2169;
    wire _2176;
    wire [1:0] _2154;
    wire [1:0] _2153;
    wire [1:0] _2152;
    wire [1:0] _2151;
    reg [1:0] _2155;
    wire [1:0] f_a_rx_op;
    wire _2159;
    wire _2160;
    wire _2177;
    reg f_eng_push;
    wire _2186;
    wire _2183;
    wire _2184;
    wire _2182;
    wire _2185;
    wire _2187;
    wire _4899;
    wire _271;
    reg _1222;
    wire [7:0] _4900;
    wire [7:0] _4902;
    wire [7:0] _4903;
    wire [7:0] _272;
    wire [7:0] _273;
    wire [8:0] _3906;
    wire [7:0] _275;
    wire _277;
    wire [8:0] _3905;
    wire [8:0] _3907;
    reg [8:0] _3921;
    wire [4:0] _4909;
    wire _4906;
    wire _2288;
    wire _2289;
    wire _2290;
    wire _2291;
    wire _2272;
    wire _2273;
    wire _2274;
    wire _2275;
    wire _2292;
    wire _2257;
    wire [1:0] _2252;
    wire [1:0] _2250;
    wire [1:0] _2249;
    wire [1:0] _2248;
    wire [1:0] _2247;
    reg [1:0] _2251;
    wire [1:0] f_a_tx_op;
    wire _2255;
    wire _2258;
    wire _4904;
    wire _4905;
    wire _278;
    wire _4907;
    wire [4:0] _4910;
    wire [4:0] _279;
    reg [4:0] _3904;
    reg [8:0] _4108;
    wire [7:0] _4109;
    wire _4544;
    wire _4545;
    wire [7:0] _4546;
    wire _280;
    wire _2284;
    wire _2282;
    wire _2283;
    wire _2285;
    wire [7:0] _4548;
    wire [6:0] _4243;
    wire [7:0] _4244;
    wire [6:0] _4241;
    wire [7:0] _4242;
    wire [7:0] _4245;
    wire [7:0] _4915;
    wire [7:0] _4916;
    wire [7:0] _4917;
    wire [7:0] _4918;
    wire [7:0] _4911;
    wire [7:0] _4912;
    wire [7:0] _4913;
    wire [7:0] _4914;
    wire [7:0] _4919;
    wire [7:0] _281;
    reg [7:0] g_byte;
    wire [7:0] _4549;
    wire _4550;
    wire [7:0] _4558;
    wire _283;
    wire [7:0] _4559;
    wire _4560;
    wire [2:0] _4927;
    wire [2:0] _4928;
    wire [2:0] _4929;
    wire [2:0] _4930;
    wire [2:0] _4931;
    wire [2:0] _4921;
    wire [2:0] _4922;
    wire [2:0] _4923;
    wire [2:0] _4924;
    wire [2:0] _4925;
    wire [2:0] _4932;
    wire [2:0] _4934;
    wire [2:0] _284;
    reg [2:0] g_bitpos;
    reg _4568;
    wire _286;
    wire [31:0] _288;
    wire [30:0] _4987;
    wire [31:0] _4989;
    wire _4980;
    wire _4981;
    wire [31:0] _4983;
    wire [30:0] _4977;
    wire [31:0] _4979;
    wire [31:0] _4984;
    wire [5:0] _290;
    wire [5:0] _4973;
    wire _4974;
    wire _4975;
    wire [9:0] _4968;
    wire _4970;
    wire _4971;
    wire _292;
    wire _4967;
    wire _4972;
    wire _4976;
    wire [31:0] _4985;
    wire [31:0] _4986;
    wire [5:0] _294;
    wire [5:0] _4944;
    wire [5:0] _4945;
    wire [5:0] _4946;
    wire [5:0] _4947;
    wire [5:0] _4938;
    wire [5:0] _4939;
    wire [5:0] _4940;
    wire [5:0] _4941;
    wire [5:0] _4942;
    wire [5:0] _4948;
    wire [5:0] _4949;
    wire [5:0] _4951;
    wire [5:0] _295;
    reg [5:0] g_left;
    wire _1163;
    wire _1164;
    wire _3765;
    wire _3764;
    wire _3766;
    wire _3767;
    wire [31:0] _4990;
    wire _1108;
    wire [31:0] _4991;
    wire [31:0] _4992;
    wire [31:0] _297;
    wire _4958;
    wire _4959;
    wire [31:0] _4961;
    wire [30:0] _4955;
    wire [31:0] _4957;
    wire [31:0] _4962;
    wire [30:0] _4952;
    wire [31:0] _4954;
    wire [31:0] _4963;
    wire [31:0] _4964;
    wire [31:0] _4965;
    wire [31:0] _4966;
    wire [31:0] _4993;
    wire [31:0] _4994;
    wire [31:0] _4996;
    wire [31:0] _298;
    reg [31:0] g_crc;
    wire _3771;
    wire _3772;
    wire _4569;
    wire _4570;
    wire _4997;
    wire _4998;
    wire _5000;
    wire _5002;
    wire _299;
    reg g_last;
    wire _962;
    wire _959;
    wire _963;
    wire _5004;
    wire _5005;
    wire _5006;
    wire _5008;
    wire _300;
    reg g_prev;
    wire _956;
    wire _5009;
    wire _5010;
    wire _301;
    reg _952;
    wire _948;
    wire _5012;
    wire _5014;
    wire _5016;
    wire _302;
    reg _946;
    wire _942;
    wire _943;
    wire _947;
    wire _949;
    wire _953;
    wire _941;
    wire _957;
    wire _964;
    wire _965;
    wire _966;
    wire [15:0] _5027;
    wire [15:0] _5018;
    wire [15:0] _5019;
    wire [15:0] _5020;
    wire [15:0] _5021;
    wire [15:0] _5022;
    wire [15:0] _5028;
    wire [15:0] _5030;
    wire [15:0] _303;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1158;
    wire _1165;
    wire [2:0] _5047;
    wire [2:0] _5048;
    wire [2:0] _5066;
    wire [2:0] _5068;
    wire [2:0] _304;
    reg [2:0] g_run;
    wire _938;
    wire [1:0] _306;
    wire _933;
    wire _934;
    wire _939;
    wire _2276;
    wire _2277;
    wire _2280;
    wire _905;
    wire _906;
    reg _902;
    wire _903;
    wire _895;
    wire _894;
    wire _893;
    wire _892;
    wire _891;
    wire _890;
    wire _889;
    wire _888;
    wire [2:0] _308;
    reg _896;
    reg _899;
    wire _904;
    wire _310;
    wire _907;
    wire _1153;
    wire _863;
    wire _864;
    wire _1150;
    wire _1149;
    wire _1151;
    wire _1154;
    wire _1155;
    wire _1156;
    wire _1147;
    wire _1146;
    wire _1148;
    wire _1157;
    wire _2281;
    wire _2287;
    wire _5069;
    wire _5070;
    wire _5071;
    wire _5075;
    wire _4711;
    wire _5077;
    wire _4724;
    wire _4722;
    wire _4725;
    wire _4726;
    wire _5079;
    wire _311;
    reg _4339;
    wire _5081;
    wire _312;
    wire _1142;
    wire _314;
    wire _1143;
    wire _1144;
    wire _1145;
    wire _4598;
    wire _4597;
    wire _4599;
    wire _4600;
    wire _4602;
    wire [15:0] _5092;
    wire [15:0] _5094;
    wire [15:0] _315;
    reg [15:0] g_ph;
    wire _859;
    wire _789;
    wire _788;
    wire _787;
    wire _786;
    wire _785;
    wire _784;
    wire _783;
    wire _782;
    reg _790;
    reg _793;
    wire _794;
    wire _813;
    wire _814;
    wire _862;
    wire [17:0] _853;
    wire _851;
    wire _852;
    wire [18:0] _854;
    wire [17:0] _849;
    wire [14:0] _840;
    wire [15:0] _841;
    reg [15:0] _844;
    wire [18:0] _846;
    wire _847;
    wire _848;
    wire [18:0] _850;
    wire _855;
    wire _5095;
    wire _5096;
    wire _5101;
    wire _5103;
    wire _316;
    reg g_hoff;
    wire _796;
    wire [16:0] _812;
    wire [18:0] _818;
    wire _819;
    wire _820;
    wire [18:0] _822;
    wire [17:0] _777;
    wire [18:0] _770;
    wire [15:0] _318;
    wire [14:0] _763;
    wire [15:0] _764;
    wire [18:0] _765;
    wire [16:0] _766;
    wire [18:0] _768;
    wire [18:0] _771;
    reg [18:0] _774;
    wire _775;
    wire _776;
    wire [18:0] _778;
    wire _823;
    wire _837;
    wire _758;
    wire _759;
    wire _756;
    wire _760;
    wire _838;
    wire _856;
    wire _858;
    wire _884;
    wire _752;
    wire _753;
    wire _750;
    wire _754;
    wire _747;
    reg _744;
    wire _737;
    wire _736;
    wire _735;
    wire _734;
    wire _733;
    wire _732;
    wire _731;
    wire _730;
    wire [2:0] _320;
    reg _738;
    reg _741;
    wire _745;
    wire _746;
    wire _748;
    wire _755;
    wire _887;
    wire _908;
    wire [1:0] _322;
    wire _916;
    wire _917;
    wire _324;
    wire _913;
    wire _326;
    wire _328;
    wire _910;
    wire _911;
    wire _912;
    wire _914;
    wire _918;
    wire _919;
    wire _924;
    wire [1:0] _5113;
    wire [1:0] _5165;
    wire _1140;
    wire [1:0] _5167;
    wire _4936;
    wire [1:0] _5174;
    wire _723;
    wire [1:0] _5181;
    wire _720;
    wire _721;
    wire [1:0] _5183;
    wire [1:0] _329;
    reg [1:0] g_mode;
    wire _728;
    wire _729;
    wire _909;
    wire _1109;
    wire _1123;
    wire _1132;
    wire _1138;
    wire _1183;
    wire _1186;
    wire _4771;
    wire _4772;
    wire _5185;
    wire _5188;
    wire _330;
    reg _1107;
    wire _1189;
    wire _1188;
    wire _1190;
    wire _1071;
    wire _1072;
    wire _1065;
    wire [2:0] _1059;
    wire _1054;
    wire g_tx_bit_0;
    wire _1055;
    wire _1056;
    wire _1057;
    wire [2:0] _1060;
    wire _1062;
    wire _1063;
    wire _1028;
    wire _1064;
    wire _1066;
    reg _1069;
    wire _1024;
    wire _1025;
    wire _1070;
    wire _1073;
    wire _3888;
    wire _332;
    wire _3889;
    wire _333;
    wire _3912;
    wire _3914;
    wire _5189;
    wire [5:0] _5195;
    reg [5:0] _5198;
    wire [5:0] _334;
    wire f_tx_empty;
    wire _2266;
    wire _2267;
    wire _2269;
    wire [7:0] _4380;
    wire [6:0] _4256;
    wire [7:0] _4257;
    wire [6:0] _4254;
    wire [7:0] _4255;
    wire [7:0] _4258;
    wire [7:0] _5203;
    wire [7:0] _5204;
    wire [7:0] _5205;
    wire [7:0] _5206;
    wire [7:0] _5199;
    wire [7:0] _5200;
    wire [7:0] _5201;
    wire [7:0] _5202;
    wire [7:0] _5207;
    wire [7:0] _335;
    reg [7:0] g_byte_0;
    wire [7:0] _4381;
    wire _4382;
    wire [7:0] _4390;
    wire _337;
    wire [7:0] _4391;
    wire _4392;
    wire [2:0] _5215;
    wire [5:0] _339;
    wire [5:0] _1015;
    wire _1016;
    wire _1017;
    wire [9:0] _1011;
    wire _1013;
    wire _1014;
    wire _1018;
    wire _1019;
    wire [2:0] _5216;
    wire [2:0] _5217;
    wire [2:0] _5218;
    wire [2:0] _5219;
    wire [2:0] _5209;
    wire [2:0] _5210;
    wire [2:0] _5211;
    wire [2:0] _5212;
    wire [2:0] _5213;
    wire [2:0] _5220;
    wire [2:0] _5222;
    wire [2:0] _340;
    reg [2:0] g_bitpos_0;
    reg _4400;
    wire _342;
    wire [31:0] _344;
    wire [30:0] _5275;
    wire [31:0] _5277;
    wire _5268;
    wire _5269;
    wire [31:0] _5271;
    wire [30:0] _5265;
    wire [31:0] _5267;
    wire [31:0] _5272;
    wire [5:0] _346;
    wire [5:0] _5261;
    wire _5262;
    wire _5263;
    wire [9:0] _5256;
    wire _5258;
    wire _5259;
    wire _348;
    wire _5255;
    wire _5260;
    wire _5264;
    wire [31:0] _5273;
    wire _996;
    wire _1010;
    wire [31:0] _5274;
    wire [5:0] _350;
    wire [5:0] _5232;
    wire [5:0] _5233;
    wire [5:0] _5234;
    wire [5:0] _5235;
    wire [5:0] _5226;
    wire [5:0] _5227;
    wire [5:0] _5228;
    wire [5:0] _5229;
    wire [5:0] _5230;
    wire [5:0] _5236;
    wire [5:0] _5237;
    wire [5:0] _5239;
    wire [5:0] _351;
    reg [5:0] g_left_0;
    wire _1050;
    wire _1051;
    wire _3841;
    wire _3840;
    wire _3842;
    wire _3843;
    wire [31:0] _5278;
    wire _995;
    wire [31:0] _5279;
    wire [31:0] _5280;
    wire [31:0] _353;
    wire _5246;
    wire _5247;
    wire [31:0] _5249;
    wire [30:0] _5243;
    wire [31:0] _5245;
    wire [31:0] _5250;
    wire [30:0] _5240;
    wire [31:0] _5242;
    wire [31:0] _5251;
    wire [31:0] _5252;
    wire [31:0] _5253;
    wire [31:0] _5254;
    wire [31:0] _5281;
    wire [31:0] _5282;
    wire [31:0] _5284;
    wire [31:0] _354;
    reg [31:0] g_crc_0;
    wire _3847;
    wire _3848;
    wire _4401;
    wire _4402;
    wire _5285;
    wire _5286;
    wire _5288;
    wire _5290;
    wire _355;
    reg g_last_0;
    wire _707;
    wire _704;
    wire _708;
    wire _5292;
    wire _5293;
    wire _5294;
    wire _5296;
    wire _356;
    reg g_prev_0;
    wire _701;
    wire _5297;
    wire _5298;
    wire _357;
    reg _697;
    wire _693;
    wire _5300;
    wire _5302;
    wire _5304;
    wire _358;
    reg _691;
    wire _687;
    wire _688;
    wire _692;
    wire _694;
    wire _698;
    wire _686;
    wire _702;
    wire _709;
    wire _710;
    wire _711;
    wire [15:0] _5315;
    wire [15:0] _5306;
    wire [15:0] _5307;
    wire [15:0] _5308;
    wire [15:0] _5309;
    wire [15:0] _5310;
    wire [15:0] _5316;
    wire [15:0] _5318;
    wire [15:0] _359;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1045;
    wire _1052;
    wire [2:0] _5335;
    wire [2:0] _5336;
    wire [2:0] _5354;
    wire [2:0] _5356;
    wire [2:0] _360;
    reg [2:0] g_run_0;
    wire _683;
    wire [1:0] _362;
    wire _678;
    wire _679;
    wire _684;
    wire _2260;
    wire _2261;
    wire _2264;
    wire _650;
    wire _651;
    reg _647;
    wire _648;
    wire _640;
    wire _639;
    wire _638;
    wire _637;
    wire _636;
    wire _635;
    wire _634;
    wire _633;
    wire [2:0] _364;
    reg _641;
    reg _644;
    wire _649;
    wire _366;
    wire _652;
    wire _1040;
    wire _608;
    wire _609;
    wire _1037;
    wire _1036;
    wire _1038;
    wire _1041;
    wire _1042;
    wire _1043;
    wire _1034;
    wire _1033;
    wire _1035;
    wire _1044;
    wire _2265;
    wire _2271;
    wire _5357;
    wire _5358;
    wire _5359;
    wire _5363;
    wire _5365;
    wire _5367;
    wire _367;
    reg _4316;
    wire _5369;
    wire _368;
    wire _1029;
    wire _1030;
    wire _1031;
    wire _1032;
    wire _4430;
    wire _4429;
    wire _4431;
    wire _4432;
    wire _4434;
    wire [15:0] _5380;
    wire [15:0] _5382;
    wire [15:0] _369;
    reg [15:0] g_ph_0;
    wire _604;
    wire _533;
    wire _532;
    wire _531;
    wire _530;
    wire _529;
    wire _528;
    wire _527;
    wire [7:0] _371;
    reg [7:0] _525;
    wire _526;
    reg _534;
    reg _537;
    wire _538;
    wire _558;
    wire _559;
    wire _607;
    wire [17:0] _598;
    wire _596;
    wire _597;
    wire [18:0] _599;
    wire [17:0] _594;
    wire [14:0] _585;
    wire [15:0] _586;
    reg [15:0] _589;
    wire gnd;
    wire [18:0] _591;
    wire _592;
    wire _593;
    wire [18:0] _595;
    wire _600;
    wire _5383;
    wire _5384;
    wire _5389;
    wire _5391;
    wire _372;
    reg g_hoff_0;
    wire _540;
    wire [16:0] _557;
    wire [18:0] _563;
    wire _564;
    wire _565;
    wire [18:0] _567;
    wire [17:0] _518;
    wire [18:0] _511;
    wire [15:0] _374;
    wire [14:0] _504;
    wire [15:0] _505;
    wire [18:0] _506;
    wire [16:0] _507;
    wire [18:0] _509;
    wire [18:0] _512;
    reg [18:0] _515;
    wire _516;
    wire _517;
    wire [18:0] _519;
    wire _568;
    wire _582;
    wire _499;
    wire _500;
    wire _497;
    wire _501;
    wire _583;
    wire _601;
    wire _603;
    wire _629;
    wire [1:0] _376;
    wire _493;
    wire _494;
    wire _495;
    wire _488;
    reg _485;
    wire _478;
    wire _477;
    wire _476;
    wire _475;
    wire _474;
    wire _473;
    wire _472;
    wire _471;
    wire [2:0] _378;
    reg _479;
    reg _482;
    wire _486;
    wire _487;
    wire _489;
    wire _496;
    wire _632;
    wire _380;
    wire _653;
    wire _466;
    wire _467;
    wire _654;
    wire [1:0] _5453;
    wire _1027;
    wire [1:0] _5455;
    wire _5224;
    wire [1:0] _5462;
    wire _461;
    wire [1:0] _5469;
    wire _458;
    wire _459;
    wire [1:0] _5471;
    wire [1:0] _381;
    reg [1:0] g_mode_0;
    wire _491;
    wire _2308;
    wire _4529;
    wire _5477;
    wire _4525;
    wire [2:0] _3478;
    wire [2:0] _3477;
    wire [2:0] _3476;
    wire [2:0] _3475;
    reg [2:0] _3479;
    wire [111:0] _1694;
    wire _3471;
    wire [111:0] _1688;
    wire _3470;
    wire _3469;
    wire _3468;
    reg _3472;
    wire _5472;
    wire _5473;
    wire [2:0] _5475;
    wire [2:0] _382;
    wire _4523;
    wire _4526;
    wire _4527;
    wire _5479;
    wire _383;
    reg _4311;
    wire _385;
    wire _4307;
    wire _387;
    wire _4308;
    wire _4312;
    wire _4313;
    wire _4318;
    wire _4323;
    wire f_pkt_tx_req0;
    wire _4530;
    wire _4305;
    wire _2417;
    wire _2421;
    wire _4304;
    wire _4306;
    wire f_pkt_g0;
    wire _5480;
    wire _5482;
    wire _5484;
    wire _389;
    wire f_spec_we;
    wire _5486;
    wire _390;
    reg _2413;
    wire f_rmw_go;
    wire [11:0] _4702;
    wire [7:0] _5487;
    wire _2419;
    wire _392;
    wire _2418;
    wire f_store_we;
    wire [7:0] _5488;
    wire [7:0] _5490;
    wire _2415;
    wire f_fetch_rd;
    wire [7:0] _5493;
    wire [127:0] _5579;
    reg [127:0] _5586;
    wire [127:0] _393;
    wire _1293;
    wire _1294;
    wire [127:0] _1295;
    wire [511:0] _1308;
    wire [111:0] _1309;
    wire [7:0] _1313;
    wire _1314;
    wire [2:0] _1353;
    wire _1380;
    wire [2:0] _1381;
    wire _1436;
    wire [2:0] _1437;
    wire _1548;
    wire [2:0] _1549;
    reg [2:0] f_adjage0;
    reg [2:0] _4165;
    wire [2:0] _4167;
    wire [15:0] _5601;
    wire [15:0] _5598;
    wire _5594;
    wire _5595;
    wire [8:0] _1342;
    wire _1343;
    wire [5:0] _1340;
    wire [5:0] _1339;
    wire _1341;
    wire [8:0] _5587;
    wire [8:0] _5588;
    wire [8:0] _5590;
    wire [8:0] _394;
    reg [8:0] _1335;
    wire [2:0] _1336;
    wire _1338;
    wire [1:0] _1332;
    reg f_tick;
    wire _5596;
    wire [15:0] _5599;
    wire _5591;
    wire _5592;
    wire [15:0] _5602;
    wire [15:0] _5604;
    wire [15:0] _395;
    reg [15:0] _1284;
    wire [1:0] _1726;
    reg [15:0] _1727;
    wire _1729;
    wire _1797;
    reg [7:0] _1269;
    wire [7:0] f_chg_now;
    wire _5606;
    wire [7:0] _5608;
    wire _5605;
    wire [7:0] _5609;
    wire [7:0] _5611;
    wire [7:0] _396;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _1720;
    wire _1722;
    wire _1723;
    wire [7:0] f_chgmask1;
    wire _1719;
    wire _1724;
    wire [7:0] _1713;
    wire [7:0] _1711;
    wire vdd;
    wire _398;
    wire _400;
    wire [7:0] _402;
    reg [7:0] _470;
    reg [7:0] _1253;
    wire [7:0] _1712;
    wire [7:0] _1714;
    wire _1716;
    wire [111:0] _1682;
    wire f_valid1;
    wire _1717;
    wire _1725;
    wire _1798;
    wire _1808;
    wire _1847;
    wire _1848;
    wire _1852;
    wire f_fire1;
    wire [1:0] _2148;
    wire [1:0] f_winner;
    reg [2:0] _4152;
    wire [2:0] f_a_rst;
    wire _5612;
    wire _1232;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5613;
    wire [15:0] _5623;
    wire [15:0] _5625;
    wire [15:0] _403;
    reg [15:0] f_clk0;
    wire [1:0] _2504;
    reg [15:0] _2505;
    wire [15:0] _2503;
    wire _2506;
    wire [63:0] _1331;
    wire _2501;
    wire _2499;
    wire _2500;
    wire _2502;
    wire _2507;
    wire _2512;
    wire _2520;
    wire f_viol_now;
    wire [2:0] _5631;
    wire [2:0] _5634;
    wire _5627;
    wire [2:0] _5635;
    wire _5626;
    wire [2:0] _5638;
    wire [2:0] _5640;
    wire [2:0] _404;
    reg [2:0] f_beat;
    wire _5643;
    wire [127:0] _5644;
    wire _5641;
    wire [127:0] _5645;
    wire [127:0] _405;
    reg [127:0] _1238;
    wire [511:0] _1248;
    wire [111:0] _1249;
    wire f_valid0;
    wire _1260;
    wire _1277;
    wire _1574;
    wire _1620;
    wire _1667;
    wire f_in_eval;
    wire _1668;
    wire _1677;
    wire f_fire0;
    wire _1854;
    wire _1998;
    wire _2142;
    wire [1:0] _5664;
    wire _5649;
    wire [1:0] _5651;
    wire _5647;
    wire [1:0] _5665;
    wire _5646;
    wire [1:0] _5668;
    wire _407;
    wire [1:0] _5670;
    wire [1:0] _5672;
    wire [1:0] _408;
    reg [1:0] _1225;
    wire _2312;
    wire _410;
    wire _3585;
    wire _3587;
    wire _5674;
    wire _5684;
    wire _411;
    reg f_sweeping;
    wire _5697;
    wire _412;
    reg f_image_valid;
    wire _414;
    wire _2389;
    wire _2390;
    wire [7:0] _5721;
    wire [7:0] _415;
    reg [7:0] f_pout;
    wire _3510;
    wire [23:0] _417;
    wire [2:0] _3506;
    reg _3517;
    wire [7:0] _3581;
    wire [7:0] _5723;
    assign _429 = { _425,
                    _428 };
    assign _434 = 8'b00000000;
    assign _456 = _432 ? _455 : _435;
    assign _3 = _456;
    always @(posedge _400) begin
        if (_398)
            _435 <= _434;
        else
            _435 <= _3;
    end
    assign _671 = 3'b000;
    assign _712 = 3'b001;
    assign _713 = _711 ? _712 : _676;
    assign _674 = 3'b100;
    assign _673 = 3'b010;
    assign _675 = f_lane0_out ? _674 : _673;
    assign _676 = _669 ? _675 : _672;
    assign _714 = _654 ? _713 : _676;
    assign _716 = _461 ? _671 : _714;
    assign _718 = _459 ? _671 : _716;
    assign _6 = _718;
    always @(posedge _400) begin
        if (_398)
            _672 <= _671;
        else
            _672 <= _6;
    end
    assign _993 = { _499,
                    _986,
                    _989,
                    _992,
                    gnd,
                    _672 };
    assign _968 = _966 ? _712 : _931;
    assign _930 = f_lane1_out ? _674 : _673;
    assign _931 = _924 ? _930 : _927;
    assign _969 = _909 ? _968 : _931;
    assign _971 = _723 ? _671 : _969;
    assign _973 = _721 ? _671 : _971;
    assign _7 = _973;
    always @(posedge _400) begin
        if (_398)
            _927 <= _671;
        else
            _927 <= _7;
    end
    assign _983 = { _758,
                    _976,
                    _979,
                    _982,
                    gnd,
                    _927 };
    assign _994 = { _983,
                    _993 };
    assign _1100 = 8'b00000001;
    assign _1101 = _1095 + _1100;
    assign _1096 = 8'b11111111;
    assign _1097 = _1095 == _1096;
    assign _1098 = ~ _1097;
    assign _1089 = ~ _1025;
    assign _1086 = _1060 == _671;
    assign _1087 = ~ _1086;
    assign _1083 = _466 | _499;
    assign _1080 = ~ _1027;
    assign _1081 = _459 & _1080;
    assign _1082 = _1081 & _385;
    assign _1084 = _1082 & _1083;
    assign _1088 = _1084 & _1087;
    assign _1090 = _1088 & _1089;
    assign _1079 = _1073 & _1078;
    assign _1091 = _1079 | _1090;
    assign _1092 = _1091 | _37;
    assign _1099 = _1092 & _1098;
    assign _1102 = _1099 ? _1101 : _1095;
    assign _1104 = _14 ? _434 : _1102;
    assign _9 = _1104;
    always @(posedge _400) begin
        if (_398)
            _1095 <= _434;
        else
            _1095 <= _9;
    end
    assign _1216 = _1210 + _1100;
    assign _1212 = _1210 == _1096;
    assign _1213 = ~ _1212;
    assign _1204 = ~ _1138;
    assign _1201 = _1173 == _671;
    assign _1202 = ~ _1201;
    assign _1198 = _728 | _758;
    assign _1195 = ~ _1140;
    assign _1196 = _721 & _1195;
    assign _1197 = _1196 & _328;
    assign _1199 = _1197 & _1198;
    assign _1203 = _1199 & _1202;
    assign _1205 = _1203 & _1204;
    assign _1078 = _332 ? _1077 : _1075;
    assign _1193 = _1190 & _1078;
    assign _1194 = _1192 | _1193;
    assign _1206 = _1194 | _1205;
    assign _1207 = _1206 | _36;
    assign _1214 = _1207 & _1213;
    assign _1217 = _1214 ? _1216 : _1210;
    assign _1219 = _14 ? _434 : _1217;
    assign _10 = _1219;
    always @(posedge _400) begin
        if (_398)
            _1210 <= _434;
        else
            _1210 <= _10;
    end
    assign _2200 = _2194 + _1100;
    assign _2196 = _2194 == _1096;
    assign _2197 = ~ _2196;
    assign _2190 = _2187 & _1075;
    assign _2191 = _2189 | _2190;
    assign _2198 = _2191 & _2197;
    assign _2201 = _2198 ? _2200 : _2194;
    assign _2203 = _14 ? _434 : _2201;
    assign _11 = _2203;
    always @(posedge _400) begin
        if (_398)
            _2194 <= _434;
        else
            _2194 <= _11;
    end
    assign _2215 = _2209 + _1100;
    assign _2211 = _2209 == _1096;
    assign _2212 = ~ _2211;
    assign _2213 = _2206 & _2212;
    assign _2216 = _2213 ? _2215 : _2209;
    assign _2218 = _14 ? _434 : _2216;
    assign _12 = _2218;
    always @(posedge _400) begin
        if (_398)
            _2209 <= _434;
        else
            _2209 <= _12;
    end
    assign _2242 = _2236 + _1100;
    assign _2238 = _2236 == _1096;
    assign _2239 = ~ _2238;
    assign _2240 = _2233 & _2239;
    assign _2243 = _2240 ? _2242 : _2236;
    assign _14 = host_drop_clear;
    assign _2245 = _14 ? _434 : _2243;
    assign _15 = _2245;
    always @(posedge _400) begin
        if (_398)
            _2236 <= _434;
        else
            _2236 <= _15;
    end
    assign _2246 = { _2236,
                     _2209,
                     _2194,
                     _1210,
                     _1095 };
    assign _2295 = 1'b0;
    assign _2297 = 1'b1;
    assign _2259 = f_act_en & _2258;
    assign _2293 = _2259 & _2292;
    assign _2298 = _2293 ? _2297 : _2296;
    assign _2300 = _29 ? _2295 : _2298;
    assign _17 = _2300;
    always @(posedge _400) begin
        if (_398)
            _2296 <= _2295;
        else
            _2296 <= _17;
    end
    assign _2309 = { _2307,
                     _2308 };
    assign _2382 = _2378 ? _2370 : _2381;
    assign _2384 = _29 ? _671 : _2382;
    assign _22 = _2384;
    always @(posedge _400) begin
        if (_398)
            _2381 <= _671;
        else
            _2381 <= _22;
    end
    assign _2377 = ~ _2376;
    assign _2367 = _2314 ? _712 : _673;
    assign _2363 = 3'b011;
    assign _2364 = _2330 ? _2363 : _674;
    assign _2368 = _2325 ? _2367 : _2364;
    assign _2359 = 3'b101;
    assign _2358 = 3'b110;
    assign _2360 = _2344 ? _2359 : _2358;
    assign _2357 = 3'b111;
    assign _2361 = _2346 ? _2360 : _2357;
    assign _2369 = _2340 ? _2368 : _2361;
    assign _2345 = _223 & _332;
    assign _2341 = _392 | _54;
    assign _2342 = _2341 | _27;
    assign _2343 = _2342 | _196;
    assign _2344 = f_sweeping & _2343;
    assign _2346 = _2344 | _2345;
    assign _2354 = _2346 | _2353;
    assign _2336 = f_image_valid & _2335;
    assign _2337 = ~ _2336;
    assign _2338 = _414 & _2337;
    assign _2328 = _25[1:1];
    assign _2329 = _2328 & _2307;
    assign _25 = host_lane_we;
    assign _2326 = _25[0:0];
    assign _2327 = _2326 & _2308;
    assign _2330 = _2327 | _2329;
    assign _2339 = _2330 | _2338;
    assign _2322 = _2222 | _2321;
    assign _2318 = _54 & _2312;
    assign _2323 = _2318 & _2322;
    assign _2316 = ~ _2312;
    assign _27 = host_cov_re;
    assign _2315 = _54 | _27;
    assign _2317 = _2315 & _2316;
    assign _2324 = _2317 | _2323;
    assign _2313 = ~ _2312;
    assign _2310 = _392 | _389;
    assign _2314 = _2310 & _2313;
    assign _2325 = _2314 | _2324;
    assign _2340 = _2325 | _2339;
    assign _2355 = _2340 | _2354;
    assign _2370 = _2355 ? _2369 : _671;
    assign _2372 = _2370 == _671;
    assign _2373 = ~ _2372;
    assign _2378 = _2373 & _2377;
    assign _2386 = _2378 ? _2297 : _2376;
    assign _29 = host_err_clear;
    assign _2388 = _29 ? _2295 : _2386;
    assign _30 = _2388;
    always @(posedge _400) begin
        if (_398)
            _2376 <= _2295;
        else
            _2376 <= _30;
    end
    assign _2231 = _2227 == _2230;
    assign _2232 = ~ _2231;
    assign _2223 = _2219 & _2222;
    assign _2233 = _2223 & _2232;
    assign _2395 = _2233 ? _2297 : _2393;
    assign _2397 = _2390 ? _2295 : _2395;
    assign _32 = _2397;
    always @(posedge _400) begin
        if (_398)
            _2393 <= _2295;
        else
            _2393 <= _32;
    end
    assign _2206 = _93 & _2205;
    assign _2402 = _2206 ? _2297 : _2400;
    assign _2404 = _2390 ? _2295 : _2402;
    assign _34 = _2404;
    always @(posedge _400) begin
        if (_398)
            _2400 <= _2295;
        else
            _2400 <= _34;
    end
    assign _2443 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2443;
    assign _36 = f_pkt_drop1;
    assign _2467 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2467;
    assign _37 = f_pkt_drop0;
    assign _2474 = _37 | _36;
    assign _2472 = _333 & _1077;
    assign _2188 = ~ _2187;
    assign _2181 = _1222 & f_eng_push;
    assign _2189 = _2181 & _2188;
    assign _1191 = ~ _1190;
    assign _1187 = _1107 & _1186;
    assign _1192 = _1187 & _1191;
    assign _2469 = _1192 | _2189;
    assign _38 = _2469;
    assign _2470 = f_rx_push & _1075;
    assign _2471 = _2470 | _38;
    assign _2473 = _2471 | _2472;
    assign _2475 = _2473 | _2474;
    assign _2480 = _2475 ? _2297 : _2478;
    assign _2482 = _2390 ? _2295 : _2480;
    assign _39 = _2482;
    always @(posedge _400) begin
        if (_398)
            _2478 <= _2295;
        else
            _2478 <= _39;
    end
    assign _2486 = _1331[61:61];
    assign _2487 = f_entry_now & _2486;
    assign _2492 = _2487 ? _2297 : _2490;
    assign _43 = host_irq_ack;
    assign _2494 = _43 ? _2295 : _2492;
    assign _2496 = _2390 ? _2295 : _2494;
    assign _44 = _2496;
    always @(posedge _400) begin
        if (_398)
            _2490 <= _2295;
        else
            _2490 <= _44;
    end
    assign _2525 = f_policy == _2524;
    assign _2527 = _2525 ? _2297 : _2485;
    assign _2523 = f_policy == _3428;
    assign _2529 = _2523 ? _2297 : _2527;
    assign _2530 = f_viol_now ? _2529 : _2485;
    assign _2531 = _2142 ? _2485 : _2530;
    assign _2498 = _1225 == _2609;
    assign _2532 = _2498 ? _2531 : _2485;
    assign _2534 = _2390 ? _2295 : _2532;
    assign _45 = _2534;
    always @(posedge _400) begin
        if (_398)
            _2485 <= _2295;
        else
            _2485 <= _45;
    end
    assign _2549 = ~ _2548;
    assign _47 = host_tx_wm;
    assign _2542 = { gnd,
                     _47 };
    assign _2543 = _2542 < _334;
    assign _2544 = ~ _2543;
    assign _49 = host_tx_wm_en;
    assign _2545 = _49 & _2544;
    assign _2537 = 5'b00001;
    assign _2535 = 5'b00000;
    assign _51 = host_rx_wm;
    assign _2536 = _51 == _2535;
    assign _2538 = _2536 ? _2537 : _51;
    assign _2539 = { gnd,
                     _2538 };
    assign _2540 = _153 < _2539;
    assign _2541 = ~ _2540;
    assign _2546 = _2541 | _2545;
    assign _2550 = _2546 | _2549;
    assign _2551 = _2550 | _2485;
    assign _2552 = _2551 | _2490;
    assign _2654 = ~ f_host_cov_we;
    assign _2653 = ~ _2321;
    assign _2655 = _2653 & _2654;
    assign _2652 = 32'b00000000000000000000000000000000;
    assign _2646 = ~ f_sweeping;
    assign _2644 = ~ _2222;
    assign _2642 = ~ _2321;
    assign _54 = host_cov_we;
    assign _2641 = _54 & _2312;
    assign _2643 = _2641 & _2642;
    assign _2645 = _2643 & _2644;
    assign f_host_cov_we = _2645 & _2646;
    assign _2648 = _2321 | f_host_cov_we;
    assign _2635 = _71[11:0];
    assign _2632 = _2625 < _2622;
    assign _2633 = _2607 & _2632;
    assign _2634 = _2633 ? _2622 : _2625;
    assign _2636 = _2634 < _2635;
    assign _2637 = _2636 ? _2635 : _2634;
    assign _2638 = _2618 ? _2634 : _2637;
    assign _2624 = 12'b000000000000;
    assign _2585 = 12'b111111111111;
    assign _2582 = _2580[11:0];
    assign _2579 = 13'b0000000000000;
    assign _2576 = 10'b0000000000;
    assign _2577 = { _2576,
                     _2573 };
    assign _2578 = _2569 - _2577;
    always @* begin
        case (f_winner)
        0:
            _2553 <= f_adjage0;
        1:
            _2553 <= f_adjage1;
        2:
            _2553 <= f_adjage2;
        default:
            _2553 <= f_adjage3;
        endcase
    end
    assign _55 = _2553;
    always @(posedge _400) begin
        if (_398)
            _2573 <= _671;
        else
            _2573 <= _55;
    end
    assign _2574 = { _2576,
                     _2573 };
    assign _2559 = 13'b1111111111111;
    assign _2558 = _2556[12:0];
    assign _2554 = 16'b0001111111111111;
    assign _2557 = _2554 < _2556;
    assign _2560 = _2557 ? _2559 : _2558;
    assign _56 = _2560;
    always @(posedge _400) begin
        if (_398)
            _2569 <= _2579;
        else
            _2569 <= _56;
    end
    assign _2575 = _2569 < _2574;
    assign _2580 = _2575 ? _2579 : _2578;
    assign _2566 = 13'b0111111111111;
    assign _2581 = _2566 < _2580;
    assign _2584 = _2581 ? _2585 : _2582;
    assign _2561 = 16'b1111111111111111;
    assign _2562 = _2556 == _2561;
    assign _57 = _2562;
    always @(posedge _400) begin
        if (_398)
            _2565 <= _2295;
        else
            _2565 <= _57;
    end
    assign _2586 = _2565 ? _2585 : _2584;
    assign _58 = _2586;
    always @(posedge _400) begin
        if (_398)
            _2625 <= _2624;
        else
            _2625 <= _58;
    end
    assign _2589 = _2556[11:0];
    always @* begin
        case (f_winner)
        0:
            _2555 <= _1278;
        1:
            _2555 <= _1726;
        2:
            _2555 <= _1870;
        default:
            _2555 <= _2014;
        endcase
    end
    always @* begin
        case (_2555)
        0:
            _2556 <= f_clk0;
        1:
            _2556 <= _1284;
        2:
            _2556 <= _1287;
        default:
            _2556 <= _1287;
        endcase
    end
    assign _2587 = 16'b0000111111111111;
    assign _2588 = _2587 < _2556;
    assign _2591 = _2588 ? _2585 : _2589;
    assign _59 = _2591;
    always @(posedge _400) begin
        if (_398)
            _2622 <= _2624;
        else
            _2622 <= _59;
    end
    assign _2626 = _2622 < _2625;
    assign _2627 = _2607 & _2626;
    assign _2628 = _2627 ? _2622 : _2625;
    assign _2619 = _71[23:12];
    assign _2629 = _2619 < _2628;
    assign _2630 = _2629 ? _2619 : _2628;
    assign _2618 = _2602 == _434;
    assign _2631 = _2618 ? _2628 : _2630;
    assign _2614 = _2612[7:0];
    assign _2609 = 2'b10;
    assign _2608 = 2'b01;
    assign _2593 = _2227 == _2230;
    assign _2592 = _2219 & _2222;
    assign _2594 = _2592 & _2593;
    assign _60 = _2594;
    always @(posedge _400) begin
        if (_398)
            _2607 <= _2295;
        else
            _2607 <= _60;
    end
    assign _2610 = _2607 ? _2609 : _2608;
    assign _2604 = 7'b0000000;
    assign _2611 = { _2604,
                     _2610 };
    assign _2602 = _71[31:24];
    assign _2603 = { gnd,
                     _2602 };
    assign _2612 = _2603 + _2611;
    assign _2613 = _2612[8:8];
    assign _2616 = _2613 ? _1096 : _2614;
    assign _2639 = { _2616,
                     _2631,
                     _2638 };
    assign _62 = host_cov_wdata;
    assign _2640 = _2321 ? _2639 : _62;
    always @(posedge _400) begin
        if (_2648)
            _2649[_2601] <= _2640;
    end
    assign _63 = _2230;
    always @(posedge _400) begin
        if (_398)
            _2600 <= _434;
        else
            _2600 <= _63;
    end
    assign _2227 = { _2226,
                     f_winner };
    assign _64 = _2227;
    always @(posedge _400) begin
        if (_398)
            _2230 <= _434;
        else
            _2230 <= _64;
    end
    assign _66 = host_cov_addr;
    assign _2597 = _2222 ? _2230 : _66;
    assign _2595 = ~ _2222;
    assign _68 = host_cover_en;
    assign _2219 = _2142 & _68;
    assign _2596 = _2219 & _2595;
    assign _69 = _2596;
    always @(posedge _400) begin
        if (_398)
            _2222 <= _2295;
        else
            _2222 <= _69;
    end
    assign _70 = _2222;
    always @(posedge _400) begin
        if (_398)
            _2321 <= _2295;
        else
            _2321 <= _70;
    end
    assign _2601 = _2321 ? _2600 : _2597;
    assign _2650 = _2649[_2601];
    always @(posedge _400) begin
        if (_2655)
            _2656 <= _2650;
    end
    assign _71 = _2656;
    assign _2657 = ~ f_sweeping;
    assign _2658 = _2312 & _2657;
    assign _2660 = _2658 ? _71 : _2652;
    assign _3210 = _2665 == _2357;
    assign _3211 = _2662 & _3210;
    assign _3208 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _400) begin
        if (_398)
            _3212 <= _3208;
        else
            if (_3211)
                _3212 <= _92;
    end
    assign _3204 = _2665 == _2358;
    assign _3205 = _2662 & _3204;
    always @(posedge _400) begin
        if (_398)
            _3206 <= _3208;
        else
            if (_3205)
                _3206 <= _92;
    end
    assign _3198 = _2665 == _2359;
    assign _3199 = _2662 & _3198;
    always @(posedge _400) begin
        if (_398)
            _3200 <= _3208;
        else
            if (_3199)
                _3200 <= _92;
    end
    assign _3192 = _2665 == _674;
    assign _3193 = _2662 & _3192;
    always @(posedge _400) begin
        if (_398)
            _3194 <= _3208;
        else
            if (_3193)
                _3194 <= _92;
    end
    assign _3186 = _2665 == _2363;
    assign _3187 = _2662 & _3186;
    always @(posedge _400) begin
        if (_398)
            _3188 <= _3208;
        else
            if (_3187)
                _3188 <= _92;
    end
    assign _3180 = _2665 == _673;
    assign _3181 = _2662 & _3180;
    always @(posedge _400) begin
        if (_398)
            _3182 <= _3208;
        else
            if (_3181)
                _3182 <= _92;
    end
    assign _3174 = _2665 == _712;
    assign _3175 = _2662 & _3174;
    always @(posedge _400) begin
        if (_398)
            _3176 <= _3208;
        else
            if (_3175)
                _3176 <= _92;
    end
    assign _2667 = _2665 + _712;
    assign _2668 = _2662 ? _2667 : _2665;
    assign _74 = _2668;
    always @(posedge _400) begin
        if (_398)
            _2665 <= _671;
        else
            _2665 <= _74;
    end
    assign _3168 = _2665 == _671;
    assign _3169 = _2662 & _3168;
    assign _3135 = _3026 - _3131;
    assign _2676 = 29'b11111111111111111111111111111;
    assign _2675 = 29'b00000000000000000000000000000;
    assign _2678 = 29'b00000000000000000000000000001;
    assign _2679 = ts_hi_m1 + _2678;
    assign _2672 = ts_reg[2:0];
    assign _2674 = _2672 == _2357;
    assign _2680 = _2674 ? _2679 : ts_hi_m1;
    assign _75 = _2680;
    always @(posedge _400) begin
        if (_398)
            ts_hi_m1 <= _2676;
        else
            ts_hi_m1 <= _75;
    end
    assign _3133 = ts_reg[31:3];
    assign _2698 = _2685 + _712;
    assign _2694 = _2685 == _2357;
    assign _2695 = ~ _2694;
    assign _2692 = _1671[0:0];
    assign _2696 = _2692 & _2695;
    assign _2699 = _2696 ? _2698 : _2685;
    assign _2689 = _1671[0:0];
    assign _2690 = ~ _2689;
    assign _2687 = f_changed[0:0];
    assign _2686 = f_chg_now[0:0];
    assign _2688 = _2686 & _2687;
    assign _2691 = _2688 & _2690;
    assign _2701 = _2691 ? _712 : _2699;
    assign _2682 = _1225 == _2608;
    assign _2702 = _2682 ? _2701 : _2685;
    assign _76 = _2702;
    always @(posedge _400) begin
        if (_398)
            _2685 <= _671;
        else
            _2685 <= _76;
    end
    assign _3124 = _1671[0:0];
    assign _3126 = _3124 ? _2685 : _671;
    assign _2719 = _2706 + _712;
    assign _2715 = _2706 == _2357;
    assign _2716 = ~ _2715;
    assign _2713 = _1671[1:1];
    assign _2717 = _2713 & _2716;
    assign _2720 = _2717 ? _2719 : _2706;
    assign _2710 = _1671[1:1];
    assign _2711 = ~ _2710;
    assign _2708 = f_changed[1:1];
    assign _2707 = f_chg_now[1:1];
    assign _2709 = _2707 & _2708;
    assign _2712 = _2709 & _2711;
    assign _2722 = _2712 ? _712 : _2720;
    assign _2703 = _1225 == _2608;
    assign _2723 = _2703 ? _2722 : _2706;
    assign _77 = _2723;
    always @(posedge _400) begin
        if (_398)
            _2706 <= _671;
        else
            _2706 <= _77;
    end
    assign _3121 = _1671[1:1];
    assign _3123 = _3121 ? _2706 : _671;
    assign _3127 = _3083 ? _3126 : _3123;
    assign _2740 = _2727 + _712;
    assign _2736 = _2727 == _2357;
    assign _2737 = ~ _2736;
    assign _2734 = _1671[2:2];
    assign _2738 = _2734 & _2737;
    assign _2741 = _2738 ? _2740 : _2727;
    assign _2731 = _1671[2:2];
    assign _2732 = ~ _2731;
    assign _2729 = f_changed[2:2];
    assign _2728 = f_chg_now[2:2];
    assign _2730 = _2728 & _2729;
    assign _2733 = _2730 & _2732;
    assign _2743 = _2733 ? _712 : _2741;
    assign _2724 = _1225 == _2608;
    assign _2744 = _2724 ? _2743 : _2727;
    assign _78 = _2744;
    always @(posedge _400) begin
        if (_398)
            _2727 <= _671;
        else
            _2727 <= _78;
    end
    assign _3117 = _1671[2:2];
    assign _3119 = _3117 ? _2727 : _671;
    assign _2761 = _2748 + _712;
    assign _2757 = _2748 == _2357;
    assign _2758 = ~ _2757;
    assign _2755 = _1671[3:3];
    assign _2759 = _2755 & _2758;
    assign _2762 = _2759 ? _2761 : _2748;
    assign _2752 = _1671[3:3];
    assign _2753 = ~ _2752;
    assign _2750 = f_changed[3:3];
    assign _2749 = f_chg_now[3:3];
    assign _2751 = _2749 & _2750;
    assign _2754 = _2751 & _2753;
    assign _2764 = _2754 ? _712 : _2762;
    assign _2745 = _1225 == _2608;
    assign _2765 = _2745 ? _2764 : _2748;
    assign _79 = _2765;
    always @(posedge _400) begin
        if (_398)
            _2748 <= _671;
        else
            _2748 <= _79;
    end
    assign _3114 = _1671[3:3];
    assign _3116 = _3114 ? _2748 : _671;
    assign _3120 = _3086 ? _3119 : _3116;
    assign _3128 = _3085 ? _3127 : _3120;
    assign _2782 = _2769 + _712;
    assign _2778 = _2769 == _2357;
    assign _2779 = ~ _2778;
    assign _2776 = _1671[4:4];
    assign _2780 = _2776 & _2779;
    assign _2783 = _2780 ? _2782 : _2769;
    assign _2773 = _1671[4:4];
    assign _2774 = ~ _2773;
    assign _2771 = f_changed[4:4];
    assign _2770 = f_chg_now[4:4];
    assign _2772 = _2770 & _2771;
    assign _2775 = _2772 & _2774;
    assign _2785 = _2775 ? _712 : _2783;
    assign _2766 = _1225 == _2608;
    assign _2786 = _2766 ? _2785 : _2769;
    assign _80 = _2786;
    always @(posedge _400) begin
        if (_398)
            _2769 <= _671;
        else
            _2769 <= _80;
    end
    assign _3109 = _1671[4:4];
    assign _3111 = _3109 ? _2769 : _671;
    assign _2803 = _2790 + _712;
    assign _2799 = _2790 == _2357;
    assign _2800 = ~ _2799;
    assign _2797 = _1671[5:5];
    assign _2801 = _2797 & _2800;
    assign _2804 = _2801 ? _2803 : _2790;
    assign _2794 = _1671[5:5];
    assign _2795 = ~ _2794;
    assign _2792 = f_changed[5:5];
    assign _2791 = f_chg_now[5:5];
    assign _2793 = _2791 & _2792;
    assign _2796 = _2793 & _2795;
    assign _2806 = _2796 ? _712 : _2804;
    assign _2787 = _1225 == _2608;
    assign _2807 = _2787 ? _2806 : _2790;
    assign _81 = _2807;
    always @(posedge _400) begin
        if (_398)
            _2790 <= _671;
        else
            _2790 <= _81;
    end
    assign _3106 = _1671[5:5];
    assign _3108 = _3106 ? _2790 : _671;
    assign _3112 = _3090 ? _3111 : _3108;
    assign _2824 = _2811 + _712;
    assign _2820 = _2811 == _2357;
    assign _2821 = ~ _2820;
    assign _2818 = _1671[6:6];
    assign _2822 = _2818 & _2821;
    assign _2825 = _2822 ? _2824 : _2811;
    assign _2815 = _1671[6:6];
    assign _2816 = ~ _2815;
    assign _2813 = f_changed[6:6];
    assign _2812 = f_chg_now[6:6];
    assign _2814 = _2812 & _2813;
    assign _2817 = _2814 & _2816;
    assign _2827 = _2817 ? _712 : _2825;
    assign _2808 = _1225 == _2608;
    assign _2828 = _2808 ? _2827 : _2811;
    assign _82 = _2828;
    always @(posedge _400) begin
        if (_398)
            _2811 <= _671;
        else
            _2811 <= _82;
    end
    assign _3102 = _1671[6:6];
    assign _3104 = _3102 ? _2811 : _671;
    assign _2845 = _2832 + _712;
    assign _2841 = _2832 == _2357;
    assign _2842 = ~ _2841;
    assign _2839 = _1671[7:7];
    assign _2843 = _2839 & _2842;
    assign _2846 = _2843 ? _2845 : _2832;
    assign _2836 = _1671[7:7];
    assign _2837 = ~ _2836;
    assign _2834 = f_changed[7:7];
    assign _2833 = f_chg_now[7:7];
    assign _2835 = _2833 & _2834;
    assign _2838 = _2835 & _2837;
    assign _2848 = _2838 ? _712 : _2846;
    assign _2829 = _1225 == _2608;
    assign _2849 = _2829 ? _2848 : _2832;
    assign _83 = _2849;
    always @(posedge _400) begin
        if (_398)
            _2832 <= _671;
        else
            _2832 <= _83;
    end
    assign _3099 = _1671[7:7];
    assign _3101 = _3099 ? _2832 : _671;
    assign _3105 = _3093 ? _3104 : _3101;
    assign _3113 = _3092 ? _3112 : _3105;
    assign _3129 = _3089 ? _3128 : _3113;
    assign _3094 = _1700[7:7];
    assign _3093 = _1700[6:6];
    assign _3095 = _3093 | _3094;
    assign _3091 = _1700[5:5];
    assign _3090 = _1700[4:4];
    assign _3092 = _3090 | _3091;
    assign _3096 = _3092 | _3095;
    assign _3087 = _1700[3:3];
    assign _3086 = _1700[2:2];
    assign _3088 = _3086 | _3087;
    assign _3084 = _1700[1:1];
    assign _3083 = _1700[0:0];
    assign _3085 = _3083 | _3084;
    assign _3089 = _3085 | _3088;
    assign _3097 = _3089 | _3096;
    assign _3130 = _3097 ? _3129 : _671;
    assign _2867 = _2854 + _712;
    assign _2863 = _2854 == _2357;
    assign _2864 = ~ _2863;
    assign _2861 = f_changed[0:0];
    assign _2865 = _2861 & _2864;
    assign _2868 = _2865 ? _2867 : _2854;
    assign _2858 = f_changed[0:0];
    assign _2859 = ~ _2858;
    assign _2857 = f_chg_now[0:0];
    assign _2860 = _2857 & _2859;
    assign _2870 = _2860 ? _712 : _2868;
    assign _2851 = _1225 == _2609;
    assign _2856 = _2851 ? _671 : _2854;
    assign _2850 = _1225 == _2608;
    assign _2871 = _2850 ? _2870 : _2856;
    assign _84 = _2871;
    always @(posedge _400) begin
        if (_398)
            _2854 <= _671;
        else
            _2854 <= _84;
    end
    assign _3072 = f_watch[0:0];
    assign _3071 = f_changed[0:0];
    assign _3073 = _3071 & _3072;
    assign _3075 = _3073 ? _2854 : _671;
    assign _2889 = _2876 + _712;
    assign _2885 = _2876 == _2357;
    assign _2886 = ~ _2885;
    assign _2883 = f_changed[1:1];
    assign _2887 = _2883 & _2886;
    assign _2890 = _2887 ? _2889 : _2876;
    assign _2880 = f_changed[1:1];
    assign _2881 = ~ _2880;
    assign _2879 = f_chg_now[1:1];
    assign _2882 = _2879 & _2881;
    assign _2892 = _2882 ? _712 : _2890;
    assign _2873 = _1225 == _2609;
    assign _2878 = _2873 ? _671 : _2876;
    assign _2872 = _1225 == _2608;
    assign _2893 = _2872 ? _2892 : _2878;
    assign _85 = _2893;
    always @(posedge _400) begin
        if (_398)
            _2876 <= _671;
        else
            _2876 <= _85;
    end
    assign _3067 = f_watch[1:1];
    assign _3066 = f_changed[1:1];
    assign _3068 = _3066 & _3067;
    assign _3070 = _3068 ? _2876 : _671;
    assign _3076 = _3070 < _3075;
    assign _3077 = _3076 ? _3075 : _3070;
    assign _2911 = _2898 + _712;
    assign _2907 = _2898 == _2357;
    assign _2908 = ~ _2907;
    assign _2905 = f_changed[2:2];
    assign _2909 = _2905 & _2908;
    assign _2912 = _2909 ? _2911 : _2898;
    assign _2902 = f_changed[2:2];
    assign _2903 = ~ _2902;
    assign _2901 = f_chg_now[2:2];
    assign _2904 = _2901 & _2903;
    assign _2914 = _2904 ? _712 : _2912;
    assign _2895 = _1225 == _2609;
    assign _2900 = _2895 ? _671 : _2898;
    assign _2894 = _1225 == _2608;
    assign _2915 = _2894 ? _2914 : _2900;
    assign _86 = _2915;
    always @(posedge _400) begin
        if (_398)
            _2898 <= _671;
        else
            _2898 <= _86;
    end
    assign _3060 = f_watch[2:2];
    assign _3059 = f_changed[2:2];
    assign _3061 = _3059 & _3060;
    assign _3063 = _3061 ? _2898 : _671;
    assign _2933 = _2920 + _712;
    assign _2929 = _2920 == _2357;
    assign _2930 = ~ _2929;
    assign _2927 = f_changed[3:3];
    assign _2931 = _2927 & _2930;
    assign _2934 = _2931 ? _2933 : _2920;
    assign _2924 = f_changed[3:3];
    assign _2925 = ~ _2924;
    assign _2923 = f_chg_now[3:3];
    assign _2926 = _2923 & _2925;
    assign _2936 = _2926 ? _712 : _2934;
    assign _2917 = _1225 == _2609;
    assign _2922 = _2917 ? _671 : _2920;
    assign _2916 = _1225 == _2608;
    assign _2937 = _2916 ? _2936 : _2922;
    assign _87 = _2937;
    always @(posedge _400) begin
        if (_398)
            _2920 <= _671;
        else
            _2920 <= _87;
    end
    assign _3055 = f_watch[3:3];
    assign _3054 = f_changed[3:3];
    assign _3056 = _3054 & _3055;
    assign _3058 = _3056 ? _2920 : _671;
    assign _3064 = _3058 < _3063;
    assign _3065 = _3064 ? _3063 : _3058;
    assign _3078 = _3065 < _3077;
    assign _3079 = _3078 ? _3077 : _3065;
    assign _2955 = _2942 + _712;
    assign _2951 = _2942 == _2357;
    assign _2952 = ~ _2951;
    assign _2949 = f_changed[4:4];
    assign _2953 = _2949 & _2952;
    assign _2956 = _2953 ? _2955 : _2942;
    assign _2946 = f_changed[4:4];
    assign _2947 = ~ _2946;
    assign _2945 = f_chg_now[4:4];
    assign _2948 = _2945 & _2947;
    assign _2958 = _2948 ? _712 : _2956;
    assign _2939 = _1225 == _2609;
    assign _2944 = _2939 ? _671 : _2942;
    assign _2938 = _1225 == _2608;
    assign _2959 = _2938 ? _2958 : _2944;
    assign _88 = _2959;
    always @(posedge _400) begin
        if (_398)
            _2942 <= _671;
        else
            _2942 <= _88;
    end
    assign _3046 = f_watch[4:4];
    assign _3045 = f_changed[4:4];
    assign _3047 = _3045 & _3046;
    assign _3049 = _3047 ? _2942 : _671;
    assign _2977 = _2964 + _712;
    assign _2973 = _2964 == _2357;
    assign _2974 = ~ _2973;
    assign _2971 = f_changed[5:5];
    assign _2975 = _2971 & _2974;
    assign _2978 = _2975 ? _2977 : _2964;
    assign _2968 = f_changed[5:5];
    assign _2969 = ~ _2968;
    assign _2967 = f_chg_now[5:5];
    assign _2970 = _2967 & _2969;
    assign _2980 = _2970 ? _712 : _2978;
    assign _2961 = _1225 == _2609;
    assign _2966 = _2961 ? _671 : _2964;
    assign _2960 = _1225 == _2608;
    assign _2981 = _2960 ? _2980 : _2966;
    assign _89 = _2981;
    always @(posedge _400) begin
        if (_398)
            _2964 <= _671;
        else
            _2964 <= _89;
    end
    assign _3041 = f_watch[5:5];
    assign _3040 = f_changed[5:5];
    assign _3042 = _3040 & _3041;
    assign _3044 = _3042 ? _2964 : _671;
    assign _3050 = _3044 < _3049;
    assign _3051 = _3050 ? _3049 : _3044;
    assign _2999 = _2986 + _712;
    assign _2995 = _2986 == _2357;
    assign _2996 = ~ _2995;
    assign _2993 = f_changed[6:6];
    assign _2997 = _2993 & _2996;
    assign _3000 = _2997 ? _2999 : _2986;
    assign _2990 = f_changed[6:6];
    assign _2991 = ~ _2990;
    assign _2989 = f_chg_now[6:6];
    assign _2992 = _2989 & _2991;
    assign _3002 = _2992 ? _712 : _3000;
    assign _2983 = _1225 == _2609;
    assign _2988 = _2983 ? _671 : _2986;
    assign _2982 = _1225 == _2608;
    assign _3003 = _2982 ? _3002 : _2988;
    assign _90 = _3003;
    always @(posedge _400) begin
        if (_398)
            _2986 <= _671;
        else
            _2986 <= _90;
    end
    assign _3034 = f_watch[6:6];
    assign _3033 = f_changed[6:6];
    assign _3035 = _3033 & _3034;
    assign _3037 = _3035 ? _2986 : _671;
    assign _3021 = _3008 + _712;
    assign _3017 = _3008 == _2357;
    assign _3018 = ~ _3017;
    assign _3015 = f_changed[7:7];
    assign _3019 = _3015 & _3018;
    assign _3022 = _3019 ? _3021 : _3008;
    assign _3012 = f_changed[7:7];
    assign _3013 = ~ _3012;
    assign _3011 = f_chg_now[7:7];
    assign _3014 = _3011 & _3013;
    assign _3024 = _3014 ? _712 : _3022;
    assign _3005 = _1225 == _2609;
    assign _3010 = _3005 ? _671 : _3008;
    assign _3004 = _1225 == _2608;
    assign _3025 = _3004 ? _3024 : _3010;
    assign _91 = _3025;
    always @(posedge _400) begin
        if (_398)
            _3008 <= _671;
        else
            _3008 <= _91;
    end
    assign _3029 = f_watch[7:7];
    assign _3028 = f_changed[7:7];
    assign _3030 = _3028 & _3029;
    assign _3032 = _3030 ? _3008 : _671;
    assign _3038 = _3032 < _3037;
    assign _3039 = _3038 ? _3037 : _3032;
    assign _3052 = _3039 < _3051;
    assign _3053 = _3052 ? _3051 : _3039;
    assign _3080 = _3053 < _3079;
    assign _3081 = _3080 ? _3079 : _3053;
    assign _3082 = f_unexp_now ? _3081 : _671;
    assign _3131 = f_amb_now ? _3130 : _3082;
    assign _3026 = ts_reg[2:0];
    assign _3132 = _3026 < _3131;
    assign _3134 = _3132 ? ts_hi_m1 : _3133;
    assign _3136 = { _3134,
                     _3135 };
    assign _3140 = { _3136,
                     _2226,
                     _3139,
                     _1253 };
    always @(posedge _400) begin
        if (_398)
            _3143 <= _3208;
        else
            _3143 <= _3140;
    end
    assign _92 = _3143;
    always @(posedge _400) begin
        if (_398)
            _3170 <= _3208;
        else
            if (_3169)
                _3170 <= _92;
    end
    assign _3163 = _3161 + _712;
    assign _2547 = 4'b0000;
    assign _3152 = 4'b0001;
    assign _3153 = _94 + _3152;
    assign _3151 = _94 - _3152;
    assign _3154 = _2662 ? _3153 : _3151;
    assign _2204 = 4'b1000;
    assign _2205 = _94 == _2204;
    assign _2661 = ~ _2205;
    always @(posedge _400) begin
        if (_398)
            _3146 <= _2295;
        else
            _3146 <= f_viol_now;
    end
    assign _93 = _3146;
    assign _2662 = _93 & _2661;
    assign _3149 = _2662 ^ _3148;
    assign _3155 = _3149 ? _3154 : _94;
    always @(posedge _400) begin
        if (_398)
            _3158 <= _2547;
        else
            _3158 <= _3155;
    end
    assign _94 = _3158;
    assign _2548 = _94 == _2547;
    assign _3147 = ~ _2548;
    assign _96 = host_vlog_pop;
    assign _3148 = _96 & _3147;
    assign _3164 = _3148 ? _3163 : _3161;
    assign _97 = _3164;
    always @(posedge _400) begin
        if (_398)
            _3161 <= _671;
        else
            _3161 <= _97;
    end
    always @* begin
        case (_3161)
        0:
            _3213 <= _3170;
        1:
            _3213 <= _3176;
        2:
            _3213 <= _3182;
        3:
            _3213 <= _3188;
        4:
            _3213 <= _3194;
        5:
            _3213 <= _3200;
        6:
            _3213 <= _3206;
        default:
            _3213 <= _3212;
        endcase
    end
    assign _3420 = 5'b11111;
    assign _3421 = _3220 == _3420;
    assign _3422 = _3217 & _3421;
    always @(posedge _400) begin
        if (_398)
            _3423 <= _434;
        else
            if (_3422)
                _3423 <= _272;
    end
    assign _3414 = 5'b11110;
    assign _3415 = _3220 == _3414;
    assign _3416 = _3217 & _3415;
    always @(posedge _400) begin
        if (_398)
            _3417 <= _434;
        else
            if (_3416)
                _3417 <= _272;
    end
    assign _3408 = 5'b11101;
    assign _3409 = _3220 == _3408;
    assign _3410 = _3217 & _3409;
    always @(posedge _400) begin
        if (_398)
            _3411 <= _434;
        else
            if (_3410)
                _3411 <= _272;
    end
    assign _3402 = 5'b11100;
    assign _3403 = _3220 == _3402;
    assign _3404 = _3217 & _3403;
    always @(posedge _400) begin
        if (_398)
            _3405 <= _434;
        else
            if (_3404)
                _3405 <= _272;
    end
    assign _3396 = 5'b11011;
    assign _3397 = _3220 == _3396;
    assign _3398 = _3217 & _3397;
    always @(posedge _400) begin
        if (_398)
            _3399 <= _434;
        else
            if (_3398)
                _3399 <= _272;
    end
    assign _3390 = 5'b11010;
    assign _3391 = _3220 == _3390;
    assign _3392 = _3217 & _3391;
    always @(posedge _400) begin
        if (_398)
            _3393 <= _434;
        else
            if (_3392)
                _3393 <= _272;
    end
    assign _3384 = 5'b11001;
    assign _3385 = _3220 == _3384;
    assign _3386 = _3217 & _3385;
    always @(posedge _400) begin
        if (_398)
            _3387 <= _434;
        else
            if (_3386)
                _3387 <= _272;
    end
    assign _3378 = 5'b11000;
    assign _3379 = _3220 == _3378;
    assign _3380 = _3217 & _3379;
    always @(posedge _400) begin
        if (_398)
            _3381 <= _434;
        else
            if (_3380)
                _3381 <= _272;
    end
    assign _3372 = 5'b10111;
    assign _3373 = _3220 == _3372;
    assign _3374 = _3217 & _3373;
    always @(posedge _400) begin
        if (_398)
            _3375 <= _434;
        else
            if (_3374)
                _3375 <= _272;
    end
    assign _3366 = 5'b10110;
    assign _3367 = _3220 == _3366;
    assign _3368 = _3217 & _3367;
    always @(posedge _400) begin
        if (_398)
            _3369 <= _434;
        else
            if (_3368)
                _3369 <= _272;
    end
    assign _3360 = 5'b10101;
    assign _3361 = _3220 == _3360;
    assign _3362 = _3217 & _3361;
    always @(posedge _400) begin
        if (_398)
            _3363 <= _434;
        else
            if (_3362)
                _3363 <= _272;
    end
    assign _3354 = 5'b10100;
    assign _3355 = _3220 == _3354;
    assign _3356 = _3217 & _3355;
    always @(posedge _400) begin
        if (_398)
            _3357 <= _434;
        else
            if (_3356)
                _3357 <= _272;
    end
    assign _3348 = 5'b10011;
    assign _3349 = _3220 == _3348;
    assign _3350 = _3217 & _3349;
    always @(posedge _400) begin
        if (_398)
            _3351 <= _434;
        else
            if (_3350)
                _3351 <= _272;
    end
    assign _3342 = 5'b10010;
    assign _3343 = _3220 == _3342;
    assign _3344 = _3217 & _3343;
    always @(posedge _400) begin
        if (_398)
            _3345 <= _434;
        else
            if (_3344)
                _3345 <= _272;
    end
    assign _3336 = 5'b10001;
    assign _3337 = _3220 == _3336;
    assign _3338 = _3217 & _3337;
    always @(posedge _400) begin
        if (_398)
            _3339 <= _434;
        else
            if (_3338)
                _3339 <= _272;
    end
    assign _3330 = 5'b10000;
    assign _3331 = _3220 == _3330;
    assign _3332 = _3217 & _3331;
    always @(posedge _400) begin
        if (_398)
            _3333 <= _434;
        else
            if (_3332)
                _3333 <= _272;
    end
    assign _3324 = 5'b01111;
    assign _3325 = _3220 == _3324;
    assign _3326 = _3217 & _3325;
    always @(posedge _400) begin
        if (_398)
            _3327 <= _434;
        else
            if (_3326)
                _3327 <= _272;
    end
    assign _3318 = 5'b01110;
    assign _3319 = _3220 == _3318;
    assign _3320 = _3217 & _3319;
    always @(posedge _400) begin
        if (_398)
            _3321 <= _434;
        else
            if (_3320)
                _3321 <= _272;
    end
    assign _3312 = 5'b01101;
    assign _3313 = _3220 == _3312;
    assign _3314 = _3217 & _3313;
    always @(posedge _400) begin
        if (_398)
            _3315 <= _434;
        else
            if (_3314)
                _3315 <= _272;
    end
    assign _3306 = 5'b01100;
    assign _3307 = _3220 == _3306;
    assign _3308 = _3217 & _3307;
    always @(posedge _400) begin
        if (_398)
            _3309 <= _434;
        else
            if (_3308)
                _3309 <= _272;
    end
    assign _3300 = 5'b01011;
    assign _3301 = _3220 == _3300;
    assign _3302 = _3217 & _3301;
    always @(posedge _400) begin
        if (_398)
            _3303 <= _434;
        else
            if (_3302)
                _3303 <= _272;
    end
    assign _3294 = 5'b01010;
    assign _3295 = _3220 == _3294;
    assign _3296 = _3217 & _3295;
    always @(posedge _400) begin
        if (_398)
            _3297 <= _434;
        else
            if (_3296)
                _3297 <= _272;
    end
    assign _3288 = 5'b01001;
    assign _3289 = _3220 == _3288;
    assign _3290 = _3217 & _3289;
    always @(posedge _400) begin
        if (_398)
            _3291 <= _434;
        else
            if (_3290)
                _3291 <= _272;
    end
    assign _3282 = 5'b01000;
    assign _3283 = _3220 == _3282;
    assign _3284 = _3217 & _3283;
    always @(posedge _400) begin
        if (_398)
            _3285 <= _434;
        else
            if (_3284)
                _3285 <= _272;
    end
    assign _3276 = 5'b00111;
    assign _3277 = _3220 == _3276;
    assign _3278 = _3217 & _3277;
    always @(posedge _400) begin
        if (_398)
            _3279 <= _434;
        else
            if (_3278)
                _3279 <= _272;
    end
    assign _3270 = 5'b00110;
    assign _3271 = _3220 == _3270;
    assign _3272 = _3217 & _3271;
    always @(posedge _400) begin
        if (_398)
            _3273 <= _434;
        else
            if (_3272)
                _3273 <= _272;
    end
    assign _3264 = 5'b00101;
    assign _3265 = _3220 == _3264;
    assign _3266 = _3217 & _3265;
    always @(posedge _400) begin
        if (_398)
            _3267 <= _434;
        else
            if (_3266)
                _3267 <= _272;
    end
    assign _3258 = 5'b00100;
    assign _3259 = _3220 == _3258;
    assign _3260 = _3217 & _3259;
    always @(posedge _400) begin
        if (_398)
            _3261 <= _434;
        else
            if (_3260)
                _3261 <= _272;
    end
    assign _3252 = 5'b00011;
    assign _3253 = _3220 == _3252;
    assign _3254 = _3217 & _3253;
    always @(posedge _400) begin
        if (_398)
            _3255 <= _434;
        else
            if (_3254)
                _3255 <= _272;
    end
    assign _3246 = 5'b00010;
    assign _3247 = _3220 == _3246;
    assign _3248 = _3217 & _3247;
    always @(posedge _400) begin
        if (_398)
            _3249 <= _434;
        else
            if (_3248)
                _3249 <= _272;
    end
    assign _3241 = _3220 == _2537;
    assign _3242 = _3217 & _3241;
    always @(posedge _400) begin
        if (_398)
            _3243 <= _434;
        else
            if (_3242)
                _3243 <= _272;
    end
    assign _3222 = _3220 + _2537;
    assign _3223 = _3217 ? _3222 : _3220;
    assign _100 = _3223;
    always @(posedge _400) begin
        if (_398)
            _3220 <= _2535;
        else
            _3220 <= _100;
    end
    assign _3235 = _3220 == _2535;
    assign _3236 = _3217 & _3235;
    always @(posedge _400) begin
        if (_398)
            _3237 <= _434;
        else
            if (_3236)
                _3237 <= _272;
    end
    assign _3230 = _3228 + _2537;
    assign _3231 = _3225 ? _3230 : _3228;
    assign _101 = _3231;
    always @(posedge _400) begin
        if (_398)
            _3228 <= _2535;
        else
            _3228 <= _101;
    end
    always @* begin
        case (_3228)
        0:
            _3424 <= _3237;
        1:
            _3424 <= _3243;
        2:
            _3424 <= _3249;
        3:
            _3424 <= _3255;
        4:
            _3424 <= _3261;
        5:
            _3424 <= _3267;
        6:
            _3424 <= _3273;
        7:
            _3424 <= _3279;
        8:
            _3424 <= _3285;
        9:
            _3424 <= _3291;
        10:
            _3424 <= _3297;
        11:
            _3424 <= _3303;
        12:
            _3424 <= _3309;
        13:
            _3424 <= _3315;
        14:
            _3424 <= _3321;
        15:
            _3424 <= _3327;
        16:
            _3424 <= _3333;
        17:
            _3424 <= _3339;
        18:
            _3424 <= _3345;
        19:
            _3424 <= _3351;
        20:
            _3424 <= _3357;
        21:
            _3424 <= _3363;
        22:
            _3424 <= _3369;
        23:
            _3424 <= _3375;
        24:
            _3424 <= _3381;
        25:
            _3424 <= _3387;
        26:
            _3424 <= _3393;
        27:
            _3424 <= _3399;
        28:
            _3424 <= _3405;
        29:
            _3424 <= _3411;
        30:
            _3424 <= _3417;
        default:
            _3424 <= _3423;
        endcase
    end
    assign _3425 = 32'b00000000000000000000000000000001;
    assign _3426 = ts_reg + _3425;
    assign _105 = _3426;
    always @(posedge _400) begin
        if (_398)
            ts_reg <= _2652;
        else
            ts_reg <= _105;
    end
    assign _3428 = 2'b00;
    assign _3137 = { _2512,
                     f_unexp_now };
    assign _3139 = f_amb_now ? _3428 : _3137;
    always @(posedge _400) begin
        if (_398)
            _3429 <= _3428;
        else
            _3429 <= _3139;
    end
    always @(posedge _400) begin
        if (_398)
            _3432 <= _2295;
        else
            _3432 <= f_viol_now;
    end
    always @(posedge _400) begin
        if (_398)
            _3435 <= _3428;
        else
            _3435 <= f_winner;
    end
    always @(posedge _400) begin
        if (_398)
            _3438 <= _2295;
        else
            _3438 <= _2142;
    end
    assign _3439 = _1331[60:60];
    assign _3440 = f_in_eval & _3439;
    assign _3441 = ~ _2312;
    assign _3582 = _118 & _3581;
    assign _3583 = ~ _3582;
    assign _3463 = _1331[23:16];
    assign _3461 = _1694[86:79];
    assign _3460 = _1688[86:79];
    assign _3459 = _1682[86:79];
    assign _3458 = _1249[86:79];
    always @* begin
        case (f_winner)
        0:
            _3462 <= _3458;
        1:
            _3462 <= _3459;
        2:
            _3462 <= _3460;
        default:
            _3462 <= _3461;
        endcase
    end
    assign _3464 = f_entry_now ? _3463 : _3462;
    assign _3465 = _3464 & _3455;
    assign _3456 = ~ _3455;
    assign _3457 = f_poe & _3456;
    assign _3466 = _3457 | _3465;
    assign _3500 = _3466 | _3499;
    assign _3501 = _3445 ? _3500 : f_poe;
    assign _3503 = _407 ? _434 : _3501;
    assign _3505 = _2390 ? _434 : _3503;
    assign _115 = _3505;
    always @(posedge _400) begin
        if (_398)
            f_poe <= _434;
        else
            f_poe <= _115;
    end
    assign _3584 = f_poe & _3583;
    assign _118 = host_open_drain;
    assign _5722 = ~ _118;
    assign _3579 = f_lane1_out & _3573;
    assign _3578 = ~ f_lane1_out;
    assign _3576 = ~ f_lane0_out;
    assign _3577 = _3576 & _3573;
    assign _3575 = f_lane0_out & _3573;
    assign _3574 = ~ f_lane0_out;
    assign _3573 = f_pout[0:0];
    assign _3572 = _417[2:0];
    always @* begin
        case (_3572)
        0:
            _3580 <= _3573;
        1:
            _3580 <= f_lane0_out;
        2:
            _3580 <= _3574;
        3:
            _3580 <= _3575;
        4:
            _3580 <= _3577;
        5:
            _3580 <= f_lane1_out;
        6:
            _3580 <= _3578;
        default:
            _3580 <= _3579;
        endcase
    end
    assign _3570 = f_lane1_out & _3564;
    assign _3569 = ~ f_lane1_out;
    assign _3567 = ~ f_lane0_out;
    assign _3568 = _3567 & _3564;
    assign _3566 = f_lane0_out & _3564;
    assign _3565 = ~ f_lane0_out;
    assign _3564 = f_pout[1:1];
    assign _3563 = _417[5:3];
    always @* begin
        case (_3563)
        0:
            _3571 <= _3564;
        1:
            _3571 <= f_lane0_out;
        2:
            _3571 <= _3565;
        3:
            _3571 <= _3566;
        4:
            _3571 <= _3568;
        5:
            _3571 <= f_lane1_out;
        6:
            _3571 <= _3569;
        default:
            _3571 <= _3570;
        endcase
    end
    assign _3561 = f_lane1_out & _3555;
    assign _3560 = ~ f_lane1_out;
    assign _3558 = ~ f_lane0_out;
    assign _3559 = _3558 & _3555;
    assign _3557 = f_lane0_out & _3555;
    assign _3556 = ~ f_lane0_out;
    assign _3555 = f_pout[2:2];
    assign _3554 = _417[8:6];
    always @* begin
        case (_3554)
        0:
            _3562 <= _3555;
        1:
            _3562 <= f_lane0_out;
        2:
            _3562 <= _3556;
        3:
            _3562 <= _3557;
        4:
            _3562 <= _3559;
        5:
            _3562 <= f_lane1_out;
        6:
            _3562 <= _3560;
        default:
            _3562 <= _3561;
        endcase
    end
    assign _3552 = f_lane1_out & _3546;
    assign _3551 = ~ f_lane1_out;
    assign _3549 = ~ f_lane0_out;
    assign _3550 = _3549 & _3546;
    assign _3548 = f_lane0_out & _3546;
    assign _3547 = ~ f_lane0_out;
    assign _3546 = f_pout[3:3];
    assign _3545 = _417[11:9];
    always @* begin
        case (_3545)
        0:
            _3553 <= _3546;
        1:
            _3553 <= f_lane0_out;
        2:
            _3553 <= _3547;
        3:
            _3553 <= _3548;
        4:
            _3553 <= _3550;
        5:
            _3553 <= f_lane1_out;
        6:
            _3553 <= _3551;
        default:
            _3553 <= _3552;
        endcase
    end
    assign _3543 = f_lane1_out & _3537;
    assign _3542 = ~ f_lane1_out;
    assign _3540 = ~ f_lane0_out;
    assign _3541 = _3540 & _3537;
    assign _3539 = f_lane0_out & _3537;
    assign _3538 = ~ f_lane0_out;
    assign _3537 = f_pout[4:4];
    assign _3536 = _417[14:12];
    always @* begin
        case (_3536)
        0:
            _3544 <= _3537;
        1:
            _3544 <= f_lane0_out;
        2:
            _3544 <= _3538;
        3:
            _3544 <= _3539;
        4:
            _3544 <= _3541;
        5:
            _3544 <= f_lane1_out;
        6:
            _3544 <= _3542;
        default:
            _3544 <= _3543;
        endcase
    end
    assign _3534 = f_lane1_out & _3528;
    assign _3533 = ~ f_lane1_out;
    assign _3531 = ~ f_lane0_out;
    assign _3532 = _3531 & _3528;
    assign _3530 = f_lane0_out & _3528;
    assign _3529 = ~ f_lane0_out;
    assign _3528 = f_pout[5:5];
    assign _3527 = _417[17:15];
    always @* begin
        case (_3527)
        0:
            _3535 <= _3528;
        1:
            _3535 <= f_lane0_out;
        2:
            _3535 <= _3529;
        3:
            _3535 <= _3530;
        4:
            _3535 <= _3532;
        5:
            _3535 <= f_lane1_out;
        6:
            _3535 <= _3533;
        default:
            _3535 <= _3534;
        endcase
    end
    assign _3525 = f_lane1_out & _3519;
    assign _3524 = ~ f_lane1_out;
    assign _3522 = ~ f_lane0_out;
    assign _3523 = _3522 & _3519;
    assign _3521 = f_lane0_out & _3519;
    assign _3520 = ~ f_lane0_out;
    assign _3519 = f_pout[6:6];
    assign _3518 = _417[20:18];
    always @* begin
        case (_3518)
        0:
            _3526 <= _3519;
        1:
            _3526 <= f_lane0_out;
        2:
            _3526 <= _3520;
        3:
            _3526 <= _3521;
        4:
            _3526 <= _3523;
        5:
            _3526 <= f_lane1_out;
        6:
            _3526 <= _3524;
        default:
            _3526 <= _3525;
        endcase
    end
    assign _3516 = f_lane1_out & _3510;
    assign _3515 = ~ f_lane1_out;
    assign _3513 = ~ f_lane0_out;
    assign _3514 = _3513 & _3510;
    assign _3512 = f_lane0_out & _3510;
    assign _3511 = ~ f_lane0_out;
    assign _5714 = { _5712,
                     _5711 };
    assign _5711 = _1592[0:0];
    assign _5712 = { _5711,
                     _5711 };
    assign _5713 = { _5712,
                     _5712 };
    assign _5715 = { _5713,
                     _5714 };
    assign _5716 = { _5715,
                     _5711 };
    assign _5717 = _5716 & _3499;
    assign _3497 = _3493 & _3491;
    assign _3496 = _3493 & _3489;
    assign _3495 = _3493 & _3486;
    assign _3493 = ~ _3480;
    assign _3494 = _3493 & _3483;
    assign _3491 = _3488 & _3485;
    assign _3492 = _3480 & _3491;
    assign _3488 = ~ _3481;
    assign _3489 = _3488 & _3482;
    assign _3490 = _3480 & _3489;
    assign _3485 = ~ _3482;
    assign _3486 = _3481 & _3485;
    assign _3487 = _3480 & _3486;
    assign _3482 = _3479[0:0];
    assign _3481 = _3479[1:1];
    assign _3483 = _3481 & _3482;
    assign _3480 = _3479[2:2];
    assign _3484 = _3480 & _3483;
    assign _3498 = { _3484,
                     _3487,
                     _3490,
                     _3492,
                     _3494,
                     _3495,
                     _3496,
                     _3497 };
    assign _3467 = ~ f_entry_now;
    assign _3473 = _3467 & _3472;
    assign _3499 = _3473 ? _3498 : _434;
    assign _5709 = ~ _3499;
    assign _5705 = _1331[15:8];
    assign _5703 = _1694[78:71];
    assign _5702 = _1688[78:71];
    assign _5701 = _1682[78:71];
    assign _5700 = _1249[78:71];
    always @* begin
        case (f_winner)
        0:
            _5704 <= _5700;
        1:
            _5704 <= _5701;
        2:
            _5704 <= _5702;
        default:
            _5704 <= _5703;
        endcase
    end
    assign _5706 = f_entry_now ? _5705 : _5704;
    assign _5707 = _5706 & _3455;
    assign _3454 = _1331[7:0];
    assign _3452 = _1694[70:63];
    assign _3451 = _1688[70:63];
    assign _3450 = _1682[70:63];
    assign _3449 = _1249[70:63];
    always @* begin
        case (f_winner)
        0:
            _3453 <= _3449;
        1:
            _3453 <= _3450;
        2:
            _3453 <= _3451;
        default:
            _3453 <= _3452;
        endcase
    end
    assign _3455 = f_entry_now ? _3454 : _3453;
    assign _5698 = ~ _3455;
    assign _5699 = f_pout & _5698;
    assign _5708 = _5699 | _5707;
    assign _5710 = _5708 & _5709;
    assign _5718 = _5710 | _5717;
    assign _3443 = _1623 == _3428;
    assign _3444 = _3443 | _1625;
    assign _3445 = f_act_en & _3444;
    assign _5719 = _3445 ? _5718 : f_pout;
    assign _2333 = { gnd,
                     _179 };
    assign _2334 = _2333 < _422;
    assign _2331 = { gnd,
                     _177 };
    assign _2332 = _2331 < _422;
    assign _2335 = _2332 & _2334;
    assign _120 = host_crc_expect;
    assign _5691 = 32'b11111111111111111111111111111111;
    assign _3699 = 32'b11101101101110001000001100100000;
    assign _3697 = _3691[31:1];
    assign _3698 = { _2295,
                     _3697 };
    assign _3700 = _3698 ^ _3699;
    assign _3694 = _3691[31:1];
    assign _3695 = { _2295,
                     _3694 };
    assign _3687 = _3681[31:1];
    assign _3688 = { _2295,
                     _3687 };
    assign _3690 = _3688 ^ _3699;
    assign _3684 = _3681[31:1];
    assign _3685 = { _2295,
                     _3684 };
    assign _3677 = _3671[31:1];
    assign _3678 = { _2295,
                     _3677 };
    assign _3680 = _3678 ^ _3699;
    assign _3674 = _3671[31:1];
    assign _3675 = { _2295,
                     _3674 };
    assign _3667 = _3661[31:1];
    assign _3668 = { _2295,
                     _3667 };
    assign _3670 = _3668 ^ _3699;
    assign _3664 = _3661[31:1];
    assign _3665 = { _2295,
                     _3664 };
    assign _3657 = _3651[31:1];
    assign _3658 = { _2295,
                     _3657 };
    assign _3660 = _3658 ^ _3699;
    assign _3654 = _3651[31:1];
    assign _3655 = { _2295,
                     _3654 };
    assign _3647 = _3641[31:1];
    assign _3648 = { _2295,
                     _3647 };
    assign _3650 = _3648 ^ _3699;
    assign _3644 = _3641[31:1];
    assign _3645 = { _2295,
                     _3644 };
    assign _3637 = _3631[31:1];
    assign _3638 = { _2295,
                     _3637 };
    assign _3640 = _3638 ^ _3699;
    assign _3634 = _3631[31:1];
    assign _3635 = { _2295,
                     _3634 };
    assign _3627 = _3621[31:1];
    assign _3628 = { _2295,
                     _3627 };
    assign _3630 = _3628 ^ _3699;
    assign _3624 = _3621[31:1];
    assign _3625 = { _2295,
                     _3624 };
    assign _3618 = _393[127:120];
    assign _3617 = _393[119:112];
    assign _3616 = _393[111:104];
    assign _3615 = _393[103:96];
    assign _3614 = _393[95:88];
    assign _3613 = _393[87:80];
    assign _3612 = _393[79:72];
    assign _3611 = _393[71:64];
    assign _3610 = _393[63:56];
    assign _3609 = _393[55:48];
    assign _3608 = _393[47:40];
    assign _3607 = _393[39:32];
    assign _3606 = _393[31:24];
    assign _3605 = _393[23:16];
    assign _3604 = _393[15:8];
    assign _3603 = _393[7:0];
    assign _3600 = 13'b0000000000001;
    assign _3601 = f_sw_cnt - _3600;
    assign _3602 = _3601[3:0];
    always @* begin
        case (_3602)
        0:
            _3619 <= _3603;
        1:
            _3619 <= _3604;
        2:
            _3619 <= _3605;
        3:
            _3619 <= _3606;
        4:
            _3619 <= _3607;
        5:
            _3619 <= _3608;
        6:
            _3619 <= _3609;
        7:
            _3619 <= _3610;
        8:
            _3619 <= _3611;
        9:
            _3619 <= _3612;
        10:
            _3619 <= _3613;
        11:
            _3619 <= _3614;
        12:
            _3619 <= _3615;
        13:
            _3619 <= _3616;
        14:
            _3619 <= _3617;
        default:
            _3619 <= _3618;
        endcase
    end
    assign _3599 = 24'b000000000000000000000000;
    assign _3620 = { _3599,
                     _3619 };
    assign _3597 = f_sw_cnt == _2579;
    assign _3598 = ~ _3597;
    assign _3702 = _3598 ? _3701 : _3592;
    assign _3592 = _3587 ? _5691 : _3590;
    assign _3703 = f_sweeping ? _3702 : _3592;
    assign _121 = _3703;
    always @(posedge _400) begin
        if (_398)
            _3590 <= _5691;
        else
            _3590 <= _121;
    end
    assign _3621 = _3590 ^ _3620;
    assign _3622 = _3621[0:0];
    assign _3631 = _3622 ? _3630 : _3625;
    assign _3632 = _3631[0:0];
    assign _3641 = _3632 ? _3640 : _3635;
    assign _3642 = _3641[0:0];
    assign _3651 = _3642 ? _3650 : _3645;
    assign _3652 = _3651[0:0];
    assign _3661 = _3652 ? _3660 : _3655;
    assign _3662 = _3661[0:0];
    assign _3671 = _3662 ? _3670 : _3665;
    assign _3672 = _3671[0:0];
    assign _3681 = _3672 ? _3680 : _3675;
    assign _3682 = _3681[0:0];
    assign _3691 = _3682 ? _3690 : _3685;
    assign _3692 = _3691[0:0];
    assign _3701 = _3692 ? _3700 : _3695;
    assign _5692 = _3701 ^ _5691;
    assign f_sw_match = _5692 == _120;
    assign _5694 = f_sw_last ? f_sw_match : _5690;
    assign _5696 = _5678 ? _2295 : _5694;
    assign _5685 = f_store_we | _123;
    assign _5686 = _5685 | f_spec_we;
    assign _5688 = _5686 ? _2295 : f_image_valid;
    assign _5690 = _3587 ? _2295 : _5688;
    assign f_sw_last = f_sw_cnt == _2349;
    assign _5681 = f_sw_last ? _2295 : _5674;
    assign _123 = host_crc_expect_we;
    assign _5675 = _414 | _392;
    assign _5676 = _5675 | _123;
    assign _5677 = _5676 | f_spec_we;
    assign _5678 = f_sweeping & _5677;
    assign _5683 = _5678 ? _2295 : _5681;
    assign _3586 = ~ f_sweeping;
    assign _5667 = f_entry_now ? _2609 : _1225;
    assign _5663 = _4276 ? _2608 : _1225;
    assign _2524 = 2'b11;
    assign _5654 = f_policy == _2524;
    assign _5656 = _5654 ? _3428 : _1225;
    assign _5653 = f_policy == _2609;
    assign _5658 = _5653 ? _2608 : _5656;
    assign _5652 = f_policy == _3428;
    assign _5660 = _5652 ? _3428 : _5658;
    assign _5661 = f_viol_now ? _5660 : _1225;
    assign _2137 = f_chgmask3 & f_multi_eff;
    assign _2139 = _2137 == _434;
    assign _2130 = _2082 == _2561;
    assign _2125 = 16'b0000000000000000;
    assign _2126 = _2082 == _2125;
    assign _2127 = _2126 & _2107;
    assign _2124 = _2018 == _2078;
    assign _2128 = _2124 | _2127;
    assign _2131 = _2017 ? _2130 : _2128;
    assign _2121 = _1652[3:0];
    assign _2123 = _2121 == _2547;
    assign _2132 = _2123 | _2131;
    assign _2119 = _2082 == _2561;
    assign _2115 = _2082 == _2125;
    assign _2116 = _2115 & _2107;
    assign _2113 = _2018 == _2078;
    assign _2117 = _2113 | _2116;
    assign _2120 = _2017 ? _2119 : _2117;
    assign _2111 = _2069 == _2561;
    assign _2106 = { _2579,
                     f_adjage3 };
    assign _2107 = _2015 < _2106;
    assign _2101 = _2069 == _2125;
    assign _2108 = _2101 & _2107;
    assign _2099 = _2018 == _2066;
    assign _2109 = _2099 | _2108;
    assign _2112 = _2017 ? _2111 : _2109;
    assign _2098 = _1694[104:103];
    always @* begin
        case (_2098)
        0:
            _2133 <= vdd;
        1:
            _2133 <= _2112;
        2:
            _2133 <= _2120;
        default:
            _2133 <= _2132;
        endcase
    end
    assign _2097 = ~ _1625;
    assign _2134 = _2097 | _2133;
    assign _2090 = _1694[62:62];
    assign _2089 = _2087 == _2547;
    assign _2091 = _2089 & _2090;
    assign _2092 = _2091 & f_tx_last;
    assign _2093 = ~ _2092;
    assign _2087 = _1694[61:58];
    always @* begin
        case (_2087)
        0:
            _2094 <= _2093;
        1:
            _2094 <= _1589;
        2:
            _2094 <= _1593;
        3:
            _2094 <= _1597;
        4:
            _2094 <= f_tx_empty;
        5:
            _2094 <= _1075;
        6:
            _2094 <= f_flag6;
        7:
            _2094 <= _1617;
        8:
            _2094 <= _499;
        9:
            _2094 <= _986;
        10:
            _2094 <= _989;
        11:
            _2094 <= _992;
        12:
            _2094 <= _758;
        13:
            _2094 <= _976;
        14:
            _2094 <= _979;
        default:
            _2094 <= _982;
        endcase
    end
    assign _2095 = _2094 ^ _2090;
    assign _2082 = _1694[57:42];
    assign _2084 = _2082 == _2561;
    assign _2077 = 17'b00000000000000000;
    assign _2073 = _2019[57:42];
    assign _2074 = { gnd,
                     _2073 };
    assign _2075 = _2074 + _2062;
    always @(posedge _400) begin
        if (_398)
            _2078 <= _2077;
        else
            _2078 <= _2075;
    end
    assign _2079 = _2078 < _2018;
    assign _2080 = ~ _2079;
    assign _2069 = _1694[41:26];
    assign _2071 = _2069 == _2125;
    assign _2022 = 14'b00000000000000;
    assign _2062 = { _2022,
                     _2061 };
    assign _2020 = _2019[41:26];
    assign _2021 = { gnd,
                     _2020 };
    assign _2063 = _2021 + _2062;
    always @(posedge _400) begin
        if (_398)
            _2066 <= _2077;
        else
            _2066 <= _2063;
    end
    assign _2018 = { gnd,
                     _2015 };
    assign _2067 = _2018 < _2066;
    assign _2068 = ~ _2067;
    assign _2072 = _2068 | _2071;
    assign _2081 = _2072 & _2080;
    assign _2014 = _1694[25:24];
    always @* begin
        case (_2014)
        0:
            _2015 <= f_clk0;
        1:
            _2015 <= _1284;
        2:
            _2015 <= _1287;
        default:
            _2015 <= _1287;
        endcase
    end
    assign _2017 = _2015 == _2561;
    assign _2085 = _2017 ? _2084 : _2081;
    assign _2008 = f_changed_all & f_chgmask3;
    assign _2010 = _2008 == _434;
    assign _2011 = ~ _2010;
    assign _2007 = f_chgmask3 == _434;
    assign _2012 = _2007 | _2011;
    assign _2001 = _1694[7:0];
    assign _1999 = _1694[15:8];
    assign _2000 = _1253 ^ _1999;
    assign _2002 = _2000 & _2001;
    assign _2004 = _2002 == _434;
    assign _2005 = f_valid3 & _2004;
    assign _2013 = _2005 & _2012;
    assign _2086 = _2013 & _2085;
    assign _2096 = _2086 & _2095;
    assign _2135 = _2096 & _2134;
    assign _2136 = f_in_eval & _2135;
    assign _2140 = _2136 & _2139;
    assign f_fire3 = _2140 & _1709;
    assign _1674 = f_chgmask0 & f_multi_eff;
    assign _1676 = _1674 == _434;
    assign _1662 = _1570 == _2561;
    assign _1658 = _1570 == _2125;
    assign _1659 = _1658 & _1636;
    assign _1656 = _1291 == _1566;
    assign _1660 = _1656 | _1659;
    assign _1663 = _1290 ? _1662 : _1660;
    assign _1653 = _1652[3:0];
    assign _1655 = _1653 == _2547;
    assign _1664 = _1655 | _1663;
    assign _1648 = _1570 == _2561;
    assign _1644 = _1570 == _2125;
    assign _1645 = _1644 & _1636;
    assign _1642 = _1291 == _1566;
    assign _1646 = _1642 | _1645;
    assign _1649 = _1290 ? _1648 : _1646;
    assign _1640 = _1557 == _2561;
    assign _1635 = { _2579,
                     f_adjage0 };
    assign _1636 = _1288 < _1635;
    assign _1630 = _1557 == _2125;
    assign _1637 = _1630 & _1636;
    assign _1628 = _1291 == _1554;
    assign _1638 = _1628 | _1637;
    assign _1641 = _1290 ? _1640 : _1638;
    assign _1627 = _1249[104:103];
    always @* begin
        case (_1627)
        0:
            _1665 <= vdd;
        1:
            _1665 <= _1641;
        2:
            _1665 <= _1649;
        default:
            _1665 <= _1664;
        endcase
    end
    assign _1626 = ~ _1625;
    assign _1666 = _1626 | _1665;
    assign _1578 = _1249[62:62];
    assign _1577 = _1575 == _2547;
    assign _1579 = _1577 & _1578;
    assign _1583 = _1579 & f_tx_last;
    assign _1584 = ~ _1583;
    assign _1575 = _1249[61:58];
    always @* begin
        case (_1575)
        0:
            _1618 <= _1584;
        1:
            _1618 <= _1589;
        2:
            _1618 <= _1593;
        3:
            _1618 <= _1597;
        4:
            _1618 <= f_tx_empty;
        5:
            _1618 <= _1075;
        6:
            _1618 <= f_flag6;
        7:
            _1618 <= _1617;
        8:
            _1618 <= _499;
        9:
            _1618 <= _986;
        10:
            _1618 <= _989;
        11:
            _1618 <= _992;
        12:
            _1618 <= _758;
        13:
            _1618 <= _976;
        14:
            _1618 <= _979;
        default:
            _1618 <= _982;
        endcase
    end
    assign _1619 = _1618 ^ _1578;
    assign _1570 = _1249[57:42];
    assign _1572 = _1570 == _2561;
    assign _1561 = _1309[57:42];
    assign _1562 = { gnd,
                     _1561 };
    assign _1563 = _1562 + _1550;
    always @(posedge _400) begin
        if (_398)
            _1566 <= _2077;
        else
            _1566 <= _1563;
    end
    assign _1567 = _1566 < _1291;
    assign _1568 = ~ _1567;
    assign _1557 = _1249[41:26];
    assign _1559 = _1557 == _2125;
    assign _1550 = { _2022,
                     _1549 };
    assign _1310 = _1309[41:26];
    assign _1311 = { gnd,
                     _1310 };
    assign _1551 = _1311 + _1550;
    always @(posedge _400) begin
        if (_398)
            _1554 <= _2077;
        else
            _1554 <= _1551;
    end
    assign _1291 = { gnd,
                     _1288 };
    assign _1555 = _1291 < _1554;
    assign _1556 = ~ _1555;
    assign _1560 = _1556 | _1559;
    assign _1569 = _1560 & _1568;
    assign _1278 = _1249[25:24];
    always @* begin
        case (_1278)
        0:
            _1288 <= f_clk0;
        1:
            _1288 <= _1284;
        2:
            _1288 <= _1287;
        default:
            _1288 <= _1287;
        endcase
    end
    assign _1290 = _1288 == _2561;
    assign _1573 = _1290 ? _1572 : _1569;
    assign _1272 = f_changed_all & f_chgmask0;
    assign _1274 = _1272 == _434;
    assign _1275 = ~ _1274;
    assign _1263 = f_chgmask0 == _434;
    assign _1276 = _1263 | _1275;
    assign _1256 = _1249[7:0];
    assign _1254 = _1249[15:8];
    assign _1255 = _1253 ^ _1254;
    assign _1257 = _1255 & _1256;
    assign _1259 = _1257 == _434;
    assign _1237 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5637 = f_beat + _712;
    assign _5633 = _4276 ? _671 : f_beat;
    assign _5628 = f_policy == _2609;
    assign _5630 = _5628 ? _671 : f_beat;
    assign _2515 = f_changed_all & f_watch;
    assign _2517 = _2515 == _434;
    assign _2518 = ~ _2517;
    assign _2513 = ~ _2142;
    assign _2514 = f_in_eval & _2513;
    assign f_unexp_now = _2514 & _2518;
    assign _3707 = ~ f_amb_now;
    assign _3708 = _2512 & _3707;
    assign _3710 = _3708 ? _2297 : _3706;
    assign _3711 = _2142 ? _3706 : _3710;
    assign _3706 = f_act_en ? _2295 : _2510;
    assign _3704 = _1225 == _2609;
    assign _3712 = _3704 ? _3711 : _3706;
    assign _124 = _3712;
    always @(posedge _400) begin
        if (_398)
            _2510 <= _2295;
        else
            _2510 <= _124;
    end
    assign _2511 = ~ _2510;
    assign _5622 = { _2579,
                     _4167 };
    assign _5618 = 16'b0000000000000001;
    assign _5619 = f_clk0 + _5618;
    assign _5615 = f_clk0 == _2561;
    assign _5616 = ~ _5615;
    assign _5617 = f_tick & _5616;
    assign _5620 = _5617 ? _5619 : f_clk0;
    assign _4153 = _1331[26:24];
    assign _4151 = _1694[93:91];
    assign _4150 = _1688[93:91];
    assign _4149 = _1682[93:91];
    assign _4148 = _1249[93:91];
    assign _1993 = f_chgmask2 & f_multi_eff;
    assign _1995 = _1993 == _434;
    assign _1986 = _1938 == _2561;
    assign _1982 = _1938 == _2125;
    assign _1983 = _1982 & _1963;
    assign _1980 = _1874 == _1934;
    assign _1984 = _1980 | _1983;
    assign _1987 = _1873 ? _1986 : _1984;
    assign _1977 = _1652[3:0];
    assign _1979 = _1977 == _2547;
    assign _1988 = _1979 | _1987;
    assign _1975 = _1938 == _2561;
    assign _1971 = _1938 == _2125;
    assign _1972 = _1971 & _1963;
    assign _1969 = _1874 == _1934;
    assign _1973 = _1969 | _1972;
    assign _1976 = _1873 ? _1975 : _1973;
    assign _1967 = _1925 == _2561;
    assign _1962 = { _2579,
                     f_adjage2 };
    assign _1963 = _1871 < _1962;
    assign _1957 = _1925 == _2125;
    assign _1964 = _1957 & _1963;
    assign _1955 = _1874 == _1922;
    assign _1965 = _1955 | _1964;
    assign _1968 = _1873 ? _1967 : _1965;
    assign _1954 = _1688[104:103];
    always @* begin
        case (_1954)
        0:
            _1989 <= vdd;
        1:
            _1989 <= _1968;
        2:
            _1989 <= _1976;
        default:
            _1989 <= _1988;
        endcase
    end
    assign _1953 = ~ _1625;
    assign _1990 = _1953 | _1989;
    assign _1946 = _1688[62:62];
    assign _1945 = _1943 == _2547;
    assign _1947 = _1945 & _1946;
    assign _1948 = _1947 & f_tx_last;
    assign _1949 = ~ _1948;
    assign _1943 = _1688[61:58];
    always @* begin
        case (_1943)
        0:
            _1950 <= _1949;
        1:
            _1950 <= _1589;
        2:
            _1950 <= _1593;
        3:
            _1950 <= _1597;
        4:
            _1950 <= f_tx_empty;
        5:
            _1950 <= _1075;
        6:
            _1950 <= f_flag6;
        7:
            _1950 <= _1617;
        8:
            _1950 <= _499;
        9:
            _1950 <= _986;
        10:
            _1950 <= _989;
        11:
            _1950 <= _992;
        12:
            _1950 <= _758;
        13:
            _1950 <= _976;
        14:
            _1950 <= _979;
        default:
            _1950 <= _982;
        endcase
    end
    assign _1951 = _1950 ^ _1946;
    assign _1938 = _1688[57:42];
    assign _1940 = _1938 == _2561;
    assign _1929 = _1875[57:42];
    assign _1930 = { gnd,
                     _1929 };
    assign _1931 = _1930 + _1918;
    always @(posedge _400) begin
        if (_398)
            _1934 <= _2077;
        else
            _1934 <= _1931;
    end
    assign _1935 = _1934 < _1874;
    assign _1936 = ~ _1935;
    assign _1925 = _1688[41:26];
    assign _1927 = _1925 == _2125;
    assign _1918 = { _2022,
                     _1917 };
    assign _1876 = _1875[41:26];
    assign _1877 = { gnd,
                     _1876 };
    assign _1919 = _1877 + _1918;
    always @(posedge _400) begin
        if (_398)
            _1922 <= _2077;
        else
            _1922 <= _1919;
    end
    assign _1874 = { gnd,
                     _1871 };
    assign _1923 = _1874 < _1922;
    assign _1924 = ~ _1923;
    assign _1928 = _1924 | _1927;
    assign _1937 = _1928 & _1936;
    assign _1870 = _1688[25:24];
    always @* begin
        case (_1870)
        0:
            _1871 <= f_clk0;
        1:
            _1871 <= _1284;
        2:
            _1871 <= _1287;
        default:
            _1871 <= _1287;
        endcase
    end
    assign _1873 = _1871 == _2561;
    assign _1941 = _1873 ? _1940 : _1937;
    assign _1864 = f_changed_all & f_chgmask2;
    assign _1866 = _1864 == _434;
    assign _1867 = ~ _1866;
    assign _1863 = f_chgmask2 == _434;
    assign _1868 = _1863 | _1867;
    assign _1857 = _1688[7:0];
    assign _1855 = _1688[15:8];
    assign _1856 = _1253 ^ _1855;
    assign _1858 = _1856 & _1857;
    assign _1860 = _1858 == _434;
    assign _1861 = f_valid2 & _1860;
    assign _1869 = _1861 & _1868;
    assign _1942 = _1869 & _1941;
    assign _1952 = _1942 & _1951;
    assign _1991 = _1952 & _1990;
    assign _1992 = f_in_eval & _1991;
    assign _1996 = _1992 & _1995;
    assign f_fire2 = _1996 & _1709;
    assign _2146 = f_fire2 ? _2609 : _2524;
    assign _1708 = f_policy == _2608;
    assign f_chgmask3 = _1694[23:16];
    assign f_valid3 = _1694[111:111];
    assign _1698 = f_valid3 ? f_chgmask3 : _434;
    assign f_chgmask2 = _1688[23:16];
    assign f_valid2 = _1688[111:111];
    assign _1692 = f_valid2 ? f_chgmask2 : _434;
    assign _1686 = f_valid1 ? f_chgmask1 : _434;
    assign f_chgmask0 = _1249[23:16];
    assign _1680 = f_valid0 ? f_chgmask0 : _434;
    assign f_watch = _1331[57:50];
    assign _1681 = f_watch | _1680;
    assign _1687 = _1681 | _1686;
    assign _1693 = _1687 | _1692;
    assign f_relevant = _1693 | _1698;
    assign _1700 = f_multi_eff & f_relevant;
    assign _1702 = _1700 == _434;
    assign _1703 = ~ _1702;
    assign f_amb_now = f_in_eval & _1703;
    assign _1705 = ~ f_amb_now;
    assign _1709 = _1705 | _1708;
    assign _1672 = f_changed & f_chg_now;
    assign _3717 = f_changed & f_chg_now;
    assign _3718 = _1671 | _3717;
    assign _3714 = _1225 == _2609;
    assign _3716 = _3714 ? _434 : _1671;
    assign _3713 = _1225 == _2608;
    assign _3719 = _3713 ? _3718 : _3716;
    assign _3721 = _2390 ? _434 : _3719;
    assign _125 = _3721;
    always @(posedge _400) begin
        if (_398)
            _1671 <= _434;
        else
            _1671 <= _125;
    end
    assign f_multi_eff = _1671 | _1672;
    assign _1849 = f_chgmask1 & f_multi_eff;
    assign _1851 = _1849 == _434;
    assign _1842 = _1794 == _2561;
    assign _1838 = _1794 == _2125;
    assign _1839 = _1838 & _1819;
    assign _1836 = _1730 == _1790;
    assign _1840 = _1836 | _1839;
    assign _1843 = _1729 ? _1842 : _1840;
    assign _1651 = 16'b1010110011100001;
    assign _3726 = _1652[10:10];
    assign _3725 = _1652[12:12];
    assign _3727 = _3725 ^ _3726;
    assign _3724 = _1652[13:13];
    assign _3728 = _3724 ^ _3727;
    assign _3723 = _1652[15:15];
    assign _3729 = _3723 ^ _3728;
    assign _3722 = _1652[14:0];
    assign _3730 = { _3722,
                     _3729 };
    assign _126 = _3730;
    always @(posedge _400) begin
        if (_398)
            _1652 <= _1651;
        else
            _1652 <= _126;
    end
    assign _1833 = _1652[3:0];
    assign _1835 = _1833 == _2547;
    assign _1844 = _1835 | _1843;
    assign _1831 = _1794 == _2561;
    assign _1827 = _1794 == _2125;
    assign _1828 = _1827 & _1819;
    assign _1825 = _1730 == _1790;
    assign _1829 = _1825 | _1828;
    assign _1832 = _1729 ? _1831 : _1829;
    assign _1823 = _1781 == _2561;
    assign _1818 = { _2579,
                     f_adjage1 };
    assign _1819 = _1727 < _1818;
    assign _1813 = _1781 == _2125;
    assign _1820 = _1813 & _1819;
    assign _1811 = _1730 == _1778;
    assign _1821 = _1811 | _1820;
    assign _1824 = _1729 ? _1823 : _1821;
    assign _1810 = _1682[104:103];
    always @* begin
        case (_1810)
        0:
            _1845 <= vdd;
        1:
            _1845 <= _1824;
        2:
            _1845 <= _1832;
        default:
            _1845 <= _1844;
        endcase
    end
    assign _128 = host_role;
    assign _3731 = _2390 ? _128 : _1623;
    assign _129 = _3731;
    always @(posedge _400) begin
        if (_398)
            _1623 <= _3428;
        else
            _1623 <= _129;
    end
    assign _1625 = _1623 == _2609;
    assign _1809 = ~ _1625;
    assign _1846 = _1809 | _1845;
    assign _3735 = _966 ? _2297 : _3733;
    assign _3733 = _924 ? _2297 : _982;
    assign _3736 = _909 ? _3735 : _3733;
    assign _3738 = _723 ? _2295 : _3736;
    assign _3740 = _721 ? _2295 : _3738;
    assign _130 = _3740;
    always @(posedge _400) begin
        if (_398)
            _982 <= _2295;
        else
            _982 <= _130;
    end
    assign _3747 = _3746 ^ _135;
    assign _3748 = _3747 & _133;
    assign _3750 = _3748 == _2125;
    assign _3741 = ~ _292;
    assign _3751 = _3741 & _3750;
    assign _3753 = _3751 ? _2297 : _979;
    assign _3754 = _1108 ? _3753 : _979;
    assign _3755 = _966 ? _979 : _3754;
    assign _3756 = _909 ? _3755 : _979;
    assign _3758 = _723 ? _2295 : _3756;
    assign _3760 = _721 ? _2295 : _3758;
    assign _131 = _3760;
    always @(posedge _400) begin
        if (_398)
            _979 <= _2295;
        else
            _979 <= _131;
    end
    assign _133 = host_lane1_sync_mask;
    assign _135 = host_lane1_sync;
    assign _3798 = g_crc[31:16];
    assign _3799 = _3798 ^ _135;
    assign _3800 = _3799 & _133;
    assign _3802 = _3800 == _2125;
    assign _3773 = _957 == _3772;
    assign _3774 = ~ _3773;
    assign _3776 = _3767 ? _3775 : g_crc_bad;
    assign _3777 = _1108 ? _3776 : g_crc_bad;
    assign _3778 = _966 ? g_crc_bad : _3777;
    assign _3779 = _909 ? _3778 : g_crc_bad;
    assign _3781 = _723 ? _2295 : _3779;
    assign _136 = _3781;
    always @(posedge _400) begin
        if (_398)
            g_crc_bad <= _2295;
        else
            g_crc_bad <= _136;
    end
    assign _3775 = g_crc_bad | _3774;
    assign _3792 = ~ _3775;
    assign _3790 = 6'b000001;
    assign _3791 = g_left == _3790;
    assign _3793 = _3791 ? _3792 : _976;
    assign _3794 = _3767 ? _3793 : _976;
    assign _3795 = _1108 ? _3794 : _976;
    assign _3796 = _966 ? _976 : _3795;
    assign _3797 = _909 ? _3796 : _976;
    assign _3785 = ~ _721;
    assign _3783 = ~ _723;
    assign _3782 = _1138 & _292;
    assign _3784 = _3782 & _3783;
    assign _3786 = _3784 & _3785;
    assign _137 = _3786;
    always @(posedge _400) begin
        if (_398)
            g_resid_chk <= _2295;
        else
            g_resid_chk <= _137;
    end
    assign _3803 = g_resid_chk ? _3802 : _3797;
    assign _3805 = _723 ? _2295 : _3803;
    assign _3807 = _721 ? _2295 : _3805;
    assign _138 = _3807;
    always @(posedge _400) begin
        if (_398)
            _976 <= _2295;
        else
            _976 <= _138;
    end
    assign _3811 = _711 ? _2297 : _3809;
    assign _3809 = _669 ? _2297 : _992;
    assign _3812 = _654 ? _3811 : _3809;
    assign _3814 = _461 ? _2295 : _3812;
    assign _3816 = _459 ? _2295 : _3814;
    assign _139 = _3816;
    always @(posedge _400) begin
        if (_398)
            _992 <= _2295;
        else
            _992 <= _139;
    end
    assign _3823 = _3822 ^ _144;
    assign _3824 = _3823 & _142;
    assign _3826 = _3824 == _2125;
    assign _3817 = ~ _348;
    assign _3827 = _3817 & _3826;
    assign _3829 = _3827 ? _2297 : _989;
    assign _3830 = _995 ? _3829 : _989;
    assign _3831 = _711 ? _989 : _3830;
    assign _3832 = _654 ? _3831 : _989;
    assign _3834 = _461 ? _2295 : _3832;
    assign _3836 = _459 ? _2295 : _3834;
    assign _140 = _3836;
    always @(posedge _400) begin
        if (_398)
            _989 <= _2295;
        else
            _989 <= _140;
    end
    assign _142 = host_lane0_sync_mask;
    assign _144 = host_lane0_sync;
    assign _3874 = g_crc_0[31:16];
    assign _3875 = _3874 ^ _144;
    assign _3876 = _3875 & _142;
    assign _3878 = _3876 == _2125;
    assign _3849 = _702 == _3848;
    assign _3850 = ~ _3849;
    assign _3852 = _3843 ? _3851 : g_crc_bad_0;
    assign _3853 = _995 ? _3852 : g_crc_bad_0;
    assign _3854 = _711 ? g_crc_bad_0 : _3853;
    assign _3855 = _654 ? _3854 : g_crc_bad_0;
    assign _3857 = _461 ? _2295 : _3855;
    assign _145 = _3857;
    always @(posedge _400) begin
        if (_398)
            g_crc_bad_0 <= _2295;
        else
            g_crc_bad_0 <= _145;
    end
    assign _3851 = g_crc_bad_0 | _3850;
    assign _3868 = ~ _3851;
    assign _3867 = g_left_0 == _3790;
    assign _3869 = _3867 ? _3868 : _986;
    assign _3870 = _3843 ? _3869 : _986;
    assign _3871 = _995 ? _3870 : _986;
    assign _3872 = _711 ? _986 : _3871;
    assign _3873 = _654 ? _3872 : _986;
    assign _3861 = ~ _459;
    assign _3859 = ~ _461;
    assign _3858 = _1025 & _348;
    assign _3860 = _3858 & _3859;
    assign _3862 = _3860 & _3861;
    assign _146 = _3862;
    always @(posedge _400) begin
        if (_398)
            g_resid_chk_0 <= _2295;
        else
            g_resid_chk_0 <= _146;
    end
    assign _3879 = g_resid_chk_0 ? _3878 : _3873;
    assign _3881 = _461 ? _2295 : _3879;
    assign _3883 = _459 ? _2295 : _3881;
    assign _147 = _3883;
    always @(posedge _400) begin
        if (_398)
            _986 <= _2295;
        else
            _986 <= _147;
    end
    assign _149 = host_match_addr;
    assign _1616 = _149[6:0];
    assign _1615 = f_rx_sr[7:1];
    assign _1617 = _1615 == _1616;
    assign _1613 = f_rx_sr[7:7];
    assign _1611 = f_rx_sr[6:6];
    assign _1609 = f_rx_sr[5:5];
    assign _1607 = f_rx_sr[4:4];
    assign _1605 = f_rx_sr[3:3];
    assign _1603 = f_rx_sr[2:2];
    assign _1601 = f_rx_sr[1:1];
    assign _1600 = f_rx_sr[0:0];
    assign _1602 = _1600 ^ _1601;
    assign _1604 = _1602 ^ _1603;
    assign _1606 = _1604 ^ _1605;
    assign _1608 = _1606 ^ _1607;
    assign _1610 = _1608 ^ _1609;
    assign _1612 = _1610 ^ _1611;
    assign f_flag6 = _1612 ^ _1613;
    assign _1074 = 6'b100000;
    assign _3900 = 6'b000000;
    assign _3896 = _153 + _3790;
    assign _3894 = _153 - _3790;
    assign _3897 = _3217 ? _3896 : _3894;
    assign _3215 = _153 == _3900;
    assign _3224 = ~ _3215;
    assign _151 = host_rx_pop;
    assign _3225 = _151 & _3224;
    assign _3216 = ~ _1075;
    assign _3890 = ~ _3889;
    assign _3886 = _1222 | f_eng_push;
    assign _3884 = _1107 | _1186;
    assign _3885 = _1073 | _3884;
    assign _3887 = _3885 | _3886;
    assign _3891 = _3887 & _3890;
    assign f_rx_push = _3891;
    assign _3217 = f_rx_push & _3216;
    assign _3892 = _3217 ^ _3225;
    assign _3898 = _3892 ? _3897 : _153;
    always @(posedge _400) begin
        if (_398)
            _3901 <= _3900;
        else
            _3901 <= _3898;
    end
    assign _153 = _3901;
    assign _1075 = _153 == _1074;
    assign _1597 = f_rx_sr[0:0];
    assign _4121 = _1592[7:1];
    assign _4122 = { vdd,
                     _4121 };
    assign _4119 = _4111[7:7];
    assign _4118 = _4111[6:6];
    assign _4117 = _4111[5:5];
    assign _4116 = _4111[4:4];
    assign _4115 = _4111[3:3];
    assign _4114 = _4111[2:2];
    assign _4113 = _4111[1:1];
    assign _4112 = _4111[0:0];
    assign _4120 = { _4112,
                     _4113,
                     _4114,
                     _4115,
                     _4116,
                     _4117,
                     _4118,
                     _4119 };
    assign _4111 = f_tx_empty ? _1096 : _4109;
    always @* begin
        case (f_a_tx_op)
        0:
            _4123 <= _1592;
        1:
            _4123 <= _4111;
        2:
            _4123 <= _4120;
        default:
            _4123 <= _4122;
        endcase
    end
    assign _4124 = f_act_en ? _4123 : _1592;
    assign _154 = _4124;
    always @(posedge _400) begin
        if (_398)
            _1592 <= _434;
        else
            _1592 <= _154;
    end
    assign _1593 = _1592[0:0];
    assign _4135 = 8'b00001000;
    assign _4134 = 8'b00000111;
    assign _4133 = _1587 - _1100;
    assign _4130 = _1331[30:29];
    assign _4128 = _1694[99:98];
    assign _4127 = _1688[99:98];
    assign _4126 = _1682[99:98];
    assign _4125 = _1249[99:98];
    always @* begin
        case (f_winner)
        0:
            _4129 <= _4125;
        1:
            _4129 <= _4126;
        2:
            _4129 <= _4127;
        default:
            _4129 <= _4128;
        endcase
    end
    assign _4131 = f_entry_now ? _4130 : _4129;
    always @* begin
        case (_4131)
        0:
            _4136 <= _1587;
        1:
            _4136 <= _4133;
        2:
            _4136 <= _4134;
        default:
            _4136 <= _4135;
        endcase
    end
    assign _4137 = f_act_en ? _4136 : _1587;
    assign _155 = _4137;
    always @(posedge _400) begin
        if (_398)
            _1587 <= _434;
        else
            _1587 <= _155;
    end
    assign _1589 = _1587 == _434;
    assign f_tx_head_mark = _4108[8:8];
    assign _4144 = ~ f_tx_empty;
    assign _4146 = _4144 & f_tx_head_mark;
    assign _4141 = f_a_tx_op == _2609;
    assign _4139 = f_a_tx_op == _2608;
    assign _4142 = _4139 | _4141;
    assign _4143 = f_act_en & _4142;
    assign _4147 = _4143 ? _4146 : f_tx_last;
    assign _156 = _4147;
    always @(posedge _400) begin
        if (_398)
            f_tx_last <= _2295;
        else
            f_tx_last <= _156;
    end
    assign _1802 = _1682[62:62];
    assign _1801 = _1799 == _2547;
    assign _1803 = _1801 & _1802;
    assign _1804 = _1803 & f_tx_last;
    assign _1805 = ~ _1804;
    assign _1799 = _1682[61:58];
    always @* begin
        case (_1799)
        0:
            _1806 <= _1805;
        1:
            _1806 <= _1589;
        2:
            _1806 <= _1593;
        3:
            _1806 <= _1597;
        4:
            _1806 <= f_tx_empty;
        5:
            _1806 <= _1075;
        6:
            _1806 <= f_flag6;
        7:
            _1806 <= _1617;
        8:
            _1806 <= _499;
        9:
            _1806 <= _986;
        10:
            _1806 <= _989;
        11:
            _1806 <= _992;
        12:
            _1806 <= _758;
        13:
            _1806 <= _976;
        14:
            _1806 <= _979;
        default:
            _1806 <= _982;
        endcase
    end
    assign _1807 = _1806 ^ _1802;
    assign _1794 = _1682[57:42];
    assign _1796 = _1794 == _2561;
    assign _1785 = _1731[57:42];
    assign _1786 = { gnd,
                     _1785 };
    assign _1787 = _1786 + _1774;
    always @(posedge _400) begin
        if (_398)
            _1790 <= _2077;
        else
            _1790 <= _1787;
    end
    assign _1791 = _1790 < _1730;
    assign _1792 = ~ _1791;
    assign _1781 = _1682[41:26];
    assign _1783 = _1781 == _2125;
    assign _1774 = { _2022,
                     _1773 };
    assign _1732 = _1731[41:26];
    assign _1733 = { gnd,
                     _1732 };
    assign _1775 = _1733 + _1774;
    always @(posedge _400) begin
        if (_398)
            _1778 <= _2077;
        else
            _1778 <= _1775;
    end
    assign _1730 = { gnd,
                     _1727 };
    assign _1779 = _1730 < _1778;
    assign _1780 = ~ _1779;
    assign _1784 = _1780 | _1783;
    assign _1793 = _1784 & _1792;
    assign _4168 = { _2579,
                     _4167 };
    assign _4162 = _1287 + _5618;
    assign _4158 = _1287 == _2561;
    assign _4159 = ~ _4158;
    assign _4160 = f_tick & _4159;
    assign _4163 = _4160 ? _4162 : _1287;
    assign _4155 = f_a_rst[2:2];
    assign _4156 = f_act_en & _4155;
    assign _4169 = _4156 ? _4168 : _4163;
    assign _4171 = _2390 ? _2125 : _4169;
    assign _157 = _4171;
    always @(posedge _400) begin
        if (_398)
            _1287 <= _2125;
        else
            _1287 <= _157;
    end
    assign _2053 = _2023[0:0];
    assign _2055 = _2053 ? _1542 : _671;
    assign _2050 = _2023[1:1];
    assign _2052 = _2050 ? _1516 : _671;
    assign _2056 = _2052 < _2055;
    assign _2057 = _2056 ? _2055 : _2052;
    assign _2045 = _2023[2:2];
    assign _2047 = _2045 ? _1488 : _671;
    assign _2042 = _2023[3:3];
    assign _2044 = _2042 ? _1462 : _671;
    assign _2048 = _2044 < _2047;
    assign _2049 = _2048 ? _2047 : _2044;
    assign _2058 = _2049 < _2057;
    assign _2059 = _2058 ? _2057 : _2049;
    assign _2035 = _2023[4:4];
    assign _2037 = _2035 ? _1432 : _671;
    assign _2032 = _2023[5:5];
    assign _2034 = _2032 ? _1406 : _671;
    assign _2038 = _2034 < _2037;
    assign _2039 = _2038 ? _2037 : _2034;
    assign _2027 = _2023[6:6];
    assign _2029 = _2027 ? _1378 : _671;
    assign _2019 = _1308[511:400];
    assign _2023 = _2019[23:16];
    assign _2024 = _2023[7:7];
    assign _2026 = _2024 ? _1352 : _671;
    assign _2030 = _2026 < _2029;
    assign _2031 = _2030 ? _2029 : _2026;
    assign _2040 = _2031 < _2039;
    assign _2041 = _2040 ? _2039 : _2031;
    assign _2060 = _2041 < _2059;
    assign _2061 = _2060 ? _2059 : _2041;
    always @(posedge _400) begin
        if (_398)
            f_adjage3 <= _671;
        else
            f_adjage3 <= _2061;
    end
    assign _1909 = _1879[0:0];
    assign _1911 = _1909 ? _1542 : _671;
    assign _1906 = _1879[1:1];
    assign _1908 = _1906 ? _1516 : _671;
    assign _1912 = _1908 < _1911;
    assign _1913 = _1912 ? _1911 : _1908;
    assign _1901 = _1879[2:2];
    assign _1903 = _1901 ? _1488 : _671;
    assign _1898 = _1879[3:3];
    assign _1900 = _1898 ? _1462 : _671;
    assign _1904 = _1900 < _1903;
    assign _1905 = _1904 ? _1903 : _1900;
    assign _1914 = _1905 < _1913;
    assign _1915 = _1914 ? _1913 : _1905;
    assign _1891 = _1879[4:4];
    assign _1893 = _1891 ? _1432 : _671;
    assign _1888 = _1879[5:5];
    assign _1890 = _1888 ? _1406 : _671;
    assign _1894 = _1890 < _1893;
    assign _1895 = _1894 ? _1893 : _1890;
    assign _1883 = _1879[6:6];
    assign _1885 = _1883 ? _1378 : _671;
    assign _1875 = _1308[399:288];
    assign _1879 = _1875[23:16];
    assign _1880 = _1879[7:7];
    assign _1882 = _1880 ? _1352 : _671;
    assign _1886 = _1882 < _1885;
    assign _1887 = _1886 ? _1885 : _1882;
    assign _1896 = _1887 < _1895;
    assign _1897 = _1896 ? _1895 : _1887;
    assign _1916 = _1897 < _1915;
    assign _1917 = _1916 ? _1915 : _1897;
    always @(posedge _400) begin
        if (_398)
            f_adjage2 <= _671;
        else
            f_adjage2 <= _1917;
    end
    assign _1765 = _1735[0:0];
    assign _1767 = _1765 ? _1542 : _671;
    assign _1762 = _1735[1:1];
    assign _1764 = _1762 ? _1516 : _671;
    assign _1768 = _1764 < _1767;
    assign _1769 = _1768 ? _1767 : _1764;
    assign _1757 = _1735[2:2];
    assign _1759 = _1757 ? _1488 : _671;
    assign _1754 = _1735[3:3];
    assign _1756 = _1754 ? _1462 : _671;
    assign _1760 = _1756 < _1759;
    assign _1761 = _1760 ? _1759 : _1756;
    assign _1770 = _1761 < _1769;
    assign _1771 = _1770 ? _1769 : _1761;
    assign _1747 = _1735[4:4];
    assign _1749 = _1747 ? _1432 : _671;
    assign _1744 = _1735[5:5];
    assign _1746 = _1744 ? _1406 : _671;
    assign _1750 = _1746 < _1749;
    assign _1751 = _1750 ? _1749 : _1746;
    assign _1739 = _1735[6:6];
    assign _1741 = _1739 ? _1378 : _671;
    assign _1731 = _1308[287:176];
    assign _1735 = _1731[23:16];
    assign _1736 = _1735[7:7];
    assign _1738 = _1736 ? _1352 : _671;
    assign _1742 = _1738 < _1741;
    assign _1743 = _1742 ? _1741 : _1738;
    assign _1752 = _1743 < _1751;
    assign _1753 = _1752 ? _1751 : _1743;
    assign _1772 = _1753 < _1771;
    assign _1773 = _1772 ? _1771 : _1753;
    always @(posedge _400) begin
        if (_398)
            f_adjage1 <= _671;
        else
            f_adjage1 <= _1773;
    end
    assign _1540 = { _3428,
                     f_tick };
    assign _1537 = f_tage0 + _712;
    assign _4173 = _1225 == _2609;
    assign _4175 = _4173 ? _671 : f_tage0;
    assign _4172 = _1225 == _2608;
    assign _4176 = _4172 ? _1541 : _4175;
    assign _158 = _4176;
    always @(posedge _400) begin
        if (_398)
            f_tage0 <= _671;
        else
            f_tage0 <= _158;
    end
    assign _1532 = f_tage0 == _2357;
    assign _1533 = ~ _1532;
    assign _1527 = f_changed[0:0];
    assign _1534 = _1527 & _1533;
    assign _1535 = _1534 & f_tick;
    assign _1538 = _1535 ? _1537 : f_tage0;
    assign _1524 = f_changed[0:0];
    assign _1525 = ~ _1524;
    assign _1523 = f_chg_now[0:0];
    assign _1526 = _1523 & _1525;
    assign _1541 = _1526 ? _1540 : _1538;
    assign _1520 = f_changed_all[0:0];
    assign _1521 = f_in_fetch & _1520;
    assign _1542 = _1521 ? _1541 : _671;
    assign _1518 = _1313[0:0];
    assign _1543 = _1518 ? _1542 : _671;
    assign _1514 = { _3428,
                     f_tick };
    assign _1511 = f_tage1 + _712;
    assign _4178 = _1225 == _2609;
    assign _4180 = _4178 ? _671 : f_tage1;
    assign _4177 = _1225 == _2608;
    assign _4181 = _4177 ? _1515 : _4180;
    assign _159 = _4181;
    always @(posedge _400) begin
        if (_398)
            f_tage1 <= _671;
        else
            f_tage1 <= _159;
    end
    assign _1506 = f_tage1 == _2357;
    assign _1507 = ~ _1506;
    assign _1501 = f_changed[1:1];
    assign _1508 = _1501 & _1507;
    assign _1509 = _1508 & f_tick;
    assign _1512 = _1509 ? _1511 : f_tage1;
    assign _1498 = f_changed[1:1];
    assign _1499 = ~ _1498;
    assign _1497 = f_chg_now[1:1];
    assign _1500 = _1497 & _1499;
    assign _1515 = _1500 ? _1514 : _1512;
    assign _1494 = f_changed_all[1:1];
    assign _1495 = f_in_fetch & _1494;
    assign _1516 = _1495 ? _1515 : _671;
    assign _1492 = _1313[1:1];
    assign _1517 = _1492 ? _1516 : _671;
    assign _1544 = _1517 < _1543;
    assign _1545 = _1544 ? _1543 : _1517;
    assign _1486 = { _3428,
                     f_tick };
    assign _1483 = f_tage2 + _712;
    assign _4183 = _1225 == _2609;
    assign _4185 = _4183 ? _671 : f_tage2;
    assign _4182 = _1225 == _2608;
    assign _4186 = _4182 ? _1487 : _4185;
    assign _160 = _4186;
    always @(posedge _400) begin
        if (_398)
            f_tage2 <= _671;
        else
            f_tage2 <= _160;
    end
    assign _1478 = f_tage2 == _2357;
    assign _1479 = ~ _1478;
    assign _1473 = f_changed[2:2];
    assign _1480 = _1473 & _1479;
    assign _1481 = _1480 & f_tick;
    assign _1484 = _1481 ? _1483 : f_tage2;
    assign _1470 = f_changed[2:2];
    assign _1471 = ~ _1470;
    assign _1469 = f_chg_now[2:2];
    assign _1472 = _1469 & _1471;
    assign _1487 = _1472 ? _1486 : _1484;
    assign _1466 = f_changed_all[2:2];
    assign _1467 = f_in_fetch & _1466;
    assign _1488 = _1467 ? _1487 : _671;
    assign _1464 = _1313[2:2];
    assign _1489 = _1464 ? _1488 : _671;
    assign _1460 = { _3428,
                     f_tick };
    assign _1457 = f_tage3 + _712;
    assign _4188 = _1225 == _2609;
    assign _4190 = _4188 ? _671 : f_tage3;
    assign _4187 = _1225 == _2608;
    assign _4191 = _4187 ? _1461 : _4190;
    assign _161 = _4191;
    always @(posedge _400) begin
        if (_398)
            f_tage3 <= _671;
        else
            f_tage3 <= _161;
    end
    assign _1452 = f_tage3 == _2357;
    assign _1453 = ~ _1452;
    assign _1447 = f_changed[3:3];
    assign _1454 = _1447 & _1453;
    assign _1455 = _1454 & f_tick;
    assign _1458 = _1455 ? _1457 : f_tage3;
    assign _1444 = f_changed[3:3];
    assign _1445 = ~ _1444;
    assign _1443 = f_chg_now[3:3];
    assign _1446 = _1443 & _1445;
    assign _1461 = _1446 ? _1460 : _1458;
    assign _1440 = f_changed_all[3:3];
    assign _1441 = f_in_fetch & _1440;
    assign _1462 = _1441 ? _1461 : _671;
    assign _1438 = _1313[3:3];
    assign _1463 = _1438 ? _1462 : _671;
    assign _1490 = _1463 < _1489;
    assign _1491 = _1490 ? _1489 : _1463;
    assign _1546 = _1491 < _1545;
    assign _1547 = _1546 ? _1545 : _1491;
    assign _1430 = { _3428,
                     f_tick };
    assign _1427 = f_tage4 + _712;
    assign _4193 = _1225 == _2609;
    assign _4195 = _4193 ? _671 : f_tage4;
    assign _4192 = _1225 == _2608;
    assign _4196 = _4192 ? _1431 : _4195;
    assign _162 = _4196;
    always @(posedge _400) begin
        if (_398)
            f_tage4 <= _671;
        else
            f_tage4 <= _162;
    end
    assign _1422 = f_tage4 == _2357;
    assign _1423 = ~ _1422;
    assign _1417 = f_changed[4:4];
    assign _1424 = _1417 & _1423;
    assign _1425 = _1424 & f_tick;
    assign _1428 = _1425 ? _1427 : f_tage4;
    assign _1414 = f_changed[4:4];
    assign _1415 = ~ _1414;
    assign _1413 = f_chg_now[4:4];
    assign _1416 = _1413 & _1415;
    assign _1431 = _1416 ? _1430 : _1428;
    assign _1410 = f_changed_all[4:4];
    assign _1411 = f_in_fetch & _1410;
    assign _1432 = _1411 ? _1431 : _671;
    assign _1408 = _1313[4:4];
    assign _1433 = _1408 ? _1432 : _671;
    assign _1404 = { _3428,
                     f_tick };
    assign _1401 = f_tage5 + _712;
    assign _4198 = _1225 == _2609;
    assign _4200 = _4198 ? _671 : f_tage5;
    assign _4197 = _1225 == _2608;
    assign _4201 = _4197 ? _1405 : _4200;
    assign _163 = _4201;
    always @(posedge _400) begin
        if (_398)
            f_tage5 <= _671;
        else
            f_tage5 <= _163;
    end
    assign _1396 = f_tage5 == _2357;
    assign _1397 = ~ _1396;
    assign _1391 = f_changed[5:5];
    assign _1398 = _1391 & _1397;
    assign _1399 = _1398 & f_tick;
    assign _1402 = _1399 ? _1401 : f_tage5;
    assign _1388 = f_changed[5:5];
    assign _1389 = ~ _1388;
    assign _1387 = f_chg_now[5:5];
    assign _1390 = _1387 & _1389;
    assign _1405 = _1390 ? _1404 : _1402;
    assign _1384 = f_changed_all[5:5];
    assign _1385 = f_in_fetch & _1384;
    assign _1406 = _1385 ? _1405 : _671;
    assign _1382 = _1313[5:5];
    assign _1407 = _1382 ? _1406 : _671;
    assign _1434 = _1407 < _1433;
    assign _1435 = _1434 ? _1433 : _1407;
    assign _1376 = { _3428,
                     f_tick };
    assign _1373 = f_tage6 + _712;
    assign _4203 = _1225 == _2609;
    assign _4205 = _4203 ? _671 : f_tage6;
    assign _4202 = _1225 == _2608;
    assign _4206 = _4202 ? _1377 : _4205;
    assign _164 = _4206;
    always @(posedge _400) begin
        if (_398)
            f_tage6 <= _671;
        else
            f_tage6 <= _164;
    end
    assign _1368 = f_tage6 == _2357;
    assign _1369 = ~ _1368;
    assign _1363 = f_changed[6:6];
    assign _1370 = _1363 & _1369;
    assign _1371 = _1370 & f_tick;
    assign _1374 = _1371 ? _1373 : f_tage6;
    assign _1360 = f_changed[6:6];
    assign _1361 = ~ _1360;
    assign _1359 = f_chg_now[6:6];
    assign _1362 = _1359 & _1361;
    assign _1377 = _1362 ? _1376 : _1374;
    assign _1356 = f_changed_all[6:6];
    assign _1357 = f_in_fetch & _1356;
    assign _1378 = _1357 ? _1377 : _671;
    assign _1354 = _1313[6:6];
    assign _1379 = _1354 ? _1378 : _671;
    assign _1350 = { _3428,
                     f_tick };
    assign _1347 = f_tage7 + _712;
    assign _4208 = _1225 == _2609;
    assign _4210 = _4208 ? _671 : f_tage7;
    assign _4207 = _1225 == _2608;
    assign _4211 = _4207 ? _1351 : _4210;
    assign _165 = _4211;
    always @(posedge _400) begin
        if (_398)
            f_tage7 <= _671;
        else
            f_tage7 <= _165;
    end
    assign _1328 = f_tage7 == _2357;
    assign _1329 = ~ _1328;
    assign _1323 = f_changed[7:7];
    assign _1330 = _1323 & _1329;
    assign _1345 = _1330 & f_tick;
    assign _1348 = _1345 ? _1347 : f_tage7;
    assign _1320 = f_changed[7:7];
    assign _1321 = ~ _1320;
    assign _1319 = f_chg_now[7:7];
    assign _1322 = _1319 & _1321;
    assign _1351 = _1322 ? _1350 : _1348;
    assign _1316 = f_changed_all[7:7];
    assign _1317 = f_in_fetch & _1316;
    assign _1352 = _1317 ? _1351 : _671;
    assign _4214 = f_beat == _712;
    assign _4215 = _4214 ? _393 : _1247;
    assign _4212 = _1225 == _2608;
    assign _4216 = _4212 ? _4215 : _1247;
    assign _166 = _4216;
    always @(posedge _400) begin
        if (_398)
            _1247 <= _1237;
        else
            _1247 <= _166;
    end
    assign _1305 = f_beat == _712;
    assign _1306 = f_in_fetch & _1305;
    assign _1307 = _1306 ? _393 : _1247;
    assign _4219 = f_beat == _673;
    assign _4220 = _4219 ? _393 : _1244;
    assign _4217 = _1225 == _2608;
    assign _4221 = _4217 ? _4220 : _1244;
    assign _167 = _4221;
    always @(posedge _400) begin
        if (_398)
            _1244 <= _1237;
        else
            _1244 <= _167;
    end
    assign _1301 = f_beat == _673;
    assign _1302 = f_in_fetch & _1301;
    assign _1303 = _1302 ? _393 : _1244;
    assign _4224 = f_beat == _2363;
    assign _4225 = _4224 ? _393 : _1241;
    assign _4222 = _1225 == _2608;
    assign _4226 = _4222 ? _4225 : _1241;
    assign _168 = _4226;
    always @(posedge _400) begin
        if (_398)
            _1241 <= _1237;
        else
            _1241 <= _168;
    end
    assign _1297 = f_beat == _2363;
    assign _1298 = f_in_fetch & _1297;
    assign _1299 = _1298 ? _393 : _1241;
    assign _5583 = f_pkt_g0 | f_pkt_g1;
    assign _5584 = _5583 | f_pkt_gh;
    assign _5582 = f_fetch_rd | f_sweeping;
    assign _5585 = _5582 | _5584;
    assign _5577 = f_store_we | f_rmw_go;
    assign _170 = host_rec_wdata;
    assign _5573 = _393[7:0];
    assign _5570 = _4701[3:0];
    assign _5572 = _5570 == _2547;
    assign _5574 = _5572 ? _5498 : _5573;
    assign _5568 = _393[15:8];
    assign _5565 = _4701[3:0];
    assign _5567 = _5565 == _3152;
    assign _5569 = _5567 ? _5498 : _5568;
    assign _5563 = _393[23:16];
    assign _5561 = 4'b0010;
    assign _5560 = _4701[3:0];
    assign _5562 = _5560 == _5561;
    assign _5564 = _5562 ? _5498 : _5563;
    assign _5558 = _393[31:24];
    assign _5556 = 4'b0011;
    assign _5555 = _4701[3:0];
    assign _5557 = _5555 == _5556;
    assign _5559 = _5557 ? _5498 : _5558;
    assign _5553 = _393[39:32];
    assign _5551 = 4'b0100;
    assign _5550 = _4701[3:0];
    assign _5552 = _5550 == _5551;
    assign _5554 = _5552 ? _5498 : _5553;
    assign _5548 = _393[47:40];
    assign _5546 = 4'b0101;
    assign _5545 = _4701[3:0];
    assign _5547 = _5545 == _5546;
    assign _5549 = _5547 ? _5498 : _5548;
    assign _5543 = _393[55:48];
    assign _5541 = 4'b0110;
    assign _5540 = _4701[3:0];
    assign _5542 = _5540 == _5541;
    assign _5544 = _5542 ? _5498 : _5543;
    assign _5538 = _393[63:56];
    assign _5536 = 4'b0111;
    assign _5535 = _4701[3:0];
    assign _5537 = _5535 == _5536;
    assign _5539 = _5537 ? _5498 : _5538;
    assign _5533 = _393[71:64];
    assign _5530 = _4701[3:0];
    assign _5532 = _5530 == _2204;
    assign _5534 = _5532 ? _5498 : _5533;
    assign _5528 = _393[79:72];
    assign _5526 = 4'b1001;
    assign _5525 = _4701[3:0];
    assign _5527 = _5525 == _5526;
    assign _5529 = _5527 ? _5498 : _5528;
    assign _5523 = _393[87:80];
    assign _5521 = 4'b1010;
    assign _5520 = _4701[3:0];
    assign _5522 = _5520 == _5521;
    assign _5524 = _5522 ? _5498 : _5523;
    assign _5518 = _393[95:88];
    assign _5516 = 4'b1011;
    assign _5515 = _4701[3:0];
    assign _5517 = _5515 == _5516;
    assign _5519 = _5517 ? _5498 : _5518;
    assign _5513 = _393[103:96];
    assign _5511 = 4'b1100;
    assign _5510 = _4701[3:0];
    assign _5512 = _5510 == _5511;
    assign _5514 = _5512 ? _5498 : _5513;
    assign _5508 = _393[111:104];
    assign _5506 = 4'b1101;
    assign _5505 = _4701[3:0];
    assign _5507 = _5505 == _5506;
    assign _5509 = _5507 ? _5498 : _5508;
    assign _5503 = _393[119:112];
    assign _5501 = 4'b1110;
    assign _5500 = _4701[3:0];
    assign _5502 = _5500 == _5501;
    assign _5504 = _5502 ? _5498 : _5503;
    assign _172 = host_pkt_wdata;
    assign _4234 = _4230 ? _172 : _4233;
    assign _173 = _4234;
    always @(posedge _400) begin
        if (_398)
            _4233 <= _434;
        else
            _4233 <= _173;
    end
    assign _4247 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _174 = _4247;
    always @(posedge _400) begin
        if (_398)
            f_pkt_wd1 <= _434;
        else
            f_pkt_wd1 <= _174;
    end
    assign _4260 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _175 = _4260;
    always @(posedge _400) begin
        if (_398)
            f_pkt_wd0 <= _434;
        else
            f_pkt_wd0 <= _175;
    end
    always @* begin
        case (_2426)
        0:
            _5498 <= f_pkt_wd0;
        1:
            _5498 <= f_pkt_wd1;
        2:
            _5498 <= _4233;
        default:
            _5498 <= _4233;
        endcase
    end
    assign _5497 = _393[127:120];
    assign _5495 = 4'b1111;
    assign _5494 = _4701[3:0];
    assign _5496 = _5494 == _5495;
    assign _5499 = _5496 ? _5498 : _5497;
    assign _5575 = { _5499,
                     _5504,
                     _5509,
                     _5514,
                     _5519,
                     _5524,
                     _5529,
                     _5534,
                     _5539,
                     _5544,
                     _5549,
                     _5554,
                     _5559,
                     _5564,
                     _5569,
                     _5574 };
    assign _5576 = f_store_we ? _170 : _5575;
    always @(posedge _400) begin
        if (_5577)
            _5578[_5493] <= _5576;
    end
    assign _5491 = f_beat[1:0];
    assign _177 = host_start_loc;
    assign _4273 = _1694[110:105];
    assign _4272 = _1688[110:105];
    assign _4271 = _1682[110:105];
    assign _4270 = _1249[110:105];
    always @* begin
        case (f_winner)
        0:
            _4274 <= _4270;
        1:
            _4274 <= _4271;
        2:
            _4274 <= _4272;
        default:
            _4274 <= _4273;
        endcase
    end
    assign _4275 = _4274 == _2226;
    assign _4276 = ~ _4275;
    assign _4277 = _4276 ? _4274 : _2226;
    assign _179 = host_recover_loc;
    assign _4264 = _2390 ? _179 : _4263;
    assign _180 = _4264;
    always @(posedge _400) begin
        if (_398)
            _4263 <= _3900;
        else
            _4263 <= _180;
    end
    assign f_policy = _1331[59:58];
    assign _4267 = f_policy == _2609;
    assign _4268 = _4267 ? _4263 : _2226;
    assign _4269 = f_viol_now ? _4268 : _2226;
    assign _4278 = _2142 ? _4277 : _4269;
    assign _4265 = _1225 == _2609;
    assign _4279 = _4265 ? _4278 : _2226;
    assign _4280 = _2390 ? _177 : _4279;
    assign _181 = _4280;
    always @(posedge _400) begin
        if (_398)
            _2226 <= _3900;
        else
            _2226 <= _181;
    end
    assign _5492 = { _2226,
                     _5491 };
    assign _4284 = f_sw_cnt + _3600;
    assign _4282 = _3587 ? _2579 : f_sw_cnt;
    assign _4285 = f_sweeping ? _4284 : _4282;
    assign _182 = _4285;
    always @(posedge _400) begin
        if (_398)
            f_sw_cnt <= _2579;
        else
            f_sw_cnt <= _182;
    end
    assign _5489 = f_sw_cnt[11:4];
    assign _184 = host_rec_waddr;
    always @* begin
        case (_2426)
        0:
            _4701 <= f_pkt_wa0;
        1:
            _4701 <= f_pkt_wa1;
        2:
            _4701 <= _4298;
        default:
            _4701 <= _4298;
        endcase
    end
    assign _4698 = f_pkt_addr0[11:0];
    assign _4289 = f_pkt_addr0[11:0];
    assign _4290 = f_pkt_acc0 ? _4289 : f_pkt_wa0;
    assign _185 = _4290;
    always @(posedge _400) begin
        if (_398)
            f_pkt_wa0 <= _2624;
        else
            f_pkt_wa0 <= _185;
    end
    assign _4699 = f_pkt_tx_req0 ? _4698 : f_pkt_wa0;
    assign _4695 = f_pkt_addr1[11:0];
    assign _4294 = f_pkt_addr1[11:0];
    assign _4295 = f_pkt_acc1 ? _4294 : f_pkt_wa1;
    assign _186 = _4295;
    always @(posedge _400) begin
        if (_398)
            f_pkt_wa1 <= _2624;
        else
            f_pkt_wa1 <= _186;
    end
    assign _4696 = f_pkt_tx_req1 ? _4695 : f_pkt_wa1;
    assign _4299 = _4230 ? _189 : _4298;
    assign _187 = _4299;
    always @(posedge _400) begin
        if (_398)
            _4298 <= _2624;
        else
            _4298 <= _187;
    end
    assign _4697 = f_pkt_g1 ? _4696 : _4298;
    assign _4700 = f_pkt_g0 ? _4699 : _4697;
    assign _2422 = ~ _2421;
    assign _4364 = _2426 == _2609;
    assign _4365 = f_rmw_go & _4364;
    assign _4361 = ~ _4302;
    assign _4362 = f_pkt_gh & _4361;
    assign _4366 = _4362 | _4365;
    assign _4368 = _4366 ? _2295 : _4355;
    assign _4229 = ~ f_sweeping;
    assign _189 = host_pkt_addr;
    assign _2347 = { gnd,
                     _189 };
    assign _2350 = _2347 < _2349;
    assign _2351 = _191 & _2350;
    assign _191 = host_pkt_we;
    assign _4303 = _4230 ? _191 : _4302;
    assign _192 = _4303;
    always @(posedge _400) begin
        if (_398)
            _4302 <= _2295;
        else
            _4302 <= _192;
    end
    assign _4357 = ~ _4302;
    assign _4358 = f_pkt_gh & _4357;
    assign _193 = _4358;
    always @(posedge _400) begin
        if (_398)
            _432 <= _2295;
        else
            _432 <= _193;
    end
    assign _4359 = _4355 | _432;
    assign _194 = _4359;
    assign _2352 = _194 | _2351;
    assign _2353 = _196 & _2352;
    assign _4227 = ~ _2353;
    assign _196 = host_pkt_req;
    assign _4228 = _196 & _4227;
    assign _4230 = _4228 & _4229;
    assign _4370 = _4230 ? _2297 : _4368;
    assign _4372 = f_spec_we ? _2295 : _4370;
    assign _197 = _4372;
    always @(posedge _400) begin
        if (_398)
            _4355 <= _2295;
        else
            _4355 <= _197;
    end
    assign _4350 = f_pkt_tx_req1 | _4349;
    assign _4351 = ~ _4350;
    assign _4327 = f_pkt_tx_req0 | _4326;
    assign _4328 = ~ _4327;
    assign _4329 = _4306 & _4328;
    assign _4352 = _4329 & _4351;
    assign f_pkt_gh = _4352 & _4355;
    assign _5483 = f_pkt_gh & _4302;
    assign _5481 = f_pkt_g1 & _4349;
    assign _4322 = ~ _4321;
    assign _4317 = ~ _4316;
    assign _5463 = ~ _380;
    assign _5464 = _385 & _5463;
    assign _5465 = _5464 | _1030;
    assign _5468 = _5465 ? _2608 : _2609;
    assign _5456 = ~ _1052;
    assign _5457 = _1044 & _5456;
    assign _5458 = _499 | _5457;
    assign _5459 = _5458 | _5448;
    assign _5461 = _5459 ? _2609 : _5455;
    assign _5442 = g_run_0 + _712;
    assign _5439 = g_run_0 + _712;
    assign _5435 = vdd == g_last_0;
    assign _5433 = g_run_0 == _671;
    assign _5434 = ~ _5433;
    assign _5436 = _5434 & _5435;
    assign _5440 = _5436 ? _5439 : _712;
    assign _5431 = _362 == _2609;
    assign _5443 = _5431 ? _5442 : _5440;
    assign _5444 = _5443 == _207;
    assign _5425 = g_run_0 + _712;
    assign _5421 = gnd == g_last_0;
    assign _5419 = g_run_0 == _671;
    assign _5420 = ~ _5419;
    assign _5422 = _5420 & _5421;
    assign _5426 = _5422 ? _5425 : _712;
    assign _5417 = _362 == _2609;
    assign _5428 = _5417 ? _671 : _5426;
    assign _5429 = _5428 == _207;
    assign _5445 = _702 ? _5444 : _5429;
    assign _5446 = _679 & _5445;
    assign _5447 = ~ _5446;
    assign _5413 = g_left_0 == _3790;
    assign _5411 = g_left_0 == _3900;
    assign _5414 = _3843 ? _5413 : _5411;
    assign _5406 = g_cnt_0 + _5618;
    assign _5407 = _5406 == _1008;
    assign _5404 = g_cnt_0 == _1008;
    assign _5408 = _1010 ? _5407 : _5404;
    assign _5402 = ~ _711;
    assign _5403 = _654 & _5402;
    assign _5409 = _5403 & _5408;
    assign _5415 = _5409 & _5414;
    assign _5448 = _5415 & _5447;
    assign _5450 = _5448 ? _2524 : _5401;
    assign _5452 = _711 ? _3428 : _5450;
    assign _5398 = _1052 ? _5396 : _2524;
    assign _5392 = _491 & _489;
    assign _5394 = _5392 ? _2609 : g_mode_0;
    assign _5396 = _1032 ? _2609 : _5394;
    assign _5399 = _1044 ? _5398 : _5396;
    assign _4403 = _1052 ? _4402 : _4375;
    assign _4404 = _1044 ? _4403 : _4375;
    assign _198 = _4404;
    always @(posedge _400) begin
        if (_398)
            _4375 <= _2295;
        else
            _4375 <= _198;
    end
    assign _4416 = ~ _4402;
    assign _4414 = ~ f_lane0_out;
    assign _4415 = _4402 ? f_lane0_out : _4414;
    always @* begin
        case (_376)
        0:
            _4417 <= _4402;
        1:
            _4417 <= _4415;
        2:
            _4417 <= _4416;
        default:
            _4417 <= _4402;
        endcase
    end
    assign _4418 = _1052 ? _4417 : _2297;
    assign _4419 = _1044 ? _4418 : f_lane0_out;
    assign _4411 = ~ _1043;
    assign _4408 = _376 == _2609;
    assign _4405 = ~ _385;
    assign _4406 = _466 & _4405;
    assign _4409 = _4406 & _4408;
    assign _4410 = _4409 & _653;
    assign _4412 = _4410 & _4411;
    assign _4420 = _4412 ? _4375 : _4419;
    assign _4422 = _669 ? _2297 : _4420;
    assign _4424 = _1027 ? _2297 : _4422;
    assign _4426 = _461 ? _2297 : _4424;
    assign _4428 = _459 ? _2297 : _4426;
    assign _199 = _4428;
    always @(posedge _400) begin
        if (_398)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _199;
    end
    assign _667 = _482 == f_lane0_out;
    assign _668 = ~ _667;
    assign _661 = _376 == _2609;
    assign _662 = ~ _661;
    assign _658 = ~ _380;
    assign _201 = host_lane0_readback;
    assign _655 = ~ _385;
    assign _656 = _466 & _655;
    assign _657 = _656 & _201;
    assign _659 = _657 & _658;
    assign _663 = _659 & _662;
    assign _664 = _663 & _653;
    assign _669 = _664 & _668;
    assign _5401 = _669 ? _3428 : _5399;
    assign _631 = _625 == _2125;
    assign _628 = _546 == _625;
    assign _619 = _374[15:2];
    assign _620 = { _3428,
                    _619 };
    assign _616 = _374[15:1];
    assign _617 = { _2295,
                    _616 };
    assign _621 = _617 + _620;
    assign _613 = _374[15:1];
    assign _614 = { _2295,
                    _613 };
    assign _611 = _385 & _493;
    assign _622 = _611 ? _621 : _614;
    always @(posedge _400) begin
        if (_398)
            _625 <= _2125;
        else
            _625 <= _622;
    end
    assign _626 = g_ph_0 == _625;
    assign _610 = ~ _609;
    assign _627 = _610 & _626;
    assign _602 = ~ g_hoff_0;
    assign _579 = _576[17:0];
    assign _575 = 19'b0000000000000000000;
    assign _573 = _509 + _511;
    always @(posedge _400) begin
        if (_398)
            _576 <= _575;
        else
            _576 <= _573;
    end
    assign _577 = _576[18:18];
    assign _578 = ~ _577;
    assign _580 = { _578,
                    _579 };
    assign _571 = _563[17:0];
    assign _569 = _563[18:18];
    assign _570 = ~ _569;
    assign _572 = { _570,
                    _571 };
    assign _581 = _572 < _580;
    assign _566 = _563[17:0];
    assign _561 = ~ _540;
    assign _560 = ~ _559;
    assign _562 = _560 & _561;
    assign _556 = { gnd,
                    g_ph_0 };
    assign _549 = g_ph_0 == _2125;
    assign _550 = { _549,
                    _549 };
    assign _551 = { _550,
                    _550 };
    assign _552 = { _551,
                    _551 };
    assign _553 = { _552,
                    _552 };
    assign _554 = { _553,
                    _549 };
    assign _547 = { gnd,
                    _546 };
    assign _555 = _547 | _554;
    assign _539 = ~ _538;
    assign _5388 = ~ g_hoff_0;
    assign _5385 = _491 & _489;
    assign _5386 = _5385 & _493;
    assign _5387 = _5386 ? _538 : g_hoff_0;
    assign _605 = _589 < g_ph_0;
    assign _606 = ~ _605;
    assign _546 = g_ph_0 - _5618;
    assign _5371 = g_ph_0 + _5618;
    assign _5372 = _609 ? _5371 : g_ph_0;
    assign _5373 = _603 ? _546 : _5372;
    assign _5375 = _496 ? _2125 : _5373;
    assign _5377 = _5375 + _5618;
    assign _4460 = _4456 == _2077;
    assign _4452 = { gnd,
                     _374 };
    always @(posedge _400) begin
        if (_398)
            _4455 <= _2077;
        else
            _4455 <= _4452;
    end
    assign _4447 = 17'b00000000000000001;
    assign _4446 = { gnd,
                     _374 };
    assign _4448 = _4446 - _4447;
    always @(posedge _400) begin
        if (_398)
            _4451 <= _2077;
        else
            _4451 <= _4448;
    end
    assign _203 = host_lane0_div_frac;
    assign _4464 = { gnd,
                     _203 };
    assign _4466 = _4465[7:0];
    assign _4467 = _4462 ? _4466 : _4437;
    assign _4468 = _4434 ? _4467 : _4437;
    assign _4470 = _461 ? _434 : _4468;
    assign _204 = _4470;
    always @(posedge _400) begin
        if (_398)
            _4437 <= _434;
        else
            _4437 <= _204;
    end
    assign _4463 = { gnd,
                     _4437 };
    assign _4465 = _4463 + _4464;
    assign _4471 = _4465[8:8];
    assign _4472 = _4462 ? _4471 : g_extra;
    assign _4473 = _4434 ? _4472 : g_extra;
    assign _4475 = _461 ? _2295 : _4473;
    assign _205 = _4475;
    always @(posedge _400) begin
        if (_398)
            g_extra <= _2295;
        else
            g_extra <= _205;
    end
    assign _4456 = g_extra ? _4455 : _4451;
    assign _4442 = { gnd,
                     g_ph_0 };
    assign _4457 = _4442 == _4456;
    assign _4440 = ~ _609;
    assign _4439 = ~ _603;
    assign _4441 = _4439 & _4440;
    assign _4458 = _4441 & _4457;
    assign _4461 = _496 ? _4460 : _4458;
    assign _4438 = ~ _380;
    assign _4462 = _4438 & _4461;
    assign _5379 = _4462 ? _2125 : _5377;
    assign _4433 = ~ _380;
    assign _5368 = ~ _2465;
    assign _5361 = _4321 ? _2297 : _4316;
    assign _2270 = ~ _2269;
    assign _2263 = g_bitpos_0 == _671;
    assign _207 = host_lane0_stuff_len;
    assign _5350 = g_run_0 + _712;
    assign _5351 = _702 ? _5350 : _671;
    assign _5346 = g_run_0 + _712;
    assign _5342 = _702 == g_last_0;
    assign _5340 = g_run_0 == _671;
    assign _5341 = ~ _5340;
    assign _5343 = _5341 & _5342;
    assign _5347 = _5343 ? _5346 : _712;
    assign _5338 = _362 == _2609;
    assign _5352 = _5338 ? _5351 : _5347;
    assign _5353 = _711 ? _5336 : _5352;
    assign _5332 = g_run_0 + _712;
    assign _5333 = _4402 ? _5332 : _671;
    assign _5328 = g_run_0 + _712;
    assign _5324 = _4402 == g_last_0;
    assign _5322 = g_run_0 == _671;
    assign _5323 = ~ _5322;
    assign _5325 = _5323 & _5324;
    assign _5329 = _5325 ? _5328 : _712;
    assign _5320 = _362 == _2609;
    assign _5334 = _5320 ? _5333 : _5329;
    assign _4491 = _4490 ? _4488 : g_lim;
    assign _4492 = g_len_cap ? _4491 : g_lim;
    assign _208 = _4492;
    always @(posedge _400) begin
        if (_398)
            g_lim <= _434;
        else
            g_lim <= _208;
    end
    assign _1007 = { _434,
                     g_lim };
    assign _210 = host_lane0_frame_bits;
    assign _3821 = g_sr[14:0];
    assign _3822 = { _3821,
                     _702 };
    assign _4493 = _995 ? _3822 : g_sr;
    assign _4494 = _711 ? g_sr : _4493;
    assign _4495 = _654 ? _4494 : g_sr;
    assign _4497 = _461 ? _2125 : _4495;
    assign _211 = _4497;
    always @(posedge _400) begin
        if (_398)
            g_sr <= _2125;
        else
            g_sr <= _211;
    end
    assign _4483 = g_sr[3:0];
    assign _213 = host_lane0_len_max;
    assign _4484 = _213 < _4483;
    assign _4485 = _4484 ? _213 : _4483;
    assign _4487 = { _2295,
                     _4485,
                     _671 };
    assign _4481 = { _3428,
                     _339 };
    assign _4488 = _4481 + _4487;
    assign _4489 = { _434,
                     _4488 };
    assign _4490 = _4489 < _210;
    assign _4518 = _4490 ? _2297 : g_len_known;
    assign _4504 = g_cnt_0[5:0];
    assign _4505 = _4504 == _346;
    assign _4500 = g_cnt_0[15:6];
    assign _4502 = _4500 == _2576;
    assign _4498 = ~ _348;
    assign _215 = host_lane0_len_en;
    assign _4499 = _215 & _4498;
    assign _4503 = _4499 & _4502;
    assign _4506 = _4503 & _4505;
    assign _4508 = _4506 ? _2297 : g_len_cap;
    assign _4509 = _1010 ? _4508 : g_len_cap;
    assign _4510 = _995 ? _4509 : g_len_cap;
    assign _4511 = _711 ? g_len_cap : _4510;
    assign _4512 = _654 ? _4511 : g_len_cap;
    assign _4514 = g_len_cap ? _2295 : _4512;
    assign _4516 = _461 ? _2295 : _4514;
    assign _216 = _4516;
    always @(posedge _400) begin
        if (_398)
            g_len_cap <= _2295;
        else
            g_len_cap <= _216;
    end
    assign _4519 = g_len_cap ? _4518 : g_len_known;
    assign _4521 = _461 ? _2295 : _4519;
    assign _217 = _4521;
    always @(posedge _400) begin
        if (_398)
            g_len_known <= _2295;
        else
            g_len_known <= _217;
    end
    assign _1008 = g_len_known ? _1007 : _210;
    assign _5312 = g_cnt_0 + _5618;
    assign _5313 = _1010 ? _5312 : _5310;
    assign _5314 = _995 ? _5313 : _5310;
    assign _5287 = _711 ? _5286 : _702;
    assign _4399 = _4391[7:7];
    assign _4398 = _4391[6:6];
    assign _4397 = _4391[5:5];
    assign _4396 = _4391[4:4];
    assign _4395 = _4391[3:3];
    assign _4394 = _4391[2:2];
    assign _4393 = _4391[1:1];
    assign _4389 = _4381[7:7];
    assign _4388 = _4381[6:6];
    assign _4387 = _4381[5:5];
    assign _4386 = _4381[4:4];
    assign _4385 = _4381[3:3];
    assign _4384 = _4381[2:2];
    assign _4383 = _4381[1:1];
    assign _4532 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4534 = _4529 ? _2295 : _4532;
    assign _4536 = _4527 ? _2295 : _4534;
    assign _218 = _4536;
    always @(posedge _400) begin
        if (_398)
            _4321 <= _2295;
        else
            _4321 <= _218;
    end
    assign _4540 = _4321 ? _455 : _4539;
    assign _219 = _4540;
    always @(posedge _400) begin
        if (_398)
            _4539 <= _434;
        else
            _4539 <= _219;
    end
    assign _220 = _4539;
    assign _4376 = ~ _385;
    assign _4377 = _387 & _4376;
    assign _4378 = _4377 ? _220 : _4109;
    assign _221 = _4316;
    assign _2268 = ~ _221;
    assign _5193 = _334 + _3790;
    assign _5191 = _334 - _3790;
    assign _5194 = _3914 ? _5193 : _5191;
    assign _1077 = _334 == _1074;
    assign _3913 = ~ _1077;
    assign _3910 = ~ _332;
    assign _223 = host_tx_push;
    assign _3911 = _223 & _3910;
    assign _5187 = _4777 ? _1107 : _2295;
    assign _1184 = _314 & _328;
    assign _1185 = ~ _1184;
    assign _1178 = ~ _1138;
    assign _1172 = g_bitpos + _712;
    assign _1167 = ~ _939;
    assign g_tx_bit = _1157 & _1165;
    assign _1168 = g_tx_bit & _1167;
    assign _1169 = _1168 & g_data_left;
    assign _1170 = _1132 | _1169;
    assign _1173 = _1170 ? _1172 : g_bitpos;
    assign _1175 = _1173 == _671;
    assign _1176 = ~ _1175;
    assign _1141 = _1140 & _328;
    assign _1177 = _1141 & _1176;
    assign _1179 = _1177 & _1178;
    always @(posedge _400) begin
        if (_398)
            _1182 <= _2295;
        else
            _1182 <= _1179;
    end
    assign _1137 = g_bitpos == _2357;
    assign _1128 = g_cnt[5:0];
    assign _1129 = _1128 < _239;
    assign _1130 = ~ _1129;
    assign _1124 = g_cnt[15:6];
    assign _1126 = _1124 == _2576;
    assign _1127 = ~ _1126;
    assign _1131 = _1127 | _1130;
    assign _5175 = ~ _324;
    assign _5176 = _328 & _5175;
    assign _5177 = _5176 | _1143;
    assign _5180 = _5177 ? _2608 : _2609;
    assign _5168 = ~ _1165;
    assign _5169 = _1157 & _5168;
    assign _5170 = _758 | _5169;
    assign _5171 = _5170 | _5160;
    assign _5173 = _5171 ? _2609 : _5167;
    assign _5154 = g_run + _712;
    assign _5151 = g_run + _712;
    assign _5147 = vdd == g_last;
    assign _5145 = g_run == _671;
    assign _5146 = ~ _5145;
    assign _5148 = _5146 & _5147;
    assign _5152 = _5148 ? _5151 : _712;
    assign _5143 = _306 == _2609;
    assign _5155 = _5143 ? _5154 : _5152;
    assign _5156 = _5155 == _231;
    assign _5137 = g_run + _712;
    assign _5133 = gnd == g_last;
    assign _5131 = g_run == _671;
    assign _5132 = ~ _5131;
    assign _5134 = _5132 & _5133;
    assign _5138 = _5134 ? _5137 : _712;
    assign _5129 = _306 == _2609;
    assign _5140 = _5129 ? _671 : _5138;
    assign _5141 = _5140 == _231;
    assign _5157 = _957 ? _5156 : _5141;
    assign _5158 = _934 & _5157;
    assign _5159 = ~ _5158;
    assign _5125 = g_left == _3790;
    assign _5123 = g_left == _3900;
    assign _5126 = _3767 ? _5125 : _5123;
    assign _5118 = g_cnt + _5618;
    assign _5119 = _5118 == _1121;
    assign _5116 = g_cnt == _1121;
    assign _5120 = _1123 ? _5119 : _5116;
    assign _5114 = ~ _966;
    assign _5115 = _909 & _5114;
    assign _5121 = _5115 & _5120;
    assign _5127 = _5121 & _5126;
    assign _5160 = _5127 & _5159;
    assign _5162 = _5160 ? _2524 : _5113;
    assign _5164 = _966 ? _3428 : _5162;
    assign _5110 = _1165 ? _5108 : _2524;
    assign _5104 = _750 & _748;
    assign _5106 = _5104 ? _2609 : g_mode;
    assign _5108 = _1145 ? _2609 : _5106;
    assign _5111 = _1157 ? _5110 : _5108;
    assign _4571 = _1165 ? _4570 : _4543;
    assign _4572 = _1157 ? _4571 : _4543;
    assign _224 = _4572;
    always @(posedge _400) begin
        if (_398)
            _4543 <= _2295;
        else
            _4543 <= _224;
    end
    assign _4584 = ~ _4570;
    assign _4582 = ~ f_lane1_out;
    assign _4583 = _4570 ? f_lane1_out : _4582;
    always @* begin
        case (_322)
        0:
            _4585 <= _4570;
        1:
            _4585 <= _4583;
        2:
            _4585 <= _4584;
        default:
            _4585 <= _4570;
        endcase
    end
    assign _4586 = _1165 ? _4585 : _2297;
    assign _4587 = _1157 ? _4586 : f_lane1_out;
    assign _4579 = ~ _1156;
    assign _4576 = _322 == _2609;
    assign _4573 = ~ _328;
    assign _4574 = _728 & _4573;
    assign _4577 = _4574 & _4576;
    assign _4578 = _4577 & _908;
    assign _4580 = _4578 & _4579;
    assign _4588 = _4580 ? _4543 : _4587;
    assign _4590 = _924 ? _2297 : _4588;
    assign _4592 = _1140 ? _2297 : _4590;
    assign _4594 = _723 ? _2297 : _4592;
    assign _4596 = _721 ? _2297 : _4594;
    assign _225 = _4596;
    always @(posedge _400) begin
        if (_398)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _225;
    end
    assign _922 = _741 == f_lane1_out;
    assign _923 = ~ _922;
    assign _886 = _880 == _2125;
    assign _883 = _801 == _880;
    assign _874 = _318[15:2];
    assign _875 = { _3428,
                    _874 };
    assign _871 = _318[15:1];
    assign _872 = { _2295,
                    _871 };
    assign _876 = _872 + _875;
    assign _868 = _318[15:1];
    assign _869 = { _2295,
                    _868 };
    assign _866 = _328 & _752;
    assign _877 = _866 ? _876 : _869;
    always @(posedge _400) begin
        if (_398)
            _880 <= _2125;
        else
            _880 <= _877;
    end
    assign _881 = g_ph == _880;
    assign _865 = ~ _864;
    assign _882 = _865 & _881;
    assign _857 = ~ g_hoff;
    assign _834 = _831[17:0];
    assign _828 = _768 + _770;
    always @(posedge _400) begin
        if (_398)
            _831 <= _575;
        else
            _831 <= _828;
    end
    assign _832 = _831[18:18];
    assign _833 = ~ _832;
    assign _835 = { _833,
                    _834 };
    assign _826 = _818[17:0];
    assign _824 = _818[18:18];
    assign _825 = ~ _824;
    assign _827 = { _825,
                    _826 };
    assign _836 = _827 < _835;
    assign _821 = _818[17:0];
    assign _816 = ~ _796;
    assign _815 = ~ _814;
    assign _817 = _815 & _816;
    assign _811 = { gnd,
                    g_ph };
    assign _804 = g_ph == _2125;
    assign _805 = { _804,
                    _804 };
    assign _806 = { _805,
                    _805 };
    assign _807 = { _806,
                    _806 };
    assign _808 = { _807,
                    _807 };
    assign _809 = { _808,
                    _804 };
    assign _802 = { gnd,
                    _801 };
    assign _810 = _802 | _809;
    assign _795 = ~ _794;
    assign _5100 = ~ g_hoff;
    assign _5097 = _750 & _748;
    assign _5098 = _5097 & _752;
    assign _5099 = _5098 ? _794 : g_hoff;
    assign _860 = _844 < g_ph;
    assign _861 = ~ _860;
    assign _801 = g_ph - _5618;
    assign _5083 = g_ph + _5618;
    assign _5084 = _864 ? _5083 : g_ph;
    assign _5085 = _858 ? _801 : _5084;
    assign _5087 = _755 ? _2125 : _5085;
    assign _5089 = _5087 + _5618;
    assign _4628 = _4624 == _2077;
    assign _4620 = { gnd,
                     _318 };
    always @(posedge _400) begin
        if (_398)
            _4623 <= _2077;
        else
            _4623 <= _4620;
    end
    assign _4614 = { gnd,
                     _318 };
    assign _4616 = _4614 - _4447;
    always @(posedge _400) begin
        if (_398)
            _4619 <= _2077;
        else
            _4619 <= _4616;
    end
    assign _227 = host_lane1_div_frac;
    assign _4632 = { gnd,
                     _227 };
    assign _4634 = _4633[7:0];
    assign _4635 = _4630 ? _4634 : _4605;
    assign _4636 = _4602 ? _4635 : _4605;
    assign _4638 = _723 ? _434 : _4636;
    assign _228 = _4638;
    always @(posedge _400) begin
        if (_398)
            _4605 <= _434;
        else
            _4605 <= _228;
    end
    assign _4631 = { gnd,
                     _4605 };
    assign _4633 = _4631 + _4632;
    assign _4639 = _4633[8:8];
    assign _4640 = _4630 ? _4639 : g_extra_0;
    assign _4641 = _4602 ? _4640 : g_extra_0;
    assign _4643 = _723 ? _2295 : _4641;
    assign _229 = _4643;
    always @(posedge _400) begin
        if (_398)
            g_extra_0 <= _2295;
        else
            g_extra_0 <= _229;
    end
    assign _4624 = g_extra_0 ? _4623 : _4619;
    assign _4610 = { gnd,
                     g_ph };
    assign _4625 = _4610 == _4624;
    assign _4608 = ~ _864;
    assign _4607 = ~ _858;
    assign _4609 = _4607 & _4608;
    assign _4626 = _4609 & _4625;
    assign _4629 = _755 ? _4628 : _4626;
    assign _4606 = ~ _324;
    assign _4630 = _4606 & _4629;
    assign _5091 = _4630 ? _2125 : _5089;
    assign _4601 = ~ _324;
    assign _5080 = ~ _2441;
    assign _5073 = _4344 ? _2297 : _4339;
    assign _2286 = ~ _2285;
    assign _2279 = g_bitpos == _671;
    assign _231 = host_lane1_stuff_len;
    assign _5062 = g_run + _712;
    assign _5063 = _957 ? _5062 : _671;
    assign _5058 = g_run + _712;
    assign _5054 = _957 == g_last;
    assign _5052 = g_run == _671;
    assign _5053 = ~ _5052;
    assign _5055 = _5053 & _5054;
    assign _5059 = _5055 ? _5058 : _712;
    assign _5050 = _306 == _2609;
    assign _5064 = _5050 ? _5063 : _5059;
    assign _5065 = _966 ? _5048 : _5064;
    assign _5044 = g_run + _712;
    assign _5045 = _4570 ? _5044 : _671;
    assign _5040 = g_run + _712;
    assign _5036 = _4570 == g_last;
    assign _5034 = g_run == _671;
    assign _5035 = ~ _5034;
    assign _5037 = _5035 & _5036;
    assign _5041 = _5037 ? _5040 : _712;
    assign _5032 = _306 == _2609;
    assign _5046 = _5032 ? _5045 : _5041;
    assign _4659 = _4658 ? _4656 : g_lim_0;
    assign _4660 = g_len_cap_0 ? _4659 : g_lim_0;
    assign _232 = _4660;
    always @(posedge _400) begin
        if (_398)
            g_lim_0 <= _434;
        else
            g_lim_0 <= _232;
    end
    assign _1120 = { _434,
                     g_lim_0 };
    assign _234 = host_lane1_frame_bits;
    assign _3745 = g_sr_0[14:0];
    assign _3746 = { _3745,
                     _957 };
    assign _4661 = _1108 ? _3746 : g_sr_0;
    assign _4662 = _966 ? g_sr_0 : _4661;
    assign _4663 = _909 ? _4662 : g_sr_0;
    assign _4665 = _723 ? _2125 : _4663;
    assign _235 = _4665;
    always @(posedge _400) begin
        if (_398)
            g_sr_0 <= _2125;
        else
            g_sr_0 <= _235;
    end
    assign _4651 = g_sr_0[3:0];
    assign _237 = host_lane1_len_max;
    assign _4652 = _237 < _4651;
    assign _4653 = _4652 ? _237 : _4651;
    assign _4655 = { _2295,
                     _4653,
                     _671 };
    assign _239 = host_lane1_skip;
    assign _4649 = { _3428,
                     _239 };
    assign _4656 = _4649 + _4655;
    assign _4657 = { _434,
                     _4656 };
    assign _4658 = _4657 < _234;
    assign _4686 = _4658 ? _2297 : g_len_known_0;
    assign _4672 = g_cnt[5:0];
    assign _4673 = _4672 == _290;
    assign _4668 = g_cnt[15:6];
    assign _4670 = _4668 == _2576;
    assign _4666 = ~ _292;
    assign _241 = host_lane1_len_en;
    assign _4667 = _241 & _4666;
    assign _4671 = _4667 & _4670;
    assign _4674 = _4671 & _4673;
    assign _4676 = _4674 ? _2297 : g_len_cap_0;
    assign _4677 = _1123 ? _4676 : g_len_cap_0;
    assign _4678 = _1108 ? _4677 : g_len_cap_0;
    assign _4679 = _966 ? g_len_cap_0 : _4678;
    assign _4680 = _909 ? _4679 : g_len_cap_0;
    assign _4682 = g_len_cap_0 ? _2295 : _4680;
    assign _4684 = _723 ? _2295 : _4682;
    assign _242 = _4684;
    always @(posedge _400) begin
        if (_398)
            g_len_cap_0 <= _2295;
        else
            g_len_cap_0 <= _242;
    end
    assign _4687 = g_len_cap_0 ? _4686 : g_len_known_0;
    assign _4689 = _723 ? _2295 : _4687;
    assign _243 = _4689;
    always @(posedge _400) begin
        if (_398)
            g_len_known_0 <= _2295;
        else
            g_len_known_0 <= _243;
    end
    assign _1121 = g_len_known_0 ? _1120 : _234;
    assign _5024 = g_cnt + _5618;
    assign _5025 = _1123 ? _5024 : _5022;
    assign _5026 = _1108 ? _5025 : _5022;
    assign _4999 = _966 ? _4998 : _957;
    assign _4567 = _4559[7:7];
    assign _4566 = _4559[6:6];
    assign _4565 = _4559[5:5];
    assign _4564 = _4559[4:4];
    assign _4563 = _4559[3:3];
    assign _4562 = _4559[2:2];
    assign _4561 = _4559[1:1];
    assign _4557 = _4549[7:7];
    assign _4556 = _4549[6:6];
    assign _4555 = _4549[5:5];
    assign _4554 = _4549[4:4];
    assign _4553 = _4549[3:3];
    assign _4552 = _4549[2:2];
    assign _4551 = _4549[1:1];
    assign _454 = _393[127:120];
    assign _453 = _393[119:112];
    assign _452 = _393[111:104];
    assign _451 = _393[103:96];
    assign _450 = _393[95:88];
    assign _449 = _393[87:80];
    assign _448 = _393[79:72];
    assign _447 = _393[71:64];
    assign _446 = _393[63:56];
    assign _445 = _393[55:48];
    assign _444 = _393[47:40];
    assign _443 = _393[39:32];
    assign _442 = _393[31:24];
    assign _441 = _393[23:16];
    assign _440 = _393[15:8];
    assign _439 = _393[7:0];
    assign _4703 = _4702[3:0];
    assign _244 = _4703;
    always @(posedge _400) begin
        if (_398)
            _438 <= _2547;
        else
            _438 <= _244;
    end
    always @* begin
        case (_438)
        0:
            _455 <= _439;
        1:
            _455 <= _440;
        2:
            _455 <= _441;
        3:
            _455 <= _442;
        4:
            _455 <= _443;
        5:
            _455 <= _444;
        6:
            _455 <= _445;
        7:
            _455 <= _446;
        8:
            _455 <= _447;
        9:
            _455 <= _448;
        10:
            _455 <= _449;
        11:
            _455 <= _450;
        12:
            _455 <= _451;
        13:
            _455 <= _452;
        14:
            _455 <= _453;
        default:
            _455 <= _454;
        endcase
    end
    assign _4348 = _314 & _328;
    assign _4349 = _4348 & f_pkt_wv1;
    assign _2439 = f_pkt_addr1 < _2349;
    assign _2440 = ~ _2439;
    assign _2434 = { gnd,
                     _425 };
    assign _246 = host_pkt1_start;
    assign _2433 = { gnd,
                     _246 };
    assign f_pkt_addr1 = _2433 + _2434;
    assign _2436 = f_pkt_addr1[12:12];
    assign _2437 = ~ _2436;
    assign _248 = host_pkt1_len;
    assign _4716 = 12'b000000000001;
    assign _4717 = _425 + _4716;
    assign _4714 = _425 + _4716;
    assign _4712 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4715 = _4712 ? _4714 : _425;
    assign _2428 = _2426 == _2608;
    assign f_pkt_wr1 = f_rmw_go & _2428;
    assign _4705 = f_pkt_wr1 ? _2295 : f_pkt_wv1;
    assign _4707 = f_pkt_acc1 ? _2297 : _4705;
    assign _4709 = f_spec_we ? _2295 : _4707;
    assign _249 = _4709;
    always @(posedge _400) begin
        if (_398)
            f_pkt_wv1 <= _2295;
        else
            f_pkt_wv1 <= _249;
    end
    assign _2410 = ~ f_pkt_wv1;
    assign _2430 = _2410 | f_pkt_wr1;
    assign _2405 = _314 & _328;
    assign f_pkt_push1 = _1183 & _2405;
    assign _2431 = f_pkt_push1 & _2430;
    assign f_pkt_acc1 = _2431 & _2441;
    assign _4718 = f_pkt_acc1 ? _4717 : _4715;
    assign _4720 = _4711 ? _2624 : _4718;
    assign _250 = _4720;
    always @(posedge _400) begin
        if (_398)
            _425 <= _2624;
        else
            _425 <= _250;
    end
    assign _2432 = _425 < _248;
    assign _2438 = _2432 & _2437;
    assign _2441 = _2438 & _2440;
    assign _4345 = ~ _4344;
    assign _4340 = ~ _4339;
    assign _2307 = _750 | _728;
    assign _4728 = _4711 ? _2297 : _4334;
    assign _4730 = _4726 ? _2295 : _4728;
    assign _251 = _4730;
    always @(posedge _400) begin
        if (_398)
            _4334 <= _2295;
        else
            _4334 <= _251;
    end
    assign _4330 = ~ _328;
    assign _4331 = _314 & _4330;
    assign _4335 = _4331 & _4334;
    assign _4336 = _4335 & _2307;
    assign _4341 = _4336 & _4340;
    assign _4346 = _4341 & _4345;
    assign f_pkt_tx_req1 = _4346 & _2441;
    assign _4693 = f_pkt_tx_req1 | _4349;
    assign _4754 = f_pkt_wr0 ? _2295 : f_pkt_wv0;
    assign _420 = 7'b1000000;
    assign _4734 = _420 < _253;
    assign _253 = host_spec_locs;
    assign _4732 = _253 == _2604;
    assign _4735 = _4732 | _4734;
    assign _4737 = _4735 ? _420 : _253;
    assign _4738 = f_spec_we ? _4737 : _422;
    assign _254 = _4738;
    always @(posedge _400) begin
        if (_398)
            _422 <= _420;
        else
            _422 <= _254;
    end
    assign _2349 = { _422,
                     _3900 };
    assign _2463 = f_pkt_addr0 < _2349;
    assign _2464 = ~ _2463;
    assign _2458 = { gnd,
                     _428 };
    assign _256 = host_pkt0_start;
    assign _2457 = { gnd,
                     _256 };
    assign f_pkt_addr0 = _2457 + _2458;
    assign _2460 = f_pkt_addr0[12:12];
    assign _2461 = ~ _2460;
    assign _258 = host_pkt0_len;
    assign _4744 = _428 + _4716;
    assign _4741 = _428 + _4716;
    assign _4739 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4742 = _4739 ? _4741 : _428;
    assign _4745 = f_pkt_acc0 ? _4744 : _4742;
    assign _4747 = _4529 ? _2624 : _4745;
    assign _259 = _4747;
    always @(posedge _400) begin
        if (_398)
            _428 <= _2624;
        else
            _428 <= _259;
    end
    assign _2456 = _428 < _258;
    assign _2462 = _2456 & _2461;
    assign _2465 = _2462 & _2464;
    assign _4750 = f_pkt_g1 ? _2608 : _2609;
    assign _4752 = f_pkt_g0 ? _3428 : _4750;
    assign _260 = _4752;
    always @(posedge _400) begin
        if (_398)
            _2426 <= _3428;
        else
            _2426 <= _260;
    end
    assign _2452 = _2426 == _3428;
    assign f_pkt_wr0 = f_rmw_go & _2452;
    assign _2450 = ~ f_pkt_wv0;
    assign _2454 = _2450 | f_pkt_wr0;
    assign _2445 = _387 & _385;
    assign f_pkt_push0 = _1070 & _2445;
    assign _2455 = f_pkt_push0 & _2454;
    assign f_pkt_acc0 = _2455 & _2465;
    assign _4756 = f_pkt_acc0 ? _2297 : _4754;
    assign _4758 = f_spec_we ? _2295 : _4756;
    assign _261 = _4758;
    always @(posedge _400) begin
        if (_398)
            f_pkt_wv0 <= _2295;
        else
            f_pkt_wv0 <= _261;
    end
    assign _4325 = _387 & _385;
    assign _4326 = _4325 & f_pkt_wv0;
    assign _4690 = f_pkt_tx_req0 | _4326;
    assign _4691 = ~ _4690;
    assign _4692 = _4306 & _4691;
    assign f_pkt_g1 = _4692 & _4693;
    assign _4759 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4761 = _4711 ? _2295 : _4759;
    assign _4763 = _4726 ? _2295 : _4761;
    assign _262 = _4763;
    always @(posedge _400) begin
        if (_398)
            _4344 <= _2295;
        else
            _4344 <= _262;
    end
    assign _4767 = _4344 ? _455 : _4766;
    assign _263 = _4767;
    always @(posedge _400) begin
        if (_398)
            _4766 <= _434;
        else
            _4766 <= _263;
    end
    assign _264 = _4766;
    assign _4105 = _3917 == _3420;
    assign _4106 = _3914 & _4105;
    assign _4103 = 9'b000000000;
    always @(posedge _400) begin
        if (_398)
            _4107 <= _4103;
        else
            if (_4106)
                _4107 <= _3907;
    end
    assign _4099 = _3917 == _3414;
    assign _4100 = _3914 & _4099;
    always @(posedge _400) begin
        if (_398)
            _4101 <= _4103;
        else
            if (_4100)
                _4101 <= _3907;
    end
    assign _4093 = _3917 == _3408;
    assign _4094 = _3914 & _4093;
    always @(posedge _400) begin
        if (_398)
            _4095 <= _4103;
        else
            if (_4094)
                _4095 <= _3907;
    end
    assign _4087 = _3917 == _3402;
    assign _4088 = _3914 & _4087;
    always @(posedge _400) begin
        if (_398)
            _4089 <= _4103;
        else
            if (_4088)
                _4089 <= _3907;
    end
    assign _4081 = _3917 == _3396;
    assign _4082 = _3914 & _4081;
    always @(posedge _400) begin
        if (_398)
            _4083 <= _4103;
        else
            if (_4082)
                _4083 <= _3907;
    end
    assign _4075 = _3917 == _3390;
    assign _4076 = _3914 & _4075;
    always @(posedge _400) begin
        if (_398)
            _4077 <= _4103;
        else
            if (_4076)
                _4077 <= _3907;
    end
    assign _4069 = _3917 == _3384;
    assign _4070 = _3914 & _4069;
    always @(posedge _400) begin
        if (_398)
            _4071 <= _4103;
        else
            if (_4070)
                _4071 <= _3907;
    end
    assign _4063 = _3917 == _3378;
    assign _4064 = _3914 & _4063;
    always @(posedge _400) begin
        if (_398)
            _4065 <= _4103;
        else
            if (_4064)
                _4065 <= _3907;
    end
    assign _4057 = _3917 == _3372;
    assign _4058 = _3914 & _4057;
    always @(posedge _400) begin
        if (_398)
            _4059 <= _4103;
        else
            if (_4058)
                _4059 <= _3907;
    end
    assign _4051 = _3917 == _3366;
    assign _4052 = _3914 & _4051;
    always @(posedge _400) begin
        if (_398)
            _4053 <= _4103;
        else
            if (_4052)
                _4053 <= _3907;
    end
    assign _4045 = _3917 == _3360;
    assign _4046 = _3914 & _4045;
    always @(posedge _400) begin
        if (_398)
            _4047 <= _4103;
        else
            if (_4046)
                _4047 <= _3907;
    end
    assign _4039 = _3917 == _3354;
    assign _4040 = _3914 & _4039;
    always @(posedge _400) begin
        if (_398)
            _4041 <= _4103;
        else
            if (_4040)
                _4041 <= _3907;
    end
    assign _4033 = _3917 == _3348;
    assign _4034 = _3914 & _4033;
    always @(posedge _400) begin
        if (_398)
            _4035 <= _4103;
        else
            if (_4034)
                _4035 <= _3907;
    end
    assign _4027 = _3917 == _3342;
    assign _4028 = _3914 & _4027;
    always @(posedge _400) begin
        if (_398)
            _4029 <= _4103;
        else
            if (_4028)
                _4029 <= _3907;
    end
    assign _4021 = _3917 == _3336;
    assign _4022 = _3914 & _4021;
    always @(posedge _400) begin
        if (_398)
            _4023 <= _4103;
        else
            if (_4022)
                _4023 <= _3907;
    end
    assign _4015 = _3917 == _3330;
    assign _4016 = _3914 & _4015;
    always @(posedge _400) begin
        if (_398)
            _4017 <= _4103;
        else
            if (_4016)
                _4017 <= _3907;
    end
    assign _4009 = _3917 == _3324;
    assign _4010 = _3914 & _4009;
    always @(posedge _400) begin
        if (_398)
            _4011 <= _4103;
        else
            if (_4010)
                _4011 <= _3907;
    end
    assign _4003 = _3917 == _3318;
    assign _4004 = _3914 & _4003;
    always @(posedge _400) begin
        if (_398)
            _4005 <= _4103;
        else
            if (_4004)
                _4005 <= _3907;
    end
    assign _3997 = _3917 == _3312;
    assign _3998 = _3914 & _3997;
    always @(posedge _400) begin
        if (_398)
            _3999 <= _4103;
        else
            if (_3998)
                _3999 <= _3907;
    end
    assign _3991 = _3917 == _3306;
    assign _3992 = _3914 & _3991;
    always @(posedge _400) begin
        if (_398)
            _3993 <= _4103;
        else
            if (_3992)
                _3993 <= _3907;
    end
    assign _3985 = _3917 == _3300;
    assign _3986 = _3914 & _3985;
    always @(posedge _400) begin
        if (_398)
            _3987 <= _4103;
        else
            if (_3986)
                _3987 <= _3907;
    end
    assign _3979 = _3917 == _3294;
    assign _3980 = _3914 & _3979;
    always @(posedge _400) begin
        if (_398)
            _3981 <= _4103;
        else
            if (_3980)
                _3981 <= _3907;
    end
    assign _3973 = _3917 == _3288;
    assign _3974 = _3914 & _3973;
    always @(posedge _400) begin
        if (_398)
            _3975 <= _4103;
        else
            if (_3974)
                _3975 <= _3907;
    end
    assign _3967 = _3917 == _3282;
    assign _3968 = _3914 & _3967;
    always @(posedge _400) begin
        if (_398)
            _3969 <= _4103;
        else
            if (_3968)
                _3969 <= _3907;
    end
    assign _3961 = _3917 == _3276;
    assign _3962 = _3914 & _3961;
    always @(posedge _400) begin
        if (_398)
            _3963 <= _4103;
        else
            if (_3962)
                _3963 <= _3907;
    end
    assign _3955 = _3917 == _3270;
    assign _3956 = _3914 & _3955;
    always @(posedge _400) begin
        if (_398)
            _3957 <= _4103;
        else
            if (_3956)
                _3957 <= _3907;
    end
    assign _3949 = _3917 == _3264;
    assign _3950 = _3914 & _3949;
    always @(posedge _400) begin
        if (_398)
            _3951 <= _4103;
        else
            if (_3950)
                _3951 <= _3907;
    end
    assign _3943 = _3917 == _3258;
    assign _3944 = _3914 & _3943;
    always @(posedge _400) begin
        if (_398)
            _3945 <= _4103;
        else
            if (_3944)
                _3945 <= _3907;
    end
    assign _3937 = _3917 == _3252;
    assign _3938 = _3914 & _3937;
    always @(posedge _400) begin
        if (_398)
            _3939 <= _4103;
        else
            if (_3938)
                _3939 <= _3907;
    end
    assign _3931 = _3917 == _3246;
    assign _3932 = _3914 & _3931;
    always @(posedge _400) begin
        if (_398)
            _3933 <= _4103;
        else
            if (_3932)
                _3933 <= _3907;
    end
    assign _3925 = _3917 == _2537;
    assign _3926 = _3914 & _3925;
    always @(posedge _400) begin
        if (_398)
            _3927 <= _4103;
        else
            if (_3926)
                _3927 <= _3907;
    end
    assign _4769 = _3917 + _2537;
    assign _4770 = _3914 ? _4769 : _3917;
    assign _265 = _4770;
    always @(posedge _400) begin
        if (_398)
            _3917 <= _2535;
        else
            _3917 <= _265;
    end
    assign _3919 = _3917 == _2535;
    assign _3920 = _3914 & _3919;
    assign f_pkt_pd0 = _1025 ? _4258 : g_byte_0;
    assign _4777 = _1107 & _1186;
    assign _4778 = _4777 ? f_pkt_pd1 : _4775;
    assign _4776 = _4772 ? f_pkt_pd1 : _4775;
    assign _4779 = _1190 ? _4778 : _4776;
    assign _266 = _4779;
    always @(posedge _400) begin
        if (_398)
            _4775 <= _434;
        else
            _4775 <= _266;
    end
    assign f_pkt_pd1 = _1138 ? _4245 : g_byte;
    assign _4901 = _1107 ? _4775 : f_pkt_pd1;
    assign _4848 = _4847 ? f_eng_d : _4784;
    assign _4846 = _4781 ? f_eng_d : _4784;
    assign _4849 = _2187 ? _4848 : _4846;
    assign _267 = _4849;
    always @(posedge _400) begin
        if (_398)
            _4784 <= _434;
        else
            _4784 <= _267;
    end
    assign _4837 = f_rx_sr[0:0];
    assign _4839 = { _4837,
                     _2604 };
    assign _4835 = f_rx_sr[7:7];
    assign _4836 = { _2604,
                     _4835 };
    assign _4840 = f_rx_msb ? _4839 : _4836;
    assign _4830 = f_rx_sr[1:0];
    assign _4832 = { _4830,
                     _3900 };
    assign _4828 = f_rx_sr[7:6];
    assign _4829 = { _3900,
                     _4828 };
    assign _4833 = f_rx_msb ? _4832 : _4829;
    assign _4823 = f_rx_sr[2:0];
    assign _4825 = { _4823,
                     _2535 };
    assign _4821 = f_rx_sr[7:5];
    assign _4822 = { _2535,
                     _4821 };
    assign _4826 = f_rx_msb ? _4825 : _4822;
    assign _4816 = f_rx_sr[3:0];
    assign _4818 = { _4816,
                     _2547 };
    assign _4814 = f_rx_sr[7:4];
    assign _4815 = { _2547,
                     _4814 };
    assign _4819 = f_rx_msb ? _4818 : _4815;
    assign _4809 = f_rx_sr[4:0];
    assign _4811 = { _4809,
                     _671 };
    assign _4807 = f_rx_sr[7:3];
    assign _4808 = { _671,
                     _4807 };
    assign _4812 = f_rx_msb ? _4811 : _4808;
    assign _4802 = f_rx_sr[5:0];
    assign _4804 = { _4802,
                     _3428 };
    assign _4800 = f_rx_sr[7:2];
    assign _4801 = { _3428,
                     _4800 };
    assign _4805 = f_rx_msb ? _4804 : _4801;
    assign _4795 = f_rx_sr[6:0];
    assign _4797 = { _4795,
                     _2295 };
    assign _4793 = f_rx_sr[7:1];
    assign _4794 = { _2295,
                     _4793 };
    assign _4798 = f_rx_msb ? _4797 : _4794;
    assign _4853 = f_a_rx_op == _2609;
    assign _4855 = _4853 ? _2297 : f_rx_msb;
    assign _4851 = f_a_rx_op == _2608;
    assign _4857 = _4851 ? _2295 : _4855;
    assign _4858 = f_act_en ? _4857 : f_rx_msb;
    assign _268 = _4858;
    always @(posedge _400) begin
        if (_398)
            f_rx_msb <= _2295;
        else
            f_rx_msb <= _268;
    end
    assign _4791 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4786 = _2204 - f_rx_n;
    assign _4787 = _4786[2:0];
    always @* begin
        case (_4787)
        0:
            _4841 <= _4791;
        1:
            _4841 <= _4798;
        2:
            _4841 <= _4805;
        3:
            _4841 <= _4812;
        4:
            _4841 <= _4819;
        5:
            _4841 <= _4826;
        6:
            _4841 <= _4833;
        default:
            _4841 <= _4840;
        endcase
    end
    assign _4870 = f_rx_sr[6:0];
    assign _4871 = { _4870,
                     _4867 };
    assign _4868 = f_rx_sr[7:1];
    assign _4866 = _1253[7:7];
    assign _4865 = _1253[6:6];
    assign _4864 = _1253[5:5];
    assign _4863 = _1253[4:4];
    assign _4862 = _1253[3:3];
    assign _4861 = _1253[2:2];
    assign _4860 = _1253[1:1];
    assign _4859 = _1253[0:0];
    always @* begin
        case (_2166)
        0:
            _4867 <= _4859;
        1:
            _4867 <= _4860;
        2:
            _4867 <= _4861;
        3:
            _4867 <= _4862;
        4:
            _4867 <= _4863;
        5:
            _4867 <= _4864;
        6:
            _4867 <= _4865;
        default:
            _4867 <= _4866;
        endcase
    end
    assign _4869 = { _4867,
                     _4868 };
    always @* begin
        case (f_a_rx_op)
        0:
            _4872 <= f_rx_sr;
        1:
            _4872 <= _4869;
        2:
            _4872 <= _4871;
        default:
            _4872 <= f_rx_sr;
        endcase
    end
    assign _4873 = f_act_en ? _4872 : f_rx_sr;
    assign _269 = _4873;
    always @(posedge _400) begin
        if (_398)
            f_rx_sr <= _434;
        else
            f_rx_sr <= _269;
    end
    assign _4842 = f_partial ? _4841 : f_rx_sr;
    always @(posedge _400) begin
        if (_398)
            f_eng_d <= _434;
        else
            f_eng_d <= _4842;
    end
    assign _4847 = _1222 & f_eng_push;
    assign _4898 = _4847 ? _1222 : _2295;
    assign _4780 = ~ _1222;
    assign _4781 = _4780 & f_eng_push;
    assign _4896 = _4781 ? _2297 : _1222;
    assign _4891 = f_rx_n + _3152;
    assign _4888 = f_rx_n == _2204;
    assign _4889 = ~ _4888;
    assign _4892 = _4889 ? _4891 : f_rx_n;
    assign _4884 = f_rx_n + _3152;
    assign _4881 = f_rx_n == _2204;
    assign _4882 = ~ _4881;
    assign _4885 = _4882 ? _4884 : f_rx_n;
    assign _4877 = f_a_rx_op == _2524;
    assign _4879 = _4877 ? _2547 : f_rx_n;
    assign _4875 = f_a_rx_op == _2609;
    assign _4886 = _4875 ? _4885 : _4879;
    assign _4874 = f_a_rx_op == _2608;
    assign _4893 = _4874 ? _4892 : _4886;
    assign _4894 = f_act_en ? _4893 : f_rx_n;
    assign _270 = _4894;
    always @(posedge _400) begin
        if (_398)
            f_rx_n <= _2547;
        else
            f_rx_n <= _270;
    end
    assign _2174 = f_rx_n == _2547;
    assign _2175 = ~ _2174;
    assign _2165 = _1694[102:100];
    assign _2164 = _1688[102:100];
    assign _2163 = _1682[102:100];
    assign _2162 = _1249[102:100];
    always @* begin
        case (f_winner)
        0:
            _2166 <= _2162;
        1:
            _2166 <= _2163;
        2:
            _2166 <= _2164;
        default:
            _2166 <= _2165;
        endcase
    end
    assign _2167 = _2166[0:0];
    assign _2161 = ~ f_entry_now;
    assign f_partial = _2161 & _2167;
    assign _2169 = ~ f_partial;
    assign _2176 = _2169 | _2175;
    assign _2154 = _1694[97:96];
    assign _2153 = _1688[97:96];
    assign _2152 = _1682[97:96];
    assign _2151 = _1249[97:96];
    always @* begin
        case (f_winner)
        0:
            _2155 <= _2151;
        1:
            _2155 <= _2152;
        2:
            _2155 <= _2153;
        default:
            _2155 <= _2154;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3428 : _2155;
    assign _2159 = f_a_rx_op == _2524;
    assign _2160 = f_act_en & _2159;
    assign _2177 = _2160 & _2176;
    always @(posedge _400) begin
        if (_398)
            f_eng_push <= _2295;
        else
            f_eng_push <= _2177;
    end
    assign _2186 = _1222 | f_eng_push;
    assign _2183 = _1107 | _1186;
    assign _2184 = ~ _2183;
    assign _2182 = ~ _1073;
    assign _2185 = _2182 & _2184;
    assign _2187 = _2185 & _2186;
    assign _4899 = _2187 ? _4898 : _4896;
    assign _271 = _4899;
    always @(posedge _400) begin
        if (_398)
            _1222 <= _2295;
        else
            _1222 <= _271;
    end
    assign _4900 = _1222 ? _4784 : f_eng_d;
    assign _4902 = _1190 ? _4901 : _4900;
    assign _4903 = _1073 ? f_pkt_pd0 : _4902;
    assign _272 = _4903;
    assign _273 = _272;
    assign _3906 = { gnd,
                     _273 };
    assign _275 = host_tx_data;
    assign _277 = host_tx_mark;
    assign _3905 = { _277,
                     _275 };
    assign _3907 = _333 ? _3906 : _3905;
    always @(posedge _400) begin
        if (_398)
            _3921 <= _4103;
        else
            if (_3920)
                _3921 <= _3907;
    end
    assign _4909 = _3904 + _2537;
    assign _4906 = ~ f_tx_empty;
    assign _2288 = ~ _328;
    assign _2289 = _314 & _2288;
    assign _2290 = ~ _2289;
    assign _2291 = _2287 & _2290;
    assign _2272 = ~ _385;
    assign _2273 = _387 & _2272;
    assign _2274 = ~ _2273;
    assign _2275 = _2271 & _2274;
    assign _2292 = _2275 | _2291;
    assign _2257 = f_a_tx_op == _2609;
    assign _2252 = _1331[28:27];
    assign _2250 = _1694[95:94];
    assign _2249 = _1688[95:94];
    assign _2248 = _1682[95:94];
    assign _2247 = _1249[95:94];
    always @* begin
        case (f_winner)
        0:
            _2251 <= _2247;
        1:
            _2251 <= _2248;
        2:
            _2251 <= _2249;
        default:
            _2251 <= _2250;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2252 : _2251;
    assign _2255 = f_a_tx_op == _2608;
    assign _2258 = _2255 | _2257;
    assign _4904 = f_act_en & _2258;
    assign _4905 = _4904 | _2292;
    assign _278 = _4905;
    assign _4907 = _278 & _4906;
    assign _4910 = _4907 ? _4909 : _3904;
    assign _279 = _4910;
    always @(posedge _400) begin
        if (_398)
            _3904 <= _2535;
        else
            _3904 <= _279;
    end
    always @* begin
        case (_3904)
        0:
            _4108 <= _3921;
        1:
            _4108 <= _3927;
        2:
            _4108 <= _3933;
        3:
            _4108 <= _3939;
        4:
            _4108 <= _3945;
        5:
            _4108 <= _3951;
        6:
            _4108 <= _3957;
        7:
            _4108 <= _3963;
        8:
            _4108 <= _3969;
        9:
            _4108 <= _3975;
        10:
            _4108 <= _3981;
        11:
            _4108 <= _3987;
        12:
            _4108 <= _3993;
        13:
            _4108 <= _3999;
        14:
            _4108 <= _4005;
        15:
            _4108 <= _4011;
        16:
            _4108 <= _4017;
        17:
            _4108 <= _4023;
        18:
            _4108 <= _4029;
        19:
            _4108 <= _4035;
        20:
            _4108 <= _4041;
        21:
            _4108 <= _4047;
        22:
            _4108 <= _4053;
        23:
            _4108 <= _4059;
        24:
            _4108 <= _4065;
        25:
            _4108 <= _4071;
        26:
            _4108 <= _4077;
        27:
            _4108 <= _4083;
        28:
            _4108 <= _4089;
        29:
            _4108 <= _4095;
        30:
            _4108 <= _4101;
        default:
            _4108 <= _4107;
        endcase
    end
    assign _4109 = _4108[7:0];
    assign _4544 = ~ _328;
    assign _4545 = _314 & _4544;
    assign _4546 = _4545 ? _264 : _4109;
    assign _280 = _4339;
    assign _2284 = ~ _280;
    assign _2282 = ~ _328;
    assign _2283 = _314 & _2282;
    assign _2285 = _2283 ? _2284 : f_tx_empty;
    assign _4548 = _2285 ? _1096 : _4546;
    assign _4243 = g_byte[7:1];
    assign _4244 = { _957,
                     _4243 };
    assign _4241 = g_byte[6:0];
    assign _4242 = { _4241,
                     _957 };
    assign _4245 = _283 ? _4244 : _4242;
    assign _4915 = _1132 ? _4245 : _4914;
    assign _4916 = _1123 ? _4915 : _4914;
    assign _4917 = _1108 ? _4916 : _4914;
    assign _4918 = _966 ? _4914 : _4917;
    assign _4911 = g_data_left ? _4549 : g_byte;
    assign _4912 = _939 ? g_byte : _4911;
    assign _4913 = _1165 ? _4912 : g_byte;
    assign _4914 = _1157 ? _4913 : g_byte;
    assign _4919 = _909 ? _4918 : _4914;
    assign _281 = _4919;
    always @(posedge _400) begin
        if (_398)
            g_byte <= _434;
        else
            g_byte <= _281;
    end
    assign _4549 = _2280 ? _4548 : g_byte;
    assign _4550 = _4549[0:0];
    assign _4558 = { _4550,
                     _4551,
                     _4552,
                     _4553,
                     _4554,
                     _4555,
                     _4556,
                     _4557 };
    assign _283 = host_lane1_lsb_first;
    assign _4559 = _283 ? _4549 : _4558;
    assign _4560 = _4559[0:0];
    assign _4927 = g_bitpos + _712;
    assign _4928 = _1132 ? _4927 : _4925;
    assign _4929 = _1123 ? _4928 : _4925;
    assign _4930 = _1108 ? _4929 : _4925;
    assign _4931 = _966 ? _4925 : _4930;
    assign _4921 = g_bitpos + _712;
    assign _4922 = g_data_left ? _4921 : g_bitpos;
    assign _4923 = _939 ? g_bitpos : _4922;
    assign _4924 = _1165 ? _4923 : g_bitpos;
    assign _4925 = _1157 ? _4924 : g_bitpos;
    assign _4932 = _909 ? _4931 : _4925;
    assign _4934 = _723 ? _671 : _4932;
    assign _284 = _4934;
    always @(posedge _400) begin
        if (_398)
            g_bitpos <= _671;
        else
            g_bitpos <= _284;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4568 <= _4560;
        1:
            _4568 <= _4561;
        2:
            _4568 <= _4562;
        3:
            _4568 <= _4563;
        4:
            _4568 <= _4564;
        5:
            _4568 <= _4565;
        6:
            _4568 <= _4566;
        default:
            _4568 <= _4567;
        endcase
    end
    assign _286 = host_lane1_crc_inv;
    assign _288 = host_lane1_init;
    assign _4987 = g_crc[30:0];
    assign _4989 = { _4987,
                     _2295 };
    assign _4980 = g_crc[31:31];
    assign _4981 = _957 ^ _4980;
    assign _4983 = _4981 ? _297 : _2652;
    assign _4977 = g_crc[30:0];
    assign _4979 = { _4977,
                     _2295 };
    assign _4984 = _4979 ^ _4983;
    assign _290 = host_lane1_len_pos;
    assign _4973 = g_cnt[5:0];
    assign _4974 = _4973 < _290;
    assign _4975 = ~ _4974;
    assign _4968 = g_cnt[15:6];
    assign _4970 = _4968 == _2576;
    assign _4971 = ~ _4970;
    assign _292 = host_lane1_crc_resid;
    assign _4967 = ~ _292;
    assign _4972 = _4967 | _4971;
    assign _4976 = _4972 | _4975;
    assign _4985 = _4976 ? _4984 : _4966;
    assign _4986 = _1123 ? _4985 : _4966;
    assign _294 = host_lane1_crc_width;
    assign _4944 = g_left - _3790;
    assign _4945 = _3767 ? _4944 : _4942;
    assign _4946 = _1108 ? _4945 : _4942;
    assign _4947 = _966 ? _4942 : _4946;
    assign _4938 = g_left - _3790;
    assign _4939 = g_data_left ? g_left : _4938;
    assign _4940 = _939 ? g_left : _4939;
    assign _4941 = _1165 ? _4940 : g_left;
    assign _4942 = _1157 ? _4941 : g_left;
    assign _4948 = _909 ? _4947 : _4942;
    assign _4949 = _4936 ? _294 : _4948;
    assign _4951 = _723 ? _3900 : _4949;
    assign _295 = _4951;
    always @(posedge _400) begin
        if (_398)
            g_left <= _3900;
        else
            g_left <= _295;
    end
    assign _1163 = g_left == _3900;
    assign _1164 = ~ _1163;
    assign _3765 = ~ g_data_left;
    assign _3764 = _909 & _1108;
    assign _3766 = _3764 & _3765;
    assign _3767 = _3766 & _1164;
    assign _4990 = _3767 ? _4989 : _4986;
    assign _1108 = ~ _939;
    assign _4991 = _1108 ? _4990 : _4966;
    assign _4992 = _966 ? _4966 : _4991;
    assign _297 = host_lane1_poly;
    assign _4958 = g_crc[31:31];
    assign _4959 = _4570 ^ _4958;
    assign _4961 = _4959 ? _297 : _2652;
    assign _4955 = g_crc[30:0];
    assign _4957 = { _4955,
                     _2295 };
    assign _4962 = _4957 ^ _4961;
    assign _4952 = g_crc[30:0];
    assign _4954 = { _4952,
                     _2295 };
    assign _4963 = g_data_left ? _4962 : _4954;
    assign _4964 = _939 ? g_crc : _4963;
    assign _4965 = _1165 ? _4964 : g_crc;
    assign _4966 = _1157 ? _4965 : g_crc;
    assign _4993 = _909 ? _4992 : _4966;
    assign _4994 = _723 ? _288 : _4993;
    assign _4996 = _721 ? _2652 : _4994;
    assign _298 = _4996;
    always @(posedge _400) begin
        if (_398)
            g_crc <= _2652;
        else
            g_crc <= _298;
    end
    assign _3771 = g_crc[31:31];
    assign _3772 = _3771 ^ _286;
    assign _4569 = g_data_left ? _4568 : _3772;
    assign _4570 = _939 ? _963 : _4569;
    assign _4997 = _1165 ? _4570 : g_last;
    assign _4998 = _1157 ? _4997 : g_last;
    assign _5000 = _909 ? _4999 : _4998;
    assign _5002 = _723 ? _2297 : _5000;
    assign _299 = _5002;
    always @(posedge _400) begin
        if (_398)
            g_last <= vdd;
        else
            g_last <= _299;
    end
    assign _962 = ~ g_last;
    assign _959 = _306 == _2608;
    assign _963 = _959 ? _962 : gnd;
    assign _5004 = _322 == _2608;
    assign _5005 = _5004 ? _741 : g_prev;
    assign _5006 = _909 ? _5005 : g_prev;
    assign _5008 = _723 ? _2297 : _5006;
    assign _300 = _5008;
    always @(posedge _400) begin
        if (_398)
            g_prev <= vdd;
        else
            g_prev <= _300;
    end
    assign _956 = _741 == g_prev;
    assign _5009 = _838 ? _741 : _952;
    assign _5010 = _909 ? _952 : _5009;
    assign _301 = _5010;
    always @(posedge _400) begin
        if (_398)
            _952 <= _2295;
        else
            _952 <= _301;
    end
    assign _948 = ~ _838;
    assign _5012 = _838 ? _2297 : _946;
    assign _5014 = _909 ? _2295 : _5012;
    assign _5016 = _723 ? _2295 : _5014;
    assign _302 = _5016;
    always @(posedge _400) begin
        if (_398)
            _946 <= _2295;
        else
            _946 <= _302;
    end
    assign _942 = ~ _324;
    assign _943 = _752 & _942;
    assign _947 = _943 & _946;
    assign _949 = _947 & _948;
    assign _953 = _949 ? _952 : _741;
    assign _941 = _322 == _2608;
    assign _957 = _941 ? _956 : _953;
    assign _964 = _957 == _963;
    assign _965 = ~ _964;
    assign _966 = _939 & _965;
    assign _5027 = _966 ? _5022 : _5026;
    assign _5018 = g_cnt + _5618;
    assign _5019 = g_data_left ? _5018 : g_cnt;
    assign _5020 = _939 ? g_cnt : _5019;
    assign _5021 = _1165 ? _5020 : g_cnt;
    assign _5022 = _1157 ? _5021 : g_cnt;
    assign _5028 = _909 ? _5027 : _5022;
    assign _5030 = _723 ? _2125 : _5028;
    assign _303 = _5030;
    always @(posedge _400) begin
        if (_398)
            g_cnt <= _2125;
        else
            g_cnt <= _303;
    end
    assign g_data_left = g_cnt < _1121;
    assign _1158 = _939 | g_data_left;
    assign _1165 = _1158 | _1164;
    assign _5047 = _1165 ? _5046 : g_run;
    assign _5048 = _1157 ? _5047 : g_run;
    assign _5066 = _909 ? _5065 : _5048;
    assign _5068 = _723 ? _671 : _5066;
    assign _304 = _5068;
    always @(posedge _400) begin
        if (_398)
            g_run <= _671;
        else
            g_run <= _304;
    end
    assign _938 = g_run == _231;
    assign _306 = host_lane1_stuff;
    assign _933 = _306 == _3428;
    assign _934 = ~ _933;
    assign _939 = _934 & _938;
    assign _2276 = ~ _939;
    assign _2277 = _2276 & g_data_left;
    assign _2280 = _2277 & _2279;
    assign _905 = ~ _899;
    assign _906 = _902 & _905;
    always @(posedge _400) begin
        if (_398)
            _902 <= _2295;
        else
            _902 <= _899;
    end
    assign _903 = ~ _902;
    assign _895 = _470[7:7];
    assign _894 = _470[6:6];
    assign _893 = _470[5:5];
    assign _892 = _470[4:4];
    assign _891 = _470[3:3];
    assign _890 = _470[2:2];
    assign _889 = _470[1:1];
    assign _888 = _470[0:0];
    assign _308 = host_lane1_clk_pin;
    always @* begin
        case (_308)
        0:
            _896 <= _888;
        1:
            _896 <= _889;
        2:
            _896 <= _890;
        3:
            _896 <= _891;
        4:
            _896 <= _892;
        5:
            _896 <= _893;
        6:
            _896 <= _894;
        default:
            _896 <= _895;
        endcase
    end
    always @(posedge _400) begin
        if (_398)
            _899 <= _2295;
        else
            _899 <= _896;
    end
    assign _904 = _899 & _903;
    assign _310 = host_lane1_clk_edge;
    assign _907 = _310 ? _906 : _904;
    assign _1153 = g_ph == _2125;
    assign _863 = _838 & _862;
    assign _864 = _863 & g_hoff;
    assign _1150 = ~ _864;
    assign _1149 = ~ _858;
    assign _1151 = _1149 & _1150;
    assign _1154 = _1151 & _1153;
    assign _1155 = _755 ? vdd : _1154;
    assign _1156 = _324 ? _907 : _1155;
    assign _1147 = ~ _328;
    assign _1146 = _728 | _1145;
    assign _1148 = _1146 & _1147;
    assign _1157 = _1148 & _1156;
    assign _2281 = _1157 & _2280;
    assign _2287 = _2281 & _2286;
    assign _5069 = ~ _328;
    assign _5070 = _314 & _5069;
    assign _5071 = _5070 & _2287;
    assign _5075 = _5071 ? _2295 : _5073;
    assign _4711 = _382 == _2359;
    assign _5077 = _4711 ? _2295 : _5075;
    assign _4724 = _382 == _674;
    assign _4722 = _382 == _2358;
    assign _4725 = _4722 | _4724;
    assign _4726 = _4725 | _407;
    assign _5079 = _4726 ? _2295 : _5077;
    assign _311 = _5079;
    always @(posedge _400) begin
        if (_398)
            _4339 <= _2295;
        else
            _4339 <= _311;
    end
    assign _5081 = _4339 | _5080;
    assign _312 = _5081;
    assign _1142 = ~ _328;
    assign _314 = host_pkt1_en;
    assign _1143 = _314 & _1142;
    assign _1144 = _750 & _1143;
    assign _1145 = _1144 & _312;
    assign _4598 = _750 & _748;
    assign _4597 = _728 | _758;
    assign _4599 = _4597 | _4598;
    assign _4600 = _4599 | _1145;
    assign _4602 = _4600 & _4601;
    assign _5092 = _4602 ? _5091 : g_ph;
    assign _5094 = _723 ? _2125 : _5092;
    assign _315 = _5094;
    always @(posedge _400) begin
        if (_398)
            g_ph <= _2125;
        else
            g_ph <= _315;
    end
    assign _859 = g_ph < _844;
    assign _789 = _525[7:7];
    assign _788 = _525[6:6];
    assign _787 = _525[5:5];
    assign _786 = _525[4:4];
    assign _785 = _525[3:3];
    assign _784 = _525[2:2];
    assign _783 = _525[1:1];
    assign _782 = _525[0:0];
    always @* begin
        case (_320)
        0:
            _790 <= _782;
        1:
            _790 <= _783;
        2:
            _790 <= _784;
        3:
            _790 <= _785;
        4:
            _790 <= _786;
        5:
            _790 <= _787;
        6:
            _790 <= _788;
        default:
            _790 <= _789;
        endcase
    end
    always @(posedge _400) begin
        if (_398)
            _793 <= _2295;
        else
            _793 <= _790;
    end
    assign _794 = _793 == _741;
    assign _813 = ~ g_hoff;
    assign _814 = _813 & _794;
    assign _862 = _814 ? _861 : _859;
    assign _853 = _818[17:0];
    assign _851 = _818[18:18];
    assign _852 = ~ _851;
    assign _854 = { _852,
                    _853 };
    assign _849 = _846[17:0];
    assign _840 = _318[15:1];
    assign _841 = { _2295,
                    _840 };
    always @(posedge _400) begin
        if (_398)
            _844 <= _2125;
        else
            _844 <= _841;
    end
    assign _846 = { gnd,
                    _844,
                    _2608 };
    assign _847 = _846[18:18];
    assign _848 = ~ _847;
    assign _850 = { _848,
                    _849 };
    assign _855 = _850 < _854;
    assign _5095 = _855 | _862;
    assign _5096 = _838 & _5095;
    assign _5101 = _5096 ? _5100 : _5099;
    assign _5103 = _723 ? _2295 : _5101;
    assign _316 = _5103;
    always @(posedge _400) begin
        if (_398)
            g_hoff <= _2295;
        else
            g_hoff <= _316;
    end
    assign _796 = g_hoff & _795;
    assign _812 = _796 ? _811 : _810;
    assign _818 = { _812,
                    _817,
                    vdd };
    assign _819 = _818[18:18];
    assign _820 = ~ _819;
    assign _822 = { _820,
                    _821 };
    assign _777 = _774[17:0];
    assign _770 = { _671,
                    _318 };
    assign _318 = host_lane1_div_int;
    assign _763 = _318[15:1];
    assign _764 = { _2295,
                    _763 };
    assign _765 = { _671,
                    _764 };
    assign _766 = _765[16:0];
    assign _768 = { _766,
                    _3428 };
    assign _771 = _768 - _770;
    always @(posedge _400) begin
        if (_398)
            _774 <= _575;
        else
            _774 <= _771;
    end
    assign _775 = _774[18:18];
    assign _776 = ~ _775;
    assign _778 = { _776,
                    _777 };
    assign _823 = _778 < _822;
    assign _837 = _823 & _836;
    assign _758 = g_mode == _2524;
    assign _759 = _728 | _758;
    assign _756 = _748 & _752;
    assign _760 = _756 & _759;
    assign _838 = _760 & _837;
    assign _856 = _838 & _855;
    assign _858 = _856 & _857;
    assign _884 = _858 ? _883 : _882;
    assign _752 = _322 == _2609;
    assign _753 = ~ _752;
    assign _750 = g_mode == _2608;
    assign _754 = _750 | _753;
    assign _747 = ~ _324;
    always @(posedge _400) begin
        if (_398)
            _744 <= _2295;
        else
            _744 <= _741;
    end
    assign _737 = _470[7:7];
    assign _736 = _470[6:6];
    assign _735 = _470[5:5];
    assign _734 = _470[4:4];
    assign _733 = _470[3:3];
    assign _732 = _470[2:2];
    assign _731 = _470[1:1];
    assign _730 = _470[0:0];
    assign _320 = host_lane1_data_pin;
    always @* begin
        case (_320)
        0:
            _738 <= _730;
        1:
            _738 <= _731;
        2:
            _738 <= _732;
        3:
            _738 <= _733;
        4:
            _738 <= _734;
        5:
            _738 <= _735;
        6:
            _738 <= _736;
        default:
            _738 <= _737;
        endcase
    end
    always @(posedge _400) begin
        if (_398)
            _741 <= _2295;
        else
            _741 <= _738;
    end
    assign _745 = _741 ^ _744;
    assign _746 = _328 & _745;
    assign _748 = _746 & _747;
    assign _755 = _748 & _754;
    assign _887 = _755 ? _886 : _884;
    assign _908 = _324 ? _907 : _887;
    assign _322 = host_lane1_code;
    assign _916 = _322 == _2609;
    assign _917 = ~ _916;
    assign _324 = host_lane1_clk_pin_en;
    assign _913 = ~ _324;
    assign _326 = host_lane1_readback;
    assign _328 = host_lane1_dir;
    assign _910 = ~ _328;
    assign _911 = _728 & _910;
    assign _912 = _911 & _326;
    assign _914 = _912 & _913;
    assign _918 = _914 & _917;
    assign _919 = _918 & _908;
    assign _924 = _919 & _923;
    assign _5113 = _924 ? _3428 : _5111;
    assign _5165 = _909 ? _5164 : _5113;
    assign _1140 = _382 == _2358;
    assign _5167 = _1140 ? _3428 : _5165;
    assign _4936 = _382 == _2357;
    assign _5174 = _4936 ? _5173 : _5167;
    assign _723 = _382 == _2359;
    assign _5181 = _723 ? _5180 : _5174;
    assign _720 = _382 == _674;
    assign _721 = _720 | _407;
    assign _5183 = _721 ? _3428 : _5181;
    assign _329 = _5183;
    always @(posedge _400) begin
        if (_398)
            g_mode <= _3428;
        else
            g_mode <= _329;
    end
    assign _728 = g_mode == _2609;
    assign _729 = _728 & _328;
    assign _909 = _729 & _908;
    assign _1109 = _909 & _1108;
    assign _1123 = _1109 & g_data_left;
    assign _1132 = _1123 & _1131;
    assign _1138 = _1132 & _1137;
    assign _1183 = _1138 | _1182;
    assign _1186 = _1183 & _1185;
    assign _4771 = ~ _1107;
    assign _4772 = _4771 & _1186;
    assign _5185 = _4772 ? _2297 : _1107;
    assign _5188 = _1190 ? _5187 : _5185;
    assign _330 = _5188;
    always @(posedge _400) begin
        if (_398)
            _1107 <= _2295;
        else
            _1107 <= _330;
    end
    assign _1189 = _1107 | _1186;
    assign _1188 = ~ _1073;
    assign _1190 = _1188 & _1189;
    assign _1071 = _387 & _385;
    assign _1072 = ~ _1071;
    assign _1065 = ~ _1025;
    assign _1059 = g_bitpos_0 + _712;
    assign _1054 = ~ _684;
    assign g_tx_bit_0 = _1044 & _1052;
    assign _1055 = g_tx_bit_0 & _1054;
    assign _1056 = _1055 & g_data_left_0;
    assign _1057 = _1019 | _1056;
    assign _1060 = _1057 ? _1059 : g_bitpos_0;
    assign _1062 = _1060 == _671;
    assign _1063 = ~ _1062;
    assign _1028 = _1027 & _385;
    assign _1064 = _1028 & _1063;
    assign _1066 = _1064 & _1065;
    always @(posedge _400) begin
        if (_398)
            _1069 <= _2295;
        else
            _1069 <= _1066;
    end
    assign _1024 = g_bitpos_0 == _2357;
    assign _1025 = _1019 & _1024;
    assign _1070 = _1025 | _1069;
    assign _1073 = _1070 & _1072;
    assign _3888 = _1073 | _1190;
    assign _332 = host_rx_to_tx;
    assign _3889 = _332 & _3888;
    assign _333 = _3889;
    assign _3912 = _333 | _3911;
    assign _3914 = _3912 & _3913;
    assign _5189 = _3914 ^ _4907;
    assign _5195 = _5189 ? _5194 : _334;
    always @(posedge _400) begin
        if (_398)
            _5198 <= _3900;
        else
            _5198 <= _5195;
    end
    assign _334 = _5198;
    assign f_tx_empty = _334 == _3900;
    assign _2266 = ~ _385;
    assign _2267 = _387 & _2266;
    assign _2269 = _2267 ? _2268 : f_tx_empty;
    assign _4380 = _2269 ? _1096 : _4378;
    assign _4256 = g_byte_0[7:1];
    assign _4257 = { _702,
                     _4256 };
    assign _4254 = g_byte_0[6:0];
    assign _4255 = { _4254,
                     _702 };
    assign _4258 = _337 ? _4257 : _4255;
    assign _5203 = _1019 ? _4258 : _5202;
    assign _5204 = _1010 ? _5203 : _5202;
    assign _5205 = _995 ? _5204 : _5202;
    assign _5206 = _711 ? _5202 : _5205;
    assign _5199 = g_data_left_0 ? _4381 : g_byte_0;
    assign _5200 = _684 ? g_byte_0 : _5199;
    assign _5201 = _1052 ? _5200 : g_byte_0;
    assign _5202 = _1044 ? _5201 : g_byte_0;
    assign _5207 = _654 ? _5206 : _5202;
    assign _335 = _5207;
    always @(posedge _400) begin
        if (_398)
            g_byte_0 <= _434;
        else
            g_byte_0 <= _335;
    end
    assign _4381 = _2264 ? _4380 : g_byte_0;
    assign _4382 = _4381[0:0];
    assign _4390 = { _4382,
                     _4383,
                     _4384,
                     _4385,
                     _4386,
                     _4387,
                     _4388,
                     _4389 };
    assign _337 = host_lane0_lsb_first;
    assign _4391 = _337 ? _4381 : _4390;
    assign _4392 = _4391[0:0];
    assign _5215 = g_bitpos_0 + _712;
    assign _339 = host_lane0_skip;
    assign _1015 = g_cnt_0[5:0];
    assign _1016 = _1015 < _339;
    assign _1017 = ~ _1016;
    assign _1011 = g_cnt_0[15:6];
    assign _1013 = _1011 == _2576;
    assign _1014 = ~ _1013;
    assign _1018 = _1014 | _1017;
    assign _1019 = _1010 & _1018;
    assign _5216 = _1019 ? _5215 : _5213;
    assign _5217 = _1010 ? _5216 : _5213;
    assign _5218 = _995 ? _5217 : _5213;
    assign _5219 = _711 ? _5213 : _5218;
    assign _5209 = g_bitpos_0 + _712;
    assign _5210 = g_data_left_0 ? _5209 : g_bitpos_0;
    assign _5211 = _684 ? g_bitpos_0 : _5210;
    assign _5212 = _1052 ? _5211 : g_bitpos_0;
    assign _5213 = _1044 ? _5212 : g_bitpos_0;
    assign _5220 = _654 ? _5219 : _5213;
    assign _5222 = _461 ? _671 : _5220;
    assign _340 = _5222;
    always @(posedge _400) begin
        if (_398)
            g_bitpos_0 <= _671;
        else
            g_bitpos_0 <= _340;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4400 <= _4392;
        1:
            _4400 <= _4393;
        2:
            _4400 <= _4394;
        3:
            _4400 <= _4395;
        4:
            _4400 <= _4396;
        5:
            _4400 <= _4397;
        6:
            _4400 <= _4398;
        default:
            _4400 <= _4399;
        endcase
    end
    assign _342 = host_lane0_crc_inv;
    assign _344 = host_lane0_init;
    assign _5275 = g_crc_0[30:0];
    assign _5277 = { _5275,
                     _2295 };
    assign _5268 = g_crc_0[31:31];
    assign _5269 = _702 ^ _5268;
    assign _5271 = _5269 ? _353 : _2652;
    assign _5265 = g_crc_0[30:0];
    assign _5267 = { _5265,
                     _2295 };
    assign _5272 = _5267 ^ _5271;
    assign _346 = host_lane0_len_pos;
    assign _5261 = g_cnt_0[5:0];
    assign _5262 = _5261 < _346;
    assign _5263 = ~ _5262;
    assign _5256 = g_cnt_0[15:6];
    assign _5258 = _5256 == _2576;
    assign _5259 = ~ _5258;
    assign _348 = host_lane0_crc_resid;
    assign _5255 = ~ _348;
    assign _5260 = _5255 | _5259;
    assign _5264 = _5260 | _5263;
    assign _5273 = _5264 ? _5272 : _5254;
    assign _996 = _654 & _995;
    assign _1010 = _996 & g_data_left_0;
    assign _5274 = _1010 ? _5273 : _5254;
    assign _350 = host_lane0_crc_width;
    assign _5232 = g_left_0 - _3790;
    assign _5233 = _3843 ? _5232 : _5230;
    assign _5234 = _995 ? _5233 : _5230;
    assign _5235 = _711 ? _5230 : _5234;
    assign _5226 = g_left_0 - _3790;
    assign _5227 = g_data_left_0 ? g_left_0 : _5226;
    assign _5228 = _684 ? g_left_0 : _5227;
    assign _5229 = _1052 ? _5228 : g_left_0;
    assign _5230 = _1044 ? _5229 : g_left_0;
    assign _5236 = _654 ? _5235 : _5230;
    assign _5237 = _5224 ? _350 : _5236;
    assign _5239 = _461 ? _3900 : _5237;
    assign _351 = _5239;
    always @(posedge _400) begin
        if (_398)
            g_left_0 <= _3900;
        else
            g_left_0 <= _351;
    end
    assign _1050 = g_left_0 == _3900;
    assign _1051 = ~ _1050;
    assign _3841 = ~ g_data_left_0;
    assign _3840 = _654 & _995;
    assign _3842 = _3840 & _3841;
    assign _3843 = _3842 & _1051;
    assign _5278 = _3843 ? _5277 : _5274;
    assign _995 = ~ _684;
    assign _5279 = _995 ? _5278 : _5254;
    assign _5280 = _711 ? _5254 : _5279;
    assign _353 = host_lane0_poly;
    assign _5246 = g_crc_0[31:31];
    assign _5247 = _4402 ^ _5246;
    assign _5249 = _5247 ? _353 : _2652;
    assign _5243 = g_crc_0[30:0];
    assign _5245 = { _5243,
                     _2295 };
    assign _5250 = _5245 ^ _5249;
    assign _5240 = g_crc_0[30:0];
    assign _5242 = { _5240,
                     _2295 };
    assign _5251 = g_data_left_0 ? _5250 : _5242;
    assign _5252 = _684 ? g_crc_0 : _5251;
    assign _5253 = _1052 ? _5252 : g_crc_0;
    assign _5254 = _1044 ? _5253 : g_crc_0;
    assign _5281 = _654 ? _5280 : _5254;
    assign _5282 = _461 ? _344 : _5281;
    assign _5284 = _459 ? _2652 : _5282;
    assign _354 = _5284;
    always @(posedge _400) begin
        if (_398)
            g_crc_0 <= _2652;
        else
            g_crc_0 <= _354;
    end
    assign _3847 = g_crc_0[31:31];
    assign _3848 = _3847 ^ _342;
    assign _4401 = g_data_left_0 ? _4400 : _3848;
    assign _4402 = _684 ? _708 : _4401;
    assign _5285 = _1052 ? _4402 : g_last_0;
    assign _5286 = _1044 ? _5285 : g_last_0;
    assign _5288 = _654 ? _5287 : _5286;
    assign _5290 = _461 ? _2297 : _5288;
    assign _355 = _5290;
    always @(posedge _400) begin
        if (_398)
            g_last_0 <= vdd;
        else
            g_last_0 <= _355;
    end
    assign _707 = ~ g_last_0;
    assign _704 = _362 == _2608;
    assign _708 = _704 ? _707 : gnd;
    assign _5292 = _376 == _2608;
    assign _5293 = _5292 ? _482 : g_prev_0;
    assign _5294 = _654 ? _5293 : g_prev_0;
    assign _5296 = _461 ? _2297 : _5294;
    assign _356 = _5296;
    always @(posedge _400) begin
        if (_398)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _356;
    end
    assign _701 = _482 == g_prev_0;
    assign _5297 = _583 ? _482 : _697;
    assign _5298 = _654 ? _697 : _5297;
    assign _357 = _5298;
    always @(posedge _400) begin
        if (_398)
            _697 <= _2295;
        else
            _697 <= _357;
    end
    assign _693 = ~ _583;
    assign _5300 = _583 ? _2297 : _691;
    assign _5302 = _654 ? _2295 : _5300;
    assign _5304 = _461 ? _2295 : _5302;
    assign _358 = _5304;
    always @(posedge _400) begin
        if (_398)
            _691 <= _2295;
        else
            _691 <= _358;
    end
    assign _687 = ~ _380;
    assign _688 = _493 & _687;
    assign _692 = _688 & _691;
    assign _694 = _692 & _693;
    assign _698 = _694 ? _697 : _482;
    assign _686 = _376 == _2608;
    assign _702 = _686 ? _701 : _698;
    assign _709 = _702 == _708;
    assign _710 = ~ _709;
    assign _711 = _684 & _710;
    assign _5315 = _711 ? _5310 : _5314;
    assign _5306 = g_cnt_0 + _5618;
    assign _5307 = g_data_left_0 ? _5306 : g_cnt_0;
    assign _5308 = _684 ? g_cnt_0 : _5307;
    assign _5309 = _1052 ? _5308 : g_cnt_0;
    assign _5310 = _1044 ? _5309 : g_cnt_0;
    assign _5316 = _654 ? _5315 : _5310;
    assign _5318 = _461 ? _2125 : _5316;
    assign _359 = _5318;
    always @(posedge _400) begin
        if (_398)
            g_cnt_0 <= _2125;
        else
            g_cnt_0 <= _359;
    end
    assign g_data_left_0 = g_cnt_0 < _1008;
    assign _1045 = _684 | g_data_left_0;
    assign _1052 = _1045 | _1051;
    assign _5335 = _1052 ? _5334 : g_run_0;
    assign _5336 = _1044 ? _5335 : g_run_0;
    assign _5354 = _654 ? _5353 : _5336;
    assign _5356 = _461 ? _671 : _5354;
    assign _360 = _5356;
    always @(posedge _400) begin
        if (_398)
            g_run_0 <= _671;
        else
            g_run_0 <= _360;
    end
    assign _683 = g_run_0 == _207;
    assign _362 = host_lane0_stuff;
    assign _678 = _362 == _3428;
    assign _679 = ~ _678;
    assign _684 = _679 & _683;
    assign _2260 = ~ _684;
    assign _2261 = _2260 & g_data_left_0;
    assign _2264 = _2261 & _2263;
    assign _650 = ~ _644;
    assign _651 = _647 & _650;
    always @(posedge _400) begin
        if (_398)
            _647 <= _2295;
        else
            _647 <= _644;
    end
    assign _648 = ~ _647;
    assign _640 = _470[7:7];
    assign _639 = _470[6:6];
    assign _638 = _470[5:5];
    assign _637 = _470[4:4];
    assign _636 = _470[3:3];
    assign _635 = _470[2:2];
    assign _634 = _470[1:1];
    assign _633 = _470[0:0];
    assign _364 = host_lane0_clk_pin;
    always @* begin
        case (_364)
        0:
            _641 <= _633;
        1:
            _641 <= _634;
        2:
            _641 <= _635;
        3:
            _641 <= _636;
        4:
            _641 <= _637;
        5:
            _641 <= _638;
        6:
            _641 <= _639;
        default:
            _641 <= _640;
        endcase
    end
    always @(posedge _400) begin
        if (_398)
            _644 <= _2295;
        else
            _644 <= _641;
    end
    assign _649 = _644 & _648;
    assign _366 = host_lane0_clk_edge;
    assign _652 = _366 ? _651 : _649;
    assign _1040 = g_ph_0 == _2125;
    assign _608 = _583 & _607;
    assign _609 = _608 & g_hoff_0;
    assign _1037 = ~ _609;
    assign _1036 = ~ _603;
    assign _1038 = _1036 & _1037;
    assign _1041 = _1038 & _1040;
    assign _1042 = _496 ? vdd : _1041;
    assign _1043 = _380 ? _652 : _1042;
    assign _1034 = ~ _385;
    assign _1033 = _466 | _1032;
    assign _1035 = _1033 & _1034;
    assign _1044 = _1035 & _1043;
    assign _2265 = _1044 & _2264;
    assign _2271 = _2265 & _2270;
    assign _5357 = ~ _385;
    assign _5358 = _387 & _5357;
    assign _5359 = _5358 & _2271;
    assign _5363 = _5359 ? _2295 : _5361;
    assign _5365 = _4529 ? _2295 : _5363;
    assign _5367 = _4527 ? _2295 : _5365;
    assign _367 = _5367;
    always @(posedge _400) begin
        if (_398)
            _4316 <= _2295;
        else
            _4316 <= _367;
    end
    assign _5369 = _4316 | _5368;
    assign _368 = _5369;
    assign _1029 = ~ _385;
    assign _1030 = _387 & _1029;
    assign _1031 = _491 & _1030;
    assign _1032 = _1031 & _368;
    assign _4430 = _491 & _489;
    assign _4429 = _466 | _499;
    assign _4431 = _4429 | _4430;
    assign _4432 = _4431 | _1032;
    assign _4434 = _4432 & _4433;
    assign _5380 = _4434 ? _5379 : g_ph_0;
    assign _5382 = _461 ? _2125 : _5380;
    assign _369 = _5382;
    always @(posedge _400) begin
        if (_398)
            g_ph_0 <= _2125;
        else
            g_ph_0 <= _369;
    end
    assign _604 = g_ph_0 < _589;
    assign _533 = _525[7:7];
    assign _532 = _525[6:6];
    assign _531 = _525[5:5];
    assign _530 = _525[4:4];
    assign _529 = _525[3:3];
    assign _528 = _525[2:2];
    assign _527 = _525[1:1];
    assign _371 = pins_hn;
    always @(posedge _400) begin
        if (_398)
            _525 <= _434;
        else
            _525 <= _371;
    end
    assign _526 = _525[0:0];
    always @* begin
        case (_378)
        0:
            _534 <= _526;
        1:
            _534 <= _527;
        2:
            _534 <= _528;
        3:
            _534 <= _529;
        4:
            _534 <= _530;
        5:
            _534 <= _531;
        6:
            _534 <= _532;
        default:
            _534 <= _533;
        endcase
    end
    always @(posedge _400) begin
        if (_398)
            _537 <= _2295;
        else
            _537 <= _534;
    end
    assign _538 = _537 == _482;
    assign _558 = ~ g_hoff_0;
    assign _559 = _558 & _538;
    assign _607 = _559 ? _606 : _604;
    assign _598 = _563[17:0];
    assign _596 = _563[18:18];
    assign _597 = ~ _596;
    assign _599 = { _597,
                    _598 };
    assign _594 = _591[17:0];
    assign _585 = _374[15:1];
    assign _586 = { _2295,
                    _585 };
    always @(posedge _400) begin
        if (_398)
            _589 <= _2125;
        else
            _589 <= _586;
    end
    assign gnd = 1'b0;
    assign _591 = { gnd,
                    _589,
                    _2608 };
    assign _592 = _591[18:18];
    assign _593 = ~ _592;
    assign _595 = { _593,
                    _594 };
    assign _600 = _595 < _599;
    assign _5383 = _600 | _607;
    assign _5384 = _583 & _5383;
    assign _5389 = _5384 ? _5388 : _5387;
    assign _5391 = _461 ? _2295 : _5389;
    assign _372 = _5391;
    always @(posedge _400) begin
        if (_398)
            g_hoff_0 <= _2295;
        else
            g_hoff_0 <= _372;
    end
    assign _540 = g_hoff_0 & _539;
    assign _557 = _540 ? _556 : _555;
    assign _563 = { _557,
                    _562,
                    vdd };
    assign _564 = _563[18:18];
    assign _565 = ~ _564;
    assign _567 = { _565,
                    _566 };
    assign _518 = _515[17:0];
    assign _511 = { _671,
                    _374 };
    assign _374 = host_lane0_div_int;
    assign _504 = _374[15:1];
    assign _505 = { _2295,
                    _504 };
    assign _506 = { _671,
                    _505 };
    assign _507 = _506[16:0];
    assign _509 = { _507,
                    _3428 };
    assign _512 = _509 - _511;
    always @(posedge _400) begin
        if (_398)
            _515 <= _575;
        else
            _515 <= _512;
    end
    assign _516 = _515[18:18];
    assign _517 = ~ _516;
    assign _519 = { _517,
                    _518 };
    assign _568 = _519 < _567;
    assign _582 = _568 & _581;
    assign _499 = g_mode_0 == _2524;
    assign _500 = _466 | _499;
    assign _497 = _489 & _493;
    assign _501 = _497 & _500;
    assign _583 = _501 & _582;
    assign _601 = _583 & _600;
    assign _603 = _601 & _602;
    assign _629 = _603 ? _628 : _627;
    assign _376 = host_lane0_code;
    assign _493 = _376 == _2609;
    assign _494 = ~ _493;
    assign _495 = _491 | _494;
    assign _488 = ~ _380;
    always @(posedge _400) begin
        if (_398)
            _485 <= _2295;
        else
            _485 <= _482;
    end
    assign _478 = _470[7:7];
    assign _477 = _470[6:6];
    assign _476 = _470[5:5];
    assign _475 = _470[4:4];
    assign _474 = _470[3:3];
    assign _473 = _470[2:2];
    assign _472 = _470[1:1];
    assign _471 = _470[0:0];
    assign _378 = host_lane0_data_pin;
    always @* begin
        case (_378)
        0:
            _479 <= _471;
        1:
            _479 <= _472;
        2:
            _479 <= _473;
        3:
            _479 <= _474;
        4:
            _479 <= _475;
        5:
            _479 <= _476;
        6:
            _479 <= _477;
        default:
            _479 <= _478;
        endcase
    end
    always @(posedge _400) begin
        if (_398)
            _482 <= _2295;
        else
            _482 <= _479;
    end
    assign _486 = _482 ^ _485;
    assign _487 = _385 & _486;
    assign _489 = _487 & _488;
    assign _496 = _489 & _495;
    assign _632 = _496 ? _631 : _629;
    assign _380 = host_lane0_clk_pin_en;
    assign _653 = _380 ? _652 : _632;
    assign _466 = g_mode_0 == _2609;
    assign _467 = _466 & _385;
    assign _654 = _467 & _653;
    assign _5453 = _654 ? _5452 : _5401;
    assign _1027 = _382 == _673;
    assign _5455 = _1027 ? _3428 : _5453;
    assign _5224 = _382 == _2363;
    assign _5462 = _5224 ? _5461 : _5455;
    assign _461 = _382 == _712;
    assign _5469 = _461 ? _5468 : _5462;
    assign _458 = _382 == _674;
    assign _459 = _458 | _407;
    assign _5471 = _459 ? _3428 : _5469;
    assign _381 = _5471;
    always @(posedge _400) begin
        if (_398)
            g_mode_0 <= _3428;
        else
            g_mode_0 <= _381;
    end
    assign _491 = g_mode_0 == _2608;
    assign _2308 = _491 | _466;
    assign _4529 = _382 == _712;
    assign _5477 = _4529 ? _2297 : _4311;
    assign _4525 = _382 == _674;
    assign _3478 = _1694[90:88];
    assign _3477 = _1688[90:88];
    assign _3476 = _1682[90:88];
    assign _3475 = _1249[90:88];
    always @* begin
        case (f_winner)
        0:
            _3479 <= _3475;
        1:
            _3479 <= _3476;
        2:
            _3479 <= _3477;
        default:
            _3479 <= _3478;
        endcase
    end
    assign _1694 = _1248[511:400];
    assign _3471 = _1694[87:87];
    assign _1688 = _1248[399:288];
    assign _3470 = _1688[87:87];
    assign _3469 = _1682[87:87];
    assign _3468 = _1249[87:87];
    always @* begin
        case (f_winner)
        0:
            _3472 <= _3468;
        1:
            _3472 <= _3469;
        2:
            _3472 <= _3470;
        default:
            _3472 <= _3471;
        endcase
    end
    assign _5472 = ~ _3472;
    assign _5473 = _2142 & _5472;
    assign _5475 = _5473 ? _3479 : _671;
    assign _382 = _5475;
    assign _4523 = _382 == _673;
    assign _4526 = _4523 | _4525;
    assign _4527 = _4526 | _407;
    assign _5479 = _4527 ? _2295 : _5477;
    assign _383 = _5479;
    always @(posedge _400) begin
        if (_398)
            _4311 <= _2295;
        else
            _4311 <= _383;
    end
    assign _385 = host_lane0_dir;
    assign _4307 = ~ _385;
    assign _387 = host_pkt0_en;
    assign _4308 = _387 & _4307;
    assign _4312 = _4308 & _4311;
    assign _4313 = _4312 & _2308;
    assign _4318 = _4313 & _4317;
    assign _4323 = _4318 & _4322;
    assign f_pkt_tx_req0 = _4323 & _2465;
    assign _4530 = f_pkt_tx_req0 | _4326;
    assign _4305 = ~ _2413;
    assign _2417 = f_fetch_rd | f_sweeping;
    assign _2421 = _2417 | f_store_we;
    assign _4304 = ~ _2421;
    assign _4306 = _4304 & _4305;
    assign f_pkt_g0 = _4306 & _4530;
    assign _5480 = f_pkt_g0 & _4326;
    assign _5482 = _5480 | _5481;
    assign _5484 = _5482 | _5483;
    assign _389 = host_spec_locs_we;
    assign f_spec_we = _389 & _2312;
    assign _5486 = f_spec_we ? _2295 : _5484;
    assign _390 = _5486;
    always @(posedge _400) begin
        if (_398)
            _2413 <= _2295;
        else
            _2413 <= _390;
    end
    assign f_rmw_go = _2413 & _2422;
    assign _4702 = f_rmw_go ? _4701 : _4700;
    assign _5487 = _4702[11:4];
    assign _2419 = ~ f_sweeping;
    assign _392 = host_rec_we;
    assign _2418 = _392 & _2312;
    assign f_store_we = _2418 & _2419;
    assign _5488 = f_store_we ? _184 : _5487;
    assign _5490 = f_sweeping ? _5489 : _5488;
    assign _2415 = f_beat < _674;
    assign f_fetch_rd = f_in_fetch & _2415;
    assign _5493 = f_fetch_rd ? _5492 : _5490;
    assign _5579 = _5578[_5493];
    always @(posedge _400) begin
        if (_5585)
            _5586 <= _5579;
    end
    assign _393 = _5586;
    assign _1293 = f_beat == _674;
    assign _1294 = f_in_fetch & _1293;
    assign _1295 = _1294 ? _393 : _1238;
    assign _1308 = { _1295,
                     _1299,
                     _1303,
                     _1307 };
    assign _1309 = _1308[175:64];
    assign _1313 = _1309[23:16];
    assign _1314 = _1313[7:7];
    assign _1353 = _1314 ? _1352 : _671;
    assign _1380 = _1353 < _1379;
    assign _1381 = _1380 ? _1379 : _1353;
    assign _1436 = _1381 < _1435;
    assign _1437 = _1436 ? _1435 : _1381;
    assign _1548 = _1437 < _1547;
    assign _1549 = _1548 ? _1547 : _1437;
    always @(posedge _400) begin
        if (_398)
            f_adjage0 <= _671;
        else
            f_adjage0 <= _1549;
    end
    always @* begin
        case (f_winner)
        0:
            _4165 <= f_adjage0;
        1:
            _4165 <= f_adjage1;
        2:
            _4165 <= f_adjage2;
        default:
            _4165 <= f_adjage3;
        endcase
    end
    assign _4167 = f_entry_now ? _671 : _4165;
    assign _5601 = { _2579,
                     _4167 };
    assign _5598 = _1284 + _5618;
    assign _5594 = _1284 == _2561;
    assign _5595 = ~ _5594;
    assign _1342 = 9'b111111111;
    assign _1343 = _1335 == _1342;
    assign _1340 = 6'b111111;
    assign _1339 = _1335[5:0];
    assign _1341 = _1339 == _1340;
    assign _5587 = 9'b000000001;
    assign _5588 = _1335 + _5587;
    assign _5590 = _2390 ? _4103 : _5588;
    assign _394 = _5590;
    always @(posedge _400) begin
        if (_398)
            _1335 <= _4103;
        else
            _1335 <= _394;
    end
    assign _1336 = _1335[2:0];
    assign _1338 = _1336 == _2357;
    assign _1332 = _1331[63:62];
    always @* begin
        case (_1332)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _1338;
        2:
            f_tick <= _1341;
        default:
            f_tick <= _1343;
        endcase
    end
    assign _5596 = f_tick & _5595;
    assign _5599 = _5596 ? _5598 : _1284;
    assign _5591 = f_a_rst[1:1];
    assign _5592 = f_act_en & _5591;
    assign _5602 = _5592 ? _5601 : _5599;
    assign _5604 = _2390 ? _2125 : _5602;
    assign _395 = _5604;
    always @(posedge _400) begin
        if (_398)
            _1284 <= _2125;
        else
            _1284 <= _395;
    end
    assign _1726 = _1682[25:24];
    always @* begin
        case (_1726)
        0:
            _1727 <= f_clk0;
        1:
            _1727 <= _1284;
        2:
            _1727 <= _1287;
        default:
            _1727 <= _1287;
        endcase
    end
    assign _1729 = _1727 == _2561;
    assign _1797 = _1729 ? _1796 : _1793;
    always @(posedge _400) begin
        if (_398)
            _1269 <= _434;
        else
            _1269 <= _1253;
    end
    assign f_chg_now = _1253 ^ _1269;
    assign _5606 = _1225 == _2609;
    assign _5608 = _5606 ? _434 : f_changed;
    assign _5605 = _1225 == _2608;
    assign _5609 = _5605 ? f_changed_all : _5608;
    assign _5611 = _2390 ? _434 : _5609;
    assign _396 = _5611;
    always @(posedge _400) begin
        if (_398)
            f_changed <= _434;
        else
            f_changed <= _396;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _1720 = f_changed_all & f_chgmask1;
    assign _1722 = _1720 == _434;
    assign _1723 = ~ _1722;
    assign f_chgmask1 = _1682[23:16];
    assign _1719 = f_chgmask1 == _434;
    assign _1724 = _1719 | _1723;
    assign _1713 = _1682[7:0];
    assign _1711 = _1682[15:8];
    assign vdd = 1'b1;
    assign _398 = clear;
    assign _400 = clock;
    assign _402 = pins_in;
    always @(posedge _400) begin
        if (_398)
            _470 <= _434;
        else
            _470 <= _402;
    end
    always @(posedge _400) begin
        if (_398)
            _1253 <= _434;
        else
            _1253 <= _470;
    end
    assign _1712 = _1253 ^ _1711;
    assign _1714 = _1712 & _1713;
    assign _1716 = _1714 == _434;
    assign _1682 = _1248[287:176];
    assign f_valid1 = _1682[111:111];
    assign _1717 = f_valid1 & _1716;
    assign _1725 = _1717 & _1724;
    assign _1798 = _1725 & _1797;
    assign _1808 = _1798 & _1807;
    assign _1847 = _1808 & _1846;
    assign _1848 = f_in_eval & _1847;
    assign _1852 = _1848 & _1851;
    assign f_fire1 = _1852 & _1709;
    assign _2148 = f_fire1 ? _2608 : _2146;
    assign f_winner = f_fire0 ? _3428 : _2148;
    always @* begin
        case (f_winner)
        0:
            _4152 <= _4148;
        1:
            _4152 <= _4149;
        2:
            _4152 <= _4150;
        default:
            _4152 <= _4151;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4153 : _4152;
    assign _5612 = f_a_rst[0:0];
    assign _1232 = f_beat == _674;
    assign f_in_fetch = _1225 == _2608;
    assign f_entry_now = f_in_fetch & _1232;
    assign f_act_en = f_entry_now | _2142;
    assign _5613 = f_act_en & _5612;
    assign _5623 = _5613 ? _5622 : _5620;
    assign _5625 = _2390 ? _2125 : _5623;
    assign _403 = _5625;
    always @(posedge _400) begin
        if (_398)
            f_clk0 <= _2125;
        else
            f_clk0 <= _403;
    end
    assign _2504 = _1331[33:32];
    always @* begin
        case (_2504)
        0:
            _2505 <= f_clk0;
        1:
            _2505 <= _1284;
        2:
            _2505 <= _1287;
        default:
            _2505 <= _1287;
        endcase
    end
    assign _2503 = _1331[49:34];
    assign _2506 = _2503 < _2505;
    assign _1331 = _1248[63:0];
    assign _2501 = _1331[31:31];
    assign _2499 = ~ _2142;
    assign _2500 = f_in_eval & _2499;
    assign _2502 = _2500 & _2501;
    assign _2507 = _2502 & _2506;
    assign _2512 = _2507 & _2511;
    assign _2520 = _2512 | f_unexp_now;
    assign f_viol_now = _2520 | f_amb_now;
    assign _5631 = f_viol_now ? _5630 : f_beat;
    assign _5634 = _2142 ? _5633 : _5631;
    assign _5627 = _1225 == _2609;
    assign _5635 = _5627 ? _5634 : f_beat;
    assign _5626 = _1225 == _2608;
    assign _5638 = _5626 ? _5637 : _5635;
    assign _5640 = _2390 ? _671 : _5638;
    assign _404 = _5640;
    always @(posedge _400) begin
        if (_398)
            f_beat <= _671;
        else
            f_beat <= _404;
    end
    assign _5643 = f_beat == _674;
    assign _5644 = _5643 ? _393 : _1238;
    assign _5641 = _1225 == _2608;
    assign _5645 = _5641 ? _5644 : _1238;
    assign _405 = _5645;
    always @(posedge _400) begin
        if (_398)
            _1238 <= _1237;
        else
            _1238 <= _405;
    end
    assign _1248 = { _1238,
                     _1241,
                     _1244,
                     _1247 };
    assign _1249 = _1248[175:64];
    assign f_valid0 = _1249[111:111];
    assign _1260 = f_valid0 & _1259;
    assign _1277 = _1260 & _1276;
    assign _1574 = _1277 & _1573;
    assign _1620 = _1574 & _1619;
    assign _1667 = _1620 & _1666;
    assign f_in_eval = _1225 == _2609;
    assign _1668 = f_in_eval & _1667;
    assign _1677 = _1668 & _1676;
    assign f_fire0 = _1677 & _1709;
    assign _1854 = f_fire0 | f_fire1;
    assign _1998 = _1854 | f_fire2;
    assign _2142 = _1998 | f_fire3;
    assign _5664 = _2142 ? _5663 : _5661;
    assign _5649 = _1225 == _2524;
    assign _5651 = _5649 ? _3428 : _1225;
    assign _5647 = _1225 == _2609;
    assign _5665 = _5647 ? _5664 : _5651;
    assign _5646 = _1225 == _2608;
    assign _5668 = _5646 ? _5667 : _5665;
    assign _407 = host_stop;
    assign _5670 = _407 ? _3428 : _5668;
    assign _5672 = _2390 ? _2608 : _5670;
    assign _408 = _5672;
    always @(posedge _400) begin
        if (_398)
            _1225 <= _3428;
        else
            _1225 <= _408;
    end
    assign _2312 = _1225 == _3428;
    assign _410 = host_verify;
    assign _3585 = _410 & _2312;
    assign _3587 = _3585 & _3586;
    assign _5674 = _3587 ? _2297 : f_sweeping;
    assign _5684 = f_sweeping ? _5683 : _5674;
    assign _411 = _5684;
    always @(posedge _400) begin
        if (_398)
            f_sweeping <= _2295;
        else
            f_sweeping <= _411;
    end
    assign _5697 = f_sweeping ? _5696 : _5690;
    assign _412 = _5697;
    always @(posedge _400) begin
        if (_398)
            f_image_valid <= _2295;
        else
            f_image_valid <= _412;
    end
    assign _414 = host_start;
    assign _2389 = _414 & f_image_valid;
    assign _2390 = _2389 & _2335;
    assign _5721 = _2390 ? _434 : _5719;
    assign _415 = _5721;
    always @(posedge _400) begin
        if (_398)
            f_pout <= _434;
        else
            f_pout <= _415;
    end
    assign _3510 = f_pout[7:7];
    assign _417 = host_pin_src;
    assign _3506 = _417[23:21];
    always @* begin
        case (_3506)
        0:
            _3517 <= _3510;
        1:
            _3517 <= f_lane0_out;
        2:
            _3517 <= _3511;
        3:
            _3517 <= _3512;
        4:
            _3517 <= _3514;
        5:
            _3517 <= f_lane1_out;
        6:
            _3517 <= _3515;
        default:
            _3517 <= _3516;
        endcase
    end
    assign _3581 = { _3517,
                     _3526,
                     _3535,
                     _3544,
                     _3553,
                     _3562,
                     _3571,
                     _3580 };
    assign _5723 = _3581 & _5722;
    assign pins_out = _5723;
    assign pins_oe = _3584;
    assign st_running = _3441;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2226;
    assign st_accepting = _3440;
    assign st_taken = _3438;
    assign st_taken_edge = _3435;
    assign st_viol = _3432;
    assign st_viol_kind = _3429;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1077;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3424;
    assign st_rx_empty = _3215;
    assign st_vlog_data = _3213;
    assign st_vlog_empty = _2548;
    assign st_cov_rdata = _2660;
    assign st_irq = _2552;
    assign st_halted_viol = _2485;
    assign st_rx_overflow = _2478;
    assign st_vlog_overflow = _2400;
    assign st_cov_overrun = _2393;
    assign st_host_err = _2376;
    assign st_host_err_cause = _2381;
    assign st_lane_active = _2309;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2296;
    assign st_drops = _2246;
    assign st_lane_status = _994;
    assign st_pkt_busy = _194;
    assign st_pkt_rdata = _435;
    assign st_pkt_cnt = _429;
    assign st_spec_locs = _422;

endmodule
