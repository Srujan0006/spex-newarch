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
    host_start_loc,
    host_role,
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
    host_rec_wdata,
    host_pkt_wdata,
    host_rec_waddr,
    host_crc_cfg,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_readback,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_rx_pop,
    host_cnt_b,
    host_cnt_a,
    host_cnt_updown,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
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
    pins_in,
    host_recover_loc,
    clear,
    clock,
    host_fetch_ahead,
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
    input [5:0] host_start_loc;
    input [1:0] host_role;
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
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [7:0] host_rec_waddr;
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input host_lane0_readback;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [6:0] host_match_addr;
    input host_rx_pop;
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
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
    input [7:0] pins_in;
    input [5:0] host_recover_loc;
    input clear;
    input clock;
    input host_fetch_ahead;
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

    wire [23:0] _475;
    wire [7:0] _480;
    wire [7:0] _502;
    wire [7:0] _5;
    reg [7:0] _481;
    wire [2:0] _713;
    wire [2:0] _754;
    wire [2:0] _755;
    wire [2:0] _716;
    wire [2:0] _715;
    wire [2:0] _717;
    wire [2:0] _718;
    wire [2:0] _756;
    wire [2:0] _758;
    wire [2:0] _760;
    wire [2:0] _8;
    reg [2:0] _714;
    wire [7:0] _1031;
    wire [2:0] _1006;
    wire [2:0] _968;
    wire [2:0] _969;
    wire [2:0] _1007;
    wire [2:0] _1009;
    wire [2:0] _1011;
    wire [2:0] _9;
    reg [2:0] _965;
    wire [7:0] _1021;
    wire [15:0] _1032;
    wire [7:0] _1141;
    wire [7:0] _1142;
    wire [7:0] _1137;
    wire _1138;
    wire _1139;
    wire _1130;
    wire _1127;
    wire _1128;
    wire _1124;
    wire _1121;
    wire _1122;
    wire _1123;
    wire _1125;
    wire _1129;
    wire _1131;
    wire _1120;
    wire _1132;
    wire _1133;
    wire _1140;
    wire [7:0] _1143;
    wire [7:0] _1145;
    wire [7:0] _11;
    reg [7:0] _1136;
    wire [7:0] _1260;
    wire _1256;
    wire _1257;
    wire _1248;
    wire _1245;
    wire _1246;
    wire _1242;
    wire _1239;
    wire _1240;
    wire _1241;
    wire _1243;
    wire _1247;
    wire _1249;
    wire _1119;
    wire _1237;
    wire _1238;
    wire _1250;
    wire _1251;
    wire _1258;
    wire [7:0] _1261;
    wire [7:0] _1263;
    wire [7:0] _12;
    reg [7:0] _1254;
    wire [7:0] _2365;
    wire _2361;
    wire _2362;
    wire _2355;
    wire _2356;
    wire _2363;
    wire [7:0] _2366;
    wire [7:0] _2368;
    wire [7:0] _13;
    reg [7:0] _2359;
    wire [7:0] _2380;
    wire _2376;
    wire _2377;
    wire _2378;
    wire [7:0] _2381;
    wire [7:0] _2383;
    wire [7:0] _14;
    reg [7:0] _2374;
    wire [7:0] _2404;
    wire _2400;
    wire _2401;
    wire _2402;
    wire [7:0] _2405;
    wire _16;
    wire [7:0] _2407;
    wire [7:0] _17;
    reg [7:0] _2398;
    wire [39:0] _2408;
    wire _2459;
    wire _2461;
    wire _2423;
    wire _2457;
    wire _2462;
    wire _2464;
    wire _19;
    reg _2460;
    wire [1:0] _2473;
    wire [2:0] _2546;
    wire [2:0] _2548;
    wire [2:0] _24;
    reg [2:0] _2545;
    wire _2541;
    wire [2:0] _2531;
    wire [2:0] _2527;
    wire [2:0] _2528;
    wire [2:0] _2532;
    wire [2:0] _2523;
    wire [2:0] _2522;
    wire [2:0] _2524;
    wire [2:0] _2521;
    wire [2:0] _2525;
    wire [2:0] _2533;
    wire _2509;
    wire _2505;
    wire _2506;
    wire _2507;
    wire _2508;
    wire _2510;
    wire _2518;
    wire _2500;
    wire _2501;
    wire _2502;
    wire _2492;
    wire _2493;
    wire [1:0] _27;
    wire _2490;
    wire _2491;
    wire _2494;
    wire _2503;
    wire _2486;
    wire _2482;
    wire _2487;
    wire _2480;
    wire _29;
    wire _2479;
    wire _2481;
    wire _2488;
    wire _2477;
    wire _2474;
    wire _2478;
    wire _2489;
    wire _2504;
    wire _2519;
    wire [2:0] _2534;
    wire _2536;
    wire _2537;
    wire _2542;
    wire _2550;
    wire _31;
    wire _2552;
    wire _32;
    reg _2540;
    wire _2393;
    wire _2394;
    wire _2388;
    wire _2395;
    wire _2559;
    wire _2561;
    wire _34;
    reg _2557;
    wire _2371;
    wire _2566;
    wire _2568;
    wire _36;
    reg _2564;
    wire _2613;
    wire f_pkt_drop1;
    wire _38;
    wire _2637;
    wire f_pkt_drop0;
    wire _39;
    wire _2644;
    wire _2642;
    wire _2353;
    wire _2346;
    wire _2354;
    wire _1235;
    wire _1231;
    wire _1236;
    wire _2639;
    wire _40;
    wire _2640;
    wire _2641;
    wire _2643;
    wire _2645;
    wire _2650;
    wire _2652;
    wire _41;
    reg _2648;
    wire _2657;
    wire _2656;
    wire _2658;
    wire _2659;
    wire _2664;
    wire _45;
    wire _2666;
    wire _2668;
    wire _46;
    reg _2662;
    wire _2697;
    wire _2699;
    wire _2695;
    wire _2701;
    wire _2702;
    wire _2703;
    wire _2670;
    wire _2704;
    wire _2706;
    wire _47;
    reg _2655;
    wire _2721;
    wire [4:0] _49;
    wire [5:0] _2714;
    wire _2715;
    wire _2716;
    wire _51;
    wire _2717;
    wire [4:0] _2709;
    wire [4:0] _2707;
    wire [4:0] _53;
    wire _2708;
    wire [4:0] _2710;
    wire [5:0] _2711;
    wire _2712;
    wire _2713;
    wire _2718;
    wire _2722;
    wire _2723;
    wire _2724;
    wire _2826;
    wire _2825;
    wire _2827;
    wire [31:0] _2824;
    wire _2818;
    wire _2816;
    wire _2814;
    wire _56;
    wire _2813;
    wire _2815;
    wire _2817;
    wire f_host_cov_we;
    wire _2820;
    wire [11:0] _2807;
    wire _2804;
    wire _2805;
    wire [11:0] _2806;
    wire _2808;
    wire [11:0] _2809;
    wire [11:0] _2810;
    wire [11:0] _2796;
    wire [11:0] _2757;
    wire [11:0] _2754;
    wire [12:0] _2751;
    wire [9:0] _2748;
    wire [12:0] _2749;
    wire [12:0] _2750;
    reg [2:0] _2725;
    wire [2:0] _57;
    reg [2:0] _2745;
    wire [12:0] _2746;
    wire [12:0] _2731;
    wire [12:0] _2730;
    wire [15:0] _2726;
    wire _2729;
    wire [12:0] _2732;
    wire [12:0] _58;
    reg [12:0] _2741;
    wire _2747;
    wire [12:0] _2752;
    wire [12:0] _2738;
    wire _2753;
    wire [11:0] _2756;
    wire [15:0] _2733;
    wire _2734;
    wire _59;
    reg _2737;
    wire [11:0] _2758;
    wire [11:0] _60;
    reg [11:0] _2797;
    wire [11:0] _2761;
    reg [1:0] _2727;
    reg [15:0] _2728;
    wire [15:0] _2759;
    wire _2760;
    wire [11:0] _2763;
    wire [11:0] _61;
    reg [11:0] _2794;
    wire _2798;
    wire _2799;
    wire [11:0] _2800;
    wire [11:0] _2791;
    wire _2801;
    wire [11:0] _2802;
    wire _2790;
    wire [11:0] _2803;
    wire [7:0] _2786;
    wire [1:0] _2781;
    wire [1:0] _2780;
    wire _2765;
    wire _2764;
    wire _2766;
    wire _62;
    reg _2779;
    wire [1:0] _2782;
    wire [6:0] _2776;
    wire [8:0] _2783;
    wire [7:0] _2774;
    wire [8:0] _2775;
    wire [8:0] _2784;
    wire _2785;
    wire [7:0] _2788;
    wire [31:0] _2811;
    wire [31:0] _64;
    wire [31:0] _2812;
    reg [31:0] _2821[0:255];
    wire [7:0] _65;
    reg [7:0] _2772;
    wire [7:0] _2389;
    wire [7:0] _66;
    reg [7:0] _2392;
    wire [7:0] _68;
    wire [7:0] _2769;
    wire _2767;
    wire _70;
    wire _2384;
    wire _2768;
    wire _71;
    reg _2387;
    wire _72;
    reg _2485;
    wire [7:0] _2773;
    wire [31:0] _2822;
    reg [31:0] _2828;
    wire [31:0] _73;
    wire _2829;
    wire _2830;
    wire [31:0] _2832;
    wire _3380;
    wire _3381;
    wire [47:0] _3378;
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
    wire _3356;
    wire _3357;
    reg [47:0] _3358;
    wire _3350;
    wire _3351;
    reg [47:0] _3352;
    wire _3344;
    wire _3345;
    reg [47:0] _3346;
    wire [2:0] _2839;
    wire [2:0] _2840;
    wire [2:0] _76;
    reg [2:0] _2837;
    wire _3338;
    wire _3339;
    wire [2:0] _3308;
    wire [28:0] _2848;
    wire [28:0] _2850;
    wire [28:0] _2851;
    wire [2:0] _2844;
    wire _2846;
    wire [28:0] _2852;
    wire [28:0] _77;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3305;
    wire [2:0] _2870;
    wire _2866;
    wire _2867;
    wire _2864;
    wire _2868;
    wire [2:0] _2871;
    wire _2861;
    wire _2862;
    wire _2859;
    wire _2858;
    wire _2860;
    wire _2863;
    wire [2:0] _2873;
    wire _2854;
    wire [2:0] _2874;
    wire [2:0] _78;
    reg [2:0] _2857;
    wire _3296;
    wire [2:0] _3298;
    wire [2:0] _2891;
    wire _2887;
    wire _2888;
    wire _2885;
    wire _2889;
    wire [2:0] _2892;
    wire _2882;
    wire _2883;
    wire _2880;
    wire _2879;
    wire _2881;
    wire _2884;
    wire [2:0] _2894;
    wire _2875;
    wire [2:0] _2895;
    wire [2:0] _79;
    reg [2:0] _2878;
    wire _3293;
    wire [2:0] _3295;
    wire [2:0] _3299;
    wire [2:0] _2912;
    wire _2908;
    wire _2909;
    wire _2906;
    wire _2910;
    wire [2:0] _2913;
    wire _2903;
    wire _2904;
    wire _2901;
    wire _2900;
    wire _2902;
    wire _2905;
    wire [2:0] _2915;
    wire _2896;
    wire [2:0] _2916;
    wire [2:0] _80;
    reg [2:0] _2899;
    wire _3289;
    wire [2:0] _3291;
    wire [2:0] _2933;
    wire _2929;
    wire _2930;
    wire _2927;
    wire _2931;
    wire [2:0] _2934;
    wire _2924;
    wire _2925;
    wire _2922;
    wire _2921;
    wire _2923;
    wire _2926;
    wire [2:0] _2936;
    wire _2917;
    wire [2:0] _2937;
    wire [2:0] _81;
    reg [2:0] _2920;
    wire _3286;
    wire [2:0] _3288;
    wire [2:0] _3292;
    wire [2:0] _3300;
    wire [2:0] _2954;
    wire _2950;
    wire _2951;
    wire _2948;
    wire _2952;
    wire [2:0] _2955;
    wire _2945;
    wire _2946;
    wire _2943;
    wire _2942;
    wire _2944;
    wire _2947;
    wire [2:0] _2957;
    wire _2938;
    wire [2:0] _2958;
    wire [2:0] _82;
    reg [2:0] _2941;
    wire _3281;
    wire [2:0] _3283;
    wire [2:0] _2975;
    wire _2971;
    wire _2972;
    wire _2969;
    wire _2973;
    wire [2:0] _2976;
    wire _2966;
    wire _2967;
    wire _2964;
    wire _2963;
    wire _2965;
    wire _2968;
    wire [2:0] _2978;
    wire _2959;
    wire [2:0] _2979;
    wire [2:0] _83;
    reg [2:0] _2962;
    wire _3278;
    wire [2:0] _3280;
    wire [2:0] _3284;
    wire [2:0] _2996;
    wire _2992;
    wire _2993;
    wire _2990;
    wire _2994;
    wire [2:0] _2997;
    wire _2987;
    wire _2988;
    wire _2985;
    wire _2984;
    wire _2986;
    wire _2989;
    wire [2:0] _2999;
    wire _2980;
    wire [2:0] _3000;
    wire [2:0] _84;
    reg [2:0] _2983;
    wire _3274;
    wire [2:0] _3276;
    wire [2:0] _3017;
    wire _3013;
    wire _3014;
    wire _3011;
    wire _3015;
    wire [2:0] _3018;
    wire _3008;
    wire _3009;
    wire _3006;
    wire _3005;
    wire _3007;
    wire _3010;
    wire [2:0] _3020;
    wire _3001;
    wire [2:0] _3021;
    wire [2:0] _85;
    reg [2:0] _3004;
    wire _3271;
    wire [2:0] _3273;
    wire [2:0] _3277;
    wire [2:0] _3285;
    wire [2:0] _3301;
    wire _3266;
    wire _3265;
    wire _3267;
    wire _3263;
    wire _3262;
    wire _3264;
    wire _3268;
    wire _3259;
    wire _3258;
    wire _3260;
    wire _3256;
    wire _3255;
    wire _3257;
    wire _3261;
    wire _3269;
    wire [2:0] _3302;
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
    wire [2:0] _86;
    reg [2:0] _3026;
    wire _3244;
    wire _3243;
    wire _3245;
    wire [2:0] _3247;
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
    wire [2:0] _87;
    reg [2:0] _3048;
    wire _3239;
    wire _3238;
    wire _3240;
    wire [2:0] _3242;
    wire _3248;
    wire [2:0] _3249;
    wire [2:0] _3083;
    wire _3079;
    wire _3080;
    wire _3077;
    wire _3081;
    wire [2:0] _3084;
    wire _3074;
    wire _3075;
    wire _3073;
    wire _3076;
    wire [2:0] _3086;
    wire _3067;
    wire [2:0] _3072;
    wire _3066;
    wire [2:0] _3087;
    wire [2:0] _88;
    reg [2:0] _3070;
    wire _3232;
    wire _3231;
    wire _3233;
    wire [2:0] _3235;
    wire [2:0] _3105;
    wire _3101;
    wire _3102;
    wire _3099;
    wire _3103;
    wire [2:0] _3106;
    wire _3096;
    wire _3097;
    wire _3095;
    wire _3098;
    wire [2:0] _3108;
    wire _3089;
    wire [2:0] _3094;
    wire _3088;
    wire [2:0] _3109;
    wire [2:0] _89;
    reg [2:0] _3092;
    wire _3227;
    wire _3226;
    wire _3228;
    wire [2:0] _3230;
    wire _3236;
    wire [2:0] _3237;
    wire _3250;
    wire [2:0] _3251;
    wire [2:0] _3127;
    wire _3123;
    wire _3124;
    wire _3121;
    wire _3125;
    wire [2:0] _3128;
    wire _3118;
    wire _3119;
    wire _3117;
    wire _3120;
    wire [2:0] _3130;
    wire _3111;
    wire [2:0] _3116;
    wire _3110;
    wire [2:0] _3131;
    wire [2:0] _90;
    reg [2:0] _3114;
    wire _3218;
    wire _3217;
    wire _3219;
    wire [2:0] _3221;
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
    wire [2:0] _91;
    reg [2:0] _3136;
    wire _3213;
    wire _3212;
    wire _3214;
    wire [2:0] _3216;
    wire _3222;
    wire [2:0] _3223;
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
    wire [2:0] _92;
    reg [2:0] _3158;
    wire _3206;
    wire _3205;
    wire _3207;
    wire [2:0] _3209;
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
    wire [2:0] _93;
    reg [2:0] _3180;
    wire _3201;
    wire _3200;
    wire _3202;
    wire [2:0] _3204;
    wire _3210;
    wire [2:0] _3211;
    wire _3224;
    wire [2:0] _3225;
    wire _3252;
    wire [2:0] _3253;
    wire [2:0] _3254;
    wire [2:0] _3303;
    wire [2:0] _3198;
    wire _3304;
    wire [28:0] _3307;
    wire [31:0] _3309;
    wire [47:0] _3313;
    reg [47:0] _3316;
    wire [47:0] _94;
    reg [47:0] _3340;
    wire [2:0] _3333;
    wire [3:0] _2719;
    wire [3:0] _3322;
    wire [3:0] _3323;
    wire [3:0] _3321;
    wire [3:0] _3324;
    wire [3:0] _2369;
    wire _2370;
    wire _2833;
    wire _2834;
    wire _3319;
    wire [3:0] _3325;
    reg [3:0] _3328;
    wire [3:0] _95;
    wire _2720;
    wire _3317;
    wire _97;
    wire _3318;
    wire [2:0] _3334;
    wire [2:0] _98;
    reg [2:0] _3331;
    reg [47:0] _3383;
    wire [4:0] _3595;
    wire _3596;
    wire _3597;
    reg [7:0] _3598;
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
    wire _3416;
    wire _3417;
    reg [7:0] _3418;
    wire [4:0] _3396;
    wire [4:0] _3397;
    wire [4:0] _3391;
    wire [4:0] _3392;
    wire [4:0] _3398;
    reg [4:0] _3401;
    wire [4:0] _101;
    wire _3410;
    wire _3411;
    reg [7:0] _3412;
    wire [4:0] _3405;
    wire [4:0] _3406;
    wire [4:0] _102;
    reg [4:0] _3395;
    reg [7:0] _3599;
    wire [31:0] _3600;
    wire [31:0] _3601;
    wire [31:0] _106;
    reg [31:0] ts_reg;
    wire [1:0] _3603;
    wire [1:0] _3310;
    wire [1:0] _3312;
    reg [1:0] _3604;
    reg _3607;
    reg [1:0] _3610;
    reg _3613;
    wire _3614;
    wire _3615;
    wire _3616;
    wire [7:0] _3767;
    wire [7:0] _3768;
    wire [7:0] _3641;
    wire [7:0] _3640;
    wire [7:0] _3642;
    wire [7:0] _3638;
    wire [7:0] _3637;
    wire [7:0] _3636;
    wire [7:0] _3635;
    reg [7:0] _3639;
    wire [7:0] _3643;
    wire [7:0] _3644;
    wire [7:0] _3633;
    wire [7:0] _3634;
    wire [7:0] _3645;
    wire [7:0] _3685;
    wire [7:0] _3686;
    wire [7:0] _3688;
    wire [7:0] _3690;
    wire [7:0] _116;
    reg [7:0] f_poe;
    wire [7:0] _3769;
    wire [7:0] _119;
    wire [7:0] _6393;
    wire _3764;
    wire _3763;
    wire _3761;
    wire _3762;
    wire _3760;
    wire _3759;
    wire _3758;
    wire [2:0] _3757;
    reg _3765;
    wire _3755;
    wire _3754;
    wire _3752;
    wire _3753;
    wire _3751;
    wire _3750;
    wire _3749;
    wire [2:0] _3748;
    reg _3756;
    wire _3746;
    wire _3745;
    wire _3743;
    wire _3744;
    wire _3742;
    wire _3741;
    wire _3740;
    wire [2:0] _3739;
    reg _3747;
    wire _3737;
    wire _3736;
    wire _3734;
    wire _3735;
    wire _3733;
    wire _3732;
    wire _3731;
    wire [2:0] _3730;
    reg _3738;
    wire _3728;
    wire _3727;
    wire _3725;
    wire _3726;
    wire _3724;
    wire _3723;
    wire _3722;
    wire [2:0] _3721;
    reg _3729;
    wire _3719;
    wire _3718;
    wire _3716;
    wire _3717;
    wire _3715;
    wire _3714;
    wire _3713;
    wire [2:0] _3712;
    reg _3720;
    wire _3710;
    wire _3709;
    wire _3707;
    wire _3708;
    wire _3706;
    wire _3705;
    wire _3704;
    wire [2:0] _3703;
    reg _3711;
    wire _3701;
    wire _3700;
    wire _3698;
    wire _3699;
    wire _3697;
    wire _3696;
    wire [3:0] _6384;
    wire [7:0] _6386;
    wire [5:0] _6380;
    wire [7:0] _6382;
    wire [6:0] _6376;
    wire [7:0] _6378;
    wire _6375;
    wire [7:0] _6379;
    wire _6374;
    wire [7:0] _6383;
    wire _6373;
    wire [7:0] _6387;
    wire [7:0] _6388;
    wire [3:0] _3680;
    wire [7:0] _3682;
    wire [5:0] _3676;
    wire [7:0] _3678;
    wire [6:0] _3672;
    wire [7:0] _3674;
    wire [7:0] _3669;
    wire [7:0] _3668;
    reg [7:0] _3671;
    wire _3661;
    wire [7:0] _3675;
    wire _3660;
    wire [7:0] _3679;
    wire _3659;
    wire [7:0] _3683;
    wire _3646;
    wire f_a_tx_en;
    wire [7:0] _3684;
    wire [7:0] _6371;
    wire [7:0] _6366;
    wire [7:0] _6365;
    wire [7:0] _6367;
    wire [7:0] _6363;
    wire [7:0] _6362;
    wire [7:0] _6361;
    wire [7:0] _6360;
    reg [7:0] _6364;
    wire [7:0] _6368;
    wire [7:0] _6369;
    wire [7:0] _3630;
    wire [7:0] _3629;
    wire [7:0] _3631;
    wire [7:0] _3627;
    wire [7:0] _3626;
    wire [7:0] _3625;
    wire [7:0] _3624;
    reg [7:0] _3628;
    wire [7:0] f_a_mask;
    wire [7:0] _6358;
    wire [7:0] _6359;
    wire [7:0] _6370;
    wire [7:0] _6372;
    wire [7:0] _6389;
    wire _3618;
    wire f_drive;
    wire _3620;
    wire [7:0] _6390;
    wire [6:0] _2497;
    wire _2498;
    wire [6:0] _2495;
    wire _2496;
    wire _2499;
    wire [31:0] _121;
    wire [31:0] _6351;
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
    wire [3:0] _3785;
    wire [3:0] _3787;
    reg [7:0] _3804;
    wire [23:0] _3784;
    wire [31:0] _3805;
    wire _3782;
    wire _3783;
    wire [31:0] _3887;
    wire [31:0] _3777;
    wire [31:0] _3888;
    wire [31:0] _122;
    reg [31:0] _3775;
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
    wire [31:0] _6352;
    wire f_sw_match;
    wire _6354;
    wire _6356;
    wire _6345;
    wire _6346;
    wire _6348;
    wire _6350;
    wire f_sw_last;
    wire _6341;
    wire _124;
    wire _6335;
    wire _6336;
    wire _6337;
    wire _6338;
    wire _6343;
    wire _3771;
    wire [1:0] _6327;
    wire [1:0] _6323;
    wire [1:0] _2696;
    wire _6314;
    wire [1:0] _6316;
    wire _6313;
    wire [1:0] _6318;
    wire _6312;
    wire [1:0] _6320;
    wire [1:0] _6321;
    wire [7:0] _2302;
    wire _2304;
    wire _2295;
    wire [15:0] _2290;
    wire _2291;
    wire _2292;
    wire _2289;
    wire _2293;
    wire _2296;
    wire [3:0] _2286;
    wire _2288;
    wire _2297;
    wire _2284;
    wire _2280;
    wire _2281;
    wire _2278;
    wire _2282;
    wire _2285;
    wire _2276;
    wire [15:0] _2271;
    wire _2272;
    wire _2266;
    wire _2273;
    wire _2264;
    wire _2274;
    wire _2277;
    wire [1:0] _2263;
    reg _2298;
    wire _2262;
    wire _2299;
    wire [15:0] _2247;
    wire _2249;
    wire [16:0] _2242;
    wire [15:0] _2237;
    wire [15:0] _2235;
    wire [15:0] _2234;
    wire _2232;
    wire _2233;
    wire [15:0] _2236;
    wire [15:0] _2238;
    wire [16:0] _2239;
    wire [16:0] _2240;
    reg [16:0] _2243;
    wire _2244;
    wire _2245;
    wire [15:0] _2227;
    wire _2229;
    wire [13:0] _2173;
    wire [16:0] _2220;
    wire [15:0] _2170;
    wire [15:0] _2164;
    wire [15:0] _2163;
    wire _2161;
    wire _2162;
    wire [15:0] _2165;
    wire [15:0] _2171;
    wire [16:0] _2172;
    wire [16:0] _2221;
    reg [16:0] _2224;
    wire [16:0] _2159;
    wire _2225;
    wire _2226;
    wire _2230;
    wire _2246;
    wire [1:0] _2155;
    reg [15:0] _2156;
    wire _2158;
    wire _2250;
    wire [7:0] _2149;
    wire _2151;
    wire _2152;
    wire _2148;
    wire _2153;
    wire [7:0] _2142;
    wire [7:0] _2140;
    wire [7:0] _2141;
    wire [7:0] _2143;
    wire _2145;
    wire _2146;
    wire _2154;
    wire _2251;
    wire _2261;
    wire _2300;
    wire _2301;
    wire _2305;
    wire f_fire3;
    wire [7:0] _1769;
    wire _1771;
    wire _1757;
    wire _1753;
    wire _1754;
    wire _1751;
    wire _1755;
    wire _1758;
    wire [3:0] _1748;
    wire _1750;
    wire _1759;
    wire _1743;
    wire _1739;
    wire _1740;
    wire _1737;
    wire _1741;
    wire _1744;
    wire _1735;
    wire [15:0] _1730;
    wire _1731;
    wire _1725;
    wire _1732;
    wire _1723;
    wire _1733;
    wire _1736;
    wire [1:0] _1722;
    reg _1760;
    wire _1721;
    wire _1761;
    wire [15:0] _1661;
    wire _1663;
    wire [15:0] _1651;
    wire [15:0] _1649;
    wire [15:0] _1648;
    wire _1646;
    wire _1647;
    wire [15:0] _1650;
    wire [15:0] _1652;
    wire [16:0] _1653;
    wire [16:0] _1654;
    reg [16:0] _1657;
    wire _1658;
    wire _1659;
    wire [15:0] _1641;
    wire _1643;
    wire [16:0] _1634;
    wire [15:0] _1386;
    wire [15:0] _1381;
    wire [15:0] _1380;
    wire _1378;
    wire _1379;
    wire [15:0] _1382;
    wire [15:0] _1387;
    wire [16:0] _1388;
    wire [16:0] _1635;
    reg [16:0] _1638;
    wire [16:0] _1373;
    wire _1639;
    wire _1640;
    wire _1644;
    wire _1660;
    wire [1:0] _1360;
    reg [15:0] _1370;
    wire _1372;
    wire _1664;
    wire [7:0] _1354;
    wire _1356;
    wire _1357;
    wire _1340;
    wire _1358;
    wire [7:0] _1333;
    wire [7:0] _1331;
    wire [7:0] _1332;
    wire [7:0] _1334;
    wire _1336;
    wire [127:0] _1314;
    wire _6302;
    wire [127:0] _6303;
    wire [2:0] _6294;
    wire [2:0] _6296;
    wire [2:0] _6290;
    wire _6285;
    wire [2:0] _6287;
    wire [7:0] _2687;
    wire _2689;
    wire _2690;
    wire _2685;
    wire _2686;
    wire f_unexp_now;
    wire _3892;
    wire _3893;
    wire _3895;
    wire _3896;
    wire _3891;
    wire _3889;
    wire _3897;
    wire _125;
    reg _2682;
    wire _2683;
    wire [15:0] _6279;
    wire [15:0] _6275;
    wire [15:0] _6276;
    wire _6272;
    wire _6273;
    wire _6274;
    wire [15:0] _6277;
    wire _6269;
    wire _1303;
    wire _1307;
    wire _1301;
    wire _1308;
    wire _1296;
    wire _4073;
    wire _4074;
    wire _4050;
    wire _4075;
    wire [5:0] _1294;
    wire [5:0] _127;
    wire [7:0] _2134;
    wire _2136;
    wire _2127;
    wire _2123;
    wire _2124;
    wire _2121;
    wire _2125;
    wire _2128;
    wire [3:0] _2118;
    wire _2120;
    wire _2129;
    wire _2116;
    wire _2112;
    wire _2113;
    wire _2110;
    wire _2114;
    wire _2117;
    wire _2108;
    wire [15:0] _2103;
    wire _2104;
    wire _2098;
    wire _2105;
    wire _2096;
    wire _2106;
    wire _2109;
    wire [1:0] _2095;
    reg _2130;
    wire _2094;
    wire _2131;
    wire [15:0] _2079;
    wire _2081;
    wire [15:0] _2069;
    wire [15:0] _2067;
    wire [15:0] _2066;
    wire _2064;
    wire _2065;
    wire [15:0] _2068;
    wire [15:0] _2070;
    wire [16:0] _2071;
    wire [16:0] _2072;
    reg [16:0] _2075;
    wire _2076;
    wire _2077;
    wire [15:0] _2059;
    wire _2061;
    wire [16:0] _2052;
    wire [15:0] _2002;
    wire [15:0] _1997;
    wire [15:0] _1996;
    wire _1994;
    wire _1995;
    wire [15:0] _1998;
    wire [15:0] _2003;
    wire [16:0] _2004;
    wire [16:0] _2053;
    reg [16:0] _2056;
    wire [16:0] _1992;
    wire _2057;
    wire _2058;
    wire _2062;
    wire _2078;
    wire [1:0] _1988;
    reg [15:0] _1989;
    wire _1991;
    wire _2082;
    wire [7:0] _1982;
    wire _1984;
    wire _1985;
    wire _1981;
    wire _1986;
    wire [7:0] _1975;
    wire [7:0] _1973;
    wire [7:0] _1974;
    wire [7:0] _1976;
    wire _1978;
    wire _1979;
    wire _1987;
    wire _2083;
    wire _2093;
    wire _2132;
    wire _2133;
    wire _2137;
    wire f_fire2;
    wire [1:0] _2311;
    wire _1803;
    wire [7:0] _1793;
    wire [7:0] _1787;
    wire [7:0] _1781;
    wire [7:0] _1775;
    wire [7:0] _1776;
    wire [7:0] _1782;
    wire [7:0] _1788;
    wire [7:0] f_relevant;
    wire [7:0] _1795;
    wire _1797;
    wire _1798;
    wire f_amb_now;
    wire _1800;
    wire _1804;
    wire [7:0] _1767;
    wire [7:0] _3902;
    wire [7:0] _3903;
    wire _3899;
    wire [7:0] _3901;
    wire _3898;
    wire [7:0] _3904;
    wire [7:0] _3906;
    wire [7:0] _128;
    reg [7:0] _1766;
    wire [7:0] f_multi_eff;
    wire [7:0] _1967;
    wire _1969;
    wire _1960;
    wire _1956;
    wire _1957;
    wire _1954;
    wire _1958;
    wire _1961;
    wire [15:0] _1746;
    wire _3911;
    wire _3910;
    wire _3912;
    wire _3909;
    wire _3913;
    wire _3908;
    wire _3914;
    wire [14:0] _3907;
    wire [15:0] _3915;
    wire [15:0] _129;
    reg [15:0] _1747;
    wire [3:0] _1951;
    wire _1953;
    wire _1962;
    wire _1949;
    wire _1945;
    wire _1946;
    wire _1943;
    wire _1947;
    wire _1950;
    wire _1941;
    wire [15:0] _1936;
    wire _1937;
    wire _1931;
    wire _1938;
    wire _1929;
    wire _1939;
    wire _1942;
    wire [1:0] _1928;
    reg _1963;
    wire [1:0] _131;
    wire [1:0] _3916;
    wire [1:0] _132;
    reg [1:0] _1718;
    wire _1720;
    wire _1927;
    wire _1964;
    wire [15:0] _1912;
    wire _1914;
    wire [15:0] _1902;
    wire [15:0] _1900;
    wire [15:0] _1899;
    wire _1897;
    wire _1898;
    wire [15:0] _1901;
    wire [15:0] _1903;
    wire [16:0] _1904;
    wire [16:0] _1905;
    reg [16:0] _1908;
    wire _1909;
    wire _1910;
    wire [15:0] _1892;
    wire _1894;
    wire [16:0] _1885;
    wire [15:0] _1835;
    wire [15:0] _1830;
    wire [15:0] _1829;
    wire _1827;
    wire _1828;
    wire [15:0] _1831;
    wire [15:0] _1836;
    wire [16:0] _1837;
    wire [16:0] _1886;
    reg [16:0] _1889;
    wire [16:0] _1825;
    wire _1890;
    wire _1891;
    wire _1895;
    wire _1911;
    wire [15:0] _3939;
    wire [15:0] _3933;
    wire _3929;
    wire _3930;
    wire _3931;
    wire [15:0] _3934;
    wire _3926;
    wire _3927;
    wire [15:0] _3940;
    wire [15:0] _3942;
    wire [15:0] _133;
    reg [15:0] _1369;
    wire _2211;
    wire [2:0] _2213;
    wire _2208;
    wire [2:0] _2210;
    wire _2214;
    wire [2:0] _2215;
    wire _2203;
    wire [2:0] _2205;
    wire _2200;
    wire [2:0] _2202;
    wire _2206;
    wire [2:0] _2207;
    wire _2216;
    wire [2:0] _2217;
    wire _2193;
    wire [2:0] _2195;
    wire _2190;
    wire [2:0] _2192;
    wire _2196;
    wire [2:0] _2197;
    wire _2185;
    wire [2:0] _2187;
    wire [1:0] _3943;
    wire _3945;
    wire _3946;
    wire [127:0] _3947;
    wire [127:0] _134;
    reg [127:0] f_shadow3;
    wire [127:0] _2169;
    wire [7:0] _2180;
    wire [7:0] _2178;
    wire [7:0] _2177;
    wire _2175;
    wire _2176;
    wire [7:0] _2179;
    wire [7:0] _2181;
    wire _2182;
    wire [2:0] _2184;
    wire _2188;
    wire [2:0] _2189;
    wire _2198;
    wire [2:0] _2199;
    wire _2218;
    wire [2:0] _2219;
    reg [2:0] f_adjage3;
    wire _2043;
    wire [2:0] _2045;
    wire _2040;
    wire [2:0] _2042;
    wire _2046;
    wire [2:0] _2047;
    wire _2035;
    wire [2:0] _2037;
    wire _2032;
    wire [2:0] _2034;
    wire _2038;
    wire [2:0] _2039;
    wire _2048;
    wire [2:0] _2049;
    wire _2025;
    wire [2:0] _2027;
    wire _2022;
    wire [2:0] _2024;
    wire _2028;
    wire [2:0] _2029;
    wire _2017;
    wire [2:0] _2019;
    wire [7:0] _2012;
    wire [7:0] _2010;
    wire [1:0] _3948;
    wire _3950;
    wire _3951;
    wire [127:0] _3952;
    wire [127:0] _135;
    reg [127:0] f_shadow2;
    wire _3955;
    wire [127:0] _3956;
    wire [127:0] _3957;
    wire _3953;
    wire [127:0] _3958;
    wire [127:0] _136;
    reg [127:0] _1318;
    wire [7:0] _2009;
    wire _2007;
    wire _2008;
    wire [7:0] _2011;
    wire [7:0] _2013;
    wire _2014;
    wire [2:0] _2016;
    wire _2020;
    wire [2:0] _2021;
    wire _2030;
    wire [2:0] _2031;
    wire _2050;
    wire [2:0] _2051;
    reg [2:0] f_adjage2;
    wire _1876;
    wire [2:0] _1878;
    wire _1873;
    wire [2:0] _1875;
    wire _1879;
    wire [2:0] _1880;
    wire _1868;
    wire [2:0] _1870;
    wire _1865;
    wire [2:0] _1867;
    wire _1871;
    wire [2:0] _1872;
    wire _1881;
    wire [2:0] _1882;
    wire _1858;
    wire [2:0] _1860;
    wire _1855;
    wire [2:0] _1857;
    wire _1861;
    wire [2:0] _1862;
    wire _1850;
    wire [2:0] _1852;
    wire [7:0] _1845;
    wire [7:0] _1843;
    wire [1:0] _3959;
    wire _3961;
    wire _3962;
    wire [127:0] _3963;
    wire [127:0] _137;
    reg [127:0] f_shadow1;
    wire _3966;
    wire [127:0] _3967;
    wire [127:0] _3968;
    wire _3964;
    wire [127:0] _3969;
    wire [127:0] _138;
    reg [127:0] _1321;
    wire [7:0] _1842;
    wire _1840;
    wire _1841;
    wire [7:0] _1844;
    wire [7:0] _1846;
    wire _1847;
    wire [2:0] _1849;
    wire _1853;
    wire [2:0] _1854;
    wire _1863;
    wire [2:0] _1864;
    wire _1883;
    wire [2:0] _1884;
    reg [2:0] f_adjage1;
    wire [2:0] _1624;
    wire [2:0] _1621;
    wire _3971;
    wire [2:0] _3973;
    wire _3970;
    wire [2:0] _3974;
    wire [2:0] _139;
    reg [2:0] f_tage0;
    wire _1616;
    wire _1617;
    wire _1611;
    wire _1618;
    wire _1619;
    wire [2:0] _1622;
    wire _1608;
    wire _1609;
    wire _1607;
    wire _1610;
    wire [2:0] _1625;
    wire _1604;
    wire _1605;
    wire [2:0] _1626;
    wire _1602;
    wire [2:0] _1627;
    wire [2:0] _1598;
    wire [2:0] _1595;
    wire _3976;
    wire [2:0] _3978;
    wire _3975;
    wire [2:0] _3979;
    wire [2:0] _140;
    reg [2:0] f_tage1;
    wire _1590;
    wire _1591;
    wire _1585;
    wire _1592;
    wire _1593;
    wire [2:0] _1596;
    wire _1582;
    wire _1583;
    wire _1581;
    wire _1584;
    wire [2:0] _1599;
    wire _1578;
    wire _1579;
    wire [2:0] _1600;
    wire _1576;
    wire [2:0] _1601;
    wire _1628;
    wire [2:0] _1629;
    wire [2:0] _1570;
    wire [2:0] _1567;
    wire _3981;
    wire [2:0] _3983;
    wire _3980;
    wire [2:0] _3984;
    wire [2:0] _141;
    reg [2:0] f_tage2;
    wire _1562;
    wire _1563;
    wire _1557;
    wire _1564;
    wire _1565;
    wire [2:0] _1568;
    wire _1554;
    wire _1555;
    wire _1553;
    wire _1556;
    wire [2:0] _1571;
    wire _1550;
    wire _1551;
    wire [2:0] _1572;
    wire _1548;
    wire [2:0] _1573;
    wire [2:0] _1544;
    wire [2:0] _1541;
    wire _3986;
    wire [2:0] _3988;
    wire _3985;
    wire [2:0] _3989;
    wire [2:0] _142;
    reg [2:0] f_tage3;
    wire _1536;
    wire _1537;
    wire _1531;
    wire _1538;
    wire _1539;
    wire [2:0] _1542;
    wire _1528;
    wire _1529;
    wire _1527;
    wire _1530;
    wire [2:0] _1545;
    wire _1524;
    wire _1525;
    wire [2:0] _1546;
    wire _1522;
    wire [2:0] _1547;
    wire _1574;
    wire [2:0] _1575;
    wire _1630;
    wire [2:0] _1631;
    wire [2:0] _1514;
    wire [2:0] _1511;
    wire _3991;
    wire [2:0] _3993;
    wire _3990;
    wire [2:0] _3994;
    wire [2:0] _143;
    reg [2:0] f_tage4;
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
    wire [2:0] _1488;
    wire [2:0] _1485;
    wire _3996;
    wire [2:0] _3998;
    wire _3995;
    wire [2:0] _3999;
    wire [2:0] _144;
    reg [2:0] f_tage5;
    wire _1480;
    wire _1481;
    wire _1475;
    wire _1482;
    wire _1483;
    wire [2:0] _1486;
    wire _1472;
    wire _1473;
    wire _1471;
    wire _1474;
    wire [2:0] _1489;
    wire _1468;
    wire _1469;
    wire [2:0] _1490;
    wire _1466;
    wire [2:0] _1491;
    wire _1518;
    wire [2:0] _1519;
    wire [2:0] _1460;
    wire [2:0] _1457;
    wire _4001;
    wire [2:0] _4003;
    wire _4000;
    wire [2:0] _4004;
    wire [2:0] _145;
    reg [2:0] f_tage6;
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
    wire [2:0] _1434;
    wire [2:0] _1431;
    wire _4006;
    wire [2:0] _4008;
    wire _4005;
    wire [2:0] _4009;
    wire [2:0] _146;
    reg [2:0] f_tage7;
    wire _1412;
    wire _1413;
    wire _1407;
    wire _1414;
    wire _1429;
    wire [2:0] _1432;
    wire _1404;
    wire _1405;
    wire _1403;
    wire _1406;
    wire [2:0] _1435;
    wire _1400;
    wire _1401;
    wire [2:0] _1436;
    wire [7:0] _1396;
    wire [7:0] _1394;
    wire [63:0] _4016;
    wire [63:0] _4015;
    wire [63:0] _4017;
    wire [63:0] _4014;
    wire [127:0] _4018;
    wire _4012;
    wire [127:0] _4013;
    wire [127:0] _4019;
    wire _4010;
    wire [127:0] _4020;
    wire [127:0] _147;
    reg [127:0] _1324;
    wire [7:0] _1393;
    wire _1391;
    wire _1392;
    wire [7:0] _1395;
    wire [7:0] _1397;
    wire _1398;
    wire [2:0] _1437;
    wire _1464;
    wire [2:0] _1465;
    wire _1520;
    wire [2:0] _1521;
    wire _1632;
    wire [2:0] _1633;
    reg [2:0] f_adjage0;
    reg [2:0] _3936;
    wire [2:0] _3938;
    wire [15:0] _6223;
    wire [15:0] _6220;
    wire _6216;
    wire _6217;
    wire [8:0] _1426;
    wire _1427;
    wire [5:0] _1424;
    wire [5:0] _1423;
    wire _1425;
    wire [8:0] _1418;
    wire [8:0] _4021;
    wire [8:0] _4022;
    wire [8:0] _4024;
    wire [8:0] _148;
    reg [8:0] _1419;
    wire [2:0] _1420;
    wire _1422;
    wire [1:0] _1416;
    reg f_tick;
    wire _6218;
    wire [15:0] _6221;
    wire [2:0] _4078;
    wire [2:0] _4079;
    wire [2:0] _4081;
    wire [2:0] _4082;
    wire [2:0] _149;
    reg [2:0] f_pf_got;
    wire [1:0] _6208;
    wire _6210;
    wire _6197;
    wire _5246;
    wire _5247;
    wire _5241;
    wire _5235;
    wire _5236;
    wire _5212;
    wire _5213;
    wire _6193;
    wire _6191;
    wire _4200;
    wire _4195;
    wire _6173;
    wire _6174;
    wire _6175;
    wire [1:0] _6178;
    wire _6166;
    wire _6167;
    wire _6168;
    wire _6169;
    wire [1:0] _6171;
    wire [2:0] _6152;
    wire [2:0] _6149;
    wire _6145;
    wire _6143;
    wire _6144;
    wire _6146;
    wire [2:0] _6150;
    wire _6141;
    wire [2:0] _6153;
    wire _6154;
    wire [2:0] _6135;
    wire _6131;
    wire _6129;
    wire _6130;
    wire _6132;
    wire [2:0] _6136;
    wire _6127;
    wire [2:0] _6138;
    wire _6139;
    wire _6155;
    wire _6156;
    wire _6157;
    wire [5:0] _6122;
    wire _6123;
    wire _6121;
    wire _6124;
    wire [15:0] _6116;
    wire _6117;
    wire _6114;
    wire _6118;
    wire _6112;
    wire _6113;
    wire _6119;
    wire _6125;
    wire _6158;
    wire [1:0] _6160;
    wire [1:0] _6162;
    wire [1:0] _6108;
    wire _6102;
    wire [1:0] _6104;
    wire [1:0] _6106;
    wire [1:0] _6109;
    wire [1:0] _6111;
    wire _673;
    wire _670;
    wire [13:0] _661;
    wire [15:0] _662;
    wire [14:0] _658;
    wire [15:0] _659;
    wire [15:0] _663;
    wire [14:0] _655;
    wire [15:0] _656;
    wire _653;
    wire [15:0] _664;
    reg [15:0] _667;
    wire _668;
    wire _652;
    wire _669;
    wire _644;
    wire [17:0] _621;
    wire [18:0] _617;
    wire [18:0] _615;
    reg [18:0] _618;
    wire _619;
    wire _620;
    wire [18:0] _622;
    wire [17:0] _613;
    wire _611;
    wire _612;
    wire [18:0] _614;
    wire _623;
    wire [17:0] _608;
    wire _603;
    wire _602;
    wire _604;
    wire [16:0] _598;
    wire _591;
    wire [1:0] _592;
    wire [3:0] _593;
    wire [7:0] _594;
    wire [15:0] _595;
    wire [16:0] _596;
    wire [16:0] _589;
    wire [16:0] _597;
    wire _581;
    wire _6098;
    wire _6095;
    wire _6096;
    wire _6097;
    wire _647;
    wire _648;
    wire [15:0] _588;
    wire [15:0] _6081;
    wire [15:0] _6082;
    wire [15:0] _6083;
    wire [15:0] _6085;
    wire [15:0] _6087;
    wire _4114;
    wire [16:0] _4106;
    reg [16:0] _4109;
    wire [16:0] _4101;
    wire [16:0] _4100;
    wire [16:0] _4102;
    reg [16:0] _4105;
    wire [7:0] _151;
    wire [8:0] _4118;
    wire [7:0] _4120;
    wire [7:0] _4121;
    wire [7:0] _4122;
    wire [7:0] _4124;
    wire [7:0] _152;
    reg [7:0] _4091;
    wire [8:0] _4117;
    wire [8:0] _4119;
    wire _4125;
    wire _4126;
    wire _4127;
    wire _4129;
    wire _153;
    reg g_extra;
    wire [16:0] _4110;
    wire [16:0] _4096;
    wire _4111;
    wire _4094;
    wire _4093;
    wire _4095;
    wire _4112;
    wire _4115;
    wire _4092;
    wire _4116;
    wire [15:0] _6089;
    wire _4087;
    wire _6078;
    wire _6071;
    wire _2434;
    wire _2427;
    wire [2:0] _155;
    wire [2:0] _6060;
    wire [2:0] _6061;
    wire [2:0] _6056;
    wire _6052;
    wire _6050;
    wire _6051;
    wire _6053;
    wire [2:0] _6057;
    wire _6048;
    wire [2:0] _6062;
    wire [2:0] _6063;
    wire [2:0] _6042;
    wire [2:0] _6043;
    wire [2:0] _6038;
    wire _6034;
    wire _6032;
    wire _6033;
    wire _6035;
    wire [2:0] _6039;
    wire _6030;
    wire [2:0] _6044;
    wire [7:0] _4148;
    wire [7:0] _4149;
    wire [7:0] _156;
    reg [7:0] g_lim;
    wire [15:0] _1045;
    wire [15:0] _158;
    wire [3:0] _4140;
    wire [3:0] _160;
    wire _4141;
    wire [3:0] _4142;
    wire [7:0] _4144;
    wire [7:0] _4135;
    wire [7:0] _4145;
    wire [15:0] _4146;
    wire _4147;
    wire _4170;
    wire [5:0] _4156;
    wire _4157;
    wire [9:0] _4152;
    wire _4154;
    wire _4150;
    wire _162;
    wire _4151;
    wire _4155;
    wire _4158;
    wire _4160;
    wire _4161;
    wire _4162;
    wire _4163;
    wire _4164;
    wire _4166;
    wire _4168;
    wire _163;
    reg g_len_cap;
    wire _4171;
    wire _4173;
    wire _164;
    reg g_len_known;
    wire [15:0] _1046;
    wire [15:0] _6022;
    wire [15:0] _6023;
    wire [15:0] _6024;
    wire _5997;
    wire _5002;
    wire _5001;
    wire _5000;
    wire _4999;
    wire _4998;
    wire _4997;
    wire _4996;
    wire _4992;
    wire _4991;
    wire _4990;
    wire _4989;
    wire _4988;
    wire _4987;
    wire _4986;
    wire _4207;
    wire _4209;
    wire _4211;
    wire _165;
    reg _4199;
    wire [7:0] _4215;
    wire [7:0] _166;
    reg [7:0] _4214;
    wire [7:0] _167;
    wire _4979;
    wire _4980;
    wire [7:0] _4981;
    wire _168;
    wire _2432;
    wire [5:0] _5898;
    wire [5:0] _5896;
    wire [5:0] _5899;
    wire [5:0] _1117;
    wire _1118;
    wire _4240;
    wire _4237;
    wire _170;
    wire _4238;
    wire _5892;
    wire _1228;
    wire _1229;
    wire _1222;
    wire [2:0] _1216;
    wire _1211;
    wire g_tx_bit;
    wire _1212;
    wire _1213;
    wire _1214;
    wire [2:0] _1217;
    wire _1219;
    wire _1220;
    wire _1185;
    wire _1221;
    wire _1223;
    reg _1226;
    wire _1178;
    wire [5:0] _1169;
    wire _1170;
    wire _1171;
    wire [9:0] _1165;
    wire _1167;
    wire _1168;
    wire _1172;
    wire _5880;
    wire _5881;
    wire _5882;
    wire [1:0] _5885;
    wire _5873;
    wire _5874;
    wire _5875;
    wire _5876;
    wire [1:0] _5878;
    wire [2:0] _5859;
    wire [2:0] _5856;
    wire _5852;
    wire _5850;
    wire _5851;
    wire _5853;
    wire [2:0] _5857;
    wire _5848;
    wire [2:0] _5860;
    wire _5861;
    wire [2:0] _5842;
    wire _5838;
    wire _5836;
    wire _5837;
    wire _5839;
    wire [2:0] _5843;
    wire _5834;
    wire [2:0] _5845;
    wire _5846;
    wire _5862;
    wire _5863;
    wire _5864;
    wire _5830;
    wire _5828;
    wire _5831;
    wire [15:0] _5823;
    wire _5824;
    wire _5821;
    wire _5825;
    wire _5819;
    wire _5820;
    wire _5826;
    wire _5832;
    wire _5865;
    wire [1:0] _5867;
    wire [1:0] _5869;
    wire [1:0] _5815;
    wire _5809;
    wire [1:0] _5811;
    wire [1:0] _5813;
    wire [1:0] _5816;
    wire _4462;
    wire _4463;
    wire _171;
    reg _4218;
    wire _4475;
    wire _4473;
    wire _4474;
    reg _4476;
    wire _4477;
    wire _4478;
    wire _4470;
    wire _4467;
    wire _4464;
    wire _4465;
    wire _4468;
    wire _4469;
    wire _4471;
    wire _4479;
    wire _4481;
    wire _4483;
    wire _4485;
    wire _4487;
    wire _172;
    reg f_lane1_out;
    wire _960;
    wire _961;
    wire _924;
    wire _921;
    wire [13:0] _912;
    wire [15:0] _913;
    wire [14:0] _909;
    wire [15:0] _910;
    wire [15:0] _914;
    wire [14:0] _906;
    wire [15:0] _907;
    wire _904;
    wire [15:0] _915;
    reg [15:0] _918;
    wire _919;
    wire _903;
    wire _920;
    wire _895;
    wire [17:0] _872;
    wire [18:0] _866;
    reg [18:0] _869;
    wire _870;
    wire _871;
    wire [18:0] _873;
    wire [17:0] _864;
    wire _862;
    wire _863;
    wire [18:0] _865;
    wire _874;
    wire [17:0] _859;
    wire _854;
    wire _853;
    wire _855;
    wire [16:0] _849;
    wire _842;
    wire [1:0] _843;
    wire [3:0] _844;
    wire [7:0] _845;
    wire [15:0] _846;
    wire [16:0] _847;
    wire [16:0] _840;
    wire [16:0] _848;
    wire _833;
    wire _5805;
    wire _5802;
    wire _5803;
    wire _5804;
    wire _898;
    wire _899;
    wire [15:0] _839;
    wire [15:0] _5788;
    wire [15:0] _5789;
    wire [15:0] _5790;
    wire [15:0] _5792;
    wire [15:0] _5794;
    wire _4519;
    wire [16:0] _4511;
    reg [16:0] _4514;
    wire [16:0] _4505;
    wire [16:0] _4507;
    reg [16:0] _4510;
    wire [7:0] _174;
    wire [8:0] _4523;
    wire [7:0] _4525;
    wire [7:0] _4526;
    wire [7:0] _4527;
    wire [7:0] _4529;
    wire [7:0] _175;
    reg [7:0] _4496;
    wire [8:0] _4522;
    wire [8:0] _4524;
    wire _4530;
    wire _4531;
    wire _4532;
    wire _4534;
    wire _176;
    reg g_extra_0;
    wire [16:0] _4515;
    wire [16:0] _4501;
    wire _4516;
    wire _4499;
    wire _4498;
    wire _4500;
    wire _4517;
    wire _4520;
    wire _4497;
    wire _4521;
    wire [15:0] _5796;
    wire _4492;
    wire _5785;
    wire _5778;
    wire _2450;
    wire _2443;
    wire [2:0] _178;
    wire [2:0] _5767;
    wire [2:0] _5768;
    wire [2:0] _5763;
    wire _5759;
    wire _5757;
    wire _5758;
    wire _5760;
    wire [2:0] _5764;
    wire _5755;
    wire [2:0] _5769;
    wire [2:0] _5770;
    wire [2:0] _5749;
    wire [2:0] _5750;
    wire [2:0] _5745;
    wire _5741;
    wire _5739;
    wire _5740;
    wire _5742;
    wire [2:0] _5746;
    wire _5737;
    wire [2:0] _5751;
    wire [7:0] _4553;
    wire [7:0] _4554;
    wire [7:0] _179;
    reg [7:0] g_lim_0;
    wire [15:0] _1161;
    wire [15:0] _181;
    wire [3:0] _4545;
    wire [3:0] _183;
    wire _4546;
    wire [3:0] _4547;
    wire [7:0] _4549;
    wire [5:0] _185;
    wire [7:0] _4540;
    wire [7:0] _4550;
    wire [15:0] _4551;
    wire _4552;
    wire _4575;
    wire [5:0] _4561;
    wire _4562;
    wire [9:0] _4557;
    wire _4559;
    wire _4555;
    wire _187;
    wire _4556;
    wire _4560;
    wire _4563;
    wire _4565;
    wire _4566;
    wire _4567;
    wire _4568;
    wire _4569;
    wire _4571;
    wire _4573;
    wire _188;
    reg g_len_cap_0;
    wire _4576;
    wire _4578;
    wire _189;
    reg g_len_known_0;
    wire [15:0] _1162;
    wire [15:0] _5729;
    wire [15:0] _5730;
    wire [15:0] _5731;
    wire _5704;
    wire _4458;
    wire _4457;
    wire _4456;
    wire _4455;
    wire _4454;
    wire _4453;
    wire _4452;
    wire _4448;
    wire _4447;
    wire _4446;
    wire _4445;
    wire _4444;
    wire _4443;
    wire _4442;
    wire [7:0] _500;
    wire [7:0] _499;
    wire [7:0] _498;
    wire [7:0] _497;
    wire [7:0] _496;
    wire [7:0] _495;
    wire [7:0] _494;
    wire [7:0] _493;
    wire [7:0] _492;
    wire [7:0] _491;
    wire [7:0] _490;
    wire [7:0] _489;
    wire [7:0] _488;
    wire [7:0] _487;
    wire [7:0] _486;
    wire _5372;
    wire _5380;
    wire _5371;
    wire _5381;
    wire _5382;
    wire _5366;
    wire [127:0] _191;
    wire [7:0] _5362;
    wire [3:0] _5359;
    wire _5361;
    wire [7:0] _5363;
    wire [7:0] _5357;
    wire [3:0] _5354;
    wire _5356;
    wire [7:0] _5358;
    wire [7:0] _5352;
    wire [3:0] _5350;
    wire [3:0] _5349;
    wire _5351;
    wire [7:0] _5353;
    wire [7:0] _5347;
    wire [3:0] _5345;
    wire [3:0] _5344;
    wire _5346;
    wire [7:0] _5348;
    wire [7:0] _5342;
    wire [3:0] _5340;
    wire [3:0] _5339;
    wire _5341;
    wire [7:0] _5343;
    wire [7:0] _5337;
    wire [3:0] _5335;
    wire [3:0] _5334;
    wire _5336;
    wire [7:0] _5338;
    wire [7:0] _5332;
    wire [3:0] _5330;
    wire [3:0] _5329;
    wire _5331;
    wire [7:0] _5333;
    wire [7:0] _5327;
    wire [3:0] _5325;
    wire [3:0] _5324;
    wire _5326;
    wire [7:0] _5328;
    wire [7:0] _5322;
    wire [3:0] _5319;
    wire _5321;
    wire [7:0] _5323;
    wire [7:0] _5317;
    wire [3:0] _5315;
    wire [3:0] _5314;
    wire _5316;
    wire [7:0] _5318;
    wire [7:0] _5312;
    wire [3:0] _5310;
    wire [3:0] _5309;
    wire _5311;
    wire [7:0] _5313;
    wire [7:0] _5307;
    wire [3:0] _5305;
    wire [3:0] _5304;
    wire _5306;
    wire [7:0] _5308;
    wire [7:0] _5302;
    wire [3:0] _5300;
    wire [3:0] _5299;
    wire _5301;
    wire [7:0] _5303;
    wire [7:0] _5297;
    wire [3:0] _5295;
    wire [3:0] _5294;
    wire _5296;
    wire [7:0] _5298;
    wire [7:0] _5292;
    wire [3:0] _5290;
    wire [3:0] _5289;
    wire _5291;
    wire [7:0] _5293;
    wire [7:0] _193;
    wire [7:0] _4586;
    wire [7:0] _194;
    reg [7:0] _4585;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4590;
    wire [7:0] _196;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4597;
    wire [7:0] _198;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5287;
    wire [7:0] _5286;
    wire [3:0] _5284;
    wire [3:0] _5283;
    wire _5285;
    wire [7:0] _5288;
    wire [127:0] _5364;
    wire [127:0] _5365;
    reg [127:0] _5367[0:255];
    wire [1:0] _5279;
    wire [1:0] _5278;
    wire [1:0] f_beat;
    wire [7:0] _5281;
    wire [12:0] _4600;
    wire [12:0] _4601;
    wire [12:0] _4599;
    wire [12:0] _4602;
    wire [12:0] _199;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5276;
    wire [7:0] _201;
    wire [1:0] _5272;
    wire [5:0] _4069;
    wire [5:0] _4068;
    wire [5:0] _4070;
    wire _4066;
    wire _4065;
    wire _4067;
    wire [5:0] _4071;
    wire [5:0] _4062;
    wire [5:0] _4061;
    wire [5:0] _4063;
    wire _4059;
    wire _4058;
    wire _4060;
    wire [5:0] _4064;
    wire _2255;
    wire _2254;
    wire _2256;
    wire _2257;
    wire _2258;
    wire [3:0] _2252;
    reg _2259;
    wire _2260;
    wire [5:0] _4044;
    wire _4045;
    wire _4046;
    wire f_valid3;
    wire _4047;
    wire _4056;
    wire _2087;
    wire _2086;
    wire _2088;
    wire _2089;
    wire _2090;
    wire [3:0] _2084;
    reg _2091;
    wire _2092;
    wire [5:0] _4039;
    wire _4040;
    wire _4041;
    wire f_valid2;
    wire _4042;
    wire _4054;
    wire _1920;
    wire _1919;
    wire _1921;
    wire _1922;
    wire _1923;
    wire [3:0] _1917;
    reg _1924;
    wire _1925;
    wire [5:0] _4034;
    wire _4035;
    wire _4036;
    wire _4037;
    wire _4052;
    wire _4606;
    wire _4604;
    wire _4607;
    wire _4609;
    wire _4611;
    wire _202;
    reg _1020;
    wire [7:0] _4901;
    wire _4902;
    wire [7:0] _4867;
    wire [7:0] _4868;
    wire [15:0] _4869;
    wire [15:0] _4863;
    wire [14:0] _4861;
    wire [15:0] _4862;
    wire [15:0] _4864;
    wire [14:0] _4858;
    wire [15:0] _4859;
    wire [14:0] _4851;
    wire [15:0] _4852;
    wire [15:0] _4854;
    wire [14:0] _4848;
    wire [15:0] _4849;
    wire [14:0] _4841;
    wire [15:0] _4842;
    wire [15:0] _4844;
    wire [14:0] _4838;
    wire [15:0] _4839;
    wire [14:0] _4831;
    wire [15:0] _4832;
    wire [15:0] _4834;
    wire [14:0] _4828;
    wire [15:0] _4829;
    wire [14:0] _4821;
    wire [15:0] _4822;
    wire [15:0] _4824;
    wire [14:0] _4818;
    wire [15:0] _4819;
    wire [14:0] _4811;
    wire [15:0] _4812;
    wire [15:0] _4814;
    wire [14:0] _4808;
    wire [15:0] _4809;
    wire [14:0] _4801;
    wire [15:0] _4802;
    wire [15:0] _4804;
    wire [14:0] _4798;
    wire [15:0] _4799;
    wire [14:0] _4791;
    wire [15:0] _4792;
    wire [15:0] _4794;
    wire [14:0] _4788;
    wire [15:0] _4789;
    wire [15:0] _4784;
    wire [15:0] _4785;
    wire _4786;
    wire [15:0] _4795;
    wire _4796;
    wire [15:0] _4805;
    wire _4806;
    wire [15:0] _4815;
    wire _4816;
    wire [15:0] _4825;
    wire _4826;
    wire [15:0] _4835;
    wire _4836;
    wire [15:0] _4845;
    wire _4846;
    wire [15:0] _4855;
    wire _4856;
    wire [15:0] _4865;
    wire [7:0] _4779;
    wire [6:0] _4776;
    wire [7:0] _4778;
    wire [7:0] _4780;
    wire [6:0] _4773;
    wire [7:0] _4775;
    wire [6:0] _4766;
    wire [7:0] _4768;
    wire [7:0] _4770;
    wire [6:0] _4763;
    wire [7:0] _4765;
    wire [6:0] _4756;
    wire [7:0] _4758;
    wire [7:0] _4760;
    wire [6:0] _4753;
    wire [7:0] _4755;
    wire [6:0] _4746;
    wire [7:0] _4748;
    wire [7:0] _4750;
    wire [6:0] _4743;
    wire [7:0] _4745;
    wire [6:0] _4736;
    wire [7:0] _4738;
    wire [7:0] _4740;
    wire [6:0] _4733;
    wire [7:0] _4735;
    wire [6:0] _4726;
    wire [7:0] _4728;
    wire [7:0] _4730;
    wire [6:0] _4723;
    wire [7:0] _4725;
    wire [6:0] _4716;
    wire [7:0] _4718;
    wire [7:0] _4720;
    wire [6:0] _4713;
    wire [7:0] _4715;
    wire [6:0] _4706;
    wire [7:0] _4708;
    wire [7:0] _4710;
    wire [6:0] _4703;
    wire [7:0] _4705;
    reg [7:0] _4699;
    wire _4633;
    wire [7:0] _4700;
    wire [7:0] _4632;
    wire [7:0] _4701;
    wire _4702;
    wire [7:0] _4711;
    wire _4712;
    wire [7:0] _4721;
    wire _4722;
    wire [7:0] _4731;
    wire _4732;
    wire [7:0] _4741;
    wire _4742;
    wire [7:0] _4751;
    wire _4752;
    wire [7:0] _4761;
    wire _4762;
    wire [7:0] _4771;
    wire _4772;
    wire [7:0] _4781;
    wire [15:0] _4782;
    wire _4626;
    wire [15:0] _4629;
    wire _4873;
    wire [15:0] _4875;
    wire [15:0] _4871;
    wire [15:0] _4876;
    wire [15:0] _203;
    reg [15:0] _465;
    wire _4892;
    wire _4888;
    wire _4886;
    wire _4887;
    wire _4889;
    wire _4884;
    wire _4890;
    wire _4894;
    wire _4896;
    wire _204;
    reg _4624;
    wire [15:0] _4630;
    reg [15:0] _4870;
    wire _4900;
    wire _4898;
    wire _4903;
    wire _4617;
    reg _4620;
    wire _4616;
    wire _4621;
    wire _4904;
    wire [1:0] _4612;
    wire _4614;
    wire _4615;
    wire _4906;
    wire _205;
    reg _1711;
    wire [15:0] _4909;
    wire [15:0] _4910;
    wire [15:0] _4911;
    wire [15:0] _4913;
    wire [15:0] _206;
    reg [15:0] g_sr;
    wire [14:0] _4907;
    wire [15:0] _4908;
    wire [15:0] _4915;
    wire [15:0] _4916;
    wire _4918;
    wire _4914;
    wire _4919;
    wire _4921;
    wire _4922;
    wire _4923;
    wire _4924;
    wire _4926;
    wire _4928;
    wire _207;
    reg _1017;
    wire [2:0] _209;
    wire [1:0] _1705;
    wire _1707;
    wire _1708;
    wire _1712;
    wire [15:0] _211;
    wire [15:0] _213;
    wire [15:0] _4961;
    wire [15:0] _4962;
    wire [15:0] _4963;
    wire _4965;
    wire _4936;
    wire _4937;
    wire _4939;
    wire _4940;
    wire _4941;
    wire _4942;
    wire _4944;
    wire _214;
    reg g_crc_bad;
    wire _4938;
    wire _4955;
    wire _4954;
    wire _4956;
    wire _4957;
    wire _4958;
    wire _4959;
    wire _4960;
    wire _4948;
    wire _4946;
    wire _4945;
    wire _4947;
    wire _4949;
    wire _215;
    reg g_resid_chk;
    wire _4966;
    wire _4968;
    wire _4970;
    wire _216;
    reg _1014;
    wire _5035;
    wire _5006;
    wire _5007;
    wire _217;
    reg _4973;
    wire _5019;
    wire _5017;
    wire _5018;
    reg _5020;
    wire _5021;
    wire _5022;
    wire _5014;
    wire _5011;
    wire _5008;
    wire _5009;
    wire _5012;
    wire _5013;
    wire _5015;
    wire _5023;
    wire _5025;
    wire _5027;
    wire _5029;
    wire _5031;
    wire _218;
    reg f_lane0_out;
    wire _709;
    wire _710;
    wire _703;
    wire _704;
    wire _700;
    wire _220;
    wire _697;
    wire _698;
    wire _699;
    wire _701;
    wire _705;
    wire _706;
    wire _711;
    wire _5033;
    wire _5036;
    wire _5038;
    wire _5040;
    wire _221;
    reg _1030;
    wire [15:0] _5043;
    wire [15:0] _5044;
    wire [15:0] _5045;
    wire [15:0] _5047;
    wire [15:0] _222;
    reg [15:0] g_sr_0;
    wire [14:0] _5041;
    wire [15:0] _5042;
    wire [15:0] _5049;
    wire [15:0] _5050;
    wire _5052;
    wire _5048;
    wire _5053;
    wire _5055;
    wire _5056;
    wire _5057;
    wire _5058;
    wire _5060;
    wire _5062;
    wire _223;
    reg _1027;
    wire [15:0] _225;
    wire [15:0] _227;
    wire [15:0] _5095;
    wire [15:0] _5096;
    wire [15:0] _5097;
    wire _5099;
    wire _5070;
    wire _5071;
    wire _5073;
    wire _5074;
    wire _5075;
    wire _5076;
    wire _5078;
    wire _228;
    reg g_crc_bad_0;
    wire _5072;
    wire _5089;
    wire _5088;
    wire _5090;
    wire _5091;
    wire _5092;
    wire _5093;
    wire _5094;
    wire _5082;
    wire _5080;
    wire _5079;
    wire _5081;
    wire _5083;
    wire _229;
    reg g_resid_chk_0;
    wire _5100;
    wire _5102;
    wire _5104;
    wire _230;
    reg _1024;
    wire [6:0] _232;
    wire [6:0] _1703;
    wire _1704;
    wire _1701;
    wire _1699;
    wire _1697;
    wire _1695;
    wire _1693;
    wire _1691;
    wire _1689;
    wire _1688;
    wire _1690;
    wire _1692;
    wire _1694;
    wire _1696;
    wire _1698;
    wire _1700;
    wire f_flag6;
    wire [5:0] _5142;
    wire [5:0] _5140;
    wire [5:0] _5143;
    wire [5:0] _5136;
    wire [5:0] _5137;
    wire _5132;
    wire _5126;
    wire _5127;
    wire _5115;
    wire _5114;
    wire _5116;
    wire _5109;
    wire _5110;
    wire _5117;
    wire _5106;
    wire _5105;
    wire _5107;
    wire _5108;
    wire _5119;
    wire _233;
    reg _5113;
    wire _5128;
    wire _5125;
    wire _5129;
    wire _5122;
    wire _5123;
    wire _4879;
    wire _4877;
    wire _4878;
    wire _4880;
    reg _4883;
    wire _5120;
    wire _5121;
    wire _5124;
    wire _5130;
    wire _234;
    wire _5133;
    wire _5131;
    wire _5134;
    wire [5:0] _5145;
    reg [5:0] _5148;
    wire [5:0] f_rx_rc;
    wire _3385;
    wire _3402;
    wire _237;
    wire _3403;
    wire _3388;
    wire _3386;
    wire _5155;
    wire _5151;
    wire _5149;
    wire _5150;
    wire _5152;
    wire _5156;
    wire f_rx_push;
    wire _3387;
    wire _3389;
    wire _5138;
    wire [5:0] _5144;
    wire [5:0] _5157;
    reg [5:0] _5160;
    wire [5:0] f_rx_used;
    wire _1116;
    wire _1685;
    wire [6:0] _5180;
    wire [7:0] _5181;
    wire [3:0] _5176;
    wire [7:0] _5177;
    wire [5:0] _5173;
    wire [7:0] _5174;
    wire [6:0] _5170;
    wire [7:0] _5171;
    wire [1:0] _3665;
    wire _3663;
    wire [1:0] _3666;
    reg [7:0] _5179;
    wire [7:0] _5182;
    wire _5168;
    wire _5167;
    wire _5166;
    wire _5165;
    wire _5164;
    wire _5163;
    wire _5162;
    wire _5161;
    wire [7:0] _5169;
    wire [7:0] _4696;
    reg [7:0] _5183;
    wire [7:0] _5184;
    wire [7:0] _240;
    reg [7:0] f_tx_sr;
    wire _1681;
    wire [7:0] _242;
    wire [7:0] _5197;
    wire [7:0] _244;
    wire _246;
    wire [7:0] _5198;
    wire [7:0] _5195;
    wire [1:0] _5191;
    wire [1:0] _5190;
    wire [1:0] _5192;
    wire [1:0] _5188;
    wire [1:0] _5187;
    wire [1:0] _5186;
    wire [1:0] _5185;
    reg [1:0] _5189;
    wire [1:0] _5193;
    reg [7:0] _5199;
    wire [7:0] _5200;
    wire [7:0] _247;
    reg [7:0] _468;
    wire _1677;
    wire f_tx_head_mark;
    wire _5207;
    wire _5209;
    wire _5204;
    wire _5202;
    wire _5205;
    wire _5206;
    wire _5210;
    wire _248;
    reg f_tx_last;
    wire _1669;
    wire _1668;
    wire _1670;
    wire _1674;
    wire _1675;
    wire [3:0] _1666;
    reg _1713;
    wire _1714;
    wire _4051;
    wire _4053;
    wire _4055;
    wire _4057;
    wire [5:0] _4072;
    wire [5:0] _5211;
    wire [5:0] _249;
    reg [5:0] f_pf_loc;
    wire [7:0] _5273;
    wire [7:0] _5271;
    wire [7:0] _5274;
    wire [7:0] _5275;
    wire [7:0] _5277;
    wire [7:0] _5282;
    wire [127:0] _5368;
    reg [127:0] _5383;
    wire [127:0] _250;
    wire [7:0] _485;
    reg [11:0] _5269;
    wire [11:0] _5266;
    wire [11:0] _5384;
    wire [11:0] _5385;
    wire [11:0] _251;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5267;
    wire [11:0] _5260;
    wire [11:0] _5386;
    wire [11:0] _5387;
    wire [11:0] _252;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5261;
    wire _4581;
    wire [11:0] _254;
    wire [12:0] _2511;
    wire _2514;
    wire _2515;
    wire _5391;
    wire _5392;
    wire _255;
    reg _478;
    wire _5398;
    wire _5399;
    wire _257;
    wire _5393;
    wire _258;
    reg _5390;
    wire _5395;
    wire _5376;
    wire _5377;
    wire _5373;
    wire _5374;
    wire _5375;
    wire _5378;
    wire f_pkt_gh;
    wire _5396;
    wire _5400;
    wire _5402;
    wire _5404;
    wire _5406;
    wire _259;
    reg _5240;
    wire _5407;
    wire _260;
    wire _2516;
    wire _2517;
    wire _4579;
    wire _262;
    wire _4580;
    wire _4582;
    wire [11:0] _5408;
    wire [11:0] _263;
    reg [11:0] _5256;
    wire [11:0] _5262;
    wire [11:0] _5268;
    wire [11:0] _5270;
    wire [3:0] _5409;
    wire [3:0] _264;
    reg [3:0] _484;
    reg [7:0] _501;
    wire _5233;
    wire _5234;
    wire _2609;
    wire _2610;
    wire [12:0] _2604;
    wire [11:0] _266;
    wire [12:0] _2603;
    wire [12:0] f_pkt_addr1;
    wire _2606;
    wire _2607;
    wire [11:0] _268;
    wire [11:0] _5422;
    wire [11:0] _5423;
    wire [11:0] _5420;
    wire _5418;
    wire [11:0] _5421;
    wire _2598;
    wire f_pkt_wr1;
    wire _5411;
    wire _5413;
    wire _5415;
    wire _269;
    reg f_pkt_wv1;
    wire _2574;
    wire _2600;
    wire _2569;
    wire f_pkt_push1;
    wire _2601;
    wire f_pkt_acc1;
    wire [11:0] _5424;
    wire [11:0] _5426;
    wire [11:0] _270;
    reg [11:0] _471;
    wire _2602;
    wire _2608;
    wire _2611;
    wire _5230;
    wire _5225;
    wire _2471;
    wire _5434;
    wire _5436;
    wire _271;
    reg _5219;
    wire _5215;
    wire _5216;
    wire _5220;
    wire _5221;
    wire _5226;
    wire _5231;
    wire f_pkt_tx_req1;
    wire _5252;
    wire _5460;
    wire [6:0] _460;
    wire _5440;
    wire [6:0] _273;
    wire _5438;
    wire _5441;
    wire [6:0] _5443;
    wire [6:0] _5444;
    wire [6:0] _274;
    reg [6:0] _462;
    wire [12:0] _2513;
    wire _2633;
    wire _2634;
    wire [12:0] _2628;
    wire [11:0] _276;
    wire [12:0] _2627;
    wire [12:0] f_pkt_addr0;
    wire _2630;
    wire _2631;
    wire [11:0] _278;
    wire [11:0] _5450;
    wire [11:0] _5447;
    wire _5445;
    wire [11:0] _5448;
    wire [11:0] _5451;
    wire [11:0] _5453;
    wire [11:0] _279;
    reg [11:0] _474;
    wire _2626;
    wire _2632;
    wire _2635;
    wire [1:0] _5456;
    wire [1:0] _5458;
    wire [1:0] _280;
    reg [1:0] _2596;
    wire _2622;
    wire _2592;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2620;
    wire _2624;
    wire _2615;
    wire f_pkt_push0;
    wire _2625;
    wire f_pkt_acc0;
    wire _5462;
    wire _5464;
    wire _281;
    reg f_pkt_wv0;
    wire _4203;
    wire _4204;
    wire _5249;
    wire _5250;
    wire _5251;
    wire f_pkt_g1;
    wire _5465;
    wire _5467;
    wire _5469;
    wire _282;
    reg _5229;
    wire [7:0] _5473;
    wire [7:0] _283;
    reg [7:0] _5472;
    wire [7:0] _284;
    wire _4432;
    wire _4433;
    reg [8:0] _4434;
    wire _4426;
    wire _4427;
    reg [8:0] _4428;
    wire _4420;
    wire _4421;
    reg [8:0] _4422;
    wire _4414;
    wire _4415;
    reg [8:0] _4416;
    wire _4408;
    wire _4409;
    reg [8:0] _4410;
    wire _4402;
    wire _4403;
    reg [8:0] _4404;
    wire _4396;
    wire _4397;
    reg [8:0] _4398;
    wire _4390;
    wire _4391;
    reg [8:0] _4392;
    wire _4384;
    wire _4385;
    reg [8:0] _4386;
    wire _4378;
    wire _4379;
    reg [8:0] _4380;
    wire _4372;
    wire _4373;
    reg [8:0] _4374;
    wire _4366;
    wire _4367;
    reg [8:0] _4368;
    wire _4360;
    wire _4361;
    reg [8:0] _4362;
    wire _4354;
    wire _4355;
    reg [8:0] _4356;
    wire _4348;
    wire _4349;
    reg [8:0] _4350;
    wire _4342;
    wire _4343;
    reg [8:0] _4344;
    wire _4336;
    wire _4337;
    reg [8:0] _4338;
    wire _4330;
    wire _4331;
    reg [8:0] _4332;
    wire _4324;
    wire _4325;
    reg [8:0] _4326;
    wire _4318;
    wire _4319;
    reg [8:0] _4320;
    wire _4312;
    wire _4313;
    reg [8:0] _4314;
    wire _4306;
    wire _4307;
    reg [8:0] _4308;
    wire _4300;
    wire _4301;
    reg [8:0] _4302;
    wire _4294;
    wire _4295;
    reg [8:0] _4296;
    wire _4288;
    wire _4289;
    reg [8:0] _4290;
    wire _4282;
    wire _4283;
    reg [8:0] _4284;
    wire _4276;
    wire _4277;
    reg [8:0] _4278;
    wire _4270;
    wire _4271;
    reg [8:0] _4272;
    wire _4264;
    wire _4265;
    reg [8:0] _4266;
    wire _4258;
    wire _4259;
    reg [8:0] _4260;
    wire _4252;
    wire _4253;
    reg [8:0] _4254;
    wire [4:0] _5475;
    wire [4:0] _5476;
    wire [4:0] _285;
    reg [4:0] _4244;
    wire _4246;
    wire _4247;
    wire _5483;
    wire [7:0] _5484;
    wire [7:0] _5482;
    wire [7:0] _5485;
    wire [7:0] _286;
    reg [7:0] _5481;
    wire [7:0] _5601;
    wire [7:0] _5493;
    wire [7:0] _5491;
    wire [7:0] _5494;
    wire [7:0] _5495;
    wire [7:0] _287;
    reg [7:0] _5490;
    wire _4686;
    wire [7:0] _4688;
    wire _4684;
    wire [7:0] _4685;
    wire [7:0] _4689;
    wire [1:0] _4679;
    wire [7:0] _4681;
    wire [1:0] _4677;
    wire [7:0] _4678;
    wire [7:0] _4682;
    wire [2:0] _4672;
    wire [7:0] _4674;
    wire [2:0] _4670;
    wire [7:0] _4671;
    wire [7:0] _4675;
    wire [3:0] _4665;
    wire [7:0] _4667;
    wire [3:0] _4663;
    wire [7:0] _4664;
    wire [7:0] _4668;
    wire [4:0] _4658;
    wire [7:0] _4660;
    wire [4:0] _4656;
    wire [7:0] _4657;
    wire [7:0] _4661;
    wire [5:0] _4651;
    wire [7:0] _4653;
    wire [5:0] _4649;
    wire [7:0] _4650;
    wire [7:0] _4654;
    wire [6:0] _4644;
    wire [7:0] _4646;
    wire [6:0] _4642;
    wire [7:0] _4643;
    wire [7:0] _4647;
    wire _5499;
    wire _5501;
    wire _5497;
    wire _5503;
    wire _5504;
    wire _288;
    reg f_rx_msb;
    wire [7:0] _4640;
    wire [2:0] _4635;
    wire [2:0] _4636;
    reg [7:0] _4690;
    wire [3:0] _5563;
    wire [3:0] _5562;
    wire [7:0] _5564;
    wire [1:0] _5560;
    wire [5:0] _5559;
    wire [7:0] _5561;
    wire _5557;
    wire [6:0] _5556;
    wire [7:0] _5558;
    reg [7:0] _5565;
    wire [3:0] _5553;
    wire [3:0] _5552;
    wire [7:0] _5554;
    wire [5:0] _5550;
    wire [1:0] _5549;
    wire [7:0] _5551;
    wire [6:0] _5547;
    reg [7:0] _5544;
    wire [3:0] _5537;
    wire [7:0] _5538;
    wire [5:0] _5533;
    wire [7:0] _5534;
    wire [6:0] _5529;
    wire [7:0] _5530;
    wire _5527;
    wire [7:0] _5531;
    wire _5526;
    wire [7:0] _5535;
    wire _5525;
    wire [7:0] _5539;
    wire [7:0] _5545;
    wire _5546;
    wire [7:0] _5548;
    reg [7:0] _5555;
    reg [7:0] _5566;
    wire [7:0] _5567;
    wire [7:0] _289;
    reg [7:0] f_rx_sr;
    wire [7:0] _4691;
    reg [7:0] f_eng_d;
    wire _5492;
    wire _5596;
    wire _5486;
    wire _5487;
    wire _5594;
    wire [3:0] _5583;
    wire [1:0] _5522;
    wire [4:0] _291;
    wire [2:0] _5519;
    wire [2:0] _5518;
    wire _5520;
    wire [1:0] _5523;
    wire [4:0] _5512;
    wire [4:0] _5511;
    wire [4:0] _5510;
    wire [4:0] _5509;
    wire [4:0] _5508;
    wire [4:0] _5507;
    wire [4:0] _5506;
    wire [39:0] _293;
    wire [4:0] _5505;
    reg [4:0] _5513;
    wire [1:0] _5514;
    wire _5516;
    wire _5517;
    wire [1:0] _5524;
    reg [4:0] _5580;
    wire [4:0] _5575;
    wire [4:0] _5581;
    wire _5582;
    wire [3:0] _5585;
    wire _5571;
    wire [3:0] _5573;
    wire _5569;
    wire [3:0] _5586;
    wire _5568;
    wire [3:0] _5587;
    wire [3:0] _5588;
    wire [3:0] _294;
    reg [3:0] f_rx_n;
    wire _2339;
    wire _2340;
    wire [2:0] _2330;
    wire [2:0] _2329;
    wire [2:0] _2328;
    wire [2:0] _2327;
    reg [2:0] f_w_rx_pin;
    wire _2332;
    wire _2326;
    wire f_partial;
    wire _2334;
    wire _2341;
    wire [1:0] _2319;
    wire [1:0] _2318;
    wire [1:0] _2317;
    wire [1:0] _2316;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2324;
    wire _2325;
    wire _2342;
    reg f_eng_push;
    wire _2351;
    wire _2348;
    wire _2349;
    wire _2347;
    wire _2350;
    wire _2352;
    wire _5597;
    wire _296;
    reg _5591;
    wire _297;
    wire _5592;
    wire _298;
    wire _5599;
    wire _299;
    reg f_eng_wait;
    wire [7:0] _5600;
    wire [7:0] _5602;
    wire [7:0] _5603;
    wire [7:0] _300;
    wire [7:0] _301;
    wire [8:0] _4233;
    wire [7:0] _303;
    wire _305;
    wire [8:0] _4232;
    wire [8:0] _4234;
    reg [8:0] _4248;
    wire [4:0] _5609;
    wire _5606;
    wire _2452;
    wire _2453;
    wire _2454;
    wire _2455;
    wire _2436;
    wire _2437;
    wire _2438;
    wire _2439;
    wire _2456;
    wire _2421;
    wire [1:0] _2415;
    wire [1:0] _2414;
    wire [1:0] _2416;
    wire [1:0] _2412;
    wire [1:0] _2411;
    wire [1:0] _2410;
    wire [1:0] _2409;
    reg [1:0] _2413;
    wire [1:0] f_a_tx_op;
    wire _2419;
    wire _2422;
    wire _5604;
    wire _5605;
    wire _306;
    wire _5607;
    wire [4:0] _5610;
    wire [4:0] _307;
    reg [4:0] _4231;
    reg [8:0] _4435;
    wire [7:0] _4436;
    wire _4227;
    wire _4228;
    wire [7:0] _4437;
    wire _308;
    wire _2448;
    wire _2446;
    wire _2447;
    wire _2449;
    wire [7:0] _4439;
    wire [6:0] _5617;
    wire [7:0] _5618;
    wire [6:0] _5615;
    wire [7:0] _5616;
    wire [7:0] _5619;
    wire [7:0] _5620;
    wire [7:0] _5621;
    wire [7:0] _5622;
    wire [7:0] _5623;
    wire [7:0] _5611;
    wire [7:0] _5612;
    wire [7:0] _5613;
    wire [7:0] _5614;
    wire [7:0] _5624;
    wire [7:0] _309;
    reg [7:0] g_byte;
    wire [7:0] _4440;
    wire _4441;
    wire [7:0] _4449;
    wire _311;
    wire [7:0] _4450;
    wire _4451;
    wire [2:0] _5632;
    wire [2:0] _5633;
    wire [2:0] _5634;
    wire [2:0] _5635;
    wire [2:0] _5636;
    wire [2:0] _5626;
    wire [2:0] _5627;
    wire [2:0] _5628;
    wire [2:0] _5629;
    wire [2:0] _5630;
    wire [2:0] _5637;
    wire [2:0] _5639;
    wire [2:0] _312;
    reg [2:0] g_bitpos;
    reg _4459;
    wire _314;
    wire [31:0] _316;
    wire [30:0] _5692;
    wire [31:0] _5694;
    wire _5685;
    wire _5686;
    wire [31:0] _5688;
    wire [30:0] _5682;
    wire [31:0] _5684;
    wire [31:0] _5689;
    wire [5:0] _318;
    wire [5:0] _5678;
    wire _5679;
    wire _5680;
    wire [9:0] _5673;
    wire _5675;
    wire _5676;
    wire _320;
    wire _5672;
    wire _5677;
    wire _5681;
    wire [31:0] _5690;
    wire [31:0] _5691;
    wire [5:0] _322;
    wire [5:0] _5649;
    wire [5:0] _5650;
    wire [5:0] _5651;
    wire [5:0] _5652;
    wire [5:0] _5643;
    wire [5:0] _5644;
    wire [5:0] _5645;
    wire [5:0] _5646;
    wire [5:0] _5647;
    wire [5:0] _5653;
    wire [5:0] _5654;
    wire [5:0] _5656;
    wire [5:0] _323;
    reg [5:0] g_left;
    wire _1207;
    wire _1208;
    wire _4933;
    wire _4932;
    wire _4934;
    wire _4935;
    wire [31:0] _5695;
    wire _1149;
    wire [31:0] _5696;
    wire [31:0] _5697;
    wire [31:0] _325;
    wire _5663;
    wire _5664;
    wire [31:0] _5666;
    wire [30:0] _5660;
    wire [31:0] _5662;
    wire [31:0] _5667;
    wire [30:0] _5657;
    wire [31:0] _5659;
    wire [31:0] _5668;
    wire [31:0] _5669;
    wire [31:0] _5670;
    wire [31:0] _5671;
    wire [31:0] _5698;
    wire [31:0] _5699;
    wire [31:0] _5701;
    wire [31:0] _326;
    reg [31:0] g_crc;
    wire _4222;
    wire _4223;
    wire _4460;
    wire _4461;
    wire _5702;
    wire _5703;
    wire _5705;
    wire _5707;
    wire _327;
    reg g_last;
    wire _1000;
    wire _997;
    wire _1001;
    wire _5709;
    wire _5710;
    wire _5711;
    wire _5713;
    wire _328;
    reg g_prev;
    wire _994;
    wire _5714;
    wire _5715;
    wire _329;
    reg _990;
    wire _986;
    wire _5717;
    wire _5719;
    wire _5721;
    wire _330;
    reg _984;
    wire _980;
    wire _981;
    wire _985;
    wire _987;
    wire _991;
    wire _979;
    wire _995;
    wire _1002;
    wire _1003;
    wire _1004;
    wire [15:0] _5732;
    wire [15:0] _5723;
    wire [15:0] _5724;
    wire [15:0] _5725;
    wire [15:0] _5726;
    wire [15:0] _5727;
    wire [15:0] _5733;
    wire [15:0] _5735;
    wire [15:0] _331;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1202;
    wire _1209;
    wire [2:0] _5752;
    wire [2:0] _5753;
    wire [2:0] _5771;
    wire [2:0] _5773;
    wire [2:0] _332;
    reg [2:0] g_run;
    wire _976;
    wire [1:0] _334;
    wire _971;
    wire _972;
    wire _977;
    wire _2440;
    wire _2441;
    wire _2444;
    wire _943;
    wire _944;
    reg _940;
    wire _941;
    wire _933;
    wire _932;
    wire _931;
    wire _930;
    wire _929;
    wire _928;
    wire _927;
    wire _926;
    wire [2:0] _336;
    reg _934;
    reg _937;
    wire _942;
    wire _338;
    wire _945;
    wire _1197;
    wire _901;
    wire _902;
    wire _1194;
    wire _1193;
    wire _1195;
    wire _1198;
    wire _1199;
    wire _1200;
    wire _1191;
    wire _1190;
    wire _1192;
    wire _1201;
    wire _2445;
    wire _2451;
    wire _5774;
    wire _5775;
    wire _5776;
    wire _5780;
    wire _5417;
    wire _5782;
    wire _5430;
    wire _5428;
    wire _5431;
    wire _5432;
    wire _5784;
    wire _339;
    reg _5224;
    wire _5786;
    wire _340;
    wire _1186;
    wire _342;
    wire _1187;
    wire _1188;
    wire _1189;
    wire _4489;
    wire _4488;
    wire _4490;
    wire _4491;
    wire _4493;
    wire [15:0] _5797;
    wire [15:0] _5799;
    wire [15:0] _343;
    reg [15:0] g_ph;
    wire _897;
    wire _827;
    wire _826;
    wire _825;
    wire _824;
    wire _823;
    wire _822;
    wire _821;
    wire _820;
    reg _828;
    reg _831;
    wire _832;
    wire _851;
    wire _852;
    wire _900;
    wire [17:0] _891;
    wire _889;
    wire _890;
    wire [18:0] _892;
    wire [17:0] _887;
    wire [14:0] _878;
    wire [15:0] _879;
    reg [15:0] _882;
    wire [18:0] _884;
    wire _885;
    wire _886;
    wire [18:0] _888;
    wire _893;
    wire _5800;
    wire _5801;
    wire _5806;
    wire _5808;
    wire _344;
    reg g_hoff;
    wire _834;
    wire [16:0] _850;
    wire [18:0] _856;
    wire _857;
    wire _858;
    wire [18:0] _860;
    wire [17:0] _815;
    wire [18:0] _808;
    wire [15:0] _346;
    wire [14:0] _804;
    wire [18:0] _806;
    wire [18:0] _809;
    reg [18:0] _812;
    wire _813;
    wire _814;
    wire [18:0] _816;
    wire _861;
    wire _875;
    wire _800;
    wire _801;
    wire _798;
    wire _802;
    wire _876;
    wire _894;
    wire _896;
    wire _922;
    wire _794;
    wire _795;
    wire _792;
    wire _796;
    wire _789;
    reg _786;
    wire _779;
    wire _778;
    wire _777;
    wire _776;
    wire _775;
    wire _774;
    wire _773;
    wire _772;
    wire [2:0] _348;
    reg _780;
    reg _783;
    wire _787;
    wire _788;
    wire _790;
    wire _797;
    wire _925;
    wire _946;
    wire [1:0] _350;
    wire _954;
    wire _955;
    wire _352;
    wire _951;
    wire _354;
    wire _356;
    wire _948;
    wire _949;
    wire _950;
    wire _952;
    wire _956;
    wire _957;
    wire _962;
    wire [1:0] _5818;
    wire [1:0] _5870;
    wire _1184;
    wire [1:0] _5872;
    wire _5641;
    wire [1:0] _5879;
    wire _765;
    wire [1:0] _5886;
    wire _762;
    wire _763;
    wire [1:0] _5888;
    wire [1:0] _357;
    reg [1:0] g_mode;
    wire _770;
    wire _771;
    wire _947;
    wire _1150;
    wire _1164;
    wire _1173;
    wire g_rx_push;
    reg g_push_r;
    wire _1227;
    wire _1230;
    wire _5477;
    wire _5478;
    wire _5890;
    wire _5893;
    wire _358;
    reg _1148;
    wire _1233;
    wire _1232;
    wire _1234;
    wire _1112;
    wire _1113;
    wire _1106;
    wire [2:0] _1100;
    wire _1095;
    wire g_tx_bit_0;
    wire _1096;
    wire _1097;
    wire _1098;
    wire [2:0] _1101;
    wire _1103;
    wire _1104;
    wire _1069;
    wire _1105;
    wire _1107;
    reg _1110;
    wire _1062;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1111;
    wire _1114;
    wire _5153;
    wire _360;
    wire _5154;
    wire _361;
    wire _4239;
    wire _4241;
    wire _5894;
    wire [5:0] _5900;
    reg [5:0] _5903;
    wire [5:0] _362;
    wire f_tx_empty;
    wire _2430;
    wire _2431;
    wire _2433;
    wire [7:0] _4983;
    wire [6:0] _5910;
    wire [7:0] _5911;
    wire [6:0] _5908;
    wire [7:0] _5909;
    wire [7:0] _5912;
    wire [7:0] _5913;
    wire [7:0] _5914;
    wire [7:0] _5915;
    wire [7:0] _5916;
    wire [7:0] _5904;
    wire [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _5907;
    wire [7:0] _5917;
    wire [7:0] _363;
    reg [7:0] g_byte_0;
    wire [7:0] _4984;
    wire _4985;
    wire [7:0] _4993;
    wire _365;
    wire [7:0] _4994;
    wire _4995;
    wire [2:0] _5925;
    wire [5:0] _367;
    wire [5:0] _1053;
    wire _1054;
    wire _1055;
    wire [9:0] _1049;
    wire _1051;
    wire _1052;
    wire _1056;
    wire _1057;
    wire [2:0] _5926;
    wire [2:0] _5927;
    wire [2:0] _5928;
    wire [2:0] _5929;
    wire [2:0] _5919;
    wire [2:0] _5920;
    wire [2:0] _5921;
    wire [2:0] _5922;
    wire [2:0] _5923;
    wire [2:0] _5930;
    wire [2:0] _5932;
    wire [2:0] _368;
    reg [2:0] g_bitpos_0;
    reg _5003;
    wire _370;
    wire [31:0] _372;
    wire [30:0] _5985;
    wire [31:0] _5987;
    wire _5978;
    wire _5979;
    wire [31:0] _5981;
    wire [30:0] _5975;
    wire [31:0] _5977;
    wire [31:0] _5982;
    wire [5:0] _374;
    wire [5:0] _5971;
    wire _5972;
    wire _5973;
    wire [9:0] _5966;
    wire _5968;
    wire _5969;
    wire _376;
    wire _5965;
    wire _5970;
    wire _5974;
    wire [31:0] _5983;
    wire _1034;
    wire _1048;
    wire [31:0] _5984;
    wire [5:0] _378;
    wire [5:0] _5942;
    wire [5:0] _5943;
    wire [5:0] _5944;
    wire [5:0] _5945;
    wire [5:0] _5936;
    wire [5:0] _5937;
    wire [5:0] _5938;
    wire [5:0] _5939;
    wire [5:0] _5940;
    wire [5:0] _5946;
    wire [5:0] _5947;
    wire [5:0] _5949;
    wire [5:0] _379;
    reg [5:0] g_left_0;
    wire _1091;
    wire _1092;
    wire _5067;
    wire _5066;
    wire _5068;
    wire _5069;
    wire [31:0] _5988;
    wire _1033;
    wire [31:0] _5989;
    wire [31:0] _5990;
    wire [31:0] _381;
    wire _5956;
    wire _5957;
    wire [31:0] _5959;
    wire [30:0] _5953;
    wire [31:0] _5955;
    wire [31:0] _5960;
    wire [30:0] _5950;
    wire [31:0] _5952;
    wire [31:0] _5961;
    wire [31:0] _5962;
    wire [31:0] _5963;
    wire [31:0] _5964;
    wire [31:0] _5991;
    wire [31:0] _5992;
    wire [31:0] _5994;
    wire [31:0] _382;
    reg [31:0] g_crc_0;
    wire _4977;
    wire _4978;
    wire _5004;
    wire _5005;
    wire _5995;
    wire _5996;
    wire _5998;
    wire _6000;
    wire _383;
    reg g_last_0;
    wire _749;
    wire _746;
    wire _750;
    wire _6002;
    wire _6003;
    wire _6004;
    wire _6006;
    wire _384;
    reg g_prev_0;
    wire _743;
    wire _6007;
    wire _6008;
    wire _385;
    reg _739;
    wire _735;
    wire _6010;
    wire _6012;
    wire _6014;
    wire _386;
    reg _733;
    wire _729;
    wire _730;
    wire _734;
    wire _736;
    wire _740;
    wire _728;
    wire _744;
    wire _751;
    wire _752;
    wire _753;
    wire [15:0] _6025;
    wire [15:0] _6016;
    wire [15:0] _6017;
    wire [15:0] _6018;
    wire [15:0] _6019;
    wire [15:0] _6020;
    wire [15:0] _6026;
    wire [15:0] _6028;
    wire [15:0] _387;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1086;
    wire _1093;
    wire [2:0] _6045;
    wire [2:0] _6046;
    wire [2:0] _6064;
    wire [2:0] _6066;
    wire [2:0] _388;
    reg [2:0] g_run_0;
    wire _725;
    wire [1:0] _390;
    wire _720;
    wire _721;
    wire _726;
    wire _2424;
    wire _2425;
    wire _2428;
    wire _692;
    wire _693;
    reg _689;
    wire _690;
    wire _682;
    wire _681;
    wire _680;
    wire _679;
    wire _678;
    wire _677;
    wire _676;
    wire _675;
    wire [2:0] _392;
    reg _683;
    reg _686;
    wire _691;
    wire _394;
    wire _694;
    wire _1081;
    wire _650;
    wire _651;
    wire _1078;
    wire _1077;
    wire _1079;
    wire _1082;
    wire _1083;
    wire _1084;
    wire _1075;
    wire _1074;
    wire _1076;
    wire _1085;
    wire _2429;
    wire _2435;
    wire _6067;
    wire _6068;
    wire _6069;
    wire _6073;
    wire _6075;
    wire _6077;
    wire _395;
    reg _4194;
    wire _6079;
    wire _396;
    wire _1070;
    wire _1071;
    wire _1072;
    wire _1073;
    wire _4084;
    wire _4083;
    wire _4085;
    wire _4086;
    wire _4088;
    wire [15:0] _6090;
    wire [15:0] _6092;
    wire [15:0] _397;
    reg [15:0] g_ph_0;
    wire _646;
    wire _575;
    wire _574;
    wire _573;
    wire _572;
    wire _571;
    wire _570;
    wire _569;
    wire [7:0] _399;
    reg [7:0] _567;
    wire _568;
    reg _576;
    reg _579;
    wire _580;
    wire _600;
    wire _601;
    wire _649;
    wire [17:0] _640;
    wire _638;
    wire _639;
    wire [18:0] _641;
    wire [17:0] _636;
    wire [14:0] _627;
    wire [15:0] _628;
    reg [15:0] _631;
    wire gnd;
    wire [18:0] _633;
    wire _634;
    wire _635;
    wire [18:0] _637;
    wire _642;
    wire _6093;
    wire _6094;
    wire _6099;
    wire _6101;
    wire _400;
    reg g_hoff_0;
    wire _582;
    wire [16:0] _599;
    wire [18:0] _605;
    wire _606;
    wire _607;
    wire [18:0] _609;
    wire [17:0] _560;
    wire [18:0] _553;
    wire [15:0] _402;
    wire [14:0] _549;
    wire [18:0] _551;
    wire [18:0] _554;
    reg [18:0] _557;
    wire _558;
    wire _559;
    wire [18:0] _561;
    wire _610;
    wire _624;
    wire _545;
    wire _546;
    wire _543;
    wire _547;
    wire _625;
    wire _643;
    wire _645;
    wire _671;
    wire [1:0] _404;
    wire _539;
    wire _540;
    wire _541;
    wire _534;
    reg _531;
    wire _524;
    wire _523;
    wire _522;
    wire _521;
    wire _520;
    wire _519;
    wire _518;
    wire _517;
    wire [2:0] _406;
    reg _525;
    reg _528;
    wire _532;
    wire _533;
    wire _535;
    wire _542;
    wire _674;
    wire _408;
    wire _695;
    wire _512;
    wire _513;
    wire _696;
    wire [1:0] _6163;
    wire _1068;
    wire [1:0] _6165;
    wire _5934;
    wire [1:0] _6172;
    wire _507;
    wire [1:0] _6179;
    wire _504;
    wire _505;
    wire [1:0] _6181;
    wire [1:0] _409;
    reg [1:0] g_mode_0;
    wire _537;
    wire _2472;
    wire _4181;
    wire _6187;
    wire _4177;
    wire [2:0] _3657;
    wire [2:0] _3656;
    wire [2:0] _3655;
    wire [2:0] _3654;
    reg [2:0] f_w_tx_pin;
    wire _3650;
    wire _3649;
    wire _3648;
    wire _3647;
    reg _3651;
    wire _6182;
    wire _6183;
    wire [2:0] _6185;
    wire [2:0] _410;
    wire _4175;
    wire _4178;
    wire _4179;
    wire _6189;
    wire _411;
    reg _4189;
    wire _413;
    wire _4185;
    wire _415;
    wire _4186;
    wire _4190;
    wire _4191;
    wire _4196;
    wire _4201;
    wire f_pkt_tx_req0;
    wire _4205;
    wire f_pkt_g0;
    wire _6190;
    wire _6192;
    wire _6194;
    wire _417;
    wire f_spec_we;
    wire _6196;
    wire _418;
    reg _2577;
    wire _4183;
    wire _2589;
    wire _420;
    wire _2588;
    wire f_store_we;
    wire [2:0] _6200;
    wire [2:0] _6201;
    wire [2:0] _6203;
    wire [2:0] _6204;
    wire [2:0] _421;
    reg [2:0] f_pf_n;
    wire _2583;
    wire _2584;
    wire _2579;
    wire _2585;
    wire f_fetch_rd;
    wire _2587;
    wire _2591;
    wire _4182;
    wire _4184;
    wire _5214;
    wire _5237;
    wire _5242;
    wire _5243;
    wire _5244;
    wire _5245;
    wire _5248;
    wire _6198;
    wire _6206;
    wire _6207;
    wire _422;
    reg f_pf_infl;
    wire _6211;
    wire [127:0] _6212;
    wire [127:0] _423;
    reg [127:0] f_shadow0;
    wire [2:0] _3923;
    wire [2:0] _3922;
    wire [2:0] _3924;
    wire [2:0] _3920;
    wire [2:0] _3919;
    wire [2:0] _3918;
    wire [2:0] _3917;
    reg [2:0] _3921;
    wire [2:0] f_a_rst;
    wire _6213;
    wire _6214;
    wire [15:0] _6224;
    wire [15:0] _6226;
    wire [15:0] _424;
    reg [15:0] _1366;
    wire [1:0] _1821;
    reg [15:0] _1822;
    wire _1824;
    wire _1915;
    wire [1:0] _1349;
    wire [3:0] _1350;
    wire [7:0] _1351;
    wire [111:0] _1789;
    wire [7:0] f_chgmask3;
    wire [111:0] _1783;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6232;
    wire [7:0] _6233;
    wire [7:0] _6234;
    wire [7:0] f_watch;
    wire [7:0] _6229;
    wire [7:0] _6230;
    wire [7:0] _6235;
    wire _426;
    wire _6227;
    wire [7:0] _6236;
    reg [7:0] _6239;
    wire [7:0] f_kept;
    wire [7:0] _1352;
    reg [7:0] _1346;
    wire [7:0] f_chg_now;
    wire _6241;
    wire [7:0] _6243;
    wire _6240;
    wire [7:0] _6244;
    wire [7:0] _6246;
    wire [7:0] _428;
    reg [7:0] f_changed;
    wire [7:0] _1348;
    wire [7:0] f_changed_all;
    wire [7:0] _1815;
    wire _1817;
    wire _1818;
    wire [7:0] f_chgmask1;
    wire _1814;
    wire _1819;
    wire [7:0] _1808;
    wire [7:0] _1806;
    wire [7:0] _430;
    reg [7:0] _516;
    reg [7:0] f_pins_s;
    wire [7:0] _1807;
    wire [7:0] _1809;
    wire _1811;
    wire [111:0] _1777;
    wire f_valid1;
    wire _1812;
    wire _1820;
    wire _1916;
    wire _1926;
    wire _1965;
    wire _1966;
    wire _1970;
    wire f_fire1;
    wire [1:0] _2313;
    wire [1:0] f_winner;
    reg [5:0] _6256;
    wire _6257;
    wire _6258;
    wire [5:0] _6259;
    wire [5:0] _432;
    wire [5:0] _6250;
    wire [5:0] _433;
    reg [5:0] _6249;
    wire [1:0] f_policy;
    wire _6253;
    wire [5:0] _6254;
    wire [5:0] _6255;
    wire [5:0] _6260;
    wire _6251;
    wire [5:0] _6261;
    wire [5:0] _6262;
    wire [5:0] _434;
    reg [5:0] _1295;
    wire [5:0] _4030;
    wire _4031;
    wire _4032;
    wire _4033;
    wire _4038;
    wire _4043;
    wire _4048;
    wire _4029;
    wire _4049;
    wire _4076;
    wire _6264;
    wire _4026;
    wire _4027;
    wire _4025;
    wire _4028;
    wire _6266;
    wire _435;
    reg f_pf_on;
    wire vdd;
    wire _437;
    wire _439;
    wire _6267;
    wire _6268;
    wire _440;
    reg _1283;
    wire _442;
    wire _1284;
    wire _1279;
    wire _1280;
    wire _1285;
    wire _1289;
    wire _1297;
    wire _1309;
    wire _1276;
    wire _1277;
    wire f_entry_now;
    wire f_act_en;
    wire _6270;
    wire [15:0] _6280;
    wire [15:0] _6282;
    wire [15:0] _443;
    reg [15:0] f_clk0;
    wire [1:0] _2676;
    reg [15:0] _2677;
    wire [15:0] _2675;
    wire _2678;
    wire [63:0] _1415;
    wire _2673;
    wire _2671;
    wire _2672;
    wire _2674;
    wire _2679;
    wire _2684;
    wire _2692;
    wire f_viol_now;
    wire [2:0] _6288;
    wire [2:0] _6291;
    wire _6284;
    wire [2:0] _6292;
    wire _6283;
    wire [2:0] _6297;
    wire [2:0] _6299;
    wire [2:0] _444;
    reg [2:0] f_beat_r;
    wire _1375;
    wire f_in_fetch;
    wire _1376;
    wire [127:0] _6304;
    wire _6300;
    wire [127:0] _6305;
    wire [127:0] _445;
    reg [127:0] _1315;
    wire [511:0] f_rec;
    wire [111:0] _1326;
    wire f_valid0;
    wire _1337;
    wire _1359;
    wire _1665;
    wire _1715;
    wire _1762;
    wire f_in_eval;
    wire _1763;
    wire _1772;
    wire f_fire0;
    wire _1972;
    wire _2139;
    wire _2307;
    wire [1:0] _6324;
    wire _6309;
    wire [1:0] _6311;
    wire _6307;
    wire [1:0] _6325;
    wire _6306;
    wire [1:0] _6328;
    wire _447;
    wire [1:0] _6330;
    wire [1:0] _6332;
    wire [1:0] _448;
    reg [1:0] _1269;
    wire _2476;
    wire _450;
    wire _3770;
    wire _3772;
    wire _6334;
    wire _6344;
    wire _451;
    reg f_sweeping;
    wire _6357;
    wire _452;
    reg f_image_valid;
    wire _454;
    wire _2553;
    wire _2554;
    wire [7:0] _6392;
    wire [7:0] _455;
    reg [7:0] f_pout;
    wire _3695;
    wire [23:0] _457;
    wire [2:0] _3691;
    reg _3702;
    wire [7:0] _3766;
    wire [7:0] _6394;
    assign _475 = { _471,
                    _474 };
    assign _480 = 8'b00000000;
    assign _502 = _478 ? _501 : _481;
    assign _5 = _502;
    always @(posedge _439) begin
        if (_437)
            _481 <= _480;
        else
            _481 <= _5;
    end
    assign _713 = 3'b000;
    assign _754 = 3'b001;
    assign _755 = _753 ? _754 : _718;
    assign _716 = 3'b100;
    assign _715 = 3'b010;
    assign _717 = f_lane0_out ? _716 : _715;
    assign _718 = _711 ? _717 : _714;
    assign _756 = _696 ? _755 : _718;
    assign _758 = _507 ? _713 : _756;
    assign _760 = _505 ? _713 : _758;
    assign _8 = _760;
    always @(posedge _439) begin
        if (_437)
            _714 <= _713;
        else
            _714 <= _8;
    end
    assign _1031 = { _545,
                     _1024,
                     _1027,
                     _1030,
                     gnd,
                     _714 };
    assign _1006 = _1004 ? _754 : _969;
    assign _968 = f_lane1_out ? _716 : _715;
    assign _969 = _962 ? _968 : _965;
    assign _1007 = _947 ? _1006 : _969;
    assign _1009 = _765 ? _713 : _1007;
    assign _1011 = _763 ? _713 : _1009;
    assign _9 = _1011;
    always @(posedge _439) begin
        if (_437)
            _965 <= _713;
        else
            _965 <= _9;
    end
    assign _1021 = { _800,
                     _1014,
                     _1017,
                     _1020,
                     gnd,
                     _965 };
    assign _1032 = { _1021,
                     _1031 };
    assign _1141 = 8'b00000001;
    assign _1142 = _1136 + _1141;
    assign _1137 = 8'b11111111;
    assign _1138 = _1136 == _1137;
    assign _1139 = ~ _1138;
    assign _1130 = ~ g_rx_push_0;
    assign _1127 = _1101 == _713;
    assign _1128 = ~ _1127;
    assign _1124 = _512 | _545;
    assign _1121 = ~ _1068;
    assign _1122 = _505 & _1121;
    assign _1123 = _1122 & _413;
    assign _1125 = _1123 & _1124;
    assign _1129 = _1125 & _1128;
    assign _1131 = _1129 & _1130;
    assign _1120 = _1114 & _1119;
    assign _1132 = _1120 | _1131;
    assign _1133 = _1132 | _39;
    assign _1140 = _1133 & _1139;
    assign _1143 = _1140 ? _1142 : _1136;
    assign _1145 = _16 ? _480 : _1143;
    assign _11 = _1145;
    always @(posedge _439) begin
        if (_437)
            _1136 <= _480;
        else
            _1136 <= _11;
    end
    assign _1260 = _1254 + _1141;
    assign _1256 = _1254 == _1137;
    assign _1257 = ~ _1256;
    assign _1248 = ~ g_rx_push;
    assign _1245 = _1217 == _713;
    assign _1246 = ~ _1245;
    assign _1242 = _770 | _800;
    assign _1239 = ~ _1184;
    assign _1240 = _763 & _1239;
    assign _1241 = _1240 & _356;
    assign _1243 = _1241 & _1242;
    assign _1247 = _1243 & _1246;
    assign _1249 = _1247 & _1248;
    assign _1119 = _360 ? _1118 : _1116;
    assign _1237 = _1234 & _1119;
    assign _1238 = _1236 | _1237;
    assign _1250 = _1238 | _1249;
    assign _1251 = _1250 | _38;
    assign _1258 = _1251 & _1257;
    assign _1261 = _1258 ? _1260 : _1254;
    assign _1263 = _16 ? _480 : _1261;
    assign _12 = _1263;
    always @(posedge _439) begin
        if (_437)
            _1254 <= _480;
        else
            _1254 <= _12;
    end
    assign _2365 = _2359 + _1141;
    assign _2361 = _2359 == _1137;
    assign _2362 = ~ _2361;
    assign _2355 = _2352 & _1116;
    assign _2356 = _2354 | _2355;
    assign _2363 = _2356 & _2362;
    assign _2366 = _2363 ? _2365 : _2359;
    assign _2368 = _16 ? _480 : _2366;
    assign _13 = _2368;
    always @(posedge _439) begin
        if (_437)
            _2359 <= _480;
        else
            _2359 <= _13;
    end
    assign _2380 = _2374 + _1141;
    assign _2376 = _2374 == _1137;
    assign _2377 = ~ _2376;
    assign _2378 = _2371 & _2377;
    assign _2381 = _2378 ? _2380 : _2374;
    assign _2383 = _16 ? _480 : _2381;
    assign _14 = _2383;
    always @(posedge _439) begin
        if (_437)
            _2374 <= _480;
        else
            _2374 <= _14;
    end
    assign _2404 = _2398 + _1141;
    assign _2400 = _2398 == _1137;
    assign _2401 = ~ _2400;
    assign _2402 = _2395 & _2401;
    assign _2405 = _2402 ? _2404 : _2398;
    assign _16 = host_drop_clear;
    assign _2407 = _16 ? _480 : _2405;
    assign _17 = _2407;
    always @(posedge _439) begin
        if (_437)
            _2398 <= _480;
        else
            _2398 <= _17;
    end
    assign _2408 = { _2398,
                     _2374,
                     _2359,
                     _1254,
                     _1136 };
    assign _2459 = 1'b0;
    assign _2461 = 1'b1;
    assign _2423 = f_act_en & _2422;
    assign _2457 = _2423 & _2456;
    assign _2462 = _2457 ? _2461 : _2460;
    assign _2464 = _31 ? _2459 : _2462;
    assign _19 = _2464;
    always @(posedge _439) begin
        if (_437)
            _2460 <= _2459;
        else
            _2460 <= _19;
    end
    assign _2473 = { _2471,
                     _2472 };
    assign _2546 = _2542 ? _2534 : _2545;
    assign _2548 = _31 ? _713 : _2546;
    assign _24 = _2548;
    always @(posedge _439) begin
        if (_437)
            _2545 <= _713;
        else
            _2545 <= _24;
    end
    assign _2541 = ~ _2540;
    assign _2531 = _2478 ? _754 : _715;
    assign _2527 = 3'b011;
    assign _2528 = _2494 ? _2527 : _716;
    assign _2532 = _2489 ? _2531 : _2528;
    assign _2523 = 3'b101;
    assign _2522 = 3'b110;
    assign _2524 = _2508 ? _2523 : _2522;
    assign _2521 = 3'b111;
    assign _2525 = _2510 ? _2524 : _2521;
    assign _2533 = _2504 ? _2532 : _2525;
    assign _2509 = _170 & _360;
    assign _2505 = _420 | _56;
    assign _2506 = _2505 | _29;
    assign _2507 = _2506 | _262;
    assign _2508 = f_sweeping & _2507;
    assign _2510 = _2508 | _2509;
    assign _2518 = _2510 | _2517;
    assign _2500 = f_image_valid & _2499;
    assign _2501 = ~ _2500;
    assign _2502 = _454 & _2501;
    assign _2492 = _27[1:1];
    assign _2493 = _2492 & _2471;
    assign _27 = host_lane_we;
    assign _2490 = _27[0:0];
    assign _2491 = _2490 & _2472;
    assign _2494 = _2491 | _2493;
    assign _2503 = _2494 | _2502;
    assign _2486 = _2387 | _2485;
    assign _2482 = _56 & _2476;
    assign _2487 = _2482 & _2486;
    assign _2480 = ~ _2476;
    assign _29 = host_cov_re;
    assign _2479 = _56 | _29;
    assign _2481 = _2479 & _2480;
    assign _2488 = _2481 | _2487;
    assign _2477 = ~ _2476;
    assign _2474 = _420 | _417;
    assign _2478 = _2474 & _2477;
    assign _2489 = _2478 | _2488;
    assign _2504 = _2489 | _2503;
    assign _2519 = _2504 | _2518;
    assign _2534 = _2519 ? _2533 : _713;
    assign _2536 = _2534 == _713;
    assign _2537 = ~ _2536;
    assign _2542 = _2537 & _2541;
    assign _2550 = _2542 ? _2461 : _2540;
    assign _31 = host_err_clear;
    assign _2552 = _31 ? _2459 : _2550;
    assign _32 = _2552;
    always @(posedge _439) begin
        if (_437)
            _2540 <= _2459;
        else
            _2540 <= _32;
    end
    assign _2393 = _2389 == _2392;
    assign _2394 = ~ _2393;
    assign _2388 = _2384 & _2387;
    assign _2395 = _2388 & _2394;
    assign _2559 = _2395 ? _2461 : _2557;
    assign _2561 = _2554 ? _2459 : _2559;
    assign _34 = _2561;
    always @(posedge _439) begin
        if (_437)
            _2557 <= _2459;
        else
            _2557 <= _34;
    end
    assign _2371 = _297 & _2370;
    assign _2566 = _2371 ? _2461 : _2564;
    assign _2568 = _2554 ? _2459 : _2566;
    assign _36 = _2568;
    always @(posedge _439) begin
        if (_437)
            _2564 <= _2459;
        else
            _2564 <= _36;
    end
    assign _2613 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2613;
    assign _38 = f_pkt_drop1;
    assign _2637 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2637;
    assign _39 = f_pkt_drop0;
    assign _2644 = _39 | _38;
    assign _2642 = _361 & _1118;
    assign _2353 = ~ _2352;
    assign _2346 = f_eng_wait & f_eng_push;
    assign _2354 = _2346 & _2353;
    assign _1235 = ~ _1234;
    assign _1231 = _1148 & _1230;
    assign _1236 = _1231 & _1235;
    assign _2639 = _1236 | _2354;
    assign _40 = _2639;
    assign _2640 = f_rx_push & _1116;
    assign _2641 = _2640 | _40;
    assign _2643 = _2641 | _2642;
    assign _2645 = _2643 | _2644;
    assign _2650 = _2645 ? _2461 : _2648;
    assign _2652 = _2554 ? _2459 : _2650;
    assign _41 = _2652;
    always @(posedge _439) begin
        if (_437)
            _2648 <= _2459;
        else
            _2648 <= _41;
    end
    assign _2657 = f_shadow0[61:61];
    assign _2656 = _1415[61:61];
    assign _2658 = _1297 ? _2657 : _2656;
    assign _2659 = f_entry_now & _2658;
    assign _2664 = _2659 ? _2461 : _2662;
    assign _45 = host_irq_ack;
    assign _2666 = _45 ? _2459 : _2664;
    assign _2668 = _2554 ? _2459 : _2666;
    assign _46 = _2668;
    always @(posedge _439) begin
        if (_437)
            _2662 <= _2459;
        else
            _2662 <= _46;
    end
    assign _2697 = f_policy == _2696;
    assign _2699 = _2697 ? _2461 : _2655;
    assign _2695 = f_policy == _3603;
    assign _2701 = _2695 ? _2461 : _2699;
    assign _2702 = f_viol_now ? _2701 : _2655;
    assign _2703 = _2307 ? _2655 : _2702;
    assign _2670 = _1269 == _2781;
    assign _2704 = _2670 ? _2703 : _2655;
    assign _2706 = _2554 ? _2459 : _2704;
    assign _47 = _2706;
    always @(posedge _439) begin
        if (_437)
            _2655 <= _2459;
        else
            _2655 <= _47;
    end
    assign _2721 = ~ _2720;
    assign _49 = host_tx_wm;
    assign _2714 = { gnd,
                     _49 };
    assign _2715 = _2714 < _362;
    assign _2716 = ~ _2715;
    assign _51 = host_tx_wm_en;
    assign _2717 = _51 & _2716;
    assign _2709 = 5'b00001;
    assign _2707 = 5'b00000;
    assign _53 = host_rx_wm;
    assign _2708 = _53 == _2707;
    assign _2710 = _2708 ? _2709 : _53;
    assign _2711 = { gnd,
                     _2710 };
    assign _2712 = f_rx_rc < _2711;
    assign _2713 = ~ _2712;
    assign _2718 = _2713 | _2717;
    assign _2722 = _2718 | _2721;
    assign _2723 = _2722 | _2655;
    assign _2724 = _2723 | _2662;
    assign _2826 = ~ f_host_cov_we;
    assign _2825 = ~ _2485;
    assign _2827 = _2825 & _2826;
    assign _2824 = 32'b00000000000000000000000000000000;
    assign _2818 = ~ f_sweeping;
    assign _2816 = ~ _2387;
    assign _2814 = ~ _2485;
    assign _56 = host_cov_we;
    assign _2813 = _56 & _2476;
    assign _2815 = _2813 & _2814;
    assign _2817 = _2815 & _2816;
    assign f_host_cov_we = _2817 & _2818;
    assign _2820 = _2485 | f_host_cov_we;
    assign _2807 = _73[11:0];
    assign _2804 = _2797 < _2794;
    assign _2805 = _2779 & _2804;
    assign _2806 = _2805 ? _2794 : _2797;
    assign _2808 = _2806 < _2807;
    assign _2809 = _2808 ? _2807 : _2806;
    assign _2810 = _2790 ? _2806 : _2809;
    assign _2796 = 12'b000000000000;
    assign _2757 = 12'b111111111111;
    assign _2754 = _2752[11:0];
    assign _2751 = 13'b0000000000000;
    assign _2748 = 10'b0000000000;
    assign _2749 = { _2748,
                     _2745 };
    assign _2750 = _2741 - _2749;
    always @* begin
        case (f_winner)
        0:
            _2725 = f_adjage0;
        1:
            _2725 = f_adjage1;
        2:
            _2725 = f_adjage2;
        default:
            _2725 = f_adjage3;
        endcase
    end
    assign _57 = _2725;
    always @(posedge _439) begin
        if (_437)
            _2745 <= _713;
        else
            _2745 <= _57;
    end
    assign _2746 = { _2748,
                     _2745 };
    assign _2731 = 13'b1111111111111;
    assign _2730 = _2728[12:0];
    assign _2726 = 16'b0001111111111111;
    assign _2729 = _2726 < _2728;
    assign _2732 = _2729 ? _2731 : _2730;
    assign _58 = _2732;
    always @(posedge _439) begin
        if (_437)
            _2741 <= _2751;
        else
            _2741 <= _58;
    end
    assign _2747 = _2741 < _2746;
    assign _2752 = _2747 ? _2751 : _2750;
    assign _2738 = 13'b0111111111111;
    assign _2753 = _2738 < _2752;
    assign _2756 = _2753 ? _2757 : _2754;
    assign _2733 = 16'b1111111111111111;
    assign _2734 = _2728 == _2733;
    assign _59 = _2734;
    always @(posedge _439) begin
        if (_437)
            _2737 <= _2459;
        else
            _2737 <= _59;
    end
    assign _2758 = _2737 ? _2757 : _2756;
    assign _60 = _2758;
    always @(posedge _439) begin
        if (_437)
            _2797 <= _2796;
        else
            _2797 <= _60;
    end
    assign _2761 = _2728[11:0];
    always @* begin
        case (f_winner)
        0:
            _2727 = _1360;
        1:
            _2727 = _1821;
        2:
            _2727 = _1988;
        default:
            _2727 = _2155;
        endcase
    end
    always @* begin
        case (_2727)
        0:
            _2728 = f_clk0;
        1:
            _2728 = _1366;
        2:
            _2728 = _1369;
        default:
            _2728 = _1369;
        endcase
    end
    assign _2759 = 16'b0000111111111111;
    assign _2760 = _2759 < _2728;
    assign _2763 = _2760 ? _2757 : _2761;
    assign _61 = _2763;
    always @(posedge _439) begin
        if (_437)
            _2794 <= _2796;
        else
            _2794 <= _61;
    end
    assign _2798 = _2794 < _2797;
    assign _2799 = _2779 & _2798;
    assign _2800 = _2799 ? _2794 : _2797;
    assign _2791 = _73[23:12];
    assign _2801 = _2791 < _2800;
    assign _2802 = _2801 ? _2791 : _2800;
    assign _2790 = _2774 == _480;
    assign _2803 = _2790 ? _2800 : _2802;
    assign _2786 = _2784[7:0];
    assign _2781 = 2'b10;
    assign _2780 = 2'b01;
    assign _2765 = _2389 == _2392;
    assign _2764 = _2384 & _2387;
    assign _2766 = _2764 & _2765;
    assign _62 = _2766;
    always @(posedge _439) begin
        if (_437)
            _2779 <= _2459;
        else
            _2779 <= _62;
    end
    assign _2782 = _2779 ? _2781 : _2780;
    assign _2776 = 7'b0000000;
    assign _2783 = { _2776,
                     _2782 };
    assign _2774 = _73[31:24];
    assign _2775 = { gnd,
                     _2774 };
    assign _2784 = _2775 + _2783;
    assign _2785 = _2784[8:8];
    assign _2788 = _2785 ? _1137 : _2786;
    assign _2811 = { _2788,
                     _2803,
                     _2810 };
    assign _64 = host_cov_wdata;
    assign _2812 = _2485 ? _2811 : _64;
    always @(posedge _439) begin
        if (_2820)
            _2821[_2773] <= _2812;
    end
    assign _65 = _2392;
    always @(posedge _439) begin
        if (_437)
            _2772 <= _480;
        else
            _2772 <= _65;
    end
    assign _2389 = { _1295,
                     f_winner };
    assign _66 = _2389;
    always @(posedge _439) begin
        if (_437)
            _2392 <= _480;
        else
            _2392 <= _66;
    end
    assign _68 = host_cov_addr;
    assign _2769 = _2387 ? _2392 : _68;
    assign _2767 = ~ _2387;
    assign _70 = host_cover_en;
    assign _2384 = _2307 & _70;
    assign _2768 = _2384 & _2767;
    assign _71 = _2768;
    always @(posedge _439) begin
        if (_437)
            _2387 <= _2459;
        else
            _2387 <= _71;
    end
    assign _72 = _2387;
    always @(posedge _439) begin
        if (_437)
            _2485 <= _2459;
        else
            _2485 <= _72;
    end
    assign _2773 = _2485 ? _2772 : _2769;
    assign _2822 = _2821[_2773];
    always @(posedge _439) begin
        if (_2827)
            _2828 <= _2822;
    end
    assign _73 = _2828;
    assign _2829 = ~ f_sweeping;
    assign _2830 = _2476 & _2829;
    assign _2832 = _2830 ? _73 : _2824;
    assign _3380 = _2837 == _2521;
    assign _3381 = _2834 & _3380;
    assign _3378 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _439) begin
        if (_437)
            _3382 <= _3378;
        else
            if (_3381)
                _3382 <= _94;
    end
    assign _3374 = _2837 == _2522;
    assign _3375 = _2834 & _3374;
    always @(posedge _439) begin
        if (_437)
            _3376 <= _3378;
        else
            if (_3375)
                _3376 <= _94;
    end
    assign _3368 = _2837 == _2523;
    assign _3369 = _2834 & _3368;
    always @(posedge _439) begin
        if (_437)
            _3370 <= _3378;
        else
            if (_3369)
                _3370 <= _94;
    end
    assign _3362 = _2837 == _716;
    assign _3363 = _2834 & _3362;
    always @(posedge _439) begin
        if (_437)
            _3364 <= _3378;
        else
            if (_3363)
                _3364 <= _94;
    end
    assign _3356 = _2837 == _2527;
    assign _3357 = _2834 & _3356;
    always @(posedge _439) begin
        if (_437)
            _3358 <= _3378;
        else
            if (_3357)
                _3358 <= _94;
    end
    assign _3350 = _2837 == _715;
    assign _3351 = _2834 & _3350;
    always @(posedge _439) begin
        if (_437)
            _3352 <= _3378;
        else
            if (_3351)
                _3352 <= _94;
    end
    assign _3344 = _2837 == _754;
    assign _3345 = _2834 & _3344;
    always @(posedge _439) begin
        if (_437)
            _3346 <= _3378;
        else
            if (_3345)
                _3346 <= _94;
    end
    assign _2839 = _2837 + _754;
    assign _2840 = _2834 ? _2839 : _2837;
    assign _76 = _2840;
    always @(posedge _439) begin
        if (_437)
            _2837 <= _713;
        else
            _2837 <= _76;
    end
    assign _3338 = _2837 == _713;
    assign _3339 = _2834 & _3338;
    assign _3308 = _3198 - _3303;
    assign _2848 = 29'b00000000000000000000000000000;
    assign _2850 = 29'b00000000000000000000000000001;
    assign _2851 = ts_hi_m1_n - _2850;
    assign _2844 = ts_reg[2:0];
    assign _2846 = _2844 == _2521;
    assign _2852 = _2846 ? _2851 : ts_hi_m1_n;
    assign _77 = _2852;
    always @(posedge _439) begin
        if (_437)
            ts_hi_m1_n <= _2848;
        else
            ts_hi_m1_n <= _77;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3305 = ts_reg[31:3];
    assign _2870 = _2857 + _754;
    assign _2866 = _2857 == _2521;
    assign _2867 = ~ _2866;
    assign _2864 = _1766[0:0];
    assign _2868 = _2864 & _2867;
    assign _2871 = _2868 ? _2870 : _2857;
    assign _2861 = _1766[0:0];
    assign _2862 = ~ _2861;
    assign _2859 = f_changed[0:0];
    assign _2858 = f_chg_now[0:0];
    assign _2860 = _2858 & _2859;
    assign _2863 = _2860 & _2862;
    assign _2873 = _2863 ? _754 : _2871;
    assign _2854 = _1269 == _2780;
    assign _2874 = _2854 ? _2873 : _2857;
    assign _78 = _2874;
    always @(posedge _439) begin
        if (_437)
            _2857 <= _713;
        else
            _2857 <= _78;
    end
    assign _3296 = _1766[0:0];
    assign _3298 = _3296 ? _2857 : _713;
    assign _2891 = _2878 + _754;
    assign _2887 = _2878 == _2521;
    assign _2888 = ~ _2887;
    assign _2885 = _1766[1:1];
    assign _2889 = _2885 & _2888;
    assign _2892 = _2889 ? _2891 : _2878;
    assign _2882 = _1766[1:1];
    assign _2883 = ~ _2882;
    assign _2880 = f_changed[1:1];
    assign _2879 = f_chg_now[1:1];
    assign _2881 = _2879 & _2880;
    assign _2884 = _2881 & _2883;
    assign _2894 = _2884 ? _754 : _2892;
    assign _2875 = _1269 == _2780;
    assign _2895 = _2875 ? _2894 : _2878;
    assign _79 = _2895;
    always @(posedge _439) begin
        if (_437)
            _2878 <= _713;
        else
            _2878 <= _79;
    end
    assign _3293 = _1766[1:1];
    assign _3295 = _3293 ? _2878 : _713;
    assign _3299 = _3255 ? _3298 : _3295;
    assign _2912 = _2899 + _754;
    assign _2908 = _2899 == _2521;
    assign _2909 = ~ _2908;
    assign _2906 = _1766[2:2];
    assign _2910 = _2906 & _2909;
    assign _2913 = _2910 ? _2912 : _2899;
    assign _2903 = _1766[2:2];
    assign _2904 = ~ _2903;
    assign _2901 = f_changed[2:2];
    assign _2900 = f_chg_now[2:2];
    assign _2902 = _2900 & _2901;
    assign _2905 = _2902 & _2904;
    assign _2915 = _2905 ? _754 : _2913;
    assign _2896 = _1269 == _2780;
    assign _2916 = _2896 ? _2915 : _2899;
    assign _80 = _2916;
    always @(posedge _439) begin
        if (_437)
            _2899 <= _713;
        else
            _2899 <= _80;
    end
    assign _3289 = _1766[2:2];
    assign _3291 = _3289 ? _2899 : _713;
    assign _2933 = _2920 + _754;
    assign _2929 = _2920 == _2521;
    assign _2930 = ~ _2929;
    assign _2927 = _1766[3:3];
    assign _2931 = _2927 & _2930;
    assign _2934 = _2931 ? _2933 : _2920;
    assign _2924 = _1766[3:3];
    assign _2925 = ~ _2924;
    assign _2922 = f_changed[3:3];
    assign _2921 = f_chg_now[3:3];
    assign _2923 = _2921 & _2922;
    assign _2926 = _2923 & _2925;
    assign _2936 = _2926 ? _754 : _2934;
    assign _2917 = _1269 == _2780;
    assign _2937 = _2917 ? _2936 : _2920;
    assign _81 = _2937;
    always @(posedge _439) begin
        if (_437)
            _2920 <= _713;
        else
            _2920 <= _81;
    end
    assign _3286 = _1766[3:3];
    assign _3288 = _3286 ? _2920 : _713;
    assign _3292 = _3258 ? _3291 : _3288;
    assign _3300 = _3257 ? _3299 : _3292;
    assign _2954 = _2941 + _754;
    assign _2950 = _2941 == _2521;
    assign _2951 = ~ _2950;
    assign _2948 = _1766[4:4];
    assign _2952 = _2948 & _2951;
    assign _2955 = _2952 ? _2954 : _2941;
    assign _2945 = _1766[4:4];
    assign _2946 = ~ _2945;
    assign _2943 = f_changed[4:4];
    assign _2942 = f_chg_now[4:4];
    assign _2944 = _2942 & _2943;
    assign _2947 = _2944 & _2946;
    assign _2957 = _2947 ? _754 : _2955;
    assign _2938 = _1269 == _2780;
    assign _2958 = _2938 ? _2957 : _2941;
    assign _82 = _2958;
    always @(posedge _439) begin
        if (_437)
            _2941 <= _713;
        else
            _2941 <= _82;
    end
    assign _3281 = _1766[4:4];
    assign _3283 = _3281 ? _2941 : _713;
    assign _2975 = _2962 + _754;
    assign _2971 = _2962 == _2521;
    assign _2972 = ~ _2971;
    assign _2969 = _1766[5:5];
    assign _2973 = _2969 & _2972;
    assign _2976 = _2973 ? _2975 : _2962;
    assign _2966 = _1766[5:5];
    assign _2967 = ~ _2966;
    assign _2964 = f_changed[5:5];
    assign _2963 = f_chg_now[5:5];
    assign _2965 = _2963 & _2964;
    assign _2968 = _2965 & _2967;
    assign _2978 = _2968 ? _754 : _2976;
    assign _2959 = _1269 == _2780;
    assign _2979 = _2959 ? _2978 : _2962;
    assign _83 = _2979;
    always @(posedge _439) begin
        if (_437)
            _2962 <= _713;
        else
            _2962 <= _83;
    end
    assign _3278 = _1766[5:5];
    assign _3280 = _3278 ? _2962 : _713;
    assign _3284 = _3262 ? _3283 : _3280;
    assign _2996 = _2983 + _754;
    assign _2992 = _2983 == _2521;
    assign _2993 = ~ _2992;
    assign _2990 = _1766[6:6];
    assign _2994 = _2990 & _2993;
    assign _2997 = _2994 ? _2996 : _2983;
    assign _2987 = _1766[6:6];
    assign _2988 = ~ _2987;
    assign _2985 = f_changed[6:6];
    assign _2984 = f_chg_now[6:6];
    assign _2986 = _2984 & _2985;
    assign _2989 = _2986 & _2988;
    assign _2999 = _2989 ? _754 : _2997;
    assign _2980 = _1269 == _2780;
    assign _3000 = _2980 ? _2999 : _2983;
    assign _84 = _3000;
    always @(posedge _439) begin
        if (_437)
            _2983 <= _713;
        else
            _2983 <= _84;
    end
    assign _3274 = _1766[6:6];
    assign _3276 = _3274 ? _2983 : _713;
    assign _3017 = _3004 + _754;
    assign _3013 = _3004 == _2521;
    assign _3014 = ~ _3013;
    assign _3011 = _1766[7:7];
    assign _3015 = _3011 & _3014;
    assign _3018 = _3015 ? _3017 : _3004;
    assign _3008 = _1766[7:7];
    assign _3009 = ~ _3008;
    assign _3006 = f_changed[7:7];
    assign _3005 = f_chg_now[7:7];
    assign _3007 = _3005 & _3006;
    assign _3010 = _3007 & _3009;
    assign _3020 = _3010 ? _754 : _3018;
    assign _3001 = _1269 == _2780;
    assign _3021 = _3001 ? _3020 : _3004;
    assign _85 = _3021;
    always @(posedge _439) begin
        if (_437)
            _3004 <= _713;
        else
            _3004 <= _85;
    end
    assign _3271 = _1766[7:7];
    assign _3273 = _3271 ? _3004 : _713;
    assign _3277 = _3265 ? _3276 : _3273;
    assign _3285 = _3264 ? _3284 : _3277;
    assign _3301 = _3261 ? _3300 : _3285;
    assign _3266 = _1795[7:7];
    assign _3265 = _1795[6:6];
    assign _3267 = _3265 | _3266;
    assign _3263 = _1795[5:5];
    assign _3262 = _1795[4:4];
    assign _3264 = _3262 | _3263;
    assign _3268 = _3264 | _3267;
    assign _3259 = _1795[3:3];
    assign _3258 = _1795[2:2];
    assign _3260 = _3258 | _3259;
    assign _3256 = _1795[1:1];
    assign _3255 = _1795[0:0];
    assign _3257 = _3255 | _3256;
    assign _3261 = _3257 | _3260;
    assign _3269 = _3261 | _3268;
    assign _3302 = _3269 ? _3301 : _713;
    assign _3039 = _3026 + _754;
    assign _3035 = _3026 == _2521;
    assign _3036 = ~ _3035;
    assign _3033 = f_changed[0:0];
    assign _3037 = _3033 & _3036;
    assign _3040 = _3037 ? _3039 : _3026;
    assign _3030 = f_changed[0:0];
    assign _3031 = ~ _3030;
    assign _3029 = f_chg_now[0:0];
    assign _3032 = _3029 & _3031;
    assign _3042 = _3032 ? _754 : _3040;
    assign _3023 = _1269 == _2781;
    assign _3028 = _3023 ? _713 : _3026;
    assign _3022 = _1269 == _2780;
    assign _3043 = _3022 ? _3042 : _3028;
    assign _86 = _3043;
    always @(posedge _439) begin
        if (_437)
            _3026 <= _713;
        else
            _3026 <= _86;
    end
    assign _3244 = f_watch[0:0];
    assign _3243 = f_changed[0:0];
    assign _3245 = _3243 & _3244;
    assign _3247 = _3245 ? _3026 : _713;
    assign _3061 = _3048 + _754;
    assign _3057 = _3048 == _2521;
    assign _3058 = ~ _3057;
    assign _3055 = f_changed[1:1];
    assign _3059 = _3055 & _3058;
    assign _3062 = _3059 ? _3061 : _3048;
    assign _3052 = f_changed[1:1];
    assign _3053 = ~ _3052;
    assign _3051 = f_chg_now[1:1];
    assign _3054 = _3051 & _3053;
    assign _3064 = _3054 ? _754 : _3062;
    assign _3045 = _1269 == _2781;
    assign _3050 = _3045 ? _713 : _3048;
    assign _3044 = _1269 == _2780;
    assign _3065 = _3044 ? _3064 : _3050;
    assign _87 = _3065;
    always @(posedge _439) begin
        if (_437)
            _3048 <= _713;
        else
            _3048 <= _87;
    end
    assign _3239 = f_watch[1:1];
    assign _3238 = f_changed[1:1];
    assign _3240 = _3238 & _3239;
    assign _3242 = _3240 ? _3048 : _713;
    assign _3248 = _3242 < _3247;
    assign _3249 = _3248 ? _3247 : _3242;
    assign _3083 = _3070 + _754;
    assign _3079 = _3070 == _2521;
    assign _3080 = ~ _3079;
    assign _3077 = f_changed[2:2];
    assign _3081 = _3077 & _3080;
    assign _3084 = _3081 ? _3083 : _3070;
    assign _3074 = f_changed[2:2];
    assign _3075 = ~ _3074;
    assign _3073 = f_chg_now[2:2];
    assign _3076 = _3073 & _3075;
    assign _3086 = _3076 ? _754 : _3084;
    assign _3067 = _1269 == _2781;
    assign _3072 = _3067 ? _713 : _3070;
    assign _3066 = _1269 == _2780;
    assign _3087 = _3066 ? _3086 : _3072;
    assign _88 = _3087;
    always @(posedge _439) begin
        if (_437)
            _3070 <= _713;
        else
            _3070 <= _88;
    end
    assign _3232 = f_watch[2:2];
    assign _3231 = f_changed[2:2];
    assign _3233 = _3231 & _3232;
    assign _3235 = _3233 ? _3070 : _713;
    assign _3105 = _3092 + _754;
    assign _3101 = _3092 == _2521;
    assign _3102 = ~ _3101;
    assign _3099 = f_changed[3:3];
    assign _3103 = _3099 & _3102;
    assign _3106 = _3103 ? _3105 : _3092;
    assign _3096 = f_changed[3:3];
    assign _3097 = ~ _3096;
    assign _3095 = f_chg_now[3:3];
    assign _3098 = _3095 & _3097;
    assign _3108 = _3098 ? _754 : _3106;
    assign _3089 = _1269 == _2781;
    assign _3094 = _3089 ? _713 : _3092;
    assign _3088 = _1269 == _2780;
    assign _3109 = _3088 ? _3108 : _3094;
    assign _89 = _3109;
    always @(posedge _439) begin
        if (_437)
            _3092 <= _713;
        else
            _3092 <= _89;
    end
    assign _3227 = f_watch[3:3];
    assign _3226 = f_changed[3:3];
    assign _3228 = _3226 & _3227;
    assign _3230 = _3228 ? _3092 : _713;
    assign _3236 = _3230 < _3235;
    assign _3237 = _3236 ? _3235 : _3230;
    assign _3250 = _3237 < _3249;
    assign _3251 = _3250 ? _3249 : _3237;
    assign _3127 = _3114 + _754;
    assign _3123 = _3114 == _2521;
    assign _3124 = ~ _3123;
    assign _3121 = f_changed[4:4];
    assign _3125 = _3121 & _3124;
    assign _3128 = _3125 ? _3127 : _3114;
    assign _3118 = f_changed[4:4];
    assign _3119 = ~ _3118;
    assign _3117 = f_chg_now[4:4];
    assign _3120 = _3117 & _3119;
    assign _3130 = _3120 ? _754 : _3128;
    assign _3111 = _1269 == _2781;
    assign _3116 = _3111 ? _713 : _3114;
    assign _3110 = _1269 == _2780;
    assign _3131 = _3110 ? _3130 : _3116;
    assign _90 = _3131;
    always @(posedge _439) begin
        if (_437)
            _3114 <= _713;
        else
            _3114 <= _90;
    end
    assign _3218 = f_watch[4:4];
    assign _3217 = f_changed[4:4];
    assign _3219 = _3217 & _3218;
    assign _3221 = _3219 ? _3114 : _713;
    assign _3149 = _3136 + _754;
    assign _3145 = _3136 == _2521;
    assign _3146 = ~ _3145;
    assign _3143 = f_changed[5:5];
    assign _3147 = _3143 & _3146;
    assign _3150 = _3147 ? _3149 : _3136;
    assign _3140 = f_changed[5:5];
    assign _3141 = ~ _3140;
    assign _3139 = f_chg_now[5:5];
    assign _3142 = _3139 & _3141;
    assign _3152 = _3142 ? _754 : _3150;
    assign _3133 = _1269 == _2781;
    assign _3138 = _3133 ? _713 : _3136;
    assign _3132 = _1269 == _2780;
    assign _3153 = _3132 ? _3152 : _3138;
    assign _91 = _3153;
    always @(posedge _439) begin
        if (_437)
            _3136 <= _713;
        else
            _3136 <= _91;
    end
    assign _3213 = f_watch[5:5];
    assign _3212 = f_changed[5:5];
    assign _3214 = _3212 & _3213;
    assign _3216 = _3214 ? _3136 : _713;
    assign _3222 = _3216 < _3221;
    assign _3223 = _3222 ? _3221 : _3216;
    assign _3171 = _3158 + _754;
    assign _3167 = _3158 == _2521;
    assign _3168 = ~ _3167;
    assign _3165 = f_changed[6:6];
    assign _3169 = _3165 & _3168;
    assign _3172 = _3169 ? _3171 : _3158;
    assign _3162 = f_changed[6:6];
    assign _3163 = ~ _3162;
    assign _3161 = f_chg_now[6:6];
    assign _3164 = _3161 & _3163;
    assign _3174 = _3164 ? _754 : _3172;
    assign _3155 = _1269 == _2781;
    assign _3160 = _3155 ? _713 : _3158;
    assign _3154 = _1269 == _2780;
    assign _3175 = _3154 ? _3174 : _3160;
    assign _92 = _3175;
    always @(posedge _439) begin
        if (_437)
            _3158 <= _713;
        else
            _3158 <= _92;
    end
    assign _3206 = f_watch[6:6];
    assign _3205 = f_changed[6:6];
    assign _3207 = _3205 & _3206;
    assign _3209 = _3207 ? _3158 : _713;
    assign _3193 = _3180 + _754;
    assign _3189 = _3180 == _2521;
    assign _3190 = ~ _3189;
    assign _3187 = f_changed[7:7];
    assign _3191 = _3187 & _3190;
    assign _3194 = _3191 ? _3193 : _3180;
    assign _3184 = f_changed[7:7];
    assign _3185 = ~ _3184;
    assign _3183 = f_chg_now[7:7];
    assign _3186 = _3183 & _3185;
    assign _3196 = _3186 ? _754 : _3194;
    assign _3177 = _1269 == _2781;
    assign _3182 = _3177 ? _713 : _3180;
    assign _3176 = _1269 == _2780;
    assign _3197 = _3176 ? _3196 : _3182;
    assign _93 = _3197;
    always @(posedge _439) begin
        if (_437)
            _3180 <= _713;
        else
            _3180 <= _93;
    end
    assign _3201 = f_watch[7:7];
    assign _3200 = f_changed[7:7];
    assign _3202 = _3200 & _3201;
    assign _3204 = _3202 ? _3180 : _713;
    assign _3210 = _3204 < _3209;
    assign _3211 = _3210 ? _3209 : _3204;
    assign _3224 = _3211 < _3223;
    assign _3225 = _3224 ? _3223 : _3211;
    assign _3252 = _3225 < _3251;
    assign _3253 = _3252 ? _3251 : _3225;
    assign _3254 = f_unexp_now ? _3253 : _713;
    assign _3303 = f_amb_now ? _3302 : _3254;
    assign _3198 = ts_reg[2:0];
    assign _3304 = _3198 < _3303;
    assign _3307 = _3304 ? ts_hi_m1 : _3305;
    assign _3309 = { _3307,
                     _3308 };
    assign _3313 = { _3309,
                     _1295,
                     _3312,
                     f_pins_s };
    always @(posedge _439) begin
        if (_437)
            _3316 <= _3378;
        else
            _3316 <= _3313;
    end
    assign _94 = _3316;
    always @(posedge _439) begin
        if (_437)
            _3340 <= _3378;
        else
            if (_3339)
                _3340 <= _94;
    end
    assign _3333 = _3331 + _754;
    assign _2719 = 4'b0000;
    assign _3322 = 4'b0001;
    assign _3323 = _95 + _3322;
    assign _3321 = _95 - _3322;
    assign _3324 = _2834 ? _3323 : _3321;
    assign _2369 = 4'b1000;
    assign _2370 = _95 == _2369;
    assign _2833 = ~ _2370;
    assign _2834 = _297 & _2833;
    assign _3319 = _2834 ^ _3318;
    assign _3325 = _3319 ? _3324 : _95;
    always @(posedge _439) begin
        if (_437)
            _3328 <= _2719;
        else
            _3328 <= _3325;
    end
    assign _95 = _3328;
    assign _2720 = _95 == _2719;
    assign _3317 = ~ _2720;
    assign _97 = host_vlog_pop;
    assign _3318 = _97 & _3317;
    assign _3334 = _3318 ? _3333 : _3331;
    assign _98 = _3334;
    always @(posedge _439) begin
        if (_437)
            _3331 <= _713;
        else
            _3331 <= _98;
    end
    always @* begin
        case (_3331)
        0:
            _3383 = _3340;
        1:
            _3383 = _3346;
        2:
            _3383 = _3352;
        3:
            _3383 = _3358;
        4:
            _3383 = _3364;
        5:
            _3383 = _3370;
        6:
            _3383 = _3376;
        default:
            _3383 = _3382;
        endcase
    end
    assign _3595 = 5'b11111;
    assign _3596 = _101 == _3595;
    assign _3597 = _3389 & _3596;
    always @(posedge _439) begin
        if (_437)
            _3598 <= _480;
        else
            if (_3597)
                _3598 <= _300;
    end
    assign _3589 = 5'b11110;
    assign _3590 = _101 == _3589;
    assign _3591 = _3389 & _3590;
    always @(posedge _439) begin
        if (_437)
            _3592 <= _480;
        else
            if (_3591)
                _3592 <= _300;
    end
    assign _3583 = 5'b11101;
    assign _3584 = _101 == _3583;
    assign _3585 = _3389 & _3584;
    always @(posedge _439) begin
        if (_437)
            _3586 <= _480;
        else
            if (_3585)
                _3586 <= _300;
    end
    assign _3577 = 5'b11100;
    assign _3578 = _101 == _3577;
    assign _3579 = _3389 & _3578;
    always @(posedge _439) begin
        if (_437)
            _3580 <= _480;
        else
            if (_3579)
                _3580 <= _300;
    end
    assign _3571 = 5'b11011;
    assign _3572 = _101 == _3571;
    assign _3573 = _3389 & _3572;
    always @(posedge _439) begin
        if (_437)
            _3574 <= _480;
        else
            if (_3573)
                _3574 <= _300;
    end
    assign _3565 = 5'b11010;
    assign _3566 = _101 == _3565;
    assign _3567 = _3389 & _3566;
    always @(posedge _439) begin
        if (_437)
            _3568 <= _480;
        else
            if (_3567)
                _3568 <= _300;
    end
    assign _3559 = 5'b11001;
    assign _3560 = _101 == _3559;
    assign _3561 = _3389 & _3560;
    always @(posedge _439) begin
        if (_437)
            _3562 <= _480;
        else
            if (_3561)
                _3562 <= _300;
    end
    assign _3553 = 5'b11000;
    assign _3554 = _101 == _3553;
    assign _3555 = _3389 & _3554;
    always @(posedge _439) begin
        if (_437)
            _3556 <= _480;
        else
            if (_3555)
                _3556 <= _300;
    end
    assign _3547 = 5'b10111;
    assign _3548 = _101 == _3547;
    assign _3549 = _3389 & _3548;
    always @(posedge _439) begin
        if (_437)
            _3550 <= _480;
        else
            if (_3549)
                _3550 <= _300;
    end
    assign _3541 = 5'b10110;
    assign _3542 = _101 == _3541;
    assign _3543 = _3389 & _3542;
    always @(posedge _439) begin
        if (_437)
            _3544 <= _480;
        else
            if (_3543)
                _3544 <= _300;
    end
    assign _3535 = 5'b10101;
    assign _3536 = _101 == _3535;
    assign _3537 = _3389 & _3536;
    always @(posedge _439) begin
        if (_437)
            _3538 <= _480;
        else
            if (_3537)
                _3538 <= _300;
    end
    assign _3529 = 5'b10100;
    assign _3530 = _101 == _3529;
    assign _3531 = _3389 & _3530;
    always @(posedge _439) begin
        if (_437)
            _3532 <= _480;
        else
            if (_3531)
                _3532 <= _300;
    end
    assign _3523 = 5'b10011;
    assign _3524 = _101 == _3523;
    assign _3525 = _3389 & _3524;
    always @(posedge _439) begin
        if (_437)
            _3526 <= _480;
        else
            if (_3525)
                _3526 <= _300;
    end
    assign _3517 = 5'b10010;
    assign _3518 = _101 == _3517;
    assign _3519 = _3389 & _3518;
    always @(posedge _439) begin
        if (_437)
            _3520 <= _480;
        else
            if (_3519)
                _3520 <= _300;
    end
    assign _3511 = 5'b10001;
    assign _3512 = _101 == _3511;
    assign _3513 = _3389 & _3512;
    always @(posedge _439) begin
        if (_437)
            _3514 <= _480;
        else
            if (_3513)
                _3514 <= _300;
    end
    assign _3505 = 5'b10000;
    assign _3506 = _101 == _3505;
    assign _3507 = _3389 & _3506;
    always @(posedge _439) begin
        if (_437)
            _3508 <= _480;
        else
            if (_3507)
                _3508 <= _300;
    end
    assign _3499 = 5'b01111;
    assign _3500 = _101 == _3499;
    assign _3501 = _3389 & _3500;
    always @(posedge _439) begin
        if (_437)
            _3502 <= _480;
        else
            if (_3501)
                _3502 <= _300;
    end
    assign _3493 = 5'b01110;
    assign _3494 = _101 == _3493;
    assign _3495 = _3389 & _3494;
    always @(posedge _439) begin
        if (_437)
            _3496 <= _480;
        else
            if (_3495)
                _3496 <= _300;
    end
    assign _3487 = 5'b01101;
    assign _3488 = _101 == _3487;
    assign _3489 = _3389 & _3488;
    always @(posedge _439) begin
        if (_437)
            _3490 <= _480;
        else
            if (_3489)
                _3490 <= _300;
    end
    assign _3481 = 5'b01100;
    assign _3482 = _101 == _3481;
    assign _3483 = _3389 & _3482;
    always @(posedge _439) begin
        if (_437)
            _3484 <= _480;
        else
            if (_3483)
                _3484 <= _300;
    end
    assign _3475 = 5'b01011;
    assign _3476 = _101 == _3475;
    assign _3477 = _3389 & _3476;
    always @(posedge _439) begin
        if (_437)
            _3478 <= _480;
        else
            if (_3477)
                _3478 <= _300;
    end
    assign _3469 = 5'b01010;
    assign _3470 = _101 == _3469;
    assign _3471 = _3389 & _3470;
    always @(posedge _439) begin
        if (_437)
            _3472 <= _480;
        else
            if (_3471)
                _3472 <= _300;
    end
    assign _3463 = 5'b01001;
    assign _3464 = _101 == _3463;
    assign _3465 = _3389 & _3464;
    always @(posedge _439) begin
        if (_437)
            _3466 <= _480;
        else
            if (_3465)
                _3466 <= _300;
    end
    assign _3457 = 5'b01000;
    assign _3458 = _101 == _3457;
    assign _3459 = _3389 & _3458;
    always @(posedge _439) begin
        if (_437)
            _3460 <= _480;
        else
            if (_3459)
                _3460 <= _300;
    end
    assign _3451 = 5'b00111;
    assign _3452 = _101 == _3451;
    assign _3453 = _3389 & _3452;
    always @(posedge _439) begin
        if (_437)
            _3454 <= _480;
        else
            if (_3453)
                _3454 <= _300;
    end
    assign _3445 = 5'b00110;
    assign _3446 = _101 == _3445;
    assign _3447 = _3389 & _3446;
    always @(posedge _439) begin
        if (_437)
            _3448 <= _480;
        else
            if (_3447)
                _3448 <= _300;
    end
    assign _3439 = 5'b00101;
    assign _3440 = _101 == _3439;
    assign _3441 = _3389 & _3440;
    always @(posedge _439) begin
        if (_437)
            _3442 <= _480;
        else
            if (_3441)
                _3442 <= _300;
    end
    assign _3433 = 5'b00100;
    assign _3434 = _101 == _3433;
    assign _3435 = _3389 & _3434;
    always @(posedge _439) begin
        if (_437)
            _3436 <= _480;
        else
            if (_3435)
                _3436 <= _300;
    end
    assign _3427 = 5'b00011;
    assign _3428 = _101 == _3427;
    assign _3429 = _3389 & _3428;
    always @(posedge _439) begin
        if (_437)
            _3430 <= _480;
        else
            if (_3429)
                _3430 <= _300;
    end
    assign _3421 = 5'b00010;
    assign _3422 = _101 == _3421;
    assign _3423 = _3389 & _3422;
    always @(posedge _439) begin
        if (_437)
            _3424 <= _480;
        else
            if (_3423)
                _3424 <= _300;
    end
    assign _3416 = _101 == _2709;
    assign _3417 = _3389 & _3416;
    always @(posedge _439) begin
        if (_437)
            _3418 <= _480;
        else
            if (_3417)
                _3418 <= _300;
    end
    assign _3396 = f_rx_rc[4:0];
    assign _3397 = _3395 + _3396;
    assign _3391 = _101 + _2709;
    assign _3392 = _3389 ? _3391 : _101;
    assign _3398 = _298 ? _3397 : _3392;
    always @(posedge _439) begin
        if (_437)
            _3401 <= _2707;
        else
            _3401 <= _3398;
    end
    assign _101 = _3401;
    assign _3410 = _101 == _2707;
    assign _3411 = _3389 & _3410;
    always @(posedge _439) begin
        if (_437)
            _3412 <= _480;
        else
            if (_3411)
                _3412 <= _300;
    end
    assign _3405 = _3395 + _2709;
    assign _3406 = _3403 ? _3405 : _3395;
    assign _102 = _3406;
    always @(posedge _439) begin
        if (_437)
            _3395 <= _2707;
        else
            _3395 <= _102;
    end
    always @* begin
        case (_3395)
        0:
            _3599 = _3412;
        1:
            _3599 = _3418;
        2:
            _3599 = _3424;
        3:
            _3599 = _3430;
        4:
            _3599 = _3436;
        5:
            _3599 = _3442;
        6:
            _3599 = _3448;
        7:
            _3599 = _3454;
        8:
            _3599 = _3460;
        9:
            _3599 = _3466;
        10:
            _3599 = _3472;
        11:
            _3599 = _3478;
        12:
            _3599 = _3484;
        13:
            _3599 = _3490;
        14:
            _3599 = _3496;
        15:
            _3599 = _3502;
        16:
            _3599 = _3508;
        17:
            _3599 = _3514;
        18:
            _3599 = _3520;
        19:
            _3599 = _3526;
        20:
            _3599 = _3532;
        21:
            _3599 = _3538;
        22:
            _3599 = _3544;
        23:
            _3599 = _3550;
        24:
            _3599 = _3556;
        25:
            _3599 = _3562;
        26:
            _3599 = _3568;
        27:
            _3599 = _3574;
        28:
            _3599 = _3580;
        29:
            _3599 = _3586;
        30:
            _3599 = _3592;
        default:
            _3599 = _3598;
        endcase
    end
    assign _3600 = 32'b00000000000000000000000000000001;
    assign _3601 = ts_reg + _3600;
    assign _106 = _3601;
    always @(posedge _439) begin
        if (_437)
            ts_reg <= _2824;
        else
            ts_reg <= _106;
    end
    assign _3603 = 2'b00;
    assign _3310 = { _2684,
                     f_unexp_now };
    assign _3312 = f_amb_now ? _3603 : _3310;
    always @(posedge _439) begin
        if (_437)
            _3604 <= _3603;
        else
            _3604 <= _3312;
    end
    always @(posedge _439) begin
        if (_437)
            _3607 <= _2459;
        else
            _3607 <= f_viol_now;
    end
    always @(posedge _439) begin
        if (_437)
            _3610 <= _3603;
        else
            _3610 <= f_winner;
    end
    always @(posedge _439) begin
        if (_437)
            _3613 <= _2459;
        else
            _3613 <= _2307;
    end
    assign _3614 = _1415[60:60];
    assign _3615 = f_in_eval & _3614;
    assign _3616 = ~ _2476;
    assign _3767 = _119 & _3766;
    assign _3768 = ~ _3767;
    assign _3641 = f_shadow0[23:16];
    assign _3640 = _1415[23:16];
    assign _3642 = _1297 ? _3641 : _3640;
    assign _3638 = _1789[86:79];
    assign _3637 = _1783[86:79];
    assign _3636 = _1777[86:79];
    assign _3635 = _1326[86:79];
    always @* begin
        case (f_winner)
        0:
            _3639 = _3635;
        1:
            _3639 = _3636;
        2:
            _3639 = _3637;
        default:
            _3639 = _3638;
        endcase
    end
    assign _3643 = f_entry_now ? _3642 : _3639;
    assign _3644 = _3643 & f_a_mask;
    assign _3633 = ~ f_a_mask;
    assign _3634 = f_poe & _3633;
    assign _3645 = _3634 | _3644;
    assign _3685 = _3645 | _3684;
    assign _3686 = _3620 ? _3685 : f_poe;
    assign _3688 = _447 ? _480 : _3686;
    assign _3690 = _2554 ? _480 : _3688;
    assign _116 = _3690;
    always @(posedge _439) begin
        if (_437)
            f_poe <= _480;
        else
            f_poe <= _116;
    end
    assign _3769 = f_poe & _3768;
    assign _119 = host_open_drain;
    assign _6393 = ~ _119;
    assign _3764 = f_lane1_out & _3758;
    assign _3763 = ~ f_lane1_out;
    assign _3761 = ~ f_lane0_out;
    assign _3762 = _3761 & _3758;
    assign _3760 = f_lane0_out & _3758;
    assign _3759 = ~ f_lane0_out;
    assign _3758 = f_pout[0:0];
    assign _3757 = _457[2:0];
    always @* begin
        case (_3757)
        0:
            _3765 = _3758;
        1:
            _3765 = f_lane0_out;
        2:
            _3765 = _3759;
        3:
            _3765 = _3760;
        4:
            _3765 = _3762;
        5:
            _3765 = f_lane1_out;
        6:
            _3765 = _3763;
        default:
            _3765 = _3764;
        endcase
    end
    assign _3755 = f_lane1_out & _3749;
    assign _3754 = ~ f_lane1_out;
    assign _3752 = ~ f_lane0_out;
    assign _3753 = _3752 & _3749;
    assign _3751 = f_lane0_out & _3749;
    assign _3750 = ~ f_lane0_out;
    assign _3749 = f_pout[1:1];
    assign _3748 = _457[5:3];
    always @* begin
        case (_3748)
        0:
            _3756 = _3749;
        1:
            _3756 = f_lane0_out;
        2:
            _3756 = _3750;
        3:
            _3756 = _3751;
        4:
            _3756 = _3753;
        5:
            _3756 = f_lane1_out;
        6:
            _3756 = _3754;
        default:
            _3756 = _3755;
        endcase
    end
    assign _3746 = f_lane1_out & _3740;
    assign _3745 = ~ f_lane1_out;
    assign _3743 = ~ f_lane0_out;
    assign _3744 = _3743 & _3740;
    assign _3742 = f_lane0_out & _3740;
    assign _3741 = ~ f_lane0_out;
    assign _3740 = f_pout[2:2];
    assign _3739 = _457[8:6];
    always @* begin
        case (_3739)
        0:
            _3747 = _3740;
        1:
            _3747 = f_lane0_out;
        2:
            _3747 = _3741;
        3:
            _3747 = _3742;
        4:
            _3747 = _3744;
        5:
            _3747 = f_lane1_out;
        6:
            _3747 = _3745;
        default:
            _3747 = _3746;
        endcase
    end
    assign _3737 = f_lane1_out & _3731;
    assign _3736 = ~ f_lane1_out;
    assign _3734 = ~ f_lane0_out;
    assign _3735 = _3734 & _3731;
    assign _3733 = f_lane0_out & _3731;
    assign _3732 = ~ f_lane0_out;
    assign _3731 = f_pout[3:3];
    assign _3730 = _457[11:9];
    always @* begin
        case (_3730)
        0:
            _3738 = _3731;
        1:
            _3738 = f_lane0_out;
        2:
            _3738 = _3732;
        3:
            _3738 = _3733;
        4:
            _3738 = _3735;
        5:
            _3738 = f_lane1_out;
        6:
            _3738 = _3736;
        default:
            _3738 = _3737;
        endcase
    end
    assign _3728 = f_lane1_out & _3722;
    assign _3727 = ~ f_lane1_out;
    assign _3725 = ~ f_lane0_out;
    assign _3726 = _3725 & _3722;
    assign _3724 = f_lane0_out & _3722;
    assign _3723 = ~ f_lane0_out;
    assign _3722 = f_pout[4:4];
    assign _3721 = _457[14:12];
    always @* begin
        case (_3721)
        0:
            _3729 = _3722;
        1:
            _3729 = f_lane0_out;
        2:
            _3729 = _3723;
        3:
            _3729 = _3724;
        4:
            _3729 = _3726;
        5:
            _3729 = f_lane1_out;
        6:
            _3729 = _3727;
        default:
            _3729 = _3728;
        endcase
    end
    assign _3719 = f_lane1_out & _3713;
    assign _3718 = ~ f_lane1_out;
    assign _3716 = ~ f_lane0_out;
    assign _3717 = _3716 & _3713;
    assign _3715 = f_lane0_out & _3713;
    assign _3714 = ~ f_lane0_out;
    assign _3713 = f_pout[5:5];
    assign _3712 = _457[17:15];
    always @* begin
        case (_3712)
        0:
            _3720 = _3713;
        1:
            _3720 = f_lane0_out;
        2:
            _3720 = _3714;
        3:
            _3720 = _3715;
        4:
            _3720 = _3717;
        5:
            _3720 = f_lane1_out;
        6:
            _3720 = _3718;
        default:
            _3720 = _3719;
        endcase
    end
    assign _3710 = f_lane1_out & _3704;
    assign _3709 = ~ f_lane1_out;
    assign _3707 = ~ f_lane0_out;
    assign _3708 = _3707 & _3704;
    assign _3706 = f_lane0_out & _3704;
    assign _3705 = ~ f_lane0_out;
    assign _3704 = f_pout[6:6];
    assign _3703 = _457[20:18];
    always @* begin
        case (_3703)
        0:
            _3711 = _3704;
        1:
            _3711 = f_lane0_out;
        2:
            _3711 = _3705;
        3:
            _3711 = _3706;
        4:
            _3711 = _3708;
        5:
            _3711 = f_lane1_out;
        6:
            _3711 = _3709;
        default:
            _3711 = _3710;
        endcase
    end
    assign _3701 = f_lane1_out & _3695;
    assign _3700 = ~ f_lane1_out;
    assign _3698 = ~ f_lane0_out;
    assign _3699 = _3698 & _3695;
    assign _3697 = f_lane0_out & _3695;
    assign _3696 = ~ f_lane0_out;
    assign _6384 = _6383[3:0];
    assign _6386 = { _6384,
                     _2719 };
    assign _6380 = _6379[5:0];
    assign _6382 = { _6380,
                     _3603 };
    assign _6376 = f_tx_sr[6:0];
    assign _6378 = { _6376,
                     _2459 };
    assign _6375 = f_w_tx_pin[0:0];
    assign _6379 = _6375 ? _6378 : f_tx_sr;
    assign _6374 = f_w_tx_pin[1:1];
    assign _6383 = _6374 ? _6382 : _6379;
    assign _6373 = f_w_tx_pin[2:2];
    assign _6387 = _6373 ? _6386 : _6383;
    assign _6388 = _6387 & _3684;
    assign _3680 = _3679[3:0];
    assign _3682 = { _3680,
                     _2719 };
    assign _3676 = _3675[5:0];
    assign _3678 = { _3676,
                     _3603 };
    assign _3672 = _3671[6:0];
    assign _3674 = { _3672,
                     _2459 };
    assign _3669 = 8'b00001111;
    assign _3668 = 8'b00000011;
    always @* begin
        case (_3666)
        0:
            _3671 = _1141;
        1:
            _3671 = _3668;
        2:
            _3671 = _3669;
        default:
            _3671 = _1137;
        endcase
    end
    assign _3661 = f_w_tx_pin[0:0];
    assign _3675 = _3661 ? _3674 : _3671;
    assign _3660 = f_w_tx_pin[1:1];
    assign _3679 = _3660 ? _3678 : _3675;
    assign _3659 = f_w_tx_pin[2:2];
    assign _3683 = _3659 ? _3682 : _3679;
    assign _3646 = ~ f_entry_now;
    assign f_a_tx_en = _3646 & _3651;
    assign _3684 = f_a_tx_en ? _3683 : _480;
    assign _6371 = ~ _3684;
    assign _6366 = f_shadow0[15:8];
    assign _6365 = _1415[15:8];
    assign _6367 = _1297 ? _6366 : _6365;
    assign _6363 = _1789[78:71];
    assign _6362 = _1783[78:71];
    assign _6361 = _1777[78:71];
    assign _6360 = _1326[78:71];
    always @* begin
        case (f_winner)
        0:
            _6364 = _6360;
        1:
            _6364 = _6361;
        2:
            _6364 = _6362;
        default:
            _6364 = _6363;
        endcase
    end
    assign _6368 = f_entry_now ? _6367 : _6364;
    assign _6369 = _6368 & f_a_mask;
    assign _3630 = f_shadow0[7:0];
    assign _3629 = _1415[7:0];
    assign _3631 = _1297 ? _3630 : _3629;
    assign _3627 = _1789[70:63];
    assign _3626 = _1783[70:63];
    assign _3625 = _1777[70:63];
    assign _3624 = _1326[70:63];
    always @* begin
        case (f_winner)
        0:
            _3628 = _3624;
        1:
            _3628 = _3625;
        2:
            _3628 = _3626;
        default:
            _3628 = _3627;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3631 : _3628;
    assign _6358 = ~ f_a_mask;
    assign _6359 = f_pout & _6358;
    assign _6370 = _6359 | _6369;
    assign _6372 = _6370 & _6371;
    assign _6389 = _6372 | _6388;
    assign _3618 = _1718 == _3603;
    assign f_drive = _3618 | _1720;
    assign _3620 = f_act_en & f_drive;
    assign _6390 = _3620 ? _6389 : f_pout;
    assign _2497 = { gnd,
                     _432 };
    assign _2498 = _2497 < _462;
    assign _2495 = { gnd,
                     _127 };
    assign _2496 = _2495 < _462;
    assign _2499 = _2496 & _2498;
    assign _121 = host_crc_expect;
    assign _6351 = 32'b11111111111111111111111111111111;
    assign _3884 = 32'b11101101101110001000001100100000;
    assign _3882 = _3876[31:1];
    assign _3883 = { _2459,
                     _3882 };
    assign _3885 = _3883 ^ _3884;
    assign _3879 = _3876[31:1];
    assign _3880 = { _2459,
                     _3879 };
    assign _3872 = _3866[31:1];
    assign _3873 = { _2459,
                     _3872 };
    assign _3875 = _3873 ^ _3884;
    assign _3869 = _3866[31:1];
    assign _3870 = { _2459,
                     _3869 };
    assign _3862 = _3856[31:1];
    assign _3863 = { _2459,
                     _3862 };
    assign _3865 = _3863 ^ _3884;
    assign _3859 = _3856[31:1];
    assign _3860 = { _2459,
                     _3859 };
    assign _3852 = _3846[31:1];
    assign _3853 = { _2459,
                     _3852 };
    assign _3855 = _3853 ^ _3884;
    assign _3849 = _3846[31:1];
    assign _3850 = { _2459,
                     _3849 };
    assign _3842 = _3836[31:1];
    assign _3843 = { _2459,
                     _3842 };
    assign _3845 = _3843 ^ _3884;
    assign _3839 = _3836[31:1];
    assign _3840 = { _2459,
                     _3839 };
    assign _3832 = _3826[31:1];
    assign _3833 = { _2459,
                     _3832 };
    assign _3835 = _3833 ^ _3884;
    assign _3829 = _3826[31:1];
    assign _3830 = { _2459,
                     _3829 };
    assign _3822 = _3816[31:1];
    assign _3823 = { _2459,
                     _3822 };
    assign _3825 = _3823 ^ _3884;
    assign _3819 = _3816[31:1];
    assign _3820 = { _2459,
                     _3819 };
    assign _3812 = _3806[31:1];
    assign _3813 = { _2459,
                     _3812 };
    assign _3815 = _3813 ^ _3884;
    assign _3809 = _3806[31:1];
    assign _3810 = { _2459,
                     _3809 };
    assign _3803 = _250[127:120];
    assign _3802 = _250[119:112];
    assign _3801 = _250[111:104];
    assign _3800 = _250[103:96];
    assign _3799 = _250[95:88];
    assign _3798 = _250[87:80];
    assign _3797 = _250[79:72];
    assign _3796 = _250[71:64];
    assign _3795 = _250[63:56];
    assign _3794 = _250[55:48];
    assign _3793 = _250[47:40];
    assign _3792 = _250[39:32];
    assign _3791 = _250[31:24];
    assign _3790 = _250[23:16];
    assign _3789 = _250[15:8];
    assign _3788 = _250[7:0];
    assign _3785 = f_sw_cnt[3:0];
    assign _3787 = _3785 - _3322;
    always @* begin
        case (_3787)
        0:
            _3804 = _3788;
        1:
            _3804 = _3789;
        2:
            _3804 = _3790;
        3:
            _3804 = _3791;
        4:
            _3804 = _3792;
        5:
            _3804 = _3793;
        6:
            _3804 = _3794;
        7:
            _3804 = _3795;
        8:
            _3804 = _3796;
        9:
            _3804 = _3797;
        10:
            _3804 = _3798;
        11:
            _3804 = _3799;
        12:
            _3804 = _3800;
        13:
            _3804 = _3801;
        14:
            _3804 = _3802;
        default:
            _3804 = _3803;
        endcase
    end
    assign _3784 = 24'b000000000000000000000000;
    assign _3805 = { _3784,
                     _3804 };
    assign _3782 = f_sw_cnt == _2751;
    assign _3783 = ~ _3782;
    assign _3887 = _3783 ? _3886 : _3777;
    assign _3777 = _3772 ? _6351 : _3775;
    assign _3888 = f_sweeping ? _3887 : _3777;
    assign _122 = _3888;
    always @(posedge _439) begin
        if (_437)
            _3775 <= _6351;
        else
            _3775 <= _122;
    end
    assign _3806 = _3775 ^ _3805;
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
    assign _6352 = _3886 ^ _6351;
    assign f_sw_match = _6352 == _121;
    assign _6354 = f_sw_last ? f_sw_match : _6350;
    assign _6356 = _6338 ? _2459 : _6354;
    assign _6345 = f_store_we | _124;
    assign _6346 = _6345 | f_spec_we;
    assign _6348 = _6346 ? _2459 : f_image_valid;
    assign _6350 = _3772 ? _2459 : _6348;
    assign f_sw_last = f_sw_cnt == _2513;
    assign _6341 = f_sw_last ? _2459 : _6334;
    assign _124 = host_crc_expect_we;
    assign _6335 = _454 | _420;
    assign _6336 = _6335 | _124;
    assign _6337 = _6336 | f_spec_we;
    assign _6338 = f_sweeping & _6337;
    assign _6343 = _6338 ? _2459 : _6341;
    assign _3771 = ~ f_sweeping;
    assign _6327 = f_entry_now ? _2781 : _1269;
    assign _6323 = _6258 ? _2780 : _1269;
    assign _2696 = 2'b11;
    assign _6314 = f_policy == _2696;
    assign _6316 = _6314 ? _3603 : _1269;
    assign _6313 = f_policy == _2781;
    assign _6318 = _6313 ? _2780 : _6316;
    assign _6312 = f_policy == _3603;
    assign _6320 = _6312 ? _3603 : _6318;
    assign _6321 = f_viol_now ? _6320 : _1269;
    assign _2302 = f_chgmask3 & f_multi_eff;
    assign _2304 = _2302 == _480;
    assign _2295 = _2247 == _2733;
    assign _2290 = 16'b0000000000000000;
    assign _2291 = _2247 == _2290;
    assign _2292 = _2291 & _2272;
    assign _2289 = _2159 == _2243;
    assign _2293 = _2289 | _2292;
    assign _2296 = _2158 ? _2295 : _2293;
    assign _2286 = _1747[3:0];
    assign _2288 = _2286 == _2719;
    assign _2297 = _2288 | _2296;
    assign _2284 = _2247 == _2733;
    assign _2280 = _2247 == _2290;
    assign _2281 = _2280 & _2272;
    assign _2278 = _2159 == _2243;
    assign _2282 = _2278 | _2281;
    assign _2285 = _2158 ? _2284 : _2282;
    assign _2276 = _2227 == _2733;
    assign _2271 = { _2751,
                     f_adjage3 };
    assign _2272 = _2156 < _2271;
    assign _2266 = _2227 == _2290;
    assign _2273 = _2266 & _2272;
    assign _2264 = _2159 == _2224;
    assign _2274 = _2264 | _2273;
    assign _2277 = _2158 ? _2276 : _2274;
    assign _2263 = _1789[104:103];
    always @* begin
        case (_2263)
        0:
            _2298 = vdd;
        1:
            _2298 = _2277;
        2:
            _2298 = _2285;
        default:
            _2298 = _2297;
        endcase
    end
    assign _2262 = ~ _1720;
    assign _2299 = _2262 | _2298;
    assign _2247 = _1789[57:42];
    assign _2249 = _2247 == _2733;
    assign _2242 = 17'b00000000000000000;
    assign _2237 = _2169[73:58];
    assign _2235 = _250[73:58];
    assign _2234 = _1315[73:58];
    assign _2232 = f_beat_r == _716;
    assign _2233 = f_in_fetch & _2232;
    assign _2236 = _2233 ? _2235 : _2234;
    assign _2238 = _1376 ? _2237 : _2236;
    assign _2239 = { gnd,
                     _2238 };
    assign _2240 = _2239 + _2220;
    always @(posedge _439) begin
        if (_437)
            _2243 <= _2242;
        else
            _2243 <= _2240;
    end
    assign _2244 = _2243 < _2159;
    assign _2245 = ~ _2244;
    assign _2227 = _1789[41:26];
    assign _2229 = _2227 == _2290;
    assign _2173 = 14'b00000000000000;
    assign _2220 = { _2173,
                     _2219 };
    assign _2170 = _2169[57:42];
    assign _2164 = _250[57:42];
    assign _2163 = _1315[57:42];
    assign _2161 = f_beat_r == _716;
    assign _2162 = f_in_fetch & _2161;
    assign _2165 = _2162 ? _2164 : _2163;
    assign _2171 = _1376 ? _2170 : _2165;
    assign _2172 = { gnd,
                     _2171 };
    assign _2221 = _2172 + _2220;
    always @(posedge _439) begin
        if (_437)
            _2224 <= _2242;
        else
            _2224 <= _2221;
    end
    assign _2159 = { gnd,
                     _2156 };
    assign _2225 = _2159 < _2224;
    assign _2226 = ~ _2225;
    assign _2230 = _2226 | _2229;
    assign _2246 = _2230 & _2245;
    assign _2155 = _1789[25:24];
    always @* begin
        case (_2155)
        0:
            _2156 = f_clk0;
        1:
            _2156 = _1366;
        2:
            _2156 = _1369;
        default:
            _2156 = _1369;
        endcase
    end
    assign _2158 = _2156 == _2733;
    assign _2250 = _2158 ? _2249 : _2246;
    assign _2149 = f_changed_all & f_chgmask3;
    assign _2151 = _2149 == _480;
    assign _2152 = ~ _2151;
    assign _2148 = f_chgmask3 == _480;
    assign _2153 = _2148 | _2152;
    assign _2142 = _1789[7:0];
    assign _2140 = _1789[15:8];
    assign _2141 = f_pins_s ^ _2140;
    assign _2143 = _2141 & _2142;
    assign _2145 = _2143 == _480;
    assign _2146 = f_valid3 & _2145;
    assign _2154 = _2146 & _2153;
    assign _2251 = _2154 & _2250;
    assign _2261 = _2251 & _2260;
    assign _2300 = _2261 & _2299;
    assign _2301 = f_in_eval & _2300;
    assign _2305 = _2301 & _2304;
    assign f_fire3 = _2305 & _1804;
    assign _1769 = f_chgmask0 & f_multi_eff;
    assign _1771 = _1769 == _480;
    assign _1757 = _1661 == _2733;
    assign _1753 = _1661 == _2290;
    assign _1754 = _1753 & _1731;
    assign _1751 = _1373 == _1657;
    assign _1755 = _1751 | _1754;
    assign _1758 = _1372 ? _1757 : _1755;
    assign _1748 = _1747[3:0];
    assign _1750 = _1748 == _2719;
    assign _1759 = _1750 | _1758;
    assign _1743 = _1661 == _2733;
    assign _1739 = _1661 == _2290;
    assign _1740 = _1739 & _1731;
    assign _1737 = _1373 == _1657;
    assign _1741 = _1737 | _1740;
    assign _1744 = _1372 ? _1743 : _1741;
    assign _1735 = _1641 == _2733;
    assign _1730 = { _2751,
                     f_adjage0 };
    assign _1731 = _1370 < _1730;
    assign _1725 = _1641 == _2290;
    assign _1732 = _1725 & _1731;
    assign _1723 = _1373 == _1638;
    assign _1733 = _1723 | _1732;
    assign _1736 = _1372 ? _1735 : _1733;
    assign _1722 = _1326[104:103];
    always @* begin
        case (_1722)
        0:
            _1760 = vdd;
        1:
            _1760 = _1736;
        2:
            _1760 = _1744;
        default:
            _1760 = _1759;
        endcase
    end
    assign _1721 = ~ _1720;
    assign _1761 = _1721 | _1760;
    assign _1661 = _1326[57:42];
    assign _1663 = _1661 == _2733;
    assign _1651 = f_shadow0[121:106];
    assign _1649 = _250[121:106];
    assign _1648 = _1324[121:106];
    assign _1646 = f_beat_r == _754;
    assign _1647 = f_in_fetch & _1646;
    assign _1650 = _1647 ? _1649 : _1648;
    assign _1652 = _1376 ? _1651 : _1650;
    assign _1653 = { gnd,
                     _1652 };
    assign _1654 = _1653 + _1634;
    always @(posedge _439) begin
        if (_437)
            _1657 <= _2242;
        else
            _1657 <= _1654;
    end
    assign _1658 = _1657 < _1373;
    assign _1659 = ~ _1658;
    assign _1641 = _1326[41:26];
    assign _1643 = _1641 == _2290;
    assign _1634 = { _2173,
                     _1633 };
    assign _1386 = f_shadow0[105:90];
    assign _1381 = _250[105:90];
    assign _1380 = _1324[105:90];
    assign _1378 = f_beat_r == _754;
    assign _1379 = f_in_fetch & _1378;
    assign _1382 = _1379 ? _1381 : _1380;
    assign _1387 = _1376 ? _1386 : _1382;
    assign _1388 = { gnd,
                     _1387 };
    assign _1635 = _1388 + _1634;
    always @(posedge _439) begin
        if (_437)
            _1638 <= _2242;
        else
            _1638 <= _1635;
    end
    assign _1373 = { gnd,
                     _1370 };
    assign _1639 = _1373 < _1638;
    assign _1640 = ~ _1639;
    assign _1644 = _1640 | _1643;
    assign _1660 = _1644 & _1659;
    assign _1360 = _1326[25:24];
    always @* begin
        case (_1360)
        0:
            _1370 = f_clk0;
        1:
            _1370 = _1366;
        2:
            _1370 = _1369;
        default:
            _1370 = _1369;
        endcase
    end
    assign _1372 = _1370 == _2733;
    assign _1664 = _1372 ? _1663 : _1660;
    assign _1354 = f_changed_all & f_chgmask0;
    assign _1356 = _1354 == _480;
    assign _1357 = ~ _1356;
    assign _1340 = f_chgmask0 == _480;
    assign _1358 = _1340 | _1357;
    assign _1333 = _1326[7:0];
    assign _1331 = _1326[15:8];
    assign _1332 = f_pins_s ^ _1331;
    assign _1334 = _1332 & _1333;
    assign _1336 = _1334 == _480;
    assign _1314 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6302 = f_beat_r == _716;
    assign _6303 = _6302 ? _250 : _1315;
    assign _6294 = f_beat_r + _754;
    assign _6296 = _1297 ? _713 : _6294;
    assign _6290 = _6258 ? _713 : f_beat_r;
    assign _6285 = f_policy == _2781;
    assign _6287 = _6285 ? _713 : f_beat_r;
    assign _2687 = f_changed_all & f_watch;
    assign _2689 = _2687 == _480;
    assign _2690 = ~ _2689;
    assign _2685 = ~ _2307;
    assign _2686 = f_in_eval & _2685;
    assign f_unexp_now = _2686 & _2690;
    assign _3892 = ~ f_amb_now;
    assign _3893 = _2684 & _3892;
    assign _3895 = _3893 ? _2461 : _3891;
    assign _3896 = _2307 ? _3891 : _3895;
    assign _3891 = f_act_en ? _2459 : _2682;
    assign _3889 = _1269 == _2781;
    assign _3897 = _3889 ? _3896 : _3891;
    assign _125 = _3897;
    always @(posedge _439) begin
        if (_437)
            _2682 <= _2459;
        else
            _2682 <= _125;
    end
    assign _2683 = ~ _2682;
    assign _6279 = { _2751,
                     _3938 };
    assign _6275 = 16'b0000000000000001;
    assign _6276 = f_clk0 + _6275;
    assign _6272 = f_clk0 == _2733;
    assign _6273 = ~ _6272;
    assign _6274 = f_tick & _6273;
    assign _6277 = _6274 ? _6276 : f_clk0;
    assign _6269 = f_a_rst[0:0];
    assign _1303 = f_pf_got == _2527;
    assign _1307 = _1303 & f_pf_infl;
    assign _1301 = f_pf_got[2:2];
    assign _1308 = _1301 | _1307;
    assign _1296 = f_pf_loc == _1295;
    assign _4073 = _4072 == f_pf_loc;
    assign _4074 = ~ _4073;
    assign _4050 = ~ f_pf_on;
    assign _4075 = _4050 | _4074;
    assign _1294 = 6'b000000;
    assign _127 = host_start_loc;
    assign _2134 = f_chgmask2 & f_multi_eff;
    assign _2136 = _2134 == _480;
    assign _2127 = _2079 == _2733;
    assign _2123 = _2079 == _2290;
    assign _2124 = _2123 & _2104;
    assign _2121 = _1992 == _2075;
    assign _2125 = _2121 | _2124;
    assign _2128 = _1991 ? _2127 : _2125;
    assign _2118 = _1747[3:0];
    assign _2120 = _2118 == _2719;
    assign _2129 = _2120 | _2128;
    assign _2116 = _2079 == _2733;
    assign _2112 = _2079 == _2290;
    assign _2113 = _2112 & _2104;
    assign _2110 = _1992 == _2075;
    assign _2114 = _2110 | _2113;
    assign _2117 = _1991 ? _2116 : _2114;
    assign _2108 = _2059 == _2733;
    assign _2103 = { _2751,
                     f_adjage2 };
    assign _2104 = _1989 < _2103;
    assign _2098 = _2059 == _2290;
    assign _2105 = _2098 & _2104;
    assign _2096 = _1992 == _2056;
    assign _2106 = _2096 | _2105;
    assign _2109 = _1991 ? _2108 : _2106;
    assign _2095 = _1783[104:103];
    always @* begin
        case (_2095)
        0:
            _2130 = vdd;
        1:
            _2130 = _2109;
        2:
            _2130 = _2117;
        default:
            _2130 = _2129;
        endcase
    end
    assign _2094 = ~ _1720;
    assign _2131 = _2094 | _2130;
    assign _2079 = _1783[57:42];
    assign _2081 = _2079 == _2733;
    assign _2069 = f_shadow2[89:74];
    assign _2067 = _250[89:74];
    assign _2066 = _1318[89:74];
    assign _2064 = f_beat_r == _2527;
    assign _2065 = f_in_fetch & _2064;
    assign _2068 = _2065 ? _2067 : _2066;
    assign _2070 = _1376 ? _2069 : _2068;
    assign _2071 = { gnd,
                     _2070 };
    assign _2072 = _2071 + _2052;
    always @(posedge _439) begin
        if (_437)
            _2075 <= _2242;
        else
            _2075 <= _2072;
    end
    assign _2076 = _2075 < _1992;
    assign _2077 = ~ _2076;
    assign _2059 = _1783[41:26];
    assign _2061 = _2059 == _2290;
    assign _2052 = { _2173,
                     _2051 };
    assign _2002 = f_shadow2[73:58];
    assign _1997 = _250[73:58];
    assign _1996 = _1318[73:58];
    assign _1994 = f_beat_r == _2527;
    assign _1995 = f_in_fetch & _1994;
    assign _1998 = _1995 ? _1997 : _1996;
    assign _2003 = _1376 ? _2002 : _1998;
    assign _2004 = { gnd,
                     _2003 };
    assign _2053 = _2004 + _2052;
    always @(posedge _439) begin
        if (_437)
            _2056 <= _2242;
        else
            _2056 <= _2053;
    end
    assign _1992 = { gnd,
                     _1989 };
    assign _2057 = _1992 < _2056;
    assign _2058 = ~ _2057;
    assign _2062 = _2058 | _2061;
    assign _2078 = _2062 & _2077;
    assign _1988 = _1783[25:24];
    always @* begin
        case (_1988)
        0:
            _1989 = f_clk0;
        1:
            _1989 = _1366;
        2:
            _1989 = _1369;
        default:
            _1989 = _1369;
        endcase
    end
    assign _1991 = _1989 == _2733;
    assign _2082 = _1991 ? _2081 : _2078;
    assign _1982 = f_changed_all & f_chgmask2;
    assign _1984 = _1982 == _480;
    assign _1985 = ~ _1984;
    assign _1981 = f_chgmask2 == _480;
    assign _1986 = _1981 | _1985;
    assign _1975 = _1783[7:0];
    assign _1973 = _1783[15:8];
    assign _1974 = f_pins_s ^ _1973;
    assign _1976 = _1974 & _1975;
    assign _1978 = _1976 == _480;
    assign _1979 = f_valid2 & _1978;
    assign _1987 = _1979 & _1986;
    assign _2083 = _1987 & _2082;
    assign _2093 = _2083 & _2092;
    assign _2132 = _2093 & _2131;
    assign _2133 = f_in_eval & _2132;
    assign _2137 = _2133 & _2136;
    assign f_fire2 = _2137 & _1804;
    assign _2311 = f_fire2 ? _2781 : _2696;
    assign _1803 = f_policy == _2780;
    assign _1793 = f_valid3 ? f_chgmask3 : _480;
    assign _1787 = f_valid2 ? f_chgmask2 : _480;
    assign _1781 = f_valid1 ? f_chgmask1 : _480;
    assign _1775 = f_valid0 ? f_chgmask0 : _480;
    assign _1776 = f_watch | _1775;
    assign _1782 = _1776 | _1781;
    assign _1788 = _1782 | _1787;
    assign f_relevant = _1788 | _1793;
    assign _1795 = f_multi_eff & f_relevant;
    assign _1797 = _1795 == _480;
    assign _1798 = ~ _1797;
    assign f_amb_now = f_in_eval & _1798;
    assign _1800 = ~ f_amb_now;
    assign _1804 = _1800 | _1803;
    assign _1767 = f_changed & f_chg_now;
    assign _3902 = f_changed & f_chg_now;
    assign _3903 = _1766 | _3902;
    assign _3899 = _1269 == _2781;
    assign _3901 = _3899 ? _480 : _1766;
    assign _3898 = _1269 == _2780;
    assign _3904 = _3898 ? _3903 : _3901;
    assign _3906 = _2554 ? _480 : _3904;
    assign _128 = _3906;
    always @(posedge _439) begin
        if (_437)
            _1766 <= _480;
        else
            _1766 <= _128;
    end
    assign f_multi_eff = _1766 | _1767;
    assign _1967 = f_chgmask1 & f_multi_eff;
    assign _1969 = _1967 == _480;
    assign _1960 = _1912 == _2733;
    assign _1956 = _1912 == _2290;
    assign _1957 = _1956 & _1937;
    assign _1954 = _1825 == _1908;
    assign _1958 = _1954 | _1957;
    assign _1961 = _1824 ? _1960 : _1958;
    assign _1746 = 16'b1010110011100001;
    assign _3911 = _1747[10:10];
    assign _3910 = _1747[12:12];
    assign _3912 = _3910 ^ _3911;
    assign _3909 = _1747[13:13];
    assign _3913 = _3909 ^ _3912;
    assign _3908 = _1747[15:15];
    assign _3914 = _3908 ^ _3913;
    assign _3907 = _1747[14:0];
    assign _3915 = { _3907,
                     _3914 };
    assign _129 = _3915;
    always @(posedge _439) begin
        if (_437)
            _1747 <= _1746;
        else
            _1747 <= _129;
    end
    assign _1951 = _1747[3:0];
    assign _1953 = _1951 == _2719;
    assign _1962 = _1953 | _1961;
    assign _1949 = _1912 == _2733;
    assign _1945 = _1912 == _2290;
    assign _1946 = _1945 & _1937;
    assign _1943 = _1825 == _1908;
    assign _1947 = _1943 | _1946;
    assign _1950 = _1824 ? _1949 : _1947;
    assign _1941 = _1892 == _2733;
    assign _1936 = { _2751,
                     f_adjage1 };
    assign _1937 = _1822 < _1936;
    assign _1931 = _1892 == _2290;
    assign _1938 = _1931 & _1937;
    assign _1929 = _1825 == _1889;
    assign _1939 = _1929 | _1938;
    assign _1942 = _1824 ? _1941 : _1939;
    assign _1928 = _1777[104:103];
    always @* begin
        case (_1928)
        0:
            _1963 = vdd;
        1:
            _1963 = _1942;
        2:
            _1963 = _1950;
        default:
            _1963 = _1962;
        endcase
    end
    assign _131 = host_role;
    assign _3916 = _2554 ? _131 : _1718;
    assign _132 = _3916;
    always @(posedge _439) begin
        if (_437)
            _1718 <= _3603;
        else
            _1718 <= _132;
    end
    assign _1720 = _1718 == _2781;
    assign _1927 = ~ _1720;
    assign _1964 = _1927 | _1963;
    assign _1912 = _1777[57:42];
    assign _1914 = _1912 == _2733;
    assign _1902 = f_shadow1[105:90];
    assign _1900 = _250[105:90];
    assign _1899 = _1321[105:90];
    assign _1897 = f_beat_r == _715;
    assign _1898 = f_in_fetch & _1897;
    assign _1901 = _1898 ? _1900 : _1899;
    assign _1903 = _1376 ? _1902 : _1901;
    assign _1904 = { gnd,
                     _1903 };
    assign _1905 = _1904 + _1885;
    always @(posedge _439) begin
        if (_437)
            _1908 <= _2242;
        else
            _1908 <= _1905;
    end
    assign _1909 = _1908 < _1825;
    assign _1910 = ~ _1909;
    assign _1892 = _1777[41:26];
    assign _1894 = _1892 == _2290;
    assign _1885 = { _2173,
                     _1884 };
    assign _1835 = f_shadow1[89:74];
    assign _1830 = _250[89:74];
    assign _1829 = _1321[89:74];
    assign _1827 = f_beat_r == _715;
    assign _1828 = f_in_fetch & _1827;
    assign _1831 = _1828 ? _1830 : _1829;
    assign _1836 = _1376 ? _1835 : _1831;
    assign _1837 = { gnd,
                     _1836 };
    assign _1886 = _1837 + _1885;
    always @(posedge _439) begin
        if (_437)
            _1889 <= _2242;
        else
            _1889 <= _1886;
    end
    assign _1825 = { gnd,
                     _1822 };
    assign _1890 = _1825 < _1889;
    assign _1891 = ~ _1890;
    assign _1895 = _1891 | _1894;
    assign _1911 = _1895 & _1910;
    assign _3939 = { _2751,
                     _3938 };
    assign _3933 = _1369 + _6275;
    assign _3929 = _1369 == _2733;
    assign _3930 = ~ _3929;
    assign _3931 = f_tick & _3930;
    assign _3934 = _3931 ? _3933 : _1369;
    assign _3926 = f_a_rst[2:2];
    assign _3927 = f_act_en & _3926;
    assign _3940 = _3927 ? _3939 : _3934;
    assign _3942 = _2554 ? _2290 : _3940;
    assign _133 = _3942;
    always @(posedge _439) begin
        if (_437)
            _1369 <= _2290;
        else
            _1369 <= _133;
    end
    assign _2211 = _2181[0:0];
    assign _2213 = _2211 ? _1626 : _713;
    assign _2208 = _2181[1:1];
    assign _2210 = _2208 ? _1600 : _713;
    assign _2214 = _2210 < _2213;
    assign _2215 = _2214 ? _2213 : _2210;
    assign _2203 = _2181[2:2];
    assign _2205 = _2203 ? _1572 : _713;
    assign _2200 = _2181[3:3];
    assign _2202 = _2200 ? _1546 : _713;
    assign _2206 = _2202 < _2205;
    assign _2207 = _2206 ? _2205 : _2202;
    assign _2216 = _2207 < _2215;
    assign _2217 = _2216 ? _2215 : _2207;
    assign _2193 = _2181[4:4];
    assign _2195 = _2193 ? _1516 : _713;
    assign _2190 = _2181[5:5];
    assign _2192 = _2190 ? _1490 : _713;
    assign _2196 = _2192 < _2195;
    assign _2197 = _2196 ? _2195 : _2192;
    assign _2185 = _2181[6:6];
    assign _2187 = _2185 ? _1462 : _713;
    assign _3943 = f_pf_got[1:0];
    assign _3945 = _3943 == _2696;
    assign _3946 = f_pf_infl & _3945;
    assign _3947 = _3946 ? _250 : f_shadow3;
    assign _134 = _3947;
    always @(posedge _439) begin
        if (_437)
            f_shadow3 <= _1314;
        else
            f_shadow3 <= _134;
    end
    assign _2169 = f_pf_infl ? _250 : f_shadow3;
    assign _2180 = _2169[39:32];
    assign _2178 = _250[39:32];
    assign _2177 = _1315[39:32];
    assign _2175 = f_beat_r == _716;
    assign _2176 = f_in_fetch & _2175;
    assign _2179 = _2176 ? _2178 : _2177;
    assign _2181 = _1376 ? _2180 : _2179;
    assign _2182 = _2181[7:7];
    assign _2184 = _2182 ? _1436 : _713;
    assign _2188 = _2184 < _2187;
    assign _2189 = _2188 ? _2187 : _2184;
    assign _2198 = _2189 < _2197;
    assign _2199 = _2198 ? _2197 : _2189;
    assign _2218 = _2199 < _2217;
    assign _2219 = _2218 ? _2217 : _2199;
    always @(posedge _439) begin
        if (_437)
            f_adjage3 <= _713;
        else
            f_adjage3 <= _2219;
    end
    assign _2043 = _2013[0:0];
    assign _2045 = _2043 ? _1626 : _713;
    assign _2040 = _2013[1:1];
    assign _2042 = _2040 ? _1600 : _713;
    assign _2046 = _2042 < _2045;
    assign _2047 = _2046 ? _2045 : _2042;
    assign _2035 = _2013[2:2];
    assign _2037 = _2035 ? _1572 : _713;
    assign _2032 = _2013[3:3];
    assign _2034 = _2032 ? _1546 : _713;
    assign _2038 = _2034 < _2037;
    assign _2039 = _2038 ? _2037 : _2034;
    assign _2048 = _2039 < _2047;
    assign _2049 = _2048 ? _2047 : _2039;
    assign _2025 = _2013[4:4];
    assign _2027 = _2025 ? _1516 : _713;
    assign _2022 = _2013[5:5];
    assign _2024 = _2022 ? _1490 : _713;
    assign _2028 = _2024 < _2027;
    assign _2029 = _2028 ? _2027 : _2024;
    assign _2017 = _2013[6:6];
    assign _2019 = _2017 ? _1462 : _713;
    assign _2012 = f_shadow2[55:48];
    assign _2010 = _250[55:48];
    assign _3948 = f_pf_got[1:0];
    assign _3950 = _3948 == _2781;
    assign _3951 = f_pf_infl & _3950;
    assign _3952 = _3951 ? _250 : f_shadow2;
    assign _135 = _3952;
    always @(posedge _439) begin
        if (_437)
            f_shadow2 <= _1314;
        else
            f_shadow2 <= _135;
    end
    assign _3955 = f_beat_r == _2527;
    assign _3956 = _3955 ? _250 : _1318;
    assign _3957 = _1376 ? f_shadow2 : _3956;
    assign _3953 = _1269 == _2780;
    assign _3958 = _3953 ? _3957 : _1318;
    assign _136 = _3958;
    always @(posedge _439) begin
        if (_437)
            _1318 <= _1314;
        else
            _1318 <= _136;
    end
    assign _2009 = _1318[55:48];
    assign _2007 = f_beat_r == _2527;
    assign _2008 = f_in_fetch & _2007;
    assign _2011 = _2008 ? _2010 : _2009;
    assign _2013 = _1376 ? _2012 : _2011;
    assign _2014 = _2013[7:7];
    assign _2016 = _2014 ? _1436 : _713;
    assign _2020 = _2016 < _2019;
    assign _2021 = _2020 ? _2019 : _2016;
    assign _2030 = _2021 < _2029;
    assign _2031 = _2030 ? _2029 : _2021;
    assign _2050 = _2031 < _2049;
    assign _2051 = _2050 ? _2049 : _2031;
    always @(posedge _439) begin
        if (_437)
            f_adjage2 <= _713;
        else
            f_adjage2 <= _2051;
    end
    assign _1876 = _1846[0:0];
    assign _1878 = _1876 ? _1626 : _713;
    assign _1873 = _1846[1:1];
    assign _1875 = _1873 ? _1600 : _713;
    assign _1879 = _1875 < _1878;
    assign _1880 = _1879 ? _1878 : _1875;
    assign _1868 = _1846[2:2];
    assign _1870 = _1868 ? _1572 : _713;
    assign _1865 = _1846[3:3];
    assign _1867 = _1865 ? _1546 : _713;
    assign _1871 = _1867 < _1870;
    assign _1872 = _1871 ? _1870 : _1867;
    assign _1881 = _1872 < _1880;
    assign _1882 = _1881 ? _1880 : _1872;
    assign _1858 = _1846[4:4];
    assign _1860 = _1858 ? _1516 : _713;
    assign _1855 = _1846[5:5];
    assign _1857 = _1855 ? _1490 : _713;
    assign _1861 = _1857 < _1860;
    assign _1862 = _1861 ? _1860 : _1857;
    assign _1850 = _1846[6:6];
    assign _1852 = _1850 ? _1462 : _713;
    assign _1845 = f_shadow1[71:64];
    assign _1843 = _250[71:64];
    assign _3959 = f_pf_got[1:0];
    assign _3961 = _3959 == _2780;
    assign _3962 = f_pf_infl & _3961;
    assign _3963 = _3962 ? _250 : f_shadow1;
    assign _137 = _3963;
    always @(posedge _439) begin
        if (_437)
            f_shadow1 <= _1314;
        else
            f_shadow1 <= _137;
    end
    assign _3966 = f_beat_r == _715;
    assign _3967 = _3966 ? _250 : _1321;
    assign _3968 = _1376 ? f_shadow1 : _3967;
    assign _3964 = _1269 == _2780;
    assign _3969 = _3964 ? _3968 : _1321;
    assign _138 = _3969;
    always @(posedge _439) begin
        if (_437)
            _1321 <= _1314;
        else
            _1321 <= _138;
    end
    assign _1842 = _1321[71:64];
    assign _1840 = f_beat_r == _715;
    assign _1841 = f_in_fetch & _1840;
    assign _1844 = _1841 ? _1843 : _1842;
    assign _1846 = _1376 ? _1845 : _1844;
    assign _1847 = _1846[7:7];
    assign _1849 = _1847 ? _1436 : _713;
    assign _1853 = _1849 < _1852;
    assign _1854 = _1853 ? _1852 : _1849;
    assign _1863 = _1854 < _1862;
    assign _1864 = _1863 ? _1862 : _1854;
    assign _1883 = _1864 < _1882;
    assign _1884 = _1883 ? _1882 : _1864;
    always @(posedge _439) begin
        if (_437)
            f_adjage1 <= _713;
        else
            f_adjage1 <= _1884;
    end
    assign _1624 = { _3603,
                     f_tick };
    assign _1621 = f_tage0 + _754;
    assign _3971 = _1269 == _2781;
    assign _3973 = _3971 ? _713 : f_tage0;
    assign _3970 = _1269 == _2780;
    assign _3974 = _3970 ? _1625 : _3973;
    assign _139 = _3974;
    always @(posedge _439) begin
        if (_437)
            f_tage0 <= _713;
        else
            f_tage0 <= _139;
    end
    assign _1616 = f_tage0 == _2521;
    assign _1617 = ~ _1616;
    assign _1611 = f_changed[0:0];
    assign _1618 = _1611 & _1617;
    assign _1619 = _1618 & f_tick;
    assign _1622 = _1619 ? _1621 : f_tage0;
    assign _1608 = f_changed[0:0];
    assign _1609 = ~ _1608;
    assign _1607 = f_chg_now[0:0];
    assign _1610 = _1607 & _1609;
    assign _1625 = _1610 ? _1624 : _1622;
    assign _1604 = f_changed_all[0:0];
    assign _1605 = f_in_fetch & _1604;
    assign _1626 = _1605 ? _1625 : _713;
    assign _1602 = _1397[0:0];
    assign _1627 = _1602 ? _1626 : _713;
    assign _1598 = { _3603,
                     f_tick };
    assign _1595 = f_tage1 + _754;
    assign _3976 = _1269 == _2781;
    assign _3978 = _3976 ? _713 : f_tage1;
    assign _3975 = _1269 == _2780;
    assign _3979 = _3975 ? _1599 : _3978;
    assign _140 = _3979;
    always @(posedge _439) begin
        if (_437)
            f_tage1 <= _713;
        else
            f_tage1 <= _140;
    end
    assign _1590 = f_tage1 == _2521;
    assign _1591 = ~ _1590;
    assign _1585 = f_changed[1:1];
    assign _1592 = _1585 & _1591;
    assign _1593 = _1592 & f_tick;
    assign _1596 = _1593 ? _1595 : f_tage1;
    assign _1582 = f_changed[1:1];
    assign _1583 = ~ _1582;
    assign _1581 = f_chg_now[1:1];
    assign _1584 = _1581 & _1583;
    assign _1599 = _1584 ? _1598 : _1596;
    assign _1578 = f_changed_all[1:1];
    assign _1579 = f_in_fetch & _1578;
    assign _1600 = _1579 ? _1599 : _713;
    assign _1576 = _1397[1:1];
    assign _1601 = _1576 ? _1600 : _713;
    assign _1628 = _1601 < _1627;
    assign _1629 = _1628 ? _1627 : _1601;
    assign _1570 = { _3603,
                     f_tick };
    assign _1567 = f_tage2 + _754;
    assign _3981 = _1269 == _2781;
    assign _3983 = _3981 ? _713 : f_tage2;
    assign _3980 = _1269 == _2780;
    assign _3984 = _3980 ? _1571 : _3983;
    assign _141 = _3984;
    always @(posedge _439) begin
        if (_437)
            f_tage2 <= _713;
        else
            f_tage2 <= _141;
    end
    assign _1562 = f_tage2 == _2521;
    assign _1563 = ~ _1562;
    assign _1557 = f_changed[2:2];
    assign _1564 = _1557 & _1563;
    assign _1565 = _1564 & f_tick;
    assign _1568 = _1565 ? _1567 : f_tage2;
    assign _1554 = f_changed[2:2];
    assign _1555 = ~ _1554;
    assign _1553 = f_chg_now[2:2];
    assign _1556 = _1553 & _1555;
    assign _1571 = _1556 ? _1570 : _1568;
    assign _1550 = f_changed_all[2:2];
    assign _1551 = f_in_fetch & _1550;
    assign _1572 = _1551 ? _1571 : _713;
    assign _1548 = _1397[2:2];
    assign _1573 = _1548 ? _1572 : _713;
    assign _1544 = { _3603,
                     f_tick };
    assign _1541 = f_tage3 + _754;
    assign _3986 = _1269 == _2781;
    assign _3988 = _3986 ? _713 : f_tage3;
    assign _3985 = _1269 == _2780;
    assign _3989 = _3985 ? _1545 : _3988;
    assign _142 = _3989;
    always @(posedge _439) begin
        if (_437)
            f_tage3 <= _713;
        else
            f_tage3 <= _142;
    end
    assign _1536 = f_tage3 == _2521;
    assign _1537 = ~ _1536;
    assign _1531 = f_changed[3:3];
    assign _1538 = _1531 & _1537;
    assign _1539 = _1538 & f_tick;
    assign _1542 = _1539 ? _1541 : f_tage3;
    assign _1528 = f_changed[3:3];
    assign _1529 = ~ _1528;
    assign _1527 = f_chg_now[3:3];
    assign _1530 = _1527 & _1529;
    assign _1545 = _1530 ? _1544 : _1542;
    assign _1524 = f_changed_all[3:3];
    assign _1525 = f_in_fetch & _1524;
    assign _1546 = _1525 ? _1545 : _713;
    assign _1522 = _1397[3:3];
    assign _1547 = _1522 ? _1546 : _713;
    assign _1574 = _1547 < _1573;
    assign _1575 = _1574 ? _1573 : _1547;
    assign _1630 = _1575 < _1629;
    assign _1631 = _1630 ? _1629 : _1575;
    assign _1514 = { _3603,
                     f_tick };
    assign _1511 = f_tage4 + _754;
    assign _3991 = _1269 == _2781;
    assign _3993 = _3991 ? _713 : f_tage4;
    assign _3990 = _1269 == _2780;
    assign _3994 = _3990 ? _1515 : _3993;
    assign _143 = _3994;
    always @(posedge _439) begin
        if (_437)
            f_tage4 <= _713;
        else
            f_tage4 <= _143;
    end
    assign _1506 = f_tage4 == _2521;
    assign _1507 = ~ _1506;
    assign _1501 = f_changed[4:4];
    assign _1508 = _1501 & _1507;
    assign _1509 = _1508 & f_tick;
    assign _1512 = _1509 ? _1511 : f_tage4;
    assign _1498 = f_changed[4:4];
    assign _1499 = ~ _1498;
    assign _1497 = f_chg_now[4:4];
    assign _1500 = _1497 & _1499;
    assign _1515 = _1500 ? _1514 : _1512;
    assign _1494 = f_changed_all[4:4];
    assign _1495 = f_in_fetch & _1494;
    assign _1516 = _1495 ? _1515 : _713;
    assign _1492 = _1397[4:4];
    assign _1517 = _1492 ? _1516 : _713;
    assign _1488 = { _3603,
                     f_tick };
    assign _1485 = f_tage5 + _754;
    assign _3996 = _1269 == _2781;
    assign _3998 = _3996 ? _713 : f_tage5;
    assign _3995 = _1269 == _2780;
    assign _3999 = _3995 ? _1489 : _3998;
    assign _144 = _3999;
    always @(posedge _439) begin
        if (_437)
            f_tage5 <= _713;
        else
            f_tage5 <= _144;
    end
    assign _1480 = f_tage5 == _2521;
    assign _1481 = ~ _1480;
    assign _1475 = f_changed[5:5];
    assign _1482 = _1475 & _1481;
    assign _1483 = _1482 & f_tick;
    assign _1486 = _1483 ? _1485 : f_tage5;
    assign _1472 = f_changed[5:5];
    assign _1473 = ~ _1472;
    assign _1471 = f_chg_now[5:5];
    assign _1474 = _1471 & _1473;
    assign _1489 = _1474 ? _1488 : _1486;
    assign _1468 = f_changed_all[5:5];
    assign _1469 = f_in_fetch & _1468;
    assign _1490 = _1469 ? _1489 : _713;
    assign _1466 = _1397[5:5];
    assign _1491 = _1466 ? _1490 : _713;
    assign _1518 = _1491 < _1517;
    assign _1519 = _1518 ? _1517 : _1491;
    assign _1460 = { _3603,
                     f_tick };
    assign _1457 = f_tage6 + _754;
    assign _4001 = _1269 == _2781;
    assign _4003 = _4001 ? _713 : f_tage6;
    assign _4000 = _1269 == _2780;
    assign _4004 = _4000 ? _1461 : _4003;
    assign _145 = _4004;
    always @(posedge _439) begin
        if (_437)
            f_tage6 <= _713;
        else
            f_tage6 <= _145;
    end
    assign _1452 = f_tage6 == _2521;
    assign _1453 = ~ _1452;
    assign _1447 = f_changed[6:6];
    assign _1454 = _1447 & _1453;
    assign _1455 = _1454 & f_tick;
    assign _1458 = _1455 ? _1457 : f_tage6;
    assign _1444 = f_changed[6:6];
    assign _1445 = ~ _1444;
    assign _1443 = f_chg_now[6:6];
    assign _1446 = _1443 & _1445;
    assign _1461 = _1446 ? _1460 : _1458;
    assign _1440 = f_changed_all[6:6];
    assign _1441 = f_in_fetch & _1440;
    assign _1462 = _1441 ? _1461 : _713;
    assign _1438 = _1397[6:6];
    assign _1463 = _1438 ? _1462 : _713;
    assign _1434 = { _3603,
                     f_tick };
    assign _1431 = f_tage7 + _754;
    assign _4006 = _1269 == _2781;
    assign _4008 = _4006 ? _713 : f_tage7;
    assign _4005 = _1269 == _2780;
    assign _4009 = _4005 ? _1435 : _4008;
    assign _146 = _4009;
    always @(posedge _439) begin
        if (_437)
            f_tage7 <= _713;
        else
            f_tage7 <= _146;
    end
    assign _1412 = f_tage7 == _2521;
    assign _1413 = ~ _1412;
    assign _1407 = f_changed[7:7];
    assign _1414 = _1407 & _1413;
    assign _1429 = _1414 & f_tick;
    assign _1432 = _1429 ? _1431 : f_tage7;
    assign _1404 = f_changed[7:7];
    assign _1405 = ~ _1404;
    assign _1403 = f_chg_now[7:7];
    assign _1406 = _1403 & _1405;
    assign _1435 = _1406 ? _1434 : _1432;
    assign _1400 = f_changed_all[7:7];
    assign _1401 = f_in_fetch & _1400;
    assign _1436 = _1401 ? _1435 : _713;
    assign _1396 = f_shadow0[87:80];
    assign _1394 = _250[87:80];
    assign _4016 = f_shadow0[63:0];
    assign _4015 = _1324[63:0];
    assign _4017 = _1309 ? _4016 : _4015;
    assign _4014 = f_shadow0[127:64];
    assign _4018 = { _4014,
                     _4017 };
    assign _4012 = f_beat_r == _754;
    assign _4013 = _4012 ? _250 : _1324;
    assign _4019 = _1376 ? _4018 : _4013;
    assign _4010 = _1269 == _2780;
    assign _4020 = _4010 ? _4019 : _1324;
    assign _147 = _4020;
    always @(posedge _439) begin
        if (_437)
            _1324 <= _1314;
        else
            _1324 <= _147;
    end
    assign _1393 = _1324[87:80];
    assign _1391 = f_beat_r == _754;
    assign _1392 = f_in_fetch & _1391;
    assign _1395 = _1392 ? _1394 : _1393;
    assign _1397 = _1376 ? _1396 : _1395;
    assign _1398 = _1397[7:7];
    assign _1437 = _1398 ? _1436 : _713;
    assign _1464 = _1437 < _1463;
    assign _1465 = _1464 ? _1463 : _1437;
    assign _1520 = _1465 < _1519;
    assign _1521 = _1520 ? _1519 : _1465;
    assign _1632 = _1521 < _1631;
    assign _1633 = _1632 ? _1631 : _1521;
    always @(posedge _439) begin
        if (_437)
            f_adjage0 <= _713;
        else
            f_adjage0 <= _1633;
    end
    always @* begin
        case (f_winner)
        0:
            _3936 = f_adjage0;
        1:
            _3936 = f_adjage1;
        2:
            _3936 = f_adjage2;
        default:
            _3936 = f_adjage3;
        endcase
    end
    assign _3938 = f_entry_now ? _713 : _3936;
    assign _6223 = { _2751,
                     _3938 };
    assign _6220 = _1366 + _6275;
    assign _6216 = _1366 == _2733;
    assign _6217 = ~ _6216;
    assign _1426 = 9'b111111111;
    assign _1427 = _1419 == _1426;
    assign _1424 = 6'b111111;
    assign _1423 = _1419[5:0];
    assign _1425 = _1423 == _1424;
    assign _1418 = 9'b000000000;
    assign _4021 = 9'b000000001;
    assign _4022 = _1419 + _4021;
    assign _4024 = _2554 ? _1418 : _4022;
    assign _148 = _4024;
    always @(posedge _439) begin
        if (_437)
            _1419 <= _1418;
        else
            _1419 <= _148;
    end
    assign _1420 = _1419[2:0];
    assign _1422 = _1420 == _2521;
    assign _1416 = _1415[63:62];
    always @* begin
        case (_1416)
        0:
            f_tick = vdd;
        1:
            f_tick = _1422;
        2:
            f_tick = _1425;
        default:
            f_tick = _1427;
        endcase
    end
    assign _6218 = f_tick & _6217;
    assign _6221 = _6218 ? _6220 : _1366;
    assign _4078 = f_pf_got + _754;
    assign _4079 = f_pf_infl ? _4078 : f_pf_got;
    assign _4081 = _4076 ? _713 : _4079;
    assign _4082 = _4028 ? _713 : _4081;
    assign _149 = _4082;
    always @(posedge _439) begin
        if (_437)
            f_pf_got <= _713;
        else
            f_pf_got <= _149;
    end
    assign _6208 = f_pf_got[1:0];
    assign _6210 = _6208 == _3603;
    assign _6197 = _1297 & f_fetch_rd;
    assign _5246 = f_pf_n[2:2];
    assign _5247 = ~ _5246;
    assign _5241 = ~ _5240;
    assign _5235 = f_pkt_tx_req1 | _5234;
    assign _5236 = ~ _5235;
    assign _5212 = f_pkt_tx_req0 | _4204;
    assign _5213 = ~ _5212;
    assign _6193 = f_pkt_gh & _5390;
    assign _6191 = f_pkt_g1 & _5234;
    assign _4200 = ~ _4199;
    assign _4195 = ~ _4194;
    assign _6173 = ~ _408;
    assign _6174 = _413 & _6173;
    assign _6175 = _6174 | _1071;
    assign _6178 = _6175 ? _2780 : _2781;
    assign _6166 = ~ _1093;
    assign _6167 = _1085 & _6166;
    assign _6168 = _545 | _6167;
    assign _6169 = _6168 | _6158;
    assign _6171 = _6169 ? _2781 : _6165;
    assign _6152 = g_run_0 + _754;
    assign _6149 = g_run_0 + _754;
    assign _6145 = vdd == g_last_0;
    assign _6143 = g_run_0 == _713;
    assign _6144 = ~ _6143;
    assign _6146 = _6144 & _6145;
    assign _6150 = _6146 ? _6149 : _754;
    assign _6141 = _390 == _2781;
    assign _6153 = _6141 ? _6152 : _6150;
    assign _6154 = _6153 == _155;
    assign _6135 = g_run_0 + _754;
    assign _6131 = gnd == g_last_0;
    assign _6129 = g_run_0 == _713;
    assign _6130 = ~ _6129;
    assign _6132 = _6130 & _6131;
    assign _6136 = _6132 ? _6135 : _754;
    assign _6127 = _390 == _2781;
    assign _6138 = _6127 ? _713 : _6136;
    assign _6139 = _6138 == _155;
    assign _6155 = _744 ? _6154 : _6139;
    assign _6156 = _721 & _6155;
    assign _6157 = ~ _6156;
    assign _6122 = 6'b000001;
    assign _6123 = g_left_0 == _6122;
    assign _6121 = g_left_0 == _1294;
    assign _6124 = _5069 ? _6123 : _6121;
    assign _6116 = g_cnt_0 + _6275;
    assign _6117 = _6116 == _1046;
    assign _6114 = g_cnt_0 == _1046;
    assign _6118 = _1048 ? _6117 : _6114;
    assign _6112 = ~ _753;
    assign _6113 = _696 & _6112;
    assign _6119 = _6113 & _6118;
    assign _6125 = _6119 & _6124;
    assign _6158 = _6125 & _6157;
    assign _6160 = _6158 ? _2696 : _6111;
    assign _6162 = _753 ? _3603 : _6160;
    assign _6108 = _1093 ? _6106 : _2696;
    assign _6102 = _537 & _535;
    assign _6104 = _6102 ? _2781 : g_mode_0;
    assign _6106 = _1073 ? _2781 : _6104;
    assign _6109 = _1085 ? _6108 : _6106;
    assign _6111 = _711 ? _3603 : _6109;
    assign _673 = _667 == _2290;
    assign _670 = _588 == _667;
    assign _661 = _402[15:2];
    assign _662 = { _3603,
                    _661 };
    assign _658 = _402[15:1];
    assign _659 = { _2459,
                    _658 };
    assign _663 = _659 + _662;
    assign _655 = _402[15:1];
    assign _656 = { _2459,
                    _655 };
    assign _653 = _413 & _539;
    assign _664 = _653 ? _663 : _656;
    always @(posedge _439) begin
        if (_437)
            _667 <= _2290;
        else
            _667 <= _664;
    end
    assign _668 = g_ph_0 == _667;
    assign _652 = ~ _651;
    assign _669 = _652 & _668;
    assign _644 = ~ g_hoff_0;
    assign _621 = _618[17:0];
    assign _617 = 19'b0000000000000000000;
    assign _615 = _551 + _553;
    always @(posedge _439) begin
        if (_437)
            _618 <= _617;
        else
            _618 <= _615;
    end
    assign _619 = _618[18:18];
    assign _620 = ~ _619;
    assign _622 = { _620,
                    _621 };
    assign _613 = _605[17:0];
    assign _611 = _605[18:18];
    assign _612 = ~ _611;
    assign _614 = { _612,
                    _613 };
    assign _623 = _614 < _622;
    assign _608 = _605[17:0];
    assign _603 = ~ _582;
    assign _602 = ~ _601;
    assign _604 = _602 & _603;
    assign _598 = { gnd,
                    g_ph_0 };
    assign _591 = g_ph_0 == _2290;
    assign _592 = { _591,
                    _591 };
    assign _593 = { _592,
                    _592 };
    assign _594 = { _593,
                    _593 };
    assign _595 = { _594,
                    _594 };
    assign _596 = { _595,
                    _591 };
    assign _589 = { gnd,
                    _588 };
    assign _597 = _589 | _596;
    assign _581 = ~ _580;
    assign _6098 = ~ g_hoff_0;
    assign _6095 = _537 & _535;
    assign _6096 = _6095 & _539;
    assign _6097 = _6096 ? _580 : g_hoff_0;
    assign _647 = _631 < g_ph_0;
    assign _648 = ~ _647;
    assign _588 = g_ph_0 - _6275;
    assign _6081 = g_ph_0 + _6275;
    assign _6082 = _651 ? _6081 : g_ph_0;
    assign _6083 = _645 ? _588 : _6082;
    assign _6085 = _542 ? _2290 : _6083;
    assign _6087 = _6085 + _6275;
    assign _4114 = _4110 == _2242;
    assign _4106 = { gnd,
                     _402 };
    always @(posedge _439) begin
        if (_437)
            _4109 <= _2242;
        else
            _4109 <= _4106;
    end
    assign _4101 = 17'b00000000000000001;
    assign _4100 = { gnd,
                     _402 };
    assign _4102 = _4100 - _4101;
    always @(posedge _439) begin
        if (_437)
            _4105 <= _2242;
        else
            _4105 <= _4102;
    end
    assign _151 = host_lane0_div_frac;
    assign _4118 = { gnd,
                     _151 };
    assign _4120 = _4119[7:0];
    assign _4121 = _4116 ? _4120 : _4091;
    assign _4122 = _4088 ? _4121 : _4091;
    assign _4124 = _507 ? _480 : _4122;
    assign _152 = _4124;
    always @(posedge _439) begin
        if (_437)
            _4091 <= _480;
        else
            _4091 <= _152;
    end
    assign _4117 = { gnd,
                     _4091 };
    assign _4119 = _4117 + _4118;
    assign _4125 = _4119[8:8];
    assign _4126 = _4116 ? _4125 : g_extra;
    assign _4127 = _4088 ? _4126 : g_extra;
    assign _4129 = _507 ? _2459 : _4127;
    assign _153 = _4129;
    always @(posedge _439) begin
        if (_437)
            g_extra <= _2459;
        else
            g_extra <= _153;
    end
    assign _4110 = g_extra ? _4109 : _4105;
    assign _4096 = { gnd,
                     g_ph_0 };
    assign _4111 = _4096 == _4110;
    assign _4094 = ~ _651;
    assign _4093 = ~ _645;
    assign _4095 = _4093 & _4094;
    assign _4112 = _4095 & _4111;
    assign _4115 = _542 ? _4114 : _4112;
    assign _4092 = ~ _408;
    assign _4116 = _4092 & _4115;
    assign _6089 = _4116 ? _2290 : _6087;
    assign _4087 = ~ _408;
    assign _6078 = ~ _2635;
    assign _6071 = _4199 ? _2461 : _4194;
    assign _2434 = ~ _2433;
    assign _2427 = g_bitpos_0 == _713;
    assign _155 = host_lane0_stuff_len;
    assign _6060 = g_run_0 + _754;
    assign _6061 = _744 ? _6060 : _713;
    assign _6056 = g_run_0 + _754;
    assign _6052 = _744 == g_last_0;
    assign _6050 = g_run_0 == _713;
    assign _6051 = ~ _6050;
    assign _6053 = _6051 & _6052;
    assign _6057 = _6053 ? _6056 : _754;
    assign _6048 = _390 == _2781;
    assign _6062 = _6048 ? _6061 : _6057;
    assign _6063 = _753 ? _6046 : _6062;
    assign _6042 = g_run_0 + _754;
    assign _6043 = _5005 ? _6042 : _713;
    assign _6038 = g_run_0 + _754;
    assign _6034 = _5005 == g_last_0;
    assign _6032 = g_run_0 == _713;
    assign _6033 = ~ _6032;
    assign _6035 = _6033 & _6034;
    assign _6039 = _6035 ? _6038 : _754;
    assign _6030 = _390 == _2781;
    assign _6044 = _6030 ? _6043 : _6039;
    assign _4148 = _4147 ? _4145 : g_lim;
    assign _4149 = g_len_cap ? _4148 : g_lim;
    assign _156 = _4149;
    always @(posedge _439) begin
        if (_437)
            g_lim <= _480;
        else
            g_lim <= _156;
    end
    assign _1045 = { _480,
                     g_lim };
    assign _158 = host_lane0_frame_bits;
    assign _4140 = g_sr_0[3:0];
    assign _160 = host_lane0_len_max;
    assign _4141 = _160 < _4140;
    assign _4142 = _4141 ? _160 : _4140;
    assign _4144 = { _2459,
                     _4142,
                     _713 };
    assign _4135 = { _3603,
                     _367 };
    assign _4145 = _4135 + _4144;
    assign _4146 = { _480,
                     _4145 };
    assign _4147 = _4146 < _158;
    assign _4170 = _4147 ? _2461 : g_len_known;
    assign _4156 = g_cnt_0[5:0];
    assign _4157 = _4156 == _374;
    assign _4152 = g_cnt_0[15:6];
    assign _4154 = _4152 == _2748;
    assign _4150 = ~ _376;
    assign _162 = host_lane0_len_en;
    assign _4151 = _162 & _4150;
    assign _4155 = _4151 & _4154;
    assign _4158 = _4155 & _4157;
    assign _4160 = _4158 ? _2461 : g_len_cap;
    assign _4161 = _1048 ? _4160 : g_len_cap;
    assign _4162 = _1033 ? _4161 : g_len_cap;
    assign _4163 = _753 ? g_len_cap : _4162;
    assign _4164 = _696 ? _4163 : g_len_cap;
    assign _4166 = g_len_cap ? _2459 : _4164;
    assign _4168 = _507 ? _2459 : _4166;
    assign _163 = _4168;
    always @(posedge _439) begin
        if (_437)
            g_len_cap <= _2459;
        else
            g_len_cap <= _163;
    end
    assign _4171 = g_len_cap ? _4170 : g_len_known;
    assign _4173 = _507 ? _2459 : _4171;
    assign _164 = _4173;
    always @(posedge _439) begin
        if (_437)
            g_len_known <= _2459;
        else
            g_len_known <= _164;
    end
    assign _1046 = g_len_known ? _1045 : _158;
    assign _6022 = g_cnt_0 + _6275;
    assign _6023 = _1048 ? _6022 : _6020;
    assign _6024 = _1033 ? _6023 : _6020;
    assign _5997 = _753 ? _5996 : _744;
    assign _5002 = _4994[7:7];
    assign _5001 = _4994[6:6];
    assign _5000 = _4994[5:5];
    assign _4999 = _4994[4:4];
    assign _4998 = _4994[3:3];
    assign _4997 = _4994[2:2];
    assign _4996 = _4994[1:1];
    assign _4992 = _4984[7:7];
    assign _4991 = _4984[6:6];
    assign _4990 = _4984[5:5];
    assign _4989 = _4984[4:4];
    assign _4988 = _4984[3:3];
    assign _4987 = _4984[2:2];
    assign _4986 = _4984[1:1];
    assign _4207 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4209 = _4181 ? _2459 : _4207;
    assign _4211 = _4179 ? _2459 : _4209;
    assign _165 = _4211;
    always @(posedge _439) begin
        if (_437)
            _4199 <= _2459;
        else
            _4199 <= _165;
    end
    assign _4215 = _4199 ? _501 : _4214;
    assign _166 = _4215;
    always @(posedge _439) begin
        if (_437)
            _4214 <= _480;
        else
            _4214 <= _166;
    end
    assign _167 = _4214;
    assign _4979 = ~ _413;
    assign _4980 = _415 & _4979;
    assign _4981 = _4980 ? _167 : _4436;
    assign _168 = _4194;
    assign _2432 = ~ _168;
    assign _5898 = _362 + _6122;
    assign _5896 = _362 - _6122;
    assign _5899 = _4241 ? _5898 : _5896;
    assign _1117 = 6'b100000;
    assign _1118 = _362 == _1117;
    assign _4240 = ~ _1118;
    assign _4237 = ~ _360;
    assign _170 = host_tx_push;
    assign _4238 = _170 & _4237;
    assign _5892 = _5483 ? _1148 : _2459;
    assign _1228 = _342 & _356;
    assign _1229 = ~ _1228;
    assign _1222 = ~ g_rx_push;
    assign _1216 = g_bitpos + _754;
    assign _1211 = ~ _977;
    assign g_tx_bit = _1201 & _1209;
    assign _1212 = g_tx_bit & _1211;
    assign _1213 = _1212 & g_data_left;
    assign _1214 = _1173 | _1213;
    assign _1217 = _1214 ? _1216 : g_bitpos;
    assign _1219 = _1217 == _713;
    assign _1220 = ~ _1219;
    assign _1185 = _1184 & _356;
    assign _1221 = _1185 & _1220;
    assign _1223 = _1221 & _1222;
    always @(posedge _439) begin
        if (_437)
            _1226 <= _2459;
        else
            _1226 <= _1223;
    end
    assign _1178 = g_bitpos == _2521;
    assign _1169 = g_cnt[5:0];
    assign _1170 = _1169 < _185;
    assign _1171 = ~ _1170;
    assign _1165 = g_cnt[15:6];
    assign _1167 = _1165 == _2748;
    assign _1168 = ~ _1167;
    assign _1172 = _1168 | _1171;
    assign _5880 = ~ _352;
    assign _5881 = _356 & _5880;
    assign _5882 = _5881 | _1187;
    assign _5885 = _5882 ? _2780 : _2781;
    assign _5873 = ~ _1209;
    assign _5874 = _1201 & _5873;
    assign _5875 = _800 | _5874;
    assign _5876 = _5875 | _5865;
    assign _5878 = _5876 ? _2781 : _5872;
    assign _5859 = g_run + _754;
    assign _5856 = g_run + _754;
    assign _5852 = vdd == g_last;
    assign _5850 = g_run == _713;
    assign _5851 = ~ _5850;
    assign _5853 = _5851 & _5852;
    assign _5857 = _5853 ? _5856 : _754;
    assign _5848 = _334 == _2781;
    assign _5860 = _5848 ? _5859 : _5857;
    assign _5861 = _5860 == _178;
    assign _5842 = g_run + _754;
    assign _5838 = gnd == g_last;
    assign _5836 = g_run == _713;
    assign _5837 = ~ _5836;
    assign _5839 = _5837 & _5838;
    assign _5843 = _5839 ? _5842 : _754;
    assign _5834 = _334 == _2781;
    assign _5845 = _5834 ? _713 : _5843;
    assign _5846 = _5845 == _178;
    assign _5862 = _995 ? _5861 : _5846;
    assign _5863 = _972 & _5862;
    assign _5864 = ~ _5863;
    assign _5830 = g_left == _6122;
    assign _5828 = g_left == _1294;
    assign _5831 = _4935 ? _5830 : _5828;
    assign _5823 = g_cnt + _6275;
    assign _5824 = _5823 == _1162;
    assign _5821 = g_cnt == _1162;
    assign _5825 = _1164 ? _5824 : _5821;
    assign _5819 = ~ _1004;
    assign _5820 = _947 & _5819;
    assign _5826 = _5820 & _5825;
    assign _5832 = _5826 & _5831;
    assign _5865 = _5832 & _5864;
    assign _5867 = _5865 ? _2696 : _5818;
    assign _5869 = _1004 ? _3603 : _5867;
    assign _5815 = _1209 ? _5813 : _2696;
    assign _5809 = _792 & _790;
    assign _5811 = _5809 ? _2781 : g_mode;
    assign _5813 = _1189 ? _2781 : _5811;
    assign _5816 = _1201 ? _5815 : _5813;
    assign _4462 = _1209 ? _4461 : _4218;
    assign _4463 = _1201 ? _4462 : _4218;
    assign _171 = _4463;
    always @(posedge _439) begin
        if (_437)
            _4218 <= _2459;
        else
            _4218 <= _171;
    end
    assign _4475 = ~ _4461;
    assign _4473 = ~ f_lane1_out;
    assign _4474 = _4461 ? f_lane1_out : _4473;
    always @* begin
        case (_350)
        0:
            _4476 = _4461;
        1:
            _4476 = _4474;
        2:
            _4476 = _4475;
        default:
            _4476 = _4461;
        endcase
    end
    assign _4477 = _1209 ? _4476 : _2461;
    assign _4478 = _1201 ? _4477 : f_lane1_out;
    assign _4470 = ~ _1200;
    assign _4467 = _350 == _2781;
    assign _4464 = ~ _356;
    assign _4465 = _770 & _4464;
    assign _4468 = _4465 & _4467;
    assign _4469 = _4468 & _946;
    assign _4471 = _4469 & _4470;
    assign _4479 = _4471 ? _4218 : _4478;
    assign _4481 = _962 ? _2461 : _4479;
    assign _4483 = _1184 ? _2461 : _4481;
    assign _4485 = _765 ? _2461 : _4483;
    assign _4487 = _763 ? _2461 : _4485;
    assign _172 = _4487;
    always @(posedge _439) begin
        if (_437)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _172;
    end
    assign _960 = _783 == f_lane1_out;
    assign _961 = ~ _960;
    assign _924 = _918 == _2290;
    assign _921 = _839 == _918;
    assign _912 = _346[15:2];
    assign _913 = { _3603,
                    _912 };
    assign _909 = _346[15:1];
    assign _910 = { _2459,
                    _909 };
    assign _914 = _910 + _913;
    assign _906 = _346[15:1];
    assign _907 = { _2459,
                    _906 };
    assign _904 = _356 & _794;
    assign _915 = _904 ? _914 : _907;
    always @(posedge _439) begin
        if (_437)
            _918 <= _2290;
        else
            _918 <= _915;
    end
    assign _919 = g_ph == _918;
    assign _903 = ~ _902;
    assign _920 = _903 & _919;
    assign _895 = ~ g_hoff;
    assign _872 = _869[17:0];
    assign _866 = _806 + _808;
    always @(posedge _439) begin
        if (_437)
            _869 <= _617;
        else
            _869 <= _866;
    end
    assign _870 = _869[18:18];
    assign _871 = ~ _870;
    assign _873 = { _871,
                    _872 };
    assign _864 = _856[17:0];
    assign _862 = _856[18:18];
    assign _863 = ~ _862;
    assign _865 = { _863,
                    _864 };
    assign _874 = _865 < _873;
    assign _859 = _856[17:0];
    assign _854 = ~ _834;
    assign _853 = ~ _852;
    assign _855 = _853 & _854;
    assign _849 = { gnd,
                    g_ph };
    assign _842 = g_ph == _2290;
    assign _843 = { _842,
                    _842 };
    assign _844 = { _843,
                    _843 };
    assign _845 = { _844,
                    _844 };
    assign _846 = { _845,
                    _845 };
    assign _847 = { _846,
                    _842 };
    assign _840 = { gnd,
                    _839 };
    assign _848 = _840 | _847;
    assign _833 = ~ _832;
    assign _5805 = ~ g_hoff;
    assign _5802 = _792 & _790;
    assign _5803 = _5802 & _794;
    assign _5804 = _5803 ? _832 : g_hoff;
    assign _898 = _882 < g_ph;
    assign _899 = ~ _898;
    assign _839 = g_ph - _6275;
    assign _5788 = g_ph + _6275;
    assign _5789 = _902 ? _5788 : g_ph;
    assign _5790 = _896 ? _839 : _5789;
    assign _5792 = _797 ? _2290 : _5790;
    assign _5794 = _5792 + _6275;
    assign _4519 = _4515 == _2242;
    assign _4511 = { gnd,
                     _346 };
    always @(posedge _439) begin
        if (_437)
            _4514 <= _2242;
        else
            _4514 <= _4511;
    end
    assign _4505 = { gnd,
                     _346 };
    assign _4507 = _4505 - _4101;
    always @(posedge _439) begin
        if (_437)
            _4510 <= _2242;
        else
            _4510 <= _4507;
    end
    assign _174 = host_lane1_div_frac;
    assign _4523 = { gnd,
                     _174 };
    assign _4525 = _4524[7:0];
    assign _4526 = _4521 ? _4525 : _4496;
    assign _4527 = _4493 ? _4526 : _4496;
    assign _4529 = _765 ? _480 : _4527;
    assign _175 = _4529;
    always @(posedge _439) begin
        if (_437)
            _4496 <= _480;
        else
            _4496 <= _175;
    end
    assign _4522 = { gnd,
                     _4496 };
    assign _4524 = _4522 + _4523;
    assign _4530 = _4524[8:8];
    assign _4531 = _4521 ? _4530 : g_extra_0;
    assign _4532 = _4493 ? _4531 : g_extra_0;
    assign _4534 = _765 ? _2459 : _4532;
    assign _176 = _4534;
    always @(posedge _439) begin
        if (_437)
            g_extra_0 <= _2459;
        else
            g_extra_0 <= _176;
    end
    assign _4515 = g_extra_0 ? _4514 : _4510;
    assign _4501 = { gnd,
                     g_ph };
    assign _4516 = _4501 == _4515;
    assign _4499 = ~ _902;
    assign _4498 = ~ _896;
    assign _4500 = _4498 & _4499;
    assign _4517 = _4500 & _4516;
    assign _4520 = _797 ? _4519 : _4517;
    assign _4497 = ~ _352;
    assign _4521 = _4497 & _4520;
    assign _5796 = _4521 ? _2290 : _5794;
    assign _4492 = ~ _352;
    assign _5785 = ~ _2611;
    assign _5778 = _5229 ? _2461 : _5224;
    assign _2450 = ~ _2449;
    assign _2443 = g_bitpos == _713;
    assign _178 = host_lane1_stuff_len;
    assign _5767 = g_run + _754;
    assign _5768 = _995 ? _5767 : _713;
    assign _5763 = g_run + _754;
    assign _5759 = _995 == g_last;
    assign _5757 = g_run == _713;
    assign _5758 = ~ _5757;
    assign _5760 = _5758 & _5759;
    assign _5764 = _5760 ? _5763 : _754;
    assign _5755 = _334 == _2781;
    assign _5769 = _5755 ? _5768 : _5764;
    assign _5770 = _1004 ? _5753 : _5769;
    assign _5749 = g_run + _754;
    assign _5750 = _4461 ? _5749 : _713;
    assign _5745 = g_run + _754;
    assign _5741 = _4461 == g_last;
    assign _5739 = g_run == _713;
    assign _5740 = ~ _5739;
    assign _5742 = _5740 & _5741;
    assign _5746 = _5742 ? _5745 : _754;
    assign _5737 = _334 == _2781;
    assign _5751 = _5737 ? _5750 : _5746;
    assign _4553 = _4552 ? _4550 : g_lim_0;
    assign _4554 = g_len_cap_0 ? _4553 : g_lim_0;
    assign _179 = _4554;
    always @(posedge _439) begin
        if (_437)
            g_lim_0 <= _480;
        else
            g_lim_0 <= _179;
    end
    assign _1161 = { _480,
                     g_lim_0 };
    assign _181 = host_lane1_frame_bits;
    assign _4545 = g_sr[3:0];
    assign _183 = host_lane1_len_max;
    assign _4546 = _183 < _4545;
    assign _4547 = _4546 ? _183 : _4545;
    assign _4549 = { _2459,
                     _4547,
                     _713 };
    assign _185 = host_lane1_skip;
    assign _4540 = { _3603,
                     _185 };
    assign _4550 = _4540 + _4549;
    assign _4551 = { _480,
                     _4550 };
    assign _4552 = _4551 < _181;
    assign _4575 = _4552 ? _2461 : g_len_known_0;
    assign _4561 = g_cnt[5:0];
    assign _4562 = _4561 == _318;
    assign _4557 = g_cnt[15:6];
    assign _4559 = _4557 == _2748;
    assign _4555 = ~ _320;
    assign _187 = host_lane1_len_en;
    assign _4556 = _187 & _4555;
    assign _4560 = _4556 & _4559;
    assign _4563 = _4560 & _4562;
    assign _4565 = _4563 ? _2461 : g_len_cap_0;
    assign _4566 = _1164 ? _4565 : g_len_cap_0;
    assign _4567 = _1149 ? _4566 : g_len_cap_0;
    assign _4568 = _1004 ? g_len_cap_0 : _4567;
    assign _4569 = _947 ? _4568 : g_len_cap_0;
    assign _4571 = g_len_cap_0 ? _2459 : _4569;
    assign _4573 = _765 ? _2459 : _4571;
    assign _188 = _4573;
    always @(posedge _439) begin
        if (_437)
            g_len_cap_0 <= _2459;
        else
            g_len_cap_0 <= _188;
    end
    assign _4576 = g_len_cap_0 ? _4575 : g_len_known_0;
    assign _4578 = _765 ? _2459 : _4576;
    assign _189 = _4578;
    always @(posedge _439) begin
        if (_437)
            g_len_known_0 <= _2459;
        else
            g_len_known_0 <= _189;
    end
    assign _1162 = g_len_known_0 ? _1161 : _181;
    assign _5729 = g_cnt + _6275;
    assign _5730 = _1164 ? _5729 : _5727;
    assign _5731 = _1149 ? _5730 : _5727;
    assign _5704 = _1004 ? _5703 : _995;
    assign _4458 = _4450[7:7];
    assign _4457 = _4450[6:6];
    assign _4456 = _4450[5:5];
    assign _4455 = _4450[4:4];
    assign _4454 = _4450[3:3];
    assign _4453 = _4450[2:2];
    assign _4452 = _4450[1:1];
    assign _4448 = _4440[7:7];
    assign _4447 = _4440[6:6];
    assign _4446 = _4440[5:5];
    assign _4445 = _4440[4:4];
    assign _4444 = _4440[3:3];
    assign _4443 = _4440[2:2];
    assign _4442 = _4440[1:1];
    assign _500 = _250[127:120];
    assign _499 = _250[119:112];
    assign _498 = _250[111:104];
    assign _497 = _250[103:96];
    assign _496 = _250[95:88];
    assign _495 = _250[87:80];
    assign _494 = _250[79:72];
    assign _493 = _250[71:64];
    assign _492 = _250[63:56];
    assign _491 = _250[55:48];
    assign _490 = _250[47:40];
    assign _489 = _250[39:32];
    assign _488 = _250[31:24];
    assign _487 = _250[23:16];
    assign _486 = _250[15:8];
    assign _5372 = f_pkt_g0 | f_pkt_g1;
    assign _5380 = _5372 | f_pkt_gh;
    assign _5371 = f_fetch_rd | f_sweeping;
    assign _5381 = _5371 | _5380;
    assign _5382 = _5381 | _5248;
    assign _5366 = f_store_we | f_rmw_go;
    assign _191 = host_rec_wdata;
    assign _5362 = _250[7:0];
    assign _5359 = _5269[3:0];
    assign _5361 = _5359 == _2719;
    assign _5363 = _5361 ? _5287 : _5362;
    assign _5357 = _250[15:8];
    assign _5354 = _5269[3:0];
    assign _5356 = _5354 == _3322;
    assign _5358 = _5356 ? _5287 : _5357;
    assign _5352 = _250[23:16];
    assign _5350 = 4'b0010;
    assign _5349 = _5269[3:0];
    assign _5351 = _5349 == _5350;
    assign _5353 = _5351 ? _5287 : _5352;
    assign _5347 = _250[31:24];
    assign _5345 = 4'b0011;
    assign _5344 = _5269[3:0];
    assign _5346 = _5344 == _5345;
    assign _5348 = _5346 ? _5287 : _5347;
    assign _5342 = _250[39:32];
    assign _5340 = 4'b0100;
    assign _5339 = _5269[3:0];
    assign _5341 = _5339 == _5340;
    assign _5343 = _5341 ? _5287 : _5342;
    assign _5337 = _250[47:40];
    assign _5335 = 4'b0101;
    assign _5334 = _5269[3:0];
    assign _5336 = _5334 == _5335;
    assign _5338 = _5336 ? _5287 : _5337;
    assign _5332 = _250[55:48];
    assign _5330 = 4'b0110;
    assign _5329 = _5269[3:0];
    assign _5331 = _5329 == _5330;
    assign _5333 = _5331 ? _5287 : _5332;
    assign _5327 = _250[63:56];
    assign _5325 = 4'b0111;
    assign _5324 = _5269[3:0];
    assign _5326 = _5324 == _5325;
    assign _5328 = _5326 ? _5287 : _5327;
    assign _5322 = _250[71:64];
    assign _5319 = _5269[3:0];
    assign _5321 = _5319 == _2369;
    assign _5323 = _5321 ? _5287 : _5322;
    assign _5317 = _250[79:72];
    assign _5315 = 4'b1001;
    assign _5314 = _5269[3:0];
    assign _5316 = _5314 == _5315;
    assign _5318 = _5316 ? _5287 : _5317;
    assign _5312 = _250[87:80];
    assign _5310 = 4'b1010;
    assign _5309 = _5269[3:0];
    assign _5311 = _5309 == _5310;
    assign _5313 = _5311 ? _5287 : _5312;
    assign _5307 = _250[95:88];
    assign _5305 = 4'b1011;
    assign _5304 = _5269[3:0];
    assign _5306 = _5304 == _5305;
    assign _5308 = _5306 ? _5287 : _5307;
    assign _5302 = _250[103:96];
    assign _5300 = 4'b1100;
    assign _5299 = _5269[3:0];
    assign _5301 = _5299 == _5300;
    assign _5303 = _5301 ? _5287 : _5302;
    assign _5297 = _250[111:104];
    assign _5295 = 4'b1101;
    assign _5294 = _5269[3:0];
    assign _5296 = _5294 == _5295;
    assign _5298 = _5296 ? _5287 : _5297;
    assign _5292 = _250[119:112];
    assign _5290 = 4'b1110;
    assign _5289 = _5269[3:0];
    assign _5291 = _5289 == _5290;
    assign _5293 = _5291 ? _5287 : _5292;
    assign _193 = host_pkt_wdata;
    assign _4586 = _4582 ? _193 : _4585;
    assign _194 = _4586;
    always @(posedge _439) begin
        if (_437)
            _4585 <= _480;
        else
            _4585 <= _194;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4590 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _196 = _4590;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wd1 <= _480;
        else
            f_pkt_wd1 <= _196;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4597 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _198 = _4597;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wd0 <= _480;
        else
            f_pkt_wd0 <= _198;
    end
    always @* begin
        case (_2596)
        0:
            _5287 = f_pkt_wd0;
        1:
            _5287 = f_pkt_wd1;
        2:
            _5287 = _4585;
        default:
            _5287 = _4585;
        endcase
    end
    assign _5286 = _250[127:120];
    assign _5284 = 4'b1111;
    assign _5283 = _5269[3:0];
    assign _5285 = _5283 == _5284;
    assign _5288 = _5285 ? _5287 : _5286;
    assign _5364 = { _5288,
                     _5293,
                     _5298,
                     _5303,
                     _5308,
                     _5313,
                     _5318,
                     _5323,
                     _5328,
                     _5333,
                     _5338,
                     _5343,
                     _5348,
                     _5353,
                     _5358,
                     _5363 };
    assign _5365 = f_store_we ? _191 : _5364;
    always @(posedge _439) begin
        if (_5366)
            _5367[_5282] <= _5365;
    end
    assign _5279 = f_pf_n[1:0];
    assign _5278 = f_beat_r[1:0];
    assign f_beat = _1297 ? _5279 : _5278;
    assign _5281 = { _1295,
                     f_beat };
    assign _4600 = 13'b0000000000001;
    assign _4601 = f_sw_cnt + _4600;
    assign _4599 = _3772 ? _2751 : f_sw_cnt;
    assign _4602 = f_sweeping ? _4601 : _4599;
    assign _199 = _4602;
    always @(posedge _439) begin
        if (_437)
            f_sw_cnt <= _2751;
        else
            f_sw_cnt <= _199;
    end
    assign _5276 = f_sw_cnt[11:4];
    assign _201 = host_rec_waddr;
    assign _5272 = f_pf_n[1:0];
    assign _4069 = _4051 ? _4030 : _4034;
    assign _4068 = _4054 ? _4039 : _4044;
    assign _4070 = _4065 ? _4069 : _4068;
    assign _4066 = _4054 | _4056;
    assign _4065 = _4051 | _4052;
    assign _4067 = _4065 | _4066;
    assign _4071 = _4067 ? _4070 : _4044;
    assign _4062 = _4033 ? _4030 : _4034;
    assign _4061 = _4042 ? _4039 : _4044;
    assign _4063 = _4058 ? _4062 : _4061;
    assign _4059 = _4042 | _4047;
    assign _4058 = _4033 | _4037;
    assign _4060 = _4058 | _4059;
    assign _4064 = _4060 ? _4063 : _4044;
    assign _2255 = _1789[62:62];
    assign _2254 = _2252 == _2719;
    assign _2256 = _2254 & _2255;
    assign _2257 = _2256 & f_tx_last;
    assign _2258 = ~ _2257;
    assign _2252 = _1789[61:58];
    always @* begin
        case (_2252)
        0:
            _2259 = _2258;
        1:
            _2259 = _1677;
        2:
            _2259 = _1681;
        3:
            _2259 = _1685;
        4:
            _2259 = f_tx_empty;
        5:
            _2259 = _1116;
        6:
            _2259 = f_flag6;
        7:
            _2259 = _1704;
        8:
            _2259 = _545;
        9:
            _2259 = _1024;
        10:
            _2259 = _1027;
        11:
            _2259 = _1030;
        12:
            _2259 = _800;
        13:
            _2259 = _1014;
        14:
            _2259 = _1712;
        default:
            _2259 = _1020;
        endcase
    end
    assign _2260 = _2259 ^ _2255;
    assign _4044 = _1789[110:105];
    assign _4045 = _4044 == _1295;
    assign _4046 = ~ _4045;
    assign f_valid3 = _1789[111:111];
    assign _4047 = f_valid3 & _4046;
    assign _4056 = _4047 & _2260;
    assign _2087 = _1783[62:62];
    assign _2086 = _2084 == _2719;
    assign _2088 = _2086 & _2087;
    assign _2089 = _2088 & f_tx_last;
    assign _2090 = ~ _2089;
    assign _2084 = _1783[61:58];
    always @* begin
        case (_2084)
        0:
            _2091 = _2090;
        1:
            _2091 = _1677;
        2:
            _2091 = _1681;
        3:
            _2091 = _1685;
        4:
            _2091 = f_tx_empty;
        5:
            _2091 = _1116;
        6:
            _2091 = f_flag6;
        7:
            _2091 = _1704;
        8:
            _2091 = _545;
        9:
            _2091 = _1024;
        10:
            _2091 = _1027;
        11:
            _2091 = _1030;
        12:
            _2091 = _800;
        13:
            _2091 = _1014;
        14:
            _2091 = _1712;
        default:
            _2091 = _1020;
        endcase
    end
    assign _2092 = _2091 ^ _2087;
    assign _4039 = _1783[110:105];
    assign _4040 = _4039 == _1295;
    assign _4041 = ~ _4040;
    assign f_valid2 = _1783[111:111];
    assign _4042 = f_valid2 & _4041;
    assign _4054 = _4042 & _2092;
    assign _1920 = _1777[62:62];
    assign _1919 = _1917 == _2719;
    assign _1921 = _1919 & _1920;
    assign _1922 = _1921 & f_tx_last;
    assign _1923 = ~ _1922;
    assign _1917 = _1777[61:58];
    always @* begin
        case (_1917)
        0:
            _1924 = _1923;
        1:
            _1924 = _1677;
        2:
            _1924 = _1681;
        3:
            _1924 = _1685;
        4:
            _1924 = f_tx_empty;
        5:
            _1924 = _1116;
        6:
            _1924 = f_flag6;
        7:
            _1924 = _1704;
        8:
            _1924 = _545;
        9:
            _1924 = _1024;
        10:
            _1924 = _1027;
        11:
            _1924 = _1030;
        12:
            _1924 = _800;
        13:
            _1924 = _1014;
        14:
            _1924 = _1712;
        default:
            _1924 = _1020;
        endcase
    end
    assign _1925 = _1924 ^ _1920;
    assign _4034 = _1777[110:105];
    assign _4035 = _4034 == _1295;
    assign _4036 = ~ _4035;
    assign _4037 = f_valid1 & _4036;
    assign _4052 = _4037 & _1925;
    assign _4606 = _1004 ? _2461 : _4604;
    assign _4604 = _962 ? _2461 : _1020;
    assign _4607 = _947 ? _4606 : _4604;
    assign _4609 = _765 ? _2459 : _4607;
    assign _4611 = _763 ? _2459 : _4609;
    assign _202 = _4611;
    always @(posedge _439) begin
        if (_437)
            _1020 <= _2459;
        else
            _1020 <= _202;
    end
    assign _4901 = _4630[7:0];
    assign _4902 = _4901 == _4700;
    assign _4867 = _4630[7:0];
    assign _4868 = _4867 + _4700;
    assign _4869 = { _480,
                     _4868 };
    assign _4863 = 16'b1010000000000001;
    assign _4861 = _4855[15:1];
    assign _4862 = { _2459,
                     _4861 };
    assign _4864 = _4862 ^ _4863;
    assign _4858 = _4855[15:1];
    assign _4859 = { _2459,
                     _4858 };
    assign _4851 = _4845[15:1];
    assign _4852 = { _2459,
                     _4851 };
    assign _4854 = _4852 ^ _4863;
    assign _4848 = _4845[15:1];
    assign _4849 = { _2459,
                     _4848 };
    assign _4841 = _4835[15:1];
    assign _4842 = { _2459,
                     _4841 };
    assign _4844 = _4842 ^ _4863;
    assign _4838 = _4835[15:1];
    assign _4839 = { _2459,
                     _4838 };
    assign _4831 = _4825[15:1];
    assign _4832 = { _2459,
                     _4831 };
    assign _4834 = _4832 ^ _4863;
    assign _4828 = _4825[15:1];
    assign _4829 = { _2459,
                     _4828 };
    assign _4821 = _4815[15:1];
    assign _4822 = { _2459,
                     _4821 };
    assign _4824 = _4822 ^ _4863;
    assign _4818 = _4815[15:1];
    assign _4819 = { _2459,
                     _4818 };
    assign _4811 = _4805[15:1];
    assign _4812 = { _2459,
                     _4811 };
    assign _4814 = _4812 ^ _4863;
    assign _4808 = _4805[15:1];
    assign _4809 = { _2459,
                     _4808 };
    assign _4801 = _4795[15:1];
    assign _4802 = { _2459,
                     _4801 };
    assign _4804 = _4802 ^ _4863;
    assign _4798 = _4795[15:1];
    assign _4799 = { _2459,
                     _4798 };
    assign _4791 = _4785[15:1];
    assign _4792 = { _2459,
                     _4791 };
    assign _4794 = _4792 ^ _4863;
    assign _4788 = _4785[15:1];
    assign _4789 = { _2459,
                     _4788 };
    assign _4784 = { _480,
                     _4700 };
    assign _4785 = _4630 ^ _4784;
    assign _4786 = _4785[0:0];
    assign _4795 = _4786 ? _4794 : _4789;
    assign _4796 = _4795[0:0];
    assign _4805 = _4796 ? _4804 : _4799;
    assign _4806 = _4805[0:0];
    assign _4815 = _4806 ? _4814 : _4809;
    assign _4816 = _4815[0:0];
    assign _4825 = _4816 ? _4824 : _4819;
    assign _4826 = _4825[0:0];
    assign _4835 = _4826 ? _4834 : _4829;
    assign _4836 = _4835[0:0];
    assign _4845 = _4836 ? _4844 : _4839;
    assign _4846 = _4845[0:0];
    assign _4855 = _4846 ? _4854 : _4849;
    assign _4856 = _4855[0:0];
    assign _4865 = _4856 ? _4864 : _4859;
    assign _4779 = 8'b00000111;
    assign _4776 = _4771[6:0];
    assign _4778 = { _4776,
                     _2459 };
    assign _4780 = _4778 ^ _4779;
    assign _4773 = _4771[6:0];
    assign _4775 = { _4773,
                     _2459 };
    assign _4766 = _4761[6:0];
    assign _4768 = { _4766,
                     _2459 };
    assign _4770 = _4768 ^ _4779;
    assign _4763 = _4761[6:0];
    assign _4765 = { _4763,
                     _2459 };
    assign _4756 = _4751[6:0];
    assign _4758 = { _4756,
                     _2459 };
    assign _4760 = _4758 ^ _4779;
    assign _4753 = _4751[6:0];
    assign _4755 = { _4753,
                     _2459 };
    assign _4746 = _4741[6:0];
    assign _4748 = { _4746,
                     _2459 };
    assign _4750 = _4748 ^ _4779;
    assign _4743 = _4741[6:0];
    assign _4745 = { _4743,
                     _2459 };
    assign _4736 = _4731[6:0];
    assign _4738 = { _4736,
                     _2459 };
    assign _4740 = _4738 ^ _4779;
    assign _4733 = _4731[6:0];
    assign _4735 = { _4733,
                     _2459 };
    assign _4726 = _4721[6:0];
    assign _4728 = { _4726,
                     _2459 };
    assign _4730 = _4728 ^ _4779;
    assign _4723 = _4721[6:0];
    assign _4725 = { _4723,
                     _2459 };
    assign _4716 = _4711[6:0];
    assign _4718 = { _4716,
                     _2459 };
    assign _4720 = _4718 ^ _4779;
    assign _4713 = _4711[6:0];
    assign _4715 = { _4713,
                     _2459 };
    assign _4706 = _4701[6:0];
    assign _4708 = { _4706,
                     _2459 };
    assign _4710 = _4708 ^ _4779;
    assign _4703 = _4701[6:0];
    assign _4705 = { _4703,
                     _2459 };
    always @(posedge _439) begin
        if (_437)
            _4699 <= _480;
        else
            _4699 <= _4696;
    end
    assign _4633 = _209[2:2];
    assign _4700 = _4633 ? _4699 : f_eng_d;
    assign _4632 = _4630[7:0];
    assign _4701 = _4632 ^ _4700;
    assign _4702 = _4701[7:7];
    assign _4711 = _4702 ? _4710 : _4705;
    assign _4712 = _4711[7:7];
    assign _4721 = _4712 ? _4720 : _4715;
    assign _4722 = _4721[7:7];
    assign _4731 = _4722 ? _4730 : _4725;
    assign _4732 = _4731[7:7];
    assign _4741 = _4732 ? _4740 : _4735;
    assign _4742 = _4741[7:7];
    assign _4751 = _4742 ? _4750 : _4745;
    assign _4752 = _4751[7:7];
    assign _4761 = _4752 ? _4760 : _4755;
    assign _4762 = _4761[7:7];
    assign _4771 = _4762 ? _4770 : _4765;
    assign _4772 = _4771[7:7];
    assign _4781 = _4772 ? _4780 : _4775;
    assign _4782 = { _480,
                     _4781 };
    assign _4626 = _4612 == _2781;
    assign _4629 = _4626 ? _2733 : _2290;
    assign _4873 = _4612 == _3603;
    assign _4875 = _4873 ? _2290 : _4629;
    assign _4871 = _4621 ? _4870 : _465;
    assign _4876 = _4615 ? _4875 : _4871;
    assign _203 = _4876;
    always @(posedge _439) begin
        if (_437)
            _465 <= _2290;
        else
            _465 <= _203;
    end
    assign _4892 = _4621 ? _2459 : _4624;
    assign _4888 = f_w_rx_pin[2:2];
    assign _4886 = f_w_rx_op == _3603;
    assign _4887 = _2307 & _4886;
    assign _4889 = _4887 & _4888;
    assign _4884 = _4883 | _298;
    assign _4890 = _4884 | _4889;
    assign _4894 = _4890 ? _2461 : _4892;
    assign _4896 = _4615 ? _2459 : _4894;
    assign _204 = _4896;
    always @(posedge _439) begin
        if (_437)
            _4624 <= _2459;
        else
            _4624 <= _204;
    end
    assign _4630 = _4624 ? _4629 : _465;
    always @* begin
        case (_4612)
        0:
            _4870 = _4630;
        1:
            _4870 = _4782;
        2:
            _4870 = _4865;
        default:
            _4870 = _4869;
        endcase
    end
    assign _4900 = _4870 == _2290;
    assign _4898 = _4612 == _2696;
    assign _4903 = _4898 ? _4902 : _4900;
    assign _4617 = f_act_en & _2422;
    always @(posedge _439) begin
        if (_437)
            _4620 <= _2459;
        else
            _4620 <= _4617;
    end
    assign _4616 = _209[2:2];
    assign _4621 = _4616 ? _4620 : f_eng_push;
    assign _4904 = _4621 ? _4903 : _1711;
    assign _4612 = _209[1:0];
    assign _4614 = _4612 == _3603;
    assign _4615 = _2554 | _4614;
    assign _4906 = _4615 ? _2459 : _4904;
    assign _205 = _4906;
    always @(posedge _439) begin
        if (_437)
            _1711 <= _2459;
        else
            _1711 <= _205;
    end
    assign _4909 = _1149 ? _4908 : g_sr;
    assign _4910 = _1004 ? g_sr : _4909;
    assign _4911 = _947 ? _4910 : g_sr;
    assign _4913 = _765 ? _2290 : _4911;
    assign _206 = _4913;
    always @(posedge _439) begin
        if (_437)
            g_sr <= _2290;
        else
            g_sr <= _206;
    end
    assign _4907 = g_sr[14:0];
    assign _4908 = { _4907,
                     _995 };
    assign _4915 = _4908 ^ _213;
    assign _4916 = _4915 & _211;
    assign _4918 = _4916 == _2290;
    assign _4914 = ~ _320;
    assign _4919 = _4914 & _4918;
    assign _4921 = _4919 ? _2461 : _1017;
    assign _4922 = _1149 ? _4921 : _1017;
    assign _4923 = _1004 ? _1017 : _4922;
    assign _4924 = _947 ? _4923 : _1017;
    assign _4926 = _765 ? _2459 : _4924;
    assign _4928 = _763 ? _2459 : _4926;
    assign _207 = _4928;
    always @(posedge _439) begin
        if (_437)
            _1017 <= _2459;
        else
            _1017 <= _207;
    end
    assign _209 = host_crc_cfg;
    assign _1705 = _209[1:0];
    assign _1707 = _1705 == _3603;
    assign _1708 = ~ _1707;
    assign _1712 = _1708 ? _1711 : _1017;
    assign _211 = host_lane1_sync_mask;
    assign _213 = host_lane1_sync;
    assign _4961 = g_crc[31:16];
    assign _4962 = _4961 ^ _213;
    assign _4963 = _4962 & _211;
    assign _4965 = _4963 == _2290;
    assign _4936 = _995 == _4223;
    assign _4937 = ~ _4936;
    assign _4939 = _4935 ? _4938 : g_crc_bad;
    assign _4940 = _1149 ? _4939 : g_crc_bad;
    assign _4941 = _1004 ? g_crc_bad : _4940;
    assign _4942 = _947 ? _4941 : g_crc_bad;
    assign _4944 = _765 ? _2459 : _4942;
    assign _214 = _4944;
    always @(posedge _439) begin
        if (_437)
            g_crc_bad <= _2459;
        else
            g_crc_bad <= _214;
    end
    assign _4938 = g_crc_bad | _4937;
    assign _4955 = ~ _4938;
    assign _4954 = g_left == _6122;
    assign _4956 = _4954 ? _4955 : _1014;
    assign _4957 = _4935 ? _4956 : _1014;
    assign _4958 = _1149 ? _4957 : _1014;
    assign _4959 = _1004 ? _1014 : _4958;
    assign _4960 = _947 ? _4959 : _1014;
    assign _4948 = ~ _763;
    assign _4946 = ~ _765;
    assign _4945 = g_rx_push & _320;
    assign _4947 = _4945 & _4946;
    assign _4949 = _4947 & _4948;
    assign _215 = _4949;
    always @(posedge _439) begin
        if (_437)
            g_resid_chk <= _2459;
        else
            g_resid_chk <= _215;
    end
    assign _4966 = g_resid_chk ? _4965 : _4960;
    assign _4968 = _765 ? _2459 : _4966;
    assign _4970 = _763 ? _2459 : _4968;
    assign _216 = _4970;
    always @(posedge _439) begin
        if (_437)
            _1014 <= _2459;
        else
            _1014 <= _216;
    end
    assign _5035 = _753 ? _2461 : _5033;
    assign _5006 = _1093 ? _5005 : _4973;
    assign _5007 = _1085 ? _5006 : _4973;
    assign _217 = _5007;
    always @(posedge _439) begin
        if (_437)
            _4973 <= _2459;
        else
            _4973 <= _217;
    end
    assign _5019 = ~ _5005;
    assign _5017 = ~ f_lane0_out;
    assign _5018 = _5005 ? f_lane0_out : _5017;
    always @* begin
        case (_404)
        0:
            _5020 = _5005;
        1:
            _5020 = _5018;
        2:
            _5020 = _5019;
        default:
            _5020 = _5005;
        endcase
    end
    assign _5021 = _1093 ? _5020 : _2461;
    assign _5022 = _1085 ? _5021 : f_lane0_out;
    assign _5014 = ~ _1084;
    assign _5011 = _404 == _2781;
    assign _5008 = ~ _413;
    assign _5009 = _512 & _5008;
    assign _5012 = _5009 & _5011;
    assign _5013 = _5012 & _695;
    assign _5015 = _5013 & _5014;
    assign _5023 = _5015 ? _4973 : _5022;
    assign _5025 = _711 ? _2461 : _5023;
    assign _5027 = _1068 ? _2461 : _5025;
    assign _5029 = _507 ? _2461 : _5027;
    assign _5031 = _505 ? _2461 : _5029;
    assign _218 = _5031;
    always @(posedge _439) begin
        if (_437)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _218;
    end
    assign _709 = _528 == f_lane0_out;
    assign _710 = ~ _709;
    assign _703 = _404 == _2781;
    assign _704 = ~ _703;
    assign _700 = ~ _408;
    assign _220 = host_lane0_readback;
    assign _697 = ~ _413;
    assign _698 = _512 & _697;
    assign _699 = _698 & _220;
    assign _701 = _699 & _700;
    assign _705 = _701 & _704;
    assign _706 = _705 & _695;
    assign _711 = _706 & _710;
    assign _5033 = _711 ? _2461 : _1030;
    assign _5036 = _696 ? _5035 : _5033;
    assign _5038 = _507 ? _2459 : _5036;
    assign _5040 = _505 ? _2459 : _5038;
    assign _221 = _5040;
    always @(posedge _439) begin
        if (_437)
            _1030 <= _2459;
        else
            _1030 <= _221;
    end
    assign _5043 = _1033 ? _5042 : g_sr_0;
    assign _5044 = _753 ? g_sr_0 : _5043;
    assign _5045 = _696 ? _5044 : g_sr_0;
    assign _5047 = _507 ? _2290 : _5045;
    assign _222 = _5047;
    always @(posedge _439) begin
        if (_437)
            g_sr_0 <= _2290;
        else
            g_sr_0 <= _222;
    end
    assign _5041 = g_sr_0[14:0];
    assign _5042 = { _5041,
                     _744 };
    assign _5049 = _5042 ^ _227;
    assign _5050 = _5049 & _225;
    assign _5052 = _5050 == _2290;
    assign _5048 = ~ _376;
    assign _5053 = _5048 & _5052;
    assign _5055 = _5053 ? _2461 : _1027;
    assign _5056 = _1033 ? _5055 : _1027;
    assign _5057 = _753 ? _1027 : _5056;
    assign _5058 = _696 ? _5057 : _1027;
    assign _5060 = _507 ? _2459 : _5058;
    assign _5062 = _505 ? _2459 : _5060;
    assign _223 = _5062;
    always @(posedge _439) begin
        if (_437)
            _1027 <= _2459;
        else
            _1027 <= _223;
    end
    assign _225 = host_lane0_sync_mask;
    assign _227 = host_lane0_sync;
    assign _5095 = g_crc_0[31:16];
    assign _5096 = _5095 ^ _227;
    assign _5097 = _5096 & _225;
    assign _5099 = _5097 == _2290;
    assign _5070 = _744 == _4978;
    assign _5071 = ~ _5070;
    assign _5073 = _5069 ? _5072 : g_crc_bad_0;
    assign _5074 = _1033 ? _5073 : g_crc_bad_0;
    assign _5075 = _753 ? g_crc_bad_0 : _5074;
    assign _5076 = _696 ? _5075 : g_crc_bad_0;
    assign _5078 = _507 ? _2459 : _5076;
    assign _228 = _5078;
    always @(posedge _439) begin
        if (_437)
            g_crc_bad_0 <= _2459;
        else
            g_crc_bad_0 <= _228;
    end
    assign _5072 = g_crc_bad_0 | _5071;
    assign _5089 = ~ _5072;
    assign _5088 = g_left_0 == _6122;
    assign _5090 = _5088 ? _5089 : _1024;
    assign _5091 = _5069 ? _5090 : _1024;
    assign _5092 = _1033 ? _5091 : _1024;
    assign _5093 = _753 ? _1024 : _5092;
    assign _5094 = _696 ? _5093 : _1024;
    assign _5082 = ~ _505;
    assign _5080 = ~ _507;
    assign _5079 = g_rx_push_0 & _376;
    assign _5081 = _5079 & _5080;
    assign _5083 = _5081 & _5082;
    assign _229 = _5083;
    always @(posedge _439) begin
        if (_437)
            g_resid_chk_0 <= _2459;
        else
            g_resid_chk_0 <= _229;
    end
    assign _5100 = g_resid_chk_0 ? _5099 : _5094;
    assign _5102 = _507 ? _2459 : _5100;
    assign _5104 = _505 ? _2459 : _5102;
    assign _230 = _5104;
    always @(posedge _439) begin
        if (_437)
            _1024 <= _2459;
        else
            _1024 <= _230;
    end
    assign _232 = host_match_addr;
    assign _1703 = f_rx_sr[7:1];
    assign _1704 = _1703 == _232;
    assign _1701 = f_rx_sr[7:7];
    assign _1699 = f_rx_sr[6:6];
    assign _1697 = f_rx_sr[5:5];
    assign _1695 = f_rx_sr[4:4];
    assign _1693 = f_rx_sr[3:3];
    assign _1691 = f_rx_sr[2:2];
    assign _1689 = f_rx_sr[1:1];
    assign _1688 = f_rx_sr[0:0];
    assign _1690 = _1688 ^ _1689;
    assign _1692 = _1690 ^ _1691;
    assign _1694 = _1692 ^ _1693;
    assign _1696 = _1694 ^ _1695;
    assign _1698 = _1696 ^ _1697;
    assign _1700 = _1698 ^ _1699;
    assign f_flag6 = _1700 ^ _1701;
    assign _5142 = f_rx_used + _6122;
    assign _5140 = f_rx_used - _6122;
    assign _5143 = _3389 ? _5142 : _5140;
    assign _5136 = f_rx_rc - _6122;
    assign _5137 = _3403 ? _5136 : f_rx_rc;
    assign _5132 = ~ _298;
    assign _5126 = ~ f_eng_push;
    assign _5127 = _4883 & _5126;
    assign _5115 = _4883 & f_eng_push;
    assign _5114 = _5113 | _4883;
    assign _5116 = _2352 ? _5115 : _5114;
    assign _5109 = ~ _2352;
    assign _5110 = _5109 & _4883;
    assign _5117 = f_eng_wait ? _5116 : _5110;
    assign _5106 = ~ f_eng_push;
    assign _5105 = ~ f_eng_wait;
    assign _5107 = _5105 & _5106;
    assign _5108 = _298 | _5107;
    assign _5119 = _5108 ? _2459 : _5117;
    assign _233 = _5119;
    always @(posedge _439) begin
        if (_437)
            _5113 <= _2459;
        else
            _5113 <= _233;
    end
    assign _5128 = _5113 | _5127;
    assign _5125 = f_eng_wait & _2352;
    assign _5129 = _5125 & _5128;
    assign _5122 = ~ f_eng_push;
    assign _5123 = _5122 | _2352;
    assign _4879 = f_w_rx_pin[1:1];
    assign _4877 = ~ f_entry_now;
    assign _4878 = _2325 & _4877;
    assign _4880 = _4878 & _4879;
    always @(posedge _439) begin
        if (_437)
            _4883 <= _2459;
        else
            _4883 <= _4880;
    end
    assign _5120 = ~ f_eng_wait;
    assign _5121 = _5120 & _4883;
    assign _5124 = _5121 & _5123;
    assign _5130 = _5124 | _5129;
    assign _234 = _5130;
    assign _5133 = _234 & _5132;
    assign _5131 = ~ _296;
    assign _5134 = _5131 | _5133;
    assign _5145 = _5134 ? _5144 : _5137;
    always @(posedge _439) begin
        if (_437)
            _5148 <= _1294;
        else
            _5148 <= _5145;
    end
    assign f_rx_rc = _5148;
    assign _3385 = f_rx_rc == _1294;
    assign _3402 = ~ _3385;
    assign _237 = host_rx_pop;
    assign _3403 = _237 & _3402;
    assign _3388 = ~ _298;
    assign _3386 = ~ _1116;
    assign _5155 = ~ _5154;
    assign _5151 = f_eng_wait | f_eng_push;
    assign _5149 = _1148 | _1230;
    assign _5150 = _1114 | _5149;
    assign _5152 = _5150 | _5151;
    assign _5156 = _5152 & _5155;
    assign f_rx_push = _5156;
    assign _3387 = f_rx_push & _3386;
    assign _3389 = _3387 & _3388;
    assign _5138 = _3389 ^ _3403;
    assign _5144 = _5138 ? _5143 : f_rx_used;
    assign _5157 = _298 ? _5137 : _5144;
    always @(posedge _439) begin
        if (_437)
            _5160 <= _1294;
        else
            _5160 <= _5157;
    end
    assign f_rx_used = _5160;
    assign _1116 = f_rx_used == _1117;
    assign _1685 = f_rx_sr[0:0];
    assign _5180 = f_tx_sr[7:1];
    assign _5181 = { vdd,
                     _5180 };
    assign _5176 = f_tx_sr[7:4];
    assign _5177 = { _5284,
                     _5176 };
    assign _5173 = f_tx_sr[7:2];
    assign _5174 = { _2696,
                     _5173 };
    assign _5170 = f_tx_sr[7:1];
    assign _5171 = { vdd,
                     _5170 };
    assign _3665 = f_w_rx_pin[1:0];
    assign _3663 = f_w_rx_op == _3603;
    assign _3666 = _3663 ? _3665 : _3603;
    always @* begin
        case (_3666)
        0:
            _5179 = _5171;
        1:
            _5179 = _5174;
        2:
            _5179 = _5177;
        default:
            _5179 = _1137;
        endcase
    end
    assign _5182 = f_entry_now ? _5181 : _5179;
    assign _5168 = _4696[7:7];
    assign _5167 = _4696[6:6];
    assign _5166 = _4696[5:5];
    assign _5165 = _4696[4:4];
    assign _5164 = _4696[3:3];
    assign _5163 = _4696[2:2];
    assign _5162 = _4696[1:1];
    assign _5161 = _4696[0:0];
    assign _5169 = { _5161,
                     _5162,
                     _5163,
                     _5164,
                     _5165,
                     _5166,
                     _5167,
                     _5168 };
    assign _4696 = f_tx_empty ? _1137 : _4436;
    always @* begin
        case (f_a_tx_op)
        0:
            _5183 = f_tx_sr;
        1:
            _5183 = _4696;
        2:
            _5183 = _5169;
        default:
            _5183 = _5182;
        endcase
    end
    assign _5184 = f_act_en ? _5183 : f_tx_sr;
    assign _240 = _5184;
    always @(posedge _439) begin
        if (_437)
            f_tx_sr <= _480;
        else
            f_tx_sr <= _240;
    end
    assign _1681 = f_tx_sr[0:0];
    assign _242 = host_cnt_b;
    assign _5197 = _468 + _1141;
    assign _244 = host_cnt_a;
    assign _246 = host_cnt_updown;
    assign _5198 = _246 ? _5197 : _244;
    assign _5195 = _468 - _1141;
    assign _5191 = f_shadow0[30:29];
    assign _5190 = _1415[30:29];
    assign _5192 = _1297 ? _5191 : _5190;
    assign _5188 = _1789[99:98];
    assign _5187 = _1783[99:98];
    assign _5186 = _1777[99:98];
    assign _5185 = _1326[99:98];
    always @* begin
        case (f_winner)
        0:
            _5189 = _5185;
        1:
            _5189 = _5186;
        2:
            _5189 = _5187;
        default:
            _5189 = _5188;
        endcase
    end
    assign _5193 = f_entry_now ? _5192 : _5189;
    always @* begin
        case (_5193)
        0:
            _5199 = _468;
        1:
            _5199 = _5195;
        2:
            _5199 = _5198;
        default:
            _5199 = _242;
        endcase
    end
    assign _5200 = f_act_en ? _5199 : _468;
    assign _247 = _5200;
    always @(posedge _439) begin
        if (_437)
            _468 <= _480;
        else
            _468 <= _247;
    end
    assign _1677 = _468 == _480;
    assign f_tx_head_mark = _4435[8:8];
    assign _5207 = ~ f_tx_empty;
    assign _5209 = _5207 & f_tx_head_mark;
    assign _5204 = f_a_tx_op == _2781;
    assign _5202 = f_a_tx_op == _2780;
    assign _5205 = _5202 | _5204;
    assign _5206 = f_act_en & _5205;
    assign _5210 = _5206 ? _5209 : f_tx_last;
    assign _248 = _5210;
    always @(posedge _439) begin
        if (_437)
            f_tx_last <= _2459;
        else
            f_tx_last <= _248;
    end
    assign _1669 = _1326[62:62];
    assign _1668 = _1666 == _2719;
    assign _1670 = _1668 & _1669;
    assign _1674 = _1670 & f_tx_last;
    assign _1675 = ~ _1674;
    assign _1666 = _1326[61:58];
    always @* begin
        case (_1666)
        0:
            _1713 = _1675;
        1:
            _1713 = _1677;
        2:
            _1713 = _1681;
        3:
            _1713 = _1685;
        4:
            _1713 = f_tx_empty;
        5:
            _1713 = _1116;
        6:
            _1713 = f_flag6;
        7:
            _1713 = _1704;
        8:
            _1713 = _545;
        9:
            _1713 = _1024;
        10:
            _1713 = _1027;
        11:
            _1713 = _1030;
        12:
            _1713 = _800;
        13:
            _1713 = _1014;
        14:
            _1713 = _1712;
        default:
            _1713 = _1020;
        endcase
    end
    assign _1714 = _1713 ^ _1669;
    assign _4051 = _4033 & _1714;
    assign _4053 = _4051 | _4052;
    assign _4055 = _4053 | _4054;
    assign _4057 = _4055 | _4056;
    assign _4072 = _4057 ? _4071 : _4064;
    assign _5211 = _4076 ? _4072 : f_pf_loc;
    assign _249 = _5211;
    always @(posedge _439) begin
        if (_437)
            f_pf_loc <= _1294;
        else
            f_pf_loc <= _249;
    end
    assign _5273 = { f_pf_loc,
                     _5272 };
    assign _5271 = _5270[11:4];
    assign _5274 = _5248 ? _5273 : _5271;
    assign _5275 = f_store_we ? _201 : _5274;
    assign _5277 = f_sweeping ? _5276 : _5275;
    assign _5282 = f_fetch_rd ? _5281 : _5277;
    assign _5368 = _5367[_5282];
    always @(posedge _439) begin
        if (_5382)
            _5383 <= _5368;
    end
    assign _250 = _5383;
    assign _485 = _250[7:0];
    always @* begin
        case (_2596)
        0:
            _5269 = f_pkt_wa0;
        1:
            _5269 = f_pkt_wa1;
        2:
            _5269 = _5256;
        default:
            _5269 = _5256;
        endcase
    end
    assign _5266 = f_pkt_addr0[11:0];
    assign _5384 = f_pkt_addr0[11:0];
    assign _5385 = f_pkt_acc0 ? _5384 : f_pkt_wa0;
    assign _251 = _5385;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wa0 <= _2796;
        else
            f_pkt_wa0 <= _251;
    end
    assign _5267 = f_pkt_tx_req0 ? _5266 : f_pkt_wa0;
    assign _5260 = f_pkt_addr1[11:0];
    assign _5386 = f_pkt_addr1[11:0];
    assign _5387 = f_pkt_acc1 ? _5386 : f_pkt_wa1;
    assign _252 = _5387;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wa1 <= _2796;
        else
            f_pkt_wa1 <= _252;
    end
    assign _5261 = f_pkt_tx_req1 ? _5260 : f_pkt_wa1;
    assign _4581 = ~ f_sweeping;
    assign _254 = host_pkt_addr;
    assign _2511 = { gnd,
                     _254 };
    assign _2514 = _2511 < _2513;
    assign _2515 = _257 & _2514;
    assign _5391 = ~ _5390;
    assign _5392 = f_pkt_gh & _5391;
    assign _255 = _5392;
    always @(posedge _439) begin
        if (_437)
            _478 <= _2459;
        else
            _478 <= _255;
    end
    assign _5398 = _2596 == _2781;
    assign _5399 = f_rmw_go & _5398;
    assign _257 = host_pkt_we;
    assign _5393 = _4582 ? _257 : _5390;
    assign _258 = _5393;
    always @(posedge _439) begin
        if (_437)
            _5390 <= _2459;
        else
            _5390 <= _258;
    end
    assign _5395 = ~ _5390;
    assign _5376 = f_pkt_tx_req1 | _5234;
    assign _5377 = ~ _5376;
    assign _5373 = f_pkt_tx_req0 | _4204;
    assign _5374 = ~ _5373;
    assign _5375 = _4184 & _5374;
    assign _5378 = _5375 & _5377;
    assign f_pkt_gh = _5378 & _5240;
    assign _5396 = f_pkt_gh & _5395;
    assign _5400 = _5396 | _5399;
    assign _5402 = _5400 ? _2459 : _5240;
    assign _5404 = _4582 ? _2461 : _5402;
    assign _5406 = f_spec_we ? _2459 : _5404;
    assign _259 = _5406;
    always @(posedge _439) begin
        if (_437)
            _5240 <= _2459;
        else
            _5240 <= _259;
    end
    assign _5407 = _5240 | _478;
    assign _260 = _5407;
    assign _2516 = _260 | _2515;
    assign _2517 = _262 & _2516;
    assign _4579 = ~ _2517;
    assign _262 = host_pkt_req;
    assign _4580 = _262 & _4579;
    assign _4582 = _4580 & _4581;
    assign _5408 = _4582 ? _254 : _5256;
    assign _263 = _5408;
    always @(posedge _439) begin
        if (_437)
            _5256 <= _2796;
        else
            _5256 <= _263;
    end
    assign _5262 = f_pkt_g1 ? _5261 : _5256;
    assign _5268 = f_pkt_g0 ? _5267 : _5262;
    assign _5270 = f_rmw_go ? _5269 : _5268;
    assign _5409 = _5270[3:0];
    assign _264 = _5409;
    always @(posedge _439) begin
        if (_437)
            _484 <= _2719;
        else
            _484 <= _264;
    end
    always @* begin
        case (_484)
        0:
            _501 = _485;
        1:
            _501 = _486;
        2:
            _501 = _487;
        3:
            _501 = _488;
        4:
            _501 = _489;
        5:
            _501 = _490;
        6:
            _501 = _491;
        7:
            _501 = _492;
        8:
            _501 = _493;
        9:
            _501 = _494;
        10:
            _501 = _495;
        11:
            _501 = _496;
        12:
            _501 = _497;
        13:
            _501 = _498;
        14:
            _501 = _499;
        default:
            _501 = _500;
        endcase
    end
    assign _5233 = _342 & _356;
    assign _5234 = _5233 & f_pkt_wv1;
    assign _2609 = f_pkt_addr1 < _2513;
    assign _2610 = ~ _2609;
    assign _2604 = { gnd,
                     _471 };
    assign _266 = host_pkt1_start;
    assign _2603 = { gnd,
                     _266 };
    assign f_pkt_addr1 = _2603 + _2604;
    assign _2606 = f_pkt_addr1[12:12];
    assign _2607 = ~ _2606;
    assign _268 = host_pkt1_len;
    assign _5422 = 12'b000000000001;
    assign _5423 = _471 + _5422;
    assign _5420 = _471 + _5422;
    assign _5418 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5421 = _5418 ? _5420 : _471;
    assign _2598 = _2596 == _2780;
    assign f_pkt_wr1 = f_rmw_go & _2598;
    assign _5411 = f_pkt_wr1 ? _2459 : f_pkt_wv1;
    assign _5413 = f_pkt_acc1 ? _2461 : _5411;
    assign _5415 = f_spec_we ? _2459 : _5413;
    assign _269 = _5415;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wv1 <= _2459;
        else
            f_pkt_wv1 <= _269;
    end
    assign _2574 = ~ f_pkt_wv1;
    assign _2600 = _2574 | f_pkt_wr1;
    assign _2569 = _342 & _356;
    assign f_pkt_push1 = _1227 & _2569;
    assign _2601 = f_pkt_push1 & _2600;
    assign f_pkt_acc1 = _2601 & _2611;
    assign _5424 = f_pkt_acc1 ? _5423 : _5421;
    assign _5426 = _5417 ? _2796 : _5424;
    assign _270 = _5426;
    always @(posedge _439) begin
        if (_437)
            _471 <= _2796;
        else
            _471 <= _270;
    end
    assign _2602 = _471 < _268;
    assign _2608 = _2602 & _2607;
    assign _2611 = _2608 & _2610;
    assign _5230 = ~ _5229;
    assign _5225 = ~ _5224;
    assign _2471 = _792 | _770;
    assign _5434 = _5417 ? _2461 : _5219;
    assign _5436 = _5432 ? _2459 : _5434;
    assign _271 = _5436;
    always @(posedge _439) begin
        if (_437)
            _5219 <= _2459;
        else
            _5219 <= _271;
    end
    assign _5215 = ~ _356;
    assign _5216 = _342 & _5215;
    assign _5220 = _5216 & _5219;
    assign _5221 = _5220 & _2471;
    assign _5226 = _5221 & _5225;
    assign _5231 = _5226 & _5230;
    assign f_pkt_tx_req1 = _5231 & _2611;
    assign _5252 = f_pkt_tx_req1 | _5234;
    assign _5460 = f_pkt_wr0 ? _2459 : f_pkt_wv0;
    assign _460 = 7'b1000000;
    assign _5440 = _460 < _273;
    assign _273 = host_spec_locs;
    assign _5438 = _273 == _2776;
    assign _5441 = _5438 | _5440;
    assign _5443 = _5441 ? _460 : _273;
    assign _5444 = f_spec_we ? _5443 : _462;
    assign _274 = _5444;
    always @(posedge _439) begin
        if (_437)
            _462 <= _460;
        else
            _462 <= _274;
    end
    assign _2513 = { _462,
                     _1294 };
    assign _2633 = f_pkt_addr0 < _2513;
    assign _2634 = ~ _2633;
    assign _2628 = { gnd,
                     _474 };
    assign _276 = host_pkt0_start;
    assign _2627 = { gnd,
                     _276 };
    assign f_pkt_addr0 = _2627 + _2628;
    assign _2630 = f_pkt_addr0[12:12];
    assign _2631 = ~ _2630;
    assign _278 = host_pkt0_len;
    assign _5450 = _474 + _5422;
    assign _5447 = _474 + _5422;
    assign _5445 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5448 = _5445 ? _5447 : _474;
    assign _5451 = f_pkt_acc0 ? _5450 : _5448;
    assign _5453 = _4181 ? _2796 : _5451;
    assign _279 = _5453;
    always @(posedge _439) begin
        if (_437)
            _474 <= _2796;
        else
            _474 <= _279;
    end
    assign _2626 = _474 < _278;
    assign _2632 = _2626 & _2631;
    assign _2635 = _2632 & _2634;
    assign _5456 = f_pkt_g1 ? _2780 : _2781;
    assign _5458 = f_pkt_g0 ? _3603 : _5456;
    assign _280 = _5458;
    always @(posedge _439) begin
        if (_437)
            _2596 <= _3603;
        else
            _2596 <= _280;
    end
    assign _2622 = _2596 == _3603;
    assign _2592 = ~ _2591;
    assign f_rmw_go = _2577 & _2592;
    assign f_pkt_wr0 = f_rmw_go & _2622;
    assign _2620 = ~ f_pkt_wv0;
    assign _2624 = _2620 | f_pkt_wr0;
    assign _2615 = _415 & _413;
    assign f_pkt_push0 = _1111 & _2615;
    assign _2625 = f_pkt_push0 & _2624;
    assign f_pkt_acc0 = _2625 & _2635;
    assign _5462 = f_pkt_acc0 ? _2461 : _5460;
    assign _5464 = f_spec_we ? _2459 : _5462;
    assign _281 = _5464;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wv0 <= _2459;
        else
            f_pkt_wv0 <= _281;
    end
    assign _4203 = _415 & _413;
    assign _4204 = _4203 & f_pkt_wv0;
    assign _5249 = f_pkt_tx_req0 | _4204;
    assign _5250 = ~ _5249;
    assign _5251 = _4184 & _5250;
    assign f_pkt_g1 = _5251 & _5252;
    assign _5465 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5467 = _5417 ? _2459 : _5465;
    assign _5469 = _5432 ? _2459 : _5467;
    assign _282 = _5469;
    always @(posedge _439) begin
        if (_437)
            _5229 <= _2459;
        else
            _5229 <= _282;
    end
    assign _5473 = _5229 ? _501 : _5472;
    assign _283 = _5473;
    always @(posedge _439) begin
        if (_437)
            _5472 <= _480;
        else
            _5472 <= _283;
    end
    assign _284 = _5472;
    assign _4432 = _4244 == _3595;
    assign _4433 = _4241 & _4432;
    always @(posedge _439) begin
        if (_437)
            _4434 <= _1418;
        else
            if (_4433)
                _4434 <= _4234;
    end
    assign _4426 = _4244 == _3589;
    assign _4427 = _4241 & _4426;
    always @(posedge _439) begin
        if (_437)
            _4428 <= _1418;
        else
            if (_4427)
                _4428 <= _4234;
    end
    assign _4420 = _4244 == _3583;
    assign _4421 = _4241 & _4420;
    always @(posedge _439) begin
        if (_437)
            _4422 <= _1418;
        else
            if (_4421)
                _4422 <= _4234;
    end
    assign _4414 = _4244 == _3577;
    assign _4415 = _4241 & _4414;
    always @(posedge _439) begin
        if (_437)
            _4416 <= _1418;
        else
            if (_4415)
                _4416 <= _4234;
    end
    assign _4408 = _4244 == _3571;
    assign _4409 = _4241 & _4408;
    always @(posedge _439) begin
        if (_437)
            _4410 <= _1418;
        else
            if (_4409)
                _4410 <= _4234;
    end
    assign _4402 = _4244 == _3565;
    assign _4403 = _4241 & _4402;
    always @(posedge _439) begin
        if (_437)
            _4404 <= _1418;
        else
            if (_4403)
                _4404 <= _4234;
    end
    assign _4396 = _4244 == _3559;
    assign _4397 = _4241 & _4396;
    always @(posedge _439) begin
        if (_437)
            _4398 <= _1418;
        else
            if (_4397)
                _4398 <= _4234;
    end
    assign _4390 = _4244 == _3553;
    assign _4391 = _4241 & _4390;
    always @(posedge _439) begin
        if (_437)
            _4392 <= _1418;
        else
            if (_4391)
                _4392 <= _4234;
    end
    assign _4384 = _4244 == _3547;
    assign _4385 = _4241 & _4384;
    always @(posedge _439) begin
        if (_437)
            _4386 <= _1418;
        else
            if (_4385)
                _4386 <= _4234;
    end
    assign _4378 = _4244 == _3541;
    assign _4379 = _4241 & _4378;
    always @(posedge _439) begin
        if (_437)
            _4380 <= _1418;
        else
            if (_4379)
                _4380 <= _4234;
    end
    assign _4372 = _4244 == _3535;
    assign _4373 = _4241 & _4372;
    always @(posedge _439) begin
        if (_437)
            _4374 <= _1418;
        else
            if (_4373)
                _4374 <= _4234;
    end
    assign _4366 = _4244 == _3529;
    assign _4367 = _4241 & _4366;
    always @(posedge _439) begin
        if (_437)
            _4368 <= _1418;
        else
            if (_4367)
                _4368 <= _4234;
    end
    assign _4360 = _4244 == _3523;
    assign _4361 = _4241 & _4360;
    always @(posedge _439) begin
        if (_437)
            _4362 <= _1418;
        else
            if (_4361)
                _4362 <= _4234;
    end
    assign _4354 = _4244 == _3517;
    assign _4355 = _4241 & _4354;
    always @(posedge _439) begin
        if (_437)
            _4356 <= _1418;
        else
            if (_4355)
                _4356 <= _4234;
    end
    assign _4348 = _4244 == _3511;
    assign _4349 = _4241 & _4348;
    always @(posedge _439) begin
        if (_437)
            _4350 <= _1418;
        else
            if (_4349)
                _4350 <= _4234;
    end
    assign _4342 = _4244 == _3505;
    assign _4343 = _4241 & _4342;
    always @(posedge _439) begin
        if (_437)
            _4344 <= _1418;
        else
            if (_4343)
                _4344 <= _4234;
    end
    assign _4336 = _4244 == _3499;
    assign _4337 = _4241 & _4336;
    always @(posedge _439) begin
        if (_437)
            _4338 <= _1418;
        else
            if (_4337)
                _4338 <= _4234;
    end
    assign _4330 = _4244 == _3493;
    assign _4331 = _4241 & _4330;
    always @(posedge _439) begin
        if (_437)
            _4332 <= _1418;
        else
            if (_4331)
                _4332 <= _4234;
    end
    assign _4324 = _4244 == _3487;
    assign _4325 = _4241 & _4324;
    always @(posedge _439) begin
        if (_437)
            _4326 <= _1418;
        else
            if (_4325)
                _4326 <= _4234;
    end
    assign _4318 = _4244 == _3481;
    assign _4319 = _4241 & _4318;
    always @(posedge _439) begin
        if (_437)
            _4320 <= _1418;
        else
            if (_4319)
                _4320 <= _4234;
    end
    assign _4312 = _4244 == _3475;
    assign _4313 = _4241 & _4312;
    always @(posedge _439) begin
        if (_437)
            _4314 <= _1418;
        else
            if (_4313)
                _4314 <= _4234;
    end
    assign _4306 = _4244 == _3469;
    assign _4307 = _4241 & _4306;
    always @(posedge _439) begin
        if (_437)
            _4308 <= _1418;
        else
            if (_4307)
                _4308 <= _4234;
    end
    assign _4300 = _4244 == _3463;
    assign _4301 = _4241 & _4300;
    always @(posedge _439) begin
        if (_437)
            _4302 <= _1418;
        else
            if (_4301)
                _4302 <= _4234;
    end
    assign _4294 = _4244 == _3457;
    assign _4295 = _4241 & _4294;
    always @(posedge _439) begin
        if (_437)
            _4296 <= _1418;
        else
            if (_4295)
                _4296 <= _4234;
    end
    assign _4288 = _4244 == _3451;
    assign _4289 = _4241 & _4288;
    always @(posedge _439) begin
        if (_437)
            _4290 <= _1418;
        else
            if (_4289)
                _4290 <= _4234;
    end
    assign _4282 = _4244 == _3445;
    assign _4283 = _4241 & _4282;
    always @(posedge _439) begin
        if (_437)
            _4284 <= _1418;
        else
            if (_4283)
                _4284 <= _4234;
    end
    assign _4276 = _4244 == _3439;
    assign _4277 = _4241 & _4276;
    always @(posedge _439) begin
        if (_437)
            _4278 <= _1418;
        else
            if (_4277)
                _4278 <= _4234;
    end
    assign _4270 = _4244 == _3433;
    assign _4271 = _4241 & _4270;
    always @(posedge _439) begin
        if (_437)
            _4272 <= _1418;
        else
            if (_4271)
                _4272 <= _4234;
    end
    assign _4264 = _4244 == _3427;
    assign _4265 = _4241 & _4264;
    always @(posedge _439) begin
        if (_437)
            _4266 <= _1418;
        else
            if (_4265)
                _4266 <= _4234;
    end
    assign _4258 = _4244 == _3421;
    assign _4259 = _4241 & _4258;
    always @(posedge _439) begin
        if (_437)
            _4260 <= _1418;
        else
            if (_4259)
                _4260 <= _4234;
    end
    assign _4252 = _4244 == _2709;
    assign _4253 = _4241 & _4252;
    always @(posedge _439) begin
        if (_437)
            _4254 <= _1418;
        else
            if (_4253)
                _4254 <= _4234;
    end
    assign _5475 = _4244 + _2709;
    assign _5476 = _4241 ? _5475 : _4244;
    assign _285 = _5476;
    always @(posedge _439) begin
        if (_437)
            _4244 <= _2707;
        else
            _4244 <= _285;
    end
    assign _4246 = _4244 == _2707;
    assign _4247 = _4241 & _4246;
    assign _5483 = _1148 & _1230;
    assign _5484 = _5483 ? g_byte : _5481;
    assign _5482 = _5478 ? g_byte : _5481;
    assign _5485 = _1234 ? _5484 : _5482;
    assign _286 = _5485;
    always @(posedge _439) begin
        if (_437)
            _5481 <= _480;
        else
            _5481 <= _286;
    end
    assign _5601 = _1148 ? _5481 : g_byte;
    assign _5493 = _5492 ? f_eng_d : _5490;
    assign _5491 = _5487 ? f_eng_d : _5490;
    assign _5494 = _2352 ? _5493 : _5491;
    assign _5495 = _298 ? _5490 : _5494;
    assign _287 = _5495;
    always @(posedge _439) begin
        if (_437)
            _5490 <= _480;
        else
            _5490 <= _287;
    end
    assign _4686 = f_rx_sr[0:0];
    assign _4688 = { _4686,
                     _2776 };
    assign _4684 = f_rx_sr[7:7];
    assign _4685 = { _2776,
                     _4684 };
    assign _4689 = f_rx_msb ? _4688 : _4685;
    assign _4679 = f_rx_sr[1:0];
    assign _4681 = { _4679,
                     _1294 };
    assign _4677 = f_rx_sr[7:6];
    assign _4678 = { _1294,
                     _4677 };
    assign _4682 = f_rx_msb ? _4681 : _4678;
    assign _4672 = f_rx_sr[2:0];
    assign _4674 = { _4672,
                     _2707 };
    assign _4670 = f_rx_sr[7:5];
    assign _4671 = { _2707,
                     _4670 };
    assign _4675 = f_rx_msb ? _4674 : _4671;
    assign _4665 = f_rx_sr[3:0];
    assign _4667 = { _4665,
                     _2719 };
    assign _4663 = f_rx_sr[7:4];
    assign _4664 = { _2719,
                     _4663 };
    assign _4668 = f_rx_msb ? _4667 : _4664;
    assign _4658 = f_rx_sr[4:0];
    assign _4660 = { _4658,
                     _713 };
    assign _4656 = f_rx_sr[7:3];
    assign _4657 = { _713,
                     _4656 };
    assign _4661 = f_rx_msb ? _4660 : _4657;
    assign _4651 = f_rx_sr[5:0];
    assign _4653 = { _4651,
                     _3603 };
    assign _4649 = f_rx_sr[7:2];
    assign _4650 = { _3603,
                     _4649 };
    assign _4654 = f_rx_msb ? _4653 : _4650;
    assign _4644 = f_rx_sr[6:0];
    assign _4646 = { _4644,
                     _2459 };
    assign _4642 = f_rx_sr[7:1];
    assign _4643 = { _2459,
                     _4642 };
    assign _4647 = f_rx_msb ? _4646 : _4643;
    assign _5499 = f_a_rx_op == _2781;
    assign _5501 = _5499 ? _2461 : f_rx_msb;
    assign _5497 = f_a_rx_op == _2780;
    assign _5503 = _5497 ? _2459 : _5501;
    assign _5504 = f_act_en ? _5503 : f_rx_msb;
    assign _288 = _5504;
    always @(posedge _439) begin
        if (_437)
            f_rx_msb <= _2459;
        else
            f_rx_msb <= _288;
    end
    assign _4640 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4635 = f_rx_n[2:0];
    assign _4636 = _713 - _4635;
    always @* begin
        case (_4636)
        0:
            _4690 = _4640;
        1:
            _4690 = _4647;
        2:
            _4690 = _4654;
        3:
            _4690 = _4661;
        4:
            _4690 = _4668;
        5:
            _4690 = _4675;
        6:
            _4690 = _4682;
        default:
            _4690 = _4689;
        endcase
    end
    assign _5563 = _5545[3:0];
    assign _5562 = f_rx_sr[3:0];
    assign _5564 = { _5562,
                     _5563 };
    assign _5560 = _5545[1:0];
    assign _5559 = f_rx_sr[5:0];
    assign _5561 = { _5559,
                     _5560 };
    assign _5557 = _5545[0:0];
    assign _5556 = f_rx_sr[6:0];
    assign _5558 = { _5556,
                     _5557 };
    always @* begin
        case (_5524)
        0:
            _5565 = _5558;
        1:
            _5565 = _5561;
        2:
            _5565 = _5564;
        default:
            _5565 = _5545;
        endcase
    end
    assign _5553 = f_rx_sr[7:4];
    assign _5552 = _5545[3:0];
    assign _5554 = { _5552,
                     _5553 };
    assign _5550 = f_rx_sr[7:2];
    assign _5549 = _5545[1:0];
    assign _5551 = { _5549,
                     _5550 };
    assign _5547 = f_rx_sr[7:1];
    always @* begin
        case (_5524)
        0:
            _5544 = _1141;
        1:
            _5544 = _3668;
        2:
            _5544 = _3669;
        default:
            _5544 = _1137;
        endcase
    end
    assign _5537 = _5535[7:4];
    assign _5538 = { _2719,
                     _5537 };
    assign _5533 = _5531[7:2];
    assign _5534 = { _3603,
                     _5533 };
    assign _5529 = f_pins_s[7:1];
    assign _5530 = { _2459,
                     _5529 };
    assign _5527 = _5518[0:0];
    assign _5531 = _5527 ? _5530 : f_pins_s;
    assign _5526 = _5518[1:1];
    assign _5535 = _5526 ? _5534 : _5531;
    assign _5525 = _5518[2:2];
    assign _5539 = _5525 ? _5538 : _5535;
    assign _5545 = _5539 & _5544;
    assign _5546 = _5545[0:0];
    assign _5548 = { _5546,
                     _5547 };
    always @* begin
        case (_5524)
        0:
            _5555 = _5548;
        1:
            _5555 = _5551;
        2:
            _5555 = _5554;
        default:
            _5555 = _5545;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5566 = f_rx_sr;
        1:
            _5566 = _5555;
        2:
            _5566 = _5565;
        default:
            _5566 = f_rx_sr;
        endcase
    end
    assign _5567 = f_act_en ? _5566 : f_rx_sr;
    assign _289 = _5567;
    always @(posedge _439) begin
        if (_437)
            f_rx_sr <= _480;
        else
            f_rx_sr <= _289;
    end
    assign _4691 = f_partial ? _4690 : f_rx_sr;
    always @(posedge _439) begin
        if (_437)
            f_eng_d <= _480;
        else
            f_eng_d <= _4691;
    end
    assign _5492 = f_eng_wait & f_eng_push;
    assign _5596 = _5492 ? f_eng_wait : _2459;
    assign _5486 = ~ f_eng_wait;
    assign _5487 = _5486 & f_eng_push;
    assign _5594 = _5487 ? _2461 : f_eng_wait;
    assign _5583 = _5581[3:0];
    assign _5522 = _291[4:3];
    assign _291 = host_rx_group;
    assign _5519 = _291[2:0];
    assign _5518 = _5513[2:0];
    assign _5520 = _5518 == _5519;
    assign _5523 = _5520 ? _5522 : _3603;
    assign _5512 = _293[39:35];
    assign _5511 = _293[34:30];
    assign _5510 = _293[29:25];
    assign _5509 = _293[24:20];
    assign _5508 = _293[19:15];
    assign _5507 = _293[14:10];
    assign _5506 = _293[9:5];
    assign _293 = host_rx_map;
    assign _5505 = _293[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5513 = _5505;
        1:
            _5513 = _5506;
        2:
            _5513 = _5507;
        3:
            _5513 = _5508;
        4:
            _5513 = _5509;
        5:
            _5513 = _5510;
        6:
            _5513 = _5511;
        default:
            _5513 = _5512;
        endcase
    end
    assign _5514 = _5513[4:3];
    assign _5516 = _5514 == _3603;
    assign _5517 = ~ _5516;
    assign _5524 = _5517 ? _5514 : _5523;
    always @* begin
        case (_5524)
        0:
            _5580 = _2709;
        1:
            _5580 = _3421;
        2:
            _5580 = _3433;
        default:
            _5580 = _3457;
        endcase
    end
    assign _5575 = { gnd,
                     f_rx_n };
    assign _5581 = _5575 + _5580;
    assign _5582 = _3457 < _5581;
    assign _5585 = _5582 ? _2369 : _5583;
    assign _5571 = f_a_rx_op == _2696;
    assign _5573 = _5571 ? _2719 : f_rx_n;
    assign _5569 = f_a_rx_op == _2781;
    assign _5586 = _5569 ? _5585 : _5573;
    assign _5568 = f_a_rx_op == _2780;
    assign _5587 = _5568 ? _5585 : _5586;
    assign _5588 = f_act_en ? _5587 : f_rx_n;
    assign _294 = _5588;
    always @(posedge _439) begin
        if (_437)
            f_rx_n <= _2719;
        else
            f_rx_n <= _294;
    end
    assign _2339 = f_rx_n == _2719;
    assign _2340 = ~ _2339;
    assign _2330 = _1789[102:100];
    assign _2329 = _1783[102:100];
    assign _2328 = _1777[102:100];
    assign _2327 = _1326[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2327;
        1:
            f_w_rx_pin = _2328;
        2:
            f_w_rx_pin = _2329;
        default:
            f_w_rx_pin = _2330;
        endcase
    end
    assign _2332 = f_w_rx_pin[0:0];
    assign _2326 = ~ f_entry_now;
    assign f_partial = _2326 & _2332;
    assign _2334 = ~ f_partial;
    assign _2341 = _2334 | _2340;
    assign _2319 = _1789[97:96];
    assign _2318 = _1783[97:96];
    assign _2317 = _1777[97:96];
    assign _2316 = _1326[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2316;
        1:
            f_w_rx_op = _2317;
        2:
            f_w_rx_op = _2318;
        default:
            f_w_rx_op = _2319;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3603 : f_w_rx_op;
    assign _2324 = f_a_rx_op == _2696;
    assign _2325 = f_act_en & _2324;
    assign _2342 = _2325 & _2341;
    always @(posedge _439) begin
        if (_437)
            f_eng_push <= _2459;
        else
            f_eng_push <= _2342;
    end
    assign _2351 = f_eng_wait | f_eng_push;
    assign _2348 = _1148 | _1230;
    assign _2349 = ~ _2348;
    assign _2347 = ~ _1114;
    assign _2350 = _2347 & _2349;
    assign _2352 = _2350 & _2351;
    assign _5597 = _2352 ? _5596 : _5594;
    assign _296 = host_rx_commit;
    always @(posedge _439) begin
        if (_437)
            _5591 <= _2459;
        else
            _5591 <= f_viol_now;
    end
    assign _297 = _5591;
    assign _5592 = _297 & _296;
    assign _298 = _5592;
    assign _5599 = _298 ? _2459 : _5597;
    assign _299 = _5599;
    always @(posedge _439) begin
        if (_437)
            f_eng_wait <= _2459;
        else
            f_eng_wait <= _299;
    end
    assign _5600 = f_eng_wait ? _5490 : f_eng_d;
    assign _5602 = _1234 ? _5601 : _5600;
    assign _5603 = _1114 ? g_byte_0 : _5602;
    assign _300 = _5603;
    assign _301 = _300;
    assign _4233 = { gnd,
                     _301 };
    assign _303 = host_tx_data;
    assign _305 = host_tx_mark;
    assign _4232 = { _305,
                     _303 };
    assign _4234 = _361 ? _4233 : _4232;
    always @(posedge _439) begin
        if (_437)
            _4248 <= _1418;
        else
            if (_4247)
                _4248 <= _4234;
    end
    assign _5609 = _4231 + _2709;
    assign _5606 = ~ f_tx_empty;
    assign _2452 = ~ _356;
    assign _2453 = _342 & _2452;
    assign _2454 = ~ _2453;
    assign _2455 = _2451 & _2454;
    assign _2436 = ~ _413;
    assign _2437 = _415 & _2436;
    assign _2438 = ~ _2437;
    assign _2439 = _2435 & _2438;
    assign _2456 = _2439 | _2455;
    assign _2421 = f_a_tx_op == _2781;
    assign _2415 = f_shadow0[28:27];
    assign _2414 = _1415[28:27];
    assign _2416 = _1297 ? _2415 : _2414;
    assign _2412 = _1789[95:94];
    assign _2411 = _1783[95:94];
    assign _2410 = _1777[95:94];
    assign _2409 = _1326[95:94];
    always @* begin
        case (f_winner)
        0:
            _2413 = _2409;
        1:
            _2413 = _2410;
        2:
            _2413 = _2411;
        default:
            _2413 = _2412;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2416 : _2413;
    assign _2419 = f_a_tx_op == _2780;
    assign _2422 = _2419 | _2421;
    assign _5604 = f_act_en & _2422;
    assign _5605 = _5604 | _2456;
    assign _306 = _5605;
    assign _5607 = _306 & _5606;
    assign _5610 = _5607 ? _5609 : _4231;
    assign _307 = _5610;
    always @(posedge _439) begin
        if (_437)
            _4231 <= _2707;
        else
            _4231 <= _307;
    end
    always @* begin
        case (_4231)
        0:
            _4435 = _4248;
        1:
            _4435 = _4254;
        2:
            _4435 = _4260;
        3:
            _4435 = _4266;
        4:
            _4435 = _4272;
        5:
            _4435 = _4278;
        6:
            _4435 = _4284;
        7:
            _4435 = _4290;
        8:
            _4435 = _4296;
        9:
            _4435 = _4302;
        10:
            _4435 = _4308;
        11:
            _4435 = _4314;
        12:
            _4435 = _4320;
        13:
            _4435 = _4326;
        14:
            _4435 = _4332;
        15:
            _4435 = _4338;
        16:
            _4435 = _4344;
        17:
            _4435 = _4350;
        18:
            _4435 = _4356;
        19:
            _4435 = _4362;
        20:
            _4435 = _4368;
        21:
            _4435 = _4374;
        22:
            _4435 = _4380;
        23:
            _4435 = _4386;
        24:
            _4435 = _4392;
        25:
            _4435 = _4398;
        26:
            _4435 = _4404;
        27:
            _4435 = _4410;
        28:
            _4435 = _4416;
        29:
            _4435 = _4422;
        30:
            _4435 = _4428;
        default:
            _4435 = _4434;
        endcase
    end
    assign _4436 = _4435[7:0];
    assign _4227 = ~ _356;
    assign _4228 = _342 & _4227;
    assign _4437 = _4228 ? _284 : _4436;
    assign _308 = _5224;
    assign _2448 = ~ _308;
    assign _2446 = ~ _356;
    assign _2447 = _342 & _2446;
    assign _2449 = _2447 ? _2448 : f_tx_empty;
    assign _4439 = _2449 ? _1137 : _4437;
    assign _5617 = g_byte[7:1];
    assign _5618 = { _995,
                     _5617 };
    assign _5615 = g_byte[6:0];
    assign _5616 = { _5615,
                     _995 };
    assign _5619 = _311 ? _5618 : _5616;
    assign _5620 = _1173 ? _5619 : _5614;
    assign _5621 = _1164 ? _5620 : _5614;
    assign _5622 = _1149 ? _5621 : _5614;
    assign _5623 = _1004 ? _5614 : _5622;
    assign _5611 = g_data_left ? _4440 : g_byte;
    assign _5612 = _977 ? g_byte : _5611;
    assign _5613 = _1209 ? _5612 : g_byte;
    assign _5614 = _1201 ? _5613 : g_byte;
    assign _5624 = _947 ? _5623 : _5614;
    assign _309 = _5624;
    always @(posedge _439) begin
        if (_437)
            g_byte <= _480;
        else
            g_byte <= _309;
    end
    assign _4440 = _2444 ? _4439 : g_byte;
    assign _4441 = _4440[0:0];
    assign _4449 = { _4441,
                     _4442,
                     _4443,
                     _4444,
                     _4445,
                     _4446,
                     _4447,
                     _4448 };
    assign _311 = host_lane1_lsb_first;
    assign _4450 = _311 ? _4440 : _4449;
    assign _4451 = _4450[0:0];
    assign _5632 = g_bitpos + _754;
    assign _5633 = _1173 ? _5632 : _5630;
    assign _5634 = _1164 ? _5633 : _5630;
    assign _5635 = _1149 ? _5634 : _5630;
    assign _5636 = _1004 ? _5630 : _5635;
    assign _5626 = g_bitpos + _754;
    assign _5627 = g_data_left ? _5626 : g_bitpos;
    assign _5628 = _977 ? g_bitpos : _5627;
    assign _5629 = _1209 ? _5628 : g_bitpos;
    assign _5630 = _1201 ? _5629 : g_bitpos;
    assign _5637 = _947 ? _5636 : _5630;
    assign _5639 = _765 ? _713 : _5637;
    assign _312 = _5639;
    always @(posedge _439) begin
        if (_437)
            g_bitpos <= _713;
        else
            g_bitpos <= _312;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4459 = _4451;
        1:
            _4459 = _4452;
        2:
            _4459 = _4453;
        3:
            _4459 = _4454;
        4:
            _4459 = _4455;
        5:
            _4459 = _4456;
        6:
            _4459 = _4457;
        default:
            _4459 = _4458;
        endcase
    end
    assign _314 = host_lane1_crc_inv;
    assign _316 = host_lane1_init;
    assign _5692 = g_crc[30:0];
    assign _5694 = { _5692,
                     _2459 };
    assign _5685 = g_crc[31:31];
    assign _5686 = _995 ^ _5685;
    assign _5688 = _5686 ? _325 : _2824;
    assign _5682 = g_crc[30:0];
    assign _5684 = { _5682,
                     _2459 };
    assign _5689 = _5684 ^ _5688;
    assign _318 = host_lane1_len_pos;
    assign _5678 = g_cnt[5:0];
    assign _5679 = _5678 < _318;
    assign _5680 = ~ _5679;
    assign _5673 = g_cnt[15:6];
    assign _5675 = _5673 == _2748;
    assign _5676 = ~ _5675;
    assign _320 = host_lane1_crc_resid;
    assign _5672 = ~ _320;
    assign _5677 = _5672 | _5676;
    assign _5681 = _5677 | _5680;
    assign _5690 = _5681 ? _5689 : _5671;
    assign _5691 = _1164 ? _5690 : _5671;
    assign _322 = host_lane1_crc_width;
    assign _5649 = g_left - _6122;
    assign _5650 = _4935 ? _5649 : _5647;
    assign _5651 = _1149 ? _5650 : _5647;
    assign _5652 = _1004 ? _5647 : _5651;
    assign _5643 = g_left - _6122;
    assign _5644 = g_data_left ? g_left : _5643;
    assign _5645 = _977 ? g_left : _5644;
    assign _5646 = _1209 ? _5645 : g_left;
    assign _5647 = _1201 ? _5646 : g_left;
    assign _5653 = _947 ? _5652 : _5647;
    assign _5654 = _5641 ? _322 : _5653;
    assign _5656 = _765 ? _1294 : _5654;
    assign _323 = _5656;
    always @(posedge _439) begin
        if (_437)
            g_left <= _1294;
        else
            g_left <= _323;
    end
    assign _1207 = g_left == _1294;
    assign _1208 = ~ _1207;
    assign _4933 = ~ g_data_left;
    assign _4932 = _947 & _1149;
    assign _4934 = _4932 & _4933;
    assign _4935 = _4934 & _1208;
    assign _5695 = _4935 ? _5694 : _5691;
    assign _1149 = ~ _977;
    assign _5696 = _1149 ? _5695 : _5671;
    assign _5697 = _1004 ? _5671 : _5696;
    assign _325 = host_lane1_poly;
    assign _5663 = g_crc[31:31];
    assign _5664 = _4461 ^ _5663;
    assign _5666 = _5664 ? _325 : _2824;
    assign _5660 = g_crc[30:0];
    assign _5662 = { _5660,
                     _2459 };
    assign _5667 = _5662 ^ _5666;
    assign _5657 = g_crc[30:0];
    assign _5659 = { _5657,
                     _2459 };
    assign _5668 = g_data_left ? _5667 : _5659;
    assign _5669 = _977 ? g_crc : _5668;
    assign _5670 = _1209 ? _5669 : g_crc;
    assign _5671 = _1201 ? _5670 : g_crc;
    assign _5698 = _947 ? _5697 : _5671;
    assign _5699 = _765 ? _316 : _5698;
    assign _5701 = _763 ? _2824 : _5699;
    assign _326 = _5701;
    always @(posedge _439) begin
        if (_437)
            g_crc <= _2824;
        else
            g_crc <= _326;
    end
    assign _4222 = g_crc[31:31];
    assign _4223 = _4222 ^ _314;
    assign _4460 = g_data_left ? _4459 : _4223;
    assign _4461 = _977 ? _1001 : _4460;
    assign _5702 = _1209 ? _4461 : g_last;
    assign _5703 = _1201 ? _5702 : g_last;
    assign _5705 = _947 ? _5704 : _5703;
    assign _5707 = _765 ? _2461 : _5705;
    assign _327 = _5707;
    always @(posedge _439) begin
        if (_437)
            g_last <= vdd;
        else
            g_last <= _327;
    end
    assign _1000 = ~ g_last;
    assign _997 = _334 == _2780;
    assign _1001 = _997 ? _1000 : gnd;
    assign _5709 = _350 == _2780;
    assign _5710 = _5709 ? _783 : g_prev;
    assign _5711 = _947 ? _5710 : g_prev;
    assign _5713 = _765 ? _2461 : _5711;
    assign _328 = _5713;
    always @(posedge _439) begin
        if (_437)
            g_prev <= vdd;
        else
            g_prev <= _328;
    end
    assign _994 = _783 == g_prev;
    assign _5714 = _876 ? _783 : _990;
    assign _5715 = _947 ? _990 : _5714;
    assign _329 = _5715;
    always @(posedge _439) begin
        if (_437)
            _990 <= _2459;
        else
            _990 <= _329;
    end
    assign _986 = ~ _876;
    assign _5717 = _876 ? _2461 : _984;
    assign _5719 = _947 ? _2459 : _5717;
    assign _5721 = _765 ? _2459 : _5719;
    assign _330 = _5721;
    always @(posedge _439) begin
        if (_437)
            _984 <= _2459;
        else
            _984 <= _330;
    end
    assign _980 = ~ _352;
    assign _981 = _794 & _980;
    assign _985 = _981 & _984;
    assign _987 = _985 & _986;
    assign _991 = _987 ? _990 : _783;
    assign _979 = _350 == _2780;
    assign _995 = _979 ? _994 : _991;
    assign _1002 = _995 == _1001;
    assign _1003 = ~ _1002;
    assign _1004 = _977 & _1003;
    assign _5732 = _1004 ? _5727 : _5731;
    assign _5723 = g_cnt + _6275;
    assign _5724 = g_data_left ? _5723 : g_cnt;
    assign _5725 = _977 ? g_cnt : _5724;
    assign _5726 = _1209 ? _5725 : g_cnt;
    assign _5727 = _1201 ? _5726 : g_cnt;
    assign _5733 = _947 ? _5732 : _5727;
    assign _5735 = _765 ? _2290 : _5733;
    assign _331 = _5735;
    always @(posedge _439) begin
        if (_437)
            g_cnt <= _2290;
        else
            g_cnt <= _331;
    end
    assign g_data_left = g_cnt < _1162;
    assign _1202 = _977 | g_data_left;
    assign _1209 = _1202 | _1208;
    assign _5752 = _1209 ? _5751 : g_run;
    assign _5753 = _1201 ? _5752 : g_run;
    assign _5771 = _947 ? _5770 : _5753;
    assign _5773 = _765 ? _713 : _5771;
    assign _332 = _5773;
    always @(posedge _439) begin
        if (_437)
            g_run <= _713;
        else
            g_run <= _332;
    end
    assign _976 = g_run == _178;
    assign _334 = host_lane1_stuff;
    assign _971 = _334 == _3603;
    assign _972 = ~ _971;
    assign _977 = _972 & _976;
    assign _2440 = ~ _977;
    assign _2441 = _2440 & g_data_left;
    assign _2444 = _2441 & _2443;
    assign _943 = ~ _937;
    assign _944 = _940 & _943;
    always @(posedge _439) begin
        if (_437)
            _940 <= _2459;
        else
            _940 <= _937;
    end
    assign _941 = ~ _940;
    assign _933 = _516[7:7];
    assign _932 = _516[6:6];
    assign _931 = _516[5:5];
    assign _930 = _516[4:4];
    assign _929 = _516[3:3];
    assign _928 = _516[2:2];
    assign _927 = _516[1:1];
    assign _926 = _516[0:0];
    assign _336 = host_lane1_clk_pin;
    always @* begin
        case (_336)
        0:
            _934 = _926;
        1:
            _934 = _927;
        2:
            _934 = _928;
        3:
            _934 = _929;
        4:
            _934 = _930;
        5:
            _934 = _931;
        6:
            _934 = _932;
        default:
            _934 = _933;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _937 <= _2459;
        else
            _937 <= _934;
    end
    assign _942 = _937 & _941;
    assign _338 = host_lane1_clk_edge;
    assign _945 = _338 ? _944 : _942;
    assign _1197 = g_ph == _2290;
    assign _901 = _876 & _900;
    assign _902 = _901 & g_hoff;
    assign _1194 = ~ _902;
    assign _1193 = ~ _896;
    assign _1195 = _1193 & _1194;
    assign _1198 = _1195 & _1197;
    assign _1199 = _797 ? vdd : _1198;
    assign _1200 = _352 ? _945 : _1199;
    assign _1191 = ~ _356;
    assign _1190 = _770 | _1189;
    assign _1192 = _1190 & _1191;
    assign _1201 = _1192 & _1200;
    assign _2445 = _1201 & _2444;
    assign _2451 = _2445 & _2450;
    assign _5774 = ~ _356;
    assign _5775 = _342 & _5774;
    assign _5776 = _5775 & _2451;
    assign _5780 = _5776 ? _2459 : _5778;
    assign _5417 = _410 == _2523;
    assign _5782 = _5417 ? _2459 : _5780;
    assign _5430 = _410 == _716;
    assign _5428 = _410 == _2522;
    assign _5431 = _5428 | _5430;
    assign _5432 = _5431 | _447;
    assign _5784 = _5432 ? _2459 : _5782;
    assign _339 = _5784;
    always @(posedge _439) begin
        if (_437)
            _5224 <= _2459;
        else
            _5224 <= _339;
    end
    assign _5786 = _5224 | _5785;
    assign _340 = _5786;
    assign _1186 = ~ _356;
    assign _342 = host_pkt1_en;
    assign _1187 = _342 & _1186;
    assign _1188 = _792 & _1187;
    assign _1189 = _1188 & _340;
    assign _4489 = _792 & _790;
    assign _4488 = _770 | _800;
    assign _4490 = _4488 | _4489;
    assign _4491 = _4490 | _1189;
    assign _4493 = _4491 & _4492;
    assign _5797 = _4493 ? _5796 : g_ph;
    assign _5799 = _765 ? _2290 : _5797;
    assign _343 = _5799;
    always @(posedge _439) begin
        if (_437)
            g_ph <= _2290;
        else
            g_ph <= _343;
    end
    assign _897 = g_ph < _882;
    assign _827 = _567[7:7];
    assign _826 = _567[6:6];
    assign _825 = _567[5:5];
    assign _824 = _567[4:4];
    assign _823 = _567[3:3];
    assign _822 = _567[2:2];
    assign _821 = _567[1:1];
    assign _820 = _567[0:0];
    always @* begin
        case (_348)
        0:
            _828 = _820;
        1:
            _828 = _821;
        2:
            _828 = _822;
        3:
            _828 = _823;
        4:
            _828 = _824;
        5:
            _828 = _825;
        6:
            _828 = _826;
        default:
            _828 = _827;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _831 <= _2459;
        else
            _831 <= _828;
    end
    assign _832 = _831 == _783;
    assign _851 = ~ g_hoff;
    assign _852 = _851 & _832;
    assign _900 = _852 ? _899 : _897;
    assign _891 = _856[17:0];
    assign _889 = _856[18:18];
    assign _890 = ~ _889;
    assign _892 = { _890,
                    _891 };
    assign _887 = _884[17:0];
    assign _878 = _346[15:1];
    assign _879 = { _2459,
                    _878 };
    always @(posedge _439) begin
        if (_437)
            _882 <= _2290;
        else
            _882 <= _879;
    end
    assign _884 = { gnd,
                    _882,
                    _2780 };
    assign _885 = _884[18:18];
    assign _886 = ~ _885;
    assign _888 = { _886,
                    _887 };
    assign _893 = _888 < _892;
    assign _5800 = _893 | _900;
    assign _5801 = _876 & _5800;
    assign _5806 = _5801 ? _5805 : _5804;
    assign _5808 = _765 ? _2459 : _5806;
    assign _344 = _5808;
    always @(posedge _439) begin
        if (_437)
            g_hoff <= _2459;
        else
            g_hoff <= _344;
    end
    assign _834 = g_hoff & _833;
    assign _850 = _834 ? _849 : _848;
    assign _856 = { _850,
                    _855,
                    vdd };
    assign _857 = _856[18:18];
    assign _858 = ~ _857;
    assign _860 = { _858,
                    _859 };
    assign _815 = _812[17:0];
    assign _808 = { _713,
                    _346 };
    assign _346 = host_lane1_div_int;
    assign _804 = _346[15:1];
    assign _806 = { _3603,
                    _804,
                    _3603 };
    assign _809 = _806 - _808;
    always @(posedge _439) begin
        if (_437)
            _812 <= _617;
        else
            _812 <= _809;
    end
    assign _813 = _812[18:18];
    assign _814 = ~ _813;
    assign _816 = { _814,
                    _815 };
    assign _861 = _816 < _860;
    assign _875 = _861 & _874;
    assign _800 = g_mode == _2696;
    assign _801 = _770 | _800;
    assign _798 = _790 & _794;
    assign _802 = _798 & _801;
    assign _876 = _802 & _875;
    assign _894 = _876 & _893;
    assign _896 = _894 & _895;
    assign _922 = _896 ? _921 : _920;
    assign _794 = _350 == _2781;
    assign _795 = ~ _794;
    assign _792 = g_mode == _2780;
    assign _796 = _792 | _795;
    assign _789 = ~ _352;
    always @(posedge _439) begin
        if (_437)
            _786 <= _2459;
        else
            _786 <= _783;
    end
    assign _779 = _516[7:7];
    assign _778 = _516[6:6];
    assign _777 = _516[5:5];
    assign _776 = _516[4:4];
    assign _775 = _516[3:3];
    assign _774 = _516[2:2];
    assign _773 = _516[1:1];
    assign _772 = _516[0:0];
    assign _348 = host_lane1_data_pin;
    always @* begin
        case (_348)
        0:
            _780 = _772;
        1:
            _780 = _773;
        2:
            _780 = _774;
        3:
            _780 = _775;
        4:
            _780 = _776;
        5:
            _780 = _777;
        6:
            _780 = _778;
        default:
            _780 = _779;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _783 <= _2459;
        else
            _783 <= _780;
    end
    assign _787 = _783 ^ _786;
    assign _788 = _356 & _787;
    assign _790 = _788 & _789;
    assign _797 = _790 & _796;
    assign _925 = _797 ? _924 : _922;
    assign _946 = _352 ? _945 : _925;
    assign _350 = host_lane1_code;
    assign _954 = _350 == _2781;
    assign _955 = ~ _954;
    assign _352 = host_lane1_clk_pin_en;
    assign _951 = ~ _352;
    assign _354 = host_lane1_readback;
    assign _356 = host_lane1_dir;
    assign _948 = ~ _356;
    assign _949 = _770 & _948;
    assign _950 = _949 & _354;
    assign _952 = _950 & _951;
    assign _956 = _952 & _955;
    assign _957 = _956 & _946;
    assign _962 = _957 & _961;
    assign _5818 = _962 ? _3603 : _5816;
    assign _5870 = _947 ? _5869 : _5818;
    assign _1184 = _410 == _2522;
    assign _5872 = _1184 ? _3603 : _5870;
    assign _5641 = _410 == _2521;
    assign _5879 = _5641 ? _5878 : _5872;
    assign _765 = _410 == _2523;
    assign _5886 = _765 ? _5885 : _5879;
    assign _762 = _410 == _716;
    assign _763 = _762 | _447;
    assign _5888 = _763 ? _3603 : _5886;
    assign _357 = _5888;
    always @(posedge _439) begin
        if (_437)
            g_mode <= _3603;
        else
            g_mode <= _357;
    end
    assign _770 = g_mode == _2781;
    assign _771 = _770 & _356;
    assign _947 = _771 & _946;
    assign _1150 = _947 & _1149;
    assign _1164 = _1150 & g_data_left;
    assign _1173 = _1164 & _1172;
    assign g_rx_push = _1173 & _1178;
    always @(posedge _439) begin
        if (_437)
            g_push_r <= _2459;
        else
            g_push_r <= g_rx_push;
    end
    assign _1227 = g_push_r | _1226;
    assign _1230 = _1227 & _1229;
    assign _5477 = ~ _1148;
    assign _5478 = _5477 & _1230;
    assign _5890 = _5478 ? _2461 : _1148;
    assign _5893 = _1234 ? _5892 : _5890;
    assign _358 = _5893;
    always @(posedge _439) begin
        if (_437)
            _1148 <= _2459;
        else
            _1148 <= _358;
    end
    assign _1233 = _1148 | _1230;
    assign _1232 = ~ _1114;
    assign _1234 = _1232 & _1233;
    assign _1112 = _415 & _413;
    assign _1113 = ~ _1112;
    assign _1106 = ~ g_rx_push_0;
    assign _1100 = g_bitpos_0 + _754;
    assign _1095 = ~ _726;
    assign g_tx_bit_0 = _1085 & _1093;
    assign _1096 = g_tx_bit_0 & _1095;
    assign _1097 = _1096 & g_data_left_0;
    assign _1098 = _1057 | _1097;
    assign _1101 = _1098 ? _1100 : g_bitpos_0;
    assign _1103 = _1101 == _713;
    assign _1104 = ~ _1103;
    assign _1069 = _1068 & _413;
    assign _1105 = _1069 & _1104;
    assign _1107 = _1105 & _1106;
    always @(posedge _439) begin
        if (_437)
            _1110 <= _2459;
        else
            _1110 <= _1107;
    end
    assign _1062 = g_bitpos_0 == _2521;
    assign g_rx_push_0 = _1057 & _1062;
    always @(posedge _439) begin
        if (_437)
            g_push_r_0 <= _2459;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1111 = g_push_r_0 | _1110;
    assign _1114 = _1111 & _1113;
    assign _5153 = _1114 | _1234;
    assign _360 = host_rx_to_tx;
    assign _5154 = _360 & _5153;
    assign _361 = _5154;
    assign _4239 = _361 | _4238;
    assign _4241 = _4239 & _4240;
    assign _5894 = _4241 ^ _5607;
    assign _5900 = _5894 ? _5899 : _362;
    always @(posedge _439) begin
        if (_437)
            _5903 <= _1294;
        else
            _5903 <= _5900;
    end
    assign _362 = _5903;
    assign f_tx_empty = _362 == _1294;
    assign _2430 = ~ _413;
    assign _2431 = _415 & _2430;
    assign _2433 = _2431 ? _2432 : f_tx_empty;
    assign _4983 = _2433 ? _1137 : _4981;
    assign _5910 = g_byte_0[7:1];
    assign _5911 = { _744,
                     _5910 };
    assign _5908 = g_byte_0[6:0];
    assign _5909 = { _5908,
                     _744 };
    assign _5912 = _365 ? _5911 : _5909;
    assign _5913 = _1057 ? _5912 : _5907;
    assign _5914 = _1048 ? _5913 : _5907;
    assign _5915 = _1033 ? _5914 : _5907;
    assign _5916 = _753 ? _5907 : _5915;
    assign _5904 = g_data_left_0 ? _4984 : g_byte_0;
    assign _5905 = _726 ? g_byte_0 : _5904;
    assign _5906 = _1093 ? _5905 : g_byte_0;
    assign _5907 = _1085 ? _5906 : g_byte_0;
    assign _5917 = _696 ? _5916 : _5907;
    assign _363 = _5917;
    always @(posedge _439) begin
        if (_437)
            g_byte_0 <= _480;
        else
            g_byte_0 <= _363;
    end
    assign _4984 = _2428 ? _4983 : g_byte_0;
    assign _4985 = _4984[0:0];
    assign _4993 = { _4985,
                     _4986,
                     _4987,
                     _4988,
                     _4989,
                     _4990,
                     _4991,
                     _4992 };
    assign _365 = host_lane0_lsb_first;
    assign _4994 = _365 ? _4984 : _4993;
    assign _4995 = _4994[0:0];
    assign _5925 = g_bitpos_0 + _754;
    assign _367 = host_lane0_skip;
    assign _1053 = g_cnt_0[5:0];
    assign _1054 = _1053 < _367;
    assign _1055 = ~ _1054;
    assign _1049 = g_cnt_0[15:6];
    assign _1051 = _1049 == _2748;
    assign _1052 = ~ _1051;
    assign _1056 = _1052 | _1055;
    assign _1057 = _1048 & _1056;
    assign _5926 = _1057 ? _5925 : _5923;
    assign _5927 = _1048 ? _5926 : _5923;
    assign _5928 = _1033 ? _5927 : _5923;
    assign _5929 = _753 ? _5923 : _5928;
    assign _5919 = g_bitpos_0 + _754;
    assign _5920 = g_data_left_0 ? _5919 : g_bitpos_0;
    assign _5921 = _726 ? g_bitpos_0 : _5920;
    assign _5922 = _1093 ? _5921 : g_bitpos_0;
    assign _5923 = _1085 ? _5922 : g_bitpos_0;
    assign _5930 = _696 ? _5929 : _5923;
    assign _5932 = _507 ? _713 : _5930;
    assign _368 = _5932;
    always @(posedge _439) begin
        if (_437)
            g_bitpos_0 <= _713;
        else
            g_bitpos_0 <= _368;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5003 = _4995;
        1:
            _5003 = _4996;
        2:
            _5003 = _4997;
        3:
            _5003 = _4998;
        4:
            _5003 = _4999;
        5:
            _5003 = _5000;
        6:
            _5003 = _5001;
        default:
            _5003 = _5002;
        endcase
    end
    assign _370 = host_lane0_crc_inv;
    assign _372 = host_lane0_init;
    assign _5985 = g_crc_0[30:0];
    assign _5987 = { _5985,
                     _2459 };
    assign _5978 = g_crc_0[31:31];
    assign _5979 = _744 ^ _5978;
    assign _5981 = _5979 ? _381 : _2824;
    assign _5975 = g_crc_0[30:0];
    assign _5977 = { _5975,
                     _2459 };
    assign _5982 = _5977 ^ _5981;
    assign _374 = host_lane0_len_pos;
    assign _5971 = g_cnt_0[5:0];
    assign _5972 = _5971 < _374;
    assign _5973 = ~ _5972;
    assign _5966 = g_cnt_0[15:6];
    assign _5968 = _5966 == _2748;
    assign _5969 = ~ _5968;
    assign _376 = host_lane0_crc_resid;
    assign _5965 = ~ _376;
    assign _5970 = _5965 | _5969;
    assign _5974 = _5970 | _5973;
    assign _5983 = _5974 ? _5982 : _5964;
    assign _1034 = _696 & _1033;
    assign _1048 = _1034 & g_data_left_0;
    assign _5984 = _1048 ? _5983 : _5964;
    assign _378 = host_lane0_crc_width;
    assign _5942 = g_left_0 - _6122;
    assign _5943 = _5069 ? _5942 : _5940;
    assign _5944 = _1033 ? _5943 : _5940;
    assign _5945 = _753 ? _5940 : _5944;
    assign _5936 = g_left_0 - _6122;
    assign _5937 = g_data_left_0 ? g_left_0 : _5936;
    assign _5938 = _726 ? g_left_0 : _5937;
    assign _5939 = _1093 ? _5938 : g_left_0;
    assign _5940 = _1085 ? _5939 : g_left_0;
    assign _5946 = _696 ? _5945 : _5940;
    assign _5947 = _5934 ? _378 : _5946;
    assign _5949 = _507 ? _1294 : _5947;
    assign _379 = _5949;
    always @(posedge _439) begin
        if (_437)
            g_left_0 <= _1294;
        else
            g_left_0 <= _379;
    end
    assign _1091 = g_left_0 == _1294;
    assign _1092 = ~ _1091;
    assign _5067 = ~ g_data_left_0;
    assign _5066 = _696 & _1033;
    assign _5068 = _5066 & _5067;
    assign _5069 = _5068 & _1092;
    assign _5988 = _5069 ? _5987 : _5984;
    assign _1033 = ~ _726;
    assign _5989 = _1033 ? _5988 : _5964;
    assign _5990 = _753 ? _5964 : _5989;
    assign _381 = host_lane0_poly;
    assign _5956 = g_crc_0[31:31];
    assign _5957 = _5005 ^ _5956;
    assign _5959 = _5957 ? _381 : _2824;
    assign _5953 = g_crc_0[30:0];
    assign _5955 = { _5953,
                     _2459 };
    assign _5960 = _5955 ^ _5959;
    assign _5950 = g_crc_0[30:0];
    assign _5952 = { _5950,
                     _2459 };
    assign _5961 = g_data_left_0 ? _5960 : _5952;
    assign _5962 = _726 ? g_crc_0 : _5961;
    assign _5963 = _1093 ? _5962 : g_crc_0;
    assign _5964 = _1085 ? _5963 : g_crc_0;
    assign _5991 = _696 ? _5990 : _5964;
    assign _5992 = _507 ? _372 : _5991;
    assign _5994 = _505 ? _2824 : _5992;
    assign _382 = _5994;
    always @(posedge _439) begin
        if (_437)
            g_crc_0 <= _2824;
        else
            g_crc_0 <= _382;
    end
    assign _4977 = g_crc_0[31:31];
    assign _4978 = _4977 ^ _370;
    assign _5004 = g_data_left_0 ? _5003 : _4978;
    assign _5005 = _726 ? _750 : _5004;
    assign _5995 = _1093 ? _5005 : g_last_0;
    assign _5996 = _1085 ? _5995 : g_last_0;
    assign _5998 = _696 ? _5997 : _5996;
    assign _6000 = _507 ? _2461 : _5998;
    assign _383 = _6000;
    always @(posedge _439) begin
        if (_437)
            g_last_0 <= vdd;
        else
            g_last_0 <= _383;
    end
    assign _749 = ~ g_last_0;
    assign _746 = _390 == _2780;
    assign _750 = _746 ? _749 : gnd;
    assign _6002 = _404 == _2780;
    assign _6003 = _6002 ? _528 : g_prev_0;
    assign _6004 = _696 ? _6003 : g_prev_0;
    assign _6006 = _507 ? _2461 : _6004;
    assign _384 = _6006;
    always @(posedge _439) begin
        if (_437)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _384;
    end
    assign _743 = _528 == g_prev_0;
    assign _6007 = _625 ? _528 : _739;
    assign _6008 = _696 ? _739 : _6007;
    assign _385 = _6008;
    always @(posedge _439) begin
        if (_437)
            _739 <= _2459;
        else
            _739 <= _385;
    end
    assign _735 = ~ _625;
    assign _6010 = _625 ? _2461 : _733;
    assign _6012 = _696 ? _2459 : _6010;
    assign _6014 = _507 ? _2459 : _6012;
    assign _386 = _6014;
    always @(posedge _439) begin
        if (_437)
            _733 <= _2459;
        else
            _733 <= _386;
    end
    assign _729 = ~ _408;
    assign _730 = _539 & _729;
    assign _734 = _730 & _733;
    assign _736 = _734 & _735;
    assign _740 = _736 ? _739 : _528;
    assign _728 = _404 == _2780;
    assign _744 = _728 ? _743 : _740;
    assign _751 = _744 == _750;
    assign _752 = ~ _751;
    assign _753 = _726 & _752;
    assign _6025 = _753 ? _6020 : _6024;
    assign _6016 = g_cnt_0 + _6275;
    assign _6017 = g_data_left_0 ? _6016 : g_cnt_0;
    assign _6018 = _726 ? g_cnt_0 : _6017;
    assign _6019 = _1093 ? _6018 : g_cnt_0;
    assign _6020 = _1085 ? _6019 : g_cnt_0;
    assign _6026 = _696 ? _6025 : _6020;
    assign _6028 = _507 ? _2290 : _6026;
    assign _387 = _6028;
    always @(posedge _439) begin
        if (_437)
            g_cnt_0 <= _2290;
        else
            g_cnt_0 <= _387;
    end
    assign g_data_left_0 = g_cnt_0 < _1046;
    assign _1086 = _726 | g_data_left_0;
    assign _1093 = _1086 | _1092;
    assign _6045 = _1093 ? _6044 : g_run_0;
    assign _6046 = _1085 ? _6045 : g_run_0;
    assign _6064 = _696 ? _6063 : _6046;
    assign _6066 = _507 ? _713 : _6064;
    assign _388 = _6066;
    always @(posedge _439) begin
        if (_437)
            g_run_0 <= _713;
        else
            g_run_0 <= _388;
    end
    assign _725 = g_run_0 == _155;
    assign _390 = host_lane0_stuff;
    assign _720 = _390 == _3603;
    assign _721 = ~ _720;
    assign _726 = _721 & _725;
    assign _2424 = ~ _726;
    assign _2425 = _2424 & g_data_left_0;
    assign _2428 = _2425 & _2427;
    assign _692 = ~ _686;
    assign _693 = _689 & _692;
    always @(posedge _439) begin
        if (_437)
            _689 <= _2459;
        else
            _689 <= _686;
    end
    assign _690 = ~ _689;
    assign _682 = _516[7:7];
    assign _681 = _516[6:6];
    assign _680 = _516[5:5];
    assign _679 = _516[4:4];
    assign _678 = _516[3:3];
    assign _677 = _516[2:2];
    assign _676 = _516[1:1];
    assign _675 = _516[0:0];
    assign _392 = host_lane0_clk_pin;
    always @* begin
        case (_392)
        0:
            _683 = _675;
        1:
            _683 = _676;
        2:
            _683 = _677;
        3:
            _683 = _678;
        4:
            _683 = _679;
        5:
            _683 = _680;
        6:
            _683 = _681;
        default:
            _683 = _682;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _686 <= _2459;
        else
            _686 <= _683;
    end
    assign _691 = _686 & _690;
    assign _394 = host_lane0_clk_edge;
    assign _694 = _394 ? _693 : _691;
    assign _1081 = g_ph_0 == _2290;
    assign _650 = _625 & _649;
    assign _651 = _650 & g_hoff_0;
    assign _1078 = ~ _651;
    assign _1077 = ~ _645;
    assign _1079 = _1077 & _1078;
    assign _1082 = _1079 & _1081;
    assign _1083 = _542 ? vdd : _1082;
    assign _1084 = _408 ? _694 : _1083;
    assign _1075 = ~ _413;
    assign _1074 = _512 | _1073;
    assign _1076 = _1074 & _1075;
    assign _1085 = _1076 & _1084;
    assign _2429 = _1085 & _2428;
    assign _2435 = _2429 & _2434;
    assign _6067 = ~ _413;
    assign _6068 = _415 & _6067;
    assign _6069 = _6068 & _2435;
    assign _6073 = _6069 ? _2459 : _6071;
    assign _6075 = _4181 ? _2459 : _6073;
    assign _6077 = _4179 ? _2459 : _6075;
    assign _395 = _6077;
    always @(posedge _439) begin
        if (_437)
            _4194 <= _2459;
        else
            _4194 <= _395;
    end
    assign _6079 = _4194 | _6078;
    assign _396 = _6079;
    assign _1070 = ~ _413;
    assign _1071 = _415 & _1070;
    assign _1072 = _537 & _1071;
    assign _1073 = _1072 & _396;
    assign _4084 = _537 & _535;
    assign _4083 = _512 | _545;
    assign _4085 = _4083 | _4084;
    assign _4086 = _4085 | _1073;
    assign _4088 = _4086 & _4087;
    assign _6090 = _4088 ? _6089 : g_ph_0;
    assign _6092 = _507 ? _2290 : _6090;
    assign _397 = _6092;
    always @(posedge _439) begin
        if (_437)
            g_ph_0 <= _2290;
        else
            g_ph_0 <= _397;
    end
    assign _646 = g_ph_0 < _631;
    assign _575 = _567[7:7];
    assign _574 = _567[6:6];
    assign _573 = _567[5:5];
    assign _572 = _567[4:4];
    assign _571 = _567[3:3];
    assign _570 = _567[2:2];
    assign _569 = _567[1:1];
    assign _399 = pins_hn;
    always @(posedge _439) begin
        if (_437)
            _567 <= _480;
        else
            _567 <= _399;
    end
    assign _568 = _567[0:0];
    always @* begin
        case (_406)
        0:
            _576 = _568;
        1:
            _576 = _569;
        2:
            _576 = _570;
        3:
            _576 = _571;
        4:
            _576 = _572;
        5:
            _576 = _573;
        6:
            _576 = _574;
        default:
            _576 = _575;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _579 <= _2459;
        else
            _579 <= _576;
    end
    assign _580 = _579 == _528;
    assign _600 = ~ g_hoff_0;
    assign _601 = _600 & _580;
    assign _649 = _601 ? _648 : _646;
    assign _640 = _605[17:0];
    assign _638 = _605[18:18];
    assign _639 = ~ _638;
    assign _641 = { _639,
                    _640 };
    assign _636 = _633[17:0];
    assign _627 = _402[15:1];
    assign _628 = { _2459,
                    _627 };
    always @(posedge _439) begin
        if (_437)
            _631 <= _2290;
        else
            _631 <= _628;
    end
    assign gnd = 1'b0;
    assign _633 = { gnd,
                    _631,
                    _2780 };
    assign _634 = _633[18:18];
    assign _635 = ~ _634;
    assign _637 = { _635,
                    _636 };
    assign _642 = _637 < _641;
    assign _6093 = _642 | _649;
    assign _6094 = _625 & _6093;
    assign _6099 = _6094 ? _6098 : _6097;
    assign _6101 = _507 ? _2459 : _6099;
    assign _400 = _6101;
    always @(posedge _439) begin
        if (_437)
            g_hoff_0 <= _2459;
        else
            g_hoff_0 <= _400;
    end
    assign _582 = g_hoff_0 & _581;
    assign _599 = _582 ? _598 : _597;
    assign _605 = { _599,
                    _604,
                    vdd };
    assign _606 = _605[18:18];
    assign _607 = ~ _606;
    assign _609 = { _607,
                    _608 };
    assign _560 = _557[17:0];
    assign _553 = { _713,
                    _402 };
    assign _402 = host_lane0_div_int;
    assign _549 = _402[15:1];
    assign _551 = { _3603,
                    _549,
                    _3603 };
    assign _554 = _551 - _553;
    always @(posedge _439) begin
        if (_437)
            _557 <= _617;
        else
            _557 <= _554;
    end
    assign _558 = _557[18:18];
    assign _559 = ~ _558;
    assign _561 = { _559,
                    _560 };
    assign _610 = _561 < _609;
    assign _624 = _610 & _623;
    assign _545 = g_mode_0 == _2696;
    assign _546 = _512 | _545;
    assign _543 = _535 & _539;
    assign _547 = _543 & _546;
    assign _625 = _547 & _624;
    assign _643 = _625 & _642;
    assign _645 = _643 & _644;
    assign _671 = _645 ? _670 : _669;
    assign _404 = host_lane0_code;
    assign _539 = _404 == _2781;
    assign _540 = ~ _539;
    assign _541 = _537 | _540;
    assign _534 = ~ _408;
    always @(posedge _439) begin
        if (_437)
            _531 <= _2459;
        else
            _531 <= _528;
    end
    assign _524 = _516[7:7];
    assign _523 = _516[6:6];
    assign _522 = _516[5:5];
    assign _521 = _516[4:4];
    assign _520 = _516[3:3];
    assign _519 = _516[2:2];
    assign _518 = _516[1:1];
    assign _517 = _516[0:0];
    assign _406 = host_lane0_data_pin;
    always @* begin
        case (_406)
        0:
            _525 = _517;
        1:
            _525 = _518;
        2:
            _525 = _519;
        3:
            _525 = _520;
        4:
            _525 = _521;
        5:
            _525 = _522;
        6:
            _525 = _523;
        default:
            _525 = _524;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _528 <= _2459;
        else
            _528 <= _525;
    end
    assign _532 = _528 ^ _531;
    assign _533 = _413 & _532;
    assign _535 = _533 & _534;
    assign _542 = _535 & _541;
    assign _674 = _542 ? _673 : _671;
    assign _408 = host_lane0_clk_pin_en;
    assign _695 = _408 ? _694 : _674;
    assign _512 = g_mode_0 == _2781;
    assign _513 = _512 & _413;
    assign _696 = _513 & _695;
    assign _6163 = _696 ? _6162 : _6111;
    assign _1068 = _410 == _715;
    assign _6165 = _1068 ? _3603 : _6163;
    assign _5934 = _410 == _2527;
    assign _6172 = _5934 ? _6171 : _6165;
    assign _507 = _410 == _754;
    assign _6179 = _507 ? _6178 : _6172;
    assign _504 = _410 == _716;
    assign _505 = _504 | _447;
    assign _6181 = _505 ? _3603 : _6179;
    assign _409 = _6181;
    always @(posedge _439) begin
        if (_437)
            g_mode_0 <= _3603;
        else
            g_mode_0 <= _409;
    end
    assign _537 = g_mode_0 == _2780;
    assign _2472 = _537 | _512;
    assign _4181 = _410 == _754;
    assign _6187 = _4181 ? _2461 : _4189;
    assign _4177 = _410 == _716;
    assign _3657 = _1789[90:88];
    assign _3656 = _1783[90:88];
    assign _3655 = _1777[90:88];
    assign _3654 = _1326[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3654;
        1:
            f_w_tx_pin = _3655;
        2:
            f_w_tx_pin = _3656;
        default:
            f_w_tx_pin = _3657;
        endcase
    end
    assign _3650 = _1789[87:87];
    assign _3649 = _1783[87:87];
    assign _3648 = _1777[87:87];
    assign _3647 = _1326[87:87];
    always @* begin
        case (f_winner)
        0:
            _3651 = _3647;
        1:
            _3651 = _3648;
        2:
            _3651 = _3649;
        default:
            _3651 = _3650;
        endcase
    end
    assign _6182 = ~ _3651;
    assign _6183 = _2307 & _6182;
    assign _6185 = _6183 ? f_w_tx_pin : _713;
    assign _410 = _6185;
    assign _4175 = _410 == _715;
    assign _4178 = _4175 | _4177;
    assign _4179 = _4178 | _447;
    assign _6189 = _4179 ? _2459 : _6187;
    assign _411 = _6189;
    always @(posedge _439) begin
        if (_437)
            _4189 <= _2459;
        else
            _4189 <= _411;
    end
    assign _413 = host_lane0_dir;
    assign _4185 = ~ _413;
    assign _415 = host_pkt0_en;
    assign _4186 = _415 & _4185;
    assign _4190 = _4186 & _4189;
    assign _4191 = _4190 & _2472;
    assign _4196 = _4191 & _4195;
    assign _4201 = _4196 & _4200;
    assign f_pkt_tx_req0 = _4201 & _2635;
    assign _4205 = f_pkt_tx_req0 | _4204;
    assign f_pkt_g0 = _4184 & _4205;
    assign _6190 = f_pkt_g0 & _4204;
    assign _6192 = _6190 | _6191;
    assign _6194 = _6192 | _6193;
    assign _417 = host_spec_locs_we;
    assign f_spec_we = _417 & _2476;
    assign _6196 = f_spec_we ? _2459 : _6194;
    assign _418 = _6196;
    always @(posedge _439) begin
        if (_437)
            _2577 <= _2459;
        else
            _2577 <= _418;
    end
    assign _4183 = ~ _2577;
    assign _2589 = ~ f_sweeping;
    assign _420 = host_rec_we;
    assign _2588 = _420 & _2476;
    assign f_store_we = _2588 & _2589;
    assign _6200 = f_pf_n + _754;
    assign _6201 = _6198 ? _6200 : f_pf_n;
    assign _6203 = _4076 ? _713 : _6201;
    assign _6204 = _4028 ? _713 : _6203;
    assign _421 = _6204;
    always @(posedge _439) begin
        if (_437)
            f_pf_n <= _713;
        else
            f_pf_n <= _421;
    end
    assign _2583 = f_pf_n[2:2];
    assign _2584 = ~ _2583;
    assign _2579 = f_beat_r < _716;
    assign _2585 = _1297 ? _2584 : _2579;
    assign f_fetch_rd = f_in_fetch & _2585;
    assign _2587 = f_fetch_rd | f_sweeping;
    assign _2591 = _2587 | f_store_we;
    assign _4182 = ~ _2591;
    assign _4184 = _4182 & _4183;
    assign _5214 = _4184 & _5213;
    assign _5237 = _5214 & _5236;
    assign _5242 = _5237 & _5241;
    assign _5243 = _5242 & f_in_eval;
    assign _5244 = _5243 & _442;
    assign _5245 = _5244 & f_pf_on;
    assign _5248 = _5245 & _5247;
    assign _6198 = _5248 | _6197;
    assign _6206 = _4076 ? _2459 : _6198;
    assign _6207 = _4028 ? _2459 : _6206;
    assign _422 = _6207;
    always @(posedge _439) begin
        if (_437)
            f_pf_infl <= _2459;
        else
            f_pf_infl <= _422;
    end
    assign _6211 = f_pf_infl & _6210;
    assign _6212 = _6211 ? _250 : f_shadow0;
    assign _423 = _6212;
    always @(posedge _439) begin
        if (_437)
            f_shadow0 <= _1314;
        else
            f_shadow0 <= _423;
    end
    assign _3923 = f_shadow0[26:24];
    assign _3922 = _1415[26:24];
    assign _3924 = _1297 ? _3923 : _3922;
    assign _3920 = _1789[93:91];
    assign _3919 = _1783[93:91];
    assign _3918 = _1777[93:91];
    assign _3917 = _1326[93:91];
    always @* begin
        case (f_winner)
        0:
            _3921 = _3917;
        1:
            _3921 = _3918;
        2:
            _3921 = _3919;
        default:
            _3921 = _3920;
        endcase
    end
    assign f_a_rst = f_entry_now ? _3924 : _3921;
    assign _6213 = f_a_rst[1:1];
    assign _6214 = f_act_en & _6213;
    assign _6224 = _6214 ? _6223 : _6221;
    assign _6226 = _2554 ? _2290 : _6224;
    assign _424 = _6226;
    always @(posedge _439) begin
        if (_437)
            _1366 <= _2290;
        else
            _1366 <= _424;
    end
    assign _1821 = _1777[25:24];
    always @* begin
        case (_1821)
        0:
            _1822 = f_clk0;
        1:
            _1822 = _1366;
        2:
            _1822 = _1369;
        default:
            _1822 = _1369;
        endcase
    end
    assign _1824 = _1822 == _2733;
    assign _1915 = _1824 ? _1914 : _1911;
    assign _1349 = { f_in_eval,
                     f_in_eval };
    assign _1350 = { _1349,
                     _1349 };
    assign _1351 = { _1350,
                     _1350 };
    assign _1789 = f_rec[511:400];
    assign f_chgmask3 = _1789[23:16];
    assign _1783 = f_rec[399:288];
    assign f_chgmask2 = _1783[23:16];
    assign f_chgmask0 = _1326[23:16];
    always @* begin
        case (f_winner)
        0:
            _6232 = f_chgmask0;
        1:
            _6232 = f_chgmask1;
        2:
            _6232 = f_chgmask2;
        default:
            _6232 = f_chgmask3;
        endcase
    end
    assign _6233 = _2307 ? _6232 : _480;
    assign _6234 = ~ _6233;
    assign f_watch = _1415[57:50];
    assign _6229 = ~ f_watch;
    assign _6230 = f_changed_all & _6229;
    assign _6235 = _6230 & _6234;
    assign _426 = host_keep_chg;
    assign _6227 = f_in_eval & _426;
    assign _6236 = _6227 ? _6235 : _480;
    always @(posedge _439) begin
        if (_437)
            _6239 <= _480;
        else
            _6239 <= _6236;
    end
    assign f_kept = _6239;
    assign _1352 = f_kept & _1351;
    always @(posedge _439) begin
        if (_437)
            _1346 <= _480;
        else
            _1346 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _1346;
    assign _6241 = _1269 == _2781;
    assign _6243 = _6241 ? _480 : f_changed;
    assign _6240 = _1269 == _2780;
    assign _6244 = _6240 ? f_changed_all : _6243;
    assign _6246 = _2554 ? _480 : _6244;
    assign _428 = _6246;
    always @(posedge _439) begin
        if (_437)
            f_changed <= _480;
        else
            f_changed <= _428;
    end
    assign _1348 = f_changed | f_chg_now;
    assign f_changed_all = _1348 | _1352;
    assign _1815 = f_changed_all & f_chgmask1;
    assign _1817 = _1815 == _480;
    assign _1818 = ~ _1817;
    assign f_chgmask1 = _1777[23:16];
    assign _1814 = f_chgmask1 == _480;
    assign _1819 = _1814 | _1818;
    assign _1808 = _1777[7:0];
    assign _1806 = _1777[15:8];
    assign _430 = pins_in;
    always @(posedge _439) begin
        if (_437)
            _516 <= _480;
        else
            _516 <= _430;
    end
    always @(posedge _439) begin
        if (_437)
            f_pins_s <= _480;
        else
            f_pins_s <= _516;
    end
    assign _1807 = f_pins_s ^ _1806;
    assign _1809 = _1807 & _1808;
    assign _1811 = _1809 == _480;
    assign _1777 = f_rec[287:176];
    assign f_valid1 = _1777[111:111];
    assign _1812 = f_valid1 & _1811;
    assign _1820 = _1812 & _1819;
    assign _1916 = _1820 & _1915;
    assign _1926 = _1916 & _1925;
    assign _1965 = _1926 & _1964;
    assign _1966 = f_in_eval & _1965;
    assign _1970 = _1966 & _1969;
    assign f_fire1 = _1970 & _1804;
    assign _2313 = f_fire1 ? _2780 : _2311;
    assign f_winner = f_fire0 ? _3603 : _2313;
    always @* begin
        case (f_winner)
        0:
            _6256 = _4030;
        1:
            _6256 = _4034;
        2:
            _6256 = _4039;
        default:
            _6256 = _4044;
        endcase
    end
    assign _6257 = _6256 == _1295;
    assign _6258 = ~ _6257;
    assign _6259 = _6258 ? _6256 : _1295;
    assign _432 = host_recover_loc;
    assign _6250 = _2554 ? _432 : _6249;
    assign _433 = _6250;
    always @(posedge _439) begin
        if (_437)
            _6249 <= _1294;
        else
            _6249 <= _433;
    end
    assign f_policy = _1415[59:58];
    assign _6253 = f_policy == _2781;
    assign _6254 = _6253 ? _6249 : _1295;
    assign _6255 = f_viol_now ? _6254 : _1295;
    assign _6260 = _2307 ? _6259 : _6255;
    assign _6251 = _1269 == _2781;
    assign _6261 = _6251 ? _6260 : _1295;
    assign _6262 = _2554 ? _127 : _6261;
    assign _434 = _6262;
    always @(posedge _439) begin
        if (_437)
            _1295 <= _1294;
        else
            _1295 <= _434;
    end
    assign _4030 = _1326[110:105];
    assign _4031 = _4030 == _1295;
    assign _4032 = ~ _4031;
    assign _4033 = f_valid0 & _4032;
    assign _4038 = _4033 | _4037;
    assign _4043 = _4038 | _4042;
    assign _4048 = _4043 | _4047;
    assign _4029 = f_in_eval & _442;
    assign _4049 = _4029 & _4048;
    assign _4076 = _4049 & _4075;
    assign _6264 = _4076 ? _2461 : f_pf_on;
    assign _4026 = ~ _1297;
    assign _4027 = f_in_fetch & _4026;
    assign _4025 = _2554 | _1309;
    assign _4028 = _4025 | _4027;
    assign _6266 = _4028 ? _2459 : _6264;
    assign _435 = _6266;
    always @(posedge _439) begin
        if (_437)
            f_pf_on <= _2459;
        else
            f_pf_on <= _435;
    end
    assign vdd = 1'b1;
    assign _437 = clear;
    assign _439 = clock;
    assign _6267 = ~ _1309;
    assign _6268 = _1297 & _6267;
    assign _440 = _6268;
    always @(posedge _439) begin
        if (_437)
            _1283 <= _2459;
        else
            _1283 <= _440;
    end
    assign _442 = host_fetch_ahead;
    assign _1284 = _442 | _1283;
    assign _1279 = f_beat_r == _713;
    assign _1280 = f_in_fetch & _1279;
    assign _1285 = _1280 & _1284;
    assign _1289 = _1285 & f_pf_on;
    assign _1297 = _1289 & _1296;
    assign _1309 = _1297 & _1308;
    assign _1276 = f_beat_r == _716;
    assign _1277 = f_in_fetch & _1276;
    assign f_entry_now = _1277 | _1309;
    assign f_act_en = f_entry_now | _2307;
    assign _6270 = f_act_en & _6269;
    assign _6280 = _6270 ? _6279 : _6277;
    assign _6282 = _2554 ? _2290 : _6280;
    assign _443 = _6282;
    always @(posedge _439) begin
        if (_437)
            f_clk0 <= _2290;
        else
            f_clk0 <= _443;
    end
    assign _2676 = _1415[33:32];
    always @* begin
        case (_2676)
        0:
            _2677 = f_clk0;
        1:
            _2677 = _1366;
        2:
            _2677 = _1369;
        default:
            _2677 = _1369;
        endcase
    end
    assign _2675 = _1415[49:34];
    assign _2678 = _2675 < _2677;
    assign _1415 = f_rec[63:0];
    assign _2673 = _1415[31:31];
    assign _2671 = ~ _2307;
    assign _2672 = f_in_eval & _2671;
    assign _2674 = _2672 & _2673;
    assign _2679 = _2674 & _2678;
    assign _2684 = _2679 & _2683;
    assign _2692 = _2684 | f_unexp_now;
    assign f_viol_now = _2692 | f_amb_now;
    assign _6288 = f_viol_now ? _6287 : f_beat_r;
    assign _6291 = _2307 ? _6290 : _6288;
    assign _6284 = _1269 == _2781;
    assign _6292 = _6284 ? _6291 : f_beat_r;
    assign _6283 = _1269 == _2780;
    assign _6297 = _6283 ? _6296 : _6292;
    assign _6299 = _2554 ? _713 : _6297;
    assign _444 = _6299;
    always @(posedge _439) begin
        if (_437)
            f_beat_r <= _713;
        else
            f_beat_r <= _444;
    end
    assign _1375 = f_beat_r == _713;
    assign f_in_fetch = _1269 == _2780;
    assign _1376 = f_in_fetch & _1375;
    assign _6304 = _1376 ? _2169 : _6303;
    assign _6300 = _1269 == _2780;
    assign _6305 = _6300 ? _6304 : _1315;
    assign _445 = _6305;
    always @(posedge _439) begin
        if (_437)
            _1315 <= _1314;
        else
            _1315 <= _445;
    end
    assign f_rec = { _1315,
                     _1318,
                     _1321,
                     _1324 };
    assign _1326 = f_rec[175:64];
    assign f_valid0 = _1326[111:111];
    assign _1337 = f_valid0 & _1336;
    assign _1359 = _1337 & _1358;
    assign _1665 = _1359 & _1664;
    assign _1715 = _1665 & _1714;
    assign _1762 = _1715 & _1761;
    assign f_in_eval = _1269 == _2781;
    assign _1763 = f_in_eval & _1762;
    assign _1772 = _1763 & _1771;
    assign f_fire0 = _1772 & _1804;
    assign _1972 = f_fire0 | f_fire1;
    assign _2139 = _1972 | f_fire2;
    assign _2307 = _2139 | f_fire3;
    assign _6324 = _2307 ? _6323 : _6321;
    assign _6309 = _1269 == _2696;
    assign _6311 = _6309 ? _3603 : _1269;
    assign _6307 = _1269 == _2781;
    assign _6325 = _6307 ? _6324 : _6311;
    assign _6306 = _1269 == _2780;
    assign _6328 = _6306 ? _6327 : _6325;
    assign _447 = host_stop;
    assign _6330 = _447 ? _3603 : _6328;
    assign _6332 = _2554 ? _2780 : _6330;
    assign _448 = _6332;
    always @(posedge _439) begin
        if (_437)
            _1269 <= _3603;
        else
            _1269 <= _448;
    end
    assign _2476 = _1269 == _3603;
    assign _450 = host_verify;
    assign _3770 = _450 & _2476;
    assign _3772 = _3770 & _3771;
    assign _6334 = _3772 ? _2461 : f_sweeping;
    assign _6344 = f_sweeping ? _6343 : _6334;
    assign _451 = _6344;
    always @(posedge _439) begin
        if (_437)
            f_sweeping <= _2459;
        else
            f_sweeping <= _451;
    end
    assign _6357 = f_sweeping ? _6356 : _6350;
    assign _452 = _6357;
    always @(posedge _439) begin
        if (_437)
            f_image_valid <= _2459;
        else
            f_image_valid <= _452;
    end
    assign _454 = host_start;
    assign _2553 = _454 & f_image_valid;
    assign _2554 = _2553 & _2499;
    assign _6392 = _2554 ? _480 : _6390;
    assign _455 = _6392;
    always @(posedge _439) begin
        if (_437)
            f_pout <= _480;
        else
            f_pout <= _455;
    end
    assign _3695 = f_pout[7:7];
    assign _457 = host_pin_src;
    assign _3691 = _457[23:21];
    always @* begin
        case (_3691)
        0:
            _3702 = _3695;
        1:
            _3702 = f_lane0_out;
        2:
            _3702 = _3696;
        3:
            _3702 = _3697;
        4:
            _3702 = _3699;
        5:
            _3702 = f_lane1_out;
        6:
            _3702 = _3700;
        default:
            _3702 = _3701;
        endcase
    end
    assign _3766 = { _3702,
                     _3711,
                     _3720,
                     _3729,
                     _3738,
                     _3747,
                     _3756,
                     _3765 };
    assign _6394 = _3766 & _6393;
    assign pins_out = _6394;
    assign pins_oe = _3769;
    assign st_running = _3616;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1295;
    assign st_accepting = _3615;
    assign st_taken = _3613;
    assign st_taken_edge = _3610;
    assign st_viol = _3607;
    assign st_viol_kind = _3604;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1118;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3599;
    assign st_rx_empty = _3385;
    assign st_vlog_data = _3383;
    assign st_vlog_empty = _2720;
    assign st_cov_rdata = _2832;
    assign st_irq = _2724;
    assign st_halted_viol = _2655;
    assign st_rx_overflow = _2648;
    assign st_vlog_overflow = _2564;
    assign st_cov_overrun = _2557;
    assign st_host_err = _2540;
    assign st_host_err_cause = _2545;
    assign st_lane_active = _2473;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2460;
    assign st_drops = _2408;
    assign st_lane_status = _1032;
    assign st_pkt_busy = _260;
    assign st_pkt_rdata = _481;
    assign st_pkt_cnt = _475;
    assign st_cnt = _468;
    assign st_crc = _465;
    assign st_spec_locs = _462;

endmodule
