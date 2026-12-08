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

    wire [23:0] _458;
    wire [7:0] _463;
    wire [7:0] _485;
    wire [7:0] _5;
    reg [7:0] _464;
    wire [2:0] _700;
    wire [2:0] _741;
    wire [2:0] _742;
    wire [2:0] _703;
    wire [2:0] _702;
    wire [2:0] _704;
    wire [2:0] _705;
    wire [2:0] _743;
    wire [2:0] _745;
    wire [2:0] _747;
    wire [2:0] _8;
    reg [2:0] _701;
    wire [7:0] _1022;
    wire [2:0] _997;
    wire [2:0] _959;
    wire [2:0] _960;
    wire [2:0] _998;
    wire [2:0] _1000;
    wire [2:0] _1002;
    wire [2:0] _9;
    reg [2:0] _956;
    wire [7:0] _1012;
    wire [15:0] _1023;
    wire [7:0] _1132;
    wire [7:0] _1133;
    wire [7:0] _1128;
    wire _1129;
    wire _1130;
    wire _1121;
    wire _1118;
    wire _1119;
    wire _1115;
    wire _1112;
    wire _1113;
    wire _1114;
    wire _1116;
    wire _1120;
    wire _1122;
    wire _1111;
    wire _1123;
    wire _1124;
    wire _1131;
    wire [7:0] _1134;
    wire [7:0] _1136;
    wire [7:0] _11;
    reg [7:0] _1127;
    wire [7:0] _1251;
    wire _1247;
    wire _1248;
    wire _1239;
    wire _1236;
    wire _1237;
    wire _1233;
    wire _1230;
    wire _1231;
    wire _1232;
    wire _1234;
    wire _1238;
    wire _1240;
    wire _1110;
    wire _1228;
    wire _1229;
    wire _1241;
    wire _1242;
    wire _1249;
    wire [7:0] _1252;
    wire [7:0] _1254;
    wire [7:0] _12;
    reg [7:0] _1245;
    wire [7:0] _2240;
    wire _2236;
    wire _2237;
    wire _2230;
    wire _2231;
    wire _2238;
    wire [7:0] _2241;
    wire [7:0] _2243;
    wire [7:0] _13;
    reg [7:0] _2234;
    wire [7:0] _2255;
    wire _2251;
    wire _2252;
    wire _2253;
    wire [7:0] _2256;
    wire [7:0] _2258;
    wire [7:0] _14;
    reg [7:0] _2249;
    wire [7:0] _2282;
    wire _2278;
    wire _2279;
    wire _2280;
    wire [7:0] _2283;
    wire _16;
    wire [7:0] _2285;
    wire [7:0] _17;
    reg [7:0] _2276;
    wire [39:0] _2286;
    wire _2335;
    wire _2337;
    wire _2299;
    wire _2333;
    wire _2338;
    wire _2340;
    wire _19;
    reg _2336;
    wire [1:0] _2349;
    wire [2:0] _2422;
    wire [2:0] _2424;
    wire [2:0] _24;
    reg [2:0] _2421;
    wire _2417;
    wire [2:0] _2407;
    wire [2:0] _2403;
    wire [2:0] _2404;
    wire [2:0] _2408;
    wire [2:0] _2399;
    wire [2:0] _2398;
    wire [2:0] _2400;
    wire [2:0] _2397;
    wire [2:0] _2401;
    wire [2:0] _2409;
    wire _2385;
    wire _2381;
    wire _2382;
    wire _2383;
    wire _2384;
    wire _2386;
    wire _2394;
    wire _2376;
    wire _2377;
    wire _2378;
    wire _2368;
    wire _2369;
    wire [1:0] _27;
    wire _2366;
    wire _2367;
    wire _2370;
    wire _2379;
    wire _2362;
    wire _2358;
    wire _2363;
    wire _2356;
    wire _29;
    wire _2355;
    wire _2357;
    wire _2364;
    wire _2353;
    wire _2350;
    wire _2354;
    wire _2365;
    wire _2380;
    wire _2395;
    wire [2:0] _2410;
    wire _2412;
    wire _2413;
    wire _2418;
    wire _2426;
    wire _31;
    wire _2428;
    wire _32;
    reg _2416;
    wire _2271;
    wire _2272;
    wire _2263;
    wire _2273;
    wire _2435;
    wire _2437;
    wire _34;
    reg _2433;
    wire _2246;
    wire _2442;
    wire _2444;
    wire _36;
    reg _2440;
    wire _2483;
    wire f_pkt_drop1;
    wire _38;
    wire _2507;
    wire f_pkt_drop0;
    wire _39;
    wire _2514;
    wire _2512;
    wire _2228;
    wire _2221;
    wire _2229;
    wire _1226;
    wire _1222;
    wire _1227;
    wire _2509;
    wire _40;
    wire _2510;
    wire _2511;
    wire _2513;
    wire _2515;
    wire _2520;
    wire _2522;
    wire _41;
    reg _2518;
    wire _2526;
    wire _2527;
    wire _2532;
    wire _45;
    wire _2534;
    wire _2536;
    wire _46;
    reg _2530;
    wire _2565;
    wire _2567;
    wire _2563;
    wire _2569;
    wire _2570;
    wire _2571;
    wire _2538;
    wire _2572;
    wire _2574;
    wire _47;
    reg _2525;
    wire _2589;
    wire [4:0] _49;
    wire [5:0] _2582;
    wire _2583;
    wire _2584;
    wire _51;
    wire _2585;
    wire [4:0] _2577;
    wire [4:0] _2575;
    wire [4:0] _53;
    wire _2576;
    wire [4:0] _2578;
    wire [5:0] _2579;
    wire _2580;
    wire _2581;
    wire _2586;
    wire _2590;
    wire _2591;
    wire _2592;
    wire _2694;
    wire _2693;
    wire _2695;
    wire [31:0] _2692;
    wire _2686;
    wire _2684;
    wire _2682;
    wire _56;
    wire _2681;
    wire _2683;
    wire _2685;
    wire f_host_cov_we;
    wire _2688;
    wire [11:0] _2675;
    wire _2672;
    wire _2673;
    wire [11:0] _2674;
    wire _2676;
    wire [11:0] _2677;
    wire [11:0] _2678;
    wire [11:0] _2664;
    wire [11:0] _2625;
    wire [11:0] _2622;
    wire [12:0] _2619;
    wire [9:0] _2616;
    wire [12:0] _2617;
    wire [12:0] _2618;
    reg [2:0] _2593;
    wire [2:0] _57;
    reg [2:0] _2613;
    wire [12:0] _2614;
    wire [12:0] _2599;
    wire [12:0] _2598;
    wire [15:0] _2594;
    wire _2597;
    wire [12:0] _2600;
    wire [12:0] _58;
    reg [12:0] _2609;
    wire _2615;
    wire [12:0] _2620;
    wire [12:0] _2606;
    wire _2621;
    wire [11:0] _2624;
    wire [15:0] _2601;
    wire _2602;
    wire _59;
    reg _2605;
    wire [11:0] _2626;
    wire [11:0] _60;
    reg [11:0] _2665;
    wire [11:0] _2629;
    reg [1:0] _2595;
    reg [15:0] _2596;
    wire [15:0] _2627;
    wire _2628;
    wire [11:0] _2631;
    wire [11:0] _61;
    reg [11:0] _2662;
    wire _2666;
    wire _2667;
    wire [11:0] _2668;
    wire [11:0] _2659;
    wire _2669;
    wire [11:0] _2670;
    wire _2658;
    wire [11:0] _2671;
    wire [7:0] _2654;
    wire [1:0] _2649;
    wire [1:0] _2648;
    wire _2633;
    wire _2632;
    wire _2634;
    wire _62;
    reg _2647;
    wire [1:0] _2650;
    wire [6:0] _2644;
    wire [8:0] _2651;
    wire [7:0] _2642;
    wire [8:0] _2643;
    wire [8:0] _2652;
    wire _2653;
    wire [7:0] _2656;
    wire [31:0] _2679;
    wire [31:0] _64;
    wire [31:0] _2680;
    reg [31:0] _2689[0:255];
    wire [7:0] _65;
    reg [7:0] _2640;
    wire [7:0] _2267;
    wire [7:0] _66;
    reg [7:0] _2270;
    wire [7:0] _68;
    wire [7:0] _2637;
    wire _2635;
    wire _70;
    wire _2259;
    wire _2636;
    wire _71;
    reg _2262;
    wire _72;
    reg _2361;
    wire [7:0] _2641;
    wire [31:0] _2690;
    reg [31:0] _2696;
    wire [31:0] _73;
    wire _2697;
    wire _2698;
    wire [31:0] _2700;
    wire _3247;
    wire _3248;
    wire [47:0] _3245;
    reg [47:0] _3249;
    wire _3241;
    wire _3242;
    reg [47:0] _3243;
    wire _3235;
    wire _3236;
    reg [47:0] _3237;
    wire _3229;
    wire _3230;
    reg [47:0] _3231;
    wire _3223;
    wire _3224;
    reg [47:0] _3225;
    wire _3217;
    wire _3218;
    reg [47:0] _3219;
    wire _3211;
    wire _3212;
    reg [47:0] _3213;
    wire [2:0] _2707;
    wire [2:0] _2708;
    wire [2:0] _76;
    reg [2:0] _2705;
    wire _3205;
    wire _3206;
    wire [2:0] _3175;
    wire [28:0] _2716;
    wire [28:0] _2715;
    wire [28:0] _2718;
    wire [28:0] _2719;
    wire [2:0] _2712;
    wire _2714;
    wire [28:0] _2720;
    wire [28:0] _77;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3173;
    wire [2:0] _2738;
    wire _2734;
    wire _2735;
    wire _2732;
    wire _2736;
    wire [2:0] _2739;
    wire _2729;
    wire _2730;
    wire _2727;
    wire _2726;
    wire _2728;
    wire _2731;
    wire [2:0] _2741;
    wire _2722;
    wire [2:0] _2742;
    wire [2:0] _78;
    reg [2:0] _2725;
    wire _3164;
    wire [2:0] _3166;
    wire [2:0] _2759;
    wire _2755;
    wire _2756;
    wire _2753;
    wire _2757;
    wire [2:0] _2760;
    wire _2750;
    wire _2751;
    wire _2748;
    wire _2747;
    wire _2749;
    wire _2752;
    wire [2:0] _2762;
    wire _2743;
    wire [2:0] _2763;
    wire [2:0] _79;
    reg [2:0] _2746;
    wire _3161;
    wire [2:0] _3163;
    wire [2:0] _3167;
    wire [2:0] _2780;
    wire _2776;
    wire _2777;
    wire _2774;
    wire _2778;
    wire [2:0] _2781;
    wire _2771;
    wire _2772;
    wire _2769;
    wire _2768;
    wire _2770;
    wire _2773;
    wire [2:0] _2783;
    wire _2764;
    wire [2:0] _2784;
    wire [2:0] _80;
    reg [2:0] _2767;
    wire _3157;
    wire [2:0] _3159;
    wire [2:0] _2801;
    wire _2797;
    wire _2798;
    wire _2795;
    wire _2799;
    wire [2:0] _2802;
    wire _2792;
    wire _2793;
    wire _2790;
    wire _2789;
    wire _2791;
    wire _2794;
    wire [2:0] _2804;
    wire _2785;
    wire [2:0] _2805;
    wire [2:0] _81;
    reg [2:0] _2788;
    wire _3154;
    wire [2:0] _3156;
    wire [2:0] _3160;
    wire [2:0] _3168;
    wire [2:0] _2822;
    wire _2818;
    wire _2819;
    wire _2816;
    wire _2820;
    wire [2:0] _2823;
    wire _2813;
    wire _2814;
    wire _2811;
    wire _2810;
    wire _2812;
    wire _2815;
    wire [2:0] _2825;
    wire _2806;
    wire [2:0] _2826;
    wire [2:0] _82;
    reg [2:0] _2809;
    wire _3149;
    wire [2:0] _3151;
    wire [2:0] _2843;
    wire _2839;
    wire _2840;
    wire _2837;
    wire _2841;
    wire [2:0] _2844;
    wire _2834;
    wire _2835;
    wire _2832;
    wire _2831;
    wire _2833;
    wire _2836;
    wire [2:0] _2846;
    wire _2827;
    wire [2:0] _2847;
    wire [2:0] _83;
    reg [2:0] _2830;
    wire _3146;
    wire [2:0] _3148;
    wire [2:0] _3152;
    wire [2:0] _2864;
    wire _2860;
    wire _2861;
    wire _2858;
    wire _2862;
    wire [2:0] _2865;
    wire _2855;
    wire _2856;
    wire _2853;
    wire _2852;
    wire _2854;
    wire _2857;
    wire [2:0] _2867;
    wire _2848;
    wire [2:0] _2868;
    wire [2:0] _84;
    reg [2:0] _2851;
    wire _3142;
    wire [2:0] _3144;
    wire [2:0] _2885;
    wire _2881;
    wire _2882;
    wire _2879;
    wire _2883;
    wire [2:0] _2886;
    wire _2876;
    wire _2877;
    wire _2874;
    wire _2873;
    wire _2875;
    wire _2878;
    wire [2:0] _2888;
    wire _2869;
    wire [2:0] _2889;
    wire [2:0] _85;
    reg [2:0] _2872;
    wire _3139;
    wire [2:0] _3141;
    wire [2:0] _3145;
    wire [2:0] _3153;
    wire [2:0] _3169;
    wire _3134;
    wire _3133;
    wire _3135;
    wire _3131;
    wire _3130;
    wire _3132;
    wire _3136;
    wire _3127;
    wire _3126;
    wire _3128;
    wire _3124;
    wire _3123;
    wire _3125;
    wire _3129;
    wire _3137;
    wire [2:0] _3170;
    wire [2:0] _2907;
    wire _2903;
    wire _2904;
    wire _2901;
    wire _2905;
    wire [2:0] _2908;
    wire _2898;
    wire _2899;
    wire _2897;
    wire _2900;
    wire [2:0] _2910;
    wire _2891;
    wire [2:0] _2896;
    wire _2890;
    wire [2:0] _2911;
    wire [2:0] _86;
    reg [2:0] _2894;
    wire _3112;
    wire _3111;
    wire _3113;
    wire [2:0] _3115;
    wire [2:0] _2929;
    wire _2925;
    wire _2926;
    wire _2923;
    wire _2927;
    wire [2:0] _2930;
    wire _2920;
    wire _2921;
    wire _2919;
    wire _2922;
    wire [2:0] _2932;
    wire _2913;
    wire [2:0] _2918;
    wire _2912;
    wire [2:0] _2933;
    wire [2:0] _87;
    reg [2:0] _2916;
    wire _3107;
    wire _3106;
    wire _3108;
    wire [2:0] _3110;
    wire _3116;
    wire [2:0] _3117;
    wire [2:0] _2951;
    wire _2947;
    wire _2948;
    wire _2945;
    wire _2949;
    wire [2:0] _2952;
    wire _2942;
    wire _2943;
    wire _2941;
    wire _2944;
    wire [2:0] _2954;
    wire _2935;
    wire [2:0] _2940;
    wire _2934;
    wire [2:0] _2955;
    wire [2:0] _88;
    reg [2:0] _2938;
    wire _3100;
    wire _3099;
    wire _3101;
    wire [2:0] _3103;
    wire [2:0] _2973;
    wire _2969;
    wire _2970;
    wire _2967;
    wire _2971;
    wire [2:0] _2974;
    wire _2964;
    wire _2965;
    wire _2963;
    wire _2966;
    wire [2:0] _2976;
    wire _2957;
    wire [2:0] _2962;
    wire _2956;
    wire [2:0] _2977;
    wire [2:0] _89;
    reg [2:0] _2960;
    wire _3095;
    wire _3094;
    wire _3096;
    wire [2:0] _3098;
    wire _3104;
    wire [2:0] _3105;
    wire _3118;
    wire [2:0] _3119;
    wire [2:0] _2995;
    wire _2991;
    wire _2992;
    wire _2989;
    wire _2993;
    wire [2:0] _2996;
    wire _2986;
    wire _2987;
    wire _2985;
    wire _2988;
    wire [2:0] _2998;
    wire _2979;
    wire [2:0] _2984;
    wire _2978;
    wire [2:0] _2999;
    wire [2:0] _90;
    reg [2:0] _2982;
    wire _3086;
    wire _3085;
    wire _3087;
    wire [2:0] _3089;
    wire [2:0] _3017;
    wire _3013;
    wire _3014;
    wire _3011;
    wire _3015;
    wire [2:0] _3018;
    wire _3008;
    wire _3009;
    wire _3007;
    wire _3010;
    wire [2:0] _3020;
    wire _3001;
    wire [2:0] _3006;
    wire _3000;
    wire [2:0] _3021;
    wire [2:0] _91;
    reg [2:0] _3004;
    wire _3081;
    wire _3080;
    wire _3082;
    wire [2:0] _3084;
    wire _3090;
    wire [2:0] _3091;
    wire [2:0] _3039;
    wire _3035;
    wire _3036;
    wire _3033;
    wire _3037;
    wire [2:0] _3040;
    wire _3030;
    wire _3031;
    wire _3029;
    wire _3032;
    wire [2:0] _3042;
    wire _3023;
    wire [2:0] _3028;
    wire _3022;
    wire [2:0] _3043;
    wire [2:0] _92;
    reg [2:0] _3026;
    wire _3074;
    wire _3073;
    wire _3075;
    wire [2:0] _3077;
    wire [2:0] _3061;
    wire _3057;
    wire _3058;
    wire _3055;
    wire _3059;
    wire [2:0] _3062;
    wire _3052;
    wire _3053;
    wire _3051;
    wire _3054;
    wire [2:0] _3064;
    wire _3045;
    wire [2:0] _3050;
    wire _3044;
    wire [2:0] _3065;
    wire [2:0] _93;
    reg [2:0] _3048;
    wire _3069;
    wire _3068;
    wire _3070;
    wire [2:0] _3072;
    wire _3078;
    wire [2:0] _3079;
    wire _3092;
    wire [2:0] _3093;
    wire _3120;
    wire [2:0] _3121;
    wire [2:0] _3122;
    wire [2:0] _3171;
    wire [2:0] _3066;
    wire _3172;
    wire [28:0] _3174;
    wire [31:0] _3176;
    wire [47:0] _3180;
    reg [47:0] _3183;
    wire [47:0] _94;
    reg [47:0] _3207;
    wire [2:0] _3200;
    wire [3:0] _2587;
    wire [3:0] _3189;
    wire [3:0] _3190;
    wire [3:0] _3188;
    wire [3:0] _3191;
    wire [3:0] _2244;
    wire _2245;
    wire _2701;
    wire _2702;
    wire _3186;
    wire [3:0] _3192;
    reg [3:0] _3195;
    wire [3:0] _95;
    wire _2588;
    wire _3184;
    wire _97;
    wire _3185;
    wire [2:0] _3201;
    wire [2:0] _98;
    reg [2:0] _3198;
    reg [47:0] _3250;
    wire [4:0] _3462;
    wire _3463;
    wire _3464;
    reg [7:0] _3465;
    wire [4:0] _3456;
    wire _3457;
    wire _3458;
    reg [7:0] _3459;
    wire [4:0] _3450;
    wire _3451;
    wire _3452;
    reg [7:0] _3453;
    wire [4:0] _3444;
    wire _3445;
    wire _3446;
    reg [7:0] _3447;
    wire [4:0] _3438;
    wire _3439;
    wire _3440;
    reg [7:0] _3441;
    wire [4:0] _3432;
    wire _3433;
    wire _3434;
    reg [7:0] _3435;
    wire [4:0] _3426;
    wire _3427;
    wire _3428;
    reg [7:0] _3429;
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
    wire _3283;
    wire _3284;
    reg [7:0] _3285;
    wire [4:0] _3263;
    wire [4:0] _3264;
    wire [4:0] _3258;
    wire [4:0] _3259;
    wire [4:0] _3265;
    reg [4:0] _3268;
    wire [4:0] _101;
    wire _3277;
    wire _3278;
    reg [7:0] _3279;
    wire [4:0] _3272;
    wire [4:0] _3273;
    wire [4:0] _102;
    reg [4:0] _3262;
    reg [7:0] _3466;
    wire [31:0] _3467;
    wire [31:0] _3468;
    wire [31:0] _106;
    reg [31:0] ts_reg;
    wire [1:0] _3470;
    wire [1:0] _3177;
    wire [1:0] _3179;
    reg [1:0] _3471;
    reg _3474;
    reg [1:0] _3477;
    reg _3480;
    wire _3481;
    wire _3482;
    wire _3483;
    wire [7:0] _3705;
    wire [7:0] _3706;
    wire [7:0] _3505;
    wire [7:0] _3503;
    wire [7:0] _3502;
    wire [7:0] _3501;
    wire [7:0] _3500;
    reg [7:0] _3504;
    wire [7:0] _3506;
    wire [7:0] _3507;
    wire [7:0] _3498;
    wire [7:0] _3499;
    wire [7:0] _3508;
    wire [7:0] _3623;
    wire [7:0] _3624;
    wire [7:0] _3626;
    wire [7:0] _3628;
    wire [7:0] _116;
    reg [7:0] f_poe;
    wire [7:0] _3707;
    wire [7:0] _119;
    wire [7:0] _6659;
    wire _3702;
    wire _3701;
    wire _3699;
    wire _3700;
    wire _3698;
    wire _3697;
    wire _3696;
    wire [2:0] _3695;
    reg _3703;
    wire _3693;
    wire _3692;
    wire _3690;
    wire _3691;
    wire _3689;
    wire _3688;
    wire _3687;
    wire [2:0] _3686;
    reg _3694;
    wire _3684;
    wire _3683;
    wire _3681;
    wire _3682;
    wire _3680;
    wire _3679;
    wire _3678;
    wire [2:0] _3677;
    reg _3685;
    wire _3675;
    wire _3674;
    wire _3672;
    wire _3673;
    wire _3671;
    wire _3670;
    wire _3669;
    wire [2:0] _3668;
    reg _3676;
    wire _3666;
    wire _3665;
    wire _3663;
    wire _3664;
    wire _3662;
    wire _3661;
    wire _3660;
    wire [2:0] _3659;
    reg _3667;
    wire _3657;
    wire _3656;
    wire _3654;
    wire _3655;
    wire _3653;
    wire _3652;
    wire _3651;
    wire [2:0] _3650;
    reg _3658;
    wire _3648;
    wire _3647;
    wire _3645;
    wire _3646;
    wire _3644;
    wire _3643;
    wire _3642;
    wire [2:0] _3641;
    reg _3649;
    wire _3639;
    wire _3638;
    wire _3636;
    wire _3637;
    wire _3635;
    wire _3634;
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
    wire [3:0] _3617;
    wire [7:0] _3619;
    wire [5:0] _3613;
    wire [7:0] _3615;
    wire [6:0] _3609;
    wire [7:0] _3611;
    wire [7:0] _3606;
    wire [7:0] _3605;
    wire [1:0] _3602;
    wire _3600;
    wire [1:0] _3603;
    reg [7:0] _3608;
    wire _3598;
    wire [7:0] _3612;
    wire _3597;
    wire [7:0] _3616;
    wire _3596;
    wire [7:0] _3620;
    wire [3:0] _3591;
    wire [7:0] _3593;
    wire [5:0] _3587;
    wire [7:0] _3589;
    wire [6:0] _3583;
    wire [7:0] _3585;
    wire [1:0] _3576;
    wire _3574;
    wire [1:0] _3577;
    reg [7:0] _3582;
    wire _3572;
    wire [7:0] _3586;
    wire _3571;
    wire [7:0] _3590;
    wire _3570;
    wire [7:0] _3594;
    wire [3:0] _3565;
    wire [7:0] _3567;
    wire [5:0] _3561;
    wire [7:0] _3563;
    wire [6:0] _3557;
    wire [7:0] _3559;
    wire [1:0] _3550;
    wire _3548;
    wire [1:0] _3551;
    reg [7:0] _3556;
    wire _3546;
    wire [7:0] _3560;
    wire _3545;
    wire [7:0] _3564;
    wire _3544;
    wire [7:0] _3568;
    wire [3:0] _3539;
    wire [7:0] _3541;
    wire [5:0] _3535;
    wire [7:0] _3537;
    wire [6:0] _3531;
    wire [7:0] _3533;
    wire [1:0] _3524;
    wire _3522;
    wire [1:0] _3525;
    reg [7:0] _3530;
    wire _3520;
    wire [7:0] _3534;
    wire _3519;
    wire [7:0] _3538;
    wire _3518;
    wire [7:0] _3542;
    reg [7:0] _3621;
    wire _3509;
    wire f_a_tx_en;
    wire [7:0] _3622;
    wire [7:0] _6591;
    wire [7:0] _6587;
    wire [7:0] _6585;
    wire [7:0] _6584;
    wire [7:0] _6583;
    wire [7:0] _6582;
    reg [7:0] _6586;
    wire [7:0] _6588;
    wire [7:0] _6589;
    wire [7:0] _3496;
    wire [7:0] _3494;
    wire [7:0] _3493;
    wire [7:0] _3492;
    wire [7:0] _3491;
    reg [7:0] _3495;
    wire [7:0] f_a_mask;
    wire [7:0] _6580;
    wire [7:0] _6581;
    wire [7:0] _6590;
    wire [7:0] _6592;
    wire [7:0] _6655;
    wire _3485;
    wire f_drive;
    wire _3487;
    wire [7:0] _6656;
    wire [6:0] _2373;
    wire _2374;
    wire [6:0] _2371;
    wire _2372;
    wire _2375;
    wire [31:0] _121;
    wire [31:0] _6573;
    wire [31:0] _3822;
    wire [30:0] _3820;
    wire [31:0] _3821;
    wire [31:0] _3823;
    wire [30:0] _3817;
    wire [31:0] _3818;
    wire [30:0] _3810;
    wire [31:0] _3811;
    wire [31:0] _3813;
    wire [30:0] _3807;
    wire [31:0] _3808;
    wire [30:0] _3800;
    wire [31:0] _3801;
    wire [31:0] _3803;
    wire [30:0] _3797;
    wire [31:0] _3798;
    wire [30:0] _3790;
    wire [31:0] _3791;
    wire [31:0] _3793;
    wire [30:0] _3787;
    wire [31:0] _3788;
    wire [30:0] _3780;
    wire [31:0] _3781;
    wire [31:0] _3783;
    wire [30:0] _3777;
    wire [31:0] _3778;
    wire [30:0] _3770;
    wire [31:0] _3771;
    wire [31:0] _3773;
    wire [30:0] _3767;
    wire [31:0] _3768;
    wire [30:0] _3760;
    wire [31:0] _3761;
    wire [31:0] _3763;
    wire [30:0] _3757;
    wire [31:0] _3758;
    wire [30:0] _3750;
    wire [31:0] _3751;
    wire [31:0] _3753;
    wire [30:0] _3747;
    wire [31:0] _3748;
    wire [7:0] _3741;
    wire [7:0] _3740;
    wire [7:0] _3739;
    wire [7:0] _3738;
    wire [7:0] _3737;
    wire [7:0] _3736;
    wire [7:0] _3735;
    wire [7:0] _3734;
    wire [7:0] _3733;
    wire [7:0] _3732;
    wire [7:0] _3731;
    wire [7:0] _3730;
    wire [7:0] _3729;
    wire [7:0] _3728;
    wire [7:0] _3727;
    wire [7:0] _3726;
    wire [12:0] _3723;
    wire [12:0] _3724;
    wire [3:0] _3725;
    reg [7:0] _3742;
    wire [23:0] _3722;
    wire [31:0] _3743;
    wire _3720;
    wire _3721;
    wire [31:0] _3825;
    wire [31:0] _3715;
    wire [31:0] _3826;
    wire [31:0] _122;
    reg [31:0] _3713;
    wire [31:0] _3744;
    wire _3745;
    wire [31:0] _3754;
    wire _3755;
    wire [31:0] _3764;
    wire _3765;
    wire [31:0] _3774;
    wire _3775;
    wire [31:0] _3784;
    wire _3785;
    wire [31:0] _3794;
    wire _3795;
    wire [31:0] _3804;
    wire _3805;
    wire [31:0] _3814;
    wire _3815;
    wire [31:0] _3824;
    wire [31:0] _6574;
    wire f_sw_match;
    wire _6576;
    wire _6578;
    wire _6567;
    wire _6568;
    wire _6570;
    wire _6572;
    wire f_sw_last;
    wire _6563;
    wire _124;
    wire _6557;
    wire _6558;
    wire _6559;
    wire _6560;
    wire _6565;
    wire _3709;
    wire [1:0] _6549;
    wire [1:0] _6545;
    wire [1:0] _2564;
    wire _6536;
    wire [1:0] _6538;
    wire _6535;
    wire [1:0] _6540;
    wire _6534;
    wire [1:0] _6542;
    wire [1:0] _6543;
    wire [7:0] _2177;
    wire _2179;
    wire _2170;
    wire [15:0] _2165;
    wire _2166;
    wire _2167;
    wire _2164;
    wire _2168;
    wire _2171;
    wire [3:0] _2161;
    wire _2163;
    wire _2172;
    wire _2159;
    wire _2155;
    wire _2156;
    wire _2153;
    wire _2157;
    wire _2160;
    wire _2151;
    wire [15:0] _2146;
    wire _2147;
    wire _2141;
    wire _2148;
    wire _2139;
    wire _2149;
    wire _2152;
    wire [1:0] _2138;
    reg _2173;
    wire _2137;
    wire _2174;
    wire _2130;
    wire _2129;
    wire _2131;
    wire _2132;
    wire _2133;
    wire [3:0] _2127;
    reg _2134;
    wire _2135;
    wire [15:0] _2122;
    wire _2124;
    wire [16:0] _2117;
    wire [15:0] _2113;
    wire [16:0] _2114;
    wire [16:0] _2115;
    reg [16:0] _2118;
    wire _2119;
    wire _2120;
    wire [15:0] _2109;
    wire _2111;
    wire [13:0] _2062;
    wire [16:0] _2102;
    wire [15:0] _2060;
    wire [16:0] _2061;
    wire [16:0] _2103;
    reg [16:0] _2106;
    wire [16:0] _2058;
    wire _2107;
    wire _2108;
    wire _2112;
    wire _2121;
    wire [1:0] _2054;
    reg [15:0] _2055;
    wire _2057;
    wire _2125;
    wire [7:0] _2048;
    wire _2050;
    wire _2051;
    wire _2047;
    wire _2052;
    wire [7:0] _2041;
    wire [7:0] _2039;
    wire [7:0] _2040;
    wire [7:0] _2042;
    wire _2044;
    wire _2045;
    wire _2053;
    wire _2126;
    wire _2136;
    wire _2175;
    wire _2176;
    wire _2180;
    wire f_fire3;
    wire [7:0] _1714;
    wire _1716;
    wire _1702;
    wire _1698;
    wire _1699;
    wire _1696;
    wire _1700;
    wire _1703;
    wire [3:0] _1693;
    wire _1695;
    wire _1704;
    wire _1688;
    wire _1684;
    wire _1685;
    wire _1682;
    wire _1686;
    wire _1689;
    wire _1680;
    wire [15:0] _1675;
    wire _1676;
    wire _1670;
    wire _1677;
    wire _1668;
    wire _1678;
    wire _1681;
    wire [1:0] _1667;
    reg _1705;
    wire _1666;
    wire _1706;
    wire _1613;
    wire _1612;
    wire _1614;
    wire _1618;
    wire _1619;
    wire [3:0] _1610;
    reg _1658;
    wire _1659;
    wire [15:0] _1605;
    wire _1607;
    wire [15:0] _1596;
    wire [16:0] _1597;
    wire [16:0] _1598;
    reg [16:0] _1601;
    wire _1602;
    wire _1603;
    wire [15:0] _1592;
    wire _1594;
    wire [16:0] _1585;
    wire [15:0] _1345;
    wire [16:0] _1346;
    wire [16:0] _1586;
    reg [16:0] _1589;
    wire [16:0] _1326;
    wire _1590;
    wire _1591;
    wire _1595;
    wire _1604;
    wire [1:0] _1313;
    reg [15:0] _1323;
    wire _1325;
    wire _1608;
    wire [7:0] _1307;
    wire _1309;
    wire _1310;
    wire _1298;
    wire _1311;
    wire [7:0] _1291;
    wire [7:0] _1289;
    wire [7:0] _1290;
    wire [7:0] _1292;
    wire _1294;
    wire [127:0] _1272;
    wire [2:0] _6519;
    wire [2:0] _6515;
    wire _6510;
    wire [2:0] _6512;
    wire [7:0] _2555;
    wire _2557;
    wire _2558;
    wire _2553;
    wire _2554;
    wire f_unexp_now;
    wire _3830;
    wire _3831;
    wire _3833;
    wire _3834;
    wire _3829;
    wire _3827;
    wire _3835;
    wire _125;
    reg _2550;
    wire _2551;
    wire [15:0] _6504;
    wire [15:0] _6500;
    wire [15:0] _6501;
    wire _6497;
    wire _6498;
    wire _6499;
    wire [15:0] _6502;
    wire [2:0] _4670;
    wire [2:0] _4668;
    wire [2:0] _4667;
    wire [2:0] _4666;
    wire [2:0] _4665;
    wire [7:0] _2033;
    wire _2035;
    wire _2026;
    wire _2022;
    wire _2023;
    wire _2020;
    wire _2024;
    wire _2027;
    wire [3:0] _2017;
    wire _2019;
    wire _2028;
    wire _2015;
    wire _2011;
    wire _2012;
    wire _2009;
    wire _2013;
    wire _2016;
    wire _2007;
    wire [15:0] _2002;
    wire _2003;
    wire _1997;
    wire _2004;
    wire _1995;
    wire _2005;
    wire _2008;
    wire [1:0] _1994;
    reg _2029;
    wire _1993;
    wire _2030;
    wire _1986;
    wire _1985;
    wire _1987;
    wire _1988;
    wire _1989;
    wire [3:0] _1983;
    reg _1990;
    wire _1991;
    wire [15:0] _1978;
    wire _1980;
    wire [15:0] _1969;
    wire [16:0] _1970;
    wire [16:0] _1971;
    reg [16:0] _1974;
    wire _1975;
    wire _1976;
    wire [15:0] _1965;
    wire _1967;
    wire [16:0] _1958;
    wire [15:0] _1916;
    wire [16:0] _1917;
    wire [16:0] _1959;
    reg [16:0] _1962;
    wire [16:0] _1914;
    wire _1963;
    wire _1964;
    wire _1968;
    wire _1977;
    wire [1:0] _1910;
    reg [15:0] _1911;
    wire _1913;
    wire _1981;
    wire [7:0] _1904;
    wire _1906;
    wire _1907;
    wire _1903;
    wire _1908;
    wire [7:0] _1897;
    wire [7:0] _1895;
    wire [7:0] _1896;
    wire [7:0] _1898;
    wire _1900;
    wire _1901;
    wire _1909;
    wire _1982;
    wire _1992;
    wire _2031;
    wire _2032;
    wire _2036;
    wire f_fire2;
    wire [1:0] _2186;
    wire _1748;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1738;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1732;
    wire [7:0] _1726;
    wire [7:0] f_chgmask0;
    wire [7:0] _1720;
    wire [7:0] f_watch;
    wire [7:0] _1721;
    wire [7:0] _1727;
    wire [7:0] _1733;
    wire [7:0] f_relevant;
    wire [7:0] _1740;
    wire _1742;
    wire _1743;
    wire f_amb_now;
    wire _1745;
    wire _1749;
    wire [7:0] _1712;
    wire [7:0] _3840;
    wire [7:0] _3841;
    wire _3837;
    wire [7:0] _3839;
    wire _3836;
    wire [7:0] _3842;
    wire [7:0] _3844;
    wire [7:0] _126;
    reg [7:0] _1711;
    wire [7:0] f_multi_eff;
    wire [7:0] _1889;
    wire _1891;
    wire _1882;
    wire _1878;
    wire _1879;
    wire _1876;
    wire _1880;
    wire _1883;
    wire [15:0] _1691;
    wire _3849;
    wire _3848;
    wire _3850;
    wire _3847;
    wire _3851;
    wire _3846;
    wire _3852;
    wire [14:0] _3845;
    wire [15:0] _3853;
    wire [15:0] _127;
    reg [15:0] _1692;
    wire [3:0] _1873;
    wire _1875;
    wire _1884;
    wire _1871;
    wire _1867;
    wire _1868;
    wire _1865;
    wire _1869;
    wire _1872;
    wire _1863;
    wire [15:0] _1858;
    wire _1859;
    wire _1853;
    wire _1860;
    wire _1851;
    wire _1861;
    wire _1864;
    wire [1:0] _1850;
    reg _1885;
    wire [1:0] _129;
    wire [1:0] _3854;
    wire [1:0] _130;
    reg [1:0] _1663;
    wire _1665;
    wire _1849;
    wire _1886;
    wire _3858;
    wire _3856;
    wire _3859;
    wire _3861;
    wire _3863;
    wire _131;
    reg _1011;
    wire [7:0] _4361;
    wire _4362;
    wire [7:0] _4327;
    wire [7:0] _4328;
    wire [15:0] _4329;
    wire [15:0] _4323;
    wire [14:0] _4321;
    wire [15:0] _4322;
    wire [15:0] _4324;
    wire [14:0] _4318;
    wire [15:0] _4319;
    wire [14:0] _4311;
    wire [15:0] _4312;
    wire [15:0] _4314;
    wire [14:0] _4308;
    wire [15:0] _4309;
    wire [14:0] _4301;
    wire [15:0] _4302;
    wire [15:0] _4304;
    wire [14:0] _4298;
    wire [15:0] _4299;
    wire [14:0] _4291;
    wire [15:0] _4292;
    wire [15:0] _4294;
    wire [14:0] _4288;
    wire [15:0] _4289;
    wire [14:0] _4281;
    wire [15:0] _4282;
    wire [15:0] _4284;
    wire [14:0] _4278;
    wire [15:0] _4279;
    wire [14:0] _4271;
    wire [15:0] _4272;
    wire [15:0] _4274;
    wire [14:0] _4268;
    wire [15:0] _4269;
    wire [14:0] _4261;
    wire [15:0] _4262;
    wire [15:0] _4264;
    wire [14:0] _4258;
    wire [15:0] _4259;
    wire [14:0] _4251;
    wire [15:0] _4252;
    wire [15:0] _4254;
    wire [14:0] _4248;
    wire [15:0] _4249;
    wire [15:0] _4244;
    wire [15:0] _4245;
    wire _4246;
    wire [15:0] _4255;
    wire _4256;
    wire [15:0] _4265;
    wire _4266;
    wire [15:0] _4275;
    wire _4276;
    wire [15:0] _4285;
    wire _4286;
    wire [15:0] _4295;
    wire _4296;
    wire [15:0] _4305;
    wire _4306;
    wire [15:0] _4315;
    wire _4316;
    wire [15:0] _4325;
    wire [7:0] _4239;
    wire [6:0] _4236;
    wire [7:0] _4238;
    wire [7:0] _4240;
    wire [6:0] _4233;
    wire [7:0] _4235;
    wire [6:0] _4226;
    wire [7:0] _4228;
    wire [7:0] _4230;
    wire [6:0] _4223;
    wire [7:0] _4225;
    wire [6:0] _4216;
    wire [7:0] _4218;
    wire [7:0] _4220;
    wire [6:0] _4213;
    wire [7:0] _4215;
    wire [6:0] _4206;
    wire [7:0] _4208;
    wire [7:0] _4210;
    wire [6:0] _4203;
    wire [7:0] _4205;
    wire [6:0] _4196;
    wire [7:0] _4198;
    wire [7:0] _4200;
    wire [6:0] _4193;
    wire [7:0] _4195;
    wire [6:0] _4186;
    wire [7:0] _4188;
    wire [7:0] _4190;
    wire [6:0] _4183;
    wire [7:0] _4185;
    wire [6:0] _4176;
    wire [7:0] _4178;
    wire [7:0] _4180;
    wire [6:0] _4173;
    wire [7:0] _4175;
    wire [6:0] _4166;
    wire [7:0] _4168;
    wire [7:0] _4170;
    wire [6:0] _4163;
    wire [7:0] _4165;
    reg [7:0] _4159;
    wire _3885;
    wire [7:0] _4160;
    wire [7:0] _3884;
    wire [7:0] _4161;
    wire _4162;
    wire [7:0] _4171;
    wire _4172;
    wire [7:0] _4181;
    wire _4182;
    wire [7:0] _4191;
    wire _4192;
    wire [7:0] _4201;
    wire _4202;
    wire [7:0] _4211;
    wire _4212;
    wire [7:0] _4221;
    wire _4222;
    wire [7:0] _4231;
    wire _4232;
    wire [7:0] _4241;
    wire [15:0] _4242;
    wire _3878;
    wire [15:0] _3881;
    wire _4333;
    wire [15:0] _4335;
    wire [15:0] _4331;
    wire [15:0] _4336;
    wire [15:0] _132;
    reg [15:0] _448;
    wire _4352;
    wire _4348;
    wire _4346;
    wire _4347;
    wire _4349;
    wire _4344;
    wire _4350;
    wire _4354;
    wire _4356;
    wire _133;
    reg _3876;
    wire [15:0] _3882;
    reg [15:0] _4330;
    wire _4360;
    wire _4358;
    wire _4363;
    wire _3869;
    reg _3872;
    wire _3868;
    wire _3873;
    wire _4364;
    wire [1:0] _3864;
    wire _3866;
    wire _3867;
    wire _4366;
    wire _134;
    reg _1656;
    wire [15:0] _4373;
    wire [15:0] _4374;
    wire _4376;
    wire _4367;
    wire _4377;
    wire _4379;
    wire _4380;
    wire _4381;
    wire _4382;
    wire _4384;
    wire _4386;
    wire _135;
    reg _1008;
    wire [2:0] _137;
    wire [1:0] _1650;
    wire _1652;
    wire _1653;
    wire _1657;
    wire [15:0] _139;
    wire [15:0] _141;
    wire [15:0] _4424;
    wire [15:0] _4425;
    wire [15:0] _4426;
    wire _4428;
    wire _4399;
    wire _4400;
    wire _4402;
    wire _4403;
    wire _4404;
    wire _4405;
    wire _4407;
    wire _142;
    reg g_crc_bad;
    wire _4401;
    wire _4418;
    wire [5:0] _4416;
    wire _4417;
    wire _4419;
    wire _4420;
    wire _4421;
    wire _4422;
    wire _4423;
    wire _4411;
    wire _4409;
    wire _4408;
    wire _4410;
    wire _4412;
    wire _143;
    reg g_resid_chk;
    wire _4429;
    wire _4431;
    wire _4433;
    wire _144;
    reg _1005;
    wire _4437;
    wire _4435;
    wire _4438;
    wire _4440;
    wire _4442;
    wire _145;
    reg _1021;
    wire [15:0] _4449;
    wire [15:0] _4450;
    wire _4452;
    wire _4443;
    wire _4453;
    wire _4455;
    wire _4456;
    wire _4457;
    wire _4458;
    wire _4460;
    wire _4462;
    wire _146;
    reg _1018;
    wire [15:0] _148;
    wire [15:0] _150;
    wire [15:0] _4500;
    wire [15:0] _4501;
    wire [15:0] _4502;
    wire _4504;
    wire _4475;
    wire _4476;
    wire _4478;
    wire _4479;
    wire _4480;
    wire _4481;
    wire _4483;
    wire _151;
    reg g_crc_bad_0;
    wire _4477;
    wire _4494;
    wire _4493;
    wire _4495;
    wire _4496;
    wire _4497;
    wire _4498;
    wire _4499;
    wire _4487;
    wire _4485;
    wire _4484;
    wire _4486;
    wire _4488;
    wire _152;
    reg g_resid_chk_0;
    wire _4505;
    wire _4507;
    wire _4509;
    wire _153;
    reg _1015;
    wire [7:0] _155;
    wire [6:0] _1648;
    wire [6:0] _1647;
    wire _1649;
    wire _1645;
    wire _1643;
    wire _1641;
    wire _1639;
    wire _1637;
    wire _1635;
    wire _1633;
    wire _1632;
    wire _1634;
    wire _1636;
    wire _1638;
    wire _1640;
    wire _1642;
    wire _1644;
    wire f_flag6;
    wire [5:0] _1106;
    wire [5:0] _4564;
    wire [5:0] _4547;
    wire [5:0] _4545;
    wire [5:0] _4548;
    wire [5:0] _4541;
    wire [5:0] _4542;
    wire _4537;
    wire _4531;
    wire _4532;
    wire _4520;
    wire _4519;
    wire _4521;
    wire _4514;
    wire _4515;
    wire _4522;
    wire _4511;
    wire _4510;
    wire _4512;
    wire _4513;
    wire _4524;
    wire _156;
    reg _4518;
    wire _4533;
    wire _4530;
    wire _4534;
    wire _4527;
    wire _4528;
    wire _4339;
    wire _4337;
    wire _4338;
    wire _4340;
    reg _4343;
    wire _4525;
    wire _4526;
    wire _4529;
    wire _4535;
    wire _157;
    wire _4538;
    wire _4536;
    wire _4539;
    wire [5:0] _4550;
    reg [5:0] _4553;
    wire [5:0] f_rx_rc;
    wire _3252;
    wire _3269;
    wire _160;
    wire _3270;
    wire _3255;
    wire _3253;
    wire _4560;
    wire _4556;
    wire _4554;
    wire _4555;
    wire _4557;
    wire _4561;
    wire f_rx_push;
    wire _3254;
    wire _3256;
    wire _4543;
    wire [5:0] _4549;
    wire [5:0] _4562;
    reg [5:0] _4565;
    wire [5:0] f_rx_used;
    wire _1107;
    wire _1629;
    wire [6:0] _4636;
    wire [7:0] _4637;
    wire [3:0] _4631;
    wire [3:0] _4630;
    wire [7:0] _4632;
    wire [5:0] _4628;
    wire [7:0] _4629;
    wire [6:0] _4625;
    wire [7:0] _4626;
    wire [1:0] _4623;
    wire _4621;
    wire [1:0] _4624;
    reg [7:0] _4634;
    wire [3:0] _4616;
    wire [7:0] _4617;
    wire [5:0] _4613;
    wire [7:0] _4614;
    wire [6:0] _4610;
    wire [7:0] _4611;
    wire [1:0] _4608;
    wire _4606;
    wire [1:0] _4609;
    reg [7:0] _4619;
    wire [3:0] _4601;
    wire [7:0] _4602;
    wire [5:0] _4598;
    wire [7:0] _4599;
    wire [6:0] _4595;
    wire [7:0] _4596;
    wire [1:0] _4593;
    wire _4591;
    wire [1:0] _4594;
    reg [7:0] _4604;
    wire [3:0] _4586;
    wire [7:0] _4587;
    wire [5:0] _4583;
    wire [7:0] _4584;
    wire [6:0] _4580;
    wire [7:0] _4581;
    wire [1:0] _4578;
    wire _4576;
    wire [1:0] _4579;
    reg [7:0] _4589;
    reg [7:0] _4635;
    wire [7:0] _4638;
    wire _4573;
    wire _4572;
    wire _4571;
    wire _4570;
    wire _4569;
    wire _4568;
    wire _4567;
    wire _4566;
    wire [7:0] _4574;
    wire [7:0] _4156;
    reg [7:0] _4639;
    wire [7:0] _4640;
    wire [7:0] _163;
    reg [7:0] f_tx_sr;
    wire _1625;
    wire [7:0] _165;
    wire [7:0] _4651;
    wire [7:0] _167;
    wire _169;
    wire [7:0] _4652;
    wire [7:0] _4649;
    wire [1:0] _4646;
    wire [1:0] _4644;
    wire [1:0] _4643;
    wire [1:0] _4642;
    wire [1:0] _4641;
    reg [1:0] _4645;
    wire [1:0] _4647;
    reg [7:0] _4653;
    wire [7:0] _4654;
    wire [7:0] _170;
    reg [7:0] _451;
    wire _1621;
    wire f_tx_head_mark;
    wire _4661;
    wire _4663;
    wire _4658;
    wire _4656;
    wire _4659;
    wire _4660;
    wire _4664;
    wire _171;
    reg f_tx_last;
    wire _1842;
    wire _1841;
    wire _1843;
    wire _1844;
    wire _1845;
    wire [3:0] _1839;
    reg _1846;
    wire _1847;
    wire [15:0] _1834;
    wire _1836;
    wire [15:0] _1825;
    wire [16:0] _1826;
    wire [16:0] _1827;
    reg [16:0] _1830;
    wire _1831;
    wire _1832;
    wire [15:0] _1821;
    wire _1823;
    wire [16:0] _1814;
    wire [15:0] _1772;
    wire [16:0] _1773;
    wire [16:0] _1815;
    reg [16:0] _1818;
    wire [16:0] _1770;
    wire _1819;
    wire _1820;
    wire _1824;
    wire _1833;
    wire [15:0] _4685;
    wire [15:0] _4679;
    wire _4675;
    wire _4676;
    wire _4677;
    wire [15:0] _4680;
    wire _4672;
    wire _4673;
    wire [15:0] _4686;
    wire [15:0] _4688;
    wire [15:0] _172;
    reg [15:0] _1322;
    wire _2093;
    wire [2:0] _2095;
    wire _2090;
    wire [2:0] _2092;
    wire _2096;
    wire [2:0] _2097;
    wire _2085;
    wire [2:0] _2087;
    wire _2082;
    wire [2:0] _2084;
    wire _2088;
    wire [2:0] _2089;
    wire _2098;
    wire [2:0] _2099;
    wire _2075;
    wire [2:0] _2077;
    wire _2072;
    wire [2:0] _2074;
    wire _2078;
    wire [2:0] _2079;
    wire _2067;
    wire [2:0] _2069;
    wire [111:0] _2059;
    wire [7:0] _2063;
    wire _2064;
    wire [2:0] _2066;
    wire _2070;
    wire [2:0] _2071;
    wire _2080;
    wire [2:0] _2081;
    wire _2100;
    wire [2:0] _2101;
    reg [2:0] f_adjage3;
    wire _1949;
    wire [2:0] _1951;
    wire _1946;
    wire [2:0] _1948;
    wire _1952;
    wire [2:0] _1953;
    wire _1941;
    wire [2:0] _1943;
    wire _1938;
    wire [2:0] _1940;
    wire _1944;
    wire [2:0] _1945;
    wire _1954;
    wire [2:0] _1955;
    wire _1931;
    wire [2:0] _1933;
    wire _1928;
    wire [2:0] _1930;
    wire _1934;
    wire [2:0] _1935;
    wire _1923;
    wire [2:0] _1925;
    wire [111:0] _1915;
    wire [7:0] _1919;
    wire _1920;
    wire [2:0] _1922;
    wire _1926;
    wire [2:0] _1927;
    wire _1936;
    wire [2:0] _1937;
    wire _1956;
    wire [2:0] _1957;
    reg [2:0] f_adjage2;
    wire _1805;
    wire [2:0] _1807;
    wire _1802;
    wire [2:0] _1804;
    wire _1808;
    wire [2:0] _1809;
    wire _1797;
    wire [2:0] _1799;
    wire _1794;
    wire [2:0] _1796;
    wire _1800;
    wire [2:0] _1801;
    wire _1810;
    wire [2:0] _1811;
    wire _1787;
    wire [2:0] _1789;
    wire _1784;
    wire [2:0] _1786;
    wire _1790;
    wire [2:0] _1791;
    wire _1779;
    wire [2:0] _1781;
    wire [111:0] _1771;
    wire [7:0] _1775;
    wire _1776;
    wire [2:0] _1778;
    wire _1782;
    wire [2:0] _1783;
    wire _1792;
    wire [2:0] _1793;
    wire _1812;
    wire [2:0] _1813;
    reg [2:0] f_adjage1;
    wire [2:0] _1575;
    wire [2:0] _1572;
    wire _4690;
    wire [2:0] _4692;
    wire _4689;
    wire [2:0] _4693;
    wire [2:0] _173;
    reg [2:0] f_tage0;
    wire _1567;
    wire _1568;
    wire _1562;
    wire _1569;
    wire _1570;
    wire [2:0] _1573;
    wire _1559;
    wire _1560;
    wire _1558;
    wire _1561;
    wire [2:0] _1576;
    wire _1555;
    wire _1556;
    wire [2:0] _1577;
    wire _1553;
    wire [2:0] _1578;
    wire [2:0] _1549;
    wire [2:0] _1546;
    wire _4695;
    wire [2:0] _4697;
    wire _4694;
    wire [2:0] _4698;
    wire [2:0] _174;
    reg [2:0] f_tage1;
    wire _1541;
    wire _1542;
    wire _1536;
    wire _1543;
    wire _1544;
    wire [2:0] _1547;
    wire _1533;
    wire _1534;
    wire _1532;
    wire _1535;
    wire [2:0] _1550;
    wire _1529;
    wire _1530;
    wire [2:0] _1551;
    wire _1527;
    wire [2:0] _1552;
    wire _1579;
    wire [2:0] _1580;
    wire [2:0] _1521;
    wire [2:0] _1518;
    wire _4700;
    wire [2:0] _4702;
    wire _4699;
    wire [2:0] _4703;
    wire [2:0] _175;
    reg [2:0] f_tage2;
    wire _1513;
    wire _1514;
    wire _1508;
    wire _1515;
    wire _1516;
    wire [2:0] _1519;
    wire _1505;
    wire _1506;
    wire _1504;
    wire _1507;
    wire [2:0] _1522;
    wire _1501;
    wire _1502;
    wire [2:0] _1523;
    wire _1499;
    wire [2:0] _1524;
    wire [2:0] _1495;
    wire [2:0] _1492;
    wire _4705;
    wire [2:0] _4707;
    wire _4704;
    wire [2:0] _4708;
    wire [2:0] _176;
    reg [2:0] f_tage3;
    wire _1487;
    wire _1488;
    wire _1482;
    wire _1489;
    wire _1490;
    wire [2:0] _1493;
    wire _1479;
    wire _1480;
    wire _1478;
    wire _1481;
    wire [2:0] _1496;
    wire _1475;
    wire _1476;
    wire [2:0] _1497;
    wire _1473;
    wire [2:0] _1498;
    wire _1525;
    wire [2:0] _1526;
    wire _1581;
    wire [2:0] _1582;
    wire [2:0] _1465;
    wire [2:0] _1462;
    wire _4710;
    wire [2:0] _4712;
    wire _4709;
    wire [2:0] _4713;
    wire [2:0] _177;
    reg [2:0] f_tage4;
    wire _1457;
    wire _1458;
    wire _1452;
    wire _1459;
    wire _1460;
    wire [2:0] _1463;
    wire _1449;
    wire _1450;
    wire _1448;
    wire _1451;
    wire [2:0] _1466;
    wire _1445;
    wire _1446;
    wire [2:0] _1467;
    wire _1443;
    wire [2:0] _1468;
    wire [2:0] _1439;
    wire [2:0] _1436;
    wire _4715;
    wire [2:0] _4717;
    wire _4714;
    wire [2:0] _4718;
    wire [2:0] _178;
    reg [2:0] f_tage5;
    wire _1431;
    wire _1432;
    wire _1426;
    wire _1433;
    wire _1434;
    wire [2:0] _1437;
    wire _1423;
    wire _1424;
    wire _1422;
    wire _1425;
    wire [2:0] _1440;
    wire _1419;
    wire _1420;
    wire [2:0] _1441;
    wire _1417;
    wire [2:0] _1442;
    wire _1469;
    wire [2:0] _1470;
    wire [2:0] _1411;
    wire [2:0] _1408;
    wire _4720;
    wire [2:0] _4722;
    wire _4719;
    wire [2:0] _4723;
    wire [2:0] _179;
    reg [2:0] f_tage6;
    wire _1403;
    wire _1404;
    wire _1398;
    wire _1405;
    wire _1406;
    wire [2:0] _1409;
    wire _1395;
    wire _1396;
    wire _1394;
    wire _1397;
    wire [2:0] _1412;
    wire _1391;
    wire _1392;
    wire [2:0] _1413;
    wire _1389;
    wire [2:0] _1414;
    wire [2:0] _1385;
    wire [2:0] _1382;
    wire _4725;
    wire [2:0] _4727;
    wire _4724;
    wire [2:0] _4728;
    wire [2:0] _180;
    reg [2:0] f_tage7;
    wire _1363;
    wire _1364;
    wire _1358;
    wire _1365;
    wire _1380;
    wire [2:0] _1383;
    wire _1355;
    wire _1356;
    wire _1354;
    wire _1357;
    wire [2:0] _1386;
    wire _1351;
    wire _1352;
    wire [2:0] _1387;
    wire _4731;
    wire [127:0] _4732;
    wire _4729;
    wire [127:0] _4733;
    wire [127:0] _181;
    reg [127:0] _1282;
    wire _1340;
    wire _1341;
    wire [127:0] _1342;
    wire _4736;
    wire [127:0] _4737;
    wire _4734;
    wire [127:0] _4738;
    wire [127:0] _182;
    reg [127:0] _1279;
    wire _1336;
    wire _1337;
    wire [127:0] _1338;
    wire _4741;
    wire [127:0] _4742;
    wire _4739;
    wire [127:0] _4743;
    wire [127:0] _183;
    reg [127:0] _1276;
    wire _1332;
    wire _1333;
    wire [127:0] _1334;
    wire _6465;
    wire _6466;
    wire _6464;
    wire _6467;
    wire _6459;
    wire [127:0] _185;
    wire [7:0] _6455;
    wire [3:0] _6452;
    wire _6454;
    wire [7:0] _6456;
    wire [7:0] _6450;
    wire [3:0] _6447;
    wire _6449;
    wire [7:0] _6451;
    wire [7:0] _6445;
    wire [3:0] _6443;
    wire [3:0] _6442;
    wire _6444;
    wire [7:0] _6446;
    wire [7:0] _6440;
    wire [3:0] _6438;
    wire [3:0] _6437;
    wire _6439;
    wire [7:0] _6441;
    wire [7:0] _6435;
    wire [3:0] _6433;
    wire [3:0] _6432;
    wire _6434;
    wire [7:0] _6436;
    wire [7:0] _6430;
    wire [3:0] _6428;
    wire [3:0] _6427;
    wire _6429;
    wire [7:0] _6431;
    wire [7:0] _6425;
    wire [3:0] _6423;
    wire [3:0] _6422;
    wire _6424;
    wire [7:0] _6426;
    wire [7:0] _6420;
    wire [3:0] _6418;
    wire [3:0] _6417;
    wire _6419;
    wire [7:0] _6421;
    wire [7:0] _6415;
    wire [3:0] _6412;
    wire _6414;
    wire [7:0] _6416;
    wire [7:0] _6410;
    wire [3:0] _6408;
    wire [3:0] _6407;
    wire _6409;
    wire [7:0] _6411;
    wire [7:0] _6405;
    wire [3:0] _6403;
    wire [3:0] _6402;
    wire _6404;
    wire [7:0] _6406;
    wire [7:0] _6400;
    wire [3:0] _6398;
    wire [3:0] _6397;
    wire _6399;
    wire [7:0] _6401;
    wire [7:0] _6395;
    wire [3:0] _6393;
    wire [3:0] _6392;
    wire _6394;
    wire [7:0] _6396;
    wire [7:0] _6390;
    wire [3:0] _6388;
    wire [3:0] _6387;
    wire _6389;
    wire [7:0] _6391;
    wire [7:0] _6385;
    wire [3:0] _6383;
    wire [3:0] _6382;
    wire _6384;
    wire [7:0] _6386;
    wire [7:0] _187;
    wire [7:0] _4751;
    wire [7:0] _188;
    reg [7:0] _4750;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4758;
    wire [7:0] _190;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4765;
    wire [7:0] _192;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _6380;
    wire [7:0] _6379;
    wire [3:0] _6376;
    wire _6378;
    wire [7:0] _6381;
    wire [127:0] _6457;
    wire [127:0] _6458;
    reg [127:0] _6460[0:255];
    wire [1:0] _6373;
    wire [5:0] _194;
    wire [5:0] _4778;
    wire [5:0] _4777;
    wire [5:0] _4776;
    wire [5:0] _4775;
    reg [5:0] _4779;
    wire _4780;
    wire _4781;
    wire [5:0] _4782;
    wire [5:0] _196;
    wire [5:0] _4769;
    wire [5:0] _197;
    reg [5:0] _4768;
    wire [1:0] f_policy;
    wire _4772;
    wire [5:0] _4773;
    wire [5:0] _4774;
    wire [5:0] _4783;
    wire _4770;
    wire [5:0] _4784;
    wire [5:0] _4785;
    wire [5:0] _198;
    reg [5:0] _2266;
    wire [7:0] _6374;
    wire [12:0] _4789;
    wire [12:0] _4787;
    wire [12:0] _4790;
    wire [12:0] _199;
    reg [12:0] f_sw_cnt;
    wire [7:0] _6371;
    wire [7:0] _201;
    reg [11:0] _5206;
    wire [11:0] _5203;
    wire [11:0] _4794;
    wire [11:0] _4795;
    wire [11:0] _202;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5204;
    wire [11:0] _5200;
    wire [11:0] _4799;
    wire [11:0] _4800;
    wire [11:0] _203;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5201;
    wire [11:0] _4804;
    wire [11:0] _204;
    reg [11:0] _4803;
    wire [11:0] _5202;
    wire [11:0] _5205;
    wire _2462;
    wire _4869;
    wire _4870;
    wire _4866;
    wire _4867;
    wire _4871;
    wire _4873;
    wire _4746;
    wire [11:0] _206;
    wire [12:0] _2387;
    wire _2390;
    wire _2391;
    wire _208;
    wire _4808;
    wire _209;
    reg _4807;
    wire _4862;
    wire _4863;
    wire _210;
    reg _461;
    wire _4864;
    wire _211;
    wire _2392;
    wire _2393;
    wire _4744;
    wire _213;
    wire _4745;
    wire _4747;
    wire _4875;
    wire _4877;
    wire _214;
    reg _4860;
    wire _4855;
    wire _4856;
    wire _4832;
    wire _4833;
    wire _4834;
    wire _4857;
    wire f_pkt_gh;
    wire _6365;
    wire _6363;
    wire _4827;
    wire _4822;
    wire _6344;
    wire _6345;
    wire _6346;
    wire [1:0] _6349;
    wire _6337;
    wire _6338;
    wire _6339;
    wire _6340;
    wire [1:0] _6342;
    wire [2:0] _6323;
    wire [2:0] _6320;
    wire _6316;
    wire _6314;
    wire _6315;
    wire _6317;
    wire [2:0] _6321;
    wire _6312;
    wire [2:0] _6324;
    wire _6325;
    wire [2:0] _6306;
    wire _6302;
    wire _6300;
    wire _6301;
    wire _6303;
    wire [2:0] _6307;
    wire _6298;
    wire [2:0] _6309;
    wire _6310;
    wire _6326;
    wire _6327;
    wire _6328;
    wire _6294;
    wire _6292;
    wire _6295;
    wire [15:0] _6287;
    wire _6288;
    wire _6285;
    wire _6289;
    wire _6283;
    wire _6284;
    wire _6290;
    wire _6296;
    wire _6329;
    wire [1:0] _6331;
    wire [1:0] _6333;
    wire [1:0] _6279;
    wire _6273;
    wire [1:0] _6275;
    wire [1:0] _6277;
    wire [1:0] _6280;
    wire _4908;
    wire _4909;
    wire _215;
    reg _4880;
    wire _4921;
    wire _4919;
    wire _4920;
    reg _4922;
    wire _4923;
    wire _4924;
    wire _4916;
    wire _4913;
    wire _4910;
    wire _4911;
    wire _4914;
    wire _4915;
    wire _4917;
    wire _4925;
    wire _4927;
    wire _4929;
    wire _4931;
    wire _4933;
    wire _216;
    reg f_lane0_out;
    wire _696;
    wire _697;
    wire _690;
    wire _691;
    wire _687;
    wire _218;
    wire _684;
    wire _685;
    wire _686;
    wire _688;
    wire _692;
    wire _693;
    wire _698;
    wire [1:0] _6282;
    wire _660;
    wire _657;
    wire [13:0] _648;
    wire [15:0] _649;
    wire [14:0] _645;
    wire [15:0] _646;
    wire [15:0] _650;
    wire [14:0] _642;
    wire [15:0] _643;
    wire _640;
    wire [15:0] _651;
    reg [15:0] _654;
    wire _655;
    wire _639;
    wire _656;
    wire _631;
    wire [17:0] _608;
    wire [18:0] _604;
    wire [18:0] _602;
    reg [18:0] _605;
    wire _606;
    wire _607;
    wire [18:0] _609;
    wire [17:0] _600;
    wire _598;
    wire _599;
    wire [18:0] _601;
    wire _610;
    wire [17:0] _595;
    wire _590;
    wire _589;
    wire _591;
    wire [16:0] _585;
    wire _578;
    wire [1:0] _579;
    wire [3:0] _580;
    wire [7:0] _581;
    wire [15:0] _582;
    wire [16:0] _583;
    wire [16:0] _576;
    wire [16:0] _584;
    wire _568;
    wire _6269;
    wire _6266;
    wire _6267;
    wire _6268;
    wire _634;
    wire _635;
    wire [15:0] _575;
    wire [15:0] _6252;
    wire [15:0] _6253;
    wire [15:0] _6254;
    wire [15:0] _6256;
    wire [15:0] _6258;
    wire _4965;
    wire [16:0] _4957;
    reg [16:0] _4960;
    wire [16:0] _4952;
    wire [16:0] _4951;
    wire [16:0] _4953;
    reg [16:0] _4956;
    wire [7:0] _220;
    wire [8:0] _4969;
    wire [7:0] _4971;
    wire [7:0] _4972;
    wire [7:0] _4973;
    wire [7:0] _4975;
    wire [7:0] _221;
    reg [7:0] _4942;
    wire [8:0] _4968;
    wire [8:0] _4970;
    wire _4976;
    wire _4977;
    wire _4978;
    wire _4980;
    wire _222;
    reg g_extra;
    wire [16:0] _4961;
    wire [16:0] _4947;
    wire _4962;
    wire _4945;
    wire _4944;
    wire _4946;
    wire _4963;
    wire _4966;
    wire _4943;
    wire _4967;
    wire [15:0] _6260;
    wire _4938;
    wire _6249;
    wire _6242;
    wire _2310;
    wire _2303;
    wire [2:0] _224;
    wire [2:0] _6231;
    wire [2:0] _6232;
    wire [2:0] _6227;
    wire _6223;
    wire _6221;
    wire _6222;
    wire _6224;
    wire [2:0] _6228;
    wire _6219;
    wire [2:0] _6233;
    wire [2:0] _6234;
    wire [2:0] _6213;
    wire [2:0] _6214;
    wire [2:0] _6209;
    wire _6205;
    wire _6203;
    wire _6204;
    wire _6206;
    wire [2:0] _6210;
    wire _6201;
    wire [2:0] _6215;
    wire [7:0] _4996;
    wire [7:0] _4997;
    wire [7:0] _225;
    reg [7:0] g_lim;
    wire [15:0] _1036;
    wire [15:0] _227;
    wire [14:0] _4447;
    wire [15:0] _4448;
    wire [15:0] _4998;
    wire [15:0] _4999;
    wire [15:0] _5000;
    wire [15:0] _5002;
    wire [15:0] _228;
    reg [15:0] g_sr;
    wire [3:0] _4988;
    wire [3:0] _230;
    wire _4989;
    wire [3:0] _4990;
    wire [7:0] _4992;
    wire [7:0] _4986;
    wire [7:0] _4993;
    wire [15:0] _4994;
    wire _4995;
    wire _5023;
    wire [5:0] _5009;
    wire _5010;
    wire [9:0] _5005;
    wire _5007;
    wire _5003;
    wire _232;
    wire _5004;
    wire _5008;
    wire _5011;
    wire _5013;
    wire _5014;
    wire _5015;
    wire _5016;
    wire _5017;
    wire _5019;
    wire _5021;
    wire _233;
    reg g_len_cap;
    wire _5024;
    wire _5026;
    wire _234;
    reg g_len_known;
    wire [15:0] _1037;
    wire [15:0] _6193;
    wire [15:0] _6194;
    wire [15:0] _6195;
    wire _6168;
    wire _4904;
    wire _4903;
    wire _4902;
    wire _4901;
    wire _4900;
    wire _4899;
    wire _4898;
    wire _4894;
    wire _4893;
    wire _4892;
    wire _4891;
    wire _4890;
    wire _4889;
    wire _4888;
    wire _5037;
    wire _5039;
    wire _5041;
    wire _235;
    reg _4826;
    wire [7:0] _5045;
    wire [7:0] _236;
    reg [7:0] _5044;
    wire [7:0] _237;
    wire _4881;
    wire _4882;
    wire [7:0] _4883;
    wire _238;
    wire _2308;
    wire [5:0] _6069;
    wire [5:0] _6067;
    wire [5:0] _6070;
    wire _1109;
    wire _3958;
    wire _3955;
    wire _240;
    wire _3956;
    wire _6063;
    wire _1219;
    wire _1220;
    wire _1213;
    wire [2:0] _1207;
    wire _1202;
    wire g_tx_bit;
    wire _1203;
    wire _1204;
    wire _1205;
    wire [2:0] _1208;
    wire _1210;
    wire _1211;
    wire _1176;
    wire _1212;
    wire _1214;
    reg _1217;
    wire _1169;
    wire [5:0] _1160;
    wire _1161;
    wire _1162;
    wire [9:0] _1156;
    wire _1158;
    wire _1159;
    wire _1163;
    wire _6051;
    wire _6052;
    wire _6053;
    wire [1:0] _6056;
    wire _6044;
    wire _6045;
    wire _6046;
    wire _6047;
    wire [1:0] _6049;
    wire [2:0] _6030;
    wire [2:0] _6027;
    wire _6023;
    wire _6021;
    wire _6022;
    wire _6024;
    wire [2:0] _6028;
    wire _6019;
    wire [2:0] _6031;
    wire _6032;
    wire [2:0] _6013;
    wire _6009;
    wire _6007;
    wire _6008;
    wire _6010;
    wire [2:0] _6014;
    wire _6005;
    wire [2:0] _6016;
    wire _6017;
    wire _6033;
    wire _6034;
    wire _6035;
    wire _6001;
    wire _5999;
    wire _6002;
    wire [15:0] _5994;
    wire _5995;
    wire _5992;
    wire _5996;
    wire _5990;
    wire _5991;
    wire _5997;
    wire _6003;
    wire _6036;
    wire [1:0] _6038;
    wire [1:0] _6040;
    wire [1:0] _5986;
    wire _5980;
    wire [1:0] _5982;
    wire [1:0] _5984;
    wire [1:0] _5987;
    wire _5076;
    wire _5077;
    wire _241;
    reg _5048;
    wire _5089;
    wire _5087;
    wire _5088;
    reg _5090;
    wire _5091;
    wire _5092;
    wire _5084;
    wire _5081;
    wire _5078;
    wire _5079;
    wire _5082;
    wire _5083;
    wire _5085;
    wire _5093;
    wire _5095;
    wire _5097;
    wire _5099;
    wire _5101;
    wire _242;
    reg f_lane1_out;
    wire _951;
    wire _952;
    wire _915;
    wire _912;
    wire [13:0] _903;
    wire [15:0] _904;
    wire [14:0] _900;
    wire [15:0] _901;
    wire [15:0] _905;
    wire [14:0] _897;
    wire [15:0] _898;
    wire _895;
    wire [15:0] _906;
    reg [15:0] _909;
    wire _910;
    wire _894;
    wire _911;
    wire _886;
    wire [17:0] _863;
    wire [18:0] _857;
    reg [18:0] _860;
    wire _861;
    wire _862;
    wire [18:0] _864;
    wire [17:0] _855;
    wire _853;
    wire _854;
    wire [18:0] _856;
    wire _865;
    wire [17:0] _850;
    wire _845;
    wire _844;
    wire _846;
    wire [16:0] _840;
    wire _833;
    wire [1:0] _834;
    wire [3:0] _835;
    wire [7:0] _836;
    wire [15:0] _837;
    wire [16:0] _838;
    wire [16:0] _831;
    wire [16:0] _839;
    wire _824;
    wire _5976;
    wire _5973;
    wire _5974;
    wire _5975;
    wire _889;
    wire _890;
    wire [15:0] _830;
    wire [15:0] _5959;
    wire [15:0] _5960;
    wire [15:0] _5961;
    wire [15:0] _5963;
    wire [15:0] _5965;
    wire _5133;
    wire [16:0] _5125;
    reg [16:0] _5128;
    wire [16:0] _5119;
    wire [16:0] _5121;
    reg [16:0] _5124;
    wire [7:0] _244;
    wire [8:0] _5137;
    wire [7:0] _5139;
    wire [7:0] _5140;
    wire [7:0] _5141;
    wire [7:0] _5143;
    wire [7:0] _245;
    reg [7:0] _5110;
    wire [8:0] _5136;
    wire [8:0] _5138;
    wire _5144;
    wire _5145;
    wire _5146;
    wire _5148;
    wire _246;
    reg g_extra_0;
    wire [16:0] _5129;
    wire [16:0] _5115;
    wire _5130;
    wire _5113;
    wire _5112;
    wire _5114;
    wire _5131;
    wire _5134;
    wire _5111;
    wire _5135;
    wire [15:0] _5967;
    wire _5106;
    wire _5956;
    wire _5949;
    wire _2326;
    wire _2319;
    wire [2:0] _248;
    wire [2:0] _5938;
    wire [2:0] _5939;
    wire [2:0] _5934;
    wire _5930;
    wire _5928;
    wire _5929;
    wire _5931;
    wire [2:0] _5935;
    wire _5926;
    wire [2:0] _5940;
    wire [2:0] _5941;
    wire [2:0] _5920;
    wire [2:0] _5921;
    wire [2:0] _5916;
    wire _5912;
    wire _5910;
    wire _5911;
    wire _5913;
    wire [2:0] _5917;
    wire _5908;
    wire [2:0] _5922;
    wire [7:0] _5164;
    wire [7:0] _5165;
    wire [7:0] _249;
    reg [7:0] g_lim_0;
    wire [15:0] _1152;
    wire [15:0] _251;
    wire [14:0] _4371;
    wire [15:0] _4372;
    wire [15:0] _5166;
    wire [15:0] _5167;
    wire [15:0] _5168;
    wire [15:0] _5170;
    wire [15:0] _252;
    reg [15:0] g_sr_0;
    wire [3:0] _5156;
    wire [3:0] _254;
    wire _5157;
    wire [3:0] _5158;
    wire [7:0] _5160;
    wire [5:0] _256;
    wire [7:0] _5154;
    wire [7:0] _5161;
    wire [15:0] _5162;
    wire _5163;
    wire _5191;
    wire [5:0] _5177;
    wire _5178;
    wire [9:0] _5173;
    wire _5175;
    wire _5171;
    wire _258;
    wire _5172;
    wire _5176;
    wire _5179;
    wire _5181;
    wire _5182;
    wire _5183;
    wire _5184;
    wire _5185;
    wire _5187;
    wire _5189;
    wire _259;
    reg g_len_cap_0;
    wire _5192;
    wire _5194;
    wire _260;
    reg g_len_known_0;
    wire [15:0] _1153;
    wire [15:0] _5900;
    wire [15:0] _5901;
    wire [15:0] _5902;
    wire _5875;
    wire _5072;
    wire _5071;
    wire _5070;
    wire _5069;
    wire _5068;
    wire _5067;
    wire _5066;
    wire _5062;
    wire _5061;
    wire _5060;
    wire _5059;
    wire _5058;
    wire _5057;
    wire _5056;
    wire [7:0] _483;
    wire [7:0] _482;
    wire [7:0] _481;
    wire [7:0] _480;
    wire [7:0] _479;
    wire [7:0] _478;
    wire [7:0] _477;
    wire [7:0] _476;
    wire [7:0] _475;
    wire [7:0] _474;
    wire [7:0] _473;
    wire [7:0] _472;
    wire [7:0] _471;
    wire [7:0] _470;
    wire [7:0] _469;
    wire [7:0] _468;
    wire [3:0] _5208;
    wire [3:0] _261;
    reg [3:0] _467;
    reg [7:0] _484;
    wire _4853;
    wire _4854;
    wire _2479;
    wire _2480;
    wire [12:0] _2474;
    wire [11:0] _263;
    wire [12:0] _2473;
    wire [12:0] f_pkt_addr1;
    wire _2476;
    wire _2477;
    wire [11:0] _265;
    wire [11:0] _5221;
    wire [11:0] _5222;
    wire [11:0] _5219;
    wire _5217;
    wire [11:0] _5220;
    wire _2468;
    wire f_pkt_wr1;
    wire _5210;
    wire _5212;
    wire _5214;
    wire _266;
    reg f_pkt_wv1;
    wire _2450;
    wire _2470;
    wire _2445;
    wire f_pkt_push1;
    wire _2471;
    wire f_pkt_acc1;
    wire [11:0] _5223;
    wire [11:0] _5225;
    wire [11:0] _267;
    reg [11:0] _454;
    wire _2472;
    wire _2478;
    wire _2481;
    wire _4850;
    wire _4845;
    wire _2347;
    wire _5233;
    wire _5235;
    wire _268;
    reg _4839;
    wire _4835;
    wire _4836;
    wire _4840;
    wire _4841;
    wire _4846;
    wire _4851;
    wire f_pkt_tx_req1;
    wire _5198;
    wire _5259;
    wire [6:0] _443;
    wire _5239;
    wire [6:0] _270;
    wire _5237;
    wire _5240;
    wire [6:0] _5242;
    wire [6:0] _5243;
    wire [6:0] _271;
    reg [6:0] _445;
    wire [12:0] _2389;
    wire _2503;
    wire _2504;
    wire [12:0] _2498;
    wire [11:0] _273;
    wire [12:0] _2497;
    wire [12:0] f_pkt_addr0;
    wire _2500;
    wire _2501;
    wire [11:0] _275;
    wire [11:0] _5249;
    wire [11:0] _5246;
    wire _5244;
    wire [11:0] _5247;
    wire [11:0] _5250;
    wire [11:0] _5252;
    wire [11:0] _276;
    reg [11:0] _457;
    wire _2496;
    wire _2502;
    wire _2505;
    wire [1:0] _5255;
    wire [1:0] _5257;
    wire [1:0] _277;
    reg [1:0] _2466;
    wire _2492;
    wire f_pkt_wr0;
    wire _2490;
    wire _2494;
    wire _2485;
    wire f_pkt_push0;
    wire _2495;
    wire f_pkt_acc0;
    wire _5261;
    wire _5263;
    wire _278;
    reg f_pkt_wv0;
    wire _4830;
    wire _4831;
    wire _5195;
    wire _5196;
    wire _5197;
    wire f_pkt_g1;
    wire _5264;
    wire _5266;
    wire _5268;
    wire _279;
    reg _4849;
    wire [7:0] _5272;
    wire [7:0] _280;
    reg [7:0] _5271;
    wire [7:0] _281;
    wire _4150;
    wire _4151;
    wire [8:0] _4148;
    reg [8:0] _4152;
    wire _4144;
    wire _4145;
    reg [8:0] _4146;
    wire _4138;
    wire _4139;
    reg [8:0] _4140;
    wire _4132;
    wire _4133;
    reg [8:0] _4134;
    wire _4126;
    wire _4127;
    reg [8:0] _4128;
    wire _4120;
    wire _4121;
    reg [8:0] _4122;
    wire _4114;
    wire _4115;
    reg [8:0] _4116;
    wire _4108;
    wire _4109;
    reg [8:0] _4110;
    wire _4102;
    wire _4103;
    reg [8:0] _4104;
    wire _4096;
    wire _4097;
    reg [8:0] _4098;
    wire _4090;
    wire _4091;
    reg [8:0] _4092;
    wire _4084;
    wire _4085;
    reg [8:0] _4086;
    wire _4078;
    wire _4079;
    reg [8:0] _4080;
    wire _4072;
    wire _4073;
    reg [8:0] _4074;
    wire _4066;
    wire _4067;
    reg [8:0] _4068;
    wire _4060;
    wire _4061;
    reg [8:0] _4062;
    wire _4054;
    wire _4055;
    reg [8:0] _4056;
    wire _4048;
    wire _4049;
    reg [8:0] _4050;
    wire _4042;
    wire _4043;
    reg [8:0] _4044;
    wire _4036;
    wire _4037;
    reg [8:0] _4038;
    wire _4030;
    wire _4031;
    reg [8:0] _4032;
    wire _4024;
    wire _4025;
    reg [8:0] _4026;
    wire _4018;
    wire _4019;
    reg [8:0] _4020;
    wire _4012;
    wire _4013;
    reg [8:0] _4014;
    wire _4006;
    wire _4007;
    reg [8:0] _4008;
    wire _4000;
    wire _4001;
    reg [8:0] _4002;
    wire _3994;
    wire _3995;
    reg [8:0] _3996;
    wire _3988;
    wire _3989;
    reg [8:0] _3990;
    wire _3982;
    wire _3983;
    reg [8:0] _3984;
    wire _3976;
    wire _3977;
    reg [8:0] _3978;
    wire _3970;
    wire _3971;
    reg [8:0] _3972;
    wire [4:0] _5274;
    wire [4:0] _5275;
    wire [4:0] _282;
    reg [4:0] _3962;
    wire _3964;
    wire _3965;
    wire _5282;
    wire [7:0] _5283;
    wire [7:0] _5281;
    wire [7:0] _5284;
    wire [7:0] _283;
    reg [7:0] _5280;
    wire [7:0] _5772;
    wire [7:0] _5292;
    wire [7:0] _5290;
    wire [7:0] _5293;
    wire [7:0] _5294;
    wire [7:0] _284;
    reg [7:0] _5289;
    wire _3938;
    wire [7:0] _3940;
    wire _3936;
    wire [7:0] _3937;
    wire [7:0] _3941;
    wire [1:0] _3931;
    wire [7:0] _3933;
    wire [1:0] _3929;
    wire [7:0] _3930;
    wire [7:0] _3934;
    wire [2:0] _3924;
    wire [7:0] _3926;
    wire [2:0] _3922;
    wire [7:0] _3923;
    wire [7:0] _3927;
    wire [3:0] _3917;
    wire [7:0] _3919;
    wire [3:0] _3915;
    wire [7:0] _3916;
    wire [7:0] _3920;
    wire [4:0] _3910;
    wire [7:0] _3912;
    wire [4:0] _3908;
    wire [7:0] _3909;
    wire [7:0] _3913;
    wire [5:0] _3903;
    wire [7:0] _3905;
    wire [5:0] _3901;
    wire [7:0] _3902;
    wire [7:0] _3906;
    wire [6:0] _3896;
    wire [7:0] _3898;
    wire [6:0] _3894;
    wire [7:0] _3895;
    wire [7:0] _3899;
    wire _5298;
    wire _5300;
    wire _5296;
    wire _5302;
    wire _5303;
    wire _285;
    reg f_rx_msb;
    wire [7:0] _3892;
    wire [3:0] _3887;
    wire [2:0] _3888;
    reg [7:0] _3942;
    wire [3:0] _5615;
    wire [3:0] _5614;
    wire [7:0] _5616;
    wire [1:0] _5612;
    wire [5:0] _5611;
    wire [7:0] _5613;
    wire [1:0] _5601;
    wire _5599;
    wire [1:0] _5602;
    reg [7:0] _5607;
    wire [3:0] _5596;
    wire [7:0] _5597;
    wire [5:0] _5592;
    wire [7:0] _5593;
    wire [6:0] _5588;
    wire [7:0] _5589;
    wire _5586;
    wire [7:0] _5590;
    wire _5585;
    wire [7:0] _5594;
    wire _5584;
    wire [7:0] _5598;
    wire [7:0] _5608;
    wire _5609;
    wire [6:0] _5583;
    wire [7:0] _5610;
    wire [1:0] _5581;
    wire _5579;
    wire [1:0] _5582;
    reg [7:0] _5617;
    wire [3:0] _5576;
    wire [3:0] _5575;
    wire [7:0] _5577;
    wire [1:0] _5573;
    wire [5:0] _5572;
    wire [7:0] _5574;
    wire [1:0] _5562;
    wire _5560;
    wire [1:0] _5563;
    reg [7:0] _5568;
    wire [3:0] _5557;
    wire [7:0] _5558;
    wire [5:0] _5553;
    wire [7:0] _5554;
    wire [6:0] _5549;
    wire [7:0] _5550;
    wire _5547;
    wire [7:0] _5551;
    wire _5546;
    wire [7:0] _5555;
    wire _5545;
    wire [7:0] _5559;
    wire [7:0] _5569;
    wire _5570;
    wire [6:0] _5544;
    wire [7:0] _5571;
    wire [1:0] _5542;
    wire _5540;
    wire [1:0] _5543;
    reg [7:0] _5578;
    wire [3:0] _5537;
    wire [3:0] _5536;
    wire [7:0] _5538;
    wire [1:0] _5534;
    wire [5:0] _5533;
    wire [7:0] _5535;
    wire [1:0] _5523;
    wire _5521;
    wire [1:0] _5524;
    reg [7:0] _5529;
    wire [3:0] _5518;
    wire [7:0] _5519;
    wire [5:0] _5514;
    wire [7:0] _5515;
    wire [6:0] _5510;
    wire [7:0] _5511;
    wire _5508;
    wire [7:0] _5512;
    wire _5507;
    wire [7:0] _5516;
    wire _5506;
    wire [7:0] _5520;
    wire [7:0] _5530;
    wire _5531;
    wire [6:0] _5505;
    wire [7:0] _5532;
    wire [1:0] _5503;
    wire _5501;
    wire [1:0] _5504;
    reg [7:0] _5539;
    wire [3:0] _5498;
    wire [3:0] _5497;
    wire [7:0] _5499;
    wire [1:0] _5495;
    wire [5:0] _5494;
    wire [7:0] _5496;
    wire [1:0] _5484;
    wire _5482;
    wire [1:0] _5485;
    reg [7:0] _5490;
    wire [3:0] _5479;
    wire [7:0] _5480;
    wire [5:0] _5475;
    wire [7:0] _5476;
    wire [6:0] _5471;
    wire [7:0] _5472;
    wire _5469;
    wire [7:0] _5473;
    wire _5468;
    wire [7:0] _5477;
    wire _5467;
    wire [7:0] _5481;
    wire [7:0] _5491;
    wire _5492;
    wire [6:0] _5466;
    wire [7:0] _5493;
    wire [1:0] _5464;
    wire _5462;
    wire [1:0] _5465;
    reg [7:0] _5500;
    reg [7:0] _5618;
    wire [3:0] _5458;
    wire [3:0] _5457;
    wire [7:0] _5459;
    wire [5:0] _5455;
    wire [1:0] _5454;
    wire [7:0] _5456;
    wire [6:0] _5452;
    wire [1:0] _5443;
    wire _5441;
    wire [1:0] _5444;
    reg [7:0] _5449;
    wire [3:0] _5438;
    wire [7:0] _5439;
    wire [5:0] _5434;
    wire [7:0] _5435;
    wire [6:0] _5430;
    wire [7:0] _5431;
    wire _5428;
    wire [7:0] _5432;
    wire _5427;
    wire [7:0] _5436;
    wire _5426;
    wire [7:0] _5440;
    wire [7:0] _5450;
    wire _5451;
    wire [7:0] _5453;
    wire [1:0] _5424;
    wire _5422;
    wire [1:0] _5425;
    reg [7:0] _5460;
    wire [3:0] _5419;
    wire [3:0] _5418;
    wire [7:0] _5420;
    wire [5:0] _5416;
    wire [1:0] _5415;
    wire [7:0] _5417;
    wire [6:0] _5413;
    wire [1:0] _5404;
    wire _5402;
    wire [1:0] _5405;
    reg [7:0] _5410;
    wire [3:0] _5399;
    wire [7:0] _5400;
    wire [5:0] _5395;
    wire [7:0] _5396;
    wire [6:0] _5391;
    wire [7:0] _5392;
    wire _5389;
    wire [7:0] _5393;
    wire _5388;
    wire [7:0] _5397;
    wire _5387;
    wire [7:0] _5401;
    wire [7:0] _5411;
    wire _5412;
    wire [7:0] _5414;
    wire [1:0] _5385;
    wire _5383;
    wire [1:0] _5386;
    reg [7:0] _5421;
    wire [3:0] _5380;
    wire [3:0] _5379;
    wire [7:0] _5381;
    wire [5:0] _5377;
    wire [1:0] _5376;
    wire [7:0] _5378;
    wire [6:0] _5374;
    wire [1:0] _5365;
    wire _5363;
    wire [1:0] _5366;
    reg [7:0] _5371;
    wire [3:0] _5360;
    wire [7:0] _5361;
    wire [5:0] _5356;
    wire [7:0] _5357;
    wire [6:0] _5352;
    wire [7:0] _5353;
    wire _5350;
    wire [7:0] _5354;
    wire _5349;
    wire [7:0] _5358;
    wire _5348;
    wire [7:0] _5362;
    wire [7:0] _5372;
    wire _5373;
    wire [7:0] _5375;
    wire [1:0] _5346;
    wire _5344;
    wire [1:0] _5347;
    reg [7:0] _5382;
    wire [3:0] _5341;
    wire [3:0] _5340;
    wire [7:0] _5342;
    wire [5:0] _5338;
    wire [1:0] _5337;
    wire [7:0] _5339;
    wire [6:0] _5335;
    wire [1:0] _5326;
    wire _5324;
    wire [1:0] _5327;
    reg [7:0] _5332;
    wire [3:0] _5321;
    wire [7:0] _5322;
    wire [5:0] _5317;
    wire [7:0] _5318;
    wire [6:0] _5313;
    wire [7:0] _5314;
    wire _5311;
    wire [7:0] _5315;
    wire _5310;
    wire [7:0] _5319;
    wire _5309;
    wire [7:0] _5323;
    wire [7:0] _5333;
    wire _5334;
    wire [7:0] _5336;
    wire [1:0] _5307;
    wire _5305;
    wire [1:0] _5308;
    reg [7:0] _5343;
    reg [7:0] _5461;
    reg [7:0] _5619;
    wire [7:0] _5620;
    wire [7:0] _286;
    reg [7:0] f_rx_sr;
    wire [7:0] _3943;
    reg [7:0] f_eng_d;
    wire _5291;
    wire _5767;
    wire _5285;
    wire _5286;
    wire _5765;
    wire [3:0] _5754;
    wire [1:0] _5745;
    wire _5743;
    wire [1:0] _5746;
    reg [4:0] _5751;
    wire [4:0] _5742;
    wire [4:0] _5752;
    wire _5753;
    wire [3:0] _5756;
    wire [3:0] _5738;
    wire [1:0] _5729;
    wire _5727;
    wire [1:0] _5730;
    reg [4:0] _5735;
    wire [4:0] _5726;
    wire [4:0] _5736;
    wire _5737;
    wire [3:0] _5740;
    wire [3:0] _5722;
    wire [1:0] _5713;
    wire _5711;
    wire [1:0] _5714;
    reg [4:0] _5719;
    wire [4:0] _5710;
    wire [4:0] _5720;
    wire _5721;
    wire [3:0] _5724;
    wire [3:0] _5706;
    wire [1:0] _5697;
    wire _5695;
    wire [1:0] _5698;
    reg [4:0] _5703;
    wire [4:0] _5694;
    wire [4:0] _5704;
    wire _5705;
    wire [3:0] _5708;
    reg [3:0] _5757;
    wire [3:0] _5688;
    wire [1:0] _5679;
    wire _5677;
    wire [1:0] _5680;
    reg [4:0] _5685;
    wire [4:0] _5676;
    wire [4:0] _5686;
    wire _5687;
    wire [3:0] _5690;
    wire [3:0] _5672;
    wire [1:0] _5663;
    wire _5661;
    wire [1:0] _5664;
    reg [4:0] _5669;
    wire [4:0] _5660;
    wire [4:0] _5670;
    wire _5671;
    wire [3:0] _5674;
    wire [3:0] _5656;
    wire [1:0] _5647;
    wire _5645;
    wire [1:0] _5648;
    reg [4:0] _5653;
    wire [4:0] _5644;
    wire [4:0] _5654;
    wire _5655;
    wire [3:0] _5658;
    wire [3:0] _5640;
    wire [1:0] _5631;
    wire [4:0] _288;
    wire [2:0] _5304;
    wire _5629;
    wire [1:0] _5632;
    reg [4:0] _5637;
    wire [4:0] _5628;
    wire [4:0] _5638;
    wire _5639;
    wire [3:0] _5642;
    reg [3:0] _5691;
    wire _5624;
    wire [3:0] _5626;
    wire _5622;
    wire [3:0] _5692;
    wire _5621;
    wire [3:0] _5758;
    wire [3:0] _5759;
    wire [3:0] _289;
    reg [3:0] f_rx_n;
    wire _2214;
    wire _2215;
    wire [2:0] _2205;
    wire [2:0] _2204;
    wire [2:0] _2203;
    wire [2:0] _2202;
    reg [2:0] f_w_rx_pin;
    wire _2207;
    wire _2201;
    wire f_partial;
    wire _2209;
    wire _2216;
    wire [1:0] _2194;
    wire [1:0] _2193;
    wire [1:0] _2192;
    wire [1:0] _2191;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2199;
    wire _2200;
    wire _2217;
    reg f_eng_push;
    wire _2226;
    wire _2223;
    wire _2224;
    wire _2222;
    wire _2225;
    wire _2227;
    wire _5768;
    wire _291;
    reg _5762;
    wire _292;
    wire _5763;
    wire _293;
    wire _5770;
    wire _294;
    reg f_eng_wait;
    wire [7:0] _5771;
    wire [7:0] _5773;
    wire [7:0] _5774;
    wire [7:0] _295;
    wire [7:0] _296;
    wire [8:0] _3951;
    wire [7:0] _298;
    wire _300;
    wire [8:0] _3950;
    wire [8:0] _3952;
    reg [8:0] _3966;
    wire [4:0] _5780;
    wire _5777;
    wire _2328;
    wire _2329;
    wire _2330;
    wire _2331;
    wire _2312;
    wire _2313;
    wire _2314;
    wire _2315;
    wire _2332;
    wire _2297;
    wire [1:0] _2292;
    wire [1:0] _2290;
    wire [1:0] _2289;
    wire [1:0] _2288;
    wire [1:0] _2287;
    reg [1:0] _2291;
    wire [1:0] f_a_tx_op;
    wire _2295;
    wire _2298;
    wire _5775;
    wire _5776;
    wire _301;
    wire _5778;
    wire [4:0] _5781;
    wire [4:0] _302;
    reg [4:0] _3949;
    reg [8:0] _4153;
    wire [7:0] _4154;
    wire _5049;
    wire _5050;
    wire [7:0] _5051;
    wire _303;
    wire _2324;
    wire _2322;
    wire _2323;
    wire _2325;
    wire [7:0] _5053;
    wire [6:0] _5788;
    wire [7:0] _5789;
    wire [6:0] _5786;
    wire [7:0] _5787;
    wire [7:0] _5790;
    wire [7:0] _5791;
    wire [7:0] _5792;
    wire [7:0] _5793;
    wire [7:0] _5794;
    wire [7:0] _5782;
    wire [7:0] _5783;
    wire [7:0] _5784;
    wire [7:0] _5785;
    wire [7:0] _5795;
    wire [7:0] _304;
    reg [7:0] g_byte;
    wire [7:0] _5054;
    wire _5055;
    wire [7:0] _5063;
    wire _306;
    wire [7:0] _5064;
    wire _5065;
    wire [2:0] _5803;
    wire [2:0] _5804;
    wire [2:0] _5805;
    wire [2:0] _5806;
    wire [2:0] _5807;
    wire [2:0] _5797;
    wire [2:0] _5798;
    wire [2:0] _5799;
    wire [2:0] _5800;
    wire [2:0] _5801;
    wire [2:0] _5808;
    wire [2:0] _5810;
    wire [2:0] _307;
    reg [2:0] g_bitpos;
    reg _5073;
    wire _309;
    wire [31:0] _311;
    wire [30:0] _5863;
    wire [31:0] _5865;
    wire _5856;
    wire _5857;
    wire [31:0] _5859;
    wire [30:0] _5853;
    wire [31:0] _5855;
    wire [31:0] _5860;
    wire [5:0] _313;
    wire [5:0] _5849;
    wire _5850;
    wire _5851;
    wire [9:0] _5844;
    wire _5846;
    wire _5847;
    wire _315;
    wire _5843;
    wire _5848;
    wire _5852;
    wire [31:0] _5861;
    wire [31:0] _5862;
    wire [5:0] _317;
    wire [5:0] _5820;
    wire [5:0] _5821;
    wire [5:0] _5822;
    wire [5:0] _5823;
    wire [5:0] _5814;
    wire [5:0] _5815;
    wire [5:0] _5816;
    wire [5:0] _5817;
    wire [5:0] _5818;
    wire [5:0] _5824;
    wire [5:0] _5825;
    wire [5:0] _5827;
    wire [5:0] _318;
    reg [5:0] g_left;
    wire _1198;
    wire _1199;
    wire _4391;
    wire _4390;
    wire _4392;
    wire _4393;
    wire [31:0] _5866;
    wire _1140;
    wire [31:0] _5867;
    wire [31:0] _5868;
    wire [31:0] _320;
    wire _5834;
    wire _5835;
    wire [31:0] _5837;
    wire [30:0] _5831;
    wire [31:0] _5833;
    wire [31:0] _5838;
    wire [30:0] _5828;
    wire [31:0] _5830;
    wire [31:0] _5839;
    wire [31:0] _5840;
    wire [31:0] _5841;
    wire [31:0] _5842;
    wire [31:0] _5869;
    wire [31:0] _5870;
    wire [31:0] _5872;
    wire [31:0] _321;
    reg [31:0] g_crc;
    wire _4397;
    wire _4398;
    wire _5074;
    wire _5075;
    wire _5873;
    wire _5874;
    wire _5876;
    wire _5878;
    wire _322;
    reg g_last;
    wire _991;
    wire _988;
    wire _992;
    wire _5880;
    wire _5881;
    wire _5882;
    wire _5884;
    wire _323;
    reg g_prev;
    wire _985;
    wire _5885;
    wire _5886;
    wire _324;
    reg _981;
    wire _977;
    wire _5888;
    wire _5890;
    wire _5892;
    wire _325;
    reg _975;
    wire _971;
    wire _972;
    wire _976;
    wire _978;
    wire _982;
    wire _970;
    wire _986;
    wire _993;
    wire _994;
    wire _995;
    wire [15:0] _5903;
    wire [15:0] _5894;
    wire [15:0] _5895;
    wire [15:0] _5896;
    wire [15:0] _5897;
    wire [15:0] _5898;
    wire [15:0] _5904;
    wire [15:0] _5906;
    wire [15:0] _326;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1193;
    wire _1200;
    wire [2:0] _5923;
    wire [2:0] _5924;
    wire [2:0] _5942;
    wire [2:0] _5944;
    wire [2:0] _327;
    reg [2:0] g_run;
    wire _967;
    wire [1:0] _329;
    wire _962;
    wire _963;
    wire _968;
    wire _2316;
    wire _2317;
    wire _2320;
    wire _934;
    wire _935;
    reg _931;
    wire _932;
    wire _924;
    wire _923;
    wire _922;
    wire _921;
    wire _920;
    wire _919;
    wire _918;
    wire _917;
    wire [2:0] _331;
    reg _925;
    reg _928;
    wire _933;
    wire _333;
    wire _936;
    wire _1188;
    wire _892;
    wire _893;
    wire _1185;
    wire _1184;
    wire _1186;
    wire _1189;
    wire _1190;
    wire _1191;
    wire _1182;
    wire _1181;
    wire _1183;
    wire _1192;
    wire _2321;
    wire _2327;
    wire _5945;
    wire _5946;
    wire _5947;
    wire _5951;
    wire _5216;
    wire _5953;
    wire _5229;
    wire _5227;
    wire _5230;
    wire _5231;
    wire _5955;
    wire _334;
    reg _4844;
    wire _5957;
    wire _335;
    wire _1177;
    wire _337;
    wire _1178;
    wire _1179;
    wire _1180;
    wire _5103;
    wire _5102;
    wire _5104;
    wire _5105;
    wire _5107;
    wire [15:0] _5968;
    wire [15:0] _5970;
    wire [15:0] _338;
    reg [15:0] g_ph;
    wire _888;
    wire _818;
    wire _817;
    wire _816;
    wire _815;
    wire _814;
    wire _813;
    wire _812;
    wire _811;
    reg _819;
    reg _822;
    wire _823;
    wire _842;
    wire _843;
    wire _891;
    wire [17:0] _882;
    wire _880;
    wire _881;
    wire [18:0] _883;
    wire [17:0] _878;
    wire [14:0] _869;
    wire [15:0] _870;
    reg [15:0] _873;
    wire [18:0] _875;
    wire _876;
    wire _877;
    wire [18:0] _879;
    wire _884;
    wire _5971;
    wire _5972;
    wire _5977;
    wire _5979;
    wire _339;
    reg g_hoff;
    wire _825;
    wire [16:0] _841;
    wire [18:0] _847;
    wire _848;
    wire _849;
    wire [18:0] _851;
    wire [17:0] _806;
    wire [18:0] _799;
    wire [15:0] _341;
    wire [14:0] _792;
    wire [15:0] _793;
    wire [18:0] _794;
    wire [16:0] _795;
    wire [18:0] _797;
    wire [18:0] _800;
    reg [18:0] _803;
    wire _804;
    wire _805;
    wire [18:0] _807;
    wire _852;
    wire _866;
    wire _787;
    wire _788;
    wire _785;
    wire _789;
    wire _867;
    wire _885;
    wire _887;
    wire _913;
    wire _781;
    wire _782;
    wire _779;
    wire _783;
    wire _776;
    reg _773;
    wire _766;
    wire _765;
    wire _764;
    wire _763;
    wire _762;
    wire _761;
    wire _760;
    wire _759;
    wire [2:0] _343;
    reg _767;
    reg _770;
    wire _774;
    wire _775;
    wire _777;
    wire _784;
    wire _916;
    wire _937;
    wire [1:0] _345;
    wire _945;
    wire _946;
    wire _347;
    wire _942;
    wire _349;
    wire _351;
    wire _939;
    wire _940;
    wire _941;
    wire _943;
    wire _947;
    wire _948;
    wire _953;
    wire [1:0] _5989;
    wire [1:0] _6041;
    wire _1175;
    wire [1:0] _6043;
    wire _5812;
    wire [1:0] _6050;
    wire _752;
    wire [1:0] _6057;
    wire _749;
    wire _750;
    wire [1:0] _6059;
    wire [1:0] _352;
    reg [1:0] g_mode;
    wire _757;
    wire _758;
    wire _938;
    wire _1141;
    wire _1155;
    wire _1164;
    wire g_rx_push;
    reg _1173;
    wire _1218;
    wire _1221;
    wire _5276;
    wire _5277;
    wire _6061;
    wire _6064;
    wire _353;
    reg _1139;
    wire _1224;
    wire _1223;
    wire _1225;
    wire _1103;
    wire _1104;
    wire _1097;
    wire [2:0] _1091;
    wire _1086;
    wire g_tx_bit_0;
    wire _1087;
    wire _1088;
    wire _1089;
    wire [2:0] _1092;
    wire _1094;
    wire _1095;
    wire _1060;
    wire _1096;
    wire _1098;
    reg _1101;
    wire _1053;
    wire g_rx_push_0;
    reg _1057;
    wire _1102;
    wire _1105;
    wire _4558;
    wire _355;
    wire _4559;
    wire _356;
    wire _3957;
    wire _3959;
    wire _6065;
    wire [5:0] _6071;
    reg [5:0] _6074;
    wire [5:0] _357;
    wire f_tx_empty;
    wire _2306;
    wire _2307;
    wire _2309;
    wire [7:0] _4885;
    wire [6:0] _6081;
    wire [7:0] _6082;
    wire [6:0] _6079;
    wire [7:0] _6080;
    wire [7:0] _6083;
    wire [7:0] _6084;
    wire [7:0] _6085;
    wire [7:0] _6086;
    wire [7:0] _6087;
    wire [7:0] _6075;
    wire [7:0] _6076;
    wire [7:0] _6077;
    wire [7:0] _6078;
    wire [7:0] _6088;
    wire [7:0] _358;
    reg [7:0] g_byte_0;
    wire [7:0] _4886;
    wire _4887;
    wire [7:0] _4895;
    wire _360;
    wire [7:0] _4896;
    wire _4897;
    wire [2:0] _6096;
    wire [5:0] _362;
    wire [5:0] _1044;
    wire _1045;
    wire _1046;
    wire [9:0] _1040;
    wire _1042;
    wire _1043;
    wire _1047;
    wire _1048;
    wire [2:0] _6097;
    wire [2:0] _6098;
    wire [2:0] _6099;
    wire [2:0] _6100;
    wire [2:0] _6090;
    wire [2:0] _6091;
    wire [2:0] _6092;
    wire [2:0] _6093;
    wire [2:0] _6094;
    wire [2:0] _6101;
    wire [2:0] _6103;
    wire [2:0] _363;
    reg [2:0] g_bitpos_0;
    reg _4905;
    wire _365;
    wire [31:0] _367;
    wire [30:0] _6156;
    wire [31:0] _6158;
    wire _6149;
    wire _6150;
    wire [31:0] _6152;
    wire [30:0] _6146;
    wire [31:0] _6148;
    wire [31:0] _6153;
    wire [5:0] _369;
    wire [5:0] _6142;
    wire _6143;
    wire _6144;
    wire [9:0] _6137;
    wire _6139;
    wire _6140;
    wire _371;
    wire _6136;
    wire _6141;
    wire _6145;
    wire [31:0] _6154;
    wire _1025;
    wire _1039;
    wire [31:0] _6155;
    wire [5:0] _373;
    wire [5:0] _6113;
    wire [5:0] _6114;
    wire [5:0] _6115;
    wire [5:0] _6116;
    wire [5:0] _6107;
    wire [5:0] _6108;
    wire [5:0] _6109;
    wire [5:0] _6110;
    wire [5:0] _6111;
    wire [5:0] _6117;
    wire [5:0] _6118;
    wire [5:0] _6120;
    wire [5:0] _374;
    reg [5:0] g_left_0;
    wire _1082;
    wire _1083;
    wire _4467;
    wire _4466;
    wire _4468;
    wire _4469;
    wire [31:0] _6159;
    wire _1024;
    wire [31:0] _6160;
    wire [31:0] _6161;
    wire [31:0] _376;
    wire _6127;
    wire _6128;
    wire [31:0] _6130;
    wire [30:0] _6124;
    wire [31:0] _6126;
    wire [31:0] _6131;
    wire [30:0] _6121;
    wire [31:0] _6123;
    wire [31:0] _6132;
    wire [31:0] _6133;
    wire [31:0] _6134;
    wire [31:0] _6135;
    wire [31:0] _6162;
    wire [31:0] _6163;
    wire [31:0] _6165;
    wire [31:0] _377;
    reg [31:0] g_crc_0;
    wire _4473;
    wire _4474;
    wire _4906;
    wire _4907;
    wire _6166;
    wire _6167;
    wire _6169;
    wire _6171;
    wire _378;
    reg g_last_0;
    wire _736;
    wire _733;
    wire _737;
    wire _6173;
    wire _6174;
    wire _6175;
    wire _6177;
    wire _379;
    reg g_prev_0;
    wire _730;
    wire _6178;
    wire _6179;
    wire _380;
    reg _726;
    wire _722;
    wire _6181;
    wire _6183;
    wire _6185;
    wire _381;
    reg _720;
    wire _716;
    wire _717;
    wire _721;
    wire _723;
    wire _727;
    wire _715;
    wire _731;
    wire _738;
    wire _739;
    wire _740;
    wire [15:0] _6196;
    wire [15:0] _6187;
    wire [15:0] _6188;
    wire [15:0] _6189;
    wire [15:0] _6190;
    wire [15:0] _6191;
    wire [15:0] _6197;
    wire [15:0] _6199;
    wire [15:0] _382;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1077;
    wire _1084;
    wire [2:0] _6216;
    wire [2:0] _6217;
    wire [2:0] _6235;
    wire [2:0] _6237;
    wire [2:0] _383;
    reg [2:0] g_run_0;
    wire _712;
    wire [1:0] _385;
    wire _707;
    wire _708;
    wire _713;
    wire _2300;
    wire _2301;
    wire _2304;
    wire _679;
    wire _680;
    reg _676;
    wire _677;
    wire _669;
    wire _668;
    wire _667;
    wire _666;
    wire _665;
    wire _664;
    wire _663;
    wire _662;
    wire [2:0] _387;
    reg _670;
    reg _673;
    wire _678;
    wire _389;
    wire _681;
    wire _1072;
    wire _637;
    wire _638;
    wire _1069;
    wire _1068;
    wire _1070;
    wire _1073;
    wire _1074;
    wire _1075;
    wire _1066;
    wire _1065;
    wire _1067;
    wire _1076;
    wire _2305;
    wire _2311;
    wire _6238;
    wire _6239;
    wire _6240;
    wire _6244;
    wire _6246;
    wire _6248;
    wire _390;
    reg _4821;
    wire _6250;
    wire _391;
    wire _1061;
    wire _1062;
    wire _1063;
    wire _1064;
    wire _4935;
    wire _4934;
    wire _4936;
    wire _4937;
    wire _4939;
    wire [15:0] _6261;
    wire [15:0] _6263;
    wire [15:0] _392;
    reg [15:0] g_ph_0;
    wire _633;
    wire _562;
    wire _561;
    wire _560;
    wire _559;
    wire _558;
    wire _557;
    wire _556;
    wire [7:0] _394;
    reg [7:0] _554;
    wire _555;
    reg _563;
    reg _566;
    wire _567;
    wire _587;
    wire _588;
    wire _636;
    wire [17:0] _627;
    wire _625;
    wire _626;
    wire [18:0] _628;
    wire [17:0] _623;
    wire [14:0] _614;
    wire [15:0] _615;
    reg [15:0] _618;
    wire gnd;
    wire [18:0] _620;
    wire _621;
    wire _622;
    wire [18:0] _624;
    wire _629;
    wire _6264;
    wire _6265;
    wire _6270;
    wire _6272;
    wire _395;
    reg g_hoff_0;
    wire _569;
    wire [16:0] _586;
    wire [18:0] _592;
    wire _593;
    wire _594;
    wire [18:0] _596;
    wire [17:0] _547;
    wire [18:0] _540;
    wire [15:0] _397;
    wire [14:0] _533;
    wire [15:0] _534;
    wire [18:0] _535;
    wire [16:0] _536;
    wire [18:0] _538;
    wire [18:0] _541;
    reg [18:0] _544;
    wire _545;
    wire _546;
    wire [18:0] _548;
    wire _597;
    wire _611;
    wire _528;
    wire _529;
    wire _526;
    wire _530;
    wire _612;
    wire _630;
    wire _632;
    wire _658;
    wire [1:0] _399;
    wire _522;
    wire _523;
    wire _524;
    wire _517;
    reg _514;
    wire _507;
    wire _506;
    wire _505;
    wire _504;
    wire _503;
    wire _502;
    wire _501;
    wire _500;
    wire [2:0] _401;
    reg _508;
    reg _511;
    wire _515;
    wire _516;
    wire _518;
    wire _525;
    wire _661;
    wire _403;
    wire _682;
    wire _495;
    wire _496;
    wire _683;
    wire [1:0] _6334;
    wire _1059;
    wire [1:0] _6336;
    wire _6105;
    wire [1:0] _6343;
    wire _490;
    wire [1:0] _6350;
    wire _487;
    wire _488;
    wire [1:0] _6352;
    wire [1:0] _404;
    reg [1:0] g_mode_0;
    wire _520;
    wire _2348;
    wire _5034;
    wire _6359;
    wire _5030;
    wire [2:0] _3595;
    wire [2:0] _3569;
    wire [2:0] _3543;
    wire [2:0] _3517;
    reg [2:0] f_w_tx_pin;
    wire [111:0] _1734;
    wire _3513;
    wire [111:0] _1728;
    wire _3512;
    wire _3511;
    wire _3510;
    reg _3514;
    wire _6353;
    wire _6354;
    wire [2:0] _6357;
    wire [2:0] _405;
    wire _5028;
    wire _5031;
    wire _5032;
    wire _6361;
    wire _406;
    reg _4816;
    wire _408;
    wire _4812;
    wire _410;
    wire _4813;
    wire _4817;
    wire _4818;
    wire _4823;
    wire _4828;
    wire f_pkt_tx_req0;
    wire _5035;
    wire _4810;
    wire _2457;
    wire _2461;
    wire _4809;
    wire _4811;
    wire f_pkt_g0;
    wire _6362;
    wire _6364;
    wire _6366;
    wire _412;
    wire f_spec_we;
    wire _6368;
    wire _413;
    reg _2453;
    wire f_rmw_go;
    wire [11:0] _5207;
    wire [7:0] _6369;
    wire _2459;
    wire _415;
    wire _2458;
    wire f_store_we;
    wire [7:0] _6370;
    wire [7:0] _6372;
    wire _2455;
    wire f_fetch_rd;
    wire [7:0] _6375;
    wire [127:0] _6461;
    reg [127:0] _6468;
    wire [127:0] _416;
    wire _1328;
    wire _1329;
    wire [127:0] _1330;
    wire [511:0] _1343;
    wire [111:0] _1344;
    wire [7:0] _1348;
    wire _1349;
    wire [2:0] _1388;
    wire _1415;
    wire [2:0] _1416;
    wire _1471;
    wire [2:0] _1472;
    wire _1583;
    wire [2:0] _1584;
    reg [2:0] f_adjage0;
    reg [2:0] _4682;
    wire [2:0] _4684;
    wire [15:0] _6483;
    wire [15:0] _6480;
    wire _6476;
    wire _6477;
    wire [8:0] _1377;
    wire _1378;
    wire [5:0] _1375;
    wire [5:0] _1374;
    wire _1376;
    wire [8:0] _6469;
    wire [8:0] _6470;
    wire [8:0] _6472;
    wire [8:0] _417;
    reg [8:0] _1370;
    wire [2:0] _1371;
    wire _1373;
    wire [1:0] _1367;
    reg f_tick;
    wire _6478;
    wire [15:0] _6481;
    wire _6473;
    wire _6474;
    wire [15:0] _6484;
    wire [15:0] _6486;
    wire [15:0] _418;
    reg [15:0] _1319;
    wire [1:0] _1766;
    reg [15:0] _1767;
    wire _1769;
    wire _1837;
    reg [7:0] _1304;
    wire [7:0] f_chg_now;
    wire _6488;
    wire [7:0] _6490;
    wire _6487;
    wire [7:0] _6491;
    wire [7:0] _6493;
    wire [7:0] _419;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _1760;
    wire _1762;
    wire _1763;
    wire [7:0] f_chgmask1;
    wire _1759;
    wire _1764;
    wire [7:0] _1753;
    wire [7:0] _1751;
    wire vdd;
    wire _421;
    wire _423;
    wire [7:0] _425;
    reg [7:0] _499;
    reg [7:0] _1288;
    wire [7:0] _1752;
    wire [7:0] _1754;
    wire _1756;
    wire [111:0] _1722;
    wire f_valid1;
    wire _1757;
    wire _1765;
    wire _1838;
    wire _1848;
    wire _1887;
    wire _1888;
    wire _1892;
    wire f_fire1;
    wire [1:0] _2188;
    wire [1:0] f_winner;
    reg [2:0] _4669;
    wire [2:0] f_a_rst;
    wire _6494;
    wire _1267;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6495;
    wire [15:0] _6505;
    wire [15:0] _6507;
    wire [15:0] _426;
    reg [15:0] f_clk0;
    wire [1:0] _2544;
    reg [15:0] _2545;
    wire [15:0] _2543;
    wire _2546;
    wire [63:0] _1366;
    wire _2541;
    wire _2539;
    wire _2540;
    wire _2542;
    wire _2547;
    wire _2552;
    wire _2560;
    wire f_viol_now;
    wire [2:0] _6513;
    wire [2:0] _6516;
    wire _6509;
    wire [2:0] _6517;
    wire _6508;
    wire [2:0] _6520;
    wire [2:0] _6522;
    wire [2:0] _427;
    reg [2:0] f_beat;
    wire _6525;
    wire [127:0] _6526;
    wire _6523;
    wire [127:0] _6527;
    wire [127:0] _428;
    reg [127:0] _1273;
    wire [511:0] _1283;
    wire [111:0] _1284;
    wire f_valid0;
    wire _1295;
    wire _1312;
    wire _1609;
    wire _1660;
    wire _1707;
    wire f_in_eval;
    wire _1708;
    wire _1717;
    wire f_fire0;
    wire _1894;
    wire _2038;
    wire _2182;
    wire [1:0] _6546;
    wire _6531;
    wire [1:0] _6533;
    wire _6529;
    wire [1:0] _6547;
    wire _6528;
    wire [1:0] _6550;
    wire _430;
    wire [1:0] _6552;
    wire [1:0] _6554;
    wire [1:0] _431;
    reg [1:0] _1260;
    wire _2352;
    wire _433;
    wire _3708;
    wire _3710;
    wire _6556;
    wire _6566;
    wire _434;
    reg f_sweeping;
    wire _6579;
    wire _435;
    reg f_image_valid;
    wire _437;
    wire _2429;
    wire _2430;
    wire [7:0] _6658;
    wire [7:0] _438;
    reg [7:0] f_pout;
    wire _3633;
    wire [23:0] _440;
    wire [2:0] _3629;
    reg _3640;
    wire [7:0] _3704;
    wire [7:0] _6660;
    assign _458 = { _454,
                    _457 };
    assign _463 = 8'b00000000;
    assign _485 = _461 ? _484 : _464;
    assign _5 = _485;
    always @(posedge _423) begin
        if (_421)
            _464 <= _463;
        else
            _464 <= _5;
    end
    assign _700 = 3'b000;
    assign _741 = 3'b001;
    assign _742 = _740 ? _741 : _705;
    assign _703 = 3'b100;
    assign _702 = 3'b010;
    assign _704 = f_lane0_out ? _703 : _702;
    assign _705 = _698 ? _704 : _701;
    assign _743 = _683 ? _742 : _705;
    assign _745 = _490 ? _700 : _743;
    assign _747 = _488 ? _700 : _745;
    assign _8 = _747;
    always @(posedge _423) begin
        if (_421)
            _701 <= _700;
        else
            _701 <= _8;
    end
    assign _1022 = { _528,
                     _1015,
                     _1018,
                     _1021,
                     gnd,
                     _701 };
    assign _997 = _995 ? _741 : _960;
    assign _959 = f_lane1_out ? _703 : _702;
    assign _960 = _953 ? _959 : _956;
    assign _998 = _938 ? _997 : _960;
    assign _1000 = _752 ? _700 : _998;
    assign _1002 = _750 ? _700 : _1000;
    assign _9 = _1002;
    always @(posedge _423) begin
        if (_421)
            _956 <= _700;
        else
            _956 <= _9;
    end
    assign _1012 = { _787,
                     _1005,
                     _1008,
                     _1011,
                     gnd,
                     _956 };
    assign _1023 = { _1012,
                     _1022 };
    assign _1132 = 8'b00000001;
    assign _1133 = _1127 + _1132;
    assign _1128 = 8'b11111111;
    assign _1129 = _1127 == _1128;
    assign _1130 = ~ _1129;
    assign _1121 = ~ g_rx_push_0;
    assign _1118 = _1092 == _700;
    assign _1119 = ~ _1118;
    assign _1115 = _495 | _528;
    assign _1112 = ~ _1059;
    assign _1113 = _488 & _1112;
    assign _1114 = _1113 & _408;
    assign _1116 = _1114 & _1115;
    assign _1120 = _1116 & _1119;
    assign _1122 = _1120 & _1121;
    assign _1111 = _1105 & _1110;
    assign _1123 = _1111 | _1122;
    assign _1124 = _1123 | _39;
    assign _1131 = _1124 & _1130;
    assign _1134 = _1131 ? _1133 : _1127;
    assign _1136 = _16 ? _463 : _1134;
    assign _11 = _1136;
    always @(posedge _423) begin
        if (_421)
            _1127 <= _463;
        else
            _1127 <= _11;
    end
    assign _1251 = _1245 + _1132;
    assign _1247 = _1245 == _1128;
    assign _1248 = ~ _1247;
    assign _1239 = ~ g_rx_push;
    assign _1236 = _1208 == _700;
    assign _1237 = ~ _1236;
    assign _1233 = _757 | _787;
    assign _1230 = ~ _1175;
    assign _1231 = _750 & _1230;
    assign _1232 = _1231 & _351;
    assign _1234 = _1232 & _1233;
    assign _1238 = _1234 & _1237;
    assign _1240 = _1238 & _1239;
    assign _1110 = _355 ? _1109 : _1107;
    assign _1228 = _1225 & _1110;
    assign _1229 = _1227 | _1228;
    assign _1241 = _1229 | _1240;
    assign _1242 = _1241 | _38;
    assign _1249 = _1242 & _1248;
    assign _1252 = _1249 ? _1251 : _1245;
    assign _1254 = _16 ? _463 : _1252;
    assign _12 = _1254;
    always @(posedge _423) begin
        if (_421)
            _1245 <= _463;
        else
            _1245 <= _12;
    end
    assign _2240 = _2234 + _1132;
    assign _2236 = _2234 == _1128;
    assign _2237 = ~ _2236;
    assign _2230 = _2227 & _1107;
    assign _2231 = _2229 | _2230;
    assign _2238 = _2231 & _2237;
    assign _2241 = _2238 ? _2240 : _2234;
    assign _2243 = _16 ? _463 : _2241;
    assign _13 = _2243;
    always @(posedge _423) begin
        if (_421)
            _2234 <= _463;
        else
            _2234 <= _13;
    end
    assign _2255 = _2249 + _1132;
    assign _2251 = _2249 == _1128;
    assign _2252 = ~ _2251;
    assign _2253 = _2246 & _2252;
    assign _2256 = _2253 ? _2255 : _2249;
    assign _2258 = _16 ? _463 : _2256;
    assign _14 = _2258;
    always @(posedge _423) begin
        if (_421)
            _2249 <= _463;
        else
            _2249 <= _14;
    end
    assign _2282 = _2276 + _1132;
    assign _2278 = _2276 == _1128;
    assign _2279 = ~ _2278;
    assign _2280 = _2273 & _2279;
    assign _2283 = _2280 ? _2282 : _2276;
    assign _16 = host_drop_clear;
    assign _2285 = _16 ? _463 : _2283;
    assign _17 = _2285;
    always @(posedge _423) begin
        if (_421)
            _2276 <= _463;
        else
            _2276 <= _17;
    end
    assign _2286 = { _2276,
                     _2249,
                     _2234,
                     _1245,
                     _1127 };
    assign _2335 = 1'b0;
    assign _2337 = 1'b1;
    assign _2299 = f_act_en & _2298;
    assign _2333 = _2299 & _2332;
    assign _2338 = _2333 ? _2337 : _2336;
    assign _2340 = _31 ? _2335 : _2338;
    assign _19 = _2340;
    always @(posedge _423) begin
        if (_421)
            _2336 <= _2335;
        else
            _2336 <= _19;
    end
    assign _2349 = { _2347,
                     _2348 };
    assign _2422 = _2418 ? _2410 : _2421;
    assign _2424 = _31 ? _700 : _2422;
    assign _24 = _2424;
    always @(posedge _423) begin
        if (_421)
            _2421 <= _700;
        else
            _2421 <= _24;
    end
    assign _2417 = ~ _2416;
    assign _2407 = _2354 ? _741 : _702;
    assign _2403 = 3'b011;
    assign _2404 = _2370 ? _2403 : _703;
    assign _2408 = _2365 ? _2407 : _2404;
    assign _2399 = 3'b101;
    assign _2398 = 3'b110;
    assign _2400 = _2384 ? _2399 : _2398;
    assign _2397 = 3'b111;
    assign _2401 = _2386 ? _2400 : _2397;
    assign _2409 = _2380 ? _2408 : _2401;
    assign _2385 = _240 & _355;
    assign _2381 = _415 | _56;
    assign _2382 = _2381 | _29;
    assign _2383 = _2382 | _213;
    assign _2384 = f_sweeping & _2383;
    assign _2386 = _2384 | _2385;
    assign _2394 = _2386 | _2393;
    assign _2376 = f_image_valid & _2375;
    assign _2377 = ~ _2376;
    assign _2378 = _437 & _2377;
    assign _2368 = _27[1:1];
    assign _2369 = _2368 & _2347;
    assign _27 = host_lane_we;
    assign _2366 = _27[0:0];
    assign _2367 = _2366 & _2348;
    assign _2370 = _2367 | _2369;
    assign _2379 = _2370 | _2378;
    assign _2362 = _2262 | _2361;
    assign _2358 = _56 & _2352;
    assign _2363 = _2358 & _2362;
    assign _2356 = ~ _2352;
    assign _29 = host_cov_re;
    assign _2355 = _56 | _29;
    assign _2357 = _2355 & _2356;
    assign _2364 = _2357 | _2363;
    assign _2353 = ~ _2352;
    assign _2350 = _415 | _412;
    assign _2354 = _2350 & _2353;
    assign _2365 = _2354 | _2364;
    assign _2380 = _2365 | _2379;
    assign _2395 = _2380 | _2394;
    assign _2410 = _2395 ? _2409 : _700;
    assign _2412 = _2410 == _700;
    assign _2413 = ~ _2412;
    assign _2418 = _2413 & _2417;
    assign _2426 = _2418 ? _2337 : _2416;
    assign _31 = host_err_clear;
    assign _2428 = _31 ? _2335 : _2426;
    assign _32 = _2428;
    always @(posedge _423) begin
        if (_421)
            _2416 <= _2335;
        else
            _2416 <= _32;
    end
    assign _2271 = _2267 == _2270;
    assign _2272 = ~ _2271;
    assign _2263 = _2259 & _2262;
    assign _2273 = _2263 & _2272;
    assign _2435 = _2273 ? _2337 : _2433;
    assign _2437 = _2430 ? _2335 : _2435;
    assign _34 = _2437;
    always @(posedge _423) begin
        if (_421)
            _2433 <= _2335;
        else
            _2433 <= _34;
    end
    assign _2246 = _292 & _2245;
    assign _2442 = _2246 ? _2337 : _2440;
    assign _2444 = _2430 ? _2335 : _2442;
    assign _36 = _2444;
    always @(posedge _423) begin
        if (_421)
            _2440 <= _2335;
        else
            _2440 <= _36;
    end
    assign _2483 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2483;
    assign _38 = f_pkt_drop1;
    assign _2507 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2507;
    assign _39 = f_pkt_drop0;
    assign _2514 = _39 | _38;
    assign _2512 = _356 & _1109;
    assign _2228 = ~ _2227;
    assign _2221 = f_eng_wait & f_eng_push;
    assign _2229 = _2221 & _2228;
    assign _1226 = ~ _1225;
    assign _1222 = _1139 & _1221;
    assign _1227 = _1222 & _1226;
    assign _2509 = _1227 | _2229;
    assign _40 = _2509;
    assign _2510 = f_rx_push & _1107;
    assign _2511 = _2510 | _40;
    assign _2513 = _2511 | _2512;
    assign _2515 = _2513 | _2514;
    assign _2520 = _2515 ? _2337 : _2518;
    assign _2522 = _2430 ? _2335 : _2520;
    assign _41 = _2522;
    always @(posedge _423) begin
        if (_421)
            _2518 <= _2335;
        else
            _2518 <= _41;
    end
    assign _2526 = _1366[61:61];
    assign _2527 = f_entry_now & _2526;
    assign _2532 = _2527 ? _2337 : _2530;
    assign _45 = host_irq_ack;
    assign _2534 = _45 ? _2335 : _2532;
    assign _2536 = _2430 ? _2335 : _2534;
    assign _46 = _2536;
    always @(posedge _423) begin
        if (_421)
            _2530 <= _2335;
        else
            _2530 <= _46;
    end
    assign _2565 = f_policy == _2564;
    assign _2567 = _2565 ? _2337 : _2525;
    assign _2563 = f_policy == _3470;
    assign _2569 = _2563 ? _2337 : _2567;
    assign _2570 = f_viol_now ? _2569 : _2525;
    assign _2571 = _2182 ? _2525 : _2570;
    assign _2538 = _1260 == _2649;
    assign _2572 = _2538 ? _2571 : _2525;
    assign _2574 = _2430 ? _2335 : _2572;
    assign _47 = _2574;
    always @(posedge _423) begin
        if (_421)
            _2525 <= _2335;
        else
            _2525 <= _47;
    end
    assign _2589 = ~ _2588;
    assign _49 = host_tx_wm;
    assign _2582 = { gnd,
                     _49 };
    assign _2583 = _2582 < _357;
    assign _2584 = ~ _2583;
    assign _51 = host_tx_wm_en;
    assign _2585 = _51 & _2584;
    assign _2577 = 5'b00001;
    assign _2575 = 5'b00000;
    assign _53 = host_rx_wm;
    assign _2576 = _53 == _2575;
    assign _2578 = _2576 ? _2577 : _53;
    assign _2579 = { gnd,
                     _2578 };
    assign _2580 = f_rx_rc < _2579;
    assign _2581 = ~ _2580;
    assign _2586 = _2581 | _2585;
    assign _2590 = _2586 | _2589;
    assign _2591 = _2590 | _2525;
    assign _2592 = _2591 | _2530;
    assign _2694 = ~ f_host_cov_we;
    assign _2693 = ~ _2361;
    assign _2695 = _2693 & _2694;
    assign _2692 = 32'b00000000000000000000000000000000;
    assign _2686 = ~ f_sweeping;
    assign _2684 = ~ _2262;
    assign _2682 = ~ _2361;
    assign _56 = host_cov_we;
    assign _2681 = _56 & _2352;
    assign _2683 = _2681 & _2682;
    assign _2685 = _2683 & _2684;
    assign f_host_cov_we = _2685 & _2686;
    assign _2688 = _2361 | f_host_cov_we;
    assign _2675 = _73[11:0];
    assign _2672 = _2665 < _2662;
    assign _2673 = _2647 & _2672;
    assign _2674 = _2673 ? _2662 : _2665;
    assign _2676 = _2674 < _2675;
    assign _2677 = _2676 ? _2675 : _2674;
    assign _2678 = _2658 ? _2674 : _2677;
    assign _2664 = 12'b000000000000;
    assign _2625 = 12'b111111111111;
    assign _2622 = _2620[11:0];
    assign _2619 = 13'b0000000000000;
    assign _2616 = 10'b0000000000;
    assign _2617 = { _2616,
                     _2613 };
    assign _2618 = _2609 - _2617;
    always @* begin
        case (f_winner)
        0:
            _2593 <= f_adjage0;
        1:
            _2593 <= f_adjage1;
        2:
            _2593 <= f_adjage2;
        default:
            _2593 <= f_adjage3;
        endcase
    end
    assign _57 = _2593;
    always @(posedge _423) begin
        if (_421)
            _2613 <= _700;
        else
            _2613 <= _57;
    end
    assign _2614 = { _2616,
                     _2613 };
    assign _2599 = 13'b1111111111111;
    assign _2598 = _2596[12:0];
    assign _2594 = 16'b0001111111111111;
    assign _2597 = _2594 < _2596;
    assign _2600 = _2597 ? _2599 : _2598;
    assign _58 = _2600;
    always @(posedge _423) begin
        if (_421)
            _2609 <= _2619;
        else
            _2609 <= _58;
    end
    assign _2615 = _2609 < _2614;
    assign _2620 = _2615 ? _2619 : _2618;
    assign _2606 = 13'b0111111111111;
    assign _2621 = _2606 < _2620;
    assign _2624 = _2621 ? _2625 : _2622;
    assign _2601 = 16'b1111111111111111;
    assign _2602 = _2596 == _2601;
    assign _59 = _2602;
    always @(posedge _423) begin
        if (_421)
            _2605 <= _2335;
        else
            _2605 <= _59;
    end
    assign _2626 = _2605 ? _2625 : _2624;
    assign _60 = _2626;
    always @(posedge _423) begin
        if (_421)
            _2665 <= _2664;
        else
            _2665 <= _60;
    end
    assign _2629 = _2596[11:0];
    always @* begin
        case (f_winner)
        0:
            _2595 <= _1313;
        1:
            _2595 <= _1766;
        2:
            _2595 <= _1910;
        default:
            _2595 <= _2054;
        endcase
    end
    always @* begin
        case (_2595)
        0:
            _2596 <= f_clk0;
        1:
            _2596 <= _1319;
        2:
            _2596 <= _1322;
        default:
            _2596 <= _1322;
        endcase
    end
    assign _2627 = 16'b0000111111111111;
    assign _2628 = _2627 < _2596;
    assign _2631 = _2628 ? _2625 : _2629;
    assign _61 = _2631;
    always @(posedge _423) begin
        if (_421)
            _2662 <= _2664;
        else
            _2662 <= _61;
    end
    assign _2666 = _2662 < _2665;
    assign _2667 = _2647 & _2666;
    assign _2668 = _2667 ? _2662 : _2665;
    assign _2659 = _73[23:12];
    assign _2669 = _2659 < _2668;
    assign _2670 = _2669 ? _2659 : _2668;
    assign _2658 = _2642 == _463;
    assign _2671 = _2658 ? _2668 : _2670;
    assign _2654 = _2652[7:0];
    assign _2649 = 2'b10;
    assign _2648 = 2'b01;
    assign _2633 = _2267 == _2270;
    assign _2632 = _2259 & _2262;
    assign _2634 = _2632 & _2633;
    assign _62 = _2634;
    always @(posedge _423) begin
        if (_421)
            _2647 <= _2335;
        else
            _2647 <= _62;
    end
    assign _2650 = _2647 ? _2649 : _2648;
    assign _2644 = 7'b0000000;
    assign _2651 = { _2644,
                     _2650 };
    assign _2642 = _73[31:24];
    assign _2643 = { gnd,
                     _2642 };
    assign _2652 = _2643 + _2651;
    assign _2653 = _2652[8:8];
    assign _2656 = _2653 ? _1128 : _2654;
    assign _2679 = { _2656,
                     _2671,
                     _2678 };
    assign _64 = host_cov_wdata;
    assign _2680 = _2361 ? _2679 : _64;
    always @(posedge _423) begin
        if (_2688)
            _2689[_2641] <= _2680;
    end
    assign _65 = _2270;
    always @(posedge _423) begin
        if (_421)
            _2640 <= _463;
        else
            _2640 <= _65;
    end
    assign _2267 = { _2266,
                     f_winner };
    assign _66 = _2267;
    always @(posedge _423) begin
        if (_421)
            _2270 <= _463;
        else
            _2270 <= _66;
    end
    assign _68 = host_cov_addr;
    assign _2637 = _2262 ? _2270 : _68;
    assign _2635 = ~ _2262;
    assign _70 = host_cover_en;
    assign _2259 = _2182 & _70;
    assign _2636 = _2259 & _2635;
    assign _71 = _2636;
    always @(posedge _423) begin
        if (_421)
            _2262 <= _2335;
        else
            _2262 <= _71;
    end
    assign _72 = _2262;
    always @(posedge _423) begin
        if (_421)
            _2361 <= _2335;
        else
            _2361 <= _72;
    end
    assign _2641 = _2361 ? _2640 : _2637;
    assign _2690 = _2689[_2641];
    always @(posedge _423) begin
        if (_2695)
            _2696 <= _2690;
    end
    assign _73 = _2696;
    assign _2697 = ~ f_sweeping;
    assign _2698 = _2352 & _2697;
    assign _2700 = _2698 ? _73 : _2692;
    assign _3247 = _2705 == _2397;
    assign _3248 = _2702 & _3247;
    assign _3245 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _423) begin
        if (_421)
            _3249 <= _3245;
        else
            if (_3248)
                _3249 <= _94;
    end
    assign _3241 = _2705 == _2398;
    assign _3242 = _2702 & _3241;
    always @(posedge _423) begin
        if (_421)
            _3243 <= _3245;
        else
            if (_3242)
                _3243 <= _94;
    end
    assign _3235 = _2705 == _2399;
    assign _3236 = _2702 & _3235;
    always @(posedge _423) begin
        if (_421)
            _3237 <= _3245;
        else
            if (_3236)
                _3237 <= _94;
    end
    assign _3229 = _2705 == _703;
    assign _3230 = _2702 & _3229;
    always @(posedge _423) begin
        if (_421)
            _3231 <= _3245;
        else
            if (_3230)
                _3231 <= _94;
    end
    assign _3223 = _2705 == _2403;
    assign _3224 = _2702 & _3223;
    always @(posedge _423) begin
        if (_421)
            _3225 <= _3245;
        else
            if (_3224)
                _3225 <= _94;
    end
    assign _3217 = _2705 == _702;
    assign _3218 = _2702 & _3217;
    always @(posedge _423) begin
        if (_421)
            _3219 <= _3245;
        else
            if (_3218)
                _3219 <= _94;
    end
    assign _3211 = _2705 == _741;
    assign _3212 = _2702 & _3211;
    always @(posedge _423) begin
        if (_421)
            _3213 <= _3245;
        else
            if (_3212)
                _3213 <= _94;
    end
    assign _2707 = _2705 + _741;
    assign _2708 = _2702 ? _2707 : _2705;
    assign _76 = _2708;
    always @(posedge _423) begin
        if (_421)
            _2705 <= _700;
        else
            _2705 <= _76;
    end
    assign _3205 = _2705 == _700;
    assign _3206 = _2702 & _3205;
    assign _3175 = _3066 - _3171;
    assign _2716 = 29'b11111111111111111111111111111;
    assign _2715 = 29'b00000000000000000000000000000;
    assign _2718 = 29'b00000000000000000000000000001;
    assign _2719 = ts_hi_m1 + _2718;
    assign _2712 = ts_reg[2:0];
    assign _2714 = _2712 == _2397;
    assign _2720 = _2714 ? _2719 : ts_hi_m1;
    assign _77 = _2720;
    always @(posedge _423) begin
        if (_421)
            ts_hi_m1 <= _2716;
        else
            ts_hi_m1 <= _77;
    end
    assign _3173 = ts_reg[31:3];
    assign _2738 = _2725 + _741;
    assign _2734 = _2725 == _2397;
    assign _2735 = ~ _2734;
    assign _2732 = _1711[0:0];
    assign _2736 = _2732 & _2735;
    assign _2739 = _2736 ? _2738 : _2725;
    assign _2729 = _1711[0:0];
    assign _2730 = ~ _2729;
    assign _2727 = f_changed[0:0];
    assign _2726 = f_chg_now[0:0];
    assign _2728 = _2726 & _2727;
    assign _2731 = _2728 & _2730;
    assign _2741 = _2731 ? _741 : _2739;
    assign _2722 = _1260 == _2648;
    assign _2742 = _2722 ? _2741 : _2725;
    assign _78 = _2742;
    always @(posedge _423) begin
        if (_421)
            _2725 <= _700;
        else
            _2725 <= _78;
    end
    assign _3164 = _1711[0:0];
    assign _3166 = _3164 ? _2725 : _700;
    assign _2759 = _2746 + _741;
    assign _2755 = _2746 == _2397;
    assign _2756 = ~ _2755;
    assign _2753 = _1711[1:1];
    assign _2757 = _2753 & _2756;
    assign _2760 = _2757 ? _2759 : _2746;
    assign _2750 = _1711[1:1];
    assign _2751 = ~ _2750;
    assign _2748 = f_changed[1:1];
    assign _2747 = f_chg_now[1:1];
    assign _2749 = _2747 & _2748;
    assign _2752 = _2749 & _2751;
    assign _2762 = _2752 ? _741 : _2760;
    assign _2743 = _1260 == _2648;
    assign _2763 = _2743 ? _2762 : _2746;
    assign _79 = _2763;
    always @(posedge _423) begin
        if (_421)
            _2746 <= _700;
        else
            _2746 <= _79;
    end
    assign _3161 = _1711[1:1];
    assign _3163 = _3161 ? _2746 : _700;
    assign _3167 = _3123 ? _3166 : _3163;
    assign _2780 = _2767 + _741;
    assign _2776 = _2767 == _2397;
    assign _2777 = ~ _2776;
    assign _2774 = _1711[2:2];
    assign _2778 = _2774 & _2777;
    assign _2781 = _2778 ? _2780 : _2767;
    assign _2771 = _1711[2:2];
    assign _2772 = ~ _2771;
    assign _2769 = f_changed[2:2];
    assign _2768 = f_chg_now[2:2];
    assign _2770 = _2768 & _2769;
    assign _2773 = _2770 & _2772;
    assign _2783 = _2773 ? _741 : _2781;
    assign _2764 = _1260 == _2648;
    assign _2784 = _2764 ? _2783 : _2767;
    assign _80 = _2784;
    always @(posedge _423) begin
        if (_421)
            _2767 <= _700;
        else
            _2767 <= _80;
    end
    assign _3157 = _1711[2:2];
    assign _3159 = _3157 ? _2767 : _700;
    assign _2801 = _2788 + _741;
    assign _2797 = _2788 == _2397;
    assign _2798 = ~ _2797;
    assign _2795 = _1711[3:3];
    assign _2799 = _2795 & _2798;
    assign _2802 = _2799 ? _2801 : _2788;
    assign _2792 = _1711[3:3];
    assign _2793 = ~ _2792;
    assign _2790 = f_changed[3:3];
    assign _2789 = f_chg_now[3:3];
    assign _2791 = _2789 & _2790;
    assign _2794 = _2791 & _2793;
    assign _2804 = _2794 ? _741 : _2802;
    assign _2785 = _1260 == _2648;
    assign _2805 = _2785 ? _2804 : _2788;
    assign _81 = _2805;
    always @(posedge _423) begin
        if (_421)
            _2788 <= _700;
        else
            _2788 <= _81;
    end
    assign _3154 = _1711[3:3];
    assign _3156 = _3154 ? _2788 : _700;
    assign _3160 = _3126 ? _3159 : _3156;
    assign _3168 = _3125 ? _3167 : _3160;
    assign _2822 = _2809 + _741;
    assign _2818 = _2809 == _2397;
    assign _2819 = ~ _2818;
    assign _2816 = _1711[4:4];
    assign _2820 = _2816 & _2819;
    assign _2823 = _2820 ? _2822 : _2809;
    assign _2813 = _1711[4:4];
    assign _2814 = ~ _2813;
    assign _2811 = f_changed[4:4];
    assign _2810 = f_chg_now[4:4];
    assign _2812 = _2810 & _2811;
    assign _2815 = _2812 & _2814;
    assign _2825 = _2815 ? _741 : _2823;
    assign _2806 = _1260 == _2648;
    assign _2826 = _2806 ? _2825 : _2809;
    assign _82 = _2826;
    always @(posedge _423) begin
        if (_421)
            _2809 <= _700;
        else
            _2809 <= _82;
    end
    assign _3149 = _1711[4:4];
    assign _3151 = _3149 ? _2809 : _700;
    assign _2843 = _2830 + _741;
    assign _2839 = _2830 == _2397;
    assign _2840 = ~ _2839;
    assign _2837 = _1711[5:5];
    assign _2841 = _2837 & _2840;
    assign _2844 = _2841 ? _2843 : _2830;
    assign _2834 = _1711[5:5];
    assign _2835 = ~ _2834;
    assign _2832 = f_changed[5:5];
    assign _2831 = f_chg_now[5:5];
    assign _2833 = _2831 & _2832;
    assign _2836 = _2833 & _2835;
    assign _2846 = _2836 ? _741 : _2844;
    assign _2827 = _1260 == _2648;
    assign _2847 = _2827 ? _2846 : _2830;
    assign _83 = _2847;
    always @(posedge _423) begin
        if (_421)
            _2830 <= _700;
        else
            _2830 <= _83;
    end
    assign _3146 = _1711[5:5];
    assign _3148 = _3146 ? _2830 : _700;
    assign _3152 = _3130 ? _3151 : _3148;
    assign _2864 = _2851 + _741;
    assign _2860 = _2851 == _2397;
    assign _2861 = ~ _2860;
    assign _2858 = _1711[6:6];
    assign _2862 = _2858 & _2861;
    assign _2865 = _2862 ? _2864 : _2851;
    assign _2855 = _1711[6:6];
    assign _2856 = ~ _2855;
    assign _2853 = f_changed[6:6];
    assign _2852 = f_chg_now[6:6];
    assign _2854 = _2852 & _2853;
    assign _2857 = _2854 & _2856;
    assign _2867 = _2857 ? _741 : _2865;
    assign _2848 = _1260 == _2648;
    assign _2868 = _2848 ? _2867 : _2851;
    assign _84 = _2868;
    always @(posedge _423) begin
        if (_421)
            _2851 <= _700;
        else
            _2851 <= _84;
    end
    assign _3142 = _1711[6:6];
    assign _3144 = _3142 ? _2851 : _700;
    assign _2885 = _2872 + _741;
    assign _2881 = _2872 == _2397;
    assign _2882 = ~ _2881;
    assign _2879 = _1711[7:7];
    assign _2883 = _2879 & _2882;
    assign _2886 = _2883 ? _2885 : _2872;
    assign _2876 = _1711[7:7];
    assign _2877 = ~ _2876;
    assign _2874 = f_changed[7:7];
    assign _2873 = f_chg_now[7:7];
    assign _2875 = _2873 & _2874;
    assign _2878 = _2875 & _2877;
    assign _2888 = _2878 ? _741 : _2886;
    assign _2869 = _1260 == _2648;
    assign _2889 = _2869 ? _2888 : _2872;
    assign _85 = _2889;
    always @(posedge _423) begin
        if (_421)
            _2872 <= _700;
        else
            _2872 <= _85;
    end
    assign _3139 = _1711[7:7];
    assign _3141 = _3139 ? _2872 : _700;
    assign _3145 = _3133 ? _3144 : _3141;
    assign _3153 = _3132 ? _3152 : _3145;
    assign _3169 = _3129 ? _3168 : _3153;
    assign _3134 = _1740[7:7];
    assign _3133 = _1740[6:6];
    assign _3135 = _3133 | _3134;
    assign _3131 = _1740[5:5];
    assign _3130 = _1740[4:4];
    assign _3132 = _3130 | _3131;
    assign _3136 = _3132 | _3135;
    assign _3127 = _1740[3:3];
    assign _3126 = _1740[2:2];
    assign _3128 = _3126 | _3127;
    assign _3124 = _1740[1:1];
    assign _3123 = _1740[0:0];
    assign _3125 = _3123 | _3124;
    assign _3129 = _3125 | _3128;
    assign _3137 = _3129 | _3136;
    assign _3170 = _3137 ? _3169 : _700;
    assign _2907 = _2894 + _741;
    assign _2903 = _2894 == _2397;
    assign _2904 = ~ _2903;
    assign _2901 = f_changed[0:0];
    assign _2905 = _2901 & _2904;
    assign _2908 = _2905 ? _2907 : _2894;
    assign _2898 = f_changed[0:0];
    assign _2899 = ~ _2898;
    assign _2897 = f_chg_now[0:0];
    assign _2900 = _2897 & _2899;
    assign _2910 = _2900 ? _741 : _2908;
    assign _2891 = _1260 == _2649;
    assign _2896 = _2891 ? _700 : _2894;
    assign _2890 = _1260 == _2648;
    assign _2911 = _2890 ? _2910 : _2896;
    assign _86 = _2911;
    always @(posedge _423) begin
        if (_421)
            _2894 <= _700;
        else
            _2894 <= _86;
    end
    assign _3112 = f_watch[0:0];
    assign _3111 = f_changed[0:0];
    assign _3113 = _3111 & _3112;
    assign _3115 = _3113 ? _2894 : _700;
    assign _2929 = _2916 + _741;
    assign _2925 = _2916 == _2397;
    assign _2926 = ~ _2925;
    assign _2923 = f_changed[1:1];
    assign _2927 = _2923 & _2926;
    assign _2930 = _2927 ? _2929 : _2916;
    assign _2920 = f_changed[1:1];
    assign _2921 = ~ _2920;
    assign _2919 = f_chg_now[1:1];
    assign _2922 = _2919 & _2921;
    assign _2932 = _2922 ? _741 : _2930;
    assign _2913 = _1260 == _2649;
    assign _2918 = _2913 ? _700 : _2916;
    assign _2912 = _1260 == _2648;
    assign _2933 = _2912 ? _2932 : _2918;
    assign _87 = _2933;
    always @(posedge _423) begin
        if (_421)
            _2916 <= _700;
        else
            _2916 <= _87;
    end
    assign _3107 = f_watch[1:1];
    assign _3106 = f_changed[1:1];
    assign _3108 = _3106 & _3107;
    assign _3110 = _3108 ? _2916 : _700;
    assign _3116 = _3110 < _3115;
    assign _3117 = _3116 ? _3115 : _3110;
    assign _2951 = _2938 + _741;
    assign _2947 = _2938 == _2397;
    assign _2948 = ~ _2947;
    assign _2945 = f_changed[2:2];
    assign _2949 = _2945 & _2948;
    assign _2952 = _2949 ? _2951 : _2938;
    assign _2942 = f_changed[2:2];
    assign _2943 = ~ _2942;
    assign _2941 = f_chg_now[2:2];
    assign _2944 = _2941 & _2943;
    assign _2954 = _2944 ? _741 : _2952;
    assign _2935 = _1260 == _2649;
    assign _2940 = _2935 ? _700 : _2938;
    assign _2934 = _1260 == _2648;
    assign _2955 = _2934 ? _2954 : _2940;
    assign _88 = _2955;
    always @(posedge _423) begin
        if (_421)
            _2938 <= _700;
        else
            _2938 <= _88;
    end
    assign _3100 = f_watch[2:2];
    assign _3099 = f_changed[2:2];
    assign _3101 = _3099 & _3100;
    assign _3103 = _3101 ? _2938 : _700;
    assign _2973 = _2960 + _741;
    assign _2969 = _2960 == _2397;
    assign _2970 = ~ _2969;
    assign _2967 = f_changed[3:3];
    assign _2971 = _2967 & _2970;
    assign _2974 = _2971 ? _2973 : _2960;
    assign _2964 = f_changed[3:3];
    assign _2965 = ~ _2964;
    assign _2963 = f_chg_now[3:3];
    assign _2966 = _2963 & _2965;
    assign _2976 = _2966 ? _741 : _2974;
    assign _2957 = _1260 == _2649;
    assign _2962 = _2957 ? _700 : _2960;
    assign _2956 = _1260 == _2648;
    assign _2977 = _2956 ? _2976 : _2962;
    assign _89 = _2977;
    always @(posedge _423) begin
        if (_421)
            _2960 <= _700;
        else
            _2960 <= _89;
    end
    assign _3095 = f_watch[3:3];
    assign _3094 = f_changed[3:3];
    assign _3096 = _3094 & _3095;
    assign _3098 = _3096 ? _2960 : _700;
    assign _3104 = _3098 < _3103;
    assign _3105 = _3104 ? _3103 : _3098;
    assign _3118 = _3105 < _3117;
    assign _3119 = _3118 ? _3117 : _3105;
    assign _2995 = _2982 + _741;
    assign _2991 = _2982 == _2397;
    assign _2992 = ~ _2991;
    assign _2989 = f_changed[4:4];
    assign _2993 = _2989 & _2992;
    assign _2996 = _2993 ? _2995 : _2982;
    assign _2986 = f_changed[4:4];
    assign _2987 = ~ _2986;
    assign _2985 = f_chg_now[4:4];
    assign _2988 = _2985 & _2987;
    assign _2998 = _2988 ? _741 : _2996;
    assign _2979 = _1260 == _2649;
    assign _2984 = _2979 ? _700 : _2982;
    assign _2978 = _1260 == _2648;
    assign _2999 = _2978 ? _2998 : _2984;
    assign _90 = _2999;
    always @(posedge _423) begin
        if (_421)
            _2982 <= _700;
        else
            _2982 <= _90;
    end
    assign _3086 = f_watch[4:4];
    assign _3085 = f_changed[4:4];
    assign _3087 = _3085 & _3086;
    assign _3089 = _3087 ? _2982 : _700;
    assign _3017 = _3004 + _741;
    assign _3013 = _3004 == _2397;
    assign _3014 = ~ _3013;
    assign _3011 = f_changed[5:5];
    assign _3015 = _3011 & _3014;
    assign _3018 = _3015 ? _3017 : _3004;
    assign _3008 = f_changed[5:5];
    assign _3009 = ~ _3008;
    assign _3007 = f_chg_now[5:5];
    assign _3010 = _3007 & _3009;
    assign _3020 = _3010 ? _741 : _3018;
    assign _3001 = _1260 == _2649;
    assign _3006 = _3001 ? _700 : _3004;
    assign _3000 = _1260 == _2648;
    assign _3021 = _3000 ? _3020 : _3006;
    assign _91 = _3021;
    always @(posedge _423) begin
        if (_421)
            _3004 <= _700;
        else
            _3004 <= _91;
    end
    assign _3081 = f_watch[5:5];
    assign _3080 = f_changed[5:5];
    assign _3082 = _3080 & _3081;
    assign _3084 = _3082 ? _3004 : _700;
    assign _3090 = _3084 < _3089;
    assign _3091 = _3090 ? _3089 : _3084;
    assign _3039 = _3026 + _741;
    assign _3035 = _3026 == _2397;
    assign _3036 = ~ _3035;
    assign _3033 = f_changed[6:6];
    assign _3037 = _3033 & _3036;
    assign _3040 = _3037 ? _3039 : _3026;
    assign _3030 = f_changed[6:6];
    assign _3031 = ~ _3030;
    assign _3029 = f_chg_now[6:6];
    assign _3032 = _3029 & _3031;
    assign _3042 = _3032 ? _741 : _3040;
    assign _3023 = _1260 == _2649;
    assign _3028 = _3023 ? _700 : _3026;
    assign _3022 = _1260 == _2648;
    assign _3043 = _3022 ? _3042 : _3028;
    assign _92 = _3043;
    always @(posedge _423) begin
        if (_421)
            _3026 <= _700;
        else
            _3026 <= _92;
    end
    assign _3074 = f_watch[6:6];
    assign _3073 = f_changed[6:6];
    assign _3075 = _3073 & _3074;
    assign _3077 = _3075 ? _3026 : _700;
    assign _3061 = _3048 + _741;
    assign _3057 = _3048 == _2397;
    assign _3058 = ~ _3057;
    assign _3055 = f_changed[7:7];
    assign _3059 = _3055 & _3058;
    assign _3062 = _3059 ? _3061 : _3048;
    assign _3052 = f_changed[7:7];
    assign _3053 = ~ _3052;
    assign _3051 = f_chg_now[7:7];
    assign _3054 = _3051 & _3053;
    assign _3064 = _3054 ? _741 : _3062;
    assign _3045 = _1260 == _2649;
    assign _3050 = _3045 ? _700 : _3048;
    assign _3044 = _1260 == _2648;
    assign _3065 = _3044 ? _3064 : _3050;
    assign _93 = _3065;
    always @(posedge _423) begin
        if (_421)
            _3048 <= _700;
        else
            _3048 <= _93;
    end
    assign _3069 = f_watch[7:7];
    assign _3068 = f_changed[7:7];
    assign _3070 = _3068 & _3069;
    assign _3072 = _3070 ? _3048 : _700;
    assign _3078 = _3072 < _3077;
    assign _3079 = _3078 ? _3077 : _3072;
    assign _3092 = _3079 < _3091;
    assign _3093 = _3092 ? _3091 : _3079;
    assign _3120 = _3093 < _3119;
    assign _3121 = _3120 ? _3119 : _3093;
    assign _3122 = f_unexp_now ? _3121 : _700;
    assign _3171 = f_amb_now ? _3170 : _3122;
    assign _3066 = ts_reg[2:0];
    assign _3172 = _3066 < _3171;
    assign _3174 = _3172 ? ts_hi_m1 : _3173;
    assign _3176 = { _3174,
                     _3175 };
    assign _3180 = { _3176,
                     _2266,
                     _3179,
                     _1288 };
    always @(posedge _423) begin
        if (_421)
            _3183 <= _3245;
        else
            _3183 <= _3180;
    end
    assign _94 = _3183;
    always @(posedge _423) begin
        if (_421)
            _3207 <= _3245;
        else
            if (_3206)
                _3207 <= _94;
    end
    assign _3200 = _3198 + _741;
    assign _2587 = 4'b0000;
    assign _3189 = 4'b0001;
    assign _3190 = _95 + _3189;
    assign _3188 = _95 - _3189;
    assign _3191 = _2702 ? _3190 : _3188;
    assign _2244 = 4'b1000;
    assign _2245 = _95 == _2244;
    assign _2701 = ~ _2245;
    assign _2702 = _292 & _2701;
    assign _3186 = _2702 ^ _3185;
    assign _3192 = _3186 ? _3191 : _95;
    always @(posedge _423) begin
        if (_421)
            _3195 <= _2587;
        else
            _3195 <= _3192;
    end
    assign _95 = _3195;
    assign _2588 = _95 == _2587;
    assign _3184 = ~ _2588;
    assign _97 = host_vlog_pop;
    assign _3185 = _97 & _3184;
    assign _3201 = _3185 ? _3200 : _3198;
    assign _98 = _3201;
    always @(posedge _423) begin
        if (_421)
            _3198 <= _700;
        else
            _3198 <= _98;
    end
    always @* begin
        case (_3198)
        0:
            _3250 <= _3207;
        1:
            _3250 <= _3213;
        2:
            _3250 <= _3219;
        3:
            _3250 <= _3225;
        4:
            _3250 <= _3231;
        5:
            _3250 <= _3237;
        6:
            _3250 <= _3243;
        default:
            _3250 <= _3249;
        endcase
    end
    assign _3462 = 5'b11111;
    assign _3463 = _101 == _3462;
    assign _3464 = _3256 & _3463;
    always @(posedge _423) begin
        if (_421)
            _3465 <= _463;
        else
            if (_3464)
                _3465 <= _295;
    end
    assign _3456 = 5'b11110;
    assign _3457 = _101 == _3456;
    assign _3458 = _3256 & _3457;
    always @(posedge _423) begin
        if (_421)
            _3459 <= _463;
        else
            if (_3458)
                _3459 <= _295;
    end
    assign _3450 = 5'b11101;
    assign _3451 = _101 == _3450;
    assign _3452 = _3256 & _3451;
    always @(posedge _423) begin
        if (_421)
            _3453 <= _463;
        else
            if (_3452)
                _3453 <= _295;
    end
    assign _3444 = 5'b11100;
    assign _3445 = _101 == _3444;
    assign _3446 = _3256 & _3445;
    always @(posedge _423) begin
        if (_421)
            _3447 <= _463;
        else
            if (_3446)
                _3447 <= _295;
    end
    assign _3438 = 5'b11011;
    assign _3439 = _101 == _3438;
    assign _3440 = _3256 & _3439;
    always @(posedge _423) begin
        if (_421)
            _3441 <= _463;
        else
            if (_3440)
                _3441 <= _295;
    end
    assign _3432 = 5'b11010;
    assign _3433 = _101 == _3432;
    assign _3434 = _3256 & _3433;
    always @(posedge _423) begin
        if (_421)
            _3435 <= _463;
        else
            if (_3434)
                _3435 <= _295;
    end
    assign _3426 = 5'b11001;
    assign _3427 = _101 == _3426;
    assign _3428 = _3256 & _3427;
    always @(posedge _423) begin
        if (_421)
            _3429 <= _463;
        else
            if (_3428)
                _3429 <= _295;
    end
    assign _3420 = 5'b11000;
    assign _3421 = _101 == _3420;
    assign _3422 = _3256 & _3421;
    always @(posedge _423) begin
        if (_421)
            _3423 <= _463;
        else
            if (_3422)
                _3423 <= _295;
    end
    assign _3414 = 5'b10111;
    assign _3415 = _101 == _3414;
    assign _3416 = _3256 & _3415;
    always @(posedge _423) begin
        if (_421)
            _3417 <= _463;
        else
            if (_3416)
                _3417 <= _295;
    end
    assign _3408 = 5'b10110;
    assign _3409 = _101 == _3408;
    assign _3410 = _3256 & _3409;
    always @(posedge _423) begin
        if (_421)
            _3411 <= _463;
        else
            if (_3410)
                _3411 <= _295;
    end
    assign _3402 = 5'b10101;
    assign _3403 = _101 == _3402;
    assign _3404 = _3256 & _3403;
    always @(posedge _423) begin
        if (_421)
            _3405 <= _463;
        else
            if (_3404)
                _3405 <= _295;
    end
    assign _3396 = 5'b10100;
    assign _3397 = _101 == _3396;
    assign _3398 = _3256 & _3397;
    always @(posedge _423) begin
        if (_421)
            _3399 <= _463;
        else
            if (_3398)
                _3399 <= _295;
    end
    assign _3390 = 5'b10011;
    assign _3391 = _101 == _3390;
    assign _3392 = _3256 & _3391;
    always @(posedge _423) begin
        if (_421)
            _3393 <= _463;
        else
            if (_3392)
                _3393 <= _295;
    end
    assign _3384 = 5'b10010;
    assign _3385 = _101 == _3384;
    assign _3386 = _3256 & _3385;
    always @(posedge _423) begin
        if (_421)
            _3387 <= _463;
        else
            if (_3386)
                _3387 <= _295;
    end
    assign _3378 = 5'b10001;
    assign _3379 = _101 == _3378;
    assign _3380 = _3256 & _3379;
    always @(posedge _423) begin
        if (_421)
            _3381 <= _463;
        else
            if (_3380)
                _3381 <= _295;
    end
    assign _3372 = 5'b10000;
    assign _3373 = _101 == _3372;
    assign _3374 = _3256 & _3373;
    always @(posedge _423) begin
        if (_421)
            _3375 <= _463;
        else
            if (_3374)
                _3375 <= _295;
    end
    assign _3366 = 5'b01111;
    assign _3367 = _101 == _3366;
    assign _3368 = _3256 & _3367;
    always @(posedge _423) begin
        if (_421)
            _3369 <= _463;
        else
            if (_3368)
                _3369 <= _295;
    end
    assign _3360 = 5'b01110;
    assign _3361 = _101 == _3360;
    assign _3362 = _3256 & _3361;
    always @(posedge _423) begin
        if (_421)
            _3363 <= _463;
        else
            if (_3362)
                _3363 <= _295;
    end
    assign _3354 = 5'b01101;
    assign _3355 = _101 == _3354;
    assign _3356 = _3256 & _3355;
    always @(posedge _423) begin
        if (_421)
            _3357 <= _463;
        else
            if (_3356)
                _3357 <= _295;
    end
    assign _3348 = 5'b01100;
    assign _3349 = _101 == _3348;
    assign _3350 = _3256 & _3349;
    always @(posedge _423) begin
        if (_421)
            _3351 <= _463;
        else
            if (_3350)
                _3351 <= _295;
    end
    assign _3342 = 5'b01011;
    assign _3343 = _101 == _3342;
    assign _3344 = _3256 & _3343;
    always @(posedge _423) begin
        if (_421)
            _3345 <= _463;
        else
            if (_3344)
                _3345 <= _295;
    end
    assign _3336 = 5'b01010;
    assign _3337 = _101 == _3336;
    assign _3338 = _3256 & _3337;
    always @(posedge _423) begin
        if (_421)
            _3339 <= _463;
        else
            if (_3338)
                _3339 <= _295;
    end
    assign _3330 = 5'b01001;
    assign _3331 = _101 == _3330;
    assign _3332 = _3256 & _3331;
    always @(posedge _423) begin
        if (_421)
            _3333 <= _463;
        else
            if (_3332)
                _3333 <= _295;
    end
    assign _3324 = 5'b01000;
    assign _3325 = _101 == _3324;
    assign _3326 = _3256 & _3325;
    always @(posedge _423) begin
        if (_421)
            _3327 <= _463;
        else
            if (_3326)
                _3327 <= _295;
    end
    assign _3318 = 5'b00111;
    assign _3319 = _101 == _3318;
    assign _3320 = _3256 & _3319;
    always @(posedge _423) begin
        if (_421)
            _3321 <= _463;
        else
            if (_3320)
                _3321 <= _295;
    end
    assign _3312 = 5'b00110;
    assign _3313 = _101 == _3312;
    assign _3314 = _3256 & _3313;
    always @(posedge _423) begin
        if (_421)
            _3315 <= _463;
        else
            if (_3314)
                _3315 <= _295;
    end
    assign _3306 = 5'b00101;
    assign _3307 = _101 == _3306;
    assign _3308 = _3256 & _3307;
    always @(posedge _423) begin
        if (_421)
            _3309 <= _463;
        else
            if (_3308)
                _3309 <= _295;
    end
    assign _3300 = 5'b00100;
    assign _3301 = _101 == _3300;
    assign _3302 = _3256 & _3301;
    always @(posedge _423) begin
        if (_421)
            _3303 <= _463;
        else
            if (_3302)
                _3303 <= _295;
    end
    assign _3294 = 5'b00011;
    assign _3295 = _101 == _3294;
    assign _3296 = _3256 & _3295;
    always @(posedge _423) begin
        if (_421)
            _3297 <= _463;
        else
            if (_3296)
                _3297 <= _295;
    end
    assign _3288 = 5'b00010;
    assign _3289 = _101 == _3288;
    assign _3290 = _3256 & _3289;
    always @(posedge _423) begin
        if (_421)
            _3291 <= _463;
        else
            if (_3290)
                _3291 <= _295;
    end
    assign _3283 = _101 == _2577;
    assign _3284 = _3256 & _3283;
    always @(posedge _423) begin
        if (_421)
            _3285 <= _463;
        else
            if (_3284)
                _3285 <= _295;
    end
    assign _3263 = f_rx_rc[4:0];
    assign _3264 = _3262 + _3263;
    assign _3258 = _101 + _2577;
    assign _3259 = _3256 ? _3258 : _101;
    assign _3265 = _293 ? _3264 : _3259;
    always @(posedge _423) begin
        if (_421)
            _3268 <= _2575;
        else
            _3268 <= _3265;
    end
    assign _101 = _3268;
    assign _3277 = _101 == _2575;
    assign _3278 = _3256 & _3277;
    always @(posedge _423) begin
        if (_421)
            _3279 <= _463;
        else
            if (_3278)
                _3279 <= _295;
    end
    assign _3272 = _3262 + _2577;
    assign _3273 = _3270 ? _3272 : _3262;
    assign _102 = _3273;
    always @(posedge _423) begin
        if (_421)
            _3262 <= _2575;
        else
            _3262 <= _102;
    end
    always @* begin
        case (_3262)
        0:
            _3466 <= _3279;
        1:
            _3466 <= _3285;
        2:
            _3466 <= _3291;
        3:
            _3466 <= _3297;
        4:
            _3466 <= _3303;
        5:
            _3466 <= _3309;
        6:
            _3466 <= _3315;
        7:
            _3466 <= _3321;
        8:
            _3466 <= _3327;
        9:
            _3466 <= _3333;
        10:
            _3466 <= _3339;
        11:
            _3466 <= _3345;
        12:
            _3466 <= _3351;
        13:
            _3466 <= _3357;
        14:
            _3466 <= _3363;
        15:
            _3466 <= _3369;
        16:
            _3466 <= _3375;
        17:
            _3466 <= _3381;
        18:
            _3466 <= _3387;
        19:
            _3466 <= _3393;
        20:
            _3466 <= _3399;
        21:
            _3466 <= _3405;
        22:
            _3466 <= _3411;
        23:
            _3466 <= _3417;
        24:
            _3466 <= _3423;
        25:
            _3466 <= _3429;
        26:
            _3466 <= _3435;
        27:
            _3466 <= _3441;
        28:
            _3466 <= _3447;
        29:
            _3466 <= _3453;
        30:
            _3466 <= _3459;
        default:
            _3466 <= _3465;
        endcase
    end
    assign _3467 = 32'b00000000000000000000000000000001;
    assign _3468 = ts_reg + _3467;
    assign _106 = _3468;
    always @(posedge _423) begin
        if (_421)
            ts_reg <= _2692;
        else
            ts_reg <= _106;
    end
    assign _3470 = 2'b00;
    assign _3177 = { _2552,
                     f_unexp_now };
    assign _3179 = f_amb_now ? _3470 : _3177;
    always @(posedge _423) begin
        if (_421)
            _3471 <= _3470;
        else
            _3471 <= _3179;
    end
    always @(posedge _423) begin
        if (_421)
            _3474 <= _2335;
        else
            _3474 <= f_viol_now;
    end
    always @(posedge _423) begin
        if (_421)
            _3477 <= _3470;
        else
            _3477 <= f_winner;
    end
    always @(posedge _423) begin
        if (_421)
            _3480 <= _2335;
        else
            _3480 <= _2182;
    end
    assign _3481 = _1366[60:60];
    assign _3482 = f_in_eval & _3481;
    assign _3483 = ~ _2352;
    assign _3705 = _119 & _3704;
    assign _3706 = ~ _3705;
    assign _3505 = _1366[23:16];
    assign _3503 = _1734[86:79];
    assign _3502 = _1728[86:79];
    assign _3501 = _1722[86:79];
    assign _3500 = _1284[86:79];
    always @* begin
        case (f_winner)
        0:
            _3504 <= _3500;
        1:
            _3504 <= _3501;
        2:
            _3504 <= _3502;
        default:
            _3504 <= _3503;
        endcase
    end
    assign _3506 = f_entry_now ? _3505 : _3504;
    assign _3507 = _3506 & f_a_mask;
    assign _3498 = ~ f_a_mask;
    assign _3499 = f_poe & _3498;
    assign _3508 = _3499 | _3507;
    assign _3623 = _3508 | _3622;
    assign _3624 = _3487 ? _3623 : f_poe;
    assign _3626 = _430 ? _463 : _3624;
    assign _3628 = _2430 ? _463 : _3626;
    assign _116 = _3628;
    always @(posedge _423) begin
        if (_421)
            f_poe <= _463;
        else
            f_poe <= _116;
    end
    assign _3707 = f_poe & _3706;
    assign _119 = host_open_drain;
    assign _6659 = ~ _119;
    assign _3702 = f_lane1_out & _3696;
    assign _3701 = ~ f_lane1_out;
    assign _3699 = ~ f_lane0_out;
    assign _3700 = _3699 & _3696;
    assign _3698 = f_lane0_out & _3696;
    assign _3697 = ~ f_lane0_out;
    assign _3696 = f_pout[0:0];
    assign _3695 = _440[2:0];
    always @* begin
        case (_3695)
        0:
            _3703 <= _3696;
        1:
            _3703 <= f_lane0_out;
        2:
            _3703 <= _3697;
        3:
            _3703 <= _3698;
        4:
            _3703 <= _3700;
        5:
            _3703 <= f_lane1_out;
        6:
            _3703 <= _3701;
        default:
            _3703 <= _3702;
        endcase
    end
    assign _3693 = f_lane1_out & _3687;
    assign _3692 = ~ f_lane1_out;
    assign _3690 = ~ f_lane0_out;
    assign _3691 = _3690 & _3687;
    assign _3689 = f_lane0_out & _3687;
    assign _3688 = ~ f_lane0_out;
    assign _3687 = f_pout[1:1];
    assign _3686 = _440[5:3];
    always @* begin
        case (_3686)
        0:
            _3694 <= _3687;
        1:
            _3694 <= f_lane0_out;
        2:
            _3694 <= _3688;
        3:
            _3694 <= _3689;
        4:
            _3694 <= _3691;
        5:
            _3694 <= f_lane1_out;
        6:
            _3694 <= _3692;
        default:
            _3694 <= _3693;
        endcase
    end
    assign _3684 = f_lane1_out & _3678;
    assign _3683 = ~ f_lane1_out;
    assign _3681 = ~ f_lane0_out;
    assign _3682 = _3681 & _3678;
    assign _3680 = f_lane0_out & _3678;
    assign _3679 = ~ f_lane0_out;
    assign _3678 = f_pout[2:2];
    assign _3677 = _440[8:6];
    always @* begin
        case (_3677)
        0:
            _3685 <= _3678;
        1:
            _3685 <= f_lane0_out;
        2:
            _3685 <= _3679;
        3:
            _3685 <= _3680;
        4:
            _3685 <= _3682;
        5:
            _3685 <= f_lane1_out;
        6:
            _3685 <= _3683;
        default:
            _3685 <= _3684;
        endcase
    end
    assign _3675 = f_lane1_out & _3669;
    assign _3674 = ~ f_lane1_out;
    assign _3672 = ~ f_lane0_out;
    assign _3673 = _3672 & _3669;
    assign _3671 = f_lane0_out & _3669;
    assign _3670 = ~ f_lane0_out;
    assign _3669 = f_pout[3:3];
    assign _3668 = _440[11:9];
    always @* begin
        case (_3668)
        0:
            _3676 <= _3669;
        1:
            _3676 <= f_lane0_out;
        2:
            _3676 <= _3670;
        3:
            _3676 <= _3671;
        4:
            _3676 <= _3673;
        5:
            _3676 <= f_lane1_out;
        6:
            _3676 <= _3674;
        default:
            _3676 <= _3675;
        endcase
    end
    assign _3666 = f_lane1_out & _3660;
    assign _3665 = ~ f_lane1_out;
    assign _3663 = ~ f_lane0_out;
    assign _3664 = _3663 & _3660;
    assign _3662 = f_lane0_out & _3660;
    assign _3661 = ~ f_lane0_out;
    assign _3660 = f_pout[4:4];
    assign _3659 = _440[14:12];
    always @* begin
        case (_3659)
        0:
            _3667 <= _3660;
        1:
            _3667 <= f_lane0_out;
        2:
            _3667 <= _3661;
        3:
            _3667 <= _3662;
        4:
            _3667 <= _3664;
        5:
            _3667 <= f_lane1_out;
        6:
            _3667 <= _3665;
        default:
            _3667 <= _3666;
        endcase
    end
    assign _3657 = f_lane1_out & _3651;
    assign _3656 = ~ f_lane1_out;
    assign _3654 = ~ f_lane0_out;
    assign _3655 = _3654 & _3651;
    assign _3653 = f_lane0_out & _3651;
    assign _3652 = ~ f_lane0_out;
    assign _3651 = f_pout[5:5];
    assign _3650 = _440[17:15];
    always @* begin
        case (_3650)
        0:
            _3658 <= _3651;
        1:
            _3658 <= f_lane0_out;
        2:
            _3658 <= _3652;
        3:
            _3658 <= _3653;
        4:
            _3658 <= _3655;
        5:
            _3658 <= f_lane1_out;
        6:
            _3658 <= _3656;
        default:
            _3658 <= _3657;
        endcase
    end
    assign _3648 = f_lane1_out & _3642;
    assign _3647 = ~ f_lane1_out;
    assign _3645 = ~ f_lane0_out;
    assign _3646 = _3645 & _3642;
    assign _3644 = f_lane0_out & _3642;
    assign _3643 = ~ f_lane0_out;
    assign _3642 = f_pout[6:6];
    assign _3641 = _440[20:18];
    always @* begin
        case (_3641)
        0:
            _3649 <= _3642;
        1:
            _3649 <= f_lane0_out;
        2:
            _3649 <= _3643;
        3:
            _3649 <= _3644;
        4:
            _3649 <= _3646;
        5:
            _3649 <= f_lane1_out;
        6:
            _3649 <= _3647;
        default:
            _3649 <= _3648;
        endcase
    end
    assign _3639 = f_lane1_out & _3633;
    assign _3638 = ~ f_lane1_out;
    assign _3636 = ~ f_lane0_out;
    assign _3637 = _3636 & _3633;
    assign _3635 = f_lane0_out & _3633;
    assign _3634 = ~ f_lane0_out;
    assign _6649 = _6648[3:0];
    assign _6651 = { _6649,
                     _2587 };
    assign _6645 = _6644[5:0];
    assign _6647 = { _6645,
                     _3470 };
    assign _6641 = f_tx_sr[6:0];
    assign _6643 = { _6641,
                     _2335 };
    assign _6640 = _3595[0:0];
    assign _6644 = _6640 ? _6643 : f_tx_sr;
    assign _6639 = _3595[1:1];
    assign _6648 = _6639 ? _6647 : _6644;
    assign _6638 = _3595[2:2];
    assign _6652 = _6638 ? _6651 : _6648;
    assign _6634 = _6633[3:0];
    assign _6636 = { _6634,
                     _2587 };
    assign _6630 = _6629[5:0];
    assign _6632 = { _6630,
                     _3470 };
    assign _6626 = f_tx_sr[6:0];
    assign _6628 = { _6626,
                     _2335 };
    assign _6625 = _3569[0:0];
    assign _6629 = _6625 ? _6628 : f_tx_sr;
    assign _6624 = _3569[1:1];
    assign _6633 = _6624 ? _6632 : _6629;
    assign _6623 = _3569[2:2];
    assign _6637 = _6623 ? _6636 : _6633;
    assign _6619 = _6618[3:0];
    assign _6621 = { _6619,
                     _2587 };
    assign _6615 = _6614[5:0];
    assign _6617 = { _6615,
                     _3470 };
    assign _6611 = f_tx_sr[6:0];
    assign _6613 = { _6611,
                     _2335 };
    assign _6610 = _3543[0:0];
    assign _6614 = _6610 ? _6613 : f_tx_sr;
    assign _6609 = _3543[1:1];
    assign _6618 = _6609 ? _6617 : _6614;
    assign _6608 = _3543[2:2];
    assign _6622 = _6608 ? _6621 : _6618;
    assign _6604 = _6603[3:0];
    assign _6606 = { _6604,
                     _2587 };
    assign _6600 = _6599[5:0];
    assign _6602 = { _6600,
                     _3470 };
    assign _6596 = f_tx_sr[6:0];
    assign _6598 = { _6596,
                     _2335 };
    assign _6595 = _3517[0:0];
    assign _6599 = _6595 ? _6598 : f_tx_sr;
    assign _6594 = _3517[1:1];
    assign _6603 = _6594 ? _6602 : _6599;
    assign _6593 = _3517[2:2];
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
    assign _6654 = _6653 & _3622;
    assign _3617 = _3616[3:0];
    assign _3619 = { _3617,
                     _2587 };
    assign _3613 = _3612[5:0];
    assign _3615 = { _3613,
                     _3470 };
    assign _3609 = _3608[6:0];
    assign _3611 = { _3609,
                     _2335 };
    assign _3606 = 8'b00001111;
    assign _3605 = 8'b00000011;
    assign _3602 = _2205[1:0];
    assign _3600 = _2194 == _3470;
    assign _3603 = _3600 ? _3602 : _3470;
    always @* begin
        case (_3603)
        0:
            _3608 <= _1132;
        1:
            _3608 <= _3605;
        2:
            _3608 <= _3606;
        default:
            _3608 <= _1128;
        endcase
    end
    assign _3598 = _3595[0:0];
    assign _3612 = _3598 ? _3611 : _3608;
    assign _3597 = _3595[1:1];
    assign _3616 = _3597 ? _3615 : _3612;
    assign _3596 = _3595[2:2];
    assign _3620 = _3596 ? _3619 : _3616;
    assign _3591 = _3590[3:0];
    assign _3593 = { _3591,
                     _2587 };
    assign _3587 = _3586[5:0];
    assign _3589 = { _3587,
                     _3470 };
    assign _3583 = _3582[6:0];
    assign _3585 = { _3583,
                     _2335 };
    assign _3576 = _2204[1:0];
    assign _3574 = _2193 == _3470;
    assign _3577 = _3574 ? _3576 : _3470;
    always @* begin
        case (_3577)
        0:
            _3582 <= _1132;
        1:
            _3582 <= _3605;
        2:
            _3582 <= _3606;
        default:
            _3582 <= _1128;
        endcase
    end
    assign _3572 = _3569[0:0];
    assign _3586 = _3572 ? _3585 : _3582;
    assign _3571 = _3569[1:1];
    assign _3590 = _3571 ? _3589 : _3586;
    assign _3570 = _3569[2:2];
    assign _3594 = _3570 ? _3593 : _3590;
    assign _3565 = _3564[3:0];
    assign _3567 = { _3565,
                     _2587 };
    assign _3561 = _3560[5:0];
    assign _3563 = { _3561,
                     _3470 };
    assign _3557 = _3556[6:0];
    assign _3559 = { _3557,
                     _2335 };
    assign _3550 = _2203[1:0];
    assign _3548 = _2192 == _3470;
    assign _3551 = _3548 ? _3550 : _3470;
    always @* begin
        case (_3551)
        0:
            _3556 <= _1132;
        1:
            _3556 <= _3605;
        2:
            _3556 <= _3606;
        default:
            _3556 <= _1128;
        endcase
    end
    assign _3546 = _3543[0:0];
    assign _3560 = _3546 ? _3559 : _3556;
    assign _3545 = _3543[1:1];
    assign _3564 = _3545 ? _3563 : _3560;
    assign _3544 = _3543[2:2];
    assign _3568 = _3544 ? _3567 : _3564;
    assign _3539 = _3538[3:0];
    assign _3541 = { _3539,
                     _2587 };
    assign _3535 = _3534[5:0];
    assign _3537 = { _3535,
                     _3470 };
    assign _3531 = _3530[6:0];
    assign _3533 = { _3531,
                     _2335 };
    assign _3524 = _2202[1:0];
    assign _3522 = _2191 == _3470;
    assign _3525 = _3522 ? _3524 : _3470;
    always @* begin
        case (_3525)
        0:
            _3530 <= _1132;
        1:
            _3530 <= _3605;
        2:
            _3530 <= _3606;
        default:
            _3530 <= _1128;
        endcase
    end
    assign _3520 = _3517[0:0];
    assign _3534 = _3520 ? _3533 : _3530;
    assign _3519 = _3517[1:1];
    assign _3538 = _3519 ? _3537 : _3534;
    assign _3518 = _3517[2:2];
    assign _3542 = _3518 ? _3541 : _3538;
    always @* begin
        case (f_winner)
        0:
            _3621 <= _3542;
        1:
            _3621 <= _3568;
        2:
            _3621 <= _3594;
        default:
            _3621 <= _3620;
        endcase
    end
    assign _3509 = ~ f_entry_now;
    assign f_a_tx_en = _3509 & _3514;
    assign _3622 = f_a_tx_en ? _3621 : _463;
    assign _6591 = ~ _3622;
    assign _6587 = _1366[15:8];
    assign _6585 = _1734[78:71];
    assign _6584 = _1728[78:71];
    assign _6583 = _1722[78:71];
    assign _6582 = _1284[78:71];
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
    assign _3496 = _1366[7:0];
    assign _3494 = _1734[70:63];
    assign _3493 = _1728[70:63];
    assign _3492 = _1722[70:63];
    assign _3491 = _1284[70:63];
    always @* begin
        case (f_winner)
        0:
            _3495 <= _3491;
        1:
            _3495 <= _3492;
        2:
            _3495 <= _3493;
        default:
            _3495 <= _3494;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3496 : _3495;
    assign _6580 = ~ f_a_mask;
    assign _6581 = f_pout & _6580;
    assign _6590 = _6581 | _6589;
    assign _6592 = _6590 & _6591;
    assign _6655 = _6592 | _6654;
    assign _3485 = _1663 == _3470;
    assign f_drive = _3485 | _1665;
    assign _3487 = f_act_en & f_drive;
    assign _6656 = _3487 ? _6655 : f_pout;
    assign _2373 = { gnd,
                     _196 };
    assign _2374 = _2373 < _445;
    assign _2371 = { gnd,
                     _194 };
    assign _2372 = _2371 < _445;
    assign _2375 = _2372 & _2374;
    assign _121 = host_crc_expect;
    assign _6573 = 32'b11111111111111111111111111111111;
    assign _3822 = 32'b11101101101110001000001100100000;
    assign _3820 = _3814[31:1];
    assign _3821 = { _2335,
                     _3820 };
    assign _3823 = _3821 ^ _3822;
    assign _3817 = _3814[31:1];
    assign _3818 = { _2335,
                     _3817 };
    assign _3810 = _3804[31:1];
    assign _3811 = { _2335,
                     _3810 };
    assign _3813 = _3811 ^ _3822;
    assign _3807 = _3804[31:1];
    assign _3808 = { _2335,
                     _3807 };
    assign _3800 = _3794[31:1];
    assign _3801 = { _2335,
                     _3800 };
    assign _3803 = _3801 ^ _3822;
    assign _3797 = _3794[31:1];
    assign _3798 = { _2335,
                     _3797 };
    assign _3790 = _3784[31:1];
    assign _3791 = { _2335,
                     _3790 };
    assign _3793 = _3791 ^ _3822;
    assign _3787 = _3784[31:1];
    assign _3788 = { _2335,
                     _3787 };
    assign _3780 = _3774[31:1];
    assign _3781 = { _2335,
                     _3780 };
    assign _3783 = _3781 ^ _3822;
    assign _3777 = _3774[31:1];
    assign _3778 = { _2335,
                     _3777 };
    assign _3770 = _3764[31:1];
    assign _3771 = { _2335,
                     _3770 };
    assign _3773 = _3771 ^ _3822;
    assign _3767 = _3764[31:1];
    assign _3768 = { _2335,
                     _3767 };
    assign _3760 = _3754[31:1];
    assign _3761 = { _2335,
                     _3760 };
    assign _3763 = _3761 ^ _3822;
    assign _3757 = _3754[31:1];
    assign _3758 = { _2335,
                     _3757 };
    assign _3750 = _3744[31:1];
    assign _3751 = { _2335,
                     _3750 };
    assign _3753 = _3751 ^ _3822;
    assign _3747 = _3744[31:1];
    assign _3748 = { _2335,
                     _3747 };
    assign _3741 = _416[127:120];
    assign _3740 = _416[119:112];
    assign _3739 = _416[111:104];
    assign _3738 = _416[103:96];
    assign _3737 = _416[95:88];
    assign _3736 = _416[87:80];
    assign _3735 = _416[79:72];
    assign _3734 = _416[71:64];
    assign _3733 = _416[63:56];
    assign _3732 = _416[55:48];
    assign _3731 = _416[47:40];
    assign _3730 = _416[39:32];
    assign _3729 = _416[31:24];
    assign _3728 = _416[23:16];
    assign _3727 = _416[15:8];
    assign _3726 = _416[7:0];
    assign _3723 = 13'b0000000000001;
    assign _3724 = f_sw_cnt - _3723;
    assign _3725 = _3724[3:0];
    always @* begin
        case (_3725)
        0:
            _3742 <= _3726;
        1:
            _3742 <= _3727;
        2:
            _3742 <= _3728;
        3:
            _3742 <= _3729;
        4:
            _3742 <= _3730;
        5:
            _3742 <= _3731;
        6:
            _3742 <= _3732;
        7:
            _3742 <= _3733;
        8:
            _3742 <= _3734;
        9:
            _3742 <= _3735;
        10:
            _3742 <= _3736;
        11:
            _3742 <= _3737;
        12:
            _3742 <= _3738;
        13:
            _3742 <= _3739;
        14:
            _3742 <= _3740;
        default:
            _3742 <= _3741;
        endcase
    end
    assign _3722 = 24'b000000000000000000000000;
    assign _3743 = { _3722,
                     _3742 };
    assign _3720 = f_sw_cnt == _2619;
    assign _3721 = ~ _3720;
    assign _3825 = _3721 ? _3824 : _3715;
    assign _3715 = _3710 ? _6573 : _3713;
    assign _3826 = f_sweeping ? _3825 : _3715;
    assign _122 = _3826;
    always @(posedge _423) begin
        if (_421)
            _3713 <= _6573;
        else
            _3713 <= _122;
    end
    assign _3744 = _3713 ^ _3743;
    assign _3745 = _3744[0:0];
    assign _3754 = _3745 ? _3753 : _3748;
    assign _3755 = _3754[0:0];
    assign _3764 = _3755 ? _3763 : _3758;
    assign _3765 = _3764[0:0];
    assign _3774 = _3765 ? _3773 : _3768;
    assign _3775 = _3774[0:0];
    assign _3784 = _3775 ? _3783 : _3778;
    assign _3785 = _3784[0:0];
    assign _3794 = _3785 ? _3793 : _3788;
    assign _3795 = _3794[0:0];
    assign _3804 = _3795 ? _3803 : _3798;
    assign _3805 = _3804[0:0];
    assign _3814 = _3805 ? _3813 : _3808;
    assign _3815 = _3814[0:0];
    assign _3824 = _3815 ? _3823 : _3818;
    assign _6574 = _3824 ^ _6573;
    assign f_sw_match = _6574 == _121;
    assign _6576 = f_sw_last ? f_sw_match : _6572;
    assign _6578 = _6560 ? _2335 : _6576;
    assign _6567 = f_store_we | _124;
    assign _6568 = _6567 | f_spec_we;
    assign _6570 = _6568 ? _2335 : f_image_valid;
    assign _6572 = _3710 ? _2335 : _6570;
    assign f_sw_last = f_sw_cnt == _2389;
    assign _6563 = f_sw_last ? _2335 : _6556;
    assign _124 = host_crc_expect_we;
    assign _6557 = _437 | _415;
    assign _6558 = _6557 | _124;
    assign _6559 = _6558 | f_spec_we;
    assign _6560 = f_sweeping & _6559;
    assign _6565 = _6560 ? _2335 : _6563;
    assign _3709 = ~ f_sweeping;
    assign _6549 = f_entry_now ? _2649 : _1260;
    assign _6545 = _4781 ? _2648 : _1260;
    assign _2564 = 2'b11;
    assign _6536 = f_policy == _2564;
    assign _6538 = _6536 ? _3470 : _1260;
    assign _6535 = f_policy == _2649;
    assign _6540 = _6535 ? _2648 : _6538;
    assign _6534 = f_policy == _3470;
    assign _6542 = _6534 ? _3470 : _6540;
    assign _6543 = f_viol_now ? _6542 : _1260;
    assign _2177 = f_chgmask3 & f_multi_eff;
    assign _2179 = _2177 == _463;
    assign _2170 = _2122 == _2601;
    assign _2165 = 16'b0000000000000000;
    assign _2166 = _2122 == _2165;
    assign _2167 = _2166 & _2147;
    assign _2164 = _2058 == _2118;
    assign _2168 = _2164 | _2167;
    assign _2171 = _2057 ? _2170 : _2168;
    assign _2161 = _1692[3:0];
    assign _2163 = _2161 == _2587;
    assign _2172 = _2163 | _2171;
    assign _2159 = _2122 == _2601;
    assign _2155 = _2122 == _2165;
    assign _2156 = _2155 & _2147;
    assign _2153 = _2058 == _2118;
    assign _2157 = _2153 | _2156;
    assign _2160 = _2057 ? _2159 : _2157;
    assign _2151 = _2109 == _2601;
    assign _2146 = { _2619,
                     f_adjage3 };
    assign _2147 = _2055 < _2146;
    assign _2141 = _2109 == _2165;
    assign _2148 = _2141 & _2147;
    assign _2139 = _2058 == _2106;
    assign _2149 = _2139 | _2148;
    assign _2152 = _2057 ? _2151 : _2149;
    assign _2138 = _1734[104:103];
    always @* begin
        case (_2138)
        0:
            _2173 <= vdd;
        1:
            _2173 <= _2152;
        2:
            _2173 <= _2160;
        default:
            _2173 <= _2172;
        endcase
    end
    assign _2137 = ~ _1665;
    assign _2174 = _2137 | _2173;
    assign _2130 = _1734[62:62];
    assign _2129 = _2127 == _2587;
    assign _2131 = _2129 & _2130;
    assign _2132 = _2131 & f_tx_last;
    assign _2133 = ~ _2132;
    assign _2127 = _1734[61:58];
    always @* begin
        case (_2127)
        0:
            _2134 <= _2133;
        1:
            _2134 <= _1621;
        2:
            _2134 <= _1625;
        3:
            _2134 <= _1629;
        4:
            _2134 <= f_tx_empty;
        5:
            _2134 <= _1107;
        6:
            _2134 <= f_flag6;
        7:
            _2134 <= _1649;
        8:
            _2134 <= _528;
        9:
            _2134 <= _1015;
        10:
            _2134 <= _1018;
        11:
            _2134 <= _1021;
        12:
            _2134 <= _787;
        13:
            _2134 <= _1005;
        14:
            _2134 <= _1657;
        default:
            _2134 <= _1011;
        endcase
    end
    assign _2135 = _2134 ^ _2130;
    assign _2122 = _1734[57:42];
    assign _2124 = _2122 == _2601;
    assign _2117 = 17'b00000000000000000;
    assign _2113 = _2059[57:42];
    assign _2114 = { gnd,
                     _2113 };
    assign _2115 = _2114 + _2102;
    always @(posedge _423) begin
        if (_421)
            _2118 <= _2117;
        else
            _2118 <= _2115;
    end
    assign _2119 = _2118 < _2058;
    assign _2120 = ~ _2119;
    assign _2109 = _1734[41:26];
    assign _2111 = _2109 == _2165;
    assign _2062 = 14'b00000000000000;
    assign _2102 = { _2062,
                     _2101 };
    assign _2060 = _2059[41:26];
    assign _2061 = { gnd,
                     _2060 };
    assign _2103 = _2061 + _2102;
    always @(posedge _423) begin
        if (_421)
            _2106 <= _2117;
        else
            _2106 <= _2103;
    end
    assign _2058 = { gnd,
                     _2055 };
    assign _2107 = _2058 < _2106;
    assign _2108 = ~ _2107;
    assign _2112 = _2108 | _2111;
    assign _2121 = _2112 & _2120;
    assign _2054 = _1734[25:24];
    always @* begin
        case (_2054)
        0:
            _2055 <= f_clk0;
        1:
            _2055 <= _1319;
        2:
            _2055 <= _1322;
        default:
            _2055 <= _1322;
        endcase
    end
    assign _2057 = _2055 == _2601;
    assign _2125 = _2057 ? _2124 : _2121;
    assign _2048 = f_changed_all & f_chgmask3;
    assign _2050 = _2048 == _463;
    assign _2051 = ~ _2050;
    assign _2047 = f_chgmask3 == _463;
    assign _2052 = _2047 | _2051;
    assign _2041 = _1734[7:0];
    assign _2039 = _1734[15:8];
    assign _2040 = _1288 ^ _2039;
    assign _2042 = _2040 & _2041;
    assign _2044 = _2042 == _463;
    assign _2045 = f_valid3 & _2044;
    assign _2053 = _2045 & _2052;
    assign _2126 = _2053 & _2125;
    assign _2136 = _2126 & _2135;
    assign _2175 = _2136 & _2174;
    assign _2176 = f_in_eval & _2175;
    assign _2180 = _2176 & _2179;
    assign f_fire3 = _2180 & _1749;
    assign _1714 = f_chgmask0 & f_multi_eff;
    assign _1716 = _1714 == _463;
    assign _1702 = _1605 == _2601;
    assign _1698 = _1605 == _2165;
    assign _1699 = _1698 & _1676;
    assign _1696 = _1326 == _1601;
    assign _1700 = _1696 | _1699;
    assign _1703 = _1325 ? _1702 : _1700;
    assign _1693 = _1692[3:0];
    assign _1695 = _1693 == _2587;
    assign _1704 = _1695 | _1703;
    assign _1688 = _1605 == _2601;
    assign _1684 = _1605 == _2165;
    assign _1685 = _1684 & _1676;
    assign _1682 = _1326 == _1601;
    assign _1686 = _1682 | _1685;
    assign _1689 = _1325 ? _1688 : _1686;
    assign _1680 = _1592 == _2601;
    assign _1675 = { _2619,
                     f_adjage0 };
    assign _1676 = _1323 < _1675;
    assign _1670 = _1592 == _2165;
    assign _1677 = _1670 & _1676;
    assign _1668 = _1326 == _1589;
    assign _1678 = _1668 | _1677;
    assign _1681 = _1325 ? _1680 : _1678;
    assign _1667 = _1284[104:103];
    always @* begin
        case (_1667)
        0:
            _1705 <= vdd;
        1:
            _1705 <= _1681;
        2:
            _1705 <= _1689;
        default:
            _1705 <= _1704;
        endcase
    end
    assign _1666 = ~ _1665;
    assign _1706 = _1666 | _1705;
    assign _1613 = _1284[62:62];
    assign _1612 = _1610 == _2587;
    assign _1614 = _1612 & _1613;
    assign _1618 = _1614 & f_tx_last;
    assign _1619 = ~ _1618;
    assign _1610 = _1284[61:58];
    always @* begin
        case (_1610)
        0:
            _1658 <= _1619;
        1:
            _1658 <= _1621;
        2:
            _1658 <= _1625;
        3:
            _1658 <= _1629;
        4:
            _1658 <= f_tx_empty;
        5:
            _1658 <= _1107;
        6:
            _1658 <= f_flag6;
        7:
            _1658 <= _1649;
        8:
            _1658 <= _528;
        9:
            _1658 <= _1015;
        10:
            _1658 <= _1018;
        11:
            _1658 <= _1021;
        12:
            _1658 <= _787;
        13:
            _1658 <= _1005;
        14:
            _1658 <= _1657;
        default:
            _1658 <= _1011;
        endcase
    end
    assign _1659 = _1658 ^ _1613;
    assign _1605 = _1284[57:42];
    assign _1607 = _1605 == _2601;
    assign _1596 = _1344[57:42];
    assign _1597 = { gnd,
                     _1596 };
    assign _1598 = _1597 + _1585;
    always @(posedge _423) begin
        if (_421)
            _1601 <= _2117;
        else
            _1601 <= _1598;
    end
    assign _1602 = _1601 < _1326;
    assign _1603 = ~ _1602;
    assign _1592 = _1284[41:26];
    assign _1594 = _1592 == _2165;
    assign _1585 = { _2062,
                     _1584 };
    assign _1345 = _1344[41:26];
    assign _1346 = { gnd,
                     _1345 };
    assign _1586 = _1346 + _1585;
    always @(posedge _423) begin
        if (_421)
            _1589 <= _2117;
        else
            _1589 <= _1586;
    end
    assign _1326 = { gnd,
                     _1323 };
    assign _1590 = _1326 < _1589;
    assign _1591 = ~ _1590;
    assign _1595 = _1591 | _1594;
    assign _1604 = _1595 & _1603;
    assign _1313 = _1284[25:24];
    always @* begin
        case (_1313)
        0:
            _1323 <= f_clk0;
        1:
            _1323 <= _1319;
        2:
            _1323 <= _1322;
        default:
            _1323 <= _1322;
        endcase
    end
    assign _1325 = _1323 == _2601;
    assign _1608 = _1325 ? _1607 : _1604;
    assign _1307 = f_changed_all & f_chgmask0;
    assign _1309 = _1307 == _463;
    assign _1310 = ~ _1309;
    assign _1298 = f_chgmask0 == _463;
    assign _1311 = _1298 | _1310;
    assign _1291 = _1284[7:0];
    assign _1289 = _1284[15:8];
    assign _1290 = _1288 ^ _1289;
    assign _1292 = _1290 & _1291;
    assign _1294 = _1292 == _463;
    assign _1272 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6519 = f_beat + _741;
    assign _6515 = _4781 ? _700 : f_beat;
    assign _6510 = f_policy == _2649;
    assign _6512 = _6510 ? _700 : f_beat;
    assign _2555 = f_changed_all & f_watch;
    assign _2557 = _2555 == _463;
    assign _2558 = ~ _2557;
    assign _2553 = ~ _2182;
    assign _2554 = f_in_eval & _2553;
    assign f_unexp_now = _2554 & _2558;
    assign _3830 = ~ f_amb_now;
    assign _3831 = _2552 & _3830;
    assign _3833 = _3831 ? _2337 : _3829;
    assign _3834 = _2182 ? _3829 : _3833;
    assign _3829 = f_act_en ? _2335 : _2550;
    assign _3827 = _1260 == _2649;
    assign _3835 = _3827 ? _3834 : _3829;
    assign _125 = _3835;
    always @(posedge _423) begin
        if (_421)
            _2550 <= _2335;
        else
            _2550 <= _125;
    end
    assign _2551 = ~ _2550;
    assign _6504 = { _2619,
                     _4684 };
    assign _6500 = 16'b0000000000000001;
    assign _6501 = f_clk0 + _6500;
    assign _6497 = f_clk0 == _2601;
    assign _6498 = ~ _6497;
    assign _6499 = f_tick & _6498;
    assign _6502 = _6499 ? _6501 : f_clk0;
    assign _4670 = _1366[26:24];
    assign _4668 = _1734[93:91];
    assign _4667 = _1728[93:91];
    assign _4666 = _1722[93:91];
    assign _4665 = _1284[93:91];
    assign _2033 = f_chgmask2 & f_multi_eff;
    assign _2035 = _2033 == _463;
    assign _2026 = _1978 == _2601;
    assign _2022 = _1978 == _2165;
    assign _2023 = _2022 & _2003;
    assign _2020 = _1914 == _1974;
    assign _2024 = _2020 | _2023;
    assign _2027 = _1913 ? _2026 : _2024;
    assign _2017 = _1692[3:0];
    assign _2019 = _2017 == _2587;
    assign _2028 = _2019 | _2027;
    assign _2015 = _1978 == _2601;
    assign _2011 = _1978 == _2165;
    assign _2012 = _2011 & _2003;
    assign _2009 = _1914 == _1974;
    assign _2013 = _2009 | _2012;
    assign _2016 = _1913 ? _2015 : _2013;
    assign _2007 = _1965 == _2601;
    assign _2002 = { _2619,
                     f_adjage2 };
    assign _2003 = _1911 < _2002;
    assign _1997 = _1965 == _2165;
    assign _2004 = _1997 & _2003;
    assign _1995 = _1914 == _1962;
    assign _2005 = _1995 | _2004;
    assign _2008 = _1913 ? _2007 : _2005;
    assign _1994 = _1728[104:103];
    always @* begin
        case (_1994)
        0:
            _2029 <= vdd;
        1:
            _2029 <= _2008;
        2:
            _2029 <= _2016;
        default:
            _2029 <= _2028;
        endcase
    end
    assign _1993 = ~ _1665;
    assign _2030 = _1993 | _2029;
    assign _1986 = _1728[62:62];
    assign _1985 = _1983 == _2587;
    assign _1987 = _1985 & _1986;
    assign _1988 = _1987 & f_tx_last;
    assign _1989 = ~ _1988;
    assign _1983 = _1728[61:58];
    always @* begin
        case (_1983)
        0:
            _1990 <= _1989;
        1:
            _1990 <= _1621;
        2:
            _1990 <= _1625;
        3:
            _1990 <= _1629;
        4:
            _1990 <= f_tx_empty;
        5:
            _1990 <= _1107;
        6:
            _1990 <= f_flag6;
        7:
            _1990 <= _1649;
        8:
            _1990 <= _528;
        9:
            _1990 <= _1015;
        10:
            _1990 <= _1018;
        11:
            _1990 <= _1021;
        12:
            _1990 <= _787;
        13:
            _1990 <= _1005;
        14:
            _1990 <= _1657;
        default:
            _1990 <= _1011;
        endcase
    end
    assign _1991 = _1990 ^ _1986;
    assign _1978 = _1728[57:42];
    assign _1980 = _1978 == _2601;
    assign _1969 = _1915[57:42];
    assign _1970 = { gnd,
                     _1969 };
    assign _1971 = _1970 + _1958;
    always @(posedge _423) begin
        if (_421)
            _1974 <= _2117;
        else
            _1974 <= _1971;
    end
    assign _1975 = _1974 < _1914;
    assign _1976 = ~ _1975;
    assign _1965 = _1728[41:26];
    assign _1967 = _1965 == _2165;
    assign _1958 = { _2062,
                     _1957 };
    assign _1916 = _1915[41:26];
    assign _1917 = { gnd,
                     _1916 };
    assign _1959 = _1917 + _1958;
    always @(posedge _423) begin
        if (_421)
            _1962 <= _2117;
        else
            _1962 <= _1959;
    end
    assign _1914 = { gnd,
                     _1911 };
    assign _1963 = _1914 < _1962;
    assign _1964 = ~ _1963;
    assign _1968 = _1964 | _1967;
    assign _1977 = _1968 & _1976;
    assign _1910 = _1728[25:24];
    always @* begin
        case (_1910)
        0:
            _1911 <= f_clk0;
        1:
            _1911 <= _1319;
        2:
            _1911 <= _1322;
        default:
            _1911 <= _1322;
        endcase
    end
    assign _1913 = _1911 == _2601;
    assign _1981 = _1913 ? _1980 : _1977;
    assign _1904 = f_changed_all & f_chgmask2;
    assign _1906 = _1904 == _463;
    assign _1907 = ~ _1906;
    assign _1903 = f_chgmask2 == _463;
    assign _1908 = _1903 | _1907;
    assign _1897 = _1728[7:0];
    assign _1895 = _1728[15:8];
    assign _1896 = _1288 ^ _1895;
    assign _1898 = _1896 & _1897;
    assign _1900 = _1898 == _463;
    assign _1901 = f_valid2 & _1900;
    assign _1909 = _1901 & _1908;
    assign _1982 = _1909 & _1981;
    assign _1992 = _1982 & _1991;
    assign _2031 = _1992 & _2030;
    assign _2032 = f_in_eval & _2031;
    assign _2036 = _2032 & _2035;
    assign f_fire2 = _2036 & _1749;
    assign _2186 = f_fire2 ? _2649 : _2564;
    assign _1748 = f_policy == _2648;
    assign f_chgmask3 = _1734[23:16];
    assign f_valid3 = _1734[111:111];
    assign _1738 = f_valid3 ? f_chgmask3 : _463;
    assign f_chgmask2 = _1728[23:16];
    assign f_valid2 = _1728[111:111];
    assign _1732 = f_valid2 ? f_chgmask2 : _463;
    assign _1726 = f_valid1 ? f_chgmask1 : _463;
    assign f_chgmask0 = _1284[23:16];
    assign _1720 = f_valid0 ? f_chgmask0 : _463;
    assign f_watch = _1366[57:50];
    assign _1721 = f_watch | _1720;
    assign _1727 = _1721 | _1726;
    assign _1733 = _1727 | _1732;
    assign f_relevant = _1733 | _1738;
    assign _1740 = f_multi_eff & f_relevant;
    assign _1742 = _1740 == _463;
    assign _1743 = ~ _1742;
    assign f_amb_now = f_in_eval & _1743;
    assign _1745 = ~ f_amb_now;
    assign _1749 = _1745 | _1748;
    assign _1712 = f_changed & f_chg_now;
    assign _3840 = f_changed & f_chg_now;
    assign _3841 = _1711 | _3840;
    assign _3837 = _1260 == _2649;
    assign _3839 = _3837 ? _463 : _1711;
    assign _3836 = _1260 == _2648;
    assign _3842 = _3836 ? _3841 : _3839;
    assign _3844 = _2430 ? _463 : _3842;
    assign _126 = _3844;
    always @(posedge _423) begin
        if (_421)
            _1711 <= _463;
        else
            _1711 <= _126;
    end
    assign f_multi_eff = _1711 | _1712;
    assign _1889 = f_chgmask1 & f_multi_eff;
    assign _1891 = _1889 == _463;
    assign _1882 = _1834 == _2601;
    assign _1878 = _1834 == _2165;
    assign _1879 = _1878 & _1859;
    assign _1876 = _1770 == _1830;
    assign _1880 = _1876 | _1879;
    assign _1883 = _1769 ? _1882 : _1880;
    assign _1691 = 16'b1010110011100001;
    assign _3849 = _1692[10:10];
    assign _3848 = _1692[12:12];
    assign _3850 = _3848 ^ _3849;
    assign _3847 = _1692[13:13];
    assign _3851 = _3847 ^ _3850;
    assign _3846 = _1692[15:15];
    assign _3852 = _3846 ^ _3851;
    assign _3845 = _1692[14:0];
    assign _3853 = { _3845,
                     _3852 };
    assign _127 = _3853;
    always @(posedge _423) begin
        if (_421)
            _1692 <= _1691;
        else
            _1692 <= _127;
    end
    assign _1873 = _1692[3:0];
    assign _1875 = _1873 == _2587;
    assign _1884 = _1875 | _1883;
    assign _1871 = _1834 == _2601;
    assign _1867 = _1834 == _2165;
    assign _1868 = _1867 & _1859;
    assign _1865 = _1770 == _1830;
    assign _1869 = _1865 | _1868;
    assign _1872 = _1769 ? _1871 : _1869;
    assign _1863 = _1821 == _2601;
    assign _1858 = { _2619,
                     f_adjage1 };
    assign _1859 = _1767 < _1858;
    assign _1853 = _1821 == _2165;
    assign _1860 = _1853 & _1859;
    assign _1851 = _1770 == _1818;
    assign _1861 = _1851 | _1860;
    assign _1864 = _1769 ? _1863 : _1861;
    assign _1850 = _1722[104:103];
    always @* begin
        case (_1850)
        0:
            _1885 <= vdd;
        1:
            _1885 <= _1864;
        2:
            _1885 <= _1872;
        default:
            _1885 <= _1884;
        endcase
    end
    assign _129 = host_role;
    assign _3854 = _2430 ? _129 : _1663;
    assign _130 = _3854;
    always @(posedge _423) begin
        if (_421)
            _1663 <= _3470;
        else
            _1663 <= _130;
    end
    assign _1665 = _1663 == _2649;
    assign _1849 = ~ _1665;
    assign _1886 = _1849 | _1885;
    assign _3858 = _995 ? _2337 : _3856;
    assign _3856 = _953 ? _2337 : _1011;
    assign _3859 = _938 ? _3858 : _3856;
    assign _3861 = _752 ? _2335 : _3859;
    assign _3863 = _750 ? _2335 : _3861;
    assign _131 = _3863;
    always @(posedge _423) begin
        if (_421)
            _1011 <= _2335;
        else
            _1011 <= _131;
    end
    assign _4361 = _3882[7:0];
    assign _4362 = _4361 == _4160;
    assign _4327 = _3882[7:0];
    assign _4328 = _4327 + _4160;
    assign _4329 = { _463,
                     _4328 };
    assign _4323 = 16'b1010000000000001;
    assign _4321 = _4315[15:1];
    assign _4322 = { _2335,
                     _4321 };
    assign _4324 = _4322 ^ _4323;
    assign _4318 = _4315[15:1];
    assign _4319 = { _2335,
                     _4318 };
    assign _4311 = _4305[15:1];
    assign _4312 = { _2335,
                     _4311 };
    assign _4314 = _4312 ^ _4323;
    assign _4308 = _4305[15:1];
    assign _4309 = { _2335,
                     _4308 };
    assign _4301 = _4295[15:1];
    assign _4302 = { _2335,
                     _4301 };
    assign _4304 = _4302 ^ _4323;
    assign _4298 = _4295[15:1];
    assign _4299 = { _2335,
                     _4298 };
    assign _4291 = _4285[15:1];
    assign _4292 = { _2335,
                     _4291 };
    assign _4294 = _4292 ^ _4323;
    assign _4288 = _4285[15:1];
    assign _4289 = { _2335,
                     _4288 };
    assign _4281 = _4275[15:1];
    assign _4282 = { _2335,
                     _4281 };
    assign _4284 = _4282 ^ _4323;
    assign _4278 = _4275[15:1];
    assign _4279 = { _2335,
                     _4278 };
    assign _4271 = _4265[15:1];
    assign _4272 = { _2335,
                     _4271 };
    assign _4274 = _4272 ^ _4323;
    assign _4268 = _4265[15:1];
    assign _4269 = { _2335,
                     _4268 };
    assign _4261 = _4255[15:1];
    assign _4262 = { _2335,
                     _4261 };
    assign _4264 = _4262 ^ _4323;
    assign _4258 = _4255[15:1];
    assign _4259 = { _2335,
                     _4258 };
    assign _4251 = _4245[15:1];
    assign _4252 = { _2335,
                     _4251 };
    assign _4254 = _4252 ^ _4323;
    assign _4248 = _4245[15:1];
    assign _4249 = { _2335,
                     _4248 };
    assign _4244 = { _463,
                     _4160 };
    assign _4245 = _3882 ^ _4244;
    assign _4246 = _4245[0:0];
    assign _4255 = _4246 ? _4254 : _4249;
    assign _4256 = _4255[0:0];
    assign _4265 = _4256 ? _4264 : _4259;
    assign _4266 = _4265[0:0];
    assign _4275 = _4266 ? _4274 : _4269;
    assign _4276 = _4275[0:0];
    assign _4285 = _4276 ? _4284 : _4279;
    assign _4286 = _4285[0:0];
    assign _4295 = _4286 ? _4294 : _4289;
    assign _4296 = _4295[0:0];
    assign _4305 = _4296 ? _4304 : _4299;
    assign _4306 = _4305[0:0];
    assign _4315 = _4306 ? _4314 : _4309;
    assign _4316 = _4315[0:0];
    assign _4325 = _4316 ? _4324 : _4319;
    assign _4239 = 8'b00000111;
    assign _4236 = _4231[6:0];
    assign _4238 = { _4236,
                     _2335 };
    assign _4240 = _4238 ^ _4239;
    assign _4233 = _4231[6:0];
    assign _4235 = { _4233,
                     _2335 };
    assign _4226 = _4221[6:0];
    assign _4228 = { _4226,
                     _2335 };
    assign _4230 = _4228 ^ _4239;
    assign _4223 = _4221[6:0];
    assign _4225 = { _4223,
                     _2335 };
    assign _4216 = _4211[6:0];
    assign _4218 = { _4216,
                     _2335 };
    assign _4220 = _4218 ^ _4239;
    assign _4213 = _4211[6:0];
    assign _4215 = { _4213,
                     _2335 };
    assign _4206 = _4201[6:0];
    assign _4208 = { _4206,
                     _2335 };
    assign _4210 = _4208 ^ _4239;
    assign _4203 = _4201[6:0];
    assign _4205 = { _4203,
                     _2335 };
    assign _4196 = _4191[6:0];
    assign _4198 = { _4196,
                     _2335 };
    assign _4200 = _4198 ^ _4239;
    assign _4193 = _4191[6:0];
    assign _4195 = { _4193,
                     _2335 };
    assign _4186 = _4181[6:0];
    assign _4188 = { _4186,
                     _2335 };
    assign _4190 = _4188 ^ _4239;
    assign _4183 = _4181[6:0];
    assign _4185 = { _4183,
                     _2335 };
    assign _4176 = _4171[6:0];
    assign _4178 = { _4176,
                     _2335 };
    assign _4180 = _4178 ^ _4239;
    assign _4173 = _4171[6:0];
    assign _4175 = { _4173,
                     _2335 };
    assign _4166 = _4161[6:0];
    assign _4168 = { _4166,
                     _2335 };
    assign _4170 = _4168 ^ _4239;
    assign _4163 = _4161[6:0];
    assign _4165 = { _4163,
                     _2335 };
    always @(posedge _423) begin
        if (_421)
            _4159 <= _463;
        else
            _4159 <= _4156;
    end
    assign _3885 = _137[2:2];
    assign _4160 = _3885 ? _4159 : f_eng_d;
    assign _3884 = _3882[7:0];
    assign _4161 = _3884 ^ _4160;
    assign _4162 = _4161[7:7];
    assign _4171 = _4162 ? _4170 : _4165;
    assign _4172 = _4171[7:7];
    assign _4181 = _4172 ? _4180 : _4175;
    assign _4182 = _4181[7:7];
    assign _4191 = _4182 ? _4190 : _4185;
    assign _4192 = _4191[7:7];
    assign _4201 = _4192 ? _4200 : _4195;
    assign _4202 = _4201[7:7];
    assign _4211 = _4202 ? _4210 : _4205;
    assign _4212 = _4211[7:7];
    assign _4221 = _4212 ? _4220 : _4215;
    assign _4222 = _4221[7:7];
    assign _4231 = _4222 ? _4230 : _4225;
    assign _4232 = _4231[7:7];
    assign _4241 = _4232 ? _4240 : _4235;
    assign _4242 = { _463,
                     _4241 };
    assign _3878 = _3864 == _2649;
    assign _3881 = _3878 ? _2601 : _2165;
    assign _4333 = _3864 == _3470;
    assign _4335 = _4333 ? _2165 : _3881;
    assign _4331 = _3873 ? _4330 : _448;
    assign _4336 = _3867 ? _4335 : _4331;
    assign _132 = _4336;
    always @(posedge _423) begin
        if (_421)
            _448 <= _2165;
        else
            _448 <= _132;
    end
    assign _4352 = _3873 ? _2335 : _3876;
    assign _4348 = f_w_rx_pin[2:2];
    assign _4346 = f_w_rx_op == _3470;
    assign _4347 = _2182 & _4346;
    assign _4349 = _4347 & _4348;
    assign _4344 = _4343 | _293;
    assign _4350 = _4344 | _4349;
    assign _4354 = _4350 ? _2337 : _4352;
    assign _4356 = _3867 ? _2335 : _4354;
    assign _133 = _4356;
    always @(posedge _423) begin
        if (_421)
            _3876 <= _2335;
        else
            _3876 <= _133;
    end
    assign _3882 = _3876 ? _3881 : _448;
    always @* begin
        case (_3864)
        0:
            _4330 <= _3882;
        1:
            _4330 <= _4242;
        2:
            _4330 <= _4325;
        default:
            _4330 <= _4329;
        endcase
    end
    assign _4360 = _4330 == _2165;
    assign _4358 = _3864 == _2564;
    assign _4363 = _4358 ? _4362 : _4360;
    assign _3869 = f_act_en & _2298;
    always @(posedge _423) begin
        if (_421)
            _3872 <= _2335;
        else
            _3872 <= _3869;
    end
    assign _3868 = _137[2:2];
    assign _3873 = _3868 ? _3872 : f_eng_push;
    assign _4364 = _3873 ? _4363 : _1656;
    assign _3864 = _137[1:0];
    assign _3866 = _3864 == _3470;
    assign _3867 = _2430 | _3866;
    assign _4366 = _3867 ? _2335 : _4364;
    assign _134 = _4366;
    always @(posedge _423) begin
        if (_421)
            _1656 <= _2335;
        else
            _1656 <= _134;
    end
    assign _4373 = _4372 ^ _141;
    assign _4374 = _4373 & _139;
    assign _4376 = _4374 == _2165;
    assign _4367 = ~ _315;
    assign _4377 = _4367 & _4376;
    assign _4379 = _4377 ? _2337 : _1008;
    assign _4380 = _1140 ? _4379 : _1008;
    assign _4381 = _995 ? _1008 : _4380;
    assign _4382 = _938 ? _4381 : _1008;
    assign _4384 = _752 ? _2335 : _4382;
    assign _4386 = _750 ? _2335 : _4384;
    assign _135 = _4386;
    always @(posedge _423) begin
        if (_421)
            _1008 <= _2335;
        else
            _1008 <= _135;
    end
    assign _137 = host_crc_cfg;
    assign _1650 = _137[1:0];
    assign _1652 = _1650 == _3470;
    assign _1653 = ~ _1652;
    assign _1657 = _1653 ? _1656 : _1008;
    assign _139 = host_lane1_sync_mask;
    assign _141 = host_lane1_sync;
    assign _4424 = g_crc[31:16];
    assign _4425 = _4424 ^ _141;
    assign _4426 = _4425 & _139;
    assign _4428 = _4426 == _2165;
    assign _4399 = _986 == _4398;
    assign _4400 = ~ _4399;
    assign _4402 = _4393 ? _4401 : g_crc_bad;
    assign _4403 = _1140 ? _4402 : g_crc_bad;
    assign _4404 = _995 ? g_crc_bad : _4403;
    assign _4405 = _938 ? _4404 : g_crc_bad;
    assign _4407 = _752 ? _2335 : _4405;
    assign _142 = _4407;
    always @(posedge _423) begin
        if (_421)
            g_crc_bad <= _2335;
        else
            g_crc_bad <= _142;
    end
    assign _4401 = g_crc_bad | _4400;
    assign _4418 = ~ _4401;
    assign _4416 = 6'b000001;
    assign _4417 = g_left == _4416;
    assign _4419 = _4417 ? _4418 : _1005;
    assign _4420 = _4393 ? _4419 : _1005;
    assign _4421 = _1140 ? _4420 : _1005;
    assign _4422 = _995 ? _1005 : _4421;
    assign _4423 = _938 ? _4422 : _1005;
    assign _4411 = ~ _750;
    assign _4409 = ~ _752;
    assign _4408 = g_rx_push & _315;
    assign _4410 = _4408 & _4409;
    assign _4412 = _4410 & _4411;
    assign _143 = _4412;
    always @(posedge _423) begin
        if (_421)
            g_resid_chk <= _2335;
        else
            g_resid_chk <= _143;
    end
    assign _4429 = g_resid_chk ? _4428 : _4423;
    assign _4431 = _752 ? _2335 : _4429;
    assign _4433 = _750 ? _2335 : _4431;
    assign _144 = _4433;
    always @(posedge _423) begin
        if (_421)
            _1005 <= _2335;
        else
            _1005 <= _144;
    end
    assign _4437 = _740 ? _2337 : _4435;
    assign _4435 = _698 ? _2337 : _1021;
    assign _4438 = _683 ? _4437 : _4435;
    assign _4440 = _490 ? _2335 : _4438;
    assign _4442 = _488 ? _2335 : _4440;
    assign _145 = _4442;
    always @(posedge _423) begin
        if (_421)
            _1021 <= _2335;
        else
            _1021 <= _145;
    end
    assign _4449 = _4448 ^ _150;
    assign _4450 = _4449 & _148;
    assign _4452 = _4450 == _2165;
    assign _4443 = ~ _371;
    assign _4453 = _4443 & _4452;
    assign _4455 = _4453 ? _2337 : _1018;
    assign _4456 = _1024 ? _4455 : _1018;
    assign _4457 = _740 ? _1018 : _4456;
    assign _4458 = _683 ? _4457 : _1018;
    assign _4460 = _490 ? _2335 : _4458;
    assign _4462 = _488 ? _2335 : _4460;
    assign _146 = _4462;
    always @(posedge _423) begin
        if (_421)
            _1018 <= _2335;
        else
            _1018 <= _146;
    end
    assign _148 = host_lane0_sync_mask;
    assign _150 = host_lane0_sync;
    assign _4500 = g_crc_0[31:16];
    assign _4501 = _4500 ^ _150;
    assign _4502 = _4501 & _148;
    assign _4504 = _4502 == _2165;
    assign _4475 = _731 == _4474;
    assign _4476 = ~ _4475;
    assign _4478 = _4469 ? _4477 : g_crc_bad_0;
    assign _4479 = _1024 ? _4478 : g_crc_bad_0;
    assign _4480 = _740 ? g_crc_bad_0 : _4479;
    assign _4481 = _683 ? _4480 : g_crc_bad_0;
    assign _4483 = _490 ? _2335 : _4481;
    assign _151 = _4483;
    always @(posedge _423) begin
        if (_421)
            g_crc_bad_0 <= _2335;
        else
            g_crc_bad_0 <= _151;
    end
    assign _4477 = g_crc_bad_0 | _4476;
    assign _4494 = ~ _4477;
    assign _4493 = g_left_0 == _4416;
    assign _4495 = _4493 ? _4494 : _1015;
    assign _4496 = _4469 ? _4495 : _1015;
    assign _4497 = _1024 ? _4496 : _1015;
    assign _4498 = _740 ? _1015 : _4497;
    assign _4499 = _683 ? _4498 : _1015;
    assign _4487 = ~ _488;
    assign _4485 = ~ _490;
    assign _4484 = g_rx_push_0 & _371;
    assign _4486 = _4484 & _4485;
    assign _4488 = _4486 & _4487;
    assign _152 = _4488;
    always @(posedge _423) begin
        if (_421)
            g_resid_chk_0 <= _2335;
        else
            g_resid_chk_0 <= _152;
    end
    assign _4505 = g_resid_chk_0 ? _4504 : _4499;
    assign _4507 = _490 ? _2335 : _4505;
    assign _4509 = _488 ? _2335 : _4507;
    assign _153 = _4509;
    always @(posedge _423) begin
        if (_421)
            _1015 <= _2335;
        else
            _1015 <= _153;
    end
    assign _155 = host_match_addr;
    assign _1648 = _155[6:0];
    assign _1647 = f_rx_sr[7:1];
    assign _1649 = _1647 == _1648;
    assign _1645 = f_rx_sr[7:7];
    assign _1643 = f_rx_sr[6:6];
    assign _1641 = f_rx_sr[5:5];
    assign _1639 = f_rx_sr[4:4];
    assign _1637 = f_rx_sr[3:3];
    assign _1635 = f_rx_sr[2:2];
    assign _1633 = f_rx_sr[1:1];
    assign _1632 = f_rx_sr[0:0];
    assign _1634 = _1632 ^ _1633;
    assign _1636 = _1634 ^ _1635;
    assign _1638 = _1636 ^ _1637;
    assign _1640 = _1638 ^ _1639;
    assign _1642 = _1640 ^ _1641;
    assign _1644 = _1642 ^ _1643;
    assign f_flag6 = _1644 ^ _1645;
    assign _1106 = 6'b100000;
    assign _4564 = 6'b000000;
    assign _4547 = f_rx_used + _4416;
    assign _4545 = f_rx_used - _4416;
    assign _4548 = _3256 ? _4547 : _4545;
    assign _4541 = f_rx_rc - _4416;
    assign _4542 = _3270 ? _4541 : f_rx_rc;
    assign _4537 = ~ _293;
    assign _4531 = ~ f_eng_push;
    assign _4532 = _4343 & _4531;
    assign _4520 = _4343 & f_eng_push;
    assign _4519 = _4518 | _4343;
    assign _4521 = _2227 ? _4520 : _4519;
    assign _4514 = ~ _2227;
    assign _4515 = _4514 & _4343;
    assign _4522 = f_eng_wait ? _4521 : _4515;
    assign _4511 = ~ f_eng_push;
    assign _4510 = ~ f_eng_wait;
    assign _4512 = _4510 & _4511;
    assign _4513 = _293 | _4512;
    assign _4524 = _4513 ? _2335 : _4522;
    assign _156 = _4524;
    always @(posedge _423) begin
        if (_421)
            _4518 <= _2335;
        else
            _4518 <= _156;
    end
    assign _4533 = _4518 | _4532;
    assign _4530 = f_eng_wait & _2227;
    assign _4534 = _4530 & _4533;
    assign _4527 = ~ f_eng_push;
    assign _4528 = _4527 | _2227;
    assign _4339 = f_w_rx_pin[1:1];
    assign _4337 = ~ f_entry_now;
    assign _4338 = _2200 & _4337;
    assign _4340 = _4338 & _4339;
    always @(posedge _423) begin
        if (_421)
            _4343 <= _2335;
        else
            _4343 <= _4340;
    end
    assign _4525 = ~ f_eng_wait;
    assign _4526 = _4525 & _4343;
    assign _4529 = _4526 & _4528;
    assign _4535 = _4529 | _4534;
    assign _157 = _4535;
    assign _4538 = _157 & _4537;
    assign _4536 = ~ _291;
    assign _4539 = _4536 | _4538;
    assign _4550 = _4539 ? _4549 : _4542;
    always @(posedge _423) begin
        if (_421)
            _4553 <= _4564;
        else
            _4553 <= _4550;
    end
    assign f_rx_rc = _4553;
    assign _3252 = f_rx_rc == _4564;
    assign _3269 = ~ _3252;
    assign _160 = host_rx_pop;
    assign _3270 = _160 & _3269;
    assign _3255 = ~ _293;
    assign _3253 = ~ _1107;
    assign _4560 = ~ _4559;
    assign _4556 = f_eng_wait | f_eng_push;
    assign _4554 = _1139 | _1221;
    assign _4555 = _1105 | _4554;
    assign _4557 = _4555 | _4556;
    assign _4561 = _4557 & _4560;
    assign f_rx_push = _4561;
    assign _3254 = f_rx_push & _3253;
    assign _3256 = _3254 & _3255;
    assign _4543 = _3256 ^ _3270;
    assign _4549 = _4543 ? _4548 : f_rx_used;
    assign _4562 = _293 ? _4542 : _4549;
    always @(posedge _423) begin
        if (_421)
            _4565 <= _4564;
        else
            _4565 <= _4562;
    end
    assign f_rx_used = _4565;
    assign _1107 = f_rx_used == _1106;
    assign _1629 = f_rx_sr[0:0];
    assign _4636 = f_tx_sr[7:1];
    assign _4637 = { vdd,
                     _4636 };
    assign _4631 = f_tx_sr[7:4];
    assign _4630 = 4'b1111;
    assign _4632 = { _4630,
                     _4631 };
    assign _4628 = f_tx_sr[7:2];
    assign _4629 = { _2564,
                     _4628 };
    assign _4625 = f_tx_sr[7:1];
    assign _4626 = { vdd,
                     _4625 };
    assign _4623 = _2205[1:0];
    assign _4621 = _2194 == _3470;
    assign _4624 = _4621 ? _4623 : _3470;
    always @* begin
        case (_4624)
        0:
            _4634 <= _4626;
        1:
            _4634 <= _4629;
        2:
            _4634 <= _4632;
        default:
            _4634 <= _1128;
        endcase
    end
    assign _4616 = f_tx_sr[7:4];
    assign _4617 = { _4630,
                     _4616 };
    assign _4613 = f_tx_sr[7:2];
    assign _4614 = { _2564,
                     _4613 };
    assign _4610 = f_tx_sr[7:1];
    assign _4611 = { vdd,
                     _4610 };
    assign _4608 = _2204[1:0];
    assign _4606 = _2193 == _3470;
    assign _4609 = _4606 ? _4608 : _3470;
    always @* begin
        case (_4609)
        0:
            _4619 <= _4611;
        1:
            _4619 <= _4614;
        2:
            _4619 <= _4617;
        default:
            _4619 <= _1128;
        endcase
    end
    assign _4601 = f_tx_sr[7:4];
    assign _4602 = { _4630,
                     _4601 };
    assign _4598 = f_tx_sr[7:2];
    assign _4599 = { _2564,
                     _4598 };
    assign _4595 = f_tx_sr[7:1];
    assign _4596 = { vdd,
                     _4595 };
    assign _4593 = _2203[1:0];
    assign _4591 = _2192 == _3470;
    assign _4594 = _4591 ? _4593 : _3470;
    always @* begin
        case (_4594)
        0:
            _4604 <= _4596;
        1:
            _4604 <= _4599;
        2:
            _4604 <= _4602;
        default:
            _4604 <= _1128;
        endcase
    end
    assign _4586 = f_tx_sr[7:4];
    assign _4587 = { _4630,
                     _4586 };
    assign _4583 = f_tx_sr[7:2];
    assign _4584 = { _2564,
                     _4583 };
    assign _4580 = f_tx_sr[7:1];
    assign _4581 = { vdd,
                     _4580 };
    assign _4578 = _2202[1:0];
    assign _4576 = _2191 == _3470;
    assign _4579 = _4576 ? _4578 : _3470;
    always @* begin
        case (_4579)
        0:
            _4589 <= _4581;
        1:
            _4589 <= _4584;
        2:
            _4589 <= _4587;
        default:
            _4589 <= _1128;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _4635 <= _4589;
        1:
            _4635 <= _4604;
        2:
            _4635 <= _4619;
        default:
            _4635 <= _4634;
        endcase
    end
    assign _4638 = f_entry_now ? _4637 : _4635;
    assign _4573 = _4156[7:7];
    assign _4572 = _4156[6:6];
    assign _4571 = _4156[5:5];
    assign _4570 = _4156[4:4];
    assign _4569 = _4156[3:3];
    assign _4568 = _4156[2:2];
    assign _4567 = _4156[1:1];
    assign _4566 = _4156[0:0];
    assign _4574 = { _4566,
                     _4567,
                     _4568,
                     _4569,
                     _4570,
                     _4571,
                     _4572,
                     _4573 };
    assign _4156 = f_tx_empty ? _1128 : _4154;
    always @* begin
        case (f_a_tx_op)
        0:
            _4639 <= f_tx_sr;
        1:
            _4639 <= _4156;
        2:
            _4639 <= _4574;
        default:
            _4639 <= _4638;
        endcase
    end
    assign _4640 = f_act_en ? _4639 : f_tx_sr;
    assign _163 = _4640;
    always @(posedge _423) begin
        if (_421)
            f_tx_sr <= _463;
        else
            f_tx_sr <= _163;
    end
    assign _1625 = f_tx_sr[0:0];
    assign _165 = host_cnt_b;
    assign _4651 = _451 + _1132;
    assign _167 = host_cnt_a;
    assign _169 = host_cnt_updown;
    assign _4652 = _169 ? _4651 : _167;
    assign _4649 = _451 - _1132;
    assign _4646 = _1366[30:29];
    assign _4644 = _1734[99:98];
    assign _4643 = _1728[99:98];
    assign _4642 = _1722[99:98];
    assign _4641 = _1284[99:98];
    always @* begin
        case (f_winner)
        0:
            _4645 <= _4641;
        1:
            _4645 <= _4642;
        2:
            _4645 <= _4643;
        default:
            _4645 <= _4644;
        endcase
    end
    assign _4647 = f_entry_now ? _4646 : _4645;
    always @* begin
        case (_4647)
        0:
            _4653 <= _451;
        1:
            _4653 <= _4649;
        2:
            _4653 <= _4652;
        default:
            _4653 <= _165;
        endcase
    end
    assign _4654 = f_act_en ? _4653 : _451;
    assign _170 = _4654;
    always @(posedge _423) begin
        if (_421)
            _451 <= _463;
        else
            _451 <= _170;
    end
    assign _1621 = _451 == _463;
    assign f_tx_head_mark = _4153[8:8];
    assign _4661 = ~ f_tx_empty;
    assign _4663 = _4661 & f_tx_head_mark;
    assign _4658 = f_a_tx_op == _2649;
    assign _4656 = f_a_tx_op == _2648;
    assign _4659 = _4656 | _4658;
    assign _4660 = f_act_en & _4659;
    assign _4664 = _4660 ? _4663 : f_tx_last;
    assign _171 = _4664;
    always @(posedge _423) begin
        if (_421)
            f_tx_last <= _2335;
        else
            f_tx_last <= _171;
    end
    assign _1842 = _1722[62:62];
    assign _1841 = _1839 == _2587;
    assign _1843 = _1841 & _1842;
    assign _1844 = _1843 & f_tx_last;
    assign _1845 = ~ _1844;
    assign _1839 = _1722[61:58];
    always @* begin
        case (_1839)
        0:
            _1846 <= _1845;
        1:
            _1846 <= _1621;
        2:
            _1846 <= _1625;
        3:
            _1846 <= _1629;
        4:
            _1846 <= f_tx_empty;
        5:
            _1846 <= _1107;
        6:
            _1846 <= f_flag6;
        7:
            _1846 <= _1649;
        8:
            _1846 <= _528;
        9:
            _1846 <= _1015;
        10:
            _1846 <= _1018;
        11:
            _1846 <= _1021;
        12:
            _1846 <= _787;
        13:
            _1846 <= _1005;
        14:
            _1846 <= _1657;
        default:
            _1846 <= _1011;
        endcase
    end
    assign _1847 = _1846 ^ _1842;
    assign _1834 = _1722[57:42];
    assign _1836 = _1834 == _2601;
    assign _1825 = _1771[57:42];
    assign _1826 = { gnd,
                     _1825 };
    assign _1827 = _1826 + _1814;
    always @(posedge _423) begin
        if (_421)
            _1830 <= _2117;
        else
            _1830 <= _1827;
    end
    assign _1831 = _1830 < _1770;
    assign _1832 = ~ _1831;
    assign _1821 = _1722[41:26];
    assign _1823 = _1821 == _2165;
    assign _1814 = { _2062,
                     _1813 };
    assign _1772 = _1771[41:26];
    assign _1773 = { gnd,
                     _1772 };
    assign _1815 = _1773 + _1814;
    always @(posedge _423) begin
        if (_421)
            _1818 <= _2117;
        else
            _1818 <= _1815;
    end
    assign _1770 = { gnd,
                     _1767 };
    assign _1819 = _1770 < _1818;
    assign _1820 = ~ _1819;
    assign _1824 = _1820 | _1823;
    assign _1833 = _1824 & _1832;
    assign _4685 = { _2619,
                     _4684 };
    assign _4679 = _1322 + _6500;
    assign _4675 = _1322 == _2601;
    assign _4676 = ~ _4675;
    assign _4677 = f_tick & _4676;
    assign _4680 = _4677 ? _4679 : _1322;
    assign _4672 = f_a_rst[2:2];
    assign _4673 = f_act_en & _4672;
    assign _4686 = _4673 ? _4685 : _4680;
    assign _4688 = _2430 ? _2165 : _4686;
    assign _172 = _4688;
    always @(posedge _423) begin
        if (_421)
            _1322 <= _2165;
        else
            _1322 <= _172;
    end
    assign _2093 = _2063[0:0];
    assign _2095 = _2093 ? _1577 : _700;
    assign _2090 = _2063[1:1];
    assign _2092 = _2090 ? _1551 : _700;
    assign _2096 = _2092 < _2095;
    assign _2097 = _2096 ? _2095 : _2092;
    assign _2085 = _2063[2:2];
    assign _2087 = _2085 ? _1523 : _700;
    assign _2082 = _2063[3:3];
    assign _2084 = _2082 ? _1497 : _700;
    assign _2088 = _2084 < _2087;
    assign _2089 = _2088 ? _2087 : _2084;
    assign _2098 = _2089 < _2097;
    assign _2099 = _2098 ? _2097 : _2089;
    assign _2075 = _2063[4:4];
    assign _2077 = _2075 ? _1467 : _700;
    assign _2072 = _2063[5:5];
    assign _2074 = _2072 ? _1441 : _700;
    assign _2078 = _2074 < _2077;
    assign _2079 = _2078 ? _2077 : _2074;
    assign _2067 = _2063[6:6];
    assign _2069 = _2067 ? _1413 : _700;
    assign _2059 = _1343[511:400];
    assign _2063 = _2059[23:16];
    assign _2064 = _2063[7:7];
    assign _2066 = _2064 ? _1387 : _700;
    assign _2070 = _2066 < _2069;
    assign _2071 = _2070 ? _2069 : _2066;
    assign _2080 = _2071 < _2079;
    assign _2081 = _2080 ? _2079 : _2071;
    assign _2100 = _2081 < _2099;
    assign _2101 = _2100 ? _2099 : _2081;
    always @(posedge _423) begin
        if (_421)
            f_adjage3 <= _700;
        else
            f_adjage3 <= _2101;
    end
    assign _1949 = _1919[0:0];
    assign _1951 = _1949 ? _1577 : _700;
    assign _1946 = _1919[1:1];
    assign _1948 = _1946 ? _1551 : _700;
    assign _1952 = _1948 < _1951;
    assign _1953 = _1952 ? _1951 : _1948;
    assign _1941 = _1919[2:2];
    assign _1943 = _1941 ? _1523 : _700;
    assign _1938 = _1919[3:3];
    assign _1940 = _1938 ? _1497 : _700;
    assign _1944 = _1940 < _1943;
    assign _1945 = _1944 ? _1943 : _1940;
    assign _1954 = _1945 < _1953;
    assign _1955 = _1954 ? _1953 : _1945;
    assign _1931 = _1919[4:4];
    assign _1933 = _1931 ? _1467 : _700;
    assign _1928 = _1919[5:5];
    assign _1930 = _1928 ? _1441 : _700;
    assign _1934 = _1930 < _1933;
    assign _1935 = _1934 ? _1933 : _1930;
    assign _1923 = _1919[6:6];
    assign _1925 = _1923 ? _1413 : _700;
    assign _1915 = _1343[399:288];
    assign _1919 = _1915[23:16];
    assign _1920 = _1919[7:7];
    assign _1922 = _1920 ? _1387 : _700;
    assign _1926 = _1922 < _1925;
    assign _1927 = _1926 ? _1925 : _1922;
    assign _1936 = _1927 < _1935;
    assign _1937 = _1936 ? _1935 : _1927;
    assign _1956 = _1937 < _1955;
    assign _1957 = _1956 ? _1955 : _1937;
    always @(posedge _423) begin
        if (_421)
            f_adjage2 <= _700;
        else
            f_adjage2 <= _1957;
    end
    assign _1805 = _1775[0:0];
    assign _1807 = _1805 ? _1577 : _700;
    assign _1802 = _1775[1:1];
    assign _1804 = _1802 ? _1551 : _700;
    assign _1808 = _1804 < _1807;
    assign _1809 = _1808 ? _1807 : _1804;
    assign _1797 = _1775[2:2];
    assign _1799 = _1797 ? _1523 : _700;
    assign _1794 = _1775[3:3];
    assign _1796 = _1794 ? _1497 : _700;
    assign _1800 = _1796 < _1799;
    assign _1801 = _1800 ? _1799 : _1796;
    assign _1810 = _1801 < _1809;
    assign _1811 = _1810 ? _1809 : _1801;
    assign _1787 = _1775[4:4];
    assign _1789 = _1787 ? _1467 : _700;
    assign _1784 = _1775[5:5];
    assign _1786 = _1784 ? _1441 : _700;
    assign _1790 = _1786 < _1789;
    assign _1791 = _1790 ? _1789 : _1786;
    assign _1779 = _1775[6:6];
    assign _1781 = _1779 ? _1413 : _700;
    assign _1771 = _1343[287:176];
    assign _1775 = _1771[23:16];
    assign _1776 = _1775[7:7];
    assign _1778 = _1776 ? _1387 : _700;
    assign _1782 = _1778 < _1781;
    assign _1783 = _1782 ? _1781 : _1778;
    assign _1792 = _1783 < _1791;
    assign _1793 = _1792 ? _1791 : _1783;
    assign _1812 = _1793 < _1811;
    assign _1813 = _1812 ? _1811 : _1793;
    always @(posedge _423) begin
        if (_421)
            f_adjage1 <= _700;
        else
            f_adjage1 <= _1813;
    end
    assign _1575 = { _3470,
                     f_tick };
    assign _1572 = f_tage0 + _741;
    assign _4690 = _1260 == _2649;
    assign _4692 = _4690 ? _700 : f_tage0;
    assign _4689 = _1260 == _2648;
    assign _4693 = _4689 ? _1576 : _4692;
    assign _173 = _4693;
    always @(posedge _423) begin
        if (_421)
            f_tage0 <= _700;
        else
            f_tage0 <= _173;
    end
    assign _1567 = f_tage0 == _2397;
    assign _1568 = ~ _1567;
    assign _1562 = f_changed[0:0];
    assign _1569 = _1562 & _1568;
    assign _1570 = _1569 & f_tick;
    assign _1573 = _1570 ? _1572 : f_tage0;
    assign _1559 = f_changed[0:0];
    assign _1560 = ~ _1559;
    assign _1558 = f_chg_now[0:0];
    assign _1561 = _1558 & _1560;
    assign _1576 = _1561 ? _1575 : _1573;
    assign _1555 = f_changed_all[0:0];
    assign _1556 = f_in_fetch & _1555;
    assign _1577 = _1556 ? _1576 : _700;
    assign _1553 = _1348[0:0];
    assign _1578 = _1553 ? _1577 : _700;
    assign _1549 = { _3470,
                     f_tick };
    assign _1546 = f_tage1 + _741;
    assign _4695 = _1260 == _2649;
    assign _4697 = _4695 ? _700 : f_tage1;
    assign _4694 = _1260 == _2648;
    assign _4698 = _4694 ? _1550 : _4697;
    assign _174 = _4698;
    always @(posedge _423) begin
        if (_421)
            f_tage1 <= _700;
        else
            f_tage1 <= _174;
    end
    assign _1541 = f_tage1 == _2397;
    assign _1542 = ~ _1541;
    assign _1536 = f_changed[1:1];
    assign _1543 = _1536 & _1542;
    assign _1544 = _1543 & f_tick;
    assign _1547 = _1544 ? _1546 : f_tage1;
    assign _1533 = f_changed[1:1];
    assign _1534 = ~ _1533;
    assign _1532 = f_chg_now[1:1];
    assign _1535 = _1532 & _1534;
    assign _1550 = _1535 ? _1549 : _1547;
    assign _1529 = f_changed_all[1:1];
    assign _1530 = f_in_fetch & _1529;
    assign _1551 = _1530 ? _1550 : _700;
    assign _1527 = _1348[1:1];
    assign _1552 = _1527 ? _1551 : _700;
    assign _1579 = _1552 < _1578;
    assign _1580 = _1579 ? _1578 : _1552;
    assign _1521 = { _3470,
                     f_tick };
    assign _1518 = f_tage2 + _741;
    assign _4700 = _1260 == _2649;
    assign _4702 = _4700 ? _700 : f_tage2;
    assign _4699 = _1260 == _2648;
    assign _4703 = _4699 ? _1522 : _4702;
    assign _175 = _4703;
    always @(posedge _423) begin
        if (_421)
            f_tage2 <= _700;
        else
            f_tage2 <= _175;
    end
    assign _1513 = f_tage2 == _2397;
    assign _1514 = ~ _1513;
    assign _1508 = f_changed[2:2];
    assign _1515 = _1508 & _1514;
    assign _1516 = _1515 & f_tick;
    assign _1519 = _1516 ? _1518 : f_tage2;
    assign _1505 = f_changed[2:2];
    assign _1506 = ~ _1505;
    assign _1504 = f_chg_now[2:2];
    assign _1507 = _1504 & _1506;
    assign _1522 = _1507 ? _1521 : _1519;
    assign _1501 = f_changed_all[2:2];
    assign _1502 = f_in_fetch & _1501;
    assign _1523 = _1502 ? _1522 : _700;
    assign _1499 = _1348[2:2];
    assign _1524 = _1499 ? _1523 : _700;
    assign _1495 = { _3470,
                     f_tick };
    assign _1492 = f_tage3 + _741;
    assign _4705 = _1260 == _2649;
    assign _4707 = _4705 ? _700 : f_tage3;
    assign _4704 = _1260 == _2648;
    assign _4708 = _4704 ? _1496 : _4707;
    assign _176 = _4708;
    always @(posedge _423) begin
        if (_421)
            f_tage3 <= _700;
        else
            f_tage3 <= _176;
    end
    assign _1487 = f_tage3 == _2397;
    assign _1488 = ~ _1487;
    assign _1482 = f_changed[3:3];
    assign _1489 = _1482 & _1488;
    assign _1490 = _1489 & f_tick;
    assign _1493 = _1490 ? _1492 : f_tage3;
    assign _1479 = f_changed[3:3];
    assign _1480 = ~ _1479;
    assign _1478 = f_chg_now[3:3];
    assign _1481 = _1478 & _1480;
    assign _1496 = _1481 ? _1495 : _1493;
    assign _1475 = f_changed_all[3:3];
    assign _1476 = f_in_fetch & _1475;
    assign _1497 = _1476 ? _1496 : _700;
    assign _1473 = _1348[3:3];
    assign _1498 = _1473 ? _1497 : _700;
    assign _1525 = _1498 < _1524;
    assign _1526 = _1525 ? _1524 : _1498;
    assign _1581 = _1526 < _1580;
    assign _1582 = _1581 ? _1580 : _1526;
    assign _1465 = { _3470,
                     f_tick };
    assign _1462 = f_tage4 + _741;
    assign _4710 = _1260 == _2649;
    assign _4712 = _4710 ? _700 : f_tage4;
    assign _4709 = _1260 == _2648;
    assign _4713 = _4709 ? _1466 : _4712;
    assign _177 = _4713;
    always @(posedge _423) begin
        if (_421)
            f_tage4 <= _700;
        else
            f_tage4 <= _177;
    end
    assign _1457 = f_tage4 == _2397;
    assign _1458 = ~ _1457;
    assign _1452 = f_changed[4:4];
    assign _1459 = _1452 & _1458;
    assign _1460 = _1459 & f_tick;
    assign _1463 = _1460 ? _1462 : f_tage4;
    assign _1449 = f_changed[4:4];
    assign _1450 = ~ _1449;
    assign _1448 = f_chg_now[4:4];
    assign _1451 = _1448 & _1450;
    assign _1466 = _1451 ? _1465 : _1463;
    assign _1445 = f_changed_all[4:4];
    assign _1446 = f_in_fetch & _1445;
    assign _1467 = _1446 ? _1466 : _700;
    assign _1443 = _1348[4:4];
    assign _1468 = _1443 ? _1467 : _700;
    assign _1439 = { _3470,
                     f_tick };
    assign _1436 = f_tage5 + _741;
    assign _4715 = _1260 == _2649;
    assign _4717 = _4715 ? _700 : f_tage5;
    assign _4714 = _1260 == _2648;
    assign _4718 = _4714 ? _1440 : _4717;
    assign _178 = _4718;
    always @(posedge _423) begin
        if (_421)
            f_tage5 <= _700;
        else
            f_tage5 <= _178;
    end
    assign _1431 = f_tage5 == _2397;
    assign _1432 = ~ _1431;
    assign _1426 = f_changed[5:5];
    assign _1433 = _1426 & _1432;
    assign _1434 = _1433 & f_tick;
    assign _1437 = _1434 ? _1436 : f_tage5;
    assign _1423 = f_changed[5:5];
    assign _1424 = ~ _1423;
    assign _1422 = f_chg_now[5:5];
    assign _1425 = _1422 & _1424;
    assign _1440 = _1425 ? _1439 : _1437;
    assign _1419 = f_changed_all[5:5];
    assign _1420 = f_in_fetch & _1419;
    assign _1441 = _1420 ? _1440 : _700;
    assign _1417 = _1348[5:5];
    assign _1442 = _1417 ? _1441 : _700;
    assign _1469 = _1442 < _1468;
    assign _1470 = _1469 ? _1468 : _1442;
    assign _1411 = { _3470,
                     f_tick };
    assign _1408 = f_tage6 + _741;
    assign _4720 = _1260 == _2649;
    assign _4722 = _4720 ? _700 : f_tage6;
    assign _4719 = _1260 == _2648;
    assign _4723 = _4719 ? _1412 : _4722;
    assign _179 = _4723;
    always @(posedge _423) begin
        if (_421)
            f_tage6 <= _700;
        else
            f_tage6 <= _179;
    end
    assign _1403 = f_tage6 == _2397;
    assign _1404 = ~ _1403;
    assign _1398 = f_changed[6:6];
    assign _1405 = _1398 & _1404;
    assign _1406 = _1405 & f_tick;
    assign _1409 = _1406 ? _1408 : f_tage6;
    assign _1395 = f_changed[6:6];
    assign _1396 = ~ _1395;
    assign _1394 = f_chg_now[6:6];
    assign _1397 = _1394 & _1396;
    assign _1412 = _1397 ? _1411 : _1409;
    assign _1391 = f_changed_all[6:6];
    assign _1392 = f_in_fetch & _1391;
    assign _1413 = _1392 ? _1412 : _700;
    assign _1389 = _1348[6:6];
    assign _1414 = _1389 ? _1413 : _700;
    assign _1385 = { _3470,
                     f_tick };
    assign _1382 = f_tage7 + _741;
    assign _4725 = _1260 == _2649;
    assign _4727 = _4725 ? _700 : f_tage7;
    assign _4724 = _1260 == _2648;
    assign _4728 = _4724 ? _1386 : _4727;
    assign _180 = _4728;
    always @(posedge _423) begin
        if (_421)
            f_tage7 <= _700;
        else
            f_tage7 <= _180;
    end
    assign _1363 = f_tage7 == _2397;
    assign _1364 = ~ _1363;
    assign _1358 = f_changed[7:7];
    assign _1365 = _1358 & _1364;
    assign _1380 = _1365 & f_tick;
    assign _1383 = _1380 ? _1382 : f_tage7;
    assign _1355 = f_changed[7:7];
    assign _1356 = ~ _1355;
    assign _1354 = f_chg_now[7:7];
    assign _1357 = _1354 & _1356;
    assign _1386 = _1357 ? _1385 : _1383;
    assign _1351 = f_changed_all[7:7];
    assign _1352 = f_in_fetch & _1351;
    assign _1387 = _1352 ? _1386 : _700;
    assign _4731 = f_beat == _741;
    assign _4732 = _4731 ? _416 : _1282;
    assign _4729 = _1260 == _2648;
    assign _4733 = _4729 ? _4732 : _1282;
    assign _181 = _4733;
    always @(posedge _423) begin
        if (_421)
            _1282 <= _1272;
        else
            _1282 <= _181;
    end
    assign _1340 = f_beat == _741;
    assign _1341 = f_in_fetch & _1340;
    assign _1342 = _1341 ? _416 : _1282;
    assign _4736 = f_beat == _702;
    assign _4737 = _4736 ? _416 : _1279;
    assign _4734 = _1260 == _2648;
    assign _4738 = _4734 ? _4737 : _1279;
    assign _182 = _4738;
    always @(posedge _423) begin
        if (_421)
            _1279 <= _1272;
        else
            _1279 <= _182;
    end
    assign _1336 = f_beat == _702;
    assign _1337 = f_in_fetch & _1336;
    assign _1338 = _1337 ? _416 : _1279;
    assign _4741 = f_beat == _2403;
    assign _4742 = _4741 ? _416 : _1276;
    assign _4739 = _1260 == _2648;
    assign _4743 = _4739 ? _4742 : _1276;
    assign _183 = _4743;
    always @(posedge _423) begin
        if (_421)
            _1276 <= _1272;
        else
            _1276 <= _183;
    end
    assign _1332 = f_beat == _2403;
    assign _1333 = f_in_fetch & _1332;
    assign _1334 = _1333 ? _416 : _1276;
    assign _6465 = f_pkt_g0 | f_pkt_g1;
    assign _6466 = _6465 | f_pkt_gh;
    assign _6464 = f_fetch_rd | f_sweeping;
    assign _6467 = _6464 | _6466;
    assign _6459 = f_store_we | f_rmw_go;
    assign _185 = host_rec_wdata;
    assign _6455 = _416[7:0];
    assign _6452 = _5206[3:0];
    assign _6454 = _6452 == _2587;
    assign _6456 = _6454 ? _6380 : _6455;
    assign _6450 = _416[15:8];
    assign _6447 = _5206[3:0];
    assign _6449 = _6447 == _3189;
    assign _6451 = _6449 ? _6380 : _6450;
    assign _6445 = _416[23:16];
    assign _6443 = 4'b0010;
    assign _6442 = _5206[3:0];
    assign _6444 = _6442 == _6443;
    assign _6446 = _6444 ? _6380 : _6445;
    assign _6440 = _416[31:24];
    assign _6438 = 4'b0011;
    assign _6437 = _5206[3:0];
    assign _6439 = _6437 == _6438;
    assign _6441 = _6439 ? _6380 : _6440;
    assign _6435 = _416[39:32];
    assign _6433 = 4'b0100;
    assign _6432 = _5206[3:0];
    assign _6434 = _6432 == _6433;
    assign _6436 = _6434 ? _6380 : _6435;
    assign _6430 = _416[47:40];
    assign _6428 = 4'b0101;
    assign _6427 = _5206[3:0];
    assign _6429 = _6427 == _6428;
    assign _6431 = _6429 ? _6380 : _6430;
    assign _6425 = _416[55:48];
    assign _6423 = 4'b0110;
    assign _6422 = _5206[3:0];
    assign _6424 = _6422 == _6423;
    assign _6426 = _6424 ? _6380 : _6425;
    assign _6420 = _416[63:56];
    assign _6418 = 4'b0111;
    assign _6417 = _5206[3:0];
    assign _6419 = _6417 == _6418;
    assign _6421 = _6419 ? _6380 : _6420;
    assign _6415 = _416[71:64];
    assign _6412 = _5206[3:0];
    assign _6414 = _6412 == _2244;
    assign _6416 = _6414 ? _6380 : _6415;
    assign _6410 = _416[79:72];
    assign _6408 = 4'b1001;
    assign _6407 = _5206[3:0];
    assign _6409 = _6407 == _6408;
    assign _6411 = _6409 ? _6380 : _6410;
    assign _6405 = _416[87:80];
    assign _6403 = 4'b1010;
    assign _6402 = _5206[3:0];
    assign _6404 = _6402 == _6403;
    assign _6406 = _6404 ? _6380 : _6405;
    assign _6400 = _416[95:88];
    assign _6398 = 4'b1011;
    assign _6397 = _5206[3:0];
    assign _6399 = _6397 == _6398;
    assign _6401 = _6399 ? _6380 : _6400;
    assign _6395 = _416[103:96];
    assign _6393 = 4'b1100;
    assign _6392 = _5206[3:0];
    assign _6394 = _6392 == _6393;
    assign _6396 = _6394 ? _6380 : _6395;
    assign _6390 = _416[111:104];
    assign _6388 = 4'b1101;
    assign _6387 = _5206[3:0];
    assign _6389 = _6387 == _6388;
    assign _6391 = _6389 ? _6380 : _6390;
    assign _6385 = _416[119:112];
    assign _6383 = 4'b1110;
    assign _6382 = _5206[3:0];
    assign _6384 = _6382 == _6383;
    assign _6386 = _6384 ? _6380 : _6385;
    assign _187 = host_pkt_wdata;
    assign _4751 = _4747 ? _187 : _4750;
    assign _188 = _4751;
    always @(posedge _423) begin
        if (_421)
            _4750 <= _463;
        else
            _4750 <= _188;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4758 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _190 = _4758;
    always @(posedge _423) begin
        if (_421)
            f_pkt_wd1 <= _463;
        else
            f_pkt_wd1 <= _190;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4765 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _192 = _4765;
    always @(posedge _423) begin
        if (_421)
            f_pkt_wd0 <= _463;
        else
            f_pkt_wd0 <= _192;
    end
    always @* begin
        case (_2466)
        0:
            _6380 <= f_pkt_wd0;
        1:
            _6380 <= f_pkt_wd1;
        2:
            _6380 <= _4750;
        default:
            _6380 <= _4750;
        endcase
    end
    assign _6379 = _416[127:120];
    assign _6376 = _5206[3:0];
    assign _6378 = _6376 == _4630;
    assign _6381 = _6378 ? _6380 : _6379;
    assign _6457 = { _6381,
                     _6386,
                     _6391,
                     _6396,
                     _6401,
                     _6406,
                     _6411,
                     _6416,
                     _6421,
                     _6426,
                     _6431,
                     _6436,
                     _6441,
                     _6446,
                     _6451,
                     _6456 };
    assign _6458 = f_store_we ? _185 : _6457;
    always @(posedge _423) begin
        if (_6459)
            _6460[_6375] <= _6458;
    end
    assign _6373 = f_beat[1:0];
    assign _194 = host_start_loc;
    assign _4778 = _1734[110:105];
    assign _4777 = _1728[110:105];
    assign _4776 = _1722[110:105];
    assign _4775 = _1284[110:105];
    always @* begin
        case (f_winner)
        0:
            _4779 <= _4775;
        1:
            _4779 <= _4776;
        2:
            _4779 <= _4777;
        default:
            _4779 <= _4778;
        endcase
    end
    assign _4780 = _4779 == _2266;
    assign _4781 = ~ _4780;
    assign _4782 = _4781 ? _4779 : _2266;
    assign _196 = host_recover_loc;
    assign _4769 = _2430 ? _196 : _4768;
    assign _197 = _4769;
    always @(posedge _423) begin
        if (_421)
            _4768 <= _4564;
        else
            _4768 <= _197;
    end
    assign f_policy = _1366[59:58];
    assign _4772 = f_policy == _2649;
    assign _4773 = _4772 ? _4768 : _2266;
    assign _4774 = f_viol_now ? _4773 : _2266;
    assign _4783 = _2182 ? _4782 : _4774;
    assign _4770 = _1260 == _2649;
    assign _4784 = _4770 ? _4783 : _2266;
    assign _4785 = _2430 ? _194 : _4784;
    assign _198 = _4785;
    always @(posedge _423) begin
        if (_421)
            _2266 <= _4564;
        else
            _2266 <= _198;
    end
    assign _6374 = { _2266,
                     _6373 };
    assign _4789 = f_sw_cnt + _3723;
    assign _4787 = _3710 ? _2619 : f_sw_cnt;
    assign _4790 = f_sweeping ? _4789 : _4787;
    assign _199 = _4790;
    always @(posedge _423) begin
        if (_421)
            f_sw_cnt <= _2619;
        else
            f_sw_cnt <= _199;
    end
    assign _6371 = f_sw_cnt[11:4];
    assign _201 = host_rec_waddr;
    always @* begin
        case (_2466)
        0:
            _5206 <= f_pkt_wa0;
        1:
            _5206 <= f_pkt_wa1;
        2:
            _5206 <= _4803;
        default:
            _5206 <= _4803;
        endcase
    end
    assign _5203 = f_pkt_addr0[11:0];
    assign _4794 = f_pkt_addr0[11:0];
    assign _4795 = f_pkt_acc0 ? _4794 : f_pkt_wa0;
    assign _202 = _4795;
    always @(posedge _423) begin
        if (_421)
            f_pkt_wa0 <= _2664;
        else
            f_pkt_wa0 <= _202;
    end
    assign _5204 = f_pkt_tx_req0 ? _5203 : f_pkt_wa0;
    assign _5200 = f_pkt_addr1[11:0];
    assign _4799 = f_pkt_addr1[11:0];
    assign _4800 = f_pkt_acc1 ? _4799 : f_pkt_wa1;
    assign _203 = _4800;
    always @(posedge _423) begin
        if (_421)
            f_pkt_wa1 <= _2664;
        else
            f_pkt_wa1 <= _203;
    end
    assign _5201 = f_pkt_tx_req1 ? _5200 : f_pkt_wa1;
    assign _4804 = _4747 ? _206 : _4803;
    assign _204 = _4804;
    always @(posedge _423) begin
        if (_421)
            _4803 <= _2664;
        else
            _4803 <= _204;
    end
    assign _5202 = f_pkt_g1 ? _5201 : _4803;
    assign _5205 = f_pkt_g0 ? _5204 : _5202;
    assign _2462 = ~ _2461;
    assign _4869 = _2466 == _2649;
    assign _4870 = f_rmw_go & _4869;
    assign _4866 = ~ _4807;
    assign _4867 = f_pkt_gh & _4866;
    assign _4871 = _4867 | _4870;
    assign _4873 = _4871 ? _2335 : _4860;
    assign _4746 = ~ f_sweeping;
    assign _206 = host_pkt_addr;
    assign _2387 = { gnd,
                     _206 };
    assign _2390 = _2387 < _2389;
    assign _2391 = _208 & _2390;
    assign _208 = host_pkt_we;
    assign _4808 = _4747 ? _208 : _4807;
    assign _209 = _4808;
    always @(posedge _423) begin
        if (_421)
            _4807 <= _2335;
        else
            _4807 <= _209;
    end
    assign _4862 = ~ _4807;
    assign _4863 = f_pkt_gh & _4862;
    assign _210 = _4863;
    always @(posedge _423) begin
        if (_421)
            _461 <= _2335;
        else
            _461 <= _210;
    end
    assign _4864 = _4860 | _461;
    assign _211 = _4864;
    assign _2392 = _211 | _2391;
    assign _2393 = _213 & _2392;
    assign _4744 = ~ _2393;
    assign _213 = host_pkt_req;
    assign _4745 = _213 & _4744;
    assign _4747 = _4745 & _4746;
    assign _4875 = _4747 ? _2337 : _4873;
    assign _4877 = f_spec_we ? _2335 : _4875;
    assign _214 = _4877;
    always @(posedge _423) begin
        if (_421)
            _4860 <= _2335;
        else
            _4860 <= _214;
    end
    assign _4855 = f_pkt_tx_req1 | _4854;
    assign _4856 = ~ _4855;
    assign _4832 = f_pkt_tx_req0 | _4831;
    assign _4833 = ~ _4832;
    assign _4834 = _4811 & _4833;
    assign _4857 = _4834 & _4856;
    assign f_pkt_gh = _4857 & _4860;
    assign _6365 = f_pkt_gh & _4807;
    assign _6363 = f_pkt_g1 & _4854;
    assign _4827 = ~ _4826;
    assign _4822 = ~ _4821;
    assign _6344 = ~ _403;
    assign _6345 = _408 & _6344;
    assign _6346 = _6345 | _1062;
    assign _6349 = _6346 ? _2648 : _2649;
    assign _6337 = ~ _1084;
    assign _6338 = _1076 & _6337;
    assign _6339 = _528 | _6338;
    assign _6340 = _6339 | _6329;
    assign _6342 = _6340 ? _2649 : _6336;
    assign _6323 = g_run_0 + _741;
    assign _6320 = g_run_0 + _741;
    assign _6316 = vdd == g_last_0;
    assign _6314 = g_run_0 == _700;
    assign _6315 = ~ _6314;
    assign _6317 = _6315 & _6316;
    assign _6321 = _6317 ? _6320 : _741;
    assign _6312 = _385 == _2649;
    assign _6324 = _6312 ? _6323 : _6321;
    assign _6325 = _6324 == _224;
    assign _6306 = g_run_0 + _741;
    assign _6302 = gnd == g_last_0;
    assign _6300 = g_run_0 == _700;
    assign _6301 = ~ _6300;
    assign _6303 = _6301 & _6302;
    assign _6307 = _6303 ? _6306 : _741;
    assign _6298 = _385 == _2649;
    assign _6309 = _6298 ? _700 : _6307;
    assign _6310 = _6309 == _224;
    assign _6326 = _731 ? _6325 : _6310;
    assign _6327 = _708 & _6326;
    assign _6328 = ~ _6327;
    assign _6294 = g_left_0 == _4416;
    assign _6292 = g_left_0 == _4564;
    assign _6295 = _4469 ? _6294 : _6292;
    assign _6287 = g_cnt_0 + _6500;
    assign _6288 = _6287 == _1037;
    assign _6285 = g_cnt_0 == _1037;
    assign _6289 = _1039 ? _6288 : _6285;
    assign _6283 = ~ _740;
    assign _6284 = _683 & _6283;
    assign _6290 = _6284 & _6289;
    assign _6296 = _6290 & _6295;
    assign _6329 = _6296 & _6328;
    assign _6331 = _6329 ? _2564 : _6282;
    assign _6333 = _740 ? _3470 : _6331;
    assign _6279 = _1084 ? _6277 : _2564;
    assign _6273 = _520 & _518;
    assign _6275 = _6273 ? _2649 : g_mode_0;
    assign _6277 = _1064 ? _2649 : _6275;
    assign _6280 = _1076 ? _6279 : _6277;
    assign _4908 = _1084 ? _4907 : _4880;
    assign _4909 = _1076 ? _4908 : _4880;
    assign _215 = _4909;
    always @(posedge _423) begin
        if (_421)
            _4880 <= _2335;
        else
            _4880 <= _215;
    end
    assign _4921 = ~ _4907;
    assign _4919 = ~ f_lane0_out;
    assign _4920 = _4907 ? f_lane0_out : _4919;
    always @* begin
        case (_399)
        0:
            _4922 <= _4907;
        1:
            _4922 <= _4920;
        2:
            _4922 <= _4921;
        default:
            _4922 <= _4907;
        endcase
    end
    assign _4923 = _1084 ? _4922 : _2337;
    assign _4924 = _1076 ? _4923 : f_lane0_out;
    assign _4916 = ~ _1075;
    assign _4913 = _399 == _2649;
    assign _4910 = ~ _408;
    assign _4911 = _495 & _4910;
    assign _4914 = _4911 & _4913;
    assign _4915 = _4914 & _682;
    assign _4917 = _4915 & _4916;
    assign _4925 = _4917 ? _4880 : _4924;
    assign _4927 = _698 ? _2337 : _4925;
    assign _4929 = _1059 ? _2337 : _4927;
    assign _4931 = _490 ? _2337 : _4929;
    assign _4933 = _488 ? _2337 : _4931;
    assign _216 = _4933;
    always @(posedge _423) begin
        if (_421)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _216;
    end
    assign _696 = _511 == f_lane0_out;
    assign _697 = ~ _696;
    assign _690 = _399 == _2649;
    assign _691 = ~ _690;
    assign _687 = ~ _403;
    assign _218 = host_lane0_readback;
    assign _684 = ~ _408;
    assign _685 = _495 & _684;
    assign _686 = _685 & _218;
    assign _688 = _686 & _687;
    assign _692 = _688 & _691;
    assign _693 = _692 & _682;
    assign _698 = _693 & _697;
    assign _6282 = _698 ? _3470 : _6280;
    assign _660 = _654 == _2165;
    assign _657 = _575 == _654;
    assign _648 = _397[15:2];
    assign _649 = { _3470,
                    _648 };
    assign _645 = _397[15:1];
    assign _646 = { _2335,
                    _645 };
    assign _650 = _646 + _649;
    assign _642 = _397[15:1];
    assign _643 = { _2335,
                    _642 };
    assign _640 = _408 & _522;
    assign _651 = _640 ? _650 : _643;
    always @(posedge _423) begin
        if (_421)
            _654 <= _2165;
        else
            _654 <= _651;
    end
    assign _655 = g_ph_0 == _654;
    assign _639 = ~ _638;
    assign _656 = _639 & _655;
    assign _631 = ~ g_hoff_0;
    assign _608 = _605[17:0];
    assign _604 = 19'b0000000000000000000;
    assign _602 = _538 + _540;
    always @(posedge _423) begin
        if (_421)
            _605 <= _604;
        else
            _605 <= _602;
    end
    assign _606 = _605[18:18];
    assign _607 = ~ _606;
    assign _609 = { _607,
                    _608 };
    assign _600 = _592[17:0];
    assign _598 = _592[18:18];
    assign _599 = ~ _598;
    assign _601 = { _599,
                    _600 };
    assign _610 = _601 < _609;
    assign _595 = _592[17:0];
    assign _590 = ~ _569;
    assign _589 = ~ _588;
    assign _591 = _589 & _590;
    assign _585 = { gnd,
                    g_ph_0 };
    assign _578 = g_ph_0 == _2165;
    assign _579 = { _578,
                    _578 };
    assign _580 = { _579,
                    _579 };
    assign _581 = { _580,
                    _580 };
    assign _582 = { _581,
                    _581 };
    assign _583 = { _582,
                    _578 };
    assign _576 = { gnd,
                    _575 };
    assign _584 = _576 | _583;
    assign _568 = ~ _567;
    assign _6269 = ~ g_hoff_0;
    assign _6266 = _520 & _518;
    assign _6267 = _6266 & _522;
    assign _6268 = _6267 ? _567 : g_hoff_0;
    assign _634 = _618 < g_ph_0;
    assign _635 = ~ _634;
    assign _575 = g_ph_0 - _6500;
    assign _6252 = g_ph_0 + _6500;
    assign _6253 = _638 ? _6252 : g_ph_0;
    assign _6254 = _632 ? _575 : _6253;
    assign _6256 = _525 ? _2165 : _6254;
    assign _6258 = _6256 + _6500;
    assign _4965 = _4961 == _2117;
    assign _4957 = { gnd,
                     _397 };
    always @(posedge _423) begin
        if (_421)
            _4960 <= _2117;
        else
            _4960 <= _4957;
    end
    assign _4952 = 17'b00000000000000001;
    assign _4951 = { gnd,
                     _397 };
    assign _4953 = _4951 - _4952;
    always @(posedge _423) begin
        if (_421)
            _4956 <= _2117;
        else
            _4956 <= _4953;
    end
    assign _220 = host_lane0_div_frac;
    assign _4969 = { gnd,
                     _220 };
    assign _4971 = _4970[7:0];
    assign _4972 = _4967 ? _4971 : _4942;
    assign _4973 = _4939 ? _4972 : _4942;
    assign _4975 = _490 ? _463 : _4973;
    assign _221 = _4975;
    always @(posedge _423) begin
        if (_421)
            _4942 <= _463;
        else
            _4942 <= _221;
    end
    assign _4968 = { gnd,
                     _4942 };
    assign _4970 = _4968 + _4969;
    assign _4976 = _4970[8:8];
    assign _4977 = _4967 ? _4976 : g_extra;
    assign _4978 = _4939 ? _4977 : g_extra;
    assign _4980 = _490 ? _2335 : _4978;
    assign _222 = _4980;
    always @(posedge _423) begin
        if (_421)
            g_extra <= _2335;
        else
            g_extra <= _222;
    end
    assign _4961 = g_extra ? _4960 : _4956;
    assign _4947 = { gnd,
                     g_ph_0 };
    assign _4962 = _4947 == _4961;
    assign _4945 = ~ _638;
    assign _4944 = ~ _632;
    assign _4946 = _4944 & _4945;
    assign _4963 = _4946 & _4962;
    assign _4966 = _525 ? _4965 : _4963;
    assign _4943 = ~ _403;
    assign _4967 = _4943 & _4966;
    assign _6260 = _4967 ? _2165 : _6258;
    assign _4938 = ~ _403;
    assign _6249 = ~ _2505;
    assign _6242 = _4826 ? _2337 : _4821;
    assign _2310 = ~ _2309;
    assign _2303 = g_bitpos_0 == _700;
    assign _224 = host_lane0_stuff_len;
    assign _6231 = g_run_0 + _741;
    assign _6232 = _731 ? _6231 : _700;
    assign _6227 = g_run_0 + _741;
    assign _6223 = _731 == g_last_0;
    assign _6221 = g_run_0 == _700;
    assign _6222 = ~ _6221;
    assign _6224 = _6222 & _6223;
    assign _6228 = _6224 ? _6227 : _741;
    assign _6219 = _385 == _2649;
    assign _6233 = _6219 ? _6232 : _6228;
    assign _6234 = _740 ? _6217 : _6233;
    assign _6213 = g_run_0 + _741;
    assign _6214 = _4907 ? _6213 : _700;
    assign _6209 = g_run_0 + _741;
    assign _6205 = _4907 == g_last_0;
    assign _6203 = g_run_0 == _700;
    assign _6204 = ~ _6203;
    assign _6206 = _6204 & _6205;
    assign _6210 = _6206 ? _6209 : _741;
    assign _6201 = _385 == _2649;
    assign _6215 = _6201 ? _6214 : _6210;
    assign _4996 = _4995 ? _4993 : g_lim;
    assign _4997 = g_len_cap ? _4996 : g_lim;
    assign _225 = _4997;
    always @(posedge _423) begin
        if (_421)
            g_lim <= _463;
        else
            g_lim <= _225;
    end
    assign _1036 = { _463,
                     g_lim };
    assign _227 = host_lane0_frame_bits;
    assign _4447 = g_sr[14:0];
    assign _4448 = { _4447,
                     _731 };
    assign _4998 = _1024 ? _4448 : g_sr;
    assign _4999 = _740 ? g_sr : _4998;
    assign _5000 = _683 ? _4999 : g_sr;
    assign _5002 = _490 ? _2165 : _5000;
    assign _228 = _5002;
    always @(posedge _423) begin
        if (_421)
            g_sr <= _2165;
        else
            g_sr <= _228;
    end
    assign _4988 = g_sr[3:0];
    assign _230 = host_lane0_len_max;
    assign _4989 = _230 < _4988;
    assign _4990 = _4989 ? _230 : _4988;
    assign _4992 = { _2335,
                     _4990,
                     _700 };
    assign _4986 = { _3470,
                     _362 };
    assign _4993 = _4986 + _4992;
    assign _4994 = { _463,
                     _4993 };
    assign _4995 = _4994 < _227;
    assign _5023 = _4995 ? _2337 : g_len_known;
    assign _5009 = g_cnt_0[5:0];
    assign _5010 = _5009 == _369;
    assign _5005 = g_cnt_0[15:6];
    assign _5007 = _5005 == _2616;
    assign _5003 = ~ _371;
    assign _232 = host_lane0_len_en;
    assign _5004 = _232 & _5003;
    assign _5008 = _5004 & _5007;
    assign _5011 = _5008 & _5010;
    assign _5013 = _5011 ? _2337 : g_len_cap;
    assign _5014 = _1039 ? _5013 : g_len_cap;
    assign _5015 = _1024 ? _5014 : g_len_cap;
    assign _5016 = _740 ? g_len_cap : _5015;
    assign _5017 = _683 ? _5016 : g_len_cap;
    assign _5019 = g_len_cap ? _2335 : _5017;
    assign _5021 = _490 ? _2335 : _5019;
    assign _233 = _5021;
    always @(posedge _423) begin
        if (_421)
            g_len_cap <= _2335;
        else
            g_len_cap <= _233;
    end
    assign _5024 = g_len_cap ? _5023 : g_len_known;
    assign _5026 = _490 ? _2335 : _5024;
    assign _234 = _5026;
    always @(posedge _423) begin
        if (_421)
            g_len_known <= _2335;
        else
            g_len_known <= _234;
    end
    assign _1037 = g_len_known ? _1036 : _227;
    assign _6193 = g_cnt_0 + _6500;
    assign _6194 = _1039 ? _6193 : _6191;
    assign _6195 = _1024 ? _6194 : _6191;
    assign _6168 = _740 ? _6167 : _731;
    assign _4904 = _4896[7:7];
    assign _4903 = _4896[6:6];
    assign _4902 = _4896[5:5];
    assign _4901 = _4896[4:4];
    assign _4900 = _4896[3:3];
    assign _4899 = _4896[2:2];
    assign _4898 = _4896[1:1];
    assign _4894 = _4886[7:7];
    assign _4893 = _4886[6:6];
    assign _4892 = _4886[5:5];
    assign _4891 = _4886[4:4];
    assign _4890 = _4886[3:3];
    assign _4889 = _4886[2:2];
    assign _4888 = _4886[1:1];
    assign _5037 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5039 = _5034 ? _2335 : _5037;
    assign _5041 = _5032 ? _2335 : _5039;
    assign _235 = _5041;
    always @(posedge _423) begin
        if (_421)
            _4826 <= _2335;
        else
            _4826 <= _235;
    end
    assign _5045 = _4826 ? _484 : _5044;
    assign _236 = _5045;
    always @(posedge _423) begin
        if (_421)
            _5044 <= _463;
        else
            _5044 <= _236;
    end
    assign _237 = _5044;
    assign _4881 = ~ _408;
    assign _4882 = _410 & _4881;
    assign _4883 = _4882 ? _237 : _4154;
    assign _238 = _4821;
    assign _2308 = ~ _238;
    assign _6069 = _357 + _4416;
    assign _6067 = _357 - _4416;
    assign _6070 = _3959 ? _6069 : _6067;
    assign _1109 = _357 == _1106;
    assign _3958 = ~ _1109;
    assign _3955 = ~ _355;
    assign _240 = host_tx_push;
    assign _3956 = _240 & _3955;
    assign _6063 = _5282 ? _1139 : _2335;
    assign _1219 = _337 & _351;
    assign _1220 = ~ _1219;
    assign _1213 = ~ g_rx_push;
    assign _1207 = g_bitpos + _741;
    assign _1202 = ~ _968;
    assign g_tx_bit = _1192 & _1200;
    assign _1203 = g_tx_bit & _1202;
    assign _1204 = _1203 & g_data_left;
    assign _1205 = _1164 | _1204;
    assign _1208 = _1205 ? _1207 : g_bitpos;
    assign _1210 = _1208 == _700;
    assign _1211 = ~ _1210;
    assign _1176 = _1175 & _351;
    assign _1212 = _1176 & _1211;
    assign _1214 = _1212 & _1213;
    always @(posedge _423) begin
        if (_421)
            _1217 <= _2335;
        else
            _1217 <= _1214;
    end
    assign _1169 = g_bitpos == _2397;
    assign _1160 = g_cnt[5:0];
    assign _1161 = _1160 < _256;
    assign _1162 = ~ _1161;
    assign _1156 = g_cnt[15:6];
    assign _1158 = _1156 == _2616;
    assign _1159 = ~ _1158;
    assign _1163 = _1159 | _1162;
    assign _6051 = ~ _347;
    assign _6052 = _351 & _6051;
    assign _6053 = _6052 | _1178;
    assign _6056 = _6053 ? _2648 : _2649;
    assign _6044 = ~ _1200;
    assign _6045 = _1192 & _6044;
    assign _6046 = _787 | _6045;
    assign _6047 = _6046 | _6036;
    assign _6049 = _6047 ? _2649 : _6043;
    assign _6030 = g_run + _741;
    assign _6027 = g_run + _741;
    assign _6023 = vdd == g_last;
    assign _6021 = g_run == _700;
    assign _6022 = ~ _6021;
    assign _6024 = _6022 & _6023;
    assign _6028 = _6024 ? _6027 : _741;
    assign _6019 = _329 == _2649;
    assign _6031 = _6019 ? _6030 : _6028;
    assign _6032 = _6031 == _248;
    assign _6013 = g_run + _741;
    assign _6009 = gnd == g_last;
    assign _6007 = g_run == _700;
    assign _6008 = ~ _6007;
    assign _6010 = _6008 & _6009;
    assign _6014 = _6010 ? _6013 : _741;
    assign _6005 = _329 == _2649;
    assign _6016 = _6005 ? _700 : _6014;
    assign _6017 = _6016 == _248;
    assign _6033 = _986 ? _6032 : _6017;
    assign _6034 = _963 & _6033;
    assign _6035 = ~ _6034;
    assign _6001 = g_left == _4416;
    assign _5999 = g_left == _4564;
    assign _6002 = _4393 ? _6001 : _5999;
    assign _5994 = g_cnt + _6500;
    assign _5995 = _5994 == _1153;
    assign _5992 = g_cnt == _1153;
    assign _5996 = _1155 ? _5995 : _5992;
    assign _5990 = ~ _995;
    assign _5991 = _938 & _5990;
    assign _5997 = _5991 & _5996;
    assign _6003 = _5997 & _6002;
    assign _6036 = _6003 & _6035;
    assign _6038 = _6036 ? _2564 : _5989;
    assign _6040 = _995 ? _3470 : _6038;
    assign _5986 = _1200 ? _5984 : _2564;
    assign _5980 = _779 & _777;
    assign _5982 = _5980 ? _2649 : g_mode;
    assign _5984 = _1180 ? _2649 : _5982;
    assign _5987 = _1192 ? _5986 : _5984;
    assign _5076 = _1200 ? _5075 : _5048;
    assign _5077 = _1192 ? _5076 : _5048;
    assign _241 = _5077;
    always @(posedge _423) begin
        if (_421)
            _5048 <= _2335;
        else
            _5048 <= _241;
    end
    assign _5089 = ~ _5075;
    assign _5087 = ~ f_lane1_out;
    assign _5088 = _5075 ? f_lane1_out : _5087;
    always @* begin
        case (_345)
        0:
            _5090 <= _5075;
        1:
            _5090 <= _5088;
        2:
            _5090 <= _5089;
        default:
            _5090 <= _5075;
        endcase
    end
    assign _5091 = _1200 ? _5090 : _2337;
    assign _5092 = _1192 ? _5091 : f_lane1_out;
    assign _5084 = ~ _1191;
    assign _5081 = _345 == _2649;
    assign _5078 = ~ _351;
    assign _5079 = _757 & _5078;
    assign _5082 = _5079 & _5081;
    assign _5083 = _5082 & _937;
    assign _5085 = _5083 & _5084;
    assign _5093 = _5085 ? _5048 : _5092;
    assign _5095 = _953 ? _2337 : _5093;
    assign _5097 = _1175 ? _2337 : _5095;
    assign _5099 = _752 ? _2337 : _5097;
    assign _5101 = _750 ? _2337 : _5099;
    assign _242 = _5101;
    always @(posedge _423) begin
        if (_421)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _242;
    end
    assign _951 = _770 == f_lane1_out;
    assign _952 = ~ _951;
    assign _915 = _909 == _2165;
    assign _912 = _830 == _909;
    assign _903 = _341[15:2];
    assign _904 = { _3470,
                    _903 };
    assign _900 = _341[15:1];
    assign _901 = { _2335,
                    _900 };
    assign _905 = _901 + _904;
    assign _897 = _341[15:1];
    assign _898 = { _2335,
                    _897 };
    assign _895 = _351 & _781;
    assign _906 = _895 ? _905 : _898;
    always @(posedge _423) begin
        if (_421)
            _909 <= _2165;
        else
            _909 <= _906;
    end
    assign _910 = g_ph == _909;
    assign _894 = ~ _893;
    assign _911 = _894 & _910;
    assign _886 = ~ g_hoff;
    assign _863 = _860[17:0];
    assign _857 = _797 + _799;
    always @(posedge _423) begin
        if (_421)
            _860 <= _604;
        else
            _860 <= _857;
    end
    assign _861 = _860[18:18];
    assign _862 = ~ _861;
    assign _864 = { _862,
                    _863 };
    assign _855 = _847[17:0];
    assign _853 = _847[18:18];
    assign _854 = ~ _853;
    assign _856 = { _854,
                    _855 };
    assign _865 = _856 < _864;
    assign _850 = _847[17:0];
    assign _845 = ~ _825;
    assign _844 = ~ _843;
    assign _846 = _844 & _845;
    assign _840 = { gnd,
                    g_ph };
    assign _833 = g_ph == _2165;
    assign _834 = { _833,
                    _833 };
    assign _835 = { _834,
                    _834 };
    assign _836 = { _835,
                    _835 };
    assign _837 = { _836,
                    _836 };
    assign _838 = { _837,
                    _833 };
    assign _831 = { gnd,
                    _830 };
    assign _839 = _831 | _838;
    assign _824 = ~ _823;
    assign _5976 = ~ g_hoff;
    assign _5973 = _779 & _777;
    assign _5974 = _5973 & _781;
    assign _5975 = _5974 ? _823 : g_hoff;
    assign _889 = _873 < g_ph;
    assign _890 = ~ _889;
    assign _830 = g_ph - _6500;
    assign _5959 = g_ph + _6500;
    assign _5960 = _893 ? _5959 : g_ph;
    assign _5961 = _887 ? _830 : _5960;
    assign _5963 = _784 ? _2165 : _5961;
    assign _5965 = _5963 + _6500;
    assign _5133 = _5129 == _2117;
    assign _5125 = { gnd,
                     _341 };
    always @(posedge _423) begin
        if (_421)
            _5128 <= _2117;
        else
            _5128 <= _5125;
    end
    assign _5119 = { gnd,
                     _341 };
    assign _5121 = _5119 - _4952;
    always @(posedge _423) begin
        if (_421)
            _5124 <= _2117;
        else
            _5124 <= _5121;
    end
    assign _244 = host_lane1_div_frac;
    assign _5137 = { gnd,
                     _244 };
    assign _5139 = _5138[7:0];
    assign _5140 = _5135 ? _5139 : _5110;
    assign _5141 = _5107 ? _5140 : _5110;
    assign _5143 = _752 ? _463 : _5141;
    assign _245 = _5143;
    always @(posedge _423) begin
        if (_421)
            _5110 <= _463;
        else
            _5110 <= _245;
    end
    assign _5136 = { gnd,
                     _5110 };
    assign _5138 = _5136 + _5137;
    assign _5144 = _5138[8:8];
    assign _5145 = _5135 ? _5144 : g_extra_0;
    assign _5146 = _5107 ? _5145 : g_extra_0;
    assign _5148 = _752 ? _2335 : _5146;
    assign _246 = _5148;
    always @(posedge _423) begin
        if (_421)
            g_extra_0 <= _2335;
        else
            g_extra_0 <= _246;
    end
    assign _5129 = g_extra_0 ? _5128 : _5124;
    assign _5115 = { gnd,
                     g_ph };
    assign _5130 = _5115 == _5129;
    assign _5113 = ~ _893;
    assign _5112 = ~ _887;
    assign _5114 = _5112 & _5113;
    assign _5131 = _5114 & _5130;
    assign _5134 = _784 ? _5133 : _5131;
    assign _5111 = ~ _347;
    assign _5135 = _5111 & _5134;
    assign _5967 = _5135 ? _2165 : _5965;
    assign _5106 = ~ _347;
    assign _5956 = ~ _2481;
    assign _5949 = _4849 ? _2337 : _4844;
    assign _2326 = ~ _2325;
    assign _2319 = g_bitpos == _700;
    assign _248 = host_lane1_stuff_len;
    assign _5938 = g_run + _741;
    assign _5939 = _986 ? _5938 : _700;
    assign _5934 = g_run + _741;
    assign _5930 = _986 == g_last;
    assign _5928 = g_run == _700;
    assign _5929 = ~ _5928;
    assign _5931 = _5929 & _5930;
    assign _5935 = _5931 ? _5934 : _741;
    assign _5926 = _329 == _2649;
    assign _5940 = _5926 ? _5939 : _5935;
    assign _5941 = _995 ? _5924 : _5940;
    assign _5920 = g_run + _741;
    assign _5921 = _5075 ? _5920 : _700;
    assign _5916 = g_run + _741;
    assign _5912 = _5075 == g_last;
    assign _5910 = g_run == _700;
    assign _5911 = ~ _5910;
    assign _5913 = _5911 & _5912;
    assign _5917 = _5913 ? _5916 : _741;
    assign _5908 = _329 == _2649;
    assign _5922 = _5908 ? _5921 : _5917;
    assign _5164 = _5163 ? _5161 : g_lim_0;
    assign _5165 = g_len_cap_0 ? _5164 : g_lim_0;
    assign _249 = _5165;
    always @(posedge _423) begin
        if (_421)
            g_lim_0 <= _463;
        else
            g_lim_0 <= _249;
    end
    assign _1152 = { _463,
                     g_lim_0 };
    assign _251 = host_lane1_frame_bits;
    assign _4371 = g_sr_0[14:0];
    assign _4372 = { _4371,
                     _986 };
    assign _5166 = _1140 ? _4372 : g_sr_0;
    assign _5167 = _995 ? g_sr_0 : _5166;
    assign _5168 = _938 ? _5167 : g_sr_0;
    assign _5170 = _752 ? _2165 : _5168;
    assign _252 = _5170;
    always @(posedge _423) begin
        if (_421)
            g_sr_0 <= _2165;
        else
            g_sr_0 <= _252;
    end
    assign _5156 = g_sr_0[3:0];
    assign _254 = host_lane1_len_max;
    assign _5157 = _254 < _5156;
    assign _5158 = _5157 ? _254 : _5156;
    assign _5160 = { _2335,
                     _5158,
                     _700 };
    assign _256 = host_lane1_skip;
    assign _5154 = { _3470,
                     _256 };
    assign _5161 = _5154 + _5160;
    assign _5162 = { _463,
                     _5161 };
    assign _5163 = _5162 < _251;
    assign _5191 = _5163 ? _2337 : g_len_known_0;
    assign _5177 = g_cnt[5:0];
    assign _5178 = _5177 == _313;
    assign _5173 = g_cnt[15:6];
    assign _5175 = _5173 == _2616;
    assign _5171 = ~ _315;
    assign _258 = host_lane1_len_en;
    assign _5172 = _258 & _5171;
    assign _5176 = _5172 & _5175;
    assign _5179 = _5176 & _5178;
    assign _5181 = _5179 ? _2337 : g_len_cap_0;
    assign _5182 = _1155 ? _5181 : g_len_cap_0;
    assign _5183 = _1140 ? _5182 : g_len_cap_0;
    assign _5184 = _995 ? g_len_cap_0 : _5183;
    assign _5185 = _938 ? _5184 : g_len_cap_0;
    assign _5187 = g_len_cap_0 ? _2335 : _5185;
    assign _5189 = _752 ? _2335 : _5187;
    assign _259 = _5189;
    always @(posedge _423) begin
        if (_421)
            g_len_cap_0 <= _2335;
        else
            g_len_cap_0 <= _259;
    end
    assign _5192 = g_len_cap_0 ? _5191 : g_len_known_0;
    assign _5194 = _752 ? _2335 : _5192;
    assign _260 = _5194;
    always @(posedge _423) begin
        if (_421)
            g_len_known_0 <= _2335;
        else
            g_len_known_0 <= _260;
    end
    assign _1153 = g_len_known_0 ? _1152 : _251;
    assign _5900 = g_cnt + _6500;
    assign _5901 = _1155 ? _5900 : _5898;
    assign _5902 = _1140 ? _5901 : _5898;
    assign _5875 = _995 ? _5874 : _986;
    assign _5072 = _5064[7:7];
    assign _5071 = _5064[6:6];
    assign _5070 = _5064[5:5];
    assign _5069 = _5064[4:4];
    assign _5068 = _5064[3:3];
    assign _5067 = _5064[2:2];
    assign _5066 = _5064[1:1];
    assign _5062 = _5054[7:7];
    assign _5061 = _5054[6:6];
    assign _5060 = _5054[5:5];
    assign _5059 = _5054[4:4];
    assign _5058 = _5054[3:3];
    assign _5057 = _5054[2:2];
    assign _5056 = _5054[1:1];
    assign _483 = _416[127:120];
    assign _482 = _416[119:112];
    assign _481 = _416[111:104];
    assign _480 = _416[103:96];
    assign _479 = _416[95:88];
    assign _478 = _416[87:80];
    assign _477 = _416[79:72];
    assign _476 = _416[71:64];
    assign _475 = _416[63:56];
    assign _474 = _416[55:48];
    assign _473 = _416[47:40];
    assign _472 = _416[39:32];
    assign _471 = _416[31:24];
    assign _470 = _416[23:16];
    assign _469 = _416[15:8];
    assign _468 = _416[7:0];
    assign _5208 = _5207[3:0];
    assign _261 = _5208;
    always @(posedge _423) begin
        if (_421)
            _467 <= _2587;
        else
            _467 <= _261;
    end
    always @* begin
        case (_467)
        0:
            _484 <= _468;
        1:
            _484 <= _469;
        2:
            _484 <= _470;
        3:
            _484 <= _471;
        4:
            _484 <= _472;
        5:
            _484 <= _473;
        6:
            _484 <= _474;
        7:
            _484 <= _475;
        8:
            _484 <= _476;
        9:
            _484 <= _477;
        10:
            _484 <= _478;
        11:
            _484 <= _479;
        12:
            _484 <= _480;
        13:
            _484 <= _481;
        14:
            _484 <= _482;
        default:
            _484 <= _483;
        endcase
    end
    assign _4853 = _337 & _351;
    assign _4854 = _4853 & f_pkt_wv1;
    assign _2479 = f_pkt_addr1 < _2389;
    assign _2480 = ~ _2479;
    assign _2474 = { gnd,
                     _454 };
    assign _263 = host_pkt1_start;
    assign _2473 = { gnd,
                     _263 };
    assign f_pkt_addr1 = _2473 + _2474;
    assign _2476 = f_pkt_addr1[12:12];
    assign _2477 = ~ _2476;
    assign _265 = host_pkt1_len;
    assign _5221 = 12'b000000000001;
    assign _5222 = _454 + _5221;
    assign _5219 = _454 + _5221;
    assign _5217 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5220 = _5217 ? _5219 : _454;
    assign _2468 = _2466 == _2648;
    assign f_pkt_wr1 = f_rmw_go & _2468;
    assign _5210 = f_pkt_wr1 ? _2335 : f_pkt_wv1;
    assign _5212 = f_pkt_acc1 ? _2337 : _5210;
    assign _5214 = f_spec_we ? _2335 : _5212;
    assign _266 = _5214;
    always @(posedge _423) begin
        if (_421)
            f_pkt_wv1 <= _2335;
        else
            f_pkt_wv1 <= _266;
    end
    assign _2450 = ~ f_pkt_wv1;
    assign _2470 = _2450 | f_pkt_wr1;
    assign _2445 = _337 & _351;
    assign f_pkt_push1 = _1218 & _2445;
    assign _2471 = f_pkt_push1 & _2470;
    assign f_pkt_acc1 = _2471 & _2481;
    assign _5223 = f_pkt_acc1 ? _5222 : _5220;
    assign _5225 = _5216 ? _2664 : _5223;
    assign _267 = _5225;
    always @(posedge _423) begin
        if (_421)
            _454 <= _2664;
        else
            _454 <= _267;
    end
    assign _2472 = _454 < _265;
    assign _2478 = _2472 & _2477;
    assign _2481 = _2478 & _2480;
    assign _4850 = ~ _4849;
    assign _4845 = ~ _4844;
    assign _2347 = _779 | _757;
    assign _5233 = _5216 ? _2337 : _4839;
    assign _5235 = _5231 ? _2335 : _5233;
    assign _268 = _5235;
    always @(posedge _423) begin
        if (_421)
            _4839 <= _2335;
        else
            _4839 <= _268;
    end
    assign _4835 = ~ _351;
    assign _4836 = _337 & _4835;
    assign _4840 = _4836 & _4839;
    assign _4841 = _4840 & _2347;
    assign _4846 = _4841 & _4845;
    assign _4851 = _4846 & _4850;
    assign f_pkt_tx_req1 = _4851 & _2481;
    assign _5198 = f_pkt_tx_req1 | _4854;
    assign _5259 = f_pkt_wr0 ? _2335 : f_pkt_wv0;
    assign _443 = 7'b1000000;
    assign _5239 = _443 < _270;
    assign _270 = host_spec_locs;
    assign _5237 = _270 == _2644;
    assign _5240 = _5237 | _5239;
    assign _5242 = _5240 ? _443 : _270;
    assign _5243 = f_spec_we ? _5242 : _445;
    assign _271 = _5243;
    always @(posedge _423) begin
        if (_421)
            _445 <= _443;
        else
            _445 <= _271;
    end
    assign _2389 = { _445,
                     _4564 };
    assign _2503 = f_pkt_addr0 < _2389;
    assign _2504 = ~ _2503;
    assign _2498 = { gnd,
                     _457 };
    assign _273 = host_pkt0_start;
    assign _2497 = { gnd,
                     _273 };
    assign f_pkt_addr0 = _2497 + _2498;
    assign _2500 = f_pkt_addr0[12:12];
    assign _2501 = ~ _2500;
    assign _275 = host_pkt0_len;
    assign _5249 = _457 + _5221;
    assign _5246 = _457 + _5221;
    assign _5244 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5247 = _5244 ? _5246 : _457;
    assign _5250 = f_pkt_acc0 ? _5249 : _5247;
    assign _5252 = _5034 ? _2664 : _5250;
    assign _276 = _5252;
    always @(posedge _423) begin
        if (_421)
            _457 <= _2664;
        else
            _457 <= _276;
    end
    assign _2496 = _457 < _275;
    assign _2502 = _2496 & _2501;
    assign _2505 = _2502 & _2504;
    assign _5255 = f_pkt_g1 ? _2648 : _2649;
    assign _5257 = f_pkt_g0 ? _3470 : _5255;
    assign _277 = _5257;
    always @(posedge _423) begin
        if (_421)
            _2466 <= _3470;
        else
            _2466 <= _277;
    end
    assign _2492 = _2466 == _3470;
    assign f_pkt_wr0 = f_rmw_go & _2492;
    assign _2490 = ~ f_pkt_wv0;
    assign _2494 = _2490 | f_pkt_wr0;
    assign _2485 = _410 & _408;
    assign f_pkt_push0 = _1102 & _2485;
    assign _2495 = f_pkt_push0 & _2494;
    assign f_pkt_acc0 = _2495 & _2505;
    assign _5261 = f_pkt_acc0 ? _2337 : _5259;
    assign _5263 = f_spec_we ? _2335 : _5261;
    assign _278 = _5263;
    always @(posedge _423) begin
        if (_421)
            f_pkt_wv0 <= _2335;
        else
            f_pkt_wv0 <= _278;
    end
    assign _4830 = _410 & _408;
    assign _4831 = _4830 & f_pkt_wv0;
    assign _5195 = f_pkt_tx_req0 | _4831;
    assign _5196 = ~ _5195;
    assign _5197 = _4811 & _5196;
    assign f_pkt_g1 = _5197 & _5198;
    assign _5264 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5266 = _5216 ? _2335 : _5264;
    assign _5268 = _5231 ? _2335 : _5266;
    assign _279 = _5268;
    always @(posedge _423) begin
        if (_421)
            _4849 <= _2335;
        else
            _4849 <= _279;
    end
    assign _5272 = _4849 ? _484 : _5271;
    assign _280 = _5272;
    always @(posedge _423) begin
        if (_421)
            _5271 <= _463;
        else
            _5271 <= _280;
    end
    assign _281 = _5271;
    assign _4150 = _3962 == _3462;
    assign _4151 = _3959 & _4150;
    assign _4148 = 9'b000000000;
    always @(posedge _423) begin
        if (_421)
            _4152 <= _4148;
        else
            if (_4151)
                _4152 <= _3952;
    end
    assign _4144 = _3962 == _3456;
    assign _4145 = _3959 & _4144;
    always @(posedge _423) begin
        if (_421)
            _4146 <= _4148;
        else
            if (_4145)
                _4146 <= _3952;
    end
    assign _4138 = _3962 == _3450;
    assign _4139 = _3959 & _4138;
    always @(posedge _423) begin
        if (_421)
            _4140 <= _4148;
        else
            if (_4139)
                _4140 <= _3952;
    end
    assign _4132 = _3962 == _3444;
    assign _4133 = _3959 & _4132;
    always @(posedge _423) begin
        if (_421)
            _4134 <= _4148;
        else
            if (_4133)
                _4134 <= _3952;
    end
    assign _4126 = _3962 == _3438;
    assign _4127 = _3959 & _4126;
    always @(posedge _423) begin
        if (_421)
            _4128 <= _4148;
        else
            if (_4127)
                _4128 <= _3952;
    end
    assign _4120 = _3962 == _3432;
    assign _4121 = _3959 & _4120;
    always @(posedge _423) begin
        if (_421)
            _4122 <= _4148;
        else
            if (_4121)
                _4122 <= _3952;
    end
    assign _4114 = _3962 == _3426;
    assign _4115 = _3959 & _4114;
    always @(posedge _423) begin
        if (_421)
            _4116 <= _4148;
        else
            if (_4115)
                _4116 <= _3952;
    end
    assign _4108 = _3962 == _3420;
    assign _4109 = _3959 & _4108;
    always @(posedge _423) begin
        if (_421)
            _4110 <= _4148;
        else
            if (_4109)
                _4110 <= _3952;
    end
    assign _4102 = _3962 == _3414;
    assign _4103 = _3959 & _4102;
    always @(posedge _423) begin
        if (_421)
            _4104 <= _4148;
        else
            if (_4103)
                _4104 <= _3952;
    end
    assign _4096 = _3962 == _3408;
    assign _4097 = _3959 & _4096;
    always @(posedge _423) begin
        if (_421)
            _4098 <= _4148;
        else
            if (_4097)
                _4098 <= _3952;
    end
    assign _4090 = _3962 == _3402;
    assign _4091 = _3959 & _4090;
    always @(posedge _423) begin
        if (_421)
            _4092 <= _4148;
        else
            if (_4091)
                _4092 <= _3952;
    end
    assign _4084 = _3962 == _3396;
    assign _4085 = _3959 & _4084;
    always @(posedge _423) begin
        if (_421)
            _4086 <= _4148;
        else
            if (_4085)
                _4086 <= _3952;
    end
    assign _4078 = _3962 == _3390;
    assign _4079 = _3959 & _4078;
    always @(posedge _423) begin
        if (_421)
            _4080 <= _4148;
        else
            if (_4079)
                _4080 <= _3952;
    end
    assign _4072 = _3962 == _3384;
    assign _4073 = _3959 & _4072;
    always @(posedge _423) begin
        if (_421)
            _4074 <= _4148;
        else
            if (_4073)
                _4074 <= _3952;
    end
    assign _4066 = _3962 == _3378;
    assign _4067 = _3959 & _4066;
    always @(posedge _423) begin
        if (_421)
            _4068 <= _4148;
        else
            if (_4067)
                _4068 <= _3952;
    end
    assign _4060 = _3962 == _3372;
    assign _4061 = _3959 & _4060;
    always @(posedge _423) begin
        if (_421)
            _4062 <= _4148;
        else
            if (_4061)
                _4062 <= _3952;
    end
    assign _4054 = _3962 == _3366;
    assign _4055 = _3959 & _4054;
    always @(posedge _423) begin
        if (_421)
            _4056 <= _4148;
        else
            if (_4055)
                _4056 <= _3952;
    end
    assign _4048 = _3962 == _3360;
    assign _4049 = _3959 & _4048;
    always @(posedge _423) begin
        if (_421)
            _4050 <= _4148;
        else
            if (_4049)
                _4050 <= _3952;
    end
    assign _4042 = _3962 == _3354;
    assign _4043 = _3959 & _4042;
    always @(posedge _423) begin
        if (_421)
            _4044 <= _4148;
        else
            if (_4043)
                _4044 <= _3952;
    end
    assign _4036 = _3962 == _3348;
    assign _4037 = _3959 & _4036;
    always @(posedge _423) begin
        if (_421)
            _4038 <= _4148;
        else
            if (_4037)
                _4038 <= _3952;
    end
    assign _4030 = _3962 == _3342;
    assign _4031 = _3959 & _4030;
    always @(posedge _423) begin
        if (_421)
            _4032 <= _4148;
        else
            if (_4031)
                _4032 <= _3952;
    end
    assign _4024 = _3962 == _3336;
    assign _4025 = _3959 & _4024;
    always @(posedge _423) begin
        if (_421)
            _4026 <= _4148;
        else
            if (_4025)
                _4026 <= _3952;
    end
    assign _4018 = _3962 == _3330;
    assign _4019 = _3959 & _4018;
    always @(posedge _423) begin
        if (_421)
            _4020 <= _4148;
        else
            if (_4019)
                _4020 <= _3952;
    end
    assign _4012 = _3962 == _3324;
    assign _4013 = _3959 & _4012;
    always @(posedge _423) begin
        if (_421)
            _4014 <= _4148;
        else
            if (_4013)
                _4014 <= _3952;
    end
    assign _4006 = _3962 == _3318;
    assign _4007 = _3959 & _4006;
    always @(posedge _423) begin
        if (_421)
            _4008 <= _4148;
        else
            if (_4007)
                _4008 <= _3952;
    end
    assign _4000 = _3962 == _3312;
    assign _4001 = _3959 & _4000;
    always @(posedge _423) begin
        if (_421)
            _4002 <= _4148;
        else
            if (_4001)
                _4002 <= _3952;
    end
    assign _3994 = _3962 == _3306;
    assign _3995 = _3959 & _3994;
    always @(posedge _423) begin
        if (_421)
            _3996 <= _4148;
        else
            if (_3995)
                _3996 <= _3952;
    end
    assign _3988 = _3962 == _3300;
    assign _3989 = _3959 & _3988;
    always @(posedge _423) begin
        if (_421)
            _3990 <= _4148;
        else
            if (_3989)
                _3990 <= _3952;
    end
    assign _3982 = _3962 == _3294;
    assign _3983 = _3959 & _3982;
    always @(posedge _423) begin
        if (_421)
            _3984 <= _4148;
        else
            if (_3983)
                _3984 <= _3952;
    end
    assign _3976 = _3962 == _3288;
    assign _3977 = _3959 & _3976;
    always @(posedge _423) begin
        if (_421)
            _3978 <= _4148;
        else
            if (_3977)
                _3978 <= _3952;
    end
    assign _3970 = _3962 == _2577;
    assign _3971 = _3959 & _3970;
    always @(posedge _423) begin
        if (_421)
            _3972 <= _4148;
        else
            if (_3971)
                _3972 <= _3952;
    end
    assign _5274 = _3962 + _2577;
    assign _5275 = _3959 ? _5274 : _3962;
    assign _282 = _5275;
    always @(posedge _423) begin
        if (_421)
            _3962 <= _2575;
        else
            _3962 <= _282;
    end
    assign _3964 = _3962 == _2575;
    assign _3965 = _3959 & _3964;
    assign _5282 = _1139 & _1221;
    assign _5283 = _5282 ? g_byte : _5280;
    assign _5281 = _5277 ? g_byte : _5280;
    assign _5284 = _1225 ? _5283 : _5281;
    assign _283 = _5284;
    always @(posedge _423) begin
        if (_421)
            _5280 <= _463;
        else
            _5280 <= _283;
    end
    assign _5772 = _1139 ? _5280 : g_byte;
    assign _5292 = _5291 ? f_eng_d : _5289;
    assign _5290 = _5286 ? f_eng_d : _5289;
    assign _5293 = _2227 ? _5292 : _5290;
    assign _5294 = _293 ? _5289 : _5293;
    assign _284 = _5294;
    always @(posedge _423) begin
        if (_421)
            _5289 <= _463;
        else
            _5289 <= _284;
    end
    assign _3938 = f_rx_sr[0:0];
    assign _3940 = { _3938,
                     _2644 };
    assign _3936 = f_rx_sr[7:7];
    assign _3937 = { _2644,
                     _3936 };
    assign _3941 = f_rx_msb ? _3940 : _3937;
    assign _3931 = f_rx_sr[1:0];
    assign _3933 = { _3931,
                     _4564 };
    assign _3929 = f_rx_sr[7:6];
    assign _3930 = { _4564,
                     _3929 };
    assign _3934 = f_rx_msb ? _3933 : _3930;
    assign _3924 = f_rx_sr[2:0];
    assign _3926 = { _3924,
                     _2575 };
    assign _3922 = f_rx_sr[7:5];
    assign _3923 = { _2575,
                     _3922 };
    assign _3927 = f_rx_msb ? _3926 : _3923;
    assign _3917 = f_rx_sr[3:0];
    assign _3919 = { _3917,
                     _2587 };
    assign _3915 = f_rx_sr[7:4];
    assign _3916 = { _2587,
                     _3915 };
    assign _3920 = f_rx_msb ? _3919 : _3916;
    assign _3910 = f_rx_sr[4:0];
    assign _3912 = { _3910,
                     _700 };
    assign _3908 = f_rx_sr[7:3];
    assign _3909 = { _700,
                     _3908 };
    assign _3913 = f_rx_msb ? _3912 : _3909;
    assign _3903 = f_rx_sr[5:0];
    assign _3905 = { _3903,
                     _3470 };
    assign _3901 = f_rx_sr[7:2];
    assign _3902 = { _3470,
                     _3901 };
    assign _3906 = f_rx_msb ? _3905 : _3902;
    assign _3896 = f_rx_sr[6:0];
    assign _3898 = { _3896,
                     _2335 };
    assign _3894 = f_rx_sr[7:1];
    assign _3895 = { _2335,
                     _3894 };
    assign _3899 = f_rx_msb ? _3898 : _3895;
    assign _5298 = f_a_rx_op == _2649;
    assign _5300 = _5298 ? _2337 : f_rx_msb;
    assign _5296 = f_a_rx_op == _2648;
    assign _5302 = _5296 ? _2335 : _5300;
    assign _5303 = f_act_en ? _5302 : f_rx_msb;
    assign _285 = _5303;
    always @(posedge _423) begin
        if (_421)
            f_rx_msb <= _2335;
        else
            f_rx_msb <= _285;
    end
    assign _3892 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _3887 = _2244 - f_rx_n;
    assign _3888 = _3887[2:0];
    always @* begin
        case (_3888)
        0:
            _3942 <= _3892;
        1:
            _3942 <= _3899;
        2:
            _3942 <= _3906;
        3:
            _3942 <= _3913;
        4:
            _3942 <= _3920;
        5:
            _3942 <= _3927;
        6:
            _3942 <= _3934;
        default:
            _3942 <= _3941;
        endcase
    end
    assign _5615 = _5608[3:0];
    assign _5614 = f_rx_sr[3:0];
    assign _5616 = { _5614,
                     _5615 };
    assign _5612 = _5608[1:0];
    assign _5611 = f_rx_sr[5:0];
    assign _5613 = { _5611,
                     _5612 };
    assign _5601 = _288[4:3];
    assign _5599 = _2205 == _5304;
    assign _5602 = _5599 ? _5601 : _3470;
    always @* begin
        case (_5602)
        0:
            _5607 <= _1132;
        1:
            _5607 <= _3605;
        2:
            _5607 <= _3606;
        default:
            _5607 <= _1128;
        endcase
    end
    assign _5596 = _5594[7:4];
    assign _5597 = { _2587,
                     _5596 };
    assign _5592 = _5590[7:2];
    assign _5593 = { _3470,
                     _5592 };
    assign _5588 = _1288[7:1];
    assign _5589 = { _2335,
                     _5588 };
    assign _5586 = _2205[0:0];
    assign _5590 = _5586 ? _5589 : _1288;
    assign _5585 = _2205[1:1];
    assign _5594 = _5585 ? _5593 : _5590;
    assign _5584 = _2205[2:2];
    assign _5598 = _5584 ? _5597 : _5594;
    assign _5608 = _5598 & _5607;
    assign _5609 = _5608[0:0];
    assign _5583 = f_rx_sr[6:0];
    assign _5610 = { _5583,
                     _5609 };
    assign _5581 = _288[4:3];
    assign _5579 = _2205 == _5304;
    assign _5582 = _5579 ? _5581 : _3470;
    always @* begin
        case (_5582)
        0:
            _5617 <= _5610;
        1:
            _5617 <= _5613;
        2:
            _5617 <= _5616;
        default:
            _5617 <= _5608;
        endcase
    end
    assign _5576 = _5569[3:0];
    assign _5575 = f_rx_sr[3:0];
    assign _5577 = { _5575,
                     _5576 };
    assign _5573 = _5569[1:0];
    assign _5572 = f_rx_sr[5:0];
    assign _5574 = { _5572,
                     _5573 };
    assign _5562 = _288[4:3];
    assign _5560 = _2204 == _5304;
    assign _5563 = _5560 ? _5562 : _3470;
    always @* begin
        case (_5563)
        0:
            _5568 <= _1132;
        1:
            _5568 <= _3605;
        2:
            _5568 <= _3606;
        default:
            _5568 <= _1128;
        endcase
    end
    assign _5557 = _5555[7:4];
    assign _5558 = { _2587,
                     _5557 };
    assign _5553 = _5551[7:2];
    assign _5554 = { _3470,
                     _5553 };
    assign _5549 = _1288[7:1];
    assign _5550 = { _2335,
                     _5549 };
    assign _5547 = _2204[0:0];
    assign _5551 = _5547 ? _5550 : _1288;
    assign _5546 = _2204[1:1];
    assign _5555 = _5546 ? _5554 : _5551;
    assign _5545 = _2204[2:2];
    assign _5559 = _5545 ? _5558 : _5555;
    assign _5569 = _5559 & _5568;
    assign _5570 = _5569[0:0];
    assign _5544 = f_rx_sr[6:0];
    assign _5571 = { _5544,
                     _5570 };
    assign _5542 = _288[4:3];
    assign _5540 = _2204 == _5304;
    assign _5543 = _5540 ? _5542 : _3470;
    always @* begin
        case (_5543)
        0:
            _5578 <= _5571;
        1:
            _5578 <= _5574;
        2:
            _5578 <= _5577;
        default:
            _5578 <= _5569;
        endcase
    end
    assign _5537 = _5530[3:0];
    assign _5536 = f_rx_sr[3:0];
    assign _5538 = { _5536,
                     _5537 };
    assign _5534 = _5530[1:0];
    assign _5533 = f_rx_sr[5:0];
    assign _5535 = { _5533,
                     _5534 };
    assign _5523 = _288[4:3];
    assign _5521 = _2203 == _5304;
    assign _5524 = _5521 ? _5523 : _3470;
    always @* begin
        case (_5524)
        0:
            _5529 <= _1132;
        1:
            _5529 <= _3605;
        2:
            _5529 <= _3606;
        default:
            _5529 <= _1128;
        endcase
    end
    assign _5518 = _5516[7:4];
    assign _5519 = { _2587,
                     _5518 };
    assign _5514 = _5512[7:2];
    assign _5515 = { _3470,
                     _5514 };
    assign _5510 = _1288[7:1];
    assign _5511 = { _2335,
                     _5510 };
    assign _5508 = _2203[0:0];
    assign _5512 = _5508 ? _5511 : _1288;
    assign _5507 = _2203[1:1];
    assign _5516 = _5507 ? _5515 : _5512;
    assign _5506 = _2203[2:2];
    assign _5520 = _5506 ? _5519 : _5516;
    assign _5530 = _5520 & _5529;
    assign _5531 = _5530[0:0];
    assign _5505 = f_rx_sr[6:0];
    assign _5532 = { _5505,
                     _5531 };
    assign _5503 = _288[4:3];
    assign _5501 = _2203 == _5304;
    assign _5504 = _5501 ? _5503 : _3470;
    always @* begin
        case (_5504)
        0:
            _5539 <= _5532;
        1:
            _5539 <= _5535;
        2:
            _5539 <= _5538;
        default:
            _5539 <= _5530;
        endcase
    end
    assign _5498 = _5491[3:0];
    assign _5497 = f_rx_sr[3:0];
    assign _5499 = { _5497,
                     _5498 };
    assign _5495 = _5491[1:0];
    assign _5494 = f_rx_sr[5:0];
    assign _5496 = { _5494,
                     _5495 };
    assign _5484 = _288[4:3];
    assign _5482 = _2202 == _5304;
    assign _5485 = _5482 ? _5484 : _3470;
    always @* begin
        case (_5485)
        0:
            _5490 <= _1132;
        1:
            _5490 <= _3605;
        2:
            _5490 <= _3606;
        default:
            _5490 <= _1128;
        endcase
    end
    assign _5479 = _5477[7:4];
    assign _5480 = { _2587,
                     _5479 };
    assign _5475 = _5473[7:2];
    assign _5476 = { _3470,
                     _5475 };
    assign _5471 = _1288[7:1];
    assign _5472 = { _2335,
                     _5471 };
    assign _5469 = _2202[0:0];
    assign _5473 = _5469 ? _5472 : _1288;
    assign _5468 = _2202[1:1];
    assign _5477 = _5468 ? _5476 : _5473;
    assign _5467 = _2202[2:2];
    assign _5481 = _5467 ? _5480 : _5477;
    assign _5491 = _5481 & _5490;
    assign _5492 = _5491[0:0];
    assign _5466 = f_rx_sr[6:0];
    assign _5493 = { _5466,
                     _5492 };
    assign _5464 = _288[4:3];
    assign _5462 = _2202 == _5304;
    assign _5465 = _5462 ? _5464 : _3470;
    always @* begin
        case (_5465)
        0:
            _5500 <= _5493;
        1:
            _5500 <= _5496;
        2:
            _5500 <= _5499;
        default:
            _5500 <= _5491;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _5618 <= _5500;
        1:
            _5618 <= _5539;
        2:
            _5618 <= _5578;
        default:
            _5618 <= _5617;
        endcase
    end
    assign _5458 = f_rx_sr[7:4];
    assign _5457 = _5450[3:0];
    assign _5459 = { _5457,
                     _5458 };
    assign _5455 = f_rx_sr[7:2];
    assign _5454 = _5450[1:0];
    assign _5456 = { _5454,
                     _5455 };
    assign _5452 = f_rx_sr[7:1];
    assign _5443 = _288[4:3];
    assign _5441 = _2205 == _5304;
    assign _5444 = _5441 ? _5443 : _3470;
    always @* begin
        case (_5444)
        0:
            _5449 <= _1132;
        1:
            _5449 <= _3605;
        2:
            _5449 <= _3606;
        default:
            _5449 <= _1128;
        endcase
    end
    assign _5438 = _5436[7:4];
    assign _5439 = { _2587,
                     _5438 };
    assign _5434 = _5432[7:2];
    assign _5435 = { _3470,
                     _5434 };
    assign _5430 = _1288[7:1];
    assign _5431 = { _2335,
                     _5430 };
    assign _5428 = _2205[0:0];
    assign _5432 = _5428 ? _5431 : _1288;
    assign _5427 = _2205[1:1];
    assign _5436 = _5427 ? _5435 : _5432;
    assign _5426 = _2205[2:2];
    assign _5440 = _5426 ? _5439 : _5436;
    assign _5450 = _5440 & _5449;
    assign _5451 = _5450[0:0];
    assign _5453 = { _5451,
                     _5452 };
    assign _5424 = _288[4:3];
    assign _5422 = _2205 == _5304;
    assign _5425 = _5422 ? _5424 : _3470;
    always @* begin
        case (_5425)
        0:
            _5460 <= _5453;
        1:
            _5460 <= _5456;
        2:
            _5460 <= _5459;
        default:
            _5460 <= _5450;
        endcase
    end
    assign _5419 = f_rx_sr[7:4];
    assign _5418 = _5411[3:0];
    assign _5420 = { _5418,
                     _5419 };
    assign _5416 = f_rx_sr[7:2];
    assign _5415 = _5411[1:0];
    assign _5417 = { _5415,
                     _5416 };
    assign _5413 = f_rx_sr[7:1];
    assign _5404 = _288[4:3];
    assign _5402 = _2204 == _5304;
    assign _5405 = _5402 ? _5404 : _3470;
    always @* begin
        case (_5405)
        0:
            _5410 <= _1132;
        1:
            _5410 <= _3605;
        2:
            _5410 <= _3606;
        default:
            _5410 <= _1128;
        endcase
    end
    assign _5399 = _5397[7:4];
    assign _5400 = { _2587,
                     _5399 };
    assign _5395 = _5393[7:2];
    assign _5396 = { _3470,
                     _5395 };
    assign _5391 = _1288[7:1];
    assign _5392 = { _2335,
                     _5391 };
    assign _5389 = _2204[0:0];
    assign _5393 = _5389 ? _5392 : _1288;
    assign _5388 = _2204[1:1];
    assign _5397 = _5388 ? _5396 : _5393;
    assign _5387 = _2204[2:2];
    assign _5401 = _5387 ? _5400 : _5397;
    assign _5411 = _5401 & _5410;
    assign _5412 = _5411[0:0];
    assign _5414 = { _5412,
                     _5413 };
    assign _5385 = _288[4:3];
    assign _5383 = _2204 == _5304;
    assign _5386 = _5383 ? _5385 : _3470;
    always @* begin
        case (_5386)
        0:
            _5421 <= _5414;
        1:
            _5421 <= _5417;
        2:
            _5421 <= _5420;
        default:
            _5421 <= _5411;
        endcase
    end
    assign _5380 = f_rx_sr[7:4];
    assign _5379 = _5372[3:0];
    assign _5381 = { _5379,
                     _5380 };
    assign _5377 = f_rx_sr[7:2];
    assign _5376 = _5372[1:0];
    assign _5378 = { _5376,
                     _5377 };
    assign _5374 = f_rx_sr[7:1];
    assign _5365 = _288[4:3];
    assign _5363 = _2203 == _5304;
    assign _5366 = _5363 ? _5365 : _3470;
    always @* begin
        case (_5366)
        0:
            _5371 <= _1132;
        1:
            _5371 <= _3605;
        2:
            _5371 <= _3606;
        default:
            _5371 <= _1128;
        endcase
    end
    assign _5360 = _5358[7:4];
    assign _5361 = { _2587,
                     _5360 };
    assign _5356 = _5354[7:2];
    assign _5357 = { _3470,
                     _5356 };
    assign _5352 = _1288[7:1];
    assign _5353 = { _2335,
                     _5352 };
    assign _5350 = _2203[0:0];
    assign _5354 = _5350 ? _5353 : _1288;
    assign _5349 = _2203[1:1];
    assign _5358 = _5349 ? _5357 : _5354;
    assign _5348 = _2203[2:2];
    assign _5362 = _5348 ? _5361 : _5358;
    assign _5372 = _5362 & _5371;
    assign _5373 = _5372[0:0];
    assign _5375 = { _5373,
                     _5374 };
    assign _5346 = _288[4:3];
    assign _5344 = _2203 == _5304;
    assign _5347 = _5344 ? _5346 : _3470;
    always @* begin
        case (_5347)
        0:
            _5382 <= _5375;
        1:
            _5382 <= _5378;
        2:
            _5382 <= _5381;
        default:
            _5382 <= _5372;
        endcase
    end
    assign _5341 = f_rx_sr[7:4];
    assign _5340 = _5333[3:0];
    assign _5342 = { _5340,
                     _5341 };
    assign _5338 = f_rx_sr[7:2];
    assign _5337 = _5333[1:0];
    assign _5339 = { _5337,
                     _5338 };
    assign _5335 = f_rx_sr[7:1];
    assign _5326 = _288[4:3];
    assign _5324 = _2202 == _5304;
    assign _5327 = _5324 ? _5326 : _3470;
    always @* begin
        case (_5327)
        0:
            _5332 <= _1132;
        1:
            _5332 <= _3605;
        2:
            _5332 <= _3606;
        default:
            _5332 <= _1128;
        endcase
    end
    assign _5321 = _5319[7:4];
    assign _5322 = { _2587,
                     _5321 };
    assign _5317 = _5315[7:2];
    assign _5318 = { _3470,
                     _5317 };
    assign _5313 = _1288[7:1];
    assign _5314 = { _2335,
                     _5313 };
    assign _5311 = _2202[0:0];
    assign _5315 = _5311 ? _5314 : _1288;
    assign _5310 = _2202[1:1];
    assign _5319 = _5310 ? _5318 : _5315;
    assign _5309 = _2202[2:2];
    assign _5323 = _5309 ? _5322 : _5319;
    assign _5333 = _5323 & _5332;
    assign _5334 = _5333[0:0];
    assign _5336 = { _5334,
                     _5335 };
    assign _5307 = _288[4:3];
    assign _5305 = _2202 == _5304;
    assign _5308 = _5305 ? _5307 : _3470;
    always @* begin
        case (_5308)
        0:
            _5343 <= _5336;
        1:
            _5343 <= _5339;
        2:
            _5343 <= _5342;
        default:
            _5343 <= _5333;
        endcase
    end
    always @* begin
        case (f_winner)
        0:
            _5461 <= _5343;
        1:
            _5461 <= _5382;
        2:
            _5461 <= _5421;
        default:
            _5461 <= _5460;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5619 <= f_rx_sr;
        1:
            _5619 <= _5461;
        2:
            _5619 <= _5618;
        default:
            _5619 <= f_rx_sr;
        endcase
    end
    assign _5620 = f_act_en ? _5619 : f_rx_sr;
    assign _286 = _5620;
    always @(posedge _423) begin
        if (_421)
            f_rx_sr <= _463;
        else
            f_rx_sr <= _286;
    end
    assign _3943 = f_partial ? _3942 : f_rx_sr;
    always @(posedge _423) begin
        if (_421)
            f_eng_d <= _463;
        else
            f_eng_d <= _3943;
    end
    assign _5291 = f_eng_wait & f_eng_push;
    assign _5767 = _5291 ? f_eng_wait : _2335;
    assign _5285 = ~ f_eng_wait;
    assign _5286 = _5285 & f_eng_push;
    assign _5765 = _5286 ? _2337 : f_eng_wait;
    assign _5754 = _5752[3:0];
    assign _5745 = _288[4:3];
    assign _5743 = _2205 == _5304;
    assign _5746 = _5743 ? _5745 : _3470;
    always @* begin
        case (_5746)
        0:
            _5751 <= _2577;
        1:
            _5751 <= _3288;
        2:
            _5751 <= _3300;
        default:
            _5751 <= _3324;
        endcase
    end
    assign _5742 = { gnd,
                     f_rx_n };
    assign _5752 = _5742 + _5751;
    assign _5753 = _3324 < _5752;
    assign _5756 = _5753 ? _2244 : _5754;
    assign _5738 = _5736[3:0];
    assign _5729 = _288[4:3];
    assign _5727 = _2204 == _5304;
    assign _5730 = _5727 ? _5729 : _3470;
    always @* begin
        case (_5730)
        0:
            _5735 <= _2577;
        1:
            _5735 <= _3288;
        2:
            _5735 <= _3300;
        default:
            _5735 <= _3324;
        endcase
    end
    assign _5726 = { gnd,
                     f_rx_n };
    assign _5736 = _5726 + _5735;
    assign _5737 = _3324 < _5736;
    assign _5740 = _5737 ? _2244 : _5738;
    assign _5722 = _5720[3:0];
    assign _5713 = _288[4:3];
    assign _5711 = _2203 == _5304;
    assign _5714 = _5711 ? _5713 : _3470;
    always @* begin
        case (_5714)
        0:
            _5719 <= _2577;
        1:
            _5719 <= _3288;
        2:
            _5719 <= _3300;
        default:
            _5719 <= _3324;
        endcase
    end
    assign _5710 = { gnd,
                     f_rx_n };
    assign _5720 = _5710 + _5719;
    assign _5721 = _3324 < _5720;
    assign _5724 = _5721 ? _2244 : _5722;
    assign _5706 = _5704[3:0];
    assign _5697 = _288[4:3];
    assign _5695 = _2202 == _5304;
    assign _5698 = _5695 ? _5697 : _3470;
    always @* begin
        case (_5698)
        0:
            _5703 <= _2577;
        1:
            _5703 <= _3288;
        2:
            _5703 <= _3300;
        default:
            _5703 <= _3324;
        endcase
    end
    assign _5694 = { gnd,
                     f_rx_n };
    assign _5704 = _5694 + _5703;
    assign _5705 = _3324 < _5704;
    assign _5708 = _5705 ? _2244 : _5706;
    always @* begin
        case (f_winner)
        0:
            _5757 <= _5708;
        1:
            _5757 <= _5724;
        2:
            _5757 <= _5740;
        default:
            _5757 <= _5756;
        endcase
    end
    assign _5688 = _5686[3:0];
    assign _5679 = _288[4:3];
    assign _5677 = _2205 == _5304;
    assign _5680 = _5677 ? _5679 : _3470;
    always @* begin
        case (_5680)
        0:
            _5685 <= _2577;
        1:
            _5685 <= _3288;
        2:
            _5685 <= _3300;
        default:
            _5685 <= _3324;
        endcase
    end
    assign _5676 = { gnd,
                     f_rx_n };
    assign _5686 = _5676 + _5685;
    assign _5687 = _3324 < _5686;
    assign _5690 = _5687 ? _2244 : _5688;
    assign _5672 = _5670[3:0];
    assign _5663 = _288[4:3];
    assign _5661 = _2204 == _5304;
    assign _5664 = _5661 ? _5663 : _3470;
    always @* begin
        case (_5664)
        0:
            _5669 <= _2577;
        1:
            _5669 <= _3288;
        2:
            _5669 <= _3300;
        default:
            _5669 <= _3324;
        endcase
    end
    assign _5660 = { gnd,
                     f_rx_n };
    assign _5670 = _5660 + _5669;
    assign _5671 = _3324 < _5670;
    assign _5674 = _5671 ? _2244 : _5672;
    assign _5656 = _5654[3:0];
    assign _5647 = _288[4:3];
    assign _5645 = _2203 == _5304;
    assign _5648 = _5645 ? _5647 : _3470;
    always @* begin
        case (_5648)
        0:
            _5653 <= _2577;
        1:
            _5653 <= _3288;
        2:
            _5653 <= _3300;
        default:
            _5653 <= _3324;
        endcase
    end
    assign _5644 = { gnd,
                     f_rx_n };
    assign _5654 = _5644 + _5653;
    assign _5655 = _3324 < _5654;
    assign _5658 = _5655 ? _2244 : _5656;
    assign _5640 = _5638[3:0];
    assign _5631 = _288[4:3];
    assign _288 = host_rx_group;
    assign _5304 = _288[2:0];
    assign _5629 = _2202 == _5304;
    assign _5632 = _5629 ? _5631 : _3470;
    always @* begin
        case (_5632)
        0:
            _5637 <= _2577;
        1:
            _5637 <= _3288;
        2:
            _5637 <= _3300;
        default:
            _5637 <= _3324;
        endcase
    end
    assign _5628 = { gnd,
                     f_rx_n };
    assign _5638 = _5628 + _5637;
    assign _5639 = _3324 < _5638;
    assign _5642 = _5639 ? _2244 : _5640;
    always @* begin
        case (f_winner)
        0:
            _5691 <= _5642;
        1:
            _5691 <= _5658;
        2:
            _5691 <= _5674;
        default:
            _5691 <= _5690;
        endcase
    end
    assign _5624 = f_a_rx_op == _2564;
    assign _5626 = _5624 ? _2587 : f_rx_n;
    assign _5622 = f_a_rx_op == _2649;
    assign _5692 = _5622 ? _5691 : _5626;
    assign _5621 = f_a_rx_op == _2648;
    assign _5758 = _5621 ? _5757 : _5692;
    assign _5759 = f_act_en ? _5758 : f_rx_n;
    assign _289 = _5759;
    always @(posedge _423) begin
        if (_421)
            f_rx_n <= _2587;
        else
            f_rx_n <= _289;
    end
    assign _2214 = f_rx_n == _2587;
    assign _2215 = ~ _2214;
    assign _2205 = _1734[102:100];
    assign _2204 = _1728[102:100];
    assign _2203 = _1722[102:100];
    assign _2202 = _1284[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2202;
        1:
            f_w_rx_pin <= _2203;
        2:
            f_w_rx_pin <= _2204;
        default:
            f_w_rx_pin <= _2205;
        endcase
    end
    assign _2207 = f_w_rx_pin[0:0];
    assign _2201 = ~ f_entry_now;
    assign f_partial = _2201 & _2207;
    assign _2209 = ~ f_partial;
    assign _2216 = _2209 | _2215;
    assign _2194 = _1734[97:96];
    assign _2193 = _1728[97:96];
    assign _2192 = _1722[97:96];
    assign _2191 = _1284[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2191;
        1:
            f_w_rx_op <= _2192;
        2:
            f_w_rx_op <= _2193;
        default:
            f_w_rx_op <= _2194;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3470 : f_w_rx_op;
    assign _2199 = f_a_rx_op == _2564;
    assign _2200 = f_act_en & _2199;
    assign _2217 = _2200 & _2216;
    always @(posedge _423) begin
        if (_421)
            f_eng_push <= _2335;
        else
            f_eng_push <= _2217;
    end
    assign _2226 = f_eng_wait | f_eng_push;
    assign _2223 = _1139 | _1221;
    assign _2224 = ~ _2223;
    assign _2222 = ~ _1105;
    assign _2225 = _2222 & _2224;
    assign _2227 = _2225 & _2226;
    assign _5768 = _2227 ? _5767 : _5765;
    assign _291 = host_rx_commit;
    always @(posedge _423) begin
        if (_421)
            _5762 <= _2335;
        else
            _5762 <= f_viol_now;
    end
    assign _292 = _5762;
    assign _5763 = _292 & _291;
    assign _293 = _5763;
    assign _5770 = _293 ? _2335 : _5768;
    assign _294 = _5770;
    always @(posedge _423) begin
        if (_421)
            f_eng_wait <= _2335;
        else
            f_eng_wait <= _294;
    end
    assign _5771 = f_eng_wait ? _5289 : f_eng_d;
    assign _5773 = _1225 ? _5772 : _5771;
    assign _5774 = _1105 ? g_byte_0 : _5773;
    assign _295 = _5774;
    assign _296 = _295;
    assign _3951 = { gnd,
                     _296 };
    assign _298 = host_tx_data;
    assign _300 = host_tx_mark;
    assign _3950 = { _300,
                     _298 };
    assign _3952 = _356 ? _3951 : _3950;
    always @(posedge _423) begin
        if (_421)
            _3966 <= _4148;
        else
            if (_3965)
                _3966 <= _3952;
    end
    assign _5780 = _3949 + _2577;
    assign _5777 = ~ f_tx_empty;
    assign _2328 = ~ _351;
    assign _2329 = _337 & _2328;
    assign _2330 = ~ _2329;
    assign _2331 = _2327 & _2330;
    assign _2312 = ~ _408;
    assign _2313 = _410 & _2312;
    assign _2314 = ~ _2313;
    assign _2315 = _2311 & _2314;
    assign _2332 = _2315 | _2331;
    assign _2297 = f_a_tx_op == _2649;
    assign _2292 = _1366[28:27];
    assign _2290 = _1734[95:94];
    assign _2289 = _1728[95:94];
    assign _2288 = _1722[95:94];
    assign _2287 = _1284[95:94];
    always @* begin
        case (f_winner)
        0:
            _2291 <= _2287;
        1:
            _2291 <= _2288;
        2:
            _2291 <= _2289;
        default:
            _2291 <= _2290;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2292 : _2291;
    assign _2295 = f_a_tx_op == _2648;
    assign _2298 = _2295 | _2297;
    assign _5775 = f_act_en & _2298;
    assign _5776 = _5775 | _2332;
    assign _301 = _5776;
    assign _5778 = _301 & _5777;
    assign _5781 = _5778 ? _5780 : _3949;
    assign _302 = _5781;
    always @(posedge _423) begin
        if (_421)
            _3949 <= _2575;
        else
            _3949 <= _302;
    end
    always @* begin
        case (_3949)
        0:
            _4153 <= _3966;
        1:
            _4153 <= _3972;
        2:
            _4153 <= _3978;
        3:
            _4153 <= _3984;
        4:
            _4153 <= _3990;
        5:
            _4153 <= _3996;
        6:
            _4153 <= _4002;
        7:
            _4153 <= _4008;
        8:
            _4153 <= _4014;
        9:
            _4153 <= _4020;
        10:
            _4153 <= _4026;
        11:
            _4153 <= _4032;
        12:
            _4153 <= _4038;
        13:
            _4153 <= _4044;
        14:
            _4153 <= _4050;
        15:
            _4153 <= _4056;
        16:
            _4153 <= _4062;
        17:
            _4153 <= _4068;
        18:
            _4153 <= _4074;
        19:
            _4153 <= _4080;
        20:
            _4153 <= _4086;
        21:
            _4153 <= _4092;
        22:
            _4153 <= _4098;
        23:
            _4153 <= _4104;
        24:
            _4153 <= _4110;
        25:
            _4153 <= _4116;
        26:
            _4153 <= _4122;
        27:
            _4153 <= _4128;
        28:
            _4153 <= _4134;
        29:
            _4153 <= _4140;
        30:
            _4153 <= _4146;
        default:
            _4153 <= _4152;
        endcase
    end
    assign _4154 = _4153[7:0];
    assign _5049 = ~ _351;
    assign _5050 = _337 & _5049;
    assign _5051 = _5050 ? _281 : _4154;
    assign _303 = _4844;
    assign _2324 = ~ _303;
    assign _2322 = ~ _351;
    assign _2323 = _337 & _2322;
    assign _2325 = _2323 ? _2324 : f_tx_empty;
    assign _5053 = _2325 ? _1128 : _5051;
    assign _5788 = g_byte[7:1];
    assign _5789 = { _986,
                     _5788 };
    assign _5786 = g_byte[6:0];
    assign _5787 = { _5786,
                     _986 };
    assign _5790 = _306 ? _5789 : _5787;
    assign _5791 = _1164 ? _5790 : _5785;
    assign _5792 = _1155 ? _5791 : _5785;
    assign _5793 = _1140 ? _5792 : _5785;
    assign _5794 = _995 ? _5785 : _5793;
    assign _5782 = g_data_left ? _5054 : g_byte;
    assign _5783 = _968 ? g_byte : _5782;
    assign _5784 = _1200 ? _5783 : g_byte;
    assign _5785 = _1192 ? _5784 : g_byte;
    assign _5795 = _938 ? _5794 : _5785;
    assign _304 = _5795;
    always @(posedge _423) begin
        if (_421)
            g_byte <= _463;
        else
            g_byte <= _304;
    end
    assign _5054 = _2320 ? _5053 : g_byte;
    assign _5055 = _5054[0:0];
    assign _5063 = { _5055,
                     _5056,
                     _5057,
                     _5058,
                     _5059,
                     _5060,
                     _5061,
                     _5062 };
    assign _306 = host_lane1_lsb_first;
    assign _5064 = _306 ? _5054 : _5063;
    assign _5065 = _5064[0:0];
    assign _5803 = g_bitpos + _741;
    assign _5804 = _1164 ? _5803 : _5801;
    assign _5805 = _1155 ? _5804 : _5801;
    assign _5806 = _1140 ? _5805 : _5801;
    assign _5807 = _995 ? _5801 : _5806;
    assign _5797 = g_bitpos + _741;
    assign _5798 = g_data_left ? _5797 : g_bitpos;
    assign _5799 = _968 ? g_bitpos : _5798;
    assign _5800 = _1200 ? _5799 : g_bitpos;
    assign _5801 = _1192 ? _5800 : g_bitpos;
    assign _5808 = _938 ? _5807 : _5801;
    assign _5810 = _752 ? _700 : _5808;
    assign _307 = _5810;
    always @(posedge _423) begin
        if (_421)
            g_bitpos <= _700;
        else
            g_bitpos <= _307;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5073 <= _5065;
        1:
            _5073 <= _5066;
        2:
            _5073 <= _5067;
        3:
            _5073 <= _5068;
        4:
            _5073 <= _5069;
        5:
            _5073 <= _5070;
        6:
            _5073 <= _5071;
        default:
            _5073 <= _5072;
        endcase
    end
    assign _309 = host_lane1_crc_inv;
    assign _311 = host_lane1_init;
    assign _5863 = g_crc[30:0];
    assign _5865 = { _5863,
                     _2335 };
    assign _5856 = g_crc[31:31];
    assign _5857 = _986 ^ _5856;
    assign _5859 = _5857 ? _320 : _2692;
    assign _5853 = g_crc[30:0];
    assign _5855 = { _5853,
                     _2335 };
    assign _5860 = _5855 ^ _5859;
    assign _313 = host_lane1_len_pos;
    assign _5849 = g_cnt[5:0];
    assign _5850 = _5849 < _313;
    assign _5851 = ~ _5850;
    assign _5844 = g_cnt[15:6];
    assign _5846 = _5844 == _2616;
    assign _5847 = ~ _5846;
    assign _315 = host_lane1_crc_resid;
    assign _5843 = ~ _315;
    assign _5848 = _5843 | _5847;
    assign _5852 = _5848 | _5851;
    assign _5861 = _5852 ? _5860 : _5842;
    assign _5862 = _1155 ? _5861 : _5842;
    assign _317 = host_lane1_crc_width;
    assign _5820 = g_left - _4416;
    assign _5821 = _4393 ? _5820 : _5818;
    assign _5822 = _1140 ? _5821 : _5818;
    assign _5823 = _995 ? _5818 : _5822;
    assign _5814 = g_left - _4416;
    assign _5815 = g_data_left ? g_left : _5814;
    assign _5816 = _968 ? g_left : _5815;
    assign _5817 = _1200 ? _5816 : g_left;
    assign _5818 = _1192 ? _5817 : g_left;
    assign _5824 = _938 ? _5823 : _5818;
    assign _5825 = _5812 ? _317 : _5824;
    assign _5827 = _752 ? _4564 : _5825;
    assign _318 = _5827;
    always @(posedge _423) begin
        if (_421)
            g_left <= _4564;
        else
            g_left <= _318;
    end
    assign _1198 = g_left == _4564;
    assign _1199 = ~ _1198;
    assign _4391 = ~ g_data_left;
    assign _4390 = _938 & _1140;
    assign _4392 = _4390 & _4391;
    assign _4393 = _4392 & _1199;
    assign _5866 = _4393 ? _5865 : _5862;
    assign _1140 = ~ _968;
    assign _5867 = _1140 ? _5866 : _5842;
    assign _5868 = _995 ? _5842 : _5867;
    assign _320 = host_lane1_poly;
    assign _5834 = g_crc[31:31];
    assign _5835 = _5075 ^ _5834;
    assign _5837 = _5835 ? _320 : _2692;
    assign _5831 = g_crc[30:0];
    assign _5833 = { _5831,
                     _2335 };
    assign _5838 = _5833 ^ _5837;
    assign _5828 = g_crc[30:0];
    assign _5830 = { _5828,
                     _2335 };
    assign _5839 = g_data_left ? _5838 : _5830;
    assign _5840 = _968 ? g_crc : _5839;
    assign _5841 = _1200 ? _5840 : g_crc;
    assign _5842 = _1192 ? _5841 : g_crc;
    assign _5869 = _938 ? _5868 : _5842;
    assign _5870 = _752 ? _311 : _5869;
    assign _5872 = _750 ? _2692 : _5870;
    assign _321 = _5872;
    always @(posedge _423) begin
        if (_421)
            g_crc <= _2692;
        else
            g_crc <= _321;
    end
    assign _4397 = g_crc[31:31];
    assign _4398 = _4397 ^ _309;
    assign _5074 = g_data_left ? _5073 : _4398;
    assign _5075 = _968 ? _992 : _5074;
    assign _5873 = _1200 ? _5075 : g_last;
    assign _5874 = _1192 ? _5873 : g_last;
    assign _5876 = _938 ? _5875 : _5874;
    assign _5878 = _752 ? _2337 : _5876;
    assign _322 = _5878;
    always @(posedge _423) begin
        if (_421)
            g_last <= vdd;
        else
            g_last <= _322;
    end
    assign _991 = ~ g_last;
    assign _988 = _329 == _2648;
    assign _992 = _988 ? _991 : gnd;
    assign _5880 = _345 == _2648;
    assign _5881 = _5880 ? _770 : g_prev;
    assign _5882 = _938 ? _5881 : g_prev;
    assign _5884 = _752 ? _2337 : _5882;
    assign _323 = _5884;
    always @(posedge _423) begin
        if (_421)
            g_prev <= vdd;
        else
            g_prev <= _323;
    end
    assign _985 = _770 == g_prev;
    assign _5885 = _867 ? _770 : _981;
    assign _5886 = _938 ? _981 : _5885;
    assign _324 = _5886;
    always @(posedge _423) begin
        if (_421)
            _981 <= _2335;
        else
            _981 <= _324;
    end
    assign _977 = ~ _867;
    assign _5888 = _867 ? _2337 : _975;
    assign _5890 = _938 ? _2335 : _5888;
    assign _5892 = _752 ? _2335 : _5890;
    assign _325 = _5892;
    always @(posedge _423) begin
        if (_421)
            _975 <= _2335;
        else
            _975 <= _325;
    end
    assign _971 = ~ _347;
    assign _972 = _781 & _971;
    assign _976 = _972 & _975;
    assign _978 = _976 & _977;
    assign _982 = _978 ? _981 : _770;
    assign _970 = _345 == _2648;
    assign _986 = _970 ? _985 : _982;
    assign _993 = _986 == _992;
    assign _994 = ~ _993;
    assign _995 = _968 & _994;
    assign _5903 = _995 ? _5898 : _5902;
    assign _5894 = g_cnt + _6500;
    assign _5895 = g_data_left ? _5894 : g_cnt;
    assign _5896 = _968 ? g_cnt : _5895;
    assign _5897 = _1200 ? _5896 : g_cnt;
    assign _5898 = _1192 ? _5897 : g_cnt;
    assign _5904 = _938 ? _5903 : _5898;
    assign _5906 = _752 ? _2165 : _5904;
    assign _326 = _5906;
    always @(posedge _423) begin
        if (_421)
            g_cnt <= _2165;
        else
            g_cnt <= _326;
    end
    assign g_data_left = g_cnt < _1153;
    assign _1193 = _968 | g_data_left;
    assign _1200 = _1193 | _1199;
    assign _5923 = _1200 ? _5922 : g_run;
    assign _5924 = _1192 ? _5923 : g_run;
    assign _5942 = _938 ? _5941 : _5924;
    assign _5944 = _752 ? _700 : _5942;
    assign _327 = _5944;
    always @(posedge _423) begin
        if (_421)
            g_run <= _700;
        else
            g_run <= _327;
    end
    assign _967 = g_run == _248;
    assign _329 = host_lane1_stuff;
    assign _962 = _329 == _3470;
    assign _963 = ~ _962;
    assign _968 = _963 & _967;
    assign _2316 = ~ _968;
    assign _2317 = _2316 & g_data_left;
    assign _2320 = _2317 & _2319;
    assign _934 = ~ _928;
    assign _935 = _931 & _934;
    always @(posedge _423) begin
        if (_421)
            _931 <= _2335;
        else
            _931 <= _928;
    end
    assign _932 = ~ _931;
    assign _924 = _499[7:7];
    assign _923 = _499[6:6];
    assign _922 = _499[5:5];
    assign _921 = _499[4:4];
    assign _920 = _499[3:3];
    assign _919 = _499[2:2];
    assign _918 = _499[1:1];
    assign _917 = _499[0:0];
    assign _331 = host_lane1_clk_pin;
    always @* begin
        case (_331)
        0:
            _925 <= _917;
        1:
            _925 <= _918;
        2:
            _925 <= _919;
        3:
            _925 <= _920;
        4:
            _925 <= _921;
        5:
            _925 <= _922;
        6:
            _925 <= _923;
        default:
            _925 <= _924;
        endcase
    end
    always @(posedge _423) begin
        if (_421)
            _928 <= _2335;
        else
            _928 <= _925;
    end
    assign _933 = _928 & _932;
    assign _333 = host_lane1_clk_edge;
    assign _936 = _333 ? _935 : _933;
    assign _1188 = g_ph == _2165;
    assign _892 = _867 & _891;
    assign _893 = _892 & g_hoff;
    assign _1185 = ~ _893;
    assign _1184 = ~ _887;
    assign _1186 = _1184 & _1185;
    assign _1189 = _1186 & _1188;
    assign _1190 = _784 ? vdd : _1189;
    assign _1191 = _347 ? _936 : _1190;
    assign _1182 = ~ _351;
    assign _1181 = _757 | _1180;
    assign _1183 = _1181 & _1182;
    assign _1192 = _1183 & _1191;
    assign _2321 = _1192 & _2320;
    assign _2327 = _2321 & _2326;
    assign _5945 = ~ _351;
    assign _5946 = _337 & _5945;
    assign _5947 = _5946 & _2327;
    assign _5951 = _5947 ? _2335 : _5949;
    assign _5216 = _405 == _2399;
    assign _5953 = _5216 ? _2335 : _5951;
    assign _5229 = _405 == _703;
    assign _5227 = _405 == _2398;
    assign _5230 = _5227 | _5229;
    assign _5231 = _5230 | _430;
    assign _5955 = _5231 ? _2335 : _5953;
    assign _334 = _5955;
    always @(posedge _423) begin
        if (_421)
            _4844 <= _2335;
        else
            _4844 <= _334;
    end
    assign _5957 = _4844 | _5956;
    assign _335 = _5957;
    assign _1177 = ~ _351;
    assign _337 = host_pkt1_en;
    assign _1178 = _337 & _1177;
    assign _1179 = _779 & _1178;
    assign _1180 = _1179 & _335;
    assign _5103 = _779 & _777;
    assign _5102 = _757 | _787;
    assign _5104 = _5102 | _5103;
    assign _5105 = _5104 | _1180;
    assign _5107 = _5105 & _5106;
    assign _5968 = _5107 ? _5967 : g_ph;
    assign _5970 = _752 ? _2165 : _5968;
    assign _338 = _5970;
    always @(posedge _423) begin
        if (_421)
            g_ph <= _2165;
        else
            g_ph <= _338;
    end
    assign _888 = g_ph < _873;
    assign _818 = _554[7:7];
    assign _817 = _554[6:6];
    assign _816 = _554[5:5];
    assign _815 = _554[4:4];
    assign _814 = _554[3:3];
    assign _813 = _554[2:2];
    assign _812 = _554[1:1];
    assign _811 = _554[0:0];
    always @* begin
        case (_343)
        0:
            _819 <= _811;
        1:
            _819 <= _812;
        2:
            _819 <= _813;
        3:
            _819 <= _814;
        4:
            _819 <= _815;
        5:
            _819 <= _816;
        6:
            _819 <= _817;
        default:
            _819 <= _818;
        endcase
    end
    always @(posedge _423) begin
        if (_421)
            _822 <= _2335;
        else
            _822 <= _819;
    end
    assign _823 = _822 == _770;
    assign _842 = ~ g_hoff;
    assign _843 = _842 & _823;
    assign _891 = _843 ? _890 : _888;
    assign _882 = _847[17:0];
    assign _880 = _847[18:18];
    assign _881 = ~ _880;
    assign _883 = { _881,
                    _882 };
    assign _878 = _875[17:0];
    assign _869 = _341[15:1];
    assign _870 = { _2335,
                    _869 };
    always @(posedge _423) begin
        if (_421)
            _873 <= _2165;
        else
            _873 <= _870;
    end
    assign _875 = { gnd,
                    _873,
                    _2648 };
    assign _876 = _875[18:18];
    assign _877 = ~ _876;
    assign _879 = { _877,
                    _878 };
    assign _884 = _879 < _883;
    assign _5971 = _884 | _891;
    assign _5972 = _867 & _5971;
    assign _5977 = _5972 ? _5976 : _5975;
    assign _5979 = _752 ? _2335 : _5977;
    assign _339 = _5979;
    always @(posedge _423) begin
        if (_421)
            g_hoff <= _2335;
        else
            g_hoff <= _339;
    end
    assign _825 = g_hoff & _824;
    assign _841 = _825 ? _840 : _839;
    assign _847 = { _841,
                    _846,
                    vdd };
    assign _848 = _847[18:18];
    assign _849 = ~ _848;
    assign _851 = { _849,
                    _850 };
    assign _806 = _803[17:0];
    assign _799 = { _700,
                    _341 };
    assign _341 = host_lane1_div_int;
    assign _792 = _341[15:1];
    assign _793 = { _2335,
                    _792 };
    assign _794 = { _700,
                    _793 };
    assign _795 = _794[16:0];
    assign _797 = { _795,
                    _3470 };
    assign _800 = _797 - _799;
    always @(posedge _423) begin
        if (_421)
            _803 <= _604;
        else
            _803 <= _800;
    end
    assign _804 = _803[18:18];
    assign _805 = ~ _804;
    assign _807 = { _805,
                    _806 };
    assign _852 = _807 < _851;
    assign _866 = _852 & _865;
    assign _787 = g_mode == _2564;
    assign _788 = _757 | _787;
    assign _785 = _777 & _781;
    assign _789 = _785 & _788;
    assign _867 = _789 & _866;
    assign _885 = _867 & _884;
    assign _887 = _885 & _886;
    assign _913 = _887 ? _912 : _911;
    assign _781 = _345 == _2649;
    assign _782 = ~ _781;
    assign _779 = g_mode == _2648;
    assign _783 = _779 | _782;
    assign _776 = ~ _347;
    always @(posedge _423) begin
        if (_421)
            _773 <= _2335;
        else
            _773 <= _770;
    end
    assign _766 = _499[7:7];
    assign _765 = _499[6:6];
    assign _764 = _499[5:5];
    assign _763 = _499[4:4];
    assign _762 = _499[3:3];
    assign _761 = _499[2:2];
    assign _760 = _499[1:1];
    assign _759 = _499[0:0];
    assign _343 = host_lane1_data_pin;
    always @* begin
        case (_343)
        0:
            _767 <= _759;
        1:
            _767 <= _760;
        2:
            _767 <= _761;
        3:
            _767 <= _762;
        4:
            _767 <= _763;
        5:
            _767 <= _764;
        6:
            _767 <= _765;
        default:
            _767 <= _766;
        endcase
    end
    always @(posedge _423) begin
        if (_421)
            _770 <= _2335;
        else
            _770 <= _767;
    end
    assign _774 = _770 ^ _773;
    assign _775 = _351 & _774;
    assign _777 = _775 & _776;
    assign _784 = _777 & _783;
    assign _916 = _784 ? _915 : _913;
    assign _937 = _347 ? _936 : _916;
    assign _345 = host_lane1_code;
    assign _945 = _345 == _2649;
    assign _946 = ~ _945;
    assign _347 = host_lane1_clk_pin_en;
    assign _942 = ~ _347;
    assign _349 = host_lane1_readback;
    assign _351 = host_lane1_dir;
    assign _939 = ~ _351;
    assign _940 = _757 & _939;
    assign _941 = _940 & _349;
    assign _943 = _941 & _942;
    assign _947 = _943 & _946;
    assign _948 = _947 & _937;
    assign _953 = _948 & _952;
    assign _5989 = _953 ? _3470 : _5987;
    assign _6041 = _938 ? _6040 : _5989;
    assign _1175 = _405 == _2398;
    assign _6043 = _1175 ? _3470 : _6041;
    assign _5812 = _405 == _2397;
    assign _6050 = _5812 ? _6049 : _6043;
    assign _752 = _405 == _2399;
    assign _6057 = _752 ? _6056 : _6050;
    assign _749 = _405 == _703;
    assign _750 = _749 | _430;
    assign _6059 = _750 ? _3470 : _6057;
    assign _352 = _6059;
    always @(posedge _423) begin
        if (_421)
            g_mode <= _3470;
        else
            g_mode <= _352;
    end
    assign _757 = g_mode == _2649;
    assign _758 = _757 & _351;
    assign _938 = _758 & _937;
    assign _1141 = _938 & _1140;
    assign _1155 = _1141 & g_data_left;
    assign _1164 = _1155 & _1163;
    assign g_rx_push = _1164 & _1169;
    always @(posedge _423) begin
        if (_421)
            _1173 <= _2335;
        else
            _1173 <= g_rx_push;
    end
    assign _1218 = _1173 | _1217;
    assign _1221 = _1218 & _1220;
    assign _5276 = ~ _1139;
    assign _5277 = _5276 & _1221;
    assign _6061 = _5277 ? _2337 : _1139;
    assign _6064 = _1225 ? _6063 : _6061;
    assign _353 = _6064;
    always @(posedge _423) begin
        if (_421)
            _1139 <= _2335;
        else
            _1139 <= _353;
    end
    assign _1224 = _1139 | _1221;
    assign _1223 = ~ _1105;
    assign _1225 = _1223 & _1224;
    assign _1103 = _410 & _408;
    assign _1104 = ~ _1103;
    assign _1097 = ~ g_rx_push_0;
    assign _1091 = g_bitpos_0 + _741;
    assign _1086 = ~ _713;
    assign g_tx_bit_0 = _1076 & _1084;
    assign _1087 = g_tx_bit_0 & _1086;
    assign _1088 = _1087 & g_data_left_0;
    assign _1089 = _1048 | _1088;
    assign _1092 = _1089 ? _1091 : g_bitpos_0;
    assign _1094 = _1092 == _700;
    assign _1095 = ~ _1094;
    assign _1060 = _1059 & _408;
    assign _1096 = _1060 & _1095;
    assign _1098 = _1096 & _1097;
    always @(posedge _423) begin
        if (_421)
            _1101 <= _2335;
        else
            _1101 <= _1098;
    end
    assign _1053 = g_bitpos_0 == _2397;
    assign g_rx_push_0 = _1048 & _1053;
    always @(posedge _423) begin
        if (_421)
            _1057 <= _2335;
        else
            _1057 <= g_rx_push_0;
    end
    assign _1102 = _1057 | _1101;
    assign _1105 = _1102 & _1104;
    assign _4558 = _1105 | _1225;
    assign _355 = host_rx_to_tx;
    assign _4559 = _355 & _4558;
    assign _356 = _4559;
    assign _3957 = _356 | _3956;
    assign _3959 = _3957 & _3958;
    assign _6065 = _3959 ^ _5778;
    assign _6071 = _6065 ? _6070 : _357;
    always @(posedge _423) begin
        if (_421)
            _6074 <= _4564;
        else
            _6074 <= _6071;
    end
    assign _357 = _6074;
    assign f_tx_empty = _357 == _4564;
    assign _2306 = ~ _408;
    assign _2307 = _410 & _2306;
    assign _2309 = _2307 ? _2308 : f_tx_empty;
    assign _4885 = _2309 ? _1128 : _4883;
    assign _6081 = g_byte_0[7:1];
    assign _6082 = { _731,
                     _6081 };
    assign _6079 = g_byte_0[6:0];
    assign _6080 = { _6079,
                     _731 };
    assign _6083 = _360 ? _6082 : _6080;
    assign _6084 = _1048 ? _6083 : _6078;
    assign _6085 = _1039 ? _6084 : _6078;
    assign _6086 = _1024 ? _6085 : _6078;
    assign _6087 = _740 ? _6078 : _6086;
    assign _6075 = g_data_left_0 ? _4886 : g_byte_0;
    assign _6076 = _713 ? g_byte_0 : _6075;
    assign _6077 = _1084 ? _6076 : g_byte_0;
    assign _6078 = _1076 ? _6077 : g_byte_0;
    assign _6088 = _683 ? _6087 : _6078;
    assign _358 = _6088;
    always @(posedge _423) begin
        if (_421)
            g_byte_0 <= _463;
        else
            g_byte_0 <= _358;
    end
    assign _4886 = _2304 ? _4885 : g_byte_0;
    assign _4887 = _4886[0:0];
    assign _4895 = { _4887,
                     _4888,
                     _4889,
                     _4890,
                     _4891,
                     _4892,
                     _4893,
                     _4894 };
    assign _360 = host_lane0_lsb_first;
    assign _4896 = _360 ? _4886 : _4895;
    assign _4897 = _4896[0:0];
    assign _6096 = g_bitpos_0 + _741;
    assign _362 = host_lane0_skip;
    assign _1044 = g_cnt_0[5:0];
    assign _1045 = _1044 < _362;
    assign _1046 = ~ _1045;
    assign _1040 = g_cnt_0[15:6];
    assign _1042 = _1040 == _2616;
    assign _1043 = ~ _1042;
    assign _1047 = _1043 | _1046;
    assign _1048 = _1039 & _1047;
    assign _6097 = _1048 ? _6096 : _6094;
    assign _6098 = _1039 ? _6097 : _6094;
    assign _6099 = _1024 ? _6098 : _6094;
    assign _6100 = _740 ? _6094 : _6099;
    assign _6090 = g_bitpos_0 + _741;
    assign _6091 = g_data_left_0 ? _6090 : g_bitpos_0;
    assign _6092 = _713 ? g_bitpos_0 : _6091;
    assign _6093 = _1084 ? _6092 : g_bitpos_0;
    assign _6094 = _1076 ? _6093 : g_bitpos_0;
    assign _6101 = _683 ? _6100 : _6094;
    assign _6103 = _490 ? _700 : _6101;
    assign _363 = _6103;
    always @(posedge _423) begin
        if (_421)
            g_bitpos_0 <= _700;
        else
            g_bitpos_0 <= _363;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4905 <= _4897;
        1:
            _4905 <= _4898;
        2:
            _4905 <= _4899;
        3:
            _4905 <= _4900;
        4:
            _4905 <= _4901;
        5:
            _4905 <= _4902;
        6:
            _4905 <= _4903;
        default:
            _4905 <= _4904;
        endcase
    end
    assign _365 = host_lane0_crc_inv;
    assign _367 = host_lane0_init;
    assign _6156 = g_crc_0[30:0];
    assign _6158 = { _6156,
                     _2335 };
    assign _6149 = g_crc_0[31:31];
    assign _6150 = _731 ^ _6149;
    assign _6152 = _6150 ? _376 : _2692;
    assign _6146 = g_crc_0[30:0];
    assign _6148 = { _6146,
                     _2335 };
    assign _6153 = _6148 ^ _6152;
    assign _369 = host_lane0_len_pos;
    assign _6142 = g_cnt_0[5:0];
    assign _6143 = _6142 < _369;
    assign _6144 = ~ _6143;
    assign _6137 = g_cnt_0[15:6];
    assign _6139 = _6137 == _2616;
    assign _6140 = ~ _6139;
    assign _371 = host_lane0_crc_resid;
    assign _6136 = ~ _371;
    assign _6141 = _6136 | _6140;
    assign _6145 = _6141 | _6144;
    assign _6154 = _6145 ? _6153 : _6135;
    assign _1025 = _683 & _1024;
    assign _1039 = _1025 & g_data_left_0;
    assign _6155 = _1039 ? _6154 : _6135;
    assign _373 = host_lane0_crc_width;
    assign _6113 = g_left_0 - _4416;
    assign _6114 = _4469 ? _6113 : _6111;
    assign _6115 = _1024 ? _6114 : _6111;
    assign _6116 = _740 ? _6111 : _6115;
    assign _6107 = g_left_0 - _4416;
    assign _6108 = g_data_left_0 ? g_left_0 : _6107;
    assign _6109 = _713 ? g_left_0 : _6108;
    assign _6110 = _1084 ? _6109 : g_left_0;
    assign _6111 = _1076 ? _6110 : g_left_0;
    assign _6117 = _683 ? _6116 : _6111;
    assign _6118 = _6105 ? _373 : _6117;
    assign _6120 = _490 ? _4564 : _6118;
    assign _374 = _6120;
    always @(posedge _423) begin
        if (_421)
            g_left_0 <= _4564;
        else
            g_left_0 <= _374;
    end
    assign _1082 = g_left_0 == _4564;
    assign _1083 = ~ _1082;
    assign _4467 = ~ g_data_left_0;
    assign _4466 = _683 & _1024;
    assign _4468 = _4466 & _4467;
    assign _4469 = _4468 & _1083;
    assign _6159 = _4469 ? _6158 : _6155;
    assign _1024 = ~ _713;
    assign _6160 = _1024 ? _6159 : _6135;
    assign _6161 = _740 ? _6135 : _6160;
    assign _376 = host_lane0_poly;
    assign _6127 = g_crc_0[31:31];
    assign _6128 = _4907 ^ _6127;
    assign _6130 = _6128 ? _376 : _2692;
    assign _6124 = g_crc_0[30:0];
    assign _6126 = { _6124,
                     _2335 };
    assign _6131 = _6126 ^ _6130;
    assign _6121 = g_crc_0[30:0];
    assign _6123 = { _6121,
                     _2335 };
    assign _6132 = g_data_left_0 ? _6131 : _6123;
    assign _6133 = _713 ? g_crc_0 : _6132;
    assign _6134 = _1084 ? _6133 : g_crc_0;
    assign _6135 = _1076 ? _6134 : g_crc_0;
    assign _6162 = _683 ? _6161 : _6135;
    assign _6163 = _490 ? _367 : _6162;
    assign _6165 = _488 ? _2692 : _6163;
    assign _377 = _6165;
    always @(posedge _423) begin
        if (_421)
            g_crc_0 <= _2692;
        else
            g_crc_0 <= _377;
    end
    assign _4473 = g_crc_0[31:31];
    assign _4474 = _4473 ^ _365;
    assign _4906 = g_data_left_0 ? _4905 : _4474;
    assign _4907 = _713 ? _737 : _4906;
    assign _6166 = _1084 ? _4907 : g_last_0;
    assign _6167 = _1076 ? _6166 : g_last_0;
    assign _6169 = _683 ? _6168 : _6167;
    assign _6171 = _490 ? _2337 : _6169;
    assign _378 = _6171;
    always @(posedge _423) begin
        if (_421)
            g_last_0 <= vdd;
        else
            g_last_0 <= _378;
    end
    assign _736 = ~ g_last_0;
    assign _733 = _385 == _2648;
    assign _737 = _733 ? _736 : gnd;
    assign _6173 = _399 == _2648;
    assign _6174 = _6173 ? _511 : g_prev_0;
    assign _6175 = _683 ? _6174 : g_prev_0;
    assign _6177 = _490 ? _2337 : _6175;
    assign _379 = _6177;
    always @(posedge _423) begin
        if (_421)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _379;
    end
    assign _730 = _511 == g_prev_0;
    assign _6178 = _612 ? _511 : _726;
    assign _6179 = _683 ? _726 : _6178;
    assign _380 = _6179;
    always @(posedge _423) begin
        if (_421)
            _726 <= _2335;
        else
            _726 <= _380;
    end
    assign _722 = ~ _612;
    assign _6181 = _612 ? _2337 : _720;
    assign _6183 = _683 ? _2335 : _6181;
    assign _6185 = _490 ? _2335 : _6183;
    assign _381 = _6185;
    always @(posedge _423) begin
        if (_421)
            _720 <= _2335;
        else
            _720 <= _381;
    end
    assign _716 = ~ _403;
    assign _717 = _522 & _716;
    assign _721 = _717 & _720;
    assign _723 = _721 & _722;
    assign _727 = _723 ? _726 : _511;
    assign _715 = _399 == _2648;
    assign _731 = _715 ? _730 : _727;
    assign _738 = _731 == _737;
    assign _739 = ~ _738;
    assign _740 = _713 & _739;
    assign _6196 = _740 ? _6191 : _6195;
    assign _6187 = g_cnt_0 + _6500;
    assign _6188 = g_data_left_0 ? _6187 : g_cnt_0;
    assign _6189 = _713 ? g_cnt_0 : _6188;
    assign _6190 = _1084 ? _6189 : g_cnt_0;
    assign _6191 = _1076 ? _6190 : g_cnt_0;
    assign _6197 = _683 ? _6196 : _6191;
    assign _6199 = _490 ? _2165 : _6197;
    assign _382 = _6199;
    always @(posedge _423) begin
        if (_421)
            g_cnt_0 <= _2165;
        else
            g_cnt_0 <= _382;
    end
    assign g_data_left_0 = g_cnt_0 < _1037;
    assign _1077 = _713 | g_data_left_0;
    assign _1084 = _1077 | _1083;
    assign _6216 = _1084 ? _6215 : g_run_0;
    assign _6217 = _1076 ? _6216 : g_run_0;
    assign _6235 = _683 ? _6234 : _6217;
    assign _6237 = _490 ? _700 : _6235;
    assign _383 = _6237;
    always @(posedge _423) begin
        if (_421)
            g_run_0 <= _700;
        else
            g_run_0 <= _383;
    end
    assign _712 = g_run_0 == _224;
    assign _385 = host_lane0_stuff;
    assign _707 = _385 == _3470;
    assign _708 = ~ _707;
    assign _713 = _708 & _712;
    assign _2300 = ~ _713;
    assign _2301 = _2300 & g_data_left_0;
    assign _2304 = _2301 & _2303;
    assign _679 = ~ _673;
    assign _680 = _676 & _679;
    always @(posedge _423) begin
        if (_421)
            _676 <= _2335;
        else
            _676 <= _673;
    end
    assign _677 = ~ _676;
    assign _669 = _499[7:7];
    assign _668 = _499[6:6];
    assign _667 = _499[5:5];
    assign _666 = _499[4:4];
    assign _665 = _499[3:3];
    assign _664 = _499[2:2];
    assign _663 = _499[1:1];
    assign _662 = _499[0:0];
    assign _387 = host_lane0_clk_pin;
    always @* begin
        case (_387)
        0:
            _670 <= _662;
        1:
            _670 <= _663;
        2:
            _670 <= _664;
        3:
            _670 <= _665;
        4:
            _670 <= _666;
        5:
            _670 <= _667;
        6:
            _670 <= _668;
        default:
            _670 <= _669;
        endcase
    end
    always @(posedge _423) begin
        if (_421)
            _673 <= _2335;
        else
            _673 <= _670;
    end
    assign _678 = _673 & _677;
    assign _389 = host_lane0_clk_edge;
    assign _681 = _389 ? _680 : _678;
    assign _1072 = g_ph_0 == _2165;
    assign _637 = _612 & _636;
    assign _638 = _637 & g_hoff_0;
    assign _1069 = ~ _638;
    assign _1068 = ~ _632;
    assign _1070 = _1068 & _1069;
    assign _1073 = _1070 & _1072;
    assign _1074 = _525 ? vdd : _1073;
    assign _1075 = _403 ? _681 : _1074;
    assign _1066 = ~ _408;
    assign _1065 = _495 | _1064;
    assign _1067 = _1065 & _1066;
    assign _1076 = _1067 & _1075;
    assign _2305 = _1076 & _2304;
    assign _2311 = _2305 & _2310;
    assign _6238 = ~ _408;
    assign _6239 = _410 & _6238;
    assign _6240 = _6239 & _2311;
    assign _6244 = _6240 ? _2335 : _6242;
    assign _6246 = _5034 ? _2335 : _6244;
    assign _6248 = _5032 ? _2335 : _6246;
    assign _390 = _6248;
    always @(posedge _423) begin
        if (_421)
            _4821 <= _2335;
        else
            _4821 <= _390;
    end
    assign _6250 = _4821 | _6249;
    assign _391 = _6250;
    assign _1061 = ~ _408;
    assign _1062 = _410 & _1061;
    assign _1063 = _520 & _1062;
    assign _1064 = _1063 & _391;
    assign _4935 = _520 & _518;
    assign _4934 = _495 | _528;
    assign _4936 = _4934 | _4935;
    assign _4937 = _4936 | _1064;
    assign _4939 = _4937 & _4938;
    assign _6261 = _4939 ? _6260 : g_ph_0;
    assign _6263 = _490 ? _2165 : _6261;
    assign _392 = _6263;
    always @(posedge _423) begin
        if (_421)
            g_ph_0 <= _2165;
        else
            g_ph_0 <= _392;
    end
    assign _633 = g_ph_0 < _618;
    assign _562 = _554[7:7];
    assign _561 = _554[6:6];
    assign _560 = _554[5:5];
    assign _559 = _554[4:4];
    assign _558 = _554[3:3];
    assign _557 = _554[2:2];
    assign _556 = _554[1:1];
    assign _394 = pins_hn;
    always @(posedge _423) begin
        if (_421)
            _554 <= _463;
        else
            _554 <= _394;
    end
    assign _555 = _554[0:0];
    always @* begin
        case (_401)
        0:
            _563 <= _555;
        1:
            _563 <= _556;
        2:
            _563 <= _557;
        3:
            _563 <= _558;
        4:
            _563 <= _559;
        5:
            _563 <= _560;
        6:
            _563 <= _561;
        default:
            _563 <= _562;
        endcase
    end
    always @(posedge _423) begin
        if (_421)
            _566 <= _2335;
        else
            _566 <= _563;
    end
    assign _567 = _566 == _511;
    assign _587 = ~ g_hoff_0;
    assign _588 = _587 & _567;
    assign _636 = _588 ? _635 : _633;
    assign _627 = _592[17:0];
    assign _625 = _592[18:18];
    assign _626 = ~ _625;
    assign _628 = { _626,
                    _627 };
    assign _623 = _620[17:0];
    assign _614 = _397[15:1];
    assign _615 = { _2335,
                    _614 };
    always @(posedge _423) begin
        if (_421)
            _618 <= _2165;
        else
            _618 <= _615;
    end
    assign gnd = 1'b0;
    assign _620 = { gnd,
                    _618,
                    _2648 };
    assign _621 = _620[18:18];
    assign _622 = ~ _621;
    assign _624 = { _622,
                    _623 };
    assign _629 = _624 < _628;
    assign _6264 = _629 | _636;
    assign _6265 = _612 & _6264;
    assign _6270 = _6265 ? _6269 : _6268;
    assign _6272 = _490 ? _2335 : _6270;
    assign _395 = _6272;
    always @(posedge _423) begin
        if (_421)
            g_hoff_0 <= _2335;
        else
            g_hoff_0 <= _395;
    end
    assign _569 = g_hoff_0 & _568;
    assign _586 = _569 ? _585 : _584;
    assign _592 = { _586,
                    _591,
                    vdd };
    assign _593 = _592[18:18];
    assign _594 = ~ _593;
    assign _596 = { _594,
                    _595 };
    assign _547 = _544[17:0];
    assign _540 = { _700,
                    _397 };
    assign _397 = host_lane0_div_int;
    assign _533 = _397[15:1];
    assign _534 = { _2335,
                    _533 };
    assign _535 = { _700,
                    _534 };
    assign _536 = _535[16:0];
    assign _538 = { _536,
                    _3470 };
    assign _541 = _538 - _540;
    always @(posedge _423) begin
        if (_421)
            _544 <= _604;
        else
            _544 <= _541;
    end
    assign _545 = _544[18:18];
    assign _546 = ~ _545;
    assign _548 = { _546,
                    _547 };
    assign _597 = _548 < _596;
    assign _611 = _597 & _610;
    assign _528 = g_mode_0 == _2564;
    assign _529 = _495 | _528;
    assign _526 = _518 & _522;
    assign _530 = _526 & _529;
    assign _612 = _530 & _611;
    assign _630 = _612 & _629;
    assign _632 = _630 & _631;
    assign _658 = _632 ? _657 : _656;
    assign _399 = host_lane0_code;
    assign _522 = _399 == _2649;
    assign _523 = ~ _522;
    assign _524 = _520 | _523;
    assign _517 = ~ _403;
    always @(posedge _423) begin
        if (_421)
            _514 <= _2335;
        else
            _514 <= _511;
    end
    assign _507 = _499[7:7];
    assign _506 = _499[6:6];
    assign _505 = _499[5:5];
    assign _504 = _499[4:4];
    assign _503 = _499[3:3];
    assign _502 = _499[2:2];
    assign _501 = _499[1:1];
    assign _500 = _499[0:0];
    assign _401 = host_lane0_data_pin;
    always @* begin
        case (_401)
        0:
            _508 <= _500;
        1:
            _508 <= _501;
        2:
            _508 <= _502;
        3:
            _508 <= _503;
        4:
            _508 <= _504;
        5:
            _508 <= _505;
        6:
            _508 <= _506;
        default:
            _508 <= _507;
        endcase
    end
    always @(posedge _423) begin
        if (_421)
            _511 <= _2335;
        else
            _511 <= _508;
    end
    assign _515 = _511 ^ _514;
    assign _516 = _408 & _515;
    assign _518 = _516 & _517;
    assign _525 = _518 & _524;
    assign _661 = _525 ? _660 : _658;
    assign _403 = host_lane0_clk_pin_en;
    assign _682 = _403 ? _681 : _661;
    assign _495 = g_mode_0 == _2649;
    assign _496 = _495 & _408;
    assign _683 = _496 & _682;
    assign _6334 = _683 ? _6333 : _6282;
    assign _1059 = _405 == _702;
    assign _6336 = _1059 ? _3470 : _6334;
    assign _6105 = _405 == _2403;
    assign _6343 = _6105 ? _6342 : _6336;
    assign _490 = _405 == _741;
    assign _6350 = _490 ? _6349 : _6343;
    assign _487 = _405 == _703;
    assign _488 = _487 | _430;
    assign _6352 = _488 ? _3470 : _6350;
    assign _404 = _6352;
    always @(posedge _423) begin
        if (_421)
            g_mode_0 <= _3470;
        else
            g_mode_0 <= _404;
    end
    assign _520 = g_mode_0 == _2648;
    assign _2348 = _520 | _495;
    assign _5034 = _405 == _741;
    assign _6359 = _5034 ? _2337 : _4816;
    assign _5030 = _405 == _703;
    assign _3595 = _1734[90:88];
    assign _3569 = _1728[90:88];
    assign _3543 = _1722[90:88];
    assign _3517 = _1284[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3517;
        1:
            f_w_tx_pin <= _3543;
        2:
            f_w_tx_pin <= _3569;
        default:
            f_w_tx_pin <= _3595;
        endcase
    end
    assign _1734 = _1283[511:400];
    assign _3513 = _1734[87:87];
    assign _1728 = _1283[399:288];
    assign _3512 = _1728[87:87];
    assign _3511 = _1722[87:87];
    assign _3510 = _1284[87:87];
    always @* begin
        case (f_winner)
        0:
            _3514 <= _3510;
        1:
            _3514 <= _3511;
        2:
            _3514 <= _3512;
        default:
            _3514 <= _3513;
        endcase
    end
    assign _6353 = ~ _3514;
    assign _6354 = _2182 & _6353;
    assign _6357 = _6354 ? f_w_tx_pin : _700;
    assign _405 = _6357;
    assign _5028 = _405 == _702;
    assign _5031 = _5028 | _5030;
    assign _5032 = _5031 | _430;
    assign _6361 = _5032 ? _2335 : _6359;
    assign _406 = _6361;
    always @(posedge _423) begin
        if (_421)
            _4816 <= _2335;
        else
            _4816 <= _406;
    end
    assign _408 = host_lane0_dir;
    assign _4812 = ~ _408;
    assign _410 = host_pkt0_en;
    assign _4813 = _410 & _4812;
    assign _4817 = _4813 & _4816;
    assign _4818 = _4817 & _2348;
    assign _4823 = _4818 & _4822;
    assign _4828 = _4823 & _4827;
    assign f_pkt_tx_req0 = _4828 & _2505;
    assign _5035 = f_pkt_tx_req0 | _4831;
    assign _4810 = ~ _2453;
    assign _2457 = f_fetch_rd | f_sweeping;
    assign _2461 = _2457 | f_store_we;
    assign _4809 = ~ _2461;
    assign _4811 = _4809 & _4810;
    assign f_pkt_g0 = _4811 & _5035;
    assign _6362 = f_pkt_g0 & _4831;
    assign _6364 = _6362 | _6363;
    assign _6366 = _6364 | _6365;
    assign _412 = host_spec_locs_we;
    assign f_spec_we = _412 & _2352;
    assign _6368 = f_spec_we ? _2335 : _6366;
    assign _413 = _6368;
    always @(posedge _423) begin
        if (_421)
            _2453 <= _2335;
        else
            _2453 <= _413;
    end
    assign f_rmw_go = _2453 & _2462;
    assign _5207 = f_rmw_go ? _5206 : _5205;
    assign _6369 = _5207[11:4];
    assign _2459 = ~ f_sweeping;
    assign _415 = host_rec_we;
    assign _2458 = _415 & _2352;
    assign f_store_we = _2458 & _2459;
    assign _6370 = f_store_we ? _201 : _6369;
    assign _6372 = f_sweeping ? _6371 : _6370;
    assign _2455 = f_beat < _703;
    assign f_fetch_rd = f_in_fetch & _2455;
    assign _6375 = f_fetch_rd ? _6374 : _6372;
    assign _6461 = _6460[_6375];
    always @(posedge _423) begin
        if (_6467)
            _6468 <= _6461;
    end
    assign _416 = _6468;
    assign _1328 = f_beat == _703;
    assign _1329 = f_in_fetch & _1328;
    assign _1330 = _1329 ? _416 : _1273;
    assign _1343 = { _1330,
                     _1334,
                     _1338,
                     _1342 };
    assign _1344 = _1343[175:64];
    assign _1348 = _1344[23:16];
    assign _1349 = _1348[7:7];
    assign _1388 = _1349 ? _1387 : _700;
    assign _1415 = _1388 < _1414;
    assign _1416 = _1415 ? _1414 : _1388;
    assign _1471 = _1416 < _1470;
    assign _1472 = _1471 ? _1470 : _1416;
    assign _1583 = _1472 < _1582;
    assign _1584 = _1583 ? _1582 : _1472;
    always @(posedge _423) begin
        if (_421)
            f_adjage0 <= _700;
        else
            f_adjage0 <= _1584;
    end
    always @* begin
        case (f_winner)
        0:
            _4682 <= f_adjage0;
        1:
            _4682 <= f_adjage1;
        2:
            _4682 <= f_adjage2;
        default:
            _4682 <= f_adjage3;
        endcase
    end
    assign _4684 = f_entry_now ? _700 : _4682;
    assign _6483 = { _2619,
                     _4684 };
    assign _6480 = _1319 + _6500;
    assign _6476 = _1319 == _2601;
    assign _6477 = ~ _6476;
    assign _1377 = 9'b111111111;
    assign _1378 = _1370 == _1377;
    assign _1375 = 6'b111111;
    assign _1374 = _1370[5:0];
    assign _1376 = _1374 == _1375;
    assign _6469 = 9'b000000001;
    assign _6470 = _1370 + _6469;
    assign _6472 = _2430 ? _4148 : _6470;
    assign _417 = _6472;
    always @(posedge _423) begin
        if (_421)
            _1370 <= _4148;
        else
            _1370 <= _417;
    end
    assign _1371 = _1370[2:0];
    assign _1373 = _1371 == _2397;
    assign _1367 = _1366[63:62];
    always @* begin
        case (_1367)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _1373;
        2:
            f_tick <= _1376;
        default:
            f_tick <= _1378;
        endcase
    end
    assign _6478 = f_tick & _6477;
    assign _6481 = _6478 ? _6480 : _1319;
    assign _6473 = f_a_rst[1:1];
    assign _6474 = f_act_en & _6473;
    assign _6484 = _6474 ? _6483 : _6481;
    assign _6486 = _2430 ? _2165 : _6484;
    assign _418 = _6486;
    always @(posedge _423) begin
        if (_421)
            _1319 <= _2165;
        else
            _1319 <= _418;
    end
    assign _1766 = _1722[25:24];
    always @* begin
        case (_1766)
        0:
            _1767 <= f_clk0;
        1:
            _1767 <= _1319;
        2:
            _1767 <= _1322;
        default:
            _1767 <= _1322;
        endcase
    end
    assign _1769 = _1767 == _2601;
    assign _1837 = _1769 ? _1836 : _1833;
    always @(posedge _423) begin
        if (_421)
            _1304 <= _463;
        else
            _1304 <= _1288;
    end
    assign f_chg_now = _1288 ^ _1304;
    assign _6488 = _1260 == _2649;
    assign _6490 = _6488 ? _463 : f_changed;
    assign _6487 = _1260 == _2648;
    assign _6491 = _6487 ? f_changed_all : _6490;
    assign _6493 = _2430 ? _463 : _6491;
    assign _419 = _6493;
    always @(posedge _423) begin
        if (_421)
            f_changed <= _463;
        else
            f_changed <= _419;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _1760 = f_changed_all & f_chgmask1;
    assign _1762 = _1760 == _463;
    assign _1763 = ~ _1762;
    assign f_chgmask1 = _1722[23:16];
    assign _1759 = f_chgmask1 == _463;
    assign _1764 = _1759 | _1763;
    assign _1753 = _1722[7:0];
    assign _1751 = _1722[15:8];
    assign vdd = 1'b1;
    assign _421 = clear;
    assign _423 = clock;
    assign _425 = pins_in;
    always @(posedge _423) begin
        if (_421)
            _499 <= _463;
        else
            _499 <= _425;
    end
    always @(posedge _423) begin
        if (_421)
            _1288 <= _463;
        else
            _1288 <= _499;
    end
    assign _1752 = _1288 ^ _1751;
    assign _1754 = _1752 & _1753;
    assign _1756 = _1754 == _463;
    assign _1722 = _1283[287:176];
    assign f_valid1 = _1722[111:111];
    assign _1757 = f_valid1 & _1756;
    assign _1765 = _1757 & _1764;
    assign _1838 = _1765 & _1837;
    assign _1848 = _1838 & _1847;
    assign _1887 = _1848 & _1886;
    assign _1888 = f_in_eval & _1887;
    assign _1892 = _1888 & _1891;
    assign f_fire1 = _1892 & _1749;
    assign _2188 = f_fire1 ? _2648 : _2186;
    assign f_winner = f_fire0 ? _3470 : _2188;
    always @* begin
        case (f_winner)
        0:
            _4669 <= _4665;
        1:
            _4669 <= _4666;
        2:
            _4669 <= _4667;
        default:
            _4669 <= _4668;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4670 : _4669;
    assign _6494 = f_a_rst[0:0];
    assign _1267 = f_beat == _703;
    assign f_in_fetch = _1260 == _2648;
    assign f_entry_now = f_in_fetch & _1267;
    assign f_act_en = f_entry_now | _2182;
    assign _6495 = f_act_en & _6494;
    assign _6505 = _6495 ? _6504 : _6502;
    assign _6507 = _2430 ? _2165 : _6505;
    assign _426 = _6507;
    always @(posedge _423) begin
        if (_421)
            f_clk0 <= _2165;
        else
            f_clk0 <= _426;
    end
    assign _2544 = _1366[33:32];
    always @* begin
        case (_2544)
        0:
            _2545 <= f_clk0;
        1:
            _2545 <= _1319;
        2:
            _2545 <= _1322;
        default:
            _2545 <= _1322;
        endcase
    end
    assign _2543 = _1366[49:34];
    assign _2546 = _2543 < _2545;
    assign _1366 = _1283[63:0];
    assign _2541 = _1366[31:31];
    assign _2539 = ~ _2182;
    assign _2540 = f_in_eval & _2539;
    assign _2542 = _2540 & _2541;
    assign _2547 = _2542 & _2546;
    assign _2552 = _2547 & _2551;
    assign _2560 = _2552 | f_unexp_now;
    assign f_viol_now = _2560 | f_amb_now;
    assign _6513 = f_viol_now ? _6512 : f_beat;
    assign _6516 = _2182 ? _6515 : _6513;
    assign _6509 = _1260 == _2649;
    assign _6517 = _6509 ? _6516 : f_beat;
    assign _6508 = _1260 == _2648;
    assign _6520 = _6508 ? _6519 : _6517;
    assign _6522 = _2430 ? _700 : _6520;
    assign _427 = _6522;
    always @(posedge _423) begin
        if (_421)
            f_beat <= _700;
        else
            f_beat <= _427;
    end
    assign _6525 = f_beat == _703;
    assign _6526 = _6525 ? _416 : _1273;
    assign _6523 = _1260 == _2648;
    assign _6527 = _6523 ? _6526 : _1273;
    assign _428 = _6527;
    always @(posedge _423) begin
        if (_421)
            _1273 <= _1272;
        else
            _1273 <= _428;
    end
    assign _1283 = { _1273,
                     _1276,
                     _1279,
                     _1282 };
    assign _1284 = _1283[175:64];
    assign f_valid0 = _1284[111:111];
    assign _1295 = f_valid0 & _1294;
    assign _1312 = _1295 & _1311;
    assign _1609 = _1312 & _1608;
    assign _1660 = _1609 & _1659;
    assign _1707 = _1660 & _1706;
    assign f_in_eval = _1260 == _2649;
    assign _1708 = f_in_eval & _1707;
    assign _1717 = _1708 & _1716;
    assign f_fire0 = _1717 & _1749;
    assign _1894 = f_fire0 | f_fire1;
    assign _2038 = _1894 | f_fire2;
    assign _2182 = _2038 | f_fire3;
    assign _6546 = _2182 ? _6545 : _6543;
    assign _6531 = _1260 == _2564;
    assign _6533 = _6531 ? _3470 : _1260;
    assign _6529 = _1260 == _2649;
    assign _6547 = _6529 ? _6546 : _6533;
    assign _6528 = _1260 == _2648;
    assign _6550 = _6528 ? _6549 : _6547;
    assign _430 = host_stop;
    assign _6552 = _430 ? _3470 : _6550;
    assign _6554 = _2430 ? _2648 : _6552;
    assign _431 = _6554;
    always @(posedge _423) begin
        if (_421)
            _1260 <= _3470;
        else
            _1260 <= _431;
    end
    assign _2352 = _1260 == _3470;
    assign _433 = host_verify;
    assign _3708 = _433 & _2352;
    assign _3710 = _3708 & _3709;
    assign _6556 = _3710 ? _2337 : f_sweeping;
    assign _6566 = f_sweeping ? _6565 : _6556;
    assign _434 = _6566;
    always @(posedge _423) begin
        if (_421)
            f_sweeping <= _2335;
        else
            f_sweeping <= _434;
    end
    assign _6579 = f_sweeping ? _6578 : _6572;
    assign _435 = _6579;
    always @(posedge _423) begin
        if (_421)
            f_image_valid <= _2335;
        else
            f_image_valid <= _435;
    end
    assign _437 = host_start;
    assign _2429 = _437 & f_image_valid;
    assign _2430 = _2429 & _2375;
    assign _6658 = _2430 ? _463 : _6656;
    assign _438 = _6658;
    always @(posedge _423) begin
        if (_421)
            f_pout <= _463;
        else
            f_pout <= _438;
    end
    assign _3633 = f_pout[7:7];
    assign _440 = host_pin_src;
    assign _3629 = _440[23:21];
    always @* begin
        case (_3629)
        0:
            _3640 <= _3633;
        1:
            _3640 <= f_lane0_out;
        2:
            _3640 <= _3634;
        3:
            _3640 <= _3635;
        4:
            _3640 <= _3637;
        5:
            _3640 <= f_lane1_out;
        6:
            _3640 <= _3638;
        default:
            _3640 <= _3639;
        endcase
    end
    assign _3704 = { _3640,
                     _3649,
                     _3658,
                     _3667,
                     _3676,
                     _3685,
                     _3694,
                     _3703 };
    assign _6660 = _3704 & _6659;
    assign pins_out = _6660;
    assign pins_oe = _3707;
    assign st_running = _3483;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2266;
    assign st_accepting = _3482;
    assign st_taken = _3480;
    assign st_taken_edge = _3477;
    assign st_viol = _3474;
    assign st_viol_kind = _3471;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1109;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3466;
    assign st_rx_empty = _3252;
    assign st_vlog_data = _3250;
    assign st_vlog_empty = _2588;
    assign st_cov_rdata = _2700;
    assign st_irq = _2592;
    assign st_halted_viol = _2525;
    assign st_rx_overflow = _2518;
    assign st_vlog_overflow = _2440;
    assign st_cov_overrun = _2433;
    assign st_host_err = _2416;
    assign st_host_err_cause = _2421;
    assign st_lane_active = _2349;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2336;
    assign st_drops = _2286;
    assign st_lane_status = _1023;
    assign st_pkt_busy = _211;
    assign st_pkt_rdata = _464;
    assign st_pkt_cnt = _458;
    assign st_cnt = _451;
    assign st_crc = _448;
    assign st_spec_locs = _445;

endmodule
