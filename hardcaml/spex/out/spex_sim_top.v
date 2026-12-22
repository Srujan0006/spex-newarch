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
    host_start_loc,
    host_role,
    host_pre_entry,
    host_lane0_div_frac,
    host_lane1_ck_en,
    host_lane0_stuff_len,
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
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_par_run,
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
    host_rx_inv,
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
    host_lane1_samp_dly,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_pkt1_en,
    host_lane1_div_int,
    host_lane1_data_pin,
    host_lane1_code,
    host_lane1_clk_pin_en,
    host_lane1_readback,
    host_rx_to_tx,
    host_lane0_lsb_first,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_len_en,
    host_lane0_stuff,
    host_lane0_readback,
    host_lane0_ck_en,
    host_lane1_samp_lane,
    host_lane1_dir,
    host_lane0_samp_dly,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    pins_hn,
    host_lane0_div_int,
    host_lane0_code,
    host_lane0_data_pin,
    host_lane0_samp_lane,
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
    input [5:0] host_start_loc;
    input [1:0] host_role;
    input host_pre_entry;
    input [7:0] host_lane0_div_frac;
    input host_lane1_ck_en;
    input [2:0] host_lane0_stuff_len;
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
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [6:0] host_match_addr;
    input host_par_run;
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
    input host_rx_inv;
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
    input [2:0] host_lane1_samp_dly;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input host_pkt1_en;
    input [15:0] host_lane1_div_int;
    input [2:0] host_lane1_data_pin;
    input [1:0] host_lane1_code;
    input host_lane1_clk_pin_en;
    input host_lane1_readback;
    input host_rx_to_tx;
    input host_lane0_lsb_first;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input host_lane0_len_en;
    input [1:0] host_lane0_stuff;
    input host_lane0_readback;
    input host_lane0_ck_en;
    input host_lane1_samp_lane;
    input host_lane1_dir;
    input [2:0] host_lane0_samp_dly;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input [1:0] host_lane0_code;
    input [2:0] host_lane0_data_pin;
    input host_lane0_samp_lane;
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

    wire _585;
    wire _587;
    wire _588;
    wire _589;
    wire _591;
    wire _1;
    reg _586;
    wire [23:0] _607;
    wire [7:0] _612;
    wire [7:0] _634;
    wire [7:0] _9;
    reg [7:0] _613;
    wire [2:0] _856;
    wire [2:0] _897;
    wire [2:0] _898;
    wire [2:0] _859;
    wire [2:0] _858;
    wire [2:0] _860;
    wire [2:0] _861;
    wire [2:0] _899;
    wire [2:0] _901;
    wire [2:0] _903;
    wire [2:0] _12;
    reg [2:0] _857;
    wire [7:0] _1186;
    wire [2:0] _1161;
    wire [2:0] _1123;
    wire [2:0] _1124;
    wire [2:0] _1162;
    wire [2:0] _1164;
    wire [2:0] _1166;
    wire [2:0] _13;
    reg [2:0] _1120;
    wire [7:0] _1176;
    wire [15:0] _1187;
    wire [7:0] _1296;
    wire [7:0] _1297;
    wire [7:0] _1292;
    wire _1293;
    wire _1294;
    wire _1285;
    wire _1282;
    wire _1283;
    wire _1279;
    wire _1276;
    wire _1277;
    wire _1278;
    wire _1280;
    wire _1284;
    wire _1286;
    wire _1275;
    wire _1287;
    wire _1288;
    wire _1295;
    wire [7:0] _1298;
    wire [7:0] _1300;
    wire [7:0] _15;
    reg [7:0] _1291;
    wire [7:0] _1415;
    wire _1411;
    wire _1412;
    wire _1403;
    wire _1400;
    wire _1401;
    wire _1397;
    wire _1394;
    wire _1395;
    wire _1396;
    wire _1398;
    wire _1402;
    wire _1404;
    wire _1274;
    wire _1392;
    wire _1393;
    wire _1405;
    wire _1406;
    wire _1413;
    wire [7:0] _1416;
    wire [7:0] _1418;
    wire [7:0] _16;
    reg [7:0] _1409;
    wire [7:0] _2613;
    wire _2609;
    wire _2610;
    wire _2603;
    wire _2604;
    wire _2611;
    wire [7:0] _2614;
    wire [7:0] _2616;
    wire [7:0] _17;
    reg [7:0] _2607;
    wire [7:0] _2628;
    wire _2624;
    wire _2625;
    wire _2626;
    wire [7:0] _2629;
    wire [7:0] _2631;
    wire [7:0] _18;
    reg [7:0] _2622;
    wire [7:0] _2658;
    wire _2654;
    wire _2655;
    wire _2649;
    wire _2656;
    wire [7:0] _2659;
    wire _20;
    wire [7:0] _2661;
    wire [7:0] _21;
    reg [7:0] _2652;
    wire [39:0] _2662;
    wire [3:0] _2772;
    wire _2812;
    wire _2813;
    wire [1:0] _2809;
    wire _2810;
    wire _2814;
    reg [7:0] _2804;
    wire [7:0] _2795;
    wire [7:0] _2796;
    wire [7:0] _2797;
    reg [7:0] _2800;
    wire [7:0] _2787;
    wire [7:0] _23;
    wire [7:0] _2788;
    reg [7:0] _2791;
    wire [7:0] _2801;
    wire [7:0] _2805;
    wire _2807;
    wire _2808;
    wire _2784;
    wire _2785;
    wire [1:0] _2781;
    wire _2782;
    wire _2786;
    wire _2778;
    wire [5:0] _2776;
    wire _2777;
    wire _2779;
    wire _2775;
    wire _2780;
    wire [3:0] f_trip_now;
    wire [3:0] _2816;
    wire [3:0] _2818;
    wire [3:0] _24;
    reg [3:0] _2773;
    wire [31:0] _2854;
    wire [31:0] _3030;
    wire _3028;
    wire [31:0] _3031;
    wire _3020;
    wire [31:0] _3023;
    wire _3012;
    wire [31:0] _3015;
    wire _3004;
    wire [31:0] _3007;
    wire _2996;
    wire [31:0] _2999;
    wire _2988;
    wire [31:0] _2991;
    wire _2980;
    wire [31:0] _2983;
    wire _2972;
    wire [31:0] _2975;
    wire _2964;
    wire [31:0] _2967;
    wire _2956;
    wire [31:0] _2959;
    wire _2948;
    wire [31:0] _2951;
    wire _2940;
    wire [31:0] _2943;
    wire _2932;
    wire [31:0] _2935;
    wire _2924;
    wire [31:0] _2927;
    wire _2916;
    wire [31:0] _2919;
    wire _2908;
    wire [31:0] _2911;
    wire _2900;
    wire [31:0] _2903;
    wire _2892;
    wire [31:0] _2895;
    wire _2884;
    wire [31:0] _2887;
    wire _2876;
    wire [31:0] _2879;
    wire [11:0] _2870;
    wire [7:0] _2868;
    wire [5:0] _2867;
    wire [1:0] _2865;
    wire [1:0] _2866;
    wire [19:0] _2869;
    wire [31:0] _2871;
    wire [31:0] _2872;
    wire [30:0] _2873;
    wire [31:0] _2875;
    wire [31:0] _2880;
    wire [30:0] _2881;
    wire [31:0] _2883;
    wire [31:0] _2888;
    wire [30:0] _2889;
    wire [31:0] _2891;
    wire [31:0] _2896;
    wire [30:0] _2897;
    wire [31:0] _2899;
    wire [31:0] _2904;
    wire [30:0] _2905;
    wire [31:0] _2907;
    wire [31:0] _2912;
    wire [30:0] _2913;
    wire [31:0] _2915;
    wire [31:0] _2920;
    wire [30:0] _2921;
    wire [31:0] _2923;
    wire [31:0] _2928;
    wire [30:0] _2929;
    wire [31:0] _2931;
    wire [31:0] _2936;
    wire [30:0] _2937;
    wire [31:0] _2939;
    wire [31:0] _2944;
    wire [30:0] _2945;
    wire [31:0] _2947;
    wire [31:0] _2952;
    wire [30:0] _2953;
    wire [31:0] _2955;
    wire [31:0] _2960;
    wire [30:0] _2961;
    wire [31:0] _2963;
    wire [31:0] _2968;
    wire [30:0] _2969;
    wire [31:0] _2971;
    wire [31:0] _2976;
    wire [30:0] _2977;
    wire [31:0] _2979;
    wire [31:0] _2984;
    wire [30:0] _2985;
    wire [31:0] _2987;
    wire [31:0] _2992;
    wire [30:0] _2993;
    wire [31:0] _2995;
    wire [31:0] _3000;
    wire [30:0] _3001;
    wire [31:0] _3003;
    wire [31:0] _3008;
    wire [30:0] _3009;
    wire [31:0] _3011;
    wire [31:0] _3016;
    wire [30:0] _3017;
    wire [31:0] _3019;
    wire [31:0] _3024;
    wire [30:0] _3025;
    wire [31:0] _3027;
    wire [31:0] _3032;
    wire _2852;
    wire [31:0] _3033;
    reg _2821;
    wire _2822;
    wire [31:0] _3035;
    wire [31:0] _26;
    reg [31:0] _2855;
    wire _3068;
    wire _3073;
    wire _3057;
    wire _3062;
    wire _3074;
    wire _3050;
    wire _3051;
    wire _3075;
    wire _3080;
    wire _3082;
    wire _28;
    reg _3078;
    wire _3083;
    wire _3099;
    wire _3104;
    wire _3106;
    wire _30;
    reg _3102;
    wire [1:0] _3112;
    wire [2:0] _3187;
    wire [2:0] _3189;
    wire [2:0] _35;
    reg [2:0] _3186;
    wire _3182;
    wire [2:0] _3172;
    wire [2:0] _3168;
    wire [2:0] _3169;
    wire [2:0] _3173;
    wire [2:0] _3164;
    wire [2:0] _3163;
    wire [2:0] _3165;
    wire [2:0] _3162;
    wire [2:0] _3166;
    wire [2:0] _3174;
    wire _3150;
    wire _3146;
    wire _3147;
    wire _3148;
    wire _3149;
    wire _3151;
    wire _3159;
    wire _3139;
    wire _3140;
    wire _3138;
    wire _3141;
    wire _3142;
    wire _3143;
    wire _3135;
    wire _3136;
    wire [1:0] _38;
    wire _3133;
    wire _3134;
    wire _3137;
    wire _3144;
    wire _3126;
    wire _3130;
    wire _3123;
    wire _3119;
    wire _3124;
    wire _3117;
    wire _40;
    wire _3116;
    wire _3118;
    wire _3125;
    wire _3131;
    wire _3114;
    wire _3113;
    wire _3115;
    wire _3132;
    wire _3145;
    wire _3160;
    wire [2:0] _3175;
    wire _3177;
    wire _3178;
    wire _3183;
    wire _3191;
    wire _42;
    wire _3193;
    wire _43;
    reg _3181;
    wire _2647;
    wire _2646;
    wire _2648;
    wire _2643;
    wire _2644;
    wire _2638;
    wire _2645;
    wire _3194;
    wire _3199;
    wire _3201;
    wire _45;
    reg _3197;
    wire _2619;
    wire _3206;
    wire _3208;
    wire _47;
    reg _3204;
    wire _3253;
    wire f_pkt_drop1;
    wire _49;
    wire _3277;
    wire f_pkt_drop0;
    wire _50;
    wire _3284;
    wire _3282;
    wire _2601;
    wire _2594;
    wire _2602;
    wire _1390;
    wire _1386;
    wire _1391;
    wire _3279;
    wire _51;
    wire _3280;
    wire _3281;
    wire _3283;
    wire _3285;
    wire _3290;
    wire _3292;
    wire _52;
    reg _3288;
    wire _3297;
    wire _3296;
    wire _3298;
    wire _3299;
    wire _3304;
    wire _56;
    wire _3306;
    wire _3308;
    wire _57;
    reg _3302;
    wire _3314;
    wire _3316;
    wire _3312;
    wire _3318;
    wire _3319;
    wire _3320;
    wire _3310;
    wire _3321;
    wire _3323;
    wire _58;
    reg _3295;
    wire _3338;
    wire [4:0] _60;
    wire [5:0] _3331;
    wire _3332;
    wire _3333;
    wire _62;
    wire _3334;
    wire [4:0] _3326;
    wire [4:0] _3324;
    wire [4:0] _64;
    wire _3325;
    wire [4:0] _3327;
    wire [5:0] _3328;
    wire _3329;
    wire _3330;
    wire _3335;
    wire _3339;
    wire _3340;
    wire _3341;
    wire _3482;
    wire _3480;
    wire _3479;
    wire _3481;
    wire _3483;
    wire _3471;
    wire _3469;
    wire _3467;
    wire _3465;
    wire _67;
    wire _3464;
    wire _3466;
    wire _3468;
    wire _3470;
    wire f_host_cov_we;
    wire _3473;
    wire _3474;
    wire [23:0] _3343;
    wire [23:0] _3346;
    wire [23:0] _3347;
    wire [23:0] _68;
    reg [23:0] _3344;
    wire [31:0] _3462;
    wire [11:0] _3456;
    wire _3453;
    wire _3454;
    wire [11:0] _3455;
    wire _3457;
    wire [11:0] _3458;
    wire [11:0] _3459;
    wire [11:0] _3380;
    wire [11:0] _3377;
    wire [12:0] _3374;
    wire [9:0] _3371;
    wire [12:0] _3372;
    wire [12:0] _3373;
    reg [2:0] _3348;
    wire [2:0] _69;
    reg [2:0] _3368;
    wire [12:0] _3369;
    wire [12:0] _3354;
    wire [12:0] _3353;
    wire [15:0] _3349;
    wire _3352;
    wire [12:0] _3355;
    wire [12:0] _70;
    reg [12:0] _3364;
    wire _3370;
    wire [12:0] _3375;
    wire [12:0] _3361;
    wire _3376;
    wire [11:0] _3379;
    wire [15:0] _3356;
    wire _3357;
    wire _71;
    reg _3360;
    wire [11:0] _3381;
    wire [11:0] _72;
    reg [11:0] _3446;
    wire [11:0] _3384;
    reg [1:0] _3350;
    reg [15:0] _3351;
    wire [15:0] _3382;
    wire _3383;
    wire [11:0] _3386;
    wire [11:0] _73;
    reg [11:0] _3443;
    wire _3447;
    wire _3448;
    wire [11:0] _3449;
    wire [11:0] _3440;
    wire _3450;
    wire [11:0] _3451;
    wire _3439;
    wire [11:0] _3452;
    wire [7:0] _3435;
    wire [1:0] _3430;
    wire _3388;
    wire _3387;
    wire _3389;
    wire _74;
    reg _3428;
    wire [1:0] _3431;
    wire [6:0] _3425;
    wire [8:0] _3432;
    wire [7:0] _3423;
    wire [8:0] _3424;
    wire [8:0] _3433;
    wire _3434;
    wire [7:0] _3437;
    wire [31:0] _3460;
    wire [31:0] _76;
    wire [31:0] _3461;
    wire [31:0] _3463;
    reg [31:0] _3475[0:255];
    wire [7:0] _77;
    reg [7:0] _3421;
    wire [7:0] _78;
    reg [7:0] _3417;
    wire [7:0] _2639;
    wire [7:0] _79;
    reg [7:0] _2642;
    wire [7:0] _81;
    wire [7:0] _3414;
    wire _3390;
    wire _2633;
    wire _2632;
    wire _2634;
    wire _3391;
    wire _82;
    reg _2637;
    wire _83;
    reg _3122;
    wire [7:0] _3418;
    wire _85;
    wire [7:0] _3393;
    wire [7:0] _3394;
    wire [7:0] _3396;
    wire [7:0] _86;
    reg [7:0] _594;
    wire _3398;
    wire _3400;
    wire _3401;
    wire _3403;
    wire _87;
    reg _580;
    wire _581;
    wire _582;
    wire [23:0] _574;
    wire [23:0] _3406;
    wire [23:0] _3405;
    wire [23:0] _3407;
    wire [23:0] _3408;
    wire [23:0] _88;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _575;
    wire [7:0] _90;
    wire [7:0] _565;
    wire _567;
    wire _568;
    wire _553;
    wire _554;
    wire _569;
    wire _3410;
    wire _3412;
    wire _91;
    reg f_tr_first;
    wire _570;
    wire _576;
    wire _548;
    wire _3413;
    wire _92;
    reg f_tr_on;
    wire _549;
    wire _577;
    wire _583;
    wire _93;
    reg f_tw_v;
    wire [7:0] _3422;
    wire [31:0] _3476;
    reg [31:0] _3484;
    wire [31:0] _94;
    wire _3485;
    wire _3486;
    wire [31:0] _3488;
    wire _4033;
    wire _4034;
    wire [47:0] _4031;
    reg [47:0] _4035;
    wire _4027;
    wire _4028;
    reg [47:0] _4029;
    wire _4021;
    wire _4022;
    reg [47:0] _4023;
    wire _4015;
    wire _4016;
    reg [47:0] _4017;
    wire _4009;
    wire _4010;
    reg [47:0] _4011;
    wire _4003;
    wire _4004;
    reg [47:0] _4005;
    wire _3997;
    wire _3998;
    reg [47:0] _3999;
    wire [2:0] _3495;
    wire [2:0] _3496;
    wire [2:0] _97;
    reg [2:0] _3493;
    wire _3991;
    wire _3992;
    wire [2:0] _3964;
    wire [28:0] _3504;
    wire [28:0] _3506;
    wire [28:0] _3507;
    wire [2:0] _3500;
    wire _3502;
    wire [28:0] _3508;
    wire [28:0] _98;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3961;
    wire [2:0] _3526;
    wire _3522;
    wire _3523;
    wire _3520;
    wire _3524;
    wire [2:0] _3527;
    wire _3517;
    wire _3518;
    wire _3515;
    wire _3514;
    wire _3516;
    wire _3519;
    wire [2:0] _3529;
    wire _3510;
    wire [2:0] _3530;
    wire [2:0] _99;
    reg [2:0] _3513;
    wire _3952;
    wire [2:0] _3954;
    wire [2:0] _3547;
    wire _3543;
    wire _3544;
    wire _3541;
    wire _3545;
    wire [2:0] _3548;
    wire _3538;
    wire _3539;
    wire _3536;
    wire _3535;
    wire _3537;
    wire _3540;
    wire [2:0] _3550;
    wire _3531;
    wire [2:0] _3551;
    wire [2:0] _100;
    reg [2:0] _3534;
    wire _3949;
    wire [2:0] _3951;
    wire [2:0] _3955;
    wire [2:0] _3568;
    wire _3564;
    wire _3565;
    wire _3562;
    wire _3566;
    wire [2:0] _3569;
    wire _3559;
    wire _3560;
    wire _3557;
    wire _3556;
    wire _3558;
    wire _3561;
    wire [2:0] _3571;
    wire _3552;
    wire [2:0] _3572;
    wire [2:0] _101;
    reg [2:0] _3555;
    wire _3945;
    wire [2:0] _3947;
    wire [2:0] _3589;
    wire _3585;
    wire _3586;
    wire _3583;
    wire _3587;
    wire [2:0] _3590;
    wire _3580;
    wire _3581;
    wire _3578;
    wire _3577;
    wire _3579;
    wire _3582;
    wire [2:0] _3592;
    wire _3573;
    wire [2:0] _3593;
    wire [2:0] _102;
    reg [2:0] _3576;
    wire _3942;
    wire [2:0] _3944;
    wire [2:0] _3948;
    wire [2:0] _3956;
    wire [2:0] _3610;
    wire _3606;
    wire _3607;
    wire _3604;
    wire _3608;
    wire [2:0] _3611;
    wire _3601;
    wire _3602;
    wire _3599;
    wire _3598;
    wire _3600;
    wire _3603;
    wire [2:0] _3613;
    wire _3594;
    wire [2:0] _3614;
    wire [2:0] _103;
    reg [2:0] _3597;
    wire _3937;
    wire [2:0] _3939;
    wire [2:0] _3631;
    wire _3627;
    wire _3628;
    wire _3625;
    wire _3629;
    wire [2:0] _3632;
    wire _3622;
    wire _3623;
    wire _3620;
    wire _3619;
    wire _3621;
    wire _3624;
    wire [2:0] _3634;
    wire _3615;
    wire [2:0] _3635;
    wire [2:0] _104;
    reg [2:0] _3618;
    wire _3934;
    wire [2:0] _3936;
    wire [2:0] _3940;
    wire [2:0] _3652;
    wire _3648;
    wire _3649;
    wire _3646;
    wire _3650;
    wire [2:0] _3653;
    wire _3643;
    wire _3644;
    wire _3641;
    wire _3640;
    wire _3642;
    wire _3645;
    wire [2:0] _3655;
    wire _3636;
    wire [2:0] _3656;
    wire [2:0] _105;
    reg [2:0] _3639;
    wire _3930;
    wire [2:0] _3932;
    wire [2:0] _3673;
    wire _3669;
    wire _3670;
    wire _3667;
    wire _3671;
    wire [2:0] _3674;
    wire _3664;
    wire _3665;
    wire _3662;
    wire _3661;
    wire _3663;
    wire _3666;
    wire [2:0] _3676;
    wire _3657;
    wire [2:0] _3677;
    wire [2:0] _106;
    reg [2:0] _3660;
    wire _3927;
    wire [2:0] _3929;
    wire [2:0] _3933;
    wire [2:0] _3941;
    wire [2:0] _3957;
    wire _3922;
    wire _3921;
    wire _3923;
    wire _3919;
    wire _3918;
    wire _3920;
    wire _3924;
    wire _3915;
    wire _3914;
    wire _3916;
    wire _3912;
    wire _3911;
    wire _3913;
    wire _3917;
    wire _3925;
    wire [2:0] _3958;
    wire [2:0] _3695;
    wire _3691;
    wire _3692;
    wire _3689;
    wire _3693;
    wire [2:0] _3696;
    wire _3686;
    wire _3687;
    wire _3685;
    wire _3688;
    wire [2:0] _3698;
    wire _3679;
    wire [2:0] _3684;
    wire _3678;
    wire [2:0] _3699;
    wire [2:0] _107;
    reg [2:0] _3682;
    wire _3900;
    wire _3899;
    wire _3901;
    wire [2:0] _3903;
    wire [2:0] _3717;
    wire _3713;
    wire _3714;
    wire _3711;
    wire _3715;
    wire [2:0] _3718;
    wire _3708;
    wire _3709;
    wire _3707;
    wire _3710;
    wire [2:0] _3720;
    wire _3701;
    wire [2:0] _3706;
    wire _3700;
    wire [2:0] _3721;
    wire [2:0] _108;
    reg [2:0] _3704;
    wire _3895;
    wire _3894;
    wire _3896;
    wire [2:0] _3898;
    wire _3904;
    wire [2:0] _3905;
    wire [2:0] _3739;
    wire _3735;
    wire _3736;
    wire _3733;
    wire _3737;
    wire [2:0] _3740;
    wire _3730;
    wire _3731;
    wire _3729;
    wire _3732;
    wire [2:0] _3742;
    wire _3723;
    wire [2:0] _3728;
    wire _3722;
    wire [2:0] _3743;
    wire [2:0] _109;
    reg [2:0] _3726;
    wire _3888;
    wire _3887;
    wire _3889;
    wire [2:0] _3891;
    wire [2:0] _3761;
    wire _3757;
    wire _3758;
    wire _3755;
    wire _3759;
    wire [2:0] _3762;
    wire _3752;
    wire _3753;
    wire _3751;
    wire _3754;
    wire [2:0] _3764;
    wire _3745;
    wire [2:0] _3750;
    wire _3744;
    wire [2:0] _3765;
    wire [2:0] _110;
    reg [2:0] _3748;
    wire _3883;
    wire _3882;
    wire _3884;
    wire [2:0] _3886;
    wire _3892;
    wire [2:0] _3893;
    wire _3906;
    wire [2:0] _3907;
    wire [2:0] _3783;
    wire _3779;
    wire _3780;
    wire _3777;
    wire _3781;
    wire [2:0] _3784;
    wire _3774;
    wire _3775;
    wire _3773;
    wire _3776;
    wire [2:0] _3786;
    wire _3767;
    wire [2:0] _3772;
    wire _3766;
    wire [2:0] _3787;
    wire [2:0] _111;
    reg [2:0] _3770;
    wire _3874;
    wire _3873;
    wire _3875;
    wire [2:0] _3877;
    wire [2:0] _3805;
    wire _3801;
    wire _3802;
    wire _3799;
    wire _3803;
    wire [2:0] _3806;
    wire _3796;
    wire _3797;
    wire _3795;
    wire _3798;
    wire [2:0] _3808;
    wire _3789;
    wire [2:0] _3794;
    wire _3788;
    wire [2:0] _3809;
    wire [2:0] _112;
    reg [2:0] _3792;
    wire _3869;
    wire _3868;
    wire _3870;
    wire [2:0] _3872;
    wire _3878;
    wire [2:0] _3879;
    wire [2:0] _3827;
    wire _3823;
    wire _3824;
    wire _3821;
    wire _3825;
    wire [2:0] _3828;
    wire _3818;
    wire _3819;
    wire _3817;
    wire _3820;
    wire [2:0] _3830;
    wire _3811;
    wire [2:0] _3816;
    wire _3810;
    wire [2:0] _3831;
    wire [2:0] _113;
    reg [2:0] _3814;
    wire _3862;
    wire _3861;
    wire _3863;
    wire [2:0] _3865;
    wire [2:0] _3849;
    wire _3845;
    wire _3846;
    wire _3843;
    wire _3847;
    wire [2:0] _3850;
    wire _3840;
    wire _3841;
    wire _3839;
    wire _3842;
    wire [2:0] _3852;
    wire _3833;
    wire [2:0] _3838;
    wire _3832;
    wire [2:0] _3853;
    wire [2:0] _114;
    reg [2:0] _3836;
    wire _3857;
    wire _3856;
    wire _3858;
    wire [2:0] _3860;
    wire _3866;
    wire [2:0] _3867;
    wire _3880;
    wire [2:0] _3881;
    wire _3908;
    wire [2:0] _3909;
    wire [2:0] _3910;
    wire [2:0] _3959;
    wire [2:0] _3854;
    wire _3960;
    wire [28:0] _3963;
    wire [31:0] _3965;
    wire [47:0] _3966;
    reg [47:0] _3969;
    wire [47:0] _115;
    reg [47:0] _3993;
    wire [2:0] _3986;
    wire [3:0] _3975;
    wire [3:0] _3976;
    wire [3:0] _3974;
    wire [3:0] _3977;
    wire [3:0] _2617;
    wire _2618;
    wire _3489;
    wire _3490;
    wire _3972;
    wire [3:0] _3978;
    reg [3:0] _3981;
    wire [3:0] _116;
    wire _3337;
    wire _3970;
    wire _118;
    wire _3971;
    wire [2:0] _3987;
    wire [2:0] _119;
    reg [2:0] _3984;
    reg [47:0] _4036;
    wire [4:0] _4248;
    wire _4249;
    wire _4250;
    reg [7:0] _4251;
    wire [4:0] _4242;
    wire _4243;
    wire _4244;
    reg [7:0] _4245;
    wire [4:0] _4236;
    wire _4237;
    wire _4238;
    reg [7:0] _4239;
    wire [4:0] _4230;
    wire _4231;
    wire _4232;
    reg [7:0] _4233;
    wire [4:0] _4224;
    wire _4225;
    wire _4226;
    reg [7:0] _4227;
    wire [4:0] _4218;
    wire _4219;
    wire _4220;
    reg [7:0] _4221;
    wire [4:0] _4212;
    wire _4213;
    wire _4214;
    reg [7:0] _4215;
    wire [4:0] _4206;
    wire _4207;
    wire _4208;
    reg [7:0] _4209;
    wire [4:0] _4200;
    wire _4201;
    wire _4202;
    reg [7:0] _4203;
    wire [4:0] _4194;
    wire _4195;
    wire _4196;
    reg [7:0] _4197;
    wire [4:0] _4188;
    wire _4189;
    wire _4190;
    reg [7:0] _4191;
    wire [4:0] _4182;
    wire _4183;
    wire _4184;
    reg [7:0] _4185;
    wire [4:0] _4176;
    wire _4177;
    wire _4178;
    reg [7:0] _4179;
    wire [4:0] _4170;
    wire _4171;
    wire _4172;
    reg [7:0] _4173;
    wire [4:0] _4164;
    wire _4165;
    wire _4166;
    reg [7:0] _4167;
    wire [4:0] _4158;
    wire _4159;
    wire _4160;
    reg [7:0] _4161;
    wire [4:0] _4152;
    wire _4153;
    wire _4154;
    reg [7:0] _4155;
    wire [4:0] _4146;
    wire _4147;
    wire _4148;
    reg [7:0] _4149;
    wire [4:0] _4140;
    wire _4141;
    wire _4142;
    reg [7:0] _4143;
    wire [4:0] _4134;
    wire _4135;
    wire _4136;
    reg [7:0] _4137;
    wire [4:0] _4128;
    wire _4129;
    wire _4130;
    reg [7:0] _4131;
    wire [4:0] _4122;
    wire _4123;
    wire _4124;
    reg [7:0] _4125;
    wire [4:0] _4116;
    wire _4117;
    wire _4118;
    reg [7:0] _4119;
    wire [4:0] _4110;
    wire _4111;
    wire _4112;
    reg [7:0] _4113;
    wire [4:0] _4104;
    wire _4105;
    wire _4106;
    reg [7:0] _4107;
    wire [4:0] _4098;
    wire _4099;
    wire _4100;
    reg [7:0] _4101;
    wire [4:0] _4092;
    wire _4093;
    wire _4094;
    reg [7:0] _4095;
    wire [4:0] _4086;
    wire _4087;
    wire _4088;
    reg [7:0] _4089;
    wire [4:0] _4080;
    wire _4081;
    wire _4082;
    reg [7:0] _4083;
    wire [4:0] _4074;
    wire _4075;
    wire _4076;
    reg [7:0] _4077;
    wire _4069;
    wire _4070;
    reg [7:0] _4071;
    wire [4:0] _4049;
    wire [4:0] _4050;
    wire [4:0] _4044;
    wire [4:0] _4045;
    wire [4:0] _4051;
    reg [4:0] _4054;
    wire [4:0] _122;
    wire _4063;
    wire _4064;
    reg [7:0] _4065;
    wire [4:0] _4058;
    wire [4:0] _4059;
    wire [4:0] _123;
    reg [4:0] _4048;
    reg [7:0] _4252;
    wire [31:0] _4253;
    wire [31:0] _4254;
    wire [31:0] _127;
    reg [31:0] ts_reg;
    wire [1:0] _2860;
    wire [1:0] _2856;
    wire [1:0] _2858;
    reg [1:0] _2861;
    reg _2851;
    reg [1:0] _2864;
    reg _2825;
    wire _4255;
    wire _4256;
    wire _4257;
    wire [7:0] _4329;
    wire [7:0] _4330;
    wire [7:0] _4279;
    wire [7:0] _4278;
    wire [7:0] _4280;
    wire [7:0] _4276;
    wire [7:0] _4275;
    wire [7:0] _4274;
    wire [7:0] _4273;
    reg [7:0] _4277;
    wire [7:0] _4281;
    wire [7:0] _4282;
    wire [7:0] _4271;
    wire [7:0] _4272;
    wire [7:0] _4283;
    wire [7:0] _4323;
    wire [7:0] _4324;
    wire [7:0] _4326;
    wire [7:0] _4328;
    wire [7:0] _137;
    reg [7:0] f_poe;
    wire [7:0] _4331;
    wire [7:0] _140;
    wire [7:0] _7078;
    reg _2768;
    wire _2766;
    wire _2765;
    wire _2763;
    wire _2764;
    wire _2762;
    wire _2761;
    wire _2760;
    wire [2:0] _2759;
    reg _2767;
    wire _2758;
    wire _2769;
    reg _2756;
    wire _2754;
    wire _2753;
    wire _2751;
    wire _2752;
    wire _2750;
    wire _2749;
    wire _2748;
    wire [2:0] _2747;
    reg _2755;
    wire _2746;
    wire _2757;
    reg _2744;
    wire _2742;
    wire _2741;
    wire _2739;
    wire _2740;
    wire _2738;
    wire _2737;
    wire _2736;
    wire [2:0] _2735;
    reg _2743;
    wire _2734;
    wire _2745;
    reg _2732;
    wire _2730;
    wire _2729;
    wire _2727;
    wire _2728;
    wire _2726;
    wire _2725;
    wire _2724;
    wire [2:0] _2723;
    reg _2731;
    wire _2722;
    wire _2733;
    reg _2720;
    wire _2718;
    wire _2717;
    wire _2715;
    wire _2716;
    wire _2714;
    wire _2713;
    wire _2712;
    wire [2:0] _2711;
    reg _2719;
    wire _2710;
    wire _2721;
    reg _2708;
    wire _2706;
    wire _2705;
    wire _2703;
    wire _2704;
    wire _2702;
    wire _2701;
    wire _2700;
    wire [2:0] _2699;
    reg _2707;
    wire _2698;
    wire _2709;
    reg _2696;
    wire _2694;
    wire _2693;
    wire _2691;
    wire _2692;
    wire _2690;
    wire _2689;
    wire _2688;
    wire [2:0] _2687;
    reg _2695;
    wire _2686;
    wire _2697;
    wire _4350;
    wire _142;
    wire _4348;
    wire _4349;
    wire _4351;
    wire _4353;
    wire _143;
    reg _2682;
    wire _145;
    wire f_lane1_ck;
    wire _4372;
    wire _147;
    wire _4370;
    wire _4371;
    wire _4373;
    wire _4375;
    wire _148;
    reg _2678;
    wire _150;
    wire f_lane0_ck;
    reg _2684;
    wire _2674;
    wire _2673;
    wire _2671;
    wire _2672;
    wire _2670;
    wire _2669;
    wire [3:0] _7069;
    wire [7:0] _7071;
    wire [5:0] _7065;
    wire [7:0] _7067;
    wire [6:0] _7061;
    wire [7:0] _7063;
    wire _7060;
    wire [7:0] _7064;
    wire _7059;
    wire [7:0] _7068;
    wire _7058;
    wire [7:0] _7072;
    wire [7:0] _7073;
    wire [3:0] _4318;
    wire [7:0] _4320;
    wire [5:0] _4314;
    wire [7:0] _4316;
    wire [6:0] _4310;
    wire [7:0] _4312;
    wire [7:0] _4307;
    wire [7:0] _4306;
    reg [7:0] _4309;
    wire _4299;
    wire [7:0] _4313;
    wire _4298;
    wire [7:0] _4317;
    wire _4297;
    wire [7:0] _4321;
    wire _4284;
    wire f_a_tx_en;
    wire [7:0] _4322;
    wire [7:0] _7056;
    wire [7:0] _7051;
    wire [7:0] _7050;
    wire [7:0] _7052;
    wire [7:0] _7048;
    wire [7:0] _7047;
    wire [7:0] _7046;
    wire [7:0] _7045;
    reg [7:0] _7049;
    wire [7:0] _7053;
    wire [7:0] _7054;
    wire [7:0] _4268;
    wire [7:0] _4267;
    wire [7:0] _4269;
    wire [7:0] _4265;
    wire [7:0] _4264;
    wire [7:0] _4263;
    wire [7:0] _4262;
    reg [7:0] _4266;
    wire [7:0] f_a_mask;
    wire [7:0] _7043;
    wire [7:0] _7044;
    wire [7:0] _7055;
    wire [7:0] _7057;
    wire [7:0] _7074;
    wire _4259;
    wire f_drive;
    wire _4261;
    wire [7:0] _7075;
    wire _152;
    wire _154;
    wire _537;
    wire _538;
    wire [6:0] _533;
    wire _534;
    wire [6:0] _528;
    wire _532;
    wire _535;
    wire [31:0] _156;
    wire [31:0] _7036;
    wire [31:0] _4490;
    wire [30:0] _4488;
    wire [31:0] _4489;
    wire [31:0] _4491;
    wire [30:0] _4485;
    wire [31:0] _4486;
    wire [30:0] _4478;
    wire [31:0] _4479;
    wire [31:0] _4481;
    wire [30:0] _4475;
    wire [31:0] _4476;
    wire [30:0] _4468;
    wire [31:0] _4469;
    wire [31:0] _4471;
    wire [30:0] _4465;
    wire [31:0] _4466;
    wire [30:0] _4458;
    wire [31:0] _4459;
    wire [31:0] _4461;
    wire [30:0] _4455;
    wire [31:0] _4456;
    wire [30:0] _4448;
    wire [31:0] _4449;
    wire [31:0] _4451;
    wire [30:0] _4445;
    wire [31:0] _4446;
    wire [30:0] _4438;
    wire [31:0] _4439;
    wire [31:0] _4441;
    wire [30:0] _4435;
    wire [31:0] _4436;
    wire [30:0] _4428;
    wire [31:0] _4429;
    wire [31:0] _4431;
    wire [30:0] _4425;
    wire [31:0] _4426;
    wire [30:0] _4418;
    wire [31:0] _4419;
    wire [31:0] _4421;
    wire [30:0] _4415;
    wire [31:0] _4416;
    wire [7:0] _4409;
    wire [7:0] _4408;
    wire [7:0] _4407;
    wire [7:0] _4406;
    wire [7:0] _4405;
    wire [7:0] _4404;
    wire [7:0] _4403;
    wire [7:0] _4402;
    wire [7:0] _4401;
    wire [7:0] _4400;
    wire [7:0] _4399;
    wire [7:0] _4398;
    wire [7:0] _4397;
    wire [7:0] _4396;
    wire [7:0] _4395;
    wire [7:0] _4394;
    wire [3:0] _4391;
    wire [3:0] _4393;
    reg [7:0] _4410;
    wire [31:0] _4411;
    wire _4388;
    wire _4389;
    wire [31:0] _4493;
    wire [31:0] _4383;
    wire [31:0] _4494;
    wire [31:0] _157;
    reg [31:0] _4381;
    wire [31:0] _4412;
    wire _4413;
    wire [31:0] _4422;
    wire _4423;
    wire [31:0] _4432;
    wire _4433;
    wire [31:0] _4442;
    wire _4443;
    wire [31:0] _4452;
    wire _4453;
    wire [31:0] _4462;
    wire _4463;
    wire [31:0] _4472;
    wire _4473;
    wire [31:0] _4482;
    wire _4483;
    wire [31:0] _4492;
    wire [31:0] _7037;
    wire f_sw_match;
    wire _7039;
    wire _7041;
    wire _7030;
    wire _7031;
    wire _7033;
    wire _7035;
    wire f_sw_last;
    wire _7026;
    wire _159;
    wire _7020;
    wire _7021;
    wire _7022;
    wire _7023;
    wire _7028;
    wire _4377;
    wire [1:0] _7012;
    wire [1:0] _7008;
    wire _6999;
    wire [1:0] _7001;
    wire _6998;
    wire [1:0] _7003;
    wire _6997;
    wire [1:0] _7005;
    wire [1:0] _7006;
    wire [7:0] _2550;
    wire _2552;
    wire _2543;
    wire [15:0] _2538;
    wire _2539;
    wire _2540;
    wire _2537;
    wire _2541;
    wire _2544;
    wire [3:0] _2534;
    wire _2536;
    wire _2545;
    wire _2532;
    wire _2528;
    wire _2529;
    wire _2526;
    wire _2530;
    wire _2533;
    wire _2524;
    wire [15:0] _2519;
    wire _2520;
    wire _2514;
    wire _2521;
    wire _2512;
    wire _2522;
    wire _2525;
    wire [1:0] _2511;
    reg _2546;
    wire _2510;
    wire _2547;
    wire [15:0] _2495;
    wire _2497;
    wire [16:0] _2490;
    wire [15:0] _2485;
    wire [15:0] _2483;
    wire [15:0] _2482;
    wire _2480;
    wire _2481;
    wire [15:0] _2484;
    wire [15:0] _2486;
    wire [16:0] _2487;
    wire [16:0] _2488;
    reg [16:0] _2491;
    wire _2492;
    wire _2493;
    wire [15:0] _2475;
    wire _2477;
    wire [13:0] _2421;
    wire [16:0] _2468;
    wire [15:0] _2418;
    wire [15:0] _2412;
    wire [15:0] _2411;
    wire _2409;
    wire _2410;
    wire [15:0] _2413;
    wire [15:0] _2419;
    wire [16:0] _2420;
    wire [16:0] _2469;
    reg [16:0] _2472;
    wire [16:0] _2407;
    wire _2473;
    wire _2474;
    wire _2478;
    wire _2494;
    wire [1:0] _2403;
    reg [15:0] _2404;
    wire _2406;
    wire _2498;
    wire [7:0] _2397;
    wire _2399;
    wire _2400;
    wire _2396;
    wire _2401;
    wire [7:0] _2390;
    wire [7:0] _2388;
    wire [7:0] _2389;
    wire [7:0] _2391;
    wire _2393;
    wire _2394;
    wire _2402;
    wire _2499;
    wire _2509;
    wire _2548;
    wire _2549;
    wire _2553;
    wire f_fire3;
    wire [7:0] _2017;
    wire _2019;
    wire _2005;
    wire _2001;
    wire _2002;
    wire _1999;
    wire _2003;
    wire _2006;
    wire [3:0] _1996;
    wire _1998;
    wire _2007;
    wire _1991;
    wire _1987;
    wire _1988;
    wire _1985;
    wire _1989;
    wire _1992;
    wire _1983;
    wire [15:0] _1978;
    wire _1979;
    wire _1973;
    wire _1980;
    wire _1971;
    wire _1981;
    wire _1984;
    wire [1:0] _1970;
    reg _2008;
    wire _1969;
    wire _2009;
    wire [15:0] _1886;
    wire _1888;
    wire [15:0] _1876;
    wire [15:0] _1874;
    wire [15:0] _1873;
    wire _1871;
    wire _1872;
    wire [15:0] _1875;
    wire [15:0] _1877;
    wire [16:0] _1878;
    wire [16:0] _1879;
    reg [16:0] _1882;
    wire _1883;
    wire _1884;
    wire [15:0] _1866;
    wire _1868;
    wire [16:0] _1859;
    wire [15:0] _1531;
    wire [15:0] _1526;
    wire [15:0] _1525;
    wire _1523;
    wire _1524;
    wire [15:0] _1527;
    wire [15:0] _1532;
    wire [16:0] _1533;
    wire [16:0] _1860;
    reg [16:0] _1863;
    wire [16:0] _1518;
    wire _1864;
    wire _1865;
    wire _1869;
    wire _1885;
    wire [1:0] _1505;
    reg [15:0] _1515;
    wire _1517;
    wire _1889;
    wire [7:0] _1499;
    wire _1501;
    wire _1502;
    wire _1489;
    wire _1503;
    wire [7:0] _1482;
    wire [7:0] _1480;
    wire [7:0] _1481;
    wire [7:0] _1483;
    wire _1485;
    wire [127:0] _1466;
    wire _6987;
    wire [127:0] _6988;
    wire [2:0] _6979;
    wire [2:0] _6981;
    wire [2:0] _6975;
    wire _6970;
    wire [2:0] _6972;
    wire [7:0] _2842;
    wire _2844;
    wire _2845;
    wire _2840;
    wire _2841;
    wire f_unexp_now;
    wire _4498;
    wire _4499;
    wire _4501;
    wire _4502;
    wire _4497;
    wire _4495;
    wire _4503;
    wire _160;
    reg _2837;
    wire _2838;
    wire [15:0] _6964;
    wire _6960;
    wire [14:0] _6959;
    wire [15:0] _6961;
    wire [15:0] _6956;
    wire [15:0] _6957;
    wire _6953;
    wire _6954;
    wire _6955;
    wire [15:0] _6958;
    wire _6950;
    wire _6951;
    wire [15:0] _6962;
    wire _6948;
    wire _1455;
    wire _1459;
    wire _1453;
    wire _1460;
    wire _1448;
    wire _4693;
    wire _4694;
    wire _4670;
    wire _4695;
    wire [5:0] _1446;
    wire [5:0] _162;
    wire [7:0] _2382;
    wire _2384;
    wire _2375;
    wire _2371;
    wire _2372;
    wire _2369;
    wire _2373;
    wire _2376;
    wire [3:0] _2366;
    wire _2368;
    wire _2377;
    wire _2364;
    wire _2360;
    wire _2361;
    wire _2358;
    wire _2362;
    wire _2365;
    wire _2356;
    wire [15:0] _2351;
    wire _2352;
    wire _2346;
    wire _2353;
    wire _2344;
    wire _2354;
    wire _2357;
    wire [1:0] _2343;
    reg _2378;
    wire _2342;
    wire _2379;
    wire [15:0] _2327;
    wire _2329;
    wire [15:0] _2317;
    wire [15:0] _2315;
    wire [15:0] _2314;
    wire _2312;
    wire _2313;
    wire [15:0] _2316;
    wire [15:0] _2318;
    wire [16:0] _2319;
    wire [16:0] _2320;
    reg [16:0] _2323;
    wire _2324;
    wire _2325;
    wire [15:0] _2307;
    wire _2309;
    wire [16:0] _2300;
    wire [15:0] _2250;
    wire [15:0] _2245;
    wire [15:0] _2244;
    wire _2242;
    wire _2243;
    wire [15:0] _2246;
    wire [15:0] _2251;
    wire [16:0] _2252;
    wire [16:0] _2301;
    reg [16:0] _2304;
    wire [16:0] _2240;
    wire _2305;
    wire _2306;
    wire _2310;
    wire _2326;
    wire [1:0] _2236;
    reg [15:0] _2237;
    wire _2239;
    wire _2330;
    wire [7:0] _2230;
    wire _2232;
    wire _2233;
    wire _2229;
    wire _2234;
    wire [7:0] _2223;
    wire [7:0] _2221;
    wire [7:0] _2222;
    wire [7:0] _2224;
    wire _2226;
    wire _2227;
    wire _2235;
    wire _2331;
    wire _2341;
    wire _2380;
    wire _2381;
    wire _2385;
    wire f_fire2;
    wire [1:0] _2559;
    wire _2051;
    wire [7:0] _2041;
    wire [7:0] _2035;
    wire [7:0] _2029;
    wire [7:0] _2023;
    wire [7:0] _2024;
    wire [7:0] _2030;
    wire [7:0] _2036;
    wire [7:0] f_relevant;
    wire [7:0] _2043;
    wire _2045;
    wire _2046;
    wire f_amb_now;
    wire _2048;
    wire _2052;
    wire [7:0] _2015;
    wire [7:0] _4508;
    wire [7:0] _4509;
    wire _4505;
    wire [7:0] _4507;
    wire _4504;
    wire [7:0] _4510;
    wire [7:0] _4512;
    wire [7:0] _163;
    reg [7:0] _2014;
    wire [7:0] f_multi_eff;
    wire [7:0] _2215;
    wire _2217;
    wire _2208;
    wire _2204;
    wire _2205;
    wire _2202;
    wire _2206;
    wire _2209;
    wire [15:0] _1993;
    wire _4517;
    wire _4516;
    wire _4518;
    wire _4515;
    wire _4519;
    wire _4514;
    wire _4520;
    wire [14:0] _4513;
    wire [15:0] _4521;
    wire [15:0] _164;
    reg [15:0] _1995;
    wire [3:0] _2199;
    wire _2201;
    wire _2210;
    wire _2197;
    wire _2193;
    wire _2194;
    wire _2191;
    wire _2195;
    wire _2198;
    wire _2189;
    wire [15:0] _2184;
    wire _2185;
    wire _2179;
    wire _2186;
    wire _2177;
    wire _2187;
    wire _2190;
    wire [1:0] _2176;
    reg _2211;
    wire [1:0] _166;
    wire [1:0] _4522;
    wire [1:0] _167;
    reg [1:0] _1966;
    wire _1968;
    wire _2175;
    wire _2212;
    wire [15:0] _2160;
    wire _2162;
    wire [15:0] _2150;
    wire [15:0] _2148;
    wire [15:0] _2147;
    wire _2145;
    wire _2146;
    wire [15:0] _2149;
    wire [15:0] _2151;
    wire [16:0] _2152;
    wire [16:0] _2153;
    reg [16:0] _2156;
    wire _2157;
    wire _2158;
    wire [15:0] _2140;
    wire _2142;
    wire [16:0] _2133;
    wire [15:0] _2083;
    wire [15:0] _2078;
    wire [15:0] _2077;
    wire _2075;
    wire _2076;
    wire [15:0] _2079;
    wire [15:0] _2084;
    wire [16:0] _2085;
    wire [16:0] _2134;
    reg [16:0] _2137;
    wire [16:0] _2073;
    wire _2138;
    wire _2139;
    wire _2143;
    wire _2159;
    wire [15:0] _4554;
    wire _4547;
    wire [15:0] _4548;
    wire [15:0] _4544;
    wire _4540;
    wire _4541;
    wire _4542;
    wire [15:0] _4545;
    wire _4537;
    wire _4538;
    wire [15:0] _4549;
    wire _4532;
    wire _4533;
    wire [15:0] _4555;
    wire [15:0] _4557;
    wire [15:0] _168;
    reg [15:0] _1514;
    wire _2459;
    wire [2:0] _2461;
    wire _2456;
    wire [2:0] _2458;
    wire _2462;
    wire [2:0] _2463;
    wire _2451;
    wire [2:0] _2453;
    wire _2448;
    wire [2:0] _2450;
    wire _2454;
    wire [2:0] _2455;
    wire _2464;
    wire [2:0] _2465;
    wire _2441;
    wire [2:0] _2443;
    wire _2438;
    wire [2:0] _2440;
    wire _2444;
    wire [2:0] _2445;
    wire _2433;
    wire [2:0] _2435;
    wire [1:0] _4558;
    wire _4560;
    wire _4561;
    wire [127:0] _4562;
    wire [127:0] _169;
    reg [127:0] f_shadow3;
    wire [127:0] _2417;
    wire [7:0] _2428;
    wire [7:0] _2426;
    wire [7:0] _2425;
    wire _2423;
    wire _2424;
    wire [7:0] _2427;
    wire [7:0] _2429;
    wire _2430;
    wire [2:0] _2432;
    wire _2436;
    wire [2:0] _2437;
    wire _2446;
    wire [2:0] _2447;
    wire _2466;
    wire [2:0] _2467;
    reg [2:0] f_adjage3;
    wire _2291;
    wire [2:0] _2293;
    wire _2288;
    wire [2:0] _2290;
    wire _2294;
    wire [2:0] _2295;
    wire _2283;
    wire [2:0] _2285;
    wire _2280;
    wire [2:0] _2282;
    wire _2286;
    wire [2:0] _2287;
    wire _2296;
    wire [2:0] _2297;
    wire _2273;
    wire [2:0] _2275;
    wire _2270;
    wire [2:0] _2272;
    wire _2276;
    wire [2:0] _2277;
    wire _2265;
    wire [2:0] _2267;
    wire [7:0] _2260;
    wire [7:0] _2258;
    wire [1:0] _4563;
    wire _4565;
    wire _4566;
    wire [127:0] _4567;
    wire [127:0] _170;
    reg [127:0] f_shadow2;
    wire _4570;
    wire [127:0] _4571;
    wire [127:0] _4572;
    wire _4568;
    wire [127:0] _4573;
    wire [127:0] _171;
    reg [127:0] _1470;
    wire [7:0] _2257;
    wire _2255;
    wire _2256;
    wire [7:0] _2259;
    wire [7:0] _2261;
    wire _2262;
    wire [2:0] _2264;
    wire _2268;
    wire [2:0] _2269;
    wire _2278;
    wire [2:0] _2279;
    wire _2298;
    wire [2:0] _2299;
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
    wire [7:0] _2091;
    wire [1:0] _4574;
    wire _4576;
    wire _4577;
    wire [127:0] _4578;
    wire [127:0] _172;
    reg [127:0] f_shadow1;
    wire _4581;
    wire [127:0] _4582;
    wire [127:0] _4583;
    wire _4579;
    wire [127:0] _4584;
    wire [127:0] _173;
    reg [127:0] _1473;
    wire [7:0] _2090;
    wire _2088;
    wire _2089;
    wire [7:0] _2092;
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
    wire _1848;
    wire [2:0] _1849;
    wire [2:0] _1845;
    wire [2:0] _1842;
    wire _4586;
    wire [2:0] _4588;
    wire _4585;
    wire [2:0] _4589;
    wire [2:0] _174;
    reg [2:0] f_tage0;
    wire _1837;
    wire _1838;
    wire _1832;
    wire _1839;
    wire _1840;
    wire [2:0] _1843;
    wire _1829;
    wire _1830;
    wire _1828;
    wire _1831;
    wire [2:0] _1846;
    wire _1825;
    wire _1824;
    wire _1826;
    wire _1827;
    wire [2:0] _1850;
    wire _1821;
    wire _1822;
    wire [2:0] _1851;
    wire _1819;
    wire [2:0] _1852;
    wire _1814;
    wire [2:0] _1815;
    wire [2:0] _1811;
    wire [2:0] _1808;
    wire _4591;
    wire [2:0] _4593;
    wire _4590;
    wire [2:0] _4594;
    wire [2:0] _175;
    reg [2:0] f_tage1;
    wire _1803;
    wire _1804;
    wire _1798;
    wire _1805;
    wire _1806;
    wire [2:0] _1809;
    wire _1795;
    wire _1796;
    wire _1794;
    wire _1797;
    wire [2:0] _1812;
    wire _1791;
    wire _1790;
    wire _1792;
    wire _1793;
    wire [2:0] _1816;
    wire _1787;
    wire _1788;
    wire [2:0] _1817;
    wire _1785;
    wire [2:0] _1818;
    wire _1853;
    wire [2:0] _1854;
    wire _1778;
    wire [2:0] _1779;
    wire [2:0] _1775;
    wire [2:0] _1772;
    wire _4596;
    wire [2:0] _4598;
    wire _4595;
    wire [2:0] _4599;
    wire [2:0] _176;
    reg [2:0] f_tage2;
    wire _1767;
    wire _1768;
    wire _1762;
    wire _1769;
    wire _1770;
    wire [2:0] _1773;
    wire _1759;
    wire _1760;
    wire _1758;
    wire _1761;
    wire [2:0] _1776;
    wire _1755;
    wire _1754;
    wire _1756;
    wire _1757;
    wire [2:0] _1780;
    wire _1751;
    wire _1752;
    wire [2:0] _1781;
    wire _1749;
    wire [2:0] _1782;
    wire _1744;
    wire [2:0] _1745;
    wire [2:0] _1741;
    wire [2:0] _1738;
    wire _4601;
    wire [2:0] _4603;
    wire _4600;
    wire [2:0] _4604;
    wire [2:0] _177;
    reg [2:0] f_tage3;
    wire _1733;
    wire _1734;
    wire _1728;
    wire _1735;
    wire _1736;
    wire [2:0] _1739;
    wire _1725;
    wire _1726;
    wire _1724;
    wire _1727;
    wire [2:0] _1742;
    wire _1721;
    wire _1720;
    wire _1722;
    wire _1723;
    wire [2:0] _1746;
    wire _1717;
    wire _1718;
    wire [2:0] _1747;
    wire _1715;
    wire [2:0] _1748;
    wire _1783;
    wire [2:0] _1784;
    wire _1855;
    wire [2:0] _1856;
    wire _1706;
    wire [2:0] _1707;
    wire [2:0] _1703;
    wire [2:0] _1700;
    wire _4606;
    wire [2:0] _4608;
    wire _4605;
    wire [2:0] _4609;
    wire [2:0] _178;
    reg [2:0] f_tage4;
    wire _1695;
    wire _1696;
    wire _1690;
    wire _1697;
    wire _1698;
    wire [2:0] _1701;
    wire _1687;
    wire _1688;
    wire _1686;
    wire _1689;
    wire [2:0] _1704;
    wire _1683;
    wire _1682;
    wire _1684;
    wire _1685;
    wire [2:0] _1708;
    wire _1679;
    wire _1680;
    wire [2:0] _1709;
    wire _1677;
    wire [2:0] _1710;
    wire _1672;
    wire [2:0] _1673;
    wire [2:0] _1669;
    wire [2:0] _1666;
    wire _4611;
    wire [2:0] _4613;
    wire _4610;
    wire [2:0] _4614;
    wire [2:0] _179;
    reg [2:0] f_tage5;
    wire _1661;
    wire _1662;
    wire _1656;
    wire _1663;
    wire _1664;
    wire [2:0] _1667;
    wire _1653;
    wire _1654;
    wire _1652;
    wire _1655;
    wire [2:0] _1670;
    wire _1649;
    wire _1648;
    wire _1650;
    wire _1651;
    wire [2:0] _1674;
    wire _1645;
    wire _1646;
    wire [2:0] _1675;
    wire _1643;
    wire [2:0] _1676;
    wire _1711;
    wire [2:0] _1712;
    wire _1636;
    wire [2:0] _1637;
    wire [2:0] _1633;
    wire [2:0] _1630;
    wire _4616;
    wire [2:0] _4618;
    wire _4615;
    wire [2:0] _4619;
    wire [2:0] _180;
    reg [2:0] f_tage6;
    wire _1625;
    wire _1626;
    wire _1620;
    wire _1627;
    wire _1628;
    wire [2:0] _1631;
    wire _1617;
    wire _1618;
    wire _1616;
    wire _1619;
    wire [2:0] _1634;
    wire _1613;
    wire _1612;
    wire _1614;
    wire _1615;
    wire [2:0] _1638;
    wire _1609;
    wire _1610;
    wire [2:0] _1639;
    wire _1607;
    wire [2:0] _1640;
    wire _1602;
    wire [2:0] _1603;
    wire [2:0] _1599;
    wire [2:0] _1596;
    wire _4621;
    wire [2:0] _4623;
    wire _4620;
    wire [2:0] _4624;
    wire [2:0] _181;
    reg [2:0] f_tage7;
    wire _1579;
    wire _1580;
    wire _1574;
    wire _1581;
    wire _1594;
    wire [2:0] _1597;
    wire _1571;
    wire _1572;
    wire _1570;
    wire _1573;
    wire [2:0] _1600;
    wire _1567;
    wire _1566;
    wire _1568;
    wire _1569;
    wire [2:0] _1604;
    wire _1545;
    wire _1546;
    wire [2:0] _1605;
    wire [7:0] _1541;
    wire [7:0] _1539;
    wire [63:0] _4631;
    wire [63:0] _4630;
    wire [63:0] _4632;
    wire [63:0] _4629;
    wire [127:0] _4633;
    wire _4627;
    wire [127:0] _4628;
    wire [127:0] _4634;
    wire _4625;
    wire [127:0] _4635;
    wire [127:0] _182;
    reg [127:0] _1476;
    wire [7:0] _1538;
    wire _1536;
    wire _1537;
    wire [7:0] _1540;
    wire [7:0] _1542;
    wire _1543;
    wire [2:0] _1606;
    wire _1641;
    wire [2:0] _1642;
    wire _1713;
    wire [2:0] _1714;
    wire _1857;
    wire [2:0] _1858;
    reg [2:0] f_adjage0;
    reg [2:0] _4551;
    wire [2:0] _4553;
    wire [15:0] _6902;
    wire _6898;
    wire [15:0] _6899;
    wire [15:0] _6895;
    wire _6891;
    wire _6892;
    wire [8:0] _1591;
    wire _1592;
    wire [5:0] _1589;
    wire [5:0] _1588;
    wire _1590;
    wire [8:0] _1583;
    wire [8:0] _4636;
    wire [8:0] _4637;
    wire [8:0] _4639;
    wire [8:0] _183;
    reg [8:0] _1584;
    wire [2:0] _1585;
    wire _1587;
    reg f_tick;
    wire _6893;
    wire [15:0] _6896;
    wire [2:0] _4641;
    wire [2:0] _4642;
    wire [2:0] _4644;
    wire [2:0] _184;
    reg [2:0] f_ent_rst;
    wire _6888;
    wire [1:0] _1560;
    wire _1562;
    wire _1563;
    wire _1558;
    wire _1564;
    wire [1:0] _1553;
    wire _1555;
    wire _1556;
    wire _1550;
    wire _186;
    wire _1548;
    wire _1551;
    wire _1557;
    wire f_pre_fix;
    wire _6889;
    wire [15:0] _6900;
    wire [2:0] _4698;
    wire [2:0] _4699;
    wire [2:0] _4701;
    wire [2:0] _4702;
    wire [2:0] _187;
    reg [2:0] f_pf_got;
    wire [1:0] _6881;
    wire _6883;
    wire _6870;
    wire _5867;
    wire _5868;
    wire _5862;
    wire _5856;
    wire _5857;
    wire _5833;
    wire _5834;
    wire _6866;
    wire _6864;
    wire _5027;
    wire _5022;
    wire _6846;
    wire _6847;
    wire _6848;
    wire [1:0] _6851;
    wire _6839;
    wire _6840;
    wire _6841;
    wire _6842;
    wire [1:0] _6844;
    wire [2:0] _6825;
    wire [2:0] _6822;
    wire _6818;
    wire _6816;
    wire _6817;
    wire _6819;
    wire [2:0] _6823;
    wire _6814;
    wire [2:0] _6826;
    wire _6827;
    wire [2:0] _6808;
    wire _6804;
    wire _6802;
    wire _6803;
    wire _6805;
    wire [2:0] _6809;
    wire _6800;
    wire [2:0] _6811;
    wire _6812;
    wire _6828;
    wire _6829;
    wire _6830;
    wire [5:0] _6795;
    wire _6796;
    wire _6794;
    wire _6797;
    wire [15:0] _6789;
    wire _6790;
    wire _6787;
    wire _6791;
    wire _6785;
    wire _6786;
    wire _6792;
    wire _6798;
    wire _6831;
    wire [1:0] _6833;
    wire [1:0] _6835;
    wire [1:0] _6781;
    wire _6775;
    wire [1:0] _6777;
    wire [1:0] _6779;
    wire [1:0] _6782;
    wire [1:0] _6784;
    wire _803;
    wire _800;
    wire [13:0] _791;
    wire [15:0] _792;
    wire [14:0] _788;
    wire [15:0] _789;
    wire [15:0] _793;
    wire [14:0] _785;
    wire [15:0] _786;
    wire _783;
    wire [15:0] _794;
    reg [15:0] _797;
    wire _798;
    wire _782;
    wire _799;
    wire _774;
    wire [17:0] _751;
    wire [18:0] _747;
    wire [18:0] _745;
    reg [18:0] _748;
    wire _749;
    wire _750;
    wire [18:0] _752;
    wire [17:0] _743;
    wire _741;
    wire _742;
    wire [18:0] _744;
    wire _753;
    wire [17:0] _738;
    wire _733;
    wire _732;
    wire _734;
    wire [16:0] _728;
    wire _721;
    wire [1:0] _722;
    wire [3:0] _723;
    wire [7:0] _724;
    wire [15:0] _725;
    wire [16:0] _726;
    wire [16:0] _719;
    wire [16:0] _727;
    wire _712;
    wire _6771;
    wire _6768;
    wire _6769;
    wire _6770;
    wire _777;
    wire _778;
    wire [15:0] _718;
    wire [15:0] _6754;
    wire [15:0] _6755;
    wire [15:0] _6756;
    wire [15:0] _6758;
    wire [15:0] _6760;
    wire _4734;
    wire [16:0] _4726;
    reg [16:0] _4729;
    wire [16:0] _4721;
    wire [16:0] _4720;
    wire [16:0] _4722;
    reg [16:0] _4725;
    wire [7:0] _189;
    wire [8:0] _4738;
    wire [7:0] _4740;
    wire [7:0] _4741;
    wire [7:0] _4742;
    wire [7:0] _4744;
    wire [7:0] _190;
    reg [7:0] _4711;
    wire [8:0] _4737;
    wire [8:0] _4739;
    wire _4745;
    wire _4746;
    wire _4747;
    wire _4749;
    wire _191;
    reg g_extra;
    wire [16:0] _4730;
    wire [16:0] _4716;
    wire _4731;
    wire _4714;
    wire _4713;
    wire _4715;
    wire _4732;
    wire _4735;
    wire _4712;
    wire _4736;
    wire [15:0] _6762;
    wire _4707;
    wire _6751;
    wire _6744;
    wire _3085;
    wire _835;
    wire _834;
    wire _833;
    wire _832;
    wire _831;
    wire _830;
    wire _829;
    wire _4346;
    wire _4339;
    wire _4750;
    wire _4332;
    wire _4333;
    wire _4334;
    wire _4752;
    wire _192;
    reg g_ck_slot;
    wire _4337;
    wire _194;
    wire _4335;
    wire _4336;
    wire _4338;
    wire _4340;
    wire _4344;
    wire _4345;
    wire f_strobe1;
    wire _4368;
    wire _4361;
    wire _6719;
    wire _4999;
    wire _5000;
    wire _195;
    reg _4755;
    wire _6706;
    wire _6704;
    wire _6705;
    reg _6707;
    wire [2:0] _197;
    wire [2:0] _6688;
    wire [2:0] _6689;
    wire [2:0] _6684;
    wire _6680;
    wire _6678;
    wire _6679;
    wire _6681;
    wire [2:0] _6685;
    wire _6676;
    wire [2:0] _6690;
    wire [2:0] _6691;
    wire [2:0] _6670;
    wire [2:0] _6671;
    wire [2:0] _6666;
    wire _4995;
    wire _4994;
    wire _4993;
    wire _4992;
    wire _4991;
    wire _4990;
    wire _4989;
    wire _4985;
    wire _4984;
    wire _4983;
    wire _4982;
    wire _4981;
    wire _4980;
    wire _4979;
    wire _5034;
    wire _5036;
    wire _5038;
    wire _198;
    reg _5026;
    wire [7:0] _5042;
    wire [7:0] _199;
    reg [7:0] _5041;
    wire [7:0] _200;
    wire _4764;
    wire _4765;
    wire [7:0] _4974;
    wire _201;
    wire _3060;
    wire [5:0] _6480;
    wire [5:0] _6478;
    wire [5:0] _6481;
    wire _1273;
    wire _4777;
    wire _4774;
    wire _203;
    wire _4775;
    wire _6474;
    wire _1383;
    wire _1384;
    wire _1377;
    wire [2:0] _1371;
    wire _1366;
    wire g_tx_bit;
    wire _1367;
    wire _1368;
    wire _1369;
    wire [2:0] _1372;
    wire _1374;
    wire _1375;
    wire _1340;
    wire _1376;
    wire _1378;
    reg _1381;
    wire _1333;
    wire [5:0] _1324;
    wire _1325;
    wire _1326;
    wire [9:0] _1320;
    wire _1322;
    wire _1323;
    wire _1327;
    wire _6462;
    wire _6463;
    wire _6464;
    wire [1:0] _6467;
    wire _6455;
    wire _6456;
    wire _6457;
    wire _6458;
    wire [1:0] _6460;
    wire [2:0] _6441;
    wire [2:0] _6438;
    wire _6434;
    wire _6432;
    wire _6433;
    wire _6435;
    wire [2:0] _6439;
    wire _6430;
    wire [2:0] _6442;
    wire _6443;
    wire [2:0] _6424;
    wire _6420;
    wire _6418;
    wire _6419;
    wire _6421;
    wire [2:0] _6425;
    wire _6416;
    wire [2:0] _6427;
    wire _6428;
    wire _6444;
    wire _6445;
    wire _6446;
    wire _6412;
    wire _6410;
    wire _6413;
    wire [15:0] _6405;
    wire _6406;
    wire _6403;
    wire _6407;
    wire _6401;
    wire _6402;
    wire _6408;
    wire _6414;
    wire _6447;
    wire [1:0] _6449;
    wire [1:0] _6451;
    wire [1:0] _6397;
    wire _6391;
    wire [1:0] _6393;
    wire [1:0] _6395;
    wire [1:0] _6398;
    wire _5081;
    wire _5082;
    wire _204;
    reg _5045;
    wire _5094;
    wire _5092;
    wire _5093;
    reg _5095;
    wire _5096;
    wire _5097;
    wire _5089;
    wire _5086;
    wire _5083;
    wire _5084;
    wire _5087;
    wire _5088;
    wire _5090;
    wire _5098;
    wire _5100;
    wire _5102;
    wire _5104;
    wire _5106;
    wire _205;
    reg f_lane1_out;
    wire _1115;
    wire _1116;
    wire _1069;
    wire _1066;
    wire [13:0] _1057;
    wire [15:0] _1058;
    wire [14:0] _1054;
    wire [15:0] _1055;
    wire [15:0] _1059;
    wire [14:0] _1051;
    wire [15:0] _1052;
    wire _1049;
    wire [15:0] _1060;
    reg [15:0] _1063;
    wire _1064;
    wire _1048;
    wire _1065;
    wire _1040;
    wire [17:0] _1017;
    wire [18:0] _1011;
    reg [18:0] _1014;
    wire _1015;
    wire _1016;
    wire [18:0] _1018;
    wire [17:0] _1009;
    wire _1007;
    wire _1008;
    wire [18:0] _1010;
    wire _1019;
    wire [17:0] _1004;
    wire _999;
    wire _998;
    wire _1000;
    wire [16:0] _994;
    wire _987;
    wire [1:0] _988;
    wire [3:0] _989;
    wire [7:0] _990;
    wire [15:0] _991;
    wire [16:0] _992;
    wire [16:0] _985;
    wire [16:0] _993;
    wire _978;
    wire _6387;
    wire _6384;
    wire _6385;
    wire _6386;
    wire _1043;
    wire _1044;
    wire [15:0] _984;
    wire [15:0] _6370;
    wire [15:0] _6371;
    wire [15:0] _6372;
    wire [15:0] _6374;
    wire [15:0] _6376;
    wire _5138;
    wire [16:0] _5130;
    reg [16:0] _5133;
    wire [16:0] _5124;
    wire [16:0] _5126;
    reg [16:0] _5129;
    wire [7:0] _207;
    wire [8:0] _5142;
    wire [7:0] _5144;
    wire [7:0] _5145;
    wire [7:0] _5146;
    wire [7:0] _5148;
    wire [7:0] _208;
    reg [7:0] _5115;
    wire [8:0] _5141;
    wire [8:0] _5143;
    wire _5149;
    wire _5150;
    wire _5151;
    wire _5153;
    wire _209;
    reg g_extra_0;
    wire [16:0] _5134;
    wire [16:0] _5120;
    wire _5135;
    wire _5118;
    wire _5117;
    wire _5119;
    wire _5136;
    wire _5139;
    wire _5116;
    wire _5140;
    wire [15:0] _6378;
    wire _5111;
    wire _6367;
    wire _6360;
    wire _3092;
    wire _3066;
    wire [2:0] _211;
    wire [2:0] _6349;
    wire [2:0] _6350;
    wire [2:0] _6345;
    wire _6341;
    wire _6339;
    wire _6340;
    wire _6342;
    wire [2:0] _6346;
    wire _6337;
    wire [2:0] _6351;
    wire [2:0] _6352;
    wire [2:0] _6331;
    wire [2:0] _6332;
    wire [2:0] _6327;
    wire _6323;
    wire _6321;
    wire _6322;
    wire _6324;
    wire [2:0] _6328;
    wire _6319;
    wire [2:0] _6333;
    wire [7:0] _5172;
    wire [7:0] _5173;
    wire [7:0] _212;
    reg [7:0] g_lim;
    wire [15:0] _1316;
    wire [15:0] _214;
    wire [3:0] _5164;
    wire [3:0] _216;
    wire _5165;
    wire [3:0] _5166;
    wire [7:0] _5168;
    wire [5:0] _218;
    wire [7:0] _5159;
    wire [7:0] _5169;
    wire [15:0] _5170;
    wire _5171;
    wire _5194;
    wire [5:0] _5180;
    wire _5181;
    wire [9:0] _5176;
    wire _5178;
    wire _5174;
    wire _220;
    wire _5175;
    wire _5179;
    wire _5182;
    wire _5184;
    wire _5185;
    wire _5186;
    wire _5187;
    wire _5188;
    wire _5190;
    wire _5192;
    wire _221;
    reg g_len_cap;
    wire _5195;
    wire _5197;
    wire _222;
    reg g_len_known;
    wire [15:0] _1317;
    wire [15:0] _6311;
    wire [15:0] _6312;
    wire [15:0] _6313;
    wire _6286;
    wire _5077;
    wire _5076;
    wire _5075;
    wire _5074;
    wire _5073;
    wire _5072;
    wire _5071;
    wire _5067;
    wire _5066;
    wire _5065;
    wire _5064;
    wire _5063;
    wire _5062;
    wire _5061;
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
    wire [7:0] _619;
    wire [7:0] _618;
    wire _5995;
    wire _6003;
    wire _5994;
    wire _6004;
    wire _6005;
    wire _5989;
    wire [127:0] _224;
    wire [7:0] _5985;
    wire [3:0] _5982;
    wire _5984;
    wire [7:0] _5986;
    wire [7:0] _5980;
    wire [3:0] _5977;
    wire _5979;
    wire [7:0] _5981;
    wire [7:0] _5975;
    wire [3:0] _5973;
    wire [3:0] _5972;
    wire _5974;
    wire [7:0] _5976;
    wire [7:0] _5970;
    wire [3:0] _5968;
    wire [3:0] _5967;
    wire _5969;
    wire [7:0] _5971;
    wire [7:0] _5965;
    wire [3:0] _5963;
    wire [3:0] _5962;
    wire _5964;
    wire [7:0] _5966;
    wire [7:0] _5960;
    wire [3:0] _5958;
    wire [3:0] _5957;
    wire _5959;
    wire [7:0] _5961;
    wire [7:0] _5955;
    wire [3:0] _5953;
    wire [3:0] _5952;
    wire _5954;
    wire [7:0] _5956;
    wire [7:0] _5950;
    wire [3:0] _5948;
    wire [3:0] _5947;
    wire _5949;
    wire [7:0] _5951;
    wire [7:0] _5945;
    wire [3:0] _5942;
    wire _5944;
    wire [7:0] _5946;
    wire [7:0] _5940;
    wire [3:0] _5938;
    wire [3:0] _5937;
    wire _5939;
    wire [7:0] _5941;
    wire [7:0] _5935;
    wire [3:0] _5933;
    wire [3:0] _5932;
    wire _5934;
    wire [7:0] _5936;
    wire [7:0] _5930;
    wire [3:0] _5928;
    wire [3:0] _5927;
    wire _5929;
    wire [7:0] _5931;
    wire [7:0] _5925;
    wire [3:0] _5923;
    wire [3:0] _5922;
    wire _5924;
    wire [7:0] _5926;
    wire [7:0] _5920;
    wire [3:0] _5918;
    wire [3:0] _5917;
    wire _5919;
    wire [7:0] _5921;
    wire [7:0] _5915;
    wire [3:0] _5913;
    wire [3:0] _5912;
    wire _5914;
    wire [7:0] _5916;
    wire [7:0] _226;
    wire [7:0] _5205;
    wire [7:0] _227;
    reg [7:0] _5204;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5209;
    wire [7:0] _229;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _5213;
    wire [7:0] _231;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5910;
    wire [7:0] _5909;
    wire [3:0] _5907;
    wire [3:0] _5906;
    wire _5908;
    wire [7:0] _5911;
    wire [127:0] _5987;
    wire [127:0] _5988;
    reg [127:0] _5990[0:255];
    wire [1:0] _5900;
    wire [1:0] _5899;
    wire [1:0] _5901;
    wire [2:0] f_beat;
    wire [1:0] _5903;
    wire [7:0] _5904;
    wire [12:0] _5216;
    wire [12:0] _5217;
    wire [12:0] _5215;
    wire [12:0] _5218;
    wire [12:0] _232;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5897;
    wire [7:0] _234;
    wire [1:0] _5893;
    wire [5:0] _4689;
    wire [5:0] _4688;
    wire [5:0] _4690;
    wire _4686;
    wire _4685;
    wire _4687;
    wire [5:0] _4691;
    wire [5:0] _4682;
    wire [5:0] _4681;
    wire [5:0] _4683;
    wire _4679;
    wire _4678;
    wire _4680;
    wire [5:0] _4684;
    wire _2503;
    wire _2502;
    wire _2504;
    wire _2505;
    wire _2506;
    wire [3:0] _2500;
    reg _2507;
    wire _2508;
    wire [5:0] _4664;
    wire _4665;
    wire _4666;
    wire f_valid3;
    wire _4667;
    wire _4676;
    wire _2335;
    wire _2334;
    wire _2336;
    wire _2337;
    wire _2338;
    wire [3:0] _2332;
    reg _2339;
    wire _2340;
    wire [5:0] _4659;
    wire _4660;
    wire _4661;
    wire f_valid2;
    wire _4662;
    wire _4674;
    wire _2168;
    wire _2167;
    wire _2169;
    wire _2170;
    wire _2171;
    wire [3:0] _2165;
    reg _2172;
    wire _2173;
    wire [5:0] _4654;
    wire _4655;
    wire _4656;
    wire _4657;
    wire _4672;
    wire _5222;
    wire _5220;
    wire _5223;
    wire _5225;
    wire _5227;
    wire _235;
    reg _1175;
    wire [7:0] _5517;
    wire _5518;
    wire [7:0] _5483;
    wire [7:0] _5484;
    wire [15:0] _5485;
    wire [15:0] _5479;
    wire [14:0] _5477;
    wire [15:0] _5478;
    wire [15:0] _5480;
    wire [14:0] _5474;
    wire [15:0] _5475;
    wire [14:0] _5467;
    wire [15:0] _5468;
    wire [15:0] _5470;
    wire [14:0] _5464;
    wire [15:0] _5465;
    wire [14:0] _5457;
    wire [15:0] _5458;
    wire [15:0] _5460;
    wire [14:0] _5454;
    wire [15:0] _5455;
    wire [14:0] _5447;
    wire [15:0] _5448;
    wire [15:0] _5450;
    wire [14:0] _5444;
    wire [15:0] _5445;
    wire [14:0] _5437;
    wire [15:0] _5438;
    wire [15:0] _5440;
    wire [14:0] _5434;
    wire [15:0] _5435;
    wire [14:0] _5427;
    wire [15:0] _5428;
    wire [15:0] _5430;
    wire [14:0] _5424;
    wire [15:0] _5425;
    wire [14:0] _5417;
    wire [15:0] _5418;
    wire [15:0] _5420;
    wire [14:0] _5414;
    wire [15:0] _5415;
    wire [14:0] _5407;
    wire [15:0] _5408;
    wire [15:0] _5410;
    wire [14:0] _5404;
    wire [15:0] _5405;
    wire [15:0] _5400;
    wire [15:0] _5401;
    wire _5402;
    wire [15:0] _5411;
    wire _5412;
    wire [15:0] _5421;
    wire _5422;
    wire [15:0] _5431;
    wire _5432;
    wire [15:0] _5441;
    wire _5442;
    wire [15:0] _5451;
    wire _5452;
    wire [15:0] _5461;
    wire _5462;
    wire [15:0] _5471;
    wire _5472;
    wire [15:0] _5481;
    wire [7:0] _5395;
    wire [6:0] _5392;
    wire [7:0] _5394;
    wire [7:0] _5396;
    wire [6:0] _5389;
    wire [7:0] _5391;
    wire [6:0] _5382;
    wire [7:0] _5384;
    wire [7:0] _5386;
    wire [6:0] _5379;
    wire [7:0] _5381;
    wire [6:0] _5372;
    wire [7:0] _5374;
    wire [7:0] _5376;
    wire [6:0] _5369;
    wire [7:0] _5371;
    wire [6:0] _5362;
    wire [7:0] _5364;
    wire [7:0] _5366;
    wire [6:0] _5359;
    wire [7:0] _5361;
    wire [6:0] _5352;
    wire [7:0] _5354;
    wire [7:0] _5356;
    wire [6:0] _5349;
    wire [7:0] _5351;
    wire [6:0] _5342;
    wire [7:0] _5344;
    wire [7:0] _5346;
    wire [6:0] _5339;
    wire [7:0] _5341;
    wire [6:0] _5332;
    wire [7:0] _5334;
    wire [7:0] _5336;
    wire [6:0] _5329;
    wire [7:0] _5331;
    wire [6:0] _5322;
    wire [7:0] _5324;
    wire [7:0] _5326;
    wire [6:0] _5319;
    wire [7:0] _5321;
    reg [7:0] _5315;
    wire _5249;
    wire [7:0] _5316;
    wire [7:0] _5248;
    wire [7:0] _5317;
    wire _5318;
    wire [7:0] _5327;
    wire _5328;
    wire [7:0] _5337;
    wire _5338;
    wire [7:0] _5347;
    wire _5348;
    wire [7:0] _5357;
    wire _5358;
    wire [7:0] _5367;
    wire _5368;
    wire [7:0] _5377;
    wire _5378;
    wire [7:0] _5387;
    wire _5388;
    wire [7:0] _5397;
    wire [15:0] _5398;
    wire _5242;
    wire [15:0] _5245;
    wire _5489;
    wire [15:0] _5491;
    wire [15:0] _5487;
    wire [15:0] _5492;
    wire [15:0] _236;
    reg [15:0] _597;
    wire _5508;
    wire _5504;
    wire _5502;
    wire _5503;
    wire _5505;
    wire _5500;
    wire _5506;
    wire _5510;
    wire _5512;
    wire _237;
    reg _5240;
    wire [15:0] _5246;
    reg [15:0] _5486;
    wire _5516;
    wire _5514;
    wire _5519;
    wire _5233;
    reg _5236;
    wire _5232;
    wire _5237;
    wire _5520;
    wire [1:0] _5228;
    wire _5230;
    wire _5231;
    wire _5522;
    wire _238;
    reg _1959;
    wire [15:0] _5525;
    wire [15:0] _5526;
    wire [15:0] _5527;
    wire [15:0] _5529;
    wire [15:0] _239;
    reg [15:0] g_sr;
    wire [14:0] _5523;
    wire [15:0] _5524;
    wire [15:0] _5531;
    wire [15:0] _5532;
    wire _5534;
    wire _5530;
    wire _5535;
    wire _5537;
    wire _5538;
    wire _5539;
    wire _5540;
    wire _5542;
    wire _5544;
    wire _240;
    reg _1172;
    wire [2:0] _242;
    wire [1:0] _1953;
    wire _1955;
    wire _1956;
    wire _1960;
    wire [15:0] _244;
    wire [15:0] _246;
    wire [15:0] _5577;
    wire [15:0] _5578;
    wire [15:0] _5579;
    wire _5581;
    wire _5552;
    wire _5553;
    wire _5555;
    wire _5556;
    wire _5557;
    wire _5558;
    wire _5560;
    wire _247;
    reg g_crc_bad;
    wire _5554;
    wire _5571;
    wire _5570;
    wire _5572;
    wire _5573;
    wire _5574;
    wire _5575;
    wire _5576;
    wire _5564;
    wire _5562;
    wire _5561;
    wire _5563;
    wire _5565;
    wire _248;
    reg g_resid_chk;
    wire _5582;
    wire _5584;
    wire _5586;
    wire _249;
    reg _1169;
    wire _5590;
    wire _5588;
    wire _5591;
    wire _5593;
    wire _5595;
    wire _250;
    reg _1185;
    wire [15:0] _5602;
    wire [15:0] _5603;
    wire _5605;
    wire _5596;
    wire _5606;
    wire _5608;
    wire _5609;
    wire _5610;
    wire _5611;
    wire _5613;
    wire _5615;
    wire _251;
    reg _1182;
    wire [15:0] _253;
    wire [15:0] _255;
    wire [15:0] _5648;
    wire [15:0] _5649;
    wire [15:0] _5650;
    wire _5652;
    wire _5623;
    wire _5624;
    wire _5626;
    wire _5627;
    wire _5628;
    wire _5629;
    wire _5631;
    wire _256;
    reg g_crc_bad_0;
    wire _5625;
    wire _5642;
    wire _5641;
    wire _5643;
    wire _5644;
    wire _5645;
    wire _5646;
    wire _5647;
    wire _5635;
    wire _5633;
    wire _5632;
    wire _5634;
    wire _5636;
    wire _257;
    reg g_resid_chk_0;
    wire _5653;
    wire _5655;
    wire _5657;
    wire _258;
    reg _1179;
    wire [6:0] _260;
    wire [6:0] _1951;
    wire _1952;
    wire _1947;
    wire _1945;
    wire _1943;
    wire _1941;
    wire _1939;
    wire _1937;
    wire _1935;
    wire _5672;
    wire _5670;
    wire _5673;
    wire _5674;
    wire [7:0] _5721;
    wire [7:0] _5723;
    wire [7:0] _261;
    reg [7:0] _1933;
    wire _1934;
    wire _1936;
    wire _1938;
    wire _1940;
    wire _1942;
    wire _1944;
    wire _1946;
    wire _1948;
    wire _5664;
    wire _5663;
    wire _5665;
    wire _5660;
    wire _5659;
    wire _5661;
    wire _5666;
    wire _5667;
    wire _5668;
    wire _5725;
    wire _262;
    reg _1930;
    wire _1949;
    wire _1926;
    wire _1924;
    wire _1922;
    wire _1920;
    wire _1918;
    wire _1916;
    wire _1914;
    wire _1913;
    wire _1915;
    wire _1917;
    wire _1919;
    wire _1921;
    wire _1923;
    wire _1925;
    wire _1927;
    wire _264;
    wire f_flag6;
    wire [5:0] _5763;
    wire [5:0] _5761;
    wire [5:0] _5764;
    wire [5:0] _5757;
    wire [5:0] _5758;
    wire _5753;
    wire _5747;
    wire _5748;
    wire _5736;
    wire _5735;
    wire _5737;
    wire _5730;
    wire _5731;
    wire _5738;
    wire _5727;
    wire _5726;
    wire _5728;
    wire _5729;
    wire _5740;
    wire _265;
    reg _5734;
    wire _5749;
    wire _5746;
    wire _5750;
    wire _5743;
    wire _5744;
    wire _5495;
    wire _5493;
    wire _5494;
    wire _5496;
    reg _5499;
    wire _5741;
    wire _5742;
    wire _5745;
    wire _5751;
    wire _266;
    wire _5754;
    wire _5752;
    wire _5755;
    wire [5:0] _5766;
    reg [5:0] _5769;
    wire [5:0] f_rx_rc;
    wire _4038;
    wire _4055;
    wire _269;
    wire _4056;
    wire _4041;
    wire _4039;
    wire _5776;
    wire _5772;
    wire _5770;
    wire _5771;
    wire _5773;
    wire _5777;
    wire f_rx_push;
    wire _4040;
    wire _4042;
    wire _5759;
    wire [5:0] _5765;
    wire [5:0] _5778;
    reg [5:0] _5781;
    wire [5:0] f_rx_used;
    wire _1271;
    wire _1910;
    wire [6:0] _5801;
    wire [7:0] _5802;
    wire [3:0] _5797;
    wire [7:0] _5798;
    wire [5:0] _5794;
    wire [7:0] _5795;
    wire [6:0] _5791;
    wire [7:0] _5792;
    wire [1:0] _4303;
    wire _4301;
    wire [1:0] _4304;
    reg [7:0] _5800;
    wire [7:0] _5803;
    wire _5789;
    wire _5788;
    wire _5787;
    wire _5786;
    wire _5785;
    wire _5784;
    wire _5783;
    wire _5782;
    wire [7:0] _5790;
    wire [7:0] _5312;
    reg [7:0] _5804;
    wire [7:0] _5805;
    wire [7:0] _272;
    reg [7:0] f_tx_sr;
    wire _1906;
    wire [7:0] _274;
    wire [7:0] _5818;
    wire [7:0] _276;
    wire _278;
    wire [7:0] _5819;
    wire [7:0] _5816;
    wire [1:0] _5812;
    wire [1:0] _5811;
    wire [1:0] _5813;
    wire [1:0] _5809;
    wire [1:0] _5808;
    wire [1:0] _5807;
    wire [1:0] _5806;
    reg [1:0] _5810;
    wire [1:0] _5814;
    reg [7:0] _5820;
    wire [7:0] _5821;
    wire [7:0] _279;
    reg [7:0] _600;
    wire _1902;
    wire f_tx_head_mark;
    wire _5828;
    wire _5830;
    wire _5825;
    wire _5823;
    wire _5826;
    wire _5827;
    wire _5831;
    wire _280;
    reg f_tx_last;
    wire _1894;
    wire _1893;
    wire _1895;
    wire _1899;
    wire _1900;
    wire [3:0] _1891;
    reg _1961;
    wire _1962;
    wire _4671;
    wire _4673;
    wire _4675;
    wire _4677;
    wire [5:0] _4692;
    wire [5:0] _5832;
    wire [5:0] _281;
    reg [5:0] f_pf_loc;
    wire [7:0] _5894;
    wire [7:0] _5892;
    wire [7:0] _5895;
    wire [7:0] _5896;
    wire [7:0] _5898;
    wire [7:0] _5905;
    wire [127:0] _5991;
    reg [127:0] _6006;
    wire [127:0] _282;
    wire [7:0] _617;
    reg [11:0] _5890;
    wire [11:0] _5887;
    wire [11:0] _6007;
    wire [11:0] _6008;
    wire [11:0] _283;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5888;
    wire [11:0] _5881;
    wire [11:0] _6009;
    wire [11:0] _6010;
    wire [11:0] _284;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5882;
    wire _5200;
    wire [11:0] _286;
    wire [12:0] _3152;
    wire _3155;
    wire _3156;
    wire _6014;
    wire _6015;
    wire _287;
    reg _610;
    wire _6021;
    wire _6022;
    wire _289;
    wire _6016;
    wire _290;
    reg _6013;
    wire _6018;
    wire _5999;
    wire _6000;
    wire _5996;
    wire _5997;
    wire _5998;
    wire _6001;
    wire f_pkt_gh;
    wire _6019;
    wire _6023;
    wire _6025;
    wire _6027;
    wire _6029;
    wire _291;
    reg _5861;
    wire _6030;
    wire _292;
    wire _3157;
    wire _3158;
    wire _5198;
    wire _294;
    wire _5199;
    wire _5201;
    wire [11:0] _6031;
    wire [11:0] _295;
    reg [11:0] _5877;
    wire [11:0] _5883;
    wire [11:0] _5889;
    wire [11:0] _5891;
    wire [3:0] _6032;
    wire [3:0] _296;
    reg [3:0] _616;
    reg [7:0] _633;
    wire _5854;
    wire _5855;
    wire _3249;
    wire _3250;
    wire [12:0] _3244;
    wire [11:0] _298;
    wire [12:0] _3243;
    wire [12:0] f_pkt_addr1;
    wire _3246;
    wire _3247;
    wire [11:0] _300;
    wire [11:0] _6045;
    wire [11:0] _6046;
    wire [11:0] _6043;
    wire _6041;
    wire [11:0] _6044;
    wire _3238;
    wire f_pkt_wr1;
    wire _6034;
    wire _6036;
    wire _6038;
    wire _301;
    reg f_pkt_wv1;
    wire _3214;
    wire _3240;
    wire _3209;
    wire f_pkt_push1;
    wire _3241;
    wire f_pkt_acc1;
    wire [11:0] _6047;
    wire [11:0] _6049;
    wire [11:0] _302;
    reg [11:0] _603;
    wire _3242;
    wire _3248;
    wire _3251;
    wire _5851;
    wire _5846;
    wire _3110;
    wire _6057;
    wire _6059;
    wire _303;
    reg _5840;
    wire _5836;
    wire _5837;
    wire _5841;
    wire _5842;
    wire _5847;
    wire _5852;
    wire f_pkt_tx_req1;
    wire _5873;
    wire _6083;
    wire [6:0] _529;
    wire _6063;
    wire [6:0] _305;
    wire _6061;
    wire _6064;
    wire [6:0] _6066;
    wire [6:0] _6067;
    wire [6:0] _306;
    reg [6:0] _531;
    wire [12:0] _3154;
    wire _3273;
    wire _3274;
    wire [12:0] _3268;
    wire [11:0] _308;
    wire [12:0] _3267;
    wire [12:0] f_pkt_addr0;
    wire _3270;
    wire _3271;
    wire [11:0] _310;
    wire [11:0] _6073;
    wire [11:0] _6070;
    wire _6068;
    wire [11:0] _6071;
    wire [11:0] _6074;
    wire [11:0] _6076;
    wire [11:0] _311;
    reg [11:0] _606;
    wire _3266;
    wire _3272;
    wire _3275;
    wire [1:0] _6079;
    wire [1:0] _6081;
    wire [1:0] _312;
    reg [1:0] _3236;
    wire _3262;
    wire _3232;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _3260;
    wire _3264;
    wire _3255;
    wire f_pkt_push0;
    wire _3265;
    wire f_pkt_acc0;
    wire _6085;
    wire _6087;
    wire _313;
    reg f_pkt_wv0;
    wire _5030;
    wire _5031;
    wire _5870;
    wire _5871;
    wire _5872;
    wire f_pkt_g1;
    wire _6088;
    wire _6090;
    wire _6092;
    wire _314;
    reg _5850;
    wire [7:0] _6096;
    wire [7:0] _315;
    reg [7:0] _6095;
    wire [7:0] _316;
    wire _4969;
    wire _4970;
    reg [8:0] _4971;
    wire _4963;
    wire _4964;
    reg [8:0] _4965;
    wire _4957;
    wire _4958;
    reg [8:0] _4959;
    wire _4951;
    wire _4952;
    reg [8:0] _4953;
    wire _4945;
    wire _4946;
    reg [8:0] _4947;
    wire _4939;
    wire _4940;
    reg [8:0] _4941;
    wire _4933;
    wire _4934;
    reg [8:0] _4935;
    wire _4927;
    wire _4928;
    reg [8:0] _4929;
    wire _4921;
    wire _4922;
    reg [8:0] _4923;
    wire _4915;
    wire _4916;
    reg [8:0] _4917;
    wire _4909;
    wire _4910;
    reg [8:0] _4911;
    wire _4903;
    wire _4904;
    reg [8:0] _4905;
    wire _4897;
    wire _4898;
    reg [8:0] _4899;
    wire _4891;
    wire _4892;
    reg [8:0] _4893;
    wire _4885;
    wire _4886;
    reg [8:0] _4887;
    wire _4879;
    wire _4880;
    reg [8:0] _4881;
    wire _4873;
    wire _4874;
    reg [8:0] _4875;
    wire _4867;
    wire _4868;
    reg [8:0] _4869;
    wire _4861;
    wire _4862;
    reg [8:0] _4863;
    wire _4855;
    wire _4856;
    reg [8:0] _4857;
    wire _4849;
    wire _4850;
    reg [8:0] _4851;
    wire _4843;
    wire _4844;
    reg [8:0] _4845;
    wire _4837;
    wire _4838;
    reg [8:0] _4839;
    wire _4831;
    wire _4832;
    reg [8:0] _4833;
    wire _4825;
    wire _4826;
    reg [8:0] _4827;
    wire _4819;
    wire _4820;
    reg [8:0] _4821;
    wire _4813;
    wire _4814;
    reg [8:0] _4815;
    wire _4807;
    wire _4808;
    reg [8:0] _4809;
    wire _4801;
    wire _4802;
    reg [8:0] _4803;
    wire _4795;
    wire _4796;
    reg [8:0] _4797;
    wire _4789;
    wire _4790;
    reg [8:0] _4791;
    wire [4:0] _6098;
    wire [4:0] _6099;
    wire [4:0] _317;
    reg [4:0] _4781;
    wire _4783;
    wire _4784;
    wire _6106;
    wire [7:0] _6107;
    wire [7:0] _6105;
    wire [7:0] _6108;
    wire [7:0] _318;
    reg [7:0] _6104;
    wire [7:0] _6183;
    wire [7:0] _6116;
    wire [7:0] _6114;
    wire [7:0] _6117;
    wire [7:0] _6118;
    wire [7:0] _319;
    reg [7:0] _6113;
    wire _5302;
    wire [7:0] _5304;
    wire _5300;
    wire [7:0] _5301;
    wire [7:0] _5305;
    wire [1:0] _5295;
    wire [7:0] _5297;
    wire [1:0] _5293;
    wire [7:0] _5294;
    wire [7:0] _5298;
    wire [2:0] _5288;
    wire [7:0] _5290;
    wire [2:0] _5286;
    wire [7:0] _5287;
    wire [7:0] _5291;
    wire [3:0] _5281;
    wire [7:0] _5283;
    wire [3:0] _5279;
    wire [7:0] _5280;
    wire [7:0] _5284;
    wire [4:0] _5274;
    wire [7:0] _5276;
    wire [4:0] _5272;
    wire [7:0] _5273;
    wire [7:0] _5277;
    wire [5:0] _5267;
    wire [7:0] _5269;
    wire [5:0] _5265;
    wire [7:0] _5266;
    wire [7:0] _5270;
    wire [6:0] _5260;
    wire [7:0] _5262;
    wire [6:0] _5258;
    wire [7:0] _5259;
    wire [7:0] _5263;
    wire _6122;
    wire _6124;
    wire _6120;
    wire _6126;
    wire _6127;
    wire _320;
    reg f_rx_msb;
    wire [7:0] _5256;
    wire [2:0] _5251;
    wire [2:0] _5252;
    reg [7:0] _5306;
    wire [3:0] _6145;
    wire [3:0] _6144;
    wire [7:0] _6146;
    wire [1:0] _6142;
    wire [5:0] _6141;
    wire [7:0] _6143;
    wire _6139;
    wire [6:0] _6138;
    wire [7:0] _6140;
    reg [7:0] _6147;
    wire [3:0] _6135;
    wire [3:0] _6134;
    wire [7:0] _6136;
    wire [5:0] _6132;
    wire [1:0] _6131;
    wire [7:0] _6133;
    wire [6:0] _6129;
    reg [7:0] _5719;
    wire [3:0] _5702;
    wire [7:0] _5703;
    wire [5:0] _5698;
    wire [7:0] _5699;
    wire [6:0] _5694;
    wire [7:0] _5695;
    wire _322;
    wire [1:0] _5689;
    wire [3:0] _5690;
    wire [7:0] _5691;
    wire [7:0] _5692;
    wire _5688;
    wire [7:0] _5696;
    wire _5687;
    wire [7:0] _5700;
    wire _5686;
    wire [7:0] _5704;
    wire [7:0] _5720;
    wire _6128;
    wire [7:0] _6130;
    reg [7:0] _6137;
    reg [7:0] _6148;
    wire [7:0] _6149;
    wire [7:0] _323;
    reg [7:0] f_rx_sr;
    wire [7:0] _5307;
    reg [7:0] f_eng_d;
    wire _6115;
    wire _6178;
    wire _6109;
    wire _6110;
    wire _6176;
    wire [3:0] _6165;
    wire [1:0] _5712;
    wire [4:0] _325;
    wire [2:0] _5709;
    wire [2:0] _5685;
    wire _5710;
    wire [1:0] _5713;
    wire [4:0] _5683;
    wire [4:0] _5682;
    wire [4:0] _5681;
    wire [4:0] _5680;
    wire [4:0] _5679;
    wire [4:0] _5678;
    wire [4:0] _5677;
    wire [39:0] _327;
    wire [4:0] _5676;
    reg [4:0] _5684;
    wire [1:0] _5705;
    wire _5707;
    wire _5708;
    wire [1:0] _5714;
    reg [4:0] _6162;
    wire [4:0] _6157;
    wire [4:0] _6163;
    wire _6164;
    wire [3:0] _6167;
    wire _6153;
    wire [3:0] _6155;
    wire _6151;
    wire [3:0] _6168;
    wire _6150;
    wire [3:0] _6169;
    wire [3:0] _6170;
    wire [3:0] _328;
    reg [3:0] f_rx_n;
    wire _2587;
    wire _2588;
    wire [2:0] _2578;
    wire [2:0] _2577;
    wire [2:0] _2576;
    wire [2:0] _2575;
    reg [2:0] f_w_rx_pin;
    wire _2580;
    wire _2574;
    wire f_partial;
    wire _2582;
    wire _2589;
    wire [1:0] _2567;
    wire [1:0] _2566;
    wire [1:0] _2565;
    wire [1:0] _2564;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2572;
    wire _2573;
    wire _2590;
    reg f_eng_push;
    wire _2599;
    wire _2596;
    wire _2597;
    wire _2595;
    wire _2598;
    wire _2600;
    wire _6179;
    wire _330;
    reg _6173;
    wire _331;
    wire _6174;
    wire _332;
    wire _6181;
    wire _333;
    reg f_eng_wait;
    wire [7:0] _6182;
    wire [7:0] _6184;
    wire [7:0] _6185;
    wire [7:0] _334;
    wire [7:0] _335;
    wire [8:0] _4770;
    wire [7:0] _337;
    wire _339;
    wire [8:0] _4769;
    wire [8:0] _4771;
    reg [8:0] _4785;
    wire [4:0] _6191;
    wire _6188;
    wire _3094;
    wire _3095;
    wire _3096;
    wire _3097;
    wire _3087;
    wire _3088;
    wire _3089;
    wire _3090;
    wire _3098;
    wire _3048;
    wire [1:0] _3042;
    wire [1:0] _3041;
    wire [1:0] _3043;
    wire [1:0] _3039;
    wire [1:0] _3038;
    wire [1:0] _3037;
    wire [1:0] _3036;
    reg [1:0] _3040;
    wire [1:0] f_a_tx_op;
    wire _3046;
    wire _3049;
    wire _6186;
    wire _6187;
    wire _340;
    wire _6189;
    wire [4:0] _6192;
    wire [4:0] _341;
    reg [4:0] _4768;
    reg [8:0] _4972;
    wire [7:0] _4973;
    wire _5054;
    wire _5055;
    wire [7:0] _5056;
    wire _342;
    wire _3071;
    wire _3069;
    wire _3070;
    wire _3072;
    wire [7:0] _5058;
    wire [6:0] _6199;
    wire [7:0] _6200;
    wire [6:0] _6197;
    wire [7:0] _6198;
    wire [7:0] _6201;
    wire [7:0] _6202;
    wire [7:0] _6203;
    wire [7:0] _6204;
    wire [7:0] _6205;
    wire [7:0] _6193;
    wire [7:0] _6194;
    wire [7:0] _6195;
    wire [7:0] _6196;
    wire [7:0] _6206;
    wire [7:0] _343;
    reg [7:0] g_byte;
    wire [7:0] _5059;
    wire _5060;
    wire [7:0] _5068;
    wire _345;
    wire [7:0] _5069;
    wire _5070;
    wire [2:0] _6214;
    wire [2:0] _6215;
    wire [2:0] _6216;
    wire [2:0] _6217;
    wire [2:0] _6218;
    wire [2:0] _6208;
    wire [2:0] _6209;
    wire [2:0] _6210;
    wire [2:0] _6211;
    wire [2:0] _6212;
    wire [2:0] _6219;
    wire [2:0] _6221;
    wire [2:0] _346;
    reg [2:0] g_bitpos;
    reg _5078;
    wire _348;
    wire [31:0] _350;
    wire [30:0] _6274;
    wire [31:0] _6276;
    wire _6267;
    wire _6268;
    wire [31:0] _6270;
    wire [30:0] _6264;
    wire [31:0] _6266;
    wire [31:0] _6271;
    wire [5:0] _352;
    wire [5:0] _6260;
    wire _6261;
    wire _6262;
    wire [9:0] _6255;
    wire _6257;
    wire _6258;
    wire _354;
    wire _6254;
    wire _6259;
    wire _6263;
    wire [31:0] _6272;
    wire [31:0] _6273;
    wire [5:0] _356;
    wire [5:0] _6231;
    wire [5:0] _6232;
    wire [5:0] _6233;
    wire [5:0] _6234;
    wire [5:0] _6225;
    wire [5:0] _6226;
    wire [5:0] _6227;
    wire [5:0] _6228;
    wire [5:0] _6229;
    wire [5:0] _6235;
    wire [5:0] _6236;
    wire [5:0] _6238;
    wire [5:0] _357;
    reg [5:0] g_left;
    wire _1362;
    wire _1363;
    wire _5549;
    wire _5548;
    wire _5550;
    wire _5551;
    wire [31:0] _6277;
    wire _1304;
    wire [31:0] _6278;
    wire [31:0] _6279;
    wire [31:0] _359;
    wire _6245;
    wire _6246;
    wire [31:0] _6248;
    wire [30:0] _6242;
    wire [31:0] _6244;
    wire [31:0] _6249;
    wire [30:0] _6239;
    wire [31:0] _6241;
    wire [31:0] _6250;
    wire [31:0] _6251;
    wire [31:0] _6252;
    wire [31:0] _6253;
    wire [31:0] _6280;
    wire [31:0] _6281;
    wire [31:0] _6283;
    wire [31:0] _360;
    reg [31:0] g_crc;
    wire _5049;
    wire _5050;
    wire _5079;
    wire _5080;
    wire _6284;
    wire _6285;
    wire _6287;
    wire _6289;
    wire _361;
    reg g_last;
    wire _1155;
    wire _1152;
    wire _1156;
    wire _6291;
    wire _6292;
    wire _6293;
    wire _6295;
    wire _362;
    reg g_prev;
    wire _1149;
    wire _6296;
    wire _6297;
    wire _363;
    reg _1145;
    wire _1141;
    wire _6299;
    wire _6301;
    wire _6303;
    wire _364;
    reg _1139;
    wire _1135;
    wire _1136;
    wire _1140;
    wire _1142;
    wire _1146;
    wire _1134;
    wire _1150;
    wire _1157;
    wire _1158;
    wire _1159;
    wire [15:0] _6314;
    wire [15:0] _6305;
    wire [15:0] _6306;
    wire [15:0] _6307;
    wire [15:0] _6308;
    wire [15:0] _6309;
    wire [15:0] _6315;
    wire [15:0] _6317;
    wire [15:0] _365;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1357;
    wire _1364;
    wire [2:0] _6334;
    wire [2:0] _6335;
    wire [2:0] _6353;
    wire [2:0] _6355;
    wire [2:0] _366;
    reg [2:0] g_run;
    wire _1131;
    wire [1:0] _368;
    wire _1126;
    wire _1127;
    wire _1132;
    wire _3063;
    wire _3064;
    wire _3067;
    wire _1098;
    wire _1097;
    wire _1096;
    wire _1095;
    wire _1094;
    wire _1093;
    wire _1092;
    wire _1091;
    wire [2:0] _370;
    reg f_samp1;
    wire _1088;
    wire _1089;
    reg _1085;
    wire _1086;
    wire _1078;
    wire _1077;
    wire _1076;
    wire _1075;
    wire _1074;
    wire _1073;
    wire _1072;
    wire _1071;
    wire [2:0] _372;
    reg _1079;
    reg _1082;
    wire _1087;
    wire _374;
    wire _1090;
    wire _1100;
    wire _1352;
    wire _1046;
    wire _1047;
    wire _1349;
    wire _1348;
    wire _1350;
    wire _1353;
    wire _1354;
    wire _1355;
    wire _1346;
    wire _1345;
    wire _1347;
    wire _1356;
    wire _3091;
    wire _3093;
    wire _6356;
    wire _6357;
    wire _6358;
    wire _6362;
    wire _6040;
    wire _6364;
    wire _6053;
    wire _6051;
    wire _6054;
    wire _6055;
    wire _6366;
    wire _375;
    reg _5845;
    wire _6368;
    wire _376;
    wire _1341;
    wire _378;
    wire _1342;
    wire _1343;
    wire _1344;
    wire _5108;
    wire _5107;
    wire _5109;
    wire _5110;
    wire _5112;
    wire [15:0] _6379;
    wire [15:0] _6381;
    wire [15:0] _379;
    reg [15:0] g_ph;
    wire _1042;
    wire _972;
    wire _971;
    wire _970;
    wire _969;
    wire _968;
    wire _967;
    wire _966;
    wire _965;
    reg _973;
    reg _976;
    wire _977;
    wire _996;
    wire _997;
    wire _1045;
    wire [17:0] _1036;
    wire _1034;
    wire _1035;
    wire [18:0] _1037;
    wire [17:0] _1032;
    wire [14:0] _1023;
    wire [15:0] _1024;
    reg [15:0] _1027;
    wire [18:0] _1029;
    wire _1030;
    wire _1031;
    wire [18:0] _1033;
    wire _1038;
    wire _6382;
    wire _6383;
    wire _6388;
    wire _6390;
    wire _380;
    reg g_hoff;
    wire _979;
    wire [16:0] _995;
    wire [18:0] _1001;
    wire _1002;
    wire _1003;
    wire [18:0] _1005;
    wire [17:0] _960;
    wire [18:0] _953;
    wire [15:0] _382;
    wire [14:0] _949;
    wire [18:0] _951;
    wire [18:0] _954;
    reg [18:0] _957;
    wire _958;
    wire _959;
    wire [18:0] _961;
    wire _1006;
    wire _1020;
    wire _945;
    wire _946;
    wire _943;
    wire _947;
    wire _1021;
    wire _1039;
    wire _1041;
    wire _1067;
    wire _939;
    wire _940;
    wire _937;
    wire _941;
    wire _934;
    reg _931;
    wire _924;
    wire _923;
    wire _922;
    wire _921;
    wire _920;
    wire _919;
    wire _918;
    wire _917;
    wire [2:0] _384;
    reg _925;
    reg _928;
    wire _932;
    wire _933;
    wire _935;
    wire _942;
    wire _1070;
    wire _915;
    wire _916;
    wire _1101;
    wire [1:0] _386;
    wire _1109;
    wire _1110;
    wire _388;
    wire _1106;
    wire _390;
    wire _1103;
    wire _1104;
    wire _1105;
    wire _1107;
    wire _1111;
    wire _1112;
    wire _1117;
    wire [1:0] _6400;
    wire [1:0] _6452;
    wire _1339;
    wire [1:0] _6454;
    wire _6223;
    wire [1:0] _6461;
    wire _908;
    wire [1:0] _6468;
    wire _905;
    wire _906;
    wire [1:0] _6470;
    wire [1:0] _391;
    reg [1:0] g_mode;
    wire _913;
    wire _914;
    wire _1102;
    wire _1305;
    wire _1319;
    wire _1328;
    wire g_rx_push;
    reg g_push_r;
    wire _1382;
    wire _1385;
    wire _6100;
    wire _6101;
    wire _6472;
    wire _6475;
    wire _392;
    reg _1303;
    wire _1388;
    wire _1387;
    wire _1389;
    wire _1267;
    wire _1268;
    wire _1261;
    wire [2:0] _1255;
    wire _1250;
    wire g_tx_bit_0;
    wire _1251;
    wire _1252;
    wire _1253;
    wire [2:0] _1256;
    wire _1258;
    wire _1259;
    wire _1224;
    wire _1260;
    wire _1262;
    reg _1265;
    wire _1217;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1266;
    wire _1269;
    wire _5774;
    wire _394;
    wire _5775;
    wire _395;
    wire _4776;
    wire _4778;
    wire _6476;
    wire [5:0] _6482;
    reg [5:0] _6485;
    wire [5:0] _396;
    wire f_tx_empty;
    wire _3058;
    wire _3059;
    wire _3061;
    wire [7:0] _4976;
    wire [6:0] _6492;
    wire [7:0] _6493;
    wire [6:0] _6490;
    wire [7:0] _6491;
    wire [7:0] _6494;
    wire [7:0] _6495;
    wire [7:0] _6496;
    wire [7:0] _6497;
    wire [7:0] _6498;
    wire [7:0] _6486;
    wire [7:0] _6487;
    wire [7:0] _6488;
    wire [7:0] _6489;
    wire [7:0] _6499;
    wire [7:0] _397;
    reg [7:0] g_byte_0;
    wire _3055;
    wire _3052;
    wire _3053;
    wire _3056;
    wire [7:0] _4977;
    wire _4978;
    wire [7:0] _4986;
    wire _399;
    wire [7:0] _4987;
    wire _4988;
    wire [2:0] _6507;
    wire [5:0] _1208;
    wire _1209;
    wire _1210;
    wire [9:0] _1204;
    wire _1206;
    wire _1207;
    wire _1211;
    wire _1212;
    wire [2:0] _6508;
    wire [2:0] _6509;
    wire [2:0] _6510;
    wire [2:0] _6511;
    wire [2:0] _6501;
    wire [2:0] _6502;
    wire [2:0] _6503;
    wire [2:0] _6504;
    wire [2:0] _6505;
    wire [2:0] _6512;
    wire [2:0] _6514;
    wire [2:0] _400;
    reg [2:0] g_bitpos_0;
    reg _4996;
    wire _402;
    wire [31:0] _404;
    wire [30:0] _6567;
    wire [31:0] _6569;
    wire _6560;
    wire _6561;
    wire [31:0] _6563;
    wire [30:0] _6557;
    wire [31:0] _6559;
    wire [31:0] _6564;
    wire [5:0] _6553;
    wire _6554;
    wire _6555;
    wire [9:0] _6548;
    wire _6550;
    wire _6551;
    wire _6547;
    wire _6552;
    wire _6556;
    wire [31:0] _6565;
    wire [31:0] _6566;
    wire [5:0] _406;
    wire [5:0] _6524;
    wire [5:0] _6525;
    wire [5:0] _6526;
    wire [5:0] _6527;
    wire [5:0] _6518;
    wire [5:0] _6519;
    wire [5:0] _6520;
    wire [5:0] _6521;
    wire [5:0] _6522;
    wire [5:0] _6528;
    wire [5:0] _6529;
    wire [5:0] _6531;
    wire [5:0] _407;
    reg [5:0] g_left_0;
    wire _1246;
    wire _1247;
    wire _5620;
    wire _5619;
    wire _5621;
    wire _5622;
    wire [31:0] _6570;
    wire [31:0] _6571;
    wire [31:0] _6572;
    wire [31:0] _409;
    wire _6538;
    wire _6539;
    wire [31:0] _6541;
    wire [30:0] _6535;
    wire [31:0] _6537;
    wire [31:0] _6542;
    wire [30:0] _6532;
    wire [31:0] _6534;
    wire [31:0] _6543;
    wire [31:0] _6544;
    wire [31:0] _6545;
    wire [31:0] _6546;
    wire [31:0] _6573;
    wire [31:0] _6574;
    wire [31:0] _6576;
    wire [31:0] _410;
    reg [31:0] g_crc_0;
    wire _4759;
    wire _4760;
    wire [7:0] _6592;
    wire [7:0] _6593;
    wire [7:0] _411;
    reg [7:0] g_lim_0;
    wire [15:0] _1200;
    wire [15:0] _413;
    wire [14:0] _5600;
    wire [15:0] _5601;
    wire [15:0] _6594;
    wire [15:0] _6595;
    wire [15:0] _6596;
    wire [15:0] _6598;
    wire [15:0] _414;
    reg [15:0] g_sr_0;
    wire [3:0] _6584;
    wire [3:0] _416;
    wire _6585;
    wire [3:0] _6586;
    wire [7:0] _6588;
    wire [5:0] _418;
    wire [7:0] _6582;
    wire [7:0] _6589;
    wire [15:0] _6590;
    wire _6591;
    wire _6619;
    wire [5:0] _420;
    wire [5:0] _6605;
    wire _6606;
    wire [9:0] _6601;
    wire _6603;
    wire _422;
    wire _6599;
    wire _424;
    wire _6600;
    wire _6604;
    wire _6607;
    wire _6609;
    wire _6610;
    wire _6611;
    wire _6612;
    wire _6613;
    wire _6615;
    wire _6617;
    wire _425;
    reg g_len_cap_0;
    wire _6620;
    wire _6622;
    wire _426;
    reg g_len_known_0;
    wire [15:0] _1201;
    wire [15:0] _6650;
    wire _1189;
    wire _1203;
    wire [15:0] _6651;
    wire _1188;
    wire [15:0] _6652;
    wire _6625;
    wire _6623;
    wire _6624;
    wire _6626;
    wire _6628;
    wire _427;
    reg g_last_0;
    wire _892;
    wire _889;
    wire _893;
    wire _6630;
    wire _6631;
    wire _6632;
    wire _6634;
    wire _428;
    reg g_prev_0;
    wire _886;
    wire _6635;
    wire _6636;
    wire _429;
    reg _882;
    wire _878;
    wire _6638;
    wire _6640;
    wire _6642;
    wire _430;
    reg _876;
    wire _872;
    wire _873;
    wire _877;
    wire _879;
    wire _883;
    wire _871;
    wire _887;
    wire _894;
    wire _895;
    wire _896;
    wire [15:0] _6653;
    wire [15:0] _6644;
    wire [15:0] _6645;
    wire [15:0] _6646;
    wire [15:0] _6647;
    wire [15:0] _6648;
    wire [15:0] _6654;
    wire [15:0] _6656;
    wire [15:0] _431;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _4997;
    wire _4998;
    wire _6662;
    wire _6660;
    wire _6661;
    wire _6663;
    wire [2:0] _6667;
    wire _6658;
    wire [2:0] _6672;
    wire [2:0] _6673;
    wire [2:0] _6674;
    wire [2:0] _6692;
    wire [2:0] _6694;
    wire [2:0] _432;
    reg [2:0] g_run_0;
    wire _868;
    wire [1:0] _434;
    wire _863;
    wire _864;
    wire _869;
    wire _1241;
    wire _1248;
    wire _6708;
    wire _6709;
    wire _6701;
    wire _6698;
    wire _6695;
    wire _6696;
    wire _6699;
    wire _6700;
    wire _6702;
    wire _6710;
    wire _6712;
    wire _6714;
    wire _6716;
    wire _6718;
    wire _435;
    reg f_lane0_out;
    wire _852;
    wire _853;
    wire _846;
    wire _847;
    wire _843;
    wire _437;
    wire _840;
    wire _841;
    wire _842;
    wire _844;
    wire _848;
    wire _849;
    wire _854;
    wire _4354;
    wire _4355;
    wire _4356;
    wire _6721;
    wire _438;
    reg g_ck_slot_0;
    wire _4359;
    wire _440;
    wire _4357;
    wire _4358;
    wire _4360;
    wire _4362;
    wire _4366;
    wire _4367;
    wire f_strobe0;
    wire _6722;
    wire _441;
    wire [6:0] _6736;
    wire [7:0] _6737;
    wire _443;
    wire _445;
    wire _6731;
    wire _6732;
    wire _6733;
    wire _6727;
    wire _6728;
    wire _6729;
    wire _6734;
    wire _6724;
    wire _6725;
    wire _6735;
    wire _446;
    wire [7:0] _6739;
    wire [7:0] _447;
    reg [7:0] f_strobes;
    wire _828;
    wire [2:0] _449;
    reg f_samp0;
    wire _822;
    wire _823;
    reg _819;
    wire _820;
    wire _812;
    wire _811;
    wire _810;
    wire _809;
    wire _808;
    wire _807;
    wire _806;
    wire _805;
    wire [2:0] _451;
    reg _813;
    reg _816;
    wire _821;
    wire _453;
    wire _824;
    wire _837;
    wire _1236;
    wire _780;
    wire _781;
    wire _1233;
    wire _1232;
    wire _1234;
    wire _1237;
    wire _1238;
    wire _1239;
    wire _1230;
    wire _1229;
    wire _1231;
    wire _1240;
    wire _3084;
    wire _3086;
    wire _6740;
    wire _6741;
    wire _6742;
    wire _6746;
    wire _6748;
    wire _6750;
    wire _454;
    reg _5021;
    wire _6752;
    wire _455;
    wire _1225;
    wire _1226;
    wire _1227;
    wire _1228;
    wire _4704;
    wire _4703;
    wire _4705;
    wire _4706;
    wire _4708;
    wire [15:0] _6763;
    wire [15:0] _6765;
    wire [15:0] _456;
    reg [15:0] g_ph_0;
    wire _776;
    wire _706;
    wire _705;
    wire _704;
    wire _703;
    wire _702;
    wire _701;
    wire _700;
    wire [7:0] _458;
    reg [7:0] _698;
    wire _699;
    reg _707;
    reg _710;
    wire _711;
    wire _730;
    wire _731;
    wire _779;
    wire [17:0] _770;
    wire _768;
    wire _769;
    wire [18:0] _771;
    wire [17:0] _766;
    wire [14:0] _757;
    wire [15:0] _758;
    reg [15:0] _761;
    wire gnd;
    wire [18:0] _763;
    wire _764;
    wire _765;
    wire [18:0] _767;
    wire _772;
    wire _6766;
    wire _6767;
    wire _6772;
    wire _6774;
    wire _459;
    reg g_hoff_0;
    wire _713;
    wire [16:0] _729;
    wire [18:0] _735;
    wire _736;
    wire _737;
    wire [18:0] _739;
    wire [17:0] _691;
    wire [18:0] _684;
    wire [15:0] _461;
    wire [14:0] _680;
    wire [18:0] _682;
    wire [18:0] _685;
    reg [18:0] _688;
    wire _689;
    wire _690;
    wire [18:0] _692;
    wire _740;
    wire _754;
    wire _676;
    wire _677;
    wire _674;
    wire _678;
    wire _755;
    wire _773;
    wire _775;
    wire _801;
    wire [1:0] _463;
    wire _670;
    wire _671;
    wire _672;
    wire _665;
    reg _662;
    wire _655;
    wire _654;
    wire _653;
    wire _652;
    wire _651;
    wire _650;
    wire _649;
    wire _648;
    wire [2:0] _465;
    reg _656;
    reg _659;
    wire _663;
    wire _664;
    wire _666;
    wire _673;
    wire _804;
    wire _467;
    wire _646;
    wire _469;
    wire _647;
    wire _838;
    wire _644;
    wire _645;
    wire _839;
    wire [1:0] _6836;
    wire _1223;
    wire [1:0] _6838;
    wire _6516;
    wire [1:0] _6845;
    wire _639;
    wire [1:0] _6852;
    wire _636;
    wire _637;
    wire [1:0] _6854;
    wire [1:0] _470;
    reg [1:0] g_mode_0;
    wire _668;
    wire _3111;
    wire _5008;
    wire _6860;
    wire _5004;
    wire [2:0] _4295;
    wire [2:0] _4294;
    wire [2:0] _4293;
    wire [2:0] _4292;
    reg [2:0] f_w_tx_pin;
    wire _4288;
    wire _4287;
    wire _4286;
    wire _4285;
    reg _4289;
    wire _6855;
    wire _6856;
    wire [2:0] _6858;
    wire [2:0] f_lane_cmd;
    wire _5002;
    wire _5005;
    wire _5006;
    wire _6862;
    wire _472;
    reg _5016;
    wire _474;
    wire _5012;
    wire _476;
    wire _5013;
    wire _5017;
    wire _5018;
    wire _5023;
    wire _5028;
    wire f_pkt_tx_req0;
    wire _5032;
    wire f_pkt_g0;
    wire _6863;
    wire _6865;
    wire _6867;
    wire _478;
    wire f_spec_we;
    wire _6869;
    wire _479;
    reg _3217;
    wire _5010;
    wire _3229;
    wire _481;
    wire _3228;
    wire f_store_we;
    wire [2:0] _6873;
    wire [2:0] _6874;
    wire [2:0] _6876;
    wire [2:0] _6877;
    wire [2:0] _482;
    reg [2:0] f_pf_n;
    wire _3223;
    wire _3224;
    wire _3219;
    wire _3225;
    wire f_fetch_rd;
    wire _3227;
    wire _3231;
    wire _5009;
    wire _5011;
    wire _5835;
    wire _5858;
    wire _5863;
    wire _5864;
    wire _5865;
    wire _5866;
    wire _5869;
    wire _6871;
    wire _6879;
    wire _6880;
    wire _483;
    reg f_pf_infl;
    wire _6884;
    wire [127:0] _6885;
    wire [127:0] _484;
    reg [127:0] f_shadow0;
    wire [63:0] _1559;
    wire [2:0] _4529;
    wire [2:0] _4528;
    wire [2:0] _4530;
    wire [2:0] _4526;
    wire [2:0] _4525;
    wire [2:0] _4524;
    wire [2:0] _4523;
    reg [2:0] _4527;
    wire [2:0] f_a_rst;
    wire _6886;
    wire _6887;
    wire [15:0] _6903;
    wire [15:0] _6905;
    wire [15:0] _485;
    reg [15:0] _1511;
    wire [1:0] _2069;
    reg [15:0] _2070;
    wire _2072;
    wire _2163;
    wire [1:0] _1494;
    wire [3:0] _1495;
    wire [7:0] _1496;
    wire [111:0] _2037;
    wire [7:0] f_chgmask3;
    wire [111:0] _2031;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6911;
    wire [7:0] _6912;
    wire [7:0] _6913;
    wire [7:0] f_watch;
    wire [7:0] _6908;
    wire [7:0] _6909;
    wire [7:0] _6914;
    wire _487;
    wire _6906;
    wire [7:0] _6915;
    reg [7:0] _6918;
    wire [7:0] f_kept;
    wire [7:0] _1497;
    reg [7:0] _563;
    wire [7:0] f_chg_now;
    wire _6920;
    wire [7:0] _6922;
    wire _6919;
    wire [7:0] _6923;
    wire [7:0] _6925;
    wire [7:0] _489;
    reg [7:0] f_changed;
    wire [7:0] _1493;
    wire [7:0] f_changed_all;
    wire [7:0] _2063;
    wire _2065;
    wire _2066;
    wire [7:0] f_chgmask1;
    wire _2062;
    wire _2067;
    wire [7:0] _2056;
    wire [7:0] _2054;
    wire [7:0] _491;
    reg [7:0] _557;
    reg [7:0] f_pins_s;
    wire [7:0] _2055;
    wire [7:0] _2057;
    wire _2059;
    wire [111:0] _2025;
    wire f_valid1;
    wire _2060;
    wire _2068;
    wire _2164;
    wire _2174;
    wire _2213;
    wire _2214;
    wire _2218;
    wire f_fire1;
    wire [1:0] _2561;
    wire [1:0] f_winner;
    reg [5:0] _6935;
    wire _6936;
    wire _6937;
    wire [5:0] _6938;
    wire [5:0] _493;
    wire [5:0] _6929;
    wire [5:0] _494;
    reg [5:0] _6928;
    wire [1:0] f_policy;
    wire _6932;
    wire [5:0] _6933;
    wire [5:0] _6934;
    wire [5:0] _6939;
    wire _6930;
    wire [5:0] _6940;
    wire [5:0] _6941;
    wire [5:0] _495;
    reg [5:0] _1447;
    wire [5:0] _4650;
    wire _4651;
    wire _4652;
    wire _4653;
    wire _4658;
    wire _4663;
    wire _4668;
    wire _4649;
    wire _4669;
    wire _4696;
    wire _6943;
    wire _4646;
    wire _4647;
    wire _4645;
    wire _4648;
    wire _6945;
    wire _496;
    reg f_pf_on;
    wire vdd;
    wire _498;
    wire _500;
    wire _6946;
    wire _6947;
    wire _501;
    reg _1435;
    wire _503;
    wire _1436;
    wire _1431;
    wire _1432;
    wire _1437;
    wire _1441;
    wire _1449;
    wire _1461;
    wire _1428;
    wire _1429;
    wire f_entry_now;
    wire f_act_en;
    wire _6949;
    wire [15:0] _6965;
    wire [15:0] _6967;
    wire [15:0] _504;
    reg [15:0] f_clk0;
    wire [1:0] _2831;
    reg [15:0] _2832;
    wire [15:0] _2830;
    wire _2833;
    wire [63:0] _1552;
    wire _2828;
    wire _2826;
    wire _2827;
    wire _2829;
    wire _2834;
    wire _2839;
    wire _2847;
    wire f_viol_now;
    wire [2:0] _6973;
    wire [2:0] _6976;
    wire _6969;
    wire [2:0] _6977;
    wire _6968;
    wire [2:0] _6982;
    wire [2:0] _6984;
    wire [2:0] _505;
    reg [2:0] f_beat_r;
    wire _1520;
    wire f_in_fetch;
    wire _1521;
    wire [127:0] _6989;
    wire _6985;
    wire [127:0] _6990;
    wire [127:0] _506;
    reg [127:0] _1467;
    wire [511:0] f_rec;
    wire [111:0] _1478;
    wire f_valid0;
    wire _1486;
    wire _1504;
    wire _1890;
    wire _1963;
    wire _2010;
    wire f_in_eval;
    wire _2011;
    wire _2020;
    wire f_fire0;
    wire _2220;
    wire _2387;
    wire _2555;
    wire [1:0] _7009;
    wire _6994;
    wire [1:0] _6996;
    wire _6992;
    wire [1:0] _7010;
    wire _6991;
    wire [1:0] _7013;
    wire _508;
    wire [1:0] _7015;
    wire [1:0] _7017;
    wire [1:0] _509;
    reg [1:0] _545;
    wire _547;
    wire _511;
    wire _4376;
    wire _4378;
    wire _7019;
    wire _7029;
    wire _512;
    reg f_sweeping;
    wire _7042;
    wire _513;
    reg f_image_valid;
    wire _515;
    wire _526;
    wire _536;
    wire _539;
    wire [7:0] _7077;
    wire [7:0] _516;
    reg [7:0] f_pout;
    wire _2668;
    wire [23:0] _518;
    wire [2:0] _2664;
    reg _2675;
    wire [7:0] _520;
    wire _2663;
    wire _2685;
    wire [7:0] _2770;
    wire [7:0] _7079;
    assign _585 = 1'b0;
    assign _587 = 1'b1;
    assign _588 = _580 ? _587 : _586;
    assign _589 = _583 ? _588 : _586;
    assign _591 = _539 ? _585 : _589;
    assign _1 = _591;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _586 <= _585;
        else
            _586 <= _1;
    end
    assign _607 = { _603,
                    _606 };
    assign _612 = 8'b00000000;
    assign _634 = _610 ? _633 : _613;
    assign _9 = _634;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _613 <= _612;
        else
            _613 <= _9;
    end
    assign _856 = 3'b000;
    assign _897 = 3'b001;
    assign _898 = _896 ? _897 : _861;
    assign _859 = 3'b100;
    assign _858 = 3'b010;
    assign _860 = f_lane0_out ? _859 : _858;
    assign _861 = _854 ? _860 : _857;
    assign _899 = _839 ? _898 : _861;
    assign _901 = _639 ? _856 : _899;
    assign _903 = _637 ? _856 : _901;
    assign _12 = _903;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _857 <= _856;
        else
            _857 <= _12;
    end
    assign _1186 = { _676,
                     _1179,
                     _1182,
                     _1185,
                     gnd,
                     _857 };
    assign _1161 = _1159 ? _897 : _1124;
    assign _1123 = f_lane1_out ? _859 : _858;
    assign _1124 = _1117 ? _1123 : _1120;
    assign _1162 = _1102 ? _1161 : _1124;
    assign _1164 = _908 ? _856 : _1162;
    assign _1166 = _906 ? _856 : _1164;
    assign _13 = _1166;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1120 <= _856;
        else
            _1120 <= _13;
    end
    assign _1176 = { _945,
                     _1169,
                     _1172,
                     _1175,
                     gnd,
                     _1120 };
    assign _1187 = { _1176,
                     _1186 };
    assign _1296 = 8'b00000001;
    assign _1297 = _1291 + _1296;
    assign _1292 = 8'b11111111;
    assign _1293 = _1291 == _1292;
    assign _1294 = ~ _1293;
    assign _1285 = ~ g_rx_push_0;
    assign _1282 = _1256 == _856;
    assign _1283 = ~ _1282;
    assign _1279 = _644 | _676;
    assign _1276 = ~ _1223;
    assign _1277 = _637 & _1276;
    assign _1278 = _1277 & _474;
    assign _1280 = _1278 & _1279;
    assign _1284 = _1280 & _1283;
    assign _1286 = _1284 & _1285;
    assign _1275 = _1269 & _1274;
    assign _1287 = _1275 | _1286;
    assign _1288 = _1287 | _50;
    assign _1295 = _1288 & _1294;
    assign _1298 = _1295 ? _1297 : _1291;
    assign _1300 = _20 ? _612 : _1298;
    assign _15 = _1300;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1291 <= _612;
        else
            _1291 <= _15;
    end
    assign _1415 = _1409 + _1296;
    assign _1411 = _1409 == _1292;
    assign _1412 = ~ _1411;
    assign _1403 = ~ g_rx_push;
    assign _1400 = _1372 == _856;
    assign _1401 = ~ _1400;
    assign _1397 = _913 | _945;
    assign _1394 = ~ _1339;
    assign _1395 = _906 & _1394;
    assign _1396 = _1395 & _445;
    assign _1398 = _1396 & _1397;
    assign _1402 = _1398 & _1401;
    assign _1404 = _1402 & _1403;
    assign _1274 = _394 ? _1273 : _1271;
    assign _1392 = _1389 & _1274;
    assign _1393 = _1391 | _1392;
    assign _1405 = _1393 | _1404;
    assign _1406 = _1405 | _49;
    assign _1413 = _1406 & _1412;
    assign _1416 = _1413 ? _1415 : _1409;
    assign _1418 = _20 ? _612 : _1416;
    assign _16 = _1418;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1409 <= _612;
        else
            _1409 <= _16;
    end
    assign _2613 = _2607 + _1296;
    assign _2609 = _2607 == _1292;
    assign _2610 = ~ _2609;
    assign _2603 = _2600 & _1271;
    assign _2604 = _2602 | _2603;
    assign _2611 = _2604 & _2610;
    assign _2614 = _2611 ? _2613 : _2607;
    assign _2616 = _20 ? _612 : _2614;
    assign _17 = _2616;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2607 <= _612;
        else
            _2607 <= _17;
    end
    assign _2628 = _2622 + _1296;
    assign _2624 = _2622 == _1292;
    assign _2625 = ~ _2624;
    assign _2626 = _2619 & _2625;
    assign _2629 = _2626 ? _2628 : _2622;
    assign _2631 = _20 ? _612 : _2629;
    assign _18 = _2631;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2622 <= _612;
        else
            _2622 <= _18;
    end
    assign _2658 = _2652 + _1296;
    assign _2654 = _2652 == _1292;
    assign _2655 = ~ _2654;
    assign _2649 = _2645 | _2648;
    assign _2656 = _2649 & _2655;
    assign _2659 = _2656 ? _2658 : _2652;
    assign _20 = host_drop_clear;
    assign _2661 = _20 ? _612 : _2659;
    assign _21 = _2661;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2652 <= _612;
        else
            _2652 <= _21;
    end
    assign _2662 = { _2652,
                     _2622,
                     _2607,
                     _1409,
                     _1291 };
    assign _2772 = 4'b0000;
    assign _2812 = f_poe == _612;
    assign _2813 = ~ _2812;
    assign _2809 = 2'b01;
    assign _2810 = _1966 == _2809;
    assign _2814 = _2810 & _2813;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2804 <= _612;
        else
            _2804 <= _140;
    end
    assign _2795 = _140 & _23;
    assign _2796 = ~ _2795;
    assign _2797 = f_poe & _2796;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2800 <= _612;
        else
            _2800 <= _2797;
    end
    assign _2787 = ~ _140;
    assign _23 = _2770;
    assign _2788 = _23 & _2787;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2791 <= _612;
        else
            _2791 <= _2788;
    end
    assign _2801 = _2791 & _2800;
    assign _2805 = _2801 & _2804;
    assign _2807 = _2805 == _612;
    assign _2808 = ~ _2807;
    assign _2784 = _859 < f_beat_r;
    assign _2785 = f_in_fetch & _2784;
    assign _2781 = 2'b11;
    assign _2782 = _545 == _2781;
    assign _2786 = _2782 | _2785;
    assign _2778 = f_rx_used < f_rx_rc;
    assign _2776 = 6'b100000;
    assign _2777 = _2776 < f_rx_used;
    assign _2779 = _2777 | _2778;
    assign _2775 = _2776 < _396;
    assign _2780 = _2775 | _2779;
    assign f_trip_now = { _2780,
                          _2786,
                          _2808,
                          _2814 };
    assign _2816 = _2773 | f_trip_now;
    assign _2818 = _42 ? _2772 : _2816;
    assign _24 = _2818;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2773 <= _2772;
        else
            _2773 <= _24;
    end
    assign _2854 = 32'b00000000000000000000000000000000;
    assign _3030 = 32'b00000000010000000000000000000111;
    assign _3028 = _3024[31:31];
    assign _3031 = _3028 ? _3030 : _2854;
    assign _3020 = _3016[31:31];
    assign _3023 = _3020 ? _3030 : _2854;
    assign _3012 = _3008[31:31];
    assign _3015 = _3012 ? _3030 : _2854;
    assign _3004 = _3000[31:31];
    assign _3007 = _3004 ? _3030 : _2854;
    assign _2996 = _2992[31:31];
    assign _2999 = _2996 ? _3030 : _2854;
    assign _2988 = _2984[31:31];
    assign _2991 = _2988 ? _3030 : _2854;
    assign _2980 = _2976[31:31];
    assign _2983 = _2980 ? _3030 : _2854;
    assign _2972 = _2968[31:31];
    assign _2975 = _2972 ? _3030 : _2854;
    assign _2964 = _2960[31:31];
    assign _2967 = _2964 ? _3030 : _2854;
    assign _2956 = _2952[31:31];
    assign _2959 = _2956 ? _3030 : _2854;
    assign _2948 = _2944[31:31];
    assign _2951 = _2948 ? _3030 : _2854;
    assign _2940 = _2936[31:31];
    assign _2943 = _2940 ? _3030 : _2854;
    assign _2932 = _2928[31:31];
    assign _2935 = _2932 ? _3030 : _2854;
    assign _2924 = _2920[31:31];
    assign _2927 = _2924 ? _3030 : _2854;
    assign _2916 = _2912[31:31];
    assign _2919 = _2916 ? _3030 : _2854;
    assign _2908 = _2904[31:31];
    assign _2911 = _2908 ? _3030 : _2854;
    assign _2900 = _2896[31:31];
    assign _2903 = _2900 ? _3030 : _2854;
    assign _2892 = _2888[31:31];
    assign _2895 = _2892 ? _3030 : _2854;
    assign _2884 = _2880[31:31];
    assign _2887 = _2884 ? _3030 : _2854;
    assign _2876 = _2872[31:31];
    assign _2879 = _2876 ? _3030 : _2854;
    assign _2870 = 12'b000000000000;
    assign _2868 = _115[7:0];
    assign _2867 = _115[15:10];
    assign _2865 = { _2825,
                     _2825 };
    assign _2866 = _2864 & _2865;
    assign _2869 = { _2825,
                     _2851,
                     _2861,
                     _2866,
                     _2867,
                     _2868 };
    assign _2871 = { _2869,
                     _2870 };
    assign _2872 = _2855 ^ _2871;
    assign _2873 = _2872[30:0];
    assign _2875 = { _2873,
                     _585 };
    assign _2880 = _2875 ^ _2879;
    assign _2881 = _2880[30:0];
    assign _2883 = { _2881,
                     _585 };
    assign _2888 = _2883 ^ _2887;
    assign _2889 = _2888[30:0];
    assign _2891 = { _2889,
                     _585 };
    assign _2896 = _2891 ^ _2895;
    assign _2897 = _2896[30:0];
    assign _2899 = { _2897,
                     _585 };
    assign _2904 = _2899 ^ _2903;
    assign _2905 = _2904[30:0];
    assign _2907 = { _2905,
                     _585 };
    assign _2912 = _2907 ^ _2911;
    assign _2913 = _2912[30:0];
    assign _2915 = { _2913,
                     _585 };
    assign _2920 = _2915 ^ _2919;
    assign _2921 = _2920[30:0];
    assign _2923 = { _2921,
                     _585 };
    assign _2928 = _2923 ^ _2927;
    assign _2929 = _2928[30:0];
    assign _2931 = { _2929,
                     _585 };
    assign _2936 = _2931 ^ _2935;
    assign _2937 = _2936[30:0];
    assign _2939 = { _2937,
                     _585 };
    assign _2944 = _2939 ^ _2943;
    assign _2945 = _2944[30:0];
    assign _2947 = { _2945,
                     _585 };
    assign _2952 = _2947 ^ _2951;
    assign _2953 = _2952[30:0];
    assign _2955 = { _2953,
                     _585 };
    assign _2960 = _2955 ^ _2959;
    assign _2961 = _2960[30:0];
    assign _2963 = { _2961,
                     _585 };
    assign _2968 = _2963 ^ _2967;
    assign _2969 = _2968[30:0];
    assign _2971 = { _2969,
                     _585 };
    assign _2976 = _2971 ^ _2975;
    assign _2977 = _2976[30:0];
    assign _2979 = { _2977,
                     _585 };
    assign _2984 = _2979 ^ _2983;
    assign _2985 = _2984[30:0];
    assign _2987 = { _2985,
                     _585 };
    assign _2992 = _2987 ^ _2991;
    assign _2993 = _2992[30:0];
    assign _2995 = { _2993,
                     _585 };
    assign _3000 = _2995 ^ _2999;
    assign _3001 = _3000[30:0];
    assign _3003 = { _3001,
                     _585 };
    assign _3008 = _3003 ^ _3007;
    assign _3009 = _3008[30:0];
    assign _3011 = { _3009,
                     _585 };
    assign _3016 = _3011 ^ _3015;
    assign _3017 = _3016[30:0];
    assign _3019 = { _3017,
                     _585 };
    assign _3024 = _3019 ^ _3023;
    assign _3025 = _3024[30:0];
    assign _3027 = { _3025,
                     _585 };
    assign _3032 = _3027 ^ _3031;
    assign _2852 = _2825 | _2851;
    assign _3033 = _2852 ? _3032 : _2855;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2821 <= _585;
        else
            _2821 <= _539;
    end
    assign _2822 = _539 | _2821;
    assign _3035 = _2822 ? _2854 : _3033;
    assign _26 = _3035;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2855 <= _2854;
        else
            _2855 <= _26;
    end
    assign _3068 = _1356 & _3067;
    assign _3073 = _3068 & _3072;
    assign _3057 = _1240 & _3056;
    assign _3062 = _3057 & _3061;
    assign _3074 = _3062 | _3073;
    assign _3050 = f_act_en & _3049;
    assign _3051 = _3050 & f_tx_empty;
    assign _3075 = _3051 | _3074;
    assign _3080 = _3075 ? _587 : _3078;
    assign _3082 = _42 ? _585 : _3080;
    assign _28 = _3082;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3078 <= _585;
        else
            _3078 <= _28;
    end
    assign _3083 = f_act_en & _3049;
    assign _3099 = _3083 & _3098;
    assign _3104 = _3099 ? _587 : _3102;
    assign _3106 = _42 ? _585 : _3104;
    assign _30 = _3106;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3102 <= _585;
        else
            _3102 <= _30;
    end
    assign _3112 = { _3110,
                     _3111 };
    assign _3187 = _3183 ? _3175 : _3186;
    assign _3189 = _42 ? _856 : _3187;
    assign _35 = _3189;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3186 <= _856;
        else
            _3186 <= _35;
    end
    assign _3182 = ~ _3181;
    assign _3172 = _3115 ? _897 : _858;
    assign _3168 = 3'b011;
    assign _3169 = _3137 ? _3168 : _859;
    assign _3173 = _3132 ? _3172 : _3169;
    assign _3164 = 3'b101;
    assign _3163 = 3'b110;
    assign _3165 = _3149 ? _3164 : _3163;
    assign _3162 = 3'b111;
    assign _3166 = _3151 ? _3165 : _3162;
    assign _3174 = _3145 ? _3173 : _3166;
    assign _3150 = _203 & _394;
    assign _3146 = _481 | _67;
    assign _3147 = _3146 | _40;
    assign _3148 = _3147 | _294;
    assign _3149 = f_sweeping & _3148;
    assign _3151 = _3149 | _3150;
    assign _3159 = _3151 | _3158;
    assign _3139 = _154 & _152;
    assign _3140 = ~ _3139;
    assign _3138 = f_image_valid & _535;
    assign _3141 = _3138 & _3140;
    assign _3142 = ~ _3141;
    assign _3143 = _515 & _3142;
    assign _3135 = _38[1:1];
    assign _3136 = _3135 & _3110;
    assign _38 = host_lane_we;
    assign _3133 = _38[0:0];
    assign _3134 = _3133 & _3111;
    assign _3137 = _3134 | _3136;
    assign _3144 = _3137 | _3143;
    assign _3126 = _67 | _40;
    assign _3130 = _3126 & f_tw_v;
    assign _3123 = _2637 | _3122;
    assign _3119 = _67 & _547;
    assign _3124 = _3119 & _3123;
    assign _3117 = ~ _547;
    assign _40 = host_cov_re;
    assign _3116 = _67 | _40;
    assign _3118 = _3116 & _3117;
    assign _3125 = _3118 | _3124;
    assign _3131 = _3125 | _3130;
    assign _3114 = ~ _547;
    assign _3113 = _481 | _478;
    assign _3115 = _3113 & _3114;
    assign _3132 = _3115 | _3131;
    assign _3145 = _3132 | _3144;
    assign _3160 = _3145 | _3159;
    assign _3175 = _3160 ? _3174 : _856;
    assign _3177 = _3175 == _856;
    assign _3178 = ~ _3177;
    assign _3183 = _3178 & _3182;
    assign _3191 = _3183 ? _587 : _3181;
    assign _42 = host_err_clear;
    assign _3193 = _42 ? _585 : _3191;
    assign _43 = _3193;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3181 <= _585;
        else
            _3181 <= _43;
    end
    assign _2647 = ~ _85;
    assign _2646 = _569 & _580;
    assign _2648 = _2646 & _2647;
    assign _2643 = _2639 == _2642;
    assign _2644 = ~ _2643;
    assign _2638 = _2634 & _2637;
    assign _2645 = _2638 & _2644;
    assign _3194 = _2645 | _2648;
    assign _3199 = _3194 ? _587 : _3197;
    assign _3201 = _539 ? _585 : _3199;
    assign _45 = _3201;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3197 <= _585;
        else
            _3197 <= _45;
    end
    assign _2619 = _331 & _2618;
    assign _3206 = _2619 ? _587 : _3204;
    assign _3208 = _539 ? _585 : _3206;
    assign _47 = _3208;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3204 <= _585;
        else
            _3204 <= _47;
    end
    assign _3253 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3253;
    assign _49 = f_pkt_drop1;
    assign _3277 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3277;
    assign _50 = f_pkt_drop0;
    assign _3284 = _50 | _49;
    assign _3282 = _395 & _1273;
    assign _2601 = ~ _2600;
    assign _2594 = f_eng_wait & f_eng_push;
    assign _2602 = _2594 & _2601;
    assign _1390 = ~ _1389;
    assign _1386 = _1303 & _1385;
    assign _1391 = _1386 & _1390;
    assign _3279 = _1391 | _2602;
    assign _51 = _3279;
    assign _3280 = f_rx_push & _1271;
    assign _3281 = _3280 | _51;
    assign _3283 = _3281 | _3282;
    assign _3285 = _3283 | _3284;
    assign _3290 = _3285 ? _587 : _3288;
    assign _3292 = _539 ? _585 : _3290;
    assign _52 = _3292;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3288 <= _585;
        else
            _3288 <= _52;
    end
    assign _3297 = _1559[61:61];
    assign _3296 = _1552[61:61];
    assign _3298 = _1449 ? _3297 : _3296;
    assign _3299 = f_entry_now & _3298;
    assign _3304 = _3299 ? _587 : _3302;
    assign _56 = host_irq_ack;
    assign _3306 = _56 ? _585 : _3304;
    assign _3308 = _539 ? _585 : _3306;
    assign _57 = _3308;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3302 <= _585;
        else
            _3302 <= _57;
    end
    assign _3314 = f_policy == _2781;
    assign _3316 = _3314 ? _587 : _3295;
    assign _3312 = f_policy == _2860;
    assign _3318 = _3312 ? _587 : _3316;
    assign _3319 = f_viol_now ? _3318 : _3295;
    assign _3320 = _2555 ? _3295 : _3319;
    assign _3310 = _545 == _3430;
    assign _3321 = _3310 ? _3320 : _3295;
    assign _3323 = _539 ? _585 : _3321;
    assign _58 = _3323;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3295 <= _585;
        else
            _3295 <= _58;
    end
    assign _3338 = ~ _3337;
    assign _60 = host_tx_wm;
    assign _3331 = { gnd,
                     _60 };
    assign _3332 = _3331 < _396;
    assign _3333 = ~ _3332;
    assign _62 = host_tx_wm_en;
    assign _3334 = _62 & _3333;
    assign _3326 = 5'b00001;
    assign _3324 = 5'b00000;
    assign _64 = host_rx_wm;
    assign _3325 = _64 == _3324;
    assign _3327 = _3325 ? _3326 : _64;
    assign _3328 = { gnd,
                     _3327 };
    assign _3329 = f_rx_rc < _3328;
    assign _3330 = ~ _3329;
    assign _3335 = _3330 | _3334;
    assign _3339 = _3335 | _3338;
    assign _3340 = _3339 | _3295;
    assign _3341 = _3340 | _3302;
    assign _3482 = ~ f_tw_v;
    assign _3480 = ~ f_host_cov_we;
    assign _3479 = ~ _3122;
    assign _3481 = _3479 & _3480;
    assign _3483 = _3481 & _3482;
    assign _3471 = ~ f_sweeping;
    assign _3469 = ~ f_tw_v;
    assign _3467 = ~ _2637;
    assign _3465 = ~ _3122;
    assign _67 = host_cov_we;
    assign _3464 = _67 & _547;
    assign _3466 = _3464 & _3465;
    assign _3468 = _3466 & _3467;
    assign _3470 = _3468 & _3469;
    assign f_host_cov_we = _3470 & _3471;
    assign _3473 = _3122 | f_host_cov_we;
    assign _3474 = _3473 | f_tw_v;
    assign _3343 = 24'b000000000000000000000000;
    assign _3346 = f_tr_first ? _3343 : f_tr_gap;
    assign _3347 = _583 ? _3346 : _3344;
    assign _68 = _3347;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3344 <= _3343;
        else
            _3344 <= _68;
    end
    assign _3462 = { _3344,
                     _563 };
    assign _3456 = _94[11:0];
    assign _3453 = _3446 < _3443;
    assign _3454 = _3428 & _3453;
    assign _3455 = _3454 ? _3443 : _3446;
    assign _3457 = _3455 < _3456;
    assign _3458 = _3457 ? _3456 : _3455;
    assign _3459 = _3439 ? _3455 : _3458;
    assign _3380 = 12'b111111111111;
    assign _3377 = _3375[11:0];
    assign _3374 = 13'b0000000000000;
    assign _3371 = 10'b0000000000;
    assign _3372 = { _3371,
                     _3368 };
    assign _3373 = _3364 - _3372;
    always @* begin
        case (f_winner)
        0:
            _3348 = f_adjage0;
        1:
            _3348 = f_adjage1;
        2:
            _3348 = f_adjage2;
        default:
            _3348 = f_adjage3;
        endcase
    end
    assign _69 = _3348;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3368 <= _856;
        else
            _3368 <= _69;
    end
    assign _3369 = { _3371,
                     _3368 };
    assign _3354 = 13'b1111111111111;
    assign _3353 = _3351[12:0];
    assign _3349 = 16'b0001111111111111;
    assign _3352 = _3349 < _3351;
    assign _3355 = _3352 ? _3354 : _3353;
    assign _70 = _3355;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3364 <= _3374;
        else
            _3364 <= _70;
    end
    assign _3370 = _3364 < _3369;
    assign _3375 = _3370 ? _3374 : _3373;
    assign _3361 = 13'b0111111111111;
    assign _3376 = _3361 < _3375;
    assign _3379 = _3376 ? _3380 : _3377;
    assign _3356 = 16'b1111111111111111;
    assign _3357 = _3351 == _3356;
    assign _71 = _3357;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3360 <= _585;
        else
            _3360 <= _71;
    end
    assign _3381 = _3360 ? _3380 : _3379;
    assign _72 = _3381;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3446 <= _2870;
        else
            _3446 <= _72;
    end
    assign _3384 = _3351[11:0];
    always @* begin
        case (f_winner)
        0:
            _3350 = _1505;
        1:
            _3350 = _2069;
        2:
            _3350 = _2236;
        default:
            _3350 = _2403;
        endcase
    end
    always @* begin
        case (_3350)
        0:
            _3351 = f_clk0;
        1:
            _3351 = _1511;
        2:
            _3351 = _1514;
        default:
            _3351 = _1514;
        endcase
    end
    assign _3382 = 16'b0000111111111111;
    assign _3383 = _3382 < _3351;
    assign _3386 = _3383 ? _3380 : _3384;
    assign _73 = _3386;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3443 <= _2870;
        else
            _3443 <= _73;
    end
    assign _3447 = _3443 < _3446;
    assign _3448 = _3428 & _3447;
    assign _3449 = _3448 ? _3443 : _3446;
    assign _3440 = _94[23:12];
    assign _3450 = _3440 < _3449;
    assign _3451 = _3450 ? _3440 : _3449;
    assign _3439 = _3423 == _612;
    assign _3452 = _3439 ? _3449 : _3451;
    assign _3435 = _3433[7:0];
    assign _3430 = 2'b10;
    assign _3388 = _2639 == _2642;
    assign _3387 = _2634 & _2637;
    assign _3389 = _3387 & _3388;
    assign _74 = _3389;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3428 <= _585;
        else
            _3428 <= _74;
    end
    assign _3431 = _3428 ? _3430 : _2809;
    assign _3425 = 7'b0000000;
    assign _3432 = { _3425,
                     _3431 };
    assign _3423 = _94[31:24];
    assign _3424 = { gnd,
                     _3423 };
    assign _3433 = _3424 + _3432;
    assign _3434 = _3433[8:8];
    assign _3437 = _3434 ? _1292 : _3435;
    assign _3460 = { _3437,
                     _3452,
                     _3459 };
    assign _76 = host_cov_wdata;
    assign _3461 = _3122 ? _3460 : _76;
    assign _3463 = f_tw_v ? _3462 : _3461;
    always @(posedge _500) begin
        if (_3474)
            _3475[_3422] <= _3463;
    end
    assign _77 = _594;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3421 <= _612;
        else
            _3421 <= _77;
    end
    assign _78 = _2642;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3417 <= _612;
        else
            _3417 <= _78;
    end
    assign _2639 = { _1447,
                     f_winner };
    assign _79 = _2639;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2642 <= _612;
        else
            _2642 <= _79;
    end
    assign _81 = host_cov_addr;
    assign _3414 = _2637 ? _2642 : _81;
    assign _3390 = ~ _2637;
    assign _2633 = ~ f_tr_on;
    assign _2632 = _2555 & _152;
    assign _2634 = _2632 & _2633;
    assign _3391 = _2634 & _3390;
    assign _82 = _3391;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2637 <= _585;
        else
            _2637 <= _82;
    end
    assign _83 = _2637;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3122 <= _585;
        else
            _3122 <= _83;
    end
    assign _3418 = _3122 ? _3417 : _3414;
    assign _85 = host_trace_wrap;
    assign _3393 = _594 + _1296;
    assign _3394 = _583 ? _3393 : _594;
    assign _3396 = _539 ? _612 : _3394;
    assign _86 = _3396;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _594 <= _612;
        else
            _594 <= _86;
    end
    assign _3398 = _594 == _1292;
    assign _3400 = _3398 ? _587 : _580;
    assign _3401 = _583 ? _3400 : _580;
    assign _3403 = _539 ? _585 : _3401;
    assign _87 = _3403;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _580 <= _585;
        else
            _580 <= _87;
    end
    assign _581 = ~ _580;
    assign _582 = _581 | _85;
    assign _574 = 24'b111111111111111111111111;
    assign _3406 = 24'b000000000000000000000001;
    assign _3405 = f_tr_gap + _3406;
    assign _3407 = _577 ? _3406 : _3405;
    assign _3408 = _549 ? _3407 : f_tr_gap;
    assign _88 = _3408;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tr_gap <= _3343;
        else
            f_tr_gap <= _88;
    end
    assign _575 = f_tr_gap == _574;
    assign _90 = host_trace_mask;
    assign _565 = f_chg_now & _90;
    assign _567 = _565 == _612;
    assign _568 = ~ _567;
    assign _553 = ~ f_tr_first;
    assign _554 = _549 & _553;
    assign _569 = _554 & _568;
    assign _3410 = _549 ? _585 : f_tr_first;
    assign _3412 = _539 ? _587 : _3410;
    assign _91 = _3412;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tr_first <= _585;
        else
            f_tr_first <= _91;
    end
    assign _570 = f_tr_first | _569;
    assign _576 = _570 | _575;
    assign _548 = ~ _547;
    assign _3413 = _539 ? _154 : f_tr_on;
    assign _92 = _3413;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tr_on <= _585;
        else
            f_tr_on <= _92;
    end
    assign _549 = f_tr_on & _548;
    assign _577 = _549 & _576;
    assign _583 = _577 & _582;
    assign _93 = _583;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tw_v <= _585;
        else
            f_tw_v <= _93;
    end
    assign _3422 = f_tw_v ? _3421 : _3418;
    assign _3476 = _3475[_3422];
    always @(posedge _500) begin
        if (_3483)
            _3484 <= _3476;
    end
    assign _94 = _3484;
    assign _3485 = ~ f_sweeping;
    assign _3486 = _547 & _3485;
    assign _3488 = _3486 ? _94 : _2854;
    assign _4033 = _3493 == _3162;
    assign _4034 = _3490 & _4033;
    assign _4031 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4035 <= _4031;
        else
            if (_4034)
                _4035 <= _115;
    end
    assign _4027 = _3493 == _3163;
    assign _4028 = _3490 & _4027;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4029 <= _4031;
        else
            if (_4028)
                _4029 <= _115;
    end
    assign _4021 = _3493 == _3164;
    assign _4022 = _3490 & _4021;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4023 <= _4031;
        else
            if (_4022)
                _4023 <= _115;
    end
    assign _4015 = _3493 == _859;
    assign _4016 = _3490 & _4015;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4017 <= _4031;
        else
            if (_4016)
                _4017 <= _115;
    end
    assign _4009 = _3493 == _3168;
    assign _4010 = _3490 & _4009;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4011 <= _4031;
        else
            if (_4010)
                _4011 <= _115;
    end
    assign _4003 = _3493 == _858;
    assign _4004 = _3490 & _4003;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4005 <= _4031;
        else
            if (_4004)
                _4005 <= _115;
    end
    assign _3997 = _3493 == _897;
    assign _3998 = _3490 & _3997;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3999 <= _4031;
        else
            if (_3998)
                _3999 <= _115;
    end
    assign _3495 = _3493 + _897;
    assign _3496 = _3490 ? _3495 : _3493;
    assign _97 = _3496;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3493 <= _856;
        else
            _3493 <= _97;
    end
    assign _3991 = _3493 == _856;
    assign _3992 = _3490 & _3991;
    assign _3964 = _3854 - _3959;
    assign _3504 = 29'b00000000000000000000000000000;
    assign _3506 = 29'b00000000000000000000000000001;
    assign _3507 = ts_hi_m1_n - _3506;
    assign _3500 = ts_reg[2:0];
    assign _3502 = _3500 == _3162;
    assign _3508 = _3502 ? _3507 : ts_hi_m1_n;
    assign _98 = _3508;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            ts_hi_m1_n <= _3504;
        else
            ts_hi_m1_n <= _98;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3961 = ts_reg[31:3];
    assign _3526 = _3513 + _897;
    assign _3522 = _3513 == _3162;
    assign _3523 = ~ _3522;
    assign _3520 = _2014[0:0];
    assign _3524 = _3520 & _3523;
    assign _3527 = _3524 ? _3526 : _3513;
    assign _3517 = _2014[0:0];
    assign _3518 = ~ _3517;
    assign _3515 = f_changed[0:0];
    assign _3514 = f_chg_now[0:0];
    assign _3516 = _3514 & _3515;
    assign _3519 = _3516 & _3518;
    assign _3529 = _3519 ? _897 : _3527;
    assign _3510 = _545 == _2809;
    assign _3530 = _3510 ? _3529 : _3513;
    assign _99 = _3530;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3513 <= _856;
        else
            _3513 <= _99;
    end
    assign _3952 = _2014[0:0];
    assign _3954 = _3952 ? _3513 : _856;
    assign _3547 = _3534 + _897;
    assign _3543 = _3534 == _3162;
    assign _3544 = ~ _3543;
    assign _3541 = _2014[1:1];
    assign _3545 = _3541 & _3544;
    assign _3548 = _3545 ? _3547 : _3534;
    assign _3538 = _2014[1:1];
    assign _3539 = ~ _3538;
    assign _3536 = f_changed[1:1];
    assign _3535 = f_chg_now[1:1];
    assign _3537 = _3535 & _3536;
    assign _3540 = _3537 & _3539;
    assign _3550 = _3540 ? _897 : _3548;
    assign _3531 = _545 == _2809;
    assign _3551 = _3531 ? _3550 : _3534;
    assign _100 = _3551;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3534 <= _856;
        else
            _3534 <= _100;
    end
    assign _3949 = _2014[1:1];
    assign _3951 = _3949 ? _3534 : _856;
    assign _3955 = _3911 ? _3954 : _3951;
    assign _3568 = _3555 + _897;
    assign _3564 = _3555 == _3162;
    assign _3565 = ~ _3564;
    assign _3562 = _2014[2:2];
    assign _3566 = _3562 & _3565;
    assign _3569 = _3566 ? _3568 : _3555;
    assign _3559 = _2014[2:2];
    assign _3560 = ~ _3559;
    assign _3557 = f_changed[2:2];
    assign _3556 = f_chg_now[2:2];
    assign _3558 = _3556 & _3557;
    assign _3561 = _3558 & _3560;
    assign _3571 = _3561 ? _897 : _3569;
    assign _3552 = _545 == _2809;
    assign _3572 = _3552 ? _3571 : _3555;
    assign _101 = _3572;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3555 <= _856;
        else
            _3555 <= _101;
    end
    assign _3945 = _2014[2:2];
    assign _3947 = _3945 ? _3555 : _856;
    assign _3589 = _3576 + _897;
    assign _3585 = _3576 == _3162;
    assign _3586 = ~ _3585;
    assign _3583 = _2014[3:3];
    assign _3587 = _3583 & _3586;
    assign _3590 = _3587 ? _3589 : _3576;
    assign _3580 = _2014[3:3];
    assign _3581 = ~ _3580;
    assign _3578 = f_changed[3:3];
    assign _3577 = f_chg_now[3:3];
    assign _3579 = _3577 & _3578;
    assign _3582 = _3579 & _3581;
    assign _3592 = _3582 ? _897 : _3590;
    assign _3573 = _545 == _2809;
    assign _3593 = _3573 ? _3592 : _3576;
    assign _102 = _3593;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3576 <= _856;
        else
            _3576 <= _102;
    end
    assign _3942 = _2014[3:3];
    assign _3944 = _3942 ? _3576 : _856;
    assign _3948 = _3914 ? _3947 : _3944;
    assign _3956 = _3913 ? _3955 : _3948;
    assign _3610 = _3597 + _897;
    assign _3606 = _3597 == _3162;
    assign _3607 = ~ _3606;
    assign _3604 = _2014[4:4];
    assign _3608 = _3604 & _3607;
    assign _3611 = _3608 ? _3610 : _3597;
    assign _3601 = _2014[4:4];
    assign _3602 = ~ _3601;
    assign _3599 = f_changed[4:4];
    assign _3598 = f_chg_now[4:4];
    assign _3600 = _3598 & _3599;
    assign _3603 = _3600 & _3602;
    assign _3613 = _3603 ? _897 : _3611;
    assign _3594 = _545 == _2809;
    assign _3614 = _3594 ? _3613 : _3597;
    assign _103 = _3614;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3597 <= _856;
        else
            _3597 <= _103;
    end
    assign _3937 = _2014[4:4];
    assign _3939 = _3937 ? _3597 : _856;
    assign _3631 = _3618 + _897;
    assign _3627 = _3618 == _3162;
    assign _3628 = ~ _3627;
    assign _3625 = _2014[5:5];
    assign _3629 = _3625 & _3628;
    assign _3632 = _3629 ? _3631 : _3618;
    assign _3622 = _2014[5:5];
    assign _3623 = ~ _3622;
    assign _3620 = f_changed[5:5];
    assign _3619 = f_chg_now[5:5];
    assign _3621 = _3619 & _3620;
    assign _3624 = _3621 & _3623;
    assign _3634 = _3624 ? _897 : _3632;
    assign _3615 = _545 == _2809;
    assign _3635 = _3615 ? _3634 : _3618;
    assign _104 = _3635;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3618 <= _856;
        else
            _3618 <= _104;
    end
    assign _3934 = _2014[5:5];
    assign _3936 = _3934 ? _3618 : _856;
    assign _3940 = _3918 ? _3939 : _3936;
    assign _3652 = _3639 + _897;
    assign _3648 = _3639 == _3162;
    assign _3649 = ~ _3648;
    assign _3646 = _2014[6:6];
    assign _3650 = _3646 & _3649;
    assign _3653 = _3650 ? _3652 : _3639;
    assign _3643 = _2014[6:6];
    assign _3644 = ~ _3643;
    assign _3641 = f_changed[6:6];
    assign _3640 = f_chg_now[6:6];
    assign _3642 = _3640 & _3641;
    assign _3645 = _3642 & _3644;
    assign _3655 = _3645 ? _897 : _3653;
    assign _3636 = _545 == _2809;
    assign _3656 = _3636 ? _3655 : _3639;
    assign _105 = _3656;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3639 <= _856;
        else
            _3639 <= _105;
    end
    assign _3930 = _2014[6:6];
    assign _3932 = _3930 ? _3639 : _856;
    assign _3673 = _3660 + _897;
    assign _3669 = _3660 == _3162;
    assign _3670 = ~ _3669;
    assign _3667 = _2014[7:7];
    assign _3671 = _3667 & _3670;
    assign _3674 = _3671 ? _3673 : _3660;
    assign _3664 = _2014[7:7];
    assign _3665 = ~ _3664;
    assign _3662 = f_changed[7:7];
    assign _3661 = f_chg_now[7:7];
    assign _3663 = _3661 & _3662;
    assign _3666 = _3663 & _3665;
    assign _3676 = _3666 ? _897 : _3674;
    assign _3657 = _545 == _2809;
    assign _3677 = _3657 ? _3676 : _3660;
    assign _106 = _3677;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3660 <= _856;
        else
            _3660 <= _106;
    end
    assign _3927 = _2014[7:7];
    assign _3929 = _3927 ? _3660 : _856;
    assign _3933 = _3921 ? _3932 : _3929;
    assign _3941 = _3920 ? _3940 : _3933;
    assign _3957 = _3917 ? _3956 : _3941;
    assign _3922 = _2043[7:7];
    assign _3921 = _2043[6:6];
    assign _3923 = _3921 | _3922;
    assign _3919 = _2043[5:5];
    assign _3918 = _2043[4:4];
    assign _3920 = _3918 | _3919;
    assign _3924 = _3920 | _3923;
    assign _3915 = _2043[3:3];
    assign _3914 = _2043[2:2];
    assign _3916 = _3914 | _3915;
    assign _3912 = _2043[1:1];
    assign _3911 = _2043[0:0];
    assign _3913 = _3911 | _3912;
    assign _3917 = _3913 | _3916;
    assign _3925 = _3917 | _3924;
    assign _3958 = _3925 ? _3957 : _856;
    assign _3695 = _3682 + _897;
    assign _3691 = _3682 == _3162;
    assign _3692 = ~ _3691;
    assign _3689 = f_changed[0:0];
    assign _3693 = _3689 & _3692;
    assign _3696 = _3693 ? _3695 : _3682;
    assign _3686 = f_changed[0:0];
    assign _3687 = ~ _3686;
    assign _3685 = f_chg_now[0:0];
    assign _3688 = _3685 & _3687;
    assign _3698 = _3688 ? _897 : _3696;
    assign _3679 = _545 == _3430;
    assign _3684 = _3679 ? _856 : _3682;
    assign _3678 = _545 == _2809;
    assign _3699 = _3678 ? _3698 : _3684;
    assign _107 = _3699;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3682 <= _856;
        else
            _3682 <= _107;
    end
    assign _3900 = f_watch[0:0];
    assign _3899 = f_changed[0:0];
    assign _3901 = _3899 & _3900;
    assign _3903 = _3901 ? _3682 : _856;
    assign _3717 = _3704 + _897;
    assign _3713 = _3704 == _3162;
    assign _3714 = ~ _3713;
    assign _3711 = f_changed[1:1];
    assign _3715 = _3711 & _3714;
    assign _3718 = _3715 ? _3717 : _3704;
    assign _3708 = f_changed[1:1];
    assign _3709 = ~ _3708;
    assign _3707 = f_chg_now[1:1];
    assign _3710 = _3707 & _3709;
    assign _3720 = _3710 ? _897 : _3718;
    assign _3701 = _545 == _3430;
    assign _3706 = _3701 ? _856 : _3704;
    assign _3700 = _545 == _2809;
    assign _3721 = _3700 ? _3720 : _3706;
    assign _108 = _3721;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3704 <= _856;
        else
            _3704 <= _108;
    end
    assign _3895 = f_watch[1:1];
    assign _3894 = f_changed[1:1];
    assign _3896 = _3894 & _3895;
    assign _3898 = _3896 ? _3704 : _856;
    assign _3904 = _3898 < _3903;
    assign _3905 = _3904 ? _3903 : _3898;
    assign _3739 = _3726 + _897;
    assign _3735 = _3726 == _3162;
    assign _3736 = ~ _3735;
    assign _3733 = f_changed[2:2];
    assign _3737 = _3733 & _3736;
    assign _3740 = _3737 ? _3739 : _3726;
    assign _3730 = f_changed[2:2];
    assign _3731 = ~ _3730;
    assign _3729 = f_chg_now[2:2];
    assign _3732 = _3729 & _3731;
    assign _3742 = _3732 ? _897 : _3740;
    assign _3723 = _545 == _3430;
    assign _3728 = _3723 ? _856 : _3726;
    assign _3722 = _545 == _2809;
    assign _3743 = _3722 ? _3742 : _3728;
    assign _109 = _3743;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3726 <= _856;
        else
            _3726 <= _109;
    end
    assign _3888 = f_watch[2:2];
    assign _3887 = f_changed[2:2];
    assign _3889 = _3887 & _3888;
    assign _3891 = _3889 ? _3726 : _856;
    assign _3761 = _3748 + _897;
    assign _3757 = _3748 == _3162;
    assign _3758 = ~ _3757;
    assign _3755 = f_changed[3:3];
    assign _3759 = _3755 & _3758;
    assign _3762 = _3759 ? _3761 : _3748;
    assign _3752 = f_changed[3:3];
    assign _3753 = ~ _3752;
    assign _3751 = f_chg_now[3:3];
    assign _3754 = _3751 & _3753;
    assign _3764 = _3754 ? _897 : _3762;
    assign _3745 = _545 == _3430;
    assign _3750 = _3745 ? _856 : _3748;
    assign _3744 = _545 == _2809;
    assign _3765 = _3744 ? _3764 : _3750;
    assign _110 = _3765;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3748 <= _856;
        else
            _3748 <= _110;
    end
    assign _3883 = f_watch[3:3];
    assign _3882 = f_changed[3:3];
    assign _3884 = _3882 & _3883;
    assign _3886 = _3884 ? _3748 : _856;
    assign _3892 = _3886 < _3891;
    assign _3893 = _3892 ? _3891 : _3886;
    assign _3906 = _3893 < _3905;
    assign _3907 = _3906 ? _3905 : _3893;
    assign _3783 = _3770 + _897;
    assign _3779 = _3770 == _3162;
    assign _3780 = ~ _3779;
    assign _3777 = f_changed[4:4];
    assign _3781 = _3777 & _3780;
    assign _3784 = _3781 ? _3783 : _3770;
    assign _3774 = f_changed[4:4];
    assign _3775 = ~ _3774;
    assign _3773 = f_chg_now[4:4];
    assign _3776 = _3773 & _3775;
    assign _3786 = _3776 ? _897 : _3784;
    assign _3767 = _545 == _3430;
    assign _3772 = _3767 ? _856 : _3770;
    assign _3766 = _545 == _2809;
    assign _3787 = _3766 ? _3786 : _3772;
    assign _111 = _3787;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3770 <= _856;
        else
            _3770 <= _111;
    end
    assign _3874 = f_watch[4:4];
    assign _3873 = f_changed[4:4];
    assign _3875 = _3873 & _3874;
    assign _3877 = _3875 ? _3770 : _856;
    assign _3805 = _3792 + _897;
    assign _3801 = _3792 == _3162;
    assign _3802 = ~ _3801;
    assign _3799 = f_changed[5:5];
    assign _3803 = _3799 & _3802;
    assign _3806 = _3803 ? _3805 : _3792;
    assign _3796 = f_changed[5:5];
    assign _3797 = ~ _3796;
    assign _3795 = f_chg_now[5:5];
    assign _3798 = _3795 & _3797;
    assign _3808 = _3798 ? _897 : _3806;
    assign _3789 = _545 == _3430;
    assign _3794 = _3789 ? _856 : _3792;
    assign _3788 = _545 == _2809;
    assign _3809 = _3788 ? _3808 : _3794;
    assign _112 = _3809;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3792 <= _856;
        else
            _3792 <= _112;
    end
    assign _3869 = f_watch[5:5];
    assign _3868 = f_changed[5:5];
    assign _3870 = _3868 & _3869;
    assign _3872 = _3870 ? _3792 : _856;
    assign _3878 = _3872 < _3877;
    assign _3879 = _3878 ? _3877 : _3872;
    assign _3827 = _3814 + _897;
    assign _3823 = _3814 == _3162;
    assign _3824 = ~ _3823;
    assign _3821 = f_changed[6:6];
    assign _3825 = _3821 & _3824;
    assign _3828 = _3825 ? _3827 : _3814;
    assign _3818 = f_changed[6:6];
    assign _3819 = ~ _3818;
    assign _3817 = f_chg_now[6:6];
    assign _3820 = _3817 & _3819;
    assign _3830 = _3820 ? _897 : _3828;
    assign _3811 = _545 == _3430;
    assign _3816 = _3811 ? _856 : _3814;
    assign _3810 = _545 == _2809;
    assign _3831 = _3810 ? _3830 : _3816;
    assign _113 = _3831;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3814 <= _856;
        else
            _3814 <= _113;
    end
    assign _3862 = f_watch[6:6];
    assign _3861 = f_changed[6:6];
    assign _3863 = _3861 & _3862;
    assign _3865 = _3863 ? _3814 : _856;
    assign _3849 = _3836 + _897;
    assign _3845 = _3836 == _3162;
    assign _3846 = ~ _3845;
    assign _3843 = f_changed[7:7];
    assign _3847 = _3843 & _3846;
    assign _3850 = _3847 ? _3849 : _3836;
    assign _3840 = f_changed[7:7];
    assign _3841 = ~ _3840;
    assign _3839 = f_chg_now[7:7];
    assign _3842 = _3839 & _3841;
    assign _3852 = _3842 ? _897 : _3850;
    assign _3833 = _545 == _3430;
    assign _3838 = _3833 ? _856 : _3836;
    assign _3832 = _545 == _2809;
    assign _3853 = _3832 ? _3852 : _3838;
    assign _114 = _3853;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3836 <= _856;
        else
            _3836 <= _114;
    end
    assign _3857 = f_watch[7:7];
    assign _3856 = f_changed[7:7];
    assign _3858 = _3856 & _3857;
    assign _3860 = _3858 ? _3836 : _856;
    assign _3866 = _3860 < _3865;
    assign _3867 = _3866 ? _3865 : _3860;
    assign _3880 = _3867 < _3879;
    assign _3881 = _3880 ? _3879 : _3867;
    assign _3908 = _3881 < _3907;
    assign _3909 = _3908 ? _3907 : _3881;
    assign _3910 = f_unexp_now ? _3909 : _856;
    assign _3959 = f_amb_now ? _3958 : _3910;
    assign _3854 = ts_reg[2:0];
    assign _3960 = _3854 < _3959;
    assign _3963 = _3960 ? ts_hi_m1 : _3961;
    assign _3965 = { _3963,
                     _3964 };
    assign _3966 = { _3965,
                     _1447,
                     _2858,
                     f_pins_s };
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3969 <= _4031;
        else
            _3969 <= _3966;
    end
    assign _115 = _3969;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3993 <= _4031;
        else
            if (_3992)
                _3993 <= _115;
    end
    assign _3986 = _3984 + _897;
    assign _3975 = 4'b0001;
    assign _3976 = _116 + _3975;
    assign _3974 = _116 - _3975;
    assign _3977 = _3490 ? _3976 : _3974;
    assign _2617 = 4'b1000;
    assign _2618 = _116 == _2617;
    assign _3489 = ~ _2618;
    assign _3490 = _331 & _3489;
    assign _3972 = _3490 ^ _3971;
    assign _3978 = _3972 ? _3977 : _116;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3981 <= _2772;
        else
            _3981 <= _3978;
    end
    assign _116 = _3981;
    assign _3337 = _116 == _2772;
    assign _3970 = ~ _3337;
    assign _118 = host_vlog_pop;
    assign _3971 = _118 & _3970;
    assign _3987 = _3971 ? _3986 : _3984;
    assign _119 = _3987;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3984 <= _856;
        else
            _3984 <= _119;
    end
    always @* begin
        case (_3984)
        0:
            _4036 = _3993;
        1:
            _4036 = _3999;
        2:
            _4036 = _4005;
        3:
            _4036 = _4011;
        4:
            _4036 = _4017;
        5:
            _4036 = _4023;
        6:
            _4036 = _4029;
        default:
            _4036 = _4035;
        endcase
    end
    assign _4248 = 5'b11111;
    assign _4249 = _122 == _4248;
    assign _4250 = _4042 & _4249;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4251 <= _612;
        else
            if (_4250)
                _4251 <= _334;
    end
    assign _4242 = 5'b11110;
    assign _4243 = _122 == _4242;
    assign _4244 = _4042 & _4243;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4245 <= _612;
        else
            if (_4244)
                _4245 <= _334;
    end
    assign _4236 = 5'b11101;
    assign _4237 = _122 == _4236;
    assign _4238 = _4042 & _4237;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4239 <= _612;
        else
            if (_4238)
                _4239 <= _334;
    end
    assign _4230 = 5'b11100;
    assign _4231 = _122 == _4230;
    assign _4232 = _4042 & _4231;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4233 <= _612;
        else
            if (_4232)
                _4233 <= _334;
    end
    assign _4224 = 5'b11011;
    assign _4225 = _122 == _4224;
    assign _4226 = _4042 & _4225;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4227 <= _612;
        else
            if (_4226)
                _4227 <= _334;
    end
    assign _4218 = 5'b11010;
    assign _4219 = _122 == _4218;
    assign _4220 = _4042 & _4219;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4221 <= _612;
        else
            if (_4220)
                _4221 <= _334;
    end
    assign _4212 = 5'b11001;
    assign _4213 = _122 == _4212;
    assign _4214 = _4042 & _4213;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4215 <= _612;
        else
            if (_4214)
                _4215 <= _334;
    end
    assign _4206 = 5'b11000;
    assign _4207 = _122 == _4206;
    assign _4208 = _4042 & _4207;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4209 <= _612;
        else
            if (_4208)
                _4209 <= _334;
    end
    assign _4200 = 5'b10111;
    assign _4201 = _122 == _4200;
    assign _4202 = _4042 & _4201;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4203 <= _612;
        else
            if (_4202)
                _4203 <= _334;
    end
    assign _4194 = 5'b10110;
    assign _4195 = _122 == _4194;
    assign _4196 = _4042 & _4195;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4197 <= _612;
        else
            if (_4196)
                _4197 <= _334;
    end
    assign _4188 = 5'b10101;
    assign _4189 = _122 == _4188;
    assign _4190 = _4042 & _4189;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4191 <= _612;
        else
            if (_4190)
                _4191 <= _334;
    end
    assign _4182 = 5'b10100;
    assign _4183 = _122 == _4182;
    assign _4184 = _4042 & _4183;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4185 <= _612;
        else
            if (_4184)
                _4185 <= _334;
    end
    assign _4176 = 5'b10011;
    assign _4177 = _122 == _4176;
    assign _4178 = _4042 & _4177;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4179 <= _612;
        else
            if (_4178)
                _4179 <= _334;
    end
    assign _4170 = 5'b10010;
    assign _4171 = _122 == _4170;
    assign _4172 = _4042 & _4171;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4173 <= _612;
        else
            if (_4172)
                _4173 <= _334;
    end
    assign _4164 = 5'b10001;
    assign _4165 = _122 == _4164;
    assign _4166 = _4042 & _4165;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4167 <= _612;
        else
            if (_4166)
                _4167 <= _334;
    end
    assign _4158 = 5'b10000;
    assign _4159 = _122 == _4158;
    assign _4160 = _4042 & _4159;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4161 <= _612;
        else
            if (_4160)
                _4161 <= _334;
    end
    assign _4152 = 5'b01111;
    assign _4153 = _122 == _4152;
    assign _4154 = _4042 & _4153;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4155 <= _612;
        else
            if (_4154)
                _4155 <= _334;
    end
    assign _4146 = 5'b01110;
    assign _4147 = _122 == _4146;
    assign _4148 = _4042 & _4147;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4149 <= _612;
        else
            if (_4148)
                _4149 <= _334;
    end
    assign _4140 = 5'b01101;
    assign _4141 = _122 == _4140;
    assign _4142 = _4042 & _4141;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4143 <= _612;
        else
            if (_4142)
                _4143 <= _334;
    end
    assign _4134 = 5'b01100;
    assign _4135 = _122 == _4134;
    assign _4136 = _4042 & _4135;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4137 <= _612;
        else
            if (_4136)
                _4137 <= _334;
    end
    assign _4128 = 5'b01011;
    assign _4129 = _122 == _4128;
    assign _4130 = _4042 & _4129;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4131 <= _612;
        else
            if (_4130)
                _4131 <= _334;
    end
    assign _4122 = 5'b01010;
    assign _4123 = _122 == _4122;
    assign _4124 = _4042 & _4123;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4125 <= _612;
        else
            if (_4124)
                _4125 <= _334;
    end
    assign _4116 = 5'b01001;
    assign _4117 = _122 == _4116;
    assign _4118 = _4042 & _4117;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4119 <= _612;
        else
            if (_4118)
                _4119 <= _334;
    end
    assign _4110 = 5'b01000;
    assign _4111 = _122 == _4110;
    assign _4112 = _4042 & _4111;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4113 <= _612;
        else
            if (_4112)
                _4113 <= _334;
    end
    assign _4104 = 5'b00111;
    assign _4105 = _122 == _4104;
    assign _4106 = _4042 & _4105;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4107 <= _612;
        else
            if (_4106)
                _4107 <= _334;
    end
    assign _4098 = 5'b00110;
    assign _4099 = _122 == _4098;
    assign _4100 = _4042 & _4099;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4101 <= _612;
        else
            if (_4100)
                _4101 <= _334;
    end
    assign _4092 = 5'b00101;
    assign _4093 = _122 == _4092;
    assign _4094 = _4042 & _4093;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4095 <= _612;
        else
            if (_4094)
                _4095 <= _334;
    end
    assign _4086 = 5'b00100;
    assign _4087 = _122 == _4086;
    assign _4088 = _4042 & _4087;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4089 <= _612;
        else
            if (_4088)
                _4089 <= _334;
    end
    assign _4080 = 5'b00011;
    assign _4081 = _122 == _4080;
    assign _4082 = _4042 & _4081;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4083 <= _612;
        else
            if (_4082)
                _4083 <= _334;
    end
    assign _4074 = 5'b00010;
    assign _4075 = _122 == _4074;
    assign _4076 = _4042 & _4075;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4077 <= _612;
        else
            if (_4076)
                _4077 <= _334;
    end
    assign _4069 = _122 == _3326;
    assign _4070 = _4042 & _4069;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4071 <= _612;
        else
            if (_4070)
                _4071 <= _334;
    end
    assign _4049 = f_rx_rc[4:0];
    assign _4050 = _4048 + _4049;
    assign _4044 = _122 + _3326;
    assign _4045 = _4042 ? _4044 : _122;
    assign _4051 = _332 ? _4050 : _4045;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4054 <= _3324;
        else
            _4054 <= _4051;
    end
    assign _122 = _4054;
    assign _4063 = _122 == _3324;
    assign _4064 = _4042 & _4063;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4065 <= _612;
        else
            if (_4064)
                _4065 <= _334;
    end
    assign _4058 = _4048 + _3326;
    assign _4059 = _4056 ? _4058 : _4048;
    assign _123 = _4059;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4048 <= _3324;
        else
            _4048 <= _123;
    end
    always @* begin
        case (_4048)
        0:
            _4252 = _4065;
        1:
            _4252 = _4071;
        2:
            _4252 = _4077;
        3:
            _4252 = _4083;
        4:
            _4252 = _4089;
        5:
            _4252 = _4095;
        6:
            _4252 = _4101;
        7:
            _4252 = _4107;
        8:
            _4252 = _4113;
        9:
            _4252 = _4119;
        10:
            _4252 = _4125;
        11:
            _4252 = _4131;
        12:
            _4252 = _4137;
        13:
            _4252 = _4143;
        14:
            _4252 = _4149;
        15:
            _4252 = _4155;
        16:
            _4252 = _4161;
        17:
            _4252 = _4167;
        18:
            _4252 = _4173;
        19:
            _4252 = _4179;
        20:
            _4252 = _4185;
        21:
            _4252 = _4191;
        22:
            _4252 = _4197;
        23:
            _4252 = _4203;
        24:
            _4252 = _4209;
        25:
            _4252 = _4215;
        26:
            _4252 = _4221;
        27:
            _4252 = _4227;
        28:
            _4252 = _4233;
        29:
            _4252 = _4239;
        30:
            _4252 = _4245;
        default:
            _4252 = _4251;
        endcase
    end
    assign _4253 = 32'b00000000000000000000000000000001;
    assign _4254 = ts_reg + _4253;
    assign _127 = _4254;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            ts_reg <= _2854;
        else
            ts_reg <= _127;
    end
    assign _2860 = 2'b00;
    assign _2856 = { _2839,
                     f_unexp_now };
    assign _2858 = f_amb_now ? _2860 : _2856;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2861 <= _2860;
        else
            _2861 <= _2858;
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2851 <= _585;
        else
            _2851 <= f_viol_now;
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2864 <= _2860;
        else
            _2864 <= f_winner;
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2825 <= _585;
        else
            _2825 <= _2555;
    end
    assign _4255 = _1552[60:60];
    assign _4256 = f_in_eval & _4255;
    assign _4257 = ~ _547;
    assign _4329 = _140 & _2770;
    assign _4330 = ~ _4329;
    assign _4279 = _1559[23:16];
    assign _4278 = _1552[23:16];
    assign _4280 = _1449 ? _4279 : _4278;
    assign _4276 = _2037[86:79];
    assign _4275 = _2031[86:79];
    assign _4274 = _2025[86:79];
    assign _4273 = _1478[86:79];
    always @* begin
        case (f_winner)
        0:
            _4277 = _4273;
        1:
            _4277 = _4274;
        2:
            _4277 = _4275;
        default:
            _4277 = _4276;
        endcase
    end
    assign _4281 = f_entry_now ? _4280 : _4277;
    assign _4282 = _4281 & f_a_mask;
    assign _4271 = ~ f_a_mask;
    assign _4272 = f_poe & _4271;
    assign _4283 = _4272 | _4282;
    assign _4323 = _4283 | _4322;
    assign _4324 = _4261 ? _4323 : f_poe;
    assign _4326 = _508 ? _612 : _4324;
    assign _4328 = _539 ? _612 : _4326;
    assign _137 = _4328;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_poe <= _612;
        else
            f_poe <= _137;
    end
    assign _4331 = f_poe & _4330;
    assign _140 = host_open_drain;
    assign _7078 = ~ _140;
    always @* begin
        case (_2759)
        0:
            _2768 = f_lane0_ck;
        1:
            _2768 = f_lane1_ck;
        default:
            _2768 = _2760;
        endcase
    end
    assign _2766 = f_lane1_out & _2760;
    assign _2765 = ~ f_lane1_out;
    assign _2763 = ~ f_lane0_out;
    assign _2764 = _2763 & _2760;
    assign _2762 = f_lane0_out & _2760;
    assign _2761 = ~ f_lane0_out;
    assign _2760 = f_pout[0:0];
    assign _2759 = _518[2:0];
    always @* begin
        case (_2759)
        0:
            _2767 = _2760;
        1:
            _2767 = f_lane0_out;
        2:
            _2767 = _2761;
        3:
            _2767 = _2762;
        4:
            _2767 = _2764;
        5:
            _2767 = f_lane1_out;
        6:
            _2767 = _2765;
        default:
            _2767 = _2766;
        endcase
    end
    assign _2758 = _520[0:0];
    assign _2769 = _2758 ? _2768 : _2767;
    always @* begin
        case (_2747)
        0:
            _2756 = f_lane0_ck;
        1:
            _2756 = f_lane1_ck;
        default:
            _2756 = _2748;
        endcase
    end
    assign _2754 = f_lane1_out & _2748;
    assign _2753 = ~ f_lane1_out;
    assign _2751 = ~ f_lane0_out;
    assign _2752 = _2751 & _2748;
    assign _2750 = f_lane0_out & _2748;
    assign _2749 = ~ f_lane0_out;
    assign _2748 = f_pout[1:1];
    assign _2747 = _518[5:3];
    always @* begin
        case (_2747)
        0:
            _2755 = _2748;
        1:
            _2755 = f_lane0_out;
        2:
            _2755 = _2749;
        3:
            _2755 = _2750;
        4:
            _2755 = _2752;
        5:
            _2755 = f_lane1_out;
        6:
            _2755 = _2753;
        default:
            _2755 = _2754;
        endcase
    end
    assign _2746 = _520[1:1];
    assign _2757 = _2746 ? _2756 : _2755;
    always @* begin
        case (_2735)
        0:
            _2744 = f_lane0_ck;
        1:
            _2744 = f_lane1_ck;
        default:
            _2744 = _2736;
        endcase
    end
    assign _2742 = f_lane1_out & _2736;
    assign _2741 = ~ f_lane1_out;
    assign _2739 = ~ f_lane0_out;
    assign _2740 = _2739 & _2736;
    assign _2738 = f_lane0_out & _2736;
    assign _2737 = ~ f_lane0_out;
    assign _2736 = f_pout[2:2];
    assign _2735 = _518[8:6];
    always @* begin
        case (_2735)
        0:
            _2743 = _2736;
        1:
            _2743 = f_lane0_out;
        2:
            _2743 = _2737;
        3:
            _2743 = _2738;
        4:
            _2743 = _2740;
        5:
            _2743 = f_lane1_out;
        6:
            _2743 = _2741;
        default:
            _2743 = _2742;
        endcase
    end
    assign _2734 = _520[2:2];
    assign _2745 = _2734 ? _2744 : _2743;
    always @* begin
        case (_2723)
        0:
            _2732 = f_lane0_ck;
        1:
            _2732 = f_lane1_ck;
        default:
            _2732 = _2724;
        endcase
    end
    assign _2730 = f_lane1_out & _2724;
    assign _2729 = ~ f_lane1_out;
    assign _2727 = ~ f_lane0_out;
    assign _2728 = _2727 & _2724;
    assign _2726 = f_lane0_out & _2724;
    assign _2725 = ~ f_lane0_out;
    assign _2724 = f_pout[3:3];
    assign _2723 = _518[11:9];
    always @* begin
        case (_2723)
        0:
            _2731 = _2724;
        1:
            _2731 = f_lane0_out;
        2:
            _2731 = _2725;
        3:
            _2731 = _2726;
        4:
            _2731 = _2728;
        5:
            _2731 = f_lane1_out;
        6:
            _2731 = _2729;
        default:
            _2731 = _2730;
        endcase
    end
    assign _2722 = _520[3:3];
    assign _2733 = _2722 ? _2732 : _2731;
    always @* begin
        case (_2711)
        0:
            _2720 = f_lane0_ck;
        1:
            _2720 = f_lane1_ck;
        default:
            _2720 = _2712;
        endcase
    end
    assign _2718 = f_lane1_out & _2712;
    assign _2717 = ~ f_lane1_out;
    assign _2715 = ~ f_lane0_out;
    assign _2716 = _2715 & _2712;
    assign _2714 = f_lane0_out & _2712;
    assign _2713 = ~ f_lane0_out;
    assign _2712 = f_pout[4:4];
    assign _2711 = _518[14:12];
    always @* begin
        case (_2711)
        0:
            _2719 = _2712;
        1:
            _2719 = f_lane0_out;
        2:
            _2719 = _2713;
        3:
            _2719 = _2714;
        4:
            _2719 = _2716;
        5:
            _2719 = f_lane1_out;
        6:
            _2719 = _2717;
        default:
            _2719 = _2718;
        endcase
    end
    assign _2710 = _520[4:4];
    assign _2721 = _2710 ? _2720 : _2719;
    always @* begin
        case (_2699)
        0:
            _2708 = f_lane0_ck;
        1:
            _2708 = f_lane1_ck;
        default:
            _2708 = _2700;
        endcase
    end
    assign _2706 = f_lane1_out & _2700;
    assign _2705 = ~ f_lane1_out;
    assign _2703 = ~ f_lane0_out;
    assign _2704 = _2703 & _2700;
    assign _2702 = f_lane0_out & _2700;
    assign _2701 = ~ f_lane0_out;
    assign _2700 = f_pout[5:5];
    assign _2699 = _518[17:15];
    always @* begin
        case (_2699)
        0:
            _2707 = _2700;
        1:
            _2707 = f_lane0_out;
        2:
            _2707 = _2701;
        3:
            _2707 = _2702;
        4:
            _2707 = _2704;
        5:
            _2707 = f_lane1_out;
        6:
            _2707 = _2705;
        default:
            _2707 = _2706;
        endcase
    end
    assign _2698 = _520[5:5];
    assign _2709 = _2698 ? _2708 : _2707;
    always @* begin
        case (_2687)
        0:
            _2696 = f_lane0_ck;
        1:
            _2696 = f_lane1_ck;
        default:
            _2696 = _2688;
        endcase
    end
    assign _2694 = f_lane1_out & _2688;
    assign _2693 = ~ f_lane1_out;
    assign _2691 = ~ f_lane0_out;
    assign _2692 = _2691 & _2688;
    assign _2690 = f_lane0_out & _2688;
    assign _2689 = ~ f_lane0_out;
    assign _2688 = f_pout[6:6];
    assign _2687 = _518[20:18];
    always @* begin
        case (_2687)
        0:
            _2695 = _2688;
        1:
            _2695 = f_lane0_out;
        2:
            _2695 = _2689;
        3:
            _2695 = _2690;
        4:
            _2695 = _2692;
        5:
            _2695 = f_lane1_out;
        6:
            _2695 = _2693;
        default:
            _2695 = _2694;
        endcase
    end
    assign _2686 = _520[6:6];
    assign _2697 = _2686 ? _2696 : _2695;
    assign _4350 = _1364 & _142;
    assign _142 = host_lane1_cpha;
    assign _4348 = ~ _142;
    assign _4349 = f_strobe1 ? _4348 : _2682;
    assign _4351 = _4339 ? _4350 : _4349;
    assign _4353 = _4334 ? _585 : _4351;
    assign _143 = _4353;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2682 <= _585;
        else
            _2682 <= _143;
    end
    assign _145 = host_lane1_cpol;
    assign f_lane1_ck = _145 ^ _2682;
    assign _4372 = _1248 & _147;
    assign _147 = host_lane0_cpha;
    assign _4370 = ~ _147;
    assign _4371 = f_strobe0 ? _4370 : _2678;
    assign _4373 = _4361 ? _4372 : _4371;
    assign _4375 = _4356 ? _585 : _4373;
    assign _148 = _4375;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2678 <= _585;
        else
            _2678 <= _148;
    end
    assign _150 = host_lane0_cpol;
    assign f_lane0_ck = _150 ^ _2678;
    always @* begin
        case (_2664)
        0:
            _2684 = f_lane0_ck;
        1:
            _2684 = f_lane1_ck;
        default:
            _2684 = _2668;
        endcase
    end
    assign _2674 = f_lane1_out & _2668;
    assign _2673 = ~ f_lane1_out;
    assign _2671 = ~ f_lane0_out;
    assign _2672 = _2671 & _2668;
    assign _2670 = f_lane0_out & _2668;
    assign _2669 = ~ f_lane0_out;
    assign _7069 = _7068[3:0];
    assign _7071 = { _7069,
                     _2772 };
    assign _7065 = _7064[5:0];
    assign _7067 = { _7065,
                     _2860 };
    assign _7061 = f_tx_sr[6:0];
    assign _7063 = { _7061,
                     _585 };
    assign _7060 = f_w_tx_pin[0:0];
    assign _7064 = _7060 ? _7063 : f_tx_sr;
    assign _7059 = f_w_tx_pin[1:1];
    assign _7068 = _7059 ? _7067 : _7064;
    assign _7058 = f_w_tx_pin[2:2];
    assign _7072 = _7058 ? _7071 : _7068;
    assign _7073 = _7072 & _4322;
    assign _4318 = _4317[3:0];
    assign _4320 = { _4318,
                     _2772 };
    assign _4314 = _4313[5:0];
    assign _4316 = { _4314,
                     _2860 };
    assign _4310 = _4309[6:0];
    assign _4312 = { _4310,
                     _585 };
    assign _4307 = 8'b00001111;
    assign _4306 = 8'b00000011;
    always @* begin
        case (_4304)
        0:
            _4309 = _1296;
        1:
            _4309 = _4306;
        2:
            _4309 = _4307;
        default:
            _4309 = _1292;
        endcase
    end
    assign _4299 = f_w_tx_pin[0:0];
    assign _4313 = _4299 ? _4312 : _4309;
    assign _4298 = f_w_tx_pin[1:1];
    assign _4317 = _4298 ? _4316 : _4313;
    assign _4297 = f_w_tx_pin[2:2];
    assign _4321 = _4297 ? _4320 : _4317;
    assign _4284 = ~ f_entry_now;
    assign f_a_tx_en = _4284 & _4289;
    assign _4322 = f_a_tx_en ? _4321 : _612;
    assign _7056 = ~ _4322;
    assign _7051 = _1559[15:8];
    assign _7050 = _1552[15:8];
    assign _7052 = _1449 ? _7051 : _7050;
    assign _7048 = _2037[78:71];
    assign _7047 = _2031[78:71];
    assign _7046 = _2025[78:71];
    assign _7045 = _1478[78:71];
    always @* begin
        case (f_winner)
        0:
            _7049 = _7045;
        1:
            _7049 = _7046;
        2:
            _7049 = _7047;
        default:
            _7049 = _7048;
        endcase
    end
    assign _7053 = f_entry_now ? _7052 : _7049;
    assign _7054 = _7053 & f_a_mask;
    assign _4268 = _1559[7:0];
    assign _4267 = _1552[7:0];
    assign _4269 = _1449 ? _4268 : _4267;
    assign _4265 = _2037[70:63];
    assign _4264 = _2031[70:63];
    assign _4263 = _2025[70:63];
    assign _4262 = _1478[70:63];
    always @* begin
        case (f_winner)
        0:
            _4266 = _4262;
        1:
            _4266 = _4263;
        2:
            _4266 = _4264;
        default:
            _4266 = _4265;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4269 : _4266;
    assign _7043 = ~ f_a_mask;
    assign _7044 = f_pout & _7043;
    assign _7055 = _7044 | _7054;
    assign _7057 = _7055 & _7056;
    assign _7074 = _7057 | _7073;
    assign _4259 = _1966 == _2860;
    assign f_drive = _4259 | _1968;
    assign _4261 = f_act_en & f_drive;
    assign _7075 = _4261 ? _7074 : f_pout;
    assign _152 = host_cover_en;
    assign _154 = host_trace_en;
    assign _537 = _154 & _152;
    assign _538 = ~ _537;
    assign _533 = { gnd,
                    _493 };
    assign _534 = _533 < _531;
    assign _528 = { gnd,
                    _162 };
    assign _532 = _528 < _531;
    assign _535 = _532 & _534;
    assign _156 = host_crc_expect;
    assign _7036 = 32'b11111111111111111111111111111111;
    assign _4490 = 32'b11101101101110001000001100100000;
    assign _4488 = _4482[31:1];
    assign _4489 = { _585,
                     _4488 };
    assign _4491 = _4489 ^ _4490;
    assign _4485 = _4482[31:1];
    assign _4486 = { _585,
                     _4485 };
    assign _4478 = _4472[31:1];
    assign _4479 = { _585,
                     _4478 };
    assign _4481 = _4479 ^ _4490;
    assign _4475 = _4472[31:1];
    assign _4476 = { _585,
                     _4475 };
    assign _4468 = _4462[31:1];
    assign _4469 = { _585,
                     _4468 };
    assign _4471 = _4469 ^ _4490;
    assign _4465 = _4462[31:1];
    assign _4466 = { _585,
                     _4465 };
    assign _4458 = _4452[31:1];
    assign _4459 = { _585,
                     _4458 };
    assign _4461 = _4459 ^ _4490;
    assign _4455 = _4452[31:1];
    assign _4456 = { _585,
                     _4455 };
    assign _4448 = _4442[31:1];
    assign _4449 = { _585,
                     _4448 };
    assign _4451 = _4449 ^ _4490;
    assign _4445 = _4442[31:1];
    assign _4446 = { _585,
                     _4445 };
    assign _4438 = _4432[31:1];
    assign _4439 = { _585,
                     _4438 };
    assign _4441 = _4439 ^ _4490;
    assign _4435 = _4432[31:1];
    assign _4436 = { _585,
                     _4435 };
    assign _4428 = _4422[31:1];
    assign _4429 = { _585,
                     _4428 };
    assign _4431 = _4429 ^ _4490;
    assign _4425 = _4422[31:1];
    assign _4426 = { _585,
                     _4425 };
    assign _4418 = _4412[31:1];
    assign _4419 = { _585,
                     _4418 };
    assign _4421 = _4419 ^ _4490;
    assign _4415 = _4412[31:1];
    assign _4416 = { _585,
                     _4415 };
    assign _4409 = _282[127:120];
    assign _4408 = _282[119:112];
    assign _4407 = _282[111:104];
    assign _4406 = _282[103:96];
    assign _4405 = _282[95:88];
    assign _4404 = _282[87:80];
    assign _4403 = _282[79:72];
    assign _4402 = _282[71:64];
    assign _4401 = _282[63:56];
    assign _4400 = _282[55:48];
    assign _4399 = _282[47:40];
    assign _4398 = _282[39:32];
    assign _4397 = _282[31:24];
    assign _4396 = _282[23:16];
    assign _4395 = _282[15:8];
    assign _4394 = _282[7:0];
    assign _4391 = f_sw_cnt[3:0];
    assign _4393 = _4391 - _3975;
    always @* begin
        case (_4393)
        0:
            _4410 = _4394;
        1:
            _4410 = _4395;
        2:
            _4410 = _4396;
        3:
            _4410 = _4397;
        4:
            _4410 = _4398;
        5:
            _4410 = _4399;
        6:
            _4410 = _4400;
        7:
            _4410 = _4401;
        8:
            _4410 = _4402;
        9:
            _4410 = _4403;
        10:
            _4410 = _4404;
        11:
            _4410 = _4405;
        12:
            _4410 = _4406;
        13:
            _4410 = _4407;
        14:
            _4410 = _4408;
        default:
            _4410 = _4409;
        endcase
    end
    assign _4411 = { _3343,
                     _4410 };
    assign _4388 = f_sw_cnt == _3374;
    assign _4389 = ~ _4388;
    assign _4493 = _4389 ? _4492 : _4383;
    assign _4383 = _4378 ? _7036 : _4381;
    assign _4494 = f_sweeping ? _4493 : _4383;
    assign _157 = _4494;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4381 <= _7036;
        else
            _4381 <= _157;
    end
    assign _4412 = _4381 ^ _4411;
    assign _4413 = _4412[0:0];
    assign _4422 = _4413 ? _4421 : _4416;
    assign _4423 = _4422[0:0];
    assign _4432 = _4423 ? _4431 : _4426;
    assign _4433 = _4432[0:0];
    assign _4442 = _4433 ? _4441 : _4436;
    assign _4443 = _4442[0:0];
    assign _4452 = _4443 ? _4451 : _4446;
    assign _4453 = _4452[0:0];
    assign _4462 = _4453 ? _4461 : _4456;
    assign _4463 = _4462[0:0];
    assign _4472 = _4463 ? _4471 : _4466;
    assign _4473 = _4472[0:0];
    assign _4482 = _4473 ? _4481 : _4476;
    assign _4483 = _4482[0:0];
    assign _4492 = _4483 ? _4491 : _4486;
    assign _7037 = _4492 ^ _7036;
    assign f_sw_match = _7037 == _156;
    assign _7039 = f_sw_last ? f_sw_match : _7035;
    assign _7041 = _7023 ? _585 : _7039;
    assign _7030 = f_store_we | _159;
    assign _7031 = _7030 | f_spec_we;
    assign _7033 = _7031 ? _585 : f_image_valid;
    assign _7035 = _4378 ? _585 : _7033;
    assign f_sw_last = f_sw_cnt == _3154;
    assign _7026 = f_sw_last ? _585 : _7019;
    assign _159 = host_crc_expect_we;
    assign _7020 = _515 | _481;
    assign _7021 = _7020 | _159;
    assign _7022 = _7021 | f_spec_we;
    assign _7023 = f_sweeping & _7022;
    assign _7028 = _7023 ? _585 : _7026;
    assign _4377 = ~ f_sweeping;
    assign _7012 = f_entry_now ? _3430 : _545;
    assign _7008 = _6937 ? _2809 : _545;
    assign _6999 = f_policy == _2781;
    assign _7001 = _6999 ? _2860 : _545;
    assign _6998 = f_policy == _3430;
    assign _7003 = _6998 ? _2809 : _7001;
    assign _6997 = f_policy == _2860;
    assign _7005 = _6997 ? _2860 : _7003;
    assign _7006 = f_viol_now ? _7005 : _545;
    assign _2550 = f_chgmask3 & f_multi_eff;
    assign _2552 = _2550 == _612;
    assign _2543 = _2495 == _3356;
    assign _2538 = 16'b0000000000000000;
    assign _2539 = _2495 == _2538;
    assign _2540 = _2539 & _2520;
    assign _2537 = _2407 == _2491;
    assign _2541 = _2537 | _2540;
    assign _2544 = _2406 ? _2543 : _2541;
    assign _2534 = _1995[3:0];
    assign _2536 = _2534 == _2772;
    assign _2545 = _2536 | _2544;
    assign _2532 = _2495 == _3356;
    assign _2528 = _2495 == _2538;
    assign _2529 = _2528 & _2520;
    assign _2526 = _2407 == _2491;
    assign _2530 = _2526 | _2529;
    assign _2533 = _2406 ? _2532 : _2530;
    assign _2524 = _2475 == _3356;
    assign _2519 = { _3374,
                     f_adjage3 };
    assign _2520 = _2404 < _2519;
    assign _2514 = _2475 == _2538;
    assign _2521 = _2514 & _2520;
    assign _2512 = _2407 == _2472;
    assign _2522 = _2512 | _2521;
    assign _2525 = _2406 ? _2524 : _2522;
    assign _2511 = _2037[104:103];
    always @* begin
        case (_2511)
        0:
            _2546 = vdd;
        1:
            _2546 = _2525;
        2:
            _2546 = _2533;
        default:
            _2546 = _2545;
        endcase
    end
    assign _2510 = ~ _1968;
    assign _2547 = _2510 | _2546;
    assign _2495 = _2037[57:42];
    assign _2497 = _2495 == _3356;
    assign _2490 = 17'b00000000000000000;
    assign _2485 = _2417[73:58];
    assign _2483 = _282[73:58];
    assign _2482 = _1467[73:58];
    assign _2480 = f_beat_r == _859;
    assign _2481 = f_in_fetch & _2480;
    assign _2484 = _2481 ? _2483 : _2482;
    assign _2486 = _1521 ? _2485 : _2484;
    assign _2487 = { gnd,
                     _2486 };
    assign _2488 = _2487 + _2468;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2491 <= _2490;
        else
            _2491 <= _2488;
    end
    assign _2492 = _2491 < _2407;
    assign _2493 = ~ _2492;
    assign _2475 = _2037[41:26];
    assign _2477 = _2475 == _2538;
    assign _2421 = 14'b00000000000000;
    assign _2468 = { _2421,
                     _2467 };
    assign _2418 = _2417[57:42];
    assign _2412 = _282[57:42];
    assign _2411 = _1467[57:42];
    assign _2409 = f_beat_r == _859;
    assign _2410 = f_in_fetch & _2409;
    assign _2413 = _2410 ? _2412 : _2411;
    assign _2419 = _1521 ? _2418 : _2413;
    assign _2420 = { gnd,
                     _2419 };
    assign _2469 = _2420 + _2468;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2472 <= _2490;
        else
            _2472 <= _2469;
    end
    assign _2407 = { gnd,
                     _2404 };
    assign _2473 = _2407 < _2472;
    assign _2474 = ~ _2473;
    assign _2478 = _2474 | _2477;
    assign _2494 = _2478 & _2493;
    assign _2403 = _2037[25:24];
    always @* begin
        case (_2403)
        0:
            _2404 = f_clk0;
        1:
            _2404 = _1511;
        2:
            _2404 = _1514;
        default:
            _2404 = _1514;
        endcase
    end
    assign _2406 = _2404 == _3356;
    assign _2498 = _2406 ? _2497 : _2494;
    assign _2397 = f_changed_all & f_chgmask3;
    assign _2399 = _2397 == _612;
    assign _2400 = ~ _2399;
    assign _2396 = f_chgmask3 == _612;
    assign _2401 = _2396 | _2400;
    assign _2390 = _2037[7:0];
    assign _2388 = _2037[15:8];
    assign _2389 = f_pins_s ^ _2388;
    assign _2391 = _2389 & _2390;
    assign _2393 = _2391 == _612;
    assign _2394 = f_valid3 & _2393;
    assign _2402 = _2394 & _2401;
    assign _2499 = _2402 & _2498;
    assign _2509 = _2499 & _2508;
    assign _2548 = _2509 & _2547;
    assign _2549 = f_in_eval & _2548;
    assign _2553 = _2549 & _2552;
    assign f_fire3 = _2553 & _2052;
    assign _2017 = f_chgmask0 & f_multi_eff;
    assign _2019 = _2017 == _612;
    assign _2005 = _1886 == _3356;
    assign _2001 = _1886 == _2538;
    assign _2002 = _2001 & _1979;
    assign _1999 = _1518 == _1882;
    assign _2003 = _1999 | _2002;
    assign _2006 = _1517 ? _2005 : _2003;
    assign _1996 = _1995[3:0];
    assign _1998 = _1996 == _2772;
    assign _2007 = _1998 | _2006;
    assign _1991 = _1886 == _3356;
    assign _1987 = _1886 == _2538;
    assign _1988 = _1987 & _1979;
    assign _1985 = _1518 == _1882;
    assign _1989 = _1985 | _1988;
    assign _1992 = _1517 ? _1991 : _1989;
    assign _1983 = _1866 == _3356;
    assign _1978 = { _3374,
                     f_adjage0 };
    assign _1979 = _1515 < _1978;
    assign _1973 = _1866 == _2538;
    assign _1980 = _1973 & _1979;
    assign _1971 = _1518 == _1863;
    assign _1981 = _1971 | _1980;
    assign _1984 = _1517 ? _1983 : _1981;
    assign _1970 = _1478[104:103];
    always @* begin
        case (_1970)
        0:
            _2008 = vdd;
        1:
            _2008 = _1984;
        2:
            _2008 = _1992;
        default:
            _2008 = _2007;
        endcase
    end
    assign _1969 = ~ _1968;
    assign _2009 = _1969 | _2008;
    assign _1886 = _1478[57:42];
    assign _1888 = _1886 == _3356;
    assign _1876 = f_shadow0[121:106];
    assign _1874 = _282[121:106];
    assign _1873 = _1476[121:106];
    assign _1871 = f_beat_r == _897;
    assign _1872 = f_in_fetch & _1871;
    assign _1875 = _1872 ? _1874 : _1873;
    assign _1877 = _1521 ? _1876 : _1875;
    assign _1878 = { gnd,
                     _1877 };
    assign _1879 = _1878 + _1859;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1882 <= _2490;
        else
            _1882 <= _1879;
    end
    assign _1883 = _1882 < _1518;
    assign _1884 = ~ _1883;
    assign _1866 = _1478[41:26];
    assign _1868 = _1866 == _2538;
    assign _1859 = { _2421,
                     _1858 };
    assign _1531 = f_shadow0[105:90];
    assign _1526 = _282[105:90];
    assign _1525 = _1476[105:90];
    assign _1523 = f_beat_r == _897;
    assign _1524 = f_in_fetch & _1523;
    assign _1527 = _1524 ? _1526 : _1525;
    assign _1532 = _1521 ? _1531 : _1527;
    assign _1533 = { gnd,
                     _1532 };
    assign _1860 = _1533 + _1859;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1863 <= _2490;
        else
            _1863 <= _1860;
    end
    assign _1518 = { gnd,
                     _1515 };
    assign _1864 = _1518 < _1863;
    assign _1865 = ~ _1864;
    assign _1869 = _1865 | _1868;
    assign _1885 = _1869 & _1884;
    assign _1505 = _1478[25:24];
    always @* begin
        case (_1505)
        0:
            _1515 = f_clk0;
        1:
            _1515 = _1511;
        2:
            _1515 = _1514;
        default:
            _1515 = _1514;
        endcase
    end
    assign _1517 = _1515 == _3356;
    assign _1889 = _1517 ? _1888 : _1885;
    assign _1499 = f_changed_all & f_chgmask0;
    assign _1501 = _1499 == _612;
    assign _1502 = ~ _1501;
    assign _1489 = f_chgmask0 == _612;
    assign _1503 = _1489 | _1502;
    assign _1482 = _1478[7:0];
    assign _1480 = _1478[15:8];
    assign _1481 = f_pins_s ^ _1480;
    assign _1483 = _1481 & _1482;
    assign _1485 = _1483 == _612;
    assign _1466 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6987 = f_beat_r == _859;
    assign _6988 = _6987 ? _282 : _1467;
    assign _6979 = f_beat_r + _897;
    assign _6981 = _1449 ? _856 : _6979;
    assign _6975 = _6937 ? _856 : f_beat_r;
    assign _6970 = f_policy == _3430;
    assign _6972 = _6970 ? _856 : f_beat_r;
    assign _2842 = f_changed_all & f_watch;
    assign _2844 = _2842 == _612;
    assign _2845 = ~ _2844;
    assign _2840 = ~ _2555;
    assign _2841 = f_in_eval & _2840;
    assign f_unexp_now = _2841 & _2845;
    assign _4498 = ~ f_amb_now;
    assign _4499 = _2839 & _4498;
    assign _4501 = _4499 ? _587 : _4497;
    assign _4502 = _2555 ? _4497 : _4501;
    assign _4497 = f_act_en ? _585 : _2837;
    assign _4495 = _545 == _3430;
    assign _4503 = _4495 ? _4502 : _4497;
    assign _160 = _4503;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2837 <= _585;
        else
            _2837 <= _160;
    end
    assign _2838 = ~ _2837;
    assign _6964 = { _3374,
                     _4553 };
    assign _6960 = _1557 & f_tick;
    assign _6959 = 15'b000000000000000;
    assign _6961 = { _6959,
                     _6960 };
    assign _6956 = 16'b0000000000000001;
    assign _6957 = f_clk0 + _6956;
    assign _6953 = f_clk0 == _3356;
    assign _6954 = ~ _6953;
    assign _6955 = f_tick & _6954;
    assign _6958 = _6955 ? _6957 : f_clk0;
    assign _6950 = f_ent_rst[0:0];
    assign _6951 = f_pre_fix & _6950;
    assign _6962 = _6951 ? _6961 : _6958;
    assign _6948 = f_a_rst[0:0];
    assign _1455 = f_pf_got == _3168;
    assign _1459 = _1455 & f_pf_infl;
    assign _1453 = f_pf_got[2:2];
    assign _1460 = _1453 | _1459;
    assign _1448 = f_pf_loc == _1447;
    assign _4693 = _4692 == f_pf_loc;
    assign _4694 = ~ _4693;
    assign _4670 = ~ f_pf_on;
    assign _4695 = _4670 | _4694;
    assign _1446 = 6'b000000;
    assign _162 = host_start_loc;
    assign _2382 = f_chgmask2 & f_multi_eff;
    assign _2384 = _2382 == _612;
    assign _2375 = _2327 == _3356;
    assign _2371 = _2327 == _2538;
    assign _2372 = _2371 & _2352;
    assign _2369 = _2240 == _2323;
    assign _2373 = _2369 | _2372;
    assign _2376 = _2239 ? _2375 : _2373;
    assign _2366 = _1995[3:0];
    assign _2368 = _2366 == _2772;
    assign _2377 = _2368 | _2376;
    assign _2364 = _2327 == _3356;
    assign _2360 = _2327 == _2538;
    assign _2361 = _2360 & _2352;
    assign _2358 = _2240 == _2323;
    assign _2362 = _2358 | _2361;
    assign _2365 = _2239 ? _2364 : _2362;
    assign _2356 = _2307 == _3356;
    assign _2351 = { _3374,
                     f_adjage2 };
    assign _2352 = _2237 < _2351;
    assign _2346 = _2307 == _2538;
    assign _2353 = _2346 & _2352;
    assign _2344 = _2240 == _2304;
    assign _2354 = _2344 | _2353;
    assign _2357 = _2239 ? _2356 : _2354;
    assign _2343 = _2031[104:103];
    always @* begin
        case (_2343)
        0:
            _2378 = vdd;
        1:
            _2378 = _2357;
        2:
            _2378 = _2365;
        default:
            _2378 = _2377;
        endcase
    end
    assign _2342 = ~ _1968;
    assign _2379 = _2342 | _2378;
    assign _2327 = _2031[57:42];
    assign _2329 = _2327 == _3356;
    assign _2317 = f_shadow2[89:74];
    assign _2315 = _282[89:74];
    assign _2314 = _1470[89:74];
    assign _2312 = f_beat_r == _3168;
    assign _2313 = f_in_fetch & _2312;
    assign _2316 = _2313 ? _2315 : _2314;
    assign _2318 = _1521 ? _2317 : _2316;
    assign _2319 = { gnd,
                     _2318 };
    assign _2320 = _2319 + _2300;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2323 <= _2490;
        else
            _2323 <= _2320;
    end
    assign _2324 = _2323 < _2240;
    assign _2325 = ~ _2324;
    assign _2307 = _2031[41:26];
    assign _2309 = _2307 == _2538;
    assign _2300 = { _2421,
                     _2299 };
    assign _2250 = f_shadow2[73:58];
    assign _2245 = _282[73:58];
    assign _2244 = _1470[73:58];
    assign _2242 = f_beat_r == _3168;
    assign _2243 = f_in_fetch & _2242;
    assign _2246 = _2243 ? _2245 : _2244;
    assign _2251 = _1521 ? _2250 : _2246;
    assign _2252 = { gnd,
                     _2251 };
    assign _2301 = _2252 + _2300;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2304 <= _2490;
        else
            _2304 <= _2301;
    end
    assign _2240 = { gnd,
                     _2237 };
    assign _2305 = _2240 < _2304;
    assign _2306 = ~ _2305;
    assign _2310 = _2306 | _2309;
    assign _2326 = _2310 & _2325;
    assign _2236 = _2031[25:24];
    always @* begin
        case (_2236)
        0:
            _2237 = f_clk0;
        1:
            _2237 = _1511;
        2:
            _2237 = _1514;
        default:
            _2237 = _1514;
        endcase
    end
    assign _2239 = _2237 == _3356;
    assign _2330 = _2239 ? _2329 : _2326;
    assign _2230 = f_changed_all & f_chgmask2;
    assign _2232 = _2230 == _612;
    assign _2233 = ~ _2232;
    assign _2229 = f_chgmask2 == _612;
    assign _2234 = _2229 | _2233;
    assign _2223 = _2031[7:0];
    assign _2221 = _2031[15:8];
    assign _2222 = f_pins_s ^ _2221;
    assign _2224 = _2222 & _2223;
    assign _2226 = _2224 == _612;
    assign _2227 = f_valid2 & _2226;
    assign _2235 = _2227 & _2234;
    assign _2331 = _2235 & _2330;
    assign _2341 = _2331 & _2340;
    assign _2380 = _2341 & _2379;
    assign _2381 = f_in_eval & _2380;
    assign _2385 = _2381 & _2384;
    assign f_fire2 = _2385 & _2052;
    assign _2559 = f_fire2 ? _3430 : _2781;
    assign _2051 = f_policy == _2809;
    assign _2041 = f_valid3 ? f_chgmask3 : _612;
    assign _2035 = f_valid2 ? f_chgmask2 : _612;
    assign _2029 = f_valid1 ? f_chgmask1 : _612;
    assign _2023 = f_valid0 ? f_chgmask0 : _612;
    assign _2024 = f_watch | _2023;
    assign _2030 = _2024 | _2029;
    assign _2036 = _2030 | _2035;
    assign f_relevant = _2036 | _2041;
    assign _2043 = f_multi_eff & f_relevant;
    assign _2045 = _2043 == _612;
    assign _2046 = ~ _2045;
    assign f_amb_now = f_in_eval & _2046;
    assign _2048 = ~ f_amb_now;
    assign _2052 = _2048 | _2051;
    assign _2015 = f_changed & f_chg_now;
    assign _4508 = f_changed & f_chg_now;
    assign _4509 = _2014 | _4508;
    assign _4505 = _545 == _3430;
    assign _4507 = _4505 ? _612 : _2014;
    assign _4504 = _545 == _2809;
    assign _4510 = _4504 ? _4509 : _4507;
    assign _4512 = _539 ? _612 : _4510;
    assign _163 = _4512;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2014 <= _612;
        else
            _2014 <= _163;
    end
    assign f_multi_eff = _2014 | _2015;
    assign _2215 = f_chgmask1 & f_multi_eff;
    assign _2217 = _2215 == _612;
    assign _2208 = _2160 == _3356;
    assign _2204 = _2160 == _2538;
    assign _2205 = _2204 & _2185;
    assign _2202 = _2073 == _2156;
    assign _2206 = _2202 | _2205;
    assign _2209 = _2072 ? _2208 : _2206;
    assign _1993 = 16'b1010110011100001;
    assign _4517 = _1995[10:10];
    assign _4516 = _1995[12:12];
    assign _4518 = _4516 ^ _4517;
    assign _4515 = _1995[13:13];
    assign _4519 = _4515 ^ _4518;
    assign _4514 = _1995[15:15];
    assign _4520 = _4514 ^ _4519;
    assign _4513 = _1995[14:0];
    assign _4521 = { _4513,
                     _4520 };
    assign _164 = _4521;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1995 <= _1993;
        else
            _1995 <= _164;
    end
    assign _2199 = _1995[3:0];
    assign _2201 = _2199 == _2772;
    assign _2210 = _2201 | _2209;
    assign _2197 = _2160 == _3356;
    assign _2193 = _2160 == _2538;
    assign _2194 = _2193 & _2185;
    assign _2191 = _2073 == _2156;
    assign _2195 = _2191 | _2194;
    assign _2198 = _2072 ? _2197 : _2195;
    assign _2189 = _2140 == _3356;
    assign _2184 = { _3374,
                     f_adjage1 };
    assign _2185 = _2070 < _2184;
    assign _2179 = _2140 == _2538;
    assign _2186 = _2179 & _2185;
    assign _2177 = _2073 == _2137;
    assign _2187 = _2177 | _2186;
    assign _2190 = _2072 ? _2189 : _2187;
    assign _2176 = _2025[104:103];
    always @* begin
        case (_2176)
        0:
            _2211 = vdd;
        1:
            _2211 = _2190;
        2:
            _2211 = _2198;
        default:
            _2211 = _2210;
        endcase
    end
    assign _166 = host_role;
    assign _4522 = _539 ? _166 : _1966;
    assign _167 = _4522;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1966 <= _2860;
        else
            _1966 <= _167;
    end
    assign _1968 = _1966 == _3430;
    assign _2175 = ~ _1968;
    assign _2212 = _2175 | _2211;
    assign _2160 = _2025[57:42];
    assign _2162 = _2160 == _3356;
    assign _2150 = f_shadow1[105:90];
    assign _2148 = _282[105:90];
    assign _2147 = _1473[105:90];
    assign _2145 = f_beat_r == _858;
    assign _2146 = f_in_fetch & _2145;
    assign _2149 = _2146 ? _2148 : _2147;
    assign _2151 = _1521 ? _2150 : _2149;
    assign _2152 = { gnd,
                     _2151 };
    assign _2153 = _2152 + _2133;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2156 <= _2490;
        else
            _2156 <= _2153;
    end
    assign _2157 = _2156 < _2073;
    assign _2158 = ~ _2157;
    assign _2140 = _2025[41:26];
    assign _2142 = _2140 == _2538;
    assign _2133 = { _2421,
                     _2132 };
    assign _2083 = f_shadow1[89:74];
    assign _2078 = _282[89:74];
    assign _2077 = _1473[89:74];
    assign _2075 = f_beat_r == _858;
    assign _2076 = f_in_fetch & _2075;
    assign _2079 = _2076 ? _2078 : _2077;
    assign _2084 = _1521 ? _2083 : _2079;
    assign _2085 = { gnd,
                     _2084 };
    assign _2134 = _2085 + _2133;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _2137 <= _2490;
        else
            _2137 <= _2134;
    end
    assign _2073 = { gnd,
                     _2070 };
    assign _2138 = _2073 < _2137;
    assign _2139 = ~ _2138;
    assign _2143 = _2139 | _2142;
    assign _2159 = _2143 & _2158;
    assign _4554 = { _3374,
                     _4553 };
    assign _4547 = _1557 & f_tick;
    assign _4548 = { _6959,
                     _4547 };
    assign _4544 = _1514 + _6956;
    assign _4540 = _1514 == _3356;
    assign _4541 = ~ _4540;
    assign _4542 = f_tick & _4541;
    assign _4545 = _4542 ? _4544 : _1514;
    assign _4537 = f_ent_rst[2:2];
    assign _4538 = f_pre_fix & _4537;
    assign _4549 = _4538 ? _4548 : _4545;
    assign _4532 = f_a_rst[2:2];
    assign _4533 = f_act_en & _4532;
    assign _4555 = _4533 ? _4554 : _4549;
    assign _4557 = _539 ? _2538 : _4555;
    assign _168 = _4557;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1514 <= _2538;
        else
            _1514 <= _168;
    end
    assign _2459 = _2429[0:0];
    assign _2461 = _2459 ? _1851 : _856;
    assign _2456 = _2429[1:1];
    assign _2458 = _2456 ? _1817 : _856;
    assign _2462 = _2458 < _2461;
    assign _2463 = _2462 ? _2461 : _2458;
    assign _2451 = _2429[2:2];
    assign _2453 = _2451 ? _1781 : _856;
    assign _2448 = _2429[3:3];
    assign _2450 = _2448 ? _1747 : _856;
    assign _2454 = _2450 < _2453;
    assign _2455 = _2454 ? _2453 : _2450;
    assign _2464 = _2455 < _2463;
    assign _2465 = _2464 ? _2463 : _2455;
    assign _2441 = _2429[4:4];
    assign _2443 = _2441 ? _1709 : _856;
    assign _2438 = _2429[5:5];
    assign _2440 = _2438 ? _1675 : _856;
    assign _2444 = _2440 < _2443;
    assign _2445 = _2444 ? _2443 : _2440;
    assign _2433 = _2429[6:6];
    assign _2435 = _2433 ? _1639 : _856;
    assign _4558 = f_pf_got[1:0];
    assign _4560 = _4558 == _2781;
    assign _4561 = f_pf_infl & _4560;
    assign _4562 = _4561 ? _282 : f_shadow3;
    assign _169 = _4562;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_shadow3 <= _1466;
        else
            f_shadow3 <= _169;
    end
    assign _2417 = f_pf_infl ? _282 : f_shadow3;
    assign _2428 = _2417[39:32];
    assign _2426 = _282[39:32];
    assign _2425 = _1467[39:32];
    assign _2423 = f_beat_r == _859;
    assign _2424 = f_in_fetch & _2423;
    assign _2427 = _2424 ? _2426 : _2425;
    assign _2429 = _1521 ? _2428 : _2427;
    assign _2430 = _2429[7:7];
    assign _2432 = _2430 ? _1605 : _856;
    assign _2436 = _2432 < _2435;
    assign _2437 = _2436 ? _2435 : _2432;
    assign _2446 = _2437 < _2445;
    assign _2447 = _2446 ? _2445 : _2437;
    assign _2466 = _2447 < _2465;
    assign _2467 = _2466 ? _2465 : _2447;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_adjage3 <= _856;
        else
            f_adjage3 <= _2467;
    end
    assign _2291 = _2261[0:0];
    assign _2293 = _2291 ? _1851 : _856;
    assign _2288 = _2261[1:1];
    assign _2290 = _2288 ? _1817 : _856;
    assign _2294 = _2290 < _2293;
    assign _2295 = _2294 ? _2293 : _2290;
    assign _2283 = _2261[2:2];
    assign _2285 = _2283 ? _1781 : _856;
    assign _2280 = _2261[3:3];
    assign _2282 = _2280 ? _1747 : _856;
    assign _2286 = _2282 < _2285;
    assign _2287 = _2286 ? _2285 : _2282;
    assign _2296 = _2287 < _2295;
    assign _2297 = _2296 ? _2295 : _2287;
    assign _2273 = _2261[4:4];
    assign _2275 = _2273 ? _1709 : _856;
    assign _2270 = _2261[5:5];
    assign _2272 = _2270 ? _1675 : _856;
    assign _2276 = _2272 < _2275;
    assign _2277 = _2276 ? _2275 : _2272;
    assign _2265 = _2261[6:6];
    assign _2267 = _2265 ? _1639 : _856;
    assign _2260 = f_shadow2[55:48];
    assign _2258 = _282[55:48];
    assign _4563 = f_pf_got[1:0];
    assign _4565 = _4563 == _3430;
    assign _4566 = f_pf_infl & _4565;
    assign _4567 = _4566 ? _282 : f_shadow2;
    assign _170 = _4567;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_shadow2 <= _1466;
        else
            f_shadow2 <= _170;
    end
    assign _4570 = f_beat_r == _3168;
    assign _4571 = _4570 ? _282 : _1470;
    assign _4572 = _1521 ? f_shadow2 : _4571;
    assign _4568 = _545 == _2809;
    assign _4573 = _4568 ? _4572 : _1470;
    assign _171 = _4573;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1470 <= _1466;
        else
            _1470 <= _171;
    end
    assign _2257 = _1470[55:48];
    assign _2255 = f_beat_r == _3168;
    assign _2256 = f_in_fetch & _2255;
    assign _2259 = _2256 ? _2258 : _2257;
    assign _2261 = _1521 ? _2260 : _2259;
    assign _2262 = _2261[7:7];
    assign _2264 = _2262 ? _1605 : _856;
    assign _2268 = _2264 < _2267;
    assign _2269 = _2268 ? _2267 : _2264;
    assign _2278 = _2269 < _2277;
    assign _2279 = _2278 ? _2277 : _2269;
    assign _2298 = _2279 < _2297;
    assign _2299 = _2298 ? _2297 : _2279;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_adjage2 <= _856;
        else
            f_adjage2 <= _2299;
    end
    assign _2124 = _2094[0:0];
    assign _2126 = _2124 ? _1851 : _856;
    assign _2121 = _2094[1:1];
    assign _2123 = _2121 ? _1817 : _856;
    assign _2127 = _2123 < _2126;
    assign _2128 = _2127 ? _2126 : _2123;
    assign _2116 = _2094[2:2];
    assign _2118 = _2116 ? _1781 : _856;
    assign _2113 = _2094[3:3];
    assign _2115 = _2113 ? _1747 : _856;
    assign _2119 = _2115 < _2118;
    assign _2120 = _2119 ? _2118 : _2115;
    assign _2129 = _2120 < _2128;
    assign _2130 = _2129 ? _2128 : _2120;
    assign _2106 = _2094[4:4];
    assign _2108 = _2106 ? _1709 : _856;
    assign _2103 = _2094[5:5];
    assign _2105 = _2103 ? _1675 : _856;
    assign _2109 = _2105 < _2108;
    assign _2110 = _2109 ? _2108 : _2105;
    assign _2098 = _2094[6:6];
    assign _2100 = _2098 ? _1639 : _856;
    assign _2093 = f_shadow1[71:64];
    assign _2091 = _282[71:64];
    assign _4574 = f_pf_got[1:0];
    assign _4576 = _4574 == _2809;
    assign _4577 = f_pf_infl & _4576;
    assign _4578 = _4577 ? _282 : f_shadow1;
    assign _172 = _4578;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_shadow1 <= _1466;
        else
            f_shadow1 <= _172;
    end
    assign _4581 = f_beat_r == _858;
    assign _4582 = _4581 ? _282 : _1473;
    assign _4583 = _1521 ? f_shadow1 : _4582;
    assign _4579 = _545 == _2809;
    assign _4584 = _4579 ? _4583 : _1473;
    assign _173 = _4584;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1473 <= _1466;
        else
            _1473 <= _173;
    end
    assign _2090 = _1473[71:64];
    assign _2088 = f_beat_r == _858;
    assign _2089 = f_in_fetch & _2088;
    assign _2092 = _2089 ? _2091 : _2090;
    assign _2094 = _1521 ? _2093 : _2092;
    assign _2095 = _2094[7:7];
    assign _2097 = _2095 ? _1605 : _856;
    assign _2101 = _2097 < _2100;
    assign _2102 = _2101 ? _2100 : _2097;
    assign _2111 = _2102 < _2110;
    assign _2112 = _2111 ? _2110 : _2102;
    assign _2131 = _2112 < _2130;
    assign _2132 = _2131 ? _2130 : _2112;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_adjage1 <= _856;
        else
            f_adjage1 <= _2132;
    end
    assign _1848 = _1557 & f_tick;
    assign _1849 = { _2860,
                     _1848 };
    assign _1845 = { _2860,
                     f_tick };
    assign _1842 = f_tage0 + _897;
    assign _4586 = _545 == _3430;
    assign _4588 = _4586 ? _856 : f_tage0;
    assign _4585 = _545 == _2809;
    assign _4589 = _4585 ? _1850 : _4588;
    assign _174 = _4589;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tage0 <= _856;
        else
            f_tage0 <= _174;
    end
    assign _1837 = f_tage0 == _3162;
    assign _1838 = ~ _1837;
    assign _1832 = f_changed[0:0];
    assign _1839 = _1832 & _1838;
    assign _1840 = _1839 & f_tick;
    assign _1843 = _1840 ? _1842 : f_tage0;
    assign _1829 = f_changed[0:0];
    assign _1830 = ~ _1829;
    assign _1828 = f_chg_now[0:0];
    assign _1831 = _1828 & _1830;
    assign _1846 = _1831 ? _1845 : _1843;
    assign _1825 = f_changed[0:0];
    assign _1824 = f_chg_now[0:0];
    assign _1826 = _1824 | _1825;
    assign _1827 = f_pre_fix & _1826;
    assign _1850 = _1827 ? _1849 : _1846;
    assign _1821 = f_changed_all[0:0];
    assign _1822 = f_in_fetch & _1821;
    assign _1851 = _1822 ? _1850 : _856;
    assign _1819 = _1542[0:0];
    assign _1852 = _1819 ? _1851 : _856;
    assign _1814 = _1557 & f_tick;
    assign _1815 = { _2860,
                     _1814 };
    assign _1811 = { _2860,
                     f_tick };
    assign _1808 = f_tage1 + _897;
    assign _4591 = _545 == _3430;
    assign _4593 = _4591 ? _856 : f_tage1;
    assign _4590 = _545 == _2809;
    assign _4594 = _4590 ? _1816 : _4593;
    assign _175 = _4594;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tage1 <= _856;
        else
            f_tage1 <= _175;
    end
    assign _1803 = f_tage1 == _3162;
    assign _1804 = ~ _1803;
    assign _1798 = f_changed[1:1];
    assign _1805 = _1798 & _1804;
    assign _1806 = _1805 & f_tick;
    assign _1809 = _1806 ? _1808 : f_tage1;
    assign _1795 = f_changed[1:1];
    assign _1796 = ~ _1795;
    assign _1794 = f_chg_now[1:1];
    assign _1797 = _1794 & _1796;
    assign _1812 = _1797 ? _1811 : _1809;
    assign _1791 = f_changed[1:1];
    assign _1790 = f_chg_now[1:1];
    assign _1792 = _1790 | _1791;
    assign _1793 = f_pre_fix & _1792;
    assign _1816 = _1793 ? _1815 : _1812;
    assign _1787 = f_changed_all[1:1];
    assign _1788 = f_in_fetch & _1787;
    assign _1817 = _1788 ? _1816 : _856;
    assign _1785 = _1542[1:1];
    assign _1818 = _1785 ? _1817 : _856;
    assign _1853 = _1818 < _1852;
    assign _1854 = _1853 ? _1852 : _1818;
    assign _1778 = _1557 & f_tick;
    assign _1779 = { _2860,
                     _1778 };
    assign _1775 = { _2860,
                     f_tick };
    assign _1772 = f_tage2 + _897;
    assign _4596 = _545 == _3430;
    assign _4598 = _4596 ? _856 : f_tage2;
    assign _4595 = _545 == _2809;
    assign _4599 = _4595 ? _1780 : _4598;
    assign _176 = _4599;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tage2 <= _856;
        else
            f_tage2 <= _176;
    end
    assign _1767 = f_tage2 == _3162;
    assign _1768 = ~ _1767;
    assign _1762 = f_changed[2:2];
    assign _1769 = _1762 & _1768;
    assign _1770 = _1769 & f_tick;
    assign _1773 = _1770 ? _1772 : f_tage2;
    assign _1759 = f_changed[2:2];
    assign _1760 = ~ _1759;
    assign _1758 = f_chg_now[2:2];
    assign _1761 = _1758 & _1760;
    assign _1776 = _1761 ? _1775 : _1773;
    assign _1755 = f_changed[2:2];
    assign _1754 = f_chg_now[2:2];
    assign _1756 = _1754 | _1755;
    assign _1757 = f_pre_fix & _1756;
    assign _1780 = _1757 ? _1779 : _1776;
    assign _1751 = f_changed_all[2:2];
    assign _1752 = f_in_fetch & _1751;
    assign _1781 = _1752 ? _1780 : _856;
    assign _1749 = _1542[2:2];
    assign _1782 = _1749 ? _1781 : _856;
    assign _1744 = _1557 & f_tick;
    assign _1745 = { _2860,
                     _1744 };
    assign _1741 = { _2860,
                     f_tick };
    assign _1738 = f_tage3 + _897;
    assign _4601 = _545 == _3430;
    assign _4603 = _4601 ? _856 : f_tage3;
    assign _4600 = _545 == _2809;
    assign _4604 = _4600 ? _1746 : _4603;
    assign _177 = _4604;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tage3 <= _856;
        else
            f_tage3 <= _177;
    end
    assign _1733 = f_tage3 == _3162;
    assign _1734 = ~ _1733;
    assign _1728 = f_changed[3:3];
    assign _1735 = _1728 & _1734;
    assign _1736 = _1735 & f_tick;
    assign _1739 = _1736 ? _1738 : f_tage3;
    assign _1725 = f_changed[3:3];
    assign _1726 = ~ _1725;
    assign _1724 = f_chg_now[3:3];
    assign _1727 = _1724 & _1726;
    assign _1742 = _1727 ? _1741 : _1739;
    assign _1721 = f_changed[3:3];
    assign _1720 = f_chg_now[3:3];
    assign _1722 = _1720 | _1721;
    assign _1723 = f_pre_fix & _1722;
    assign _1746 = _1723 ? _1745 : _1742;
    assign _1717 = f_changed_all[3:3];
    assign _1718 = f_in_fetch & _1717;
    assign _1747 = _1718 ? _1746 : _856;
    assign _1715 = _1542[3:3];
    assign _1748 = _1715 ? _1747 : _856;
    assign _1783 = _1748 < _1782;
    assign _1784 = _1783 ? _1782 : _1748;
    assign _1855 = _1784 < _1854;
    assign _1856 = _1855 ? _1854 : _1784;
    assign _1706 = _1557 & f_tick;
    assign _1707 = { _2860,
                     _1706 };
    assign _1703 = { _2860,
                     f_tick };
    assign _1700 = f_tage4 + _897;
    assign _4606 = _545 == _3430;
    assign _4608 = _4606 ? _856 : f_tage4;
    assign _4605 = _545 == _2809;
    assign _4609 = _4605 ? _1708 : _4608;
    assign _178 = _4609;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tage4 <= _856;
        else
            f_tage4 <= _178;
    end
    assign _1695 = f_tage4 == _3162;
    assign _1696 = ~ _1695;
    assign _1690 = f_changed[4:4];
    assign _1697 = _1690 & _1696;
    assign _1698 = _1697 & f_tick;
    assign _1701 = _1698 ? _1700 : f_tage4;
    assign _1687 = f_changed[4:4];
    assign _1688 = ~ _1687;
    assign _1686 = f_chg_now[4:4];
    assign _1689 = _1686 & _1688;
    assign _1704 = _1689 ? _1703 : _1701;
    assign _1683 = f_changed[4:4];
    assign _1682 = f_chg_now[4:4];
    assign _1684 = _1682 | _1683;
    assign _1685 = f_pre_fix & _1684;
    assign _1708 = _1685 ? _1707 : _1704;
    assign _1679 = f_changed_all[4:4];
    assign _1680 = f_in_fetch & _1679;
    assign _1709 = _1680 ? _1708 : _856;
    assign _1677 = _1542[4:4];
    assign _1710 = _1677 ? _1709 : _856;
    assign _1672 = _1557 & f_tick;
    assign _1673 = { _2860,
                     _1672 };
    assign _1669 = { _2860,
                     f_tick };
    assign _1666 = f_tage5 + _897;
    assign _4611 = _545 == _3430;
    assign _4613 = _4611 ? _856 : f_tage5;
    assign _4610 = _545 == _2809;
    assign _4614 = _4610 ? _1674 : _4613;
    assign _179 = _4614;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tage5 <= _856;
        else
            f_tage5 <= _179;
    end
    assign _1661 = f_tage5 == _3162;
    assign _1662 = ~ _1661;
    assign _1656 = f_changed[5:5];
    assign _1663 = _1656 & _1662;
    assign _1664 = _1663 & f_tick;
    assign _1667 = _1664 ? _1666 : f_tage5;
    assign _1653 = f_changed[5:5];
    assign _1654 = ~ _1653;
    assign _1652 = f_chg_now[5:5];
    assign _1655 = _1652 & _1654;
    assign _1670 = _1655 ? _1669 : _1667;
    assign _1649 = f_changed[5:5];
    assign _1648 = f_chg_now[5:5];
    assign _1650 = _1648 | _1649;
    assign _1651 = f_pre_fix & _1650;
    assign _1674 = _1651 ? _1673 : _1670;
    assign _1645 = f_changed_all[5:5];
    assign _1646 = f_in_fetch & _1645;
    assign _1675 = _1646 ? _1674 : _856;
    assign _1643 = _1542[5:5];
    assign _1676 = _1643 ? _1675 : _856;
    assign _1711 = _1676 < _1710;
    assign _1712 = _1711 ? _1710 : _1676;
    assign _1636 = _1557 & f_tick;
    assign _1637 = { _2860,
                     _1636 };
    assign _1633 = { _2860,
                     f_tick };
    assign _1630 = f_tage6 + _897;
    assign _4616 = _545 == _3430;
    assign _4618 = _4616 ? _856 : f_tage6;
    assign _4615 = _545 == _2809;
    assign _4619 = _4615 ? _1638 : _4618;
    assign _180 = _4619;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tage6 <= _856;
        else
            f_tage6 <= _180;
    end
    assign _1625 = f_tage6 == _3162;
    assign _1626 = ~ _1625;
    assign _1620 = f_changed[6:6];
    assign _1627 = _1620 & _1626;
    assign _1628 = _1627 & f_tick;
    assign _1631 = _1628 ? _1630 : f_tage6;
    assign _1617 = f_changed[6:6];
    assign _1618 = ~ _1617;
    assign _1616 = f_chg_now[6:6];
    assign _1619 = _1616 & _1618;
    assign _1634 = _1619 ? _1633 : _1631;
    assign _1613 = f_changed[6:6];
    assign _1612 = f_chg_now[6:6];
    assign _1614 = _1612 | _1613;
    assign _1615 = f_pre_fix & _1614;
    assign _1638 = _1615 ? _1637 : _1634;
    assign _1609 = f_changed_all[6:6];
    assign _1610 = f_in_fetch & _1609;
    assign _1639 = _1610 ? _1638 : _856;
    assign _1607 = _1542[6:6];
    assign _1640 = _1607 ? _1639 : _856;
    assign _1602 = _1557 & f_tick;
    assign _1603 = { _2860,
                     _1602 };
    assign _1599 = { _2860,
                     f_tick };
    assign _1596 = f_tage7 + _897;
    assign _4621 = _545 == _3430;
    assign _4623 = _4621 ? _856 : f_tage7;
    assign _4620 = _545 == _2809;
    assign _4624 = _4620 ? _1604 : _4623;
    assign _181 = _4624;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tage7 <= _856;
        else
            f_tage7 <= _181;
    end
    assign _1579 = f_tage7 == _3162;
    assign _1580 = ~ _1579;
    assign _1574 = f_changed[7:7];
    assign _1581 = _1574 & _1580;
    assign _1594 = _1581 & f_tick;
    assign _1597 = _1594 ? _1596 : f_tage7;
    assign _1571 = f_changed[7:7];
    assign _1572 = ~ _1571;
    assign _1570 = f_chg_now[7:7];
    assign _1573 = _1570 & _1572;
    assign _1600 = _1573 ? _1599 : _1597;
    assign _1567 = f_changed[7:7];
    assign _1566 = f_chg_now[7:7];
    assign _1568 = _1566 | _1567;
    assign _1569 = f_pre_fix & _1568;
    assign _1604 = _1569 ? _1603 : _1600;
    assign _1545 = f_changed_all[7:7];
    assign _1546 = f_in_fetch & _1545;
    assign _1605 = _1546 ? _1604 : _856;
    assign _1541 = f_shadow0[87:80];
    assign _1539 = _282[87:80];
    assign _4631 = f_shadow0[63:0];
    assign _4630 = _1476[63:0];
    assign _4632 = _1461 ? _4631 : _4630;
    assign _4629 = f_shadow0[127:64];
    assign _4633 = { _4629,
                     _4632 };
    assign _4627 = f_beat_r == _897;
    assign _4628 = _4627 ? _282 : _1476;
    assign _4634 = _1521 ? _4633 : _4628;
    assign _4625 = _545 == _2809;
    assign _4635 = _4625 ? _4634 : _1476;
    assign _182 = _4635;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1476 <= _1466;
        else
            _1476 <= _182;
    end
    assign _1538 = _1476[87:80];
    assign _1536 = f_beat_r == _897;
    assign _1537 = f_in_fetch & _1536;
    assign _1540 = _1537 ? _1539 : _1538;
    assign _1542 = _1521 ? _1541 : _1540;
    assign _1543 = _1542[7:7];
    assign _1606 = _1543 ? _1605 : _856;
    assign _1641 = _1606 < _1640;
    assign _1642 = _1641 ? _1640 : _1606;
    assign _1713 = _1642 < _1712;
    assign _1714 = _1713 ? _1712 : _1642;
    assign _1857 = _1714 < _1856;
    assign _1858 = _1857 ? _1856 : _1714;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_adjage0 <= _856;
        else
            f_adjage0 <= _1858;
    end
    always @* begin
        case (f_winner)
        0:
            _4551 = f_adjage0;
        1:
            _4551 = f_adjage1;
        2:
            _4551 = f_adjage2;
        default:
            _4551 = f_adjage3;
        endcase
    end
    assign _4553 = f_entry_now ? _856 : _4551;
    assign _6902 = { _3374,
                     _4553 };
    assign _6898 = _1557 & f_tick;
    assign _6899 = { _6959,
                     _6898 };
    assign _6895 = _1511 + _6956;
    assign _6891 = _1511 == _3356;
    assign _6892 = ~ _6891;
    assign _1591 = 9'b111111111;
    assign _1592 = _1584 == _1591;
    assign _1589 = 6'b111111;
    assign _1588 = _1584[5:0];
    assign _1590 = _1588 == _1589;
    assign _1583 = 9'b000000000;
    assign _4636 = 9'b000000001;
    assign _4637 = _1584 + _4636;
    assign _4639 = _539 ? _1583 : _4637;
    assign _183 = _4639;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1584 <= _1583;
        else
            _1584 <= _183;
    end
    assign _1585 = _1584[2:0];
    assign _1587 = _1585 == _3162;
    always @* begin
        case (_1553)
        0:
            f_tick = vdd;
        1:
            f_tick = _1587;
        2:
            f_tick = _1590;
        default:
            f_tick = _1592;
        endcase
    end
    assign _6893 = f_tick & _6892;
    assign _6896 = _6893 ? _6895 : _1511;
    assign _4641 = _2555 ? _4527 : _856;
    assign _4642 = f_in_eval ? _4641 : f_ent_rst;
    assign _4644 = _539 ? _3162 : _4642;
    assign _184 = _4644;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_ent_rst <= _856;
        else
            f_ent_rst <= _184;
    end
    assign _6888 = f_ent_rst[1:1];
    assign _1560 = _1559[63:62];
    assign _1562 = _1560 == _2860;
    assign _1563 = ~ _1562;
    assign _1558 = _186 & _1461;
    assign _1564 = _1558 & _1563;
    assign _1553 = _1552[63:62];
    assign _1555 = _1553 == _2860;
    assign _1556 = ~ _1555;
    assign _1550 = f_beat_r == _858;
    assign _186 = host_pre_entry;
    assign _1548 = _186 & f_in_fetch;
    assign _1551 = _1548 & _1550;
    assign _1557 = _1551 & _1556;
    assign f_pre_fix = _1557 | _1564;
    assign _6889 = f_pre_fix & _6888;
    assign _6900 = _6889 ? _6899 : _6896;
    assign _4698 = f_pf_got + _897;
    assign _4699 = f_pf_infl ? _4698 : f_pf_got;
    assign _4701 = _4696 ? _856 : _4699;
    assign _4702 = _4648 ? _856 : _4701;
    assign _187 = _4702;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pf_got <= _856;
        else
            f_pf_got <= _187;
    end
    assign _6881 = f_pf_got[1:0];
    assign _6883 = _6881 == _2860;
    assign _6870 = _1449 & f_fetch_rd;
    assign _5867 = f_pf_n[2:2];
    assign _5868 = ~ _5867;
    assign _5862 = ~ _5861;
    assign _5856 = f_pkt_tx_req1 | _5855;
    assign _5857 = ~ _5856;
    assign _5833 = f_pkt_tx_req0 | _5031;
    assign _5834 = ~ _5833;
    assign _6866 = f_pkt_gh & _6013;
    assign _6864 = f_pkt_g1 & _5855;
    assign _5027 = ~ _5026;
    assign _5022 = ~ _5021;
    assign _6846 = ~ _647;
    assign _6847 = _474 & _6846;
    assign _6848 = _6847 | _1226;
    assign _6851 = _6848 ? _2809 : _3430;
    assign _6839 = ~ _1248;
    assign _6840 = _1240 & _6839;
    assign _6841 = _676 | _6840;
    assign _6842 = _6841 | _6831;
    assign _6844 = _6842 ? _3430 : _6838;
    assign _6825 = g_run_0 + _897;
    assign _6822 = g_run_0 + _897;
    assign _6818 = vdd == g_last_0;
    assign _6816 = g_run_0 == _856;
    assign _6817 = ~ _6816;
    assign _6819 = _6817 & _6818;
    assign _6823 = _6819 ? _6822 : _897;
    assign _6814 = _434 == _3430;
    assign _6826 = _6814 ? _6825 : _6823;
    assign _6827 = _6826 == _197;
    assign _6808 = g_run_0 + _897;
    assign _6804 = gnd == g_last_0;
    assign _6802 = g_run_0 == _856;
    assign _6803 = ~ _6802;
    assign _6805 = _6803 & _6804;
    assign _6809 = _6805 ? _6808 : _897;
    assign _6800 = _434 == _3430;
    assign _6811 = _6800 ? _856 : _6809;
    assign _6812 = _6811 == _197;
    assign _6828 = _887 ? _6827 : _6812;
    assign _6829 = _864 & _6828;
    assign _6830 = ~ _6829;
    assign _6795 = 6'b000001;
    assign _6796 = g_left_0 == _6795;
    assign _6794 = g_left_0 == _1446;
    assign _6797 = _5622 ? _6796 : _6794;
    assign _6789 = g_cnt_0 + _6956;
    assign _6790 = _6789 == _1201;
    assign _6787 = g_cnt_0 == _1201;
    assign _6791 = _1203 ? _6790 : _6787;
    assign _6785 = ~ _896;
    assign _6786 = _839 & _6785;
    assign _6792 = _6786 & _6791;
    assign _6798 = _6792 & _6797;
    assign _6831 = _6798 & _6830;
    assign _6833 = _6831 ? _2781 : _6784;
    assign _6835 = _896 ? _2860 : _6833;
    assign _6781 = _1248 ? _6779 : _2781;
    assign _6775 = _668 & _666;
    assign _6777 = _6775 ? _3430 : g_mode_0;
    assign _6779 = _1228 ? _3430 : _6777;
    assign _6782 = _1240 ? _6781 : _6779;
    assign _6784 = _854 ? _2860 : _6782;
    assign _803 = _797 == _2538;
    assign _800 = _718 == _797;
    assign _791 = _461[15:2];
    assign _792 = { _2860,
                    _791 };
    assign _788 = _461[15:1];
    assign _789 = { _585,
                    _788 };
    assign _793 = _789 + _792;
    assign _785 = _461[15:1];
    assign _786 = { _585,
                    _785 };
    assign _783 = _474 & _670;
    assign _794 = _783 ? _793 : _786;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _797 <= _2538;
        else
            _797 <= _794;
    end
    assign _798 = g_ph_0 == _797;
    assign _782 = ~ _781;
    assign _799 = _782 & _798;
    assign _774 = ~ g_hoff_0;
    assign _751 = _748[17:0];
    assign _747 = 19'b0000000000000000000;
    assign _745 = _682 + _684;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _748 <= _747;
        else
            _748 <= _745;
    end
    assign _749 = _748[18:18];
    assign _750 = ~ _749;
    assign _752 = { _750,
                    _751 };
    assign _743 = _735[17:0];
    assign _741 = _735[18:18];
    assign _742 = ~ _741;
    assign _744 = { _742,
                    _743 };
    assign _753 = _744 < _752;
    assign _738 = _735[17:0];
    assign _733 = ~ _713;
    assign _732 = ~ _731;
    assign _734 = _732 & _733;
    assign _728 = { gnd,
                    g_ph_0 };
    assign _721 = g_ph_0 == _2538;
    assign _722 = { _721,
                    _721 };
    assign _723 = { _722,
                    _722 };
    assign _724 = { _723,
                    _723 };
    assign _725 = { _724,
                    _724 };
    assign _726 = { _725,
                    _721 };
    assign _719 = { gnd,
                    _718 };
    assign _727 = _719 | _726;
    assign _712 = ~ _711;
    assign _6771 = ~ g_hoff_0;
    assign _6768 = _668 & _666;
    assign _6769 = _6768 & _670;
    assign _6770 = _6769 ? _711 : g_hoff_0;
    assign _777 = _761 < g_ph_0;
    assign _778 = ~ _777;
    assign _718 = g_ph_0 - _6956;
    assign _6754 = g_ph_0 + _6956;
    assign _6755 = _781 ? _6754 : g_ph_0;
    assign _6756 = _775 ? _718 : _6755;
    assign _6758 = _673 ? _2538 : _6756;
    assign _6760 = _6758 + _6956;
    assign _4734 = _4730 == _2490;
    assign _4726 = { gnd,
                     _461 };
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4729 <= _2490;
        else
            _4729 <= _4726;
    end
    assign _4721 = 17'b00000000000000001;
    assign _4720 = { gnd,
                     _461 };
    assign _4722 = _4720 - _4721;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4725 <= _2490;
        else
            _4725 <= _4722;
    end
    assign _189 = host_lane0_div_frac;
    assign _4738 = { gnd,
                     _189 };
    assign _4740 = _4739[7:0];
    assign _4741 = _4736 ? _4740 : _4711;
    assign _4742 = _4708 ? _4741 : _4711;
    assign _4744 = _639 ? _612 : _4742;
    assign _190 = _4744;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4711 <= _612;
        else
            _4711 <= _190;
    end
    assign _4737 = { gnd,
                     _4711 };
    assign _4739 = _4737 + _4738;
    assign _4745 = _4739[8:8];
    assign _4746 = _4736 ? _4745 : g_extra;
    assign _4747 = _4708 ? _4746 : g_extra;
    assign _4749 = _639 ? _585 : _4747;
    assign _191 = _4749;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_extra <= _585;
        else
            g_extra <= _191;
    end
    assign _4730 = g_extra ? _4729 : _4725;
    assign _4716 = { gnd,
                     g_ph_0 };
    assign _4731 = _4716 == _4730;
    assign _4714 = ~ _781;
    assign _4713 = ~ _775;
    assign _4715 = _4713 & _4714;
    assign _4732 = _4715 & _4731;
    assign _4735 = _673 ? _4734 : _4732;
    assign _4712 = ~ _647;
    assign _4736 = _4712 & _4735;
    assign _6762 = _4736 ? _2538 : _6760;
    assign _4707 = ~ _647;
    assign _6751 = ~ _3275;
    assign _6744 = _5026 ? _587 : _5021;
    assign _3085 = ~ _3061;
    assign _835 = f_strobes[7:7];
    assign _834 = f_strobes[6:6];
    assign _833 = f_strobes[5:5];
    assign _832 = f_strobes[4:4];
    assign _831 = f_strobes[3:3];
    assign _830 = f_strobes[2:2];
    assign _829 = f_strobes[1:1];
    assign _4346 = ~ _1355;
    assign _4339 = _1356 & _4338;
    assign _4750 = _4339 ? _1364 : g_ck_slot;
    assign _4332 = _1117 | _1339;
    assign _4333 = _4332 | _908;
    assign _4334 = _4333 | _906;
    assign _4752 = _4334 ? _585 : _4750;
    assign _192 = _4752;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_ck_slot <= _585;
        else
            g_ck_slot <= _192;
    end
    assign _4337 = ~ _388;
    assign _194 = host_lane1_ck_en;
    assign _4335 = ~ _445;
    assign _4336 = _4335 & _194;
    assign _4338 = _4336 & _4337;
    assign _4340 = _4338 & _913;
    assign _4344 = _4340 & g_ck_slot;
    assign _4345 = _4344 & _1101;
    assign f_strobe1 = _4345 & _4346;
    assign _4368 = ~ _1239;
    assign _4361 = _1240 & _4360;
    assign _6719 = _4361 ? _1248 : g_ck_slot_0;
    assign _4999 = _1248 ? _4998 : _4755;
    assign _5000 = _1240 ? _4999 : _4755;
    assign _195 = _5000;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4755 <= _585;
        else
            _4755 <= _195;
    end
    assign _6706 = ~ _4998;
    assign _6704 = ~ f_lane0_out;
    assign _6705 = _4998 ? f_lane0_out : _6704;
    always @* begin
        case (_463)
        0:
            _6707 = _4998;
        1:
            _6707 = _6705;
        2:
            _6707 = _6706;
        default:
            _6707 = _4998;
        endcase
    end
    assign _197 = host_lane0_stuff_len;
    assign _6688 = g_run_0 + _897;
    assign _6689 = _887 ? _6688 : _856;
    assign _6684 = g_run_0 + _897;
    assign _6680 = _887 == g_last_0;
    assign _6678 = g_run_0 == _856;
    assign _6679 = ~ _6678;
    assign _6681 = _6679 & _6680;
    assign _6685 = _6681 ? _6684 : _897;
    assign _6676 = _434 == _3430;
    assign _6690 = _6676 ? _6689 : _6685;
    assign _6691 = _896 ? _6674 : _6690;
    assign _6670 = g_run_0 + _897;
    assign _6671 = _4998 ? _6670 : _856;
    assign _6666 = g_run_0 + _897;
    assign _4995 = _4987[7:7];
    assign _4994 = _4987[6:6];
    assign _4993 = _4987[5:5];
    assign _4992 = _4987[4:4];
    assign _4991 = _4987[3:3];
    assign _4990 = _4987[2:2];
    assign _4989 = _4987[1:1];
    assign _4985 = _4977[7:7];
    assign _4984 = _4977[6:6];
    assign _4983 = _4977[5:5];
    assign _4982 = _4977[4:4];
    assign _4981 = _4977[3:3];
    assign _4980 = _4977[2:2];
    assign _4979 = _4977[1:1];
    assign _5034 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5036 = _5008 ? _585 : _5034;
    assign _5038 = _5006 ? _585 : _5036;
    assign _198 = _5038;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5026 <= _585;
        else
            _5026 <= _198;
    end
    assign _5042 = _5026 ? _633 : _5041;
    assign _199 = _5042;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5041 <= _612;
        else
            _5041 <= _199;
    end
    assign _200 = _5041;
    assign _4764 = ~ _474;
    assign _4765 = _476 & _4764;
    assign _4974 = _4765 ? _200 : _4973;
    assign _201 = _5021;
    assign _3060 = ~ _201;
    assign _6480 = _396 + _6795;
    assign _6478 = _396 - _6795;
    assign _6481 = _4778 ? _6480 : _6478;
    assign _1273 = _396 == _2776;
    assign _4777 = ~ _1273;
    assign _4774 = ~ _394;
    assign _203 = host_tx_push;
    assign _4775 = _203 & _4774;
    assign _6474 = _6106 ? _1303 : _585;
    assign _1383 = _378 & _445;
    assign _1384 = ~ _1383;
    assign _1377 = ~ g_rx_push;
    assign _1371 = g_bitpos + _897;
    assign _1366 = ~ _1132;
    assign g_tx_bit = _1356 & _1364;
    assign _1367 = g_tx_bit & _1366;
    assign _1368 = _1367 & g_data_left;
    assign _1369 = _1328 | _1368;
    assign _1372 = _1369 ? _1371 : g_bitpos;
    assign _1374 = _1372 == _856;
    assign _1375 = ~ _1374;
    assign _1340 = _1339 & _445;
    assign _1376 = _1340 & _1375;
    assign _1378 = _1376 & _1377;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1381 <= _585;
        else
            _1381 <= _1378;
    end
    assign _1333 = g_bitpos == _3162;
    assign _1324 = g_cnt[5:0];
    assign _1325 = _1324 < _218;
    assign _1326 = ~ _1325;
    assign _1320 = g_cnt[15:6];
    assign _1322 = _1320 == _3371;
    assign _1323 = ~ _1322;
    assign _1327 = _1323 | _1326;
    assign _6462 = ~ _916;
    assign _6463 = _445 & _6462;
    assign _6464 = _6463 | _1342;
    assign _6467 = _6464 ? _2809 : _3430;
    assign _6455 = ~ _1364;
    assign _6456 = _1356 & _6455;
    assign _6457 = _945 | _6456;
    assign _6458 = _6457 | _6447;
    assign _6460 = _6458 ? _3430 : _6454;
    assign _6441 = g_run + _897;
    assign _6438 = g_run + _897;
    assign _6434 = vdd == g_last;
    assign _6432 = g_run == _856;
    assign _6433 = ~ _6432;
    assign _6435 = _6433 & _6434;
    assign _6439 = _6435 ? _6438 : _897;
    assign _6430 = _368 == _3430;
    assign _6442 = _6430 ? _6441 : _6439;
    assign _6443 = _6442 == _211;
    assign _6424 = g_run + _897;
    assign _6420 = gnd == g_last;
    assign _6418 = g_run == _856;
    assign _6419 = ~ _6418;
    assign _6421 = _6419 & _6420;
    assign _6425 = _6421 ? _6424 : _897;
    assign _6416 = _368 == _3430;
    assign _6427 = _6416 ? _856 : _6425;
    assign _6428 = _6427 == _211;
    assign _6444 = _1150 ? _6443 : _6428;
    assign _6445 = _1127 & _6444;
    assign _6446 = ~ _6445;
    assign _6412 = g_left == _6795;
    assign _6410 = g_left == _1446;
    assign _6413 = _5551 ? _6412 : _6410;
    assign _6405 = g_cnt + _6956;
    assign _6406 = _6405 == _1317;
    assign _6403 = g_cnt == _1317;
    assign _6407 = _1319 ? _6406 : _6403;
    assign _6401 = ~ _1159;
    assign _6402 = _1102 & _6401;
    assign _6408 = _6402 & _6407;
    assign _6414 = _6408 & _6413;
    assign _6447 = _6414 & _6446;
    assign _6449 = _6447 ? _2781 : _6400;
    assign _6451 = _1159 ? _2860 : _6449;
    assign _6397 = _1364 ? _6395 : _2781;
    assign _6391 = _937 & _935;
    assign _6393 = _6391 ? _3430 : g_mode;
    assign _6395 = _1344 ? _3430 : _6393;
    assign _6398 = _1356 ? _6397 : _6395;
    assign _5081 = _1364 ? _5080 : _5045;
    assign _5082 = _1356 ? _5081 : _5045;
    assign _204 = _5082;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5045 <= _585;
        else
            _5045 <= _204;
    end
    assign _5094 = ~ _5080;
    assign _5092 = ~ f_lane1_out;
    assign _5093 = _5080 ? f_lane1_out : _5092;
    always @* begin
        case (_386)
        0:
            _5095 = _5080;
        1:
            _5095 = _5093;
        2:
            _5095 = _5094;
        default:
            _5095 = _5080;
        endcase
    end
    assign _5096 = _1364 ? _5095 : _587;
    assign _5097 = _1356 ? _5096 : f_lane1_out;
    assign _5089 = ~ _1355;
    assign _5086 = _386 == _3430;
    assign _5083 = ~ _445;
    assign _5084 = _913 & _5083;
    assign _5087 = _5084 & _5086;
    assign _5088 = _5087 & _1101;
    assign _5090 = _5088 & _5089;
    assign _5098 = _5090 ? _5045 : _5097;
    assign _5100 = _1117 ? _587 : _5098;
    assign _5102 = _1339 ? _587 : _5100;
    assign _5104 = _908 ? _587 : _5102;
    assign _5106 = _906 ? _587 : _5104;
    assign _205 = _5106;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _205;
    end
    assign _1115 = _928 == f_lane1_out;
    assign _1116 = ~ _1115;
    assign _1069 = _1063 == _2538;
    assign _1066 = _984 == _1063;
    assign _1057 = _382[15:2];
    assign _1058 = { _2860,
                     _1057 };
    assign _1054 = _382[15:1];
    assign _1055 = { _585,
                     _1054 };
    assign _1059 = _1055 + _1058;
    assign _1051 = _382[15:1];
    assign _1052 = { _585,
                     _1051 };
    assign _1049 = _445 & _939;
    assign _1060 = _1049 ? _1059 : _1052;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1063 <= _2538;
        else
            _1063 <= _1060;
    end
    assign _1064 = g_ph == _1063;
    assign _1048 = ~ _1047;
    assign _1065 = _1048 & _1064;
    assign _1040 = ~ g_hoff;
    assign _1017 = _1014[17:0];
    assign _1011 = _951 + _953;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1014 <= _747;
        else
            _1014 <= _1011;
    end
    assign _1015 = _1014[18:18];
    assign _1016 = ~ _1015;
    assign _1018 = { _1016,
                     _1017 };
    assign _1009 = _1001[17:0];
    assign _1007 = _1001[18:18];
    assign _1008 = ~ _1007;
    assign _1010 = { _1008,
                     _1009 };
    assign _1019 = _1010 < _1018;
    assign _1004 = _1001[17:0];
    assign _999 = ~ _979;
    assign _998 = ~ _997;
    assign _1000 = _998 & _999;
    assign _994 = { gnd,
                    g_ph };
    assign _987 = g_ph == _2538;
    assign _988 = { _987,
                    _987 };
    assign _989 = { _988,
                    _988 };
    assign _990 = { _989,
                    _989 };
    assign _991 = { _990,
                    _990 };
    assign _992 = { _991,
                    _987 };
    assign _985 = { gnd,
                    _984 };
    assign _993 = _985 | _992;
    assign _978 = ~ _977;
    assign _6387 = ~ g_hoff;
    assign _6384 = _937 & _935;
    assign _6385 = _6384 & _939;
    assign _6386 = _6385 ? _977 : g_hoff;
    assign _1043 = _1027 < g_ph;
    assign _1044 = ~ _1043;
    assign _984 = g_ph - _6956;
    assign _6370 = g_ph + _6956;
    assign _6371 = _1047 ? _6370 : g_ph;
    assign _6372 = _1041 ? _984 : _6371;
    assign _6374 = _942 ? _2538 : _6372;
    assign _6376 = _6374 + _6956;
    assign _5138 = _5134 == _2490;
    assign _5130 = { gnd,
                     _382 };
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5133 <= _2490;
        else
            _5133 <= _5130;
    end
    assign _5124 = { gnd,
                     _382 };
    assign _5126 = _5124 - _4721;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5129 <= _2490;
        else
            _5129 <= _5126;
    end
    assign _207 = host_lane1_div_frac;
    assign _5142 = { gnd,
                     _207 };
    assign _5144 = _5143[7:0];
    assign _5145 = _5140 ? _5144 : _5115;
    assign _5146 = _5112 ? _5145 : _5115;
    assign _5148 = _908 ? _612 : _5146;
    assign _208 = _5148;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5115 <= _612;
        else
            _5115 <= _208;
    end
    assign _5141 = { gnd,
                     _5115 };
    assign _5143 = _5141 + _5142;
    assign _5149 = _5143[8:8];
    assign _5150 = _5140 ? _5149 : g_extra_0;
    assign _5151 = _5112 ? _5150 : g_extra_0;
    assign _5153 = _908 ? _585 : _5151;
    assign _209 = _5153;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_extra_0 <= _585;
        else
            g_extra_0 <= _209;
    end
    assign _5134 = g_extra_0 ? _5133 : _5129;
    assign _5120 = { gnd,
                     g_ph };
    assign _5135 = _5120 == _5134;
    assign _5118 = ~ _1047;
    assign _5117 = ~ _1041;
    assign _5119 = _5117 & _5118;
    assign _5136 = _5119 & _5135;
    assign _5139 = _942 ? _5138 : _5136;
    assign _5116 = ~ _916;
    assign _5140 = _5116 & _5139;
    assign _6378 = _5140 ? _2538 : _6376;
    assign _5111 = ~ _916;
    assign _6367 = ~ _3251;
    assign _6360 = _5850 ? _587 : _5845;
    assign _3092 = ~ _3072;
    assign _3066 = g_bitpos == _856;
    assign _211 = host_lane1_stuff_len;
    assign _6349 = g_run + _897;
    assign _6350 = _1150 ? _6349 : _856;
    assign _6345 = g_run + _897;
    assign _6341 = _1150 == g_last;
    assign _6339 = g_run == _856;
    assign _6340 = ~ _6339;
    assign _6342 = _6340 & _6341;
    assign _6346 = _6342 ? _6345 : _897;
    assign _6337 = _368 == _3430;
    assign _6351 = _6337 ? _6350 : _6346;
    assign _6352 = _1159 ? _6335 : _6351;
    assign _6331 = g_run + _897;
    assign _6332 = _5080 ? _6331 : _856;
    assign _6327 = g_run + _897;
    assign _6323 = _5080 == g_last;
    assign _6321 = g_run == _856;
    assign _6322 = ~ _6321;
    assign _6324 = _6322 & _6323;
    assign _6328 = _6324 ? _6327 : _897;
    assign _6319 = _368 == _3430;
    assign _6333 = _6319 ? _6332 : _6328;
    assign _5172 = _5171 ? _5169 : g_lim;
    assign _5173 = g_len_cap ? _5172 : g_lim;
    assign _212 = _5173;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_lim <= _612;
        else
            g_lim <= _212;
    end
    assign _1316 = { _612,
                     g_lim };
    assign _214 = host_lane1_frame_bits;
    assign _5164 = g_sr[3:0];
    assign _216 = host_lane1_len_max;
    assign _5165 = _216 < _5164;
    assign _5166 = _5165 ? _216 : _5164;
    assign _5168 = { _585,
                     _5166,
                     _856 };
    assign _218 = host_lane1_skip;
    assign _5159 = { _2860,
                     _218 };
    assign _5169 = _5159 + _5168;
    assign _5170 = { _612,
                     _5169 };
    assign _5171 = _5170 < _214;
    assign _5194 = _5171 ? _587 : g_len_known;
    assign _5180 = g_cnt[5:0];
    assign _5181 = _5180 == _352;
    assign _5176 = g_cnt[15:6];
    assign _5178 = _5176 == _3371;
    assign _5174 = ~ _354;
    assign _220 = host_lane1_len_en;
    assign _5175 = _220 & _5174;
    assign _5179 = _5175 & _5178;
    assign _5182 = _5179 & _5181;
    assign _5184 = _5182 ? _587 : g_len_cap;
    assign _5185 = _1319 ? _5184 : g_len_cap;
    assign _5186 = _1304 ? _5185 : g_len_cap;
    assign _5187 = _1159 ? g_len_cap : _5186;
    assign _5188 = _1102 ? _5187 : g_len_cap;
    assign _5190 = g_len_cap ? _585 : _5188;
    assign _5192 = _908 ? _585 : _5190;
    assign _221 = _5192;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_len_cap <= _585;
        else
            g_len_cap <= _221;
    end
    assign _5195 = g_len_cap ? _5194 : g_len_known;
    assign _5197 = _908 ? _585 : _5195;
    assign _222 = _5197;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_len_known <= _585;
        else
            g_len_known <= _222;
    end
    assign _1317 = g_len_known ? _1316 : _214;
    assign _6311 = g_cnt + _6956;
    assign _6312 = _1319 ? _6311 : _6309;
    assign _6313 = _1304 ? _6312 : _6309;
    assign _6286 = _1159 ? _6285 : _1150;
    assign _5077 = _5069[7:7];
    assign _5076 = _5069[6:6];
    assign _5075 = _5069[5:5];
    assign _5074 = _5069[4:4];
    assign _5073 = _5069[3:3];
    assign _5072 = _5069[2:2];
    assign _5071 = _5069[1:1];
    assign _5067 = _5059[7:7];
    assign _5066 = _5059[6:6];
    assign _5065 = _5059[5:5];
    assign _5064 = _5059[4:4];
    assign _5063 = _5059[3:3];
    assign _5062 = _5059[2:2];
    assign _5061 = _5059[1:1];
    assign _632 = _282[127:120];
    assign _631 = _282[119:112];
    assign _630 = _282[111:104];
    assign _629 = _282[103:96];
    assign _628 = _282[95:88];
    assign _627 = _282[87:80];
    assign _626 = _282[79:72];
    assign _625 = _282[71:64];
    assign _624 = _282[63:56];
    assign _623 = _282[55:48];
    assign _622 = _282[47:40];
    assign _621 = _282[39:32];
    assign _620 = _282[31:24];
    assign _619 = _282[23:16];
    assign _618 = _282[15:8];
    assign _5995 = f_pkt_g0 | f_pkt_g1;
    assign _6003 = _5995 | f_pkt_gh;
    assign _5994 = f_fetch_rd | f_sweeping;
    assign _6004 = _5994 | _6003;
    assign _6005 = _6004 | _5869;
    assign _5989 = f_store_we | f_rmw_go;
    assign _224 = host_rec_wdata;
    assign _5985 = _282[7:0];
    assign _5982 = _5890[3:0];
    assign _5984 = _5982 == _2772;
    assign _5986 = _5984 ? _5910 : _5985;
    assign _5980 = _282[15:8];
    assign _5977 = _5890[3:0];
    assign _5979 = _5977 == _3975;
    assign _5981 = _5979 ? _5910 : _5980;
    assign _5975 = _282[23:16];
    assign _5973 = 4'b0010;
    assign _5972 = _5890[3:0];
    assign _5974 = _5972 == _5973;
    assign _5976 = _5974 ? _5910 : _5975;
    assign _5970 = _282[31:24];
    assign _5968 = 4'b0011;
    assign _5967 = _5890[3:0];
    assign _5969 = _5967 == _5968;
    assign _5971 = _5969 ? _5910 : _5970;
    assign _5965 = _282[39:32];
    assign _5963 = 4'b0100;
    assign _5962 = _5890[3:0];
    assign _5964 = _5962 == _5963;
    assign _5966 = _5964 ? _5910 : _5965;
    assign _5960 = _282[47:40];
    assign _5958 = 4'b0101;
    assign _5957 = _5890[3:0];
    assign _5959 = _5957 == _5958;
    assign _5961 = _5959 ? _5910 : _5960;
    assign _5955 = _282[55:48];
    assign _5953 = 4'b0110;
    assign _5952 = _5890[3:0];
    assign _5954 = _5952 == _5953;
    assign _5956 = _5954 ? _5910 : _5955;
    assign _5950 = _282[63:56];
    assign _5948 = 4'b0111;
    assign _5947 = _5890[3:0];
    assign _5949 = _5947 == _5948;
    assign _5951 = _5949 ? _5910 : _5950;
    assign _5945 = _282[71:64];
    assign _5942 = _5890[3:0];
    assign _5944 = _5942 == _2617;
    assign _5946 = _5944 ? _5910 : _5945;
    assign _5940 = _282[79:72];
    assign _5938 = 4'b1001;
    assign _5937 = _5890[3:0];
    assign _5939 = _5937 == _5938;
    assign _5941 = _5939 ? _5910 : _5940;
    assign _5935 = _282[87:80];
    assign _5933 = 4'b1010;
    assign _5932 = _5890[3:0];
    assign _5934 = _5932 == _5933;
    assign _5936 = _5934 ? _5910 : _5935;
    assign _5930 = _282[95:88];
    assign _5928 = 4'b1011;
    assign _5927 = _5890[3:0];
    assign _5929 = _5927 == _5928;
    assign _5931 = _5929 ? _5910 : _5930;
    assign _5925 = _282[103:96];
    assign _5923 = 4'b1100;
    assign _5922 = _5890[3:0];
    assign _5924 = _5922 == _5923;
    assign _5926 = _5924 ? _5910 : _5925;
    assign _5920 = _282[111:104];
    assign _5918 = 4'b1101;
    assign _5917 = _5890[3:0];
    assign _5919 = _5917 == _5918;
    assign _5921 = _5919 ? _5910 : _5920;
    assign _5915 = _282[119:112];
    assign _5913 = 4'b1110;
    assign _5912 = _5890[3:0];
    assign _5914 = _5912 == _5913;
    assign _5916 = _5914 ? _5910 : _5915;
    assign _226 = host_pkt_wdata;
    assign _5205 = _5201 ? _226 : _5204;
    assign _227 = _5205;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5204 <= _612;
        else
            _5204 <= _227;
    end
    assign f_pkt_pd1 = g_byte;
    assign _5209 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _229 = _5209;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pkt_wd1 <= _612;
        else
            f_pkt_wd1 <= _229;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _5213 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _231 = _5213;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pkt_wd0 <= _612;
        else
            f_pkt_wd0 <= _231;
    end
    always @* begin
        case (_3236)
        0:
            _5910 = f_pkt_wd0;
        1:
            _5910 = f_pkt_wd1;
        2:
            _5910 = _5204;
        default:
            _5910 = _5204;
        endcase
    end
    assign _5909 = _282[127:120];
    assign _5907 = 4'b1111;
    assign _5906 = _5890[3:0];
    assign _5908 = _5906 == _5907;
    assign _5911 = _5908 ? _5910 : _5909;
    assign _5987 = { _5911,
                     _5916,
                     _5921,
                     _5926,
                     _5931,
                     _5936,
                     _5941,
                     _5946,
                     _5951,
                     _5956,
                     _5961,
                     _5966,
                     _5971,
                     _5976,
                     _5981,
                     _5986 };
    assign _5988 = f_store_we ? _224 : _5987;
    always @(posedge _500) begin
        if (_5989)
            _5990[_5905] <= _5988;
    end
    assign _5900 = f_pf_n[1:0];
    assign _5899 = f_beat_r[1:0];
    assign _5901 = _1449 ? _5900 : _5899;
    assign f_beat = { gnd,
                      _5901 };
    assign _5903 = f_beat[1:0];
    assign _5904 = { _1447,
                     _5903 };
    assign _5216 = 13'b0000000000001;
    assign _5217 = f_sw_cnt + _5216;
    assign _5215 = _4378 ? _3374 : f_sw_cnt;
    assign _5218 = f_sweeping ? _5217 : _5215;
    assign _232 = _5218;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_sw_cnt <= _3374;
        else
            f_sw_cnt <= _232;
    end
    assign _5897 = f_sw_cnt[11:4];
    assign _234 = host_rec_waddr;
    assign _5893 = f_pf_n[1:0];
    assign _4689 = _4671 ? _4650 : _4654;
    assign _4688 = _4674 ? _4659 : _4664;
    assign _4690 = _4685 ? _4689 : _4688;
    assign _4686 = _4674 | _4676;
    assign _4685 = _4671 | _4672;
    assign _4687 = _4685 | _4686;
    assign _4691 = _4687 ? _4690 : _4664;
    assign _4682 = _4653 ? _4650 : _4654;
    assign _4681 = _4662 ? _4659 : _4664;
    assign _4683 = _4678 ? _4682 : _4681;
    assign _4679 = _4662 | _4667;
    assign _4678 = _4653 | _4657;
    assign _4680 = _4678 | _4679;
    assign _4684 = _4680 ? _4683 : _4664;
    assign _2503 = _2037[62:62];
    assign _2502 = _2500 == _2772;
    assign _2504 = _2502 & _2503;
    assign _2505 = _2504 & f_tx_last;
    assign _2506 = ~ _2505;
    assign _2500 = _2037[61:58];
    always @* begin
        case (_2500)
        0:
            _2507 = _2506;
        1:
            _2507 = _1902;
        2:
            _2507 = _1906;
        3:
            _2507 = _1910;
        4:
            _2507 = f_tx_empty;
        5:
            _2507 = _1271;
        6:
            _2507 = f_flag6;
        7:
            _2507 = _1952;
        8:
            _2507 = _676;
        9:
            _2507 = _1179;
        10:
            _2507 = _1182;
        11:
            _2507 = _1185;
        12:
            _2507 = _945;
        13:
            _2507 = _1169;
        14:
            _2507 = _1960;
        default:
            _2507 = _1175;
        endcase
    end
    assign _2508 = _2507 ^ _2503;
    assign _4664 = _2037[110:105];
    assign _4665 = _4664 == _1447;
    assign _4666 = ~ _4665;
    assign f_valid3 = _2037[111:111];
    assign _4667 = f_valid3 & _4666;
    assign _4676 = _4667 & _2508;
    assign _2335 = _2031[62:62];
    assign _2334 = _2332 == _2772;
    assign _2336 = _2334 & _2335;
    assign _2337 = _2336 & f_tx_last;
    assign _2338 = ~ _2337;
    assign _2332 = _2031[61:58];
    always @* begin
        case (_2332)
        0:
            _2339 = _2338;
        1:
            _2339 = _1902;
        2:
            _2339 = _1906;
        3:
            _2339 = _1910;
        4:
            _2339 = f_tx_empty;
        5:
            _2339 = _1271;
        6:
            _2339 = f_flag6;
        7:
            _2339 = _1952;
        8:
            _2339 = _676;
        9:
            _2339 = _1179;
        10:
            _2339 = _1182;
        11:
            _2339 = _1185;
        12:
            _2339 = _945;
        13:
            _2339 = _1169;
        14:
            _2339 = _1960;
        default:
            _2339 = _1175;
        endcase
    end
    assign _2340 = _2339 ^ _2335;
    assign _4659 = _2031[110:105];
    assign _4660 = _4659 == _1447;
    assign _4661 = ~ _4660;
    assign f_valid2 = _2031[111:111];
    assign _4662 = f_valid2 & _4661;
    assign _4674 = _4662 & _2340;
    assign _2168 = _2025[62:62];
    assign _2167 = _2165 == _2772;
    assign _2169 = _2167 & _2168;
    assign _2170 = _2169 & f_tx_last;
    assign _2171 = ~ _2170;
    assign _2165 = _2025[61:58];
    always @* begin
        case (_2165)
        0:
            _2172 = _2171;
        1:
            _2172 = _1902;
        2:
            _2172 = _1906;
        3:
            _2172 = _1910;
        4:
            _2172 = f_tx_empty;
        5:
            _2172 = _1271;
        6:
            _2172 = f_flag6;
        7:
            _2172 = _1952;
        8:
            _2172 = _676;
        9:
            _2172 = _1179;
        10:
            _2172 = _1182;
        11:
            _2172 = _1185;
        12:
            _2172 = _945;
        13:
            _2172 = _1169;
        14:
            _2172 = _1960;
        default:
            _2172 = _1175;
        endcase
    end
    assign _2173 = _2172 ^ _2168;
    assign _4654 = _2025[110:105];
    assign _4655 = _4654 == _1447;
    assign _4656 = ~ _4655;
    assign _4657 = f_valid1 & _4656;
    assign _4672 = _4657 & _2173;
    assign _5222 = _1159 ? _587 : _5220;
    assign _5220 = _1117 ? _587 : _1175;
    assign _5223 = _1102 ? _5222 : _5220;
    assign _5225 = _908 ? _585 : _5223;
    assign _5227 = _906 ? _585 : _5225;
    assign _235 = _5227;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1175 <= _585;
        else
            _1175 <= _235;
    end
    assign _5517 = _5246[7:0];
    assign _5518 = _5517 == _5316;
    assign _5483 = _5246[7:0];
    assign _5484 = _5483 + _5316;
    assign _5485 = { _612,
                     _5484 };
    assign _5479 = 16'b1010000000000001;
    assign _5477 = _5471[15:1];
    assign _5478 = { _585,
                     _5477 };
    assign _5480 = _5478 ^ _5479;
    assign _5474 = _5471[15:1];
    assign _5475 = { _585,
                     _5474 };
    assign _5467 = _5461[15:1];
    assign _5468 = { _585,
                     _5467 };
    assign _5470 = _5468 ^ _5479;
    assign _5464 = _5461[15:1];
    assign _5465 = { _585,
                     _5464 };
    assign _5457 = _5451[15:1];
    assign _5458 = { _585,
                     _5457 };
    assign _5460 = _5458 ^ _5479;
    assign _5454 = _5451[15:1];
    assign _5455 = { _585,
                     _5454 };
    assign _5447 = _5441[15:1];
    assign _5448 = { _585,
                     _5447 };
    assign _5450 = _5448 ^ _5479;
    assign _5444 = _5441[15:1];
    assign _5445 = { _585,
                     _5444 };
    assign _5437 = _5431[15:1];
    assign _5438 = { _585,
                     _5437 };
    assign _5440 = _5438 ^ _5479;
    assign _5434 = _5431[15:1];
    assign _5435 = { _585,
                     _5434 };
    assign _5427 = _5421[15:1];
    assign _5428 = { _585,
                     _5427 };
    assign _5430 = _5428 ^ _5479;
    assign _5424 = _5421[15:1];
    assign _5425 = { _585,
                     _5424 };
    assign _5417 = _5411[15:1];
    assign _5418 = { _585,
                     _5417 };
    assign _5420 = _5418 ^ _5479;
    assign _5414 = _5411[15:1];
    assign _5415 = { _585,
                     _5414 };
    assign _5407 = _5401[15:1];
    assign _5408 = { _585,
                     _5407 };
    assign _5410 = _5408 ^ _5479;
    assign _5404 = _5401[15:1];
    assign _5405 = { _585,
                     _5404 };
    assign _5400 = { _612,
                     _5316 };
    assign _5401 = _5246 ^ _5400;
    assign _5402 = _5401[0:0];
    assign _5411 = _5402 ? _5410 : _5405;
    assign _5412 = _5411[0:0];
    assign _5421 = _5412 ? _5420 : _5415;
    assign _5422 = _5421[0:0];
    assign _5431 = _5422 ? _5430 : _5425;
    assign _5432 = _5431[0:0];
    assign _5441 = _5432 ? _5440 : _5435;
    assign _5442 = _5441[0:0];
    assign _5451 = _5442 ? _5450 : _5445;
    assign _5452 = _5451[0:0];
    assign _5461 = _5452 ? _5460 : _5455;
    assign _5462 = _5461[0:0];
    assign _5471 = _5462 ? _5470 : _5465;
    assign _5472 = _5471[0:0];
    assign _5481 = _5472 ? _5480 : _5475;
    assign _5395 = 8'b00000111;
    assign _5392 = _5387[6:0];
    assign _5394 = { _5392,
                     _585 };
    assign _5396 = _5394 ^ _5395;
    assign _5389 = _5387[6:0];
    assign _5391 = { _5389,
                     _585 };
    assign _5382 = _5377[6:0];
    assign _5384 = { _5382,
                     _585 };
    assign _5386 = _5384 ^ _5395;
    assign _5379 = _5377[6:0];
    assign _5381 = { _5379,
                     _585 };
    assign _5372 = _5367[6:0];
    assign _5374 = { _5372,
                     _585 };
    assign _5376 = _5374 ^ _5395;
    assign _5369 = _5367[6:0];
    assign _5371 = { _5369,
                     _585 };
    assign _5362 = _5357[6:0];
    assign _5364 = { _5362,
                     _585 };
    assign _5366 = _5364 ^ _5395;
    assign _5359 = _5357[6:0];
    assign _5361 = { _5359,
                     _585 };
    assign _5352 = _5347[6:0];
    assign _5354 = { _5352,
                     _585 };
    assign _5356 = _5354 ^ _5395;
    assign _5349 = _5347[6:0];
    assign _5351 = { _5349,
                     _585 };
    assign _5342 = _5337[6:0];
    assign _5344 = { _5342,
                     _585 };
    assign _5346 = _5344 ^ _5395;
    assign _5339 = _5337[6:0];
    assign _5341 = { _5339,
                     _585 };
    assign _5332 = _5327[6:0];
    assign _5334 = { _5332,
                     _585 };
    assign _5336 = _5334 ^ _5395;
    assign _5329 = _5327[6:0];
    assign _5331 = { _5329,
                     _585 };
    assign _5322 = _5317[6:0];
    assign _5324 = { _5322,
                     _585 };
    assign _5326 = _5324 ^ _5395;
    assign _5319 = _5317[6:0];
    assign _5321 = { _5319,
                     _585 };
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5315 <= _612;
        else
            _5315 <= _5312;
    end
    assign _5249 = _242[2:2];
    assign _5316 = _5249 ? _5315 : f_eng_d;
    assign _5248 = _5246[7:0];
    assign _5317 = _5248 ^ _5316;
    assign _5318 = _5317[7:7];
    assign _5327 = _5318 ? _5326 : _5321;
    assign _5328 = _5327[7:7];
    assign _5337 = _5328 ? _5336 : _5331;
    assign _5338 = _5337[7:7];
    assign _5347 = _5338 ? _5346 : _5341;
    assign _5348 = _5347[7:7];
    assign _5357 = _5348 ? _5356 : _5351;
    assign _5358 = _5357[7:7];
    assign _5367 = _5358 ? _5366 : _5361;
    assign _5368 = _5367[7:7];
    assign _5377 = _5368 ? _5376 : _5371;
    assign _5378 = _5377[7:7];
    assign _5387 = _5378 ? _5386 : _5381;
    assign _5388 = _5387[7:7];
    assign _5397 = _5388 ? _5396 : _5391;
    assign _5398 = { _612,
                     _5397 };
    assign _5242 = _5228 == _3430;
    assign _5245 = _5242 ? _3356 : _2538;
    assign _5489 = _5228 == _2860;
    assign _5491 = _5489 ? _2538 : _5245;
    assign _5487 = _5237 ? _5486 : _597;
    assign _5492 = _5231 ? _5491 : _5487;
    assign _236 = _5492;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _597 <= _2538;
        else
            _597 <= _236;
    end
    assign _5508 = _5237 ? _585 : _5240;
    assign _5504 = f_w_rx_pin[2:2];
    assign _5502 = f_w_rx_op == _2860;
    assign _5503 = _2555 & _5502;
    assign _5505 = _5503 & _5504;
    assign _5500 = _5499 | _332;
    assign _5506 = _5500 | _5505;
    assign _5510 = _5506 ? _587 : _5508;
    assign _5512 = _5231 ? _585 : _5510;
    assign _237 = _5512;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5240 <= _585;
        else
            _5240 <= _237;
    end
    assign _5246 = _5240 ? _5245 : _597;
    always @* begin
        case (_5228)
        0:
            _5486 = _5246;
        1:
            _5486 = _5398;
        2:
            _5486 = _5481;
        default:
            _5486 = _5485;
        endcase
    end
    assign _5516 = _5486 == _2538;
    assign _5514 = _5228 == _2781;
    assign _5519 = _5514 ? _5518 : _5516;
    assign _5233 = f_act_en & _3049;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5236 <= _585;
        else
            _5236 <= _5233;
    end
    assign _5232 = _242[2:2];
    assign _5237 = _5232 ? _5236 : f_eng_push;
    assign _5520 = _5237 ? _5519 : _1959;
    assign _5228 = _242[1:0];
    assign _5230 = _5228 == _2860;
    assign _5231 = _539 | _5230;
    assign _5522 = _5231 ? _585 : _5520;
    assign _238 = _5522;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1959 <= _585;
        else
            _1959 <= _238;
    end
    assign _5525 = _1304 ? _5524 : g_sr;
    assign _5526 = _1159 ? g_sr : _5525;
    assign _5527 = _1102 ? _5526 : g_sr;
    assign _5529 = _908 ? _2538 : _5527;
    assign _239 = _5529;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_sr <= _2538;
        else
            g_sr <= _239;
    end
    assign _5523 = g_sr[14:0];
    assign _5524 = { _5523,
                     _1150 };
    assign _5531 = _5524 ^ _246;
    assign _5532 = _5531 & _244;
    assign _5534 = _5532 == _2538;
    assign _5530 = ~ _354;
    assign _5535 = _5530 & _5534;
    assign _5537 = _5535 ? _587 : _1172;
    assign _5538 = _1304 ? _5537 : _1172;
    assign _5539 = _1159 ? _1172 : _5538;
    assign _5540 = _1102 ? _5539 : _1172;
    assign _5542 = _908 ? _585 : _5540;
    assign _5544 = _906 ? _585 : _5542;
    assign _240 = _5544;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1172 <= _585;
        else
            _1172 <= _240;
    end
    assign _242 = host_crc_cfg;
    assign _1953 = _242[1:0];
    assign _1955 = _1953 == _2860;
    assign _1956 = ~ _1955;
    assign _1960 = _1956 ? _1959 : _1172;
    assign _244 = host_lane1_sync_mask;
    assign _246 = host_lane1_sync;
    assign _5577 = g_crc[31:16];
    assign _5578 = _5577 ^ _246;
    assign _5579 = _5578 & _244;
    assign _5581 = _5579 == _2538;
    assign _5552 = _1150 == _5050;
    assign _5553 = ~ _5552;
    assign _5555 = _5551 ? _5554 : g_crc_bad;
    assign _5556 = _1304 ? _5555 : g_crc_bad;
    assign _5557 = _1159 ? g_crc_bad : _5556;
    assign _5558 = _1102 ? _5557 : g_crc_bad;
    assign _5560 = _908 ? _585 : _5558;
    assign _247 = _5560;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_crc_bad <= _585;
        else
            g_crc_bad <= _247;
    end
    assign _5554 = g_crc_bad | _5553;
    assign _5571 = ~ _5554;
    assign _5570 = g_left == _6795;
    assign _5572 = _5570 ? _5571 : _1169;
    assign _5573 = _5551 ? _5572 : _1169;
    assign _5574 = _1304 ? _5573 : _1169;
    assign _5575 = _1159 ? _1169 : _5574;
    assign _5576 = _1102 ? _5575 : _1169;
    assign _5564 = ~ _906;
    assign _5562 = ~ _908;
    assign _5561 = g_rx_push & _354;
    assign _5563 = _5561 & _5562;
    assign _5565 = _5563 & _5564;
    assign _248 = _5565;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_resid_chk <= _585;
        else
            g_resid_chk <= _248;
    end
    assign _5582 = g_resid_chk ? _5581 : _5576;
    assign _5584 = _908 ? _585 : _5582;
    assign _5586 = _906 ? _585 : _5584;
    assign _249 = _5586;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1169 <= _585;
        else
            _1169 <= _249;
    end
    assign _5590 = _896 ? _587 : _5588;
    assign _5588 = _854 ? _587 : _1185;
    assign _5591 = _839 ? _5590 : _5588;
    assign _5593 = _639 ? _585 : _5591;
    assign _5595 = _637 ? _585 : _5593;
    assign _250 = _5595;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1185 <= _585;
        else
            _1185 <= _250;
    end
    assign _5602 = _5601 ^ _255;
    assign _5603 = _5602 & _253;
    assign _5605 = _5603 == _2538;
    assign _5596 = ~ _422;
    assign _5606 = _5596 & _5605;
    assign _5608 = _5606 ? _587 : _1182;
    assign _5609 = _1188 ? _5608 : _1182;
    assign _5610 = _896 ? _1182 : _5609;
    assign _5611 = _839 ? _5610 : _1182;
    assign _5613 = _639 ? _585 : _5611;
    assign _5615 = _637 ? _585 : _5613;
    assign _251 = _5615;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1182 <= _585;
        else
            _1182 <= _251;
    end
    assign _253 = host_lane0_sync_mask;
    assign _255 = host_lane0_sync;
    assign _5648 = g_crc_0[31:16];
    assign _5649 = _5648 ^ _255;
    assign _5650 = _5649 & _253;
    assign _5652 = _5650 == _2538;
    assign _5623 = _887 == _4760;
    assign _5624 = ~ _5623;
    assign _5626 = _5622 ? _5625 : g_crc_bad_0;
    assign _5627 = _1188 ? _5626 : g_crc_bad_0;
    assign _5628 = _896 ? g_crc_bad_0 : _5627;
    assign _5629 = _839 ? _5628 : g_crc_bad_0;
    assign _5631 = _639 ? _585 : _5629;
    assign _256 = _5631;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_crc_bad_0 <= _585;
        else
            g_crc_bad_0 <= _256;
    end
    assign _5625 = g_crc_bad_0 | _5624;
    assign _5642 = ~ _5625;
    assign _5641 = g_left_0 == _6795;
    assign _5643 = _5641 ? _5642 : _1179;
    assign _5644 = _5622 ? _5643 : _1179;
    assign _5645 = _1188 ? _5644 : _1179;
    assign _5646 = _896 ? _1179 : _5645;
    assign _5647 = _839 ? _5646 : _1179;
    assign _5635 = ~ _637;
    assign _5633 = ~ _639;
    assign _5632 = g_rx_push_0 & _422;
    assign _5634 = _5632 & _5633;
    assign _5636 = _5634 & _5635;
    assign _257 = _5636;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_resid_chk_0 <= _585;
        else
            g_resid_chk_0 <= _257;
    end
    assign _5653 = g_resid_chk_0 ? _5652 : _5647;
    assign _5655 = _639 ? _585 : _5653;
    assign _5657 = _637 ? _585 : _5655;
    assign _258 = _5657;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1179 <= _585;
        else
            _1179 <= _258;
    end
    assign _260 = host_match_addr;
    assign _1951 = f_rx_sr[7:1];
    assign _1952 = _1951 == _260;
    assign _1947 = _1933[7:7];
    assign _1945 = _1933[6:6];
    assign _1943 = _1933[5:5];
    assign _1941 = _1933[4:4];
    assign _1939 = _1933[3:3];
    assign _1937 = _1933[2:2];
    assign _1935 = _1933[1:1];
    assign _5672 = f_w_rx_op == _3430;
    assign _5670 = f_w_rx_op == _2809;
    assign _5673 = _5670 | _5672;
    assign _5674 = _2555 & _5673;
    assign _5721 = _5674 ? _5720 : _612;
    assign _5723 = _5668 ? _612 : _5721;
    assign _261 = _5723;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1933 <= _612;
        else
            _1933 <= _261;
    end
    assign _1934 = _1933[0:0];
    assign _1936 = _1934 ^ _1935;
    assign _1938 = _1936 ^ _1937;
    assign _1940 = _1938 ^ _1939;
    assign _1942 = _1940 ^ _1941;
    assign _1944 = _1942 ^ _1943;
    assign _1946 = _1944 ^ _1945;
    assign _1948 = _1946 ^ _1947;
    assign _5664 = f_w_rx_pin[1:1];
    assign _5663 = f_w_rx_op == _2781;
    assign _5665 = _5663 & _5664;
    assign _5660 = f_w_rx_pin[2:2];
    assign _5659 = f_w_rx_op == _2860;
    assign _5661 = _5659 & _5660;
    assign _5666 = _5661 | _5665;
    assign _5667 = _2555 & _5666;
    assign _5668 = _539 | _5667;
    assign _5725 = _5668 ? _585 : _1949;
    assign _262 = _5725;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1930 <= _585;
        else
            _1930 <= _262;
    end
    assign _1949 = _1930 ^ _1948;
    assign _1926 = f_rx_sr[7:7];
    assign _1924 = f_rx_sr[6:6];
    assign _1922 = f_rx_sr[5:5];
    assign _1920 = f_rx_sr[4:4];
    assign _1918 = f_rx_sr[3:3];
    assign _1916 = f_rx_sr[2:2];
    assign _1914 = f_rx_sr[1:1];
    assign _1913 = f_rx_sr[0:0];
    assign _1915 = _1913 ^ _1914;
    assign _1917 = _1915 ^ _1916;
    assign _1919 = _1917 ^ _1918;
    assign _1921 = _1919 ^ _1920;
    assign _1923 = _1921 ^ _1922;
    assign _1925 = _1923 ^ _1924;
    assign _1927 = _1925 ^ _1926;
    assign _264 = host_par_run;
    assign f_flag6 = _264 ? _1949 : _1927;
    assign _5763 = f_rx_used + _6795;
    assign _5761 = f_rx_used - _6795;
    assign _5764 = _4042 ? _5763 : _5761;
    assign _5757 = f_rx_rc - _6795;
    assign _5758 = _4056 ? _5757 : f_rx_rc;
    assign _5753 = ~ _332;
    assign _5747 = ~ f_eng_push;
    assign _5748 = _5499 & _5747;
    assign _5736 = _5499 & f_eng_push;
    assign _5735 = _5734 | _5499;
    assign _5737 = _2600 ? _5736 : _5735;
    assign _5730 = ~ _2600;
    assign _5731 = _5730 & _5499;
    assign _5738 = f_eng_wait ? _5737 : _5731;
    assign _5727 = ~ f_eng_push;
    assign _5726 = ~ f_eng_wait;
    assign _5728 = _5726 & _5727;
    assign _5729 = _332 | _5728;
    assign _5740 = _5729 ? _585 : _5738;
    assign _265 = _5740;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5734 <= _585;
        else
            _5734 <= _265;
    end
    assign _5749 = _5734 | _5748;
    assign _5746 = f_eng_wait & _2600;
    assign _5750 = _5746 & _5749;
    assign _5743 = ~ f_eng_push;
    assign _5744 = _5743 | _2600;
    assign _5495 = f_w_rx_pin[1:1];
    assign _5493 = ~ f_entry_now;
    assign _5494 = _2573 & _5493;
    assign _5496 = _5494 & _5495;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5499 <= _585;
        else
            _5499 <= _5496;
    end
    assign _5741 = ~ f_eng_wait;
    assign _5742 = _5741 & _5499;
    assign _5745 = _5742 & _5744;
    assign _5751 = _5745 | _5750;
    assign _266 = _5751;
    assign _5754 = _266 & _5753;
    assign _5752 = ~ _330;
    assign _5755 = _5752 | _5754;
    assign _5766 = _5755 ? _5765 : _5758;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5769 <= _1446;
        else
            _5769 <= _5766;
    end
    assign f_rx_rc = _5769;
    assign _4038 = f_rx_rc == _1446;
    assign _4055 = ~ _4038;
    assign _269 = host_rx_pop;
    assign _4056 = _269 & _4055;
    assign _4041 = ~ _332;
    assign _4039 = ~ _1271;
    assign _5776 = ~ _5775;
    assign _5772 = f_eng_wait | f_eng_push;
    assign _5770 = _1303 | _1385;
    assign _5771 = _1269 | _5770;
    assign _5773 = _5771 | _5772;
    assign _5777 = _5773 & _5776;
    assign f_rx_push = _5777;
    assign _4040 = f_rx_push & _4039;
    assign _4042 = _4040 & _4041;
    assign _5759 = _4042 ^ _4056;
    assign _5765 = _5759 ? _5764 : f_rx_used;
    assign _5778 = _332 ? _5758 : _5765;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5781 <= _1446;
        else
            _5781 <= _5778;
    end
    assign f_rx_used = _5781;
    assign _1271 = f_rx_used == _2776;
    assign _1910 = f_rx_sr[0:0];
    assign _5801 = f_tx_sr[7:1];
    assign _5802 = { vdd,
                     _5801 };
    assign _5797 = f_tx_sr[7:4];
    assign _5798 = { _5907,
                     _5797 };
    assign _5794 = f_tx_sr[7:2];
    assign _5795 = { _2781,
                     _5794 };
    assign _5791 = f_tx_sr[7:1];
    assign _5792 = { vdd,
                     _5791 };
    assign _4303 = f_w_rx_pin[1:0];
    assign _4301 = f_w_rx_op == _2860;
    assign _4304 = _4301 ? _4303 : _2860;
    always @* begin
        case (_4304)
        0:
            _5800 = _5792;
        1:
            _5800 = _5795;
        2:
            _5800 = _5798;
        default:
            _5800 = _1292;
        endcase
    end
    assign _5803 = f_entry_now ? _5802 : _5800;
    assign _5789 = _5312[7:7];
    assign _5788 = _5312[6:6];
    assign _5787 = _5312[5:5];
    assign _5786 = _5312[4:4];
    assign _5785 = _5312[3:3];
    assign _5784 = _5312[2:2];
    assign _5783 = _5312[1:1];
    assign _5782 = _5312[0:0];
    assign _5790 = { _5782,
                     _5783,
                     _5784,
                     _5785,
                     _5786,
                     _5787,
                     _5788,
                     _5789 };
    assign _5312 = f_tx_empty ? _1292 : _4973;
    always @* begin
        case (f_a_tx_op)
        0:
            _5804 = f_tx_sr;
        1:
            _5804 = _5312;
        2:
            _5804 = _5790;
        default:
            _5804 = _5803;
        endcase
    end
    assign _5805 = f_act_en ? _5804 : f_tx_sr;
    assign _272 = _5805;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tx_sr <= _612;
        else
            f_tx_sr <= _272;
    end
    assign _1906 = f_tx_sr[0:0];
    assign _274 = host_cnt_b;
    assign _5818 = _600 + _1296;
    assign _276 = host_cnt_a;
    assign _278 = host_cnt_updown;
    assign _5819 = _278 ? _5818 : _276;
    assign _5816 = _600 - _1296;
    assign _5812 = _1559[30:29];
    assign _5811 = _1552[30:29];
    assign _5813 = _1449 ? _5812 : _5811;
    assign _5809 = _2037[99:98];
    assign _5808 = _2031[99:98];
    assign _5807 = _2025[99:98];
    assign _5806 = _1478[99:98];
    always @* begin
        case (f_winner)
        0:
            _5810 = _5806;
        1:
            _5810 = _5807;
        2:
            _5810 = _5808;
        default:
            _5810 = _5809;
        endcase
    end
    assign _5814 = f_entry_now ? _5813 : _5810;
    always @* begin
        case (_5814)
        0:
            _5820 = _600;
        1:
            _5820 = _5816;
        2:
            _5820 = _5819;
        default:
            _5820 = _274;
        endcase
    end
    assign _5821 = f_act_en ? _5820 : _600;
    assign _279 = _5821;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _600 <= _612;
        else
            _600 <= _279;
    end
    assign _1902 = _600 == _612;
    assign f_tx_head_mark = _4972[8:8];
    assign _5828 = ~ f_tx_empty;
    assign _5830 = _5828 & f_tx_head_mark;
    assign _5825 = f_a_tx_op == _3430;
    assign _5823 = f_a_tx_op == _2809;
    assign _5826 = _5823 | _5825;
    assign _5827 = f_act_en & _5826;
    assign _5831 = _5827 ? _5830 : f_tx_last;
    assign _280 = _5831;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_tx_last <= _585;
        else
            f_tx_last <= _280;
    end
    assign _1894 = _1478[62:62];
    assign _1893 = _1891 == _2772;
    assign _1895 = _1893 & _1894;
    assign _1899 = _1895 & f_tx_last;
    assign _1900 = ~ _1899;
    assign _1891 = _1478[61:58];
    always @* begin
        case (_1891)
        0:
            _1961 = _1900;
        1:
            _1961 = _1902;
        2:
            _1961 = _1906;
        3:
            _1961 = _1910;
        4:
            _1961 = f_tx_empty;
        5:
            _1961 = _1271;
        6:
            _1961 = f_flag6;
        7:
            _1961 = _1952;
        8:
            _1961 = _676;
        9:
            _1961 = _1179;
        10:
            _1961 = _1182;
        11:
            _1961 = _1185;
        12:
            _1961 = _945;
        13:
            _1961 = _1169;
        14:
            _1961 = _1960;
        default:
            _1961 = _1175;
        endcase
    end
    assign _1962 = _1961 ^ _1894;
    assign _4671 = _4653 & _1962;
    assign _4673 = _4671 | _4672;
    assign _4675 = _4673 | _4674;
    assign _4677 = _4675 | _4676;
    assign _4692 = _4677 ? _4691 : _4684;
    assign _5832 = _4696 ? _4692 : f_pf_loc;
    assign _281 = _5832;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pf_loc <= _1446;
        else
            f_pf_loc <= _281;
    end
    assign _5894 = { f_pf_loc,
                     _5893 };
    assign _5892 = _5891[11:4];
    assign _5895 = _5869 ? _5894 : _5892;
    assign _5896 = f_store_we ? _234 : _5895;
    assign _5898 = f_sweeping ? _5897 : _5896;
    assign _5905 = f_fetch_rd ? _5904 : _5898;
    assign _5991 = _5990[_5905];
    always @(posedge _500) begin
        if (_6005)
            _6006 <= _5991;
    end
    assign _282 = _6006;
    assign _617 = _282[7:0];
    always @* begin
        case (_3236)
        0:
            _5890 = f_pkt_wa0;
        1:
            _5890 = f_pkt_wa1;
        2:
            _5890 = _5877;
        default:
            _5890 = _5877;
        endcase
    end
    assign _5887 = f_pkt_addr0[11:0];
    assign _6007 = f_pkt_addr0[11:0];
    assign _6008 = f_pkt_acc0 ? _6007 : f_pkt_wa0;
    assign _283 = _6008;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pkt_wa0 <= _2870;
        else
            f_pkt_wa0 <= _283;
    end
    assign _5888 = f_pkt_tx_req0 ? _5887 : f_pkt_wa0;
    assign _5881 = f_pkt_addr1[11:0];
    assign _6009 = f_pkt_addr1[11:0];
    assign _6010 = f_pkt_acc1 ? _6009 : f_pkt_wa1;
    assign _284 = _6010;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pkt_wa1 <= _2870;
        else
            f_pkt_wa1 <= _284;
    end
    assign _5882 = f_pkt_tx_req1 ? _5881 : f_pkt_wa1;
    assign _5200 = ~ f_sweeping;
    assign _286 = host_pkt_addr;
    assign _3152 = { gnd,
                     _286 };
    assign _3155 = _3152 < _3154;
    assign _3156 = _289 & _3155;
    assign _6014 = ~ _6013;
    assign _6015 = f_pkt_gh & _6014;
    assign _287 = _6015;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _610 <= _585;
        else
            _610 <= _287;
    end
    assign _6021 = _3236 == _3430;
    assign _6022 = f_rmw_go & _6021;
    assign _289 = host_pkt_we;
    assign _6016 = _5201 ? _289 : _6013;
    assign _290 = _6016;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _6013 <= _585;
        else
            _6013 <= _290;
    end
    assign _6018 = ~ _6013;
    assign _5999 = f_pkt_tx_req1 | _5855;
    assign _6000 = ~ _5999;
    assign _5996 = f_pkt_tx_req0 | _5031;
    assign _5997 = ~ _5996;
    assign _5998 = _5011 & _5997;
    assign _6001 = _5998 & _6000;
    assign f_pkt_gh = _6001 & _5861;
    assign _6019 = f_pkt_gh & _6018;
    assign _6023 = _6019 | _6022;
    assign _6025 = _6023 ? _585 : _5861;
    assign _6027 = _5201 ? _587 : _6025;
    assign _6029 = f_spec_we ? _585 : _6027;
    assign _291 = _6029;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5861 <= _585;
        else
            _5861 <= _291;
    end
    assign _6030 = _5861 | _610;
    assign _292 = _6030;
    assign _3157 = _292 | _3156;
    assign _3158 = _294 & _3157;
    assign _5198 = ~ _3158;
    assign _294 = host_pkt_req;
    assign _5199 = _294 & _5198;
    assign _5201 = _5199 & _5200;
    assign _6031 = _5201 ? _286 : _5877;
    assign _295 = _6031;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5877 <= _2870;
        else
            _5877 <= _295;
    end
    assign _5883 = f_pkt_g1 ? _5882 : _5877;
    assign _5889 = f_pkt_g0 ? _5888 : _5883;
    assign _5891 = f_rmw_go ? _5890 : _5889;
    assign _6032 = _5891[3:0];
    assign _296 = _6032;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _616 <= _2772;
        else
            _616 <= _296;
    end
    always @* begin
        case (_616)
        0:
            _633 = _617;
        1:
            _633 = _618;
        2:
            _633 = _619;
        3:
            _633 = _620;
        4:
            _633 = _621;
        5:
            _633 = _622;
        6:
            _633 = _623;
        7:
            _633 = _624;
        8:
            _633 = _625;
        9:
            _633 = _626;
        10:
            _633 = _627;
        11:
            _633 = _628;
        12:
            _633 = _629;
        13:
            _633 = _630;
        14:
            _633 = _631;
        default:
            _633 = _632;
        endcase
    end
    assign _5854 = _378 & _445;
    assign _5855 = _5854 & f_pkt_wv1;
    assign _3249 = f_pkt_addr1 < _3154;
    assign _3250 = ~ _3249;
    assign _3244 = { gnd,
                     _603 };
    assign _298 = host_pkt1_start;
    assign _3243 = { gnd,
                     _298 };
    assign f_pkt_addr1 = _3243 + _3244;
    assign _3246 = f_pkt_addr1[12:12];
    assign _3247 = ~ _3246;
    assign _300 = host_pkt1_len;
    assign _6045 = 12'b000000000001;
    assign _6046 = _603 + _6045;
    assign _6043 = _603 + _6045;
    assign _6041 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6044 = _6041 ? _6043 : _603;
    assign _3238 = _3236 == _2809;
    assign f_pkt_wr1 = f_rmw_go & _3238;
    assign _6034 = f_pkt_wr1 ? _585 : f_pkt_wv1;
    assign _6036 = f_pkt_acc1 ? _587 : _6034;
    assign _6038 = f_spec_we ? _585 : _6036;
    assign _301 = _6038;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pkt_wv1 <= _585;
        else
            f_pkt_wv1 <= _301;
    end
    assign _3214 = ~ f_pkt_wv1;
    assign _3240 = _3214 | f_pkt_wr1;
    assign _3209 = _378 & _445;
    assign f_pkt_push1 = _1382 & _3209;
    assign _3241 = f_pkt_push1 & _3240;
    assign f_pkt_acc1 = _3241 & _3251;
    assign _6047 = f_pkt_acc1 ? _6046 : _6044;
    assign _6049 = _6040 ? _2870 : _6047;
    assign _302 = _6049;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _603 <= _2870;
        else
            _603 <= _302;
    end
    assign _3242 = _603 < _300;
    assign _3248 = _3242 & _3247;
    assign _3251 = _3248 & _3250;
    assign _5851 = ~ _5850;
    assign _5846 = ~ _5845;
    assign _3110 = _937 | _913;
    assign _6057 = _6040 ? _587 : _5840;
    assign _6059 = _6055 ? _585 : _6057;
    assign _303 = _6059;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5840 <= _585;
        else
            _5840 <= _303;
    end
    assign _5836 = ~ _445;
    assign _5837 = _378 & _5836;
    assign _5841 = _5837 & _5840;
    assign _5842 = _5841 & _3110;
    assign _5847 = _5842 & _5846;
    assign _5852 = _5847 & _5851;
    assign f_pkt_tx_req1 = _5852 & _3251;
    assign _5873 = f_pkt_tx_req1 | _5855;
    assign _6083 = f_pkt_wr0 ? _585 : f_pkt_wv0;
    assign _529 = 7'b1000000;
    assign _6063 = _529 < _305;
    assign _305 = host_spec_locs;
    assign _6061 = _305 == _3425;
    assign _6064 = _6061 | _6063;
    assign _6066 = _6064 ? _529 : _305;
    assign _6067 = f_spec_we ? _6066 : _531;
    assign _306 = _6067;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _531 <= _529;
        else
            _531 <= _306;
    end
    assign _3154 = { _531,
                     _1446 };
    assign _3273 = f_pkt_addr0 < _3154;
    assign _3274 = ~ _3273;
    assign _3268 = { gnd,
                     _606 };
    assign _308 = host_pkt0_start;
    assign _3267 = { gnd,
                     _308 };
    assign f_pkt_addr0 = _3267 + _3268;
    assign _3270 = f_pkt_addr0[12:12];
    assign _3271 = ~ _3270;
    assign _310 = host_pkt0_len;
    assign _6073 = _606 + _6045;
    assign _6070 = _606 + _6045;
    assign _6068 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6071 = _6068 ? _6070 : _606;
    assign _6074 = f_pkt_acc0 ? _6073 : _6071;
    assign _6076 = _5008 ? _2870 : _6074;
    assign _311 = _6076;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _606 <= _2870;
        else
            _606 <= _311;
    end
    assign _3266 = _606 < _310;
    assign _3272 = _3266 & _3271;
    assign _3275 = _3272 & _3274;
    assign _6079 = f_pkt_g1 ? _2809 : _3430;
    assign _6081 = f_pkt_g0 ? _2860 : _6079;
    assign _312 = _6081;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3236 <= _2860;
        else
            _3236 <= _312;
    end
    assign _3262 = _3236 == _2860;
    assign _3232 = ~ _3231;
    assign f_rmw_go = _3217 & _3232;
    assign f_pkt_wr0 = f_rmw_go & _3262;
    assign _3260 = ~ f_pkt_wv0;
    assign _3264 = _3260 | f_pkt_wr0;
    assign _3255 = _476 & _474;
    assign f_pkt_push0 = _1266 & _3255;
    assign _3265 = f_pkt_push0 & _3264;
    assign f_pkt_acc0 = _3265 & _3275;
    assign _6085 = f_pkt_acc0 ? _587 : _6083;
    assign _6087 = f_spec_we ? _585 : _6085;
    assign _313 = _6087;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pkt_wv0 <= _585;
        else
            f_pkt_wv0 <= _313;
    end
    assign _5030 = _476 & _474;
    assign _5031 = _5030 & f_pkt_wv0;
    assign _5870 = f_pkt_tx_req0 | _5031;
    assign _5871 = ~ _5870;
    assign _5872 = _5011 & _5871;
    assign f_pkt_g1 = _5872 & _5873;
    assign _6088 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6090 = _6040 ? _585 : _6088;
    assign _6092 = _6055 ? _585 : _6090;
    assign _314 = _6092;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5850 <= _585;
        else
            _5850 <= _314;
    end
    assign _6096 = _5850 ? _633 : _6095;
    assign _315 = _6096;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _6095 <= _612;
        else
            _6095 <= _315;
    end
    assign _316 = _6095;
    assign _4969 = _4781 == _4248;
    assign _4970 = _4778 & _4969;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4971 <= _1583;
        else
            if (_4970)
                _4971 <= _4771;
    end
    assign _4963 = _4781 == _4242;
    assign _4964 = _4778 & _4963;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4965 <= _1583;
        else
            if (_4964)
                _4965 <= _4771;
    end
    assign _4957 = _4781 == _4236;
    assign _4958 = _4778 & _4957;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4959 <= _1583;
        else
            if (_4958)
                _4959 <= _4771;
    end
    assign _4951 = _4781 == _4230;
    assign _4952 = _4778 & _4951;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4953 <= _1583;
        else
            if (_4952)
                _4953 <= _4771;
    end
    assign _4945 = _4781 == _4224;
    assign _4946 = _4778 & _4945;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4947 <= _1583;
        else
            if (_4946)
                _4947 <= _4771;
    end
    assign _4939 = _4781 == _4218;
    assign _4940 = _4778 & _4939;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4941 <= _1583;
        else
            if (_4940)
                _4941 <= _4771;
    end
    assign _4933 = _4781 == _4212;
    assign _4934 = _4778 & _4933;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4935 <= _1583;
        else
            if (_4934)
                _4935 <= _4771;
    end
    assign _4927 = _4781 == _4206;
    assign _4928 = _4778 & _4927;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4929 <= _1583;
        else
            if (_4928)
                _4929 <= _4771;
    end
    assign _4921 = _4781 == _4200;
    assign _4922 = _4778 & _4921;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4923 <= _1583;
        else
            if (_4922)
                _4923 <= _4771;
    end
    assign _4915 = _4781 == _4194;
    assign _4916 = _4778 & _4915;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4917 <= _1583;
        else
            if (_4916)
                _4917 <= _4771;
    end
    assign _4909 = _4781 == _4188;
    assign _4910 = _4778 & _4909;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4911 <= _1583;
        else
            if (_4910)
                _4911 <= _4771;
    end
    assign _4903 = _4781 == _4182;
    assign _4904 = _4778 & _4903;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4905 <= _1583;
        else
            if (_4904)
                _4905 <= _4771;
    end
    assign _4897 = _4781 == _4176;
    assign _4898 = _4778 & _4897;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4899 <= _1583;
        else
            if (_4898)
                _4899 <= _4771;
    end
    assign _4891 = _4781 == _4170;
    assign _4892 = _4778 & _4891;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4893 <= _1583;
        else
            if (_4892)
                _4893 <= _4771;
    end
    assign _4885 = _4781 == _4164;
    assign _4886 = _4778 & _4885;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4887 <= _1583;
        else
            if (_4886)
                _4887 <= _4771;
    end
    assign _4879 = _4781 == _4158;
    assign _4880 = _4778 & _4879;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4881 <= _1583;
        else
            if (_4880)
                _4881 <= _4771;
    end
    assign _4873 = _4781 == _4152;
    assign _4874 = _4778 & _4873;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4875 <= _1583;
        else
            if (_4874)
                _4875 <= _4771;
    end
    assign _4867 = _4781 == _4146;
    assign _4868 = _4778 & _4867;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4869 <= _1583;
        else
            if (_4868)
                _4869 <= _4771;
    end
    assign _4861 = _4781 == _4140;
    assign _4862 = _4778 & _4861;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4863 <= _1583;
        else
            if (_4862)
                _4863 <= _4771;
    end
    assign _4855 = _4781 == _4134;
    assign _4856 = _4778 & _4855;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4857 <= _1583;
        else
            if (_4856)
                _4857 <= _4771;
    end
    assign _4849 = _4781 == _4128;
    assign _4850 = _4778 & _4849;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4851 <= _1583;
        else
            if (_4850)
                _4851 <= _4771;
    end
    assign _4843 = _4781 == _4122;
    assign _4844 = _4778 & _4843;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4845 <= _1583;
        else
            if (_4844)
                _4845 <= _4771;
    end
    assign _4837 = _4781 == _4116;
    assign _4838 = _4778 & _4837;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4839 <= _1583;
        else
            if (_4838)
                _4839 <= _4771;
    end
    assign _4831 = _4781 == _4110;
    assign _4832 = _4778 & _4831;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4833 <= _1583;
        else
            if (_4832)
                _4833 <= _4771;
    end
    assign _4825 = _4781 == _4104;
    assign _4826 = _4778 & _4825;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4827 <= _1583;
        else
            if (_4826)
                _4827 <= _4771;
    end
    assign _4819 = _4781 == _4098;
    assign _4820 = _4778 & _4819;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4821 <= _1583;
        else
            if (_4820)
                _4821 <= _4771;
    end
    assign _4813 = _4781 == _4092;
    assign _4814 = _4778 & _4813;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4815 <= _1583;
        else
            if (_4814)
                _4815 <= _4771;
    end
    assign _4807 = _4781 == _4086;
    assign _4808 = _4778 & _4807;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4809 <= _1583;
        else
            if (_4808)
                _4809 <= _4771;
    end
    assign _4801 = _4781 == _4080;
    assign _4802 = _4778 & _4801;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4803 <= _1583;
        else
            if (_4802)
                _4803 <= _4771;
    end
    assign _4795 = _4781 == _4074;
    assign _4796 = _4778 & _4795;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4797 <= _1583;
        else
            if (_4796)
                _4797 <= _4771;
    end
    assign _4789 = _4781 == _3326;
    assign _4790 = _4778 & _4789;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4791 <= _1583;
        else
            if (_4790)
                _4791 <= _4771;
    end
    assign _6098 = _4781 + _3326;
    assign _6099 = _4778 ? _6098 : _4781;
    assign _317 = _6099;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4781 <= _3324;
        else
            _4781 <= _317;
    end
    assign _4783 = _4781 == _3324;
    assign _4784 = _4778 & _4783;
    assign _6106 = _1303 & _1385;
    assign _6107 = _6106 ? g_byte : _6104;
    assign _6105 = _6101 ? g_byte : _6104;
    assign _6108 = _1389 ? _6107 : _6105;
    assign _318 = _6108;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _6104 <= _612;
        else
            _6104 <= _318;
    end
    assign _6183 = _1303 ? _6104 : g_byte;
    assign _6116 = _6115 ? f_eng_d : _6113;
    assign _6114 = _6110 ? f_eng_d : _6113;
    assign _6117 = _2600 ? _6116 : _6114;
    assign _6118 = _332 ? _6113 : _6117;
    assign _319 = _6118;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _6113 <= _612;
        else
            _6113 <= _319;
    end
    assign _5302 = f_rx_sr[0:0];
    assign _5304 = { _5302,
                     _3425 };
    assign _5300 = f_rx_sr[7:7];
    assign _5301 = { _3425,
                     _5300 };
    assign _5305 = f_rx_msb ? _5304 : _5301;
    assign _5295 = f_rx_sr[1:0];
    assign _5297 = { _5295,
                     _1446 };
    assign _5293 = f_rx_sr[7:6];
    assign _5294 = { _1446,
                     _5293 };
    assign _5298 = f_rx_msb ? _5297 : _5294;
    assign _5288 = f_rx_sr[2:0];
    assign _5290 = { _5288,
                     _3324 };
    assign _5286 = f_rx_sr[7:5];
    assign _5287 = { _3324,
                     _5286 };
    assign _5291 = f_rx_msb ? _5290 : _5287;
    assign _5281 = f_rx_sr[3:0];
    assign _5283 = { _5281,
                     _2772 };
    assign _5279 = f_rx_sr[7:4];
    assign _5280 = { _2772,
                     _5279 };
    assign _5284 = f_rx_msb ? _5283 : _5280;
    assign _5274 = f_rx_sr[4:0];
    assign _5276 = { _5274,
                     _856 };
    assign _5272 = f_rx_sr[7:3];
    assign _5273 = { _856,
                     _5272 };
    assign _5277 = f_rx_msb ? _5276 : _5273;
    assign _5267 = f_rx_sr[5:0];
    assign _5269 = { _5267,
                     _2860 };
    assign _5265 = f_rx_sr[7:2];
    assign _5266 = { _2860,
                     _5265 };
    assign _5270 = f_rx_msb ? _5269 : _5266;
    assign _5260 = f_rx_sr[6:0];
    assign _5262 = { _5260,
                     _585 };
    assign _5258 = f_rx_sr[7:1];
    assign _5259 = { _585,
                     _5258 };
    assign _5263 = f_rx_msb ? _5262 : _5259;
    assign _6122 = f_a_rx_op == _3430;
    assign _6124 = _6122 ? _587 : f_rx_msb;
    assign _6120 = f_a_rx_op == _2809;
    assign _6126 = _6120 ? _585 : _6124;
    assign _6127 = f_act_en ? _6126 : f_rx_msb;
    assign _320 = _6127;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_rx_msb <= _585;
        else
            f_rx_msb <= _320;
    end
    assign _5256 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5251 = f_rx_n[2:0];
    assign _5252 = _856 - _5251;
    always @* begin
        case (_5252)
        0:
            _5306 = _5256;
        1:
            _5306 = _5263;
        2:
            _5306 = _5270;
        3:
            _5306 = _5277;
        4:
            _5306 = _5284;
        5:
            _5306 = _5291;
        6:
            _5306 = _5298;
        default:
            _5306 = _5305;
        endcase
    end
    assign _6145 = _5720[3:0];
    assign _6144 = f_rx_sr[3:0];
    assign _6146 = { _6144,
                     _6145 };
    assign _6142 = _5720[1:0];
    assign _6141 = f_rx_sr[5:0];
    assign _6143 = { _6141,
                     _6142 };
    assign _6139 = _5720[0:0];
    assign _6138 = f_rx_sr[6:0];
    assign _6140 = { _6138,
                     _6139 };
    always @* begin
        case (_5714)
        0:
            _6147 = _6140;
        1:
            _6147 = _6143;
        2:
            _6147 = _6146;
        default:
            _6147 = _5720;
        endcase
    end
    assign _6135 = f_rx_sr[7:4];
    assign _6134 = _5720[3:0];
    assign _6136 = { _6134,
                     _6135 };
    assign _6132 = f_rx_sr[7:2];
    assign _6131 = _5720[1:0];
    assign _6133 = { _6131,
                     _6132 };
    assign _6129 = f_rx_sr[7:1];
    always @* begin
        case (_5714)
        0:
            _5719 = _1296;
        1:
            _5719 = _4306;
        2:
            _5719 = _4307;
        default:
            _5719 = _1292;
        endcase
    end
    assign _5702 = _5700[7:4];
    assign _5703 = { _2772,
                     _5702 };
    assign _5698 = _5696[7:2];
    assign _5699 = { _2860,
                     _5698 };
    assign _5694 = _5692[7:1];
    assign _5695 = { _585,
                     _5694 };
    assign _322 = host_rx_inv;
    assign _5689 = { _322,
                     _322 };
    assign _5690 = { _5689,
                     _5689 };
    assign _5691 = { _5690,
                     _5690 };
    assign _5692 = f_pins_s ^ _5691;
    assign _5688 = _5685[0:0];
    assign _5696 = _5688 ? _5695 : _5692;
    assign _5687 = _5685[1:1];
    assign _5700 = _5687 ? _5699 : _5696;
    assign _5686 = _5685[2:2];
    assign _5704 = _5686 ? _5703 : _5700;
    assign _5720 = _5704 & _5719;
    assign _6128 = _5720[0:0];
    assign _6130 = { _6128,
                     _6129 };
    always @* begin
        case (_5714)
        0:
            _6137 = _6130;
        1:
            _6137 = _6133;
        2:
            _6137 = _6136;
        default:
            _6137 = _5720;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6148 = f_rx_sr;
        1:
            _6148 = _6137;
        2:
            _6148 = _6147;
        default:
            _6148 = f_rx_sr;
        endcase
    end
    assign _6149 = f_act_en ? _6148 : f_rx_sr;
    assign _323 = _6149;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_rx_sr <= _612;
        else
            f_rx_sr <= _323;
    end
    assign _5307 = f_partial ? _5306 : f_rx_sr;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_eng_d <= _612;
        else
            f_eng_d <= _5307;
    end
    assign _6115 = f_eng_wait & f_eng_push;
    assign _6178 = _6115 ? f_eng_wait : _585;
    assign _6109 = ~ f_eng_wait;
    assign _6110 = _6109 & f_eng_push;
    assign _6176 = _6110 ? _587 : f_eng_wait;
    assign _6165 = _6163[3:0];
    assign _5712 = _325[4:3];
    assign _325 = host_rx_group;
    assign _5709 = _325[2:0];
    assign _5685 = _5684[2:0];
    assign _5710 = _5685 == _5709;
    assign _5713 = _5710 ? _5712 : _2860;
    assign _5683 = _327[39:35];
    assign _5682 = _327[34:30];
    assign _5681 = _327[29:25];
    assign _5680 = _327[24:20];
    assign _5679 = _327[19:15];
    assign _5678 = _327[14:10];
    assign _5677 = _327[9:5];
    assign _327 = host_rx_map;
    assign _5676 = _327[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5684 = _5676;
        1:
            _5684 = _5677;
        2:
            _5684 = _5678;
        3:
            _5684 = _5679;
        4:
            _5684 = _5680;
        5:
            _5684 = _5681;
        6:
            _5684 = _5682;
        default:
            _5684 = _5683;
        endcase
    end
    assign _5705 = _5684[4:3];
    assign _5707 = _5705 == _2860;
    assign _5708 = ~ _5707;
    assign _5714 = _5708 ? _5705 : _5713;
    always @* begin
        case (_5714)
        0:
            _6162 = _3326;
        1:
            _6162 = _4074;
        2:
            _6162 = _4086;
        default:
            _6162 = _4110;
        endcase
    end
    assign _6157 = { gnd,
                     f_rx_n };
    assign _6163 = _6157 + _6162;
    assign _6164 = _4110 < _6163;
    assign _6167 = _6164 ? _2617 : _6165;
    assign _6153 = f_a_rx_op == _2781;
    assign _6155 = _6153 ? _2772 : f_rx_n;
    assign _6151 = f_a_rx_op == _3430;
    assign _6168 = _6151 ? _6167 : _6155;
    assign _6150 = f_a_rx_op == _2809;
    assign _6169 = _6150 ? _6167 : _6168;
    assign _6170 = f_act_en ? _6169 : f_rx_n;
    assign _328 = _6170;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_rx_n <= _2772;
        else
            f_rx_n <= _328;
    end
    assign _2587 = f_rx_n == _2772;
    assign _2588 = ~ _2587;
    assign _2578 = _2037[102:100];
    assign _2577 = _2031[102:100];
    assign _2576 = _2025[102:100];
    assign _2575 = _1478[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2575;
        1:
            f_w_rx_pin = _2576;
        2:
            f_w_rx_pin = _2577;
        default:
            f_w_rx_pin = _2578;
        endcase
    end
    assign _2580 = f_w_rx_pin[0:0];
    assign _2574 = ~ f_entry_now;
    assign f_partial = _2574 & _2580;
    assign _2582 = ~ f_partial;
    assign _2589 = _2582 | _2588;
    assign _2567 = _2037[97:96];
    assign _2566 = _2031[97:96];
    assign _2565 = _2025[97:96];
    assign _2564 = _1478[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2564;
        1:
            f_w_rx_op = _2565;
        2:
            f_w_rx_op = _2566;
        default:
            f_w_rx_op = _2567;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2860 : f_w_rx_op;
    assign _2572 = f_a_rx_op == _2781;
    assign _2573 = f_act_en & _2572;
    assign _2590 = _2573 & _2589;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_eng_push <= _585;
        else
            f_eng_push <= _2590;
    end
    assign _2599 = f_eng_wait | f_eng_push;
    assign _2596 = _1303 | _1385;
    assign _2597 = ~ _2596;
    assign _2595 = ~ _1269;
    assign _2598 = _2595 & _2597;
    assign _2600 = _2598 & _2599;
    assign _6179 = _2600 ? _6178 : _6176;
    assign _330 = host_rx_commit;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _6173 <= _585;
        else
            _6173 <= f_viol_now;
    end
    assign _331 = _6173;
    assign _6174 = _331 & _330;
    assign _332 = _6174;
    assign _6181 = _332 ? _585 : _6179;
    assign _333 = _6181;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_eng_wait <= _585;
        else
            f_eng_wait <= _333;
    end
    assign _6182 = f_eng_wait ? _6113 : f_eng_d;
    assign _6184 = _1389 ? _6183 : _6182;
    assign _6185 = _1269 ? g_byte_0 : _6184;
    assign _334 = _6185;
    assign _335 = _334;
    assign _4770 = { gnd,
                     _335 };
    assign _337 = host_tx_data;
    assign _339 = host_tx_mark;
    assign _4769 = { _339,
                     _337 };
    assign _4771 = _395 ? _4770 : _4769;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4785 <= _1583;
        else
            if (_4784)
                _4785 <= _4771;
    end
    assign _6191 = _4768 + _3326;
    assign _6188 = ~ f_tx_empty;
    assign _3094 = ~ _445;
    assign _3095 = _378 & _3094;
    assign _3096 = ~ _3095;
    assign _3097 = _3093 & _3096;
    assign _3087 = ~ _474;
    assign _3088 = _476 & _3087;
    assign _3089 = ~ _3088;
    assign _3090 = _3086 & _3089;
    assign _3098 = _3090 | _3097;
    assign _3048 = f_a_tx_op == _3430;
    assign _3042 = _1559[28:27];
    assign _3041 = _1552[28:27];
    assign _3043 = _1449 ? _3042 : _3041;
    assign _3039 = _2037[95:94];
    assign _3038 = _2031[95:94];
    assign _3037 = _2025[95:94];
    assign _3036 = _1478[95:94];
    always @* begin
        case (f_winner)
        0:
            _3040 = _3036;
        1:
            _3040 = _3037;
        2:
            _3040 = _3038;
        default:
            _3040 = _3039;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3043 : _3040;
    assign _3046 = f_a_tx_op == _2809;
    assign _3049 = _3046 | _3048;
    assign _6186 = f_act_en & _3049;
    assign _6187 = _6186 | _3098;
    assign _340 = _6187;
    assign _6189 = _340 & _6188;
    assign _6192 = _6189 ? _6191 : _4768;
    assign _341 = _6192;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _4768 <= _3324;
        else
            _4768 <= _341;
    end
    always @* begin
        case (_4768)
        0:
            _4972 = _4785;
        1:
            _4972 = _4791;
        2:
            _4972 = _4797;
        3:
            _4972 = _4803;
        4:
            _4972 = _4809;
        5:
            _4972 = _4815;
        6:
            _4972 = _4821;
        7:
            _4972 = _4827;
        8:
            _4972 = _4833;
        9:
            _4972 = _4839;
        10:
            _4972 = _4845;
        11:
            _4972 = _4851;
        12:
            _4972 = _4857;
        13:
            _4972 = _4863;
        14:
            _4972 = _4869;
        15:
            _4972 = _4875;
        16:
            _4972 = _4881;
        17:
            _4972 = _4887;
        18:
            _4972 = _4893;
        19:
            _4972 = _4899;
        20:
            _4972 = _4905;
        21:
            _4972 = _4911;
        22:
            _4972 = _4917;
        23:
            _4972 = _4923;
        24:
            _4972 = _4929;
        25:
            _4972 = _4935;
        26:
            _4972 = _4941;
        27:
            _4972 = _4947;
        28:
            _4972 = _4953;
        29:
            _4972 = _4959;
        30:
            _4972 = _4965;
        default:
            _4972 = _4971;
        endcase
    end
    assign _4973 = _4972[7:0];
    assign _5054 = ~ _445;
    assign _5055 = _378 & _5054;
    assign _5056 = _5055 ? _316 : _4973;
    assign _342 = _5845;
    assign _3071 = ~ _342;
    assign _3069 = ~ _445;
    assign _3070 = _378 & _3069;
    assign _3072 = _3070 ? _3071 : f_tx_empty;
    assign _5058 = _3072 ? _1292 : _5056;
    assign _6199 = g_byte[7:1];
    assign _6200 = { _1150,
                     _6199 };
    assign _6197 = g_byte[6:0];
    assign _6198 = { _6197,
                     _1150 };
    assign _6201 = _345 ? _6200 : _6198;
    assign _6202 = _1328 ? _6201 : _6196;
    assign _6203 = _1319 ? _6202 : _6196;
    assign _6204 = _1304 ? _6203 : _6196;
    assign _6205 = _1159 ? _6196 : _6204;
    assign _6193 = g_data_left ? _5059 : g_byte;
    assign _6194 = _1132 ? g_byte : _6193;
    assign _6195 = _1364 ? _6194 : g_byte;
    assign _6196 = _1356 ? _6195 : g_byte;
    assign _6206 = _1102 ? _6205 : _6196;
    assign _343 = _6206;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_byte <= _612;
        else
            g_byte <= _343;
    end
    assign _5059 = _3067 ? _5058 : g_byte;
    assign _5060 = _5059[0:0];
    assign _5068 = { _5060,
                     _5061,
                     _5062,
                     _5063,
                     _5064,
                     _5065,
                     _5066,
                     _5067 };
    assign _345 = host_lane1_lsb_first;
    assign _5069 = _345 ? _5059 : _5068;
    assign _5070 = _5069[0:0];
    assign _6214 = g_bitpos + _897;
    assign _6215 = _1328 ? _6214 : _6212;
    assign _6216 = _1319 ? _6215 : _6212;
    assign _6217 = _1304 ? _6216 : _6212;
    assign _6218 = _1159 ? _6212 : _6217;
    assign _6208 = g_bitpos + _897;
    assign _6209 = g_data_left ? _6208 : g_bitpos;
    assign _6210 = _1132 ? g_bitpos : _6209;
    assign _6211 = _1364 ? _6210 : g_bitpos;
    assign _6212 = _1356 ? _6211 : g_bitpos;
    assign _6219 = _1102 ? _6218 : _6212;
    assign _6221 = _908 ? _856 : _6219;
    assign _346 = _6221;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_bitpos <= _856;
        else
            g_bitpos <= _346;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5078 = _5070;
        1:
            _5078 = _5071;
        2:
            _5078 = _5072;
        3:
            _5078 = _5073;
        4:
            _5078 = _5074;
        5:
            _5078 = _5075;
        6:
            _5078 = _5076;
        default:
            _5078 = _5077;
        endcase
    end
    assign _348 = host_lane1_crc_inv;
    assign _350 = host_lane1_init;
    assign _6274 = g_crc[30:0];
    assign _6276 = { _6274,
                     _585 };
    assign _6267 = g_crc[31:31];
    assign _6268 = _1150 ^ _6267;
    assign _6270 = _6268 ? _359 : _2854;
    assign _6264 = g_crc[30:0];
    assign _6266 = { _6264,
                     _585 };
    assign _6271 = _6266 ^ _6270;
    assign _352 = host_lane1_len_pos;
    assign _6260 = g_cnt[5:0];
    assign _6261 = _6260 < _352;
    assign _6262 = ~ _6261;
    assign _6255 = g_cnt[15:6];
    assign _6257 = _6255 == _3371;
    assign _6258 = ~ _6257;
    assign _354 = host_lane1_crc_resid;
    assign _6254 = ~ _354;
    assign _6259 = _6254 | _6258;
    assign _6263 = _6259 | _6262;
    assign _6272 = _6263 ? _6271 : _6253;
    assign _6273 = _1319 ? _6272 : _6253;
    assign _356 = host_lane1_crc_width;
    assign _6231 = g_left - _6795;
    assign _6232 = _5551 ? _6231 : _6229;
    assign _6233 = _1304 ? _6232 : _6229;
    assign _6234 = _1159 ? _6229 : _6233;
    assign _6225 = g_left - _6795;
    assign _6226 = g_data_left ? g_left : _6225;
    assign _6227 = _1132 ? g_left : _6226;
    assign _6228 = _1364 ? _6227 : g_left;
    assign _6229 = _1356 ? _6228 : g_left;
    assign _6235 = _1102 ? _6234 : _6229;
    assign _6236 = _6223 ? _356 : _6235;
    assign _6238 = _908 ? _1446 : _6236;
    assign _357 = _6238;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_left <= _1446;
        else
            g_left <= _357;
    end
    assign _1362 = g_left == _1446;
    assign _1363 = ~ _1362;
    assign _5549 = ~ g_data_left;
    assign _5548 = _1102 & _1304;
    assign _5550 = _5548 & _5549;
    assign _5551 = _5550 & _1363;
    assign _6277 = _5551 ? _6276 : _6273;
    assign _1304 = ~ _1132;
    assign _6278 = _1304 ? _6277 : _6253;
    assign _6279 = _1159 ? _6253 : _6278;
    assign _359 = host_lane1_poly;
    assign _6245 = g_crc[31:31];
    assign _6246 = _5080 ^ _6245;
    assign _6248 = _6246 ? _359 : _2854;
    assign _6242 = g_crc[30:0];
    assign _6244 = { _6242,
                     _585 };
    assign _6249 = _6244 ^ _6248;
    assign _6239 = g_crc[30:0];
    assign _6241 = { _6239,
                     _585 };
    assign _6250 = g_data_left ? _6249 : _6241;
    assign _6251 = _1132 ? g_crc : _6250;
    assign _6252 = _1364 ? _6251 : g_crc;
    assign _6253 = _1356 ? _6252 : g_crc;
    assign _6280 = _1102 ? _6279 : _6253;
    assign _6281 = _908 ? _350 : _6280;
    assign _6283 = _906 ? _2854 : _6281;
    assign _360 = _6283;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_crc <= _2854;
        else
            g_crc <= _360;
    end
    assign _5049 = g_crc[31:31];
    assign _5050 = _5049 ^ _348;
    assign _5079 = g_data_left ? _5078 : _5050;
    assign _5080 = _1132 ? _1156 : _5079;
    assign _6284 = _1364 ? _5080 : g_last;
    assign _6285 = _1356 ? _6284 : g_last;
    assign _6287 = _1102 ? _6286 : _6285;
    assign _6289 = _908 ? _587 : _6287;
    assign _361 = _6289;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_last <= vdd;
        else
            g_last <= _361;
    end
    assign _1155 = ~ g_last;
    assign _1152 = _368 == _2809;
    assign _1156 = _1152 ? _1155 : gnd;
    assign _6291 = _386 == _2809;
    assign _6292 = _6291 ? _928 : g_prev;
    assign _6293 = _1102 ? _6292 : g_prev;
    assign _6295 = _908 ? _587 : _6293;
    assign _362 = _6295;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_prev <= vdd;
        else
            g_prev <= _362;
    end
    assign _1149 = _928 == g_prev;
    assign _6296 = _1021 ? _928 : _1145;
    assign _6297 = _1102 ? _1145 : _6296;
    assign _363 = _6297;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1145 <= _585;
        else
            _1145 <= _363;
    end
    assign _1141 = ~ _1021;
    assign _6299 = _1021 ? _587 : _1139;
    assign _6301 = _1102 ? _585 : _6299;
    assign _6303 = _908 ? _585 : _6301;
    assign _364 = _6303;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1139 <= _585;
        else
            _1139 <= _364;
    end
    assign _1135 = ~ _916;
    assign _1136 = _939 & _1135;
    assign _1140 = _1136 & _1139;
    assign _1142 = _1140 & _1141;
    assign _1146 = _1142 ? _1145 : _928;
    assign _1134 = _386 == _2809;
    assign _1150 = _1134 ? _1149 : _1146;
    assign _1157 = _1150 == _1156;
    assign _1158 = ~ _1157;
    assign _1159 = _1132 & _1158;
    assign _6314 = _1159 ? _6309 : _6313;
    assign _6305 = g_cnt + _6956;
    assign _6306 = g_data_left ? _6305 : g_cnt;
    assign _6307 = _1132 ? g_cnt : _6306;
    assign _6308 = _1364 ? _6307 : g_cnt;
    assign _6309 = _1356 ? _6308 : g_cnt;
    assign _6315 = _1102 ? _6314 : _6309;
    assign _6317 = _908 ? _2538 : _6315;
    assign _365 = _6317;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_cnt <= _2538;
        else
            g_cnt <= _365;
    end
    assign g_data_left = g_cnt < _1317;
    assign _1357 = _1132 | g_data_left;
    assign _1364 = _1357 | _1363;
    assign _6334 = _1364 ? _6333 : g_run;
    assign _6335 = _1356 ? _6334 : g_run;
    assign _6353 = _1102 ? _6352 : _6335;
    assign _6355 = _908 ? _856 : _6353;
    assign _366 = _6355;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_run <= _856;
        else
            g_run <= _366;
    end
    assign _1131 = g_run == _211;
    assign _368 = host_lane1_stuff;
    assign _1126 = _368 == _2860;
    assign _1127 = ~ _1126;
    assign _1132 = _1127 & _1131;
    assign _3063 = ~ _1132;
    assign _3064 = _3063 & g_data_left;
    assign _3067 = _3064 & _3066;
    assign _1098 = f_strobes[7:7];
    assign _1097 = f_strobes[6:6];
    assign _1096 = f_strobes[5:5];
    assign _1095 = f_strobes[4:4];
    assign _1094 = f_strobes[3:3];
    assign _1093 = f_strobes[2:2];
    assign _1092 = f_strobes[1:1];
    assign _1091 = f_strobes[0:0];
    assign _370 = host_lane1_samp_dly;
    always @* begin
        case (_370)
        0:
            f_samp1 = _1091;
        1:
            f_samp1 = _1092;
        2:
            f_samp1 = _1093;
        3:
            f_samp1 = _1094;
        4:
            f_samp1 = _1095;
        5:
            f_samp1 = _1096;
        6:
            f_samp1 = _1097;
        default:
            f_samp1 = _1098;
        endcase
    end
    assign _1088 = ~ _1082;
    assign _1089 = _1085 & _1088;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1085 <= _585;
        else
            _1085 <= _1082;
    end
    assign _1086 = ~ _1085;
    assign _1078 = _557[7:7];
    assign _1077 = _557[6:6];
    assign _1076 = _557[5:5];
    assign _1075 = _557[4:4];
    assign _1074 = _557[3:3];
    assign _1073 = _557[2:2];
    assign _1072 = _557[1:1];
    assign _1071 = _557[0:0];
    assign _372 = host_lane1_clk_pin;
    always @* begin
        case (_372)
        0:
            _1079 = _1071;
        1:
            _1079 = _1072;
        2:
            _1079 = _1073;
        3:
            _1079 = _1074;
        4:
            _1079 = _1075;
        5:
            _1079 = _1076;
        6:
            _1079 = _1077;
        default:
            _1079 = _1078;
        endcase
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1082 <= _585;
        else
            _1082 <= _1079;
    end
    assign _1087 = _1082 & _1086;
    assign _374 = host_lane1_clk_edge;
    assign _1090 = _374 ? _1089 : _1087;
    assign _1100 = _915 ? f_samp1 : _1090;
    assign _1352 = g_ph == _2538;
    assign _1046 = _1021 & _1045;
    assign _1047 = _1046 & g_hoff;
    assign _1349 = ~ _1047;
    assign _1348 = ~ _1041;
    assign _1350 = _1348 & _1349;
    assign _1353 = _1350 & _1352;
    assign _1354 = _942 ? vdd : _1353;
    assign _1355 = _916 ? _1100 : _1354;
    assign _1346 = ~ _445;
    assign _1345 = _913 | _1344;
    assign _1347 = _1345 & _1346;
    assign _1356 = _1347 & _1355;
    assign _3091 = _1356 & _3067;
    assign _3093 = _3091 & _3092;
    assign _6356 = ~ _445;
    assign _6357 = _378 & _6356;
    assign _6358 = _6357 & _3093;
    assign _6362 = _6358 ? _585 : _6360;
    assign _6040 = f_lane_cmd == _3164;
    assign _6364 = _6040 ? _585 : _6362;
    assign _6053 = f_lane_cmd == _859;
    assign _6051 = f_lane_cmd == _3163;
    assign _6054 = _6051 | _6053;
    assign _6055 = _6054 | _508;
    assign _6366 = _6055 ? _585 : _6364;
    assign _375 = _6366;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5845 <= _585;
        else
            _5845 <= _375;
    end
    assign _6368 = _5845 | _6367;
    assign _376 = _6368;
    assign _1341 = ~ _445;
    assign _378 = host_pkt1_en;
    assign _1342 = _378 & _1341;
    assign _1343 = _937 & _1342;
    assign _1344 = _1343 & _376;
    assign _5108 = _937 & _935;
    assign _5107 = _913 | _945;
    assign _5109 = _5107 | _5108;
    assign _5110 = _5109 | _1344;
    assign _5112 = _5110 & _5111;
    assign _6379 = _5112 ? _6378 : g_ph;
    assign _6381 = _908 ? _2538 : _6379;
    assign _379 = _6381;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_ph <= _2538;
        else
            g_ph <= _379;
    end
    assign _1042 = g_ph < _1027;
    assign _972 = _698[7:7];
    assign _971 = _698[6:6];
    assign _970 = _698[5:5];
    assign _969 = _698[4:4];
    assign _968 = _698[3:3];
    assign _967 = _698[2:2];
    assign _966 = _698[1:1];
    assign _965 = _698[0:0];
    always @* begin
        case (_384)
        0:
            _973 = _965;
        1:
            _973 = _966;
        2:
            _973 = _967;
        3:
            _973 = _968;
        4:
            _973 = _969;
        5:
            _973 = _970;
        6:
            _973 = _971;
        default:
            _973 = _972;
        endcase
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _976 <= _585;
        else
            _976 <= _973;
    end
    assign _977 = _976 == _928;
    assign _996 = ~ g_hoff;
    assign _997 = _996 & _977;
    assign _1045 = _997 ? _1044 : _1042;
    assign _1036 = _1001[17:0];
    assign _1034 = _1001[18:18];
    assign _1035 = ~ _1034;
    assign _1037 = { _1035,
                     _1036 };
    assign _1032 = _1029[17:0];
    assign _1023 = _382[15:1];
    assign _1024 = { _585,
                     _1023 };
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1027 <= _2538;
        else
            _1027 <= _1024;
    end
    assign _1029 = { gnd,
                     _1027,
                     _2809 };
    assign _1030 = _1029[18:18];
    assign _1031 = ~ _1030;
    assign _1033 = { _1031,
                     _1032 };
    assign _1038 = _1033 < _1037;
    assign _6382 = _1038 | _1045;
    assign _6383 = _1021 & _6382;
    assign _6388 = _6383 ? _6387 : _6386;
    assign _6390 = _908 ? _585 : _6388;
    assign _380 = _6390;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_hoff <= _585;
        else
            g_hoff <= _380;
    end
    assign _979 = g_hoff & _978;
    assign _995 = _979 ? _994 : _993;
    assign _1001 = { _995,
                     _1000,
                     vdd };
    assign _1002 = _1001[18:18];
    assign _1003 = ~ _1002;
    assign _1005 = { _1003,
                     _1004 };
    assign _960 = _957[17:0];
    assign _953 = { _856,
                    _382 };
    assign _382 = host_lane1_div_int;
    assign _949 = _382[15:1];
    assign _951 = { _2860,
                    _949,
                    _2860 };
    assign _954 = _951 - _953;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _957 <= _747;
        else
            _957 <= _954;
    end
    assign _958 = _957[18:18];
    assign _959 = ~ _958;
    assign _961 = { _959,
                    _960 };
    assign _1006 = _961 < _1005;
    assign _1020 = _1006 & _1019;
    assign _945 = g_mode == _2781;
    assign _946 = _913 | _945;
    assign _943 = _935 & _939;
    assign _947 = _943 & _946;
    assign _1021 = _947 & _1020;
    assign _1039 = _1021 & _1038;
    assign _1041 = _1039 & _1040;
    assign _1067 = _1041 ? _1066 : _1065;
    assign _939 = _386 == _3430;
    assign _940 = ~ _939;
    assign _937 = g_mode == _2809;
    assign _941 = _937 | _940;
    assign _934 = ~ _916;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _931 <= _585;
        else
            _931 <= _928;
    end
    assign _924 = _557[7:7];
    assign _923 = _557[6:6];
    assign _922 = _557[5:5];
    assign _921 = _557[4:4];
    assign _920 = _557[3:3];
    assign _919 = _557[2:2];
    assign _918 = _557[1:1];
    assign _917 = _557[0:0];
    assign _384 = host_lane1_data_pin;
    always @* begin
        case (_384)
        0:
            _925 = _917;
        1:
            _925 = _918;
        2:
            _925 = _919;
        3:
            _925 = _920;
        4:
            _925 = _921;
        5:
            _925 = _922;
        6:
            _925 = _923;
        default:
            _925 = _924;
        endcase
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _928 <= _585;
        else
            _928 <= _925;
    end
    assign _932 = _928 ^ _931;
    assign _933 = _445 & _932;
    assign _935 = _933 & _934;
    assign _942 = _935 & _941;
    assign _1070 = _942 ? _1069 : _1067;
    assign _915 = _445 & _443;
    assign _916 = _388 | _915;
    assign _1101 = _916 ? _1100 : _1070;
    assign _386 = host_lane1_code;
    assign _1109 = _386 == _3430;
    assign _1110 = ~ _1109;
    assign _388 = host_lane1_clk_pin_en;
    assign _1106 = ~ _388;
    assign _390 = host_lane1_readback;
    assign _1103 = ~ _445;
    assign _1104 = _913 & _1103;
    assign _1105 = _1104 & _390;
    assign _1107 = _1105 & _1106;
    assign _1111 = _1107 & _1110;
    assign _1112 = _1111 & _1101;
    assign _1117 = _1112 & _1116;
    assign _6400 = _1117 ? _2860 : _6398;
    assign _6452 = _1102 ? _6451 : _6400;
    assign _1339 = f_lane_cmd == _3163;
    assign _6454 = _1339 ? _2860 : _6452;
    assign _6223 = f_lane_cmd == _3162;
    assign _6461 = _6223 ? _6460 : _6454;
    assign _908 = f_lane_cmd == _3164;
    assign _6468 = _908 ? _6467 : _6461;
    assign _905 = f_lane_cmd == _859;
    assign _906 = _905 | _508;
    assign _6470 = _906 ? _2860 : _6468;
    assign _391 = _6470;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_mode <= _2860;
        else
            g_mode <= _391;
    end
    assign _913 = g_mode == _3430;
    assign _914 = _913 & _445;
    assign _1102 = _914 & _1101;
    assign _1305 = _1102 & _1304;
    assign _1319 = _1305 & g_data_left;
    assign _1328 = _1319 & _1327;
    assign g_rx_push = _1328 & _1333;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_push_r <= _585;
        else
            g_push_r <= g_rx_push;
    end
    assign _1382 = g_push_r | _1381;
    assign _1385 = _1382 & _1384;
    assign _6100 = ~ _1303;
    assign _6101 = _6100 & _1385;
    assign _6472 = _6101 ? _587 : _1303;
    assign _6475 = _1389 ? _6474 : _6472;
    assign _392 = _6475;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1303 <= _585;
        else
            _1303 <= _392;
    end
    assign _1388 = _1303 | _1385;
    assign _1387 = ~ _1269;
    assign _1389 = _1387 & _1388;
    assign _1267 = _476 & _474;
    assign _1268 = ~ _1267;
    assign _1261 = ~ g_rx_push_0;
    assign _1255 = g_bitpos_0 + _897;
    assign _1250 = ~ _869;
    assign g_tx_bit_0 = _1240 & _1248;
    assign _1251 = g_tx_bit_0 & _1250;
    assign _1252 = _1251 & g_data_left_0;
    assign _1253 = _1212 | _1252;
    assign _1256 = _1253 ? _1255 : g_bitpos_0;
    assign _1258 = _1256 == _856;
    assign _1259 = ~ _1258;
    assign _1224 = _1223 & _474;
    assign _1260 = _1224 & _1259;
    assign _1262 = _1260 & _1261;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1265 <= _585;
        else
            _1265 <= _1262;
    end
    assign _1217 = g_bitpos_0 == _3162;
    assign g_rx_push_0 = _1212 & _1217;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_push_r_0 <= _585;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1266 = g_push_r_0 | _1265;
    assign _1269 = _1266 & _1268;
    assign _5774 = _1269 | _1389;
    assign _394 = host_rx_to_tx;
    assign _5775 = _394 & _5774;
    assign _395 = _5775;
    assign _4776 = _395 | _4775;
    assign _4778 = _4776 & _4777;
    assign _6476 = _4778 ^ _6189;
    assign _6482 = _6476 ? _6481 : _396;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _6485 <= _1446;
        else
            _6485 <= _6482;
    end
    assign _396 = _6485;
    assign f_tx_empty = _396 == _1446;
    assign _3058 = ~ _474;
    assign _3059 = _476 & _3058;
    assign _3061 = _3059 ? _3060 : f_tx_empty;
    assign _4976 = _3061 ? _1292 : _4974;
    assign _6492 = g_byte_0[7:1];
    assign _6493 = { _887,
                     _6492 };
    assign _6490 = g_byte_0[6:0];
    assign _6491 = { _6490,
                     _887 };
    assign _6494 = _399 ? _6493 : _6491;
    assign _6495 = _1212 ? _6494 : _6489;
    assign _6496 = _1203 ? _6495 : _6489;
    assign _6497 = _1188 ? _6496 : _6489;
    assign _6498 = _896 ? _6489 : _6497;
    assign _6486 = g_data_left_0 ? _4977 : g_byte_0;
    assign _6487 = _869 ? g_byte_0 : _6486;
    assign _6488 = _1248 ? _6487 : g_byte_0;
    assign _6489 = _1240 ? _6488 : g_byte_0;
    assign _6499 = _839 ? _6498 : _6489;
    assign _397 = _6499;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_byte_0 <= _612;
        else
            g_byte_0 <= _397;
    end
    assign _3055 = g_bitpos_0 == _856;
    assign _3052 = ~ _869;
    assign _3053 = _3052 & g_data_left_0;
    assign _3056 = _3053 & _3055;
    assign _4977 = _3056 ? _4976 : g_byte_0;
    assign _4978 = _4977[0:0];
    assign _4986 = { _4978,
                     _4979,
                     _4980,
                     _4981,
                     _4982,
                     _4983,
                     _4984,
                     _4985 };
    assign _399 = host_lane0_lsb_first;
    assign _4987 = _399 ? _4977 : _4986;
    assign _4988 = _4987[0:0];
    assign _6507 = g_bitpos_0 + _897;
    assign _1208 = g_cnt_0[5:0];
    assign _1209 = _1208 < _418;
    assign _1210 = ~ _1209;
    assign _1204 = g_cnt_0[15:6];
    assign _1206 = _1204 == _3371;
    assign _1207 = ~ _1206;
    assign _1211 = _1207 | _1210;
    assign _1212 = _1203 & _1211;
    assign _6508 = _1212 ? _6507 : _6505;
    assign _6509 = _1203 ? _6508 : _6505;
    assign _6510 = _1188 ? _6509 : _6505;
    assign _6511 = _896 ? _6505 : _6510;
    assign _6501 = g_bitpos_0 + _897;
    assign _6502 = g_data_left_0 ? _6501 : g_bitpos_0;
    assign _6503 = _869 ? g_bitpos_0 : _6502;
    assign _6504 = _1248 ? _6503 : g_bitpos_0;
    assign _6505 = _1240 ? _6504 : g_bitpos_0;
    assign _6512 = _839 ? _6511 : _6505;
    assign _6514 = _639 ? _856 : _6512;
    assign _400 = _6514;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_bitpos_0 <= _856;
        else
            g_bitpos_0 <= _400;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4996 = _4988;
        1:
            _4996 = _4989;
        2:
            _4996 = _4990;
        3:
            _4996 = _4991;
        4:
            _4996 = _4992;
        5:
            _4996 = _4993;
        6:
            _4996 = _4994;
        default:
            _4996 = _4995;
        endcase
    end
    assign _402 = host_lane0_crc_inv;
    assign _404 = host_lane0_init;
    assign _6567 = g_crc_0[30:0];
    assign _6569 = { _6567,
                     _585 };
    assign _6560 = g_crc_0[31:31];
    assign _6561 = _887 ^ _6560;
    assign _6563 = _6561 ? _409 : _2854;
    assign _6557 = g_crc_0[30:0];
    assign _6559 = { _6557,
                     _585 };
    assign _6564 = _6559 ^ _6563;
    assign _6553 = g_cnt_0[5:0];
    assign _6554 = _6553 < _420;
    assign _6555 = ~ _6554;
    assign _6548 = g_cnt_0[15:6];
    assign _6550 = _6548 == _3371;
    assign _6551 = ~ _6550;
    assign _6547 = ~ _422;
    assign _6552 = _6547 | _6551;
    assign _6556 = _6552 | _6555;
    assign _6565 = _6556 ? _6564 : _6546;
    assign _6566 = _1203 ? _6565 : _6546;
    assign _406 = host_lane0_crc_width;
    assign _6524 = g_left_0 - _6795;
    assign _6525 = _5622 ? _6524 : _6522;
    assign _6526 = _1188 ? _6525 : _6522;
    assign _6527 = _896 ? _6522 : _6526;
    assign _6518 = g_left_0 - _6795;
    assign _6519 = g_data_left_0 ? g_left_0 : _6518;
    assign _6520 = _869 ? g_left_0 : _6519;
    assign _6521 = _1248 ? _6520 : g_left_0;
    assign _6522 = _1240 ? _6521 : g_left_0;
    assign _6528 = _839 ? _6527 : _6522;
    assign _6529 = _6516 ? _406 : _6528;
    assign _6531 = _639 ? _1446 : _6529;
    assign _407 = _6531;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_left_0 <= _1446;
        else
            g_left_0 <= _407;
    end
    assign _1246 = g_left_0 == _1446;
    assign _1247 = ~ _1246;
    assign _5620 = ~ g_data_left_0;
    assign _5619 = _839 & _1188;
    assign _5621 = _5619 & _5620;
    assign _5622 = _5621 & _1247;
    assign _6570 = _5622 ? _6569 : _6566;
    assign _6571 = _1188 ? _6570 : _6546;
    assign _6572 = _896 ? _6546 : _6571;
    assign _409 = host_lane0_poly;
    assign _6538 = g_crc_0[31:31];
    assign _6539 = _4998 ^ _6538;
    assign _6541 = _6539 ? _409 : _2854;
    assign _6535 = g_crc_0[30:0];
    assign _6537 = { _6535,
                     _585 };
    assign _6542 = _6537 ^ _6541;
    assign _6532 = g_crc_0[30:0];
    assign _6534 = { _6532,
                     _585 };
    assign _6543 = g_data_left_0 ? _6542 : _6534;
    assign _6544 = _869 ? g_crc_0 : _6543;
    assign _6545 = _1248 ? _6544 : g_crc_0;
    assign _6546 = _1240 ? _6545 : g_crc_0;
    assign _6573 = _839 ? _6572 : _6546;
    assign _6574 = _639 ? _404 : _6573;
    assign _6576 = _637 ? _2854 : _6574;
    assign _410 = _6576;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_crc_0 <= _2854;
        else
            g_crc_0 <= _410;
    end
    assign _4759 = g_crc_0[31:31];
    assign _4760 = _4759 ^ _402;
    assign _6592 = _6591 ? _6589 : g_lim_0;
    assign _6593 = g_len_cap_0 ? _6592 : g_lim_0;
    assign _411 = _6593;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_lim_0 <= _612;
        else
            g_lim_0 <= _411;
    end
    assign _1200 = { _612,
                     g_lim_0 };
    assign _413 = host_lane0_frame_bits;
    assign _5600 = g_sr_0[14:0];
    assign _5601 = { _5600,
                     _887 };
    assign _6594 = _1188 ? _5601 : g_sr_0;
    assign _6595 = _896 ? g_sr_0 : _6594;
    assign _6596 = _839 ? _6595 : g_sr_0;
    assign _6598 = _639 ? _2538 : _6596;
    assign _414 = _6598;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_sr_0 <= _2538;
        else
            g_sr_0 <= _414;
    end
    assign _6584 = g_sr_0[3:0];
    assign _416 = host_lane0_len_max;
    assign _6585 = _416 < _6584;
    assign _6586 = _6585 ? _416 : _6584;
    assign _6588 = { _585,
                     _6586,
                     _856 };
    assign _418 = host_lane0_skip;
    assign _6582 = { _2860,
                     _418 };
    assign _6589 = _6582 + _6588;
    assign _6590 = { _612,
                     _6589 };
    assign _6591 = _6590 < _413;
    assign _6619 = _6591 ? _587 : g_len_known_0;
    assign _420 = host_lane0_len_pos;
    assign _6605 = g_cnt_0[5:0];
    assign _6606 = _6605 == _420;
    assign _6601 = g_cnt_0[15:6];
    assign _6603 = _6601 == _3371;
    assign _422 = host_lane0_crc_resid;
    assign _6599 = ~ _422;
    assign _424 = host_lane0_len_en;
    assign _6600 = _424 & _6599;
    assign _6604 = _6600 & _6603;
    assign _6607 = _6604 & _6606;
    assign _6609 = _6607 ? _587 : g_len_cap_0;
    assign _6610 = _1203 ? _6609 : g_len_cap_0;
    assign _6611 = _1188 ? _6610 : g_len_cap_0;
    assign _6612 = _896 ? g_len_cap_0 : _6611;
    assign _6613 = _839 ? _6612 : g_len_cap_0;
    assign _6615 = g_len_cap_0 ? _585 : _6613;
    assign _6617 = _639 ? _585 : _6615;
    assign _425 = _6617;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_len_cap_0 <= _585;
        else
            g_len_cap_0 <= _425;
    end
    assign _6620 = g_len_cap_0 ? _6619 : g_len_known_0;
    assign _6622 = _639 ? _585 : _6620;
    assign _426 = _6622;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_len_known_0 <= _585;
        else
            g_len_known_0 <= _426;
    end
    assign _1201 = g_len_known_0 ? _1200 : _413;
    assign _6650 = g_cnt_0 + _6956;
    assign _1189 = _839 & _1188;
    assign _1203 = _1189 & g_data_left_0;
    assign _6651 = _1203 ? _6650 : _6648;
    assign _1188 = ~ _869;
    assign _6652 = _1188 ? _6651 : _6648;
    assign _6625 = _896 ? _6624 : _887;
    assign _6623 = _1248 ? _4998 : g_last_0;
    assign _6624 = _1240 ? _6623 : g_last_0;
    assign _6626 = _839 ? _6625 : _6624;
    assign _6628 = _639 ? _587 : _6626;
    assign _427 = _6628;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_last_0 <= vdd;
        else
            g_last_0 <= _427;
    end
    assign _892 = ~ g_last_0;
    assign _889 = _434 == _2809;
    assign _893 = _889 ? _892 : gnd;
    assign _6630 = _463 == _2809;
    assign _6631 = _6630 ? _659 : g_prev_0;
    assign _6632 = _839 ? _6631 : g_prev_0;
    assign _6634 = _639 ? _587 : _6632;
    assign _428 = _6634;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _428;
    end
    assign _886 = _659 == g_prev_0;
    assign _6635 = _755 ? _659 : _882;
    assign _6636 = _839 ? _882 : _6635;
    assign _429 = _6636;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _882 <= _585;
        else
            _882 <= _429;
    end
    assign _878 = ~ _755;
    assign _6638 = _755 ? _587 : _876;
    assign _6640 = _839 ? _585 : _6638;
    assign _6642 = _639 ? _585 : _6640;
    assign _430 = _6642;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _876 <= _585;
        else
            _876 <= _430;
    end
    assign _872 = ~ _647;
    assign _873 = _670 & _872;
    assign _877 = _873 & _876;
    assign _879 = _877 & _878;
    assign _883 = _879 ? _882 : _659;
    assign _871 = _463 == _2809;
    assign _887 = _871 ? _886 : _883;
    assign _894 = _887 == _893;
    assign _895 = ~ _894;
    assign _896 = _869 & _895;
    assign _6653 = _896 ? _6648 : _6652;
    assign _6644 = g_cnt_0 + _6956;
    assign _6645 = g_data_left_0 ? _6644 : g_cnt_0;
    assign _6646 = _869 ? g_cnt_0 : _6645;
    assign _6647 = _1248 ? _6646 : g_cnt_0;
    assign _6648 = _1240 ? _6647 : g_cnt_0;
    assign _6654 = _839 ? _6653 : _6648;
    assign _6656 = _639 ? _2538 : _6654;
    assign _431 = _6656;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_cnt_0 <= _2538;
        else
            g_cnt_0 <= _431;
    end
    assign g_data_left_0 = g_cnt_0 < _1201;
    assign _4997 = g_data_left_0 ? _4996 : _4760;
    assign _4998 = _869 ? _893 : _4997;
    assign _6662 = _4998 == g_last_0;
    assign _6660 = g_run_0 == _856;
    assign _6661 = ~ _6660;
    assign _6663 = _6661 & _6662;
    assign _6667 = _6663 ? _6666 : _897;
    assign _6658 = _434 == _3430;
    assign _6672 = _6658 ? _6671 : _6667;
    assign _6673 = _1248 ? _6672 : g_run_0;
    assign _6674 = _1240 ? _6673 : g_run_0;
    assign _6692 = _839 ? _6691 : _6674;
    assign _6694 = _639 ? _856 : _6692;
    assign _432 = _6694;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_run_0 <= _856;
        else
            g_run_0 <= _432;
    end
    assign _868 = g_run_0 == _197;
    assign _434 = host_lane0_stuff;
    assign _863 = _434 == _2860;
    assign _864 = ~ _863;
    assign _869 = _864 & _868;
    assign _1241 = _869 | g_data_left_0;
    assign _1248 = _1241 | _1247;
    assign _6708 = _1248 ? _6707 : _587;
    assign _6709 = _1240 ? _6708 : f_lane0_out;
    assign _6701 = ~ _1239;
    assign _6698 = _463 == _3430;
    assign _6695 = ~ _474;
    assign _6696 = _644 & _6695;
    assign _6699 = _6696 & _6698;
    assign _6700 = _6699 & _838;
    assign _6702 = _6700 & _6701;
    assign _6710 = _6702 ? _4755 : _6709;
    assign _6712 = _854 ? _587 : _6710;
    assign _6714 = _1223 ? _587 : _6712;
    assign _6716 = _639 ? _587 : _6714;
    assign _6718 = _637 ? _587 : _6716;
    assign _435 = _6718;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _435;
    end
    assign _852 = _659 == f_lane0_out;
    assign _853 = ~ _852;
    assign _846 = _463 == _3430;
    assign _847 = ~ _846;
    assign _843 = ~ _469;
    assign _437 = host_lane0_readback;
    assign _840 = ~ _474;
    assign _841 = _644 & _840;
    assign _842 = _841 & _437;
    assign _844 = _842 & _843;
    assign _848 = _844 & _847;
    assign _849 = _848 & _838;
    assign _854 = _849 & _853;
    assign _4354 = _854 | _1223;
    assign _4355 = _4354 | _639;
    assign _4356 = _4355 | _637;
    assign _6721 = _4356 ? _585 : _6719;
    assign _438 = _6721;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_ck_slot_0 <= _585;
        else
            g_ck_slot_0 <= _438;
    end
    assign _4359 = ~ _469;
    assign _440 = host_lane0_ck_en;
    assign _4357 = ~ _474;
    assign _4358 = _4357 & _440;
    assign _4360 = _4358 & _4359;
    assign _4362 = _4360 & _644;
    assign _4366 = _4362 & g_ck_slot_0;
    assign _4367 = _4366 & _838;
    assign f_strobe0 = _4367 & _4368;
    assign _6722 = f_strobe0 | f_strobe1;
    assign _441 = _6722;
    assign _6736 = f_strobes[6:0];
    assign _6737 = { _6736,
                     _441 };
    assign _443 = host_lane1_samp_lane;
    assign _445 = host_lane1_dir;
    assign _6731 = f_lane_cmd == _3164;
    assign _6732 = _6731 & _445;
    assign _6733 = _6732 & _443;
    assign _6727 = f_lane_cmd == _897;
    assign _6728 = _6727 & _474;
    assign _6729 = _6728 & _467;
    assign _6734 = _6729 | _6733;
    assign _6724 = f_lane_cmd == _859;
    assign _6725 = _6724 | _508;
    assign _6735 = _6725 | _6734;
    assign _446 = _6735;
    assign _6739 = _446 ? _612 : _6737;
    assign _447 = _6739;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_strobes <= _612;
        else
            f_strobes <= _447;
    end
    assign _828 = f_strobes[0:0];
    assign _449 = host_lane0_samp_dly;
    always @* begin
        case (_449)
        0:
            f_samp0 = _828;
        1:
            f_samp0 = _829;
        2:
            f_samp0 = _830;
        3:
            f_samp0 = _831;
        4:
            f_samp0 = _832;
        5:
            f_samp0 = _833;
        6:
            f_samp0 = _834;
        default:
            f_samp0 = _835;
        endcase
    end
    assign _822 = ~ _816;
    assign _823 = _819 & _822;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _819 <= _585;
        else
            _819 <= _816;
    end
    assign _820 = ~ _819;
    assign _812 = _557[7:7];
    assign _811 = _557[6:6];
    assign _810 = _557[5:5];
    assign _809 = _557[4:4];
    assign _808 = _557[3:3];
    assign _807 = _557[2:2];
    assign _806 = _557[1:1];
    assign _805 = _557[0:0];
    assign _451 = host_lane0_clk_pin;
    always @* begin
        case (_451)
        0:
            _813 = _805;
        1:
            _813 = _806;
        2:
            _813 = _807;
        3:
            _813 = _808;
        4:
            _813 = _809;
        5:
            _813 = _810;
        6:
            _813 = _811;
        default:
            _813 = _812;
        endcase
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _816 <= _585;
        else
            _816 <= _813;
    end
    assign _821 = _816 & _820;
    assign _453 = host_lane0_clk_edge;
    assign _824 = _453 ? _823 : _821;
    assign _837 = _646 ? f_samp0 : _824;
    assign _1236 = g_ph_0 == _2538;
    assign _780 = _755 & _779;
    assign _781 = _780 & g_hoff_0;
    assign _1233 = ~ _781;
    assign _1232 = ~ _775;
    assign _1234 = _1232 & _1233;
    assign _1237 = _1234 & _1236;
    assign _1238 = _673 ? vdd : _1237;
    assign _1239 = _647 ? _837 : _1238;
    assign _1230 = ~ _474;
    assign _1229 = _644 | _1228;
    assign _1231 = _1229 & _1230;
    assign _1240 = _1231 & _1239;
    assign _3084 = _1240 & _3056;
    assign _3086 = _3084 & _3085;
    assign _6740 = ~ _474;
    assign _6741 = _476 & _6740;
    assign _6742 = _6741 & _3086;
    assign _6746 = _6742 ? _585 : _6744;
    assign _6748 = _5008 ? _585 : _6746;
    assign _6750 = _5006 ? _585 : _6748;
    assign _454 = _6750;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5021 <= _585;
        else
            _5021 <= _454;
    end
    assign _6752 = _5021 | _6751;
    assign _455 = _6752;
    assign _1225 = ~ _474;
    assign _1226 = _476 & _1225;
    assign _1227 = _668 & _1226;
    assign _1228 = _1227 & _455;
    assign _4704 = _668 & _666;
    assign _4703 = _644 | _676;
    assign _4705 = _4703 | _4704;
    assign _4706 = _4705 | _1228;
    assign _4708 = _4706 & _4707;
    assign _6763 = _4708 ? _6762 : g_ph_0;
    assign _6765 = _639 ? _2538 : _6763;
    assign _456 = _6765;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_ph_0 <= _2538;
        else
            g_ph_0 <= _456;
    end
    assign _776 = g_ph_0 < _761;
    assign _706 = _698[7:7];
    assign _705 = _698[6:6];
    assign _704 = _698[5:5];
    assign _703 = _698[4:4];
    assign _702 = _698[3:3];
    assign _701 = _698[2:2];
    assign _700 = _698[1:1];
    assign _458 = pins_hn;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _698 <= _612;
        else
            _698 <= _458;
    end
    assign _699 = _698[0:0];
    always @* begin
        case (_465)
        0:
            _707 = _699;
        1:
            _707 = _700;
        2:
            _707 = _701;
        3:
            _707 = _702;
        4:
            _707 = _703;
        5:
            _707 = _704;
        6:
            _707 = _705;
        default:
            _707 = _706;
        endcase
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _710 <= _585;
        else
            _710 <= _707;
    end
    assign _711 = _710 == _659;
    assign _730 = ~ g_hoff_0;
    assign _731 = _730 & _711;
    assign _779 = _731 ? _778 : _776;
    assign _770 = _735[17:0];
    assign _768 = _735[18:18];
    assign _769 = ~ _768;
    assign _771 = { _769,
                    _770 };
    assign _766 = _763[17:0];
    assign _757 = _461[15:1];
    assign _758 = { _585,
                    _757 };
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _761 <= _2538;
        else
            _761 <= _758;
    end
    assign gnd = 1'b0;
    assign _763 = { gnd,
                    _761,
                    _2809 };
    assign _764 = _763[18:18];
    assign _765 = ~ _764;
    assign _767 = { _765,
                    _766 };
    assign _772 = _767 < _771;
    assign _6766 = _772 | _779;
    assign _6767 = _755 & _6766;
    assign _6772 = _6767 ? _6771 : _6770;
    assign _6774 = _639 ? _585 : _6772;
    assign _459 = _6774;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_hoff_0 <= _585;
        else
            g_hoff_0 <= _459;
    end
    assign _713 = g_hoff_0 & _712;
    assign _729 = _713 ? _728 : _727;
    assign _735 = { _729,
                    _734,
                    vdd };
    assign _736 = _735[18:18];
    assign _737 = ~ _736;
    assign _739 = { _737,
                    _738 };
    assign _691 = _688[17:0];
    assign _684 = { _856,
                    _461 };
    assign _461 = host_lane0_div_int;
    assign _680 = _461[15:1];
    assign _682 = { _2860,
                    _680,
                    _2860 };
    assign _685 = _682 - _684;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _688 <= _747;
        else
            _688 <= _685;
    end
    assign _689 = _688[18:18];
    assign _690 = ~ _689;
    assign _692 = { _690,
                    _691 };
    assign _740 = _692 < _739;
    assign _754 = _740 & _753;
    assign _676 = g_mode_0 == _2781;
    assign _677 = _644 | _676;
    assign _674 = _666 & _670;
    assign _678 = _674 & _677;
    assign _755 = _678 & _754;
    assign _773 = _755 & _772;
    assign _775 = _773 & _774;
    assign _801 = _775 ? _800 : _799;
    assign _463 = host_lane0_code;
    assign _670 = _463 == _3430;
    assign _671 = ~ _670;
    assign _672 = _668 | _671;
    assign _665 = ~ _647;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _662 <= _585;
        else
            _662 <= _659;
    end
    assign _655 = _557[7:7];
    assign _654 = _557[6:6];
    assign _653 = _557[5:5];
    assign _652 = _557[4:4];
    assign _651 = _557[3:3];
    assign _650 = _557[2:2];
    assign _649 = _557[1:1];
    assign _648 = _557[0:0];
    assign _465 = host_lane0_data_pin;
    always @* begin
        case (_465)
        0:
            _656 = _648;
        1:
            _656 = _649;
        2:
            _656 = _650;
        3:
            _656 = _651;
        4:
            _656 = _652;
        5:
            _656 = _653;
        6:
            _656 = _654;
        default:
            _656 = _655;
        endcase
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _659 <= _585;
        else
            _659 <= _656;
    end
    assign _663 = _659 ^ _662;
    assign _664 = _474 & _663;
    assign _666 = _664 & _665;
    assign _673 = _666 & _672;
    assign _804 = _673 ? _803 : _801;
    assign _467 = host_lane0_samp_lane;
    assign _646 = _474 & _467;
    assign _469 = host_lane0_clk_pin_en;
    assign _647 = _469 | _646;
    assign _838 = _647 ? _837 : _804;
    assign _644 = g_mode_0 == _3430;
    assign _645 = _644 & _474;
    assign _839 = _645 & _838;
    assign _6836 = _839 ? _6835 : _6784;
    assign _1223 = f_lane_cmd == _858;
    assign _6838 = _1223 ? _2860 : _6836;
    assign _6516 = f_lane_cmd == _3168;
    assign _6845 = _6516 ? _6844 : _6838;
    assign _639 = f_lane_cmd == _897;
    assign _6852 = _639 ? _6851 : _6845;
    assign _636 = f_lane_cmd == _859;
    assign _637 = _636 | _508;
    assign _6854 = _637 ? _2860 : _6852;
    assign _470 = _6854;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            g_mode_0 <= _2860;
        else
            g_mode_0 <= _470;
    end
    assign _668 = g_mode_0 == _2809;
    assign _3111 = _668 | _644;
    assign _5008 = f_lane_cmd == _897;
    assign _6860 = _5008 ? _587 : _5016;
    assign _5004 = f_lane_cmd == _859;
    assign _4295 = _2037[90:88];
    assign _4294 = _2031[90:88];
    assign _4293 = _2025[90:88];
    assign _4292 = _1478[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4292;
        1:
            f_w_tx_pin = _4293;
        2:
            f_w_tx_pin = _4294;
        default:
            f_w_tx_pin = _4295;
        endcase
    end
    assign _4288 = _2037[87:87];
    assign _4287 = _2031[87:87];
    assign _4286 = _2025[87:87];
    assign _4285 = _1478[87:87];
    always @* begin
        case (f_winner)
        0:
            _4289 = _4285;
        1:
            _4289 = _4286;
        2:
            _4289 = _4287;
        default:
            _4289 = _4288;
        endcase
    end
    assign _6855 = ~ _4289;
    assign _6856 = _2555 & _6855;
    assign _6858 = _6856 ? f_w_tx_pin : _856;
    assign f_lane_cmd = _6858;
    assign _5002 = f_lane_cmd == _858;
    assign _5005 = _5002 | _5004;
    assign _5006 = _5005 | _508;
    assign _6862 = _5006 ? _585 : _6860;
    assign _472 = _6862;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _5016 <= _585;
        else
            _5016 <= _472;
    end
    assign _474 = host_lane0_dir;
    assign _5012 = ~ _474;
    assign _476 = host_pkt0_en;
    assign _5013 = _476 & _5012;
    assign _5017 = _5013 & _5016;
    assign _5018 = _5017 & _3111;
    assign _5023 = _5018 & _5022;
    assign _5028 = _5023 & _5027;
    assign f_pkt_tx_req0 = _5028 & _3275;
    assign _5032 = f_pkt_tx_req0 | _5031;
    assign f_pkt_g0 = _5011 & _5032;
    assign _6863 = f_pkt_g0 & _5031;
    assign _6865 = _6863 | _6864;
    assign _6867 = _6865 | _6866;
    assign _478 = host_spec_locs_we;
    assign f_spec_we = _478 & _547;
    assign _6869 = f_spec_we ? _585 : _6867;
    assign _479 = _6869;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _3217 <= _585;
        else
            _3217 <= _479;
    end
    assign _5010 = ~ _3217;
    assign _3229 = ~ f_sweeping;
    assign _481 = host_rec_we;
    assign _3228 = _481 & _547;
    assign f_store_we = _3228 & _3229;
    assign _6873 = f_pf_n + _897;
    assign _6874 = _6871 ? _6873 : f_pf_n;
    assign _6876 = _4696 ? _856 : _6874;
    assign _6877 = _4648 ? _856 : _6876;
    assign _482 = _6877;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pf_n <= _856;
        else
            f_pf_n <= _482;
    end
    assign _3223 = f_pf_n[2:2];
    assign _3224 = ~ _3223;
    assign _3219 = f_beat_r < _859;
    assign _3225 = _1449 ? _3224 : _3219;
    assign f_fetch_rd = f_in_fetch & _3225;
    assign _3227 = f_fetch_rd | f_sweeping;
    assign _3231 = _3227 | f_store_we;
    assign _5009 = ~ _3231;
    assign _5011 = _5009 & _5010;
    assign _5835 = _5011 & _5834;
    assign _5858 = _5835 & _5857;
    assign _5863 = _5858 & _5862;
    assign _5864 = _5863 & f_in_eval;
    assign _5865 = _5864 & _503;
    assign _5866 = _5865 & f_pf_on;
    assign _5869 = _5866 & _5868;
    assign _6871 = _5869 | _6870;
    assign _6879 = _4696 ? _585 : _6871;
    assign _6880 = _4648 ? _585 : _6879;
    assign _483 = _6880;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pf_infl <= _585;
        else
            f_pf_infl <= _483;
    end
    assign _6884 = f_pf_infl & _6883;
    assign _6885 = _6884 ? _282 : f_shadow0;
    assign _484 = _6885;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_shadow0 <= _1466;
        else
            f_shadow0 <= _484;
    end
    assign _1559 = f_shadow0[63:0];
    assign _4529 = _1559[26:24];
    assign _4528 = _1552[26:24];
    assign _4530 = _1449 ? _4529 : _4528;
    assign _4526 = _2037[93:91];
    assign _4525 = _2031[93:91];
    assign _4524 = _2025[93:91];
    assign _4523 = _1478[93:91];
    always @* begin
        case (f_winner)
        0:
            _4527 = _4523;
        1:
            _4527 = _4524;
        2:
            _4527 = _4525;
        default:
            _4527 = _4526;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4530 : _4527;
    assign _6886 = f_a_rst[1:1];
    assign _6887 = f_act_en & _6886;
    assign _6903 = _6887 ? _6902 : _6900;
    assign _6905 = _539 ? _2538 : _6903;
    assign _485 = _6905;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1511 <= _2538;
        else
            _1511 <= _485;
    end
    assign _2069 = _2025[25:24];
    always @* begin
        case (_2069)
        0:
            _2070 = f_clk0;
        1:
            _2070 = _1511;
        2:
            _2070 = _1514;
        default:
            _2070 = _1514;
        endcase
    end
    assign _2072 = _2070 == _3356;
    assign _2163 = _2072 ? _2162 : _2159;
    assign _1494 = { f_in_eval,
                     f_in_eval };
    assign _1495 = { _1494,
                     _1494 };
    assign _1496 = { _1495,
                     _1495 };
    assign _2037 = f_rec[511:400];
    assign f_chgmask3 = _2037[23:16];
    assign _2031 = f_rec[399:288];
    assign f_chgmask2 = _2031[23:16];
    assign f_chgmask0 = _1478[23:16];
    always @* begin
        case (f_winner)
        0:
            _6911 = f_chgmask0;
        1:
            _6911 = f_chgmask1;
        2:
            _6911 = f_chgmask2;
        default:
            _6911 = f_chgmask3;
        endcase
    end
    assign _6912 = _2555 ? _6911 : _612;
    assign _6913 = ~ _6912;
    assign f_watch = _1552[57:50];
    assign _6908 = ~ f_watch;
    assign _6909 = f_changed_all & _6908;
    assign _6914 = _6909 & _6913;
    assign _487 = host_keep_chg;
    assign _6906 = f_in_eval & _487;
    assign _6915 = _6906 ? _6914 : _612;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _6918 <= _612;
        else
            _6918 <= _6915;
    end
    assign f_kept = _6918;
    assign _1497 = f_kept & _1496;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _563 <= _612;
        else
            _563 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _563;
    assign _6920 = _545 == _3430;
    assign _6922 = _6920 ? _612 : f_changed;
    assign _6919 = _545 == _2809;
    assign _6923 = _6919 ? f_changed_all : _6922;
    assign _6925 = _539 ? _612 : _6923;
    assign _489 = _6925;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_changed <= _612;
        else
            f_changed <= _489;
    end
    assign _1493 = f_changed | f_chg_now;
    assign f_changed_all = _1493 | _1497;
    assign _2063 = f_changed_all & f_chgmask1;
    assign _2065 = _2063 == _612;
    assign _2066 = ~ _2065;
    assign f_chgmask1 = _2025[23:16];
    assign _2062 = f_chgmask1 == _612;
    assign _2067 = _2062 | _2066;
    assign _2056 = _2025[7:0];
    assign _2054 = _2025[15:8];
    assign _491 = pins_in;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _557 <= _612;
        else
            _557 <= _491;
    end
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pins_s <= _612;
        else
            f_pins_s <= _557;
    end
    assign _2055 = f_pins_s ^ _2054;
    assign _2057 = _2055 & _2056;
    assign _2059 = _2057 == _612;
    assign _2025 = f_rec[287:176];
    assign f_valid1 = _2025[111:111];
    assign _2060 = f_valid1 & _2059;
    assign _2068 = _2060 & _2067;
    assign _2164 = _2068 & _2163;
    assign _2174 = _2164 & _2173;
    assign _2213 = _2174 & _2212;
    assign _2214 = f_in_eval & _2213;
    assign _2218 = _2214 & _2217;
    assign f_fire1 = _2218 & _2052;
    assign _2561 = f_fire1 ? _2809 : _2559;
    assign f_winner = f_fire0 ? _2860 : _2561;
    always @* begin
        case (f_winner)
        0:
            _6935 = _4650;
        1:
            _6935 = _4654;
        2:
            _6935 = _4659;
        default:
            _6935 = _4664;
        endcase
    end
    assign _6936 = _6935 == _1447;
    assign _6937 = ~ _6936;
    assign _6938 = _6937 ? _6935 : _1447;
    assign _493 = host_recover_loc;
    assign _6929 = _539 ? _493 : _6928;
    assign _494 = _6929;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _6928 <= _1446;
        else
            _6928 <= _494;
    end
    assign f_policy = _1552[59:58];
    assign _6932 = f_policy == _3430;
    assign _6933 = _6932 ? _6928 : _1447;
    assign _6934 = f_viol_now ? _6933 : _1447;
    assign _6939 = _2555 ? _6938 : _6934;
    assign _6930 = _545 == _3430;
    assign _6940 = _6930 ? _6939 : _1447;
    assign _6941 = _539 ? _162 : _6940;
    assign _495 = _6941;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1447 <= _1446;
        else
            _1447 <= _495;
    end
    assign _4650 = _1478[110:105];
    assign _4651 = _4650 == _1447;
    assign _4652 = ~ _4651;
    assign _4653 = f_valid0 & _4652;
    assign _4658 = _4653 | _4657;
    assign _4663 = _4658 | _4662;
    assign _4668 = _4663 | _4667;
    assign _4649 = f_in_eval & _503;
    assign _4669 = _4649 & _4668;
    assign _4696 = _4669 & _4695;
    assign _6943 = _4696 ? _587 : f_pf_on;
    assign _4646 = ~ _1449;
    assign _4647 = f_in_fetch & _4646;
    assign _4645 = _539 | _1461;
    assign _4648 = _4645 | _4647;
    assign _6945 = _4648 ? _585 : _6943;
    assign _496 = _6945;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pf_on <= _585;
        else
            f_pf_on <= _496;
    end
    assign vdd = 1'b1;
    assign _498 = clear;
    assign _500 = clock;
    assign _6946 = ~ _1461;
    assign _6947 = _1449 & _6946;
    assign _501 = _6947;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1435 <= _585;
        else
            _1435 <= _501;
    end
    assign _503 = host_fetch_ahead;
    assign _1436 = _503 | _1435;
    assign _1431 = f_beat_r == _856;
    assign _1432 = f_in_fetch & _1431;
    assign _1437 = _1432 & _1436;
    assign _1441 = _1437 & f_pf_on;
    assign _1449 = _1441 & _1448;
    assign _1461 = _1449 & _1460;
    assign _1428 = f_beat_r == _859;
    assign _1429 = f_in_fetch & _1428;
    assign f_entry_now = _1429 | _1461;
    assign f_act_en = f_entry_now | _2555;
    assign _6949 = f_act_en & _6948;
    assign _6965 = _6949 ? _6964 : _6962;
    assign _6967 = _539 ? _2538 : _6965;
    assign _504 = _6967;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_clk0 <= _2538;
        else
            f_clk0 <= _504;
    end
    assign _2831 = _1552[33:32];
    always @* begin
        case (_2831)
        0:
            _2832 = f_clk0;
        1:
            _2832 = _1511;
        2:
            _2832 = _1514;
        default:
            _2832 = _1514;
        endcase
    end
    assign _2830 = _1552[49:34];
    assign _2833 = _2830 < _2832;
    assign _1552 = f_rec[63:0];
    assign _2828 = _1552[31:31];
    assign _2826 = ~ _2555;
    assign _2827 = f_in_eval & _2826;
    assign _2829 = _2827 & _2828;
    assign _2834 = _2829 & _2833;
    assign _2839 = _2834 & _2838;
    assign _2847 = _2839 | f_unexp_now;
    assign f_viol_now = _2847 | f_amb_now;
    assign _6973 = f_viol_now ? _6972 : f_beat_r;
    assign _6976 = _2555 ? _6975 : _6973;
    assign _6969 = _545 == _3430;
    assign _6977 = _6969 ? _6976 : f_beat_r;
    assign _6968 = _545 == _2809;
    assign _6982 = _6968 ? _6981 : _6977;
    assign _6984 = _539 ? _856 : _6982;
    assign _505 = _6984;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_beat_r <= _856;
        else
            f_beat_r <= _505;
    end
    assign _1520 = f_beat_r == _856;
    assign f_in_fetch = _545 == _2809;
    assign _1521 = f_in_fetch & _1520;
    assign _6989 = _1521 ? _2417 : _6988;
    assign _6985 = _545 == _2809;
    assign _6990 = _6985 ? _6989 : _1467;
    assign _506 = _6990;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _1467 <= _1466;
        else
            _1467 <= _506;
    end
    assign f_rec = { _1467,
                     _1470,
                     _1473,
                     _1476 };
    assign _1478 = f_rec[175:64];
    assign f_valid0 = _1478[111:111];
    assign _1486 = f_valid0 & _1485;
    assign _1504 = _1486 & _1503;
    assign _1890 = _1504 & _1889;
    assign _1963 = _1890 & _1962;
    assign _2010 = _1963 & _2009;
    assign f_in_eval = _545 == _3430;
    assign _2011 = f_in_eval & _2010;
    assign _2020 = _2011 & _2019;
    assign f_fire0 = _2020 & _2052;
    assign _2220 = f_fire0 | f_fire1;
    assign _2387 = _2220 | f_fire2;
    assign _2555 = _2387 | f_fire3;
    assign _7009 = _2555 ? _7008 : _7006;
    assign _6994 = _545 == _2781;
    assign _6996 = _6994 ? _2860 : _545;
    assign _6992 = _545 == _3430;
    assign _7010 = _6992 ? _7009 : _6996;
    assign _6991 = _545 == _2809;
    assign _7013 = _6991 ? _7012 : _7010;
    assign _508 = host_stop;
    assign _7015 = _508 ? _2860 : _7013;
    assign _7017 = _539 ? _2809 : _7015;
    assign _509 = _7017;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            _545 <= _2860;
        else
            _545 <= _509;
    end
    assign _547 = _545 == _2860;
    assign _511 = host_verify;
    assign _4376 = _511 & _547;
    assign _4378 = _4376 & _4377;
    assign _7019 = _4378 ? _587 : f_sweeping;
    assign _7029 = f_sweeping ? _7028 : _7019;
    assign _512 = _7029;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_sweeping <= _585;
        else
            f_sweeping <= _512;
    end
    assign _7042 = f_sweeping ? _7041 : _7035;
    assign _513 = _7042;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_image_valid <= _585;
        else
            f_image_valid <= _513;
    end
    assign _515 = host_start;
    assign _526 = _515 & f_image_valid;
    assign _536 = _526 & _535;
    assign _539 = _536 & _538;
    assign _7077 = _539 ? _612 : _7075;
    assign _516 = _7077;
    always @(posedge _500 or posedge _498) begin
        if (_498)
            f_pout <= _612;
        else
            f_pout <= _516;
    end
    assign _2668 = f_pout[7:7];
    assign _518 = host_pin_src;
    assign _2664 = _518[23:21];
    always @* begin
        case (_2664)
        0:
            _2675 = _2668;
        1:
            _2675 = f_lane0_out;
        2:
            _2675 = _2669;
        3:
            _2675 = _2670;
        4:
            _2675 = _2672;
        5:
            _2675 = f_lane1_out;
        6:
            _2675 = _2673;
        default:
            _2675 = _2674;
        endcase
    end
    assign _520 = host_pin_src_hi;
    assign _2663 = _520[7:7];
    assign _2685 = _2663 ? _2684 : _2675;
    assign _2770 = { _2685,
                     _2697,
                     _2709,
                     _2721,
                     _2733,
                     _2745,
                     _2757,
                     _2769 };
    assign _7079 = _2770 & _7078;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7079;
    assign pins_oe = _4331;
    assign st_running = _4257;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1447;
    assign st_accepting = _4256;
    assign st_taken = _2825;
    assign st_taken_edge = _2864;
    assign st_viol = _2851;
    assign st_viol_kind = _2861;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1273;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4252;
    assign st_rx_empty = _4038;
    assign st_vlog_data = _4036;
    assign st_vlog_empty = _3337;
    assign st_cov_rdata = _3488;
    assign st_irq = _3341;
    assign st_halted_viol = _3295;
    assign st_rx_overflow = _3288;
    assign st_vlog_overflow = _3204;
    assign st_cov_overrun = _3197;
    assign st_host_err = _3181;
    assign st_host_err_cause = _3186;
    assign st_lane_active = _3112;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3102;
    assign st_tx_underrun = _3078;
    assign st_digest = _2855;
    assign st_trip = _2773;
    assign st_drops = _2662;
    assign st_lane_status = _1187;
    assign st_pkt_busy = _292;
    assign st_pkt_rdata = _613;
    assign st_pkt_cnt = _607;
    assign st_cnt = _600;
    assign st_crc = _597;
    assign st_spec_locs = _531;
    assign st_trace_ptr = _594;
    assign st_trace_full = _580;
    assign st_trace_wrapped = _586;

endmodule
