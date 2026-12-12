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
    input [8:0] host_cov_addr;
    input host_cover_en;
    input host_vlog_pop;
    input [7:0] host_open_drain;
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [6:0] host_start_loc;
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
    input [8:0] host_rec_waddr;
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input host_lane0_readback;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_addr;
    input host_rx_pop;
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
    input [12:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input [12:0] host_pkt1_start;
    input [12:0] host_pkt1_len;
    input [7:0] host_spec_locs;
    input [12:0] host_pkt0_start;
    input [12:0] host_pkt0_len;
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
    input [6:0] host_recover_loc;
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
    output [6:0] st_cur_loc;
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
    output [55:0] st_vlog_data;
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
    output [25:0] st_pkt_cnt;
    output [7:0] st_cnt;
    output [15:0] st_crc;
    output [7:0] st_spec_locs;

    wire [25:0] _475;
    wire [7:0] _480;
    wire [7:0] _502;
    wire [7:0] _5;
    reg [7:0] _481;
    wire [2:0] _717;
    wire [2:0] _758;
    wire [2:0] _759;
    wire [2:0] _720;
    wire [2:0] _719;
    wire [2:0] _721;
    wire [2:0] _722;
    wire [2:0] _760;
    wire [2:0] _762;
    wire [2:0] _764;
    wire [2:0] _8;
    reg [2:0] _718;
    wire [7:0] _1039;
    wire [2:0] _1014;
    wire [2:0] _976;
    wire [2:0] _977;
    wire [2:0] _1015;
    wire [2:0] _1017;
    wire [2:0] _1019;
    wire [2:0] _9;
    reg [2:0] _973;
    wire [7:0] _1029;
    wire [15:0] _1040;
    wire [7:0] _1149;
    wire [7:0] _1150;
    wire [7:0] _1145;
    wire _1146;
    wire _1147;
    wire _1138;
    wire _1135;
    wire _1136;
    wire _1132;
    wire _1129;
    wire _1130;
    wire _1131;
    wire _1133;
    wire _1137;
    wire _1139;
    wire _1128;
    wire _1140;
    wire _1141;
    wire _1148;
    wire [7:0] _1151;
    wire [7:0] _1153;
    wire [7:0] _11;
    reg [7:0] _1144;
    wire [7:0] _1268;
    wire _1264;
    wire _1265;
    wire _1256;
    wire _1253;
    wire _1254;
    wire _1250;
    wire _1247;
    wire _1248;
    wire _1249;
    wire _1251;
    wire _1255;
    wire _1257;
    wire _1127;
    wire _1245;
    wire _1246;
    wire _1258;
    wire _1259;
    wire _1266;
    wire [7:0] _1269;
    wire [7:0] _1271;
    wire [7:0] _12;
    reg [7:0] _1262;
    wire [7:0] _2343;
    wire _2339;
    wire _2340;
    wire _2333;
    wire _2334;
    wire _2341;
    wire [7:0] _2344;
    wire [7:0] _2346;
    wire [7:0] _13;
    reg [7:0] _2337;
    wire [7:0] _2358;
    wire _2354;
    wire _2355;
    wire _2356;
    wire [7:0] _2359;
    wire [7:0] _2361;
    wire [7:0] _14;
    reg [7:0] _2352;
    wire [7:0] _2382;
    wire _2378;
    wire _2379;
    wire _2380;
    wire [7:0] _2383;
    wire _16;
    wire [7:0] _2385;
    wire [7:0] _17;
    reg [7:0] _2376;
    wire [39:0] _2386;
    wire _2438;
    wire _2440;
    wire _2402;
    wire _2436;
    wire _2441;
    wire _2443;
    wire _19;
    reg _2439;
    wire [1:0] _2452;
    wire [2:0] _2525;
    wire [2:0] _2527;
    wire [2:0] _24;
    reg [2:0] _2524;
    wire _2520;
    wire [2:0] _2510;
    wire [2:0] _2506;
    wire [2:0] _2507;
    wire [2:0] _2511;
    wire [2:0] _2502;
    wire [2:0] _2501;
    wire [2:0] _2503;
    wire [2:0] _2500;
    wire [2:0] _2504;
    wire [2:0] _2512;
    wire _2488;
    wire _2484;
    wire _2485;
    wire _2486;
    wire _2487;
    wire _2489;
    wire _2497;
    wire _2479;
    wire _2480;
    wire _2481;
    wire _2471;
    wire _2472;
    wire [1:0] _27;
    wire _2469;
    wire _2470;
    wire _2473;
    wire _2482;
    wire _2465;
    wire _2461;
    wire _2466;
    wire _2459;
    wire _29;
    wire _2458;
    wire _2460;
    wire _2467;
    wire _2456;
    wire _2453;
    wire _2457;
    wire _2468;
    wire _2483;
    wire _2498;
    wire [2:0] _2513;
    wire _2515;
    wire _2516;
    wire _2521;
    wire _2529;
    wire _31;
    wire _2531;
    wire _32;
    reg _2519;
    wire _2371;
    wire _2372;
    wire _2366;
    wire _2373;
    wire _2538;
    wire _2540;
    wire _34;
    reg _2536;
    wire _2349;
    wire _2545;
    wire _2547;
    wire _36;
    reg _2543;
    wire _2592;
    wire f_pkt_drop1;
    wire _38;
    wire _2616;
    wire f_pkt_drop0;
    wire _39;
    wire _2623;
    wire _2621;
    wire _2331;
    wire _2324;
    wire _2332;
    wire _1243;
    wire _1239;
    wire _1244;
    wire _2618;
    wire _40;
    wire _2619;
    wire _2620;
    wire _2622;
    wire _2624;
    wire _2629;
    wire _2631;
    wire _41;
    reg _2627;
    wire _2636;
    wire _2635;
    wire _2637;
    wire _2638;
    wire _2643;
    wire _45;
    wire _2645;
    wire _2647;
    wire _46;
    reg _2641;
    wire _2676;
    wire _2678;
    wire _2674;
    wire _2680;
    wire _2681;
    wire _2682;
    wire _2649;
    wire _2683;
    wire _2685;
    wire _47;
    reg _2634;
    wire _2700;
    wire [4:0] _49;
    wire [5:0] _2693;
    wire _2694;
    wire _2695;
    wire _51;
    wire _2696;
    wire [4:0] _2688;
    wire [4:0] _2686;
    wire [4:0] _53;
    wire _2687;
    wire [4:0] _2689;
    wire [5:0] _2690;
    wire _2691;
    wire _2692;
    wire _2697;
    wire _2701;
    wire _2702;
    wire _2703;
    wire _2805;
    wire _2804;
    wire _2806;
    wire [31:0] _2803;
    wire _2797;
    wire _2795;
    wire _2793;
    wire _56;
    wire _2792;
    wire _2794;
    wire _2796;
    wire f_host_cov_we;
    wire _2799;
    wire [11:0] _2786;
    wire _2783;
    wire _2784;
    wire [11:0] _2785;
    wire _2787;
    wire [11:0] _2788;
    wire [11:0] _2789;
    wire [11:0] _2775;
    wire [11:0] _2736;
    wire [11:0] _2733;
    wire [12:0] _2730;
    wire [9:0] _2727;
    wire [12:0] _2728;
    wire [12:0] _2729;
    reg [2:0] _2704;
    wire [2:0] _57;
    reg [2:0] _2724;
    wire [12:0] _2725;
    wire [12:0] _2710;
    wire [12:0] _2709;
    wire [15:0] _2705;
    wire _2708;
    wire [12:0] _2711;
    wire [12:0] _58;
    reg [12:0] _2720;
    wire _2726;
    wire [12:0] _2731;
    wire [12:0] _2717;
    wire _2732;
    wire [11:0] _2735;
    wire [15:0] _2712;
    wire _2713;
    wire _59;
    reg _2716;
    wire [11:0] _2737;
    wire [11:0] _60;
    reg [11:0] _2776;
    wire [11:0] _2740;
    reg [1:0] _2706;
    reg [15:0] _2707;
    wire [15:0] _2738;
    wire _2739;
    wire [11:0] _2742;
    wire [11:0] _61;
    reg [11:0] _2773;
    wire _2777;
    wire _2778;
    wire [11:0] _2779;
    wire [11:0] _2770;
    wire _2780;
    wire [11:0] _2781;
    wire _2769;
    wire [11:0] _2782;
    wire [7:0] _2765;
    wire [1:0] _2760;
    wire [1:0] _2759;
    wire _2744;
    wire _2743;
    wire _2745;
    wire _62;
    reg _2758;
    wire [1:0] _2761;
    wire [6:0] _2755;
    wire [8:0] _2762;
    wire [7:0] _2753;
    wire [8:0] _2754;
    wire [8:0] _2763;
    wire _2764;
    wire [7:0] _2767;
    wire [31:0] _2790;
    wire [31:0] _64;
    wire [31:0] _2791;
    reg [31:0] _2800[0:511];
    wire [8:0] _2750;
    wire [8:0] _65;
    reg [8:0] _2751;
    wire [8:0] _2367;
    wire [8:0] _66;
    reg [8:0] _2370;
    wire [8:0] _68;
    wire [8:0] _2748;
    wire _2746;
    wire _70;
    wire _2362;
    wire _2747;
    wire _71;
    reg _2365;
    wire _72;
    reg _2464;
    wire [8:0] _2752;
    wire [31:0] _2801;
    reg [31:0] _2807;
    wire [31:0] _73;
    wire _2808;
    wire _2809;
    wire [31:0] _2811;
    wire _3361;
    wire _3362;
    wire [55:0] _3359;
    reg [55:0] _3363;
    wire _3355;
    wire _3356;
    reg [55:0] _3357;
    wire _3349;
    wire _3350;
    reg [55:0] _3351;
    wire _3343;
    wire _3344;
    reg [55:0] _3345;
    wire _3337;
    wire _3338;
    reg [55:0] _3339;
    wire _3331;
    wire _3332;
    reg [55:0] _3333;
    wire _3325;
    wire _3326;
    reg [55:0] _3327;
    wire [2:0] _2818;
    wire [2:0] _2819;
    wire [2:0] _76;
    reg [2:0] _2816;
    wire _3319;
    wire _3320;
    wire [5:0] _3290;
    wire [2:0] _3288;
    wire [28:0] _2827;
    wire [28:0] _2826;
    wire [28:0] _2829;
    wire [28:0] _2830;
    wire [2:0] _2823;
    wire _2825;
    wire [28:0] _2831;
    wire [28:0] _77;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3286;
    wire [2:0] _2849;
    wire _2845;
    wire _2846;
    wire _2843;
    wire _2847;
    wire [2:0] _2850;
    wire _2840;
    wire _2841;
    wire _2838;
    wire _2837;
    wire _2839;
    wire _2842;
    wire [2:0] _2852;
    wire _2833;
    wire [2:0] _2853;
    wire [2:0] _78;
    reg [2:0] _2836;
    wire _3277;
    wire [2:0] _3279;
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
    wire [2:0] _79;
    reg [2:0] _2857;
    wire _3274;
    wire [2:0] _3276;
    wire [2:0] _3280;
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
    wire [2:0] _80;
    reg [2:0] _2878;
    wire _3270;
    wire [2:0] _3272;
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
    wire [2:0] _81;
    reg [2:0] _2899;
    wire _3267;
    wire [2:0] _3269;
    wire [2:0] _3273;
    wire [2:0] _3281;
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
    wire [2:0] _82;
    reg [2:0] _2920;
    wire _3262;
    wire [2:0] _3264;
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
    wire [2:0] _83;
    reg [2:0] _2941;
    wire _3259;
    wire [2:0] _3261;
    wire [2:0] _3265;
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
    wire [2:0] _84;
    reg [2:0] _2962;
    wire _3255;
    wire [2:0] _3257;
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
    wire [2:0] _85;
    reg [2:0] _2983;
    wire _3252;
    wire [2:0] _3254;
    wire [2:0] _3258;
    wire [2:0] _3266;
    wire [2:0] _3282;
    wire _3247;
    wire _3246;
    wire _3248;
    wire _3244;
    wire _3243;
    wire _3245;
    wire _3249;
    wire _3240;
    wire _3239;
    wire _3241;
    wire _3237;
    wire _3236;
    wire _3238;
    wire _3242;
    wire _3250;
    wire [2:0] _3283;
    wire [2:0] _3018;
    wire _3014;
    wire _3015;
    wire _3012;
    wire _3016;
    wire [2:0] _3019;
    wire _3009;
    wire _3010;
    wire _3008;
    wire _3011;
    wire [2:0] _3021;
    wire _3002;
    wire [2:0] _3007;
    wire _3001;
    wire [2:0] _3022;
    wire [2:0] _86;
    reg [2:0] _3005;
    wire _3225;
    wire _3224;
    wire _3226;
    wire [2:0] _3228;
    wire [2:0] _3040;
    wire _3036;
    wire _3037;
    wire _3034;
    wire _3038;
    wire [2:0] _3041;
    wire _3031;
    wire _3032;
    wire _3030;
    wire _3033;
    wire [2:0] _3043;
    wire _3024;
    wire [2:0] _3029;
    wire _3023;
    wire [2:0] _3044;
    wire [2:0] _87;
    reg [2:0] _3027;
    wire _3220;
    wire _3219;
    wire _3221;
    wire [2:0] _3223;
    wire _3229;
    wire [2:0] _3230;
    wire [2:0] _3062;
    wire _3058;
    wire _3059;
    wire _3056;
    wire _3060;
    wire [2:0] _3063;
    wire _3053;
    wire _3054;
    wire _3052;
    wire _3055;
    wire [2:0] _3065;
    wire _3046;
    wire [2:0] _3051;
    wire _3045;
    wire [2:0] _3066;
    wire [2:0] _88;
    reg [2:0] _3049;
    wire _3213;
    wire _3212;
    wire _3214;
    wire [2:0] _3216;
    wire [2:0] _3084;
    wire _3080;
    wire _3081;
    wire _3078;
    wire _3082;
    wire [2:0] _3085;
    wire _3075;
    wire _3076;
    wire _3074;
    wire _3077;
    wire [2:0] _3087;
    wire _3068;
    wire [2:0] _3073;
    wire _3067;
    wire [2:0] _3088;
    wire [2:0] _89;
    reg [2:0] _3071;
    wire _3208;
    wire _3207;
    wire _3209;
    wire [2:0] _3211;
    wire _3217;
    wire [2:0] _3218;
    wire _3231;
    wire [2:0] _3232;
    wire [2:0] _3106;
    wire _3102;
    wire _3103;
    wire _3100;
    wire _3104;
    wire [2:0] _3107;
    wire _3097;
    wire _3098;
    wire _3096;
    wire _3099;
    wire [2:0] _3109;
    wire _3090;
    wire [2:0] _3095;
    wire _3089;
    wire [2:0] _3110;
    wire [2:0] _90;
    reg [2:0] _3093;
    wire _3199;
    wire _3198;
    wire _3200;
    wire [2:0] _3202;
    wire [2:0] _3128;
    wire _3124;
    wire _3125;
    wire _3122;
    wire _3126;
    wire [2:0] _3129;
    wire _3119;
    wire _3120;
    wire _3118;
    wire _3121;
    wire [2:0] _3131;
    wire _3112;
    wire [2:0] _3117;
    wire _3111;
    wire [2:0] _3132;
    wire [2:0] _91;
    reg [2:0] _3115;
    wire _3194;
    wire _3193;
    wire _3195;
    wire [2:0] _3197;
    wire _3203;
    wire [2:0] _3204;
    wire [2:0] _3150;
    wire _3146;
    wire _3147;
    wire _3144;
    wire _3148;
    wire [2:0] _3151;
    wire _3141;
    wire _3142;
    wire _3140;
    wire _3143;
    wire [2:0] _3153;
    wire _3134;
    wire [2:0] _3139;
    wire _3133;
    wire [2:0] _3154;
    wire [2:0] _92;
    reg [2:0] _3137;
    wire _3187;
    wire _3186;
    wire _3188;
    wire [2:0] _3190;
    wire [2:0] _3172;
    wire _3168;
    wire _3169;
    wire _3166;
    wire _3170;
    wire [2:0] _3173;
    wire _3163;
    wire _3164;
    wire _3162;
    wire _3165;
    wire [2:0] _3175;
    wire _3156;
    wire [2:0] _3161;
    wire _3155;
    wire [2:0] _3176;
    wire [2:0] _93;
    reg [2:0] _3159;
    wire _3182;
    wire _3181;
    wire _3183;
    wire [2:0] _3185;
    wire _3191;
    wire [2:0] _3192;
    wire _3205;
    wire [2:0] _3206;
    wire _3233;
    wire [2:0] _3234;
    wire [2:0] _3235;
    wire [2:0] _3284;
    wire [2:0] _3179;
    wire _3285;
    wire [28:0] _3287;
    wire [31:0] _3289;
    wire _3178;
    wire [55:0] _3294;
    reg [55:0] _3297;
    wire [55:0] _94;
    reg [55:0] _3321;
    wire [2:0] _3314;
    wire [3:0] _2698;
    wire [3:0] _3303;
    wire [3:0] _3304;
    wire [3:0] _3302;
    wire [3:0] _3305;
    wire [3:0] _2347;
    wire _2348;
    wire _2812;
    wire _2813;
    wire _3300;
    wire [3:0] _3306;
    reg [3:0] _3309;
    wire [3:0] _95;
    wire _2699;
    wire _3298;
    wire _97;
    wire _3299;
    wire [2:0] _3315;
    wire [2:0] _98;
    reg [2:0] _3312;
    reg [55:0] _3364;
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
    wire _3397;
    wire _3398;
    reg [7:0] _3399;
    wire [4:0] _3377;
    wire [4:0] _3378;
    wire [4:0] _3372;
    wire [4:0] _3373;
    wire [4:0] _3379;
    reg [4:0] _3382;
    wire [4:0] _101;
    wire _3391;
    wire _3392;
    reg [7:0] _3393;
    wire [4:0] _3386;
    wire [4:0] _3387;
    wire [4:0] _102;
    reg [4:0] _3376;
    reg [7:0] _3580;
    wire [31:0] _3581;
    wire [31:0] _3582;
    wire [31:0] _106;
    reg [31:0] ts_reg;
    wire [1:0] _3584;
    wire [1:0] _3291;
    wire [1:0] _3293;
    reg [1:0] _3585;
    reg _3588;
    reg [1:0] _3591;
    reg _3594;
    wire _3595;
    wire _3596;
    wire _3597;
    wire [7:0] _3748;
    wire [7:0] _3749;
    wire [7:0] _3622;
    wire [7:0] _3621;
    wire [7:0] _3623;
    wire [7:0] _3619;
    wire [7:0] _3618;
    wire [7:0] _3617;
    wire [7:0] _3616;
    reg [7:0] _3620;
    wire [7:0] _3624;
    wire [7:0] _3625;
    wire [7:0] _3614;
    wire [7:0] _3615;
    wire [7:0] _3626;
    wire [7:0] _3666;
    wire [7:0] _3667;
    wire [7:0] _3669;
    wire [7:0] _3671;
    wire [7:0] _116;
    reg [7:0] f_poe;
    wire [7:0] _3750;
    wire [7:0] _119;
    wire [7:0] _6384;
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
    wire _3694;
    wire [2:0] _3693;
    reg _3701;
    wire _3691;
    wire _3690;
    wire _3688;
    wire _3689;
    wire _3687;
    wire _3686;
    wire _3685;
    wire [2:0] _3684;
    reg _3692;
    wire _3682;
    wire _3681;
    wire _3679;
    wire _3680;
    wire _3678;
    wire _3677;
    wire [3:0] _6375;
    wire [7:0] _6377;
    wire [5:0] _6371;
    wire [7:0] _6373;
    wire [6:0] _6367;
    wire [7:0] _6369;
    wire _6366;
    wire [7:0] _6370;
    wire _6365;
    wire [7:0] _6374;
    wire _6364;
    wire [7:0] _6378;
    wire [7:0] _6379;
    wire [3:0] _3661;
    wire [7:0] _3663;
    wire [5:0] _3657;
    wire [7:0] _3659;
    wire [6:0] _3653;
    wire [7:0] _3655;
    wire [7:0] _3650;
    wire [7:0] _3649;
    reg [7:0] _3652;
    wire _3642;
    wire [7:0] _3656;
    wire _3641;
    wire [7:0] _3660;
    wire _3640;
    wire [7:0] _3664;
    wire _3627;
    wire f_a_tx_en;
    wire [7:0] _3665;
    wire [7:0] _6362;
    wire [7:0] _6357;
    wire [7:0] _6356;
    wire [7:0] _6358;
    wire [7:0] _6354;
    wire [7:0] _6353;
    wire [7:0] _6352;
    wire [7:0] _6351;
    reg [7:0] _6355;
    wire [7:0] _6359;
    wire [7:0] _6360;
    wire [7:0] _3611;
    wire [7:0] _3610;
    wire [7:0] _3612;
    wire [7:0] _3608;
    wire [7:0] _3607;
    wire [7:0] _3606;
    wire [7:0] _3605;
    reg [7:0] _3609;
    wire [7:0] f_a_mask;
    wire [7:0] _6349;
    wire [7:0] _6350;
    wire [7:0] _6361;
    wire [7:0] _6363;
    wire [7:0] _6380;
    wire _3599;
    wire f_drive;
    wire _3601;
    wire [7:0] _6381;
    wire [7:0] _2476;
    wire _2477;
    wire [7:0] _2474;
    wire _2475;
    wire _2478;
    wire [31:0] _121;
    wire [31:0] _6342;
    wire [31:0] _3865;
    wire [30:0] _3863;
    wire [31:0] _3864;
    wire [31:0] _3866;
    wire [30:0] _3860;
    wire [31:0] _3861;
    wire [30:0] _3853;
    wire [31:0] _3854;
    wire [31:0] _3856;
    wire [30:0] _3850;
    wire [31:0] _3851;
    wire [30:0] _3843;
    wire [31:0] _3844;
    wire [31:0] _3846;
    wire [30:0] _3840;
    wire [31:0] _3841;
    wire [30:0] _3833;
    wire [31:0] _3834;
    wire [31:0] _3836;
    wire [30:0] _3830;
    wire [31:0] _3831;
    wire [30:0] _3823;
    wire [31:0] _3824;
    wire [31:0] _3826;
    wire [30:0] _3820;
    wire [31:0] _3821;
    wire [30:0] _3813;
    wire [31:0] _3814;
    wire [31:0] _3816;
    wire [30:0] _3810;
    wire [31:0] _3811;
    wire [30:0] _3803;
    wire [31:0] _3804;
    wire [31:0] _3806;
    wire [30:0] _3800;
    wire [31:0] _3801;
    wire [30:0] _3793;
    wire [31:0] _3794;
    wire [31:0] _3796;
    wire [30:0] _3790;
    wire [31:0] _3791;
    wire [7:0] _3784;
    wire [7:0] _3783;
    wire [7:0] _3782;
    wire [7:0] _3781;
    wire [7:0] _3780;
    wire [7:0] _3779;
    wire [7:0] _3778;
    wire [7:0] _3777;
    wire [7:0] _3776;
    wire [7:0] _3775;
    wire [7:0] _3774;
    wire [7:0] _3773;
    wire [7:0] _3772;
    wire [7:0] _3771;
    wire [7:0] _3770;
    wire [7:0] _3769;
    wire [13:0] _3766;
    wire [13:0] _3767;
    wire [3:0] _3768;
    reg [7:0] _3785;
    wire [23:0] _3765;
    wire [31:0] _3786;
    wire [13:0] _3762;
    wire _3763;
    wire _3764;
    wire [31:0] _3868;
    wire [31:0] _3758;
    wire [31:0] _3869;
    wire [31:0] _122;
    reg [31:0] _3756;
    wire [31:0] _3787;
    wire _3788;
    wire [31:0] _3797;
    wire _3798;
    wire [31:0] _3807;
    wire _3808;
    wire [31:0] _3817;
    wire _3818;
    wire [31:0] _3827;
    wire _3828;
    wire [31:0] _3837;
    wire _3838;
    wire [31:0] _3847;
    wire _3848;
    wire [31:0] _3857;
    wire _3858;
    wire [31:0] _3867;
    wire [31:0] _6343;
    wire f_sw_match;
    wire _6345;
    wire _6347;
    wire _6336;
    wire _6337;
    wire _6339;
    wire _6341;
    wire f_sw_last;
    wire _6332;
    wire _124;
    wire _6326;
    wire _6327;
    wire _6328;
    wire _6329;
    wire _6334;
    wire _3752;
    wire [1:0] _6318;
    wire [1:0] _6314;
    wire [1:0] _2675;
    wire _6305;
    wire [1:0] _6307;
    wire _6304;
    wire [1:0] _6309;
    wire _6303;
    wire [1:0] _6311;
    wire [1:0] _6312;
    wire [7:0] _2280;
    wire _2282;
    wire _2273;
    wire [15:0] _2268;
    wire _2269;
    wire _2270;
    wire _2267;
    wire _2271;
    wire _2274;
    wire [3:0] _2264;
    wire _2266;
    wire _2275;
    wire _2262;
    wire _2258;
    wire _2259;
    wire _2256;
    wire _2260;
    wire _2263;
    wire _2254;
    wire [15:0] _2249;
    wire _2250;
    wire _2244;
    wire _2251;
    wire _2242;
    wire _2252;
    wire _2255;
    wire [1:0] _2241;
    reg _2276;
    wire _2240;
    wire _2277;
    wire [15:0] _2225;
    wire _2227;
    wire [16:0] _2220;
    wire [15:0] _2216;
    wire [16:0] _2217;
    wire [16:0] _2218;
    reg [16:0] _2221;
    wire _2222;
    wire _2223;
    wire [15:0] _2212;
    wire _2214;
    wire [16:0] _2205;
    wire [15:0] _2163;
    wire [16:0] _2164;
    wire [16:0] _2206;
    reg [16:0] _2209;
    wire [16:0] _2161;
    wire _2210;
    wire _2211;
    wire _2215;
    wire _2224;
    wire [1:0] _2157;
    reg [15:0] _2158;
    wire _2160;
    wire _2228;
    wire [7:0] _2151;
    wire _2153;
    wire _2154;
    wire _2150;
    wire _2155;
    wire [7:0] _2144;
    wire [7:0] _2142;
    wire [7:0] _2143;
    wire [7:0] _2145;
    wire _2147;
    wire [6:0] _2139;
    wire _2140;
    wire _2141;
    wire _2148;
    wire _2156;
    wire _2229;
    wire _2239;
    wire _2278;
    wire _2279;
    wire _2283;
    wire f_fire3;
    wire [7:0] _1793;
    wire _1795;
    wire _1781;
    wire _1777;
    wire _1778;
    wire _1775;
    wire _1779;
    wire _1782;
    wire [3:0] _1772;
    wire _1774;
    wire _1783;
    wire _1767;
    wire _1763;
    wire _1764;
    wire _1761;
    wire _1765;
    wire _1768;
    wire _1759;
    wire [15:0] _1754;
    wire _1755;
    wire _1749;
    wire _1756;
    wire _1747;
    wire _1757;
    wire _1760;
    wire [1:0] _1746;
    reg _1784;
    wire _1745;
    wire _1785;
    wire [15:0] _1684;
    wire _1686;
    wire [15:0] _1675;
    wire [16:0] _1676;
    wire [16:0] _1677;
    reg [16:0] _1680;
    wire _1681;
    wire _1682;
    wire [15:0] _1671;
    wire _1673;
    wire [16:0] _1664;
    wire [15:0] _1424;
    wire [16:0] _1425;
    wire [16:0] _1665;
    reg [16:0] _1668;
    wire [16:0] _1385;
    wire _1669;
    wire _1670;
    wire _1674;
    wire _1683;
    wire [1:0] _1372;
    reg [15:0] _1382;
    wire _1384;
    wire _1687;
    wire [7:0] _1366;
    wire _1368;
    wire _1369;
    wire _1352;
    wire _1370;
    wire [7:0] _1345;
    wire [7:0] _1343;
    wire [7:0] _1344;
    wire [7:0] _1346;
    wire _1348;
    wire [127:0] _1322;
    wire _6293;
    wire [127:0] _6294;
    wire [2:0] _6285;
    wire [2:0] _6287;
    wire [2:0] _6281;
    wire _6276;
    wire [2:0] _6278;
    wire [7:0] _2666;
    wire _2668;
    wire _2669;
    wire _2664;
    wire _2665;
    wire f_unexp_now;
    wire _3873;
    wire _3874;
    wire _3876;
    wire _3877;
    wire _3872;
    wire _3870;
    wire _3878;
    wire _125;
    reg _2661;
    wire _2662;
    wire [15:0] _6270;
    wire [15:0] _6266;
    wire [15:0] _6267;
    wire _6263;
    wire _6264;
    wire _6265;
    wire [15:0] _6268;
    wire _6260;
    wire _1311;
    wire _1315;
    wire _1309;
    wire _1316;
    wire _1304;
    wire _4062;
    wire _4063;
    wire _4039;
    wire _4064;
    wire [6:0] _127;
    wire [7:0] _2133;
    wire _2135;
    wire _2126;
    wire _2122;
    wire _2123;
    wire _2120;
    wire _2124;
    wire _2127;
    wire [3:0] _2117;
    wire _2119;
    wire _2128;
    wire _2115;
    wire _2111;
    wire _2112;
    wire _2109;
    wire _2113;
    wire _2116;
    wire _2107;
    wire [15:0] _2102;
    wire _2103;
    wire _2097;
    wire _2104;
    wire _2095;
    wire _2105;
    wire _2108;
    wire [1:0] _2094;
    reg _2129;
    wire _2093;
    wire _2130;
    wire [15:0] _2078;
    wire _2080;
    wire [15:0] _2069;
    wire [16:0] _2070;
    wire [16:0] _2071;
    reg [16:0] _2074;
    wire _2075;
    wire _2076;
    wire [15:0] _2065;
    wire _2067;
    wire [16:0] _2058;
    wire [15:0] _2016;
    wire [16:0] _2017;
    wire [16:0] _2059;
    reg [16:0] _2062;
    wire [16:0] _2014;
    wire _2063;
    wire _2064;
    wire _2068;
    wire _2077;
    wire [1:0] _2010;
    reg [15:0] _2011;
    wire _2013;
    wire _2081;
    wire [7:0] _2004;
    wire _2006;
    wire _2007;
    wire _2003;
    wire _2008;
    wire [7:0] _1997;
    wire [7:0] _1995;
    wire [7:0] _1996;
    wire [7:0] _1998;
    wire _2000;
    wire _1993;
    wire _1994;
    wire _2001;
    wire _2009;
    wire _2082;
    wire _2092;
    wire _2131;
    wire _2132;
    wire _2136;
    wire f_fire2;
    wire [1:0] _2289;
    wire _1842;
    wire _1828;
    wire f_valid3;
    wire [7:0] _1832;
    wire _1818;
    wire f_valid2;
    wire [7:0] _1822;
    wire _1808;
    wire f_valid1;
    wire [7:0] _1812;
    wire _1799;
    wire f_valid0;
    wire [7:0] _1802;
    wire [7:0] _1803;
    wire [7:0] _1813;
    wire [7:0] _1823;
    wire [7:0] f_relevant;
    wire [7:0] _1834;
    wire _1836;
    wire _1837;
    wire f_amb_now;
    wire _1839;
    wire _1843;
    wire [7:0] _1791;
    wire [7:0] _3883;
    wire [7:0] _3884;
    wire _3880;
    wire [7:0] _3882;
    wire _3879;
    wire [7:0] _3885;
    wire [7:0] _3887;
    wire [7:0] _128;
    reg [7:0] _1790;
    wire [7:0] f_multi_eff;
    wire [7:0] _1986;
    wire _1988;
    wire _1979;
    wire _1975;
    wire _1976;
    wire _1973;
    wire _1977;
    wire _1980;
    wire [15:0] _1770;
    wire _3892;
    wire _3891;
    wire _3893;
    wire _3890;
    wire _3894;
    wire _3889;
    wire _3895;
    wire [14:0] _3888;
    wire [15:0] _3896;
    wire [15:0] _129;
    reg [15:0] _1771;
    wire [3:0] _1970;
    wire _1972;
    wire _1981;
    wire _1968;
    wire _1964;
    wire _1965;
    wire _1962;
    wire _1966;
    wire _1969;
    wire _1960;
    wire [15:0] _1955;
    wire _1956;
    wire _1950;
    wire _1957;
    wire _1948;
    wire _1958;
    wire _1961;
    wire [1:0] _1947;
    reg _1982;
    wire [1:0] _131;
    wire [1:0] _3897;
    wire [1:0] _132;
    reg [1:0] _1742;
    wire _1744;
    wire _1946;
    wire _1983;
    wire [15:0] _1931;
    wire _1933;
    wire [15:0] _1922;
    wire [16:0] _1923;
    wire [16:0] _1924;
    reg [16:0] _1927;
    wire _1928;
    wire _1929;
    wire [15:0] _1918;
    wire _1920;
    wire [16:0] _1911;
    wire [15:0] _1869;
    wire [16:0] _1870;
    wire [16:0] _1912;
    reg [16:0] _1915;
    wire [16:0] _1867;
    wire _1916;
    wire _1917;
    wire _1921;
    wire _1930;
    wire [15:0] _3920;
    wire [15:0] _3914;
    wire _3910;
    wire _3911;
    wire _3912;
    wire [15:0] _3915;
    wire _3907;
    wire _3908;
    wire [15:0] _3921;
    wire [15:0] _3923;
    wire [15:0] _133;
    reg [15:0] _1381;
    wire _2196;
    wire [2:0] _2198;
    wire _2193;
    wire [2:0] _2195;
    wire _2199;
    wire [2:0] _2200;
    wire _2188;
    wire [2:0] _2190;
    wire _2185;
    wire [2:0] _2187;
    wire _2191;
    wire [2:0] _2192;
    wire _2201;
    wire [2:0] _2202;
    wire _2178;
    wire [2:0] _2180;
    wire _2175;
    wire [2:0] _2177;
    wire _2181;
    wire [2:0] _2182;
    wire _2170;
    wire [2:0] _2172;
    wire [111:0] _2162;
    wire [7:0] _2166;
    wire _2167;
    wire [2:0] _2169;
    wire _2173;
    wire [2:0] _2174;
    wire _2183;
    wire [2:0] _2184;
    wire _2203;
    wire [2:0] _2204;
    reg [2:0] f_adjage3;
    wire _2049;
    wire [2:0] _2051;
    wire _2046;
    wire [2:0] _2048;
    wire _2052;
    wire [2:0] _2053;
    wire _2041;
    wire [2:0] _2043;
    wire _2038;
    wire [2:0] _2040;
    wire _2044;
    wire [2:0] _2045;
    wire _2054;
    wire [2:0] _2055;
    wire _2031;
    wire [2:0] _2033;
    wire _2028;
    wire [2:0] _2030;
    wire _2034;
    wire [2:0] _2035;
    wire _2023;
    wire [2:0] _2025;
    wire [111:0] _2015;
    wire [7:0] _2019;
    wire _2020;
    wire [2:0] _2022;
    wire _2026;
    wire [2:0] _2027;
    wire _2036;
    wire [2:0] _2037;
    wire _2056;
    wire [2:0] _2057;
    reg [2:0] f_adjage2;
    wire _1902;
    wire [2:0] _1904;
    wire _1899;
    wire [2:0] _1901;
    wire _1905;
    wire [2:0] _1906;
    wire _1894;
    wire [2:0] _1896;
    wire _1891;
    wire [2:0] _1893;
    wire _1897;
    wire [2:0] _1898;
    wire _1907;
    wire [2:0] _1908;
    wire _1884;
    wire [2:0] _1886;
    wire _1881;
    wire [2:0] _1883;
    wire _1887;
    wire [2:0] _1888;
    wire _1876;
    wire [2:0] _1878;
    wire [111:0] _1868;
    wire [7:0] _1872;
    wire _1873;
    wire [2:0] _1875;
    wire _1879;
    wire [2:0] _1880;
    wire _1889;
    wire [2:0] _1890;
    wire _1909;
    wire [2:0] _1910;
    reg [2:0] f_adjage1;
    wire [2:0] _1654;
    wire [2:0] _1651;
    wire _3925;
    wire [2:0] _3927;
    wire _3924;
    wire [2:0] _3928;
    wire [2:0] _134;
    reg [2:0] f_tage0;
    wire _1646;
    wire _1647;
    wire _1641;
    wire _1648;
    wire _1649;
    wire [2:0] _1652;
    wire _1638;
    wire _1639;
    wire _1637;
    wire _1640;
    wire [2:0] _1655;
    wire _1634;
    wire _1635;
    wire [2:0] _1656;
    wire _1632;
    wire [2:0] _1657;
    wire [2:0] _1628;
    wire [2:0] _1625;
    wire _3930;
    wire [2:0] _3932;
    wire _3929;
    wire [2:0] _3933;
    wire [2:0] _135;
    reg [2:0] f_tage1;
    wire _1620;
    wire _1621;
    wire _1615;
    wire _1622;
    wire _1623;
    wire [2:0] _1626;
    wire _1612;
    wire _1613;
    wire _1611;
    wire _1614;
    wire [2:0] _1629;
    wire _1608;
    wire _1609;
    wire [2:0] _1630;
    wire _1606;
    wire [2:0] _1631;
    wire _1658;
    wire [2:0] _1659;
    wire [2:0] _1600;
    wire [2:0] _1597;
    wire _3935;
    wire [2:0] _3937;
    wire _3934;
    wire [2:0] _3938;
    wire [2:0] _136;
    reg [2:0] f_tage2;
    wire _1592;
    wire _1593;
    wire _1587;
    wire _1594;
    wire _1595;
    wire [2:0] _1598;
    wire _1584;
    wire _1585;
    wire _1583;
    wire _1586;
    wire [2:0] _1601;
    wire _1580;
    wire _1581;
    wire [2:0] _1602;
    wire _1578;
    wire [2:0] _1603;
    wire [2:0] _1574;
    wire [2:0] _1571;
    wire _3940;
    wire [2:0] _3942;
    wire _3939;
    wire [2:0] _3943;
    wire [2:0] _137;
    reg [2:0] f_tage3;
    wire _1566;
    wire _1567;
    wire _1561;
    wire _1568;
    wire _1569;
    wire [2:0] _1572;
    wire _1558;
    wire _1559;
    wire _1557;
    wire _1560;
    wire [2:0] _1575;
    wire _1554;
    wire _1555;
    wire [2:0] _1576;
    wire _1552;
    wire [2:0] _1577;
    wire _1604;
    wire [2:0] _1605;
    wire _1660;
    wire [2:0] _1661;
    wire [2:0] _1544;
    wire [2:0] _1541;
    wire _3945;
    wire [2:0] _3947;
    wire _3944;
    wire [2:0] _3948;
    wire [2:0] _138;
    reg [2:0] f_tage4;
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
    wire [2:0] _1518;
    wire [2:0] _1515;
    wire _3950;
    wire [2:0] _3952;
    wire _3949;
    wire [2:0] _3953;
    wire [2:0] _139;
    reg [2:0] f_tage5;
    wire _1510;
    wire _1511;
    wire _1505;
    wire _1512;
    wire _1513;
    wire [2:0] _1516;
    wire _1502;
    wire _1503;
    wire _1501;
    wire _1504;
    wire [2:0] _1519;
    wire _1498;
    wire _1499;
    wire [2:0] _1520;
    wire _1496;
    wire [2:0] _1521;
    wire _1548;
    wire [2:0] _1549;
    wire [2:0] _1490;
    wire [2:0] _1487;
    wire _3955;
    wire [2:0] _3957;
    wire _3954;
    wire [2:0] _3958;
    wire [2:0] _140;
    reg [2:0] f_tage6;
    wire _1482;
    wire _1483;
    wire _1477;
    wire _1484;
    wire _1485;
    wire [2:0] _1488;
    wire _1474;
    wire _1475;
    wire _1473;
    wire _1476;
    wire [2:0] _1491;
    wire _1470;
    wire _1471;
    wire [2:0] _1492;
    wire _1468;
    wire [2:0] _1493;
    wire [2:0] _1464;
    wire [2:0] _1461;
    wire _3960;
    wire [2:0] _3962;
    wire _3959;
    wire [2:0] _3963;
    wire [2:0] _141;
    reg [2:0] f_tage7;
    wire _1442;
    wire _1443;
    wire _1437;
    wire _1444;
    wire _1459;
    wire [2:0] _1462;
    wire _1434;
    wire _1435;
    wire _1433;
    wire _1436;
    wire [2:0] _1465;
    wire _1430;
    wire _1431;
    wire [2:0] _1466;
    wire [63:0] _3970;
    wire [63:0] _3969;
    wire [63:0] _3971;
    wire [63:0] _3968;
    wire [127:0] _3972;
    wire _3966;
    wire [127:0] _3967;
    wire [127:0] _3973;
    wire _3964;
    wire [127:0] _3974;
    wire [127:0] _142;
    reg [127:0] _1332;
    wire _1415;
    wire _1416;
    wire [127:0] _1417;
    wire [127:0] _1421;
    wire [1:0] _3975;
    wire _3977;
    wire _3978;
    wire [127:0] _3979;
    wire [127:0] _143;
    reg [127:0] f_shadow1;
    wire _3982;
    wire [127:0] _3983;
    wire [127:0] _3984;
    wire _3980;
    wire [127:0] _3985;
    wire [127:0] _144;
    reg [127:0] _1329;
    wire _1407;
    wire _1408;
    wire [127:0] _1409;
    wire [127:0] _1413;
    wire [1:0] _3986;
    wire _3988;
    wire _3989;
    wire [127:0] _3990;
    wire [127:0] _145;
    reg [127:0] f_shadow2;
    wire _3993;
    wire [127:0] _3994;
    wire [127:0] _3995;
    wire _3991;
    wire [127:0] _3996;
    wire [127:0] _146;
    reg [127:0] _1326;
    wire _1399;
    wire _1400;
    wire [127:0] _1401;
    wire [127:0] _1405;
    wire [1:0] _3997;
    wire _3999;
    wire _4000;
    wire [127:0] _4001;
    wire [127:0] _147;
    reg [127:0] f_shadow3;
    wire [127:0] _1396;
    wire _1390;
    wire _1391;
    wire [127:0] _1392;
    wire [127:0] _1397;
    wire [511:0] _1422;
    wire [111:0] _1423;
    wire [7:0] _1427;
    wire _1428;
    wire [2:0] _1467;
    wire _1494;
    wire [2:0] _1495;
    wire _1550;
    wire [2:0] _1551;
    wire _1662;
    wire [2:0] _1663;
    reg [2:0] f_adjage0;
    reg [2:0] _3917;
    wire [2:0] _3919;
    wire [15:0] _6214;
    wire [15:0] _6211;
    wire _6207;
    wire _6208;
    wire [8:0] _1456;
    wire _1457;
    wire [5:0] _1454;
    wire [5:0] _1453;
    wire _1455;
    wire [8:0] _4002;
    wire [8:0] _4003;
    wire [8:0] _4005;
    wire [8:0] _148;
    reg [8:0] _1449;
    wire [2:0] _1450;
    wire _1452;
    wire [1:0] _1446;
    reg f_tick;
    wire _6209;
    wire [15:0] _6212;
    wire [2:0] _4067;
    wire [2:0] _4068;
    wire [2:0] _4070;
    wire [2:0] _4071;
    wire [2:0] _149;
    reg [2:0] f_pf_got;
    wire [1:0] _6199;
    wire _6201;
    wire _6188;
    wire _5235;
    wire _5236;
    wire _5230;
    wire _5224;
    wire _5225;
    wire _5201;
    wire _5202;
    wire _6184;
    wire _6182;
    wire _4189;
    wire _4184;
    wire _6164;
    wire _6165;
    wire _6166;
    wire [1:0] _6169;
    wire _6157;
    wire _6158;
    wire _6159;
    wire _6160;
    wire [1:0] _6162;
    wire [2:0] _6143;
    wire [2:0] _6140;
    wire _6136;
    wire _6134;
    wire _6135;
    wire _6137;
    wire [2:0] _6141;
    wire _6132;
    wire [2:0] _6144;
    wire _6145;
    wire [2:0] _6126;
    wire _6122;
    wire _6120;
    wire _6121;
    wire _6123;
    wire [2:0] _6127;
    wire _6118;
    wire [2:0] _6129;
    wire _6130;
    wire _6146;
    wire _6147;
    wire _6148;
    wire [5:0] _6113;
    wire _6114;
    wire [5:0] _6111;
    wire _6112;
    wire _6115;
    wire [15:0] _6107;
    wire _6108;
    wire _6105;
    wire _6109;
    wire _6103;
    wire _6104;
    wire _6110;
    wire _6116;
    wire _6149;
    wire [1:0] _6151;
    wire [1:0] _6153;
    wire [1:0] _6099;
    wire _6093;
    wire [1:0] _6095;
    wire [1:0] _6097;
    wire [1:0] _6100;
    wire [1:0] _6102;
    wire _677;
    wire _674;
    wire [13:0] _665;
    wire [15:0] _666;
    wire [14:0] _662;
    wire [15:0] _663;
    wire [15:0] _667;
    wire [14:0] _659;
    wire [15:0] _660;
    wire _657;
    wire [15:0] _668;
    reg [15:0] _671;
    wire _672;
    wire _656;
    wire _673;
    wire _648;
    wire [17:0] _625;
    wire [18:0] _621;
    wire [18:0] _619;
    reg [18:0] _622;
    wire _623;
    wire _624;
    wire [18:0] _626;
    wire [17:0] _617;
    wire _615;
    wire _616;
    wire [18:0] _618;
    wire _627;
    wire [17:0] _612;
    wire _607;
    wire _606;
    wire _608;
    wire [16:0] _602;
    wire _595;
    wire [1:0] _596;
    wire [3:0] _597;
    wire [7:0] _598;
    wire [15:0] _599;
    wire [16:0] _600;
    wire [16:0] _593;
    wire [16:0] _601;
    wire _585;
    wire _6089;
    wire _6086;
    wire _6087;
    wire _6088;
    wire _651;
    wire _652;
    wire [15:0] _592;
    wire [15:0] _6072;
    wire [15:0] _6073;
    wire [15:0] _6074;
    wire [15:0] _6076;
    wire [15:0] _6078;
    wire _4103;
    wire [16:0] _4095;
    reg [16:0] _4098;
    wire [16:0] _4090;
    wire [16:0] _4089;
    wire [16:0] _4091;
    reg [16:0] _4094;
    wire [7:0] _151;
    wire [8:0] _4107;
    wire [7:0] _4109;
    wire [7:0] _4110;
    wire [7:0] _4111;
    wire [7:0] _4113;
    wire [7:0] _152;
    reg [7:0] _4080;
    wire [8:0] _4106;
    wire [8:0] _4108;
    wire _4114;
    wire _4115;
    wire _4116;
    wire _4118;
    wire _153;
    reg g_extra;
    wire [16:0] _4099;
    wire [16:0] _4085;
    wire _4100;
    wire _4083;
    wire _4082;
    wire _4084;
    wire _4101;
    wire _4104;
    wire _4081;
    wire _4105;
    wire [15:0] _6080;
    wire _4076;
    wire _6069;
    wire _6062;
    wire _2413;
    wire _2406;
    wire [2:0] _155;
    wire [2:0] _6051;
    wire [2:0] _6052;
    wire [2:0] _6047;
    wire _6043;
    wire _6041;
    wire _6042;
    wire _6044;
    wire [2:0] _6048;
    wire _6039;
    wire [2:0] _6053;
    wire [2:0] _6054;
    wire [2:0] _6033;
    wire [2:0] _6034;
    wire [2:0] _6029;
    wire _6025;
    wire _6023;
    wire _6024;
    wire _6026;
    wire [2:0] _6030;
    wire _6021;
    wire [2:0] _6035;
    wire [7:0] _4137;
    wire [7:0] _4138;
    wire [7:0] _156;
    reg [7:0] g_lim;
    wire [15:0] _1053;
    wire [15:0] _158;
    wire [3:0] _4129;
    wire [3:0] _160;
    wire _4130;
    wire [3:0] _4131;
    wire [7:0] _4133;
    wire [7:0] _4124;
    wire [7:0] _4134;
    wire [15:0] _4135;
    wire _4136;
    wire _4159;
    wire [5:0] _4145;
    wire _4146;
    wire [9:0] _4141;
    wire _4143;
    wire _4139;
    wire _162;
    wire _4140;
    wire _4144;
    wire _4147;
    wire _4149;
    wire _4150;
    wire _4151;
    wire _4152;
    wire _4153;
    wire _4155;
    wire _4157;
    wire _163;
    reg g_len_cap;
    wire _4160;
    wire _4162;
    wire _164;
    reg g_len_known;
    wire [15:0] _1054;
    wire [15:0] _6013;
    wire [15:0] _6014;
    wire [15:0] _6015;
    wire _5988;
    wire _4991;
    wire _4990;
    wire _4989;
    wire _4988;
    wire _4987;
    wire _4986;
    wire _4985;
    wire _4981;
    wire _4980;
    wire _4979;
    wire _4978;
    wire _4977;
    wire _4976;
    wire _4975;
    wire _4196;
    wire _4198;
    wire _4200;
    wire _165;
    reg _4188;
    wire [7:0] _4204;
    wire [7:0] _166;
    reg [7:0] _4203;
    wire [7:0] _167;
    wire _4968;
    wire _4969;
    wire [7:0] _4970;
    wire _168;
    wire _2411;
    wire [5:0] _5889;
    wire [5:0] _5887;
    wire [5:0] _5890;
    wire [5:0] _1125;
    wire _1126;
    wire _4229;
    wire _4226;
    wire _170;
    wire _4227;
    wire _5883;
    wire _1236;
    wire _1237;
    wire _1230;
    wire [2:0] _1224;
    wire _1219;
    wire g_tx_bit;
    wire _1220;
    wire _1221;
    wire _1222;
    wire [2:0] _1225;
    wire _1227;
    wire _1228;
    wire _1193;
    wire _1229;
    wire _1231;
    reg _1234;
    wire _1186;
    wire [5:0] _1177;
    wire _1178;
    wire _1179;
    wire [9:0] _1173;
    wire _1175;
    wire _1176;
    wire _1180;
    wire _5871;
    wire _5872;
    wire _5873;
    wire [1:0] _5876;
    wire _5864;
    wire _5865;
    wire _5866;
    wire _5867;
    wire [1:0] _5869;
    wire [2:0] _5850;
    wire [2:0] _5847;
    wire _5843;
    wire _5841;
    wire _5842;
    wire _5844;
    wire [2:0] _5848;
    wire _5839;
    wire [2:0] _5851;
    wire _5852;
    wire [2:0] _5833;
    wire _5829;
    wire _5827;
    wire _5828;
    wire _5830;
    wire [2:0] _5834;
    wire _5825;
    wire [2:0] _5836;
    wire _5837;
    wire _5853;
    wire _5854;
    wire _5855;
    wire _5821;
    wire _5819;
    wire _5822;
    wire [15:0] _5814;
    wire _5815;
    wire _5812;
    wire _5816;
    wire _5810;
    wire _5811;
    wire _5817;
    wire _5823;
    wire _5856;
    wire [1:0] _5858;
    wire [1:0] _5860;
    wire [1:0] _5806;
    wire _5800;
    wire [1:0] _5802;
    wire [1:0] _5804;
    wire [1:0] _5807;
    wire _4451;
    wire _4452;
    wire _171;
    reg _4207;
    wire _4464;
    wire _4462;
    wire _4463;
    reg _4465;
    wire _4466;
    wire _4467;
    wire _4459;
    wire _4456;
    wire _4453;
    wire _4454;
    wire _4457;
    wire _4458;
    wire _4460;
    wire _4468;
    wire _4470;
    wire _4472;
    wire _4474;
    wire _4476;
    wire _172;
    reg f_lane1_out;
    wire _968;
    wire _969;
    wire _932;
    wire _929;
    wire [13:0] _920;
    wire [15:0] _921;
    wire [14:0] _917;
    wire [15:0] _918;
    wire [15:0] _922;
    wire [14:0] _914;
    wire [15:0] _915;
    wire _912;
    wire [15:0] _923;
    reg [15:0] _926;
    wire _927;
    wire _911;
    wire _928;
    wire _903;
    wire [17:0] _880;
    wire [18:0] _874;
    reg [18:0] _877;
    wire _878;
    wire _879;
    wire [18:0] _881;
    wire [17:0] _872;
    wire _870;
    wire _871;
    wire [18:0] _873;
    wire _882;
    wire [17:0] _867;
    wire _862;
    wire _861;
    wire _863;
    wire [16:0] _857;
    wire _850;
    wire [1:0] _851;
    wire [3:0] _852;
    wire [7:0] _853;
    wire [15:0] _854;
    wire [16:0] _855;
    wire [16:0] _848;
    wire [16:0] _856;
    wire _841;
    wire _5796;
    wire _5793;
    wire _5794;
    wire _5795;
    wire _906;
    wire _907;
    wire [15:0] _847;
    wire [15:0] _5779;
    wire [15:0] _5780;
    wire [15:0] _5781;
    wire [15:0] _5783;
    wire [15:0] _5785;
    wire _4508;
    wire [16:0] _4500;
    reg [16:0] _4503;
    wire [16:0] _4494;
    wire [16:0] _4496;
    reg [16:0] _4499;
    wire [7:0] _174;
    wire [8:0] _4512;
    wire [7:0] _4514;
    wire [7:0] _4515;
    wire [7:0] _4516;
    wire [7:0] _4518;
    wire [7:0] _175;
    reg [7:0] _4485;
    wire [8:0] _4511;
    wire [8:0] _4513;
    wire _4519;
    wire _4520;
    wire _4521;
    wire _4523;
    wire _176;
    reg g_extra_0;
    wire [16:0] _4504;
    wire [16:0] _4490;
    wire _4505;
    wire _4488;
    wire _4487;
    wire _4489;
    wire _4506;
    wire _4509;
    wire _4486;
    wire _4510;
    wire [15:0] _5787;
    wire _4481;
    wire _5776;
    wire _5769;
    wire _2429;
    wire _2422;
    wire [2:0] _178;
    wire [2:0] _5758;
    wire [2:0] _5759;
    wire [2:0] _5754;
    wire _5750;
    wire _5748;
    wire _5749;
    wire _5751;
    wire [2:0] _5755;
    wire _5746;
    wire [2:0] _5760;
    wire [2:0] _5761;
    wire [2:0] _5740;
    wire [2:0] _5741;
    wire [2:0] _5736;
    wire _5732;
    wire _5730;
    wire _5731;
    wire _5733;
    wire [2:0] _5737;
    wire _5728;
    wire [2:0] _5742;
    wire [7:0] _4542;
    wire [7:0] _4543;
    wire [7:0] _179;
    reg [7:0] g_lim_0;
    wire [15:0] _1169;
    wire [15:0] _181;
    wire [3:0] _4534;
    wire [3:0] _183;
    wire _4535;
    wire [3:0] _4536;
    wire [7:0] _4538;
    wire [5:0] _185;
    wire [7:0] _4529;
    wire [7:0] _4539;
    wire [15:0] _4540;
    wire _4541;
    wire _4564;
    wire [5:0] _4550;
    wire _4551;
    wire [9:0] _4546;
    wire _4548;
    wire _4544;
    wire _187;
    wire _4545;
    wire _4549;
    wire _4552;
    wire _4554;
    wire _4555;
    wire _4556;
    wire _4557;
    wire _4558;
    wire _4560;
    wire _4562;
    wire _188;
    reg g_len_cap_0;
    wire _4565;
    wire _4567;
    wire _189;
    reg g_len_known_0;
    wire [15:0] _1170;
    wire [15:0] _5720;
    wire [15:0] _5721;
    wire [15:0] _5722;
    wire _5695;
    wire _4447;
    wire _4446;
    wire _4445;
    wire _4444;
    wire _4443;
    wire _4442;
    wire _4441;
    wire _4437;
    wire _4436;
    wire _4435;
    wire _4434;
    wire _4433;
    wire _4432;
    wire _4431;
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
    wire _5363;
    wire _5371;
    wire _5362;
    wire _5372;
    wire _5373;
    wire _5357;
    wire [127:0] _191;
    wire [7:0] _5353;
    wire [3:0] _5350;
    wire _5352;
    wire [7:0] _5354;
    wire [7:0] _5348;
    wire [3:0] _5345;
    wire _5347;
    wire [7:0] _5349;
    wire [7:0] _5343;
    wire [3:0] _5341;
    wire [3:0] _5340;
    wire _5342;
    wire [7:0] _5344;
    wire [7:0] _5338;
    wire [3:0] _5336;
    wire [3:0] _5335;
    wire _5337;
    wire [7:0] _5339;
    wire [7:0] _5333;
    wire [3:0] _5331;
    wire [3:0] _5330;
    wire _5332;
    wire [7:0] _5334;
    wire [7:0] _5328;
    wire [3:0] _5326;
    wire [3:0] _5325;
    wire _5327;
    wire [7:0] _5329;
    wire [7:0] _5323;
    wire [3:0] _5321;
    wire [3:0] _5320;
    wire _5322;
    wire [7:0] _5324;
    wire [7:0] _5318;
    wire [3:0] _5316;
    wire [3:0] _5315;
    wire _5317;
    wire [7:0] _5319;
    wire [7:0] _5313;
    wire [3:0] _5310;
    wire _5312;
    wire [7:0] _5314;
    wire [7:0] _5308;
    wire [3:0] _5306;
    wire [3:0] _5305;
    wire _5307;
    wire [7:0] _5309;
    wire [7:0] _5303;
    wire [3:0] _5301;
    wire [3:0] _5300;
    wire _5302;
    wire [7:0] _5304;
    wire [7:0] _5298;
    wire [3:0] _5296;
    wire [3:0] _5295;
    wire _5297;
    wire [7:0] _5299;
    wire [7:0] _5293;
    wire [3:0] _5291;
    wire [3:0] _5290;
    wire _5292;
    wire [7:0] _5294;
    wire [7:0] _5288;
    wire [3:0] _5286;
    wire [3:0] _5285;
    wire _5287;
    wire [7:0] _5289;
    wire [7:0] _5283;
    wire [3:0] _5281;
    wire [3:0] _5280;
    wire _5282;
    wire [7:0] _5284;
    wire [7:0] _193;
    wire [7:0] _4575;
    wire [7:0] _194;
    reg [7:0] _4574;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4579;
    wire [7:0] _196;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4586;
    wire [7:0] _198;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5278;
    wire [7:0] _5277;
    wire [3:0] _5275;
    wire [3:0] _5274;
    wire _5276;
    wire [7:0] _5279;
    wire [127:0] _5355;
    wire [127:0] _5356;
    reg [127:0] _5358[0:511];
    wire [1:0] _5268;
    wire [1:0] _5267;
    wire [1:0] _5269;
    wire [2:0] f_beat;
    wire [1:0] _5271;
    wire [8:0] _5272;
    wire [13:0] _4590;
    wire [13:0] _4588;
    wire [13:0] _4591;
    wire [13:0] _199;
    reg [13:0] f_sw_cnt;
    wire [8:0] _5265;
    wire [8:0] _201;
    wire [1:0] _5261;
    wire [6:0] _4058;
    wire [6:0] _4057;
    wire [6:0] _4059;
    wire _4055;
    wire _4054;
    wire _4056;
    wire [6:0] _4060;
    wire [6:0] _4051;
    wire [6:0] _4050;
    wire [6:0] _4052;
    wire _4048;
    wire _4047;
    wire _4049;
    wire [6:0] _4053;
    wire _2233;
    wire _2232;
    wire _2234;
    wire _2235;
    wire _2236;
    wire [3:0] _2230;
    reg _2237;
    wire _2238;
    wire _4034;
    wire _4035;
    wire [6:0] _1825;
    wire [6:0] _1826;
    wire _4032;
    wire _4033;
    wire _4036;
    wire _4045;
    wire _2086;
    wire _2085;
    wire _2087;
    wire _2088;
    wire _2089;
    wire [3:0] _2083;
    reg _2090;
    wire _2091;
    wire _4027;
    wire _4028;
    wire [6:0] _1815;
    wire [6:0] _1816;
    wire _4025;
    wire _4026;
    wire _4029;
    wire _4043;
    wire _1939;
    wire _1938;
    wire _1940;
    wire _1941;
    wire _1942;
    wire [3:0] _1936;
    reg _1943;
    wire _1944;
    wire _4020;
    wire _4021;
    wire _4018;
    wire _4019;
    wire _4022;
    wire _4041;
    wire _4595;
    wire _4593;
    wire _4596;
    wire _4598;
    wire _4600;
    wire _202;
    reg _1028;
    wire [7:0] _4890;
    wire _4891;
    wire [7:0] _4856;
    wire [7:0] _4857;
    wire [15:0] _4858;
    wire [15:0] _4852;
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
    wire [14:0] _4780;
    wire [15:0] _4781;
    wire [15:0] _4783;
    wire [14:0] _4777;
    wire [15:0] _4778;
    wire [15:0] _4773;
    wire [15:0] _4774;
    wire _4775;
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
    wire [7:0] _4768;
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
    wire [6:0] _4695;
    wire [7:0] _4697;
    wire [7:0] _4699;
    wire [6:0] _4692;
    wire [7:0] _4694;
    reg [7:0] _4688;
    wire _4622;
    wire [7:0] _4689;
    wire [7:0] _4621;
    wire [7:0] _4690;
    wire _4691;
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
    wire [15:0] _4771;
    wire _4615;
    wire [15:0] _4618;
    wire _4862;
    wire [15:0] _4864;
    wire [15:0] _4860;
    wire [15:0] _4865;
    wire [15:0] _203;
    reg [15:0] _465;
    wire _4881;
    wire _4877;
    wire _4875;
    wire _4876;
    wire _4878;
    wire _4873;
    wire _4879;
    wire _4883;
    wire _4885;
    wire _204;
    reg _4613;
    wire [15:0] _4619;
    reg [15:0] _4859;
    wire _4889;
    wire _4887;
    wire _4892;
    wire _4606;
    reg _4609;
    wire _4605;
    wire _4610;
    wire _4893;
    wire [1:0] _4601;
    wire _4603;
    wire _4604;
    wire _4895;
    wire _205;
    reg _1735;
    wire [15:0] _4898;
    wire [15:0] _4899;
    wire [15:0] _4900;
    wire [15:0] _4902;
    wire [15:0] _206;
    reg [15:0] g_sr;
    wire [14:0] _4896;
    wire [15:0] _4897;
    wire [15:0] _4904;
    wire [15:0] _4905;
    wire _4907;
    wire _4903;
    wire _4908;
    wire _4910;
    wire _4911;
    wire _4912;
    wire _4913;
    wire _4915;
    wire _4917;
    wire _207;
    reg _1025;
    wire [2:0] _209;
    wire [1:0] _1729;
    wire _1731;
    wire _1732;
    wire _1736;
    wire [15:0] _211;
    wire [15:0] _213;
    wire [15:0] _4950;
    wire [15:0] _4951;
    wire [15:0] _4952;
    wire _4954;
    wire _4925;
    wire _4926;
    wire _4928;
    wire _4929;
    wire _4930;
    wire _4931;
    wire _4933;
    wire _214;
    reg g_crc_bad;
    wire _4927;
    wire _4944;
    wire _4943;
    wire _4945;
    wire _4946;
    wire _4947;
    wire _4948;
    wire _4949;
    wire _4937;
    wire _4935;
    wire _4934;
    wire _4936;
    wire _4938;
    wire _215;
    reg g_resid_chk;
    wire _4955;
    wire _4957;
    wire _4959;
    wire _216;
    reg _1022;
    wire _5024;
    wire _4995;
    wire _4996;
    wire _217;
    reg _4962;
    wire _5008;
    wire _5006;
    wire _5007;
    reg _5009;
    wire _5010;
    wire _5011;
    wire _5003;
    wire _5000;
    wire _4997;
    wire _4998;
    wire _5001;
    wire _5002;
    wire _5004;
    wire _5012;
    wire _5014;
    wire _5016;
    wire _5018;
    wire _5020;
    wire _218;
    reg f_lane0_out;
    wire _713;
    wire _714;
    wire _707;
    wire _708;
    wire _704;
    wire _220;
    wire _701;
    wire _702;
    wire _703;
    wire _705;
    wire _709;
    wire _710;
    wire _715;
    wire _5022;
    wire _5025;
    wire _5027;
    wire _5029;
    wire _221;
    reg _1038;
    wire [15:0] _5032;
    wire [15:0] _5033;
    wire [15:0] _5034;
    wire [15:0] _5036;
    wire [15:0] _222;
    reg [15:0] g_sr_0;
    wire [14:0] _5030;
    wire [15:0] _5031;
    wire [15:0] _5038;
    wire [15:0] _5039;
    wire _5041;
    wire _5037;
    wire _5042;
    wire _5044;
    wire _5045;
    wire _5046;
    wire _5047;
    wire _5049;
    wire _5051;
    wire _223;
    reg _1035;
    wire [15:0] _225;
    wire [15:0] _227;
    wire [15:0] _5084;
    wire [15:0] _5085;
    wire [15:0] _5086;
    wire _5088;
    wire _5059;
    wire _5060;
    wire _5062;
    wire _5063;
    wire _5064;
    wire _5065;
    wire _5067;
    wire _228;
    reg g_crc_bad_0;
    wire _5061;
    wire _5078;
    wire _5077;
    wire _5079;
    wire _5080;
    wire _5081;
    wire _5082;
    wire _5083;
    wire _5071;
    wire _5069;
    wire _5068;
    wire _5070;
    wire _5072;
    wire _229;
    reg g_resid_chk_0;
    wire _5089;
    wire _5091;
    wire _5093;
    wire _230;
    reg _1032;
    wire [7:0] _232;
    wire [6:0] _1727;
    wire [6:0] _1726;
    wire _1728;
    wire _1724;
    wire _1722;
    wire _1720;
    wire _1718;
    wire _1716;
    wire _1714;
    wire _1712;
    wire _1711;
    wire _1713;
    wire _1715;
    wire _1717;
    wire _1719;
    wire _1721;
    wire _1723;
    wire f_flag6;
    wire [5:0] _5131;
    wire [5:0] _5129;
    wire [5:0] _5132;
    wire [5:0] _5125;
    wire [5:0] _5126;
    wire _5121;
    wire _5115;
    wire _5116;
    wire _5104;
    wire _5103;
    wire _5105;
    wire _5098;
    wire _5099;
    wire _5106;
    wire _5095;
    wire _5094;
    wire _5096;
    wire _5097;
    wire _5108;
    wire _233;
    reg _5102;
    wire _5117;
    wire _5114;
    wire _5118;
    wire _5111;
    wire _5112;
    wire _4868;
    wire _4866;
    wire _4867;
    wire _4869;
    reg _4872;
    wire _5109;
    wire _5110;
    wire _5113;
    wire _5119;
    wire _234;
    wire _5122;
    wire _5120;
    wire _5123;
    wire [5:0] _5134;
    reg [5:0] _5137;
    wire [5:0] f_rx_rc;
    wire _3366;
    wire _3383;
    wire _237;
    wire _3384;
    wire _3369;
    wire _3367;
    wire _5144;
    wire _5140;
    wire _5138;
    wire _5139;
    wire _5141;
    wire _5145;
    wire f_rx_push;
    wire _3368;
    wire _3370;
    wire _5127;
    wire [5:0] _5133;
    wire [5:0] _5146;
    reg [5:0] _5149;
    wire [5:0] f_rx_used;
    wire _1124;
    wire _1708;
    wire [6:0] _5169;
    wire [7:0] _5170;
    wire [3:0] _5165;
    wire [7:0] _5166;
    wire [5:0] _5162;
    wire [7:0] _5163;
    wire [6:0] _5159;
    wire [7:0] _5160;
    wire [1:0] _3646;
    wire _3644;
    wire [1:0] _3647;
    reg [7:0] _5168;
    wire [7:0] _5171;
    wire _5157;
    wire _5156;
    wire _5155;
    wire _5154;
    wire _5153;
    wire _5152;
    wire _5151;
    wire _5150;
    wire [7:0] _5158;
    wire [7:0] _4685;
    reg [7:0] _5172;
    wire [7:0] _5173;
    wire [7:0] _240;
    reg [7:0] f_tx_sr;
    wire _1704;
    wire [7:0] _242;
    wire [7:0] _5186;
    wire [7:0] _244;
    wire _246;
    wire [7:0] _5187;
    wire [7:0] _5184;
    wire [1:0] _5180;
    wire [1:0] _5179;
    wire [1:0] _5181;
    wire [1:0] _5177;
    wire [1:0] _5176;
    wire [1:0] _5175;
    wire [1:0] _5174;
    reg [1:0] _5178;
    wire [1:0] _5182;
    reg [7:0] _5188;
    wire [7:0] _5189;
    wire [7:0] _247;
    reg [7:0] _468;
    wire _1700;
    wire f_tx_head_mark;
    wire _5196;
    wire _5198;
    wire _5193;
    wire _5191;
    wire _5194;
    wire _5195;
    wire _5199;
    wire _248;
    reg f_tx_last;
    wire _1692;
    wire _1691;
    wire _1693;
    wire _1697;
    wire _1698;
    wire [3:0] _1689;
    reg _1737;
    wire _1738;
    wire _4040;
    wire _4042;
    wire _4044;
    wire _4046;
    wire [6:0] _4061;
    wire [6:0] _5200;
    wire [6:0] _249;
    reg [6:0] f_pf_loc;
    wire [8:0] _5262;
    wire [8:0] _5260;
    wire [8:0] _5263;
    wire [8:0] _5264;
    wire [8:0] _5266;
    wire [8:0] _5273;
    wire [127:0] _5359;
    reg [127:0] _5374;
    wire [127:0] _250;
    wire [7:0] _485;
    reg [12:0] _5258;
    wire [12:0] _5255;
    wire [12:0] _5375;
    wire [12:0] _5376;
    wire [12:0] _251;
    reg [12:0] f_pkt_wa0;
    wire [12:0] _5256;
    wire [12:0] _5249;
    wire [12:0] _5377;
    wire [12:0] _5378;
    wire [12:0] _252;
    reg [12:0] f_pkt_wa1;
    wire [12:0] _5250;
    wire _4570;
    wire [12:0] _254;
    wire [13:0] _2490;
    wire _2493;
    wire _2494;
    wire _5382;
    wire _5383;
    wire _255;
    reg _478;
    wire _5389;
    wire _5390;
    wire _257;
    wire _5384;
    wire _258;
    reg _5381;
    wire _5386;
    wire _5367;
    wire _5368;
    wire _5364;
    wire _5365;
    wire _5366;
    wire _5369;
    wire f_pkt_gh;
    wire _5387;
    wire _5391;
    wire _5393;
    wire _5395;
    wire _5397;
    wire _259;
    reg _5229;
    wire _5398;
    wire _260;
    wire _2495;
    wire _2496;
    wire _4568;
    wire _262;
    wire _4569;
    wire _4571;
    wire [12:0] _5399;
    wire [12:0] _263;
    reg [12:0] _5245;
    wire [12:0] _5251;
    wire [12:0] _5257;
    wire [12:0] _5259;
    wire [3:0] _5400;
    wire [3:0] _264;
    reg [3:0] _484;
    reg [7:0] _501;
    wire _5222;
    wire _5223;
    wire _2588;
    wire _2589;
    wire [13:0] _2583;
    wire [12:0] _266;
    wire [13:0] _2582;
    wire [13:0] f_pkt_addr1;
    wire _2585;
    wire _2586;
    wire [12:0] _268;
    wire [12:0] _5413;
    wire [12:0] _5414;
    wire [12:0] _5411;
    wire _5409;
    wire [12:0] _5412;
    wire _2577;
    wire f_pkt_wr1;
    wire _5402;
    wire _5404;
    wire _5406;
    wire _269;
    reg f_pkt_wv1;
    wire _2553;
    wire _2579;
    wire _2548;
    wire f_pkt_push1;
    wire _2580;
    wire f_pkt_acc1;
    wire [12:0] _5415;
    wire [12:0] _5417;
    wire [12:0] _270;
    reg [12:0] _471;
    wire _2581;
    wire _2587;
    wire _2590;
    wire _5219;
    wire _5214;
    wire _2450;
    wire _5425;
    wire _5427;
    wire _271;
    reg _5208;
    wire _5204;
    wire _5205;
    wire _5209;
    wire _5210;
    wire _5215;
    wire _5220;
    wire f_pkt_tx_req1;
    wire _5241;
    wire _5451;
    wire [7:0] _460;
    wire _5431;
    wire [7:0] _273;
    wire _5429;
    wire _5432;
    wire [7:0] _5434;
    wire [7:0] _5435;
    wire [7:0] _274;
    reg [7:0] _462;
    wire [13:0] _2492;
    wire _2612;
    wire _2613;
    wire [13:0] _2607;
    wire [12:0] _276;
    wire [13:0] _2606;
    wire [13:0] f_pkt_addr0;
    wire _2609;
    wire _2610;
    wire [12:0] _278;
    wire [12:0] _5441;
    wire [12:0] _5438;
    wire _5436;
    wire [12:0] _5439;
    wire [12:0] _5442;
    wire [12:0] _5444;
    wire [12:0] _279;
    reg [12:0] _474;
    wire _2605;
    wire _2611;
    wire _2614;
    wire [1:0] _5447;
    wire [1:0] _5449;
    wire [1:0] _280;
    reg [1:0] _2575;
    wire _2601;
    wire _2571;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2599;
    wire _2603;
    wire _2594;
    wire f_pkt_push0;
    wire _2604;
    wire f_pkt_acc0;
    wire _5453;
    wire _5455;
    wire _281;
    reg f_pkt_wv0;
    wire _4192;
    wire _4193;
    wire _5238;
    wire _5239;
    wire _5240;
    wire f_pkt_g1;
    wire _5456;
    wire _5458;
    wire _5460;
    wire _282;
    reg _5218;
    wire [7:0] _5464;
    wire [7:0] _283;
    reg [7:0] _5463;
    wire [7:0] _284;
    wire _4421;
    wire _4422;
    reg [8:0] _4423;
    wire _4415;
    wire _4416;
    reg [8:0] _4417;
    wire _4409;
    wire _4410;
    reg [8:0] _4411;
    wire _4403;
    wire _4404;
    reg [8:0] _4405;
    wire _4397;
    wire _4398;
    reg [8:0] _4399;
    wire _4391;
    wire _4392;
    reg [8:0] _4393;
    wire _4385;
    wire _4386;
    reg [8:0] _4387;
    wire _4379;
    wire _4380;
    reg [8:0] _4381;
    wire _4373;
    wire _4374;
    reg [8:0] _4375;
    wire _4367;
    wire _4368;
    reg [8:0] _4369;
    wire _4361;
    wire _4362;
    reg [8:0] _4363;
    wire _4355;
    wire _4356;
    reg [8:0] _4357;
    wire _4349;
    wire _4350;
    reg [8:0] _4351;
    wire _4343;
    wire _4344;
    reg [8:0] _4345;
    wire _4337;
    wire _4338;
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
    wire [4:0] _5466;
    wire [4:0] _5467;
    wire [4:0] _285;
    reg [4:0] _4233;
    wire _4235;
    wire _4236;
    wire _5474;
    wire [7:0] _5475;
    wire [7:0] _5473;
    wire [7:0] _5476;
    wire [7:0] _286;
    reg [7:0] _5472;
    wire [7:0] _5592;
    wire [7:0] _5484;
    wire [7:0] _5482;
    wire [7:0] _5485;
    wire [7:0] _5486;
    wire [7:0] _287;
    reg [7:0] _5481;
    wire _4675;
    wire [7:0] _4677;
    wire _4673;
    wire [7:0] _4674;
    wire [7:0] _4678;
    wire [1:0] _4668;
    wire [7:0] _4670;
    wire [1:0] _4666;
    wire [7:0] _4667;
    wire [7:0] _4671;
    wire [2:0] _4661;
    wire [7:0] _4663;
    wire [2:0] _4659;
    wire [7:0] _4660;
    wire [7:0] _4664;
    wire [3:0] _4654;
    wire [7:0] _4656;
    wire [3:0] _4652;
    wire [7:0] _4653;
    wire [7:0] _4657;
    wire [4:0] _4647;
    wire [7:0] _4649;
    wire [4:0] _4645;
    wire [7:0] _4646;
    wire [7:0] _4650;
    wire [5:0] _4640;
    wire [7:0] _4642;
    wire [5:0] _4638;
    wire [7:0] _4639;
    wire [7:0] _4643;
    wire [6:0] _4633;
    wire [7:0] _4635;
    wire [6:0] _4631;
    wire [7:0] _4632;
    wire [7:0] _4636;
    wire _5490;
    wire _5492;
    wire _5488;
    wire _5494;
    wire _5495;
    wire _288;
    reg f_rx_msb;
    wire [7:0] _4629;
    wire [3:0] _4624;
    wire [2:0] _4625;
    reg [7:0] _4679;
    wire [3:0] _5554;
    wire [3:0] _5553;
    wire [7:0] _5555;
    wire [1:0] _5551;
    wire [5:0] _5550;
    wire [7:0] _5552;
    wire _5548;
    wire [6:0] _5547;
    wire [7:0] _5549;
    reg [7:0] _5556;
    wire [3:0] _5544;
    wire [3:0] _5543;
    wire [7:0] _5545;
    wire [5:0] _5541;
    wire [1:0] _5540;
    wire [7:0] _5542;
    wire [6:0] _5538;
    reg [7:0] _5535;
    wire [3:0] _5528;
    wire [7:0] _5529;
    wire [5:0] _5524;
    wire [7:0] _5525;
    wire [6:0] _5520;
    wire [7:0] _5521;
    wire _5518;
    wire [7:0] _5522;
    wire _5517;
    wire [7:0] _5526;
    wire _5516;
    wire [7:0] _5530;
    wire [7:0] _5536;
    wire _5537;
    wire [7:0] _5539;
    reg [7:0] _5546;
    reg [7:0] _5557;
    wire [7:0] _5558;
    wire [7:0] _289;
    reg [7:0] f_rx_sr;
    wire [7:0] _4680;
    reg [7:0] f_eng_d;
    wire _5483;
    wire _5587;
    wire _5477;
    wire _5478;
    wire _5585;
    wire [3:0] _5574;
    wire [1:0] _5513;
    wire [4:0] _291;
    wire [2:0] _5510;
    wire [2:0] _5509;
    wire _5511;
    wire [1:0] _5514;
    wire [4:0] _5503;
    wire [4:0] _5502;
    wire [4:0] _5501;
    wire [4:0] _5500;
    wire [4:0] _5499;
    wire [4:0] _5498;
    wire [4:0] _5497;
    wire [39:0] _293;
    wire [4:0] _5496;
    reg [4:0] _5504;
    wire [1:0] _5505;
    wire _5507;
    wire _5508;
    wire [1:0] _5515;
    reg [4:0] _5571;
    wire [4:0] _5566;
    wire [4:0] _5572;
    wire _5573;
    wire [3:0] _5576;
    wire _5562;
    wire [3:0] _5564;
    wire _5560;
    wire [3:0] _5577;
    wire _5559;
    wire [3:0] _5578;
    wire [3:0] _5579;
    wire [3:0] _294;
    reg [3:0] f_rx_n;
    wire _2317;
    wire _2318;
    wire [2:0] _2308;
    wire [2:0] _2307;
    wire [2:0] _2306;
    wire [2:0] _2305;
    reg [2:0] f_w_rx_pin;
    wire _2310;
    wire _2304;
    wire f_partial;
    wire _2312;
    wire _2319;
    wire [1:0] _2297;
    wire [1:0] _2296;
    wire [1:0] _2295;
    wire [1:0] _2294;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2302;
    wire _2303;
    wire _2320;
    reg f_eng_push;
    wire _2329;
    wire _2326;
    wire _2327;
    wire _2325;
    wire _2328;
    wire _2330;
    wire _5588;
    wire _296;
    reg _5582;
    wire _297;
    wire _5583;
    wire _298;
    wire _5590;
    wire _299;
    reg f_eng_wait;
    wire [7:0] _5591;
    wire [7:0] _5593;
    wire [7:0] _5594;
    wire [7:0] _300;
    wire [7:0] _301;
    wire [8:0] _4222;
    wire [7:0] _303;
    wire _305;
    wire [8:0] _4221;
    wire [8:0] _4223;
    reg [8:0] _4237;
    wire [4:0] _5600;
    wire _5597;
    wire _2431;
    wire _2432;
    wire _2433;
    wire _2434;
    wire _2415;
    wire _2416;
    wire _2417;
    wire _2418;
    wire _2435;
    wire _2400;
    wire [1:0] _2394;
    wire [1:0] _2392;
    wire [1:0] _2395;
    wire [1:0] _2390;
    wire [1:0] _2389;
    wire [1:0] _2388;
    wire [1:0] _2387;
    reg [1:0] _2391;
    wire [1:0] f_a_tx_op;
    wire _2398;
    wire _2401;
    wire _5595;
    wire _5596;
    wire _306;
    wire _5598;
    wire [4:0] _5601;
    wire [4:0] _307;
    reg [4:0] _4220;
    reg [8:0] _4424;
    wire [7:0] _4425;
    wire _4216;
    wire _4217;
    wire [7:0] _4426;
    wire _308;
    wire _2427;
    wire _2425;
    wire _2426;
    wire _2428;
    wire [7:0] _4428;
    wire [6:0] _5608;
    wire [7:0] _5609;
    wire [6:0] _5606;
    wire [7:0] _5607;
    wire [7:0] _5610;
    wire [7:0] _5611;
    wire [7:0] _5612;
    wire [7:0] _5613;
    wire [7:0] _5614;
    wire [7:0] _5602;
    wire [7:0] _5603;
    wire [7:0] _5604;
    wire [7:0] _5605;
    wire [7:0] _5615;
    wire [7:0] _309;
    reg [7:0] g_byte;
    wire [7:0] _4429;
    wire _4430;
    wire [7:0] _4438;
    wire _311;
    wire [7:0] _4439;
    wire _4440;
    wire [2:0] _5623;
    wire [2:0] _5624;
    wire [2:0] _5625;
    wire [2:0] _5626;
    wire [2:0] _5627;
    wire [2:0] _5617;
    wire [2:0] _5618;
    wire [2:0] _5619;
    wire [2:0] _5620;
    wire [2:0] _5621;
    wire [2:0] _5628;
    wire [2:0] _5630;
    wire [2:0] _312;
    reg [2:0] g_bitpos;
    reg _4448;
    wire _314;
    wire [31:0] _316;
    wire [30:0] _5683;
    wire [31:0] _5685;
    wire _5676;
    wire _5677;
    wire [31:0] _5679;
    wire [30:0] _5673;
    wire [31:0] _5675;
    wire [31:0] _5680;
    wire [5:0] _318;
    wire [5:0] _5669;
    wire _5670;
    wire _5671;
    wire [9:0] _5664;
    wire _5666;
    wire _5667;
    wire _320;
    wire _5663;
    wire _5668;
    wire _5672;
    wire [31:0] _5681;
    wire [31:0] _5682;
    wire [5:0] _322;
    wire [5:0] _5640;
    wire [5:0] _5641;
    wire [5:0] _5642;
    wire [5:0] _5643;
    wire [5:0] _5634;
    wire [5:0] _5635;
    wire [5:0] _5636;
    wire [5:0] _5637;
    wire [5:0] _5638;
    wire [5:0] _5644;
    wire [5:0] _5645;
    wire [5:0] _5647;
    wire [5:0] _323;
    reg [5:0] g_left;
    wire _1215;
    wire _1216;
    wire _4922;
    wire _4921;
    wire _4923;
    wire _4924;
    wire [31:0] _5686;
    wire _1157;
    wire [31:0] _5687;
    wire [31:0] _5688;
    wire [31:0] _325;
    wire _5654;
    wire _5655;
    wire [31:0] _5657;
    wire [30:0] _5651;
    wire [31:0] _5653;
    wire [31:0] _5658;
    wire [30:0] _5648;
    wire [31:0] _5650;
    wire [31:0] _5659;
    wire [31:0] _5660;
    wire [31:0] _5661;
    wire [31:0] _5662;
    wire [31:0] _5689;
    wire [31:0] _5690;
    wire [31:0] _5692;
    wire [31:0] _326;
    reg [31:0] g_crc;
    wire _4211;
    wire _4212;
    wire _4449;
    wire _4450;
    wire _5693;
    wire _5694;
    wire _5696;
    wire _5698;
    wire _327;
    reg g_last;
    wire _1008;
    wire _1005;
    wire _1009;
    wire _5700;
    wire _5701;
    wire _5702;
    wire _5704;
    wire _328;
    reg g_prev;
    wire _1002;
    wire _5705;
    wire _5706;
    wire _329;
    reg _998;
    wire _994;
    wire _5708;
    wire _5710;
    wire _5712;
    wire _330;
    reg _992;
    wire _988;
    wire _989;
    wire _993;
    wire _995;
    wire _999;
    wire _987;
    wire _1003;
    wire _1010;
    wire _1011;
    wire _1012;
    wire [15:0] _5723;
    wire [15:0] _5714;
    wire [15:0] _5715;
    wire [15:0] _5716;
    wire [15:0] _5717;
    wire [15:0] _5718;
    wire [15:0] _5724;
    wire [15:0] _5726;
    wire [15:0] _331;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1210;
    wire _1217;
    wire [2:0] _5743;
    wire [2:0] _5744;
    wire [2:0] _5762;
    wire [2:0] _5764;
    wire [2:0] _332;
    reg [2:0] g_run;
    wire _984;
    wire [1:0] _334;
    wire _979;
    wire _980;
    wire _985;
    wire _2419;
    wire _2420;
    wire _2423;
    wire _951;
    wire _952;
    reg _948;
    wire _949;
    wire _941;
    wire _940;
    wire _939;
    wire _938;
    wire _937;
    wire _936;
    wire _935;
    wire _934;
    wire [2:0] _336;
    reg _942;
    reg _945;
    wire _950;
    wire _338;
    wire _953;
    wire _1205;
    wire _909;
    wire _910;
    wire _1202;
    wire _1201;
    wire _1203;
    wire _1206;
    wire _1207;
    wire _1208;
    wire _1199;
    wire _1198;
    wire _1200;
    wire _1209;
    wire _2424;
    wire _2430;
    wire _5765;
    wire _5766;
    wire _5767;
    wire _5771;
    wire _5408;
    wire _5773;
    wire _5421;
    wire _5419;
    wire _5422;
    wire _5423;
    wire _5775;
    wire _339;
    reg _5213;
    wire _5777;
    wire _340;
    wire _1194;
    wire _342;
    wire _1195;
    wire _1196;
    wire _1197;
    wire _4478;
    wire _4477;
    wire _4479;
    wire _4480;
    wire _4482;
    wire [15:0] _5788;
    wire [15:0] _5790;
    wire [15:0] _343;
    reg [15:0] g_ph;
    wire _905;
    wire _835;
    wire _834;
    wire _833;
    wire _832;
    wire _831;
    wire _830;
    wire _829;
    wire _828;
    reg _836;
    reg _839;
    wire _840;
    wire _859;
    wire _860;
    wire _908;
    wire [17:0] _899;
    wire _897;
    wire _898;
    wire [18:0] _900;
    wire [17:0] _895;
    wire [14:0] _886;
    wire [15:0] _887;
    reg [15:0] _890;
    wire [18:0] _892;
    wire _893;
    wire _894;
    wire [18:0] _896;
    wire _901;
    wire _5791;
    wire _5792;
    wire _5797;
    wire _5799;
    wire _344;
    reg g_hoff;
    wire _842;
    wire [16:0] _858;
    wire [18:0] _864;
    wire _865;
    wire _866;
    wire [18:0] _868;
    wire [17:0] _823;
    wire [18:0] _816;
    wire [15:0] _346;
    wire [14:0] _809;
    wire [15:0] _810;
    wire [18:0] _811;
    wire [16:0] _812;
    wire [18:0] _814;
    wire [18:0] _817;
    reg [18:0] _820;
    wire _821;
    wire _822;
    wire [18:0] _824;
    wire _869;
    wire _883;
    wire _804;
    wire _805;
    wire _802;
    wire _806;
    wire _884;
    wire _902;
    wire _904;
    wire _930;
    wire _798;
    wire _799;
    wire _796;
    wire _800;
    wire _793;
    reg _790;
    wire _783;
    wire _782;
    wire _781;
    wire _780;
    wire _779;
    wire _778;
    wire _777;
    wire _776;
    wire [2:0] _348;
    reg _784;
    reg _787;
    wire _791;
    wire _792;
    wire _794;
    wire _801;
    wire _933;
    wire _954;
    wire [1:0] _350;
    wire _962;
    wire _963;
    wire _352;
    wire _959;
    wire _354;
    wire _356;
    wire _956;
    wire _957;
    wire _958;
    wire _960;
    wire _964;
    wire _965;
    wire _970;
    wire [1:0] _5809;
    wire [1:0] _5861;
    wire _1192;
    wire [1:0] _5863;
    wire _5632;
    wire [1:0] _5870;
    wire _769;
    wire [1:0] _5877;
    wire _766;
    wire _767;
    wire [1:0] _5879;
    wire [1:0] _357;
    reg [1:0] g_mode;
    wire _774;
    wire _775;
    wire _955;
    wire _1158;
    wire _1172;
    wire _1181;
    wire g_rx_push;
    reg g_push_r;
    wire _1235;
    wire _1238;
    wire _5468;
    wire _5469;
    wire _5881;
    wire _5884;
    wire _358;
    reg _1156;
    wire _1241;
    wire _1240;
    wire _1242;
    wire _1120;
    wire _1121;
    wire _1114;
    wire [2:0] _1108;
    wire _1103;
    wire g_tx_bit_0;
    wire _1104;
    wire _1105;
    wire _1106;
    wire [2:0] _1109;
    wire _1111;
    wire _1112;
    wire _1077;
    wire _1113;
    wire _1115;
    reg _1118;
    wire _1070;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1119;
    wire _1122;
    wire _5142;
    wire _360;
    wire _5143;
    wire _361;
    wire _4228;
    wire _4230;
    wire _5885;
    wire [5:0] _5891;
    reg [5:0] _5894;
    wire [5:0] _362;
    wire f_tx_empty;
    wire _2409;
    wire _2410;
    wire _2412;
    wire [7:0] _4972;
    wire [6:0] _5901;
    wire [7:0] _5902;
    wire [6:0] _5899;
    wire [7:0] _5900;
    wire [7:0] _5903;
    wire [7:0] _5904;
    wire [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _5907;
    wire [7:0] _5895;
    wire [7:0] _5896;
    wire [7:0] _5897;
    wire [7:0] _5898;
    wire [7:0] _5908;
    wire [7:0] _363;
    reg [7:0] g_byte_0;
    wire [7:0] _4973;
    wire _4974;
    wire [7:0] _4982;
    wire _365;
    wire [7:0] _4983;
    wire _4984;
    wire [2:0] _5916;
    wire [5:0] _367;
    wire [5:0] _1061;
    wire _1062;
    wire _1063;
    wire [9:0] _1057;
    wire _1059;
    wire _1060;
    wire _1064;
    wire _1065;
    wire [2:0] _5917;
    wire [2:0] _5918;
    wire [2:0] _5919;
    wire [2:0] _5920;
    wire [2:0] _5910;
    wire [2:0] _5911;
    wire [2:0] _5912;
    wire [2:0] _5913;
    wire [2:0] _5914;
    wire [2:0] _5921;
    wire [2:0] _5923;
    wire [2:0] _368;
    reg [2:0] g_bitpos_0;
    reg _4992;
    wire _370;
    wire [31:0] _372;
    wire [30:0] _5976;
    wire [31:0] _5978;
    wire _5969;
    wire _5970;
    wire [31:0] _5972;
    wire [30:0] _5966;
    wire [31:0] _5968;
    wire [31:0] _5973;
    wire [5:0] _374;
    wire [5:0] _5962;
    wire _5963;
    wire _5964;
    wire [9:0] _5957;
    wire _5959;
    wire _5960;
    wire _376;
    wire _5956;
    wire _5961;
    wire _5965;
    wire [31:0] _5974;
    wire _1042;
    wire _1056;
    wire [31:0] _5975;
    wire [5:0] _378;
    wire [5:0] _5933;
    wire [5:0] _5934;
    wire [5:0] _5935;
    wire [5:0] _5936;
    wire [5:0] _5927;
    wire [5:0] _5928;
    wire [5:0] _5929;
    wire [5:0] _5930;
    wire [5:0] _5931;
    wire [5:0] _5937;
    wire [5:0] _5938;
    wire [5:0] _5940;
    wire [5:0] _379;
    reg [5:0] g_left_0;
    wire _1099;
    wire _1100;
    wire _5056;
    wire _5055;
    wire _5057;
    wire _5058;
    wire [31:0] _5979;
    wire _1041;
    wire [31:0] _5980;
    wire [31:0] _5981;
    wire [31:0] _381;
    wire _5947;
    wire _5948;
    wire [31:0] _5950;
    wire [30:0] _5944;
    wire [31:0] _5946;
    wire [31:0] _5951;
    wire [30:0] _5941;
    wire [31:0] _5943;
    wire [31:0] _5952;
    wire [31:0] _5953;
    wire [31:0] _5954;
    wire [31:0] _5955;
    wire [31:0] _5982;
    wire [31:0] _5983;
    wire [31:0] _5985;
    wire [31:0] _382;
    reg [31:0] g_crc_0;
    wire _4966;
    wire _4967;
    wire _4993;
    wire _4994;
    wire _5986;
    wire _5987;
    wire _5989;
    wire _5991;
    wire _383;
    reg g_last_0;
    wire _753;
    wire _750;
    wire _754;
    wire _5993;
    wire _5994;
    wire _5995;
    wire _5997;
    wire _384;
    reg g_prev_0;
    wire _747;
    wire _5998;
    wire _5999;
    wire _385;
    reg _743;
    wire _739;
    wire _6001;
    wire _6003;
    wire _6005;
    wire _386;
    reg _737;
    wire _733;
    wire _734;
    wire _738;
    wire _740;
    wire _744;
    wire _732;
    wire _748;
    wire _755;
    wire _756;
    wire _757;
    wire [15:0] _6016;
    wire [15:0] _6007;
    wire [15:0] _6008;
    wire [15:0] _6009;
    wire [15:0] _6010;
    wire [15:0] _6011;
    wire [15:0] _6017;
    wire [15:0] _6019;
    wire [15:0] _387;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1094;
    wire _1101;
    wire [2:0] _6036;
    wire [2:0] _6037;
    wire [2:0] _6055;
    wire [2:0] _6057;
    wire [2:0] _388;
    reg [2:0] g_run_0;
    wire _729;
    wire [1:0] _390;
    wire _724;
    wire _725;
    wire _730;
    wire _2403;
    wire _2404;
    wire _2407;
    wire _696;
    wire _697;
    reg _693;
    wire _694;
    wire _686;
    wire _685;
    wire _684;
    wire _683;
    wire _682;
    wire _681;
    wire _680;
    wire _679;
    wire [2:0] _392;
    reg _687;
    reg _690;
    wire _695;
    wire _394;
    wire _698;
    wire _1089;
    wire _654;
    wire _655;
    wire _1086;
    wire _1085;
    wire _1087;
    wire _1090;
    wire _1091;
    wire _1092;
    wire _1083;
    wire _1082;
    wire _1084;
    wire _1093;
    wire _2408;
    wire _2414;
    wire _6058;
    wire _6059;
    wire _6060;
    wire _6064;
    wire _6066;
    wire _6068;
    wire _395;
    reg _4183;
    wire _6070;
    wire _396;
    wire _1078;
    wire _1079;
    wire _1080;
    wire _1081;
    wire _4073;
    wire _4072;
    wire _4074;
    wire _4075;
    wire _4077;
    wire [15:0] _6081;
    wire [15:0] _6083;
    wire [15:0] _397;
    reg [15:0] g_ph_0;
    wire _650;
    wire _579;
    wire _578;
    wire _577;
    wire _576;
    wire _575;
    wire _574;
    wire _573;
    wire [7:0] _399;
    reg [7:0] _571;
    wire _572;
    reg _580;
    reg _583;
    wire _584;
    wire _604;
    wire _605;
    wire _653;
    wire [17:0] _644;
    wire _642;
    wire _643;
    wire [18:0] _645;
    wire [17:0] _640;
    wire [14:0] _631;
    wire [15:0] _632;
    reg [15:0] _635;
    wire gnd;
    wire [18:0] _637;
    wire _638;
    wire _639;
    wire [18:0] _641;
    wire _646;
    wire _6084;
    wire _6085;
    wire _6090;
    wire _6092;
    wire _400;
    reg g_hoff_0;
    wire _586;
    wire [16:0] _603;
    wire [18:0] _609;
    wire _610;
    wire _611;
    wire [18:0] _613;
    wire [17:0] _564;
    wire [18:0] _557;
    wire [15:0] _402;
    wire [14:0] _550;
    wire [15:0] _551;
    wire [18:0] _552;
    wire [16:0] _553;
    wire [18:0] _555;
    wire [18:0] _558;
    reg [18:0] _561;
    wire _562;
    wire _563;
    wire [18:0] _565;
    wire _614;
    wire _628;
    wire _545;
    wire _546;
    wire _543;
    wire _547;
    wire _629;
    wire _647;
    wire _649;
    wire _675;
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
    wire _678;
    wire _408;
    wire _699;
    wire _512;
    wire _513;
    wire _700;
    wire [1:0] _6154;
    wire _1076;
    wire [1:0] _6156;
    wire _5925;
    wire [1:0] _6163;
    wire _507;
    wire [1:0] _6170;
    wire _504;
    wire _505;
    wire [1:0] _6172;
    wire [1:0] _409;
    reg [1:0] g_mode_0;
    wire _537;
    wire _2451;
    wire _4170;
    wire _6178;
    wire _4166;
    wire [2:0] _3638;
    wire [2:0] _3637;
    wire [2:0] _3636;
    wire [2:0] _3635;
    reg [2:0] f_w_tx_pin;
    wire _3631;
    wire _3630;
    wire _3629;
    wire _3628;
    reg _3632;
    wire _6173;
    wire _6174;
    wire [2:0] _6176;
    wire [2:0] _410;
    wire _4164;
    wire _4167;
    wire _4168;
    wire _6180;
    wire _411;
    reg _4178;
    wire _413;
    wire _4174;
    wire _415;
    wire _4175;
    wire _4179;
    wire _4180;
    wire _4185;
    wire _4190;
    wire f_pkt_tx_req0;
    wire _4194;
    wire f_pkt_g0;
    wire _6181;
    wire _6183;
    wire _6185;
    wire _417;
    wire f_spec_we;
    wire _6187;
    wire _418;
    reg _2556;
    wire _4172;
    wire _2568;
    wire _420;
    wire _2567;
    wire f_store_we;
    wire [2:0] _6191;
    wire [2:0] _6192;
    wire [2:0] _6194;
    wire [2:0] _6195;
    wire [2:0] _421;
    reg [2:0] f_pf_n;
    wire _2562;
    wire _2563;
    wire _2558;
    wire _2564;
    wire f_fetch_rd;
    wire _2566;
    wire _2570;
    wire _4171;
    wire _4173;
    wire _5203;
    wire _5226;
    wire _5231;
    wire _5232;
    wire _5233;
    wire _5234;
    wire _5237;
    wire _6189;
    wire _6197;
    wire _6198;
    wire _422;
    reg f_pf_infl;
    wire _6202;
    wire [127:0] _6203;
    wire [127:0] _423;
    reg [127:0] f_shadow0;
    wire [63:0] _2393;
    wire [2:0] _3904;
    wire [2:0] _3903;
    wire [2:0] _3905;
    wire [2:0] _3901;
    wire [2:0] _3900;
    wire [2:0] _3899;
    wire [2:0] _3898;
    reg [2:0] _3902;
    wire [2:0] f_a_rst;
    wire _6204;
    wire _6205;
    wire [15:0] _6215;
    wire [15:0] _6217;
    wire [15:0] _424;
    reg [15:0] _1378;
    wire [1:0] _1863;
    reg [15:0] _1864;
    wire _1866;
    wire _1934;
    wire [1:0] _1361;
    wire [3:0] _1362;
    wire [7:0] _1363;
    wire [111:0] _1824;
    wire [7:0] f_chgmask3;
    wire [111:0] _1814;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6223;
    wire [7:0] _6224;
    wire [7:0] _6225;
    wire [7:0] f_watch;
    wire [7:0] _6220;
    wire [7:0] _6221;
    wire [7:0] _6226;
    wire _426;
    wire _6218;
    wire [7:0] _6227;
    reg [7:0] _6230;
    wire [7:0] f_kept;
    wire [7:0] _1364;
    reg [7:0] _1358;
    wire [7:0] f_chg_now;
    wire _6232;
    wire [7:0] _6234;
    wire _6231;
    wire [7:0] _6235;
    wire [7:0] _6237;
    wire [7:0] _428;
    reg [7:0] f_changed;
    wire [7:0] _1360;
    wire [7:0] f_changed_all;
    wire [7:0] _1857;
    wire _1859;
    wire _1860;
    wire [7:0] f_chgmask1;
    wire _1856;
    wire _1861;
    wire [7:0] _1850;
    wire [7:0] _1848;
    wire [7:0] _430;
    reg [7:0] _516;
    reg [7:0] f_pins_s;
    wire [7:0] _1849;
    wire [7:0] _1851;
    wire _1853;
    wire [111:0] _1804;
    wire [6:0] _1805;
    wire [6:0] _1806;
    wire _1846;
    wire _1847;
    wire _1854;
    wire _1862;
    wire _1935;
    wire _1945;
    wire _1984;
    wire _1985;
    wire _1989;
    wire f_fire1;
    wire [1:0] _2291;
    wire [1:0] f_winner;
    reg [6:0] _6247;
    wire _6248;
    wire _6249;
    wire [6:0] _6250;
    wire [6:0] _432;
    wire [6:0] _6241;
    wire [6:0] _433;
    reg [6:0] _6240;
    wire [1:0] f_policy;
    wire _6244;
    wire [6:0] _6245;
    wire [6:0] _6246;
    wire [6:0] _6251;
    wire _6242;
    wire [6:0] _6252;
    wire [6:0] _6253;
    wire [6:0] _434;
    reg [6:0] _1303;
    wire _4014;
    wire _4015;
    wire _4012;
    wire _4013;
    wire _4016;
    wire _4023;
    wire _4030;
    wire _4037;
    wire _4010;
    wire _4038;
    wire _4065;
    wire _6255;
    wire _4007;
    wire _4008;
    wire _4006;
    wire _4009;
    wire _6257;
    wire _435;
    reg f_pf_on;
    wire vdd;
    wire _437;
    wire _439;
    wire _6258;
    wire _6259;
    wire _440;
    reg _1291;
    wire _442;
    wire _1292;
    wire _1287;
    wire _1288;
    wire _1293;
    wire _1297;
    wire _1305;
    wire _1317;
    wire _1284;
    wire _1285;
    wire f_entry_now;
    wire f_act_en;
    wire _6261;
    wire [15:0] _6271;
    wire [15:0] _6273;
    wire [15:0] _443;
    reg [15:0] f_clk0;
    wire [1:0] _2655;
    reg [15:0] _2656;
    wire [15:0] _2654;
    wire _2657;
    wire [63:0] _1445;
    wire _2652;
    wire _2650;
    wire _2651;
    wire _2653;
    wire _2658;
    wire _2663;
    wire _2671;
    wire f_viol_now;
    wire [2:0] _6279;
    wire [2:0] _6282;
    wire _6275;
    wire [2:0] _6283;
    wire _6274;
    wire [2:0] _6288;
    wire [2:0] _6290;
    wire [2:0] _444;
    reg [2:0] f_beat_r;
    wire _1387;
    wire f_in_fetch;
    wire _1388;
    wire [127:0] _6295;
    wire _6291;
    wire [127:0] _6296;
    wire [127:0] _445;
    reg [127:0] _1323;
    wire [511:0] f_rec;
    wire [111:0] _1334;
    wire [6:0] _1335;
    wire [6:0] _1336;
    wire _1338;
    wire _1339;
    wire _1349;
    wire _1371;
    wire _1688;
    wire _1739;
    wire _1786;
    wire f_in_eval;
    wire _1787;
    wire _1796;
    wire f_fire0;
    wire _1991;
    wire _2138;
    wire _2285;
    wire [1:0] _6315;
    wire _6300;
    wire [1:0] _6302;
    wire _6298;
    wire [1:0] _6316;
    wire _6297;
    wire [1:0] _6319;
    wire _447;
    wire [1:0] _6321;
    wire [1:0] _6323;
    wire [1:0] _448;
    reg [1:0] _1277;
    wire _2455;
    wire _450;
    wire _3751;
    wire _3753;
    wire _6325;
    wire _6335;
    wire _451;
    reg f_sweeping;
    wire _6348;
    wire _452;
    reg f_image_valid;
    wire _454;
    wire _2532;
    wire _2533;
    wire [7:0] _6383;
    wire [7:0] _455;
    reg [7:0] f_pout;
    wire _3676;
    wire [23:0] _457;
    wire [2:0] _3672;
    reg _3683;
    wire [7:0] _3747;
    wire [7:0] _6385;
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
    assign _717 = 3'b000;
    assign _758 = 3'b001;
    assign _759 = _757 ? _758 : _722;
    assign _720 = 3'b100;
    assign _719 = 3'b010;
    assign _721 = f_lane0_out ? _720 : _719;
    assign _722 = _715 ? _721 : _718;
    assign _760 = _700 ? _759 : _722;
    assign _762 = _507 ? _717 : _760;
    assign _764 = _505 ? _717 : _762;
    assign _8 = _764;
    always @(posedge _439) begin
        if (_437)
            _718 <= _717;
        else
            _718 <= _8;
    end
    assign _1039 = { _545,
                     _1032,
                     _1035,
                     _1038,
                     gnd,
                     _718 };
    assign _1014 = _1012 ? _758 : _977;
    assign _976 = f_lane1_out ? _720 : _719;
    assign _977 = _970 ? _976 : _973;
    assign _1015 = _955 ? _1014 : _977;
    assign _1017 = _769 ? _717 : _1015;
    assign _1019 = _767 ? _717 : _1017;
    assign _9 = _1019;
    always @(posedge _439) begin
        if (_437)
            _973 <= _717;
        else
            _973 <= _9;
    end
    assign _1029 = { _804,
                     _1022,
                     _1025,
                     _1028,
                     gnd,
                     _973 };
    assign _1040 = { _1029,
                     _1039 };
    assign _1149 = 8'b00000001;
    assign _1150 = _1144 + _1149;
    assign _1145 = 8'b11111111;
    assign _1146 = _1144 == _1145;
    assign _1147 = ~ _1146;
    assign _1138 = ~ g_rx_push_0;
    assign _1135 = _1109 == _717;
    assign _1136 = ~ _1135;
    assign _1132 = _512 | _545;
    assign _1129 = ~ _1076;
    assign _1130 = _505 & _1129;
    assign _1131 = _1130 & _413;
    assign _1133 = _1131 & _1132;
    assign _1137 = _1133 & _1136;
    assign _1139 = _1137 & _1138;
    assign _1128 = _1122 & _1127;
    assign _1140 = _1128 | _1139;
    assign _1141 = _1140 | _39;
    assign _1148 = _1141 & _1147;
    assign _1151 = _1148 ? _1150 : _1144;
    assign _1153 = _16 ? _480 : _1151;
    assign _11 = _1153;
    always @(posedge _439) begin
        if (_437)
            _1144 <= _480;
        else
            _1144 <= _11;
    end
    assign _1268 = _1262 + _1149;
    assign _1264 = _1262 == _1145;
    assign _1265 = ~ _1264;
    assign _1256 = ~ g_rx_push;
    assign _1253 = _1225 == _717;
    assign _1254 = ~ _1253;
    assign _1250 = _774 | _804;
    assign _1247 = ~ _1192;
    assign _1248 = _767 & _1247;
    assign _1249 = _1248 & _356;
    assign _1251 = _1249 & _1250;
    assign _1255 = _1251 & _1254;
    assign _1257 = _1255 & _1256;
    assign _1127 = _360 ? _1126 : _1124;
    assign _1245 = _1242 & _1127;
    assign _1246 = _1244 | _1245;
    assign _1258 = _1246 | _1257;
    assign _1259 = _1258 | _38;
    assign _1266 = _1259 & _1265;
    assign _1269 = _1266 ? _1268 : _1262;
    assign _1271 = _16 ? _480 : _1269;
    assign _12 = _1271;
    always @(posedge _439) begin
        if (_437)
            _1262 <= _480;
        else
            _1262 <= _12;
    end
    assign _2343 = _2337 + _1149;
    assign _2339 = _2337 == _1145;
    assign _2340 = ~ _2339;
    assign _2333 = _2330 & _1124;
    assign _2334 = _2332 | _2333;
    assign _2341 = _2334 & _2340;
    assign _2344 = _2341 ? _2343 : _2337;
    assign _2346 = _16 ? _480 : _2344;
    assign _13 = _2346;
    always @(posedge _439) begin
        if (_437)
            _2337 <= _480;
        else
            _2337 <= _13;
    end
    assign _2358 = _2352 + _1149;
    assign _2354 = _2352 == _1145;
    assign _2355 = ~ _2354;
    assign _2356 = _2349 & _2355;
    assign _2359 = _2356 ? _2358 : _2352;
    assign _2361 = _16 ? _480 : _2359;
    assign _14 = _2361;
    always @(posedge _439) begin
        if (_437)
            _2352 <= _480;
        else
            _2352 <= _14;
    end
    assign _2382 = _2376 + _1149;
    assign _2378 = _2376 == _1145;
    assign _2379 = ~ _2378;
    assign _2380 = _2373 & _2379;
    assign _2383 = _2380 ? _2382 : _2376;
    assign _16 = host_drop_clear;
    assign _2385 = _16 ? _480 : _2383;
    assign _17 = _2385;
    always @(posedge _439) begin
        if (_437)
            _2376 <= _480;
        else
            _2376 <= _17;
    end
    assign _2386 = { _2376,
                     _2352,
                     _2337,
                     _1262,
                     _1144 };
    assign _2438 = 1'b0;
    assign _2440 = 1'b1;
    assign _2402 = f_act_en & _2401;
    assign _2436 = _2402 & _2435;
    assign _2441 = _2436 ? _2440 : _2439;
    assign _2443 = _31 ? _2438 : _2441;
    assign _19 = _2443;
    always @(posedge _439) begin
        if (_437)
            _2439 <= _2438;
        else
            _2439 <= _19;
    end
    assign _2452 = { _2450,
                     _2451 };
    assign _2525 = _2521 ? _2513 : _2524;
    assign _2527 = _31 ? _717 : _2525;
    assign _24 = _2527;
    always @(posedge _439) begin
        if (_437)
            _2524 <= _717;
        else
            _2524 <= _24;
    end
    assign _2520 = ~ _2519;
    assign _2510 = _2457 ? _758 : _719;
    assign _2506 = 3'b011;
    assign _2507 = _2473 ? _2506 : _720;
    assign _2511 = _2468 ? _2510 : _2507;
    assign _2502 = 3'b101;
    assign _2501 = 3'b110;
    assign _2503 = _2487 ? _2502 : _2501;
    assign _2500 = 3'b111;
    assign _2504 = _2489 ? _2503 : _2500;
    assign _2512 = _2483 ? _2511 : _2504;
    assign _2488 = _170 & _360;
    assign _2484 = _420 | _56;
    assign _2485 = _2484 | _29;
    assign _2486 = _2485 | _262;
    assign _2487 = f_sweeping & _2486;
    assign _2489 = _2487 | _2488;
    assign _2497 = _2489 | _2496;
    assign _2479 = f_image_valid & _2478;
    assign _2480 = ~ _2479;
    assign _2481 = _454 & _2480;
    assign _2471 = _27[1:1];
    assign _2472 = _2471 & _2450;
    assign _27 = host_lane_we;
    assign _2469 = _27[0:0];
    assign _2470 = _2469 & _2451;
    assign _2473 = _2470 | _2472;
    assign _2482 = _2473 | _2481;
    assign _2465 = _2365 | _2464;
    assign _2461 = _56 & _2455;
    assign _2466 = _2461 & _2465;
    assign _2459 = ~ _2455;
    assign _29 = host_cov_re;
    assign _2458 = _56 | _29;
    assign _2460 = _2458 & _2459;
    assign _2467 = _2460 | _2466;
    assign _2456 = ~ _2455;
    assign _2453 = _420 | _417;
    assign _2457 = _2453 & _2456;
    assign _2468 = _2457 | _2467;
    assign _2483 = _2468 | _2482;
    assign _2498 = _2483 | _2497;
    assign _2513 = _2498 ? _2512 : _717;
    assign _2515 = _2513 == _717;
    assign _2516 = ~ _2515;
    assign _2521 = _2516 & _2520;
    assign _2529 = _2521 ? _2440 : _2519;
    assign _31 = host_err_clear;
    assign _2531 = _31 ? _2438 : _2529;
    assign _32 = _2531;
    always @(posedge _439) begin
        if (_437)
            _2519 <= _2438;
        else
            _2519 <= _32;
    end
    assign _2371 = _2367 == _2370;
    assign _2372 = ~ _2371;
    assign _2366 = _2362 & _2365;
    assign _2373 = _2366 & _2372;
    assign _2538 = _2373 ? _2440 : _2536;
    assign _2540 = _2533 ? _2438 : _2538;
    assign _34 = _2540;
    always @(posedge _439) begin
        if (_437)
            _2536 <= _2438;
        else
            _2536 <= _34;
    end
    assign _2349 = _297 & _2348;
    assign _2545 = _2349 ? _2440 : _2543;
    assign _2547 = _2533 ? _2438 : _2545;
    assign _36 = _2547;
    always @(posedge _439) begin
        if (_437)
            _2543 <= _2438;
        else
            _2543 <= _36;
    end
    assign _2592 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2592;
    assign _38 = f_pkt_drop1;
    assign _2616 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2616;
    assign _39 = f_pkt_drop0;
    assign _2623 = _39 | _38;
    assign _2621 = _361 & _1126;
    assign _2331 = ~ _2330;
    assign _2324 = f_eng_wait & f_eng_push;
    assign _2332 = _2324 & _2331;
    assign _1243 = ~ _1242;
    assign _1239 = _1156 & _1238;
    assign _1244 = _1239 & _1243;
    assign _2618 = _1244 | _2332;
    assign _40 = _2618;
    assign _2619 = f_rx_push & _1124;
    assign _2620 = _2619 | _40;
    assign _2622 = _2620 | _2621;
    assign _2624 = _2622 | _2623;
    assign _2629 = _2624 ? _2440 : _2627;
    assign _2631 = _2533 ? _2438 : _2629;
    assign _41 = _2631;
    always @(posedge _439) begin
        if (_437)
            _2627 <= _2438;
        else
            _2627 <= _41;
    end
    assign _2636 = _2393[61:61];
    assign _2635 = _1445[61:61];
    assign _2637 = _1305 ? _2636 : _2635;
    assign _2638 = f_entry_now & _2637;
    assign _2643 = _2638 ? _2440 : _2641;
    assign _45 = host_irq_ack;
    assign _2645 = _45 ? _2438 : _2643;
    assign _2647 = _2533 ? _2438 : _2645;
    assign _46 = _2647;
    always @(posedge _439) begin
        if (_437)
            _2641 <= _2438;
        else
            _2641 <= _46;
    end
    assign _2676 = f_policy == _2675;
    assign _2678 = _2676 ? _2440 : _2634;
    assign _2674 = f_policy == _3584;
    assign _2680 = _2674 ? _2440 : _2678;
    assign _2681 = f_viol_now ? _2680 : _2634;
    assign _2682 = _2285 ? _2634 : _2681;
    assign _2649 = _1277 == _2760;
    assign _2683 = _2649 ? _2682 : _2634;
    assign _2685 = _2533 ? _2438 : _2683;
    assign _47 = _2685;
    always @(posedge _439) begin
        if (_437)
            _2634 <= _2438;
        else
            _2634 <= _47;
    end
    assign _2700 = ~ _2699;
    assign _49 = host_tx_wm;
    assign _2693 = { gnd,
                     _49 };
    assign _2694 = _2693 < _362;
    assign _2695 = ~ _2694;
    assign _51 = host_tx_wm_en;
    assign _2696 = _51 & _2695;
    assign _2688 = 5'b00001;
    assign _2686 = 5'b00000;
    assign _53 = host_rx_wm;
    assign _2687 = _53 == _2686;
    assign _2689 = _2687 ? _2688 : _53;
    assign _2690 = { gnd,
                     _2689 };
    assign _2691 = f_rx_rc < _2690;
    assign _2692 = ~ _2691;
    assign _2697 = _2692 | _2696;
    assign _2701 = _2697 | _2700;
    assign _2702 = _2701 | _2634;
    assign _2703 = _2702 | _2641;
    assign _2805 = ~ f_host_cov_we;
    assign _2804 = ~ _2464;
    assign _2806 = _2804 & _2805;
    assign _2803 = 32'b00000000000000000000000000000000;
    assign _2797 = ~ f_sweeping;
    assign _2795 = ~ _2365;
    assign _2793 = ~ _2464;
    assign _56 = host_cov_we;
    assign _2792 = _56 & _2455;
    assign _2794 = _2792 & _2793;
    assign _2796 = _2794 & _2795;
    assign f_host_cov_we = _2796 & _2797;
    assign _2799 = _2464 | f_host_cov_we;
    assign _2786 = _73[11:0];
    assign _2783 = _2776 < _2773;
    assign _2784 = _2758 & _2783;
    assign _2785 = _2784 ? _2773 : _2776;
    assign _2787 = _2785 < _2786;
    assign _2788 = _2787 ? _2786 : _2785;
    assign _2789 = _2769 ? _2785 : _2788;
    assign _2775 = 12'b000000000000;
    assign _2736 = 12'b111111111111;
    assign _2733 = _2731[11:0];
    assign _2730 = 13'b0000000000000;
    assign _2727 = 10'b0000000000;
    assign _2728 = { _2727,
                     _2724 };
    assign _2729 = _2720 - _2728;
    always @* begin
        case (f_winner)
        0:
            _2704 <= f_adjage0;
        1:
            _2704 <= f_adjage1;
        2:
            _2704 <= f_adjage2;
        default:
            _2704 <= f_adjage3;
        endcase
    end
    assign _57 = _2704;
    always @(posedge _439) begin
        if (_437)
            _2724 <= _717;
        else
            _2724 <= _57;
    end
    assign _2725 = { _2727,
                     _2724 };
    assign _2710 = 13'b1111111111111;
    assign _2709 = _2707[12:0];
    assign _2705 = 16'b0001111111111111;
    assign _2708 = _2705 < _2707;
    assign _2711 = _2708 ? _2710 : _2709;
    assign _58 = _2711;
    always @(posedge _439) begin
        if (_437)
            _2720 <= _2730;
        else
            _2720 <= _58;
    end
    assign _2726 = _2720 < _2725;
    assign _2731 = _2726 ? _2730 : _2729;
    assign _2717 = 13'b0111111111111;
    assign _2732 = _2717 < _2731;
    assign _2735 = _2732 ? _2736 : _2733;
    assign _2712 = 16'b1111111111111111;
    assign _2713 = _2707 == _2712;
    assign _59 = _2713;
    always @(posedge _439) begin
        if (_437)
            _2716 <= _2438;
        else
            _2716 <= _59;
    end
    assign _2737 = _2716 ? _2736 : _2735;
    assign _60 = _2737;
    always @(posedge _439) begin
        if (_437)
            _2776 <= _2775;
        else
            _2776 <= _60;
    end
    assign _2740 = _2707[11:0];
    always @* begin
        case (f_winner)
        0:
            _2706 <= _1372;
        1:
            _2706 <= _1863;
        2:
            _2706 <= _2010;
        default:
            _2706 <= _2157;
        endcase
    end
    always @* begin
        case (_2706)
        0:
            _2707 <= f_clk0;
        1:
            _2707 <= _1378;
        2:
            _2707 <= _1381;
        default:
            _2707 <= _1381;
        endcase
    end
    assign _2738 = 16'b0000111111111111;
    assign _2739 = _2738 < _2707;
    assign _2742 = _2739 ? _2736 : _2740;
    assign _61 = _2742;
    always @(posedge _439) begin
        if (_437)
            _2773 <= _2775;
        else
            _2773 <= _61;
    end
    assign _2777 = _2773 < _2776;
    assign _2778 = _2758 & _2777;
    assign _2779 = _2778 ? _2773 : _2776;
    assign _2770 = _73[23:12];
    assign _2780 = _2770 < _2779;
    assign _2781 = _2780 ? _2770 : _2779;
    assign _2769 = _2753 == _480;
    assign _2782 = _2769 ? _2779 : _2781;
    assign _2765 = _2763[7:0];
    assign _2760 = 2'b10;
    assign _2759 = 2'b01;
    assign _2744 = _2367 == _2370;
    assign _2743 = _2362 & _2365;
    assign _2745 = _2743 & _2744;
    assign _62 = _2745;
    always @(posedge _439) begin
        if (_437)
            _2758 <= _2438;
        else
            _2758 <= _62;
    end
    assign _2761 = _2758 ? _2760 : _2759;
    assign _2755 = 7'b0000000;
    assign _2762 = { _2755,
                     _2761 };
    assign _2753 = _73[31:24];
    assign _2754 = { gnd,
                     _2753 };
    assign _2763 = _2754 + _2762;
    assign _2764 = _2763[8:8];
    assign _2767 = _2764 ? _1145 : _2765;
    assign _2790 = { _2767,
                     _2782,
                     _2789 };
    assign _64 = host_cov_wdata;
    assign _2791 = _2464 ? _2790 : _64;
    always @(posedge _439) begin
        if (_2799)
            _2800[_2752] <= _2791;
    end
    assign _2750 = 9'b000000000;
    assign _65 = _2370;
    always @(posedge _439) begin
        if (_437)
            _2751 <= _2750;
        else
            _2751 <= _65;
    end
    assign _2367 = { _1303,
                     f_winner };
    assign _66 = _2367;
    always @(posedge _439) begin
        if (_437)
            _2370 <= _2750;
        else
            _2370 <= _66;
    end
    assign _68 = host_cov_addr;
    assign _2748 = _2365 ? _2370 : _68;
    assign _2746 = ~ _2365;
    assign _70 = host_cover_en;
    assign _2362 = _2285 & _70;
    assign _2747 = _2362 & _2746;
    assign _71 = _2747;
    always @(posedge _439) begin
        if (_437)
            _2365 <= _2438;
        else
            _2365 <= _71;
    end
    assign _72 = _2365;
    always @(posedge _439) begin
        if (_437)
            _2464 <= _2438;
        else
            _2464 <= _72;
    end
    assign _2752 = _2464 ? _2751 : _2748;
    assign _2801 = _2800[_2752];
    always @(posedge _439) begin
        if (_2806)
            _2807 <= _2801;
    end
    assign _73 = _2807;
    assign _2808 = ~ f_sweeping;
    assign _2809 = _2455 & _2808;
    assign _2811 = _2809 ? _73 : _2803;
    assign _3361 = _2816 == _2500;
    assign _3362 = _2813 & _3361;
    assign _3359 = 56'b00000000000000000000000000000000000000000000000000000000;
    always @(posedge _439) begin
        if (_437)
            _3363 <= _3359;
        else
            if (_3362)
                _3363 <= _94;
    end
    assign _3355 = _2816 == _2501;
    assign _3356 = _2813 & _3355;
    always @(posedge _439) begin
        if (_437)
            _3357 <= _3359;
        else
            if (_3356)
                _3357 <= _94;
    end
    assign _3349 = _2816 == _2502;
    assign _3350 = _2813 & _3349;
    always @(posedge _439) begin
        if (_437)
            _3351 <= _3359;
        else
            if (_3350)
                _3351 <= _94;
    end
    assign _3343 = _2816 == _720;
    assign _3344 = _2813 & _3343;
    always @(posedge _439) begin
        if (_437)
            _3345 <= _3359;
        else
            if (_3344)
                _3345 <= _94;
    end
    assign _3337 = _2816 == _2506;
    assign _3338 = _2813 & _3337;
    always @(posedge _439) begin
        if (_437)
            _3339 <= _3359;
        else
            if (_3338)
                _3339 <= _94;
    end
    assign _3331 = _2816 == _719;
    assign _3332 = _2813 & _3331;
    always @(posedge _439) begin
        if (_437)
            _3333 <= _3359;
        else
            if (_3332)
                _3333 <= _94;
    end
    assign _3325 = _2816 == _758;
    assign _3326 = _2813 & _3325;
    always @(posedge _439) begin
        if (_437)
            _3327 <= _3359;
        else
            if (_3326)
                _3327 <= _94;
    end
    assign _2818 = _2816 + _758;
    assign _2819 = _2813 ? _2818 : _2816;
    assign _76 = _2819;
    always @(posedge _439) begin
        if (_437)
            _2816 <= _717;
        else
            _2816 <= _76;
    end
    assign _3319 = _2816 == _717;
    assign _3320 = _2813 & _3319;
    assign _3290 = _1303[5:0];
    assign _3288 = _3179 - _3284;
    assign _2827 = 29'b11111111111111111111111111111;
    assign _2826 = 29'b00000000000000000000000000000;
    assign _2829 = 29'b00000000000000000000000000001;
    assign _2830 = ts_hi_m1 + _2829;
    assign _2823 = ts_reg[2:0];
    assign _2825 = _2823 == _2500;
    assign _2831 = _2825 ? _2830 : ts_hi_m1;
    assign _77 = _2831;
    always @(posedge _439) begin
        if (_437)
            ts_hi_m1 <= _2827;
        else
            ts_hi_m1 <= _77;
    end
    assign _3286 = ts_reg[31:3];
    assign _2849 = _2836 + _758;
    assign _2845 = _2836 == _2500;
    assign _2846 = ~ _2845;
    assign _2843 = _1790[0:0];
    assign _2847 = _2843 & _2846;
    assign _2850 = _2847 ? _2849 : _2836;
    assign _2840 = _1790[0:0];
    assign _2841 = ~ _2840;
    assign _2838 = f_changed[0:0];
    assign _2837 = f_chg_now[0:0];
    assign _2839 = _2837 & _2838;
    assign _2842 = _2839 & _2841;
    assign _2852 = _2842 ? _758 : _2850;
    assign _2833 = _1277 == _2759;
    assign _2853 = _2833 ? _2852 : _2836;
    assign _78 = _2853;
    always @(posedge _439) begin
        if (_437)
            _2836 <= _717;
        else
            _2836 <= _78;
    end
    assign _3277 = _1790[0:0];
    assign _3279 = _3277 ? _2836 : _717;
    assign _2870 = _2857 + _758;
    assign _2866 = _2857 == _2500;
    assign _2867 = ~ _2866;
    assign _2864 = _1790[1:1];
    assign _2868 = _2864 & _2867;
    assign _2871 = _2868 ? _2870 : _2857;
    assign _2861 = _1790[1:1];
    assign _2862 = ~ _2861;
    assign _2859 = f_changed[1:1];
    assign _2858 = f_chg_now[1:1];
    assign _2860 = _2858 & _2859;
    assign _2863 = _2860 & _2862;
    assign _2873 = _2863 ? _758 : _2871;
    assign _2854 = _1277 == _2759;
    assign _2874 = _2854 ? _2873 : _2857;
    assign _79 = _2874;
    always @(posedge _439) begin
        if (_437)
            _2857 <= _717;
        else
            _2857 <= _79;
    end
    assign _3274 = _1790[1:1];
    assign _3276 = _3274 ? _2857 : _717;
    assign _3280 = _3236 ? _3279 : _3276;
    assign _2891 = _2878 + _758;
    assign _2887 = _2878 == _2500;
    assign _2888 = ~ _2887;
    assign _2885 = _1790[2:2];
    assign _2889 = _2885 & _2888;
    assign _2892 = _2889 ? _2891 : _2878;
    assign _2882 = _1790[2:2];
    assign _2883 = ~ _2882;
    assign _2880 = f_changed[2:2];
    assign _2879 = f_chg_now[2:2];
    assign _2881 = _2879 & _2880;
    assign _2884 = _2881 & _2883;
    assign _2894 = _2884 ? _758 : _2892;
    assign _2875 = _1277 == _2759;
    assign _2895 = _2875 ? _2894 : _2878;
    assign _80 = _2895;
    always @(posedge _439) begin
        if (_437)
            _2878 <= _717;
        else
            _2878 <= _80;
    end
    assign _3270 = _1790[2:2];
    assign _3272 = _3270 ? _2878 : _717;
    assign _2912 = _2899 + _758;
    assign _2908 = _2899 == _2500;
    assign _2909 = ~ _2908;
    assign _2906 = _1790[3:3];
    assign _2910 = _2906 & _2909;
    assign _2913 = _2910 ? _2912 : _2899;
    assign _2903 = _1790[3:3];
    assign _2904 = ~ _2903;
    assign _2901 = f_changed[3:3];
    assign _2900 = f_chg_now[3:3];
    assign _2902 = _2900 & _2901;
    assign _2905 = _2902 & _2904;
    assign _2915 = _2905 ? _758 : _2913;
    assign _2896 = _1277 == _2759;
    assign _2916 = _2896 ? _2915 : _2899;
    assign _81 = _2916;
    always @(posedge _439) begin
        if (_437)
            _2899 <= _717;
        else
            _2899 <= _81;
    end
    assign _3267 = _1790[3:3];
    assign _3269 = _3267 ? _2899 : _717;
    assign _3273 = _3239 ? _3272 : _3269;
    assign _3281 = _3238 ? _3280 : _3273;
    assign _2933 = _2920 + _758;
    assign _2929 = _2920 == _2500;
    assign _2930 = ~ _2929;
    assign _2927 = _1790[4:4];
    assign _2931 = _2927 & _2930;
    assign _2934 = _2931 ? _2933 : _2920;
    assign _2924 = _1790[4:4];
    assign _2925 = ~ _2924;
    assign _2922 = f_changed[4:4];
    assign _2921 = f_chg_now[4:4];
    assign _2923 = _2921 & _2922;
    assign _2926 = _2923 & _2925;
    assign _2936 = _2926 ? _758 : _2934;
    assign _2917 = _1277 == _2759;
    assign _2937 = _2917 ? _2936 : _2920;
    assign _82 = _2937;
    always @(posedge _439) begin
        if (_437)
            _2920 <= _717;
        else
            _2920 <= _82;
    end
    assign _3262 = _1790[4:4];
    assign _3264 = _3262 ? _2920 : _717;
    assign _2954 = _2941 + _758;
    assign _2950 = _2941 == _2500;
    assign _2951 = ~ _2950;
    assign _2948 = _1790[5:5];
    assign _2952 = _2948 & _2951;
    assign _2955 = _2952 ? _2954 : _2941;
    assign _2945 = _1790[5:5];
    assign _2946 = ~ _2945;
    assign _2943 = f_changed[5:5];
    assign _2942 = f_chg_now[5:5];
    assign _2944 = _2942 & _2943;
    assign _2947 = _2944 & _2946;
    assign _2957 = _2947 ? _758 : _2955;
    assign _2938 = _1277 == _2759;
    assign _2958 = _2938 ? _2957 : _2941;
    assign _83 = _2958;
    always @(posedge _439) begin
        if (_437)
            _2941 <= _717;
        else
            _2941 <= _83;
    end
    assign _3259 = _1790[5:5];
    assign _3261 = _3259 ? _2941 : _717;
    assign _3265 = _3243 ? _3264 : _3261;
    assign _2975 = _2962 + _758;
    assign _2971 = _2962 == _2500;
    assign _2972 = ~ _2971;
    assign _2969 = _1790[6:6];
    assign _2973 = _2969 & _2972;
    assign _2976 = _2973 ? _2975 : _2962;
    assign _2966 = _1790[6:6];
    assign _2967 = ~ _2966;
    assign _2964 = f_changed[6:6];
    assign _2963 = f_chg_now[6:6];
    assign _2965 = _2963 & _2964;
    assign _2968 = _2965 & _2967;
    assign _2978 = _2968 ? _758 : _2976;
    assign _2959 = _1277 == _2759;
    assign _2979 = _2959 ? _2978 : _2962;
    assign _84 = _2979;
    always @(posedge _439) begin
        if (_437)
            _2962 <= _717;
        else
            _2962 <= _84;
    end
    assign _3255 = _1790[6:6];
    assign _3257 = _3255 ? _2962 : _717;
    assign _2996 = _2983 + _758;
    assign _2992 = _2983 == _2500;
    assign _2993 = ~ _2992;
    assign _2990 = _1790[7:7];
    assign _2994 = _2990 & _2993;
    assign _2997 = _2994 ? _2996 : _2983;
    assign _2987 = _1790[7:7];
    assign _2988 = ~ _2987;
    assign _2985 = f_changed[7:7];
    assign _2984 = f_chg_now[7:7];
    assign _2986 = _2984 & _2985;
    assign _2989 = _2986 & _2988;
    assign _2999 = _2989 ? _758 : _2997;
    assign _2980 = _1277 == _2759;
    assign _3000 = _2980 ? _2999 : _2983;
    assign _85 = _3000;
    always @(posedge _439) begin
        if (_437)
            _2983 <= _717;
        else
            _2983 <= _85;
    end
    assign _3252 = _1790[7:7];
    assign _3254 = _3252 ? _2983 : _717;
    assign _3258 = _3246 ? _3257 : _3254;
    assign _3266 = _3245 ? _3265 : _3258;
    assign _3282 = _3242 ? _3281 : _3266;
    assign _3247 = _1834[7:7];
    assign _3246 = _1834[6:6];
    assign _3248 = _3246 | _3247;
    assign _3244 = _1834[5:5];
    assign _3243 = _1834[4:4];
    assign _3245 = _3243 | _3244;
    assign _3249 = _3245 | _3248;
    assign _3240 = _1834[3:3];
    assign _3239 = _1834[2:2];
    assign _3241 = _3239 | _3240;
    assign _3237 = _1834[1:1];
    assign _3236 = _1834[0:0];
    assign _3238 = _3236 | _3237;
    assign _3242 = _3238 | _3241;
    assign _3250 = _3242 | _3249;
    assign _3283 = _3250 ? _3282 : _717;
    assign _3018 = _3005 + _758;
    assign _3014 = _3005 == _2500;
    assign _3015 = ~ _3014;
    assign _3012 = f_changed[0:0];
    assign _3016 = _3012 & _3015;
    assign _3019 = _3016 ? _3018 : _3005;
    assign _3009 = f_changed[0:0];
    assign _3010 = ~ _3009;
    assign _3008 = f_chg_now[0:0];
    assign _3011 = _3008 & _3010;
    assign _3021 = _3011 ? _758 : _3019;
    assign _3002 = _1277 == _2760;
    assign _3007 = _3002 ? _717 : _3005;
    assign _3001 = _1277 == _2759;
    assign _3022 = _3001 ? _3021 : _3007;
    assign _86 = _3022;
    always @(posedge _439) begin
        if (_437)
            _3005 <= _717;
        else
            _3005 <= _86;
    end
    assign _3225 = f_watch[0:0];
    assign _3224 = f_changed[0:0];
    assign _3226 = _3224 & _3225;
    assign _3228 = _3226 ? _3005 : _717;
    assign _3040 = _3027 + _758;
    assign _3036 = _3027 == _2500;
    assign _3037 = ~ _3036;
    assign _3034 = f_changed[1:1];
    assign _3038 = _3034 & _3037;
    assign _3041 = _3038 ? _3040 : _3027;
    assign _3031 = f_changed[1:1];
    assign _3032 = ~ _3031;
    assign _3030 = f_chg_now[1:1];
    assign _3033 = _3030 & _3032;
    assign _3043 = _3033 ? _758 : _3041;
    assign _3024 = _1277 == _2760;
    assign _3029 = _3024 ? _717 : _3027;
    assign _3023 = _1277 == _2759;
    assign _3044 = _3023 ? _3043 : _3029;
    assign _87 = _3044;
    always @(posedge _439) begin
        if (_437)
            _3027 <= _717;
        else
            _3027 <= _87;
    end
    assign _3220 = f_watch[1:1];
    assign _3219 = f_changed[1:1];
    assign _3221 = _3219 & _3220;
    assign _3223 = _3221 ? _3027 : _717;
    assign _3229 = _3223 < _3228;
    assign _3230 = _3229 ? _3228 : _3223;
    assign _3062 = _3049 + _758;
    assign _3058 = _3049 == _2500;
    assign _3059 = ~ _3058;
    assign _3056 = f_changed[2:2];
    assign _3060 = _3056 & _3059;
    assign _3063 = _3060 ? _3062 : _3049;
    assign _3053 = f_changed[2:2];
    assign _3054 = ~ _3053;
    assign _3052 = f_chg_now[2:2];
    assign _3055 = _3052 & _3054;
    assign _3065 = _3055 ? _758 : _3063;
    assign _3046 = _1277 == _2760;
    assign _3051 = _3046 ? _717 : _3049;
    assign _3045 = _1277 == _2759;
    assign _3066 = _3045 ? _3065 : _3051;
    assign _88 = _3066;
    always @(posedge _439) begin
        if (_437)
            _3049 <= _717;
        else
            _3049 <= _88;
    end
    assign _3213 = f_watch[2:2];
    assign _3212 = f_changed[2:2];
    assign _3214 = _3212 & _3213;
    assign _3216 = _3214 ? _3049 : _717;
    assign _3084 = _3071 + _758;
    assign _3080 = _3071 == _2500;
    assign _3081 = ~ _3080;
    assign _3078 = f_changed[3:3];
    assign _3082 = _3078 & _3081;
    assign _3085 = _3082 ? _3084 : _3071;
    assign _3075 = f_changed[3:3];
    assign _3076 = ~ _3075;
    assign _3074 = f_chg_now[3:3];
    assign _3077 = _3074 & _3076;
    assign _3087 = _3077 ? _758 : _3085;
    assign _3068 = _1277 == _2760;
    assign _3073 = _3068 ? _717 : _3071;
    assign _3067 = _1277 == _2759;
    assign _3088 = _3067 ? _3087 : _3073;
    assign _89 = _3088;
    always @(posedge _439) begin
        if (_437)
            _3071 <= _717;
        else
            _3071 <= _89;
    end
    assign _3208 = f_watch[3:3];
    assign _3207 = f_changed[3:3];
    assign _3209 = _3207 & _3208;
    assign _3211 = _3209 ? _3071 : _717;
    assign _3217 = _3211 < _3216;
    assign _3218 = _3217 ? _3216 : _3211;
    assign _3231 = _3218 < _3230;
    assign _3232 = _3231 ? _3230 : _3218;
    assign _3106 = _3093 + _758;
    assign _3102 = _3093 == _2500;
    assign _3103 = ~ _3102;
    assign _3100 = f_changed[4:4];
    assign _3104 = _3100 & _3103;
    assign _3107 = _3104 ? _3106 : _3093;
    assign _3097 = f_changed[4:4];
    assign _3098 = ~ _3097;
    assign _3096 = f_chg_now[4:4];
    assign _3099 = _3096 & _3098;
    assign _3109 = _3099 ? _758 : _3107;
    assign _3090 = _1277 == _2760;
    assign _3095 = _3090 ? _717 : _3093;
    assign _3089 = _1277 == _2759;
    assign _3110 = _3089 ? _3109 : _3095;
    assign _90 = _3110;
    always @(posedge _439) begin
        if (_437)
            _3093 <= _717;
        else
            _3093 <= _90;
    end
    assign _3199 = f_watch[4:4];
    assign _3198 = f_changed[4:4];
    assign _3200 = _3198 & _3199;
    assign _3202 = _3200 ? _3093 : _717;
    assign _3128 = _3115 + _758;
    assign _3124 = _3115 == _2500;
    assign _3125 = ~ _3124;
    assign _3122 = f_changed[5:5];
    assign _3126 = _3122 & _3125;
    assign _3129 = _3126 ? _3128 : _3115;
    assign _3119 = f_changed[5:5];
    assign _3120 = ~ _3119;
    assign _3118 = f_chg_now[5:5];
    assign _3121 = _3118 & _3120;
    assign _3131 = _3121 ? _758 : _3129;
    assign _3112 = _1277 == _2760;
    assign _3117 = _3112 ? _717 : _3115;
    assign _3111 = _1277 == _2759;
    assign _3132 = _3111 ? _3131 : _3117;
    assign _91 = _3132;
    always @(posedge _439) begin
        if (_437)
            _3115 <= _717;
        else
            _3115 <= _91;
    end
    assign _3194 = f_watch[5:5];
    assign _3193 = f_changed[5:5];
    assign _3195 = _3193 & _3194;
    assign _3197 = _3195 ? _3115 : _717;
    assign _3203 = _3197 < _3202;
    assign _3204 = _3203 ? _3202 : _3197;
    assign _3150 = _3137 + _758;
    assign _3146 = _3137 == _2500;
    assign _3147 = ~ _3146;
    assign _3144 = f_changed[6:6];
    assign _3148 = _3144 & _3147;
    assign _3151 = _3148 ? _3150 : _3137;
    assign _3141 = f_changed[6:6];
    assign _3142 = ~ _3141;
    assign _3140 = f_chg_now[6:6];
    assign _3143 = _3140 & _3142;
    assign _3153 = _3143 ? _758 : _3151;
    assign _3134 = _1277 == _2760;
    assign _3139 = _3134 ? _717 : _3137;
    assign _3133 = _1277 == _2759;
    assign _3154 = _3133 ? _3153 : _3139;
    assign _92 = _3154;
    always @(posedge _439) begin
        if (_437)
            _3137 <= _717;
        else
            _3137 <= _92;
    end
    assign _3187 = f_watch[6:6];
    assign _3186 = f_changed[6:6];
    assign _3188 = _3186 & _3187;
    assign _3190 = _3188 ? _3137 : _717;
    assign _3172 = _3159 + _758;
    assign _3168 = _3159 == _2500;
    assign _3169 = ~ _3168;
    assign _3166 = f_changed[7:7];
    assign _3170 = _3166 & _3169;
    assign _3173 = _3170 ? _3172 : _3159;
    assign _3163 = f_changed[7:7];
    assign _3164 = ~ _3163;
    assign _3162 = f_chg_now[7:7];
    assign _3165 = _3162 & _3164;
    assign _3175 = _3165 ? _758 : _3173;
    assign _3156 = _1277 == _2760;
    assign _3161 = _3156 ? _717 : _3159;
    assign _3155 = _1277 == _2759;
    assign _3176 = _3155 ? _3175 : _3161;
    assign _93 = _3176;
    always @(posedge _439) begin
        if (_437)
            _3159 <= _717;
        else
            _3159 <= _93;
    end
    assign _3182 = f_watch[7:7];
    assign _3181 = f_changed[7:7];
    assign _3183 = _3181 & _3182;
    assign _3185 = _3183 ? _3159 : _717;
    assign _3191 = _3185 < _3190;
    assign _3192 = _3191 ? _3190 : _3185;
    assign _3205 = _3192 < _3204;
    assign _3206 = _3205 ? _3204 : _3192;
    assign _3233 = _3206 < _3232;
    assign _3234 = _3233 ? _3232 : _3206;
    assign _3235 = f_unexp_now ? _3234 : _717;
    assign _3284 = f_amb_now ? _3283 : _3235;
    assign _3179 = ts_reg[2:0];
    assign _3285 = _3179 < _3284;
    assign _3287 = _3285 ? ts_hi_m1 : _3286;
    assign _3289 = { _3287,
                     _3288 };
    assign _3178 = _1303[6:6];
    assign _3294 = { _2755,
                     _3178,
                     _3289,
                     _3290,
                     _3293,
                     f_pins_s };
    always @(posedge _439) begin
        if (_437)
            _3297 <= _3359;
        else
            _3297 <= _3294;
    end
    assign _94 = _3297;
    always @(posedge _439) begin
        if (_437)
            _3321 <= _3359;
        else
            if (_3320)
                _3321 <= _94;
    end
    assign _3314 = _3312 + _758;
    assign _2698 = 4'b0000;
    assign _3303 = 4'b0001;
    assign _3304 = _95 + _3303;
    assign _3302 = _95 - _3303;
    assign _3305 = _2813 ? _3304 : _3302;
    assign _2347 = 4'b1000;
    assign _2348 = _95 == _2347;
    assign _2812 = ~ _2348;
    assign _2813 = _297 & _2812;
    assign _3300 = _2813 ^ _3299;
    assign _3306 = _3300 ? _3305 : _95;
    always @(posedge _439) begin
        if (_437)
            _3309 <= _2698;
        else
            _3309 <= _3306;
    end
    assign _95 = _3309;
    assign _2699 = _95 == _2698;
    assign _3298 = ~ _2699;
    assign _97 = host_vlog_pop;
    assign _3299 = _97 & _3298;
    assign _3315 = _3299 ? _3314 : _3312;
    assign _98 = _3315;
    always @(posedge _439) begin
        if (_437)
            _3312 <= _717;
        else
            _3312 <= _98;
    end
    always @* begin
        case (_3312)
        0:
            _3364 <= _3321;
        1:
            _3364 <= _3327;
        2:
            _3364 <= _3333;
        3:
            _3364 <= _3339;
        4:
            _3364 <= _3345;
        5:
            _3364 <= _3351;
        6:
            _3364 <= _3357;
        default:
            _3364 <= _3363;
        endcase
    end
    assign _3576 = 5'b11111;
    assign _3577 = _101 == _3576;
    assign _3578 = _3370 & _3577;
    always @(posedge _439) begin
        if (_437)
            _3579 <= _480;
        else
            if (_3578)
                _3579 <= _300;
    end
    assign _3570 = 5'b11110;
    assign _3571 = _101 == _3570;
    assign _3572 = _3370 & _3571;
    always @(posedge _439) begin
        if (_437)
            _3573 <= _480;
        else
            if (_3572)
                _3573 <= _300;
    end
    assign _3564 = 5'b11101;
    assign _3565 = _101 == _3564;
    assign _3566 = _3370 & _3565;
    always @(posedge _439) begin
        if (_437)
            _3567 <= _480;
        else
            if (_3566)
                _3567 <= _300;
    end
    assign _3558 = 5'b11100;
    assign _3559 = _101 == _3558;
    assign _3560 = _3370 & _3559;
    always @(posedge _439) begin
        if (_437)
            _3561 <= _480;
        else
            if (_3560)
                _3561 <= _300;
    end
    assign _3552 = 5'b11011;
    assign _3553 = _101 == _3552;
    assign _3554 = _3370 & _3553;
    always @(posedge _439) begin
        if (_437)
            _3555 <= _480;
        else
            if (_3554)
                _3555 <= _300;
    end
    assign _3546 = 5'b11010;
    assign _3547 = _101 == _3546;
    assign _3548 = _3370 & _3547;
    always @(posedge _439) begin
        if (_437)
            _3549 <= _480;
        else
            if (_3548)
                _3549 <= _300;
    end
    assign _3540 = 5'b11001;
    assign _3541 = _101 == _3540;
    assign _3542 = _3370 & _3541;
    always @(posedge _439) begin
        if (_437)
            _3543 <= _480;
        else
            if (_3542)
                _3543 <= _300;
    end
    assign _3534 = 5'b11000;
    assign _3535 = _101 == _3534;
    assign _3536 = _3370 & _3535;
    always @(posedge _439) begin
        if (_437)
            _3537 <= _480;
        else
            if (_3536)
                _3537 <= _300;
    end
    assign _3528 = 5'b10111;
    assign _3529 = _101 == _3528;
    assign _3530 = _3370 & _3529;
    always @(posedge _439) begin
        if (_437)
            _3531 <= _480;
        else
            if (_3530)
                _3531 <= _300;
    end
    assign _3522 = 5'b10110;
    assign _3523 = _101 == _3522;
    assign _3524 = _3370 & _3523;
    always @(posedge _439) begin
        if (_437)
            _3525 <= _480;
        else
            if (_3524)
                _3525 <= _300;
    end
    assign _3516 = 5'b10101;
    assign _3517 = _101 == _3516;
    assign _3518 = _3370 & _3517;
    always @(posedge _439) begin
        if (_437)
            _3519 <= _480;
        else
            if (_3518)
                _3519 <= _300;
    end
    assign _3510 = 5'b10100;
    assign _3511 = _101 == _3510;
    assign _3512 = _3370 & _3511;
    always @(posedge _439) begin
        if (_437)
            _3513 <= _480;
        else
            if (_3512)
                _3513 <= _300;
    end
    assign _3504 = 5'b10011;
    assign _3505 = _101 == _3504;
    assign _3506 = _3370 & _3505;
    always @(posedge _439) begin
        if (_437)
            _3507 <= _480;
        else
            if (_3506)
                _3507 <= _300;
    end
    assign _3498 = 5'b10010;
    assign _3499 = _101 == _3498;
    assign _3500 = _3370 & _3499;
    always @(posedge _439) begin
        if (_437)
            _3501 <= _480;
        else
            if (_3500)
                _3501 <= _300;
    end
    assign _3492 = 5'b10001;
    assign _3493 = _101 == _3492;
    assign _3494 = _3370 & _3493;
    always @(posedge _439) begin
        if (_437)
            _3495 <= _480;
        else
            if (_3494)
                _3495 <= _300;
    end
    assign _3486 = 5'b10000;
    assign _3487 = _101 == _3486;
    assign _3488 = _3370 & _3487;
    always @(posedge _439) begin
        if (_437)
            _3489 <= _480;
        else
            if (_3488)
                _3489 <= _300;
    end
    assign _3480 = 5'b01111;
    assign _3481 = _101 == _3480;
    assign _3482 = _3370 & _3481;
    always @(posedge _439) begin
        if (_437)
            _3483 <= _480;
        else
            if (_3482)
                _3483 <= _300;
    end
    assign _3474 = 5'b01110;
    assign _3475 = _101 == _3474;
    assign _3476 = _3370 & _3475;
    always @(posedge _439) begin
        if (_437)
            _3477 <= _480;
        else
            if (_3476)
                _3477 <= _300;
    end
    assign _3468 = 5'b01101;
    assign _3469 = _101 == _3468;
    assign _3470 = _3370 & _3469;
    always @(posedge _439) begin
        if (_437)
            _3471 <= _480;
        else
            if (_3470)
                _3471 <= _300;
    end
    assign _3462 = 5'b01100;
    assign _3463 = _101 == _3462;
    assign _3464 = _3370 & _3463;
    always @(posedge _439) begin
        if (_437)
            _3465 <= _480;
        else
            if (_3464)
                _3465 <= _300;
    end
    assign _3456 = 5'b01011;
    assign _3457 = _101 == _3456;
    assign _3458 = _3370 & _3457;
    always @(posedge _439) begin
        if (_437)
            _3459 <= _480;
        else
            if (_3458)
                _3459 <= _300;
    end
    assign _3450 = 5'b01010;
    assign _3451 = _101 == _3450;
    assign _3452 = _3370 & _3451;
    always @(posedge _439) begin
        if (_437)
            _3453 <= _480;
        else
            if (_3452)
                _3453 <= _300;
    end
    assign _3444 = 5'b01001;
    assign _3445 = _101 == _3444;
    assign _3446 = _3370 & _3445;
    always @(posedge _439) begin
        if (_437)
            _3447 <= _480;
        else
            if (_3446)
                _3447 <= _300;
    end
    assign _3438 = 5'b01000;
    assign _3439 = _101 == _3438;
    assign _3440 = _3370 & _3439;
    always @(posedge _439) begin
        if (_437)
            _3441 <= _480;
        else
            if (_3440)
                _3441 <= _300;
    end
    assign _3432 = 5'b00111;
    assign _3433 = _101 == _3432;
    assign _3434 = _3370 & _3433;
    always @(posedge _439) begin
        if (_437)
            _3435 <= _480;
        else
            if (_3434)
                _3435 <= _300;
    end
    assign _3426 = 5'b00110;
    assign _3427 = _101 == _3426;
    assign _3428 = _3370 & _3427;
    always @(posedge _439) begin
        if (_437)
            _3429 <= _480;
        else
            if (_3428)
                _3429 <= _300;
    end
    assign _3420 = 5'b00101;
    assign _3421 = _101 == _3420;
    assign _3422 = _3370 & _3421;
    always @(posedge _439) begin
        if (_437)
            _3423 <= _480;
        else
            if (_3422)
                _3423 <= _300;
    end
    assign _3414 = 5'b00100;
    assign _3415 = _101 == _3414;
    assign _3416 = _3370 & _3415;
    always @(posedge _439) begin
        if (_437)
            _3417 <= _480;
        else
            if (_3416)
                _3417 <= _300;
    end
    assign _3408 = 5'b00011;
    assign _3409 = _101 == _3408;
    assign _3410 = _3370 & _3409;
    always @(posedge _439) begin
        if (_437)
            _3411 <= _480;
        else
            if (_3410)
                _3411 <= _300;
    end
    assign _3402 = 5'b00010;
    assign _3403 = _101 == _3402;
    assign _3404 = _3370 & _3403;
    always @(posedge _439) begin
        if (_437)
            _3405 <= _480;
        else
            if (_3404)
                _3405 <= _300;
    end
    assign _3397 = _101 == _2688;
    assign _3398 = _3370 & _3397;
    always @(posedge _439) begin
        if (_437)
            _3399 <= _480;
        else
            if (_3398)
                _3399 <= _300;
    end
    assign _3377 = f_rx_rc[4:0];
    assign _3378 = _3376 + _3377;
    assign _3372 = _101 + _2688;
    assign _3373 = _3370 ? _3372 : _101;
    assign _3379 = _298 ? _3378 : _3373;
    always @(posedge _439) begin
        if (_437)
            _3382 <= _2686;
        else
            _3382 <= _3379;
    end
    assign _101 = _3382;
    assign _3391 = _101 == _2686;
    assign _3392 = _3370 & _3391;
    always @(posedge _439) begin
        if (_437)
            _3393 <= _480;
        else
            if (_3392)
                _3393 <= _300;
    end
    assign _3386 = _3376 + _2688;
    assign _3387 = _3384 ? _3386 : _3376;
    assign _102 = _3387;
    always @(posedge _439) begin
        if (_437)
            _3376 <= _2686;
        else
            _3376 <= _102;
    end
    always @* begin
        case (_3376)
        0:
            _3580 <= _3393;
        1:
            _3580 <= _3399;
        2:
            _3580 <= _3405;
        3:
            _3580 <= _3411;
        4:
            _3580 <= _3417;
        5:
            _3580 <= _3423;
        6:
            _3580 <= _3429;
        7:
            _3580 <= _3435;
        8:
            _3580 <= _3441;
        9:
            _3580 <= _3447;
        10:
            _3580 <= _3453;
        11:
            _3580 <= _3459;
        12:
            _3580 <= _3465;
        13:
            _3580 <= _3471;
        14:
            _3580 <= _3477;
        15:
            _3580 <= _3483;
        16:
            _3580 <= _3489;
        17:
            _3580 <= _3495;
        18:
            _3580 <= _3501;
        19:
            _3580 <= _3507;
        20:
            _3580 <= _3513;
        21:
            _3580 <= _3519;
        22:
            _3580 <= _3525;
        23:
            _3580 <= _3531;
        24:
            _3580 <= _3537;
        25:
            _3580 <= _3543;
        26:
            _3580 <= _3549;
        27:
            _3580 <= _3555;
        28:
            _3580 <= _3561;
        29:
            _3580 <= _3567;
        30:
            _3580 <= _3573;
        default:
            _3580 <= _3579;
        endcase
    end
    assign _3581 = 32'b00000000000000000000000000000001;
    assign _3582 = ts_reg + _3581;
    assign _106 = _3582;
    always @(posedge _439) begin
        if (_437)
            ts_reg <= _2803;
        else
            ts_reg <= _106;
    end
    assign _3584 = 2'b00;
    assign _3291 = { _2663,
                     f_unexp_now };
    assign _3293 = f_amb_now ? _3584 : _3291;
    always @(posedge _439) begin
        if (_437)
            _3585 <= _3584;
        else
            _3585 <= _3293;
    end
    always @(posedge _439) begin
        if (_437)
            _3588 <= _2438;
        else
            _3588 <= f_viol_now;
    end
    always @(posedge _439) begin
        if (_437)
            _3591 <= _3584;
        else
            _3591 <= f_winner;
    end
    always @(posedge _439) begin
        if (_437)
            _3594 <= _2438;
        else
            _3594 <= _2285;
    end
    assign _3595 = _1445[60:60];
    assign _3596 = f_in_eval & _3595;
    assign _3597 = ~ _2455;
    assign _3748 = _119 & _3747;
    assign _3749 = ~ _3748;
    assign _3622 = _2393[23:16];
    assign _3621 = _1445[23:16];
    assign _3623 = _1305 ? _3622 : _3621;
    assign _3619 = _1824[86:79];
    assign _3618 = _1814[86:79];
    assign _3617 = _1804[86:79];
    assign _3616 = _1334[86:79];
    always @* begin
        case (f_winner)
        0:
            _3620 <= _3616;
        1:
            _3620 <= _3617;
        2:
            _3620 <= _3618;
        default:
            _3620 <= _3619;
        endcase
    end
    assign _3624 = f_entry_now ? _3623 : _3620;
    assign _3625 = _3624 & f_a_mask;
    assign _3614 = ~ f_a_mask;
    assign _3615 = f_poe & _3614;
    assign _3626 = _3615 | _3625;
    assign _3666 = _3626 | _3665;
    assign _3667 = _3601 ? _3666 : f_poe;
    assign _3669 = _447 ? _480 : _3667;
    assign _3671 = _2533 ? _480 : _3669;
    assign _116 = _3671;
    always @(posedge _439) begin
        if (_437)
            f_poe <= _480;
        else
            f_poe <= _116;
    end
    assign _3750 = f_poe & _3749;
    assign _119 = host_open_drain;
    assign _6384 = ~ _119;
    assign _3745 = f_lane1_out & _3739;
    assign _3744 = ~ f_lane1_out;
    assign _3742 = ~ f_lane0_out;
    assign _3743 = _3742 & _3739;
    assign _3741 = f_lane0_out & _3739;
    assign _3740 = ~ f_lane0_out;
    assign _3739 = f_pout[0:0];
    assign _3738 = _457[2:0];
    always @* begin
        case (_3738)
        0:
            _3746 <= _3739;
        1:
            _3746 <= f_lane0_out;
        2:
            _3746 <= _3740;
        3:
            _3746 <= _3741;
        4:
            _3746 <= _3743;
        5:
            _3746 <= f_lane1_out;
        6:
            _3746 <= _3744;
        default:
            _3746 <= _3745;
        endcase
    end
    assign _3736 = f_lane1_out & _3730;
    assign _3735 = ~ f_lane1_out;
    assign _3733 = ~ f_lane0_out;
    assign _3734 = _3733 & _3730;
    assign _3732 = f_lane0_out & _3730;
    assign _3731 = ~ f_lane0_out;
    assign _3730 = f_pout[1:1];
    assign _3729 = _457[5:3];
    always @* begin
        case (_3729)
        0:
            _3737 <= _3730;
        1:
            _3737 <= f_lane0_out;
        2:
            _3737 <= _3731;
        3:
            _3737 <= _3732;
        4:
            _3737 <= _3734;
        5:
            _3737 <= f_lane1_out;
        6:
            _3737 <= _3735;
        default:
            _3737 <= _3736;
        endcase
    end
    assign _3727 = f_lane1_out & _3721;
    assign _3726 = ~ f_lane1_out;
    assign _3724 = ~ f_lane0_out;
    assign _3725 = _3724 & _3721;
    assign _3723 = f_lane0_out & _3721;
    assign _3722 = ~ f_lane0_out;
    assign _3721 = f_pout[2:2];
    assign _3720 = _457[8:6];
    always @* begin
        case (_3720)
        0:
            _3728 <= _3721;
        1:
            _3728 <= f_lane0_out;
        2:
            _3728 <= _3722;
        3:
            _3728 <= _3723;
        4:
            _3728 <= _3725;
        5:
            _3728 <= f_lane1_out;
        6:
            _3728 <= _3726;
        default:
            _3728 <= _3727;
        endcase
    end
    assign _3718 = f_lane1_out & _3712;
    assign _3717 = ~ f_lane1_out;
    assign _3715 = ~ f_lane0_out;
    assign _3716 = _3715 & _3712;
    assign _3714 = f_lane0_out & _3712;
    assign _3713 = ~ f_lane0_out;
    assign _3712 = f_pout[3:3];
    assign _3711 = _457[11:9];
    always @* begin
        case (_3711)
        0:
            _3719 <= _3712;
        1:
            _3719 <= f_lane0_out;
        2:
            _3719 <= _3713;
        3:
            _3719 <= _3714;
        4:
            _3719 <= _3716;
        5:
            _3719 <= f_lane1_out;
        6:
            _3719 <= _3717;
        default:
            _3719 <= _3718;
        endcase
    end
    assign _3709 = f_lane1_out & _3703;
    assign _3708 = ~ f_lane1_out;
    assign _3706 = ~ f_lane0_out;
    assign _3707 = _3706 & _3703;
    assign _3705 = f_lane0_out & _3703;
    assign _3704 = ~ f_lane0_out;
    assign _3703 = f_pout[4:4];
    assign _3702 = _457[14:12];
    always @* begin
        case (_3702)
        0:
            _3710 <= _3703;
        1:
            _3710 <= f_lane0_out;
        2:
            _3710 <= _3704;
        3:
            _3710 <= _3705;
        4:
            _3710 <= _3707;
        5:
            _3710 <= f_lane1_out;
        6:
            _3710 <= _3708;
        default:
            _3710 <= _3709;
        endcase
    end
    assign _3700 = f_lane1_out & _3694;
    assign _3699 = ~ f_lane1_out;
    assign _3697 = ~ f_lane0_out;
    assign _3698 = _3697 & _3694;
    assign _3696 = f_lane0_out & _3694;
    assign _3695 = ~ f_lane0_out;
    assign _3694 = f_pout[5:5];
    assign _3693 = _457[17:15];
    always @* begin
        case (_3693)
        0:
            _3701 <= _3694;
        1:
            _3701 <= f_lane0_out;
        2:
            _3701 <= _3695;
        3:
            _3701 <= _3696;
        4:
            _3701 <= _3698;
        5:
            _3701 <= f_lane1_out;
        6:
            _3701 <= _3699;
        default:
            _3701 <= _3700;
        endcase
    end
    assign _3691 = f_lane1_out & _3685;
    assign _3690 = ~ f_lane1_out;
    assign _3688 = ~ f_lane0_out;
    assign _3689 = _3688 & _3685;
    assign _3687 = f_lane0_out & _3685;
    assign _3686 = ~ f_lane0_out;
    assign _3685 = f_pout[6:6];
    assign _3684 = _457[20:18];
    always @* begin
        case (_3684)
        0:
            _3692 <= _3685;
        1:
            _3692 <= f_lane0_out;
        2:
            _3692 <= _3686;
        3:
            _3692 <= _3687;
        4:
            _3692 <= _3689;
        5:
            _3692 <= f_lane1_out;
        6:
            _3692 <= _3690;
        default:
            _3692 <= _3691;
        endcase
    end
    assign _3682 = f_lane1_out & _3676;
    assign _3681 = ~ f_lane1_out;
    assign _3679 = ~ f_lane0_out;
    assign _3680 = _3679 & _3676;
    assign _3678 = f_lane0_out & _3676;
    assign _3677 = ~ f_lane0_out;
    assign _6375 = _6374[3:0];
    assign _6377 = { _6375,
                     _2698 };
    assign _6371 = _6370[5:0];
    assign _6373 = { _6371,
                     _3584 };
    assign _6367 = f_tx_sr[6:0];
    assign _6369 = { _6367,
                     _2438 };
    assign _6366 = f_w_tx_pin[0:0];
    assign _6370 = _6366 ? _6369 : f_tx_sr;
    assign _6365 = f_w_tx_pin[1:1];
    assign _6374 = _6365 ? _6373 : _6370;
    assign _6364 = f_w_tx_pin[2:2];
    assign _6378 = _6364 ? _6377 : _6374;
    assign _6379 = _6378 & _3665;
    assign _3661 = _3660[3:0];
    assign _3663 = { _3661,
                     _2698 };
    assign _3657 = _3656[5:0];
    assign _3659 = { _3657,
                     _3584 };
    assign _3653 = _3652[6:0];
    assign _3655 = { _3653,
                     _2438 };
    assign _3650 = 8'b00001111;
    assign _3649 = 8'b00000011;
    always @* begin
        case (_3647)
        0:
            _3652 <= _1149;
        1:
            _3652 <= _3649;
        2:
            _3652 <= _3650;
        default:
            _3652 <= _1145;
        endcase
    end
    assign _3642 = f_w_tx_pin[0:0];
    assign _3656 = _3642 ? _3655 : _3652;
    assign _3641 = f_w_tx_pin[1:1];
    assign _3660 = _3641 ? _3659 : _3656;
    assign _3640 = f_w_tx_pin[2:2];
    assign _3664 = _3640 ? _3663 : _3660;
    assign _3627 = ~ f_entry_now;
    assign f_a_tx_en = _3627 & _3632;
    assign _3665 = f_a_tx_en ? _3664 : _480;
    assign _6362 = ~ _3665;
    assign _6357 = _2393[15:8];
    assign _6356 = _1445[15:8];
    assign _6358 = _1305 ? _6357 : _6356;
    assign _6354 = _1824[78:71];
    assign _6353 = _1814[78:71];
    assign _6352 = _1804[78:71];
    assign _6351 = _1334[78:71];
    always @* begin
        case (f_winner)
        0:
            _6355 <= _6351;
        1:
            _6355 <= _6352;
        2:
            _6355 <= _6353;
        default:
            _6355 <= _6354;
        endcase
    end
    assign _6359 = f_entry_now ? _6358 : _6355;
    assign _6360 = _6359 & f_a_mask;
    assign _3611 = _2393[7:0];
    assign _3610 = _1445[7:0];
    assign _3612 = _1305 ? _3611 : _3610;
    assign _3608 = _1824[70:63];
    assign _3607 = _1814[70:63];
    assign _3606 = _1804[70:63];
    assign _3605 = _1334[70:63];
    always @* begin
        case (f_winner)
        0:
            _3609 <= _3605;
        1:
            _3609 <= _3606;
        2:
            _3609 <= _3607;
        default:
            _3609 <= _3608;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3612 : _3609;
    assign _6349 = ~ f_a_mask;
    assign _6350 = f_pout & _6349;
    assign _6361 = _6350 | _6360;
    assign _6363 = _6361 & _6362;
    assign _6380 = _6363 | _6379;
    assign _3599 = _1742 == _3584;
    assign f_drive = _3599 | _1744;
    assign _3601 = f_act_en & f_drive;
    assign _6381 = _3601 ? _6380 : f_pout;
    assign _2476 = { gnd,
                     _432 };
    assign _2477 = _2476 < _462;
    assign _2474 = { gnd,
                     _127 };
    assign _2475 = _2474 < _462;
    assign _2478 = _2475 & _2477;
    assign _121 = host_crc_expect;
    assign _6342 = 32'b11111111111111111111111111111111;
    assign _3865 = 32'b11101101101110001000001100100000;
    assign _3863 = _3857[31:1];
    assign _3864 = { _2438,
                     _3863 };
    assign _3866 = _3864 ^ _3865;
    assign _3860 = _3857[31:1];
    assign _3861 = { _2438,
                     _3860 };
    assign _3853 = _3847[31:1];
    assign _3854 = { _2438,
                     _3853 };
    assign _3856 = _3854 ^ _3865;
    assign _3850 = _3847[31:1];
    assign _3851 = { _2438,
                     _3850 };
    assign _3843 = _3837[31:1];
    assign _3844 = { _2438,
                     _3843 };
    assign _3846 = _3844 ^ _3865;
    assign _3840 = _3837[31:1];
    assign _3841 = { _2438,
                     _3840 };
    assign _3833 = _3827[31:1];
    assign _3834 = { _2438,
                     _3833 };
    assign _3836 = _3834 ^ _3865;
    assign _3830 = _3827[31:1];
    assign _3831 = { _2438,
                     _3830 };
    assign _3823 = _3817[31:1];
    assign _3824 = { _2438,
                     _3823 };
    assign _3826 = _3824 ^ _3865;
    assign _3820 = _3817[31:1];
    assign _3821 = { _2438,
                     _3820 };
    assign _3813 = _3807[31:1];
    assign _3814 = { _2438,
                     _3813 };
    assign _3816 = _3814 ^ _3865;
    assign _3810 = _3807[31:1];
    assign _3811 = { _2438,
                     _3810 };
    assign _3803 = _3797[31:1];
    assign _3804 = { _2438,
                     _3803 };
    assign _3806 = _3804 ^ _3865;
    assign _3800 = _3797[31:1];
    assign _3801 = { _2438,
                     _3800 };
    assign _3793 = _3787[31:1];
    assign _3794 = { _2438,
                     _3793 };
    assign _3796 = _3794 ^ _3865;
    assign _3790 = _3787[31:1];
    assign _3791 = { _2438,
                     _3790 };
    assign _3784 = _250[127:120];
    assign _3783 = _250[119:112];
    assign _3782 = _250[111:104];
    assign _3781 = _250[103:96];
    assign _3780 = _250[95:88];
    assign _3779 = _250[87:80];
    assign _3778 = _250[79:72];
    assign _3777 = _250[71:64];
    assign _3776 = _250[63:56];
    assign _3775 = _250[55:48];
    assign _3774 = _250[47:40];
    assign _3773 = _250[39:32];
    assign _3772 = _250[31:24];
    assign _3771 = _250[23:16];
    assign _3770 = _250[15:8];
    assign _3769 = _250[7:0];
    assign _3766 = 14'b00000000000001;
    assign _3767 = f_sw_cnt - _3766;
    assign _3768 = _3767[3:0];
    always @* begin
        case (_3768)
        0:
            _3785 <= _3769;
        1:
            _3785 <= _3770;
        2:
            _3785 <= _3771;
        3:
            _3785 <= _3772;
        4:
            _3785 <= _3773;
        5:
            _3785 <= _3774;
        6:
            _3785 <= _3775;
        7:
            _3785 <= _3776;
        8:
            _3785 <= _3777;
        9:
            _3785 <= _3778;
        10:
            _3785 <= _3779;
        11:
            _3785 <= _3780;
        12:
            _3785 <= _3781;
        13:
            _3785 <= _3782;
        14:
            _3785 <= _3783;
        default:
            _3785 <= _3784;
        endcase
    end
    assign _3765 = 24'b000000000000000000000000;
    assign _3786 = { _3765,
                     _3785 };
    assign _3762 = 14'b00000000000000;
    assign _3763 = f_sw_cnt == _3762;
    assign _3764 = ~ _3763;
    assign _3868 = _3764 ? _3867 : _3758;
    assign _3758 = _3753 ? _6342 : _3756;
    assign _3869 = f_sweeping ? _3868 : _3758;
    assign _122 = _3869;
    always @(posedge _439) begin
        if (_437)
            _3756 <= _6342;
        else
            _3756 <= _122;
    end
    assign _3787 = _3756 ^ _3786;
    assign _3788 = _3787[0:0];
    assign _3797 = _3788 ? _3796 : _3791;
    assign _3798 = _3797[0:0];
    assign _3807 = _3798 ? _3806 : _3801;
    assign _3808 = _3807[0:0];
    assign _3817 = _3808 ? _3816 : _3811;
    assign _3818 = _3817[0:0];
    assign _3827 = _3818 ? _3826 : _3821;
    assign _3828 = _3827[0:0];
    assign _3837 = _3828 ? _3836 : _3831;
    assign _3838 = _3837[0:0];
    assign _3847 = _3838 ? _3846 : _3841;
    assign _3848 = _3847[0:0];
    assign _3857 = _3848 ? _3856 : _3851;
    assign _3858 = _3857[0:0];
    assign _3867 = _3858 ? _3866 : _3861;
    assign _6343 = _3867 ^ _6342;
    assign f_sw_match = _6343 == _121;
    assign _6345 = f_sw_last ? f_sw_match : _6341;
    assign _6347 = _6329 ? _2438 : _6345;
    assign _6336 = f_store_we | _124;
    assign _6337 = _6336 | f_spec_we;
    assign _6339 = _6337 ? _2438 : f_image_valid;
    assign _6341 = _3753 ? _2438 : _6339;
    assign f_sw_last = f_sw_cnt == _2492;
    assign _6332 = f_sw_last ? _2438 : _6325;
    assign _124 = host_crc_expect_we;
    assign _6326 = _454 | _420;
    assign _6327 = _6326 | _124;
    assign _6328 = _6327 | f_spec_we;
    assign _6329 = f_sweeping & _6328;
    assign _6334 = _6329 ? _2438 : _6332;
    assign _3752 = ~ f_sweeping;
    assign _6318 = f_entry_now ? _2760 : _1277;
    assign _6314 = _6249 ? _2759 : _1277;
    assign _2675 = 2'b11;
    assign _6305 = f_policy == _2675;
    assign _6307 = _6305 ? _3584 : _1277;
    assign _6304 = f_policy == _2760;
    assign _6309 = _6304 ? _2759 : _6307;
    assign _6303 = f_policy == _3584;
    assign _6311 = _6303 ? _3584 : _6309;
    assign _6312 = f_viol_now ? _6311 : _1277;
    assign _2280 = f_chgmask3 & f_multi_eff;
    assign _2282 = _2280 == _480;
    assign _2273 = _2225 == _2712;
    assign _2268 = 16'b0000000000000000;
    assign _2269 = _2225 == _2268;
    assign _2270 = _2269 & _2250;
    assign _2267 = _2161 == _2221;
    assign _2271 = _2267 | _2270;
    assign _2274 = _2160 ? _2273 : _2271;
    assign _2264 = _1771[3:0];
    assign _2266 = _2264 == _2698;
    assign _2275 = _2266 | _2274;
    assign _2262 = _2225 == _2712;
    assign _2258 = _2225 == _2268;
    assign _2259 = _2258 & _2250;
    assign _2256 = _2161 == _2221;
    assign _2260 = _2256 | _2259;
    assign _2263 = _2160 ? _2262 : _2260;
    assign _2254 = _2212 == _2712;
    assign _2249 = { _2730,
                     f_adjage3 };
    assign _2250 = _2158 < _2249;
    assign _2244 = _2212 == _2268;
    assign _2251 = _2244 & _2250;
    assign _2242 = _2161 == _2209;
    assign _2252 = _2242 | _2251;
    assign _2255 = _2160 ? _2254 : _2252;
    assign _2241 = _1824[104:103];
    always @* begin
        case (_2241)
        0:
            _2276 <= vdd;
        1:
            _2276 <= _2255;
        2:
            _2276 <= _2263;
        default:
            _2276 <= _2275;
        endcase
    end
    assign _2240 = ~ _1744;
    assign _2277 = _2240 | _2276;
    assign _2225 = _1824[57:42];
    assign _2227 = _2225 == _2712;
    assign _2220 = 17'b00000000000000000;
    assign _2216 = _2162[57:42];
    assign _2217 = { gnd,
                     _2216 };
    assign _2218 = _2217 + _2205;
    always @(posedge _439) begin
        if (_437)
            _2221 <= _2220;
        else
            _2221 <= _2218;
    end
    assign _2222 = _2221 < _2161;
    assign _2223 = ~ _2222;
    assign _2212 = _1824[41:26];
    assign _2214 = _2212 == _2268;
    assign _2205 = { _3762,
                     _2204 };
    assign _2163 = _2162[41:26];
    assign _2164 = { gnd,
                     _2163 };
    assign _2206 = _2164 + _2205;
    always @(posedge _439) begin
        if (_437)
            _2209 <= _2220;
        else
            _2209 <= _2206;
    end
    assign _2161 = { gnd,
                     _2158 };
    assign _2210 = _2161 < _2209;
    assign _2211 = ~ _2210;
    assign _2215 = _2211 | _2214;
    assign _2224 = _2215 & _2223;
    assign _2157 = _1824[25:24];
    always @* begin
        case (_2157)
        0:
            _2158 <= f_clk0;
        1:
            _2158 <= _1378;
        2:
            _2158 <= _1381;
        default:
            _2158 <= _1381;
        endcase
    end
    assign _2160 = _2158 == _2712;
    assign _2228 = _2160 ? _2227 : _2224;
    assign _2151 = f_changed_all & f_chgmask3;
    assign _2153 = _2151 == _480;
    assign _2154 = ~ _2153;
    assign _2150 = f_chgmask3 == _480;
    assign _2155 = _2150 | _2154;
    assign _2144 = _1824[7:0];
    assign _2142 = _1824[15:8];
    assign _2143 = f_pins_s ^ _2142;
    assign _2145 = _2143 & _2144;
    assign _2147 = _2145 == _480;
    assign _2139 = 7'b1111111;
    assign _2140 = _1826 == _2139;
    assign _2141 = ~ _2140;
    assign _2148 = _2141 & _2147;
    assign _2156 = _2148 & _2155;
    assign _2229 = _2156 & _2228;
    assign _2239 = _2229 & _2238;
    assign _2278 = _2239 & _2277;
    assign _2279 = f_in_eval & _2278;
    assign _2283 = _2279 & _2282;
    assign f_fire3 = _2283 & _1843;
    assign _1793 = f_chgmask0 & f_multi_eff;
    assign _1795 = _1793 == _480;
    assign _1781 = _1684 == _2712;
    assign _1777 = _1684 == _2268;
    assign _1778 = _1777 & _1755;
    assign _1775 = _1385 == _1680;
    assign _1779 = _1775 | _1778;
    assign _1782 = _1384 ? _1781 : _1779;
    assign _1772 = _1771[3:0];
    assign _1774 = _1772 == _2698;
    assign _1783 = _1774 | _1782;
    assign _1767 = _1684 == _2712;
    assign _1763 = _1684 == _2268;
    assign _1764 = _1763 & _1755;
    assign _1761 = _1385 == _1680;
    assign _1765 = _1761 | _1764;
    assign _1768 = _1384 ? _1767 : _1765;
    assign _1759 = _1671 == _2712;
    assign _1754 = { _2730,
                     f_adjage0 };
    assign _1755 = _1382 < _1754;
    assign _1749 = _1671 == _2268;
    assign _1756 = _1749 & _1755;
    assign _1747 = _1385 == _1668;
    assign _1757 = _1747 | _1756;
    assign _1760 = _1384 ? _1759 : _1757;
    assign _1746 = _1334[104:103];
    always @* begin
        case (_1746)
        0:
            _1784 <= vdd;
        1:
            _1784 <= _1760;
        2:
            _1784 <= _1768;
        default:
            _1784 <= _1783;
        endcase
    end
    assign _1745 = ~ _1744;
    assign _1785 = _1745 | _1784;
    assign _1684 = _1334[57:42];
    assign _1686 = _1684 == _2712;
    assign _1675 = _1423[57:42];
    assign _1676 = { gnd,
                     _1675 };
    assign _1677 = _1676 + _1664;
    always @(posedge _439) begin
        if (_437)
            _1680 <= _2220;
        else
            _1680 <= _1677;
    end
    assign _1681 = _1680 < _1385;
    assign _1682 = ~ _1681;
    assign _1671 = _1334[41:26];
    assign _1673 = _1671 == _2268;
    assign _1664 = { _3762,
                     _1663 };
    assign _1424 = _1423[41:26];
    assign _1425 = { gnd,
                     _1424 };
    assign _1665 = _1425 + _1664;
    always @(posedge _439) begin
        if (_437)
            _1668 <= _2220;
        else
            _1668 <= _1665;
    end
    assign _1385 = { gnd,
                     _1382 };
    assign _1669 = _1385 < _1668;
    assign _1670 = ~ _1669;
    assign _1674 = _1670 | _1673;
    assign _1683 = _1674 & _1682;
    assign _1372 = _1334[25:24];
    always @* begin
        case (_1372)
        0:
            _1382 <= f_clk0;
        1:
            _1382 <= _1378;
        2:
            _1382 <= _1381;
        default:
            _1382 <= _1381;
        endcase
    end
    assign _1384 = _1382 == _2712;
    assign _1687 = _1384 ? _1686 : _1683;
    assign _1366 = f_changed_all & f_chgmask0;
    assign _1368 = _1366 == _480;
    assign _1369 = ~ _1368;
    assign _1352 = f_chgmask0 == _480;
    assign _1370 = _1352 | _1369;
    assign _1345 = _1334[7:0];
    assign _1343 = _1334[15:8];
    assign _1344 = f_pins_s ^ _1343;
    assign _1346 = _1344 & _1345;
    assign _1348 = _1346 == _480;
    assign _1322 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6293 = f_beat_r == _720;
    assign _6294 = _6293 ? _250 : _1323;
    assign _6285 = f_beat_r + _758;
    assign _6287 = _1305 ? _717 : _6285;
    assign _6281 = _6249 ? _717 : f_beat_r;
    assign _6276 = f_policy == _2760;
    assign _6278 = _6276 ? _717 : f_beat_r;
    assign _2666 = f_changed_all & f_watch;
    assign _2668 = _2666 == _480;
    assign _2669 = ~ _2668;
    assign _2664 = ~ _2285;
    assign _2665 = f_in_eval & _2664;
    assign f_unexp_now = _2665 & _2669;
    assign _3873 = ~ f_amb_now;
    assign _3874 = _2663 & _3873;
    assign _3876 = _3874 ? _2440 : _3872;
    assign _3877 = _2285 ? _3872 : _3876;
    assign _3872 = f_act_en ? _2438 : _2661;
    assign _3870 = _1277 == _2760;
    assign _3878 = _3870 ? _3877 : _3872;
    assign _125 = _3878;
    always @(posedge _439) begin
        if (_437)
            _2661 <= _2438;
        else
            _2661 <= _125;
    end
    assign _2662 = ~ _2661;
    assign _6270 = { _2730,
                     _3919 };
    assign _6266 = 16'b0000000000000001;
    assign _6267 = f_clk0 + _6266;
    assign _6263 = f_clk0 == _2712;
    assign _6264 = ~ _6263;
    assign _6265 = f_tick & _6264;
    assign _6268 = _6265 ? _6267 : f_clk0;
    assign _6260 = f_a_rst[0:0];
    assign _1311 = f_pf_got == _2506;
    assign _1315 = _1311 & f_pf_infl;
    assign _1309 = f_pf_got[2:2];
    assign _1316 = _1309 | _1315;
    assign _1304 = f_pf_loc == _1303;
    assign _4062 = _4061 == f_pf_loc;
    assign _4063 = ~ _4062;
    assign _4039 = ~ f_pf_on;
    assign _4064 = _4039 | _4063;
    assign _127 = host_start_loc;
    assign _2133 = f_chgmask2 & f_multi_eff;
    assign _2135 = _2133 == _480;
    assign _2126 = _2078 == _2712;
    assign _2122 = _2078 == _2268;
    assign _2123 = _2122 & _2103;
    assign _2120 = _2014 == _2074;
    assign _2124 = _2120 | _2123;
    assign _2127 = _2013 ? _2126 : _2124;
    assign _2117 = _1771[3:0];
    assign _2119 = _2117 == _2698;
    assign _2128 = _2119 | _2127;
    assign _2115 = _2078 == _2712;
    assign _2111 = _2078 == _2268;
    assign _2112 = _2111 & _2103;
    assign _2109 = _2014 == _2074;
    assign _2113 = _2109 | _2112;
    assign _2116 = _2013 ? _2115 : _2113;
    assign _2107 = _2065 == _2712;
    assign _2102 = { _2730,
                     f_adjage2 };
    assign _2103 = _2011 < _2102;
    assign _2097 = _2065 == _2268;
    assign _2104 = _2097 & _2103;
    assign _2095 = _2014 == _2062;
    assign _2105 = _2095 | _2104;
    assign _2108 = _2013 ? _2107 : _2105;
    assign _2094 = _1814[104:103];
    always @* begin
        case (_2094)
        0:
            _2129 <= vdd;
        1:
            _2129 <= _2108;
        2:
            _2129 <= _2116;
        default:
            _2129 <= _2128;
        endcase
    end
    assign _2093 = ~ _1744;
    assign _2130 = _2093 | _2129;
    assign _2078 = _1814[57:42];
    assign _2080 = _2078 == _2712;
    assign _2069 = _2015[57:42];
    assign _2070 = { gnd,
                     _2069 };
    assign _2071 = _2070 + _2058;
    always @(posedge _439) begin
        if (_437)
            _2074 <= _2220;
        else
            _2074 <= _2071;
    end
    assign _2075 = _2074 < _2014;
    assign _2076 = ~ _2075;
    assign _2065 = _1814[41:26];
    assign _2067 = _2065 == _2268;
    assign _2058 = { _3762,
                     _2057 };
    assign _2016 = _2015[41:26];
    assign _2017 = { gnd,
                     _2016 };
    assign _2059 = _2017 + _2058;
    always @(posedge _439) begin
        if (_437)
            _2062 <= _2220;
        else
            _2062 <= _2059;
    end
    assign _2014 = { gnd,
                     _2011 };
    assign _2063 = _2014 < _2062;
    assign _2064 = ~ _2063;
    assign _2068 = _2064 | _2067;
    assign _2077 = _2068 & _2076;
    assign _2010 = _1814[25:24];
    always @* begin
        case (_2010)
        0:
            _2011 <= f_clk0;
        1:
            _2011 <= _1378;
        2:
            _2011 <= _1381;
        default:
            _2011 <= _1381;
        endcase
    end
    assign _2013 = _2011 == _2712;
    assign _2081 = _2013 ? _2080 : _2077;
    assign _2004 = f_changed_all & f_chgmask2;
    assign _2006 = _2004 == _480;
    assign _2007 = ~ _2006;
    assign _2003 = f_chgmask2 == _480;
    assign _2008 = _2003 | _2007;
    assign _1997 = _1814[7:0];
    assign _1995 = _1814[15:8];
    assign _1996 = f_pins_s ^ _1995;
    assign _1998 = _1996 & _1997;
    assign _2000 = _1998 == _480;
    assign _1993 = _1816 == _2139;
    assign _1994 = ~ _1993;
    assign _2001 = _1994 & _2000;
    assign _2009 = _2001 & _2008;
    assign _2082 = _2009 & _2081;
    assign _2092 = _2082 & _2091;
    assign _2131 = _2092 & _2130;
    assign _2132 = f_in_eval & _2131;
    assign _2136 = _2132 & _2135;
    assign f_fire2 = _2136 & _1843;
    assign _2289 = f_fire2 ? _2760 : _2675;
    assign _1842 = f_policy == _2759;
    assign _1828 = _1826 == _2139;
    assign f_valid3 = ~ _1828;
    assign _1832 = f_valid3 ? f_chgmask3 : _480;
    assign _1818 = _1816 == _2139;
    assign f_valid2 = ~ _1818;
    assign _1822 = f_valid2 ? f_chgmask2 : _480;
    assign _1808 = _1806 == _2139;
    assign f_valid1 = ~ _1808;
    assign _1812 = f_valid1 ? f_chgmask1 : _480;
    assign _1799 = _1336 == _2139;
    assign f_valid0 = ~ _1799;
    assign _1802 = f_valid0 ? f_chgmask0 : _480;
    assign _1803 = f_watch | _1802;
    assign _1813 = _1803 | _1812;
    assign _1823 = _1813 | _1822;
    assign f_relevant = _1823 | _1832;
    assign _1834 = f_multi_eff & f_relevant;
    assign _1836 = _1834 == _480;
    assign _1837 = ~ _1836;
    assign f_amb_now = f_in_eval & _1837;
    assign _1839 = ~ f_amb_now;
    assign _1843 = _1839 | _1842;
    assign _1791 = f_changed & f_chg_now;
    assign _3883 = f_changed & f_chg_now;
    assign _3884 = _1790 | _3883;
    assign _3880 = _1277 == _2760;
    assign _3882 = _3880 ? _480 : _1790;
    assign _3879 = _1277 == _2759;
    assign _3885 = _3879 ? _3884 : _3882;
    assign _3887 = _2533 ? _480 : _3885;
    assign _128 = _3887;
    always @(posedge _439) begin
        if (_437)
            _1790 <= _480;
        else
            _1790 <= _128;
    end
    assign f_multi_eff = _1790 | _1791;
    assign _1986 = f_chgmask1 & f_multi_eff;
    assign _1988 = _1986 == _480;
    assign _1979 = _1931 == _2712;
    assign _1975 = _1931 == _2268;
    assign _1976 = _1975 & _1956;
    assign _1973 = _1867 == _1927;
    assign _1977 = _1973 | _1976;
    assign _1980 = _1866 ? _1979 : _1977;
    assign _1770 = 16'b1010110011100001;
    assign _3892 = _1771[10:10];
    assign _3891 = _1771[12:12];
    assign _3893 = _3891 ^ _3892;
    assign _3890 = _1771[13:13];
    assign _3894 = _3890 ^ _3893;
    assign _3889 = _1771[15:15];
    assign _3895 = _3889 ^ _3894;
    assign _3888 = _1771[14:0];
    assign _3896 = { _3888,
                     _3895 };
    assign _129 = _3896;
    always @(posedge _439) begin
        if (_437)
            _1771 <= _1770;
        else
            _1771 <= _129;
    end
    assign _1970 = _1771[3:0];
    assign _1972 = _1970 == _2698;
    assign _1981 = _1972 | _1980;
    assign _1968 = _1931 == _2712;
    assign _1964 = _1931 == _2268;
    assign _1965 = _1964 & _1956;
    assign _1962 = _1867 == _1927;
    assign _1966 = _1962 | _1965;
    assign _1969 = _1866 ? _1968 : _1966;
    assign _1960 = _1918 == _2712;
    assign _1955 = { _2730,
                     f_adjage1 };
    assign _1956 = _1864 < _1955;
    assign _1950 = _1918 == _2268;
    assign _1957 = _1950 & _1956;
    assign _1948 = _1867 == _1915;
    assign _1958 = _1948 | _1957;
    assign _1961 = _1866 ? _1960 : _1958;
    assign _1947 = _1804[104:103];
    always @* begin
        case (_1947)
        0:
            _1982 <= vdd;
        1:
            _1982 <= _1961;
        2:
            _1982 <= _1969;
        default:
            _1982 <= _1981;
        endcase
    end
    assign _131 = host_role;
    assign _3897 = _2533 ? _131 : _1742;
    assign _132 = _3897;
    always @(posedge _439) begin
        if (_437)
            _1742 <= _3584;
        else
            _1742 <= _132;
    end
    assign _1744 = _1742 == _2760;
    assign _1946 = ~ _1744;
    assign _1983 = _1946 | _1982;
    assign _1931 = _1804[57:42];
    assign _1933 = _1931 == _2712;
    assign _1922 = _1868[57:42];
    assign _1923 = { gnd,
                     _1922 };
    assign _1924 = _1923 + _1911;
    always @(posedge _439) begin
        if (_437)
            _1927 <= _2220;
        else
            _1927 <= _1924;
    end
    assign _1928 = _1927 < _1867;
    assign _1929 = ~ _1928;
    assign _1918 = _1804[41:26];
    assign _1920 = _1918 == _2268;
    assign _1911 = { _3762,
                     _1910 };
    assign _1869 = _1868[41:26];
    assign _1870 = { gnd,
                     _1869 };
    assign _1912 = _1870 + _1911;
    always @(posedge _439) begin
        if (_437)
            _1915 <= _2220;
        else
            _1915 <= _1912;
    end
    assign _1867 = { gnd,
                     _1864 };
    assign _1916 = _1867 < _1915;
    assign _1917 = ~ _1916;
    assign _1921 = _1917 | _1920;
    assign _1930 = _1921 & _1929;
    assign _3920 = { _2730,
                     _3919 };
    assign _3914 = _1381 + _6266;
    assign _3910 = _1381 == _2712;
    assign _3911 = ~ _3910;
    assign _3912 = f_tick & _3911;
    assign _3915 = _3912 ? _3914 : _1381;
    assign _3907 = f_a_rst[2:2];
    assign _3908 = f_act_en & _3907;
    assign _3921 = _3908 ? _3920 : _3915;
    assign _3923 = _2533 ? _2268 : _3921;
    assign _133 = _3923;
    always @(posedge _439) begin
        if (_437)
            _1381 <= _2268;
        else
            _1381 <= _133;
    end
    assign _2196 = _2166[0:0];
    assign _2198 = _2196 ? _1656 : _717;
    assign _2193 = _2166[1:1];
    assign _2195 = _2193 ? _1630 : _717;
    assign _2199 = _2195 < _2198;
    assign _2200 = _2199 ? _2198 : _2195;
    assign _2188 = _2166[2:2];
    assign _2190 = _2188 ? _1602 : _717;
    assign _2185 = _2166[3:3];
    assign _2187 = _2185 ? _1576 : _717;
    assign _2191 = _2187 < _2190;
    assign _2192 = _2191 ? _2190 : _2187;
    assign _2201 = _2192 < _2200;
    assign _2202 = _2201 ? _2200 : _2192;
    assign _2178 = _2166[4:4];
    assign _2180 = _2178 ? _1546 : _717;
    assign _2175 = _2166[5:5];
    assign _2177 = _2175 ? _1520 : _717;
    assign _2181 = _2177 < _2180;
    assign _2182 = _2181 ? _2180 : _2177;
    assign _2170 = _2166[6:6];
    assign _2172 = _2170 ? _1492 : _717;
    assign _2162 = _1422[511:400];
    assign _2166 = _2162[23:16];
    assign _2167 = _2166[7:7];
    assign _2169 = _2167 ? _1466 : _717;
    assign _2173 = _2169 < _2172;
    assign _2174 = _2173 ? _2172 : _2169;
    assign _2183 = _2174 < _2182;
    assign _2184 = _2183 ? _2182 : _2174;
    assign _2203 = _2184 < _2202;
    assign _2204 = _2203 ? _2202 : _2184;
    always @(posedge _439) begin
        if (_437)
            f_adjage3 <= _717;
        else
            f_adjage3 <= _2204;
    end
    assign _2049 = _2019[0:0];
    assign _2051 = _2049 ? _1656 : _717;
    assign _2046 = _2019[1:1];
    assign _2048 = _2046 ? _1630 : _717;
    assign _2052 = _2048 < _2051;
    assign _2053 = _2052 ? _2051 : _2048;
    assign _2041 = _2019[2:2];
    assign _2043 = _2041 ? _1602 : _717;
    assign _2038 = _2019[3:3];
    assign _2040 = _2038 ? _1576 : _717;
    assign _2044 = _2040 < _2043;
    assign _2045 = _2044 ? _2043 : _2040;
    assign _2054 = _2045 < _2053;
    assign _2055 = _2054 ? _2053 : _2045;
    assign _2031 = _2019[4:4];
    assign _2033 = _2031 ? _1546 : _717;
    assign _2028 = _2019[5:5];
    assign _2030 = _2028 ? _1520 : _717;
    assign _2034 = _2030 < _2033;
    assign _2035 = _2034 ? _2033 : _2030;
    assign _2023 = _2019[6:6];
    assign _2025 = _2023 ? _1492 : _717;
    assign _2015 = _1422[399:288];
    assign _2019 = _2015[23:16];
    assign _2020 = _2019[7:7];
    assign _2022 = _2020 ? _1466 : _717;
    assign _2026 = _2022 < _2025;
    assign _2027 = _2026 ? _2025 : _2022;
    assign _2036 = _2027 < _2035;
    assign _2037 = _2036 ? _2035 : _2027;
    assign _2056 = _2037 < _2055;
    assign _2057 = _2056 ? _2055 : _2037;
    always @(posedge _439) begin
        if (_437)
            f_adjage2 <= _717;
        else
            f_adjage2 <= _2057;
    end
    assign _1902 = _1872[0:0];
    assign _1904 = _1902 ? _1656 : _717;
    assign _1899 = _1872[1:1];
    assign _1901 = _1899 ? _1630 : _717;
    assign _1905 = _1901 < _1904;
    assign _1906 = _1905 ? _1904 : _1901;
    assign _1894 = _1872[2:2];
    assign _1896 = _1894 ? _1602 : _717;
    assign _1891 = _1872[3:3];
    assign _1893 = _1891 ? _1576 : _717;
    assign _1897 = _1893 < _1896;
    assign _1898 = _1897 ? _1896 : _1893;
    assign _1907 = _1898 < _1906;
    assign _1908 = _1907 ? _1906 : _1898;
    assign _1884 = _1872[4:4];
    assign _1886 = _1884 ? _1546 : _717;
    assign _1881 = _1872[5:5];
    assign _1883 = _1881 ? _1520 : _717;
    assign _1887 = _1883 < _1886;
    assign _1888 = _1887 ? _1886 : _1883;
    assign _1876 = _1872[6:6];
    assign _1878 = _1876 ? _1492 : _717;
    assign _1868 = _1422[287:176];
    assign _1872 = _1868[23:16];
    assign _1873 = _1872[7:7];
    assign _1875 = _1873 ? _1466 : _717;
    assign _1879 = _1875 < _1878;
    assign _1880 = _1879 ? _1878 : _1875;
    assign _1889 = _1880 < _1888;
    assign _1890 = _1889 ? _1888 : _1880;
    assign _1909 = _1890 < _1908;
    assign _1910 = _1909 ? _1908 : _1890;
    always @(posedge _439) begin
        if (_437)
            f_adjage1 <= _717;
        else
            f_adjage1 <= _1910;
    end
    assign _1654 = { _3584,
                     f_tick };
    assign _1651 = f_tage0 + _758;
    assign _3925 = _1277 == _2760;
    assign _3927 = _3925 ? _717 : f_tage0;
    assign _3924 = _1277 == _2759;
    assign _3928 = _3924 ? _1655 : _3927;
    assign _134 = _3928;
    always @(posedge _439) begin
        if (_437)
            f_tage0 <= _717;
        else
            f_tage0 <= _134;
    end
    assign _1646 = f_tage0 == _2500;
    assign _1647 = ~ _1646;
    assign _1641 = f_changed[0:0];
    assign _1648 = _1641 & _1647;
    assign _1649 = _1648 & f_tick;
    assign _1652 = _1649 ? _1651 : f_tage0;
    assign _1638 = f_changed[0:0];
    assign _1639 = ~ _1638;
    assign _1637 = f_chg_now[0:0];
    assign _1640 = _1637 & _1639;
    assign _1655 = _1640 ? _1654 : _1652;
    assign _1634 = f_changed_all[0:0];
    assign _1635 = f_in_fetch & _1634;
    assign _1656 = _1635 ? _1655 : _717;
    assign _1632 = _1427[0:0];
    assign _1657 = _1632 ? _1656 : _717;
    assign _1628 = { _3584,
                     f_tick };
    assign _1625 = f_tage1 + _758;
    assign _3930 = _1277 == _2760;
    assign _3932 = _3930 ? _717 : f_tage1;
    assign _3929 = _1277 == _2759;
    assign _3933 = _3929 ? _1629 : _3932;
    assign _135 = _3933;
    always @(posedge _439) begin
        if (_437)
            f_tage1 <= _717;
        else
            f_tage1 <= _135;
    end
    assign _1620 = f_tage1 == _2500;
    assign _1621 = ~ _1620;
    assign _1615 = f_changed[1:1];
    assign _1622 = _1615 & _1621;
    assign _1623 = _1622 & f_tick;
    assign _1626 = _1623 ? _1625 : f_tage1;
    assign _1612 = f_changed[1:1];
    assign _1613 = ~ _1612;
    assign _1611 = f_chg_now[1:1];
    assign _1614 = _1611 & _1613;
    assign _1629 = _1614 ? _1628 : _1626;
    assign _1608 = f_changed_all[1:1];
    assign _1609 = f_in_fetch & _1608;
    assign _1630 = _1609 ? _1629 : _717;
    assign _1606 = _1427[1:1];
    assign _1631 = _1606 ? _1630 : _717;
    assign _1658 = _1631 < _1657;
    assign _1659 = _1658 ? _1657 : _1631;
    assign _1600 = { _3584,
                     f_tick };
    assign _1597 = f_tage2 + _758;
    assign _3935 = _1277 == _2760;
    assign _3937 = _3935 ? _717 : f_tage2;
    assign _3934 = _1277 == _2759;
    assign _3938 = _3934 ? _1601 : _3937;
    assign _136 = _3938;
    always @(posedge _439) begin
        if (_437)
            f_tage2 <= _717;
        else
            f_tage2 <= _136;
    end
    assign _1592 = f_tage2 == _2500;
    assign _1593 = ~ _1592;
    assign _1587 = f_changed[2:2];
    assign _1594 = _1587 & _1593;
    assign _1595 = _1594 & f_tick;
    assign _1598 = _1595 ? _1597 : f_tage2;
    assign _1584 = f_changed[2:2];
    assign _1585 = ~ _1584;
    assign _1583 = f_chg_now[2:2];
    assign _1586 = _1583 & _1585;
    assign _1601 = _1586 ? _1600 : _1598;
    assign _1580 = f_changed_all[2:2];
    assign _1581 = f_in_fetch & _1580;
    assign _1602 = _1581 ? _1601 : _717;
    assign _1578 = _1427[2:2];
    assign _1603 = _1578 ? _1602 : _717;
    assign _1574 = { _3584,
                     f_tick };
    assign _1571 = f_tage3 + _758;
    assign _3940 = _1277 == _2760;
    assign _3942 = _3940 ? _717 : f_tage3;
    assign _3939 = _1277 == _2759;
    assign _3943 = _3939 ? _1575 : _3942;
    assign _137 = _3943;
    always @(posedge _439) begin
        if (_437)
            f_tage3 <= _717;
        else
            f_tage3 <= _137;
    end
    assign _1566 = f_tage3 == _2500;
    assign _1567 = ~ _1566;
    assign _1561 = f_changed[3:3];
    assign _1568 = _1561 & _1567;
    assign _1569 = _1568 & f_tick;
    assign _1572 = _1569 ? _1571 : f_tage3;
    assign _1558 = f_changed[3:3];
    assign _1559 = ~ _1558;
    assign _1557 = f_chg_now[3:3];
    assign _1560 = _1557 & _1559;
    assign _1575 = _1560 ? _1574 : _1572;
    assign _1554 = f_changed_all[3:3];
    assign _1555 = f_in_fetch & _1554;
    assign _1576 = _1555 ? _1575 : _717;
    assign _1552 = _1427[3:3];
    assign _1577 = _1552 ? _1576 : _717;
    assign _1604 = _1577 < _1603;
    assign _1605 = _1604 ? _1603 : _1577;
    assign _1660 = _1605 < _1659;
    assign _1661 = _1660 ? _1659 : _1605;
    assign _1544 = { _3584,
                     f_tick };
    assign _1541 = f_tage4 + _758;
    assign _3945 = _1277 == _2760;
    assign _3947 = _3945 ? _717 : f_tage4;
    assign _3944 = _1277 == _2759;
    assign _3948 = _3944 ? _1545 : _3947;
    assign _138 = _3948;
    always @(posedge _439) begin
        if (_437)
            f_tage4 <= _717;
        else
            f_tage4 <= _138;
    end
    assign _1536 = f_tage4 == _2500;
    assign _1537 = ~ _1536;
    assign _1531 = f_changed[4:4];
    assign _1538 = _1531 & _1537;
    assign _1539 = _1538 & f_tick;
    assign _1542 = _1539 ? _1541 : f_tage4;
    assign _1528 = f_changed[4:4];
    assign _1529 = ~ _1528;
    assign _1527 = f_chg_now[4:4];
    assign _1530 = _1527 & _1529;
    assign _1545 = _1530 ? _1544 : _1542;
    assign _1524 = f_changed_all[4:4];
    assign _1525 = f_in_fetch & _1524;
    assign _1546 = _1525 ? _1545 : _717;
    assign _1522 = _1427[4:4];
    assign _1547 = _1522 ? _1546 : _717;
    assign _1518 = { _3584,
                     f_tick };
    assign _1515 = f_tage5 + _758;
    assign _3950 = _1277 == _2760;
    assign _3952 = _3950 ? _717 : f_tage5;
    assign _3949 = _1277 == _2759;
    assign _3953 = _3949 ? _1519 : _3952;
    assign _139 = _3953;
    always @(posedge _439) begin
        if (_437)
            f_tage5 <= _717;
        else
            f_tage5 <= _139;
    end
    assign _1510 = f_tage5 == _2500;
    assign _1511 = ~ _1510;
    assign _1505 = f_changed[5:5];
    assign _1512 = _1505 & _1511;
    assign _1513 = _1512 & f_tick;
    assign _1516 = _1513 ? _1515 : f_tage5;
    assign _1502 = f_changed[5:5];
    assign _1503 = ~ _1502;
    assign _1501 = f_chg_now[5:5];
    assign _1504 = _1501 & _1503;
    assign _1519 = _1504 ? _1518 : _1516;
    assign _1498 = f_changed_all[5:5];
    assign _1499 = f_in_fetch & _1498;
    assign _1520 = _1499 ? _1519 : _717;
    assign _1496 = _1427[5:5];
    assign _1521 = _1496 ? _1520 : _717;
    assign _1548 = _1521 < _1547;
    assign _1549 = _1548 ? _1547 : _1521;
    assign _1490 = { _3584,
                     f_tick };
    assign _1487 = f_tage6 + _758;
    assign _3955 = _1277 == _2760;
    assign _3957 = _3955 ? _717 : f_tage6;
    assign _3954 = _1277 == _2759;
    assign _3958 = _3954 ? _1491 : _3957;
    assign _140 = _3958;
    always @(posedge _439) begin
        if (_437)
            f_tage6 <= _717;
        else
            f_tage6 <= _140;
    end
    assign _1482 = f_tage6 == _2500;
    assign _1483 = ~ _1482;
    assign _1477 = f_changed[6:6];
    assign _1484 = _1477 & _1483;
    assign _1485 = _1484 & f_tick;
    assign _1488 = _1485 ? _1487 : f_tage6;
    assign _1474 = f_changed[6:6];
    assign _1475 = ~ _1474;
    assign _1473 = f_chg_now[6:6];
    assign _1476 = _1473 & _1475;
    assign _1491 = _1476 ? _1490 : _1488;
    assign _1470 = f_changed_all[6:6];
    assign _1471 = f_in_fetch & _1470;
    assign _1492 = _1471 ? _1491 : _717;
    assign _1468 = _1427[6:6];
    assign _1493 = _1468 ? _1492 : _717;
    assign _1464 = { _3584,
                     f_tick };
    assign _1461 = f_tage7 + _758;
    assign _3960 = _1277 == _2760;
    assign _3962 = _3960 ? _717 : f_tage7;
    assign _3959 = _1277 == _2759;
    assign _3963 = _3959 ? _1465 : _3962;
    assign _141 = _3963;
    always @(posedge _439) begin
        if (_437)
            f_tage7 <= _717;
        else
            f_tage7 <= _141;
    end
    assign _1442 = f_tage7 == _2500;
    assign _1443 = ~ _1442;
    assign _1437 = f_changed[7:7];
    assign _1444 = _1437 & _1443;
    assign _1459 = _1444 & f_tick;
    assign _1462 = _1459 ? _1461 : f_tage7;
    assign _1434 = f_changed[7:7];
    assign _1435 = ~ _1434;
    assign _1433 = f_chg_now[7:7];
    assign _1436 = _1433 & _1435;
    assign _1465 = _1436 ? _1464 : _1462;
    assign _1430 = f_changed_all[7:7];
    assign _1431 = f_in_fetch & _1430;
    assign _1466 = _1431 ? _1465 : _717;
    assign _3970 = f_shadow0[63:0];
    assign _3969 = _1332[63:0];
    assign _3971 = _1317 ? _3970 : _3969;
    assign _3968 = f_shadow0[127:64];
    assign _3972 = { _3968,
                     _3971 };
    assign _3966 = f_beat_r == _758;
    assign _3967 = _3966 ? _250 : _1332;
    assign _3973 = _1388 ? _3972 : _3967;
    assign _3964 = _1277 == _2759;
    assign _3974 = _3964 ? _3973 : _1332;
    assign _142 = _3974;
    always @(posedge _439) begin
        if (_437)
            _1332 <= _1322;
        else
            _1332 <= _142;
    end
    assign _1415 = f_beat_r == _758;
    assign _1416 = f_in_fetch & _1415;
    assign _1417 = _1416 ? _250 : _1332;
    assign _1421 = _1388 ? f_shadow0 : _1417;
    assign _3975 = f_pf_got[1:0];
    assign _3977 = _3975 == _2759;
    assign _3978 = f_pf_infl & _3977;
    assign _3979 = _3978 ? _250 : f_shadow1;
    assign _143 = _3979;
    always @(posedge _439) begin
        if (_437)
            f_shadow1 <= _1322;
        else
            f_shadow1 <= _143;
    end
    assign _3982 = f_beat_r == _719;
    assign _3983 = _3982 ? _250 : _1329;
    assign _3984 = _1388 ? f_shadow1 : _3983;
    assign _3980 = _1277 == _2759;
    assign _3985 = _3980 ? _3984 : _1329;
    assign _144 = _3985;
    always @(posedge _439) begin
        if (_437)
            _1329 <= _1322;
        else
            _1329 <= _144;
    end
    assign _1407 = f_beat_r == _719;
    assign _1408 = f_in_fetch & _1407;
    assign _1409 = _1408 ? _250 : _1329;
    assign _1413 = _1388 ? f_shadow1 : _1409;
    assign _3986 = f_pf_got[1:0];
    assign _3988 = _3986 == _2760;
    assign _3989 = f_pf_infl & _3988;
    assign _3990 = _3989 ? _250 : f_shadow2;
    assign _145 = _3990;
    always @(posedge _439) begin
        if (_437)
            f_shadow2 <= _1322;
        else
            f_shadow2 <= _145;
    end
    assign _3993 = f_beat_r == _2506;
    assign _3994 = _3993 ? _250 : _1326;
    assign _3995 = _1388 ? f_shadow2 : _3994;
    assign _3991 = _1277 == _2759;
    assign _3996 = _3991 ? _3995 : _1326;
    assign _146 = _3996;
    always @(posedge _439) begin
        if (_437)
            _1326 <= _1322;
        else
            _1326 <= _146;
    end
    assign _1399 = f_beat_r == _2506;
    assign _1400 = f_in_fetch & _1399;
    assign _1401 = _1400 ? _250 : _1326;
    assign _1405 = _1388 ? f_shadow2 : _1401;
    assign _3997 = f_pf_got[1:0];
    assign _3999 = _3997 == _2675;
    assign _4000 = f_pf_infl & _3999;
    assign _4001 = _4000 ? _250 : f_shadow3;
    assign _147 = _4001;
    always @(posedge _439) begin
        if (_437)
            f_shadow3 <= _1322;
        else
            f_shadow3 <= _147;
    end
    assign _1396 = f_pf_infl ? _250 : f_shadow3;
    assign _1390 = f_beat_r == _720;
    assign _1391 = f_in_fetch & _1390;
    assign _1392 = _1391 ? _250 : _1323;
    assign _1397 = _1388 ? _1396 : _1392;
    assign _1422 = { _1397,
                     _1405,
                     _1413,
                     _1421 };
    assign _1423 = _1422[175:64];
    assign _1427 = _1423[23:16];
    assign _1428 = _1427[7:7];
    assign _1467 = _1428 ? _1466 : _717;
    assign _1494 = _1467 < _1493;
    assign _1495 = _1494 ? _1493 : _1467;
    assign _1550 = _1495 < _1549;
    assign _1551 = _1550 ? _1549 : _1495;
    assign _1662 = _1551 < _1661;
    assign _1663 = _1662 ? _1661 : _1551;
    always @(posedge _439) begin
        if (_437)
            f_adjage0 <= _717;
        else
            f_adjage0 <= _1663;
    end
    always @* begin
        case (f_winner)
        0:
            _3917 <= f_adjage0;
        1:
            _3917 <= f_adjage1;
        2:
            _3917 <= f_adjage2;
        default:
            _3917 <= f_adjage3;
        endcase
    end
    assign _3919 = f_entry_now ? _717 : _3917;
    assign _6214 = { _2730,
                     _3919 };
    assign _6211 = _1378 + _6266;
    assign _6207 = _1378 == _2712;
    assign _6208 = ~ _6207;
    assign _1456 = 9'b111111111;
    assign _1457 = _1449 == _1456;
    assign _1454 = 6'b111111;
    assign _1453 = _1449[5:0];
    assign _1455 = _1453 == _1454;
    assign _4002 = 9'b000000001;
    assign _4003 = _1449 + _4002;
    assign _4005 = _2533 ? _2750 : _4003;
    assign _148 = _4005;
    always @(posedge _439) begin
        if (_437)
            _1449 <= _2750;
        else
            _1449 <= _148;
    end
    assign _1450 = _1449[2:0];
    assign _1452 = _1450 == _2500;
    assign _1446 = _1445[63:62];
    always @* begin
        case (_1446)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _1452;
        2:
            f_tick <= _1455;
        default:
            f_tick <= _1457;
        endcase
    end
    assign _6209 = f_tick & _6208;
    assign _6212 = _6209 ? _6211 : _1378;
    assign _4067 = f_pf_got + _758;
    assign _4068 = f_pf_infl ? _4067 : f_pf_got;
    assign _4070 = _4065 ? _717 : _4068;
    assign _4071 = _4009 ? _717 : _4070;
    assign _149 = _4071;
    always @(posedge _439) begin
        if (_437)
            f_pf_got <= _717;
        else
            f_pf_got <= _149;
    end
    assign _6199 = f_pf_got[1:0];
    assign _6201 = _6199 == _3584;
    assign _6188 = _1305 & f_fetch_rd;
    assign _5235 = f_pf_n[2:2];
    assign _5236 = ~ _5235;
    assign _5230 = ~ _5229;
    assign _5224 = f_pkt_tx_req1 | _5223;
    assign _5225 = ~ _5224;
    assign _5201 = f_pkt_tx_req0 | _4193;
    assign _5202 = ~ _5201;
    assign _6184 = f_pkt_gh & _5381;
    assign _6182 = f_pkt_g1 & _5223;
    assign _4189 = ~ _4188;
    assign _4184 = ~ _4183;
    assign _6164 = ~ _408;
    assign _6165 = _413 & _6164;
    assign _6166 = _6165 | _1079;
    assign _6169 = _6166 ? _2759 : _2760;
    assign _6157 = ~ _1101;
    assign _6158 = _1093 & _6157;
    assign _6159 = _545 | _6158;
    assign _6160 = _6159 | _6149;
    assign _6162 = _6160 ? _2760 : _6156;
    assign _6143 = g_run_0 + _758;
    assign _6140 = g_run_0 + _758;
    assign _6136 = vdd == g_last_0;
    assign _6134 = g_run_0 == _717;
    assign _6135 = ~ _6134;
    assign _6137 = _6135 & _6136;
    assign _6141 = _6137 ? _6140 : _758;
    assign _6132 = _390 == _2760;
    assign _6144 = _6132 ? _6143 : _6141;
    assign _6145 = _6144 == _155;
    assign _6126 = g_run_0 + _758;
    assign _6122 = gnd == g_last_0;
    assign _6120 = g_run_0 == _717;
    assign _6121 = ~ _6120;
    assign _6123 = _6121 & _6122;
    assign _6127 = _6123 ? _6126 : _758;
    assign _6118 = _390 == _2760;
    assign _6129 = _6118 ? _717 : _6127;
    assign _6130 = _6129 == _155;
    assign _6146 = _748 ? _6145 : _6130;
    assign _6147 = _725 & _6146;
    assign _6148 = ~ _6147;
    assign _6113 = 6'b000001;
    assign _6114 = g_left_0 == _6113;
    assign _6111 = 6'b000000;
    assign _6112 = g_left_0 == _6111;
    assign _6115 = _5058 ? _6114 : _6112;
    assign _6107 = g_cnt_0 + _6266;
    assign _6108 = _6107 == _1054;
    assign _6105 = g_cnt_0 == _1054;
    assign _6109 = _1056 ? _6108 : _6105;
    assign _6103 = ~ _757;
    assign _6104 = _700 & _6103;
    assign _6110 = _6104 & _6109;
    assign _6116 = _6110 & _6115;
    assign _6149 = _6116 & _6148;
    assign _6151 = _6149 ? _2675 : _6102;
    assign _6153 = _757 ? _3584 : _6151;
    assign _6099 = _1101 ? _6097 : _2675;
    assign _6093 = _537 & _535;
    assign _6095 = _6093 ? _2760 : g_mode_0;
    assign _6097 = _1081 ? _2760 : _6095;
    assign _6100 = _1093 ? _6099 : _6097;
    assign _6102 = _715 ? _3584 : _6100;
    assign _677 = _671 == _2268;
    assign _674 = _592 == _671;
    assign _665 = _402[15:2];
    assign _666 = { _3584,
                    _665 };
    assign _662 = _402[15:1];
    assign _663 = { _2438,
                    _662 };
    assign _667 = _663 + _666;
    assign _659 = _402[15:1];
    assign _660 = { _2438,
                    _659 };
    assign _657 = _413 & _539;
    assign _668 = _657 ? _667 : _660;
    always @(posedge _439) begin
        if (_437)
            _671 <= _2268;
        else
            _671 <= _668;
    end
    assign _672 = g_ph_0 == _671;
    assign _656 = ~ _655;
    assign _673 = _656 & _672;
    assign _648 = ~ g_hoff_0;
    assign _625 = _622[17:0];
    assign _621 = 19'b0000000000000000000;
    assign _619 = _555 + _557;
    always @(posedge _439) begin
        if (_437)
            _622 <= _621;
        else
            _622 <= _619;
    end
    assign _623 = _622[18:18];
    assign _624 = ~ _623;
    assign _626 = { _624,
                    _625 };
    assign _617 = _609[17:0];
    assign _615 = _609[18:18];
    assign _616 = ~ _615;
    assign _618 = { _616,
                    _617 };
    assign _627 = _618 < _626;
    assign _612 = _609[17:0];
    assign _607 = ~ _586;
    assign _606 = ~ _605;
    assign _608 = _606 & _607;
    assign _602 = { gnd,
                    g_ph_0 };
    assign _595 = g_ph_0 == _2268;
    assign _596 = { _595,
                    _595 };
    assign _597 = { _596,
                    _596 };
    assign _598 = { _597,
                    _597 };
    assign _599 = { _598,
                    _598 };
    assign _600 = { _599,
                    _595 };
    assign _593 = { gnd,
                    _592 };
    assign _601 = _593 | _600;
    assign _585 = ~ _584;
    assign _6089 = ~ g_hoff_0;
    assign _6086 = _537 & _535;
    assign _6087 = _6086 & _539;
    assign _6088 = _6087 ? _584 : g_hoff_0;
    assign _651 = _635 < g_ph_0;
    assign _652 = ~ _651;
    assign _592 = g_ph_0 - _6266;
    assign _6072 = g_ph_0 + _6266;
    assign _6073 = _655 ? _6072 : g_ph_0;
    assign _6074 = _649 ? _592 : _6073;
    assign _6076 = _542 ? _2268 : _6074;
    assign _6078 = _6076 + _6266;
    assign _4103 = _4099 == _2220;
    assign _4095 = { gnd,
                     _402 };
    always @(posedge _439) begin
        if (_437)
            _4098 <= _2220;
        else
            _4098 <= _4095;
    end
    assign _4090 = 17'b00000000000000001;
    assign _4089 = { gnd,
                     _402 };
    assign _4091 = _4089 - _4090;
    always @(posedge _439) begin
        if (_437)
            _4094 <= _2220;
        else
            _4094 <= _4091;
    end
    assign _151 = host_lane0_div_frac;
    assign _4107 = { gnd,
                     _151 };
    assign _4109 = _4108[7:0];
    assign _4110 = _4105 ? _4109 : _4080;
    assign _4111 = _4077 ? _4110 : _4080;
    assign _4113 = _507 ? _480 : _4111;
    assign _152 = _4113;
    always @(posedge _439) begin
        if (_437)
            _4080 <= _480;
        else
            _4080 <= _152;
    end
    assign _4106 = { gnd,
                     _4080 };
    assign _4108 = _4106 + _4107;
    assign _4114 = _4108[8:8];
    assign _4115 = _4105 ? _4114 : g_extra;
    assign _4116 = _4077 ? _4115 : g_extra;
    assign _4118 = _507 ? _2438 : _4116;
    assign _153 = _4118;
    always @(posedge _439) begin
        if (_437)
            g_extra <= _2438;
        else
            g_extra <= _153;
    end
    assign _4099 = g_extra ? _4098 : _4094;
    assign _4085 = { gnd,
                     g_ph_0 };
    assign _4100 = _4085 == _4099;
    assign _4083 = ~ _655;
    assign _4082 = ~ _649;
    assign _4084 = _4082 & _4083;
    assign _4101 = _4084 & _4100;
    assign _4104 = _542 ? _4103 : _4101;
    assign _4081 = ~ _408;
    assign _4105 = _4081 & _4104;
    assign _6080 = _4105 ? _2268 : _6078;
    assign _4076 = ~ _408;
    assign _6069 = ~ _2614;
    assign _6062 = _4188 ? _2440 : _4183;
    assign _2413 = ~ _2412;
    assign _2406 = g_bitpos_0 == _717;
    assign _155 = host_lane0_stuff_len;
    assign _6051 = g_run_0 + _758;
    assign _6052 = _748 ? _6051 : _717;
    assign _6047 = g_run_0 + _758;
    assign _6043 = _748 == g_last_0;
    assign _6041 = g_run_0 == _717;
    assign _6042 = ~ _6041;
    assign _6044 = _6042 & _6043;
    assign _6048 = _6044 ? _6047 : _758;
    assign _6039 = _390 == _2760;
    assign _6053 = _6039 ? _6052 : _6048;
    assign _6054 = _757 ? _6037 : _6053;
    assign _6033 = g_run_0 + _758;
    assign _6034 = _4994 ? _6033 : _717;
    assign _6029 = g_run_0 + _758;
    assign _6025 = _4994 == g_last_0;
    assign _6023 = g_run_0 == _717;
    assign _6024 = ~ _6023;
    assign _6026 = _6024 & _6025;
    assign _6030 = _6026 ? _6029 : _758;
    assign _6021 = _390 == _2760;
    assign _6035 = _6021 ? _6034 : _6030;
    assign _4137 = _4136 ? _4134 : g_lim;
    assign _4138 = g_len_cap ? _4137 : g_lim;
    assign _156 = _4138;
    always @(posedge _439) begin
        if (_437)
            g_lim <= _480;
        else
            g_lim <= _156;
    end
    assign _1053 = { _480,
                     g_lim };
    assign _158 = host_lane0_frame_bits;
    assign _4129 = g_sr_0[3:0];
    assign _160 = host_lane0_len_max;
    assign _4130 = _160 < _4129;
    assign _4131 = _4130 ? _160 : _4129;
    assign _4133 = { _2438,
                     _4131,
                     _717 };
    assign _4124 = { _3584,
                     _367 };
    assign _4134 = _4124 + _4133;
    assign _4135 = { _480,
                     _4134 };
    assign _4136 = _4135 < _158;
    assign _4159 = _4136 ? _2440 : g_len_known;
    assign _4145 = g_cnt_0[5:0];
    assign _4146 = _4145 == _374;
    assign _4141 = g_cnt_0[15:6];
    assign _4143 = _4141 == _2727;
    assign _4139 = ~ _376;
    assign _162 = host_lane0_len_en;
    assign _4140 = _162 & _4139;
    assign _4144 = _4140 & _4143;
    assign _4147 = _4144 & _4146;
    assign _4149 = _4147 ? _2440 : g_len_cap;
    assign _4150 = _1056 ? _4149 : g_len_cap;
    assign _4151 = _1041 ? _4150 : g_len_cap;
    assign _4152 = _757 ? g_len_cap : _4151;
    assign _4153 = _700 ? _4152 : g_len_cap;
    assign _4155 = g_len_cap ? _2438 : _4153;
    assign _4157 = _507 ? _2438 : _4155;
    assign _163 = _4157;
    always @(posedge _439) begin
        if (_437)
            g_len_cap <= _2438;
        else
            g_len_cap <= _163;
    end
    assign _4160 = g_len_cap ? _4159 : g_len_known;
    assign _4162 = _507 ? _2438 : _4160;
    assign _164 = _4162;
    always @(posedge _439) begin
        if (_437)
            g_len_known <= _2438;
        else
            g_len_known <= _164;
    end
    assign _1054 = g_len_known ? _1053 : _158;
    assign _6013 = g_cnt_0 + _6266;
    assign _6014 = _1056 ? _6013 : _6011;
    assign _6015 = _1041 ? _6014 : _6011;
    assign _5988 = _757 ? _5987 : _748;
    assign _4991 = _4983[7:7];
    assign _4990 = _4983[6:6];
    assign _4989 = _4983[5:5];
    assign _4988 = _4983[4:4];
    assign _4987 = _4983[3:3];
    assign _4986 = _4983[2:2];
    assign _4985 = _4983[1:1];
    assign _4981 = _4973[7:7];
    assign _4980 = _4973[6:6];
    assign _4979 = _4973[5:5];
    assign _4978 = _4973[4:4];
    assign _4977 = _4973[3:3];
    assign _4976 = _4973[2:2];
    assign _4975 = _4973[1:1];
    assign _4196 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4198 = _4170 ? _2438 : _4196;
    assign _4200 = _4168 ? _2438 : _4198;
    assign _165 = _4200;
    always @(posedge _439) begin
        if (_437)
            _4188 <= _2438;
        else
            _4188 <= _165;
    end
    assign _4204 = _4188 ? _501 : _4203;
    assign _166 = _4204;
    always @(posedge _439) begin
        if (_437)
            _4203 <= _480;
        else
            _4203 <= _166;
    end
    assign _167 = _4203;
    assign _4968 = ~ _413;
    assign _4969 = _415 & _4968;
    assign _4970 = _4969 ? _167 : _4425;
    assign _168 = _4183;
    assign _2411 = ~ _168;
    assign _5889 = _362 + _6113;
    assign _5887 = _362 - _6113;
    assign _5890 = _4230 ? _5889 : _5887;
    assign _1125 = 6'b100000;
    assign _1126 = _362 == _1125;
    assign _4229 = ~ _1126;
    assign _4226 = ~ _360;
    assign _170 = host_tx_push;
    assign _4227 = _170 & _4226;
    assign _5883 = _5474 ? _1156 : _2438;
    assign _1236 = _342 & _356;
    assign _1237 = ~ _1236;
    assign _1230 = ~ g_rx_push;
    assign _1224 = g_bitpos + _758;
    assign _1219 = ~ _985;
    assign g_tx_bit = _1209 & _1217;
    assign _1220 = g_tx_bit & _1219;
    assign _1221 = _1220 & g_data_left;
    assign _1222 = _1181 | _1221;
    assign _1225 = _1222 ? _1224 : g_bitpos;
    assign _1227 = _1225 == _717;
    assign _1228 = ~ _1227;
    assign _1193 = _1192 & _356;
    assign _1229 = _1193 & _1228;
    assign _1231 = _1229 & _1230;
    always @(posedge _439) begin
        if (_437)
            _1234 <= _2438;
        else
            _1234 <= _1231;
    end
    assign _1186 = g_bitpos == _2500;
    assign _1177 = g_cnt[5:0];
    assign _1178 = _1177 < _185;
    assign _1179 = ~ _1178;
    assign _1173 = g_cnt[15:6];
    assign _1175 = _1173 == _2727;
    assign _1176 = ~ _1175;
    assign _1180 = _1176 | _1179;
    assign _5871 = ~ _352;
    assign _5872 = _356 & _5871;
    assign _5873 = _5872 | _1195;
    assign _5876 = _5873 ? _2759 : _2760;
    assign _5864 = ~ _1217;
    assign _5865 = _1209 & _5864;
    assign _5866 = _804 | _5865;
    assign _5867 = _5866 | _5856;
    assign _5869 = _5867 ? _2760 : _5863;
    assign _5850 = g_run + _758;
    assign _5847 = g_run + _758;
    assign _5843 = vdd == g_last;
    assign _5841 = g_run == _717;
    assign _5842 = ~ _5841;
    assign _5844 = _5842 & _5843;
    assign _5848 = _5844 ? _5847 : _758;
    assign _5839 = _334 == _2760;
    assign _5851 = _5839 ? _5850 : _5848;
    assign _5852 = _5851 == _178;
    assign _5833 = g_run + _758;
    assign _5829 = gnd == g_last;
    assign _5827 = g_run == _717;
    assign _5828 = ~ _5827;
    assign _5830 = _5828 & _5829;
    assign _5834 = _5830 ? _5833 : _758;
    assign _5825 = _334 == _2760;
    assign _5836 = _5825 ? _717 : _5834;
    assign _5837 = _5836 == _178;
    assign _5853 = _1003 ? _5852 : _5837;
    assign _5854 = _980 & _5853;
    assign _5855 = ~ _5854;
    assign _5821 = g_left == _6113;
    assign _5819 = g_left == _6111;
    assign _5822 = _4924 ? _5821 : _5819;
    assign _5814 = g_cnt + _6266;
    assign _5815 = _5814 == _1170;
    assign _5812 = g_cnt == _1170;
    assign _5816 = _1172 ? _5815 : _5812;
    assign _5810 = ~ _1012;
    assign _5811 = _955 & _5810;
    assign _5817 = _5811 & _5816;
    assign _5823 = _5817 & _5822;
    assign _5856 = _5823 & _5855;
    assign _5858 = _5856 ? _2675 : _5809;
    assign _5860 = _1012 ? _3584 : _5858;
    assign _5806 = _1217 ? _5804 : _2675;
    assign _5800 = _796 & _794;
    assign _5802 = _5800 ? _2760 : g_mode;
    assign _5804 = _1197 ? _2760 : _5802;
    assign _5807 = _1209 ? _5806 : _5804;
    assign _4451 = _1217 ? _4450 : _4207;
    assign _4452 = _1209 ? _4451 : _4207;
    assign _171 = _4452;
    always @(posedge _439) begin
        if (_437)
            _4207 <= _2438;
        else
            _4207 <= _171;
    end
    assign _4464 = ~ _4450;
    assign _4462 = ~ f_lane1_out;
    assign _4463 = _4450 ? f_lane1_out : _4462;
    always @* begin
        case (_350)
        0:
            _4465 <= _4450;
        1:
            _4465 <= _4463;
        2:
            _4465 <= _4464;
        default:
            _4465 <= _4450;
        endcase
    end
    assign _4466 = _1217 ? _4465 : _2440;
    assign _4467 = _1209 ? _4466 : f_lane1_out;
    assign _4459 = ~ _1208;
    assign _4456 = _350 == _2760;
    assign _4453 = ~ _356;
    assign _4454 = _774 & _4453;
    assign _4457 = _4454 & _4456;
    assign _4458 = _4457 & _954;
    assign _4460 = _4458 & _4459;
    assign _4468 = _4460 ? _4207 : _4467;
    assign _4470 = _970 ? _2440 : _4468;
    assign _4472 = _1192 ? _2440 : _4470;
    assign _4474 = _769 ? _2440 : _4472;
    assign _4476 = _767 ? _2440 : _4474;
    assign _172 = _4476;
    always @(posedge _439) begin
        if (_437)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _172;
    end
    assign _968 = _787 == f_lane1_out;
    assign _969 = ~ _968;
    assign _932 = _926 == _2268;
    assign _929 = _847 == _926;
    assign _920 = _346[15:2];
    assign _921 = { _3584,
                    _920 };
    assign _917 = _346[15:1];
    assign _918 = { _2438,
                    _917 };
    assign _922 = _918 + _921;
    assign _914 = _346[15:1];
    assign _915 = { _2438,
                    _914 };
    assign _912 = _356 & _798;
    assign _923 = _912 ? _922 : _915;
    always @(posedge _439) begin
        if (_437)
            _926 <= _2268;
        else
            _926 <= _923;
    end
    assign _927 = g_ph == _926;
    assign _911 = ~ _910;
    assign _928 = _911 & _927;
    assign _903 = ~ g_hoff;
    assign _880 = _877[17:0];
    assign _874 = _814 + _816;
    always @(posedge _439) begin
        if (_437)
            _877 <= _621;
        else
            _877 <= _874;
    end
    assign _878 = _877[18:18];
    assign _879 = ~ _878;
    assign _881 = { _879,
                    _880 };
    assign _872 = _864[17:0];
    assign _870 = _864[18:18];
    assign _871 = ~ _870;
    assign _873 = { _871,
                    _872 };
    assign _882 = _873 < _881;
    assign _867 = _864[17:0];
    assign _862 = ~ _842;
    assign _861 = ~ _860;
    assign _863 = _861 & _862;
    assign _857 = { gnd,
                    g_ph };
    assign _850 = g_ph == _2268;
    assign _851 = { _850,
                    _850 };
    assign _852 = { _851,
                    _851 };
    assign _853 = { _852,
                    _852 };
    assign _854 = { _853,
                    _853 };
    assign _855 = { _854,
                    _850 };
    assign _848 = { gnd,
                    _847 };
    assign _856 = _848 | _855;
    assign _841 = ~ _840;
    assign _5796 = ~ g_hoff;
    assign _5793 = _796 & _794;
    assign _5794 = _5793 & _798;
    assign _5795 = _5794 ? _840 : g_hoff;
    assign _906 = _890 < g_ph;
    assign _907 = ~ _906;
    assign _847 = g_ph - _6266;
    assign _5779 = g_ph + _6266;
    assign _5780 = _910 ? _5779 : g_ph;
    assign _5781 = _904 ? _847 : _5780;
    assign _5783 = _801 ? _2268 : _5781;
    assign _5785 = _5783 + _6266;
    assign _4508 = _4504 == _2220;
    assign _4500 = { gnd,
                     _346 };
    always @(posedge _439) begin
        if (_437)
            _4503 <= _2220;
        else
            _4503 <= _4500;
    end
    assign _4494 = { gnd,
                     _346 };
    assign _4496 = _4494 - _4090;
    always @(posedge _439) begin
        if (_437)
            _4499 <= _2220;
        else
            _4499 <= _4496;
    end
    assign _174 = host_lane1_div_frac;
    assign _4512 = { gnd,
                     _174 };
    assign _4514 = _4513[7:0];
    assign _4515 = _4510 ? _4514 : _4485;
    assign _4516 = _4482 ? _4515 : _4485;
    assign _4518 = _769 ? _480 : _4516;
    assign _175 = _4518;
    always @(posedge _439) begin
        if (_437)
            _4485 <= _480;
        else
            _4485 <= _175;
    end
    assign _4511 = { gnd,
                     _4485 };
    assign _4513 = _4511 + _4512;
    assign _4519 = _4513[8:8];
    assign _4520 = _4510 ? _4519 : g_extra_0;
    assign _4521 = _4482 ? _4520 : g_extra_0;
    assign _4523 = _769 ? _2438 : _4521;
    assign _176 = _4523;
    always @(posedge _439) begin
        if (_437)
            g_extra_0 <= _2438;
        else
            g_extra_0 <= _176;
    end
    assign _4504 = g_extra_0 ? _4503 : _4499;
    assign _4490 = { gnd,
                     g_ph };
    assign _4505 = _4490 == _4504;
    assign _4488 = ~ _910;
    assign _4487 = ~ _904;
    assign _4489 = _4487 & _4488;
    assign _4506 = _4489 & _4505;
    assign _4509 = _801 ? _4508 : _4506;
    assign _4486 = ~ _352;
    assign _4510 = _4486 & _4509;
    assign _5787 = _4510 ? _2268 : _5785;
    assign _4481 = ~ _352;
    assign _5776 = ~ _2590;
    assign _5769 = _5218 ? _2440 : _5213;
    assign _2429 = ~ _2428;
    assign _2422 = g_bitpos == _717;
    assign _178 = host_lane1_stuff_len;
    assign _5758 = g_run + _758;
    assign _5759 = _1003 ? _5758 : _717;
    assign _5754 = g_run + _758;
    assign _5750 = _1003 == g_last;
    assign _5748 = g_run == _717;
    assign _5749 = ~ _5748;
    assign _5751 = _5749 & _5750;
    assign _5755 = _5751 ? _5754 : _758;
    assign _5746 = _334 == _2760;
    assign _5760 = _5746 ? _5759 : _5755;
    assign _5761 = _1012 ? _5744 : _5760;
    assign _5740 = g_run + _758;
    assign _5741 = _4450 ? _5740 : _717;
    assign _5736 = g_run + _758;
    assign _5732 = _4450 == g_last;
    assign _5730 = g_run == _717;
    assign _5731 = ~ _5730;
    assign _5733 = _5731 & _5732;
    assign _5737 = _5733 ? _5736 : _758;
    assign _5728 = _334 == _2760;
    assign _5742 = _5728 ? _5741 : _5737;
    assign _4542 = _4541 ? _4539 : g_lim_0;
    assign _4543 = g_len_cap_0 ? _4542 : g_lim_0;
    assign _179 = _4543;
    always @(posedge _439) begin
        if (_437)
            g_lim_0 <= _480;
        else
            g_lim_0 <= _179;
    end
    assign _1169 = { _480,
                     g_lim_0 };
    assign _181 = host_lane1_frame_bits;
    assign _4534 = g_sr[3:0];
    assign _183 = host_lane1_len_max;
    assign _4535 = _183 < _4534;
    assign _4536 = _4535 ? _183 : _4534;
    assign _4538 = { _2438,
                     _4536,
                     _717 };
    assign _185 = host_lane1_skip;
    assign _4529 = { _3584,
                     _185 };
    assign _4539 = _4529 + _4538;
    assign _4540 = { _480,
                     _4539 };
    assign _4541 = _4540 < _181;
    assign _4564 = _4541 ? _2440 : g_len_known_0;
    assign _4550 = g_cnt[5:0];
    assign _4551 = _4550 == _318;
    assign _4546 = g_cnt[15:6];
    assign _4548 = _4546 == _2727;
    assign _4544 = ~ _320;
    assign _187 = host_lane1_len_en;
    assign _4545 = _187 & _4544;
    assign _4549 = _4545 & _4548;
    assign _4552 = _4549 & _4551;
    assign _4554 = _4552 ? _2440 : g_len_cap_0;
    assign _4555 = _1172 ? _4554 : g_len_cap_0;
    assign _4556 = _1157 ? _4555 : g_len_cap_0;
    assign _4557 = _1012 ? g_len_cap_0 : _4556;
    assign _4558 = _955 ? _4557 : g_len_cap_0;
    assign _4560 = g_len_cap_0 ? _2438 : _4558;
    assign _4562 = _769 ? _2438 : _4560;
    assign _188 = _4562;
    always @(posedge _439) begin
        if (_437)
            g_len_cap_0 <= _2438;
        else
            g_len_cap_0 <= _188;
    end
    assign _4565 = g_len_cap_0 ? _4564 : g_len_known_0;
    assign _4567 = _769 ? _2438 : _4565;
    assign _189 = _4567;
    always @(posedge _439) begin
        if (_437)
            g_len_known_0 <= _2438;
        else
            g_len_known_0 <= _189;
    end
    assign _1170 = g_len_known_0 ? _1169 : _181;
    assign _5720 = g_cnt + _6266;
    assign _5721 = _1172 ? _5720 : _5718;
    assign _5722 = _1157 ? _5721 : _5718;
    assign _5695 = _1012 ? _5694 : _1003;
    assign _4447 = _4439[7:7];
    assign _4446 = _4439[6:6];
    assign _4445 = _4439[5:5];
    assign _4444 = _4439[4:4];
    assign _4443 = _4439[3:3];
    assign _4442 = _4439[2:2];
    assign _4441 = _4439[1:1];
    assign _4437 = _4429[7:7];
    assign _4436 = _4429[6:6];
    assign _4435 = _4429[5:5];
    assign _4434 = _4429[4:4];
    assign _4433 = _4429[3:3];
    assign _4432 = _4429[2:2];
    assign _4431 = _4429[1:1];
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
    assign _5363 = f_pkt_g0 | f_pkt_g1;
    assign _5371 = _5363 | f_pkt_gh;
    assign _5362 = f_fetch_rd | f_sweeping;
    assign _5372 = _5362 | _5371;
    assign _5373 = _5372 | _5237;
    assign _5357 = f_store_we | f_rmw_go;
    assign _191 = host_rec_wdata;
    assign _5353 = _250[7:0];
    assign _5350 = _5258[3:0];
    assign _5352 = _5350 == _2698;
    assign _5354 = _5352 ? _5278 : _5353;
    assign _5348 = _250[15:8];
    assign _5345 = _5258[3:0];
    assign _5347 = _5345 == _3303;
    assign _5349 = _5347 ? _5278 : _5348;
    assign _5343 = _250[23:16];
    assign _5341 = 4'b0010;
    assign _5340 = _5258[3:0];
    assign _5342 = _5340 == _5341;
    assign _5344 = _5342 ? _5278 : _5343;
    assign _5338 = _250[31:24];
    assign _5336 = 4'b0011;
    assign _5335 = _5258[3:0];
    assign _5337 = _5335 == _5336;
    assign _5339 = _5337 ? _5278 : _5338;
    assign _5333 = _250[39:32];
    assign _5331 = 4'b0100;
    assign _5330 = _5258[3:0];
    assign _5332 = _5330 == _5331;
    assign _5334 = _5332 ? _5278 : _5333;
    assign _5328 = _250[47:40];
    assign _5326 = 4'b0101;
    assign _5325 = _5258[3:0];
    assign _5327 = _5325 == _5326;
    assign _5329 = _5327 ? _5278 : _5328;
    assign _5323 = _250[55:48];
    assign _5321 = 4'b0110;
    assign _5320 = _5258[3:0];
    assign _5322 = _5320 == _5321;
    assign _5324 = _5322 ? _5278 : _5323;
    assign _5318 = _250[63:56];
    assign _5316 = 4'b0111;
    assign _5315 = _5258[3:0];
    assign _5317 = _5315 == _5316;
    assign _5319 = _5317 ? _5278 : _5318;
    assign _5313 = _250[71:64];
    assign _5310 = _5258[3:0];
    assign _5312 = _5310 == _2347;
    assign _5314 = _5312 ? _5278 : _5313;
    assign _5308 = _250[79:72];
    assign _5306 = 4'b1001;
    assign _5305 = _5258[3:0];
    assign _5307 = _5305 == _5306;
    assign _5309 = _5307 ? _5278 : _5308;
    assign _5303 = _250[87:80];
    assign _5301 = 4'b1010;
    assign _5300 = _5258[3:0];
    assign _5302 = _5300 == _5301;
    assign _5304 = _5302 ? _5278 : _5303;
    assign _5298 = _250[95:88];
    assign _5296 = 4'b1011;
    assign _5295 = _5258[3:0];
    assign _5297 = _5295 == _5296;
    assign _5299 = _5297 ? _5278 : _5298;
    assign _5293 = _250[103:96];
    assign _5291 = 4'b1100;
    assign _5290 = _5258[3:0];
    assign _5292 = _5290 == _5291;
    assign _5294 = _5292 ? _5278 : _5293;
    assign _5288 = _250[111:104];
    assign _5286 = 4'b1101;
    assign _5285 = _5258[3:0];
    assign _5287 = _5285 == _5286;
    assign _5289 = _5287 ? _5278 : _5288;
    assign _5283 = _250[119:112];
    assign _5281 = 4'b1110;
    assign _5280 = _5258[3:0];
    assign _5282 = _5280 == _5281;
    assign _5284 = _5282 ? _5278 : _5283;
    assign _193 = host_pkt_wdata;
    assign _4575 = _4571 ? _193 : _4574;
    assign _194 = _4575;
    always @(posedge _439) begin
        if (_437)
            _4574 <= _480;
        else
            _4574 <= _194;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4579 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _196 = _4579;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wd1 <= _480;
        else
            f_pkt_wd1 <= _196;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4586 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _198 = _4586;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wd0 <= _480;
        else
            f_pkt_wd0 <= _198;
    end
    always @* begin
        case (_2575)
        0:
            _5278 <= f_pkt_wd0;
        1:
            _5278 <= f_pkt_wd1;
        2:
            _5278 <= _4574;
        default:
            _5278 <= _4574;
        endcase
    end
    assign _5277 = _250[127:120];
    assign _5275 = 4'b1111;
    assign _5274 = _5258[3:0];
    assign _5276 = _5274 == _5275;
    assign _5279 = _5276 ? _5278 : _5277;
    assign _5355 = { _5279,
                     _5284,
                     _5289,
                     _5294,
                     _5299,
                     _5304,
                     _5309,
                     _5314,
                     _5319,
                     _5324,
                     _5329,
                     _5334,
                     _5339,
                     _5344,
                     _5349,
                     _5354 };
    assign _5356 = f_store_we ? _191 : _5355;
    always @(posedge _439) begin
        if (_5357)
            _5358[_5273] <= _5356;
    end
    assign _5268 = f_pf_n[1:0];
    assign _5267 = f_beat_r[1:0];
    assign _5269 = _1305 ? _5268 : _5267;
    assign f_beat = { gnd,
                      _5269 };
    assign _5271 = f_beat[1:0];
    assign _5272 = { _1303,
                     _5271 };
    assign _4590 = f_sw_cnt + _3766;
    assign _4588 = _3753 ? _3762 : f_sw_cnt;
    assign _4591 = f_sweeping ? _4590 : _4588;
    assign _199 = _4591;
    always @(posedge _439) begin
        if (_437)
            f_sw_cnt <= _3762;
        else
            f_sw_cnt <= _199;
    end
    assign _5265 = f_sw_cnt[12:4];
    assign _201 = host_rec_waddr;
    assign _5261 = f_pf_n[1:0];
    assign _4058 = _4040 ? _1336 : _1806;
    assign _4057 = _4043 ? _1816 : _1826;
    assign _4059 = _4054 ? _4058 : _4057;
    assign _4055 = _4043 | _4045;
    assign _4054 = _4040 | _4041;
    assign _4056 = _4054 | _4055;
    assign _4060 = _4056 ? _4059 : _1826;
    assign _4051 = _4016 ? _1336 : _1806;
    assign _4050 = _4029 ? _1816 : _1826;
    assign _4052 = _4047 ? _4051 : _4050;
    assign _4048 = _4029 | _4036;
    assign _4047 = _4016 | _4022;
    assign _4049 = _4047 | _4048;
    assign _4053 = _4049 ? _4052 : _1826;
    assign _2233 = _1824[62:62];
    assign _2232 = _2230 == _2698;
    assign _2234 = _2232 & _2233;
    assign _2235 = _2234 & f_tx_last;
    assign _2236 = ~ _2235;
    assign _2230 = _1824[61:58];
    always @* begin
        case (_2230)
        0:
            _2237 <= _2236;
        1:
            _2237 <= _1700;
        2:
            _2237 <= _1704;
        3:
            _2237 <= _1708;
        4:
            _2237 <= f_tx_empty;
        5:
            _2237 <= _1124;
        6:
            _2237 <= f_flag6;
        7:
            _2237 <= _1728;
        8:
            _2237 <= _545;
        9:
            _2237 <= _1032;
        10:
            _2237 <= _1035;
        11:
            _2237 <= _1038;
        12:
            _2237 <= _804;
        13:
            _2237 <= _1022;
        14:
            _2237 <= _1736;
        default:
            _2237 <= _1028;
        endcase
    end
    assign _2238 = _2237 ^ _2233;
    assign _4034 = _1826 == _1303;
    assign _4035 = ~ _4034;
    assign _1825 = _1824[111:105];
    assign _1826 = ~ _1825;
    assign _4032 = _1826 == _2139;
    assign _4033 = ~ _4032;
    assign _4036 = _4033 & _4035;
    assign _4045 = _4036 & _2238;
    assign _2086 = _1814[62:62];
    assign _2085 = _2083 == _2698;
    assign _2087 = _2085 & _2086;
    assign _2088 = _2087 & f_tx_last;
    assign _2089 = ~ _2088;
    assign _2083 = _1814[61:58];
    always @* begin
        case (_2083)
        0:
            _2090 <= _2089;
        1:
            _2090 <= _1700;
        2:
            _2090 <= _1704;
        3:
            _2090 <= _1708;
        4:
            _2090 <= f_tx_empty;
        5:
            _2090 <= _1124;
        6:
            _2090 <= f_flag6;
        7:
            _2090 <= _1728;
        8:
            _2090 <= _545;
        9:
            _2090 <= _1032;
        10:
            _2090 <= _1035;
        11:
            _2090 <= _1038;
        12:
            _2090 <= _804;
        13:
            _2090 <= _1022;
        14:
            _2090 <= _1736;
        default:
            _2090 <= _1028;
        endcase
    end
    assign _2091 = _2090 ^ _2086;
    assign _4027 = _1816 == _1303;
    assign _4028 = ~ _4027;
    assign _1815 = _1814[111:105];
    assign _1816 = ~ _1815;
    assign _4025 = _1816 == _2139;
    assign _4026 = ~ _4025;
    assign _4029 = _4026 & _4028;
    assign _4043 = _4029 & _2091;
    assign _1939 = _1804[62:62];
    assign _1938 = _1936 == _2698;
    assign _1940 = _1938 & _1939;
    assign _1941 = _1940 & f_tx_last;
    assign _1942 = ~ _1941;
    assign _1936 = _1804[61:58];
    always @* begin
        case (_1936)
        0:
            _1943 <= _1942;
        1:
            _1943 <= _1700;
        2:
            _1943 <= _1704;
        3:
            _1943 <= _1708;
        4:
            _1943 <= f_tx_empty;
        5:
            _1943 <= _1124;
        6:
            _1943 <= f_flag6;
        7:
            _1943 <= _1728;
        8:
            _1943 <= _545;
        9:
            _1943 <= _1032;
        10:
            _1943 <= _1035;
        11:
            _1943 <= _1038;
        12:
            _1943 <= _804;
        13:
            _1943 <= _1022;
        14:
            _1943 <= _1736;
        default:
            _1943 <= _1028;
        endcase
    end
    assign _1944 = _1943 ^ _1939;
    assign _4020 = _1806 == _1303;
    assign _4021 = ~ _4020;
    assign _4018 = _1806 == _2139;
    assign _4019 = ~ _4018;
    assign _4022 = _4019 & _4021;
    assign _4041 = _4022 & _1944;
    assign _4595 = _1012 ? _2440 : _4593;
    assign _4593 = _970 ? _2440 : _1028;
    assign _4596 = _955 ? _4595 : _4593;
    assign _4598 = _769 ? _2438 : _4596;
    assign _4600 = _767 ? _2438 : _4598;
    assign _202 = _4600;
    always @(posedge _439) begin
        if (_437)
            _1028 <= _2438;
        else
            _1028 <= _202;
    end
    assign _4890 = _4619[7:0];
    assign _4891 = _4890 == _4689;
    assign _4856 = _4619[7:0];
    assign _4857 = _4856 + _4689;
    assign _4858 = { _480,
                     _4857 };
    assign _4852 = 16'b1010000000000001;
    assign _4850 = _4844[15:1];
    assign _4851 = { _2438,
                     _4850 };
    assign _4853 = _4851 ^ _4852;
    assign _4847 = _4844[15:1];
    assign _4848 = { _2438,
                     _4847 };
    assign _4840 = _4834[15:1];
    assign _4841 = { _2438,
                     _4840 };
    assign _4843 = _4841 ^ _4852;
    assign _4837 = _4834[15:1];
    assign _4838 = { _2438,
                     _4837 };
    assign _4830 = _4824[15:1];
    assign _4831 = { _2438,
                     _4830 };
    assign _4833 = _4831 ^ _4852;
    assign _4827 = _4824[15:1];
    assign _4828 = { _2438,
                     _4827 };
    assign _4820 = _4814[15:1];
    assign _4821 = { _2438,
                     _4820 };
    assign _4823 = _4821 ^ _4852;
    assign _4817 = _4814[15:1];
    assign _4818 = { _2438,
                     _4817 };
    assign _4810 = _4804[15:1];
    assign _4811 = { _2438,
                     _4810 };
    assign _4813 = _4811 ^ _4852;
    assign _4807 = _4804[15:1];
    assign _4808 = { _2438,
                     _4807 };
    assign _4800 = _4794[15:1];
    assign _4801 = { _2438,
                     _4800 };
    assign _4803 = _4801 ^ _4852;
    assign _4797 = _4794[15:1];
    assign _4798 = { _2438,
                     _4797 };
    assign _4790 = _4784[15:1];
    assign _4791 = { _2438,
                     _4790 };
    assign _4793 = _4791 ^ _4852;
    assign _4787 = _4784[15:1];
    assign _4788 = { _2438,
                     _4787 };
    assign _4780 = _4774[15:1];
    assign _4781 = { _2438,
                     _4780 };
    assign _4783 = _4781 ^ _4852;
    assign _4777 = _4774[15:1];
    assign _4778 = { _2438,
                     _4777 };
    assign _4773 = { _480,
                     _4689 };
    assign _4774 = _4619 ^ _4773;
    assign _4775 = _4774[0:0];
    assign _4784 = _4775 ? _4783 : _4778;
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
    assign _4768 = 8'b00000111;
    assign _4765 = _4760[6:0];
    assign _4767 = { _4765,
                     _2438 };
    assign _4769 = _4767 ^ _4768;
    assign _4762 = _4760[6:0];
    assign _4764 = { _4762,
                     _2438 };
    assign _4755 = _4750[6:0];
    assign _4757 = { _4755,
                     _2438 };
    assign _4759 = _4757 ^ _4768;
    assign _4752 = _4750[6:0];
    assign _4754 = { _4752,
                     _2438 };
    assign _4745 = _4740[6:0];
    assign _4747 = { _4745,
                     _2438 };
    assign _4749 = _4747 ^ _4768;
    assign _4742 = _4740[6:0];
    assign _4744 = { _4742,
                     _2438 };
    assign _4735 = _4730[6:0];
    assign _4737 = { _4735,
                     _2438 };
    assign _4739 = _4737 ^ _4768;
    assign _4732 = _4730[6:0];
    assign _4734 = { _4732,
                     _2438 };
    assign _4725 = _4720[6:0];
    assign _4727 = { _4725,
                     _2438 };
    assign _4729 = _4727 ^ _4768;
    assign _4722 = _4720[6:0];
    assign _4724 = { _4722,
                     _2438 };
    assign _4715 = _4710[6:0];
    assign _4717 = { _4715,
                     _2438 };
    assign _4719 = _4717 ^ _4768;
    assign _4712 = _4710[6:0];
    assign _4714 = { _4712,
                     _2438 };
    assign _4705 = _4700[6:0];
    assign _4707 = { _4705,
                     _2438 };
    assign _4709 = _4707 ^ _4768;
    assign _4702 = _4700[6:0];
    assign _4704 = { _4702,
                     _2438 };
    assign _4695 = _4690[6:0];
    assign _4697 = { _4695,
                     _2438 };
    assign _4699 = _4697 ^ _4768;
    assign _4692 = _4690[6:0];
    assign _4694 = { _4692,
                     _2438 };
    always @(posedge _439) begin
        if (_437)
            _4688 <= _480;
        else
            _4688 <= _4685;
    end
    assign _4622 = _209[2:2];
    assign _4689 = _4622 ? _4688 : f_eng_d;
    assign _4621 = _4619[7:0];
    assign _4690 = _4621 ^ _4689;
    assign _4691 = _4690[7:7];
    assign _4700 = _4691 ? _4699 : _4694;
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
    assign _4771 = { _480,
                     _4770 };
    assign _4615 = _4601 == _2760;
    assign _4618 = _4615 ? _2712 : _2268;
    assign _4862 = _4601 == _3584;
    assign _4864 = _4862 ? _2268 : _4618;
    assign _4860 = _4610 ? _4859 : _465;
    assign _4865 = _4604 ? _4864 : _4860;
    assign _203 = _4865;
    always @(posedge _439) begin
        if (_437)
            _465 <= _2268;
        else
            _465 <= _203;
    end
    assign _4881 = _4610 ? _2438 : _4613;
    assign _4877 = f_w_rx_pin[2:2];
    assign _4875 = f_w_rx_op == _3584;
    assign _4876 = _2285 & _4875;
    assign _4878 = _4876 & _4877;
    assign _4873 = _4872 | _298;
    assign _4879 = _4873 | _4878;
    assign _4883 = _4879 ? _2440 : _4881;
    assign _4885 = _4604 ? _2438 : _4883;
    assign _204 = _4885;
    always @(posedge _439) begin
        if (_437)
            _4613 <= _2438;
        else
            _4613 <= _204;
    end
    assign _4619 = _4613 ? _4618 : _465;
    always @* begin
        case (_4601)
        0:
            _4859 <= _4619;
        1:
            _4859 <= _4771;
        2:
            _4859 <= _4854;
        default:
            _4859 <= _4858;
        endcase
    end
    assign _4889 = _4859 == _2268;
    assign _4887 = _4601 == _2675;
    assign _4892 = _4887 ? _4891 : _4889;
    assign _4606 = f_act_en & _2401;
    always @(posedge _439) begin
        if (_437)
            _4609 <= _2438;
        else
            _4609 <= _4606;
    end
    assign _4605 = _209[2:2];
    assign _4610 = _4605 ? _4609 : f_eng_push;
    assign _4893 = _4610 ? _4892 : _1735;
    assign _4601 = _209[1:0];
    assign _4603 = _4601 == _3584;
    assign _4604 = _2533 | _4603;
    assign _4895 = _4604 ? _2438 : _4893;
    assign _205 = _4895;
    always @(posedge _439) begin
        if (_437)
            _1735 <= _2438;
        else
            _1735 <= _205;
    end
    assign _4898 = _1157 ? _4897 : g_sr;
    assign _4899 = _1012 ? g_sr : _4898;
    assign _4900 = _955 ? _4899 : g_sr;
    assign _4902 = _769 ? _2268 : _4900;
    assign _206 = _4902;
    always @(posedge _439) begin
        if (_437)
            g_sr <= _2268;
        else
            g_sr <= _206;
    end
    assign _4896 = g_sr[14:0];
    assign _4897 = { _4896,
                     _1003 };
    assign _4904 = _4897 ^ _213;
    assign _4905 = _4904 & _211;
    assign _4907 = _4905 == _2268;
    assign _4903 = ~ _320;
    assign _4908 = _4903 & _4907;
    assign _4910 = _4908 ? _2440 : _1025;
    assign _4911 = _1157 ? _4910 : _1025;
    assign _4912 = _1012 ? _1025 : _4911;
    assign _4913 = _955 ? _4912 : _1025;
    assign _4915 = _769 ? _2438 : _4913;
    assign _4917 = _767 ? _2438 : _4915;
    assign _207 = _4917;
    always @(posedge _439) begin
        if (_437)
            _1025 <= _2438;
        else
            _1025 <= _207;
    end
    assign _209 = host_crc_cfg;
    assign _1729 = _209[1:0];
    assign _1731 = _1729 == _3584;
    assign _1732 = ~ _1731;
    assign _1736 = _1732 ? _1735 : _1025;
    assign _211 = host_lane1_sync_mask;
    assign _213 = host_lane1_sync;
    assign _4950 = g_crc[31:16];
    assign _4951 = _4950 ^ _213;
    assign _4952 = _4951 & _211;
    assign _4954 = _4952 == _2268;
    assign _4925 = _1003 == _4212;
    assign _4926 = ~ _4925;
    assign _4928 = _4924 ? _4927 : g_crc_bad;
    assign _4929 = _1157 ? _4928 : g_crc_bad;
    assign _4930 = _1012 ? g_crc_bad : _4929;
    assign _4931 = _955 ? _4930 : g_crc_bad;
    assign _4933 = _769 ? _2438 : _4931;
    assign _214 = _4933;
    always @(posedge _439) begin
        if (_437)
            g_crc_bad <= _2438;
        else
            g_crc_bad <= _214;
    end
    assign _4927 = g_crc_bad | _4926;
    assign _4944 = ~ _4927;
    assign _4943 = g_left == _6113;
    assign _4945 = _4943 ? _4944 : _1022;
    assign _4946 = _4924 ? _4945 : _1022;
    assign _4947 = _1157 ? _4946 : _1022;
    assign _4948 = _1012 ? _1022 : _4947;
    assign _4949 = _955 ? _4948 : _1022;
    assign _4937 = ~ _767;
    assign _4935 = ~ _769;
    assign _4934 = g_rx_push & _320;
    assign _4936 = _4934 & _4935;
    assign _4938 = _4936 & _4937;
    assign _215 = _4938;
    always @(posedge _439) begin
        if (_437)
            g_resid_chk <= _2438;
        else
            g_resid_chk <= _215;
    end
    assign _4955 = g_resid_chk ? _4954 : _4949;
    assign _4957 = _769 ? _2438 : _4955;
    assign _4959 = _767 ? _2438 : _4957;
    assign _216 = _4959;
    always @(posedge _439) begin
        if (_437)
            _1022 <= _2438;
        else
            _1022 <= _216;
    end
    assign _5024 = _757 ? _2440 : _5022;
    assign _4995 = _1101 ? _4994 : _4962;
    assign _4996 = _1093 ? _4995 : _4962;
    assign _217 = _4996;
    always @(posedge _439) begin
        if (_437)
            _4962 <= _2438;
        else
            _4962 <= _217;
    end
    assign _5008 = ~ _4994;
    assign _5006 = ~ f_lane0_out;
    assign _5007 = _4994 ? f_lane0_out : _5006;
    always @* begin
        case (_404)
        0:
            _5009 <= _4994;
        1:
            _5009 <= _5007;
        2:
            _5009 <= _5008;
        default:
            _5009 <= _4994;
        endcase
    end
    assign _5010 = _1101 ? _5009 : _2440;
    assign _5011 = _1093 ? _5010 : f_lane0_out;
    assign _5003 = ~ _1092;
    assign _5000 = _404 == _2760;
    assign _4997 = ~ _413;
    assign _4998 = _512 & _4997;
    assign _5001 = _4998 & _5000;
    assign _5002 = _5001 & _699;
    assign _5004 = _5002 & _5003;
    assign _5012 = _5004 ? _4962 : _5011;
    assign _5014 = _715 ? _2440 : _5012;
    assign _5016 = _1076 ? _2440 : _5014;
    assign _5018 = _507 ? _2440 : _5016;
    assign _5020 = _505 ? _2440 : _5018;
    assign _218 = _5020;
    always @(posedge _439) begin
        if (_437)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _218;
    end
    assign _713 = _528 == f_lane0_out;
    assign _714 = ~ _713;
    assign _707 = _404 == _2760;
    assign _708 = ~ _707;
    assign _704 = ~ _408;
    assign _220 = host_lane0_readback;
    assign _701 = ~ _413;
    assign _702 = _512 & _701;
    assign _703 = _702 & _220;
    assign _705 = _703 & _704;
    assign _709 = _705 & _708;
    assign _710 = _709 & _699;
    assign _715 = _710 & _714;
    assign _5022 = _715 ? _2440 : _1038;
    assign _5025 = _700 ? _5024 : _5022;
    assign _5027 = _507 ? _2438 : _5025;
    assign _5029 = _505 ? _2438 : _5027;
    assign _221 = _5029;
    always @(posedge _439) begin
        if (_437)
            _1038 <= _2438;
        else
            _1038 <= _221;
    end
    assign _5032 = _1041 ? _5031 : g_sr_0;
    assign _5033 = _757 ? g_sr_0 : _5032;
    assign _5034 = _700 ? _5033 : g_sr_0;
    assign _5036 = _507 ? _2268 : _5034;
    assign _222 = _5036;
    always @(posedge _439) begin
        if (_437)
            g_sr_0 <= _2268;
        else
            g_sr_0 <= _222;
    end
    assign _5030 = g_sr_0[14:0];
    assign _5031 = { _5030,
                     _748 };
    assign _5038 = _5031 ^ _227;
    assign _5039 = _5038 & _225;
    assign _5041 = _5039 == _2268;
    assign _5037 = ~ _376;
    assign _5042 = _5037 & _5041;
    assign _5044 = _5042 ? _2440 : _1035;
    assign _5045 = _1041 ? _5044 : _1035;
    assign _5046 = _757 ? _1035 : _5045;
    assign _5047 = _700 ? _5046 : _1035;
    assign _5049 = _507 ? _2438 : _5047;
    assign _5051 = _505 ? _2438 : _5049;
    assign _223 = _5051;
    always @(posedge _439) begin
        if (_437)
            _1035 <= _2438;
        else
            _1035 <= _223;
    end
    assign _225 = host_lane0_sync_mask;
    assign _227 = host_lane0_sync;
    assign _5084 = g_crc_0[31:16];
    assign _5085 = _5084 ^ _227;
    assign _5086 = _5085 & _225;
    assign _5088 = _5086 == _2268;
    assign _5059 = _748 == _4967;
    assign _5060 = ~ _5059;
    assign _5062 = _5058 ? _5061 : g_crc_bad_0;
    assign _5063 = _1041 ? _5062 : g_crc_bad_0;
    assign _5064 = _757 ? g_crc_bad_0 : _5063;
    assign _5065 = _700 ? _5064 : g_crc_bad_0;
    assign _5067 = _507 ? _2438 : _5065;
    assign _228 = _5067;
    always @(posedge _439) begin
        if (_437)
            g_crc_bad_0 <= _2438;
        else
            g_crc_bad_0 <= _228;
    end
    assign _5061 = g_crc_bad_0 | _5060;
    assign _5078 = ~ _5061;
    assign _5077 = g_left_0 == _6113;
    assign _5079 = _5077 ? _5078 : _1032;
    assign _5080 = _5058 ? _5079 : _1032;
    assign _5081 = _1041 ? _5080 : _1032;
    assign _5082 = _757 ? _1032 : _5081;
    assign _5083 = _700 ? _5082 : _1032;
    assign _5071 = ~ _505;
    assign _5069 = ~ _507;
    assign _5068 = g_rx_push_0 & _376;
    assign _5070 = _5068 & _5069;
    assign _5072 = _5070 & _5071;
    assign _229 = _5072;
    always @(posedge _439) begin
        if (_437)
            g_resid_chk_0 <= _2438;
        else
            g_resid_chk_0 <= _229;
    end
    assign _5089 = g_resid_chk_0 ? _5088 : _5083;
    assign _5091 = _507 ? _2438 : _5089;
    assign _5093 = _505 ? _2438 : _5091;
    assign _230 = _5093;
    always @(posedge _439) begin
        if (_437)
            _1032 <= _2438;
        else
            _1032 <= _230;
    end
    assign _232 = host_match_addr;
    assign _1727 = _232[6:0];
    assign _1726 = f_rx_sr[7:1];
    assign _1728 = _1726 == _1727;
    assign _1724 = f_rx_sr[7:7];
    assign _1722 = f_rx_sr[6:6];
    assign _1720 = f_rx_sr[5:5];
    assign _1718 = f_rx_sr[4:4];
    assign _1716 = f_rx_sr[3:3];
    assign _1714 = f_rx_sr[2:2];
    assign _1712 = f_rx_sr[1:1];
    assign _1711 = f_rx_sr[0:0];
    assign _1713 = _1711 ^ _1712;
    assign _1715 = _1713 ^ _1714;
    assign _1717 = _1715 ^ _1716;
    assign _1719 = _1717 ^ _1718;
    assign _1721 = _1719 ^ _1720;
    assign _1723 = _1721 ^ _1722;
    assign f_flag6 = _1723 ^ _1724;
    assign _5131 = f_rx_used + _6113;
    assign _5129 = f_rx_used - _6113;
    assign _5132 = _3370 ? _5131 : _5129;
    assign _5125 = f_rx_rc - _6113;
    assign _5126 = _3384 ? _5125 : f_rx_rc;
    assign _5121 = ~ _298;
    assign _5115 = ~ f_eng_push;
    assign _5116 = _4872 & _5115;
    assign _5104 = _4872 & f_eng_push;
    assign _5103 = _5102 | _4872;
    assign _5105 = _2330 ? _5104 : _5103;
    assign _5098 = ~ _2330;
    assign _5099 = _5098 & _4872;
    assign _5106 = f_eng_wait ? _5105 : _5099;
    assign _5095 = ~ f_eng_push;
    assign _5094 = ~ f_eng_wait;
    assign _5096 = _5094 & _5095;
    assign _5097 = _298 | _5096;
    assign _5108 = _5097 ? _2438 : _5106;
    assign _233 = _5108;
    always @(posedge _439) begin
        if (_437)
            _5102 <= _2438;
        else
            _5102 <= _233;
    end
    assign _5117 = _5102 | _5116;
    assign _5114 = f_eng_wait & _2330;
    assign _5118 = _5114 & _5117;
    assign _5111 = ~ f_eng_push;
    assign _5112 = _5111 | _2330;
    assign _4868 = f_w_rx_pin[1:1];
    assign _4866 = ~ f_entry_now;
    assign _4867 = _2303 & _4866;
    assign _4869 = _4867 & _4868;
    always @(posedge _439) begin
        if (_437)
            _4872 <= _2438;
        else
            _4872 <= _4869;
    end
    assign _5109 = ~ f_eng_wait;
    assign _5110 = _5109 & _4872;
    assign _5113 = _5110 & _5112;
    assign _5119 = _5113 | _5118;
    assign _234 = _5119;
    assign _5122 = _234 & _5121;
    assign _5120 = ~ _296;
    assign _5123 = _5120 | _5122;
    assign _5134 = _5123 ? _5133 : _5126;
    always @(posedge _439) begin
        if (_437)
            _5137 <= _6111;
        else
            _5137 <= _5134;
    end
    assign f_rx_rc = _5137;
    assign _3366 = f_rx_rc == _6111;
    assign _3383 = ~ _3366;
    assign _237 = host_rx_pop;
    assign _3384 = _237 & _3383;
    assign _3369 = ~ _298;
    assign _3367 = ~ _1124;
    assign _5144 = ~ _5143;
    assign _5140 = f_eng_wait | f_eng_push;
    assign _5138 = _1156 | _1238;
    assign _5139 = _1122 | _5138;
    assign _5141 = _5139 | _5140;
    assign _5145 = _5141 & _5144;
    assign f_rx_push = _5145;
    assign _3368 = f_rx_push & _3367;
    assign _3370 = _3368 & _3369;
    assign _5127 = _3370 ^ _3384;
    assign _5133 = _5127 ? _5132 : f_rx_used;
    assign _5146 = _298 ? _5126 : _5133;
    always @(posedge _439) begin
        if (_437)
            _5149 <= _6111;
        else
            _5149 <= _5146;
    end
    assign f_rx_used = _5149;
    assign _1124 = f_rx_used == _1125;
    assign _1708 = f_rx_sr[0:0];
    assign _5169 = f_tx_sr[7:1];
    assign _5170 = { vdd,
                     _5169 };
    assign _5165 = f_tx_sr[7:4];
    assign _5166 = { _5275,
                     _5165 };
    assign _5162 = f_tx_sr[7:2];
    assign _5163 = { _2675,
                     _5162 };
    assign _5159 = f_tx_sr[7:1];
    assign _5160 = { vdd,
                     _5159 };
    assign _3646 = f_w_rx_pin[1:0];
    assign _3644 = f_w_rx_op == _3584;
    assign _3647 = _3644 ? _3646 : _3584;
    always @* begin
        case (_3647)
        0:
            _5168 <= _5160;
        1:
            _5168 <= _5163;
        2:
            _5168 <= _5166;
        default:
            _5168 <= _1145;
        endcase
    end
    assign _5171 = f_entry_now ? _5170 : _5168;
    assign _5157 = _4685[7:7];
    assign _5156 = _4685[6:6];
    assign _5155 = _4685[5:5];
    assign _5154 = _4685[4:4];
    assign _5153 = _4685[3:3];
    assign _5152 = _4685[2:2];
    assign _5151 = _4685[1:1];
    assign _5150 = _4685[0:0];
    assign _5158 = { _5150,
                     _5151,
                     _5152,
                     _5153,
                     _5154,
                     _5155,
                     _5156,
                     _5157 };
    assign _4685 = f_tx_empty ? _1145 : _4425;
    always @* begin
        case (f_a_tx_op)
        0:
            _5172 <= f_tx_sr;
        1:
            _5172 <= _4685;
        2:
            _5172 <= _5158;
        default:
            _5172 <= _5171;
        endcase
    end
    assign _5173 = f_act_en ? _5172 : f_tx_sr;
    assign _240 = _5173;
    always @(posedge _439) begin
        if (_437)
            f_tx_sr <= _480;
        else
            f_tx_sr <= _240;
    end
    assign _1704 = f_tx_sr[0:0];
    assign _242 = host_cnt_b;
    assign _5186 = _468 + _1149;
    assign _244 = host_cnt_a;
    assign _246 = host_cnt_updown;
    assign _5187 = _246 ? _5186 : _244;
    assign _5184 = _468 - _1149;
    assign _5180 = _2393[30:29];
    assign _5179 = _1445[30:29];
    assign _5181 = _1305 ? _5180 : _5179;
    assign _5177 = _1824[99:98];
    assign _5176 = _1814[99:98];
    assign _5175 = _1804[99:98];
    assign _5174 = _1334[99:98];
    always @* begin
        case (f_winner)
        0:
            _5178 <= _5174;
        1:
            _5178 <= _5175;
        2:
            _5178 <= _5176;
        default:
            _5178 <= _5177;
        endcase
    end
    assign _5182 = f_entry_now ? _5181 : _5178;
    always @* begin
        case (_5182)
        0:
            _5188 <= _468;
        1:
            _5188 <= _5184;
        2:
            _5188 <= _5187;
        default:
            _5188 <= _242;
        endcase
    end
    assign _5189 = f_act_en ? _5188 : _468;
    assign _247 = _5189;
    always @(posedge _439) begin
        if (_437)
            _468 <= _480;
        else
            _468 <= _247;
    end
    assign _1700 = _468 == _480;
    assign f_tx_head_mark = _4424[8:8];
    assign _5196 = ~ f_tx_empty;
    assign _5198 = _5196 & f_tx_head_mark;
    assign _5193 = f_a_tx_op == _2760;
    assign _5191 = f_a_tx_op == _2759;
    assign _5194 = _5191 | _5193;
    assign _5195 = f_act_en & _5194;
    assign _5199 = _5195 ? _5198 : f_tx_last;
    assign _248 = _5199;
    always @(posedge _439) begin
        if (_437)
            f_tx_last <= _2438;
        else
            f_tx_last <= _248;
    end
    assign _1692 = _1334[62:62];
    assign _1691 = _1689 == _2698;
    assign _1693 = _1691 & _1692;
    assign _1697 = _1693 & f_tx_last;
    assign _1698 = ~ _1697;
    assign _1689 = _1334[61:58];
    always @* begin
        case (_1689)
        0:
            _1737 <= _1698;
        1:
            _1737 <= _1700;
        2:
            _1737 <= _1704;
        3:
            _1737 <= _1708;
        4:
            _1737 <= f_tx_empty;
        5:
            _1737 <= _1124;
        6:
            _1737 <= f_flag6;
        7:
            _1737 <= _1728;
        8:
            _1737 <= _545;
        9:
            _1737 <= _1032;
        10:
            _1737 <= _1035;
        11:
            _1737 <= _1038;
        12:
            _1737 <= _804;
        13:
            _1737 <= _1022;
        14:
            _1737 <= _1736;
        default:
            _1737 <= _1028;
        endcase
    end
    assign _1738 = _1737 ^ _1692;
    assign _4040 = _4016 & _1738;
    assign _4042 = _4040 | _4041;
    assign _4044 = _4042 | _4043;
    assign _4046 = _4044 | _4045;
    assign _4061 = _4046 ? _4060 : _4053;
    assign _5200 = _4065 ? _4061 : f_pf_loc;
    assign _249 = _5200;
    always @(posedge _439) begin
        if (_437)
            f_pf_loc <= _2755;
        else
            f_pf_loc <= _249;
    end
    assign _5262 = { f_pf_loc,
                     _5261 };
    assign _5260 = _5259[12:4];
    assign _5263 = _5237 ? _5262 : _5260;
    assign _5264 = f_store_we ? _201 : _5263;
    assign _5266 = f_sweeping ? _5265 : _5264;
    assign _5273 = f_fetch_rd ? _5272 : _5266;
    assign _5359 = _5358[_5273];
    always @(posedge _439) begin
        if (_5373)
            _5374 <= _5359;
    end
    assign _250 = _5374;
    assign _485 = _250[7:0];
    always @* begin
        case (_2575)
        0:
            _5258 <= f_pkt_wa0;
        1:
            _5258 <= f_pkt_wa1;
        2:
            _5258 <= _5245;
        default:
            _5258 <= _5245;
        endcase
    end
    assign _5255 = f_pkt_addr0[12:0];
    assign _5375 = f_pkt_addr0[12:0];
    assign _5376 = f_pkt_acc0 ? _5375 : f_pkt_wa0;
    assign _251 = _5376;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wa0 <= _2730;
        else
            f_pkt_wa0 <= _251;
    end
    assign _5256 = f_pkt_tx_req0 ? _5255 : f_pkt_wa0;
    assign _5249 = f_pkt_addr1[12:0];
    assign _5377 = f_pkt_addr1[12:0];
    assign _5378 = f_pkt_acc1 ? _5377 : f_pkt_wa1;
    assign _252 = _5378;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wa1 <= _2730;
        else
            f_pkt_wa1 <= _252;
    end
    assign _5250 = f_pkt_tx_req1 ? _5249 : f_pkt_wa1;
    assign _4570 = ~ f_sweeping;
    assign _254 = host_pkt_addr;
    assign _2490 = { gnd,
                     _254 };
    assign _2493 = _2490 < _2492;
    assign _2494 = _257 & _2493;
    assign _5382 = ~ _5381;
    assign _5383 = f_pkt_gh & _5382;
    assign _255 = _5383;
    always @(posedge _439) begin
        if (_437)
            _478 <= _2438;
        else
            _478 <= _255;
    end
    assign _5389 = _2575 == _2760;
    assign _5390 = f_rmw_go & _5389;
    assign _257 = host_pkt_we;
    assign _5384 = _4571 ? _257 : _5381;
    assign _258 = _5384;
    always @(posedge _439) begin
        if (_437)
            _5381 <= _2438;
        else
            _5381 <= _258;
    end
    assign _5386 = ~ _5381;
    assign _5367 = f_pkt_tx_req1 | _5223;
    assign _5368 = ~ _5367;
    assign _5364 = f_pkt_tx_req0 | _4193;
    assign _5365 = ~ _5364;
    assign _5366 = _4173 & _5365;
    assign _5369 = _5366 & _5368;
    assign f_pkt_gh = _5369 & _5229;
    assign _5387 = f_pkt_gh & _5386;
    assign _5391 = _5387 | _5390;
    assign _5393 = _5391 ? _2438 : _5229;
    assign _5395 = _4571 ? _2440 : _5393;
    assign _5397 = f_spec_we ? _2438 : _5395;
    assign _259 = _5397;
    always @(posedge _439) begin
        if (_437)
            _5229 <= _2438;
        else
            _5229 <= _259;
    end
    assign _5398 = _5229 | _478;
    assign _260 = _5398;
    assign _2495 = _260 | _2494;
    assign _2496 = _262 & _2495;
    assign _4568 = ~ _2496;
    assign _262 = host_pkt_req;
    assign _4569 = _262 & _4568;
    assign _4571 = _4569 & _4570;
    assign _5399 = _4571 ? _254 : _5245;
    assign _263 = _5399;
    always @(posedge _439) begin
        if (_437)
            _5245 <= _2730;
        else
            _5245 <= _263;
    end
    assign _5251 = f_pkt_g1 ? _5250 : _5245;
    assign _5257 = f_pkt_g0 ? _5256 : _5251;
    assign _5259 = f_rmw_go ? _5258 : _5257;
    assign _5400 = _5259[3:0];
    assign _264 = _5400;
    always @(posedge _439) begin
        if (_437)
            _484 <= _2698;
        else
            _484 <= _264;
    end
    always @* begin
        case (_484)
        0:
            _501 <= _485;
        1:
            _501 <= _486;
        2:
            _501 <= _487;
        3:
            _501 <= _488;
        4:
            _501 <= _489;
        5:
            _501 <= _490;
        6:
            _501 <= _491;
        7:
            _501 <= _492;
        8:
            _501 <= _493;
        9:
            _501 <= _494;
        10:
            _501 <= _495;
        11:
            _501 <= _496;
        12:
            _501 <= _497;
        13:
            _501 <= _498;
        14:
            _501 <= _499;
        default:
            _501 <= _500;
        endcase
    end
    assign _5222 = _342 & _356;
    assign _5223 = _5222 & f_pkt_wv1;
    assign _2588 = f_pkt_addr1 < _2492;
    assign _2589 = ~ _2588;
    assign _2583 = { gnd,
                     _471 };
    assign _266 = host_pkt1_start;
    assign _2582 = { gnd,
                     _266 };
    assign f_pkt_addr1 = _2582 + _2583;
    assign _2585 = f_pkt_addr1[13:13];
    assign _2586 = ~ _2585;
    assign _268 = host_pkt1_len;
    assign _5413 = 13'b0000000000001;
    assign _5414 = _471 + _5413;
    assign _5411 = _471 + _5413;
    assign _5409 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5412 = _5409 ? _5411 : _471;
    assign _2577 = _2575 == _2759;
    assign f_pkt_wr1 = f_rmw_go & _2577;
    assign _5402 = f_pkt_wr1 ? _2438 : f_pkt_wv1;
    assign _5404 = f_pkt_acc1 ? _2440 : _5402;
    assign _5406 = f_spec_we ? _2438 : _5404;
    assign _269 = _5406;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wv1 <= _2438;
        else
            f_pkt_wv1 <= _269;
    end
    assign _2553 = ~ f_pkt_wv1;
    assign _2579 = _2553 | f_pkt_wr1;
    assign _2548 = _342 & _356;
    assign f_pkt_push1 = _1235 & _2548;
    assign _2580 = f_pkt_push1 & _2579;
    assign f_pkt_acc1 = _2580 & _2590;
    assign _5415 = f_pkt_acc1 ? _5414 : _5412;
    assign _5417 = _5408 ? _2730 : _5415;
    assign _270 = _5417;
    always @(posedge _439) begin
        if (_437)
            _471 <= _2730;
        else
            _471 <= _270;
    end
    assign _2581 = _471 < _268;
    assign _2587 = _2581 & _2586;
    assign _2590 = _2587 & _2589;
    assign _5219 = ~ _5218;
    assign _5214 = ~ _5213;
    assign _2450 = _796 | _774;
    assign _5425 = _5408 ? _2440 : _5208;
    assign _5427 = _5423 ? _2438 : _5425;
    assign _271 = _5427;
    always @(posedge _439) begin
        if (_437)
            _5208 <= _2438;
        else
            _5208 <= _271;
    end
    assign _5204 = ~ _356;
    assign _5205 = _342 & _5204;
    assign _5209 = _5205 & _5208;
    assign _5210 = _5209 & _2450;
    assign _5215 = _5210 & _5214;
    assign _5220 = _5215 & _5219;
    assign f_pkt_tx_req1 = _5220 & _2590;
    assign _5241 = f_pkt_tx_req1 | _5223;
    assign _5451 = f_pkt_wr0 ? _2438 : f_pkt_wv0;
    assign _460 = 8'b10000000;
    assign _5431 = _460 < _273;
    assign _273 = host_spec_locs;
    assign _5429 = _273 == _480;
    assign _5432 = _5429 | _5431;
    assign _5434 = _5432 ? _460 : _273;
    assign _5435 = f_spec_we ? _5434 : _462;
    assign _274 = _5435;
    always @(posedge _439) begin
        if (_437)
            _462 <= _460;
        else
            _462 <= _274;
    end
    assign _2492 = { _462,
                     _6111 };
    assign _2612 = f_pkt_addr0 < _2492;
    assign _2613 = ~ _2612;
    assign _2607 = { gnd,
                     _474 };
    assign _276 = host_pkt0_start;
    assign _2606 = { gnd,
                     _276 };
    assign f_pkt_addr0 = _2606 + _2607;
    assign _2609 = f_pkt_addr0[13:13];
    assign _2610 = ~ _2609;
    assign _278 = host_pkt0_len;
    assign _5441 = _474 + _5413;
    assign _5438 = _474 + _5413;
    assign _5436 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5439 = _5436 ? _5438 : _474;
    assign _5442 = f_pkt_acc0 ? _5441 : _5439;
    assign _5444 = _4170 ? _2730 : _5442;
    assign _279 = _5444;
    always @(posedge _439) begin
        if (_437)
            _474 <= _2730;
        else
            _474 <= _279;
    end
    assign _2605 = _474 < _278;
    assign _2611 = _2605 & _2610;
    assign _2614 = _2611 & _2613;
    assign _5447 = f_pkt_g1 ? _2759 : _2760;
    assign _5449 = f_pkt_g0 ? _3584 : _5447;
    assign _280 = _5449;
    always @(posedge _439) begin
        if (_437)
            _2575 <= _3584;
        else
            _2575 <= _280;
    end
    assign _2601 = _2575 == _3584;
    assign _2571 = ~ _2570;
    assign f_rmw_go = _2556 & _2571;
    assign f_pkt_wr0 = f_rmw_go & _2601;
    assign _2599 = ~ f_pkt_wv0;
    assign _2603 = _2599 | f_pkt_wr0;
    assign _2594 = _415 & _413;
    assign f_pkt_push0 = _1119 & _2594;
    assign _2604 = f_pkt_push0 & _2603;
    assign f_pkt_acc0 = _2604 & _2614;
    assign _5453 = f_pkt_acc0 ? _2440 : _5451;
    assign _5455 = f_spec_we ? _2438 : _5453;
    assign _281 = _5455;
    always @(posedge _439) begin
        if (_437)
            f_pkt_wv0 <= _2438;
        else
            f_pkt_wv0 <= _281;
    end
    assign _4192 = _415 & _413;
    assign _4193 = _4192 & f_pkt_wv0;
    assign _5238 = f_pkt_tx_req0 | _4193;
    assign _5239 = ~ _5238;
    assign _5240 = _4173 & _5239;
    assign f_pkt_g1 = _5240 & _5241;
    assign _5456 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5458 = _5408 ? _2438 : _5456;
    assign _5460 = _5423 ? _2438 : _5458;
    assign _282 = _5460;
    always @(posedge _439) begin
        if (_437)
            _5218 <= _2438;
        else
            _5218 <= _282;
    end
    assign _5464 = _5218 ? _501 : _5463;
    assign _283 = _5464;
    always @(posedge _439) begin
        if (_437)
            _5463 <= _480;
        else
            _5463 <= _283;
    end
    assign _284 = _5463;
    assign _4421 = _4233 == _3576;
    assign _4422 = _4230 & _4421;
    always @(posedge _439) begin
        if (_437)
            _4423 <= _2750;
        else
            if (_4422)
                _4423 <= _4223;
    end
    assign _4415 = _4233 == _3570;
    assign _4416 = _4230 & _4415;
    always @(posedge _439) begin
        if (_437)
            _4417 <= _2750;
        else
            if (_4416)
                _4417 <= _4223;
    end
    assign _4409 = _4233 == _3564;
    assign _4410 = _4230 & _4409;
    always @(posedge _439) begin
        if (_437)
            _4411 <= _2750;
        else
            if (_4410)
                _4411 <= _4223;
    end
    assign _4403 = _4233 == _3558;
    assign _4404 = _4230 & _4403;
    always @(posedge _439) begin
        if (_437)
            _4405 <= _2750;
        else
            if (_4404)
                _4405 <= _4223;
    end
    assign _4397 = _4233 == _3552;
    assign _4398 = _4230 & _4397;
    always @(posedge _439) begin
        if (_437)
            _4399 <= _2750;
        else
            if (_4398)
                _4399 <= _4223;
    end
    assign _4391 = _4233 == _3546;
    assign _4392 = _4230 & _4391;
    always @(posedge _439) begin
        if (_437)
            _4393 <= _2750;
        else
            if (_4392)
                _4393 <= _4223;
    end
    assign _4385 = _4233 == _3540;
    assign _4386 = _4230 & _4385;
    always @(posedge _439) begin
        if (_437)
            _4387 <= _2750;
        else
            if (_4386)
                _4387 <= _4223;
    end
    assign _4379 = _4233 == _3534;
    assign _4380 = _4230 & _4379;
    always @(posedge _439) begin
        if (_437)
            _4381 <= _2750;
        else
            if (_4380)
                _4381 <= _4223;
    end
    assign _4373 = _4233 == _3528;
    assign _4374 = _4230 & _4373;
    always @(posedge _439) begin
        if (_437)
            _4375 <= _2750;
        else
            if (_4374)
                _4375 <= _4223;
    end
    assign _4367 = _4233 == _3522;
    assign _4368 = _4230 & _4367;
    always @(posedge _439) begin
        if (_437)
            _4369 <= _2750;
        else
            if (_4368)
                _4369 <= _4223;
    end
    assign _4361 = _4233 == _3516;
    assign _4362 = _4230 & _4361;
    always @(posedge _439) begin
        if (_437)
            _4363 <= _2750;
        else
            if (_4362)
                _4363 <= _4223;
    end
    assign _4355 = _4233 == _3510;
    assign _4356 = _4230 & _4355;
    always @(posedge _439) begin
        if (_437)
            _4357 <= _2750;
        else
            if (_4356)
                _4357 <= _4223;
    end
    assign _4349 = _4233 == _3504;
    assign _4350 = _4230 & _4349;
    always @(posedge _439) begin
        if (_437)
            _4351 <= _2750;
        else
            if (_4350)
                _4351 <= _4223;
    end
    assign _4343 = _4233 == _3498;
    assign _4344 = _4230 & _4343;
    always @(posedge _439) begin
        if (_437)
            _4345 <= _2750;
        else
            if (_4344)
                _4345 <= _4223;
    end
    assign _4337 = _4233 == _3492;
    assign _4338 = _4230 & _4337;
    always @(posedge _439) begin
        if (_437)
            _4339 <= _2750;
        else
            if (_4338)
                _4339 <= _4223;
    end
    assign _4331 = _4233 == _3486;
    assign _4332 = _4230 & _4331;
    always @(posedge _439) begin
        if (_437)
            _4333 <= _2750;
        else
            if (_4332)
                _4333 <= _4223;
    end
    assign _4325 = _4233 == _3480;
    assign _4326 = _4230 & _4325;
    always @(posedge _439) begin
        if (_437)
            _4327 <= _2750;
        else
            if (_4326)
                _4327 <= _4223;
    end
    assign _4319 = _4233 == _3474;
    assign _4320 = _4230 & _4319;
    always @(posedge _439) begin
        if (_437)
            _4321 <= _2750;
        else
            if (_4320)
                _4321 <= _4223;
    end
    assign _4313 = _4233 == _3468;
    assign _4314 = _4230 & _4313;
    always @(posedge _439) begin
        if (_437)
            _4315 <= _2750;
        else
            if (_4314)
                _4315 <= _4223;
    end
    assign _4307 = _4233 == _3462;
    assign _4308 = _4230 & _4307;
    always @(posedge _439) begin
        if (_437)
            _4309 <= _2750;
        else
            if (_4308)
                _4309 <= _4223;
    end
    assign _4301 = _4233 == _3456;
    assign _4302 = _4230 & _4301;
    always @(posedge _439) begin
        if (_437)
            _4303 <= _2750;
        else
            if (_4302)
                _4303 <= _4223;
    end
    assign _4295 = _4233 == _3450;
    assign _4296 = _4230 & _4295;
    always @(posedge _439) begin
        if (_437)
            _4297 <= _2750;
        else
            if (_4296)
                _4297 <= _4223;
    end
    assign _4289 = _4233 == _3444;
    assign _4290 = _4230 & _4289;
    always @(posedge _439) begin
        if (_437)
            _4291 <= _2750;
        else
            if (_4290)
                _4291 <= _4223;
    end
    assign _4283 = _4233 == _3438;
    assign _4284 = _4230 & _4283;
    always @(posedge _439) begin
        if (_437)
            _4285 <= _2750;
        else
            if (_4284)
                _4285 <= _4223;
    end
    assign _4277 = _4233 == _3432;
    assign _4278 = _4230 & _4277;
    always @(posedge _439) begin
        if (_437)
            _4279 <= _2750;
        else
            if (_4278)
                _4279 <= _4223;
    end
    assign _4271 = _4233 == _3426;
    assign _4272 = _4230 & _4271;
    always @(posedge _439) begin
        if (_437)
            _4273 <= _2750;
        else
            if (_4272)
                _4273 <= _4223;
    end
    assign _4265 = _4233 == _3420;
    assign _4266 = _4230 & _4265;
    always @(posedge _439) begin
        if (_437)
            _4267 <= _2750;
        else
            if (_4266)
                _4267 <= _4223;
    end
    assign _4259 = _4233 == _3414;
    assign _4260 = _4230 & _4259;
    always @(posedge _439) begin
        if (_437)
            _4261 <= _2750;
        else
            if (_4260)
                _4261 <= _4223;
    end
    assign _4253 = _4233 == _3408;
    assign _4254 = _4230 & _4253;
    always @(posedge _439) begin
        if (_437)
            _4255 <= _2750;
        else
            if (_4254)
                _4255 <= _4223;
    end
    assign _4247 = _4233 == _3402;
    assign _4248 = _4230 & _4247;
    always @(posedge _439) begin
        if (_437)
            _4249 <= _2750;
        else
            if (_4248)
                _4249 <= _4223;
    end
    assign _4241 = _4233 == _2688;
    assign _4242 = _4230 & _4241;
    always @(posedge _439) begin
        if (_437)
            _4243 <= _2750;
        else
            if (_4242)
                _4243 <= _4223;
    end
    assign _5466 = _4233 + _2688;
    assign _5467 = _4230 ? _5466 : _4233;
    assign _285 = _5467;
    always @(posedge _439) begin
        if (_437)
            _4233 <= _2686;
        else
            _4233 <= _285;
    end
    assign _4235 = _4233 == _2686;
    assign _4236 = _4230 & _4235;
    assign _5474 = _1156 & _1238;
    assign _5475 = _5474 ? g_byte : _5472;
    assign _5473 = _5469 ? g_byte : _5472;
    assign _5476 = _1242 ? _5475 : _5473;
    assign _286 = _5476;
    always @(posedge _439) begin
        if (_437)
            _5472 <= _480;
        else
            _5472 <= _286;
    end
    assign _5592 = _1156 ? _5472 : g_byte;
    assign _5484 = _5483 ? f_eng_d : _5481;
    assign _5482 = _5478 ? f_eng_d : _5481;
    assign _5485 = _2330 ? _5484 : _5482;
    assign _5486 = _298 ? _5481 : _5485;
    assign _287 = _5486;
    always @(posedge _439) begin
        if (_437)
            _5481 <= _480;
        else
            _5481 <= _287;
    end
    assign _4675 = f_rx_sr[0:0];
    assign _4677 = { _4675,
                     _2755 };
    assign _4673 = f_rx_sr[7:7];
    assign _4674 = { _2755,
                     _4673 };
    assign _4678 = f_rx_msb ? _4677 : _4674;
    assign _4668 = f_rx_sr[1:0];
    assign _4670 = { _4668,
                     _6111 };
    assign _4666 = f_rx_sr[7:6];
    assign _4667 = { _6111,
                     _4666 };
    assign _4671 = f_rx_msb ? _4670 : _4667;
    assign _4661 = f_rx_sr[2:0];
    assign _4663 = { _4661,
                     _2686 };
    assign _4659 = f_rx_sr[7:5];
    assign _4660 = { _2686,
                     _4659 };
    assign _4664 = f_rx_msb ? _4663 : _4660;
    assign _4654 = f_rx_sr[3:0];
    assign _4656 = { _4654,
                     _2698 };
    assign _4652 = f_rx_sr[7:4];
    assign _4653 = { _2698,
                     _4652 };
    assign _4657 = f_rx_msb ? _4656 : _4653;
    assign _4647 = f_rx_sr[4:0];
    assign _4649 = { _4647,
                     _717 };
    assign _4645 = f_rx_sr[7:3];
    assign _4646 = { _717,
                     _4645 };
    assign _4650 = f_rx_msb ? _4649 : _4646;
    assign _4640 = f_rx_sr[5:0];
    assign _4642 = { _4640,
                     _3584 };
    assign _4638 = f_rx_sr[7:2];
    assign _4639 = { _3584,
                     _4638 };
    assign _4643 = f_rx_msb ? _4642 : _4639;
    assign _4633 = f_rx_sr[6:0];
    assign _4635 = { _4633,
                     _2438 };
    assign _4631 = f_rx_sr[7:1];
    assign _4632 = { _2438,
                     _4631 };
    assign _4636 = f_rx_msb ? _4635 : _4632;
    assign _5490 = f_a_rx_op == _2760;
    assign _5492 = _5490 ? _2440 : f_rx_msb;
    assign _5488 = f_a_rx_op == _2759;
    assign _5494 = _5488 ? _2438 : _5492;
    assign _5495 = f_act_en ? _5494 : f_rx_msb;
    assign _288 = _5495;
    always @(posedge _439) begin
        if (_437)
            f_rx_msb <= _2438;
        else
            f_rx_msb <= _288;
    end
    assign _4629 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4624 = _2347 - f_rx_n;
    assign _4625 = _4624[2:0];
    always @* begin
        case (_4625)
        0:
            _4679 <= _4629;
        1:
            _4679 <= _4636;
        2:
            _4679 <= _4643;
        3:
            _4679 <= _4650;
        4:
            _4679 <= _4657;
        5:
            _4679 <= _4664;
        6:
            _4679 <= _4671;
        default:
            _4679 <= _4678;
        endcase
    end
    assign _5554 = _5536[3:0];
    assign _5553 = f_rx_sr[3:0];
    assign _5555 = { _5553,
                     _5554 };
    assign _5551 = _5536[1:0];
    assign _5550 = f_rx_sr[5:0];
    assign _5552 = { _5550,
                     _5551 };
    assign _5548 = _5536[0:0];
    assign _5547 = f_rx_sr[6:0];
    assign _5549 = { _5547,
                     _5548 };
    always @* begin
        case (_5515)
        0:
            _5556 <= _5549;
        1:
            _5556 <= _5552;
        2:
            _5556 <= _5555;
        default:
            _5556 <= _5536;
        endcase
    end
    assign _5544 = f_rx_sr[7:4];
    assign _5543 = _5536[3:0];
    assign _5545 = { _5543,
                     _5544 };
    assign _5541 = f_rx_sr[7:2];
    assign _5540 = _5536[1:0];
    assign _5542 = { _5540,
                     _5541 };
    assign _5538 = f_rx_sr[7:1];
    always @* begin
        case (_5515)
        0:
            _5535 <= _1149;
        1:
            _5535 <= _3649;
        2:
            _5535 <= _3650;
        default:
            _5535 <= _1145;
        endcase
    end
    assign _5528 = _5526[7:4];
    assign _5529 = { _2698,
                     _5528 };
    assign _5524 = _5522[7:2];
    assign _5525 = { _3584,
                     _5524 };
    assign _5520 = f_pins_s[7:1];
    assign _5521 = { _2438,
                     _5520 };
    assign _5518 = _5509[0:0];
    assign _5522 = _5518 ? _5521 : f_pins_s;
    assign _5517 = _5509[1:1];
    assign _5526 = _5517 ? _5525 : _5522;
    assign _5516 = _5509[2:2];
    assign _5530 = _5516 ? _5529 : _5526;
    assign _5536 = _5530 & _5535;
    assign _5537 = _5536[0:0];
    assign _5539 = { _5537,
                     _5538 };
    always @* begin
        case (_5515)
        0:
            _5546 <= _5539;
        1:
            _5546 <= _5542;
        2:
            _5546 <= _5545;
        default:
            _5546 <= _5536;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5557 <= f_rx_sr;
        1:
            _5557 <= _5546;
        2:
            _5557 <= _5556;
        default:
            _5557 <= f_rx_sr;
        endcase
    end
    assign _5558 = f_act_en ? _5557 : f_rx_sr;
    assign _289 = _5558;
    always @(posedge _439) begin
        if (_437)
            f_rx_sr <= _480;
        else
            f_rx_sr <= _289;
    end
    assign _4680 = f_partial ? _4679 : f_rx_sr;
    always @(posedge _439) begin
        if (_437)
            f_eng_d <= _480;
        else
            f_eng_d <= _4680;
    end
    assign _5483 = f_eng_wait & f_eng_push;
    assign _5587 = _5483 ? f_eng_wait : _2438;
    assign _5477 = ~ f_eng_wait;
    assign _5478 = _5477 & f_eng_push;
    assign _5585 = _5478 ? _2440 : f_eng_wait;
    assign _5574 = _5572[3:0];
    assign _5513 = _291[4:3];
    assign _291 = host_rx_group;
    assign _5510 = _291[2:0];
    assign _5509 = _5504[2:0];
    assign _5511 = _5509 == _5510;
    assign _5514 = _5511 ? _5513 : _3584;
    assign _5503 = _293[39:35];
    assign _5502 = _293[34:30];
    assign _5501 = _293[29:25];
    assign _5500 = _293[24:20];
    assign _5499 = _293[19:15];
    assign _5498 = _293[14:10];
    assign _5497 = _293[9:5];
    assign _293 = host_rx_map;
    assign _5496 = _293[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5504 <= _5496;
        1:
            _5504 <= _5497;
        2:
            _5504 <= _5498;
        3:
            _5504 <= _5499;
        4:
            _5504 <= _5500;
        5:
            _5504 <= _5501;
        6:
            _5504 <= _5502;
        default:
            _5504 <= _5503;
        endcase
    end
    assign _5505 = _5504[4:3];
    assign _5507 = _5505 == _3584;
    assign _5508 = ~ _5507;
    assign _5515 = _5508 ? _5505 : _5514;
    always @* begin
        case (_5515)
        0:
            _5571 <= _2688;
        1:
            _5571 <= _3402;
        2:
            _5571 <= _3414;
        default:
            _5571 <= _3438;
        endcase
    end
    assign _5566 = { gnd,
                     f_rx_n };
    assign _5572 = _5566 + _5571;
    assign _5573 = _3438 < _5572;
    assign _5576 = _5573 ? _2347 : _5574;
    assign _5562 = f_a_rx_op == _2675;
    assign _5564 = _5562 ? _2698 : f_rx_n;
    assign _5560 = f_a_rx_op == _2760;
    assign _5577 = _5560 ? _5576 : _5564;
    assign _5559 = f_a_rx_op == _2759;
    assign _5578 = _5559 ? _5576 : _5577;
    assign _5579 = f_act_en ? _5578 : f_rx_n;
    assign _294 = _5579;
    always @(posedge _439) begin
        if (_437)
            f_rx_n <= _2698;
        else
            f_rx_n <= _294;
    end
    assign _2317 = f_rx_n == _2698;
    assign _2318 = ~ _2317;
    assign _2308 = _1824[102:100];
    assign _2307 = _1814[102:100];
    assign _2306 = _1804[102:100];
    assign _2305 = _1334[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2305;
        1:
            f_w_rx_pin <= _2306;
        2:
            f_w_rx_pin <= _2307;
        default:
            f_w_rx_pin <= _2308;
        endcase
    end
    assign _2310 = f_w_rx_pin[0:0];
    assign _2304 = ~ f_entry_now;
    assign f_partial = _2304 & _2310;
    assign _2312 = ~ f_partial;
    assign _2319 = _2312 | _2318;
    assign _2297 = _1824[97:96];
    assign _2296 = _1814[97:96];
    assign _2295 = _1804[97:96];
    assign _2294 = _1334[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2294;
        1:
            f_w_rx_op <= _2295;
        2:
            f_w_rx_op <= _2296;
        default:
            f_w_rx_op <= _2297;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3584 : f_w_rx_op;
    assign _2302 = f_a_rx_op == _2675;
    assign _2303 = f_act_en & _2302;
    assign _2320 = _2303 & _2319;
    always @(posedge _439) begin
        if (_437)
            f_eng_push <= _2438;
        else
            f_eng_push <= _2320;
    end
    assign _2329 = f_eng_wait | f_eng_push;
    assign _2326 = _1156 | _1238;
    assign _2327 = ~ _2326;
    assign _2325 = ~ _1122;
    assign _2328 = _2325 & _2327;
    assign _2330 = _2328 & _2329;
    assign _5588 = _2330 ? _5587 : _5585;
    assign _296 = host_rx_commit;
    always @(posedge _439) begin
        if (_437)
            _5582 <= _2438;
        else
            _5582 <= f_viol_now;
    end
    assign _297 = _5582;
    assign _5583 = _297 & _296;
    assign _298 = _5583;
    assign _5590 = _298 ? _2438 : _5588;
    assign _299 = _5590;
    always @(posedge _439) begin
        if (_437)
            f_eng_wait <= _2438;
        else
            f_eng_wait <= _299;
    end
    assign _5591 = f_eng_wait ? _5481 : f_eng_d;
    assign _5593 = _1242 ? _5592 : _5591;
    assign _5594 = _1122 ? g_byte_0 : _5593;
    assign _300 = _5594;
    assign _301 = _300;
    assign _4222 = { gnd,
                     _301 };
    assign _303 = host_tx_data;
    assign _305 = host_tx_mark;
    assign _4221 = { _305,
                     _303 };
    assign _4223 = _361 ? _4222 : _4221;
    always @(posedge _439) begin
        if (_437)
            _4237 <= _2750;
        else
            if (_4236)
                _4237 <= _4223;
    end
    assign _5600 = _4220 + _2688;
    assign _5597 = ~ f_tx_empty;
    assign _2431 = ~ _356;
    assign _2432 = _342 & _2431;
    assign _2433 = ~ _2432;
    assign _2434 = _2430 & _2433;
    assign _2415 = ~ _413;
    assign _2416 = _415 & _2415;
    assign _2417 = ~ _2416;
    assign _2418 = _2414 & _2417;
    assign _2435 = _2418 | _2434;
    assign _2400 = f_a_tx_op == _2760;
    assign _2394 = _2393[28:27];
    assign _2392 = _1445[28:27];
    assign _2395 = _1305 ? _2394 : _2392;
    assign _2390 = _1824[95:94];
    assign _2389 = _1814[95:94];
    assign _2388 = _1804[95:94];
    assign _2387 = _1334[95:94];
    always @* begin
        case (f_winner)
        0:
            _2391 <= _2387;
        1:
            _2391 <= _2388;
        2:
            _2391 <= _2389;
        default:
            _2391 <= _2390;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2395 : _2391;
    assign _2398 = f_a_tx_op == _2759;
    assign _2401 = _2398 | _2400;
    assign _5595 = f_act_en & _2401;
    assign _5596 = _5595 | _2435;
    assign _306 = _5596;
    assign _5598 = _306 & _5597;
    assign _5601 = _5598 ? _5600 : _4220;
    assign _307 = _5601;
    always @(posedge _439) begin
        if (_437)
            _4220 <= _2686;
        else
            _4220 <= _307;
    end
    always @* begin
        case (_4220)
        0:
            _4424 <= _4237;
        1:
            _4424 <= _4243;
        2:
            _4424 <= _4249;
        3:
            _4424 <= _4255;
        4:
            _4424 <= _4261;
        5:
            _4424 <= _4267;
        6:
            _4424 <= _4273;
        7:
            _4424 <= _4279;
        8:
            _4424 <= _4285;
        9:
            _4424 <= _4291;
        10:
            _4424 <= _4297;
        11:
            _4424 <= _4303;
        12:
            _4424 <= _4309;
        13:
            _4424 <= _4315;
        14:
            _4424 <= _4321;
        15:
            _4424 <= _4327;
        16:
            _4424 <= _4333;
        17:
            _4424 <= _4339;
        18:
            _4424 <= _4345;
        19:
            _4424 <= _4351;
        20:
            _4424 <= _4357;
        21:
            _4424 <= _4363;
        22:
            _4424 <= _4369;
        23:
            _4424 <= _4375;
        24:
            _4424 <= _4381;
        25:
            _4424 <= _4387;
        26:
            _4424 <= _4393;
        27:
            _4424 <= _4399;
        28:
            _4424 <= _4405;
        29:
            _4424 <= _4411;
        30:
            _4424 <= _4417;
        default:
            _4424 <= _4423;
        endcase
    end
    assign _4425 = _4424[7:0];
    assign _4216 = ~ _356;
    assign _4217 = _342 & _4216;
    assign _4426 = _4217 ? _284 : _4425;
    assign _308 = _5213;
    assign _2427 = ~ _308;
    assign _2425 = ~ _356;
    assign _2426 = _342 & _2425;
    assign _2428 = _2426 ? _2427 : f_tx_empty;
    assign _4428 = _2428 ? _1145 : _4426;
    assign _5608 = g_byte[7:1];
    assign _5609 = { _1003,
                     _5608 };
    assign _5606 = g_byte[6:0];
    assign _5607 = { _5606,
                     _1003 };
    assign _5610 = _311 ? _5609 : _5607;
    assign _5611 = _1181 ? _5610 : _5605;
    assign _5612 = _1172 ? _5611 : _5605;
    assign _5613 = _1157 ? _5612 : _5605;
    assign _5614 = _1012 ? _5605 : _5613;
    assign _5602 = g_data_left ? _4429 : g_byte;
    assign _5603 = _985 ? g_byte : _5602;
    assign _5604 = _1217 ? _5603 : g_byte;
    assign _5605 = _1209 ? _5604 : g_byte;
    assign _5615 = _955 ? _5614 : _5605;
    assign _309 = _5615;
    always @(posedge _439) begin
        if (_437)
            g_byte <= _480;
        else
            g_byte <= _309;
    end
    assign _4429 = _2423 ? _4428 : g_byte;
    assign _4430 = _4429[0:0];
    assign _4438 = { _4430,
                     _4431,
                     _4432,
                     _4433,
                     _4434,
                     _4435,
                     _4436,
                     _4437 };
    assign _311 = host_lane1_lsb_first;
    assign _4439 = _311 ? _4429 : _4438;
    assign _4440 = _4439[0:0];
    assign _5623 = g_bitpos + _758;
    assign _5624 = _1181 ? _5623 : _5621;
    assign _5625 = _1172 ? _5624 : _5621;
    assign _5626 = _1157 ? _5625 : _5621;
    assign _5627 = _1012 ? _5621 : _5626;
    assign _5617 = g_bitpos + _758;
    assign _5618 = g_data_left ? _5617 : g_bitpos;
    assign _5619 = _985 ? g_bitpos : _5618;
    assign _5620 = _1217 ? _5619 : g_bitpos;
    assign _5621 = _1209 ? _5620 : g_bitpos;
    assign _5628 = _955 ? _5627 : _5621;
    assign _5630 = _769 ? _717 : _5628;
    assign _312 = _5630;
    always @(posedge _439) begin
        if (_437)
            g_bitpos <= _717;
        else
            g_bitpos <= _312;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4448 <= _4440;
        1:
            _4448 <= _4441;
        2:
            _4448 <= _4442;
        3:
            _4448 <= _4443;
        4:
            _4448 <= _4444;
        5:
            _4448 <= _4445;
        6:
            _4448 <= _4446;
        default:
            _4448 <= _4447;
        endcase
    end
    assign _314 = host_lane1_crc_inv;
    assign _316 = host_lane1_init;
    assign _5683 = g_crc[30:0];
    assign _5685 = { _5683,
                     _2438 };
    assign _5676 = g_crc[31:31];
    assign _5677 = _1003 ^ _5676;
    assign _5679 = _5677 ? _325 : _2803;
    assign _5673 = g_crc[30:0];
    assign _5675 = { _5673,
                     _2438 };
    assign _5680 = _5675 ^ _5679;
    assign _318 = host_lane1_len_pos;
    assign _5669 = g_cnt[5:0];
    assign _5670 = _5669 < _318;
    assign _5671 = ~ _5670;
    assign _5664 = g_cnt[15:6];
    assign _5666 = _5664 == _2727;
    assign _5667 = ~ _5666;
    assign _320 = host_lane1_crc_resid;
    assign _5663 = ~ _320;
    assign _5668 = _5663 | _5667;
    assign _5672 = _5668 | _5671;
    assign _5681 = _5672 ? _5680 : _5662;
    assign _5682 = _1172 ? _5681 : _5662;
    assign _322 = host_lane1_crc_width;
    assign _5640 = g_left - _6113;
    assign _5641 = _4924 ? _5640 : _5638;
    assign _5642 = _1157 ? _5641 : _5638;
    assign _5643 = _1012 ? _5638 : _5642;
    assign _5634 = g_left - _6113;
    assign _5635 = g_data_left ? g_left : _5634;
    assign _5636 = _985 ? g_left : _5635;
    assign _5637 = _1217 ? _5636 : g_left;
    assign _5638 = _1209 ? _5637 : g_left;
    assign _5644 = _955 ? _5643 : _5638;
    assign _5645 = _5632 ? _322 : _5644;
    assign _5647 = _769 ? _6111 : _5645;
    assign _323 = _5647;
    always @(posedge _439) begin
        if (_437)
            g_left <= _6111;
        else
            g_left <= _323;
    end
    assign _1215 = g_left == _6111;
    assign _1216 = ~ _1215;
    assign _4922 = ~ g_data_left;
    assign _4921 = _955 & _1157;
    assign _4923 = _4921 & _4922;
    assign _4924 = _4923 & _1216;
    assign _5686 = _4924 ? _5685 : _5682;
    assign _1157 = ~ _985;
    assign _5687 = _1157 ? _5686 : _5662;
    assign _5688 = _1012 ? _5662 : _5687;
    assign _325 = host_lane1_poly;
    assign _5654 = g_crc[31:31];
    assign _5655 = _4450 ^ _5654;
    assign _5657 = _5655 ? _325 : _2803;
    assign _5651 = g_crc[30:0];
    assign _5653 = { _5651,
                     _2438 };
    assign _5658 = _5653 ^ _5657;
    assign _5648 = g_crc[30:0];
    assign _5650 = { _5648,
                     _2438 };
    assign _5659 = g_data_left ? _5658 : _5650;
    assign _5660 = _985 ? g_crc : _5659;
    assign _5661 = _1217 ? _5660 : g_crc;
    assign _5662 = _1209 ? _5661 : g_crc;
    assign _5689 = _955 ? _5688 : _5662;
    assign _5690 = _769 ? _316 : _5689;
    assign _5692 = _767 ? _2803 : _5690;
    assign _326 = _5692;
    always @(posedge _439) begin
        if (_437)
            g_crc <= _2803;
        else
            g_crc <= _326;
    end
    assign _4211 = g_crc[31:31];
    assign _4212 = _4211 ^ _314;
    assign _4449 = g_data_left ? _4448 : _4212;
    assign _4450 = _985 ? _1009 : _4449;
    assign _5693 = _1217 ? _4450 : g_last;
    assign _5694 = _1209 ? _5693 : g_last;
    assign _5696 = _955 ? _5695 : _5694;
    assign _5698 = _769 ? _2440 : _5696;
    assign _327 = _5698;
    always @(posedge _439) begin
        if (_437)
            g_last <= vdd;
        else
            g_last <= _327;
    end
    assign _1008 = ~ g_last;
    assign _1005 = _334 == _2759;
    assign _1009 = _1005 ? _1008 : gnd;
    assign _5700 = _350 == _2759;
    assign _5701 = _5700 ? _787 : g_prev;
    assign _5702 = _955 ? _5701 : g_prev;
    assign _5704 = _769 ? _2440 : _5702;
    assign _328 = _5704;
    always @(posedge _439) begin
        if (_437)
            g_prev <= vdd;
        else
            g_prev <= _328;
    end
    assign _1002 = _787 == g_prev;
    assign _5705 = _884 ? _787 : _998;
    assign _5706 = _955 ? _998 : _5705;
    assign _329 = _5706;
    always @(posedge _439) begin
        if (_437)
            _998 <= _2438;
        else
            _998 <= _329;
    end
    assign _994 = ~ _884;
    assign _5708 = _884 ? _2440 : _992;
    assign _5710 = _955 ? _2438 : _5708;
    assign _5712 = _769 ? _2438 : _5710;
    assign _330 = _5712;
    always @(posedge _439) begin
        if (_437)
            _992 <= _2438;
        else
            _992 <= _330;
    end
    assign _988 = ~ _352;
    assign _989 = _798 & _988;
    assign _993 = _989 & _992;
    assign _995 = _993 & _994;
    assign _999 = _995 ? _998 : _787;
    assign _987 = _350 == _2759;
    assign _1003 = _987 ? _1002 : _999;
    assign _1010 = _1003 == _1009;
    assign _1011 = ~ _1010;
    assign _1012 = _985 & _1011;
    assign _5723 = _1012 ? _5718 : _5722;
    assign _5714 = g_cnt + _6266;
    assign _5715 = g_data_left ? _5714 : g_cnt;
    assign _5716 = _985 ? g_cnt : _5715;
    assign _5717 = _1217 ? _5716 : g_cnt;
    assign _5718 = _1209 ? _5717 : g_cnt;
    assign _5724 = _955 ? _5723 : _5718;
    assign _5726 = _769 ? _2268 : _5724;
    assign _331 = _5726;
    always @(posedge _439) begin
        if (_437)
            g_cnt <= _2268;
        else
            g_cnt <= _331;
    end
    assign g_data_left = g_cnt < _1170;
    assign _1210 = _985 | g_data_left;
    assign _1217 = _1210 | _1216;
    assign _5743 = _1217 ? _5742 : g_run;
    assign _5744 = _1209 ? _5743 : g_run;
    assign _5762 = _955 ? _5761 : _5744;
    assign _5764 = _769 ? _717 : _5762;
    assign _332 = _5764;
    always @(posedge _439) begin
        if (_437)
            g_run <= _717;
        else
            g_run <= _332;
    end
    assign _984 = g_run == _178;
    assign _334 = host_lane1_stuff;
    assign _979 = _334 == _3584;
    assign _980 = ~ _979;
    assign _985 = _980 & _984;
    assign _2419 = ~ _985;
    assign _2420 = _2419 & g_data_left;
    assign _2423 = _2420 & _2422;
    assign _951 = ~ _945;
    assign _952 = _948 & _951;
    always @(posedge _439) begin
        if (_437)
            _948 <= _2438;
        else
            _948 <= _945;
    end
    assign _949 = ~ _948;
    assign _941 = _516[7:7];
    assign _940 = _516[6:6];
    assign _939 = _516[5:5];
    assign _938 = _516[4:4];
    assign _937 = _516[3:3];
    assign _936 = _516[2:2];
    assign _935 = _516[1:1];
    assign _934 = _516[0:0];
    assign _336 = host_lane1_clk_pin;
    always @* begin
        case (_336)
        0:
            _942 <= _934;
        1:
            _942 <= _935;
        2:
            _942 <= _936;
        3:
            _942 <= _937;
        4:
            _942 <= _938;
        5:
            _942 <= _939;
        6:
            _942 <= _940;
        default:
            _942 <= _941;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _945 <= _2438;
        else
            _945 <= _942;
    end
    assign _950 = _945 & _949;
    assign _338 = host_lane1_clk_edge;
    assign _953 = _338 ? _952 : _950;
    assign _1205 = g_ph == _2268;
    assign _909 = _884 & _908;
    assign _910 = _909 & g_hoff;
    assign _1202 = ~ _910;
    assign _1201 = ~ _904;
    assign _1203 = _1201 & _1202;
    assign _1206 = _1203 & _1205;
    assign _1207 = _801 ? vdd : _1206;
    assign _1208 = _352 ? _953 : _1207;
    assign _1199 = ~ _356;
    assign _1198 = _774 | _1197;
    assign _1200 = _1198 & _1199;
    assign _1209 = _1200 & _1208;
    assign _2424 = _1209 & _2423;
    assign _2430 = _2424 & _2429;
    assign _5765 = ~ _356;
    assign _5766 = _342 & _5765;
    assign _5767 = _5766 & _2430;
    assign _5771 = _5767 ? _2438 : _5769;
    assign _5408 = _410 == _2502;
    assign _5773 = _5408 ? _2438 : _5771;
    assign _5421 = _410 == _720;
    assign _5419 = _410 == _2501;
    assign _5422 = _5419 | _5421;
    assign _5423 = _5422 | _447;
    assign _5775 = _5423 ? _2438 : _5773;
    assign _339 = _5775;
    always @(posedge _439) begin
        if (_437)
            _5213 <= _2438;
        else
            _5213 <= _339;
    end
    assign _5777 = _5213 | _5776;
    assign _340 = _5777;
    assign _1194 = ~ _356;
    assign _342 = host_pkt1_en;
    assign _1195 = _342 & _1194;
    assign _1196 = _796 & _1195;
    assign _1197 = _1196 & _340;
    assign _4478 = _796 & _794;
    assign _4477 = _774 | _804;
    assign _4479 = _4477 | _4478;
    assign _4480 = _4479 | _1197;
    assign _4482 = _4480 & _4481;
    assign _5788 = _4482 ? _5787 : g_ph;
    assign _5790 = _769 ? _2268 : _5788;
    assign _343 = _5790;
    always @(posedge _439) begin
        if (_437)
            g_ph <= _2268;
        else
            g_ph <= _343;
    end
    assign _905 = g_ph < _890;
    assign _835 = _571[7:7];
    assign _834 = _571[6:6];
    assign _833 = _571[5:5];
    assign _832 = _571[4:4];
    assign _831 = _571[3:3];
    assign _830 = _571[2:2];
    assign _829 = _571[1:1];
    assign _828 = _571[0:0];
    always @* begin
        case (_348)
        0:
            _836 <= _828;
        1:
            _836 <= _829;
        2:
            _836 <= _830;
        3:
            _836 <= _831;
        4:
            _836 <= _832;
        5:
            _836 <= _833;
        6:
            _836 <= _834;
        default:
            _836 <= _835;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _839 <= _2438;
        else
            _839 <= _836;
    end
    assign _840 = _839 == _787;
    assign _859 = ~ g_hoff;
    assign _860 = _859 & _840;
    assign _908 = _860 ? _907 : _905;
    assign _899 = _864[17:0];
    assign _897 = _864[18:18];
    assign _898 = ~ _897;
    assign _900 = { _898,
                    _899 };
    assign _895 = _892[17:0];
    assign _886 = _346[15:1];
    assign _887 = { _2438,
                    _886 };
    always @(posedge _439) begin
        if (_437)
            _890 <= _2268;
        else
            _890 <= _887;
    end
    assign _892 = { gnd,
                    _890,
                    _2759 };
    assign _893 = _892[18:18];
    assign _894 = ~ _893;
    assign _896 = { _894,
                    _895 };
    assign _901 = _896 < _900;
    assign _5791 = _901 | _908;
    assign _5792 = _884 & _5791;
    assign _5797 = _5792 ? _5796 : _5795;
    assign _5799 = _769 ? _2438 : _5797;
    assign _344 = _5799;
    always @(posedge _439) begin
        if (_437)
            g_hoff <= _2438;
        else
            g_hoff <= _344;
    end
    assign _842 = g_hoff & _841;
    assign _858 = _842 ? _857 : _856;
    assign _864 = { _858,
                    _863,
                    vdd };
    assign _865 = _864[18:18];
    assign _866 = ~ _865;
    assign _868 = { _866,
                    _867 };
    assign _823 = _820[17:0];
    assign _816 = { _717,
                    _346 };
    assign _346 = host_lane1_div_int;
    assign _809 = _346[15:1];
    assign _810 = { _2438,
                    _809 };
    assign _811 = { _717,
                    _810 };
    assign _812 = _811[16:0];
    assign _814 = { _812,
                    _3584 };
    assign _817 = _814 - _816;
    always @(posedge _439) begin
        if (_437)
            _820 <= _621;
        else
            _820 <= _817;
    end
    assign _821 = _820[18:18];
    assign _822 = ~ _821;
    assign _824 = { _822,
                    _823 };
    assign _869 = _824 < _868;
    assign _883 = _869 & _882;
    assign _804 = g_mode == _2675;
    assign _805 = _774 | _804;
    assign _802 = _794 & _798;
    assign _806 = _802 & _805;
    assign _884 = _806 & _883;
    assign _902 = _884 & _901;
    assign _904 = _902 & _903;
    assign _930 = _904 ? _929 : _928;
    assign _798 = _350 == _2760;
    assign _799 = ~ _798;
    assign _796 = g_mode == _2759;
    assign _800 = _796 | _799;
    assign _793 = ~ _352;
    always @(posedge _439) begin
        if (_437)
            _790 <= _2438;
        else
            _790 <= _787;
    end
    assign _783 = _516[7:7];
    assign _782 = _516[6:6];
    assign _781 = _516[5:5];
    assign _780 = _516[4:4];
    assign _779 = _516[3:3];
    assign _778 = _516[2:2];
    assign _777 = _516[1:1];
    assign _776 = _516[0:0];
    assign _348 = host_lane1_data_pin;
    always @* begin
        case (_348)
        0:
            _784 <= _776;
        1:
            _784 <= _777;
        2:
            _784 <= _778;
        3:
            _784 <= _779;
        4:
            _784 <= _780;
        5:
            _784 <= _781;
        6:
            _784 <= _782;
        default:
            _784 <= _783;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _787 <= _2438;
        else
            _787 <= _784;
    end
    assign _791 = _787 ^ _790;
    assign _792 = _356 & _791;
    assign _794 = _792 & _793;
    assign _801 = _794 & _800;
    assign _933 = _801 ? _932 : _930;
    assign _954 = _352 ? _953 : _933;
    assign _350 = host_lane1_code;
    assign _962 = _350 == _2760;
    assign _963 = ~ _962;
    assign _352 = host_lane1_clk_pin_en;
    assign _959 = ~ _352;
    assign _354 = host_lane1_readback;
    assign _356 = host_lane1_dir;
    assign _956 = ~ _356;
    assign _957 = _774 & _956;
    assign _958 = _957 & _354;
    assign _960 = _958 & _959;
    assign _964 = _960 & _963;
    assign _965 = _964 & _954;
    assign _970 = _965 & _969;
    assign _5809 = _970 ? _3584 : _5807;
    assign _5861 = _955 ? _5860 : _5809;
    assign _1192 = _410 == _2501;
    assign _5863 = _1192 ? _3584 : _5861;
    assign _5632 = _410 == _2500;
    assign _5870 = _5632 ? _5869 : _5863;
    assign _769 = _410 == _2502;
    assign _5877 = _769 ? _5876 : _5870;
    assign _766 = _410 == _720;
    assign _767 = _766 | _447;
    assign _5879 = _767 ? _3584 : _5877;
    assign _357 = _5879;
    always @(posedge _439) begin
        if (_437)
            g_mode <= _3584;
        else
            g_mode <= _357;
    end
    assign _774 = g_mode == _2760;
    assign _775 = _774 & _356;
    assign _955 = _775 & _954;
    assign _1158 = _955 & _1157;
    assign _1172 = _1158 & g_data_left;
    assign _1181 = _1172 & _1180;
    assign g_rx_push = _1181 & _1186;
    always @(posedge _439) begin
        if (_437)
            g_push_r <= _2438;
        else
            g_push_r <= g_rx_push;
    end
    assign _1235 = g_push_r | _1234;
    assign _1238 = _1235 & _1237;
    assign _5468 = ~ _1156;
    assign _5469 = _5468 & _1238;
    assign _5881 = _5469 ? _2440 : _1156;
    assign _5884 = _1242 ? _5883 : _5881;
    assign _358 = _5884;
    always @(posedge _439) begin
        if (_437)
            _1156 <= _2438;
        else
            _1156 <= _358;
    end
    assign _1241 = _1156 | _1238;
    assign _1240 = ~ _1122;
    assign _1242 = _1240 & _1241;
    assign _1120 = _415 & _413;
    assign _1121 = ~ _1120;
    assign _1114 = ~ g_rx_push_0;
    assign _1108 = g_bitpos_0 + _758;
    assign _1103 = ~ _730;
    assign g_tx_bit_0 = _1093 & _1101;
    assign _1104 = g_tx_bit_0 & _1103;
    assign _1105 = _1104 & g_data_left_0;
    assign _1106 = _1065 | _1105;
    assign _1109 = _1106 ? _1108 : g_bitpos_0;
    assign _1111 = _1109 == _717;
    assign _1112 = ~ _1111;
    assign _1077 = _1076 & _413;
    assign _1113 = _1077 & _1112;
    assign _1115 = _1113 & _1114;
    always @(posedge _439) begin
        if (_437)
            _1118 <= _2438;
        else
            _1118 <= _1115;
    end
    assign _1070 = g_bitpos_0 == _2500;
    assign g_rx_push_0 = _1065 & _1070;
    always @(posedge _439) begin
        if (_437)
            g_push_r_0 <= _2438;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1119 = g_push_r_0 | _1118;
    assign _1122 = _1119 & _1121;
    assign _5142 = _1122 | _1242;
    assign _360 = host_rx_to_tx;
    assign _5143 = _360 & _5142;
    assign _361 = _5143;
    assign _4228 = _361 | _4227;
    assign _4230 = _4228 & _4229;
    assign _5885 = _4230 ^ _5598;
    assign _5891 = _5885 ? _5890 : _362;
    always @(posedge _439) begin
        if (_437)
            _5894 <= _6111;
        else
            _5894 <= _5891;
    end
    assign _362 = _5894;
    assign f_tx_empty = _362 == _6111;
    assign _2409 = ~ _413;
    assign _2410 = _415 & _2409;
    assign _2412 = _2410 ? _2411 : f_tx_empty;
    assign _4972 = _2412 ? _1145 : _4970;
    assign _5901 = g_byte_0[7:1];
    assign _5902 = { _748,
                     _5901 };
    assign _5899 = g_byte_0[6:0];
    assign _5900 = { _5899,
                     _748 };
    assign _5903 = _365 ? _5902 : _5900;
    assign _5904 = _1065 ? _5903 : _5898;
    assign _5905 = _1056 ? _5904 : _5898;
    assign _5906 = _1041 ? _5905 : _5898;
    assign _5907 = _757 ? _5898 : _5906;
    assign _5895 = g_data_left_0 ? _4973 : g_byte_0;
    assign _5896 = _730 ? g_byte_0 : _5895;
    assign _5897 = _1101 ? _5896 : g_byte_0;
    assign _5898 = _1093 ? _5897 : g_byte_0;
    assign _5908 = _700 ? _5907 : _5898;
    assign _363 = _5908;
    always @(posedge _439) begin
        if (_437)
            g_byte_0 <= _480;
        else
            g_byte_0 <= _363;
    end
    assign _4973 = _2407 ? _4972 : g_byte_0;
    assign _4974 = _4973[0:0];
    assign _4982 = { _4974,
                     _4975,
                     _4976,
                     _4977,
                     _4978,
                     _4979,
                     _4980,
                     _4981 };
    assign _365 = host_lane0_lsb_first;
    assign _4983 = _365 ? _4973 : _4982;
    assign _4984 = _4983[0:0];
    assign _5916 = g_bitpos_0 + _758;
    assign _367 = host_lane0_skip;
    assign _1061 = g_cnt_0[5:0];
    assign _1062 = _1061 < _367;
    assign _1063 = ~ _1062;
    assign _1057 = g_cnt_0[15:6];
    assign _1059 = _1057 == _2727;
    assign _1060 = ~ _1059;
    assign _1064 = _1060 | _1063;
    assign _1065 = _1056 & _1064;
    assign _5917 = _1065 ? _5916 : _5914;
    assign _5918 = _1056 ? _5917 : _5914;
    assign _5919 = _1041 ? _5918 : _5914;
    assign _5920 = _757 ? _5914 : _5919;
    assign _5910 = g_bitpos_0 + _758;
    assign _5911 = g_data_left_0 ? _5910 : g_bitpos_0;
    assign _5912 = _730 ? g_bitpos_0 : _5911;
    assign _5913 = _1101 ? _5912 : g_bitpos_0;
    assign _5914 = _1093 ? _5913 : g_bitpos_0;
    assign _5921 = _700 ? _5920 : _5914;
    assign _5923 = _507 ? _717 : _5921;
    assign _368 = _5923;
    always @(posedge _439) begin
        if (_437)
            g_bitpos_0 <= _717;
        else
            g_bitpos_0 <= _368;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4992 <= _4984;
        1:
            _4992 <= _4985;
        2:
            _4992 <= _4986;
        3:
            _4992 <= _4987;
        4:
            _4992 <= _4988;
        5:
            _4992 <= _4989;
        6:
            _4992 <= _4990;
        default:
            _4992 <= _4991;
        endcase
    end
    assign _370 = host_lane0_crc_inv;
    assign _372 = host_lane0_init;
    assign _5976 = g_crc_0[30:0];
    assign _5978 = { _5976,
                     _2438 };
    assign _5969 = g_crc_0[31:31];
    assign _5970 = _748 ^ _5969;
    assign _5972 = _5970 ? _381 : _2803;
    assign _5966 = g_crc_0[30:0];
    assign _5968 = { _5966,
                     _2438 };
    assign _5973 = _5968 ^ _5972;
    assign _374 = host_lane0_len_pos;
    assign _5962 = g_cnt_0[5:0];
    assign _5963 = _5962 < _374;
    assign _5964 = ~ _5963;
    assign _5957 = g_cnt_0[15:6];
    assign _5959 = _5957 == _2727;
    assign _5960 = ~ _5959;
    assign _376 = host_lane0_crc_resid;
    assign _5956 = ~ _376;
    assign _5961 = _5956 | _5960;
    assign _5965 = _5961 | _5964;
    assign _5974 = _5965 ? _5973 : _5955;
    assign _1042 = _700 & _1041;
    assign _1056 = _1042 & g_data_left_0;
    assign _5975 = _1056 ? _5974 : _5955;
    assign _378 = host_lane0_crc_width;
    assign _5933 = g_left_0 - _6113;
    assign _5934 = _5058 ? _5933 : _5931;
    assign _5935 = _1041 ? _5934 : _5931;
    assign _5936 = _757 ? _5931 : _5935;
    assign _5927 = g_left_0 - _6113;
    assign _5928 = g_data_left_0 ? g_left_0 : _5927;
    assign _5929 = _730 ? g_left_0 : _5928;
    assign _5930 = _1101 ? _5929 : g_left_0;
    assign _5931 = _1093 ? _5930 : g_left_0;
    assign _5937 = _700 ? _5936 : _5931;
    assign _5938 = _5925 ? _378 : _5937;
    assign _5940 = _507 ? _6111 : _5938;
    assign _379 = _5940;
    always @(posedge _439) begin
        if (_437)
            g_left_0 <= _6111;
        else
            g_left_0 <= _379;
    end
    assign _1099 = g_left_0 == _6111;
    assign _1100 = ~ _1099;
    assign _5056 = ~ g_data_left_0;
    assign _5055 = _700 & _1041;
    assign _5057 = _5055 & _5056;
    assign _5058 = _5057 & _1100;
    assign _5979 = _5058 ? _5978 : _5975;
    assign _1041 = ~ _730;
    assign _5980 = _1041 ? _5979 : _5955;
    assign _5981 = _757 ? _5955 : _5980;
    assign _381 = host_lane0_poly;
    assign _5947 = g_crc_0[31:31];
    assign _5948 = _4994 ^ _5947;
    assign _5950 = _5948 ? _381 : _2803;
    assign _5944 = g_crc_0[30:0];
    assign _5946 = { _5944,
                     _2438 };
    assign _5951 = _5946 ^ _5950;
    assign _5941 = g_crc_0[30:0];
    assign _5943 = { _5941,
                     _2438 };
    assign _5952 = g_data_left_0 ? _5951 : _5943;
    assign _5953 = _730 ? g_crc_0 : _5952;
    assign _5954 = _1101 ? _5953 : g_crc_0;
    assign _5955 = _1093 ? _5954 : g_crc_0;
    assign _5982 = _700 ? _5981 : _5955;
    assign _5983 = _507 ? _372 : _5982;
    assign _5985 = _505 ? _2803 : _5983;
    assign _382 = _5985;
    always @(posedge _439) begin
        if (_437)
            g_crc_0 <= _2803;
        else
            g_crc_0 <= _382;
    end
    assign _4966 = g_crc_0[31:31];
    assign _4967 = _4966 ^ _370;
    assign _4993 = g_data_left_0 ? _4992 : _4967;
    assign _4994 = _730 ? _754 : _4993;
    assign _5986 = _1101 ? _4994 : g_last_0;
    assign _5987 = _1093 ? _5986 : g_last_0;
    assign _5989 = _700 ? _5988 : _5987;
    assign _5991 = _507 ? _2440 : _5989;
    assign _383 = _5991;
    always @(posedge _439) begin
        if (_437)
            g_last_0 <= vdd;
        else
            g_last_0 <= _383;
    end
    assign _753 = ~ g_last_0;
    assign _750 = _390 == _2759;
    assign _754 = _750 ? _753 : gnd;
    assign _5993 = _404 == _2759;
    assign _5994 = _5993 ? _528 : g_prev_0;
    assign _5995 = _700 ? _5994 : g_prev_0;
    assign _5997 = _507 ? _2440 : _5995;
    assign _384 = _5997;
    always @(posedge _439) begin
        if (_437)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _384;
    end
    assign _747 = _528 == g_prev_0;
    assign _5998 = _629 ? _528 : _743;
    assign _5999 = _700 ? _743 : _5998;
    assign _385 = _5999;
    always @(posedge _439) begin
        if (_437)
            _743 <= _2438;
        else
            _743 <= _385;
    end
    assign _739 = ~ _629;
    assign _6001 = _629 ? _2440 : _737;
    assign _6003 = _700 ? _2438 : _6001;
    assign _6005 = _507 ? _2438 : _6003;
    assign _386 = _6005;
    always @(posedge _439) begin
        if (_437)
            _737 <= _2438;
        else
            _737 <= _386;
    end
    assign _733 = ~ _408;
    assign _734 = _539 & _733;
    assign _738 = _734 & _737;
    assign _740 = _738 & _739;
    assign _744 = _740 ? _743 : _528;
    assign _732 = _404 == _2759;
    assign _748 = _732 ? _747 : _744;
    assign _755 = _748 == _754;
    assign _756 = ~ _755;
    assign _757 = _730 & _756;
    assign _6016 = _757 ? _6011 : _6015;
    assign _6007 = g_cnt_0 + _6266;
    assign _6008 = g_data_left_0 ? _6007 : g_cnt_0;
    assign _6009 = _730 ? g_cnt_0 : _6008;
    assign _6010 = _1101 ? _6009 : g_cnt_0;
    assign _6011 = _1093 ? _6010 : g_cnt_0;
    assign _6017 = _700 ? _6016 : _6011;
    assign _6019 = _507 ? _2268 : _6017;
    assign _387 = _6019;
    always @(posedge _439) begin
        if (_437)
            g_cnt_0 <= _2268;
        else
            g_cnt_0 <= _387;
    end
    assign g_data_left_0 = g_cnt_0 < _1054;
    assign _1094 = _730 | g_data_left_0;
    assign _1101 = _1094 | _1100;
    assign _6036 = _1101 ? _6035 : g_run_0;
    assign _6037 = _1093 ? _6036 : g_run_0;
    assign _6055 = _700 ? _6054 : _6037;
    assign _6057 = _507 ? _717 : _6055;
    assign _388 = _6057;
    always @(posedge _439) begin
        if (_437)
            g_run_0 <= _717;
        else
            g_run_0 <= _388;
    end
    assign _729 = g_run_0 == _155;
    assign _390 = host_lane0_stuff;
    assign _724 = _390 == _3584;
    assign _725 = ~ _724;
    assign _730 = _725 & _729;
    assign _2403 = ~ _730;
    assign _2404 = _2403 & g_data_left_0;
    assign _2407 = _2404 & _2406;
    assign _696 = ~ _690;
    assign _697 = _693 & _696;
    always @(posedge _439) begin
        if (_437)
            _693 <= _2438;
        else
            _693 <= _690;
    end
    assign _694 = ~ _693;
    assign _686 = _516[7:7];
    assign _685 = _516[6:6];
    assign _684 = _516[5:5];
    assign _683 = _516[4:4];
    assign _682 = _516[3:3];
    assign _681 = _516[2:2];
    assign _680 = _516[1:1];
    assign _679 = _516[0:0];
    assign _392 = host_lane0_clk_pin;
    always @* begin
        case (_392)
        0:
            _687 <= _679;
        1:
            _687 <= _680;
        2:
            _687 <= _681;
        3:
            _687 <= _682;
        4:
            _687 <= _683;
        5:
            _687 <= _684;
        6:
            _687 <= _685;
        default:
            _687 <= _686;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _690 <= _2438;
        else
            _690 <= _687;
    end
    assign _695 = _690 & _694;
    assign _394 = host_lane0_clk_edge;
    assign _698 = _394 ? _697 : _695;
    assign _1089 = g_ph_0 == _2268;
    assign _654 = _629 & _653;
    assign _655 = _654 & g_hoff_0;
    assign _1086 = ~ _655;
    assign _1085 = ~ _649;
    assign _1087 = _1085 & _1086;
    assign _1090 = _1087 & _1089;
    assign _1091 = _542 ? vdd : _1090;
    assign _1092 = _408 ? _698 : _1091;
    assign _1083 = ~ _413;
    assign _1082 = _512 | _1081;
    assign _1084 = _1082 & _1083;
    assign _1093 = _1084 & _1092;
    assign _2408 = _1093 & _2407;
    assign _2414 = _2408 & _2413;
    assign _6058 = ~ _413;
    assign _6059 = _415 & _6058;
    assign _6060 = _6059 & _2414;
    assign _6064 = _6060 ? _2438 : _6062;
    assign _6066 = _4170 ? _2438 : _6064;
    assign _6068 = _4168 ? _2438 : _6066;
    assign _395 = _6068;
    always @(posedge _439) begin
        if (_437)
            _4183 <= _2438;
        else
            _4183 <= _395;
    end
    assign _6070 = _4183 | _6069;
    assign _396 = _6070;
    assign _1078 = ~ _413;
    assign _1079 = _415 & _1078;
    assign _1080 = _537 & _1079;
    assign _1081 = _1080 & _396;
    assign _4073 = _537 & _535;
    assign _4072 = _512 | _545;
    assign _4074 = _4072 | _4073;
    assign _4075 = _4074 | _1081;
    assign _4077 = _4075 & _4076;
    assign _6081 = _4077 ? _6080 : g_ph_0;
    assign _6083 = _507 ? _2268 : _6081;
    assign _397 = _6083;
    always @(posedge _439) begin
        if (_437)
            g_ph_0 <= _2268;
        else
            g_ph_0 <= _397;
    end
    assign _650 = g_ph_0 < _635;
    assign _579 = _571[7:7];
    assign _578 = _571[6:6];
    assign _577 = _571[5:5];
    assign _576 = _571[4:4];
    assign _575 = _571[3:3];
    assign _574 = _571[2:2];
    assign _573 = _571[1:1];
    assign _399 = pins_hn;
    always @(posedge _439) begin
        if (_437)
            _571 <= _480;
        else
            _571 <= _399;
    end
    assign _572 = _571[0:0];
    always @* begin
        case (_406)
        0:
            _580 <= _572;
        1:
            _580 <= _573;
        2:
            _580 <= _574;
        3:
            _580 <= _575;
        4:
            _580 <= _576;
        5:
            _580 <= _577;
        6:
            _580 <= _578;
        default:
            _580 <= _579;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _583 <= _2438;
        else
            _583 <= _580;
    end
    assign _584 = _583 == _528;
    assign _604 = ~ g_hoff_0;
    assign _605 = _604 & _584;
    assign _653 = _605 ? _652 : _650;
    assign _644 = _609[17:0];
    assign _642 = _609[18:18];
    assign _643 = ~ _642;
    assign _645 = { _643,
                    _644 };
    assign _640 = _637[17:0];
    assign _631 = _402[15:1];
    assign _632 = { _2438,
                    _631 };
    always @(posedge _439) begin
        if (_437)
            _635 <= _2268;
        else
            _635 <= _632;
    end
    assign gnd = 1'b0;
    assign _637 = { gnd,
                    _635,
                    _2759 };
    assign _638 = _637[18:18];
    assign _639 = ~ _638;
    assign _641 = { _639,
                    _640 };
    assign _646 = _641 < _645;
    assign _6084 = _646 | _653;
    assign _6085 = _629 & _6084;
    assign _6090 = _6085 ? _6089 : _6088;
    assign _6092 = _507 ? _2438 : _6090;
    assign _400 = _6092;
    always @(posedge _439) begin
        if (_437)
            g_hoff_0 <= _2438;
        else
            g_hoff_0 <= _400;
    end
    assign _586 = g_hoff_0 & _585;
    assign _603 = _586 ? _602 : _601;
    assign _609 = { _603,
                    _608,
                    vdd };
    assign _610 = _609[18:18];
    assign _611 = ~ _610;
    assign _613 = { _611,
                    _612 };
    assign _564 = _561[17:0];
    assign _557 = { _717,
                    _402 };
    assign _402 = host_lane0_div_int;
    assign _550 = _402[15:1];
    assign _551 = { _2438,
                    _550 };
    assign _552 = { _717,
                    _551 };
    assign _553 = _552[16:0];
    assign _555 = { _553,
                    _3584 };
    assign _558 = _555 - _557;
    always @(posedge _439) begin
        if (_437)
            _561 <= _621;
        else
            _561 <= _558;
    end
    assign _562 = _561[18:18];
    assign _563 = ~ _562;
    assign _565 = { _563,
                    _564 };
    assign _614 = _565 < _613;
    assign _628 = _614 & _627;
    assign _545 = g_mode_0 == _2675;
    assign _546 = _512 | _545;
    assign _543 = _535 & _539;
    assign _547 = _543 & _546;
    assign _629 = _547 & _628;
    assign _647 = _629 & _646;
    assign _649 = _647 & _648;
    assign _675 = _649 ? _674 : _673;
    assign _404 = host_lane0_code;
    assign _539 = _404 == _2760;
    assign _540 = ~ _539;
    assign _541 = _537 | _540;
    assign _534 = ~ _408;
    always @(posedge _439) begin
        if (_437)
            _531 <= _2438;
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
            _525 <= _517;
        1:
            _525 <= _518;
        2:
            _525 <= _519;
        3:
            _525 <= _520;
        4:
            _525 <= _521;
        5:
            _525 <= _522;
        6:
            _525 <= _523;
        default:
            _525 <= _524;
        endcase
    end
    always @(posedge _439) begin
        if (_437)
            _528 <= _2438;
        else
            _528 <= _525;
    end
    assign _532 = _528 ^ _531;
    assign _533 = _413 & _532;
    assign _535 = _533 & _534;
    assign _542 = _535 & _541;
    assign _678 = _542 ? _677 : _675;
    assign _408 = host_lane0_clk_pin_en;
    assign _699 = _408 ? _698 : _678;
    assign _512 = g_mode_0 == _2760;
    assign _513 = _512 & _413;
    assign _700 = _513 & _699;
    assign _6154 = _700 ? _6153 : _6102;
    assign _1076 = _410 == _719;
    assign _6156 = _1076 ? _3584 : _6154;
    assign _5925 = _410 == _2506;
    assign _6163 = _5925 ? _6162 : _6156;
    assign _507 = _410 == _758;
    assign _6170 = _507 ? _6169 : _6163;
    assign _504 = _410 == _720;
    assign _505 = _504 | _447;
    assign _6172 = _505 ? _3584 : _6170;
    assign _409 = _6172;
    always @(posedge _439) begin
        if (_437)
            g_mode_0 <= _3584;
        else
            g_mode_0 <= _409;
    end
    assign _537 = g_mode_0 == _2759;
    assign _2451 = _537 | _512;
    assign _4170 = _410 == _758;
    assign _6178 = _4170 ? _2440 : _4178;
    assign _4166 = _410 == _720;
    assign _3638 = _1824[90:88];
    assign _3637 = _1814[90:88];
    assign _3636 = _1804[90:88];
    assign _3635 = _1334[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3635;
        1:
            f_w_tx_pin <= _3636;
        2:
            f_w_tx_pin <= _3637;
        default:
            f_w_tx_pin <= _3638;
        endcase
    end
    assign _3631 = _1824[87:87];
    assign _3630 = _1814[87:87];
    assign _3629 = _1804[87:87];
    assign _3628 = _1334[87:87];
    always @* begin
        case (f_winner)
        0:
            _3632 <= _3628;
        1:
            _3632 <= _3629;
        2:
            _3632 <= _3630;
        default:
            _3632 <= _3631;
        endcase
    end
    assign _6173 = ~ _3632;
    assign _6174 = _2285 & _6173;
    assign _6176 = _6174 ? f_w_tx_pin : _717;
    assign _410 = _6176;
    assign _4164 = _410 == _719;
    assign _4167 = _4164 | _4166;
    assign _4168 = _4167 | _447;
    assign _6180 = _4168 ? _2438 : _6178;
    assign _411 = _6180;
    always @(posedge _439) begin
        if (_437)
            _4178 <= _2438;
        else
            _4178 <= _411;
    end
    assign _413 = host_lane0_dir;
    assign _4174 = ~ _413;
    assign _415 = host_pkt0_en;
    assign _4175 = _415 & _4174;
    assign _4179 = _4175 & _4178;
    assign _4180 = _4179 & _2451;
    assign _4185 = _4180 & _4184;
    assign _4190 = _4185 & _4189;
    assign f_pkt_tx_req0 = _4190 & _2614;
    assign _4194 = f_pkt_tx_req0 | _4193;
    assign f_pkt_g0 = _4173 & _4194;
    assign _6181 = f_pkt_g0 & _4193;
    assign _6183 = _6181 | _6182;
    assign _6185 = _6183 | _6184;
    assign _417 = host_spec_locs_we;
    assign f_spec_we = _417 & _2455;
    assign _6187 = f_spec_we ? _2438 : _6185;
    assign _418 = _6187;
    always @(posedge _439) begin
        if (_437)
            _2556 <= _2438;
        else
            _2556 <= _418;
    end
    assign _4172 = ~ _2556;
    assign _2568 = ~ f_sweeping;
    assign _420 = host_rec_we;
    assign _2567 = _420 & _2455;
    assign f_store_we = _2567 & _2568;
    assign _6191 = f_pf_n + _758;
    assign _6192 = _6189 ? _6191 : f_pf_n;
    assign _6194 = _4065 ? _717 : _6192;
    assign _6195 = _4009 ? _717 : _6194;
    assign _421 = _6195;
    always @(posedge _439) begin
        if (_437)
            f_pf_n <= _717;
        else
            f_pf_n <= _421;
    end
    assign _2562 = f_pf_n[2:2];
    assign _2563 = ~ _2562;
    assign _2558 = f_beat_r < _720;
    assign _2564 = _1305 ? _2563 : _2558;
    assign f_fetch_rd = f_in_fetch & _2564;
    assign _2566 = f_fetch_rd | f_sweeping;
    assign _2570 = _2566 | f_store_we;
    assign _4171 = ~ _2570;
    assign _4173 = _4171 & _4172;
    assign _5203 = _4173 & _5202;
    assign _5226 = _5203 & _5225;
    assign _5231 = _5226 & _5230;
    assign _5232 = _5231 & f_in_eval;
    assign _5233 = _5232 & _442;
    assign _5234 = _5233 & f_pf_on;
    assign _5237 = _5234 & _5236;
    assign _6189 = _5237 | _6188;
    assign _6197 = _4065 ? _2438 : _6189;
    assign _6198 = _4009 ? _2438 : _6197;
    assign _422 = _6198;
    always @(posedge _439) begin
        if (_437)
            f_pf_infl <= _2438;
        else
            f_pf_infl <= _422;
    end
    assign _6202 = f_pf_infl & _6201;
    assign _6203 = _6202 ? _250 : f_shadow0;
    assign _423 = _6203;
    always @(posedge _439) begin
        if (_437)
            f_shadow0 <= _1322;
        else
            f_shadow0 <= _423;
    end
    assign _2393 = f_shadow0[63:0];
    assign _3904 = _2393[26:24];
    assign _3903 = _1445[26:24];
    assign _3905 = _1305 ? _3904 : _3903;
    assign _3901 = _1824[93:91];
    assign _3900 = _1814[93:91];
    assign _3899 = _1804[93:91];
    assign _3898 = _1334[93:91];
    always @* begin
        case (f_winner)
        0:
            _3902 <= _3898;
        1:
            _3902 <= _3899;
        2:
            _3902 <= _3900;
        default:
            _3902 <= _3901;
        endcase
    end
    assign f_a_rst = f_entry_now ? _3905 : _3902;
    assign _6204 = f_a_rst[1:1];
    assign _6205 = f_act_en & _6204;
    assign _6215 = _6205 ? _6214 : _6212;
    assign _6217 = _2533 ? _2268 : _6215;
    assign _424 = _6217;
    always @(posedge _439) begin
        if (_437)
            _1378 <= _2268;
        else
            _1378 <= _424;
    end
    assign _1863 = _1804[25:24];
    always @* begin
        case (_1863)
        0:
            _1864 <= f_clk0;
        1:
            _1864 <= _1378;
        2:
            _1864 <= _1381;
        default:
            _1864 <= _1381;
        endcase
    end
    assign _1866 = _1864 == _2712;
    assign _1934 = _1866 ? _1933 : _1930;
    assign _1361 = { f_in_eval,
                     f_in_eval };
    assign _1362 = { _1361,
                     _1361 };
    assign _1363 = { _1362,
                     _1362 };
    assign _1824 = f_rec[511:400];
    assign f_chgmask3 = _1824[23:16];
    assign _1814 = f_rec[399:288];
    assign f_chgmask2 = _1814[23:16];
    assign f_chgmask0 = _1334[23:16];
    always @* begin
        case (f_winner)
        0:
            _6223 <= f_chgmask0;
        1:
            _6223 <= f_chgmask1;
        2:
            _6223 <= f_chgmask2;
        default:
            _6223 <= f_chgmask3;
        endcase
    end
    assign _6224 = _2285 ? _6223 : _480;
    assign _6225 = ~ _6224;
    assign f_watch = _1445[57:50];
    assign _6220 = ~ f_watch;
    assign _6221 = f_changed_all & _6220;
    assign _6226 = _6221 & _6225;
    assign _426 = host_keep_chg;
    assign _6218 = f_in_eval & _426;
    assign _6227 = _6218 ? _6226 : _480;
    always @(posedge _439) begin
        if (_437)
            _6230 <= _480;
        else
            _6230 <= _6227;
    end
    assign f_kept = _6230;
    assign _1364 = f_kept & _1363;
    always @(posedge _439) begin
        if (_437)
            _1358 <= _480;
        else
            _1358 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _1358;
    assign _6232 = _1277 == _2760;
    assign _6234 = _6232 ? _480 : f_changed;
    assign _6231 = _1277 == _2759;
    assign _6235 = _6231 ? f_changed_all : _6234;
    assign _6237 = _2533 ? _480 : _6235;
    assign _428 = _6237;
    always @(posedge _439) begin
        if (_437)
            f_changed <= _480;
        else
            f_changed <= _428;
    end
    assign _1360 = f_changed | f_chg_now;
    assign f_changed_all = _1360 | _1364;
    assign _1857 = f_changed_all & f_chgmask1;
    assign _1859 = _1857 == _480;
    assign _1860 = ~ _1859;
    assign f_chgmask1 = _1804[23:16];
    assign _1856 = f_chgmask1 == _480;
    assign _1861 = _1856 | _1860;
    assign _1850 = _1804[7:0];
    assign _1848 = _1804[15:8];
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
    assign _1849 = f_pins_s ^ _1848;
    assign _1851 = _1849 & _1850;
    assign _1853 = _1851 == _480;
    assign _1804 = f_rec[287:176];
    assign _1805 = _1804[111:105];
    assign _1806 = ~ _1805;
    assign _1846 = _1806 == _2139;
    assign _1847 = ~ _1846;
    assign _1854 = _1847 & _1853;
    assign _1862 = _1854 & _1861;
    assign _1935 = _1862 & _1934;
    assign _1945 = _1935 & _1944;
    assign _1984 = _1945 & _1983;
    assign _1985 = f_in_eval & _1984;
    assign _1989 = _1985 & _1988;
    assign f_fire1 = _1989 & _1843;
    assign _2291 = f_fire1 ? _2759 : _2289;
    assign f_winner = f_fire0 ? _3584 : _2291;
    always @* begin
        case (f_winner)
        0:
            _6247 <= _1336;
        1:
            _6247 <= _1806;
        2:
            _6247 <= _1816;
        default:
            _6247 <= _1826;
        endcase
    end
    assign _6248 = _6247 == _1303;
    assign _6249 = ~ _6248;
    assign _6250 = _6249 ? _6247 : _1303;
    assign _432 = host_recover_loc;
    assign _6241 = _2533 ? _432 : _6240;
    assign _433 = _6241;
    always @(posedge _439) begin
        if (_437)
            _6240 <= _2755;
        else
            _6240 <= _433;
    end
    assign f_policy = _1445[59:58];
    assign _6244 = f_policy == _2760;
    assign _6245 = _6244 ? _6240 : _1303;
    assign _6246 = f_viol_now ? _6245 : _1303;
    assign _6251 = _2285 ? _6250 : _6246;
    assign _6242 = _1277 == _2760;
    assign _6252 = _6242 ? _6251 : _1303;
    assign _6253 = _2533 ? _127 : _6252;
    assign _434 = _6253;
    always @(posedge _439) begin
        if (_437)
            _1303 <= _2755;
        else
            _1303 <= _434;
    end
    assign _4014 = _1336 == _1303;
    assign _4015 = ~ _4014;
    assign _4012 = _1336 == _2139;
    assign _4013 = ~ _4012;
    assign _4016 = _4013 & _4015;
    assign _4023 = _4016 | _4022;
    assign _4030 = _4023 | _4029;
    assign _4037 = _4030 | _4036;
    assign _4010 = f_in_eval & _442;
    assign _4038 = _4010 & _4037;
    assign _4065 = _4038 & _4064;
    assign _6255 = _4065 ? _2440 : f_pf_on;
    assign _4007 = ~ _1305;
    assign _4008 = f_in_fetch & _4007;
    assign _4006 = _2533 | _1317;
    assign _4009 = _4006 | _4008;
    assign _6257 = _4009 ? _2438 : _6255;
    assign _435 = _6257;
    always @(posedge _439) begin
        if (_437)
            f_pf_on <= _2438;
        else
            f_pf_on <= _435;
    end
    assign vdd = 1'b1;
    assign _437 = clear;
    assign _439 = clock;
    assign _6258 = ~ _1317;
    assign _6259 = _1305 & _6258;
    assign _440 = _6259;
    always @(posedge _439) begin
        if (_437)
            _1291 <= _2438;
        else
            _1291 <= _440;
    end
    assign _442 = host_fetch_ahead;
    assign _1292 = _442 | _1291;
    assign _1287 = f_beat_r == _717;
    assign _1288 = f_in_fetch & _1287;
    assign _1293 = _1288 & _1292;
    assign _1297 = _1293 & f_pf_on;
    assign _1305 = _1297 & _1304;
    assign _1317 = _1305 & _1316;
    assign _1284 = f_beat_r == _720;
    assign _1285 = f_in_fetch & _1284;
    assign f_entry_now = _1285 | _1317;
    assign f_act_en = f_entry_now | _2285;
    assign _6261 = f_act_en & _6260;
    assign _6271 = _6261 ? _6270 : _6268;
    assign _6273 = _2533 ? _2268 : _6271;
    assign _443 = _6273;
    always @(posedge _439) begin
        if (_437)
            f_clk0 <= _2268;
        else
            f_clk0 <= _443;
    end
    assign _2655 = _1445[33:32];
    always @* begin
        case (_2655)
        0:
            _2656 <= f_clk0;
        1:
            _2656 <= _1378;
        2:
            _2656 <= _1381;
        default:
            _2656 <= _1381;
        endcase
    end
    assign _2654 = _1445[49:34];
    assign _2657 = _2654 < _2656;
    assign _1445 = f_rec[63:0];
    assign _2652 = _1445[31:31];
    assign _2650 = ~ _2285;
    assign _2651 = f_in_eval & _2650;
    assign _2653 = _2651 & _2652;
    assign _2658 = _2653 & _2657;
    assign _2663 = _2658 & _2662;
    assign _2671 = _2663 | f_unexp_now;
    assign f_viol_now = _2671 | f_amb_now;
    assign _6279 = f_viol_now ? _6278 : f_beat_r;
    assign _6282 = _2285 ? _6281 : _6279;
    assign _6275 = _1277 == _2760;
    assign _6283 = _6275 ? _6282 : f_beat_r;
    assign _6274 = _1277 == _2759;
    assign _6288 = _6274 ? _6287 : _6283;
    assign _6290 = _2533 ? _717 : _6288;
    assign _444 = _6290;
    always @(posedge _439) begin
        if (_437)
            f_beat_r <= _717;
        else
            f_beat_r <= _444;
    end
    assign _1387 = f_beat_r == _717;
    assign f_in_fetch = _1277 == _2759;
    assign _1388 = f_in_fetch & _1387;
    assign _6295 = _1388 ? _1396 : _6294;
    assign _6291 = _1277 == _2759;
    assign _6296 = _6291 ? _6295 : _1323;
    assign _445 = _6296;
    always @(posedge _439) begin
        if (_437)
            _1323 <= _1322;
        else
            _1323 <= _445;
    end
    assign f_rec = { _1323,
                     _1326,
                     _1329,
                     _1332 };
    assign _1334 = f_rec[175:64];
    assign _1335 = _1334[111:105];
    assign _1336 = ~ _1335;
    assign _1338 = _1336 == _2139;
    assign _1339 = ~ _1338;
    assign _1349 = _1339 & _1348;
    assign _1371 = _1349 & _1370;
    assign _1688 = _1371 & _1687;
    assign _1739 = _1688 & _1738;
    assign _1786 = _1739 & _1785;
    assign f_in_eval = _1277 == _2760;
    assign _1787 = f_in_eval & _1786;
    assign _1796 = _1787 & _1795;
    assign f_fire0 = _1796 & _1843;
    assign _1991 = f_fire0 | f_fire1;
    assign _2138 = _1991 | f_fire2;
    assign _2285 = _2138 | f_fire3;
    assign _6315 = _2285 ? _6314 : _6312;
    assign _6300 = _1277 == _2675;
    assign _6302 = _6300 ? _3584 : _1277;
    assign _6298 = _1277 == _2760;
    assign _6316 = _6298 ? _6315 : _6302;
    assign _6297 = _1277 == _2759;
    assign _6319 = _6297 ? _6318 : _6316;
    assign _447 = host_stop;
    assign _6321 = _447 ? _3584 : _6319;
    assign _6323 = _2533 ? _2759 : _6321;
    assign _448 = _6323;
    always @(posedge _439) begin
        if (_437)
            _1277 <= _3584;
        else
            _1277 <= _448;
    end
    assign _2455 = _1277 == _3584;
    assign _450 = host_verify;
    assign _3751 = _450 & _2455;
    assign _3753 = _3751 & _3752;
    assign _6325 = _3753 ? _2440 : f_sweeping;
    assign _6335 = f_sweeping ? _6334 : _6325;
    assign _451 = _6335;
    always @(posedge _439) begin
        if (_437)
            f_sweeping <= _2438;
        else
            f_sweeping <= _451;
    end
    assign _6348 = f_sweeping ? _6347 : _6341;
    assign _452 = _6348;
    always @(posedge _439) begin
        if (_437)
            f_image_valid <= _2438;
        else
            f_image_valid <= _452;
    end
    assign _454 = host_start;
    assign _2532 = _454 & f_image_valid;
    assign _2533 = _2532 & _2478;
    assign _6383 = _2533 ? _480 : _6381;
    assign _455 = _6383;
    always @(posedge _439) begin
        if (_437)
            f_pout <= _480;
        else
            f_pout <= _455;
    end
    assign _3676 = f_pout[7:7];
    assign _457 = host_pin_src;
    assign _3672 = _457[23:21];
    always @* begin
        case (_3672)
        0:
            _3683 <= _3676;
        1:
            _3683 <= f_lane0_out;
        2:
            _3683 <= _3677;
        3:
            _3683 <= _3678;
        4:
            _3683 <= _3680;
        5:
            _3683 <= f_lane1_out;
        6:
            _3683 <= _3681;
        default:
            _3683 <= _3682;
        endcase
    end
    assign _3747 = { _3683,
                     _3692,
                     _3701,
                     _3710,
                     _3719,
                     _3728,
                     _3737,
                     _3746 };
    assign _6385 = _3747 & _6384;
    assign pins_out = _6385;
    assign pins_oe = _3750;
    assign st_running = _3597;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1303;
    assign st_accepting = _3596;
    assign st_taken = _3594;
    assign st_taken_edge = _3591;
    assign st_viol = _3588;
    assign st_viol_kind = _3585;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1126;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3580;
    assign st_rx_empty = _3366;
    assign st_vlog_data = _3364;
    assign st_vlog_empty = _2699;
    assign st_cov_rdata = _2811;
    assign st_irq = _2703;
    assign st_halted_viol = _2634;
    assign st_rx_overflow = _2627;
    assign st_vlog_overflow = _2543;
    assign st_cov_overrun = _2536;
    assign st_host_err = _2519;
    assign st_host_err_cause = _2524;
    assign st_lane_active = _2452;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2439;
    assign st_drops = _2386;
    assign st_lane_status = _1040;
    assign st_pkt_busy = _260;
    assign st_pkt_rdata = _481;
    assign st_pkt_cnt = _475;
    assign st_cnt = _468;
    assign st_crc = _465;
    assign st_spec_locs = _462;

endmodule
