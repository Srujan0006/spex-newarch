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
    host_rx_map,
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
    input [6:0] host_match_addr;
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
    input [39:0] host_rx_map;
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

    wire [23:0] _463;
    wire [7:0] _468;
    wire [7:0] _490;
    wire [7:0] _5;
    reg [7:0] _469;
    wire [2:0] _701;
    wire [2:0] _742;
    wire [2:0] _743;
    wire [2:0] _704;
    wire [2:0] _703;
    wire [2:0] _705;
    wire [2:0] _706;
    wire [2:0] _744;
    wire [2:0] _746;
    wire [2:0] _748;
    wire [2:0] _8;
    reg [2:0] _702;
    wire [7:0] _1019;
    wire [2:0] _994;
    wire [2:0] _956;
    wire [2:0] _957;
    wire [2:0] _995;
    wire [2:0] _997;
    wire [2:0] _999;
    wire [2:0] _9;
    reg [2:0] _953;
    wire [7:0] _1009;
    wire [15:0] _1020;
    wire [7:0] _1129;
    wire [7:0] _1130;
    wire [7:0] _1125;
    wire _1126;
    wire _1127;
    wire _1118;
    wire _1115;
    wire _1116;
    wire _1112;
    wire _1109;
    wire _1110;
    wire _1111;
    wire _1113;
    wire _1117;
    wire _1119;
    wire _1108;
    wire _1120;
    wire _1121;
    wire _1128;
    wire [7:0] _1131;
    wire [7:0] _1133;
    wire [7:0] _11;
    reg [7:0] _1124;
    wire [7:0] _1248;
    wire _1244;
    wire _1245;
    wire _1236;
    wire _1233;
    wire _1234;
    wire _1230;
    wire _1227;
    wire _1228;
    wire _1229;
    wire _1231;
    wire _1235;
    wire _1237;
    wire _1107;
    wire _1225;
    wire _1226;
    wire _1238;
    wire _1239;
    wire _1246;
    wire [7:0] _1249;
    wire [7:0] _1251;
    wire [7:0] _12;
    reg [7:0] _1242;
    wire [7:0] _2280;
    wire _2276;
    wire _2277;
    wire _2270;
    wire _2271;
    wire _2278;
    wire [7:0] _2281;
    wire [7:0] _2283;
    wire [7:0] _13;
    reg [7:0] _2274;
    wire [7:0] _2295;
    wire _2291;
    wire _2292;
    wire _2293;
    wire [7:0] _2296;
    wire [7:0] _2298;
    wire [7:0] _14;
    reg [7:0] _2289;
    wire [7:0] _2322;
    wire _2318;
    wire _2319;
    wire _2320;
    wire [7:0] _2323;
    wire _16;
    wire [7:0] _2325;
    wire [7:0] _17;
    reg [7:0] _2316;
    wire [39:0] _2326;
    wire _2375;
    wire _2377;
    wire _2339;
    wire _2373;
    wire _2378;
    wire _2380;
    wire _19;
    reg _2376;
    wire [1:0] _2389;
    wire [2:0] _2462;
    wire [2:0] _2464;
    wire [2:0] _24;
    reg [2:0] _2461;
    wire _2457;
    wire [2:0] _2447;
    wire [2:0] _2443;
    wire [2:0] _2444;
    wire [2:0] _2448;
    wire [2:0] _2439;
    wire [2:0] _2438;
    wire [2:0] _2440;
    wire [2:0] _2437;
    wire [2:0] _2441;
    wire [2:0] _2449;
    wire _2425;
    wire _2421;
    wire _2422;
    wire _2423;
    wire _2424;
    wire _2426;
    wire _2434;
    wire _2416;
    wire _2417;
    wire _2418;
    wire _2408;
    wire _2409;
    wire [1:0] _27;
    wire _2406;
    wire _2407;
    wire _2410;
    wire _2419;
    wire _2402;
    wire _2398;
    wire _2403;
    wire _2396;
    wire _29;
    wire _2395;
    wire _2397;
    wire _2404;
    wire _2393;
    wire _2390;
    wire _2394;
    wire _2405;
    wire _2420;
    wire _2435;
    wire [2:0] _2450;
    wire _2452;
    wire _2453;
    wire _2458;
    wire _2466;
    wire _31;
    wire _2468;
    wire _32;
    reg _2456;
    wire _2311;
    wire _2312;
    wire _2303;
    wire _2313;
    wire _2475;
    wire _2477;
    wire _34;
    reg _2473;
    wire _2286;
    wire _2482;
    wire _2484;
    wire _36;
    reg _2480;
    wire _2523;
    wire f_pkt_drop1;
    wire _38;
    wire _2547;
    wire f_pkt_drop0;
    wire _39;
    wire _2554;
    wire _2552;
    wire _2268;
    wire _2261;
    wire _2269;
    wire _1223;
    wire _1219;
    wire _1224;
    wire _2549;
    wire _40;
    wire _2550;
    wire _2551;
    wire _2553;
    wire _2555;
    wire _2560;
    wire _2562;
    wire _41;
    reg _2558;
    wire _2566;
    wire _2567;
    wire _2572;
    wire _45;
    wire _2574;
    wire _2576;
    wire _46;
    reg _2570;
    wire _2605;
    wire _2607;
    wire _2603;
    wire _2609;
    wire _2610;
    wire _2611;
    wire _2578;
    wire _2612;
    wire _2614;
    wire _47;
    reg _2565;
    wire _2629;
    wire [4:0] _49;
    wire [5:0] _2622;
    wire _2623;
    wire _2624;
    wire _51;
    wire _2625;
    wire [4:0] _2617;
    wire [4:0] _2615;
    wire [4:0] _53;
    wire _2616;
    wire [4:0] _2618;
    wire [5:0] _2619;
    wire _2620;
    wire _2621;
    wire _2626;
    wire _2630;
    wire _2631;
    wire _2632;
    wire _2734;
    wire _2733;
    wire _2735;
    wire [31:0] _2732;
    wire _2726;
    wire _2724;
    wire _2722;
    wire _56;
    wire _2721;
    wire _2723;
    wire _2725;
    wire f_host_cov_we;
    wire _2728;
    wire [11:0] _2715;
    wire _2712;
    wire _2713;
    wire [11:0] _2714;
    wire _2716;
    wire [11:0] _2717;
    wire [11:0] _2718;
    wire [11:0] _2704;
    wire [11:0] _2665;
    wire [11:0] _2662;
    wire [12:0] _2659;
    wire [9:0] _2656;
    wire [12:0] _2657;
    wire [12:0] _2658;
    reg [2:0] _2633;
    wire [2:0] _57;
    reg [2:0] _2653;
    wire [12:0] _2654;
    wire [12:0] _2639;
    wire [12:0] _2638;
    wire [15:0] _2634;
    wire _2637;
    wire [12:0] _2640;
    wire [12:0] _58;
    reg [12:0] _2649;
    wire _2655;
    wire [12:0] _2660;
    wire [12:0] _2646;
    wire _2661;
    wire [11:0] _2664;
    wire [15:0] _2641;
    wire _2642;
    wire _59;
    reg _2645;
    wire [11:0] _2666;
    wire [11:0] _60;
    reg [11:0] _2705;
    wire [11:0] _2669;
    reg [1:0] _2635;
    reg [15:0] _2636;
    wire [15:0] _2667;
    wire _2668;
    wire [11:0] _2671;
    wire [11:0] _61;
    reg [11:0] _2702;
    wire _2706;
    wire _2707;
    wire [11:0] _2708;
    wire [11:0] _2699;
    wire _2709;
    wire [11:0] _2710;
    wire _2698;
    wire [11:0] _2711;
    wire [7:0] _2694;
    wire [1:0] _2689;
    wire [1:0] _2688;
    wire _2673;
    wire _2672;
    wire _2674;
    wire _62;
    reg _2687;
    wire [1:0] _2690;
    wire [6:0] _2684;
    wire [8:0] _2691;
    wire [7:0] _2682;
    wire [8:0] _2683;
    wire [8:0] _2692;
    wire _2693;
    wire [7:0] _2696;
    wire [31:0] _2719;
    wire [31:0] _64;
    wire [31:0] _2720;
    reg [31:0] _2729[0:255];
    wire [7:0] _65;
    reg [7:0] _2680;
    wire [7:0] _2307;
    wire [7:0] _66;
    reg [7:0] _2310;
    wire [7:0] _68;
    wire [7:0] _2677;
    wire _2675;
    wire _70;
    wire _2299;
    wire _2676;
    wire _71;
    reg _2302;
    wire _72;
    reg _2401;
    wire [7:0] _2681;
    wire [31:0] _2730;
    reg [31:0] _2736;
    wire [31:0] _73;
    wire _2737;
    wire _2738;
    wire [31:0] _2740;
    wire _3288;
    wire _3289;
    wire [47:0] _3286;
    reg [47:0] _3290;
    wire _3282;
    wire _3283;
    reg [47:0] _3284;
    wire _3276;
    wire _3277;
    reg [47:0] _3278;
    wire _3270;
    wire _3271;
    reg [47:0] _3272;
    wire _3264;
    wire _3265;
    reg [47:0] _3266;
    wire _3258;
    wire _3259;
    reg [47:0] _3260;
    wire _3252;
    wire _3253;
    reg [47:0] _3254;
    wire [2:0] _2747;
    wire [2:0] _2748;
    wire [2:0] _76;
    reg [2:0] _2745;
    wire _3246;
    wire _3247;
    wire [2:0] _3216;
    wire [28:0] _2756;
    wire [28:0] _2758;
    wire [28:0] _2759;
    wire [2:0] _2752;
    wire _2754;
    wire [28:0] _2760;
    wire [28:0] _77;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3213;
    wire [2:0] _2778;
    wire _2774;
    wire _2775;
    wire _2772;
    wire _2776;
    wire [2:0] _2779;
    wire _2769;
    wire _2770;
    wire _2767;
    wire _2766;
    wire _2768;
    wire _2771;
    wire [2:0] _2781;
    wire _2762;
    wire [2:0] _2782;
    wire [2:0] _78;
    reg [2:0] _2765;
    wire _3204;
    wire [2:0] _3206;
    wire [2:0] _2799;
    wire _2795;
    wire _2796;
    wire _2793;
    wire _2797;
    wire [2:0] _2800;
    wire _2790;
    wire _2791;
    wire _2788;
    wire _2787;
    wire _2789;
    wire _2792;
    wire [2:0] _2802;
    wire _2783;
    wire [2:0] _2803;
    wire [2:0] _79;
    reg [2:0] _2786;
    wire _3201;
    wire [2:0] _3203;
    wire [2:0] _3207;
    wire [2:0] _2820;
    wire _2816;
    wire _2817;
    wire _2814;
    wire _2818;
    wire [2:0] _2821;
    wire _2811;
    wire _2812;
    wire _2809;
    wire _2808;
    wire _2810;
    wire _2813;
    wire [2:0] _2823;
    wire _2804;
    wire [2:0] _2824;
    wire [2:0] _80;
    reg [2:0] _2807;
    wire _3197;
    wire [2:0] _3199;
    wire [2:0] _2841;
    wire _2837;
    wire _2838;
    wire _2835;
    wire _2839;
    wire [2:0] _2842;
    wire _2832;
    wire _2833;
    wire _2830;
    wire _2829;
    wire _2831;
    wire _2834;
    wire [2:0] _2844;
    wire _2825;
    wire [2:0] _2845;
    wire [2:0] _81;
    reg [2:0] _2828;
    wire _3194;
    wire [2:0] _3196;
    wire [2:0] _3200;
    wire [2:0] _3208;
    wire [2:0] _2862;
    wire _2858;
    wire _2859;
    wire _2856;
    wire _2860;
    wire [2:0] _2863;
    wire _2853;
    wire _2854;
    wire _2851;
    wire _2850;
    wire _2852;
    wire _2855;
    wire [2:0] _2865;
    wire _2846;
    wire [2:0] _2866;
    wire [2:0] _82;
    reg [2:0] _2849;
    wire _3189;
    wire [2:0] _3191;
    wire [2:0] _2883;
    wire _2879;
    wire _2880;
    wire _2877;
    wire _2881;
    wire [2:0] _2884;
    wire _2874;
    wire _2875;
    wire _2872;
    wire _2871;
    wire _2873;
    wire _2876;
    wire [2:0] _2886;
    wire _2867;
    wire [2:0] _2887;
    wire [2:0] _83;
    reg [2:0] _2870;
    wire _3186;
    wire [2:0] _3188;
    wire [2:0] _3192;
    wire [2:0] _2904;
    wire _2900;
    wire _2901;
    wire _2898;
    wire _2902;
    wire [2:0] _2905;
    wire _2895;
    wire _2896;
    wire _2893;
    wire _2892;
    wire _2894;
    wire _2897;
    wire [2:0] _2907;
    wire _2888;
    wire [2:0] _2908;
    wire [2:0] _84;
    reg [2:0] _2891;
    wire _3182;
    wire [2:0] _3184;
    wire [2:0] _2925;
    wire _2921;
    wire _2922;
    wire _2919;
    wire _2923;
    wire [2:0] _2926;
    wire _2916;
    wire _2917;
    wire _2914;
    wire _2913;
    wire _2915;
    wire _2918;
    wire [2:0] _2928;
    wire _2909;
    wire [2:0] _2929;
    wire [2:0] _85;
    reg [2:0] _2912;
    wire _3179;
    wire [2:0] _3181;
    wire [2:0] _3185;
    wire [2:0] _3193;
    wire [2:0] _3209;
    wire _3174;
    wire _3173;
    wire _3175;
    wire _3171;
    wire _3170;
    wire _3172;
    wire _3176;
    wire _3167;
    wire _3166;
    wire _3168;
    wire _3164;
    wire _3163;
    wire _3165;
    wire _3169;
    wire _3177;
    wire [2:0] _3210;
    wire [2:0] _2947;
    wire _2943;
    wire _2944;
    wire _2941;
    wire _2945;
    wire [2:0] _2948;
    wire _2938;
    wire _2939;
    wire _2937;
    wire _2940;
    wire [2:0] _2950;
    wire _2931;
    wire [2:0] _2936;
    wire _2930;
    wire [2:0] _2951;
    wire [2:0] _86;
    reg [2:0] _2934;
    wire _3152;
    wire _3151;
    wire _3153;
    wire [2:0] _3155;
    wire [2:0] _2969;
    wire _2965;
    wire _2966;
    wire _2963;
    wire _2967;
    wire [2:0] _2970;
    wire _2960;
    wire _2961;
    wire _2959;
    wire _2962;
    wire [2:0] _2972;
    wire _2953;
    wire [2:0] _2958;
    wire _2952;
    wire [2:0] _2973;
    wire [2:0] _87;
    reg [2:0] _2956;
    wire _3147;
    wire _3146;
    wire _3148;
    wire [2:0] _3150;
    wire _3156;
    wire [2:0] _3157;
    wire [2:0] _2991;
    wire _2987;
    wire _2988;
    wire _2985;
    wire _2989;
    wire [2:0] _2992;
    wire _2982;
    wire _2983;
    wire _2981;
    wire _2984;
    wire [2:0] _2994;
    wire _2975;
    wire [2:0] _2980;
    wire _2974;
    wire [2:0] _2995;
    wire [2:0] _88;
    reg [2:0] _2978;
    wire _3140;
    wire _3139;
    wire _3141;
    wire [2:0] _3143;
    wire [2:0] _3013;
    wire _3009;
    wire _3010;
    wire _3007;
    wire _3011;
    wire [2:0] _3014;
    wire _3004;
    wire _3005;
    wire _3003;
    wire _3006;
    wire [2:0] _3016;
    wire _2997;
    wire [2:0] _3002;
    wire _2996;
    wire [2:0] _3017;
    wire [2:0] _89;
    reg [2:0] _3000;
    wire _3135;
    wire _3134;
    wire _3136;
    wire [2:0] _3138;
    wire _3144;
    wire [2:0] _3145;
    wire _3158;
    wire [2:0] _3159;
    wire [2:0] _3035;
    wire _3031;
    wire _3032;
    wire _3029;
    wire _3033;
    wire [2:0] _3036;
    wire _3026;
    wire _3027;
    wire _3025;
    wire _3028;
    wire [2:0] _3038;
    wire _3019;
    wire [2:0] _3024;
    wire _3018;
    wire [2:0] _3039;
    wire [2:0] _90;
    reg [2:0] _3022;
    wire _3126;
    wire _3125;
    wire _3127;
    wire [2:0] _3129;
    wire [2:0] _3057;
    wire _3053;
    wire _3054;
    wire _3051;
    wire _3055;
    wire [2:0] _3058;
    wire _3048;
    wire _3049;
    wire _3047;
    wire _3050;
    wire [2:0] _3060;
    wire _3041;
    wire [2:0] _3046;
    wire _3040;
    wire [2:0] _3061;
    wire [2:0] _91;
    reg [2:0] _3044;
    wire _3121;
    wire _3120;
    wire _3122;
    wire [2:0] _3124;
    wire _3130;
    wire [2:0] _3131;
    wire [2:0] _3079;
    wire _3075;
    wire _3076;
    wire _3073;
    wire _3077;
    wire [2:0] _3080;
    wire _3070;
    wire _3071;
    wire _3069;
    wire _3072;
    wire [2:0] _3082;
    wire _3063;
    wire [2:0] _3068;
    wire _3062;
    wire [2:0] _3083;
    wire [2:0] _92;
    reg [2:0] _3066;
    wire _3114;
    wire _3113;
    wire _3115;
    wire [2:0] _3117;
    wire [2:0] _3101;
    wire _3097;
    wire _3098;
    wire _3095;
    wire _3099;
    wire [2:0] _3102;
    wire _3092;
    wire _3093;
    wire _3091;
    wire _3094;
    wire [2:0] _3104;
    wire _3085;
    wire [2:0] _3090;
    wire _3084;
    wire [2:0] _3105;
    wire [2:0] _93;
    reg [2:0] _3088;
    wire _3109;
    wire _3108;
    wire _3110;
    wire [2:0] _3112;
    wire _3118;
    wire [2:0] _3119;
    wire _3132;
    wire [2:0] _3133;
    wire _3160;
    wire [2:0] _3161;
    wire [2:0] _3162;
    wire [2:0] _3211;
    wire [2:0] _3106;
    wire _3212;
    wire [28:0] _3215;
    wire [31:0] _3217;
    wire [47:0] _3221;
    reg [47:0] _3224;
    wire [47:0] _94;
    reg [47:0] _3248;
    wire [2:0] _3241;
    wire [3:0] _2627;
    wire [3:0] _3230;
    wire [3:0] _3231;
    wire [3:0] _3229;
    wire [3:0] _3232;
    wire [3:0] _2284;
    wire _2285;
    wire _2741;
    wire _2742;
    wire _3227;
    wire [3:0] _3233;
    reg [3:0] _3236;
    wire [3:0] _95;
    wire _2628;
    wire _3225;
    wire _97;
    wire _3226;
    wire [2:0] _3242;
    wire [2:0] _98;
    reg [2:0] _3239;
    reg [47:0] _3291;
    wire [4:0] _3503;
    wire _3504;
    wire _3505;
    reg [7:0] _3506;
    wire [4:0] _3497;
    wire _3498;
    wire _3499;
    reg [7:0] _3500;
    wire [4:0] _3491;
    wire _3492;
    wire _3493;
    reg [7:0] _3494;
    wire [4:0] _3485;
    wire _3486;
    wire _3487;
    reg [7:0] _3488;
    wire [4:0] _3479;
    wire _3480;
    wire _3481;
    reg [7:0] _3482;
    wire [4:0] _3473;
    wire _3474;
    wire _3475;
    reg [7:0] _3476;
    wire [4:0] _3467;
    wire _3468;
    wire _3469;
    reg [7:0] _3470;
    wire [4:0] _3461;
    wire _3462;
    wire _3463;
    reg [7:0] _3464;
    wire [4:0] _3455;
    wire _3456;
    wire _3457;
    reg [7:0] _3458;
    wire [4:0] _3449;
    wire _3450;
    wire _3451;
    reg [7:0] _3452;
    wire [4:0] _3443;
    wire _3444;
    wire _3445;
    reg [7:0] _3446;
    wire [4:0] _3437;
    wire _3438;
    wire _3439;
    reg [7:0] _3440;
    wire [4:0] _3431;
    wire _3432;
    wire _3433;
    reg [7:0] _3434;
    wire [4:0] _3425;
    wire _3426;
    wire _3427;
    reg [7:0] _3428;
    wire [4:0] _3419;
    wire _3420;
    wire _3421;
    reg [7:0] _3422;
    wire [4:0] _3413;
    wire _3414;
    wire _3415;
    reg [7:0] _3416;
    wire [4:0] _3407;
    wire _3408;
    wire _3409;
    reg [7:0] _3410;
    wire [4:0] _3401;
    wire _3402;
    wire _3403;
    reg [7:0] _3404;
    wire [4:0] _3395;
    wire _3396;
    wire _3397;
    reg [7:0] _3398;
    wire [4:0] _3389;
    wire _3390;
    wire _3391;
    reg [7:0] _3392;
    wire [4:0] _3383;
    wire _3384;
    wire _3385;
    reg [7:0] _3386;
    wire [4:0] _3377;
    wire _3378;
    wire _3379;
    reg [7:0] _3380;
    wire [4:0] _3371;
    wire _3372;
    wire _3373;
    reg [7:0] _3374;
    wire [4:0] _3365;
    wire _3366;
    wire _3367;
    reg [7:0] _3368;
    wire [4:0] _3359;
    wire _3360;
    wire _3361;
    reg [7:0] _3362;
    wire [4:0] _3353;
    wire _3354;
    wire _3355;
    reg [7:0] _3356;
    wire [4:0] _3347;
    wire _3348;
    wire _3349;
    reg [7:0] _3350;
    wire [4:0] _3341;
    wire _3342;
    wire _3343;
    reg [7:0] _3344;
    wire [4:0] _3335;
    wire _3336;
    wire _3337;
    reg [7:0] _3338;
    wire [4:0] _3329;
    wire _3330;
    wire _3331;
    reg [7:0] _3332;
    wire _3324;
    wire _3325;
    reg [7:0] _3326;
    wire [4:0] _3304;
    wire [4:0] _3305;
    wire [4:0] _3299;
    wire [4:0] _3300;
    wire [4:0] _3306;
    reg [4:0] _3309;
    wire [4:0] _101;
    wire _3318;
    wire _3319;
    reg [7:0] _3320;
    wire [4:0] _3313;
    wire [4:0] _3314;
    wire [4:0] _102;
    reg [4:0] _3303;
    reg [7:0] _3507;
    wire [31:0] _3508;
    wire [31:0] _3509;
    wire [31:0] _106;
    reg [31:0] ts_reg;
    wire [1:0] _3511;
    wire [1:0] _3218;
    wire [1:0] _3220;
    reg [1:0] _3512;
    reg _3515;
    reg [1:0] _3518;
    reg _3521;
    wire _3522;
    wire _3523;
    wire _3524;
    wire [7:0] _3671;
    wire [7:0] _3672;
    wire [7:0] _3546;
    wire [7:0] _3544;
    wire [7:0] _3543;
    wire [7:0] _3542;
    wire [7:0] _3541;
    reg [7:0] _3545;
    wire [7:0] _3547;
    wire [7:0] _3548;
    wire [7:0] _3539;
    wire [7:0] _3540;
    wire [7:0] _3549;
    wire [7:0] _3589;
    wire [7:0] _3590;
    wire [7:0] _3592;
    wire [7:0] _3594;
    wire [7:0] _116;
    reg [7:0] f_poe;
    wire [7:0] _3673;
    wire [7:0] _119;
    wire [7:0] _6168;
    wire _3668;
    wire _3667;
    wire _3665;
    wire _3666;
    wire _3664;
    wire _3663;
    wire _3662;
    wire [2:0] _3661;
    reg _3669;
    wire _3659;
    wire _3658;
    wire _3656;
    wire _3657;
    wire _3655;
    wire _3654;
    wire _3653;
    wire [2:0] _3652;
    reg _3660;
    wire _3650;
    wire _3649;
    wire _3647;
    wire _3648;
    wire _3646;
    wire _3645;
    wire _3644;
    wire [2:0] _3643;
    reg _3651;
    wire _3641;
    wire _3640;
    wire _3638;
    wire _3639;
    wire _3637;
    wire _3636;
    wire _3635;
    wire [2:0] _3634;
    reg _3642;
    wire _3632;
    wire _3631;
    wire _3629;
    wire _3630;
    wire _3628;
    wire _3627;
    wire _3626;
    wire [2:0] _3625;
    reg _3633;
    wire _3623;
    wire _3622;
    wire _3620;
    wire _3621;
    wire _3619;
    wire _3618;
    wire _3617;
    wire [2:0] _3616;
    reg _3624;
    wire _3614;
    wire _3613;
    wire _3611;
    wire _3612;
    wire _3610;
    wire _3609;
    wire _3608;
    wire [2:0] _3607;
    reg _3615;
    wire _3605;
    wire _3604;
    wire _3602;
    wire _3603;
    wire _3601;
    wire _3600;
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
    wire [3:0] _3584;
    wire [7:0] _3586;
    wire [5:0] _3580;
    wire [7:0] _3582;
    wire [6:0] _3576;
    wire [7:0] _3578;
    wire [7:0] _3573;
    wire [7:0] _3572;
    reg [7:0] _3575;
    wire _3565;
    wire [7:0] _3579;
    wire _3564;
    wire [7:0] _3583;
    wire _3563;
    wire [7:0] _3587;
    wire _3550;
    wire f_a_tx_en;
    wire [7:0] _3588;
    wire [7:0] _6146;
    wire [7:0] _6142;
    wire [7:0] _6140;
    wire [7:0] _6139;
    wire [7:0] _6138;
    wire [7:0] _6137;
    reg [7:0] _6141;
    wire [7:0] _6143;
    wire [7:0] _6144;
    wire [7:0] _3537;
    wire [7:0] _3535;
    wire [7:0] _3534;
    wire [7:0] _3533;
    wire [7:0] _3532;
    reg [7:0] _3536;
    wire [7:0] f_a_mask;
    wire [7:0] _6135;
    wire [7:0] _6136;
    wire [7:0] _6145;
    wire [7:0] _6147;
    wire [7:0] _6164;
    wire _3526;
    wire f_drive;
    wire _3528;
    wire [7:0] _6165;
    wire [6:0] _2413;
    wire _2414;
    wire [6:0] _2411;
    wire _2412;
    wire _2415;
    wire [31:0] _121;
    wire [31:0] _6128;
    wire [31:0] _3788;
    wire [30:0] _3786;
    wire [31:0] _3787;
    wire [31:0] _3789;
    wire [30:0] _3783;
    wire [31:0] _3784;
    wire [30:0] _3776;
    wire [31:0] _3777;
    wire [31:0] _3779;
    wire [30:0] _3773;
    wire [31:0] _3774;
    wire [30:0] _3766;
    wire [31:0] _3767;
    wire [31:0] _3769;
    wire [30:0] _3763;
    wire [31:0] _3764;
    wire [30:0] _3756;
    wire [31:0] _3757;
    wire [31:0] _3759;
    wire [30:0] _3753;
    wire [31:0] _3754;
    wire [30:0] _3746;
    wire [31:0] _3747;
    wire [31:0] _3749;
    wire [30:0] _3743;
    wire [31:0] _3744;
    wire [30:0] _3736;
    wire [31:0] _3737;
    wire [31:0] _3739;
    wire [30:0] _3733;
    wire [31:0] _3734;
    wire [30:0] _3726;
    wire [31:0] _3727;
    wire [31:0] _3729;
    wire [30:0] _3723;
    wire [31:0] _3724;
    wire [30:0] _3716;
    wire [31:0] _3717;
    wire [31:0] _3719;
    wire [30:0] _3713;
    wire [31:0] _3714;
    wire [7:0] _3707;
    wire [7:0] _3706;
    wire [7:0] _3705;
    wire [7:0] _3704;
    wire [7:0] _3703;
    wire [7:0] _3702;
    wire [7:0] _3701;
    wire [7:0] _3700;
    wire [7:0] _3699;
    wire [7:0] _3698;
    wire [7:0] _3697;
    wire [7:0] _3696;
    wire [7:0] _3695;
    wire [7:0] _3694;
    wire [7:0] _3693;
    wire [7:0] _3692;
    wire [3:0] _3689;
    wire [3:0] _3691;
    reg [7:0] _3708;
    wire [23:0] _3688;
    wire [31:0] _3709;
    wire _3686;
    wire _3687;
    wire [31:0] _3791;
    wire [31:0] _3681;
    wire [31:0] _3792;
    wire [31:0] _122;
    reg [31:0] _3679;
    wire [31:0] _3710;
    wire _3711;
    wire [31:0] _3720;
    wire _3721;
    wire [31:0] _3730;
    wire _3731;
    wire [31:0] _3740;
    wire _3741;
    wire [31:0] _3750;
    wire _3751;
    wire [31:0] _3760;
    wire _3761;
    wire [31:0] _3770;
    wire _3771;
    wire [31:0] _3780;
    wire _3781;
    wire [31:0] _3790;
    wire [31:0] _6129;
    wire f_sw_match;
    wire _6131;
    wire _6133;
    wire _6122;
    wire _6123;
    wire _6125;
    wire _6127;
    wire f_sw_last;
    wire _6118;
    wire _124;
    wire _6112;
    wire _6113;
    wire _6114;
    wire _6115;
    wire _6120;
    wire _3675;
    wire [1:0] _6104;
    wire [1:0] _6100;
    wire [1:0] _2604;
    wire _6091;
    wire [1:0] _6093;
    wire _6090;
    wire [1:0] _6095;
    wire _6089;
    wire [1:0] _6097;
    wire [1:0] _6098;
    wire [7:0] _2217;
    wire _2219;
    wire _2210;
    wire [15:0] _2205;
    wire _2206;
    wire _2207;
    wire _2204;
    wire _2208;
    wire _2211;
    wire [3:0] _2201;
    wire _2203;
    wire _2212;
    wire _2199;
    wire _2195;
    wire _2196;
    wire _2193;
    wire _2197;
    wire _2200;
    wire _2191;
    wire [15:0] _2186;
    wire _2187;
    wire _2181;
    wire _2188;
    wire _2179;
    wire _2189;
    wire _2192;
    wire [1:0] _2178;
    reg _2213;
    wire _2177;
    wire _2214;
    wire _2170;
    wire _2169;
    wire _2171;
    wire _2172;
    wire _2173;
    wire [3:0] _2167;
    reg _2174;
    wire _2175;
    wire [15:0] _2162;
    wire _2164;
    wire [16:0] _2157;
    wire [15:0] _2152;
    wire [15:0] _2151;
    wire _2149;
    wire _2150;
    wire [15:0] _2153;
    wire [16:0] _2154;
    wire [16:0] _2155;
    reg [16:0] _2158;
    wire _2159;
    wire _2160;
    wire [15:0] _2144;
    wire _2146;
    wire [13:0] _2092;
    wire [16:0] _2137;
    wire [15:0] _2089;
    wire [15:0] _2088;
    wire _2086;
    wire _2087;
    wire [15:0] _2090;
    wire [16:0] _2091;
    wire [16:0] _2138;
    reg [16:0] _2141;
    wire [16:0] _2084;
    wire _2142;
    wire _2143;
    wire _2147;
    wire _2161;
    wire [1:0] _2080;
    reg [15:0] _2081;
    wire _2083;
    wire _2165;
    wire [7:0] _2074;
    wire _2076;
    wire _2077;
    wire _2073;
    wire _2078;
    wire [7:0] _2067;
    wire [7:0] _2065;
    wire [7:0] _2066;
    wire [7:0] _2068;
    wire _2070;
    wire _2071;
    wire _2079;
    wire _2166;
    wire _2176;
    wire _2215;
    wire _2216;
    wire _2220;
    wire f_fire3;
    wire [7:0] _1712;
    wire _1714;
    wire _1700;
    wire _1696;
    wire _1697;
    wire _1694;
    wire _1698;
    wire _1701;
    wire [3:0] _1691;
    wire _1693;
    wire _1702;
    wire _1686;
    wire _1682;
    wire _1683;
    wire _1680;
    wire _1684;
    wire _1687;
    wire _1678;
    wire [15:0] _1673;
    wire _1674;
    wire _1668;
    wire _1675;
    wire _1666;
    wire _1676;
    wire _1679;
    wire [1:0] _1665;
    reg _1703;
    wire _1664;
    wire _1704;
    wire _1612;
    wire _1611;
    wire _1613;
    wire _1617;
    wire _1618;
    wire [3:0] _1609;
    reg _1656;
    wire _1657;
    wire [15:0] _1604;
    wire _1606;
    wire [15:0] _1594;
    wire [15:0] _1593;
    wire _1591;
    wire _1592;
    wire [15:0] _1595;
    wire [16:0] _1596;
    wire [16:0] _1597;
    reg [16:0] _1600;
    wire _1601;
    wire _1602;
    wire [15:0] _1586;
    wire _1588;
    wire [16:0] _1579;
    wire [15:0] _1333;
    wire [15:0] _1332;
    wire _1330;
    wire _1331;
    wire [15:0] _1334;
    wire [16:0] _1335;
    wire [16:0] _1580;
    reg [16:0] _1583;
    wire [16:0] _1328;
    wire _1584;
    wire _1585;
    wire _1589;
    wire _1603;
    wire [1:0] _1315;
    reg [15:0] _1325;
    wire _1327;
    wire _1607;
    wire [7:0] _1309;
    wire _1311;
    wire _1312;
    wire _1295;
    wire _1313;
    wire [7:0] _1288;
    wire [7:0] _1286;
    wire [7:0] _1287;
    wire [7:0] _1289;
    wire _1291;
    wire [127:0] _1269;
    wire [2:0] _6074;
    wire [2:0] _6070;
    wire _6065;
    wire [2:0] _6067;
    wire [7:0] _2595;
    wire _2597;
    wire _2598;
    wire _2593;
    wire _2594;
    wire f_unexp_now;
    wire _3796;
    wire _3797;
    wire _3799;
    wire _3800;
    wire _3795;
    wire _3793;
    wire _3801;
    wire _125;
    reg _2590;
    wire _2591;
    wire [15:0] _6059;
    wire [15:0] _6055;
    wire [15:0] _6056;
    wire _6052;
    wire _6053;
    wire _6054;
    wire [15:0] _6057;
    wire [2:0] _4585;
    wire [2:0] _4583;
    wire [2:0] _4582;
    wire [2:0] _4581;
    wire [2:0] _4580;
    wire [7:0] _2059;
    wire _2061;
    wire _2052;
    wire _2048;
    wire _2049;
    wire _2046;
    wire _2050;
    wire _2053;
    wire [3:0] _2043;
    wire _2045;
    wire _2054;
    wire _2041;
    wire _2037;
    wire _2038;
    wire _2035;
    wire _2039;
    wire _2042;
    wire _2033;
    wire [15:0] _2028;
    wire _2029;
    wire _2023;
    wire _2030;
    wire _2021;
    wire _2031;
    wire _2034;
    wire [1:0] _2020;
    reg _2055;
    wire _2019;
    wire _2056;
    wire _2012;
    wire _2011;
    wire _2013;
    wire _2014;
    wire _2015;
    wire [3:0] _2009;
    reg _2016;
    wire _2017;
    wire [15:0] _2004;
    wire _2006;
    wire [15:0] _1994;
    wire [15:0] _1993;
    wire _1991;
    wire _1992;
    wire [15:0] _1995;
    wire [16:0] _1996;
    wire [16:0] _1997;
    reg [16:0] _2000;
    wire _2001;
    wire _2002;
    wire [15:0] _1986;
    wire _1988;
    wire [16:0] _1979;
    wire [15:0] _1931;
    wire [15:0] _1930;
    wire _1928;
    wire _1929;
    wire [15:0] _1932;
    wire [16:0] _1933;
    wire [16:0] _1980;
    reg [16:0] _1983;
    wire [16:0] _1926;
    wire _1984;
    wire _1985;
    wire _1989;
    wire _2003;
    wire [1:0] _1922;
    reg [15:0] _1923;
    wire _1925;
    wire _2007;
    wire [7:0] _1916;
    wire _1918;
    wire _1919;
    wire _1915;
    wire _1920;
    wire [7:0] _1909;
    wire [7:0] _1907;
    wire [7:0] _1908;
    wire [7:0] _1910;
    wire _1912;
    wire _1913;
    wire _1921;
    wire _2008;
    wire _2018;
    wire _2057;
    wire _2058;
    wire _2062;
    wire f_fire2;
    wire [1:0] _2226;
    wire _1746;
    wire f_valid3;
    wire [7:0] _1736;
    wire f_valid2;
    wire [7:0] _1730;
    wire [7:0] _1724;
    wire [7:0] _1718;
    wire [7:0] _1719;
    wire [7:0] _1725;
    wire [7:0] _1731;
    wire [7:0] f_relevant;
    wire [7:0] _1738;
    wire _1740;
    wire _1741;
    wire f_amb_now;
    wire _1743;
    wire _1747;
    wire [7:0] _1710;
    wire [7:0] _3806;
    wire [7:0] _3807;
    wire _3803;
    wire [7:0] _3805;
    wire _3802;
    wire [7:0] _3808;
    wire [7:0] _3810;
    wire [7:0] _126;
    reg [7:0] _1709;
    wire [7:0] f_multi_eff;
    wire [7:0] _1901;
    wire _1903;
    wire _1894;
    wire _1890;
    wire _1891;
    wire _1888;
    wire _1892;
    wire _1895;
    wire [15:0] _1689;
    wire _3815;
    wire _3814;
    wire _3816;
    wire _3813;
    wire _3817;
    wire _3812;
    wire _3818;
    wire [14:0] _3811;
    wire [15:0] _3819;
    wire [15:0] _127;
    reg [15:0] _1690;
    wire [3:0] _1885;
    wire _1887;
    wire _1896;
    wire _1883;
    wire _1879;
    wire _1880;
    wire _1877;
    wire _1881;
    wire _1884;
    wire _1875;
    wire [15:0] _1870;
    wire _1871;
    wire _1865;
    wire _1872;
    wire _1863;
    wire _1873;
    wire _1876;
    wire [1:0] _1862;
    reg _1897;
    wire [1:0] _129;
    wire [1:0] _3820;
    wire [1:0] _130;
    reg [1:0] _1661;
    wire _1663;
    wire _1861;
    wire _1898;
    wire _3824;
    wire _3822;
    wire _3825;
    wire _3827;
    wire _3829;
    wire _131;
    reg _1008;
    wire [7:0] _4327;
    wire _4328;
    wire [7:0] _4293;
    wire [7:0] _4294;
    wire [15:0] _4295;
    wire [15:0] _4289;
    wire [14:0] _4287;
    wire [15:0] _4288;
    wire [15:0] _4290;
    wire [14:0] _4284;
    wire [15:0] _4285;
    wire [14:0] _4277;
    wire [15:0] _4278;
    wire [15:0] _4280;
    wire [14:0] _4274;
    wire [15:0] _4275;
    wire [14:0] _4267;
    wire [15:0] _4268;
    wire [15:0] _4270;
    wire [14:0] _4264;
    wire [15:0] _4265;
    wire [14:0] _4257;
    wire [15:0] _4258;
    wire [15:0] _4260;
    wire [14:0] _4254;
    wire [15:0] _4255;
    wire [14:0] _4247;
    wire [15:0] _4248;
    wire [15:0] _4250;
    wire [14:0] _4244;
    wire [15:0] _4245;
    wire [14:0] _4237;
    wire [15:0] _4238;
    wire [15:0] _4240;
    wire [14:0] _4234;
    wire [15:0] _4235;
    wire [14:0] _4227;
    wire [15:0] _4228;
    wire [15:0] _4230;
    wire [14:0] _4224;
    wire [15:0] _4225;
    wire [14:0] _4217;
    wire [15:0] _4218;
    wire [15:0] _4220;
    wire [14:0] _4214;
    wire [15:0] _4215;
    wire [15:0] _4210;
    wire [15:0] _4211;
    wire _4212;
    wire [15:0] _4221;
    wire _4222;
    wire [15:0] _4231;
    wire _4232;
    wire [15:0] _4241;
    wire _4242;
    wire [15:0] _4251;
    wire _4252;
    wire [15:0] _4261;
    wire _4262;
    wire [15:0] _4271;
    wire _4272;
    wire [15:0] _4281;
    wire _4282;
    wire [15:0] _4291;
    wire [7:0] _4205;
    wire [6:0] _4202;
    wire [7:0] _4204;
    wire [7:0] _4206;
    wire [6:0] _4199;
    wire [7:0] _4201;
    wire [6:0] _4192;
    wire [7:0] _4194;
    wire [7:0] _4196;
    wire [6:0] _4189;
    wire [7:0] _4191;
    wire [6:0] _4182;
    wire [7:0] _4184;
    wire [7:0] _4186;
    wire [6:0] _4179;
    wire [7:0] _4181;
    wire [6:0] _4172;
    wire [7:0] _4174;
    wire [7:0] _4176;
    wire [6:0] _4169;
    wire [7:0] _4171;
    wire [6:0] _4162;
    wire [7:0] _4164;
    wire [7:0] _4166;
    wire [6:0] _4159;
    wire [7:0] _4161;
    wire [6:0] _4152;
    wire [7:0] _4154;
    wire [7:0] _4156;
    wire [6:0] _4149;
    wire [7:0] _4151;
    wire [6:0] _4142;
    wire [7:0] _4144;
    wire [7:0] _4146;
    wire [6:0] _4139;
    wire [7:0] _4141;
    wire [6:0] _4132;
    wire [7:0] _4134;
    wire [7:0] _4136;
    wire [6:0] _4129;
    wire [7:0] _4131;
    reg [7:0] _4125;
    wire _3851;
    wire [7:0] _4126;
    wire [7:0] _3850;
    wire [7:0] _4127;
    wire _4128;
    wire [7:0] _4137;
    wire _4138;
    wire [7:0] _4147;
    wire _4148;
    wire [7:0] _4157;
    wire _4158;
    wire [7:0] _4167;
    wire _4168;
    wire [7:0] _4177;
    wire _4178;
    wire [7:0] _4187;
    wire _4188;
    wire [7:0] _4197;
    wire _4198;
    wire [7:0] _4207;
    wire [15:0] _4208;
    wire _3844;
    wire [15:0] _3847;
    wire _4299;
    wire [15:0] _4301;
    wire [15:0] _4297;
    wire [15:0] _4302;
    wire [15:0] _132;
    reg [15:0] _453;
    wire _4318;
    wire _4314;
    wire _4312;
    wire _4313;
    wire _4315;
    wire _4310;
    wire _4316;
    wire _4320;
    wire _4322;
    wire _133;
    reg _3842;
    wire [15:0] _3848;
    reg [15:0] _4296;
    wire _4326;
    wire _4324;
    wire _4329;
    wire _3835;
    reg _3838;
    wire _3834;
    wire _3839;
    wire _4330;
    wire [1:0] _3830;
    wire _3832;
    wire _3833;
    wire _4332;
    wire _134;
    reg _1654;
    wire [15:0] _4339;
    wire [15:0] _4340;
    wire _4342;
    wire _4333;
    wire _4343;
    wire _4345;
    wire _4346;
    wire _4347;
    wire _4348;
    wire _4350;
    wire _4352;
    wire _135;
    reg _1005;
    wire [2:0] _137;
    wire [1:0] _1648;
    wire _1650;
    wire _1651;
    wire _1655;
    wire [15:0] _139;
    wire [15:0] _141;
    wire [15:0] _4390;
    wire [15:0] _4391;
    wire [15:0] _4392;
    wire _4394;
    wire _4365;
    wire _4366;
    wire _4368;
    wire _4369;
    wire _4370;
    wire _4371;
    wire _4373;
    wire _142;
    reg g_crc_bad;
    wire _4367;
    wire _4384;
    wire [5:0] _4382;
    wire _4383;
    wire _4385;
    wire _4386;
    wire _4387;
    wire _4388;
    wire _4389;
    wire _4377;
    wire _4375;
    wire _4374;
    wire _4376;
    wire _4378;
    wire _143;
    reg g_resid_chk;
    wire _4395;
    wire _4397;
    wire _4399;
    wire _144;
    reg _1002;
    wire _4403;
    wire _4401;
    wire _4404;
    wire _4406;
    wire _4408;
    wire _145;
    reg _1018;
    wire [15:0] _4415;
    wire [15:0] _4416;
    wire _4418;
    wire _4409;
    wire _4419;
    wire _4421;
    wire _4422;
    wire _4423;
    wire _4424;
    wire _4426;
    wire _4428;
    wire _146;
    reg _1015;
    wire [15:0] _148;
    wire [15:0] _150;
    wire [15:0] _4466;
    wire [15:0] _4467;
    wire [15:0] _4468;
    wire _4470;
    wire _4441;
    wire _4442;
    wire _4444;
    wire _4445;
    wire _4446;
    wire _4447;
    wire _4449;
    wire _151;
    reg g_crc_bad_0;
    wire _4443;
    wire _4460;
    wire _4459;
    wire _4461;
    wire _4462;
    wire _4463;
    wire _4464;
    wire _4465;
    wire _4453;
    wire _4451;
    wire _4450;
    wire _4452;
    wire _4454;
    wire _152;
    reg g_resid_chk_0;
    wire _4471;
    wire _4473;
    wire _4475;
    wire _153;
    reg _1012;
    wire [6:0] _155;
    wire [6:0] _1646;
    wire _1647;
    wire _1644;
    wire _1642;
    wire _1640;
    wire _1638;
    wire _1636;
    wire _1634;
    wire _1632;
    wire _1631;
    wire _1633;
    wire _1635;
    wire _1637;
    wire _1639;
    wire _1641;
    wire _1643;
    wire f_flag6;
    wire [5:0] _1103;
    wire [5:0] _4530;
    wire [5:0] _4513;
    wire [5:0] _4511;
    wire [5:0] _4514;
    wire [5:0] _4507;
    wire [5:0] _4508;
    wire _4503;
    wire _4497;
    wire _4498;
    wire _4486;
    wire _4485;
    wire _4487;
    wire _4480;
    wire _4481;
    wire _4488;
    wire _4477;
    wire _4476;
    wire _4478;
    wire _4479;
    wire _4490;
    wire _156;
    reg _4484;
    wire _4499;
    wire _4496;
    wire _4500;
    wire _4493;
    wire _4494;
    wire _4305;
    wire _4303;
    wire _4304;
    wire _4306;
    reg _4309;
    wire _4491;
    wire _4492;
    wire _4495;
    wire _4501;
    wire _157;
    wire _4504;
    wire _4502;
    wire _4505;
    wire [5:0] _4516;
    reg [5:0] _4519;
    wire [5:0] f_rx_rc;
    wire _3293;
    wire _3310;
    wire _160;
    wire _3311;
    wire _3296;
    wire _3294;
    wire _4526;
    wire _4522;
    wire _4520;
    wire _4521;
    wire _4523;
    wire _4527;
    wire f_rx_push;
    wire _3295;
    wire _3297;
    wire _4509;
    wire [5:0] _4515;
    wire [5:0] _4528;
    reg [5:0] _4531;
    wire [5:0] f_rx_used;
    wire _1104;
    wire _1628;
    wire [6:0] _4551;
    wire [7:0] _4552;
    wire [3:0] _4547;
    wire [3:0] _4546;
    wire [7:0] _4548;
    wire [5:0] _4544;
    wire [7:0] _4545;
    wire [6:0] _4541;
    wire [7:0] _4542;
    wire [1:0] _3569;
    wire _3567;
    wire [1:0] _3570;
    reg [7:0] _4550;
    wire [7:0] _4553;
    wire _4539;
    wire _4538;
    wire _4537;
    wire _4536;
    wire _4535;
    wire _4534;
    wire _4533;
    wire _4532;
    wire [7:0] _4540;
    wire [7:0] _4122;
    reg [7:0] _4554;
    wire [7:0] _4555;
    wire [7:0] _163;
    reg [7:0] f_tx_sr;
    wire _1624;
    wire [7:0] _165;
    wire [7:0] _4566;
    wire [7:0] _167;
    wire _169;
    wire [7:0] _4567;
    wire [7:0] _4564;
    wire [1:0] _4561;
    wire [1:0] _4559;
    wire [1:0] _4558;
    wire [1:0] _4557;
    wire [1:0] _4556;
    reg [1:0] _4560;
    wire [1:0] _4562;
    reg [7:0] _4568;
    wire [7:0] _4569;
    wire [7:0] _170;
    reg [7:0] _456;
    wire _1620;
    wire f_tx_head_mark;
    wire _4576;
    wire _4578;
    wire _4573;
    wire _4571;
    wire _4574;
    wire _4575;
    wire _4579;
    wire _171;
    reg f_tx_last;
    wire _1854;
    wire _1853;
    wire _1855;
    wire _1856;
    wire _1857;
    wire [3:0] _1851;
    reg _1858;
    wire _1859;
    wire [15:0] _1846;
    wire _1848;
    wire [15:0] _1836;
    wire [15:0] _1835;
    wire _1833;
    wire _1834;
    wire [15:0] _1837;
    wire [16:0] _1838;
    wire [16:0] _1839;
    reg [16:0] _1842;
    wire _1843;
    wire _1844;
    wire [15:0] _1828;
    wire _1830;
    wire [16:0] _1821;
    wire [15:0] _1773;
    wire [15:0] _1772;
    wire _1770;
    wire _1771;
    wire [15:0] _1774;
    wire [16:0] _1775;
    wire [16:0] _1822;
    reg [16:0] _1825;
    wire [16:0] _1768;
    wire _1826;
    wire _1827;
    wire _1831;
    wire _1845;
    wire [15:0] _4600;
    wire [15:0] _4594;
    wire _4590;
    wire _4591;
    wire _4592;
    wire [15:0] _4595;
    wire _4587;
    wire _4588;
    wire [15:0] _4601;
    wire [15:0] _4603;
    wire [15:0] _172;
    reg [15:0] _1324;
    wire _2128;
    wire [2:0] _2130;
    wire _2125;
    wire [2:0] _2127;
    wire _2131;
    wire [2:0] _2132;
    wire _2120;
    wire [2:0] _2122;
    wire _2117;
    wire [2:0] _2119;
    wire _2123;
    wire [2:0] _2124;
    wire _2133;
    wire [2:0] _2134;
    wire _2110;
    wire [2:0] _2112;
    wire _2107;
    wire [2:0] _2109;
    wire _2113;
    wire [2:0] _2114;
    wire _2102;
    wire [2:0] _2104;
    wire [7:0] _2097;
    wire [7:0] _2096;
    wire _2094;
    wire _2095;
    wire [7:0] _2098;
    wire _2099;
    wire [2:0] _2101;
    wire _2105;
    wire [2:0] _2106;
    wire _2115;
    wire [2:0] _2116;
    wire _2135;
    wire [2:0] _2136;
    reg [2:0] f_adjage3;
    wire _1970;
    wire [2:0] _1972;
    wire _1967;
    wire [2:0] _1969;
    wire _1973;
    wire [2:0] _1974;
    wire _1962;
    wire [2:0] _1964;
    wire _1959;
    wire [2:0] _1961;
    wire _1965;
    wire [2:0] _1966;
    wire _1975;
    wire [2:0] _1976;
    wire _1952;
    wire [2:0] _1954;
    wire _1949;
    wire [2:0] _1951;
    wire _1955;
    wire [2:0] _1956;
    wire _1944;
    wire [2:0] _1946;
    wire [7:0] _1939;
    wire _4606;
    wire [127:0] _4607;
    wire _4604;
    wire [127:0] _4608;
    wire [127:0] _173;
    reg [127:0] _1273;
    wire [7:0] _1938;
    wire _1936;
    wire _1937;
    wire [7:0] _1940;
    wire _1941;
    wire [2:0] _1943;
    wire _1947;
    wire [2:0] _1948;
    wire _1957;
    wire [2:0] _1958;
    wire _1977;
    wire [2:0] _1978;
    reg [2:0] f_adjage2;
    wire _1812;
    wire [2:0] _1814;
    wire _1809;
    wire [2:0] _1811;
    wire _1815;
    wire [2:0] _1816;
    wire _1804;
    wire [2:0] _1806;
    wire _1801;
    wire [2:0] _1803;
    wire _1807;
    wire [2:0] _1808;
    wire _1817;
    wire [2:0] _1818;
    wire _1794;
    wire [2:0] _1796;
    wire _1791;
    wire [2:0] _1793;
    wire _1797;
    wire [2:0] _1798;
    wire _1786;
    wire [2:0] _1788;
    wire [7:0] _1781;
    wire _4611;
    wire [127:0] _4612;
    wire _4609;
    wire [127:0] _4613;
    wire [127:0] _174;
    reg [127:0] _1276;
    wire [7:0] _1780;
    wire _1778;
    wire _1779;
    wire [7:0] _1782;
    wire _1783;
    wire [2:0] _1785;
    wire _1789;
    wire [2:0] _1790;
    wire _1799;
    wire [2:0] _1800;
    wire _1819;
    wire [2:0] _1820;
    reg [2:0] f_adjage1;
    wire [2:0] _1569;
    wire [2:0] _1566;
    wire _4615;
    wire [2:0] _4617;
    wire _4614;
    wire [2:0] _4618;
    wire [2:0] _175;
    reg [2:0] f_tage0;
    wire _1561;
    wire _1562;
    wire _1556;
    wire _1563;
    wire _1564;
    wire [2:0] _1567;
    wire _1553;
    wire _1554;
    wire _1552;
    wire _1555;
    wire [2:0] _1570;
    wire _1549;
    wire _1550;
    wire [2:0] _1571;
    wire _1547;
    wire [2:0] _1572;
    wire [2:0] _1543;
    wire [2:0] _1540;
    wire _4620;
    wire [2:0] _4622;
    wire _4619;
    wire [2:0] _4623;
    wire [2:0] _176;
    reg [2:0] f_tage1;
    wire _1535;
    wire _1536;
    wire _1530;
    wire _1537;
    wire _1538;
    wire [2:0] _1541;
    wire _1527;
    wire _1528;
    wire _1526;
    wire _1529;
    wire [2:0] _1544;
    wire _1523;
    wire _1524;
    wire [2:0] _1545;
    wire _1521;
    wire [2:0] _1546;
    wire _1573;
    wire [2:0] _1574;
    wire [2:0] _1515;
    wire [2:0] _1512;
    wire _4625;
    wire [2:0] _4627;
    wire _4624;
    wire [2:0] _4628;
    wire [2:0] _177;
    reg [2:0] f_tage2;
    wire _1507;
    wire _1508;
    wire _1502;
    wire _1509;
    wire _1510;
    wire [2:0] _1513;
    wire _1499;
    wire _1500;
    wire _1498;
    wire _1501;
    wire [2:0] _1516;
    wire _1495;
    wire _1496;
    wire [2:0] _1517;
    wire _1493;
    wire [2:0] _1518;
    wire [2:0] _1489;
    wire [2:0] _1486;
    wire _4630;
    wire [2:0] _4632;
    wire _4629;
    wire [2:0] _4633;
    wire [2:0] _178;
    reg [2:0] f_tage3;
    wire _1481;
    wire _1482;
    wire _1476;
    wire _1483;
    wire _1484;
    wire [2:0] _1487;
    wire _1473;
    wire _1474;
    wire _1472;
    wire _1475;
    wire [2:0] _1490;
    wire _1469;
    wire _1470;
    wire [2:0] _1491;
    wire _1467;
    wire [2:0] _1492;
    wire _1519;
    wire [2:0] _1520;
    wire _1575;
    wire [2:0] _1576;
    wire [2:0] _1459;
    wire [2:0] _1456;
    wire _4635;
    wire [2:0] _4637;
    wire _4634;
    wire [2:0] _4638;
    wire [2:0] _179;
    reg [2:0] f_tage4;
    wire _1451;
    wire _1452;
    wire _1446;
    wire _1453;
    wire _1454;
    wire [2:0] _1457;
    wire _1443;
    wire _1444;
    wire _1442;
    wire _1445;
    wire [2:0] _1460;
    wire _1439;
    wire _1440;
    wire [2:0] _1461;
    wire _1437;
    wire [2:0] _1462;
    wire [2:0] _1433;
    wire [2:0] _1430;
    wire _4640;
    wire [2:0] _4642;
    wire _4639;
    wire [2:0] _4643;
    wire [2:0] _180;
    reg [2:0] f_tage5;
    wire _1425;
    wire _1426;
    wire _1420;
    wire _1427;
    wire _1428;
    wire [2:0] _1431;
    wire _1417;
    wire _1418;
    wire _1416;
    wire _1419;
    wire [2:0] _1434;
    wire _1413;
    wire _1414;
    wire [2:0] _1435;
    wire _1411;
    wire [2:0] _1436;
    wire _1463;
    wire [2:0] _1464;
    wire [2:0] _1405;
    wire [2:0] _1402;
    wire _4645;
    wire [2:0] _4647;
    wire _4644;
    wire [2:0] _4648;
    wire [2:0] _181;
    reg [2:0] f_tage6;
    wire _1397;
    wire _1398;
    wire _1392;
    wire _1399;
    wire _1400;
    wire [2:0] _1403;
    wire _1389;
    wire _1390;
    wire _1388;
    wire _1391;
    wire [2:0] _1406;
    wire _1385;
    wire _1386;
    wire [2:0] _1407;
    wire _1383;
    wire [2:0] _1408;
    wire [2:0] _1379;
    wire [2:0] _1376;
    wire _4650;
    wire [2:0] _4652;
    wire _4649;
    wire [2:0] _4653;
    wire [2:0] _182;
    reg [2:0] f_tage7;
    wire _1357;
    wire _1358;
    wire _1352;
    wire _1359;
    wire _1374;
    wire [2:0] _1377;
    wire _1349;
    wire _1350;
    wire _1348;
    wire _1351;
    wire [2:0] _1380;
    wire _1345;
    wire _1346;
    wire [2:0] _1381;
    wire [7:0] _1341;
    wire _6002;
    wire _6003;
    wire _6001;
    wire _6004;
    wire _5996;
    wire [127:0] _184;
    wire [7:0] _5992;
    wire [3:0] _5989;
    wire _5991;
    wire [7:0] _5993;
    wire [7:0] _5987;
    wire [3:0] _5984;
    wire _5986;
    wire [7:0] _5988;
    wire [7:0] _5982;
    wire [3:0] _5980;
    wire [3:0] _5979;
    wire _5981;
    wire [7:0] _5983;
    wire [7:0] _5977;
    wire [3:0] _5975;
    wire [3:0] _5974;
    wire _5976;
    wire [7:0] _5978;
    wire [7:0] _5972;
    wire [3:0] _5970;
    wire [3:0] _5969;
    wire _5971;
    wire [7:0] _5973;
    wire [7:0] _5967;
    wire [3:0] _5965;
    wire [3:0] _5964;
    wire _5966;
    wire [7:0] _5968;
    wire [7:0] _5962;
    wire [3:0] _5960;
    wire [3:0] _5959;
    wire _5961;
    wire [7:0] _5963;
    wire [7:0] _5957;
    wire [3:0] _5955;
    wire [3:0] _5954;
    wire _5956;
    wire [7:0] _5958;
    wire [7:0] _5952;
    wire [3:0] _5949;
    wire _5951;
    wire [7:0] _5953;
    wire [7:0] _5947;
    wire [3:0] _5945;
    wire [3:0] _5944;
    wire _5946;
    wire [7:0] _5948;
    wire [7:0] _5942;
    wire [3:0] _5940;
    wire [3:0] _5939;
    wire _5941;
    wire [7:0] _5943;
    wire [7:0] _5937;
    wire [3:0] _5935;
    wire [3:0] _5934;
    wire _5936;
    wire [7:0] _5938;
    wire [7:0] _5932;
    wire [3:0] _5930;
    wire [3:0] _5929;
    wire _5931;
    wire [7:0] _5933;
    wire [7:0] _5927;
    wire [3:0] _5925;
    wire [3:0] _5924;
    wire _5926;
    wire [7:0] _5928;
    wire [7:0] _5922;
    wire [3:0] _5920;
    wire [3:0] _5919;
    wire _5921;
    wire [7:0] _5923;
    wire [7:0] _186;
    wire [7:0] _4661;
    wire [7:0] _187;
    reg [7:0] _4660;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4668;
    wire [7:0] _189;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4675;
    wire [7:0] _191;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5917;
    wire [7:0] _5916;
    wire [3:0] _5913;
    wire _5915;
    wire [7:0] _5918;
    wire [127:0] _5994;
    wire [127:0] _5995;
    reg [127:0] _5997[0:255];
    wire [1:0] _5910;
    wire [5:0] _193;
    wire [5:0] _4688;
    wire [5:0] _4687;
    wire [5:0] _4686;
    wire [5:0] _4685;
    reg [5:0] _4689;
    wire _4690;
    wire _4691;
    wire [5:0] _4692;
    wire [5:0] _195;
    wire [5:0] _4679;
    wire [5:0] _196;
    reg [5:0] _4678;
    wire [1:0] f_policy;
    wire _4682;
    wire [5:0] _4683;
    wire [5:0] _4684;
    wire [5:0] _4693;
    wire _4680;
    wire [5:0] _4694;
    wire [5:0] _4695;
    wire [5:0] _197;
    reg [5:0] _2306;
    wire [7:0] _5911;
    wire [12:0] _4698;
    wire [12:0] _4699;
    wire [12:0] _4697;
    wire [12:0] _4700;
    wire [12:0] _198;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5908;
    wire [7:0] _200;
    reg [11:0] _5116;
    wire [11:0] _5113;
    wire [11:0] _4704;
    wire [11:0] _4705;
    wire [11:0] _201;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5114;
    wire [11:0] _5110;
    wire [11:0] _4709;
    wire [11:0] _4710;
    wire [11:0] _202;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5111;
    wire [11:0] _4714;
    wire [11:0] _203;
    reg [11:0] _4713;
    wire [11:0] _5112;
    wire [11:0] _5115;
    wire _2502;
    wire _4779;
    wire _4780;
    wire _4776;
    wire _4777;
    wire _4781;
    wire _4783;
    wire _4656;
    wire [11:0] _205;
    wire [12:0] _2427;
    wire _2430;
    wire _2431;
    wire _207;
    wire _4718;
    wire _208;
    reg _4717;
    wire _4772;
    wire _4773;
    wire _209;
    reg _466;
    wire _4774;
    wire _210;
    wire _2432;
    wire _2433;
    wire _4654;
    wire _212;
    wire _4655;
    wire _4657;
    wire _4785;
    wire _4787;
    wire _213;
    reg _4770;
    wire _4765;
    wire _4766;
    wire _4742;
    wire _4743;
    wire _4744;
    wire _4767;
    wire f_pkt_gh;
    wire _5902;
    wire _5900;
    wire _4737;
    wire _4732;
    wire _5882;
    wire _5883;
    wire _5884;
    wire [1:0] _5887;
    wire _5875;
    wire _5876;
    wire _5877;
    wire _5878;
    wire [1:0] _5880;
    wire [2:0] _5861;
    wire [2:0] _5858;
    wire _5854;
    wire _5852;
    wire _5853;
    wire _5855;
    wire [2:0] _5859;
    wire _5850;
    wire [2:0] _5862;
    wire _5863;
    wire [2:0] _5844;
    wire _5840;
    wire _5838;
    wire _5839;
    wire _5841;
    wire [2:0] _5845;
    wire _5836;
    wire [2:0] _5847;
    wire _5848;
    wire _5864;
    wire _5865;
    wire _5866;
    wire _5832;
    wire _5830;
    wire _5833;
    wire [15:0] _5825;
    wire _5826;
    wire _5823;
    wire _5827;
    wire _5821;
    wire _5822;
    wire _5828;
    wire _5834;
    wire _5867;
    wire [1:0] _5869;
    wire [1:0] _5871;
    wire [1:0] _5817;
    wire _5811;
    wire [1:0] _5813;
    wire [1:0] _5815;
    wire [1:0] _5818;
    wire _4818;
    wire _4819;
    wire _214;
    reg _4790;
    wire _4831;
    wire _4829;
    wire _4830;
    reg _4832;
    wire _4833;
    wire _4834;
    wire _4826;
    wire _4823;
    wire _4820;
    wire _4821;
    wire _4824;
    wire _4825;
    wire _4827;
    wire _4835;
    wire _4837;
    wire _4839;
    wire _4841;
    wire _4843;
    wire _215;
    reg f_lane0_out;
    wire _697;
    wire _698;
    wire _691;
    wire _692;
    wire _688;
    wire _217;
    wire _685;
    wire _686;
    wire _687;
    wire _689;
    wire _693;
    wire _694;
    wire _699;
    wire [1:0] _5820;
    wire _661;
    wire _658;
    wire [13:0] _649;
    wire [15:0] _650;
    wire [14:0] _646;
    wire [15:0] _647;
    wire [15:0] _651;
    wire [14:0] _643;
    wire [15:0] _644;
    wire _641;
    wire [15:0] _652;
    reg [15:0] _655;
    wire _656;
    wire _640;
    wire _657;
    wire _632;
    wire [17:0] _609;
    wire [18:0] _605;
    wire [18:0] _603;
    reg [18:0] _606;
    wire _607;
    wire _608;
    wire [18:0] _610;
    wire [17:0] _601;
    wire _599;
    wire _600;
    wire [18:0] _602;
    wire _611;
    wire [17:0] _596;
    wire _591;
    wire _590;
    wire _592;
    wire [16:0] _586;
    wire _579;
    wire [1:0] _580;
    wire [3:0] _581;
    wire [7:0] _582;
    wire [15:0] _583;
    wire [16:0] _584;
    wire [16:0] _577;
    wire [16:0] _585;
    wire _569;
    wire _5807;
    wire _5804;
    wire _5805;
    wire _5806;
    wire _635;
    wire _636;
    wire [15:0] _576;
    wire [15:0] _5790;
    wire [15:0] _5791;
    wire [15:0] _5792;
    wire [15:0] _5794;
    wire [15:0] _5796;
    wire _4875;
    wire [16:0] _4867;
    reg [16:0] _4870;
    wire [16:0] _4862;
    wire [16:0] _4861;
    wire [16:0] _4863;
    reg [16:0] _4866;
    wire [7:0] _219;
    wire [8:0] _4879;
    wire [7:0] _4881;
    wire [7:0] _4882;
    wire [7:0] _4883;
    wire [7:0] _4885;
    wire [7:0] _220;
    reg [7:0] _4852;
    wire [8:0] _4878;
    wire [8:0] _4880;
    wire _4886;
    wire _4887;
    wire _4888;
    wire _4890;
    wire _221;
    reg g_extra;
    wire [16:0] _4871;
    wire [16:0] _4857;
    wire _4872;
    wire _4855;
    wire _4854;
    wire _4856;
    wire _4873;
    wire _4876;
    wire _4853;
    wire _4877;
    wire [15:0] _5798;
    wire _4848;
    wire _5787;
    wire _5780;
    wire _2350;
    wire _2343;
    wire [2:0] _223;
    wire [2:0] _5769;
    wire [2:0] _5770;
    wire [2:0] _5765;
    wire _5761;
    wire _5759;
    wire _5760;
    wire _5762;
    wire [2:0] _5766;
    wire _5757;
    wire [2:0] _5771;
    wire [2:0] _5772;
    wire [2:0] _5751;
    wire [2:0] _5752;
    wire [2:0] _5747;
    wire _5743;
    wire _5741;
    wire _5742;
    wire _5744;
    wire [2:0] _5748;
    wire _5739;
    wire [2:0] _5753;
    wire [7:0] _4906;
    wire [7:0] _4907;
    wire [7:0] _224;
    reg [7:0] g_lim;
    wire [15:0] _1033;
    wire [15:0] _226;
    wire [14:0] _4413;
    wire [15:0] _4414;
    wire [15:0] _4908;
    wire [15:0] _4909;
    wire [15:0] _4910;
    wire [15:0] _4912;
    wire [15:0] _227;
    reg [15:0] g_sr;
    wire [3:0] _4898;
    wire [3:0] _229;
    wire _4899;
    wire [3:0] _4900;
    wire [7:0] _4902;
    wire [7:0] _4896;
    wire [7:0] _4903;
    wire [15:0] _4904;
    wire _4905;
    wire _4933;
    wire [5:0] _4919;
    wire _4920;
    wire [9:0] _4915;
    wire _4917;
    wire _4913;
    wire _231;
    wire _4914;
    wire _4918;
    wire _4921;
    wire _4923;
    wire _4924;
    wire _4925;
    wire _4926;
    wire _4927;
    wire _4929;
    wire _4931;
    wire _232;
    reg g_len_cap;
    wire _4934;
    wire _4936;
    wire _233;
    reg g_len_known;
    wire [15:0] _1034;
    wire [15:0] _5731;
    wire [15:0] _5732;
    wire [15:0] _5733;
    wire _5706;
    wire _4814;
    wire _4813;
    wire _4812;
    wire _4811;
    wire _4810;
    wire _4809;
    wire _4808;
    wire _4804;
    wire _4803;
    wire _4802;
    wire _4801;
    wire _4800;
    wire _4799;
    wire _4798;
    wire _4947;
    wire _4949;
    wire _4951;
    wire _234;
    reg _4736;
    wire [7:0] _4955;
    wire [7:0] _235;
    reg [7:0] _4954;
    wire [7:0] _236;
    wire _4791;
    wire _4792;
    wire [7:0] _4793;
    wire _237;
    wire _2348;
    wire [5:0] _5607;
    wire [5:0] _5605;
    wire [5:0] _5608;
    wire _1106;
    wire _3924;
    wire _3921;
    wire _239;
    wire _3922;
    wire _5601;
    wire _1216;
    wire _1217;
    wire _1210;
    wire [2:0] _1204;
    wire _1199;
    wire g_tx_bit;
    wire _1200;
    wire _1201;
    wire _1202;
    wire [2:0] _1205;
    wire _1207;
    wire _1208;
    wire _1173;
    wire _1209;
    wire _1211;
    reg _1214;
    wire _1166;
    wire [5:0] _1157;
    wire _1158;
    wire _1159;
    wire [9:0] _1153;
    wire _1155;
    wire _1156;
    wire _1160;
    wire _5589;
    wire _5590;
    wire _5591;
    wire [1:0] _5594;
    wire _5582;
    wire _5583;
    wire _5584;
    wire _5585;
    wire [1:0] _5587;
    wire [2:0] _5568;
    wire [2:0] _5565;
    wire _5561;
    wire _5559;
    wire _5560;
    wire _5562;
    wire [2:0] _5566;
    wire _5557;
    wire [2:0] _5569;
    wire _5570;
    wire [2:0] _5551;
    wire _5547;
    wire _5545;
    wire _5546;
    wire _5548;
    wire [2:0] _5552;
    wire _5543;
    wire [2:0] _5554;
    wire _5555;
    wire _5571;
    wire _5572;
    wire _5573;
    wire _5539;
    wire _5537;
    wire _5540;
    wire [15:0] _5532;
    wire _5533;
    wire _5530;
    wire _5534;
    wire _5528;
    wire _5529;
    wire _5535;
    wire _5541;
    wire _5574;
    wire [1:0] _5576;
    wire [1:0] _5578;
    wire [1:0] _5524;
    wire _5518;
    wire [1:0] _5520;
    wire [1:0] _5522;
    wire [1:0] _5525;
    wire _4986;
    wire _4987;
    wire _240;
    reg _4958;
    wire _4999;
    wire _4997;
    wire _4998;
    reg _5000;
    wire _5001;
    wire _5002;
    wire _4994;
    wire _4991;
    wire _4988;
    wire _4989;
    wire _4992;
    wire _4993;
    wire _4995;
    wire _5003;
    wire _5005;
    wire _5007;
    wire _5009;
    wire _5011;
    wire _241;
    reg f_lane1_out;
    wire _948;
    wire _949;
    wire _912;
    wire _909;
    wire [13:0] _900;
    wire [15:0] _901;
    wire [14:0] _897;
    wire [15:0] _898;
    wire [15:0] _902;
    wire [14:0] _894;
    wire [15:0] _895;
    wire _892;
    wire [15:0] _903;
    reg [15:0] _906;
    wire _907;
    wire _891;
    wire _908;
    wire _883;
    wire [17:0] _860;
    wire [18:0] _854;
    reg [18:0] _857;
    wire _858;
    wire _859;
    wire [18:0] _861;
    wire [17:0] _852;
    wire _850;
    wire _851;
    wire [18:0] _853;
    wire _862;
    wire [17:0] _847;
    wire _842;
    wire _841;
    wire _843;
    wire [16:0] _837;
    wire _830;
    wire [1:0] _831;
    wire [3:0] _832;
    wire [7:0] _833;
    wire [15:0] _834;
    wire [16:0] _835;
    wire [16:0] _828;
    wire [16:0] _836;
    wire _821;
    wire _5514;
    wire _5511;
    wire _5512;
    wire _5513;
    wire _886;
    wire _887;
    wire [15:0] _827;
    wire [15:0] _5497;
    wire [15:0] _5498;
    wire [15:0] _5499;
    wire [15:0] _5501;
    wire [15:0] _5503;
    wire _5043;
    wire [16:0] _5035;
    reg [16:0] _5038;
    wire [16:0] _5029;
    wire [16:0] _5031;
    reg [16:0] _5034;
    wire [7:0] _243;
    wire [8:0] _5047;
    wire [7:0] _5049;
    wire [7:0] _5050;
    wire [7:0] _5051;
    wire [7:0] _5053;
    wire [7:0] _244;
    reg [7:0] _5020;
    wire [8:0] _5046;
    wire [8:0] _5048;
    wire _5054;
    wire _5055;
    wire _5056;
    wire _5058;
    wire _245;
    reg g_extra_0;
    wire [16:0] _5039;
    wire [16:0] _5025;
    wire _5040;
    wire _5023;
    wire _5022;
    wire _5024;
    wire _5041;
    wire _5044;
    wire _5021;
    wire _5045;
    wire [15:0] _5505;
    wire _5016;
    wire _5494;
    wire _5487;
    wire _2366;
    wire _2359;
    wire [2:0] _247;
    wire [2:0] _5476;
    wire [2:0] _5477;
    wire [2:0] _5472;
    wire _5468;
    wire _5466;
    wire _5467;
    wire _5469;
    wire [2:0] _5473;
    wire _5464;
    wire [2:0] _5478;
    wire [2:0] _5479;
    wire [2:0] _5458;
    wire [2:0] _5459;
    wire [2:0] _5454;
    wire _5450;
    wire _5448;
    wire _5449;
    wire _5451;
    wire [2:0] _5455;
    wire _5446;
    wire [2:0] _5460;
    wire [7:0] _5074;
    wire [7:0] _5075;
    wire [7:0] _248;
    reg [7:0] g_lim_0;
    wire [15:0] _1149;
    wire [15:0] _250;
    wire [14:0] _4337;
    wire [15:0] _4338;
    wire [15:0] _5076;
    wire [15:0] _5077;
    wire [15:0] _5078;
    wire [15:0] _5080;
    wire [15:0] _251;
    reg [15:0] g_sr_0;
    wire [3:0] _5066;
    wire [3:0] _253;
    wire _5067;
    wire [3:0] _5068;
    wire [7:0] _5070;
    wire [5:0] _255;
    wire [7:0] _5064;
    wire [7:0] _5071;
    wire [15:0] _5072;
    wire _5073;
    wire _5101;
    wire [5:0] _5087;
    wire _5088;
    wire [9:0] _5083;
    wire _5085;
    wire _5081;
    wire _257;
    wire _5082;
    wire _5086;
    wire _5089;
    wire _5091;
    wire _5092;
    wire _5093;
    wire _5094;
    wire _5095;
    wire _5097;
    wire _5099;
    wire _258;
    reg g_len_cap_0;
    wire _5102;
    wire _5104;
    wire _259;
    reg g_len_known_0;
    wire [15:0] _1150;
    wire [15:0] _5438;
    wire [15:0] _5439;
    wire [15:0] _5440;
    wire _5413;
    wire _4982;
    wire _4981;
    wire _4980;
    wire _4979;
    wire _4978;
    wire _4977;
    wire _4976;
    wire _4972;
    wire _4971;
    wire _4970;
    wire _4969;
    wire _4968;
    wire _4967;
    wire _4966;
    wire [7:0] _488;
    wire [7:0] _487;
    wire [7:0] _486;
    wire [7:0] _485;
    wire [7:0] _484;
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
    wire [3:0] _5118;
    wire [3:0] _260;
    reg [3:0] _472;
    reg [7:0] _489;
    wire _4763;
    wire _4764;
    wire _2519;
    wire _2520;
    wire [12:0] _2514;
    wire [11:0] _262;
    wire [12:0] _2513;
    wire [12:0] f_pkt_addr1;
    wire _2516;
    wire _2517;
    wire [11:0] _264;
    wire [11:0] _5131;
    wire [11:0] _5132;
    wire [11:0] _5129;
    wire _5127;
    wire [11:0] _5130;
    wire _2508;
    wire f_pkt_wr1;
    wire _5120;
    wire _5122;
    wire _5124;
    wire _265;
    reg f_pkt_wv1;
    wire _2490;
    wire _2510;
    wire _2485;
    wire f_pkt_push1;
    wire _2511;
    wire f_pkt_acc1;
    wire [11:0] _5133;
    wire [11:0] _5135;
    wire [11:0] _266;
    reg [11:0] _459;
    wire _2512;
    wire _2518;
    wire _2521;
    wire _4760;
    wire _4755;
    wire _2387;
    wire _5143;
    wire _5145;
    wire _267;
    reg _4749;
    wire _4745;
    wire _4746;
    wire _4750;
    wire _4751;
    wire _4756;
    wire _4761;
    wire f_pkt_tx_req1;
    wire _5108;
    wire _5169;
    wire [6:0] _448;
    wire _5149;
    wire [6:0] _269;
    wire _5147;
    wire _5150;
    wire [6:0] _5152;
    wire [6:0] _5153;
    wire [6:0] _270;
    reg [6:0] _450;
    wire [12:0] _2429;
    wire _2543;
    wire _2544;
    wire [12:0] _2538;
    wire [11:0] _272;
    wire [12:0] _2537;
    wire [12:0] f_pkt_addr0;
    wire _2540;
    wire _2541;
    wire [11:0] _274;
    wire [11:0] _5159;
    wire [11:0] _5156;
    wire _5154;
    wire [11:0] _5157;
    wire [11:0] _5160;
    wire [11:0] _5162;
    wire [11:0] _275;
    reg [11:0] _462;
    wire _2536;
    wire _2542;
    wire _2545;
    wire [1:0] _5165;
    wire [1:0] _5167;
    wire [1:0] _276;
    reg [1:0] _2506;
    wire _2532;
    wire f_pkt_wr0;
    wire _2530;
    wire _2534;
    wire _2525;
    wire f_pkt_push0;
    wire _2535;
    wire f_pkt_acc0;
    wire _5171;
    wire _5173;
    wire _277;
    reg f_pkt_wv0;
    wire _4740;
    wire _4741;
    wire _5105;
    wire _5106;
    wire _5107;
    wire f_pkt_g1;
    wire _5174;
    wire _5176;
    wire _5178;
    wire _278;
    reg _4759;
    wire [7:0] _5182;
    wire [7:0] _279;
    reg [7:0] _5181;
    wire [7:0] _280;
    wire _4116;
    wire _4117;
    wire [8:0] _4114;
    reg [8:0] _4118;
    wire _4110;
    wire _4111;
    reg [8:0] _4112;
    wire _4104;
    wire _4105;
    reg [8:0] _4106;
    wire _4098;
    wire _4099;
    reg [8:0] _4100;
    wire _4092;
    wire _4093;
    reg [8:0] _4094;
    wire _4086;
    wire _4087;
    reg [8:0] _4088;
    wire _4080;
    wire _4081;
    reg [8:0] _4082;
    wire _4074;
    wire _4075;
    reg [8:0] _4076;
    wire _4068;
    wire _4069;
    reg [8:0] _4070;
    wire _4062;
    wire _4063;
    reg [8:0] _4064;
    wire _4056;
    wire _4057;
    reg [8:0] _4058;
    wire _4050;
    wire _4051;
    reg [8:0] _4052;
    wire _4044;
    wire _4045;
    reg [8:0] _4046;
    wire _4038;
    wire _4039;
    reg [8:0] _4040;
    wire _4032;
    wire _4033;
    reg [8:0] _4034;
    wire _4026;
    wire _4027;
    reg [8:0] _4028;
    wire _4020;
    wire _4021;
    reg [8:0] _4022;
    wire _4014;
    wire _4015;
    reg [8:0] _4016;
    wire _4008;
    wire _4009;
    reg [8:0] _4010;
    wire _4002;
    wire _4003;
    reg [8:0] _4004;
    wire _3996;
    wire _3997;
    reg [8:0] _3998;
    wire _3990;
    wire _3991;
    reg [8:0] _3992;
    wire _3984;
    wire _3985;
    reg [8:0] _3986;
    wire _3978;
    wire _3979;
    reg [8:0] _3980;
    wire _3972;
    wire _3973;
    reg [8:0] _3974;
    wire _3966;
    wire _3967;
    reg [8:0] _3968;
    wire _3960;
    wire _3961;
    reg [8:0] _3962;
    wire _3954;
    wire _3955;
    reg [8:0] _3956;
    wire _3948;
    wire _3949;
    reg [8:0] _3950;
    wire _3942;
    wire _3943;
    reg [8:0] _3944;
    wire _3936;
    wire _3937;
    reg [8:0] _3938;
    wire [4:0] _5184;
    wire [4:0] _5185;
    wire [4:0] _281;
    reg [4:0] _3928;
    wire _3930;
    wire _3931;
    wire _5192;
    wire [7:0] _5193;
    wire [7:0] _5191;
    wire [7:0] _5194;
    wire [7:0] _282;
    reg [7:0] _5190;
    wire [7:0] _5310;
    wire [7:0] _5202;
    wire [7:0] _5200;
    wire [7:0] _5203;
    wire [7:0] _5204;
    wire [7:0] _283;
    reg [7:0] _5199;
    wire _3904;
    wire [7:0] _3906;
    wire _3902;
    wire [7:0] _3903;
    wire [7:0] _3907;
    wire [1:0] _3897;
    wire [7:0] _3899;
    wire [1:0] _3895;
    wire [7:0] _3896;
    wire [7:0] _3900;
    wire [2:0] _3890;
    wire [7:0] _3892;
    wire [2:0] _3888;
    wire [7:0] _3889;
    wire [7:0] _3893;
    wire [3:0] _3883;
    wire [7:0] _3885;
    wire [3:0] _3881;
    wire [7:0] _3882;
    wire [7:0] _3886;
    wire [4:0] _3876;
    wire [7:0] _3878;
    wire [4:0] _3874;
    wire [7:0] _3875;
    wire [7:0] _3879;
    wire [5:0] _3869;
    wire [7:0] _3871;
    wire [5:0] _3867;
    wire [7:0] _3868;
    wire [7:0] _3872;
    wire [6:0] _3862;
    wire [7:0] _3864;
    wire [6:0] _3860;
    wire [7:0] _3861;
    wire [7:0] _3865;
    wire _5208;
    wire _5210;
    wire _5206;
    wire _5212;
    wire _5213;
    wire _284;
    reg f_rx_msb;
    wire [7:0] _3858;
    wire [2:0] _3853;
    wire [2:0] _3854;
    reg [7:0] _3908;
    wire [3:0] _5272;
    wire [3:0] _5271;
    wire [7:0] _5273;
    wire [1:0] _5269;
    wire [5:0] _5268;
    wire [7:0] _5270;
    wire _5266;
    wire [6:0] _5265;
    wire [7:0] _5267;
    reg [7:0] _5274;
    wire [3:0] _5262;
    wire [3:0] _5261;
    wire [7:0] _5263;
    wire [5:0] _5259;
    wire [1:0] _5258;
    wire [7:0] _5260;
    wire [6:0] _5256;
    reg [7:0] _5253;
    wire [3:0] _5246;
    wire [7:0] _5247;
    wire [5:0] _5242;
    wire [7:0] _5243;
    wire [6:0] _5238;
    wire [7:0] _5239;
    wire _5236;
    wire [7:0] _5240;
    wire _5235;
    wire [7:0] _5244;
    wire _5234;
    wire [7:0] _5248;
    wire [7:0] _5254;
    wire _5255;
    wire [7:0] _5257;
    reg [7:0] _5264;
    reg [7:0] _5275;
    wire [7:0] _5276;
    wire [7:0] _285;
    reg [7:0] f_rx_sr;
    wire [7:0] _3909;
    reg [7:0] f_eng_d;
    wire _5201;
    wire _5305;
    wire _5195;
    wire _5196;
    wire _5303;
    wire [3:0] _5292;
    wire [1:0] _5231;
    wire [4:0] _287;
    wire [2:0] _5228;
    wire [2:0] _5227;
    wire _5229;
    wire [1:0] _5232;
    wire [4:0] _5221;
    wire [4:0] _5220;
    wire [4:0] _5219;
    wire [4:0] _5218;
    wire [4:0] _5217;
    wire [4:0] _5216;
    wire [4:0] _5215;
    wire [39:0] _289;
    wire [4:0] _5214;
    reg [4:0] _5222;
    wire [1:0] _5223;
    wire _5225;
    wire _5226;
    wire [1:0] _5233;
    reg [4:0] _5289;
    wire [4:0] _5284;
    wire [4:0] _5290;
    wire _5291;
    wire [3:0] _5294;
    wire _5280;
    wire [3:0] _5282;
    wire _5278;
    wire [3:0] _5295;
    wire _5277;
    wire [3:0] _5296;
    wire [3:0] _5297;
    wire [3:0] _290;
    reg [3:0] f_rx_n;
    wire _2254;
    wire _2255;
    wire [2:0] _2245;
    wire [2:0] _2244;
    wire [2:0] _2243;
    wire [2:0] _2242;
    reg [2:0] f_w_rx_pin;
    wire _2247;
    wire _2241;
    wire f_partial;
    wire _2249;
    wire _2256;
    wire [1:0] _2234;
    wire [1:0] _2233;
    wire [1:0] _2232;
    wire [1:0] _2231;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2239;
    wire _2240;
    wire _2257;
    reg f_eng_push;
    wire _2266;
    wire _2263;
    wire _2264;
    wire _2262;
    wire _2265;
    wire _2267;
    wire _5306;
    wire _292;
    reg _5300;
    wire _293;
    wire _5301;
    wire _294;
    wire _5308;
    wire _295;
    reg f_eng_wait;
    wire [7:0] _5309;
    wire [7:0] _5311;
    wire [7:0] _5312;
    wire [7:0] _296;
    wire [7:0] _297;
    wire [8:0] _3917;
    wire [7:0] _299;
    wire _301;
    wire [8:0] _3916;
    wire [8:0] _3918;
    reg [8:0] _3932;
    wire [4:0] _5318;
    wire _5315;
    wire _2368;
    wire _2369;
    wire _2370;
    wire _2371;
    wire _2352;
    wire _2353;
    wire _2354;
    wire _2355;
    wire _2372;
    wire _2337;
    wire [1:0] _2332;
    wire [1:0] _2330;
    wire [1:0] _2329;
    wire [1:0] _2328;
    wire [1:0] _2327;
    reg [1:0] _2331;
    wire [1:0] f_a_tx_op;
    wire _2335;
    wire _2338;
    wire _5313;
    wire _5314;
    wire _302;
    wire _5316;
    wire [4:0] _5319;
    wire [4:0] _303;
    reg [4:0] _3915;
    reg [8:0] _4119;
    wire [7:0] _4120;
    wire _4959;
    wire _4960;
    wire [7:0] _4961;
    wire _304;
    wire _2364;
    wire _2362;
    wire _2363;
    wire _2365;
    wire [7:0] _4963;
    wire [6:0] _5326;
    wire [7:0] _5327;
    wire [6:0] _5324;
    wire [7:0] _5325;
    wire [7:0] _5328;
    wire [7:0] _5329;
    wire [7:0] _5330;
    wire [7:0] _5331;
    wire [7:0] _5332;
    wire [7:0] _5320;
    wire [7:0] _5321;
    wire [7:0] _5322;
    wire [7:0] _5323;
    wire [7:0] _5333;
    wire [7:0] _305;
    reg [7:0] g_byte;
    wire [7:0] _4964;
    wire _4965;
    wire [7:0] _4973;
    wire _307;
    wire [7:0] _4974;
    wire _4975;
    wire [2:0] _5341;
    wire [2:0] _5342;
    wire [2:0] _5343;
    wire [2:0] _5344;
    wire [2:0] _5345;
    wire [2:0] _5335;
    wire [2:0] _5336;
    wire [2:0] _5337;
    wire [2:0] _5338;
    wire [2:0] _5339;
    wire [2:0] _5346;
    wire [2:0] _5348;
    wire [2:0] _308;
    reg [2:0] g_bitpos;
    reg _4983;
    wire _310;
    wire [31:0] _312;
    wire [30:0] _5401;
    wire [31:0] _5403;
    wire _5394;
    wire _5395;
    wire [31:0] _5397;
    wire [30:0] _5391;
    wire [31:0] _5393;
    wire [31:0] _5398;
    wire [5:0] _314;
    wire [5:0] _5387;
    wire _5388;
    wire _5389;
    wire [9:0] _5382;
    wire _5384;
    wire _5385;
    wire _316;
    wire _5381;
    wire _5386;
    wire _5390;
    wire [31:0] _5399;
    wire [31:0] _5400;
    wire [5:0] _318;
    wire [5:0] _5358;
    wire [5:0] _5359;
    wire [5:0] _5360;
    wire [5:0] _5361;
    wire [5:0] _5352;
    wire [5:0] _5353;
    wire [5:0] _5354;
    wire [5:0] _5355;
    wire [5:0] _5356;
    wire [5:0] _5362;
    wire [5:0] _5363;
    wire [5:0] _5365;
    wire [5:0] _319;
    reg [5:0] g_left;
    wire _1195;
    wire _1196;
    wire _4357;
    wire _4356;
    wire _4358;
    wire _4359;
    wire [31:0] _5404;
    wire _1137;
    wire [31:0] _5405;
    wire [31:0] _5406;
    wire [31:0] _321;
    wire _5372;
    wire _5373;
    wire [31:0] _5375;
    wire [30:0] _5369;
    wire [31:0] _5371;
    wire [31:0] _5376;
    wire [30:0] _5366;
    wire [31:0] _5368;
    wire [31:0] _5377;
    wire [31:0] _5378;
    wire [31:0] _5379;
    wire [31:0] _5380;
    wire [31:0] _5407;
    wire [31:0] _5408;
    wire [31:0] _5410;
    wire [31:0] _322;
    reg [31:0] g_crc;
    wire _4363;
    wire _4364;
    wire _4984;
    wire _4985;
    wire _5411;
    wire _5412;
    wire _5414;
    wire _5416;
    wire _323;
    reg g_last;
    wire _988;
    wire _985;
    wire _989;
    wire _5418;
    wire _5419;
    wire _5420;
    wire _5422;
    wire _324;
    reg g_prev;
    wire _982;
    wire _5423;
    wire _5424;
    wire _325;
    reg _978;
    wire _974;
    wire _5426;
    wire _5428;
    wire _5430;
    wire _326;
    reg _972;
    wire _968;
    wire _969;
    wire _973;
    wire _975;
    wire _979;
    wire _967;
    wire _983;
    wire _990;
    wire _991;
    wire _992;
    wire [15:0] _5441;
    wire [15:0] _5432;
    wire [15:0] _5433;
    wire [15:0] _5434;
    wire [15:0] _5435;
    wire [15:0] _5436;
    wire [15:0] _5442;
    wire [15:0] _5444;
    wire [15:0] _327;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1190;
    wire _1197;
    wire [2:0] _5461;
    wire [2:0] _5462;
    wire [2:0] _5480;
    wire [2:0] _5482;
    wire [2:0] _328;
    reg [2:0] g_run;
    wire _964;
    wire [1:0] _330;
    wire _959;
    wire _960;
    wire _965;
    wire _2356;
    wire _2357;
    wire _2360;
    wire _931;
    wire _932;
    reg _928;
    wire _929;
    wire _921;
    wire _920;
    wire _919;
    wire _918;
    wire _917;
    wire _916;
    wire _915;
    wire _914;
    wire [2:0] _332;
    reg _922;
    reg _925;
    wire _930;
    wire _334;
    wire _933;
    wire _1185;
    wire _889;
    wire _890;
    wire _1182;
    wire _1181;
    wire _1183;
    wire _1186;
    wire _1187;
    wire _1188;
    wire _1179;
    wire _1178;
    wire _1180;
    wire _1189;
    wire _2361;
    wire _2367;
    wire _5483;
    wire _5484;
    wire _5485;
    wire _5489;
    wire _5126;
    wire _5491;
    wire _5139;
    wire _5137;
    wire _5140;
    wire _5141;
    wire _5493;
    wire _335;
    reg _4754;
    wire _5495;
    wire _336;
    wire _1174;
    wire _338;
    wire _1175;
    wire _1176;
    wire _1177;
    wire _5013;
    wire _5012;
    wire _5014;
    wire _5015;
    wire _5017;
    wire [15:0] _5506;
    wire [15:0] _5508;
    wire [15:0] _339;
    reg [15:0] g_ph;
    wire _885;
    wire _815;
    wire _814;
    wire _813;
    wire _812;
    wire _811;
    wire _810;
    wire _809;
    wire _808;
    reg _816;
    reg _819;
    wire _820;
    wire _839;
    wire _840;
    wire _888;
    wire [17:0] _879;
    wire _877;
    wire _878;
    wire [18:0] _880;
    wire [17:0] _875;
    wire [14:0] _866;
    wire [15:0] _867;
    reg [15:0] _870;
    wire [18:0] _872;
    wire _873;
    wire _874;
    wire [18:0] _876;
    wire _881;
    wire _5509;
    wire _5510;
    wire _5515;
    wire _5517;
    wire _340;
    reg g_hoff;
    wire _822;
    wire [16:0] _838;
    wire [18:0] _844;
    wire _845;
    wire _846;
    wire [18:0] _848;
    wire [17:0] _803;
    wire [18:0] _796;
    wire [15:0] _342;
    wire [14:0] _792;
    wire [18:0] _794;
    wire [18:0] _797;
    reg [18:0] _800;
    wire _801;
    wire _802;
    wire [18:0] _804;
    wire _849;
    wire _863;
    wire _788;
    wire _789;
    wire _786;
    wire _790;
    wire _864;
    wire _882;
    wire _884;
    wire _910;
    wire _782;
    wire _783;
    wire _780;
    wire _784;
    wire _777;
    reg _774;
    wire _767;
    wire _766;
    wire _765;
    wire _764;
    wire _763;
    wire _762;
    wire _761;
    wire _760;
    wire [2:0] _344;
    reg _768;
    reg _771;
    wire _775;
    wire _776;
    wire _778;
    wire _785;
    wire _913;
    wire _934;
    wire [1:0] _346;
    wire _942;
    wire _943;
    wire _348;
    wire _939;
    wire _350;
    wire _352;
    wire _936;
    wire _937;
    wire _938;
    wire _940;
    wire _944;
    wire _945;
    wire _950;
    wire [1:0] _5527;
    wire [1:0] _5579;
    wire _1172;
    wire [1:0] _5581;
    wire _5350;
    wire [1:0] _5588;
    wire _753;
    wire [1:0] _5595;
    wire _750;
    wire _751;
    wire [1:0] _5597;
    wire [1:0] _353;
    reg [1:0] g_mode;
    wire _758;
    wire _759;
    wire _935;
    wire _1138;
    wire _1152;
    wire _1161;
    wire g_rx_push;
    reg g_push_r;
    wire _1215;
    wire _1218;
    wire _5186;
    wire _5187;
    wire _5599;
    wire _5602;
    wire _354;
    reg _1136;
    wire _1221;
    wire _1220;
    wire _1222;
    wire _1100;
    wire _1101;
    wire _1094;
    wire [2:0] _1088;
    wire _1083;
    wire g_tx_bit_0;
    wire _1084;
    wire _1085;
    wire _1086;
    wire [2:0] _1089;
    wire _1091;
    wire _1092;
    wire _1057;
    wire _1093;
    wire _1095;
    reg _1098;
    wire _1050;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1099;
    wire _1102;
    wire _4524;
    wire _356;
    wire _4525;
    wire _357;
    wire _3923;
    wire _3925;
    wire _5603;
    wire [5:0] _5609;
    reg [5:0] _5612;
    wire [5:0] _358;
    wire f_tx_empty;
    wire _2346;
    wire _2347;
    wire _2349;
    wire [7:0] _4795;
    wire [6:0] _5619;
    wire [7:0] _5620;
    wire [6:0] _5617;
    wire [7:0] _5618;
    wire [7:0] _5621;
    wire [7:0] _5622;
    wire [7:0] _5623;
    wire [7:0] _5624;
    wire [7:0] _5625;
    wire [7:0] _5613;
    wire [7:0] _5614;
    wire [7:0] _5615;
    wire [7:0] _5616;
    wire [7:0] _5626;
    wire [7:0] _359;
    reg [7:0] g_byte_0;
    wire [7:0] _4796;
    wire _4797;
    wire [7:0] _4805;
    wire _361;
    wire [7:0] _4806;
    wire _4807;
    wire [2:0] _5634;
    wire [5:0] _363;
    wire [5:0] _1041;
    wire _1042;
    wire _1043;
    wire [9:0] _1037;
    wire _1039;
    wire _1040;
    wire _1044;
    wire _1045;
    wire [2:0] _5635;
    wire [2:0] _5636;
    wire [2:0] _5637;
    wire [2:0] _5638;
    wire [2:0] _5628;
    wire [2:0] _5629;
    wire [2:0] _5630;
    wire [2:0] _5631;
    wire [2:0] _5632;
    wire [2:0] _5639;
    wire [2:0] _5641;
    wire [2:0] _364;
    reg [2:0] g_bitpos_0;
    reg _4815;
    wire _366;
    wire [31:0] _368;
    wire [30:0] _5694;
    wire [31:0] _5696;
    wire _5687;
    wire _5688;
    wire [31:0] _5690;
    wire [30:0] _5684;
    wire [31:0] _5686;
    wire [31:0] _5691;
    wire [5:0] _370;
    wire [5:0] _5680;
    wire _5681;
    wire _5682;
    wire [9:0] _5675;
    wire _5677;
    wire _5678;
    wire _372;
    wire _5674;
    wire _5679;
    wire _5683;
    wire [31:0] _5692;
    wire _1022;
    wire _1036;
    wire [31:0] _5693;
    wire [5:0] _374;
    wire [5:0] _5651;
    wire [5:0] _5652;
    wire [5:0] _5653;
    wire [5:0] _5654;
    wire [5:0] _5645;
    wire [5:0] _5646;
    wire [5:0] _5647;
    wire [5:0] _5648;
    wire [5:0] _5649;
    wire [5:0] _5655;
    wire [5:0] _5656;
    wire [5:0] _5658;
    wire [5:0] _375;
    reg [5:0] g_left_0;
    wire _1079;
    wire _1080;
    wire _4433;
    wire _4432;
    wire _4434;
    wire _4435;
    wire [31:0] _5697;
    wire _1021;
    wire [31:0] _5698;
    wire [31:0] _5699;
    wire [31:0] _377;
    wire _5665;
    wire _5666;
    wire [31:0] _5668;
    wire [30:0] _5662;
    wire [31:0] _5664;
    wire [31:0] _5669;
    wire [30:0] _5659;
    wire [31:0] _5661;
    wire [31:0] _5670;
    wire [31:0] _5671;
    wire [31:0] _5672;
    wire [31:0] _5673;
    wire [31:0] _5700;
    wire [31:0] _5701;
    wire [31:0] _5703;
    wire [31:0] _378;
    reg [31:0] g_crc_0;
    wire _4439;
    wire _4440;
    wire _4816;
    wire _4817;
    wire _5704;
    wire _5705;
    wire _5707;
    wire _5709;
    wire _379;
    reg g_last_0;
    wire _737;
    wire _734;
    wire _738;
    wire _5711;
    wire _5712;
    wire _5713;
    wire _5715;
    wire _380;
    reg g_prev_0;
    wire _731;
    wire _5716;
    wire _5717;
    wire _381;
    reg _727;
    wire _723;
    wire _5719;
    wire _5721;
    wire _5723;
    wire _382;
    reg _721;
    wire _717;
    wire _718;
    wire _722;
    wire _724;
    wire _728;
    wire _716;
    wire _732;
    wire _739;
    wire _740;
    wire _741;
    wire [15:0] _5734;
    wire [15:0] _5725;
    wire [15:0] _5726;
    wire [15:0] _5727;
    wire [15:0] _5728;
    wire [15:0] _5729;
    wire [15:0] _5735;
    wire [15:0] _5737;
    wire [15:0] _383;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1074;
    wire _1081;
    wire [2:0] _5754;
    wire [2:0] _5755;
    wire [2:0] _5773;
    wire [2:0] _5775;
    wire [2:0] _384;
    reg [2:0] g_run_0;
    wire _713;
    wire [1:0] _386;
    wire _708;
    wire _709;
    wire _714;
    wire _2340;
    wire _2341;
    wire _2344;
    wire _680;
    wire _681;
    reg _677;
    wire _678;
    wire _670;
    wire _669;
    wire _668;
    wire _667;
    wire _666;
    wire _665;
    wire _664;
    wire _663;
    wire [2:0] _388;
    reg _671;
    reg _674;
    wire _679;
    wire _390;
    wire _682;
    wire _1069;
    wire _638;
    wire _639;
    wire _1066;
    wire _1065;
    wire _1067;
    wire _1070;
    wire _1071;
    wire _1072;
    wire _1063;
    wire _1062;
    wire _1064;
    wire _1073;
    wire _2345;
    wire _2351;
    wire _5776;
    wire _5777;
    wire _5778;
    wire _5782;
    wire _5784;
    wire _5786;
    wire _391;
    reg _4731;
    wire _5788;
    wire _392;
    wire _1058;
    wire _1059;
    wire _1060;
    wire _1061;
    wire _4845;
    wire _4844;
    wire _4846;
    wire _4847;
    wire _4849;
    wire [15:0] _5799;
    wire [15:0] _5801;
    wire [15:0] _393;
    reg [15:0] g_ph_0;
    wire _634;
    wire _563;
    wire _562;
    wire _561;
    wire _560;
    wire _559;
    wire _558;
    wire _557;
    wire [7:0] _395;
    reg [7:0] _555;
    wire _556;
    reg _564;
    reg _567;
    wire _568;
    wire _588;
    wire _589;
    wire _637;
    wire [17:0] _628;
    wire _626;
    wire _627;
    wire [18:0] _629;
    wire [17:0] _624;
    wire [14:0] _615;
    wire [15:0] _616;
    reg [15:0] _619;
    wire gnd;
    wire [18:0] _621;
    wire _622;
    wire _623;
    wire [18:0] _625;
    wire _630;
    wire _5802;
    wire _5803;
    wire _5808;
    wire _5810;
    wire _396;
    reg g_hoff_0;
    wire _570;
    wire [16:0] _587;
    wire [18:0] _593;
    wire _594;
    wire _595;
    wire [18:0] _597;
    wire [17:0] _548;
    wire [18:0] _541;
    wire [15:0] _398;
    wire [14:0] _537;
    wire [18:0] _539;
    wire [18:0] _542;
    reg [18:0] _545;
    wire _546;
    wire _547;
    wire [18:0] _549;
    wire _598;
    wire _612;
    wire _533;
    wire _534;
    wire _531;
    wire _535;
    wire _613;
    wire _631;
    wire _633;
    wire _659;
    wire [1:0] _400;
    wire _527;
    wire _528;
    wire _529;
    wire _522;
    reg _519;
    wire _512;
    wire _511;
    wire _510;
    wire _509;
    wire _508;
    wire _507;
    wire _506;
    wire _505;
    wire [2:0] _402;
    reg _513;
    reg _516;
    wire _520;
    wire _521;
    wire _523;
    wire _530;
    wire _662;
    wire _404;
    wire _683;
    wire _500;
    wire _501;
    wire _684;
    wire [1:0] _5872;
    wire _1056;
    wire [1:0] _5874;
    wire _5643;
    wire [1:0] _5881;
    wire _495;
    wire [1:0] _5888;
    wire _492;
    wire _493;
    wire [1:0] _5890;
    wire [1:0] _405;
    reg [1:0] g_mode_0;
    wire _525;
    wire _2388;
    wire _4944;
    wire _5896;
    wire _4940;
    wire [2:0] _3561;
    wire [2:0] _3560;
    wire [2:0] _3559;
    wire [2:0] _3558;
    reg [2:0] f_w_tx_pin;
    wire _3554;
    wire _3553;
    wire _3552;
    wire _3551;
    reg _3555;
    wire _5891;
    wire _5892;
    wire [2:0] _5894;
    wire [2:0] _406;
    wire _4938;
    wire _4941;
    wire _4942;
    wire _5898;
    wire _407;
    reg _4726;
    wire _409;
    wire _4722;
    wire _411;
    wire _4723;
    wire _4727;
    wire _4728;
    wire _4733;
    wire _4738;
    wire f_pkt_tx_req0;
    wire _4945;
    wire _4720;
    wire _2497;
    wire _2501;
    wire _4719;
    wire _4721;
    wire f_pkt_g0;
    wire _5899;
    wire _5901;
    wire _5903;
    wire _413;
    wire f_spec_we;
    wire _5905;
    wire _414;
    reg _2493;
    wire f_rmw_go;
    wire [11:0] _5117;
    wire [7:0] _5906;
    wire _2499;
    wire _416;
    wire _2498;
    wire f_store_we;
    wire [7:0] _5907;
    wire [7:0] _5909;
    wire _2495;
    wire f_fetch_rd;
    wire [7:0] _5912;
    wire [127:0] _5998;
    reg [127:0] _6005;
    wire [127:0] _417;
    wire _6008;
    wire [127:0] _6009;
    wire _6006;
    wire [127:0] _6010;
    wire [127:0] _418;
    reg [127:0] _1279;
    wire [7:0] _1340;
    wire _1338;
    wire _1339;
    wire [7:0] _1342;
    wire _1343;
    wire [2:0] _1382;
    wire _1409;
    wire [2:0] _1410;
    wire _1465;
    wire [2:0] _1466;
    wire _1577;
    wire [2:0] _1578;
    reg [2:0] f_adjage0;
    reg [2:0] _4597;
    wire [2:0] _4599;
    wire [15:0] _6025;
    wire [15:0] _6022;
    wire _6018;
    wire _6019;
    wire [8:0] _1371;
    wire _1372;
    wire [5:0] _1369;
    wire [5:0] _1368;
    wire _1370;
    wire [8:0] _6011;
    wire [8:0] _6012;
    wire [8:0] _6014;
    wire [8:0] _419;
    reg [8:0] _1364;
    wire [2:0] _1365;
    wire _1367;
    wire [1:0] _1361;
    reg f_tick;
    wire _6020;
    wire [15:0] _6023;
    wire _6015;
    wire _6016;
    wire [15:0] _6026;
    wire [15:0] _6028;
    wire [15:0] _420;
    reg [15:0] _1321;
    wire [1:0] _1764;
    reg [15:0] _1765;
    wire _1767;
    wire _1849;
    wire [1:0] _1304;
    wire [3:0] _1305;
    wire [7:0] _1306;
    wire [111:0] _1732;
    wire [7:0] f_chgmask3;
    wire [111:0] _1726;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6034;
    wire [7:0] _6035;
    wire [7:0] _6036;
    wire [7:0] f_watch;
    wire [7:0] _6031;
    wire [7:0] _6032;
    wire [7:0] _6037;
    wire _422;
    wire _6029;
    wire [7:0] _6038;
    reg [7:0] _6041;
    wire [7:0] f_kept;
    wire [7:0] _1307;
    reg [7:0] _1301;
    wire [7:0] f_chg_now;
    wire _6043;
    wire [7:0] _6045;
    wire _6042;
    wire [7:0] _6046;
    wire [7:0] _6048;
    wire [7:0] _424;
    reg [7:0] f_changed;
    wire [7:0] _1303;
    wire [7:0] f_changed_all;
    wire [7:0] _1758;
    wire _1760;
    wire _1761;
    wire [7:0] f_chgmask1;
    wire _1757;
    wire _1762;
    wire [7:0] _1751;
    wire [7:0] _1749;
    wire vdd;
    wire _426;
    wire _428;
    wire [7:0] _430;
    reg [7:0] _504;
    reg [7:0] f_pins_s;
    wire [7:0] _1750;
    wire [7:0] _1752;
    wire _1754;
    wire [111:0] _1720;
    wire f_valid1;
    wire _1755;
    wire _1763;
    wire _1850;
    wire _1860;
    wire _1899;
    wire _1900;
    wire _1904;
    wire f_fire1;
    wire [1:0] _2228;
    wire [1:0] f_winner;
    reg [2:0] _4584;
    wire [2:0] f_a_rst;
    wire _6049;
    wire _1264;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6050;
    wire [15:0] _6060;
    wire [15:0] _6062;
    wire [15:0] _431;
    reg [15:0] f_clk0;
    wire [1:0] _2584;
    reg [15:0] _2585;
    wire [15:0] _2583;
    wire _2586;
    wire [63:0] _1360;
    wire _2581;
    wire _2579;
    wire _2580;
    wire _2582;
    wire _2587;
    wire _2592;
    wire _2600;
    wire f_viol_now;
    wire [2:0] _6068;
    wire [2:0] _6071;
    wire _6064;
    wire [2:0] _6072;
    wire _6063;
    wire [2:0] _6075;
    wire [2:0] _6077;
    wire [2:0] _432;
    reg [2:0] f_beat;
    wire _6080;
    wire [127:0] _6081;
    wire _6078;
    wire [127:0] _6082;
    wire [127:0] _433;
    reg [127:0] _1270;
    wire [511:0] _1280;
    wire [111:0] _1281;
    wire f_valid0;
    wire _1292;
    wire _1314;
    wire _1608;
    wire _1658;
    wire _1705;
    wire f_in_eval;
    wire _1706;
    wire _1715;
    wire f_fire0;
    wire _1906;
    wire _2064;
    wire _2222;
    wire [1:0] _6101;
    wire _6086;
    wire [1:0] _6088;
    wire _6084;
    wire [1:0] _6102;
    wire _6083;
    wire [1:0] _6105;
    wire _435;
    wire [1:0] _6107;
    wire [1:0] _6109;
    wire [1:0] _436;
    reg [1:0] _1257;
    wire _2392;
    wire _438;
    wire _3674;
    wire _3676;
    wire _6111;
    wire _6121;
    wire _439;
    reg f_sweeping;
    wire _6134;
    wire _440;
    reg f_image_valid;
    wire _442;
    wire _2469;
    wire _2470;
    wire [7:0] _6167;
    wire [7:0] _443;
    reg [7:0] f_pout;
    wire _3599;
    wire [23:0] _445;
    wire [2:0] _3595;
    reg _3606;
    wire [7:0] _3670;
    wire [7:0] _6169;
    assign _463 = { _459,
                    _462 };
    assign _468 = 8'b00000000;
    assign _490 = _466 ? _489 : _469;
    assign _5 = _490;
    always @(posedge _428) begin
        if (_426)
            _469 <= _468;
        else
            _469 <= _5;
    end
    assign _701 = 3'b000;
    assign _742 = 3'b001;
    assign _743 = _741 ? _742 : _706;
    assign _704 = 3'b100;
    assign _703 = 3'b010;
    assign _705 = f_lane0_out ? _704 : _703;
    assign _706 = _699 ? _705 : _702;
    assign _744 = _684 ? _743 : _706;
    assign _746 = _495 ? _701 : _744;
    assign _748 = _493 ? _701 : _746;
    assign _8 = _748;
    always @(posedge _428) begin
        if (_426)
            _702 <= _701;
        else
            _702 <= _8;
    end
    assign _1019 = { _533,
                     _1012,
                     _1015,
                     _1018,
                     gnd,
                     _702 };
    assign _994 = _992 ? _742 : _957;
    assign _956 = f_lane1_out ? _704 : _703;
    assign _957 = _950 ? _956 : _953;
    assign _995 = _935 ? _994 : _957;
    assign _997 = _753 ? _701 : _995;
    assign _999 = _751 ? _701 : _997;
    assign _9 = _999;
    always @(posedge _428) begin
        if (_426)
            _953 <= _701;
        else
            _953 <= _9;
    end
    assign _1009 = { _788,
                     _1002,
                     _1005,
                     _1008,
                     gnd,
                     _953 };
    assign _1020 = { _1009,
                     _1019 };
    assign _1129 = 8'b00000001;
    assign _1130 = _1124 + _1129;
    assign _1125 = 8'b11111111;
    assign _1126 = _1124 == _1125;
    assign _1127 = ~ _1126;
    assign _1118 = ~ g_rx_push_0;
    assign _1115 = _1089 == _701;
    assign _1116 = ~ _1115;
    assign _1112 = _500 | _533;
    assign _1109 = ~ _1056;
    assign _1110 = _493 & _1109;
    assign _1111 = _1110 & _409;
    assign _1113 = _1111 & _1112;
    assign _1117 = _1113 & _1116;
    assign _1119 = _1117 & _1118;
    assign _1108 = _1102 & _1107;
    assign _1120 = _1108 | _1119;
    assign _1121 = _1120 | _39;
    assign _1128 = _1121 & _1127;
    assign _1131 = _1128 ? _1130 : _1124;
    assign _1133 = _16 ? _468 : _1131;
    assign _11 = _1133;
    always @(posedge _428) begin
        if (_426)
            _1124 <= _468;
        else
            _1124 <= _11;
    end
    assign _1248 = _1242 + _1129;
    assign _1244 = _1242 == _1125;
    assign _1245 = ~ _1244;
    assign _1236 = ~ g_rx_push;
    assign _1233 = _1205 == _701;
    assign _1234 = ~ _1233;
    assign _1230 = _758 | _788;
    assign _1227 = ~ _1172;
    assign _1228 = _751 & _1227;
    assign _1229 = _1228 & _352;
    assign _1231 = _1229 & _1230;
    assign _1235 = _1231 & _1234;
    assign _1237 = _1235 & _1236;
    assign _1107 = _356 ? _1106 : _1104;
    assign _1225 = _1222 & _1107;
    assign _1226 = _1224 | _1225;
    assign _1238 = _1226 | _1237;
    assign _1239 = _1238 | _38;
    assign _1246 = _1239 & _1245;
    assign _1249 = _1246 ? _1248 : _1242;
    assign _1251 = _16 ? _468 : _1249;
    assign _12 = _1251;
    always @(posedge _428) begin
        if (_426)
            _1242 <= _468;
        else
            _1242 <= _12;
    end
    assign _2280 = _2274 + _1129;
    assign _2276 = _2274 == _1125;
    assign _2277 = ~ _2276;
    assign _2270 = _2267 & _1104;
    assign _2271 = _2269 | _2270;
    assign _2278 = _2271 & _2277;
    assign _2281 = _2278 ? _2280 : _2274;
    assign _2283 = _16 ? _468 : _2281;
    assign _13 = _2283;
    always @(posedge _428) begin
        if (_426)
            _2274 <= _468;
        else
            _2274 <= _13;
    end
    assign _2295 = _2289 + _1129;
    assign _2291 = _2289 == _1125;
    assign _2292 = ~ _2291;
    assign _2293 = _2286 & _2292;
    assign _2296 = _2293 ? _2295 : _2289;
    assign _2298 = _16 ? _468 : _2296;
    assign _14 = _2298;
    always @(posedge _428) begin
        if (_426)
            _2289 <= _468;
        else
            _2289 <= _14;
    end
    assign _2322 = _2316 + _1129;
    assign _2318 = _2316 == _1125;
    assign _2319 = ~ _2318;
    assign _2320 = _2313 & _2319;
    assign _2323 = _2320 ? _2322 : _2316;
    assign _16 = host_drop_clear;
    assign _2325 = _16 ? _468 : _2323;
    assign _17 = _2325;
    always @(posedge _428) begin
        if (_426)
            _2316 <= _468;
        else
            _2316 <= _17;
    end
    assign _2326 = { _2316,
                     _2289,
                     _2274,
                     _1242,
                     _1124 };
    assign _2375 = 1'b0;
    assign _2377 = 1'b1;
    assign _2339 = f_act_en & _2338;
    assign _2373 = _2339 & _2372;
    assign _2378 = _2373 ? _2377 : _2376;
    assign _2380 = _31 ? _2375 : _2378;
    assign _19 = _2380;
    always @(posedge _428) begin
        if (_426)
            _2376 <= _2375;
        else
            _2376 <= _19;
    end
    assign _2389 = { _2387,
                     _2388 };
    assign _2462 = _2458 ? _2450 : _2461;
    assign _2464 = _31 ? _701 : _2462;
    assign _24 = _2464;
    always @(posedge _428) begin
        if (_426)
            _2461 <= _701;
        else
            _2461 <= _24;
    end
    assign _2457 = ~ _2456;
    assign _2447 = _2394 ? _742 : _703;
    assign _2443 = 3'b011;
    assign _2444 = _2410 ? _2443 : _704;
    assign _2448 = _2405 ? _2447 : _2444;
    assign _2439 = 3'b101;
    assign _2438 = 3'b110;
    assign _2440 = _2424 ? _2439 : _2438;
    assign _2437 = 3'b111;
    assign _2441 = _2426 ? _2440 : _2437;
    assign _2449 = _2420 ? _2448 : _2441;
    assign _2425 = _239 & _356;
    assign _2421 = _416 | _56;
    assign _2422 = _2421 | _29;
    assign _2423 = _2422 | _212;
    assign _2424 = f_sweeping & _2423;
    assign _2426 = _2424 | _2425;
    assign _2434 = _2426 | _2433;
    assign _2416 = f_image_valid & _2415;
    assign _2417 = ~ _2416;
    assign _2418 = _442 & _2417;
    assign _2408 = _27[1:1];
    assign _2409 = _2408 & _2387;
    assign _27 = host_lane_we;
    assign _2406 = _27[0:0];
    assign _2407 = _2406 & _2388;
    assign _2410 = _2407 | _2409;
    assign _2419 = _2410 | _2418;
    assign _2402 = _2302 | _2401;
    assign _2398 = _56 & _2392;
    assign _2403 = _2398 & _2402;
    assign _2396 = ~ _2392;
    assign _29 = host_cov_re;
    assign _2395 = _56 | _29;
    assign _2397 = _2395 & _2396;
    assign _2404 = _2397 | _2403;
    assign _2393 = ~ _2392;
    assign _2390 = _416 | _413;
    assign _2394 = _2390 & _2393;
    assign _2405 = _2394 | _2404;
    assign _2420 = _2405 | _2419;
    assign _2435 = _2420 | _2434;
    assign _2450 = _2435 ? _2449 : _701;
    assign _2452 = _2450 == _701;
    assign _2453 = ~ _2452;
    assign _2458 = _2453 & _2457;
    assign _2466 = _2458 ? _2377 : _2456;
    assign _31 = host_err_clear;
    assign _2468 = _31 ? _2375 : _2466;
    assign _32 = _2468;
    always @(posedge _428) begin
        if (_426)
            _2456 <= _2375;
        else
            _2456 <= _32;
    end
    assign _2311 = _2307 == _2310;
    assign _2312 = ~ _2311;
    assign _2303 = _2299 & _2302;
    assign _2313 = _2303 & _2312;
    assign _2475 = _2313 ? _2377 : _2473;
    assign _2477 = _2470 ? _2375 : _2475;
    assign _34 = _2477;
    always @(posedge _428) begin
        if (_426)
            _2473 <= _2375;
        else
            _2473 <= _34;
    end
    assign _2286 = _293 & _2285;
    assign _2482 = _2286 ? _2377 : _2480;
    assign _2484 = _2470 ? _2375 : _2482;
    assign _36 = _2484;
    always @(posedge _428) begin
        if (_426)
            _2480 <= _2375;
        else
            _2480 <= _36;
    end
    assign _2523 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2523;
    assign _38 = f_pkt_drop1;
    assign _2547 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2547;
    assign _39 = f_pkt_drop0;
    assign _2554 = _39 | _38;
    assign _2552 = _357 & _1106;
    assign _2268 = ~ _2267;
    assign _2261 = f_eng_wait & f_eng_push;
    assign _2269 = _2261 & _2268;
    assign _1223 = ~ _1222;
    assign _1219 = _1136 & _1218;
    assign _1224 = _1219 & _1223;
    assign _2549 = _1224 | _2269;
    assign _40 = _2549;
    assign _2550 = f_rx_push & _1104;
    assign _2551 = _2550 | _40;
    assign _2553 = _2551 | _2552;
    assign _2555 = _2553 | _2554;
    assign _2560 = _2555 ? _2377 : _2558;
    assign _2562 = _2470 ? _2375 : _2560;
    assign _41 = _2562;
    always @(posedge _428) begin
        if (_426)
            _2558 <= _2375;
        else
            _2558 <= _41;
    end
    assign _2566 = _1360[61:61];
    assign _2567 = f_entry_now & _2566;
    assign _2572 = _2567 ? _2377 : _2570;
    assign _45 = host_irq_ack;
    assign _2574 = _45 ? _2375 : _2572;
    assign _2576 = _2470 ? _2375 : _2574;
    assign _46 = _2576;
    always @(posedge _428) begin
        if (_426)
            _2570 <= _2375;
        else
            _2570 <= _46;
    end
    assign _2605 = f_policy == _2604;
    assign _2607 = _2605 ? _2377 : _2565;
    assign _2603 = f_policy == _3511;
    assign _2609 = _2603 ? _2377 : _2607;
    assign _2610 = f_viol_now ? _2609 : _2565;
    assign _2611 = _2222 ? _2565 : _2610;
    assign _2578 = _1257 == _2689;
    assign _2612 = _2578 ? _2611 : _2565;
    assign _2614 = _2470 ? _2375 : _2612;
    assign _47 = _2614;
    always @(posedge _428) begin
        if (_426)
            _2565 <= _2375;
        else
            _2565 <= _47;
    end
    assign _2629 = ~ _2628;
    assign _49 = host_tx_wm;
    assign _2622 = { gnd,
                     _49 };
    assign _2623 = _2622 < _358;
    assign _2624 = ~ _2623;
    assign _51 = host_tx_wm_en;
    assign _2625 = _51 & _2624;
    assign _2617 = 5'b00001;
    assign _2615 = 5'b00000;
    assign _53 = host_rx_wm;
    assign _2616 = _53 == _2615;
    assign _2618 = _2616 ? _2617 : _53;
    assign _2619 = { gnd,
                     _2618 };
    assign _2620 = f_rx_rc < _2619;
    assign _2621 = ~ _2620;
    assign _2626 = _2621 | _2625;
    assign _2630 = _2626 | _2629;
    assign _2631 = _2630 | _2565;
    assign _2632 = _2631 | _2570;
    assign _2734 = ~ f_host_cov_we;
    assign _2733 = ~ _2401;
    assign _2735 = _2733 & _2734;
    assign _2732 = 32'b00000000000000000000000000000000;
    assign _2726 = ~ f_sweeping;
    assign _2724 = ~ _2302;
    assign _2722 = ~ _2401;
    assign _56 = host_cov_we;
    assign _2721 = _56 & _2392;
    assign _2723 = _2721 & _2722;
    assign _2725 = _2723 & _2724;
    assign f_host_cov_we = _2725 & _2726;
    assign _2728 = _2401 | f_host_cov_we;
    assign _2715 = _73[11:0];
    assign _2712 = _2705 < _2702;
    assign _2713 = _2687 & _2712;
    assign _2714 = _2713 ? _2702 : _2705;
    assign _2716 = _2714 < _2715;
    assign _2717 = _2716 ? _2715 : _2714;
    assign _2718 = _2698 ? _2714 : _2717;
    assign _2704 = 12'b000000000000;
    assign _2665 = 12'b111111111111;
    assign _2662 = _2660[11:0];
    assign _2659 = 13'b0000000000000;
    assign _2656 = 10'b0000000000;
    assign _2657 = { _2656,
                     _2653 };
    assign _2658 = _2649 - _2657;
    always @* begin
        case (f_winner)
        0:
            _2633 = f_adjage0;
        1:
            _2633 = f_adjage1;
        2:
            _2633 = f_adjage2;
        default:
            _2633 = f_adjage3;
        endcase
    end
    assign _57 = _2633;
    always @(posedge _428) begin
        if (_426)
            _2653 <= _701;
        else
            _2653 <= _57;
    end
    assign _2654 = { _2656,
                     _2653 };
    assign _2639 = 13'b1111111111111;
    assign _2638 = _2636[12:0];
    assign _2634 = 16'b0001111111111111;
    assign _2637 = _2634 < _2636;
    assign _2640 = _2637 ? _2639 : _2638;
    assign _58 = _2640;
    always @(posedge _428) begin
        if (_426)
            _2649 <= _2659;
        else
            _2649 <= _58;
    end
    assign _2655 = _2649 < _2654;
    assign _2660 = _2655 ? _2659 : _2658;
    assign _2646 = 13'b0111111111111;
    assign _2661 = _2646 < _2660;
    assign _2664 = _2661 ? _2665 : _2662;
    assign _2641 = 16'b1111111111111111;
    assign _2642 = _2636 == _2641;
    assign _59 = _2642;
    always @(posedge _428) begin
        if (_426)
            _2645 <= _2375;
        else
            _2645 <= _59;
    end
    assign _2666 = _2645 ? _2665 : _2664;
    assign _60 = _2666;
    always @(posedge _428) begin
        if (_426)
            _2705 <= _2704;
        else
            _2705 <= _60;
    end
    assign _2669 = _2636[11:0];
    always @* begin
        case (f_winner)
        0:
            _2635 = _1315;
        1:
            _2635 = _1764;
        2:
            _2635 = _1922;
        default:
            _2635 = _2080;
        endcase
    end
    always @* begin
        case (_2635)
        0:
            _2636 = f_clk0;
        1:
            _2636 = _1321;
        2:
            _2636 = _1324;
        default:
            _2636 = _1324;
        endcase
    end
    assign _2667 = 16'b0000111111111111;
    assign _2668 = _2667 < _2636;
    assign _2671 = _2668 ? _2665 : _2669;
    assign _61 = _2671;
    always @(posedge _428) begin
        if (_426)
            _2702 <= _2704;
        else
            _2702 <= _61;
    end
    assign _2706 = _2702 < _2705;
    assign _2707 = _2687 & _2706;
    assign _2708 = _2707 ? _2702 : _2705;
    assign _2699 = _73[23:12];
    assign _2709 = _2699 < _2708;
    assign _2710 = _2709 ? _2699 : _2708;
    assign _2698 = _2682 == _468;
    assign _2711 = _2698 ? _2708 : _2710;
    assign _2694 = _2692[7:0];
    assign _2689 = 2'b10;
    assign _2688 = 2'b01;
    assign _2673 = _2307 == _2310;
    assign _2672 = _2299 & _2302;
    assign _2674 = _2672 & _2673;
    assign _62 = _2674;
    always @(posedge _428) begin
        if (_426)
            _2687 <= _2375;
        else
            _2687 <= _62;
    end
    assign _2690 = _2687 ? _2689 : _2688;
    assign _2684 = 7'b0000000;
    assign _2691 = { _2684,
                     _2690 };
    assign _2682 = _73[31:24];
    assign _2683 = { gnd,
                     _2682 };
    assign _2692 = _2683 + _2691;
    assign _2693 = _2692[8:8];
    assign _2696 = _2693 ? _1125 : _2694;
    assign _2719 = { _2696,
                     _2711,
                     _2718 };
    assign _64 = host_cov_wdata;
    assign _2720 = _2401 ? _2719 : _64;
    always @(posedge _428) begin
        if (_2728)
            _2729[_2681] <= _2720;
    end
    assign _65 = _2310;
    always @(posedge _428) begin
        if (_426)
            _2680 <= _468;
        else
            _2680 <= _65;
    end
    assign _2307 = { _2306,
                     f_winner };
    assign _66 = _2307;
    always @(posedge _428) begin
        if (_426)
            _2310 <= _468;
        else
            _2310 <= _66;
    end
    assign _68 = host_cov_addr;
    assign _2677 = _2302 ? _2310 : _68;
    assign _2675 = ~ _2302;
    assign _70 = host_cover_en;
    assign _2299 = _2222 & _70;
    assign _2676 = _2299 & _2675;
    assign _71 = _2676;
    always @(posedge _428) begin
        if (_426)
            _2302 <= _2375;
        else
            _2302 <= _71;
    end
    assign _72 = _2302;
    always @(posedge _428) begin
        if (_426)
            _2401 <= _2375;
        else
            _2401 <= _72;
    end
    assign _2681 = _2401 ? _2680 : _2677;
    assign _2730 = _2729[_2681];
    always @(posedge _428) begin
        if (_2735)
            _2736 <= _2730;
    end
    assign _73 = _2736;
    assign _2737 = ~ f_sweeping;
    assign _2738 = _2392 & _2737;
    assign _2740 = _2738 ? _73 : _2732;
    assign _3288 = _2745 == _2437;
    assign _3289 = _2742 & _3288;
    assign _3286 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _428) begin
        if (_426)
            _3290 <= _3286;
        else
            if (_3289)
                _3290 <= _94;
    end
    assign _3282 = _2745 == _2438;
    assign _3283 = _2742 & _3282;
    always @(posedge _428) begin
        if (_426)
            _3284 <= _3286;
        else
            if (_3283)
                _3284 <= _94;
    end
    assign _3276 = _2745 == _2439;
    assign _3277 = _2742 & _3276;
    always @(posedge _428) begin
        if (_426)
            _3278 <= _3286;
        else
            if (_3277)
                _3278 <= _94;
    end
    assign _3270 = _2745 == _704;
    assign _3271 = _2742 & _3270;
    always @(posedge _428) begin
        if (_426)
            _3272 <= _3286;
        else
            if (_3271)
                _3272 <= _94;
    end
    assign _3264 = _2745 == _2443;
    assign _3265 = _2742 & _3264;
    always @(posedge _428) begin
        if (_426)
            _3266 <= _3286;
        else
            if (_3265)
                _3266 <= _94;
    end
    assign _3258 = _2745 == _703;
    assign _3259 = _2742 & _3258;
    always @(posedge _428) begin
        if (_426)
            _3260 <= _3286;
        else
            if (_3259)
                _3260 <= _94;
    end
    assign _3252 = _2745 == _742;
    assign _3253 = _2742 & _3252;
    always @(posedge _428) begin
        if (_426)
            _3254 <= _3286;
        else
            if (_3253)
                _3254 <= _94;
    end
    assign _2747 = _2745 + _742;
    assign _2748 = _2742 ? _2747 : _2745;
    assign _76 = _2748;
    always @(posedge _428) begin
        if (_426)
            _2745 <= _701;
        else
            _2745 <= _76;
    end
    assign _3246 = _2745 == _701;
    assign _3247 = _2742 & _3246;
    assign _3216 = _3106 - _3211;
    assign _2756 = 29'b00000000000000000000000000000;
    assign _2758 = 29'b00000000000000000000000000001;
    assign _2759 = ts_hi_m1_n - _2758;
    assign _2752 = ts_reg[2:0];
    assign _2754 = _2752 == _2437;
    assign _2760 = _2754 ? _2759 : ts_hi_m1_n;
    assign _77 = _2760;
    always @(posedge _428) begin
        if (_426)
            ts_hi_m1_n <= _2756;
        else
            ts_hi_m1_n <= _77;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3213 = ts_reg[31:3];
    assign _2778 = _2765 + _742;
    assign _2774 = _2765 == _2437;
    assign _2775 = ~ _2774;
    assign _2772 = _1709[0:0];
    assign _2776 = _2772 & _2775;
    assign _2779 = _2776 ? _2778 : _2765;
    assign _2769 = _1709[0:0];
    assign _2770 = ~ _2769;
    assign _2767 = f_changed[0:0];
    assign _2766 = f_chg_now[0:0];
    assign _2768 = _2766 & _2767;
    assign _2771 = _2768 & _2770;
    assign _2781 = _2771 ? _742 : _2779;
    assign _2762 = _1257 == _2688;
    assign _2782 = _2762 ? _2781 : _2765;
    assign _78 = _2782;
    always @(posedge _428) begin
        if (_426)
            _2765 <= _701;
        else
            _2765 <= _78;
    end
    assign _3204 = _1709[0:0];
    assign _3206 = _3204 ? _2765 : _701;
    assign _2799 = _2786 + _742;
    assign _2795 = _2786 == _2437;
    assign _2796 = ~ _2795;
    assign _2793 = _1709[1:1];
    assign _2797 = _2793 & _2796;
    assign _2800 = _2797 ? _2799 : _2786;
    assign _2790 = _1709[1:1];
    assign _2791 = ~ _2790;
    assign _2788 = f_changed[1:1];
    assign _2787 = f_chg_now[1:1];
    assign _2789 = _2787 & _2788;
    assign _2792 = _2789 & _2791;
    assign _2802 = _2792 ? _742 : _2800;
    assign _2783 = _1257 == _2688;
    assign _2803 = _2783 ? _2802 : _2786;
    assign _79 = _2803;
    always @(posedge _428) begin
        if (_426)
            _2786 <= _701;
        else
            _2786 <= _79;
    end
    assign _3201 = _1709[1:1];
    assign _3203 = _3201 ? _2786 : _701;
    assign _3207 = _3163 ? _3206 : _3203;
    assign _2820 = _2807 + _742;
    assign _2816 = _2807 == _2437;
    assign _2817 = ~ _2816;
    assign _2814 = _1709[2:2];
    assign _2818 = _2814 & _2817;
    assign _2821 = _2818 ? _2820 : _2807;
    assign _2811 = _1709[2:2];
    assign _2812 = ~ _2811;
    assign _2809 = f_changed[2:2];
    assign _2808 = f_chg_now[2:2];
    assign _2810 = _2808 & _2809;
    assign _2813 = _2810 & _2812;
    assign _2823 = _2813 ? _742 : _2821;
    assign _2804 = _1257 == _2688;
    assign _2824 = _2804 ? _2823 : _2807;
    assign _80 = _2824;
    always @(posedge _428) begin
        if (_426)
            _2807 <= _701;
        else
            _2807 <= _80;
    end
    assign _3197 = _1709[2:2];
    assign _3199 = _3197 ? _2807 : _701;
    assign _2841 = _2828 + _742;
    assign _2837 = _2828 == _2437;
    assign _2838 = ~ _2837;
    assign _2835 = _1709[3:3];
    assign _2839 = _2835 & _2838;
    assign _2842 = _2839 ? _2841 : _2828;
    assign _2832 = _1709[3:3];
    assign _2833 = ~ _2832;
    assign _2830 = f_changed[3:3];
    assign _2829 = f_chg_now[3:3];
    assign _2831 = _2829 & _2830;
    assign _2834 = _2831 & _2833;
    assign _2844 = _2834 ? _742 : _2842;
    assign _2825 = _1257 == _2688;
    assign _2845 = _2825 ? _2844 : _2828;
    assign _81 = _2845;
    always @(posedge _428) begin
        if (_426)
            _2828 <= _701;
        else
            _2828 <= _81;
    end
    assign _3194 = _1709[3:3];
    assign _3196 = _3194 ? _2828 : _701;
    assign _3200 = _3166 ? _3199 : _3196;
    assign _3208 = _3165 ? _3207 : _3200;
    assign _2862 = _2849 + _742;
    assign _2858 = _2849 == _2437;
    assign _2859 = ~ _2858;
    assign _2856 = _1709[4:4];
    assign _2860 = _2856 & _2859;
    assign _2863 = _2860 ? _2862 : _2849;
    assign _2853 = _1709[4:4];
    assign _2854 = ~ _2853;
    assign _2851 = f_changed[4:4];
    assign _2850 = f_chg_now[4:4];
    assign _2852 = _2850 & _2851;
    assign _2855 = _2852 & _2854;
    assign _2865 = _2855 ? _742 : _2863;
    assign _2846 = _1257 == _2688;
    assign _2866 = _2846 ? _2865 : _2849;
    assign _82 = _2866;
    always @(posedge _428) begin
        if (_426)
            _2849 <= _701;
        else
            _2849 <= _82;
    end
    assign _3189 = _1709[4:4];
    assign _3191 = _3189 ? _2849 : _701;
    assign _2883 = _2870 + _742;
    assign _2879 = _2870 == _2437;
    assign _2880 = ~ _2879;
    assign _2877 = _1709[5:5];
    assign _2881 = _2877 & _2880;
    assign _2884 = _2881 ? _2883 : _2870;
    assign _2874 = _1709[5:5];
    assign _2875 = ~ _2874;
    assign _2872 = f_changed[5:5];
    assign _2871 = f_chg_now[5:5];
    assign _2873 = _2871 & _2872;
    assign _2876 = _2873 & _2875;
    assign _2886 = _2876 ? _742 : _2884;
    assign _2867 = _1257 == _2688;
    assign _2887 = _2867 ? _2886 : _2870;
    assign _83 = _2887;
    always @(posedge _428) begin
        if (_426)
            _2870 <= _701;
        else
            _2870 <= _83;
    end
    assign _3186 = _1709[5:5];
    assign _3188 = _3186 ? _2870 : _701;
    assign _3192 = _3170 ? _3191 : _3188;
    assign _2904 = _2891 + _742;
    assign _2900 = _2891 == _2437;
    assign _2901 = ~ _2900;
    assign _2898 = _1709[6:6];
    assign _2902 = _2898 & _2901;
    assign _2905 = _2902 ? _2904 : _2891;
    assign _2895 = _1709[6:6];
    assign _2896 = ~ _2895;
    assign _2893 = f_changed[6:6];
    assign _2892 = f_chg_now[6:6];
    assign _2894 = _2892 & _2893;
    assign _2897 = _2894 & _2896;
    assign _2907 = _2897 ? _742 : _2905;
    assign _2888 = _1257 == _2688;
    assign _2908 = _2888 ? _2907 : _2891;
    assign _84 = _2908;
    always @(posedge _428) begin
        if (_426)
            _2891 <= _701;
        else
            _2891 <= _84;
    end
    assign _3182 = _1709[6:6];
    assign _3184 = _3182 ? _2891 : _701;
    assign _2925 = _2912 + _742;
    assign _2921 = _2912 == _2437;
    assign _2922 = ~ _2921;
    assign _2919 = _1709[7:7];
    assign _2923 = _2919 & _2922;
    assign _2926 = _2923 ? _2925 : _2912;
    assign _2916 = _1709[7:7];
    assign _2917 = ~ _2916;
    assign _2914 = f_changed[7:7];
    assign _2913 = f_chg_now[7:7];
    assign _2915 = _2913 & _2914;
    assign _2918 = _2915 & _2917;
    assign _2928 = _2918 ? _742 : _2926;
    assign _2909 = _1257 == _2688;
    assign _2929 = _2909 ? _2928 : _2912;
    assign _85 = _2929;
    always @(posedge _428) begin
        if (_426)
            _2912 <= _701;
        else
            _2912 <= _85;
    end
    assign _3179 = _1709[7:7];
    assign _3181 = _3179 ? _2912 : _701;
    assign _3185 = _3173 ? _3184 : _3181;
    assign _3193 = _3172 ? _3192 : _3185;
    assign _3209 = _3169 ? _3208 : _3193;
    assign _3174 = _1738[7:7];
    assign _3173 = _1738[6:6];
    assign _3175 = _3173 | _3174;
    assign _3171 = _1738[5:5];
    assign _3170 = _1738[4:4];
    assign _3172 = _3170 | _3171;
    assign _3176 = _3172 | _3175;
    assign _3167 = _1738[3:3];
    assign _3166 = _1738[2:2];
    assign _3168 = _3166 | _3167;
    assign _3164 = _1738[1:1];
    assign _3163 = _1738[0:0];
    assign _3165 = _3163 | _3164;
    assign _3169 = _3165 | _3168;
    assign _3177 = _3169 | _3176;
    assign _3210 = _3177 ? _3209 : _701;
    assign _2947 = _2934 + _742;
    assign _2943 = _2934 == _2437;
    assign _2944 = ~ _2943;
    assign _2941 = f_changed[0:0];
    assign _2945 = _2941 & _2944;
    assign _2948 = _2945 ? _2947 : _2934;
    assign _2938 = f_changed[0:0];
    assign _2939 = ~ _2938;
    assign _2937 = f_chg_now[0:0];
    assign _2940 = _2937 & _2939;
    assign _2950 = _2940 ? _742 : _2948;
    assign _2931 = _1257 == _2689;
    assign _2936 = _2931 ? _701 : _2934;
    assign _2930 = _1257 == _2688;
    assign _2951 = _2930 ? _2950 : _2936;
    assign _86 = _2951;
    always @(posedge _428) begin
        if (_426)
            _2934 <= _701;
        else
            _2934 <= _86;
    end
    assign _3152 = f_watch[0:0];
    assign _3151 = f_changed[0:0];
    assign _3153 = _3151 & _3152;
    assign _3155 = _3153 ? _2934 : _701;
    assign _2969 = _2956 + _742;
    assign _2965 = _2956 == _2437;
    assign _2966 = ~ _2965;
    assign _2963 = f_changed[1:1];
    assign _2967 = _2963 & _2966;
    assign _2970 = _2967 ? _2969 : _2956;
    assign _2960 = f_changed[1:1];
    assign _2961 = ~ _2960;
    assign _2959 = f_chg_now[1:1];
    assign _2962 = _2959 & _2961;
    assign _2972 = _2962 ? _742 : _2970;
    assign _2953 = _1257 == _2689;
    assign _2958 = _2953 ? _701 : _2956;
    assign _2952 = _1257 == _2688;
    assign _2973 = _2952 ? _2972 : _2958;
    assign _87 = _2973;
    always @(posedge _428) begin
        if (_426)
            _2956 <= _701;
        else
            _2956 <= _87;
    end
    assign _3147 = f_watch[1:1];
    assign _3146 = f_changed[1:1];
    assign _3148 = _3146 & _3147;
    assign _3150 = _3148 ? _2956 : _701;
    assign _3156 = _3150 < _3155;
    assign _3157 = _3156 ? _3155 : _3150;
    assign _2991 = _2978 + _742;
    assign _2987 = _2978 == _2437;
    assign _2988 = ~ _2987;
    assign _2985 = f_changed[2:2];
    assign _2989 = _2985 & _2988;
    assign _2992 = _2989 ? _2991 : _2978;
    assign _2982 = f_changed[2:2];
    assign _2983 = ~ _2982;
    assign _2981 = f_chg_now[2:2];
    assign _2984 = _2981 & _2983;
    assign _2994 = _2984 ? _742 : _2992;
    assign _2975 = _1257 == _2689;
    assign _2980 = _2975 ? _701 : _2978;
    assign _2974 = _1257 == _2688;
    assign _2995 = _2974 ? _2994 : _2980;
    assign _88 = _2995;
    always @(posedge _428) begin
        if (_426)
            _2978 <= _701;
        else
            _2978 <= _88;
    end
    assign _3140 = f_watch[2:2];
    assign _3139 = f_changed[2:2];
    assign _3141 = _3139 & _3140;
    assign _3143 = _3141 ? _2978 : _701;
    assign _3013 = _3000 + _742;
    assign _3009 = _3000 == _2437;
    assign _3010 = ~ _3009;
    assign _3007 = f_changed[3:3];
    assign _3011 = _3007 & _3010;
    assign _3014 = _3011 ? _3013 : _3000;
    assign _3004 = f_changed[3:3];
    assign _3005 = ~ _3004;
    assign _3003 = f_chg_now[3:3];
    assign _3006 = _3003 & _3005;
    assign _3016 = _3006 ? _742 : _3014;
    assign _2997 = _1257 == _2689;
    assign _3002 = _2997 ? _701 : _3000;
    assign _2996 = _1257 == _2688;
    assign _3017 = _2996 ? _3016 : _3002;
    assign _89 = _3017;
    always @(posedge _428) begin
        if (_426)
            _3000 <= _701;
        else
            _3000 <= _89;
    end
    assign _3135 = f_watch[3:3];
    assign _3134 = f_changed[3:3];
    assign _3136 = _3134 & _3135;
    assign _3138 = _3136 ? _3000 : _701;
    assign _3144 = _3138 < _3143;
    assign _3145 = _3144 ? _3143 : _3138;
    assign _3158 = _3145 < _3157;
    assign _3159 = _3158 ? _3157 : _3145;
    assign _3035 = _3022 + _742;
    assign _3031 = _3022 == _2437;
    assign _3032 = ~ _3031;
    assign _3029 = f_changed[4:4];
    assign _3033 = _3029 & _3032;
    assign _3036 = _3033 ? _3035 : _3022;
    assign _3026 = f_changed[4:4];
    assign _3027 = ~ _3026;
    assign _3025 = f_chg_now[4:4];
    assign _3028 = _3025 & _3027;
    assign _3038 = _3028 ? _742 : _3036;
    assign _3019 = _1257 == _2689;
    assign _3024 = _3019 ? _701 : _3022;
    assign _3018 = _1257 == _2688;
    assign _3039 = _3018 ? _3038 : _3024;
    assign _90 = _3039;
    always @(posedge _428) begin
        if (_426)
            _3022 <= _701;
        else
            _3022 <= _90;
    end
    assign _3126 = f_watch[4:4];
    assign _3125 = f_changed[4:4];
    assign _3127 = _3125 & _3126;
    assign _3129 = _3127 ? _3022 : _701;
    assign _3057 = _3044 + _742;
    assign _3053 = _3044 == _2437;
    assign _3054 = ~ _3053;
    assign _3051 = f_changed[5:5];
    assign _3055 = _3051 & _3054;
    assign _3058 = _3055 ? _3057 : _3044;
    assign _3048 = f_changed[5:5];
    assign _3049 = ~ _3048;
    assign _3047 = f_chg_now[5:5];
    assign _3050 = _3047 & _3049;
    assign _3060 = _3050 ? _742 : _3058;
    assign _3041 = _1257 == _2689;
    assign _3046 = _3041 ? _701 : _3044;
    assign _3040 = _1257 == _2688;
    assign _3061 = _3040 ? _3060 : _3046;
    assign _91 = _3061;
    always @(posedge _428) begin
        if (_426)
            _3044 <= _701;
        else
            _3044 <= _91;
    end
    assign _3121 = f_watch[5:5];
    assign _3120 = f_changed[5:5];
    assign _3122 = _3120 & _3121;
    assign _3124 = _3122 ? _3044 : _701;
    assign _3130 = _3124 < _3129;
    assign _3131 = _3130 ? _3129 : _3124;
    assign _3079 = _3066 + _742;
    assign _3075 = _3066 == _2437;
    assign _3076 = ~ _3075;
    assign _3073 = f_changed[6:6];
    assign _3077 = _3073 & _3076;
    assign _3080 = _3077 ? _3079 : _3066;
    assign _3070 = f_changed[6:6];
    assign _3071 = ~ _3070;
    assign _3069 = f_chg_now[6:6];
    assign _3072 = _3069 & _3071;
    assign _3082 = _3072 ? _742 : _3080;
    assign _3063 = _1257 == _2689;
    assign _3068 = _3063 ? _701 : _3066;
    assign _3062 = _1257 == _2688;
    assign _3083 = _3062 ? _3082 : _3068;
    assign _92 = _3083;
    always @(posedge _428) begin
        if (_426)
            _3066 <= _701;
        else
            _3066 <= _92;
    end
    assign _3114 = f_watch[6:6];
    assign _3113 = f_changed[6:6];
    assign _3115 = _3113 & _3114;
    assign _3117 = _3115 ? _3066 : _701;
    assign _3101 = _3088 + _742;
    assign _3097 = _3088 == _2437;
    assign _3098 = ~ _3097;
    assign _3095 = f_changed[7:7];
    assign _3099 = _3095 & _3098;
    assign _3102 = _3099 ? _3101 : _3088;
    assign _3092 = f_changed[7:7];
    assign _3093 = ~ _3092;
    assign _3091 = f_chg_now[7:7];
    assign _3094 = _3091 & _3093;
    assign _3104 = _3094 ? _742 : _3102;
    assign _3085 = _1257 == _2689;
    assign _3090 = _3085 ? _701 : _3088;
    assign _3084 = _1257 == _2688;
    assign _3105 = _3084 ? _3104 : _3090;
    assign _93 = _3105;
    always @(posedge _428) begin
        if (_426)
            _3088 <= _701;
        else
            _3088 <= _93;
    end
    assign _3109 = f_watch[7:7];
    assign _3108 = f_changed[7:7];
    assign _3110 = _3108 & _3109;
    assign _3112 = _3110 ? _3088 : _701;
    assign _3118 = _3112 < _3117;
    assign _3119 = _3118 ? _3117 : _3112;
    assign _3132 = _3119 < _3131;
    assign _3133 = _3132 ? _3131 : _3119;
    assign _3160 = _3133 < _3159;
    assign _3161 = _3160 ? _3159 : _3133;
    assign _3162 = f_unexp_now ? _3161 : _701;
    assign _3211 = f_amb_now ? _3210 : _3162;
    assign _3106 = ts_reg[2:0];
    assign _3212 = _3106 < _3211;
    assign _3215 = _3212 ? ts_hi_m1 : _3213;
    assign _3217 = { _3215,
                     _3216 };
    assign _3221 = { _3217,
                     _2306,
                     _3220,
                     f_pins_s };
    always @(posedge _428) begin
        if (_426)
            _3224 <= _3286;
        else
            _3224 <= _3221;
    end
    assign _94 = _3224;
    always @(posedge _428) begin
        if (_426)
            _3248 <= _3286;
        else
            if (_3247)
                _3248 <= _94;
    end
    assign _3241 = _3239 + _742;
    assign _2627 = 4'b0000;
    assign _3230 = 4'b0001;
    assign _3231 = _95 + _3230;
    assign _3229 = _95 - _3230;
    assign _3232 = _2742 ? _3231 : _3229;
    assign _2284 = 4'b1000;
    assign _2285 = _95 == _2284;
    assign _2741 = ~ _2285;
    assign _2742 = _293 & _2741;
    assign _3227 = _2742 ^ _3226;
    assign _3233 = _3227 ? _3232 : _95;
    always @(posedge _428) begin
        if (_426)
            _3236 <= _2627;
        else
            _3236 <= _3233;
    end
    assign _95 = _3236;
    assign _2628 = _95 == _2627;
    assign _3225 = ~ _2628;
    assign _97 = host_vlog_pop;
    assign _3226 = _97 & _3225;
    assign _3242 = _3226 ? _3241 : _3239;
    assign _98 = _3242;
    always @(posedge _428) begin
        if (_426)
            _3239 <= _701;
        else
            _3239 <= _98;
    end
    always @* begin
        case (_3239)
        0:
            _3291 = _3248;
        1:
            _3291 = _3254;
        2:
            _3291 = _3260;
        3:
            _3291 = _3266;
        4:
            _3291 = _3272;
        5:
            _3291 = _3278;
        6:
            _3291 = _3284;
        default:
            _3291 = _3290;
        endcase
    end
    assign _3503 = 5'b11111;
    assign _3504 = _101 == _3503;
    assign _3505 = _3297 & _3504;
    always @(posedge _428) begin
        if (_426)
            _3506 <= _468;
        else
            if (_3505)
                _3506 <= _296;
    end
    assign _3497 = 5'b11110;
    assign _3498 = _101 == _3497;
    assign _3499 = _3297 & _3498;
    always @(posedge _428) begin
        if (_426)
            _3500 <= _468;
        else
            if (_3499)
                _3500 <= _296;
    end
    assign _3491 = 5'b11101;
    assign _3492 = _101 == _3491;
    assign _3493 = _3297 & _3492;
    always @(posedge _428) begin
        if (_426)
            _3494 <= _468;
        else
            if (_3493)
                _3494 <= _296;
    end
    assign _3485 = 5'b11100;
    assign _3486 = _101 == _3485;
    assign _3487 = _3297 & _3486;
    always @(posedge _428) begin
        if (_426)
            _3488 <= _468;
        else
            if (_3487)
                _3488 <= _296;
    end
    assign _3479 = 5'b11011;
    assign _3480 = _101 == _3479;
    assign _3481 = _3297 & _3480;
    always @(posedge _428) begin
        if (_426)
            _3482 <= _468;
        else
            if (_3481)
                _3482 <= _296;
    end
    assign _3473 = 5'b11010;
    assign _3474 = _101 == _3473;
    assign _3475 = _3297 & _3474;
    always @(posedge _428) begin
        if (_426)
            _3476 <= _468;
        else
            if (_3475)
                _3476 <= _296;
    end
    assign _3467 = 5'b11001;
    assign _3468 = _101 == _3467;
    assign _3469 = _3297 & _3468;
    always @(posedge _428) begin
        if (_426)
            _3470 <= _468;
        else
            if (_3469)
                _3470 <= _296;
    end
    assign _3461 = 5'b11000;
    assign _3462 = _101 == _3461;
    assign _3463 = _3297 & _3462;
    always @(posedge _428) begin
        if (_426)
            _3464 <= _468;
        else
            if (_3463)
                _3464 <= _296;
    end
    assign _3455 = 5'b10111;
    assign _3456 = _101 == _3455;
    assign _3457 = _3297 & _3456;
    always @(posedge _428) begin
        if (_426)
            _3458 <= _468;
        else
            if (_3457)
                _3458 <= _296;
    end
    assign _3449 = 5'b10110;
    assign _3450 = _101 == _3449;
    assign _3451 = _3297 & _3450;
    always @(posedge _428) begin
        if (_426)
            _3452 <= _468;
        else
            if (_3451)
                _3452 <= _296;
    end
    assign _3443 = 5'b10101;
    assign _3444 = _101 == _3443;
    assign _3445 = _3297 & _3444;
    always @(posedge _428) begin
        if (_426)
            _3446 <= _468;
        else
            if (_3445)
                _3446 <= _296;
    end
    assign _3437 = 5'b10100;
    assign _3438 = _101 == _3437;
    assign _3439 = _3297 & _3438;
    always @(posedge _428) begin
        if (_426)
            _3440 <= _468;
        else
            if (_3439)
                _3440 <= _296;
    end
    assign _3431 = 5'b10011;
    assign _3432 = _101 == _3431;
    assign _3433 = _3297 & _3432;
    always @(posedge _428) begin
        if (_426)
            _3434 <= _468;
        else
            if (_3433)
                _3434 <= _296;
    end
    assign _3425 = 5'b10010;
    assign _3426 = _101 == _3425;
    assign _3427 = _3297 & _3426;
    always @(posedge _428) begin
        if (_426)
            _3428 <= _468;
        else
            if (_3427)
                _3428 <= _296;
    end
    assign _3419 = 5'b10001;
    assign _3420 = _101 == _3419;
    assign _3421 = _3297 & _3420;
    always @(posedge _428) begin
        if (_426)
            _3422 <= _468;
        else
            if (_3421)
                _3422 <= _296;
    end
    assign _3413 = 5'b10000;
    assign _3414 = _101 == _3413;
    assign _3415 = _3297 & _3414;
    always @(posedge _428) begin
        if (_426)
            _3416 <= _468;
        else
            if (_3415)
                _3416 <= _296;
    end
    assign _3407 = 5'b01111;
    assign _3408 = _101 == _3407;
    assign _3409 = _3297 & _3408;
    always @(posedge _428) begin
        if (_426)
            _3410 <= _468;
        else
            if (_3409)
                _3410 <= _296;
    end
    assign _3401 = 5'b01110;
    assign _3402 = _101 == _3401;
    assign _3403 = _3297 & _3402;
    always @(posedge _428) begin
        if (_426)
            _3404 <= _468;
        else
            if (_3403)
                _3404 <= _296;
    end
    assign _3395 = 5'b01101;
    assign _3396 = _101 == _3395;
    assign _3397 = _3297 & _3396;
    always @(posedge _428) begin
        if (_426)
            _3398 <= _468;
        else
            if (_3397)
                _3398 <= _296;
    end
    assign _3389 = 5'b01100;
    assign _3390 = _101 == _3389;
    assign _3391 = _3297 & _3390;
    always @(posedge _428) begin
        if (_426)
            _3392 <= _468;
        else
            if (_3391)
                _3392 <= _296;
    end
    assign _3383 = 5'b01011;
    assign _3384 = _101 == _3383;
    assign _3385 = _3297 & _3384;
    always @(posedge _428) begin
        if (_426)
            _3386 <= _468;
        else
            if (_3385)
                _3386 <= _296;
    end
    assign _3377 = 5'b01010;
    assign _3378 = _101 == _3377;
    assign _3379 = _3297 & _3378;
    always @(posedge _428) begin
        if (_426)
            _3380 <= _468;
        else
            if (_3379)
                _3380 <= _296;
    end
    assign _3371 = 5'b01001;
    assign _3372 = _101 == _3371;
    assign _3373 = _3297 & _3372;
    always @(posedge _428) begin
        if (_426)
            _3374 <= _468;
        else
            if (_3373)
                _3374 <= _296;
    end
    assign _3365 = 5'b01000;
    assign _3366 = _101 == _3365;
    assign _3367 = _3297 & _3366;
    always @(posedge _428) begin
        if (_426)
            _3368 <= _468;
        else
            if (_3367)
                _3368 <= _296;
    end
    assign _3359 = 5'b00111;
    assign _3360 = _101 == _3359;
    assign _3361 = _3297 & _3360;
    always @(posedge _428) begin
        if (_426)
            _3362 <= _468;
        else
            if (_3361)
                _3362 <= _296;
    end
    assign _3353 = 5'b00110;
    assign _3354 = _101 == _3353;
    assign _3355 = _3297 & _3354;
    always @(posedge _428) begin
        if (_426)
            _3356 <= _468;
        else
            if (_3355)
                _3356 <= _296;
    end
    assign _3347 = 5'b00101;
    assign _3348 = _101 == _3347;
    assign _3349 = _3297 & _3348;
    always @(posedge _428) begin
        if (_426)
            _3350 <= _468;
        else
            if (_3349)
                _3350 <= _296;
    end
    assign _3341 = 5'b00100;
    assign _3342 = _101 == _3341;
    assign _3343 = _3297 & _3342;
    always @(posedge _428) begin
        if (_426)
            _3344 <= _468;
        else
            if (_3343)
                _3344 <= _296;
    end
    assign _3335 = 5'b00011;
    assign _3336 = _101 == _3335;
    assign _3337 = _3297 & _3336;
    always @(posedge _428) begin
        if (_426)
            _3338 <= _468;
        else
            if (_3337)
                _3338 <= _296;
    end
    assign _3329 = 5'b00010;
    assign _3330 = _101 == _3329;
    assign _3331 = _3297 & _3330;
    always @(posedge _428) begin
        if (_426)
            _3332 <= _468;
        else
            if (_3331)
                _3332 <= _296;
    end
    assign _3324 = _101 == _2617;
    assign _3325 = _3297 & _3324;
    always @(posedge _428) begin
        if (_426)
            _3326 <= _468;
        else
            if (_3325)
                _3326 <= _296;
    end
    assign _3304 = f_rx_rc[4:0];
    assign _3305 = _3303 + _3304;
    assign _3299 = _101 + _2617;
    assign _3300 = _3297 ? _3299 : _101;
    assign _3306 = _294 ? _3305 : _3300;
    always @(posedge _428) begin
        if (_426)
            _3309 <= _2615;
        else
            _3309 <= _3306;
    end
    assign _101 = _3309;
    assign _3318 = _101 == _2615;
    assign _3319 = _3297 & _3318;
    always @(posedge _428) begin
        if (_426)
            _3320 <= _468;
        else
            if (_3319)
                _3320 <= _296;
    end
    assign _3313 = _3303 + _2617;
    assign _3314 = _3311 ? _3313 : _3303;
    assign _102 = _3314;
    always @(posedge _428) begin
        if (_426)
            _3303 <= _2615;
        else
            _3303 <= _102;
    end
    always @* begin
        case (_3303)
        0:
            _3507 = _3320;
        1:
            _3507 = _3326;
        2:
            _3507 = _3332;
        3:
            _3507 = _3338;
        4:
            _3507 = _3344;
        5:
            _3507 = _3350;
        6:
            _3507 = _3356;
        7:
            _3507 = _3362;
        8:
            _3507 = _3368;
        9:
            _3507 = _3374;
        10:
            _3507 = _3380;
        11:
            _3507 = _3386;
        12:
            _3507 = _3392;
        13:
            _3507 = _3398;
        14:
            _3507 = _3404;
        15:
            _3507 = _3410;
        16:
            _3507 = _3416;
        17:
            _3507 = _3422;
        18:
            _3507 = _3428;
        19:
            _3507 = _3434;
        20:
            _3507 = _3440;
        21:
            _3507 = _3446;
        22:
            _3507 = _3452;
        23:
            _3507 = _3458;
        24:
            _3507 = _3464;
        25:
            _3507 = _3470;
        26:
            _3507 = _3476;
        27:
            _3507 = _3482;
        28:
            _3507 = _3488;
        29:
            _3507 = _3494;
        30:
            _3507 = _3500;
        default:
            _3507 = _3506;
        endcase
    end
    assign _3508 = 32'b00000000000000000000000000000001;
    assign _3509 = ts_reg + _3508;
    assign _106 = _3509;
    always @(posedge _428) begin
        if (_426)
            ts_reg <= _2732;
        else
            ts_reg <= _106;
    end
    assign _3511 = 2'b00;
    assign _3218 = { _2592,
                     f_unexp_now };
    assign _3220 = f_amb_now ? _3511 : _3218;
    always @(posedge _428) begin
        if (_426)
            _3512 <= _3511;
        else
            _3512 <= _3220;
    end
    always @(posedge _428) begin
        if (_426)
            _3515 <= _2375;
        else
            _3515 <= f_viol_now;
    end
    always @(posedge _428) begin
        if (_426)
            _3518 <= _3511;
        else
            _3518 <= f_winner;
    end
    always @(posedge _428) begin
        if (_426)
            _3521 <= _2375;
        else
            _3521 <= _2222;
    end
    assign _3522 = _1360[60:60];
    assign _3523 = f_in_eval & _3522;
    assign _3524 = ~ _2392;
    assign _3671 = _119 & _3670;
    assign _3672 = ~ _3671;
    assign _3546 = _1360[23:16];
    assign _3544 = _1732[86:79];
    assign _3543 = _1726[86:79];
    assign _3542 = _1720[86:79];
    assign _3541 = _1281[86:79];
    always @* begin
        case (f_winner)
        0:
            _3545 = _3541;
        1:
            _3545 = _3542;
        2:
            _3545 = _3543;
        default:
            _3545 = _3544;
        endcase
    end
    assign _3547 = f_entry_now ? _3546 : _3545;
    assign _3548 = _3547 & f_a_mask;
    assign _3539 = ~ f_a_mask;
    assign _3540 = f_poe & _3539;
    assign _3549 = _3540 | _3548;
    assign _3589 = _3549 | _3588;
    assign _3590 = _3528 ? _3589 : f_poe;
    assign _3592 = _435 ? _468 : _3590;
    assign _3594 = _2470 ? _468 : _3592;
    assign _116 = _3594;
    always @(posedge _428) begin
        if (_426)
            f_poe <= _468;
        else
            f_poe <= _116;
    end
    assign _3673 = f_poe & _3672;
    assign _119 = host_open_drain;
    assign _6168 = ~ _119;
    assign _3668 = f_lane1_out & _3662;
    assign _3667 = ~ f_lane1_out;
    assign _3665 = ~ f_lane0_out;
    assign _3666 = _3665 & _3662;
    assign _3664 = f_lane0_out & _3662;
    assign _3663 = ~ f_lane0_out;
    assign _3662 = f_pout[0:0];
    assign _3661 = _445[2:0];
    always @* begin
        case (_3661)
        0:
            _3669 = _3662;
        1:
            _3669 = f_lane0_out;
        2:
            _3669 = _3663;
        3:
            _3669 = _3664;
        4:
            _3669 = _3666;
        5:
            _3669 = f_lane1_out;
        6:
            _3669 = _3667;
        default:
            _3669 = _3668;
        endcase
    end
    assign _3659 = f_lane1_out & _3653;
    assign _3658 = ~ f_lane1_out;
    assign _3656 = ~ f_lane0_out;
    assign _3657 = _3656 & _3653;
    assign _3655 = f_lane0_out & _3653;
    assign _3654 = ~ f_lane0_out;
    assign _3653 = f_pout[1:1];
    assign _3652 = _445[5:3];
    always @* begin
        case (_3652)
        0:
            _3660 = _3653;
        1:
            _3660 = f_lane0_out;
        2:
            _3660 = _3654;
        3:
            _3660 = _3655;
        4:
            _3660 = _3657;
        5:
            _3660 = f_lane1_out;
        6:
            _3660 = _3658;
        default:
            _3660 = _3659;
        endcase
    end
    assign _3650 = f_lane1_out & _3644;
    assign _3649 = ~ f_lane1_out;
    assign _3647 = ~ f_lane0_out;
    assign _3648 = _3647 & _3644;
    assign _3646 = f_lane0_out & _3644;
    assign _3645 = ~ f_lane0_out;
    assign _3644 = f_pout[2:2];
    assign _3643 = _445[8:6];
    always @* begin
        case (_3643)
        0:
            _3651 = _3644;
        1:
            _3651 = f_lane0_out;
        2:
            _3651 = _3645;
        3:
            _3651 = _3646;
        4:
            _3651 = _3648;
        5:
            _3651 = f_lane1_out;
        6:
            _3651 = _3649;
        default:
            _3651 = _3650;
        endcase
    end
    assign _3641 = f_lane1_out & _3635;
    assign _3640 = ~ f_lane1_out;
    assign _3638 = ~ f_lane0_out;
    assign _3639 = _3638 & _3635;
    assign _3637 = f_lane0_out & _3635;
    assign _3636 = ~ f_lane0_out;
    assign _3635 = f_pout[3:3];
    assign _3634 = _445[11:9];
    always @* begin
        case (_3634)
        0:
            _3642 = _3635;
        1:
            _3642 = f_lane0_out;
        2:
            _3642 = _3636;
        3:
            _3642 = _3637;
        4:
            _3642 = _3639;
        5:
            _3642 = f_lane1_out;
        6:
            _3642 = _3640;
        default:
            _3642 = _3641;
        endcase
    end
    assign _3632 = f_lane1_out & _3626;
    assign _3631 = ~ f_lane1_out;
    assign _3629 = ~ f_lane0_out;
    assign _3630 = _3629 & _3626;
    assign _3628 = f_lane0_out & _3626;
    assign _3627 = ~ f_lane0_out;
    assign _3626 = f_pout[4:4];
    assign _3625 = _445[14:12];
    always @* begin
        case (_3625)
        0:
            _3633 = _3626;
        1:
            _3633 = f_lane0_out;
        2:
            _3633 = _3627;
        3:
            _3633 = _3628;
        4:
            _3633 = _3630;
        5:
            _3633 = f_lane1_out;
        6:
            _3633 = _3631;
        default:
            _3633 = _3632;
        endcase
    end
    assign _3623 = f_lane1_out & _3617;
    assign _3622 = ~ f_lane1_out;
    assign _3620 = ~ f_lane0_out;
    assign _3621 = _3620 & _3617;
    assign _3619 = f_lane0_out & _3617;
    assign _3618 = ~ f_lane0_out;
    assign _3617 = f_pout[5:5];
    assign _3616 = _445[17:15];
    always @* begin
        case (_3616)
        0:
            _3624 = _3617;
        1:
            _3624 = f_lane0_out;
        2:
            _3624 = _3618;
        3:
            _3624 = _3619;
        4:
            _3624 = _3621;
        5:
            _3624 = f_lane1_out;
        6:
            _3624 = _3622;
        default:
            _3624 = _3623;
        endcase
    end
    assign _3614 = f_lane1_out & _3608;
    assign _3613 = ~ f_lane1_out;
    assign _3611 = ~ f_lane0_out;
    assign _3612 = _3611 & _3608;
    assign _3610 = f_lane0_out & _3608;
    assign _3609 = ~ f_lane0_out;
    assign _3608 = f_pout[6:6];
    assign _3607 = _445[20:18];
    always @* begin
        case (_3607)
        0:
            _3615 = _3608;
        1:
            _3615 = f_lane0_out;
        2:
            _3615 = _3609;
        3:
            _3615 = _3610;
        4:
            _3615 = _3612;
        5:
            _3615 = f_lane1_out;
        6:
            _3615 = _3613;
        default:
            _3615 = _3614;
        endcase
    end
    assign _3605 = f_lane1_out & _3599;
    assign _3604 = ~ f_lane1_out;
    assign _3602 = ~ f_lane0_out;
    assign _3603 = _3602 & _3599;
    assign _3601 = f_lane0_out & _3599;
    assign _3600 = ~ f_lane0_out;
    assign _6159 = _6158[3:0];
    assign _6161 = { _6159,
                     _2627 };
    assign _6155 = _6154[5:0];
    assign _6157 = { _6155,
                     _3511 };
    assign _6151 = f_tx_sr[6:0];
    assign _6153 = { _6151,
                     _2375 };
    assign _6150 = f_w_tx_pin[0:0];
    assign _6154 = _6150 ? _6153 : f_tx_sr;
    assign _6149 = f_w_tx_pin[1:1];
    assign _6158 = _6149 ? _6157 : _6154;
    assign _6148 = f_w_tx_pin[2:2];
    assign _6162 = _6148 ? _6161 : _6158;
    assign _6163 = _6162 & _3588;
    assign _3584 = _3583[3:0];
    assign _3586 = { _3584,
                     _2627 };
    assign _3580 = _3579[5:0];
    assign _3582 = { _3580,
                     _3511 };
    assign _3576 = _3575[6:0];
    assign _3578 = { _3576,
                     _2375 };
    assign _3573 = 8'b00001111;
    assign _3572 = 8'b00000011;
    always @* begin
        case (_3570)
        0:
            _3575 = _1129;
        1:
            _3575 = _3572;
        2:
            _3575 = _3573;
        default:
            _3575 = _1125;
        endcase
    end
    assign _3565 = f_w_tx_pin[0:0];
    assign _3579 = _3565 ? _3578 : _3575;
    assign _3564 = f_w_tx_pin[1:1];
    assign _3583 = _3564 ? _3582 : _3579;
    assign _3563 = f_w_tx_pin[2:2];
    assign _3587 = _3563 ? _3586 : _3583;
    assign _3550 = ~ f_entry_now;
    assign f_a_tx_en = _3550 & _3555;
    assign _3588 = f_a_tx_en ? _3587 : _468;
    assign _6146 = ~ _3588;
    assign _6142 = _1360[15:8];
    assign _6140 = _1732[78:71];
    assign _6139 = _1726[78:71];
    assign _6138 = _1720[78:71];
    assign _6137 = _1281[78:71];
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
    assign _3537 = _1360[7:0];
    assign _3535 = _1732[70:63];
    assign _3534 = _1726[70:63];
    assign _3533 = _1720[70:63];
    assign _3532 = _1281[70:63];
    always @* begin
        case (f_winner)
        0:
            _3536 = _3532;
        1:
            _3536 = _3533;
        2:
            _3536 = _3534;
        default:
            _3536 = _3535;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3537 : _3536;
    assign _6135 = ~ f_a_mask;
    assign _6136 = f_pout & _6135;
    assign _6145 = _6136 | _6144;
    assign _6147 = _6145 & _6146;
    assign _6164 = _6147 | _6163;
    assign _3526 = _1661 == _3511;
    assign f_drive = _3526 | _1663;
    assign _3528 = f_act_en & f_drive;
    assign _6165 = _3528 ? _6164 : f_pout;
    assign _2413 = { gnd,
                     _195 };
    assign _2414 = _2413 < _450;
    assign _2411 = { gnd,
                     _193 };
    assign _2412 = _2411 < _450;
    assign _2415 = _2412 & _2414;
    assign _121 = host_crc_expect;
    assign _6128 = 32'b11111111111111111111111111111111;
    assign _3788 = 32'b11101101101110001000001100100000;
    assign _3786 = _3780[31:1];
    assign _3787 = { _2375,
                     _3786 };
    assign _3789 = _3787 ^ _3788;
    assign _3783 = _3780[31:1];
    assign _3784 = { _2375,
                     _3783 };
    assign _3776 = _3770[31:1];
    assign _3777 = { _2375,
                     _3776 };
    assign _3779 = _3777 ^ _3788;
    assign _3773 = _3770[31:1];
    assign _3774 = { _2375,
                     _3773 };
    assign _3766 = _3760[31:1];
    assign _3767 = { _2375,
                     _3766 };
    assign _3769 = _3767 ^ _3788;
    assign _3763 = _3760[31:1];
    assign _3764 = { _2375,
                     _3763 };
    assign _3756 = _3750[31:1];
    assign _3757 = { _2375,
                     _3756 };
    assign _3759 = _3757 ^ _3788;
    assign _3753 = _3750[31:1];
    assign _3754 = { _2375,
                     _3753 };
    assign _3746 = _3740[31:1];
    assign _3747 = { _2375,
                     _3746 };
    assign _3749 = _3747 ^ _3788;
    assign _3743 = _3740[31:1];
    assign _3744 = { _2375,
                     _3743 };
    assign _3736 = _3730[31:1];
    assign _3737 = { _2375,
                     _3736 };
    assign _3739 = _3737 ^ _3788;
    assign _3733 = _3730[31:1];
    assign _3734 = { _2375,
                     _3733 };
    assign _3726 = _3720[31:1];
    assign _3727 = { _2375,
                     _3726 };
    assign _3729 = _3727 ^ _3788;
    assign _3723 = _3720[31:1];
    assign _3724 = { _2375,
                     _3723 };
    assign _3716 = _3710[31:1];
    assign _3717 = { _2375,
                     _3716 };
    assign _3719 = _3717 ^ _3788;
    assign _3713 = _3710[31:1];
    assign _3714 = { _2375,
                     _3713 };
    assign _3707 = _417[127:120];
    assign _3706 = _417[119:112];
    assign _3705 = _417[111:104];
    assign _3704 = _417[103:96];
    assign _3703 = _417[95:88];
    assign _3702 = _417[87:80];
    assign _3701 = _417[79:72];
    assign _3700 = _417[71:64];
    assign _3699 = _417[63:56];
    assign _3698 = _417[55:48];
    assign _3697 = _417[47:40];
    assign _3696 = _417[39:32];
    assign _3695 = _417[31:24];
    assign _3694 = _417[23:16];
    assign _3693 = _417[15:8];
    assign _3692 = _417[7:0];
    assign _3689 = f_sw_cnt[3:0];
    assign _3691 = _3689 - _3230;
    always @* begin
        case (_3691)
        0:
            _3708 = _3692;
        1:
            _3708 = _3693;
        2:
            _3708 = _3694;
        3:
            _3708 = _3695;
        4:
            _3708 = _3696;
        5:
            _3708 = _3697;
        6:
            _3708 = _3698;
        7:
            _3708 = _3699;
        8:
            _3708 = _3700;
        9:
            _3708 = _3701;
        10:
            _3708 = _3702;
        11:
            _3708 = _3703;
        12:
            _3708 = _3704;
        13:
            _3708 = _3705;
        14:
            _3708 = _3706;
        default:
            _3708 = _3707;
        endcase
    end
    assign _3688 = 24'b000000000000000000000000;
    assign _3709 = { _3688,
                     _3708 };
    assign _3686 = f_sw_cnt == _2659;
    assign _3687 = ~ _3686;
    assign _3791 = _3687 ? _3790 : _3681;
    assign _3681 = _3676 ? _6128 : _3679;
    assign _3792 = f_sweeping ? _3791 : _3681;
    assign _122 = _3792;
    always @(posedge _428) begin
        if (_426)
            _3679 <= _6128;
        else
            _3679 <= _122;
    end
    assign _3710 = _3679 ^ _3709;
    assign _3711 = _3710[0:0];
    assign _3720 = _3711 ? _3719 : _3714;
    assign _3721 = _3720[0:0];
    assign _3730 = _3721 ? _3729 : _3724;
    assign _3731 = _3730[0:0];
    assign _3740 = _3731 ? _3739 : _3734;
    assign _3741 = _3740[0:0];
    assign _3750 = _3741 ? _3749 : _3744;
    assign _3751 = _3750[0:0];
    assign _3760 = _3751 ? _3759 : _3754;
    assign _3761 = _3760[0:0];
    assign _3770 = _3761 ? _3769 : _3764;
    assign _3771 = _3770[0:0];
    assign _3780 = _3771 ? _3779 : _3774;
    assign _3781 = _3780[0:0];
    assign _3790 = _3781 ? _3789 : _3784;
    assign _6129 = _3790 ^ _6128;
    assign f_sw_match = _6129 == _121;
    assign _6131 = f_sw_last ? f_sw_match : _6127;
    assign _6133 = _6115 ? _2375 : _6131;
    assign _6122 = f_store_we | _124;
    assign _6123 = _6122 | f_spec_we;
    assign _6125 = _6123 ? _2375 : f_image_valid;
    assign _6127 = _3676 ? _2375 : _6125;
    assign f_sw_last = f_sw_cnt == _2429;
    assign _6118 = f_sw_last ? _2375 : _6111;
    assign _124 = host_crc_expect_we;
    assign _6112 = _442 | _416;
    assign _6113 = _6112 | _124;
    assign _6114 = _6113 | f_spec_we;
    assign _6115 = f_sweeping & _6114;
    assign _6120 = _6115 ? _2375 : _6118;
    assign _3675 = ~ f_sweeping;
    assign _6104 = f_entry_now ? _2689 : _1257;
    assign _6100 = _4691 ? _2688 : _1257;
    assign _2604 = 2'b11;
    assign _6091 = f_policy == _2604;
    assign _6093 = _6091 ? _3511 : _1257;
    assign _6090 = f_policy == _2689;
    assign _6095 = _6090 ? _2688 : _6093;
    assign _6089 = f_policy == _3511;
    assign _6097 = _6089 ? _3511 : _6095;
    assign _6098 = f_viol_now ? _6097 : _1257;
    assign _2217 = f_chgmask3 & f_multi_eff;
    assign _2219 = _2217 == _468;
    assign _2210 = _2162 == _2641;
    assign _2205 = 16'b0000000000000000;
    assign _2206 = _2162 == _2205;
    assign _2207 = _2206 & _2187;
    assign _2204 = _2084 == _2158;
    assign _2208 = _2204 | _2207;
    assign _2211 = _2083 ? _2210 : _2208;
    assign _2201 = _1690[3:0];
    assign _2203 = _2201 == _2627;
    assign _2212 = _2203 | _2211;
    assign _2199 = _2162 == _2641;
    assign _2195 = _2162 == _2205;
    assign _2196 = _2195 & _2187;
    assign _2193 = _2084 == _2158;
    assign _2197 = _2193 | _2196;
    assign _2200 = _2083 ? _2199 : _2197;
    assign _2191 = _2144 == _2641;
    assign _2186 = { _2659,
                     f_adjage3 };
    assign _2187 = _2081 < _2186;
    assign _2181 = _2144 == _2205;
    assign _2188 = _2181 & _2187;
    assign _2179 = _2084 == _2141;
    assign _2189 = _2179 | _2188;
    assign _2192 = _2083 ? _2191 : _2189;
    assign _2178 = _1732[104:103];
    always @* begin
        case (_2178)
        0:
            _2213 = vdd;
        1:
            _2213 = _2192;
        2:
            _2213 = _2200;
        default:
            _2213 = _2212;
        endcase
    end
    assign _2177 = ~ _1663;
    assign _2214 = _2177 | _2213;
    assign _2170 = _1732[62:62];
    assign _2169 = _2167 == _2627;
    assign _2171 = _2169 & _2170;
    assign _2172 = _2171 & f_tx_last;
    assign _2173 = ~ _2172;
    assign _2167 = _1732[61:58];
    always @* begin
        case (_2167)
        0:
            _2174 = _2173;
        1:
            _2174 = _1620;
        2:
            _2174 = _1624;
        3:
            _2174 = _1628;
        4:
            _2174 = f_tx_empty;
        5:
            _2174 = _1104;
        6:
            _2174 = f_flag6;
        7:
            _2174 = _1647;
        8:
            _2174 = _533;
        9:
            _2174 = _1012;
        10:
            _2174 = _1015;
        11:
            _2174 = _1018;
        12:
            _2174 = _788;
        13:
            _2174 = _1002;
        14:
            _2174 = _1655;
        default:
            _2174 = _1008;
        endcase
    end
    assign _2175 = _2174 ^ _2170;
    assign _2162 = _1732[57:42];
    assign _2164 = _2162 == _2641;
    assign _2157 = 17'b00000000000000000;
    assign _2152 = _417[73:58];
    assign _2151 = _1270[73:58];
    assign _2149 = f_beat == _704;
    assign _2150 = f_in_fetch & _2149;
    assign _2153 = _2150 ? _2152 : _2151;
    assign _2154 = { gnd,
                     _2153 };
    assign _2155 = _2154 + _2137;
    always @(posedge _428) begin
        if (_426)
            _2158 <= _2157;
        else
            _2158 <= _2155;
    end
    assign _2159 = _2158 < _2084;
    assign _2160 = ~ _2159;
    assign _2144 = _1732[41:26];
    assign _2146 = _2144 == _2205;
    assign _2092 = 14'b00000000000000;
    assign _2137 = { _2092,
                     _2136 };
    assign _2089 = _417[57:42];
    assign _2088 = _1270[57:42];
    assign _2086 = f_beat == _704;
    assign _2087 = f_in_fetch & _2086;
    assign _2090 = _2087 ? _2089 : _2088;
    assign _2091 = { gnd,
                     _2090 };
    assign _2138 = _2091 + _2137;
    always @(posedge _428) begin
        if (_426)
            _2141 <= _2157;
        else
            _2141 <= _2138;
    end
    assign _2084 = { gnd,
                     _2081 };
    assign _2142 = _2084 < _2141;
    assign _2143 = ~ _2142;
    assign _2147 = _2143 | _2146;
    assign _2161 = _2147 & _2160;
    assign _2080 = _1732[25:24];
    always @* begin
        case (_2080)
        0:
            _2081 = f_clk0;
        1:
            _2081 = _1321;
        2:
            _2081 = _1324;
        default:
            _2081 = _1324;
        endcase
    end
    assign _2083 = _2081 == _2641;
    assign _2165 = _2083 ? _2164 : _2161;
    assign _2074 = f_changed_all & f_chgmask3;
    assign _2076 = _2074 == _468;
    assign _2077 = ~ _2076;
    assign _2073 = f_chgmask3 == _468;
    assign _2078 = _2073 | _2077;
    assign _2067 = _1732[7:0];
    assign _2065 = _1732[15:8];
    assign _2066 = f_pins_s ^ _2065;
    assign _2068 = _2066 & _2067;
    assign _2070 = _2068 == _468;
    assign _2071 = f_valid3 & _2070;
    assign _2079 = _2071 & _2078;
    assign _2166 = _2079 & _2165;
    assign _2176 = _2166 & _2175;
    assign _2215 = _2176 & _2214;
    assign _2216 = f_in_eval & _2215;
    assign _2220 = _2216 & _2219;
    assign f_fire3 = _2220 & _1747;
    assign _1712 = f_chgmask0 & f_multi_eff;
    assign _1714 = _1712 == _468;
    assign _1700 = _1604 == _2641;
    assign _1696 = _1604 == _2205;
    assign _1697 = _1696 & _1674;
    assign _1694 = _1328 == _1600;
    assign _1698 = _1694 | _1697;
    assign _1701 = _1327 ? _1700 : _1698;
    assign _1691 = _1690[3:0];
    assign _1693 = _1691 == _2627;
    assign _1702 = _1693 | _1701;
    assign _1686 = _1604 == _2641;
    assign _1682 = _1604 == _2205;
    assign _1683 = _1682 & _1674;
    assign _1680 = _1328 == _1600;
    assign _1684 = _1680 | _1683;
    assign _1687 = _1327 ? _1686 : _1684;
    assign _1678 = _1586 == _2641;
    assign _1673 = { _2659,
                     f_adjage0 };
    assign _1674 = _1325 < _1673;
    assign _1668 = _1586 == _2205;
    assign _1675 = _1668 & _1674;
    assign _1666 = _1328 == _1583;
    assign _1676 = _1666 | _1675;
    assign _1679 = _1327 ? _1678 : _1676;
    assign _1665 = _1281[104:103];
    always @* begin
        case (_1665)
        0:
            _1703 = vdd;
        1:
            _1703 = _1679;
        2:
            _1703 = _1687;
        default:
            _1703 = _1702;
        endcase
    end
    assign _1664 = ~ _1663;
    assign _1704 = _1664 | _1703;
    assign _1612 = _1281[62:62];
    assign _1611 = _1609 == _2627;
    assign _1613 = _1611 & _1612;
    assign _1617 = _1613 & f_tx_last;
    assign _1618 = ~ _1617;
    assign _1609 = _1281[61:58];
    always @* begin
        case (_1609)
        0:
            _1656 = _1618;
        1:
            _1656 = _1620;
        2:
            _1656 = _1624;
        3:
            _1656 = _1628;
        4:
            _1656 = f_tx_empty;
        5:
            _1656 = _1104;
        6:
            _1656 = f_flag6;
        7:
            _1656 = _1647;
        8:
            _1656 = _533;
        9:
            _1656 = _1012;
        10:
            _1656 = _1015;
        11:
            _1656 = _1018;
        12:
            _1656 = _788;
        13:
            _1656 = _1002;
        14:
            _1656 = _1655;
        default:
            _1656 = _1008;
        endcase
    end
    assign _1657 = _1656 ^ _1612;
    assign _1604 = _1281[57:42];
    assign _1606 = _1604 == _2641;
    assign _1594 = _417[121:106];
    assign _1593 = _1279[121:106];
    assign _1591 = f_beat == _742;
    assign _1592 = f_in_fetch & _1591;
    assign _1595 = _1592 ? _1594 : _1593;
    assign _1596 = { gnd,
                     _1595 };
    assign _1597 = _1596 + _1579;
    always @(posedge _428) begin
        if (_426)
            _1600 <= _2157;
        else
            _1600 <= _1597;
    end
    assign _1601 = _1600 < _1328;
    assign _1602 = ~ _1601;
    assign _1586 = _1281[41:26];
    assign _1588 = _1586 == _2205;
    assign _1579 = { _2092,
                     _1578 };
    assign _1333 = _417[105:90];
    assign _1332 = _1279[105:90];
    assign _1330 = f_beat == _742;
    assign _1331 = f_in_fetch & _1330;
    assign _1334 = _1331 ? _1333 : _1332;
    assign _1335 = { gnd,
                     _1334 };
    assign _1580 = _1335 + _1579;
    always @(posedge _428) begin
        if (_426)
            _1583 <= _2157;
        else
            _1583 <= _1580;
    end
    assign _1328 = { gnd,
                     _1325 };
    assign _1584 = _1328 < _1583;
    assign _1585 = ~ _1584;
    assign _1589 = _1585 | _1588;
    assign _1603 = _1589 & _1602;
    assign _1315 = _1281[25:24];
    always @* begin
        case (_1315)
        0:
            _1325 = f_clk0;
        1:
            _1325 = _1321;
        2:
            _1325 = _1324;
        default:
            _1325 = _1324;
        endcase
    end
    assign _1327 = _1325 == _2641;
    assign _1607 = _1327 ? _1606 : _1603;
    assign _1309 = f_changed_all & f_chgmask0;
    assign _1311 = _1309 == _468;
    assign _1312 = ~ _1311;
    assign _1295 = f_chgmask0 == _468;
    assign _1313 = _1295 | _1312;
    assign _1288 = _1281[7:0];
    assign _1286 = _1281[15:8];
    assign _1287 = f_pins_s ^ _1286;
    assign _1289 = _1287 & _1288;
    assign _1291 = _1289 == _468;
    assign _1269 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6074 = f_beat + _742;
    assign _6070 = _4691 ? _701 : f_beat;
    assign _6065 = f_policy == _2689;
    assign _6067 = _6065 ? _701 : f_beat;
    assign _2595 = f_changed_all & f_watch;
    assign _2597 = _2595 == _468;
    assign _2598 = ~ _2597;
    assign _2593 = ~ _2222;
    assign _2594 = f_in_eval & _2593;
    assign f_unexp_now = _2594 & _2598;
    assign _3796 = ~ f_amb_now;
    assign _3797 = _2592 & _3796;
    assign _3799 = _3797 ? _2377 : _3795;
    assign _3800 = _2222 ? _3795 : _3799;
    assign _3795 = f_act_en ? _2375 : _2590;
    assign _3793 = _1257 == _2689;
    assign _3801 = _3793 ? _3800 : _3795;
    assign _125 = _3801;
    always @(posedge _428) begin
        if (_426)
            _2590 <= _2375;
        else
            _2590 <= _125;
    end
    assign _2591 = ~ _2590;
    assign _6059 = { _2659,
                     _4599 };
    assign _6055 = 16'b0000000000000001;
    assign _6056 = f_clk0 + _6055;
    assign _6052 = f_clk0 == _2641;
    assign _6053 = ~ _6052;
    assign _6054 = f_tick & _6053;
    assign _6057 = _6054 ? _6056 : f_clk0;
    assign _4585 = _1360[26:24];
    assign _4583 = _1732[93:91];
    assign _4582 = _1726[93:91];
    assign _4581 = _1720[93:91];
    assign _4580 = _1281[93:91];
    assign _2059 = f_chgmask2 & f_multi_eff;
    assign _2061 = _2059 == _468;
    assign _2052 = _2004 == _2641;
    assign _2048 = _2004 == _2205;
    assign _2049 = _2048 & _2029;
    assign _2046 = _1926 == _2000;
    assign _2050 = _2046 | _2049;
    assign _2053 = _1925 ? _2052 : _2050;
    assign _2043 = _1690[3:0];
    assign _2045 = _2043 == _2627;
    assign _2054 = _2045 | _2053;
    assign _2041 = _2004 == _2641;
    assign _2037 = _2004 == _2205;
    assign _2038 = _2037 & _2029;
    assign _2035 = _1926 == _2000;
    assign _2039 = _2035 | _2038;
    assign _2042 = _1925 ? _2041 : _2039;
    assign _2033 = _1986 == _2641;
    assign _2028 = { _2659,
                     f_adjage2 };
    assign _2029 = _1923 < _2028;
    assign _2023 = _1986 == _2205;
    assign _2030 = _2023 & _2029;
    assign _2021 = _1926 == _1983;
    assign _2031 = _2021 | _2030;
    assign _2034 = _1925 ? _2033 : _2031;
    assign _2020 = _1726[104:103];
    always @* begin
        case (_2020)
        0:
            _2055 = vdd;
        1:
            _2055 = _2034;
        2:
            _2055 = _2042;
        default:
            _2055 = _2054;
        endcase
    end
    assign _2019 = ~ _1663;
    assign _2056 = _2019 | _2055;
    assign _2012 = _1726[62:62];
    assign _2011 = _2009 == _2627;
    assign _2013 = _2011 & _2012;
    assign _2014 = _2013 & f_tx_last;
    assign _2015 = ~ _2014;
    assign _2009 = _1726[61:58];
    always @* begin
        case (_2009)
        0:
            _2016 = _2015;
        1:
            _2016 = _1620;
        2:
            _2016 = _1624;
        3:
            _2016 = _1628;
        4:
            _2016 = f_tx_empty;
        5:
            _2016 = _1104;
        6:
            _2016 = f_flag6;
        7:
            _2016 = _1647;
        8:
            _2016 = _533;
        9:
            _2016 = _1012;
        10:
            _2016 = _1015;
        11:
            _2016 = _1018;
        12:
            _2016 = _788;
        13:
            _2016 = _1002;
        14:
            _2016 = _1655;
        default:
            _2016 = _1008;
        endcase
    end
    assign _2017 = _2016 ^ _2012;
    assign _2004 = _1726[57:42];
    assign _2006 = _2004 == _2641;
    assign _1994 = _417[89:74];
    assign _1993 = _1273[89:74];
    assign _1991 = f_beat == _2443;
    assign _1992 = f_in_fetch & _1991;
    assign _1995 = _1992 ? _1994 : _1993;
    assign _1996 = { gnd,
                     _1995 };
    assign _1997 = _1996 + _1979;
    always @(posedge _428) begin
        if (_426)
            _2000 <= _2157;
        else
            _2000 <= _1997;
    end
    assign _2001 = _2000 < _1926;
    assign _2002 = ~ _2001;
    assign _1986 = _1726[41:26];
    assign _1988 = _1986 == _2205;
    assign _1979 = { _2092,
                     _1978 };
    assign _1931 = _417[73:58];
    assign _1930 = _1273[73:58];
    assign _1928 = f_beat == _2443;
    assign _1929 = f_in_fetch & _1928;
    assign _1932 = _1929 ? _1931 : _1930;
    assign _1933 = { gnd,
                     _1932 };
    assign _1980 = _1933 + _1979;
    always @(posedge _428) begin
        if (_426)
            _1983 <= _2157;
        else
            _1983 <= _1980;
    end
    assign _1926 = { gnd,
                     _1923 };
    assign _1984 = _1926 < _1983;
    assign _1985 = ~ _1984;
    assign _1989 = _1985 | _1988;
    assign _2003 = _1989 & _2002;
    assign _1922 = _1726[25:24];
    always @* begin
        case (_1922)
        0:
            _1923 = f_clk0;
        1:
            _1923 = _1321;
        2:
            _1923 = _1324;
        default:
            _1923 = _1324;
        endcase
    end
    assign _1925 = _1923 == _2641;
    assign _2007 = _1925 ? _2006 : _2003;
    assign _1916 = f_changed_all & f_chgmask2;
    assign _1918 = _1916 == _468;
    assign _1919 = ~ _1918;
    assign _1915 = f_chgmask2 == _468;
    assign _1920 = _1915 | _1919;
    assign _1909 = _1726[7:0];
    assign _1907 = _1726[15:8];
    assign _1908 = f_pins_s ^ _1907;
    assign _1910 = _1908 & _1909;
    assign _1912 = _1910 == _468;
    assign _1913 = f_valid2 & _1912;
    assign _1921 = _1913 & _1920;
    assign _2008 = _1921 & _2007;
    assign _2018 = _2008 & _2017;
    assign _2057 = _2018 & _2056;
    assign _2058 = f_in_eval & _2057;
    assign _2062 = _2058 & _2061;
    assign f_fire2 = _2062 & _1747;
    assign _2226 = f_fire2 ? _2689 : _2604;
    assign _1746 = f_policy == _2688;
    assign f_valid3 = _1732[111:111];
    assign _1736 = f_valid3 ? f_chgmask3 : _468;
    assign f_valid2 = _1726[111:111];
    assign _1730 = f_valid2 ? f_chgmask2 : _468;
    assign _1724 = f_valid1 ? f_chgmask1 : _468;
    assign _1718 = f_valid0 ? f_chgmask0 : _468;
    assign _1719 = f_watch | _1718;
    assign _1725 = _1719 | _1724;
    assign _1731 = _1725 | _1730;
    assign f_relevant = _1731 | _1736;
    assign _1738 = f_multi_eff & f_relevant;
    assign _1740 = _1738 == _468;
    assign _1741 = ~ _1740;
    assign f_amb_now = f_in_eval & _1741;
    assign _1743 = ~ f_amb_now;
    assign _1747 = _1743 | _1746;
    assign _1710 = f_changed & f_chg_now;
    assign _3806 = f_changed & f_chg_now;
    assign _3807 = _1709 | _3806;
    assign _3803 = _1257 == _2689;
    assign _3805 = _3803 ? _468 : _1709;
    assign _3802 = _1257 == _2688;
    assign _3808 = _3802 ? _3807 : _3805;
    assign _3810 = _2470 ? _468 : _3808;
    assign _126 = _3810;
    always @(posedge _428) begin
        if (_426)
            _1709 <= _468;
        else
            _1709 <= _126;
    end
    assign f_multi_eff = _1709 | _1710;
    assign _1901 = f_chgmask1 & f_multi_eff;
    assign _1903 = _1901 == _468;
    assign _1894 = _1846 == _2641;
    assign _1890 = _1846 == _2205;
    assign _1891 = _1890 & _1871;
    assign _1888 = _1768 == _1842;
    assign _1892 = _1888 | _1891;
    assign _1895 = _1767 ? _1894 : _1892;
    assign _1689 = 16'b1010110011100001;
    assign _3815 = _1690[10:10];
    assign _3814 = _1690[12:12];
    assign _3816 = _3814 ^ _3815;
    assign _3813 = _1690[13:13];
    assign _3817 = _3813 ^ _3816;
    assign _3812 = _1690[15:15];
    assign _3818 = _3812 ^ _3817;
    assign _3811 = _1690[14:0];
    assign _3819 = { _3811,
                     _3818 };
    assign _127 = _3819;
    always @(posedge _428) begin
        if (_426)
            _1690 <= _1689;
        else
            _1690 <= _127;
    end
    assign _1885 = _1690[3:0];
    assign _1887 = _1885 == _2627;
    assign _1896 = _1887 | _1895;
    assign _1883 = _1846 == _2641;
    assign _1879 = _1846 == _2205;
    assign _1880 = _1879 & _1871;
    assign _1877 = _1768 == _1842;
    assign _1881 = _1877 | _1880;
    assign _1884 = _1767 ? _1883 : _1881;
    assign _1875 = _1828 == _2641;
    assign _1870 = { _2659,
                     f_adjage1 };
    assign _1871 = _1765 < _1870;
    assign _1865 = _1828 == _2205;
    assign _1872 = _1865 & _1871;
    assign _1863 = _1768 == _1825;
    assign _1873 = _1863 | _1872;
    assign _1876 = _1767 ? _1875 : _1873;
    assign _1862 = _1720[104:103];
    always @* begin
        case (_1862)
        0:
            _1897 = vdd;
        1:
            _1897 = _1876;
        2:
            _1897 = _1884;
        default:
            _1897 = _1896;
        endcase
    end
    assign _129 = host_role;
    assign _3820 = _2470 ? _129 : _1661;
    assign _130 = _3820;
    always @(posedge _428) begin
        if (_426)
            _1661 <= _3511;
        else
            _1661 <= _130;
    end
    assign _1663 = _1661 == _2689;
    assign _1861 = ~ _1663;
    assign _1898 = _1861 | _1897;
    assign _3824 = _992 ? _2377 : _3822;
    assign _3822 = _950 ? _2377 : _1008;
    assign _3825 = _935 ? _3824 : _3822;
    assign _3827 = _753 ? _2375 : _3825;
    assign _3829 = _751 ? _2375 : _3827;
    assign _131 = _3829;
    always @(posedge _428) begin
        if (_426)
            _1008 <= _2375;
        else
            _1008 <= _131;
    end
    assign _4327 = _3848[7:0];
    assign _4328 = _4327 == _4126;
    assign _4293 = _3848[7:0];
    assign _4294 = _4293 + _4126;
    assign _4295 = { _468,
                     _4294 };
    assign _4289 = 16'b1010000000000001;
    assign _4287 = _4281[15:1];
    assign _4288 = { _2375,
                     _4287 };
    assign _4290 = _4288 ^ _4289;
    assign _4284 = _4281[15:1];
    assign _4285 = { _2375,
                     _4284 };
    assign _4277 = _4271[15:1];
    assign _4278 = { _2375,
                     _4277 };
    assign _4280 = _4278 ^ _4289;
    assign _4274 = _4271[15:1];
    assign _4275 = { _2375,
                     _4274 };
    assign _4267 = _4261[15:1];
    assign _4268 = { _2375,
                     _4267 };
    assign _4270 = _4268 ^ _4289;
    assign _4264 = _4261[15:1];
    assign _4265 = { _2375,
                     _4264 };
    assign _4257 = _4251[15:1];
    assign _4258 = { _2375,
                     _4257 };
    assign _4260 = _4258 ^ _4289;
    assign _4254 = _4251[15:1];
    assign _4255 = { _2375,
                     _4254 };
    assign _4247 = _4241[15:1];
    assign _4248 = { _2375,
                     _4247 };
    assign _4250 = _4248 ^ _4289;
    assign _4244 = _4241[15:1];
    assign _4245 = { _2375,
                     _4244 };
    assign _4237 = _4231[15:1];
    assign _4238 = { _2375,
                     _4237 };
    assign _4240 = _4238 ^ _4289;
    assign _4234 = _4231[15:1];
    assign _4235 = { _2375,
                     _4234 };
    assign _4227 = _4221[15:1];
    assign _4228 = { _2375,
                     _4227 };
    assign _4230 = _4228 ^ _4289;
    assign _4224 = _4221[15:1];
    assign _4225 = { _2375,
                     _4224 };
    assign _4217 = _4211[15:1];
    assign _4218 = { _2375,
                     _4217 };
    assign _4220 = _4218 ^ _4289;
    assign _4214 = _4211[15:1];
    assign _4215 = { _2375,
                     _4214 };
    assign _4210 = { _468,
                     _4126 };
    assign _4211 = _3848 ^ _4210;
    assign _4212 = _4211[0:0];
    assign _4221 = _4212 ? _4220 : _4215;
    assign _4222 = _4221[0:0];
    assign _4231 = _4222 ? _4230 : _4225;
    assign _4232 = _4231[0:0];
    assign _4241 = _4232 ? _4240 : _4235;
    assign _4242 = _4241[0:0];
    assign _4251 = _4242 ? _4250 : _4245;
    assign _4252 = _4251[0:0];
    assign _4261 = _4252 ? _4260 : _4255;
    assign _4262 = _4261[0:0];
    assign _4271 = _4262 ? _4270 : _4265;
    assign _4272 = _4271[0:0];
    assign _4281 = _4272 ? _4280 : _4275;
    assign _4282 = _4281[0:0];
    assign _4291 = _4282 ? _4290 : _4285;
    assign _4205 = 8'b00000111;
    assign _4202 = _4197[6:0];
    assign _4204 = { _4202,
                     _2375 };
    assign _4206 = _4204 ^ _4205;
    assign _4199 = _4197[6:0];
    assign _4201 = { _4199,
                     _2375 };
    assign _4192 = _4187[6:0];
    assign _4194 = { _4192,
                     _2375 };
    assign _4196 = _4194 ^ _4205;
    assign _4189 = _4187[6:0];
    assign _4191 = { _4189,
                     _2375 };
    assign _4182 = _4177[6:0];
    assign _4184 = { _4182,
                     _2375 };
    assign _4186 = _4184 ^ _4205;
    assign _4179 = _4177[6:0];
    assign _4181 = { _4179,
                     _2375 };
    assign _4172 = _4167[6:0];
    assign _4174 = { _4172,
                     _2375 };
    assign _4176 = _4174 ^ _4205;
    assign _4169 = _4167[6:0];
    assign _4171 = { _4169,
                     _2375 };
    assign _4162 = _4157[6:0];
    assign _4164 = { _4162,
                     _2375 };
    assign _4166 = _4164 ^ _4205;
    assign _4159 = _4157[6:0];
    assign _4161 = { _4159,
                     _2375 };
    assign _4152 = _4147[6:0];
    assign _4154 = { _4152,
                     _2375 };
    assign _4156 = _4154 ^ _4205;
    assign _4149 = _4147[6:0];
    assign _4151 = { _4149,
                     _2375 };
    assign _4142 = _4137[6:0];
    assign _4144 = { _4142,
                     _2375 };
    assign _4146 = _4144 ^ _4205;
    assign _4139 = _4137[6:0];
    assign _4141 = { _4139,
                     _2375 };
    assign _4132 = _4127[6:0];
    assign _4134 = { _4132,
                     _2375 };
    assign _4136 = _4134 ^ _4205;
    assign _4129 = _4127[6:0];
    assign _4131 = { _4129,
                     _2375 };
    always @(posedge _428) begin
        if (_426)
            _4125 <= _468;
        else
            _4125 <= _4122;
    end
    assign _3851 = _137[2:2];
    assign _4126 = _3851 ? _4125 : f_eng_d;
    assign _3850 = _3848[7:0];
    assign _4127 = _3850 ^ _4126;
    assign _4128 = _4127[7:7];
    assign _4137 = _4128 ? _4136 : _4131;
    assign _4138 = _4137[7:7];
    assign _4147 = _4138 ? _4146 : _4141;
    assign _4148 = _4147[7:7];
    assign _4157 = _4148 ? _4156 : _4151;
    assign _4158 = _4157[7:7];
    assign _4167 = _4158 ? _4166 : _4161;
    assign _4168 = _4167[7:7];
    assign _4177 = _4168 ? _4176 : _4171;
    assign _4178 = _4177[7:7];
    assign _4187 = _4178 ? _4186 : _4181;
    assign _4188 = _4187[7:7];
    assign _4197 = _4188 ? _4196 : _4191;
    assign _4198 = _4197[7:7];
    assign _4207 = _4198 ? _4206 : _4201;
    assign _4208 = { _468,
                     _4207 };
    assign _3844 = _3830 == _2689;
    assign _3847 = _3844 ? _2641 : _2205;
    assign _4299 = _3830 == _3511;
    assign _4301 = _4299 ? _2205 : _3847;
    assign _4297 = _3839 ? _4296 : _453;
    assign _4302 = _3833 ? _4301 : _4297;
    assign _132 = _4302;
    always @(posedge _428) begin
        if (_426)
            _453 <= _2205;
        else
            _453 <= _132;
    end
    assign _4318 = _3839 ? _2375 : _3842;
    assign _4314 = f_w_rx_pin[2:2];
    assign _4312 = f_w_rx_op == _3511;
    assign _4313 = _2222 & _4312;
    assign _4315 = _4313 & _4314;
    assign _4310 = _4309 | _294;
    assign _4316 = _4310 | _4315;
    assign _4320 = _4316 ? _2377 : _4318;
    assign _4322 = _3833 ? _2375 : _4320;
    assign _133 = _4322;
    always @(posedge _428) begin
        if (_426)
            _3842 <= _2375;
        else
            _3842 <= _133;
    end
    assign _3848 = _3842 ? _3847 : _453;
    always @* begin
        case (_3830)
        0:
            _4296 = _3848;
        1:
            _4296 = _4208;
        2:
            _4296 = _4291;
        default:
            _4296 = _4295;
        endcase
    end
    assign _4326 = _4296 == _2205;
    assign _4324 = _3830 == _2604;
    assign _4329 = _4324 ? _4328 : _4326;
    assign _3835 = f_act_en & _2338;
    always @(posedge _428) begin
        if (_426)
            _3838 <= _2375;
        else
            _3838 <= _3835;
    end
    assign _3834 = _137[2:2];
    assign _3839 = _3834 ? _3838 : f_eng_push;
    assign _4330 = _3839 ? _4329 : _1654;
    assign _3830 = _137[1:0];
    assign _3832 = _3830 == _3511;
    assign _3833 = _2470 | _3832;
    assign _4332 = _3833 ? _2375 : _4330;
    assign _134 = _4332;
    always @(posedge _428) begin
        if (_426)
            _1654 <= _2375;
        else
            _1654 <= _134;
    end
    assign _4339 = _4338 ^ _141;
    assign _4340 = _4339 & _139;
    assign _4342 = _4340 == _2205;
    assign _4333 = ~ _316;
    assign _4343 = _4333 & _4342;
    assign _4345 = _4343 ? _2377 : _1005;
    assign _4346 = _1137 ? _4345 : _1005;
    assign _4347 = _992 ? _1005 : _4346;
    assign _4348 = _935 ? _4347 : _1005;
    assign _4350 = _753 ? _2375 : _4348;
    assign _4352 = _751 ? _2375 : _4350;
    assign _135 = _4352;
    always @(posedge _428) begin
        if (_426)
            _1005 <= _2375;
        else
            _1005 <= _135;
    end
    assign _137 = host_crc_cfg;
    assign _1648 = _137[1:0];
    assign _1650 = _1648 == _3511;
    assign _1651 = ~ _1650;
    assign _1655 = _1651 ? _1654 : _1005;
    assign _139 = host_lane1_sync_mask;
    assign _141 = host_lane1_sync;
    assign _4390 = g_crc[31:16];
    assign _4391 = _4390 ^ _141;
    assign _4392 = _4391 & _139;
    assign _4394 = _4392 == _2205;
    assign _4365 = _983 == _4364;
    assign _4366 = ~ _4365;
    assign _4368 = _4359 ? _4367 : g_crc_bad;
    assign _4369 = _1137 ? _4368 : g_crc_bad;
    assign _4370 = _992 ? g_crc_bad : _4369;
    assign _4371 = _935 ? _4370 : g_crc_bad;
    assign _4373 = _753 ? _2375 : _4371;
    assign _142 = _4373;
    always @(posedge _428) begin
        if (_426)
            g_crc_bad <= _2375;
        else
            g_crc_bad <= _142;
    end
    assign _4367 = g_crc_bad | _4366;
    assign _4384 = ~ _4367;
    assign _4382 = 6'b000001;
    assign _4383 = g_left == _4382;
    assign _4385 = _4383 ? _4384 : _1002;
    assign _4386 = _4359 ? _4385 : _1002;
    assign _4387 = _1137 ? _4386 : _1002;
    assign _4388 = _992 ? _1002 : _4387;
    assign _4389 = _935 ? _4388 : _1002;
    assign _4377 = ~ _751;
    assign _4375 = ~ _753;
    assign _4374 = g_rx_push & _316;
    assign _4376 = _4374 & _4375;
    assign _4378 = _4376 & _4377;
    assign _143 = _4378;
    always @(posedge _428) begin
        if (_426)
            g_resid_chk <= _2375;
        else
            g_resid_chk <= _143;
    end
    assign _4395 = g_resid_chk ? _4394 : _4389;
    assign _4397 = _753 ? _2375 : _4395;
    assign _4399 = _751 ? _2375 : _4397;
    assign _144 = _4399;
    always @(posedge _428) begin
        if (_426)
            _1002 <= _2375;
        else
            _1002 <= _144;
    end
    assign _4403 = _741 ? _2377 : _4401;
    assign _4401 = _699 ? _2377 : _1018;
    assign _4404 = _684 ? _4403 : _4401;
    assign _4406 = _495 ? _2375 : _4404;
    assign _4408 = _493 ? _2375 : _4406;
    assign _145 = _4408;
    always @(posedge _428) begin
        if (_426)
            _1018 <= _2375;
        else
            _1018 <= _145;
    end
    assign _4415 = _4414 ^ _150;
    assign _4416 = _4415 & _148;
    assign _4418 = _4416 == _2205;
    assign _4409 = ~ _372;
    assign _4419 = _4409 & _4418;
    assign _4421 = _4419 ? _2377 : _1015;
    assign _4422 = _1021 ? _4421 : _1015;
    assign _4423 = _741 ? _1015 : _4422;
    assign _4424 = _684 ? _4423 : _1015;
    assign _4426 = _495 ? _2375 : _4424;
    assign _4428 = _493 ? _2375 : _4426;
    assign _146 = _4428;
    always @(posedge _428) begin
        if (_426)
            _1015 <= _2375;
        else
            _1015 <= _146;
    end
    assign _148 = host_lane0_sync_mask;
    assign _150 = host_lane0_sync;
    assign _4466 = g_crc_0[31:16];
    assign _4467 = _4466 ^ _150;
    assign _4468 = _4467 & _148;
    assign _4470 = _4468 == _2205;
    assign _4441 = _732 == _4440;
    assign _4442 = ~ _4441;
    assign _4444 = _4435 ? _4443 : g_crc_bad_0;
    assign _4445 = _1021 ? _4444 : g_crc_bad_0;
    assign _4446 = _741 ? g_crc_bad_0 : _4445;
    assign _4447 = _684 ? _4446 : g_crc_bad_0;
    assign _4449 = _495 ? _2375 : _4447;
    assign _151 = _4449;
    always @(posedge _428) begin
        if (_426)
            g_crc_bad_0 <= _2375;
        else
            g_crc_bad_0 <= _151;
    end
    assign _4443 = g_crc_bad_0 | _4442;
    assign _4460 = ~ _4443;
    assign _4459 = g_left_0 == _4382;
    assign _4461 = _4459 ? _4460 : _1012;
    assign _4462 = _4435 ? _4461 : _1012;
    assign _4463 = _1021 ? _4462 : _1012;
    assign _4464 = _741 ? _1012 : _4463;
    assign _4465 = _684 ? _4464 : _1012;
    assign _4453 = ~ _493;
    assign _4451 = ~ _495;
    assign _4450 = g_rx_push_0 & _372;
    assign _4452 = _4450 & _4451;
    assign _4454 = _4452 & _4453;
    assign _152 = _4454;
    always @(posedge _428) begin
        if (_426)
            g_resid_chk_0 <= _2375;
        else
            g_resid_chk_0 <= _152;
    end
    assign _4471 = g_resid_chk_0 ? _4470 : _4465;
    assign _4473 = _495 ? _2375 : _4471;
    assign _4475 = _493 ? _2375 : _4473;
    assign _153 = _4475;
    always @(posedge _428) begin
        if (_426)
            _1012 <= _2375;
        else
            _1012 <= _153;
    end
    assign _155 = host_match_addr;
    assign _1646 = f_rx_sr[7:1];
    assign _1647 = _1646 == _155;
    assign _1644 = f_rx_sr[7:7];
    assign _1642 = f_rx_sr[6:6];
    assign _1640 = f_rx_sr[5:5];
    assign _1638 = f_rx_sr[4:4];
    assign _1636 = f_rx_sr[3:3];
    assign _1634 = f_rx_sr[2:2];
    assign _1632 = f_rx_sr[1:1];
    assign _1631 = f_rx_sr[0:0];
    assign _1633 = _1631 ^ _1632;
    assign _1635 = _1633 ^ _1634;
    assign _1637 = _1635 ^ _1636;
    assign _1639 = _1637 ^ _1638;
    assign _1641 = _1639 ^ _1640;
    assign _1643 = _1641 ^ _1642;
    assign f_flag6 = _1643 ^ _1644;
    assign _1103 = 6'b100000;
    assign _4530 = 6'b000000;
    assign _4513 = f_rx_used + _4382;
    assign _4511 = f_rx_used - _4382;
    assign _4514 = _3297 ? _4513 : _4511;
    assign _4507 = f_rx_rc - _4382;
    assign _4508 = _3311 ? _4507 : f_rx_rc;
    assign _4503 = ~ _294;
    assign _4497 = ~ f_eng_push;
    assign _4498 = _4309 & _4497;
    assign _4486 = _4309 & f_eng_push;
    assign _4485 = _4484 | _4309;
    assign _4487 = _2267 ? _4486 : _4485;
    assign _4480 = ~ _2267;
    assign _4481 = _4480 & _4309;
    assign _4488 = f_eng_wait ? _4487 : _4481;
    assign _4477 = ~ f_eng_push;
    assign _4476 = ~ f_eng_wait;
    assign _4478 = _4476 & _4477;
    assign _4479 = _294 | _4478;
    assign _4490 = _4479 ? _2375 : _4488;
    assign _156 = _4490;
    always @(posedge _428) begin
        if (_426)
            _4484 <= _2375;
        else
            _4484 <= _156;
    end
    assign _4499 = _4484 | _4498;
    assign _4496 = f_eng_wait & _2267;
    assign _4500 = _4496 & _4499;
    assign _4493 = ~ f_eng_push;
    assign _4494 = _4493 | _2267;
    assign _4305 = f_w_rx_pin[1:1];
    assign _4303 = ~ f_entry_now;
    assign _4304 = _2240 & _4303;
    assign _4306 = _4304 & _4305;
    always @(posedge _428) begin
        if (_426)
            _4309 <= _2375;
        else
            _4309 <= _4306;
    end
    assign _4491 = ~ f_eng_wait;
    assign _4492 = _4491 & _4309;
    assign _4495 = _4492 & _4494;
    assign _4501 = _4495 | _4500;
    assign _157 = _4501;
    assign _4504 = _157 & _4503;
    assign _4502 = ~ _292;
    assign _4505 = _4502 | _4504;
    assign _4516 = _4505 ? _4515 : _4508;
    always @(posedge _428) begin
        if (_426)
            _4519 <= _4530;
        else
            _4519 <= _4516;
    end
    assign f_rx_rc = _4519;
    assign _3293 = f_rx_rc == _4530;
    assign _3310 = ~ _3293;
    assign _160 = host_rx_pop;
    assign _3311 = _160 & _3310;
    assign _3296 = ~ _294;
    assign _3294 = ~ _1104;
    assign _4526 = ~ _4525;
    assign _4522 = f_eng_wait | f_eng_push;
    assign _4520 = _1136 | _1218;
    assign _4521 = _1102 | _4520;
    assign _4523 = _4521 | _4522;
    assign _4527 = _4523 & _4526;
    assign f_rx_push = _4527;
    assign _3295 = f_rx_push & _3294;
    assign _3297 = _3295 & _3296;
    assign _4509 = _3297 ^ _3311;
    assign _4515 = _4509 ? _4514 : f_rx_used;
    assign _4528 = _294 ? _4508 : _4515;
    always @(posedge _428) begin
        if (_426)
            _4531 <= _4530;
        else
            _4531 <= _4528;
    end
    assign f_rx_used = _4531;
    assign _1104 = f_rx_used == _1103;
    assign _1628 = f_rx_sr[0:0];
    assign _4551 = f_tx_sr[7:1];
    assign _4552 = { vdd,
                     _4551 };
    assign _4547 = f_tx_sr[7:4];
    assign _4546 = 4'b1111;
    assign _4548 = { _4546,
                     _4547 };
    assign _4544 = f_tx_sr[7:2];
    assign _4545 = { _2604,
                     _4544 };
    assign _4541 = f_tx_sr[7:1];
    assign _4542 = { vdd,
                     _4541 };
    assign _3569 = f_w_rx_pin[1:0];
    assign _3567 = f_w_rx_op == _3511;
    assign _3570 = _3567 ? _3569 : _3511;
    always @* begin
        case (_3570)
        0:
            _4550 = _4542;
        1:
            _4550 = _4545;
        2:
            _4550 = _4548;
        default:
            _4550 = _1125;
        endcase
    end
    assign _4553 = f_entry_now ? _4552 : _4550;
    assign _4539 = _4122[7:7];
    assign _4538 = _4122[6:6];
    assign _4537 = _4122[5:5];
    assign _4536 = _4122[4:4];
    assign _4535 = _4122[3:3];
    assign _4534 = _4122[2:2];
    assign _4533 = _4122[1:1];
    assign _4532 = _4122[0:0];
    assign _4540 = { _4532,
                     _4533,
                     _4534,
                     _4535,
                     _4536,
                     _4537,
                     _4538,
                     _4539 };
    assign _4122 = f_tx_empty ? _1125 : _4120;
    always @* begin
        case (f_a_tx_op)
        0:
            _4554 = f_tx_sr;
        1:
            _4554 = _4122;
        2:
            _4554 = _4540;
        default:
            _4554 = _4553;
        endcase
    end
    assign _4555 = f_act_en ? _4554 : f_tx_sr;
    assign _163 = _4555;
    always @(posedge _428) begin
        if (_426)
            f_tx_sr <= _468;
        else
            f_tx_sr <= _163;
    end
    assign _1624 = f_tx_sr[0:0];
    assign _165 = host_cnt_b;
    assign _4566 = _456 + _1129;
    assign _167 = host_cnt_a;
    assign _169 = host_cnt_updown;
    assign _4567 = _169 ? _4566 : _167;
    assign _4564 = _456 - _1129;
    assign _4561 = _1360[30:29];
    assign _4559 = _1732[99:98];
    assign _4558 = _1726[99:98];
    assign _4557 = _1720[99:98];
    assign _4556 = _1281[99:98];
    always @* begin
        case (f_winner)
        0:
            _4560 = _4556;
        1:
            _4560 = _4557;
        2:
            _4560 = _4558;
        default:
            _4560 = _4559;
        endcase
    end
    assign _4562 = f_entry_now ? _4561 : _4560;
    always @* begin
        case (_4562)
        0:
            _4568 = _456;
        1:
            _4568 = _4564;
        2:
            _4568 = _4567;
        default:
            _4568 = _165;
        endcase
    end
    assign _4569 = f_act_en ? _4568 : _456;
    assign _170 = _4569;
    always @(posedge _428) begin
        if (_426)
            _456 <= _468;
        else
            _456 <= _170;
    end
    assign _1620 = _456 == _468;
    assign f_tx_head_mark = _4119[8:8];
    assign _4576 = ~ f_tx_empty;
    assign _4578 = _4576 & f_tx_head_mark;
    assign _4573 = f_a_tx_op == _2689;
    assign _4571 = f_a_tx_op == _2688;
    assign _4574 = _4571 | _4573;
    assign _4575 = f_act_en & _4574;
    assign _4579 = _4575 ? _4578 : f_tx_last;
    assign _171 = _4579;
    always @(posedge _428) begin
        if (_426)
            f_tx_last <= _2375;
        else
            f_tx_last <= _171;
    end
    assign _1854 = _1720[62:62];
    assign _1853 = _1851 == _2627;
    assign _1855 = _1853 & _1854;
    assign _1856 = _1855 & f_tx_last;
    assign _1857 = ~ _1856;
    assign _1851 = _1720[61:58];
    always @* begin
        case (_1851)
        0:
            _1858 = _1857;
        1:
            _1858 = _1620;
        2:
            _1858 = _1624;
        3:
            _1858 = _1628;
        4:
            _1858 = f_tx_empty;
        5:
            _1858 = _1104;
        6:
            _1858 = f_flag6;
        7:
            _1858 = _1647;
        8:
            _1858 = _533;
        9:
            _1858 = _1012;
        10:
            _1858 = _1015;
        11:
            _1858 = _1018;
        12:
            _1858 = _788;
        13:
            _1858 = _1002;
        14:
            _1858 = _1655;
        default:
            _1858 = _1008;
        endcase
    end
    assign _1859 = _1858 ^ _1854;
    assign _1846 = _1720[57:42];
    assign _1848 = _1846 == _2641;
    assign _1836 = _417[105:90];
    assign _1835 = _1276[105:90];
    assign _1833 = f_beat == _703;
    assign _1834 = f_in_fetch & _1833;
    assign _1837 = _1834 ? _1836 : _1835;
    assign _1838 = { gnd,
                     _1837 };
    assign _1839 = _1838 + _1821;
    always @(posedge _428) begin
        if (_426)
            _1842 <= _2157;
        else
            _1842 <= _1839;
    end
    assign _1843 = _1842 < _1768;
    assign _1844 = ~ _1843;
    assign _1828 = _1720[41:26];
    assign _1830 = _1828 == _2205;
    assign _1821 = { _2092,
                     _1820 };
    assign _1773 = _417[89:74];
    assign _1772 = _1276[89:74];
    assign _1770 = f_beat == _703;
    assign _1771 = f_in_fetch & _1770;
    assign _1774 = _1771 ? _1773 : _1772;
    assign _1775 = { gnd,
                     _1774 };
    assign _1822 = _1775 + _1821;
    always @(posedge _428) begin
        if (_426)
            _1825 <= _2157;
        else
            _1825 <= _1822;
    end
    assign _1768 = { gnd,
                     _1765 };
    assign _1826 = _1768 < _1825;
    assign _1827 = ~ _1826;
    assign _1831 = _1827 | _1830;
    assign _1845 = _1831 & _1844;
    assign _4600 = { _2659,
                     _4599 };
    assign _4594 = _1324 + _6055;
    assign _4590 = _1324 == _2641;
    assign _4591 = ~ _4590;
    assign _4592 = f_tick & _4591;
    assign _4595 = _4592 ? _4594 : _1324;
    assign _4587 = f_a_rst[2:2];
    assign _4588 = f_act_en & _4587;
    assign _4601 = _4588 ? _4600 : _4595;
    assign _4603 = _2470 ? _2205 : _4601;
    assign _172 = _4603;
    always @(posedge _428) begin
        if (_426)
            _1324 <= _2205;
        else
            _1324 <= _172;
    end
    assign _2128 = _2098[0:0];
    assign _2130 = _2128 ? _1571 : _701;
    assign _2125 = _2098[1:1];
    assign _2127 = _2125 ? _1545 : _701;
    assign _2131 = _2127 < _2130;
    assign _2132 = _2131 ? _2130 : _2127;
    assign _2120 = _2098[2:2];
    assign _2122 = _2120 ? _1517 : _701;
    assign _2117 = _2098[3:3];
    assign _2119 = _2117 ? _1491 : _701;
    assign _2123 = _2119 < _2122;
    assign _2124 = _2123 ? _2122 : _2119;
    assign _2133 = _2124 < _2132;
    assign _2134 = _2133 ? _2132 : _2124;
    assign _2110 = _2098[4:4];
    assign _2112 = _2110 ? _1461 : _701;
    assign _2107 = _2098[5:5];
    assign _2109 = _2107 ? _1435 : _701;
    assign _2113 = _2109 < _2112;
    assign _2114 = _2113 ? _2112 : _2109;
    assign _2102 = _2098[6:6];
    assign _2104 = _2102 ? _1407 : _701;
    assign _2097 = _417[39:32];
    assign _2096 = _1270[39:32];
    assign _2094 = f_beat == _704;
    assign _2095 = f_in_fetch & _2094;
    assign _2098 = _2095 ? _2097 : _2096;
    assign _2099 = _2098[7:7];
    assign _2101 = _2099 ? _1381 : _701;
    assign _2105 = _2101 < _2104;
    assign _2106 = _2105 ? _2104 : _2101;
    assign _2115 = _2106 < _2114;
    assign _2116 = _2115 ? _2114 : _2106;
    assign _2135 = _2116 < _2134;
    assign _2136 = _2135 ? _2134 : _2116;
    always @(posedge _428) begin
        if (_426)
            f_adjage3 <= _701;
        else
            f_adjage3 <= _2136;
    end
    assign _1970 = _1940[0:0];
    assign _1972 = _1970 ? _1571 : _701;
    assign _1967 = _1940[1:1];
    assign _1969 = _1967 ? _1545 : _701;
    assign _1973 = _1969 < _1972;
    assign _1974 = _1973 ? _1972 : _1969;
    assign _1962 = _1940[2:2];
    assign _1964 = _1962 ? _1517 : _701;
    assign _1959 = _1940[3:3];
    assign _1961 = _1959 ? _1491 : _701;
    assign _1965 = _1961 < _1964;
    assign _1966 = _1965 ? _1964 : _1961;
    assign _1975 = _1966 < _1974;
    assign _1976 = _1975 ? _1974 : _1966;
    assign _1952 = _1940[4:4];
    assign _1954 = _1952 ? _1461 : _701;
    assign _1949 = _1940[5:5];
    assign _1951 = _1949 ? _1435 : _701;
    assign _1955 = _1951 < _1954;
    assign _1956 = _1955 ? _1954 : _1951;
    assign _1944 = _1940[6:6];
    assign _1946 = _1944 ? _1407 : _701;
    assign _1939 = _417[55:48];
    assign _4606 = f_beat == _2443;
    assign _4607 = _4606 ? _417 : _1273;
    assign _4604 = _1257 == _2688;
    assign _4608 = _4604 ? _4607 : _1273;
    assign _173 = _4608;
    always @(posedge _428) begin
        if (_426)
            _1273 <= _1269;
        else
            _1273 <= _173;
    end
    assign _1938 = _1273[55:48];
    assign _1936 = f_beat == _2443;
    assign _1937 = f_in_fetch & _1936;
    assign _1940 = _1937 ? _1939 : _1938;
    assign _1941 = _1940[7:7];
    assign _1943 = _1941 ? _1381 : _701;
    assign _1947 = _1943 < _1946;
    assign _1948 = _1947 ? _1946 : _1943;
    assign _1957 = _1948 < _1956;
    assign _1958 = _1957 ? _1956 : _1948;
    assign _1977 = _1958 < _1976;
    assign _1978 = _1977 ? _1976 : _1958;
    always @(posedge _428) begin
        if (_426)
            f_adjage2 <= _701;
        else
            f_adjage2 <= _1978;
    end
    assign _1812 = _1782[0:0];
    assign _1814 = _1812 ? _1571 : _701;
    assign _1809 = _1782[1:1];
    assign _1811 = _1809 ? _1545 : _701;
    assign _1815 = _1811 < _1814;
    assign _1816 = _1815 ? _1814 : _1811;
    assign _1804 = _1782[2:2];
    assign _1806 = _1804 ? _1517 : _701;
    assign _1801 = _1782[3:3];
    assign _1803 = _1801 ? _1491 : _701;
    assign _1807 = _1803 < _1806;
    assign _1808 = _1807 ? _1806 : _1803;
    assign _1817 = _1808 < _1816;
    assign _1818 = _1817 ? _1816 : _1808;
    assign _1794 = _1782[4:4];
    assign _1796 = _1794 ? _1461 : _701;
    assign _1791 = _1782[5:5];
    assign _1793 = _1791 ? _1435 : _701;
    assign _1797 = _1793 < _1796;
    assign _1798 = _1797 ? _1796 : _1793;
    assign _1786 = _1782[6:6];
    assign _1788 = _1786 ? _1407 : _701;
    assign _1781 = _417[71:64];
    assign _4611 = f_beat == _703;
    assign _4612 = _4611 ? _417 : _1276;
    assign _4609 = _1257 == _2688;
    assign _4613 = _4609 ? _4612 : _1276;
    assign _174 = _4613;
    always @(posedge _428) begin
        if (_426)
            _1276 <= _1269;
        else
            _1276 <= _174;
    end
    assign _1780 = _1276[71:64];
    assign _1778 = f_beat == _703;
    assign _1779 = f_in_fetch & _1778;
    assign _1782 = _1779 ? _1781 : _1780;
    assign _1783 = _1782[7:7];
    assign _1785 = _1783 ? _1381 : _701;
    assign _1789 = _1785 < _1788;
    assign _1790 = _1789 ? _1788 : _1785;
    assign _1799 = _1790 < _1798;
    assign _1800 = _1799 ? _1798 : _1790;
    assign _1819 = _1800 < _1818;
    assign _1820 = _1819 ? _1818 : _1800;
    always @(posedge _428) begin
        if (_426)
            f_adjage1 <= _701;
        else
            f_adjage1 <= _1820;
    end
    assign _1569 = { _3511,
                     f_tick };
    assign _1566 = f_tage0 + _742;
    assign _4615 = _1257 == _2689;
    assign _4617 = _4615 ? _701 : f_tage0;
    assign _4614 = _1257 == _2688;
    assign _4618 = _4614 ? _1570 : _4617;
    assign _175 = _4618;
    always @(posedge _428) begin
        if (_426)
            f_tage0 <= _701;
        else
            f_tage0 <= _175;
    end
    assign _1561 = f_tage0 == _2437;
    assign _1562 = ~ _1561;
    assign _1556 = f_changed[0:0];
    assign _1563 = _1556 & _1562;
    assign _1564 = _1563 & f_tick;
    assign _1567 = _1564 ? _1566 : f_tage0;
    assign _1553 = f_changed[0:0];
    assign _1554 = ~ _1553;
    assign _1552 = f_chg_now[0:0];
    assign _1555 = _1552 & _1554;
    assign _1570 = _1555 ? _1569 : _1567;
    assign _1549 = f_changed_all[0:0];
    assign _1550 = f_in_fetch & _1549;
    assign _1571 = _1550 ? _1570 : _701;
    assign _1547 = _1342[0:0];
    assign _1572 = _1547 ? _1571 : _701;
    assign _1543 = { _3511,
                     f_tick };
    assign _1540 = f_tage1 + _742;
    assign _4620 = _1257 == _2689;
    assign _4622 = _4620 ? _701 : f_tage1;
    assign _4619 = _1257 == _2688;
    assign _4623 = _4619 ? _1544 : _4622;
    assign _176 = _4623;
    always @(posedge _428) begin
        if (_426)
            f_tage1 <= _701;
        else
            f_tage1 <= _176;
    end
    assign _1535 = f_tage1 == _2437;
    assign _1536 = ~ _1535;
    assign _1530 = f_changed[1:1];
    assign _1537 = _1530 & _1536;
    assign _1538 = _1537 & f_tick;
    assign _1541 = _1538 ? _1540 : f_tage1;
    assign _1527 = f_changed[1:1];
    assign _1528 = ~ _1527;
    assign _1526 = f_chg_now[1:1];
    assign _1529 = _1526 & _1528;
    assign _1544 = _1529 ? _1543 : _1541;
    assign _1523 = f_changed_all[1:1];
    assign _1524 = f_in_fetch & _1523;
    assign _1545 = _1524 ? _1544 : _701;
    assign _1521 = _1342[1:1];
    assign _1546 = _1521 ? _1545 : _701;
    assign _1573 = _1546 < _1572;
    assign _1574 = _1573 ? _1572 : _1546;
    assign _1515 = { _3511,
                     f_tick };
    assign _1512 = f_tage2 + _742;
    assign _4625 = _1257 == _2689;
    assign _4627 = _4625 ? _701 : f_tage2;
    assign _4624 = _1257 == _2688;
    assign _4628 = _4624 ? _1516 : _4627;
    assign _177 = _4628;
    always @(posedge _428) begin
        if (_426)
            f_tage2 <= _701;
        else
            f_tage2 <= _177;
    end
    assign _1507 = f_tage2 == _2437;
    assign _1508 = ~ _1507;
    assign _1502 = f_changed[2:2];
    assign _1509 = _1502 & _1508;
    assign _1510 = _1509 & f_tick;
    assign _1513 = _1510 ? _1512 : f_tage2;
    assign _1499 = f_changed[2:2];
    assign _1500 = ~ _1499;
    assign _1498 = f_chg_now[2:2];
    assign _1501 = _1498 & _1500;
    assign _1516 = _1501 ? _1515 : _1513;
    assign _1495 = f_changed_all[2:2];
    assign _1496 = f_in_fetch & _1495;
    assign _1517 = _1496 ? _1516 : _701;
    assign _1493 = _1342[2:2];
    assign _1518 = _1493 ? _1517 : _701;
    assign _1489 = { _3511,
                     f_tick };
    assign _1486 = f_tage3 + _742;
    assign _4630 = _1257 == _2689;
    assign _4632 = _4630 ? _701 : f_tage3;
    assign _4629 = _1257 == _2688;
    assign _4633 = _4629 ? _1490 : _4632;
    assign _178 = _4633;
    always @(posedge _428) begin
        if (_426)
            f_tage3 <= _701;
        else
            f_tage3 <= _178;
    end
    assign _1481 = f_tage3 == _2437;
    assign _1482 = ~ _1481;
    assign _1476 = f_changed[3:3];
    assign _1483 = _1476 & _1482;
    assign _1484 = _1483 & f_tick;
    assign _1487 = _1484 ? _1486 : f_tage3;
    assign _1473 = f_changed[3:3];
    assign _1474 = ~ _1473;
    assign _1472 = f_chg_now[3:3];
    assign _1475 = _1472 & _1474;
    assign _1490 = _1475 ? _1489 : _1487;
    assign _1469 = f_changed_all[3:3];
    assign _1470 = f_in_fetch & _1469;
    assign _1491 = _1470 ? _1490 : _701;
    assign _1467 = _1342[3:3];
    assign _1492 = _1467 ? _1491 : _701;
    assign _1519 = _1492 < _1518;
    assign _1520 = _1519 ? _1518 : _1492;
    assign _1575 = _1520 < _1574;
    assign _1576 = _1575 ? _1574 : _1520;
    assign _1459 = { _3511,
                     f_tick };
    assign _1456 = f_tage4 + _742;
    assign _4635 = _1257 == _2689;
    assign _4637 = _4635 ? _701 : f_tage4;
    assign _4634 = _1257 == _2688;
    assign _4638 = _4634 ? _1460 : _4637;
    assign _179 = _4638;
    always @(posedge _428) begin
        if (_426)
            f_tage4 <= _701;
        else
            f_tage4 <= _179;
    end
    assign _1451 = f_tage4 == _2437;
    assign _1452 = ~ _1451;
    assign _1446 = f_changed[4:4];
    assign _1453 = _1446 & _1452;
    assign _1454 = _1453 & f_tick;
    assign _1457 = _1454 ? _1456 : f_tage4;
    assign _1443 = f_changed[4:4];
    assign _1444 = ~ _1443;
    assign _1442 = f_chg_now[4:4];
    assign _1445 = _1442 & _1444;
    assign _1460 = _1445 ? _1459 : _1457;
    assign _1439 = f_changed_all[4:4];
    assign _1440 = f_in_fetch & _1439;
    assign _1461 = _1440 ? _1460 : _701;
    assign _1437 = _1342[4:4];
    assign _1462 = _1437 ? _1461 : _701;
    assign _1433 = { _3511,
                     f_tick };
    assign _1430 = f_tage5 + _742;
    assign _4640 = _1257 == _2689;
    assign _4642 = _4640 ? _701 : f_tage5;
    assign _4639 = _1257 == _2688;
    assign _4643 = _4639 ? _1434 : _4642;
    assign _180 = _4643;
    always @(posedge _428) begin
        if (_426)
            f_tage5 <= _701;
        else
            f_tage5 <= _180;
    end
    assign _1425 = f_tage5 == _2437;
    assign _1426 = ~ _1425;
    assign _1420 = f_changed[5:5];
    assign _1427 = _1420 & _1426;
    assign _1428 = _1427 & f_tick;
    assign _1431 = _1428 ? _1430 : f_tage5;
    assign _1417 = f_changed[5:5];
    assign _1418 = ~ _1417;
    assign _1416 = f_chg_now[5:5];
    assign _1419 = _1416 & _1418;
    assign _1434 = _1419 ? _1433 : _1431;
    assign _1413 = f_changed_all[5:5];
    assign _1414 = f_in_fetch & _1413;
    assign _1435 = _1414 ? _1434 : _701;
    assign _1411 = _1342[5:5];
    assign _1436 = _1411 ? _1435 : _701;
    assign _1463 = _1436 < _1462;
    assign _1464 = _1463 ? _1462 : _1436;
    assign _1405 = { _3511,
                     f_tick };
    assign _1402 = f_tage6 + _742;
    assign _4645 = _1257 == _2689;
    assign _4647 = _4645 ? _701 : f_tage6;
    assign _4644 = _1257 == _2688;
    assign _4648 = _4644 ? _1406 : _4647;
    assign _181 = _4648;
    always @(posedge _428) begin
        if (_426)
            f_tage6 <= _701;
        else
            f_tage6 <= _181;
    end
    assign _1397 = f_tage6 == _2437;
    assign _1398 = ~ _1397;
    assign _1392 = f_changed[6:6];
    assign _1399 = _1392 & _1398;
    assign _1400 = _1399 & f_tick;
    assign _1403 = _1400 ? _1402 : f_tage6;
    assign _1389 = f_changed[6:6];
    assign _1390 = ~ _1389;
    assign _1388 = f_chg_now[6:6];
    assign _1391 = _1388 & _1390;
    assign _1406 = _1391 ? _1405 : _1403;
    assign _1385 = f_changed_all[6:6];
    assign _1386 = f_in_fetch & _1385;
    assign _1407 = _1386 ? _1406 : _701;
    assign _1383 = _1342[6:6];
    assign _1408 = _1383 ? _1407 : _701;
    assign _1379 = { _3511,
                     f_tick };
    assign _1376 = f_tage7 + _742;
    assign _4650 = _1257 == _2689;
    assign _4652 = _4650 ? _701 : f_tage7;
    assign _4649 = _1257 == _2688;
    assign _4653 = _4649 ? _1380 : _4652;
    assign _182 = _4653;
    always @(posedge _428) begin
        if (_426)
            f_tage7 <= _701;
        else
            f_tage7 <= _182;
    end
    assign _1357 = f_tage7 == _2437;
    assign _1358 = ~ _1357;
    assign _1352 = f_changed[7:7];
    assign _1359 = _1352 & _1358;
    assign _1374 = _1359 & f_tick;
    assign _1377 = _1374 ? _1376 : f_tage7;
    assign _1349 = f_changed[7:7];
    assign _1350 = ~ _1349;
    assign _1348 = f_chg_now[7:7];
    assign _1351 = _1348 & _1350;
    assign _1380 = _1351 ? _1379 : _1377;
    assign _1345 = f_changed_all[7:7];
    assign _1346 = f_in_fetch & _1345;
    assign _1381 = _1346 ? _1380 : _701;
    assign _1341 = _417[87:80];
    assign _6002 = f_pkt_g0 | f_pkt_g1;
    assign _6003 = _6002 | f_pkt_gh;
    assign _6001 = f_fetch_rd | f_sweeping;
    assign _6004 = _6001 | _6003;
    assign _5996 = f_store_we | f_rmw_go;
    assign _184 = host_rec_wdata;
    assign _5992 = _417[7:0];
    assign _5989 = _5116[3:0];
    assign _5991 = _5989 == _2627;
    assign _5993 = _5991 ? _5917 : _5992;
    assign _5987 = _417[15:8];
    assign _5984 = _5116[3:0];
    assign _5986 = _5984 == _3230;
    assign _5988 = _5986 ? _5917 : _5987;
    assign _5982 = _417[23:16];
    assign _5980 = 4'b0010;
    assign _5979 = _5116[3:0];
    assign _5981 = _5979 == _5980;
    assign _5983 = _5981 ? _5917 : _5982;
    assign _5977 = _417[31:24];
    assign _5975 = 4'b0011;
    assign _5974 = _5116[3:0];
    assign _5976 = _5974 == _5975;
    assign _5978 = _5976 ? _5917 : _5977;
    assign _5972 = _417[39:32];
    assign _5970 = 4'b0100;
    assign _5969 = _5116[3:0];
    assign _5971 = _5969 == _5970;
    assign _5973 = _5971 ? _5917 : _5972;
    assign _5967 = _417[47:40];
    assign _5965 = 4'b0101;
    assign _5964 = _5116[3:0];
    assign _5966 = _5964 == _5965;
    assign _5968 = _5966 ? _5917 : _5967;
    assign _5962 = _417[55:48];
    assign _5960 = 4'b0110;
    assign _5959 = _5116[3:0];
    assign _5961 = _5959 == _5960;
    assign _5963 = _5961 ? _5917 : _5962;
    assign _5957 = _417[63:56];
    assign _5955 = 4'b0111;
    assign _5954 = _5116[3:0];
    assign _5956 = _5954 == _5955;
    assign _5958 = _5956 ? _5917 : _5957;
    assign _5952 = _417[71:64];
    assign _5949 = _5116[3:0];
    assign _5951 = _5949 == _2284;
    assign _5953 = _5951 ? _5917 : _5952;
    assign _5947 = _417[79:72];
    assign _5945 = 4'b1001;
    assign _5944 = _5116[3:0];
    assign _5946 = _5944 == _5945;
    assign _5948 = _5946 ? _5917 : _5947;
    assign _5942 = _417[87:80];
    assign _5940 = 4'b1010;
    assign _5939 = _5116[3:0];
    assign _5941 = _5939 == _5940;
    assign _5943 = _5941 ? _5917 : _5942;
    assign _5937 = _417[95:88];
    assign _5935 = 4'b1011;
    assign _5934 = _5116[3:0];
    assign _5936 = _5934 == _5935;
    assign _5938 = _5936 ? _5917 : _5937;
    assign _5932 = _417[103:96];
    assign _5930 = 4'b1100;
    assign _5929 = _5116[3:0];
    assign _5931 = _5929 == _5930;
    assign _5933 = _5931 ? _5917 : _5932;
    assign _5927 = _417[111:104];
    assign _5925 = 4'b1101;
    assign _5924 = _5116[3:0];
    assign _5926 = _5924 == _5925;
    assign _5928 = _5926 ? _5917 : _5927;
    assign _5922 = _417[119:112];
    assign _5920 = 4'b1110;
    assign _5919 = _5116[3:0];
    assign _5921 = _5919 == _5920;
    assign _5923 = _5921 ? _5917 : _5922;
    assign _186 = host_pkt_wdata;
    assign _4661 = _4657 ? _186 : _4660;
    assign _187 = _4661;
    always @(posedge _428) begin
        if (_426)
            _4660 <= _468;
        else
            _4660 <= _187;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4668 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _189 = _4668;
    always @(posedge _428) begin
        if (_426)
            f_pkt_wd1 <= _468;
        else
            f_pkt_wd1 <= _189;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4675 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _191 = _4675;
    always @(posedge _428) begin
        if (_426)
            f_pkt_wd0 <= _468;
        else
            f_pkt_wd0 <= _191;
    end
    always @* begin
        case (_2506)
        0:
            _5917 = f_pkt_wd0;
        1:
            _5917 = f_pkt_wd1;
        2:
            _5917 = _4660;
        default:
            _5917 = _4660;
        endcase
    end
    assign _5916 = _417[127:120];
    assign _5913 = _5116[3:0];
    assign _5915 = _5913 == _4546;
    assign _5918 = _5915 ? _5917 : _5916;
    assign _5994 = { _5918,
                     _5923,
                     _5928,
                     _5933,
                     _5938,
                     _5943,
                     _5948,
                     _5953,
                     _5958,
                     _5963,
                     _5968,
                     _5973,
                     _5978,
                     _5983,
                     _5988,
                     _5993 };
    assign _5995 = f_store_we ? _184 : _5994;
    always @(posedge _428) begin
        if (_5996)
            _5997[_5912] <= _5995;
    end
    assign _5910 = f_beat[1:0];
    assign _193 = host_start_loc;
    assign _4688 = _1732[110:105];
    assign _4687 = _1726[110:105];
    assign _4686 = _1720[110:105];
    assign _4685 = _1281[110:105];
    always @* begin
        case (f_winner)
        0:
            _4689 = _4685;
        1:
            _4689 = _4686;
        2:
            _4689 = _4687;
        default:
            _4689 = _4688;
        endcase
    end
    assign _4690 = _4689 == _2306;
    assign _4691 = ~ _4690;
    assign _4692 = _4691 ? _4689 : _2306;
    assign _195 = host_recover_loc;
    assign _4679 = _2470 ? _195 : _4678;
    assign _196 = _4679;
    always @(posedge _428) begin
        if (_426)
            _4678 <= _4530;
        else
            _4678 <= _196;
    end
    assign f_policy = _1360[59:58];
    assign _4682 = f_policy == _2689;
    assign _4683 = _4682 ? _4678 : _2306;
    assign _4684 = f_viol_now ? _4683 : _2306;
    assign _4693 = _2222 ? _4692 : _4684;
    assign _4680 = _1257 == _2689;
    assign _4694 = _4680 ? _4693 : _2306;
    assign _4695 = _2470 ? _193 : _4694;
    assign _197 = _4695;
    always @(posedge _428) begin
        if (_426)
            _2306 <= _4530;
        else
            _2306 <= _197;
    end
    assign _5911 = { _2306,
                     _5910 };
    assign _4698 = 13'b0000000000001;
    assign _4699 = f_sw_cnt + _4698;
    assign _4697 = _3676 ? _2659 : f_sw_cnt;
    assign _4700 = f_sweeping ? _4699 : _4697;
    assign _198 = _4700;
    always @(posedge _428) begin
        if (_426)
            f_sw_cnt <= _2659;
        else
            f_sw_cnt <= _198;
    end
    assign _5908 = f_sw_cnt[11:4];
    assign _200 = host_rec_waddr;
    always @* begin
        case (_2506)
        0:
            _5116 = f_pkt_wa0;
        1:
            _5116 = f_pkt_wa1;
        2:
            _5116 = _4713;
        default:
            _5116 = _4713;
        endcase
    end
    assign _5113 = f_pkt_addr0[11:0];
    assign _4704 = f_pkt_addr0[11:0];
    assign _4705 = f_pkt_acc0 ? _4704 : f_pkt_wa0;
    assign _201 = _4705;
    always @(posedge _428) begin
        if (_426)
            f_pkt_wa0 <= _2704;
        else
            f_pkt_wa0 <= _201;
    end
    assign _5114 = f_pkt_tx_req0 ? _5113 : f_pkt_wa0;
    assign _5110 = f_pkt_addr1[11:0];
    assign _4709 = f_pkt_addr1[11:0];
    assign _4710 = f_pkt_acc1 ? _4709 : f_pkt_wa1;
    assign _202 = _4710;
    always @(posedge _428) begin
        if (_426)
            f_pkt_wa1 <= _2704;
        else
            f_pkt_wa1 <= _202;
    end
    assign _5111 = f_pkt_tx_req1 ? _5110 : f_pkt_wa1;
    assign _4714 = _4657 ? _205 : _4713;
    assign _203 = _4714;
    always @(posedge _428) begin
        if (_426)
            _4713 <= _2704;
        else
            _4713 <= _203;
    end
    assign _5112 = f_pkt_g1 ? _5111 : _4713;
    assign _5115 = f_pkt_g0 ? _5114 : _5112;
    assign _2502 = ~ _2501;
    assign _4779 = _2506 == _2689;
    assign _4780 = f_rmw_go & _4779;
    assign _4776 = ~ _4717;
    assign _4777 = f_pkt_gh & _4776;
    assign _4781 = _4777 | _4780;
    assign _4783 = _4781 ? _2375 : _4770;
    assign _4656 = ~ f_sweeping;
    assign _205 = host_pkt_addr;
    assign _2427 = { gnd,
                     _205 };
    assign _2430 = _2427 < _2429;
    assign _2431 = _207 & _2430;
    assign _207 = host_pkt_we;
    assign _4718 = _4657 ? _207 : _4717;
    assign _208 = _4718;
    always @(posedge _428) begin
        if (_426)
            _4717 <= _2375;
        else
            _4717 <= _208;
    end
    assign _4772 = ~ _4717;
    assign _4773 = f_pkt_gh & _4772;
    assign _209 = _4773;
    always @(posedge _428) begin
        if (_426)
            _466 <= _2375;
        else
            _466 <= _209;
    end
    assign _4774 = _4770 | _466;
    assign _210 = _4774;
    assign _2432 = _210 | _2431;
    assign _2433 = _212 & _2432;
    assign _4654 = ~ _2433;
    assign _212 = host_pkt_req;
    assign _4655 = _212 & _4654;
    assign _4657 = _4655 & _4656;
    assign _4785 = _4657 ? _2377 : _4783;
    assign _4787 = f_spec_we ? _2375 : _4785;
    assign _213 = _4787;
    always @(posedge _428) begin
        if (_426)
            _4770 <= _2375;
        else
            _4770 <= _213;
    end
    assign _4765 = f_pkt_tx_req1 | _4764;
    assign _4766 = ~ _4765;
    assign _4742 = f_pkt_tx_req0 | _4741;
    assign _4743 = ~ _4742;
    assign _4744 = _4721 & _4743;
    assign _4767 = _4744 & _4766;
    assign f_pkt_gh = _4767 & _4770;
    assign _5902 = f_pkt_gh & _4717;
    assign _5900 = f_pkt_g1 & _4764;
    assign _4737 = ~ _4736;
    assign _4732 = ~ _4731;
    assign _5882 = ~ _404;
    assign _5883 = _409 & _5882;
    assign _5884 = _5883 | _1059;
    assign _5887 = _5884 ? _2688 : _2689;
    assign _5875 = ~ _1081;
    assign _5876 = _1073 & _5875;
    assign _5877 = _533 | _5876;
    assign _5878 = _5877 | _5867;
    assign _5880 = _5878 ? _2689 : _5874;
    assign _5861 = g_run_0 + _742;
    assign _5858 = g_run_0 + _742;
    assign _5854 = vdd == g_last_0;
    assign _5852 = g_run_0 == _701;
    assign _5853 = ~ _5852;
    assign _5855 = _5853 & _5854;
    assign _5859 = _5855 ? _5858 : _742;
    assign _5850 = _386 == _2689;
    assign _5862 = _5850 ? _5861 : _5859;
    assign _5863 = _5862 == _223;
    assign _5844 = g_run_0 + _742;
    assign _5840 = gnd == g_last_0;
    assign _5838 = g_run_0 == _701;
    assign _5839 = ~ _5838;
    assign _5841 = _5839 & _5840;
    assign _5845 = _5841 ? _5844 : _742;
    assign _5836 = _386 == _2689;
    assign _5847 = _5836 ? _701 : _5845;
    assign _5848 = _5847 == _223;
    assign _5864 = _732 ? _5863 : _5848;
    assign _5865 = _709 & _5864;
    assign _5866 = ~ _5865;
    assign _5832 = g_left_0 == _4382;
    assign _5830 = g_left_0 == _4530;
    assign _5833 = _4435 ? _5832 : _5830;
    assign _5825 = g_cnt_0 + _6055;
    assign _5826 = _5825 == _1034;
    assign _5823 = g_cnt_0 == _1034;
    assign _5827 = _1036 ? _5826 : _5823;
    assign _5821 = ~ _741;
    assign _5822 = _684 & _5821;
    assign _5828 = _5822 & _5827;
    assign _5834 = _5828 & _5833;
    assign _5867 = _5834 & _5866;
    assign _5869 = _5867 ? _2604 : _5820;
    assign _5871 = _741 ? _3511 : _5869;
    assign _5817 = _1081 ? _5815 : _2604;
    assign _5811 = _525 & _523;
    assign _5813 = _5811 ? _2689 : g_mode_0;
    assign _5815 = _1061 ? _2689 : _5813;
    assign _5818 = _1073 ? _5817 : _5815;
    assign _4818 = _1081 ? _4817 : _4790;
    assign _4819 = _1073 ? _4818 : _4790;
    assign _214 = _4819;
    always @(posedge _428) begin
        if (_426)
            _4790 <= _2375;
        else
            _4790 <= _214;
    end
    assign _4831 = ~ _4817;
    assign _4829 = ~ f_lane0_out;
    assign _4830 = _4817 ? f_lane0_out : _4829;
    always @* begin
        case (_400)
        0:
            _4832 = _4817;
        1:
            _4832 = _4830;
        2:
            _4832 = _4831;
        default:
            _4832 = _4817;
        endcase
    end
    assign _4833 = _1081 ? _4832 : _2377;
    assign _4834 = _1073 ? _4833 : f_lane0_out;
    assign _4826 = ~ _1072;
    assign _4823 = _400 == _2689;
    assign _4820 = ~ _409;
    assign _4821 = _500 & _4820;
    assign _4824 = _4821 & _4823;
    assign _4825 = _4824 & _683;
    assign _4827 = _4825 & _4826;
    assign _4835 = _4827 ? _4790 : _4834;
    assign _4837 = _699 ? _2377 : _4835;
    assign _4839 = _1056 ? _2377 : _4837;
    assign _4841 = _495 ? _2377 : _4839;
    assign _4843 = _493 ? _2377 : _4841;
    assign _215 = _4843;
    always @(posedge _428) begin
        if (_426)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _215;
    end
    assign _697 = _516 == f_lane0_out;
    assign _698 = ~ _697;
    assign _691 = _400 == _2689;
    assign _692 = ~ _691;
    assign _688 = ~ _404;
    assign _217 = host_lane0_readback;
    assign _685 = ~ _409;
    assign _686 = _500 & _685;
    assign _687 = _686 & _217;
    assign _689 = _687 & _688;
    assign _693 = _689 & _692;
    assign _694 = _693 & _683;
    assign _699 = _694 & _698;
    assign _5820 = _699 ? _3511 : _5818;
    assign _661 = _655 == _2205;
    assign _658 = _576 == _655;
    assign _649 = _398[15:2];
    assign _650 = { _3511,
                    _649 };
    assign _646 = _398[15:1];
    assign _647 = { _2375,
                    _646 };
    assign _651 = _647 + _650;
    assign _643 = _398[15:1];
    assign _644 = { _2375,
                    _643 };
    assign _641 = _409 & _527;
    assign _652 = _641 ? _651 : _644;
    always @(posedge _428) begin
        if (_426)
            _655 <= _2205;
        else
            _655 <= _652;
    end
    assign _656 = g_ph_0 == _655;
    assign _640 = ~ _639;
    assign _657 = _640 & _656;
    assign _632 = ~ g_hoff_0;
    assign _609 = _606[17:0];
    assign _605 = 19'b0000000000000000000;
    assign _603 = _539 + _541;
    always @(posedge _428) begin
        if (_426)
            _606 <= _605;
        else
            _606 <= _603;
    end
    assign _607 = _606[18:18];
    assign _608 = ~ _607;
    assign _610 = { _608,
                    _609 };
    assign _601 = _593[17:0];
    assign _599 = _593[18:18];
    assign _600 = ~ _599;
    assign _602 = { _600,
                    _601 };
    assign _611 = _602 < _610;
    assign _596 = _593[17:0];
    assign _591 = ~ _570;
    assign _590 = ~ _589;
    assign _592 = _590 & _591;
    assign _586 = { gnd,
                    g_ph_0 };
    assign _579 = g_ph_0 == _2205;
    assign _580 = { _579,
                    _579 };
    assign _581 = { _580,
                    _580 };
    assign _582 = { _581,
                    _581 };
    assign _583 = { _582,
                    _582 };
    assign _584 = { _583,
                    _579 };
    assign _577 = { gnd,
                    _576 };
    assign _585 = _577 | _584;
    assign _569 = ~ _568;
    assign _5807 = ~ g_hoff_0;
    assign _5804 = _525 & _523;
    assign _5805 = _5804 & _527;
    assign _5806 = _5805 ? _568 : g_hoff_0;
    assign _635 = _619 < g_ph_0;
    assign _636 = ~ _635;
    assign _576 = g_ph_0 - _6055;
    assign _5790 = g_ph_0 + _6055;
    assign _5791 = _639 ? _5790 : g_ph_0;
    assign _5792 = _633 ? _576 : _5791;
    assign _5794 = _530 ? _2205 : _5792;
    assign _5796 = _5794 + _6055;
    assign _4875 = _4871 == _2157;
    assign _4867 = { gnd,
                     _398 };
    always @(posedge _428) begin
        if (_426)
            _4870 <= _2157;
        else
            _4870 <= _4867;
    end
    assign _4862 = 17'b00000000000000001;
    assign _4861 = { gnd,
                     _398 };
    assign _4863 = _4861 - _4862;
    always @(posedge _428) begin
        if (_426)
            _4866 <= _2157;
        else
            _4866 <= _4863;
    end
    assign _219 = host_lane0_div_frac;
    assign _4879 = { gnd,
                     _219 };
    assign _4881 = _4880[7:0];
    assign _4882 = _4877 ? _4881 : _4852;
    assign _4883 = _4849 ? _4882 : _4852;
    assign _4885 = _495 ? _468 : _4883;
    assign _220 = _4885;
    always @(posedge _428) begin
        if (_426)
            _4852 <= _468;
        else
            _4852 <= _220;
    end
    assign _4878 = { gnd,
                     _4852 };
    assign _4880 = _4878 + _4879;
    assign _4886 = _4880[8:8];
    assign _4887 = _4877 ? _4886 : g_extra;
    assign _4888 = _4849 ? _4887 : g_extra;
    assign _4890 = _495 ? _2375 : _4888;
    assign _221 = _4890;
    always @(posedge _428) begin
        if (_426)
            g_extra <= _2375;
        else
            g_extra <= _221;
    end
    assign _4871 = g_extra ? _4870 : _4866;
    assign _4857 = { gnd,
                     g_ph_0 };
    assign _4872 = _4857 == _4871;
    assign _4855 = ~ _639;
    assign _4854 = ~ _633;
    assign _4856 = _4854 & _4855;
    assign _4873 = _4856 & _4872;
    assign _4876 = _530 ? _4875 : _4873;
    assign _4853 = ~ _404;
    assign _4877 = _4853 & _4876;
    assign _5798 = _4877 ? _2205 : _5796;
    assign _4848 = ~ _404;
    assign _5787 = ~ _2545;
    assign _5780 = _4736 ? _2377 : _4731;
    assign _2350 = ~ _2349;
    assign _2343 = g_bitpos_0 == _701;
    assign _223 = host_lane0_stuff_len;
    assign _5769 = g_run_0 + _742;
    assign _5770 = _732 ? _5769 : _701;
    assign _5765 = g_run_0 + _742;
    assign _5761 = _732 == g_last_0;
    assign _5759 = g_run_0 == _701;
    assign _5760 = ~ _5759;
    assign _5762 = _5760 & _5761;
    assign _5766 = _5762 ? _5765 : _742;
    assign _5757 = _386 == _2689;
    assign _5771 = _5757 ? _5770 : _5766;
    assign _5772 = _741 ? _5755 : _5771;
    assign _5751 = g_run_0 + _742;
    assign _5752 = _4817 ? _5751 : _701;
    assign _5747 = g_run_0 + _742;
    assign _5743 = _4817 == g_last_0;
    assign _5741 = g_run_0 == _701;
    assign _5742 = ~ _5741;
    assign _5744 = _5742 & _5743;
    assign _5748 = _5744 ? _5747 : _742;
    assign _5739 = _386 == _2689;
    assign _5753 = _5739 ? _5752 : _5748;
    assign _4906 = _4905 ? _4903 : g_lim;
    assign _4907 = g_len_cap ? _4906 : g_lim;
    assign _224 = _4907;
    always @(posedge _428) begin
        if (_426)
            g_lim <= _468;
        else
            g_lim <= _224;
    end
    assign _1033 = { _468,
                     g_lim };
    assign _226 = host_lane0_frame_bits;
    assign _4413 = g_sr[14:0];
    assign _4414 = { _4413,
                     _732 };
    assign _4908 = _1021 ? _4414 : g_sr;
    assign _4909 = _741 ? g_sr : _4908;
    assign _4910 = _684 ? _4909 : g_sr;
    assign _4912 = _495 ? _2205 : _4910;
    assign _227 = _4912;
    always @(posedge _428) begin
        if (_426)
            g_sr <= _2205;
        else
            g_sr <= _227;
    end
    assign _4898 = g_sr[3:0];
    assign _229 = host_lane0_len_max;
    assign _4899 = _229 < _4898;
    assign _4900 = _4899 ? _229 : _4898;
    assign _4902 = { _2375,
                     _4900,
                     _701 };
    assign _4896 = { _3511,
                     _363 };
    assign _4903 = _4896 + _4902;
    assign _4904 = { _468,
                     _4903 };
    assign _4905 = _4904 < _226;
    assign _4933 = _4905 ? _2377 : g_len_known;
    assign _4919 = g_cnt_0[5:0];
    assign _4920 = _4919 == _370;
    assign _4915 = g_cnt_0[15:6];
    assign _4917 = _4915 == _2656;
    assign _4913 = ~ _372;
    assign _231 = host_lane0_len_en;
    assign _4914 = _231 & _4913;
    assign _4918 = _4914 & _4917;
    assign _4921 = _4918 & _4920;
    assign _4923 = _4921 ? _2377 : g_len_cap;
    assign _4924 = _1036 ? _4923 : g_len_cap;
    assign _4925 = _1021 ? _4924 : g_len_cap;
    assign _4926 = _741 ? g_len_cap : _4925;
    assign _4927 = _684 ? _4926 : g_len_cap;
    assign _4929 = g_len_cap ? _2375 : _4927;
    assign _4931 = _495 ? _2375 : _4929;
    assign _232 = _4931;
    always @(posedge _428) begin
        if (_426)
            g_len_cap <= _2375;
        else
            g_len_cap <= _232;
    end
    assign _4934 = g_len_cap ? _4933 : g_len_known;
    assign _4936 = _495 ? _2375 : _4934;
    assign _233 = _4936;
    always @(posedge _428) begin
        if (_426)
            g_len_known <= _2375;
        else
            g_len_known <= _233;
    end
    assign _1034 = g_len_known ? _1033 : _226;
    assign _5731 = g_cnt_0 + _6055;
    assign _5732 = _1036 ? _5731 : _5729;
    assign _5733 = _1021 ? _5732 : _5729;
    assign _5706 = _741 ? _5705 : _732;
    assign _4814 = _4806[7:7];
    assign _4813 = _4806[6:6];
    assign _4812 = _4806[5:5];
    assign _4811 = _4806[4:4];
    assign _4810 = _4806[3:3];
    assign _4809 = _4806[2:2];
    assign _4808 = _4806[1:1];
    assign _4804 = _4796[7:7];
    assign _4803 = _4796[6:6];
    assign _4802 = _4796[5:5];
    assign _4801 = _4796[4:4];
    assign _4800 = _4796[3:3];
    assign _4799 = _4796[2:2];
    assign _4798 = _4796[1:1];
    assign _4947 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4949 = _4944 ? _2375 : _4947;
    assign _4951 = _4942 ? _2375 : _4949;
    assign _234 = _4951;
    always @(posedge _428) begin
        if (_426)
            _4736 <= _2375;
        else
            _4736 <= _234;
    end
    assign _4955 = _4736 ? _489 : _4954;
    assign _235 = _4955;
    always @(posedge _428) begin
        if (_426)
            _4954 <= _468;
        else
            _4954 <= _235;
    end
    assign _236 = _4954;
    assign _4791 = ~ _409;
    assign _4792 = _411 & _4791;
    assign _4793 = _4792 ? _236 : _4120;
    assign _237 = _4731;
    assign _2348 = ~ _237;
    assign _5607 = _358 + _4382;
    assign _5605 = _358 - _4382;
    assign _5608 = _3925 ? _5607 : _5605;
    assign _1106 = _358 == _1103;
    assign _3924 = ~ _1106;
    assign _3921 = ~ _356;
    assign _239 = host_tx_push;
    assign _3922 = _239 & _3921;
    assign _5601 = _5192 ? _1136 : _2375;
    assign _1216 = _338 & _352;
    assign _1217 = ~ _1216;
    assign _1210 = ~ g_rx_push;
    assign _1204 = g_bitpos + _742;
    assign _1199 = ~ _965;
    assign g_tx_bit = _1189 & _1197;
    assign _1200 = g_tx_bit & _1199;
    assign _1201 = _1200 & g_data_left;
    assign _1202 = _1161 | _1201;
    assign _1205 = _1202 ? _1204 : g_bitpos;
    assign _1207 = _1205 == _701;
    assign _1208 = ~ _1207;
    assign _1173 = _1172 & _352;
    assign _1209 = _1173 & _1208;
    assign _1211 = _1209 & _1210;
    always @(posedge _428) begin
        if (_426)
            _1214 <= _2375;
        else
            _1214 <= _1211;
    end
    assign _1166 = g_bitpos == _2437;
    assign _1157 = g_cnt[5:0];
    assign _1158 = _1157 < _255;
    assign _1159 = ~ _1158;
    assign _1153 = g_cnt[15:6];
    assign _1155 = _1153 == _2656;
    assign _1156 = ~ _1155;
    assign _1160 = _1156 | _1159;
    assign _5589 = ~ _348;
    assign _5590 = _352 & _5589;
    assign _5591 = _5590 | _1175;
    assign _5594 = _5591 ? _2688 : _2689;
    assign _5582 = ~ _1197;
    assign _5583 = _1189 & _5582;
    assign _5584 = _788 | _5583;
    assign _5585 = _5584 | _5574;
    assign _5587 = _5585 ? _2689 : _5581;
    assign _5568 = g_run + _742;
    assign _5565 = g_run + _742;
    assign _5561 = vdd == g_last;
    assign _5559 = g_run == _701;
    assign _5560 = ~ _5559;
    assign _5562 = _5560 & _5561;
    assign _5566 = _5562 ? _5565 : _742;
    assign _5557 = _330 == _2689;
    assign _5569 = _5557 ? _5568 : _5566;
    assign _5570 = _5569 == _247;
    assign _5551 = g_run + _742;
    assign _5547 = gnd == g_last;
    assign _5545 = g_run == _701;
    assign _5546 = ~ _5545;
    assign _5548 = _5546 & _5547;
    assign _5552 = _5548 ? _5551 : _742;
    assign _5543 = _330 == _2689;
    assign _5554 = _5543 ? _701 : _5552;
    assign _5555 = _5554 == _247;
    assign _5571 = _983 ? _5570 : _5555;
    assign _5572 = _960 & _5571;
    assign _5573 = ~ _5572;
    assign _5539 = g_left == _4382;
    assign _5537 = g_left == _4530;
    assign _5540 = _4359 ? _5539 : _5537;
    assign _5532 = g_cnt + _6055;
    assign _5533 = _5532 == _1150;
    assign _5530 = g_cnt == _1150;
    assign _5534 = _1152 ? _5533 : _5530;
    assign _5528 = ~ _992;
    assign _5529 = _935 & _5528;
    assign _5535 = _5529 & _5534;
    assign _5541 = _5535 & _5540;
    assign _5574 = _5541 & _5573;
    assign _5576 = _5574 ? _2604 : _5527;
    assign _5578 = _992 ? _3511 : _5576;
    assign _5524 = _1197 ? _5522 : _2604;
    assign _5518 = _780 & _778;
    assign _5520 = _5518 ? _2689 : g_mode;
    assign _5522 = _1177 ? _2689 : _5520;
    assign _5525 = _1189 ? _5524 : _5522;
    assign _4986 = _1197 ? _4985 : _4958;
    assign _4987 = _1189 ? _4986 : _4958;
    assign _240 = _4987;
    always @(posedge _428) begin
        if (_426)
            _4958 <= _2375;
        else
            _4958 <= _240;
    end
    assign _4999 = ~ _4985;
    assign _4997 = ~ f_lane1_out;
    assign _4998 = _4985 ? f_lane1_out : _4997;
    always @* begin
        case (_346)
        0:
            _5000 = _4985;
        1:
            _5000 = _4998;
        2:
            _5000 = _4999;
        default:
            _5000 = _4985;
        endcase
    end
    assign _5001 = _1197 ? _5000 : _2377;
    assign _5002 = _1189 ? _5001 : f_lane1_out;
    assign _4994 = ~ _1188;
    assign _4991 = _346 == _2689;
    assign _4988 = ~ _352;
    assign _4989 = _758 & _4988;
    assign _4992 = _4989 & _4991;
    assign _4993 = _4992 & _934;
    assign _4995 = _4993 & _4994;
    assign _5003 = _4995 ? _4958 : _5002;
    assign _5005 = _950 ? _2377 : _5003;
    assign _5007 = _1172 ? _2377 : _5005;
    assign _5009 = _753 ? _2377 : _5007;
    assign _5011 = _751 ? _2377 : _5009;
    assign _241 = _5011;
    always @(posedge _428) begin
        if (_426)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _241;
    end
    assign _948 = _771 == f_lane1_out;
    assign _949 = ~ _948;
    assign _912 = _906 == _2205;
    assign _909 = _827 == _906;
    assign _900 = _342[15:2];
    assign _901 = { _3511,
                    _900 };
    assign _897 = _342[15:1];
    assign _898 = { _2375,
                    _897 };
    assign _902 = _898 + _901;
    assign _894 = _342[15:1];
    assign _895 = { _2375,
                    _894 };
    assign _892 = _352 & _782;
    assign _903 = _892 ? _902 : _895;
    always @(posedge _428) begin
        if (_426)
            _906 <= _2205;
        else
            _906 <= _903;
    end
    assign _907 = g_ph == _906;
    assign _891 = ~ _890;
    assign _908 = _891 & _907;
    assign _883 = ~ g_hoff;
    assign _860 = _857[17:0];
    assign _854 = _794 + _796;
    always @(posedge _428) begin
        if (_426)
            _857 <= _605;
        else
            _857 <= _854;
    end
    assign _858 = _857[18:18];
    assign _859 = ~ _858;
    assign _861 = { _859,
                    _860 };
    assign _852 = _844[17:0];
    assign _850 = _844[18:18];
    assign _851 = ~ _850;
    assign _853 = { _851,
                    _852 };
    assign _862 = _853 < _861;
    assign _847 = _844[17:0];
    assign _842 = ~ _822;
    assign _841 = ~ _840;
    assign _843 = _841 & _842;
    assign _837 = { gnd,
                    g_ph };
    assign _830 = g_ph == _2205;
    assign _831 = { _830,
                    _830 };
    assign _832 = { _831,
                    _831 };
    assign _833 = { _832,
                    _832 };
    assign _834 = { _833,
                    _833 };
    assign _835 = { _834,
                    _830 };
    assign _828 = { gnd,
                    _827 };
    assign _836 = _828 | _835;
    assign _821 = ~ _820;
    assign _5514 = ~ g_hoff;
    assign _5511 = _780 & _778;
    assign _5512 = _5511 & _782;
    assign _5513 = _5512 ? _820 : g_hoff;
    assign _886 = _870 < g_ph;
    assign _887 = ~ _886;
    assign _827 = g_ph - _6055;
    assign _5497 = g_ph + _6055;
    assign _5498 = _890 ? _5497 : g_ph;
    assign _5499 = _884 ? _827 : _5498;
    assign _5501 = _785 ? _2205 : _5499;
    assign _5503 = _5501 + _6055;
    assign _5043 = _5039 == _2157;
    assign _5035 = { gnd,
                     _342 };
    always @(posedge _428) begin
        if (_426)
            _5038 <= _2157;
        else
            _5038 <= _5035;
    end
    assign _5029 = { gnd,
                     _342 };
    assign _5031 = _5029 - _4862;
    always @(posedge _428) begin
        if (_426)
            _5034 <= _2157;
        else
            _5034 <= _5031;
    end
    assign _243 = host_lane1_div_frac;
    assign _5047 = { gnd,
                     _243 };
    assign _5049 = _5048[7:0];
    assign _5050 = _5045 ? _5049 : _5020;
    assign _5051 = _5017 ? _5050 : _5020;
    assign _5053 = _753 ? _468 : _5051;
    assign _244 = _5053;
    always @(posedge _428) begin
        if (_426)
            _5020 <= _468;
        else
            _5020 <= _244;
    end
    assign _5046 = { gnd,
                     _5020 };
    assign _5048 = _5046 + _5047;
    assign _5054 = _5048[8:8];
    assign _5055 = _5045 ? _5054 : g_extra_0;
    assign _5056 = _5017 ? _5055 : g_extra_0;
    assign _5058 = _753 ? _2375 : _5056;
    assign _245 = _5058;
    always @(posedge _428) begin
        if (_426)
            g_extra_0 <= _2375;
        else
            g_extra_0 <= _245;
    end
    assign _5039 = g_extra_0 ? _5038 : _5034;
    assign _5025 = { gnd,
                     g_ph };
    assign _5040 = _5025 == _5039;
    assign _5023 = ~ _890;
    assign _5022 = ~ _884;
    assign _5024 = _5022 & _5023;
    assign _5041 = _5024 & _5040;
    assign _5044 = _785 ? _5043 : _5041;
    assign _5021 = ~ _348;
    assign _5045 = _5021 & _5044;
    assign _5505 = _5045 ? _2205 : _5503;
    assign _5016 = ~ _348;
    assign _5494 = ~ _2521;
    assign _5487 = _4759 ? _2377 : _4754;
    assign _2366 = ~ _2365;
    assign _2359 = g_bitpos == _701;
    assign _247 = host_lane1_stuff_len;
    assign _5476 = g_run + _742;
    assign _5477 = _983 ? _5476 : _701;
    assign _5472 = g_run + _742;
    assign _5468 = _983 == g_last;
    assign _5466 = g_run == _701;
    assign _5467 = ~ _5466;
    assign _5469 = _5467 & _5468;
    assign _5473 = _5469 ? _5472 : _742;
    assign _5464 = _330 == _2689;
    assign _5478 = _5464 ? _5477 : _5473;
    assign _5479 = _992 ? _5462 : _5478;
    assign _5458 = g_run + _742;
    assign _5459 = _4985 ? _5458 : _701;
    assign _5454 = g_run + _742;
    assign _5450 = _4985 == g_last;
    assign _5448 = g_run == _701;
    assign _5449 = ~ _5448;
    assign _5451 = _5449 & _5450;
    assign _5455 = _5451 ? _5454 : _742;
    assign _5446 = _330 == _2689;
    assign _5460 = _5446 ? _5459 : _5455;
    assign _5074 = _5073 ? _5071 : g_lim_0;
    assign _5075 = g_len_cap_0 ? _5074 : g_lim_0;
    assign _248 = _5075;
    always @(posedge _428) begin
        if (_426)
            g_lim_0 <= _468;
        else
            g_lim_0 <= _248;
    end
    assign _1149 = { _468,
                     g_lim_0 };
    assign _250 = host_lane1_frame_bits;
    assign _4337 = g_sr_0[14:0];
    assign _4338 = { _4337,
                     _983 };
    assign _5076 = _1137 ? _4338 : g_sr_0;
    assign _5077 = _992 ? g_sr_0 : _5076;
    assign _5078 = _935 ? _5077 : g_sr_0;
    assign _5080 = _753 ? _2205 : _5078;
    assign _251 = _5080;
    always @(posedge _428) begin
        if (_426)
            g_sr_0 <= _2205;
        else
            g_sr_0 <= _251;
    end
    assign _5066 = g_sr_0[3:0];
    assign _253 = host_lane1_len_max;
    assign _5067 = _253 < _5066;
    assign _5068 = _5067 ? _253 : _5066;
    assign _5070 = { _2375,
                     _5068,
                     _701 };
    assign _255 = host_lane1_skip;
    assign _5064 = { _3511,
                     _255 };
    assign _5071 = _5064 + _5070;
    assign _5072 = { _468,
                     _5071 };
    assign _5073 = _5072 < _250;
    assign _5101 = _5073 ? _2377 : g_len_known_0;
    assign _5087 = g_cnt[5:0];
    assign _5088 = _5087 == _314;
    assign _5083 = g_cnt[15:6];
    assign _5085 = _5083 == _2656;
    assign _5081 = ~ _316;
    assign _257 = host_lane1_len_en;
    assign _5082 = _257 & _5081;
    assign _5086 = _5082 & _5085;
    assign _5089 = _5086 & _5088;
    assign _5091 = _5089 ? _2377 : g_len_cap_0;
    assign _5092 = _1152 ? _5091 : g_len_cap_0;
    assign _5093 = _1137 ? _5092 : g_len_cap_0;
    assign _5094 = _992 ? g_len_cap_0 : _5093;
    assign _5095 = _935 ? _5094 : g_len_cap_0;
    assign _5097 = g_len_cap_0 ? _2375 : _5095;
    assign _5099 = _753 ? _2375 : _5097;
    assign _258 = _5099;
    always @(posedge _428) begin
        if (_426)
            g_len_cap_0 <= _2375;
        else
            g_len_cap_0 <= _258;
    end
    assign _5102 = g_len_cap_0 ? _5101 : g_len_known_0;
    assign _5104 = _753 ? _2375 : _5102;
    assign _259 = _5104;
    always @(posedge _428) begin
        if (_426)
            g_len_known_0 <= _2375;
        else
            g_len_known_0 <= _259;
    end
    assign _1150 = g_len_known_0 ? _1149 : _250;
    assign _5438 = g_cnt + _6055;
    assign _5439 = _1152 ? _5438 : _5436;
    assign _5440 = _1137 ? _5439 : _5436;
    assign _5413 = _992 ? _5412 : _983;
    assign _4982 = _4974[7:7];
    assign _4981 = _4974[6:6];
    assign _4980 = _4974[5:5];
    assign _4979 = _4974[4:4];
    assign _4978 = _4974[3:3];
    assign _4977 = _4974[2:2];
    assign _4976 = _4974[1:1];
    assign _4972 = _4964[7:7];
    assign _4971 = _4964[6:6];
    assign _4970 = _4964[5:5];
    assign _4969 = _4964[4:4];
    assign _4968 = _4964[3:3];
    assign _4967 = _4964[2:2];
    assign _4966 = _4964[1:1];
    assign _488 = _417[127:120];
    assign _487 = _417[119:112];
    assign _486 = _417[111:104];
    assign _485 = _417[103:96];
    assign _484 = _417[95:88];
    assign _483 = _417[87:80];
    assign _482 = _417[79:72];
    assign _481 = _417[71:64];
    assign _480 = _417[63:56];
    assign _479 = _417[55:48];
    assign _478 = _417[47:40];
    assign _477 = _417[39:32];
    assign _476 = _417[31:24];
    assign _475 = _417[23:16];
    assign _474 = _417[15:8];
    assign _473 = _417[7:0];
    assign _5118 = _5117[3:0];
    assign _260 = _5118;
    always @(posedge _428) begin
        if (_426)
            _472 <= _2627;
        else
            _472 <= _260;
    end
    always @* begin
        case (_472)
        0:
            _489 = _473;
        1:
            _489 = _474;
        2:
            _489 = _475;
        3:
            _489 = _476;
        4:
            _489 = _477;
        5:
            _489 = _478;
        6:
            _489 = _479;
        7:
            _489 = _480;
        8:
            _489 = _481;
        9:
            _489 = _482;
        10:
            _489 = _483;
        11:
            _489 = _484;
        12:
            _489 = _485;
        13:
            _489 = _486;
        14:
            _489 = _487;
        default:
            _489 = _488;
        endcase
    end
    assign _4763 = _338 & _352;
    assign _4764 = _4763 & f_pkt_wv1;
    assign _2519 = f_pkt_addr1 < _2429;
    assign _2520 = ~ _2519;
    assign _2514 = { gnd,
                     _459 };
    assign _262 = host_pkt1_start;
    assign _2513 = { gnd,
                     _262 };
    assign f_pkt_addr1 = _2513 + _2514;
    assign _2516 = f_pkt_addr1[12:12];
    assign _2517 = ~ _2516;
    assign _264 = host_pkt1_len;
    assign _5131 = 12'b000000000001;
    assign _5132 = _459 + _5131;
    assign _5129 = _459 + _5131;
    assign _5127 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5130 = _5127 ? _5129 : _459;
    assign _2508 = _2506 == _2688;
    assign f_pkt_wr1 = f_rmw_go & _2508;
    assign _5120 = f_pkt_wr1 ? _2375 : f_pkt_wv1;
    assign _5122 = f_pkt_acc1 ? _2377 : _5120;
    assign _5124 = f_spec_we ? _2375 : _5122;
    assign _265 = _5124;
    always @(posedge _428) begin
        if (_426)
            f_pkt_wv1 <= _2375;
        else
            f_pkt_wv1 <= _265;
    end
    assign _2490 = ~ f_pkt_wv1;
    assign _2510 = _2490 | f_pkt_wr1;
    assign _2485 = _338 & _352;
    assign f_pkt_push1 = _1215 & _2485;
    assign _2511 = f_pkt_push1 & _2510;
    assign f_pkt_acc1 = _2511 & _2521;
    assign _5133 = f_pkt_acc1 ? _5132 : _5130;
    assign _5135 = _5126 ? _2704 : _5133;
    assign _266 = _5135;
    always @(posedge _428) begin
        if (_426)
            _459 <= _2704;
        else
            _459 <= _266;
    end
    assign _2512 = _459 < _264;
    assign _2518 = _2512 & _2517;
    assign _2521 = _2518 & _2520;
    assign _4760 = ~ _4759;
    assign _4755 = ~ _4754;
    assign _2387 = _780 | _758;
    assign _5143 = _5126 ? _2377 : _4749;
    assign _5145 = _5141 ? _2375 : _5143;
    assign _267 = _5145;
    always @(posedge _428) begin
        if (_426)
            _4749 <= _2375;
        else
            _4749 <= _267;
    end
    assign _4745 = ~ _352;
    assign _4746 = _338 & _4745;
    assign _4750 = _4746 & _4749;
    assign _4751 = _4750 & _2387;
    assign _4756 = _4751 & _4755;
    assign _4761 = _4756 & _4760;
    assign f_pkt_tx_req1 = _4761 & _2521;
    assign _5108 = f_pkt_tx_req1 | _4764;
    assign _5169 = f_pkt_wr0 ? _2375 : f_pkt_wv0;
    assign _448 = 7'b1000000;
    assign _5149 = _448 < _269;
    assign _269 = host_spec_locs;
    assign _5147 = _269 == _2684;
    assign _5150 = _5147 | _5149;
    assign _5152 = _5150 ? _448 : _269;
    assign _5153 = f_spec_we ? _5152 : _450;
    assign _270 = _5153;
    always @(posedge _428) begin
        if (_426)
            _450 <= _448;
        else
            _450 <= _270;
    end
    assign _2429 = { _450,
                     _4530 };
    assign _2543 = f_pkt_addr0 < _2429;
    assign _2544 = ~ _2543;
    assign _2538 = { gnd,
                     _462 };
    assign _272 = host_pkt0_start;
    assign _2537 = { gnd,
                     _272 };
    assign f_pkt_addr0 = _2537 + _2538;
    assign _2540 = f_pkt_addr0[12:12];
    assign _2541 = ~ _2540;
    assign _274 = host_pkt0_len;
    assign _5159 = _462 + _5131;
    assign _5156 = _462 + _5131;
    assign _5154 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5157 = _5154 ? _5156 : _462;
    assign _5160 = f_pkt_acc0 ? _5159 : _5157;
    assign _5162 = _4944 ? _2704 : _5160;
    assign _275 = _5162;
    always @(posedge _428) begin
        if (_426)
            _462 <= _2704;
        else
            _462 <= _275;
    end
    assign _2536 = _462 < _274;
    assign _2542 = _2536 & _2541;
    assign _2545 = _2542 & _2544;
    assign _5165 = f_pkt_g1 ? _2688 : _2689;
    assign _5167 = f_pkt_g0 ? _3511 : _5165;
    assign _276 = _5167;
    always @(posedge _428) begin
        if (_426)
            _2506 <= _3511;
        else
            _2506 <= _276;
    end
    assign _2532 = _2506 == _3511;
    assign f_pkt_wr0 = f_rmw_go & _2532;
    assign _2530 = ~ f_pkt_wv0;
    assign _2534 = _2530 | f_pkt_wr0;
    assign _2525 = _411 & _409;
    assign f_pkt_push0 = _1099 & _2525;
    assign _2535 = f_pkt_push0 & _2534;
    assign f_pkt_acc0 = _2535 & _2545;
    assign _5171 = f_pkt_acc0 ? _2377 : _5169;
    assign _5173 = f_spec_we ? _2375 : _5171;
    assign _277 = _5173;
    always @(posedge _428) begin
        if (_426)
            f_pkt_wv0 <= _2375;
        else
            f_pkt_wv0 <= _277;
    end
    assign _4740 = _411 & _409;
    assign _4741 = _4740 & f_pkt_wv0;
    assign _5105 = f_pkt_tx_req0 | _4741;
    assign _5106 = ~ _5105;
    assign _5107 = _4721 & _5106;
    assign f_pkt_g1 = _5107 & _5108;
    assign _5174 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5176 = _5126 ? _2375 : _5174;
    assign _5178 = _5141 ? _2375 : _5176;
    assign _278 = _5178;
    always @(posedge _428) begin
        if (_426)
            _4759 <= _2375;
        else
            _4759 <= _278;
    end
    assign _5182 = _4759 ? _489 : _5181;
    assign _279 = _5182;
    always @(posedge _428) begin
        if (_426)
            _5181 <= _468;
        else
            _5181 <= _279;
    end
    assign _280 = _5181;
    assign _4116 = _3928 == _3503;
    assign _4117 = _3925 & _4116;
    assign _4114 = 9'b000000000;
    always @(posedge _428) begin
        if (_426)
            _4118 <= _4114;
        else
            if (_4117)
                _4118 <= _3918;
    end
    assign _4110 = _3928 == _3497;
    assign _4111 = _3925 & _4110;
    always @(posedge _428) begin
        if (_426)
            _4112 <= _4114;
        else
            if (_4111)
                _4112 <= _3918;
    end
    assign _4104 = _3928 == _3491;
    assign _4105 = _3925 & _4104;
    always @(posedge _428) begin
        if (_426)
            _4106 <= _4114;
        else
            if (_4105)
                _4106 <= _3918;
    end
    assign _4098 = _3928 == _3485;
    assign _4099 = _3925 & _4098;
    always @(posedge _428) begin
        if (_426)
            _4100 <= _4114;
        else
            if (_4099)
                _4100 <= _3918;
    end
    assign _4092 = _3928 == _3479;
    assign _4093 = _3925 & _4092;
    always @(posedge _428) begin
        if (_426)
            _4094 <= _4114;
        else
            if (_4093)
                _4094 <= _3918;
    end
    assign _4086 = _3928 == _3473;
    assign _4087 = _3925 & _4086;
    always @(posedge _428) begin
        if (_426)
            _4088 <= _4114;
        else
            if (_4087)
                _4088 <= _3918;
    end
    assign _4080 = _3928 == _3467;
    assign _4081 = _3925 & _4080;
    always @(posedge _428) begin
        if (_426)
            _4082 <= _4114;
        else
            if (_4081)
                _4082 <= _3918;
    end
    assign _4074 = _3928 == _3461;
    assign _4075 = _3925 & _4074;
    always @(posedge _428) begin
        if (_426)
            _4076 <= _4114;
        else
            if (_4075)
                _4076 <= _3918;
    end
    assign _4068 = _3928 == _3455;
    assign _4069 = _3925 & _4068;
    always @(posedge _428) begin
        if (_426)
            _4070 <= _4114;
        else
            if (_4069)
                _4070 <= _3918;
    end
    assign _4062 = _3928 == _3449;
    assign _4063 = _3925 & _4062;
    always @(posedge _428) begin
        if (_426)
            _4064 <= _4114;
        else
            if (_4063)
                _4064 <= _3918;
    end
    assign _4056 = _3928 == _3443;
    assign _4057 = _3925 & _4056;
    always @(posedge _428) begin
        if (_426)
            _4058 <= _4114;
        else
            if (_4057)
                _4058 <= _3918;
    end
    assign _4050 = _3928 == _3437;
    assign _4051 = _3925 & _4050;
    always @(posedge _428) begin
        if (_426)
            _4052 <= _4114;
        else
            if (_4051)
                _4052 <= _3918;
    end
    assign _4044 = _3928 == _3431;
    assign _4045 = _3925 & _4044;
    always @(posedge _428) begin
        if (_426)
            _4046 <= _4114;
        else
            if (_4045)
                _4046 <= _3918;
    end
    assign _4038 = _3928 == _3425;
    assign _4039 = _3925 & _4038;
    always @(posedge _428) begin
        if (_426)
            _4040 <= _4114;
        else
            if (_4039)
                _4040 <= _3918;
    end
    assign _4032 = _3928 == _3419;
    assign _4033 = _3925 & _4032;
    always @(posedge _428) begin
        if (_426)
            _4034 <= _4114;
        else
            if (_4033)
                _4034 <= _3918;
    end
    assign _4026 = _3928 == _3413;
    assign _4027 = _3925 & _4026;
    always @(posedge _428) begin
        if (_426)
            _4028 <= _4114;
        else
            if (_4027)
                _4028 <= _3918;
    end
    assign _4020 = _3928 == _3407;
    assign _4021 = _3925 & _4020;
    always @(posedge _428) begin
        if (_426)
            _4022 <= _4114;
        else
            if (_4021)
                _4022 <= _3918;
    end
    assign _4014 = _3928 == _3401;
    assign _4015 = _3925 & _4014;
    always @(posedge _428) begin
        if (_426)
            _4016 <= _4114;
        else
            if (_4015)
                _4016 <= _3918;
    end
    assign _4008 = _3928 == _3395;
    assign _4009 = _3925 & _4008;
    always @(posedge _428) begin
        if (_426)
            _4010 <= _4114;
        else
            if (_4009)
                _4010 <= _3918;
    end
    assign _4002 = _3928 == _3389;
    assign _4003 = _3925 & _4002;
    always @(posedge _428) begin
        if (_426)
            _4004 <= _4114;
        else
            if (_4003)
                _4004 <= _3918;
    end
    assign _3996 = _3928 == _3383;
    assign _3997 = _3925 & _3996;
    always @(posedge _428) begin
        if (_426)
            _3998 <= _4114;
        else
            if (_3997)
                _3998 <= _3918;
    end
    assign _3990 = _3928 == _3377;
    assign _3991 = _3925 & _3990;
    always @(posedge _428) begin
        if (_426)
            _3992 <= _4114;
        else
            if (_3991)
                _3992 <= _3918;
    end
    assign _3984 = _3928 == _3371;
    assign _3985 = _3925 & _3984;
    always @(posedge _428) begin
        if (_426)
            _3986 <= _4114;
        else
            if (_3985)
                _3986 <= _3918;
    end
    assign _3978 = _3928 == _3365;
    assign _3979 = _3925 & _3978;
    always @(posedge _428) begin
        if (_426)
            _3980 <= _4114;
        else
            if (_3979)
                _3980 <= _3918;
    end
    assign _3972 = _3928 == _3359;
    assign _3973 = _3925 & _3972;
    always @(posedge _428) begin
        if (_426)
            _3974 <= _4114;
        else
            if (_3973)
                _3974 <= _3918;
    end
    assign _3966 = _3928 == _3353;
    assign _3967 = _3925 & _3966;
    always @(posedge _428) begin
        if (_426)
            _3968 <= _4114;
        else
            if (_3967)
                _3968 <= _3918;
    end
    assign _3960 = _3928 == _3347;
    assign _3961 = _3925 & _3960;
    always @(posedge _428) begin
        if (_426)
            _3962 <= _4114;
        else
            if (_3961)
                _3962 <= _3918;
    end
    assign _3954 = _3928 == _3341;
    assign _3955 = _3925 & _3954;
    always @(posedge _428) begin
        if (_426)
            _3956 <= _4114;
        else
            if (_3955)
                _3956 <= _3918;
    end
    assign _3948 = _3928 == _3335;
    assign _3949 = _3925 & _3948;
    always @(posedge _428) begin
        if (_426)
            _3950 <= _4114;
        else
            if (_3949)
                _3950 <= _3918;
    end
    assign _3942 = _3928 == _3329;
    assign _3943 = _3925 & _3942;
    always @(posedge _428) begin
        if (_426)
            _3944 <= _4114;
        else
            if (_3943)
                _3944 <= _3918;
    end
    assign _3936 = _3928 == _2617;
    assign _3937 = _3925 & _3936;
    always @(posedge _428) begin
        if (_426)
            _3938 <= _4114;
        else
            if (_3937)
                _3938 <= _3918;
    end
    assign _5184 = _3928 + _2617;
    assign _5185 = _3925 ? _5184 : _3928;
    assign _281 = _5185;
    always @(posedge _428) begin
        if (_426)
            _3928 <= _2615;
        else
            _3928 <= _281;
    end
    assign _3930 = _3928 == _2615;
    assign _3931 = _3925 & _3930;
    assign _5192 = _1136 & _1218;
    assign _5193 = _5192 ? g_byte : _5190;
    assign _5191 = _5187 ? g_byte : _5190;
    assign _5194 = _1222 ? _5193 : _5191;
    assign _282 = _5194;
    always @(posedge _428) begin
        if (_426)
            _5190 <= _468;
        else
            _5190 <= _282;
    end
    assign _5310 = _1136 ? _5190 : g_byte;
    assign _5202 = _5201 ? f_eng_d : _5199;
    assign _5200 = _5196 ? f_eng_d : _5199;
    assign _5203 = _2267 ? _5202 : _5200;
    assign _5204 = _294 ? _5199 : _5203;
    assign _283 = _5204;
    always @(posedge _428) begin
        if (_426)
            _5199 <= _468;
        else
            _5199 <= _283;
    end
    assign _3904 = f_rx_sr[0:0];
    assign _3906 = { _3904,
                     _2684 };
    assign _3902 = f_rx_sr[7:7];
    assign _3903 = { _2684,
                     _3902 };
    assign _3907 = f_rx_msb ? _3906 : _3903;
    assign _3897 = f_rx_sr[1:0];
    assign _3899 = { _3897,
                     _4530 };
    assign _3895 = f_rx_sr[7:6];
    assign _3896 = { _4530,
                     _3895 };
    assign _3900 = f_rx_msb ? _3899 : _3896;
    assign _3890 = f_rx_sr[2:0];
    assign _3892 = { _3890,
                     _2615 };
    assign _3888 = f_rx_sr[7:5];
    assign _3889 = { _2615,
                     _3888 };
    assign _3893 = f_rx_msb ? _3892 : _3889;
    assign _3883 = f_rx_sr[3:0];
    assign _3885 = { _3883,
                     _2627 };
    assign _3881 = f_rx_sr[7:4];
    assign _3882 = { _2627,
                     _3881 };
    assign _3886 = f_rx_msb ? _3885 : _3882;
    assign _3876 = f_rx_sr[4:0];
    assign _3878 = { _3876,
                     _701 };
    assign _3874 = f_rx_sr[7:3];
    assign _3875 = { _701,
                     _3874 };
    assign _3879 = f_rx_msb ? _3878 : _3875;
    assign _3869 = f_rx_sr[5:0];
    assign _3871 = { _3869,
                     _3511 };
    assign _3867 = f_rx_sr[7:2];
    assign _3868 = { _3511,
                     _3867 };
    assign _3872 = f_rx_msb ? _3871 : _3868;
    assign _3862 = f_rx_sr[6:0];
    assign _3864 = { _3862,
                     _2375 };
    assign _3860 = f_rx_sr[7:1];
    assign _3861 = { _2375,
                     _3860 };
    assign _3865 = f_rx_msb ? _3864 : _3861;
    assign _5208 = f_a_rx_op == _2689;
    assign _5210 = _5208 ? _2377 : f_rx_msb;
    assign _5206 = f_a_rx_op == _2688;
    assign _5212 = _5206 ? _2375 : _5210;
    assign _5213 = f_act_en ? _5212 : f_rx_msb;
    assign _284 = _5213;
    always @(posedge _428) begin
        if (_426)
            f_rx_msb <= _2375;
        else
            f_rx_msb <= _284;
    end
    assign _3858 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _3853 = f_rx_n[2:0];
    assign _3854 = _701 - _3853;
    always @* begin
        case (_3854)
        0:
            _3908 = _3858;
        1:
            _3908 = _3865;
        2:
            _3908 = _3872;
        3:
            _3908 = _3879;
        4:
            _3908 = _3886;
        5:
            _3908 = _3893;
        6:
            _3908 = _3900;
        default:
            _3908 = _3907;
        endcase
    end
    assign _5272 = _5254[3:0];
    assign _5271 = f_rx_sr[3:0];
    assign _5273 = { _5271,
                     _5272 };
    assign _5269 = _5254[1:0];
    assign _5268 = f_rx_sr[5:0];
    assign _5270 = { _5268,
                     _5269 };
    assign _5266 = _5254[0:0];
    assign _5265 = f_rx_sr[6:0];
    assign _5267 = { _5265,
                     _5266 };
    always @* begin
        case (_5233)
        0:
            _5274 = _5267;
        1:
            _5274 = _5270;
        2:
            _5274 = _5273;
        default:
            _5274 = _5254;
        endcase
    end
    assign _5262 = f_rx_sr[7:4];
    assign _5261 = _5254[3:0];
    assign _5263 = { _5261,
                     _5262 };
    assign _5259 = f_rx_sr[7:2];
    assign _5258 = _5254[1:0];
    assign _5260 = { _5258,
                     _5259 };
    assign _5256 = f_rx_sr[7:1];
    always @* begin
        case (_5233)
        0:
            _5253 = _1129;
        1:
            _5253 = _3572;
        2:
            _5253 = _3573;
        default:
            _5253 = _1125;
        endcase
    end
    assign _5246 = _5244[7:4];
    assign _5247 = { _2627,
                     _5246 };
    assign _5242 = _5240[7:2];
    assign _5243 = { _3511,
                     _5242 };
    assign _5238 = f_pins_s[7:1];
    assign _5239 = { _2375,
                     _5238 };
    assign _5236 = _5227[0:0];
    assign _5240 = _5236 ? _5239 : f_pins_s;
    assign _5235 = _5227[1:1];
    assign _5244 = _5235 ? _5243 : _5240;
    assign _5234 = _5227[2:2];
    assign _5248 = _5234 ? _5247 : _5244;
    assign _5254 = _5248 & _5253;
    assign _5255 = _5254[0:0];
    assign _5257 = { _5255,
                     _5256 };
    always @* begin
        case (_5233)
        0:
            _5264 = _5257;
        1:
            _5264 = _5260;
        2:
            _5264 = _5263;
        default:
            _5264 = _5254;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5275 = f_rx_sr;
        1:
            _5275 = _5264;
        2:
            _5275 = _5274;
        default:
            _5275 = f_rx_sr;
        endcase
    end
    assign _5276 = f_act_en ? _5275 : f_rx_sr;
    assign _285 = _5276;
    always @(posedge _428) begin
        if (_426)
            f_rx_sr <= _468;
        else
            f_rx_sr <= _285;
    end
    assign _3909 = f_partial ? _3908 : f_rx_sr;
    always @(posedge _428) begin
        if (_426)
            f_eng_d <= _468;
        else
            f_eng_d <= _3909;
    end
    assign _5201 = f_eng_wait & f_eng_push;
    assign _5305 = _5201 ? f_eng_wait : _2375;
    assign _5195 = ~ f_eng_wait;
    assign _5196 = _5195 & f_eng_push;
    assign _5303 = _5196 ? _2377 : f_eng_wait;
    assign _5292 = _5290[3:0];
    assign _5231 = _287[4:3];
    assign _287 = host_rx_group;
    assign _5228 = _287[2:0];
    assign _5227 = _5222[2:0];
    assign _5229 = _5227 == _5228;
    assign _5232 = _5229 ? _5231 : _3511;
    assign _5221 = _289[39:35];
    assign _5220 = _289[34:30];
    assign _5219 = _289[29:25];
    assign _5218 = _289[24:20];
    assign _5217 = _289[19:15];
    assign _5216 = _289[14:10];
    assign _5215 = _289[9:5];
    assign _289 = host_rx_map;
    assign _5214 = _289[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5222 = _5214;
        1:
            _5222 = _5215;
        2:
            _5222 = _5216;
        3:
            _5222 = _5217;
        4:
            _5222 = _5218;
        5:
            _5222 = _5219;
        6:
            _5222 = _5220;
        default:
            _5222 = _5221;
        endcase
    end
    assign _5223 = _5222[4:3];
    assign _5225 = _5223 == _3511;
    assign _5226 = ~ _5225;
    assign _5233 = _5226 ? _5223 : _5232;
    always @* begin
        case (_5233)
        0:
            _5289 = _2617;
        1:
            _5289 = _3329;
        2:
            _5289 = _3341;
        default:
            _5289 = _3365;
        endcase
    end
    assign _5284 = { gnd,
                     f_rx_n };
    assign _5290 = _5284 + _5289;
    assign _5291 = _3365 < _5290;
    assign _5294 = _5291 ? _2284 : _5292;
    assign _5280 = f_a_rx_op == _2604;
    assign _5282 = _5280 ? _2627 : f_rx_n;
    assign _5278 = f_a_rx_op == _2689;
    assign _5295 = _5278 ? _5294 : _5282;
    assign _5277 = f_a_rx_op == _2688;
    assign _5296 = _5277 ? _5294 : _5295;
    assign _5297 = f_act_en ? _5296 : f_rx_n;
    assign _290 = _5297;
    always @(posedge _428) begin
        if (_426)
            f_rx_n <= _2627;
        else
            f_rx_n <= _290;
    end
    assign _2254 = f_rx_n == _2627;
    assign _2255 = ~ _2254;
    assign _2245 = _1732[102:100];
    assign _2244 = _1726[102:100];
    assign _2243 = _1720[102:100];
    assign _2242 = _1281[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2242;
        1:
            f_w_rx_pin = _2243;
        2:
            f_w_rx_pin = _2244;
        default:
            f_w_rx_pin = _2245;
        endcase
    end
    assign _2247 = f_w_rx_pin[0:0];
    assign _2241 = ~ f_entry_now;
    assign f_partial = _2241 & _2247;
    assign _2249 = ~ f_partial;
    assign _2256 = _2249 | _2255;
    assign _2234 = _1732[97:96];
    assign _2233 = _1726[97:96];
    assign _2232 = _1720[97:96];
    assign _2231 = _1281[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2231;
        1:
            f_w_rx_op = _2232;
        2:
            f_w_rx_op = _2233;
        default:
            f_w_rx_op = _2234;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3511 : f_w_rx_op;
    assign _2239 = f_a_rx_op == _2604;
    assign _2240 = f_act_en & _2239;
    assign _2257 = _2240 & _2256;
    always @(posedge _428) begin
        if (_426)
            f_eng_push <= _2375;
        else
            f_eng_push <= _2257;
    end
    assign _2266 = f_eng_wait | f_eng_push;
    assign _2263 = _1136 | _1218;
    assign _2264 = ~ _2263;
    assign _2262 = ~ _1102;
    assign _2265 = _2262 & _2264;
    assign _2267 = _2265 & _2266;
    assign _5306 = _2267 ? _5305 : _5303;
    assign _292 = host_rx_commit;
    always @(posedge _428) begin
        if (_426)
            _5300 <= _2375;
        else
            _5300 <= f_viol_now;
    end
    assign _293 = _5300;
    assign _5301 = _293 & _292;
    assign _294 = _5301;
    assign _5308 = _294 ? _2375 : _5306;
    assign _295 = _5308;
    always @(posedge _428) begin
        if (_426)
            f_eng_wait <= _2375;
        else
            f_eng_wait <= _295;
    end
    assign _5309 = f_eng_wait ? _5199 : f_eng_d;
    assign _5311 = _1222 ? _5310 : _5309;
    assign _5312 = _1102 ? g_byte_0 : _5311;
    assign _296 = _5312;
    assign _297 = _296;
    assign _3917 = { gnd,
                     _297 };
    assign _299 = host_tx_data;
    assign _301 = host_tx_mark;
    assign _3916 = { _301,
                     _299 };
    assign _3918 = _357 ? _3917 : _3916;
    always @(posedge _428) begin
        if (_426)
            _3932 <= _4114;
        else
            if (_3931)
                _3932 <= _3918;
    end
    assign _5318 = _3915 + _2617;
    assign _5315 = ~ f_tx_empty;
    assign _2368 = ~ _352;
    assign _2369 = _338 & _2368;
    assign _2370 = ~ _2369;
    assign _2371 = _2367 & _2370;
    assign _2352 = ~ _409;
    assign _2353 = _411 & _2352;
    assign _2354 = ~ _2353;
    assign _2355 = _2351 & _2354;
    assign _2372 = _2355 | _2371;
    assign _2337 = f_a_tx_op == _2689;
    assign _2332 = _1360[28:27];
    assign _2330 = _1732[95:94];
    assign _2329 = _1726[95:94];
    assign _2328 = _1720[95:94];
    assign _2327 = _1281[95:94];
    always @* begin
        case (f_winner)
        0:
            _2331 = _2327;
        1:
            _2331 = _2328;
        2:
            _2331 = _2329;
        default:
            _2331 = _2330;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2332 : _2331;
    assign _2335 = f_a_tx_op == _2688;
    assign _2338 = _2335 | _2337;
    assign _5313 = f_act_en & _2338;
    assign _5314 = _5313 | _2372;
    assign _302 = _5314;
    assign _5316 = _302 & _5315;
    assign _5319 = _5316 ? _5318 : _3915;
    assign _303 = _5319;
    always @(posedge _428) begin
        if (_426)
            _3915 <= _2615;
        else
            _3915 <= _303;
    end
    always @* begin
        case (_3915)
        0:
            _4119 = _3932;
        1:
            _4119 = _3938;
        2:
            _4119 = _3944;
        3:
            _4119 = _3950;
        4:
            _4119 = _3956;
        5:
            _4119 = _3962;
        6:
            _4119 = _3968;
        7:
            _4119 = _3974;
        8:
            _4119 = _3980;
        9:
            _4119 = _3986;
        10:
            _4119 = _3992;
        11:
            _4119 = _3998;
        12:
            _4119 = _4004;
        13:
            _4119 = _4010;
        14:
            _4119 = _4016;
        15:
            _4119 = _4022;
        16:
            _4119 = _4028;
        17:
            _4119 = _4034;
        18:
            _4119 = _4040;
        19:
            _4119 = _4046;
        20:
            _4119 = _4052;
        21:
            _4119 = _4058;
        22:
            _4119 = _4064;
        23:
            _4119 = _4070;
        24:
            _4119 = _4076;
        25:
            _4119 = _4082;
        26:
            _4119 = _4088;
        27:
            _4119 = _4094;
        28:
            _4119 = _4100;
        29:
            _4119 = _4106;
        30:
            _4119 = _4112;
        default:
            _4119 = _4118;
        endcase
    end
    assign _4120 = _4119[7:0];
    assign _4959 = ~ _352;
    assign _4960 = _338 & _4959;
    assign _4961 = _4960 ? _280 : _4120;
    assign _304 = _4754;
    assign _2364 = ~ _304;
    assign _2362 = ~ _352;
    assign _2363 = _338 & _2362;
    assign _2365 = _2363 ? _2364 : f_tx_empty;
    assign _4963 = _2365 ? _1125 : _4961;
    assign _5326 = g_byte[7:1];
    assign _5327 = { _983,
                     _5326 };
    assign _5324 = g_byte[6:0];
    assign _5325 = { _5324,
                     _983 };
    assign _5328 = _307 ? _5327 : _5325;
    assign _5329 = _1161 ? _5328 : _5323;
    assign _5330 = _1152 ? _5329 : _5323;
    assign _5331 = _1137 ? _5330 : _5323;
    assign _5332 = _992 ? _5323 : _5331;
    assign _5320 = g_data_left ? _4964 : g_byte;
    assign _5321 = _965 ? g_byte : _5320;
    assign _5322 = _1197 ? _5321 : g_byte;
    assign _5323 = _1189 ? _5322 : g_byte;
    assign _5333 = _935 ? _5332 : _5323;
    assign _305 = _5333;
    always @(posedge _428) begin
        if (_426)
            g_byte <= _468;
        else
            g_byte <= _305;
    end
    assign _4964 = _2360 ? _4963 : g_byte;
    assign _4965 = _4964[0:0];
    assign _4973 = { _4965,
                     _4966,
                     _4967,
                     _4968,
                     _4969,
                     _4970,
                     _4971,
                     _4972 };
    assign _307 = host_lane1_lsb_first;
    assign _4974 = _307 ? _4964 : _4973;
    assign _4975 = _4974[0:0];
    assign _5341 = g_bitpos + _742;
    assign _5342 = _1161 ? _5341 : _5339;
    assign _5343 = _1152 ? _5342 : _5339;
    assign _5344 = _1137 ? _5343 : _5339;
    assign _5345 = _992 ? _5339 : _5344;
    assign _5335 = g_bitpos + _742;
    assign _5336 = g_data_left ? _5335 : g_bitpos;
    assign _5337 = _965 ? g_bitpos : _5336;
    assign _5338 = _1197 ? _5337 : g_bitpos;
    assign _5339 = _1189 ? _5338 : g_bitpos;
    assign _5346 = _935 ? _5345 : _5339;
    assign _5348 = _753 ? _701 : _5346;
    assign _308 = _5348;
    always @(posedge _428) begin
        if (_426)
            g_bitpos <= _701;
        else
            g_bitpos <= _308;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4983 = _4975;
        1:
            _4983 = _4976;
        2:
            _4983 = _4977;
        3:
            _4983 = _4978;
        4:
            _4983 = _4979;
        5:
            _4983 = _4980;
        6:
            _4983 = _4981;
        default:
            _4983 = _4982;
        endcase
    end
    assign _310 = host_lane1_crc_inv;
    assign _312 = host_lane1_init;
    assign _5401 = g_crc[30:0];
    assign _5403 = { _5401,
                     _2375 };
    assign _5394 = g_crc[31:31];
    assign _5395 = _983 ^ _5394;
    assign _5397 = _5395 ? _321 : _2732;
    assign _5391 = g_crc[30:0];
    assign _5393 = { _5391,
                     _2375 };
    assign _5398 = _5393 ^ _5397;
    assign _314 = host_lane1_len_pos;
    assign _5387 = g_cnt[5:0];
    assign _5388 = _5387 < _314;
    assign _5389 = ~ _5388;
    assign _5382 = g_cnt[15:6];
    assign _5384 = _5382 == _2656;
    assign _5385 = ~ _5384;
    assign _316 = host_lane1_crc_resid;
    assign _5381 = ~ _316;
    assign _5386 = _5381 | _5385;
    assign _5390 = _5386 | _5389;
    assign _5399 = _5390 ? _5398 : _5380;
    assign _5400 = _1152 ? _5399 : _5380;
    assign _318 = host_lane1_crc_width;
    assign _5358 = g_left - _4382;
    assign _5359 = _4359 ? _5358 : _5356;
    assign _5360 = _1137 ? _5359 : _5356;
    assign _5361 = _992 ? _5356 : _5360;
    assign _5352 = g_left - _4382;
    assign _5353 = g_data_left ? g_left : _5352;
    assign _5354 = _965 ? g_left : _5353;
    assign _5355 = _1197 ? _5354 : g_left;
    assign _5356 = _1189 ? _5355 : g_left;
    assign _5362 = _935 ? _5361 : _5356;
    assign _5363 = _5350 ? _318 : _5362;
    assign _5365 = _753 ? _4530 : _5363;
    assign _319 = _5365;
    always @(posedge _428) begin
        if (_426)
            g_left <= _4530;
        else
            g_left <= _319;
    end
    assign _1195 = g_left == _4530;
    assign _1196 = ~ _1195;
    assign _4357 = ~ g_data_left;
    assign _4356 = _935 & _1137;
    assign _4358 = _4356 & _4357;
    assign _4359 = _4358 & _1196;
    assign _5404 = _4359 ? _5403 : _5400;
    assign _1137 = ~ _965;
    assign _5405 = _1137 ? _5404 : _5380;
    assign _5406 = _992 ? _5380 : _5405;
    assign _321 = host_lane1_poly;
    assign _5372 = g_crc[31:31];
    assign _5373 = _4985 ^ _5372;
    assign _5375 = _5373 ? _321 : _2732;
    assign _5369 = g_crc[30:0];
    assign _5371 = { _5369,
                     _2375 };
    assign _5376 = _5371 ^ _5375;
    assign _5366 = g_crc[30:0];
    assign _5368 = { _5366,
                     _2375 };
    assign _5377 = g_data_left ? _5376 : _5368;
    assign _5378 = _965 ? g_crc : _5377;
    assign _5379 = _1197 ? _5378 : g_crc;
    assign _5380 = _1189 ? _5379 : g_crc;
    assign _5407 = _935 ? _5406 : _5380;
    assign _5408 = _753 ? _312 : _5407;
    assign _5410 = _751 ? _2732 : _5408;
    assign _322 = _5410;
    always @(posedge _428) begin
        if (_426)
            g_crc <= _2732;
        else
            g_crc <= _322;
    end
    assign _4363 = g_crc[31:31];
    assign _4364 = _4363 ^ _310;
    assign _4984 = g_data_left ? _4983 : _4364;
    assign _4985 = _965 ? _989 : _4984;
    assign _5411 = _1197 ? _4985 : g_last;
    assign _5412 = _1189 ? _5411 : g_last;
    assign _5414 = _935 ? _5413 : _5412;
    assign _5416 = _753 ? _2377 : _5414;
    assign _323 = _5416;
    always @(posedge _428) begin
        if (_426)
            g_last <= vdd;
        else
            g_last <= _323;
    end
    assign _988 = ~ g_last;
    assign _985 = _330 == _2688;
    assign _989 = _985 ? _988 : gnd;
    assign _5418 = _346 == _2688;
    assign _5419 = _5418 ? _771 : g_prev;
    assign _5420 = _935 ? _5419 : g_prev;
    assign _5422 = _753 ? _2377 : _5420;
    assign _324 = _5422;
    always @(posedge _428) begin
        if (_426)
            g_prev <= vdd;
        else
            g_prev <= _324;
    end
    assign _982 = _771 == g_prev;
    assign _5423 = _864 ? _771 : _978;
    assign _5424 = _935 ? _978 : _5423;
    assign _325 = _5424;
    always @(posedge _428) begin
        if (_426)
            _978 <= _2375;
        else
            _978 <= _325;
    end
    assign _974 = ~ _864;
    assign _5426 = _864 ? _2377 : _972;
    assign _5428 = _935 ? _2375 : _5426;
    assign _5430 = _753 ? _2375 : _5428;
    assign _326 = _5430;
    always @(posedge _428) begin
        if (_426)
            _972 <= _2375;
        else
            _972 <= _326;
    end
    assign _968 = ~ _348;
    assign _969 = _782 & _968;
    assign _973 = _969 & _972;
    assign _975 = _973 & _974;
    assign _979 = _975 ? _978 : _771;
    assign _967 = _346 == _2688;
    assign _983 = _967 ? _982 : _979;
    assign _990 = _983 == _989;
    assign _991 = ~ _990;
    assign _992 = _965 & _991;
    assign _5441 = _992 ? _5436 : _5440;
    assign _5432 = g_cnt + _6055;
    assign _5433 = g_data_left ? _5432 : g_cnt;
    assign _5434 = _965 ? g_cnt : _5433;
    assign _5435 = _1197 ? _5434 : g_cnt;
    assign _5436 = _1189 ? _5435 : g_cnt;
    assign _5442 = _935 ? _5441 : _5436;
    assign _5444 = _753 ? _2205 : _5442;
    assign _327 = _5444;
    always @(posedge _428) begin
        if (_426)
            g_cnt <= _2205;
        else
            g_cnt <= _327;
    end
    assign g_data_left = g_cnt < _1150;
    assign _1190 = _965 | g_data_left;
    assign _1197 = _1190 | _1196;
    assign _5461 = _1197 ? _5460 : g_run;
    assign _5462 = _1189 ? _5461 : g_run;
    assign _5480 = _935 ? _5479 : _5462;
    assign _5482 = _753 ? _701 : _5480;
    assign _328 = _5482;
    always @(posedge _428) begin
        if (_426)
            g_run <= _701;
        else
            g_run <= _328;
    end
    assign _964 = g_run == _247;
    assign _330 = host_lane1_stuff;
    assign _959 = _330 == _3511;
    assign _960 = ~ _959;
    assign _965 = _960 & _964;
    assign _2356 = ~ _965;
    assign _2357 = _2356 & g_data_left;
    assign _2360 = _2357 & _2359;
    assign _931 = ~ _925;
    assign _932 = _928 & _931;
    always @(posedge _428) begin
        if (_426)
            _928 <= _2375;
        else
            _928 <= _925;
    end
    assign _929 = ~ _928;
    assign _921 = _504[7:7];
    assign _920 = _504[6:6];
    assign _919 = _504[5:5];
    assign _918 = _504[4:4];
    assign _917 = _504[3:3];
    assign _916 = _504[2:2];
    assign _915 = _504[1:1];
    assign _914 = _504[0:0];
    assign _332 = host_lane1_clk_pin;
    always @* begin
        case (_332)
        0:
            _922 = _914;
        1:
            _922 = _915;
        2:
            _922 = _916;
        3:
            _922 = _917;
        4:
            _922 = _918;
        5:
            _922 = _919;
        6:
            _922 = _920;
        default:
            _922 = _921;
        endcase
    end
    always @(posedge _428) begin
        if (_426)
            _925 <= _2375;
        else
            _925 <= _922;
    end
    assign _930 = _925 & _929;
    assign _334 = host_lane1_clk_edge;
    assign _933 = _334 ? _932 : _930;
    assign _1185 = g_ph == _2205;
    assign _889 = _864 & _888;
    assign _890 = _889 & g_hoff;
    assign _1182 = ~ _890;
    assign _1181 = ~ _884;
    assign _1183 = _1181 & _1182;
    assign _1186 = _1183 & _1185;
    assign _1187 = _785 ? vdd : _1186;
    assign _1188 = _348 ? _933 : _1187;
    assign _1179 = ~ _352;
    assign _1178 = _758 | _1177;
    assign _1180 = _1178 & _1179;
    assign _1189 = _1180 & _1188;
    assign _2361 = _1189 & _2360;
    assign _2367 = _2361 & _2366;
    assign _5483 = ~ _352;
    assign _5484 = _338 & _5483;
    assign _5485 = _5484 & _2367;
    assign _5489 = _5485 ? _2375 : _5487;
    assign _5126 = _406 == _2439;
    assign _5491 = _5126 ? _2375 : _5489;
    assign _5139 = _406 == _704;
    assign _5137 = _406 == _2438;
    assign _5140 = _5137 | _5139;
    assign _5141 = _5140 | _435;
    assign _5493 = _5141 ? _2375 : _5491;
    assign _335 = _5493;
    always @(posedge _428) begin
        if (_426)
            _4754 <= _2375;
        else
            _4754 <= _335;
    end
    assign _5495 = _4754 | _5494;
    assign _336 = _5495;
    assign _1174 = ~ _352;
    assign _338 = host_pkt1_en;
    assign _1175 = _338 & _1174;
    assign _1176 = _780 & _1175;
    assign _1177 = _1176 & _336;
    assign _5013 = _780 & _778;
    assign _5012 = _758 | _788;
    assign _5014 = _5012 | _5013;
    assign _5015 = _5014 | _1177;
    assign _5017 = _5015 & _5016;
    assign _5506 = _5017 ? _5505 : g_ph;
    assign _5508 = _753 ? _2205 : _5506;
    assign _339 = _5508;
    always @(posedge _428) begin
        if (_426)
            g_ph <= _2205;
        else
            g_ph <= _339;
    end
    assign _885 = g_ph < _870;
    assign _815 = _555[7:7];
    assign _814 = _555[6:6];
    assign _813 = _555[5:5];
    assign _812 = _555[4:4];
    assign _811 = _555[3:3];
    assign _810 = _555[2:2];
    assign _809 = _555[1:1];
    assign _808 = _555[0:0];
    always @* begin
        case (_344)
        0:
            _816 = _808;
        1:
            _816 = _809;
        2:
            _816 = _810;
        3:
            _816 = _811;
        4:
            _816 = _812;
        5:
            _816 = _813;
        6:
            _816 = _814;
        default:
            _816 = _815;
        endcase
    end
    always @(posedge _428) begin
        if (_426)
            _819 <= _2375;
        else
            _819 <= _816;
    end
    assign _820 = _819 == _771;
    assign _839 = ~ g_hoff;
    assign _840 = _839 & _820;
    assign _888 = _840 ? _887 : _885;
    assign _879 = _844[17:0];
    assign _877 = _844[18:18];
    assign _878 = ~ _877;
    assign _880 = { _878,
                    _879 };
    assign _875 = _872[17:0];
    assign _866 = _342[15:1];
    assign _867 = { _2375,
                    _866 };
    always @(posedge _428) begin
        if (_426)
            _870 <= _2205;
        else
            _870 <= _867;
    end
    assign _872 = { gnd,
                    _870,
                    _2688 };
    assign _873 = _872[18:18];
    assign _874 = ~ _873;
    assign _876 = { _874,
                    _875 };
    assign _881 = _876 < _880;
    assign _5509 = _881 | _888;
    assign _5510 = _864 & _5509;
    assign _5515 = _5510 ? _5514 : _5513;
    assign _5517 = _753 ? _2375 : _5515;
    assign _340 = _5517;
    always @(posedge _428) begin
        if (_426)
            g_hoff <= _2375;
        else
            g_hoff <= _340;
    end
    assign _822 = g_hoff & _821;
    assign _838 = _822 ? _837 : _836;
    assign _844 = { _838,
                    _843,
                    vdd };
    assign _845 = _844[18:18];
    assign _846 = ~ _845;
    assign _848 = { _846,
                    _847 };
    assign _803 = _800[17:0];
    assign _796 = { _701,
                    _342 };
    assign _342 = host_lane1_div_int;
    assign _792 = _342[15:1];
    assign _794 = { _3511,
                    _792,
                    _3511 };
    assign _797 = _794 - _796;
    always @(posedge _428) begin
        if (_426)
            _800 <= _605;
        else
            _800 <= _797;
    end
    assign _801 = _800[18:18];
    assign _802 = ~ _801;
    assign _804 = { _802,
                    _803 };
    assign _849 = _804 < _848;
    assign _863 = _849 & _862;
    assign _788 = g_mode == _2604;
    assign _789 = _758 | _788;
    assign _786 = _778 & _782;
    assign _790 = _786 & _789;
    assign _864 = _790 & _863;
    assign _882 = _864 & _881;
    assign _884 = _882 & _883;
    assign _910 = _884 ? _909 : _908;
    assign _782 = _346 == _2689;
    assign _783 = ~ _782;
    assign _780 = g_mode == _2688;
    assign _784 = _780 | _783;
    assign _777 = ~ _348;
    always @(posedge _428) begin
        if (_426)
            _774 <= _2375;
        else
            _774 <= _771;
    end
    assign _767 = _504[7:7];
    assign _766 = _504[6:6];
    assign _765 = _504[5:5];
    assign _764 = _504[4:4];
    assign _763 = _504[3:3];
    assign _762 = _504[2:2];
    assign _761 = _504[1:1];
    assign _760 = _504[0:0];
    assign _344 = host_lane1_data_pin;
    always @* begin
        case (_344)
        0:
            _768 = _760;
        1:
            _768 = _761;
        2:
            _768 = _762;
        3:
            _768 = _763;
        4:
            _768 = _764;
        5:
            _768 = _765;
        6:
            _768 = _766;
        default:
            _768 = _767;
        endcase
    end
    always @(posedge _428) begin
        if (_426)
            _771 <= _2375;
        else
            _771 <= _768;
    end
    assign _775 = _771 ^ _774;
    assign _776 = _352 & _775;
    assign _778 = _776 & _777;
    assign _785 = _778 & _784;
    assign _913 = _785 ? _912 : _910;
    assign _934 = _348 ? _933 : _913;
    assign _346 = host_lane1_code;
    assign _942 = _346 == _2689;
    assign _943 = ~ _942;
    assign _348 = host_lane1_clk_pin_en;
    assign _939 = ~ _348;
    assign _350 = host_lane1_readback;
    assign _352 = host_lane1_dir;
    assign _936 = ~ _352;
    assign _937 = _758 & _936;
    assign _938 = _937 & _350;
    assign _940 = _938 & _939;
    assign _944 = _940 & _943;
    assign _945 = _944 & _934;
    assign _950 = _945 & _949;
    assign _5527 = _950 ? _3511 : _5525;
    assign _5579 = _935 ? _5578 : _5527;
    assign _1172 = _406 == _2438;
    assign _5581 = _1172 ? _3511 : _5579;
    assign _5350 = _406 == _2437;
    assign _5588 = _5350 ? _5587 : _5581;
    assign _753 = _406 == _2439;
    assign _5595 = _753 ? _5594 : _5588;
    assign _750 = _406 == _704;
    assign _751 = _750 | _435;
    assign _5597 = _751 ? _3511 : _5595;
    assign _353 = _5597;
    always @(posedge _428) begin
        if (_426)
            g_mode <= _3511;
        else
            g_mode <= _353;
    end
    assign _758 = g_mode == _2689;
    assign _759 = _758 & _352;
    assign _935 = _759 & _934;
    assign _1138 = _935 & _1137;
    assign _1152 = _1138 & g_data_left;
    assign _1161 = _1152 & _1160;
    assign g_rx_push = _1161 & _1166;
    always @(posedge _428) begin
        if (_426)
            g_push_r <= _2375;
        else
            g_push_r <= g_rx_push;
    end
    assign _1215 = g_push_r | _1214;
    assign _1218 = _1215 & _1217;
    assign _5186 = ~ _1136;
    assign _5187 = _5186 & _1218;
    assign _5599 = _5187 ? _2377 : _1136;
    assign _5602 = _1222 ? _5601 : _5599;
    assign _354 = _5602;
    always @(posedge _428) begin
        if (_426)
            _1136 <= _2375;
        else
            _1136 <= _354;
    end
    assign _1221 = _1136 | _1218;
    assign _1220 = ~ _1102;
    assign _1222 = _1220 & _1221;
    assign _1100 = _411 & _409;
    assign _1101 = ~ _1100;
    assign _1094 = ~ g_rx_push_0;
    assign _1088 = g_bitpos_0 + _742;
    assign _1083 = ~ _714;
    assign g_tx_bit_0 = _1073 & _1081;
    assign _1084 = g_tx_bit_0 & _1083;
    assign _1085 = _1084 & g_data_left_0;
    assign _1086 = _1045 | _1085;
    assign _1089 = _1086 ? _1088 : g_bitpos_0;
    assign _1091 = _1089 == _701;
    assign _1092 = ~ _1091;
    assign _1057 = _1056 & _409;
    assign _1093 = _1057 & _1092;
    assign _1095 = _1093 & _1094;
    always @(posedge _428) begin
        if (_426)
            _1098 <= _2375;
        else
            _1098 <= _1095;
    end
    assign _1050 = g_bitpos_0 == _2437;
    assign g_rx_push_0 = _1045 & _1050;
    always @(posedge _428) begin
        if (_426)
            g_push_r_0 <= _2375;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1099 = g_push_r_0 | _1098;
    assign _1102 = _1099 & _1101;
    assign _4524 = _1102 | _1222;
    assign _356 = host_rx_to_tx;
    assign _4525 = _356 & _4524;
    assign _357 = _4525;
    assign _3923 = _357 | _3922;
    assign _3925 = _3923 & _3924;
    assign _5603 = _3925 ^ _5316;
    assign _5609 = _5603 ? _5608 : _358;
    always @(posedge _428) begin
        if (_426)
            _5612 <= _4530;
        else
            _5612 <= _5609;
    end
    assign _358 = _5612;
    assign f_tx_empty = _358 == _4530;
    assign _2346 = ~ _409;
    assign _2347 = _411 & _2346;
    assign _2349 = _2347 ? _2348 : f_tx_empty;
    assign _4795 = _2349 ? _1125 : _4793;
    assign _5619 = g_byte_0[7:1];
    assign _5620 = { _732,
                     _5619 };
    assign _5617 = g_byte_0[6:0];
    assign _5618 = { _5617,
                     _732 };
    assign _5621 = _361 ? _5620 : _5618;
    assign _5622 = _1045 ? _5621 : _5616;
    assign _5623 = _1036 ? _5622 : _5616;
    assign _5624 = _1021 ? _5623 : _5616;
    assign _5625 = _741 ? _5616 : _5624;
    assign _5613 = g_data_left_0 ? _4796 : g_byte_0;
    assign _5614 = _714 ? g_byte_0 : _5613;
    assign _5615 = _1081 ? _5614 : g_byte_0;
    assign _5616 = _1073 ? _5615 : g_byte_0;
    assign _5626 = _684 ? _5625 : _5616;
    assign _359 = _5626;
    always @(posedge _428) begin
        if (_426)
            g_byte_0 <= _468;
        else
            g_byte_0 <= _359;
    end
    assign _4796 = _2344 ? _4795 : g_byte_0;
    assign _4797 = _4796[0:0];
    assign _4805 = { _4797,
                     _4798,
                     _4799,
                     _4800,
                     _4801,
                     _4802,
                     _4803,
                     _4804 };
    assign _361 = host_lane0_lsb_first;
    assign _4806 = _361 ? _4796 : _4805;
    assign _4807 = _4806[0:0];
    assign _5634 = g_bitpos_0 + _742;
    assign _363 = host_lane0_skip;
    assign _1041 = g_cnt_0[5:0];
    assign _1042 = _1041 < _363;
    assign _1043 = ~ _1042;
    assign _1037 = g_cnt_0[15:6];
    assign _1039 = _1037 == _2656;
    assign _1040 = ~ _1039;
    assign _1044 = _1040 | _1043;
    assign _1045 = _1036 & _1044;
    assign _5635 = _1045 ? _5634 : _5632;
    assign _5636 = _1036 ? _5635 : _5632;
    assign _5637 = _1021 ? _5636 : _5632;
    assign _5638 = _741 ? _5632 : _5637;
    assign _5628 = g_bitpos_0 + _742;
    assign _5629 = g_data_left_0 ? _5628 : g_bitpos_0;
    assign _5630 = _714 ? g_bitpos_0 : _5629;
    assign _5631 = _1081 ? _5630 : g_bitpos_0;
    assign _5632 = _1073 ? _5631 : g_bitpos_0;
    assign _5639 = _684 ? _5638 : _5632;
    assign _5641 = _495 ? _701 : _5639;
    assign _364 = _5641;
    always @(posedge _428) begin
        if (_426)
            g_bitpos_0 <= _701;
        else
            g_bitpos_0 <= _364;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4815 = _4807;
        1:
            _4815 = _4808;
        2:
            _4815 = _4809;
        3:
            _4815 = _4810;
        4:
            _4815 = _4811;
        5:
            _4815 = _4812;
        6:
            _4815 = _4813;
        default:
            _4815 = _4814;
        endcase
    end
    assign _366 = host_lane0_crc_inv;
    assign _368 = host_lane0_init;
    assign _5694 = g_crc_0[30:0];
    assign _5696 = { _5694,
                     _2375 };
    assign _5687 = g_crc_0[31:31];
    assign _5688 = _732 ^ _5687;
    assign _5690 = _5688 ? _377 : _2732;
    assign _5684 = g_crc_0[30:0];
    assign _5686 = { _5684,
                     _2375 };
    assign _5691 = _5686 ^ _5690;
    assign _370 = host_lane0_len_pos;
    assign _5680 = g_cnt_0[5:0];
    assign _5681 = _5680 < _370;
    assign _5682 = ~ _5681;
    assign _5675 = g_cnt_0[15:6];
    assign _5677 = _5675 == _2656;
    assign _5678 = ~ _5677;
    assign _372 = host_lane0_crc_resid;
    assign _5674 = ~ _372;
    assign _5679 = _5674 | _5678;
    assign _5683 = _5679 | _5682;
    assign _5692 = _5683 ? _5691 : _5673;
    assign _1022 = _684 & _1021;
    assign _1036 = _1022 & g_data_left_0;
    assign _5693 = _1036 ? _5692 : _5673;
    assign _374 = host_lane0_crc_width;
    assign _5651 = g_left_0 - _4382;
    assign _5652 = _4435 ? _5651 : _5649;
    assign _5653 = _1021 ? _5652 : _5649;
    assign _5654 = _741 ? _5649 : _5653;
    assign _5645 = g_left_0 - _4382;
    assign _5646 = g_data_left_0 ? g_left_0 : _5645;
    assign _5647 = _714 ? g_left_0 : _5646;
    assign _5648 = _1081 ? _5647 : g_left_0;
    assign _5649 = _1073 ? _5648 : g_left_0;
    assign _5655 = _684 ? _5654 : _5649;
    assign _5656 = _5643 ? _374 : _5655;
    assign _5658 = _495 ? _4530 : _5656;
    assign _375 = _5658;
    always @(posedge _428) begin
        if (_426)
            g_left_0 <= _4530;
        else
            g_left_0 <= _375;
    end
    assign _1079 = g_left_0 == _4530;
    assign _1080 = ~ _1079;
    assign _4433 = ~ g_data_left_0;
    assign _4432 = _684 & _1021;
    assign _4434 = _4432 & _4433;
    assign _4435 = _4434 & _1080;
    assign _5697 = _4435 ? _5696 : _5693;
    assign _1021 = ~ _714;
    assign _5698 = _1021 ? _5697 : _5673;
    assign _5699 = _741 ? _5673 : _5698;
    assign _377 = host_lane0_poly;
    assign _5665 = g_crc_0[31:31];
    assign _5666 = _4817 ^ _5665;
    assign _5668 = _5666 ? _377 : _2732;
    assign _5662 = g_crc_0[30:0];
    assign _5664 = { _5662,
                     _2375 };
    assign _5669 = _5664 ^ _5668;
    assign _5659 = g_crc_0[30:0];
    assign _5661 = { _5659,
                     _2375 };
    assign _5670 = g_data_left_0 ? _5669 : _5661;
    assign _5671 = _714 ? g_crc_0 : _5670;
    assign _5672 = _1081 ? _5671 : g_crc_0;
    assign _5673 = _1073 ? _5672 : g_crc_0;
    assign _5700 = _684 ? _5699 : _5673;
    assign _5701 = _495 ? _368 : _5700;
    assign _5703 = _493 ? _2732 : _5701;
    assign _378 = _5703;
    always @(posedge _428) begin
        if (_426)
            g_crc_0 <= _2732;
        else
            g_crc_0 <= _378;
    end
    assign _4439 = g_crc_0[31:31];
    assign _4440 = _4439 ^ _366;
    assign _4816 = g_data_left_0 ? _4815 : _4440;
    assign _4817 = _714 ? _738 : _4816;
    assign _5704 = _1081 ? _4817 : g_last_0;
    assign _5705 = _1073 ? _5704 : g_last_0;
    assign _5707 = _684 ? _5706 : _5705;
    assign _5709 = _495 ? _2377 : _5707;
    assign _379 = _5709;
    always @(posedge _428) begin
        if (_426)
            g_last_0 <= vdd;
        else
            g_last_0 <= _379;
    end
    assign _737 = ~ g_last_0;
    assign _734 = _386 == _2688;
    assign _738 = _734 ? _737 : gnd;
    assign _5711 = _400 == _2688;
    assign _5712 = _5711 ? _516 : g_prev_0;
    assign _5713 = _684 ? _5712 : g_prev_0;
    assign _5715 = _495 ? _2377 : _5713;
    assign _380 = _5715;
    always @(posedge _428) begin
        if (_426)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _380;
    end
    assign _731 = _516 == g_prev_0;
    assign _5716 = _613 ? _516 : _727;
    assign _5717 = _684 ? _727 : _5716;
    assign _381 = _5717;
    always @(posedge _428) begin
        if (_426)
            _727 <= _2375;
        else
            _727 <= _381;
    end
    assign _723 = ~ _613;
    assign _5719 = _613 ? _2377 : _721;
    assign _5721 = _684 ? _2375 : _5719;
    assign _5723 = _495 ? _2375 : _5721;
    assign _382 = _5723;
    always @(posedge _428) begin
        if (_426)
            _721 <= _2375;
        else
            _721 <= _382;
    end
    assign _717 = ~ _404;
    assign _718 = _527 & _717;
    assign _722 = _718 & _721;
    assign _724 = _722 & _723;
    assign _728 = _724 ? _727 : _516;
    assign _716 = _400 == _2688;
    assign _732 = _716 ? _731 : _728;
    assign _739 = _732 == _738;
    assign _740 = ~ _739;
    assign _741 = _714 & _740;
    assign _5734 = _741 ? _5729 : _5733;
    assign _5725 = g_cnt_0 + _6055;
    assign _5726 = g_data_left_0 ? _5725 : g_cnt_0;
    assign _5727 = _714 ? g_cnt_0 : _5726;
    assign _5728 = _1081 ? _5727 : g_cnt_0;
    assign _5729 = _1073 ? _5728 : g_cnt_0;
    assign _5735 = _684 ? _5734 : _5729;
    assign _5737 = _495 ? _2205 : _5735;
    assign _383 = _5737;
    always @(posedge _428) begin
        if (_426)
            g_cnt_0 <= _2205;
        else
            g_cnt_0 <= _383;
    end
    assign g_data_left_0 = g_cnt_0 < _1034;
    assign _1074 = _714 | g_data_left_0;
    assign _1081 = _1074 | _1080;
    assign _5754 = _1081 ? _5753 : g_run_0;
    assign _5755 = _1073 ? _5754 : g_run_0;
    assign _5773 = _684 ? _5772 : _5755;
    assign _5775 = _495 ? _701 : _5773;
    assign _384 = _5775;
    always @(posedge _428) begin
        if (_426)
            g_run_0 <= _701;
        else
            g_run_0 <= _384;
    end
    assign _713 = g_run_0 == _223;
    assign _386 = host_lane0_stuff;
    assign _708 = _386 == _3511;
    assign _709 = ~ _708;
    assign _714 = _709 & _713;
    assign _2340 = ~ _714;
    assign _2341 = _2340 & g_data_left_0;
    assign _2344 = _2341 & _2343;
    assign _680 = ~ _674;
    assign _681 = _677 & _680;
    always @(posedge _428) begin
        if (_426)
            _677 <= _2375;
        else
            _677 <= _674;
    end
    assign _678 = ~ _677;
    assign _670 = _504[7:7];
    assign _669 = _504[6:6];
    assign _668 = _504[5:5];
    assign _667 = _504[4:4];
    assign _666 = _504[3:3];
    assign _665 = _504[2:2];
    assign _664 = _504[1:1];
    assign _663 = _504[0:0];
    assign _388 = host_lane0_clk_pin;
    always @* begin
        case (_388)
        0:
            _671 = _663;
        1:
            _671 = _664;
        2:
            _671 = _665;
        3:
            _671 = _666;
        4:
            _671 = _667;
        5:
            _671 = _668;
        6:
            _671 = _669;
        default:
            _671 = _670;
        endcase
    end
    always @(posedge _428) begin
        if (_426)
            _674 <= _2375;
        else
            _674 <= _671;
    end
    assign _679 = _674 & _678;
    assign _390 = host_lane0_clk_edge;
    assign _682 = _390 ? _681 : _679;
    assign _1069 = g_ph_0 == _2205;
    assign _638 = _613 & _637;
    assign _639 = _638 & g_hoff_0;
    assign _1066 = ~ _639;
    assign _1065 = ~ _633;
    assign _1067 = _1065 & _1066;
    assign _1070 = _1067 & _1069;
    assign _1071 = _530 ? vdd : _1070;
    assign _1072 = _404 ? _682 : _1071;
    assign _1063 = ~ _409;
    assign _1062 = _500 | _1061;
    assign _1064 = _1062 & _1063;
    assign _1073 = _1064 & _1072;
    assign _2345 = _1073 & _2344;
    assign _2351 = _2345 & _2350;
    assign _5776 = ~ _409;
    assign _5777 = _411 & _5776;
    assign _5778 = _5777 & _2351;
    assign _5782 = _5778 ? _2375 : _5780;
    assign _5784 = _4944 ? _2375 : _5782;
    assign _5786 = _4942 ? _2375 : _5784;
    assign _391 = _5786;
    always @(posedge _428) begin
        if (_426)
            _4731 <= _2375;
        else
            _4731 <= _391;
    end
    assign _5788 = _4731 | _5787;
    assign _392 = _5788;
    assign _1058 = ~ _409;
    assign _1059 = _411 & _1058;
    assign _1060 = _525 & _1059;
    assign _1061 = _1060 & _392;
    assign _4845 = _525 & _523;
    assign _4844 = _500 | _533;
    assign _4846 = _4844 | _4845;
    assign _4847 = _4846 | _1061;
    assign _4849 = _4847 & _4848;
    assign _5799 = _4849 ? _5798 : g_ph_0;
    assign _5801 = _495 ? _2205 : _5799;
    assign _393 = _5801;
    always @(posedge _428) begin
        if (_426)
            g_ph_0 <= _2205;
        else
            g_ph_0 <= _393;
    end
    assign _634 = g_ph_0 < _619;
    assign _563 = _555[7:7];
    assign _562 = _555[6:6];
    assign _561 = _555[5:5];
    assign _560 = _555[4:4];
    assign _559 = _555[3:3];
    assign _558 = _555[2:2];
    assign _557 = _555[1:1];
    assign _395 = pins_hn;
    always @(posedge _428) begin
        if (_426)
            _555 <= _468;
        else
            _555 <= _395;
    end
    assign _556 = _555[0:0];
    always @* begin
        case (_402)
        0:
            _564 = _556;
        1:
            _564 = _557;
        2:
            _564 = _558;
        3:
            _564 = _559;
        4:
            _564 = _560;
        5:
            _564 = _561;
        6:
            _564 = _562;
        default:
            _564 = _563;
        endcase
    end
    always @(posedge _428) begin
        if (_426)
            _567 <= _2375;
        else
            _567 <= _564;
    end
    assign _568 = _567 == _516;
    assign _588 = ~ g_hoff_0;
    assign _589 = _588 & _568;
    assign _637 = _589 ? _636 : _634;
    assign _628 = _593[17:0];
    assign _626 = _593[18:18];
    assign _627 = ~ _626;
    assign _629 = { _627,
                    _628 };
    assign _624 = _621[17:0];
    assign _615 = _398[15:1];
    assign _616 = { _2375,
                    _615 };
    always @(posedge _428) begin
        if (_426)
            _619 <= _2205;
        else
            _619 <= _616;
    end
    assign gnd = 1'b0;
    assign _621 = { gnd,
                    _619,
                    _2688 };
    assign _622 = _621[18:18];
    assign _623 = ~ _622;
    assign _625 = { _623,
                    _624 };
    assign _630 = _625 < _629;
    assign _5802 = _630 | _637;
    assign _5803 = _613 & _5802;
    assign _5808 = _5803 ? _5807 : _5806;
    assign _5810 = _495 ? _2375 : _5808;
    assign _396 = _5810;
    always @(posedge _428) begin
        if (_426)
            g_hoff_0 <= _2375;
        else
            g_hoff_0 <= _396;
    end
    assign _570 = g_hoff_0 & _569;
    assign _587 = _570 ? _586 : _585;
    assign _593 = { _587,
                    _592,
                    vdd };
    assign _594 = _593[18:18];
    assign _595 = ~ _594;
    assign _597 = { _595,
                    _596 };
    assign _548 = _545[17:0];
    assign _541 = { _701,
                    _398 };
    assign _398 = host_lane0_div_int;
    assign _537 = _398[15:1];
    assign _539 = { _3511,
                    _537,
                    _3511 };
    assign _542 = _539 - _541;
    always @(posedge _428) begin
        if (_426)
            _545 <= _605;
        else
            _545 <= _542;
    end
    assign _546 = _545[18:18];
    assign _547 = ~ _546;
    assign _549 = { _547,
                    _548 };
    assign _598 = _549 < _597;
    assign _612 = _598 & _611;
    assign _533 = g_mode_0 == _2604;
    assign _534 = _500 | _533;
    assign _531 = _523 & _527;
    assign _535 = _531 & _534;
    assign _613 = _535 & _612;
    assign _631 = _613 & _630;
    assign _633 = _631 & _632;
    assign _659 = _633 ? _658 : _657;
    assign _400 = host_lane0_code;
    assign _527 = _400 == _2689;
    assign _528 = ~ _527;
    assign _529 = _525 | _528;
    assign _522 = ~ _404;
    always @(posedge _428) begin
        if (_426)
            _519 <= _2375;
        else
            _519 <= _516;
    end
    assign _512 = _504[7:7];
    assign _511 = _504[6:6];
    assign _510 = _504[5:5];
    assign _509 = _504[4:4];
    assign _508 = _504[3:3];
    assign _507 = _504[2:2];
    assign _506 = _504[1:1];
    assign _505 = _504[0:0];
    assign _402 = host_lane0_data_pin;
    always @* begin
        case (_402)
        0:
            _513 = _505;
        1:
            _513 = _506;
        2:
            _513 = _507;
        3:
            _513 = _508;
        4:
            _513 = _509;
        5:
            _513 = _510;
        6:
            _513 = _511;
        default:
            _513 = _512;
        endcase
    end
    always @(posedge _428) begin
        if (_426)
            _516 <= _2375;
        else
            _516 <= _513;
    end
    assign _520 = _516 ^ _519;
    assign _521 = _409 & _520;
    assign _523 = _521 & _522;
    assign _530 = _523 & _529;
    assign _662 = _530 ? _661 : _659;
    assign _404 = host_lane0_clk_pin_en;
    assign _683 = _404 ? _682 : _662;
    assign _500 = g_mode_0 == _2689;
    assign _501 = _500 & _409;
    assign _684 = _501 & _683;
    assign _5872 = _684 ? _5871 : _5820;
    assign _1056 = _406 == _703;
    assign _5874 = _1056 ? _3511 : _5872;
    assign _5643 = _406 == _2443;
    assign _5881 = _5643 ? _5880 : _5874;
    assign _495 = _406 == _742;
    assign _5888 = _495 ? _5887 : _5881;
    assign _492 = _406 == _704;
    assign _493 = _492 | _435;
    assign _5890 = _493 ? _3511 : _5888;
    assign _405 = _5890;
    always @(posedge _428) begin
        if (_426)
            g_mode_0 <= _3511;
        else
            g_mode_0 <= _405;
    end
    assign _525 = g_mode_0 == _2688;
    assign _2388 = _525 | _500;
    assign _4944 = _406 == _742;
    assign _5896 = _4944 ? _2377 : _4726;
    assign _4940 = _406 == _704;
    assign _3561 = _1732[90:88];
    assign _3560 = _1726[90:88];
    assign _3559 = _1720[90:88];
    assign _3558 = _1281[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3558;
        1:
            f_w_tx_pin = _3559;
        2:
            f_w_tx_pin = _3560;
        default:
            f_w_tx_pin = _3561;
        endcase
    end
    assign _3554 = _1732[87:87];
    assign _3553 = _1726[87:87];
    assign _3552 = _1720[87:87];
    assign _3551 = _1281[87:87];
    always @* begin
        case (f_winner)
        0:
            _3555 = _3551;
        1:
            _3555 = _3552;
        2:
            _3555 = _3553;
        default:
            _3555 = _3554;
        endcase
    end
    assign _5891 = ~ _3555;
    assign _5892 = _2222 & _5891;
    assign _5894 = _5892 ? f_w_tx_pin : _701;
    assign _406 = _5894;
    assign _4938 = _406 == _703;
    assign _4941 = _4938 | _4940;
    assign _4942 = _4941 | _435;
    assign _5898 = _4942 ? _2375 : _5896;
    assign _407 = _5898;
    always @(posedge _428) begin
        if (_426)
            _4726 <= _2375;
        else
            _4726 <= _407;
    end
    assign _409 = host_lane0_dir;
    assign _4722 = ~ _409;
    assign _411 = host_pkt0_en;
    assign _4723 = _411 & _4722;
    assign _4727 = _4723 & _4726;
    assign _4728 = _4727 & _2388;
    assign _4733 = _4728 & _4732;
    assign _4738 = _4733 & _4737;
    assign f_pkt_tx_req0 = _4738 & _2545;
    assign _4945 = f_pkt_tx_req0 | _4741;
    assign _4720 = ~ _2493;
    assign _2497 = f_fetch_rd | f_sweeping;
    assign _2501 = _2497 | f_store_we;
    assign _4719 = ~ _2501;
    assign _4721 = _4719 & _4720;
    assign f_pkt_g0 = _4721 & _4945;
    assign _5899 = f_pkt_g0 & _4741;
    assign _5901 = _5899 | _5900;
    assign _5903 = _5901 | _5902;
    assign _413 = host_spec_locs_we;
    assign f_spec_we = _413 & _2392;
    assign _5905 = f_spec_we ? _2375 : _5903;
    assign _414 = _5905;
    always @(posedge _428) begin
        if (_426)
            _2493 <= _2375;
        else
            _2493 <= _414;
    end
    assign f_rmw_go = _2493 & _2502;
    assign _5117 = f_rmw_go ? _5116 : _5115;
    assign _5906 = _5117[11:4];
    assign _2499 = ~ f_sweeping;
    assign _416 = host_rec_we;
    assign _2498 = _416 & _2392;
    assign f_store_we = _2498 & _2499;
    assign _5907 = f_store_we ? _200 : _5906;
    assign _5909 = f_sweeping ? _5908 : _5907;
    assign _2495 = f_beat < _704;
    assign f_fetch_rd = f_in_fetch & _2495;
    assign _5912 = f_fetch_rd ? _5911 : _5909;
    assign _5998 = _5997[_5912];
    always @(posedge _428) begin
        if (_6004)
            _6005 <= _5998;
    end
    assign _417 = _6005;
    assign _6008 = f_beat == _742;
    assign _6009 = _6008 ? _417 : _1279;
    assign _6006 = _1257 == _2688;
    assign _6010 = _6006 ? _6009 : _1279;
    assign _418 = _6010;
    always @(posedge _428) begin
        if (_426)
            _1279 <= _1269;
        else
            _1279 <= _418;
    end
    assign _1340 = _1279[87:80];
    assign _1338 = f_beat == _742;
    assign _1339 = f_in_fetch & _1338;
    assign _1342 = _1339 ? _1341 : _1340;
    assign _1343 = _1342[7:7];
    assign _1382 = _1343 ? _1381 : _701;
    assign _1409 = _1382 < _1408;
    assign _1410 = _1409 ? _1408 : _1382;
    assign _1465 = _1410 < _1464;
    assign _1466 = _1465 ? _1464 : _1410;
    assign _1577 = _1466 < _1576;
    assign _1578 = _1577 ? _1576 : _1466;
    always @(posedge _428) begin
        if (_426)
            f_adjage0 <= _701;
        else
            f_adjage0 <= _1578;
    end
    always @* begin
        case (f_winner)
        0:
            _4597 = f_adjage0;
        1:
            _4597 = f_adjage1;
        2:
            _4597 = f_adjage2;
        default:
            _4597 = f_adjage3;
        endcase
    end
    assign _4599 = f_entry_now ? _701 : _4597;
    assign _6025 = { _2659,
                     _4599 };
    assign _6022 = _1321 + _6055;
    assign _6018 = _1321 == _2641;
    assign _6019 = ~ _6018;
    assign _1371 = 9'b111111111;
    assign _1372 = _1364 == _1371;
    assign _1369 = 6'b111111;
    assign _1368 = _1364[5:0];
    assign _1370 = _1368 == _1369;
    assign _6011 = 9'b000000001;
    assign _6012 = _1364 + _6011;
    assign _6014 = _2470 ? _4114 : _6012;
    assign _419 = _6014;
    always @(posedge _428) begin
        if (_426)
            _1364 <= _4114;
        else
            _1364 <= _419;
    end
    assign _1365 = _1364[2:0];
    assign _1367 = _1365 == _2437;
    assign _1361 = _1360[63:62];
    always @* begin
        case (_1361)
        0:
            f_tick = vdd;
        1:
            f_tick = _1367;
        2:
            f_tick = _1370;
        default:
            f_tick = _1372;
        endcase
    end
    assign _6020 = f_tick & _6019;
    assign _6023 = _6020 ? _6022 : _1321;
    assign _6015 = f_a_rst[1:1];
    assign _6016 = f_act_en & _6015;
    assign _6026 = _6016 ? _6025 : _6023;
    assign _6028 = _2470 ? _2205 : _6026;
    assign _420 = _6028;
    always @(posedge _428) begin
        if (_426)
            _1321 <= _2205;
        else
            _1321 <= _420;
    end
    assign _1764 = _1720[25:24];
    always @* begin
        case (_1764)
        0:
            _1765 = f_clk0;
        1:
            _1765 = _1321;
        2:
            _1765 = _1324;
        default:
            _1765 = _1324;
        endcase
    end
    assign _1767 = _1765 == _2641;
    assign _1849 = _1767 ? _1848 : _1845;
    assign _1304 = { f_in_eval,
                     f_in_eval };
    assign _1305 = { _1304,
                     _1304 };
    assign _1306 = { _1305,
                     _1305 };
    assign _1732 = _1280[511:400];
    assign f_chgmask3 = _1732[23:16];
    assign _1726 = _1280[399:288];
    assign f_chgmask2 = _1726[23:16];
    assign f_chgmask0 = _1281[23:16];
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
    assign _6035 = _2222 ? _6034 : _468;
    assign _6036 = ~ _6035;
    assign f_watch = _1360[57:50];
    assign _6031 = ~ f_watch;
    assign _6032 = f_changed_all & _6031;
    assign _6037 = _6032 & _6036;
    assign _422 = host_keep_chg;
    assign _6029 = f_in_eval & _422;
    assign _6038 = _6029 ? _6037 : _468;
    always @(posedge _428) begin
        if (_426)
            _6041 <= _468;
        else
            _6041 <= _6038;
    end
    assign f_kept = _6041;
    assign _1307 = f_kept & _1306;
    always @(posedge _428) begin
        if (_426)
            _1301 <= _468;
        else
            _1301 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _1301;
    assign _6043 = _1257 == _2689;
    assign _6045 = _6043 ? _468 : f_changed;
    assign _6042 = _1257 == _2688;
    assign _6046 = _6042 ? f_changed_all : _6045;
    assign _6048 = _2470 ? _468 : _6046;
    assign _424 = _6048;
    always @(posedge _428) begin
        if (_426)
            f_changed <= _468;
        else
            f_changed <= _424;
    end
    assign _1303 = f_changed | f_chg_now;
    assign f_changed_all = _1303 | _1307;
    assign _1758 = f_changed_all & f_chgmask1;
    assign _1760 = _1758 == _468;
    assign _1761 = ~ _1760;
    assign f_chgmask1 = _1720[23:16];
    assign _1757 = f_chgmask1 == _468;
    assign _1762 = _1757 | _1761;
    assign _1751 = _1720[7:0];
    assign _1749 = _1720[15:8];
    assign vdd = 1'b1;
    assign _426 = clear;
    assign _428 = clock;
    assign _430 = pins_in;
    always @(posedge _428) begin
        if (_426)
            _504 <= _468;
        else
            _504 <= _430;
    end
    always @(posedge _428) begin
        if (_426)
            f_pins_s <= _468;
        else
            f_pins_s <= _504;
    end
    assign _1750 = f_pins_s ^ _1749;
    assign _1752 = _1750 & _1751;
    assign _1754 = _1752 == _468;
    assign _1720 = _1280[287:176];
    assign f_valid1 = _1720[111:111];
    assign _1755 = f_valid1 & _1754;
    assign _1763 = _1755 & _1762;
    assign _1850 = _1763 & _1849;
    assign _1860 = _1850 & _1859;
    assign _1899 = _1860 & _1898;
    assign _1900 = f_in_eval & _1899;
    assign _1904 = _1900 & _1903;
    assign f_fire1 = _1904 & _1747;
    assign _2228 = f_fire1 ? _2688 : _2226;
    assign f_winner = f_fire0 ? _3511 : _2228;
    always @* begin
        case (f_winner)
        0:
            _4584 = _4580;
        1:
            _4584 = _4581;
        2:
            _4584 = _4582;
        default:
            _4584 = _4583;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4585 : _4584;
    assign _6049 = f_a_rst[0:0];
    assign _1264 = f_beat == _704;
    assign f_in_fetch = _1257 == _2688;
    assign f_entry_now = f_in_fetch & _1264;
    assign f_act_en = f_entry_now | _2222;
    assign _6050 = f_act_en & _6049;
    assign _6060 = _6050 ? _6059 : _6057;
    assign _6062 = _2470 ? _2205 : _6060;
    assign _431 = _6062;
    always @(posedge _428) begin
        if (_426)
            f_clk0 <= _2205;
        else
            f_clk0 <= _431;
    end
    assign _2584 = _1360[33:32];
    always @* begin
        case (_2584)
        0:
            _2585 = f_clk0;
        1:
            _2585 = _1321;
        2:
            _2585 = _1324;
        default:
            _2585 = _1324;
        endcase
    end
    assign _2583 = _1360[49:34];
    assign _2586 = _2583 < _2585;
    assign _1360 = _1280[63:0];
    assign _2581 = _1360[31:31];
    assign _2579 = ~ _2222;
    assign _2580 = f_in_eval & _2579;
    assign _2582 = _2580 & _2581;
    assign _2587 = _2582 & _2586;
    assign _2592 = _2587 & _2591;
    assign _2600 = _2592 | f_unexp_now;
    assign f_viol_now = _2600 | f_amb_now;
    assign _6068 = f_viol_now ? _6067 : f_beat;
    assign _6071 = _2222 ? _6070 : _6068;
    assign _6064 = _1257 == _2689;
    assign _6072 = _6064 ? _6071 : f_beat;
    assign _6063 = _1257 == _2688;
    assign _6075 = _6063 ? _6074 : _6072;
    assign _6077 = _2470 ? _701 : _6075;
    assign _432 = _6077;
    always @(posedge _428) begin
        if (_426)
            f_beat <= _701;
        else
            f_beat <= _432;
    end
    assign _6080 = f_beat == _704;
    assign _6081 = _6080 ? _417 : _1270;
    assign _6078 = _1257 == _2688;
    assign _6082 = _6078 ? _6081 : _1270;
    assign _433 = _6082;
    always @(posedge _428) begin
        if (_426)
            _1270 <= _1269;
        else
            _1270 <= _433;
    end
    assign _1280 = { _1270,
                     _1273,
                     _1276,
                     _1279 };
    assign _1281 = _1280[175:64];
    assign f_valid0 = _1281[111:111];
    assign _1292 = f_valid0 & _1291;
    assign _1314 = _1292 & _1313;
    assign _1608 = _1314 & _1607;
    assign _1658 = _1608 & _1657;
    assign _1705 = _1658 & _1704;
    assign f_in_eval = _1257 == _2689;
    assign _1706 = f_in_eval & _1705;
    assign _1715 = _1706 & _1714;
    assign f_fire0 = _1715 & _1747;
    assign _1906 = f_fire0 | f_fire1;
    assign _2064 = _1906 | f_fire2;
    assign _2222 = _2064 | f_fire3;
    assign _6101 = _2222 ? _6100 : _6098;
    assign _6086 = _1257 == _2604;
    assign _6088 = _6086 ? _3511 : _1257;
    assign _6084 = _1257 == _2689;
    assign _6102 = _6084 ? _6101 : _6088;
    assign _6083 = _1257 == _2688;
    assign _6105 = _6083 ? _6104 : _6102;
    assign _435 = host_stop;
    assign _6107 = _435 ? _3511 : _6105;
    assign _6109 = _2470 ? _2688 : _6107;
    assign _436 = _6109;
    always @(posedge _428) begin
        if (_426)
            _1257 <= _3511;
        else
            _1257 <= _436;
    end
    assign _2392 = _1257 == _3511;
    assign _438 = host_verify;
    assign _3674 = _438 & _2392;
    assign _3676 = _3674 & _3675;
    assign _6111 = _3676 ? _2377 : f_sweeping;
    assign _6121 = f_sweeping ? _6120 : _6111;
    assign _439 = _6121;
    always @(posedge _428) begin
        if (_426)
            f_sweeping <= _2375;
        else
            f_sweeping <= _439;
    end
    assign _6134 = f_sweeping ? _6133 : _6127;
    assign _440 = _6134;
    always @(posedge _428) begin
        if (_426)
            f_image_valid <= _2375;
        else
            f_image_valid <= _440;
    end
    assign _442 = host_start;
    assign _2469 = _442 & f_image_valid;
    assign _2470 = _2469 & _2415;
    assign _6167 = _2470 ? _468 : _6165;
    assign _443 = _6167;
    always @(posedge _428) begin
        if (_426)
            f_pout <= _468;
        else
            f_pout <= _443;
    end
    assign _3599 = f_pout[7:7];
    assign _445 = host_pin_src;
    assign _3595 = _445[23:21];
    always @* begin
        case (_3595)
        0:
            _3606 = _3599;
        1:
            _3606 = f_lane0_out;
        2:
            _3606 = _3600;
        3:
            _3606 = _3601;
        4:
            _3606 = _3603;
        5:
            _3606 = f_lane1_out;
        6:
            _3606 = _3604;
        default:
            _3606 = _3605;
        endcase
    end
    assign _3670 = { _3606,
                     _3615,
                     _3624,
                     _3633,
                     _3642,
                     _3651,
                     _3660,
                     _3669 };
    assign _6169 = _3670 & _6168;
    assign pins_out = _6169;
    assign pins_oe = _3673;
    assign st_running = _3524;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2306;
    assign st_accepting = _3523;
    assign st_taken = _3521;
    assign st_taken_edge = _3518;
    assign st_viol = _3515;
    assign st_viol_kind = _3512;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1106;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3507;
    assign st_rx_empty = _3293;
    assign st_vlog_data = _3291;
    assign st_vlog_empty = _2628;
    assign st_cov_rdata = _2740;
    assign st_irq = _2632;
    assign st_halted_viol = _2565;
    assign st_rx_overflow = _2558;
    assign st_vlog_overflow = _2480;
    assign st_cov_overrun = _2473;
    assign st_host_err = _2456;
    assign st_host_err_cause = _2461;
    assign st_lane_active = _2389;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2376;
    assign st_drops = _2326;
    assign st_lane_status = _1020;
    assign st_pkt_busy = _210;
    assign st_pkt_rdata = _469;
    assign st_pkt_cnt = _463;
    assign st_cnt = _456;
    assign st_crc = _453;
    assign st_spec_locs = _450;

endmodule
