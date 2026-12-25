module spex_sim_top (
    host_drop_clear,
    host_lane_we,
    host_cov_re,
    host_tbl_we,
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
    host_tbl_size,
    host_tbl_base,
    host_tbl_ro,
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
    host_tbl_en,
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
    host_spec_locs_we,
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
    st_trace_wrapped,
    st_tbl_late,
    st_tbl_drops
);

    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_tbl_we;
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
    input [7:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
    input [11:0] host_rec_waddr;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input [3:0] host_tbl_size;
    input [7:0] host_tbl_base;
    input host_tbl_ro;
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
    input host_tbl_en;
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
    input host_spec_locs_we;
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
    output st_tbl_late;
    output [3:0] st_tbl_drops;

    wire [3:0] _1846;
    wire [3:0] _1852;
    wire [3:0] _1853;
    wire [3:0] _1848;
    wire _1849;
    wire _1850;
    wire _1851;
    wire [3:0] _1854;
    wire [3:0] _1856;
    wire [3:0] _1;
    reg [3:0] _1847;
    wire _1890;
    wire _1892;
    wire _1843;
    wire f_tb_lost;
    wire _1886;
    wire _1887;
    wire _1888;
    wire _1893;
    wire _1895;
    wire _3;
    reg _1891;
    wire _1929;
    wire _1930;
    wire _1932;
    wire _5;
    reg _1927;
    wire [23:0] _1939;
    wire [7:0] _1944;
    wire [7:0] _1966;
    wire [7:0] _13;
    reg [7:0] _1945;
    wire [2:0] _2189;
    wire [2:0] _2230;
    wire [2:0] _2231;
    wire [2:0] _2192;
    wire [2:0] _2191;
    wire [2:0] _2193;
    wire [2:0] _2194;
    wire [2:0] _2232;
    wire [2:0] _2234;
    wire [2:0] _2236;
    wire [2:0] _16;
    reg [2:0] _2190;
    wire [7:0] _2502;
    wire [2:0] _2495;
    wire [2:0] _2457;
    wire [2:0] _2458;
    wire [2:0] _2496;
    wire [2:0] _2498;
    wire [2:0] _2500;
    wire [2:0] _17;
    reg [2:0] _2454;
    wire [7:0] _2501;
    wire [15:0] _2503;
    wire [7:0] _2622;
    wire [7:0] _2623;
    wire [7:0] _2618;
    wire _2619;
    wire _2620;
    wire _2611;
    wire _2608;
    wire _2609;
    wire _2605;
    wire _2602;
    wire _2603;
    wire _2604;
    wire _2606;
    wire _2610;
    wire _2612;
    wire _2601;
    wire _2613;
    wire _2614;
    wire _2621;
    wire [7:0] _2624;
    wire [7:0] _2626;
    wire [7:0] _19;
    reg [7:0] _2617;
    wire [7:0] _2753;
    wire _2749;
    wire _2750;
    wire _2741;
    wire _2738;
    wire _2739;
    wire _2735;
    wire _2732;
    wire _2733;
    wire _2734;
    wire _2736;
    wire _2740;
    wire _2742;
    wire _2600;
    wire _2730;
    wire _2731;
    wire _2743;
    wire _2744;
    wire _2751;
    wire [7:0] _2754;
    wire [7:0] _2756;
    wire [7:0] _20;
    reg [7:0] _2747;
    wire [7:0] _2805;
    wire _2801;
    wire _2802;
    wire _2795;
    wire _2796;
    wire _2803;
    wire [7:0] _2806;
    wire [7:0] _2808;
    wire [7:0] _21;
    reg [7:0] _2799;
    wire [7:0] _2820;
    wire _2816;
    wire _2817;
    wire _2818;
    wire [7:0] _2821;
    wire [7:0] _2823;
    wire [7:0] _22;
    reg [7:0] _2814;
    wire [7:0] _2853;
    wire _2849;
    wire _2850;
    wire _2844;
    wire _2851;
    wire [7:0] _2854;
    wire _24;
    wire [7:0] _2856;
    wire [7:0] _25;
    reg [7:0] _2847;
    wire [39:0] _2857;
    wire _3007;
    wire _3008;
    wire [1:0] _3004;
    wire _3005;
    wire _3009;
    reg [7:0] _2999;
    wire [7:0] _2990;
    wire [7:0] _2991;
    wire [7:0] _2992;
    reg [7:0] _2995;
    wire [7:0] _2982;
    wire [7:0] _27;
    wire [7:0] _2983;
    reg [7:0] _2986;
    wire [7:0] _2996;
    wire [7:0] _3000;
    wire _3002;
    wire _3003;
    wire _2979;
    wire _2980;
    wire [1:0] _2976;
    wire _2977;
    wire _2981;
    wire _2973;
    wire [5:0] _2971;
    wire _2972;
    wire _2974;
    wire _2970;
    wire _2975;
    wire [3:0] f_trip_now;
    wire [3:0] _3011;
    wire [3:0] _3013;
    wire [3:0] _28;
    reg [3:0] trip_r;
    wire [31:0] _3049;
    wire [31:0] _3225;
    wire _3223;
    wire [31:0] _3226;
    wire _3215;
    wire [31:0] _3218;
    wire _3207;
    wire [31:0] _3210;
    wire _3199;
    wire [31:0] _3202;
    wire _3191;
    wire [31:0] _3194;
    wire _3183;
    wire [31:0] _3186;
    wire _3175;
    wire [31:0] _3178;
    wire _3167;
    wire [31:0] _3170;
    wire _3159;
    wire [31:0] _3162;
    wire _3151;
    wire [31:0] _3154;
    wire _3143;
    wire [31:0] _3146;
    wire _3135;
    wire [31:0] _3138;
    wire _3127;
    wire [31:0] _3130;
    wire _3119;
    wire [31:0] _3122;
    wire _3111;
    wire [31:0] _3114;
    wire _3103;
    wire [31:0] _3106;
    wire _3095;
    wire [31:0] _3098;
    wire _3087;
    wire [31:0] _3090;
    wire _3079;
    wire [31:0] _3082;
    wire _3071;
    wire [31:0] _3074;
    wire [11:0] _3065;
    wire [7:0] _3063;
    wire [5:0] _3062;
    wire [1:0] _3060;
    wire [1:0] _3061;
    wire [19:0] _3064;
    wire [31:0] _3066;
    wire [31:0] _3067;
    wire [30:0] _3068;
    wire [31:0] _3070;
    wire [31:0] _3075;
    wire [30:0] _3076;
    wire [31:0] _3078;
    wire [31:0] _3083;
    wire [30:0] _3084;
    wire [31:0] _3086;
    wire [31:0] _3091;
    wire [30:0] _3092;
    wire [31:0] _3094;
    wire [31:0] _3099;
    wire [30:0] _3100;
    wire [31:0] _3102;
    wire [31:0] _3107;
    wire [30:0] _3108;
    wire [31:0] _3110;
    wire [31:0] _3115;
    wire [30:0] _3116;
    wire [31:0] _3118;
    wire [31:0] _3123;
    wire [30:0] _3124;
    wire [31:0] _3126;
    wire [31:0] _3131;
    wire [30:0] _3132;
    wire [31:0] _3134;
    wire [31:0] _3139;
    wire [30:0] _3140;
    wire [31:0] _3142;
    wire [31:0] _3147;
    wire [30:0] _3148;
    wire [31:0] _3150;
    wire [31:0] _3155;
    wire [30:0] _3156;
    wire [31:0] _3158;
    wire [31:0] _3163;
    wire [30:0] _3164;
    wire [31:0] _3166;
    wire [31:0] _3171;
    wire [30:0] _3172;
    wire [31:0] _3174;
    wire [31:0] _3179;
    wire [30:0] _3180;
    wire [31:0] _3182;
    wire [31:0] _3187;
    wire [30:0] _3188;
    wire [31:0] _3190;
    wire [31:0] _3195;
    wire [30:0] _3196;
    wire [31:0] _3198;
    wire [31:0] _3203;
    wire [30:0] _3204;
    wire [31:0] _3206;
    wire [31:0] _3211;
    wire [30:0] _3212;
    wire [31:0] _3214;
    wire [31:0] _3219;
    wire [30:0] _3220;
    wire [31:0] _3222;
    wire [31:0] _3227;
    wire _3047;
    wire [31:0] _3228;
    reg _3016;
    wire _3017;
    wire [31:0] _3230;
    wire [31:0] _30;
    reg [31:0] _3050;
    wire _3258;
    wire _3263;
    wire _3247;
    wire _3252;
    wire _3264;
    wire _3241;
    wire _3265;
    wire _3270;
    wire _3272;
    wire _32;
    reg _3268;
    wire _3288;
    wire _3293;
    wire _3295;
    wire _34;
    reg _3291;
    wire [1:0] _3296;
    wire [2:0] _3370;
    wire [2:0] _3372;
    wire [2:0] _39;
    reg [2:0] _3369;
    wire _3365;
    wire [2:0] _3355;
    wire [2:0] _3351;
    wire [2:0] _3352;
    wire [2:0] _3356;
    wire [2:0] _3347;
    wire [2:0] _3346;
    wire [2:0] _3348;
    wire [2:0] _3345;
    wire [2:0] _3349;
    wire [2:0] _3357;
    wire _3335;
    wire _3331;
    wire _3332;
    wire _3333;
    wire _3334;
    wire _3336;
    wire _3342;
    wire _3324;
    wire _3325;
    wire _3323;
    wire _3326;
    wire _3327;
    wire _3328;
    wire _3320;
    wire _3321;
    wire [1:0] _42;
    wire _3318;
    wire _3319;
    wire _3322;
    wire _3329;
    wire _3311;
    wire _3315;
    wire _3308;
    wire _3304;
    wire _3309;
    wire _3302;
    wire _44;
    wire _3301;
    wire _3303;
    wire _3310;
    wire _3316;
    wire _3299;
    wire _46;
    wire _3297;
    wire _3298;
    wire _3300;
    wire _3317;
    wire _3330;
    wire _3343;
    wire [2:0] _3358;
    wire _3360;
    wire _3361;
    wire _3366;
    wire _3374;
    wire _48;
    wire _3376;
    wire _49;
    reg _3364;
    wire _2842;
    wire _2841;
    wire _2843;
    wire _2838;
    wire _2839;
    wire _2830;
    wire _2840;
    wire _3377;
    wire _3382;
    wire _3384;
    wire _51;
    reg _3380;
    wire _2811;
    wire _3389;
    wire _3391;
    wire _53;
    reg _3387;
    wire _3404;
    wire f_pkt_drop1;
    wire _55;
    wire _3415;
    wire f_pkt_drop0;
    wire _56;
    wire _3422;
    wire _3420;
    wire _2793;
    wire _2786;
    wire _2794;
    wire _2728;
    wire _2724;
    wire _2729;
    wire _3417;
    wire _57;
    wire _3418;
    wire _3419;
    wire _3421;
    wire _3423;
    wire _3428;
    wire _3430;
    wire _58;
    reg _3426;
    wire _3434;
    wire _3435;
    wire _3440;
    wire _62;
    wire _3442;
    wire _3444;
    wire _63;
    reg _3438;
    wire _3450;
    wire _3452;
    wire _3448;
    wire _3454;
    wire _3455;
    wire _3456;
    wire _3446;
    wire _3457;
    wire _3459;
    wire _64;
    reg _3433;
    wire _3474;
    wire [4:0] _66;
    wire [5:0] _3467;
    wire _3468;
    wire _3469;
    wire _68;
    wire _3470;
    wire [4:0] _3462;
    wire [4:0] _3460;
    wire [4:0] _70;
    wire _3461;
    wire [4:0] _3463;
    wire [5:0] _3464;
    wire _3465;
    wire _3466;
    wire _3471;
    wire _3475;
    wire _3476;
    wire _3477;
    wire _3618;
    wire _3616;
    wire _3615;
    wire _3617;
    wire _3619;
    wire _3607;
    wire _3605;
    wire _3603;
    wire _3601;
    wire _73;
    wire _3600;
    wire _3602;
    wire _3604;
    wire _3606;
    wire f_host_cov_we;
    wire _3609;
    wire _3610;
    wire [23:0] _3479;
    wire [23:0] _3482;
    wire [23:0] _3483;
    wire [23:0] _74;
    reg [23:0] _3480;
    wire [31:0] _3598;
    wire [11:0] _3592;
    wire _3589;
    wire _3590;
    wire [11:0] _3591;
    wire _3593;
    wire [11:0] _3594;
    wire [11:0] _3595;
    wire [11:0] _3516;
    wire [11:0] _3513;
    wire [12:0] _3510;
    wire [9:0] _3507;
    wire [12:0] _3508;
    wire [12:0] _3509;
    reg [2:0] _3484;
    wire [2:0] _75;
    reg [2:0] _3504;
    wire [12:0] _3505;
    wire [12:0] _3490;
    wire [12:0] _3489;
    wire [15:0] _3485;
    wire _3488;
    wire [12:0] _3491;
    wire [12:0] _76;
    reg [12:0] _3500;
    wire _3506;
    wire [12:0] _3511;
    wire [12:0] _3497;
    wire _3512;
    wire [11:0] _3515;
    wire [15:0] _3492;
    wire _3493;
    wire _77;
    reg _3496;
    wire [11:0] _3517;
    wire [11:0] _78;
    reg [11:0] _3582;
    wire [11:0] _3520;
    reg [1:0] _3486;
    reg [15:0] _3487;
    wire [15:0] _3518;
    wire _3519;
    wire [11:0] _3522;
    wire [11:0] _79;
    reg [11:0] _3579;
    wire _3583;
    wire _3584;
    wire [11:0] _3585;
    wire [11:0] _3576;
    wire _3586;
    wire [11:0] _3587;
    wire _3575;
    wire [11:0] _3588;
    wire [7:0] _3571;
    wire [1:0] _3566;
    wire _3524;
    wire _3523;
    wire _3525;
    wire _80;
    reg _3564;
    wire [1:0] _3567;
    wire [6:0] _3561;
    wire [8:0] _3568;
    wire [7:0] _3559;
    wire [8:0] _3560;
    wire [8:0] _3569;
    wire _3570;
    wire [7:0] _3573;
    wire [31:0] _3596;
    wire [31:0] _82;
    wire [31:0] _3597;
    wire [31:0] _3599;
    reg [31:0] _3611[0:255];
    wire [7:0] _83;
    reg [7:0] _3557;
    wire [7:0] _84;
    reg [7:0] _3553;
    wire [7:0] _2834;
    wire [7:0] _85;
    reg [7:0] _2837;
    wire [7:0] _87;
    wire [7:0] _3550;
    wire _3526;
    wire _2825;
    wire _2824;
    wire _2826;
    wire _3527;
    wire _88;
    reg _2829;
    wire _89;
    reg _3307;
    wire [7:0] _3554;
    wire _91;
    wire [7:0] _3529;
    wire [7:0] _3530;
    wire [7:0] _3532;
    wire [7:0] _92;
    reg [7:0] _1935;
    wire _3534;
    wire _3536;
    wire _3537;
    wire _3539;
    wire _93;
    reg tr_full;
    wire _1922;
    wire _1923;
    wire [23:0] _1915;
    wire [23:0] _3542;
    wire [23:0] _3541;
    wire [23:0] _3543;
    wire [23:0] _3544;
    wire [23:0] _94;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _1916;
    wire [7:0] _96;
    wire [7:0] _1906;
    wire _1908;
    wire _1909;
    wire _1904;
    wire _1905;
    wire _1910;
    wire _3546;
    wire _3548;
    wire _97;
    reg f_tr_first;
    wire _1911;
    wire _1917;
    wire _1899;
    wire _3549;
    wire _98;
    reg f_tr_on;
    wire _1900;
    wire _1918;
    wire _1924;
    wire _99;
    reg f_tw_v;
    wire [7:0] _3558;
    wire [31:0] _3612;
    reg [31:0] _3620;
    wire [31:0] _100;
    wire _3621;
    wire _3622;
    wire [31:0] _3624;
    wire _4145;
    wire _4146;
    wire [47:0] _4143;
    reg [47:0] _4147;
    wire _4139;
    wire _4140;
    reg [47:0] _4141;
    wire _4133;
    wire _4134;
    reg [47:0] _4135;
    wire [1:0] _4126;
    wire [1:0] _3631;
    wire [1:0] _3632;
    wire [1:0] _103;
    reg [1:0] _3629;
    wire _4127;
    wire _4128;
    wire [2:0] _4100;
    wire [28:0] _3640;
    wire [28:0] _3642;
    wire [28:0] _3643;
    wire [2:0] _3636;
    wire _3638;
    wire [28:0] _3644;
    wire [28:0] _104;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4097;
    wire [2:0] _3662;
    wire _3658;
    wire _3659;
    wire _3656;
    wire _3660;
    wire [2:0] _3663;
    wire _3653;
    wire _3654;
    wire _3651;
    wire _3650;
    wire _3652;
    wire _3655;
    wire [2:0] _3665;
    wire _3646;
    wire [2:0] _3666;
    wire [2:0] _105;
    reg [2:0] _3649;
    wire _4088;
    wire [2:0] _4090;
    wire [2:0] _3683;
    wire _3679;
    wire _3680;
    wire _3677;
    wire _3681;
    wire [2:0] _3684;
    wire _3674;
    wire _3675;
    wire _3672;
    wire _3671;
    wire _3673;
    wire _3676;
    wire [2:0] _3686;
    wire _3667;
    wire [2:0] _3687;
    wire [2:0] _106;
    reg [2:0] _3670;
    wire _4085;
    wire [2:0] _4087;
    wire [2:0] _4091;
    wire [2:0] _3704;
    wire _3700;
    wire _3701;
    wire _3698;
    wire _3702;
    wire [2:0] _3705;
    wire _3695;
    wire _3696;
    wire _3693;
    wire _3692;
    wire _3694;
    wire _3697;
    wire [2:0] _3707;
    wire _3688;
    wire [2:0] _3708;
    wire [2:0] _107;
    reg [2:0] _3691;
    wire _4081;
    wire [2:0] _4083;
    wire [2:0] _3725;
    wire _3721;
    wire _3722;
    wire _3719;
    wire _3723;
    wire [2:0] _3726;
    wire _3716;
    wire _3717;
    wire _3714;
    wire _3713;
    wire _3715;
    wire _3718;
    wire [2:0] _3728;
    wire _3709;
    wire [2:0] _3729;
    wire [2:0] _108;
    reg [2:0] _3712;
    wire _4078;
    wire [2:0] _4080;
    wire [2:0] _4084;
    wire [2:0] _4092;
    wire [2:0] _3746;
    wire _3742;
    wire _3743;
    wire _3740;
    wire _3744;
    wire [2:0] _3747;
    wire _3737;
    wire _3738;
    wire _3735;
    wire _3734;
    wire _3736;
    wire _3739;
    wire [2:0] _3749;
    wire _3730;
    wire [2:0] _3750;
    wire [2:0] _109;
    reg [2:0] _3733;
    wire _4073;
    wire [2:0] _4075;
    wire [2:0] _3767;
    wire _3763;
    wire _3764;
    wire _3761;
    wire _3765;
    wire [2:0] _3768;
    wire _3758;
    wire _3759;
    wire _3756;
    wire _3755;
    wire _3757;
    wire _3760;
    wire [2:0] _3770;
    wire _3751;
    wire [2:0] _3771;
    wire [2:0] _110;
    reg [2:0] _3754;
    wire _4070;
    wire [2:0] _4072;
    wire [2:0] _4076;
    wire [2:0] _3788;
    wire _3784;
    wire _3785;
    wire _3782;
    wire _3786;
    wire [2:0] _3789;
    wire _3779;
    wire _3780;
    wire _3777;
    wire _3776;
    wire _3778;
    wire _3781;
    wire [2:0] _3791;
    wire _3772;
    wire [2:0] _3792;
    wire [2:0] _111;
    reg [2:0] _3775;
    wire _4066;
    wire [2:0] _4068;
    wire [2:0] _3809;
    wire _3805;
    wire _3806;
    wire _3803;
    wire _3807;
    wire [2:0] _3810;
    wire _3800;
    wire _3801;
    wire _3798;
    wire _3797;
    wire _3799;
    wire _3802;
    wire [2:0] _3812;
    wire _3793;
    wire [2:0] _3813;
    wire [2:0] _112;
    reg [2:0] _3796;
    wire _4063;
    wire [2:0] _4065;
    wire [2:0] _4069;
    wire [2:0] _4077;
    wire [2:0] _4093;
    wire _4058;
    wire _4057;
    wire _4059;
    wire _4055;
    wire _4054;
    wire _4056;
    wire _4060;
    wire _4051;
    wire _4050;
    wire _4052;
    wire _4048;
    wire _4047;
    wire _4049;
    wire _4053;
    wire _4061;
    wire [2:0] _4094;
    wire [2:0] _3831;
    wire _3827;
    wire _3828;
    wire _3825;
    wire _3829;
    wire [2:0] _3832;
    wire _3822;
    wire _3823;
    wire _3821;
    wire _3824;
    wire [2:0] _3834;
    wire _3815;
    wire [2:0] _3820;
    wire _3814;
    wire [2:0] _3835;
    wire [2:0] _113;
    reg [2:0] _3818;
    wire _4036;
    wire _4035;
    wire _4037;
    wire [2:0] _4039;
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
    wire _3837;
    wire [2:0] _3842;
    wire _3836;
    wire [2:0] _3857;
    wire [2:0] _114;
    reg [2:0] _3840;
    wire _4031;
    wire _4030;
    wire _4032;
    wire [2:0] _4034;
    wire _4040;
    wire [2:0] _4041;
    wire [2:0] _3875;
    wire _3871;
    wire _3872;
    wire _3869;
    wire _3873;
    wire [2:0] _3876;
    wire _3866;
    wire _3867;
    wire _3865;
    wire _3868;
    wire [2:0] _3878;
    wire _3859;
    wire [2:0] _3864;
    wire _3858;
    wire [2:0] _3879;
    wire [2:0] _115;
    reg [2:0] _3862;
    wire _4024;
    wire _4023;
    wire _4025;
    wire [2:0] _4027;
    wire [2:0] _3897;
    wire _3893;
    wire _3894;
    wire _3891;
    wire _3895;
    wire [2:0] _3898;
    wire _3888;
    wire _3889;
    wire _3887;
    wire _3890;
    wire [2:0] _3900;
    wire _3881;
    wire [2:0] _3886;
    wire _3880;
    wire [2:0] _3901;
    wire [2:0] _116;
    reg [2:0] _3884;
    wire _4019;
    wire _4018;
    wire _4020;
    wire [2:0] _4022;
    wire _4028;
    wire [2:0] _4029;
    wire _4042;
    wire [2:0] _4043;
    wire [2:0] _3919;
    wire _3915;
    wire _3916;
    wire _3913;
    wire _3917;
    wire [2:0] _3920;
    wire _3910;
    wire _3911;
    wire _3909;
    wire _3912;
    wire [2:0] _3922;
    wire _3903;
    wire [2:0] _3908;
    wire _3902;
    wire [2:0] _3923;
    wire [2:0] _117;
    reg [2:0] _3906;
    wire _4010;
    wire _4009;
    wire _4011;
    wire [2:0] _4013;
    wire [2:0] _3941;
    wire _3937;
    wire _3938;
    wire _3935;
    wire _3939;
    wire [2:0] _3942;
    wire _3932;
    wire _3933;
    wire _3931;
    wire _3934;
    wire [2:0] _3944;
    wire _3925;
    wire [2:0] _3930;
    wire _3924;
    wire [2:0] _3945;
    wire [2:0] _118;
    reg [2:0] _3928;
    wire _4005;
    wire _4004;
    wire _4006;
    wire [2:0] _4008;
    wire _4014;
    wire [2:0] _4015;
    wire [2:0] _3963;
    wire _3959;
    wire _3960;
    wire _3957;
    wire _3961;
    wire [2:0] _3964;
    wire _3954;
    wire _3955;
    wire _3953;
    wire _3956;
    wire [2:0] _3966;
    wire _3947;
    wire [2:0] _3952;
    wire _3946;
    wire [2:0] _3967;
    wire [2:0] _119;
    reg [2:0] _3950;
    wire _3998;
    wire _3997;
    wire _3999;
    wire [2:0] _4001;
    wire [2:0] _3985;
    wire _3981;
    wire _3982;
    wire _3979;
    wire _3983;
    wire [2:0] _3986;
    wire _3976;
    wire _3977;
    wire _3975;
    wire _3978;
    wire [2:0] _3988;
    wire _3969;
    wire [2:0] _3974;
    wire _3968;
    wire [2:0] _3989;
    wire [2:0] _120;
    reg [2:0] _3972;
    wire _3993;
    wire _3992;
    wire _3994;
    wire [2:0] _3996;
    wire _4002;
    wire [2:0] _4003;
    wire _4016;
    wire [2:0] _4017;
    wire _4044;
    wire [2:0] _4045;
    wire [2:0] _4046;
    wire [2:0] _4095;
    wire [2:0] _3990;
    wire _4096;
    wire [28:0] _4099;
    wire [31:0] _4101;
    wire [47:0] _4102;
    reg [47:0] _4105;
    wire [47:0] _121;
    reg [47:0] _4129;
    wire [1:0] _4122;
    wire [2:0] _4112;
    wire [2:0] _4110;
    wire [2:0] _4113;
    wire _2810;
    wire _3625;
    wire _3626;
    wire _4108;
    wire [2:0] _4114;
    reg [2:0] _4117;
    wire [2:0] _122;
    wire _3473;
    wire _4106;
    wire _124;
    wire _4107;
    wire [1:0] _4123;
    wire [1:0] _125;
    reg [1:0] _4120;
    reg [47:0] _4148;
    wire [4:0] _4360;
    wire _4361;
    wire _4362;
    reg [7:0] _4363;
    wire [4:0] _4354;
    wire _4355;
    wire _4356;
    reg [7:0] _4357;
    wire [4:0] _4348;
    wire _4349;
    wire _4350;
    reg [7:0] _4351;
    wire [4:0] _4342;
    wire _4343;
    wire _4344;
    reg [7:0] _4345;
    wire [4:0] _4336;
    wire _4337;
    wire _4338;
    reg [7:0] _4339;
    wire [4:0] _4330;
    wire _4331;
    wire _4332;
    reg [7:0] _4333;
    wire [4:0] _4324;
    wire _4325;
    wire _4326;
    reg [7:0] _4327;
    wire [4:0] _4318;
    wire _4319;
    wire _4320;
    reg [7:0] _4321;
    wire [4:0] _4312;
    wire _4313;
    wire _4314;
    reg [7:0] _4315;
    wire [4:0] _4306;
    wire _4307;
    wire _4308;
    reg [7:0] _4309;
    wire [4:0] _4300;
    wire _4301;
    wire _4302;
    reg [7:0] _4303;
    wire [4:0] _4294;
    wire _4295;
    wire _4296;
    reg [7:0] _4297;
    wire [4:0] _4288;
    wire _4289;
    wire _4290;
    reg [7:0] _4291;
    wire [4:0] _4282;
    wire _4283;
    wire _4284;
    reg [7:0] _4285;
    wire [4:0] _4276;
    wire _4277;
    wire _4278;
    reg [7:0] _4279;
    wire [4:0] _4270;
    wire _4271;
    wire _4272;
    reg [7:0] _4273;
    wire [4:0] _4264;
    wire _4265;
    wire _4266;
    reg [7:0] _4267;
    wire [4:0] _4258;
    wire _4259;
    wire _4260;
    reg [7:0] _4261;
    wire [4:0] _4252;
    wire _4253;
    wire _4254;
    reg [7:0] _4255;
    wire [4:0] _4246;
    wire _4247;
    wire _4248;
    reg [7:0] _4249;
    wire [4:0] _4240;
    wire _4241;
    wire _4242;
    reg [7:0] _4243;
    wire [4:0] _4234;
    wire _4235;
    wire _4236;
    reg [7:0] _4237;
    wire [4:0] _4228;
    wire _4229;
    wire _4230;
    reg [7:0] _4231;
    wire [4:0] _4222;
    wire _4223;
    wire _4224;
    reg [7:0] _4225;
    wire [4:0] _4216;
    wire _4217;
    wire _4218;
    reg [7:0] _4219;
    wire [4:0] _4210;
    wire _4211;
    wire _4212;
    reg [7:0] _4213;
    wire [4:0] _4204;
    wire _4205;
    wire _4206;
    reg [7:0] _4207;
    wire [4:0] _4198;
    wire _4199;
    wire _4200;
    reg [7:0] _4201;
    wire [4:0] _4192;
    wire _4193;
    wire _4194;
    reg [7:0] _4195;
    wire [4:0] _4186;
    wire _4187;
    wire _4188;
    reg [7:0] _4189;
    wire _4181;
    wire _4182;
    reg [7:0] _4183;
    wire [4:0] _4161;
    wire [4:0] _4162;
    wire [4:0] _4156;
    wire [4:0] _4157;
    wire [4:0] _4163;
    reg [4:0] _4166;
    wire [4:0] _128;
    wire _4175;
    wire _4176;
    reg [7:0] _4177;
    wire [4:0] _4170;
    wire [4:0] _4171;
    wire [4:0] _129;
    reg [4:0] _4160;
    reg [7:0] _4364;
    wire [31:0] _4365;
    wire [31:0] _4366;
    wire [31:0] _133;
    reg [31:0] ts_reg;
    wire [1:0] _3051;
    wire [1:0] _3053;
    reg [1:0] _3056;
    reg _3046;
    reg [1:0] _3059;
    reg _3020;
    wire _4367;
    wire _4368;
    wire _4369;
    wire [7:0] _4432;
    wire [7:0] _4433;
    wire [7:0] _4388;
    wire [7:0] _4386;
    wire [7:0] _4385;
    wire [7:0] _4384;
    wire [7:0] _4383;
    reg [7:0] _4387;
    wire [7:0] _4389;
    wire [7:0] _4390;
    wire [7:0] _4381;
    wire [7:0] _4382;
    wire [7:0] _4391;
    wire [7:0] _4426;
    wire [7:0] _4427;
    wire [7:0] _4429;
    wire [7:0] _4431;
    wire [7:0] _143;
    reg [7:0] f_poe;
    wire [7:0] _4434;
    wire [7:0] _146;
    wire [7:0] _7242;
    reg _2963;
    wire _2961;
    wire _2960;
    wire _2958;
    wire _2959;
    wire _2957;
    wire _2956;
    wire _2955;
    wire [2:0] _2954;
    reg _2962;
    wire _2953;
    wire _2964;
    reg _2951;
    wire _2949;
    wire _2948;
    wire _2946;
    wire _2947;
    wire _2945;
    wire _2944;
    wire _2943;
    wire [2:0] _2942;
    reg _2950;
    wire _2941;
    wire _2952;
    reg _2939;
    wire _2937;
    wire _2936;
    wire _2934;
    wire _2935;
    wire _2933;
    wire _2932;
    wire _2931;
    wire [2:0] _2930;
    reg _2938;
    wire _2929;
    wire _2940;
    reg _2927;
    wire _2925;
    wire _2924;
    wire _2922;
    wire _2923;
    wire _2921;
    wire _2920;
    wire _2919;
    wire [2:0] _2918;
    reg _2926;
    wire _2917;
    wire _2928;
    reg _2915;
    wire _2913;
    wire _2912;
    wire _2910;
    wire _2911;
    wire _2909;
    wire _2908;
    wire _2907;
    wire [2:0] _2906;
    reg _2914;
    wire _2905;
    wire _2916;
    reg _2903;
    wire _2901;
    wire _2900;
    wire _2898;
    wire _2899;
    wire _2897;
    wire _2896;
    wire _2895;
    wire [2:0] _2894;
    reg _2902;
    wire _2893;
    wire _2904;
    reg _2891;
    wire _2889;
    wire _2888;
    wire _2886;
    wire _2887;
    wire _2885;
    wire _2884;
    wire _2883;
    wire [2:0] _2882;
    reg _2890;
    wire _2881;
    wire _2892;
    wire _4453;
    wire _148;
    wire _4451;
    wire _4452;
    wire _4454;
    wire _4456;
    wire _149;
    reg _2877;
    wire _151;
    wire f_lane1_ck;
    wire _4475;
    wire _153;
    wire _4473;
    wire _4474;
    wire _4476;
    wire _4478;
    wire _154;
    reg _2873;
    wire _156;
    wire f_lane0_ck;
    reg _2879;
    wire _2869;
    wire _2868;
    wire _2866;
    wire _2867;
    wire _2865;
    wire _2864;
    wire [3:0] _7233;
    wire [7:0] _7235;
    wire [5:0] _7229;
    wire [7:0] _7231;
    wire [6:0] _7225;
    wire [7:0] _7227;
    wire _7224;
    wire [7:0] _7228;
    wire _7223;
    wire [7:0] _7232;
    wire _7222;
    wire [7:0] _7236;
    wire [7:0] _7237;
    wire [3:0] _4421;
    wire [7:0] _4423;
    wire [5:0] _4417;
    wire [7:0] _4419;
    wire [6:0] _4413;
    wire [7:0] _4415;
    wire [7:0] _4410;
    wire [7:0] _4409;
    reg [7:0] _4412;
    wire _4402;
    wire [7:0] _4416;
    wire _4401;
    wire [7:0] _4420;
    wire _4400;
    wire [7:0] _4424;
    wire _4392;
    wire f_a_tx_en;
    wire [7:0] _4425;
    wire [7:0] _7220;
    wire [7:0] _7216;
    wire [7:0] _7214;
    wire [7:0] _7213;
    wire [7:0] _7212;
    wire [7:0] _7211;
    reg [7:0] _7215;
    wire [7:0] _7217;
    wire [7:0] _7218;
    wire [7:0] _4379;
    wire [7:0] _4377;
    wire [7:0] _4376;
    wire [7:0] _4375;
    wire [7:0] _4374;
    reg [7:0] _4378;
    wire [7:0] f_a_mask;
    wire [7:0] _7209;
    wire [7:0] _7210;
    wire [7:0] _7219;
    wire [7:0] _7221;
    wire [7:0] _7238;
    wire _4371;
    wire f_drive;
    wire _4373;
    wire [7:0] _7239;
    wire _158;
    wire _160;
    wire _560;
    wire _561;
    wire [6:0] _556;
    wire _557;
    wire [6:0] _551;
    wire _555;
    wire _558;
    wire [31:0] _162;
    wire [31:0] _7202;
    wire [31:0] _4593;
    wire [30:0] _4591;
    wire [31:0] _4592;
    wire [31:0] _4594;
    wire [30:0] _4588;
    wire [31:0] _4589;
    wire [30:0] _4581;
    wire [31:0] _4582;
    wire [31:0] _4584;
    wire [30:0] _4578;
    wire [31:0] _4579;
    wire [30:0] _4571;
    wire [31:0] _4572;
    wire [31:0] _4574;
    wire [30:0] _4568;
    wire [31:0] _4569;
    wire [30:0] _4561;
    wire [31:0] _4562;
    wire [31:0] _4564;
    wire [30:0] _4558;
    wire [31:0] _4559;
    wire [30:0] _4551;
    wire [31:0] _4552;
    wire [31:0] _4554;
    wire [30:0] _4548;
    wire [31:0] _4549;
    wire [30:0] _4541;
    wire [31:0] _4542;
    wire [31:0] _4544;
    wire [30:0] _4538;
    wire [31:0] _4539;
    wire [30:0] _4531;
    wire [31:0] _4532;
    wire [31:0] _4534;
    wire [30:0] _4528;
    wire [31:0] _4529;
    wire [30:0] _4521;
    wire [31:0] _4522;
    wire [31:0] _4524;
    wire [30:0] _4518;
    wire [31:0] _4519;
    wire [7:0] _4512;
    wire [7:0] _4511;
    wire [7:0] _4510;
    wire [7:0] _4509;
    wire [7:0] _4508;
    wire [7:0] _4507;
    wire [7:0] _4506;
    wire [7:0] _4505;
    wire [7:0] _4504;
    wire [7:0] _4503;
    wire [7:0] _4502;
    wire [7:0] _4501;
    wire [7:0] _4500;
    wire [7:0] _4499;
    wire [7:0] _4498;
    wire [7:0] _4497;
    wire [3:0] _4494;
    wire [3:0] _4496;
    reg [7:0] _4513;
    wire [31:0] _4514;
    wire _4491;
    wire _4492;
    wire [31:0] _4596;
    wire [31:0] _4486;
    wire [31:0] _4597;
    wire [31:0] _163;
    reg [31:0] _4484;
    wire [31:0] _4515;
    wire _4516;
    wire [31:0] _4525;
    wire _4526;
    wire [31:0] _4535;
    wire _4536;
    wire [31:0] _4545;
    wire _4546;
    wire [31:0] _4555;
    wire _4556;
    wire [31:0] _4565;
    wire _4566;
    wire [31:0] _4575;
    wire _4576;
    wire [31:0] _4585;
    wire _4586;
    wire [31:0] _4595;
    wire [31:0] _7203;
    wire f_sw_match;
    wire _7205;
    wire _7207;
    wire _7196;
    wire _7197;
    wire _7199;
    wire _7201;
    wire f_sw_last;
    wire _7192;
    wire _165;
    wire _7186;
    wire _7187;
    wire _7188;
    wire _7189;
    wire _7194;
    wire _4480;
    wire [1:0] _7178;
    wire [1:0] _7174;
    wire _7165;
    wire [1:0] _7167;
    wire _7164;
    wire [1:0] _7169;
    wire _7163;
    wire [1:0] _7171;
    wire [1:0] _7172;
    wire [7:0] _1688;
    wire _1690;
    wire _1681;
    wire [15:0] _1676;
    wire _1677;
    wire _1678;
    wire _1675;
    wire _1679;
    wire _1682;
    wire [3:0] _1672;
    wire _1674;
    wire _1683;
    wire _1670;
    wire _1666;
    wire _1667;
    wire _1664;
    wire _1668;
    wire _1671;
    wire _1662;
    wire [15:0] _1657;
    wire _1658;
    wire _1652;
    wire _1659;
    wire _1650;
    wire _1660;
    wire _1663;
    wire [1:0] _1649;
    reg _1684;
    wire _1648;
    wire _1685;
    wire _1641;
    wire _1640;
    wire _1642;
    wire _1643;
    wire _1644;
    wire [3:0] _1638;
    reg _1645;
    wire _1646;
    wire [15:0] _1633;
    wire _1635;
    wire [16:0] _1628;
    wire [15:0] _1623;
    wire [15:0] _1622;
    wire _1620;
    wire _1621;
    wire [15:0] _1624;
    wire [16:0] _1625;
    wire [16:0] _1626;
    reg [16:0] _1629;
    wire _1630;
    wire _1631;
    wire [15:0] _1615;
    wire _1617;
    wire [13:0] _1563;
    wire [16:0] _1608;
    wire [15:0] _1560;
    wire [15:0] _1559;
    wire _1557;
    wire _1558;
    wire [15:0] _1561;
    wire [16:0] _1562;
    wire [16:0] _1609;
    reg [16:0] _1612;
    wire [16:0] _1555;
    wire _1613;
    wire _1614;
    wire _1618;
    wire _1632;
    wire [1:0] _1551;
    reg [15:0] _1552;
    wire _1554;
    wire _1636;
    wire [7:0] _1545;
    wire _1547;
    wire _1548;
    wire _1544;
    wire _1549;
    wire [7:0] _1538;
    wire [7:0] _1536;
    wire [7:0] _1537;
    wire [7:0] _1539;
    wire _1541;
    wire _1542;
    wire _1550;
    wire _1637;
    wire _1647;
    wire _1686;
    wire _1687;
    wire _1691;
    wire f_fire3;
    wire [7:0] _1161;
    wire _1163;
    wire _1149;
    wire _1145;
    wire _1146;
    wire _1143;
    wire _1147;
    wire _1150;
    wire [3:0] _1140;
    wire _1142;
    wire _1151;
    wire _1135;
    wire _1131;
    wire _1132;
    wire _1129;
    wire _1133;
    wire _1136;
    wire _1127;
    wire [15:0] _1122;
    wire _1123;
    wire _1117;
    wire _1124;
    wire _1115;
    wire _1125;
    wire _1128;
    wire [1:0] _1114;
    reg _1152;
    wire _1113;
    wire _1153;
    wire _984;
    wire _983;
    wire _985;
    wire _989;
    wire _990;
    wire [3:0] _981;
    reg _1105;
    wire _1106;
    wire [15:0] _976;
    wire _978;
    wire [15:0] _966;
    wire [15:0] _965;
    wire _963;
    wire _964;
    wire [15:0] _967;
    wire [16:0] _968;
    wire [16:0] _969;
    reg [16:0] _972;
    wire _973;
    wire _974;
    wire [15:0] _958;
    wire _960;
    wire [16:0] _951;
    wire [15:0] _641;
    wire [15:0] _640;
    wire _638;
    wire _639;
    wire [15:0] _642;
    wire [16:0] _643;
    wire [16:0] _952;
    reg [16:0] _955;
    wire [16:0] _631;
    wire _956;
    wire _957;
    wire _961;
    wire _975;
    wire [1:0] _618;
    reg [15:0] _628;
    wire _630;
    wire _979;
    wire [7:0] _612;
    wire _614;
    wire _615;
    wire _598;
    wire _616;
    wire [7:0] _591;
    wire [7:0] _589;
    wire [7:0] _590;
    wire [7:0] _592;
    wire _594;
    wire [127:0] _569;
    wire [2:0] _7148;
    wire [2:0] _7144;
    wire _7139;
    wire [2:0] _7141;
    wire [7:0] _3037;
    wire _3039;
    wire _3040;
    wire _3035;
    wire _3036;
    wire f_unexp_now;
    wire _4601;
    wire _4602;
    wire _4604;
    wire _4605;
    wire _4600;
    wire _4598;
    wire _4606;
    wire _166;
    reg _3032;
    wire _3033;
    wire [15:0] _7133;
    wire _7129;
    wire [14:0] _7128;
    wire [15:0] _7130;
    wire [15:0] _7125;
    wire [15:0] _7126;
    wire _7122;
    wire _7123;
    wire _7124;
    wire [15:0] _7127;
    wire _7119;
    wire _7120;
    wire [15:0] _7131;
    wire [2:0] _5530;
    wire [2:0] _5528;
    wire [2:0] _5527;
    wire [2:0] _5526;
    wire [2:0] _5525;
    wire [7:0] _1507;
    wire _1509;
    wire _1500;
    wire _1496;
    wire _1497;
    wire _1494;
    wire _1498;
    wire _1501;
    wire [3:0] _1491;
    wire _1493;
    wire _1502;
    wire _1489;
    wire _1485;
    wire _1486;
    wire _1483;
    wire _1487;
    wire _1490;
    wire _1481;
    wire [15:0] _1476;
    wire _1477;
    wire _1471;
    wire _1478;
    wire _1469;
    wire _1479;
    wire _1482;
    wire [1:0] _1468;
    reg _1503;
    wire _1467;
    wire _1504;
    wire _1460;
    wire _1459;
    wire _1461;
    wire _1462;
    wire _1463;
    wire [3:0] _1457;
    reg _1464;
    wire _1465;
    wire [15:0] _1452;
    wire _1454;
    wire [15:0] _1442;
    wire [15:0] _1441;
    wire _1439;
    wire _1440;
    wire [15:0] _1443;
    wire [16:0] _1444;
    wire [16:0] _1445;
    reg [16:0] _1448;
    wire _1449;
    wire _1450;
    wire [15:0] _1434;
    wire _1436;
    wire [16:0] _1427;
    wire [15:0] _1379;
    wire [15:0] _1378;
    wire _1376;
    wire _1377;
    wire [15:0] _1380;
    wire [16:0] _1381;
    wire [16:0] _1428;
    reg [16:0] _1431;
    wire [16:0] _1374;
    wire _1432;
    wire _1433;
    wire _1437;
    wire _1451;
    wire [1:0] _1370;
    reg [15:0] _1371;
    wire _1373;
    wire _1455;
    wire [7:0] _1364;
    wire _1366;
    wire _1367;
    wire _1363;
    wire _1368;
    wire [7:0] _1357;
    wire [7:0] _1355;
    wire [7:0] _1356;
    wire [7:0] _1358;
    wire _1360;
    wire _1361;
    wire _1369;
    wire _1456;
    wire _1466;
    wire _1505;
    wire _1506;
    wire _1510;
    wire f_fire2;
    wire [1:0] _1514;
    wire _1195;
    wire f_valid3;
    wire [7:0] _1185;
    wire f_valid2;
    wire [7:0] _1179;
    wire [7:0] _1173;
    wire [7:0] _1167;
    wire [7:0] _1168;
    wire [7:0] _1174;
    wire [7:0] _1180;
    wire [7:0] f_relevant;
    wire [7:0] _1187;
    wire _1189;
    wire _1190;
    wire f_amb_now;
    wire _1192;
    wire _1196;
    wire [7:0] _1159;
    wire [7:0] _4611;
    wire [7:0] _4612;
    wire _4608;
    wire [7:0] _4610;
    wire _4607;
    wire [7:0] _4613;
    wire [7:0] _4615;
    wire [7:0] _167;
    reg [7:0] _1158;
    wire [7:0] f_multi_eff;
    wire [7:0] _1350;
    wire _1352;
    wire _1343;
    wire _1339;
    wire _1340;
    wire _1337;
    wire _1341;
    wire _1344;
    wire [15:0] _1137;
    wire _4620;
    wire _4619;
    wire _4621;
    wire _4618;
    wire _4622;
    wire _4617;
    wire _4623;
    wire [14:0] _4616;
    wire [15:0] _4624;
    wire [15:0] _168;
    reg [15:0] _1139;
    wire [3:0] _1334;
    wire _1336;
    wire _1345;
    wire _1332;
    wire _1328;
    wire _1329;
    wire _1326;
    wire _1330;
    wire _1333;
    wire _1324;
    wire [15:0] _1319;
    wire _1320;
    wire _1314;
    wire _1321;
    wire _1312;
    wire _1322;
    wire _1325;
    wire [1:0] _1311;
    reg _1346;
    wire [1:0] _170;
    wire [1:0] _4625;
    wire [1:0] _171;
    reg [1:0] _1110;
    wire _1112;
    wire _1310;
    wire _1347;
    wire [7:0] _173;
    wire [7:0] _1100;
    wire [7:0] _1101;
    wire _1103;
    wire _4629;
    wire _4627;
    wire _4630;
    wire _4632;
    wire _4634;
    wire _174;
    reg _1099;
    wire f_flag15;
    wire [7:0] _5141;
    wire _5142;
    wire [7:0] _5107;
    wire [7:0] _5108;
    wire [15:0] _5109;
    wire [15:0] _5103;
    wire [14:0] _5101;
    wire [15:0] _5102;
    wire [15:0] _5104;
    wire [14:0] _5098;
    wire [15:0] _5099;
    wire [14:0] _5091;
    wire [15:0] _5092;
    wire [15:0] _5094;
    wire [14:0] _5088;
    wire [15:0] _5089;
    wire [14:0] _5081;
    wire [15:0] _5082;
    wire [15:0] _5084;
    wire [14:0] _5078;
    wire [15:0] _5079;
    wire [14:0] _5071;
    wire [15:0] _5072;
    wire [15:0] _5074;
    wire [14:0] _5068;
    wire [15:0] _5069;
    wire [14:0] _5061;
    wire [15:0] _5062;
    wire [15:0] _5064;
    wire [14:0] _5058;
    wire [15:0] _5059;
    wire [14:0] _5051;
    wire [15:0] _5052;
    wire [15:0] _5054;
    wire [14:0] _5048;
    wire [15:0] _5049;
    wire [14:0] _5041;
    wire [15:0] _5042;
    wire [15:0] _5044;
    wire [14:0] _5038;
    wire [15:0] _5039;
    wire [14:0] _5031;
    wire [15:0] _5032;
    wire [15:0] _5034;
    wire [14:0] _5028;
    wire [15:0] _5029;
    wire [15:0] _5024;
    wire [15:0] _5025;
    wire _5026;
    wire [15:0] _5035;
    wire _5036;
    wire [15:0] _5045;
    wire _5046;
    wire [15:0] _5055;
    wire _5056;
    wire [15:0] _5065;
    wire _5066;
    wire [15:0] _5075;
    wire _5076;
    wire [15:0] _5085;
    wire _5086;
    wire [15:0] _5095;
    wire _5096;
    wire [15:0] _5105;
    wire [7:0] _5019;
    wire [6:0] _5016;
    wire [7:0] _5018;
    wire [7:0] _5020;
    wire [6:0] _5013;
    wire [7:0] _5015;
    wire [6:0] _5006;
    wire [7:0] _5008;
    wire [7:0] _5010;
    wire [6:0] _5003;
    wire [7:0] _5005;
    wire [6:0] _4996;
    wire [7:0] _4998;
    wire [7:0] _5000;
    wire [6:0] _4993;
    wire [7:0] _4995;
    wire [6:0] _4986;
    wire [7:0] _4988;
    wire [7:0] _4990;
    wire [6:0] _4983;
    wire [7:0] _4985;
    wire [6:0] _4976;
    wire [7:0] _4978;
    wire [7:0] _4980;
    wire [6:0] _4973;
    wire [7:0] _4975;
    wire [6:0] _4966;
    wire [7:0] _4968;
    wire [7:0] _4970;
    wire [6:0] _4963;
    wire [7:0] _4965;
    wire [6:0] _4956;
    wire [7:0] _4958;
    wire [7:0] _4960;
    wire [6:0] _4953;
    wire [7:0] _4955;
    wire [6:0] _4946;
    wire [7:0] _4948;
    wire [7:0] _4950;
    wire [6:0] _4943;
    wire [7:0] _4945;
    reg [7:0] _4939;
    wire _4656;
    wire [7:0] _4940;
    wire [7:0] _4655;
    wire [7:0] _4941;
    wire _4942;
    wire [7:0] _4951;
    wire _4952;
    wire [7:0] _4961;
    wire _4962;
    wire [7:0] _4971;
    wire _4972;
    wire [7:0] _4981;
    wire _4982;
    wire [7:0] _4991;
    wire _4992;
    wire [7:0] _5001;
    wire _5002;
    wire [7:0] _5011;
    wire _5012;
    wire [7:0] _5021;
    wire [15:0] _5022;
    wire _4649;
    wire [15:0] _4652;
    wire _5113;
    wire [15:0] _5115;
    wire [15:0] _5111;
    wire [15:0] _5116;
    wire [15:0] _175;
    reg [15:0] _1938;
    wire _5132;
    wire _5128;
    wire _5126;
    wire _5127;
    wire _5129;
    wire _5124;
    wire _5130;
    wire _5134;
    wire _5136;
    wire _176;
    reg _4647;
    wire [15:0] _4653;
    reg [15:0] _5110;
    wire _5140;
    wire _5138;
    wire _5143;
    wire _4640;
    reg _4643;
    wire _4639;
    wire _4644;
    wire _5144;
    wire [1:0] _4635;
    wire _4637;
    wire _4638;
    wire _5146;
    wire _177;
    reg _1095;
    wire _5160;
    wire _5161;
    wire _5162;
    wire _5163;
    wire _5165;
    wire _5167;
    wire _178;
    reg _1092;
    wire [2:0] _180;
    wire [1:0] _1086;
    wire _1088;
    wire _1089;
    wire _1096;
    wire [7:0] _5168;
    wire [7:0] _5170;
    wire [7:0] _181;
    reg [7:0] f_prev_rx;
    wire [7:0] _1080;
    wire [7:0] _1081;
    wire [7:0] _1082;
    wire _1084;
    wire [31:0] _5215;
    wire _5216;
    wire [15:0] _5210;
    wire [15:0] _5211;
    wire [15:0] _5212;
    wire _5214;
    wire _5217;
    wire _5185;
    wire _5186;
    wire _5188;
    wire _5189;
    wire _5190;
    wire _5191;
    wire _5193;
    wire _182;
    reg g_crc_bad;
    wire _5187;
    wire _5204;
    wire [5:0] _5202;
    wire _5203;
    wire _5205;
    wire _5206;
    wire _5207;
    wire _5208;
    wire _5209;
    wire _5197;
    wire _5195;
    wire _5194;
    wire _5196;
    wire _5198;
    wire _183;
    reg g_resid_chk;
    wire _5218;
    wire _5220;
    wire _5222;
    wire _184;
    reg _1076;
    wire f_flag13;
    wire _5226;
    wire _5224;
    wire _5227;
    wire _5229;
    wire _5231;
    wire _185;
    reg _1068;
    wire _5245;
    wire _5246;
    wire _5247;
    wire _5248;
    wire _5250;
    wire _5252;
    wire _186;
    reg _1065;
    wire _5298;
    wire [15:0] _5292;
    wire [15:0] _5293;
    wire [15:0] _5294;
    wire _5296;
    wire _5299;
    wire _5267;
    wire _5268;
    wire _5270;
    wire _5271;
    wire _5272;
    wire _5273;
    wire _5275;
    wire _187;
    reg g_crc_bad_0;
    wire _5269;
    wire _5286;
    wire _5285;
    wire _5287;
    wire _5288;
    wire _5289;
    wire _5290;
    wire _5291;
    wire _5279;
    wire _5277;
    wire _5276;
    wire _5278;
    wire _5280;
    wire _188;
    reg g_resid_chk_0;
    wire _5300;
    wire _5302;
    wire _5304;
    wire _189;
    reg _1062;
    wire [7:0] _191;
    wire [7:0] _1050;
    wire [7:0] _1051;
    wire [7:0] _193;
    wire [6:0] _1046;
    wire [7:0] _1047;
    wire _195;
    wire [7:0] _1048;
    wire [7:0] _1049;
    wire [7:0] _1052;
    wire f_match_a;
    wire _1042;
    wire _1040;
    wire _1038;
    wire _1036;
    wire _1034;
    wire _1032;
    wire _1030;
    wire _5321;
    wire _5319;
    wire _5322;
    wire _5323;
    wire [7:0] _5370;
    wire [7:0] _5372;
    wire [7:0] _196;
    reg [7:0] _1028;
    wire _1029;
    wire _1031;
    wire _1033;
    wire _1035;
    wire _1037;
    wire _1039;
    wire _1041;
    wire _1043;
    wire _5313;
    wire _5311;
    wire _5310;
    wire _5312;
    wire _5314;
    wire _5307;
    wire _5306;
    wire _5308;
    wire _5315;
    wire _5316;
    wire _5317;
    wire _5374;
    wire _197;
    reg _1025;
    wire _1044;
    wire _1021;
    wire _1019;
    wire _1017;
    wire _1015;
    wire _1013;
    wire _1011;
    wire _1009;
    wire _1008;
    wire _1010;
    wire _1012;
    wire _1014;
    wire _1016;
    wire _1018;
    wire _1020;
    wire _1022;
    wire _199;
    wire f_flag6;
    wire [5:0] _5429;
    wire [5:0] _5412;
    wire [5:0] _5410;
    wire [5:0] _5413;
    wire [5:0] _5406;
    wire [5:0] _5407;
    wire _5402;
    wire _5396;
    wire _5397;
    wire _5385;
    wire _5384;
    wire _5386;
    wire _5379;
    wire _5380;
    wire _5387;
    wire _5376;
    wire _5375;
    wire _5377;
    wire _5378;
    wire _5389;
    wire _200;
    reg _5383;
    wire _5398;
    wire _5395;
    wire _5399;
    wire _5392;
    wire _5393;
    wire _5119;
    wire _5117;
    wire _5118;
    wire _5120;
    reg _5123;
    wire _5390;
    wire _5391;
    wire _5394;
    wire _5400;
    wire _201;
    wire _5403;
    wire _5401;
    wire _5404;
    wire [5:0] _5415;
    reg [5:0] _5418;
    wire [5:0] f_rx_rc;
    wire _4150;
    wire _4167;
    wire _204;
    wire _4168;
    wire _4153;
    wire _4151;
    wire _5425;
    wire _5421;
    wire _5419;
    wire _5420;
    wire _5422;
    wire _5426;
    wire f_rx_push;
    wire _4152;
    wire _4154;
    wire _5408;
    wire [5:0] _5414;
    wire [5:0] _5427;
    reg [5:0] _5430;
    wire [5:0] f_rx_used;
    wire _1007;
    wire _1003;
    wire [6:0] _5494;
    wire [7:0] _5495;
    wire [3:0] _5490;
    wire [7:0] _5491;
    wire [5:0] _5487;
    wire [7:0] _5488;
    wire [6:0] _5484;
    wire [7:0] _5485;
    wire [1:0] _4406;
    wire _4404;
    wire [1:0] _4407;
    reg [7:0] _5493;
    wire [7:0] _5496;
    wire _5482;
    wire _5481;
    wire _5480;
    wire _5479;
    wire _5478;
    wire _5477;
    wire _5476;
    wire _5475;
    wire [7:0] _5483;
    wire _5446;
    wire _5448;
    wire _5450;
    wire _207;
    reg f_tb_ok;
    wire _4931;
    wire [1:0] _4932;
    wire [3:0] _4933;
    wire [7:0] _4934;
    wire _5469;
    wire _5471;
    wire _5473;
    wire _208;
    reg f_tb_infl;
    wire [7:0] _5474;
    wire [7:0] _209;
    reg [7:0] f_tb_q;
    wire [7:0] _4935;
    wire [7:0] _4927;
    wire [7:0] _4936;
    reg [7:0] _5497;
    wire [7:0] _5498;
    wire [7:0] _210;
    reg [7:0] f_tx_sr;
    wire _999;
    wire [7:0] _212;
    wire [7:0] _5509;
    wire [7:0] _214;
    wire _216;
    wire [7:0] _5510;
    wire [7:0] _5507;
    wire [1:0] _5504;
    wire [1:0] _5502;
    wire [1:0] _5501;
    wire [1:0] _5500;
    wire [1:0] _5499;
    reg [1:0] _5503;
    wire [1:0] _5505;
    reg [7:0] _5511;
    wire [7:0] _5512;
    wire [7:0] _217;
    reg [7:0] _993;
    wire _995;
    wire f_tx_head_mark;
    wire _5520;
    wire _5519;
    wire _5521;
    wire _5523;
    wire _5516;
    wire _5514;
    wire _5517;
    wire _5518;
    wire _5524;
    wire _218;
    reg f_tx_last;
    wire _1303;
    wire _1302;
    wire _1304;
    wire _1305;
    wire _1306;
    wire [3:0] _1300;
    reg _1307;
    wire _1308;
    wire [15:0] _1295;
    wire _1297;
    wire [15:0] _1285;
    wire [15:0] _1284;
    wire _1282;
    wire _1283;
    wire [15:0] _1286;
    wire [16:0] _1287;
    wire [16:0] _1288;
    reg [16:0] _1291;
    wire _1292;
    wire _1293;
    wire [15:0] _1277;
    wire _1279;
    wire [16:0] _1270;
    wire [15:0] _1222;
    wire [15:0] _1221;
    wire _1219;
    wire _1220;
    wire [15:0] _1223;
    wire [16:0] _1224;
    wire [16:0] _1271;
    reg [16:0] _1274;
    wire [16:0] _1217;
    wire _1275;
    wire _1276;
    wire _1280;
    wire _1294;
    wire [15:0] _5554;
    wire _5547;
    wire [15:0] _5548;
    wire [15:0] _5544;
    wire _5540;
    wire _5541;
    wire _5542;
    wire [15:0] _5545;
    wire _5537;
    wire _5538;
    wire [15:0] _5549;
    wire _5532;
    wire _5533;
    wire [15:0] _5555;
    wire [15:0] _5557;
    wire [15:0] _219;
    reg [15:0] _627;
    wire _1599;
    wire [2:0] _1601;
    wire _1596;
    wire [2:0] _1598;
    wire _1602;
    wire [2:0] _1603;
    wire _1591;
    wire [2:0] _1593;
    wire _1588;
    wire [2:0] _1590;
    wire _1594;
    wire [2:0] _1595;
    wire _1604;
    wire [2:0] _1605;
    wire _1581;
    wire [2:0] _1583;
    wire _1578;
    wire [2:0] _1580;
    wire _1584;
    wire [2:0] _1585;
    wire _1573;
    wire [2:0] _1575;
    wire [7:0] _1568;
    wire [7:0] _1567;
    wire _1565;
    wire _1566;
    wire [7:0] _1569;
    wire _1570;
    wire [2:0] _1572;
    wire _1576;
    wire [2:0] _1577;
    wire _1586;
    wire [2:0] _1587;
    wire _1606;
    wire [2:0] _1607;
    reg [2:0] f_adjage3;
    wire _1418;
    wire [2:0] _1420;
    wire _1415;
    wire [2:0] _1417;
    wire _1421;
    wire [2:0] _1422;
    wire _1410;
    wire [2:0] _1412;
    wire _1407;
    wire [2:0] _1409;
    wire _1413;
    wire [2:0] _1414;
    wire _1423;
    wire [2:0] _1424;
    wire _1400;
    wire [2:0] _1402;
    wire _1397;
    wire [2:0] _1399;
    wire _1403;
    wire [2:0] _1404;
    wire _1392;
    wire [2:0] _1394;
    wire [7:0] _1387;
    wire _5560;
    wire [127:0] _5561;
    wire _5558;
    wire [127:0] _5562;
    wire [127:0] _220;
    reg [127:0] _573;
    wire [7:0] _1386;
    wire _1384;
    wire _1385;
    wire [7:0] _1388;
    wire _1389;
    wire [2:0] _1391;
    wire _1395;
    wire [2:0] _1396;
    wire _1405;
    wire [2:0] _1406;
    wire _1425;
    wire [2:0] _1426;
    reg [2:0] f_adjage2;
    wire _1261;
    wire [2:0] _1263;
    wire _1258;
    wire [2:0] _1260;
    wire _1264;
    wire [2:0] _1265;
    wire _1253;
    wire [2:0] _1255;
    wire _1250;
    wire [2:0] _1252;
    wire _1256;
    wire [2:0] _1257;
    wire _1266;
    wire [2:0] _1267;
    wire _1243;
    wire [2:0] _1245;
    wire _1240;
    wire [2:0] _1242;
    wire _1246;
    wire [2:0] _1247;
    wire _1235;
    wire [2:0] _1237;
    wire [7:0] _1230;
    wire _5565;
    wire [127:0] _5566;
    wire _5563;
    wire [127:0] _5567;
    wire [127:0] _221;
    reg [127:0] _576;
    wire [7:0] _1229;
    wire _1227;
    wire _1228;
    wire [7:0] _1231;
    wire _1232;
    wire [2:0] _1234;
    wire _1238;
    wire [2:0] _1239;
    wire _1248;
    wire [2:0] _1249;
    wire _1268;
    wire [2:0] _1269;
    reg [2:0] f_adjage1;
    wire [2:0] _941;
    wire [2:0] _938;
    wire [2:0] _935;
    wire _5569;
    wire [2:0] _5571;
    wire _5568;
    wire [2:0] _5572;
    wire [2:0] _222;
    reg [2:0] f_tage0;
    wire _930;
    wire _931;
    wire _925;
    wire _932;
    wire _933;
    wire [2:0] _936;
    wire _922;
    wire _923;
    wire _921;
    wire _924;
    wire [2:0] _939;
    wire _918;
    wire _917;
    wire _919;
    wire _920;
    wire [2:0] _942;
    wire _914;
    wire _915;
    wire [2:0] _943;
    wire _912;
    wire [2:0] _944;
    wire [2:0] _908;
    wire [2:0] _905;
    wire [2:0] _902;
    wire _5574;
    wire [2:0] _5576;
    wire _5573;
    wire [2:0] _5577;
    wire [2:0] _223;
    reg [2:0] f_tage1;
    wire _897;
    wire _898;
    wire _892;
    wire _899;
    wire _900;
    wire [2:0] _903;
    wire _889;
    wire _890;
    wire _888;
    wire _891;
    wire [2:0] _906;
    wire _885;
    wire _884;
    wire _886;
    wire _887;
    wire [2:0] _909;
    wire _881;
    wire _882;
    wire [2:0] _910;
    wire _879;
    wire [2:0] _911;
    wire _945;
    wire [2:0] _946;
    wire [2:0] _873;
    wire [2:0] _870;
    wire [2:0] _867;
    wire _5579;
    wire [2:0] _5581;
    wire _5578;
    wire [2:0] _5582;
    wire [2:0] _224;
    reg [2:0] f_tage2;
    wire _862;
    wire _863;
    wire _857;
    wire _864;
    wire _865;
    wire [2:0] _868;
    wire _854;
    wire _855;
    wire _853;
    wire _856;
    wire [2:0] _871;
    wire _850;
    wire _849;
    wire _851;
    wire _852;
    wire [2:0] _874;
    wire _846;
    wire _847;
    wire [2:0] _875;
    wire _844;
    wire [2:0] _876;
    wire [2:0] _840;
    wire [2:0] _837;
    wire [2:0] _834;
    wire _5584;
    wire [2:0] _5586;
    wire _5583;
    wire [2:0] _5587;
    wire [2:0] _225;
    reg [2:0] f_tage3;
    wire _829;
    wire _830;
    wire _824;
    wire _831;
    wire _832;
    wire [2:0] _835;
    wire _821;
    wire _822;
    wire _820;
    wire _823;
    wire [2:0] _838;
    wire _817;
    wire _816;
    wire _818;
    wire _819;
    wire [2:0] _841;
    wire _813;
    wire _814;
    wire [2:0] _842;
    wire _811;
    wire [2:0] _843;
    wire _877;
    wire [2:0] _878;
    wire _947;
    wire [2:0] _948;
    wire [2:0] _803;
    wire [2:0] _800;
    wire [2:0] _797;
    wire _5589;
    wire [2:0] _5591;
    wire _5588;
    wire [2:0] _5592;
    wire [2:0] _226;
    reg [2:0] f_tage4;
    wire _792;
    wire _793;
    wire _787;
    wire _794;
    wire _795;
    wire [2:0] _798;
    wire _784;
    wire _785;
    wire _783;
    wire _786;
    wire [2:0] _801;
    wire _780;
    wire _779;
    wire _781;
    wire _782;
    wire [2:0] _804;
    wire _776;
    wire _777;
    wire [2:0] _805;
    wire _774;
    wire [2:0] _806;
    wire [2:0] _770;
    wire [2:0] _767;
    wire [2:0] _764;
    wire _5594;
    wire [2:0] _5596;
    wire _5593;
    wire [2:0] _5597;
    wire [2:0] _227;
    reg [2:0] f_tage5;
    wire _759;
    wire _760;
    wire _754;
    wire _761;
    wire _762;
    wire [2:0] _765;
    wire _751;
    wire _752;
    wire _750;
    wire _753;
    wire [2:0] _768;
    wire _747;
    wire _746;
    wire _748;
    wire _749;
    wire [2:0] _771;
    wire _743;
    wire _744;
    wire [2:0] _772;
    wire _741;
    wire [2:0] _773;
    wire _807;
    wire [2:0] _808;
    wire [2:0] _735;
    wire [2:0] _732;
    wire [2:0] _729;
    wire _5599;
    wire [2:0] _5601;
    wire _5598;
    wire [2:0] _5602;
    wire [2:0] _228;
    reg [2:0] f_tage6;
    wire _724;
    wire _725;
    wire _719;
    wire _726;
    wire _727;
    wire [2:0] _730;
    wire _716;
    wire _717;
    wire _715;
    wire _718;
    wire [2:0] _733;
    wire _712;
    wire _711;
    wire _713;
    wire _714;
    wire [2:0] _736;
    wire _708;
    wire _709;
    wire [2:0] _737;
    wire _706;
    wire [2:0] _738;
    wire [2:0] _702;
    wire [2:0] _699;
    wire [2:0] _696;
    wire _5604;
    wire [2:0] _5606;
    wire _5603;
    wire [2:0] _5607;
    wire [2:0] _229;
    reg [2:0] f_tage7;
    wire _679;
    wire _680;
    wire _674;
    wire _681;
    wire _694;
    wire [2:0] _697;
    wire _671;
    wire _672;
    wire _670;
    wire _673;
    wire [2:0] _700;
    wire _667;
    wire _666;
    wire _668;
    wire _669;
    wire [2:0] _703;
    wire _653;
    wire _654;
    wire [2:0] _704;
    wire [7:0] _649;
    wire _7055;
    wire _7056;
    wire [7:0] _7054;
    reg [7:0] _7057[0:255];
    wire [7:0] _7058;
    reg [7:0] _7061;
    wire _7047;
    wire _7048;
    wire [7:0] _7046;
    reg [7:0] _7049[0:255];
    wire [7:0] _7050;
    reg [7:0] _7053;
    wire _7039;
    wire _7040;
    wire [7:0] _7038;
    reg [7:0] _7041[0:255];
    wire [7:0] _7042;
    reg [7:0] _7045;
    wire _7031;
    wire _7032;
    wire [7:0] _7030;
    reg [7:0] _7033[0:255];
    wire [7:0] _7034;
    reg [7:0] _7037;
    wire _7023;
    wire _7024;
    wire [7:0] _7022;
    reg [7:0] _7025[0:255];
    wire [7:0] _7026;
    reg [7:0] _7029;
    wire _7015;
    wire _7016;
    wire [7:0] _7014;
    reg [7:0] _7017[0:255];
    wire [7:0] _7018;
    reg [7:0] _7021;
    wire _7007;
    wire _7008;
    wire [7:0] _7006;
    reg [7:0] _7009[0:255];
    wire [7:0] _7010;
    reg [7:0] _7013;
    wire _6999;
    wire _7000;
    wire [7:0] _6998;
    reg [7:0] _7001[0:255];
    wire [7:0] _7002;
    reg [7:0] _7005;
    wire _6991;
    wire _6992;
    wire [7:0] _6990;
    reg [7:0] _6993[0:255];
    wire [7:0] _6994;
    reg [7:0] _6997;
    wire _6983;
    wire _6984;
    wire [7:0] _6982;
    reg [7:0] _6985[0:255];
    wire [7:0] _6986;
    reg [7:0] _6989;
    wire _6975;
    wire _6976;
    wire [7:0] _6974;
    reg [7:0] _6977[0:255];
    wire [7:0] _6978;
    reg [7:0] _6981;
    wire _6967;
    wire _6968;
    wire [7:0] _6966;
    reg [7:0] _6969[0:255];
    wire [7:0] _6970;
    reg [7:0] _6973;
    wire _6959;
    wire _6960;
    wire [7:0] _6958;
    reg [7:0] _6961[0:255];
    wire [7:0] _6962;
    reg [7:0] _6965;
    wire _6951;
    wire _6952;
    wire [7:0] _6950;
    reg [7:0] _6953[0:255];
    wire [7:0] _6954;
    reg [7:0] _6957;
    wire _6943;
    wire _6944;
    wire [7:0] _6942;
    reg [7:0] _6945[0:255];
    wire [7:0] _6946;
    reg [7:0] _6949;
    wire _6938;
    wire _6935;
    wire _6936;
    wire _6937;
    wire _6939;
    wire _6934;
    wire _6940;
    wire _6926;
    wire _6925;
    wire _6924;
    wire _6923;
    wire _6922;
    wire _6921;
    wire _6920;
    wire _6918;
    wire _6919;
    wire _6916;
    wire _6917;
    wire _6914;
    wire _6915;
    wire _6912;
    wire _6913;
    wire _6909;
    wire _6910;
    wire _6911;
    wire _6906;
    wire _6907;
    wire _6908;
    wire _6902;
    wire _6903;
    wire _6904;
    wire _6905;
    wire _6898;
    wire _6899;
    wire _6900;
    wire _6901;
    wire _6894;
    wire _6893;
    wire _6895;
    wire _6892;
    wire _6896;
    wire [3:0] _6889;
    wire [3:0] _6888;
    wire [3:0] _6890;
    wire _6891;
    wire _6897;
    wire [15:0] _6927;
    wire _6928;
    wire _6885;
    wire _6882;
    wire _6881;
    wire _6883;
    wire _6884;
    wire _6886;
    wire _6887;
    wire _6929;
    wire [7:0] _231;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _5614;
    wire [7:0] _233;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5621;
    wire [7:0] _235;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _5625;
    wire [7:0] _236;
    reg [7:0] f_tb_w;
    wire [7:0] _238;
    wire [7:0] _5633;
    wire [7:0] _239;
    reg [7:0] _5632;
    wire [7:0] _6872;
    wire [7:0] _6873;
    wire [7:0] _6874;
    wire [7:0] _6875;
    wire [15:0] _6876;
    wire [31:0] _6877;
    wire [63:0] _6878;
    wire [127:0] _6879;
    wire [7:0] _6880;
    reg [7:0] _6930[0:255];
    wire [1:0] _6869;
    wire [5:0] _241;
    wire [5:0] _5646;
    wire [5:0] _5645;
    wire [5:0] _5644;
    wire [5:0] _5643;
    reg [5:0] _5647;
    wire _5648;
    wire _5649;
    wire [5:0] _5650;
    wire [5:0] _243;
    wire [5:0] _5637;
    wire [5:0] _244;
    reg [5:0] _5636;
    wire _5640;
    wire [5:0] _5641;
    wire [5:0] _5642;
    wire [5:0] _5651;
    wire _5638;
    wire [5:0] _5652;
    wire [5:0] _5653;
    wire [5:0] _245;
    reg [5:0] _2833;
    wire [7:0] _6870;
    wire [12:0] _5656;
    wire [12:0] _5657;
    wire [12:0] _5655;
    wire [12:0] _5658;
    wire [12:0] _246;
    reg [12:0] f_sw_cnt;
    wire [7:0] _6867;
    wire [11:0] _248;
    wire [7:0] _6865;
    wire [11:0] _5905;
    wire [11:0] _5662;
    wire [11:0] _5663;
    wire [11:0] _249;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5906;
    wire [11:0] _5902;
    wire [11:0] _5667;
    wire [11:0] _5668;
    wire [11:0] _250;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5903;
    wire [11:0] _5672;
    wire [11:0] _251;
    reg [11:0] f_tb_wa;
    wire [11:0] _5900;
    wire _5628;
    wire [11:0] _253;
    wire [12:0] _3337;
    wire _3338;
    wire _3339;
    wire _255;
    wire _5676;
    wire _256;
    reg _5675;
    wire _5685;
    wire _5686;
    wire _257;
    reg _1942;
    wire _5679;
    wire _5677;
    wire _5678;
    wire _5680;
    wire f_pkt_gh;
    wire _5689;
    wire _5691;
    wire _5693;
    wire _258;
    reg f_pkt_host_v;
    wire _5694;
    wire _259;
    wire _3340;
    wire _3341;
    wire _5626;
    wire _261;
    wire _5627;
    wire _5629;
    wire [11:0] _5698;
    wire [11:0] _262;
    reg [11:0] _5697;
    wire _5462;
    wire _5463;
    wire f_tb_rd;
    wire _5700;
    wire _5702;
    wire _5457;
    wire [1:0] f_policy;
    wire _5455;
    wire _5458;
    wire _5459;
    wire _5451;
    wire _5452;
    wire _5453;
    wire _5460;
    wire _5461;
    wire _5704;
    wire _5705;
    wire _263;
    reg f_tb_rv;
    wire _5717;
    wire _1837;
    wire _1838;
    wire _1793;
    wire _1794;
    wire _1795;
    wire _1839;
    wire f_tb_wr;
    wire _1737;
    wire _1841;
    wire [3:0] _1720;
    wire _1721;
    wire _1722;
    wire [3:0] _1717;
    wire _1718;
    wire _1719;
    wire [3:0] _1714;
    wire _1715;
    wire _1716;
    wire [3:0] _1711;
    wire _1712;
    wire _1713;
    wire [3:0] _1708;
    wire _1709;
    wire _1710;
    wire [3:0] _1705;
    wire _1706;
    wire _1707;
    wire [3:0] _1702;
    wire [3:0] _265;
    wire _1703;
    wire _1704;
    wire [10:0] _1724;
    wire [10:0] _1700;
    wire [2:0] _5708;
    wire [10:0] _5709;
    wire [10:0] _5706;
    wire [10:0] _5707;
    wire [10:0] _5710;
    wire [10:0] _5712;
    wire [1:0] _5435;
    wire _5437;
    wire f_tb_addr;
    wire [1:0] _5431;
    wire _5433;
    wire f_tb_home;
    wire _5439;
    wire _5440;
    wire _5441;
    wire [10:0] _5713;
    wire [10:0] _5715;
    wire [10:0] _266;
    reg [10:0] f_tb_ptr;
    wire [10:0] _1725;
    wire [11:0] _1726;
    wire [7:0] _268;
    wire [11:0] _1698;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _1728;
    wire _1731;
    wire _1732;
    wire _270;
    wire _1695;
    wire _1696;
    wire _1733;
    wire f_tb_acc;
    wire _5719;
    wire _5721;
    wire _271;
    reg f_tb_wv;
    wire _5899;
    wire [11:0] _5901;
    wire [11:0] _5904;
    wire _1772;
    wire _1767;
    wire _6847;
    wire _6848;
    wire _6849;
    wire [1:0] _6852;
    wire _6840;
    wire _6841;
    wire _6842;
    wire _6843;
    wire [1:0] _6845;
    wire [2:0] _6826;
    wire [2:0] _6823;
    wire _6819;
    wire _6817;
    wire _6818;
    wire _6820;
    wire [2:0] _6824;
    wire _6815;
    wire [2:0] _6827;
    wire _6828;
    wire [2:0] _6809;
    wire _6805;
    wire _6803;
    wire _6804;
    wire _6806;
    wire [2:0] _6810;
    wire _6801;
    wire [2:0] _6812;
    wire _6813;
    wire _6829;
    wire _6830;
    wire _6831;
    wire _6797;
    wire _6795;
    wire _6798;
    wire [15:0] _6790;
    wire _6791;
    wire _6788;
    wire _6792;
    wire _6786;
    wire _6784;
    wire _6785;
    wire _6787;
    wire _6793;
    wire _6799;
    wire _6832;
    wire [1:0] _6834;
    wire [1:0] _6836;
    wire [1:0] _6780;
    wire _6774;
    wire [1:0] _6776;
    wire [1:0] _6778;
    wire [1:0] _6781;
    wire [1:0] _6783;
    wire _2135;
    wire _2132;
    wire [13:0] _2123;
    wire [15:0] _2124;
    wire [14:0] _2120;
    wire [15:0] _2121;
    wire [15:0] _2125;
    wire [14:0] _2117;
    wire [15:0] _2118;
    wire _2115;
    wire [15:0] _2126;
    reg [15:0] _2129;
    wire _2130;
    wire _2114;
    wire _2131;
    wire _2133;
    wire _2136;
    wire _6766;
    wire _6764;
    wire _6762;
    wire _6763;
    wire _6765;
    wire _6767;
    wire _6760;
    wire _6761;
    wire _6768;
    wire _6769;
    wire _2227;
    wire _2228;
    wire [2:0] _273;
    wire [2:0] _6751;
    wire [2:0] _6752;
    wire [2:0] _6747;
    wire _6743;
    wire _6741;
    wire _6742;
    wire _6744;
    wire [2:0] _6748;
    wire _6739;
    wire [2:0] _6753;
    wire [2:0] _6754;
    wire [2:0] _6733;
    wire [2:0] _6734;
    wire [2:0] _6729;
    wire _6725;
    wire _6723;
    wire _6724;
    wire _6726;
    wire [2:0] _6730;
    wire _6721;
    wire [2:0] _6735;
    wire [2:0] _6736;
    wire _2556;
    wire _6718;
    wire _6711;
    wire _274;
    wire _3250;
    wire [5:0] _6514;
    wire [5:0] _6512;
    wire [5:0] _6515;
    wire _2599;
    wire _4729;
    wire _4726;
    wire _276;
    wire _4727;
    wire _6508;
    wire _2721;
    wire _2722;
    wire _2715;
    wire [2:0] _2709;
    wire _2704;
    wire g_tx_bit;
    wire _2705;
    wire _2706;
    wire _2707;
    wire [2:0] _2710;
    wire _2712;
    wire _2713;
    wire _2675;
    wire _2674;
    wire _2676;
    wire _2714;
    wire _2716;
    reg _2719;
    wire _2666;
    wire _2667;
    wire _2664;
    wire [5:0] _2655;
    wire _2656;
    wire _2657;
    wire [9:0] _2651;
    wire _2653;
    wire _2654;
    wire _2658;
    wire _2635;
    wire _6496;
    wire _6497;
    wire _6498;
    wire [1:0] _6501;
    wire _6489;
    wire _6490;
    wire _6491;
    wire _6492;
    wire [1:0] _6494;
    wire [2:0] _6475;
    wire [2:0] _6472;
    wire _6468;
    wire _6466;
    wire _6467;
    wire _6469;
    wire [2:0] _6473;
    wire _6464;
    wire [2:0] _6476;
    wire _6477;
    wire [2:0] _6458;
    wire _6454;
    wire _6452;
    wire _6453;
    wire _6455;
    wire [2:0] _6459;
    wire _6450;
    wire [2:0] _6461;
    wire _6462;
    wire _6478;
    wire _6479;
    wire _6480;
    wire _6446;
    wire _6444;
    wire _6447;
    wire [15:0] _6439;
    wire _6440;
    wire _6437;
    wire _6441;
    wire _6435;
    wire _6433;
    wire _6434;
    wire _6436;
    wire _6442;
    wire _6448;
    wire _6481;
    wire [1:0] _6483;
    wire [1:0] _6485;
    wire [1:0] _6429;
    wire _6423;
    wire [1:0] _6425;
    wire [1:0] _6427;
    wire [1:0] _6430;
    wire _5752;
    wire _5753;
    wire _277;
    reg _5724;
    wire _5765;
    wire _5763;
    wire _5764;
    reg _5766;
    wire _5767;
    wire _5768;
    wire _5760;
    wire _5757;
    wire _5754;
    wire _5755;
    wire _5758;
    wire _5759;
    wire _5761;
    wire _5769;
    wire _5771;
    wire _5773;
    wire _5775;
    wire _5777;
    wire _278;
    reg f_lane1_out;
    wire _2449;
    wire _2450;
    wire _2402;
    wire _2399;
    wire [13:0] _2390;
    wire [15:0] _2391;
    wire [14:0] _2387;
    wire [15:0] _2388;
    wire [15:0] _2392;
    wire [14:0] _2384;
    wire [15:0] _2385;
    wire _2382;
    wire [15:0] _2393;
    reg [15:0] _2396;
    wire _2397;
    wire _2381;
    wire _2398;
    wire _2400;
    wire _2403;
    wire _6415;
    wire _6413;
    wire _6411;
    wire _6412;
    wire _6414;
    wire _6416;
    wire _6409;
    wire _6410;
    wire _6417;
    wire _6418;
    wire _2491;
    wire _2492;
    wire [2:0] _280;
    wire [2:0] _6400;
    wire [2:0] _6401;
    wire [2:0] _6396;
    wire _6392;
    wire _6390;
    wire _6391;
    wire _6393;
    wire [2:0] _6397;
    wire _6388;
    wire [2:0] _6402;
    wire [2:0] _6403;
    wire [2:0] _6382;
    wire [2:0] _6383;
    wire [2:0] _6378;
    wire _5780;
    wire _5778;
    wire _5779;
    wire _5781;
    wire _5783;
    wire _281;
    reg g_last;
    wire _2489;
    wire _2486;
    wire _2490;
    wire _5748;
    wire _5747;
    wire _5746;
    wire _5745;
    wire _5744;
    wire _5743;
    wire _5742;
    wire _5738;
    wire _5737;
    wire _5736;
    wire _5735;
    wire _5734;
    wire _5733;
    wire _5732;
    wire _5731;
    wire [7:0] _5739;
    wire [7:0] _5740;
    wire _5741;
    reg _5749;
    wire _283;
    wire [31:0] _285;
    wire [30:0] _5819;
    wire [31:0] _5821;
    wire _5812;
    wire _5813;
    wire [31:0] _5815;
    wire [30:0] _5809;
    wire [31:0] _5811;
    wire [31:0] _5816;
    wire [5:0] _5805;
    wire _5806;
    wire _5807;
    wire [9:0] _5800;
    wire _5802;
    wire _5803;
    wire _5799;
    wire _5804;
    wire _5808;
    wire [31:0] _5817;
    wire [31:0] _5818;
    wire [31:0] _5822;
    wire [31:0] _5823;
    wire [31:0] _5824;
    wire [31:0] _287;
    wire _5790;
    wire _5791;
    wire [31:0] _5793;
    wire [30:0] _5787;
    wire [31:0] _5789;
    wire [31:0] _5794;
    wire [30:0] _5784;
    wire [31:0] _5786;
    wire [31:0] _5795;
    wire [31:0] _5796;
    wire [31:0] _5797;
    wire [31:0] _5798;
    wire [31:0] _5825;
    wire [31:0] _5826;
    wire [31:0] _5828;
    wire [31:0] _288;
    reg [31:0] g_crc;
    wire _5183;
    wire _5184;
    wire _5750;
    wire _5751;
    wire _6374;
    wire _6372;
    wire _6373;
    wire _6375;
    wire [2:0] _6379;
    wire _6370;
    wire [2:0] _6384;
    wire [2:0] _6385;
    wire _2432;
    wire _2431;
    wire _2430;
    wire _2429;
    wire _2428;
    wire _2427;
    wire _2426;
    wire _4449;
    wire _4442;
    wire _5829;
    wire _4435;
    wire _4436;
    wire _4437;
    wire _5831;
    wire _289;
    reg g_ck_slot;
    wire _4440;
    wire _291;
    wire _4438;
    wire _4439;
    wire _4441;
    wire _4443;
    wire _4447;
    wire _4448;
    wire f_strobe1;
    wire _4471;
    wire _4464;
    wire _6093;
    wire _5862;
    wire _5863;
    wire _292;
    reg _5834;
    wire _6080;
    wire _6078;
    wire _6079;
    wire _5866;
    wire _5864;
    wire _5865;
    wire _5867;
    wire _5869;
    wire _293;
    reg g_last_0;
    wire _2225;
    wire _2222;
    wire _2226;
    wire _5858;
    wire _5857;
    wire _5856;
    wire _5855;
    wire _5854;
    wire _5853;
    wire _5852;
    wire _5848;
    wire _5847;
    wire _5846;
    wire _5845;
    wire _5844;
    wire _5843;
    wire _5842;
    wire _5878;
    wire _5880;
    wire _5882;
    wire _294;
    reg _1771;
    wire [7:0] _5886;
    wire [7:0] _295;
    reg [7:0] _5885;
    wire [7:0] _296;
    wire _4921;
    wire _4922;
    wire [8:0] _4919;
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
    wire _4783;
    wire _4784;
    reg [8:0] _4785;
    wire _4777;
    wire _4778;
    reg [8:0] _4779;
    wire _4771;
    wire _4772;
    reg [8:0] _4773;
    wire _4765;
    wire _4766;
    reg [8:0] _4767;
    wire _4759;
    wire _4760;
    reg [8:0] _4761;
    wire _4753;
    wire _4754;
    reg [8:0] _4755;
    wire _4747;
    wire _4748;
    reg [8:0] _4749;
    wire _4741;
    wire _4742;
    reg [8:0] _4743;
    wire [4:0] _5888;
    wire [4:0] _5889;
    wire [4:0] _297;
    reg [4:0] _4733;
    wire _4735;
    wire _4736;
    wire _5896;
    wire [7:0] _5897;
    wire [7:0] _5895;
    wire [7:0] _5898;
    wire [7:0] _298;
    reg [7:0] _5894;
    wire [6:0] _5919;
    wire [7:0] _5920;
    wire [6:0] _5917;
    wire [7:0] _5918;
    wire _300;
    wire [7:0] _5921;
    wire [7:0] _5922;
    wire [7:0] _5923;
    wire [7:0] _5924;
    wire [7:0] _5925;
    wire [7:0] _1964;
    wire [7:0] _1963;
    wire [7:0] _1962;
    wire [7:0] _1961;
    wire [7:0] _1960;
    wire [7:0] _1959;
    wire [7:0] _1958;
    wire [7:0] _1957;
    wire [7:0] _1956;
    wire [7:0] _1955;
    wire [7:0] _1954;
    wire [7:0] _1953;
    wire [7:0] _1952;
    wire [7:0] _1951;
    wire [7:0] _1950;
    wire [7:0] _1949;
    wire [3:0] _5908;
    wire [3:0] _301;
    reg [3:0] _1948;
    reg [7:0] _1965;
    wire [7:0] _5912;
    wire [7:0] _302;
    reg [7:0] _5911;
    wire [7:0] _303;
    wire _5725;
    wire _5726;
    wire [7:0] _5727;
    wire [7:0] _5729;
    wire [7:0] _5730;
    wire [7:0] _5913;
    wire [7:0] _5914;
    wire [7:0] _5915;
    wire [7:0] _5916;
    wire [7:0] _5926;
    wire [7:0] _304;
    reg [7:0] g_byte;
    wire [7:0] _6001;
    wire [7:0] _5934;
    wire [7:0] _5932;
    wire [7:0] _5935;
    wire [7:0] _5936;
    wire [7:0] _305;
    reg [7:0] _5931;
    wire _4709;
    wire [7:0] _4711;
    wire _4707;
    wire [7:0] _4708;
    wire [7:0] _4712;
    wire [1:0] _4702;
    wire [7:0] _4704;
    wire [1:0] _4700;
    wire [7:0] _4701;
    wire [7:0] _4705;
    wire [2:0] _4695;
    wire [7:0] _4697;
    wire [2:0] _4693;
    wire [7:0] _4694;
    wire [7:0] _4698;
    wire [3:0] _4688;
    wire [7:0] _4690;
    wire [3:0] _4686;
    wire [7:0] _4687;
    wire [7:0] _4691;
    wire [4:0] _4681;
    wire [7:0] _4683;
    wire [4:0] _4679;
    wire [7:0] _4680;
    wire [7:0] _4684;
    wire [5:0] _4674;
    wire [7:0] _4676;
    wire [5:0] _4672;
    wire [7:0] _4673;
    wire [7:0] _4677;
    wire [6:0] _4667;
    wire [7:0] _4669;
    wire [6:0] _4665;
    wire [7:0] _4666;
    wire [7:0] _4670;
    wire _5940;
    wire _5942;
    wire _5938;
    wire _5944;
    wire _5945;
    wire _306;
    reg f_rx_msb;
    wire [7:0] _4663;
    wire [2:0] _4658;
    wire [2:0] _4659;
    reg [7:0] _4713;
    wire [3:0] _5963;
    wire [3:0] _5962;
    wire [7:0] _5964;
    wire [1:0] _5960;
    wire [5:0] _5959;
    wire [7:0] _5961;
    wire _5957;
    wire [6:0] _5956;
    wire [7:0] _5958;
    reg [7:0] _5965;
    wire [3:0] _5953;
    wire [3:0] _5952;
    wire [7:0] _5954;
    wire [5:0] _5950;
    wire [1:0] _5949;
    wire [7:0] _5951;
    wire [6:0] _5947;
    reg [7:0] _5368;
    wire [3:0] _5351;
    wire [7:0] _5352;
    wire [5:0] _5347;
    wire [7:0] _5348;
    wire [6:0] _5343;
    wire [7:0] _5344;
    wire _308;
    wire [1:0] _5338;
    wire [3:0] _5339;
    wire [7:0] _5340;
    wire [7:0] _5341;
    wire _5337;
    wire [7:0] _5345;
    wire _5336;
    wire [7:0] _5349;
    wire _5335;
    wire [7:0] _5353;
    wire [7:0] _5369;
    wire _5946;
    wire [7:0] _5948;
    reg [7:0] _5955;
    reg [7:0] _5966;
    wire [7:0] _5967;
    wire [7:0] _309;
    reg [7:0] f_rx_sr;
    wire [7:0] _4714;
    reg [7:0] f_eng_d;
    wire _5933;
    wire _5996;
    wire _5927;
    wire _5928;
    wire _5994;
    wire [3:0] _5983;
    wire [1:0] _5361;
    wire [4:0] _311;
    wire [2:0] _5358;
    wire [2:0] _5334;
    wire _5359;
    wire [1:0] _5362;
    wire [4:0] _5332;
    wire [4:0] _5331;
    wire [4:0] _5330;
    wire [4:0] _5329;
    wire [4:0] _5328;
    wire [4:0] _5327;
    wire [4:0] _5326;
    wire [39:0] _313;
    wire [4:0] _5325;
    reg [4:0] _5333;
    wire [1:0] _5354;
    wire _5356;
    wire _5357;
    wire [1:0] _5363;
    reg [4:0] _5980;
    wire [4:0] _5975;
    wire [4:0] _5981;
    wire _5982;
    wire [3:0] _5985;
    wire _5971;
    wire [3:0] _5973;
    wire _5969;
    wire [3:0] _5986;
    wire _5968;
    wire [3:0] _5987;
    wire [3:0] _5988;
    wire [3:0] _314;
    reg [3:0] f_rx_n;
    wire _2779;
    wire _2780;
    wire _2772;
    wire _2771;
    wire f_partial;
    wire _2774;
    wire _2781;
    wire _1532;
    wire _1524;
    wire _1525;
    wire _1533;
    wire f_tb_store;
    wire _2769;
    wire [1:0] f_a_rx_op;
    wire _2767;
    wire _2768;
    wire _2770;
    wire _2782;
    reg f_eng_push;
    wire _2791;
    wire _2788;
    wire _2789;
    wire _2787;
    wire _2790;
    wire _2792;
    wire _5997;
    wire _316;
    reg _5991;
    wire _317;
    wire _5992;
    wire _318;
    wire _5999;
    wire _319;
    reg f_eng_wait;
    wire [7:0] _6000;
    wire [7:0] _6002;
    wire [7:0] _6003;
    wire [7:0] _320;
    wire [7:0] _321;
    wire [8:0] _4722;
    wire [7:0] _323;
    wire _325;
    wire [8:0] _4721;
    wire [8:0] _4723;
    reg [8:0] _4737;
    wire [4:0] _6008;
    wire _6005;
    wire _3283;
    wire _3284;
    wire _3285;
    wire _3286;
    wire _3276;
    wire _3277;
    wire _3278;
    wire _3279;
    wire _3287;
    wire _1880;
    wire _1878;
    wire _1881;
    wire [2:0] _1522;
    wire [2:0] _1521;
    wire [2:0] _1520;
    wire [2:0] _1519;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _1868;
    wire _1870;
    wire _1866;
    wire [1:0] _1529;
    wire [1:0] _1528;
    wire [1:0] _1527;
    wire [1:0] _1526;
    reg [1:0] f_w_rx_op;
    wire _1859;
    wire _327;
    wire _1857;
    wire _1860;
    wire _1867;
    wire _1871;
    wire f_tb_load;
    wire _3239;
    wire _3236;
    wire [1:0] _3231;
    wire [1:0] _1875;
    wire [1:0] _1874;
    wire [1:0] _1873;
    wire [1:0] _1872;
    reg [1:0] _1876;
    wire [1:0] f_a_tx_op;
    wire _3234;
    wire _3237;
    wire _3238;
    wire _3240;
    wire _6004;
    wire _328;
    wire _6006;
    wire [4:0] _6009;
    wire [4:0] _329;
    reg [4:0] _4720;
    reg [8:0] _4924;
    wire [7:0] _4925;
    wire _5835;
    wire _5836;
    wire [7:0] _5837;
    wire [7:0] _5839;
    wire [6:0] _6016;
    wire [7:0] _6017;
    wire [6:0] _6014;
    wire [7:0] _6015;
    wire [7:0] _6018;
    wire [7:0] _6019;
    wire [7:0] _6020;
    wire [7:0] _6021;
    wire [7:0] _6022;
    wire [7:0] _6010;
    wire [7:0] _6011;
    wire [7:0] _6012;
    wire [7:0] _6013;
    wire [7:0] _6023;
    wire [7:0] _330;
    reg [7:0] g_byte_0;
    wire [7:0] _5840;
    wire _5841;
    wire [7:0] _5849;
    wire _332;
    wire [7:0] _5850;
    wire _5851;
    reg _5859;
    wire _334;
    wire [31:0] _336;
    wire [30:0] _6059;
    wire [31:0] _6061;
    wire _6052;
    wire _6053;
    wire [31:0] _6055;
    wire [30:0] _6049;
    wire [31:0] _6051;
    wire [31:0] _6056;
    wire [5:0] _6045;
    wire _6046;
    wire _6047;
    wire [9:0] _6040;
    wire _6042;
    wire _6043;
    wire _6039;
    wire _6044;
    wire _6048;
    wire [31:0] _6057;
    wire [31:0] _6058;
    wire [31:0] _6062;
    wire [31:0] _6063;
    wire [31:0] _6064;
    wire [31:0] _338;
    wire _6030;
    wire _6031;
    wire [31:0] _6033;
    wire [30:0] _6027;
    wire [31:0] _6029;
    wire [31:0] _6034;
    wire [30:0] _6024;
    wire [31:0] _6026;
    wire [31:0] _6035;
    wire [31:0] _6036;
    wire [31:0] _6037;
    wire [31:0] _6038;
    wire [31:0] _6065;
    wire [31:0] _6066;
    wire [31:0] _6068;
    wire [31:0] _339;
    reg [31:0] g_crc_0;
    wire _5265;
    wire _5266;
    wire _5860;
    wire _5861;
    reg _6081;
    wire _6082;
    wire _6083;
    wire _2168;
    wire _2167;
    wire _2166;
    wire _2165;
    wire _2164;
    wire _2163;
    wire _2162;
    wire _2161;
    wire [2:0] _341;
    reg f_samp0;
    wire _2155;
    wire _2156;
    reg _2152;
    wire _2153;
    wire _2145;
    wire _2144;
    wire _2143;
    wire _2142;
    wire _2141;
    wire _2140;
    wire _2139;
    wire _2138;
    wire [2:0] _343;
    reg _2146;
    reg _2149;
    wire _2154;
    wire _345;
    wire _2157;
    wire _2170;
    wire _2563;
    wire _2560;
    wire _2559;
    wire _2561;
    wire _2564;
    wire _2565;
    wire _2558;
    wire _2566;
    wire _2567;
    wire _6075;
    wire _6072;
    wire _6069;
    wire _6070;
    wire _6073;
    wire _6074;
    wire _6076;
    wire _6084;
    wire _6086;
    wire _6088;
    wire _6090;
    wire _6092;
    wire _346;
    reg f_lane0_out;
    wire _2185;
    wire _2186;
    wire _2179;
    wire _2180;
    wire _2176;
    wire _348;
    wire _2173;
    wire _2174;
    wire _2175;
    wire _2177;
    wire _2181;
    wire _2182;
    wire _2187;
    wire _4457;
    wire _4458;
    wire _4459;
    wire _6095;
    wire _349;
    reg g_ck_slot_0;
    wire _4462;
    wire _351;
    wire _4460;
    wire _4461;
    wire _4463;
    wire _4465;
    wire _4469;
    wire _4470;
    wire f_strobe0;
    wire _6096;
    wire _352;
    wire [6:0] _6110;
    wire [7:0] _6111;
    wire _6105;
    wire _6106;
    wire _6107;
    wire _6101;
    wire _6102;
    wire _6103;
    wire _6108;
    wire _6098;
    wire _6099;
    wire _6109;
    wire _353;
    wire [7:0] _6113;
    wire [7:0] _354;
    reg [7:0] f_strobes;
    wire _2425;
    wire [2:0] _356;
    reg f_samp1;
    wire _2422;
    wire _2423;
    reg _2419;
    wire _2420;
    wire _2412;
    wire _2411;
    wire _2410;
    wire _2409;
    wire _2408;
    wire _2407;
    wire _2406;
    wire _2405;
    wire [2:0] _358;
    reg _2413;
    reg _2416;
    wire _2421;
    wire _360;
    wire _2424;
    wire _2434;
    wire _2689;
    wire _2686;
    wire _2685;
    wire _2687;
    wire _2690;
    wire _2691;
    wire _2684;
    wire _2692;
    wire _2693;
    wire _2682;
    wire _6367;
    wire _1828;
    wire _1829;
    wire [12:0] _1823;
    wire [11:0] _362;
    wire [12:0] _1822;
    wire [12:0] f_pkt_addr1;
    wire _1825;
    wire _1826;
    wire [11:0] _364;
    wire [11:0] _6126;
    wire [11:0] _6127;
    wire [11:0] _6124;
    wire _6122;
    wire [11:0] _6125;
    wire _1832;
    wire _1836;
    wire f_pkt_wr1;
    wire _6115;
    wire _6117;
    wire _6119;
    wire _365;
    reg f_pkt_wv1;
    wire _3394;
    wire _3401;
    wire _3392;
    wire f_pkt_push1;
    wire _3402;
    wire f_pkt_acc1;
    wire [11:0] _6128;
    wire [11:0] _6130;
    wire [11:0] _366;
    reg [11:0] _1820;
    wire _1821;
    wire _1827;
    wire _1830;
    wire _1816;
    wire _1811;
    wire _1806;
    wire _6138;
    wire _6140;
    wire _367;
    reg _1800;
    wire _1796;
    wire _1797;
    wire _1801;
    wire _1807;
    wire _1812;
    wire _1817;
    wire f_pkt_tx_req1;
    wire _3398;
    wire _6159;
    wire [6:0] _552;
    wire _6144;
    wire [6:0] _369;
    wire _6142;
    wire _6145;
    wire [6:0] _6147;
    wire [6:0] _6148;
    wire [6:0] _370;
    reg [6:0] _554;
    wire [12:0] _1730;
    wire _1784;
    wire _1785;
    wire [12:0] _1779;
    wire [11:0] _372;
    wire [12:0] _1778;
    wire [12:0] f_pkt_addr0;
    wire _1781;
    wire _1782;
    wire [11:0] _374;
    wire [11:0] _6154;
    wire [11:0] _6151;
    wire _6149;
    wire [11:0] _6152;
    wire [11:0] _6155;
    wire [11:0] _6157;
    wire [11:0] _375;
    reg [11:0] _1776;
    wire _1777;
    wire _1783;
    wire _1786;
    wire f_pkt_wr0;
    wire _3408;
    wire _3412;
    wire _3406;
    wire f_pkt_push0;
    wire _3413;
    wire f_pkt_acc0;
    wire _6161;
    wire _377;
    wire f_spec_we;
    wire _6163;
    wire _378;
    reg f_pkt_wv0;
    wire _1788;
    wire _1792;
    wire _3395;
    wire _3396;
    wire _3397;
    wire f_pkt_g1;
    wire _6164;
    wire _6166;
    wire _6168;
    wire _379;
    reg _1815;
    wire _6360;
    wire _380;
    wire _3261;
    wire _3259;
    wire _3260;
    wire _3262;
    wire _3281;
    wire [2:0] _6176;
    wire [2:0] _6177;
    wire [2:0] _6178;
    wire [2:0] _6179;
    wire [2:0] _6180;
    wire [2:0] _6170;
    wire [2:0] _6171;
    wire [2:0] _6172;
    wire [2:0] _6173;
    wire [2:0] _6174;
    wire [2:0] _6181;
    wire [2:0] _6183;
    wire [2:0] _381;
    reg [2:0] g_bitpos;
    wire _3256;
    wire [7:0] _6199;
    wire [7:0] _6200;
    wire [7:0] _382;
    reg [7:0] g_lim;
    wire [15:0] _2647;
    wire [15:0] _384;
    wire [3:0] _6191;
    wire [3:0] _386;
    wire _6192;
    wire [3:0] _6193;
    wire [7:0] _6195;
    wire [5:0] _388;
    wire [7:0] _6189;
    wire [7:0] _6196;
    wire [15:0] _6197;
    wire _6198;
    wire _6221;
    wire [5:0] _390;
    wire [5:0] _6207;
    wire _6208;
    wire [9:0] _6203;
    wire _6205;
    wire _6201;
    wire _392;
    wire _6202;
    wire _6206;
    wire _6209;
    wire _6211;
    wire _6212;
    wire _6213;
    wire _6214;
    wire _6215;
    wire _6217;
    wire _6219;
    wire _393;
    reg g_len_cap;
    wire _6222;
    wire _6224;
    wire _394;
    reg g_len_known;
    wire [15:0] _2648;
    wire [15:0] _6349;
    wire [15:0] _6350;
    wire [15:0] _6351;
    wire [15:0] _6352;
    wire [15:0] _6343;
    wire [15:0] _6344;
    wire [15:0] _6345;
    wire [5:0] _396;
    wire [5:0] _6334;
    wire _5177;
    wire _398;
    wire _6323;
    wire [15:0] _400;
    wire [15:0] _402;
    wire _6226;
    wire _6227;
    wire _6228;
    wire _6230;
    wire _403;
    reg g_prev;
    wire _2483;
    wire _6232;
    wire _6233;
    wire _404;
    reg _2479;
    wire _2475;
    wire _2353;
    wire [17:0] _2348;
    wire [18:0] _2344;
    wire [18:0] _2342;
    reg [18:0] _2345;
    wire _2346;
    wire _2347;
    wire [18:0] _2349;
    wire [17:0] _2340;
    wire _2338;
    wire _2339;
    wire [18:0] _2341;
    wire _2350;
    wire [17:0] _2335;
    wire _2330;
    wire _2329;
    wire _2331;
    wire [16:0] _2325;
    wire _2318;
    wire [1:0] _2319;
    wire [3:0] _2320;
    wire [7:0] _2321;
    wire [15:0] _2322;
    wire [16:0] _2323;
    wire [16:0] _2316;
    wire [16:0] _2324;
    wire _2309;
    wire _6302;
    wire _6299;
    wire _6300;
    wire _6301;
    wire _2376;
    wire _2377;
    wire [15:0] _2315;
    wire [15:0] _6284;
    wire [15:0] _6285;
    wire [15:0] _6286;
    wire [15:0] _6288;
    wire [15:0] _6289;
    wire [15:0] _6291;
    wire _6267;
    wire [16:0] _6259;
    reg [16:0] _6262;
    wire [16:0] _6254;
    wire [16:0] _6253;
    wire [16:0] _6255;
    reg [16:0] _6258;
    wire [7:0] _406;
    wire [8:0] _6271;
    wire [7:0] _6273;
    wire [7:0] _6274;
    wire [7:0] _6275;
    wire [7:0] _6277;
    wire [7:0] _407;
    reg [7:0] _6242;
    wire [8:0] _6270;
    wire [8:0] _6272;
    wire _6278;
    wire _6279;
    wire _6280;
    wire _6282;
    wire _408;
    reg g_extra;
    wire [16:0] _6263;
    wire [16:0] _6249;
    wire _6264;
    wire _2379;
    wire _2380;
    wire _6247;
    wire _2373;
    wire _2372;
    wire _2374;
    wire _6246;
    wire _6248;
    wire _6265;
    wire _2273;
    wire _2274;
    wire _2275;
    wire _6268;
    wire _6244;
    wire _6243;
    wire _6245;
    wire _6269;
    wire [15:0] _6293;
    wire _6238;
    wire _6235;
    wire _6234;
    wire _6236;
    wire _6237;
    wire _6239;
    wire [15:0] _6294;
    wire [15:0] _6296;
    wire [15:0] _409;
    reg [15:0] g_ph;
    wire _2375;
    wire _2303;
    wire _2302;
    wire _2301;
    wire _2300;
    wire _2299;
    wire _2298;
    wire _2297;
    wire _2296;
    reg _2304;
    reg _2307;
    wire _2308;
    wire _2327;
    wire _2328;
    wire _2378;
    wire [17:0] _2369;
    wire _2367;
    wire _2368;
    wire [18:0] _2370;
    wire [17:0] _2365;
    wire [14:0] _2356;
    wire [15:0] _2357;
    reg [15:0] _2360;
    wire [18:0] _2362;
    wire _2363;
    wire _2364;
    wire [18:0] _2366;
    wire _2371;
    wire _6297;
    wire _6298;
    wire _6303;
    wire _6304;
    wire _6306;
    wire _410;
    reg g_hoff;
    wire _2310;
    wire [16:0] _2326;
    wire [18:0] _2332;
    wire _2333;
    wire _2334;
    wire [18:0] _2336;
    wire [17:0] _2291;
    wire [18:0] _2284;
    wire [15:0] _412;
    wire [14:0] _2280;
    wire [18:0] _2282;
    wire [18:0] _2285;
    reg [18:0] _2288;
    wire _2289;
    wire _2290;
    wire [18:0] _2292;
    wire _2337;
    wire _2351;
    wire _1073;
    wire _2277;
    wire _2276;
    wire _2278;
    wire _2352;
    wire _2354;
    wire _6231;
    wire _6308;
    wire _6310;
    wire _6312;
    wire _413;
    reg _2473;
    wire _2469;
    wire _2470;
    wire _2474;
    wire _2476;
    wire _2480;
    wire _2468;
    wire _2484;
    wire [15:0] _6313;
    wire [15:0] _6314;
    wire [15:0] _6315;
    wire [15:0] _6317;
    wire [15:0] _414;
    reg [15:0] g_sr;
    wire [14:0] _5152;
    wire [15:0] _5153;
    wire [15:0] _5154;
    wire [15:0] _5155;
    wire _5157;
    wire _416;
    wire _5147;
    wire _5148;
    wire _5158;
    wire _6319;
    wire _6320;
    wire _6321;
    wire _6322;
    wire _6324;
    wire _417;
    reg g_hunt;
    wire _5175;
    wire _5174;
    wire _5176;
    wire _5178;
    wire _5179;
    wire [5:0] _6335;
    wire _2630;
    wire [5:0] _6336;
    wire [5:0] _6337;
    wire [5:0] _6328;
    wire [5:0] _6329;
    wire [5:0] _6330;
    wire [5:0] _6331;
    wire [5:0] _6332;
    wire [5:0] _6338;
    wire [5:0] _6339;
    wire [5:0] _6341;
    wire [5:0] _418;
    reg [5:0] g_left;
    wire _2700;
    wire _2701;
    wire _2695;
    wire _2702;
    wire [15:0] _6346;
    wire [15:0] _6347;
    wire [15:0] _6353;
    wire [15:0] _6355;
    wire [15:0] _419;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3253;
    wire _3254;
    wire _3257;
    wire _3280;
    wire _3282;
    wire _6356;
    wire _6357;
    wire _6358;
    wire _6362;
    wire _6121;
    wire _6364;
    wire _6134;
    wire _6132;
    wire _6135;
    wire _6136;
    wire _6366;
    wire _420;
    reg _1810;
    wire _6368;
    wire _421;
    wire _2677;
    wire _423;
    wire _2678;
    wire _1803;
    wire _2679;
    wire _2680;
    wire _2681;
    wire _2683;
    wire _2694;
    wire [2:0] _6386;
    wire [2:0] _6404;
    wire [2:0] _6406;
    wire [2:0] _424;
    reg [2:0] g_run;
    wire _2465;
    wire [1:0] _426;
    wire _2460;
    wire _2461;
    wire _2466;
    wire _2493;
    wire _6419;
    wire _6408;
    wire _6420;
    wire _6422;
    wire _427;
    reg g_slip;
    wire _2265;
    wire _2262;
    reg _2259;
    wire _2252;
    wire _2251;
    wire _2250;
    wire _2249;
    wire _2248;
    wire _2247;
    wire _2246;
    wire _2245;
    wire [2:0] _429;
    reg _2253;
    reg _2256;
    wire _2260;
    wire _2261;
    wire _2263;
    wire _2266;
    wire _2267;
    wire _2271;
    wire _2272;
    wire _2404;
    wire _431;
    wire _2243;
    wire _2244;
    wire _2435;
    wire [1:0] _433;
    wire _2443;
    wire _2444;
    wire _435;
    wire _2440;
    wire _437;
    wire _439;
    wire _2437;
    wire _2438;
    wire _2439;
    wire _2441;
    wire _2445;
    wire _2446;
    wire _2451;
    wire [1:0] _6432;
    wire [1:0] _6486;
    wire _2673;
    wire [1:0] _6488;
    wire _6326;
    wire [1:0] _6495;
    wire _2241;
    wire [1:0] _6502;
    wire _2238;
    wire _2239;
    wire [1:0] _6504;
    wire [1:0] _440;
    reg [1:0] g_mode;
    wire _1805;
    wire _2242;
    wire _2436;
    wire _2631;
    wire _2636;
    wire _2650;
    wire _2659;
    wire g_rx_push;
    wire _2668;
    reg g_push_r;
    wire _2720;
    wire _2723;
    wire _5890;
    wire _5891;
    wire _6506;
    wire _6509;
    wire _441;
    reg _2629;
    wire _2726;
    wire _2725;
    wire _2727;
    wire _2595;
    wire _2596;
    wire _2589;
    wire [2:0] _2583;
    wire _2578;
    wire g_tx_bit_0;
    wire _2579;
    wire _2580;
    wire _2581;
    wire [2:0] _2584;
    wire _2586;
    wire _2587;
    wire _2549;
    wire _2548;
    wire _2550;
    wire _2588;
    wire _2590;
    reg _2593;
    wire _2540;
    wire _2541;
    wire _2538;
    wire g_rx_push_0;
    wire _2542;
    reg g_push_r_0;
    wire _2594;
    wire _2597;
    wire _5423;
    wire _443;
    wire _5424;
    wire _444;
    wire _4728;
    wire _4730;
    wire _6510;
    wire [5:0] _6516;
    reg [5:0] _6519;
    wire [5:0] _445;
    wire f_tx_empty;
    wire _3248;
    wire _3249;
    wire _3251;
    wire _3274;
    wire [2:0] _6527;
    wire [5:0] _2529;
    wire _2530;
    wire _2531;
    wire [9:0] _2525;
    wire _2527;
    wire _2528;
    wire _2532;
    wire _2533;
    wire [2:0] _6528;
    wire [2:0] _6529;
    wire [2:0] _6530;
    wire [2:0] _6531;
    wire [2:0] _6521;
    wire [2:0] _6522;
    wire [2:0] _6523;
    wire [2:0] _6524;
    wire [2:0] _6525;
    wire [2:0] _6532;
    wire [2:0] _6534;
    wire [2:0] _446;
    reg [2:0] g_bitpos_0;
    wire _3245;
    wire [7:0] _6550;
    wire [7:0] _6551;
    wire [7:0] _447;
    reg [7:0] g_lim_0;
    wire [15:0] _2521;
    wire [15:0] _449;
    wire [3:0] _6542;
    wire [3:0] _451;
    wire _6543;
    wire [3:0] _6544;
    wire [7:0] _6546;
    wire [5:0] _453;
    wire [7:0] _6540;
    wire [7:0] _6547;
    wire [15:0] _6548;
    wire _6549;
    wire _6572;
    wire [5:0] _455;
    wire [5:0] _6558;
    wire _6559;
    wire [9:0] _6554;
    wire _6556;
    wire _6552;
    wire _457;
    wire _6553;
    wire _6557;
    wire _6560;
    wire _6562;
    wire _6563;
    wire _6564;
    wire _6565;
    wire _6566;
    wire _6568;
    wire _6570;
    wire _458;
    reg g_len_cap_0;
    wire _6573;
    wire _6575;
    wire _459;
    reg g_len_known_0;
    wire [15:0] _2522;
    wire [15:0] _6700;
    wire _2509;
    wire _2505;
    wire _2510;
    wire _2524;
    wire [15:0] _6701;
    wire [15:0] _6702;
    wire [15:0] _6703;
    wire [15:0] _6694;
    wire [15:0] _6695;
    wire [15:0] _6696;
    wire [5:0] _461;
    wire [5:0] _6685;
    wire _5259;
    wire _463;
    wire _6674;
    wire [15:0] _465;
    wire [15:0] _467;
    wire _6577;
    wire _6578;
    wire _6579;
    wire _6581;
    wire _468;
    reg g_prev_0;
    wire _2219;
    wire _6583;
    wire _6584;
    wire _469;
    reg _2215;
    wire _2211;
    wire _2086;
    wire [17:0] _2081;
    wire [18:0] _2075;
    reg [18:0] _2078;
    wire _2079;
    wire _2080;
    wire [18:0] _2082;
    wire [17:0] _2073;
    wire _2071;
    wire _2072;
    wire [18:0] _2074;
    wire _2083;
    wire [17:0] _2068;
    wire _2063;
    wire _2062;
    wire _2064;
    wire [16:0] _2058;
    wire _2051;
    wire [1:0] _2052;
    wire [3:0] _2053;
    wire [7:0] _2054;
    wire [15:0] _2055;
    wire [16:0] _2056;
    wire [16:0] _2049;
    wire [16:0] _2057;
    wire _2042;
    wire _6653;
    wire _6650;
    wire _6651;
    wire _6652;
    wire _2109;
    wire _2110;
    wire [15:0] _2048;
    wire [15:0] _6635;
    wire [15:0] _6636;
    wire [15:0] _6637;
    wire [15:0] _6639;
    wire [15:0] _6640;
    wire [15:0] _6642;
    wire _6618;
    wire [16:0] _6610;
    reg [16:0] _6613;
    wire [16:0] _6604;
    wire [16:0] _6606;
    reg [16:0] _6609;
    wire [7:0] _471;
    wire [8:0] _6622;
    wire [7:0] _6624;
    wire [7:0] _6625;
    wire [7:0] _6626;
    wire [7:0] _6628;
    wire [7:0] _472;
    reg [7:0] _6593;
    wire [8:0] _6621;
    wire [8:0] _6623;
    wire _6629;
    wire _6630;
    wire _6631;
    wire _6633;
    wire _473;
    reg g_extra_0;
    wire [16:0] _6614;
    wire [16:0] _6600;
    wire _6615;
    wire _2112;
    wire _2113;
    wire _6598;
    wire _2106;
    wire _2105;
    wire _2107;
    wire _6597;
    wire _6599;
    wire _6616;
    wire _2003;
    wire _2004;
    wire _2005;
    wire _6619;
    wire _6595;
    wire _6594;
    wire _6596;
    wire _6620;
    wire [15:0] _6644;
    wire _6589;
    wire _6586;
    wire _6585;
    wire _6587;
    wire _6588;
    wire _6590;
    wire [15:0] _6645;
    wire [15:0] _6647;
    wire [15:0] _474;
    reg [15:0] g_ph_0;
    wire _2108;
    wire _2036;
    wire _2035;
    wire _2034;
    wire _2033;
    wire _2032;
    wire _2031;
    wire _2030;
    wire [7:0] _476;
    reg [7:0] _2028;
    wire _2029;
    reg _2037;
    reg _2040;
    wire _2041;
    wire _2060;
    wire _2061;
    wire _2111;
    wire [17:0] _2102;
    wire _2100;
    wire _2101;
    wire [18:0] _2103;
    wire [17:0] _2098;
    wire [14:0] _2089;
    wire [15:0] _2090;
    reg [15:0] _2093;
    wire gnd;
    wire [18:0] _2095;
    wire _2096;
    wire _2097;
    wire [18:0] _2099;
    wire _2104;
    wire _6648;
    wire _6649;
    wire _6654;
    wire _6655;
    wire _6657;
    wire _477;
    reg g_hoff_0;
    wire _2043;
    wire [16:0] _2059;
    wire [18:0] _2065;
    wire _2066;
    wire _2067;
    wire [18:0] _2069;
    wire [17:0] _2021;
    wire [18:0] _2014;
    wire [15:0] _479;
    wire [14:0] _2010;
    wire [18:0] _2012;
    wire [18:0] _2015;
    reg [18:0] _2018;
    wire _2019;
    wire _2020;
    wire [18:0] _2022;
    wire _2070;
    wire _2084;
    wire _1059;
    wire _2007;
    wire _2006;
    wire _2008;
    wire _2085;
    wire _2087;
    wire _6582;
    wire _6659;
    wire _6661;
    wire _6663;
    wire _480;
    reg _2209;
    wire _2205;
    wire _2206;
    wire _2210;
    wire _2212;
    wire _2216;
    wire _2204;
    wire _2220;
    wire [15:0] _6664;
    wire [15:0] _6665;
    wire [15:0] _6666;
    wire [15:0] _6668;
    wire [15:0] _481;
    reg [15:0] g_sr_0;
    wire [14:0] _5237;
    wire [15:0] _5238;
    wire [15:0] _5239;
    wire [15:0] _5240;
    wire _5242;
    wire _483;
    wire _5232;
    wire _5233;
    wire _5243;
    wire _6670;
    wire _6671;
    wire _6672;
    wire _6673;
    wire _6675;
    wire _484;
    reg g_hunt_0;
    wire _5257;
    wire _5256;
    wire _5258;
    wire _5260;
    wire _5261;
    wire [5:0] _6686;
    wire _2504;
    wire [5:0] _6687;
    wire [5:0] _6688;
    wire [5:0] _6679;
    wire [5:0] _6680;
    wire [5:0] _6681;
    wire [5:0] _6682;
    wire [5:0] _6683;
    wire [5:0] _6689;
    wire [5:0] _6690;
    wire [5:0] _6692;
    wire [5:0] _485;
    reg [5:0] g_left_0;
    wire _2574;
    wire _2575;
    wire _2569;
    wire _2576;
    wire [15:0] _6697;
    wire [15:0] _6698;
    wire [15:0] _6704;
    wire [15:0] _6706;
    wire [15:0] _486;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3242;
    wire _3243;
    wire _3246;
    wire _3273;
    wire _3275;
    wire _6707;
    wire _6708;
    wire _6709;
    wire _6713;
    wire _6715;
    wire _6717;
    wire _487;
    reg _1766;
    wire _6719;
    wire _488;
    wire _2551;
    wire _2552;
    wire _2553;
    wire _2554;
    wire _2555;
    wire _2557;
    wire _2568;
    wire [2:0] _6737;
    wire [2:0] _6755;
    wire [2:0] _6757;
    wire [2:0] _489;
    reg [2:0] g_run_0;
    wire _2201;
    wire [1:0] _491;
    wire _2196;
    wire _2197;
    wire _2202;
    wire _2229;
    wire _6770;
    wire _6759;
    wire _6771;
    wire _6773;
    wire _492;
    reg g_slip_0;
    wire [1:0] _494;
    wire _1995;
    wire _1992;
    reg _1989;
    wire _1982;
    wire _1981;
    wire _1980;
    wire _1979;
    wire _1978;
    wire _1977;
    wire _1976;
    wire _1975;
    wire [2:0] _496;
    reg _1983;
    reg _1986;
    wire _1990;
    wire _1991;
    wire _1993;
    wire _1996;
    wire _1997;
    wire _2001;
    wire _2002;
    wire _2137;
    wire _498;
    wire _1973;
    wire _500;
    wire _1974;
    wire _2171;
    wire _1761;
    wire _1972;
    wire _2172;
    wire [1:0] _6837;
    wire _2547;
    wire [1:0] _6839;
    wire _6677;
    wire [1:0] _6846;
    wire _1971;
    wire [1:0] _6853;
    wire _1968;
    wire _1969;
    wire [1:0] _6855;
    wire [1:0] _501;
    reg [1:0] g_mode_0;
    wire _1759;
    wire _1762;
    wire _5877;
    wire _6861;
    wire _5873;
    wire [2:0] _4398;
    wire [2:0] _4397;
    wire [2:0] _4396;
    wire [2:0] _4395;
    reg [2:0] f_w_tx_pin;
    wire _1864;
    wire _1863;
    wire _1862;
    wire _1861;
    reg _1865;
    wire _6856;
    wire _6857;
    wire [2:0] _6859;
    wire [2:0] f_lane_cmd;
    wire _5871;
    wire _5874;
    wire _5875;
    wire _6863;
    wire _503;
    reg _1756;
    wire _505;
    wire _1752;
    wire _507;
    wire _1753;
    wire _1757;
    wire _1763;
    wire _1768;
    wire _1773;
    wire f_pkt_tx_req0;
    wire _3409;
    wire _1744;
    wire _1750;
    wire _1751;
    wire f_pkt_g0;
    wire [11:0] _5907;
    wire [7:0] _6864;
    wire _1748;
    wire _509;
    wire _1747;
    wire f_store_we;
    wire [7:0] _6866;
    wire [7:0] _6868;
    wire _1739;
    wire f_fetch_rd;
    wire [7:0] _6871;
    wire [7:0] _6931;
    reg [7:0] _6941;
    wire [127:0] _7062;
    wire [127:0] _510;
    wire _7065;
    wire [127:0] _7066;
    wire _7063;
    wire [127:0] _7067;
    wire [127:0] _511;
    reg [127:0] _579;
    wire [7:0] _648;
    wire _646;
    wire _647;
    wire [7:0] _650;
    wire _651;
    wire [2:0] _705;
    wire _739;
    wire [2:0] _740;
    wire _809;
    wire [2:0] _810;
    wire _949;
    wire [2:0] _950;
    reg [2:0] f_adjage0;
    reg [2:0] _5551;
    wire [2:0] _5553;
    wire [15:0] _7093;
    wire _7089;
    wire [15:0] _7090;
    wire [15:0] _7086;
    wire _7082;
    wire _7083;
    wire [8:0] _691;
    wire _692;
    wire [5:0] _689;
    wire [5:0] _688;
    wire _690;
    wire [8:0] _7068;
    wire [8:0] _7069;
    wire [8:0] _7071;
    wire [8:0] _512;
    reg [8:0] _684;
    wire [2:0] _685;
    wire _687;
    reg f_tick;
    wire _7084;
    wire [15:0] _7087;
    wire [2:0] _7073;
    wire [2:0] _7074;
    wire [2:0] _7076;
    wire [2:0] _513;
    reg [2:0] f_ent_rst;
    wire _7079;
    wire [1:0] _661;
    wire _663;
    wire _664;
    wire _658;
    wire _515;
    wire _656;
    wire _659;
    wire f_pre_fix;
    wire _7080;
    wire [15:0] _7091;
    wire _7077;
    wire _7078;
    wire [15:0] _7094;
    wire [15:0] _7096;
    wire [15:0] _516;
    reg [15:0] _624;
    wire [1:0] _1213;
    reg [15:0] _1214;
    wire _1216;
    wire _1298;
    wire [1:0] _607;
    wire [3:0] _608;
    wire [7:0] _609;
    wire [111:0] _1181;
    wire [7:0] f_chgmask3;
    wire [111:0] _1175;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7102;
    wire [7:0] _7103;
    wire [7:0] _7104;
    wire [7:0] f_watch;
    wire [7:0] _7099;
    wire [7:0] _7100;
    wire [7:0] _7105;
    wire _518;
    wire _7097;
    wire [7:0] _7106;
    reg [7:0] _7109;
    wire [7:0] f_kept;
    wire [7:0] _610;
    reg [7:0] _604;
    wire [7:0] f_chg_now;
    wire _7111;
    wire [7:0] _7113;
    wire _7110;
    wire [7:0] _7114;
    wire [7:0] _7116;
    wire [7:0] _520;
    reg [7:0] f_changed;
    wire [7:0] _606;
    wire [7:0] f_changed_all;
    wire [7:0] _1207;
    wire _1209;
    wire _1210;
    wire [7:0] f_chgmask1;
    wire _1206;
    wire _1211;
    wire [7:0] _1200;
    wire [7:0] _1198;
    wire vdd;
    wire _522;
    wire _524;
    wire [7:0] _526;
    reg [7:0] _585;
    reg [7:0] f_pins_s;
    wire [7:0] _1199;
    wire [7:0] _1201;
    wire _1203;
    wire [111:0] _1169;
    wire f_valid1;
    wire _1204;
    wire _1212;
    wire _1299;
    wire _1309;
    wire _1348;
    wire _1349;
    wire _1353;
    wire f_fire1;
    wire [1:0] _1516;
    wire [1:0] f_winner;
    reg [2:0] _5529;
    wire [2:0] f_a_rst;
    wire _7117;
    wire _2761;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _7118;
    wire [15:0] _7134;
    wire [15:0] _7136;
    wire [15:0] _527;
    reg [15:0] f_clk0;
    wire [1:0] _3026;
    reg [15:0] _3027;
    wire [15:0] _3025;
    wire _3028;
    wire [63:0] _660;
    wire _3023;
    wire _3021;
    wire _3022;
    wire _3024;
    wire _3029;
    wire _3034;
    wire _3042;
    wire f_viol_now;
    wire [2:0] _7142;
    wire [2:0] _7145;
    wire _7138;
    wire [2:0] _7146;
    wire _7137;
    wire [2:0] _7149;
    wire [2:0] _7151;
    wire [2:0] _528;
    reg [2:0] f_beat;
    wire _7154;
    wire [127:0] _7155;
    wire _7152;
    wire [127:0] _7156;
    wire [127:0] _529;
    reg [127:0] _570;
    wire [511:0] f_rec;
    wire [111:0] _581;
    wire f_valid0;
    wire _595;
    wire _617;
    wire _980;
    wire _1107;
    wire _1154;
    wire f_in_eval;
    wire _1155;
    wire _1164;
    wire f_fire0;
    wire _1534;
    wire _1535;
    wire _1693;
    wire [1:0] _7175;
    wire _7160;
    wire [1:0] _7162;
    wire _7158;
    wire [1:0] _7176;
    wire _7157;
    wire [1:0] _7179;
    wire _531;
    wire [1:0] _7181;
    wire [1:0] _7183;
    wire [1:0] _532;
    reg [1:0] _565;
    wire _1746;
    wire _534;
    wire _4479;
    wire _4481;
    wire _7185;
    wire _7195;
    wire _535;
    reg f_sweeping;
    wire _7208;
    wire _536;
    reg f_image_valid;
    wire _538;
    wire _549;
    wire _559;
    wire f_start_ok;
    wire [7:0] _7241;
    wire [7:0] _539;
    reg [7:0] f_pout;
    wire _2863;
    wire [23:0] _541;
    wire [2:0] _2859;
    reg _2870;
    wire [7:0] _543;
    wire _2858;
    wire _2880;
    wire [7:0] _2965;
    wire [7:0] _7243;
    assign _1846 = 4'b0000;
    assign _1852 = 4'b0001;
    assign _1853 = _1847 + _1852;
    assign _1848 = 4'b1111;
    assign _1849 = _1847 == _1848;
    assign _1850 = ~ _1849;
    assign _1851 = f_tb_lost & _1850;
    assign _1854 = _1851 ? _1853 : _1847;
    assign _1856 = f_start_ok ? _1846 : _1854;
    assign _1 = _1856;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1847 <= _1846;
        else
            _1847 <= _1;
    end
    assign _1890 = 1'b0;
    assign _1892 = 1'b1;
    assign _1843 = ~ f_tb_acc;
    assign f_tb_lost = _1696 & _1843;
    assign _1886 = ~ f_tb_ok;
    assign _1887 = f_tb_load & _1886;
    assign _1888 = _1887 | f_tb_lost;
    assign _1893 = _1888 ? _1892 : _1891;
    assign _1895 = f_start_ok ? _1890 : _1893;
    assign _3 = _1895;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1891 <= _1890;
        else
            _1891 <= _3;
    end
    assign _1929 = tr_full ? _1892 : _1927;
    assign _1930 = _1924 ? _1929 : _1927;
    assign _1932 = f_start_ok ? _1890 : _1930;
    assign _5 = _1932;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1927 <= _1890;
        else
            _1927 <= _5;
    end
    assign _1939 = { _1820,
                     _1776 };
    assign _1944 = 8'b00000000;
    assign _1966 = _1942 ? _1965 : _1945;
    assign _13 = _1966;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1945 <= _1944;
        else
            _1945 <= _13;
    end
    assign _2189 = 3'b000;
    assign _2230 = 3'b001;
    assign _2231 = _2229 ? _2230 : _2194;
    assign _2192 = 3'b100;
    assign _2191 = 3'b010;
    assign _2193 = f_lane0_out ? _2192 : _2191;
    assign _2194 = _2187 ? _2193 : _2190;
    assign _2232 = _2172 ? _2231 : _2194;
    assign _2234 = _1971 ? _2189 : _2232;
    assign _2236 = _1969 ? _2189 : _2234;
    assign _16 = _2236;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2190 <= _2189;
        else
            _2190 <= _16;
    end
    assign _2502 = { _1059,
                     _1062,
                     _1065,
                     _1068,
                     gnd,
                     _2190 };
    assign _2495 = _2493 ? _2230 : _2458;
    assign _2457 = f_lane1_out ? _2192 : _2191;
    assign _2458 = _2451 ? _2457 : _2454;
    assign _2496 = _2436 ? _2495 : _2458;
    assign _2498 = _2241 ? _2189 : _2496;
    assign _2500 = _2239 ? _2189 : _2498;
    assign _17 = _2500;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2454 <= _2189;
        else
            _2454 <= _17;
    end
    assign _2501 = { _1073,
                     _1076,
                     _1092,
                     _1099,
                     gnd,
                     _2454 };
    assign _2503 = { _2501,
                     _2502 };
    assign _2622 = 8'b00000001;
    assign _2623 = _2617 + _2622;
    assign _2618 = 8'b11111111;
    assign _2619 = _2617 == _2618;
    assign _2620 = ~ _2619;
    assign _2611 = ~ g_rx_push_0;
    assign _2608 = _2584 == _2189;
    assign _2609 = ~ _2608;
    assign _2605 = _1761 | _1059;
    assign _2602 = ~ _2547;
    assign _2603 = _1969 & _2602;
    assign _2604 = _2603 & _505;
    assign _2606 = _2604 & _2605;
    assign _2610 = _2606 & _2609;
    assign _2612 = _2610 & _2611;
    assign _2601 = _2597 & _2600;
    assign _2613 = _2601 | _2612;
    assign _2614 = _2613 | _56;
    assign _2621 = _2614 & _2620;
    assign _2624 = _2621 ? _2623 : _2617;
    assign _2626 = _24 ? _1944 : _2624;
    assign _19 = _2626;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2617 <= _1944;
        else
            _2617 <= _19;
    end
    assign _2753 = _2747 + _2622;
    assign _2749 = _2747 == _2618;
    assign _2750 = ~ _2749;
    assign _2741 = ~ g_rx_push;
    assign _2738 = _2710 == _2189;
    assign _2739 = ~ _2738;
    assign _2735 = _1805 | _1073;
    assign _2732 = ~ _2673;
    assign _2733 = _2239 & _2732;
    assign _2734 = _2733 & _439;
    assign _2736 = _2734 & _2735;
    assign _2740 = _2736 & _2739;
    assign _2742 = _2740 & _2741;
    assign _2600 = _443 ? _2599 : _1007;
    assign _2730 = _2727 & _2600;
    assign _2731 = _2729 | _2730;
    assign _2743 = _2731 | _2742;
    assign _2744 = _2743 | _55;
    assign _2751 = _2744 & _2750;
    assign _2754 = _2751 ? _2753 : _2747;
    assign _2756 = _24 ? _1944 : _2754;
    assign _20 = _2756;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2747 <= _1944;
        else
            _2747 <= _20;
    end
    assign _2805 = _2799 + _2622;
    assign _2801 = _2799 == _2618;
    assign _2802 = ~ _2801;
    assign _2795 = _2792 & _1007;
    assign _2796 = _2794 | _2795;
    assign _2803 = _2796 & _2802;
    assign _2806 = _2803 ? _2805 : _2799;
    assign _2808 = _24 ? _1944 : _2806;
    assign _21 = _2808;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2799 <= _1944;
        else
            _2799 <= _21;
    end
    assign _2820 = _2814 + _2622;
    assign _2816 = _2814 == _2618;
    assign _2817 = ~ _2816;
    assign _2818 = _2811 & _2817;
    assign _2821 = _2818 ? _2820 : _2814;
    assign _2823 = _24 ? _1944 : _2821;
    assign _22 = _2823;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2814 <= _1944;
        else
            _2814 <= _22;
    end
    assign _2853 = _2847 + _2622;
    assign _2849 = _2847 == _2618;
    assign _2850 = ~ _2849;
    assign _2844 = _2840 | _2843;
    assign _2851 = _2844 & _2850;
    assign _2854 = _2851 ? _2853 : _2847;
    assign _24 = host_drop_clear;
    assign _2856 = _24 ? _1944 : _2854;
    assign _25 = _2856;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2847 <= _1944;
        else
            _2847 <= _25;
    end
    assign _2857 = { _2847,
                     _2814,
                     _2799,
                     _2747,
                     _2617 };
    assign _3007 = f_poe == _1944;
    assign _3008 = ~ _3007;
    assign _3004 = 2'b01;
    assign _3005 = _1110 == _3004;
    assign _3009 = _3005 & _3008;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2999 <= _1944;
        else
            _2999 <= _146;
    end
    assign _2990 = _146 & _27;
    assign _2991 = ~ _2990;
    assign _2992 = f_poe & _2991;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2995 <= _1944;
        else
            _2995 <= _2992;
    end
    assign _2982 = ~ _146;
    assign _27 = _2965;
    assign _2983 = _27 & _2982;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2986 <= _1944;
        else
            _2986 <= _2983;
    end
    assign _2996 = _2986 & _2995;
    assign _3000 = _2996 & _2999;
    assign _3002 = _3000 == _1944;
    assign _3003 = ~ _3002;
    assign _2979 = _2192 < f_beat;
    assign _2980 = f_in_fetch & _2979;
    assign _2976 = 2'b11;
    assign _2977 = _565 == _2976;
    assign _2981 = _2977 | _2980;
    assign _2973 = f_rx_used < f_rx_rc;
    assign _2971 = 6'b100000;
    assign _2972 = _2971 < f_rx_used;
    assign _2974 = _2972 | _2973;
    assign _2970 = _2971 < _445;
    assign _2975 = _2970 | _2974;
    assign f_trip_now = { _2975,
                          _2981,
                          _3003,
                          _3009 };
    assign _3011 = trip_r | f_trip_now;
    assign _3013 = _48 ? _1846 : _3011;
    assign _28 = _3013;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            trip_r <= _1846;
        else
            trip_r <= _28;
    end
    assign _3049 = 32'b00000000000000000000000000000000;
    assign _3225 = 32'b00000000010000000000000000000111;
    assign _3223 = _3219[31:31];
    assign _3226 = _3223 ? _3225 : _3049;
    assign _3215 = _3211[31:31];
    assign _3218 = _3215 ? _3225 : _3049;
    assign _3207 = _3203[31:31];
    assign _3210 = _3207 ? _3225 : _3049;
    assign _3199 = _3195[31:31];
    assign _3202 = _3199 ? _3225 : _3049;
    assign _3191 = _3187[31:31];
    assign _3194 = _3191 ? _3225 : _3049;
    assign _3183 = _3179[31:31];
    assign _3186 = _3183 ? _3225 : _3049;
    assign _3175 = _3171[31:31];
    assign _3178 = _3175 ? _3225 : _3049;
    assign _3167 = _3163[31:31];
    assign _3170 = _3167 ? _3225 : _3049;
    assign _3159 = _3155[31:31];
    assign _3162 = _3159 ? _3225 : _3049;
    assign _3151 = _3147[31:31];
    assign _3154 = _3151 ? _3225 : _3049;
    assign _3143 = _3139[31:31];
    assign _3146 = _3143 ? _3225 : _3049;
    assign _3135 = _3131[31:31];
    assign _3138 = _3135 ? _3225 : _3049;
    assign _3127 = _3123[31:31];
    assign _3130 = _3127 ? _3225 : _3049;
    assign _3119 = _3115[31:31];
    assign _3122 = _3119 ? _3225 : _3049;
    assign _3111 = _3107[31:31];
    assign _3114 = _3111 ? _3225 : _3049;
    assign _3103 = _3099[31:31];
    assign _3106 = _3103 ? _3225 : _3049;
    assign _3095 = _3091[31:31];
    assign _3098 = _3095 ? _3225 : _3049;
    assign _3087 = _3083[31:31];
    assign _3090 = _3087 ? _3225 : _3049;
    assign _3079 = _3075[31:31];
    assign _3082 = _3079 ? _3225 : _3049;
    assign _3071 = _3067[31:31];
    assign _3074 = _3071 ? _3225 : _3049;
    assign _3065 = 12'b000000000000;
    assign _3063 = _121[7:0];
    assign _3062 = _121[15:10];
    assign _3060 = { _3020,
                     _3020 };
    assign _3061 = _3059 & _3060;
    assign _3064 = { _3020,
                     _3046,
                     _3056,
                     _3061,
                     _3062,
                     _3063 };
    assign _3066 = { _3064,
                     _3065 };
    assign _3067 = _3050 ^ _3066;
    assign _3068 = _3067[30:0];
    assign _3070 = { _3068,
                     _1890 };
    assign _3075 = _3070 ^ _3074;
    assign _3076 = _3075[30:0];
    assign _3078 = { _3076,
                     _1890 };
    assign _3083 = _3078 ^ _3082;
    assign _3084 = _3083[30:0];
    assign _3086 = { _3084,
                     _1890 };
    assign _3091 = _3086 ^ _3090;
    assign _3092 = _3091[30:0];
    assign _3094 = { _3092,
                     _1890 };
    assign _3099 = _3094 ^ _3098;
    assign _3100 = _3099[30:0];
    assign _3102 = { _3100,
                     _1890 };
    assign _3107 = _3102 ^ _3106;
    assign _3108 = _3107[30:0];
    assign _3110 = { _3108,
                     _1890 };
    assign _3115 = _3110 ^ _3114;
    assign _3116 = _3115[30:0];
    assign _3118 = { _3116,
                     _1890 };
    assign _3123 = _3118 ^ _3122;
    assign _3124 = _3123[30:0];
    assign _3126 = { _3124,
                     _1890 };
    assign _3131 = _3126 ^ _3130;
    assign _3132 = _3131[30:0];
    assign _3134 = { _3132,
                     _1890 };
    assign _3139 = _3134 ^ _3138;
    assign _3140 = _3139[30:0];
    assign _3142 = { _3140,
                     _1890 };
    assign _3147 = _3142 ^ _3146;
    assign _3148 = _3147[30:0];
    assign _3150 = { _3148,
                     _1890 };
    assign _3155 = _3150 ^ _3154;
    assign _3156 = _3155[30:0];
    assign _3158 = { _3156,
                     _1890 };
    assign _3163 = _3158 ^ _3162;
    assign _3164 = _3163[30:0];
    assign _3166 = { _3164,
                     _1890 };
    assign _3171 = _3166 ^ _3170;
    assign _3172 = _3171[30:0];
    assign _3174 = { _3172,
                     _1890 };
    assign _3179 = _3174 ^ _3178;
    assign _3180 = _3179[30:0];
    assign _3182 = { _3180,
                     _1890 };
    assign _3187 = _3182 ^ _3186;
    assign _3188 = _3187[30:0];
    assign _3190 = { _3188,
                     _1890 };
    assign _3195 = _3190 ^ _3194;
    assign _3196 = _3195[30:0];
    assign _3198 = { _3196,
                     _1890 };
    assign _3203 = _3198 ^ _3202;
    assign _3204 = _3203[30:0];
    assign _3206 = { _3204,
                     _1890 };
    assign _3211 = _3206 ^ _3210;
    assign _3212 = _3211[30:0];
    assign _3214 = { _3212,
                     _1890 };
    assign _3219 = _3214 ^ _3218;
    assign _3220 = _3219[30:0];
    assign _3222 = { _3220,
                     _1890 };
    assign _3227 = _3222 ^ _3226;
    assign _3047 = _3020 | _3046;
    assign _3228 = _3047 ? _3227 : _3050;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3016 <= _1890;
        else
            _3016 <= f_start_ok;
    end
    assign _3017 = f_start_ok | _3016;
    assign _3230 = _3017 ? _3049 : _3228;
    assign _30 = _3230;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3050 <= _3049;
        else
            _3050 <= _30;
    end
    assign _3258 = _2694 & _3257;
    assign _3263 = _3258 & _3262;
    assign _3247 = _2568 & _3246;
    assign _3252 = _3247 & _3251;
    assign _3264 = _3252 | _3263;
    assign _3241 = _3240 & f_tx_empty;
    assign _3265 = _3241 | _3264;
    assign _3270 = _3265 ? _1892 : _3268;
    assign _3272 = _48 ? _1890 : _3270;
    assign _32 = _3272;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3268 <= _1890;
        else
            _3268 <= _32;
    end
    assign _3288 = _3240 & _3287;
    assign _3293 = _3288 ? _1892 : _3291;
    assign _3295 = _48 ? _1890 : _3293;
    assign _34 = _3295;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3291 <= _1890;
        else
            _3291 <= _34;
    end
    assign _3296 = { _1806,
                     _1762 };
    assign _3370 = _3366 ? _3358 : _3369;
    assign _3372 = _48 ? _2189 : _3370;
    assign _39 = _3372;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3369 <= _2189;
        else
            _3369 <= _39;
    end
    assign _3365 = ~ _3364;
    assign _3355 = _3300 ? _2230 : _2191;
    assign _3351 = 3'b011;
    assign _3352 = _3322 ? _3351 : _2192;
    assign _3356 = _3317 ? _3355 : _3352;
    assign _3347 = 3'b101;
    assign _3346 = 3'b110;
    assign _3348 = _3334 ? _3347 : _3346;
    assign _3345 = 3'b111;
    assign _3349 = _3336 ? _3348 : _3345;
    assign _3357 = _3330 ? _3356 : _3349;
    assign _3335 = _276 & _443;
    assign _3331 = _509 | _73;
    assign _3332 = _3331 | _44;
    assign _3333 = _3332 | _261;
    assign _3334 = f_sweeping & _3333;
    assign _3336 = _3334 | _3335;
    assign _3342 = _3336 | _3341;
    assign _3324 = _160 & _158;
    assign _3325 = ~ _3324;
    assign _3323 = f_image_valid & _558;
    assign _3326 = _3323 & _3325;
    assign _3327 = ~ _3326;
    assign _3328 = _538 & _3327;
    assign _3320 = _42[1:1];
    assign _3321 = _3320 & _1806;
    assign _42 = host_lane_we;
    assign _3318 = _42[0:0];
    assign _3319 = _3318 & _1762;
    assign _3322 = _3319 | _3321;
    assign _3329 = _3322 | _3328;
    assign _3311 = _73 | _44;
    assign _3315 = _3311 & f_tw_v;
    assign _3308 = _2829 | _3307;
    assign _3304 = _73 & _1746;
    assign _3309 = _3304 & _3308;
    assign _3302 = ~ _1746;
    assign _44 = host_cov_re;
    assign _3301 = _73 | _44;
    assign _3303 = _3301 & _3302;
    assign _3310 = _3303 | _3309;
    assign _3316 = _3310 | _3315;
    assign _3299 = ~ _1746;
    assign _46 = host_tbl_we;
    assign _3297 = _509 | _377;
    assign _3298 = _3297 | _46;
    assign _3300 = _3298 & _3299;
    assign _3317 = _3300 | _3316;
    assign _3330 = _3317 | _3329;
    assign _3343 = _3330 | _3342;
    assign _3358 = _3343 ? _3357 : _2189;
    assign _3360 = _3358 == _2189;
    assign _3361 = ~ _3360;
    assign _3366 = _3361 & _3365;
    assign _3374 = _3366 ? _1892 : _3364;
    assign _48 = host_err_clear;
    assign _3376 = _48 ? _1890 : _3374;
    assign _49 = _3376;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3364 <= _1890;
        else
            _3364 <= _49;
    end
    assign _2842 = ~ _91;
    assign _2841 = _1910 & tr_full;
    assign _2843 = _2841 & _2842;
    assign _2838 = _2834 == _2837;
    assign _2839 = ~ _2838;
    assign _2830 = _2826 & _2829;
    assign _2840 = _2830 & _2839;
    assign _3377 = _2840 | _2843;
    assign _3382 = _3377 ? _1892 : _3380;
    assign _3384 = f_start_ok ? _1890 : _3382;
    assign _51 = _3384;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3380 <= _1890;
        else
            _3380 <= _51;
    end
    assign _2811 = _317 & _2810;
    assign _3389 = _2811 ? _1892 : _3387;
    assign _3391 = f_start_ok ? _1890 : _3389;
    assign _53 = _3391;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3387 <= _1890;
        else
            _3387 <= _53;
    end
    assign _3404 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3404;
    assign _55 = f_pkt_drop1;
    assign _3415 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3415;
    assign _56 = f_pkt_drop0;
    assign _3422 = _56 | _55;
    assign _3420 = _444 & _2599;
    assign _2793 = ~ _2792;
    assign _2786 = f_eng_wait & f_eng_push;
    assign _2794 = _2786 & _2793;
    assign _2728 = ~ _2727;
    assign _2724 = _2629 & _2723;
    assign _2729 = _2724 & _2728;
    assign _3417 = _2729 | _2794;
    assign _57 = _3417;
    assign _3418 = f_rx_push & _1007;
    assign _3419 = _3418 | _57;
    assign _3421 = _3419 | _3420;
    assign _3423 = _3421 | _3422;
    assign _3428 = _3423 ? _1892 : _3426;
    assign _3430 = f_start_ok ? _1890 : _3428;
    assign _58 = _3430;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3426 <= _1890;
        else
            _3426 <= _58;
    end
    assign _3434 = _660[61:61];
    assign _3435 = f_entry_now & _3434;
    assign _3440 = _3435 ? _1892 : _3438;
    assign _62 = host_irq_ack;
    assign _3442 = _62 ? _1890 : _3440;
    assign _3444 = f_start_ok ? _1890 : _3442;
    assign _63 = _3444;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3438 <= _1890;
        else
            _3438 <= _63;
    end
    assign _3450 = f_policy == _2976;
    assign _3452 = _3450 ? _1892 : _3433;
    assign _3448 = f_policy == _4126;
    assign _3454 = _3448 ? _1892 : _3452;
    assign _3455 = f_viol_now ? _3454 : _3433;
    assign _3456 = _1693 ? _3433 : _3455;
    assign _3446 = _565 == _3566;
    assign _3457 = _3446 ? _3456 : _3433;
    assign _3459 = f_start_ok ? _1890 : _3457;
    assign _64 = _3459;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3433 <= _1890;
        else
            _3433 <= _64;
    end
    assign _3474 = ~ _3473;
    assign _66 = host_tx_wm;
    assign _3467 = { gnd,
                     _66 };
    assign _3468 = _3467 < _445;
    assign _3469 = ~ _3468;
    assign _68 = host_tx_wm_en;
    assign _3470 = _68 & _3469;
    assign _3462 = 5'b00001;
    assign _3460 = 5'b00000;
    assign _70 = host_rx_wm;
    assign _3461 = _70 == _3460;
    assign _3463 = _3461 ? _3462 : _70;
    assign _3464 = { gnd,
                     _3463 };
    assign _3465 = f_rx_rc < _3464;
    assign _3466 = ~ _3465;
    assign _3471 = _3466 | _3470;
    assign _3475 = _3471 | _3474;
    assign _3476 = _3475 | _3433;
    assign _3477 = _3476 | _3438;
    assign _3618 = ~ f_tw_v;
    assign _3616 = ~ f_host_cov_we;
    assign _3615 = ~ _3307;
    assign _3617 = _3615 & _3616;
    assign _3619 = _3617 & _3618;
    assign _3607 = ~ f_sweeping;
    assign _3605 = ~ f_tw_v;
    assign _3603 = ~ _2829;
    assign _3601 = ~ _3307;
    assign _73 = host_cov_we;
    assign _3600 = _73 & _1746;
    assign _3602 = _3600 & _3601;
    assign _3604 = _3602 & _3603;
    assign _3606 = _3604 & _3605;
    assign f_host_cov_we = _3606 & _3607;
    assign _3609 = _3307 | f_host_cov_we;
    assign _3610 = _3609 | f_tw_v;
    assign _3479 = 24'b000000000000000000000000;
    assign _3482 = f_tr_first ? _3479 : f_tr_gap;
    assign _3483 = _1924 ? _3482 : _3480;
    assign _74 = _3483;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3480 <= _3479;
        else
            _3480 <= _74;
    end
    assign _3598 = { _3480,
                     _604 };
    assign _3592 = _100[11:0];
    assign _3589 = _3582 < _3579;
    assign _3590 = _3564 & _3589;
    assign _3591 = _3590 ? _3579 : _3582;
    assign _3593 = _3591 < _3592;
    assign _3594 = _3593 ? _3592 : _3591;
    assign _3595 = _3575 ? _3591 : _3594;
    assign _3516 = 12'b111111111111;
    assign _3513 = _3511[11:0];
    assign _3510 = 13'b0000000000000;
    assign _3507 = 10'b0000000000;
    assign _3508 = { _3507,
                     _3504 };
    assign _3509 = _3500 - _3508;
    always @* begin
        case (f_winner)
        0:
            _3484 = f_adjage0;
        1:
            _3484 = f_adjage1;
        2:
            _3484 = f_adjage2;
        default:
            _3484 = f_adjage3;
        endcase
    end
    assign _75 = _3484;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3504 <= _2189;
        else
            _3504 <= _75;
    end
    assign _3505 = { _3507,
                     _3504 };
    assign _3490 = 13'b1111111111111;
    assign _3489 = _3487[12:0];
    assign _3485 = 16'b0001111111111111;
    assign _3488 = _3485 < _3487;
    assign _3491 = _3488 ? _3490 : _3489;
    assign _76 = _3491;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3500 <= _3510;
        else
            _3500 <= _76;
    end
    assign _3506 = _3500 < _3505;
    assign _3511 = _3506 ? _3510 : _3509;
    assign _3497 = 13'b0111111111111;
    assign _3512 = _3497 < _3511;
    assign _3515 = _3512 ? _3516 : _3513;
    assign _3492 = 16'b1111111111111111;
    assign _3493 = _3487 == _3492;
    assign _77 = _3493;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3496 <= _1890;
        else
            _3496 <= _77;
    end
    assign _3517 = _3496 ? _3516 : _3515;
    assign _78 = _3517;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3582 <= _3065;
        else
            _3582 <= _78;
    end
    assign _3520 = _3487[11:0];
    always @* begin
        case (f_winner)
        0:
            _3486 = _618;
        1:
            _3486 = _1213;
        2:
            _3486 = _1370;
        default:
            _3486 = _1551;
        endcase
    end
    always @* begin
        case (_3486)
        0:
            _3487 = f_clk0;
        1:
            _3487 = _624;
        2:
            _3487 = _627;
        default:
            _3487 = _627;
        endcase
    end
    assign _3518 = 16'b0000111111111111;
    assign _3519 = _3518 < _3487;
    assign _3522 = _3519 ? _3516 : _3520;
    assign _79 = _3522;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3579 <= _3065;
        else
            _3579 <= _79;
    end
    assign _3583 = _3579 < _3582;
    assign _3584 = _3564 & _3583;
    assign _3585 = _3584 ? _3579 : _3582;
    assign _3576 = _100[23:12];
    assign _3586 = _3576 < _3585;
    assign _3587 = _3586 ? _3576 : _3585;
    assign _3575 = _3559 == _1944;
    assign _3588 = _3575 ? _3585 : _3587;
    assign _3571 = _3569[7:0];
    assign _3566 = 2'b10;
    assign _3524 = _2834 == _2837;
    assign _3523 = _2826 & _2829;
    assign _3525 = _3523 & _3524;
    assign _80 = _3525;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3564 <= _1890;
        else
            _3564 <= _80;
    end
    assign _3567 = _3564 ? _3566 : _3004;
    assign _3561 = 7'b0000000;
    assign _3568 = { _3561,
                     _3567 };
    assign _3559 = _100[31:24];
    assign _3560 = { gnd,
                     _3559 };
    assign _3569 = _3560 + _3568;
    assign _3570 = _3569[8:8];
    assign _3573 = _3570 ? _2618 : _3571;
    assign _3596 = { _3573,
                     _3588,
                     _3595 };
    assign _82 = host_cov_wdata;
    assign _3597 = _3307 ? _3596 : _82;
    assign _3599 = f_tw_v ? _3598 : _3597;
    always @(posedge _524) begin
        if (_3610)
            _3611[_3558] <= _3599;
    end
    assign _83 = _1935;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3557 <= _1944;
        else
            _3557 <= _83;
    end
    assign _84 = _2837;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3553 <= _1944;
        else
            _3553 <= _84;
    end
    assign _2834 = { _2833,
                     f_winner };
    assign _85 = _2834;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2837 <= _1944;
        else
            _2837 <= _85;
    end
    assign _87 = host_cov_addr;
    assign _3550 = _2829 ? _2837 : _87;
    assign _3526 = ~ _2829;
    assign _2825 = ~ f_tr_on;
    assign _2824 = _1693 & _158;
    assign _2826 = _2824 & _2825;
    assign _3527 = _2826 & _3526;
    assign _88 = _3527;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2829 <= _1890;
        else
            _2829 <= _88;
    end
    assign _89 = _2829;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3307 <= _1890;
        else
            _3307 <= _89;
    end
    assign _3554 = _3307 ? _3553 : _3550;
    assign _91 = host_trace_wrap;
    assign _3529 = _1935 + _2622;
    assign _3530 = _1924 ? _3529 : _1935;
    assign _3532 = f_start_ok ? _1944 : _3530;
    assign _92 = _3532;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1935 <= _1944;
        else
            _1935 <= _92;
    end
    assign _3534 = _1935 == _2618;
    assign _3536 = _3534 ? _1892 : tr_full;
    assign _3537 = _1924 ? _3536 : tr_full;
    assign _3539 = f_start_ok ? _1890 : _3537;
    assign _93 = _3539;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            tr_full <= _1890;
        else
            tr_full <= _93;
    end
    assign _1922 = ~ tr_full;
    assign _1923 = _1922 | _91;
    assign _1915 = 24'b111111111111111111111111;
    assign _3542 = 24'b000000000000000000000001;
    assign _3541 = f_tr_gap + _3542;
    assign _3543 = _1918 ? _3542 : _3541;
    assign _3544 = _1900 ? _3543 : f_tr_gap;
    assign _94 = _3544;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tr_gap <= _3479;
        else
            f_tr_gap <= _94;
    end
    assign _1916 = f_tr_gap == _1915;
    assign _96 = host_trace_mask;
    assign _1906 = f_chg_now & _96;
    assign _1908 = _1906 == _1944;
    assign _1909 = ~ _1908;
    assign _1904 = ~ f_tr_first;
    assign _1905 = _1900 & _1904;
    assign _1910 = _1905 & _1909;
    assign _3546 = _1900 ? _1890 : f_tr_first;
    assign _3548 = f_start_ok ? _1892 : _3546;
    assign _97 = _3548;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tr_first <= _1890;
        else
            f_tr_first <= _97;
    end
    assign _1911 = f_tr_first | _1910;
    assign _1917 = _1911 | _1916;
    assign _1899 = ~ _1746;
    assign _3549 = f_start_ok ? _160 : f_tr_on;
    assign _98 = _3549;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tr_on <= _1890;
        else
            f_tr_on <= _98;
    end
    assign _1900 = f_tr_on & _1899;
    assign _1918 = _1900 & _1917;
    assign _1924 = _1918 & _1923;
    assign _99 = _1924;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tw_v <= _1890;
        else
            f_tw_v <= _99;
    end
    assign _3558 = f_tw_v ? _3557 : _3554;
    assign _3612 = _3611[_3558];
    always @(posedge _524) begin
        if (_3619)
            _3620 <= _3612;
    end
    assign _100 = _3620;
    assign _3621 = ~ f_sweeping;
    assign _3622 = _1746 & _3621;
    assign _3624 = _3622 ? _100 : _3049;
    assign _4145 = _3629 == _2976;
    assign _4146 = _3626 & _4145;
    assign _4143 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4147 <= _4143;
        else
            if (_4146)
                _4147 <= _121;
    end
    assign _4139 = _3629 == _3566;
    assign _4140 = _3626 & _4139;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4141 <= _4143;
        else
            if (_4140)
                _4141 <= _121;
    end
    assign _4133 = _3629 == _3004;
    assign _4134 = _3626 & _4133;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4135 <= _4143;
        else
            if (_4134)
                _4135 <= _121;
    end
    assign _4126 = 2'b00;
    assign _3631 = _3629 + _3004;
    assign _3632 = _3626 ? _3631 : _3629;
    assign _103 = _3632;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3629 <= _4126;
        else
            _3629 <= _103;
    end
    assign _4127 = _3629 == _4126;
    assign _4128 = _3626 & _4127;
    assign _4100 = _3990 - _4095;
    assign _3640 = 29'b00000000000000000000000000000;
    assign _3642 = 29'b00000000000000000000000000001;
    assign _3643 = ts_hi_m1_n - _3642;
    assign _3636 = ts_reg[2:0];
    assign _3638 = _3636 == _3345;
    assign _3644 = _3638 ? _3643 : ts_hi_m1_n;
    assign _104 = _3644;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            ts_hi_m1_n <= _3640;
        else
            ts_hi_m1_n <= _104;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4097 = ts_reg[31:3];
    assign _3662 = _3649 + _2230;
    assign _3658 = _3649 == _3345;
    assign _3659 = ~ _3658;
    assign _3656 = _1158[0:0];
    assign _3660 = _3656 & _3659;
    assign _3663 = _3660 ? _3662 : _3649;
    assign _3653 = _1158[0:0];
    assign _3654 = ~ _3653;
    assign _3651 = f_changed[0:0];
    assign _3650 = f_chg_now[0:0];
    assign _3652 = _3650 & _3651;
    assign _3655 = _3652 & _3654;
    assign _3665 = _3655 ? _2230 : _3663;
    assign _3646 = _565 == _3004;
    assign _3666 = _3646 ? _3665 : _3649;
    assign _105 = _3666;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3649 <= _2189;
        else
            _3649 <= _105;
    end
    assign _4088 = _1158[0:0];
    assign _4090 = _4088 ? _3649 : _2189;
    assign _3683 = _3670 + _2230;
    assign _3679 = _3670 == _3345;
    assign _3680 = ~ _3679;
    assign _3677 = _1158[1:1];
    assign _3681 = _3677 & _3680;
    assign _3684 = _3681 ? _3683 : _3670;
    assign _3674 = _1158[1:1];
    assign _3675 = ~ _3674;
    assign _3672 = f_changed[1:1];
    assign _3671 = f_chg_now[1:1];
    assign _3673 = _3671 & _3672;
    assign _3676 = _3673 & _3675;
    assign _3686 = _3676 ? _2230 : _3684;
    assign _3667 = _565 == _3004;
    assign _3687 = _3667 ? _3686 : _3670;
    assign _106 = _3687;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3670 <= _2189;
        else
            _3670 <= _106;
    end
    assign _4085 = _1158[1:1];
    assign _4087 = _4085 ? _3670 : _2189;
    assign _4091 = _4047 ? _4090 : _4087;
    assign _3704 = _3691 + _2230;
    assign _3700 = _3691 == _3345;
    assign _3701 = ~ _3700;
    assign _3698 = _1158[2:2];
    assign _3702 = _3698 & _3701;
    assign _3705 = _3702 ? _3704 : _3691;
    assign _3695 = _1158[2:2];
    assign _3696 = ~ _3695;
    assign _3693 = f_changed[2:2];
    assign _3692 = f_chg_now[2:2];
    assign _3694 = _3692 & _3693;
    assign _3697 = _3694 & _3696;
    assign _3707 = _3697 ? _2230 : _3705;
    assign _3688 = _565 == _3004;
    assign _3708 = _3688 ? _3707 : _3691;
    assign _107 = _3708;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3691 <= _2189;
        else
            _3691 <= _107;
    end
    assign _4081 = _1158[2:2];
    assign _4083 = _4081 ? _3691 : _2189;
    assign _3725 = _3712 + _2230;
    assign _3721 = _3712 == _3345;
    assign _3722 = ~ _3721;
    assign _3719 = _1158[3:3];
    assign _3723 = _3719 & _3722;
    assign _3726 = _3723 ? _3725 : _3712;
    assign _3716 = _1158[3:3];
    assign _3717 = ~ _3716;
    assign _3714 = f_changed[3:3];
    assign _3713 = f_chg_now[3:3];
    assign _3715 = _3713 & _3714;
    assign _3718 = _3715 & _3717;
    assign _3728 = _3718 ? _2230 : _3726;
    assign _3709 = _565 == _3004;
    assign _3729 = _3709 ? _3728 : _3712;
    assign _108 = _3729;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3712 <= _2189;
        else
            _3712 <= _108;
    end
    assign _4078 = _1158[3:3];
    assign _4080 = _4078 ? _3712 : _2189;
    assign _4084 = _4050 ? _4083 : _4080;
    assign _4092 = _4049 ? _4091 : _4084;
    assign _3746 = _3733 + _2230;
    assign _3742 = _3733 == _3345;
    assign _3743 = ~ _3742;
    assign _3740 = _1158[4:4];
    assign _3744 = _3740 & _3743;
    assign _3747 = _3744 ? _3746 : _3733;
    assign _3737 = _1158[4:4];
    assign _3738 = ~ _3737;
    assign _3735 = f_changed[4:4];
    assign _3734 = f_chg_now[4:4];
    assign _3736 = _3734 & _3735;
    assign _3739 = _3736 & _3738;
    assign _3749 = _3739 ? _2230 : _3747;
    assign _3730 = _565 == _3004;
    assign _3750 = _3730 ? _3749 : _3733;
    assign _109 = _3750;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3733 <= _2189;
        else
            _3733 <= _109;
    end
    assign _4073 = _1158[4:4];
    assign _4075 = _4073 ? _3733 : _2189;
    assign _3767 = _3754 + _2230;
    assign _3763 = _3754 == _3345;
    assign _3764 = ~ _3763;
    assign _3761 = _1158[5:5];
    assign _3765 = _3761 & _3764;
    assign _3768 = _3765 ? _3767 : _3754;
    assign _3758 = _1158[5:5];
    assign _3759 = ~ _3758;
    assign _3756 = f_changed[5:5];
    assign _3755 = f_chg_now[5:5];
    assign _3757 = _3755 & _3756;
    assign _3760 = _3757 & _3759;
    assign _3770 = _3760 ? _2230 : _3768;
    assign _3751 = _565 == _3004;
    assign _3771 = _3751 ? _3770 : _3754;
    assign _110 = _3771;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3754 <= _2189;
        else
            _3754 <= _110;
    end
    assign _4070 = _1158[5:5];
    assign _4072 = _4070 ? _3754 : _2189;
    assign _4076 = _4054 ? _4075 : _4072;
    assign _3788 = _3775 + _2230;
    assign _3784 = _3775 == _3345;
    assign _3785 = ~ _3784;
    assign _3782 = _1158[6:6];
    assign _3786 = _3782 & _3785;
    assign _3789 = _3786 ? _3788 : _3775;
    assign _3779 = _1158[6:6];
    assign _3780 = ~ _3779;
    assign _3777 = f_changed[6:6];
    assign _3776 = f_chg_now[6:6];
    assign _3778 = _3776 & _3777;
    assign _3781 = _3778 & _3780;
    assign _3791 = _3781 ? _2230 : _3789;
    assign _3772 = _565 == _3004;
    assign _3792 = _3772 ? _3791 : _3775;
    assign _111 = _3792;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3775 <= _2189;
        else
            _3775 <= _111;
    end
    assign _4066 = _1158[6:6];
    assign _4068 = _4066 ? _3775 : _2189;
    assign _3809 = _3796 + _2230;
    assign _3805 = _3796 == _3345;
    assign _3806 = ~ _3805;
    assign _3803 = _1158[7:7];
    assign _3807 = _3803 & _3806;
    assign _3810 = _3807 ? _3809 : _3796;
    assign _3800 = _1158[7:7];
    assign _3801 = ~ _3800;
    assign _3798 = f_changed[7:7];
    assign _3797 = f_chg_now[7:7];
    assign _3799 = _3797 & _3798;
    assign _3802 = _3799 & _3801;
    assign _3812 = _3802 ? _2230 : _3810;
    assign _3793 = _565 == _3004;
    assign _3813 = _3793 ? _3812 : _3796;
    assign _112 = _3813;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3796 <= _2189;
        else
            _3796 <= _112;
    end
    assign _4063 = _1158[7:7];
    assign _4065 = _4063 ? _3796 : _2189;
    assign _4069 = _4057 ? _4068 : _4065;
    assign _4077 = _4056 ? _4076 : _4069;
    assign _4093 = _4053 ? _4092 : _4077;
    assign _4058 = _1187[7:7];
    assign _4057 = _1187[6:6];
    assign _4059 = _4057 | _4058;
    assign _4055 = _1187[5:5];
    assign _4054 = _1187[4:4];
    assign _4056 = _4054 | _4055;
    assign _4060 = _4056 | _4059;
    assign _4051 = _1187[3:3];
    assign _4050 = _1187[2:2];
    assign _4052 = _4050 | _4051;
    assign _4048 = _1187[1:1];
    assign _4047 = _1187[0:0];
    assign _4049 = _4047 | _4048;
    assign _4053 = _4049 | _4052;
    assign _4061 = _4053 | _4060;
    assign _4094 = _4061 ? _4093 : _2189;
    assign _3831 = _3818 + _2230;
    assign _3827 = _3818 == _3345;
    assign _3828 = ~ _3827;
    assign _3825 = f_changed[0:0];
    assign _3829 = _3825 & _3828;
    assign _3832 = _3829 ? _3831 : _3818;
    assign _3822 = f_changed[0:0];
    assign _3823 = ~ _3822;
    assign _3821 = f_chg_now[0:0];
    assign _3824 = _3821 & _3823;
    assign _3834 = _3824 ? _2230 : _3832;
    assign _3815 = _565 == _3566;
    assign _3820 = _3815 ? _2189 : _3818;
    assign _3814 = _565 == _3004;
    assign _3835 = _3814 ? _3834 : _3820;
    assign _113 = _3835;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3818 <= _2189;
        else
            _3818 <= _113;
    end
    assign _4036 = f_watch[0:0];
    assign _4035 = f_changed[0:0];
    assign _4037 = _4035 & _4036;
    assign _4039 = _4037 ? _3818 : _2189;
    assign _3853 = _3840 + _2230;
    assign _3849 = _3840 == _3345;
    assign _3850 = ~ _3849;
    assign _3847 = f_changed[1:1];
    assign _3851 = _3847 & _3850;
    assign _3854 = _3851 ? _3853 : _3840;
    assign _3844 = f_changed[1:1];
    assign _3845 = ~ _3844;
    assign _3843 = f_chg_now[1:1];
    assign _3846 = _3843 & _3845;
    assign _3856 = _3846 ? _2230 : _3854;
    assign _3837 = _565 == _3566;
    assign _3842 = _3837 ? _2189 : _3840;
    assign _3836 = _565 == _3004;
    assign _3857 = _3836 ? _3856 : _3842;
    assign _114 = _3857;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3840 <= _2189;
        else
            _3840 <= _114;
    end
    assign _4031 = f_watch[1:1];
    assign _4030 = f_changed[1:1];
    assign _4032 = _4030 & _4031;
    assign _4034 = _4032 ? _3840 : _2189;
    assign _4040 = _4034 < _4039;
    assign _4041 = _4040 ? _4039 : _4034;
    assign _3875 = _3862 + _2230;
    assign _3871 = _3862 == _3345;
    assign _3872 = ~ _3871;
    assign _3869 = f_changed[2:2];
    assign _3873 = _3869 & _3872;
    assign _3876 = _3873 ? _3875 : _3862;
    assign _3866 = f_changed[2:2];
    assign _3867 = ~ _3866;
    assign _3865 = f_chg_now[2:2];
    assign _3868 = _3865 & _3867;
    assign _3878 = _3868 ? _2230 : _3876;
    assign _3859 = _565 == _3566;
    assign _3864 = _3859 ? _2189 : _3862;
    assign _3858 = _565 == _3004;
    assign _3879 = _3858 ? _3878 : _3864;
    assign _115 = _3879;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3862 <= _2189;
        else
            _3862 <= _115;
    end
    assign _4024 = f_watch[2:2];
    assign _4023 = f_changed[2:2];
    assign _4025 = _4023 & _4024;
    assign _4027 = _4025 ? _3862 : _2189;
    assign _3897 = _3884 + _2230;
    assign _3893 = _3884 == _3345;
    assign _3894 = ~ _3893;
    assign _3891 = f_changed[3:3];
    assign _3895 = _3891 & _3894;
    assign _3898 = _3895 ? _3897 : _3884;
    assign _3888 = f_changed[3:3];
    assign _3889 = ~ _3888;
    assign _3887 = f_chg_now[3:3];
    assign _3890 = _3887 & _3889;
    assign _3900 = _3890 ? _2230 : _3898;
    assign _3881 = _565 == _3566;
    assign _3886 = _3881 ? _2189 : _3884;
    assign _3880 = _565 == _3004;
    assign _3901 = _3880 ? _3900 : _3886;
    assign _116 = _3901;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3884 <= _2189;
        else
            _3884 <= _116;
    end
    assign _4019 = f_watch[3:3];
    assign _4018 = f_changed[3:3];
    assign _4020 = _4018 & _4019;
    assign _4022 = _4020 ? _3884 : _2189;
    assign _4028 = _4022 < _4027;
    assign _4029 = _4028 ? _4027 : _4022;
    assign _4042 = _4029 < _4041;
    assign _4043 = _4042 ? _4041 : _4029;
    assign _3919 = _3906 + _2230;
    assign _3915 = _3906 == _3345;
    assign _3916 = ~ _3915;
    assign _3913 = f_changed[4:4];
    assign _3917 = _3913 & _3916;
    assign _3920 = _3917 ? _3919 : _3906;
    assign _3910 = f_changed[4:4];
    assign _3911 = ~ _3910;
    assign _3909 = f_chg_now[4:4];
    assign _3912 = _3909 & _3911;
    assign _3922 = _3912 ? _2230 : _3920;
    assign _3903 = _565 == _3566;
    assign _3908 = _3903 ? _2189 : _3906;
    assign _3902 = _565 == _3004;
    assign _3923 = _3902 ? _3922 : _3908;
    assign _117 = _3923;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3906 <= _2189;
        else
            _3906 <= _117;
    end
    assign _4010 = f_watch[4:4];
    assign _4009 = f_changed[4:4];
    assign _4011 = _4009 & _4010;
    assign _4013 = _4011 ? _3906 : _2189;
    assign _3941 = _3928 + _2230;
    assign _3937 = _3928 == _3345;
    assign _3938 = ~ _3937;
    assign _3935 = f_changed[5:5];
    assign _3939 = _3935 & _3938;
    assign _3942 = _3939 ? _3941 : _3928;
    assign _3932 = f_changed[5:5];
    assign _3933 = ~ _3932;
    assign _3931 = f_chg_now[5:5];
    assign _3934 = _3931 & _3933;
    assign _3944 = _3934 ? _2230 : _3942;
    assign _3925 = _565 == _3566;
    assign _3930 = _3925 ? _2189 : _3928;
    assign _3924 = _565 == _3004;
    assign _3945 = _3924 ? _3944 : _3930;
    assign _118 = _3945;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3928 <= _2189;
        else
            _3928 <= _118;
    end
    assign _4005 = f_watch[5:5];
    assign _4004 = f_changed[5:5];
    assign _4006 = _4004 & _4005;
    assign _4008 = _4006 ? _3928 : _2189;
    assign _4014 = _4008 < _4013;
    assign _4015 = _4014 ? _4013 : _4008;
    assign _3963 = _3950 + _2230;
    assign _3959 = _3950 == _3345;
    assign _3960 = ~ _3959;
    assign _3957 = f_changed[6:6];
    assign _3961 = _3957 & _3960;
    assign _3964 = _3961 ? _3963 : _3950;
    assign _3954 = f_changed[6:6];
    assign _3955 = ~ _3954;
    assign _3953 = f_chg_now[6:6];
    assign _3956 = _3953 & _3955;
    assign _3966 = _3956 ? _2230 : _3964;
    assign _3947 = _565 == _3566;
    assign _3952 = _3947 ? _2189 : _3950;
    assign _3946 = _565 == _3004;
    assign _3967 = _3946 ? _3966 : _3952;
    assign _119 = _3967;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3950 <= _2189;
        else
            _3950 <= _119;
    end
    assign _3998 = f_watch[6:6];
    assign _3997 = f_changed[6:6];
    assign _3999 = _3997 & _3998;
    assign _4001 = _3999 ? _3950 : _2189;
    assign _3985 = _3972 + _2230;
    assign _3981 = _3972 == _3345;
    assign _3982 = ~ _3981;
    assign _3979 = f_changed[7:7];
    assign _3983 = _3979 & _3982;
    assign _3986 = _3983 ? _3985 : _3972;
    assign _3976 = f_changed[7:7];
    assign _3977 = ~ _3976;
    assign _3975 = f_chg_now[7:7];
    assign _3978 = _3975 & _3977;
    assign _3988 = _3978 ? _2230 : _3986;
    assign _3969 = _565 == _3566;
    assign _3974 = _3969 ? _2189 : _3972;
    assign _3968 = _565 == _3004;
    assign _3989 = _3968 ? _3988 : _3974;
    assign _120 = _3989;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3972 <= _2189;
        else
            _3972 <= _120;
    end
    assign _3993 = f_watch[7:7];
    assign _3992 = f_changed[7:7];
    assign _3994 = _3992 & _3993;
    assign _3996 = _3994 ? _3972 : _2189;
    assign _4002 = _3996 < _4001;
    assign _4003 = _4002 ? _4001 : _3996;
    assign _4016 = _4003 < _4015;
    assign _4017 = _4016 ? _4015 : _4003;
    assign _4044 = _4017 < _4043;
    assign _4045 = _4044 ? _4043 : _4017;
    assign _4046 = f_unexp_now ? _4045 : _2189;
    assign _4095 = f_amb_now ? _4094 : _4046;
    assign _3990 = ts_reg[2:0];
    assign _4096 = _3990 < _4095;
    assign _4099 = _4096 ? ts_hi_m1 : _4097;
    assign _4101 = { _4099,
                     _4100 };
    assign _4102 = { _4101,
                     _2833,
                     _3053,
                     f_pins_s };
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4105 <= _4143;
        else
            _4105 <= _4102;
    end
    assign _121 = _4105;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4129 <= _4143;
        else
            if (_4128)
                _4129 <= _121;
    end
    assign _4122 = _4120 + _3004;
    assign _4112 = _122 + _2230;
    assign _4110 = _122 - _2230;
    assign _4113 = _3626 ? _4112 : _4110;
    assign _2810 = _122 == _2192;
    assign _3625 = ~ _2810;
    assign _3626 = _317 & _3625;
    assign _4108 = _3626 ^ _4107;
    assign _4114 = _4108 ? _4113 : _122;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4117 <= _2189;
        else
            _4117 <= _4114;
    end
    assign _122 = _4117;
    assign _3473 = _122 == _2189;
    assign _4106 = ~ _3473;
    assign _124 = host_vlog_pop;
    assign _4107 = _124 & _4106;
    assign _4123 = _4107 ? _4122 : _4120;
    assign _125 = _4123;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4120 <= _4126;
        else
            _4120 <= _125;
    end
    always @* begin
        case (_4120)
        0:
            _4148 = _4129;
        1:
            _4148 = _4135;
        2:
            _4148 = _4141;
        default:
            _4148 = _4147;
        endcase
    end
    assign _4360 = 5'b11111;
    assign _4361 = _128 == _4360;
    assign _4362 = _4154 & _4361;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4363 <= _1944;
        else
            if (_4362)
                _4363 <= _320;
    end
    assign _4354 = 5'b11110;
    assign _4355 = _128 == _4354;
    assign _4356 = _4154 & _4355;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4357 <= _1944;
        else
            if (_4356)
                _4357 <= _320;
    end
    assign _4348 = 5'b11101;
    assign _4349 = _128 == _4348;
    assign _4350 = _4154 & _4349;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4351 <= _1944;
        else
            if (_4350)
                _4351 <= _320;
    end
    assign _4342 = 5'b11100;
    assign _4343 = _128 == _4342;
    assign _4344 = _4154 & _4343;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4345 <= _1944;
        else
            if (_4344)
                _4345 <= _320;
    end
    assign _4336 = 5'b11011;
    assign _4337 = _128 == _4336;
    assign _4338 = _4154 & _4337;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4339 <= _1944;
        else
            if (_4338)
                _4339 <= _320;
    end
    assign _4330 = 5'b11010;
    assign _4331 = _128 == _4330;
    assign _4332 = _4154 & _4331;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4333 <= _1944;
        else
            if (_4332)
                _4333 <= _320;
    end
    assign _4324 = 5'b11001;
    assign _4325 = _128 == _4324;
    assign _4326 = _4154 & _4325;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4327 <= _1944;
        else
            if (_4326)
                _4327 <= _320;
    end
    assign _4318 = 5'b11000;
    assign _4319 = _128 == _4318;
    assign _4320 = _4154 & _4319;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4321 <= _1944;
        else
            if (_4320)
                _4321 <= _320;
    end
    assign _4312 = 5'b10111;
    assign _4313 = _128 == _4312;
    assign _4314 = _4154 & _4313;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4315 <= _1944;
        else
            if (_4314)
                _4315 <= _320;
    end
    assign _4306 = 5'b10110;
    assign _4307 = _128 == _4306;
    assign _4308 = _4154 & _4307;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4309 <= _1944;
        else
            if (_4308)
                _4309 <= _320;
    end
    assign _4300 = 5'b10101;
    assign _4301 = _128 == _4300;
    assign _4302 = _4154 & _4301;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4303 <= _1944;
        else
            if (_4302)
                _4303 <= _320;
    end
    assign _4294 = 5'b10100;
    assign _4295 = _128 == _4294;
    assign _4296 = _4154 & _4295;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4297 <= _1944;
        else
            if (_4296)
                _4297 <= _320;
    end
    assign _4288 = 5'b10011;
    assign _4289 = _128 == _4288;
    assign _4290 = _4154 & _4289;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4291 <= _1944;
        else
            if (_4290)
                _4291 <= _320;
    end
    assign _4282 = 5'b10010;
    assign _4283 = _128 == _4282;
    assign _4284 = _4154 & _4283;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4285 <= _1944;
        else
            if (_4284)
                _4285 <= _320;
    end
    assign _4276 = 5'b10001;
    assign _4277 = _128 == _4276;
    assign _4278 = _4154 & _4277;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4279 <= _1944;
        else
            if (_4278)
                _4279 <= _320;
    end
    assign _4270 = 5'b10000;
    assign _4271 = _128 == _4270;
    assign _4272 = _4154 & _4271;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4273 <= _1944;
        else
            if (_4272)
                _4273 <= _320;
    end
    assign _4264 = 5'b01111;
    assign _4265 = _128 == _4264;
    assign _4266 = _4154 & _4265;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4267 <= _1944;
        else
            if (_4266)
                _4267 <= _320;
    end
    assign _4258 = 5'b01110;
    assign _4259 = _128 == _4258;
    assign _4260 = _4154 & _4259;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4261 <= _1944;
        else
            if (_4260)
                _4261 <= _320;
    end
    assign _4252 = 5'b01101;
    assign _4253 = _128 == _4252;
    assign _4254 = _4154 & _4253;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4255 <= _1944;
        else
            if (_4254)
                _4255 <= _320;
    end
    assign _4246 = 5'b01100;
    assign _4247 = _128 == _4246;
    assign _4248 = _4154 & _4247;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4249 <= _1944;
        else
            if (_4248)
                _4249 <= _320;
    end
    assign _4240 = 5'b01011;
    assign _4241 = _128 == _4240;
    assign _4242 = _4154 & _4241;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4243 <= _1944;
        else
            if (_4242)
                _4243 <= _320;
    end
    assign _4234 = 5'b01010;
    assign _4235 = _128 == _4234;
    assign _4236 = _4154 & _4235;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4237 <= _1944;
        else
            if (_4236)
                _4237 <= _320;
    end
    assign _4228 = 5'b01001;
    assign _4229 = _128 == _4228;
    assign _4230 = _4154 & _4229;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4231 <= _1944;
        else
            if (_4230)
                _4231 <= _320;
    end
    assign _4222 = 5'b01000;
    assign _4223 = _128 == _4222;
    assign _4224 = _4154 & _4223;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4225 <= _1944;
        else
            if (_4224)
                _4225 <= _320;
    end
    assign _4216 = 5'b00111;
    assign _4217 = _128 == _4216;
    assign _4218 = _4154 & _4217;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4219 <= _1944;
        else
            if (_4218)
                _4219 <= _320;
    end
    assign _4210 = 5'b00110;
    assign _4211 = _128 == _4210;
    assign _4212 = _4154 & _4211;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4213 <= _1944;
        else
            if (_4212)
                _4213 <= _320;
    end
    assign _4204 = 5'b00101;
    assign _4205 = _128 == _4204;
    assign _4206 = _4154 & _4205;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4207 <= _1944;
        else
            if (_4206)
                _4207 <= _320;
    end
    assign _4198 = 5'b00100;
    assign _4199 = _128 == _4198;
    assign _4200 = _4154 & _4199;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4201 <= _1944;
        else
            if (_4200)
                _4201 <= _320;
    end
    assign _4192 = 5'b00011;
    assign _4193 = _128 == _4192;
    assign _4194 = _4154 & _4193;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4195 <= _1944;
        else
            if (_4194)
                _4195 <= _320;
    end
    assign _4186 = 5'b00010;
    assign _4187 = _128 == _4186;
    assign _4188 = _4154 & _4187;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4189 <= _1944;
        else
            if (_4188)
                _4189 <= _320;
    end
    assign _4181 = _128 == _3462;
    assign _4182 = _4154 & _4181;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4183 <= _1944;
        else
            if (_4182)
                _4183 <= _320;
    end
    assign _4161 = f_rx_rc[4:0];
    assign _4162 = _4160 + _4161;
    assign _4156 = _128 + _3462;
    assign _4157 = _4154 ? _4156 : _128;
    assign _4163 = _318 ? _4162 : _4157;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4166 <= _3460;
        else
            _4166 <= _4163;
    end
    assign _128 = _4166;
    assign _4175 = _128 == _3460;
    assign _4176 = _4154 & _4175;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4177 <= _1944;
        else
            if (_4176)
                _4177 <= _320;
    end
    assign _4170 = _4160 + _3462;
    assign _4171 = _4168 ? _4170 : _4160;
    assign _129 = _4171;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4160 <= _3460;
        else
            _4160 <= _129;
    end
    always @* begin
        case (_4160)
        0:
            _4364 = _4177;
        1:
            _4364 = _4183;
        2:
            _4364 = _4189;
        3:
            _4364 = _4195;
        4:
            _4364 = _4201;
        5:
            _4364 = _4207;
        6:
            _4364 = _4213;
        7:
            _4364 = _4219;
        8:
            _4364 = _4225;
        9:
            _4364 = _4231;
        10:
            _4364 = _4237;
        11:
            _4364 = _4243;
        12:
            _4364 = _4249;
        13:
            _4364 = _4255;
        14:
            _4364 = _4261;
        15:
            _4364 = _4267;
        16:
            _4364 = _4273;
        17:
            _4364 = _4279;
        18:
            _4364 = _4285;
        19:
            _4364 = _4291;
        20:
            _4364 = _4297;
        21:
            _4364 = _4303;
        22:
            _4364 = _4309;
        23:
            _4364 = _4315;
        24:
            _4364 = _4321;
        25:
            _4364 = _4327;
        26:
            _4364 = _4333;
        27:
            _4364 = _4339;
        28:
            _4364 = _4345;
        29:
            _4364 = _4351;
        30:
            _4364 = _4357;
        default:
            _4364 = _4363;
        endcase
    end
    assign _4365 = 32'b00000000000000000000000000000001;
    assign _4366 = ts_reg + _4365;
    assign _133 = _4366;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            ts_reg <= _3049;
        else
            ts_reg <= _133;
    end
    assign _3051 = { _3034,
                     f_unexp_now };
    assign _3053 = f_amb_now ? _4126 : _3051;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3056 <= _4126;
        else
            _3056 <= _3053;
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3046 <= _1890;
        else
            _3046 <= f_viol_now;
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3059 <= _4126;
        else
            _3059 <= f_winner;
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3020 <= _1890;
        else
            _3020 <= _1693;
    end
    assign _4367 = _660[60:60];
    assign _4368 = f_in_eval & _4367;
    assign _4369 = ~ _1746;
    assign _4432 = _146 & _2965;
    assign _4433 = ~ _4432;
    assign _4388 = _660[23:16];
    assign _4386 = _1181[86:79];
    assign _4385 = _1175[86:79];
    assign _4384 = _1169[86:79];
    assign _4383 = _581[86:79];
    always @* begin
        case (f_winner)
        0:
            _4387 = _4383;
        1:
            _4387 = _4384;
        2:
            _4387 = _4385;
        default:
            _4387 = _4386;
        endcase
    end
    assign _4389 = f_entry_now ? _4388 : _4387;
    assign _4390 = _4389 & f_a_mask;
    assign _4381 = ~ f_a_mask;
    assign _4382 = f_poe & _4381;
    assign _4391 = _4382 | _4390;
    assign _4426 = _4391 | _4425;
    assign _4427 = _4373 ? _4426 : f_poe;
    assign _4429 = _531 ? _1944 : _4427;
    assign _4431 = f_start_ok ? _1944 : _4429;
    assign _143 = _4431;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_poe <= _1944;
        else
            f_poe <= _143;
    end
    assign _4434 = f_poe & _4433;
    assign _146 = host_open_drain;
    assign _7242 = ~ _146;
    always @* begin
        case (_2954)
        0:
            _2963 = f_lane0_ck;
        1:
            _2963 = f_lane1_ck;
        default:
            _2963 = _2955;
        endcase
    end
    assign _2961 = f_lane1_out & _2955;
    assign _2960 = ~ f_lane1_out;
    assign _2958 = ~ f_lane0_out;
    assign _2959 = _2958 & _2955;
    assign _2957 = f_lane0_out & _2955;
    assign _2956 = ~ f_lane0_out;
    assign _2955 = f_pout[0:0];
    assign _2954 = _541[2:0];
    always @* begin
        case (_2954)
        0:
            _2962 = _2955;
        1:
            _2962 = f_lane0_out;
        2:
            _2962 = _2956;
        3:
            _2962 = _2957;
        4:
            _2962 = _2959;
        5:
            _2962 = f_lane1_out;
        6:
            _2962 = _2960;
        default:
            _2962 = _2961;
        endcase
    end
    assign _2953 = _543[0:0];
    assign _2964 = _2953 ? _2963 : _2962;
    always @* begin
        case (_2942)
        0:
            _2951 = f_lane0_ck;
        1:
            _2951 = f_lane1_ck;
        default:
            _2951 = _2943;
        endcase
    end
    assign _2949 = f_lane1_out & _2943;
    assign _2948 = ~ f_lane1_out;
    assign _2946 = ~ f_lane0_out;
    assign _2947 = _2946 & _2943;
    assign _2945 = f_lane0_out & _2943;
    assign _2944 = ~ f_lane0_out;
    assign _2943 = f_pout[1:1];
    assign _2942 = _541[5:3];
    always @* begin
        case (_2942)
        0:
            _2950 = _2943;
        1:
            _2950 = f_lane0_out;
        2:
            _2950 = _2944;
        3:
            _2950 = _2945;
        4:
            _2950 = _2947;
        5:
            _2950 = f_lane1_out;
        6:
            _2950 = _2948;
        default:
            _2950 = _2949;
        endcase
    end
    assign _2941 = _543[1:1];
    assign _2952 = _2941 ? _2951 : _2950;
    always @* begin
        case (_2930)
        0:
            _2939 = f_lane0_ck;
        1:
            _2939 = f_lane1_ck;
        default:
            _2939 = _2931;
        endcase
    end
    assign _2937 = f_lane1_out & _2931;
    assign _2936 = ~ f_lane1_out;
    assign _2934 = ~ f_lane0_out;
    assign _2935 = _2934 & _2931;
    assign _2933 = f_lane0_out & _2931;
    assign _2932 = ~ f_lane0_out;
    assign _2931 = f_pout[2:2];
    assign _2930 = _541[8:6];
    always @* begin
        case (_2930)
        0:
            _2938 = _2931;
        1:
            _2938 = f_lane0_out;
        2:
            _2938 = _2932;
        3:
            _2938 = _2933;
        4:
            _2938 = _2935;
        5:
            _2938 = f_lane1_out;
        6:
            _2938 = _2936;
        default:
            _2938 = _2937;
        endcase
    end
    assign _2929 = _543[2:2];
    assign _2940 = _2929 ? _2939 : _2938;
    always @* begin
        case (_2918)
        0:
            _2927 = f_lane0_ck;
        1:
            _2927 = f_lane1_ck;
        default:
            _2927 = _2919;
        endcase
    end
    assign _2925 = f_lane1_out & _2919;
    assign _2924 = ~ f_lane1_out;
    assign _2922 = ~ f_lane0_out;
    assign _2923 = _2922 & _2919;
    assign _2921 = f_lane0_out & _2919;
    assign _2920 = ~ f_lane0_out;
    assign _2919 = f_pout[3:3];
    assign _2918 = _541[11:9];
    always @* begin
        case (_2918)
        0:
            _2926 = _2919;
        1:
            _2926 = f_lane0_out;
        2:
            _2926 = _2920;
        3:
            _2926 = _2921;
        4:
            _2926 = _2923;
        5:
            _2926 = f_lane1_out;
        6:
            _2926 = _2924;
        default:
            _2926 = _2925;
        endcase
    end
    assign _2917 = _543[3:3];
    assign _2928 = _2917 ? _2927 : _2926;
    always @* begin
        case (_2906)
        0:
            _2915 = f_lane0_ck;
        1:
            _2915 = f_lane1_ck;
        default:
            _2915 = _2907;
        endcase
    end
    assign _2913 = f_lane1_out & _2907;
    assign _2912 = ~ f_lane1_out;
    assign _2910 = ~ f_lane0_out;
    assign _2911 = _2910 & _2907;
    assign _2909 = f_lane0_out & _2907;
    assign _2908 = ~ f_lane0_out;
    assign _2907 = f_pout[4:4];
    assign _2906 = _541[14:12];
    always @* begin
        case (_2906)
        0:
            _2914 = _2907;
        1:
            _2914 = f_lane0_out;
        2:
            _2914 = _2908;
        3:
            _2914 = _2909;
        4:
            _2914 = _2911;
        5:
            _2914 = f_lane1_out;
        6:
            _2914 = _2912;
        default:
            _2914 = _2913;
        endcase
    end
    assign _2905 = _543[4:4];
    assign _2916 = _2905 ? _2915 : _2914;
    always @* begin
        case (_2894)
        0:
            _2903 = f_lane0_ck;
        1:
            _2903 = f_lane1_ck;
        default:
            _2903 = _2895;
        endcase
    end
    assign _2901 = f_lane1_out & _2895;
    assign _2900 = ~ f_lane1_out;
    assign _2898 = ~ f_lane0_out;
    assign _2899 = _2898 & _2895;
    assign _2897 = f_lane0_out & _2895;
    assign _2896 = ~ f_lane0_out;
    assign _2895 = f_pout[5:5];
    assign _2894 = _541[17:15];
    always @* begin
        case (_2894)
        0:
            _2902 = _2895;
        1:
            _2902 = f_lane0_out;
        2:
            _2902 = _2896;
        3:
            _2902 = _2897;
        4:
            _2902 = _2899;
        5:
            _2902 = f_lane1_out;
        6:
            _2902 = _2900;
        default:
            _2902 = _2901;
        endcase
    end
    assign _2893 = _543[5:5];
    assign _2904 = _2893 ? _2903 : _2902;
    always @* begin
        case (_2882)
        0:
            _2891 = f_lane0_ck;
        1:
            _2891 = f_lane1_ck;
        default:
            _2891 = _2883;
        endcase
    end
    assign _2889 = f_lane1_out & _2883;
    assign _2888 = ~ f_lane1_out;
    assign _2886 = ~ f_lane0_out;
    assign _2887 = _2886 & _2883;
    assign _2885 = f_lane0_out & _2883;
    assign _2884 = ~ f_lane0_out;
    assign _2883 = f_pout[6:6];
    assign _2882 = _541[20:18];
    always @* begin
        case (_2882)
        0:
            _2890 = _2883;
        1:
            _2890 = f_lane0_out;
        2:
            _2890 = _2884;
        3:
            _2890 = _2885;
        4:
            _2890 = _2887;
        5:
            _2890 = f_lane1_out;
        6:
            _2890 = _2888;
        default:
            _2890 = _2889;
        endcase
    end
    assign _2881 = _543[6:6];
    assign _2892 = _2881 ? _2891 : _2890;
    assign _4453 = _2702 & _148;
    assign _148 = host_lane1_cpha;
    assign _4451 = ~ _148;
    assign _4452 = f_strobe1 ? _4451 : _2877;
    assign _4454 = _4442 ? _4453 : _4452;
    assign _4456 = _4437 ? _1890 : _4454;
    assign _149 = _4456;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2877 <= _1890;
        else
            _2877 <= _149;
    end
    assign _151 = host_lane1_cpol;
    assign f_lane1_ck = _151 ^ _2877;
    assign _4475 = _2576 & _153;
    assign _153 = host_lane0_cpha;
    assign _4473 = ~ _153;
    assign _4474 = f_strobe0 ? _4473 : _2873;
    assign _4476 = _4464 ? _4475 : _4474;
    assign _4478 = _4459 ? _1890 : _4476;
    assign _154 = _4478;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2873 <= _1890;
        else
            _2873 <= _154;
    end
    assign _156 = host_lane0_cpol;
    assign f_lane0_ck = _156 ^ _2873;
    always @* begin
        case (_2859)
        0:
            _2879 = f_lane0_ck;
        1:
            _2879 = f_lane1_ck;
        default:
            _2879 = _2863;
        endcase
    end
    assign _2869 = f_lane1_out & _2863;
    assign _2868 = ~ f_lane1_out;
    assign _2866 = ~ f_lane0_out;
    assign _2867 = _2866 & _2863;
    assign _2865 = f_lane0_out & _2863;
    assign _2864 = ~ f_lane0_out;
    assign _7233 = _7232[3:0];
    assign _7235 = { _7233,
                     _1846 };
    assign _7229 = _7228[5:0];
    assign _7231 = { _7229,
                     _4126 };
    assign _7225 = f_tx_sr[6:0];
    assign _7227 = { _7225,
                     _1890 };
    assign _7224 = f_w_tx_pin[0:0];
    assign _7228 = _7224 ? _7227 : f_tx_sr;
    assign _7223 = f_w_tx_pin[1:1];
    assign _7232 = _7223 ? _7231 : _7228;
    assign _7222 = f_w_tx_pin[2:2];
    assign _7236 = _7222 ? _7235 : _7232;
    assign _7237 = _7236 & _4425;
    assign _4421 = _4420[3:0];
    assign _4423 = { _4421,
                     _1846 };
    assign _4417 = _4416[5:0];
    assign _4419 = { _4417,
                     _4126 };
    assign _4413 = _4412[6:0];
    assign _4415 = { _4413,
                     _1890 };
    assign _4410 = 8'b00001111;
    assign _4409 = 8'b00000011;
    always @* begin
        case (_4407)
        0:
            _4412 = _2622;
        1:
            _4412 = _4409;
        2:
            _4412 = _4410;
        default:
            _4412 = _2618;
        endcase
    end
    assign _4402 = f_w_tx_pin[0:0];
    assign _4416 = _4402 ? _4415 : _4412;
    assign _4401 = f_w_tx_pin[1:1];
    assign _4420 = _4401 ? _4419 : _4416;
    assign _4400 = f_w_tx_pin[2:2];
    assign _4424 = _4400 ? _4423 : _4420;
    assign _4392 = ~ f_entry_now;
    assign f_a_tx_en = _4392 & _1865;
    assign _4425 = f_a_tx_en ? _4424 : _1944;
    assign _7220 = ~ _4425;
    assign _7216 = _660[15:8];
    assign _7214 = _1181[78:71];
    assign _7213 = _1175[78:71];
    assign _7212 = _1169[78:71];
    assign _7211 = _581[78:71];
    always @* begin
        case (f_winner)
        0:
            _7215 = _7211;
        1:
            _7215 = _7212;
        2:
            _7215 = _7213;
        default:
            _7215 = _7214;
        endcase
    end
    assign _7217 = f_entry_now ? _7216 : _7215;
    assign _7218 = _7217 & f_a_mask;
    assign _4379 = _660[7:0];
    assign _4377 = _1181[70:63];
    assign _4376 = _1175[70:63];
    assign _4375 = _1169[70:63];
    assign _4374 = _581[70:63];
    always @* begin
        case (f_winner)
        0:
            _4378 = _4374;
        1:
            _4378 = _4375;
        2:
            _4378 = _4376;
        default:
            _4378 = _4377;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4379 : _4378;
    assign _7209 = ~ f_a_mask;
    assign _7210 = f_pout & _7209;
    assign _7219 = _7210 | _7218;
    assign _7221 = _7219 & _7220;
    assign _7238 = _7221 | _7237;
    assign _4371 = _1110 == _4126;
    assign f_drive = _4371 | _1112;
    assign _4373 = f_act_en & f_drive;
    assign _7239 = _4373 ? _7238 : f_pout;
    assign _158 = host_cover_en;
    assign _160 = host_trace_en;
    assign _560 = _160 & _158;
    assign _561 = ~ _560;
    assign _556 = { gnd,
                    _243 };
    assign _557 = _556 < _554;
    assign _551 = { gnd,
                    _241 };
    assign _555 = _551 < _554;
    assign _558 = _555 & _557;
    assign _162 = host_crc_expect;
    assign _7202 = 32'b11111111111111111111111111111111;
    assign _4593 = 32'b11101101101110001000001100100000;
    assign _4591 = _4585[31:1];
    assign _4592 = { _1890,
                     _4591 };
    assign _4594 = _4592 ^ _4593;
    assign _4588 = _4585[31:1];
    assign _4589 = { _1890,
                     _4588 };
    assign _4581 = _4575[31:1];
    assign _4582 = { _1890,
                     _4581 };
    assign _4584 = _4582 ^ _4593;
    assign _4578 = _4575[31:1];
    assign _4579 = { _1890,
                     _4578 };
    assign _4571 = _4565[31:1];
    assign _4572 = { _1890,
                     _4571 };
    assign _4574 = _4572 ^ _4593;
    assign _4568 = _4565[31:1];
    assign _4569 = { _1890,
                     _4568 };
    assign _4561 = _4555[31:1];
    assign _4562 = { _1890,
                     _4561 };
    assign _4564 = _4562 ^ _4593;
    assign _4558 = _4555[31:1];
    assign _4559 = { _1890,
                     _4558 };
    assign _4551 = _4545[31:1];
    assign _4552 = { _1890,
                     _4551 };
    assign _4554 = _4552 ^ _4593;
    assign _4548 = _4545[31:1];
    assign _4549 = { _1890,
                     _4548 };
    assign _4541 = _4535[31:1];
    assign _4542 = { _1890,
                     _4541 };
    assign _4544 = _4542 ^ _4593;
    assign _4538 = _4535[31:1];
    assign _4539 = { _1890,
                     _4538 };
    assign _4531 = _4525[31:1];
    assign _4532 = { _1890,
                     _4531 };
    assign _4534 = _4532 ^ _4593;
    assign _4528 = _4525[31:1];
    assign _4529 = { _1890,
                     _4528 };
    assign _4521 = _4515[31:1];
    assign _4522 = { _1890,
                     _4521 };
    assign _4524 = _4522 ^ _4593;
    assign _4518 = _4515[31:1];
    assign _4519 = { _1890,
                     _4518 };
    assign _4512 = _510[127:120];
    assign _4511 = _510[119:112];
    assign _4510 = _510[111:104];
    assign _4509 = _510[103:96];
    assign _4508 = _510[95:88];
    assign _4507 = _510[87:80];
    assign _4506 = _510[79:72];
    assign _4505 = _510[71:64];
    assign _4504 = _510[63:56];
    assign _4503 = _510[55:48];
    assign _4502 = _510[47:40];
    assign _4501 = _510[39:32];
    assign _4500 = _510[31:24];
    assign _4499 = _510[23:16];
    assign _4498 = _510[15:8];
    assign _4497 = _510[7:0];
    assign _4494 = f_sw_cnt[3:0];
    assign _4496 = _4494 - _1852;
    always @* begin
        case (_4496)
        0:
            _4513 = _4497;
        1:
            _4513 = _4498;
        2:
            _4513 = _4499;
        3:
            _4513 = _4500;
        4:
            _4513 = _4501;
        5:
            _4513 = _4502;
        6:
            _4513 = _4503;
        7:
            _4513 = _4504;
        8:
            _4513 = _4505;
        9:
            _4513 = _4506;
        10:
            _4513 = _4507;
        11:
            _4513 = _4508;
        12:
            _4513 = _4509;
        13:
            _4513 = _4510;
        14:
            _4513 = _4511;
        default:
            _4513 = _4512;
        endcase
    end
    assign _4514 = { _3479,
                     _4513 };
    assign _4491 = f_sw_cnt == _3510;
    assign _4492 = ~ _4491;
    assign _4596 = _4492 ? _4595 : _4486;
    assign _4486 = _4481 ? _7202 : _4484;
    assign _4597 = f_sweeping ? _4596 : _4486;
    assign _163 = _4597;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4484 <= _7202;
        else
            _4484 <= _163;
    end
    assign _4515 = _4484 ^ _4514;
    assign _4516 = _4515[0:0];
    assign _4525 = _4516 ? _4524 : _4519;
    assign _4526 = _4525[0:0];
    assign _4535 = _4526 ? _4534 : _4529;
    assign _4536 = _4535[0:0];
    assign _4545 = _4536 ? _4544 : _4539;
    assign _4546 = _4545[0:0];
    assign _4555 = _4546 ? _4554 : _4549;
    assign _4556 = _4555[0:0];
    assign _4565 = _4556 ? _4564 : _4559;
    assign _4566 = _4565[0:0];
    assign _4575 = _4566 ? _4574 : _4569;
    assign _4576 = _4575[0:0];
    assign _4585 = _4576 ? _4584 : _4579;
    assign _4586 = _4585[0:0];
    assign _4595 = _4586 ? _4594 : _4589;
    assign _7203 = _4595 ^ _7202;
    assign f_sw_match = _7203 == _162;
    assign _7205 = f_sw_last ? f_sw_match : _7201;
    assign _7207 = _7189 ? _1890 : _7205;
    assign _7196 = f_store_we | _165;
    assign _7197 = _7196 | f_spec_we;
    assign _7199 = _7197 ? _1890 : f_image_valid;
    assign _7201 = _4481 ? _1890 : _7199;
    assign f_sw_last = f_sw_cnt == _1730;
    assign _7192 = f_sw_last ? _1890 : _7185;
    assign _165 = host_crc_expect_we;
    assign _7186 = _538 | _509;
    assign _7187 = _7186 | _165;
    assign _7188 = _7187 | f_spec_we;
    assign _7189 = f_sweeping & _7188;
    assign _7194 = _7189 ? _1890 : _7192;
    assign _4480 = ~ f_sweeping;
    assign _7178 = f_entry_now ? _3566 : _565;
    assign _7174 = _5649 ? _3004 : _565;
    assign _7165 = f_policy == _2976;
    assign _7167 = _7165 ? _4126 : _565;
    assign _7164 = f_policy == _3566;
    assign _7169 = _7164 ? _3004 : _7167;
    assign _7163 = f_policy == _4126;
    assign _7171 = _7163 ? _4126 : _7169;
    assign _7172 = f_viol_now ? _7171 : _565;
    assign _1688 = f_chgmask3 & f_multi_eff;
    assign _1690 = _1688 == _1944;
    assign _1681 = _1633 == _3492;
    assign _1676 = 16'b0000000000000000;
    assign _1677 = _1633 == _1676;
    assign _1678 = _1677 & _1658;
    assign _1675 = _1555 == _1629;
    assign _1679 = _1675 | _1678;
    assign _1682 = _1554 ? _1681 : _1679;
    assign _1672 = _1139[3:0];
    assign _1674 = _1672 == _1846;
    assign _1683 = _1674 | _1682;
    assign _1670 = _1633 == _3492;
    assign _1666 = _1633 == _1676;
    assign _1667 = _1666 & _1658;
    assign _1664 = _1555 == _1629;
    assign _1668 = _1664 | _1667;
    assign _1671 = _1554 ? _1670 : _1668;
    assign _1662 = _1615 == _3492;
    assign _1657 = { _3510,
                     f_adjage3 };
    assign _1658 = _1552 < _1657;
    assign _1652 = _1615 == _1676;
    assign _1659 = _1652 & _1658;
    assign _1650 = _1555 == _1612;
    assign _1660 = _1650 | _1659;
    assign _1663 = _1554 ? _1662 : _1660;
    assign _1649 = _1181[104:103];
    always @* begin
        case (_1649)
        0:
            _1684 = vdd;
        1:
            _1684 = _1663;
        2:
            _1684 = _1671;
        default:
            _1684 = _1683;
        endcase
    end
    assign _1648 = ~ _1112;
    assign _1685 = _1648 | _1684;
    assign _1641 = _1181[62:62];
    assign _1640 = _1638 == _1846;
    assign _1642 = _1640 & _1641;
    assign _1643 = _1642 & f_tx_last;
    assign _1644 = ~ _1643;
    assign _1638 = _1181[61:58];
    always @* begin
        case (_1638)
        0:
            _1645 = _1644;
        1:
            _1645 = _995;
        2:
            _1645 = _999;
        3:
            _1645 = _1003;
        4:
            _1645 = f_tx_empty;
        5:
            _1645 = _1007;
        6:
            _1645 = f_flag6;
        7:
            _1645 = f_match_a;
        8:
            _1645 = _1059;
        9:
            _1645 = _1062;
        10:
            _1645 = _1065;
        11:
            _1645 = _1068;
        12:
            _1645 = _1073;
        13:
            _1645 = f_flag13;
        14:
            _1645 = _1096;
        default:
            _1645 = f_flag15;
        endcase
    end
    assign _1646 = _1645 ^ _1641;
    assign _1633 = _1181[57:42];
    assign _1635 = _1633 == _3492;
    assign _1628 = 17'b00000000000000000;
    assign _1623 = _510[73:58];
    assign _1622 = _570[73:58];
    assign _1620 = f_beat == _2192;
    assign _1621 = f_in_fetch & _1620;
    assign _1624 = _1621 ? _1623 : _1622;
    assign _1625 = { gnd,
                     _1624 };
    assign _1626 = _1625 + _1608;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1629 <= _1628;
        else
            _1629 <= _1626;
    end
    assign _1630 = _1629 < _1555;
    assign _1631 = ~ _1630;
    assign _1615 = _1181[41:26];
    assign _1617 = _1615 == _1676;
    assign _1563 = 14'b00000000000000;
    assign _1608 = { _1563,
                     _1607 };
    assign _1560 = _510[57:42];
    assign _1559 = _570[57:42];
    assign _1557 = f_beat == _2192;
    assign _1558 = f_in_fetch & _1557;
    assign _1561 = _1558 ? _1560 : _1559;
    assign _1562 = { gnd,
                     _1561 };
    assign _1609 = _1562 + _1608;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1612 <= _1628;
        else
            _1612 <= _1609;
    end
    assign _1555 = { gnd,
                     _1552 };
    assign _1613 = _1555 < _1612;
    assign _1614 = ~ _1613;
    assign _1618 = _1614 | _1617;
    assign _1632 = _1618 & _1631;
    assign _1551 = _1181[25:24];
    always @* begin
        case (_1551)
        0:
            _1552 = f_clk0;
        1:
            _1552 = _624;
        2:
            _1552 = _627;
        default:
            _1552 = _627;
        endcase
    end
    assign _1554 = _1552 == _3492;
    assign _1636 = _1554 ? _1635 : _1632;
    assign _1545 = f_changed_all & f_chgmask3;
    assign _1547 = _1545 == _1944;
    assign _1548 = ~ _1547;
    assign _1544 = f_chgmask3 == _1944;
    assign _1549 = _1544 | _1548;
    assign _1538 = _1181[7:0];
    assign _1536 = _1181[15:8];
    assign _1537 = f_pins_s ^ _1536;
    assign _1539 = _1537 & _1538;
    assign _1541 = _1539 == _1944;
    assign _1542 = f_valid3 & _1541;
    assign _1550 = _1542 & _1549;
    assign _1637 = _1550 & _1636;
    assign _1647 = _1637 & _1646;
    assign _1686 = _1647 & _1685;
    assign _1687 = f_in_eval & _1686;
    assign _1691 = _1687 & _1690;
    assign f_fire3 = _1691 & _1196;
    assign _1161 = f_chgmask0 & f_multi_eff;
    assign _1163 = _1161 == _1944;
    assign _1149 = _976 == _3492;
    assign _1145 = _976 == _1676;
    assign _1146 = _1145 & _1123;
    assign _1143 = _631 == _972;
    assign _1147 = _1143 | _1146;
    assign _1150 = _630 ? _1149 : _1147;
    assign _1140 = _1139[3:0];
    assign _1142 = _1140 == _1846;
    assign _1151 = _1142 | _1150;
    assign _1135 = _976 == _3492;
    assign _1131 = _976 == _1676;
    assign _1132 = _1131 & _1123;
    assign _1129 = _631 == _972;
    assign _1133 = _1129 | _1132;
    assign _1136 = _630 ? _1135 : _1133;
    assign _1127 = _958 == _3492;
    assign _1122 = { _3510,
                     f_adjage0 };
    assign _1123 = _628 < _1122;
    assign _1117 = _958 == _1676;
    assign _1124 = _1117 & _1123;
    assign _1115 = _631 == _955;
    assign _1125 = _1115 | _1124;
    assign _1128 = _630 ? _1127 : _1125;
    assign _1114 = _581[104:103];
    always @* begin
        case (_1114)
        0:
            _1152 = vdd;
        1:
            _1152 = _1128;
        2:
            _1152 = _1136;
        default:
            _1152 = _1151;
        endcase
    end
    assign _1113 = ~ _1112;
    assign _1153 = _1113 | _1152;
    assign _984 = _581[62:62];
    assign _983 = _981 == _1846;
    assign _985 = _983 & _984;
    assign _989 = _985 & f_tx_last;
    assign _990 = ~ _989;
    assign _981 = _581[61:58];
    always @* begin
        case (_981)
        0:
            _1105 = _990;
        1:
            _1105 = _995;
        2:
            _1105 = _999;
        3:
            _1105 = _1003;
        4:
            _1105 = f_tx_empty;
        5:
            _1105 = _1007;
        6:
            _1105 = f_flag6;
        7:
            _1105 = f_match_a;
        8:
            _1105 = _1059;
        9:
            _1105 = _1062;
        10:
            _1105 = _1065;
        11:
            _1105 = _1068;
        12:
            _1105 = _1073;
        13:
            _1105 = f_flag13;
        14:
            _1105 = _1096;
        default:
            _1105 = f_flag15;
        endcase
    end
    assign _1106 = _1105 ^ _984;
    assign _976 = _581[57:42];
    assign _978 = _976 == _3492;
    assign _966 = _510[121:106];
    assign _965 = _579[121:106];
    assign _963 = f_beat == _2230;
    assign _964 = f_in_fetch & _963;
    assign _967 = _964 ? _966 : _965;
    assign _968 = { gnd,
                    _967 };
    assign _969 = _968 + _951;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _972 <= _1628;
        else
            _972 <= _969;
    end
    assign _973 = _972 < _631;
    assign _974 = ~ _973;
    assign _958 = _581[41:26];
    assign _960 = _958 == _1676;
    assign _951 = { _1563,
                    _950 };
    assign _641 = _510[105:90];
    assign _640 = _579[105:90];
    assign _638 = f_beat == _2230;
    assign _639 = f_in_fetch & _638;
    assign _642 = _639 ? _641 : _640;
    assign _643 = { gnd,
                    _642 };
    assign _952 = _643 + _951;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _955 <= _1628;
        else
            _955 <= _952;
    end
    assign _631 = { gnd,
                    _628 };
    assign _956 = _631 < _955;
    assign _957 = ~ _956;
    assign _961 = _957 | _960;
    assign _975 = _961 & _974;
    assign _618 = _581[25:24];
    always @* begin
        case (_618)
        0:
            _628 = f_clk0;
        1:
            _628 = _624;
        2:
            _628 = _627;
        default:
            _628 = _627;
        endcase
    end
    assign _630 = _628 == _3492;
    assign _979 = _630 ? _978 : _975;
    assign _612 = f_changed_all & f_chgmask0;
    assign _614 = _612 == _1944;
    assign _615 = ~ _614;
    assign _598 = f_chgmask0 == _1944;
    assign _616 = _598 | _615;
    assign _591 = _581[7:0];
    assign _589 = _581[15:8];
    assign _590 = f_pins_s ^ _589;
    assign _592 = _590 & _591;
    assign _594 = _592 == _1944;
    assign _569 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _7148 = f_beat + _2230;
    assign _7144 = _5649 ? _2189 : f_beat;
    assign _7139 = f_policy == _3566;
    assign _7141 = _7139 ? _2189 : f_beat;
    assign _3037 = f_changed_all & f_watch;
    assign _3039 = _3037 == _1944;
    assign _3040 = ~ _3039;
    assign _3035 = ~ _1693;
    assign _3036 = f_in_eval & _3035;
    assign f_unexp_now = _3036 & _3040;
    assign _4601 = ~ f_amb_now;
    assign _4602 = _3034 & _4601;
    assign _4604 = _4602 ? _1892 : _4600;
    assign _4605 = _1693 ? _4600 : _4604;
    assign _4600 = f_act_en ? _1890 : _3032;
    assign _4598 = _565 == _3566;
    assign _4606 = _4598 ? _4605 : _4600;
    assign _166 = _4606;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _3032 <= _1890;
        else
            _3032 <= _166;
    end
    assign _3033 = ~ _3032;
    assign _7133 = { _3510,
                     _5553 };
    assign _7129 = f_pre_fix & f_tick;
    assign _7128 = 15'b000000000000000;
    assign _7130 = { _7128,
                     _7129 };
    assign _7125 = 16'b0000000000000001;
    assign _7126 = f_clk0 + _7125;
    assign _7122 = f_clk0 == _3492;
    assign _7123 = ~ _7122;
    assign _7124 = f_tick & _7123;
    assign _7127 = _7124 ? _7126 : f_clk0;
    assign _7119 = f_ent_rst[0:0];
    assign _7120 = f_pre_fix & _7119;
    assign _7131 = _7120 ? _7130 : _7127;
    assign _5530 = _660[26:24];
    assign _5528 = _1181[93:91];
    assign _5527 = _1175[93:91];
    assign _5526 = _1169[93:91];
    assign _5525 = _581[93:91];
    assign _1507 = f_chgmask2 & f_multi_eff;
    assign _1509 = _1507 == _1944;
    assign _1500 = _1452 == _3492;
    assign _1496 = _1452 == _1676;
    assign _1497 = _1496 & _1477;
    assign _1494 = _1374 == _1448;
    assign _1498 = _1494 | _1497;
    assign _1501 = _1373 ? _1500 : _1498;
    assign _1491 = _1139[3:0];
    assign _1493 = _1491 == _1846;
    assign _1502 = _1493 | _1501;
    assign _1489 = _1452 == _3492;
    assign _1485 = _1452 == _1676;
    assign _1486 = _1485 & _1477;
    assign _1483 = _1374 == _1448;
    assign _1487 = _1483 | _1486;
    assign _1490 = _1373 ? _1489 : _1487;
    assign _1481 = _1434 == _3492;
    assign _1476 = { _3510,
                     f_adjage2 };
    assign _1477 = _1371 < _1476;
    assign _1471 = _1434 == _1676;
    assign _1478 = _1471 & _1477;
    assign _1469 = _1374 == _1431;
    assign _1479 = _1469 | _1478;
    assign _1482 = _1373 ? _1481 : _1479;
    assign _1468 = _1175[104:103];
    always @* begin
        case (_1468)
        0:
            _1503 = vdd;
        1:
            _1503 = _1482;
        2:
            _1503 = _1490;
        default:
            _1503 = _1502;
        endcase
    end
    assign _1467 = ~ _1112;
    assign _1504 = _1467 | _1503;
    assign _1460 = _1175[62:62];
    assign _1459 = _1457 == _1846;
    assign _1461 = _1459 & _1460;
    assign _1462 = _1461 & f_tx_last;
    assign _1463 = ~ _1462;
    assign _1457 = _1175[61:58];
    always @* begin
        case (_1457)
        0:
            _1464 = _1463;
        1:
            _1464 = _995;
        2:
            _1464 = _999;
        3:
            _1464 = _1003;
        4:
            _1464 = f_tx_empty;
        5:
            _1464 = _1007;
        6:
            _1464 = f_flag6;
        7:
            _1464 = f_match_a;
        8:
            _1464 = _1059;
        9:
            _1464 = _1062;
        10:
            _1464 = _1065;
        11:
            _1464 = _1068;
        12:
            _1464 = _1073;
        13:
            _1464 = f_flag13;
        14:
            _1464 = _1096;
        default:
            _1464 = f_flag15;
        endcase
    end
    assign _1465 = _1464 ^ _1460;
    assign _1452 = _1175[57:42];
    assign _1454 = _1452 == _3492;
    assign _1442 = _510[89:74];
    assign _1441 = _573[89:74];
    assign _1439 = f_beat == _3351;
    assign _1440 = f_in_fetch & _1439;
    assign _1443 = _1440 ? _1442 : _1441;
    assign _1444 = { gnd,
                     _1443 };
    assign _1445 = _1444 + _1427;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1448 <= _1628;
        else
            _1448 <= _1445;
    end
    assign _1449 = _1448 < _1374;
    assign _1450 = ~ _1449;
    assign _1434 = _1175[41:26];
    assign _1436 = _1434 == _1676;
    assign _1427 = { _1563,
                     _1426 };
    assign _1379 = _510[73:58];
    assign _1378 = _573[73:58];
    assign _1376 = f_beat == _3351;
    assign _1377 = f_in_fetch & _1376;
    assign _1380 = _1377 ? _1379 : _1378;
    assign _1381 = { gnd,
                     _1380 };
    assign _1428 = _1381 + _1427;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1431 <= _1628;
        else
            _1431 <= _1428;
    end
    assign _1374 = { gnd,
                     _1371 };
    assign _1432 = _1374 < _1431;
    assign _1433 = ~ _1432;
    assign _1437 = _1433 | _1436;
    assign _1451 = _1437 & _1450;
    assign _1370 = _1175[25:24];
    always @* begin
        case (_1370)
        0:
            _1371 = f_clk0;
        1:
            _1371 = _624;
        2:
            _1371 = _627;
        default:
            _1371 = _627;
        endcase
    end
    assign _1373 = _1371 == _3492;
    assign _1455 = _1373 ? _1454 : _1451;
    assign _1364 = f_changed_all & f_chgmask2;
    assign _1366 = _1364 == _1944;
    assign _1367 = ~ _1366;
    assign _1363 = f_chgmask2 == _1944;
    assign _1368 = _1363 | _1367;
    assign _1357 = _1175[7:0];
    assign _1355 = _1175[15:8];
    assign _1356 = f_pins_s ^ _1355;
    assign _1358 = _1356 & _1357;
    assign _1360 = _1358 == _1944;
    assign _1361 = f_valid2 & _1360;
    assign _1369 = _1361 & _1368;
    assign _1456 = _1369 & _1455;
    assign _1466 = _1456 & _1465;
    assign _1505 = _1466 & _1504;
    assign _1506 = f_in_eval & _1505;
    assign _1510 = _1506 & _1509;
    assign f_fire2 = _1510 & _1196;
    assign _1514 = f_fire2 ? _3566 : _2976;
    assign _1195 = f_policy == _3004;
    assign f_valid3 = _1181[111:111];
    assign _1185 = f_valid3 ? f_chgmask3 : _1944;
    assign f_valid2 = _1175[111:111];
    assign _1179 = f_valid2 ? f_chgmask2 : _1944;
    assign _1173 = f_valid1 ? f_chgmask1 : _1944;
    assign _1167 = f_valid0 ? f_chgmask0 : _1944;
    assign _1168 = f_watch | _1167;
    assign _1174 = _1168 | _1173;
    assign _1180 = _1174 | _1179;
    assign f_relevant = _1180 | _1185;
    assign _1187 = f_multi_eff & f_relevant;
    assign _1189 = _1187 == _1944;
    assign _1190 = ~ _1189;
    assign f_amb_now = f_in_eval & _1190;
    assign _1192 = ~ f_amb_now;
    assign _1196 = _1192 | _1195;
    assign _1159 = f_changed & f_chg_now;
    assign _4611 = f_changed & f_chg_now;
    assign _4612 = _1158 | _4611;
    assign _4608 = _565 == _3566;
    assign _4610 = _4608 ? _1944 : _1158;
    assign _4607 = _565 == _3004;
    assign _4613 = _4607 ? _4612 : _4610;
    assign _4615 = f_start_ok ? _1944 : _4613;
    assign _167 = _4615;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1158 <= _1944;
        else
            _1158 <= _167;
    end
    assign f_multi_eff = _1158 | _1159;
    assign _1350 = f_chgmask1 & f_multi_eff;
    assign _1352 = _1350 == _1944;
    assign _1343 = _1295 == _3492;
    assign _1339 = _1295 == _1676;
    assign _1340 = _1339 & _1320;
    assign _1337 = _1217 == _1291;
    assign _1341 = _1337 | _1340;
    assign _1344 = _1216 ? _1343 : _1341;
    assign _1137 = 16'b1010110011100001;
    assign _4620 = _1139[10:10];
    assign _4619 = _1139[12:12];
    assign _4621 = _4619 ^ _4620;
    assign _4618 = _1139[13:13];
    assign _4622 = _4618 ^ _4621;
    assign _4617 = _1139[15:15];
    assign _4623 = _4617 ^ _4622;
    assign _4616 = _1139[14:0];
    assign _4624 = { _4616,
                     _4623 };
    assign _168 = _4624;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1139 <= _1137;
        else
            _1139 <= _168;
    end
    assign _1334 = _1139[3:0];
    assign _1336 = _1334 == _1846;
    assign _1345 = _1336 | _1344;
    assign _1332 = _1295 == _3492;
    assign _1328 = _1295 == _1676;
    assign _1329 = _1328 & _1320;
    assign _1326 = _1217 == _1291;
    assign _1330 = _1326 | _1329;
    assign _1333 = _1216 ? _1332 : _1330;
    assign _1324 = _1277 == _3492;
    assign _1319 = { _3510,
                     f_adjage1 };
    assign _1320 = _1214 < _1319;
    assign _1314 = _1277 == _1676;
    assign _1321 = _1314 & _1320;
    assign _1312 = _1217 == _1274;
    assign _1322 = _1312 | _1321;
    assign _1325 = _1216 ? _1324 : _1322;
    assign _1311 = _1169[104:103];
    always @* begin
        case (_1311)
        0:
            _1346 = vdd;
        1:
            _1346 = _1325;
        2:
            _1346 = _1333;
        default:
            _1346 = _1345;
        endcase
    end
    assign _170 = host_role;
    assign _4625 = f_start_ok ? _170 : _1110;
    assign _171 = _4625;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1110 <= _4126;
        else
            _1110 <= _171;
    end
    assign _1112 = _1110 == _3566;
    assign _1310 = ~ _1112;
    assign _1347 = _1310 | _1346;
    assign _173 = host_match_b;
    assign _1100 = f_rx_sr ^ _173;
    assign _1101 = _1100 & _191;
    assign _1103 = _1101 == _1944;
    assign _4629 = _2493 ? _1892 : _4627;
    assign _4627 = _2451 ? _1892 : _1099;
    assign _4630 = _2436 ? _4629 : _4627;
    assign _4632 = _2241 ? _1890 : _4630;
    assign _4634 = _2239 ? _1890 : _4632;
    assign _174 = _4634;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1099 <= _1890;
        else
            _1099 <= _174;
    end
    assign f_flag15 = _195 ? _1103 : _1099;
    assign _5141 = _4653[7:0];
    assign _5142 = _5141 == _4940;
    assign _5107 = _4653[7:0];
    assign _5108 = _5107 + _4940;
    assign _5109 = { _1944,
                     _5108 };
    assign _5103 = 16'b1010000000000001;
    assign _5101 = _5095[15:1];
    assign _5102 = { _1890,
                     _5101 };
    assign _5104 = _5102 ^ _5103;
    assign _5098 = _5095[15:1];
    assign _5099 = { _1890,
                     _5098 };
    assign _5091 = _5085[15:1];
    assign _5092 = { _1890,
                     _5091 };
    assign _5094 = _5092 ^ _5103;
    assign _5088 = _5085[15:1];
    assign _5089 = { _1890,
                     _5088 };
    assign _5081 = _5075[15:1];
    assign _5082 = { _1890,
                     _5081 };
    assign _5084 = _5082 ^ _5103;
    assign _5078 = _5075[15:1];
    assign _5079 = { _1890,
                     _5078 };
    assign _5071 = _5065[15:1];
    assign _5072 = { _1890,
                     _5071 };
    assign _5074 = _5072 ^ _5103;
    assign _5068 = _5065[15:1];
    assign _5069 = { _1890,
                     _5068 };
    assign _5061 = _5055[15:1];
    assign _5062 = { _1890,
                     _5061 };
    assign _5064 = _5062 ^ _5103;
    assign _5058 = _5055[15:1];
    assign _5059 = { _1890,
                     _5058 };
    assign _5051 = _5045[15:1];
    assign _5052 = { _1890,
                     _5051 };
    assign _5054 = _5052 ^ _5103;
    assign _5048 = _5045[15:1];
    assign _5049 = { _1890,
                     _5048 };
    assign _5041 = _5035[15:1];
    assign _5042 = { _1890,
                     _5041 };
    assign _5044 = _5042 ^ _5103;
    assign _5038 = _5035[15:1];
    assign _5039 = { _1890,
                     _5038 };
    assign _5031 = _5025[15:1];
    assign _5032 = { _1890,
                     _5031 };
    assign _5034 = _5032 ^ _5103;
    assign _5028 = _5025[15:1];
    assign _5029 = { _1890,
                     _5028 };
    assign _5024 = { _1944,
                     _4940 };
    assign _5025 = _4653 ^ _5024;
    assign _5026 = _5025[0:0];
    assign _5035 = _5026 ? _5034 : _5029;
    assign _5036 = _5035[0:0];
    assign _5045 = _5036 ? _5044 : _5039;
    assign _5046 = _5045[0:0];
    assign _5055 = _5046 ? _5054 : _5049;
    assign _5056 = _5055[0:0];
    assign _5065 = _5056 ? _5064 : _5059;
    assign _5066 = _5065[0:0];
    assign _5075 = _5066 ? _5074 : _5069;
    assign _5076 = _5075[0:0];
    assign _5085 = _5076 ? _5084 : _5079;
    assign _5086 = _5085[0:0];
    assign _5095 = _5086 ? _5094 : _5089;
    assign _5096 = _5095[0:0];
    assign _5105 = _5096 ? _5104 : _5099;
    assign _5019 = 8'b00000111;
    assign _5016 = _5011[6:0];
    assign _5018 = { _5016,
                     _1890 };
    assign _5020 = _5018 ^ _5019;
    assign _5013 = _5011[6:0];
    assign _5015 = { _5013,
                     _1890 };
    assign _5006 = _5001[6:0];
    assign _5008 = { _5006,
                     _1890 };
    assign _5010 = _5008 ^ _5019;
    assign _5003 = _5001[6:0];
    assign _5005 = { _5003,
                     _1890 };
    assign _4996 = _4991[6:0];
    assign _4998 = { _4996,
                     _1890 };
    assign _5000 = _4998 ^ _5019;
    assign _4993 = _4991[6:0];
    assign _4995 = { _4993,
                     _1890 };
    assign _4986 = _4981[6:0];
    assign _4988 = { _4986,
                     _1890 };
    assign _4990 = _4988 ^ _5019;
    assign _4983 = _4981[6:0];
    assign _4985 = { _4983,
                     _1890 };
    assign _4976 = _4971[6:0];
    assign _4978 = { _4976,
                     _1890 };
    assign _4980 = _4978 ^ _5019;
    assign _4973 = _4971[6:0];
    assign _4975 = { _4973,
                     _1890 };
    assign _4966 = _4961[6:0];
    assign _4968 = { _4966,
                     _1890 };
    assign _4970 = _4968 ^ _5019;
    assign _4963 = _4961[6:0];
    assign _4965 = { _4963,
                     _1890 };
    assign _4956 = _4951[6:0];
    assign _4958 = { _4956,
                     _1890 };
    assign _4960 = _4958 ^ _5019;
    assign _4953 = _4951[6:0];
    assign _4955 = { _4953,
                     _1890 };
    assign _4946 = _4941[6:0];
    assign _4948 = { _4946,
                     _1890 };
    assign _4950 = _4948 ^ _5019;
    assign _4943 = _4941[6:0];
    assign _4945 = { _4943,
                     _1890 };
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4939 <= _1944;
        else
            _4939 <= _4936;
    end
    assign _4656 = _180[2:2];
    assign _4940 = _4656 ? _4939 : f_eng_d;
    assign _4655 = _4653[7:0];
    assign _4941 = _4655 ^ _4940;
    assign _4942 = _4941[7:7];
    assign _4951 = _4942 ? _4950 : _4945;
    assign _4952 = _4951[7:7];
    assign _4961 = _4952 ? _4960 : _4955;
    assign _4962 = _4961[7:7];
    assign _4971 = _4962 ? _4970 : _4965;
    assign _4972 = _4971[7:7];
    assign _4981 = _4972 ? _4980 : _4975;
    assign _4982 = _4981[7:7];
    assign _4991 = _4982 ? _4990 : _4985;
    assign _4992 = _4991[7:7];
    assign _5001 = _4992 ? _5000 : _4995;
    assign _5002 = _5001[7:7];
    assign _5011 = _5002 ? _5010 : _5005;
    assign _5012 = _5011[7:7];
    assign _5021 = _5012 ? _5020 : _5015;
    assign _5022 = { _1944,
                     _5021 };
    assign _4649 = _4635 == _3566;
    assign _4652 = _4649 ? _3492 : _1676;
    assign _5113 = _4635 == _4126;
    assign _5115 = _5113 ? _1676 : _4652;
    assign _5111 = _4644 ? _5110 : _1938;
    assign _5116 = _4638 ? _5115 : _5111;
    assign _175 = _5116;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1938 <= _1676;
        else
            _1938 <= _175;
    end
    assign _5132 = _4644 ? _1890 : _4647;
    assign _5128 = f_w_rx_pin[2:2];
    assign _5126 = f_w_rx_op == _4126;
    assign _5127 = _1693 & _5126;
    assign _5129 = _5127 & _5128;
    assign _5124 = _5123 | _318;
    assign _5130 = _5124 | _5129;
    assign _5134 = _5130 ? _1892 : _5132;
    assign _5136 = _4638 ? _1890 : _5134;
    assign _176 = _5136;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4647 <= _1890;
        else
            _4647 <= _176;
    end
    assign _4653 = _4647 ? _4652 : _1938;
    always @* begin
        case (_4635)
        0:
            _5110 = _4653;
        1:
            _5110 = _5022;
        2:
            _5110 = _5105;
        default:
            _5110 = _5109;
        endcase
    end
    assign _5140 = _5110 == _1676;
    assign _5138 = _4635 == _2976;
    assign _5143 = _5138 ? _5142 : _5140;
    assign _4640 = f_act_en & _3237;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4643 <= _1890;
        else
            _4643 <= _4640;
    end
    assign _4639 = _180[2:2];
    assign _4644 = _4639 ? _4643 : f_eng_push;
    assign _5144 = _4644 ? _5143 : _1095;
    assign _4635 = _180[1:0];
    assign _4637 = _4635 == _4126;
    assign _4638 = f_start_ok | _4637;
    assign _5146 = _4638 ? _1890 : _5144;
    assign _177 = _5146;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1095 <= _1890;
        else
            _1095 <= _177;
    end
    assign _5160 = _5158 ? _1892 : _1092;
    assign _5161 = _2630 ? _5160 : _1092;
    assign _5162 = _2493 ? _1092 : _5161;
    assign _5163 = _2436 ? _5162 : _1092;
    assign _5165 = _2241 ? _1890 : _5163;
    assign _5167 = _2239 ? _1890 : _5165;
    assign _178 = _5167;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1092 <= _1890;
        else
            _1092 <= _178;
    end
    assign _180 = host_crc_cfg;
    assign _1086 = _180[1:0];
    assign _1088 = _1086 == _4126;
    assign _1089 = ~ _1088;
    assign _1096 = _1089 ? _1095 : _1092;
    assign _5168 = _2782 ? _4714 : f_prev_rx;
    assign _5170 = f_start_ok ? _1944 : _5168;
    assign _181 = _5170;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_prev_rx <= _1944;
        else
            f_prev_rx <= _181;
    end
    assign _1080 = ~ f_prev_rx;
    assign _1081 = f_rx_sr ^ _1080;
    assign _1082 = _1081 & _191;
    assign _1084 = _1082 == _1944;
    assign _5215 = 32'b11000111000001001101110101111011;
    assign _5216 = g_crc == _5215;
    assign _5210 = g_crc[31:16];
    assign _5211 = _5210 ^ _402;
    assign _5212 = _5211 & _400;
    assign _5214 = _5212 == _1676;
    assign _5217 = _398 ? _5216 : _5214;
    assign _5185 = _2484 == _5184;
    assign _5186 = ~ _5185;
    assign _5188 = _5179 ? _5187 : g_crc_bad;
    assign _5189 = _2630 ? _5188 : g_crc_bad;
    assign _5190 = _2493 ? g_crc_bad : _5189;
    assign _5191 = _2436 ? _5190 : g_crc_bad;
    assign _5193 = _2241 ? _1890 : _5191;
    assign _182 = _5193;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_crc_bad <= _1890;
        else
            g_crc_bad <= _182;
    end
    assign _5187 = g_crc_bad | _5186;
    assign _5204 = ~ _5187;
    assign _5202 = 6'b000001;
    assign _5203 = g_left == _5202;
    assign _5205 = _5203 ? _5204 : _1076;
    assign _5206 = _5179 ? _5205 : _1076;
    assign _5207 = _2630 ? _5206 : _1076;
    assign _5208 = _2493 ? _1076 : _5207;
    assign _5209 = _2436 ? _5208 : _1076;
    assign _5197 = ~ _2239;
    assign _5195 = ~ _2241;
    assign _5194 = g_rx_push & _416;
    assign _5196 = _5194 & _5195;
    assign _5198 = _5196 & _5197;
    assign _183 = _5198;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_resid_chk <= _1890;
        else
            g_resid_chk <= _183;
    end
    assign _5218 = g_resid_chk ? _5217 : _5209;
    assign _5220 = _2241 ? _1890 : _5218;
    assign _5222 = _2239 ? _1890 : _5220;
    assign _184 = _5222;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1076 <= _1890;
        else
            _1076 <= _184;
    end
    assign f_flag13 = _195 ? _1084 : _1076;
    assign _5226 = _2229 ? _1892 : _5224;
    assign _5224 = _2187 ? _1892 : _1068;
    assign _5227 = _2172 ? _5226 : _5224;
    assign _5229 = _1971 ? _1890 : _5227;
    assign _5231 = _1969 ? _1890 : _5229;
    assign _185 = _5231;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1068 <= _1890;
        else
            _1068 <= _185;
    end
    assign _5245 = _5243 ? _1892 : _1065;
    assign _5246 = _2504 ? _5245 : _1065;
    assign _5247 = _2229 ? _1065 : _5246;
    assign _5248 = _2172 ? _5247 : _1065;
    assign _5250 = _1971 ? _1890 : _5248;
    assign _5252 = _1969 ? _1890 : _5250;
    assign _186 = _5252;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1065 <= _1890;
        else
            _1065 <= _186;
    end
    assign _5298 = g_crc_0 == _5215;
    assign _5292 = g_crc_0[31:16];
    assign _5293 = _5292 ^ _467;
    assign _5294 = _5293 & _465;
    assign _5296 = _5294 == _1676;
    assign _5299 = _463 ? _5298 : _5296;
    assign _5267 = _2220 == _5266;
    assign _5268 = ~ _5267;
    assign _5270 = _5261 ? _5269 : g_crc_bad_0;
    assign _5271 = _2504 ? _5270 : g_crc_bad_0;
    assign _5272 = _2229 ? g_crc_bad_0 : _5271;
    assign _5273 = _2172 ? _5272 : g_crc_bad_0;
    assign _5275 = _1971 ? _1890 : _5273;
    assign _187 = _5275;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_crc_bad_0 <= _1890;
        else
            g_crc_bad_0 <= _187;
    end
    assign _5269 = g_crc_bad_0 | _5268;
    assign _5286 = ~ _5269;
    assign _5285 = g_left_0 == _5202;
    assign _5287 = _5285 ? _5286 : _1062;
    assign _5288 = _5261 ? _5287 : _1062;
    assign _5289 = _2504 ? _5288 : _1062;
    assign _5290 = _2229 ? _1062 : _5289;
    assign _5291 = _2172 ? _5290 : _1062;
    assign _5279 = ~ _1969;
    assign _5277 = ~ _1971;
    assign _5276 = g_rx_push_0 & _483;
    assign _5278 = _5276 & _5277;
    assign _5280 = _5278 & _5279;
    assign _188 = _5280;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_resid_chk_0 <= _1890;
        else
            g_resid_chk_0 <= _188;
    end
    assign _5300 = g_resid_chk_0 ? _5299 : _5291;
    assign _5302 = _1971 ? _1890 : _5300;
    assign _5304 = _1969 ? _1890 : _5302;
    assign _189 = _5304;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1062 <= _1890;
        else
            _1062 <= _189;
    end
    assign _191 = host_match_mask;
    assign _1050 = 8'b11111110;
    assign _1051 = _195 ? _191 : _1050;
    assign _193 = host_match_addr;
    assign _1046 = _193[6:0];
    assign _1047 = { _1046,
                     gnd };
    assign _195 = host_match8;
    assign _1048 = _195 ? _193 : _1047;
    assign _1049 = f_rx_sr ^ _1048;
    assign _1052 = _1049 & _1051;
    assign f_match_a = _1052 == _1944;
    assign _1042 = _1028[7:7];
    assign _1040 = _1028[6:6];
    assign _1038 = _1028[5:5];
    assign _1036 = _1028[4:4];
    assign _1034 = _1028[3:3];
    assign _1032 = _1028[2:2];
    assign _1030 = _1028[1:1];
    assign _5321 = f_w_rx_op == _3566;
    assign _5319 = f_w_rx_op == _3004;
    assign _5322 = _5319 | _5321;
    assign _5323 = _1693 & _5322;
    assign _5370 = _5323 ? _5369 : _1944;
    assign _5372 = _5317 ? _1944 : _5370;
    assign _196 = _5372;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1028 <= _1944;
        else
            _1028 <= _196;
    end
    assign _1029 = _1028[0:0];
    assign _1031 = _1029 ^ _1030;
    assign _1033 = _1031 ^ _1032;
    assign _1035 = _1033 ^ _1034;
    assign _1037 = _1035 ^ _1036;
    assign _1039 = _1037 ^ _1038;
    assign _1041 = _1039 ^ _1040;
    assign _1043 = _1041 ^ _1042;
    assign _5313 = ~ _1533;
    assign _5311 = f_w_rx_pin[1:1];
    assign _5310 = f_w_rx_op == _2976;
    assign _5312 = _5310 & _5311;
    assign _5314 = _5312 & _5313;
    assign _5307 = f_w_rx_pin[2:2];
    assign _5306 = f_w_rx_op == _4126;
    assign _5308 = _5306 & _5307;
    assign _5315 = _5308 | _5314;
    assign _5316 = _1693 & _5315;
    assign _5317 = f_start_ok | _5316;
    assign _5374 = _5317 ? _1890 : _1044;
    assign _197 = _5374;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1025 <= _1890;
        else
            _1025 <= _197;
    end
    assign _1044 = _1025 ^ _1043;
    assign _1021 = f_rx_sr[7:7];
    assign _1019 = f_rx_sr[6:6];
    assign _1017 = f_rx_sr[5:5];
    assign _1015 = f_rx_sr[4:4];
    assign _1013 = f_rx_sr[3:3];
    assign _1011 = f_rx_sr[2:2];
    assign _1009 = f_rx_sr[1:1];
    assign _1008 = f_rx_sr[0:0];
    assign _1010 = _1008 ^ _1009;
    assign _1012 = _1010 ^ _1011;
    assign _1014 = _1012 ^ _1013;
    assign _1016 = _1014 ^ _1015;
    assign _1018 = _1016 ^ _1017;
    assign _1020 = _1018 ^ _1019;
    assign _1022 = _1020 ^ _1021;
    assign _199 = host_par_run;
    assign f_flag6 = _199 ? _1044 : _1022;
    assign _5429 = 6'b000000;
    assign _5412 = f_rx_used + _5202;
    assign _5410 = f_rx_used - _5202;
    assign _5413 = _4154 ? _5412 : _5410;
    assign _5406 = f_rx_rc - _5202;
    assign _5407 = _4168 ? _5406 : f_rx_rc;
    assign _5402 = ~ _318;
    assign _5396 = ~ f_eng_push;
    assign _5397 = _5123 & _5396;
    assign _5385 = _5123 & f_eng_push;
    assign _5384 = _5383 | _5123;
    assign _5386 = _2792 ? _5385 : _5384;
    assign _5379 = ~ _2792;
    assign _5380 = _5379 & _5123;
    assign _5387 = f_eng_wait ? _5386 : _5380;
    assign _5376 = ~ f_eng_push;
    assign _5375 = ~ f_eng_wait;
    assign _5377 = _5375 & _5376;
    assign _5378 = _318 | _5377;
    assign _5389 = _5378 ? _1890 : _5387;
    assign _200 = _5389;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5383 <= _1890;
        else
            _5383 <= _200;
    end
    assign _5398 = _5383 | _5397;
    assign _5395 = f_eng_wait & _2792;
    assign _5399 = _5395 & _5398;
    assign _5392 = ~ f_eng_push;
    assign _5393 = _5392 | _2792;
    assign _5119 = f_w_rx_pin[1:1];
    assign _5117 = ~ f_entry_now;
    assign _5118 = _2770 & _5117;
    assign _5120 = _5118 & _5119;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5123 <= _1890;
        else
            _5123 <= _5120;
    end
    assign _5390 = ~ f_eng_wait;
    assign _5391 = _5390 & _5123;
    assign _5394 = _5391 & _5393;
    assign _5400 = _5394 | _5399;
    assign _201 = _5400;
    assign _5403 = _201 & _5402;
    assign _5401 = ~ _316;
    assign _5404 = _5401 | _5403;
    assign _5415 = _5404 ? _5414 : _5407;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5418 <= _5429;
        else
            _5418 <= _5415;
    end
    assign f_rx_rc = _5418;
    assign _4150 = f_rx_rc == _5429;
    assign _4167 = ~ _4150;
    assign _204 = host_rx_pop;
    assign _4168 = _204 & _4167;
    assign _4153 = ~ _318;
    assign _4151 = ~ _1007;
    assign _5425 = ~ _5424;
    assign _5421 = f_eng_wait | f_eng_push;
    assign _5419 = _2629 | _2723;
    assign _5420 = _2597 | _5419;
    assign _5422 = _5420 | _5421;
    assign _5426 = _5422 & _5425;
    assign f_rx_push = _5426;
    assign _4152 = f_rx_push & _4151;
    assign _4154 = _4152 & _4153;
    assign _5408 = _4154 ^ _4168;
    assign _5414 = _5408 ? _5413 : f_rx_used;
    assign _5427 = _318 ? _5407 : _5414;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5430 <= _5429;
        else
            _5430 <= _5427;
    end
    assign f_rx_used = _5430;
    assign _1007 = f_rx_used == _2971;
    assign _1003 = f_rx_sr[0:0];
    assign _5494 = f_tx_sr[7:1];
    assign _5495 = { vdd,
                     _5494 };
    assign _5490 = f_tx_sr[7:4];
    assign _5491 = { _1848,
                     _5490 };
    assign _5487 = f_tx_sr[7:2];
    assign _5488 = { _2976,
                     _5487 };
    assign _5484 = f_tx_sr[7:1];
    assign _5485 = { vdd,
                     _5484 };
    assign _4406 = f_w_rx_pin[1:0];
    assign _4404 = f_w_rx_op == _4126;
    assign _4407 = _4404 ? _4406 : _4126;
    always @* begin
        case (_4407)
        0:
            _5493 = _5485;
        1:
            _5493 = _5488;
        2:
            _5493 = _5491;
        default:
            _5493 = _2618;
        endcase
    end
    assign _5496 = f_entry_now ? _5495 : _5493;
    assign _5482 = _4936[7:7];
    assign _5481 = _4936[6:6];
    assign _5480 = _4936[5:5];
    assign _5479 = _4936[4:4];
    assign _5478 = _4936[3:3];
    assign _5477 = _4936[2:2];
    assign _5476 = _4936[1:1];
    assign _5475 = _4936[0:0];
    assign _5483 = { _5475,
                     _5476,
                     _5477,
                     _5478,
                     _5479,
                     _5480,
                     _5481,
                     _5482 };
    assign _5446 = f_tb_infl ? _1892 : f_tb_ok;
    assign _5448 = _5441 ? _1890 : _5446;
    assign _5450 = f_start_ok ? _1890 : _5448;
    assign _207 = _5450;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tb_ok <= _1890;
        else
            f_tb_ok <= _207;
    end
    assign _4931 = ~ f_tb_ok;
    assign _4932 = { _4931,
                     _4931 };
    assign _4933 = { _4932,
                     _4932 };
    assign _4934 = { _4933,
                     _4933 };
    assign _5469 = _5441 ? _1890 : f_tb_rd;
    assign _5471 = _5461 ? _1890 : _5469;
    assign _5473 = f_start_ok ? _1890 : _5471;
    assign _208 = _5473;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tb_infl <= _1890;
        else
            f_tb_infl <= _208;
    end
    assign _5474 = f_tb_infl ? _1965 : f_tb_q;
    assign _209 = _5474;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tb_q <= _1944;
        else
            f_tb_q <= _209;
    end
    assign _4935 = f_tb_q | _4934;
    assign _4927 = f_tx_empty ? _2618 : _4925;
    assign _4936 = f_tb_load ? _4935 : _4927;
    always @* begin
        case (f_a_tx_op)
        0:
            _5497 = f_tx_sr;
        1:
            _5497 = _4936;
        2:
            _5497 = _5483;
        default:
            _5497 = _5496;
        endcase
    end
    assign _5498 = f_act_en ? _5497 : f_tx_sr;
    assign _210 = _5498;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tx_sr <= _1944;
        else
            f_tx_sr <= _210;
    end
    assign _999 = f_tx_sr[0:0];
    assign _212 = host_cnt_b;
    assign _5509 = _993 + _2622;
    assign _214 = host_cnt_a;
    assign _216 = host_cnt_updown;
    assign _5510 = _216 ? _5509 : _214;
    assign _5507 = _993 - _2622;
    assign _5504 = _660[30:29];
    assign _5502 = _1181[99:98];
    assign _5501 = _1175[99:98];
    assign _5500 = _1169[99:98];
    assign _5499 = _581[99:98];
    always @* begin
        case (f_winner)
        0:
            _5503 = _5499;
        1:
            _5503 = _5500;
        2:
            _5503 = _5501;
        default:
            _5503 = _5502;
        endcase
    end
    assign _5505 = f_entry_now ? _5504 : _5503;
    always @* begin
        case (_5505)
        0:
            _5511 = _993;
        1:
            _5511 = _5507;
        2:
            _5511 = _5510;
        default:
            _5511 = _212;
        endcase
    end
    assign _5512 = f_act_en ? _5511 : _993;
    assign _217 = _5512;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _993 <= _1944;
        else
            _993 <= _217;
    end
    assign _995 = _993 == _1944;
    assign f_tx_head_mark = _4924[8:8];
    assign _5520 = ~ f_tx_empty;
    assign _5519 = ~ f_tb_load;
    assign _5521 = _5519 & _5520;
    assign _5523 = _5521 & f_tx_head_mark;
    assign _5516 = f_a_tx_op == _3566;
    assign _5514 = f_a_tx_op == _3004;
    assign _5517 = _5514 | _5516;
    assign _5518 = f_act_en & _5517;
    assign _5524 = _5518 ? _5523 : f_tx_last;
    assign _218 = _5524;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tx_last <= _1890;
        else
            f_tx_last <= _218;
    end
    assign _1303 = _1169[62:62];
    assign _1302 = _1300 == _1846;
    assign _1304 = _1302 & _1303;
    assign _1305 = _1304 & f_tx_last;
    assign _1306 = ~ _1305;
    assign _1300 = _1169[61:58];
    always @* begin
        case (_1300)
        0:
            _1307 = _1306;
        1:
            _1307 = _995;
        2:
            _1307 = _999;
        3:
            _1307 = _1003;
        4:
            _1307 = f_tx_empty;
        5:
            _1307 = _1007;
        6:
            _1307 = f_flag6;
        7:
            _1307 = f_match_a;
        8:
            _1307 = _1059;
        9:
            _1307 = _1062;
        10:
            _1307 = _1065;
        11:
            _1307 = _1068;
        12:
            _1307 = _1073;
        13:
            _1307 = f_flag13;
        14:
            _1307 = _1096;
        default:
            _1307 = f_flag15;
        endcase
    end
    assign _1308 = _1307 ^ _1303;
    assign _1295 = _1169[57:42];
    assign _1297 = _1295 == _3492;
    assign _1285 = _510[105:90];
    assign _1284 = _576[105:90];
    assign _1282 = f_beat == _2191;
    assign _1283 = f_in_fetch & _1282;
    assign _1286 = _1283 ? _1285 : _1284;
    assign _1287 = { gnd,
                     _1286 };
    assign _1288 = _1287 + _1270;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1291 <= _1628;
        else
            _1291 <= _1288;
    end
    assign _1292 = _1291 < _1217;
    assign _1293 = ~ _1292;
    assign _1277 = _1169[41:26];
    assign _1279 = _1277 == _1676;
    assign _1270 = { _1563,
                     _1269 };
    assign _1222 = _510[89:74];
    assign _1221 = _576[89:74];
    assign _1219 = f_beat == _2191;
    assign _1220 = f_in_fetch & _1219;
    assign _1223 = _1220 ? _1222 : _1221;
    assign _1224 = { gnd,
                     _1223 };
    assign _1271 = _1224 + _1270;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1274 <= _1628;
        else
            _1274 <= _1271;
    end
    assign _1217 = { gnd,
                     _1214 };
    assign _1275 = _1217 < _1274;
    assign _1276 = ~ _1275;
    assign _1280 = _1276 | _1279;
    assign _1294 = _1280 & _1293;
    assign _5554 = { _3510,
                     _5553 };
    assign _5547 = f_pre_fix & f_tick;
    assign _5548 = { _7128,
                     _5547 };
    assign _5544 = _627 + _7125;
    assign _5540 = _627 == _3492;
    assign _5541 = ~ _5540;
    assign _5542 = f_tick & _5541;
    assign _5545 = _5542 ? _5544 : _627;
    assign _5537 = f_ent_rst[2:2];
    assign _5538 = f_pre_fix & _5537;
    assign _5549 = _5538 ? _5548 : _5545;
    assign _5532 = f_a_rst[2:2];
    assign _5533 = f_act_en & _5532;
    assign _5555 = _5533 ? _5554 : _5549;
    assign _5557 = f_start_ok ? _1676 : _5555;
    assign _219 = _5557;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _627 <= _1676;
        else
            _627 <= _219;
    end
    assign _1599 = _1569[0:0];
    assign _1601 = _1599 ? _943 : _2189;
    assign _1596 = _1569[1:1];
    assign _1598 = _1596 ? _910 : _2189;
    assign _1602 = _1598 < _1601;
    assign _1603 = _1602 ? _1601 : _1598;
    assign _1591 = _1569[2:2];
    assign _1593 = _1591 ? _875 : _2189;
    assign _1588 = _1569[3:3];
    assign _1590 = _1588 ? _842 : _2189;
    assign _1594 = _1590 < _1593;
    assign _1595 = _1594 ? _1593 : _1590;
    assign _1604 = _1595 < _1603;
    assign _1605 = _1604 ? _1603 : _1595;
    assign _1581 = _1569[4:4];
    assign _1583 = _1581 ? _805 : _2189;
    assign _1578 = _1569[5:5];
    assign _1580 = _1578 ? _772 : _2189;
    assign _1584 = _1580 < _1583;
    assign _1585 = _1584 ? _1583 : _1580;
    assign _1573 = _1569[6:6];
    assign _1575 = _1573 ? _737 : _2189;
    assign _1568 = _510[39:32];
    assign _1567 = _570[39:32];
    assign _1565 = f_beat == _2192;
    assign _1566 = f_in_fetch & _1565;
    assign _1569 = _1566 ? _1568 : _1567;
    assign _1570 = _1569[7:7];
    assign _1572 = _1570 ? _704 : _2189;
    assign _1576 = _1572 < _1575;
    assign _1577 = _1576 ? _1575 : _1572;
    assign _1586 = _1577 < _1585;
    assign _1587 = _1586 ? _1585 : _1577;
    assign _1606 = _1587 < _1605;
    assign _1607 = _1606 ? _1605 : _1587;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_adjage3 <= _2189;
        else
            f_adjage3 <= _1607;
    end
    assign _1418 = _1388[0:0];
    assign _1420 = _1418 ? _943 : _2189;
    assign _1415 = _1388[1:1];
    assign _1417 = _1415 ? _910 : _2189;
    assign _1421 = _1417 < _1420;
    assign _1422 = _1421 ? _1420 : _1417;
    assign _1410 = _1388[2:2];
    assign _1412 = _1410 ? _875 : _2189;
    assign _1407 = _1388[3:3];
    assign _1409 = _1407 ? _842 : _2189;
    assign _1413 = _1409 < _1412;
    assign _1414 = _1413 ? _1412 : _1409;
    assign _1423 = _1414 < _1422;
    assign _1424 = _1423 ? _1422 : _1414;
    assign _1400 = _1388[4:4];
    assign _1402 = _1400 ? _805 : _2189;
    assign _1397 = _1388[5:5];
    assign _1399 = _1397 ? _772 : _2189;
    assign _1403 = _1399 < _1402;
    assign _1404 = _1403 ? _1402 : _1399;
    assign _1392 = _1388[6:6];
    assign _1394 = _1392 ? _737 : _2189;
    assign _1387 = _510[55:48];
    assign _5560 = f_beat == _3351;
    assign _5561 = _5560 ? _510 : _573;
    assign _5558 = _565 == _3004;
    assign _5562 = _5558 ? _5561 : _573;
    assign _220 = _5562;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _573 <= _569;
        else
            _573 <= _220;
    end
    assign _1386 = _573[55:48];
    assign _1384 = f_beat == _3351;
    assign _1385 = f_in_fetch & _1384;
    assign _1388 = _1385 ? _1387 : _1386;
    assign _1389 = _1388[7:7];
    assign _1391 = _1389 ? _704 : _2189;
    assign _1395 = _1391 < _1394;
    assign _1396 = _1395 ? _1394 : _1391;
    assign _1405 = _1396 < _1404;
    assign _1406 = _1405 ? _1404 : _1396;
    assign _1425 = _1406 < _1424;
    assign _1426 = _1425 ? _1424 : _1406;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_adjage2 <= _2189;
        else
            f_adjage2 <= _1426;
    end
    assign _1261 = _1231[0:0];
    assign _1263 = _1261 ? _943 : _2189;
    assign _1258 = _1231[1:1];
    assign _1260 = _1258 ? _910 : _2189;
    assign _1264 = _1260 < _1263;
    assign _1265 = _1264 ? _1263 : _1260;
    assign _1253 = _1231[2:2];
    assign _1255 = _1253 ? _875 : _2189;
    assign _1250 = _1231[3:3];
    assign _1252 = _1250 ? _842 : _2189;
    assign _1256 = _1252 < _1255;
    assign _1257 = _1256 ? _1255 : _1252;
    assign _1266 = _1257 < _1265;
    assign _1267 = _1266 ? _1265 : _1257;
    assign _1243 = _1231[4:4];
    assign _1245 = _1243 ? _805 : _2189;
    assign _1240 = _1231[5:5];
    assign _1242 = _1240 ? _772 : _2189;
    assign _1246 = _1242 < _1245;
    assign _1247 = _1246 ? _1245 : _1242;
    assign _1235 = _1231[6:6];
    assign _1237 = _1235 ? _737 : _2189;
    assign _1230 = _510[71:64];
    assign _5565 = f_beat == _2191;
    assign _5566 = _5565 ? _510 : _576;
    assign _5563 = _565 == _3004;
    assign _5567 = _5563 ? _5566 : _576;
    assign _221 = _5567;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _576 <= _569;
        else
            _576 <= _221;
    end
    assign _1229 = _576[71:64];
    assign _1227 = f_beat == _2191;
    assign _1228 = f_in_fetch & _1227;
    assign _1231 = _1228 ? _1230 : _1229;
    assign _1232 = _1231[7:7];
    assign _1234 = _1232 ? _704 : _2189;
    assign _1238 = _1234 < _1237;
    assign _1239 = _1238 ? _1237 : _1234;
    assign _1248 = _1239 < _1247;
    assign _1249 = _1248 ? _1247 : _1239;
    assign _1268 = _1249 < _1267;
    assign _1269 = _1268 ? _1267 : _1249;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_adjage1 <= _2189;
        else
            f_adjage1 <= _1269;
    end
    assign _941 = { _4126,
                    f_tick };
    assign _938 = { _4126,
                    f_tick };
    assign _935 = f_tage0 + _2230;
    assign _5569 = _565 == _3566;
    assign _5571 = _5569 ? _2189 : f_tage0;
    assign _5568 = _565 == _3004;
    assign _5572 = _5568 ? _942 : _5571;
    assign _222 = _5572;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tage0 <= _2189;
        else
            f_tage0 <= _222;
    end
    assign _930 = f_tage0 == _3345;
    assign _931 = ~ _930;
    assign _925 = f_changed[0:0];
    assign _932 = _925 & _931;
    assign _933 = _932 & f_tick;
    assign _936 = _933 ? _935 : f_tage0;
    assign _922 = f_changed[0:0];
    assign _923 = ~ _922;
    assign _921 = f_chg_now[0:0];
    assign _924 = _921 & _923;
    assign _939 = _924 ? _938 : _936;
    assign _918 = f_changed[0:0];
    assign _917 = f_chg_now[0:0];
    assign _919 = _917 | _918;
    assign _920 = f_pre_fix & _919;
    assign _942 = _920 ? _941 : _939;
    assign _914 = f_changed_all[0:0];
    assign _915 = f_in_fetch & _914;
    assign _943 = _915 ? _942 : _2189;
    assign _912 = _650[0:0];
    assign _944 = _912 ? _943 : _2189;
    assign _908 = { _4126,
                    f_tick };
    assign _905 = { _4126,
                    f_tick };
    assign _902 = f_tage1 + _2230;
    assign _5574 = _565 == _3566;
    assign _5576 = _5574 ? _2189 : f_tage1;
    assign _5573 = _565 == _3004;
    assign _5577 = _5573 ? _909 : _5576;
    assign _223 = _5577;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tage1 <= _2189;
        else
            f_tage1 <= _223;
    end
    assign _897 = f_tage1 == _3345;
    assign _898 = ~ _897;
    assign _892 = f_changed[1:1];
    assign _899 = _892 & _898;
    assign _900 = _899 & f_tick;
    assign _903 = _900 ? _902 : f_tage1;
    assign _889 = f_changed[1:1];
    assign _890 = ~ _889;
    assign _888 = f_chg_now[1:1];
    assign _891 = _888 & _890;
    assign _906 = _891 ? _905 : _903;
    assign _885 = f_changed[1:1];
    assign _884 = f_chg_now[1:1];
    assign _886 = _884 | _885;
    assign _887 = f_pre_fix & _886;
    assign _909 = _887 ? _908 : _906;
    assign _881 = f_changed_all[1:1];
    assign _882 = f_in_fetch & _881;
    assign _910 = _882 ? _909 : _2189;
    assign _879 = _650[1:1];
    assign _911 = _879 ? _910 : _2189;
    assign _945 = _911 < _944;
    assign _946 = _945 ? _944 : _911;
    assign _873 = { _4126,
                    f_tick };
    assign _870 = { _4126,
                    f_tick };
    assign _867 = f_tage2 + _2230;
    assign _5579 = _565 == _3566;
    assign _5581 = _5579 ? _2189 : f_tage2;
    assign _5578 = _565 == _3004;
    assign _5582 = _5578 ? _874 : _5581;
    assign _224 = _5582;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tage2 <= _2189;
        else
            f_tage2 <= _224;
    end
    assign _862 = f_tage2 == _3345;
    assign _863 = ~ _862;
    assign _857 = f_changed[2:2];
    assign _864 = _857 & _863;
    assign _865 = _864 & f_tick;
    assign _868 = _865 ? _867 : f_tage2;
    assign _854 = f_changed[2:2];
    assign _855 = ~ _854;
    assign _853 = f_chg_now[2:2];
    assign _856 = _853 & _855;
    assign _871 = _856 ? _870 : _868;
    assign _850 = f_changed[2:2];
    assign _849 = f_chg_now[2:2];
    assign _851 = _849 | _850;
    assign _852 = f_pre_fix & _851;
    assign _874 = _852 ? _873 : _871;
    assign _846 = f_changed_all[2:2];
    assign _847 = f_in_fetch & _846;
    assign _875 = _847 ? _874 : _2189;
    assign _844 = _650[2:2];
    assign _876 = _844 ? _875 : _2189;
    assign _840 = { _4126,
                    f_tick };
    assign _837 = { _4126,
                    f_tick };
    assign _834 = f_tage3 + _2230;
    assign _5584 = _565 == _3566;
    assign _5586 = _5584 ? _2189 : f_tage3;
    assign _5583 = _565 == _3004;
    assign _5587 = _5583 ? _841 : _5586;
    assign _225 = _5587;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tage3 <= _2189;
        else
            f_tage3 <= _225;
    end
    assign _829 = f_tage3 == _3345;
    assign _830 = ~ _829;
    assign _824 = f_changed[3:3];
    assign _831 = _824 & _830;
    assign _832 = _831 & f_tick;
    assign _835 = _832 ? _834 : f_tage3;
    assign _821 = f_changed[3:3];
    assign _822 = ~ _821;
    assign _820 = f_chg_now[3:3];
    assign _823 = _820 & _822;
    assign _838 = _823 ? _837 : _835;
    assign _817 = f_changed[3:3];
    assign _816 = f_chg_now[3:3];
    assign _818 = _816 | _817;
    assign _819 = f_pre_fix & _818;
    assign _841 = _819 ? _840 : _838;
    assign _813 = f_changed_all[3:3];
    assign _814 = f_in_fetch & _813;
    assign _842 = _814 ? _841 : _2189;
    assign _811 = _650[3:3];
    assign _843 = _811 ? _842 : _2189;
    assign _877 = _843 < _876;
    assign _878 = _877 ? _876 : _843;
    assign _947 = _878 < _946;
    assign _948 = _947 ? _946 : _878;
    assign _803 = { _4126,
                    f_tick };
    assign _800 = { _4126,
                    f_tick };
    assign _797 = f_tage4 + _2230;
    assign _5589 = _565 == _3566;
    assign _5591 = _5589 ? _2189 : f_tage4;
    assign _5588 = _565 == _3004;
    assign _5592 = _5588 ? _804 : _5591;
    assign _226 = _5592;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tage4 <= _2189;
        else
            f_tage4 <= _226;
    end
    assign _792 = f_tage4 == _3345;
    assign _793 = ~ _792;
    assign _787 = f_changed[4:4];
    assign _794 = _787 & _793;
    assign _795 = _794 & f_tick;
    assign _798 = _795 ? _797 : f_tage4;
    assign _784 = f_changed[4:4];
    assign _785 = ~ _784;
    assign _783 = f_chg_now[4:4];
    assign _786 = _783 & _785;
    assign _801 = _786 ? _800 : _798;
    assign _780 = f_changed[4:4];
    assign _779 = f_chg_now[4:4];
    assign _781 = _779 | _780;
    assign _782 = f_pre_fix & _781;
    assign _804 = _782 ? _803 : _801;
    assign _776 = f_changed_all[4:4];
    assign _777 = f_in_fetch & _776;
    assign _805 = _777 ? _804 : _2189;
    assign _774 = _650[4:4];
    assign _806 = _774 ? _805 : _2189;
    assign _770 = { _4126,
                    f_tick };
    assign _767 = { _4126,
                    f_tick };
    assign _764 = f_tage5 + _2230;
    assign _5594 = _565 == _3566;
    assign _5596 = _5594 ? _2189 : f_tage5;
    assign _5593 = _565 == _3004;
    assign _5597 = _5593 ? _771 : _5596;
    assign _227 = _5597;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tage5 <= _2189;
        else
            f_tage5 <= _227;
    end
    assign _759 = f_tage5 == _3345;
    assign _760 = ~ _759;
    assign _754 = f_changed[5:5];
    assign _761 = _754 & _760;
    assign _762 = _761 & f_tick;
    assign _765 = _762 ? _764 : f_tage5;
    assign _751 = f_changed[5:5];
    assign _752 = ~ _751;
    assign _750 = f_chg_now[5:5];
    assign _753 = _750 & _752;
    assign _768 = _753 ? _767 : _765;
    assign _747 = f_changed[5:5];
    assign _746 = f_chg_now[5:5];
    assign _748 = _746 | _747;
    assign _749 = f_pre_fix & _748;
    assign _771 = _749 ? _770 : _768;
    assign _743 = f_changed_all[5:5];
    assign _744 = f_in_fetch & _743;
    assign _772 = _744 ? _771 : _2189;
    assign _741 = _650[5:5];
    assign _773 = _741 ? _772 : _2189;
    assign _807 = _773 < _806;
    assign _808 = _807 ? _806 : _773;
    assign _735 = { _4126,
                    f_tick };
    assign _732 = { _4126,
                    f_tick };
    assign _729 = f_tage6 + _2230;
    assign _5599 = _565 == _3566;
    assign _5601 = _5599 ? _2189 : f_tage6;
    assign _5598 = _565 == _3004;
    assign _5602 = _5598 ? _736 : _5601;
    assign _228 = _5602;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tage6 <= _2189;
        else
            f_tage6 <= _228;
    end
    assign _724 = f_tage6 == _3345;
    assign _725 = ~ _724;
    assign _719 = f_changed[6:6];
    assign _726 = _719 & _725;
    assign _727 = _726 & f_tick;
    assign _730 = _727 ? _729 : f_tage6;
    assign _716 = f_changed[6:6];
    assign _717 = ~ _716;
    assign _715 = f_chg_now[6:6];
    assign _718 = _715 & _717;
    assign _733 = _718 ? _732 : _730;
    assign _712 = f_changed[6:6];
    assign _711 = f_chg_now[6:6];
    assign _713 = _711 | _712;
    assign _714 = f_pre_fix & _713;
    assign _736 = _714 ? _735 : _733;
    assign _708 = f_changed_all[6:6];
    assign _709 = f_in_fetch & _708;
    assign _737 = _709 ? _736 : _2189;
    assign _706 = _650[6:6];
    assign _738 = _706 ? _737 : _2189;
    assign _702 = { _4126,
                    f_tick };
    assign _699 = { _4126,
                    f_tick };
    assign _696 = f_tage7 + _2230;
    assign _5604 = _565 == _3566;
    assign _5606 = _5604 ? _2189 : f_tage7;
    assign _5603 = _565 == _3004;
    assign _5607 = _5603 ? _703 : _5606;
    assign _229 = _5607;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tage7 <= _2189;
        else
            f_tage7 <= _229;
    end
    assign _679 = f_tage7 == _3345;
    assign _680 = ~ _679;
    assign _674 = f_changed[7:7];
    assign _681 = _674 & _680;
    assign _694 = _681 & f_tick;
    assign _697 = _694 ? _696 : f_tage7;
    assign _671 = f_changed[7:7];
    assign _672 = ~ _671;
    assign _670 = f_chg_now[7:7];
    assign _673 = _670 & _672;
    assign _700 = _673 ? _699 : _697;
    assign _667 = f_changed[7:7];
    assign _666 = f_chg_now[7:7];
    assign _668 = _666 | _667;
    assign _669 = f_pre_fix & _668;
    assign _703 = _669 ? _702 : _700;
    assign _653 = f_changed_all[7:7];
    assign _654 = f_in_fetch & _653;
    assign _704 = _654 ? _703 : _2189;
    assign _649 = _510[87:80];
    assign _7055 = _6927[0:0];
    assign _7056 = _6887 & _7055;
    assign _7054 = _6879[7:0];
    always @(posedge _524) begin
        if (_7056)
            _7057[_6871] <= _7054;
    end
    assign _7058 = _7057[_6871];
    always @(posedge _524) begin
        if (_6940)
            _7061 <= _7058;
    end
    assign _7047 = _6927[1:1];
    assign _7048 = _6887 & _7047;
    assign _7046 = _6879[15:8];
    always @(posedge _524) begin
        if (_7048)
            _7049[_6871] <= _7046;
    end
    assign _7050 = _7049[_6871];
    always @(posedge _524) begin
        if (_6940)
            _7053 <= _7050;
    end
    assign _7039 = _6927[2:2];
    assign _7040 = _6887 & _7039;
    assign _7038 = _6879[23:16];
    always @(posedge _524) begin
        if (_7040)
            _7041[_6871] <= _7038;
    end
    assign _7042 = _7041[_6871];
    always @(posedge _524) begin
        if (_6940)
            _7045 <= _7042;
    end
    assign _7031 = _6927[3:3];
    assign _7032 = _6887 & _7031;
    assign _7030 = _6879[31:24];
    always @(posedge _524) begin
        if (_7032)
            _7033[_6871] <= _7030;
    end
    assign _7034 = _7033[_6871];
    always @(posedge _524) begin
        if (_6940)
            _7037 <= _7034;
    end
    assign _7023 = _6927[4:4];
    assign _7024 = _6887 & _7023;
    assign _7022 = _6879[39:32];
    always @(posedge _524) begin
        if (_7024)
            _7025[_6871] <= _7022;
    end
    assign _7026 = _7025[_6871];
    always @(posedge _524) begin
        if (_6940)
            _7029 <= _7026;
    end
    assign _7015 = _6927[5:5];
    assign _7016 = _6887 & _7015;
    assign _7014 = _6879[47:40];
    always @(posedge _524) begin
        if (_7016)
            _7017[_6871] <= _7014;
    end
    assign _7018 = _7017[_6871];
    always @(posedge _524) begin
        if (_6940)
            _7021 <= _7018;
    end
    assign _7007 = _6927[6:6];
    assign _7008 = _6887 & _7007;
    assign _7006 = _6879[55:48];
    always @(posedge _524) begin
        if (_7008)
            _7009[_6871] <= _7006;
    end
    assign _7010 = _7009[_6871];
    always @(posedge _524) begin
        if (_6940)
            _7013 <= _7010;
    end
    assign _6999 = _6927[7:7];
    assign _7000 = _6887 & _6999;
    assign _6998 = _6879[63:56];
    always @(posedge _524) begin
        if (_7000)
            _7001[_6871] <= _6998;
    end
    assign _7002 = _7001[_6871];
    always @(posedge _524) begin
        if (_6940)
            _7005 <= _7002;
    end
    assign _6991 = _6927[8:8];
    assign _6992 = _6887 & _6991;
    assign _6990 = _6879[71:64];
    always @(posedge _524) begin
        if (_6992)
            _6993[_6871] <= _6990;
    end
    assign _6994 = _6993[_6871];
    always @(posedge _524) begin
        if (_6940)
            _6997 <= _6994;
    end
    assign _6983 = _6927[9:9];
    assign _6984 = _6887 & _6983;
    assign _6982 = _6879[79:72];
    always @(posedge _524) begin
        if (_6984)
            _6985[_6871] <= _6982;
    end
    assign _6986 = _6985[_6871];
    always @(posedge _524) begin
        if (_6940)
            _6989 <= _6986;
    end
    assign _6975 = _6927[10:10];
    assign _6976 = _6887 & _6975;
    assign _6974 = _6879[87:80];
    always @(posedge _524) begin
        if (_6976)
            _6977[_6871] <= _6974;
    end
    assign _6978 = _6977[_6871];
    always @(posedge _524) begin
        if (_6940)
            _6981 <= _6978;
    end
    assign _6967 = _6927[11:11];
    assign _6968 = _6887 & _6967;
    assign _6966 = _6879[95:88];
    always @(posedge _524) begin
        if (_6968)
            _6969[_6871] <= _6966;
    end
    assign _6970 = _6969[_6871];
    always @(posedge _524) begin
        if (_6940)
            _6973 <= _6970;
    end
    assign _6959 = _6927[12:12];
    assign _6960 = _6887 & _6959;
    assign _6958 = _6879[103:96];
    always @(posedge _524) begin
        if (_6960)
            _6961[_6871] <= _6958;
    end
    assign _6962 = _6961[_6871];
    always @(posedge _524) begin
        if (_6940)
            _6965 <= _6962;
    end
    assign _6951 = _6927[13:13];
    assign _6952 = _6887 & _6951;
    assign _6950 = _6879[111:104];
    always @(posedge _524) begin
        if (_6952)
            _6953[_6871] <= _6950;
    end
    assign _6954 = _6953[_6871];
    always @(posedge _524) begin
        if (_6940)
            _6957 <= _6954;
    end
    assign _6943 = _6927[14:14];
    assign _6944 = _6887 & _6943;
    assign _6942 = _6879[119:112];
    always @(posedge _524) begin
        if (_6944)
            _6945[_6871] <= _6942;
    end
    assign _6946 = _6945[_6871];
    always @(posedge _524) begin
        if (_6940)
            _6949 <= _6946;
    end
    assign _6938 = ~ _6886;
    assign _6935 = f_pkt_g0 | f_pkt_g1;
    assign _6936 = _6935 | f_tb_rd;
    assign _6937 = _6936 | f_pkt_gh;
    assign _6939 = _6937 & _6938;
    assign _6934 = f_fetch_rd | f_sweeping;
    assign _6940 = _6934 | _6939;
    assign _6926 = _6918 & _6916;
    assign _6925 = _6918 & _6914;
    assign _6924 = _6918 & _6912;
    assign _6923 = _6918 & _6910;
    assign _6922 = _6918 & _6907;
    assign _6921 = _6918 & _6904;
    assign _6920 = _6918 & _6900;
    assign _6918 = ~ _6891;
    assign _6919 = _6918 & _6896;
    assign _6916 = _6909 & _6906;
    assign _6917 = _6891 & _6916;
    assign _6914 = _6909 & _6903;
    assign _6915 = _6891 & _6914;
    assign _6912 = _6909 & _6899;
    assign _6913 = _6891 & _6912;
    assign _6909 = ~ _6892;
    assign _6910 = _6909 & _6895;
    assign _6911 = _6891 & _6910;
    assign _6906 = _6902 & _6898;
    assign _6907 = _6892 & _6906;
    assign _6908 = _6891 & _6907;
    assign _6902 = ~ _6893;
    assign _6903 = _6902 & _6894;
    assign _6904 = _6892 & _6903;
    assign _6905 = _6891 & _6904;
    assign _6898 = ~ _6894;
    assign _6899 = _6893 & _6898;
    assign _6900 = _6892 & _6899;
    assign _6901 = _6891 & _6900;
    assign _6894 = _6890[0:0];
    assign _6893 = _6890[1:1];
    assign _6895 = _6893 & _6894;
    assign _6892 = _6890[2:2];
    assign _6896 = _6892 & _6895;
    assign _6889 = _248[3:0];
    assign _6888 = _5907[3:0];
    assign _6890 = f_store_we ? _6889 : _6888;
    assign _6891 = _6890[3:3];
    assign _6897 = _6891 & _6896;
    assign _6927 = { _6897,
                     _6901,
                     _6905,
                     _6908,
                     _6911,
                     _6913,
                     _6915,
                     _6917,
                     _6919,
                     _6920,
                     _6921,
                     _6922,
                     _6923,
                     _6924,
                     _6925,
                     _6926 };
    assign _6928 = _6927[15:15];
    assign _6885 = f_pkt_gh & _5675;
    assign _6882 = f_pkt_g1 & _1836;
    assign _6881 = f_pkt_g0 & _1792;
    assign _6883 = _6881 | _6882;
    assign _6884 = _6883 | f_tb_wr;
    assign _6886 = _6884 | _6885;
    assign _6887 = f_store_we | _6886;
    assign _6929 = _6887 & _6928;
    assign _231 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _5614 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _233 = _5614;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pkt_wd0 <= _1944;
        else
            f_pkt_wd0 <= _233;
    end
    assign f_pkt_pd1 = g_byte;
    assign _5621 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _235 = _5621;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pkt_wd1 <= _1944;
        else
            f_pkt_wd1 <= _235;
    end
    assign _5625 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _236 = _5625;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tb_w <= _1944;
        else
            f_tb_w <= _236;
    end
    assign _238 = host_pkt_wdata;
    assign _5633 = _5629 ? _238 : _5632;
    assign _239 = _5633;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5632 <= _1944;
        else
            _5632 <= _239;
    end
    assign _6872 = f_tb_wv ? f_tb_w : _5632;
    assign _6873 = f_pkt_g1 ? f_pkt_wd1 : _6872;
    assign _6874 = f_pkt_g0 ? f_pkt_wd0 : _6873;
    assign _6875 = f_store_we ? _231 : _6874;
    assign _6876 = { _6875,
                     _6875 };
    assign _6877 = { _6876,
                     _6876 };
    assign _6878 = { _6877,
                     _6877 };
    assign _6879 = { _6878,
                     _6878 };
    assign _6880 = _6879[127:120];
    always @(posedge _524) begin
        if (_6929)
            _6930[_6871] <= _6880;
    end
    assign _6869 = f_beat[1:0];
    assign _241 = host_start_loc;
    assign _5646 = _1181[110:105];
    assign _5645 = _1175[110:105];
    assign _5644 = _1169[110:105];
    assign _5643 = _581[110:105];
    always @* begin
        case (f_winner)
        0:
            _5647 = _5643;
        1:
            _5647 = _5644;
        2:
            _5647 = _5645;
        default:
            _5647 = _5646;
        endcase
    end
    assign _5648 = _5647 == _2833;
    assign _5649 = ~ _5648;
    assign _5650 = _5649 ? _5647 : _2833;
    assign _243 = host_recover_loc;
    assign _5637 = f_start_ok ? _243 : _5636;
    assign _244 = _5637;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5636 <= _5429;
        else
            _5636 <= _244;
    end
    assign _5640 = f_policy == _3566;
    assign _5641 = _5640 ? _5636 : _2833;
    assign _5642 = f_viol_now ? _5641 : _2833;
    assign _5651 = _1693 ? _5650 : _5642;
    assign _5638 = _565 == _3566;
    assign _5652 = _5638 ? _5651 : _2833;
    assign _5653 = f_start_ok ? _241 : _5652;
    assign _245 = _5653;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2833 <= _5429;
        else
            _2833 <= _245;
    end
    assign _6870 = { _2833,
                     _6869 };
    assign _5656 = 13'b0000000000001;
    assign _5657 = f_sw_cnt + _5656;
    assign _5655 = _4481 ? _3510 : f_sw_cnt;
    assign _5658 = f_sweeping ? _5657 : _5655;
    assign _246 = _5658;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_sw_cnt <= _3510;
        else
            f_sw_cnt <= _246;
    end
    assign _6867 = f_sw_cnt[11:4];
    assign _248 = host_rec_waddr;
    assign _6865 = _248[11:4];
    assign _5905 = f_pkt_addr0[11:0];
    assign _5662 = f_pkt_addr0[11:0];
    assign _5663 = f_pkt_acc0 ? _5662 : f_pkt_wa0;
    assign _249 = _5663;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pkt_wa0 <= _3065;
        else
            f_pkt_wa0 <= _249;
    end
    assign _5906 = f_pkt_tx_req0 ? _5905 : f_pkt_wa0;
    assign _5902 = f_pkt_addr1[11:0];
    assign _5667 = f_pkt_addr1[11:0];
    assign _5668 = f_pkt_acc1 ? _5667 : f_pkt_wa1;
    assign _250 = _5668;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pkt_wa1 <= _3065;
        else
            f_pkt_wa1 <= _250;
    end
    assign _5903 = f_pkt_tx_req1 ? _5902 : f_pkt_wa1;
    assign _5672 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _251 = _5672;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tb_wa <= _3065;
        else
            f_tb_wa <= _251;
    end
    assign _5900 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _5628 = ~ f_sweeping;
    assign _253 = host_pkt_addr;
    assign _3337 = { gnd,
                     _253 };
    assign _3338 = _3337 < _1730;
    assign _3339 = _255 & _3338;
    assign _255 = host_pkt_we;
    assign _5676 = _5629 ? _255 : _5675;
    assign _256 = _5676;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5675 <= _1890;
        else
            _5675 <= _256;
    end
    assign _5685 = ~ _5675;
    assign _5686 = f_pkt_gh & _5685;
    assign _257 = _5686;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1942 <= _1890;
        else
            _1942 <= _257;
    end
    assign _5679 = ~ f_tb_rv;
    assign _5677 = ~ f_tb_wv;
    assign _5678 = _1839 & _5677;
    assign _5680 = _5678 & _5679;
    assign f_pkt_gh = _5680 & f_pkt_host_v;
    assign _5689 = f_pkt_gh ? _1890 : f_pkt_host_v;
    assign _5691 = _5629 ? _1892 : _5689;
    assign _5693 = f_spec_we ? _1890 : _5691;
    assign _258 = _5693;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pkt_host_v <= _1890;
        else
            f_pkt_host_v <= _258;
    end
    assign _5694 = f_pkt_host_v | _1942;
    assign _259 = _5694;
    assign _3340 = _259 | _3339;
    assign _3341 = _261 & _3340;
    assign _5626 = ~ _3341;
    assign _261 = host_pkt_req;
    assign _5627 = _261 & _5626;
    assign _5629 = _5627 & _5628;
    assign _5698 = _5629 ? _253 : _5697;
    assign _262 = _5698;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5697 <= _3065;
        else
            _5697 <= _262;
    end
    assign _5462 = ~ f_tb_wv;
    assign _5463 = _1839 & _5462;
    assign f_tb_rd = _5463 & f_tb_rv;
    assign _5700 = f_tb_rd ? _1890 : f_tb_rv;
    assign _5702 = _5441 ? _1892 : _5700;
    assign _5457 = f_policy == _3566;
    assign f_policy = _660[59:58];
    assign _5455 = f_policy == _3004;
    assign _5458 = _5455 | _5457;
    assign _5459 = ~ _5458;
    assign _5451 = ~ _1693;
    assign _5452 = f_in_eval & _5451;
    assign _5453 = _5452 & f_viol_now;
    assign _5460 = _5453 & _5459;
    assign _5461 = _531 | _5460;
    assign _5704 = _5461 ? _1890 : _5702;
    assign _5705 = f_start_ok ? _327 : _5704;
    assign _263 = _5705;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tb_rv <= _1890;
        else
            f_tb_rv <= _263;
    end
    assign _5717 = f_tb_wr ? _1890 : f_tb_wv;
    assign _1837 = f_pkt_tx_req1 | _1836;
    assign _1838 = ~ _1837;
    assign _1793 = f_pkt_tx_req0 | _1792;
    assign _1794 = ~ _1793;
    assign _1795 = _1751 & _1794;
    assign _1839 = _1795 & _1838;
    assign f_tb_wr = _1839 & f_tb_wv;
    assign _1737 = ~ f_tb_wv;
    assign _1841 = _1737 | f_tb_wr;
    assign _1720 = 4'b0101;
    assign _1721 = _265 < _1720;
    assign _1722 = ~ _1721;
    assign _1717 = 4'b0110;
    assign _1718 = _265 < _1717;
    assign _1719 = ~ _1718;
    assign _1714 = 4'b0111;
    assign _1715 = _265 < _1714;
    assign _1716 = ~ _1715;
    assign _1711 = 4'b1000;
    assign _1712 = _265 < _1711;
    assign _1713 = ~ _1712;
    assign _1708 = 4'b1001;
    assign _1709 = _265 < _1708;
    assign _1710 = ~ _1709;
    assign _1705 = 4'b1010;
    assign _1706 = _265 < _1705;
    assign _1707 = ~ _1706;
    assign _1702 = 4'b1011;
    assign _265 = host_tbl_size;
    assign _1703 = _265 < _1702;
    assign _1704 = ~ _1703;
    assign _1724 = { _1704,
                     _1707,
                     _1710,
                     _1713,
                     _1716,
                     _1719,
                     _1722,
                     _1848 };
    assign _1700 = 11'b00000000000;
    assign _5708 = f_tb_ptr[2:0];
    assign _5709 = { _5708,
                     f_rx_sr };
    assign _5706 = 11'b00000000001;
    assign _5707 = f_tb_ptr + _5706;
    assign _5710 = f_tb_addr ? _5709 : _5707;
    assign _5712 = f_tb_home ? _1700 : _5710;
    assign _5435 = f_w_rx_pin[1:0];
    assign _5437 = _5435 == _3566;
    assign f_tb_addr = _1867 & _5437;
    assign _5431 = f_w_rx_pin[1:0];
    assign _5433 = _5431 == _3004;
    assign f_tb_home = _1867 & _5433;
    assign _5439 = f_tb_home | f_tb_addr;
    assign _5440 = _5439 | f_tb_load;
    assign _5441 = _5440 | f_tb_store;
    assign _5713 = _5441 ? _5712 : f_tb_ptr;
    assign _5715 = f_start_ok ? _1700 : _5713;
    assign _266 = _5715;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tb_ptr <= _1700;
        else
            f_tb_ptr <= _266;
    end
    assign _1725 = f_tb_ptr & _1724;
    assign _1726 = { gnd,
                     _1725 };
    assign _268 = host_tbl_base;
    assign _1698 = { _268,
                     _1846 };
    assign f_tb_addr_now = _1698 | _1726;
    assign _1728 = { gnd,
                     f_tb_addr_now };
    assign _1731 = _1728 < _1730;
    assign _1732 = ~ _1731;
    assign _270 = host_tbl_ro;
    assign _1695 = ~ _270;
    assign _1696 = f_tb_store & _1695;
    assign _1733 = _1696 & _1732;
    assign f_tb_acc = _1733 & _1841;
    assign _5719 = f_tb_acc ? _1892 : _5717;
    assign _5721 = f_spec_we ? _1890 : _5719;
    assign _271 = _5721;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_tb_wv <= _1890;
        else
            f_tb_wv <= _271;
    end
    assign _5899 = f_tb_wv | f_tb_rv;
    assign _5901 = _5899 ? _5900 : _5697;
    assign _5904 = f_pkt_g1 ? _5903 : _5901;
    assign _1772 = ~ _1771;
    assign _1767 = ~ _1766;
    assign _6847 = ~ _1974;
    assign _6848 = _505 & _6847;
    assign _6849 = _6848 | _2552;
    assign _6852 = _6849 ? _3004 : _3566;
    assign _6840 = ~ _2576;
    assign _6841 = _2568 & _6840;
    assign _6842 = _1059 | _6841;
    assign _6843 = _6842 | _6832;
    assign _6845 = _6843 ? _3566 : _6839;
    assign _6826 = g_run_0 + _2230;
    assign _6823 = g_run_0 + _2230;
    assign _6819 = vdd == g_last_0;
    assign _6817 = g_run_0 == _2189;
    assign _6818 = ~ _6817;
    assign _6820 = _6818 & _6819;
    assign _6824 = _6820 ? _6823 : _2230;
    assign _6815 = _491 == _3566;
    assign _6827 = _6815 ? _6826 : _6824;
    assign _6828 = _6827 == _273;
    assign _6809 = g_run_0 + _2230;
    assign _6805 = gnd == g_last_0;
    assign _6803 = g_run_0 == _2189;
    assign _6804 = ~ _6803;
    assign _6806 = _6804 & _6805;
    assign _6810 = _6806 ? _6809 : _2230;
    assign _6801 = _491 == _3566;
    assign _6812 = _6801 ? _2189 : _6810;
    assign _6813 = _6812 == _273;
    assign _6829 = _2220 ? _6828 : _6813;
    assign _6830 = _2197 & _6829;
    assign _6831 = ~ _6830;
    assign _6797 = g_left_0 == _5202;
    assign _6795 = g_left_0 == _5429;
    assign _6798 = _5261 ? _6797 : _6795;
    assign _6790 = g_cnt_0 + _7125;
    assign _6791 = _6790 == _2522;
    assign _6788 = g_cnt_0 == _2522;
    assign _6792 = _2524 ? _6791 : _6788;
    assign _6786 = ~ _2229;
    assign _6784 = ~ g_hunt_0;
    assign _6785 = _2172 & _6784;
    assign _6787 = _6785 & _6786;
    assign _6793 = _6787 & _6792;
    assign _6799 = _6793 & _6798;
    assign _6832 = _6799 & _6831;
    assign _6834 = _6832 ? _2976 : _6783;
    assign _6836 = _2229 ? _4126 : _6834;
    assign _6780 = _2576 ? _6778 : _2976;
    assign _6774 = _1759 & _1993;
    assign _6776 = _6774 ? _3566 : g_mode_0;
    assign _6778 = _2554 ? _3566 : _6776;
    assign _6781 = _2568 ? _6780 : _6778;
    assign _6783 = _2187 ? _4126 : _6781;
    assign _2135 = _2129 == _1676;
    assign _2132 = _2048 == _2129;
    assign _2123 = _479[15:2];
    assign _2124 = { _4126,
                     _2123 };
    assign _2120 = _479[15:1];
    assign _2121 = { _1890,
                     _2120 };
    assign _2125 = _2121 + _2124;
    assign _2117 = _479[15:1];
    assign _2118 = { _1890,
                     _2117 };
    assign _2115 = _505 & _1995;
    assign _2126 = _2115 ? _2125 : _2118;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2129 <= _1676;
        else
            _2129 <= _2126;
    end
    assign _2130 = g_ph_0 == _2129;
    assign _2114 = ~ _2113;
    assign _2131 = _2114 & _2130;
    assign _2133 = _2107 ? _2132 : _2131;
    assign _2136 = _2005 ? _2135 : _2133;
    assign _6766 = ~ _2087;
    assign _6764 = ~ _2209;
    assign _6762 = ~ _1974;
    assign _6763 = _1995 & _6762;
    assign _6765 = _6763 & _6764;
    assign _6767 = _6765 & _6766;
    assign _6760 = ~ _5242;
    assign _6761 = g_hunt_0 & _6760;
    assign _6768 = _6761 & _6767;
    assign _6769 = _2504 ? _6768 : _6759;
    assign _2227 = _2220 == _2226;
    assign _2228 = ~ _2227;
    assign _273 = host_lane0_stuff_len;
    assign _6751 = g_run_0 + _2230;
    assign _6752 = _2220 ? _6751 : _2189;
    assign _6747 = g_run_0 + _2230;
    assign _6743 = _2220 == g_last_0;
    assign _6741 = g_run_0 == _2189;
    assign _6742 = ~ _6741;
    assign _6744 = _6742 & _6743;
    assign _6748 = _6744 ? _6747 : _2230;
    assign _6739 = _491 == _3566;
    assign _6753 = _6739 ? _6752 : _6748;
    assign _6754 = _2229 ? _6737 : _6753;
    assign _6733 = g_run_0 + _2230;
    assign _6734 = _5861 ? _6733 : _2189;
    assign _6729 = g_run_0 + _2230;
    assign _6725 = _5861 == g_last_0;
    assign _6723 = g_run_0 == _2189;
    assign _6724 = ~ _6723;
    assign _6726 = _6724 & _6725;
    assign _6730 = _6726 ? _6729 : _2230;
    assign _6721 = _491 == _3566;
    assign _6735 = _6721 ? _6734 : _6730;
    assign _6736 = _2576 ? _6735 : g_run_0;
    assign _2556 = ~ _505;
    assign _6718 = ~ _1786;
    assign _6711 = _1771 ? _1892 : _1766;
    assign _274 = _1766;
    assign _3250 = ~ _274;
    assign _6514 = _445 + _5202;
    assign _6512 = _445 - _5202;
    assign _6515 = _4730 ? _6514 : _6512;
    assign _2599 = _445 == _2971;
    assign _4729 = ~ _2599;
    assign _4726 = ~ _443;
    assign _276 = host_tx_push;
    assign _4727 = _276 & _4726;
    assign _6508 = _5896 ? _2629 : _1890;
    assign _2721 = _423 & _439;
    assign _2722 = ~ _2721;
    assign _2715 = ~ g_rx_push;
    assign _2709 = g_bitpos + _2230;
    assign _2704 = ~ _2466;
    assign g_tx_bit = _2694 & _2702;
    assign _2705 = g_tx_bit & _2704;
    assign _2706 = _2705 & g_data_left;
    assign _2707 = _2659 | _2706;
    assign _2710 = _2707 ? _2709 : g_bitpos;
    assign _2712 = _2710 == _2189;
    assign _2713 = ~ _2712;
    assign _2675 = ~ _398;
    assign _2674 = _2673 & _439;
    assign _2676 = _2674 & _2675;
    assign _2714 = _2676 & _2713;
    assign _2716 = _2714 & _2715;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2719 <= _1890;
        else
            _2719 <= _2716;
    end
    assign _2666 = _2241 & _398;
    assign _2667 = ~ _2666;
    assign _2664 = g_bitpos == _3345;
    assign _2655 = g_cnt[5:0];
    assign _2656 = _2655 < _388;
    assign _2657 = ~ _2656;
    assign _2651 = g_cnt[15:6];
    assign _2653 = _2651 == _3507;
    assign _2654 = ~ _2653;
    assign _2658 = _2654 | _2657;
    assign _2635 = ~ g_hunt;
    assign _6496 = ~ _2244;
    assign _6497 = _439 & _6496;
    assign _6498 = _6497 | _2678;
    assign _6501 = _6498 ? _3004 : _3566;
    assign _6489 = ~ _2702;
    assign _6490 = _2694 & _6489;
    assign _6491 = _1073 | _6490;
    assign _6492 = _6491 | _6481;
    assign _6494 = _6492 ? _3566 : _6488;
    assign _6475 = g_run + _2230;
    assign _6472 = g_run + _2230;
    assign _6468 = vdd == g_last;
    assign _6466 = g_run == _2189;
    assign _6467 = ~ _6466;
    assign _6469 = _6467 & _6468;
    assign _6473 = _6469 ? _6472 : _2230;
    assign _6464 = _426 == _3566;
    assign _6476 = _6464 ? _6475 : _6473;
    assign _6477 = _6476 == _280;
    assign _6458 = g_run + _2230;
    assign _6454 = gnd == g_last;
    assign _6452 = g_run == _2189;
    assign _6453 = ~ _6452;
    assign _6455 = _6453 & _6454;
    assign _6459 = _6455 ? _6458 : _2230;
    assign _6450 = _426 == _3566;
    assign _6461 = _6450 ? _2189 : _6459;
    assign _6462 = _6461 == _280;
    assign _6478 = _2484 ? _6477 : _6462;
    assign _6479 = _2461 & _6478;
    assign _6480 = ~ _6479;
    assign _6446 = g_left == _5202;
    assign _6444 = g_left == _5429;
    assign _6447 = _5179 ? _6446 : _6444;
    assign _6439 = g_cnt + _7125;
    assign _6440 = _6439 == _2648;
    assign _6437 = g_cnt == _2648;
    assign _6441 = _2650 ? _6440 : _6437;
    assign _6435 = ~ _2493;
    assign _6433 = ~ g_hunt;
    assign _6434 = _2436 & _6433;
    assign _6436 = _6434 & _6435;
    assign _6442 = _6436 & _6441;
    assign _6448 = _6442 & _6447;
    assign _6481 = _6448 & _6480;
    assign _6483 = _6481 ? _2976 : _6432;
    assign _6485 = _2493 ? _4126 : _6483;
    assign _6429 = _2702 ? _6427 : _2976;
    assign _6423 = _1803 & _2263;
    assign _6425 = _6423 ? _3566 : g_mode;
    assign _6427 = _2680 ? _3566 : _6425;
    assign _6430 = _2694 ? _6429 : _6427;
    assign _5752 = _2702 ? _5751 : _5724;
    assign _5753 = _2694 ? _5752 : _5724;
    assign _277 = _5753;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5724 <= _1890;
        else
            _5724 <= _277;
    end
    assign _5765 = ~ _5751;
    assign _5763 = ~ f_lane1_out;
    assign _5764 = _5751 ? f_lane1_out : _5763;
    always @* begin
        case (_433)
        0:
            _5766 = _5751;
        1:
            _5766 = _5764;
        2:
            _5766 = _5765;
        default:
            _5766 = _5751;
        endcase
    end
    assign _5767 = _2702 ? _5766 : _1892;
    assign _5768 = _2694 ? _5767 : f_lane1_out;
    assign _5760 = ~ _2693;
    assign _5757 = _433 == _3566;
    assign _5754 = ~ _439;
    assign _5755 = _1805 & _5754;
    assign _5758 = _5755 & _5757;
    assign _5759 = _5758 & _2435;
    assign _5761 = _5759 & _5760;
    assign _5769 = _5761 ? _5724 : _5768;
    assign _5771 = _2451 ? _1892 : _5769;
    assign _5773 = _2673 ? _1892 : _5771;
    assign _5775 = _2241 ? _1892 : _5773;
    assign _5777 = _2239 ? _1892 : _5775;
    assign _278 = _5777;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _278;
    end
    assign _2449 = _2256 == f_lane1_out;
    assign _2450 = ~ _2449;
    assign _2402 = _2396 == _1676;
    assign _2399 = _2315 == _2396;
    assign _2390 = _412[15:2];
    assign _2391 = { _4126,
                     _2390 };
    assign _2387 = _412[15:1];
    assign _2388 = { _1890,
                     _2387 };
    assign _2392 = _2388 + _2391;
    assign _2384 = _412[15:1];
    assign _2385 = { _1890,
                     _2384 };
    assign _2382 = _439 & _2265;
    assign _2393 = _2382 ? _2392 : _2385;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2396 <= _1676;
        else
            _2396 <= _2393;
    end
    assign _2397 = g_ph == _2396;
    assign _2381 = ~ _2380;
    assign _2398 = _2381 & _2397;
    assign _2400 = _2374 ? _2399 : _2398;
    assign _2403 = _2275 ? _2402 : _2400;
    assign _6415 = ~ _2354;
    assign _6413 = ~ _2473;
    assign _6411 = ~ _2244;
    assign _6412 = _2265 & _6411;
    assign _6414 = _6412 & _6413;
    assign _6416 = _6414 & _6415;
    assign _6409 = ~ _5157;
    assign _6410 = g_hunt & _6409;
    assign _6417 = _6410 & _6416;
    assign _6418 = _2630 ? _6417 : _6408;
    assign _2491 = _2484 == _2490;
    assign _2492 = ~ _2491;
    assign _280 = host_lane1_stuff_len;
    assign _6400 = g_run + _2230;
    assign _6401 = _2484 ? _6400 : _2189;
    assign _6396 = g_run + _2230;
    assign _6392 = _2484 == g_last;
    assign _6390 = g_run == _2189;
    assign _6391 = ~ _6390;
    assign _6393 = _6391 & _6392;
    assign _6397 = _6393 ? _6396 : _2230;
    assign _6388 = _426 == _3566;
    assign _6402 = _6388 ? _6401 : _6397;
    assign _6403 = _2493 ? _6386 : _6402;
    assign _6382 = g_run + _2230;
    assign _6383 = _5751 ? _6382 : _2189;
    assign _6378 = g_run + _2230;
    assign _5780 = _2493 ? _5779 : _2484;
    assign _5778 = _2702 ? _5751 : g_last;
    assign _5779 = _2694 ? _5778 : g_last;
    assign _5781 = _2436 ? _5780 : _5779;
    assign _5783 = _2241 ? _1892 : _5781;
    assign _281 = _5783;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_last <= vdd;
        else
            g_last <= _281;
    end
    assign _2489 = ~ g_last;
    assign _2486 = _426 == _3004;
    assign _2490 = _2486 ? _2489 : gnd;
    assign _5748 = _5740[7:7];
    assign _5747 = _5740[6:6];
    assign _5746 = _5740[5:5];
    assign _5745 = _5740[4:4];
    assign _5744 = _5740[3:3];
    assign _5743 = _5740[2:2];
    assign _5742 = _5740[1:1];
    assign _5738 = _5730[7:7];
    assign _5737 = _5730[6:6];
    assign _5736 = _5730[5:5];
    assign _5735 = _5730[4:4];
    assign _5734 = _5730[3:3];
    assign _5733 = _5730[2:2];
    assign _5732 = _5730[1:1];
    assign _5731 = _5730[0:0];
    assign _5739 = { _5731,
                     _5732,
                     _5733,
                     _5734,
                     _5735,
                     _5736,
                     _5737,
                     _5738 };
    assign _5740 = _300 ? _5730 : _5739;
    assign _5741 = _5740[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _5749 = _5741;
        1:
            _5749 = _5742;
        2:
            _5749 = _5743;
        3:
            _5749 = _5744;
        4:
            _5749 = _5745;
        5:
            _5749 = _5746;
        6:
            _5749 = _5747;
        default:
            _5749 = _5748;
        endcase
    end
    assign _283 = host_lane1_crc_inv;
    assign _285 = host_lane1_init;
    assign _5819 = g_crc[30:0];
    assign _5821 = { _5819,
                     _1890 };
    assign _5812 = g_crc[31:31];
    assign _5813 = _2484 ^ _5812;
    assign _5815 = _5813 ? _287 : _3049;
    assign _5809 = g_crc[30:0];
    assign _5811 = { _5809,
                     _1890 };
    assign _5816 = _5811 ^ _5815;
    assign _5805 = g_cnt[5:0];
    assign _5806 = _5805 < _390;
    assign _5807 = ~ _5806;
    assign _5800 = g_cnt[15:6];
    assign _5802 = _5800 == _3507;
    assign _5803 = ~ _5802;
    assign _5799 = ~ _416;
    assign _5804 = _5799 | _5803;
    assign _5808 = _5804 | _5807;
    assign _5817 = _5808 ? _5816 : _5798;
    assign _5818 = _2650 ? _5817 : _5798;
    assign _5822 = _5179 ? _5821 : _5818;
    assign _5823 = _2630 ? _5822 : _5798;
    assign _5824 = _2493 ? _5798 : _5823;
    assign _287 = host_lane1_poly;
    assign _5790 = g_crc[31:31];
    assign _5791 = _5751 ^ _5790;
    assign _5793 = _5791 ? _287 : _3049;
    assign _5787 = g_crc[30:0];
    assign _5789 = { _5787,
                     _1890 };
    assign _5794 = _5789 ^ _5793;
    assign _5784 = g_crc[30:0];
    assign _5786 = { _5784,
                     _1890 };
    assign _5795 = g_data_left ? _5794 : _5786;
    assign _5796 = _2466 ? g_crc : _5795;
    assign _5797 = _2702 ? _5796 : g_crc;
    assign _5798 = _2694 ? _5797 : g_crc;
    assign _5825 = _2436 ? _5824 : _5798;
    assign _5826 = _2241 ? _285 : _5825;
    assign _5828 = _2239 ? _3049 : _5826;
    assign _288 = _5828;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_crc <= _3049;
        else
            g_crc <= _288;
    end
    assign _5183 = g_crc[31:31];
    assign _5184 = _5183 ^ _283;
    assign _5750 = g_data_left ? _5749 : _5184;
    assign _5751 = _2466 ? _2490 : _5750;
    assign _6374 = _5751 == g_last;
    assign _6372 = g_run == _2189;
    assign _6373 = ~ _6372;
    assign _6375 = _6373 & _6374;
    assign _6379 = _6375 ? _6378 : _2230;
    assign _6370 = _426 == _3566;
    assign _6384 = _6370 ? _6383 : _6379;
    assign _6385 = _2702 ? _6384 : g_run;
    assign _2432 = f_strobes[7:7];
    assign _2431 = f_strobes[6:6];
    assign _2430 = f_strobes[5:5];
    assign _2429 = f_strobes[4:4];
    assign _2428 = f_strobes[3:3];
    assign _2427 = f_strobes[2:2];
    assign _2426 = f_strobes[1:1];
    assign _4449 = ~ _2693;
    assign _4442 = _2694 & _4441;
    assign _5829 = _4442 ? _2702 : g_ck_slot;
    assign _4435 = _2451 | _2673;
    assign _4436 = _4435 | _2241;
    assign _4437 = _4436 | _2239;
    assign _5831 = _4437 ? _1890 : _5829;
    assign _289 = _5831;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_ck_slot <= _1890;
        else
            g_ck_slot <= _289;
    end
    assign _4440 = ~ _435;
    assign _291 = host_lane1_ck_en;
    assign _4438 = ~ _439;
    assign _4439 = _4438 & _291;
    assign _4441 = _4439 & _4440;
    assign _4443 = _4441 & _1805;
    assign _4447 = _4443 & g_ck_slot;
    assign _4448 = _4447 & _2435;
    assign f_strobe1 = _4448 & _4449;
    assign _4471 = ~ _2567;
    assign _4464 = _2568 & _4463;
    assign _6093 = _4464 ? _2576 : g_ck_slot_0;
    assign _5862 = _2576 ? _5861 : _5834;
    assign _5863 = _2568 ? _5862 : _5834;
    assign _292 = _5863;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5834 <= _1890;
        else
            _5834 <= _292;
    end
    assign _6080 = ~ _5861;
    assign _6078 = ~ f_lane0_out;
    assign _6079 = _5861 ? f_lane0_out : _6078;
    assign _5866 = _2229 ? _5865 : _2220;
    assign _5864 = _2576 ? _5861 : g_last_0;
    assign _5865 = _2568 ? _5864 : g_last_0;
    assign _5867 = _2172 ? _5866 : _5865;
    assign _5869 = _1971 ? _1892 : _5867;
    assign _293 = _5869;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_last_0 <= vdd;
        else
            g_last_0 <= _293;
    end
    assign _2225 = ~ g_last_0;
    assign _2222 = _491 == _3004;
    assign _2226 = _2222 ? _2225 : gnd;
    assign _5858 = _5850[7:7];
    assign _5857 = _5850[6:6];
    assign _5856 = _5850[5:5];
    assign _5855 = _5850[4:4];
    assign _5854 = _5850[3:3];
    assign _5853 = _5850[2:2];
    assign _5852 = _5850[1:1];
    assign _5848 = _5840[7:7];
    assign _5847 = _5840[6:6];
    assign _5846 = _5840[5:5];
    assign _5845 = _5840[4:4];
    assign _5844 = _5840[3:3];
    assign _5843 = _5840[2:2];
    assign _5842 = _5840[1:1];
    assign _5878 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5880 = _5877 ? _1890 : _5878;
    assign _5882 = _5875 ? _1890 : _5880;
    assign _294 = _5882;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1771 <= _1890;
        else
            _1771 <= _294;
    end
    assign _5886 = _1771 ? _1965 : _5885;
    assign _295 = _5886;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5885 <= _1944;
        else
            _5885 <= _295;
    end
    assign _296 = _5885;
    assign _4921 = _4733 == _4360;
    assign _4922 = _4730 & _4921;
    assign _4919 = 9'b000000000;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4923 <= _4919;
        else
            if (_4922)
                _4923 <= _4723;
    end
    assign _4915 = _4733 == _4354;
    assign _4916 = _4730 & _4915;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4917 <= _4919;
        else
            if (_4916)
                _4917 <= _4723;
    end
    assign _4909 = _4733 == _4348;
    assign _4910 = _4730 & _4909;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4911 <= _4919;
        else
            if (_4910)
                _4911 <= _4723;
    end
    assign _4903 = _4733 == _4342;
    assign _4904 = _4730 & _4903;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4905 <= _4919;
        else
            if (_4904)
                _4905 <= _4723;
    end
    assign _4897 = _4733 == _4336;
    assign _4898 = _4730 & _4897;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4899 <= _4919;
        else
            if (_4898)
                _4899 <= _4723;
    end
    assign _4891 = _4733 == _4330;
    assign _4892 = _4730 & _4891;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4893 <= _4919;
        else
            if (_4892)
                _4893 <= _4723;
    end
    assign _4885 = _4733 == _4324;
    assign _4886 = _4730 & _4885;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4887 <= _4919;
        else
            if (_4886)
                _4887 <= _4723;
    end
    assign _4879 = _4733 == _4318;
    assign _4880 = _4730 & _4879;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4881 <= _4919;
        else
            if (_4880)
                _4881 <= _4723;
    end
    assign _4873 = _4733 == _4312;
    assign _4874 = _4730 & _4873;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4875 <= _4919;
        else
            if (_4874)
                _4875 <= _4723;
    end
    assign _4867 = _4733 == _4306;
    assign _4868 = _4730 & _4867;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4869 <= _4919;
        else
            if (_4868)
                _4869 <= _4723;
    end
    assign _4861 = _4733 == _4300;
    assign _4862 = _4730 & _4861;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4863 <= _4919;
        else
            if (_4862)
                _4863 <= _4723;
    end
    assign _4855 = _4733 == _4294;
    assign _4856 = _4730 & _4855;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4857 <= _4919;
        else
            if (_4856)
                _4857 <= _4723;
    end
    assign _4849 = _4733 == _4288;
    assign _4850 = _4730 & _4849;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4851 <= _4919;
        else
            if (_4850)
                _4851 <= _4723;
    end
    assign _4843 = _4733 == _4282;
    assign _4844 = _4730 & _4843;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4845 <= _4919;
        else
            if (_4844)
                _4845 <= _4723;
    end
    assign _4837 = _4733 == _4276;
    assign _4838 = _4730 & _4837;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4839 <= _4919;
        else
            if (_4838)
                _4839 <= _4723;
    end
    assign _4831 = _4733 == _4270;
    assign _4832 = _4730 & _4831;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4833 <= _4919;
        else
            if (_4832)
                _4833 <= _4723;
    end
    assign _4825 = _4733 == _4264;
    assign _4826 = _4730 & _4825;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4827 <= _4919;
        else
            if (_4826)
                _4827 <= _4723;
    end
    assign _4819 = _4733 == _4258;
    assign _4820 = _4730 & _4819;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4821 <= _4919;
        else
            if (_4820)
                _4821 <= _4723;
    end
    assign _4813 = _4733 == _4252;
    assign _4814 = _4730 & _4813;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4815 <= _4919;
        else
            if (_4814)
                _4815 <= _4723;
    end
    assign _4807 = _4733 == _4246;
    assign _4808 = _4730 & _4807;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4809 <= _4919;
        else
            if (_4808)
                _4809 <= _4723;
    end
    assign _4801 = _4733 == _4240;
    assign _4802 = _4730 & _4801;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4803 <= _4919;
        else
            if (_4802)
                _4803 <= _4723;
    end
    assign _4795 = _4733 == _4234;
    assign _4796 = _4730 & _4795;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4797 <= _4919;
        else
            if (_4796)
                _4797 <= _4723;
    end
    assign _4789 = _4733 == _4228;
    assign _4790 = _4730 & _4789;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4791 <= _4919;
        else
            if (_4790)
                _4791 <= _4723;
    end
    assign _4783 = _4733 == _4222;
    assign _4784 = _4730 & _4783;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4785 <= _4919;
        else
            if (_4784)
                _4785 <= _4723;
    end
    assign _4777 = _4733 == _4216;
    assign _4778 = _4730 & _4777;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4779 <= _4919;
        else
            if (_4778)
                _4779 <= _4723;
    end
    assign _4771 = _4733 == _4210;
    assign _4772 = _4730 & _4771;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4773 <= _4919;
        else
            if (_4772)
                _4773 <= _4723;
    end
    assign _4765 = _4733 == _4204;
    assign _4766 = _4730 & _4765;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4767 <= _4919;
        else
            if (_4766)
                _4767 <= _4723;
    end
    assign _4759 = _4733 == _4198;
    assign _4760 = _4730 & _4759;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4761 <= _4919;
        else
            if (_4760)
                _4761 <= _4723;
    end
    assign _4753 = _4733 == _4192;
    assign _4754 = _4730 & _4753;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4755 <= _4919;
        else
            if (_4754)
                _4755 <= _4723;
    end
    assign _4747 = _4733 == _4186;
    assign _4748 = _4730 & _4747;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4749 <= _4919;
        else
            if (_4748)
                _4749 <= _4723;
    end
    assign _4741 = _4733 == _3462;
    assign _4742 = _4730 & _4741;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4743 <= _4919;
        else
            if (_4742)
                _4743 <= _4723;
    end
    assign _5888 = _4733 + _3462;
    assign _5889 = _4730 ? _5888 : _4733;
    assign _297 = _5889;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4733 <= _3460;
        else
            _4733 <= _297;
    end
    assign _4735 = _4733 == _3460;
    assign _4736 = _4730 & _4735;
    assign _5896 = _2629 & _2723;
    assign _5897 = _5896 ? g_byte : _5894;
    assign _5895 = _5891 ? g_byte : _5894;
    assign _5898 = _2727 ? _5897 : _5895;
    assign _298 = _5898;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5894 <= _1944;
        else
            _5894 <= _298;
    end
    assign _5919 = g_byte[7:1];
    assign _5920 = { _2484,
                     _5919 };
    assign _5917 = g_byte[6:0];
    assign _5918 = { _5917,
                     _2484 };
    assign _300 = host_lane1_lsb_first;
    assign _5921 = _300 ? _5920 : _5918;
    assign _5922 = _2659 ? _5921 : _5916;
    assign _5923 = _2650 ? _5922 : _5916;
    assign _5924 = _2630 ? _5923 : _5916;
    assign _5925 = _2493 ? _5916 : _5924;
    assign _1964 = _510[127:120];
    assign _1963 = _510[119:112];
    assign _1962 = _510[111:104];
    assign _1961 = _510[103:96];
    assign _1960 = _510[95:88];
    assign _1959 = _510[87:80];
    assign _1958 = _510[79:72];
    assign _1957 = _510[71:64];
    assign _1956 = _510[63:56];
    assign _1955 = _510[55:48];
    assign _1954 = _510[47:40];
    assign _1953 = _510[39:32];
    assign _1952 = _510[31:24];
    assign _1951 = _510[23:16];
    assign _1950 = _510[15:8];
    assign _1949 = _510[7:0];
    assign _5908 = _5907[3:0];
    assign _301 = _5908;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1948 <= _1846;
        else
            _1948 <= _301;
    end
    always @* begin
        case (_1948)
        0:
            _1965 = _1949;
        1:
            _1965 = _1950;
        2:
            _1965 = _1951;
        3:
            _1965 = _1952;
        4:
            _1965 = _1953;
        5:
            _1965 = _1954;
        6:
            _1965 = _1955;
        7:
            _1965 = _1956;
        8:
            _1965 = _1957;
        9:
            _1965 = _1958;
        10:
            _1965 = _1959;
        11:
            _1965 = _1960;
        12:
            _1965 = _1961;
        13:
            _1965 = _1962;
        14:
            _1965 = _1963;
        default:
            _1965 = _1964;
        endcase
    end
    assign _5912 = _1815 ? _1965 : _5911;
    assign _302 = _5912;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5911 <= _1944;
        else
            _5911 <= _302;
    end
    assign _303 = _5911;
    assign _5725 = ~ _439;
    assign _5726 = _423 & _5725;
    assign _5727 = _5726 ? _303 : _4925;
    assign _5729 = _3262 ? _2618 : _5727;
    assign _5730 = _3257 ? _5729 : g_byte;
    assign _5913 = g_data_left ? _5730 : g_byte;
    assign _5914 = _2466 ? g_byte : _5913;
    assign _5915 = _2702 ? _5914 : g_byte;
    assign _5916 = _2694 ? _5915 : g_byte;
    assign _5926 = _2436 ? _5925 : _5916;
    assign _304 = _5926;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_byte <= _1944;
        else
            g_byte <= _304;
    end
    assign _6001 = _2629 ? _5894 : g_byte;
    assign _5934 = _5933 ? f_eng_d : _5931;
    assign _5932 = _5928 ? f_eng_d : _5931;
    assign _5935 = _2792 ? _5934 : _5932;
    assign _5936 = _318 ? _5931 : _5935;
    assign _305 = _5936;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5931 <= _1944;
        else
            _5931 <= _305;
    end
    assign _4709 = f_rx_sr[0:0];
    assign _4711 = { _4709,
                     _3561 };
    assign _4707 = f_rx_sr[7:7];
    assign _4708 = { _3561,
                     _4707 };
    assign _4712 = f_rx_msb ? _4711 : _4708;
    assign _4702 = f_rx_sr[1:0];
    assign _4704 = { _4702,
                     _5429 };
    assign _4700 = f_rx_sr[7:6];
    assign _4701 = { _5429,
                     _4700 };
    assign _4705 = f_rx_msb ? _4704 : _4701;
    assign _4695 = f_rx_sr[2:0];
    assign _4697 = { _4695,
                     _3460 };
    assign _4693 = f_rx_sr[7:5];
    assign _4694 = { _3460,
                     _4693 };
    assign _4698 = f_rx_msb ? _4697 : _4694;
    assign _4688 = f_rx_sr[3:0];
    assign _4690 = { _4688,
                     _1846 };
    assign _4686 = f_rx_sr[7:4];
    assign _4687 = { _1846,
                     _4686 };
    assign _4691 = f_rx_msb ? _4690 : _4687;
    assign _4681 = f_rx_sr[4:0];
    assign _4683 = { _4681,
                     _2189 };
    assign _4679 = f_rx_sr[7:3];
    assign _4680 = { _2189,
                     _4679 };
    assign _4684 = f_rx_msb ? _4683 : _4680;
    assign _4674 = f_rx_sr[5:0];
    assign _4676 = { _4674,
                     _4126 };
    assign _4672 = f_rx_sr[7:2];
    assign _4673 = { _4126,
                     _4672 };
    assign _4677 = f_rx_msb ? _4676 : _4673;
    assign _4667 = f_rx_sr[6:0];
    assign _4669 = { _4667,
                     _1890 };
    assign _4665 = f_rx_sr[7:1];
    assign _4666 = { _1890,
                     _4665 };
    assign _4670 = f_rx_msb ? _4669 : _4666;
    assign _5940 = f_a_rx_op == _3566;
    assign _5942 = _5940 ? _1892 : f_rx_msb;
    assign _5938 = f_a_rx_op == _3004;
    assign _5944 = _5938 ? _1890 : _5942;
    assign _5945 = f_act_en ? _5944 : f_rx_msb;
    assign _306 = _5945;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_rx_msb <= _1890;
        else
            f_rx_msb <= _306;
    end
    assign _4663 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4658 = f_rx_n[2:0];
    assign _4659 = _2189 - _4658;
    always @* begin
        case (_4659)
        0:
            _4713 = _4663;
        1:
            _4713 = _4670;
        2:
            _4713 = _4677;
        3:
            _4713 = _4684;
        4:
            _4713 = _4691;
        5:
            _4713 = _4698;
        6:
            _4713 = _4705;
        default:
            _4713 = _4712;
        endcase
    end
    assign _5963 = _5369[3:0];
    assign _5962 = f_rx_sr[3:0];
    assign _5964 = { _5962,
                     _5963 };
    assign _5960 = _5369[1:0];
    assign _5959 = f_rx_sr[5:0];
    assign _5961 = { _5959,
                     _5960 };
    assign _5957 = _5369[0:0];
    assign _5956 = f_rx_sr[6:0];
    assign _5958 = { _5956,
                     _5957 };
    always @* begin
        case (_5363)
        0:
            _5965 = _5958;
        1:
            _5965 = _5961;
        2:
            _5965 = _5964;
        default:
            _5965 = _5369;
        endcase
    end
    assign _5953 = f_rx_sr[7:4];
    assign _5952 = _5369[3:0];
    assign _5954 = { _5952,
                     _5953 };
    assign _5950 = f_rx_sr[7:2];
    assign _5949 = _5369[1:0];
    assign _5951 = { _5949,
                     _5950 };
    assign _5947 = f_rx_sr[7:1];
    always @* begin
        case (_5363)
        0:
            _5368 = _2622;
        1:
            _5368 = _4409;
        2:
            _5368 = _4410;
        default:
            _5368 = _2618;
        endcase
    end
    assign _5351 = _5349[7:4];
    assign _5352 = { _1846,
                     _5351 };
    assign _5347 = _5345[7:2];
    assign _5348 = { _4126,
                     _5347 };
    assign _5343 = _5341[7:1];
    assign _5344 = { _1890,
                     _5343 };
    assign _308 = host_rx_inv;
    assign _5338 = { _308,
                     _308 };
    assign _5339 = { _5338,
                     _5338 };
    assign _5340 = { _5339,
                     _5339 };
    assign _5341 = f_pins_s ^ _5340;
    assign _5337 = _5334[0:0];
    assign _5345 = _5337 ? _5344 : _5341;
    assign _5336 = _5334[1:1];
    assign _5349 = _5336 ? _5348 : _5345;
    assign _5335 = _5334[2:2];
    assign _5353 = _5335 ? _5352 : _5349;
    assign _5369 = _5353 & _5368;
    assign _5946 = _5369[0:0];
    assign _5948 = { _5946,
                     _5947 };
    always @* begin
        case (_5363)
        0:
            _5955 = _5948;
        1:
            _5955 = _5951;
        2:
            _5955 = _5954;
        default:
            _5955 = _5369;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5966 = f_rx_sr;
        1:
            _5966 = _5955;
        2:
            _5966 = _5965;
        default:
            _5966 = f_rx_sr;
        endcase
    end
    assign _5967 = f_act_en ? _5966 : f_rx_sr;
    assign _309 = _5967;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_rx_sr <= _1944;
        else
            f_rx_sr <= _309;
    end
    assign _4714 = f_partial ? _4713 : f_rx_sr;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_eng_d <= _1944;
        else
            f_eng_d <= _4714;
    end
    assign _5933 = f_eng_wait & f_eng_push;
    assign _5996 = _5933 ? f_eng_wait : _1890;
    assign _5927 = ~ f_eng_wait;
    assign _5928 = _5927 & f_eng_push;
    assign _5994 = _5928 ? _1892 : f_eng_wait;
    assign _5983 = _5981[3:0];
    assign _5361 = _311[4:3];
    assign _311 = host_rx_group;
    assign _5358 = _311[2:0];
    assign _5334 = _5333[2:0];
    assign _5359 = _5334 == _5358;
    assign _5362 = _5359 ? _5361 : _4126;
    assign _5332 = _313[39:35];
    assign _5331 = _313[34:30];
    assign _5330 = _313[29:25];
    assign _5329 = _313[24:20];
    assign _5328 = _313[19:15];
    assign _5327 = _313[14:10];
    assign _5326 = _313[9:5];
    assign _313 = host_rx_map;
    assign _5325 = _313[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5333 = _5325;
        1:
            _5333 = _5326;
        2:
            _5333 = _5327;
        3:
            _5333 = _5328;
        4:
            _5333 = _5329;
        5:
            _5333 = _5330;
        6:
            _5333 = _5331;
        default:
            _5333 = _5332;
        endcase
    end
    assign _5354 = _5333[4:3];
    assign _5356 = _5354 == _4126;
    assign _5357 = ~ _5356;
    assign _5363 = _5357 ? _5354 : _5362;
    always @* begin
        case (_5363)
        0:
            _5980 = _3462;
        1:
            _5980 = _4186;
        2:
            _5980 = _4198;
        default:
            _5980 = _4222;
        endcase
    end
    assign _5975 = { gnd,
                     f_rx_n };
    assign _5981 = _5975 + _5980;
    assign _5982 = _4222 < _5981;
    assign _5985 = _5982 ? _1711 : _5983;
    assign _5971 = f_a_rx_op == _2976;
    assign _5973 = _5971 ? _1846 : f_rx_n;
    assign _5969 = f_a_rx_op == _3566;
    assign _5986 = _5969 ? _5985 : _5973;
    assign _5968 = f_a_rx_op == _3004;
    assign _5987 = _5968 ? _5985 : _5986;
    assign _5988 = f_act_en ? _5987 : f_rx_n;
    assign _314 = _5988;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_rx_n <= _1846;
        else
            f_rx_n <= _314;
    end
    assign _2779 = f_rx_n == _1846;
    assign _2780 = ~ _2779;
    assign _2772 = f_w_rx_pin[0:0];
    assign _2771 = ~ f_entry_now;
    assign f_partial = _2771 & _2772;
    assign _2774 = ~ f_partial;
    assign _2781 = _2774 | _2780;
    assign _1532 = f_w_rx_op == _2976;
    assign _1524 = f_w_rx_pin[2:2];
    assign _1525 = _327 & _1524;
    assign _1533 = _1525 & _1532;
    assign f_tb_store = _1533 & _1693;
    assign _2769 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _4126 : f_w_rx_op;
    assign _2767 = f_a_rx_op == _2976;
    assign _2768 = f_act_en & _2767;
    assign _2770 = _2768 & _2769;
    assign _2782 = _2770 & _2781;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_eng_push <= _1890;
        else
            f_eng_push <= _2782;
    end
    assign _2791 = f_eng_wait | f_eng_push;
    assign _2788 = _2629 | _2723;
    assign _2789 = ~ _2788;
    assign _2787 = ~ _2597;
    assign _2790 = _2787 & _2789;
    assign _2792 = _2790 & _2791;
    assign _5997 = _2792 ? _5996 : _5994;
    assign _316 = host_rx_commit;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _5991 <= _1890;
        else
            _5991 <= f_viol_now;
    end
    assign _317 = _5991;
    assign _5992 = _317 & _316;
    assign _318 = _5992;
    assign _5999 = _318 ? _1890 : _5997;
    assign _319 = _5999;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_eng_wait <= _1890;
        else
            f_eng_wait <= _319;
    end
    assign _6000 = f_eng_wait ? _5931 : f_eng_d;
    assign _6002 = _2727 ? _6001 : _6000;
    assign _6003 = _2597 ? g_byte_0 : _6002;
    assign _320 = _6003;
    assign _321 = _320;
    assign _4722 = { gnd,
                     _321 };
    assign _323 = host_tx_data;
    assign _325 = host_tx_mark;
    assign _4721 = { _325,
                     _323 };
    assign _4723 = _444 ? _4722 : _4721;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4737 <= _4919;
        else
            if (_4736)
                _4737 <= _4723;
    end
    assign _6008 = _4720 + _3462;
    assign _6005 = ~ f_tx_empty;
    assign _3283 = ~ _439;
    assign _3284 = _423 & _3283;
    assign _3285 = ~ _3284;
    assign _3286 = _3282 & _3285;
    assign _3276 = ~ _505;
    assign _3277 = _507 & _3276;
    assign _3278 = ~ _3277;
    assign _3279 = _3275 & _3278;
    assign _3287 = _3279 | _3286;
    assign _1880 = _1876 == _3566;
    assign _1878 = _1876 == _3004;
    assign _1881 = _1878 | _1880;
    assign _1522 = _1181[102:100];
    assign _1521 = _1175[102:100];
    assign _1520 = _1169[102:100];
    assign _1519 = _581[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _1519;
        1:
            f_w_rx_pin = _1520;
        2:
            f_w_rx_pin = _1521;
        default:
            f_w_rx_pin = _1522;
        endcase
    end
    assign _1868 = f_w_rx_pin[1:0];
    assign _1870 = _1868 == _2976;
    assign _1866 = ~ _1865;
    assign _1529 = _1181[97:96];
    assign _1528 = _1175[97:96];
    assign _1527 = _1169[97:96];
    assign _1526 = _581[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _1526;
        1:
            f_w_rx_op = _1527;
        2:
            f_w_rx_op = _1528;
        default:
            f_w_rx_op = _1529;
        endcase
    end
    assign _1859 = f_w_rx_op == _4126;
    assign _327 = host_tbl_en;
    assign _1857 = _327 & _1693;
    assign _1860 = _1857 & _1859;
    assign _1867 = _1860 & _1866;
    assign _1871 = _1867 & _1870;
    assign f_tb_load = _1871 & _1881;
    assign _3239 = ~ f_tb_load;
    assign _3236 = f_a_tx_op == _3566;
    assign _3231 = _660[28:27];
    assign _1875 = _1181[95:94];
    assign _1874 = _1175[95:94];
    assign _1873 = _1169[95:94];
    assign _1872 = _581[95:94];
    always @* begin
        case (f_winner)
        0:
            _1876 = _1872;
        1:
            _1876 = _1873;
        2:
            _1876 = _1874;
        default:
            _1876 = _1875;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3231 : _1876;
    assign _3234 = f_a_tx_op == _3004;
    assign _3237 = _3234 | _3236;
    assign _3238 = f_act_en & _3237;
    assign _3240 = _3238 & _3239;
    assign _6004 = _3240 | _3287;
    assign _328 = _6004;
    assign _6006 = _328 & _6005;
    assign _6009 = _6006 ? _6008 : _4720;
    assign _329 = _6009;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _4720 <= _3460;
        else
            _4720 <= _329;
    end
    always @* begin
        case (_4720)
        0:
            _4924 = _4737;
        1:
            _4924 = _4743;
        2:
            _4924 = _4749;
        3:
            _4924 = _4755;
        4:
            _4924 = _4761;
        5:
            _4924 = _4767;
        6:
            _4924 = _4773;
        7:
            _4924 = _4779;
        8:
            _4924 = _4785;
        9:
            _4924 = _4791;
        10:
            _4924 = _4797;
        11:
            _4924 = _4803;
        12:
            _4924 = _4809;
        13:
            _4924 = _4815;
        14:
            _4924 = _4821;
        15:
            _4924 = _4827;
        16:
            _4924 = _4833;
        17:
            _4924 = _4839;
        18:
            _4924 = _4845;
        19:
            _4924 = _4851;
        20:
            _4924 = _4857;
        21:
            _4924 = _4863;
        22:
            _4924 = _4869;
        23:
            _4924 = _4875;
        24:
            _4924 = _4881;
        25:
            _4924 = _4887;
        26:
            _4924 = _4893;
        27:
            _4924 = _4899;
        28:
            _4924 = _4905;
        29:
            _4924 = _4911;
        30:
            _4924 = _4917;
        default:
            _4924 = _4923;
        endcase
    end
    assign _4925 = _4924[7:0];
    assign _5835 = ~ _505;
    assign _5836 = _507 & _5835;
    assign _5837 = _5836 ? _296 : _4925;
    assign _5839 = _3251 ? _2618 : _5837;
    assign _6016 = g_byte_0[7:1];
    assign _6017 = { _2220,
                     _6016 };
    assign _6014 = g_byte_0[6:0];
    assign _6015 = { _6014,
                     _2220 };
    assign _6018 = _332 ? _6017 : _6015;
    assign _6019 = _2533 ? _6018 : _6013;
    assign _6020 = _2524 ? _6019 : _6013;
    assign _6021 = _2504 ? _6020 : _6013;
    assign _6022 = _2229 ? _6013 : _6021;
    assign _6010 = g_data_left_0 ? _5840 : g_byte_0;
    assign _6011 = _2202 ? g_byte_0 : _6010;
    assign _6012 = _2576 ? _6011 : g_byte_0;
    assign _6013 = _2568 ? _6012 : g_byte_0;
    assign _6023 = _2172 ? _6022 : _6013;
    assign _330 = _6023;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_byte_0 <= _1944;
        else
            g_byte_0 <= _330;
    end
    assign _5840 = _3246 ? _5839 : g_byte_0;
    assign _5841 = _5840[0:0];
    assign _5849 = { _5841,
                     _5842,
                     _5843,
                     _5844,
                     _5845,
                     _5846,
                     _5847,
                     _5848 };
    assign _332 = host_lane0_lsb_first;
    assign _5850 = _332 ? _5840 : _5849;
    assign _5851 = _5850[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5859 = _5851;
        1:
            _5859 = _5852;
        2:
            _5859 = _5853;
        3:
            _5859 = _5854;
        4:
            _5859 = _5855;
        5:
            _5859 = _5856;
        6:
            _5859 = _5857;
        default:
            _5859 = _5858;
        endcase
    end
    assign _334 = host_lane0_crc_inv;
    assign _336 = host_lane0_init;
    assign _6059 = g_crc_0[30:0];
    assign _6061 = { _6059,
                     _1890 };
    assign _6052 = g_crc_0[31:31];
    assign _6053 = _2220 ^ _6052;
    assign _6055 = _6053 ? _338 : _3049;
    assign _6049 = g_crc_0[30:0];
    assign _6051 = { _6049,
                     _1890 };
    assign _6056 = _6051 ^ _6055;
    assign _6045 = g_cnt_0[5:0];
    assign _6046 = _6045 < _455;
    assign _6047 = ~ _6046;
    assign _6040 = g_cnt_0[15:6];
    assign _6042 = _6040 == _3507;
    assign _6043 = ~ _6042;
    assign _6039 = ~ _483;
    assign _6044 = _6039 | _6043;
    assign _6048 = _6044 | _6047;
    assign _6057 = _6048 ? _6056 : _6038;
    assign _6058 = _2524 ? _6057 : _6038;
    assign _6062 = _5261 ? _6061 : _6058;
    assign _6063 = _2504 ? _6062 : _6038;
    assign _6064 = _2229 ? _6038 : _6063;
    assign _338 = host_lane0_poly;
    assign _6030 = g_crc_0[31:31];
    assign _6031 = _5861 ^ _6030;
    assign _6033 = _6031 ? _338 : _3049;
    assign _6027 = g_crc_0[30:0];
    assign _6029 = { _6027,
                     _1890 };
    assign _6034 = _6029 ^ _6033;
    assign _6024 = g_crc_0[30:0];
    assign _6026 = { _6024,
                     _1890 };
    assign _6035 = g_data_left_0 ? _6034 : _6026;
    assign _6036 = _2202 ? g_crc_0 : _6035;
    assign _6037 = _2576 ? _6036 : g_crc_0;
    assign _6038 = _2568 ? _6037 : g_crc_0;
    assign _6065 = _2172 ? _6064 : _6038;
    assign _6066 = _1971 ? _336 : _6065;
    assign _6068 = _1969 ? _3049 : _6066;
    assign _339 = _6068;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_crc_0 <= _3049;
        else
            g_crc_0 <= _339;
    end
    assign _5265 = g_crc_0[31:31];
    assign _5266 = _5265 ^ _334;
    assign _5860 = g_data_left_0 ? _5859 : _5266;
    assign _5861 = _2202 ? _2226 : _5860;
    always @* begin
        case (_494)
        0:
            _6081 = _5861;
        1:
            _6081 = _6079;
        2:
            _6081 = _6080;
        default:
            _6081 = _5861;
        endcase
    end
    assign _6082 = _2576 ? _6081 : _1892;
    assign _6083 = _2568 ? _6082 : f_lane0_out;
    assign _2168 = f_strobes[7:7];
    assign _2167 = f_strobes[6:6];
    assign _2166 = f_strobes[5:5];
    assign _2165 = f_strobes[4:4];
    assign _2164 = f_strobes[3:3];
    assign _2163 = f_strobes[2:2];
    assign _2162 = f_strobes[1:1];
    assign _2161 = f_strobes[0:0];
    assign _341 = host_lane0_samp_dly;
    always @* begin
        case (_341)
        0:
            f_samp0 = _2161;
        1:
            f_samp0 = _2162;
        2:
            f_samp0 = _2163;
        3:
            f_samp0 = _2164;
        4:
            f_samp0 = _2165;
        5:
            f_samp0 = _2166;
        6:
            f_samp0 = _2167;
        default:
            f_samp0 = _2168;
        endcase
    end
    assign _2155 = ~ _2149;
    assign _2156 = _2152 & _2155;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2152 <= _1890;
        else
            _2152 <= _2149;
    end
    assign _2153 = ~ _2152;
    assign _2145 = _585[7:7];
    assign _2144 = _585[6:6];
    assign _2143 = _585[5:5];
    assign _2142 = _585[4:4];
    assign _2141 = _585[3:3];
    assign _2140 = _585[2:2];
    assign _2139 = _585[1:1];
    assign _2138 = _585[0:0];
    assign _343 = host_lane0_clk_pin;
    always @* begin
        case (_343)
        0:
            _2146 = _2138;
        1:
            _2146 = _2139;
        2:
            _2146 = _2140;
        3:
            _2146 = _2141;
        4:
            _2146 = _2142;
        5:
            _2146 = _2143;
        6:
            _2146 = _2144;
        default:
            _2146 = _2145;
        endcase
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2149 <= _1890;
        else
            _2149 <= _2146;
    end
    assign _2154 = _2149 & _2153;
    assign _345 = host_lane0_clk_edge;
    assign _2157 = _345 ? _2156 : _2154;
    assign _2170 = _1973 ? f_samp0 : _2157;
    assign _2563 = g_ph_0 == _1676;
    assign _2560 = ~ _2113;
    assign _2559 = ~ _2107;
    assign _2561 = _2559 & _2560;
    assign _2564 = _2561 & _2563;
    assign _2565 = _2005 ? vdd : _2564;
    assign _2558 = ~ _2001;
    assign _2566 = _2558 & _2565;
    assign _2567 = _1974 ? _2170 : _2566;
    assign _6075 = ~ _2567;
    assign _6072 = _494 == _3566;
    assign _6069 = ~ _505;
    assign _6070 = _1761 & _6069;
    assign _6073 = _6070 & _6072;
    assign _6074 = _6073 & _2171;
    assign _6076 = _6074 & _6075;
    assign _6084 = _6076 ? _5834 : _6083;
    assign _6086 = _2187 ? _1892 : _6084;
    assign _6088 = _2547 ? _1892 : _6086;
    assign _6090 = _1971 ? _1892 : _6088;
    assign _6092 = _1969 ? _1892 : _6090;
    assign _346 = _6092;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _346;
    end
    assign _2185 = _1986 == f_lane0_out;
    assign _2186 = ~ _2185;
    assign _2179 = _494 == _3566;
    assign _2180 = ~ _2179;
    assign _2176 = ~ _500;
    assign _348 = host_lane0_readback;
    assign _2173 = ~ _505;
    assign _2174 = _1761 & _2173;
    assign _2175 = _2174 & _348;
    assign _2177 = _2175 & _2176;
    assign _2181 = _2177 & _2180;
    assign _2182 = _2181 & _2171;
    assign _2187 = _2182 & _2186;
    assign _4457 = _2187 | _2547;
    assign _4458 = _4457 | _1971;
    assign _4459 = _4458 | _1969;
    assign _6095 = _4459 ? _1890 : _6093;
    assign _349 = _6095;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_ck_slot_0 <= _1890;
        else
            g_ck_slot_0 <= _349;
    end
    assign _4462 = ~ _500;
    assign _351 = host_lane0_ck_en;
    assign _4460 = ~ _505;
    assign _4461 = _4460 & _351;
    assign _4463 = _4461 & _4462;
    assign _4465 = _4463 & _1761;
    assign _4469 = _4465 & g_ck_slot_0;
    assign _4470 = _4469 & _2171;
    assign f_strobe0 = _4470 & _4471;
    assign _6096 = f_strobe0 | f_strobe1;
    assign _352 = _6096;
    assign _6110 = f_strobes[6:0];
    assign _6111 = { _6110,
                     _352 };
    assign _6105 = f_lane_cmd == _3347;
    assign _6106 = _6105 & _439;
    assign _6107 = _6106 & _431;
    assign _6101 = f_lane_cmd == _2230;
    assign _6102 = _6101 & _505;
    assign _6103 = _6102 & _498;
    assign _6108 = _6103 | _6107;
    assign _6098 = f_lane_cmd == _2192;
    assign _6099 = _6098 | _531;
    assign _6109 = _6099 | _6108;
    assign _353 = _6109;
    assign _6113 = _353 ? _1944 : _6111;
    assign _354 = _6113;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_strobes <= _1944;
        else
            f_strobes <= _354;
    end
    assign _2425 = f_strobes[0:0];
    assign _356 = host_lane1_samp_dly;
    always @* begin
        case (_356)
        0:
            f_samp1 = _2425;
        1:
            f_samp1 = _2426;
        2:
            f_samp1 = _2427;
        3:
            f_samp1 = _2428;
        4:
            f_samp1 = _2429;
        5:
            f_samp1 = _2430;
        6:
            f_samp1 = _2431;
        default:
            f_samp1 = _2432;
        endcase
    end
    assign _2422 = ~ _2416;
    assign _2423 = _2419 & _2422;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2419 <= _1890;
        else
            _2419 <= _2416;
    end
    assign _2420 = ~ _2419;
    assign _2412 = _585[7:7];
    assign _2411 = _585[6:6];
    assign _2410 = _585[5:5];
    assign _2409 = _585[4:4];
    assign _2408 = _585[3:3];
    assign _2407 = _585[2:2];
    assign _2406 = _585[1:1];
    assign _2405 = _585[0:0];
    assign _358 = host_lane1_clk_pin;
    always @* begin
        case (_358)
        0:
            _2413 = _2405;
        1:
            _2413 = _2406;
        2:
            _2413 = _2407;
        3:
            _2413 = _2408;
        4:
            _2413 = _2409;
        5:
            _2413 = _2410;
        6:
            _2413 = _2411;
        default:
            _2413 = _2412;
        endcase
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2416 <= _1890;
        else
            _2416 <= _2413;
    end
    assign _2421 = _2416 & _2420;
    assign _360 = host_lane1_clk_edge;
    assign _2424 = _360 ? _2423 : _2421;
    assign _2434 = _2243 ? f_samp1 : _2424;
    assign _2689 = g_ph == _1676;
    assign _2686 = ~ _2380;
    assign _2685 = ~ _2374;
    assign _2687 = _2685 & _2686;
    assign _2690 = _2687 & _2689;
    assign _2691 = _2275 ? vdd : _2690;
    assign _2684 = ~ _2271;
    assign _2692 = _2684 & _2691;
    assign _2693 = _2244 ? _2434 : _2692;
    assign _2682 = ~ _439;
    assign _6367 = ~ _1830;
    assign _1828 = f_pkt_addr1 < _1730;
    assign _1829 = ~ _1828;
    assign _1823 = { gnd,
                     _1820 };
    assign _362 = host_pkt1_start;
    assign _1822 = { gnd,
                     _362 };
    assign f_pkt_addr1 = _1822 + _1823;
    assign _1825 = f_pkt_addr1[12:12];
    assign _1826 = ~ _1825;
    assign _364 = host_pkt1_len;
    assign _6126 = 12'b000000000001;
    assign _6127 = _1820 + _6126;
    assign _6124 = _1820 + _6126;
    assign _6122 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6125 = _6122 ? _6124 : _1820;
    assign _1832 = _423 & _439;
    assign _1836 = _1832 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _1836;
    assign _6115 = f_pkt_wr1 ? _1890 : f_pkt_wv1;
    assign _6117 = f_pkt_acc1 ? _1892 : _6115;
    assign _6119 = f_spec_we ? _1890 : _6117;
    assign _365 = _6119;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pkt_wv1 <= _1890;
        else
            f_pkt_wv1 <= _365;
    end
    assign _3394 = ~ f_pkt_wv1;
    assign _3401 = _3394 | f_pkt_wr1;
    assign _3392 = _423 & _439;
    assign f_pkt_push1 = _2720 & _3392;
    assign _3402 = f_pkt_push1 & _3401;
    assign f_pkt_acc1 = _3402 & _1830;
    assign _6128 = f_pkt_acc1 ? _6127 : _6125;
    assign _6130 = _6121 ? _3065 : _6128;
    assign _366 = _6130;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1820 <= _3065;
        else
            _1820 <= _366;
    end
    assign _1821 = _1820 < _364;
    assign _1827 = _1821 & _1826;
    assign _1830 = _1827 & _1829;
    assign _1816 = ~ _1815;
    assign _1811 = ~ _1810;
    assign _1806 = _1803 | _1805;
    assign _6138 = _6121 ? _1892 : _1800;
    assign _6140 = _6136 ? _1890 : _6138;
    assign _367 = _6140;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1800 <= _1890;
        else
            _1800 <= _367;
    end
    assign _1796 = ~ _439;
    assign _1797 = _423 & _1796;
    assign _1801 = _1797 & _1800;
    assign _1807 = _1801 & _1806;
    assign _1812 = _1807 & _1811;
    assign _1817 = _1812 & _1816;
    assign f_pkt_tx_req1 = _1817 & _1830;
    assign _3398 = f_pkt_tx_req1 | _1836;
    assign _6159 = f_pkt_wr0 ? _1890 : f_pkt_wv0;
    assign _552 = 7'b1000000;
    assign _6144 = _552 < _369;
    assign _369 = host_spec_locs;
    assign _6142 = _369 == _3561;
    assign _6145 = _6142 | _6144;
    assign _6147 = _6145 ? _552 : _369;
    assign _6148 = f_spec_we ? _6147 : _554;
    assign _370 = _6148;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _554 <= _552;
        else
            _554 <= _370;
    end
    assign _1730 = { _554,
                     _5429 };
    assign _1784 = f_pkt_addr0 < _1730;
    assign _1785 = ~ _1784;
    assign _1779 = { gnd,
                     _1776 };
    assign _372 = host_pkt0_start;
    assign _1778 = { gnd,
                     _372 };
    assign f_pkt_addr0 = _1778 + _1779;
    assign _1781 = f_pkt_addr0[12:12];
    assign _1782 = ~ _1781;
    assign _374 = host_pkt0_len;
    assign _6154 = _1776 + _6126;
    assign _6151 = _1776 + _6126;
    assign _6149 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6152 = _6149 ? _6151 : _1776;
    assign _6155 = f_pkt_acc0 ? _6154 : _6152;
    assign _6157 = _5877 ? _3065 : _6155;
    assign _375 = _6157;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1776 <= _3065;
        else
            _1776 <= _375;
    end
    assign _1777 = _1776 < _374;
    assign _1783 = _1777 & _1782;
    assign _1786 = _1783 & _1785;
    assign f_pkt_wr0 = f_pkt_g0 & _1792;
    assign _3408 = ~ f_pkt_wv0;
    assign _3412 = _3408 | f_pkt_wr0;
    assign _3406 = _507 & _505;
    assign f_pkt_push0 = _2594 & _3406;
    assign _3413 = f_pkt_push0 & _3412;
    assign f_pkt_acc0 = _3413 & _1786;
    assign _6161 = f_pkt_acc0 ? _1892 : _6159;
    assign _377 = host_spec_locs_we;
    assign f_spec_we = _377 & _1746;
    assign _6163 = f_spec_we ? _1890 : _6161;
    assign _378 = _6163;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pkt_wv0 <= _1890;
        else
            f_pkt_wv0 <= _378;
    end
    assign _1788 = _507 & _505;
    assign _1792 = _1788 & f_pkt_wv0;
    assign _3395 = f_pkt_tx_req0 | _1792;
    assign _3396 = ~ _3395;
    assign _3397 = _1751 & _3396;
    assign f_pkt_g1 = _3397 & _3398;
    assign _6164 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6166 = _6121 ? _1890 : _6164;
    assign _6168 = _6136 ? _1890 : _6166;
    assign _379 = _6168;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1815 <= _1890;
        else
            _1815 <= _379;
    end
    assign _6360 = _1815 ? _1892 : _1810;
    assign _380 = _1810;
    assign _3261 = ~ _380;
    assign _3259 = ~ _439;
    assign _3260 = _423 & _3259;
    assign _3262 = _3260 ? _3261 : f_tx_empty;
    assign _3281 = ~ _3262;
    assign _6176 = g_bitpos + _2230;
    assign _6177 = _2659 ? _6176 : _6174;
    assign _6178 = _2650 ? _6177 : _6174;
    assign _6179 = _2630 ? _6178 : _6174;
    assign _6180 = _2493 ? _6174 : _6179;
    assign _6170 = g_bitpos + _2230;
    assign _6171 = g_data_left ? _6170 : g_bitpos;
    assign _6172 = _2466 ? g_bitpos : _6171;
    assign _6173 = _2702 ? _6172 : g_bitpos;
    assign _6174 = _2694 ? _6173 : g_bitpos;
    assign _6181 = _2436 ? _6180 : _6174;
    assign _6183 = _2241 ? _2189 : _6181;
    assign _381 = _6183;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_bitpos <= _2189;
        else
            g_bitpos <= _381;
    end
    assign _3256 = g_bitpos == _2189;
    assign _6199 = _6198 ? _6196 : g_lim;
    assign _6200 = g_len_cap ? _6199 : g_lim;
    assign _382 = _6200;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_lim <= _1944;
        else
            g_lim <= _382;
    end
    assign _2647 = { _1944,
                     g_lim };
    assign _384 = host_lane1_frame_bits;
    assign _6191 = g_sr[3:0];
    assign _386 = host_lane1_len_max;
    assign _6192 = _386 < _6191;
    assign _6193 = _6192 ? _386 : _6191;
    assign _6195 = { _1890,
                     _6193,
                     _2189 };
    assign _388 = host_lane1_skip;
    assign _6189 = { _4126,
                     _388 };
    assign _6196 = _6189 + _6195;
    assign _6197 = { _1944,
                     _6196 };
    assign _6198 = _6197 < _384;
    assign _6221 = _6198 ? _1892 : g_len_known;
    assign _390 = host_lane1_len_pos;
    assign _6207 = g_cnt[5:0];
    assign _6208 = _6207 == _390;
    assign _6203 = g_cnt[15:6];
    assign _6205 = _6203 == _3507;
    assign _6201 = ~ _416;
    assign _392 = host_lane1_len_en;
    assign _6202 = _392 & _6201;
    assign _6206 = _6202 & _6205;
    assign _6209 = _6206 & _6208;
    assign _6211 = _6209 ? _1892 : g_len_cap;
    assign _6212 = _2650 ? _6211 : g_len_cap;
    assign _6213 = _2630 ? _6212 : g_len_cap;
    assign _6214 = _2493 ? g_len_cap : _6213;
    assign _6215 = _2436 ? _6214 : g_len_cap;
    assign _6217 = g_len_cap ? _1890 : _6215;
    assign _6219 = _2241 ? _1890 : _6217;
    assign _393 = _6219;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_len_cap <= _1890;
        else
            g_len_cap <= _393;
    end
    assign _6222 = g_len_cap ? _6221 : g_len_known;
    assign _6224 = _2241 ? _1890 : _6222;
    assign _394 = _6224;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_len_known <= _1890;
        else
            g_len_known <= _394;
    end
    assign _2648 = g_len_known ? _2647 : _384;
    assign _6349 = g_cnt + _7125;
    assign _6350 = _2650 ? _6349 : _6347;
    assign _6351 = _2630 ? _6350 : _6347;
    assign _6352 = _2493 ? _6347 : _6351;
    assign _6343 = g_cnt + _7125;
    assign _6344 = g_data_left ? _6343 : g_cnt;
    assign _6345 = _2466 ? g_cnt : _6344;
    assign _396 = host_lane1_crc_width;
    assign _6334 = g_left - _5202;
    assign _5177 = ~ g_data_left;
    assign _398 = host_lane1_align;
    assign _6323 = _439 & _398;
    assign _400 = host_lane1_sync_mask;
    assign _402 = host_lane1_sync;
    assign _6226 = _433 == _3004;
    assign _6227 = _6226 ? _2256 : g_prev;
    assign _6228 = _2436 ? _6227 : g_prev;
    assign _6230 = _2241 ? _1892 : _6228;
    assign _403 = _6230;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_prev <= vdd;
        else
            g_prev <= _403;
    end
    assign _2483 = _2256 == g_prev;
    assign _6232 = _6231 ? _2256 : _2479;
    assign _6233 = _2436 ? _2479 : _6232;
    assign _404 = _6233;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2479 <= _1890;
        else
            _2479 <= _404;
    end
    assign _2475 = ~ _2354;
    assign _2353 = ~ g_slip;
    assign _2348 = _2345[17:0];
    assign _2344 = 19'b0000000000000000000;
    assign _2342 = _2282 + _2284;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2345 <= _2344;
        else
            _2345 <= _2342;
    end
    assign _2346 = _2345[18:18];
    assign _2347 = ~ _2346;
    assign _2349 = { _2347,
                     _2348 };
    assign _2340 = _2332[17:0];
    assign _2338 = _2332[18:18];
    assign _2339 = ~ _2338;
    assign _2341 = { _2339,
                     _2340 };
    assign _2350 = _2341 < _2349;
    assign _2335 = _2332[17:0];
    assign _2330 = ~ _2310;
    assign _2329 = ~ _2328;
    assign _2331 = _2329 & _2330;
    assign _2325 = { gnd,
                     g_ph };
    assign _2318 = g_ph == _1676;
    assign _2319 = { _2318,
                     _2318 };
    assign _2320 = { _2319,
                     _2319 };
    assign _2321 = { _2320,
                     _2320 };
    assign _2322 = { _2321,
                     _2321 };
    assign _2323 = { _2322,
                     _2318 };
    assign _2316 = { gnd,
                     _2315 };
    assign _2324 = _2316 | _2323;
    assign _2309 = ~ _2308;
    assign _6302 = ~ g_hoff;
    assign _6299 = _1803 & _2263;
    assign _6300 = _6299 & _2265;
    assign _6301 = _6300 ? _2308 : g_hoff;
    assign _2376 = _2360 < g_ph;
    assign _2377 = ~ _2376;
    assign _2315 = g_ph - _7125;
    assign _6284 = g_ph + _7125;
    assign _6285 = _2380 ? _6284 : g_ph;
    assign _6286 = _2374 ? _2315 : _6285;
    assign _6288 = _2275 ? _1676 : _6286;
    assign _6289 = _2271 ? _2360 : _6288;
    assign _6291 = _6289 + _7125;
    assign _6267 = _6263 == _1628;
    assign _6259 = { gnd,
                     _412 };
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _6262 <= _1628;
        else
            _6262 <= _6259;
    end
    assign _6254 = 17'b00000000000000001;
    assign _6253 = { gnd,
                     _412 };
    assign _6255 = _6253 - _6254;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _6258 <= _1628;
        else
            _6258 <= _6255;
    end
    assign _406 = host_lane1_div_frac;
    assign _6271 = { gnd,
                     _406 };
    assign _6273 = _6272[7:0];
    assign _6274 = _6269 ? _6273 : _6242;
    assign _6275 = _6239 ? _6274 : _6242;
    assign _6277 = _2241 ? _1944 : _6275;
    assign _407 = _6277;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _6242 <= _1944;
        else
            _6242 <= _407;
    end
    assign _6270 = { gnd,
                     _6242 };
    assign _6272 = _6270 + _6271;
    assign _6278 = _6272[8:8];
    assign _6279 = _6269 ? _6278 : g_extra;
    assign _6280 = _6239 ? _6279 : g_extra;
    assign _6282 = _2241 ? _1890 : _6280;
    assign _408 = _6282;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_extra <= _1890;
        else
            g_extra <= _408;
    end
    assign _6263 = g_extra ? _6262 : _6258;
    assign _6249 = { gnd,
                     g_ph };
    assign _6264 = _6249 == _6263;
    assign _2379 = _2354 & _2378;
    assign _2380 = _2379 & g_hoff;
    assign _6247 = ~ _2380;
    assign _2373 = ~ g_hoff;
    assign _2372 = _2354 & _2371;
    assign _2374 = _2372 & _2373;
    assign _6246 = ~ _2374;
    assign _6248 = _6246 & _6247;
    assign _6265 = _6248 & _6264;
    assign _2273 = ~ _2265;
    assign _2274 = _1803 | _2273;
    assign _2275 = _2263 & _2274;
    assign _6268 = _2275 ? _6267 : _6265;
    assign _6244 = ~ _2271;
    assign _6243 = ~ _2244;
    assign _6245 = _6243 & _6244;
    assign _6269 = _6245 & _6268;
    assign _6293 = _6269 ? _1676 : _6291;
    assign _6238 = ~ _2244;
    assign _6235 = _1803 & _2263;
    assign _6234 = _1805 | _1073;
    assign _6236 = _6234 | _6235;
    assign _6237 = _6236 | _2680;
    assign _6239 = _6237 & _6238;
    assign _6294 = _6239 ? _6293 : g_ph;
    assign _6296 = _2241 ? _1676 : _6294;
    assign _409 = _6296;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_ph <= _1676;
        else
            g_ph <= _409;
    end
    assign _2375 = g_ph < _2360;
    assign _2303 = _2028[7:7];
    assign _2302 = _2028[6:6];
    assign _2301 = _2028[5:5];
    assign _2300 = _2028[4:4];
    assign _2299 = _2028[3:3];
    assign _2298 = _2028[2:2];
    assign _2297 = _2028[1:1];
    assign _2296 = _2028[0:0];
    always @* begin
        case (_429)
        0:
            _2304 = _2296;
        1:
            _2304 = _2297;
        2:
            _2304 = _2298;
        3:
            _2304 = _2299;
        4:
            _2304 = _2300;
        5:
            _2304 = _2301;
        6:
            _2304 = _2302;
        default:
            _2304 = _2303;
        endcase
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2307 <= _1890;
        else
            _2307 <= _2304;
    end
    assign _2308 = _2307 == _2256;
    assign _2327 = ~ g_hoff;
    assign _2328 = _2327 & _2308;
    assign _2378 = _2328 ? _2377 : _2375;
    assign _2369 = _2332[17:0];
    assign _2367 = _2332[18:18];
    assign _2368 = ~ _2367;
    assign _2370 = { _2368,
                     _2369 };
    assign _2365 = _2362[17:0];
    assign _2356 = _412[15:1];
    assign _2357 = { _1890,
                     _2356 };
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2360 <= _1676;
        else
            _2360 <= _2357;
    end
    assign _2362 = { gnd,
                     _2360,
                     _3004 };
    assign _2363 = _2362[18:18];
    assign _2364 = ~ _2363;
    assign _2366 = { _2364,
                     _2365 };
    assign _2371 = _2366 < _2370;
    assign _6297 = _2371 | _2378;
    assign _6298 = _2354 & _6297;
    assign _6303 = _6298 ? _6302 : _6301;
    assign _6304 = _2271 ? _2308 : _6303;
    assign _6306 = _2241 ? _1890 : _6304;
    assign _410 = _6306;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_hoff <= _1890;
        else
            g_hoff <= _410;
    end
    assign _2310 = g_hoff & _2309;
    assign _2326 = _2310 ? _2325 : _2324;
    assign _2332 = { _2326,
                     _2331,
                     vdd };
    assign _2333 = _2332[18:18];
    assign _2334 = ~ _2333;
    assign _2336 = { _2334,
                     _2335 };
    assign _2291 = _2288[17:0];
    assign _2284 = { _2189,
                     _412 };
    assign _412 = host_lane1_div_int;
    assign _2280 = _412[15:1];
    assign _2282 = { _4126,
                     _2280,
                     _4126 };
    assign _2285 = _2282 - _2284;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2288 <= _2344;
        else
            _2288 <= _2285;
    end
    assign _2289 = _2288[18:18];
    assign _2290 = ~ _2289;
    assign _2292 = { _2290,
                     _2291 };
    assign _2337 = _2292 < _2336;
    assign _2351 = _2337 & _2350;
    assign _1073 = g_mode == _2976;
    assign _2277 = _1805 | _1073;
    assign _2276 = _2263 & _2265;
    assign _2278 = _2276 & _2277;
    assign _2352 = _2278 & _2351;
    assign _2354 = _2352 & _2353;
    assign _6231 = _2354 | _2271;
    assign _6308 = _6231 ? _1892 : _2473;
    assign _6310 = _2436 ? _1890 : _6308;
    assign _6312 = _2241 ? _1890 : _6310;
    assign _413 = _6312;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2473 <= _1890;
        else
            _2473 <= _413;
    end
    assign _2469 = ~ _2244;
    assign _2470 = _2265 & _2469;
    assign _2474 = _2470 & _2473;
    assign _2476 = _2474 & _2475;
    assign _2480 = _2476 ? _2479 : _2256;
    assign _2468 = _433 == _3004;
    assign _2484 = _2468 ? _2483 : _2480;
    assign _6313 = _2630 ? _5153 : g_sr;
    assign _6314 = _2493 ? g_sr : _6313;
    assign _6315 = _2436 ? _6314 : g_sr;
    assign _6317 = _2241 ? _1676 : _6315;
    assign _414 = _6317;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_sr <= _1676;
        else
            g_sr <= _414;
    end
    assign _5152 = g_sr[14:0];
    assign _5153 = { _5152,
                     _2484 };
    assign _5154 = _5153 ^ _402;
    assign _5155 = _5154 & _400;
    assign _5157 = _5155 == _1676;
    assign _416 = host_lane1_crc_resid;
    assign _5147 = ~ _416;
    assign _5148 = _5147 | g_hunt;
    assign _5158 = _5148 & _5157;
    assign _6319 = _5158 ? _1890 : g_hunt;
    assign _6320 = _2630 ? _6319 : g_hunt;
    assign _6321 = _2493 ? g_hunt : _6320;
    assign _6322 = _2436 ? _6321 : g_hunt;
    assign _6324 = _2241 ? _6323 : _6322;
    assign _417 = _6324;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_hunt <= _1890;
        else
            g_hunt <= _417;
    end
    assign _5175 = ~ g_hunt;
    assign _5174 = _2436 & _2630;
    assign _5176 = _5174 & _5175;
    assign _5178 = _5176 & _5177;
    assign _5179 = _5178 & _2701;
    assign _6335 = _5179 ? _6334 : _6332;
    assign _2630 = ~ _2466;
    assign _6336 = _2630 ? _6335 : _6332;
    assign _6337 = _2493 ? _6332 : _6336;
    assign _6328 = g_left - _5202;
    assign _6329 = g_data_left ? g_left : _6328;
    assign _6330 = _2466 ? g_left : _6329;
    assign _6331 = _2702 ? _6330 : g_left;
    assign _6332 = _2694 ? _6331 : g_left;
    assign _6338 = _2436 ? _6337 : _6332;
    assign _6339 = _6326 ? _396 : _6338;
    assign _6341 = _2241 ? _5429 : _6339;
    assign _418 = _6341;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_left <= _5429;
        else
            g_left <= _418;
    end
    assign _2700 = g_left == _5429;
    assign _2701 = ~ _2700;
    assign _2695 = _2466 | g_data_left;
    assign _2702 = _2695 | _2701;
    assign _6346 = _2702 ? _6345 : g_cnt;
    assign _6347 = _2694 ? _6346 : g_cnt;
    assign _6353 = _2436 ? _6352 : _6347;
    assign _6355 = _2241 ? _1676 : _6353;
    assign _419 = _6355;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_cnt <= _1676;
        else
            g_cnt <= _419;
    end
    assign g_data_left = g_cnt < _2648;
    assign _3253 = ~ _2466;
    assign _3254 = _3253 & g_data_left;
    assign _3257 = _3254 & _3256;
    assign _3280 = _2694 & _3257;
    assign _3282 = _3280 & _3281;
    assign _6356 = ~ _439;
    assign _6357 = _423 & _6356;
    assign _6358 = _6357 & _3282;
    assign _6362 = _6358 ? _1890 : _6360;
    assign _6121 = f_lane_cmd == _3347;
    assign _6364 = _6121 ? _1890 : _6362;
    assign _6134 = f_lane_cmd == _2192;
    assign _6132 = f_lane_cmd == _3346;
    assign _6135 = _6132 | _6134;
    assign _6136 = _6135 | _531;
    assign _6366 = _6136 ? _1890 : _6364;
    assign _420 = _6366;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1810 <= _1890;
        else
            _1810 <= _420;
    end
    assign _6368 = _1810 | _6367;
    assign _421 = _6368;
    assign _2677 = ~ _439;
    assign _423 = host_pkt1_en;
    assign _2678 = _423 & _2677;
    assign _1803 = g_mode == _3004;
    assign _2679 = _1803 & _2678;
    assign _2680 = _2679 & _421;
    assign _2681 = _1805 | _2680;
    assign _2683 = _2681 & _2682;
    assign _2694 = _2683 & _2693;
    assign _6386 = _2694 ? _6385 : g_run;
    assign _6404 = _2436 ? _6403 : _6386;
    assign _6406 = _2241 ? _2189 : _6404;
    assign _424 = _6406;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_run <= _2189;
        else
            g_run <= _424;
    end
    assign _2465 = g_run == _280;
    assign _426 = host_lane1_stuff;
    assign _2460 = _426 == _4126;
    assign _2461 = ~ _2460;
    assign _2466 = _2461 & _2465;
    assign _2493 = _2466 & _2492;
    assign _6419 = _2493 ? _6408 : _6418;
    assign _6408 = _2271 ? _1890 : g_slip;
    assign _6420 = _2436 ? _6419 : _6408;
    assign _6422 = _2241 ? _1890 : _6420;
    assign _427 = _6422;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_slip <= _1890;
        else
            g_slip <= _427;
    end
    assign _2265 = _433 == _3566;
    assign _2262 = ~ _2244;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2259 <= _1890;
        else
            _2259 <= _2256;
    end
    assign _2252 = _585[7:7];
    assign _2251 = _585[6:6];
    assign _2250 = _585[5:5];
    assign _2249 = _585[4:4];
    assign _2248 = _585[3:3];
    assign _2247 = _585[2:2];
    assign _2246 = _585[1:1];
    assign _2245 = _585[0:0];
    assign _429 = host_lane1_data_pin;
    always @* begin
        case (_429)
        0:
            _2253 = _2245;
        1:
            _2253 = _2246;
        2:
            _2253 = _2247;
        3:
            _2253 = _2248;
        4:
            _2253 = _2249;
        5:
            _2253 = _2250;
        6:
            _2253 = _2251;
        default:
            _2253 = _2252;
        endcase
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2256 <= _1890;
        else
            _2256 <= _2253;
    end
    assign _2260 = _2256 ^ _2259;
    assign _2261 = _439 & _2260;
    assign _2263 = _2261 & _2262;
    assign _2266 = _2263 & _2265;
    assign _2267 = _2266 & _1805;
    assign _2271 = _2267 & g_slip;
    assign _2272 = ~ _2271;
    assign _2404 = _2272 & _2403;
    assign _431 = host_lane1_samp_lane;
    assign _2243 = _439 & _431;
    assign _2244 = _435 | _2243;
    assign _2435 = _2244 ? _2434 : _2404;
    assign _433 = host_lane1_code;
    assign _2443 = _433 == _3566;
    assign _2444 = ~ _2443;
    assign _435 = host_lane1_clk_pin_en;
    assign _2440 = ~ _435;
    assign _437 = host_lane1_readback;
    assign _439 = host_lane1_dir;
    assign _2437 = ~ _439;
    assign _2438 = _1805 & _2437;
    assign _2439 = _2438 & _437;
    assign _2441 = _2439 & _2440;
    assign _2445 = _2441 & _2444;
    assign _2446 = _2445 & _2435;
    assign _2451 = _2446 & _2450;
    assign _6432 = _2451 ? _4126 : _6430;
    assign _6486 = _2436 ? _6485 : _6432;
    assign _2673 = f_lane_cmd == _3346;
    assign _6488 = _2673 ? _4126 : _6486;
    assign _6326 = f_lane_cmd == _3345;
    assign _6495 = _6326 ? _6494 : _6488;
    assign _2241 = f_lane_cmd == _3347;
    assign _6502 = _2241 ? _6501 : _6495;
    assign _2238 = f_lane_cmd == _2192;
    assign _2239 = _2238 | _531;
    assign _6504 = _2239 ? _4126 : _6502;
    assign _440 = _6504;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_mode <= _4126;
        else
            g_mode <= _440;
    end
    assign _1805 = g_mode == _3566;
    assign _2242 = _1805 & _439;
    assign _2436 = _2242 & _2435;
    assign _2631 = _2436 & _2630;
    assign _2636 = _2631 & _2635;
    assign _2650 = _2636 & g_data_left;
    assign _2659 = _2650 & _2658;
    assign g_rx_push = _2659 & _2664;
    assign _2668 = g_rx_push & _2667;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_push_r <= _1890;
        else
            g_push_r <= _2668;
    end
    assign _2720 = g_push_r | _2719;
    assign _2723 = _2720 & _2722;
    assign _5890 = ~ _2629;
    assign _5891 = _5890 & _2723;
    assign _6506 = _5891 ? _1892 : _2629;
    assign _6509 = _2727 ? _6508 : _6506;
    assign _441 = _6509;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2629 <= _1890;
        else
            _2629 <= _441;
    end
    assign _2726 = _2629 | _2723;
    assign _2725 = ~ _2597;
    assign _2727 = _2725 & _2726;
    assign _2595 = _507 & _505;
    assign _2596 = ~ _2595;
    assign _2589 = ~ g_rx_push_0;
    assign _2583 = g_bitpos_0 + _2230;
    assign _2578 = ~ _2202;
    assign g_tx_bit_0 = _2568 & _2576;
    assign _2579 = g_tx_bit_0 & _2578;
    assign _2580 = _2579 & g_data_left_0;
    assign _2581 = _2533 | _2580;
    assign _2584 = _2581 ? _2583 : g_bitpos_0;
    assign _2586 = _2584 == _2189;
    assign _2587 = ~ _2586;
    assign _2549 = ~ _463;
    assign _2548 = _2547 & _505;
    assign _2550 = _2548 & _2549;
    assign _2588 = _2550 & _2587;
    assign _2590 = _2588 & _2589;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2593 <= _1890;
        else
            _2593 <= _2590;
    end
    assign _2540 = _1971 & _463;
    assign _2541 = ~ _2540;
    assign _2538 = g_bitpos_0 == _3345;
    assign g_rx_push_0 = _2533 & _2538;
    assign _2542 = g_rx_push_0 & _2541;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_push_r_0 <= _1890;
        else
            g_push_r_0 <= _2542;
    end
    assign _2594 = g_push_r_0 | _2593;
    assign _2597 = _2594 & _2596;
    assign _5423 = _2597 | _2727;
    assign _443 = host_rx_to_tx;
    assign _5424 = _443 & _5423;
    assign _444 = _5424;
    assign _4728 = _444 | _4727;
    assign _4730 = _4728 & _4729;
    assign _6510 = _4730 ^ _6006;
    assign _6516 = _6510 ? _6515 : _445;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _6519 <= _5429;
        else
            _6519 <= _6516;
    end
    assign _445 = _6519;
    assign f_tx_empty = _445 == _5429;
    assign _3248 = ~ _505;
    assign _3249 = _507 & _3248;
    assign _3251 = _3249 ? _3250 : f_tx_empty;
    assign _3274 = ~ _3251;
    assign _6527 = g_bitpos_0 + _2230;
    assign _2529 = g_cnt_0[5:0];
    assign _2530 = _2529 < _453;
    assign _2531 = ~ _2530;
    assign _2525 = g_cnt_0[15:6];
    assign _2527 = _2525 == _3507;
    assign _2528 = ~ _2527;
    assign _2532 = _2528 | _2531;
    assign _2533 = _2524 & _2532;
    assign _6528 = _2533 ? _6527 : _6525;
    assign _6529 = _2524 ? _6528 : _6525;
    assign _6530 = _2504 ? _6529 : _6525;
    assign _6531 = _2229 ? _6525 : _6530;
    assign _6521 = g_bitpos_0 + _2230;
    assign _6522 = g_data_left_0 ? _6521 : g_bitpos_0;
    assign _6523 = _2202 ? g_bitpos_0 : _6522;
    assign _6524 = _2576 ? _6523 : g_bitpos_0;
    assign _6525 = _2568 ? _6524 : g_bitpos_0;
    assign _6532 = _2172 ? _6531 : _6525;
    assign _6534 = _1971 ? _2189 : _6532;
    assign _446 = _6534;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_bitpos_0 <= _2189;
        else
            g_bitpos_0 <= _446;
    end
    assign _3245 = g_bitpos_0 == _2189;
    assign _6550 = _6549 ? _6547 : g_lim_0;
    assign _6551 = g_len_cap_0 ? _6550 : g_lim_0;
    assign _447 = _6551;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_lim_0 <= _1944;
        else
            g_lim_0 <= _447;
    end
    assign _2521 = { _1944,
                     g_lim_0 };
    assign _449 = host_lane0_frame_bits;
    assign _6542 = g_sr_0[3:0];
    assign _451 = host_lane0_len_max;
    assign _6543 = _451 < _6542;
    assign _6544 = _6543 ? _451 : _6542;
    assign _6546 = { _1890,
                     _6544,
                     _2189 };
    assign _453 = host_lane0_skip;
    assign _6540 = { _4126,
                     _453 };
    assign _6547 = _6540 + _6546;
    assign _6548 = { _1944,
                     _6547 };
    assign _6549 = _6548 < _449;
    assign _6572 = _6549 ? _1892 : g_len_known_0;
    assign _455 = host_lane0_len_pos;
    assign _6558 = g_cnt_0[5:0];
    assign _6559 = _6558 == _455;
    assign _6554 = g_cnt_0[15:6];
    assign _6556 = _6554 == _3507;
    assign _6552 = ~ _483;
    assign _457 = host_lane0_len_en;
    assign _6553 = _457 & _6552;
    assign _6557 = _6553 & _6556;
    assign _6560 = _6557 & _6559;
    assign _6562 = _6560 ? _1892 : g_len_cap_0;
    assign _6563 = _2524 ? _6562 : g_len_cap_0;
    assign _6564 = _2504 ? _6563 : g_len_cap_0;
    assign _6565 = _2229 ? g_len_cap_0 : _6564;
    assign _6566 = _2172 ? _6565 : g_len_cap_0;
    assign _6568 = g_len_cap_0 ? _1890 : _6566;
    assign _6570 = _1971 ? _1890 : _6568;
    assign _458 = _6570;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_len_cap_0 <= _1890;
        else
            g_len_cap_0 <= _458;
    end
    assign _6573 = g_len_cap_0 ? _6572 : g_len_known_0;
    assign _6575 = _1971 ? _1890 : _6573;
    assign _459 = _6575;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_len_known_0 <= _1890;
        else
            g_len_known_0 <= _459;
    end
    assign _2522 = g_len_known_0 ? _2521 : _449;
    assign _6700 = g_cnt_0 + _7125;
    assign _2509 = ~ g_hunt_0;
    assign _2505 = _2172 & _2504;
    assign _2510 = _2505 & _2509;
    assign _2524 = _2510 & g_data_left_0;
    assign _6701 = _2524 ? _6700 : _6698;
    assign _6702 = _2504 ? _6701 : _6698;
    assign _6703 = _2229 ? _6698 : _6702;
    assign _6694 = g_cnt_0 + _7125;
    assign _6695 = g_data_left_0 ? _6694 : g_cnt_0;
    assign _6696 = _2202 ? g_cnt_0 : _6695;
    assign _461 = host_lane0_crc_width;
    assign _6685 = g_left_0 - _5202;
    assign _5259 = ~ g_data_left_0;
    assign _463 = host_lane0_align;
    assign _6674 = _505 & _463;
    assign _465 = host_lane0_sync_mask;
    assign _467 = host_lane0_sync;
    assign _6577 = _494 == _3004;
    assign _6578 = _6577 ? _1986 : g_prev_0;
    assign _6579 = _2172 ? _6578 : g_prev_0;
    assign _6581 = _1971 ? _1892 : _6579;
    assign _468 = _6581;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _468;
    end
    assign _2219 = _1986 == g_prev_0;
    assign _6583 = _6582 ? _1986 : _2215;
    assign _6584 = _2172 ? _2215 : _6583;
    assign _469 = _6584;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2215 <= _1890;
        else
            _2215 <= _469;
    end
    assign _2211 = ~ _2087;
    assign _2086 = ~ g_slip_0;
    assign _2081 = _2078[17:0];
    assign _2075 = _2012 + _2014;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2078 <= _2344;
        else
            _2078 <= _2075;
    end
    assign _2079 = _2078[18:18];
    assign _2080 = ~ _2079;
    assign _2082 = { _2080,
                     _2081 };
    assign _2073 = _2065[17:0];
    assign _2071 = _2065[18:18];
    assign _2072 = ~ _2071;
    assign _2074 = { _2072,
                     _2073 };
    assign _2083 = _2074 < _2082;
    assign _2068 = _2065[17:0];
    assign _2063 = ~ _2043;
    assign _2062 = ~ _2061;
    assign _2064 = _2062 & _2063;
    assign _2058 = { gnd,
                     g_ph_0 };
    assign _2051 = g_ph_0 == _1676;
    assign _2052 = { _2051,
                     _2051 };
    assign _2053 = { _2052,
                     _2052 };
    assign _2054 = { _2053,
                     _2053 };
    assign _2055 = { _2054,
                     _2054 };
    assign _2056 = { _2055,
                     _2051 };
    assign _2049 = { gnd,
                     _2048 };
    assign _2057 = _2049 | _2056;
    assign _2042 = ~ _2041;
    assign _6653 = ~ g_hoff_0;
    assign _6650 = _1759 & _1993;
    assign _6651 = _6650 & _1995;
    assign _6652 = _6651 ? _2041 : g_hoff_0;
    assign _2109 = _2093 < g_ph_0;
    assign _2110 = ~ _2109;
    assign _2048 = g_ph_0 - _7125;
    assign _6635 = g_ph_0 + _7125;
    assign _6636 = _2113 ? _6635 : g_ph_0;
    assign _6637 = _2107 ? _2048 : _6636;
    assign _6639 = _2005 ? _1676 : _6637;
    assign _6640 = _2001 ? _2093 : _6639;
    assign _6642 = _6640 + _7125;
    assign _6618 = _6614 == _1628;
    assign _6610 = { gnd,
                     _479 };
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _6613 <= _1628;
        else
            _6613 <= _6610;
    end
    assign _6604 = { gnd,
                     _479 };
    assign _6606 = _6604 - _6254;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _6609 <= _1628;
        else
            _6609 <= _6606;
    end
    assign _471 = host_lane0_div_frac;
    assign _6622 = { gnd,
                     _471 };
    assign _6624 = _6623[7:0];
    assign _6625 = _6620 ? _6624 : _6593;
    assign _6626 = _6590 ? _6625 : _6593;
    assign _6628 = _1971 ? _1944 : _6626;
    assign _472 = _6628;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _6593 <= _1944;
        else
            _6593 <= _472;
    end
    assign _6621 = { gnd,
                     _6593 };
    assign _6623 = _6621 + _6622;
    assign _6629 = _6623[8:8];
    assign _6630 = _6620 ? _6629 : g_extra_0;
    assign _6631 = _6590 ? _6630 : g_extra_0;
    assign _6633 = _1971 ? _1890 : _6631;
    assign _473 = _6633;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_extra_0 <= _1890;
        else
            g_extra_0 <= _473;
    end
    assign _6614 = g_extra_0 ? _6613 : _6609;
    assign _6600 = { gnd,
                     g_ph_0 };
    assign _6615 = _6600 == _6614;
    assign _2112 = _2087 & _2111;
    assign _2113 = _2112 & g_hoff_0;
    assign _6598 = ~ _2113;
    assign _2106 = ~ g_hoff_0;
    assign _2105 = _2087 & _2104;
    assign _2107 = _2105 & _2106;
    assign _6597 = ~ _2107;
    assign _6599 = _6597 & _6598;
    assign _6616 = _6599 & _6615;
    assign _2003 = ~ _1995;
    assign _2004 = _1759 | _2003;
    assign _2005 = _1993 & _2004;
    assign _6619 = _2005 ? _6618 : _6616;
    assign _6595 = ~ _2001;
    assign _6594 = ~ _1974;
    assign _6596 = _6594 & _6595;
    assign _6620 = _6596 & _6619;
    assign _6644 = _6620 ? _1676 : _6642;
    assign _6589 = ~ _1974;
    assign _6586 = _1759 & _1993;
    assign _6585 = _1761 | _1059;
    assign _6587 = _6585 | _6586;
    assign _6588 = _6587 | _2554;
    assign _6590 = _6588 & _6589;
    assign _6645 = _6590 ? _6644 : g_ph_0;
    assign _6647 = _1971 ? _1676 : _6645;
    assign _474 = _6647;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_ph_0 <= _1676;
        else
            g_ph_0 <= _474;
    end
    assign _2108 = g_ph_0 < _2093;
    assign _2036 = _2028[7:7];
    assign _2035 = _2028[6:6];
    assign _2034 = _2028[5:5];
    assign _2033 = _2028[4:4];
    assign _2032 = _2028[3:3];
    assign _2031 = _2028[2:2];
    assign _2030 = _2028[1:1];
    assign _476 = pins_hn;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2028 <= _1944;
        else
            _2028 <= _476;
    end
    assign _2029 = _2028[0:0];
    always @* begin
        case (_496)
        0:
            _2037 = _2029;
        1:
            _2037 = _2030;
        2:
            _2037 = _2031;
        3:
            _2037 = _2032;
        4:
            _2037 = _2033;
        5:
            _2037 = _2034;
        6:
            _2037 = _2035;
        default:
            _2037 = _2036;
        endcase
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2040 <= _1890;
        else
            _2040 <= _2037;
    end
    assign _2041 = _2040 == _1986;
    assign _2060 = ~ g_hoff_0;
    assign _2061 = _2060 & _2041;
    assign _2111 = _2061 ? _2110 : _2108;
    assign _2102 = _2065[17:0];
    assign _2100 = _2065[18:18];
    assign _2101 = ~ _2100;
    assign _2103 = { _2101,
                     _2102 };
    assign _2098 = _2095[17:0];
    assign _2089 = _479[15:1];
    assign _2090 = { _1890,
                     _2089 };
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2093 <= _1676;
        else
            _2093 <= _2090;
    end
    assign gnd = 1'b0;
    assign _2095 = { gnd,
                     _2093,
                     _3004 };
    assign _2096 = _2095[18:18];
    assign _2097 = ~ _2096;
    assign _2099 = { _2097,
                     _2098 };
    assign _2104 = _2099 < _2103;
    assign _6648 = _2104 | _2111;
    assign _6649 = _2087 & _6648;
    assign _6654 = _6649 ? _6653 : _6652;
    assign _6655 = _2001 ? _2041 : _6654;
    assign _6657 = _1971 ? _1890 : _6655;
    assign _477 = _6657;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_hoff_0 <= _1890;
        else
            g_hoff_0 <= _477;
    end
    assign _2043 = g_hoff_0 & _2042;
    assign _2059 = _2043 ? _2058 : _2057;
    assign _2065 = { _2059,
                     _2064,
                     vdd };
    assign _2066 = _2065[18:18];
    assign _2067 = ~ _2066;
    assign _2069 = { _2067,
                     _2068 };
    assign _2021 = _2018[17:0];
    assign _2014 = { _2189,
                     _479 };
    assign _479 = host_lane0_div_int;
    assign _2010 = _479[15:1];
    assign _2012 = { _4126,
                     _2010,
                     _4126 };
    assign _2015 = _2012 - _2014;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2018 <= _2344;
        else
            _2018 <= _2015;
    end
    assign _2019 = _2018[18:18];
    assign _2020 = ~ _2019;
    assign _2022 = { _2020,
                     _2021 };
    assign _2070 = _2022 < _2069;
    assign _2084 = _2070 & _2083;
    assign _1059 = g_mode_0 == _2976;
    assign _2007 = _1761 | _1059;
    assign _2006 = _1993 & _1995;
    assign _2008 = _2006 & _2007;
    assign _2085 = _2008 & _2084;
    assign _2087 = _2085 & _2086;
    assign _6582 = _2087 | _2001;
    assign _6659 = _6582 ? _1892 : _2209;
    assign _6661 = _2172 ? _1890 : _6659;
    assign _6663 = _1971 ? _1890 : _6661;
    assign _480 = _6663;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _2209 <= _1890;
        else
            _2209 <= _480;
    end
    assign _2205 = ~ _1974;
    assign _2206 = _1995 & _2205;
    assign _2210 = _2206 & _2209;
    assign _2212 = _2210 & _2211;
    assign _2216 = _2212 ? _2215 : _1986;
    assign _2204 = _494 == _3004;
    assign _2220 = _2204 ? _2219 : _2216;
    assign _6664 = _2504 ? _5238 : g_sr_0;
    assign _6665 = _2229 ? g_sr_0 : _6664;
    assign _6666 = _2172 ? _6665 : g_sr_0;
    assign _6668 = _1971 ? _1676 : _6666;
    assign _481 = _6668;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_sr_0 <= _1676;
        else
            g_sr_0 <= _481;
    end
    assign _5237 = g_sr_0[14:0];
    assign _5238 = { _5237,
                     _2220 };
    assign _5239 = _5238 ^ _467;
    assign _5240 = _5239 & _465;
    assign _5242 = _5240 == _1676;
    assign _483 = host_lane0_crc_resid;
    assign _5232 = ~ _483;
    assign _5233 = _5232 | g_hunt_0;
    assign _5243 = _5233 & _5242;
    assign _6670 = _5243 ? _1890 : g_hunt_0;
    assign _6671 = _2504 ? _6670 : g_hunt_0;
    assign _6672 = _2229 ? g_hunt_0 : _6671;
    assign _6673 = _2172 ? _6672 : g_hunt_0;
    assign _6675 = _1971 ? _6674 : _6673;
    assign _484 = _6675;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_hunt_0 <= _1890;
        else
            g_hunt_0 <= _484;
    end
    assign _5257 = ~ g_hunt_0;
    assign _5256 = _2172 & _2504;
    assign _5258 = _5256 & _5257;
    assign _5260 = _5258 & _5259;
    assign _5261 = _5260 & _2575;
    assign _6686 = _5261 ? _6685 : _6683;
    assign _2504 = ~ _2202;
    assign _6687 = _2504 ? _6686 : _6683;
    assign _6688 = _2229 ? _6683 : _6687;
    assign _6679 = g_left_0 - _5202;
    assign _6680 = g_data_left_0 ? g_left_0 : _6679;
    assign _6681 = _2202 ? g_left_0 : _6680;
    assign _6682 = _2576 ? _6681 : g_left_0;
    assign _6683 = _2568 ? _6682 : g_left_0;
    assign _6689 = _2172 ? _6688 : _6683;
    assign _6690 = _6677 ? _461 : _6689;
    assign _6692 = _1971 ? _5429 : _6690;
    assign _485 = _6692;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_left_0 <= _5429;
        else
            g_left_0 <= _485;
    end
    assign _2574 = g_left_0 == _5429;
    assign _2575 = ~ _2574;
    assign _2569 = _2202 | g_data_left_0;
    assign _2576 = _2569 | _2575;
    assign _6697 = _2576 ? _6696 : g_cnt_0;
    assign _6698 = _2568 ? _6697 : g_cnt_0;
    assign _6704 = _2172 ? _6703 : _6698;
    assign _6706 = _1971 ? _1676 : _6704;
    assign _486 = _6706;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_cnt_0 <= _1676;
        else
            g_cnt_0 <= _486;
    end
    assign g_data_left_0 = g_cnt_0 < _2522;
    assign _3242 = ~ _2202;
    assign _3243 = _3242 & g_data_left_0;
    assign _3246 = _3243 & _3245;
    assign _3273 = _2568 & _3246;
    assign _3275 = _3273 & _3274;
    assign _6707 = ~ _505;
    assign _6708 = _507 & _6707;
    assign _6709 = _6708 & _3275;
    assign _6713 = _6709 ? _1890 : _6711;
    assign _6715 = _5877 ? _1890 : _6713;
    assign _6717 = _5875 ? _1890 : _6715;
    assign _487 = _6717;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1766 <= _1890;
        else
            _1766 <= _487;
    end
    assign _6719 = _1766 | _6718;
    assign _488 = _6719;
    assign _2551 = ~ _505;
    assign _2552 = _507 & _2551;
    assign _2553 = _1759 & _2552;
    assign _2554 = _2553 & _488;
    assign _2555 = _1761 | _2554;
    assign _2557 = _2555 & _2556;
    assign _2568 = _2557 & _2567;
    assign _6737 = _2568 ? _6736 : g_run_0;
    assign _6755 = _2172 ? _6754 : _6737;
    assign _6757 = _1971 ? _2189 : _6755;
    assign _489 = _6757;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_run_0 <= _2189;
        else
            g_run_0 <= _489;
    end
    assign _2201 = g_run_0 == _273;
    assign _491 = host_lane0_stuff;
    assign _2196 = _491 == _4126;
    assign _2197 = ~ _2196;
    assign _2202 = _2197 & _2201;
    assign _2229 = _2202 & _2228;
    assign _6770 = _2229 ? _6759 : _6769;
    assign _6759 = _2001 ? _1890 : g_slip_0;
    assign _6771 = _2172 ? _6770 : _6759;
    assign _6773 = _1971 ? _1890 : _6771;
    assign _492 = _6773;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_slip_0 <= _1890;
        else
            g_slip_0 <= _492;
    end
    assign _494 = host_lane0_code;
    assign _1995 = _494 == _3566;
    assign _1992 = ~ _1974;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1989 <= _1890;
        else
            _1989 <= _1986;
    end
    assign _1982 = _585[7:7];
    assign _1981 = _585[6:6];
    assign _1980 = _585[5:5];
    assign _1979 = _585[4:4];
    assign _1978 = _585[3:3];
    assign _1977 = _585[2:2];
    assign _1976 = _585[1:1];
    assign _1975 = _585[0:0];
    assign _496 = host_lane0_data_pin;
    always @* begin
        case (_496)
        0:
            _1983 = _1975;
        1:
            _1983 = _1976;
        2:
            _1983 = _1977;
        3:
            _1983 = _1978;
        4:
            _1983 = _1979;
        5:
            _1983 = _1980;
        6:
            _1983 = _1981;
        default:
            _1983 = _1982;
        endcase
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1986 <= _1890;
        else
            _1986 <= _1983;
    end
    assign _1990 = _1986 ^ _1989;
    assign _1991 = _505 & _1990;
    assign _1993 = _1991 & _1992;
    assign _1996 = _1993 & _1995;
    assign _1997 = _1996 & _1761;
    assign _2001 = _1997 & g_slip_0;
    assign _2002 = ~ _2001;
    assign _2137 = _2002 & _2136;
    assign _498 = host_lane0_samp_lane;
    assign _1973 = _505 & _498;
    assign _500 = host_lane0_clk_pin_en;
    assign _1974 = _500 | _1973;
    assign _2171 = _1974 ? _2170 : _2137;
    assign _1761 = g_mode_0 == _3566;
    assign _1972 = _1761 & _505;
    assign _2172 = _1972 & _2171;
    assign _6837 = _2172 ? _6836 : _6783;
    assign _2547 = f_lane_cmd == _2191;
    assign _6839 = _2547 ? _4126 : _6837;
    assign _6677 = f_lane_cmd == _3351;
    assign _6846 = _6677 ? _6845 : _6839;
    assign _1971 = f_lane_cmd == _2230;
    assign _6853 = _1971 ? _6852 : _6846;
    assign _1968 = f_lane_cmd == _2192;
    assign _1969 = _1968 | _531;
    assign _6855 = _1969 ? _4126 : _6853;
    assign _501 = _6855;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            g_mode_0 <= _4126;
        else
            g_mode_0 <= _501;
    end
    assign _1759 = g_mode_0 == _3004;
    assign _1762 = _1759 | _1761;
    assign _5877 = f_lane_cmd == _2230;
    assign _6861 = _5877 ? _1892 : _1756;
    assign _5873 = f_lane_cmd == _2192;
    assign _4398 = _1181[90:88];
    assign _4397 = _1175[90:88];
    assign _4396 = _1169[90:88];
    assign _4395 = _581[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4395;
        1:
            f_w_tx_pin = _4396;
        2:
            f_w_tx_pin = _4397;
        default:
            f_w_tx_pin = _4398;
        endcase
    end
    assign _1864 = _1181[87:87];
    assign _1863 = _1175[87:87];
    assign _1862 = _1169[87:87];
    assign _1861 = _581[87:87];
    always @* begin
        case (f_winner)
        0:
            _1865 = _1861;
        1:
            _1865 = _1862;
        2:
            _1865 = _1863;
        default:
            _1865 = _1864;
        endcase
    end
    assign _6856 = ~ _1865;
    assign _6857 = _1693 & _6856;
    assign _6859 = _6857 ? f_w_tx_pin : _2189;
    assign f_lane_cmd = _6859;
    assign _5871 = f_lane_cmd == _2191;
    assign _5874 = _5871 | _5873;
    assign _5875 = _5874 | _531;
    assign _6863 = _5875 ? _1890 : _6861;
    assign _503 = _6863;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _1756 <= _1890;
        else
            _1756 <= _503;
    end
    assign _505 = host_lane0_dir;
    assign _1752 = ~ _505;
    assign _507 = host_pkt0_en;
    assign _1753 = _507 & _1752;
    assign _1757 = _1753 & _1756;
    assign _1763 = _1757 & _1762;
    assign _1768 = _1763 & _1767;
    assign _1773 = _1768 & _1772;
    assign f_pkt_tx_req0 = _1773 & _1786;
    assign _3409 = f_pkt_tx_req0 | _1792;
    assign _1744 = f_fetch_rd | f_sweeping;
    assign _1750 = _1744 | f_store_we;
    assign _1751 = ~ _1750;
    assign f_pkt_g0 = _1751 & _3409;
    assign _5907 = f_pkt_g0 ? _5906 : _5904;
    assign _6864 = _5907[11:4];
    assign _1748 = ~ f_sweeping;
    assign _509 = host_rec_we;
    assign _1747 = _509 & _1746;
    assign f_store_we = _1747 & _1748;
    assign _6866 = f_store_we ? _6865 : _6864;
    assign _6868 = f_sweeping ? _6867 : _6866;
    assign _1739 = f_beat < _2192;
    assign f_fetch_rd = f_in_fetch & _1739;
    assign _6871 = f_fetch_rd ? _6870 : _6868;
    assign _6931 = _6930[_6871];
    always @(posedge _524) begin
        if (_6940)
            _6941 <= _6931;
    end
    assign _7062 = { _6941,
                     _6949,
                     _6957,
                     _6965,
                     _6973,
                     _6981,
                     _6989,
                     _6997,
                     _7005,
                     _7013,
                     _7021,
                     _7029,
                     _7037,
                     _7045,
                     _7053,
                     _7061 };
    assign _510 = _7062;
    assign _7065 = f_beat == _2230;
    assign _7066 = _7065 ? _510 : _579;
    assign _7063 = _565 == _3004;
    assign _7067 = _7063 ? _7066 : _579;
    assign _511 = _7067;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _579 <= _569;
        else
            _579 <= _511;
    end
    assign _648 = _579[87:80];
    assign _646 = f_beat == _2230;
    assign _647 = f_in_fetch & _646;
    assign _650 = _647 ? _649 : _648;
    assign _651 = _650[7:7];
    assign _705 = _651 ? _704 : _2189;
    assign _739 = _705 < _738;
    assign _740 = _739 ? _738 : _705;
    assign _809 = _740 < _808;
    assign _810 = _809 ? _808 : _740;
    assign _949 = _810 < _948;
    assign _950 = _949 ? _948 : _810;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_adjage0 <= _2189;
        else
            f_adjage0 <= _950;
    end
    always @* begin
        case (f_winner)
        0:
            _5551 = f_adjage0;
        1:
            _5551 = f_adjage1;
        2:
            _5551 = f_adjage2;
        default:
            _5551 = f_adjage3;
        endcase
    end
    assign _5553 = f_entry_now ? _2189 : _5551;
    assign _7093 = { _3510,
                     _5553 };
    assign _7089 = f_pre_fix & f_tick;
    assign _7090 = { _7128,
                     _7089 };
    assign _7086 = _624 + _7125;
    assign _7082 = _624 == _3492;
    assign _7083 = ~ _7082;
    assign _691 = 9'b111111111;
    assign _692 = _684 == _691;
    assign _689 = 6'b111111;
    assign _688 = _684[5:0];
    assign _690 = _688 == _689;
    assign _7068 = 9'b000000001;
    assign _7069 = _684 + _7068;
    assign _7071 = f_start_ok ? _4919 : _7069;
    assign _512 = _7071;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _684 <= _4919;
        else
            _684 <= _512;
    end
    assign _685 = _684[2:0];
    assign _687 = _685 == _3345;
    always @* begin
        case (_661)
        0:
            f_tick = vdd;
        1:
            f_tick = _687;
        2:
            f_tick = _690;
        default:
            f_tick = _692;
        endcase
    end
    assign _7084 = f_tick & _7083;
    assign _7087 = _7084 ? _7086 : _624;
    assign _7073 = _1693 ? _5529 : _2189;
    assign _7074 = f_in_eval ? _7073 : f_ent_rst;
    assign _7076 = f_start_ok ? _3345 : _7074;
    assign _513 = _7076;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_ent_rst <= _2189;
        else
            f_ent_rst <= _513;
    end
    assign _7079 = f_ent_rst[1:1];
    assign _661 = _660[63:62];
    assign _663 = _661 == _4126;
    assign _664 = ~ _663;
    assign _658 = f_beat == _2191;
    assign _515 = host_pre_entry;
    assign _656 = _515 & f_in_fetch;
    assign _659 = _656 & _658;
    assign f_pre_fix = _659 & _664;
    assign _7080 = f_pre_fix & _7079;
    assign _7091 = _7080 ? _7090 : _7087;
    assign _7077 = f_a_rst[1:1];
    assign _7078 = f_act_en & _7077;
    assign _7094 = _7078 ? _7093 : _7091;
    assign _7096 = f_start_ok ? _1676 : _7094;
    assign _516 = _7096;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _624 <= _1676;
        else
            _624 <= _516;
    end
    assign _1213 = _1169[25:24];
    always @* begin
        case (_1213)
        0:
            _1214 = f_clk0;
        1:
            _1214 = _624;
        2:
            _1214 = _627;
        default:
            _1214 = _627;
        endcase
    end
    assign _1216 = _1214 == _3492;
    assign _1298 = _1216 ? _1297 : _1294;
    assign _607 = { f_in_eval,
                    f_in_eval };
    assign _608 = { _607,
                    _607 };
    assign _609 = { _608,
                    _608 };
    assign _1181 = f_rec[511:400];
    assign f_chgmask3 = _1181[23:16];
    assign _1175 = f_rec[399:288];
    assign f_chgmask2 = _1175[23:16];
    assign f_chgmask0 = _581[23:16];
    always @* begin
        case (f_winner)
        0:
            _7102 = f_chgmask0;
        1:
            _7102 = f_chgmask1;
        2:
            _7102 = f_chgmask2;
        default:
            _7102 = f_chgmask3;
        endcase
    end
    assign _7103 = _1693 ? _7102 : _1944;
    assign _7104 = ~ _7103;
    assign f_watch = _660[57:50];
    assign _7099 = ~ f_watch;
    assign _7100 = f_changed_all & _7099;
    assign _7105 = _7100 & _7104;
    assign _518 = host_keep_chg;
    assign _7097 = f_in_eval & _518;
    assign _7106 = _7097 ? _7105 : _1944;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _7109 <= _1944;
        else
            _7109 <= _7106;
    end
    assign f_kept = _7109;
    assign _610 = f_kept & _609;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _604 <= _1944;
        else
            _604 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _604;
    assign _7111 = _565 == _3566;
    assign _7113 = _7111 ? _1944 : f_changed;
    assign _7110 = _565 == _3004;
    assign _7114 = _7110 ? f_changed_all : _7113;
    assign _7116 = f_start_ok ? _1944 : _7114;
    assign _520 = _7116;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_changed <= _1944;
        else
            f_changed <= _520;
    end
    assign _606 = f_changed | f_chg_now;
    assign f_changed_all = _606 | _610;
    assign _1207 = f_changed_all & f_chgmask1;
    assign _1209 = _1207 == _1944;
    assign _1210 = ~ _1209;
    assign f_chgmask1 = _1169[23:16];
    assign _1206 = f_chgmask1 == _1944;
    assign _1211 = _1206 | _1210;
    assign _1200 = _1169[7:0];
    assign _1198 = _1169[15:8];
    assign vdd = 1'b1;
    assign _522 = clear;
    assign _524 = clock;
    assign _526 = pins_in;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _585 <= _1944;
        else
            _585 <= _526;
    end
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pins_s <= _1944;
        else
            f_pins_s <= _585;
    end
    assign _1199 = f_pins_s ^ _1198;
    assign _1201 = _1199 & _1200;
    assign _1203 = _1201 == _1944;
    assign _1169 = f_rec[287:176];
    assign f_valid1 = _1169[111:111];
    assign _1204 = f_valid1 & _1203;
    assign _1212 = _1204 & _1211;
    assign _1299 = _1212 & _1298;
    assign _1309 = _1299 & _1308;
    assign _1348 = _1309 & _1347;
    assign _1349 = f_in_eval & _1348;
    assign _1353 = _1349 & _1352;
    assign f_fire1 = _1353 & _1196;
    assign _1516 = f_fire1 ? _3004 : _1514;
    assign f_winner = f_fire0 ? _4126 : _1516;
    always @* begin
        case (f_winner)
        0:
            _5529 = _5525;
        1:
            _5529 = _5526;
        2:
            _5529 = _5527;
        default:
            _5529 = _5528;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5530 : _5529;
    assign _7117 = f_a_rst[0:0];
    assign _2761 = f_beat == _2192;
    assign f_in_fetch = _565 == _3004;
    assign f_entry_now = f_in_fetch & _2761;
    assign f_act_en = f_entry_now | _1693;
    assign _7118 = f_act_en & _7117;
    assign _7134 = _7118 ? _7133 : _7131;
    assign _7136 = f_start_ok ? _1676 : _7134;
    assign _527 = _7136;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_clk0 <= _1676;
        else
            f_clk0 <= _527;
    end
    assign _3026 = _660[33:32];
    always @* begin
        case (_3026)
        0:
            _3027 = f_clk0;
        1:
            _3027 = _624;
        2:
            _3027 = _627;
        default:
            _3027 = _627;
        endcase
    end
    assign _3025 = _660[49:34];
    assign _3028 = _3025 < _3027;
    assign _660 = f_rec[63:0];
    assign _3023 = _660[31:31];
    assign _3021 = ~ _1693;
    assign _3022 = f_in_eval & _3021;
    assign _3024 = _3022 & _3023;
    assign _3029 = _3024 & _3028;
    assign _3034 = _3029 & _3033;
    assign _3042 = _3034 | f_unexp_now;
    assign f_viol_now = _3042 | f_amb_now;
    assign _7142 = f_viol_now ? _7141 : f_beat;
    assign _7145 = _1693 ? _7144 : _7142;
    assign _7138 = _565 == _3566;
    assign _7146 = _7138 ? _7145 : f_beat;
    assign _7137 = _565 == _3004;
    assign _7149 = _7137 ? _7148 : _7146;
    assign _7151 = f_start_ok ? _2189 : _7149;
    assign _528 = _7151;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_beat <= _2189;
        else
            f_beat <= _528;
    end
    assign _7154 = f_beat == _2192;
    assign _7155 = _7154 ? _510 : _570;
    assign _7152 = _565 == _3004;
    assign _7156 = _7152 ? _7155 : _570;
    assign _529 = _7156;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _570 <= _569;
        else
            _570 <= _529;
    end
    assign f_rec = { _570,
                     _573,
                     _576,
                     _579 };
    assign _581 = f_rec[175:64];
    assign f_valid0 = _581[111:111];
    assign _595 = f_valid0 & _594;
    assign _617 = _595 & _616;
    assign _980 = _617 & _979;
    assign _1107 = _980 & _1106;
    assign _1154 = _1107 & _1153;
    assign f_in_eval = _565 == _3566;
    assign _1155 = f_in_eval & _1154;
    assign _1164 = _1155 & _1163;
    assign f_fire0 = _1164 & _1196;
    assign _1534 = f_fire0 | f_fire1;
    assign _1535 = _1534 | f_fire2;
    assign _1693 = _1535 | f_fire3;
    assign _7175 = _1693 ? _7174 : _7172;
    assign _7160 = _565 == _2976;
    assign _7162 = _7160 ? _4126 : _565;
    assign _7158 = _565 == _3566;
    assign _7176 = _7158 ? _7175 : _7162;
    assign _7157 = _565 == _3004;
    assign _7179 = _7157 ? _7178 : _7176;
    assign _531 = host_stop;
    assign _7181 = _531 ? _4126 : _7179;
    assign _7183 = f_start_ok ? _3004 : _7181;
    assign _532 = _7183;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            _565 <= _4126;
        else
            _565 <= _532;
    end
    assign _1746 = _565 == _4126;
    assign _534 = host_verify;
    assign _4479 = _534 & _1746;
    assign _4481 = _4479 & _4480;
    assign _7185 = _4481 ? _1892 : f_sweeping;
    assign _7195 = f_sweeping ? _7194 : _7185;
    assign _535 = _7195;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_sweeping <= _1890;
        else
            f_sweeping <= _535;
    end
    assign _7208 = f_sweeping ? _7207 : _7201;
    assign _536 = _7208;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_image_valid <= _1890;
        else
            f_image_valid <= _536;
    end
    assign _538 = host_start;
    assign _549 = _538 & f_image_valid;
    assign _559 = _549 & _558;
    assign f_start_ok = _559 & _561;
    assign _7241 = f_start_ok ? _1944 : _7239;
    assign _539 = _7241;
    always @(posedge _524 or posedge _522) begin
        if (_522)
            f_pout <= _1944;
        else
            f_pout <= _539;
    end
    assign _2863 = f_pout[7:7];
    assign _541 = host_pin_src;
    assign _2859 = _541[23:21];
    always @* begin
        case (_2859)
        0:
            _2870 = _2863;
        1:
            _2870 = f_lane0_out;
        2:
            _2870 = _2864;
        3:
            _2870 = _2865;
        4:
            _2870 = _2867;
        5:
            _2870 = f_lane1_out;
        6:
            _2870 = _2868;
        default:
            _2870 = _2869;
        endcase
    end
    assign _543 = host_pin_src_hi;
    assign _2858 = _543[7:7];
    assign _2880 = _2858 ? _2879 : _2870;
    assign _2965 = { _2880,
                     _2892,
                     _2904,
                     _2916,
                     _2928,
                     _2940,
                     _2952,
                     _2964 };
    assign _7243 = _2965 & _7242;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7243;
    assign pins_oe = _4434;
    assign st_running = _4369;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2833;
    assign st_accepting = _4368;
    assign st_taken = _3020;
    assign st_taken_edge = _3059;
    assign st_viol = _3046;
    assign st_viol_kind = _3056;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2599;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4364;
    assign st_rx_empty = _4150;
    assign st_vlog_data = _4148;
    assign st_vlog_empty = _3473;
    assign st_cov_rdata = _3624;
    assign st_irq = _3477;
    assign st_halted_viol = _3433;
    assign st_rx_overflow = _3426;
    assign st_vlog_overflow = _3387;
    assign st_cov_overrun = _3380;
    assign st_host_err = _3364;
    assign st_host_err_cause = _3369;
    assign st_lane_active = _3296;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3291;
    assign st_tx_underrun = _3268;
    assign st_digest = _3050;
    assign st_trip = trip_r;
    assign st_drops = _2857;
    assign st_lane_status = _2503;
    assign st_pkt_busy = _259;
    assign st_pkt_rdata = _1945;
    assign st_pkt_cnt = _1939;
    assign st_cnt = _993;
    assign st_crc = _1938;
    assign st_spec_locs = _554;
    assign st_trace_ptr = _1935;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _1927;
    assign st_tbl_late = _1891;
    assign st_tbl_drops = _1847;

endmodule
