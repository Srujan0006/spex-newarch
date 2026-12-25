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
    host_trace_wrap,
    host_trace_mask,
    host_vlog_pop,
    host_open_drain,
    host_lane1_cpha,
    host_lane1_cpol,
    host_lane0_cpha,
    host_lane0_cpol,
    host_cover_en,
    host_trace_en,
    host_crc_expect,
    host_crc_expect_we,
    host_role,
    host_match_b,
    host_crc_cfg,
    host_match_mask,
    host_match_addr,
    host_match8,
    host_par_run,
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
    host_lane0_stuff_len,
    host_tx_push,
    host_lane1_stuff_len,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_poly,
    host_lane1_ck_en,
    host_lane1_lsb_first,
    host_rx_inv,
    host_rx_group,
    host_rx_map,
    host_rx_commit,
    host_tx_data,
    host_tx_mark,
    host_lane0_lsb_first,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_poly,
    host_lane0_samp_dly,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    host_lane0_readback,
    host_lane0_ck_en,
    host_lane1_samp_dly,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_pkt1_start,
    host_pkt1_len,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_pos,
    host_lane1_len_en,
    host_lane1_crc_width,
    host_lane1_align,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane1_div_frac,
    host_lane1_div_int,
    host_lane1_crc_resid,
    host_pkt1_en,
    host_lane1_stuff,
    host_lane1_data_pin,
    host_lane1_samp_lane,
    host_lane1_code,
    host_lane1_clk_pin_en,
    host_lane1_readback,
    host_lane1_dir,
    host_rx_to_tx,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_pos,
    host_lane0_len_en,
    host_lane0_crc_width,
    host_lane0_align,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_lane0_div_frac,
    pins_hn,
    host_lane0_div_int,
    host_lane0_crc_resid,
    host_lane0_stuff,
    host_lane0_code,
    host_lane0_data_pin,
    host_lane0_samp_lane,
    host_lane0_clk_pin_en,
    host_lane0_dir,
    host_pkt0_en,
    host_spec_locs_we,
    host_rec_we,
    host_pre_entry,
    host_keep_chg,
    clear,
    clock,
    pins_in,
    host_stop,
    host_verify,
    host_start,
    host_pin_src,
    host_pin_src_hi,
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
    st_tx_underrun,
    st_digest,
    st_trip,
    st_drops,
    st_lane_status,
    st_pkt_busy,
    st_pkt_rdata,
    st_pkt_cnt,
    st_cnt,
    st_crc,
    st_spec_locs,
    st_trace_ptr,
    st_trace_full,
    st_trace_wrapped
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
    input host_trace_wrap;
    input [7:0] host_trace_mask;
    input host_vlog_pop;
    input [7:0] host_open_drain;
    input host_lane1_cpha;
    input host_lane1_cpol;
    input host_lane0_cpha;
    input host_lane0_cpol;
    input host_cover_en;
    input host_trace_en;
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [1:0] host_role;
    input [7:0] host_match_b;
    input [2:0] host_crc_cfg;
    input [7:0] host_match_mask;
    input [7:0] host_match_addr;
    input host_match8;
    input host_par_run;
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
    input [2:0] host_lane0_stuff_len;
    input host_tx_push;
    input [2:0] host_lane1_stuff_len;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [31:0] host_lane1_poly;
    input host_lane1_ck_en;
    input host_lane1_lsb_first;
    input host_rx_inv;
    input [4:0] host_rx_group;
    input [39:0] host_rx_map;
    input host_rx_commit;
    input [7:0] host_tx_data;
    input host_tx_mark;
    input host_lane0_lsb_first;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [31:0] host_lane0_poly;
    input [2:0] host_lane0_samp_dly;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input host_lane0_readback;
    input host_lane0_ck_en;
    input [2:0] host_lane1_samp_dly;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input [5:0] host_lane1_len_pos;
    input host_lane1_len_en;
    input [5:0] host_lane1_crc_width;
    input host_lane1_align;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [7:0] host_lane1_div_frac;
    input [15:0] host_lane1_div_int;
    input host_lane1_crc_resid;
    input host_pkt1_en;
    input [1:0] host_lane1_stuff;
    input [2:0] host_lane1_data_pin;
    input host_lane1_samp_lane;
    input [1:0] host_lane1_code;
    input host_lane1_clk_pin_en;
    input host_lane1_readback;
    input host_lane1_dir;
    input host_rx_to_tx;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input [5:0] host_lane0_len_pos;
    input host_lane0_len_en;
    input [5:0] host_lane0_crc_width;
    input host_lane0_align;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_lane0_div_frac;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input host_lane0_crc_resid;
    input [1:0] host_lane0_stuff;
    input [1:0] host_lane0_code;
    input [2:0] host_lane0_data_pin;
    input host_lane0_samp_lane;
    input host_lane0_clk_pin_en;
    input host_lane0_dir;
    input host_pkt0_en;
    input host_spec_locs_we;
    input host_rec_we;
    input host_pre_entry;
    input host_keep_chg;
    input clear;
    input clock;
    input [7:0] pins_in;
    input host_stop;
    input host_verify;
    input host_start;
    input [23:0] host_pin_src;
    input [7:0] host_pin_src_hi;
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
    output st_tx_underrun;
    output [31:0] st_digest;
    output [3:0] st_trip;
    output [39:0] st_drops;
    output [15:0] st_lane_status;
    output st_pkt_busy;
    output [7:0] st_pkt_rdata;
    output [23:0] st_pkt_cnt;
    output [7:0] st_cnt;
    output [15:0] st_crc;
    output [6:0] st_spec_locs;
    output [7:0] st_trace_ptr;
    output st_trace_full;
    output st_trace_wrapped;

    wire _588;
    wire _590;
    wire _591;
    wire _592;
    wire _594;
    wire _1;
    reg _589;
    wire [23:0] _610;
    wire [7:0] _615;
    wire [7:0] _637;
    wire [7:0] _9;
    reg [7:0] _616;
    wire [2:0] _869;
    wire [2:0] _910;
    wire [2:0] _911;
    wire [2:0] _872;
    wire [2:0] _871;
    wire [2:0] _873;
    wire [2:0] _874;
    wire [2:0] _912;
    wire [2:0] _914;
    wire [2:0] _916;
    wire [2:0] _12;
    reg [2:0] _870;
    wire [7:0] _1209;
    wire [2:0] _1184;
    wire [2:0] _1146;
    wire [2:0] _1147;
    wire [2:0] _1185;
    wire [2:0] _1187;
    wire [2:0] _1189;
    wire [2:0] _13;
    reg [2:0] _1143;
    wire [7:0] _1199;
    wire [15:0] _1210;
    wire [7:0] _1331;
    wire [7:0] _1332;
    wire [7:0] _1327;
    wire _1328;
    wire _1329;
    wire _1320;
    wire _1317;
    wire _1318;
    wire _1314;
    wire _1311;
    wire _1312;
    wire _1313;
    wire _1315;
    wire _1319;
    wire _1321;
    wire _1310;
    wire _1322;
    wire _1323;
    wire _1330;
    wire [7:0] _1333;
    wire [7:0] _1335;
    wire [7:0] _15;
    reg [7:0] _1326;
    wire [7:0] _1462;
    wire _1458;
    wire _1459;
    wire _1450;
    wire _1447;
    wire _1448;
    wire _1444;
    wire _1441;
    wire _1442;
    wire _1443;
    wire _1445;
    wire _1449;
    wire _1451;
    wire _1309;
    wire _1439;
    wire _1440;
    wire _1452;
    wire _1453;
    wire _1460;
    wire [7:0] _1463;
    wire [7:0] _1465;
    wire [7:0] _16;
    reg [7:0] _1456;
    wire [7:0] _2592;
    wire _2588;
    wire _2589;
    wire _2582;
    wire _2583;
    wire _2590;
    wire [7:0] _2593;
    wire [7:0] _2595;
    wire [7:0] _17;
    reg [7:0] _2586;
    wire [7:0] _2607;
    wire _2603;
    wire _2604;
    wire _2605;
    wire [7:0] _2608;
    wire [7:0] _2610;
    wire [7:0] _18;
    reg [7:0] _2601;
    wire [7:0] _2640;
    wire _2636;
    wire _2637;
    wire _2631;
    wire _2638;
    wire [7:0] _2641;
    wire _20;
    wire [7:0] _2643;
    wire [7:0] _21;
    reg [7:0] _2634;
    wire [39:0] _2644;
    wire [3:0] _2754;
    wire _2794;
    wire _2795;
    wire [1:0] _2791;
    wire _2792;
    wire _2796;
    reg [7:0] _2786;
    wire [7:0] _2777;
    wire [7:0] _2778;
    wire [7:0] _2779;
    reg [7:0] _2782;
    wire [7:0] _2769;
    wire [7:0] _23;
    wire [7:0] _2770;
    reg [7:0] _2773;
    wire [7:0] _2783;
    wire [7:0] _2787;
    wire _2789;
    wire _2790;
    wire _2766;
    wire _2767;
    wire [1:0] _2763;
    wire _2764;
    wire _2768;
    wire _2760;
    wire [5:0] _2758;
    wire _2759;
    wire _2761;
    wire _2757;
    wire _2762;
    wire [3:0] f_trip_now;
    wire [3:0] _2798;
    wire [3:0] _2800;
    wire [3:0] _24;
    reg [3:0] trip_r;
    wire [31:0] _2836;
    wire [31:0] _3012;
    wire _3010;
    wire [31:0] _3013;
    wire _3002;
    wire [31:0] _3005;
    wire _2994;
    wire [31:0] _2997;
    wire _2986;
    wire [31:0] _2989;
    wire _2978;
    wire [31:0] _2981;
    wire _2970;
    wire [31:0] _2973;
    wire _2962;
    wire [31:0] _2965;
    wire _2954;
    wire [31:0] _2957;
    wire _2946;
    wire [31:0] _2949;
    wire _2938;
    wire [31:0] _2941;
    wire _2930;
    wire [31:0] _2933;
    wire _2922;
    wire [31:0] _2925;
    wire _2914;
    wire [31:0] _2917;
    wire _2906;
    wire [31:0] _2909;
    wire _2898;
    wire [31:0] _2901;
    wire _2890;
    wire [31:0] _2893;
    wire _2882;
    wire [31:0] _2885;
    wire _2874;
    wire [31:0] _2877;
    wire _2866;
    wire [31:0] _2869;
    wire _2858;
    wire [31:0] _2861;
    wire [11:0] _2852;
    wire [7:0] _2850;
    wire [5:0] _2849;
    wire [1:0] _2847;
    wire [1:0] _2848;
    wire [19:0] _2851;
    wire [31:0] _2853;
    wire [31:0] _2854;
    wire [30:0] _2855;
    wire [31:0] _2857;
    wire [31:0] _2862;
    wire [30:0] _2863;
    wire [31:0] _2865;
    wire [31:0] _2870;
    wire [30:0] _2871;
    wire [31:0] _2873;
    wire [31:0] _2878;
    wire [30:0] _2879;
    wire [31:0] _2881;
    wire [31:0] _2886;
    wire [30:0] _2887;
    wire [31:0] _2889;
    wire [31:0] _2894;
    wire [30:0] _2895;
    wire [31:0] _2897;
    wire [31:0] _2902;
    wire [30:0] _2903;
    wire [31:0] _2905;
    wire [31:0] _2910;
    wire [30:0] _2911;
    wire [31:0] _2913;
    wire [31:0] _2918;
    wire [30:0] _2919;
    wire [31:0] _2921;
    wire [31:0] _2926;
    wire [30:0] _2927;
    wire [31:0] _2929;
    wire [31:0] _2934;
    wire [30:0] _2935;
    wire [31:0] _2937;
    wire [31:0] _2942;
    wire [30:0] _2943;
    wire [31:0] _2945;
    wire [31:0] _2950;
    wire [30:0] _2951;
    wire [31:0] _2953;
    wire [31:0] _2958;
    wire [30:0] _2959;
    wire [31:0] _2961;
    wire [31:0] _2966;
    wire [30:0] _2967;
    wire [31:0] _2969;
    wire [31:0] _2974;
    wire [30:0] _2975;
    wire [31:0] _2977;
    wire [31:0] _2982;
    wire [30:0] _2983;
    wire [31:0] _2985;
    wire [31:0] _2990;
    wire [30:0] _2991;
    wire [31:0] _2993;
    wire [31:0] _2998;
    wire [30:0] _2999;
    wire [31:0] _3001;
    wire [31:0] _3006;
    wire [30:0] _3007;
    wire [31:0] _3009;
    wire [31:0] _3014;
    wire _2834;
    wire [31:0] _3015;
    reg _2803;
    wire _2804;
    wire [31:0] _3017;
    wire [31:0] _26;
    reg [31:0] _2837;
    wire _3048;
    wire _3053;
    wire _3037;
    wire _3042;
    wire _3054;
    wire _3030;
    wire _3031;
    wire _3055;
    wire _3060;
    wire _3062;
    wire _28;
    reg _3058;
    wire _3063;
    wire _3079;
    wire _3084;
    wire _3086;
    wire _30;
    reg _3082;
    wire [1:0] _3092;
    wire [2:0] _3167;
    wire [2:0] _3169;
    wire [2:0] _35;
    reg [2:0] _3166;
    wire _3162;
    wire [2:0] _3152;
    wire [2:0] _3148;
    wire [2:0] _3149;
    wire [2:0] _3153;
    wire [2:0] _3144;
    wire [2:0] _3143;
    wire [2:0] _3145;
    wire [2:0] _3142;
    wire [2:0] _3146;
    wire [2:0] _3154;
    wire _3130;
    wire _3126;
    wire _3127;
    wire _3128;
    wire _3129;
    wire _3131;
    wire _3139;
    wire _3119;
    wire _3120;
    wire _3118;
    wire _3121;
    wire _3122;
    wire _3123;
    wire _3115;
    wire _3116;
    wire [1:0] _38;
    wire _3113;
    wire _3114;
    wire _3117;
    wire _3124;
    wire _3106;
    wire _3110;
    wire _3103;
    wire _3099;
    wire _3104;
    wire _3097;
    wire _40;
    wire _3096;
    wire _3098;
    wire _3105;
    wire _3111;
    wire _3094;
    wire _3093;
    wire _3095;
    wire _3112;
    wire _3125;
    wire _3140;
    wire [2:0] _3155;
    wire _3157;
    wire _3158;
    wire _3163;
    wire _3171;
    wire _42;
    wire _3173;
    wire _43;
    reg _3161;
    wire _2629;
    wire _2628;
    wire _2630;
    wire _2625;
    wire _2626;
    wire _2617;
    wire _2627;
    wire _3174;
    wire _3179;
    wire _3181;
    wire _45;
    reg _3177;
    wire _2598;
    wire _3186;
    wire _3188;
    wire _47;
    reg _3184;
    wire _3227;
    wire f_pkt_drop1;
    wire _49;
    wire _3251;
    wire f_pkt_drop0;
    wire _50;
    wire _3258;
    wire _3256;
    wire _2580;
    wire _2573;
    wire _2581;
    wire _1437;
    wire _1433;
    wire _1438;
    wire _3253;
    wire _51;
    wire _3254;
    wire _3255;
    wire _3257;
    wire _3259;
    wire _3264;
    wire _3266;
    wire _52;
    reg _3262;
    wire _3270;
    wire _3271;
    wire _3276;
    wire _56;
    wire _3278;
    wire _3280;
    wire _57;
    reg _3274;
    wire _3286;
    wire _3288;
    wire _3284;
    wire _3290;
    wire _3291;
    wire _3292;
    wire _3282;
    wire _3293;
    wire _3295;
    wire _58;
    reg _3269;
    wire _3310;
    wire [4:0] _60;
    wire [5:0] _3303;
    wire _3304;
    wire _3305;
    wire _62;
    wire _3306;
    wire [4:0] _3298;
    wire [4:0] _3296;
    wire [4:0] _64;
    wire _3297;
    wire [4:0] _3299;
    wire [5:0] _3300;
    wire _3301;
    wire _3302;
    wire _3307;
    wire _3311;
    wire _3312;
    wire _3313;
    wire _3454;
    wire _3452;
    wire _3451;
    wire _3453;
    wire _3455;
    wire _3443;
    wire _3441;
    wire _3439;
    wire _3437;
    wire _67;
    wire _3436;
    wire _3438;
    wire _3440;
    wire _3442;
    wire f_host_cov_we;
    wire _3445;
    wire _3446;
    wire [23:0] _3315;
    wire [23:0] _3318;
    wire [23:0] _3319;
    wire [23:0] _68;
    reg [23:0] _3316;
    wire [31:0] _3434;
    wire [11:0] _3428;
    wire _3425;
    wire _3426;
    wire [11:0] _3427;
    wire _3429;
    wire [11:0] _3430;
    wire [11:0] _3431;
    wire [11:0] _3352;
    wire [11:0] _3349;
    wire [12:0] _3346;
    wire [9:0] _3343;
    wire [12:0] _3344;
    wire [12:0] _3345;
    reg [2:0] _3320;
    wire [2:0] _69;
    reg [2:0] _3340;
    wire [12:0] _3341;
    wire [12:0] _3326;
    wire [12:0] _3325;
    wire [15:0] _3321;
    wire _3324;
    wire [12:0] _3327;
    wire [12:0] _70;
    reg [12:0] _3336;
    wire _3342;
    wire [12:0] _3347;
    wire [12:0] _3333;
    wire _3348;
    wire [11:0] _3351;
    wire [15:0] _3328;
    wire _3329;
    wire _71;
    reg _3332;
    wire [11:0] _3353;
    wire [11:0] _72;
    reg [11:0] _3418;
    wire [11:0] _3356;
    reg [1:0] _3322;
    reg [15:0] _3323;
    wire [15:0] _3354;
    wire _3355;
    wire [11:0] _3358;
    wire [11:0] _73;
    reg [11:0] _3415;
    wire _3419;
    wire _3420;
    wire [11:0] _3421;
    wire [11:0] _3412;
    wire _3422;
    wire [11:0] _3423;
    wire _3411;
    wire [11:0] _3424;
    wire [7:0] _3407;
    wire [1:0] _3402;
    wire _3360;
    wire _3359;
    wire _3361;
    wire _74;
    reg _3400;
    wire [1:0] _3403;
    wire [6:0] _3397;
    wire [8:0] _3404;
    wire [7:0] _3395;
    wire [8:0] _3396;
    wire [8:0] _3405;
    wire _3406;
    wire [7:0] _3409;
    wire [31:0] _3432;
    wire [31:0] _76;
    wire [31:0] _3433;
    wire [31:0] _3435;
    reg [31:0] _3447[0:255];
    wire [7:0] _77;
    reg [7:0] _3393;
    wire [7:0] _78;
    reg [7:0] _3389;
    wire [7:0] _2621;
    wire [7:0] _79;
    reg [7:0] _2624;
    wire [7:0] _81;
    wire [7:0] _3386;
    wire _3362;
    wire _2612;
    wire _2611;
    wire _2613;
    wire _3363;
    wire _82;
    reg _2616;
    wire _83;
    reg _3102;
    wire [7:0] _3390;
    wire _85;
    wire [7:0] _3365;
    wire [7:0] _3366;
    wire [7:0] _3368;
    wire [7:0] _86;
    reg [7:0] _597;
    wire _3370;
    wire _3372;
    wire _3373;
    wire _3375;
    wire _87;
    reg tr_full;
    wire _584;
    wire _585;
    wire [23:0] _577;
    wire [23:0] _3378;
    wire [23:0] _3377;
    wire [23:0] _3379;
    wire [23:0] _3380;
    wire [23:0] _88;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _578;
    wire [7:0] _90;
    wire [7:0] _568;
    wire _570;
    wire _571;
    wire _556;
    wire _557;
    wire _572;
    wire _3382;
    wire _3384;
    wire _91;
    reg f_tr_first;
    wire _573;
    wire _579;
    wire _551;
    wire _3385;
    wire _92;
    reg f_tr_on;
    wire _552;
    wire _580;
    wire _586;
    wire _93;
    reg f_tw_v;
    wire [7:0] _3394;
    wire [31:0] _3448;
    reg [31:0] _3456;
    wire [31:0] _94;
    wire _3457;
    wire _3458;
    wire [31:0] _3460;
    wire _4005;
    wire _4006;
    wire [47:0] _4003;
    reg [47:0] _4007;
    wire _3999;
    wire _4000;
    reg [47:0] _4001;
    wire _3993;
    wire _3994;
    reg [47:0] _3995;
    wire _3987;
    wire _3988;
    reg [47:0] _3989;
    wire _3981;
    wire _3982;
    reg [47:0] _3983;
    wire _3975;
    wire _3976;
    reg [47:0] _3977;
    wire _3969;
    wire _3970;
    reg [47:0] _3971;
    wire [2:0] _3467;
    wire [2:0] _3468;
    wire [2:0] _97;
    reg [2:0] _3465;
    wire _3963;
    wire _3964;
    wire [2:0] _3936;
    wire [28:0] _3476;
    wire [28:0] _3478;
    wire [28:0] _3479;
    wire [2:0] _3472;
    wire _3474;
    wire [28:0] _3480;
    wire [28:0] _98;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3933;
    wire [2:0] _3498;
    wire _3494;
    wire _3495;
    wire _3492;
    wire _3496;
    wire [2:0] _3499;
    wire _3489;
    wire _3490;
    wire _3487;
    wire _3486;
    wire _3488;
    wire _3491;
    wire [2:0] _3501;
    wire _3482;
    wire [2:0] _3502;
    wire [2:0] _99;
    reg [2:0] _3485;
    wire _3924;
    wire [2:0] _3926;
    wire [2:0] _3519;
    wire _3515;
    wire _3516;
    wire _3513;
    wire _3517;
    wire [2:0] _3520;
    wire _3510;
    wire _3511;
    wire _3508;
    wire _3507;
    wire _3509;
    wire _3512;
    wire [2:0] _3522;
    wire _3503;
    wire [2:0] _3523;
    wire [2:0] _100;
    reg [2:0] _3506;
    wire _3921;
    wire [2:0] _3923;
    wire [2:0] _3927;
    wire [2:0] _3540;
    wire _3536;
    wire _3537;
    wire _3534;
    wire _3538;
    wire [2:0] _3541;
    wire _3531;
    wire _3532;
    wire _3529;
    wire _3528;
    wire _3530;
    wire _3533;
    wire [2:0] _3543;
    wire _3524;
    wire [2:0] _3544;
    wire [2:0] _101;
    reg [2:0] _3527;
    wire _3917;
    wire [2:0] _3919;
    wire [2:0] _3561;
    wire _3557;
    wire _3558;
    wire _3555;
    wire _3559;
    wire [2:0] _3562;
    wire _3552;
    wire _3553;
    wire _3550;
    wire _3549;
    wire _3551;
    wire _3554;
    wire [2:0] _3564;
    wire _3545;
    wire [2:0] _3565;
    wire [2:0] _102;
    reg [2:0] _3548;
    wire _3914;
    wire [2:0] _3916;
    wire [2:0] _3920;
    wire [2:0] _3928;
    wire [2:0] _3582;
    wire _3578;
    wire _3579;
    wire _3576;
    wire _3580;
    wire [2:0] _3583;
    wire _3573;
    wire _3574;
    wire _3571;
    wire _3570;
    wire _3572;
    wire _3575;
    wire [2:0] _3585;
    wire _3566;
    wire [2:0] _3586;
    wire [2:0] _103;
    reg [2:0] _3569;
    wire _3909;
    wire [2:0] _3911;
    wire [2:0] _3603;
    wire _3599;
    wire _3600;
    wire _3597;
    wire _3601;
    wire [2:0] _3604;
    wire _3594;
    wire _3595;
    wire _3592;
    wire _3591;
    wire _3593;
    wire _3596;
    wire [2:0] _3606;
    wire _3587;
    wire [2:0] _3607;
    wire [2:0] _104;
    reg [2:0] _3590;
    wire _3906;
    wire [2:0] _3908;
    wire [2:0] _3912;
    wire [2:0] _3624;
    wire _3620;
    wire _3621;
    wire _3618;
    wire _3622;
    wire [2:0] _3625;
    wire _3615;
    wire _3616;
    wire _3613;
    wire _3612;
    wire _3614;
    wire _3617;
    wire [2:0] _3627;
    wire _3608;
    wire [2:0] _3628;
    wire [2:0] _105;
    reg [2:0] _3611;
    wire _3902;
    wire [2:0] _3904;
    wire [2:0] _3645;
    wire _3641;
    wire _3642;
    wire _3639;
    wire _3643;
    wire [2:0] _3646;
    wire _3636;
    wire _3637;
    wire _3634;
    wire _3633;
    wire _3635;
    wire _3638;
    wire [2:0] _3648;
    wire _3629;
    wire [2:0] _3649;
    wire [2:0] _106;
    reg [2:0] _3632;
    wire _3899;
    wire [2:0] _3901;
    wire [2:0] _3905;
    wire [2:0] _3913;
    wire [2:0] _3929;
    wire _3894;
    wire _3893;
    wire _3895;
    wire _3891;
    wire _3890;
    wire _3892;
    wire _3896;
    wire _3887;
    wire _3886;
    wire _3888;
    wire _3884;
    wire _3883;
    wire _3885;
    wire _3889;
    wire _3897;
    wire [2:0] _3930;
    wire [2:0] _3667;
    wire _3663;
    wire _3664;
    wire _3661;
    wire _3665;
    wire [2:0] _3668;
    wire _3658;
    wire _3659;
    wire _3657;
    wire _3660;
    wire [2:0] _3670;
    wire _3651;
    wire [2:0] _3656;
    wire _3650;
    wire [2:0] _3671;
    wire [2:0] _107;
    reg [2:0] _3654;
    wire _3872;
    wire _3871;
    wire _3873;
    wire [2:0] _3875;
    wire [2:0] _3689;
    wire _3685;
    wire _3686;
    wire _3683;
    wire _3687;
    wire [2:0] _3690;
    wire _3680;
    wire _3681;
    wire _3679;
    wire _3682;
    wire [2:0] _3692;
    wire _3673;
    wire [2:0] _3678;
    wire _3672;
    wire [2:0] _3693;
    wire [2:0] _108;
    reg [2:0] _3676;
    wire _3867;
    wire _3866;
    wire _3868;
    wire [2:0] _3870;
    wire _3876;
    wire [2:0] _3877;
    wire [2:0] _3711;
    wire _3707;
    wire _3708;
    wire _3705;
    wire _3709;
    wire [2:0] _3712;
    wire _3702;
    wire _3703;
    wire _3701;
    wire _3704;
    wire [2:0] _3714;
    wire _3695;
    wire [2:0] _3700;
    wire _3694;
    wire [2:0] _3715;
    wire [2:0] _109;
    reg [2:0] _3698;
    wire _3860;
    wire _3859;
    wire _3861;
    wire [2:0] _3863;
    wire [2:0] _3733;
    wire _3729;
    wire _3730;
    wire _3727;
    wire _3731;
    wire [2:0] _3734;
    wire _3724;
    wire _3725;
    wire _3723;
    wire _3726;
    wire [2:0] _3736;
    wire _3717;
    wire [2:0] _3722;
    wire _3716;
    wire [2:0] _3737;
    wire [2:0] _110;
    reg [2:0] _3720;
    wire _3855;
    wire _3854;
    wire _3856;
    wire [2:0] _3858;
    wire _3864;
    wire [2:0] _3865;
    wire _3878;
    wire [2:0] _3879;
    wire [2:0] _3755;
    wire _3751;
    wire _3752;
    wire _3749;
    wire _3753;
    wire [2:0] _3756;
    wire _3746;
    wire _3747;
    wire _3745;
    wire _3748;
    wire [2:0] _3758;
    wire _3739;
    wire [2:0] _3744;
    wire _3738;
    wire [2:0] _3759;
    wire [2:0] _111;
    reg [2:0] _3742;
    wire _3846;
    wire _3845;
    wire _3847;
    wire [2:0] _3849;
    wire [2:0] _3777;
    wire _3773;
    wire _3774;
    wire _3771;
    wire _3775;
    wire [2:0] _3778;
    wire _3768;
    wire _3769;
    wire _3767;
    wire _3770;
    wire [2:0] _3780;
    wire _3761;
    wire [2:0] _3766;
    wire _3760;
    wire [2:0] _3781;
    wire [2:0] _112;
    reg [2:0] _3764;
    wire _3841;
    wire _3840;
    wire _3842;
    wire [2:0] _3844;
    wire _3850;
    wire [2:0] _3851;
    wire [2:0] _3799;
    wire _3795;
    wire _3796;
    wire _3793;
    wire _3797;
    wire [2:0] _3800;
    wire _3790;
    wire _3791;
    wire _3789;
    wire _3792;
    wire [2:0] _3802;
    wire _3783;
    wire [2:0] _3788;
    wire _3782;
    wire [2:0] _3803;
    wire [2:0] _113;
    reg [2:0] _3786;
    wire _3834;
    wire _3833;
    wire _3835;
    wire [2:0] _3837;
    wire [2:0] _3821;
    wire _3817;
    wire _3818;
    wire _3815;
    wire _3819;
    wire [2:0] _3822;
    wire _3812;
    wire _3813;
    wire _3811;
    wire _3814;
    wire [2:0] _3824;
    wire _3805;
    wire [2:0] _3810;
    wire _3804;
    wire [2:0] _3825;
    wire [2:0] _114;
    reg [2:0] _3808;
    wire _3829;
    wire _3828;
    wire _3830;
    wire [2:0] _3832;
    wire _3838;
    wire [2:0] _3839;
    wire _3852;
    wire [2:0] _3853;
    wire _3880;
    wire [2:0] _3881;
    wire [2:0] _3882;
    wire [2:0] _3931;
    wire [2:0] _3826;
    wire _3932;
    wire [28:0] _3935;
    wire [31:0] _3937;
    wire [47:0] _3938;
    reg [47:0] _3941;
    wire [47:0] _115;
    reg [47:0] _3965;
    wire [2:0] _3958;
    wire [3:0] _3947;
    wire [3:0] _3948;
    wire [3:0] _3946;
    wire [3:0] _3949;
    wire [3:0] _2596;
    wire _2597;
    wire _3461;
    wire _3462;
    wire _3944;
    wire [3:0] _3950;
    reg [3:0] _3953;
    wire [3:0] _116;
    wire _3309;
    wire _3942;
    wire _118;
    wire _3943;
    wire [2:0] _3959;
    wire [2:0] _119;
    reg [2:0] _3956;
    reg [47:0] _4008;
    wire [4:0] _4220;
    wire _4221;
    wire _4222;
    reg [7:0] _4223;
    wire [4:0] _4214;
    wire _4215;
    wire _4216;
    reg [7:0] _4217;
    wire [4:0] _4208;
    wire _4209;
    wire _4210;
    reg [7:0] _4211;
    wire [4:0] _4202;
    wire _4203;
    wire _4204;
    reg [7:0] _4205;
    wire [4:0] _4196;
    wire _4197;
    wire _4198;
    reg [7:0] _4199;
    wire [4:0] _4190;
    wire _4191;
    wire _4192;
    reg [7:0] _4193;
    wire [4:0] _4184;
    wire _4185;
    wire _4186;
    reg [7:0] _4187;
    wire [4:0] _4178;
    wire _4179;
    wire _4180;
    reg [7:0] _4181;
    wire [4:0] _4172;
    wire _4173;
    wire _4174;
    reg [7:0] _4175;
    wire [4:0] _4166;
    wire _4167;
    wire _4168;
    reg [7:0] _4169;
    wire [4:0] _4160;
    wire _4161;
    wire _4162;
    reg [7:0] _4163;
    wire [4:0] _4154;
    wire _4155;
    wire _4156;
    reg [7:0] _4157;
    wire [4:0] _4148;
    wire _4149;
    wire _4150;
    reg [7:0] _4151;
    wire [4:0] _4142;
    wire _4143;
    wire _4144;
    reg [7:0] _4145;
    wire [4:0] _4136;
    wire _4137;
    wire _4138;
    reg [7:0] _4139;
    wire [4:0] _4130;
    wire _4131;
    wire _4132;
    reg [7:0] _4133;
    wire [4:0] _4124;
    wire _4125;
    wire _4126;
    reg [7:0] _4127;
    wire [4:0] _4118;
    wire _4119;
    wire _4120;
    reg [7:0] _4121;
    wire [4:0] _4112;
    wire _4113;
    wire _4114;
    reg [7:0] _4115;
    wire [4:0] _4106;
    wire _4107;
    wire _4108;
    reg [7:0] _4109;
    wire [4:0] _4100;
    wire _4101;
    wire _4102;
    reg [7:0] _4103;
    wire [4:0] _4094;
    wire _4095;
    wire _4096;
    reg [7:0] _4097;
    wire [4:0] _4088;
    wire _4089;
    wire _4090;
    reg [7:0] _4091;
    wire [4:0] _4082;
    wire _4083;
    wire _4084;
    reg [7:0] _4085;
    wire [4:0] _4076;
    wire _4077;
    wire _4078;
    reg [7:0] _4079;
    wire [4:0] _4070;
    wire _4071;
    wire _4072;
    reg [7:0] _4073;
    wire [4:0] _4064;
    wire _4065;
    wire _4066;
    reg [7:0] _4067;
    wire [4:0] _4058;
    wire _4059;
    wire _4060;
    reg [7:0] _4061;
    wire [4:0] _4052;
    wire _4053;
    wire _4054;
    reg [7:0] _4055;
    wire [4:0] _4046;
    wire _4047;
    wire _4048;
    reg [7:0] _4049;
    wire _4041;
    wire _4042;
    reg [7:0] _4043;
    wire [4:0] _4021;
    wire [4:0] _4022;
    wire [4:0] _4016;
    wire [4:0] _4017;
    wire [4:0] _4023;
    reg [4:0] _4026;
    wire [4:0] _122;
    wire _4035;
    wire _4036;
    reg [7:0] _4037;
    wire [4:0] _4030;
    wire [4:0] _4031;
    wire [4:0] _123;
    reg [4:0] _4020;
    reg [7:0] _4224;
    wire [31:0] _4225;
    wire [31:0] _4226;
    wire [31:0] _127;
    reg [31:0] ts_reg;
    wire [1:0] _2842;
    wire [1:0] _2838;
    wire [1:0] _2840;
    reg [1:0] _2843;
    reg _2833;
    reg [1:0] _2846;
    reg _2807;
    wire _4227;
    wire _4228;
    wire _4229;
    wire [7:0] _4297;
    wire [7:0] _4298;
    wire [7:0] _4248;
    wire [7:0] _4246;
    wire [7:0] _4245;
    wire [7:0] _4244;
    wire [7:0] _4243;
    reg [7:0] _4247;
    wire [7:0] _4249;
    wire [7:0] _4250;
    wire [7:0] _4241;
    wire [7:0] _4242;
    wire [7:0] _4251;
    wire [7:0] _4291;
    wire [7:0] _4292;
    wire [7:0] _4294;
    wire [7:0] _4296;
    wire [7:0] _137;
    reg [7:0] f_poe;
    wire [7:0] _4299;
    wire [7:0] _140;
    wire [7:0] _6990;
    reg _2750;
    wire _2748;
    wire _2747;
    wire _2745;
    wire _2746;
    wire _2744;
    wire _2743;
    wire _2742;
    wire [2:0] _2741;
    reg _2749;
    wire _2740;
    wire _2751;
    reg _2738;
    wire _2736;
    wire _2735;
    wire _2733;
    wire _2734;
    wire _2732;
    wire _2731;
    wire _2730;
    wire [2:0] _2729;
    reg _2737;
    wire _2728;
    wire _2739;
    reg _2726;
    wire _2724;
    wire _2723;
    wire _2721;
    wire _2722;
    wire _2720;
    wire _2719;
    wire _2718;
    wire [2:0] _2717;
    reg _2725;
    wire _2716;
    wire _2727;
    reg _2714;
    wire _2712;
    wire _2711;
    wire _2709;
    wire _2710;
    wire _2708;
    wire _2707;
    wire _2706;
    wire [2:0] _2705;
    reg _2713;
    wire _2704;
    wire _2715;
    reg _2702;
    wire _2700;
    wire _2699;
    wire _2697;
    wire _2698;
    wire _2696;
    wire _2695;
    wire _2694;
    wire [2:0] _2693;
    reg _2701;
    wire _2692;
    wire _2703;
    reg _2690;
    wire _2688;
    wire _2687;
    wire _2685;
    wire _2686;
    wire _2684;
    wire _2683;
    wire _2682;
    wire [2:0] _2681;
    reg _2689;
    wire _2680;
    wire _2691;
    reg _2678;
    wire _2676;
    wire _2675;
    wire _2673;
    wire _2674;
    wire _2672;
    wire _2671;
    wire _2670;
    wire [2:0] _2669;
    reg _2677;
    wire _2668;
    wire _2679;
    wire _4318;
    wire _142;
    wire _4316;
    wire _4317;
    wire _4319;
    wire _4321;
    wire _143;
    reg _2664;
    wire _145;
    wire f_lane1_ck;
    wire _4340;
    wire _147;
    wire _4338;
    wire _4339;
    wire _4341;
    wire _4343;
    wire _148;
    reg _2660;
    wire _150;
    wire f_lane0_ck;
    reg _2666;
    wire _2656;
    wire _2655;
    wire _2653;
    wire _2654;
    wire _2652;
    wire _2651;
    wire [3:0] _6981;
    wire [7:0] _6983;
    wire [5:0] _6977;
    wire [7:0] _6979;
    wire [6:0] _6973;
    wire [7:0] _6975;
    wire _6972;
    wire [7:0] _6976;
    wire _6971;
    wire [7:0] _6980;
    wire _6970;
    wire [7:0] _6984;
    wire [7:0] _6985;
    wire [3:0] _4286;
    wire [7:0] _4288;
    wire [5:0] _4282;
    wire [7:0] _4284;
    wire [6:0] _4278;
    wire [7:0] _4280;
    wire [7:0] _4275;
    wire [7:0] _4274;
    reg [7:0] _4277;
    wire _4267;
    wire [7:0] _4281;
    wire _4266;
    wire [7:0] _4285;
    wire _4265;
    wire [7:0] _4289;
    wire _4252;
    wire f_a_tx_en;
    wire [7:0] _4290;
    wire [7:0] _6968;
    wire [7:0] _6964;
    wire [7:0] _6962;
    wire [7:0] _6961;
    wire [7:0] _6960;
    wire [7:0] _6959;
    reg [7:0] _6963;
    wire [7:0] _6965;
    wire [7:0] _6966;
    wire [7:0] _4239;
    wire [7:0] _4237;
    wire [7:0] _4236;
    wire [7:0] _4235;
    wire [7:0] _4234;
    reg [7:0] _4238;
    wire [7:0] f_a_mask;
    wire [7:0] _6957;
    wire [7:0] _6958;
    wire [7:0] _6967;
    wire [7:0] _6969;
    wire [7:0] _6986;
    wire _4231;
    wire f_drive;
    wire _4233;
    wire [7:0] _6987;
    wire _152;
    wire _154;
    wire _540;
    wire _541;
    wire [6:0] _536;
    wire _537;
    wire [6:0] _531;
    wire _535;
    wire _538;
    wire [31:0] _156;
    wire [31:0] _6950;
    wire [31:0] _4458;
    wire [30:0] _4456;
    wire [31:0] _4457;
    wire [31:0] _4459;
    wire [30:0] _4453;
    wire [31:0] _4454;
    wire [30:0] _4446;
    wire [31:0] _4447;
    wire [31:0] _4449;
    wire [30:0] _4443;
    wire [31:0] _4444;
    wire [30:0] _4436;
    wire [31:0] _4437;
    wire [31:0] _4439;
    wire [30:0] _4433;
    wire [31:0] _4434;
    wire [30:0] _4426;
    wire [31:0] _4427;
    wire [31:0] _4429;
    wire [30:0] _4423;
    wire [31:0] _4424;
    wire [30:0] _4416;
    wire [31:0] _4417;
    wire [31:0] _4419;
    wire [30:0] _4413;
    wire [31:0] _4414;
    wire [30:0] _4406;
    wire [31:0] _4407;
    wire [31:0] _4409;
    wire [30:0] _4403;
    wire [31:0] _4404;
    wire [30:0] _4396;
    wire [31:0] _4397;
    wire [31:0] _4399;
    wire [30:0] _4393;
    wire [31:0] _4394;
    wire [30:0] _4386;
    wire [31:0] _4387;
    wire [31:0] _4389;
    wire [30:0] _4383;
    wire [31:0] _4384;
    wire [7:0] _4377;
    wire [7:0] _4376;
    wire [7:0] _4375;
    wire [7:0] _4374;
    wire [7:0] _4373;
    wire [7:0] _4372;
    wire [7:0] _4371;
    wire [7:0] _4370;
    wire [7:0] _4369;
    wire [7:0] _4368;
    wire [7:0] _4367;
    wire [7:0] _4366;
    wire [7:0] _4365;
    wire [7:0] _4364;
    wire [7:0] _4363;
    wire [7:0] _4362;
    wire [3:0] _4359;
    wire [3:0] _4361;
    reg [7:0] _4378;
    wire [31:0] _4379;
    wire _4356;
    wire _4357;
    wire [31:0] _4461;
    wire [31:0] _4351;
    wire [31:0] _4462;
    wire [31:0] _157;
    reg [31:0] _4349;
    wire [31:0] _4380;
    wire _4381;
    wire [31:0] _4390;
    wire _4391;
    wire [31:0] _4400;
    wire _4401;
    wire [31:0] _4410;
    wire _4411;
    wire [31:0] _4420;
    wire _4421;
    wire [31:0] _4430;
    wire _4431;
    wire [31:0] _4440;
    wire _4441;
    wire [31:0] _4450;
    wire _4451;
    wire [31:0] _4460;
    wire [31:0] _6951;
    wire f_sw_match;
    wire _6953;
    wire _6955;
    wire _6944;
    wire _6945;
    wire _6947;
    wire _6949;
    wire f_sw_last;
    wire _6940;
    wire _159;
    wire _6934;
    wire _6935;
    wire _6936;
    wire _6937;
    wire _6942;
    wire _4345;
    wire [1:0] _6926;
    wire [1:0] _6922;
    wire _6913;
    wire [1:0] _6915;
    wire _6912;
    wire [1:0] _6917;
    wire _6911;
    wire [1:0] _6919;
    wire [1:0] _6920;
    wire [7:0] _2529;
    wire _2531;
    wire _2522;
    wire [15:0] _2517;
    wire _2518;
    wire _2519;
    wire _2516;
    wire _2520;
    wire _2523;
    wire [3:0] _2513;
    wire _2515;
    wire _2524;
    wire _2511;
    wire _2507;
    wire _2508;
    wire _2505;
    wire _2509;
    wire _2512;
    wire _2503;
    wire [15:0] _2498;
    wire _2499;
    wire _2493;
    wire _2500;
    wire _2491;
    wire _2501;
    wire _2504;
    wire [1:0] _2490;
    reg _2525;
    wire _2489;
    wire _2526;
    wire _2482;
    wire _2481;
    wire _2483;
    wire _2484;
    wire _2485;
    wire [3:0] _2479;
    reg _2486;
    wire _2487;
    wire [15:0] _2474;
    wire _2476;
    wire [16:0] _2469;
    wire [15:0] _2464;
    wire [15:0] _2463;
    wire _2461;
    wire _2462;
    wire [15:0] _2465;
    wire [16:0] _2466;
    wire [16:0] _2467;
    reg [16:0] _2470;
    wire _2471;
    wire _2472;
    wire [15:0] _2456;
    wire _2458;
    wire [13:0] _2404;
    wire [16:0] _2449;
    wire [15:0] _2401;
    wire [15:0] _2400;
    wire _2398;
    wire _2399;
    wire [15:0] _2402;
    wire [16:0] _2403;
    wire [16:0] _2450;
    reg [16:0] _2453;
    wire [16:0] _2396;
    wire _2454;
    wire _2455;
    wire _2459;
    wire _2473;
    wire [1:0] _2392;
    reg [15:0] _2393;
    wire _2395;
    wire _2477;
    wire [7:0] _2386;
    wire _2388;
    wire _2389;
    wire _2385;
    wire _2390;
    wire [7:0] _2379;
    wire [7:0] _2377;
    wire [7:0] _2378;
    wire [7:0] _2380;
    wire _2382;
    wire _2383;
    wire _2391;
    wire _2478;
    wire _2488;
    wire _2527;
    wire _2528;
    wire _2532;
    wire f_fire3;
    wire [7:0] _2024;
    wire _2026;
    wire _2012;
    wire _2008;
    wire _2009;
    wire _2006;
    wire _2010;
    wire _2013;
    wire [3:0] _2003;
    wire _2005;
    wire _2014;
    wire _1998;
    wire _1994;
    wire _1995;
    wire _1992;
    wire _1996;
    wire _1999;
    wire _1990;
    wire [15:0] _1985;
    wire _1986;
    wire _1980;
    wire _1987;
    wire _1978;
    wire _1988;
    wire _1991;
    wire [1:0] _1977;
    reg _2015;
    wire _1976;
    wire _2016;
    wire _1880;
    wire _1879;
    wire _1881;
    wire _1885;
    wire _1886;
    wire [3:0] _1877;
    reg _1968;
    wire _1969;
    wire [15:0] _1872;
    wire _1874;
    wire [15:0] _1862;
    wire [15:0] _1861;
    wire _1859;
    wire _1860;
    wire [15:0] _1863;
    wire [16:0] _1864;
    wire [16:0] _1865;
    reg [16:0] _1868;
    wire _1869;
    wire _1870;
    wire [15:0] _1854;
    wire _1856;
    wire [16:0] _1847;
    wire [15:0] _1537;
    wire [15:0] _1536;
    wire _1534;
    wire _1535;
    wire [15:0] _1538;
    wire [16:0] _1539;
    wire [16:0] _1848;
    reg [16:0] _1851;
    wire [16:0] _1532;
    wire _1852;
    wire _1853;
    wire _1857;
    wire _1871;
    wire [1:0] _1519;
    reg [15:0] _1529;
    wire _1531;
    wire _1875;
    wire [7:0] _1513;
    wire _1515;
    wire _1516;
    wire _1503;
    wire _1517;
    wire [7:0] _1496;
    wire [7:0] _1494;
    wire [7:0] _1495;
    wire [7:0] _1497;
    wire _1499;
    wire [127:0] _1480;
    wire [2:0] _6896;
    wire [2:0] _6892;
    wire _6887;
    wire [2:0] _6889;
    wire [7:0] _2824;
    wire _2826;
    wire _2827;
    wire _2822;
    wire _2823;
    wire f_unexp_now;
    wire _4466;
    wire _4467;
    wire _4469;
    wire _4470;
    wire _4465;
    wire _4463;
    wire _4471;
    wire _160;
    reg _2819;
    wire _2820;
    wire [15:0] _6881;
    wire _6877;
    wire [14:0] _6876;
    wire [15:0] _6878;
    wire [15:0] _6873;
    wire [15:0] _6874;
    wire _6870;
    wire _6871;
    wire _6872;
    wire [15:0] _6875;
    wire _6867;
    wire _6868;
    wire [15:0] _6879;
    wire [2:0] _5338;
    wire [2:0] _5336;
    wire [2:0] _5335;
    wire [2:0] _5334;
    wire [2:0] _5333;
    wire [7:0] _2371;
    wire _2373;
    wire _2364;
    wire _2360;
    wire _2361;
    wire _2358;
    wire _2362;
    wire _2365;
    wire [3:0] _2355;
    wire _2357;
    wire _2366;
    wire _2353;
    wire _2349;
    wire _2350;
    wire _2347;
    wire _2351;
    wire _2354;
    wire _2345;
    wire [15:0] _2340;
    wire _2341;
    wire _2335;
    wire _2342;
    wire _2333;
    wire _2343;
    wire _2346;
    wire [1:0] _2332;
    reg _2367;
    wire _2331;
    wire _2368;
    wire _2324;
    wire _2323;
    wire _2325;
    wire _2326;
    wire _2327;
    wire [3:0] _2321;
    reg _2328;
    wire _2329;
    wire [15:0] _2316;
    wire _2318;
    wire [15:0] _2306;
    wire [15:0] _2305;
    wire _2303;
    wire _2304;
    wire [15:0] _2307;
    wire [16:0] _2308;
    wire [16:0] _2309;
    reg [16:0] _2312;
    wire _2313;
    wire _2314;
    wire [15:0] _2298;
    wire _2300;
    wire [16:0] _2291;
    wire [15:0] _2243;
    wire [15:0] _2242;
    wire _2240;
    wire _2241;
    wire [15:0] _2244;
    wire [16:0] _2245;
    wire [16:0] _2292;
    reg [16:0] _2295;
    wire [16:0] _2238;
    wire _2296;
    wire _2297;
    wire _2301;
    wire _2315;
    wire [1:0] _2234;
    reg [15:0] _2235;
    wire _2237;
    wire _2319;
    wire [7:0] _2228;
    wire _2230;
    wire _2231;
    wire _2227;
    wire _2232;
    wire [7:0] _2221;
    wire [7:0] _2219;
    wire [7:0] _2220;
    wire [7:0] _2222;
    wire _2224;
    wire _2225;
    wire _2233;
    wire _2320;
    wire _2330;
    wire _2369;
    wire _2370;
    wire _2374;
    wire f_fire2;
    wire [1:0] _2538;
    wire _2058;
    wire f_valid3;
    wire [7:0] _2048;
    wire f_valid2;
    wire [7:0] _2042;
    wire [7:0] _2036;
    wire [7:0] _2030;
    wire [7:0] _2031;
    wire [7:0] _2037;
    wire [7:0] _2043;
    wire [7:0] f_relevant;
    wire [7:0] _2050;
    wire _2052;
    wire _2053;
    wire f_amb_now;
    wire _2055;
    wire _2059;
    wire [7:0] _2022;
    wire [7:0] _4476;
    wire [7:0] _4477;
    wire _4473;
    wire [7:0] _4475;
    wire _4472;
    wire [7:0] _4478;
    wire [7:0] _4480;
    wire [7:0] _161;
    reg [7:0] _2021;
    wire [7:0] f_multi_eff;
    wire [7:0] _2213;
    wire _2215;
    wire _2206;
    wire _2202;
    wire _2203;
    wire _2200;
    wire _2204;
    wire _2207;
    wire [15:0] _2000;
    wire _4485;
    wire _4484;
    wire _4486;
    wire _4483;
    wire _4487;
    wire _4482;
    wire _4488;
    wire [14:0] _4481;
    wire [15:0] _4489;
    wire [15:0] _162;
    reg [15:0] _2002;
    wire [3:0] _2197;
    wire _2199;
    wire _2208;
    wire _2195;
    wire _2191;
    wire _2192;
    wire _2189;
    wire _2193;
    wire _2196;
    wire _2187;
    wire [15:0] _2182;
    wire _2183;
    wire _2177;
    wire _2184;
    wire _2175;
    wire _2185;
    wire _2188;
    wire [1:0] _2174;
    reg _2209;
    wire [1:0] _164;
    wire [1:0] _4490;
    wire [1:0] _165;
    reg [1:0] _1973;
    wire _1975;
    wire _2173;
    wire _2210;
    wire [7:0] _167;
    wire [7:0] _1963;
    wire [7:0] _1964;
    wire _1966;
    wire _4494;
    wire _4492;
    wire _4495;
    wire _4497;
    wire _4499;
    wire _168;
    reg _1198;
    wire f_flag15;
    wire [7:0] _4997;
    wire _4998;
    wire [7:0] _4963;
    wire [7:0] _4964;
    wire [15:0] _4965;
    wire [15:0] _4959;
    wire [14:0] _4957;
    wire [15:0] _4958;
    wire [15:0] _4960;
    wire [14:0] _4954;
    wire [15:0] _4955;
    wire [14:0] _4947;
    wire [15:0] _4948;
    wire [15:0] _4950;
    wire [14:0] _4944;
    wire [15:0] _4945;
    wire [14:0] _4937;
    wire [15:0] _4938;
    wire [15:0] _4940;
    wire [14:0] _4934;
    wire [15:0] _4935;
    wire [14:0] _4927;
    wire [15:0] _4928;
    wire [15:0] _4930;
    wire [14:0] _4924;
    wire [15:0] _4925;
    wire [14:0] _4917;
    wire [15:0] _4918;
    wire [15:0] _4920;
    wire [14:0] _4914;
    wire [15:0] _4915;
    wire [14:0] _4907;
    wire [15:0] _4908;
    wire [15:0] _4910;
    wire [14:0] _4904;
    wire [15:0] _4905;
    wire [14:0] _4897;
    wire [15:0] _4898;
    wire [15:0] _4900;
    wire [14:0] _4894;
    wire [15:0] _4895;
    wire [14:0] _4887;
    wire [15:0] _4888;
    wire [15:0] _4890;
    wire [14:0] _4884;
    wire [15:0] _4885;
    wire [15:0] _4880;
    wire [15:0] _4881;
    wire _4882;
    wire [15:0] _4891;
    wire _4892;
    wire [15:0] _4901;
    wire _4902;
    wire [15:0] _4911;
    wire _4912;
    wire [15:0] _4921;
    wire _4922;
    wire [15:0] _4931;
    wire _4932;
    wire [15:0] _4941;
    wire _4942;
    wire [15:0] _4951;
    wire _4952;
    wire [15:0] _4961;
    wire [7:0] _4875;
    wire [6:0] _4872;
    wire [7:0] _4874;
    wire [7:0] _4876;
    wire [6:0] _4869;
    wire [7:0] _4871;
    wire [6:0] _4862;
    wire [7:0] _4864;
    wire [7:0] _4866;
    wire [6:0] _4859;
    wire [7:0] _4861;
    wire [6:0] _4852;
    wire [7:0] _4854;
    wire [7:0] _4856;
    wire [6:0] _4849;
    wire [7:0] _4851;
    wire [6:0] _4842;
    wire [7:0] _4844;
    wire [7:0] _4846;
    wire [6:0] _4839;
    wire [7:0] _4841;
    wire [6:0] _4832;
    wire [7:0] _4834;
    wire [7:0] _4836;
    wire [6:0] _4829;
    wire [7:0] _4831;
    wire [6:0] _4822;
    wire [7:0] _4824;
    wire [7:0] _4826;
    wire [6:0] _4819;
    wire [7:0] _4821;
    wire [6:0] _4812;
    wire [7:0] _4814;
    wire [7:0] _4816;
    wire [6:0] _4809;
    wire [7:0] _4811;
    wire [6:0] _4802;
    wire [7:0] _4804;
    wire [7:0] _4806;
    wire [6:0] _4799;
    wire [7:0] _4801;
    reg [7:0] _4795;
    wire _4521;
    wire [7:0] _4796;
    wire [7:0] _4520;
    wire [7:0] _4797;
    wire _4798;
    wire [7:0] _4807;
    wire _4808;
    wire [7:0] _4817;
    wire _4818;
    wire [7:0] _4827;
    wire _4828;
    wire [7:0] _4837;
    wire _4838;
    wire [7:0] _4847;
    wire _4848;
    wire [7:0] _4857;
    wire _4858;
    wire [7:0] _4867;
    wire _4868;
    wire [7:0] _4877;
    wire [15:0] _4878;
    wire _4514;
    wire [15:0] _4517;
    wire _4969;
    wire [15:0] _4971;
    wire [15:0] _4967;
    wire [15:0] _4972;
    wire [15:0] _169;
    reg [15:0] _600;
    wire _4988;
    wire _4984;
    wire _4982;
    wire _4983;
    wire _4985;
    wire _4980;
    wire _4986;
    wire _4990;
    wire _4992;
    wire _170;
    reg _4512;
    wire [15:0] _4518;
    reg [15:0] _4966;
    wire _4996;
    wire _4994;
    wire _4999;
    wire _4505;
    reg _4508;
    wire _4504;
    wire _4509;
    wire _5000;
    wire [1:0] _4500;
    wire _4502;
    wire _4503;
    wire _5002;
    wire _171;
    reg _1961;
    wire _5016;
    wire _5017;
    wire _5018;
    wire _5019;
    wire _5021;
    wire _5023;
    wire _172;
    reg _1195;
    wire [2:0] _174;
    wire [1:0] _1955;
    wire _1957;
    wire _1958;
    wire _1962;
    wire [7:0] _5024;
    wire [7:0] _5026;
    wire [7:0] _175;
    reg [7:0] f_prev_rx;
    wire [7:0] _1949;
    wire [7:0] _1950;
    wire [7:0] _1951;
    wire _1953;
    wire [31:0] _5071;
    wire _5072;
    wire [15:0] _5066;
    wire [15:0] _5067;
    wire [15:0] _5068;
    wire _5070;
    wire _5073;
    wire _5041;
    wire _5042;
    wire _5044;
    wire _5045;
    wire _5046;
    wire _5047;
    wire _5049;
    wire _176;
    reg g_crc_bad;
    wire _5043;
    wire _5060;
    wire [5:0] _5058;
    wire _5059;
    wire _5061;
    wire _5062;
    wire _5063;
    wire _5064;
    wire _5065;
    wire _5053;
    wire _5051;
    wire _5050;
    wire _5052;
    wire _5054;
    wire _177;
    reg g_resid_chk;
    wire _5074;
    wire _5076;
    wire _5078;
    wire _178;
    reg _1192;
    wire f_flag13;
    wire _5082;
    wire _5080;
    wire _5083;
    wire _5085;
    wire _5087;
    wire _179;
    reg _1208;
    wire _5101;
    wire _5102;
    wire _5103;
    wire _5104;
    wire _5106;
    wire _5108;
    wire _180;
    reg _1205;
    wire _5154;
    wire [15:0] _5148;
    wire [15:0] _5149;
    wire [15:0] _5150;
    wire _5152;
    wire _5155;
    wire _5123;
    wire _5124;
    wire _5126;
    wire _5127;
    wire _5128;
    wire _5129;
    wire _5131;
    wire _181;
    reg g_crc_bad_0;
    wire _5125;
    wire _5142;
    wire _5141;
    wire _5143;
    wire _5144;
    wire _5145;
    wire _5146;
    wire _5147;
    wire _5135;
    wire _5133;
    wire _5132;
    wire _5134;
    wire _5136;
    wire _182;
    reg g_resid_chk_0;
    wire _5156;
    wire _5158;
    wire _5160;
    wire _183;
    reg _1202;
    wire [7:0] _185;
    wire [7:0] _1941;
    wire [7:0] _1942;
    wire [7:0] _187;
    wire [6:0] _1937;
    wire [7:0] _1938;
    wire _189;
    wire [7:0] _1939;
    wire [7:0] _1940;
    wire [7:0] _1943;
    wire f_match_a;
    wire _1933;
    wire _1931;
    wire _1929;
    wire _1927;
    wire _1925;
    wire _1923;
    wire _1921;
    wire _5175;
    wire _5173;
    wire _5176;
    wire _5177;
    wire [7:0] _5224;
    wire [7:0] _5226;
    wire [7:0] _190;
    reg [7:0] _1919;
    wire _1920;
    wire _1922;
    wire _1924;
    wire _1926;
    wire _1928;
    wire _1930;
    wire _1932;
    wire _1934;
    wire _5167;
    wire _5166;
    wire _5168;
    wire _5163;
    wire _5162;
    wire _5164;
    wire _5169;
    wire _5170;
    wire _5171;
    wire _5228;
    wire _191;
    reg _1916;
    wire _1935;
    wire _1912;
    wire _1910;
    wire _1908;
    wire _1906;
    wire _1904;
    wire _1902;
    wire _1900;
    wire _1899;
    wire _1901;
    wire _1903;
    wire _1905;
    wire _1907;
    wire _1909;
    wire _1911;
    wire _1913;
    wire _193;
    wire f_flag6;
    wire [5:0] _5283;
    wire [5:0] _5266;
    wire [5:0] _5264;
    wire [5:0] _5267;
    wire [5:0] _5260;
    wire [5:0] _5261;
    wire _5256;
    wire _5250;
    wire _5251;
    wire _5239;
    wire _5238;
    wire _5240;
    wire _5233;
    wire _5234;
    wire _5241;
    wire _5230;
    wire _5229;
    wire _5231;
    wire _5232;
    wire _5243;
    wire _194;
    reg _5237;
    wire _5252;
    wire _5249;
    wire _5253;
    wire _5246;
    wire _5247;
    wire _4975;
    wire _4973;
    wire _4974;
    wire _4976;
    reg _4979;
    wire _5244;
    wire _5245;
    wire _5248;
    wire _5254;
    wire _195;
    wire _5257;
    wire _5255;
    wire _5258;
    wire [5:0] _5269;
    reg [5:0] _5272;
    wire [5:0] f_rx_rc;
    wire _4010;
    wire _4027;
    wire _198;
    wire _4028;
    wire _4013;
    wire _4011;
    wire _5279;
    wire _5275;
    wire _5273;
    wire _5274;
    wire _5276;
    wire _5280;
    wire f_rx_push;
    wire _4012;
    wire _4014;
    wire _5262;
    wire [5:0] _5268;
    wire [5:0] _5281;
    reg [5:0] _5284;
    wire [5:0] f_rx_used;
    wire _1306;
    wire _1896;
    wire [6:0] _5304;
    wire [7:0] _5305;
    wire [3:0] _5300;
    wire [3:0] _5299;
    wire [7:0] _5301;
    wire [5:0] _5297;
    wire [7:0] _5298;
    wire [6:0] _5294;
    wire [7:0] _5295;
    wire [1:0] _4271;
    wire _4269;
    wire [1:0] _4272;
    reg [7:0] _5303;
    wire [7:0] _5306;
    wire _5292;
    wire _5291;
    wire _5290;
    wire _5289;
    wire _5288;
    wire _5287;
    wire _5286;
    wire _5285;
    wire [7:0] _5293;
    wire [7:0] _4792;
    reg [7:0] _5307;
    wire [7:0] _5308;
    wire [7:0] _201;
    reg [7:0] f_tx_sr;
    wire _1892;
    wire [7:0] _203;
    wire [7:0] _5319;
    wire [7:0] _205;
    wire _207;
    wire [7:0] _5320;
    wire [7:0] _5317;
    wire [1:0] _5314;
    wire [1:0] _5312;
    wire [1:0] _5311;
    wire [1:0] _5310;
    wire [1:0] _5309;
    reg [1:0] _5313;
    wire [1:0] _5315;
    reg [7:0] _5321;
    wire [7:0] _5322;
    wire [7:0] _208;
    reg [7:0] _603;
    wire _1888;
    wire f_tx_head_mark;
    wire _5329;
    wire _5331;
    wire _5326;
    wire _5324;
    wire _5327;
    wire _5328;
    wire _5332;
    wire _209;
    reg f_tx_last;
    wire _2166;
    wire _2165;
    wire _2167;
    wire _2168;
    wire _2169;
    wire [3:0] _2163;
    reg _2170;
    wire _2171;
    wire [15:0] _2158;
    wire _2160;
    wire [15:0] _2148;
    wire [15:0] _2147;
    wire _2145;
    wire _2146;
    wire [15:0] _2149;
    wire [16:0] _2150;
    wire [16:0] _2151;
    reg [16:0] _2154;
    wire _2155;
    wire _2156;
    wire [15:0] _2140;
    wire _2142;
    wire [16:0] _2133;
    wire [15:0] _2085;
    wire [15:0] _2084;
    wire _2082;
    wire _2083;
    wire [15:0] _2086;
    wire [16:0] _2087;
    wire [16:0] _2134;
    reg [16:0] _2137;
    wire [16:0] _2080;
    wire _2138;
    wire _2139;
    wire _2143;
    wire _2157;
    wire [15:0] _5362;
    wire _5355;
    wire [15:0] _5356;
    wire [15:0] _5352;
    wire _5348;
    wire _5349;
    wire _5350;
    wire [15:0] _5353;
    wire _5345;
    wire _5346;
    wire [15:0] _5357;
    wire _5340;
    wire _5341;
    wire [15:0] _5363;
    wire [15:0] _5365;
    wire [15:0] _210;
    reg [15:0] _1528;
    wire _2440;
    wire [2:0] _2442;
    wire _2437;
    wire [2:0] _2439;
    wire _2443;
    wire [2:0] _2444;
    wire _2432;
    wire [2:0] _2434;
    wire _2429;
    wire [2:0] _2431;
    wire _2435;
    wire [2:0] _2436;
    wire _2445;
    wire [2:0] _2446;
    wire _2422;
    wire [2:0] _2424;
    wire _2419;
    wire [2:0] _2421;
    wire _2425;
    wire [2:0] _2426;
    wire _2414;
    wire [2:0] _2416;
    wire [7:0] _2409;
    wire [7:0] _2408;
    wire _2406;
    wire _2407;
    wire [7:0] _2410;
    wire _2411;
    wire [2:0] _2413;
    wire _2417;
    wire [2:0] _2418;
    wire _2427;
    wire [2:0] _2428;
    wire _2447;
    wire [2:0] _2448;
    reg [2:0] f_adjage3;
    wire _2282;
    wire [2:0] _2284;
    wire _2279;
    wire [2:0] _2281;
    wire _2285;
    wire [2:0] _2286;
    wire _2274;
    wire [2:0] _2276;
    wire _2271;
    wire [2:0] _2273;
    wire _2277;
    wire [2:0] _2278;
    wire _2287;
    wire [2:0] _2288;
    wire _2264;
    wire [2:0] _2266;
    wire _2261;
    wire [2:0] _2263;
    wire _2267;
    wire [2:0] _2268;
    wire _2256;
    wire [2:0] _2258;
    wire [7:0] _2251;
    wire _5368;
    wire [127:0] _5369;
    wire _5366;
    wire [127:0] _5370;
    wire [127:0] _211;
    reg [127:0] _1484;
    wire [7:0] _2250;
    wire _2248;
    wire _2249;
    wire [7:0] _2252;
    wire _2253;
    wire [2:0] _2255;
    wire _2259;
    wire [2:0] _2260;
    wire _2269;
    wire [2:0] _2270;
    wire _2289;
    wire [2:0] _2290;
    reg [2:0] f_adjage2;
    wire _2124;
    wire [2:0] _2126;
    wire _2121;
    wire [2:0] _2123;
    wire _2127;
    wire [2:0] _2128;
    wire _2116;
    wire [2:0] _2118;
    wire _2113;
    wire [2:0] _2115;
    wire _2119;
    wire [2:0] _2120;
    wire _2129;
    wire [2:0] _2130;
    wire _2106;
    wire [2:0] _2108;
    wire _2103;
    wire [2:0] _2105;
    wire _2109;
    wire [2:0] _2110;
    wire _2098;
    wire [2:0] _2100;
    wire [7:0] _2093;
    wire _5373;
    wire [127:0] _5374;
    wire _5371;
    wire [127:0] _5375;
    wire [127:0] _212;
    reg [127:0] _1487;
    wire [7:0] _2092;
    wire _2090;
    wire _2091;
    wire [7:0] _2094;
    wire _2095;
    wire [2:0] _2097;
    wire _2101;
    wire [2:0] _2102;
    wire _2111;
    wire [2:0] _2112;
    wire _2131;
    wire [2:0] _2132;
    reg [2:0] f_adjage1;
    wire [2:0] _1837;
    wire [2:0] _1834;
    wire [2:0] _1831;
    wire _5377;
    wire [2:0] _5379;
    wire _5376;
    wire [2:0] _5380;
    wire [2:0] _213;
    reg [2:0] f_tage0;
    wire _1826;
    wire _1827;
    wire _1821;
    wire _1828;
    wire _1829;
    wire [2:0] _1832;
    wire _1818;
    wire _1819;
    wire _1817;
    wire _1820;
    wire [2:0] _1835;
    wire _1814;
    wire _1813;
    wire _1815;
    wire _1816;
    wire [2:0] _1838;
    wire _1810;
    wire _1811;
    wire [2:0] _1839;
    wire _1808;
    wire [2:0] _1840;
    wire [2:0] _1804;
    wire [2:0] _1801;
    wire [2:0] _1798;
    wire _5382;
    wire [2:0] _5384;
    wire _5381;
    wire [2:0] _5385;
    wire [2:0] _214;
    reg [2:0] f_tage1;
    wire _1793;
    wire _1794;
    wire _1788;
    wire _1795;
    wire _1796;
    wire [2:0] _1799;
    wire _1785;
    wire _1786;
    wire _1784;
    wire _1787;
    wire [2:0] _1802;
    wire _1781;
    wire _1780;
    wire _1782;
    wire _1783;
    wire [2:0] _1805;
    wire _1777;
    wire _1778;
    wire [2:0] _1806;
    wire _1775;
    wire [2:0] _1807;
    wire _1841;
    wire [2:0] _1842;
    wire [2:0] _1769;
    wire [2:0] _1766;
    wire [2:0] _1763;
    wire _5387;
    wire [2:0] _5389;
    wire _5386;
    wire [2:0] _5390;
    wire [2:0] _215;
    reg [2:0] f_tage2;
    wire _1758;
    wire _1759;
    wire _1753;
    wire _1760;
    wire _1761;
    wire [2:0] _1764;
    wire _1750;
    wire _1751;
    wire _1749;
    wire _1752;
    wire [2:0] _1767;
    wire _1746;
    wire _1745;
    wire _1747;
    wire _1748;
    wire [2:0] _1770;
    wire _1742;
    wire _1743;
    wire [2:0] _1771;
    wire _1740;
    wire [2:0] _1772;
    wire [2:0] _1736;
    wire [2:0] _1733;
    wire [2:0] _1730;
    wire _5392;
    wire [2:0] _5394;
    wire _5391;
    wire [2:0] _5395;
    wire [2:0] _216;
    reg [2:0] f_tage3;
    wire _1725;
    wire _1726;
    wire _1720;
    wire _1727;
    wire _1728;
    wire [2:0] _1731;
    wire _1717;
    wire _1718;
    wire _1716;
    wire _1719;
    wire [2:0] _1734;
    wire _1713;
    wire _1712;
    wire _1714;
    wire _1715;
    wire [2:0] _1737;
    wire _1709;
    wire _1710;
    wire [2:0] _1738;
    wire _1707;
    wire [2:0] _1739;
    wire _1773;
    wire [2:0] _1774;
    wire _1843;
    wire [2:0] _1844;
    wire [2:0] _1699;
    wire [2:0] _1696;
    wire [2:0] _1693;
    wire _5397;
    wire [2:0] _5399;
    wire _5396;
    wire [2:0] _5400;
    wire [2:0] _217;
    reg [2:0] f_tage4;
    wire _1688;
    wire _1689;
    wire _1683;
    wire _1690;
    wire _1691;
    wire [2:0] _1694;
    wire _1680;
    wire _1681;
    wire _1679;
    wire _1682;
    wire [2:0] _1697;
    wire _1676;
    wire _1675;
    wire _1677;
    wire _1678;
    wire [2:0] _1700;
    wire _1672;
    wire _1673;
    wire [2:0] _1701;
    wire _1670;
    wire [2:0] _1702;
    wire [2:0] _1666;
    wire [2:0] _1663;
    wire [2:0] _1660;
    wire _5402;
    wire [2:0] _5404;
    wire _5401;
    wire [2:0] _5405;
    wire [2:0] _218;
    reg [2:0] f_tage5;
    wire _1655;
    wire _1656;
    wire _1650;
    wire _1657;
    wire _1658;
    wire [2:0] _1661;
    wire _1647;
    wire _1648;
    wire _1646;
    wire _1649;
    wire [2:0] _1664;
    wire _1643;
    wire _1642;
    wire _1644;
    wire _1645;
    wire [2:0] _1667;
    wire _1639;
    wire _1640;
    wire [2:0] _1668;
    wire _1637;
    wire [2:0] _1669;
    wire _1703;
    wire [2:0] _1704;
    wire [2:0] _1631;
    wire [2:0] _1628;
    wire [2:0] _1625;
    wire _5407;
    wire [2:0] _5409;
    wire _5406;
    wire [2:0] _5410;
    wire [2:0] _219;
    reg [2:0] f_tage6;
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
    wire _1607;
    wire _1609;
    wire _1610;
    wire [2:0] _1632;
    wire _1604;
    wire _1605;
    wire [2:0] _1633;
    wire _1602;
    wire [2:0] _1634;
    wire [2:0] _1598;
    wire [2:0] _1595;
    wire [2:0] _1592;
    wire _5412;
    wire [2:0] _5414;
    wire _5411;
    wire [2:0] _5415;
    wire [2:0] _220;
    reg [2:0] f_tage7;
    wire _1575;
    wire _1576;
    wire _1570;
    wire _1577;
    wire _1590;
    wire [2:0] _1593;
    wire _1567;
    wire _1568;
    wire _1566;
    wire _1569;
    wire [2:0] _1596;
    wire _1563;
    wire _1562;
    wire _1564;
    wire _1565;
    wire [2:0] _1599;
    wire _1549;
    wire _1550;
    wire [2:0] _1600;
    wire [7:0] _1545;
    wire _6807;
    wire _6808;
    wire _6806;
    wire _6809;
    wire _6801;
    wire [127:0] _222;
    wire [7:0] _6797;
    wire [3:0] _6794;
    wire _6796;
    wire [7:0] _6798;
    wire [7:0] _6792;
    wire [3:0] _6789;
    wire _6791;
    wire [7:0] _6793;
    wire [7:0] _6787;
    wire [3:0] _6785;
    wire [3:0] _6784;
    wire _6786;
    wire [7:0] _6788;
    wire [7:0] _6782;
    wire [3:0] _6780;
    wire [3:0] _6779;
    wire _6781;
    wire [7:0] _6783;
    wire [7:0] _6777;
    wire [3:0] _6775;
    wire [3:0] _6774;
    wire _6776;
    wire [7:0] _6778;
    wire [7:0] _6772;
    wire [3:0] _6770;
    wire [3:0] _6769;
    wire _6771;
    wire [7:0] _6773;
    wire [7:0] _6767;
    wire [3:0] _6765;
    wire [3:0] _6764;
    wire _6766;
    wire [7:0] _6768;
    wire [7:0] _6762;
    wire [3:0] _6760;
    wire [3:0] _6759;
    wire _6761;
    wire [7:0] _6763;
    wire [7:0] _6757;
    wire [3:0] _6754;
    wire _6756;
    wire [7:0] _6758;
    wire [7:0] _6752;
    wire [3:0] _6750;
    wire [3:0] _6749;
    wire _6751;
    wire [7:0] _6753;
    wire [7:0] _6747;
    wire [3:0] _6745;
    wire [3:0] _6744;
    wire _6746;
    wire [7:0] _6748;
    wire [7:0] _6742;
    wire [3:0] _6740;
    wire [3:0] _6739;
    wire _6741;
    wire [7:0] _6743;
    wire [7:0] _6737;
    wire [3:0] _6735;
    wire [3:0] _6734;
    wire _6736;
    wire [7:0] _6738;
    wire [7:0] _6732;
    wire [3:0] _6730;
    wire [3:0] _6729;
    wire _6731;
    wire [7:0] _6733;
    wire [7:0] _6727;
    wire [3:0] _6725;
    wire [3:0] _6724;
    wire _6726;
    wire [7:0] _6728;
    wire [7:0] _224;
    wire [7:0] _5423;
    wire [7:0] _225;
    reg [7:0] _5422;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5430;
    wire [7:0] _227;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _5437;
    wire [7:0] _229;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _6722;
    wire [7:0] _6721;
    wire [3:0] _6718;
    wire _6720;
    wire [7:0] _6723;
    wire [127:0] _6799;
    wire [127:0] _6800;
    reg [127:0] _6802[0:255];
    wire [1:0] _6715;
    wire [5:0] _231;
    wire [5:0] _5450;
    wire [5:0] _5449;
    wire [5:0] _5448;
    wire [5:0] _5447;
    reg [5:0] _5451;
    wire _5452;
    wire _5453;
    wire [5:0] _5454;
    wire [5:0] _233;
    wire [5:0] _5441;
    wire [5:0] _234;
    reg [5:0] _5440;
    wire [1:0] f_policy;
    wire _5444;
    wire [5:0] _5445;
    wire [5:0] _5446;
    wire [5:0] _5455;
    wire _5442;
    wire [5:0] _5456;
    wire [5:0] _5457;
    wire [5:0] _235;
    reg [5:0] _2620;
    wire [7:0] _6716;
    wire [12:0] _5460;
    wire [12:0] _5461;
    wire [12:0] _5459;
    wire [12:0] _5462;
    wire [12:0] _236;
    reg [12:0] f_sw_cnt;
    wire [7:0] _6713;
    wire [7:0] _238;
    reg [11:0] _5740;
    wire [11:0] _5737;
    wire [11:0] _5466;
    wire [11:0] _5467;
    wire [11:0] _239;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5738;
    wire [11:0] _5734;
    wire [11:0] _5471;
    wire [11:0] _5472;
    wire [11:0] _240;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5735;
    wire [11:0] _5476;
    wire [11:0] _241;
    reg [11:0] _5475;
    wire [11:0] _5736;
    wire [11:0] _5739;
    wire _3206;
    wire _5541;
    wire _5542;
    wire _5538;
    wire _5539;
    wire _5543;
    wire _5545;
    wire _5418;
    wire [11:0] _243;
    wire [12:0] _3132;
    wire _3135;
    wire _3136;
    wire _245;
    wire _5480;
    wire _246;
    reg _5479;
    wire _5534;
    wire _5535;
    wire _247;
    reg _613;
    wire _5536;
    wire _248;
    wire _3137;
    wire _3138;
    wire _5416;
    wire _250;
    wire _5417;
    wire _5419;
    wire _5547;
    wire _5549;
    wire _251;
    reg _5532;
    wire _5527;
    wire _5528;
    wire _5504;
    wire _5505;
    wire _5506;
    wire _5529;
    wire f_pkt_gh;
    wire _6707;
    wire _6705;
    wire _5499;
    wire _5494;
    wire _6687;
    wire _6688;
    wire _6689;
    wire [1:0] _6692;
    wire _6680;
    wire _6681;
    wire _6682;
    wire _6683;
    wire [1:0] _6685;
    wire [2:0] _6666;
    wire [2:0] _6663;
    wire _6659;
    wire _6657;
    wire _6658;
    wire _6660;
    wire [2:0] _6664;
    wire _6655;
    wire [2:0] _6667;
    wire _6668;
    wire [2:0] _6649;
    wire _6645;
    wire _6643;
    wire _6644;
    wire _6646;
    wire [2:0] _6650;
    wire _6641;
    wire [2:0] _6652;
    wire _6653;
    wire _6669;
    wire _6670;
    wire _6671;
    wire _6637;
    wire _6635;
    wire _6638;
    wire [15:0] _6630;
    wire _6631;
    wire _6628;
    wire _6632;
    wire _6626;
    wire _6624;
    wire _6625;
    wire _6627;
    wire _6633;
    wire _6639;
    wire _6672;
    wire [1:0] _6674;
    wire [1:0] _6676;
    wire [1:0] _6620;
    wire _6614;
    wire [1:0] _6616;
    wire [1:0] _6618;
    wire [1:0] _6621;
    wire [1:0] _6623;
    wire _815;
    wire _812;
    wire [13:0] _803;
    wire [15:0] _804;
    wire [14:0] _800;
    wire [15:0] _801;
    wire [15:0] _805;
    wire [14:0] _797;
    wire [15:0] _798;
    wire _795;
    wire [15:0] _806;
    reg [15:0] _809;
    wire _810;
    wire _794;
    wire _811;
    wire _813;
    wire _816;
    wire _6606;
    wire _6604;
    wire _6602;
    wire _6603;
    wire _6605;
    wire _6607;
    wire _6600;
    wire _6601;
    wire _6608;
    wire _6609;
    wire _907;
    wire _908;
    wire [2:0] _253;
    wire [2:0] _6591;
    wire [2:0] _6592;
    wire [2:0] _6587;
    wire _6583;
    wire _6581;
    wire _6582;
    wire _6584;
    wire [2:0] _6588;
    wire _6579;
    wire [2:0] _6593;
    wire [2:0] _6594;
    wire [2:0] _6573;
    wire [2:0] _6574;
    wire [2:0] _6569;
    wire _6565;
    wire _6563;
    wire _6564;
    wire _6566;
    wire [2:0] _6570;
    wire _6561;
    wire [2:0] _6575;
    wire [2:0] _6576;
    wire _1263;
    wire _6558;
    wire _6551;
    wire _254;
    wire _3040;
    wire [5:0] _6354;
    wire [5:0] _6352;
    wire [5:0] _6355;
    wire _1308;
    wire _4594;
    wire _4591;
    wire _256;
    wire _4592;
    wire _6348;
    wire _1430;
    wire _1431;
    wire _1424;
    wire [2:0] _1418;
    wire _1413;
    wire g_tx_bit;
    wire _1414;
    wire _1415;
    wire _1416;
    wire [2:0] _1419;
    wire _1421;
    wire _1422;
    wire _1384;
    wire _1383;
    wire _1385;
    wire _1423;
    wire _1425;
    reg _1428;
    wire _1375;
    wire _1376;
    wire _1373;
    wire [5:0] _1364;
    wire _1365;
    wire _1366;
    wire [9:0] _1360;
    wire _1362;
    wire _1363;
    wire _1367;
    wire _1344;
    wire _6336;
    wire _6337;
    wire _6338;
    wire [1:0] _6341;
    wire _6329;
    wire _6330;
    wire _6331;
    wire _6332;
    wire [1:0] _6334;
    wire [2:0] _6315;
    wire [2:0] _6312;
    wire _6308;
    wire _6306;
    wire _6307;
    wire _6309;
    wire [2:0] _6313;
    wire _6304;
    wire [2:0] _6316;
    wire _6317;
    wire [2:0] _6298;
    wire _6294;
    wire _6292;
    wire _6293;
    wire _6295;
    wire [2:0] _6299;
    wire _6290;
    wire [2:0] _6301;
    wire _6302;
    wire _6318;
    wire _6319;
    wire _6320;
    wire _6286;
    wire _6284;
    wire _6287;
    wire [15:0] _6279;
    wire _6280;
    wire _6277;
    wire _6281;
    wire _6275;
    wire _6273;
    wire _6274;
    wire _6276;
    wire _6282;
    wire _6288;
    wire _6321;
    wire [1:0] _6323;
    wire [1:0] _6325;
    wire [1:0] _6269;
    wire _6263;
    wire [1:0] _6265;
    wire [1:0] _6267;
    wire [1:0] _6270;
    wire _5580;
    wire _5581;
    wire _257;
    reg _5552;
    wire _5593;
    wire _5591;
    wire _5592;
    reg _5594;
    wire _5595;
    wire _5596;
    wire _5588;
    wire _5585;
    wire _5582;
    wire _5583;
    wire _5586;
    wire _5587;
    wire _5589;
    wire _5597;
    wire _5599;
    wire _5601;
    wire _5603;
    wire _5605;
    wire _258;
    reg f_lane1_out;
    wire _1138;
    wire _1139;
    wire _1091;
    wire _1088;
    wire [13:0] _1079;
    wire [15:0] _1080;
    wire [14:0] _1076;
    wire [15:0] _1077;
    wire [15:0] _1081;
    wire [14:0] _1073;
    wire [15:0] _1074;
    wire _1071;
    wire [15:0] _1082;
    reg [15:0] _1085;
    wire _1086;
    wire _1070;
    wire _1087;
    wire _1089;
    wire _1092;
    wire _6255;
    wire _6253;
    wire _6251;
    wire _6252;
    wire _6254;
    wire _6256;
    wire _6249;
    wire _6250;
    wire _6257;
    wire _6258;
    wire _1180;
    wire _1181;
    wire [2:0] _260;
    wire [2:0] _6240;
    wire [2:0] _6241;
    wire [2:0] _6236;
    wire _6232;
    wire _6230;
    wire _6231;
    wire _6233;
    wire [2:0] _6237;
    wire _6228;
    wire [2:0] _6242;
    wire [2:0] _6243;
    wire [2:0] _6222;
    wire [2:0] _6223;
    wire [2:0] _6218;
    wire _5608;
    wire _5606;
    wire _5607;
    wire _5609;
    wire _5611;
    wire _261;
    reg g_last;
    wire _1178;
    wire _1175;
    wire _1179;
    wire _5576;
    wire _5575;
    wire _5574;
    wire _5573;
    wire _5572;
    wire _5571;
    wire _5570;
    wire _5566;
    wire _5565;
    wire _5564;
    wire _5563;
    wire _5562;
    wire _5561;
    wire _5560;
    wire _5559;
    wire [7:0] _5567;
    wire [7:0] _5568;
    wire _5569;
    reg _5577;
    wire _263;
    wire [31:0] _265;
    wire [30:0] _5647;
    wire [31:0] _5649;
    wire _5640;
    wire _5641;
    wire [31:0] _5643;
    wire [30:0] _5637;
    wire [31:0] _5639;
    wire [31:0] _5644;
    wire [5:0] _5633;
    wire _5634;
    wire _5635;
    wire [9:0] _5628;
    wire _5630;
    wire _5631;
    wire _5627;
    wire _5632;
    wire _5636;
    wire [31:0] _5645;
    wire [31:0] _5646;
    wire [31:0] _5650;
    wire [31:0] _5651;
    wire [31:0] _5652;
    wire [31:0] _267;
    wire _5618;
    wire _5619;
    wire [31:0] _5621;
    wire [30:0] _5615;
    wire [31:0] _5617;
    wire [31:0] _5622;
    wire [30:0] _5612;
    wire [31:0] _5614;
    wire [31:0] _5623;
    wire [31:0] _5624;
    wire [31:0] _5625;
    wire [31:0] _5626;
    wire [31:0] _5653;
    wire [31:0] _5654;
    wire [31:0] _5656;
    wire [31:0] _268;
    reg [31:0] g_crc;
    wire _5039;
    wire _5040;
    wire _5578;
    wire _5579;
    wire _6214;
    wire _6212;
    wire _6213;
    wire _6215;
    wire [2:0] _6219;
    wire _6210;
    wire [2:0] _6224;
    wire [2:0] _6225;
    wire _1121;
    wire _1120;
    wire _1119;
    wire _1118;
    wire _1117;
    wire _1116;
    wire _1115;
    wire _4314;
    wire _4307;
    wire _5657;
    wire _4300;
    wire _4301;
    wire _4302;
    wire _5659;
    wire _269;
    reg g_ck_slot;
    wire _4305;
    wire _271;
    wire _4303;
    wire _4304;
    wire _4306;
    wire _4308;
    wire _4312;
    wire _4313;
    wire f_strobe1;
    wire _4336;
    wire _4329;
    wire _5928;
    wire _5690;
    wire _5691;
    wire _272;
    reg _5662;
    wire _5915;
    wire _5913;
    wire _5914;
    wire _5694;
    wire _5692;
    wire _5693;
    wire _5695;
    wire _5697;
    wire _273;
    reg g_last_0;
    wire _905;
    wire _902;
    wire _906;
    wire _5686;
    wire _5685;
    wire _5684;
    wire _5683;
    wire _5682;
    wire _5681;
    wire _5680;
    wire _5676;
    wire _5675;
    wire _5674;
    wire _5673;
    wire _5672;
    wire _5671;
    wire _5670;
    wire _5708;
    wire _5710;
    wire _5712;
    wire _274;
    reg _5498;
    wire [7:0] _5716;
    wire [7:0] _275;
    reg [7:0] _5715;
    wire [7:0] _276;
    wire _4786;
    wire _4787;
    wire [8:0] _4784;
    reg [8:0] _4788;
    wire _4780;
    wire _4781;
    reg [8:0] _4782;
    wire _4774;
    wire _4775;
    reg [8:0] _4776;
    wire _4768;
    wire _4769;
    reg [8:0] _4770;
    wire _4762;
    wire _4763;
    reg [8:0] _4764;
    wire _4756;
    wire _4757;
    reg [8:0] _4758;
    wire _4750;
    wire _4751;
    reg [8:0] _4752;
    wire _4744;
    wire _4745;
    reg [8:0] _4746;
    wire _4738;
    wire _4739;
    reg [8:0] _4740;
    wire _4732;
    wire _4733;
    reg [8:0] _4734;
    wire _4726;
    wire _4727;
    reg [8:0] _4728;
    wire _4720;
    wire _4721;
    reg [8:0] _4722;
    wire _4714;
    wire _4715;
    reg [8:0] _4716;
    wire _4708;
    wire _4709;
    reg [8:0] _4710;
    wire _4702;
    wire _4703;
    reg [8:0] _4704;
    wire _4696;
    wire _4697;
    reg [8:0] _4698;
    wire _4690;
    wire _4691;
    reg [8:0] _4692;
    wire _4684;
    wire _4685;
    reg [8:0] _4686;
    wire _4678;
    wire _4679;
    reg [8:0] _4680;
    wire _4672;
    wire _4673;
    reg [8:0] _4674;
    wire _4666;
    wire _4667;
    reg [8:0] _4668;
    wire _4660;
    wire _4661;
    reg [8:0] _4662;
    wire _4654;
    wire _4655;
    reg [8:0] _4656;
    wire _4648;
    wire _4649;
    reg [8:0] _4650;
    wire _4642;
    wire _4643;
    reg [8:0] _4644;
    wire _4636;
    wire _4637;
    reg [8:0] _4638;
    wire _4630;
    wire _4631;
    reg [8:0] _4632;
    wire _4624;
    wire _4625;
    reg [8:0] _4626;
    wire _4618;
    wire _4619;
    reg [8:0] _4620;
    wire _4612;
    wire _4613;
    reg [8:0] _4614;
    wire _4606;
    wire _4607;
    reg [8:0] _4608;
    wire [4:0] _5718;
    wire [4:0] _5719;
    wire [4:0] _277;
    reg [4:0] _4598;
    wire _4600;
    wire _4601;
    wire _5726;
    wire [7:0] _5727;
    wire [7:0] _5725;
    wire [7:0] _5728;
    wire [7:0] _278;
    reg [7:0] _5724;
    wire [6:0] _5753;
    wire [7:0] _5754;
    wire [6:0] _5751;
    wire [7:0] _5752;
    wire _280;
    wire [7:0] _5755;
    wire [7:0] _5756;
    wire [7:0] _5757;
    wire [7:0] _5758;
    wire [7:0] _5759;
    wire [7:0] _635;
    wire [7:0] _634;
    wire [7:0] _633;
    wire [7:0] _632;
    wire [7:0] _631;
    wire [7:0] _630;
    wire [7:0] _629;
    wire [7:0] _628;
    wire [7:0] _627;
    wire [7:0] _626;
    wire [7:0] _625;
    wire [7:0] _624;
    wire [7:0] _623;
    wire [7:0] _622;
    wire [7:0] _621;
    wire [7:0] _620;
    wire [3:0] _5742;
    wire [3:0] _281;
    reg [3:0] _619;
    reg [7:0] _636;
    wire [7:0] _5746;
    wire [7:0] _282;
    reg [7:0] _5745;
    wire [7:0] _283;
    wire _5553;
    wire _5554;
    wire [7:0] _5555;
    wire [7:0] _5557;
    wire [7:0] _5558;
    wire [7:0] _5747;
    wire [7:0] _5748;
    wire [7:0] _5749;
    wire [7:0] _5750;
    wire [7:0] _5760;
    wire [7:0] _284;
    reg [7:0] g_byte;
    wire [7:0] _5835;
    wire [7:0] _5768;
    wire [7:0] _5766;
    wire [7:0] _5769;
    wire [7:0] _5770;
    wire [7:0] _285;
    reg [7:0] _5765;
    wire _4574;
    wire [7:0] _4576;
    wire _4572;
    wire [7:0] _4573;
    wire [7:0] _4577;
    wire [1:0] _4567;
    wire [7:0] _4569;
    wire [1:0] _4565;
    wire [7:0] _4566;
    wire [7:0] _4570;
    wire [2:0] _4560;
    wire [7:0] _4562;
    wire [2:0] _4558;
    wire [7:0] _4559;
    wire [7:0] _4563;
    wire [3:0] _4553;
    wire [7:0] _4555;
    wire [3:0] _4551;
    wire [7:0] _4552;
    wire [7:0] _4556;
    wire [4:0] _4546;
    wire [7:0] _4548;
    wire [4:0] _4544;
    wire [7:0] _4545;
    wire [7:0] _4549;
    wire [5:0] _4539;
    wire [7:0] _4541;
    wire [5:0] _4537;
    wire [7:0] _4538;
    wire [7:0] _4542;
    wire [6:0] _4532;
    wire [7:0] _4534;
    wire [6:0] _4530;
    wire [7:0] _4531;
    wire [7:0] _4535;
    wire _5774;
    wire _5776;
    wire _5772;
    wire _5778;
    wire _5779;
    wire _286;
    reg f_rx_msb;
    wire [7:0] _4528;
    wire [2:0] _4523;
    wire [2:0] _4524;
    reg [7:0] _4578;
    wire [3:0] _5797;
    wire [3:0] _5796;
    wire [7:0] _5798;
    wire [1:0] _5794;
    wire [5:0] _5793;
    wire [7:0] _5795;
    wire _5791;
    wire [6:0] _5790;
    wire [7:0] _5792;
    reg [7:0] _5799;
    wire [3:0] _5787;
    wire [3:0] _5786;
    wire [7:0] _5788;
    wire [5:0] _5784;
    wire [1:0] _5783;
    wire [7:0] _5785;
    wire [6:0] _5781;
    reg [7:0] _5222;
    wire [3:0] _5205;
    wire [7:0] _5206;
    wire [5:0] _5201;
    wire [7:0] _5202;
    wire [6:0] _5197;
    wire [7:0] _5198;
    wire _288;
    wire [1:0] _5192;
    wire [3:0] _5193;
    wire [7:0] _5194;
    wire [7:0] _5195;
    wire _5191;
    wire [7:0] _5199;
    wire _5190;
    wire [7:0] _5203;
    wire _5189;
    wire [7:0] _5207;
    wire [7:0] _5223;
    wire _5780;
    wire [7:0] _5782;
    reg [7:0] _5789;
    reg [7:0] _5800;
    wire [7:0] _5801;
    wire [7:0] _289;
    reg [7:0] f_rx_sr;
    wire [7:0] _4579;
    reg [7:0] f_eng_d;
    wire _5767;
    wire _5830;
    wire _5761;
    wire _5762;
    wire _5828;
    wire [3:0] _5817;
    wire [1:0] _5215;
    wire [4:0] _291;
    wire [2:0] _5212;
    wire [2:0] _5188;
    wire _5213;
    wire [1:0] _5216;
    wire [4:0] _5186;
    wire [4:0] _5185;
    wire [4:0] _5184;
    wire [4:0] _5183;
    wire [4:0] _5182;
    wire [4:0] _5181;
    wire [4:0] _5180;
    wire [39:0] _293;
    wire [4:0] _5179;
    reg [4:0] _5187;
    wire [1:0] _5208;
    wire _5210;
    wire _5211;
    wire [1:0] _5217;
    reg [4:0] _5814;
    wire [4:0] _5809;
    wire [4:0] _5815;
    wire _5816;
    wire [3:0] _5819;
    wire _5805;
    wire [3:0] _5807;
    wire _5803;
    wire [3:0] _5820;
    wire _5802;
    wire [3:0] _5821;
    wire [3:0] _5822;
    wire [3:0] _294;
    reg [3:0] f_rx_n;
    wire _2566;
    wire _2567;
    wire [2:0] _2557;
    wire [2:0] _2556;
    wire [2:0] _2555;
    wire [2:0] _2554;
    reg [2:0] f_w_rx_pin;
    wire _2559;
    wire _2553;
    wire f_partial;
    wire _2561;
    wire _2568;
    wire [1:0] _2546;
    wire [1:0] _2545;
    wire [1:0] _2544;
    wire [1:0] _2543;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2551;
    wire _2552;
    wire _2569;
    reg f_eng_push;
    wire _2578;
    wire _2575;
    wire _2576;
    wire _2574;
    wire _2577;
    wire _2579;
    wire _5831;
    wire _296;
    reg _5825;
    wire _297;
    wire _5826;
    wire _298;
    wire _5833;
    wire _299;
    reg f_eng_wait;
    wire [7:0] _5834;
    wire [7:0] _5836;
    wire [7:0] _5837;
    wire [7:0] _300;
    wire [7:0] _301;
    wire [8:0] _4587;
    wire [7:0] _303;
    wire _305;
    wire [8:0] _4586;
    wire [8:0] _4588;
    reg [8:0] _4602;
    wire [4:0] _5843;
    wire _5840;
    wire _3074;
    wire _3075;
    wire _3076;
    wire _3077;
    wire _3067;
    wire _3068;
    wire _3069;
    wire _3070;
    wire _3078;
    wire _3028;
    wire [1:0] _3023;
    wire [1:0] _3021;
    wire [1:0] _3020;
    wire [1:0] _3019;
    wire [1:0] _3018;
    reg [1:0] _3022;
    wire [1:0] f_a_tx_op;
    wire _3026;
    wire _3029;
    wire _5838;
    wire _5839;
    wire _306;
    wire _5841;
    wire [4:0] _5844;
    wire [4:0] _307;
    reg [4:0] _4585;
    reg [8:0] _4789;
    wire [7:0] _4790;
    wire _5663;
    wire _5664;
    wire [7:0] _5665;
    wire [7:0] _5667;
    wire [6:0] _5851;
    wire [7:0] _5852;
    wire [6:0] _5849;
    wire [7:0] _5850;
    wire [7:0] _5853;
    wire [7:0] _5854;
    wire [7:0] _5855;
    wire [7:0] _5856;
    wire [7:0] _5857;
    wire [7:0] _5845;
    wire [7:0] _5846;
    wire [7:0] _5847;
    wire [7:0] _5848;
    wire [7:0] _5858;
    wire [7:0] _308;
    reg [7:0] g_byte_0;
    wire [7:0] _5668;
    wire _5669;
    wire [7:0] _5677;
    wire _310;
    wire [7:0] _5678;
    wire _5679;
    reg _5687;
    wire _312;
    wire [31:0] _314;
    wire [30:0] _5894;
    wire [31:0] _5896;
    wire _5887;
    wire _5888;
    wire [31:0] _5890;
    wire [30:0] _5884;
    wire [31:0] _5886;
    wire [31:0] _5891;
    wire [5:0] _5880;
    wire _5881;
    wire _5882;
    wire [9:0] _5875;
    wire _5877;
    wire _5878;
    wire _5874;
    wire _5879;
    wire _5883;
    wire [31:0] _5892;
    wire [31:0] _5893;
    wire [31:0] _5897;
    wire [31:0] _5898;
    wire [31:0] _5899;
    wire [31:0] _316;
    wire _5865;
    wire _5866;
    wire [31:0] _5868;
    wire [30:0] _5862;
    wire [31:0] _5864;
    wire [31:0] _5869;
    wire [30:0] _5859;
    wire [31:0] _5861;
    wire [31:0] _5870;
    wire [31:0] _5871;
    wire [31:0] _5872;
    wire [31:0] _5873;
    wire [31:0] _5900;
    wire [31:0] _5901;
    wire [31:0] _5903;
    wire [31:0] _317;
    reg [31:0] g_crc_0;
    wire _5121;
    wire _5122;
    wire _5688;
    wire _5689;
    reg _5916;
    wire _5917;
    wire _5918;
    wire _848;
    wire _847;
    wire _846;
    wire _845;
    wire _844;
    wire _843;
    wire _842;
    wire _841;
    wire [2:0] _319;
    reg f_samp0;
    wire _835;
    wire _836;
    reg _832;
    wire _833;
    wire _825;
    wire _824;
    wire _823;
    wire _822;
    wire _821;
    wire _820;
    wire _819;
    wire _818;
    wire [2:0] _321;
    reg _826;
    reg _829;
    wire _834;
    wire _323;
    wire _837;
    wire _850;
    wire _1270;
    wire _1267;
    wire _1266;
    wire _1268;
    wire _1271;
    wire _1272;
    wire _1265;
    wire _1273;
    wire _1274;
    wire _5910;
    wire _5907;
    wire _5904;
    wire _5905;
    wire _5908;
    wire _5909;
    wire _5911;
    wire _5919;
    wire _5921;
    wire _5923;
    wire _5925;
    wire _5927;
    wire _324;
    reg f_lane0_out;
    wire _865;
    wire _866;
    wire _859;
    wire _860;
    wire _856;
    wire _326;
    wire _853;
    wire _854;
    wire _855;
    wire _857;
    wire _861;
    wire _862;
    wire _867;
    wire _4322;
    wire _4323;
    wire _4324;
    wire _5930;
    wire _327;
    reg g_ck_slot_0;
    wire _4327;
    wire _329;
    wire _4325;
    wire _4326;
    wire _4328;
    wire _4330;
    wire _4334;
    wire _4335;
    wire f_strobe0;
    wire _5931;
    wire _330;
    wire [6:0] _5945;
    wire [7:0] _5946;
    wire _5940;
    wire _5941;
    wire _5942;
    wire _5936;
    wire _5937;
    wire _5938;
    wire _5943;
    wire _5933;
    wire _5934;
    wire _5944;
    wire _331;
    wire [7:0] _5948;
    wire [7:0] _332;
    reg [7:0] f_strobes;
    wire _1114;
    wire [2:0] _334;
    reg f_samp1;
    wire _1111;
    wire _1112;
    reg _1108;
    wire _1109;
    wire _1101;
    wire _1100;
    wire _1099;
    wire _1098;
    wire _1097;
    wire _1096;
    wire _1095;
    wire _1094;
    wire [2:0] _336;
    reg _1102;
    reg _1105;
    wire _1110;
    wire _338;
    wire _1113;
    wire _1123;
    wire _1398;
    wire _1395;
    wire _1394;
    wire _1396;
    wire _1399;
    wire _1400;
    wire _1393;
    wire _1401;
    wire _1402;
    wire _1391;
    wire _6207;
    wire _5525;
    wire _5526;
    wire _3223;
    wire _3224;
    wire [12:0] _3218;
    wire [11:0] _340;
    wire [12:0] _3217;
    wire [12:0] f_pkt_addr1;
    wire _3220;
    wire _3221;
    wire [11:0] _342;
    wire [11:0] _5961;
    wire [11:0] _5962;
    wire [11:0] _5959;
    wire _5957;
    wire [11:0] _5960;
    wire _3212;
    wire f_pkt_wr1;
    wire _5950;
    wire _5952;
    wire _5954;
    wire _343;
    reg f_pkt_wv1;
    wire _3194;
    wire _3214;
    wire _3189;
    wire f_pkt_push1;
    wire _3215;
    wire f_pkt_acc1;
    wire [11:0] _5963;
    wire [11:0] _5965;
    wire [11:0] _344;
    reg [11:0] _606;
    wire _3216;
    wire _3222;
    wire _3225;
    wire _5522;
    wire _5517;
    wire _3090;
    wire _5973;
    wire _5975;
    wire _345;
    reg _5511;
    wire _5507;
    wire _5508;
    wire _5512;
    wire _5513;
    wire _5518;
    wire _5523;
    wire f_pkt_tx_req1;
    wire _5732;
    wire _5999;
    wire [6:0] _532;
    wire _5979;
    wire [6:0] _347;
    wire _5977;
    wire _5980;
    wire [6:0] _5982;
    wire [6:0] _5983;
    wire [6:0] _348;
    reg [6:0] _534;
    wire [12:0] _3134;
    wire _3247;
    wire _3248;
    wire [12:0] _3242;
    wire [11:0] _350;
    wire [12:0] _3241;
    wire [12:0] f_pkt_addr0;
    wire _3244;
    wire _3245;
    wire [11:0] _352;
    wire [11:0] _5989;
    wire [11:0] _5986;
    wire _5984;
    wire [11:0] _5987;
    wire [11:0] _5990;
    wire [11:0] _5992;
    wire [11:0] _353;
    reg [11:0] _609;
    wire _3240;
    wire _3246;
    wire _3249;
    wire [1:0] _5995;
    wire [1:0] _5997;
    wire [1:0] _354;
    reg [1:0] _3210;
    wire _3236;
    wire f_pkt_wr0;
    wire _3234;
    wire _3238;
    wire _3229;
    wire f_pkt_push0;
    wire _3239;
    wire f_pkt_acc0;
    wire _6001;
    wire _6003;
    wire _355;
    reg f_pkt_wv0;
    wire _5502;
    wire _5503;
    wire _5729;
    wire _5730;
    wire _5731;
    wire f_pkt_g1;
    wire _6004;
    wire _6006;
    wire _6008;
    wire _356;
    reg _5521;
    wire _6200;
    wire _357;
    wire _3051;
    wire _3049;
    wire _3050;
    wire _3052;
    wire _3072;
    wire [2:0] _6016;
    wire [2:0] _6017;
    wire [2:0] _6018;
    wire [2:0] _6019;
    wire [2:0] _6020;
    wire [2:0] _6010;
    wire [2:0] _6011;
    wire [2:0] _6012;
    wire [2:0] _6013;
    wire [2:0] _6014;
    wire [2:0] _6021;
    wire [2:0] _6023;
    wire [2:0] _358;
    reg [2:0] g_bitpos;
    wire _3046;
    wire [7:0] _6039;
    wire [7:0] _6040;
    wire [7:0] _359;
    reg [7:0] g_lim;
    wire [15:0] _1356;
    wire [15:0] _361;
    wire [3:0] _6031;
    wire [3:0] _363;
    wire _6032;
    wire [3:0] _6033;
    wire [7:0] _6035;
    wire [5:0] _365;
    wire [7:0] _6029;
    wire [7:0] _6036;
    wire [15:0] _6037;
    wire _6038;
    wire _6061;
    wire [5:0] _367;
    wire [5:0] _6047;
    wire _6048;
    wire [9:0] _6043;
    wire _6045;
    wire _6041;
    wire _369;
    wire _6042;
    wire _6046;
    wire _6049;
    wire _6051;
    wire _6052;
    wire _6053;
    wire _6054;
    wire _6055;
    wire _6057;
    wire _6059;
    wire _370;
    reg g_len_cap;
    wire _6062;
    wire _6064;
    wire _371;
    reg g_len_known;
    wire [15:0] _1357;
    wire [15:0] _6189;
    wire [15:0] _6190;
    wire [15:0] _6191;
    wire [15:0] _6192;
    wire [15:0] _6183;
    wire [15:0] _6184;
    wire [15:0] _6185;
    wire [5:0] _373;
    wire [5:0] _6174;
    wire _5033;
    wire _375;
    wire _6163;
    wire [15:0] _377;
    wire [15:0] _379;
    wire _6066;
    wire _6067;
    wire _6068;
    wire _6070;
    wire _380;
    reg g_prev;
    wire _1172;
    wire _6072;
    wire _6073;
    wire _381;
    reg _1168;
    wire _1164;
    wire _1042;
    wire [17:0] _1037;
    wire [18:0] _1033;
    wire [18:0] _1031;
    reg [18:0] _1034;
    wire _1035;
    wire _1036;
    wire [18:0] _1038;
    wire [17:0] _1029;
    wire _1027;
    wire _1028;
    wire [18:0] _1030;
    wire _1039;
    wire [17:0] _1024;
    wire _1019;
    wire _1018;
    wire _1020;
    wire [16:0] _1014;
    wire _1007;
    wire [1:0] _1008;
    wire [3:0] _1009;
    wire [7:0] _1010;
    wire [15:0] _1011;
    wire [16:0] _1012;
    wire [16:0] _1005;
    wire [16:0] _1013;
    wire _998;
    wire _6142;
    wire _6139;
    wire _6140;
    wire _6141;
    wire _1065;
    wire _1066;
    wire [15:0] _1004;
    wire [15:0] _6124;
    wire [15:0] _6125;
    wire [15:0] _6126;
    wire [15:0] _6128;
    wire [15:0] _6129;
    wire [15:0] _6131;
    wire _6107;
    wire [16:0] _6099;
    reg [16:0] _6102;
    wire [16:0] _6094;
    wire [16:0] _6093;
    wire [16:0] _6095;
    reg [16:0] _6098;
    wire [7:0] _383;
    wire [8:0] _6111;
    wire [7:0] _6113;
    wire [7:0] _6114;
    wire [7:0] _6115;
    wire [7:0] _6117;
    wire [7:0] _384;
    reg [7:0] _6082;
    wire [8:0] _6110;
    wire [8:0] _6112;
    wire _6118;
    wire _6119;
    wire _6120;
    wire _6122;
    wire _385;
    reg g_extra;
    wire [16:0] _6103;
    wire [16:0] _6089;
    wire _6104;
    wire _1068;
    wire _1069;
    wire _6087;
    wire _1062;
    wire _1061;
    wire _1063;
    wire _6086;
    wire _6088;
    wire _6105;
    wire _960;
    wire _961;
    wire _962;
    wire _6108;
    wire _6084;
    wire _6083;
    wire _6085;
    wire _6109;
    wire [15:0] _6133;
    wire _6078;
    wire _6075;
    wire _6074;
    wire _6076;
    wire _6077;
    wire _6079;
    wire [15:0] _6134;
    wire [15:0] _6136;
    wire [15:0] _386;
    reg [15:0] g_ph;
    wire _1064;
    wire _992;
    wire _991;
    wire _990;
    wire _989;
    wire _988;
    wire _987;
    wire _986;
    wire _985;
    reg _993;
    reg _996;
    wire _997;
    wire _1016;
    wire _1017;
    wire _1067;
    wire [17:0] _1058;
    wire _1056;
    wire _1057;
    wire [18:0] _1059;
    wire [17:0] _1054;
    wire [14:0] _1045;
    wire [15:0] _1046;
    reg [15:0] _1049;
    wire [18:0] _1051;
    wire _1052;
    wire _1053;
    wire [18:0] _1055;
    wire _1060;
    wire _6137;
    wire _6138;
    wire _6143;
    wire _6144;
    wire _6146;
    wire _387;
    reg g_hoff;
    wire _999;
    wire [16:0] _1015;
    wire [18:0] _1021;
    wire _1022;
    wire _1023;
    wire [18:0] _1025;
    wire [17:0] _980;
    wire [18:0] _973;
    wire [15:0] _389;
    wire [14:0] _969;
    wire [18:0] _971;
    wire [18:0] _974;
    reg [18:0] _977;
    wire _978;
    wire _979;
    wire [18:0] _981;
    wire _1026;
    wire _1040;
    wire _965;
    wire _966;
    wire _963;
    wire _967;
    wire _1041;
    wire _1043;
    wire _6071;
    wire _6148;
    wire _6150;
    wire _6152;
    wire _390;
    reg _1162;
    wire _1158;
    wire _1159;
    wire _1163;
    wire _1165;
    wire _1169;
    wire _1157;
    wire _1173;
    wire [15:0] _6153;
    wire [15:0] _6154;
    wire [15:0] _6155;
    wire [15:0] _6157;
    wire [15:0] _391;
    reg [15:0] g_sr;
    wire [14:0] _5008;
    wire [15:0] _5009;
    wire [15:0] _5010;
    wire [15:0] _5011;
    wire _5013;
    wire _393;
    wire _5003;
    wire _5004;
    wire _5014;
    wire _6159;
    wire _6160;
    wire _6161;
    wire _6162;
    wire _6164;
    wire _394;
    reg g_hunt;
    wire _5031;
    wire _5030;
    wire _5032;
    wire _5034;
    wire _5035;
    wire [5:0] _6175;
    wire _1339;
    wire [5:0] _6176;
    wire [5:0] _6177;
    wire [5:0] _6168;
    wire [5:0] _6169;
    wire [5:0] _6170;
    wire [5:0] _6171;
    wire [5:0] _6172;
    wire [5:0] _6178;
    wire [5:0] _6179;
    wire [5:0] _6181;
    wire [5:0] _395;
    reg [5:0] g_left;
    wire _1409;
    wire _1410;
    wire _1404;
    wire _1411;
    wire [15:0] _6186;
    wire [15:0] _6187;
    wire [15:0] _6193;
    wire [15:0] _6195;
    wire [15:0] _396;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3043;
    wire _3044;
    wire _3047;
    wire _3071;
    wire _3073;
    wire _6196;
    wire _6197;
    wire _6198;
    wire _6202;
    wire _5956;
    wire _6204;
    wire _5969;
    wire _5967;
    wire _5970;
    wire _5971;
    wire _6206;
    wire _397;
    reg _5516;
    wire _6208;
    wire _398;
    wire _1386;
    wire _400;
    wire _1387;
    wire _959;
    wire _1388;
    wire _1389;
    wire _1390;
    wire _1392;
    wire _1403;
    wire [2:0] _6226;
    wire [2:0] _6244;
    wire [2:0] _6246;
    wire [2:0] _401;
    reg [2:0] g_run;
    wire _1154;
    wire [1:0] _403;
    wire _1149;
    wire _1150;
    wire _1155;
    wire _1182;
    wire _6259;
    wire _6248;
    wire _6260;
    wire _6262;
    wire _404;
    reg g_slip;
    wire _950;
    wire _947;
    reg _944;
    wire _937;
    wire _936;
    wire _935;
    wire _934;
    wire _933;
    wire _932;
    wire _931;
    wire _930;
    wire [2:0] _406;
    reg _938;
    reg _941;
    wire _945;
    wire _946;
    wire _948;
    wire _951;
    wire _952;
    wire _956;
    wire _957;
    wire _1093;
    wire _408;
    wire _928;
    wire _929;
    wire _1124;
    wire [1:0] _410;
    wire _1132;
    wire _1133;
    wire _412;
    wire _1129;
    wire _414;
    wire _416;
    wire _1126;
    wire _1127;
    wire _1128;
    wire _1130;
    wire _1134;
    wire _1135;
    wire _1140;
    wire [1:0] _6272;
    wire [1:0] _6326;
    wire _1382;
    wire [1:0] _6328;
    wire _6166;
    wire [1:0] _6335;
    wire _921;
    wire [1:0] _6342;
    wire _918;
    wire _919;
    wire [1:0] _6344;
    wire [1:0] _417;
    reg [1:0] g_mode;
    wire _926;
    wire _927;
    wire _1125;
    wire _1340;
    wire _1345;
    wire _1359;
    wire _1368;
    wire g_rx_push;
    wire _1377;
    reg g_push_r;
    wire _1429;
    wire _1432;
    wire _5720;
    wire _5721;
    wire _6346;
    wire _6349;
    wire _418;
    reg _1338;
    wire _1435;
    wire _1434;
    wire _1436;
    wire _1302;
    wire _1303;
    wire _1296;
    wire [2:0] _1290;
    wire _1285;
    wire g_tx_bit_0;
    wire _1286;
    wire _1287;
    wire _1288;
    wire [2:0] _1291;
    wire _1293;
    wire _1294;
    wire _1256;
    wire _1255;
    wire _1257;
    wire _1295;
    wire _1297;
    reg _1300;
    wire _1247;
    wire _1248;
    wire _1245;
    wire g_rx_push_0;
    wire _1249;
    reg g_push_r_0;
    wire _1301;
    wire _1304;
    wire _5277;
    wire _420;
    wire _5278;
    wire _421;
    wire _4593;
    wire _4595;
    wire _6350;
    wire [5:0] _6356;
    reg [5:0] _6359;
    wire [5:0] _422;
    wire f_tx_empty;
    wire _3038;
    wire _3039;
    wire _3041;
    wire _3065;
    wire [2:0] _6367;
    wire [5:0] _1236;
    wire _1237;
    wire _1238;
    wire [9:0] _1232;
    wire _1234;
    wire _1235;
    wire _1239;
    wire _1240;
    wire [2:0] _6368;
    wire [2:0] _6369;
    wire [2:0] _6370;
    wire [2:0] _6371;
    wire [2:0] _6361;
    wire [2:0] _6362;
    wire [2:0] _6363;
    wire [2:0] _6364;
    wire [2:0] _6365;
    wire [2:0] _6372;
    wire [2:0] _6374;
    wire [2:0] _423;
    reg [2:0] g_bitpos_0;
    wire _3035;
    wire [7:0] _6390;
    wire [7:0] _6391;
    wire [7:0] _424;
    reg [7:0] g_lim_0;
    wire [15:0] _1228;
    wire [15:0] _426;
    wire [3:0] _6382;
    wire [3:0] _428;
    wire _6383;
    wire [3:0] _6384;
    wire [7:0] _6386;
    wire [5:0] _430;
    wire [7:0] _6380;
    wire [7:0] _6387;
    wire [15:0] _6388;
    wire _6389;
    wire _6412;
    wire [5:0] _432;
    wire [5:0] _6398;
    wire _6399;
    wire [9:0] _6394;
    wire _6396;
    wire _6392;
    wire _434;
    wire _6393;
    wire _6397;
    wire _6400;
    wire _6402;
    wire _6403;
    wire _6404;
    wire _6405;
    wire _6406;
    wire _6408;
    wire _6410;
    wire _435;
    reg g_len_cap_0;
    wire _6413;
    wire _6415;
    wire _436;
    reg g_len_known_0;
    wire [15:0] _1229;
    wire [15:0] _6540;
    wire _1216;
    wire _1212;
    wire _1217;
    wire _1231;
    wire [15:0] _6541;
    wire [15:0] _6542;
    wire [15:0] _6543;
    wire [15:0] _6534;
    wire [15:0] _6535;
    wire [15:0] _6536;
    wire [5:0] _438;
    wire [5:0] _6525;
    wire _5115;
    wire _440;
    wire _6514;
    wire [15:0] _442;
    wire [15:0] _444;
    wire _6417;
    wire _6418;
    wire _6419;
    wire _6421;
    wire _445;
    reg g_prev_0;
    wire _899;
    wire _6423;
    wire _6424;
    wire _446;
    reg _895;
    wire _891;
    wire _766;
    wire [17:0] _761;
    wire [18:0] _755;
    reg [18:0] _758;
    wire _759;
    wire _760;
    wire [18:0] _762;
    wire [17:0] _753;
    wire _751;
    wire _752;
    wire [18:0] _754;
    wire _763;
    wire [17:0] _748;
    wire _743;
    wire _742;
    wire _744;
    wire [16:0] _738;
    wire _731;
    wire [1:0] _732;
    wire [3:0] _733;
    wire [7:0] _734;
    wire [15:0] _735;
    wire [16:0] _736;
    wire [16:0] _729;
    wire [16:0] _737;
    wire _722;
    wire _6493;
    wire _6490;
    wire _6491;
    wire _6492;
    wire _789;
    wire _790;
    wire [15:0] _728;
    wire [15:0] _6475;
    wire [15:0] _6476;
    wire [15:0] _6477;
    wire [15:0] _6479;
    wire [15:0] _6480;
    wire [15:0] _6482;
    wire _6458;
    wire [16:0] _6450;
    reg [16:0] _6453;
    wire [16:0] _6444;
    wire [16:0] _6446;
    reg [16:0] _6449;
    wire [7:0] _448;
    wire [8:0] _6462;
    wire [7:0] _6464;
    wire [7:0] _6465;
    wire [7:0] _6466;
    wire [7:0] _6468;
    wire [7:0] _449;
    reg [7:0] _6433;
    wire [8:0] _6461;
    wire [8:0] _6463;
    wire _6469;
    wire _6470;
    wire _6471;
    wire _6473;
    wire _450;
    reg g_extra_0;
    wire [16:0] _6454;
    wire [16:0] _6440;
    wire _6455;
    wire _792;
    wire _793;
    wire _6438;
    wire _786;
    wire _785;
    wire _787;
    wire _6437;
    wire _6439;
    wire _6456;
    wire _681;
    wire _682;
    wire _683;
    wire _6459;
    wire _6435;
    wire _6434;
    wire _6436;
    wire _6460;
    wire [15:0] _6484;
    wire _6429;
    wire _6426;
    wire _6425;
    wire _6427;
    wire _6428;
    wire _6430;
    wire [15:0] _6485;
    wire [15:0] _6487;
    wire [15:0] _451;
    reg [15:0] g_ph_0;
    wire _788;
    wire _716;
    wire _715;
    wire _714;
    wire _713;
    wire _712;
    wire _711;
    wire _710;
    wire [7:0] _453;
    reg [7:0] _708;
    wire _709;
    reg _717;
    reg _720;
    wire _721;
    wire _740;
    wire _741;
    wire _791;
    wire [17:0] _782;
    wire _780;
    wire _781;
    wire [18:0] _783;
    wire [17:0] _778;
    wire [14:0] _769;
    wire [15:0] _770;
    reg [15:0] _773;
    wire gnd;
    wire [18:0] _775;
    wire _776;
    wire _777;
    wire [18:0] _779;
    wire _784;
    wire _6488;
    wire _6489;
    wire _6494;
    wire _6495;
    wire _6497;
    wire _454;
    reg g_hoff_0;
    wire _723;
    wire [16:0] _739;
    wire [18:0] _745;
    wire _746;
    wire _747;
    wire [18:0] _749;
    wire [17:0] _701;
    wire [18:0] _694;
    wire [15:0] _456;
    wire [14:0] _690;
    wire [18:0] _692;
    wire [18:0] _695;
    reg [18:0] _698;
    wire _699;
    wire _700;
    wire [18:0] _702;
    wire _750;
    wire _764;
    wire _686;
    wire _687;
    wire _684;
    wire _688;
    wire _765;
    wire _767;
    wire _6422;
    wire _6499;
    wire _6501;
    wire _6503;
    wire _457;
    reg _889;
    wire _885;
    wire _886;
    wire _890;
    wire _892;
    wire _896;
    wire _884;
    wire _900;
    wire [15:0] _6504;
    wire [15:0] _6505;
    wire [15:0] _6506;
    wire [15:0] _6508;
    wire [15:0] _458;
    reg [15:0] g_sr_0;
    wire [14:0] _5093;
    wire [15:0] _5094;
    wire [15:0] _5095;
    wire [15:0] _5096;
    wire _5098;
    wire _460;
    wire _5088;
    wire _5089;
    wire _5099;
    wire _6510;
    wire _6511;
    wire _6512;
    wire _6513;
    wire _6515;
    wire _461;
    reg g_hunt_0;
    wire _5113;
    wire _5112;
    wire _5114;
    wire _5116;
    wire _5117;
    wire [5:0] _6526;
    wire _1211;
    wire [5:0] _6527;
    wire [5:0] _6528;
    wire [5:0] _6519;
    wire [5:0] _6520;
    wire [5:0] _6521;
    wire [5:0] _6522;
    wire [5:0] _6523;
    wire [5:0] _6529;
    wire [5:0] _6530;
    wire [5:0] _6532;
    wire [5:0] _462;
    reg [5:0] g_left_0;
    wire _1281;
    wire _1282;
    wire _1276;
    wire _1283;
    wire [15:0] _6537;
    wire [15:0] _6538;
    wire [15:0] _6544;
    wire [15:0] _6546;
    wire [15:0] _463;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3032;
    wire _3033;
    wire _3036;
    wire _3064;
    wire _3066;
    wire _6547;
    wire _6548;
    wire _6549;
    wire _6553;
    wire _6555;
    wire _6557;
    wire _464;
    reg _5493;
    wire _6559;
    wire _465;
    wire _1258;
    wire _1259;
    wire _1260;
    wire _1261;
    wire _1262;
    wire _1264;
    wire _1275;
    wire [2:0] _6577;
    wire [2:0] _6595;
    wire [2:0] _6597;
    wire [2:0] _466;
    reg [2:0] g_run_0;
    wire _881;
    wire [1:0] _468;
    wire _876;
    wire _877;
    wire _882;
    wire _909;
    wire _6610;
    wire _6599;
    wire _6611;
    wire _6613;
    wire _469;
    reg g_slip_0;
    wire [1:0] _471;
    wire _671;
    wire _668;
    reg _665;
    wire _658;
    wire _657;
    wire _656;
    wire _655;
    wire _654;
    wire _653;
    wire _652;
    wire _651;
    wire [2:0] _473;
    reg _659;
    reg _662;
    wire _666;
    wire _667;
    wire _669;
    wire _672;
    wire _673;
    wire _677;
    wire _678;
    wire _817;
    wire _475;
    wire _649;
    wire _477;
    wire _650;
    wire _851;
    wire _647;
    wire _648;
    wire _852;
    wire [1:0] _6677;
    wire _1254;
    wire [1:0] _6679;
    wire _6517;
    wire [1:0] _6686;
    wire _642;
    wire [1:0] _6693;
    wire _639;
    wire _640;
    wire [1:0] _6695;
    wire [1:0] _478;
    reg [1:0] g_mode_0;
    wire _680;
    wire _3091;
    wire _5705;
    wire _6701;
    wire _5701;
    wire [2:0] _4263;
    wire [2:0] _4262;
    wire [2:0] _4261;
    wire [2:0] _4260;
    reg [2:0] f_w_tx_pin;
    wire _4256;
    wire _4255;
    wire _4254;
    wire _4253;
    reg _4257;
    wire _6696;
    wire _6697;
    wire [2:0] _6699;
    wire [2:0] f_lane_cmd;
    wire _5699;
    wire _5702;
    wire _5703;
    wire _6703;
    wire _480;
    reg _5488;
    wire _482;
    wire _5484;
    wire _484;
    wire _5485;
    wire _5489;
    wire _5490;
    wire _5495;
    wire _5500;
    wire f_pkt_tx_req0;
    wire _5706;
    wire _5482;
    wire _3201;
    wire _3205;
    wire _5481;
    wire _5483;
    wire f_pkt_g0;
    wire _6704;
    wire _6706;
    wire _6708;
    wire _486;
    wire f_spec_we;
    wire _6710;
    wire _487;
    reg _3197;
    wire f_rmw_go;
    wire [11:0] _5741;
    wire [7:0] _6711;
    wire _3203;
    wire _489;
    wire _3202;
    wire f_store_we;
    wire [7:0] _6712;
    wire [7:0] _6714;
    wire _3199;
    wire f_fetch_rd;
    wire [7:0] _6717;
    wire [127:0] _6803;
    reg [127:0] _6810;
    wire [127:0] _490;
    wire _6813;
    wire [127:0] _6814;
    wire _6811;
    wire [127:0] _6815;
    wire [127:0] _491;
    reg [127:0] _1490;
    wire [7:0] _1544;
    wire _1542;
    wire _1543;
    wire [7:0] _1546;
    wire _1547;
    wire [2:0] _1601;
    wire _1635;
    wire [2:0] _1636;
    wire _1705;
    wire [2:0] _1706;
    wire _1845;
    wire [2:0] _1846;
    reg [2:0] f_adjage0;
    reg [2:0] _5359;
    wire [2:0] _5361;
    wire [15:0] _6841;
    wire _6837;
    wire [15:0] _6838;
    wire [15:0] _6834;
    wire _6830;
    wire _6831;
    wire [8:0] _1587;
    wire _1588;
    wire [5:0] _1585;
    wire [5:0] _1584;
    wire _1586;
    wire [8:0] _6816;
    wire [8:0] _6817;
    wire [8:0] _6819;
    wire [8:0] _492;
    reg [8:0] _1580;
    wire [2:0] _1581;
    wire _1583;
    reg f_tick;
    wire _6832;
    wire [15:0] _6835;
    wire [2:0] _6821;
    wire [2:0] _6822;
    wire [2:0] _6824;
    wire [2:0] _493;
    reg [2:0] f_ent_rst;
    wire _6827;
    wire [1:0] _1557;
    wire _1559;
    wire _1560;
    wire _1554;
    wire _495;
    wire _1552;
    wire _1555;
    wire f_pre_fix;
    wire _6828;
    wire [15:0] _6839;
    wire _6825;
    wire _6826;
    wire [15:0] _6842;
    wire [15:0] _6844;
    wire [15:0] _496;
    reg [15:0] _1525;
    wire [1:0] _2076;
    reg [15:0] _2077;
    wire _2079;
    wire _2161;
    wire [1:0] _1508;
    wire [3:0] _1509;
    wire [7:0] _1510;
    wire [111:0] _2044;
    wire [7:0] f_chgmask3;
    wire [111:0] _2038;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6850;
    wire [7:0] _6851;
    wire [7:0] _6852;
    wire [7:0] f_watch;
    wire [7:0] _6847;
    wire [7:0] _6848;
    wire [7:0] _6853;
    wire _498;
    wire _6845;
    wire [7:0] _6854;
    reg [7:0] _6857;
    wire [7:0] f_kept;
    wire [7:0] _1511;
    reg [7:0] _566;
    wire [7:0] f_chg_now;
    wire _6859;
    wire [7:0] _6861;
    wire _6858;
    wire [7:0] _6862;
    wire [7:0] _6864;
    wire [7:0] _500;
    reg [7:0] f_changed;
    wire [7:0] _1507;
    wire [7:0] f_changed_all;
    wire [7:0] _2070;
    wire _2072;
    wire _2073;
    wire [7:0] f_chgmask1;
    wire _2069;
    wire _2074;
    wire [7:0] _2063;
    wire [7:0] _2061;
    wire vdd;
    wire _502;
    wire _504;
    wire [7:0] _506;
    reg [7:0] _560;
    reg [7:0] f_pins_s;
    wire [7:0] _2062;
    wire [7:0] _2064;
    wire _2066;
    wire [111:0] _2032;
    wire f_valid1;
    wire _2067;
    wire _2075;
    wire _2162;
    wire _2172;
    wire _2211;
    wire _2212;
    wire _2216;
    wire f_fire1;
    wire [1:0] _2540;
    wire [1:0] f_winner;
    reg [2:0] _5337;
    wire [2:0] f_a_rst;
    wire _6865;
    wire _1475;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6866;
    wire [15:0] _6882;
    wire [15:0] _6884;
    wire [15:0] _507;
    reg [15:0] f_clk0;
    wire [1:0] _2813;
    reg [15:0] _2814;
    wire [15:0] _2812;
    wire _2815;
    wire [63:0] _1556;
    wire _2810;
    wire _2808;
    wire _2809;
    wire _2811;
    wire _2816;
    wire _2821;
    wire _2829;
    wire f_viol_now;
    wire [2:0] _6890;
    wire [2:0] _6893;
    wire _6886;
    wire [2:0] _6894;
    wire _6885;
    wire [2:0] _6897;
    wire [2:0] _6899;
    wire [2:0] _508;
    reg [2:0] f_beat;
    wire _6902;
    wire [127:0] _6903;
    wire _6900;
    wire [127:0] _6904;
    wire [127:0] _509;
    reg [127:0] _1481;
    wire [511:0] f_rec;
    wire [111:0] _1492;
    wire f_valid0;
    wire _1500;
    wire _1518;
    wire _1876;
    wire _1970;
    wire _2017;
    wire f_in_eval;
    wire _2018;
    wire _2027;
    wire f_fire0;
    wire _2218;
    wire _2376;
    wire _2534;
    wire [1:0] _6923;
    wire _6908;
    wire [1:0] _6910;
    wire _6906;
    wire [1:0] _6924;
    wire _6905;
    wire [1:0] _6927;
    wire _511;
    wire [1:0] _6929;
    wire [1:0] _6931;
    wire [1:0] _512;
    reg [1:0] _548;
    wire _550;
    wire _514;
    wire _4344;
    wire _4346;
    wire _6933;
    wire _6943;
    wire _515;
    reg f_sweeping;
    wire _6956;
    wire _516;
    reg f_image_valid;
    wire _518;
    wire _529;
    wire _539;
    wire _542;
    wire [7:0] _6989;
    wire [7:0] _519;
    reg [7:0] f_pout;
    wire _2650;
    wire [23:0] _521;
    wire [2:0] _2646;
    reg _2657;
    wire [7:0] _523;
    wire _2645;
    wire _2667;
    wire [7:0] _2752;
    wire [7:0] _6991;
    assign _588 = 1'b0;
    assign _590 = 1'b1;
    assign _591 = tr_full ? _590 : _589;
    assign _592 = _586 ? _591 : _589;
    assign _594 = _542 ? _588 : _592;
    assign _1 = _594;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _589 <= _588;
        else
            _589 <= _1;
    end
    assign _610 = { _606,
                    _609 };
    assign _615 = 8'b00000000;
    assign _637 = _613 ? _636 : _616;
    assign _9 = _637;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _616 <= _615;
        else
            _616 <= _9;
    end
    assign _869 = 3'b000;
    assign _910 = 3'b001;
    assign _911 = _909 ? _910 : _874;
    assign _872 = 3'b100;
    assign _871 = 3'b010;
    assign _873 = f_lane0_out ? _872 : _871;
    assign _874 = _867 ? _873 : _870;
    assign _912 = _852 ? _911 : _874;
    assign _914 = _642 ? _869 : _912;
    assign _916 = _640 ? _869 : _914;
    assign _12 = _916;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _870 <= _869;
        else
            _870 <= _12;
    end
    assign _1209 = { _686,
                     _1202,
                     _1205,
                     _1208,
                     gnd,
                     _870 };
    assign _1184 = _1182 ? _910 : _1147;
    assign _1146 = f_lane1_out ? _872 : _871;
    assign _1147 = _1140 ? _1146 : _1143;
    assign _1185 = _1125 ? _1184 : _1147;
    assign _1187 = _921 ? _869 : _1185;
    assign _1189 = _919 ? _869 : _1187;
    assign _13 = _1189;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1143 <= _869;
        else
            _1143 <= _13;
    end
    assign _1199 = { _965,
                     _1192,
                     _1195,
                     _1198,
                     gnd,
                     _1143 };
    assign _1210 = { _1199,
                     _1209 };
    assign _1331 = 8'b00000001;
    assign _1332 = _1326 + _1331;
    assign _1327 = 8'b11111111;
    assign _1328 = _1326 == _1327;
    assign _1329 = ~ _1328;
    assign _1320 = ~ g_rx_push_0;
    assign _1317 = _1291 == _869;
    assign _1318 = ~ _1317;
    assign _1314 = _647 | _686;
    assign _1311 = ~ _1254;
    assign _1312 = _640 & _1311;
    assign _1313 = _1312 & _482;
    assign _1315 = _1313 & _1314;
    assign _1319 = _1315 & _1318;
    assign _1321 = _1319 & _1320;
    assign _1310 = _1304 & _1309;
    assign _1322 = _1310 | _1321;
    assign _1323 = _1322 | _50;
    assign _1330 = _1323 & _1329;
    assign _1333 = _1330 ? _1332 : _1326;
    assign _1335 = _20 ? _615 : _1333;
    assign _15 = _1335;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1326 <= _615;
        else
            _1326 <= _15;
    end
    assign _1462 = _1456 + _1331;
    assign _1458 = _1456 == _1327;
    assign _1459 = ~ _1458;
    assign _1450 = ~ g_rx_push;
    assign _1447 = _1419 == _869;
    assign _1448 = ~ _1447;
    assign _1444 = _926 | _965;
    assign _1441 = ~ _1382;
    assign _1442 = _919 & _1441;
    assign _1443 = _1442 & _416;
    assign _1445 = _1443 & _1444;
    assign _1449 = _1445 & _1448;
    assign _1451 = _1449 & _1450;
    assign _1309 = _420 ? _1308 : _1306;
    assign _1439 = _1436 & _1309;
    assign _1440 = _1438 | _1439;
    assign _1452 = _1440 | _1451;
    assign _1453 = _1452 | _49;
    assign _1460 = _1453 & _1459;
    assign _1463 = _1460 ? _1462 : _1456;
    assign _1465 = _20 ? _615 : _1463;
    assign _16 = _1465;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1456 <= _615;
        else
            _1456 <= _16;
    end
    assign _2592 = _2586 + _1331;
    assign _2588 = _2586 == _1327;
    assign _2589 = ~ _2588;
    assign _2582 = _2579 & _1306;
    assign _2583 = _2581 | _2582;
    assign _2590 = _2583 & _2589;
    assign _2593 = _2590 ? _2592 : _2586;
    assign _2595 = _20 ? _615 : _2593;
    assign _17 = _2595;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2586 <= _615;
        else
            _2586 <= _17;
    end
    assign _2607 = _2601 + _1331;
    assign _2603 = _2601 == _1327;
    assign _2604 = ~ _2603;
    assign _2605 = _2598 & _2604;
    assign _2608 = _2605 ? _2607 : _2601;
    assign _2610 = _20 ? _615 : _2608;
    assign _18 = _2610;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2601 <= _615;
        else
            _2601 <= _18;
    end
    assign _2640 = _2634 + _1331;
    assign _2636 = _2634 == _1327;
    assign _2637 = ~ _2636;
    assign _2631 = _2627 | _2630;
    assign _2638 = _2631 & _2637;
    assign _2641 = _2638 ? _2640 : _2634;
    assign _20 = host_drop_clear;
    assign _2643 = _20 ? _615 : _2641;
    assign _21 = _2643;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2634 <= _615;
        else
            _2634 <= _21;
    end
    assign _2644 = { _2634,
                     _2601,
                     _2586,
                     _1456,
                     _1326 };
    assign _2754 = 4'b0000;
    assign _2794 = f_poe == _615;
    assign _2795 = ~ _2794;
    assign _2791 = 2'b01;
    assign _2792 = _1973 == _2791;
    assign _2796 = _2792 & _2795;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2786 <= _615;
        else
            _2786 <= _140;
    end
    assign _2777 = _140 & _23;
    assign _2778 = ~ _2777;
    assign _2779 = f_poe & _2778;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2782 <= _615;
        else
            _2782 <= _2779;
    end
    assign _2769 = ~ _140;
    assign _23 = _2752;
    assign _2770 = _23 & _2769;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2773 <= _615;
        else
            _2773 <= _2770;
    end
    assign _2783 = _2773 & _2782;
    assign _2787 = _2783 & _2786;
    assign _2789 = _2787 == _615;
    assign _2790 = ~ _2789;
    assign _2766 = _872 < f_beat;
    assign _2767 = f_in_fetch & _2766;
    assign _2763 = 2'b11;
    assign _2764 = _548 == _2763;
    assign _2768 = _2764 | _2767;
    assign _2760 = f_rx_used < f_rx_rc;
    assign _2758 = 6'b100000;
    assign _2759 = _2758 < f_rx_used;
    assign _2761 = _2759 | _2760;
    assign _2757 = _2758 < _422;
    assign _2762 = _2757 | _2761;
    assign f_trip_now = { _2762,
                          _2768,
                          _2790,
                          _2796 };
    assign _2798 = trip_r | f_trip_now;
    assign _2800 = _42 ? _2754 : _2798;
    assign _24 = _2800;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            trip_r <= _2754;
        else
            trip_r <= _24;
    end
    assign _2836 = 32'b00000000000000000000000000000000;
    assign _3012 = 32'b00000000010000000000000000000111;
    assign _3010 = _3006[31:31];
    assign _3013 = _3010 ? _3012 : _2836;
    assign _3002 = _2998[31:31];
    assign _3005 = _3002 ? _3012 : _2836;
    assign _2994 = _2990[31:31];
    assign _2997 = _2994 ? _3012 : _2836;
    assign _2986 = _2982[31:31];
    assign _2989 = _2986 ? _3012 : _2836;
    assign _2978 = _2974[31:31];
    assign _2981 = _2978 ? _3012 : _2836;
    assign _2970 = _2966[31:31];
    assign _2973 = _2970 ? _3012 : _2836;
    assign _2962 = _2958[31:31];
    assign _2965 = _2962 ? _3012 : _2836;
    assign _2954 = _2950[31:31];
    assign _2957 = _2954 ? _3012 : _2836;
    assign _2946 = _2942[31:31];
    assign _2949 = _2946 ? _3012 : _2836;
    assign _2938 = _2934[31:31];
    assign _2941 = _2938 ? _3012 : _2836;
    assign _2930 = _2926[31:31];
    assign _2933 = _2930 ? _3012 : _2836;
    assign _2922 = _2918[31:31];
    assign _2925 = _2922 ? _3012 : _2836;
    assign _2914 = _2910[31:31];
    assign _2917 = _2914 ? _3012 : _2836;
    assign _2906 = _2902[31:31];
    assign _2909 = _2906 ? _3012 : _2836;
    assign _2898 = _2894[31:31];
    assign _2901 = _2898 ? _3012 : _2836;
    assign _2890 = _2886[31:31];
    assign _2893 = _2890 ? _3012 : _2836;
    assign _2882 = _2878[31:31];
    assign _2885 = _2882 ? _3012 : _2836;
    assign _2874 = _2870[31:31];
    assign _2877 = _2874 ? _3012 : _2836;
    assign _2866 = _2862[31:31];
    assign _2869 = _2866 ? _3012 : _2836;
    assign _2858 = _2854[31:31];
    assign _2861 = _2858 ? _3012 : _2836;
    assign _2852 = 12'b000000000000;
    assign _2850 = _115[7:0];
    assign _2849 = _115[15:10];
    assign _2847 = { _2807,
                     _2807 };
    assign _2848 = _2846 & _2847;
    assign _2851 = { _2807,
                     _2833,
                     _2843,
                     _2848,
                     _2849,
                     _2850 };
    assign _2853 = { _2851,
                     _2852 };
    assign _2854 = _2837 ^ _2853;
    assign _2855 = _2854[30:0];
    assign _2857 = { _2855,
                     _588 };
    assign _2862 = _2857 ^ _2861;
    assign _2863 = _2862[30:0];
    assign _2865 = { _2863,
                     _588 };
    assign _2870 = _2865 ^ _2869;
    assign _2871 = _2870[30:0];
    assign _2873 = { _2871,
                     _588 };
    assign _2878 = _2873 ^ _2877;
    assign _2879 = _2878[30:0];
    assign _2881 = { _2879,
                     _588 };
    assign _2886 = _2881 ^ _2885;
    assign _2887 = _2886[30:0];
    assign _2889 = { _2887,
                     _588 };
    assign _2894 = _2889 ^ _2893;
    assign _2895 = _2894[30:0];
    assign _2897 = { _2895,
                     _588 };
    assign _2902 = _2897 ^ _2901;
    assign _2903 = _2902[30:0];
    assign _2905 = { _2903,
                     _588 };
    assign _2910 = _2905 ^ _2909;
    assign _2911 = _2910[30:0];
    assign _2913 = { _2911,
                     _588 };
    assign _2918 = _2913 ^ _2917;
    assign _2919 = _2918[30:0];
    assign _2921 = { _2919,
                     _588 };
    assign _2926 = _2921 ^ _2925;
    assign _2927 = _2926[30:0];
    assign _2929 = { _2927,
                     _588 };
    assign _2934 = _2929 ^ _2933;
    assign _2935 = _2934[30:0];
    assign _2937 = { _2935,
                     _588 };
    assign _2942 = _2937 ^ _2941;
    assign _2943 = _2942[30:0];
    assign _2945 = { _2943,
                     _588 };
    assign _2950 = _2945 ^ _2949;
    assign _2951 = _2950[30:0];
    assign _2953 = { _2951,
                     _588 };
    assign _2958 = _2953 ^ _2957;
    assign _2959 = _2958[30:0];
    assign _2961 = { _2959,
                     _588 };
    assign _2966 = _2961 ^ _2965;
    assign _2967 = _2966[30:0];
    assign _2969 = { _2967,
                     _588 };
    assign _2974 = _2969 ^ _2973;
    assign _2975 = _2974[30:0];
    assign _2977 = { _2975,
                     _588 };
    assign _2982 = _2977 ^ _2981;
    assign _2983 = _2982[30:0];
    assign _2985 = { _2983,
                     _588 };
    assign _2990 = _2985 ^ _2989;
    assign _2991 = _2990[30:0];
    assign _2993 = { _2991,
                     _588 };
    assign _2998 = _2993 ^ _2997;
    assign _2999 = _2998[30:0];
    assign _3001 = { _2999,
                     _588 };
    assign _3006 = _3001 ^ _3005;
    assign _3007 = _3006[30:0];
    assign _3009 = { _3007,
                     _588 };
    assign _3014 = _3009 ^ _3013;
    assign _2834 = _2807 | _2833;
    assign _3015 = _2834 ? _3014 : _2837;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2803 <= _588;
        else
            _2803 <= _542;
    end
    assign _2804 = _542 | _2803;
    assign _3017 = _2804 ? _2836 : _3015;
    assign _26 = _3017;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2837 <= _2836;
        else
            _2837 <= _26;
    end
    assign _3048 = _1403 & _3047;
    assign _3053 = _3048 & _3052;
    assign _3037 = _1275 & _3036;
    assign _3042 = _3037 & _3041;
    assign _3054 = _3042 | _3053;
    assign _3030 = f_act_en & _3029;
    assign _3031 = _3030 & f_tx_empty;
    assign _3055 = _3031 | _3054;
    assign _3060 = _3055 ? _590 : _3058;
    assign _3062 = _42 ? _588 : _3060;
    assign _28 = _3062;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3058 <= _588;
        else
            _3058 <= _28;
    end
    assign _3063 = f_act_en & _3029;
    assign _3079 = _3063 & _3078;
    assign _3084 = _3079 ? _590 : _3082;
    assign _3086 = _42 ? _588 : _3084;
    assign _30 = _3086;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3082 <= _588;
        else
            _3082 <= _30;
    end
    assign _3092 = { _3090,
                     _3091 };
    assign _3167 = _3163 ? _3155 : _3166;
    assign _3169 = _42 ? _869 : _3167;
    assign _35 = _3169;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3166 <= _869;
        else
            _3166 <= _35;
    end
    assign _3162 = ~ _3161;
    assign _3152 = _3095 ? _910 : _871;
    assign _3148 = 3'b011;
    assign _3149 = _3117 ? _3148 : _872;
    assign _3153 = _3112 ? _3152 : _3149;
    assign _3144 = 3'b101;
    assign _3143 = 3'b110;
    assign _3145 = _3129 ? _3144 : _3143;
    assign _3142 = 3'b111;
    assign _3146 = _3131 ? _3145 : _3142;
    assign _3154 = _3125 ? _3153 : _3146;
    assign _3130 = _256 & _420;
    assign _3126 = _489 | _67;
    assign _3127 = _3126 | _40;
    assign _3128 = _3127 | _250;
    assign _3129 = f_sweeping & _3128;
    assign _3131 = _3129 | _3130;
    assign _3139 = _3131 | _3138;
    assign _3119 = _154 & _152;
    assign _3120 = ~ _3119;
    assign _3118 = f_image_valid & _538;
    assign _3121 = _3118 & _3120;
    assign _3122 = ~ _3121;
    assign _3123 = _518 & _3122;
    assign _3115 = _38[1:1];
    assign _3116 = _3115 & _3090;
    assign _38 = host_lane_we;
    assign _3113 = _38[0:0];
    assign _3114 = _3113 & _3091;
    assign _3117 = _3114 | _3116;
    assign _3124 = _3117 | _3123;
    assign _3106 = _67 | _40;
    assign _3110 = _3106 & f_tw_v;
    assign _3103 = _2616 | _3102;
    assign _3099 = _67 & _550;
    assign _3104 = _3099 & _3103;
    assign _3097 = ~ _550;
    assign _40 = host_cov_re;
    assign _3096 = _67 | _40;
    assign _3098 = _3096 & _3097;
    assign _3105 = _3098 | _3104;
    assign _3111 = _3105 | _3110;
    assign _3094 = ~ _550;
    assign _3093 = _489 | _486;
    assign _3095 = _3093 & _3094;
    assign _3112 = _3095 | _3111;
    assign _3125 = _3112 | _3124;
    assign _3140 = _3125 | _3139;
    assign _3155 = _3140 ? _3154 : _869;
    assign _3157 = _3155 == _869;
    assign _3158 = ~ _3157;
    assign _3163 = _3158 & _3162;
    assign _3171 = _3163 ? _590 : _3161;
    assign _42 = host_err_clear;
    assign _3173 = _42 ? _588 : _3171;
    assign _43 = _3173;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3161 <= _588;
        else
            _3161 <= _43;
    end
    assign _2629 = ~ _85;
    assign _2628 = _572 & tr_full;
    assign _2630 = _2628 & _2629;
    assign _2625 = _2621 == _2624;
    assign _2626 = ~ _2625;
    assign _2617 = _2613 & _2616;
    assign _2627 = _2617 & _2626;
    assign _3174 = _2627 | _2630;
    assign _3179 = _3174 ? _590 : _3177;
    assign _3181 = _542 ? _588 : _3179;
    assign _45 = _3181;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3177 <= _588;
        else
            _3177 <= _45;
    end
    assign _2598 = _297 & _2597;
    assign _3186 = _2598 ? _590 : _3184;
    assign _3188 = _542 ? _588 : _3186;
    assign _47 = _3188;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3184 <= _588;
        else
            _3184 <= _47;
    end
    assign _3227 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3227;
    assign _49 = f_pkt_drop1;
    assign _3251 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3251;
    assign _50 = f_pkt_drop0;
    assign _3258 = _50 | _49;
    assign _3256 = _421 & _1308;
    assign _2580 = ~ _2579;
    assign _2573 = f_eng_wait & f_eng_push;
    assign _2581 = _2573 & _2580;
    assign _1437 = ~ _1436;
    assign _1433 = _1338 & _1432;
    assign _1438 = _1433 & _1437;
    assign _3253 = _1438 | _2581;
    assign _51 = _3253;
    assign _3254 = f_rx_push & _1306;
    assign _3255 = _3254 | _51;
    assign _3257 = _3255 | _3256;
    assign _3259 = _3257 | _3258;
    assign _3264 = _3259 ? _590 : _3262;
    assign _3266 = _542 ? _588 : _3264;
    assign _52 = _3266;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3262 <= _588;
        else
            _3262 <= _52;
    end
    assign _3270 = _1556[61:61];
    assign _3271 = f_entry_now & _3270;
    assign _3276 = _3271 ? _590 : _3274;
    assign _56 = host_irq_ack;
    assign _3278 = _56 ? _588 : _3276;
    assign _3280 = _542 ? _588 : _3278;
    assign _57 = _3280;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3274 <= _588;
        else
            _3274 <= _57;
    end
    assign _3286 = f_policy == _2763;
    assign _3288 = _3286 ? _590 : _3269;
    assign _3284 = f_policy == _2842;
    assign _3290 = _3284 ? _590 : _3288;
    assign _3291 = f_viol_now ? _3290 : _3269;
    assign _3292 = _2534 ? _3269 : _3291;
    assign _3282 = _548 == _3402;
    assign _3293 = _3282 ? _3292 : _3269;
    assign _3295 = _542 ? _588 : _3293;
    assign _58 = _3295;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3269 <= _588;
        else
            _3269 <= _58;
    end
    assign _3310 = ~ _3309;
    assign _60 = host_tx_wm;
    assign _3303 = { gnd,
                     _60 };
    assign _3304 = _3303 < _422;
    assign _3305 = ~ _3304;
    assign _62 = host_tx_wm_en;
    assign _3306 = _62 & _3305;
    assign _3298 = 5'b00001;
    assign _3296 = 5'b00000;
    assign _64 = host_rx_wm;
    assign _3297 = _64 == _3296;
    assign _3299 = _3297 ? _3298 : _64;
    assign _3300 = { gnd,
                     _3299 };
    assign _3301 = f_rx_rc < _3300;
    assign _3302 = ~ _3301;
    assign _3307 = _3302 | _3306;
    assign _3311 = _3307 | _3310;
    assign _3312 = _3311 | _3269;
    assign _3313 = _3312 | _3274;
    assign _3454 = ~ f_tw_v;
    assign _3452 = ~ f_host_cov_we;
    assign _3451 = ~ _3102;
    assign _3453 = _3451 & _3452;
    assign _3455 = _3453 & _3454;
    assign _3443 = ~ f_sweeping;
    assign _3441 = ~ f_tw_v;
    assign _3439 = ~ _2616;
    assign _3437 = ~ _3102;
    assign _67 = host_cov_we;
    assign _3436 = _67 & _550;
    assign _3438 = _3436 & _3437;
    assign _3440 = _3438 & _3439;
    assign _3442 = _3440 & _3441;
    assign f_host_cov_we = _3442 & _3443;
    assign _3445 = _3102 | f_host_cov_we;
    assign _3446 = _3445 | f_tw_v;
    assign _3315 = 24'b000000000000000000000000;
    assign _3318 = f_tr_first ? _3315 : f_tr_gap;
    assign _3319 = _586 ? _3318 : _3316;
    assign _68 = _3319;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3316 <= _3315;
        else
            _3316 <= _68;
    end
    assign _3434 = { _3316,
                     _566 };
    assign _3428 = _94[11:0];
    assign _3425 = _3418 < _3415;
    assign _3426 = _3400 & _3425;
    assign _3427 = _3426 ? _3415 : _3418;
    assign _3429 = _3427 < _3428;
    assign _3430 = _3429 ? _3428 : _3427;
    assign _3431 = _3411 ? _3427 : _3430;
    assign _3352 = 12'b111111111111;
    assign _3349 = _3347[11:0];
    assign _3346 = 13'b0000000000000;
    assign _3343 = 10'b0000000000;
    assign _3344 = { _3343,
                     _3340 };
    assign _3345 = _3336 - _3344;
    always @* begin
        case (f_winner)
        0:
            _3320 = f_adjage0;
        1:
            _3320 = f_adjage1;
        2:
            _3320 = f_adjage2;
        default:
            _3320 = f_adjage3;
        endcase
    end
    assign _69 = _3320;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3340 <= _869;
        else
            _3340 <= _69;
    end
    assign _3341 = { _3343,
                     _3340 };
    assign _3326 = 13'b1111111111111;
    assign _3325 = _3323[12:0];
    assign _3321 = 16'b0001111111111111;
    assign _3324 = _3321 < _3323;
    assign _3327 = _3324 ? _3326 : _3325;
    assign _70 = _3327;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3336 <= _3346;
        else
            _3336 <= _70;
    end
    assign _3342 = _3336 < _3341;
    assign _3347 = _3342 ? _3346 : _3345;
    assign _3333 = 13'b0111111111111;
    assign _3348 = _3333 < _3347;
    assign _3351 = _3348 ? _3352 : _3349;
    assign _3328 = 16'b1111111111111111;
    assign _3329 = _3323 == _3328;
    assign _71 = _3329;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3332 <= _588;
        else
            _3332 <= _71;
    end
    assign _3353 = _3332 ? _3352 : _3351;
    assign _72 = _3353;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3418 <= _2852;
        else
            _3418 <= _72;
    end
    assign _3356 = _3323[11:0];
    always @* begin
        case (f_winner)
        0:
            _3322 = _1519;
        1:
            _3322 = _2076;
        2:
            _3322 = _2234;
        default:
            _3322 = _2392;
        endcase
    end
    always @* begin
        case (_3322)
        0:
            _3323 = f_clk0;
        1:
            _3323 = _1525;
        2:
            _3323 = _1528;
        default:
            _3323 = _1528;
        endcase
    end
    assign _3354 = 16'b0000111111111111;
    assign _3355 = _3354 < _3323;
    assign _3358 = _3355 ? _3352 : _3356;
    assign _73 = _3358;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3415 <= _2852;
        else
            _3415 <= _73;
    end
    assign _3419 = _3415 < _3418;
    assign _3420 = _3400 & _3419;
    assign _3421 = _3420 ? _3415 : _3418;
    assign _3412 = _94[23:12];
    assign _3422 = _3412 < _3421;
    assign _3423 = _3422 ? _3412 : _3421;
    assign _3411 = _3395 == _615;
    assign _3424 = _3411 ? _3421 : _3423;
    assign _3407 = _3405[7:0];
    assign _3402 = 2'b10;
    assign _3360 = _2621 == _2624;
    assign _3359 = _2613 & _2616;
    assign _3361 = _3359 & _3360;
    assign _74 = _3361;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3400 <= _588;
        else
            _3400 <= _74;
    end
    assign _3403 = _3400 ? _3402 : _2791;
    assign _3397 = 7'b0000000;
    assign _3404 = { _3397,
                     _3403 };
    assign _3395 = _94[31:24];
    assign _3396 = { gnd,
                     _3395 };
    assign _3405 = _3396 + _3404;
    assign _3406 = _3405[8:8];
    assign _3409 = _3406 ? _1327 : _3407;
    assign _3432 = { _3409,
                     _3424,
                     _3431 };
    assign _76 = host_cov_wdata;
    assign _3433 = _3102 ? _3432 : _76;
    assign _3435 = f_tw_v ? _3434 : _3433;
    always @(posedge _504) begin
        if (_3446)
            _3447[_3394] <= _3435;
    end
    assign _77 = _597;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3393 <= _615;
        else
            _3393 <= _77;
    end
    assign _78 = _2624;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3389 <= _615;
        else
            _3389 <= _78;
    end
    assign _2621 = { _2620,
                     f_winner };
    assign _79 = _2621;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2624 <= _615;
        else
            _2624 <= _79;
    end
    assign _81 = host_cov_addr;
    assign _3386 = _2616 ? _2624 : _81;
    assign _3362 = ~ _2616;
    assign _2612 = ~ f_tr_on;
    assign _2611 = _2534 & _152;
    assign _2613 = _2611 & _2612;
    assign _3363 = _2613 & _3362;
    assign _82 = _3363;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2616 <= _588;
        else
            _2616 <= _82;
    end
    assign _83 = _2616;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3102 <= _588;
        else
            _3102 <= _83;
    end
    assign _3390 = _3102 ? _3389 : _3386;
    assign _85 = host_trace_wrap;
    assign _3365 = _597 + _1331;
    assign _3366 = _586 ? _3365 : _597;
    assign _3368 = _542 ? _615 : _3366;
    assign _86 = _3368;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _597 <= _615;
        else
            _597 <= _86;
    end
    assign _3370 = _597 == _1327;
    assign _3372 = _3370 ? _590 : tr_full;
    assign _3373 = _586 ? _3372 : tr_full;
    assign _3375 = _542 ? _588 : _3373;
    assign _87 = _3375;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            tr_full <= _588;
        else
            tr_full <= _87;
    end
    assign _584 = ~ tr_full;
    assign _585 = _584 | _85;
    assign _577 = 24'b111111111111111111111111;
    assign _3378 = 24'b000000000000000000000001;
    assign _3377 = f_tr_gap + _3378;
    assign _3379 = _580 ? _3378 : _3377;
    assign _3380 = _552 ? _3379 : f_tr_gap;
    assign _88 = _3380;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tr_gap <= _3315;
        else
            f_tr_gap <= _88;
    end
    assign _578 = f_tr_gap == _577;
    assign _90 = host_trace_mask;
    assign _568 = f_chg_now & _90;
    assign _570 = _568 == _615;
    assign _571 = ~ _570;
    assign _556 = ~ f_tr_first;
    assign _557 = _552 & _556;
    assign _572 = _557 & _571;
    assign _3382 = _552 ? _588 : f_tr_first;
    assign _3384 = _542 ? _590 : _3382;
    assign _91 = _3384;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tr_first <= _588;
        else
            f_tr_first <= _91;
    end
    assign _573 = f_tr_first | _572;
    assign _579 = _573 | _578;
    assign _551 = ~ _550;
    assign _3385 = _542 ? _154 : f_tr_on;
    assign _92 = _3385;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tr_on <= _588;
        else
            f_tr_on <= _92;
    end
    assign _552 = f_tr_on & _551;
    assign _580 = _552 & _579;
    assign _586 = _580 & _585;
    assign _93 = _586;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tw_v <= _588;
        else
            f_tw_v <= _93;
    end
    assign _3394 = f_tw_v ? _3393 : _3390;
    assign _3448 = _3447[_3394];
    always @(posedge _504) begin
        if (_3455)
            _3456 <= _3448;
    end
    assign _94 = _3456;
    assign _3457 = ~ f_sweeping;
    assign _3458 = _550 & _3457;
    assign _3460 = _3458 ? _94 : _2836;
    assign _4005 = _3465 == _3142;
    assign _4006 = _3462 & _4005;
    assign _4003 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4007 <= _4003;
        else
            if (_4006)
                _4007 <= _115;
    end
    assign _3999 = _3465 == _3143;
    assign _4000 = _3462 & _3999;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4001 <= _4003;
        else
            if (_4000)
                _4001 <= _115;
    end
    assign _3993 = _3465 == _3144;
    assign _3994 = _3462 & _3993;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3995 <= _4003;
        else
            if (_3994)
                _3995 <= _115;
    end
    assign _3987 = _3465 == _872;
    assign _3988 = _3462 & _3987;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3989 <= _4003;
        else
            if (_3988)
                _3989 <= _115;
    end
    assign _3981 = _3465 == _3148;
    assign _3982 = _3462 & _3981;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3983 <= _4003;
        else
            if (_3982)
                _3983 <= _115;
    end
    assign _3975 = _3465 == _871;
    assign _3976 = _3462 & _3975;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3977 <= _4003;
        else
            if (_3976)
                _3977 <= _115;
    end
    assign _3969 = _3465 == _910;
    assign _3970 = _3462 & _3969;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3971 <= _4003;
        else
            if (_3970)
                _3971 <= _115;
    end
    assign _3467 = _3465 + _910;
    assign _3468 = _3462 ? _3467 : _3465;
    assign _97 = _3468;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3465 <= _869;
        else
            _3465 <= _97;
    end
    assign _3963 = _3465 == _869;
    assign _3964 = _3462 & _3963;
    assign _3936 = _3826 - _3931;
    assign _3476 = 29'b00000000000000000000000000000;
    assign _3478 = 29'b00000000000000000000000000001;
    assign _3479 = ts_hi_m1_n - _3478;
    assign _3472 = ts_reg[2:0];
    assign _3474 = _3472 == _3142;
    assign _3480 = _3474 ? _3479 : ts_hi_m1_n;
    assign _98 = _3480;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            ts_hi_m1_n <= _3476;
        else
            ts_hi_m1_n <= _98;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3933 = ts_reg[31:3];
    assign _3498 = _3485 + _910;
    assign _3494 = _3485 == _3142;
    assign _3495 = ~ _3494;
    assign _3492 = _2021[0:0];
    assign _3496 = _3492 & _3495;
    assign _3499 = _3496 ? _3498 : _3485;
    assign _3489 = _2021[0:0];
    assign _3490 = ~ _3489;
    assign _3487 = f_changed[0:0];
    assign _3486 = f_chg_now[0:0];
    assign _3488 = _3486 & _3487;
    assign _3491 = _3488 & _3490;
    assign _3501 = _3491 ? _910 : _3499;
    assign _3482 = _548 == _2791;
    assign _3502 = _3482 ? _3501 : _3485;
    assign _99 = _3502;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3485 <= _869;
        else
            _3485 <= _99;
    end
    assign _3924 = _2021[0:0];
    assign _3926 = _3924 ? _3485 : _869;
    assign _3519 = _3506 + _910;
    assign _3515 = _3506 == _3142;
    assign _3516 = ~ _3515;
    assign _3513 = _2021[1:1];
    assign _3517 = _3513 & _3516;
    assign _3520 = _3517 ? _3519 : _3506;
    assign _3510 = _2021[1:1];
    assign _3511 = ~ _3510;
    assign _3508 = f_changed[1:1];
    assign _3507 = f_chg_now[1:1];
    assign _3509 = _3507 & _3508;
    assign _3512 = _3509 & _3511;
    assign _3522 = _3512 ? _910 : _3520;
    assign _3503 = _548 == _2791;
    assign _3523 = _3503 ? _3522 : _3506;
    assign _100 = _3523;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3506 <= _869;
        else
            _3506 <= _100;
    end
    assign _3921 = _2021[1:1];
    assign _3923 = _3921 ? _3506 : _869;
    assign _3927 = _3883 ? _3926 : _3923;
    assign _3540 = _3527 + _910;
    assign _3536 = _3527 == _3142;
    assign _3537 = ~ _3536;
    assign _3534 = _2021[2:2];
    assign _3538 = _3534 & _3537;
    assign _3541 = _3538 ? _3540 : _3527;
    assign _3531 = _2021[2:2];
    assign _3532 = ~ _3531;
    assign _3529 = f_changed[2:2];
    assign _3528 = f_chg_now[2:2];
    assign _3530 = _3528 & _3529;
    assign _3533 = _3530 & _3532;
    assign _3543 = _3533 ? _910 : _3541;
    assign _3524 = _548 == _2791;
    assign _3544 = _3524 ? _3543 : _3527;
    assign _101 = _3544;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3527 <= _869;
        else
            _3527 <= _101;
    end
    assign _3917 = _2021[2:2];
    assign _3919 = _3917 ? _3527 : _869;
    assign _3561 = _3548 + _910;
    assign _3557 = _3548 == _3142;
    assign _3558 = ~ _3557;
    assign _3555 = _2021[3:3];
    assign _3559 = _3555 & _3558;
    assign _3562 = _3559 ? _3561 : _3548;
    assign _3552 = _2021[3:3];
    assign _3553 = ~ _3552;
    assign _3550 = f_changed[3:3];
    assign _3549 = f_chg_now[3:3];
    assign _3551 = _3549 & _3550;
    assign _3554 = _3551 & _3553;
    assign _3564 = _3554 ? _910 : _3562;
    assign _3545 = _548 == _2791;
    assign _3565 = _3545 ? _3564 : _3548;
    assign _102 = _3565;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3548 <= _869;
        else
            _3548 <= _102;
    end
    assign _3914 = _2021[3:3];
    assign _3916 = _3914 ? _3548 : _869;
    assign _3920 = _3886 ? _3919 : _3916;
    assign _3928 = _3885 ? _3927 : _3920;
    assign _3582 = _3569 + _910;
    assign _3578 = _3569 == _3142;
    assign _3579 = ~ _3578;
    assign _3576 = _2021[4:4];
    assign _3580 = _3576 & _3579;
    assign _3583 = _3580 ? _3582 : _3569;
    assign _3573 = _2021[4:4];
    assign _3574 = ~ _3573;
    assign _3571 = f_changed[4:4];
    assign _3570 = f_chg_now[4:4];
    assign _3572 = _3570 & _3571;
    assign _3575 = _3572 & _3574;
    assign _3585 = _3575 ? _910 : _3583;
    assign _3566 = _548 == _2791;
    assign _3586 = _3566 ? _3585 : _3569;
    assign _103 = _3586;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3569 <= _869;
        else
            _3569 <= _103;
    end
    assign _3909 = _2021[4:4];
    assign _3911 = _3909 ? _3569 : _869;
    assign _3603 = _3590 + _910;
    assign _3599 = _3590 == _3142;
    assign _3600 = ~ _3599;
    assign _3597 = _2021[5:5];
    assign _3601 = _3597 & _3600;
    assign _3604 = _3601 ? _3603 : _3590;
    assign _3594 = _2021[5:5];
    assign _3595 = ~ _3594;
    assign _3592 = f_changed[5:5];
    assign _3591 = f_chg_now[5:5];
    assign _3593 = _3591 & _3592;
    assign _3596 = _3593 & _3595;
    assign _3606 = _3596 ? _910 : _3604;
    assign _3587 = _548 == _2791;
    assign _3607 = _3587 ? _3606 : _3590;
    assign _104 = _3607;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3590 <= _869;
        else
            _3590 <= _104;
    end
    assign _3906 = _2021[5:5];
    assign _3908 = _3906 ? _3590 : _869;
    assign _3912 = _3890 ? _3911 : _3908;
    assign _3624 = _3611 + _910;
    assign _3620 = _3611 == _3142;
    assign _3621 = ~ _3620;
    assign _3618 = _2021[6:6];
    assign _3622 = _3618 & _3621;
    assign _3625 = _3622 ? _3624 : _3611;
    assign _3615 = _2021[6:6];
    assign _3616 = ~ _3615;
    assign _3613 = f_changed[6:6];
    assign _3612 = f_chg_now[6:6];
    assign _3614 = _3612 & _3613;
    assign _3617 = _3614 & _3616;
    assign _3627 = _3617 ? _910 : _3625;
    assign _3608 = _548 == _2791;
    assign _3628 = _3608 ? _3627 : _3611;
    assign _105 = _3628;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3611 <= _869;
        else
            _3611 <= _105;
    end
    assign _3902 = _2021[6:6];
    assign _3904 = _3902 ? _3611 : _869;
    assign _3645 = _3632 + _910;
    assign _3641 = _3632 == _3142;
    assign _3642 = ~ _3641;
    assign _3639 = _2021[7:7];
    assign _3643 = _3639 & _3642;
    assign _3646 = _3643 ? _3645 : _3632;
    assign _3636 = _2021[7:7];
    assign _3637 = ~ _3636;
    assign _3634 = f_changed[7:7];
    assign _3633 = f_chg_now[7:7];
    assign _3635 = _3633 & _3634;
    assign _3638 = _3635 & _3637;
    assign _3648 = _3638 ? _910 : _3646;
    assign _3629 = _548 == _2791;
    assign _3649 = _3629 ? _3648 : _3632;
    assign _106 = _3649;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3632 <= _869;
        else
            _3632 <= _106;
    end
    assign _3899 = _2021[7:7];
    assign _3901 = _3899 ? _3632 : _869;
    assign _3905 = _3893 ? _3904 : _3901;
    assign _3913 = _3892 ? _3912 : _3905;
    assign _3929 = _3889 ? _3928 : _3913;
    assign _3894 = _2050[7:7];
    assign _3893 = _2050[6:6];
    assign _3895 = _3893 | _3894;
    assign _3891 = _2050[5:5];
    assign _3890 = _2050[4:4];
    assign _3892 = _3890 | _3891;
    assign _3896 = _3892 | _3895;
    assign _3887 = _2050[3:3];
    assign _3886 = _2050[2:2];
    assign _3888 = _3886 | _3887;
    assign _3884 = _2050[1:1];
    assign _3883 = _2050[0:0];
    assign _3885 = _3883 | _3884;
    assign _3889 = _3885 | _3888;
    assign _3897 = _3889 | _3896;
    assign _3930 = _3897 ? _3929 : _869;
    assign _3667 = _3654 + _910;
    assign _3663 = _3654 == _3142;
    assign _3664 = ~ _3663;
    assign _3661 = f_changed[0:0];
    assign _3665 = _3661 & _3664;
    assign _3668 = _3665 ? _3667 : _3654;
    assign _3658 = f_changed[0:0];
    assign _3659 = ~ _3658;
    assign _3657 = f_chg_now[0:0];
    assign _3660 = _3657 & _3659;
    assign _3670 = _3660 ? _910 : _3668;
    assign _3651 = _548 == _3402;
    assign _3656 = _3651 ? _869 : _3654;
    assign _3650 = _548 == _2791;
    assign _3671 = _3650 ? _3670 : _3656;
    assign _107 = _3671;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3654 <= _869;
        else
            _3654 <= _107;
    end
    assign _3872 = f_watch[0:0];
    assign _3871 = f_changed[0:0];
    assign _3873 = _3871 & _3872;
    assign _3875 = _3873 ? _3654 : _869;
    assign _3689 = _3676 + _910;
    assign _3685 = _3676 == _3142;
    assign _3686 = ~ _3685;
    assign _3683 = f_changed[1:1];
    assign _3687 = _3683 & _3686;
    assign _3690 = _3687 ? _3689 : _3676;
    assign _3680 = f_changed[1:1];
    assign _3681 = ~ _3680;
    assign _3679 = f_chg_now[1:1];
    assign _3682 = _3679 & _3681;
    assign _3692 = _3682 ? _910 : _3690;
    assign _3673 = _548 == _3402;
    assign _3678 = _3673 ? _869 : _3676;
    assign _3672 = _548 == _2791;
    assign _3693 = _3672 ? _3692 : _3678;
    assign _108 = _3693;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3676 <= _869;
        else
            _3676 <= _108;
    end
    assign _3867 = f_watch[1:1];
    assign _3866 = f_changed[1:1];
    assign _3868 = _3866 & _3867;
    assign _3870 = _3868 ? _3676 : _869;
    assign _3876 = _3870 < _3875;
    assign _3877 = _3876 ? _3875 : _3870;
    assign _3711 = _3698 + _910;
    assign _3707 = _3698 == _3142;
    assign _3708 = ~ _3707;
    assign _3705 = f_changed[2:2];
    assign _3709 = _3705 & _3708;
    assign _3712 = _3709 ? _3711 : _3698;
    assign _3702 = f_changed[2:2];
    assign _3703 = ~ _3702;
    assign _3701 = f_chg_now[2:2];
    assign _3704 = _3701 & _3703;
    assign _3714 = _3704 ? _910 : _3712;
    assign _3695 = _548 == _3402;
    assign _3700 = _3695 ? _869 : _3698;
    assign _3694 = _548 == _2791;
    assign _3715 = _3694 ? _3714 : _3700;
    assign _109 = _3715;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3698 <= _869;
        else
            _3698 <= _109;
    end
    assign _3860 = f_watch[2:2];
    assign _3859 = f_changed[2:2];
    assign _3861 = _3859 & _3860;
    assign _3863 = _3861 ? _3698 : _869;
    assign _3733 = _3720 + _910;
    assign _3729 = _3720 == _3142;
    assign _3730 = ~ _3729;
    assign _3727 = f_changed[3:3];
    assign _3731 = _3727 & _3730;
    assign _3734 = _3731 ? _3733 : _3720;
    assign _3724 = f_changed[3:3];
    assign _3725 = ~ _3724;
    assign _3723 = f_chg_now[3:3];
    assign _3726 = _3723 & _3725;
    assign _3736 = _3726 ? _910 : _3734;
    assign _3717 = _548 == _3402;
    assign _3722 = _3717 ? _869 : _3720;
    assign _3716 = _548 == _2791;
    assign _3737 = _3716 ? _3736 : _3722;
    assign _110 = _3737;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3720 <= _869;
        else
            _3720 <= _110;
    end
    assign _3855 = f_watch[3:3];
    assign _3854 = f_changed[3:3];
    assign _3856 = _3854 & _3855;
    assign _3858 = _3856 ? _3720 : _869;
    assign _3864 = _3858 < _3863;
    assign _3865 = _3864 ? _3863 : _3858;
    assign _3878 = _3865 < _3877;
    assign _3879 = _3878 ? _3877 : _3865;
    assign _3755 = _3742 + _910;
    assign _3751 = _3742 == _3142;
    assign _3752 = ~ _3751;
    assign _3749 = f_changed[4:4];
    assign _3753 = _3749 & _3752;
    assign _3756 = _3753 ? _3755 : _3742;
    assign _3746 = f_changed[4:4];
    assign _3747 = ~ _3746;
    assign _3745 = f_chg_now[4:4];
    assign _3748 = _3745 & _3747;
    assign _3758 = _3748 ? _910 : _3756;
    assign _3739 = _548 == _3402;
    assign _3744 = _3739 ? _869 : _3742;
    assign _3738 = _548 == _2791;
    assign _3759 = _3738 ? _3758 : _3744;
    assign _111 = _3759;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3742 <= _869;
        else
            _3742 <= _111;
    end
    assign _3846 = f_watch[4:4];
    assign _3845 = f_changed[4:4];
    assign _3847 = _3845 & _3846;
    assign _3849 = _3847 ? _3742 : _869;
    assign _3777 = _3764 + _910;
    assign _3773 = _3764 == _3142;
    assign _3774 = ~ _3773;
    assign _3771 = f_changed[5:5];
    assign _3775 = _3771 & _3774;
    assign _3778 = _3775 ? _3777 : _3764;
    assign _3768 = f_changed[5:5];
    assign _3769 = ~ _3768;
    assign _3767 = f_chg_now[5:5];
    assign _3770 = _3767 & _3769;
    assign _3780 = _3770 ? _910 : _3778;
    assign _3761 = _548 == _3402;
    assign _3766 = _3761 ? _869 : _3764;
    assign _3760 = _548 == _2791;
    assign _3781 = _3760 ? _3780 : _3766;
    assign _112 = _3781;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3764 <= _869;
        else
            _3764 <= _112;
    end
    assign _3841 = f_watch[5:5];
    assign _3840 = f_changed[5:5];
    assign _3842 = _3840 & _3841;
    assign _3844 = _3842 ? _3764 : _869;
    assign _3850 = _3844 < _3849;
    assign _3851 = _3850 ? _3849 : _3844;
    assign _3799 = _3786 + _910;
    assign _3795 = _3786 == _3142;
    assign _3796 = ~ _3795;
    assign _3793 = f_changed[6:6];
    assign _3797 = _3793 & _3796;
    assign _3800 = _3797 ? _3799 : _3786;
    assign _3790 = f_changed[6:6];
    assign _3791 = ~ _3790;
    assign _3789 = f_chg_now[6:6];
    assign _3792 = _3789 & _3791;
    assign _3802 = _3792 ? _910 : _3800;
    assign _3783 = _548 == _3402;
    assign _3788 = _3783 ? _869 : _3786;
    assign _3782 = _548 == _2791;
    assign _3803 = _3782 ? _3802 : _3788;
    assign _113 = _3803;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3786 <= _869;
        else
            _3786 <= _113;
    end
    assign _3834 = f_watch[6:6];
    assign _3833 = f_changed[6:6];
    assign _3835 = _3833 & _3834;
    assign _3837 = _3835 ? _3786 : _869;
    assign _3821 = _3808 + _910;
    assign _3817 = _3808 == _3142;
    assign _3818 = ~ _3817;
    assign _3815 = f_changed[7:7];
    assign _3819 = _3815 & _3818;
    assign _3822 = _3819 ? _3821 : _3808;
    assign _3812 = f_changed[7:7];
    assign _3813 = ~ _3812;
    assign _3811 = f_chg_now[7:7];
    assign _3814 = _3811 & _3813;
    assign _3824 = _3814 ? _910 : _3822;
    assign _3805 = _548 == _3402;
    assign _3810 = _3805 ? _869 : _3808;
    assign _3804 = _548 == _2791;
    assign _3825 = _3804 ? _3824 : _3810;
    assign _114 = _3825;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3808 <= _869;
        else
            _3808 <= _114;
    end
    assign _3829 = f_watch[7:7];
    assign _3828 = f_changed[7:7];
    assign _3830 = _3828 & _3829;
    assign _3832 = _3830 ? _3808 : _869;
    assign _3838 = _3832 < _3837;
    assign _3839 = _3838 ? _3837 : _3832;
    assign _3852 = _3839 < _3851;
    assign _3853 = _3852 ? _3851 : _3839;
    assign _3880 = _3853 < _3879;
    assign _3881 = _3880 ? _3879 : _3853;
    assign _3882 = f_unexp_now ? _3881 : _869;
    assign _3931 = f_amb_now ? _3930 : _3882;
    assign _3826 = ts_reg[2:0];
    assign _3932 = _3826 < _3931;
    assign _3935 = _3932 ? ts_hi_m1 : _3933;
    assign _3937 = { _3935,
                     _3936 };
    assign _3938 = { _3937,
                     _2620,
                     _2840,
                     f_pins_s };
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3941 <= _4003;
        else
            _3941 <= _3938;
    end
    assign _115 = _3941;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3965 <= _4003;
        else
            if (_3964)
                _3965 <= _115;
    end
    assign _3958 = _3956 + _910;
    assign _3947 = 4'b0001;
    assign _3948 = _116 + _3947;
    assign _3946 = _116 - _3947;
    assign _3949 = _3462 ? _3948 : _3946;
    assign _2596 = 4'b1000;
    assign _2597 = _116 == _2596;
    assign _3461 = ~ _2597;
    assign _3462 = _297 & _3461;
    assign _3944 = _3462 ^ _3943;
    assign _3950 = _3944 ? _3949 : _116;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3953 <= _2754;
        else
            _3953 <= _3950;
    end
    assign _116 = _3953;
    assign _3309 = _116 == _2754;
    assign _3942 = ~ _3309;
    assign _118 = host_vlog_pop;
    assign _3943 = _118 & _3942;
    assign _3959 = _3943 ? _3958 : _3956;
    assign _119 = _3959;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3956 <= _869;
        else
            _3956 <= _119;
    end
    always @* begin
        case (_3956)
        0:
            _4008 = _3965;
        1:
            _4008 = _3971;
        2:
            _4008 = _3977;
        3:
            _4008 = _3983;
        4:
            _4008 = _3989;
        5:
            _4008 = _3995;
        6:
            _4008 = _4001;
        default:
            _4008 = _4007;
        endcase
    end
    assign _4220 = 5'b11111;
    assign _4221 = _122 == _4220;
    assign _4222 = _4014 & _4221;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4223 <= _615;
        else
            if (_4222)
                _4223 <= _300;
    end
    assign _4214 = 5'b11110;
    assign _4215 = _122 == _4214;
    assign _4216 = _4014 & _4215;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4217 <= _615;
        else
            if (_4216)
                _4217 <= _300;
    end
    assign _4208 = 5'b11101;
    assign _4209 = _122 == _4208;
    assign _4210 = _4014 & _4209;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4211 <= _615;
        else
            if (_4210)
                _4211 <= _300;
    end
    assign _4202 = 5'b11100;
    assign _4203 = _122 == _4202;
    assign _4204 = _4014 & _4203;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4205 <= _615;
        else
            if (_4204)
                _4205 <= _300;
    end
    assign _4196 = 5'b11011;
    assign _4197 = _122 == _4196;
    assign _4198 = _4014 & _4197;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4199 <= _615;
        else
            if (_4198)
                _4199 <= _300;
    end
    assign _4190 = 5'b11010;
    assign _4191 = _122 == _4190;
    assign _4192 = _4014 & _4191;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4193 <= _615;
        else
            if (_4192)
                _4193 <= _300;
    end
    assign _4184 = 5'b11001;
    assign _4185 = _122 == _4184;
    assign _4186 = _4014 & _4185;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4187 <= _615;
        else
            if (_4186)
                _4187 <= _300;
    end
    assign _4178 = 5'b11000;
    assign _4179 = _122 == _4178;
    assign _4180 = _4014 & _4179;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4181 <= _615;
        else
            if (_4180)
                _4181 <= _300;
    end
    assign _4172 = 5'b10111;
    assign _4173 = _122 == _4172;
    assign _4174 = _4014 & _4173;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4175 <= _615;
        else
            if (_4174)
                _4175 <= _300;
    end
    assign _4166 = 5'b10110;
    assign _4167 = _122 == _4166;
    assign _4168 = _4014 & _4167;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4169 <= _615;
        else
            if (_4168)
                _4169 <= _300;
    end
    assign _4160 = 5'b10101;
    assign _4161 = _122 == _4160;
    assign _4162 = _4014 & _4161;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4163 <= _615;
        else
            if (_4162)
                _4163 <= _300;
    end
    assign _4154 = 5'b10100;
    assign _4155 = _122 == _4154;
    assign _4156 = _4014 & _4155;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4157 <= _615;
        else
            if (_4156)
                _4157 <= _300;
    end
    assign _4148 = 5'b10011;
    assign _4149 = _122 == _4148;
    assign _4150 = _4014 & _4149;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4151 <= _615;
        else
            if (_4150)
                _4151 <= _300;
    end
    assign _4142 = 5'b10010;
    assign _4143 = _122 == _4142;
    assign _4144 = _4014 & _4143;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4145 <= _615;
        else
            if (_4144)
                _4145 <= _300;
    end
    assign _4136 = 5'b10001;
    assign _4137 = _122 == _4136;
    assign _4138 = _4014 & _4137;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4139 <= _615;
        else
            if (_4138)
                _4139 <= _300;
    end
    assign _4130 = 5'b10000;
    assign _4131 = _122 == _4130;
    assign _4132 = _4014 & _4131;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4133 <= _615;
        else
            if (_4132)
                _4133 <= _300;
    end
    assign _4124 = 5'b01111;
    assign _4125 = _122 == _4124;
    assign _4126 = _4014 & _4125;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4127 <= _615;
        else
            if (_4126)
                _4127 <= _300;
    end
    assign _4118 = 5'b01110;
    assign _4119 = _122 == _4118;
    assign _4120 = _4014 & _4119;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4121 <= _615;
        else
            if (_4120)
                _4121 <= _300;
    end
    assign _4112 = 5'b01101;
    assign _4113 = _122 == _4112;
    assign _4114 = _4014 & _4113;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4115 <= _615;
        else
            if (_4114)
                _4115 <= _300;
    end
    assign _4106 = 5'b01100;
    assign _4107 = _122 == _4106;
    assign _4108 = _4014 & _4107;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4109 <= _615;
        else
            if (_4108)
                _4109 <= _300;
    end
    assign _4100 = 5'b01011;
    assign _4101 = _122 == _4100;
    assign _4102 = _4014 & _4101;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4103 <= _615;
        else
            if (_4102)
                _4103 <= _300;
    end
    assign _4094 = 5'b01010;
    assign _4095 = _122 == _4094;
    assign _4096 = _4014 & _4095;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4097 <= _615;
        else
            if (_4096)
                _4097 <= _300;
    end
    assign _4088 = 5'b01001;
    assign _4089 = _122 == _4088;
    assign _4090 = _4014 & _4089;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4091 <= _615;
        else
            if (_4090)
                _4091 <= _300;
    end
    assign _4082 = 5'b01000;
    assign _4083 = _122 == _4082;
    assign _4084 = _4014 & _4083;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4085 <= _615;
        else
            if (_4084)
                _4085 <= _300;
    end
    assign _4076 = 5'b00111;
    assign _4077 = _122 == _4076;
    assign _4078 = _4014 & _4077;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4079 <= _615;
        else
            if (_4078)
                _4079 <= _300;
    end
    assign _4070 = 5'b00110;
    assign _4071 = _122 == _4070;
    assign _4072 = _4014 & _4071;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4073 <= _615;
        else
            if (_4072)
                _4073 <= _300;
    end
    assign _4064 = 5'b00101;
    assign _4065 = _122 == _4064;
    assign _4066 = _4014 & _4065;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4067 <= _615;
        else
            if (_4066)
                _4067 <= _300;
    end
    assign _4058 = 5'b00100;
    assign _4059 = _122 == _4058;
    assign _4060 = _4014 & _4059;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4061 <= _615;
        else
            if (_4060)
                _4061 <= _300;
    end
    assign _4052 = 5'b00011;
    assign _4053 = _122 == _4052;
    assign _4054 = _4014 & _4053;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4055 <= _615;
        else
            if (_4054)
                _4055 <= _300;
    end
    assign _4046 = 5'b00010;
    assign _4047 = _122 == _4046;
    assign _4048 = _4014 & _4047;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4049 <= _615;
        else
            if (_4048)
                _4049 <= _300;
    end
    assign _4041 = _122 == _3298;
    assign _4042 = _4014 & _4041;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4043 <= _615;
        else
            if (_4042)
                _4043 <= _300;
    end
    assign _4021 = f_rx_rc[4:0];
    assign _4022 = _4020 + _4021;
    assign _4016 = _122 + _3298;
    assign _4017 = _4014 ? _4016 : _122;
    assign _4023 = _298 ? _4022 : _4017;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4026 <= _3296;
        else
            _4026 <= _4023;
    end
    assign _122 = _4026;
    assign _4035 = _122 == _3296;
    assign _4036 = _4014 & _4035;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4037 <= _615;
        else
            if (_4036)
                _4037 <= _300;
    end
    assign _4030 = _4020 + _3298;
    assign _4031 = _4028 ? _4030 : _4020;
    assign _123 = _4031;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4020 <= _3296;
        else
            _4020 <= _123;
    end
    always @* begin
        case (_4020)
        0:
            _4224 = _4037;
        1:
            _4224 = _4043;
        2:
            _4224 = _4049;
        3:
            _4224 = _4055;
        4:
            _4224 = _4061;
        5:
            _4224 = _4067;
        6:
            _4224 = _4073;
        7:
            _4224 = _4079;
        8:
            _4224 = _4085;
        9:
            _4224 = _4091;
        10:
            _4224 = _4097;
        11:
            _4224 = _4103;
        12:
            _4224 = _4109;
        13:
            _4224 = _4115;
        14:
            _4224 = _4121;
        15:
            _4224 = _4127;
        16:
            _4224 = _4133;
        17:
            _4224 = _4139;
        18:
            _4224 = _4145;
        19:
            _4224 = _4151;
        20:
            _4224 = _4157;
        21:
            _4224 = _4163;
        22:
            _4224 = _4169;
        23:
            _4224 = _4175;
        24:
            _4224 = _4181;
        25:
            _4224 = _4187;
        26:
            _4224 = _4193;
        27:
            _4224 = _4199;
        28:
            _4224 = _4205;
        29:
            _4224 = _4211;
        30:
            _4224 = _4217;
        default:
            _4224 = _4223;
        endcase
    end
    assign _4225 = 32'b00000000000000000000000000000001;
    assign _4226 = ts_reg + _4225;
    assign _127 = _4226;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            ts_reg <= _2836;
        else
            ts_reg <= _127;
    end
    assign _2842 = 2'b00;
    assign _2838 = { _2821,
                     f_unexp_now };
    assign _2840 = f_amb_now ? _2842 : _2838;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2843 <= _2842;
        else
            _2843 <= _2840;
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2833 <= _588;
        else
            _2833 <= f_viol_now;
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2846 <= _2842;
        else
            _2846 <= f_winner;
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2807 <= _588;
        else
            _2807 <= _2534;
    end
    assign _4227 = _1556[60:60];
    assign _4228 = f_in_eval & _4227;
    assign _4229 = ~ _550;
    assign _4297 = _140 & _2752;
    assign _4298 = ~ _4297;
    assign _4248 = _1556[23:16];
    assign _4246 = _2044[86:79];
    assign _4245 = _2038[86:79];
    assign _4244 = _2032[86:79];
    assign _4243 = _1492[86:79];
    always @* begin
        case (f_winner)
        0:
            _4247 = _4243;
        1:
            _4247 = _4244;
        2:
            _4247 = _4245;
        default:
            _4247 = _4246;
        endcase
    end
    assign _4249 = f_entry_now ? _4248 : _4247;
    assign _4250 = _4249 & f_a_mask;
    assign _4241 = ~ f_a_mask;
    assign _4242 = f_poe & _4241;
    assign _4251 = _4242 | _4250;
    assign _4291 = _4251 | _4290;
    assign _4292 = _4233 ? _4291 : f_poe;
    assign _4294 = _511 ? _615 : _4292;
    assign _4296 = _542 ? _615 : _4294;
    assign _137 = _4296;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_poe <= _615;
        else
            f_poe <= _137;
    end
    assign _4299 = f_poe & _4298;
    assign _140 = host_open_drain;
    assign _6990 = ~ _140;
    always @* begin
        case (_2741)
        0:
            _2750 = f_lane0_ck;
        1:
            _2750 = f_lane1_ck;
        default:
            _2750 = _2742;
        endcase
    end
    assign _2748 = f_lane1_out & _2742;
    assign _2747 = ~ f_lane1_out;
    assign _2745 = ~ f_lane0_out;
    assign _2746 = _2745 & _2742;
    assign _2744 = f_lane0_out & _2742;
    assign _2743 = ~ f_lane0_out;
    assign _2742 = f_pout[0:0];
    assign _2741 = _521[2:0];
    always @* begin
        case (_2741)
        0:
            _2749 = _2742;
        1:
            _2749 = f_lane0_out;
        2:
            _2749 = _2743;
        3:
            _2749 = _2744;
        4:
            _2749 = _2746;
        5:
            _2749 = f_lane1_out;
        6:
            _2749 = _2747;
        default:
            _2749 = _2748;
        endcase
    end
    assign _2740 = _523[0:0];
    assign _2751 = _2740 ? _2750 : _2749;
    always @* begin
        case (_2729)
        0:
            _2738 = f_lane0_ck;
        1:
            _2738 = f_lane1_ck;
        default:
            _2738 = _2730;
        endcase
    end
    assign _2736 = f_lane1_out & _2730;
    assign _2735 = ~ f_lane1_out;
    assign _2733 = ~ f_lane0_out;
    assign _2734 = _2733 & _2730;
    assign _2732 = f_lane0_out & _2730;
    assign _2731 = ~ f_lane0_out;
    assign _2730 = f_pout[1:1];
    assign _2729 = _521[5:3];
    always @* begin
        case (_2729)
        0:
            _2737 = _2730;
        1:
            _2737 = f_lane0_out;
        2:
            _2737 = _2731;
        3:
            _2737 = _2732;
        4:
            _2737 = _2734;
        5:
            _2737 = f_lane1_out;
        6:
            _2737 = _2735;
        default:
            _2737 = _2736;
        endcase
    end
    assign _2728 = _523[1:1];
    assign _2739 = _2728 ? _2738 : _2737;
    always @* begin
        case (_2717)
        0:
            _2726 = f_lane0_ck;
        1:
            _2726 = f_lane1_ck;
        default:
            _2726 = _2718;
        endcase
    end
    assign _2724 = f_lane1_out & _2718;
    assign _2723 = ~ f_lane1_out;
    assign _2721 = ~ f_lane0_out;
    assign _2722 = _2721 & _2718;
    assign _2720 = f_lane0_out & _2718;
    assign _2719 = ~ f_lane0_out;
    assign _2718 = f_pout[2:2];
    assign _2717 = _521[8:6];
    always @* begin
        case (_2717)
        0:
            _2725 = _2718;
        1:
            _2725 = f_lane0_out;
        2:
            _2725 = _2719;
        3:
            _2725 = _2720;
        4:
            _2725 = _2722;
        5:
            _2725 = f_lane1_out;
        6:
            _2725 = _2723;
        default:
            _2725 = _2724;
        endcase
    end
    assign _2716 = _523[2:2];
    assign _2727 = _2716 ? _2726 : _2725;
    always @* begin
        case (_2705)
        0:
            _2714 = f_lane0_ck;
        1:
            _2714 = f_lane1_ck;
        default:
            _2714 = _2706;
        endcase
    end
    assign _2712 = f_lane1_out & _2706;
    assign _2711 = ~ f_lane1_out;
    assign _2709 = ~ f_lane0_out;
    assign _2710 = _2709 & _2706;
    assign _2708 = f_lane0_out & _2706;
    assign _2707 = ~ f_lane0_out;
    assign _2706 = f_pout[3:3];
    assign _2705 = _521[11:9];
    always @* begin
        case (_2705)
        0:
            _2713 = _2706;
        1:
            _2713 = f_lane0_out;
        2:
            _2713 = _2707;
        3:
            _2713 = _2708;
        4:
            _2713 = _2710;
        5:
            _2713 = f_lane1_out;
        6:
            _2713 = _2711;
        default:
            _2713 = _2712;
        endcase
    end
    assign _2704 = _523[3:3];
    assign _2715 = _2704 ? _2714 : _2713;
    always @* begin
        case (_2693)
        0:
            _2702 = f_lane0_ck;
        1:
            _2702 = f_lane1_ck;
        default:
            _2702 = _2694;
        endcase
    end
    assign _2700 = f_lane1_out & _2694;
    assign _2699 = ~ f_lane1_out;
    assign _2697 = ~ f_lane0_out;
    assign _2698 = _2697 & _2694;
    assign _2696 = f_lane0_out & _2694;
    assign _2695 = ~ f_lane0_out;
    assign _2694 = f_pout[4:4];
    assign _2693 = _521[14:12];
    always @* begin
        case (_2693)
        0:
            _2701 = _2694;
        1:
            _2701 = f_lane0_out;
        2:
            _2701 = _2695;
        3:
            _2701 = _2696;
        4:
            _2701 = _2698;
        5:
            _2701 = f_lane1_out;
        6:
            _2701 = _2699;
        default:
            _2701 = _2700;
        endcase
    end
    assign _2692 = _523[4:4];
    assign _2703 = _2692 ? _2702 : _2701;
    always @* begin
        case (_2681)
        0:
            _2690 = f_lane0_ck;
        1:
            _2690 = f_lane1_ck;
        default:
            _2690 = _2682;
        endcase
    end
    assign _2688 = f_lane1_out & _2682;
    assign _2687 = ~ f_lane1_out;
    assign _2685 = ~ f_lane0_out;
    assign _2686 = _2685 & _2682;
    assign _2684 = f_lane0_out & _2682;
    assign _2683 = ~ f_lane0_out;
    assign _2682 = f_pout[5:5];
    assign _2681 = _521[17:15];
    always @* begin
        case (_2681)
        0:
            _2689 = _2682;
        1:
            _2689 = f_lane0_out;
        2:
            _2689 = _2683;
        3:
            _2689 = _2684;
        4:
            _2689 = _2686;
        5:
            _2689 = f_lane1_out;
        6:
            _2689 = _2687;
        default:
            _2689 = _2688;
        endcase
    end
    assign _2680 = _523[5:5];
    assign _2691 = _2680 ? _2690 : _2689;
    always @* begin
        case (_2669)
        0:
            _2678 = f_lane0_ck;
        1:
            _2678 = f_lane1_ck;
        default:
            _2678 = _2670;
        endcase
    end
    assign _2676 = f_lane1_out & _2670;
    assign _2675 = ~ f_lane1_out;
    assign _2673 = ~ f_lane0_out;
    assign _2674 = _2673 & _2670;
    assign _2672 = f_lane0_out & _2670;
    assign _2671 = ~ f_lane0_out;
    assign _2670 = f_pout[6:6];
    assign _2669 = _521[20:18];
    always @* begin
        case (_2669)
        0:
            _2677 = _2670;
        1:
            _2677 = f_lane0_out;
        2:
            _2677 = _2671;
        3:
            _2677 = _2672;
        4:
            _2677 = _2674;
        5:
            _2677 = f_lane1_out;
        6:
            _2677 = _2675;
        default:
            _2677 = _2676;
        endcase
    end
    assign _2668 = _523[6:6];
    assign _2679 = _2668 ? _2678 : _2677;
    assign _4318 = _1411 & _142;
    assign _142 = host_lane1_cpha;
    assign _4316 = ~ _142;
    assign _4317 = f_strobe1 ? _4316 : _2664;
    assign _4319 = _4307 ? _4318 : _4317;
    assign _4321 = _4302 ? _588 : _4319;
    assign _143 = _4321;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2664 <= _588;
        else
            _2664 <= _143;
    end
    assign _145 = host_lane1_cpol;
    assign f_lane1_ck = _145 ^ _2664;
    assign _4340 = _1283 & _147;
    assign _147 = host_lane0_cpha;
    assign _4338 = ~ _147;
    assign _4339 = f_strobe0 ? _4338 : _2660;
    assign _4341 = _4329 ? _4340 : _4339;
    assign _4343 = _4324 ? _588 : _4341;
    assign _148 = _4343;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2660 <= _588;
        else
            _2660 <= _148;
    end
    assign _150 = host_lane0_cpol;
    assign f_lane0_ck = _150 ^ _2660;
    always @* begin
        case (_2646)
        0:
            _2666 = f_lane0_ck;
        1:
            _2666 = f_lane1_ck;
        default:
            _2666 = _2650;
        endcase
    end
    assign _2656 = f_lane1_out & _2650;
    assign _2655 = ~ f_lane1_out;
    assign _2653 = ~ f_lane0_out;
    assign _2654 = _2653 & _2650;
    assign _2652 = f_lane0_out & _2650;
    assign _2651 = ~ f_lane0_out;
    assign _6981 = _6980[3:0];
    assign _6983 = { _6981,
                     _2754 };
    assign _6977 = _6976[5:0];
    assign _6979 = { _6977,
                     _2842 };
    assign _6973 = f_tx_sr[6:0];
    assign _6975 = { _6973,
                     _588 };
    assign _6972 = f_w_tx_pin[0:0];
    assign _6976 = _6972 ? _6975 : f_tx_sr;
    assign _6971 = f_w_tx_pin[1:1];
    assign _6980 = _6971 ? _6979 : _6976;
    assign _6970 = f_w_tx_pin[2:2];
    assign _6984 = _6970 ? _6983 : _6980;
    assign _6985 = _6984 & _4290;
    assign _4286 = _4285[3:0];
    assign _4288 = { _4286,
                     _2754 };
    assign _4282 = _4281[5:0];
    assign _4284 = { _4282,
                     _2842 };
    assign _4278 = _4277[6:0];
    assign _4280 = { _4278,
                     _588 };
    assign _4275 = 8'b00001111;
    assign _4274 = 8'b00000011;
    always @* begin
        case (_4272)
        0:
            _4277 = _1331;
        1:
            _4277 = _4274;
        2:
            _4277 = _4275;
        default:
            _4277 = _1327;
        endcase
    end
    assign _4267 = f_w_tx_pin[0:0];
    assign _4281 = _4267 ? _4280 : _4277;
    assign _4266 = f_w_tx_pin[1:1];
    assign _4285 = _4266 ? _4284 : _4281;
    assign _4265 = f_w_tx_pin[2:2];
    assign _4289 = _4265 ? _4288 : _4285;
    assign _4252 = ~ f_entry_now;
    assign f_a_tx_en = _4252 & _4257;
    assign _4290 = f_a_tx_en ? _4289 : _615;
    assign _6968 = ~ _4290;
    assign _6964 = _1556[15:8];
    assign _6962 = _2044[78:71];
    assign _6961 = _2038[78:71];
    assign _6960 = _2032[78:71];
    assign _6959 = _1492[78:71];
    always @* begin
        case (f_winner)
        0:
            _6963 = _6959;
        1:
            _6963 = _6960;
        2:
            _6963 = _6961;
        default:
            _6963 = _6962;
        endcase
    end
    assign _6965 = f_entry_now ? _6964 : _6963;
    assign _6966 = _6965 & f_a_mask;
    assign _4239 = _1556[7:0];
    assign _4237 = _2044[70:63];
    assign _4236 = _2038[70:63];
    assign _4235 = _2032[70:63];
    assign _4234 = _1492[70:63];
    always @* begin
        case (f_winner)
        0:
            _4238 = _4234;
        1:
            _4238 = _4235;
        2:
            _4238 = _4236;
        default:
            _4238 = _4237;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4239 : _4238;
    assign _6957 = ~ f_a_mask;
    assign _6958 = f_pout & _6957;
    assign _6967 = _6958 | _6966;
    assign _6969 = _6967 & _6968;
    assign _6986 = _6969 | _6985;
    assign _4231 = _1973 == _2842;
    assign f_drive = _4231 | _1975;
    assign _4233 = f_act_en & f_drive;
    assign _6987 = _4233 ? _6986 : f_pout;
    assign _152 = host_cover_en;
    assign _154 = host_trace_en;
    assign _540 = _154 & _152;
    assign _541 = ~ _540;
    assign _536 = { gnd,
                    _233 };
    assign _537 = _536 < _534;
    assign _531 = { gnd,
                    _231 };
    assign _535 = _531 < _534;
    assign _538 = _535 & _537;
    assign _156 = host_crc_expect;
    assign _6950 = 32'b11111111111111111111111111111111;
    assign _4458 = 32'b11101101101110001000001100100000;
    assign _4456 = _4450[31:1];
    assign _4457 = { _588,
                     _4456 };
    assign _4459 = _4457 ^ _4458;
    assign _4453 = _4450[31:1];
    assign _4454 = { _588,
                     _4453 };
    assign _4446 = _4440[31:1];
    assign _4447 = { _588,
                     _4446 };
    assign _4449 = _4447 ^ _4458;
    assign _4443 = _4440[31:1];
    assign _4444 = { _588,
                     _4443 };
    assign _4436 = _4430[31:1];
    assign _4437 = { _588,
                     _4436 };
    assign _4439 = _4437 ^ _4458;
    assign _4433 = _4430[31:1];
    assign _4434 = { _588,
                     _4433 };
    assign _4426 = _4420[31:1];
    assign _4427 = { _588,
                     _4426 };
    assign _4429 = _4427 ^ _4458;
    assign _4423 = _4420[31:1];
    assign _4424 = { _588,
                     _4423 };
    assign _4416 = _4410[31:1];
    assign _4417 = { _588,
                     _4416 };
    assign _4419 = _4417 ^ _4458;
    assign _4413 = _4410[31:1];
    assign _4414 = { _588,
                     _4413 };
    assign _4406 = _4400[31:1];
    assign _4407 = { _588,
                     _4406 };
    assign _4409 = _4407 ^ _4458;
    assign _4403 = _4400[31:1];
    assign _4404 = { _588,
                     _4403 };
    assign _4396 = _4390[31:1];
    assign _4397 = { _588,
                     _4396 };
    assign _4399 = _4397 ^ _4458;
    assign _4393 = _4390[31:1];
    assign _4394 = { _588,
                     _4393 };
    assign _4386 = _4380[31:1];
    assign _4387 = { _588,
                     _4386 };
    assign _4389 = _4387 ^ _4458;
    assign _4383 = _4380[31:1];
    assign _4384 = { _588,
                     _4383 };
    assign _4377 = _490[127:120];
    assign _4376 = _490[119:112];
    assign _4375 = _490[111:104];
    assign _4374 = _490[103:96];
    assign _4373 = _490[95:88];
    assign _4372 = _490[87:80];
    assign _4371 = _490[79:72];
    assign _4370 = _490[71:64];
    assign _4369 = _490[63:56];
    assign _4368 = _490[55:48];
    assign _4367 = _490[47:40];
    assign _4366 = _490[39:32];
    assign _4365 = _490[31:24];
    assign _4364 = _490[23:16];
    assign _4363 = _490[15:8];
    assign _4362 = _490[7:0];
    assign _4359 = f_sw_cnt[3:0];
    assign _4361 = _4359 - _3947;
    always @* begin
        case (_4361)
        0:
            _4378 = _4362;
        1:
            _4378 = _4363;
        2:
            _4378 = _4364;
        3:
            _4378 = _4365;
        4:
            _4378 = _4366;
        5:
            _4378 = _4367;
        6:
            _4378 = _4368;
        7:
            _4378 = _4369;
        8:
            _4378 = _4370;
        9:
            _4378 = _4371;
        10:
            _4378 = _4372;
        11:
            _4378 = _4373;
        12:
            _4378 = _4374;
        13:
            _4378 = _4375;
        14:
            _4378 = _4376;
        default:
            _4378 = _4377;
        endcase
    end
    assign _4379 = { _3315,
                     _4378 };
    assign _4356 = f_sw_cnt == _3346;
    assign _4357 = ~ _4356;
    assign _4461 = _4357 ? _4460 : _4351;
    assign _4351 = _4346 ? _6950 : _4349;
    assign _4462 = f_sweeping ? _4461 : _4351;
    assign _157 = _4462;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4349 <= _6950;
        else
            _4349 <= _157;
    end
    assign _4380 = _4349 ^ _4379;
    assign _4381 = _4380[0:0];
    assign _4390 = _4381 ? _4389 : _4384;
    assign _4391 = _4390[0:0];
    assign _4400 = _4391 ? _4399 : _4394;
    assign _4401 = _4400[0:0];
    assign _4410 = _4401 ? _4409 : _4404;
    assign _4411 = _4410[0:0];
    assign _4420 = _4411 ? _4419 : _4414;
    assign _4421 = _4420[0:0];
    assign _4430 = _4421 ? _4429 : _4424;
    assign _4431 = _4430[0:0];
    assign _4440 = _4431 ? _4439 : _4434;
    assign _4441 = _4440[0:0];
    assign _4450 = _4441 ? _4449 : _4444;
    assign _4451 = _4450[0:0];
    assign _4460 = _4451 ? _4459 : _4454;
    assign _6951 = _4460 ^ _6950;
    assign f_sw_match = _6951 == _156;
    assign _6953 = f_sw_last ? f_sw_match : _6949;
    assign _6955 = _6937 ? _588 : _6953;
    assign _6944 = f_store_we | _159;
    assign _6945 = _6944 | f_spec_we;
    assign _6947 = _6945 ? _588 : f_image_valid;
    assign _6949 = _4346 ? _588 : _6947;
    assign f_sw_last = f_sw_cnt == _3134;
    assign _6940 = f_sw_last ? _588 : _6933;
    assign _159 = host_crc_expect_we;
    assign _6934 = _518 | _489;
    assign _6935 = _6934 | _159;
    assign _6936 = _6935 | f_spec_we;
    assign _6937 = f_sweeping & _6936;
    assign _6942 = _6937 ? _588 : _6940;
    assign _4345 = ~ f_sweeping;
    assign _6926 = f_entry_now ? _3402 : _548;
    assign _6922 = _5453 ? _2791 : _548;
    assign _6913 = f_policy == _2763;
    assign _6915 = _6913 ? _2842 : _548;
    assign _6912 = f_policy == _3402;
    assign _6917 = _6912 ? _2791 : _6915;
    assign _6911 = f_policy == _2842;
    assign _6919 = _6911 ? _2842 : _6917;
    assign _6920 = f_viol_now ? _6919 : _548;
    assign _2529 = f_chgmask3 & f_multi_eff;
    assign _2531 = _2529 == _615;
    assign _2522 = _2474 == _3328;
    assign _2517 = 16'b0000000000000000;
    assign _2518 = _2474 == _2517;
    assign _2519 = _2518 & _2499;
    assign _2516 = _2396 == _2470;
    assign _2520 = _2516 | _2519;
    assign _2523 = _2395 ? _2522 : _2520;
    assign _2513 = _2002[3:0];
    assign _2515 = _2513 == _2754;
    assign _2524 = _2515 | _2523;
    assign _2511 = _2474 == _3328;
    assign _2507 = _2474 == _2517;
    assign _2508 = _2507 & _2499;
    assign _2505 = _2396 == _2470;
    assign _2509 = _2505 | _2508;
    assign _2512 = _2395 ? _2511 : _2509;
    assign _2503 = _2456 == _3328;
    assign _2498 = { _3346,
                     f_adjage3 };
    assign _2499 = _2393 < _2498;
    assign _2493 = _2456 == _2517;
    assign _2500 = _2493 & _2499;
    assign _2491 = _2396 == _2453;
    assign _2501 = _2491 | _2500;
    assign _2504 = _2395 ? _2503 : _2501;
    assign _2490 = _2044[104:103];
    always @* begin
        case (_2490)
        0:
            _2525 = vdd;
        1:
            _2525 = _2504;
        2:
            _2525 = _2512;
        default:
            _2525 = _2524;
        endcase
    end
    assign _2489 = ~ _1975;
    assign _2526 = _2489 | _2525;
    assign _2482 = _2044[62:62];
    assign _2481 = _2479 == _2754;
    assign _2483 = _2481 & _2482;
    assign _2484 = _2483 & f_tx_last;
    assign _2485 = ~ _2484;
    assign _2479 = _2044[61:58];
    always @* begin
        case (_2479)
        0:
            _2486 = _2485;
        1:
            _2486 = _1888;
        2:
            _2486 = _1892;
        3:
            _2486 = _1896;
        4:
            _2486 = f_tx_empty;
        5:
            _2486 = _1306;
        6:
            _2486 = f_flag6;
        7:
            _2486 = f_match_a;
        8:
            _2486 = _686;
        9:
            _2486 = _1202;
        10:
            _2486 = _1205;
        11:
            _2486 = _1208;
        12:
            _2486 = _965;
        13:
            _2486 = f_flag13;
        14:
            _2486 = _1962;
        default:
            _2486 = f_flag15;
        endcase
    end
    assign _2487 = _2486 ^ _2482;
    assign _2474 = _2044[57:42];
    assign _2476 = _2474 == _3328;
    assign _2469 = 17'b00000000000000000;
    assign _2464 = _490[73:58];
    assign _2463 = _1481[73:58];
    assign _2461 = f_beat == _872;
    assign _2462 = f_in_fetch & _2461;
    assign _2465 = _2462 ? _2464 : _2463;
    assign _2466 = { gnd,
                     _2465 };
    assign _2467 = _2466 + _2449;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2470 <= _2469;
        else
            _2470 <= _2467;
    end
    assign _2471 = _2470 < _2396;
    assign _2472 = ~ _2471;
    assign _2456 = _2044[41:26];
    assign _2458 = _2456 == _2517;
    assign _2404 = 14'b00000000000000;
    assign _2449 = { _2404,
                     _2448 };
    assign _2401 = _490[57:42];
    assign _2400 = _1481[57:42];
    assign _2398 = f_beat == _872;
    assign _2399 = f_in_fetch & _2398;
    assign _2402 = _2399 ? _2401 : _2400;
    assign _2403 = { gnd,
                     _2402 };
    assign _2450 = _2403 + _2449;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2453 <= _2469;
        else
            _2453 <= _2450;
    end
    assign _2396 = { gnd,
                     _2393 };
    assign _2454 = _2396 < _2453;
    assign _2455 = ~ _2454;
    assign _2459 = _2455 | _2458;
    assign _2473 = _2459 & _2472;
    assign _2392 = _2044[25:24];
    always @* begin
        case (_2392)
        0:
            _2393 = f_clk0;
        1:
            _2393 = _1525;
        2:
            _2393 = _1528;
        default:
            _2393 = _1528;
        endcase
    end
    assign _2395 = _2393 == _3328;
    assign _2477 = _2395 ? _2476 : _2473;
    assign _2386 = f_changed_all & f_chgmask3;
    assign _2388 = _2386 == _615;
    assign _2389 = ~ _2388;
    assign _2385 = f_chgmask3 == _615;
    assign _2390 = _2385 | _2389;
    assign _2379 = _2044[7:0];
    assign _2377 = _2044[15:8];
    assign _2378 = f_pins_s ^ _2377;
    assign _2380 = _2378 & _2379;
    assign _2382 = _2380 == _615;
    assign _2383 = f_valid3 & _2382;
    assign _2391 = _2383 & _2390;
    assign _2478 = _2391 & _2477;
    assign _2488 = _2478 & _2487;
    assign _2527 = _2488 & _2526;
    assign _2528 = f_in_eval & _2527;
    assign _2532 = _2528 & _2531;
    assign f_fire3 = _2532 & _2059;
    assign _2024 = f_chgmask0 & f_multi_eff;
    assign _2026 = _2024 == _615;
    assign _2012 = _1872 == _3328;
    assign _2008 = _1872 == _2517;
    assign _2009 = _2008 & _1986;
    assign _2006 = _1532 == _1868;
    assign _2010 = _2006 | _2009;
    assign _2013 = _1531 ? _2012 : _2010;
    assign _2003 = _2002[3:0];
    assign _2005 = _2003 == _2754;
    assign _2014 = _2005 | _2013;
    assign _1998 = _1872 == _3328;
    assign _1994 = _1872 == _2517;
    assign _1995 = _1994 & _1986;
    assign _1992 = _1532 == _1868;
    assign _1996 = _1992 | _1995;
    assign _1999 = _1531 ? _1998 : _1996;
    assign _1990 = _1854 == _3328;
    assign _1985 = { _3346,
                     f_adjage0 };
    assign _1986 = _1529 < _1985;
    assign _1980 = _1854 == _2517;
    assign _1987 = _1980 & _1986;
    assign _1978 = _1532 == _1851;
    assign _1988 = _1978 | _1987;
    assign _1991 = _1531 ? _1990 : _1988;
    assign _1977 = _1492[104:103];
    always @* begin
        case (_1977)
        0:
            _2015 = vdd;
        1:
            _2015 = _1991;
        2:
            _2015 = _1999;
        default:
            _2015 = _2014;
        endcase
    end
    assign _1976 = ~ _1975;
    assign _2016 = _1976 | _2015;
    assign _1880 = _1492[62:62];
    assign _1879 = _1877 == _2754;
    assign _1881 = _1879 & _1880;
    assign _1885 = _1881 & f_tx_last;
    assign _1886 = ~ _1885;
    assign _1877 = _1492[61:58];
    always @* begin
        case (_1877)
        0:
            _1968 = _1886;
        1:
            _1968 = _1888;
        2:
            _1968 = _1892;
        3:
            _1968 = _1896;
        4:
            _1968 = f_tx_empty;
        5:
            _1968 = _1306;
        6:
            _1968 = f_flag6;
        7:
            _1968 = f_match_a;
        8:
            _1968 = _686;
        9:
            _1968 = _1202;
        10:
            _1968 = _1205;
        11:
            _1968 = _1208;
        12:
            _1968 = _965;
        13:
            _1968 = f_flag13;
        14:
            _1968 = _1962;
        default:
            _1968 = f_flag15;
        endcase
    end
    assign _1969 = _1968 ^ _1880;
    assign _1872 = _1492[57:42];
    assign _1874 = _1872 == _3328;
    assign _1862 = _490[121:106];
    assign _1861 = _1490[121:106];
    assign _1859 = f_beat == _910;
    assign _1860 = f_in_fetch & _1859;
    assign _1863 = _1860 ? _1862 : _1861;
    assign _1864 = { gnd,
                     _1863 };
    assign _1865 = _1864 + _1847;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1868 <= _2469;
        else
            _1868 <= _1865;
    end
    assign _1869 = _1868 < _1532;
    assign _1870 = ~ _1869;
    assign _1854 = _1492[41:26];
    assign _1856 = _1854 == _2517;
    assign _1847 = { _2404,
                     _1846 };
    assign _1537 = _490[105:90];
    assign _1536 = _1490[105:90];
    assign _1534 = f_beat == _910;
    assign _1535 = f_in_fetch & _1534;
    assign _1538 = _1535 ? _1537 : _1536;
    assign _1539 = { gnd,
                     _1538 };
    assign _1848 = _1539 + _1847;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1851 <= _2469;
        else
            _1851 <= _1848;
    end
    assign _1532 = { gnd,
                     _1529 };
    assign _1852 = _1532 < _1851;
    assign _1853 = ~ _1852;
    assign _1857 = _1853 | _1856;
    assign _1871 = _1857 & _1870;
    assign _1519 = _1492[25:24];
    always @* begin
        case (_1519)
        0:
            _1529 = f_clk0;
        1:
            _1529 = _1525;
        2:
            _1529 = _1528;
        default:
            _1529 = _1528;
        endcase
    end
    assign _1531 = _1529 == _3328;
    assign _1875 = _1531 ? _1874 : _1871;
    assign _1513 = f_changed_all & f_chgmask0;
    assign _1515 = _1513 == _615;
    assign _1516 = ~ _1515;
    assign _1503 = f_chgmask0 == _615;
    assign _1517 = _1503 | _1516;
    assign _1496 = _1492[7:0];
    assign _1494 = _1492[15:8];
    assign _1495 = f_pins_s ^ _1494;
    assign _1497 = _1495 & _1496;
    assign _1499 = _1497 == _615;
    assign _1480 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6896 = f_beat + _910;
    assign _6892 = _5453 ? _869 : f_beat;
    assign _6887 = f_policy == _3402;
    assign _6889 = _6887 ? _869 : f_beat;
    assign _2824 = f_changed_all & f_watch;
    assign _2826 = _2824 == _615;
    assign _2827 = ~ _2826;
    assign _2822 = ~ _2534;
    assign _2823 = f_in_eval & _2822;
    assign f_unexp_now = _2823 & _2827;
    assign _4466 = ~ f_amb_now;
    assign _4467 = _2821 & _4466;
    assign _4469 = _4467 ? _590 : _4465;
    assign _4470 = _2534 ? _4465 : _4469;
    assign _4465 = f_act_en ? _588 : _2819;
    assign _4463 = _548 == _3402;
    assign _4471 = _4463 ? _4470 : _4465;
    assign _160 = _4471;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2819 <= _588;
        else
            _2819 <= _160;
    end
    assign _2820 = ~ _2819;
    assign _6881 = { _3346,
                     _5361 };
    assign _6877 = f_pre_fix & f_tick;
    assign _6876 = 15'b000000000000000;
    assign _6878 = { _6876,
                     _6877 };
    assign _6873 = 16'b0000000000000001;
    assign _6874 = f_clk0 + _6873;
    assign _6870 = f_clk0 == _3328;
    assign _6871 = ~ _6870;
    assign _6872 = f_tick & _6871;
    assign _6875 = _6872 ? _6874 : f_clk0;
    assign _6867 = f_ent_rst[0:0];
    assign _6868 = f_pre_fix & _6867;
    assign _6879 = _6868 ? _6878 : _6875;
    assign _5338 = _1556[26:24];
    assign _5336 = _2044[93:91];
    assign _5335 = _2038[93:91];
    assign _5334 = _2032[93:91];
    assign _5333 = _1492[93:91];
    assign _2371 = f_chgmask2 & f_multi_eff;
    assign _2373 = _2371 == _615;
    assign _2364 = _2316 == _3328;
    assign _2360 = _2316 == _2517;
    assign _2361 = _2360 & _2341;
    assign _2358 = _2238 == _2312;
    assign _2362 = _2358 | _2361;
    assign _2365 = _2237 ? _2364 : _2362;
    assign _2355 = _2002[3:0];
    assign _2357 = _2355 == _2754;
    assign _2366 = _2357 | _2365;
    assign _2353 = _2316 == _3328;
    assign _2349 = _2316 == _2517;
    assign _2350 = _2349 & _2341;
    assign _2347 = _2238 == _2312;
    assign _2351 = _2347 | _2350;
    assign _2354 = _2237 ? _2353 : _2351;
    assign _2345 = _2298 == _3328;
    assign _2340 = { _3346,
                     f_adjage2 };
    assign _2341 = _2235 < _2340;
    assign _2335 = _2298 == _2517;
    assign _2342 = _2335 & _2341;
    assign _2333 = _2238 == _2295;
    assign _2343 = _2333 | _2342;
    assign _2346 = _2237 ? _2345 : _2343;
    assign _2332 = _2038[104:103];
    always @* begin
        case (_2332)
        0:
            _2367 = vdd;
        1:
            _2367 = _2346;
        2:
            _2367 = _2354;
        default:
            _2367 = _2366;
        endcase
    end
    assign _2331 = ~ _1975;
    assign _2368 = _2331 | _2367;
    assign _2324 = _2038[62:62];
    assign _2323 = _2321 == _2754;
    assign _2325 = _2323 & _2324;
    assign _2326 = _2325 & f_tx_last;
    assign _2327 = ~ _2326;
    assign _2321 = _2038[61:58];
    always @* begin
        case (_2321)
        0:
            _2328 = _2327;
        1:
            _2328 = _1888;
        2:
            _2328 = _1892;
        3:
            _2328 = _1896;
        4:
            _2328 = f_tx_empty;
        5:
            _2328 = _1306;
        6:
            _2328 = f_flag6;
        7:
            _2328 = f_match_a;
        8:
            _2328 = _686;
        9:
            _2328 = _1202;
        10:
            _2328 = _1205;
        11:
            _2328 = _1208;
        12:
            _2328 = _965;
        13:
            _2328 = f_flag13;
        14:
            _2328 = _1962;
        default:
            _2328 = f_flag15;
        endcase
    end
    assign _2329 = _2328 ^ _2324;
    assign _2316 = _2038[57:42];
    assign _2318 = _2316 == _3328;
    assign _2306 = _490[89:74];
    assign _2305 = _1484[89:74];
    assign _2303 = f_beat == _3148;
    assign _2304 = f_in_fetch & _2303;
    assign _2307 = _2304 ? _2306 : _2305;
    assign _2308 = { gnd,
                     _2307 };
    assign _2309 = _2308 + _2291;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2312 <= _2469;
        else
            _2312 <= _2309;
    end
    assign _2313 = _2312 < _2238;
    assign _2314 = ~ _2313;
    assign _2298 = _2038[41:26];
    assign _2300 = _2298 == _2517;
    assign _2291 = { _2404,
                     _2290 };
    assign _2243 = _490[73:58];
    assign _2242 = _1484[73:58];
    assign _2240 = f_beat == _3148;
    assign _2241 = f_in_fetch & _2240;
    assign _2244 = _2241 ? _2243 : _2242;
    assign _2245 = { gnd,
                     _2244 };
    assign _2292 = _2245 + _2291;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2295 <= _2469;
        else
            _2295 <= _2292;
    end
    assign _2238 = { gnd,
                     _2235 };
    assign _2296 = _2238 < _2295;
    assign _2297 = ~ _2296;
    assign _2301 = _2297 | _2300;
    assign _2315 = _2301 & _2314;
    assign _2234 = _2038[25:24];
    always @* begin
        case (_2234)
        0:
            _2235 = f_clk0;
        1:
            _2235 = _1525;
        2:
            _2235 = _1528;
        default:
            _2235 = _1528;
        endcase
    end
    assign _2237 = _2235 == _3328;
    assign _2319 = _2237 ? _2318 : _2315;
    assign _2228 = f_changed_all & f_chgmask2;
    assign _2230 = _2228 == _615;
    assign _2231 = ~ _2230;
    assign _2227 = f_chgmask2 == _615;
    assign _2232 = _2227 | _2231;
    assign _2221 = _2038[7:0];
    assign _2219 = _2038[15:8];
    assign _2220 = f_pins_s ^ _2219;
    assign _2222 = _2220 & _2221;
    assign _2224 = _2222 == _615;
    assign _2225 = f_valid2 & _2224;
    assign _2233 = _2225 & _2232;
    assign _2320 = _2233 & _2319;
    assign _2330 = _2320 & _2329;
    assign _2369 = _2330 & _2368;
    assign _2370 = f_in_eval & _2369;
    assign _2374 = _2370 & _2373;
    assign f_fire2 = _2374 & _2059;
    assign _2538 = f_fire2 ? _3402 : _2763;
    assign _2058 = f_policy == _2791;
    assign f_valid3 = _2044[111:111];
    assign _2048 = f_valid3 ? f_chgmask3 : _615;
    assign f_valid2 = _2038[111:111];
    assign _2042 = f_valid2 ? f_chgmask2 : _615;
    assign _2036 = f_valid1 ? f_chgmask1 : _615;
    assign _2030 = f_valid0 ? f_chgmask0 : _615;
    assign _2031 = f_watch | _2030;
    assign _2037 = _2031 | _2036;
    assign _2043 = _2037 | _2042;
    assign f_relevant = _2043 | _2048;
    assign _2050 = f_multi_eff & f_relevant;
    assign _2052 = _2050 == _615;
    assign _2053 = ~ _2052;
    assign f_amb_now = f_in_eval & _2053;
    assign _2055 = ~ f_amb_now;
    assign _2059 = _2055 | _2058;
    assign _2022 = f_changed & f_chg_now;
    assign _4476 = f_changed & f_chg_now;
    assign _4477 = _2021 | _4476;
    assign _4473 = _548 == _3402;
    assign _4475 = _4473 ? _615 : _2021;
    assign _4472 = _548 == _2791;
    assign _4478 = _4472 ? _4477 : _4475;
    assign _4480 = _542 ? _615 : _4478;
    assign _161 = _4480;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2021 <= _615;
        else
            _2021 <= _161;
    end
    assign f_multi_eff = _2021 | _2022;
    assign _2213 = f_chgmask1 & f_multi_eff;
    assign _2215 = _2213 == _615;
    assign _2206 = _2158 == _3328;
    assign _2202 = _2158 == _2517;
    assign _2203 = _2202 & _2183;
    assign _2200 = _2080 == _2154;
    assign _2204 = _2200 | _2203;
    assign _2207 = _2079 ? _2206 : _2204;
    assign _2000 = 16'b1010110011100001;
    assign _4485 = _2002[10:10];
    assign _4484 = _2002[12:12];
    assign _4486 = _4484 ^ _4485;
    assign _4483 = _2002[13:13];
    assign _4487 = _4483 ^ _4486;
    assign _4482 = _2002[15:15];
    assign _4488 = _4482 ^ _4487;
    assign _4481 = _2002[14:0];
    assign _4489 = { _4481,
                     _4488 };
    assign _162 = _4489;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2002 <= _2000;
        else
            _2002 <= _162;
    end
    assign _2197 = _2002[3:0];
    assign _2199 = _2197 == _2754;
    assign _2208 = _2199 | _2207;
    assign _2195 = _2158 == _3328;
    assign _2191 = _2158 == _2517;
    assign _2192 = _2191 & _2183;
    assign _2189 = _2080 == _2154;
    assign _2193 = _2189 | _2192;
    assign _2196 = _2079 ? _2195 : _2193;
    assign _2187 = _2140 == _3328;
    assign _2182 = { _3346,
                     f_adjage1 };
    assign _2183 = _2077 < _2182;
    assign _2177 = _2140 == _2517;
    assign _2184 = _2177 & _2183;
    assign _2175 = _2080 == _2137;
    assign _2185 = _2175 | _2184;
    assign _2188 = _2079 ? _2187 : _2185;
    assign _2174 = _2032[104:103];
    always @* begin
        case (_2174)
        0:
            _2209 = vdd;
        1:
            _2209 = _2188;
        2:
            _2209 = _2196;
        default:
            _2209 = _2208;
        endcase
    end
    assign _164 = host_role;
    assign _4490 = _542 ? _164 : _1973;
    assign _165 = _4490;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1973 <= _2842;
        else
            _1973 <= _165;
    end
    assign _1975 = _1973 == _3402;
    assign _2173 = ~ _1975;
    assign _2210 = _2173 | _2209;
    assign _167 = host_match_b;
    assign _1963 = f_rx_sr ^ _167;
    assign _1964 = _1963 & _185;
    assign _1966 = _1964 == _615;
    assign _4494 = _1182 ? _590 : _4492;
    assign _4492 = _1140 ? _590 : _1198;
    assign _4495 = _1125 ? _4494 : _4492;
    assign _4497 = _921 ? _588 : _4495;
    assign _4499 = _919 ? _588 : _4497;
    assign _168 = _4499;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1198 <= _588;
        else
            _1198 <= _168;
    end
    assign f_flag15 = _189 ? _1966 : _1198;
    assign _4997 = _4518[7:0];
    assign _4998 = _4997 == _4796;
    assign _4963 = _4518[7:0];
    assign _4964 = _4963 + _4796;
    assign _4965 = { _615,
                     _4964 };
    assign _4959 = 16'b1010000000000001;
    assign _4957 = _4951[15:1];
    assign _4958 = { _588,
                     _4957 };
    assign _4960 = _4958 ^ _4959;
    assign _4954 = _4951[15:1];
    assign _4955 = { _588,
                     _4954 };
    assign _4947 = _4941[15:1];
    assign _4948 = { _588,
                     _4947 };
    assign _4950 = _4948 ^ _4959;
    assign _4944 = _4941[15:1];
    assign _4945 = { _588,
                     _4944 };
    assign _4937 = _4931[15:1];
    assign _4938 = { _588,
                     _4937 };
    assign _4940 = _4938 ^ _4959;
    assign _4934 = _4931[15:1];
    assign _4935 = { _588,
                     _4934 };
    assign _4927 = _4921[15:1];
    assign _4928 = { _588,
                     _4927 };
    assign _4930 = _4928 ^ _4959;
    assign _4924 = _4921[15:1];
    assign _4925 = { _588,
                     _4924 };
    assign _4917 = _4911[15:1];
    assign _4918 = { _588,
                     _4917 };
    assign _4920 = _4918 ^ _4959;
    assign _4914 = _4911[15:1];
    assign _4915 = { _588,
                     _4914 };
    assign _4907 = _4901[15:1];
    assign _4908 = { _588,
                     _4907 };
    assign _4910 = _4908 ^ _4959;
    assign _4904 = _4901[15:1];
    assign _4905 = { _588,
                     _4904 };
    assign _4897 = _4891[15:1];
    assign _4898 = { _588,
                     _4897 };
    assign _4900 = _4898 ^ _4959;
    assign _4894 = _4891[15:1];
    assign _4895 = { _588,
                     _4894 };
    assign _4887 = _4881[15:1];
    assign _4888 = { _588,
                     _4887 };
    assign _4890 = _4888 ^ _4959;
    assign _4884 = _4881[15:1];
    assign _4885 = { _588,
                     _4884 };
    assign _4880 = { _615,
                     _4796 };
    assign _4881 = _4518 ^ _4880;
    assign _4882 = _4881[0:0];
    assign _4891 = _4882 ? _4890 : _4885;
    assign _4892 = _4891[0:0];
    assign _4901 = _4892 ? _4900 : _4895;
    assign _4902 = _4901[0:0];
    assign _4911 = _4902 ? _4910 : _4905;
    assign _4912 = _4911[0:0];
    assign _4921 = _4912 ? _4920 : _4915;
    assign _4922 = _4921[0:0];
    assign _4931 = _4922 ? _4930 : _4925;
    assign _4932 = _4931[0:0];
    assign _4941 = _4932 ? _4940 : _4935;
    assign _4942 = _4941[0:0];
    assign _4951 = _4942 ? _4950 : _4945;
    assign _4952 = _4951[0:0];
    assign _4961 = _4952 ? _4960 : _4955;
    assign _4875 = 8'b00000111;
    assign _4872 = _4867[6:0];
    assign _4874 = { _4872,
                     _588 };
    assign _4876 = _4874 ^ _4875;
    assign _4869 = _4867[6:0];
    assign _4871 = { _4869,
                     _588 };
    assign _4862 = _4857[6:0];
    assign _4864 = { _4862,
                     _588 };
    assign _4866 = _4864 ^ _4875;
    assign _4859 = _4857[6:0];
    assign _4861 = { _4859,
                     _588 };
    assign _4852 = _4847[6:0];
    assign _4854 = { _4852,
                     _588 };
    assign _4856 = _4854 ^ _4875;
    assign _4849 = _4847[6:0];
    assign _4851 = { _4849,
                     _588 };
    assign _4842 = _4837[6:0];
    assign _4844 = { _4842,
                     _588 };
    assign _4846 = _4844 ^ _4875;
    assign _4839 = _4837[6:0];
    assign _4841 = { _4839,
                     _588 };
    assign _4832 = _4827[6:0];
    assign _4834 = { _4832,
                     _588 };
    assign _4836 = _4834 ^ _4875;
    assign _4829 = _4827[6:0];
    assign _4831 = { _4829,
                     _588 };
    assign _4822 = _4817[6:0];
    assign _4824 = { _4822,
                     _588 };
    assign _4826 = _4824 ^ _4875;
    assign _4819 = _4817[6:0];
    assign _4821 = { _4819,
                     _588 };
    assign _4812 = _4807[6:0];
    assign _4814 = { _4812,
                     _588 };
    assign _4816 = _4814 ^ _4875;
    assign _4809 = _4807[6:0];
    assign _4811 = { _4809,
                     _588 };
    assign _4802 = _4797[6:0];
    assign _4804 = { _4802,
                     _588 };
    assign _4806 = _4804 ^ _4875;
    assign _4799 = _4797[6:0];
    assign _4801 = { _4799,
                     _588 };
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4795 <= _615;
        else
            _4795 <= _4792;
    end
    assign _4521 = _174[2:2];
    assign _4796 = _4521 ? _4795 : f_eng_d;
    assign _4520 = _4518[7:0];
    assign _4797 = _4520 ^ _4796;
    assign _4798 = _4797[7:7];
    assign _4807 = _4798 ? _4806 : _4801;
    assign _4808 = _4807[7:7];
    assign _4817 = _4808 ? _4816 : _4811;
    assign _4818 = _4817[7:7];
    assign _4827 = _4818 ? _4826 : _4821;
    assign _4828 = _4827[7:7];
    assign _4837 = _4828 ? _4836 : _4831;
    assign _4838 = _4837[7:7];
    assign _4847 = _4838 ? _4846 : _4841;
    assign _4848 = _4847[7:7];
    assign _4857 = _4848 ? _4856 : _4851;
    assign _4858 = _4857[7:7];
    assign _4867 = _4858 ? _4866 : _4861;
    assign _4868 = _4867[7:7];
    assign _4877 = _4868 ? _4876 : _4871;
    assign _4878 = { _615,
                     _4877 };
    assign _4514 = _4500 == _3402;
    assign _4517 = _4514 ? _3328 : _2517;
    assign _4969 = _4500 == _2842;
    assign _4971 = _4969 ? _2517 : _4517;
    assign _4967 = _4509 ? _4966 : _600;
    assign _4972 = _4503 ? _4971 : _4967;
    assign _169 = _4972;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _600 <= _2517;
        else
            _600 <= _169;
    end
    assign _4988 = _4509 ? _588 : _4512;
    assign _4984 = f_w_rx_pin[2:2];
    assign _4982 = f_w_rx_op == _2842;
    assign _4983 = _2534 & _4982;
    assign _4985 = _4983 & _4984;
    assign _4980 = _4979 | _298;
    assign _4986 = _4980 | _4985;
    assign _4990 = _4986 ? _590 : _4988;
    assign _4992 = _4503 ? _588 : _4990;
    assign _170 = _4992;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4512 <= _588;
        else
            _4512 <= _170;
    end
    assign _4518 = _4512 ? _4517 : _600;
    always @* begin
        case (_4500)
        0:
            _4966 = _4518;
        1:
            _4966 = _4878;
        2:
            _4966 = _4961;
        default:
            _4966 = _4965;
        endcase
    end
    assign _4996 = _4966 == _2517;
    assign _4994 = _4500 == _2763;
    assign _4999 = _4994 ? _4998 : _4996;
    assign _4505 = f_act_en & _3029;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4508 <= _588;
        else
            _4508 <= _4505;
    end
    assign _4504 = _174[2:2];
    assign _4509 = _4504 ? _4508 : f_eng_push;
    assign _5000 = _4509 ? _4999 : _1961;
    assign _4500 = _174[1:0];
    assign _4502 = _4500 == _2842;
    assign _4503 = _542 | _4502;
    assign _5002 = _4503 ? _588 : _5000;
    assign _171 = _5002;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1961 <= _588;
        else
            _1961 <= _171;
    end
    assign _5016 = _5014 ? _590 : _1195;
    assign _5017 = _1339 ? _5016 : _1195;
    assign _5018 = _1182 ? _1195 : _5017;
    assign _5019 = _1125 ? _5018 : _1195;
    assign _5021 = _921 ? _588 : _5019;
    assign _5023 = _919 ? _588 : _5021;
    assign _172 = _5023;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1195 <= _588;
        else
            _1195 <= _172;
    end
    assign _174 = host_crc_cfg;
    assign _1955 = _174[1:0];
    assign _1957 = _1955 == _2842;
    assign _1958 = ~ _1957;
    assign _1962 = _1958 ? _1961 : _1195;
    assign _5024 = _2569 ? _4579 : f_prev_rx;
    assign _5026 = _542 ? _615 : _5024;
    assign _175 = _5026;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_prev_rx <= _615;
        else
            f_prev_rx <= _175;
    end
    assign _1949 = ~ f_prev_rx;
    assign _1950 = f_rx_sr ^ _1949;
    assign _1951 = _1950 & _185;
    assign _1953 = _1951 == _615;
    assign _5071 = 32'b11000111000001001101110101111011;
    assign _5072 = g_crc == _5071;
    assign _5066 = g_crc[31:16];
    assign _5067 = _5066 ^ _379;
    assign _5068 = _5067 & _377;
    assign _5070 = _5068 == _2517;
    assign _5073 = _375 ? _5072 : _5070;
    assign _5041 = _1173 == _5040;
    assign _5042 = ~ _5041;
    assign _5044 = _5035 ? _5043 : g_crc_bad;
    assign _5045 = _1339 ? _5044 : g_crc_bad;
    assign _5046 = _1182 ? g_crc_bad : _5045;
    assign _5047 = _1125 ? _5046 : g_crc_bad;
    assign _5049 = _921 ? _588 : _5047;
    assign _176 = _5049;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_crc_bad <= _588;
        else
            g_crc_bad <= _176;
    end
    assign _5043 = g_crc_bad | _5042;
    assign _5060 = ~ _5043;
    assign _5058 = 6'b000001;
    assign _5059 = g_left == _5058;
    assign _5061 = _5059 ? _5060 : _1192;
    assign _5062 = _5035 ? _5061 : _1192;
    assign _5063 = _1339 ? _5062 : _1192;
    assign _5064 = _1182 ? _1192 : _5063;
    assign _5065 = _1125 ? _5064 : _1192;
    assign _5053 = ~ _919;
    assign _5051 = ~ _921;
    assign _5050 = g_rx_push & _393;
    assign _5052 = _5050 & _5051;
    assign _5054 = _5052 & _5053;
    assign _177 = _5054;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_resid_chk <= _588;
        else
            g_resid_chk <= _177;
    end
    assign _5074 = g_resid_chk ? _5073 : _5065;
    assign _5076 = _921 ? _588 : _5074;
    assign _5078 = _919 ? _588 : _5076;
    assign _178 = _5078;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1192 <= _588;
        else
            _1192 <= _178;
    end
    assign f_flag13 = _189 ? _1953 : _1192;
    assign _5082 = _909 ? _590 : _5080;
    assign _5080 = _867 ? _590 : _1208;
    assign _5083 = _852 ? _5082 : _5080;
    assign _5085 = _642 ? _588 : _5083;
    assign _5087 = _640 ? _588 : _5085;
    assign _179 = _5087;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1208 <= _588;
        else
            _1208 <= _179;
    end
    assign _5101 = _5099 ? _590 : _1205;
    assign _5102 = _1211 ? _5101 : _1205;
    assign _5103 = _909 ? _1205 : _5102;
    assign _5104 = _852 ? _5103 : _1205;
    assign _5106 = _642 ? _588 : _5104;
    assign _5108 = _640 ? _588 : _5106;
    assign _180 = _5108;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1205 <= _588;
        else
            _1205 <= _180;
    end
    assign _5154 = g_crc_0 == _5071;
    assign _5148 = g_crc_0[31:16];
    assign _5149 = _5148 ^ _444;
    assign _5150 = _5149 & _442;
    assign _5152 = _5150 == _2517;
    assign _5155 = _440 ? _5154 : _5152;
    assign _5123 = _900 == _5122;
    assign _5124 = ~ _5123;
    assign _5126 = _5117 ? _5125 : g_crc_bad_0;
    assign _5127 = _1211 ? _5126 : g_crc_bad_0;
    assign _5128 = _909 ? g_crc_bad_0 : _5127;
    assign _5129 = _852 ? _5128 : g_crc_bad_0;
    assign _5131 = _642 ? _588 : _5129;
    assign _181 = _5131;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_crc_bad_0 <= _588;
        else
            g_crc_bad_0 <= _181;
    end
    assign _5125 = g_crc_bad_0 | _5124;
    assign _5142 = ~ _5125;
    assign _5141 = g_left_0 == _5058;
    assign _5143 = _5141 ? _5142 : _1202;
    assign _5144 = _5117 ? _5143 : _1202;
    assign _5145 = _1211 ? _5144 : _1202;
    assign _5146 = _909 ? _1202 : _5145;
    assign _5147 = _852 ? _5146 : _1202;
    assign _5135 = ~ _640;
    assign _5133 = ~ _642;
    assign _5132 = g_rx_push_0 & _460;
    assign _5134 = _5132 & _5133;
    assign _5136 = _5134 & _5135;
    assign _182 = _5136;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_resid_chk_0 <= _588;
        else
            g_resid_chk_0 <= _182;
    end
    assign _5156 = g_resid_chk_0 ? _5155 : _5147;
    assign _5158 = _642 ? _588 : _5156;
    assign _5160 = _640 ? _588 : _5158;
    assign _183 = _5160;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1202 <= _588;
        else
            _1202 <= _183;
    end
    assign _185 = host_match_mask;
    assign _1941 = 8'b11111110;
    assign _1942 = _189 ? _185 : _1941;
    assign _187 = host_match_addr;
    assign _1937 = _187[6:0];
    assign _1938 = { _1937,
                     gnd };
    assign _189 = host_match8;
    assign _1939 = _189 ? _187 : _1938;
    assign _1940 = f_rx_sr ^ _1939;
    assign _1943 = _1940 & _1942;
    assign f_match_a = _1943 == _615;
    assign _1933 = _1919[7:7];
    assign _1931 = _1919[6:6];
    assign _1929 = _1919[5:5];
    assign _1927 = _1919[4:4];
    assign _1925 = _1919[3:3];
    assign _1923 = _1919[2:2];
    assign _1921 = _1919[1:1];
    assign _5175 = f_w_rx_op == _3402;
    assign _5173 = f_w_rx_op == _2791;
    assign _5176 = _5173 | _5175;
    assign _5177 = _2534 & _5176;
    assign _5224 = _5177 ? _5223 : _615;
    assign _5226 = _5171 ? _615 : _5224;
    assign _190 = _5226;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1919 <= _615;
        else
            _1919 <= _190;
    end
    assign _1920 = _1919[0:0];
    assign _1922 = _1920 ^ _1921;
    assign _1924 = _1922 ^ _1923;
    assign _1926 = _1924 ^ _1925;
    assign _1928 = _1926 ^ _1927;
    assign _1930 = _1928 ^ _1929;
    assign _1932 = _1930 ^ _1931;
    assign _1934 = _1932 ^ _1933;
    assign _5167 = f_w_rx_pin[1:1];
    assign _5166 = f_w_rx_op == _2763;
    assign _5168 = _5166 & _5167;
    assign _5163 = f_w_rx_pin[2:2];
    assign _5162 = f_w_rx_op == _2842;
    assign _5164 = _5162 & _5163;
    assign _5169 = _5164 | _5168;
    assign _5170 = _2534 & _5169;
    assign _5171 = _542 | _5170;
    assign _5228 = _5171 ? _588 : _1935;
    assign _191 = _5228;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1916 <= _588;
        else
            _1916 <= _191;
    end
    assign _1935 = _1916 ^ _1934;
    assign _1912 = f_rx_sr[7:7];
    assign _1910 = f_rx_sr[6:6];
    assign _1908 = f_rx_sr[5:5];
    assign _1906 = f_rx_sr[4:4];
    assign _1904 = f_rx_sr[3:3];
    assign _1902 = f_rx_sr[2:2];
    assign _1900 = f_rx_sr[1:1];
    assign _1899 = f_rx_sr[0:0];
    assign _1901 = _1899 ^ _1900;
    assign _1903 = _1901 ^ _1902;
    assign _1905 = _1903 ^ _1904;
    assign _1907 = _1905 ^ _1906;
    assign _1909 = _1907 ^ _1908;
    assign _1911 = _1909 ^ _1910;
    assign _1913 = _1911 ^ _1912;
    assign _193 = host_par_run;
    assign f_flag6 = _193 ? _1935 : _1913;
    assign _5283 = 6'b000000;
    assign _5266 = f_rx_used + _5058;
    assign _5264 = f_rx_used - _5058;
    assign _5267 = _4014 ? _5266 : _5264;
    assign _5260 = f_rx_rc - _5058;
    assign _5261 = _4028 ? _5260 : f_rx_rc;
    assign _5256 = ~ _298;
    assign _5250 = ~ f_eng_push;
    assign _5251 = _4979 & _5250;
    assign _5239 = _4979 & f_eng_push;
    assign _5238 = _5237 | _4979;
    assign _5240 = _2579 ? _5239 : _5238;
    assign _5233 = ~ _2579;
    assign _5234 = _5233 & _4979;
    assign _5241 = f_eng_wait ? _5240 : _5234;
    assign _5230 = ~ f_eng_push;
    assign _5229 = ~ f_eng_wait;
    assign _5231 = _5229 & _5230;
    assign _5232 = _298 | _5231;
    assign _5243 = _5232 ? _588 : _5241;
    assign _194 = _5243;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5237 <= _588;
        else
            _5237 <= _194;
    end
    assign _5252 = _5237 | _5251;
    assign _5249 = f_eng_wait & _2579;
    assign _5253 = _5249 & _5252;
    assign _5246 = ~ f_eng_push;
    assign _5247 = _5246 | _2579;
    assign _4975 = f_w_rx_pin[1:1];
    assign _4973 = ~ f_entry_now;
    assign _4974 = _2552 & _4973;
    assign _4976 = _4974 & _4975;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4979 <= _588;
        else
            _4979 <= _4976;
    end
    assign _5244 = ~ f_eng_wait;
    assign _5245 = _5244 & _4979;
    assign _5248 = _5245 & _5247;
    assign _5254 = _5248 | _5253;
    assign _195 = _5254;
    assign _5257 = _195 & _5256;
    assign _5255 = ~ _296;
    assign _5258 = _5255 | _5257;
    assign _5269 = _5258 ? _5268 : _5261;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5272 <= _5283;
        else
            _5272 <= _5269;
    end
    assign f_rx_rc = _5272;
    assign _4010 = f_rx_rc == _5283;
    assign _4027 = ~ _4010;
    assign _198 = host_rx_pop;
    assign _4028 = _198 & _4027;
    assign _4013 = ~ _298;
    assign _4011 = ~ _1306;
    assign _5279 = ~ _5278;
    assign _5275 = f_eng_wait | f_eng_push;
    assign _5273 = _1338 | _1432;
    assign _5274 = _1304 | _5273;
    assign _5276 = _5274 | _5275;
    assign _5280 = _5276 & _5279;
    assign f_rx_push = _5280;
    assign _4012 = f_rx_push & _4011;
    assign _4014 = _4012 & _4013;
    assign _5262 = _4014 ^ _4028;
    assign _5268 = _5262 ? _5267 : f_rx_used;
    assign _5281 = _298 ? _5261 : _5268;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5284 <= _5283;
        else
            _5284 <= _5281;
    end
    assign f_rx_used = _5284;
    assign _1306 = f_rx_used == _2758;
    assign _1896 = f_rx_sr[0:0];
    assign _5304 = f_tx_sr[7:1];
    assign _5305 = { vdd,
                     _5304 };
    assign _5300 = f_tx_sr[7:4];
    assign _5299 = 4'b1111;
    assign _5301 = { _5299,
                     _5300 };
    assign _5297 = f_tx_sr[7:2];
    assign _5298 = { _2763,
                     _5297 };
    assign _5294 = f_tx_sr[7:1];
    assign _5295 = { vdd,
                     _5294 };
    assign _4271 = f_w_rx_pin[1:0];
    assign _4269 = f_w_rx_op == _2842;
    assign _4272 = _4269 ? _4271 : _2842;
    always @* begin
        case (_4272)
        0:
            _5303 = _5295;
        1:
            _5303 = _5298;
        2:
            _5303 = _5301;
        default:
            _5303 = _1327;
        endcase
    end
    assign _5306 = f_entry_now ? _5305 : _5303;
    assign _5292 = _4792[7:7];
    assign _5291 = _4792[6:6];
    assign _5290 = _4792[5:5];
    assign _5289 = _4792[4:4];
    assign _5288 = _4792[3:3];
    assign _5287 = _4792[2:2];
    assign _5286 = _4792[1:1];
    assign _5285 = _4792[0:0];
    assign _5293 = { _5285,
                     _5286,
                     _5287,
                     _5288,
                     _5289,
                     _5290,
                     _5291,
                     _5292 };
    assign _4792 = f_tx_empty ? _1327 : _4790;
    always @* begin
        case (f_a_tx_op)
        0:
            _5307 = f_tx_sr;
        1:
            _5307 = _4792;
        2:
            _5307 = _5293;
        default:
            _5307 = _5306;
        endcase
    end
    assign _5308 = f_act_en ? _5307 : f_tx_sr;
    assign _201 = _5308;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tx_sr <= _615;
        else
            f_tx_sr <= _201;
    end
    assign _1892 = f_tx_sr[0:0];
    assign _203 = host_cnt_b;
    assign _5319 = _603 + _1331;
    assign _205 = host_cnt_a;
    assign _207 = host_cnt_updown;
    assign _5320 = _207 ? _5319 : _205;
    assign _5317 = _603 - _1331;
    assign _5314 = _1556[30:29];
    assign _5312 = _2044[99:98];
    assign _5311 = _2038[99:98];
    assign _5310 = _2032[99:98];
    assign _5309 = _1492[99:98];
    always @* begin
        case (f_winner)
        0:
            _5313 = _5309;
        1:
            _5313 = _5310;
        2:
            _5313 = _5311;
        default:
            _5313 = _5312;
        endcase
    end
    assign _5315 = f_entry_now ? _5314 : _5313;
    always @* begin
        case (_5315)
        0:
            _5321 = _603;
        1:
            _5321 = _5317;
        2:
            _5321 = _5320;
        default:
            _5321 = _203;
        endcase
    end
    assign _5322 = f_act_en ? _5321 : _603;
    assign _208 = _5322;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _603 <= _615;
        else
            _603 <= _208;
    end
    assign _1888 = _603 == _615;
    assign f_tx_head_mark = _4789[8:8];
    assign _5329 = ~ f_tx_empty;
    assign _5331 = _5329 & f_tx_head_mark;
    assign _5326 = f_a_tx_op == _3402;
    assign _5324 = f_a_tx_op == _2791;
    assign _5327 = _5324 | _5326;
    assign _5328 = f_act_en & _5327;
    assign _5332 = _5328 ? _5331 : f_tx_last;
    assign _209 = _5332;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tx_last <= _588;
        else
            f_tx_last <= _209;
    end
    assign _2166 = _2032[62:62];
    assign _2165 = _2163 == _2754;
    assign _2167 = _2165 & _2166;
    assign _2168 = _2167 & f_tx_last;
    assign _2169 = ~ _2168;
    assign _2163 = _2032[61:58];
    always @* begin
        case (_2163)
        0:
            _2170 = _2169;
        1:
            _2170 = _1888;
        2:
            _2170 = _1892;
        3:
            _2170 = _1896;
        4:
            _2170 = f_tx_empty;
        5:
            _2170 = _1306;
        6:
            _2170 = f_flag6;
        7:
            _2170 = f_match_a;
        8:
            _2170 = _686;
        9:
            _2170 = _1202;
        10:
            _2170 = _1205;
        11:
            _2170 = _1208;
        12:
            _2170 = _965;
        13:
            _2170 = f_flag13;
        14:
            _2170 = _1962;
        default:
            _2170 = f_flag15;
        endcase
    end
    assign _2171 = _2170 ^ _2166;
    assign _2158 = _2032[57:42];
    assign _2160 = _2158 == _3328;
    assign _2148 = _490[105:90];
    assign _2147 = _1487[105:90];
    assign _2145 = f_beat == _871;
    assign _2146 = f_in_fetch & _2145;
    assign _2149 = _2146 ? _2148 : _2147;
    assign _2150 = { gnd,
                     _2149 };
    assign _2151 = _2150 + _2133;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2154 <= _2469;
        else
            _2154 <= _2151;
    end
    assign _2155 = _2154 < _2080;
    assign _2156 = ~ _2155;
    assign _2140 = _2032[41:26];
    assign _2142 = _2140 == _2517;
    assign _2133 = { _2404,
                     _2132 };
    assign _2085 = _490[89:74];
    assign _2084 = _1487[89:74];
    assign _2082 = f_beat == _871;
    assign _2083 = f_in_fetch & _2082;
    assign _2086 = _2083 ? _2085 : _2084;
    assign _2087 = { gnd,
                     _2086 };
    assign _2134 = _2087 + _2133;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2137 <= _2469;
        else
            _2137 <= _2134;
    end
    assign _2080 = { gnd,
                     _2077 };
    assign _2138 = _2080 < _2137;
    assign _2139 = ~ _2138;
    assign _2143 = _2139 | _2142;
    assign _2157 = _2143 & _2156;
    assign _5362 = { _3346,
                     _5361 };
    assign _5355 = f_pre_fix & f_tick;
    assign _5356 = { _6876,
                     _5355 };
    assign _5352 = _1528 + _6873;
    assign _5348 = _1528 == _3328;
    assign _5349 = ~ _5348;
    assign _5350 = f_tick & _5349;
    assign _5353 = _5350 ? _5352 : _1528;
    assign _5345 = f_ent_rst[2:2];
    assign _5346 = f_pre_fix & _5345;
    assign _5357 = _5346 ? _5356 : _5353;
    assign _5340 = f_a_rst[2:2];
    assign _5341 = f_act_en & _5340;
    assign _5363 = _5341 ? _5362 : _5357;
    assign _5365 = _542 ? _2517 : _5363;
    assign _210 = _5365;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1528 <= _2517;
        else
            _1528 <= _210;
    end
    assign _2440 = _2410[0:0];
    assign _2442 = _2440 ? _1839 : _869;
    assign _2437 = _2410[1:1];
    assign _2439 = _2437 ? _1806 : _869;
    assign _2443 = _2439 < _2442;
    assign _2444 = _2443 ? _2442 : _2439;
    assign _2432 = _2410[2:2];
    assign _2434 = _2432 ? _1771 : _869;
    assign _2429 = _2410[3:3];
    assign _2431 = _2429 ? _1738 : _869;
    assign _2435 = _2431 < _2434;
    assign _2436 = _2435 ? _2434 : _2431;
    assign _2445 = _2436 < _2444;
    assign _2446 = _2445 ? _2444 : _2436;
    assign _2422 = _2410[4:4];
    assign _2424 = _2422 ? _1701 : _869;
    assign _2419 = _2410[5:5];
    assign _2421 = _2419 ? _1668 : _869;
    assign _2425 = _2421 < _2424;
    assign _2426 = _2425 ? _2424 : _2421;
    assign _2414 = _2410[6:6];
    assign _2416 = _2414 ? _1633 : _869;
    assign _2409 = _490[39:32];
    assign _2408 = _1481[39:32];
    assign _2406 = f_beat == _872;
    assign _2407 = f_in_fetch & _2406;
    assign _2410 = _2407 ? _2409 : _2408;
    assign _2411 = _2410[7:7];
    assign _2413 = _2411 ? _1600 : _869;
    assign _2417 = _2413 < _2416;
    assign _2418 = _2417 ? _2416 : _2413;
    assign _2427 = _2418 < _2426;
    assign _2428 = _2427 ? _2426 : _2418;
    assign _2447 = _2428 < _2446;
    assign _2448 = _2447 ? _2446 : _2428;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_adjage3 <= _869;
        else
            f_adjage3 <= _2448;
    end
    assign _2282 = _2252[0:0];
    assign _2284 = _2282 ? _1839 : _869;
    assign _2279 = _2252[1:1];
    assign _2281 = _2279 ? _1806 : _869;
    assign _2285 = _2281 < _2284;
    assign _2286 = _2285 ? _2284 : _2281;
    assign _2274 = _2252[2:2];
    assign _2276 = _2274 ? _1771 : _869;
    assign _2271 = _2252[3:3];
    assign _2273 = _2271 ? _1738 : _869;
    assign _2277 = _2273 < _2276;
    assign _2278 = _2277 ? _2276 : _2273;
    assign _2287 = _2278 < _2286;
    assign _2288 = _2287 ? _2286 : _2278;
    assign _2264 = _2252[4:4];
    assign _2266 = _2264 ? _1701 : _869;
    assign _2261 = _2252[5:5];
    assign _2263 = _2261 ? _1668 : _869;
    assign _2267 = _2263 < _2266;
    assign _2268 = _2267 ? _2266 : _2263;
    assign _2256 = _2252[6:6];
    assign _2258 = _2256 ? _1633 : _869;
    assign _2251 = _490[55:48];
    assign _5368 = f_beat == _3148;
    assign _5369 = _5368 ? _490 : _1484;
    assign _5366 = _548 == _2791;
    assign _5370 = _5366 ? _5369 : _1484;
    assign _211 = _5370;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1484 <= _1480;
        else
            _1484 <= _211;
    end
    assign _2250 = _1484[55:48];
    assign _2248 = f_beat == _3148;
    assign _2249 = f_in_fetch & _2248;
    assign _2252 = _2249 ? _2251 : _2250;
    assign _2253 = _2252[7:7];
    assign _2255 = _2253 ? _1600 : _869;
    assign _2259 = _2255 < _2258;
    assign _2260 = _2259 ? _2258 : _2255;
    assign _2269 = _2260 < _2268;
    assign _2270 = _2269 ? _2268 : _2260;
    assign _2289 = _2270 < _2288;
    assign _2290 = _2289 ? _2288 : _2270;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_adjage2 <= _869;
        else
            f_adjage2 <= _2290;
    end
    assign _2124 = _2094[0:0];
    assign _2126 = _2124 ? _1839 : _869;
    assign _2121 = _2094[1:1];
    assign _2123 = _2121 ? _1806 : _869;
    assign _2127 = _2123 < _2126;
    assign _2128 = _2127 ? _2126 : _2123;
    assign _2116 = _2094[2:2];
    assign _2118 = _2116 ? _1771 : _869;
    assign _2113 = _2094[3:3];
    assign _2115 = _2113 ? _1738 : _869;
    assign _2119 = _2115 < _2118;
    assign _2120 = _2119 ? _2118 : _2115;
    assign _2129 = _2120 < _2128;
    assign _2130 = _2129 ? _2128 : _2120;
    assign _2106 = _2094[4:4];
    assign _2108 = _2106 ? _1701 : _869;
    assign _2103 = _2094[5:5];
    assign _2105 = _2103 ? _1668 : _869;
    assign _2109 = _2105 < _2108;
    assign _2110 = _2109 ? _2108 : _2105;
    assign _2098 = _2094[6:6];
    assign _2100 = _2098 ? _1633 : _869;
    assign _2093 = _490[71:64];
    assign _5373 = f_beat == _871;
    assign _5374 = _5373 ? _490 : _1487;
    assign _5371 = _548 == _2791;
    assign _5375 = _5371 ? _5374 : _1487;
    assign _212 = _5375;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1487 <= _1480;
        else
            _1487 <= _212;
    end
    assign _2092 = _1487[71:64];
    assign _2090 = f_beat == _871;
    assign _2091 = f_in_fetch & _2090;
    assign _2094 = _2091 ? _2093 : _2092;
    assign _2095 = _2094[7:7];
    assign _2097 = _2095 ? _1600 : _869;
    assign _2101 = _2097 < _2100;
    assign _2102 = _2101 ? _2100 : _2097;
    assign _2111 = _2102 < _2110;
    assign _2112 = _2111 ? _2110 : _2102;
    assign _2131 = _2112 < _2130;
    assign _2132 = _2131 ? _2130 : _2112;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_adjage1 <= _869;
        else
            f_adjage1 <= _2132;
    end
    assign _1837 = { _2842,
                     f_tick };
    assign _1834 = { _2842,
                     f_tick };
    assign _1831 = f_tage0 + _910;
    assign _5377 = _548 == _3402;
    assign _5379 = _5377 ? _869 : f_tage0;
    assign _5376 = _548 == _2791;
    assign _5380 = _5376 ? _1838 : _5379;
    assign _213 = _5380;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tage0 <= _869;
        else
            f_tage0 <= _213;
    end
    assign _1826 = f_tage0 == _3142;
    assign _1827 = ~ _1826;
    assign _1821 = f_changed[0:0];
    assign _1828 = _1821 & _1827;
    assign _1829 = _1828 & f_tick;
    assign _1832 = _1829 ? _1831 : f_tage0;
    assign _1818 = f_changed[0:0];
    assign _1819 = ~ _1818;
    assign _1817 = f_chg_now[0:0];
    assign _1820 = _1817 & _1819;
    assign _1835 = _1820 ? _1834 : _1832;
    assign _1814 = f_changed[0:0];
    assign _1813 = f_chg_now[0:0];
    assign _1815 = _1813 | _1814;
    assign _1816 = f_pre_fix & _1815;
    assign _1838 = _1816 ? _1837 : _1835;
    assign _1810 = f_changed_all[0:0];
    assign _1811 = f_in_fetch & _1810;
    assign _1839 = _1811 ? _1838 : _869;
    assign _1808 = _1546[0:0];
    assign _1840 = _1808 ? _1839 : _869;
    assign _1804 = { _2842,
                     f_tick };
    assign _1801 = { _2842,
                     f_tick };
    assign _1798 = f_tage1 + _910;
    assign _5382 = _548 == _3402;
    assign _5384 = _5382 ? _869 : f_tage1;
    assign _5381 = _548 == _2791;
    assign _5385 = _5381 ? _1805 : _5384;
    assign _214 = _5385;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tage1 <= _869;
        else
            f_tage1 <= _214;
    end
    assign _1793 = f_tage1 == _3142;
    assign _1794 = ~ _1793;
    assign _1788 = f_changed[1:1];
    assign _1795 = _1788 & _1794;
    assign _1796 = _1795 & f_tick;
    assign _1799 = _1796 ? _1798 : f_tage1;
    assign _1785 = f_changed[1:1];
    assign _1786 = ~ _1785;
    assign _1784 = f_chg_now[1:1];
    assign _1787 = _1784 & _1786;
    assign _1802 = _1787 ? _1801 : _1799;
    assign _1781 = f_changed[1:1];
    assign _1780 = f_chg_now[1:1];
    assign _1782 = _1780 | _1781;
    assign _1783 = f_pre_fix & _1782;
    assign _1805 = _1783 ? _1804 : _1802;
    assign _1777 = f_changed_all[1:1];
    assign _1778 = f_in_fetch & _1777;
    assign _1806 = _1778 ? _1805 : _869;
    assign _1775 = _1546[1:1];
    assign _1807 = _1775 ? _1806 : _869;
    assign _1841 = _1807 < _1840;
    assign _1842 = _1841 ? _1840 : _1807;
    assign _1769 = { _2842,
                     f_tick };
    assign _1766 = { _2842,
                     f_tick };
    assign _1763 = f_tage2 + _910;
    assign _5387 = _548 == _3402;
    assign _5389 = _5387 ? _869 : f_tage2;
    assign _5386 = _548 == _2791;
    assign _5390 = _5386 ? _1770 : _5389;
    assign _215 = _5390;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tage2 <= _869;
        else
            f_tage2 <= _215;
    end
    assign _1758 = f_tage2 == _3142;
    assign _1759 = ~ _1758;
    assign _1753 = f_changed[2:2];
    assign _1760 = _1753 & _1759;
    assign _1761 = _1760 & f_tick;
    assign _1764 = _1761 ? _1763 : f_tage2;
    assign _1750 = f_changed[2:2];
    assign _1751 = ~ _1750;
    assign _1749 = f_chg_now[2:2];
    assign _1752 = _1749 & _1751;
    assign _1767 = _1752 ? _1766 : _1764;
    assign _1746 = f_changed[2:2];
    assign _1745 = f_chg_now[2:2];
    assign _1747 = _1745 | _1746;
    assign _1748 = f_pre_fix & _1747;
    assign _1770 = _1748 ? _1769 : _1767;
    assign _1742 = f_changed_all[2:2];
    assign _1743 = f_in_fetch & _1742;
    assign _1771 = _1743 ? _1770 : _869;
    assign _1740 = _1546[2:2];
    assign _1772 = _1740 ? _1771 : _869;
    assign _1736 = { _2842,
                     f_tick };
    assign _1733 = { _2842,
                     f_tick };
    assign _1730 = f_tage3 + _910;
    assign _5392 = _548 == _3402;
    assign _5394 = _5392 ? _869 : f_tage3;
    assign _5391 = _548 == _2791;
    assign _5395 = _5391 ? _1737 : _5394;
    assign _216 = _5395;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tage3 <= _869;
        else
            f_tage3 <= _216;
    end
    assign _1725 = f_tage3 == _3142;
    assign _1726 = ~ _1725;
    assign _1720 = f_changed[3:3];
    assign _1727 = _1720 & _1726;
    assign _1728 = _1727 & f_tick;
    assign _1731 = _1728 ? _1730 : f_tage3;
    assign _1717 = f_changed[3:3];
    assign _1718 = ~ _1717;
    assign _1716 = f_chg_now[3:3];
    assign _1719 = _1716 & _1718;
    assign _1734 = _1719 ? _1733 : _1731;
    assign _1713 = f_changed[3:3];
    assign _1712 = f_chg_now[3:3];
    assign _1714 = _1712 | _1713;
    assign _1715 = f_pre_fix & _1714;
    assign _1737 = _1715 ? _1736 : _1734;
    assign _1709 = f_changed_all[3:3];
    assign _1710 = f_in_fetch & _1709;
    assign _1738 = _1710 ? _1737 : _869;
    assign _1707 = _1546[3:3];
    assign _1739 = _1707 ? _1738 : _869;
    assign _1773 = _1739 < _1772;
    assign _1774 = _1773 ? _1772 : _1739;
    assign _1843 = _1774 < _1842;
    assign _1844 = _1843 ? _1842 : _1774;
    assign _1699 = { _2842,
                     f_tick };
    assign _1696 = { _2842,
                     f_tick };
    assign _1693 = f_tage4 + _910;
    assign _5397 = _548 == _3402;
    assign _5399 = _5397 ? _869 : f_tage4;
    assign _5396 = _548 == _2791;
    assign _5400 = _5396 ? _1700 : _5399;
    assign _217 = _5400;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tage4 <= _869;
        else
            f_tage4 <= _217;
    end
    assign _1688 = f_tage4 == _3142;
    assign _1689 = ~ _1688;
    assign _1683 = f_changed[4:4];
    assign _1690 = _1683 & _1689;
    assign _1691 = _1690 & f_tick;
    assign _1694 = _1691 ? _1693 : f_tage4;
    assign _1680 = f_changed[4:4];
    assign _1681 = ~ _1680;
    assign _1679 = f_chg_now[4:4];
    assign _1682 = _1679 & _1681;
    assign _1697 = _1682 ? _1696 : _1694;
    assign _1676 = f_changed[4:4];
    assign _1675 = f_chg_now[4:4];
    assign _1677 = _1675 | _1676;
    assign _1678 = f_pre_fix & _1677;
    assign _1700 = _1678 ? _1699 : _1697;
    assign _1672 = f_changed_all[4:4];
    assign _1673 = f_in_fetch & _1672;
    assign _1701 = _1673 ? _1700 : _869;
    assign _1670 = _1546[4:4];
    assign _1702 = _1670 ? _1701 : _869;
    assign _1666 = { _2842,
                     f_tick };
    assign _1663 = { _2842,
                     f_tick };
    assign _1660 = f_tage5 + _910;
    assign _5402 = _548 == _3402;
    assign _5404 = _5402 ? _869 : f_tage5;
    assign _5401 = _548 == _2791;
    assign _5405 = _5401 ? _1667 : _5404;
    assign _218 = _5405;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tage5 <= _869;
        else
            f_tage5 <= _218;
    end
    assign _1655 = f_tage5 == _3142;
    assign _1656 = ~ _1655;
    assign _1650 = f_changed[5:5];
    assign _1657 = _1650 & _1656;
    assign _1658 = _1657 & f_tick;
    assign _1661 = _1658 ? _1660 : f_tage5;
    assign _1647 = f_changed[5:5];
    assign _1648 = ~ _1647;
    assign _1646 = f_chg_now[5:5];
    assign _1649 = _1646 & _1648;
    assign _1664 = _1649 ? _1663 : _1661;
    assign _1643 = f_changed[5:5];
    assign _1642 = f_chg_now[5:5];
    assign _1644 = _1642 | _1643;
    assign _1645 = f_pre_fix & _1644;
    assign _1667 = _1645 ? _1666 : _1664;
    assign _1639 = f_changed_all[5:5];
    assign _1640 = f_in_fetch & _1639;
    assign _1668 = _1640 ? _1667 : _869;
    assign _1637 = _1546[5:5];
    assign _1669 = _1637 ? _1668 : _869;
    assign _1703 = _1669 < _1702;
    assign _1704 = _1703 ? _1702 : _1669;
    assign _1631 = { _2842,
                     f_tick };
    assign _1628 = { _2842,
                     f_tick };
    assign _1625 = f_tage6 + _910;
    assign _5407 = _548 == _3402;
    assign _5409 = _5407 ? _869 : f_tage6;
    assign _5406 = _548 == _2791;
    assign _5410 = _5406 ? _1632 : _5409;
    assign _219 = _5410;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tage6 <= _869;
        else
            f_tage6 <= _219;
    end
    assign _1620 = f_tage6 == _3142;
    assign _1621 = ~ _1620;
    assign _1615 = f_changed[6:6];
    assign _1622 = _1615 & _1621;
    assign _1623 = _1622 & f_tick;
    assign _1626 = _1623 ? _1625 : f_tage6;
    assign _1612 = f_changed[6:6];
    assign _1613 = ~ _1612;
    assign _1611 = f_chg_now[6:6];
    assign _1614 = _1611 & _1613;
    assign _1629 = _1614 ? _1628 : _1626;
    assign _1608 = f_changed[6:6];
    assign _1607 = f_chg_now[6:6];
    assign _1609 = _1607 | _1608;
    assign _1610 = f_pre_fix & _1609;
    assign _1632 = _1610 ? _1631 : _1629;
    assign _1604 = f_changed_all[6:6];
    assign _1605 = f_in_fetch & _1604;
    assign _1633 = _1605 ? _1632 : _869;
    assign _1602 = _1546[6:6];
    assign _1634 = _1602 ? _1633 : _869;
    assign _1598 = { _2842,
                     f_tick };
    assign _1595 = { _2842,
                     f_tick };
    assign _1592 = f_tage7 + _910;
    assign _5412 = _548 == _3402;
    assign _5414 = _5412 ? _869 : f_tage7;
    assign _5411 = _548 == _2791;
    assign _5415 = _5411 ? _1599 : _5414;
    assign _220 = _5415;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_tage7 <= _869;
        else
            f_tage7 <= _220;
    end
    assign _1575 = f_tage7 == _3142;
    assign _1576 = ~ _1575;
    assign _1570 = f_changed[7:7];
    assign _1577 = _1570 & _1576;
    assign _1590 = _1577 & f_tick;
    assign _1593 = _1590 ? _1592 : f_tage7;
    assign _1567 = f_changed[7:7];
    assign _1568 = ~ _1567;
    assign _1566 = f_chg_now[7:7];
    assign _1569 = _1566 & _1568;
    assign _1596 = _1569 ? _1595 : _1593;
    assign _1563 = f_changed[7:7];
    assign _1562 = f_chg_now[7:7];
    assign _1564 = _1562 | _1563;
    assign _1565 = f_pre_fix & _1564;
    assign _1599 = _1565 ? _1598 : _1596;
    assign _1549 = f_changed_all[7:7];
    assign _1550 = f_in_fetch & _1549;
    assign _1600 = _1550 ? _1599 : _869;
    assign _1545 = _490[87:80];
    assign _6807 = f_pkt_g0 | f_pkt_g1;
    assign _6808 = _6807 | f_pkt_gh;
    assign _6806 = f_fetch_rd | f_sweeping;
    assign _6809 = _6806 | _6808;
    assign _6801 = f_store_we | f_rmw_go;
    assign _222 = host_rec_wdata;
    assign _6797 = _490[7:0];
    assign _6794 = _5740[3:0];
    assign _6796 = _6794 == _2754;
    assign _6798 = _6796 ? _6722 : _6797;
    assign _6792 = _490[15:8];
    assign _6789 = _5740[3:0];
    assign _6791 = _6789 == _3947;
    assign _6793 = _6791 ? _6722 : _6792;
    assign _6787 = _490[23:16];
    assign _6785 = 4'b0010;
    assign _6784 = _5740[3:0];
    assign _6786 = _6784 == _6785;
    assign _6788 = _6786 ? _6722 : _6787;
    assign _6782 = _490[31:24];
    assign _6780 = 4'b0011;
    assign _6779 = _5740[3:0];
    assign _6781 = _6779 == _6780;
    assign _6783 = _6781 ? _6722 : _6782;
    assign _6777 = _490[39:32];
    assign _6775 = 4'b0100;
    assign _6774 = _5740[3:0];
    assign _6776 = _6774 == _6775;
    assign _6778 = _6776 ? _6722 : _6777;
    assign _6772 = _490[47:40];
    assign _6770 = 4'b0101;
    assign _6769 = _5740[3:0];
    assign _6771 = _6769 == _6770;
    assign _6773 = _6771 ? _6722 : _6772;
    assign _6767 = _490[55:48];
    assign _6765 = 4'b0110;
    assign _6764 = _5740[3:0];
    assign _6766 = _6764 == _6765;
    assign _6768 = _6766 ? _6722 : _6767;
    assign _6762 = _490[63:56];
    assign _6760 = 4'b0111;
    assign _6759 = _5740[3:0];
    assign _6761 = _6759 == _6760;
    assign _6763 = _6761 ? _6722 : _6762;
    assign _6757 = _490[71:64];
    assign _6754 = _5740[3:0];
    assign _6756 = _6754 == _2596;
    assign _6758 = _6756 ? _6722 : _6757;
    assign _6752 = _490[79:72];
    assign _6750 = 4'b1001;
    assign _6749 = _5740[3:0];
    assign _6751 = _6749 == _6750;
    assign _6753 = _6751 ? _6722 : _6752;
    assign _6747 = _490[87:80];
    assign _6745 = 4'b1010;
    assign _6744 = _5740[3:0];
    assign _6746 = _6744 == _6745;
    assign _6748 = _6746 ? _6722 : _6747;
    assign _6742 = _490[95:88];
    assign _6740 = 4'b1011;
    assign _6739 = _5740[3:0];
    assign _6741 = _6739 == _6740;
    assign _6743 = _6741 ? _6722 : _6742;
    assign _6737 = _490[103:96];
    assign _6735 = 4'b1100;
    assign _6734 = _5740[3:0];
    assign _6736 = _6734 == _6735;
    assign _6738 = _6736 ? _6722 : _6737;
    assign _6732 = _490[111:104];
    assign _6730 = 4'b1101;
    assign _6729 = _5740[3:0];
    assign _6731 = _6729 == _6730;
    assign _6733 = _6731 ? _6722 : _6732;
    assign _6727 = _490[119:112];
    assign _6725 = 4'b1110;
    assign _6724 = _5740[3:0];
    assign _6726 = _6724 == _6725;
    assign _6728 = _6726 ? _6722 : _6727;
    assign _224 = host_pkt_wdata;
    assign _5423 = _5419 ? _224 : _5422;
    assign _225 = _5423;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5422 <= _615;
        else
            _5422 <= _225;
    end
    assign f_pkt_pd1 = g_byte;
    assign _5430 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _227 = _5430;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_pkt_wd1 <= _615;
        else
            f_pkt_wd1 <= _227;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _5437 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _229 = _5437;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_pkt_wd0 <= _615;
        else
            f_pkt_wd0 <= _229;
    end
    always @* begin
        case (_3210)
        0:
            _6722 = f_pkt_wd0;
        1:
            _6722 = f_pkt_wd1;
        2:
            _6722 = _5422;
        default:
            _6722 = _5422;
        endcase
    end
    assign _6721 = _490[127:120];
    assign _6718 = _5740[3:0];
    assign _6720 = _6718 == _5299;
    assign _6723 = _6720 ? _6722 : _6721;
    assign _6799 = { _6723,
                     _6728,
                     _6733,
                     _6738,
                     _6743,
                     _6748,
                     _6753,
                     _6758,
                     _6763,
                     _6768,
                     _6773,
                     _6778,
                     _6783,
                     _6788,
                     _6793,
                     _6798 };
    assign _6800 = f_store_we ? _222 : _6799;
    always @(posedge _504) begin
        if (_6801)
            _6802[_6717] <= _6800;
    end
    assign _6715 = f_beat[1:0];
    assign _231 = host_start_loc;
    assign _5450 = _2044[110:105];
    assign _5449 = _2038[110:105];
    assign _5448 = _2032[110:105];
    assign _5447 = _1492[110:105];
    always @* begin
        case (f_winner)
        0:
            _5451 = _5447;
        1:
            _5451 = _5448;
        2:
            _5451 = _5449;
        default:
            _5451 = _5450;
        endcase
    end
    assign _5452 = _5451 == _2620;
    assign _5453 = ~ _5452;
    assign _5454 = _5453 ? _5451 : _2620;
    assign _233 = host_recover_loc;
    assign _5441 = _542 ? _233 : _5440;
    assign _234 = _5441;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5440 <= _5283;
        else
            _5440 <= _234;
    end
    assign f_policy = _1556[59:58];
    assign _5444 = f_policy == _3402;
    assign _5445 = _5444 ? _5440 : _2620;
    assign _5446 = f_viol_now ? _5445 : _2620;
    assign _5455 = _2534 ? _5454 : _5446;
    assign _5442 = _548 == _3402;
    assign _5456 = _5442 ? _5455 : _2620;
    assign _5457 = _542 ? _231 : _5456;
    assign _235 = _5457;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _2620 <= _5283;
        else
            _2620 <= _235;
    end
    assign _6716 = { _2620,
                     _6715 };
    assign _5460 = 13'b0000000000001;
    assign _5461 = f_sw_cnt + _5460;
    assign _5459 = _4346 ? _3346 : f_sw_cnt;
    assign _5462 = f_sweeping ? _5461 : _5459;
    assign _236 = _5462;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_sw_cnt <= _3346;
        else
            f_sw_cnt <= _236;
    end
    assign _6713 = f_sw_cnt[11:4];
    assign _238 = host_rec_waddr;
    always @* begin
        case (_3210)
        0:
            _5740 = f_pkt_wa0;
        1:
            _5740 = f_pkt_wa1;
        2:
            _5740 = _5475;
        default:
            _5740 = _5475;
        endcase
    end
    assign _5737 = f_pkt_addr0[11:0];
    assign _5466 = f_pkt_addr0[11:0];
    assign _5467 = f_pkt_acc0 ? _5466 : f_pkt_wa0;
    assign _239 = _5467;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_pkt_wa0 <= _2852;
        else
            f_pkt_wa0 <= _239;
    end
    assign _5738 = f_pkt_tx_req0 ? _5737 : f_pkt_wa0;
    assign _5734 = f_pkt_addr1[11:0];
    assign _5471 = f_pkt_addr1[11:0];
    assign _5472 = f_pkt_acc1 ? _5471 : f_pkt_wa1;
    assign _240 = _5472;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_pkt_wa1 <= _2852;
        else
            f_pkt_wa1 <= _240;
    end
    assign _5735 = f_pkt_tx_req1 ? _5734 : f_pkt_wa1;
    assign _5476 = _5419 ? _243 : _5475;
    assign _241 = _5476;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5475 <= _2852;
        else
            _5475 <= _241;
    end
    assign _5736 = f_pkt_g1 ? _5735 : _5475;
    assign _5739 = f_pkt_g0 ? _5738 : _5736;
    assign _3206 = ~ _3205;
    assign _5541 = _3210 == _3402;
    assign _5542 = f_rmw_go & _5541;
    assign _5538 = ~ _5479;
    assign _5539 = f_pkt_gh & _5538;
    assign _5543 = _5539 | _5542;
    assign _5545 = _5543 ? _588 : _5532;
    assign _5418 = ~ f_sweeping;
    assign _243 = host_pkt_addr;
    assign _3132 = { gnd,
                     _243 };
    assign _3135 = _3132 < _3134;
    assign _3136 = _245 & _3135;
    assign _245 = host_pkt_we;
    assign _5480 = _5419 ? _245 : _5479;
    assign _246 = _5480;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5479 <= _588;
        else
            _5479 <= _246;
    end
    assign _5534 = ~ _5479;
    assign _5535 = f_pkt_gh & _5534;
    assign _247 = _5535;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _613 <= _588;
        else
            _613 <= _247;
    end
    assign _5536 = _5532 | _613;
    assign _248 = _5536;
    assign _3137 = _248 | _3136;
    assign _3138 = _250 & _3137;
    assign _5416 = ~ _3138;
    assign _250 = host_pkt_req;
    assign _5417 = _250 & _5416;
    assign _5419 = _5417 & _5418;
    assign _5547 = _5419 ? _590 : _5545;
    assign _5549 = f_spec_we ? _588 : _5547;
    assign _251 = _5549;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5532 <= _588;
        else
            _5532 <= _251;
    end
    assign _5527 = f_pkt_tx_req1 | _5526;
    assign _5528 = ~ _5527;
    assign _5504 = f_pkt_tx_req0 | _5503;
    assign _5505 = ~ _5504;
    assign _5506 = _5483 & _5505;
    assign _5529 = _5506 & _5528;
    assign f_pkt_gh = _5529 & _5532;
    assign _6707 = f_pkt_gh & _5479;
    assign _6705 = f_pkt_g1 & _5526;
    assign _5499 = ~ _5498;
    assign _5494 = ~ _5493;
    assign _6687 = ~ _650;
    assign _6688 = _482 & _6687;
    assign _6689 = _6688 | _1259;
    assign _6692 = _6689 ? _2791 : _3402;
    assign _6680 = ~ _1283;
    assign _6681 = _1275 & _6680;
    assign _6682 = _686 | _6681;
    assign _6683 = _6682 | _6672;
    assign _6685 = _6683 ? _3402 : _6679;
    assign _6666 = g_run_0 + _910;
    assign _6663 = g_run_0 + _910;
    assign _6659 = vdd == g_last_0;
    assign _6657 = g_run_0 == _869;
    assign _6658 = ~ _6657;
    assign _6660 = _6658 & _6659;
    assign _6664 = _6660 ? _6663 : _910;
    assign _6655 = _468 == _3402;
    assign _6667 = _6655 ? _6666 : _6664;
    assign _6668 = _6667 == _253;
    assign _6649 = g_run_0 + _910;
    assign _6645 = gnd == g_last_0;
    assign _6643 = g_run_0 == _869;
    assign _6644 = ~ _6643;
    assign _6646 = _6644 & _6645;
    assign _6650 = _6646 ? _6649 : _910;
    assign _6641 = _468 == _3402;
    assign _6652 = _6641 ? _869 : _6650;
    assign _6653 = _6652 == _253;
    assign _6669 = _900 ? _6668 : _6653;
    assign _6670 = _877 & _6669;
    assign _6671 = ~ _6670;
    assign _6637 = g_left_0 == _5058;
    assign _6635 = g_left_0 == _5283;
    assign _6638 = _5117 ? _6637 : _6635;
    assign _6630 = g_cnt_0 + _6873;
    assign _6631 = _6630 == _1229;
    assign _6628 = g_cnt_0 == _1229;
    assign _6632 = _1231 ? _6631 : _6628;
    assign _6626 = ~ _909;
    assign _6624 = ~ g_hunt_0;
    assign _6625 = _852 & _6624;
    assign _6627 = _6625 & _6626;
    assign _6633 = _6627 & _6632;
    assign _6639 = _6633 & _6638;
    assign _6672 = _6639 & _6671;
    assign _6674 = _6672 ? _2763 : _6623;
    assign _6676 = _909 ? _2842 : _6674;
    assign _6620 = _1283 ? _6618 : _2763;
    assign _6614 = _680 & _669;
    assign _6616 = _6614 ? _3402 : g_mode_0;
    assign _6618 = _1261 ? _3402 : _6616;
    assign _6621 = _1275 ? _6620 : _6618;
    assign _6623 = _867 ? _2842 : _6621;
    assign _815 = _809 == _2517;
    assign _812 = _728 == _809;
    assign _803 = _456[15:2];
    assign _804 = { _2842,
                    _803 };
    assign _800 = _456[15:1];
    assign _801 = { _588,
                    _800 };
    assign _805 = _801 + _804;
    assign _797 = _456[15:1];
    assign _798 = { _588,
                    _797 };
    assign _795 = _482 & _671;
    assign _806 = _795 ? _805 : _798;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _809 <= _2517;
        else
            _809 <= _806;
    end
    assign _810 = g_ph_0 == _809;
    assign _794 = ~ _793;
    assign _811 = _794 & _810;
    assign _813 = _787 ? _812 : _811;
    assign _816 = _683 ? _815 : _813;
    assign _6606 = ~ _767;
    assign _6604 = ~ _889;
    assign _6602 = ~ _650;
    assign _6603 = _671 & _6602;
    assign _6605 = _6603 & _6604;
    assign _6607 = _6605 & _6606;
    assign _6600 = ~ _5098;
    assign _6601 = g_hunt_0 & _6600;
    assign _6608 = _6601 & _6607;
    assign _6609 = _1211 ? _6608 : _6599;
    assign _907 = _900 == _906;
    assign _908 = ~ _907;
    assign _253 = host_lane0_stuff_len;
    assign _6591 = g_run_0 + _910;
    assign _6592 = _900 ? _6591 : _869;
    assign _6587 = g_run_0 + _910;
    assign _6583 = _900 == g_last_0;
    assign _6581 = g_run_0 == _869;
    assign _6582 = ~ _6581;
    assign _6584 = _6582 & _6583;
    assign _6588 = _6584 ? _6587 : _910;
    assign _6579 = _468 == _3402;
    assign _6593 = _6579 ? _6592 : _6588;
    assign _6594 = _909 ? _6577 : _6593;
    assign _6573 = g_run_0 + _910;
    assign _6574 = _5689 ? _6573 : _869;
    assign _6569 = g_run_0 + _910;
    assign _6565 = _5689 == g_last_0;
    assign _6563 = g_run_0 == _869;
    assign _6564 = ~ _6563;
    assign _6566 = _6564 & _6565;
    assign _6570 = _6566 ? _6569 : _910;
    assign _6561 = _468 == _3402;
    assign _6575 = _6561 ? _6574 : _6570;
    assign _6576 = _1283 ? _6575 : g_run_0;
    assign _1263 = ~ _482;
    assign _6558 = ~ _3249;
    assign _6551 = _5498 ? _590 : _5493;
    assign _254 = _5493;
    assign _3040 = ~ _254;
    assign _6354 = _422 + _5058;
    assign _6352 = _422 - _5058;
    assign _6355 = _4595 ? _6354 : _6352;
    assign _1308 = _422 == _2758;
    assign _4594 = ~ _1308;
    assign _4591 = ~ _420;
    assign _256 = host_tx_push;
    assign _4592 = _256 & _4591;
    assign _6348 = _5726 ? _1338 : _588;
    assign _1430 = _400 & _416;
    assign _1431 = ~ _1430;
    assign _1424 = ~ g_rx_push;
    assign _1418 = g_bitpos + _910;
    assign _1413 = ~ _1155;
    assign g_tx_bit = _1403 & _1411;
    assign _1414 = g_tx_bit & _1413;
    assign _1415 = _1414 & g_data_left;
    assign _1416 = _1368 | _1415;
    assign _1419 = _1416 ? _1418 : g_bitpos;
    assign _1421 = _1419 == _869;
    assign _1422 = ~ _1421;
    assign _1384 = ~ _375;
    assign _1383 = _1382 & _416;
    assign _1385 = _1383 & _1384;
    assign _1423 = _1385 & _1422;
    assign _1425 = _1423 & _1424;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1428 <= _588;
        else
            _1428 <= _1425;
    end
    assign _1375 = _921 & _375;
    assign _1376 = ~ _1375;
    assign _1373 = g_bitpos == _3142;
    assign _1364 = g_cnt[5:0];
    assign _1365 = _1364 < _365;
    assign _1366 = ~ _1365;
    assign _1360 = g_cnt[15:6];
    assign _1362 = _1360 == _3343;
    assign _1363 = ~ _1362;
    assign _1367 = _1363 | _1366;
    assign _1344 = ~ g_hunt;
    assign _6336 = ~ _929;
    assign _6337 = _416 & _6336;
    assign _6338 = _6337 | _1387;
    assign _6341 = _6338 ? _2791 : _3402;
    assign _6329 = ~ _1411;
    assign _6330 = _1403 & _6329;
    assign _6331 = _965 | _6330;
    assign _6332 = _6331 | _6321;
    assign _6334 = _6332 ? _3402 : _6328;
    assign _6315 = g_run + _910;
    assign _6312 = g_run + _910;
    assign _6308 = vdd == g_last;
    assign _6306 = g_run == _869;
    assign _6307 = ~ _6306;
    assign _6309 = _6307 & _6308;
    assign _6313 = _6309 ? _6312 : _910;
    assign _6304 = _403 == _3402;
    assign _6316 = _6304 ? _6315 : _6313;
    assign _6317 = _6316 == _260;
    assign _6298 = g_run + _910;
    assign _6294 = gnd == g_last;
    assign _6292 = g_run == _869;
    assign _6293 = ~ _6292;
    assign _6295 = _6293 & _6294;
    assign _6299 = _6295 ? _6298 : _910;
    assign _6290 = _403 == _3402;
    assign _6301 = _6290 ? _869 : _6299;
    assign _6302 = _6301 == _260;
    assign _6318 = _1173 ? _6317 : _6302;
    assign _6319 = _1150 & _6318;
    assign _6320 = ~ _6319;
    assign _6286 = g_left == _5058;
    assign _6284 = g_left == _5283;
    assign _6287 = _5035 ? _6286 : _6284;
    assign _6279 = g_cnt + _6873;
    assign _6280 = _6279 == _1357;
    assign _6277 = g_cnt == _1357;
    assign _6281 = _1359 ? _6280 : _6277;
    assign _6275 = ~ _1182;
    assign _6273 = ~ g_hunt;
    assign _6274 = _1125 & _6273;
    assign _6276 = _6274 & _6275;
    assign _6282 = _6276 & _6281;
    assign _6288 = _6282 & _6287;
    assign _6321 = _6288 & _6320;
    assign _6323 = _6321 ? _2763 : _6272;
    assign _6325 = _1182 ? _2842 : _6323;
    assign _6269 = _1411 ? _6267 : _2763;
    assign _6263 = _959 & _948;
    assign _6265 = _6263 ? _3402 : g_mode;
    assign _6267 = _1389 ? _3402 : _6265;
    assign _6270 = _1403 ? _6269 : _6267;
    assign _5580 = _1411 ? _5579 : _5552;
    assign _5581 = _1403 ? _5580 : _5552;
    assign _257 = _5581;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5552 <= _588;
        else
            _5552 <= _257;
    end
    assign _5593 = ~ _5579;
    assign _5591 = ~ f_lane1_out;
    assign _5592 = _5579 ? f_lane1_out : _5591;
    always @* begin
        case (_410)
        0:
            _5594 = _5579;
        1:
            _5594 = _5592;
        2:
            _5594 = _5593;
        default:
            _5594 = _5579;
        endcase
    end
    assign _5595 = _1411 ? _5594 : _590;
    assign _5596 = _1403 ? _5595 : f_lane1_out;
    assign _5588 = ~ _1402;
    assign _5585 = _410 == _3402;
    assign _5582 = ~ _416;
    assign _5583 = _926 & _5582;
    assign _5586 = _5583 & _5585;
    assign _5587 = _5586 & _1124;
    assign _5589 = _5587 & _5588;
    assign _5597 = _5589 ? _5552 : _5596;
    assign _5599 = _1140 ? _590 : _5597;
    assign _5601 = _1382 ? _590 : _5599;
    assign _5603 = _921 ? _590 : _5601;
    assign _5605 = _919 ? _590 : _5603;
    assign _258 = _5605;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _258;
    end
    assign _1138 = _941 == f_lane1_out;
    assign _1139 = ~ _1138;
    assign _1091 = _1085 == _2517;
    assign _1088 = _1004 == _1085;
    assign _1079 = _389[15:2];
    assign _1080 = { _2842,
                     _1079 };
    assign _1076 = _389[15:1];
    assign _1077 = { _588,
                     _1076 };
    assign _1081 = _1077 + _1080;
    assign _1073 = _389[15:1];
    assign _1074 = { _588,
                     _1073 };
    assign _1071 = _416 & _950;
    assign _1082 = _1071 ? _1081 : _1074;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1085 <= _2517;
        else
            _1085 <= _1082;
    end
    assign _1086 = g_ph == _1085;
    assign _1070 = ~ _1069;
    assign _1087 = _1070 & _1086;
    assign _1089 = _1063 ? _1088 : _1087;
    assign _1092 = _962 ? _1091 : _1089;
    assign _6255 = ~ _1043;
    assign _6253 = ~ _1162;
    assign _6251 = ~ _929;
    assign _6252 = _950 & _6251;
    assign _6254 = _6252 & _6253;
    assign _6256 = _6254 & _6255;
    assign _6249 = ~ _5013;
    assign _6250 = g_hunt & _6249;
    assign _6257 = _6250 & _6256;
    assign _6258 = _1339 ? _6257 : _6248;
    assign _1180 = _1173 == _1179;
    assign _1181 = ~ _1180;
    assign _260 = host_lane1_stuff_len;
    assign _6240 = g_run + _910;
    assign _6241 = _1173 ? _6240 : _869;
    assign _6236 = g_run + _910;
    assign _6232 = _1173 == g_last;
    assign _6230 = g_run == _869;
    assign _6231 = ~ _6230;
    assign _6233 = _6231 & _6232;
    assign _6237 = _6233 ? _6236 : _910;
    assign _6228 = _403 == _3402;
    assign _6242 = _6228 ? _6241 : _6237;
    assign _6243 = _1182 ? _6226 : _6242;
    assign _6222 = g_run + _910;
    assign _6223 = _5579 ? _6222 : _869;
    assign _6218 = g_run + _910;
    assign _5608 = _1182 ? _5607 : _1173;
    assign _5606 = _1411 ? _5579 : g_last;
    assign _5607 = _1403 ? _5606 : g_last;
    assign _5609 = _1125 ? _5608 : _5607;
    assign _5611 = _921 ? _590 : _5609;
    assign _261 = _5611;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_last <= vdd;
        else
            g_last <= _261;
    end
    assign _1178 = ~ g_last;
    assign _1175 = _403 == _2791;
    assign _1179 = _1175 ? _1178 : gnd;
    assign _5576 = _5568[7:7];
    assign _5575 = _5568[6:6];
    assign _5574 = _5568[5:5];
    assign _5573 = _5568[4:4];
    assign _5572 = _5568[3:3];
    assign _5571 = _5568[2:2];
    assign _5570 = _5568[1:1];
    assign _5566 = _5558[7:7];
    assign _5565 = _5558[6:6];
    assign _5564 = _5558[5:5];
    assign _5563 = _5558[4:4];
    assign _5562 = _5558[3:3];
    assign _5561 = _5558[2:2];
    assign _5560 = _5558[1:1];
    assign _5559 = _5558[0:0];
    assign _5567 = { _5559,
                     _5560,
                     _5561,
                     _5562,
                     _5563,
                     _5564,
                     _5565,
                     _5566 };
    assign _5568 = _280 ? _5558 : _5567;
    assign _5569 = _5568[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _5577 = _5569;
        1:
            _5577 = _5570;
        2:
            _5577 = _5571;
        3:
            _5577 = _5572;
        4:
            _5577 = _5573;
        5:
            _5577 = _5574;
        6:
            _5577 = _5575;
        default:
            _5577 = _5576;
        endcase
    end
    assign _263 = host_lane1_crc_inv;
    assign _265 = host_lane1_init;
    assign _5647 = g_crc[30:0];
    assign _5649 = { _5647,
                     _588 };
    assign _5640 = g_crc[31:31];
    assign _5641 = _1173 ^ _5640;
    assign _5643 = _5641 ? _267 : _2836;
    assign _5637 = g_crc[30:0];
    assign _5639 = { _5637,
                     _588 };
    assign _5644 = _5639 ^ _5643;
    assign _5633 = g_cnt[5:0];
    assign _5634 = _5633 < _367;
    assign _5635 = ~ _5634;
    assign _5628 = g_cnt[15:6];
    assign _5630 = _5628 == _3343;
    assign _5631 = ~ _5630;
    assign _5627 = ~ _393;
    assign _5632 = _5627 | _5631;
    assign _5636 = _5632 | _5635;
    assign _5645 = _5636 ? _5644 : _5626;
    assign _5646 = _1359 ? _5645 : _5626;
    assign _5650 = _5035 ? _5649 : _5646;
    assign _5651 = _1339 ? _5650 : _5626;
    assign _5652 = _1182 ? _5626 : _5651;
    assign _267 = host_lane1_poly;
    assign _5618 = g_crc[31:31];
    assign _5619 = _5579 ^ _5618;
    assign _5621 = _5619 ? _267 : _2836;
    assign _5615 = g_crc[30:0];
    assign _5617 = { _5615,
                     _588 };
    assign _5622 = _5617 ^ _5621;
    assign _5612 = g_crc[30:0];
    assign _5614 = { _5612,
                     _588 };
    assign _5623 = g_data_left ? _5622 : _5614;
    assign _5624 = _1155 ? g_crc : _5623;
    assign _5625 = _1411 ? _5624 : g_crc;
    assign _5626 = _1403 ? _5625 : g_crc;
    assign _5653 = _1125 ? _5652 : _5626;
    assign _5654 = _921 ? _265 : _5653;
    assign _5656 = _919 ? _2836 : _5654;
    assign _268 = _5656;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_crc <= _2836;
        else
            g_crc <= _268;
    end
    assign _5039 = g_crc[31:31];
    assign _5040 = _5039 ^ _263;
    assign _5578 = g_data_left ? _5577 : _5040;
    assign _5579 = _1155 ? _1179 : _5578;
    assign _6214 = _5579 == g_last;
    assign _6212 = g_run == _869;
    assign _6213 = ~ _6212;
    assign _6215 = _6213 & _6214;
    assign _6219 = _6215 ? _6218 : _910;
    assign _6210 = _403 == _3402;
    assign _6224 = _6210 ? _6223 : _6219;
    assign _6225 = _1411 ? _6224 : g_run;
    assign _1121 = f_strobes[7:7];
    assign _1120 = f_strobes[6:6];
    assign _1119 = f_strobes[5:5];
    assign _1118 = f_strobes[4:4];
    assign _1117 = f_strobes[3:3];
    assign _1116 = f_strobes[2:2];
    assign _1115 = f_strobes[1:1];
    assign _4314 = ~ _1402;
    assign _4307 = _1403 & _4306;
    assign _5657 = _4307 ? _1411 : g_ck_slot;
    assign _4300 = _1140 | _1382;
    assign _4301 = _4300 | _921;
    assign _4302 = _4301 | _919;
    assign _5659 = _4302 ? _588 : _5657;
    assign _269 = _5659;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_ck_slot <= _588;
        else
            g_ck_slot <= _269;
    end
    assign _4305 = ~ _412;
    assign _271 = host_lane1_ck_en;
    assign _4303 = ~ _416;
    assign _4304 = _4303 & _271;
    assign _4306 = _4304 & _4305;
    assign _4308 = _4306 & _926;
    assign _4312 = _4308 & g_ck_slot;
    assign _4313 = _4312 & _1124;
    assign f_strobe1 = _4313 & _4314;
    assign _4336 = ~ _1274;
    assign _4329 = _1275 & _4328;
    assign _5928 = _4329 ? _1283 : g_ck_slot_0;
    assign _5690 = _1283 ? _5689 : _5662;
    assign _5691 = _1275 ? _5690 : _5662;
    assign _272 = _5691;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5662 <= _588;
        else
            _5662 <= _272;
    end
    assign _5915 = ~ _5689;
    assign _5913 = ~ f_lane0_out;
    assign _5914 = _5689 ? f_lane0_out : _5913;
    assign _5694 = _909 ? _5693 : _900;
    assign _5692 = _1283 ? _5689 : g_last_0;
    assign _5693 = _1275 ? _5692 : g_last_0;
    assign _5695 = _852 ? _5694 : _5693;
    assign _5697 = _642 ? _590 : _5695;
    assign _273 = _5697;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_last_0 <= vdd;
        else
            g_last_0 <= _273;
    end
    assign _905 = ~ g_last_0;
    assign _902 = _468 == _2791;
    assign _906 = _902 ? _905 : gnd;
    assign _5686 = _5678[7:7];
    assign _5685 = _5678[6:6];
    assign _5684 = _5678[5:5];
    assign _5683 = _5678[4:4];
    assign _5682 = _5678[3:3];
    assign _5681 = _5678[2:2];
    assign _5680 = _5678[1:1];
    assign _5676 = _5668[7:7];
    assign _5675 = _5668[6:6];
    assign _5674 = _5668[5:5];
    assign _5673 = _5668[4:4];
    assign _5672 = _5668[3:3];
    assign _5671 = _5668[2:2];
    assign _5670 = _5668[1:1];
    assign _5708 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5710 = _5705 ? _588 : _5708;
    assign _5712 = _5703 ? _588 : _5710;
    assign _274 = _5712;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5498 <= _588;
        else
            _5498 <= _274;
    end
    assign _5716 = _5498 ? _636 : _5715;
    assign _275 = _5716;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5715 <= _615;
        else
            _5715 <= _275;
    end
    assign _276 = _5715;
    assign _4786 = _4598 == _4220;
    assign _4787 = _4595 & _4786;
    assign _4784 = 9'b000000000;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4788 <= _4784;
        else
            if (_4787)
                _4788 <= _4588;
    end
    assign _4780 = _4598 == _4214;
    assign _4781 = _4595 & _4780;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4782 <= _4784;
        else
            if (_4781)
                _4782 <= _4588;
    end
    assign _4774 = _4598 == _4208;
    assign _4775 = _4595 & _4774;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4776 <= _4784;
        else
            if (_4775)
                _4776 <= _4588;
    end
    assign _4768 = _4598 == _4202;
    assign _4769 = _4595 & _4768;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4770 <= _4784;
        else
            if (_4769)
                _4770 <= _4588;
    end
    assign _4762 = _4598 == _4196;
    assign _4763 = _4595 & _4762;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4764 <= _4784;
        else
            if (_4763)
                _4764 <= _4588;
    end
    assign _4756 = _4598 == _4190;
    assign _4757 = _4595 & _4756;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4758 <= _4784;
        else
            if (_4757)
                _4758 <= _4588;
    end
    assign _4750 = _4598 == _4184;
    assign _4751 = _4595 & _4750;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4752 <= _4784;
        else
            if (_4751)
                _4752 <= _4588;
    end
    assign _4744 = _4598 == _4178;
    assign _4745 = _4595 & _4744;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4746 <= _4784;
        else
            if (_4745)
                _4746 <= _4588;
    end
    assign _4738 = _4598 == _4172;
    assign _4739 = _4595 & _4738;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4740 <= _4784;
        else
            if (_4739)
                _4740 <= _4588;
    end
    assign _4732 = _4598 == _4166;
    assign _4733 = _4595 & _4732;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4734 <= _4784;
        else
            if (_4733)
                _4734 <= _4588;
    end
    assign _4726 = _4598 == _4160;
    assign _4727 = _4595 & _4726;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4728 <= _4784;
        else
            if (_4727)
                _4728 <= _4588;
    end
    assign _4720 = _4598 == _4154;
    assign _4721 = _4595 & _4720;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4722 <= _4784;
        else
            if (_4721)
                _4722 <= _4588;
    end
    assign _4714 = _4598 == _4148;
    assign _4715 = _4595 & _4714;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4716 <= _4784;
        else
            if (_4715)
                _4716 <= _4588;
    end
    assign _4708 = _4598 == _4142;
    assign _4709 = _4595 & _4708;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4710 <= _4784;
        else
            if (_4709)
                _4710 <= _4588;
    end
    assign _4702 = _4598 == _4136;
    assign _4703 = _4595 & _4702;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4704 <= _4784;
        else
            if (_4703)
                _4704 <= _4588;
    end
    assign _4696 = _4598 == _4130;
    assign _4697 = _4595 & _4696;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4698 <= _4784;
        else
            if (_4697)
                _4698 <= _4588;
    end
    assign _4690 = _4598 == _4124;
    assign _4691 = _4595 & _4690;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4692 <= _4784;
        else
            if (_4691)
                _4692 <= _4588;
    end
    assign _4684 = _4598 == _4118;
    assign _4685 = _4595 & _4684;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4686 <= _4784;
        else
            if (_4685)
                _4686 <= _4588;
    end
    assign _4678 = _4598 == _4112;
    assign _4679 = _4595 & _4678;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4680 <= _4784;
        else
            if (_4679)
                _4680 <= _4588;
    end
    assign _4672 = _4598 == _4106;
    assign _4673 = _4595 & _4672;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4674 <= _4784;
        else
            if (_4673)
                _4674 <= _4588;
    end
    assign _4666 = _4598 == _4100;
    assign _4667 = _4595 & _4666;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4668 <= _4784;
        else
            if (_4667)
                _4668 <= _4588;
    end
    assign _4660 = _4598 == _4094;
    assign _4661 = _4595 & _4660;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4662 <= _4784;
        else
            if (_4661)
                _4662 <= _4588;
    end
    assign _4654 = _4598 == _4088;
    assign _4655 = _4595 & _4654;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4656 <= _4784;
        else
            if (_4655)
                _4656 <= _4588;
    end
    assign _4648 = _4598 == _4082;
    assign _4649 = _4595 & _4648;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4650 <= _4784;
        else
            if (_4649)
                _4650 <= _4588;
    end
    assign _4642 = _4598 == _4076;
    assign _4643 = _4595 & _4642;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4644 <= _4784;
        else
            if (_4643)
                _4644 <= _4588;
    end
    assign _4636 = _4598 == _4070;
    assign _4637 = _4595 & _4636;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4638 <= _4784;
        else
            if (_4637)
                _4638 <= _4588;
    end
    assign _4630 = _4598 == _4064;
    assign _4631 = _4595 & _4630;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4632 <= _4784;
        else
            if (_4631)
                _4632 <= _4588;
    end
    assign _4624 = _4598 == _4058;
    assign _4625 = _4595 & _4624;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4626 <= _4784;
        else
            if (_4625)
                _4626 <= _4588;
    end
    assign _4618 = _4598 == _4052;
    assign _4619 = _4595 & _4618;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4620 <= _4784;
        else
            if (_4619)
                _4620 <= _4588;
    end
    assign _4612 = _4598 == _4046;
    assign _4613 = _4595 & _4612;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4614 <= _4784;
        else
            if (_4613)
                _4614 <= _4588;
    end
    assign _4606 = _4598 == _3298;
    assign _4607 = _4595 & _4606;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4608 <= _4784;
        else
            if (_4607)
                _4608 <= _4588;
    end
    assign _5718 = _4598 + _3298;
    assign _5719 = _4595 ? _5718 : _4598;
    assign _277 = _5719;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4598 <= _3296;
        else
            _4598 <= _277;
    end
    assign _4600 = _4598 == _3296;
    assign _4601 = _4595 & _4600;
    assign _5726 = _1338 & _1432;
    assign _5727 = _5726 ? g_byte : _5724;
    assign _5725 = _5721 ? g_byte : _5724;
    assign _5728 = _1436 ? _5727 : _5725;
    assign _278 = _5728;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5724 <= _615;
        else
            _5724 <= _278;
    end
    assign _5753 = g_byte[7:1];
    assign _5754 = { _1173,
                     _5753 };
    assign _5751 = g_byte[6:0];
    assign _5752 = { _5751,
                     _1173 };
    assign _280 = host_lane1_lsb_first;
    assign _5755 = _280 ? _5754 : _5752;
    assign _5756 = _1368 ? _5755 : _5750;
    assign _5757 = _1359 ? _5756 : _5750;
    assign _5758 = _1339 ? _5757 : _5750;
    assign _5759 = _1182 ? _5750 : _5758;
    assign _635 = _490[127:120];
    assign _634 = _490[119:112];
    assign _633 = _490[111:104];
    assign _632 = _490[103:96];
    assign _631 = _490[95:88];
    assign _630 = _490[87:80];
    assign _629 = _490[79:72];
    assign _628 = _490[71:64];
    assign _627 = _490[63:56];
    assign _626 = _490[55:48];
    assign _625 = _490[47:40];
    assign _624 = _490[39:32];
    assign _623 = _490[31:24];
    assign _622 = _490[23:16];
    assign _621 = _490[15:8];
    assign _620 = _490[7:0];
    assign _5742 = _5741[3:0];
    assign _281 = _5742;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _619 <= _2754;
        else
            _619 <= _281;
    end
    always @* begin
        case (_619)
        0:
            _636 = _620;
        1:
            _636 = _621;
        2:
            _636 = _622;
        3:
            _636 = _623;
        4:
            _636 = _624;
        5:
            _636 = _625;
        6:
            _636 = _626;
        7:
            _636 = _627;
        8:
            _636 = _628;
        9:
            _636 = _629;
        10:
            _636 = _630;
        11:
            _636 = _631;
        12:
            _636 = _632;
        13:
            _636 = _633;
        14:
            _636 = _634;
        default:
            _636 = _635;
        endcase
    end
    assign _5746 = _5521 ? _636 : _5745;
    assign _282 = _5746;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5745 <= _615;
        else
            _5745 <= _282;
    end
    assign _283 = _5745;
    assign _5553 = ~ _416;
    assign _5554 = _400 & _5553;
    assign _5555 = _5554 ? _283 : _4790;
    assign _5557 = _3052 ? _1327 : _5555;
    assign _5558 = _3047 ? _5557 : g_byte;
    assign _5747 = g_data_left ? _5558 : g_byte;
    assign _5748 = _1155 ? g_byte : _5747;
    assign _5749 = _1411 ? _5748 : g_byte;
    assign _5750 = _1403 ? _5749 : g_byte;
    assign _5760 = _1125 ? _5759 : _5750;
    assign _284 = _5760;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_byte <= _615;
        else
            g_byte <= _284;
    end
    assign _5835 = _1338 ? _5724 : g_byte;
    assign _5768 = _5767 ? f_eng_d : _5765;
    assign _5766 = _5762 ? f_eng_d : _5765;
    assign _5769 = _2579 ? _5768 : _5766;
    assign _5770 = _298 ? _5765 : _5769;
    assign _285 = _5770;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5765 <= _615;
        else
            _5765 <= _285;
    end
    assign _4574 = f_rx_sr[0:0];
    assign _4576 = { _4574,
                     _3397 };
    assign _4572 = f_rx_sr[7:7];
    assign _4573 = { _3397,
                     _4572 };
    assign _4577 = f_rx_msb ? _4576 : _4573;
    assign _4567 = f_rx_sr[1:0];
    assign _4569 = { _4567,
                     _5283 };
    assign _4565 = f_rx_sr[7:6];
    assign _4566 = { _5283,
                     _4565 };
    assign _4570 = f_rx_msb ? _4569 : _4566;
    assign _4560 = f_rx_sr[2:0];
    assign _4562 = { _4560,
                     _3296 };
    assign _4558 = f_rx_sr[7:5];
    assign _4559 = { _3296,
                     _4558 };
    assign _4563 = f_rx_msb ? _4562 : _4559;
    assign _4553 = f_rx_sr[3:0];
    assign _4555 = { _4553,
                     _2754 };
    assign _4551 = f_rx_sr[7:4];
    assign _4552 = { _2754,
                     _4551 };
    assign _4556 = f_rx_msb ? _4555 : _4552;
    assign _4546 = f_rx_sr[4:0];
    assign _4548 = { _4546,
                     _869 };
    assign _4544 = f_rx_sr[7:3];
    assign _4545 = { _869,
                     _4544 };
    assign _4549 = f_rx_msb ? _4548 : _4545;
    assign _4539 = f_rx_sr[5:0];
    assign _4541 = { _4539,
                     _2842 };
    assign _4537 = f_rx_sr[7:2];
    assign _4538 = { _2842,
                     _4537 };
    assign _4542 = f_rx_msb ? _4541 : _4538;
    assign _4532 = f_rx_sr[6:0];
    assign _4534 = { _4532,
                     _588 };
    assign _4530 = f_rx_sr[7:1];
    assign _4531 = { _588,
                     _4530 };
    assign _4535 = f_rx_msb ? _4534 : _4531;
    assign _5774 = f_a_rx_op == _3402;
    assign _5776 = _5774 ? _590 : f_rx_msb;
    assign _5772 = f_a_rx_op == _2791;
    assign _5778 = _5772 ? _588 : _5776;
    assign _5779 = f_act_en ? _5778 : f_rx_msb;
    assign _286 = _5779;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_rx_msb <= _588;
        else
            f_rx_msb <= _286;
    end
    assign _4528 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4523 = f_rx_n[2:0];
    assign _4524 = _869 - _4523;
    always @* begin
        case (_4524)
        0:
            _4578 = _4528;
        1:
            _4578 = _4535;
        2:
            _4578 = _4542;
        3:
            _4578 = _4549;
        4:
            _4578 = _4556;
        5:
            _4578 = _4563;
        6:
            _4578 = _4570;
        default:
            _4578 = _4577;
        endcase
    end
    assign _5797 = _5223[3:0];
    assign _5796 = f_rx_sr[3:0];
    assign _5798 = { _5796,
                     _5797 };
    assign _5794 = _5223[1:0];
    assign _5793 = f_rx_sr[5:0];
    assign _5795 = { _5793,
                     _5794 };
    assign _5791 = _5223[0:0];
    assign _5790 = f_rx_sr[6:0];
    assign _5792 = { _5790,
                     _5791 };
    always @* begin
        case (_5217)
        0:
            _5799 = _5792;
        1:
            _5799 = _5795;
        2:
            _5799 = _5798;
        default:
            _5799 = _5223;
        endcase
    end
    assign _5787 = f_rx_sr[7:4];
    assign _5786 = _5223[3:0];
    assign _5788 = { _5786,
                     _5787 };
    assign _5784 = f_rx_sr[7:2];
    assign _5783 = _5223[1:0];
    assign _5785 = { _5783,
                     _5784 };
    assign _5781 = f_rx_sr[7:1];
    always @* begin
        case (_5217)
        0:
            _5222 = _1331;
        1:
            _5222 = _4274;
        2:
            _5222 = _4275;
        default:
            _5222 = _1327;
        endcase
    end
    assign _5205 = _5203[7:4];
    assign _5206 = { _2754,
                     _5205 };
    assign _5201 = _5199[7:2];
    assign _5202 = { _2842,
                     _5201 };
    assign _5197 = _5195[7:1];
    assign _5198 = { _588,
                     _5197 };
    assign _288 = host_rx_inv;
    assign _5192 = { _288,
                     _288 };
    assign _5193 = { _5192,
                     _5192 };
    assign _5194 = { _5193,
                     _5193 };
    assign _5195 = f_pins_s ^ _5194;
    assign _5191 = _5188[0:0];
    assign _5199 = _5191 ? _5198 : _5195;
    assign _5190 = _5188[1:1];
    assign _5203 = _5190 ? _5202 : _5199;
    assign _5189 = _5188[2:2];
    assign _5207 = _5189 ? _5206 : _5203;
    assign _5223 = _5207 & _5222;
    assign _5780 = _5223[0:0];
    assign _5782 = { _5780,
                     _5781 };
    always @* begin
        case (_5217)
        0:
            _5789 = _5782;
        1:
            _5789 = _5785;
        2:
            _5789 = _5788;
        default:
            _5789 = _5223;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5800 = f_rx_sr;
        1:
            _5800 = _5789;
        2:
            _5800 = _5799;
        default:
            _5800 = f_rx_sr;
        endcase
    end
    assign _5801 = f_act_en ? _5800 : f_rx_sr;
    assign _289 = _5801;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_rx_sr <= _615;
        else
            f_rx_sr <= _289;
    end
    assign _4579 = f_partial ? _4578 : f_rx_sr;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_eng_d <= _615;
        else
            f_eng_d <= _4579;
    end
    assign _5767 = f_eng_wait & f_eng_push;
    assign _5830 = _5767 ? f_eng_wait : _588;
    assign _5761 = ~ f_eng_wait;
    assign _5762 = _5761 & f_eng_push;
    assign _5828 = _5762 ? _590 : f_eng_wait;
    assign _5817 = _5815[3:0];
    assign _5215 = _291[4:3];
    assign _291 = host_rx_group;
    assign _5212 = _291[2:0];
    assign _5188 = _5187[2:0];
    assign _5213 = _5188 == _5212;
    assign _5216 = _5213 ? _5215 : _2842;
    assign _5186 = _293[39:35];
    assign _5185 = _293[34:30];
    assign _5184 = _293[29:25];
    assign _5183 = _293[24:20];
    assign _5182 = _293[19:15];
    assign _5181 = _293[14:10];
    assign _5180 = _293[9:5];
    assign _293 = host_rx_map;
    assign _5179 = _293[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5187 = _5179;
        1:
            _5187 = _5180;
        2:
            _5187 = _5181;
        3:
            _5187 = _5182;
        4:
            _5187 = _5183;
        5:
            _5187 = _5184;
        6:
            _5187 = _5185;
        default:
            _5187 = _5186;
        endcase
    end
    assign _5208 = _5187[4:3];
    assign _5210 = _5208 == _2842;
    assign _5211 = ~ _5210;
    assign _5217 = _5211 ? _5208 : _5216;
    always @* begin
        case (_5217)
        0:
            _5814 = _3298;
        1:
            _5814 = _4046;
        2:
            _5814 = _4058;
        default:
            _5814 = _4082;
        endcase
    end
    assign _5809 = { gnd,
                     f_rx_n };
    assign _5815 = _5809 + _5814;
    assign _5816 = _4082 < _5815;
    assign _5819 = _5816 ? _2596 : _5817;
    assign _5805 = f_a_rx_op == _2763;
    assign _5807 = _5805 ? _2754 : f_rx_n;
    assign _5803 = f_a_rx_op == _3402;
    assign _5820 = _5803 ? _5819 : _5807;
    assign _5802 = f_a_rx_op == _2791;
    assign _5821 = _5802 ? _5819 : _5820;
    assign _5822 = f_act_en ? _5821 : f_rx_n;
    assign _294 = _5822;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_rx_n <= _2754;
        else
            f_rx_n <= _294;
    end
    assign _2566 = f_rx_n == _2754;
    assign _2567 = ~ _2566;
    assign _2557 = _2044[102:100];
    assign _2556 = _2038[102:100];
    assign _2555 = _2032[102:100];
    assign _2554 = _1492[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2554;
        1:
            f_w_rx_pin = _2555;
        2:
            f_w_rx_pin = _2556;
        default:
            f_w_rx_pin = _2557;
        endcase
    end
    assign _2559 = f_w_rx_pin[0:0];
    assign _2553 = ~ f_entry_now;
    assign f_partial = _2553 & _2559;
    assign _2561 = ~ f_partial;
    assign _2568 = _2561 | _2567;
    assign _2546 = _2044[97:96];
    assign _2545 = _2038[97:96];
    assign _2544 = _2032[97:96];
    assign _2543 = _1492[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2543;
        1:
            f_w_rx_op = _2544;
        2:
            f_w_rx_op = _2545;
        default:
            f_w_rx_op = _2546;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2842 : f_w_rx_op;
    assign _2551 = f_a_rx_op == _2763;
    assign _2552 = f_act_en & _2551;
    assign _2569 = _2552 & _2568;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_eng_push <= _588;
        else
            f_eng_push <= _2569;
    end
    assign _2578 = f_eng_wait | f_eng_push;
    assign _2575 = _1338 | _1432;
    assign _2576 = ~ _2575;
    assign _2574 = ~ _1304;
    assign _2577 = _2574 & _2576;
    assign _2579 = _2577 & _2578;
    assign _5831 = _2579 ? _5830 : _5828;
    assign _296 = host_rx_commit;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5825 <= _588;
        else
            _5825 <= f_viol_now;
    end
    assign _297 = _5825;
    assign _5826 = _297 & _296;
    assign _298 = _5826;
    assign _5833 = _298 ? _588 : _5831;
    assign _299 = _5833;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_eng_wait <= _588;
        else
            f_eng_wait <= _299;
    end
    assign _5834 = f_eng_wait ? _5765 : f_eng_d;
    assign _5836 = _1436 ? _5835 : _5834;
    assign _5837 = _1304 ? g_byte_0 : _5836;
    assign _300 = _5837;
    assign _301 = _300;
    assign _4587 = { gnd,
                     _301 };
    assign _303 = host_tx_data;
    assign _305 = host_tx_mark;
    assign _4586 = { _305,
                     _303 };
    assign _4588 = _421 ? _4587 : _4586;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4602 <= _4784;
        else
            if (_4601)
                _4602 <= _4588;
    end
    assign _5843 = _4585 + _3298;
    assign _5840 = ~ f_tx_empty;
    assign _3074 = ~ _416;
    assign _3075 = _400 & _3074;
    assign _3076 = ~ _3075;
    assign _3077 = _3073 & _3076;
    assign _3067 = ~ _482;
    assign _3068 = _484 & _3067;
    assign _3069 = ~ _3068;
    assign _3070 = _3066 & _3069;
    assign _3078 = _3070 | _3077;
    assign _3028 = f_a_tx_op == _3402;
    assign _3023 = _1556[28:27];
    assign _3021 = _2044[95:94];
    assign _3020 = _2038[95:94];
    assign _3019 = _2032[95:94];
    assign _3018 = _1492[95:94];
    always @* begin
        case (f_winner)
        0:
            _3022 = _3018;
        1:
            _3022 = _3019;
        2:
            _3022 = _3020;
        default:
            _3022 = _3021;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3023 : _3022;
    assign _3026 = f_a_tx_op == _2791;
    assign _3029 = _3026 | _3028;
    assign _5838 = f_act_en & _3029;
    assign _5839 = _5838 | _3078;
    assign _306 = _5839;
    assign _5841 = _306 & _5840;
    assign _5844 = _5841 ? _5843 : _4585;
    assign _307 = _5844;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _4585 <= _3296;
        else
            _4585 <= _307;
    end
    always @* begin
        case (_4585)
        0:
            _4789 = _4602;
        1:
            _4789 = _4608;
        2:
            _4789 = _4614;
        3:
            _4789 = _4620;
        4:
            _4789 = _4626;
        5:
            _4789 = _4632;
        6:
            _4789 = _4638;
        7:
            _4789 = _4644;
        8:
            _4789 = _4650;
        9:
            _4789 = _4656;
        10:
            _4789 = _4662;
        11:
            _4789 = _4668;
        12:
            _4789 = _4674;
        13:
            _4789 = _4680;
        14:
            _4789 = _4686;
        15:
            _4789 = _4692;
        16:
            _4789 = _4698;
        17:
            _4789 = _4704;
        18:
            _4789 = _4710;
        19:
            _4789 = _4716;
        20:
            _4789 = _4722;
        21:
            _4789 = _4728;
        22:
            _4789 = _4734;
        23:
            _4789 = _4740;
        24:
            _4789 = _4746;
        25:
            _4789 = _4752;
        26:
            _4789 = _4758;
        27:
            _4789 = _4764;
        28:
            _4789 = _4770;
        29:
            _4789 = _4776;
        30:
            _4789 = _4782;
        default:
            _4789 = _4788;
        endcase
    end
    assign _4790 = _4789[7:0];
    assign _5663 = ~ _482;
    assign _5664 = _484 & _5663;
    assign _5665 = _5664 ? _276 : _4790;
    assign _5667 = _3041 ? _1327 : _5665;
    assign _5851 = g_byte_0[7:1];
    assign _5852 = { _900,
                     _5851 };
    assign _5849 = g_byte_0[6:0];
    assign _5850 = { _5849,
                     _900 };
    assign _5853 = _310 ? _5852 : _5850;
    assign _5854 = _1240 ? _5853 : _5848;
    assign _5855 = _1231 ? _5854 : _5848;
    assign _5856 = _1211 ? _5855 : _5848;
    assign _5857 = _909 ? _5848 : _5856;
    assign _5845 = g_data_left_0 ? _5668 : g_byte_0;
    assign _5846 = _882 ? g_byte_0 : _5845;
    assign _5847 = _1283 ? _5846 : g_byte_0;
    assign _5848 = _1275 ? _5847 : g_byte_0;
    assign _5858 = _852 ? _5857 : _5848;
    assign _308 = _5858;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_byte_0 <= _615;
        else
            g_byte_0 <= _308;
    end
    assign _5668 = _3036 ? _5667 : g_byte_0;
    assign _5669 = _5668[0:0];
    assign _5677 = { _5669,
                     _5670,
                     _5671,
                     _5672,
                     _5673,
                     _5674,
                     _5675,
                     _5676 };
    assign _310 = host_lane0_lsb_first;
    assign _5678 = _310 ? _5668 : _5677;
    assign _5679 = _5678[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5687 = _5679;
        1:
            _5687 = _5680;
        2:
            _5687 = _5681;
        3:
            _5687 = _5682;
        4:
            _5687 = _5683;
        5:
            _5687 = _5684;
        6:
            _5687 = _5685;
        default:
            _5687 = _5686;
        endcase
    end
    assign _312 = host_lane0_crc_inv;
    assign _314 = host_lane0_init;
    assign _5894 = g_crc_0[30:0];
    assign _5896 = { _5894,
                     _588 };
    assign _5887 = g_crc_0[31:31];
    assign _5888 = _900 ^ _5887;
    assign _5890 = _5888 ? _316 : _2836;
    assign _5884 = g_crc_0[30:0];
    assign _5886 = { _5884,
                     _588 };
    assign _5891 = _5886 ^ _5890;
    assign _5880 = g_cnt_0[5:0];
    assign _5881 = _5880 < _432;
    assign _5882 = ~ _5881;
    assign _5875 = g_cnt_0[15:6];
    assign _5877 = _5875 == _3343;
    assign _5878 = ~ _5877;
    assign _5874 = ~ _460;
    assign _5879 = _5874 | _5878;
    assign _5883 = _5879 | _5882;
    assign _5892 = _5883 ? _5891 : _5873;
    assign _5893 = _1231 ? _5892 : _5873;
    assign _5897 = _5117 ? _5896 : _5893;
    assign _5898 = _1211 ? _5897 : _5873;
    assign _5899 = _909 ? _5873 : _5898;
    assign _316 = host_lane0_poly;
    assign _5865 = g_crc_0[31:31];
    assign _5866 = _5689 ^ _5865;
    assign _5868 = _5866 ? _316 : _2836;
    assign _5862 = g_crc_0[30:0];
    assign _5864 = { _5862,
                     _588 };
    assign _5869 = _5864 ^ _5868;
    assign _5859 = g_crc_0[30:0];
    assign _5861 = { _5859,
                     _588 };
    assign _5870 = g_data_left_0 ? _5869 : _5861;
    assign _5871 = _882 ? g_crc_0 : _5870;
    assign _5872 = _1283 ? _5871 : g_crc_0;
    assign _5873 = _1275 ? _5872 : g_crc_0;
    assign _5900 = _852 ? _5899 : _5873;
    assign _5901 = _642 ? _314 : _5900;
    assign _5903 = _640 ? _2836 : _5901;
    assign _317 = _5903;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_crc_0 <= _2836;
        else
            g_crc_0 <= _317;
    end
    assign _5121 = g_crc_0[31:31];
    assign _5122 = _5121 ^ _312;
    assign _5688 = g_data_left_0 ? _5687 : _5122;
    assign _5689 = _882 ? _906 : _5688;
    always @* begin
        case (_471)
        0:
            _5916 = _5689;
        1:
            _5916 = _5914;
        2:
            _5916 = _5915;
        default:
            _5916 = _5689;
        endcase
    end
    assign _5917 = _1283 ? _5916 : _590;
    assign _5918 = _1275 ? _5917 : f_lane0_out;
    assign _848 = f_strobes[7:7];
    assign _847 = f_strobes[6:6];
    assign _846 = f_strobes[5:5];
    assign _845 = f_strobes[4:4];
    assign _844 = f_strobes[3:3];
    assign _843 = f_strobes[2:2];
    assign _842 = f_strobes[1:1];
    assign _841 = f_strobes[0:0];
    assign _319 = host_lane0_samp_dly;
    always @* begin
        case (_319)
        0:
            f_samp0 = _841;
        1:
            f_samp0 = _842;
        2:
            f_samp0 = _843;
        3:
            f_samp0 = _844;
        4:
            f_samp0 = _845;
        5:
            f_samp0 = _846;
        6:
            f_samp0 = _847;
        default:
            f_samp0 = _848;
        endcase
    end
    assign _835 = ~ _829;
    assign _836 = _832 & _835;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _832 <= _588;
        else
            _832 <= _829;
    end
    assign _833 = ~ _832;
    assign _825 = _560[7:7];
    assign _824 = _560[6:6];
    assign _823 = _560[5:5];
    assign _822 = _560[4:4];
    assign _821 = _560[3:3];
    assign _820 = _560[2:2];
    assign _819 = _560[1:1];
    assign _818 = _560[0:0];
    assign _321 = host_lane0_clk_pin;
    always @* begin
        case (_321)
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
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _829 <= _588;
        else
            _829 <= _826;
    end
    assign _834 = _829 & _833;
    assign _323 = host_lane0_clk_edge;
    assign _837 = _323 ? _836 : _834;
    assign _850 = _649 ? f_samp0 : _837;
    assign _1270 = g_ph_0 == _2517;
    assign _1267 = ~ _793;
    assign _1266 = ~ _787;
    assign _1268 = _1266 & _1267;
    assign _1271 = _1268 & _1270;
    assign _1272 = _683 ? vdd : _1271;
    assign _1265 = ~ _677;
    assign _1273 = _1265 & _1272;
    assign _1274 = _650 ? _850 : _1273;
    assign _5910 = ~ _1274;
    assign _5907 = _471 == _3402;
    assign _5904 = ~ _482;
    assign _5905 = _647 & _5904;
    assign _5908 = _5905 & _5907;
    assign _5909 = _5908 & _851;
    assign _5911 = _5909 & _5910;
    assign _5919 = _5911 ? _5662 : _5918;
    assign _5921 = _867 ? _590 : _5919;
    assign _5923 = _1254 ? _590 : _5921;
    assign _5925 = _642 ? _590 : _5923;
    assign _5927 = _640 ? _590 : _5925;
    assign _324 = _5927;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _324;
    end
    assign _865 = _662 == f_lane0_out;
    assign _866 = ~ _865;
    assign _859 = _471 == _3402;
    assign _860 = ~ _859;
    assign _856 = ~ _477;
    assign _326 = host_lane0_readback;
    assign _853 = ~ _482;
    assign _854 = _647 & _853;
    assign _855 = _854 & _326;
    assign _857 = _855 & _856;
    assign _861 = _857 & _860;
    assign _862 = _861 & _851;
    assign _867 = _862 & _866;
    assign _4322 = _867 | _1254;
    assign _4323 = _4322 | _642;
    assign _4324 = _4323 | _640;
    assign _5930 = _4324 ? _588 : _5928;
    assign _327 = _5930;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_ck_slot_0 <= _588;
        else
            g_ck_slot_0 <= _327;
    end
    assign _4327 = ~ _477;
    assign _329 = host_lane0_ck_en;
    assign _4325 = ~ _482;
    assign _4326 = _4325 & _329;
    assign _4328 = _4326 & _4327;
    assign _4330 = _4328 & _647;
    assign _4334 = _4330 & g_ck_slot_0;
    assign _4335 = _4334 & _851;
    assign f_strobe0 = _4335 & _4336;
    assign _5931 = f_strobe0 | f_strobe1;
    assign _330 = _5931;
    assign _5945 = f_strobes[6:0];
    assign _5946 = { _5945,
                     _330 };
    assign _5940 = f_lane_cmd == _3144;
    assign _5941 = _5940 & _416;
    assign _5942 = _5941 & _408;
    assign _5936 = f_lane_cmd == _910;
    assign _5937 = _5936 & _482;
    assign _5938 = _5937 & _475;
    assign _5943 = _5938 | _5942;
    assign _5933 = f_lane_cmd == _872;
    assign _5934 = _5933 | _511;
    assign _5944 = _5934 | _5943;
    assign _331 = _5944;
    assign _5948 = _331 ? _615 : _5946;
    assign _332 = _5948;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_strobes <= _615;
        else
            f_strobes <= _332;
    end
    assign _1114 = f_strobes[0:0];
    assign _334 = host_lane1_samp_dly;
    always @* begin
        case (_334)
        0:
            f_samp1 = _1114;
        1:
            f_samp1 = _1115;
        2:
            f_samp1 = _1116;
        3:
            f_samp1 = _1117;
        4:
            f_samp1 = _1118;
        5:
            f_samp1 = _1119;
        6:
            f_samp1 = _1120;
        default:
            f_samp1 = _1121;
        endcase
    end
    assign _1111 = ~ _1105;
    assign _1112 = _1108 & _1111;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1108 <= _588;
        else
            _1108 <= _1105;
    end
    assign _1109 = ~ _1108;
    assign _1101 = _560[7:7];
    assign _1100 = _560[6:6];
    assign _1099 = _560[5:5];
    assign _1098 = _560[4:4];
    assign _1097 = _560[3:3];
    assign _1096 = _560[2:2];
    assign _1095 = _560[1:1];
    assign _1094 = _560[0:0];
    assign _336 = host_lane1_clk_pin;
    always @* begin
        case (_336)
        0:
            _1102 = _1094;
        1:
            _1102 = _1095;
        2:
            _1102 = _1096;
        3:
            _1102 = _1097;
        4:
            _1102 = _1098;
        5:
            _1102 = _1099;
        6:
            _1102 = _1100;
        default:
            _1102 = _1101;
        endcase
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1105 <= _588;
        else
            _1105 <= _1102;
    end
    assign _1110 = _1105 & _1109;
    assign _338 = host_lane1_clk_edge;
    assign _1113 = _338 ? _1112 : _1110;
    assign _1123 = _928 ? f_samp1 : _1113;
    assign _1398 = g_ph == _2517;
    assign _1395 = ~ _1069;
    assign _1394 = ~ _1063;
    assign _1396 = _1394 & _1395;
    assign _1399 = _1396 & _1398;
    assign _1400 = _962 ? vdd : _1399;
    assign _1393 = ~ _956;
    assign _1401 = _1393 & _1400;
    assign _1402 = _929 ? _1123 : _1401;
    assign _1391 = ~ _416;
    assign _6207 = ~ _3225;
    assign _5525 = _400 & _416;
    assign _5526 = _5525 & f_pkt_wv1;
    assign _3223 = f_pkt_addr1 < _3134;
    assign _3224 = ~ _3223;
    assign _3218 = { gnd,
                     _606 };
    assign _340 = host_pkt1_start;
    assign _3217 = { gnd,
                     _340 };
    assign f_pkt_addr1 = _3217 + _3218;
    assign _3220 = f_pkt_addr1[12:12];
    assign _3221 = ~ _3220;
    assign _342 = host_pkt1_len;
    assign _5961 = 12'b000000000001;
    assign _5962 = _606 + _5961;
    assign _5959 = _606 + _5961;
    assign _5957 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5960 = _5957 ? _5959 : _606;
    assign _3212 = _3210 == _2791;
    assign f_pkt_wr1 = f_rmw_go & _3212;
    assign _5950 = f_pkt_wr1 ? _588 : f_pkt_wv1;
    assign _5952 = f_pkt_acc1 ? _590 : _5950;
    assign _5954 = f_spec_we ? _588 : _5952;
    assign _343 = _5954;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_pkt_wv1 <= _588;
        else
            f_pkt_wv1 <= _343;
    end
    assign _3194 = ~ f_pkt_wv1;
    assign _3214 = _3194 | f_pkt_wr1;
    assign _3189 = _400 & _416;
    assign f_pkt_push1 = _1429 & _3189;
    assign _3215 = f_pkt_push1 & _3214;
    assign f_pkt_acc1 = _3215 & _3225;
    assign _5963 = f_pkt_acc1 ? _5962 : _5960;
    assign _5965 = _5956 ? _2852 : _5963;
    assign _344 = _5965;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _606 <= _2852;
        else
            _606 <= _344;
    end
    assign _3216 = _606 < _342;
    assign _3222 = _3216 & _3221;
    assign _3225 = _3222 & _3224;
    assign _5522 = ~ _5521;
    assign _5517 = ~ _5516;
    assign _3090 = _959 | _926;
    assign _5973 = _5956 ? _590 : _5511;
    assign _5975 = _5971 ? _588 : _5973;
    assign _345 = _5975;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5511 <= _588;
        else
            _5511 <= _345;
    end
    assign _5507 = ~ _416;
    assign _5508 = _400 & _5507;
    assign _5512 = _5508 & _5511;
    assign _5513 = _5512 & _3090;
    assign _5518 = _5513 & _5517;
    assign _5523 = _5518 & _5522;
    assign f_pkt_tx_req1 = _5523 & _3225;
    assign _5732 = f_pkt_tx_req1 | _5526;
    assign _5999 = f_pkt_wr0 ? _588 : f_pkt_wv0;
    assign _532 = 7'b1000000;
    assign _5979 = _532 < _347;
    assign _347 = host_spec_locs;
    assign _5977 = _347 == _3397;
    assign _5980 = _5977 | _5979;
    assign _5982 = _5980 ? _532 : _347;
    assign _5983 = f_spec_we ? _5982 : _534;
    assign _348 = _5983;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _534 <= _532;
        else
            _534 <= _348;
    end
    assign _3134 = { _534,
                     _5283 };
    assign _3247 = f_pkt_addr0 < _3134;
    assign _3248 = ~ _3247;
    assign _3242 = { gnd,
                     _609 };
    assign _350 = host_pkt0_start;
    assign _3241 = { gnd,
                     _350 };
    assign f_pkt_addr0 = _3241 + _3242;
    assign _3244 = f_pkt_addr0[12:12];
    assign _3245 = ~ _3244;
    assign _352 = host_pkt0_len;
    assign _5989 = _609 + _5961;
    assign _5986 = _609 + _5961;
    assign _5984 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5987 = _5984 ? _5986 : _609;
    assign _5990 = f_pkt_acc0 ? _5989 : _5987;
    assign _5992 = _5705 ? _2852 : _5990;
    assign _353 = _5992;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _609 <= _2852;
        else
            _609 <= _353;
    end
    assign _3240 = _609 < _352;
    assign _3246 = _3240 & _3245;
    assign _3249 = _3246 & _3248;
    assign _5995 = f_pkt_g1 ? _2791 : _3402;
    assign _5997 = f_pkt_g0 ? _2842 : _5995;
    assign _354 = _5997;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3210 <= _2842;
        else
            _3210 <= _354;
    end
    assign _3236 = _3210 == _2842;
    assign f_pkt_wr0 = f_rmw_go & _3236;
    assign _3234 = ~ f_pkt_wv0;
    assign _3238 = _3234 | f_pkt_wr0;
    assign _3229 = _484 & _482;
    assign f_pkt_push0 = _1301 & _3229;
    assign _3239 = f_pkt_push0 & _3238;
    assign f_pkt_acc0 = _3239 & _3249;
    assign _6001 = f_pkt_acc0 ? _590 : _5999;
    assign _6003 = f_spec_we ? _588 : _6001;
    assign _355 = _6003;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_pkt_wv0 <= _588;
        else
            f_pkt_wv0 <= _355;
    end
    assign _5502 = _484 & _482;
    assign _5503 = _5502 & f_pkt_wv0;
    assign _5729 = f_pkt_tx_req0 | _5503;
    assign _5730 = ~ _5729;
    assign _5731 = _5483 & _5730;
    assign f_pkt_g1 = _5731 & _5732;
    assign _6004 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6006 = _5956 ? _588 : _6004;
    assign _6008 = _5971 ? _588 : _6006;
    assign _356 = _6008;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5521 <= _588;
        else
            _5521 <= _356;
    end
    assign _6200 = _5521 ? _590 : _5516;
    assign _357 = _5516;
    assign _3051 = ~ _357;
    assign _3049 = ~ _416;
    assign _3050 = _400 & _3049;
    assign _3052 = _3050 ? _3051 : f_tx_empty;
    assign _3072 = ~ _3052;
    assign _6016 = g_bitpos + _910;
    assign _6017 = _1368 ? _6016 : _6014;
    assign _6018 = _1359 ? _6017 : _6014;
    assign _6019 = _1339 ? _6018 : _6014;
    assign _6020 = _1182 ? _6014 : _6019;
    assign _6010 = g_bitpos + _910;
    assign _6011 = g_data_left ? _6010 : g_bitpos;
    assign _6012 = _1155 ? g_bitpos : _6011;
    assign _6013 = _1411 ? _6012 : g_bitpos;
    assign _6014 = _1403 ? _6013 : g_bitpos;
    assign _6021 = _1125 ? _6020 : _6014;
    assign _6023 = _921 ? _869 : _6021;
    assign _358 = _6023;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_bitpos <= _869;
        else
            g_bitpos <= _358;
    end
    assign _3046 = g_bitpos == _869;
    assign _6039 = _6038 ? _6036 : g_lim;
    assign _6040 = g_len_cap ? _6039 : g_lim;
    assign _359 = _6040;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_lim <= _615;
        else
            g_lim <= _359;
    end
    assign _1356 = { _615,
                     g_lim };
    assign _361 = host_lane1_frame_bits;
    assign _6031 = g_sr[3:0];
    assign _363 = host_lane1_len_max;
    assign _6032 = _363 < _6031;
    assign _6033 = _6032 ? _363 : _6031;
    assign _6035 = { _588,
                     _6033,
                     _869 };
    assign _365 = host_lane1_skip;
    assign _6029 = { _2842,
                     _365 };
    assign _6036 = _6029 + _6035;
    assign _6037 = { _615,
                     _6036 };
    assign _6038 = _6037 < _361;
    assign _6061 = _6038 ? _590 : g_len_known;
    assign _367 = host_lane1_len_pos;
    assign _6047 = g_cnt[5:0];
    assign _6048 = _6047 == _367;
    assign _6043 = g_cnt[15:6];
    assign _6045 = _6043 == _3343;
    assign _6041 = ~ _393;
    assign _369 = host_lane1_len_en;
    assign _6042 = _369 & _6041;
    assign _6046 = _6042 & _6045;
    assign _6049 = _6046 & _6048;
    assign _6051 = _6049 ? _590 : g_len_cap;
    assign _6052 = _1359 ? _6051 : g_len_cap;
    assign _6053 = _1339 ? _6052 : g_len_cap;
    assign _6054 = _1182 ? g_len_cap : _6053;
    assign _6055 = _1125 ? _6054 : g_len_cap;
    assign _6057 = g_len_cap ? _588 : _6055;
    assign _6059 = _921 ? _588 : _6057;
    assign _370 = _6059;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_len_cap <= _588;
        else
            g_len_cap <= _370;
    end
    assign _6062 = g_len_cap ? _6061 : g_len_known;
    assign _6064 = _921 ? _588 : _6062;
    assign _371 = _6064;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_len_known <= _588;
        else
            g_len_known <= _371;
    end
    assign _1357 = g_len_known ? _1356 : _361;
    assign _6189 = g_cnt + _6873;
    assign _6190 = _1359 ? _6189 : _6187;
    assign _6191 = _1339 ? _6190 : _6187;
    assign _6192 = _1182 ? _6187 : _6191;
    assign _6183 = g_cnt + _6873;
    assign _6184 = g_data_left ? _6183 : g_cnt;
    assign _6185 = _1155 ? g_cnt : _6184;
    assign _373 = host_lane1_crc_width;
    assign _6174 = g_left - _5058;
    assign _5033 = ~ g_data_left;
    assign _375 = host_lane1_align;
    assign _6163 = _416 & _375;
    assign _377 = host_lane1_sync_mask;
    assign _379 = host_lane1_sync;
    assign _6066 = _410 == _2791;
    assign _6067 = _6066 ? _941 : g_prev;
    assign _6068 = _1125 ? _6067 : g_prev;
    assign _6070 = _921 ? _590 : _6068;
    assign _380 = _6070;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_prev <= vdd;
        else
            g_prev <= _380;
    end
    assign _1172 = _941 == g_prev;
    assign _6072 = _6071 ? _941 : _1168;
    assign _6073 = _1125 ? _1168 : _6072;
    assign _381 = _6073;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1168 <= _588;
        else
            _1168 <= _381;
    end
    assign _1164 = ~ _1043;
    assign _1042 = ~ g_slip;
    assign _1037 = _1034[17:0];
    assign _1033 = 19'b0000000000000000000;
    assign _1031 = _971 + _973;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1034 <= _1033;
        else
            _1034 <= _1031;
    end
    assign _1035 = _1034[18:18];
    assign _1036 = ~ _1035;
    assign _1038 = { _1036,
                     _1037 };
    assign _1029 = _1021[17:0];
    assign _1027 = _1021[18:18];
    assign _1028 = ~ _1027;
    assign _1030 = { _1028,
                     _1029 };
    assign _1039 = _1030 < _1038;
    assign _1024 = _1021[17:0];
    assign _1019 = ~ _999;
    assign _1018 = ~ _1017;
    assign _1020 = _1018 & _1019;
    assign _1014 = { gnd,
                     g_ph };
    assign _1007 = g_ph == _2517;
    assign _1008 = { _1007,
                     _1007 };
    assign _1009 = { _1008,
                     _1008 };
    assign _1010 = { _1009,
                     _1009 };
    assign _1011 = { _1010,
                     _1010 };
    assign _1012 = { _1011,
                     _1007 };
    assign _1005 = { gnd,
                     _1004 };
    assign _1013 = _1005 | _1012;
    assign _998 = ~ _997;
    assign _6142 = ~ g_hoff;
    assign _6139 = _959 & _948;
    assign _6140 = _6139 & _950;
    assign _6141 = _6140 ? _997 : g_hoff;
    assign _1065 = _1049 < g_ph;
    assign _1066 = ~ _1065;
    assign _1004 = g_ph - _6873;
    assign _6124 = g_ph + _6873;
    assign _6125 = _1069 ? _6124 : g_ph;
    assign _6126 = _1063 ? _1004 : _6125;
    assign _6128 = _962 ? _2517 : _6126;
    assign _6129 = _956 ? _1049 : _6128;
    assign _6131 = _6129 + _6873;
    assign _6107 = _6103 == _2469;
    assign _6099 = { gnd,
                     _389 };
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _6102 <= _2469;
        else
            _6102 <= _6099;
    end
    assign _6094 = 17'b00000000000000001;
    assign _6093 = { gnd,
                     _389 };
    assign _6095 = _6093 - _6094;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _6098 <= _2469;
        else
            _6098 <= _6095;
    end
    assign _383 = host_lane1_div_frac;
    assign _6111 = { gnd,
                     _383 };
    assign _6113 = _6112[7:0];
    assign _6114 = _6109 ? _6113 : _6082;
    assign _6115 = _6079 ? _6114 : _6082;
    assign _6117 = _921 ? _615 : _6115;
    assign _384 = _6117;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _6082 <= _615;
        else
            _6082 <= _384;
    end
    assign _6110 = { gnd,
                     _6082 };
    assign _6112 = _6110 + _6111;
    assign _6118 = _6112[8:8];
    assign _6119 = _6109 ? _6118 : g_extra;
    assign _6120 = _6079 ? _6119 : g_extra;
    assign _6122 = _921 ? _588 : _6120;
    assign _385 = _6122;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_extra <= _588;
        else
            g_extra <= _385;
    end
    assign _6103 = g_extra ? _6102 : _6098;
    assign _6089 = { gnd,
                     g_ph };
    assign _6104 = _6089 == _6103;
    assign _1068 = _1043 & _1067;
    assign _1069 = _1068 & g_hoff;
    assign _6087 = ~ _1069;
    assign _1062 = ~ g_hoff;
    assign _1061 = _1043 & _1060;
    assign _1063 = _1061 & _1062;
    assign _6086 = ~ _1063;
    assign _6088 = _6086 & _6087;
    assign _6105 = _6088 & _6104;
    assign _960 = ~ _950;
    assign _961 = _959 | _960;
    assign _962 = _948 & _961;
    assign _6108 = _962 ? _6107 : _6105;
    assign _6084 = ~ _956;
    assign _6083 = ~ _929;
    assign _6085 = _6083 & _6084;
    assign _6109 = _6085 & _6108;
    assign _6133 = _6109 ? _2517 : _6131;
    assign _6078 = ~ _929;
    assign _6075 = _959 & _948;
    assign _6074 = _926 | _965;
    assign _6076 = _6074 | _6075;
    assign _6077 = _6076 | _1389;
    assign _6079 = _6077 & _6078;
    assign _6134 = _6079 ? _6133 : g_ph;
    assign _6136 = _921 ? _2517 : _6134;
    assign _386 = _6136;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_ph <= _2517;
        else
            g_ph <= _386;
    end
    assign _1064 = g_ph < _1049;
    assign _992 = _708[7:7];
    assign _991 = _708[6:6];
    assign _990 = _708[5:5];
    assign _989 = _708[4:4];
    assign _988 = _708[3:3];
    assign _987 = _708[2:2];
    assign _986 = _708[1:1];
    assign _985 = _708[0:0];
    always @* begin
        case (_406)
        0:
            _993 = _985;
        1:
            _993 = _986;
        2:
            _993 = _987;
        3:
            _993 = _988;
        4:
            _993 = _989;
        5:
            _993 = _990;
        6:
            _993 = _991;
        default:
            _993 = _992;
        endcase
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _996 <= _588;
        else
            _996 <= _993;
    end
    assign _997 = _996 == _941;
    assign _1016 = ~ g_hoff;
    assign _1017 = _1016 & _997;
    assign _1067 = _1017 ? _1066 : _1064;
    assign _1058 = _1021[17:0];
    assign _1056 = _1021[18:18];
    assign _1057 = ~ _1056;
    assign _1059 = { _1057,
                     _1058 };
    assign _1054 = _1051[17:0];
    assign _1045 = _389[15:1];
    assign _1046 = { _588,
                     _1045 };
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1049 <= _2517;
        else
            _1049 <= _1046;
    end
    assign _1051 = { gnd,
                     _1049,
                     _2791 };
    assign _1052 = _1051[18:18];
    assign _1053 = ~ _1052;
    assign _1055 = { _1053,
                     _1054 };
    assign _1060 = _1055 < _1059;
    assign _6137 = _1060 | _1067;
    assign _6138 = _1043 & _6137;
    assign _6143 = _6138 ? _6142 : _6141;
    assign _6144 = _956 ? _997 : _6143;
    assign _6146 = _921 ? _588 : _6144;
    assign _387 = _6146;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_hoff <= _588;
        else
            g_hoff <= _387;
    end
    assign _999 = g_hoff & _998;
    assign _1015 = _999 ? _1014 : _1013;
    assign _1021 = { _1015,
                     _1020,
                     vdd };
    assign _1022 = _1021[18:18];
    assign _1023 = ~ _1022;
    assign _1025 = { _1023,
                     _1024 };
    assign _980 = _977[17:0];
    assign _973 = { _869,
                    _389 };
    assign _389 = host_lane1_div_int;
    assign _969 = _389[15:1];
    assign _971 = { _2842,
                    _969,
                    _2842 };
    assign _974 = _971 - _973;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _977 <= _1033;
        else
            _977 <= _974;
    end
    assign _978 = _977[18:18];
    assign _979 = ~ _978;
    assign _981 = { _979,
                    _980 };
    assign _1026 = _981 < _1025;
    assign _1040 = _1026 & _1039;
    assign _965 = g_mode == _2763;
    assign _966 = _926 | _965;
    assign _963 = _948 & _950;
    assign _967 = _963 & _966;
    assign _1041 = _967 & _1040;
    assign _1043 = _1041 & _1042;
    assign _6071 = _1043 | _956;
    assign _6148 = _6071 ? _590 : _1162;
    assign _6150 = _1125 ? _588 : _6148;
    assign _6152 = _921 ? _588 : _6150;
    assign _390 = _6152;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1162 <= _588;
        else
            _1162 <= _390;
    end
    assign _1158 = ~ _929;
    assign _1159 = _950 & _1158;
    assign _1163 = _1159 & _1162;
    assign _1165 = _1163 & _1164;
    assign _1169 = _1165 ? _1168 : _941;
    assign _1157 = _410 == _2791;
    assign _1173 = _1157 ? _1172 : _1169;
    assign _6153 = _1339 ? _5009 : g_sr;
    assign _6154 = _1182 ? g_sr : _6153;
    assign _6155 = _1125 ? _6154 : g_sr;
    assign _6157 = _921 ? _2517 : _6155;
    assign _391 = _6157;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_sr <= _2517;
        else
            g_sr <= _391;
    end
    assign _5008 = g_sr[14:0];
    assign _5009 = { _5008,
                     _1173 };
    assign _5010 = _5009 ^ _379;
    assign _5011 = _5010 & _377;
    assign _5013 = _5011 == _2517;
    assign _393 = host_lane1_crc_resid;
    assign _5003 = ~ _393;
    assign _5004 = _5003 | g_hunt;
    assign _5014 = _5004 & _5013;
    assign _6159 = _5014 ? _588 : g_hunt;
    assign _6160 = _1339 ? _6159 : g_hunt;
    assign _6161 = _1182 ? g_hunt : _6160;
    assign _6162 = _1125 ? _6161 : g_hunt;
    assign _6164 = _921 ? _6163 : _6162;
    assign _394 = _6164;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_hunt <= _588;
        else
            g_hunt <= _394;
    end
    assign _5031 = ~ g_hunt;
    assign _5030 = _1125 & _1339;
    assign _5032 = _5030 & _5031;
    assign _5034 = _5032 & _5033;
    assign _5035 = _5034 & _1410;
    assign _6175 = _5035 ? _6174 : _6172;
    assign _1339 = ~ _1155;
    assign _6176 = _1339 ? _6175 : _6172;
    assign _6177 = _1182 ? _6172 : _6176;
    assign _6168 = g_left - _5058;
    assign _6169 = g_data_left ? g_left : _6168;
    assign _6170 = _1155 ? g_left : _6169;
    assign _6171 = _1411 ? _6170 : g_left;
    assign _6172 = _1403 ? _6171 : g_left;
    assign _6178 = _1125 ? _6177 : _6172;
    assign _6179 = _6166 ? _373 : _6178;
    assign _6181 = _921 ? _5283 : _6179;
    assign _395 = _6181;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_left <= _5283;
        else
            g_left <= _395;
    end
    assign _1409 = g_left == _5283;
    assign _1410 = ~ _1409;
    assign _1404 = _1155 | g_data_left;
    assign _1411 = _1404 | _1410;
    assign _6186 = _1411 ? _6185 : g_cnt;
    assign _6187 = _1403 ? _6186 : g_cnt;
    assign _6193 = _1125 ? _6192 : _6187;
    assign _6195 = _921 ? _2517 : _6193;
    assign _396 = _6195;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_cnt <= _2517;
        else
            g_cnt <= _396;
    end
    assign g_data_left = g_cnt < _1357;
    assign _3043 = ~ _1155;
    assign _3044 = _3043 & g_data_left;
    assign _3047 = _3044 & _3046;
    assign _3071 = _1403 & _3047;
    assign _3073 = _3071 & _3072;
    assign _6196 = ~ _416;
    assign _6197 = _400 & _6196;
    assign _6198 = _6197 & _3073;
    assign _6202 = _6198 ? _588 : _6200;
    assign _5956 = f_lane_cmd == _3144;
    assign _6204 = _5956 ? _588 : _6202;
    assign _5969 = f_lane_cmd == _872;
    assign _5967 = f_lane_cmd == _3143;
    assign _5970 = _5967 | _5969;
    assign _5971 = _5970 | _511;
    assign _6206 = _5971 ? _588 : _6204;
    assign _397 = _6206;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5516 <= _588;
        else
            _5516 <= _397;
    end
    assign _6208 = _5516 | _6207;
    assign _398 = _6208;
    assign _1386 = ~ _416;
    assign _400 = host_pkt1_en;
    assign _1387 = _400 & _1386;
    assign _959 = g_mode == _2791;
    assign _1388 = _959 & _1387;
    assign _1389 = _1388 & _398;
    assign _1390 = _926 | _1389;
    assign _1392 = _1390 & _1391;
    assign _1403 = _1392 & _1402;
    assign _6226 = _1403 ? _6225 : g_run;
    assign _6244 = _1125 ? _6243 : _6226;
    assign _6246 = _921 ? _869 : _6244;
    assign _401 = _6246;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_run <= _869;
        else
            g_run <= _401;
    end
    assign _1154 = g_run == _260;
    assign _403 = host_lane1_stuff;
    assign _1149 = _403 == _2842;
    assign _1150 = ~ _1149;
    assign _1155 = _1150 & _1154;
    assign _1182 = _1155 & _1181;
    assign _6259 = _1182 ? _6248 : _6258;
    assign _6248 = _956 ? _588 : g_slip;
    assign _6260 = _1125 ? _6259 : _6248;
    assign _6262 = _921 ? _588 : _6260;
    assign _404 = _6262;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_slip <= _588;
        else
            g_slip <= _404;
    end
    assign _950 = _410 == _3402;
    assign _947 = ~ _929;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _944 <= _588;
        else
            _944 <= _941;
    end
    assign _937 = _560[7:7];
    assign _936 = _560[6:6];
    assign _935 = _560[5:5];
    assign _934 = _560[4:4];
    assign _933 = _560[3:3];
    assign _932 = _560[2:2];
    assign _931 = _560[1:1];
    assign _930 = _560[0:0];
    assign _406 = host_lane1_data_pin;
    always @* begin
        case (_406)
        0:
            _938 = _930;
        1:
            _938 = _931;
        2:
            _938 = _932;
        3:
            _938 = _933;
        4:
            _938 = _934;
        5:
            _938 = _935;
        6:
            _938 = _936;
        default:
            _938 = _937;
        endcase
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _941 <= _588;
        else
            _941 <= _938;
    end
    assign _945 = _941 ^ _944;
    assign _946 = _416 & _945;
    assign _948 = _946 & _947;
    assign _951 = _948 & _950;
    assign _952 = _951 & _926;
    assign _956 = _952 & g_slip;
    assign _957 = ~ _956;
    assign _1093 = _957 & _1092;
    assign _408 = host_lane1_samp_lane;
    assign _928 = _416 & _408;
    assign _929 = _412 | _928;
    assign _1124 = _929 ? _1123 : _1093;
    assign _410 = host_lane1_code;
    assign _1132 = _410 == _3402;
    assign _1133 = ~ _1132;
    assign _412 = host_lane1_clk_pin_en;
    assign _1129 = ~ _412;
    assign _414 = host_lane1_readback;
    assign _416 = host_lane1_dir;
    assign _1126 = ~ _416;
    assign _1127 = _926 & _1126;
    assign _1128 = _1127 & _414;
    assign _1130 = _1128 & _1129;
    assign _1134 = _1130 & _1133;
    assign _1135 = _1134 & _1124;
    assign _1140 = _1135 & _1139;
    assign _6272 = _1140 ? _2842 : _6270;
    assign _6326 = _1125 ? _6325 : _6272;
    assign _1382 = f_lane_cmd == _3143;
    assign _6328 = _1382 ? _2842 : _6326;
    assign _6166 = f_lane_cmd == _3142;
    assign _6335 = _6166 ? _6334 : _6328;
    assign _921 = f_lane_cmd == _3144;
    assign _6342 = _921 ? _6341 : _6335;
    assign _918 = f_lane_cmd == _872;
    assign _919 = _918 | _511;
    assign _6344 = _919 ? _2842 : _6342;
    assign _417 = _6344;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_mode <= _2842;
        else
            g_mode <= _417;
    end
    assign _926 = g_mode == _3402;
    assign _927 = _926 & _416;
    assign _1125 = _927 & _1124;
    assign _1340 = _1125 & _1339;
    assign _1345 = _1340 & _1344;
    assign _1359 = _1345 & g_data_left;
    assign _1368 = _1359 & _1367;
    assign g_rx_push = _1368 & _1373;
    assign _1377 = g_rx_push & _1376;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_push_r <= _588;
        else
            g_push_r <= _1377;
    end
    assign _1429 = g_push_r | _1428;
    assign _1432 = _1429 & _1431;
    assign _5720 = ~ _1338;
    assign _5721 = _5720 & _1432;
    assign _6346 = _5721 ? _590 : _1338;
    assign _6349 = _1436 ? _6348 : _6346;
    assign _418 = _6349;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1338 <= _588;
        else
            _1338 <= _418;
    end
    assign _1435 = _1338 | _1432;
    assign _1434 = ~ _1304;
    assign _1436 = _1434 & _1435;
    assign _1302 = _484 & _482;
    assign _1303 = ~ _1302;
    assign _1296 = ~ g_rx_push_0;
    assign _1290 = g_bitpos_0 + _910;
    assign _1285 = ~ _882;
    assign g_tx_bit_0 = _1275 & _1283;
    assign _1286 = g_tx_bit_0 & _1285;
    assign _1287 = _1286 & g_data_left_0;
    assign _1288 = _1240 | _1287;
    assign _1291 = _1288 ? _1290 : g_bitpos_0;
    assign _1293 = _1291 == _869;
    assign _1294 = ~ _1293;
    assign _1256 = ~ _440;
    assign _1255 = _1254 & _482;
    assign _1257 = _1255 & _1256;
    assign _1295 = _1257 & _1294;
    assign _1297 = _1295 & _1296;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1300 <= _588;
        else
            _1300 <= _1297;
    end
    assign _1247 = _642 & _440;
    assign _1248 = ~ _1247;
    assign _1245 = g_bitpos_0 == _3142;
    assign g_rx_push_0 = _1240 & _1245;
    assign _1249 = g_rx_push_0 & _1248;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_push_r_0 <= _588;
        else
            g_push_r_0 <= _1249;
    end
    assign _1301 = g_push_r_0 | _1300;
    assign _1304 = _1301 & _1303;
    assign _5277 = _1304 | _1436;
    assign _420 = host_rx_to_tx;
    assign _5278 = _420 & _5277;
    assign _421 = _5278;
    assign _4593 = _421 | _4592;
    assign _4595 = _4593 & _4594;
    assign _6350 = _4595 ^ _5841;
    assign _6356 = _6350 ? _6355 : _422;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _6359 <= _5283;
        else
            _6359 <= _6356;
    end
    assign _422 = _6359;
    assign f_tx_empty = _422 == _5283;
    assign _3038 = ~ _482;
    assign _3039 = _484 & _3038;
    assign _3041 = _3039 ? _3040 : f_tx_empty;
    assign _3065 = ~ _3041;
    assign _6367 = g_bitpos_0 + _910;
    assign _1236 = g_cnt_0[5:0];
    assign _1237 = _1236 < _430;
    assign _1238 = ~ _1237;
    assign _1232 = g_cnt_0[15:6];
    assign _1234 = _1232 == _3343;
    assign _1235 = ~ _1234;
    assign _1239 = _1235 | _1238;
    assign _1240 = _1231 & _1239;
    assign _6368 = _1240 ? _6367 : _6365;
    assign _6369 = _1231 ? _6368 : _6365;
    assign _6370 = _1211 ? _6369 : _6365;
    assign _6371 = _909 ? _6365 : _6370;
    assign _6361 = g_bitpos_0 + _910;
    assign _6362 = g_data_left_0 ? _6361 : g_bitpos_0;
    assign _6363 = _882 ? g_bitpos_0 : _6362;
    assign _6364 = _1283 ? _6363 : g_bitpos_0;
    assign _6365 = _1275 ? _6364 : g_bitpos_0;
    assign _6372 = _852 ? _6371 : _6365;
    assign _6374 = _642 ? _869 : _6372;
    assign _423 = _6374;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_bitpos_0 <= _869;
        else
            g_bitpos_0 <= _423;
    end
    assign _3035 = g_bitpos_0 == _869;
    assign _6390 = _6389 ? _6387 : g_lim_0;
    assign _6391 = g_len_cap_0 ? _6390 : g_lim_0;
    assign _424 = _6391;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_lim_0 <= _615;
        else
            g_lim_0 <= _424;
    end
    assign _1228 = { _615,
                     g_lim_0 };
    assign _426 = host_lane0_frame_bits;
    assign _6382 = g_sr_0[3:0];
    assign _428 = host_lane0_len_max;
    assign _6383 = _428 < _6382;
    assign _6384 = _6383 ? _428 : _6382;
    assign _6386 = { _588,
                     _6384,
                     _869 };
    assign _430 = host_lane0_skip;
    assign _6380 = { _2842,
                     _430 };
    assign _6387 = _6380 + _6386;
    assign _6388 = { _615,
                     _6387 };
    assign _6389 = _6388 < _426;
    assign _6412 = _6389 ? _590 : g_len_known_0;
    assign _432 = host_lane0_len_pos;
    assign _6398 = g_cnt_0[5:0];
    assign _6399 = _6398 == _432;
    assign _6394 = g_cnt_0[15:6];
    assign _6396 = _6394 == _3343;
    assign _6392 = ~ _460;
    assign _434 = host_lane0_len_en;
    assign _6393 = _434 & _6392;
    assign _6397 = _6393 & _6396;
    assign _6400 = _6397 & _6399;
    assign _6402 = _6400 ? _590 : g_len_cap_0;
    assign _6403 = _1231 ? _6402 : g_len_cap_0;
    assign _6404 = _1211 ? _6403 : g_len_cap_0;
    assign _6405 = _909 ? g_len_cap_0 : _6404;
    assign _6406 = _852 ? _6405 : g_len_cap_0;
    assign _6408 = g_len_cap_0 ? _588 : _6406;
    assign _6410 = _642 ? _588 : _6408;
    assign _435 = _6410;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_len_cap_0 <= _588;
        else
            g_len_cap_0 <= _435;
    end
    assign _6413 = g_len_cap_0 ? _6412 : g_len_known_0;
    assign _6415 = _642 ? _588 : _6413;
    assign _436 = _6415;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_len_known_0 <= _588;
        else
            g_len_known_0 <= _436;
    end
    assign _1229 = g_len_known_0 ? _1228 : _426;
    assign _6540 = g_cnt_0 + _6873;
    assign _1216 = ~ g_hunt_0;
    assign _1212 = _852 & _1211;
    assign _1217 = _1212 & _1216;
    assign _1231 = _1217 & g_data_left_0;
    assign _6541 = _1231 ? _6540 : _6538;
    assign _6542 = _1211 ? _6541 : _6538;
    assign _6543 = _909 ? _6538 : _6542;
    assign _6534 = g_cnt_0 + _6873;
    assign _6535 = g_data_left_0 ? _6534 : g_cnt_0;
    assign _6536 = _882 ? g_cnt_0 : _6535;
    assign _438 = host_lane0_crc_width;
    assign _6525 = g_left_0 - _5058;
    assign _5115 = ~ g_data_left_0;
    assign _440 = host_lane0_align;
    assign _6514 = _482 & _440;
    assign _442 = host_lane0_sync_mask;
    assign _444 = host_lane0_sync;
    assign _6417 = _471 == _2791;
    assign _6418 = _6417 ? _662 : g_prev_0;
    assign _6419 = _852 ? _6418 : g_prev_0;
    assign _6421 = _642 ? _590 : _6419;
    assign _445 = _6421;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _445;
    end
    assign _899 = _662 == g_prev_0;
    assign _6423 = _6422 ? _662 : _895;
    assign _6424 = _852 ? _895 : _6423;
    assign _446 = _6424;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _895 <= _588;
        else
            _895 <= _446;
    end
    assign _891 = ~ _767;
    assign _766 = ~ g_slip_0;
    assign _761 = _758[17:0];
    assign _755 = _692 + _694;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _758 <= _1033;
        else
            _758 <= _755;
    end
    assign _759 = _758[18:18];
    assign _760 = ~ _759;
    assign _762 = { _760,
                    _761 };
    assign _753 = _745[17:0];
    assign _751 = _745[18:18];
    assign _752 = ~ _751;
    assign _754 = { _752,
                    _753 };
    assign _763 = _754 < _762;
    assign _748 = _745[17:0];
    assign _743 = ~ _723;
    assign _742 = ~ _741;
    assign _744 = _742 & _743;
    assign _738 = { gnd,
                    g_ph_0 };
    assign _731 = g_ph_0 == _2517;
    assign _732 = { _731,
                    _731 };
    assign _733 = { _732,
                    _732 };
    assign _734 = { _733,
                    _733 };
    assign _735 = { _734,
                    _734 };
    assign _736 = { _735,
                    _731 };
    assign _729 = { gnd,
                    _728 };
    assign _737 = _729 | _736;
    assign _722 = ~ _721;
    assign _6493 = ~ g_hoff_0;
    assign _6490 = _680 & _669;
    assign _6491 = _6490 & _671;
    assign _6492 = _6491 ? _721 : g_hoff_0;
    assign _789 = _773 < g_ph_0;
    assign _790 = ~ _789;
    assign _728 = g_ph_0 - _6873;
    assign _6475 = g_ph_0 + _6873;
    assign _6476 = _793 ? _6475 : g_ph_0;
    assign _6477 = _787 ? _728 : _6476;
    assign _6479 = _683 ? _2517 : _6477;
    assign _6480 = _677 ? _773 : _6479;
    assign _6482 = _6480 + _6873;
    assign _6458 = _6454 == _2469;
    assign _6450 = { gnd,
                     _456 };
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _6453 <= _2469;
        else
            _6453 <= _6450;
    end
    assign _6444 = { gnd,
                     _456 };
    assign _6446 = _6444 - _6094;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _6449 <= _2469;
        else
            _6449 <= _6446;
    end
    assign _448 = host_lane0_div_frac;
    assign _6462 = { gnd,
                     _448 };
    assign _6464 = _6463[7:0];
    assign _6465 = _6460 ? _6464 : _6433;
    assign _6466 = _6430 ? _6465 : _6433;
    assign _6468 = _642 ? _615 : _6466;
    assign _449 = _6468;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _6433 <= _615;
        else
            _6433 <= _449;
    end
    assign _6461 = { gnd,
                     _6433 };
    assign _6463 = _6461 + _6462;
    assign _6469 = _6463[8:8];
    assign _6470 = _6460 ? _6469 : g_extra_0;
    assign _6471 = _6430 ? _6470 : g_extra_0;
    assign _6473 = _642 ? _588 : _6471;
    assign _450 = _6473;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_extra_0 <= _588;
        else
            g_extra_0 <= _450;
    end
    assign _6454 = g_extra_0 ? _6453 : _6449;
    assign _6440 = { gnd,
                     g_ph_0 };
    assign _6455 = _6440 == _6454;
    assign _792 = _767 & _791;
    assign _793 = _792 & g_hoff_0;
    assign _6438 = ~ _793;
    assign _786 = ~ g_hoff_0;
    assign _785 = _767 & _784;
    assign _787 = _785 & _786;
    assign _6437 = ~ _787;
    assign _6439 = _6437 & _6438;
    assign _6456 = _6439 & _6455;
    assign _681 = ~ _671;
    assign _682 = _680 | _681;
    assign _683 = _669 & _682;
    assign _6459 = _683 ? _6458 : _6456;
    assign _6435 = ~ _677;
    assign _6434 = ~ _650;
    assign _6436 = _6434 & _6435;
    assign _6460 = _6436 & _6459;
    assign _6484 = _6460 ? _2517 : _6482;
    assign _6429 = ~ _650;
    assign _6426 = _680 & _669;
    assign _6425 = _647 | _686;
    assign _6427 = _6425 | _6426;
    assign _6428 = _6427 | _1261;
    assign _6430 = _6428 & _6429;
    assign _6485 = _6430 ? _6484 : g_ph_0;
    assign _6487 = _642 ? _2517 : _6485;
    assign _451 = _6487;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_ph_0 <= _2517;
        else
            g_ph_0 <= _451;
    end
    assign _788 = g_ph_0 < _773;
    assign _716 = _708[7:7];
    assign _715 = _708[6:6];
    assign _714 = _708[5:5];
    assign _713 = _708[4:4];
    assign _712 = _708[3:3];
    assign _711 = _708[2:2];
    assign _710 = _708[1:1];
    assign _453 = pins_hn;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _708 <= _615;
        else
            _708 <= _453;
    end
    assign _709 = _708[0:0];
    always @* begin
        case (_473)
        0:
            _717 = _709;
        1:
            _717 = _710;
        2:
            _717 = _711;
        3:
            _717 = _712;
        4:
            _717 = _713;
        5:
            _717 = _714;
        6:
            _717 = _715;
        default:
            _717 = _716;
        endcase
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _720 <= _588;
        else
            _720 <= _717;
    end
    assign _721 = _720 == _662;
    assign _740 = ~ g_hoff_0;
    assign _741 = _740 & _721;
    assign _791 = _741 ? _790 : _788;
    assign _782 = _745[17:0];
    assign _780 = _745[18:18];
    assign _781 = ~ _780;
    assign _783 = { _781,
                    _782 };
    assign _778 = _775[17:0];
    assign _769 = _456[15:1];
    assign _770 = { _588,
                    _769 };
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _773 <= _2517;
        else
            _773 <= _770;
    end
    assign gnd = 1'b0;
    assign _775 = { gnd,
                    _773,
                    _2791 };
    assign _776 = _775[18:18];
    assign _777 = ~ _776;
    assign _779 = { _777,
                    _778 };
    assign _784 = _779 < _783;
    assign _6488 = _784 | _791;
    assign _6489 = _767 & _6488;
    assign _6494 = _6489 ? _6493 : _6492;
    assign _6495 = _677 ? _721 : _6494;
    assign _6497 = _642 ? _588 : _6495;
    assign _454 = _6497;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_hoff_0 <= _588;
        else
            g_hoff_0 <= _454;
    end
    assign _723 = g_hoff_0 & _722;
    assign _739 = _723 ? _738 : _737;
    assign _745 = { _739,
                    _744,
                    vdd };
    assign _746 = _745[18:18];
    assign _747 = ~ _746;
    assign _749 = { _747,
                    _748 };
    assign _701 = _698[17:0];
    assign _694 = { _869,
                    _456 };
    assign _456 = host_lane0_div_int;
    assign _690 = _456[15:1];
    assign _692 = { _2842,
                    _690,
                    _2842 };
    assign _695 = _692 - _694;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _698 <= _1033;
        else
            _698 <= _695;
    end
    assign _699 = _698[18:18];
    assign _700 = ~ _699;
    assign _702 = { _700,
                    _701 };
    assign _750 = _702 < _749;
    assign _764 = _750 & _763;
    assign _686 = g_mode_0 == _2763;
    assign _687 = _647 | _686;
    assign _684 = _669 & _671;
    assign _688 = _684 & _687;
    assign _765 = _688 & _764;
    assign _767 = _765 & _766;
    assign _6422 = _767 | _677;
    assign _6499 = _6422 ? _590 : _889;
    assign _6501 = _852 ? _588 : _6499;
    assign _6503 = _642 ? _588 : _6501;
    assign _457 = _6503;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _889 <= _588;
        else
            _889 <= _457;
    end
    assign _885 = ~ _650;
    assign _886 = _671 & _885;
    assign _890 = _886 & _889;
    assign _892 = _890 & _891;
    assign _896 = _892 ? _895 : _662;
    assign _884 = _471 == _2791;
    assign _900 = _884 ? _899 : _896;
    assign _6504 = _1211 ? _5094 : g_sr_0;
    assign _6505 = _909 ? g_sr_0 : _6504;
    assign _6506 = _852 ? _6505 : g_sr_0;
    assign _6508 = _642 ? _2517 : _6506;
    assign _458 = _6508;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_sr_0 <= _2517;
        else
            g_sr_0 <= _458;
    end
    assign _5093 = g_sr_0[14:0];
    assign _5094 = { _5093,
                     _900 };
    assign _5095 = _5094 ^ _444;
    assign _5096 = _5095 & _442;
    assign _5098 = _5096 == _2517;
    assign _460 = host_lane0_crc_resid;
    assign _5088 = ~ _460;
    assign _5089 = _5088 | g_hunt_0;
    assign _5099 = _5089 & _5098;
    assign _6510 = _5099 ? _588 : g_hunt_0;
    assign _6511 = _1211 ? _6510 : g_hunt_0;
    assign _6512 = _909 ? g_hunt_0 : _6511;
    assign _6513 = _852 ? _6512 : g_hunt_0;
    assign _6515 = _642 ? _6514 : _6513;
    assign _461 = _6515;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_hunt_0 <= _588;
        else
            g_hunt_0 <= _461;
    end
    assign _5113 = ~ g_hunt_0;
    assign _5112 = _852 & _1211;
    assign _5114 = _5112 & _5113;
    assign _5116 = _5114 & _5115;
    assign _5117 = _5116 & _1282;
    assign _6526 = _5117 ? _6525 : _6523;
    assign _1211 = ~ _882;
    assign _6527 = _1211 ? _6526 : _6523;
    assign _6528 = _909 ? _6523 : _6527;
    assign _6519 = g_left_0 - _5058;
    assign _6520 = g_data_left_0 ? g_left_0 : _6519;
    assign _6521 = _882 ? g_left_0 : _6520;
    assign _6522 = _1283 ? _6521 : g_left_0;
    assign _6523 = _1275 ? _6522 : g_left_0;
    assign _6529 = _852 ? _6528 : _6523;
    assign _6530 = _6517 ? _438 : _6529;
    assign _6532 = _642 ? _5283 : _6530;
    assign _462 = _6532;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_left_0 <= _5283;
        else
            g_left_0 <= _462;
    end
    assign _1281 = g_left_0 == _5283;
    assign _1282 = ~ _1281;
    assign _1276 = _882 | g_data_left_0;
    assign _1283 = _1276 | _1282;
    assign _6537 = _1283 ? _6536 : g_cnt_0;
    assign _6538 = _1275 ? _6537 : g_cnt_0;
    assign _6544 = _852 ? _6543 : _6538;
    assign _6546 = _642 ? _2517 : _6544;
    assign _463 = _6546;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_cnt_0 <= _2517;
        else
            g_cnt_0 <= _463;
    end
    assign g_data_left_0 = g_cnt_0 < _1229;
    assign _3032 = ~ _882;
    assign _3033 = _3032 & g_data_left_0;
    assign _3036 = _3033 & _3035;
    assign _3064 = _1275 & _3036;
    assign _3066 = _3064 & _3065;
    assign _6547 = ~ _482;
    assign _6548 = _484 & _6547;
    assign _6549 = _6548 & _3066;
    assign _6553 = _6549 ? _588 : _6551;
    assign _6555 = _5705 ? _588 : _6553;
    assign _6557 = _5703 ? _588 : _6555;
    assign _464 = _6557;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5493 <= _588;
        else
            _5493 <= _464;
    end
    assign _6559 = _5493 | _6558;
    assign _465 = _6559;
    assign _1258 = ~ _482;
    assign _1259 = _484 & _1258;
    assign _1260 = _680 & _1259;
    assign _1261 = _1260 & _465;
    assign _1262 = _647 | _1261;
    assign _1264 = _1262 & _1263;
    assign _1275 = _1264 & _1274;
    assign _6577 = _1275 ? _6576 : g_run_0;
    assign _6595 = _852 ? _6594 : _6577;
    assign _6597 = _642 ? _869 : _6595;
    assign _466 = _6597;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_run_0 <= _869;
        else
            g_run_0 <= _466;
    end
    assign _881 = g_run_0 == _253;
    assign _468 = host_lane0_stuff;
    assign _876 = _468 == _2842;
    assign _877 = ~ _876;
    assign _882 = _877 & _881;
    assign _909 = _882 & _908;
    assign _6610 = _909 ? _6599 : _6609;
    assign _6599 = _677 ? _588 : g_slip_0;
    assign _6611 = _852 ? _6610 : _6599;
    assign _6613 = _642 ? _588 : _6611;
    assign _469 = _6613;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_slip_0 <= _588;
        else
            g_slip_0 <= _469;
    end
    assign _471 = host_lane0_code;
    assign _671 = _471 == _3402;
    assign _668 = ~ _650;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _665 <= _588;
        else
            _665 <= _662;
    end
    assign _658 = _560[7:7];
    assign _657 = _560[6:6];
    assign _656 = _560[5:5];
    assign _655 = _560[4:4];
    assign _654 = _560[3:3];
    assign _653 = _560[2:2];
    assign _652 = _560[1:1];
    assign _651 = _560[0:0];
    assign _473 = host_lane0_data_pin;
    always @* begin
        case (_473)
        0:
            _659 = _651;
        1:
            _659 = _652;
        2:
            _659 = _653;
        3:
            _659 = _654;
        4:
            _659 = _655;
        5:
            _659 = _656;
        6:
            _659 = _657;
        default:
            _659 = _658;
        endcase
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _662 <= _588;
        else
            _662 <= _659;
    end
    assign _666 = _662 ^ _665;
    assign _667 = _482 & _666;
    assign _669 = _667 & _668;
    assign _672 = _669 & _671;
    assign _673 = _672 & _647;
    assign _677 = _673 & g_slip_0;
    assign _678 = ~ _677;
    assign _817 = _678 & _816;
    assign _475 = host_lane0_samp_lane;
    assign _649 = _482 & _475;
    assign _477 = host_lane0_clk_pin_en;
    assign _650 = _477 | _649;
    assign _851 = _650 ? _850 : _817;
    assign _647 = g_mode_0 == _3402;
    assign _648 = _647 & _482;
    assign _852 = _648 & _851;
    assign _6677 = _852 ? _6676 : _6623;
    assign _1254 = f_lane_cmd == _871;
    assign _6679 = _1254 ? _2842 : _6677;
    assign _6517 = f_lane_cmd == _3148;
    assign _6686 = _6517 ? _6685 : _6679;
    assign _642 = f_lane_cmd == _910;
    assign _6693 = _642 ? _6692 : _6686;
    assign _639 = f_lane_cmd == _872;
    assign _640 = _639 | _511;
    assign _6695 = _640 ? _2842 : _6693;
    assign _478 = _6695;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            g_mode_0 <= _2842;
        else
            g_mode_0 <= _478;
    end
    assign _680 = g_mode_0 == _2791;
    assign _3091 = _680 | _647;
    assign _5705 = f_lane_cmd == _910;
    assign _6701 = _5705 ? _590 : _5488;
    assign _5701 = f_lane_cmd == _872;
    assign _4263 = _2044[90:88];
    assign _4262 = _2038[90:88];
    assign _4261 = _2032[90:88];
    assign _4260 = _1492[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4260;
        1:
            f_w_tx_pin = _4261;
        2:
            f_w_tx_pin = _4262;
        default:
            f_w_tx_pin = _4263;
        endcase
    end
    assign _4256 = _2044[87:87];
    assign _4255 = _2038[87:87];
    assign _4254 = _2032[87:87];
    assign _4253 = _1492[87:87];
    always @* begin
        case (f_winner)
        0:
            _4257 = _4253;
        1:
            _4257 = _4254;
        2:
            _4257 = _4255;
        default:
            _4257 = _4256;
        endcase
    end
    assign _6696 = ~ _4257;
    assign _6697 = _2534 & _6696;
    assign _6699 = _6697 ? f_w_tx_pin : _869;
    assign f_lane_cmd = _6699;
    assign _5699 = f_lane_cmd == _871;
    assign _5702 = _5699 | _5701;
    assign _5703 = _5702 | _511;
    assign _6703 = _5703 ? _588 : _6701;
    assign _480 = _6703;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _5488 <= _588;
        else
            _5488 <= _480;
    end
    assign _482 = host_lane0_dir;
    assign _5484 = ~ _482;
    assign _484 = host_pkt0_en;
    assign _5485 = _484 & _5484;
    assign _5489 = _5485 & _5488;
    assign _5490 = _5489 & _3091;
    assign _5495 = _5490 & _5494;
    assign _5500 = _5495 & _5499;
    assign f_pkt_tx_req0 = _5500 & _3249;
    assign _5706 = f_pkt_tx_req0 | _5503;
    assign _5482 = ~ _3197;
    assign _3201 = f_fetch_rd | f_sweeping;
    assign _3205 = _3201 | f_store_we;
    assign _5481 = ~ _3205;
    assign _5483 = _5481 & _5482;
    assign f_pkt_g0 = _5483 & _5706;
    assign _6704 = f_pkt_g0 & _5503;
    assign _6706 = _6704 | _6705;
    assign _6708 = _6706 | _6707;
    assign _486 = host_spec_locs_we;
    assign f_spec_we = _486 & _550;
    assign _6710 = f_spec_we ? _588 : _6708;
    assign _487 = _6710;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _3197 <= _588;
        else
            _3197 <= _487;
    end
    assign f_rmw_go = _3197 & _3206;
    assign _5741 = f_rmw_go ? _5740 : _5739;
    assign _6711 = _5741[11:4];
    assign _3203 = ~ f_sweeping;
    assign _489 = host_rec_we;
    assign _3202 = _489 & _550;
    assign f_store_we = _3202 & _3203;
    assign _6712 = f_store_we ? _238 : _6711;
    assign _6714 = f_sweeping ? _6713 : _6712;
    assign _3199 = f_beat < _872;
    assign f_fetch_rd = f_in_fetch & _3199;
    assign _6717 = f_fetch_rd ? _6716 : _6714;
    assign _6803 = _6802[_6717];
    always @(posedge _504) begin
        if (_6809)
            _6810 <= _6803;
    end
    assign _490 = _6810;
    assign _6813 = f_beat == _910;
    assign _6814 = _6813 ? _490 : _1490;
    assign _6811 = _548 == _2791;
    assign _6815 = _6811 ? _6814 : _1490;
    assign _491 = _6815;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1490 <= _1480;
        else
            _1490 <= _491;
    end
    assign _1544 = _1490[87:80];
    assign _1542 = f_beat == _910;
    assign _1543 = f_in_fetch & _1542;
    assign _1546 = _1543 ? _1545 : _1544;
    assign _1547 = _1546[7:7];
    assign _1601 = _1547 ? _1600 : _869;
    assign _1635 = _1601 < _1634;
    assign _1636 = _1635 ? _1634 : _1601;
    assign _1705 = _1636 < _1704;
    assign _1706 = _1705 ? _1704 : _1636;
    assign _1845 = _1706 < _1844;
    assign _1846 = _1845 ? _1844 : _1706;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_adjage0 <= _869;
        else
            f_adjage0 <= _1846;
    end
    always @* begin
        case (f_winner)
        0:
            _5359 = f_adjage0;
        1:
            _5359 = f_adjage1;
        2:
            _5359 = f_adjage2;
        default:
            _5359 = f_adjage3;
        endcase
    end
    assign _5361 = f_entry_now ? _869 : _5359;
    assign _6841 = { _3346,
                     _5361 };
    assign _6837 = f_pre_fix & f_tick;
    assign _6838 = { _6876,
                     _6837 };
    assign _6834 = _1525 + _6873;
    assign _6830 = _1525 == _3328;
    assign _6831 = ~ _6830;
    assign _1587 = 9'b111111111;
    assign _1588 = _1580 == _1587;
    assign _1585 = 6'b111111;
    assign _1584 = _1580[5:0];
    assign _1586 = _1584 == _1585;
    assign _6816 = 9'b000000001;
    assign _6817 = _1580 + _6816;
    assign _6819 = _542 ? _4784 : _6817;
    assign _492 = _6819;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1580 <= _4784;
        else
            _1580 <= _492;
    end
    assign _1581 = _1580[2:0];
    assign _1583 = _1581 == _3142;
    always @* begin
        case (_1557)
        0:
            f_tick = vdd;
        1:
            f_tick = _1583;
        2:
            f_tick = _1586;
        default:
            f_tick = _1588;
        endcase
    end
    assign _6832 = f_tick & _6831;
    assign _6835 = _6832 ? _6834 : _1525;
    assign _6821 = _2534 ? _5337 : _869;
    assign _6822 = f_in_eval ? _6821 : f_ent_rst;
    assign _6824 = _542 ? _3142 : _6822;
    assign _493 = _6824;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_ent_rst <= _869;
        else
            f_ent_rst <= _493;
    end
    assign _6827 = f_ent_rst[1:1];
    assign _1557 = _1556[63:62];
    assign _1559 = _1557 == _2842;
    assign _1560 = ~ _1559;
    assign _1554 = f_beat == _871;
    assign _495 = host_pre_entry;
    assign _1552 = _495 & f_in_fetch;
    assign _1555 = _1552 & _1554;
    assign f_pre_fix = _1555 & _1560;
    assign _6828 = f_pre_fix & _6827;
    assign _6839 = _6828 ? _6838 : _6835;
    assign _6825 = f_a_rst[1:1];
    assign _6826 = f_act_en & _6825;
    assign _6842 = _6826 ? _6841 : _6839;
    assign _6844 = _542 ? _2517 : _6842;
    assign _496 = _6844;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1525 <= _2517;
        else
            _1525 <= _496;
    end
    assign _2076 = _2032[25:24];
    always @* begin
        case (_2076)
        0:
            _2077 = f_clk0;
        1:
            _2077 = _1525;
        2:
            _2077 = _1528;
        default:
            _2077 = _1528;
        endcase
    end
    assign _2079 = _2077 == _3328;
    assign _2161 = _2079 ? _2160 : _2157;
    assign _1508 = { f_in_eval,
                     f_in_eval };
    assign _1509 = { _1508,
                     _1508 };
    assign _1510 = { _1509,
                     _1509 };
    assign _2044 = f_rec[511:400];
    assign f_chgmask3 = _2044[23:16];
    assign _2038 = f_rec[399:288];
    assign f_chgmask2 = _2038[23:16];
    assign f_chgmask0 = _1492[23:16];
    always @* begin
        case (f_winner)
        0:
            _6850 = f_chgmask0;
        1:
            _6850 = f_chgmask1;
        2:
            _6850 = f_chgmask2;
        default:
            _6850 = f_chgmask3;
        endcase
    end
    assign _6851 = _2534 ? _6850 : _615;
    assign _6852 = ~ _6851;
    assign f_watch = _1556[57:50];
    assign _6847 = ~ f_watch;
    assign _6848 = f_changed_all & _6847;
    assign _6853 = _6848 & _6852;
    assign _498 = host_keep_chg;
    assign _6845 = f_in_eval & _498;
    assign _6854 = _6845 ? _6853 : _615;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _6857 <= _615;
        else
            _6857 <= _6854;
    end
    assign f_kept = _6857;
    assign _1511 = f_kept & _1510;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _566 <= _615;
        else
            _566 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _566;
    assign _6859 = _548 == _3402;
    assign _6861 = _6859 ? _615 : f_changed;
    assign _6858 = _548 == _2791;
    assign _6862 = _6858 ? f_changed_all : _6861;
    assign _6864 = _542 ? _615 : _6862;
    assign _500 = _6864;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_changed <= _615;
        else
            f_changed <= _500;
    end
    assign _1507 = f_changed | f_chg_now;
    assign f_changed_all = _1507 | _1511;
    assign _2070 = f_changed_all & f_chgmask1;
    assign _2072 = _2070 == _615;
    assign _2073 = ~ _2072;
    assign f_chgmask1 = _2032[23:16];
    assign _2069 = f_chgmask1 == _615;
    assign _2074 = _2069 | _2073;
    assign _2063 = _2032[7:0];
    assign _2061 = _2032[15:8];
    assign vdd = 1'b1;
    assign _502 = clear;
    assign _504 = clock;
    assign _506 = pins_in;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _560 <= _615;
        else
            _560 <= _506;
    end
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_pins_s <= _615;
        else
            f_pins_s <= _560;
    end
    assign _2062 = f_pins_s ^ _2061;
    assign _2064 = _2062 & _2063;
    assign _2066 = _2064 == _615;
    assign _2032 = f_rec[287:176];
    assign f_valid1 = _2032[111:111];
    assign _2067 = f_valid1 & _2066;
    assign _2075 = _2067 & _2074;
    assign _2162 = _2075 & _2161;
    assign _2172 = _2162 & _2171;
    assign _2211 = _2172 & _2210;
    assign _2212 = f_in_eval & _2211;
    assign _2216 = _2212 & _2215;
    assign f_fire1 = _2216 & _2059;
    assign _2540 = f_fire1 ? _2791 : _2538;
    assign f_winner = f_fire0 ? _2842 : _2540;
    always @* begin
        case (f_winner)
        0:
            _5337 = _5333;
        1:
            _5337 = _5334;
        2:
            _5337 = _5335;
        default:
            _5337 = _5336;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5338 : _5337;
    assign _6865 = f_a_rst[0:0];
    assign _1475 = f_beat == _872;
    assign f_in_fetch = _548 == _2791;
    assign f_entry_now = f_in_fetch & _1475;
    assign f_act_en = f_entry_now | _2534;
    assign _6866 = f_act_en & _6865;
    assign _6882 = _6866 ? _6881 : _6879;
    assign _6884 = _542 ? _2517 : _6882;
    assign _507 = _6884;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_clk0 <= _2517;
        else
            f_clk0 <= _507;
    end
    assign _2813 = _1556[33:32];
    always @* begin
        case (_2813)
        0:
            _2814 = f_clk0;
        1:
            _2814 = _1525;
        2:
            _2814 = _1528;
        default:
            _2814 = _1528;
        endcase
    end
    assign _2812 = _1556[49:34];
    assign _2815 = _2812 < _2814;
    assign _1556 = f_rec[63:0];
    assign _2810 = _1556[31:31];
    assign _2808 = ~ _2534;
    assign _2809 = f_in_eval & _2808;
    assign _2811 = _2809 & _2810;
    assign _2816 = _2811 & _2815;
    assign _2821 = _2816 & _2820;
    assign _2829 = _2821 | f_unexp_now;
    assign f_viol_now = _2829 | f_amb_now;
    assign _6890 = f_viol_now ? _6889 : f_beat;
    assign _6893 = _2534 ? _6892 : _6890;
    assign _6886 = _548 == _3402;
    assign _6894 = _6886 ? _6893 : f_beat;
    assign _6885 = _548 == _2791;
    assign _6897 = _6885 ? _6896 : _6894;
    assign _6899 = _542 ? _869 : _6897;
    assign _508 = _6899;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_beat <= _869;
        else
            f_beat <= _508;
    end
    assign _6902 = f_beat == _872;
    assign _6903 = _6902 ? _490 : _1481;
    assign _6900 = _548 == _2791;
    assign _6904 = _6900 ? _6903 : _1481;
    assign _509 = _6904;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _1481 <= _1480;
        else
            _1481 <= _509;
    end
    assign f_rec = { _1481,
                     _1484,
                     _1487,
                     _1490 };
    assign _1492 = f_rec[175:64];
    assign f_valid0 = _1492[111:111];
    assign _1500 = f_valid0 & _1499;
    assign _1518 = _1500 & _1517;
    assign _1876 = _1518 & _1875;
    assign _1970 = _1876 & _1969;
    assign _2017 = _1970 & _2016;
    assign f_in_eval = _548 == _3402;
    assign _2018 = f_in_eval & _2017;
    assign _2027 = _2018 & _2026;
    assign f_fire0 = _2027 & _2059;
    assign _2218 = f_fire0 | f_fire1;
    assign _2376 = _2218 | f_fire2;
    assign _2534 = _2376 | f_fire3;
    assign _6923 = _2534 ? _6922 : _6920;
    assign _6908 = _548 == _2763;
    assign _6910 = _6908 ? _2842 : _548;
    assign _6906 = _548 == _3402;
    assign _6924 = _6906 ? _6923 : _6910;
    assign _6905 = _548 == _2791;
    assign _6927 = _6905 ? _6926 : _6924;
    assign _511 = host_stop;
    assign _6929 = _511 ? _2842 : _6927;
    assign _6931 = _542 ? _2791 : _6929;
    assign _512 = _6931;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            _548 <= _2842;
        else
            _548 <= _512;
    end
    assign _550 = _548 == _2842;
    assign _514 = host_verify;
    assign _4344 = _514 & _550;
    assign _4346 = _4344 & _4345;
    assign _6933 = _4346 ? _590 : f_sweeping;
    assign _6943 = f_sweeping ? _6942 : _6933;
    assign _515 = _6943;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_sweeping <= _588;
        else
            f_sweeping <= _515;
    end
    assign _6956 = f_sweeping ? _6955 : _6949;
    assign _516 = _6956;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_image_valid <= _588;
        else
            f_image_valid <= _516;
    end
    assign _518 = host_start;
    assign _529 = _518 & f_image_valid;
    assign _539 = _529 & _538;
    assign _542 = _539 & _541;
    assign _6989 = _542 ? _615 : _6987;
    assign _519 = _6989;
    always @(posedge _504 or posedge _502) begin
        if (_502)
            f_pout <= _615;
        else
            f_pout <= _519;
    end
    assign _2650 = f_pout[7:7];
    assign _521 = host_pin_src;
    assign _2646 = _521[23:21];
    always @* begin
        case (_2646)
        0:
            _2657 = _2650;
        1:
            _2657 = f_lane0_out;
        2:
            _2657 = _2651;
        3:
            _2657 = _2652;
        4:
            _2657 = _2654;
        5:
            _2657 = f_lane1_out;
        6:
            _2657 = _2655;
        default:
            _2657 = _2656;
        endcase
    end
    assign _523 = host_pin_src_hi;
    assign _2645 = _523[7:7];
    assign _2667 = _2645 ? _2666 : _2657;
    assign _2752 = { _2667,
                     _2679,
                     _2691,
                     _2703,
                     _2715,
                     _2727,
                     _2739,
                     _2751 };
    assign _6991 = _2752 & _6990;
    assign tr_gap = f_tr_gap;
    assign pins_out = _6991;
    assign pins_oe = _4299;
    assign st_running = _4229;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2620;
    assign st_accepting = _4228;
    assign st_taken = _2807;
    assign st_taken_edge = _2846;
    assign st_viol = _2833;
    assign st_viol_kind = _2843;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1308;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4224;
    assign st_rx_empty = _4010;
    assign st_vlog_data = _4008;
    assign st_vlog_empty = _3309;
    assign st_cov_rdata = _3460;
    assign st_irq = _3313;
    assign st_halted_viol = _3269;
    assign st_rx_overflow = _3262;
    assign st_vlog_overflow = _3184;
    assign st_cov_overrun = _3177;
    assign st_host_err = _3161;
    assign st_host_err_cause = _3166;
    assign st_lane_active = _3092;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3082;
    assign st_tx_underrun = _3058;
    assign st_digest = _2837;
    assign st_trip = trip_r;
    assign st_drops = _2644;
    assign st_lane_status = _1210;
    assign st_pkt_busy = _248;
    assign st_pkt_rdata = _616;
    assign st_pkt_cnt = _610;
    assign st_cnt = _603;
    assign st_crc = _600;
    assign st_spec_locs = _534;
    assign st_trace_ptr = _597;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _589;

endmodule
