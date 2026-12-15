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

    wire [23:0] _473;
    wire [7:0] _478;
    wire [7:0] _500;
    wire [7:0] _5;
    reg [7:0] _479;
    wire [2:0] _711;
    wire [2:0] _752;
    wire [2:0] _753;
    wire [2:0] _714;
    wire [2:0] _713;
    wire [2:0] _715;
    wire [2:0] _716;
    wire [2:0] _754;
    wire [2:0] _756;
    wire [2:0] _758;
    wire [2:0] _8;
    reg [2:0] _712;
    wire [7:0] _1029;
    wire [2:0] _1004;
    wire [2:0] _966;
    wire [2:0] _967;
    wire [2:0] _1005;
    wire [2:0] _1007;
    wire [2:0] _1009;
    wire [2:0] _9;
    reg [2:0] _963;
    wire [7:0] _1019;
    wire [15:0] _1030;
    wire [7:0] _1139;
    wire [7:0] _1140;
    wire [7:0] _1135;
    wire _1136;
    wire _1137;
    wire _1128;
    wire _1125;
    wire _1126;
    wire _1122;
    wire _1119;
    wire _1120;
    wire _1121;
    wire _1123;
    wire _1127;
    wire _1129;
    wire _1118;
    wire _1130;
    wire _1131;
    wire _1138;
    wire [7:0] _1141;
    wire [7:0] _1143;
    wire [7:0] _11;
    reg [7:0] _1134;
    wire [7:0] _1258;
    wire _1254;
    wire _1255;
    wire _1246;
    wire _1243;
    wire _1244;
    wire _1240;
    wire _1237;
    wire _1238;
    wire _1239;
    wire _1241;
    wire _1245;
    wire _1247;
    wire _1117;
    wire _1235;
    wire _1236;
    wire _1248;
    wire _1249;
    wire _1256;
    wire [7:0] _1259;
    wire [7:0] _1261;
    wire [7:0] _12;
    reg [7:0] _1252;
    wire [7:0] _2363;
    wire _2359;
    wire _2360;
    wire _2353;
    wire _2354;
    wire _2361;
    wire [7:0] _2364;
    wire [7:0] _2366;
    wire [7:0] _13;
    reg [7:0] _2357;
    wire [7:0] _2378;
    wire _2374;
    wire _2375;
    wire _2376;
    wire [7:0] _2379;
    wire [7:0] _2381;
    wire [7:0] _14;
    reg [7:0] _2372;
    wire [7:0] _2402;
    wire _2398;
    wire _2399;
    wire _2400;
    wire [7:0] _2403;
    wire _16;
    wire [7:0] _2405;
    wire [7:0] _17;
    reg [7:0] _2396;
    wire [39:0] _2406;
    wire _2458;
    wire _2460;
    wire _2422;
    wire _2456;
    wire _2461;
    wire _2463;
    wire _19;
    reg _2459;
    wire [1:0] _2472;
    wire [2:0] _2545;
    wire [2:0] _2547;
    wire [2:0] _24;
    reg [2:0] _2544;
    wire _2540;
    wire [2:0] _2530;
    wire [2:0] _2526;
    wire [2:0] _2527;
    wire [2:0] _2531;
    wire [2:0] _2522;
    wire [2:0] _2521;
    wire [2:0] _2523;
    wire [2:0] _2520;
    wire [2:0] _2524;
    wire [2:0] _2532;
    wire _2508;
    wire _2504;
    wire _2505;
    wire _2506;
    wire _2507;
    wire _2509;
    wire _2517;
    wire _2499;
    wire _2500;
    wire _2501;
    wire _2491;
    wire _2492;
    wire [1:0] _27;
    wire _2489;
    wire _2490;
    wire _2493;
    wire _2502;
    wire _2485;
    wire _2481;
    wire _2486;
    wire _2479;
    wire _29;
    wire _2478;
    wire _2480;
    wire _2487;
    wire _2476;
    wire _2473;
    wire _2477;
    wire _2488;
    wire _2503;
    wire _2518;
    wire [2:0] _2533;
    wire _2535;
    wire _2536;
    wire _2541;
    wire _2549;
    wire _31;
    wire _2551;
    wire _32;
    reg _2539;
    wire _2391;
    wire _2392;
    wire _2386;
    wire _2393;
    wire _2558;
    wire _2560;
    wire _34;
    reg _2556;
    wire _2369;
    wire _2565;
    wire _2567;
    wire _36;
    reg _2563;
    wire _2612;
    wire f_pkt_drop1;
    wire _38;
    wire _2636;
    wire f_pkt_drop0;
    wire _39;
    wire _2643;
    wire _2641;
    wire _2351;
    wire _2344;
    wire _2352;
    wire _1233;
    wire _1229;
    wire _1234;
    wire _2638;
    wire _40;
    wire _2639;
    wire _2640;
    wire _2642;
    wire _2644;
    wire _2649;
    wire _2651;
    wire _41;
    reg _2647;
    wire _2656;
    wire _2655;
    wire _2657;
    wire _2658;
    wire _2663;
    wire _45;
    wire _2665;
    wire _2667;
    wire _46;
    reg _2661;
    wire _2696;
    wire _2698;
    wire _2694;
    wire _2700;
    wire _2701;
    wire _2702;
    wire _2669;
    wire _2703;
    wire _2705;
    wire _47;
    reg _2654;
    wire _2720;
    wire [4:0] _49;
    wire [5:0] _2713;
    wire _2714;
    wire _2715;
    wire _51;
    wire _2716;
    wire [4:0] _2708;
    wire [4:0] _2706;
    wire [4:0] _53;
    wire _2707;
    wire [4:0] _2709;
    wire [5:0] _2710;
    wire _2711;
    wire _2712;
    wire _2717;
    wire _2721;
    wire _2722;
    wire _2723;
    wire _2825;
    wire _2824;
    wire _2826;
    wire [31:0] _2823;
    wire _2817;
    wire _2815;
    wire _2813;
    wire _56;
    wire _2812;
    wire _2814;
    wire _2816;
    wire f_host_cov_we;
    wire _2819;
    wire [11:0] _2806;
    wire _2803;
    wire _2804;
    wire [11:0] _2805;
    wire _2807;
    wire [11:0] _2808;
    wire [11:0] _2809;
    wire [11:0] _2795;
    wire [11:0] _2756;
    wire [11:0] _2753;
    wire [12:0] _2750;
    wire [9:0] _2747;
    wire [12:0] _2748;
    wire [12:0] _2749;
    reg [2:0] _2724;
    wire [2:0] _57;
    reg [2:0] _2744;
    wire [12:0] _2745;
    wire [12:0] _2730;
    wire [12:0] _2729;
    wire [15:0] _2725;
    wire _2728;
    wire [12:0] _2731;
    wire [12:0] _58;
    reg [12:0] _2740;
    wire _2746;
    wire [12:0] _2751;
    wire [12:0] _2737;
    wire _2752;
    wire [11:0] _2755;
    wire [15:0] _2732;
    wire _2733;
    wire _59;
    reg _2736;
    wire [11:0] _2757;
    wire [11:0] _60;
    reg [11:0] _2796;
    wire [11:0] _2760;
    reg [1:0] _2726;
    reg [15:0] _2727;
    wire [15:0] _2758;
    wire _2759;
    wire [11:0] _2762;
    wire [11:0] _61;
    reg [11:0] _2793;
    wire _2797;
    wire _2798;
    wire [11:0] _2799;
    wire [11:0] _2790;
    wire _2800;
    wire [11:0] _2801;
    wire _2789;
    wire [11:0] _2802;
    wire [7:0] _2785;
    wire [1:0] _2780;
    wire [1:0] _2779;
    wire _2764;
    wire _2763;
    wire _2765;
    wire _62;
    reg _2778;
    wire [1:0] _2781;
    wire [6:0] _2775;
    wire [8:0] _2782;
    wire [7:0] _2773;
    wire [8:0] _2774;
    wire [8:0] _2783;
    wire _2784;
    wire [7:0] _2787;
    wire [31:0] _2810;
    wire [31:0] _64;
    wire [31:0] _2811;
    reg [31:0] _2820[0:255];
    wire [7:0] _65;
    reg [7:0] _2771;
    wire [7:0] _2387;
    wire [7:0] _66;
    reg [7:0] _2390;
    wire [7:0] _68;
    wire [7:0] _2768;
    wire _2766;
    wire _70;
    wire _2382;
    wire _2767;
    wire _71;
    reg _2385;
    wire _72;
    reg _2484;
    wire [7:0] _2772;
    wire [31:0] _2821;
    reg [31:0] _2827;
    wire [31:0] _73;
    wire _2828;
    wire _2829;
    wire [31:0] _2831;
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
    wire [2:0] _2838;
    wire [2:0] _2839;
    wire [2:0] _76;
    reg [2:0] _2836;
    wire _3337;
    wire _3338;
    wire [2:0] _3307;
    wire [28:0] _2847;
    wire [28:0] _2849;
    wire [28:0] _2850;
    wire [2:0] _2843;
    wire _2845;
    wire [28:0] _2851;
    wire [28:0] _77;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3304;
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
    wire [2:0] _78;
    reg [2:0] _2856;
    wire _3295;
    wire [2:0] _3297;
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
    wire [2:0] _79;
    reg [2:0] _2877;
    wire _3292;
    wire [2:0] _3294;
    wire [2:0] _3298;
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
    wire [2:0] _80;
    reg [2:0] _2898;
    wire _3288;
    wire [2:0] _3290;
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
    wire [2:0] _81;
    reg [2:0] _2919;
    wire _3285;
    wire [2:0] _3287;
    wire [2:0] _3291;
    wire [2:0] _3299;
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
    wire [2:0] _82;
    reg [2:0] _2940;
    wire _3280;
    wire [2:0] _3282;
    wire [2:0] _2974;
    wire _2970;
    wire _2971;
    wire _2968;
    wire _2972;
    wire [2:0] _2975;
    wire _2965;
    wire _2966;
    wire _2963;
    wire _2962;
    wire _2964;
    wire _2967;
    wire [2:0] _2977;
    wire _2958;
    wire [2:0] _2978;
    wire [2:0] _83;
    reg [2:0] _2961;
    wire _3277;
    wire [2:0] _3279;
    wire [2:0] _3283;
    wire [2:0] _2995;
    wire _2991;
    wire _2992;
    wire _2989;
    wire _2993;
    wire [2:0] _2996;
    wire _2986;
    wire _2987;
    wire _2984;
    wire _2983;
    wire _2985;
    wire _2988;
    wire [2:0] _2998;
    wire _2979;
    wire [2:0] _2999;
    wire [2:0] _84;
    reg [2:0] _2982;
    wire _3273;
    wire [2:0] _3275;
    wire [2:0] _3016;
    wire _3012;
    wire _3013;
    wire _3010;
    wire _3014;
    wire [2:0] _3017;
    wire _3007;
    wire _3008;
    wire _3005;
    wire _3004;
    wire _3006;
    wire _3009;
    wire [2:0] _3019;
    wire _3000;
    wire [2:0] _3020;
    wire [2:0] _85;
    reg [2:0] _3003;
    wire _3270;
    wire [2:0] _3272;
    wire [2:0] _3276;
    wire [2:0] _3284;
    wire [2:0] _3300;
    wire _3265;
    wire _3264;
    wire _3266;
    wire _3262;
    wire _3261;
    wire _3263;
    wire _3267;
    wire _3258;
    wire _3257;
    wire _3259;
    wire _3255;
    wire _3254;
    wire _3256;
    wire _3260;
    wire _3268;
    wire [2:0] _3301;
    wire [2:0] _3038;
    wire _3034;
    wire _3035;
    wire _3032;
    wire _3036;
    wire [2:0] _3039;
    wire _3029;
    wire _3030;
    wire _3028;
    wire _3031;
    wire [2:0] _3041;
    wire _3022;
    wire [2:0] _3027;
    wire _3021;
    wire [2:0] _3042;
    wire [2:0] _86;
    reg [2:0] _3025;
    wire _3243;
    wire _3242;
    wire _3244;
    wire [2:0] _3246;
    wire [2:0] _3060;
    wire _3056;
    wire _3057;
    wire _3054;
    wire _3058;
    wire [2:0] _3061;
    wire _3051;
    wire _3052;
    wire _3050;
    wire _3053;
    wire [2:0] _3063;
    wire _3044;
    wire [2:0] _3049;
    wire _3043;
    wire [2:0] _3064;
    wire [2:0] _87;
    reg [2:0] _3047;
    wire _3238;
    wire _3237;
    wire _3239;
    wire [2:0] _3241;
    wire _3247;
    wire [2:0] _3248;
    wire [2:0] _3082;
    wire _3078;
    wire _3079;
    wire _3076;
    wire _3080;
    wire [2:0] _3083;
    wire _3073;
    wire _3074;
    wire _3072;
    wire _3075;
    wire [2:0] _3085;
    wire _3066;
    wire [2:0] _3071;
    wire _3065;
    wire [2:0] _3086;
    wire [2:0] _88;
    reg [2:0] _3069;
    wire _3231;
    wire _3230;
    wire _3232;
    wire [2:0] _3234;
    wire [2:0] _3104;
    wire _3100;
    wire _3101;
    wire _3098;
    wire _3102;
    wire [2:0] _3105;
    wire _3095;
    wire _3096;
    wire _3094;
    wire _3097;
    wire [2:0] _3107;
    wire _3088;
    wire [2:0] _3093;
    wire _3087;
    wire [2:0] _3108;
    wire [2:0] _89;
    reg [2:0] _3091;
    wire _3226;
    wire _3225;
    wire _3227;
    wire [2:0] _3229;
    wire _3235;
    wire [2:0] _3236;
    wire _3249;
    wire [2:0] _3250;
    wire [2:0] _3126;
    wire _3122;
    wire _3123;
    wire _3120;
    wire _3124;
    wire [2:0] _3127;
    wire _3117;
    wire _3118;
    wire _3116;
    wire _3119;
    wire [2:0] _3129;
    wire _3110;
    wire [2:0] _3115;
    wire _3109;
    wire [2:0] _3130;
    wire [2:0] _90;
    reg [2:0] _3113;
    wire _3217;
    wire _3216;
    wire _3218;
    wire [2:0] _3220;
    wire [2:0] _3148;
    wire _3144;
    wire _3145;
    wire _3142;
    wire _3146;
    wire [2:0] _3149;
    wire _3139;
    wire _3140;
    wire _3138;
    wire _3141;
    wire [2:0] _3151;
    wire _3132;
    wire [2:0] _3137;
    wire _3131;
    wire [2:0] _3152;
    wire [2:0] _91;
    reg [2:0] _3135;
    wire _3212;
    wire _3211;
    wire _3213;
    wire [2:0] _3215;
    wire _3221;
    wire [2:0] _3222;
    wire [2:0] _3170;
    wire _3166;
    wire _3167;
    wire _3164;
    wire _3168;
    wire [2:0] _3171;
    wire _3161;
    wire _3162;
    wire _3160;
    wire _3163;
    wire [2:0] _3173;
    wire _3154;
    wire [2:0] _3159;
    wire _3153;
    wire [2:0] _3174;
    wire [2:0] _92;
    reg [2:0] _3157;
    wire _3205;
    wire _3204;
    wire _3206;
    wire [2:0] _3208;
    wire [2:0] _3192;
    wire _3188;
    wire _3189;
    wire _3186;
    wire _3190;
    wire [2:0] _3193;
    wire _3183;
    wire _3184;
    wire _3182;
    wire _3185;
    wire [2:0] _3195;
    wire _3176;
    wire [2:0] _3181;
    wire _3175;
    wire [2:0] _3196;
    wire [2:0] _93;
    reg [2:0] _3179;
    wire _3200;
    wire _3199;
    wire _3201;
    wire [2:0] _3203;
    wire _3209;
    wire [2:0] _3210;
    wire _3223;
    wire [2:0] _3224;
    wire _3251;
    wire [2:0] _3252;
    wire [2:0] _3253;
    wire [2:0] _3302;
    wire [2:0] _3197;
    wire _3303;
    wire [28:0] _3306;
    wire [31:0] _3308;
    wire [47:0] _3312;
    reg [47:0] _3315;
    wire [47:0] _94;
    reg [47:0] _3339;
    wire [2:0] _3332;
    wire [3:0] _2718;
    wire [3:0] _3321;
    wire [3:0] _3322;
    wire [3:0] _3320;
    wire [3:0] _3323;
    wire [3:0] _2367;
    wire _2368;
    wire _2832;
    wire _2833;
    wire _3318;
    wire [3:0] _3324;
    reg [3:0] _3327;
    wire [3:0] _95;
    wire _2719;
    wire _3316;
    wire _97;
    wire _3317;
    wire [2:0] _3333;
    wire [2:0] _98;
    reg [2:0] _3330;
    reg [47:0] _3382;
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
    wire _3415;
    wire _3416;
    reg [7:0] _3417;
    wire [4:0] _3395;
    wire [4:0] _3396;
    wire [4:0] _3390;
    wire [4:0] _3391;
    wire [4:0] _3397;
    reg [4:0] _3400;
    wire [4:0] _101;
    wire _3409;
    wire _3410;
    reg [7:0] _3411;
    wire [4:0] _3404;
    wire [4:0] _3405;
    wire [4:0] _102;
    reg [4:0] _3394;
    reg [7:0] _3598;
    wire [31:0] _3599;
    wire [31:0] _3600;
    wire [31:0] _106;
    reg [31:0] ts_reg;
    wire [1:0] _3602;
    wire [1:0] _3309;
    wire [1:0] _3311;
    reg [1:0] _3603;
    reg _3606;
    reg [1:0] _3609;
    reg _3612;
    wire _3613;
    wire _3614;
    wire _3615;
    wire [7:0] _3766;
    wire [7:0] _3767;
    wire [7:0] _3640;
    wire [7:0] _3639;
    wire [7:0] _3641;
    wire [7:0] _3637;
    wire [7:0] _3636;
    wire [7:0] _3635;
    wire [7:0] _3634;
    reg [7:0] _3638;
    wire [7:0] _3642;
    wire [7:0] _3643;
    wire [7:0] _3632;
    wire [7:0] _3633;
    wire [7:0] _3644;
    wire [7:0] _3684;
    wire [7:0] _3685;
    wire [7:0] _3687;
    wire [7:0] _3689;
    wire [7:0] _116;
    reg [7:0] f_poe;
    wire [7:0] _3768;
    wire [7:0] _119;
    wire [7:0] _6477;
    wire _3763;
    wire _3762;
    wire _3760;
    wire _3761;
    wire _3759;
    wire _3758;
    wire _3757;
    wire [2:0] _3756;
    reg _3764;
    wire _3754;
    wire _3753;
    wire _3751;
    wire _3752;
    wire _3750;
    wire _3749;
    wire _3748;
    wire [2:0] _3747;
    reg _3755;
    wire _3745;
    wire _3744;
    wire _3742;
    wire _3743;
    wire _3741;
    wire _3740;
    wire _3739;
    wire [2:0] _3738;
    reg _3746;
    wire _3736;
    wire _3735;
    wire _3733;
    wire _3734;
    wire _3732;
    wire _3731;
    wire _3730;
    wire [2:0] _3729;
    reg _3737;
    wire _3727;
    wire _3726;
    wire _3724;
    wire _3725;
    wire _3723;
    wire _3722;
    wire _3721;
    wire [2:0] _3720;
    reg _3728;
    wire _3718;
    wire _3717;
    wire _3715;
    wire _3716;
    wire _3714;
    wire _3713;
    wire _3712;
    wire [2:0] _3711;
    reg _3719;
    wire _3709;
    wire _3708;
    wire _3706;
    wire _3707;
    wire _3705;
    wire _3704;
    wire _3703;
    wire [2:0] _3702;
    reg _3710;
    wire _3700;
    wire _3699;
    wire _3697;
    wire _3698;
    wire _3696;
    wire _3695;
    wire [3:0] _6468;
    wire [7:0] _6470;
    wire [5:0] _6464;
    wire [7:0] _6466;
    wire [6:0] _6460;
    wire [7:0] _6462;
    wire _6459;
    wire [7:0] _6463;
    wire _6458;
    wire [7:0] _6467;
    wire _6457;
    wire [7:0] _6471;
    wire [7:0] _6472;
    wire [3:0] _3679;
    wire [7:0] _3681;
    wire [5:0] _3675;
    wire [7:0] _3677;
    wire [6:0] _3671;
    wire [7:0] _3673;
    wire [7:0] _3668;
    wire [7:0] _3667;
    reg [7:0] _3670;
    wire _3660;
    wire [7:0] _3674;
    wire _3659;
    wire [7:0] _3678;
    wire _3658;
    wire [7:0] _3682;
    wire _3645;
    wire f_a_tx_en;
    wire [7:0] _3683;
    wire [7:0] _6455;
    wire [7:0] _6450;
    wire [7:0] _6449;
    wire [7:0] _6451;
    wire [7:0] _6447;
    wire [7:0] _6446;
    wire [7:0] _6445;
    wire [7:0] _6444;
    reg [7:0] _6448;
    wire [7:0] _6452;
    wire [7:0] _6453;
    wire [7:0] _3629;
    wire [7:0] _3628;
    wire [7:0] _3630;
    wire [7:0] _3626;
    wire [7:0] _3625;
    wire [7:0] _3624;
    wire [7:0] _3623;
    reg [7:0] _3627;
    wire [7:0] f_a_mask;
    wire [7:0] _6442;
    wire [7:0] _6443;
    wire [7:0] _6454;
    wire [7:0] _6456;
    wire [7:0] _6473;
    wire _3617;
    wire f_drive;
    wire _3619;
    wire [7:0] _6474;
    wire [6:0] _2496;
    wire _2497;
    wire [6:0] _2494;
    wire _2495;
    wire _2498;
    wire [31:0] _121;
    wire [31:0] _6435;
    wire [31:0] _3883;
    wire [30:0] _3881;
    wire [31:0] _3882;
    wire [31:0] _3884;
    wire [30:0] _3878;
    wire [31:0] _3879;
    wire [30:0] _3871;
    wire [31:0] _3872;
    wire [31:0] _3874;
    wire [30:0] _3868;
    wire [31:0] _3869;
    wire [30:0] _3861;
    wire [31:0] _3862;
    wire [31:0] _3864;
    wire [30:0] _3858;
    wire [31:0] _3859;
    wire [30:0] _3851;
    wire [31:0] _3852;
    wire [31:0] _3854;
    wire [30:0] _3848;
    wire [31:0] _3849;
    wire [30:0] _3841;
    wire [31:0] _3842;
    wire [31:0] _3844;
    wire [30:0] _3838;
    wire [31:0] _3839;
    wire [30:0] _3831;
    wire [31:0] _3832;
    wire [31:0] _3834;
    wire [30:0] _3828;
    wire [31:0] _3829;
    wire [30:0] _3821;
    wire [31:0] _3822;
    wire [31:0] _3824;
    wire [30:0] _3818;
    wire [31:0] _3819;
    wire [30:0] _3811;
    wire [31:0] _3812;
    wire [31:0] _3814;
    wire [30:0] _3808;
    wire [31:0] _3809;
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
    wire [7:0] _3787;
    wire [3:0] _3784;
    wire [3:0] _3786;
    reg [7:0] _3803;
    wire [23:0] _3783;
    wire [31:0] _3804;
    wire _3781;
    wire _3782;
    wire [31:0] _3886;
    wire [31:0] _3776;
    wire [31:0] _3887;
    wire [31:0] _122;
    reg [31:0] _3774;
    wire [31:0] _3805;
    wire _3806;
    wire [31:0] _3815;
    wire _3816;
    wire [31:0] _3825;
    wire _3826;
    wire [31:0] _3835;
    wire _3836;
    wire [31:0] _3845;
    wire _3846;
    wire [31:0] _3855;
    wire _3856;
    wire [31:0] _3865;
    wire _3866;
    wire [31:0] _3875;
    wire _3876;
    wire [31:0] _3885;
    wire [31:0] _6436;
    wire f_sw_match;
    wire _6438;
    wire _6440;
    wire _6429;
    wire _6430;
    wire _6432;
    wire _6434;
    wire f_sw_last;
    wire _6425;
    wire _124;
    wire _6419;
    wire _6420;
    wire _6421;
    wire _6422;
    wire _6427;
    wire _3770;
    wire [1:0] _6411;
    wire [1:0] _6407;
    wire [1:0] _2695;
    wire _6398;
    wire [1:0] _6400;
    wire _6397;
    wire [1:0] _6402;
    wire _6396;
    wire [1:0] _6404;
    wire [1:0] _6405;
    wire [7:0] _2300;
    wire _2302;
    wire _2293;
    wire [15:0] _2288;
    wire _2289;
    wire _2290;
    wire _2287;
    wire _2291;
    wire _2294;
    wire [3:0] _2284;
    wire _2286;
    wire _2295;
    wire _2282;
    wire _2278;
    wire _2279;
    wire _2276;
    wire _2280;
    wire _2283;
    wire _2274;
    wire [15:0] _2269;
    wire _2270;
    wire _2264;
    wire _2271;
    wire _2262;
    wire _2272;
    wire _2275;
    wire [1:0] _2261;
    reg _2296;
    wire _2260;
    wire _2297;
    wire [15:0] _2245;
    wire _2247;
    wire [16:0] _2240;
    wire [15:0] _2235;
    wire [15:0] _2233;
    wire [15:0] _2232;
    wire _2230;
    wire _2231;
    wire [15:0] _2234;
    wire [15:0] _2236;
    wire [16:0] _2237;
    wire [16:0] _2238;
    reg [16:0] _2241;
    wire _2242;
    wire _2243;
    wire [15:0] _2225;
    wire _2227;
    wire [13:0] _2171;
    wire [16:0] _2218;
    wire [15:0] _2168;
    wire [15:0] _2162;
    wire [15:0] _2161;
    wire _2159;
    wire _2160;
    wire [15:0] _2163;
    wire [15:0] _2169;
    wire [16:0] _2170;
    wire [16:0] _2219;
    reg [16:0] _2222;
    wire [16:0] _2157;
    wire _2223;
    wire _2224;
    wire _2228;
    wire _2244;
    wire [1:0] _2153;
    reg [15:0] _2154;
    wire _2156;
    wire _2248;
    wire [7:0] _2147;
    wire _2149;
    wire _2150;
    wire _2146;
    wire _2151;
    wire [7:0] _2140;
    wire [7:0] _2138;
    wire [7:0] _2139;
    wire [7:0] _2141;
    wire _2143;
    wire _2144;
    wire _2152;
    wire _2249;
    wire _2259;
    wire _2298;
    wire _2299;
    wire _2303;
    wire f_fire3;
    wire [7:0] _1767;
    wire _1769;
    wire _1755;
    wire _1751;
    wire _1752;
    wire _1749;
    wire _1753;
    wire _1756;
    wire [3:0] _1746;
    wire _1748;
    wire _1757;
    wire _1741;
    wire _1737;
    wire _1738;
    wire _1735;
    wire _1739;
    wire _1742;
    wire _1733;
    wire [15:0] _1728;
    wire _1729;
    wire _1723;
    wire _1730;
    wire _1721;
    wire _1731;
    wire _1734;
    wire [1:0] _1720;
    reg _1758;
    wire _1719;
    wire _1759;
    wire [15:0] _1659;
    wire _1661;
    wire [15:0] _1649;
    wire [15:0] _1647;
    wire [15:0] _1646;
    wire _1644;
    wire _1645;
    wire [15:0] _1648;
    wire [15:0] _1650;
    wire [16:0] _1651;
    wire [16:0] _1652;
    reg [16:0] _1655;
    wire _1656;
    wire _1657;
    wire [15:0] _1639;
    wire _1641;
    wire [16:0] _1632;
    wire [15:0] _1384;
    wire [15:0] _1379;
    wire [15:0] _1378;
    wire _1376;
    wire _1377;
    wire [15:0] _1380;
    wire [15:0] _1385;
    wire [16:0] _1386;
    wire [16:0] _1633;
    reg [16:0] _1636;
    wire [16:0] _1371;
    wire _1637;
    wire _1638;
    wire _1642;
    wire _1658;
    wire [1:0] _1358;
    reg [15:0] _1368;
    wire _1370;
    wire _1662;
    wire [7:0] _1352;
    wire _1354;
    wire _1355;
    wire _1338;
    wire _1356;
    wire [7:0] _1331;
    wire [7:0] _1329;
    wire [7:0] _1330;
    wire [7:0] _1332;
    wire _1334;
    wire [127:0] _1312;
    wire _6386;
    wire [127:0] _6387;
    wire [2:0] _6378;
    wire [2:0] _6380;
    wire [2:0] _6374;
    wire _6369;
    wire [2:0] _6371;
    wire [7:0] _2686;
    wire _2688;
    wire _2689;
    wire _2684;
    wire _2685;
    wire f_unexp_now;
    wire _3891;
    wire _3892;
    wire _3894;
    wire _3895;
    wire _3890;
    wire _3888;
    wire _3896;
    wire _125;
    reg _2681;
    wire _2682;
    wire [15:0] _6363;
    wire [15:0] _6359;
    wire [15:0] _6360;
    wire _6356;
    wire _6357;
    wire _6358;
    wire [15:0] _6361;
    wire _6353;
    wire _1301;
    wire _1305;
    wire _1299;
    wire _1306;
    wire _1294;
    wire _4072;
    wire _4073;
    wire _4049;
    wire _4074;
    wire [5:0] _1292;
    wire [5:0] _127;
    wire [7:0] _2132;
    wire _2134;
    wire _2125;
    wire _2121;
    wire _2122;
    wire _2119;
    wire _2123;
    wire _2126;
    wire [3:0] _2116;
    wire _2118;
    wire _2127;
    wire _2114;
    wire _2110;
    wire _2111;
    wire _2108;
    wire _2112;
    wire _2115;
    wire _2106;
    wire [15:0] _2101;
    wire _2102;
    wire _2096;
    wire _2103;
    wire _2094;
    wire _2104;
    wire _2107;
    wire [1:0] _2093;
    reg _2128;
    wire _2092;
    wire _2129;
    wire [15:0] _2077;
    wire _2079;
    wire [15:0] _2067;
    wire [15:0] _2065;
    wire [15:0] _2064;
    wire _2062;
    wire _2063;
    wire [15:0] _2066;
    wire [15:0] _2068;
    wire [16:0] _2069;
    wire [16:0] _2070;
    reg [16:0] _2073;
    wire _2074;
    wire _2075;
    wire [15:0] _2057;
    wire _2059;
    wire [16:0] _2050;
    wire [15:0] _2000;
    wire [15:0] _1995;
    wire [15:0] _1994;
    wire _1992;
    wire _1993;
    wire [15:0] _1996;
    wire [15:0] _2001;
    wire [16:0] _2002;
    wire [16:0] _2051;
    reg [16:0] _2054;
    wire [16:0] _1990;
    wire _2055;
    wire _2056;
    wire _2060;
    wire _2076;
    wire [1:0] _1986;
    reg [15:0] _1987;
    wire _1989;
    wire _2080;
    wire [7:0] _1980;
    wire _1982;
    wire _1983;
    wire _1979;
    wire _1984;
    wire [7:0] _1973;
    wire [7:0] _1971;
    wire [7:0] _1972;
    wire [7:0] _1974;
    wire _1976;
    wire _1977;
    wire _1985;
    wire _2081;
    wire _2091;
    wire _2130;
    wire _2131;
    wire _2135;
    wire f_fire2;
    wire [1:0] _2309;
    wire _1801;
    wire [7:0] _1791;
    wire [7:0] _1785;
    wire [7:0] _1779;
    wire [7:0] _1773;
    wire [7:0] _1774;
    wire [7:0] _1780;
    wire [7:0] _1786;
    wire [7:0] f_relevant;
    wire [7:0] _1793;
    wire _1795;
    wire _1796;
    wire f_amb_now;
    wire _1798;
    wire _1802;
    wire [7:0] _1765;
    wire [7:0] _3901;
    wire [7:0] _3902;
    wire _3898;
    wire [7:0] _3900;
    wire _3897;
    wire [7:0] _3903;
    wire [7:0] _3905;
    wire [7:0] _128;
    reg [7:0] _1764;
    wire [7:0] f_multi_eff;
    wire [7:0] _1965;
    wire _1967;
    wire _1958;
    wire _1954;
    wire _1955;
    wire _1952;
    wire _1956;
    wire _1959;
    wire [15:0] _1743;
    wire _3910;
    wire _3909;
    wire _3911;
    wire _3908;
    wire _3912;
    wire _3907;
    wire _3913;
    wire [14:0] _3906;
    wire [15:0] _3914;
    wire [15:0] _129;
    reg [15:0] _1745;
    wire [3:0] _1949;
    wire _1951;
    wire _1960;
    wire _1947;
    wire _1943;
    wire _1944;
    wire _1941;
    wire _1945;
    wire _1948;
    wire _1939;
    wire [15:0] _1934;
    wire _1935;
    wire _1929;
    wire _1936;
    wire _1927;
    wire _1937;
    wire _1940;
    wire [1:0] _1926;
    reg _1961;
    wire [1:0] _131;
    wire [1:0] _3915;
    wire [1:0] _132;
    reg [1:0] _1716;
    wire _1718;
    wire _1925;
    wire _1962;
    wire [15:0] _1910;
    wire _1912;
    wire [15:0] _1900;
    wire [15:0] _1898;
    wire [15:0] _1897;
    wire _1895;
    wire _1896;
    wire [15:0] _1899;
    wire [15:0] _1901;
    wire [16:0] _1902;
    wire [16:0] _1903;
    reg [16:0] _1906;
    wire _1907;
    wire _1908;
    wire [15:0] _1890;
    wire _1892;
    wire [16:0] _1883;
    wire [15:0] _1833;
    wire [15:0] _1828;
    wire [15:0] _1827;
    wire _1825;
    wire _1826;
    wire [15:0] _1829;
    wire [15:0] _1834;
    wire [16:0] _1835;
    wire [16:0] _1884;
    reg [16:0] _1887;
    wire [16:0] _1823;
    wire _1888;
    wire _1889;
    wire _1893;
    wire _1909;
    wire [15:0] _3938;
    wire [15:0] _3932;
    wire _3928;
    wire _3929;
    wire _3930;
    wire [15:0] _3933;
    wire _3925;
    wire _3926;
    wire [15:0] _3939;
    wire [15:0] _3941;
    wire [15:0] _133;
    reg [15:0] _1367;
    wire _2209;
    wire [2:0] _2211;
    wire _2206;
    wire [2:0] _2208;
    wire _2212;
    wire [2:0] _2213;
    wire _2201;
    wire [2:0] _2203;
    wire _2198;
    wire [2:0] _2200;
    wire _2204;
    wire [2:0] _2205;
    wire _2214;
    wire [2:0] _2215;
    wire _2191;
    wire [2:0] _2193;
    wire _2188;
    wire [2:0] _2190;
    wire _2194;
    wire [2:0] _2195;
    wire _2183;
    wire [2:0] _2185;
    wire [1:0] _3942;
    wire _3944;
    wire _3945;
    wire [127:0] _3946;
    wire [127:0] _134;
    reg [127:0] f_shadow3;
    wire [127:0] _2167;
    wire [7:0] _2178;
    wire [7:0] _2176;
    wire [7:0] _2175;
    wire _2173;
    wire _2174;
    wire [7:0] _2177;
    wire [7:0] _2179;
    wire _2180;
    wire [2:0] _2182;
    wire _2186;
    wire [2:0] _2187;
    wire _2196;
    wire [2:0] _2197;
    wire _2216;
    wire [2:0] _2217;
    reg [2:0] f_adjage3;
    wire _2041;
    wire [2:0] _2043;
    wire _2038;
    wire [2:0] _2040;
    wire _2044;
    wire [2:0] _2045;
    wire _2033;
    wire [2:0] _2035;
    wire _2030;
    wire [2:0] _2032;
    wire _2036;
    wire [2:0] _2037;
    wire _2046;
    wire [2:0] _2047;
    wire _2023;
    wire [2:0] _2025;
    wire _2020;
    wire [2:0] _2022;
    wire _2026;
    wire [2:0] _2027;
    wire _2015;
    wire [2:0] _2017;
    wire [7:0] _2010;
    wire [7:0] _2008;
    wire [1:0] _3947;
    wire _3949;
    wire _3950;
    wire [127:0] _3951;
    wire [127:0] _135;
    reg [127:0] f_shadow2;
    wire _3954;
    wire [127:0] _3955;
    wire [127:0] _3956;
    wire _3952;
    wire [127:0] _3957;
    wire [127:0] _136;
    reg [127:0] _1316;
    wire [7:0] _2007;
    wire _2005;
    wire _2006;
    wire [7:0] _2009;
    wire [7:0] _2011;
    wire _2012;
    wire [2:0] _2014;
    wire _2018;
    wire [2:0] _2019;
    wire _2028;
    wire [2:0] _2029;
    wire _2048;
    wire [2:0] _2049;
    reg [2:0] f_adjage2;
    wire _1874;
    wire [2:0] _1876;
    wire _1871;
    wire [2:0] _1873;
    wire _1877;
    wire [2:0] _1878;
    wire _1866;
    wire [2:0] _1868;
    wire _1863;
    wire [2:0] _1865;
    wire _1869;
    wire [2:0] _1870;
    wire _1879;
    wire [2:0] _1880;
    wire _1856;
    wire [2:0] _1858;
    wire _1853;
    wire [2:0] _1855;
    wire _1859;
    wire [2:0] _1860;
    wire _1848;
    wire [2:0] _1850;
    wire [7:0] _1843;
    wire [7:0] _1841;
    wire [1:0] _3958;
    wire _3960;
    wire _3961;
    wire [127:0] _3962;
    wire [127:0] _137;
    reg [127:0] f_shadow1;
    wire _3965;
    wire [127:0] _3966;
    wire [127:0] _3967;
    wire _3963;
    wire [127:0] _3968;
    wire [127:0] _138;
    reg [127:0] _1319;
    wire [7:0] _1840;
    wire _1838;
    wire _1839;
    wire [7:0] _1842;
    wire [7:0] _1844;
    wire _1845;
    wire [2:0] _1847;
    wire _1851;
    wire [2:0] _1852;
    wire _1861;
    wire [2:0] _1862;
    wire _1881;
    wire [2:0] _1882;
    reg [2:0] f_adjage1;
    wire [2:0] _1622;
    wire [2:0] _1619;
    wire _3970;
    wire [2:0] _3972;
    wire _3969;
    wire [2:0] _3973;
    wire [2:0] _139;
    reg [2:0] f_tage0;
    wire _1614;
    wire _1615;
    wire _1609;
    wire _1616;
    wire _1617;
    wire [2:0] _1620;
    wire _1606;
    wire _1607;
    wire _1605;
    wire _1608;
    wire [2:0] _1623;
    wire _1602;
    wire _1603;
    wire [2:0] _1624;
    wire _1600;
    wire [2:0] _1625;
    wire [2:0] _1596;
    wire [2:0] _1593;
    wire _3975;
    wire [2:0] _3977;
    wire _3974;
    wire [2:0] _3978;
    wire [2:0] _140;
    reg [2:0] f_tage1;
    wire _1588;
    wire _1589;
    wire _1583;
    wire _1590;
    wire _1591;
    wire [2:0] _1594;
    wire _1580;
    wire _1581;
    wire _1579;
    wire _1582;
    wire [2:0] _1597;
    wire _1576;
    wire _1577;
    wire [2:0] _1598;
    wire _1574;
    wire [2:0] _1599;
    wire _1626;
    wire [2:0] _1627;
    wire [2:0] _1568;
    wire [2:0] _1565;
    wire _3980;
    wire [2:0] _3982;
    wire _3979;
    wire [2:0] _3983;
    wire [2:0] _141;
    reg [2:0] f_tage2;
    wire _1560;
    wire _1561;
    wire _1555;
    wire _1562;
    wire _1563;
    wire [2:0] _1566;
    wire _1552;
    wire _1553;
    wire _1551;
    wire _1554;
    wire [2:0] _1569;
    wire _1548;
    wire _1549;
    wire [2:0] _1570;
    wire _1546;
    wire [2:0] _1571;
    wire [2:0] _1542;
    wire [2:0] _1539;
    wire _3985;
    wire [2:0] _3987;
    wire _3984;
    wire [2:0] _3988;
    wire [2:0] _142;
    reg [2:0] f_tage3;
    wire _1534;
    wire _1535;
    wire _1529;
    wire _1536;
    wire _1537;
    wire [2:0] _1540;
    wire _1526;
    wire _1527;
    wire _1525;
    wire _1528;
    wire [2:0] _1543;
    wire _1522;
    wire _1523;
    wire [2:0] _1544;
    wire _1520;
    wire [2:0] _1545;
    wire _1572;
    wire [2:0] _1573;
    wire _1628;
    wire [2:0] _1629;
    wire [2:0] _1512;
    wire [2:0] _1509;
    wire _3990;
    wire [2:0] _3992;
    wire _3989;
    wire [2:0] _3993;
    wire [2:0] _143;
    reg [2:0] f_tage4;
    wire _1504;
    wire _1505;
    wire _1499;
    wire _1506;
    wire _1507;
    wire [2:0] _1510;
    wire _1496;
    wire _1497;
    wire _1495;
    wire _1498;
    wire [2:0] _1513;
    wire _1492;
    wire _1493;
    wire [2:0] _1514;
    wire _1490;
    wire [2:0] _1515;
    wire [2:0] _1486;
    wire [2:0] _1483;
    wire _3995;
    wire [2:0] _3997;
    wire _3994;
    wire [2:0] _3998;
    wire [2:0] _144;
    reg [2:0] f_tage5;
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
    wire _1516;
    wire [2:0] _1517;
    wire [2:0] _1458;
    wire [2:0] _1455;
    wire _4000;
    wire [2:0] _4002;
    wire _3999;
    wire [2:0] _4003;
    wire [2:0] _145;
    reg [2:0] f_tage6;
    wire _1450;
    wire _1451;
    wire _1445;
    wire _1452;
    wire _1453;
    wire [2:0] _1456;
    wire _1442;
    wire _1443;
    wire _1441;
    wire _1444;
    wire [2:0] _1459;
    wire _1438;
    wire _1439;
    wire [2:0] _1460;
    wire _1436;
    wire [2:0] _1461;
    wire [2:0] _1432;
    wire [2:0] _1429;
    wire _4005;
    wire [2:0] _4007;
    wire _4004;
    wire [2:0] _4008;
    wire [2:0] _146;
    reg [2:0] f_tage7;
    wire _1410;
    wire _1411;
    wire _1405;
    wire _1412;
    wire _1427;
    wire [2:0] _1430;
    wire _1402;
    wire _1403;
    wire _1401;
    wire _1404;
    wire [2:0] _1433;
    wire _1398;
    wire _1399;
    wire [2:0] _1434;
    wire [7:0] _1394;
    wire [7:0] _1392;
    wire [63:0] _4015;
    wire [63:0] _4014;
    wire [63:0] _4016;
    wire [63:0] _4013;
    wire [127:0] _4017;
    wire _4011;
    wire [127:0] _4012;
    wire [127:0] _4018;
    wire _4009;
    wire [127:0] _4019;
    wire [127:0] _147;
    reg [127:0] _1322;
    wire [7:0] _1391;
    wire _1389;
    wire _1390;
    wire [7:0] _1393;
    wire [7:0] _1395;
    wire _1396;
    wire [2:0] _1435;
    wire _1462;
    wire [2:0] _1463;
    wire _1518;
    wire [2:0] _1519;
    wire _1630;
    wire [2:0] _1631;
    reg [2:0] f_adjage0;
    reg [2:0] _3935;
    wire [2:0] _3937;
    wire [15:0] _6307;
    wire [15:0] _6304;
    wire _6300;
    wire _6301;
    wire [8:0] _1424;
    wire _1425;
    wire [5:0] _1422;
    wire [5:0] _1421;
    wire _1423;
    wire [8:0] _1416;
    wire [8:0] _4020;
    wire [8:0] _4021;
    wire [8:0] _4023;
    wire [8:0] _148;
    reg [8:0] _1417;
    wire [2:0] _1418;
    wire _1420;
    wire [1:0] _1414;
    reg f_tick;
    wire _6302;
    wire [15:0] _6305;
    wire [2:0] _4077;
    wire [2:0] _4078;
    wire [2:0] _4080;
    wire [2:0] _4081;
    wire [2:0] _149;
    reg [2:0] f_pf_got;
    wire [1:0] _6292;
    wire _6294;
    wire _6281;
    wire _5245;
    wire _5246;
    wire _5240;
    wire _5234;
    wire _5235;
    wire _5211;
    wire _5212;
    wire _6277;
    wire _6275;
    wire _4199;
    wire _4194;
    wire _6257;
    wire _6258;
    wire _6259;
    wire [1:0] _6262;
    wire _6250;
    wire _6251;
    wire _6252;
    wire _6253;
    wire [1:0] _6255;
    wire [2:0] _6236;
    wire [2:0] _6233;
    wire _6229;
    wire _6227;
    wire _6228;
    wire _6230;
    wire [2:0] _6234;
    wire _6225;
    wire [2:0] _6237;
    wire _6238;
    wire [2:0] _6219;
    wire _6215;
    wire _6213;
    wire _6214;
    wire _6216;
    wire [2:0] _6220;
    wire _6211;
    wire [2:0] _6222;
    wire _6223;
    wire _6239;
    wire _6240;
    wire _6241;
    wire [5:0] _6206;
    wire _6207;
    wire _6205;
    wire _6208;
    wire [15:0] _6200;
    wire _6201;
    wire _6198;
    wire _6202;
    wire _6196;
    wire _6197;
    wire _6203;
    wire _6209;
    wire _6242;
    wire [1:0] _6244;
    wire [1:0] _6246;
    wire [1:0] _6192;
    wire _6186;
    wire [1:0] _6188;
    wire [1:0] _6190;
    wire [1:0] _6193;
    wire [1:0] _6195;
    wire _671;
    wire _668;
    wire [13:0] _659;
    wire [15:0] _660;
    wire [14:0] _656;
    wire [15:0] _657;
    wire [15:0] _661;
    wire [14:0] _653;
    wire [15:0] _654;
    wire _651;
    wire [15:0] _662;
    reg [15:0] _665;
    wire _666;
    wire _650;
    wire _667;
    wire _642;
    wire [17:0] _619;
    wire [18:0] _615;
    wire [18:0] _613;
    reg [18:0] _616;
    wire _617;
    wire _618;
    wire [18:0] _620;
    wire [17:0] _611;
    wire _609;
    wire _610;
    wire [18:0] _612;
    wire _621;
    wire [17:0] _606;
    wire _601;
    wire _600;
    wire _602;
    wire [16:0] _596;
    wire _589;
    wire [1:0] _590;
    wire [3:0] _591;
    wire [7:0] _592;
    wire [15:0] _593;
    wire [16:0] _594;
    wire [16:0] _587;
    wire [16:0] _595;
    wire _579;
    wire _6182;
    wire _6179;
    wire _6180;
    wire _6181;
    wire _645;
    wire _646;
    wire [15:0] _586;
    wire [15:0] _6165;
    wire [15:0] _6166;
    wire [15:0] _6167;
    wire [15:0] _6169;
    wire [15:0] _6171;
    wire _4113;
    wire [16:0] _4105;
    reg [16:0] _4108;
    wire [16:0] _4100;
    wire [16:0] _4099;
    wire [16:0] _4101;
    reg [16:0] _4104;
    wire [7:0] _151;
    wire [8:0] _4117;
    wire [7:0] _4119;
    wire [7:0] _4120;
    wire [7:0] _4121;
    wire [7:0] _4123;
    wire [7:0] _152;
    reg [7:0] _4090;
    wire [8:0] _4116;
    wire [8:0] _4118;
    wire _4124;
    wire _4125;
    wire _4126;
    wire _4128;
    wire _153;
    reg g_extra;
    wire [16:0] _4109;
    wire [16:0] _4095;
    wire _4110;
    wire _4093;
    wire _4092;
    wire _4094;
    wire _4111;
    wire _4114;
    wire _4091;
    wire _4115;
    wire [15:0] _6173;
    wire _4086;
    wire _6162;
    wire _6155;
    wire _2433;
    wire _2426;
    wire [2:0] _155;
    wire [2:0] _6144;
    wire [2:0] _6145;
    wire [2:0] _6140;
    wire _6136;
    wire _6134;
    wire _6135;
    wire _6137;
    wire [2:0] _6141;
    wire _6132;
    wire [2:0] _6146;
    wire [2:0] _6147;
    wire [2:0] _6126;
    wire [2:0] _6127;
    wire [2:0] _6122;
    wire _6118;
    wire _6116;
    wire _6117;
    wire _6119;
    wire [2:0] _6123;
    wire _6114;
    wire [2:0] _6128;
    wire [7:0] _4147;
    wire [7:0] _4148;
    wire [7:0] _156;
    reg [7:0] g_lim;
    wire [15:0] _1043;
    wire [15:0] _158;
    wire [3:0] _4139;
    wire [3:0] _160;
    wire _4140;
    wire [3:0] _4141;
    wire [7:0] _4143;
    wire [7:0] _4134;
    wire [7:0] _4144;
    wire [15:0] _4145;
    wire _4146;
    wire _4169;
    wire [5:0] _4155;
    wire _4156;
    wire [9:0] _4151;
    wire _4153;
    wire _4149;
    wire _162;
    wire _4150;
    wire _4154;
    wire _4157;
    wire _4159;
    wire _4160;
    wire _4161;
    wire _4162;
    wire _4163;
    wire _4165;
    wire _4167;
    wire _163;
    reg g_len_cap;
    wire _4170;
    wire _4172;
    wire _164;
    reg g_len_known;
    wire [15:0] _1044;
    wire [15:0] _6106;
    wire [15:0] _6107;
    wire [15:0] _6108;
    wire _6081;
    wire _5001;
    wire _5000;
    wire _4999;
    wire _4998;
    wire _4997;
    wire _4996;
    wire _4995;
    wire _4991;
    wire _4990;
    wire _4989;
    wire _4988;
    wire _4987;
    wire _4986;
    wire _4985;
    wire _4206;
    wire _4208;
    wire _4210;
    wire _165;
    reg _4198;
    wire [7:0] _4214;
    wire [7:0] _166;
    reg [7:0] _4213;
    wire [7:0] _167;
    wire _4978;
    wire _4979;
    wire [7:0] _4980;
    wire _168;
    wire _2431;
    wire [5:0] _5982;
    wire [5:0] _5980;
    wire [5:0] _5983;
    wire [5:0] _1115;
    wire _1116;
    wire _4239;
    wire _4236;
    wire _170;
    wire _4237;
    wire _5976;
    wire _1226;
    wire _1227;
    wire _1220;
    wire [2:0] _1214;
    wire _1209;
    wire g_tx_bit;
    wire _1210;
    wire _1211;
    wire _1212;
    wire [2:0] _1215;
    wire _1217;
    wire _1218;
    wire _1183;
    wire _1219;
    wire _1221;
    reg _1224;
    wire _1176;
    wire [5:0] _1167;
    wire _1168;
    wire _1169;
    wire [9:0] _1163;
    wire _1165;
    wire _1166;
    wire _1170;
    wire _5964;
    wire _5965;
    wire _5966;
    wire [1:0] _5969;
    wire _5957;
    wire _5958;
    wire _5959;
    wire _5960;
    wire [1:0] _5962;
    wire [2:0] _5943;
    wire [2:0] _5940;
    wire _5936;
    wire _5934;
    wire _5935;
    wire _5937;
    wire [2:0] _5941;
    wire _5932;
    wire [2:0] _5944;
    wire _5945;
    wire [2:0] _5926;
    wire _5922;
    wire _5920;
    wire _5921;
    wire _5923;
    wire [2:0] _5927;
    wire _5918;
    wire [2:0] _5929;
    wire _5930;
    wire _5946;
    wire _5947;
    wire _5948;
    wire _5914;
    wire _5912;
    wire _5915;
    wire [15:0] _5907;
    wire _5908;
    wire _5905;
    wire _5909;
    wire _5903;
    wire _5904;
    wire _5910;
    wire _5916;
    wire _5949;
    wire [1:0] _5951;
    wire [1:0] _5953;
    wire [1:0] _5899;
    wire _5893;
    wire [1:0] _5895;
    wire [1:0] _5897;
    wire [1:0] _5900;
    wire _4461;
    wire _4462;
    wire _171;
    reg _4217;
    wire _4474;
    wire _4472;
    wire _4473;
    reg _4475;
    wire _4476;
    wire _4477;
    wire _4469;
    wire _4466;
    wire _4463;
    wire _4464;
    wire _4467;
    wire _4468;
    wire _4470;
    wire _4478;
    wire _4480;
    wire _4482;
    wire _4484;
    wire _4486;
    wire _172;
    reg f_lane1_out;
    wire _958;
    wire _959;
    wire _922;
    wire _919;
    wire [13:0] _910;
    wire [15:0] _911;
    wire [14:0] _907;
    wire [15:0] _908;
    wire [15:0] _912;
    wire [14:0] _904;
    wire [15:0] _905;
    wire _902;
    wire [15:0] _913;
    reg [15:0] _916;
    wire _917;
    wire _901;
    wire _918;
    wire _893;
    wire [17:0] _870;
    wire [18:0] _864;
    reg [18:0] _867;
    wire _868;
    wire _869;
    wire [18:0] _871;
    wire [17:0] _862;
    wire _860;
    wire _861;
    wire [18:0] _863;
    wire _872;
    wire [17:0] _857;
    wire _852;
    wire _851;
    wire _853;
    wire [16:0] _847;
    wire _840;
    wire [1:0] _841;
    wire [3:0] _842;
    wire [7:0] _843;
    wire [15:0] _844;
    wire [16:0] _845;
    wire [16:0] _838;
    wire [16:0] _846;
    wire _831;
    wire _5889;
    wire _5886;
    wire _5887;
    wire _5888;
    wire _896;
    wire _897;
    wire [15:0] _837;
    wire [15:0] _5872;
    wire [15:0] _5873;
    wire [15:0] _5874;
    wire [15:0] _5876;
    wire [15:0] _5878;
    wire _4518;
    wire [16:0] _4510;
    reg [16:0] _4513;
    wire [16:0] _4504;
    wire [16:0] _4506;
    reg [16:0] _4509;
    wire [7:0] _174;
    wire [8:0] _4522;
    wire [7:0] _4524;
    wire [7:0] _4525;
    wire [7:0] _4526;
    wire [7:0] _4528;
    wire [7:0] _175;
    reg [7:0] _4495;
    wire [8:0] _4521;
    wire [8:0] _4523;
    wire _4529;
    wire _4530;
    wire _4531;
    wire _4533;
    wire _176;
    reg g_extra_0;
    wire [16:0] _4514;
    wire [16:0] _4500;
    wire _4515;
    wire _4498;
    wire _4497;
    wire _4499;
    wire _4516;
    wire _4519;
    wire _4496;
    wire _4520;
    wire [15:0] _5880;
    wire _4491;
    wire _5869;
    wire _5862;
    wire _2449;
    wire _2442;
    wire [2:0] _178;
    wire [2:0] _5851;
    wire [2:0] _5852;
    wire [2:0] _5847;
    wire _5843;
    wire _5841;
    wire _5842;
    wire _5844;
    wire [2:0] _5848;
    wire _5839;
    wire [2:0] _5853;
    wire [2:0] _5854;
    wire [2:0] _5833;
    wire [2:0] _5834;
    wire [2:0] _5829;
    wire _5825;
    wire _5823;
    wire _5824;
    wire _5826;
    wire [2:0] _5830;
    wire _5821;
    wire [2:0] _5835;
    wire [7:0] _4552;
    wire [7:0] _4553;
    wire [7:0] _179;
    reg [7:0] g_lim_0;
    wire [15:0] _1159;
    wire [15:0] _181;
    wire [3:0] _4544;
    wire [3:0] _183;
    wire _4545;
    wire [3:0] _4546;
    wire [7:0] _4548;
    wire [5:0] _185;
    wire [7:0] _4539;
    wire [7:0] _4549;
    wire [15:0] _4550;
    wire _4551;
    wire _4574;
    wire [5:0] _4560;
    wire _4561;
    wire [9:0] _4556;
    wire _4558;
    wire _4554;
    wire _187;
    wire _4555;
    wire _4559;
    wire _4562;
    wire _4564;
    wire _4565;
    wire _4566;
    wire _4567;
    wire _4568;
    wire _4570;
    wire _4572;
    wire _188;
    reg g_len_cap_0;
    wire _4575;
    wire _4577;
    wire _189;
    reg g_len_known_0;
    wire [15:0] _1160;
    wire [15:0] _5813;
    wire [15:0] _5814;
    wire [15:0] _5815;
    wire _5788;
    wire _4457;
    wire _4456;
    wire _4455;
    wire _4454;
    wire _4453;
    wire _4452;
    wire _4451;
    wire _4447;
    wire _4446;
    wire _4445;
    wire _4444;
    wire _4443;
    wire _4442;
    wire _4441;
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
    wire [7:0] _485;
    wire [7:0] _484;
    wire _5475;
    wire _5476;
    wire [7:0] _5474;
    reg [7:0] _5477[0:255];
    wire [7:0] _5478;
    reg [7:0] _5481;
    wire _5467;
    wire _5468;
    wire [7:0] _5466;
    reg [7:0] _5469[0:255];
    wire [7:0] _5470;
    reg [7:0] _5473;
    wire _5459;
    wire _5460;
    wire [7:0] _5458;
    reg [7:0] _5461[0:255];
    wire [7:0] _5462;
    reg [7:0] _5465;
    wire _5451;
    wire _5452;
    wire [7:0] _5450;
    reg [7:0] _5453[0:255];
    wire [7:0] _5454;
    reg [7:0] _5457;
    wire _5443;
    wire _5444;
    wire [7:0] _5442;
    reg [7:0] _5445[0:255];
    wire [7:0] _5446;
    reg [7:0] _5449;
    wire _5435;
    wire _5436;
    wire [7:0] _5434;
    reg [7:0] _5437[0:255];
    wire [7:0] _5438;
    reg [7:0] _5441;
    wire _5427;
    wire _5428;
    wire [7:0] _5426;
    reg [7:0] _5429[0:255];
    wire [7:0] _5430;
    reg [7:0] _5433;
    wire _5419;
    wire _5420;
    wire [7:0] _5418;
    reg [7:0] _5421[0:255];
    wire [7:0] _5422;
    reg [7:0] _5425;
    wire _5411;
    wire _5412;
    wire [7:0] _5410;
    reg [7:0] _5413[0:255];
    wire [7:0] _5414;
    reg [7:0] _5417;
    wire _5403;
    wire _5404;
    wire [7:0] _5402;
    reg [7:0] _5405[0:255];
    wire [7:0] _5406;
    reg [7:0] _5409;
    wire _5395;
    wire _5396;
    wire [7:0] _5394;
    reg [7:0] _5397[0:255];
    wire [7:0] _5398;
    reg [7:0] _5401;
    wire _5387;
    wire _5388;
    wire [7:0] _5386;
    reg [7:0] _5389[0:255];
    wire [7:0] _5390;
    reg [7:0] _5393;
    wire _5379;
    wire _5380;
    wire [7:0] _5378;
    reg [7:0] _5381[0:255];
    wire [7:0] _5382;
    reg [7:0] _5385;
    wire _5371;
    wire _5372;
    wire [7:0] _5370;
    reg [7:0] _5373[0:255];
    wire [7:0] _5374;
    reg [7:0] _5377;
    wire _5363;
    wire _5364;
    wire [7:0] _5362;
    reg [7:0] _5365[0:255];
    wire [7:0] _5366;
    reg [7:0] _5369;
    wire _5350;
    wire _5358;
    wire _5349;
    wire _5359;
    wire _5360;
    wire [3:0] _5337;
    wire _5339;
    wire [3:0] _5334;
    wire _5336;
    wire [3:0] _5332;
    wire [3:0] _5331;
    wire _5333;
    wire [3:0] _5329;
    wire [3:0] _5328;
    wire _5330;
    wire [3:0] _5326;
    wire [3:0] _5325;
    wire _5327;
    wire [3:0] _5323;
    wire [3:0] _5322;
    wire _5324;
    wire [3:0] _5320;
    wire [3:0] _5319;
    wire _5321;
    wire [3:0] _5317;
    wire [3:0] _5316;
    wire _5318;
    wire [3:0] _5313;
    wire _5315;
    wire [3:0] _5311;
    wire [3:0] _5310;
    wire _5312;
    wire [3:0] _5308;
    wire [3:0] _5307;
    wire _5309;
    wire [3:0] _5305;
    wire [3:0] _5304;
    wire _5306;
    wire [3:0] _5302;
    wire [3:0] _5301;
    wire _5303;
    wire [3:0] _5299;
    wire [3:0] _5298;
    wire _5300;
    wire [3:0] _5296;
    wire [3:0] _5295;
    wire _5297;
    wire [3:0] _5293;
    wire [3:0] _5292;
    wire _5294;
    wire [15:0] _5340;
    wire [15:0] _5342;
    wire _5343;
    wire _5291;
    wire _5344;
    wire [127:0] _191;
    wire [7:0] _193;
    wire [7:0] _4585;
    wire [7:0] _194;
    reg [7:0] _4584;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4589;
    wire [7:0] _196;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4596;
    wire [7:0] _198;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5284;
    wire [15:0] _5285;
    wire [31:0] _5286;
    wire [63:0] _5287;
    wire [127:0] _5288;
    wire [127:0] _5289;
    wire [7:0] _5290;
    reg [7:0] _5345[0:255];
    wire [1:0] _5278;
    wire [1:0] _5277;
    wire [1:0] _5279;
    wire [2:0] f_beat;
    wire [1:0] _5281;
    wire [7:0] _5282;
    wire [12:0] _4599;
    wire [12:0] _4600;
    wire [12:0] _4598;
    wire [12:0] _4601;
    wire [12:0] _199;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5275;
    wire [7:0] _201;
    wire [1:0] _5271;
    wire [5:0] _4068;
    wire [5:0] _4067;
    wire [5:0] _4069;
    wire _4065;
    wire _4064;
    wire _4066;
    wire [5:0] _4070;
    wire [5:0] _4061;
    wire [5:0] _4060;
    wire [5:0] _4062;
    wire _4058;
    wire _4057;
    wire _4059;
    wire [5:0] _4063;
    wire _2253;
    wire _2252;
    wire _2254;
    wire _2255;
    wire _2256;
    wire [3:0] _2250;
    reg _2257;
    wire _2258;
    wire [5:0] _4043;
    wire _4044;
    wire _4045;
    wire f_valid3;
    wire _4046;
    wire _4055;
    wire _2085;
    wire _2084;
    wire _2086;
    wire _2087;
    wire _2088;
    wire [3:0] _2082;
    reg _2089;
    wire _2090;
    wire [5:0] _4038;
    wire _4039;
    wire _4040;
    wire f_valid2;
    wire _4041;
    wire _4053;
    wire _1918;
    wire _1917;
    wire _1919;
    wire _1920;
    wire _1921;
    wire [3:0] _1915;
    reg _1922;
    wire _1923;
    wire [5:0] _4033;
    wire _4034;
    wire _4035;
    wire _4036;
    wire _4051;
    wire _4605;
    wire _4603;
    wire _4606;
    wire _4608;
    wire _4610;
    wire _202;
    reg _1018;
    wire [7:0] _4900;
    wire _4901;
    wire [7:0] _4866;
    wire [7:0] _4867;
    wire [15:0] _4868;
    wire [15:0] _4862;
    wire [14:0] _4860;
    wire [15:0] _4861;
    wire [15:0] _4863;
    wire [14:0] _4857;
    wire [15:0] _4858;
    wire [14:0] _4850;
    wire [15:0] _4851;
    wire [15:0] _4853;
    wire [14:0] _4847;
    wire [15:0] _4848;
    wire [14:0] _4840;
    wire [15:0] _4841;
    wire [15:0] _4843;
    wire [14:0] _4837;
    wire [15:0] _4838;
    wire [14:0] _4830;
    wire [15:0] _4831;
    wire [15:0] _4833;
    wire [14:0] _4827;
    wire [15:0] _4828;
    wire [14:0] _4820;
    wire [15:0] _4821;
    wire [15:0] _4823;
    wire [14:0] _4817;
    wire [15:0] _4818;
    wire [14:0] _4810;
    wire [15:0] _4811;
    wire [15:0] _4813;
    wire [14:0] _4807;
    wire [15:0] _4808;
    wire [14:0] _4800;
    wire [15:0] _4801;
    wire [15:0] _4803;
    wire [14:0] _4797;
    wire [15:0] _4798;
    wire [14:0] _4790;
    wire [15:0] _4791;
    wire [15:0] _4793;
    wire [14:0] _4787;
    wire [15:0] _4788;
    wire [15:0] _4783;
    wire [15:0] _4784;
    wire _4785;
    wire [15:0] _4794;
    wire _4795;
    wire [15:0] _4804;
    wire _4805;
    wire [15:0] _4814;
    wire _4815;
    wire [15:0] _4824;
    wire _4825;
    wire [15:0] _4834;
    wire _4835;
    wire [15:0] _4844;
    wire _4845;
    wire [15:0] _4854;
    wire _4855;
    wire [15:0] _4864;
    wire [7:0] _4778;
    wire [6:0] _4775;
    wire [7:0] _4777;
    wire [7:0] _4779;
    wire [6:0] _4772;
    wire [7:0] _4774;
    wire [6:0] _4765;
    wire [7:0] _4767;
    wire [7:0] _4769;
    wire [6:0] _4762;
    wire [7:0] _4764;
    wire [6:0] _4755;
    wire [7:0] _4757;
    wire [7:0] _4759;
    wire [6:0] _4752;
    wire [7:0] _4754;
    wire [6:0] _4745;
    wire [7:0] _4747;
    wire [7:0] _4749;
    wire [6:0] _4742;
    wire [7:0] _4744;
    wire [6:0] _4735;
    wire [7:0] _4737;
    wire [7:0] _4739;
    wire [6:0] _4732;
    wire [7:0] _4734;
    wire [6:0] _4725;
    wire [7:0] _4727;
    wire [7:0] _4729;
    wire [6:0] _4722;
    wire [7:0] _4724;
    wire [6:0] _4715;
    wire [7:0] _4717;
    wire [7:0] _4719;
    wire [6:0] _4712;
    wire [7:0] _4714;
    wire [6:0] _4705;
    wire [7:0] _4707;
    wire [7:0] _4709;
    wire [6:0] _4702;
    wire [7:0] _4704;
    reg [7:0] _4698;
    wire _4632;
    wire [7:0] _4699;
    wire [7:0] _4631;
    wire [7:0] _4700;
    wire _4701;
    wire [7:0] _4710;
    wire _4711;
    wire [7:0] _4720;
    wire _4721;
    wire [7:0] _4730;
    wire _4731;
    wire [7:0] _4740;
    wire _4741;
    wire [7:0] _4750;
    wire _4751;
    wire [7:0] _4760;
    wire _4761;
    wire [7:0] _4770;
    wire _4771;
    wire [7:0] _4780;
    wire [15:0] _4781;
    wire _4625;
    wire [15:0] _4628;
    wire _4872;
    wire [15:0] _4874;
    wire [15:0] _4870;
    wire [15:0] _4875;
    wire [15:0] _203;
    reg [15:0] _463;
    wire _4891;
    wire _4887;
    wire _4885;
    wire _4886;
    wire _4888;
    wire _4883;
    wire _4889;
    wire _4893;
    wire _4895;
    wire _204;
    reg _4623;
    wire [15:0] _4629;
    reg [15:0] _4869;
    wire _4899;
    wire _4897;
    wire _4902;
    wire _4616;
    reg _4619;
    wire _4615;
    wire _4620;
    wire _4903;
    wire [1:0] _4611;
    wire _4613;
    wire _4614;
    wire _4905;
    wire _205;
    reg _1709;
    wire [15:0] _4908;
    wire [15:0] _4909;
    wire [15:0] _4910;
    wire [15:0] _4912;
    wire [15:0] _206;
    reg [15:0] g_sr;
    wire [14:0] _4906;
    wire [15:0] _4907;
    wire [15:0] _4914;
    wire [15:0] _4915;
    wire _4917;
    wire _4913;
    wire _4918;
    wire _4920;
    wire _4921;
    wire _4922;
    wire _4923;
    wire _4925;
    wire _4927;
    wire _207;
    reg _1015;
    wire [2:0] _209;
    wire [1:0] _1703;
    wire _1705;
    wire _1706;
    wire _1710;
    wire [15:0] _211;
    wire [15:0] _213;
    wire [15:0] _4960;
    wire [15:0] _4961;
    wire [15:0] _4962;
    wire _4964;
    wire _4935;
    wire _4936;
    wire _4938;
    wire _4939;
    wire _4940;
    wire _4941;
    wire _4943;
    wire _214;
    reg g_crc_bad;
    wire _4937;
    wire _4954;
    wire _4953;
    wire _4955;
    wire _4956;
    wire _4957;
    wire _4958;
    wire _4959;
    wire _4947;
    wire _4945;
    wire _4944;
    wire _4946;
    wire _4948;
    wire _215;
    reg g_resid_chk;
    wire _4965;
    wire _4967;
    wire _4969;
    wire _216;
    reg _1012;
    wire _5034;
    wire _5005;
    wire _5006;
    wire _217;
    reg _4972;
    wire _5018;
    wire _5016;
    wire _5017;
    reg _5019;
    wire _5020;
    wire _5021;
    wire _5013;
    wire _5010;
    wire _5007;
    wire _5008;
    wire _5011;
    wire _5012;
    wire _5014;
    wire _5022;
    wire _5024;
    wire _5026;
    wire _5028;
    wire _5030;
    wire _218;
    reg f_lane0_out;
    wire _707;
    wire _708;
    wire _701;
    wire _702;
    wire _698;
    wire _220;
    wire _695;
    wire _696;
    wire _697;
    wire _699;
    wire _703;
    wire _704;
    wire _709;
    wire _5032;
    wire _5035;
    wire _5037;
    wire _5039;
    wire _221;
    reg _1028;
    wire [15:0] _5042;
    wire [15:0] _5043;
    wire [15:0] _5044;
    wire [15:0] _5046;
    wire [15:0] _222;
    reg [15:0] g_sr_0;
    wire [14:0] _5040;
    wire [15:0] _5041;
    wire [15:0] _5048;
    wire [15:0] _5049;
    wire _5051;
    wire _5047;
    wire _5052;
    wire _5054;
    wire _5055;
    wire _5056;
    wire _5057;
    wire _5059;
    wire _5061;
    wire _223;
    reg _1025;
    wire [15:0] _225;
    wire [15:0] _227;
    wire [15:0] _5094;
    wire [15:0] _5095;
    wire [15:0] _5096;
    wire _5098;
    wire _5069;
    wire _5070;
    wire _5072;
    wire _5073;
    wire _5074;
    wire _5075;
    wire _5077;
    wire _228;
    reg g_crc_bad_0;
    wire _5071;
    wire _5088;
    wire _5087;
    wire _5089;
    wire _5090;
    wire _5091;
    wire _5092;
    wire _5093;
    wire _5081;
    wire _5079;
    wire _5078;
    wire _5080;
    wire _5082;
    wire _229;
    reg g_resid_chk_0;
    wire _5099;
    wire _5101;
    wire _5103;
    wire _230;
    reg _1022;
    wire [6:0] _232;
    wire [6:0] _1701;
    wire _1702;
    wire _1699;
    wire _1697;
    wire _1695;
    wire _1693;
    wire _1691;
    wire _1689;
    wire _1687;
    wire _1686;
    wire _1688;
    wire _1690;
    wire _1692;
    wire _1694;
    wire _1696;
    wire _1698;
    wire f_flag6;
    wire [5:0] _5141;
    wire [5:0] _5139;
    wire [5:0] _5142;
    wire [5:0] _5135;
    wire [5:0] _5136;
    wire _5131;
    wire _5125;
    wire _5126;
    wire _5114;
    wire _5113;
    wire _5115;
    wire _5108;
    wire _5109;
    wire _5116;
    wire _5105;
    wire _5104;
    wire _5106;
    wire _5107;
    wire _5118;
    wire _233;
    reg _5112;
    wire _5127;
    wire _5124;
    wire _5128;
    wire _5121;
    wire _5122;
    wire _4878;
    wire _4876;
    wire _4877;
    wire _4879;
    reg _4882;
    wire _5119;
    wire _5120;
    wire _5123;
    wire _5129;
    wire _234;
    wire _5132;
    wire _5130;
    wire _5133;
    wire [5:0] _5144;
    reg [5:0] _5147;
    wire [5:0] f_rx_rc;
    wire _3384;
    wire _3401;
    wire _237;
    wire _3402;
    wire _3387;
    wire _3385;
    wire _5154;
    wire _5150;
    wire _5148;
    wire _5149;
    wire _5151;
    wire _5155;
    wire f_rx_push;
    wire _3386;
    wire _3388;
    wire _5137;
    wire [5:0] _5143;
    wire [5:0] _5156;
    reg [5:0] _5159;
    wire [5:0] f_rx_used;
    wire _1114;
    wire _1683;
    wire [6:0] _5179;
    wire [7:0] _5180;
    wire [3:0] _5175;
    wire [7:0] _5176;
    wire [5:0] _5172;
    wire [7:0] _5173;
    wire [6:0] _5169;
    wire [7:0] _5170;
    wire [1:0] _3664;
    wire _3662;
    wire [1:0] _3665;
    reg [7:0] _5178;
    wire [7:0] _5181;
    wire _5167;
    wire _5166;
    wire _5165;
    wire _5164;
    wire _5163;
    wire _5162;
    wire _5161;
    wire _5160;
    wire [7:0] _5168;
    wire [7:0] _4695;
    reg [7:0] _5182;
    wire [7:0] _5183;
    wire [7:0] _240;
    reg [7:0] f_tx_sr;
    wire _1679;
    wire [7:0] _242;
    wire [7:0] _5196;
    wire [7:0] _244;
    wire _246;
    wire [7:0] _5197;
    wire [7:0] _5194;
    wire [1:0] _5190;
    wire [1:0] _5189;
    wire [1:0] _5191;
    wire [1:0] _5187;
    wire [1:0] _5186;
    wire [1:0] _5185;
    wire [1:0] _5184;
    reg [1:0] _5188;
    wire [1:0] _5192;
    reg [7:0] _5198;
    wire [7:0] _5199;
    wire [7:0] _247;
    reg [7:0] _466;
    wire _1675;
    wire f_tx_head_mark;
    wire _5206;
    wire _5208;
    wire _5203;
    wire _5201;
    wire _5204;
    wire _5205;
    wire _5209;
    wire _248;
    reg f_tx_last;
    wire _1667;
    wire _1666;
    wire _1668;
    wire _1672;
    wire _1673;
    wire [3:0] _1664;
    reg _1711;
    wire _1712;
    wire _4050;
    wire _4052;
    wire _4054;
    wire _4056;
    wire [5:0] _4071;
    wire [5:0] _5210;
    wire [5:0] _249;
    reg [5:0] f_pf_loc;
    wire [7:0] _5272;
    wire [7:0] _5270;
    wire [7:0] _5273;
    wire [7:0] _5274;
    wire [7:0] _5276;
    wire [7:0] _5283;
    wire [7:0] _5346;
    reg [7:0] _5361;
    wire [127:0] _5482;
    wire [127:0] _250;
    wire [7:0] _483;
    reg [11:0] _5268;
    wire [11:0] _5265;
    wire [11:0] _5483;
    wire [11:0] _5484;
    wire [11:0] _251;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5266;
    wire [11:0] _5259;
    wire [11:0] _5485;
    wire [11:0] _5486;
    wire [11:0] _252;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5260;
    wire _4580;
    wire [11:0] _254;
    wire [12:0] _2510;
    wire _2513;
    wire _2514;
    wire _5490;
    wire _5491;
    wire _255;
    reg _476;
    wire _5497;
    wire _5498;
    wire _257;
    wire _5492;
    wire _258;
    reg _5489;
    wire _5494;
    wire _5354;
    wire _5355;
    wire _5351;
    wire _5352;
    wire _5353;
    wire _5356;
    wire f_pkt_gh;
    wire _5495;
    wire _5499;
    wire _5501;
    wire _5503;
    wire _5505;
    wire _259;
    reg _5239;
    wire _5506;
    wire _260;
    wire _2515;
    wire _2516;
    wire _4578;
    wire _262;
    wire _4579;
    wire _4581;
    wire [11:0] _5507;
    wire [11:0] _263;
    reg [11:0] _5255;
    wire [11:0] _5261;
    wire [11:0] _5267;
    wire [11:0] _5269;
    wire [3:0] _5508;
    wire [3:0] _264;
    reg [3:0] _482;
    reg [7:0] _499;
    wire _5232;
    wire _5233;
    wire _2608;
    wire _2609;
    wire [12:0] _2603;
    wire [11:0] _266;
    wire [12:0] _2602;
    wire [12:0] f_pkt_addr1;
    wire _2605;
    wire _2606;
    wire [11:0] _268;
    wire [11:0] _5521;
    wire [11:0] _5522;
    wire [11:0] _5519;
    wire _5517;
    wire [11:0] _5520;
    wire _2597;
    wire f_pkt_wr1;
    wire _5510;
    wire _5512;
    wire _5514;
    wire _269;
    reg f_pkt_wv1;
    wire _2573;
    wire _2599;
    wire _2568;
    wire f_pkt_push1;
    wire _2600;
    wire f_pkt_acc1;
    wire [11:0] _5523;
    wire [11:0] _5525;
    wire [11:0] _270;
    reg [11:0] _469;
    wire _2601;
    wire _2607;
    wire _2610;
    wire _5229;
    wire _5224;
    wire _2470;
    wire _5533;
    wire _5535;
    wire _271;
    reg _5218;
    wire _5214;
    wire _5215;
    wire _5219;
    wire _5220;
    wire _5225;
    wire _5230;
    wire f_pkt_tx_req1;
    wire _5251;
    wire _5559;
    wire [6:0] _457;
    wire _5539;
    wire [6:0] _273;
    wire _5537;
    wire _5540;
    wire [6:0] _5542;
    wire [6:0] _5543;
    wire [6:0] _274;
    reg [6:0] _460;
    wire [12:0] _2512;
    wire _2632;
    wire _2633;
    wire [12:0] _2627;
    wire [11:0] _276;
    wire [12:0] _2626;
    wire [12:0] f_pkt_addr0;
    wire _2629;
    wire _2630;
    wire [11:0] _278;
    wire [11:0] _5549;
    wire [11:0] _5546;
    wire _5544;
    wire [11:0] _5547;
    wire [11:0] _5550;
    wire [11:0] _5552;
    wire [11:0] _279;
    reg [11:0] _472;
    wire _2625;
    wire _2631;
    wire _2634;
    wire [1:0] _5555;
    wire [1:0] _5557;
    wire [1:0] _280;
    reg [1:0] _2595;
    wire _2621;
    wire _2591;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2619;
    wire _2623;
    wire _2614;
    wire f_pkt_push0;
    wire _2624;
    wire f_pkt_acc0;
    wire _5561;
    wire _5563;
    wire _281;
    reg f_pkt_wv0;
    wire _4202;
    wire _4203;
    wire _5248;
    wire _5249;
    wire _5250;
    wire f_pkt_g1;
    wire _5564;
    wire _5566;
    wire _5568;
    wire _282;
    reg _5228;
    wire [7:0] _5572;
    wire [7:0] _283;
    reg [7:0] _5571;
    wire [7:0] _284;
    wire _4431;
    wire _4432;
    reg [8:0] _4433;
    wire _4425;
    wire _4426;
    reg [8:0] _4427;
    wire _4419;
    wire _4420;
    reg [8:0] _4421;
    wire _4413;
    wire _4414;
    reg [8:0] _4415;
    wire _4407;
    wire _4408;
    reg [8:0] _4409;
    wire _4401;
    wire _4402;
    reg [8:0] _4403;
    wire _4395;
    wire _4396;
    reg [8:0] _4397;
    wire _4389;
    wire _4390;
    reg [8:0] _4391;
    wire _4383;
    wire _4384;
    reg [8:0] _4385;
    wire _4377;
    wire _4378;
    reg [8:0] _4379;
    wire _4371;
    wire _4372;
    reg [8:0] _4373;
    wire _4365;
    wire _4366;
    reg [8:0] _4367;
    wire _4359;
    wire _4360;
    reg [8:0] _4361;
    wire _4353;
    wire _4354;
    reg [8:0] _4355;
    wire _4347;
    wire _4348;
    reg [8:0] _4349;
    wire _4341;
    wire _4342;
    reg [8:0] _4343;
    wire _4335;
    wire _4336;
    reg [8:0] _4337;
    wire _4329;
    wire _4330;
    reg [8:0] _4331;
    wire _4323;
    wire _4324;
    reg [8:0] _4325;
    wire _4317;
    wire _4318;
    reg [8:0] _4319;
    wire _4311;
    wire _4312;
    reg [8:0] _4313;
    wire _4305;
    wire _4306;
    reg [8:0] _4307;
    wire _4299;
    wire _4300;
    reg [8:0] _4301;
    wire _4293;
    wire _4294;
    reg [8:0] _4295;
    wire _4287;
    wire _4288;
    reg [8:0] _4289;
    wire _4281;
    wire _4282;
    reg [8:0] _4283;
    wire _4275;
    wire _4276;
    reg [8:0] _4277;
    wire _4269;
    wire _4270;
    reg [8:0] _4271;
    wire _4263;
    wire _4264;
    reg [8:0] _4265;
    wire _4257;
    wire _4258;
    reg [8:0] _4259;
    wire _4251;
    wire _4252;
    reg [8:0] _4253;
    wire [4:0] _5574;
    wire [4:0] _5575;
    wire [4:0] _285;
    reg [4:0] _4243;
    wire _4245;
    wire _4246;
    wire _5582;
    wire [7:0] _5583;
    wire [7:0] _5581;
    wire [7:0] _5584;
    wire [7:0] _286;
    reg [7:0] _5580;
    wire [7:0] _5685;
    wire [7:0] _5592;
    wire [7:0] _5590;
    wire [7:0] _5593;
    wire [7:0] _5594;
    wire [7:0] _287;
    reg [7:0] _5589;
    wire _4685;
    wire [7:0] _4687;
    wire _4683;
    wire [7:0] _4684;
    wire [7:0] _4688;
    wire [1:0] _4678;
    wire [7:0] _4680;
    wire [1:0] _4676;
    wire [7:0] _4677;
    wire [7:0] _4681;
    wire [2:0] _4671;
    wire [7:0] _4673;
    wire [2:0] _4669;
    wire [7:0] _4670;
    wire [7:0] _4674;
    wire [3:0] _4664;
    wire [7:0] _4666;
    wire [3:0] _4662;
    wire [7:0] _4663;
    wire [7:0] _4667;
    wire [4:0] _4657;
    wire [7:0] _4659;
    wire [4:0] _4655;
    wire [7:0] _4656;
    wire [7:0] _4660;
    wire [5:0] _4650;
    wire [7:0] _4652;
    wire [5:0] _4648;
    wire [7:0] _4649;
    wire [7:0] _4653;
    wire [6:0] _4643;
    wire [7:0] _4645;
    wire [6:0] _4641;
    wire [7:0] _4642;
    wire [7:0] _4646;
    wire _5598;
    wire _5600;
    wire _5596;
    wire _5602;
    wire _5603;
    wire _288;
    reg f_rx_msb;
    wire [7:0] _4639;
    wire [2:0] _4634;
    wire [2:0] _4635;
    reg [7:0] _4689;
    wire [3:0] _5647;
    wire [3:0] _5646;
    wire [7:0] _5648;
    wire [1:0] _5644;
    wire [5:0] _5643;
    wire [7:0] _5645;
    wire _5641;
    wire [6:0] _5640;
    wire [7:0] _5642;
    reg [7:0] _5649;
    wire [3:0] _5637;
    wire [3:0] _5636;
    wire [7:0] _5638;
    wire [5:0] _5634;
    wire [1:0] _5633;
    wire [7:0] _5635;
    wire [6:0] _5631;
    reg [7:0] _5628;
    wire [3:0] _5621;
    wire [7:0] _5622;
    wire [5:0] _5617;
    wire [7:0] _5618;
    wire [6:0] _5613;
    wire [7:0] _5614;
    wire _5611;
    wire [7:0] _5615;
    wire _5610;
    wire [7:0] _5619;
    wire _5609;
    wire [7:0] _5623;
    wire [7:0] _5629;
    wire _5630;
    wire [7:0] _5632;
    reg [7:0] _5639;
    reg [7:0] _5650;
    wire [7:0] _5651;
    wire [7:0] _289;
    reg [7:0] f_rx_sr;
    wire [7:0] _4690;
    reg [7:0] f_eng_d;
    wire _5591;
    wire _5680;
    wire _5585;
    wire _5586;
    wire _5678;
    wire [3:0] _5667;
    wire [1:0] _5607;
    wire [4:0] _291;
    wire [2:0] _5604;
    wire _5605;
    wire [1:0] _5608;
    reg [4:0] _5664;
    wire [4:0] _5659;
    wire [4:0] _5665;
    wire _5666;
    wire [3:0] _5669;
    wire _5655;
    wire [3:0] _5657;
    wire _5653;
    wire [3:0] _5670;
    wire _5652;
    wire [3:0] _5671;
    wire [3:0] _5672;
    wire [3:0] _292;
    reg [3:0] f_rx_n;
    wire _2337;
    wire _2338;
    wire [2:0] _2328;
    wire [2:0] _2327;
    wire [2:0] _2326;
    wire [2:0] _2325;
    reg [2:0] f_w_rx_pin;
    wire _2330;
    wire _2324;
    wire f_partial;
    wire _2332;
    wire _2339;
    wire [1:0] _2317;
    wire [1:0] _2316;
    wire [1:0] _2315;
    wire [1:0] _2314;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2322;
    wire _2323;
    wire _2340;
    reg f_eng_push;
    wire _2349;
    wire _2346;
    wire _2347;
    wire _2345;
    wire _2348;
    wire _2350;
    wire _5681;
    wire _294;
    reg _5675;
    wire _295;
    wire _5676;
    wire _296;
    wire _5683;
    wire _297;
    reg f_eng_wait;
    wire [7:0] _5684;
    wire [7:0] _5686;
    wire [7:0] _5687;
    wire [7:0] _298;
    wire [7:0] _299;
    wire [8:0] _4232;
    wire [7:0] _301;
    wire _303;
    wire [8:0] _4231;
    wire [8:0] _4233;
    reg [8:0] _4247;
    wire [4:0] _5693;
    wire _5690;
    wire _2451;
    wire _2452;
    wire _2453;
    wire _2454;
    wire _2435;
    wire _2436;
    wire _2437;
    wire _2438;
    wire _2455;
    wire _2420;
    wire [1:0] _2414;
    wire [1:0] _2412;
    wire [1:0] _2415;
    wire [1:0] _2410;
    wire [1:0] _2409;
    wire [1:0] _2408;
    wire [1:0] _2407;
    reg [1:0] _2411;
    wire [1:0] f_a_tx_op;
    wire _2418;
    wire _2421;
    wire _5688;
    wire _5689;
    wire _304;
    wire _5691;
    wire [4:0] _5694;
    wire [4:0] _305;
    reg [4:0] _4230;
    reg [8:0] _4434;
    wire [7:0] _4435;
    wire _4226;
    wire _4227;
    wire [7:0] _4436;
    wire _306;
    wire _2447;
    wire _2445;
    wire _2446;
    wire _2448;
    wire [7:0] _4438;
    wire [6:0] _5701;
    wire [7:0] _5702;
    wire [6:0] _5699;
    wire [7:0] _5700;
    wire [7:0] _5703;
    wire [7:0] _5704;
    wire [7:0] _5705;
    wire [7:0] _5706;
    wire [7:0] _5707;
    wire [7:0] _5695;
    wire [7:0] _5696;
    wire [7:0] _5697;
    wire [7:0] _5698;
    wire [7:0] _5708;
    wire [7:0] _307;
    reg [7:0] g_byte;
    wire [7:0] _4439;
    wire _4440;
    wire [7:0] _4448;
    wire _309;
    wire [7:0] _4449;
    wire _4450;
    wire [2:0] _5716;
    wire [2:0] _5717;
    wire [2:0] _5718;
    wire [2:0] _5719;
    wire [2:0] _5720;
    wire [2:0] _5710;
    wire [2:0] _5711;
    wire [2:0] _5712;
    wire [2:0] _5713;
    wire [2:0] _5714;
    wire [2:0] _5721;
    wire [2:0] _5723;
    wire [2:0] _310;
    reg [2:0] g_bitpos;
    reg _4458;
    wire _312;
    wire [31:0] _314;
    wire [30:0] _5776;
    wire [31:0] _5778;
    wire _5769;
    wire _5770;
    wire [31:0] _5772;
    wire [30:0] _5766;
    wire [31:0] _5768;
    wire [31:0] _5773;
    wire [5:0] _316;
    wire [5:0] _5762;
    wire _5763;
    wire _5764;
    wire [9:0] _5757;
    wire _5759;
    wire _5760;
    wire _318;
    wire _5756;
    wire _5761;
    wire _5765;
    wire [31:0] _5774;
    wire [31:0] _5775;
    wire [5:0] _320;
    wire [5:0] _5733;
    wire [5:0] _5734;
    wire [5:0] _5735;
    wire [5:0] _5736;
    wire [5:0] _5727;
    wire [5:0] _5728;
    wire [5:0] _5729;
    wire [5:0] _5730;
    wire [5:0] _5731;
    wire [5:0] _5737;
    wire [5:0] _5738;
    wire [5:0] _5740;
    wire [5:0] _321;
    reg [5:0] g_left;
    wire _1205;
    wire _1206;
    wire _4932;
    wire _4931;
    wire _4933;
    wire _4934;
    wire [31:0] _5779;
    wire _1147;
    wire [31:0] _5780;
    wire [31:0] _5781;
    wire [31:0] _323;
    wire _5747;
    wire _5748;
    wire [31:0] _5750;
    wire [30:0] _5744;
    wire [31:0] _5746;
    wire [31:0] _5751;
    wire [30:0] _5741;
    wire [31:0] _5743;
    wire [31:0] _5752;
    wire [31:0] _5753;
    wire [31:0] _5754;
    wire [31:0] _5755;
    wire [31:0] _5782;
    wire [31:0] _5783;
    wire [31:0] _5785;
    wire [31:0] _324;
    reg [31:0] g_crc;
    wire _4221;
    wire _4222;
    wire _4459;
    wire _4460;
    wire _5786;
    wire _5787;
    wire _5789;
    wire _5791;
    wire _325;
    reg g_last;
    wire _998;
    wire _995;
    wire _999;
    wire _5793;
    wire _5794;
    wire _5795;
    wire _5797;
    wire _326;
    reg g_prev;
    wire _992;
    wire _5798;
    wire _5799;
    wire _327;
    reg _988;
    wire _984;
    wire _5801;
    wire _5803;
    wire _5805;
    wire _328;
    reg _982;
    wire _978;
    wire _979;
    wire _983;
    wire _985;
    wire _989;
    wire _977;
    wire _993;
    wire _1000;
    wire _1001;
    wire _1002;
    wire [15:0] _5816;
    wire [15:0] _5807;
    wire [15:0] _5808;
    wire [15:0] _5809;
    wire [15:0] _5810;
    wire [15:0] _5811;
    wire [15:0] _5817;
    wire [15:0] _5819;
    wire [15:0] _329;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1200;
    wire _1207;
    wire [2:0] _5836;
    wire [2:0] _5837;
    wire [2:0] _5855;
    wire [2:0] _5857;
    wire [2:0] _330;
    reg [2:0] g_run;
    wire _974;
    wire [1:0] _332;
    wire _969;
    wire _970;
    wire _975;
    wire _2439;
    wire _2440;
    wire _2443;
    wire _941;
    wire _942;
    reg _938;
    wire _939;
    wire _931;
    wire _930;
    wire _929;
    wire _928;
    wire _927;
    wire _926;
    wire _925;
    wire _924;
    wire [2:0] _334;
    reg _932;
    reg _935;
    wire _940;
    wire _336;
    wire _943;
    wire _1195;
    wire _899;
    wire _900;
    wire _1192;
    wire _1191;
    wire _1193;
    wire _1196;
    wire _1197;
    wire _1198;
    wire _1189;
    wire _1188;
    wire _1190;
    wire _1199;
    wire _2444;
    wire _2450;
    wire _5858;
    wire _5859;
    wire _5860;
    wire _5864;
    wire _5516;
    wire _5866;
    wire _5529;
    wire _5527;
    wire _5530;
    wire _5531;
    wire _5868;
    wire _337;
    reg _5223;
    wire _5870;
    wire _338;
    wire _1184;
    wire _340;
    wire _1185;
    wire _1186;
    wire _1187;
    wire _4488;
    wire _4487;
    wire _4489;
    wire _4490;
    wire _4492;
    wire [15:0] _5881;
    wire [15:0] _5883;
    wire [15:0] _341;
    reg [15:0] g_ph;
    wire _895;
    wire _825;
    wire _824;
    wire _823;
    wire _822;
    wire _821;
    wire _820;
    wire _819;
    wire _818;
    reg _826;
    reg _829;
    wire _830;
    wire _849;
    wire _850;
    wire _898;
    wire [17:0] _889;
    wire _887;
    wire _888;
    wire [18:0] _890;
    wire [17:0] _885;
    wire [14:0] _876;
    wire [15:0] _877;
    reg [15:0] _880;
    wire [18:0] _882;
    wire _883;
    wire _884;
    wire [18:0] _886;
    wire _891;
    wire _5884;
    wire _5885;
    wire _5890;
    wire _5892;
    wire _342;
    reg g_hoff;
    wire _832;
    wire [16:0] _848;
    wire [18:0] _854;
    wire _855;
    wire _856;
    wire [18:0] _858;
    wire [17:0] _813;
    wire [18:0] _806;
    wire [15:0] _344;
    wire [14:0] _802;
    wire [18:0] _804;
    wire [18:0] _807;
    reg [18:0] _810;
    wire _811;
    wire _812;
    wire [18:0] _814;
    wire _859;
    wire _873;
    wire _798;
    wire _799;
    wire _796;
    wire _800;
    wire _874;
    wire _892;
    wire _894;
    wire _920;
    wire _792;
    wire _793;
    wire _790;
    wire _794;
    wire _787;
    reg _784;
    wire _777;
    wire _776;
    wire _775;
    wire _774;
    wire _773;
    wire _772;
    wire _771;
    wire _770;
    wire [2:0] _346;
    reg _778;
    reg _781;
    wire _785;
    wire _786;
    wire _788;
    wire _795;
    wire _923;
    wire _944;
    wire [1:0] _348;
    wire _952;
    wire _953;
    wire _350;
    wire _949;
    wire _352;
    wire _354;
    wire _946;
    wire _947;
    wire _948;
    wire _950;
    wire _954;
    wire _955;
    wire _960;
    wire [1:0] _5902;
    wire [1:0] _5954;
    wire _1182;
    wire [1:0] _5956;
    wire _5725;
    wire [1:0] _5963;
    wire _763;
    wire [1:0] _5970;
    wire _760;
    wire _761;
    wire [1:0] _5972;
    wire [1:0] _355;
    reg [1:0] g_mode;
    wire _768;
    wire _769;
    wire _945;
    wire _1148;
    wire _1162;
    wire _1171;
    wire g_rx_push;
    reg g_push_r;
    wire _1225;
    wire _1228;
    wire _5576;
    wire _5577;
    wire _5974;
    wire _5977;
    wire _356;
    reg _1146;
    wire _1231;
    wire _1230;
    wire _1232;
    wire _1110;
    wire _1111;
    wire _1104;
    wire [2:0] _1098;
    wire _1093;
    wire g_tx_bit_0;
    wire _1094;
    wire _1095;
    wire _1096;
    wire [2:0] _1099;
    wire _1101;
    wire _1102;
    wire _1067;
    wire _1103;
    wire _1105;
    reg _1108;
    wire _1060;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1109;
    wire _1112;
    wire _5152;
    wire _358;
    wire _5153;
    wire _359;
    wire _4238;
    wire _4240;
    wire _5978;
    wire [5:0] _5984;
    reg [5:0] _5987;
    wire [5:0] _360;
    wire f_tx_empty;
    wire _2429;
    wire _2430;
    wire _2432;
    wire [7:0] _4982;
    wire [6:0] _5994;
    wire [7:0] _5995;
    wire [6:0] _5992;
    wire [7:0] _5993;
    wire [7:0] _5996;
    wire [7:0] _5997;
    wire [7:0] _5998;
    wire [7:0] _5999;
    wire [7:0] _6000;
    wire [7:0] _5988;
    wire [7:0] _5989;
    wire [7:0] _5990;
    wire [7:0] _5991;
    wire [7:0] _6001;
    wire [7:0] _361;
    reg [7:0] g_byte_0;
    wire [7:0] _4983;
    wire _4984;
    wire [7:0] _4992;
    wire _363;
    wire [7:0] _4993;
    wire _4994;
    wire [2:0] _6009;
    wire [5:0] _365;
    wire [5:0] _1051;
    wire _1052;
    wire _1053;
    wire [9:0] _1047;
    wire _1049;
    wire _1050;
    wire _1054;
    wire _1055;
    wire [2:0] _6010;
    wire [2:0] _6011;
    wire [2:0] _6012;
    wire [2:0] _6013;
    wire [2:0] _6003;
    wire [2:0] _6004;
    wire [2:0] _6005;
    wire [2:0] _6006;
    wire [2:0] _6007;
    wire [2:0] _6014;
    wire [2:0] _6016;
    wire [2:0] _366;
    reg [2:0] g_bitpos_0;
    reg _5002;
    wire _368;
    wire [31:0] _370;
    wire [30:0] _6069;
    wire [31:0] _6071;
    wire _6062;
    wire _6063;
    wire [31:0] _6065;
    wire [30:0] _6059;
    wire [31:0] _6061;
    wire [31:0] _6066;
    wire [5:0] _372;
    wire [5:0] _6055;
    wire _6056;
    wire _6057;
    wire [9:0] _6050;
    wire _6052;
    wire _6053;
    wire _374;
    wire _6049;
    wire _6054;
    wire _6058;
    wire [31:0] _6067;
    wire _1032;
    wire _1046;
    wire [31:0] _6068;
    wire [5:0] _376;
    wire [5:0] _6026;
    wire [5:0] _6027;
    wire [5:0] _6028;
    wire [5:0] _6029;
    wire [5:0] _6020;
    wire [5:0] _6021;
    wire [5:0] _6022;
    wire [5:0] _6023;
    wire [5:0] _6024;
    wire [5:0] _6030;
    wire [5:0] _6031;
    wire [5:0] _6033;
    wire [5:0] _377;
    reg [5:0] g_left_0;
    wire _1089;
    wire _1090;
    wire _5066;
    wire _5065;
    wire _5067;
    wire _5068;
    wire [31:0] _6072;
    wire _1031;
    wire [31:0] _6073;
    wire [31:0] _6074;
    wire [31:0] _379;
    wire _6040;
    wire _6041;
    wire [31:0] _6043;
    wire [30:0] _6037;
    wire [31:0] _6039;
    wire [31:0] _6044;
    wire [30:0] _6034;
    wire [31:0] _6036;
    wire [31:0] _6045;
    wire [31:0] _6046;
    wire [31:0] _6047;
    wire [31:0] _6048;
    wire [31:0] _6075;
    wire [31:0] _6076;
    wire [31:0] _6078;
    wire [31:0] _380;
    reg [31:0] g_crc_0;
    wire _4976;
    wire _4977;
    wire _5003;
    wire _5004;
    wire _6079;
    wire _6080;
    wire _6082;
    wire _6084;
    wire _381;
    reg g_last_0;
    wire _747;
    wire _744;
    wire _748;
    wire _6086;
    wire _6087;
    wire _6088;
    wire _6090;
    wire _382;
    reg g_prev_0;
    wire _741;
    wire _6091;
    wire _6092;
    wire _383;
    reg _737;
    wire _733;
    wire _6094;
    wire _6096;
    wire _6098;
    wire _384;
    reg _731;
    wire _727;
    wire _728;
    wire _732;
    wire _734;
    wire _738;
    wire _726;
    wire _742;
    wire _749;
    wire _750;
    wire _751;
    wire [15:0] _6109;
    wire [15:0] _6100;
    wire [15:0] _6101;
    wire [15:0] _6102;
    wire [15:0] _6103;
    wire [15:0] _6104;
    wire [15:0] _6110;
    wire [15:0] _6112;
    wire [15:0] _385;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1084;
    wire _1091;
    wire [2:0] _6129;
    wire [2:0] _6130;
    wire [2:0] _6148;
    wire [2:0] _6150;
    wire [2:0] _386;
    reg [2:0] g_run_0;
    wire _723;
    wire [1:0] _388;
    wire _718;
    wire _719;
    wire _724;
    wire _2423;
    wire _2424;
    wire _2427;
    wire _690;
    wire _691;
    reg _687;
    wire _688;
    wire _680;
    wire _679;
    wire _678;
    wire _677;
    wire _676;
    wire _675;
    wire _674;
    wire _673;
    wire [2:0] _390;
    reg _681;
    reg _684;
    wire _689;
    wire _392;
    wire _692;
    wire _1079;
    wire _648;
    wire _649;
    wire _1076;
    wire _1075;
    wire _1077;
    wire _1080;
    wire _1081;
    wire _1082;
    wire _1073;
    wire _1072;
    wire _1074;
    wire _1083;
    wire _2428;
    wire _2434;
    wire _6151;
    wire _6152;
    wire _6153;
    wire _6157;
    wire _6159;
    wire _6161;
    wire _393;
    reg _4193;
    wire _6163;
    wire _394;
    wire _1068;
    wire _1069;
    wire _1070;
    wire _1071;
    wire _4083;
    wire _4082;
    wire _4084;
    wire _4085;
    wire _4087;
    wire [15:0] _6174;
    wire [15:0] _6176;
    wire [15:0] _395;
    reg [15:0] g_ph_0;
    wire _644;
    wire _573;
    wire _572;
    wire _571;
    wire _570;
    wire _569;
    wire _568;
    wire _567;
    wire [7:0] _397;
    reg [7:0] _565;
    wire _566;
    reg _574;
    reg _577;
    wire _578;
    wire _598;
    wire _599;
    wire _647;
    wire [17:0] _638;
    wire _636;
    wire _637;
    wire [18:0] _639;
    wire [17:0] _634;
    wire [14:0] _625;
    wire [15:0] _626;
    reg [15:0] _629;
    wire gnd;
    wire [18:0] _631;
    wire _632;
    wire _633;
    wire [18:0] _635;
    wire _640;
    wire _6177;
    wire _6178;
    wire _6183;
    wire _6185;
    wire _398;
    reg g_hoff_0;
    wire _580;
    wire [16:0] _597;
    wire [18:0] _603;
    wire _604;
    wire _605;
    wire [18:0] _607;
    wire [17:0] _558;
    wire [18:0] _551;
    wire [15:0] _400;
    wire [14:0] _547;
    wire [18:0] _549;
    wire [18:0] _552;
    reg [18:0] _555;
    wire _556;
    wire _557;
    wire [18:0] _559;
    wire _608;
    wire _622;
    wire _543;
    wire _544;
    wire _541;
    wire _545;
    wire _623;
    wire _641;
    wire _643;
    wire _669;
    wire [1:0] _402;
    wire _537;
    wire _538;
    wire _539;
    wire _532;
    reg _529;
    wire _522;
    wire _521;
    wire _520;
    wire _519;
    wire _518;
    wire _517;
    wire _516;
    wire _515;
    wire [2:0] _404;
    reg _523;
    reg _526;
    wire _530;
    wire _531;
    wire _533;
    wire _540;
    wire _672;
    wire _406;
    wire _693;
    wire _510;
    wire _511;
    wire _694;
    wire [1:0] _6247;
    wire _1066;
    wire [1:0] _6249;
    wire _6018;
    wire [1:0] _6256;
    wire _505;
    wire [1:0] _6263;
    wire _502;
    wire _503;
    wire [1:0] _6265;
    wire [1:0] _407;
    reg [1:0] g_mode_0;
    wire _535;
    wire _2471;
    wire _4180;
    wire _6271;
    wire _4176;
    wire [2:0] _3656;
    wire [2:0] _3655;
    wire [2:0] _3654;
    wire [2:0] _3653;
    reg [2:0] f_w_tx_pin;
    wire _3649;
    wire _3648;
    wire _3647;
    wire _3646;
    reg _3650;
    wire _6266;
    wire _6267;
    wire [2:0] _6269;
    wire [2:0] _408;
    wire _4174;
    wire _4177;
    wire _4178;
    wire _6273;
    wire _409;
    reg _4188;
    wire _411;
    wire _4184;
    wire _413;
    wire _4185;
    wire _4189;
    wire _4190;
    wire _4195;
    wire _4200;
    wire f_pkt_tx_req0;
    wire _4204;
    wire f_pkt_g0;
    wire _6274;
    wire _6276;
    wire _6278;
    wire _415;
    wire f_spec_we;
    wire _6280;
    wire _416;
    reg _2576;
    wire _4182;
    wire _2588;
    wire _418;
    wire _2587;
    wire f_store_we;
    wire [2:0] _6284;
    wire [2:0] _6285;
    wire [2:0] _6287;
    wire [2:0] _6288;
    wire [2:0] _419;
    reg [2:0] f_pf_n;
    wire _2582;
    wire _2583;
    wire _2578;
    wire _2584;
    wire f_fetch_rd;
    wire _2586;
    wire _2590;
    wire _4181;
    wire _4183;
    wire _5213;
    wire _5236;
    wire _5241;
    wire _5242;
    wire _5243;
    wire _5244;
    wire _5247;
    wire _6282;
    wire _6290;
    wire _6291;
    wire _420;
    reg f_pf_infl;
    wire _6295;
    wire [127:0] _6296;
    wire [127:0] _421;
    reg [127:0] f_shadow0;
    wire [63:0] _2413;
    wire [2:0] _3922;
    wire [2:0] _3921;
    wire [2:0] _3923;
    wire [2:0] _3919;
    wire [2:0] _3918;
    wire [2:0] _3917;
    wire [2:0] _3916;
    reg [2:0] _3920;
    wire [2:0] f_a_rst;
    wire _6297;
    wire _6298;
    wire [15:0] _6308;
    wire [15:0] _6310;
    wire [15:0] _422;
    reg [15:0] _1364;
    wire [1:0] _1819;
    reg [15:0] _1820;
    wire _1822;
    wire _1913;
    wire [1:0] _1347;
    wire [3:0] _1348;
    wire [7:0] _1349;
    wire [111:0] _1787;
    wire [7:0] f_chgmask3;
    wire [111:0] _1781;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6316;
    wire [7:0] _6317;
    wire [7:0] _6318;
    wire [7:0] f_watch;
    wire [7:0] _6313;
    wire [7:0] _6314;
    wire [7:0] _6319;
    wire _424;
    wire _6311;
    wire [7:0] _6320;
    reg [7:0] _6323;
    wire [7:0] f_kept;
    wire [7:0] _1350;
    reg [7:0] _1344;
    wire [7:0] f_chg_now;
    wire _6325;
    wire [7:0] _6327;
    wire _6324;
    wire [7:0] _6328;
    wire [7:0] _6330;
    wire [7:0] _426;
    reg [7:0] f_changed;
    wire [7:0] _1346;
    wire [7:0] f_changed_all;
    wire [7:0] _1813;
    wire _1815;
    wire _1816;
    wire [7:0] f_chgmask1;
    wire _1812;
    wire _1817;
    wire [7:0] _1806;
    wire [7:0] _1804;
    wire [7:0] _428;
    reg [7:0] _514;
    reg [7:0] _1328;
    wire [7:0] _1805;
    wire [7:0] _1807;
    wire _1809;
    wire [111:0] _1775;
    wire f_valid1;
    wire _1810;
    wire _1818;
    wire _1914;
    wire _1924;
    wire _1963;
    wire _1964;
    wire _1968;
    wire f_fire1;
    wire [1:0] _2311;
    wire [1:0] f_winner;
    reg [5:0] _6340;
    wire _6341;
    wire _6342;
    wire [5:0] _6343;
    wire [5:0] _430;
    wire [5:0] _6334;
    wire [5:0] _431;
    reg [5:0] _6333;
    wire [1:0] f_policy;
    wire _6337;
    wire [5:0] _6338;
    wire [5:0] _6339;
    wire [5:0] _6344;
    wire _6335;
    wire [5:0] _6345;
    wire [5:0] _6346;
    wire [5:0] _432;
    reg [5:0] _1293;
    wire [5:0] _4029;
    wire _4030;
    wire _4031;
    wire _4032;
    wire _4037;
    wire _4042;
    wire _4047;
    wire _4028;
    wire _4048;
    wire _4075;
    wire _6348;
    wire _4025;
    wire _4026;
    wire _4024;
    wire _4027;
    wire _6350;
    wire _433;
    reg f_pf_on;
    wire vdd;
    wire _435;
    wire _437;
    wire _6351;
    wire _6352;
    wire _438;
    reg _1281;
    wire _440;
    wire _1282;
    wire _1277;
    wire _1278;
    wire _1283;
    wire _1287;
    wire _1295;
    wire _1307;
    wire _1274;
    wire _1275;
    wire f_entry_now;
    wire f_act_en;
    wire _6354;
    wire [15:0] _6364;
    wire [15:0] _6366;
    wire [15:0] _441;
    reg [15:0] f_clk0;
    wire [1:0] _2675;
    reg [15:0] _2676;
    wire [15:0] _2674;
    wire _2677;
    wire [63:0] _1413;
    wire _2672;
    wire _2670;
    wire _2671;
    wire _2673;
    wire _2678;
    wire _2683;
    wire _2691;
    wire f_viol_now;
    wire [2:0] _6372;
    wire [2:0] _6375;
    wire _6368;
    wire [2:0] _6376;
    wire _6367;
    wire [2:0] _6381;
    wire [2:0] _6383;
    wire [2:0] _442;
    reg [2:0] f_beat_r;
    wire _1373;
    wire f_in_fetch;
    wire _1374;
    wire [127:0] _6388;
    wire _6384;
    wire [127:0] _6389;
    wire [127:0] _443;
    reg [127:0] _1313;
    wire [511:0] f_rec;
    wire [111:0] _1324;
    wire f_valid0;
    wire _1335;
    wire _1357;
    wire _1663;
    wire _1713;
    wire _1760;
    wire f_in_eval;
    wire _1761;
    wire _1770;
    wire f_fire0;
    wire _1970;
    wire _2137;
    wire _2305;
    wire [1:0] _6408;
    wire _6393;
    wire [1:0] _6395;
    wire _6391;
    wire [1:0] _6409;
    wire _6390;
    wire [1:0] _6412;
    wire _445;
    wire [1:0] _6414;
    wire [1:0] _6416;
    wire [1:0] _446;
    reg [1:0] _1267;
    wire _2475;
    wire _448;
    wire _3769;
    wire _3771;
    wire _6418;
    wire _6428;
    wire _449;
    reg f_sweeping;
    wire _6441;
    wire _450;
    reg f_image_valid;
    wire _452;
    wire _2552;
    wire _2553;
    wire [7:0] _6476;
    wire [7:0] _453;
    reg [7:0] f_pout;
    wire _3694;
    wire [23:0] _455;
    wire [2:0] _3690;
    reg _3701;
    wire [7:0] _3765;
    wire [7:0] _6478;
    assign _473 = { _469,
                    _472 };
    assign _478 = 8'b00000000;
    assign _500 = _476 ? _499 : _479;
    assign _5 = _500;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _479 <= _478;
        else
            _479 <= _5;
    end
    assign _711 = 3'b000;
    assign _752 = 3'b001;
    assign _753 = _751 ? _752 : _716;
    assign _714 = 3'b100;
    assign _713 = 3'b010;
    assign _715 = f_lane0_out ? _714 : _713;
    assign _716 = _709 ? _715 : _712;
    assign _754 = _694 ? _753 : _716;
    assign _756 = _505 ? _711 : _754;
    assign _758 = _503 ? _711 : _756;
    assign _8 = _758;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _712 <= _711;
        else
            _712 <= _8;
    end
    assign _1029 = { _543,
                     _1022,
                     _1025,
                     _1028,
                     gnd,
                     _712 };
    assign _1004 = _1002 ? _752 : _967;
    assign _966 = f_lane1_out ? _714 : _713;
    assign _967 = _960 ? _966 : _963;
    assign _1005 = _945 ? _1004 : _967;
    assign _1007 = _763 ? _711 : _1005;
    assign _1009 = _761 ? _711 : _1007;
    assign _9 = _1009;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _963 <= _711;
        else
            _963 <= _9;
    end
    assign _1019 = { _798,
                     _1012,
                     _1015,
                     _1018,
                     gnd,
                     _963 };
    assign _1030 = { _1019,
                     _1029 };
    assign _1139 = 8'b00000001;
    assign _1140 = _1134 + _1139;
    assign _1135 = 8'b11111111;
    assign _1136 = _1134 == _1135;
    assign _1137 = ~ _1136;
    assign _1128 = ~ g_rx_push_0;
    assign _1125 = _1099 == _711;
    assign _1126 = ~ _1125;
    assign _1122 = _510 | _543;
    assign _1119 = ~ _1066;
    assign _1120 = _503 & _1119;
    assign _1121 = _1120 & _411;
    assign _1123 = _1121 & _1122;
    assign _1127 = _1123 & _1126;
    assign _1129 = _1127 & _1128;
    assign _1118 = _1112 & _1117;
    assign _1130 = _1118 | _1129;
    assign _1131 = _1130 | _39;
    assign _1138 = _1131 & _1137;
    assign _1141 = _1138 ? _1140 : _1134;
    assign _1143 = _16 ? _478 : _1141;
    assign _11 = _1143;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1134 <= _478;
        else
            _1134 <= _11;
    end
    assign _1258 = _1252 + _1139;
    assign _1254 = _1252 == _1135;
    assign _1255 = ~ _1254;
    assign _1246 = ~ g_rx_push;
    assign _1243 = _1215 == _711;
    assign _1244 = ~ _1243;
    assign _1240 = _768 | _798;
    assign _1237 = ~ _1182;
    assign _1238 = _761 & _1237;
    assign _1239 = _1238 & _354;
    assign _1241 = _1239 & _1240;
    assign _1245 = _1241 & _1244;
    assign _1247 = _1245 & _1246;
    assign _1117 = _358 ? _1116 : _1114;
    assign _1235 = _1232 & _1117;
    assign _1236 = _1234 | _1235;
    assign _1248 = _1236 | _1247;
    assign _1249 = _1248 | _38;
    assign _1256 = _1249 & _1255;
    assign _1259 = _1256 ? _1258 : _1252;
    assign _1261 = _16 ? _478 : _1259;
    assign _12 = _1261;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1252 <= _478;
        else
            _1252 <= _12;
    end
    assign _2363 = _2357 + _1139;
    assign _2359 = _2357 == _1135;
    assign _2360 = ~ _2359;
    assign _2353 = _2350 & _1114;
    assign _2354 = _2352 | _2353;
    assign _2361 = _2354 & _2360;
    assign _2364 = _2361 ? _2363 : _2357;
    assign _2366 = _16 ? _478 : _2364;
    assign _13 = _2366;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2357 <= _478;
        else
            _2357 <= _13;
    end
    assign _2378 = _2372 + _1139;
    assign _2374 = _2372 == _1135;
    assign _2375 = ~ _2374;
    assign _2376 = _2369 & _2375;
    assign _2379 = _2376 ? _2378 : _2372;
    assign _2381 = _16 ? _478 : _2379;
    assign _14 = _2381;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2372 <= _478;
        else
            _2372 <= _14;
    end
    assign _2402 = _2396 + _1139;
    assign _2398 = _2396 == _1135;
    assign _2399 = ~ _2398;
    assign _2400 = _2393 & _2399;
    assign _2403 = _2400 ? _2402 : _2396;
    assign _16 = host_drop_clear;
    assign _2405 = _16 ? _478 : _2403;
    assign _17 = _2405;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2396 <= _478;
        else
            _2396 <= _17;
    end
    assign _2406 = { _2396,
                     _2372,
                     _2357,
                     _1252,
                     _1134 };
    assign _2458 = 1'b0;
    assign _2460 = 1'b1;
    assign _2422 = f_act_en & _2421;
    assign _2456 = _2422 & _2455;
    assign _2461 = _2456 ? _2460 : _2459;
    assign _2463 = _31 ? _2458 : _2461;
    assign _19 = _2463;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2459 <= _2458;
        else
            _2459 <= _19;
    end
    assign _2472 = { _2470,
                     _2471 };
    assign _2545 = _2541 ? _2533 : _2544;
    assign _2547 = _31 ? _711 : _2545;
    assign _24 = _2547;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2544 <= _711;
        else
            _2544 <= _24;
    end
    assign _2540 = ~ _2539;
    assign _2530 = _2477 ? _752 : _713;
    assign _2526 = 3'b011;
    assign _2527 = _2493 ? _2526 : _714;
    assign _2531 = _2488 ? _2530 : _2527;
    assign _2522 = 3'b101;
    assign _2521 = 3'b110;
    assign _2523 = _2507 ? _2522 : _2521;
    assign _2520 = 3'b111;
    assign _2524 = _2509 ? _2523 : _2520;
    assign _2532 = _2503 ? _2531 : _2524;
    assign _2508 = _170 & _358;
    assign _2504 = _418 | _56;
    assign _2505 = _2504 | _29;
    assign _2506 = _2505 | _262;
    assign _2507 = f_sweeping & _2506;
    assign _2509 = _2507 | _2508;
    assign _2517 = _2509 | _2516;
    assign _2499 = f_image_valid & _2498;
    assign _2500 = ~ _2499;
    assign _2501 = _452 & _2500;
    assign _2491 = _27[1:1];
    assign _2492 = _2491 & _2470;
    assign _27 = host_lane_we;
    assign _2489 = _27[0:0];
    assign _2490 = _2489 & _2471;
    assign _2493 = _2490 | _2492;
    assign _2502 = _2493 | _2501;
    assign _2485 = _2385 | _2484;
    assign _2481 = _56 & _2475;
    assign _2486 = _2481 & _2485;
    assign _2479 = ~ _2475;
    assign _29 = host_cov_re;
    assign _2478 = _56 | _29;
    assign _2480 = _2478 & _2479;
    assign _2487 = _2480 | _2486;
    assign _2476 = ~ _2475;
    assign _2473 = _418 | _415;
    assign _2477 = _2473 & _2476;
    assign _2488 = _2477 | _2487;
    assign _2503 = _2488 | _2502;
    assign _2518 = _2503 | _2517;
    assign _2533 = _2518 ? _2532 : _711;
    assign _2535 = _2533 == _711;
    assign _2536 = ~ _2535;
    assign _2541 = _2536 & _2540;
    assign _2549 = _2541 ? _2460 : _2539;
    assign _31 = host_err_clear;
    assign _2551 = _31 ? _2458 : _2549;
    assign _32 = _2551;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2539 <= _2458;
        else
            _2539 <= _32;
    end
    assign _2391 = _2387 == _2390;
    assign _2392 = ~ _2391;
    assign _2386 = _2382 & _2385;
    assign _2393 = _2386 & _2392;
    assign _2558 = _2393 ? _2460 : _2556;
    assign _2560 = _2553 ? _2458 : _2558;
    assign _34 = _2560;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2556 <= _2458;
        else
            _2556 <= _34;
    end
    assign _2369 = _295 & _2368;
    assign _2565 = _2369 ? _2460 : _2563;
    assign _2567 = _2553 ? _2458 : _2565;
    assign _36 = _2567;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2563 <= _2458;
        else
            _2563 <= _36;
    end
    assign _2612 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2612;
    assign _38 = f_pkt_drop1;
    assign _2636 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2636;
    assign _39 = f_pkt_drop0;
    assign _2643 = _39 | _38;
    assign _2641 = _359 & _1116;
    assign _2351 = ~ _2350;
    assign _2344 = f_eng_wait & f_eng_push;
    assign _2352 = _2344 & _2351;
    assign _1233 = ~ _1232;
    assign _1229 = _1146 & _1228;
    assign _1234 = _1229 & _1233;
    assign _2638 = _1234 | _2352;
    assign _40 = _2638;
    assign _2639 = f_rx_push & _1114;
    assign _2640 = _2639 | _40;
    assign _2642 = _2640 | _2641;
    assign _2644 = _2642 | _2643;
    assign _2649 = _2644 ? _2460 : _2647;
    assign _2651 = _2553 ? _2458 : _2649;
    assign _41 = _2651;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2647 <= _2458;
        else
            _2647 <= _41;
    end
    assign _2656 = _2413[61:61];
    assign _2655 = _1413[61:61];
    assign _2657 = _1295 ? _2656 : _2655;
    assign _2658 = f_entry_now & _2657;
    assign _2663 = _2658 ? _2460 : _2661;
    assign _45 = host_irq_ack;
    assign _2665 = _45 ? _2458 : _2663;
    assign _2667 = _2553 ? _2458 : _2665;
    assign _46 = _2667;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2661 <= _2458;
        else
            _2661 <= _46;
    end
    assign _2696 = f_policy == _2695;
    assign _2698 = _2696 ? _2460 : _2654;
    assign _2694 = f_policy == _3602;
    assign _2700 = _2694 ? _2460 : _2698;
    assign _2701 = f_viol_now ? _2700 : _2654;
    assign _2702 = _2305 ? _2654 : _2701;
    assign _2669 = _1267 == _2780;
    assign _2703 = _2669 ? _2702 : _2654;
    assign _2705 = _2553 ? _2458 : _2703;
    assign _47 = _2705;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2654 <= _2458;
        else
            _2654 <= _47;
    end
    assign _2720 = ~ _2719;
    assign _49 = host_tx_wm;
    assign _2713 = { gnd,
                     _49 };
    assign _2714 = _2713 < _360;
    assign _2715 = ~ _2714;
    assign _51 = host_tx_wm_en;
    assign _2716 = _51 & _2715;
    assign _2708 = 5'b00001;
    assign _2706 = 5'b00000;
    assign _53 = host_rx_wm;
    assign _2707 = _53 == _2706;
    assign _2709 = _2707 ? _2708 : _53;
    assign _2710 = { gnd,
                     _2709 };
    assign _2711 = f_rx_rc < _2710;
    assign _2712 = ~ _2711;
    assign _2717 = _2712 | _2716;
    assign _2721 = _2717 | _2720;
    assign _2722 = _2721 | _2654;
    assign _2723 = _2722 | _2661;
    assign _2825 = ~ f_host_cov_we;
    assign _2824 = ~ _2484;
    assign _2826 = _2824 & _2825;
    assign _2823 = 32'b00000000000000000000000000000000;
    assign _2817 = ~ f_sweeping;
    assign _2815 = ~ _2385;
    assign _2813 = ~ _2484;
    assign _56 = host_cov_we;
    assign _2812 = _56 & _2475;
    assign _2814 = _2812 & _2813;
    assign _2816 = _2814 & _2815;
    assign f_host_cov_we = _2816 & _2817;
    assign _2819 = _2484 | f_host_cov_we;
    assign _2806 = _73[11:0];
    assign _2803 = _2796 < _2793;
    assign _2804 = _2778 & _2803;
    assign _2805 = _2804 ? _2793 : _2796;
    assign _2807 = _2805 < _2806;
    assign _2808 = _2807 ? _2806 : _2805;
    assign _2809 = _2789 ? _2805 : _2808;
    assign _2795 = 12'b000000000000;
    assign _2756 = 12'b111111111111;
    assign _2753 = _2751[11:0];
    assign _2750 = 13'b0000000000000;
    assign _2747 = 10'b0000000000;
    assign _2748 = { _2747,
                     _2744 };
    assign _2749 = _2740 - _2748;
    always @* begin
        case (f_winner)
        0:
            _2724 = f_adjage0;
        1:
            _2724 = f_adjage1;
        2:
            _2724 = f_adjage2;
        default:
            _2724 = f_adjage3;
        endcase
    end
    assign _57 = _2724;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2744 <= _711;
        else
            _2744 <= _57;
    end
    assign _2745 = { _2747,
                     _2744 };
    assign _2730 = 13'b1111111111111;
    assign _2729 = _2727[12:0];
    assign _2725 = 16'b0001111111111111;
    assign _2728 = _2725 < _2727;
    assign _2731 = _2728 ? _2730 : _2729;
    assign _58 = _2731;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2740 <= _2750;
        else
            _2740 <= _58;
    end
    assign _2746 = _2740 < _2745;
    assign _2751 = _2746 ? _2750 : _2749;
    assign _2737 = 13'b0111111111111;
    assign _2752 = _2737 < _2751;
    assign _2755 = _2752 ? _2756 : _2753;
    assign _2732 = 16'b1111111111111111;
    assign _2733 = _2727 == _2732;
    assign _59 = _2733;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2736 <= _2458;
        else
            _2736 <= _59;
    end
    assign _2757 = _2736 ? _2756 : _2755;
    assign _60 = _2757;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2796 <= _2795;
        else
            _2796 <= _60;
    end
    assign _2760 = _2727[11:0];
    always @* begin
        case (f_winner)
        0:
            _2726 = _1358;
        1:
            _2726 = _1819;
        2:
            _2726 = _1986;
        default:
            _2726 = _2153;
        endcase
    end
    always @* begin
        case (_2726)
        0:
            _2727 = f_clk0;
        1:
            _2727 = _1364;
        2:
            _2727 = _1367;
        default:
            _2727 = _1367;
        endcase
    end
    assign _2758 = 16'b0000111111111111;
    assign _2759 = _2758 < _2727;
    assign _2762 = _2759 ? _2756 : _2760;
    assign _61 = _2762;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2793 <= _2795;
        else
            _2793 <= _61;
    end
    assign _2797 = _2793 < _2796;
    assign _2798 = _2778 & _2797;
    assign _2799 = _2798 ? _2793 : _2796;
    assign _2790 = _73[23:12];
    assign _2800 = _2790 < _2799;
    assign _2801 = _2800 ? _2790 : _2799;
    assign _2789 = _2773 == _478;
    assign _2802 = _2789 ? _2799 : _2801;
    assign _2785 = _2783[7:0];
    assign _2780 = 2'b10;
    assign _2779 = 2'b01;
    assign _2764 = _2387 == _2390;
    assign _2763 = _2382 & _2385;
    assign _2765 = _2763 & _2764;
    assign _62 = _2765;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2778 <= _2458;
        else
            _2778 <= _62;
    end
    assign _2781 = _2778 ? _2780 : _2779;
    assign _2775 = 7'b0000000;
    assign _2782 = { _2775,
                     _2781 };
    assign _2773 = _73[31:24];
    assign _2774 = { gnd,
                     _2773 };
    assign _2783 = _2774 + _2782;
    assign _2784 = _2783[8:8];
    assign _2787 = _2784 ? _1135 : _2785;
    assign _2810 = { _2787,
                     _2802,
                     _2809 };
    assign _64 = host_cov_wdata;
    assign _2811 = _2484 ? _2810 : _64;
    always @(posedge _437) begin
        if (_2819)
            _2820[_2772] <= _2811;
    end
    assign _65 = _2390;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2771 <= _478;
        else
            _2771 <= _65;
    end
    assign _2387 = { _1293,
                     f_winner };
    assign _66 = _2387;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2390 <= _478;
        else
            _2390 <= _66;
    end
    assign _68 = host_cov_addr;
    assign _2768 = _2385 ? _2390 : _68;
    assign _2766 = ~ _2385;
    assign _70 = host_cover_en;
    assign _2382 = _2305 & _70;
    assign _2767 = _2382 & _2766;
    assign _71 = _2767;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2385 <= _2458;
        else
            _2385 <= _71;
    end
    assign _72 = _2385;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2484 <= _2458;
        else
            _2484 <= _72;
    end
    assign _2772 = _2484 ? _2771 : _2768;
    assign _2821 = _2820[_2772];
    always @(posedge _437) begin
        if (_2826)
            _2827 <= _2821;
    end
    assign _73 = _2827;
    assign _2828 = ~ f_sweeping;
    assign _2829 = _2475 & _2828;
    assign _2831 = _2829 ? _73 : _2823;
    assign _3379 = _2836 == _2520;
    assign _3380 = _2833 & _3379;
    assign _3377 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3381 <= _3377;
        else
            if (_3380)
                _3381 <= _94;
    end
    assign _3373 = _2836 == _2521;
    assign _3374 = _2833 & _3373;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3375 <= _3377;
        else
            if (_3374)
                _3375 <= _94;
    end
    assign _3367 = _2836 == _2522;
    assign _3368 = _2833 & _3367;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3369 <= _3377;
        else
            if (_3368)
                _3369 <= _94;
    end
    assign _3361 = _2836 == _714;
    assign _3362 = _2833 & _3361;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3363 <= _3377;
        else
            if (_3362)
                _3363 <= _94;
    end
    assign _3355 = _2836 == _2526;
    assign _3356 = _2833 & _3355;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3357 <= _3377;
        else
            if (_3356)
                _3357 <= _94;
    end
    assign _3349 = _2836 == _713;
    assign _3350 = _2833 & _3349;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3351 <= _3377;
        else
            if (_3350)
                _3351 <= _94;
    end
    assign _3343 = _2836 == _752;
    assign _3344 = _2833 & _3343;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3345 <= _3377;
        else
            if (_3344)
                _3345 <= _94;
    end
    assign _2838 = _2836 + _752;
    assign _2839 = _2833 ? _2838 : _2836;
    assign _76 = _2839;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2836 <= _711;
        else
            _2836 <= _76;
    end
    assign _3337 = _2836 == _711;
    assign _3338 = _2833 & _3337;
    assign _3307 = _3197 - _3302;
    assign _2847 = 29'b00000000000000000000000000000;
    assign _2849 = 29'b00000000000000000000000000001;
    assign _2850 = ts_hi_m1_n - _2849;
    assign _2843 = ts_reg[2:0];
    assign _2845 = _2843 == _2520;
    assign _2851 = _2845 ? _2850 : ts_hi_m1_n;
    assign _77 = _2851;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            ts_hi_m1_n <= _2847;
        else
            ts_hi_m1_n <= _77;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3304 = ts_reg[31:3];
    assign _2869 = _2856 + _752;
    assign _2865 = _2856 == _2520;
    assign _2866 = ~ _2865;
    assign _2863 = _1764[0:0];
    assign _2867 = _2863 & _2866;
    assign _2870 = _2867 ? _2869 : _2856;
    assign _2860 = _1764[0:0];
    assign _2861 = ~ _2860;
    assign _2858 = f_changed[0:0];
    assign _2857 = f_chg_now[0:0];
    assign _2859 = _2857 & _2858;
    assign _2862 = _2859 & _2861;
    assign _2872 = _2862 ? _752 : _2870;
    assign _2853 = _1267 == _2779;
    assign _2873 = _2853 ? _2872 : _2856;
    assign _78 = _2873;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2856 <= _711;
        else
            _2856 <= _78;
    end
    assign _3295 = _1764[0:0];
    assign _3297 = _3295 ? _2856 : _711;
    assign _2890 = _2877 + _752;
    assign _2886 = _2877 == _2520;
    assign _2887 = ~ _2886;
    assign _2884 = _1764[1:1];
    assign _2888 = _2884 & _2887;
    assign _2891 = _2888 ? _2890 : _2877;
    assign _2881 = _1764[1:1];
    assign _2882 = ~ _2881;
    assign _2879 = f_changed[1:1];
    assign _2878 = f_chg_now[1:1];
    assign _2880 = _2878 & _2879;
    assign _2883 = _2880 & _2882;
    assign _2893 = _2883 ? _752 : _2891;
    assign _2874 = _1267 == _2779;
    assign _2894 = _2874 ? _2893 : _2877;
    assign _79 = _2894;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2877 <= _711;
        else
            _2877 <= _79;
    end
    assign _3292 = _1764[1:1];
    assign _3294 = _3292 ? _2877 : _711;
    assign _3298 = _3254 ? _3297 : _3294;
    assign _2911 = _2898 + _752;
    assign _2907 = _2898 == _2520;
    assign _2908 = ~ _2907;
    assign _2905 = _1764[2:2];
    assign _2909 = _2905 & _2908;
    assign _2912 = _2909 ? _2911 : _2898;
    assign _2902 = _1764[2:2];
    assign _2903 = ~ _2902;
    assign _2900 = f_changed[2:2];
    assign _2899 = f_chg_now[2:2];
    assign _2901 = _2899 & _2900;
    assign _2904 = _2901 & _2903;
    assign _2914 = _2904 ? _752 : _2912;
    assign _2895 = _1267 == _2779;
    assign _2915 = _2895 ? _2914 : _2898;
    assign _80 = _2915;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2898 <= _711;
        else
            _2898 <= _80;
    end
    assign _3288 = _1764[2:2];
    assign _3290 = _3288 ? _2898 : _711;
    assign _2932 = _2919 + _752;
    assign _2928 = _2919 == _2520;
    assign _2929 = ~ _2928;
    assign _2926 = _1764[3:3];
    assign _2930 = _2926 & _2929;
    assign _2933 = _2930 ? _2932 : _2919;
    assign _2923 = _1764[3:3];
    assign _2924 = ~ _2923;
    assign _2921 = f_changed[3:3];
    assign _2920 = f_chg_now[3:3];
    assign _2922 = _2920 & _2921;
    assign _2925 = _2922 & _2924;
    assign _2935 = _2925 ? _752 : _2933;
    assign _2916 = _1267 == _2779;
    assign _2936 = _2916 ? _2935 : _2919;
    assign _81 = _2936;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2919 <= _711;
        else
            _2919 <= _81;
    end
    assign _3285 = _1764[3:3];
    assign _3287 = _3285 ? _2919 : _711;
    assign _3291 = _3257 ? _3290 : _3287;
    assign _3299 = _3256 ? _3298 : _3291;
    assign _2953 = _2940 + _752;
    assign _2949 = _2940 == _2520;
    assign _2950 = ~ _2949;
    assign _2947 = _1764[4:4];
    assign _2951 = _2947 & _2950;
    assign _2954 = _2951 ? _2953 : _2940;
    assign _2944 = _1764[4:4];
    assign _2945 = ~ _2944;
    assign _2942 = f_changed[4:4];
    assign _2941 = f_chg_now[4:4];
    assign _2943 = _2941 & _2942;
    assign _2946 = _2943 & _2945;
    assign _2956 = _2946 ? _752 : _2954;
    assign _2937 = _1267 == _2779;
    assign _2957 = _2937 ? _2956 : _2940;
    assign _82 = _2957;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2940 <= _711;
        else
            _2940 <= _82;
    end
    assign _3280 = _1764[4:4];
    assign _3282 = _3280 ? _2940 : _711;
    assign _2974 = _2961 + _752;
    assign _2970 = _2961 == _2520;
    assign _2971 = ~ _2970;
    assign _2968 = _1764[5:5];
    assign _2972 = _2968 & _2971;
    assign _2975 = _2972 ? _2974 : _2961;
    assign _2965 = _1764[5:5];
    assign _2966 = ~ _2965;
    assign _2963 = f_changed[5:5];
    assign _2962 = f_chg_now[5:5];
    assign _2964 = _2962 & _2963;
    assign _2967 = _2964 & _2966;
    assign _2977 = _2967 ? _752 : _2975;
    assign _2958 = _1267 == _2779;
    assign _2978 = _2958 ? _2977 : _2961;
    assign _83 = _2978;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2961 <= _711;
        else
            _2961 <= _83;
    end
    assign _3277 = _1764[5:5];
    assign _3279 = _3277 ? _2961 : _711;
    assign _3283 = _3261 ? _3282 : _3279;
    assign _2995 = _2982 + _752;
    assign _2991 = _2982 == _2520;
    assign _2992 = ~ _2991;
    assign _2989 = _1764[6:6];
    assign _2993 = _2989 & _2992;
    assign _2996 = _2993 ? _2995 : _2982;
    assign _2986 = _1764[6:6];
    assign _2987 = ~ _2986;
    assign _2984 = f_changed[6:6];
    assign _2983 = f_chg_now[6:6];
    assign _2985 = _2983 & _2984;
    assign _2988 = _2985 & _2987;
    assign _2998 = _2988 ? _752 : _2996;
    assign _2979 = _1267 == _2779;
    assign _2999 = _2979 ? _2998 : _2982;
    assign _84 = _2999;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2982 <= _711;
        else
            _2982 <= _84;
    end
    assign _3273 = _1764[6:6];
    assign _3275 = _3273 ? _2982 : _711;
    assign _3016 = _3003 + _752;
    assign _3012 = _3003 == _2520;
    assign _3013 = ~ _3012;
    assign _3010 = _1764[7:7];
    assign _3014 = _3010 & _3013;
    assign _3017 = _3014 ? _3016 : _3003;
    assign _3007 = _1764[7:7];
    assign _3008 = ~ _3007;
    assign _3005 = f_changed[7:7];
    assign _3004 = f_chg_now[7:7];
    assign _3006 = _3004 & _3005;
    assign _3009 = _3006 & _3008;
    assign _3019 = _3009 ? _752 : _3017;
    assign _3000 = _1267 == _2779;
    assign _3020 = _3000 ? _3019 : _3003;
    assign _85 = _3020;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3003 <= _711;
        else
            _3003 <= _85;
    end
    assign _3270 = _1764[7:7];
    assign _3272 = _3270 ? _3003 : _711;
    assign _3276 = _3264 ? _3275 : _3272;
    assign _3284 = _3263 ? _3283 : _3276;
    assign _3300 = _3260 ? _3299 : _3284;
    assign _3265 = _1793[7:7];
    assign _3264 = _1793[6:6];
    assign _3266 = _3264 | _3265;
    assign _3262 = _1793[5:5];
    assign _3261 = _1793[4:4];
    assign _3263 = _3261 | _3262;
    assign _3267 = _3263 | _3266;
    assign _3258 = _1793[3:3];
    assign _3257 = _1793[2:2];
    assign _3259 = _3257 | _3258;
    assign _3255 = _1793[1:1];
    assign _3254 = _1793[0:0];
    assign _3256 = _3254 | _3255;
    assign _3260 = _3256 | _3259;
    assign _3268 = _3260 | _3267;
    assign _3301 = _3268 ? _3300 : _711;
    assign _3038 = _3025 + _752;
    assign _3034 = _3025 == _2520;
    assign _3035 = ~ _3034;
    assign _3032 = f_changed[0:0];
    assign _3036 = _3032 & _3035;
    assign _3039 = _3036 ? _3038 : _3025;
    assign _3029 = f_changed[0:0];
    assign _3030 = ~ _3029;
    assign _3028 = f_chg_now[0:0];
    assign _3031 = _3028 & _3030;
    assign _3041 = _3031 ? _752 : _3039;
    assign _3022 = _1267 == _2780;
    assign _3027 = _3022 ? _711 : _3025;
    assign _3021 = _1267 == _2779;
    assign _3042 = _3021 ? _3041 : _3027;
    assign _86 = _3042;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3025 <= _711;
        else
            _3025 <= _86;
    end
    assign _3243 = f_watch[0:0];
    assign _3242 = f_changed[0:0];
    assign _3244 = _3242 & _3243;
    assign _3246 = _3244 ? _3025 : _711;
    assign _3060 = _3047 + _752;
    assign _3056 = _3047 == _2520;
    assign _3057 = ~ _3056;
    assign _3054 = f_changed[1:1];
    assign _3058 = _3054 & _3057;
    assign _3061 = _3058 ? _3060 : _3047;
    assign _3051 = f_changed[1:1];
    assign _3052 = ~ _3051;
    assign _3050 = f_chg_now[1:1];
    assign _3053 = _3050 & _3052;
    assign _3063 = _3053 ? _752 : _3061;
    assign _3044 = _1267 == _2780;
    assign _3049 = _3044 ? _711 : _3047;
    assign _3043 = _1267 == _2779;
    assign _3064 = _3043 ? _3063 : _3049;
    assign _87 = _3064;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3047 <= _711;
        else
            _3047 <= _87;
    end
    assign _3238 = f_watch[1:1];
    assign _3237 = f_changed[1:1];
    assign _3239 = _3237 & _3238;
    assign _3241 = _3239 ? _3047 : _711;
    assign _3247 = _3241 < _3246;
    assign _3248 = _3247 ? _3246 : _3241;
    assign _3082 = _3069 + _752;
    assign _3078 = _3069 == _2520;
    assign _3079 = ~ _3078;
    assign _3076 = f_changed[2:2];
    assign _3080 = _3076 & _3079;
    assign _3083 = _3080 ? _3082 : _3069;
    assign _3073 = f_changed[2:2];
    assign _3074 = ~ _3073;
    assign _3072 = f_chg_now[2:2];
    assign _3075 = _3072 & _3074;
    assign _3085 = _3075 ? _752 : _3083;
    assign _3066 = _1267 == _2780;
    assign _3071 = _3066 ? _711 : _3069;
    assign _3065 = _1267 == _2779;
    assign _3086 = _3065 ? _3085 : _3071;
    assign _88 = _3086;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3069 <= _711;
        else
            _3069 <= _88;
    end
    assign _3231 = f_watch[2:2];
    assign _3230 = f_changed[2:2];
    assign _3232 = _3230 & _3231;
    assign _3234 = _3232 ? _3069 : _711;
    assign _3104 = _3091 + _752;
    assign _3100 = _3091 == _2520;
    assign _3101 = ~ _3100;
    assign _3098 = f_changed[3:3];
    assign _3102 = _3098 & _3101;
    assign _3105 = _3102 ? _3104 : _3091;
    assign _3095 = f_changed[3:3];
    assign _3096 = ~ _3095;
    assign _3094 = f_chg_now[3:3];
    assign _3097 = _3094 & _3096;
    assign _3107 = _3097 ? _752 : _3105;
    assign _3088 = _1267 == _2780;
    assign _3093 = _3088 ? _711 : _3091;
    assign _3087 = _1267 == _2779;
    assign _3108 = _3087 ? _3107 : _3093;
    assign _89 = _3108;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3091 <= _711;
        else
            _3091 <= _89;
    end
    assign _3226 = f_watch[3:3];
    assign _3225 = f_changed[3:3];
    assign _3227 = _3225 & _3226;
    assign _3229 = _3227 ? _3091 : _711;
    assign _3235 = _3229 < _3234;
    assign _3236 = _3235 ? _3234 : _3229;
    assign _3249 = _3236 < _3248;
    assign _3250 = _3249 ? _3248 : _3236;
    assign _3126 = _3113 + _752;
    assign _3122 = _3113 == _2520;
    assign _3123 = ~ _3122;
    assign _3120 = f_changed[4:4];
    assign _3124 = _3120 & _3123;
    assign _3127 = _3124 ? _3126 : _3113;
    assign _3117 = f_changed[4:4];
    assign _3118 = ~ _3117;
    assign _3116 = f_chg_now[4:4];
    assign _3119 = _3116 & _3118;
    assign _3129 = _3119 ? _752 : _3127;
    assign _3110 = _1267 == _2780;
    assign _3115 = _3110 ? _711 : _3113;
    assign _3109 = _1267 == _2779;
    assign _3130 = _3109 ? _3129 : _3115;
    assign _90 = _3130;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3113 <= _711;
        else
            _3113 <= _90;
    end
    assign _3217 = f_watch[4:4];
    assign _3216 = f_changed[4:4];
    assign _3218 = _3216 & _3217;
    assign _3220 = _3218 ? _3113 : _711;
    assign _3148 = _3135 + _752;
    assign _3144 = _3135 == _2520;
    assign _3145 = ~ _3144;
    assign _3142 = f_changed[5:5];
    assign _3146 = _3142 & _3145;
    assign _3149 = _3146 ? _3148 : _3135;
    assign _3139 = f_changed[5:5];
    assign _3140 = ~ _3139;
    assign _3138 = f_chg_now[5:5];
    assign _3141 = _3138 & _3140;
    assign _3151 = _3141 ? _752 : _3149;
    assign _3132 = _1267 == _2780;
    assign _3137 = _3132 ? _711 : _3135;
    assign _3131 = _1267 == _2779;
    assign _3152 = _3131 ? _3151 : _3137;
    assign _91 = _3152;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3135 <= _711;
        else
            _3135 <= _91;
    end
    assign _3212 = f_watch[5:5];
    assign _3211 = f_changed[5:5];
    assign _3213 = _3211 & _3212;
    assign _3215 = _3213 ? _3135 : _711;
    assign _3221 = _3215 < _3220;
    assign _3222 = _3221 ? _3220 : _3215;
    assign _3170 = _3157 + _752;
    assign _3166 = _3157 == _2520;
    assign _3167 = ~ _3166;
    assign _3164 = f_changed[6:6];
    assign _3168 = _3164 & _3167;
    assign _3171 = _3168 ? _3170 : _3157;
    assign _3161 = f_changed[6:6];
    assign _3162 = ~ _3161;
    assign _3160 = f_chg_now[6:6];
    assign _3163 = _3160 & _3162;
    assign _3173 = _3163 ? _752 : _3171;
    assign _3154 = _1267 == _2780;
    assign _3159 = _3154 ? _711 : _3157;
    assign _3153 = _1267 == _2779;
    assign _3174 = _3153 ? _3173 : _3159;
    assign _92 = _3174;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3157 <= _711;
        else
            _3157 <= _92;
    end
    assign _3205 = f_watch[6:6];
    assign _3204 = f_changed[6:6];
    assign _3206 = _3204 & _3205;
    assign _3208 = _3206 ? _3157 : _711;
    assign _3192 = _3179 + _752;
    assign _3188 = _3179 == _2520;
    assign _3189 = ~ _3188;
    assign _3186 = f_changed[7:7];
    assign _3190 = _3186 & _3189;
    assign _3193 = _3190 ? _3192 : _3179;
    assign _3183 = f_changed[7:7];
    assign _3184 = ~ _3183;
    assign _3182 = f_chg_now[7:7];
    assign _3185 = _3182 & _3184;
    assign _3195 = _3185 ? _752 : _3193;
    assign _3176 = _1267 == _2780;
    assign _3181 = _3176 ? _711 : _3179;
    assign _3175 = _1267 == _2779;
    assign _3196 = _3175 ? _3195 : _3181;
    assign _93 = _3196;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3179 <= _711;
        else
            _3179 <= _93;
    end
    assign _3200 = f_watch[7:7];
    assign _3199 = f_changed[7:7];
    assign _3201 = _3199 & _3200;
    assign _3203 = _3201 ? _3179 : _711;
    assign _3209 = _3203 < _3208;
    assign _3210 = _3209 ? _3208 : _3203;
    assign _3223 = _3210 < _3222;
    assign _3224 = _3223 ? _3222 : _3210;
    assign _3251 = _3224 < _3250;
    assign _3252 = _3251 ? _3250 : _3224;
    assign _3253 = f_unexp_now ? _3252 : _711;
    assign _3302 = f_amb_now ? _3301 : _3253;
    assign _3197 = ts_reg[2:0];
    assign _3303 = _3197 < _3302;
    assign _3306 = _3303 ? ts_hi_m1 : _3304;
    assign _3308 = { _3306,
                     _3307 };
    assign _3312 = { _3308,
                     _1293,
                     _3311,
                     _1328 };
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3315 <= _3377;
        else
            _3315 <= _3312;
    end
    assign _94 = _3315;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3339 <= _3377;
        else
            if (_3338)
                _3339 <= _94;
    end
    assign _3332 = _3330 + _752;
    assign _2718 = 4'b0000;
    assign _3321 = 4'b0001;
    assign _3322 = _95 + _3321;
    assign _3320 = _95 - _3321;
    assign _3323 = _2833 ? _3322 : _3320;
    assign _2367 = 4'b1000;
    assign _2368 = _95 == _2367;
    assign _2832 = ~ _2368;
    assign _2833 = _295 & _2832;
    assign _3318 = _2833 ^ _3317;
    assign _3324 = _3318 ? _3323 : _95;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3327 <= _2718;
        else
            _3327 <= _3324;
    end
    assign _95 = _3327;
    assign _2719 = _95 == _2718;
    assign _3316 = ~ _2719;
    assign _97 = host_vlog_pop;
    assign _3317 = _97 & _3316;
    assign _3333 = _3317 ? _3332 : _3330;
    assign _98 = _3333;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3330 <= _711;
        else
            _3330 <= _98;
    end
    always @* begin
        case (_3330)
        0:
            _3382 = _3339;
        1:
            _3382 = _3345;
        2:
            _3382 = _3351;
        3:
            _3382 = _3357;
        4:
            _3382 = _3363;
        5:
            _3382 = _3369;
        6:
            _3382 = _3375;
        default:
            _3382 = _3381;
        endcase
    end
    assign _3594 = 5'b11111;
    assign _3595 = _101 == _3594;
    assign _3596 = _3388 & _3595;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3597 <= _478;
        else
            if (_3596)
                _3597 <= _298;
    end
    assign _3588 = 5'b11110;
    assign _3589 = _101 == _3588;
    assign _3590 = _3388 & _3589;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3591 <= _478;
        else
            if (_3590)
                _3591 <= _298;
    end
    assign _3582 = 5'b11101;
    assign _3583 = _101 == _3582;
    assign _3584 = _3388 & _3583;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3585 <= _478;
        else
            if (_3584)
                _3585 <= _298;
    end
    assign _3576 = 5'b11100;
    assign _3577 = _101 == _3576;
    assign _3578 = _3388 & _3577;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3579 <= _478;
        else
            if (_3578)
                _3579 <= _298;
    end
    assign _3570 = 5'b11011;
    assign _3571 = _101 == _3570;
    assign _3572 = _3388 & _3571;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3573 <= _478;
        else
            if (_3572)
                _3573 <= _298;
    end
    assign _3564 = 5'b11010;
    assign _3565 = _101 == _3564;
    assign _3566 = _3388 & _3565;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3567 <= _478;
        else
            if (_3566)
                _3567 <= _298;
    end
    assign _3558 = 5'b11001;
    assign _3559 = _101 == _3558;
    assign _3560 = _3388 & _3559;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3561 <= _478;
        else
            if (_3560)
                _3561 <= _298;
    end
    assign _3552 = 5'b11000;
    assign _3553 = _101 == _3552;
    assign _3554 = _3388 & _3553;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3555 <= _478;
        else
            if (_3554)
                _3555 <= _298;
    end
    assign _3546 = 5'b10111;
    assign _3547 = _101 == _3546;
    assign _3548 = _3388 & _3547;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3549 <= _478;
        else
            if (_3548)
                _3549 <= _298;
    end
    assign _3540 = 5'b10110;
    assign _3541 = _101 == _3540;
    assign _3542 = _3388 & _3541;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3543 <= _478;
        else
            if (_3542)
                _3543 <= _298;
    end
    assign _3534 = 5'b10101;
    assign _3535 = _101 == _3534;
    assign _3536 = _3388 & _3535;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3537 <= _478;
        else
            if (_3536)
                _3537 <= _298;
    end
    assign _3528 = 5'b10100;
    assign _3529 = _101 == _3528;
    assign _3530 = _3388 & _3529;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3531 <= _478;
        else
            if (_3530)
                _3531 <= _298;
    end
    assign _3522 = 5'b10011;
    assign _3523 = _101 == _3522;
    assign _3524 = _3388 & _3523;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3525 <= _478;
        else
            if (_3524)
                _3525 <= _298;
    end
    assign _3516 = 5'b10010;
    assign _3517 = _101 == _3516;
    assign _3518 = _3388 & _3517;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3519 <= _478;
        else
            if (_3518)
                _3519 <= _298;
    end
    assign _3510 = 5'b10001;
    assign _3511 = _101 == _3510;
    assign _3512 = _3388 & _3511;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3513 <= _478;
        else
            if (_3512)
                _3513 <= _298;
    end
    assign _3504 = 5'b10000;
    assign _3505 = _101 == _3504;
    assign _3506 = _3388 & _3505;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3507 <= _478;
        else
            if (_3506)
                _3507 <= _298;
    end
    assign _3498 = 5'b01111;
    assign _3499 = _101 == _3498;
    assign _3500 = _3388 & _3499;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3501 <= _478;
        else
            if (_3500)
                _3501 <= _298;
    end
    assign _3492 = 5'b01110;
    assign _3493 = _101 == _3492;
    assign _3494 = _3388 & _3493;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3495 <= _478;
        else
            if (_3494)
                _3495 <= _298;
    end
    assign _3486 = 5'b01101;
    assign _3487 = _101 == _3486;
    assign _3488 = _3388 & _3487;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3489 <= _478;
        else
            if (_3488)
                _3489 <= _298;
    end
    assign _3480 = 5'b01100;
    assign _3481 = _101 == _3480;
    assign _3482 = _3388 & _3481;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3483 <= _478;
        else
            if (_3482)
                _3483 <= _298;
    end
    assign _3474 = 5'b01011;
    assign _3475 = _101 == _3474;
    assign _3476 = _3388 & _3475;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3477 <= _478;
        else
            if (_3476)
                _3477 <= _298;
    end
    assign _3468 = 5'b01010;
    assign _3469 = _101 == _3468;
    assign _3470 = _3388 & _3469;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3471 <= _478;
        else
            if (_3470)
                _3471 <= _298;
    end
    assign _3462 = 5'b01001;
    assign _3463 = _101 == _3462;
    assign _3464 = _3388 & _3463;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3465 <= _478;
        else
            if (_3464)
                _3465 <= _298;
    end
    assign _3456 = 5'b01000;
    assign _3457 = _101 == _3456;
    assign _3458 = _3388 & _3457;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3459 <= _478;
        else
            if (_3458)
                _3459 <= _298;
    end
    assign _3450 = 5'b00111;
    assign _3451 = _101 == _3450;
    assign _3452 = _3388 & _3451;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3453 <= _478;
        else
            if (_3452)
                _3453 <= _298;
    end
    assign _3444 = 5'b00110;
    assign _3445 = _101 == _3444;
    assign _3446 = _3388 & _3445;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3447 <= _478;
        else
            if (_3446)
                _3447 <= _298;
    end
    assign _3438 = 5'b00101;
    assign _3439 = _101 == _3438;
    assign _3440 = _3388 & _3439;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3441 <= _478;
        else
            if (_3440)
                _3441 <= _298;
    end
    assign _3432 = 5'b00100;
    assign _3433 = _101 == _3432;
    assign _3434 = _3388 & _3433;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3435 <= _478;
        else
            if (_3434)
                _3435 <= _298;
    end
    assign _3426 = 5'b00011;
    assign _3427 = _101 == _3426;
    assign _3428 = _3388 & _3427;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3429 <= _478;
        else
            if (_3428)
                _3429 <= _298;
    end
    assign _3420 = 5'b00010;
    assign _3421 = _101 == _3420;
    assign _3422 = _3388 & _3421;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3423 <= _478;
        else
            if (_3422)
                _3423 <= _298;
    end
    assign _3415 = _101 == _2708;
    assign _3416 = _3388 & _3415;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3417 <= _478;
        else
            if (_3416)
                _3417 <= _298;
    end
    assign _3395 = f_rx_rc[4:0];
    assign _3396 = _3394 + _3395;
    assign _3390 = _101 + _2708;
    assign _3391 = _3388 ? _3390 : _101;
    assign _3397 = _296 ? _3396 : _3391;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3400 <= _2706;
        else
            _3400 <= _3397;
    end
    assign _101 = _3400;
    assign _3409 = _101 == _2706;
    assign _3410 = _3388 & _3409;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3411 <= _478;
        else
            if (_3410)
                _3411 <= _298;
    end
    assign _3404 = _3394 + _2708;
    assign _3405 = _3402 ? _3404 : _3394;
    assign _102 = _3405;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3394 <= _2706;
        else
            _3394 <= _102;
    end
    always @* begin
        case (_3394)
        0:
            _3598 = _3411;
        1:
            _3598 = _3417;
        2:
            _3598 = _3423;
        3:
            _3598 = _3429;
        4:
            _3598 = _3435;
        5:
            _3598 = _3441;
        6:
            _3598 = _3447;
        7:
            _3598 = _3453;
        8:
            _3598 = _3459;
        9:
            _3598 = _3465;
        10:
            _3598 = _3471;
        11:
            _3598 = _3477;
        12:
            _3598 = _3483;
        13:
            _3598 = _3489;
        14:
            _3598 = _3495;
        15:
            _3598 = _3501;
        16:
            _3598 = _3507;
        17:
            _3598 = _3513;
        18:
            _3598 = _3519;
        19:
            _3598 = _3525;
        20:
            _3598 = _3531;
        21:
            _3598 = _3537;
        22:
            _3598 = _3543;
        23:
            _3598 = _3549;
        24:
            _3598 = _3555;
        25:
            _3598 = _3561;
        26:
            _3598 = _3567;
        27:
            _3598 = _3573;
        28:
            _3598 = _3579;
        29:
            _3598 = _3585;
        30:
            _3598 = _3591;
        default:
            _3598 = _3597;
        endcase
    end
    assign _3599 = 32'b00000000000000000000000000000001;
    assign _3600 = ts_reg + _3599;
    assign _106 = _3600;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            ts_reg <= _2823;
        else
            ts_reg <= _106;
    end
    assign _3602 = 2'b00;
    assign _3309 = { _2683,
                     f_unexp_now };
    assign _3311 = f_amb_now ? _3602 : _3309;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3603 <= _3602;
        else
            _3603 <= _3311;
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3606 <= _2458;
        else
            _3606 <= f_viol_now;
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3609 <= _3602;
        else
            _3609 <= f_winner;
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3612 <= _2458;
        else
            _3612 <= _2305;
    end
    assign _3613 = _1413[60:60];
    assign _3614 = f_in_eval & _3613;
    assign _3615 = ~ _2475;
    assign _3766 = _119 & _3765;
    assign _3767 = ~ _3766;
    assign _3640 = _2413[23:16];
    assign _3639 = _1413[23:16];
    assign _3641 = _1295 ? _3640 : _3639;
    assign _3637 = _1787[86:79];
    assign _3636 = _1781[86:79];
    assign _3635 = _1775[86:79];
    assign _3634 = _1324[86:79];
    always @* begin
        case (f_winner)
        0:
            _3638 = _3634;
        1:
            _3638 = _3635;
        2:
            _3638 = _3636;
        default:
            _3638 = _3637;
        endcase
    end
    assign _3642 = f_entry_now ? _3641 : _3638;
    assign _3643 = _3642 & f_a_mask;
    assign _3632 = ~ f_a_mask;
    assign _3633 = f_poe & _3632;
    assign _3644 = _3633 | _3643;
    assign _3684 = _3644 | _3683;
    assign _3685 = _3619 ? _3684 : f_poe;
    assign _3687 = _445 ? _478 : _3685;
    assign _3689 = _2553 ? _478 : _3687;
    assign _116 = _3689;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_poe <= _478;
        else
            f_poe <= _116;
    end
    assign _3768 = f_poe & _3767;
    assign _119 = host_open_drain;
    assign _6477 = ~ _119;
    assign _3763 = f_lane1_out & _3757;
    assign _3762 = ~ f_lane1_out;
    assign _3760 = ~ f_lane0_out;
    assign _3761 = _3760 & _3757;
    assign _3759 = f_lane0_out & _3757;
    assign _3758 = ~ f_lane0_out;
    assign _3757 = f_pout[0:0];
    assign _3756 = _455[2:0];
    always @* begin
        case (_3756)
        0:
            _3764 = _3757;
        1:
            _3764 = f_lane0_out;
        2:
            _3764 = _3758;
        3:
            _3764 = _3759;
        4:
            _3764 = _3761;
        5:
            _3764 = f_lane1_out;
        6:
            _3764 = _3762;
        default:
            _3764 = _3763;
        endcase
    end
    assign _3754 = f_lane1_out & _3748;
    assign _3753 = ~ f_lane1_out;
    assign _3751 = ~ f_lane0_out;
    assign _3752 = _3751 & _3748;
    assign _3750 = f_lane0_out & _3748;
    assign _3749 = ~ f_lane0_out;
    assign _3748 = f_pout[1:1];
    assign _3747 = _455[5:3];
    always @* begin
        case (_3747)
        0:
            _3755 = _3748;
        1:
            _3755 = f_lane0_out;
        2:
            _3755 = _3749;
        3:
            _3755 = _3750;
        4:
            _3755 = _3752;
        5:
            _3755 = f_lane1_out;
        6:
            _3755 = _3753;
        default:
            _3755 = _3754;
        endcase
    end
    assign _3745 = f_lane1_out & _3739;
    assign _3744 = ~ f_lane1_out;
    assign _3742 = ~ f_lane0_out;
    assign _3743 = _3742 & _3739;
    assign _3741 = f_lane0_out & _3739;
    assign _3740 = ~ f_lane0_out;
    assign _3739 = f_pout[2:2];
    assign _3738 = _455[8:6];
    always @* begin
        case (_3738)
        0:
            _3746 = _3739;
        1:
            _3746 = f_lane0_out;
        2:
            _3746 = _3740;
        3:
            _3746 = _3741;
        4:
            _3746 = _3743;
        5:
            _3746 = f_lane1_out;
        6:
            _3746 = _3744;
        default:
            _3746 = _3745;
        endcase
    end
    assign _3736 = f_lane1_out & _3730;
    assign _3735 = ~ f_lane1_out;
    assign _3733 = ~ f_lane0_out;
    assign _3734 = _3733 & _3730;
    assign _3732 = f_lane0_out & _3730;
    assign _3731 = ~ f_lane0_out;
    assign _3730 = f_pout[3:3];
    assign _3729 = _455[11:9];
    always @* begin
        case (_3729)
        0:
            _3737 = _3730;
        1:
            _3737 = f_lane0_out;
        2:
            _3737 = _3731;
        3:
            _3737 = _3732;
        4:
            _3737 = _3734;
        5:
            _3737 = f_lane1_out;
        6:
            _3737 = _3735;
        default:
            _3737 = _3736;
        endcase
    end
    assign _3727 = f_lane1_out & _3721;
    assign _3726 = ~ f_lane1_out;
    assign _3724 = ~ f_lane0_out;
    assign _3725 = _3724 & _3721;
    assign _3723 = f_lane0_out & _3721;
    assign _3722 = ~ f_lane0_out;
    assign _3721 = f_pout[4:4];
    assign _3720 = _455[14:12];
    always @* begin
        case (_3720)
        0:
            _3728 = _3721;
        1:
            _3728 = f_lane0_out;
        2:
            _3728 = _3722;
        3:
            _3728 = _3723;
        4:
            _3728 = _3725;
        5:
            _3728 = f_lane1_out;
        6:
            _3728 = _3726;
        default:
            _3728 = _3727;
        endcase
    end
    assign _3718 = f_lane1_out & _3712;
    assign _3717 = ~ f_lane1_out;
    assign _3715 = ~ f_lane0_out;
    assign _3716 = _3715 & _3712;
    assign _3714 = f_lane0_out & _3712;
    assign _3713 = ~ f_lane0_out;
    assign _3712 = f_pout[5:5];
    assign _3711 = _455[17:15];
    always @* begin
        case (_3711)
        0:
            _3719 = _3712;
        1:
            _3719 = f_lane0_out;
        2:
            _3719 = _3713;
        3:
            _3719 = _3714;
        4:
            _3719 = _3716;
        5:
            _3719 = f_lane1_out;
        6:
            _3719 = _3717;
        default:
            _3719 = _3718;
        endcase
    end
    assign _3709 = f_lane1_out & _3703;
    assign _3708 = ~ f_lane1_out;
    assign _3706 = ~ f_lane0_out;
    assign _3707 = _3706 & _3703;
    assign _3705 = f_lane0_out & _3703;
    assign _3704 = ~ f_lane0_out;
    assign _3703 = f_pout[6:6];
    assign _3702 = _455[20:18];
    always @* begin
        case (_3702)
        0:
            _3710 = _3703;
        1:
            _3710 = f_lane0_out;
        2:
            _3710 = _3704;
        3:
            _3710 = _3705;
        4:
            _3710 = _3707;
        5:
            _3710 = f_lane1_out;
        6:
            _3710 = _3708;
        default:
            _3710 = _3709;
        endcase
    end
    assign _3700 = f_lane1_out & _3694;
    assign _3699 = ~ f_lane1_out;
    assign _3697 = ~ f_lane0_out;
    assign _3698 = _3697 & _3694;
    assign _3696 = f_lane0_out & _3694;
    assign _3695 = ~ f_lane0_out;
    assign _6468 = _6467[3:0];
    assign _6470 = { _6468,
                     _2718 };
    assign _6464 = _6463[5:0];
    assign _6466 = { _6464,
                     _3602 };
    assign _6460 = f_tx_sr[6:0];
    assign _6462 = { _6460,
                     _2458 };
    assign _6459 = f_w_tx_pin[0:0];
    assign _6463 = _6459 ? _6462 : f_tx_sr;
    assign _6458 = f_w_tx_pin[1:1];
    assign _6467 = _6458 ? _6466 : _6463;
    assign _6457 = f_w_tx_pin[2:2];
    assign _6471 = _6457 ? _6470 : _6467;
    assign _6472 = _6471 & _3683;
    assign _3679 = _3678[3:0];
    assign _3681 = { _3679,
                     _2718 };
    assign _3675 = _3674[5:0];
    assign _3677 = { _3675,
                     _3602 };
    assign _3671 = _3670[6:0];
    assign _3673 = { _3671,
                     _2458 };
    assign _3668 = 8'b00001111;
    assign _3667 = 8'b00000011;
    always @* begin
        case (_3665)
        0:
            _3670 = _1139;
        1:
            _3670 = _3667;
        2:
            _3670 = _3668;
        default:
            _3670 = _1135;
        endcase
    end
    assign _3660 = f_w_tx_pin[0:0];
    assign _3674 = _3660 ? _3673 : _3670;
    assign _3659 = f_w_tx_pin[1:1];
    assign _3678 = _3659 ? _3677 : _3674;
    assign _3658 = f_w_tx_pin[2:2];
    assign _3682 = _3658 ? _3681 : _3678;
    assign _3645 = ~ f_entry_now;
    assign f_a_tx_en = _3645 & _3650;
    assign _3683 = f_a_tx_en ? _3682 : _478;
    assign _6455 = ~ _3683;
    assign _6450 = _2413[15:8];
    assign _6449 = _1413[15:8];
    assign _6451 = _1295 ? _6450 : _6449;
    assign _6447 = _1787[78:71];
    assign _6446 = _1781[78:71];
    assign _6445 = _1775[78:71];
    assign _6444 = _1324[78:71];
    always @* begin
        case (f_winner)
        0:
            _6448 = _6444;
        1:
            _6448 = _6445;
        2:
            _6448 = _6446;
        default:
            _6448 = _6447;
        endcase
    end
    assign _6452 = f_entry_now ? _6451 : _6448;
    assign _6453 = _6452 & f_a_mask;
    assign _3629 = _2413[7:0];
    assign _3628 = _1413[7:0];
    assign _3630 = _1295 ? _3629 : _3628;
    assign _3626 = _1787[70:63];
    assign _3625 = _1781[70:63];
    assign _3624 = _1775[70:63];
    assign _3623 = _1324[70:63];
    always @* begin
        case (f_winner)
        0:
            _3627 = _3623;
        1:
            _3627 = _3624;
        2:
            _3627 = _3625;
        default:
            _3627 = _3626;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3630 : _3627;
    assign _6442 = ~ f_a_mask;
    assign _6443 = f_pout & _6442;
    assign _6454 = _6443 | _6453;
    assign _6456 = _6454 & _6455;
    assign _6473 = _6456 | _6472;
    assign _3617 = _1716 == _3602;
    assign f_drive = _3617 | _1718;
    assign _3619 = f_act_en & f_drive;
    assign _6474 = _3619 ? _6473 : f_pout;
    assign _2496 = { gnd,
                     _430 };
    assign _2497 = _2496 < _460;
    assign _2494 = { gnd,
                     _127 };
    assign _2495 = _2494 < _460;
    assign _2498 = _2495 & _2497;
    assign _121 = host_crc_expect;
    assign _6435 = 32'b11111111111111111111111111111111;
    assign _3883 = 32'b11101101101110001000001100100000;
    assign _3881 = _3875[31:1];
    assign _3882 = { _2458,
                     _3881 };
    assign _3884 = _3882 ^ _3883;
    assign _3878 = _3875[31:1];
    assign _3879 = { _2458,
                     _3878 };
    assign _3871 = _3865[31:1];
    assign _3872 = { _2458,
                     _3871 };
    assign _3874 = _3872 ^ _3883;
    assign _3868 = _3865[31:1];
    assign _3869 = { _2458,
                     _3868 };
    assign _3861 = _3855[31:1];
    assign _3862 = { _2458,
                     _3861 };
    assign _3864 = _3862 ^ _3883;
    assign _3858 = _3855[31:1];
    assign _3859 = { _2458,
                     _3858 };
    assign _3851 = _3845[31:1];
    assign _3852 = { _2458,
                     _3851 };
    assign _3854 = _3852 ^ _3883;
    assign _3848 = _3845[31:1];
    assign _3849 = { _2458,
                     _3848 };
    assign _3841 = _3835[31:1];
    assign _3842 = { _2458,
                     _3841 };
    assign _3844 = _3842 ^ _3883;
    assign _3838 = _3835[31:1];
    assign _3839 = { _2458,
                     _3838 };
    assign _3831 = _3825[31:1];
    assign _3832 = { _2458,
                     _3831 };
    assign _3834 = _3832 ^ _3883;
    assign _3828 = _3825[31:1];
    assign _3829 = { _2458,
                     _3828 };
    assign _3821 = _3815[31:1];
    assign _3822 = { _2458,
                     _3821 };
    assign _3824 = _3822 ^ _3883;
    assign _3818 = _3815[31:1];
    assign _3819 = { _2458,
                     _3818 };
    assign _3811 = _3805[31:1];
    assign _3812 = { _2458,
                     _3811 };
    assign _3814 = _3812 ^ _3883;
    assign _3808 = _3805[31:1];
    assign _3809 = { _2458,
                     _3808 };
    assign _3802 = _250[127:120];
    assign _3801 = _250[119:112];
    assign _3800 = _250[111:104];
    assign _3799 = _250[103:96];
    assign _3798 = _250[95:88];
    assign _3797 = _250[87:80];
    assign _3796 = _250[79:72];
    assign _3795 = _250[71:64];
    assign _3794 = _250[63:56];
    assign _3793 = _250[55:48];
    assign _3792 = _250[47:40];
    assign _3791 = _250[39:32];
    assign _3790 = _250[31:24];
    assign _3789 = _250[23:16];
    assign _3788 = _250[15:8];
    assign _3787 = _250[7:0];
    assign _3784 = f_sw_cnt[3:0];
    assign _3786 = _3784 - _3321;
    always @* begin
        case (_3786)
        0:
            _3803 = _3787;
        1:
            _3803 = _3788;
        2:
            _3803 = _3789;
        3:
            _3803 = _3790;
        4:
            _3803 = _3791;
        5:
            _3803 = _3792;
        6:
            _3803 = _3793;
        7:
            _3803 = _3794;
        8:
            _3803 = _3795;
        9:
            _3803 = _3796;
        10:
            _3803 = _3797;
        11:
            _3803 = _3798;
        12:
            _3803 = _3799;
        13:
            _3803 = _3800;
        14:
            _3803 = _3801;
        default:
            _3803 = _3802;
        endcase
    end
    assign _3783 = 24'b000000000000000000000000;
    assign _3804 = { _3783,
                     _3803 };
    assign _3781 = f_sw_cnt == _2750;
    assign _3782 = ~ _3781;
    assign _3886 = _3782 ? _3885 : _3776;
    assign _3776 = _3771 ? _6435 : _3774;
    assign _3887 = f_sweeping ? _3886 : _3776;
    assign _122 = _3887;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _3774 <= _6435;
        else
            _3774 <= _122;
    end
    assign _3805 = _3774 ^ _3804;
    assign _3806 = _3805[0:0];
    assign _3815 = _3806 ? _3814 : _3809;
    assign _3816 = _3815[0:0];
    assign _3825 = _3816 ? _3824 : _3819;
    assign _3826 = _3825[0:0];
    assign _3835 = _3826 ? _3834 : _3829;
    assign _3836 = _3835[0:0];
    assign _3845 = _3836 ? _3844 : _3839;
    assign _3846 = _3845[0:0];
    assign _3855 = _3846 ? _3854 : _3849;
    assign _3856 = _3855[0:0];
    assign _3865 = _3856 ? _3864 : _3859;
    assign _3866 = _3865[0:0];
    assign _3875 = _3866 ? _3874 : _3869;
    assign _3876 = _3875[0:0];
    assign _3885 = _3876 ? _3884 : _3879;
    assign _6436 = _3885 ^ _6435;
    assign f_sw_match = _6436 == _121;
    assign _6438 = f_sw_last ? f_sw_match : _6434;
    assign _6440 = _6422 ? _2458 : _6438;
    assign _6429 = f_store_we | _124;
    assign _6430 = _6429 | f_spec_we;
    assign _6432 = _6430 ? _2458 : f_image_valid;
    assign _6434 = _3771 ? _2458 : _6432;
    assign f_sw_last = f_sw_cnt == _2512;
    assign _6425 = f_sw_last ? _2458 : _6418;
    assign _124 = host_crc_expect_we;
    assign _6419 = _452 | _418;
    assign _6420 = _6419 | _124;
    assign _6421 = _6420 | f_spec_we;
    assign _6422 = f_sweeping & _6421;
    assign _6427 = _6422 ? _2458 : _6425;
    assign _3770 = ~ f_sweeping;
    assign _6411 = f_entry_now ? _2780 : _1267;
    assign _6407 = _6342 ? _2779 : _1267;
    assign _2695 = 2'b11;
    assign _6398 = f_policy == _2695;
    assign _6400 = _6398 ? _3602 : _1267;
    assign _6397 = f_policy == _2780;
    assign _6402 = _6397 ? _2779 : _6400;
    assign _6396 = f_policy == _3602;
    assign _6404 = _6396 ? _3602 : _6402;
    assign _6405 = f_viol_now ? _6404 : _1267;
    assign _2300 = f_chgmask3 & f_multi_eff;
    assign _2302 = _2300 == _478;
    assign _2293 = _2245 == _2732;
    assign _2288 = 16'b0000000000000000;
    assign _2289 = _2245 == _2288;
    assign _2290 = _2289 & _2270;
    assign _2287 = _2157 == _2241;
    assign _2291 = _2287 | _2290;
    assign _2294 = _2156 ? _2293 : _2291;
    assign _2284 = _1745[3:0];
    assign _2286 = _2284 == _2718;
    assign _2295 = _2286 | _2294;
    assign _2282 = _2245 == _2732;
    assign _2278 = _2245 == _2288;
    assign _2279 = _2278 & _2270;
    assign _2276 = _2157 == _2241;
    assign _2280 = _2276 | _2279;
    assign _2283 = _2156 ? _2282 : _2280;
    assign _2274 = _2225 == _2732;
    assign _2269 = { _2750,
                     f_adjage3 };
    assign _2270 = _2154 < _2269;
    assign _2264 = _2225 == _2288;
    assign _2271 = _2264 & _2270;
    assign _2262 = _2157 == _2222;
    assign _2272 = _2262 | _2271;
    assign _2275 = _2156 ? _2274 : _2272;
    assign _2261 = _1787[104:103];
    always @* begin
        case (_2261)
        0:
            _2296 = vdd;
        1:
            _2296 = _2275;
        2:
            _2296 = _2283;
        default:
            _2296 = _2295;
        endcase
    end
    assign _2260 = ~ _1718;
    assign _2297 = _2260 | _2296;
    assign _2245 = _1787[57:42];
    assign _2247 = _2245 == _2732;
    assign _2240 = 17'b00000000000000000;
    assign _2235 = _2167[73:58];
    assign _2233 = _250[73:58];
    assign _2232 = _1313[73:58];
    assign _2230 = f_beat_r == _714;
    assign _2231 = f_in_fetch & _2230;
    assign _2234 = _2231 ? _2233 : _2232;
    assign _2236 = _1374 ? _2235 : _2234;
    assign _2237 = { gnd,
                     _2236 };
    assign _2238 = _2237 + _2218;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2241 <= _2240;
        else
            _2241 <= _2238;
    end
    assign _2242 = _2241 < _2157;
    assign _2243 = ~ _2242;
    assign _2225 = _1787[41:26];
    assign _2227 = _2225 == _2288;
    assign _2171 = 14'b00000000000000;
    assign _2218 = { _2171,
                     _2217 };
    assign _2168 = _2167[57:42];
    assign _2162 = _250[57:42];
    assign _2161 = _1313[57:42];
    assign _2159 = f_beat_r == _714;
    assign _2160 = f_in_fetch & _2159;
    assign _2163 = _2160 ? _2162 : _2161;
    assign _2169 = _1374 ? _2168 : _2163;
    assign _2170 = { gnd,
                     _2169 };
    assign _2219 = _2170 + _2218;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2222 <= _2240;
        else
            _2222 <= _2219;
    end
    assign _2157 = { gnd,
                     _2154 };
    assign _2223 = _2157 < _2222;
    assign _2224 = ~ _2223;
    assign _2228 = _2224 | _2227;
    assign _2244 = _2228 & _2243;
    assign _2153 = _1787[25:24];
    always @* begin
        case (_2153)
        0:
            _2154 = f_clk0;
        1:
            _2154 = _1364;
        2:
            _2154 = _1367;
        default:
            _2154 = _1367;
        endcase
    end
    assign _2156 = _2154 == _2732;
    assign _2248 = _2156 ? _2247 : _2244;
    assign _2147 = f_changed_all & f_chgmask3;
    assign _2149 = _2147 == _478;
    assign _2150 = ~ _2149;
    assign _2146 = f_chgmask3 == _478;
    assign _2151 = _2146 | _2150;
    assign _2140 = _1787[7:0];
    assign _2138 = _1787[15:8];
    assign _2139 = _1328 ^ _2138;
    assign _2141 = _2139 & _2140;
    assign _2143 = _2141 == _478;
    assign _2144 = f_valid3 & _2143;
    assign _2152 = _2144 & _2151;
    assign _2249 = _2152 & _2248;
    assign _2259 = _2249 & _2258;
    assign _2298 = _2259 & _2297;
    assign _2299 = f_in_eval & _2298;
    assign _2303 = _2299 & _2302;
    assign f_fire3 = _2303 & _1802;
    assign _1767 = f_chgmask0 & f_multi_eff;
    assign _1769 = _1767 == _478;
    assign _1755 = _1659 == _2732;
    assign _1751 = _1659 == _2288;
    assign _1752 = _1751 & _1729;
    assign _1749 = _1371 == _1655;
    assign _1753 = _1749 | _1752;
    assign _1756 = _1370 ? _1755 : _1753;
    assign _1746 = _1745[3:0];
    assign _1748 = _1746 == _2718;
    assign _1757 = _1748 | _1756;
    assign _1741 = _1659 == _2732;
    assign _1737 = _1659 == _2288;
    assign _1738 = _1737 & _1729;
    assign _1735 = _1371 == _1655;
    assign _1739 = _1735 | _1738;
    assign _1742 = _1370 ? _1741 : _1739;
    assign _1733 = _1639 == _2732;
    assign _1728 = { _2750,
                     f_adjage0 };
    assign _1729 = _1368 < _1728;
    assign _1723 = _1639 == _2288;
    assign _1730 = _1723 & _1729;
    assign _1721 = _1371 == _1636;
    assign _1731 = _1721 | _1730;
    assign _1734 = _1370 ? _1733 : _1731;
    assign _1720 = _1324[104:103];
    always @* begin
        case (_1720)
        0:
            _1758 = vdd;
        1:
            _1758 = _1734;
        2:
            _1758 = _1742;
        default:
            _1758 = _1757;
        endcase
    end
    assign _1719 = ~ _1718;
    assign _1759 = _1719 | _1758;
    assign _1659 = _1324[57:42];
    assign _1661 = _1659 == _2732;
    assign _1649 = f_shadow0[121:106];
    assign _1647 = _250[121:106];
    assign _1646 = _1322[121:106];
    assign _1644 = f_beat_r == _752;
    assign _1645 = f_in_fetch & _1644;
    assign _1648 = _1645 ? _1647 : _1646;
    assign _1650 = _1374 ? _1649 : _1648;
    assign _1651 = { gnd,
                     _1650 };
    assign _1652 = _1651 + _1632;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1655 <= _2240;
        else
            _1655 <= _1652;
    end
    assign _1656 = _1655 < _1371;
    assign _1657 = ~ _1656;
    assign _1639 = _1324[41:26];
    assign _1641 = _1639 == _2288;
    assign _1632 = { _2171,
                     _1631 };
    assign _1384 = f_shadow0[105:90];
    assign _1379 = _250[105:90];
    assign _1378 = _1322[105:90];
    assign _1376 = f_beat_r == _752;
    assign _1377 = f_in_fetch & _1376;
    assign _1380 = _1377 ? _1379 : _1378;
    assign _1385 = _1374 ? _1384 : _1380;
    assign _1386 = { gnd,
                     _1385 };
    assign _1633 = _1386 + _1632;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1636 <= _2240;
        else
            _1636 <= _1633;
    end
    assign _1371 = { gnd,
                     _1368 };
    assign _1637 = _1371 < _1636;
    assign _1638 = ~ _1637;
    assign _1642 = _1638 | _1641;
    assign _1658 = _1642 & _1657;
    assign _1358 = _1324[25:24];
    always @* begin
        case (_1358)
        0:
            _1368 = f_clk0;
        1:
            _1368 = _1364;
        2:
            _1368 = _1367;
        default:
            _1368 = _1367;
        endcase
    end
    assign _1370 = _1368 == _2732;
    assign _1662 = _1370 ? _1661 : _1658;
    assign _1352 = f_changed_all & f_chgmask0;
    assign _1354 = _1352 == _478;
    assign _1355 = ~ _1354;
    assign _1338 = f_chgmask0 == _478;
    assign _1356 = _1338 | _1355;
    assign _1331 = _1324[7:0];
    assign _1329 = _1324[15:8];
    assign _1330 = _1328 ^ _1329;
    assign _1332 = _1330 & _1331;
    assign _1334 = _1332 == _478;
    assign _1312 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6386 = f_beat_r == _714;
    assign _6387 = _6386 ? _250 : _1313;
    assign _6378 = f_beat_r + _752;
    assign _6380 = _1295 ? _711 : _6378;
    assign _6374 = _6342 ? _711 : f_beat_r;
    assign _6369 = f_policy == _2780;
    assign _6371 = _6369 ? _711 : f_beat_r;
    assign _2686 = f_changed_all & f_watch;
    assign _2688 = _2686 == _478;
    assign _2689 = ~ _2688;
    assign _2684 = ~ _2305;
    assign _2685 = f_in_eval & _2684;
    assign f_unexp_now = _2685 & _2689;
    assign _3891 = ~ f_amb_now;
    assign _3892 = _2683 & _3891;
    assign _3894 = _3892 ? _2460 : _3890;
    assign _3895 = _2305 ? _3890 : _3894;
    assign _3890 = f_act_en ? _2458 : _2681;
    assign _3888 = _1267 == _2780;
    assign _3896 = _3888 ? _3895 : _3890;
    assign _125 = _3896;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2681 <= _2458;
        else
            _2681 <= _125;
    end
    assign _2682 = ~ _2681;
    assign _6363 = { _2750,
                     _3937 };
    assign _6359 = 16'b0000000000000001;
    assign _6360 = f_clk0 + _6359;
    assign _6356 = f_clk0 == _2732;
    assign _6357 = ~ _6356;
    assign _6358 = f_tick & _6357;
    assign _6361 = _6358 ? _6360 : f_clk0;
    assign _6353 = f_a_rst[0:0];
    assign _1301 = f_pf_got == _2526;
    assign _1305 = _1301 & f_pf_infl;
    assign _1299 = f_pf_got[2:2];
    assign _1306 = _1299 | _1305;
    assign _1294 = f_pf_loc == _1293;
    assign _4072 = _4071 == f_pf_loc;
    assign _4073 = ~ _4072;
    assign _4049 = ~ f_pf_on;
    assign _4074 = _4049 | _4073;
    assign _1292 = 6'b000000;
    assign _127 = host_start_loc;
    assign _2132 = f_chgmask2 & f_multi_eff;
    assign _2134 = _2132 == _478;
    assign _2125 = _2077 == _2732;
    assign _2121 = _2077 == _2288;
    assign _2122 = _2121 & _2102;
    assign _2119 = _1990 == _2073;
    assign _2123 = _2119 | _2122;
    assign _2126 = _1989 ? _2125 : _2123;
    assign _2116 = _1745[3:0];
    assign _2118 = _2116 == _2718;
    assign _2127 = _2118 | _2126;
    assign _2114 = _2077 == _2732;
    assign _2110 = _2077 == _2288;
    assign _2111 = _2110 & _2102;
    assign _2108 = _1990 == _2073;
    assign _2112 = _2108 | _2111;
    assign _2115 = _1989 ? _2114 : _2112;
    assign _2106 = _2057 == _2732;
    assign _2101 = { _2750,
                     f_adjage2 };
    assign _2102 = _1987 < _2101;
    assign _2096 = _2057 == _2288;
    assign _2103 = _2096 & _2102;
    assign _2094 = _1990 == _2054;
    assign _2104 = _2094 | _2103;
    assign _2107 = _1989 ? _2106 : _2104;
    assign _2093 = _1781[104:103];
    always @* begin
        case (_2093)
        0:
            _2128 = vdd;
        1:
            _2128 = _2107;
        2:
            _2128 = _2115;
        default:
            _2128 = _2127;
        endcase
    end
    assign _2092 = ~ _1718;
    assign _2129 = _2092 | _2128;
    assign _2077 = _1781[57:42];
    assign _2079 = _2077 == _2732;
    assign _2067 = f_shadow2[89:74];
    assign _2065 = _250[89:74];
    assign _2064 = _1316[89:74];
    assign _2062 = f_beat_r == _2526;
    assign _2063 = f_in_fetch & _2062;
    assign _2066 = _2063 ? _2065 : _2064;
    assign _2068 = _1374 ? _2067 : _2066;
    assign _2069 = { gnd,
                     _2068 };
    assign _2070 = _2069 + _2050;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2073 <= _2240;
        else
            _2073 <= _2070;
    end
    assign _2074 = _2073 < _1990;
    assign _2075 = ~ _2074;
    assign _2057 = _1781[41:26];
    assign _2059 = _2057 == _2288;
    assign _2050 = { _2171,
                     _2049 };
    assign _2000 = f_shadow2[73:58];
    assign _1995 = _250[73:58];
    assign _1994 = _1316[73:58];
    assign _1992 = f_beat_r == _2526;
    assign _1993 = f_in_fetch & _1992;
    assign _1996 = _1993 ? _1995 : _1994;
    assign _2001 = _1374 ? _2000 : _1996;
    assign _2002 = { gnd,
                     _2001 };
    assign _2051 = _2002 + _2050;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2054 <= _2240;
        else
            _2054 <= _2051;
    end
    assign _1990 = { gnd,
                     _1987 };
    assign _2055 = _1990 < _2054;
    assign _2056 = ~ _2055;
    assign _2060 = _2056 | _2059;
    assign _2076 = _2060 & _2075;
    assign _1986 = _1781[25:24];
    always @* begin
        case (_1986)
        0:
            _1987 = f_clk0;
        1:
            _1987 = _1364;
        2:
            _1987 = _1367;
        default:
            _1987 = _1367;
        endcase
    end
    assign _1989 = _1987 == _2732;
    assign _2080 = _1989 ? _2079 : _2076;
    assign _1980 = f_changed_all & f_chgmask2;
    assign _1982 = _1980 == _478;
    assign _1983 = ~ _1982;
    assign _1979 = f_chgmask2 == _478;
    assign _1984 = _1979 | _1983;
    assign _1973 = _1781[7:0];
    assign _1971 = _1781[15:8];
    assign _1972 = _1328 ^ _1971;
    assign _1974 = _1972 & _1973;
    assign _1976 = _1974 == _478;
    assign _1977 = f_valid2 & _1976;
    assign _1985 = _1977 & _1984;
    assign _2081 = _1985 & _2080;
    assign _2091 = _2081 & _2090;
    assign _2130 = _2091 & _2129;
    assign _2131 = f_in_eval & _2130;
    assign _2135 = _2131 & _2134;
    assign f_fire2 = _2135 & _1802;
    assign _2309 = f_fire2 ? _2780 : _2695;
    assign _1801 = f_policy == _2779;
    assign _1791 = f_valid3 ? f_chgmask3 : _478;
    assign _1785 = f_valid2 ? f_chgmask2 : _478;
    assign _1779 = f_valid1 ? f_chgmask1 : _478;
    assign _1773 = f_valid0 ? f_chgmask0 : _478;
    assign _1774 = f_watch | _1773;
    assign _1780 = _1774 | _1779;
    assign _1786 = _1780 | _1785;
    assign f_relevant = _1786 | _1791;
    assign _1793 = f_multi_eff & f_relevant;
    assign _1795 = _1793 == _478;
    assign _1796 = ~ _1795;
    assign f_amb_now = f_in_eval & _1796;
    assign _1798 = ~ f_amb_now;
    assign _1802 = _1798 | _1801;
    assign _1765 = f_changed & f_chg_now;
    assign _3901 = f_changed & f_chg_now;
    assign _3902 = _1764 | _3901;
    assign _3898 = _1267 == _2780;
    assign _3900 = _3898 ? _478 : _1764;
    assign _3897 = _1267 == _2779;
    assign _3903 = _3897 ? _3902 : _3900;
    assign _3905 = _2553 ? _478 : _3903;
    assign _128 = _3905;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1764 <= _478;
        else
            _1764 <= _128;
    end
    assign f_multi_eff = _1764 | _1765;
    assign _1965 = f_chgmask1 & f_multi_eff;
    assign _1967 = _1965 == _478;
    assign _1958 = _1910 == _2732;
    assign _1954 = _1910 == _2288;
    assign _1955 = _1954 & _1935;
    assign _1952 = _1823 == _1906;
    assign _1956 = _1952 | _1955;
    assign _1959 = _1822 ? _1958 : _1956;
    assign _1743 = 16'b1010110011100001;
    assign _3910 = _1745[10:10];
    assign _3909 = _1745[12:12];
    assign _3911 = _3909 ^ _3910;
    assign _3908 = _1745[13:13];
    assign _3912 = _3908 ^ _3911;
    assign _3907 = _1745[15:15];
    assign _3913 = _3907 ^ _3912;
    assign _3906 = _1745[14:0];
    assign _3914 = { _3906,
                     _3913 };
    assign _129 = _3914;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1745 <= _1743;
        else
            _1745 <= _129;
    end
    assign _1949 = _1745[3:0];
    assign _1951 = _1949 == _2718;
    assign _1960 = _1951 | _1959;
    assign _1947 = _1910 == _2732;
    assign _1943 = _1910 == _2288;
    assign _1944 = _1943 & _1935;
    assign _1941 = _1823 == _1906;
    assign _1945 = _1941 | _1944;
    assign _1948 = _1822 ? _1947 : _1945;
    assign _1939 = _1890 == _2732;
    assign _1934 = { _2750,
                     f_adjage1 };
    assign _1935 = _1820 < _1934;
    assign _1929 = _1890 == _2288;
    assign _1936 = _1929 & _1935;
    assign _1927 = _1823 == _1887;
    assign _1937 = _1927 | _1936;
    assign _1940 = _1822 ? _1939 : _1937;
    assign _1926 = _1775[104:103];
    always @* begin
        case (_1926)
        0:
            _1961 = vdd;
        1:
            _1961 = _1940;
        2:
            _1961 = _1948;
        default:
            _1961 = _1960;
        endcase
    end
    assign _131 = host_role;
    assign _3915 = _2553 ? _131 : _1716;
    assign _132 = _3915;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1716 <= _3602;
        else
            _1716 <= _132;
    end
    assign _1718 = _1716 == _2780;
    assign _1925 = ~ _1718;
    assign _1962 = _1925 | _1961;
    assign _1910 = _1775[57:42];
    assign _1912 = _1910 == _2732;
    assign _1900 = f_shadow1[105:90];
    assign _1898 = _250[105:90];
    assign _1897 = _1319[105:90];
    assign _1895 = f_beat_r == _713;
    assign _1896 = f_in_fetch & _1895;
    assign _1899 = _1896 ? _1898 : _1897;
    assign _1901 = _1374 ? _1900 : _1899;
    assign _1902 = { gnd,
                     _1901 };
    assign _1903 = _1902 + _1883;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1906 <= _2240;
        else
            _1906 <= _1903;
    end
    assign _1907 = _1906 < _1823;
    assign _1908 = ~ _1907;
    assign _1890 = _1775[41:26];
    assign _1892 = _1890 == _2288;
    assign _1883 = { _2171,
                     _1882 };
    assign _1833 = f_shadow1[89:74];
    assign _1828 = _250[89:74];
    assign _1827 = _1319[89:74];
    assign _1825 = f_beat_r == _713;
    assign _1826 = f_in_fetch & _1825;
    assign _1829 = _1826 ? _1828 : _1827;
    assign _1834 = _1374 ? _1833 : _1829;
    assign _1835 = { gnd,
                     _1834 };
    assign _1884 = _1835 + _1883;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1887 <= _2240;
        else
            _1887 <= _1884;
    end
    assign _1823 = { gnd,
                     _1820 };
    assign _1888 = _1823 < _1887;
    assign _1889 = ~ _1888;
    assign _1893 = _1889 | _1892;
    assign _1909 = _1893 & _1908;
    assign _3938 = { _2750,
                     _3937 };
    assign _3932 = _1367 + _6359;
    assign _3928 = _1367 == _2732;
    assign _3929 = ~ _3928;
    assign _3930 = f_tick & _3929;
    assign _3933 = _3930 ? _3932 : _1367;
    assign _3925 = f_a_rst[2:2];
    assign _3926 = f_act_en & _3925;
    assign _3939 = _3926 ? _3938 : _3933;
    assign _3941 = _2553 ? _2288 : _3939;
    assign _133 = _3941;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1367 <= _2288;
        else
            _1367 <= _133;
    end
    assign _2209 = _2179[0:0];
    assign _2211 = _2209 ? _1624 : _711;
    assign _2206 = _2179[1:1];
    assign _2208 = _2206 ? _1598 : _711;
    assign _2212 = _2208 < _2211;
    assign _2213 = _2212 ? _2211 : _2208;
    assign _2201 = _2179[2:2];
    assign _2203 = _2201 ? _1570 : _711;
    assign _2198 = _2179[3:3];
    assign _2200 = _2198 ? _1544 : _711;
    assign _2204 = _2200 < _2203;
    assign _2205 = _2204 ? _2203 : _2200;
    assign _2214 = _2205 < _2213;
    assign _2215 = _2214 ? _2213 : _2205;
    assign _2191 = _2179[4:4];
    assign _2193 = _2191 ? _1514 : _711;
    assign _2188 = _2179[5:5];
    assign _2190 = _2188 ? _1488 : _711;
    assign _2194 = _2190 < _2193;
    assign _2195 = _2194 ? _2193 : _2190;
    assign _2183 = _2179[6:6];
    assign _2185 = _2183 ? _1460 : _711;
    assign _3942 = f_pf_got[1:0];
    assign _3944 = _3942 == _2695;
    assign _3945 = f_pf_infl & _3944;
    assign _3946 = _3945 ? _250 : f_shadow3;
    assign _134 = _3946;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_shadow3 <= _1312;
        else
            f_shadow3 <= _134;
    end
    assign _2167 = f_pf_infl ? _250 : f_shadow3;
    assign _2178 = _2167[39:32];
    assign _2176 = _250[39:32];
    assign _2175 = _1313[39:32];
    assign _2173 = f_beat_r == _714;
    assign _2174 = f_in_fetch & _2173;
    assign _2177 = _2174 ? _2176 : _2175;
    assign _2179 = _1374 ? _2178 : _2177;
    assign _2180 = _2179[7:7];
    assign _2182 = _2180 ? _1434 : _711;
    assign _2186 = _2182 < _2185;
    assign _2187 = _2186 ? _2185 : _2182;
    assign _2196 = _2187 < _2195;
    assign _2197 = _2196 ? _2195 : _2187;
    assign _2216 = _2197 < _2215;
    assign _2217 = _2216 ? _2215 : _2197;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_adjage3 <= _711;
        else
            f_adjage3 <= _2217;
    end
    assign _2041 = _2011[0:0];
    assign _2043 = _2041 ? _1624 : _711;
    assign _2038 = _2011[1:1];
    assign _2040 = _2038 ? _1598 : _711;
    assign _2044 = _2040 < _2043;
    assign _2045 = _2044 ? _2043 : _2040;
    assign _2033 = _2011[2:2];
    assign _2035 = _2033 ? _1570 : _711;
    assign _2030 = _2011[3:3];
    assign _2032 = _2030 ? _1544 : _711;
    assign _2036 = _2032 < _2035;
    assign _2037 = _2036 ? _2035 : _2032;
    assign _2046 = _2037 < _2045;
    assign _2047 = _2046 ? _2045 : _2037;
    assign _2023 = _2011[4:4];
    assign _2025 = _2023 ? _1514 : _711;
    assign _2020 = _2011[5:5];
    assign _2022 = _2020 ? _1488 : _711;
    assign _2026 = _2022 < _2025;
    assign _2027 = _2026 ? _2025 : _2022;
    assign _2015 = _2011[6:6];
    assign _2017 = _2015 ? _1460 : _711;
    assign _2010 = f_shadow2[55:48];
    assign _2008 = _250[55:48];
    assign _3947 = f_pf_got[1:0];
    assign _3949 = _3947 == _2780;
    assign _3950 = f_pf_infl & _3949;
    assign _3951 = _3950 ? _250 : f_shadow2;
    assign _135 = _3951;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_shadow2 <= _1312;
        else
            f_shadow2 <= _135;
    end
    assign _3954 = f_beat_r == _2526;
    assign _3955 = _3954 ? _250 : _1316;
    assign _3956 = _1374 ? f_shadow2 : _3955;
    assign _3952 = _1267 == _2779;
    assign _3957 = _3952 ? _3956 : _1316;
    assign _136 = _3957;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1316 <= _1312;
        else
            _1316 <= _136;
    end
    assign _2007 = _1316[55:48];
    assign _2005 = f_beat_r == _2526;
    assign _2006 = f_in_fetch & _2005;
    assign _2009 = _2006 ? _2008 : _2007;
    assign _2011 = _1374 ? _2010 : _2009;
    assign _2012 = _2011[7:7];
    assign _2014 = _2012 ? _1434 : _711;
    assign _2018 = _2014 < _2017;
    assign _2019 = _2018 ? _2017 : _2014;
    assign _2028 = _2019 < _2027;
    assign _2029 = _2028 ? _2027 : _2019;
    assign _2048 = _2029 < _2047;
    assign _2049 = _2048 ? _2047 : _2029;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_adjage2 <= _711;
        else
            f_adjage2 <= _2049;
    end
    assign _1874 = _1844[0:0];
    assign _1876 = _1874 ? _1624 : _711;
    assign _1871 = _1844[1:1];
    assign _1873 = _1871 ? _1598 : _711;
    assign _1877 = _1873 < _1876;
    assign _1878 = _1877 ? _1876 : _1873;
    assign _1866 = _1844[2:2];
    assign _1868 = _1866 ? _1570 : _711;
    assign _1863 = _1844[3:3];
    assign _1865 = _1863 ? _1544 : _711;
    assign _1869 = _1865 < _1868;
    assign _1870 = _1869 ? _1868 : _1865;
    assign _1879 = _1870 < _1878;
    assign _1880 = _1879 ? _1878 : _1870;
    assign _1856 = _1844[4:4];
    assign _1858 = _1856 ? _1514 : _711;
    assign _1853 = _1844[5:5];
    assign _1855 = _1853 ? _1488 : _711;
    assign _1859 = _1855 < _1858;
    assign _1860 = _1859 ? _1858 : _1855;
    assign _1848 = _1844[6:6];
    assign _1850 = _1848 ? _1460 : _711;
    assign _1843 = f_shadow1[71:64];
    assign _1841 = _250[71:64];
    assign _3958 = f_pf_got[1:0];
    assign _3960 = _3958 == _2779;
    assign _3961 = f_pf_infl & _3960;
    assign _3962 = _3961 ? _250 : f_shadow1;
    assign _137 = _3962;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_shadow1 <= _1312;
        else
            f_shadow1 <= _137;
    end
    assign _3965 = f_beat_r == _713;
    assign _3966 = _3965 ? _250 : _1319;
    assign _3967 = _1374 ? f_shadow1 : _3966;
    assign _3963 = _1267 == _2779;
    assign _3968 = _3963 ? _3967 : _1319;
    assign _138 = _3968;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1319 <= _1312;
        else
            _1319 <= _138;
    end
    assign _1840 = _1319[71:64];
    assign _1838 = f_beat_r == _713;
    assign _1839 = f_in_fetch & _1838;
    assign _1842 = _1839 ? _1841 : _1840;
    assign _1844 = _1374 ? _1843 : _1842;
    assign _1845 = _1844[7:7];
    assign _1847 = _1845 ? _1434 : _711;
    assign _1851 = _1847 < _1850;
    assign _1852 = _1851 ? _1850 : _1847;
    assign _1861 = _1852 < _1860;
    assign _1862 = _1861 ? _1860 : _1852;
    assign _1881 = _1862 < _1880;
    assign _1882 = _1881 ? _1880 : _1862;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_adjage1 <= _711;
        else
            f_adjage1 <= _1882;
    end
    assign _1622 = { _3602,
                     f_tick };
    assign _1619 = f_tage0 + _752;
    assign _3970 = _1267 == _2780;
    assign _3972 = _3970 ? _711 : f_tage0;
    assign _3969 = _1267 == _2779;
    assign _3973 = _3969 ? _1623 : _3972;
    assign _139 = _3973;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tage0 <= _711;
        else
            f_tage0 <= _139;
    end
    assign _1614 = f_tage0 == _2520;
    assign _1615 = ~ _1614;
    assign _1609 = f_changed[0:0];
    assign _1616 = _1609 & _1615;
    assign _1617 = _1616 & f_tick;
    assign _1620 = _1617 ? _1619 : f_tage0;
    assign _1606 = f_changed[0:0];
    assign _1607 = ~ _1606;
    assign _1605 = f_chg_now[0:0];
    assign _1608 = _1605 & _1607;
    assign _1623 = _1608 ? _1622 : _1620;
    assign _1602 = f_changed_all[0:0];
    assign _1603 = f_in_fetch & _1602;
    assign _1624 = _1603 ? _1623 : _711;
    assign _1600 = _1395[0:0];
    assign _1625 = _1600 ? _1624 : _711;
    assign _1596 = { _3602,
                     f_tick };
    assign _1593 = f_tage1 + _752;
    assign _3975 = _1267 == _2780;
    assign _3977 = _3975 ? _711 : f_tage1;
    assign _3974 = _1267 == _2779;
    assign _3978 = _3974 ? _1597 : _3977;
    assign _140 = _3978;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tage1 <= _711;
        else
            f_tage1 <= _140;
    end
    assign _1588 = f_tage1 == _2520;
    assign _1589 = ~ _1588;
    assign _1583 = f_changed[1:1];
    assign _1590 = _1583 & _1589;
    assign _1591 = _1590 & f_tick;
    assign _1594 = _1591 ? _1593 : f_tage1;
    assign _1580 = f_changed[1:1];
    assign _1581 = ~ _1580;
    assign _1579 = f_chg_now[1:1];
    assign _1582 = _1579 & _1581;
    assign _1597 = _1582 ? _1596 : _1594;
    assign _1576 = f_changed_all[1:1];
    assign _1577 = f_in_fetch & _1576;
    assign _1598 = _1577 ? _1597 : _711;
    assign _1574 = _1395[1:1];
    assign _1599 = _1574 ? _1598 : _711;
    assign _1626 = _1599 < _1625;
    assign _1627 = _1626 ? _1625 : _1599;
    assign _1568 = { _3602,
                     f_tick };
    assign _1565 = f_tage2 + _752;
    assign _3980 = _1267 == _2780;
    assign _3982 = _3980 ? _711 : f_tage2;
    assign _3979 = _1267 == _2779;
    assign _3983 = _3979 ? _1569 : _3982;
    assign _141 = _3983;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tage2 <= _711;
        else
            f_tage2 <= _141;
    end
    assign _1560 = f_tage2 == _2520;
    assign _1561 = ~ _1560;
    assign _1555 = f_changed[2:2];
    assign _1562 = _1555 & _1561;
    assign _1563 = _1562 & f_tick;
    assign _1566 = _1563 ? _1565 : f_tage2;
    assign _1552 = f_changed[2:2];
    assign _1553 = ~ _1552;
    assign _1551 = f_chg_now[2:2];
    assign _1554 = _1551 & _1553;
    assign _1569 = _1554 ? _1568 : _1566;
    assign _1548 = f_changed_all[2:2];
    assign _1549 = f_in_fetch & _1548;
    assign _1570 = _1549 ? _1569 : _711;
    assign _1546 = _1395[2:2];
    assign _1571 = _1546 ? _1570 : _711;
    assign _1542 = { _3602,
                     f_tick };
    assign _1539 = f_tage3 + _752;
    assign _3985 = _1267 == _2780;
    assign _3987 = _3985 ? _711 : f_tage3;
    assign _3984 = _1267 == _2779;
    assign _3988 = _3984 ? _1543 : _3987;
    assign _142 = _3988;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tage3 <= _711;
        else
            f_tage3 <= _142;
    end
    assign _1534 = f_tage3 == _2520;
    assign _1535 = ~ _1534;
    assign _1529 = f_changed[3:3];
    assign _1536 = _1529 & _1535;
    assign _1537 = _1536 & f_tick;
    assign _1540 = _1537 ? _1539 : f_tage3;
    assign _1526 = f_changed[3:3];
    assign _1527 = ~ _1526;
    assign _1525 = f_chg_now[3:3];
    assign _1528 = _1525 & _1527;
    assign _1543 = _1528 ? _1542 : _1540;
    assign _1522 = f_changed_all[3:3];
    assign _1523 = f_in_fetch & _1522;
    assign _1544 = _1523 ? _1543 : _711;
    assign _1520 = _1395[3:3];
    assign _1545 = _1520 ? _1544 : _711;
    assign _1572 = _1545 < _1571;
    assign _1573 = _1572 ? _1571 : _1545;
    assign _1628 = _1573 < _1627;
    assign _1629 = _1628 ? _1627 : _1573;
    assign _1512 = { _3602,
                     f_tick };
    assign _1509 = f_tage4 + _752;
    assign _3990 = _1267 == _2780;
    assign _3992 = _3990 ? _711 : f_tage4;
    assign _3989 = _1267 == _2779;
    assign _3993 = _3989 ? _1513 : _3992;
    assign _143 = _3993;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tage4 <= _711;
        else
            f_tage4 <= _143;
    end
    assign _1504 = f_tage4 == _2520;
    assign _1505 = ~ _1504;
    assign _1499 = f_changed[4:4];
    assign _1506 = _1499 & _1505;
    assign _1507 = _1506 & f_tick;
    assign _1510 = _1507 ? _1509 : f_tage4;
    assign _1496 = f_changed[4:4];
    assign _1497 = ~ _1496;
    assign _1495 = f_chg_now[4:4];
    assign _1498 = _1495 & _1497;
    assign _1513 = _1498 ? _1512 : _1510;
    assign _1492 = f_changed_all[4:4];
    assign _1493 = f_in_fetch & _1492;
    assign _1514 = _1493 ? _1513 : _711;
    assign _1490 = _1395[4:4];
    assign _1515 = _1490 ? _1514 : _711;
    assign _1486 = { _3602,
                     f_tick };
    assign _1483 = f_tage5 + _752;
    assign _3995 = _1267 == _2780;
    assign _3997 = _3995 ? _711 : f_tage5;
    assign _3994 = _1267 == _2779;
    assign _3998 = _3994 ? _1487 : _3997;
    assign _144 = _3998;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tage5 <= _711;
        else
            f_tage5 <= _144;
    end
    assign _1478 = f_tage5 == _2520;
    assign _1479 = ~ _1478;
    assign _1473 = f_changed[5:5];
    assign _1480 = _1473 & _1479;
    assign _1481 = _1480 & f_tick;
    assign _1484 = _1481 ? _1483 : f_tage5;
    assign _1470 = f_changed[5:5];
    assign _1471 = ~ _1470;
    assign _1469 = f_chg_now[5:5];
    assign _1472 = _1469 & _1471;
    assign _1487 = _1472 ? _1486 : _1484;
    assign _1466 = f_changed_all[5:5];
    assign _1467 = f_in_fetch & _1466;
    assign _1488 = _1467 ? _1487 : _711;
    assign _1464 = _1395[5:5];
    assign _1489 = _1464 ? _1488 : _711;
    assign _1516 = _1489 < _1515;
    assign _1517 = _1516 ? _1515 : _1489;
    assign _1458 = { _3602,
                     f_tick };
    assign _1455 = f_tage6 + _752;
    assign _4000 = _1267 == _2780;
    assign _4002 = _4000 ? _711 : f_tage6;
    assign _3999 = _1267 == _2779;
    assign _4003 = _3999 ? _1459 : _4002;
    assign _145 = _4003;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tage6 <= _711;
        else
            f_tage6 <= _145;
    end
    assign _1450 = f_tage6 == _2520;
    assign _1451 = ~ _1450;
    assign _1445 = f_changed[6:6];
    assign _1452 = _1445 & _1451;
    assign _1453 = _1452 & f_tick;
    assign _1456 = _1453 ? _1455 : f_tage6;
    assign _1442 = f_changed[6:6];
    assign _1443 = ~ _1442;
    assign _1441 = f_chg_now[6:6];
    assign _1444 = _1441 & _1443;
    assign _1459 = _1444 ? _1458 : _1456;
    assign _1438 = f_changed_all[6:6];
    assign _1439 = f_in_fetch & _1438;
    assign _1460 = _1439 ? _1459 : _711;
    assign _1436 = _1395[6:6];
    assign _1461 = _1436 ? _1460 : _711;
    assign _1432 = { _3602,
                     f_tick };
    assign _1429 = f_tage7 + _752;
    assign _4005 = _1267 == _2780;
    assign _4007 = _4005 ? _711 : f_tage7;
    assign _4004 = _1267 == _2779;
    assign _4008 = _4004 ? _1433 : _4007;
    assign _146 = _4008;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tage7 <= _711;
        else
            f_tage7 <= _146;
    end
    assign _1410 = f_tage7 == _2520;
    assign _1411 = ~ _1410;
    assign _1405 = f_changed[7:7];
    assign _1412 = _1405 & _1411;
    assign _1427 = _1412 & f_tick;
    assign _1430 = _1427 ? _1429 : f_tage7;
    assign _1402 = f_changed[7:7];
    assign _1403 = ~ _1402;
    assign _1401 = f_chg_now[7:7];
    assign _1404 = _1401 & _1403;
    assign _1433 = _1404 ? _1432 : _1430;
    assign _1398 = f_changed_all[7:7];
    assign _1399 = f_in_fetch & _1398;
    assign _1434 = _1399 ? _1433 : _711;
    assign _1394 = f_shadow0[87:80];
    assign _1392 = _250[87:80];
    assign _4015 = f_shadow0[63:0];
    assign _4014 = _1322[63:0];
    assign _4016 = _1307 ? _4015 : _4014;
    assign _4013 = f_shadow0[127:64];
    assign _4017 = { _4013,
                     _4016 };
    assign _4011 = f_beat_r == _752;
    assign _4012 = _4011 ? _250 : _1322;
    assign _4018 = _1374 ? _4017 : _4012;
    assign _4009 = _1267 == _2779;
    assign _4019 = _4009 ? _4018 : _1322;
    assign _147 = _4019;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1322 <= _1312;
        else
            _1322 <= _147;
    end
    assign _1391 = _1322[87:80];
    assign _1389 = f_beat_r == _752;
    assign _1390 = f_in_fetch & _1389;
    assign _1393 = _1390 ? _1392 : _1391;
    assign _1395 = _1374 ? _1394 : _1393;
    assign _1396 = _1395[7:7];
    assign _1435 = _1396 ? _1434 : _711;
    assign _1462 = _1435 < _1461;
    assign _1463 = _1462 ? _1461 : _1435;
    assign _1518 = _1463 < _1517;
    assign _1519 = _1518 ? _1517 : _1463;
    assign _1630 = _1519 < _1629;
    assign _1631 = _1630 ? _1629 : _1519;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_adjage0 <= _711;
        else
            f_adjage0 <= _1631;
    end
    always @* begin
        case (f_winner)
        0:
            _3935 = f_adjage0;
        1:
            _3935 = f_adjage1;
        2:
            _3935 = f_adjage2;
        default:
            _3935 = f_adjage3;
        endcase
    end
    assign _3937 = f_entry_now ? _711 : _3935;
    assign _6307 = { _2750,
                     _3937 };
    assign _6304 = _1364 + _6359;
    assign _6300 = _1364 == _2732;
    assign _6301 = ~ _6300;
    assign _1424 = 9'b111111111;
    assign _1425 = _1417 == _1424;
    assign _1422 = 6'b111111;
    assign _1421 = _1417[5:0];
    assign _1423 = _1421 == _1422;
    assign _1416 = 9'b000000000;
    assign _4020 = 9'b000000001;
    assign _4021 = _1417 + _4020;
    assign _4023 = _2553 ? _1416 : _4021;
    assign _148 = _4023;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1417 <= _1416;
        else
            _1417 <= _148;
    end
    assign _1418 = _1417[2:0];
    assign _1420 = _1418 == _2520;
    assign _1414 = _1413[63:62];
    always @* begin
        case (_1414)
        0:
            f_tick = vdd;
        1:
            f_tick = _1420;
        2:
            f_tick = _1423;
        default:
            f_tick = _1425;
        endcase
    end
    assign _6302 = f_tick & _6301;
    assign _6305 = _6302 ? _6304 : _1364;
    assign _4077 = f_pf_got + _752;
    assign _4078 = f_pf_infl ? _4077 : f_pf_got;
    assign _4080 = _4075 ? _711 : _4078;
    assign _4081 = _4027 ? _711 : _4080;
    assign _149 = _4081;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pf_got <= _711;
        else
            f_pf_got <= _149;
    end
    assign _6292 = f_pf_got[1:0];
    assign _6294 = _6292 == _3602;
    assign _6281 = _1295 & f_fetch_rd;
    assign _5245 = f_pf_n[2:2];
    assign _5246 = ~ _5245;
    assign _5240 = ~ _5239;
    assign _5234 = f_pkt_tx_req1 | _5233;
    assign _5235 = ~ _5234;
    assign _5211 = f_pkt_tx_req0 | _4203;
    assign _5212 = ~ _5211;
    assign _6277 = f_pkt_gh & _5489;
    assign _6275 = f_pkt_g1 & _5233;
    assign _4199 = ~ _4198;
    assign _4194 = ~ _4193;
    assign _6257 = ~ _406;
    assign _6258 = _411 & _6257;
    assign _6259 = _6258 | _1069;
    assign _6262 = _6259 ? _2779 : _2780;
    assign _6250 = ~ _1091;
    assign _6251 = _1083 & _6250;
    assign _6252 = _543 | _6251;
    assign _6253 = _6252 | _6242;
    assign _6255 = _6253 ? _2780 : _6249;
    assign _6236 = g_run_0 + _752;
    assign _6233 = g_run_0 + _752;
    assign _6229 = vdd == g_last_0;
    assign _6227 = g_run_0 == _711;
    assign _6228 = ~ _6227;
    assign _6230 = _6228 & _6229;
    assign _6234 = _6230 ? _6233 : _752;
    assign _6225 = _388 == _2780;
    assign _6237 = _6225 ? _6236 : _6234;
    assign _6238 = _6237 == _155;
    assign _6219 = g_run_0 + _752;
    assign _6215 = gnd == g_last_0;
    assign _6213 = g_run_0 == _711;
    assign _6214 = ~ _6213;
    assign _6216 = _6214 & _6215;
    assign _6220 = _6216 ? _6219 : _752;
    assign _6211 = _388 == _2780;
    assign _6222 = _6211 ? _711 : _6220;
    assign _6223 = _6222 == _155;
    assign _6239 = _742 ? _6238 : _6223;
    assign _6240 = _719 & _6239;
    assign _6241 = ~ _6240;
    assign _6206 = 6'b000001;
    assign _6207 = g_left_0 == _6206;
    assign _6205 = g_left_0 == _1292;
    assign _6208 = _5068 ? _6207 : _6205;
    assign _6200 = g_cnt_0 + _6359;
    assign _6201 = _6200 == _1044;
    assign _6198 = g_cnt_0 == _1044;
    assign _6202 = _1046 ? _6201 : _6198;
    assign _6196 = ~ _751;
    assign _6197 = _694 & _6196;
    assign _6203 = _6197 & _6202;
    assign _6209 = _6203 & _6208;
    assign _6242 = _6209 & _6241;
    assign _6244 = _6242 ? _2695 : _6195;
    assign _6246 = _751 ? _3602 : _6244;
    assign _6192 = _1091 ? _6190 : _2695;
    assign _6186 = _535 & _533;
    assign _6188 = _6186 ? _2780 : g_mode_0;
    assign _6190 = _1071 ? _2780 : _6188;
    assign _6193 = _1083 ? _6192 : _6190;
    assign _6195 = _709 ? _3602 : _6193;
    assign _671 = _665 == _2288;
    assign _668 = _586 == _665;
    assign _659 = _400[15:2];
    assign _660 = { _3602,
                    _659 };
    assign _656 = _400[15:1];
    assign _657 = { _2458,
                    _656 };
    assign _661 = _657 + _660;
    assign _653 = _400[15:1];
    assign _654 = { _2458,
                    _653 };
    assign _651 = _411 & _537;
    assign _662 = _651 ? _661 : _654;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _665 <= _2288;
        else
            _665 <= _662;
    end
    assign _666 = g_ph_0 == _665;
    assign _650 = ~ _649;
    assign _667 = _650 & _666;
    assign _642 = ~ g_hoff_0;
    assign _619 = _616[17:0];
    assign _615 = 19'b0000000000000000000;
    assign _613 = _549 + _551;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _616 <= _615;
        else
            _616 <= _613;
    end
    assign _617 = _616[18:18];
    assign _618 = ~ _617;
    assign _620 = { _618,
                    _619 };
    assign _611 = _603[17:0];
    assign _609 = _603[18:18];
    assign _610 = ~ _609;
    assign _612 = { _610,
                    _611 };
    assign _621 = _612 < _620;
    assign _606 = _603[17:0];
    assign _601 = ~ _580;
    assign _600 = ~ _599;
    assign _602 = _600 & _601;
    assign _596 = { gnd,
                    g_ph_0 };
    assign _589 = g_ph_0 == _2288;
    assign _590 = { _589,
                    _589 };
    assign _591 = { _590,
                    _590 };
    assign _592 = { _591,
                    _591 };
    assign _593 = { _592,
                    _592 };
    assign _594 = { _593,
                    _589 };
    assign _587 = { gnd,
                    _586 };
    assign _595 = _587 | _594;
    assign _579 = ~ _578;
    assign _6182 = ~ g_hoff_0;
    assign _6179 = _535 & _533;
    assign _6180 = _6179 & _537;
    assign _6181 = _6180 ? _578 : g_hoff_0;
    assign _645 = _629 < g_ph_0;
    assign _646 = ~ _645;
    assign _586 = g_ph_0 - _6359;
    assign _6165 = g_ph_0 + _6359;
    assign _6166 = _649 ? _6165 : g_ph_0;
    assign _6167 = _643 ? _586 : _6166;
    assign _6169 = _540 ? _2288 : _6167;
    assign _6171 = _6169 + _6359;
    assign _4113 = _4109 == _2240;
    assign _4105 = { gnd,
                     _400 };
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4108 <= _2240;
        else
            _4108 <= _4105;
    end
    assign _4100 = 17'b00000000000000001;
    assign _4099 = { gnd,
                     _400 };
    assign _4101 = _4099 - _4100;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4104 <= _2240;
        else
            _4104 <= _4101;
    end
    assign _151 = host_lane0_div_frac;
    assign _4117 = { gnd,
                     _151 };
    assign _4119 = _4118[7:0];
    assign _4120 = _4115 ? _4119 : _4090;
    assign _4121 = _4087 ? _4120 : _4090;
    assign _4123 = _505 ? _478 : _4121;
    assign _152 = _4123;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4090 <= _478;
        else
            _4090 <= _152;
    end
    assign _4116 = { gnd,
                     _4090 };
    assign _4118 = _4116 + _4117;
    assign _4124 = _4118[8:8];
    assign _4125 = _4115 ? _4124 : g_extra;
    assign _4126 = _4087 ? _4125 : g_extra;
    assign _4128 = _505 ? _2458 : _4126;
    assign _153 = _4128;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_extra <= _2458;
        else
            g_extra <= _153;
    end
    assign _4109 = g_extra ? _4108 : _4104;
    assign _4095 = { gnd,
                     g_ph_0 };
    assign _4110 = _4095 == _4109;
    assign _4093 = ~ _649;
    assign _4092 = ~ _643;
    assign _4094 = _4092 & _4093;
    assign _4111 = _4094 & _4110;
    assign _4114 = _540 ? _4113 : _4111;
    assign _4091 = ~ _406;
    assign _4115 = _4091 & _4114;
    assign _6173 = _4115 ? _2288 : _6171;
    assign _4086 = ~ _406;
    assign _6162 = ~ _2634;
    assign _6155 = _4198 ? _2460 : _4193;
    assign _2433 = ~ _2432;
    assign _2426 = g_bitpos_0 == _711;
    assign _155 = host_lane0_stuff_len;
    assign _6144 = g_run_0 + _752;
    assign _6145 = _742 ? _6144 : _711;
    assign _6140 = g_run_0 + _752;
    assign _6136 = _742 == g_last_0;
    assign _6134 = g_run_0 == _711;
    assign _6135 = ~ _6134;
    assign _6137 = _6135 & _6136;
    assign _6141 = _6137 ? _6140 : _752;
    assign _6132 = _388 == _2780;
    assign _6146 = _6132 ? _6145 : _6141;
    assign _6147 = _751 ? _6130 : _6146;
    assign _6126 = g_run_0 + _752;
    assign _6127 = _5004 ? _6126 : _711;
    assign _6122 = g_run_0 + _752;
    assign _6118 = _5004 == g_last_0;
    assign _6116 = g_run_0 == _711;
    assign _6117 = ~ _6116;
    assign _6119 = _6117 & _6118;
    assign _6123 = _6119 ? _6122 : _752;
    assign _6114 = _388 == _2780;
    assign _6128 = _6114 ? _6127 : _6123;
    assign _4147 = _4146 ? _4144 : g_lim;
    assign _4148 = g_len_cap ? _4147 : g_lim;
    assign _156 = _4148;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_lim <= _478;
        else
            g_lim <= _156;
    end
    assign _1043 = { _478,
                     g_lim };
    assign _158 = host_lane0_frame_bits;
    assign _4139 = g_sr_0[3:0];
    assign _160 = host_lane0_len_max;
    assign _4140 = _160 < _4139;
    assign _4141 = _4140 ? _160 : _4139;
    assign _4143 = { _2458,
                     _4141,
                     _711 };
    assign _4134 = { _3602,
                     _365 };
    assign _4144 = _4134 + _4143;
    assign _4145 = { _478,
                     _4144 };
    assign _4146 = _4145 < _158;
    assign _4169 = _4146 ? _2460 : g_len_known;
    assign _4155 = g_cnt_0[5:0];
    assign _4156 = _4155 == _372;
    assign _4151 = g_cnt_0[15:6];
    assign _4153 = _4151 == _2747;
    assign _4149 = ~ _374;
    assign _162 = host_lane0_len_en;
    assign _4150 = _162 & _4149;
    assign _4154 = _4150 & _4153;
    assign _4157 = _4154 & _4156;
    assign _4159 = _4157 ? _2460 : g_len_cap;
    assign _4160 = _1046 ? _4159 : g_len_cap;
    assign _4161 = _1031 ? _4160 : g_len_cap;
    assign _4162 = _751 ? g_len_cap : _4161;
    assign _4163 = _694 ? _4162 : g_len_cap;
    assign _4165 = g_len_cap ? _2458 : _4163;
    assign _4167 = _505 ? _2458 : _4165;
    assign _163 = _4167;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_len_cap <= _2458;
        else
            g_len_cap <= _163;
    end
    assign _4170 = g_len_cap ? _4169 : g_len_known;
    assign _4172 = _505 ? _2458 : _4170;
    assign _164 = _4172;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_len_known <= _2458;
        else
            g_len_known <= _164;
    end
    assign _1044 = g_len_known ? _1043 : _158;
    assign _6106 = g_cnt_0 + _6359;
    assign _6107 = _1046 ? _6106 : _6104;
    assign _6108 = _1031 ? _6107 : _6104;
    assign _6081 = _751 ? _6080 : _742;
    assign _5001 = _4993[7:7];
    assign _5000 = _4993[6:6];
    assign _4999 = _4993[5:5];
    assign _4998 = _4993[4:4];
    assign _4997 = _4993[3:3];
    assign _4996 = _4993[2:2];
    assign _4995 = _4993[1:1];
    assign _4991 = _4983[7:7];
    assign _4990 = _4983[6:6];
    assign _4989 = _4983[5:5];
    assign _4988 = _4983[4:4];
    assign _4987 = _4983[3:3];
    assign _4986 = _4983[2:2];
    assign _4985 = _4983[1:1];
    assign _4206 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4208 = _4180 ? _2458 : _4206;
    assign _4210 = _4178 ? _2458 : _4208;
    assign _165 = _4210;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4198 <= _2458;
        else
            _4198 <= _165;
    end
    assign _4214 = _4198 ? _499 : _4213;
    assign _166 = _4214;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4213 <= _478;
        else
            _4213 <= _166;
    end
    assign _167 = _4213;
    assign _4978 = ~ _411;
    assign _4979 = _413 & _4978;
    assign _4980 = _4979 ? _167 : _4435;
    assign _168 = _4193;
    assign _2431 = ~ _168;
    assign _5982 = _360 + _6206;
    assign _5980 = _360 - _6206;
    assign _5983 = _4240 ? _5982 : _5980;
    assign _1115 = 6'b100000;
    assign _1116 = _360 == _1115;
    assign _4239 = ~ _1116;
    assign _4236 = ~ _358;
    assign _170 = host_tx_push;
    assign _4237 = _170 & _4236;
    assign _5976 = _5582 ? _1146 : _2458;
    assign _1226 = _340 & _354;
    assign _1227 = ~ _1226;
    assign _1220 = ~ g_rx_push;
    assign _1214 = g_bitpos + _752;
    assign _1209 = ~ _975;
    assign g_tx_bit = _1199 & _1207;
    assign _1210 = g_tx_bit & _1209;
    assign _1211 = _1210 & g_data_left;
    assign _1212 = _1171 | _1211;
    assign _1215 = _1212 ? _1214 : g_bitpos;
    assign _1217 = _1215 == _711;
    assign _1218 = ~ _1217;
    assign _1183 = _1182 & _354;
    assign _1219 = _1183 & _1218;
    assign _1221 = _1219 & _1220;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1224 <= _2458;
        else
            _1224 <= _1221;
    end
    assign _1176 = g_bitpos == _2520;
    assign _1167 = g_cnt[5:0];
    assign _1168 = _1167 < _185;
    assign _1169 = ~ _1168;
    assign _1163 = g_cnt[15:6];
    assign _1165 = _1163 == _2747;
    assign _1166 = ~ _1165;
    assign _1170 = _1166 | _1169;
    assign _5964 = ~ _350;
    assign _5965 = _354 & _5964;
    assign _5966 = _5965 | _1185;
    assign _5969 = _5966 ? _2779 : _2780;
    assign _5957 = ~ _1207;
    assign _5958 = _1199 & _5957;
    assign _5959 = _798 | _5958;
    assign _5960 = _5959 | _5949;
    assign _5962 = _5960 ? _2780 : _5956;
    assign _5943 = g_run + _752;
    assign _5940 = g_run + _752;
    assign _5936 = vdd == g_last;
    assign _5934 = g_run == _711;
    assign _5935 = ~ _5934;
    assign _5937 = _5935 & _5936;
    assign _5941 = _5937 ? _5940 : _752;
    assign _5932 = _332 == _2780;
    assign _5944 = _5932 ? _5943 : _5941;
    assign _5945 = _5944 == _178;
    assign _5926 = g_run + _752;
    assign _5922 = gnd == g_last;
    assign _5920 = g_run == _711;
    assign _5921 = ~ _5920;
    assign _5923 = _5921 & _5922;
    assign _5927 = _5923 ? _5926 : _752;
    assign _5918 = _332 == _2780;
    assign _5929 = _5918 ? _711 : _5927;
    assign _5930 = _5929 == _178;
    assign _5946 = _993 ? _5945 : _5930;
    assign _5947 = _970 & _5946;
    assign _5948 = ~ _5947;
    assign _5914 = g_left == _6206;
    assign _5912 = g_left == _1292;
    assign _5915 = _4934 ? _5914 : _5912;
    assign _5907 = g_cnt + _6359;
    assign _5908 = _5907 == _1160;
    assign _5905 = g_cnt == _1160;
    assign _5909 = _1162 ? _5908 : _5905;
    assign _5903 = ~ _1002;
    assign _5904 = _945 & _5903;
    assign _5910 = _5904 & _5909;
    assign _5916 = _5910 & _5915;
    assign _5949 = _5916 & _5948;
    assign _5951 = _5949 ? _2695 : _5902;
    assign _5953 = _1002 ? _3602 : _5951;
    assign _5899 = _1207 ? _5897 : _2695;
    assign _5893 = _790 & _788;
    assign _5895 = _5893 ? _2780 : g_mode;
    assign _5897 = _1187 ? _2780 : _5895;
    assign _5900 = _1199 ? _5899 : _5897;
    assign _4461 = _1207 ? _4460 : _4217;
    assign _4462 = _1199 ? _4461 : _4217;
    assign _171 = _4462;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4217 <= _2458;
        else
            _4217 <= _171;
    end
    assign _4474 = ~ _4460;
    assign _4472 = ~ f_lane1_out;
    assign _4473 = _4460 ? f_lane1_out : _4472;
    always @* begin
        case (_348)
        0:
            _4475 = _4460;
        1:
            _4475 = _4473;
        2:
            _4475 = _4474;
        default:
            _4475 = _4460;
        endcase
    end
    assign _4476 = _1207 ? _4475 : _2460;
    assign _4477 = _1199 ? _4476 : f_lane1_out;
    assign _4469 = ~ _1198;
    assign _4466 = _348 == _2780;
    assign _4463 = ~ _354;
    assign _4464 = _768 & _4463;
    assign _4467 = _4464 & _4466;
    assign _4468 = _4467 & _944;
    assign _4470 = _4468 & _4469;
    assign _4478 = _4470 ? _4217 : _4477;
    assign _4480 = _960 ? _2460 : _4478;
    assign _4482 = _1182 ? _2460 : _4480;
    assign _4484 = _763 ? _2460 : _4482;
    assign _4486 = _761 ? _2460 : _4484;
    assign _172 = _4486;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _172;
    end
    assign _958 = _781 == f_lane1_out;
    assign _959 = ~ _958;
    assign _922 = _916 == _2288;
    assign _919 = _837 == _916;
    assign _910 = _344[15:2];
    assign _911 = { _3602,
                    _910 };
    assign _907 = _344[15:1];
    assign _908 = { _2458,
                    _907 };
    assign _912 = _908 + _911;
    assign _904 = _344[15:1];
    assign _905 = { _2458,
                    _904 };
    assign _902 = _354 & _792;
    assign _913 = _902 ? _912 : _905;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _916 <= _2288;
        else
            _916 <= _913;
    end
    assign _917 = g_ph == _916;
    assign _901 = ~ _900;
    assign _918 = _901 & _917;
    assign _893 = ~ g_hoff;
    assign _870 = _867[17:0];
    assign _864 = _804 + _806;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _867 <= _615;
        else
            _867 <= _864;
    end
    assign _868 = _867[18:18];
    assign _869 = ~ _868;
    assign _871 = { _869,
                    _870 };
    assign _862 = _854[17:0];
    assign _860 = _854[18:18];
    assign _861 = ~ _860;
    assign _863 = { _861,
                    _862 };
    assign _872 = _863 < _871;
    assign _857 = _854[17:0];
    assign _852 = ~ _832;
    assign _851 = ~ _850;
    assign _853 = _851 & _852;
    assign _847 = { gnd,
                    g_ph };
    assign _840 = g_ph == _2288;
    assign _841 = { _840,
                    _840 };
    assign _842 = { _841,
                    _841 };
    assign _843 = { _842,
                    _842 };
    assign _844 = { _843,
                    _843 };
    assign _845 = { _844,
                    _840 };
    assign _838 = { gnd,
                    _837 };
    assign _846 = _838 | _845;
    assign _831 = ~ _830;
    assign _5889 = ~ g_hoff;
    assign _5886 = _790 & _788;
    assign _5887 = _5886 & _792;
    assign _5888 = _5887 ? _830 : g_hoff;
    assign _896 = _880 < g_ph;
    assign _897 = ~ _896;
    assign _837 = g_ph - _6359;
    assign _5872 = g_ph + _6359;
    assign _5873 = _900 ? _5872 : g_ph;
    assign _5874 = _894 ? _837 : _5873;
    assign _5876 = _795 ? _2288 : _5874;
    assign _5878 = _5876 + _6359;
    assign _4518 = _4514 == _2240;
    assign _4510 = { gnd,
                     _344 };
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4513 <= _2240;
        else
            _4513 <= _4510;
    end
    assign _4504 = { gnd,
                     _344 };
    assign _4506 = _4504 - _4100;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4509 <= _2240;
        else
            _4509 <= _4506;
    end
    assign _174 = host_lane1_div_frac;
    assign _4522 = { gnd,
                     _174 };
    assign _4524 = _4523[7:0];
    assign _4525 = _4520 ? _4524 : _4495;
    assign _4526 = _4492 ? _4525 : _4495;
    assign _4528 = _763 ? _478 : _4526;
    assign _175 = _4528;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4495 <= _478;
        else
            _4495 <= _175;
    end
    assign _4521 = { gnd,
                     _4495 };
    assign _4523 = _4521 + _4522;
    assign _4529 = _4523[8:8];
    assign _4530 = _4520 ? _4529 : g_extra_0;
    assign _4531 = _4492 ? _4530 : g_extra_0;
    assign _4533 = _763 ? _2458 : _4531;
    assign _176 = _4533;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_extra_0 <= _2458;
        else
            g_extra_0 <= _176;
    end
    assign _4514 = g_extra_0 ? _4513 : _4509;
    assign _4500 = { gnd,
                     g_ph };
    assign _4515 = _4500 == _4514;
    assign _4498 = ~ _900;
    assign _4497 = ~ _894;
    assign _4499 = _4497 & _4498;
    assign _4516 = _4499 & _4515;
    assign _4519 = _795 ? _4518 : _4516;
    assign _4496 = ~ _350;
    assign _4520 = _4496 & _4519;
    assign _5880 = _4520 ? _2288 : _5878;
    assign _4491 = ~ _350;
    assign _5869 = ~ _2610;
    assign _5862 = _5228 ? _2460 : _5223;
    assign _2449 = ~ _2448;
    assign _2442 = g_bitpos == _711;
    assign _178 = host_lane1_stuff_len;
    assign _5851 = g_run + _752;
    assign _5852 = _993 ? _5851 : _711;
    assign _5847 = g_run + _752;
    assign _5843 = _993 == g_last;
    assign _5841 = g_run == _711;
    assign _5842 = ~ _5841;
    assign _5844 = _5842 & _5843;
    assign _5848 = _5844 ? _5847 : _752;
    assign _5839 = _332 == _2780;
    assign _5853 = _5839 ? _5852 : _5848;
    assign _5854 = _1002 ? _5837 : _5853;
    assign _5833 = g_run + _752;
    assign _5834 = _4460 ? _5833 : _711;
    assign _5829 = g_run + _752;
    assign _5825 = _4460 == g_last;
    assign _5823 = g_run == _711;
    assign _5824 = ~ _5823;
    assign _5826 = _5824 & _5825;
    assign _5830 = _5826 ? _5829 : _752;
    assign _5821 = _332 == _2780;
    assign _5835 = _5821 ? _5834 : _5830;
    assign _4552 = _4551 ? _4549 : g_lim_0;
    assign _4553 = g_len_cap_0 ? _4552 : g_lim_0;
    assign _179 = _4553;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_lim_0 <= _478;
        else
            g_lim_0 <= _179;
    end
    assign _1159 = { _478,
                     g_lim_0 };
    assign _181 = host_lane1_frame_bits;
    assign _4544 = g_sr[3:0];
    assign _183 = host_lane1_len_max;
    assign _4545 = _183 < _4544;
    assign _4546 = _4545 ? _183 : _4544;
    assign _4548 = { _2458,
                     _4546,
                     _711 };
    assign _185 = host_lane1_skip;
    assign _4539 = { _3602,
                     _185 };
    assign _4549 = _4539 + _4548;
    assign _4550 = { _478,
                     _4549 };
    assign _4551 = _4550 < _181;
    assign _4574 = _4551 ? _2460 : g_len_known_0;
    assign _4560 = g_cnt[5:0];
    assign _4561 = _4560 == _316;
    assign _4556 = g_cnt[15:6];
    assign _4558 = _4556 == _2747;
    assign _4554 = ~ _318;
    assign _187 = host_lane1_len_en;
    assign _4555 = _187 & _4554;
    assign _4559 = _4555 & _4558;
    assign _4562 = _4559 & _4561;
    assign _4564 = _4562 ? _2460 : g_len_cap_0;
    assign _4565 = _1162 ? _4564 : g_len_cap_0;
    assign _4566 = _1147 ? _4565 : g_len_cap_0;
    assign _4567 = _1002 ? g_len_cap_0 : _4566;
    assign _4568 = _945 ? _4567 : g_len_cap_0;
    assign _4570 = g_len_cap_0 ? _2458 : _4568;
    assign _4572 = _763 ? _2458 : _4570;
    assign _188 = _4572;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_len_cap_0 <= _2458;
        else
            g_len_cap_0 <= _188;
    end
    assign _4575 = g_len_cap_0 ? _4574 : g_len_known_0;
    assign _4577 = _763 ? _2458 : _4575;
    assign _189 = _4577;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_len_known_0 <= _2458;
        else
            g_len_known_0 <= _189;
    end
    assign _1160 = g_len_known_0 ? _1159 : _181;
    assign _5813 = g_cnt + _6359;
    assign _5814 = _1162 ? _5813 : _5811;
    assign _5815 = _1147 ? _5814 : _5811;
    assign _5788 = _1002 ? _5787 : _993;
    assign _4457 = _4449[7:7];
    assign _4456 = _4449[6:6];
    assign _4455 = _4449[5:5];
    assign _4454 = _4449[4:4];
    assign _4453 = _4449[3:3];
    assign _4452 = _4449[2:2];
    assign _4451 = _4449[1:1];
    assign _4447 = _4439[7:7];
    assign _4446 = _4439[6:6];
    assign _4445 = _4439[5:5];
    assign _4444 = _4439[4:4];
    assign _4443 = _4439[3:3];
    assign _4442 = _4439[2:2];
    assign _4441 = _4439[1:1];
    assign _498 = _250[127:120];
    assign _497 = _250[119:112];
    assign _496 = _250[111:104];
    assign _495 = _250[103:96];
    assign _494 = _250[95:88];
    assign _493 = _250[87:80];
    assign _492 = _250[79:72];
    assign _491 = _250[71:64];
    assign _490 = _250[63:56];
    assign _489 = _250[55:48];
    assign _488 = _250[47:40];
    assign _487 = _250[39:32];
    assign _486 = _250[31:24];
    assign _485 = _250[23:16];
    assign _484 = _250[15:8];
    assign _5475 = _5342[0:0];
    assign _5476 = _5291 & _5475;
    assign _5474 = _5289[7:0];
    always @(posedge _437) begin
        if (_5476)
            _5477[_5283] <= _5474;
    end
    assign _5478 = _5477[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5481 <= _5478;
    end
    assign _5467 = _5342[1:1];
    assign _5468 = _5291 & _5467;
    assign _5466 = _5289[15:8];
    always @(posedge _437) begin
        if (_5468)
            _5469[_5283] <= _5466;
    end
    assign _5470 = _5469[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5473 <= _5470;
    end
    assign _5459 = _5342[2:2];
    assign _5460 = _5291 & _5459;
    assign _5458 = _5289[23:16];
    always @(posedge _437) begin
        if (_5460)
            _5461[_5283] <= _5458;
    end
    assign _5462 = _5461[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5465 <= _5462;
    end
    assign _5451 = _5342[3:3];
    assign _5452 = _5291 & _5451;
    assign _5450 = _5289[31:24];
    always @(posedge _437) begin
        if (_5452)
            _5453[_5283] <= _5450;
    end
    assign _5454 = _5453[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5457 <= _5454;
    end
    assign _5443 = _5342[4:4];
    assign _5444 = _5291 & _5443;
    assign _5442 = _5289[39:32];
    always @(posedge _437) begin
        if (_5444)
            _5445[_5283] <= _5442;
    end
    assign _5446 = _5445[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5449 <= _5446;
    end
    assign _5435 = _5342[5:5];
    assign _5436 = _5291 & _5435;
    assign _5434 = _5289[47:40];
    always @(posedge _437) begin
        if (_5436)
            _5437[_5283] <= _5434;
    end
    assign _5438 = _5437[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5441 <= _5438;
    end
    assign _5427 = _5342[6:6];
    assign _5428 = _5291 & _5427;
    assign _5426 = _5289[55:48];
    always @(posedge _437) begin
        if (_5428)
            _5429[_5283] <= _5426;
    end
    assign _5430 = _5429[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5433 <= _5430;
    end
    assign _5419 = _5342[7:7];
    assign _5420 = _5291 & _5419;
    assign _5418 = _5289[63:56];
    always @(posedge _437) begin
        if (_5420)
            _5421[_5283] <= _5418;
    end
    assign _5422 = _5421[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5425 <= _5422;
    end
    assign _5411 = _5342[8:8];
    assign _5412 = _5291 & _5411;
    assign _5410 = _5289[71:64];
    always @(posedge _437) begin
        if (_5412)
            _5413[_5283] <= _5410;
    end
    assign _5414 = _5413[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5417 <= _5414;
    end
    assign _5403 = _5342[9:9];
    assign _5404 = _5291 & _5403;
    assign _5402 = _5289[79:72];
    always @(posedge _437) begin
        if (_5404)
            _5405[_5283] <= _5402;
    end
    assign _5406 = _5405[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5409 <= _5406;
    end
    assign _5395 = _5342[10:10];
    assign _5396 = _5291 & _5395;
    assign _5394 = _5289[87:80];
    always @(posedge _437) begin
        if (_5396)
            _5397[_5283] <= _5394;
    end
    assign _5398 = _5397[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5401 <= _5398;
    end
    assign _5387 = _5342[11:11];
    assign _5388 = _5291 & _5387;
    assign _5386 = _5289[95:88];
    always @(posedge _437) begin
        if (_5388)
            _5389[_5283] <= _5386;
    end
    assign _5390 = _5389[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5393 <= _5390;
    end
    assign _5379 = _5342[12:12];
    assign _5380 = _5291 & _5379;
    assign _5378 = _5289[103:96];
    always @(posedge _437) begin
        if (_5380)
            _5381[_5283] <= _5378;
    end
    assign _5382 = _5381[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5385 <= _5382;
    end
    assign _5371 = _5342[13:13];
    assign _5372 = _5291 & _5371;
    assign _5370 = _5289[111:104];
    always @(posedge _437) begin
        if (_5372)
            _5373[_5283] <= _5370;
    end
    assign _5374 = _5373[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5377 <= _5374;
    end
    assign _5363 = _5342[14:14];
    assign _5364 = _5291 & _5363;
    assign _5362 = _5289[119:112];
    always @(posedge _437) begin
        if (_5364)
            _5365[_5283] <= _5362;
    end
    assign _5366 = _5365[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5369 <= _5366;
    end
    assign _5350 = f_pkt_g0 | f_pkt_g1;
    assign _5358 = _5350 | f_pkt_gh;
    assign _5349 = f_fetch_rd | f_sweeping;
    assign _5359 = _5349 | _5358;
    assign _5360 = _5359 | _5247;
    assign _5337 = _5268[3:0];
    assign _5339 = _5337 == _2718;
    assign _5334 = _5268[3:0];
    assign _5336 = _5334 == _3321;
    assign _5332 = 4'b0010;
    assign _5331 = _5268[3:0];
    assign _5333 = _5331 == _5332;
    assign _5329 = 4'b0011;
    assign _5328 = _5268[3:0];
    assign _5330 = _5328 == _5329;
    assign _5326 = 4'b0100;
    assign _5325 = _5268[3:0];
    assign _5327 = _5325 == _5326;
    assign _5323 = 4'b0101;
    assign _5322 = _5268[3:0];
    assign _5324 = _5322 == _5323;
    assign _5320 = 4'b0110;
    assign _5319 = _5268[3:0];
    assign _5321 = _5319 == _5320;
    assign _5317 = 4'b0111;
    assign _5316 = _5268[3:0];
    assign _5318 = _5316 == _5317;
    assign _5313 = _5268[3:0];
    assign _5315 = _5313 == _2367;
    assign _5311 = 4'b1001;
    assign _5310 = _5268[3:0];
    assign _5312 = _5310 == _5311;
    assign _5308 = 4'b1010;
    assign _5307 = _5268[3:0];
    assign _5309 = _5307 == _5308;
    assign _5305 = 4'b1011;
    assign _5304 = _5268[3:0];
    assign _5306 = _5304 == _5305;
    assign _5302 = 4'b1100;
    assign _5301 = _5268[3:0];
    assign _5303 = _5301 == _5302;
    assign _5299 = 4'b1101;
    assign _5298 = _5268[3:0];
    assign _5300 = _5298 == _5299;
    assign _5296 = 4'b1110;
    assign _5295 = _5268[3:0];
    assign _5297 = _5295 == _5296;
    assign _5293 = 4'b1111;
    assign _5292 = _5268[3:0];
    assign _5294 = _5292 == _5293;
    assign _5340 = { _5294,
                     _5297,
                     _5300,
                     _5303,
                     _5306,
                     _5309,
                     _5312,
                     _5315,
                     _5318,
                     _5321,
                     _5324,
                     _5327,
                     _5330,
                     _5333,
                     _5336,
                     _5339 };
    assign _5342 = f_store_we ? _2732 : _5340;
    assign _5343 = _5342[15:15];
    assign _5291 = f_store_we | f_rmw_go;
    assign _5344 = _5291 & _5343;
    assign _191 = host_rec_wdata;
    assign _193 = host_pkt_wdata;
    assign _4585 = _4581 ? _193 : _4584;
    assign _194 = _4585;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4584 <= _478;
        else
            _4584 <= _194;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4589 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _196 = _4589;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pkt_wd1 <= _478;
        else
            f_pkt_wd1 <= _196;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4596 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _198 = _4596;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pkt_wd0 <= _478;
        else
            f_pkt_wd0 <= _198;
    end
    always @* begin
        case (_2595)
        0:
            _5284 = f_pkt_wd0;
        1:
            _5284 = f_pkt_wd1;
        2:
            _5284 = _4584;
        default:
            _5284 = _4584;
        endcase
    end
    assign _5285 = { _5284,
                     _5284 };
    assign _5286 = { _5285,
                     _5285 };
    assign _5287 = { _5286,
                     _5286 };
    assign _5288 = { _5287,
                     _5287 };
    assign _5289 = f_store_we ? _191 : _5288;
    assign _5290 = _5289[127:120];
    always @(posedge _437) begin
        if (_5344)
            _5345[_5283] <= _5290;
    end
    assign _5278 = f_pf_n[1:0];
    assign _5277 = f_beat_r[1:0];
    assign _5279 = _1295 ? _5278 : _5277;
    assign f_beat = { gnd,
                      _5279 };
    assign _5281 = f_beat[1:0];
    assign _5282 = { _1293,
                     _5281 };
    assign _4599 = 13'b0000000000001;
    assign _4600 = f_sw_cnt + _4599;
    assign _4598 = _3771 ? _2750 : f_sw_cnt;
    assign _4601 = f_sweeping ? _4600 : _4598;
    assign _199 = _4601;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_sw_cnt <= _2750;
        else
            f_sw_cnt <= _199;
    end
    assign _5275 = f_sw_cnt[11:4];
    assign _201 = host_rec_waddr;
    assign _5271 = f_pf_n[1:0];
    assign _4068 = _4050 ? _4029 : _4033;
    assign _4067 = _4053 ? _4038 : _4043;
    assign _4069 = _4064 ? _4068 : _4067;
    assign _4065 = _4053 | _4055;
    assign _4064 = _4050 | _4051;
    assign _4066 = _4064 | _4065;
    assign _4070 = _4066 ? _4069 : _4043;
    assign _4061 = _4032 ? _4029 : _4033;
    assign _4060 = _4041 ? _4038 : _4043;
    assign _4062 = _4057 ? _4061 : _4060;
    assign _4058 = _4041 | _4046;
    assign _4057 = _4032 | _4036;
    assign _4059 = _4057 | _4058;
    assign _4063 = _4059 ? _4062 : _4043;
    assign _2253 = _1787[62:62];
    assign _2252 = _2250 == _2718;
    assign _2254 = _2252 & _2253;
    assign _2255 = _2254 & f_tx_last;
    assign _2256 = ~ _2255;
    assign _2250 = _1787[61:58];
    always @* begin
        case (_2250)
        0:
            _2257 = _2256;
        1:
            _2257 = _1675;
        2:
            _2257 = _1679;
        3:
            _2257 = _1683;
        4:
            _2257 = f_tx_empty;
        5:
            _2257 = _1114;
        6:
            _2257 = f_flag6;
        7:
            _2257 = _1702;
        8:
            _2257 = _543;
        9:
            _2257 = _1022;
        10:
            _2257 = _1025;
        11:
            _2257 = _1028;
        12:
            _2257 = _798;
        13:
            _2257 = _1012;
        14:
            _2257 = _1710;
        default:
            _2257 = _1018;
        endcase
    end
    assign _2258 = _2257 ^ _2253;
    assign _4043 = _1787[110:105];
    assign _4044 = _4043 == _1293;
    assign _4045 = ~ _4044;
    assign f_valid3 = _1787[111:111];
    assign _4046 = f_valid3 & _4045;
    assign _4055 = _4046 & _2258;
    assign _2085 = _1781[62:62];
    assign _2084 = _2082 == _2718;
    assign _2086 = _2084 & _2085;
    assign _2087 = _2086 & f_tx_last;
    assign _2088 = ~ _2087;
    assign _2082 = _1781[61:58];
    always @* begin
        case (_2082)
        0:
            _2089 = _2088;
        1:
            _2089 = _1675;
        2:
            _2089 = _1679;
        3:
            _2089 = _1683;
        4:
            _2089 = f_tx_empty;
        5:
            _2089 = _1114;
        6:
            _2089 = f_flag6;
        7:
            _2089 = _1702;
        8:
            _2089 = _543;
        9:
            _2089 = _1022;
        10:
            _2089 = _1025;
        11:
            _2089 = _1028;
        12:
            _2089 = _798;
        13:
            _2089 = _1012;
        14:
            _2089 = _1710;
        default:
            _2089 = _1018;
        endcase
    end
    assign _2090 = _2089 ^ _2085;
    assign _4038 = _1781[110:105];
    assign _4039 = _4038 == _1293;
    assign _4040 = ~ _4039;
    assign f_valid2 = _1781[111:111];
    assign _4041 = f_valid2 & _4040;
    assign _4053 = _4041 & _2090;
    assign _1918 = _1775[62:62];
    assign _1917 = _1915 == _2718;
    assign _1919 = _1917 & _1918;
    assign _1920 = _1919 & f_tx_last;
    assign _1921 = ~ _1920;
    assign _1915 = _1775[61:58];
    always @* begin
        case (_1915)
        0:
            _1922 = _1921;
        1:
            _1922 = _1675;
        2:
            _1922 = _1679;
        3:
            _1922 = _1683;
        4:
            _1922 = f_tx_empty;
        5:
            _1922 = _1114;
        6:
            _1922 = f_flag6;
        7:
            _1922 = _1702;
        8:
            _1922 = _543;
        9:
            _1922 = _1022;
        10:
            _1922 = _1025;
        11:
            _1922 = _1028;
        12:
            _1922 = _798;
        13:
            _1922 = _1012;
        14:
            _1922 = _1710;
        default:
            _1922 = _1018;
        endcase
    end
    assign _1923 = _1922 ^ _1918;
    assign _4033 = _1775[110:105];
    assign _4034 = _4033 == _1293;
    assign _4035 = ~ _4034;
    assign _4036 = f_valid1 & _4035;
    assign _4051 = _4036 & _1923;
    assign _4605 = _1002 ? _2460 : _4603;
    assign _4603 = _960 ? _2460 : _1018;
    assign _4606 = _945 ? _4605 : _4603;
    assign _4608 = _763 ? _2458 : _4606;
    assign _4610 = _761 ? _2458 : _4608;
    assign _202 = _4610;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1018 <= _2458;
        else
            _1018 <= _202;
    end
    assign _4900 = _4629[7:0];
    assign _4901 = _4900 == _4699;
    assign _4866 = _4629[7:0];
    assign _4867 = _4866 + _4699;
    assign _4868 = { _478,
                     _4867 };
    assign _4862 = 16'b1010000000000001;
    assign _4860 = _4854[15:1];
    assign _4861 = { _2458,
                     _4860 };
    assign _4863 = _4861 ^ _4862;
    assign _4857 = _4854[15:1];
    assign _4858 = { _2458,
                     _4857 };
    assign _4850 = _4844[15:1];
    assign _4851 = { _2458,
                     _4850 };
    assign _4853 = _4851 ^ _4862;
    assign _4847 = _4844[15:1];
    assign _4848 = { _2458,
                     _4847 };
    assign _4840 = _4834[15:1];
    assign _4841 = { _2458,
                     _4840 };
    assign _4843 = _4841 ^ _4862;
    assign _4837 = _4834[15:1];
    assign _4838 = { _2458,
                     _4837 };
    assign _4830 = _4824[15:1];
    assign _4831 = { _2458,
                     _4830 };
    assign _4833 = _4831 ^ _4862;
    assign _4827 = _4824[15:1];
    assign _4828 = { _2458,
                     _4827 };
    assign _4820 = _4814[15:1];
    assign _4821 = { _2458,
                     _4820 };
    assign _4823 = _4821 ^ _4862;
    assign _4817 = _4814[15:1];
    assign _4818 = { _2458,
                     _4817 };
    assign _4810 = _4804[15:1];
    assign _4811 = { _2458,
                     _4810 };
    assign _4813 = _4811 ^ _4862;
    assign _4807 = _4804[15:1];
    assign _4808 = { _2458,
                     _4807 };
    assign _4800 = _4794[15:1];
    assign _4801 = { _2458,
                     _4800 };
    assign _4803 = _4801 ^ _4862;
    assign _4797 = _4794[15:1];
    assign _4798 = { _2458,
                     _4797 };
    assign _4790 = _4784[15:1];
    assign _4791 = { _2458,
                     _4790 };
    assign _4793 = _4791 ^ _4862;
    assign _4787 = _4784[15:1];
    assign _4788 = { _2458,
                     _4787 };
    assign _4783 = { _478,
                     _4699 };
    assign _4784 = _4629 ^ _4783;
    assign _4785 = _4784[0:0];
    assign _4794 = _4785 ? _4793 : _4788;
    assign _4795 = _4794[0:0];
    assign _4804 = _4795 ? _4803 : _4798;
    assign _4805 = _4804[0:0];
    assign _4814 = _4805 ? _4813 : _4808;
    assign _4815 = _4814[0:0];
    assign _4824 = _4815 ? _4823 : _4818;
    assign _4825 = _4824[0:0];
    assign _4834 = _4825 ? _4833 : _4828;
    assign _4835 = _4834[0:0];
    assign _4844 = _4835 ? _4843 : _4838;
    assign _4845 = _4844[0:0];
    assign _4854 = _4845 ? _4853 : _4848;
    assign _4855 = _4854[0:0];
    assign _4864 = _4855 ? _4863 : _4858;
    assign _4778 = 8'b00000111;
    assign _4775 = _4770[6:0];
    assign _4777 = { _4775,
                     _2458 };
    assign _4779 = _4777 ^ _4778;
    assign _4772 = _4770[6:0];
    assign _4774 = { _4772,
                     _2458 };
    assign _4765 = _4760[6:0];
    assign _4767 = { _4765,
                     _2458 };
    assign _4769 = _4767 ^ _4778;
    assign _4762 = _4760[6:0];
    assign _4764 = { _4762,
                     _2458 };
    assign _4755 = _4750[6:0];
    assign _4757 = { _4755,
                     _2458 };
    assign _4759 = _4757 ^ _4778;
    assign _4752 = _4750[6:0];
    assign _4754 = { _4752,
                     _2458 };
    assign _4745 = _4740[6:0];
    assign _4747 = { _4745,
                     _2458 };
    assign _4749 = _4747 ^ _4778;
    assign _4742 = _4740[6:0];
    assign _4744 = { _4742,
                     _2458 };
    assign _4735 = _4730[6:0];
    assign _4737 = { _4735,
                     _2458 };
    assign _4739 = _4737 ^ _4778;
    assign _4732 = _4730[6:0];
    assign _4734 = { _4732,
                     _2458 };
    assign _4725 = _4720[6:0];
    assign _4727 = { _4725,
                     _2458 };
    assign _4729 = _4727 ^ _4778;
    assign _4722 = _4720[6:0];
    assign _4724 = { _4722,
                     _2458 };
    assign _4715 = _4710[6:0];
    assign _4717 = { _4715,
                     _2458 };
    assign _4719 = _4717 ^ _4778;
    assign _4712 = _4710[6:0];
    assign _4714 = { _4712,
                     _2458 };
    assign _4705 = _4700[6:0];
    assign _4707 = { _4705,
                     _2458 };
    assign _4709 = _4707 ^ _4778;
    assign _4702 = _4700[6:0];
    assign _4704 = { _4702,
                     _2458 };
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4698 <= _478;
        else
            _4698 <= _4695;
    end
    assign _4632 = _209[2:2];
    assign _4699 = _4632 ? _4698 : f_eng_d;
    assign _4631 = _4629[7:0];
    assign _4700 = _4631 ^ _4699;
    assign _4701 = _4700[7:7];
    assign _4710 = _4701 ? _4709 : _4704;
    assign _4711 = _4710[7:7];
    assign _4720 = _4711 ? _4719 : _4714;
    assign _4721 = _4720[7:7];
    assign _4730 = _4721 ? _4729 : _4724;
    assign _4731 = _4730[7:7];
    assign _4740 = _4731 ? _4739 : _4734;
    assign _4741 = _4740[7:7];
    assign _4750 = _4741 ? _4749 : _4744;
    assign _4751 = _4750[7:7];
    assign _4760 = _4751 ? _4759 : _4754;
    assign _4761 = _4760[7:7];
    assign _4770 = _4761 ? _4769 : _4764;
    assign _4771 = _4770[7:7];
    assign _4780 = _4771 ? _4779 : _4774;
    assign _4781 = { _478,
                     _4780 };
    assign _4625 = _4611 == _2780;
    assign _4628 = _4625 ? _2732 : _2288;
    assign _4872 = _4611 == _3602;
    assign _4874 = _4872 ? _2288 : _4628;
    assign _4870 = _4620 ? _4869 : _463;
    assign _4875 = _4614 ? _4874 : _4870;
    assign _203 = _4875;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _463 <= _2288;
        else
            _463 <= _203;
    end
    assign _4891 = _4620 ? _2458 : _4623;
    assign _4887 = f_w_rx_pin[2:2];
    assign _4885 = f_w_rx_op == _3602;
    assign _4886 = _2305 & _4885;
    assign _4888 = _4886 & _4887;
    assign _4883 = _4882 | _296;
    assign _4889 = _4883 | _4888;
    assign _4893 = _4889 ? _2460 : _4891;
    assign _4895 = _4614 ? _2458 : _4893;
    assign _204 = _4895;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4623 <= _2458;
        else
            _4623 <= _204;
    end
    assign _4629 = _4623 ? _4628 : _463;
    always @* begin
        case (_4611)
        0:
            _4869 = _4629;
        1:
            _4869 = _4781;
        2:
            _4869 = _4864;
        default:
            _4869 = _4868;
        endcase
    end
    assign _4899 = _4869 == _2288;
    assign _4897 = _4611 == _2695;
    assign _4902 = _4897 ? _4901 : _4899;
    assign _4616 = f_act_en & _2421;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4619 <= _2458;
        else
            _4619 <= _4616;
    end
    assign _4615 = _209[2:2];
    assign _4620 = _4615 ? _4619 : f_eng_push;
    assign _4903 = _4620 ? _4902 : _1709;
    assign _4611 = _209[1:0];
    assign _4613 = _4611 == _3602;
    assign _4614 = _2553 | _4613;
    assign _4905 = _4614 ? _2458 : _4903;
    assign _205 = _4905;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1709 <= _2458;
        else
            _1709 <= _205;
    end
    assign _4908 = _1147 ? _4907 : g_sr;
    assign _4909 = _1002 ? g_sr : _4908;
    assign _4910 = _945 ? _4909 : g_sr;
    assign _4912 = _763 ? _2288 : _4910;
    assign _206 = _4912;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_sr <= _2288;
        else
            g_sr <= _206;
    end
    assign _4906 = g_sr[14:0];
    assign _4907 = { _4906,
                     _993 };
    assign _4914 = _4907 ^ _213;
    assign _4915 = _4914 & _211;
    assign _4917 = _4915 == _2288;
    assign _4913 = ~ _318;
    assign _4918 = _4913 & _4917;
    assign _4920 = _4918 ? _2460 : _1015;
    assign _4921 = _1147 ? _4920 : _1015;
    assign _4922 = _1002 ? _1015 : _4921;
    assign _4923 = _945 ? _4922 : _1015;
    assign _4925 = _763 ? _2458 : _4923;
    assign _4927 = _761 ? _2458 : _4925;
    assign _207 = _4927;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1015 <= _2458;
        else
            _1015 <= _207;
    end
    assign _209 = host_crc_cfg;
    assign _1703 = _209[1:0];
    assign _1705 = _1703 == _3602;
    assign _1706 = ~ _1705;
    assign _1710 = _1706 ? _1709 : _1015;
    assign _211 = host_lane1_sync_mask;
    assign _213 = host_lane1_sync;
    assign _4960 = g_crc[31:16];
    assign _4961 = _4960 ^ _213;
    assign _4962 = _4961 & _211;
    assign _4964 = _4962 == _2288;
    assign _4935 = _993 == _4222;
    assign _4936 = ~ _4935;
    assign _4938 = _4934 ? _4937 : g_crc_bad;
    assign _4939 = _1147 ? _4938 : g_crc_bad;
    assign _4940 = _1002 ? g_crc_bad : _4939;
    assign _4941 = _945 ? _4940 : g_crc_bad;
    assign _4943 = _763 ? _2458 : _4941;
    assign _214 = _4943;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_crc_bad <= _2458;
        else
            g_crc_bad <= _214;
    end
    assign _4937 = g_crc_bad | _4936;
    assign _4954 = ~ _4937;
    assign _4953 = g_left == _6206;
    assign _4955 = _4953 ? _4954 : _1012;
    assign _4956 = _4934 ? _4955 : _1012;
    assign _4957 = _1147 ? _4956 : _1012;
    assign _4958 = _1002 ? _1012 : _4957;
    assign _4959 = _945 ? _4958 : _1012;
    assign _4947 = ~ _761;
    assign _4945 = ~ _763;
    assign _4944 = g_rx_push & _318;
    assign _4946 = _4944 & _4945;
    assign _4948 = _4946 & _4947;
    assign _215 = _4948;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_resid_chk <= _2458;
        else
            g_resid_chk <= _215;
    end
    assign _4965 = g_resid_chk ? _4964 : _4959;
    assign _4967 = _763 ? _2458 : _4965;
    assign _4969 = _761 ? _2458 : _4967;
    assign _216 = _4969;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1012 <= _2458;
        else
            _1012 <= _216;
    end
    assign _5034 = _751 ? _2460 : _5032;
    assign _5005 = _1091 ? _5004 : _4972;
    assign _5006 = _1083 ? _5005 : _4972;
    assign _217 = _5006;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4972 <= _2458;
        else
            _4972 <= _217;
    end
    assign _5018 = ~ _5004;
    assign _5016 = ~ f_lane0_out;
    assign _5017 = _5004 ? f_lane0_out : _5016;
    always @* begin
        case (_402)
        0:
            _5019 = _5004;
        1:
            _5019 = _5017;
        2:
            _5019 = _5018;
        default:
            _5019 = _5004;
        endcase
    end
    assign _5020 = _1091 ? _5019 : _2460;
    assign _5021 = _1083 ? _5020 : f_lane0_out;
    assign _5013 = ~ _1082;
    assign _5010 = _402 == _2780;
    assign _5007 = ~ _411;
    assign _5008 = _510 & _5007;
    assign _5011 = _5008 & _5010;
    assign _5012 = _5011 & _693;
    assign _5014 = _5012 & _5013;
    assign _5022 = _5014 ? _4972 : _5021;
    assign _5024 = _709 ? _2460 : _5022;
    assign _5026 = _1066 ? _2460 : _5024;
    assign _5028 = _505 ? _2460 : _5026;
    assign _5030 = _503 ? _2460 : _5028;
    assign _218 = _5030;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _218;
    end
    assign _707 = _526 == f_lane0_out;
    assign _708 = ~ _707;
    assign _701 = _402 == _2780;
    assign _702 = ~ _701;
    assign _698 = ~ _406;
    assign _220 = host_lane0_readback;
    assign _695 = ~ _411;
    assign _696 = _510 & _695;
    assign _697 = _696 & _220;
    assign _699 = _697 & _698;
    assign _703 = _699 & _702;
    assign _704 = _703 & _693;
    assign _709 = _704 & _708;
    assign _5032 = _709 ? _2460 : _1028;
    assign _5035 = _694 ? _5034 : _5032;
    assign _5037 = _505 ? _2458 : _5035;
    assign _5039 = _503 ? _2458 : _5037;
    assign _221 = _5039;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1028 <= _2458;
        else
            _1028 <= _221;
    end
    assign _5042 = _1031 ? _5041 : g_sr_0;
    assign _5043 = _751 ? g_sr_0 : _5042;
    assign _5044 = _694 ? _5043 : g_sr_0;
    assign _5046 = _505 ? _2288 : _5044;
    assign _222 = _5046;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_sr_0 <= _2288;
        else
            g_sr_0 <= _222;
    end
    assign _5040 = g_sr_0[14:0];
    assign _5041 = { _5040,
                     _742 };
    assign _5048 = _5041 ^ _227;
    assign _5049 = _5048 & _225;
    assign _5051 = _5049 == _2288;
    assign _5047 = ~ _374;
    assign _5052 = _5047 & _5051;
    assign _5054 = _5052 ? _2460 : _1025;
    assign _5055 = _1031 ? _5054 : _1025;
    assign _5056 = _751 ? _1025 : _5055;
    assign _5057 = _694 ? _5056 : _1025;
    assign _5059 = _505 ? _2458 : _5057;
    assign _5061 = _503 ? _2458 : _5059;
    assign _223 = _5061;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1025 <= _2458;
        else
            _1025 <= _223;
    end
    assign _225 = host_lane0_sync_mask;
    assign _227 = host_lane0_sync;
    assign _5094 = g_crc_0[31:16];
    assign _5095 = _5094 ^ _227;
    assign _5096 = _5095 & _225;
    assign _5098 = _5096 == _2288;
    assign _5069 = _742 == _4977;
    assign _5070 = ~ _5069;
    assign _5072 = _5068 ? _5071 : g_crc_bad_0;
    assign _5073 = _1031 ? _5072 : g_crc_bad_0;
    assign _5074 = _751 ? g_crc_bad_0 : _5073;
    assign _5075 = _694 ? _5074 : g_crc_bad_0;
    assign _5077 = _505 ? _2458 : _5075;
    assign _228 = _5077;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_crc_bad_0 <= _2458;
        else
            g_crc_bad_0 <= _228;
    end
    assign _5071 = g_crc_bad_0 | _5070;
    assign _5088 = ~ _5071;
    assign _5087 = g_left_0 == _6206;
    assign _5089 = _5087 ? _5088 : _1022;
    assign _5090 = _5068 ? _5089 : _1022;
    assign _5091 = _1031 ? _5090 : _1022;
    assign _5092 = _751 ? _1022 : _5091;
    assign _5093 = _694 ? _5092 : _1022;
    assign _5081 = ~ _503;
    assign _5079 = ~ _505;
    assign _5078 = g_rx_push_0 & _374;
    assign _5080 = _5078 & _5079;
    assign _5082 = _5080 & _5081;
    assign _229 = _5082;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_resid_chk_0 <= _2458;
        else
            g_resid_chk_0 <= _229;
    end
    assign _5099 = g_resid_chk_0 ? _5098 : _5093;
    assign _5101 = _505 ? _2458 : _5099;
    assign _5103 = _503 ? _2458 : _5101;
    assign _230 = _5103;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1022 <= _2458;
        else
            _1022 <= _230;
    end
    assign _232 = host_match_addr;
    assign _1701 = f_rx_sr[7:1];
    assign _1702 = _1701 == _232;
    assign _1699 = f_rx_sr[7:7];
    assign _1697 = f_rx_sr[6:6];
    assign _1695 = f_rx_sr[5:5];
    assign _1693 = f_rx_sr[4:4];
    assign _1691 = f_rx_sr[3:3];
    assign _1689 = f_rx_sr[2:2];
    assign _1687 = f_rx_sr[1:1];
    assign _1686 = f_rx_sr[0:0];
    assign _1688 = _1686 ^ _1687;
    assign _1690 = _1688 ^ _1689;
    assign _1692 = _1690 ^ _1691;
    assign _1694 = _1692 ^ _1693;
    assign _1696 = _1694 ^ _1695;
    assign _1698 = _1696 ^ _1697;
    assign f_flag6 = _1698 ^ _1699;
    assign _5141 = f_rx_used + _6206;
    assign _5139 = f_rx_used - _6206;
    assign _5142 = _3388 ? _5141 : _5139;
    assign _5135 = f_rx_rc - _6206;
    assign _5136 = _3402 ? _5135 : f_rx_rc;
    assign _5131 = ~ _296;
    assign _5125 = ~ f_eng_push;
    assign _5126 = _4882 & _5125;
    assign _5114 = _4882 & f_eng_push;
    assign _5113 = _5112 | _4882;
    assign _5115 = _2350 ? _5114 : _5113;
    assign _5108 = ~ _2350;
    assign _5109 = _5108 & _4882;
    assign _5116 = f_eng_wait ? _5115 : _5109;
    assign _5105 = ~ f_eng_push;
    assign _5104 = ~ f_eng_wait;
    assign _5106 = _5104 & _5105;
    assign _5107 = _296 | _5106;
    assign _5118 = _5107 ? _2458 : _5116;
    assign _233 = _5118;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5112 <= _2458;
        else
            _5112 <= _233;
    end
    assign _5127 = _5112 | _5126;
    assign _5124 = f_eng_wait & _2350;
    assign _5128 = _5124 & _5127;
    assign _5121 = ~ f_eng_push;
    assign _5122 = _5121 | _2350;
    assign _4878 = f_w_rx_pin[1:1];
    assign _4876 = ~ f_entry_now;
    assign _4877 = _2323 & _4876;
    assign _4879 = _4877 & _4878;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4882 <= _2458;
        else
            _4882 <= _4879;
    end
    assign _5119 = ~ f_eng_wait;
    assign _5120 = _5119 & _4882;
    assign _5123 = _5120 & _5122;
    assign _5129 = _5123 | _5128;
    assign _234 = _5129;
    assign _5132 = _234 & _5131;
    assign _5130 = ~ _294;
    assign _5133 = _5130 | _5132;
    assign _5144 = _5133 ? _5143 : _5136;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5147 <= _1292;
        else
            _5147 <= _5144;
    end
    assign f_rx_rc = _5147;
    assign _3384 = f_rx_rc == _1292;
    assign _3401 = ~ _3384;
    assign _237 = host_rx_pop;
    assign _3402 = _237 & _3401;
    assign _3387 = ~ _296;
    assign _3385 = ~ _1114;
    assign _5154 = ~ _5153;
    assign _5150 = f_eng_wait | f_eng_push;
    assign _5148 = _1146 | _1228;
    assign _5149 = _1112 | _5148;
    assign _5151 = _5149 | _5150;
    assign _5155 = _5151 & _5154;
    assign f_rx_push = _5155;
    assign _3386 = f_rx_push & _3385;
    assign _3388 = _3386 & _3387;
    assign _5137 = _3388 ^ _3402;
    assign _5143 = _5137 ? _5142 : f_rx_used;
    assign _5156 = _296 ? _5136 : _5143;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5159 <= _1292;
        else
            _5159 <= _5156;
    end
    assign f_rx_used = _5159;
    assign _1114 = f_rx_used == _1115;
    assign _1683 = f_rx_sr[0:0];
    assign _5179 = f_tx_sr[7:1];
    assign _5180 = { vdd,
                     _5179 };
    assign _5175 = f_tx_sr[7:4];
    assign _5176 = { _5293,
                     _5175 };
    assign _5172 = f_tx_sr[7:2];
    assign _5173 = { _2695,
                     _5172 };
    assign _5169 = f_tx_sr[7:1];
    assign _5170 = { vdd,
                     _5169 };
    assign _3664 = f_w_rx_pin[1:0];
    assign _3662 = f_w_rx_op == _3602;
    assign _3665 = _3662 ? _3664 : _3602;
    always @* begin
        case (_3665)
        0:
            _5178 = _5170;
        1:
            _5178 = _5173;
        2:
            _5178 = _5176;
        default:
            _5178 = _1135;
        endcase
    end
    assign _5181 = f_entry_now ? _5180 : _5178;
    assign _5167 = _4695[7:7];
    assign _5166 = _4695[6:6];
    assign _5165 = _4695[5:5];
    assign _5164 = _4695[4:4];
    assign _5163 = _4695[3:3];
    assign _5162 = _4695[2:2];
    assign _5161 = _4695[1:1];
    assign _5160 = _4695[0:0];
    assign _5168 = { _5160,
                     _5161,
                     _5162,
                     _5163,
                     _5164,
                     _5165,
                     _5166,
                     _5167 };
    assign _4695 = f_tx_empty ? _1135 : _4435;
    always @* begin
        case (f_a_tx_op)
        0:
            _5182 = f_tx_sr;
        1:
            _5182 = _4695;
        2:
            _5182 = _5168;
        default:
            _5182 = _5181;
        endcase
    end
    assign _5183 = f_act_en ? _5182 : f_tx_sr;
    assign _240 = _5183;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tx_sr <= _478;
        else
            f_tx_sr <= _240;
    end
    assign _1679 = f_tx_sr[0:0];
    assign _242 = host_cnt_b;
    assign _5196 = _466 + _1139;
    assign _244 = host_cnt_a;
    assign _246 = host_cnt_updown;
    assign _5197 = _246 ? _5196 : _244;
    assign _5194 = _466 - _1139;
    assign _5190 = _2413[30:29];
    assign _5189 = _1413[30:29];
    assign _5191 = _1295 ? _5190 : _5189;
    assign _5187 = _1787[99:98];
    assign _5186 = _1781[99:98];
    assign _5185 = _1775[99:98];
    assign _5184 = _1324[99:98];
    always @* begin
        case (f_winner)
        0:
            _5188 = _5184;
        1:
            _5188 = _5185;
        2:
            _5188 = _5186;
        default:
            _5188 = _5187;
        endcase
    end
    assign _5192 = f_entry_now ? _5191 : _5188;
    always @* begin
        case (_5192)
        0:
            _5198 = _466;
        1:
            _5198 = _5194;
        2:
            _5198 = _5197;
        default:
            _5198 = _242;
        endcase
    end
    assign _5199 = f_act_en ? _5198 : _466;
    assign _247 = _5199;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _466 <= _478;
        else
            _466 <= _247;
    end
    assign _1675 = _466 == _478;
    assign f_tx_head_mark = _4434[8:8];
    assign _5206 = ~ f_tx_empty;
    assign _5208 = _5206 & f_tx_head_mark;
    assign _5203 = f_a_tx_op == _2780;
    assign _5201 = f_a_tx_op == _2779;
    assign _5204 = _5201 | _5203;
    assign _5205 = f_act_en & _5204;
    assign _5209 = _5205 ? _5208 : f_tx_last;
    assign _248 = _5209;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_tx_last <= _2458;
        else
            f_tx_last <= _248;
    end
    assign _1667 = _1324[62:62];
    assign _1666 = _1664 == _2718;
    assign _1668 = _1666 & _1667;
    assign _1672 = _1668 & f_tx_last;
    assign _1673 = ~ _1672;
    assign _1664 = _1324[61:58];
    always @* begin
        case (_1664)
        0:
            _1711 = _1673;
        1:
            _1711 = _1675;
        2:
            _1711 = _1679;
        3:
            _1711 = _1683;
        4:
            _1711 = f_tx_empty;
        5:
            _1711 = _1114;
        6:
            _1711 = f_flag6;
        7:
            _1711 = _1702;
        8:
            _1711 = _543;
        9:
            _1711 = _1022;
        10:
            _1711 = _1025;
        11:
            _1711 = _1028;
        12:
            _1711 = _798;
        13:
            _1711 = _1012;
        14:
            _1711 = _1710;
        default:
            _1711 = _1018;
        endcase
    end
    assign _1712 = _1711 ^ _1667;
    assign _4050 = _4032 & _1712;
    assign _4052 = _4050 | _4051;
    assign _4054 = _4052 | _4053;
    assign _4056 = _4054 | _4055;
    assign _4071 = _4056 ? _4070 : _4063;
    assign _5210 = _4075 ? _4071 : f_pf_loc;
    assign _249 = _5210;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pf_loc <= _1292;
        else
            f_pf_loc <= _249;
    end
    assign _5272 = { f_pf_loc,
                     _5271 };
    assign _5270 = _5269[11:4];
    assign _5273 = _5247 ? _5272 : _5270;
    assign _5274 = f_store_we ? _201 : _5273;
    assign _5276 = f_sweeping ? _5275 : _5274;
    assign _5283 = f_fetch_rd ? _5282 : _5276;
    assign _5346 = _5345[_5283];
    always @(posedge _437) begin
        if (_5360)
            _5361 <= _5346;
    end
    assign _5482 = { _5361,
                     _5369,
                     _5377,
                     _5385,
                     _5393,
                     _5401,
                     _5409,
                     _5417,
                     _5425,
                     _5433,
                     _5441,
                     _5449,
                     _5457,
                     _5465,
                     _5473,
                     _5481 };
    assign _250 = _5482;
    assign _483 = _250[7:0];
    always @* begin
        case (_2595)
        0:
            _5268 = f_pkt_wa0;
        1:
            _5268 = f_pkt_wa1;
        2:
            _5268 = _5255;
        default:
            _5268 = _5255;
        endcase
    end
    assign _5265 = f_pkt_addr0[11:0];
    assign _5483 = f_pkt_addr0[11:0];
    assign _5484 = f_pkt_acc0 ? _5483 : f_pkt_wa0;
    assign _251 = _5484;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pkt_wa0 <= _2795;
        else
            f_pkt_wa0 <= _251;
    end
    assign _5266 = f_pkt_tx_req0 ? _5265 : f_pkt_wa0;
    assign _5259 = f_pkt_addr1[11:0];
    assign _5485 = f_pkt_addr1[11:0];
    assign _5486 = f_pkt_acc1 ? _5485 : f_pkt_wa1;
    assign _252 = _5486;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pkt_wa1 <= _2795;
        else
            f_pkt_wa1 <= _252;
    end
    assign _5260 = f_pkt_tx_req1 ? _5259 : f_pkt_wa1;
    assign _4580 = ~ f_sweeping;
    assign _254 = host_pkt_addr;
    assign _2510 = { gnd,
                     _254 };
    assign _2513 = _2510 < _2512;
    assign _2514 = _257 & _2513;
    assign _5490 = ~ _5489;
    assign _5491 = f_pkt_gh & _5490;
    assign _255 = _5491;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _476 <= _2458;
        else
            _476 <= _255;
    end
    assign _5497 = _2595 == _2780;
    assign _5498 = f_rmw_go & _5497;
    assign _257 = host_pkt_we;
    assign _5492 = _4581 ? _257 : _5489;
    assign _258 = _5492;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5489 <= _2458;
        else
            _5489 <= _258;
    end
    assign _5494 = ~ _5489;
    assign _5354 = f_pkt_tx_req1 | _5233;
    assign _5355 = ~ _5354;
    assign _5351 = f_pkt_tx_req0 | _4203;
    assign _5352 = ~ _5351;
    assign _5353 = _4183 & _5352;
    assign _5356 = _5353 & _5355;
    assign f_pkt_gh = _5356 & _5239;
    assign _5495 = f_pkt_gh & _5494;
    assign _5499 = _5495 | _5498;
    assign _5501 = _5499 ? _2458 : _5239;
    assign _5503 = _4581 ? _2460 : _5501;
    assign _5505 = f_spec_we ? _2458 : _5503;
    assign _259 = _5505;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5239 <= _2458;
        else
            _5239 <= _259;
    end
    assign _5506 = _5239 | _476;
    assign _260 = _5506;
    assign _2515 = _260 | _2514;
    assign _2516 = _262 & _2515;
    assign _4578 = ~ _2516;
    assign _262 = host_pkt_req;
    assign _4579 = _262 & _4578;
    assign _4581 = _4579 & _4580;
    assign _5507 = _4581 ? _254 : _5255;
    assign _263 = _5507;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5255 <= _2795;
        else
            _5255 <= _263;
    end
    assign _5261 = f_pkt_g1 ? _5260 : _5255;
    assign _5267 = f_pkt_g0 ? _5266 : _5261;
    assign _5269 = f_rmw_go ? _5268 : _5267;
    assign _5508 = _5269[3:0];
    assign _264 = _5508;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _482 <= _2718;
        else
            _482 <= _264;
    end
    always @* begin
        case (_482)
        0:
            _499 = _483;
        1:
            _499 = _484;
        2:
            _499 = _485;
        3:
            _499 = _486;
        4:
            _499 = _487;
        5:
            _499 = _488;
        6:
            _499 = _489;
        7:
            _499 = _490;
        8:
            _499 = _491;
        9:
            _499 = _492;
        10:
            _499 = _493;
        11:
            _499 = _494;
        12:
            _499 = _495;
        13:
            _499 = _496;
        14:
            _499 = _497;
        default:
            _499 = _498;
        endcase
    end
    assign _5232 = _340 & _354;
    assign _5233 = _5232 & f_pkt_wv1;
    assign _2608 = f_pkt_addr1 < _2512;
    assign _2609 = ~ _2608;
    assign _2603 = { gnd,
                     _469 };
    assign _266 = host_pkt1_start;
    assign _2602 = { gnd,
                     _266 };
    assign f_pkt_addr1 = _2602 + _2603;
    assign _2605 = f_pkt_addr1[12:12];
    assign _2606 = ~ _2605;
    assign _268 = host_pkt1_len;
    assign _5521 = 12'b000000000001;
    assign _5522 = _469 + _5521;
    assign _5519 = _469 + _5521;
    assign _5517 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5520 = _5517 ? _5519 : _469;
    assign _2597 = _2595 == _2779;
    assign f_pkt_wr1 = f_rmw_go & _2597;
    assign _5510 = f_pkt_wr1 ? _2458 : f_pkt_wv1;
    assign _5512 = f_pkt_acc1 ? _2460 : _5510;
    assign _5514 = f_spec_we ? _2458 : _5512;
    assign _269 = _5514;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pkt_wv1 <= _2458;
        else
            f_pkt_wv1 <= _269;
    end
    assign _2573 = ~ f_pkt_wv1;
    assign _2599 = _2573 | f_pkt_wr1;
    assign _2568 = _340 & _354;
    assign f_pkt_push1 = _1225 & _2568;
    assign _2600 = f_pkt_push1 & _2599;
    assign f_pkt_acc1 = _2600 & _2610;
    assign _5523 = f_pkt_acc1 ? _5522 : _5520;
    assign _5525 = _5516 ? _2795 : _5523;
    assign _270 = _5525;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _469 <= _2795;
        else
            _469 <= _270;
    end
    assign _2601 = _469 < _268;
    assign _2607 = _2601 & _2606;
    assign _2610 = _2607 & _2609;
    assign _5229 = ~ _5228;
    assign _5224 = ~ _5223;
    assign _2470 = _790 | _768;
    assign _5533 = _5516 ? _2460 : _5218;
    assign _5535 = _5531 ? _2458 : _5533;
    assign _271 = _5535;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5218 <= _2458;
        else
            _5218 <= _271;
    end
    assign _5214 = ~ _354;
    assign _5215 = _340 & _5214;
    assign _5219 = _5215 & _5218;
    assign _5220 = _5219 & _2470;
    assign _5225 = _5220 & _5224;
    assign _5230 = _5225 & _5229;
    assign f_pkt_tx_req1 = _5230 & _2610;
    assign _5251 = f_pkt_tx_req1 | _5233;
    assign _5559 = f_pkt_wr0 ? _2458 : f_pkt_wv0;
    assign _457 = 7'b1000000;
    assign _5539 = _457 < _273;
    assign _273 = host_spec_locs;
    assign _5537 = _273 == _2775;
    assign _5540 = _5537 | _5539;
    assign _5542 = _5540 ? _457 : _273;
    assign _5543 = f_spec_we ? _5542 : _460;
    assign _274 = _5543;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _460 <= _457;
        else
            _460 <= _274;
    end
    assign _2512 = { _460,
                     _1292 };
    assign _2632 = f_pkt_addr0 < _2512;
    assign _2633 = ~ _2632;
    assign _2627 = { gnd,
                     _472 };
    assign _276 = host_pkt0_start;
    assign _2626 = { gnd,
                     _276 };
    assign f_pkt_addr0 = _2626 + _2627;
    assign _2629 = f_pkt_addr0[12:12];
    assign _2630 = ~ _2629;
    assign _278 = host_pkt0_len;
    assign _5549 = _472 + _5521;
    assign _5546 = _472 + _5521;
    assign _5544 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5547 = _5544 ? _5546 : _472;
    assign _5550 = f_pkt_acc0 ? _5549 : _5547;
    assign _5552 = _4180 ? _2795 : _5550;
    assign _279 = _5552;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _472 <= _2795;
        else
            _472 <= _279;
    end
    assign _2625 = _472 < _278;
    assign _2631 = _2625 & _2630;
    assign _2634 = _2631 & _2633;
    assign _5555 = f_pkt_g1 ? _2779 : _2780;
    assign _5557 = f_pkt_g0 ? _3602 : _5555;
    assign _280 = _5557;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2595 <= _3602;
        else
            _2595 <= _280;
    end
    assign _2621 = _2595 == _3602;
    assign _2591 = ~ _2590;
    assign f_rmw_go = _2576 & _2591;
    assign f_pkt_wr0 = f_rmw_go & _2621;
    assign _2619 = ~ f_pkt_wv0;
    assign _2623 = _2619 | f_pkt_wr0;
    assign _2614 = _413 & _411;
    assign f_pkt_push0 = _1109 & _2614;
    assign _2624 = f_pkt_push0 & _2623;
    assign f_pkt_acc0 = _2624 & _2634;
    assign _5561 = f_pkt_acc0 ? _2460 : _5559;
    assign _5563 = f_spec_we ? _2458 : _5561;
    assign _281 = _5563;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pkt_wv0 <= _2458;
        else
            f_pkt_wv0 <= _281;
    end
    assign _4202 = _413 & _411;
    assign _4203 = _4202 & f_pkt_wv0;
    assign _5248 = f_pkt_tx_req0 | _4203;
    assign _5249 = ~ _5248;
    assign _5250 = _4183 & _5249;
    assign f_pkt_g1 = _5250 & _5251;
    assign _5564 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5566 = _5516 ? _2458 : _5564;
    assign _5568 = _5531 ? _2458 : _5566;
    assign _282 = _5568;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5228 <= _2458;
        else
            _5228 <= _282;
    end
    assign _5572 = _5228 ? _499 : _5571;
    assign _283 = _5572;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5571 <= _478;
        else
            _5571 <= _283;
    end
    assign _284 = _5571;
    assign _4431 = _4243 == _3594;
    assign _4432 = _4240 & _4431;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4433 <= _1416;
        else
            if (_4432)
                _4433 <= _4233;
    end
    assign _4425 = _4243 == _3588;
    assign _4426 = _4240 & _4425;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4427 <= _1416;
        else
            if (_4426)
                _4427 <= _4233;
    end
    assign _4419 = _4243 == _3582;
    assign _4420 = _4240 & _4419;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4421 <= _1416;
        else
            if (_4420)
                _4421 <= _4233;
    end
    assign _4413 = _4243 == _3576;
    assign _4414 = _4240 & _4413;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4415 <= _1416;
        else
            if (_4414)
                _4415 <= _4233;
    end
    assign _4407 = _4243 == _3570;
    assign _4408 = _4240 & _4407;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4409 <= _1416;
        else
            if (_4408)
                _4409 <= _4233;
    end
    assign _4401 = _4243 == _3564;
    assign _4402 = _4240 & _4401;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4403 <= _1416;
        else
            if (_4402)
                _4403 <= _4233;
    end
    assign _4395 = _4243 == _3558;
    assign _4396 = _4240 & _4395;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4397 <= _1416;
        else
            if (_4396)
                _4397 <= _4233;
    end
    assign _4389 = _4243 == _3552;
    assign _4390 = _4240 & _4389;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4391 <= _1416;
        else
            if (_4390)
                _4391 <= _4233;
    end
    assign _4383 = _4243 == _3546;
    assign _4384 = _4240 & _4383;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4385 <= _1416;
        else
            if (_4384)
                _4385 <= _4233;
    end
    assign _4377 = _4243 == _3540;
    assign _4378 = _4240 & _4377;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4379 <= _1416;
        else
            if (_4378)
                _4379 <= _4233;
    end
    assign _4371 = _4243 == _3534;
    assign _4372 = _4240 & _4371;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4373 <= _1416;
        else
            if (_4372)
                _4373 <= _4233;
    end
    assign _4365 = _4243 == _3528;
    assign _4366 = _4240 & _4365;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4367 <= _1416;
        else
            if (_4366)
                _4367 <= _4233;
    end
    assign _4359 = _4243 == _3522;
    assign _4360 = _4240 & _4359;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4361 <= _1416;
        else
            if (_4360)
                _4361 <= _4233;
    end
    assign _4353 = _4243 == _3516;
    assign _4354 = _4240 & _4353;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4355 <= _1416;
        else
            if (_4354)
                _4355 <= _4233;
    end
    assign _4347 = _4243 == _3510;
    assign _4348 = _4240 & _4347;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4349 <= _1416;
        else
            if (_4348)
                _4349 <= _4233;
    end
    assign _4341 = _4243 == _3504;
    assign _4342 = _4240 & _4341;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4343 <= _1416;
        else
            if (_4342)
                _4343 <= _4233;
    end
    assign _4335 = _4243 == _3498;
    assign _4336 = _4240 & _4335;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4337 <= _1416;
        else
            if (_4336)
                _4337 <= _4233;
    end
    assign _4329 = _4243 == _3492;
    assign _4330 = _4240 & _4329;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4331 <= _1416;
        else
            if (_4330)
                _4331 <= _4233;
    end
    assign _4323 = _4243 == _3486;
    assign _4324 = _4240 & _4323;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4325 <= _1416;
        else
            if (_4324)
                _4325 <= _4233;
    end
    assign _4317 = _4243 == _3480;
    assign _4318 = _4240 & _4317;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4319 <= _1416;
        else
            if (_4318)
                _4319 <= _4233;
    end
    assign _4311 = _4243 == _3474;
    assign _4312 = _4240 & _4311;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4313 <= _1416;
        else
            if (_4312)
                _4313 <= _4233;
    end
    assign _4305 = _4243 == _3468;
    assign _4306 = _4240 & _4305;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4307 <= _1416;
        else
            if (_4306)
                _4307 <= _4233;
    end
    assign _4299 = _4243 == _3462;
    assign _4300 = _4240 & _4299;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4301 <= _1416;
        else
            if (_4300)
                _4301 <= _4233;
    end
    assign _4293 = _4243 == _3456;
    assign _4294 = _4240 & _4293;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4295 <= _1416;
        else
            if (_4294)
                _4295 <= _4233;
    end
    assign _4287 = _4243 == _3450;
    assign _4288 = _4240 & _4287;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4289 <= _1416;
        else
            if (_4288)
                _4289 <= _4233;
    end
    assign _4281 = _4243 == _3444;
    assign _4282 = _4240 & _4281;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4283 <= _1416;
        else
            if (_4282)
                _4283 <= _4233;
    end
    assign _4275 = _4243 == _3438;
    assign _4276 = _4240 & _4275;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4277 <= _1416;
        else
            if (_4276)
                _4277 <= _4233;
    end
    assign _4269 = _4243 == _3432;
    assign _4270 = _4240 & _4269;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4271 <= _1416;
        else
            if (_4270)
                _4271 <= _4233;
    end
    assign _4263 = _4243 == _3426;
    assign _4264 = _4240 & _4263;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4265 <= _1416;
        else
            if (_4264)
                _4265 <= _4233;
    end
    assign _4257 = _4243 == _3420;
    assign _4258 = _4240 & _4257;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4259 <= _1416;
        else
            if (_4258)
                _4259 <= _4233;
    end
    assign _4251 = _4243 == _2708;
    assign _4252 = _4240 & _4251;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4253 <= _1416;
        else
            if (_4252)
                _4253 <= _4233;
    end
    assign _5574 = _4243 + _2708;
    assign _5575 = _4240 ? _5574 : _4243;
    assign _285 = _5575;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4243 <= _2706;
        else
            _4243 <= _285;
    end
    assign _4245 = _4243 == _2706;
    assign _4246 = _4240 & _4245;
    assign _5582 = _1146 & _1228;
    assign _5583 = _5582 ? g_byte : _5580;
    assign _5581 = _5577 ? g_byte : _5580;
    assign _5584 = _1232 ? _5583 : _5581;
    assign _286 = _5584;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5580 <= _478;
        else
            _5580 <= _286;
    end
    assign _5685 = _1146 ? _5580 : g_byte;
    assign _5592 = _5591 ? f_eng_d : _5589;
    assign _5590 = _5586 ? f_eng_d : _5589;
    assign _5593 = _2350 ? _5592 : _5590;
    assign _5594 = _296 ? _5589 : _5593;
    assign _287 = _5594;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5589 <= _478;
        else
            _5589 <= _287;
    end
    assign _4685 = f_rx_sr[0:0];
    assign _4687 = { _4685,
                     _2775 };
    assign _4683 = f_rx_sr[7:7];
    assign _4684 = { _2775,
                     _4683 };
    assign _4688 = f_rx_msb ? _4687 : _4684;
    assign _4678 = f_rx_sr[1:0];
    assign _4680 = { _4678,
                     _1292 };
    assign _4676 = f_rx_sr[7:6];
    assign _4677 = { _1292,
                     _4676 };
    assign _4681 = f_rx_msb ? _4680 : _4677;
    assign _4671 = f_rx_sr[2:0];
    assign _4673 = { _4671,
                     _2706 };
    assign _4669 = f_rx_sr[7:5];
    assign _4670 = { _2706,
                     _4669 };
    assign _4674 = f_rx_msb ? _4673 : _4670;
    assign _4664 = f_rx_sr[3:0];
    assign _4666 = { _4664,
                     _2718 };
    assign _4662 = f_rx_sr[7:4];
    assign _4663 = { _2718,
                     _4662 };
    assign _4667 = f_rx_msb ? _4666 : _4663;
    assign _4657 = f_rx_sr[4:0];
    assign _4659 = { _4657,
                     _711 };
    assign _4655 = f_rx_sr[7:3];
    assign _4656 = { _711,
                     _4655 };
    assign _4660 = f_rx_msb ? _4659 : _4656;
    assign _4650 = f_rx_sr[5:0];
    assign _4652 = { _4650,
                     _3602 };
    assign _4648 = f_rx_sr[7:2];
    assign _4649 = { _3602,
                     _4648 };
    assign _4653 = f_rx_msb ? _4652 : _4649;
    assign _4643 = f_rx_sr[6:0];
    assign _4645 = { _4643,
                     _2458 };
    assign _4641 = f_rx_sr[7:1];
    assign _4642 = { _2458,
                     _4641 };
    assign _4646 = f_rx_msb ? _4645 : _4642;
    assign _5598 = f_a_rx_op == _2780;
    assign _5600 = _5598 ? _2460 : f_rx_msb;
    assign _5596 = f_a_rx_op == _2779;
    assign _5602 = _5596 ? _2458 : _5600;
    assign _5603 = f_act_en ? _5602 : f_rx_msb;
    assign _288 = _5603;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_rx_msb <= _2458;
        else
            f_rx_msb <= _288;
    end
    assign _4639 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4634 = f_rx_n[2:0];
    assign _4635 = _711 - _4634;
    always @* begin
        case (_4635)
        0:
            _4689 = _4639;
        1:
            _4689 = _4646;
        2:
            _4689 = _4653;
        3:
            _4689 = _4660;
        4:
            _4689 = _4667;
        5:
            _4689 = _4674;
        6:
            _4689 = _4681;
        default:
            _4689 = _4688;
        endcase
    end
    assign _5647 = _5629[3:0];
    assign _5646 = f_rx_sr[3:0];
    assign _5648 = { _5646,
                     _5647 };
    assign _5644 = _5629[1:0];
    assign _5643 = f_rx_sr[5:0];
    assign _5645 = { _5643,
                     _5644 };
    assign _5641 = _5629[0:0];
    assign _5640 = f_rx_sr[6:0];
    assign _5642 = { _5640,
                     _5641 };
    always @* begin
        case (_5608)
        0:
            _5649 = _5642;
        1:
            _5649 = _5645;
        2:
            _5649 = _5648;
        default:
            _5649 = _5629;
        endcase
    end
    assign _5637 = f_rx_sr[7:4];
    assign _5636 = _5629[3:0];
    assign _5638 = { _5636,
                     _5637 };
    assign _5634 = f_rx_sr[7:2];
    assign _5633 = _5629[1:0];
    assign _5635 = { _5633,
                     _5634 };
    assign _5631 = f_rx_sr[7:1];
    always @* begin
        case (_5608)
        0:
            _5628 = _1139;
        1:
            _5628 = _3667;
        2:
            _5628 = _3668;
        default:
            _5628 = _1135;
        endcase
    end
    assign _5621 = _5619[7:4];
    assign _5622 = { _2718,
                     _5621 };
    assign _5617 = _5615[7:2];
    assign _5618 = { _3602,
                     _5617 };
    assign _5613 = _1328[7:1];
    assign _5614 = { _2458,
                     _5613 };
    assign _5611 = f_w_rx_pin[0:0];
    assign _5615 = _5611 ? _5614 : _1328;
    assign _5610 = f_w_rx_pin[1:1];
    assign _5619 = _5610 ? _5618 : _5615;
    assign _5609 = f_w_rx_pin[2:2];
    assign _5623 = _5609 ? _5622 : _5619;
    assign _5629 = _5623 & _5628;
    assign _5630 = _5629[0:0];
    assign _5632 = { _5630,
                     _5631 };
    always @* begin
        case (_5608)
        0:
            _5639 = _5632;
        1:
            _5639 = _5635;
        2:
            _5639 = _5638;
        default:
            _5639 = _5629;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5650 = f_rx_sr;
        1:
            _5650 = _5639;
        2:
            _5650 = _5649;
        default:
            _5650 = f_rx_sr;
        endcase
    end
    assign _5651 = f_act_en ? _5650 : f_rx_sr;
    assign _289 = _5651;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_rx_sr <= _478;
        else
            f_rx_sr <= _289;
    end
    assign _4690 = f_partial ? _4689 : f_rx_sr;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_eng_d <= _478;
        else
            f_eng_d <= _4690;
    end
    assign _5591 = f_eng_wait & f_eng_push;
    assign _5680 = _5591 ? f_eng_wait : _2458;
    assign _5585 = ~ f_eng_wait;
    assign _5586 = _5585 & f_eng_push;
    assign _5678 = _5586 ? _2460 : f_eng_wait;
    assign _5667 = _5665[3:0];
    assign _5607 = _291[4:3];
    assign _291 = host_rx_group;
    assign _5604 = _291[2:0];
    assign _5605 = f_w_rx_pin == _5604;
    assign _5608 = _5605 ? _5607 : _3602;
    always @* begin
        case (_5608)
        0:
            _5664 = _2708;
        1:
            _5664 = _3420;
        2:
            _5664 = _3432;
        default:
            _5664 = _3456;
        endcase
    end
    assign _5659 = { gnd,
                     f_rx_n };
    assign _5665 = _5659 + _5664;
    assign _5666 = _3456 < _5665;
    assign _5669 = _5666 ? _2367 : _5667;
    assign _5655 = f_a_rx_op == _2695;
    assign _5657 = _5655 ? _2718 : f_rx_n;
    assign _5653 = f_a_rx_op == _2780;
    assign _5670 = _5653 ? _5669 : _5657;
    assign _5652 = f_a_rx_op == _2779;
    assign _5671 = _5652 ? _5669 : _5670;
    assign _5672 = f_act_en ? _5671 : f_rx_n;
    assign _292 = _5672;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_rx_n <= _2718;
        else
            f_rx_n <= _292;
    end
    assign _2337 = f_rx_n == _2718;
    assign _2338 = ~ _2337;
    assign _2328 = _1787[102:100];
    assign _2327 = _1781[102:100];
    assign _2326 = _1775[102:100];
    assign _2325 = _1324[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2325;
        1:
            f_w_rx_pin = _2326;
        2:
            f_w_rx_pin = _2327;
        default:
            f_w_rx_pin = _2328;
        endcase
    end
    assign _2330 = f_w_rx_pin[0:0];
    assign _2324 = ~ f_entry_now;
    assign f_partial = _2324 & _2330;
    assign _2332 = ~ f_partial;
    assign _2339 = _2332 | _2338;
    assign _2317 = _1787[97:96];
    assign _2316 = _1781[97:96];
    assign _2315 = _1775[97:96];
    assign _2314 = _1324[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2314;
        1:
            f_w_rx_op = _2315;
        2:
            f_w_rx_op = _2316;
        default:
            f_w_rx_op = _2317;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3602 : f_w_rx_op;
    assign _2322 = f_a_rx_op == _2695;
    assign _2323 = f_act_en & _2322;
    assign _2340 = _2323 & _2339;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_eng_push <= _2458;
        else
            f_eng_push <= _2340;
    end
    assign _2349 = f_eng_wait | f_eng_push;
    assign _2346 = _1146 | _1228;
    assign _2347 = ~ _2346;
    assign _2345 = ~ _1112;
    assign _2348 = _2345 & _2347;
    assign _2350 = _2348 & _2349;
    assign _5681 = _2350 ? _5680 : _5678;
    assign _294 = host_rx_commit;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5675 <= _2458;
        else
            _5675 <= f_viol_now;
    end
    assign _295 = _5675;
    assign _5676 = _295 & _294;
    assign _296 = _5676;
    assign _5683 = _296 ? _2458 : _5681;
    assign _297 = _5683;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_eng_wait <= _2458;
        else
            f_eng_wait <= _297;
    end
    assign _5684 = f_eng_wait ? _5589 : f_eng_d;
    assign _5686 = _1232 ? _5685 : _5684;
    assign _5687 = _1112 ? g_byte_0 : _5686;
    assign _298 = _5687;
    assign _299 = _298;
    assign _4232 = { gnd,
                     _299 };
    assign _301 = host_tx_data;
    assign _303 = host_tx_mark;
    assign _4231 = { _303,
                     _301 };
    assign _4233 = _359 ? _4232 : _4231;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4247 <= _1416;
        else
            if (_4246)
                _4247 <= _4233;
    end
    assign _5693 = _4230 + _2708;
    assign _5690 = ~ f_tx_empty;
    assign _2451 = ~ _354;
    assign _2452 = _340 & _2451;
    assign _2453 = ~ _2452;
    assign _2454 = _2450 & _2453;
    assign _2435 = ~ _411;
    assign _2436 = _413 & _2435;
    assign _2437 = ~ _2436;
    assign _2438 = _2434 & _2437;
    assign _2455 = _2438 | _2454;
    assign _2420 = f_a_tx_op == _2780;
    assign _2414 = _2413[28:27];
    assign _2412 = _1413[28:27];
    assign _2415 = _1295 ? _2414 : _2412;
    assign _2410 = _1787[95:94];
    assign _2409 = _1781[95:94];
    assign _2408 = _1775[95:94];
    assign _2407 = _1324[95:94];
    always @* begin
        case (f_winner)
        0:
            _2411 = _2407;
        1:
            _2411 = _2408;
        2:
            _2411 = _2409;
        default:
            _2411 = _2410;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2415 : _2411;
    assign _2418 = f_a_tx_op == _2779;
    assign _2421 = _2418 | _2420;
    assign _5688 = f_act_en & _2421;
    assign _5689 = _5688 | _2455;
    assign _304 = _5689;
    assign _5691 = _304 & _5690;
    assign _5694 = _5691 ? _5693 : _4230;
    assign _305 = _5694;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4230 <= _2706;
        else
            _4230 <= _305;
    end
    always @* begin
        case (_4230)
        0:
            _4434 = _4247;
        1:
            _4434 = _4253;
        2:
            _4434 = _4259;
        3:
            _4434 = _4265;
        4:
            _4434 = _4271;
        5:
            _4434 = _4277;
        6:
            _4434 = _4283;
        7:
            _4434 = _4289;
        8:
            _4434 = _4295;
        9:
            _4434 = _4301;
        10:
            _4434 = _4307;
        11:
            _4434 = _4313;
        12:
            _4434 = _4319;
        13:
            _4434 = _4325;
        14:
            _4434 = _4331;
        15:
            _4434 = _4337;
        16:
            _4434 = _4343;
        17:
            _4434 = _4349;
        18:
            _4434 = _4355;
        19:
            _4434 = _4361;
        20:
            _4434 = _4367;
        21:
            _4434 = _4373;
        22:
            _4434 = _4379;
        23:
            _4434 = _4385;
        24:
            _4434 = _4391;
        25:
            _4434 = _4397;
        26:
            _4434 = _4403;
        27:
            _4434 = _4409;
        28:
            _4434 = _4415;
        29:
            _4434 = _4421;
        30:
            _4434 = _4427;
        default:
            _4434 = _4433;
        endcase
    end
    assign _4435 = _4434[7:0];
    assign _4226 = ~ _354;
    assign _4227 = _340 & _4226;
    assign _4436 = _4227 ? _284 : _4435;
    assign _306 = _5223;
    assign _2447 = ~ _306;
    assign _2445 = ~ _354;
    assign _2446 = _340 & _2445;
    assign _2448 = _2446 ? _2447 : f_tx_empty;
    assign _4438 = _2448 ? _1135 : _4436;
    assign _5701 = g_byte[7:1];
    assign _5702 = { _993,
                     _5701 };
    assign _5699 = g_byte[6:0];
    assign _5700 = { _5699,
                     _993 };
    assign _5703 = _309 ? _5702 : _5700;
    assign _5704 = _1171 ? _5703 : _5698;
    assign _5705 = _1162 ? _5704 : _5698;
    assign _5706 = _1147 ? _5705 : _5698;
    assign _5707 = _1002 ? _5698 : _5706;
    assign _5695 = g_data_left ? _4439 : g_byte;
    assign _5696 = _975 ? g_byte : _5695;
    assign _5697 = _1207 ? _5696 : g_byte;
    assign _5698 = _1199 ? _5697 : g_byte;
    assign _5708 = _945 ? _5707 : _5698;
    assign _307 = _5708;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_byte <= _478;
        else
            g_byte <= _307;
    end
    assign _4439 = _2443 ? _4438 : g_byte;
    assign _4440 = _4439[0:0];
    assign _4448 = { _4440,
                     _4441,
                     _4442,
                     _4443,
                     _4444,
                     _4445,
                     _4446,
                     _4447 };
    assign _309 = host_lane1_lsb_first;
    assign _4449 = _309 ? _4439 : _4448;
    assign _4450 = _4449[0:0];
    assign _5716 = g_bitpos + _752;
    assign _5717 = _1171 ? _5716 : _5714;
    assign _5718 = _1162 ? _5717 : _5714;
    assign _5719 = _1147 ? _5718 : _5714;
    assign _5720 = _1002 ? _5714 : _5719;
    assign _5710 = g_bitpos + _752;
    assign _5711 = g_data_left ? _5710 : g_bitpos;
    assign _5712 = _975 ? g_bitpos : _5711;
    assign _5713 = _1207 ? _5712 : g_bitpos;
    assign _5714 = _1199 ? _5713 : g_bitpos;
    assign _5721 = _945 ? _5720 : _5714;
    assign _5723 = _763 ? _711 : _5721;
    assign _310 = _5723;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_bitpos <= _711;
        else
            g_bitpos <= _310;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4458 = _4450;
        1:
            _4458 = _4451;
        2:
            _4458 = _4452;
        3:
            _4458 = _4453;
        4:
            _4458 = _4454;
        5:
            _4458 = _4455;
        6:
            _4458 = _4456;
        default:
            _4458 = _4457;
        endcase
    end
    assign _312 = host_lane1_crc_inv;
    assign _314 = host_lane1_init;
    assign _5776 = g_crc[30:0];
    assign _5778 = { _5776,
                     _2458 };
    assign _5769 = g_crc[31:31];
    assign _5770 = _993 ^ _5769;
    assign _5772 = _5770 ? _323 : _2823;
    assign _5766 = g_crc[30:0];
    assign _5768 = { _5766,
                     _2458 };
    assign _5773 = _5768 ^ _5772;
    assign _316 = host_lane1_len_pos;
    assign _5762 = g_cnt[5:0];
    assign _5763 = _5762 < _316;
    assign _5764 = ~ _5763;
    assign _5757 = g_cnt[15:6];
    assign _5759 = _5757 == _2747;
    assign _5760 = ~ _5759;
    assign _318 = host_lane1_crc_resid;
    assign _5756 = ~ _318;
    assign _5761 = _5756 | _5760;
    assign _5765 = _5761 | _5764;
    assign _5774 = _5765 ? _5773 : _5755;
    assign _5775 = _1162 ? _5774 : _5755;
    assign _320 = host_lane1_crc_width;
    assign _5733 = g_left - _6206;
    assign _5734 = _4934 ? _5733 : _5731;
    assign _5735 = _1147 ? _5734 : _5731;
    assign _5736 = _1002 ? _5731 : _5735;
    assign _5727 = g_left - _6206;
    assign _5728 = g_data_left ? g_left : _5727;
    assign _5729 = _975 ? g_left : _5728;
    assign _5730 = _1207 ? _5729 : g_left;
    assign _5731 = _1199 ? _5730 : g_left;
    assign _5737 = _945 ? _5736 : _5731;
    assign _5738 = _5725 ? _320 : _5737;
    assign _5740 = _763 ? _1292 : _5738;
    assign _321 = _5740;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_left <= _1292;
        else
            g_left <= _321;
    end
    assign _1205 = g_left == _1292;
    assign _1206 = ~ _1205;
    assign _4932 = ~ g_data_left;
    assign _4931 = _945 & _1147;
    assign _4933 = _4931 & _4932;
    assign _4934 = _4933 & _1206;
    assign _5779 = _4934 ? _5778 : _5775;
    assign _1147 = ~ _975;
    assign _5780 = _1147 ? _5779 : _5755;
    assign _5781 = _1002 ? _5755 : _5780;
    assign _323 = host_lane1_poly;
    assign _5747 = g_crc[31:31];
    assign _5748 = _4460 ^ _5747;
    assign _5750 = _5748 ? _323 : _2823;
    assign _5744 = g_crc[30:0];
    assign _5746 = { _5744,
                     _2458 };
    assign _5751 = _5746 ^ _5750;
    assign _5741 = g_crc[30:0];
    assign _5743 = { _5741,
                     _2458 };
    assign _5752 = g_data_left ? _5751 : _5743;
    assign _5753 = _975 ? g_crc : _5752;
    assign _5754 = _1207 ? _5753 : g_crc;
    assign _5755 = _1199 ? _5754 : g_crc;
    assign _5782 = _945 ? _5781 : _5755;
    assign _5783 = _763 ? _314 : _5782;
    assign _5785 = _761 ? _2823 : _5783;
    assign _324 = _5785;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_crc <= _2823;
        else
            g_crc <= _324;
    end
    assign _4221 = g_crc[31:31];
    assign _4222 = _4221 ^ _312;
    assign _4459 = g_data_left ? _4458 : _4222;
    assign _4460 = _975 ? _999 : _4459;
    assign _5786 = _1207 ? _4460 : g_last;
    assign _5787 = _1199 ? _5786 : g_last;
    assign _5789 = _945 ? _5788 : _5787;
    assign _5791 = _763 ? _2460 : _5789;
    assign _325 = _5791;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_last <= vdd;
        else
            g_last <= _325;
    end
    assign _998 = ~ g_last;
    assign _995 = _332 == _2779;
    assign _999 = _995 ? _998 : gnd;
    assign _5793 = _348 == _2779;
    assign _5794 = _5793 ? _781 : g_prev;
    assign _5795 = _945 ? _5794 : g_prev;
    assign _5797 = _763 ? _2460 : _5795;
    assign _326 = _5797;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_prev <= vdd;
        else
            g_prev <= _326;
    end
    assign _992 = _781 == g_prev;
    assign _5798 = _874 ? _781 : _988;
    assign _5799 = _945 ? _988 : _5798;
    assign _327 = _5799;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _988 <= _2458;
        else
            _988 <= _327;
    end
    assign _984 = ~ _874;
    assign _5801 = _874 ? _2460 : _982;
    assign _5803 = _945 ? _2458 : _5801;
    assign _5805 = _763 ? _2458 : _5803;
    assign _328 = _5805;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _982 <= _2458;
        else
            _982 <= _328;
    end
    assign _978 = ~ _350;
    assign _979 = _792 & _978;
    assign _983 = _979 & _982;
    assign _985 = _983 & _984;
    assign _989 = _985 ? _988 : _781;
    assign _977 = _348 == _2779;
    assign _993 = _977 ? _992 : _989;
    assign _1000 = _993 == _999;
    assign _1001 = ~ _1000;
    assign _1002 = _975 & _1001;
    assign _5816 = _1002 ? _5811 : _5815;
    assign _5807 = g_cnt + _6359;
    assign _5808 = g_data_left ? _5807 : g_cnt;
    assign _5809 = _975 ? g_cnt : _5808;
    assign _5810 = _1207 ? _5809 : g_cnt;
    assign _5811 = _1199 ? _5810 : g_cnt;
    assign _5817 = _945 ? _5816 : _5811;
    assign _5819 = _763 ? _2288 : _5817;
    assign _329 = _5819;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_cnt <= _2288;
        else
            g_cnt <= _329;
    end
    assign g_data_left = g_cnt < _1160;
    assign _1200 = _975 | g_data_left;
    assign _1207 = _1200 | _1206;
    assign _5836 = _1207 ? _5835 : g_run;
    assign _5837 = _1199 ? _5836 : g_run;
    assign _5855 = _945 ? _5854 : _5837;
    assign _5857 = _763 ? _711 : _5855;
    assign _330 = _5857;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_run <= _711;
        else
            g_run <= _330;
    end
    assign _974 = g_run == _178;
    assign _332 = host_lane1_stuff;
    assign _969 = _332 == _3602;
    assign _970 = ~ _969;
    assign _975 = _970 & _974;
    assign _2439 = ~ _975;
    assign _2440 = _2439 & g_data_left;
    assign _2443 = _2440 & _2442;
    assign _941 = ~ _935;
    assign _942 = _938 & _941;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _938 <= _2458;
        else
            _938 <= _935;
    end
    assign _939 = ~ _938;
    assign _931 = _514[7:7];
    assign _930 = _514[6:6];
    assign _929 = _514[5:5];
    assign _928 = _514[4:4];
    assign _927 = _514[3:3];
    assign _926 = _514[2:2];
    assign _925 = _514[1:1];
    assign _924 = _514[0:0];
    assign _334 = host_lane1_clk_pin;
    always @* begin
        case (_334)
        0:
            _932 = _924;
        1:
            _932 = _925;
        2:
            _932 = _926;
        3:
            _932 = _927;
        4:
            _932 = _928;
        5:
            _932 = _929;
        6:
            _932 = _930;
        default:
            _932 = _931;
        endcase
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _935 <= _2458;
        else
            _935 <= _932;
    end
    assign _940 = _935 & _939;
    assign _336 = host_lane1_clk_edge;
    assign _943 = _336 ? _942 : _940;
    assign _1195 = g_ph == _2288;
    assign _899 = _874 & _898;
    assign _900 = _899 & g_hoff;
    assign _1192 = ~ _900;
    assign _1191 = ~ _894;
    assign _1193 = _1191 & _1192;
    assign _1196 = _1193 & _1195;
    assign _1197 = _795 ? vdd : _1196;
    assign _1198 = _350 ? _943 : _1197;
    assign _1189 = ~ _354;
    assign _1188 = _768 | _1187;
    assign _1190 = _1188 & _1189;
    assign _1199 = _1190 & _1198;
    assign _2444 = _1199 & _2443;
    assign _2450 = _2444 & _2449;
    assign _5858 = ~ _354;
    assign _5859 = _340 & _5858;
    assign _5860 = _5859 & _2450;
    assign _5864 = _5860 ? _2458 : _5862;
    assign _5516 = _408 == _2522;
    assign _5866 = _5516 ? _2458 : _5864;
    assign _5529 = _408 == _714;
    assign _5527 = _408 == _2521;
    assign _5530 = _5527 | _5529;
    assign _5531 = _5530 | _445;
    assign _5868 = _5531 ? _2458 : _5866;
    assign _337 = _5868;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5223 <= _2458;
        else
            _5223 <= _337;
    end
    assign _5870 = _5223 | _5869;
    assign _338 = _5870;
    assign _1184 = ~ _354;
    assign _340 = host_pkt1_en;
    assign _1185 = _340 & _1184;
    assign _1186 = _790 & _1185;
    assign _1187 = _1186 & _338;
    assign _4488 = _790 & _788;
    assign _4487 = _768 | _798;
    assign _4489 = _4487 | _4488;
    assign _4490 = _4489 | _1187;
    assign _4492 = _4490 & _4491;
    assign _5881 = _4492 ? _5880 : g_ph;
    assign _5883 = _763 ? _2288 : _5881;
    assign _341 = _5883;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_ph <= _2288;
        else
            g_ph <= _341;
    end
    assign _895 = g_ph < _880;
    assign _825 = _565[7:7];
    assign _824 = _565[6:6];
    assign _823 = _565[5:5];
    assign _822 = _565[4:4];
    assign _821 = _565[3:3];
    assign _820 = _565[2:2];
    assign _819 = _565[1:1];
    assign _818 = _565[0:0];
    always @* begin
        case (_346)
        0:
            _826 = _818;
        1:
            _826 = _819;
        2:
            _826 = _820;
        3:
            _826 = _821;
        4:
            _826 = _822;
        5:
            _826 = _823;
        6:
            _826 = _824;
        default:
            _826 = _825;
        endcase
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _829 <= _2458;
        else
            _829 <= _826;
    end
    assign _830 = _829 == _781;
    assign _849 = ~ g_hoff;
    assign _850 = _849 & _830;
    assign _898 = _850 ? _897 : _895;
    assign _889 = _854[17:0];
    assign _887 = _854[18:18];
    assign _888 = ~ _887;
    assign _890 = { _888,
                    _889 };
    assign _885 = _882[17:0];
    assign _876 = _344[15:1];
    assign _877 = { _2458,
                    _876 };
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _880 <= _2288;
        else
            _880 <= _877;
    end
    assign _882 = { gnd,
                    _880,
                    _2779 };
    assign _883 = _882[18:18];
    assign _884 = ~ _883;
    assign _886 = { _884,
                    _885 };
    assign _891 = _886 < _890;
    assign _5884 = _891 | _898;
    assign _5885 = _874 & _5884;
    assign _5890 = _5885 ? _5889 : _5888;
    assign _5892 = _763 ? _2458 : _5890;
    assign _342 = _5892;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_hoff <= _2458;
        else
            g_hoff <= _342;
    end
    assign _832 = g_hoff & _831;
    assign _848 = _832 ? _847 : _846;
    assign _854 = { _848,
                    _853,
                    vdd };
    assign _855 = _854[18:18];
    assign _856 = ~ _855;
    assign _858 = { _856,
                    _857 };
    assign _813 = _810[17:0];
    assign _806 = { _711,
                    _344 };
    assign _344 = host_lane1_div_int;
    assign _802 = _344[15:1];
    assign _804 = { _3602,
                    _802,
                    _3602 };
    assign _807 = _804 - _806;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _810 <= _615;
        else
            _810 <= _807;
    end
    assign _811 = _810[18:18];
    assign _812 = ~ _811;
    assign _814 = { _812,
                    _813 };
    assign _859 = _814 < _858;
    assign _873 = _859 & _872;
    assign _798 = g_mode == _2695;
    assign _799 = _768 | _798;
    assign _796 = _788 & _792;
    assign _800 = _796 & _799;
    assign _874 = _800 & _873;
    assign _892 = _874 & _891;
    assign _894 = _892 & _893;
    assign _920 = _894 ? _919 : _918;
    assign _792 = _348 == _2780;
    assign _793 = ~ _792;
    assign _790 = g_mode == _2779;
    assign _794 = _790 | _793;
    assign _787 = ~ _350;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _784 <= _2458;
        else
            _784 <= _781;
    end
    assign _777 = _514[7:7];
    assign _776 = _514[6:6];
    assign _775 = _514[5:5];
    assign _774 = _514[4:4];
    assign _773 = _514[3:3];
    assign _772 = _514[2:2];
    assign _771 = _514[1:1];
    assign _770 = _514[0:0];
    assign _346 = host_lane1_data_pin;
    always @* begin
        case (_346)
        0:
            _778 = _770;
        1:
            _778 = _771;
        2:
            _778 = _772;
        3:
            _778 = _773;
        4:
            _778 = _774;
        5:
            _778 = _775;
        6:
            _778 = _776;
        default:
            _778 = _777;
        endcase
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _781 <= _2458;
        else
            _781 <= _778;
    end
    assign _785 = _781 ^ _784;
    assign _786 = _354 & _785;
    assign _788 = _786 & _787;
    assign _795 = _788 & _794;
    assign _923 = _795 ? _922 : _920;
    assign _944 = _350 ? _943 : _923;
    assign _348 = host_lane1_code;
    assign _952 = _348 == _2780;
    assign _953 = ~ _952;
    assign _350 = host_lane1_clk_pin_en;
    assign _949 = ~ _350;
    assign _352 = host_lane1_readback;
    assign _354 = host_lane1_dir;
    assign _946 = ~ _354;
    assign _947 = _768 & _946;
    assign _948 = _947 & _352;
    assign _950 = _948 & _949;
    assign _954 = _950 & _953;
    assign _955 = _954 & _944;
    assign _960 = _955 & _959;
    assign _5902 = _960 ? _3602 : _5900;
    assign _5954 = _945 ? _5953 : _5902;
    assign _1182 = _408 == _2521;
    assign _5956 = _1182 ? _3602 : _5954;
    assign _5725 = _408 == _2520;
    assign _5963 = _5725 ? _5962 : _5956;
    assign _763 = _408 == _2522;
    assign _5970 = _763 ? _5969 : _5963;
    assign _760 = _408 == _714;
    assign _761 = _760 | _445;
    assign _5972 = _761 ? _3602 : _5970;
    assign _355 = _5972;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_mode <= _3602;
        else
            g_mode <= _355;
    end
    assign _768 = g_mode == _2780;
    assign _769 = _768 & _354;
    assign _945 = _769 & _944;
    assign _1148 = _945 & _1147;
    assign _1162 = _1148 & g_data_left;
    assign _1171 = _1162 & _1170;
    assign g_rx_push = _1171 & _1176;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_push_r <= _2458;
        else
            g_push_r <= g_rx_push;
    end
    assign _1225 = g_push_r | _1224;
    assign _1228 = _1225 & _1227;
    assign _5576 = ~ _1146;
    assign _5577 = _5576 & _1228;
    assign _5974 = _5577 ? _2460 : _1146;
    assign _5977 = _1232 ? _5976 : _5974;
    assign _356 = _5977;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1146 <= _2458;
        else
            _1146 <= _356;
    end
    assign _1231 = _1146 | _1228;
    assign _1230 = ~ _1112;
    assign _1232 = _1230 & _1231;
    assign _1110 = _413 & _411;
    assign _1111 = ~ _1110;
    assign _1104 = ~ g_rx_push_0;
    assign _1098 = g_bitpos_0 + _752;
    assign _1093 = ~ _724;
    assign g_tx_bit_0 = _1083 & _1091;
    assign _1094 = g_tx_bit_0 & _1093;
    assign _1095 = _1094 & g_data_left_0;
    assign _1096 = _1055 | _1095;
    assign _1099 = _1096 ? _1098 : g_bitpos_0;
    assign _1101 = _1099 == _711;
    assign _1102 = ~ _1101;
    assign _1067 = _1066 & _411;
    assign _1103 = _1067 & _1102;
    assign _1105 = _1103 & _1104;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1108 <= _2458;
        else
            _1108 <= _1105;
    end
    assign _1060 = g_bitpos_0 == _2520;
    assign g_rx_push_0 = _1055 & _1060;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_push_r_0 <= _2458;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1109 = g_push_r_0 | _1108;
    assign _1112 = _1109 & _1111;
    assign _5152 = _1112 | _1232;
    assign _358 = host_rx_to_tx;
    assign _5153 = _358 & _5152;
    assign _359 = _5153;
    assign _4238 = _359 | _4237;
    assign _4240 = _4238 & _4239;
    assign _5978 = _4240 ^ _5691;
    assign _5984 = _5978 ? _5983 : _360;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _5987 <= _1292;
        else
            _5987 <= _5984;
    end
    assign _360 = _5987;
    assign f_tx_empty = _360 == _1292;
    assign _2429 = ~ _411;
    assign _2430 = _413 & _2429;
    assign _2432 = _2430 ? _2431 : f_tx_empty;
    assign _4982 = _2432 ? _1135 : _4980;
    assign _5994 = g_byte_0[7:1];
    assign _5995 = { _742,
                     _5994 };
    assign _5992 = g_byte_0[6:0];
    assign _5993 = { _5992,
                     _742 };
    assign _5996 = _363 ? _5995 : _5993;
    assign _5997 = _1055 ? _5996 : _5991;
    assign _5998 = _1046 ? _5997 : _5991;
    assign _5999 = _1031 ? _5998 : _5991;
    assign _6000 = _751 ? _5991 : _5999;
    assign _5988 = g_data_left_0 ? _4983 : g_byte_0;
    assign _5989 = _724 ? g_byte_0 : _5988;
    assign _5990 = _1091 ? _5989 : g_byte_0;
    assign _5991 = _1083 ? _5990 : g_byte_0;
    assign _6001 = _694 ? _6000 : _5991;
    assign _361 = _6001;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_byte_0 <= _478;
        else
            g_byte_0 <= _361;
    end
    assign _4983 = _2427 ? _4982 : g_byte_0;
    assign _4984 = _4983[0:0];
    assign _4992 = { _4984,
                     _4985,
                     _4986,
                     _4987,
                     _4988,
                     _4989,
                     _4990,
                     _4991 };
    assign _363 = host_lane0_lsb_first;
    assign _4993 = _363 ? _4983 : _4992;
    assign _4994 = _4993[0:0];
    assign _6009 = g_bitpos_0 + _752;
    assign _365 = host_lane0_skip;
    assign _1051 = g_cnt_0[5:0];
    assign _1052 = _1051 < _365;
    assign _1053 = ~ _1052;
    assign _1047 = g_cnt_0[15:6];
    assign _1049 = _1047 == _2747;
    assign _1050 = ~ _1049;
    assign _1054 = _1050 | _1053;
    assign _1055 = _1046 & _1054;
    assign _6010 = _1055 ? _6009 : _6007;
    assign _6011 = _1046 ? _6010 : _6007;
    assign _6012 = _1031 ? _6011 : _6007;
    assign _6013 = _751 ? _6007 : _6012;
    assign _6003 = g_bitpos_0 + _752;
    assign _6004 = g_data_left_0 ? _6003 : g_bitpos_0;
    assign _6005 = _724 ? g_bitpos_0 : _6004;
    assign _6006 = _1091 ? _6005 : g_bitpos_0;
    assign _6007 = _1083 ? _6006 : g_bitpos_0;
    assign _6014 = _694 ? _6013 : _6007;
    assign _6016 = _505 ? _711 : _6014;
    assign _366 = _6016;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_bitpos_0 <= _711;
        else
            g_bitpos_0 <= _366;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5002 = _4994;
        1:
            _5002 = _4995;
        2:
            _5002 = _4996;
        3:
            _5002 = _4997;
        4:
            _5002 = _4998;
        5:
            _5002 = _4999;
        6:
            _5002 = _5000;
        default:
            _5002 = _5001;
        endcase
    end
    assign _368 = host_lane0_crc_inv;
    assign _370 = host_lane0_init;
    assign _6069 = g_crc_0[30:0];
    assign _6071 = { _6069,
                     _2458 };
    assign _6062 = g_crc_0[31:31];
    assign _6063 = _742 ^ _6062;
    assign _6065 = _6063 ? _379 : _2823;
    assign _6059 = g_crc_0[30:0];
    assign _6061 = { _6059,
                     _2458 };
    assign _6066 = _6061 ^ _6065;
    assign _372 = host_lane0_len_pos;
    assign _6055 = g_cnt_0[5:0];
    assign _6056 = _6055 < _372;
    assign _6057 = ~ _6056;
    assign _6050 = g_cnt_0[15:6];
    assign _6052 = _6050 == _2747;
    assign _6053 = ~ _6052;
    assign _374 = host_lane0_crc_resid;
    assign _6049 = ~ _374;
    assign _6054 = _6049 | _6053;
    assign _6058 = _6054 | _6057;
    assign _6067 = _6058 ? _6066 : _6048;
    assign _1032 = _694 & _1031;
    assign _1046 = _1032 & g_data_left_0;
    assign _6068 = _1046 ? _6067 : _6048;
    assign _376 = host_lane0_crc_width;
    assign _6026 = g_left_0 - _6206;
    assign _6027 = _5068 ? _6026 : _6024;
    assign _6028 = _1031 ? _6027 : _6024;
    assign _6029 = _751 ? _6024 : _6028;
    assign _6020 = g_left_0 - _6206;
    assign _6021 = g_data_left_0 ? g_left_0 : _6020;
    assign _6022 = _724 ? g_left_0 : _6021;
    assign _6023 = _1091 ? _6022 : g_left_0;
    assign _6024 = _1083 ? _6023 : g_left_0;
    assign _6030 = _694 ? _6029 : _6024;
    assign _6031 = _6018 ? _376 : _6030;
    assign _6033 = _505 ? _1292 : _6031;
    assign _377 = _6033;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_left_0 <= _1292;
        else
            g_left_0 <= _377;
    end
    assign _1089 = g_left_0 == _1292;
    assign _1090 = ~ _1089;
    assign _5066 = ~ g_data_left_0;
    assign _5065 = _694 & _1031;
    assign _5067 = _5065 & _5066;
    assign _5068 = _5067 & _1090;
    assign _6072 = _5068 ? _6071 : _6068;
    assign _1031 = ~ _724;
    assign _6073 = _1031 ? _6072 : _6048;
    assign _6074 = _751 ? _6048 : _6073;
    assign _379 = host_lane0_poly;
    assign _6040 = g_crc_0[31:31];
    assign _6041 = _5004 ^ _6040;
    assign _6043 = _6041 ? _379 : _2823;
    assign _6037 = g_crc_0[30:0];
    assign _6039 = { _6037,
                     _2458 };
    assign _6044 = _6039 ^ _6043;
    assign _6034 = g_crc_0[30:0];
    assign _6036 = { _6034,
                     _2458 };
    assign _6045 = g_data_left_0 ? _6044 : _6036;
    assign _6046 = _724 ? g_crc_0 : _6045;
    assign _6047 = _1091 ? _6046 : g_crc_0;
    assign _6048 = _1083 ? _6047 : g_crc_0;
    assign _6075 = _694 ? _6074 : _6048;
    assign _6076 = _505 ? _370 : _6075;
    assign _6078 = _503 ? _2823 : _6076;
    assign _380 = _6078;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_crc_0 <= _2823;
        else
            g_crc_0 <= _380;
    end
    assign _4976 = g_crc_0[31:31];
    assign _4977 = _4976 ^ _368;
    assign _5003 = g_data_left_0 ? _5002 : _4977;
    assign _5004 = _724 ? _748 : _5003;
    assign _6079 = _1091 ? _5004 : g_last_0;
    assign _6080 = _1083 ? _6079 : g_last_0;
    assign _6082 = _694 ? _6081 : _6080;
    assign _6084 = _505 ? _2460 : _6082;
    assign _381 = _6084;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_last_0 <= vdd;
        else
            g_last_0 <= _381;
    end
    assign _747 = ~ g_last_0;
    assign _744 = _388 == _2779;
    assign _748 = _744 ? _747 : gnd;
    assign _6086 = _402 == _2779;
    assign _6087 = _6086 ? _526 : g_prev_0;
    assign _6088 = _694 ? _6087 : g_prev_0;
    assign _6090 = _505 ? _2460 : _6088;
    assign _382 = _6090;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _382;
    end
    assign _741 = _526 == g_prev_0;
    assign _6091 = _623 ? _526 : _737;
    assign _6092 = _694 ? _737 : _6091;
    assign _383 = _6092;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _737 <= _2458;
        else
            _737 <= _383;
    end
    assign _733 = ~ _623;
    assign _6094 = _623 ? _2460 : _731;
    assign _6096 = _694 ? _2458 : _6094;
    assign _6098 = _505 ? _2458 : _6096;
    assign _384 = _6098;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _731 <= _2458;
        else
            _731 <= _384;
    end
    assign _727 = ~ _406;
    assign _728 = _537 & _727;
    assign _732 = _728 & _731;
    assign _734 = _732 & _733;
    assign _738 = _734 ? _737 : _526;
    assign _726 = _402 == _2779;
    assign _742 = _726 ? _741 : _738;
    assign _749 = _742 == _748;
    assign _750 = ~ _749;
    assign _751 = _724 & _750;
    assign _6109 = _751 ? _6104 : _6108;
    assign _6100 = g_cnt_0 + _6359;
    assign _6101 = g_data_left_0 ? _6100 : g_cnt_0;
    assign _6102 = _724 ? g_cnt_0 : _6101;
    assign _6103 = _1091 ? _6102 : g_cnt_0;
    assign _6104 = _1083 ? _6103 : g_cnt_0;
    assign _6110 = _694 ? _6109 : _6104;
    assign _6112 = _505 ? _2288 : _6110;
    assign _385 = _6112;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_cnt_0 <= _2288;
        else
            g_cnt_0 <= _385;
    end
    assign g_data_left_0 = g_cnt_0 < _1044;
    assign _1084 = _724 | g_data_left_0;
    assign _1091 = _1084 | _1090;
    assign _6129 = _1091 ? _6128 : g_run_0;
    assign _6130 = _1083 ? _6129 : g_run_0;
    assign _6148 = _694 ? _6147 : _6130;
    assign _6150 = _505 ? _711 : _6148;
    assign _386 = _6150;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_run_0 <= _711;
        else
            g_run_0 <= _386;
    end
    assign _723 = g_run_0 == _155;
    assign _388 = host_lane0_stuff;
    assign _718 = _388 == _3602;
    assign _719 = ~ _718;
    assign _724 = _719 & _723;
    assign _2423 = ~ _724;
    assign _2424 = _2423 & g_data_left_0;
    assign _2427 = _2424 & _2426;
    assign _690 = ~ _684;
    assign _691 = _687 & _690;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _687 <= _2458;
        else
            _687 <= _684;
    end
    assign _688 = ~ _687;
    assign _680 = _514[7:7];
    assign _679 = _514[6:6];
    assign _678 = _514[5:5];
    assign _677 = _514[4:4];
    assign _676 = _514[3:3];
    assign _675 = _514[2:2];
    assign _674 = _514[1:1];
    assign _673 = _514[0:0];
    assign _390 = host_lane0_clk_pin;
    always @* begin
        case (_390)
        0:
            _681 = _673;
        1:
            _681 = _674;
        2:
            _681 = _675;
        3:
            _681 = _676;
        4:
            _681 = _677;
        5:
            _681 = _678;
        6:
            _681 = _679;
        default:
            _681 = _680;
        endcase
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _684 <= _2458;
        else
            _684 <= _681;
    end
    assign _689 = _684 & _688;
    assign _392 = host_lane0_clk_edge;
    assign _692 = _392 ? _691 : _689;
    assign _1079 = g_ph_0 == _2288;
    assign _648 = _623 & _647;
    assign _649 = _648 & g_hoff_0;
    assign _1076 = ~ _649;
    assign _1075 = ~ _643;
    assign _1077 = _1075 & _1076;
    assign _1080 = _1077 & _1079;
    assign _1081 = _540 ? vdd : _1080;
    assign _1082 = _406 ? _692 : _1081;
    assign _1073 = ~ _411;
    assign _1072 = _510 | _1071;
    assign _1074 = _1072 & _1073;
    assign _1083 = _1074 & _1082;
    assign _2428 = _1083 & _2427;
    assign _2434 = _2428 & _2433;
    assign _6151 = ~ _411;
    assign _6152 = _413 & _6151;
    assign _6153 = _6152 & _2434;
    assign _6157 = _6153 ? _2458 : _6155;
    assign _6159 = _4180 ? _2458 : _6157;
    assign _6161 = _4178 ? _2458 : _6159;
    assign _393 = _6161;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4193 <= _2458;
        else
            _4193 <= _393;
    end
    assign _6163 = _4193 | _6162;
    assign _394 = _6163;
    assign _1068 = ~ _411;
    assign _1069 = _413 & _1068;
    assign _1070 = _535 & _1069;
    assign _1071 = _1070 & _394;
    assign _4083 = _535 & _533;
    assign _4082 = _510 | _543;
    assign _4084 = _4082 | _4083;
    assign _4085 = _4084 | _1071;
    assign _4087 = _4085 & _4086;
    assign _6174 = _4087 ? _6173 : g_ph_0;
    assign _6176 = _505 ? _2288 : _6174;
    assign _395 = _6176;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_ph_0 <= _2288;
        else
            g_ph_0 <= _395;
    end
    assign _644 = g_ph_0 < _629;
    assign _573 = _565[7:7];
    assign _572 = _565[6:6];
    assign _571 = _565[5:5];
    assign _570 = _565[4:4];
    assign _569 = _565[3:3];
    assign _568 = _565[2:2];
    assign _567 = _565[1:1];
    assign _397 = pins_hn;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _565 <= _478;
        else
            _565 <= _397;
    end
    assign _566 = _565[0:0];
    always @* begin
        case (_404)
        0:
            _574 = _566;
        1:
            _574 = _567;
        2:
            _574 = _568;
        3:
            _574 = _569;
        4:
            _574 = _570;
        5:
            _574 = _571;
        6:
            _574 = _572;
        default:
            _574 = _573;
        endcase
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _577 <= _2458;
        else
            _577 <= _574;
    end
    assign _578 = _577 == _526;
    assign _598 = ~ g_hoff_0;
    assign _599 = _598 & _578;
    assign _647 = _599 ? _646 : _644;
    assign _638 = _603[17:0];
    assign _636 = _603[18:18];
    assign _637 = ~ _636;
    assign _639 = { _637,
                    _638 };
    assign _634 = _631[17:0];
    assign _625 = _400[15:1];
    assign _626 = { _2458,
                    _625 };
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _629 <= _2288;
        else
            _629 <= _626;
    end
    assign gnd = 1'b0;
    assign _631 = { gnd,
                    _629,
                    _2779 };
    assign _632 = _631[18:18];
    assign _633 = ~ _632;
    assign _635 = { _633,
                    _634 };
    assign _640 = _635 < _639;
    assign _6177 = _640 | _647;
    assign _6178 = _623 & _6177;
    assign _6183 = _6178 ? _6182 : _6181;
    assign _6185 = _505 ? _2458 : _6183;
    assign _398 = _6185;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_hoff_0 <= _2458;
        else
            g_hoff_0 <= _398;
    end
    assign _580 = g_hoff_0 & _579;
    assign _597 = _580 ? _596 : _595;
    assign _603 = { _597,
                    _602,
                    vdd };
    assign _604 = _603[18:18];
    assign _605 = ~ _604;
    assign _607 = { _605,
                    _606 };
    assign _558 = _555[17:0];
    assign _551 = { _711,
                    _400 };
    assign _400 = host_lane0_div_int;
    assign _547 = _400[15:1];
    assign _549 = { _3602,
                    _547,
                    _3602 };
    assign _552 = _549 - _551;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _555 <= _615;
        else
            _555 <= _552;
    end
    assign _556 = _555[18:18];
    assign _557 = ~ _556;
    assign _559 = { _557,
                    _558 };
    assign _608 = _559 < _607;
    assign _622 = _608 & _621;
    assign _543 = g_mode_0 == _2695;
    assign _544 = _510 | _543;
    assign _541 = _533 & _537;
    assign _545 = _541 & _544;
    assign _623 = _545 & _622;
    assign _641 = _623 & _640;
    assign _643 = _641 & _642;
    assign _669 = _643 ? _668 : _667;
    assign _402 = host_lane0_code;
    assign _537 = _402 == _2780;
    assign _538 = ~ _537;
    assign _539 = _535 | _538;
    assign _532 = ~ _406;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _529 <= _2458;
        else
            _529 <= _526;
    end
    assign _522 = _514[7:7];
    assign _521 = _514[6:6];
    assign _520 = _514[5:5];
    assign _519 = _514[4:4];
    assign _518 = _514[3:3];
    assign _517 = _514[2:2];
    assign _516 = _514[1:1];
    assign _515 = _514[0:0];
    assign _404 = host_lane0_data_pin;
    always @* begin
        case (_404)
        0:
            _523 = _515;
        1:
            _523 = _516;
        2:
            _523 = _517;
        3:
            _523 = _518;
        4:
            _523 = _519;
        5:
            _523 = _520;
        6:
            _523 = _521;
        default:
            _523 = _522;
        endcase
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _526 <= _2458;
        else
            _526 <= _523;
    end
    assign _530 = _526 ^ _529;
    assign _531 = _411 & _530;
    assign _533 = _531 & _532;
    assign _540 = _533 & _539;
    assign _672 = _540 ? _671 : _669;
    assign _406 = host_lane0_clk_pin_en;
    assign _693 = _406 ? _692 : _672;
    assign _510 = g_mode_0 == _2780;
    assign _511 = _510 & _411;
    assign _694 = _511 & _693;
    assign _6247 = _694 ? _6246 : _6195;
    assign _1066 = _408 == _713;
    assign _6249 = _1066 ? _3602 : _6247;
    assign _6018 = _408 == _2526;
    assign _6256 = _6018 ? _6255 : _6249;
    assign _505 = _408 == _752;
    assign _6263 = _505 ? _6262 : _6256;
    assign _502 = _408 == _714;
    assign _503 = _502 | _445;
    assign _6265 = _503 ? _3602 : _6263;
    assign _407 = _6265;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            g_mode_0 <= _3602;
        else
            g_mode_0 <= _407;
    end
    assign _535 = g_mode_0 == _2779;
    assign _2471 = _535 | _510;
    assign _4180 = _408 == _752;
    assign _6271 = _4180 ? _2460 : _4188;
    assign _4176 = _408 == _714;
    assign _3656 = _1787[90:88];
    assign _3655 = _1781[90:88];
    assign _3654 = _1775[90:88];
    assign _3653 = _1324[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3653;
        1:
            f_w_tx_pin = _3654;
        2:
            f_w_tx_pin = _3655;
        default:
            f_w_tx_pin = _3656;
        endcase
    end
    assign _3649 = _1787[87:87];
    assign _3648 = _1781[87:87];
    assign _3647 = _1775[87:87];
    assign _3646 = _1324[87:87];
    always @* begin
        case (f_winner)
        0:
            _3650 = _3646;
        1:
            _3650 = _3647;
        2:
            _3650 = _3648;
        default:
            _3650 = _3649;
        endcase
    end
    assign _6266 = ~ _3650;
    assign _6267 = _2305 & _6266;
    assign _6269 = _6267 ? f_w_tx_pin : _711;
    assign _408 = _6269;
    assign _4174 = _408 == _713;
    assign _4177 = _4174 | _4176;
    assign _4178 = _4177 | _445;
    assign _6273 = _4178 ? _2458 : _6271;
    assign _409 = _6273;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _4188 <= _2458;
        else
            _4188 <= _409;
    end
    assign _411 = host_lane0_dir;
    assign _4184 = ~ _411;
    assign _413 = host_pkt0_en;
    assign _4185 = _413 & _4184;
    assign _4189 = _4185 & _4188;
    assign _4190 = _4189 & _2471;
    assign _4195 = _4190 & _4194;
    assign _4200 = _4195 & _4199;
    assign f_pkt_tx_req0 = _4200 & _2634;
    assign _4204 = f_pkt_tx_req0 | _4203;
    assign f_pkt_g0 = _4183 & _4204;
    assign _6274 = f_pkt_g0 & _4203;
    assign _6276 = _6274 | _6275;
    assign _6278 = _6276 | _6277;
    assign _415 = host_spec_locs_we;
    assign f_spec_we = _415 & _2475;
    assign _6280 = f_spec_we ? _2458 : _6278;
    assign _416 = _6280;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _2576 <= _2458;
        else
            _2576 <= _416;
    end
    assign _4182 = ~ _2576;
    assign _2588 = ~ f_sweeping;
    assign _418 = host_rec_we;
    assign _2587 = _418 & _2475;
    assign f_store_we = _2587 & _2588;
    assign _6284 = f_pf_n + _752;
    assign _6285 = _6282 ? _6284 : f_pf_n;
    assign _6287 = _4075 ? _711 : _6285;
    assign _6288 = _4027 ? _711 : _6287;
    assign _419 = _6288;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pf_n <= _711;
        else
            f_pf_n <= _419;
    end
    assign _2582 = f_pf_n[2:2];
    assign _2583 = ~ _2582;
    assign _2578 = f_beat_r < _714;
    assign _2584 = _1295 ? _2583 : _2578;
    assign f_fetch_rd = f_in_fetch & _2584;
    assign _2586 = f_fetch_rd | f_sweeping;
    assign _2590 = _2586 | f_store_we;
    assign _4181 = ~ _2590;
    assign _4183 = _4181 & _4182;
    assign _5213 = _4183 & _5212;
    assign _5236 = _5213 & _5235;
    assign _5241 = _5236 & _5240;
    assign _5242 = _5241 & f_in_eval;
    assign _5243 = _5242 & _440;
    assign _5244 = _5243 & f_pf_on;
    assign _5247 = _5244 & _5246;
    assign _6282 = _5247 | _6281;
    assign _6290 = _4075 ? _2458 : _6282;
    assign _6291 = _4027 ? _2458 : _6290;
    assign _420 = _6291;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pf_infl <= _2458;
        else
            f_pf_infl <= _420;
    end
    assign _6295 = f_pf_infl & _6294;
    assign _6296 = _6295 ? _250 : f_shadow0;
    assign _421 = _6296;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_shadow0 <= _1312;
        else
            f_shadow0 <= _421;
    end
    assign _2413 = f_shadow0[63:0];
    assign _3922 = _2413[26:24];
    assign _3921 = _1413[26:24];
    assign _3923 = _1295 ? _3922 : _3921;
    assign _3919 = _1787[93:91];
    assign _3918 = _1781[93:91];
    assign _3917 = _1775[93:91];
    assign _3916 = _1324[93:91];
    always @* begin
        case (f_winner)
        0:
            _3920 = _3916;
        1:
            _3920 = _3917;
        2:
            _3920 = _3918;
        default:
            _3920 = _3919;
        endcase
    end
    assign f_a_rst = f_entry_now ? _3923 : _3920;
    assign _6297 = f_a_rst[1:1];
    assign _6298 = f_act_en & _6297;
    assign _6308 = _6298 ? _6307 : _6305;
    assign _6310 = _2553 ? _2288 : _6308;
    assign _422 = _6310;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1364 <= _2288;
        else
            _1364 <= _422;
    end
    assign _1819 = _1775[25:24];
    always @* begin
        case (_1819)
        0:
            _1820 = f_clk0;
        1:
            _1820 = _1364;
        2:
            _1820 = _1367;
        default:
            _1820 = _1367;
        endcase
    end
    assign _1822 = _1820 == _2732;
    assign _1913 = _1822 ? _1912 : _1909;
    assign _1347 = { f_in_eval,
                     f_in_eval };
    assign _1348 = { _1347,
                     _1347 };
    assign _1349 = { _1348,
                     _1348 };
    assign _1787 = f_rec[511:400];
    assign f_chgmask3 = _1787[23:16];
    assign _1781 = f_rec[399:288];
    assign f_chgmask2 = _1781[23:16];
    assign f_chgmask0 = _1324[23:16];
    always @* begin
        case (f_winner)
        0:
            _6316 = f_chgmask0;
        1:
            _6316 = f_chgmask1;
        2:
            _6316 = f_chgmask2;
        default:
            _6316 = f_chgmask3;
        endcase
    end
    assign _6317 = _2305 ? _6316 : _478;
    assign _6318 = ~ _6317;
    assign f_watch = _1413[57:50];
    assign _6313 = ~ f_watch;
    assign _6314 = f_changed_all & _6313;
    assign _6319 = _6314 & _6318;
    assign _424 = host_keep_chg;
    assign _6311 = f_in_eval & _424;
    assign _6320 = _6311 ? _6319 : _478;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _6323 <= _478;
        else
            _6323 <= _6320;
    end
    assign f_kept = _6323;
    assign _1350 = f_kept & _1349;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1344 <= _478;
        else
            _1344 <= _1328;
    end
    assign f_chg_now = _1328 ^ _1344;
    assign _6325 = _1267 == _2780;
    assign _6327 = _6325 ? _478 : f_changed;
    assign _6324 = _1267 == _2779;
    assign _6328 = _6324 ? f_changed_all : _6327;
    assign _6330 = _2553 ? _478 : _6328;
    assign _426 = _6330;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_changed <= _478;
        else
            f_changed <= _426;
    end
    assign _1346 = f_changed | f_chg_now;
    assign f_changed_all = _1346 | _1350;
    assign _1813 = f_changed_all & f_chgmask1;
    assign _1815 = _1813 == _478;
    assign _1816 = ~ _1815;
    assign f_chgmask1 = _1775[23:16];
    assign _1812 = f_chgmask1 == _478;
    assign _1817 = _1812 | _1816;
    assign _1806 = _1775[7:0];
    assign _1804 = _1775[15:8];
    assign _428 = pins_in;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _514 <= _478;
        else
            _514 <= _428;
    end
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1328 <= _478;
        else
            _1328 <= _514;
    end
    assign _1805 = _1328 ^ _1804;
    assign _1807 = _1805 & _1806;
    assign _1809 = _1807 == _478;
    assign _1775 = f_rec[287:176];
    assign f_valid1 = _1775[111:111];
    assign _1810 = f_valid1 & _1809;
    assign _1818 = _1810 & _1817;
    assign _1914 = _1818 & _1913;
    assign _1924 = _1914 & _1923;
    assign _1963 = _1924 & _1962;
    assign _1964 = f_in_eval & _1963;
    assign _1968 = _1964 & _1967;
    assign f_fire1 = _1968 & _1802;
    assign _2311 = f_fire1 ? _2779 : _2309;
    assign f_winner = f_fire0 ? _3602 : _2311;
    always @* begin
        case (f_winner)
        0:
            _6340 = _4029;
        1:
            _6340 = _4033;
        2:
            _6340 = _4038;
        default:
            _6340 = _4043;
        endcase
    end
    assign _6341 = _6340 == _1293;
    assign _6342 = ~ _6341;
    assign _6343 = _6342 ? _6340 : _1293;
    assign _430 = host_recover_loc;
    assign _6334 = _2553 ? _430 : _6333;
    assign _431 = _6334;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _6333 <= _1292;
        else
            _6333 <= _431;
    end
    assign f_policy = _1413[59:58];
    assign _6337 = f_policy == _2780;
    assign _6338 = _6337 ? _6333 : _1293;
    assign _6339 = f_viol_now ? _6338 : _1293;
    assign _6344 = _2305 ? _6343 : _6339;
    assign _6335 = _1267 == _2780;
    assign _6345 = _6335 ? _6344 : _1293;
    assign _6346 = _2553 ? _127 : _6345;
    assign _432 = _6346;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1293 <= _1292;
        else
            _1293 <= _432;
    end
    assign _4029 = _1324[110:105];
    assign _4030 = _4029 == _1293;
    assign _4031 = ~ _4030;
    assign _4032 = f_valid0 & _4031;
    assign _4037 = _4032 | _4036;
    assign _4042 = _4037 | _4041;
    assign _4047 = _4042 | _4046;
    assign _4028 = f_in_eval & _440;
    assign _4048 = _4028 & _4047;
    assign _4075 = _4048 & _4074;
    assign _6348 = _4075 ? _2460 : f_pf_on;
    assign _4025 = ~ _1295;
    assign _4026 = f_in_fetch & _4025;
    assign _4024 = _2553 | _1307;
    assign _4027 = _4024 | _4026;
    assign _6350 = _4027 ? _2458 : _6348;
    assign _433 = _6350;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pf_on <= _2458;
        else
            f_pf_on <= _433;
    end
    assign vdd = 1'b1;
    assign _435 = clear;
    assign _437 = clock;
    assign _6351 = ~ _1307;
    assign _6352 = _1295 & _6351;
    assign _438 = _6352;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1281 <= _2458;
        else
            _1281 <= _438;
    end
    assign _440 = host_fetch_ahead;
    assign _1282 = _440 | _1281;
    assign _1277 = f_beat_r == _711;
    assign _1278 = f_in_fetch & _1277;
    assign _1283 = _1278 & _1282;
    assign _1287 = _1283 & f_pf_on;
    assign _1295 = _1287 & _1294;
    assign _1307 = _1295 & _1306;
    assign _1274 = f_beat_r == _714;
    assign _1275 = f_in_fetch & _1274;
    assign f_entry_now = _1275 | _1307;
    assign f_act_en = f_entry_now | _2305;
    assign _6354 = f_act_en & _6353;
    assign _6364 = _6354 ? _6363 : _6361;
    assign _6366 = _2553 ? _2288 : _6364;
    assign _441 = _6366;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_clk0 <= _2288;
        else
            f_clk0 <= _441;
    end
    assign _2675 = _1413[33:32];
    always @* begin
        case (_2675)
        0:
            _2676 = f_clk0;
        1:
            _2676 = _1364;
        2:
            _2676 = _1367;
        default:
            _2676 = _1367;
        endcase
    end
    assign _2674 = _1413[49:34];
    assign _2677 = _2674 < _2676;
    assign _1413 = f_rec[63:0];
    assign _2672 = _1413[31:31];
    assign _2670 = ~ _2305;
    assign _2671 = f_in_eval & _2670;
    assign _2673 = _2671 & _2672;
    assign _2678 = _2673 & _2677;
    assign _2683 = _2678 & _2682;
    assign _2691 = _2683 | f_unexp_now;
    assign f_viol_now = _2691 | f_amb_now;
    assign _6372 = f_viol_now ? _6371 : f_beat_r;
    assign _6375 = _2305 ? _6374 : _6372;
    assign _6368 = _1267 == _2780;
    assign _6376 = _6368 ? _6375 : f_beat_r;
    assign _6367 = _1267 == _2779;
    assign _6381 = _6367 ? _6380 : _6376;
    assign _6383 = _2553 ? _711 : _6381;
    assign _442 = _6383;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_beat_r <= _711;
        else
            f_beat_r <= _442;
    end
    assign _1373 = f_beat_r == _711;
    assign f_in_fetch = _1267 == _2779;
    assign _1374 = f_in_fetch & _1373;
    assign _6388 = _1374 ? _2167 : _6387;
    assign _6384 = _1267 == _2779;
    assign _6389 = _6384 ? _6388 : _1313;
    assign _443 = _6389;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1313 <= _1312;
        else
            _1313 <= _443;
    end
    assign f_rec = { _1313,
                     _1316,
                     _1319,
                     _1322 };
    assign _1324 = f_rec[175:64];
    assign f_valid0 = _1324[111:111];
    assign _1335 = f_valid0 & _1334;
    assign _1357 = _1335 & _1356;
    assign _1663 = _1357 & _1662;
    assign _1713 = _1663 & _1712;
    assign _1760 = _1713 & _1759;
    assign f_in_eval = _1267 == _2780;
    assign _1761 = f_in_eval & _1760;
    assign _1770 = _1761 & _1769;
    assign f_fire0 = _1770 & _1802;
    assign _1970 = f_fire0 | f_fire1;
    assign _2137 = _1970 | f_fire2;
    assign _2305 = _2137 | f_fire3;
    assign _6408 = _2305 ? _6407 : _6405;
    assign _6393 = _1267 == _2695;
    assign _6395 = _6393 ? _3602 : _1267;
    assign _6391 = _1267 == _2780;
    assign _6409 = _6391 ? _6408 : _6395;
    assign _6390 = _1267 == _2779;
    assign _6412 = _6390 ? _6411 : _6409;
    assign _445 = host_stop;
    assign _6414 = _445 ? _3602 : _6412;
    assign _6416 = _2553 ? _2779 : _6414;
    assign _446 = _6416;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            _1267 <= _3602;
        else
            _1267 <= _446;
    end
    assign _2475 = _1267 == _3602;
    assign _448 = host_verify;
    assign _3769 = _448 & _2475;
    assign _3771 = _3769 & _3770;
    assign _6418 = _3771 ? _2460 : f_sweeping;
    assign _6428 = f_sweeping ? _6427 : _6418;
    assign _449 = _6428;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_sweeping <= _2458;
        else
            f_sweeping <= _449;
    end
    assign _6441 = f_sweeping ? _6440 : _6434;
    assign _450 = _6441;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_image_valid <= _2458;
        else
            f_image_valid <= _450;
    end
    assign _452 = host_start;
    assign _2552 = _452 & f_image_valid;
    assign _2553 = _2552 & _2498;
    assign _6476 = _2553 ? _478 : _6474;
    assign _453 = _6476;
    always @(posedge _437 or posedge _435) begin
        if (_435)
            f_pout <= _478;
        else
            f_pout <= _453;
    end
    assign _3694 = f_pout[7:7];
    assign _455 = host_pin_src;
    assign _3690 = _455[23:21];
    always @* begin
        case (_3690)
        0:
            _3701 = _3694;
        1:
            _3701 = f_lane0_out;
        2:
            _3701 = _3695;
        3:
            _3701 = _3696;
        4:
            _3701 = _3698;
        5:
            _3701 = f_lane1_out;
        6:
            _3701 = _3699;
        default:
            _3701 = _3700;
        endcase
    end
    assign _3765 = { _3701,
                     _3710,
                     _3719,
                     _3728,
                     _3737,
                     _3746,
                     _3755,
                     _3764 };
    assign _6478 = _3765 & _6477;
    assign pins_out = _6478;
    assign pins_oe = _3768;
    assign st_running = _3615;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1293;
    assign st_accepting = _3614;
    assign st_taken = _3612;
    assign st_taken_edge = _3609;
    assign st_viol = _3606;
    assign st_viol_kind = _3603;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1116;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3598;
    assign st_rx_empty = _3384;
    assign st_vlog_data = _3382;
    assign st_vlog_empty = _2719;
    assign st_cov_rdata = _2831;
    assign st_irq = _2723;
    assign st_halted_viol = _2654;
    assign st_rx_overflow = _2647;
    assign st_vlog_overflow = _2563;
    assign st_cov_overrun = _2556;
    assign st_host_err = _2539;
    assign st_host_err_cause = _2544;
    assign st_lane_active = _2472;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2459;
    assign st_drops = _2406;
    assign st_lane_status = _1030;
    assign st_pkt_busy = _260;
    assign st_pkt_rdata = _479;
    assign st_pkt_cnt = _473;
    assign st_cnt = _466;
    assign st_crc = _463;
    assign st_spec_locs = _460;

endmodule
