module spex_core (
    host_cov_wdata,
    host_cov_addr,
    host_rec_wdata,
    host_pkt_wdata,
    host_rec_waddr,
    host_drop_clear,
    host_lane_we,
    host_cov_re,
    host_cov_we,
    host_two_we,
    host_tbl_we,
    host_err_clear,
    host_trace_wrap,
    host_trace_mask,
    host_cov_wait,
    host_irq_ack,
    host_tx_wm,
    host_tx_wm_en,
    host_rx_wm,
    ram_cov_rdata,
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
    host_start_loc_b,
    host_start_loc,
    host_recover_loc_b,
    host_recover_loc,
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
    host_tx_push,
    host_lane0_stuff_len,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_poly,
    host_lane1_readback,
    host_lane1_stuff_len,
    host_lane0_lsb_first,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
    host_tbl_size,
    host_tbl_base,
    host_tbl_ro,
    host_rx_inv,
    host_rx_group,
    host_rx_map,
    host_rx_commit,
    host_tx_data,
    host_tx_mark,
    host_lane1_lsb_first,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_poly,
    host_lane1_samp_dly,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_pkt1_start,
    host_pkt1_len,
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
    host_lane1_code,
    host_lane1_data_pin,
    host_lane1_clk_pin_en,
    host_lane1_ck_en,
    host_lane0_ck_en,
    host_lane1_samp_lane,
    host_lane1_dir,
    host_lane0_samp_dly,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_spec_locs_we,
    host_rec_we,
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
    host_pkt0_en,
    host_lane0_stuff,
    host_lane0_data_pin,
    host_lane0_samp_lane,
    host_lane0_code,
    host_lane0_clk_pin_en,
    host_lane0_readback,
    host_lane0_dir,
    host_halt_both,
    host_rx_to_tx,
    host_role_b,
    host_role,
    host_owners,
    host_tbl_en,
    ram_rec_rdata,
    host_pre_entry,
    host_keep_chg,
    pins_in,
    host_stop,
    host_verify,
    host_start,
    clear,
    clock,
    host_dual,
    host_own,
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
    st_tbl_drops,
    st_busy,
    st_running_b,
    st_halted_viol_b,
    st_accepting_b,
    st_in_entry_b,
    st_cur_loc_b,
    st_own_err,
    st_own_err_what,
    ram_rec_addr,
    ram_rec_re,
    ram_rec_we,
    ram_rec_wdata,
    ram_rec_bm,
    ram_cov_addr,
    ram_cov_re,
    ram_cov_we,
    ram_cov_wdata
);

    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
    input [7:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [11:0] host_rec_waddr;
    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_cov_we;
    input host_two_we;
    input host_tbl_we;
    input host_err_clear;
    input host_trace_wrap;
    input [7:0] host_trace_mask;
    input host_cov_wait;
    input host_irq_ack;
    input [4:0] host_tx_wm;
    input host_tx_wm_en;
    input [4:0] host_rx_wm;
    input [31:0] ram_cov_rdata;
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
    input [5:0] host_start_loc_b;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc_b;
    input [5:0] host_recover_loc;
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
    input host_tx_push;
    input [2:0] host_lane0_stuff_len;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [31:0] host_lane0_poly;
    input host_lane1_readback;
    input [2:0] host_lane1_stuff_len;
    input host_lane0_lsb_first;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input [3:0] host_tbl_size;
    input [7:0] host_tbl_base;
    input host_tbl_ro;
    input host_rx_inv;
    input [4:0] host_rx_group;
    input [39:0] host_rx_map;
    input host_rx_commit;
    input [7:0] host_tx_data;
    input host_tx_mark;
    input host_lane1_lsb_first;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [31:0] host_lane1_poly;
    input [2:0] host_lane1_samp_dly;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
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
    input [1:0] host_lane1_code;
    input [2:0] host_lane1_data_pin;
    input host_lane1_clk_pin_en;
    input host_lane1_ck_en;
    input host_lane0_ck_en;
    input host_lane1_samp_lane;
    input host_lane1_dir;
    input [2:0] host_lane0_samp_dly;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input host_spec_locs_we;
    input host_rec_we;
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
    input host_pkt0_en;
    input [1:0] host_lane0_stuff;
    input [2:0] host_lane0_data_pin;
    input host_lane0_samp_lane;
    input [1:0] host_lane0_code;
    input host_lane0_clk_pin_en;
    input host_lane0_readback;
    input host_lane0_dir;
    input host_halt_both;
    input host_rx_to_tx;
    input [1:0] host_role_b;
    input [1:0] host_role;
    input [5:0] host_owners;
    input host_tbl_en;
    input [127:0] ram_rec_rdata;
    input host_pre_entry;
    input host_keep_chg;
    input [7:0] pins_in;
    input host_stop;
    input host_verify;
    input host_start;
    input clear;
    input clock;
    input host_dual;
    input [7:0] host_own;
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
    output st_busy;
    output st_running_b;
    output st_halted_viol_b;
    output st_accepting_b;
    output st_in_entry_b;
    output [5:0] st_cur_loc_b;
    output st_own_err;
    output [3:0] st_own_err_what;
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [15:0] ram_rec_bm;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _700;
    wire [23:0] _703;
    wire [23:0] _704;
    wire [23:0] _1;
    reg [23:0] _701;
    wire [31:0] _1962;
    wire [11:0] _1956;
    wire _1953;
    wire _1954;
    wire [11:0] _1955;
    wire _1957;
    wire [11:0] _1958;
    wire [11:0] _1959;
    wire [11:0] _1945;
    wire [11:0] _1781;
    wire [11:0] _1778;
    wire [12:0] _1775;
    wire [9:0] _1772;
    wire [12:0] _1773;
    wire [12:0] _1774;
    wire [2:0] _1768;
    wire [2:0] _1743;
    wire [2:0] _1744;
    wire [2:0] _2;
    reg [2:0] _1769;
    wire [12:0] _1770;
    wire [12:0] _1753;
    wire [12:0] _1751;
    wire [12:0] _1750;
    wire [15:0] _1745;
    wire _1749;
    wire [12:0] _1752;
    wire [12:0] _1754;
    wire [12:0] _3;
    reg [12:0] _1765;
    wire _1771;
    wire [12:0] _1776;
    wire [12:0] _1762;
    wire _1777;
    wire [11:0] _1780;
    wire _1760;
    wire _1757;
    wire [15:0] _1755;
    wire _1756;
    wire _1758;
    wire _4;
    reg _1761;
    wire [11:0] _1782;
    wire [11:0] _5;
    reg [11:0] _1946;
    wire [11:0] _1785;
    wire [15:0] _1783;
    wire _1784;
    wire [11:0] _1787;
    wire [11:0] _6;
    reg [11:0] _1943;
    wire _1947;
    wire _1948;
    wire [11:0] _1949;
    wire [11:0] _1940;
    wire _1950;
    wire [11:0] _1951;
    wire [7:0] _1938;
    wire _1939;
    wire [11:0] _1952;
    wire [7:0] _1936;
    wire [7:0] _1935;
    wire [1:0] _1930;
    wire [1:0] _1929;
    wire _7;
    reg f_s2_two;
    wire [1:0] _1931;
    wire [6:0] _1925;
    wire [8:0] _1932;
    wire [7:0] _1923;
    wire [8:0] _1924;
    wire [8:0] _1933;
    wire _1934;
    wire [7:0] _1937;
    wire [31:0] _1960;
    wire [31:0] _9;
    wire [31:0] _1961;
    wire [31:0] _1963;
    wire _1978;
    wire _1979;
    wire _1983;
    wire _1976;
    wire _1971;
    wire _1969;
    wire _1967;
    wire _1965;
    wire _1964;
    wire _1966;
    wire _1968;
    wire _1970;
    wire _1972;
    wire f_host_cov_we;
    wire _1981;
    wire _1980;
    wire _1982;
    wire _1984;
    wire [7:0] _13;
    reg [7:0] _1995;
    wire [7:0] _14;
    reg [7:0] f_s2_addr;
    wire [7:0] _16;
    wire [7:0] _1988;
    wire [7:0] _1992;
    wire [7:0] _1996;
    wire _2196;
    wire _2195;
    wire _2194;
    wire _2193;
    wire _2192;
    wire _2191;
    wire _2190;
    wire _2188;
    wire _2189;
    wire _2186;
    wire _2187;
    wire _2184;
    wire _2185;
    wire _2182;
    wire _2183;
    wire _2179;
    wire _2180;
    wire _2181;
    wire _2176;
    wire _2177;
    wire _2178;
    wire _2172;
    wire _2173;
    wire _2174;
    wire _2175;
    wire _2168;
    wire _2169;
    wire _2170;
    wire _2171;
    wire _2164;
    wire _2163;
    wire _2165;
    wire _2162;
    wire _2166;
    wire [3:0] _2159;
    wire [3:0] _2158;
    wire [3:0] _2160;
    wire _2161;
    wire _2167;
    wire [15:0] _2197;
    wire [7:0] _20;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2523;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2843;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2884;
    wire [7:0] _25;
    reg [7:0] f_tb_w;
    wire [7:0] _27;
    wire [7:0] _2897;
    wire [7:0] _28;
    reg [7:0] _2896;
    wire [7:0] _2898;
    wire [7:0] _2899;
    wire [7:0] _2900;
    wire [7:0] _2901;
    wire [15:0] _2902;
    wire [31:0] _2903;
    wire [63:0] _2904;
    wire [127:0] _2905;
    wire _2923;
    wire _2921;
    wire _2907;
    wire _2906;
    wire _2908;
    wire _2909;
    wire _2922;
    wire _2931;
    wire _2925;
    wire _2929;
    wire _2930;
    wire _2932;
    wire _2924;
    wire _2933;
    wire [1:0] _2942;
    wire [7:0] _2943;
    wire [7:0] _2940;
    wire [11:0] _33;
    wire [7:0] _2935;
    wire [7:0] _2934;
    wire [7:0] _2936;
    wire [7:0] _2941;
    wire [7:0] _2944;
    wire [3:0] _3269;
    wire [3:0] _3299;
    wire [2:0] _3296;
    wire [3:0] _3297;
    wire [3:0] _3300;
    wire [2:0] _3293;
    wire [3:0] _3294;
    wire [2:0] _3291;
    wire [3:0] _3292;
    wire [3:0] _3295;
    wire [3:0] _3301;
    wire [2:0] _3287;
    wire [3:0] _3288;
    wire [2:0] _3285;
    wire [3:0] _3286;
    wire [3:0] _3289;
    wire _3281;
    wire [3:0] _3283;
    wire _3278;
    wire [3:0] _3280;
    wire [3:0] _3284;
    wire [3:0] _3290;
    wire [3:0] _3302;
    wire _3274;
    wire [3:0] _3276;
    wire _3271;
    wire [3:0] _3273;
    wire [3:0] _3277;
    wire [3:0] _3303;
    wire [3:0] _3304;
    wire [3:0] _3306;
    wire [3:0] _35;
    reg [3:0] _3270;
    wire _3307;
    wire _3266;
    wire _3254;
    wire _3253;
    wire _3255;
    wire _3256;
    wire _3257;
    wire _3249;
    wire _3248;
    wire _3250;
    wire _3251;
    wire _3252;
    wire _3258;
    wire _3259;
    wire _3245;
    wire _3246;
    wire _3247;
    wire _3260;
    wire _3239;
    wire _3238;
    wire _3240;
    wire _3241;
    wire _3242;
    wire _3243;
    wire _3234;
    wire _3235;
    wire _3236;
    wire _3237;
    wire _3244;
    wire _3261;
    wire _3206;
    wire _3205;
    wire _3207;
    wire _3208;
    wire _3209;
    wire _3201;
    wire _3200;
    wire _3202;
    wire _3203;
    wire _3204;
    wire _3210;
    wire _3211;
    wire _3197;
    wire _3198;
    wire _3199;
    wire _3212;
    wire _3191;
    wire _3190;
    wire _3192;
    wire _3193;
    wire _3194;
    wire _3195;
    wire _3186;
    wire _3187;
    wire _3188;
    wire _3189;
    wire _3196;
    wire _3213;
    wire [1:0] _3162;
    wire _3163;
    wire _3161;
    wire _3164;
    wire _3165;
    wire _3159;
    wire _3160;
    wire _3166;
    wire _3141;
    wire _3142;
    wire _3143;
    wire _3144;
    wire _3145;
    wire [2:0] _3138;
    wire _3139;
    wire _3140;
    wire _3146;
    wire _3131;
    wire _3132;
    wire _3133;
    wire _3134;
    wire _3135;
    wire [2:0] _3128;
    wire _3129;
    wire _3130;
    wire _3136;
    wire _3122;
    wire _3123;
    wire _3124;
    wire _3125;
    wire _3126;
    wire _3120;
    wire _3121;
    wire _3127;
    wire _3137;
    wire _3147;
    wire _3167;
    wire _3214;
    wire _3109;
    wire _3110;
    wire _3111;
    wire _3112;
    wire _3113;
    wire _3107;
    wire _3108;
    wire _3114;
    wire _3099;
    wire _3100;
    wire _3101;
    wire _3102;
    wire _3103;
    wire _3097;
    wire _3098;
    wire _3104;
    wire _3090;
    wire _3091;
    wire _3092;
    wire _3093;
    wire _3094;
    wire _3088;
    wire _3089;
    wire _3095;
    wire _3105;
    wire _3115;
    wire _3081;
    wire _3082;
    wire _3083;
    wire _3084;
    wire _3085;
    wire _3075;
    wire _3076;
    wire _3077;
    wire _3078;
    wire _3079;
    wire _3073;
    wire _3074;
    wire _3080;
    wire _3086;
    wire _3116;
    wire _3069;
    wire _3070;
    wire _3071;
    wire _3117;
    wire _3049;
    wire _3050;
    wire _3046;
    wire _3044;
    wire _3027;
    wire _3045;
    wire _3047;
    wire _3051;
    wire [7:0] _3009;
    wire [7:0] _2999;
    wire [7:0] _3010;
    wire _3012;
    wire _3013;
    wire _2952;
    wire _3014;
    wire _3052;
    wire _3118;
    wire _3215;
    wire _3262;
    wire _3267;
    wire _3308;
    wire _3310;
    wire _37;
    reg _3265;
    wire [5:0] _3317;
    wire [1:0] _3311;
    wire [3:0] _3312;
    wire [5:0] _3313;
    wire [5:0] _3318;
    wire [1:0] _3319;
    wire _3321;
    wire _3322;
    wire [127:0] _3342;
    wire [127:0] _3338;
    wire [127:0] _3334;
    wire [127:0] _3330;
    wire [511:0] _3343;
    wire [63:0] _3344;
    wire _3345;
    wire [1:0] _3323;
    wire _3325;
    wire _3326;
    wire _3346;
    wire _3347;
    wire [1:0] _3349;
    wire [1:0] _3348;
    wire _3350;
    wire _3351;
    wire _3352;
    wire _3353;
    wire [3:0] _3398;
    wire [3:0] _3399;
    wire [3:0] _3394;
    wire _3395;
    wire _3396;
    wire _3397;
    wire [3:0] _3400;
    wire [3:0] _3402;
    wire [3:0] _45;
    reg [3:0] _3393;
    wire _3389;
    wire f_tb_lost;
    wire _3407;
    wire _3403;
    wire _3408;
    wire _3409;
    wire _3414;
    wire _3416;
    wire _47;
    reg _3412;
    wire _3421;
    wire _3422;
    wire _3424;
    wire _49;
    reg _3419;
    wire [7:0] _3431;
    wire [23:0] _3432;
    wire [7:0] _3459;
    wire [7:0] _57;
    reg [7:0] _3438;
    wire [2:0] _3535;
    wire [2:0] _3505;
    wire [2:0] _3506;
    wire [2:0] _3536;
    wire [2:0] _3538;
    wire [2:0] _3540;
    wire [2:0] _60;
    reg [2:0] _3502;
    wire [7:0] _3614;
    wire [2:0] _3607;
    wire [2:0] _3577;
    wire [2:0] _3578;
    wire [2:0] _3608;
    wire [2:0] _3610;
    wire [2:0] _3612;
    wire [2:0] _61;
    reg [2:0] _3574;
    wire [7:0] _3613;
    wire [15:0] _3615;
    wire [7:0] _3655;
    wire [7:0] _3656;
    wire _3652;
    wire _3653;
    wire _3644;
    wire _3641;
    wire _3642;
    wire _3638;
    wire _3635;
    wire _3636;
    wire _3637;
    wire _3639;
    wire _3643;
    wire _3645;
    wire _3634;
    wire _3646;
    wire _3647;
    wire _3654;
    wire [7:0] _3657;
    wire [7:0] _3659;
    wire [7:0] _63;
    reg [7:0] _3650;
    wire [7:0] _3707;
    wire _3703;
    wire _3704;
    wire _3695;
    wire _3692;
    wire _3693;
    wire _3689;
    wire _3686;
    wire _3687;
    wire _3688;
    wire _3690;
    wire _3694;
    wire _3696;
    wire _3633;
    wire _3684;
    wire _3685;
    wire _3697;
    wire _3698;
    wire _3705;
    wire [7:0] _3708;
    wire [7:0] _3710;
    wire [7:0] _64;
    reg [7:0] _3701;
    wire [7:0] _3737;
    wire _3733;
    wire _3734;
    wire _3727;
    wire _3728;
    wire _3735;
    wire [7:0] _3738;
    wire [7:0] _3740;
    wire [7:0] _65;
    reg [7:0] _3731;
    wire [7:0] _3752;
    wire _3748;
    wire _3749;
    wire _3750;
    wire [7:0] _3753;
    wire [7:0] _3755;
    wire [7:0] _66;
    reg [7:0] _3746;
    wire [7:0] _3778;
    wire _3774;
    wire _3775;
    wire _3769;
    wire _3776;
    wire [7:0] _3779;
    wire _68;
    wire [7:0] _3781;
    wire [7:0] _69;
    reg [7:0] _3772;
    wire [39:0] _3782;
    wire _3942;
    wire _3943;
    wire _3940;
    wire _3944;
    reg [7:0] _3934;
    wire [7:0] _3925;
    wire [7:0] _3926;
    wire [7:0] _3927;
    reg [7:0] _3930;
    wire [7:0] _3912;
    wire [7:0] _71;
    wire [7:0] _3913;
    reg [7:0] _3916;
    wire [7:0] _3931;
    wire [7:0] _3935;
    wire _3937;
    wire _3938;
    wire _3909;
    wire _3910;
    wire _3907;
    wire _3911;
    wire _3903;
    wire [5:0] _3901;
    wire _3902;
    wire _3904;
    wire _3900;
    wire _3905;
    wire [3:0] f_trip_now;
    wire [3:0] _3946;
    wire [3:0] _3948;
    wire [3:0] _72;
    reg [3:0] trip_r;
    wire [31:0] _3981;
    wire [31:0] _4157;
    wire _4155;
    wire [31:0] _4158;
    wire _4147;
    wire [31:0] _4150;
    wire _4139;
    wire [31:0] _4142;
    wire _4131;
    wire [31:0] _4134;
    wire _4123;
    wire [31:0] _4126;
    wire _4115;
    wire [31:0] _4118;
    wire _4107;
    wire [31:0] _4110;
    wire _4099;
    wire [31:0] _4102;
    wire _4091;
    wire [31:0] _4094;
    wire _4083;
    wire [31:0] _4086;
    wire _4075;
    wire [31:0] _4078;
    wire _4067;
    wire [31:0] _4070;
    wire _4059;
    wire [31:0] _4062;
    wire _4051;
    wire [31:0] _4054;
    wire _4043;
    wire [31:0] _4046;
    wire _4035;
    wire [31:0] _4038;
    wire _4027;
    wire [31:0] _4030;
    wire _4019;
    wire [31:0] _4022;
    wire _4011;
    wire [31:0] _4014;
    wire _4003;
    wire [31:0] _4006;
    wire [7:0] _3995;
    wire [5:0] _3994;
    wire [1:0] _3992;
    wire [1:0] _3993;
    wire [19:0] _3996;
    wire [31:0] _3998;
    wire [31:0] _3999;
    wire [30:0] _4000;
    wire [31:0] _4002;
    wire [31:0] _4007;
    wire [30:0] _4008;
    wire [31:0] _4010;
    wire [31:0] _4015;
    wire [30:0] _4016;
    wire [31:0] _4018;
    wire [31:0] _4023;
    wire [30:0] _4024;
    wire [31:0] _4026;
    wire [31:0] _4031;
    wire [30:0] _4032;
    wire [31:0] _4034;
    wire [31:0] _4039;
    wire [30:0] _4040;
    wire [31:0] _4042;
    wire [31:0] _4047;
    wire [30:0] _4048;
    wire [31:0] _4050;
    wire [31:0] _4055;
    wire [30:0] _4056;
    wire [31:0] _4058;
    wire [31:0] _4063;
    wire [30:0] _4064;
    wire [31:0] _4066;
    wire [31:0] _4071;
    wire [30:0] _4072;
    wire [31:0] _4074;
    wire [31:0] _4079;
    wire [30:0] _4080;
    wire [31:0] _4082;
    wire [31:0] _4087;
    wire [30:0] _4088;
    wire [31:0] _4090;
    wire [31:0] _4095;
    wire [30:0] _4096;
    wire [31:0] _4098;
    wire [31:0] _4103;
    wire [30:0] _4104;
    wire [31:0] _4106;
    wire [31:0] _4111;
    wire [30:0] _4112;
    wire [31:0] _4114;
    wire [31:0] _4119;
    wire [30:0] _4120;
    wire [31:0] _4122;
    wire [31:0] _4127;
    wire [30:0] _4128;
    wire [31:0] _4130;
    wire [31:0] _4135;
    wire [30:0] _4136;
    wire [31:0] _4138;
    wire [31:0] _4143;
    wire [30:0] _4144;
    wire [31:0] _4146;
    wire [31:0] _4151;
    wire [30:0] _4152;
    wire [31:0] _4154;
    wire [31:0] _4159;
    wire _3979;
    wire [31:0] _4160;
    reg _3951;
    wire _3952;
    wire [31:0] _4162;
    wire [31:0] _74;
    reg [31:0] _3982;
    wire _3221;
    wire _3233;
    wire _3173;
    wire _3185;
    wire _4168;
    wire _4167;
    wire _4169;
    wire _4174;
    wire _4176;
    wire _76;
    reg _4172;
    wire _4192;
    wire _4197;
    wire _4199;
    wire _78;
    reg _4195;
    wire [1:0] _4200;
    wire [2:0] _4265;
    wire [2:0] _4267;
    wire [2:0] _83;
    reg [2:0] _4264;
    wire _4260;
    wire [2:0] _4250;
    wire [2:0] _4247;
    wire [2:0] _4251;
    wire [2:0] _4243;
    wire [2:0] _4244;
    wire [2:0] _4252;
    wire _4235;
    wire _4231;
    wire _4232;
    wire _4233;
    wire _4234;
    wire _4236;
    wire _4237;
    wire _4224;
    wire _4225;
    wire _4223;
    wire _4226;
    wire _4227;
    wire _4228;
    wire _4220;
    wire _4221;
    wire [1:0] _86;
    wire _4218;
    wire _4219;
    wire _4222;
    wire _4229;
    wire _87;
    reg f_tw_v;
    wire _4214;
    wire _4215;
    wire _88;
    reg f_s2_v;
    wire _4210;
    wire _4211;
    wire _4209;
    wire _4212;
    wire _4207;
    wire _90;
    wire _92;
    wire _4206;
    wire _4208;
    wire _4213;
    wire _4216;
    wire _4204;
    wire _94;
    wire _96;
    wire _4201;
    wire _4202;
    wire _4203;
    wire _4205;
    wire _4217;
    wire _4230;
    wire _4238;
    wire [2:0] _4253;
    wire _4255;
    wire _4256;
    wire _4261;
    wire _4269;
    wire _98;
    wire _4271;
    wire _99;
    reg _4259;
    wire _4318;
    wire _3767;
    wire [7:0] _4273;
    wire [7:0] _4274;
    wire [7:0] _4276;
    wire [7:0] _101;
    reg [7:0] _1987;
    wire _4283;
    wire _4285;
    wire _103;
    wire _696;
    wire _697;
    wire [23:0] _689;
    wire [23:0] _4279;
    wire [23:0] _4278;
    wire [23:0] _4280;
    wire [23:0] _4281;
    wire [23:0] _104;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _690;
    wire _685;
    wire _691;
    wire _692;
    wire _698;
    wire _4286;
    wire _4288;
    wire _105;
    reg tr_full;
    wire [7:0] _107;
    wire [7:0] _679;
    wire [7:0] _680;
    wire _682;
    wire _683;
    wire _4290;
    wire _4292;
    wire _108;
    reg f_tr_first;
    wire _668;
    wire _663;
    wire _664;
    wire _669;
    wire _684;
    wire _3766;
    wire _3768;
    wire _3764;
    wire _3758;
    wire [24:0] _1741;
    reg [2:0] _1739;
    wire _4299;
    wire [12:0] _4295;
    reg [1:0] _1747;
    reg [15:0] _1748;
    wire _4294;
    wire [12:0] _4297;
    wire [24:0] _4300;
    wire [24:0] _4301;
    wire [24:0] _109;
    reg [24:0] f_wt_d;
    wire [7:0] _4302;
    wire [7:0] _4303;
    wire [7:0] _110;
    reg [7:0] f_s1_addr;
    wire [7:0] f_cov_addr;
    wire _1915;
    wire _4308;
    wire _4304;
    wire _4305;
    wire _711;
    wire _712;
    wire _3761;
    wire _3762;
    wire _112;
    wire _3760;
    wire _3763;
    wire _4306;
    wire _113;
    reg f_wt_v;
    wire _4307;
    wire _4309;
    wire _114;
    reg f_s1_v;
    wire _1910;
    wire _1916;
    wire _3756;
    wire _4310;
    wire _115;
    reg f_tr_on;
    wire _1908;
    wire _1907;
    wire f_cov_fire;
    wire _3757;
    wire _3759;
    wire f_cov_drop;
    wire _4311;
    wire _4316;
    wire _4319;
    wire _116;
    reg _4314;
    wire _4326;
    wire _3743;
    wire _4324;
    wire _4327;
    wire _118;
    reg _4322;
    wire _4345;
    wire _4328;
    wire f_pkt_drop1;
    wire _120;
    wire _4330;
    wire f_pkt_drop0;
    wire _121;
    wire _4337;
    wire _4335;
    wire _3725;
    wire _3718;
    wire _3726;
    wire _3682;
    wire _3678;
    wire _3683;
    wire _4332;
    wire _122;
    wire _4333;
    wire _4334;
    wire _4336;
    wire _4338;
    wire _4343;
    wire _4346;
    wire _123;
    reg _4341;
    wire _4357;
    wire _4347;
    wire _4348;
    wire _4353;
    wire _127;
    wire _4355;
    wire _4358;
    wire _128;
    reg _4351;
    wire _4399;
    wire _4380;
    wire _4368;
    wire _4370;
    wire _4366;
    wire _4372;
    wire _4373;
    wire _4374;
    reg _4361;
    wire _129;
    wire _4362;
    wire _130;
    wire _4364;
    wire _4375;
    wire _4377;
    wire _131;
    reg _4381;
    wire _132;
    wire _4396;
    wire [4:0] _134;
    wire [5:0] _4389;
    wire _4390;
    wire _4391;
    wire _136;
    wire _4392;
    wire [4:0] _4384;
    wire [4:0] _4382;
    wire [4:0] _138;
    wire _4383;
    wire [4:0] _4385;
    wire [5:0] _4386;
    wire _4387;
    wire _4388;
    wire _4393;
    wire _4397;
    wire _4398;
    wire _4400;
    wire _4401;
    wire [31:0] _141;
    wire _4402;
    wire _4403;
    wire [31:0] _4405;
    wire _4993;
    wire _4994;
    wire [47:0] _4991;
    reg [47:0] _4995;
    wire _4987;
    wire _4988;
    reg [47:0] _4989;
    wire _4981;
    wire _4982;
    reg [47:0] _4983;
    wire [1:0] _4412;
    wire [1:0] _4413;
    wire [1:0] _144;
    reg [1:0] _4410;
    wire _4975;
    wire _4976;
    wire [3:0] _4948;
    wire [27:0] _4421;
    wire [27:0] _4423;
    wire [27:0] _4424;
    wire [3:0] _4417;
    wire _4419;
    wire [27:0] _4425;
    wire [27:0] _145;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _4945;
    wire [3:0] _4942;
    reg [2:0] _4450;
    wire [2:0] _4440;
    wire _4436;
    wire _4437;
    wire _4434;
    wire _4438;
    wire [2:0] _4441;
    wire _4431;
    wire _4432;
    wire _4429;
    wire _4428;
    wire _4430;
    wire _4433;
    wire [2:0] _4443;
    wire _4427;
    wire [2:0] _4444;
    wire [2:0] _146;
    reg [2:0] _4447;
    wire [2:0] _4451;
    wire [2:0] _147;
    wire _4933;
    wire [2:0] _4935;
    reg [2:0] _4475;
    wire [2:0] _4465;
    wire _4461;
    wire _4462;
    wire _4459;
    wire _4463;
    wire [2:0] _4466;
    wire _4456;
    wire _4457;
    wire _4454;
    wire _4453;
    wire _4455;
    wire _4458;
    wire [2:0] _4468;
    wire _4452;
    wire [2:0] _4469;
    wire [2:0] _148;
    reg [2:0] _4472;
    wire [2:0] _4476;
    wire [2:0] _149;
    wire _4930;
    wire [2:0] _4932;
    wire [2:0] _4936;
    reg [2:0] _4500;
    wire [2:0] _4490;
    wire _4486;
    wire _4487;
    wire _4484;
    wire _4488;
    wire [2:0] _4491;
    wire _4481;
    wire _4482;
    wire _4479;
    wire _4478;
    wire _4480;
    wire _4483;
    wire [2:0] _4493;
    wire _4477;
    wire [2:0] _4494;
    wire [2:0] _150;
    reg [2:0] _4497;
    wire [2:0] _4501;
    wire [2:0] _151;
    wire _4926;
    wire [2:0] _4928;
    reg [2:0] _4525;
    wire [2:0] _4515;
    wire _4511;
    wire _4512;
    wire _4509;
    wire _4513;
    wire [2:0] _4516;
    wire _4506;
    wire _4507;
    wire _4504;
    wire _4503;
    wire _4505;
    wire _4508;
    wire [2:0] _4518;
    wire _4502;
    wire [2:0] _4519;
    wire [2:0] _152;
    reg [2:0] _4522;
    wire [2:0] _4526;
    wire [2:0] _153;
    wire _4923;
    wire [2:0] _4925;
    wire [2:0] _4929;
    wire [2:0] _4937;
    reg [2:0] _4550;
    wire [2:0] _4540;
    wire _4536;
    wire _4537;
    wire _4534;
    wire _4538;
    wire [2:0] _4541;
    wire _4531;
    wire _4532;
    wire _4529;
    wire _4528;
    wire _4530;
    wire _4533;
    wire [2:0] _4543;
    wire _4527;
    wire [2:0] _4544;
    wire [2:0] _154;
    reg [2:0] _4547;
    wire [2:0] _4551;
    wire [2:0] _155;
    wire _4918;
    wire [2:0] _4920;
    reg [2:0] _4575;
    wire [2:0] _4565;
    wire _4561;
    wire _4562;
    wire _4559;
    wire _4563;
    wire [2:0] _4566;
    wire _4556;
    wire _4557;
    wire _4554;
    wire _4553;
    wire _4555;
    wire _4558;
    wire [2:0] _4568;
    wire _4552;
    wire [2:0] _4569;
    wire [2:0] _156;
    reg [2:0] _4572;
    wire [2:0] _4576;
    wire [2:0] _157;
    wire _4915;
    wire [2:0] _4917;
    wire [2:0] _4921;
    reg [2:0] _4600;
    wire [2:0] _4590;
    wire _4586;
    wire _4587;
    wire _4584;
    wire _4588;
    wire [2:0] _4591;
    wire _4581;
    wire _4582;
    wire _4579;
    wire _4578;
    wire _4580;
    wire _4583;
    wire [2:0] _4593;
    wire _4577;
    wire [2:0] _4594;
    wire [2:0] _158;
    reg [2:0] _4597;
    wire [2:0] _4601;
    wire [2:0] _159;
    wire _4911;
    wire [2:0] _4913;
    reg [2:0] _4625;
    wire [2:0] _4615;
    wire _4611;
    wire _4612;
    wire _4609;
    wire _4613;
    wire [2:0] _4616;
    wire _4606;
    wire _4607;
    wire _4604;
    wire _4603;
    wire _4605;
    wire _4608;
    wire [2:0] _4618;
    wire _4602;
    wire [2:0] _4619;
    wire [2:0] _160;
    reg [2:0] _4622;
    wire [2:0] _4626;
    wire [2:0] _161;
    wire _4908;
    wire [2:0] _4910;
    wire [2:0] _4914;
    wire [2:0] _4922;
    wire [2:0] _4938;
    wire _4903;
    wire _4902;
    wire _4904;
    wire _4900;
    wire _4899;
    wire _4901;
    wire _4905;
    wire _4896;
    wire _4895;
    wire _4897;
    wire _4893;
    wire _4892;
    wire _4894;
    wire _4898;
    wire _4906;
    wire [2:0] _4939;
    reg [2:0] _4651;
    wire [2:0] _4641;
    wire _4637;
    wire _4638;
    wire _4635;
    wire _4639;
    wire [2:0] _4642;
    wire _4632;
    wire _4633;
    wire _4631;
    wire _4634;
    wire [2:0] _4644;
    wire _4628;
    wire [2:0] _4630;
    wire _4627;
    wire [2:0] _4645;
    wire [2:0] _162;
    reg [2:0] _4648;
    wire [2:0] _4652;
    wire [2:0] _163;
    wire _4881;
    wire _4880;
    wire _4882;
    wire [2:0] _4884;
    reg [2:0] _4677;
    wire [2:0] _4667;
    wire _4663;
    wire _4664;
    wire _4661;
    wire _4665;
    wire [2:0] _4668;
    wire _4658;
    wire _4659;
    wire _4657;
    wire _4660;
    wire [2:0] _4670;
    wire _4654;
    wire [2:0] _4656;
    wire _4653;
    wire [2:0] _4671;
    wire [2:0] _164;
    reg [2:0] _4674;
    wire [2:0] _4678;
    wire [2:0] _165;
    wire _4876;
    wire _4875;
    wire _4877;
    wire [2:0] _4879;
    wire _4885;
    wire [2:0] _4886;
    reg [2:0] _4703;
    wire [2:0] _4693;
    wire _4689;
    wire _4690;
    wire _4687;
    wire _4691;
    wire [2:0] _4694;
    wire _4684;
    wire _4685;
    wire _4683;
    wire _4686;
    wire [2:0] _4696;
    wire _4680;
    wire [2:0] _4682;
    wire _4679;
    wire [2:0] _4697;
    wire [2:0] _166;
    reg [2:0] _4700;
    wire [2:0] _4704;
    wire [2:0] _167;
    wire _4869;
    wire _4868;
    wire _4870;
    wire [2:0] _4872;
    reg [2:0] _4729;
    wire [2:0] _4719;
    wire _4715;
    wire _4716;
    wire _4713;
    wire _4717;
    wire [2:0] _4720;
    wire _4710;
    wire _4711;
    wire _4709;
    wire _4712;
    wire [2:0] _4722;
    wire _4706;
    wire [2:0] _4708;
    wire _4705;
    wire [2:0] _4723;
    wire [2:0] _168;
    reg [2:0] _4726;
    wire [2:0] _4730;
    wire [2:0] _169;
    wire _4864;
    wire _4863;
    wire _4865;
    wire [2:0] _4867;
    wire _4873;
    wire [2:0] _4874;
    wire _4887;
    wire [2:0] _4888;
    reg [2:0] _4755;
    wire [2:0] _4745;
    wire _4741;
    wire _4742;
    wire _4739;
    wire _4743;
    wire [2:0] _4746;
    wire _4736;
    wire _4737;
    wire _4735;
    wire _4738;
    wire [2:0] _4748;
    wire _4732;
    wire [2:0] _4734;
    wire _4731;
    wire [2:0] _4749;
    wire [2:0] _170;
    reg [2:0] _4752;
    wire [2:0] _4756;
    wire [2:0] _171;
    wire _4855;
    wire _4854;
    wire _4856;
    wire [2:0] _4858;
    reg [2:0] _4781;
    wire [2:0] _4771;
    wire _4767;
    wire _4768;
    wire _4765;
    wire _4769;
    wire [2:0] _4772;
    wire _4762;
    wire _4763;
    wire _4761;
    wire _4764;
    wire [2:0] _4774;
    wire _4758;
    wire [2:0] _4760;
    wire _4757;
    wire [2:0] _4775;
    wire [2:0] _172;
    reg [2:0] _4778;
    wire [2:0] _4782;
    wire [2:0] _173;
    wire _4850;
    wire _4849;
    wire _4851;
    wire [2:0] _4853;
    wire _4859;
    wire [2:0] _4860;
    reg [2:0] _4807;
    wire [2:0] _4797;
    wire _4793;
    wire _4794;
    wire _4791;
    wire _4795;
    wire [2:0] _4798;
    wire _4788;
    wire _4789;
    wire _4787;
    wire _4790;
    wire [2:0] _4800;
    wire _4784;
    wire [2:0] _4786;
    wire _4783;
    wire [2:0] _4801;
    wire [2:0] _174;
    reg [2:0] _4804;
    wire [2:0] _4808;
    wire [2:0] _175;
    wire _4843;
    wire _4842;
    wire _4844;
    wire [2:0] _4846;
    reg [2:0] _4833;
    wire [2:0] _4823;
    wire _4819;
    wire _4820;
    wire _4817;
    wire _4821;
    wire [2:0] _4824;
    wire _4814;
    wire _4815;
    wire _4813;
    wire _4816;
    wire [2:0] _4826;
    wire _4810;
    wire [2:0] _4812;
    wire _4809;
    wire [2:0] _4827;
    wire [2:0] _176;
    reg [2:0] _4830;
    wire [2:0] _4834;
    wire [2:0] _177;
    wire _4838;
    wire _4837;
    wire _4839;
    wire [2:0] _4841;
    wire _4847;
    wire [2:0] _4848;
    wire _4861;
    wire [2:0] _4862;
    wire _4889;
    wire [2:0] _4890;
    wire [2:0] _4891;
    wire [2:0] _4940;
    wire [3:0] _4941;
    wire [3:0] _4943;
    wire [3:0] _4835;
    wire _4944;
    wire [27:0] _4947;
    wire [31:0] _4949;
    wire [47:0] _4950;
    reg [47:0] _4953;
    wire [47:0] _178;
    reg [47:0] _4977;
    wire [1:0] _4970;
    wire [2:0] _4960;
    wire [2:0] _4958;
    wire [2:0] _4961;
    wire _3742;
    wire _4406;
    wire _4407;
    wire _4956;
    wire [2:0] _4962;
    reg [2:0] _4965;
    wire [2:0] _179;
    wire _4395;
    wire _4954;
    wire _181;
    wire _4955;
    wire [1:0] _4971;
    wire [1:0] _182;
    reg [1:0] _4968;
    reg [47:0] _4996;
    wire [4:0] _5208;
    wire _5209;
    wire _5210;
    reg [7:0] _5211;
    wire [4:0] _5202;
    wire _5203;
    wire _5204;
    reg [7:0] _5205;
    wire [4:0] _5196;
    wire _5197;
    wire _5198;
    reg [7:0] _5199;
    wire [4:0] _5190;
    wire _5191;
    wire _5192;
    reg [7:0] _5193;
    wire [4:0] _5184;
    wire _5185;
    wire _5186;
    reg [7:0] _5187;
    wire [4:0] _5178;
    wire _5179;
    wire _5180;
    reg [7:0] _5181;
    wire [4:0] _5172;
    wire _5173;
    wire _5174;
    reg [7:0] _5175;
    wire [4:0] _5166;
    wire _5167;
    wire _5168;
    reg [7:0] _5169;
    wire [4:0] _5160;
    wire _5161;
    wire _5162;
    reg [7:0] _5163;
    wire [4:0] _5154;
    wire _5155;
    wire _5156;
    reg [7:0] _5157;
    wire [4:0] _5148;
    wire _5149;
    wire _5150;
    reg [7:0] _5151;
    wire [4:0] _5142;
    wire _5143;
    wire _5144;
    reg [7:0] _5145;
    wire [4:0] _5136;
    wire _5137;
    wire _5138;
    reg [7:0] _5139;
    wire [4:0] _5130;
    wire _5131;
    wire _5132;
    reg [7:0] _5133;
    wire [4:0] _5124;
    wire _5125;
    wire _5126;
    reg [7:0] _5127;
    wire [4:0] _5118;
    wire _5119;
    wire _5120;
    reg [7:0] _5121;
    wire [4:0] _5112;
    wire _5113;
    wire _5114;
    reg [7:0] _5115;
    wire [4:0] _5106;
    wire _5107;
    wire _5108;
    reg [7:0] _5109;
    wire [4:0] _5100;
    wire _5101;
    wire _5102;
    reg [7:0] _5103;
    wire [4:0] _5094;
    wire _5095;
    wire _5096;
    reg [7:0] _5097;
    wire [4:0] _5088;
    wire _5089;
    wire _5090;
    reg [7:0] _5091;
    wire [4:0] _5082;
    wire _5083;
    wire _5084;
    reg [7:0] _5085;
    wire [4:0] _5076;
    wire _5077;
    wire _5078;
    reg [7:0] _5079;
    wire [4:0] _5070;
    wire _5071;
    wire _5072;
    reg [7:0] _5073;
    wire [4:0] _5064;
    wire _5065;
    wire _5066;
    reg [7:0] _5067;
    wire [4:0] _5058;
    wire _5059;
    wire _5060;
    reg [7:0] _5061;
    wire [4:0] _5052;
    wire _5053;
    wire _5054;
    reg [7:0] _5055;
    wire [4:0] _5046;
    wire _5047;
    wire _5048;
    reg [7:0] _5049;
    wire [4:0] _5040;
    wire _5041;
    wire _5042;
    reg [7:0] _5043;
    wire [4:0] _5034;
    wire _5035;
    wire _5036;
    reg [7:0] _5037;
    wire _5029;
    wire _5030;
    reg [7:0] _5031;
    wire [4:0] _5009;
    wire [4:0] _5010;
    wire [4:0] _5004;
    wire [4:0] _5005;
    wire [4:0] _5011;
    reg [4:0] _5014;
    wire [4:0] _185;
    wire _5023;
    wire _5024;
    reg [7:0] _5025;
    wire [4:0] _5018;
    wire [4:0] _5019;
    wire [4:0] _186;
    reg [4:0] _5008;
    reg [7:0] _5212;
    wire [31:0] _5213;
    wire [31:0] _5214;
    wire [31:0] _190;
    reg [31:0] ts_reg;
    wire [1:0] _3983;
    wire [1:0] _3985;
    reg [1:0] _3988;
    reg _3978;
    reg [1:0] _3991;
    reg _3955;
    wire [127:0] _5221;
    wire [127:0] _5220;
    wire [127:0] _5219;
    wire [127:0] _5218;
    wire [511:0] _5222;
    wire [63:0] _5223;
    wire _5224;
    wire [1:0] _5215;
    wire _5217;
    wire _5225;
    wire [5:0] _5226;
    wire [1:0] _5227;
    wire _5229;
    wire [1:0] _5230;
    wire _5232;
    wire _5233;
    wire [7:0] _5264;
    wire [7:0] _5265;
    wire [7:0] _3922;
    wire [7:0] _3923;
    wire [7:0] _5250;
    wire [7:0] _5248;
    wire [7:0] _5247;
    wire [7:0] _5246;
    wire [7:0] _5245;
    reg [7:0] _5249;
    wire [7:0] _5251;
    wire [7:0] _5252;
    wire [7:0] _5243;
    wire [7:0] _5244;
    wire [7:0] _5253;
    wire [7:0] _5255;
    wire _5236;
    reg [7:0] _5237;
    wire [7:0] _200;
    wire [7:0] _5238;
    wire [7:0] _201;
    wire [7:0] _5256;
    wire [7:0] _5258;
    wire [7:0] _5260;
    wire [7:0] _202;
    reg [7:0] _5263;
    wire [7:0] _203;
    wire [1:0] _3917;
    wire [3:0] _3918;
    wire [7:0] _3919;
    wire [7:0] _3920;
    wire [7:0] _3921;
    wire [7:0] f_poe;
    wire [7:0] _5266;
    wire [7:0] _206;
    wire [7:0] _8148;
    reg _3893;
    wire _3891;
    wire _3890;
    wire _3888;
    wire _3889;
    wire _3887;
    wire _3886;
    wire _3885;
    wire [2:0] _3884;
    reg _3892;
    wire _3883;
    wire _3894;
    reg _3881;
    wire _3879;
    wire _3878;
    wire _3876;
    wire _3877;
    wire _3875;
    wire _3874;
    wire _3873;
    wire [2:0] _3872;
    reg _3880;
    wire _3871;
    wire _3882;
    reg _3869;
    wire _3867;
    wire _3866;
    wire _3864;
    wire _3865;
    wire _3863;
    wire _3862;
    wire _3861;
    wire [2:0] _3860;
    reg _3868;
    wire _3859;
    wire _3870;
    reg _3857;
    wire _3855;
    wire _3854;
    wire _3852;
    wire _3853;
    wire _3851;
    wire _3850;
    wire _3849;
    wire [2:0] _3848;
    reg _3856;
    wire _3847;
    wire _3858;
    reg _3845;
    wire _3843;
    wire _3842;
    wire _3840;
    wire _3841;
    wire _3839;
    wire _3838;
    wire _3837;
    wire [2:0] _3836;
    reg _3844;
    wire _3835;
    wire _3846;
    reg _3833;
    wire _3831;
    wire _3830;
    wire _3828;
    wire _3829;
    wire _3827;
    wire _3826;
    wire _3825;
    wire [2:0] _3824;
    reg _3832;
    wire _3823;
    wire _3834;
    reg _3821;
    wire _3819;
    wire _3818;
    wire _3816;
    wire _3817;
    wire _3815;
    wire _3814;
    wire _3813;
    wire [2:0] _3812;
    reg _3820;
    wire _3811;
    wire _3822;
    wire _5285;
    wire _208;
    wire _5283;
    wire _5284;
    wire _5286;
    wire _5288;
    wire _209;
    reg _3807;
    wire _211;
    wire f_lane1_ck;
    wire _5307;
    wire _213;
    wire _5305;
    wire _5306;
    wire _5308;
    wire _5310;
    wire _214;
    reg _3803;
    wire _216;
    wire f_lane0_ck;
    reg _3809;
    wire _3799;
    wire _3798;
    wire _3796;
    wire _3797;
    wire _3795;
    wire _3794;
    wire [7:0] _3790;
    wire [7:0] _3791;
    wire [3:0] _8136;
    wire [7:0] _8138;
    wire [5:0] _8132;
    wire [7:0] _8134;
    wire [6:0] _8128;
    wire [7:0] _8130;
    wire _8127;
    wire [7:0] _8131;
    wire _8126;
    wire [7:0] _8135;
    wire _8125;
    wire [7:0] _8139;
    wire [7:0] _8140;
    wire [3:0] _2994;
    wire [7:0] _2996;
    wire [5:0] _2990;
    wire [7:0] _2992;
    wire [6:0] _2986;
    wire [7:0] _2988;
    wire [7:0] _2983;
    wire [7:0] _2982;
    reg [7:0] _2985;
    wire _2975;
    wire [7:0] _2989;
    wire _2974;
    wire [7:0] _2993;
    wire _2973;
    wire [7:0] _2997;
    wire _2960;
    wire f_a_tx_en;
    wire [7:0] _2998;
    wire [7:0] _5254;
    wire [7:0] _8123;
    wire [7:0] _8119;
    wire [7:0] _8117;
    wire [7:0] _8116;
    wire [7:0] _8115;
    wire [7:0] _8114;
    reg [7:0] _8118;
    wire [7:0] _8120;
    wire [7:0] _8121;
    wire [1:0] _3003;
    wire [3:0] _3004;
    wire [7:0] _3005;
    wire [7:0] _3006;
    wire [1:0] _3000;
    wire [3:0] _3001;
    wire [7:0] _3002;
    wire [7:0] _3007;
    wire [7:0] _3008;
    wire [7:0] _2958;
    wire [7:0] _2956;
    wire [7:0] _2955;
    wire [7:0] _2954;
    wire [7:0] _2953;
    reg [7:0] _2957;
    wire [7:0] _2959;
    wire [7:0] f_a_mask;
    wire [7:0] _8112;
    wire [7:0] _8113;
    wire [7:0] _8122;
    wire [7:0] _8124;
    wire [7:0] _8141;
    wire _5313;
    reg [7:0] _5314;
    wire [7:0] _217;
    wire [7:0] _5315;
    wire [7:0] _218;
    wire _2950;
    wire f_drive;
    wire _5241;
    wire [7:0] _8142;
    wire _3382;
    reg _3385;
    wire _3386;
    wire _3376;
    reg _3379;
    wire _220;
    wire _222;
    wire _3373;
    wire _3374;
    wire [6:0] _3367;
    wire _3368;
    wire [6:0] _3365;
    wire _3366;
    wire _3369;
    wire _3364;
    wire _3370;
    wire [6:0] _3361;
    wire _3362;
    wire [6:0] _3359;
    wire _3360;
    wire _3363;
    wire _3371;
    wire [31:0] _224;
    wire [31:0] _8103;
    wire [31:0] _5427;
    wire [30:0] _5425;
    wire [31:0] _5426;
    wire [31:0] _5428;
    wire [30:0] _5422;
    wire [31:0] _5423;
    wire [30:0] _5415;
    wire [31:0] _5416;
    wire [31:0] _5418;
    wire [30:0] _5412;
    wire [31:0] _5413;
    wire [30:0] _5405;
    wire [31:0] _5406;
    wire [31:0] _5408;
    wire [30:0] _5402;
    wire [31:0] _5403;
    wire [30:0] _5395;
    wire [31:0] _5396;
    wire [31:0] _5398;
    wire [30:0] _5392;
    wire [31:0] _5393;
    wire [30:0] _5385;
    wire [31:0] _5386;
    wire [31:0] _5388;
    wire [30:0] _5382;
    wire [31:0] _5383;
    wire [30:0] _5375;
    wire [31:0] _5376;
    wire [31:0] _5378;
    wire [30:0] _5372;
    wire [31:0] _5373;
    wire [30:0] _5365;
    wire [31:0] _5366;
    wire [31:0] _5368;
    wire [30:0] _5362;
    wire [31:0] _5363;
    wire [30:0] _5355;
    wire [31:0] _5356;
    wire [31:0] _5358;
    wire [30:0] _5352;
    wire [31:0] _5353;
    wire [7:0] _5346;
    wire [7:0] _5345;
    wire [7:0] _5344;
    wire [7:0] _5343;
    wire [7:0] _5342;
    wire [7:0] _5341;
    wire [7:0] _5340;
    wire [7:0] _5339;
    wire [7:0] _5338;
    wire [7:0] _5337;
    wire [7:0] _5336;
    wire [7:0] _5335;
    wire [7:0] _5334;
    wire [7:0] _5333;
    wire [7:0] _5332;
    wire [7:0] _5331;
    wire [3:0] _5328;
    wire [3:0] _5330;
    reg [7:0] _5347;
    wire [31:0] _5348;
    wire _5325;
    wire _5326;
    wire [31:0] _5430;
    wire [31:0] _5323;
    wire [31:0] _5431;
    wire [31:0] _225;
    reg [31:0] _5321;
    wire [31:0] _5349;
    wire _5350;
    wire [31:0] _5359;
    wire _5360;
    wire [31:0] _5369;
    wire _5370;
    wire [31:0] _5379;
    wire _5380;
    wire [31:0] _5389;
    wire _5390;
    wire [31:0] _5399;
    wire _5400;
    wire [31:0] _5409;
    wire _5410;
    wire [31:0] _5419;
    wire _5420;
    wire [31:0] _5429;
    wire [31:0] _8104;
    wire f_sw_match;
    wire _8106;
    wire _8108;
    wire _8097;
    wire _8098;
    wire _8100;
    wire _8102;
    wire [12:0] _5434;
    wire [12:0] _5435;
    wire [12:0] _5433;
    wire [12:0] _5436;
    wire [12:0] _226;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8093;
    wire _228;
    wire _8087;
    wire _8088;
    wire _8089;
    wire _8090;
    wire _8095;
    wire _5317;
    wire _660;
    wire _655;
    wire _661;
    reg [1:0] _8083;
    wire [1:0] _8075;
    wire [1:0] _8071;
    wire _8062;
    wire [1:0] _8064;
    wire _8061;
    wire [1:0] _8066;
    wire _8060;
    wire [1:0] _8068;
    wire [1:0] _8069;
    wire [1:0] _8072;
    wire _8057;
    wire [1:0] _8059;
    wire _8055;
    wire [1:0] _8073;
    wire _8054;
    wire [1:0] _8076;
    wire _8050;
    wire _8048;
    wire _8051;
    wire _8052;
    wire [7:0] _1901;
    wire _1903;
    wire _1894;
    wire [15:0] _1889;
    wire _1890;
    wire _1891;
    wire _1888;
    wire _1892;
    wire _1895;
    wire _1887;
    wire _1896;
    wire _1884;
    wire _1880;
    wire _1881;
    wire _1878;
    wire _1882;
    wire _1885;
    wire _1876;
    wire [15:0] _1871;
    wire _1872;
    wire _1869;
    wire _1873;
    wire _1867;
    wire _1874;
    wire _1877;
    wire [1:0] _1866;
    reg _1897;
    wire _1865;
    wire _1898;
    wire _1858;
    wire _1857;
    wire _1859;
    wire _1860;
    wire _1861;
    wire [3:0] _1855;
    reg _1862;
    wire _1863;
    wire [15:0] _1850;
    wire _1852;
    wire [16:0] _1844;
    reg [16:0] _1845;
    wire [15:0] _1836;
    wire [15:0] _1835;
    wire _1833;
    wire _1834;
    wire [15:0] _1837;
    wire [16:0] _1838;
    wire [16:0] _1839;
    reg [16:0] _1842;
    wire [16:0] _1846;
    wire _1847;
    wire _1848;
    wire [15:0] _1828;
    wire _1830;
    reg [16:0] _1824;
    wire [13:0] _1816;
    wire [16:0] _1817;
    wire [15:0] _1813;
    wire [15:0] _1812;
    wire _1810;
    wire _1811;
    wire [15:0] _1814;
    wire [16:0] _1815;
    wire [16:0] _1818;
    reg [16:0] _1821;
    wire [16:0] _1825;
    wire [16:0] _1808;
    wire _1826;
    wire _1827;
    wire _1831;
    wire _1849;
    wire [1:0] _1746;
    reg [15:0] _1805;
    wire _1807;
    wire _1853;
    wire [7:0] _1799;
    wire _1801;
    wire _1802;
    wire _1798;
    wire _1803;
    wire [7:0] _1792;
    wire [7:0] _1790;
    wire [7:0] _1791;
    wire [7:0] _1793;
    wire _1795;
    wire _1796;
    wire _1804;
    wire _1854;
    wire _1864;
    wire _1899;
    wire _1900;
    wire _1904;
    wire f_fire3;
    wire [7:0] _1308;
    wire _1310;
    wire _1299;
    wire _1295;
    wire _1296;
    wire _1293;
    wire _1297;
    wire _1300;
    wire _1292;
    wire _1301;
    wire _1281;
    wire _1277;
    wire _1278;
    wire _1275;
    wire _1279;
    wire _1282;
    wire _1273;
    wire [15:0] _1268;
    wire _1269;
    wire _1259;
    wire _1270;
    wire _1257;
    wire _1271;
    wire _1274;
    wire [1:0] _1256;
    reg _1302;
    wire _1255;
    wire _1303;
    wire _1085;
    wire _1084;
    wire _1086;
    wire _1087;
    wire _1088;
    wire [3:0] _1082;
    reg _1250;
    wire _1251;
    wire [15:0] _1077;
    wire _1079;
    reg [16:0] _1072;
    wire [15:0] _1063;
    wire [15:0] _1062;
    wire _1060;
    wire _1061;
    wire [15:0] _1064;
    wire [16:0] _1065;
    wire [16:0] _1066;
    reg [16:0] _1069;
    wire [16:0] _1073;
    wire _1074;
    wire _1075;
    wire [15:0] _1055;
    wire _1057;
    reg [16:0] _1051;
    wire [16:0] _1044;
    wire [15:0] _761;
    wire [15:0] _756;
    wire _754;
    wire _755;
    wire [15:0] _762;
    wire [16:0] _763;
    wire [16:0] _1045;
    reg [16:0] _1048;
    wire [16:0] _1052;
    wire [16:0] _750;
    wire _1053;
    wire _1054;
    wire _1058;
    wire _1076;
    wire [1:0] _745;
    reg [15:0] _746;
    wire _748;
    wire _1080;
    wire [7:0] _739;
    wire _741;
    wire _742;
    wire _727;
    wire _743;
    wire [7:0] _720;
    wire [7:0] _718;
    wire [7:0] _719;
    wire [7:0] _721;
    wire _723;
    wire [127:0] _8041;
    reg [127:0] _8042;
    reg [2:0] _8033;
    wire [2:0] _8024;
    wire [5:0] _5464;
    reg [5:0] _5465;
    wire [5:0] _230;
    wire [5:0] _232;
    wire [5:0] _5461;
    wire [5:0] _5458;
    reg [5:0] _5444;
    wire [5:0] _234;
    wire [5:0] _236;
    wire [5:0] _5437;
    wire [5:0] _5438;
    wire [5:0] _237;
    reg [5:0] _5441;
    wire [5:0] _5445;
    wire [5:0] _238;
    wire _5448;
    wire [5:0] _5449;
    wire [5:0] _5450;
    wire [5:0] _5459;
    wire _5446;
    wire [5:0] _5460;
    wire [5:0] _5462;
    wire [5:0] _239;
    reg [5:0] _3316;
    wire [5:0] _5466;
    wire [5:0] _240;
    wire [5:0] _5454;
    wire [5:0] _5453;
    wire [5:0] _5452;
    wire [5:0] _5451;
    reg [5:0] _5455;
    wire _5456;
    wire _5457;
    wire [2:0] _8020;
    wire _8015;
    wire [2:0] _8017;
    wire [7:0] _3969;
    wire _3971;
    wire _3972;
    wire _3967;
    wire _3968;
    wire f_unexp_now;
    reg _5481;
    wire _5470;
    wire _5471;
    wire _5473;
    wire _5474;
    wire _5469;
    wire _5467;
    wire _5475;
    wire _241;
    reg _5478;
    wire _5482;
    wire _242;
    wire _3965;
    reg [15:0] _8011;
    wire [15:0] _8002;
    wire _7998;
    wire [14:0] _7997;
    wire [15:0] _7999;
    wire [15:0] _7994;
    wire [15:0] _7995;
    wire _7991;
    wire _7992;
    wire _7993;
    wire [15:0] _7996;
    wire _7988;
    wire _7989;
    wire [15:0] _8000;
    wire [2:0] _7750;
    wire [2:0] _7748;
    wire [2:0] _7747;
    wire [2:0] _7746;
    wire [2:0] _7745;
    wire [7:0] _1676;
    wire _1678;
    wire _1669;
    wire _1665;
    wire _1666;
    wire _1663;
    wire _1667;
    wire _1670;
    wire _1662;
    wire _1671;
    wire _1659;
    wire _1655;
    wire _1656;
    wire _1653;
    wire _1657;
    wire _1660;
    wire _1651;
    wire [15:0] _1646;
    wire _1647;
    wire _1637;
    wire _1648;
    wire _1635;
    wire _1649;
    wire _1652;
    wire [1:0] _1634;
    reg _1672;
    wire _1633;
    wire _1673;
    wire _1626;
    wire _1625;
    wire _1627;
    wire _1628;
    wire _1629;
    wire [3:0] _1623;
    reg _1630;
    wire _1631;
    wire [15:0] _1618;
    wire _1620;
    reg [16:0] _1613;
    wire [15:0] _1604;
    wire [15:0] _1603;
    wire _1601;
    wire _1602;
    wire [15:0] _1605;
    wire [16:0] _1606;
    wire [16:0] _1607;
    reg [16:0] _1610;
    wire [16:0] _1614;
    wire _1615;
    wire _1616;
    wire [15:0] _1596;
    wire _1598;
    reg [16:0] _1592;
    wire [16:0] _1585;
    wire [15:0] _1537;
    wire [15:0] _1536;
    wire _1534;
    wire _1535;
    wire [15:0] _1538;
    wire [16:0] _1539;
    wire [16:0] _1586;
    reg [16:0] _1589;
    wire [16:0] _1593;
    wire [16:0] _1532;
    wire _1594;
    wire _1595;
    wire _1599;
    wire _1617;
    wire [1:0] _1528;
    reg [15:0] _1529;
    wire _1531;
    wire _1621;
    wire [7:0] _1522;
    wire _1524;
    wire _1525;
    wire _1521;
    wire _1526;
    wire [7:0] _1515;
    wire [7:0] _1513;
    wire [7:0] _1514;
    wire [7:0] _1516;
    wire _1518;
    wire _1519;
    wire _1527;
    wire _1622;
    wire _1632;
    wire _1674;
    wire _1675;
    wire _1679;
    wire f_fire2;
    wire [1:0] _1683;
    wire [1:0] f_policy;
    wire _1342;
    wire f_valid3;
    wire [7:0] _1332;
    wire f_valid2;
    wire [7:0] _1326;
    wire [7:0] _1320;
    wire [7:0] _1314;
    wire [7:0] _1315;
    wire [7:0] _1321;
    wire [7:0] _1327;
    wire [7:0] f_relevant;
    wire [7:0] _1334;
    wire _1336;
    wire _1337;
    wire f_amb_now;
    wire _1339;
    wire _1343;
    wire [7:0] _1306;
    reg [7:0] _5497;
    wire [7:0] _5487;
    wire [7:0] _5488;
    wire _5484;
    wire [7:0] _5486;
    wire _5483;
    wire [7:0] _5489;
    wire [7:0] _5491;
    wire [7:0] _243;
    reg [7:0] _5494;
    wire [7:0] _5498;
    wire [7:0] _244;
    wire [7:0] f_multi_eff;
    wire [7:0] _1508;
    wire _1510;
    wire _1501;
    wire _1497;
    wire _1498;
    wire _1495;
    wire _1499;
    wire _1502;
    wire [3:0] _1288;
    wire [3:0] _1287;
    wire [3:0] _1289;
    wire [15:0] _1283;
    wire _5503;
    wire _5502;
    wire _5504;
    wire _5501;
    wire _5505;
    wire _5500;
    wire _5506;
    wire [14:0] _5499;
    wire [15:0] _5507;
    wire [15:0] _245;
    reg [15:0] _1285;
    wire [3:0] _1286;
    wire [3:0] _1290;
    wire _1494;
    wire _1503;
    wire _1491;
    wire _1487;
    wire _1488;
    wire _1485;
    wire _1489;
    wire _1492;
    wire _1483;
    wire [15:0] _1478;
    wire _1479;
    wire _1469;
    wire _1480;
    wire _1467;
    wire _1481;
    wire _1484;
    wire [1:0] _1466;
    reg _1504;
    wire _1254;
    wire _1465;
    wire _1505;
    wire [7:0] _247;
    wire [7:0] _1245;
    wire [7:0] _1246;
    wire _1248;
    wire _1240;
    wire _1241;
    wire _1242;
    wire _1243;
    wire _5511;
    wire _5509;
    wire _5512;
    wire _5514;
    wire _5516;
    wire _248;
    reg _1239;
    wire _1244;
    wire f_flag15;
    wire [7:0] _6038;
    wire _6039;
    wire [7:0] _5997;
    wire [7:0] _5998;
    wire [15:0] _5999;
    wire [15:0] _5993;
    wire [14:0] _5991;
    wire [15:0] _5992;
    wire [15:0] _5994;
    wire [14:0] _5988;
    wire [15:0] _5989;
    wire [14:0] _5981;
    wire [15:0] _5982;
    wire [15:0] _5984;
    wire [14:0] _5978;
    wire [15:0] _5979;
    wire [14:0] _5971;
    wire [15:0] _5972;
    wire [15:0] _5974;
    wire [14:0] _5968;
    wire [15:0] _5969;
    wire [14:0] _5961;
    wire [15:0] _5962;
    wire [15:0] _5964;
    wire [14:0] _5958;
    wire [15:0] _5959;
    wire [14:0] _5951;
    wire [15:0] _5952;
    wire [15:0] _5954;
    wire [14:0] _5948;
    wire [15:0] _5949;
    wire [14:0] _5941;
    wire [15:0] _5942;
    wire [15:0] _5944;
    wire [14:0] _5938;
    wire [15:0] _5939;
    wire [14:0] _5931;
    wire [15:0] _5932;
    wire [15:0] _5934;
    wire [14:0] _5928;
    wire [15:0] _5929;
    wire [14:0] _5921;
    wire [15:0] _5922;
    wire [15:0] _5924;
    wire [14:0] _5918;
    wire [15:0] _5919;
    wire [15:0] _5914;
    wire [15:0] _5915;
    wire _5916;
    wire [15:0] _5925;
    wire _5926;
    wire [15:0] _5935;
    wire _5936;
    wire [15:0] _5945;
    wire _5946;
    wire [15:0] _5955;
    wire _5956;
    wire [15:0] _5965;
    wire _5966;
    wire [15:0] _5975;
    wire _5976;
    wire [15:0] _5985;
    wire _5986;
    wire [15:0] _5995;
    wire [7:0] _5909;
    wire [6:0] _5906;
    wire [7:0] _5908;
    wire [7:0] _5910;
    wire [6:0] _5903;
    wire [7:0] _5905;
    wire [6:0] _5896;
    wire [7:0] _5898;
    wire [7:0] _5900;
    wire [6:0] _5893;
    wire [7:0] _5895;
    wire [6:0] _5886;
    wire [7:0] _5888;
    wire [7:0] _5890;
    wire [6:0] _5883;
    wire [7:0] _5885;
    wire [6:0] _5876;
    wire [7:0] _5878;
    wire [7:0] _5880;
    wire [6:0] _5873;
    wire [7:0] _5875;
    wire [6:0] _5866;
    wire [7:0] _5868;
    wire [7:0] _5870;
    wire [6:0] _5863;
    wire [7:0] _5865;
    wire [6:0] _5856;
    wire [7:0] _5858;
    wire [7:0] _5860;
    wire [6:0] _5853;
    wire [7:0] _5855;
    wire [6:0] _5846;
    wire [7:0] _5848;
    wire [7:0] _5850;
    wire [6:0] _5843;
    wire [7:0] _5845;
    wire [6:0] _5836;
    wire [7:0] _5838;
    wire [7:0] _5840;
    wire [6:0] _5833;
    wire [7:0] _5835;
    reg [7:0] _5829;
    wire _5544;
    wire [7:0] _5830;
    wire [7:0] _5543;
    wire [7:0] _5831;
    wire _5832;
    wire [7:0] _5841;
    wire _5842;
    wire [7:0] _5851;
    wire _5852;
    wire [7:0] _5861;
    wire _5862;
    wire [7:0] _5871;
    wire _5872;
    wire [7:0] _5881;
    wire _5882;
    wire [7:0] _5891;
    wire _5892;
    wire [7:0] _5901;
    wire _5902;
    wire [7:0] _5911;
    wire [15:0] _5912;
    wire _5537;
    wire [15:0] _5540;
    wire _6003;
    wire [15:0] _6005;
    wire [15:0] _6001;
    wire [15:0] _6006;
    wire [15:0] _249;
    reg [15:0] _3427;
    wire _6029;
    wire _6025;
    wire _6023;
    wire _6021;
    wire _6024;
    wire _6026;
    reg _6018;
    wire _6015;
    wire _6019;
    wire _6011;
    reg _6014;
    wire _6020;
    wire _6027;
    wire _6031;
    wire _6033;
    wire _250;
    reg _5535;
    wire [15:0] _5541;
    reg [15:0] _6000;
    wire _6037;
    wire _6035;
    wire _6040;
    wire _5527;
    wire _5528;
    reg _5531;
    wire _5523;
    reg _5526;
    wire _5522;
    wire _5532;
    wire _6041;
    wire [1:0] _5518;
    wire _5520;
    wire _1231;
    wire _1232;
    wire _1233;
    wire _1234;
    wire _5517;
    wire _5521;
    wire _6043;
    wire _251;
    reg _1230;
    wire _1235;
    wire _1223;
    wire _1224;
    wire _1225;
    wire _1226;
    wire _6057;
    wire _6058;
    wire _6059;
    wire _6060;
    wire _6062;
    wire _6064;
    wire _252;
    reg _1222;
    wire _1227;
    wire [2:0] _254;
    wire [1:0] _1216;
    wire _1218;
    wire _1219;
    wire _1236;
    reg [7:0] _6073;
    wire [7:0] _6065;
    wire [7:0] _6067;
    wire [7:0] _255;
    reg [7:0] _6070;
    wire [7:0] _6074;
    wire [7:0] f_prev_rx;
    wire [7:0] _1210;
    wire [7:0] _1211;
    wire [7:0] _1212;
    wire _1214;
    wire _1205;
    wire _1206;
    wire _1207;
    wire _1208;
    wire [31:0] _6119;
    wire _6120;
    wire [15:0] _6114;
    wire [15:0] _6115;
    wire [15:0] _6116;
    wire _6118;
    wire _6121;
    wire _6089;
    wire _6090;
    wire _6092;
    wire _6093;
    wire _6094;
    wire _6095;
    wire _6097;
    wire _257;
    reg g_crc_bad;
    wire _6091;
    wire _6108;
    wire [5:0] _6106;
    wire _6107;
    wire _6109;
    wire _6110;
    wire _6111;
    wire _6112;
    wire _6113;
    wire _6101;
    wire _6099;
    wire _6098;
    wire _6100;
    wire _6102;
    wire _258;
    reg g_resid_chk;
    wire _6122;
    wire _6124;
    wire _6126;
    wire _259;
    reg _1204;
    wire _1209;
    wire f_flag13;
    wire _1197;
    wire _1198;
    wire _1199;
    wire _1200;
    wire _1201;
    wire _1187;
    wire _1188;
    wire _1189;
    wire _1190;
    wire _6130;
    wire _6128;
    wire _6131;
    wire _6133;
    wire _6135;
    wire _260;
    reg _1186;
    wire _1191;
    wire _1179;
    wire _1180;
    wire _1181;
    wire _1182;
    wire _6149;
    wire _6150;
    wire _6151;
    wire _6152;
    wire _6154;
    wire _6156;
    wire _261;
    reg _1178;
    wire _1183;
    wire _1171;
    wire _1172;
    wire _1173;
    wire _1174;
    wire _6202;
    wire [15:0] _6196;
    wire [15:0] _6197;
    wire [15:0] _6198;
    wire _6200;
    wire _6203;
    wire _6171;
    wire _6172;
    wire _6174;
    wire _6175;
    wire _6176;
    wire _6177;
    wire _6179;
    wire _262;
    reg g_crc_bad_0;
    wire _6173;
    wire _6190;
    wire _6189;
    wire _6191;
    wire _6192;
    wire _6193;
    wire _6194;
    wire _6195;
    wire _6183;
    wire _6181;
    wire _6180;
    wire _6182;
    wire _6184;
    wire _263;
    reg g_resid_chk_0;
    wire _6204;
    wire _6206;
    wire _6208;
    wire _264;
    reg _1170;
    wire _1175;
    wire _1163;
    wire _1164;
    wire _1165;
    wire _1166;
    wire _1167;
    wire [7:0] _266;
    wire [7:0] _1153;
    wire [7:0] _1154;
    wire [7:0] _268;
    wire [6:0] _1149;
    wire [7:0] _1150;
    wire _270;
    wire [7:0] _1151;
    wire [7:0] _1152;
    wire [7:0] _1155;
    wire f_match_a;
    wire _1145;
    wire _1143;
    wire _1141;
    wire _1139;
    wire _1137;
    wire _1135;
    wire _1133;
    reg [7:0] _6282;
    wire _6225;
    wire _6223;
    wire _6226;
    wire _6227;
    wire [7:0] _6274;
    wire [7:0] _6276;
    wire [7:0] _271;
    reg [7:0] _6279;
    wire [7:0] _6283;
    wire [7:0] _272;
    wire _1132;
    wire _1134;
    wire _1136;
    wire _1138;
    wire _1140;
    wire _1142;
    wire _1144;
    wire _1146;
    reg _6291;
    wire _6217;
    wire _6215;
    wire _6214;
    wire _6216;
    wire _6218;
    wire _6211;
    wire _6210;
    wire _6212;
    wire _6219;
    wire _6220;
    wire _6221;
    wire _6285;
    wire _273;
    reg _6288;
    wire _6292;
    wire _274;
    wire _1147;
    wire _1130;
    wire _1128;
    wire _1126;
    wire _1124;
    wire _1122;
    wire _1120;
    wire _1118;
    wire _1117;
    wire _1119;
    wire _1121;
    wire _1123;
    wire _1125;
    wire _1127;
    wire _1129;
    wire _1131;
    wire _276;
    wire f_flag6;
    wire [5:0] _6334;
    wire [5:0] _6332;
    wire [5:0] _6335;
    wire [5:0] _6328;
    wire [5:0] _6329;
    wire _6324;
    wire _6318;
    wire _6319;
    wire _6307;
    wire _6306;
    wire _6308;
    wire _6297;
    wire _6302;
    wire _6309;
    wire _6294;
    wire _6293;
    wire _6295;
    wire _6296;
    wire _6311;
    wire _277;
    reg _6305;
    wire _6320;
    wire _6317;
    wire _6321;
    wire _6314;
    wire _6315;
    wire _6009;
    wire _6007;
    wire _6008;
    wire _6010;
    wire _6298;
    reg _6301;
    wire _6312;
    wire _6313;
    wire _6316;
    wire _6322;
    wire _278;
    wire _6325;
    wire _6323;
    wire _6326;
    wire [5:0] _6337;
    reg [5:0] _6340;
    wire [5:0] f_rx_rc;
    wire _4998;
    wire _5015;
    wire _281;
    wire _5016;
    wire _5001;
    wire _4999;
    wire _6347;
    wire _6343;
    wire _6341;
    wire _6342;
    wire _6344;
    wire _6348;
    wire f_rx_push;
    wire _5000;
    wire _5002;
    wire _6330;
    wire [5:0] _6336;
    wire [5:0] _6349;
    reg [5:0] _6352;
    wire [5:0] f_rx_used;
    wire _1111;
    wire _1116;
    wire _1092;
    reg [7:0] _6401;
    wire [6:0] _6391;
    wire [7:0] _6392;
    wire [3:0] _6387;
    wire [7:0] _6388;
    wire [5:0] _6384;
    wire [7:0] _6385;
    wire [6:0] _6381;
    wire [7:0] _6382;
    wire [1:0] _2979;
    wire _2977;
    wire [1:0] _2980;
    reg [7:0] _6390;
    wire [7:0] _6393;
    wire _6379;
    wire _6378;
    wire _6377;
    wire _6376;
    wire _6375;
    wire _6374;
    wire _6373;
    wire _6372;
    wire [7:0] _6380;
    wire _6358;
    wire _6360;
    wire _6362;
    wire _284;
    reg f_tb_ok;
    wire _5820;
    wire _5821;
    wire [1:0] _5822;
    wire [3:0] _5823;
    wire [7:0] _5824;
    wire _6366;
    wire _6368;
    wire _6370;
    wire _285;
    reg f_tb_infl;
    wire [7:0] _6371;
    wire [7:0] _286;
    reg [7:0] f_tb_q;
    wire [7:0] _5825;
    wire [7:0] _5814;
    wire [7:0] _5816;
    wire [7:0] _5826;
    reg [7:0] _6394;
    wire [7:0] _6395;
    wire [7:0] _287;
    reg [7:0] _6398;
    wire [7:0] _6402;
    wire [7:0] f_tx_sr;
    wire _1091;
    reg [7:0] _6419;
    wire [7:0] _290;
    wire [7:0] _6413;
    wire [7:0] _292;
    wire _294;
    wire [7:0] _6414;
    wire [7:0] _6411;
    wire [1:0] _6408;
    wire [1:0] _6406;
    wire [1:0] _6405;
    wire [1:0] _6404;
    wire [1:0] _6403;
    reg [1:0] _6407;
    wire [1:0] _6409;
    reg [7:0] _6415;
    wire [7:0] _6416;
    wire [7:0] _295;
    reg [7:0] _3430;
    wire [7:0] _6420;
    wire [7:0] _296;
    wire _1090;
    reg _7743;
    wire [8:0] _5811;
    reg [8:0] _5812;
    wire [8:0] _5813;
    wire _7735;
    wire [5:0] _7710;
    wire [5:0] _7708;
    wire [5:0] _7711;
    wire _3632;
    wire _5614;
    wire _5611;
    wire _298;
    wire _5612;
    wire _3625;
    wire _3624;
    wire _3626;
    wire _3627;
    wire _3628;
    wire _3620;
    wire _3619;
    wire _3621;
    wire _3622;
    wire _3623;
    wire _3629;
    wire _3616;
    wire _3617;
    wire _2507;
    wire [2:0] _2501;
    wire _2496;
    wire g_tx_bit;
    wire _2497;
    wire _2498;
    wire _2499;
    wire [2:0] _2502;
    wire _2504;
    wire _2505;
    wire _2467;
    wire _2466;
    wire _2468;
    wire _2506;
    wire _2508;
    reg _2511;
    wire _2453;
    wire _2454;
    wire _2444;
    wire [5:0] _2435;
    wire _2436;
    wire _2437;
    wire [9:0] _2431;
    wire _2433;
    wire _2434;
    wire _2438;
    wire _2415;
    wire _7697;
    wire _7698;
    wire _7699;
    wire [1:0] _7702;
    wire _7690;
    wire _7691;
    wire _7692;
    wire _7693;
    wire [1:0] _7695;
    wire [2:0] _7676;
    wire [2:0] _7673;
    wire _7669;
    wire _7667;
    wire _7668;
    wire _7670;
    wire [2:0] _7674;
    wire _7665;
    wire [2:0] _7677;
    wire _7678;
    wire [2:0] _7659;
    wire _7655;
    wire _7653;
    wire _7654;
    wire _7656;
    wire [2:0] _7660;
    wire _7651;
    wire [2:0] _7662;
    wire _7663;
    wire _7679;
    wire _7680;
    wire _7681;
    wire _7647;
    wire _7645;
    wire _7648;
    wire [15:0] _7640;
    wire _7641;
    wire _7638;
    wire _7642;
    wire _7636;
    wire _7634;
    wire _7635;
    wire _7637;
    wire _7643;
    wire _7649;
    wire _7682;
    wire [1:0] _7684;
    wire [1:0] _7686;
    wire [1:0] _7630;
    wire _7624;
    wire [1:0] _7626;
    wire [1:0] _7628;
    wire [1:0] _7631;
    wire _6452;
    wire _6453;
    wire _299;
    reg _6423;
    wire _6465;
    wire _6463;
    wire _6464;
    reg _6466;
    wire _6467;
    wire _6468;
    wire _6460;
    wire _6457;
    wire _6454;
    wire _6455;
    wire _6458;
    wire _6459;
    wire _6461;
    wire _6469;
    wire _6471;
    wire _6473;
    wire _6475;
    wire _6477;
    wire _300;
    reg f_lane0_out;
    wire _3497;
    wire _3498;
    wire _2364;
    wire _2361;
    wire [13:0] _2352;
    wire [15:0] _2353;
    wire [14:0] _2349;
    wire [15:0] _2350;
    wire [15:0] _2354;
    wire [14:0] _2346;
    wire [15:0] _2347;
    wire _2344;
    wire [15:0] _2355;
    reg [15:0] _2358;
    wire _2359;
    wire _2343;
    wire _2360;
    wire _2362;
    wire _2365;
    wire _7612;
    wire _7610;
    wire _7608;
    wire _7609;
    wire _7611;
    wire _7613;
    wire _7606;
    wire _7607;
    wire _7614;
    wire _7615;
    wire _3531;
    wire _3532;
    wire [2:0] _302;
    wire [2:0] _7597;
    wire [2:0] _7598;
    wire [2:0] _7593;
    wire _7589;
    wire _7587;
    wire _7588;
    wire _7590;
    wire [2:0] _7594;
    wire _7585;
    wire [2:0] _7599;
    wire [2:0] _7600;
    wire [2:0] _7579;
    wire [2:0] _7580;
    wire [2:0] _7575;
    wire _6480;
    wire _6478;
    wire _6479;
    wire _6481;
    wire _6483;
    wire _303;
    reg g_last;
    wire _3529;
    wire _3526;
    wire _3530;
    wire _6448;
    wire _6447;
    wire _6446;
    wire _6445;
    wire _6444;
    wire _6443;
    wire _6442;
    wire _6438;
    wire _6437;
    wire _6436;
    wire _6435;
    wire _6434;
    wire _6433;
    wire _6432;
    wire _6431;
    wire [7:0] _6439;
    wire [7:0] _6440;
    wire _6441;
    reg _6449;
    wire _305;
    wire [31:0] _307;
    wire [30:0] _6519;
    wire [31:0] _6521;
    wire _6512;
    wire _6513;
    wire [31:0] _6515;
    wire [30:0] _6509;
    wire [31:0] _6511;
    wire [31:0] _6516;
    wire [5:0] _6505;
    wire _6506;
    wire _6507;
    wire [9:0] _6500;
    wire _6502;
    wire _6503;
    wire _6499;
    wire _6504;
    wire _6508;
    wire [31:0] _6517;
    wire [31:0] _6518;
    wire [31:0] _6522;
    wire [31:0] _6523;
    wire [31:0] _6524;
    wire [31:0] _309;
    wire _6490;
    wire _6491;
    wire [31:0] _6493;
    wire [30:0] _6487;
    wire [31:0] _6489;
    wire [31:0] _6494;
    wire [30:0] _6484;
    wire [31:0] _6486;
    wire [31:0] _6495;
    wire [31:0] _6496;
    wire [31:0] _6497;
    wire [31:0] _6498;
    wire [31:0] _6525;
    wire [31:0] _6526;
    wire [31:0] _6528;
    wire [31:0] _310;
    reg [31:0] g_crc;
    wire _6169;
    wire _6170;
    wire _6450;
    wire _6451;
    wire _7571;
    wire _7569;
    wire _7570;
    wire _7572;
    wire [2:0] _7576;
    wire _7567;
    wire [2:0] _7581;
    wire [2:0] _7582;
    wire _2397;
    wire _2396;
    wire _2395;
    wire _2394;
    wire _2393;
    wire _2392;
    wire _2391;
    wire _5281;
    wire _5274;
    wire _6529;
    wire _5267;
    wire _5268;
    wire _5269;
    wire _6531;
    wire _311;
    reg g_ck_slot;
    wire _7228;
    wire _7229;
    wire _7230;
    wire [1:0] _7233;
    wire _7221;
    wire _7222;
    wire _7223;
    wire _7224;
    wire [1:0] _7226;
    wire [2:0] _7207;
    wire [2:0] _7204;
    wire _7200;
    wire _7198;
    wire _7199;
    wire _7201;
    wire [2:0] _7205;
    wire _7196;
    wire [2:0] _7208;
    wire _7209;
    wire [2:0] _7190;
    wire _7186;
    wire _7184;
    wire _7185;
    wire _7187;
    wire [2:0] _7191;
    wire _7182;
    wire [2:0] _7193;
    wire _7194;
    wire _7210;
    wire _7211;
    wire _7212;
    wire _7178;
    wire _7176;
    wire _7179;
    wire [15:0] _7171;
    wire _7172;
    wire _7169;
    wire _7173;
    wire _7167;
    wire _7165;
    wire _7166;
    wire _7168;
    wire _7174;
    wire _7180;
    wire _7213;
    wire [1:0] _7215;
    wire [1:0] _7217;
    wire [1:0] _7161;
    wire _7155;
    wire [1:0] _7157;
    wire [1:0] _7159;
    wire [1:0] _7162;
    wire _6562;
    wire _6563;
    wire _312;
    reg _6534;
    wire _6575;
    wire _6573;
    wire _6574;
    reg _6576;
    wire _6577;
    wire _6578;
    wire _6570;
    wire _6567;
    wire _6564;
    wire _6565;
    wire _6568;
    wire _6569;
    wire _6571;
    wire _6579;
    wire _6581;
    wire _6583;
    wire _6585;
    wire _6587;
    wire _313;
    reg f_lane1_out;
    wire _3569;
    wire _3570;
    wire _3563;
    wire _3564;
    wire _3560;
    wire _315;
    wire _3557;
    wire _3558;
    wire _3559;
    wire _3561;
    wire _3565;
    wire _3566;
    wire _3571;
    wire [1:0] _7164;
    wire _2687;
    wire _2684;
    wire [13:0] _2675;
    wire [15:0] _2676;
    wire [14:0] _2672;
    wire [15:0] _2673;
    wire [15:0] _2677;
    wire [14:0] _2669;
    wire [15:0] _2670;
    wire _2667;
    wire [15:0] _2678;
    reg [15:0] _2681;
    wire _2682;
    wire _2666;
    wire _2683;
    wire _2685;
    wire _2688;
    wire _7147;
    wire _7145;
    wire _7143;
    wire _7144;
    wire _7146;
    wire _7148;
    wire _7141;
    wire _7142;
    wire _7149;
    wire _7150;
    wire _3603;
    wire _3604;
    wire [2:0] _317;
    wire [2:0] _7132;
    wire [2:0] _7133;
    wire [2:0] _7128;
    wire _7124;
    wire _7122;
    wire _7123;
    wire _7125;
    wire [2:0] _7129;
    wire _7120;
    wire [2:0] _7134;
    wire [2:0] _7135;
    wire [2:0] _7114;
    wire [2:0] _7115;
    wire [2:0] _7110;
    wire _6590;
    wire _6588;
    wire _6589;
    wire _6591;
    wire _6593;
    wire _318;
    reg g_last_0;
    wire _3601;
    wire _3598;
    wire _3602;
    wire _6558;
    wire _6557;
    wire _6556;
    wire _6555;
    wire _6554;
    wire _6553;
    wire _6552;
    wire _6548;
    wire _6547;
    wire _6546;
    wire _6545;
    wire _6544;
    wire _6543;
    wire _6542;
    wire [7:0] _6597;
    wire [7:0] _319;
    reg [7:0] _6596;
    wire [7:0] _320;
    wire _5806;
    wire _5807;
    reg [8:0] _5808;
    wire _5800;
    wire _5801;
    reg [8:0] _5802;
    wire _5794;
    wire _5795;
    reg [8:0] _5796;
    wire _5788;
    wire _5789;
    reg [8:0] _5790;
    wire _5782;
    wire _5783;
    reg [8:0] _5784;
    wire _5776;
    wire _5777;
    reg [8:0] _5778;
    wire _5770;
    wire _5771;
    reg [8:0] _5772;
    wire _5764;
    wire _5765;
    reg [8:0] _5766;
    wire _5758;
    wire _5759;
    reg [8:0] _5760;
    wire _5752;
    wire _5753;
    reg [8:0] _5754;
    wire _5746;
    wire _5747;
    reg [8:0] _5748;
    wire _5740;
    wire _5741;
    reg [8:0] _5742;
    wire _5734;
    wire _5735;
    reg [8:0] _5736;
    wire _5728;
    wire _5729;
    reg [8:0] _5730;
    wire _5722;
    wire _5723;
    reg [8:0] _5724;
    wire _5716;
    wire _5717;
    reg [8:0] _5718;
    wire _5710;
    wire _5711;
    reg [8:0] _5712;
    wire _5704;
    wire _5705;
    reg [8:0] _5706;
    wire _5698;
    wire _5699;
    reg [8:0] _5700;
    wire _5692;
    wire _5693;
    reg [8:0] _5694;
    wire _5686;
    wire _5687;
    reg [8:0] _5688;
    wire _5680;
    wire _5681;
    reg [8:0] _5682;
    wire _5674;
    wire _5675;
    reg [8:0] _5676;
    wire _5668;
    wire _5669;
    reg [8:0] _5670;
    wire _5662;
    wire _5663;
    reg [8:0] _5664;
    wire _5656;
    wire _5657;
    reg [8:0] _5658;
    wire _5650;
    wire _5651;
    reg [8:0] _5652;
    wire _5644;
    wire _5645;
    reg [8:0] _5646;
    wire _5638;
    wire _5639;
    reg [8:0] _5640;
    wire _5632;
    wire _5633;
    reg [8:0] _5634;
    wire _5626;
    wire _5627;
    reg [8:0] _5628;
    wire [4:0] _6599;
    wire [4:0] _6600;
    wire [4:0] _321;
    reg [4:0] _5618;
    wire _5620;
    wire _5621;
    wire [6:0] _6652;
    wire [7:0] _6653;
    wire [6:0] _6650;
    wire [7:0] _6651;
    wire _323;
    wire [7:0] _6654;
    wire [7:0] _6655;
    wire [7:0] _6656;
    wire [7:0] _6657;
    wire [7:0] _6658;
    wire [7:0] _3457;
    wire [7:0] _3456;
    wire [7:0] _3455;
    wire [7:0] _3454;
    wire [7:0] _3453;
    wire [7:0] _3452;
    wire [7:0] _3451;
    wire [7:0] _3450;
    wire [7:0] _3449;
    wire [7:0] _3448;
    wire [7:0] _3447;
    wire [7:0] _3446;
    wire [7:0] _3445;
    wire [7:0] _3444;
    wire [7:0] _3443;
    wire [7:0] _3442;
    wire [11:0] _2155;
    wire [11:0] _6601;
    wire [11:0] _6602;
    wire [11:0] _324;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2156;
    wire [11:0] _2149;
    wire [11:0] _6603;
    wire [11:0] _6604;
    wire [11:0] _325;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2150;
    wire [11:0] _6605;
    wire [11:0] _326;
    reg [11:0] f_tb_wa;
    wire [11:0] _2144;
    wire _2892;
    wire [11:0] _328;
    wire [12:0] _2885;
    wire _2886;
    wire _2887;
    wire _330;
    wire _6606;
    wire _331;
    reg _2920;
    wire _6607;
    wire _6608;
    wire _332;
    reg _3435;
    wire _2912;
    wire _2910;
    wire _2911;
    wire _2913;
    wire f_pkt_gh;
    wire _6611;
    wire _6613;
    wire _6615;
    wire _333;
    reg f_pkt_host_v;
    wire _6616;
    wire _334;
    wire _2888;
    wire _2889;
    wire _2890;
    wire _336;
    wire _2891;
    wire _2893;
    wire [11:0] _6617;
    wire [11:0] _337;
    reg [11:0] _2109;
    wire _2926;
    wire _2927;
    wire f_tb_rd;
    wire _6619;
    wire _6621;
    wire _6363;
    wire _6364;
    wire _6623;
    wire _6624;
    wire _338;
    reg f_tb_rv;
    wire _6636;
    wire _2875;
    wire _2876;
    wire _2872;
    wire _2873;
    wire _2874;
    wire _2877;
    wire f_tb_wr;
    wire _2871;
    wire _2879;
    wire [3:0] _2133;
    wire _2134;
    wire _2135;
    wire [3:0] _2130;
    wire _2131;
    wire _2132;
    wire [3:0] _2127;
    wire _2128;
    wire _2129;
    wire [3:0] _2124;
    wire _2125;
    wire _2126;
    wire [3:0] _2121;
    wire _2122;
    wire _2123;
    wire [3:0] _2118;
    wire _2119;
    wire _2120;
    wire [3:0] _2115;
    wire [3:0] _340;
    wire _2116;
    wire _2117;
    wire [10:0] _2137;
    wire [10:0] _2113;
    wire [2:0] _6627;
    wire [10:0] _6628;
    wire [10:0] _6625;
    wire [10:0] _6626;
    wire [10:0] _6629;
    wire [10:0] _6631;
    wire [1:0] _3152;
    wire _3154;
    wire f_tb_addr;
    wire [1:0] _3148;
    wire _3150;
    wire f_tb_home;
    wire _3156;
    wire _3157;
    wire _3158;
    wire _6353;
    wire [10:0] _6632;
    wire _3388;
    wire [10:0] _6634;
    wire [10:0] _341;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2138;
    wire [11:0] _2139;
    wire [7:0] _343;
    wire [11:0] _2111;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _2867;
    wire _2868;
    wire _2869;
    wire _345;
    wire _2865;
    wire _2860;
    wire _2861;
    wire _2862;
    wire _2863;
    wire _2864;
    wire _2866;
    wire _2870;
    wire f_tb_acc;
    wire _6638;
    wire _6640;
    wire _346;
    reg f_tb_wv;
    wire _2106;
    wire [11:0] _2145;
    wire [11:0] _2151;
    wire [11:0] _2157;
    wire [3:0] _6641;
    wire [3:0] _347;
    reg [3:0] _3441;
    reg [7:0] _3458;
    wire [7:0] _6645;
    wire [7:0] _348;
    reg [7:0] _6644;
    wire [7:0] _349;
    wire _6424;
    wire _6425;
    wire [7:0] _6427;
    wire [7:0] _6429;
    wire [7:0] _6430;
    wire [7:0] _6646;
    wire [7:0] _6647;
    wire [7:0] _6648;
    wire [7:0] _6649;
    wire [7:0] _6659;
    wire [7:0] _350;
    reg [7:0] g_byte;
    wire [7:0] _6667;
    wire [7:0] _6665;
    wire [7:0] _6668;
    wire [7:0] _351;
    reg [7:0] _6664;
    wire [7:0] _6773;
    wire [7:0] _6676;
    wire [7:0] _6674;
    wire [7:0] _6677;
    wire [7:0] _6678;
    wire [7:0] _352;
    reg [7:0] _6673;
    wire _5594;
    wire [7:0] _5596;
    wire _5592;
    wire [7:0] _5593;
    wire [7:0] _5597;
    wire [1:0] _5587;
    wire [7:0] _5589;
    wire [1:0] _5585;
    wire [7:0] _5586;
    wire [7:0] _5590;
    wire [2:0] _5580;
    wire [7:0] _5582;
    wire [2:0] _5578;
    wire [7:0] _5579;
    wire [7:0] _5583;
    wire [3:0] _5573;
    wire [7:0] _5575;
    wire [3:0] _5571;
    wire [7:0] _5572;
    wire [7:0] _5576;
    wire [4:0] _5566;
    wire [7:0] _5568;
    wire [4:0] _5564;
    wire [7:0] _5565;
    wire [7:0] _5569;
    wire [5:0] _5559;
    wire [7:0] _5561;
    wire [5:0] _5557;
    wire [7:0] _5558;
    wire [7:0] _5562;
    wire [6:0] _5552;
    wire [7:0] _5554;
    wire [6:0] _5550;
    wire [7:0] _5551;
    wire [7:0] _5555;
    reg _6693;
    wire _6682;
    wire _6684;
    wire _6680;
    wire _6686;
    wire _6687;
    wire _353;
    reg _6690;
    wire _6694;
    wire f_rx_msb;
    wire [7:0] _5548;
    wire [2:0] _5546;
    wire [2:0] _5547;
    reg [7:0] _5598;
    reg [7:0] _6722;
    wire [3:0] _6712;
    wire [3:0] _6711;
    wire [7:0] _6713;
    wire [1:0] _6709;
    wire [5:0] _6708;
    wire [7:0] _6710;
    wire _6706;
    wire [6:0] _6705;
    wire [7:0] _6707;
    reg [7:0] _6714;
    wire [3:0] _6702;
    wire [3:0] _6701;
    wire [7:0] _6703;
    wire [5:0] _6699;
    wire [1:0] _6698;
    wire [7:0] _6700;
    wire [6:0] _6696;
    reg [7:0] _6272;
    wire [3:0] _6255;
    wire [7:0] _6256;
    wire [5:0] _6251;
    wire [7:0] _6252;
    wire [6:0] _6247;
    wire [7:0] _6248;
    wire _356;
    wire [1:0] _6242;
    wire [3:0] _6243;
    wire [7:0] _6244;
    wire [7:0] _6245;
    wire _6241;
    wire [7:0] _6249;
    wire _6240;
    wire [7:0] _6253;
    wire _6239;
    wire [7:0] _6257;
    wire [7:0] _6273;
    wire _6695;
    wire [7:0] _6697;
    reg [7:0] _6704;
    reg [7:0] _6715;
    wire [7:0] _6716;
    wire [7:0] _357;
    reg [7:0] _6719;
    wire [7:0] _6723;
    wire [7:0] f_rx_sr;
    wire [7:0] _5599;
    reg [7:0] f_eng_d;
    wire _6675;
    wire _6763;
    wire _6669;
    wire _6670;
    wire _6761;
    reg [3:0] _6750;
    wire [3:0] _6739;
    wire [1:0] _6265;
    wire [4:0] _360;
    wire [2:0] _6262;
    wire [2:0] _6238;
    wire _6263;
    wire [1:0] _6266;
    wire [4:0] _6236;
    wire [4:0] _6235;
    wire [4:0] _6234;
    wire [4:0] _6233;
    wire [4:0] _6232;
    wire [4:0] _6231;
    wire [4:0] _6230;
    wire [39:0] _362;
    wire [4:0] _6229;
    reg [4:0] _6237;
    wire [1:0] _6258;
    wire _6260;
    wire _6261;
    wire [1:0] _6267;
    reg [4:0] _6736;
    wire [4:0] _6731;
    wire [4:0] _6737;
    wire _6738;
    wire [3:0] _6741;
    wire _6727;
    wire [3:0] _6729;
    wire _6725;
    wire [3:0] _6742;
    wire _6724;
    wire [3:0] _6743;
    wire [3:0] _6744;
    wire [3:0] _363;
    reg [3:0] _6747;
    wire [3:0] _6751;
    wire [3:0] f_rx_n;
    wire _3065;
    wire _3066;
    wire _3061;
    wire _3060;
    wire f_partial;
    wire _3063;
    wire _3067;
    wire _2857;
    wire _2849;
    wire _2850;
    wire _2858;
    wire f_tb_store;
    wire _3058;
    wire [1:0] f_a_rx_op;
    wire _3056;
    wire _3057;
    wire _3059;
    wire _3068;
    wire _3714;
    reg f_eng_push;
    wire _3723;
    wire _3720;
    wire _3721;
    wire _3719;
    wire _3722;
    wire _3724;
    wire _6764;
    wire _1112;
    wire _1113;
    wire _1114;
    wire _1115;
    reg _6758;
    wire _366;
    reg _6754;
    wire _367;
    wire _6755;
    wire _6759;
    wire _368;
    wire _6766;
    wire _369;
    reg f_eng_wait;
    wire [7:0] _6772;
    wire _6666;
    wire _6770;
    wire _3672;
    wire _3671;
    wire _3673;
    wire _3674;
    wire _3675;
    wire _3667;
    wire _3666;
    wire _3668;
    wire _3669;
    wire _3670;
    wire _3676;
    wire _3663;
    wire _3664;
    wire _3665;
    wire _3677;
    wire _6660;
    wire _6661;
    wire _6768;
    wire _6771;
    wire _370;
    reg _3662;
    wire _3680;
    wire _3679;
    wire _3681;
    wire [7:0] _6774;
    wire [7:0] _6775;
    wire [7:0] _371;
    wire [7:0] _372;
    wire [8:0] _5607;
    wire [7:0] _374;
    wire _376;
    wire [8:0] _5606;
    wire [8:0] _5608;
    reg [8:0] _5622;
    wire [4:0] _6780;
    wire _6777;
    wire _4187;
    wire _4188;
    wire _4189;
    wire _4190;
    wire _4180;
    wire _4181;
    wire _4182;
    wire _4183;
    wire _4191;
    wire _4164;
    wire _3025;
    wire _3023;
    wire _3026;
    wire _4163;
    wire _4165;
    wire _4166;
    wire _6776;
    wire _377;
    wire _6778;
    wire [4:0] _6781;
    wire [4:0] _378;
    reg [4:0] _5605;
    reg [8:0] _5809;
    wire [7:0] _6426;
    wire _6535;
    wire _6536;
    wire [7:0] _6537;
    wire [7:0] _6539;
    wire [6:0] _6788;
    wire [7:0] _6789;
    wire [6:0] _6786;
    wire [7:0] _6787;
    wire [7:0] _6790;
    wire [7:0] _6791;
    wire [7:0] _6792;
    wire [7:0] _6793;
    wire [7:0] _6794;
    wire [7:0] _6782;
    wire [7:0] _6783;
    wire [7:0] _6784;
    wire [7:0] _6785;
    wire [7:0] _6795;
    wire [7:0] _379;
    reg [7:0] g_byte_0;
    wire [7:0] _6540;
    wire _6541;
    wire [7:0] _6549;
    wire _381;
    wire [7:0] _6550;
    wire _6551;
    reg _6559;
    wire _383;
    wire [31:0] _385;
    wire [30:0] _6831;
    wire [31:0] _6833;
    wire _6824;
    wire _6825;
    wire [31:0] _6827;
    wire [30:0] _6821;
    wire [31:0] _6823;
    wire [31:0] _6828;
    wire [5:0] _6817;
    wire _6818;
    wire _6819;
    wire [9:0] _6812;
    wire _6814;
    wire _6815;
    wire _6811;
    wire _6816;
    wire _6820;
    wire [31:0] _6829;
    wire [31:0] _6830;
    wire [31:0] _6834;
    wire [31:0] _6835;
    wire [31:0] _6836;
    wire [31:0] _387;
    wire _6802;
    wire _6803;
    wire [31:0] _6805;
    wire [30:0] _6799;
    wire [31:0] _6801;
    wire [31:0] _6806;
    wire [30:0] _6796;
    wire [31:0] _6798;
    wire [31:0] _6807;
    wire [31:0] _6808;
    wire [31:0] _6809;
    wire [31:0] _6810;
    wire [31:0] _6837;
    wire [31:0] _6838;
    wire [31:0] _6840;
    wire [31:0] _388;
    reg [31:0] g_crc_0;
    wire _6087;
    wire _6088;
    wire _6560;
    wire _6561;
    wire _7106;
    wire _7104;
    wire _7105;
    wire _7107;
    wire [2:0] _7111;
    wire _7102;
    wire [2:0] _7116;
    wire [2:0] _7117;
    wire _2717;
    wire _2716;
    wire _2715;
    wire _2714;
    wire _2713;
    wire _2712;
    wire _2711;
    wire _2710;
    wire [2:0] _390;
    reg f_samp1;
    wire _2707;
    wire _2708;
    reg _2704;
    wire _2705;
    wire _2697;
    wire _2696;
    wire _2695;
    wire _2694;
    wire _2693;
    wire _2692;
    wire _2691;
    wire _2690;
    wire [2:0] _392;
    reg _2698;
    reg _2701;
    wire _2706;
    wire _394;
    wire _2709;
    wire _2719;
    wire _2801;
    wire _2798;
    wire _2797;
    wire _2799;
    wire _2802;
    wire _2803;
    wire _2796;
    wire _2804;
    wire _2805;
    wire _2794;
    wire _7099;
    wire _2089;
    wire _2090;
    wire [12:0] _2084;
    wire [11:0] _396;
    wire [12:0] _2083;
    wire [12:0] f_pkt_addr1;
    wire _2086;
    wire _2087;
    wire [11:0] _398;
    wire [11:0] _6858;
    wire [11:0] _6859;
    wire [11:0] _6856;
    wire _6854;
    wire [11:0] _6857;
    wire _2093;
    wire _2097;
    wire f_pkt_wr1;
    wire _6842;
    wire _6844;
    wire _6846;
    wire _399;
    reg f_pkt_wv1;
    wire _2835;
    wire _2837;
    wire _2833;
    wire _2827;
    wire [2:0] _2821;
    wire _2816;
    wire g_tx_bit_0;
    wire _2817;
    wire _2818;
    wire _2819;
    wire [2:0] _2822;
    wire _2824;
    wire _2825;
    wire _2787;
    wire _2786;
    wire _2788;
    wire _2826;
    wire _2828;
    reg _2831;
    wire _2773;
    wire _2774;
    wire _2764;
    wire g_rx_push;
    wire _2775;
    reg g_push_r;
    wire _2832;
    wire f_pkt_push1;
    wire _2838;
    wire f_pkt_acc1;
    wire [11:0] _6860;
    wire [11:0] _6862;
    wire [11:0] _400;
    reg [11:0] _2081;
    wire _2082;
    wire _2088;
    wire _2091;
    wire _2077;
    wire _2072;
    wire _2067;
    wire _6888;
    wire _6890;
    wire _401;
    reg _2061;
    wire _2057;
    wire _2058;
    wire _2062;
    wire _2068;
    wire _2073;
    wire _2078;
    wire f_pkt_tx_req1;
    wire _2098;
    wire _2054;
    wire _2055;
    wire _2056;
    wire f_pkt_g1;
    wire _6891;
    wire _6893;
    wire _6895;
    wire _402;
    reg _2076;
    wire _7092;
    wire _403;
    wire _3231;
    wire _3225;
    wire _3224;
    wire _3226;
    wire _3227;
    wire _3228;
    wire _3229;
    wire _3230;
    wire _3222;
    wire _3223;
    wire _3232;
    wire _4185;
    wire [2:0] _6903;
    wire [5:0] _2755;
    wire _2756;
    wire _2757;
    wire [9:0] _2751;
    wire _2753;
    wire _2754;
    wire _2758;
    wire _2759;
    wire [2:0] _6904;
    wire [2:0] _6905;
    wire [2:0] _6906;
    wire [2:0] _6907;
    wire [2:0] _6897;
    wire [2:0] _6898;
    wire [2:0] _6899;
    wire [2:0] _6900;
    wire [2:0] _6901;
    wire [2:0] _6908;
    wire [2:0] _6910;
    wire [2:0] _404;
    reg [2:0] g_bitpos;
    wire _3219;
    wire [7:0] _6926;
    wire [7:0] _6927;
    wire [7:0] _405;
    reg [7:0] g_lim;
    wire [15:0] _2747;
    wire [15:0] _407;
    wire [3:0] _6918;
    wire [3:0] _409;
    wire _6919;
    wire [3:0] _6920;
    wire [7:0] _6922;
    wire [5:0] _411;
    wire [7:0] _6916;
    wire [7:0] _6923;
    wire [15:0] _6924;
    wire _6925;
    wire _6948;
    wire [5:0] _413;
    wire [5:0] _6934;
    wire _6935;
    wire [9:0] _6930;
    wire _6932;
    wire _6928;
    wire _415;
    wire _6929;
    wire _6933;
    wire _6936;
    wire _6938;
    wire _6939;
    wire _6940;
    wire _6941;
    wire _6942;
    wire _6944;
    wire _6946;
    wire _416;
    reg g_len_cap;
    wire _6949;
    wire _6951;
    wire _417;
    reg g_len_known;
    wire [15:0] _2748;
    wire [15:0] _7081;
    wire _2735;
    wire _2731;
    wire _2736;
    wire _2750;
    wire [15:0] _7082;
    wire [15:0] _7083;
    wire [15:0] _7084;
    wire [15:0] _7075;
    wire [15:0] _7076;
    wire [15:0] _7077;
    wire [5:0] _419;
    wire [5:0] _7066;
    wire _6081;
    wire _421;
    wire _7050;
    wire [15:0] _423;
    wire [15:0] _425;
    wire _6953;
    wire _6954;
    wire _6955;
    wire _6957;
    wire _426;
    reg g_prev;
    wire _3595;
    wire _6959;
    wire _6960;
    wire _427;
    reg _3591;
    wire _3587;
    wire _2638;
    wire [17:0] _2633;
    wire [18:0] _2629;
    wire [18:0] _2627;
    reg [18:0] _2630;
    wire _2631;
    wire _2632;
    wire [18:0] _2634;
    wire [17:0] _2625;
    wire _2623;
    wire _2624;
    wire [18:0] _2626;
    wire _2635;
    wire [17:0] _2620;
    wire _2615;
    wire _2614;
    wire _2616;
    wire [16:0] _2610;
    wire _2603;
    wire [1:0] _2604;
    wire [3:0] _2605;
    wire [7:0] _2606;
    wire [15:0] _2607;
    wire [16:0] _2608;
    wire [16:0] _2601;
    wire [16:0] _2609;
    wire _2594;
    wire _7029;
    wire _7026;
    wire _7027;
    wire _7028;
    wire _2661;
    wire _2662;
    wire [15:0] _2600;
    wire [15:0] _7011;
    wire [15:0] _7012;
    wire [15:0] _7013;
    wire [15:0] _7015;
    wire [15:0] _7016;
    wire [15:0] _7018;
    wire _6994;
    wire [16:0] _6986;
    reg [16:0] _6989;
    wire [16:0] _6981;
    wire [16:0] _6980;
    wire [16:0] _6982;
    reg [16:0] _6985;
    wire [7:0] _429;
    wire [8:0] _6998;
    wire [7:0] _7000;
    wire [7:0] _7001;
    wire [7:0] _7002;
    wire [7:0] _7004;
    wire [7:0] _430;
    reg [7:0] _6969;
    wire [8:0] _6997;
    wire [8:0] _6999;
    wire _7005;
    wire _7006;
    wire _7007;
    wire _7009;
    wire _431;
    reg g_extra;
    wire [16:0] _6990;
    wire [16:0] _6976;
    wire _6991;
    wire _2664;
    wire _2665;
    wire _6974;
    wire _2658;
    wire _2657;
    wire _2659;
    wire _6973;
    wire _6975;
    wire _6992;
    wire _2558;
    wire _2559;
    wire _2560;
    wire _6995;
    wire _6971;
    wire _6970;
    wire _6972;
    wire _6996;
    wire [15:0] _7020;
    wire _6965;
    wire _6962;
    wire _6961;
    wire _6963;
    wire _6964;
    wire _6966;
    wire [15:0] _7021;
    wire [15:0] _7023;
    wire [15:0] _432;
    reg [15:0] g_ph;
    wire _2660;
    wire _2588;
    wire _2587;
    wire _2586;
    wire _2585;
    wire _2584;
    wire _2583;
    wire _2582;
    wire _2581;
    reg _2589;
    reg _2592;
    wire _2593;
    wire _2612;
    wire _2613;
    wire _2663;
    wire [17:0] _2654;
    wire _2652;
    wire _2653;
    wire [18:0] _2655;
    wire [17:0] _2650;
    wire [14:0] _2641;
    wire [15:0] _2642;
    reg [15:0] _2645;
    wire [18:0] _2647;
    wire _2648;
    wire _2649;
    wire [18:0] _2651;
    wire _2656;
    wire _7024;
    wire _7025;
    wire _7030;
    wire _7031;
    wire _7033;
    wire _433;
    reg g_hoff;
    wire _2595;
    wire [16:0] _2611;
    wire [18:0] _2617;
    wire _2618;
    wire _2619;
    wire [18:0] _2621;
    wire [17:0] _2576;
    wire [18:0] _2569;
    wire [15:0] _435;
    wire [14:0] _2565;
    wire [18:0] _2567;
    wire [18:0] _2570;
    reg [18:0] _2573;
    wire _2574;
    wire _2575;
    wire [18:0] _2577;
    wire _2622;
    wire _2636;
    wire _1196;
    wire _2562;
    wire _2561;
    wire _2563;
    wire _2637;
    wire _2639;
    wire _6958;
    wire _7035;
    wire _7037;
    wire _7039;
    wire _436;
    reg _3585;
    wire _3581;
    wire _3582;
    wire _3586;
    wire _3588;
    wire _3592;
    wire _3580;
    wire _3596;
    wire [15:0] _7040;
    wire [15:0] _7041;
    wire [15:0] _7042;
    wire [15:0] _7044;
    wire [15:0] _437;
    reg [15:0] g_sr;
    wire [14:0] _6049;
    wire [15:0] _6050;
    wire [15:0] _6051;
    wire [15:0] _6052;
    wire _6054;
    wire _439;
    wire _6044;
    wire _6045;
    wire _6055;
    wire _7046;
    wire _7047;
    wire _7048;
    wire _7049;
    wire _7051;
    wire _440;
    reg g_hunt;
    wire _6079;
    wire _6078;
    wire _6080;
    wire _6082;
    wire _6083;
    wire [5:0] _7067;
    wire _2730;
    wire [5:0] _7068;
    wire [5:0] _7069;
    wire [5:0] _7060;
    wire [5:0] _7061;
    wire [5:0] _7062;
    wire [5:0] _7063;
    wire [5:0] _7064;
    wire [5:0] _7070;
    wire [5:0] _7071;
    wire [5:0] _7073;
    wire [5:0] _441;
    reg [5:0] g_left;
    wire _2812;
    wire _2813;
    wire _2807;
    wire _2814;
    wire [15:0] _7078;
    wire [15:0] _7079;
    wire [15:0] _7085;
    wire [15:0] _7087;
    wire [15:0] _442;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3216;
    wire _3217;
    wire _3220;
    wire _4184;
    wire _4186;
    wire _7088;
    wire _7089;
    wire _7090;
    wire _7094;
    wire _6852;
    wire _6847;
    wire _6848;
    wire _6849;
    wire _6850;
    wire _6853;
    wire _7096;
    wire _6878;
    wire _6879;
    wire _6880;
    wire _6881;
    wire _6882;
    wire _6883;
    wire _6884;
    wire _6875;
    wire _6870;
    wire _6871;
    wire _6872;
    wire _6873;
    wire _6876;
    wire _6877;
    wire _6885;
    wire _6868;
    wire _6863;
    wire _6864;
    wire _6865;
    wire _6866;
    wire _6869;
    wire _6886;
    wire _7098;
    wire _443;
    reg _2071;
    wire _7100;
    wire _444;
    wire _2789;
    wire _446;
    wire _2790;
    wire _2064;
    wire _2791;
    wire _2792;
    wire _2793;
    wire _2795;
    wire _2806;
    wire [2:0] _7118;
    wire [2:0] _7136;
    wire [2:0] _7138;
    wire [2:0] _447;
    reg [2:0] g_run;
    wire _2728;
    wire [1:0] _449;
    wire _2723;
    wire _2724;
    wire _2729;
    wire _3605;
    wire _7151;
    wire _7140;
    wire _7152;
    wire _7154;
    wire _450;
    reg g_slip;
    wire [1:0] _452;
    wire _2550;
    wire _2547;
    reg _2544;
    wire _2537;
    wire _2536;
    wire _2535;
    wire _2534;
    wire _2533;
    wire _2532;
    wire _2531;
    wire _2530;
    wire [2:0] _454;
    reg _2538;
    reg _2541;
    wire _2545;
    wire _2546;
    wire _2548;
    wire _2551;
    wire _2552;
    wire _2556;
    wire _2557;
    wire _2689;
    wire _2528;
    wire _2529;
    wire _2720;
    wire _2527;
    wire _2721;
    wire [1:0] _7218;
    wire _2784;
    wire _2779;
    wire _2780;
    wire _2781;
    wire _2782;
    wire _2785;
    wire [1:0] _7220;
    wire _7057;
    wire _7052;
    wire _7053;
    wire _7054;
    wire _7055;
    wire _7058;
    wire [1:0] _7227;
    wire _2771;
    wire _2766;
    wire _2767;
    wire _2768;
    wire _2769;
    wire _2772;
    wire [1:0] _7234;
    wire _3549;
    wire _3550;
    wire _3551;
    wire _3552;
    wire _3553;
    wire _3554;
    wire _3555;
    wire _3546;
    wire _3541;
    wire _3542;
    wire _3543;
    wire _3544;
    wire _3547;
    wire _3548;
    wire _3556;
    wire [1:0] _7236;
    wire [1:0] _455;
    reg [1:0] g_mode;
    wire _2066;
    wire _457;
    wire _5272;
    wire _459;
    wire _5270;
    wire _5271;
    wire _5273;
    wire _5275;
    wire _5279;
    wire _5280;
    wire f_strobe1;
    wire _5303;
    wire _5296;
    wire _7237;
    wire _5289;
    wire _5290;
    wire _5291;
    wire _7239;
    wire _460;
    reg g_ck_slot_0;
    wire _5294;
    wire _462;
    wire _5292;
    wire _5293;
    wire _5295;
    wire _5297;
    wire _5301;
    wire _5302;
    wire f_strobe0;
    wire _7240;
    wire _463;
    wire [6:0] _7294;
    wire [7:0] _7295;
    wire _465;
    wire _467;
    wire _7288;
    wire _7283;
    wire _7284;
    wire _7285;
    wire _7286;
    wire _7289;
    wire _7290;
    wire _7291;
    wire _7279;
    wire _7274;
    wire _7275;
    wire _7276;
    wire _7277;
    wire _7280;
    wire _7281;
    wire _7282;
    wire _7292;
    wire _7265;
    wire _7266;
    wire _7267;
    wire _7268;
    wire _7269;
    wire _7270;
    wire _7271;
    wire _7262;
    wire _7257;
    wire _7258;
    wire _7259;
    wire _7260;
    wire _7263;
    wire _7264;
    wire _7272;
    wire _7249;
    wire _7250;
    wire _7251;
    wire _7252;
    wire _7253;
    wire _7254;
    wire _7255;
    wire _7246;
    wire _7241;
    wire _7242;
    wire _7243;
    wire _7244;
    wire _7247;
    wire _7248;
    wire _7256;
    wire _7273;
    wire _7293;
    wire _468;
    wire [7:0] _7297;
    wire [7:0] _469;
    reg [7:0] f_strobes;
    wire _2390;
    wire [2:0] _471;
    reg f_samp0;
    wire _2384;
    wire _2385;
    reg _2381;
    wire _2382;
    wire _2374;
    wire _2373;
    wire _2372;
    wire _2371;
    wire _2370;
    wire _2369;
    wire _2368;
    wire _2367;
    wire [2:0] _473;
    reg _2375;
    reg _2378;
    wire _2383;
    wire _475;
    wire _2386;
    wire _2399;
    wire _2481;
    wire _2478;
    wire _2477;
    wire _2479;
    wire _2482;
    wire _2483;
    wire _2476;
    wire _2484;
    wire _2485;
    wire _2474;
    wire _7564;
    wire [6:0] _2038;
    wire _7301;
    wire [6:0] _477;
    wire _7299;
    wire _7302;
    wire [6:0] _7304;
    wire [6:0] _7305;
    wire [6:0] _478;
    reg [6:0] _2040;
    wire [12:0] _2042;
    wire _2043;
    wire _2044;
    wire [12:0] _2033;
    wire [11:0] _480;
    wire [12:0] _2032;
    wire [12:0] f_pkt_addr0;
    wire _2035;
    wire _2036;
    wire [11:0] _482;
    wire [11:0] _7324;
    wire [11:0] _7321;
    wire _7319;
    wire [11:0] _7322;
    wire _2047;
    wire _2051;
    wire f_pkt_wr0;
    wire _7307;
    wire _7309;
    wire _484;
    wire f_spec_we;
    wire _7311;
    wire _485;
    reg f_pkt_wv0;
    wire _2515;
    wire _2517;
    wire _2513;
    wire f_pkt_push0;
    wire _2518;
    wire f_pkt_acc0;
    wire [11:0] _7325;
    wire [11:0] _7327;
    wire [11:0] _486;
    reg [11:0] _2030;
    wire _2031;
    wire _2037;
    wire _2045;
    wire _2026;
    wire _2021;
    wire _2016;
    wire _7353;
    wire _7355;
    wire _487;
    reg _2010;
    wire _2006;
    wire _2007;
    wire _2011;
    wire _2017;
    wire _2022;
    wire _2027;
    wire f_pkt_tx_req0;
    wire _2052;
    wire _1998;
    wire _489;
    wire _1997;
    wire f_store_we;
    wire _2001;
    wire f_fetch_rd;
    wire _2003;
    wire _2004;
    wire _2005;
    wire f_pkt_g0;
    wire _7356;
    wire _7358;
    wire _7360;
    wire _490;
    reg _2025;
    wire _7557;
    wire _491;
    wire _3183;
    wire _3177;
    wire _3176;
    wire _3178;
    wire _3179;
    wire _3180;
    wire _3181;
    wire _3182;
    wire _3174;
    wire _3175;
    wire _3184;
    wire _4178;
    wire [2:0] _7368;
    wire [2:0] _7369;
    wire [2:0] _7370;
    wire [2:0] _7371;
    wire [2:0] _7372;
    wire [2:0] _7362;
    wire [2:0] _7363;
    wire [2:0] _7364;
    wire [2:0] _7365;
    wire [2:0] _7366;
    wire [2:0] _7373;
    wire [2:0] _7375;
    wire [2:0] _492;
    reg [2:0] g_bitpos_0;
    wire _3171;
    wire [7:0] _7391;
    wire [7:0] _7392;
    wire [7:0] _493;
    reg [7:0] g_lim_0;
    wire [15:0] _2427;
    wire [15:0] _495;
    wire [3:0] _7383;
    wire [3:0] _497;
    wire _7384;
    wire [3:0] _7385;
    wire [7:0] _7387;
    wire [5:0] _499;
    wire [7:0] _7381;
    wire [7:0] _7388;
    wire [15:0] _7389;
    wire _7390;
    wire _7413;
    wire [5:0] _501;
    wire [5:0] _7399;
    wire _7400;
    wire [9:0] _7395;
    wire _7397;
    wire _7393;
    wire _503;
    wire _7394;
    wire _7398;
    wire _7401;
    wire _7403;
    wire _7404;
    wire _7405;
    wire _7406;
    wire _7407;
    wire _7409;
    wire _7411;
    wire _504;
    reg g_len_cap_0;
    wire _7414;
    wire _7416;
    wire _505;
    reg g_len_known_0;
    wire [15:0] _2428;
    wire [15:0] _7546;
    wire [15:0] _7547;
    wire [15:0] _7548;
    wire [15:0] _7549;
    wire [15:0] _7540;
    wire [15:0] _7541;
    wire [15:0] _7542;
    wire [5:0] _507;
    wire [5:0] _7531;
    wire _6163;
    wire _509;
    wire _7515;
    wire [15:0] _511;
    wire [15:0] _513;
    wire _7418;
    wire _7419;
    wire _7420;
    wire _7422;
    wire _514;
    reg g_prev_0;
    wire _3523;
    wire _7424;
    wire _7425;
    wire _515;
    reg _3519;
    wire _3515;
    wire _2315;
    wire [17:0] _2310;
    wire [18:0] _2304;
    reg [18:0] _2307;
    wire _2308;
    wire _2309;
    wire [18:0] _2311;
    wire [17:0] _2302;
    wire _2300;
    wire _2301;
    wire [18:0] _2303;
    wire _2312;
    wire [17:0] _2297;
    wire _2292;
    wire _2291;
    wire _2293;
    wire [16:0] _2287;
    wire _2280;
    wire [1:0] _2281;
    wire [3:0] _2282;
    wire [7:0] _2283;
    wire [15:0] _2284;
    wire [16:0] _2285;
    wire [16:0] _2278;
    wire [16:0] _2286;
    wire _2271;
    wire _7494;
    wire _7491;
    wire _7492;
    wire _7493;
    wire _2338;
    wire _2339;
    wire [15:0] _2277;
    wire [15:0] _7476;
    wire [15:0] _7477;
    wire [15:0] _7478;
    wire [15:0] _7480;
    wire [15:0] _7481;
    wire [15:0] _7483;
    wire _7459;
    wire [16:0] _7451;
    reg [16:0] _7454;
    wire [16:0] _7445;
    wire [16:0] _7447;
    reg [16:0] _7450;
    wire [7:0] _517;
    wire [8:0] _7463;
    wire [7:0] _7465;
    wire [7:0] _7466;
    wire [7:0] _7467;
    wire [7:0] _7469;
    wire [7:0] _518;
    reg [7:0] _7434;
    wire [8:0] _7462;
    wire [8:0] _7464;
    wire _7470;
    wire _7471;
    wire _7472;
    wire _7474;
    wire _519;
    reg g_extra_0;
    wire [16:0] _7455;
    wire [16:0] _7441;
    wire _7456;
    wire _2341;
    wire _2342;
    wire _7439;
    wire _2335;
    wire _2334;
    wire _2336;
    wire _7438;
    wire _7440;
    wire _7457;
    wire _2232;
    wire _2233;
    wire _2234;
    wire _7460;
    wire _7436;
    wire _7435;
    wire _7437;
    wire _7461;
    wire [15:0] _7485;
    wire _7430;
    wire _7427;
    wire _7426;
    wire _7428;
    wire _7429;
    wire _7431;
    wire [15:0] _7486;
    wire [15:0] _7488;
    wire [15:0] _520;
    reg [15:0] g_ph_0;
    wire _2337;
    wire _2265;
    wire _2264;
    wire _2263;
    wire _2262;
    wire _2261;
    wire _2260;
    wire _2259;
    wire [7:0] _522;
    reg [7:0] _2257;
    wire _2258;
    reg _2266;
    reg _2269;
    wire _2270;
    wire _2289;
    wire _2290;
    wire _2340;
    wire [17:0] _2331;
    wire _2329;
    wire _2330;
    wire [18:0] _2332;
    wire [17:0] _2327;
    wire [14:0] _2318;
    wire [15:0] _2319;
    reg [15:0] _2322;
    wire [18:0] _2324;
    wire _2325;
    wire _2326;
    wire [18:0] _2328;
    wire _2333;
    wire _7489;
    wire _7490;
    wire _7495;
    wire _7496;
    wire _7498;
    wire _523;
    reg g_hoff_0;
    wire _2272;
    wire [16:0] _2288;
    wire [18:0] _2294;
    wire _2295;
    wire _2296;
    wire [18:0] _2298;
    wire [17:0] _2250;
    wire [18:0] _2243;
    wire [15:0] _525;
    wire [14:0] _2239;
    wire [18:0] _2241;
    wire [18:0] _2244;
    reg [18:0] _2247;
    wire _2248;
    wire _2249;
    wire [18:0] _2251;
    wire _2299;
    wire _2313;
    wire _1162;
    wire _2236;
    wire _2235;
    wire _2237;
    wire _2314;
    wire _2316;
    wire _7423;
    wire _7500;
    wire _7502;
    wire _7504;
    wire _526;
    reg _3513;
    wire _3509;
    wire _3510;
    wire _3514;
    wire _3516;
    wire _3520;
    wire _3508;
    wire _3524;
    wire [15:0] _7505;
    wire [15:0] _7506;
    wire [15:0] _7507;
    wire [15:0] _7509;
    wire [15:0] _527;
    reg [15:0] g_sr_0;
    wire [14:0] _6141;
    wire [15:0] _6142;
    wire [15:0] _6143;
    wire [15:0] _6144;
    wire _6146;
    wire _529;
    wire _6136;
    wire _6137;
    wire _6147;
    wire _7511;
    wire _7512;
    wire _7513;
    wire _7514;
    wire _7516;
    wire _530;
    reg g_hunt_0;
    wire _6161;
    wire _6160;
    wire _6162;
    wire _6164;
    wire _6165;
    wire [5:0] _7532;
    wire _2410;
    wire [5:0] _7533;
    wire [5:0] _7534;
    wire [5:0] _7525;
    wire [5:0] _7526;
    wire [5:0] _7527;
    wire [5:0] _7528;
    wire [5:0] _7529;
    wire [5:0] _7535;
    wire [5:0] _7536;
    wire [5:0] _7538;
    wire [5:0] _531;
    reg [5:0] g_left_0;
    wire _2492;
    wire _2493;
    wire _2487;
    wire _2494;
    wire [15:0] _7543;
    wire [15:0] _7544;
    wire [15:0] _7550;
    wire [15:0] _7552;
    wire [15:0] _532;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3168;
    wire _3169;
    wire _3172;
    wire _4177;
    wire _4179;
    wire _7553;
    wire _7554;
    wire _7555;
    wire _7559;
    wire _7317;
    wire _7312;
    wire _7313;
    wire _7314;
    wire _7315;
    wire _7318;
    wire _7561;
    wire _7343;
    wire _7344;
    wire _7345;
    wire _7346;
    wire _7347;
    wire _7348;
    wire _7349;
    wire _7340;
    wire _7335;
    wire _7336;
    wire _7337;
    wire _7338;
    wire _7341;
    wire _7342;
    wire _7350;
    wire _7333;
    wire _7328;
    wire _7329;
    wire _7330;
    wire _7331;
    wire _7334;
    wire _7351;
    wire _7563;
    wire _533;
    reg _2020;
    wire _7565;
    wire _534;
    wire _2469;
    wire _536;
    wire _2470;
    wire _2013;
    wire _2471;
    wire _2472;
    wire _2473;
    wire _2475;
    wire _2486;
    wire [2:0] _7583;
    wire [2:0] _7601;
    wire [2:0] _7603;
    wire [2:0] _537;
    reg [2:0] g_run_0;
    wire _2408;
    wire [1:0] _539;
    wire _2403;
    wire _2404;
    wire _2409;
    wire _3533;
    wire _7616;
    wire _7605;
    wire _7617;
    wire _7619;
    wire _540;
    reg g_slip_0;
    wire _2224;
    wire _2221;
    reg _2218;
    wire _2211;
    wire _2210;
    wire _2209;
    wire _2208;
    wire _2207;
    wire _2206;
    wire _2205;
    wire _2204;
    wire [2:0] _542;
    reg _2212;
    reg _2215;
    wire _2219;
    wire _2220;
    wire _2222;
    wire _2225;
    wire _2226;
    wire _2230;
    wire _2231;
    wire _2366;
    wire _544;
    wire _2202;
    wire _2203;
    wire _2400;
    wire [1:0] _546;
    wire _3491;
    wire _3492;
    wire _548;
    wire _3488;
    wire _550;
    wire _552;
    wire _3485;
    wire _3486;
    wire _3487;
    wire _3489;
    wire _3493;
    wire _3494;
    wire _3499;
    wire [1:0] _7633;
    wire [1:0] _7687;
    wire _2464;
    wire _2459;
    wire _2460;
    wire _2461;
    wire _2462;
    wire _2465;
    wire [1:0] _7689;
    wire _7522;
    wire _7517;
    wire _7518;
    wire _7519;
    wire _7520;
    wire _7523;
    wire [1:0] _7696;
    wire _2451;
    wire _2446;
    wire _2447;
    wire _2448;
    wire _2449;
    wire _2452;
    wire [1:0] _7703;
    wire _3477;
    wire _3478;
    wire _3479;
    wire _3480;
    wire _3481;
    wire _554;
    wire _3482;
    wire _3483;
    wire [2:0] _2971;
    wire [2:0] _2970;
    wire [2:0] _2969;
    wire [2:0] _2968;
    reg [2:0] f_w_tx_pin;
    wire _7620;
    wire _7621;
    wire [2:0] _7623;
    wire [2:0] f_lane_cmd;
    wire _3465;
    wire _3460;
    wire _3461;
    wire _3462;
    wire _3463;
    wire _3466;
    wire _3472;
    wire _3484;
    wire [1:0] _7705;
    wire [1:0] _556;
    reg [1:0] g_mode_0;
    wire _2015;
    wire _2201;
    wire _2401;
    wire _2411;
    wire _2416;
    wire _2430;
    wire _2439;
    wire g_rx_push_0;
    wire _2455;
    reg g_push_r_0;
    wire _2512;
    wire _3618;
    wire _3630;
    wire _6345;
    wire _558;
    wire _6346;
    wire _559;
    wire _5613;
    wire _5615;
    wire _7706;
    wire [5:0] _7712;
    reg [5:0] _7715;
    wire [5:0] _560;
    wire f_tx_empty;
    reg _1107;
    reg [1:0] _7718;
    wire [1:0] _561;
    wire _7723;
    wire [1:0] _563;
    wire [1:0] _565;
    wire [1:0] _7719;
    wire [1:0] _7720;
    wire [1:0] _566;
    reg [1:0] _7724;
    wire [1:0] _567;
    wire [1:0] _7725;
    wire [1:0] _568;
    wire _1102;
    wire _1103;
    wire _1108;
    wire [5:0] _570;
    wire _1093;
    wire _1098;
    wire _1099;
    wire _1100;
    wire _1109;
    wire _7733;
    wire _3041;
    wire _3039;
    wire _3042;
    wire [2:0] _2847;
    wire [2:0] _2846;
    wire [2:0] _2845;
    wire [2:0] _2844;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _3034;
    wire _3036;
    wire _2964;
    wire _2963;
    wire _2962;
    wire _2961;
    reg _2965;
    wire _3032;
    wire [1:0] _2854;
    wire [1:0] _2853;
    wire [1:0] _2852;
    wire [1:0] _2851;
    reg [1:0] f_w_rx_op;
    wire _3030;
    wire _572;
    wire _3028;
    wire _3031;
    wire _3033;
    wire _3037;
    wire f_tb_load;
    wire _7732;
    wire _7734;
    wire _7736;
    wire _7729;
    wire [1:0] _3020;
    wire [1:0] _3018;
    wire [1:0] _3017;
    wire [1:0] _3016;
    wire [1:0] _3015;
    reg [1:0] _3019;
    wire [1:0] f_a_tx_op;
    wire _7727;
    wire _7730;
    wire _7731;
    wire _7737;
    wire _573;
    reg _7740;
    wire _7744;
    wire f_tx_last;
    wire _1458;
    wire _1457;
    wire _1459;
    wire _1460;
    wire _1461;
    wire [3:0] _1455;
    reg _1462;
    wire _1463;
    wire [15:0] _1450;
    wire _1452;
    reg [16:0] _1445;
    wire [15:0] _1436;
    wire [15:0] _1435;
    wire _1433;
    wire _1434;
    wire [15:0] _1437;
    wire [16:0] _1438;
    wire [16:0] _1439;
    reg [16:0] _1442;
    wire [16:0] _1446;
    wire _1447;
    wire _1448;
    wire [15:0] _1428;
    wire _1430;
    reg [16:0] _1424;
    wire [16:0] _1417;
    wire [15:0] _1369;
    wire [15:0] _1368;
    wire _1366;
    wire _1367;
    wire [15:0] _1370;
    wire [16:0] _1371;
    wire [16:0] _1418;
    reg [16:0] _1421;
    wire [16:0] _1425;
    wire gnd;
    wire [16:0] _1364;
    wire _1426;
    wire _1427;
    wire _1431;
    wire _1449;
    reg [15:0] _7780;
    wire [15:0] _7771;
    wire _7764;
    wire [15:0] _7765;
    wire [15:0] _7761;
    wire _7757;
    wire _7758;
    wire _7759;
    wire [15:0] _7762;
    wire _7754;
    wire _7755;
    wire [15:0] _7766;
    wire _7752;
    wire _7753;
    wire [15:0] _7772;
    wire [15:0] _7774;
    wire [15:0] _575;
    reg [15:0] _7777;
    wire [15:0] _7781;
    wire [15:0] _576;
    reg [15:0] _7953;
    reg [2:0] _1737;
    wire _1723;
    wire [2:0] _1725;
    wire _1720;
    wire [2:0] _1722;
    wire _1726;
    wire [2:0] _1727;
    wire _1715;
    wire [2:0] _1717;
    wire _1712;
    wire [2:0] _1714;
    wire _1718;
    wire [2:0] _1719;
    wire _1728;
    wire [2:0] _1729;
    wire _1705;
    wire [2:0] _1707;
    wire _1702;
    wire [2:0] _1704;
    wire _1708;
    wire [2:0] _1709;
    wire _1697;
    wire [2:0] _1699;
    wire [7:0] _1692;
    wire [7:0] _1691;
    wire _1689;
    wire _1690;
    wire [7:0] _1693;
    wire _1694;
    wire [2:0] _1696;
    wire _1700;
    wire [2:0] _1701;
    wire _1710;
    wire [2:0] _1711;
    wire _1730;
    wire [2:0] _1731;
    reg [2:0] _1734;
    wire [2:0] f_adjage3;
    reg [2:0] _1644;
    wire _1576;
    wire [2:0] _1578;
    wire _1573;
    wire [2:0] _1575;
    wire _1579;
    wire [2:0] _1580;
    wire _1568;
    wire [2:0] _1570;
    wire _1565;
    wire [2:0] _1567;
    wire _1571;
    wire [2:0] _1572;
    wire _1581;
    wire [2:0] _1582;
    wire _1558;
    wire [2:0] _1560;
    wire _1555;
    wire [2:0] _1557;
    wire _1561;
    wire [2:0] _1562;
    wire _1550;
    wire [2:0] _1552;
    wire [7:0] _1545;
    reg [127:0] _7789;
    wire _7784;
    wire [127:0] _7785;
    wire _7782;
    wire [127:0] _7786;
    wire [127:0] _577;
    reg [127:0] _3333;
    wire [127:0] _7790;
    wire [127:0] _578;
    wire [7:0] _1544;
    wire _1542;
    wire _1543;
    wire [7:0] _1546;
    wire _1547;
    wire [2:0] _1549;
    wire _1553;
    wire [2:0] _1554;
    wire _1563;
    wire [2:0] _1564;
    wire _1583;
    wire [2:0] _1584;
    reg [2:0] _1641;
    wire [2:0] f_adjage2;
    reg [2:0] _1476;
    wire _1408;
    wire [2:0] _1410;
    wire _1405;
    wire [2:0] _1407;
    wire _1411;
    wire [2:0] _1412;
    wire _1400;
    wire [2:0] _1402;
    wire _1397;
    wire [2:0] _1399;
    wire _1403;
    wire [2:0] _1404;
    wire _1413;
    wire [2:0] _1414;
    wire _1390;
    wire [2:0] _1392;
    wire _1387;
    wire [2:0] _1389;
    wire _1393;
    wire [2:0] _1394;
    wire _1382;
    wire [2:0] _1384;
    wire [7:0] _1377;
    reg [127:0] _7798;
    wire _7793;
    wire [127:0] _7794;
    wire _7791;
    wire [127:0] _7795;
    wire [127:0] _579;
    reg [127:0] _3337;
    wire [127:0] _7799;
    wire [127:0] _580;
    wire [7:0] _1376;
    wire _1374;
    wire _1375;
    wire [7:0] _1378;
    wire _1379;
    wire [2:0] _1381;
    wire _1385;
    wire [2:0] _1386;
    wire _1395;
    wire [2:0] _1396;
    wire _1415;
    wire [2:0] _1416;
    reg [2:0] _1473;
    wire [2:0] f_adjage1;
    reg [2:0] _1266;
    wire [2:0] _1034;
    wire [2:0] _1031;
    wire [2:0] _1028;
    reg [2:0] _7810;
    wire _7801;
    wire [2:0] _7803;
    wire _7800;
    wire [2:0] _7804;
    wire [2:0] _581;
    reg [2:0] _7807;
    wire [2:0] _7811;
    wire [2:0] f_tage0;
    wire _1023;
    wire _1024;
    wire _1021;
    wire _1025;
    wire _1026;
    wire [2:0] _1029;
    wire _1018;
    wire _1019;
    wire _1017;
    wire _1020;
    wire [2:0] _1032;
    wire _1014;
    wire _1013;
    wire _1015;
    wire _1016;
    wire [2:0] _1035;
    wire _1010;
    wire _1011;
    wire [2:0] _1036;
    wire _1008;
    wire [2:0] _1037;
    wire [2:0] _1004;
    wire [2:0] _1001;
    wire [2:0] _998;
    reg [2:0] _7822;
    wire _7813;
    wire [2:0] _7815;
    wire _7812;
    wire [2:0] _7816;
    wire [2:0] _583;
    reg [2:0] _7819;
    wire [2:0] _7823;
    wire [2:0] f_tage1;
    wire _993;
    wire _994;
    wire _991;
    wire _995;
    wire _996;
    wire [2:0] _999;
    wire _988;
    wire _989;
    wire _987;
    wire _990;
    wire [2:0] _1002;
    wire _984;
    wire _983;
    wire _985;
    wire _986;
    wire [2:0] _1005;
    wire _980;
    wire _981;
    wire [2:0] _1006;
    wire _978;
    wire [2:0] _1007;
    wire _1038;
    wire [2:0] _1039;
    wire [2:0] _972;
    wire [2:0] _969;
    wire [2:0] _966;
    reg [2:0] _7834;
    wire _7825;
    wire [2:0] _7827;
    wire _7824;
    wire [2:0] _7828;
    wire [2:0] _585;
    reg [2:0] _7831;
    wire [2:0] _7835;
    wire [2:0] f_tage2;
    wire _961;
    wire _962;
    wire _959;
    wire _963;
    wire _964;
    wire [2:0] _967;
    wire _956;
    wire _957;
    wire _955;
    wire _958;
    wire [2:0] _970;
    wire _952;
    wire _951;
    wire _953;
    wire _954;
    wire [2:0] _973;
    wire _948;
    wire _949;
    wire [2:0] _974;
    wire _946;
    wire [2:0] _975;
    wire [2:0] _942;
    wire [2:0] _939;
    wire [2:0] _936;
    reg [2:0] _7846;
    wire _7837;
    wire [2:0] _7839;
    wire _7836;
    wire [2:0] _7840;
    wire [2:0] _587;
    reg [2:0] _7843;
    wire [2:0] _7847;
    wire [2:0] f_tage3;
    wire _931;
    wire _932;
    wire _929;
    wire _933;
    wire _934;
    wire [2:0] _937;
    wire _926;
    wire _927;
    wire _925;
    wire _928;
    wire [2:0] _940;
    wire _922;
    wire _921;
    wire _923;
    wire _924;
    wire [2:0] _943;
    wire _918;
    wire _919;
    wire [2:0] _944;
    wire _916;
    wire [2:0] _945;
    wire _976;
    wire [2:0] _977;
    wire _1040;
    wire [2:0] _1041;
    wire [2:0] _908;
    wire [2:0] _905;
    wire [2:0] _902;
    reg [2:0] _7858;
    wire _7849;
    wire [2:0] _7851;
    wire _7848;
    wire [2:0] _7852;
    wire [2:0] _589;
    reg [2:0] _7855;
    wire [2:0] _7859;
    wire [2:0] f_tage4;
    wire _897;
    wire _898;
    wire _895;
    wire _899;
    wire _900;
    wire [2:0] _903;
    wire _892;
    wire _893;
    wire _891;
    wire _894;
    wire [2:0] _906;
    wire _888;
    wire _887;
    wire _889;
    wire _890;
    wire [2:0] _909;
    wire _884;
    wire _885;
    wire [2:0] _910;
    wire _882;
    wire [2:0] _911;
    wire [2:0] _878;
    wire [2:0] _875;
    wire [2:0] _872;
    reg [2:0] _7870;
    wire _7861;
    wire [2:0] _7863;
    wire _7860;
    wire [2:0] _7864;
    wire [2:0] _591;
    reg [2:0] _7867;
    wire [2:0] _7871;
    wire [2:0] f_tage5;
    wire _867;
    wire _868;
    wire _865;
    wire _869;
    wire _870;
    wire [2:0] _873;
    wire _862;
    wire _863;
    wire _861;
    wire _864;
    wire [2:0] _876;
    wire _858;
    wire _857;
    wire _859;
    wire _860;
    wire [2:0] _879;
    wire _854;
    wire _855;
    wire [2:0] _880;
    wire _852;
    wire [2:0] _881;
    wire _912;
    wire [2:0] _913;
    wire [2:0] _846;
    wire [2:0] _843;
    wire [2:0] _840;
    reg [2:0] _7882;
    wire _7873;
    wire [2:0] _7875;
    wire _7872;
    wire [2:0] _7876;
    wire [2:0] _593;
    reg [2:0] _7879;
    wire [2:0] _7883;
    wire [2:0] f_tage6;
    wire _835;
    wire _836;
    wire _833;
    wire _837;
    wire _838;
    wire [2:0] _841;
    wire _830;
    wire _831;
    wire _829;
    wire _832;
    wire [2:0] _844;
    wire _826;
    wire _825;
    wire _827;
    wire _828;
    wire [2:0] _847;
    wire _822;
    wire _823;
    wire [2:0] _848;
    wire _820;
    wire [2:0] _849;
    wire [2:0] _816;
    wire [2:0] _813;
    wire [2:0] _810;
    reg [2:0] _7894;
    wire _7885;
    wire [2:0] _7887;
    wire _7884;
    wire [2:0] _7888;
    wire [2:0] _595;
    reg [2:0] _7891;
    wire [2:0] _7895;
    wire [2:0] f_tage7;
    wire _796;
    wire _797;
    wire _794;
    wire _798;
    wire _808;
    wire [2:0] _811;
    wire _791;
    wire _792;
    wire _790;
    wire _793;
    wire [2:0] _814;
    wire _787;
    wire _786;
    wire _788;
    wire _789;
    wire [2:0] _817;
    wire _773;
    wire _774;
    wire [2:0] _818;
    wire [7:0] _769;
    reg [127:0] _7903;
    reg [127:0] _759;
    wire [127:0] _598;
    wire [127:0] _760;
    wire _7898;
    wire [127:0] _7899;
    wire _7896;
    wire [127:0] _7900;
    wire [127:0] _599;
    reg [127:0] _3341;
    wire [127:0] _7904;
    wire [127:0] _600;
    wire [7:0] _768;
    wire _766;
    wire _767;
    wire [7:0] _770;
    wire _771;
    wire [2:0] _819;
    wire _850;
    wire [2:0] _851;
    wire _914;
    wire [2:0] _915;
    wire _1042;
    wire [2:0] _1043;
    reg [2:0] _1263;
    wire [2:0] f_adjage0;
    reg [2:0] _7768;
    wire [2:0] _7770;
    wire [15:0] _7944;
    wire _7940;
    wire [15:0] _7941;
    wire [15:0] _7937;
    wire _7933;
    wire _7934;
    wire [8:0] _805;
    wire _806;
    wire [5:0] _803;
    wire [5:0] _802;
    wire _804;
    reg [8:0] _7914;
    wire [8:0] _7905;
    wire [8:0] _7906;
    wire [8:0] _7908;
    wire [8:0] _601;
    reg [8:0] _7911;
    wire [8:0] _7915;
    wire [8:0] _602;
    wire [2:0] _799;
    wire _801;
    reg f_tick;
    wire _7935;
    wire [15:0] _7938;
    reg [2:0] _7926;
    wire [2:0] _7917;
    wire [2:0] _7918;
    wire [2:0] _7920;
    wire [2:0] _603;
    reg [2:0] _7923;
    wire [2:0] _7927;
    wire [2:0] f_ent_rst;
    wire _7930;
    wire [1:0] _781;
    wire _783;
    wire _784;
    wire _778;
    wire _606;
    wire _776;
    wire _779;
    wire f_pre_fix;
    wire _7931;
    wire [15:0] _7942;
    wire _7928;
    wire _7929;
    wire [15:0] _7945;
    wire [15:0] _7947;
    wire [15:0] _607;
    reg [15:0] _7950;
    wire [15:0] _7954;
    wire [15:0] _608;
    wire [1:0] _1360;
    reg [15:0] _1361;
    wire _1363;
    wire _1453;
    wire [1:0] _734;
    wire [3:0] _735;
    wire [7:0] _736;
    reg [7:0] _7970;
    wire [111:0] _1328;
    wire [7:0] f_chgmask3;
    wire [111:0] _1322;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7960;
    wire [7:0] _7961;
    wire [7:0] _7962;
    wire [7:0] f_watch;
    wire [7:0] _7957;
    wire [7:0] _7958;
    wire [7:0] _7963;
    wire _610;
    wire _7955;
    wire [7:0] _7964;
    reg [7:0] _7967;
    wire [7:0] _7971;
    wire [7:0] f_kept;
    wire [7:0] _737;
    reg [7:0] _730;
    reg [7:0] _678;
    wire [7:0] _731;
    wire [7:0] f_chg_now;
    reg [7:0] _7984;
    wire _7973;
    wire [7:0] _7975;
    wire _7972;
    wire [7:0] _7976;
    wire [7:0] _7978;
    wire [7:0] _612;
    reg [7:0] _7981;
    wire [7:0] _7985;
    wire [7:0] f_changed;
    wire [7:0] _733;
    wire [7:0] f_changed_all;
    wire [7:0] _1354;
    wire _1356;
    wire _1357;
    wire [7:0] f_chgmask1;
    wire _1353;
    wire _1358;
    wire [7:0] _1347;
    wire [7:0] _1345;
    wire [7:0] _615;
    reg [7:0] _672;
    reg [7:0] f_pins_s;
    wire [7:0] _1346;
    wire [7:0] _1348;
    wire _1350;
    wire [111:0] _1316;
    wire f_valid1;
    wire _1351;
    wire _1359;
    wire _1454;
    wire _1464;
    wire _1506;
    wire _1507;
    wire _1511;
    wire f_fire1;
    wire [1:0] _1685;
    wire [1:0] f_winner;
    reg [2:0] _7749;
    wire [2:0] f_a_rst;
    wire _7986;
    wire _2946;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _7987;
    wire [15:0] _8003;
    wire [15:0] _8005;
    wire [15:0] _616;
    reg [15:0] _8008;
    wire [15:0] _8012;
    wire [15:0] f_clk0;
    wire [1:0] _3961;
    reg [15:0] _3962;
    wire [15:0] _3960;
    wire _3963;
    wire [63:0] _780;
    wire _3958;
    wire _3956;
    wire _3957;
    wire _3959;
    wire _3964;
    wire _3966;
    wire _3974;
    wire f_viol_now;
    wire [2:0] _8018;
    wire [2:0] _8021;
    wire _8014;
    wire [2:0] _8022;
    wire _8013;
    wire [2:0] _8025;
    wire [2:0] _8027;
    wire [2:0] _618;
    reg [2:0] _8030;
    wire [2:0] _8034;
    wire [2:0] f_beat;
    wire _8037;
    wire [127:0] _8038;
    wire _8035;
    wire [127:0] _8039;
    wire [127:0] _620;
    reg [127:0] _3329;
    wire [127:0] _8043;
    wire [127:0] _621;
    wire [511:0] f_rec;
    wire [111:0] _716;
    wire f_valid0;
    wire _724;
    wire _744;
    wire _1081;
    wire _1252;
    wire _1304;
    wire _1305;
    wire _1311;
    wire f_fire0;
    wire _1788;
    wire _1789;
    wire _1906;
    wire _8044;
    wire f_in_eval;
    wire _8045;
    wire _8046;
    wire _8053;
    wire _622;
    reg _3475;
    wire _3476;
    wire _5239;
    reg _3469;
    wire _3470;
    wire _624;
    wire _3471;
    wire f_stop_me;
    wire [1:0] _8078;
    wire [1:0] _8080;
    wire [1:0] _625;
    reg [1:0] _658;
    wire [1:0] _8084;
    wire [1:0] _626;
    wire _654;
    wire _662;
    wire _628;
    wire _5316;
    wire _5318;
    wire _8086;
    wire _8096;
    wire _629;
    reg f_sweeping;
    wire _8109;
    wire _630;
    reg f_image_valid;
    wire _632;
    wire _3358;
    wire _3372;
    wire _3375;
    wire _3380;
    wire vdd;
    wire _634;
    wire _636;
    wire _8110;
    wire _8111;
    wire _637;
    reg _1096;
    wire f_slot;
    wire _3354;
    wire _3381;
    wire f_start_ok;
    wire [7:0] _8144;
    wire [7:0] _638;
    reg [7:0] _8147;
    wire [7:0] _639;
    wire _641;
    wire [1:0] _3785;
    wire [3:0] _3786;
    wire [7:0] _3787;
    wire [7:0] _643;
    wire [7:0] _3788;
    wire [7:0] _3789;
    wire [7:0] f_pout;
    wire _3793;
    wire [23:0] _645;
    wire [2:0] _3784;
    reg _3800;
    wire [7:0] _647;
    wire _3783;
    wire _3810;
    wire [7:0] _3895;
    wire [7:0] _8149;
    assign _700 = 24'b000000000000000000000000;
    assign _703 = f_tr_first ? _700 : f_tr_gap;
    assign _704 = _698 ? _703 : _701;
    assign _1 = _704;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _701 <= _700;
        else
            _701 <= _1;
    end
    assign _1962 = { _701,
                     _678 };
    assign _1956 = _141[11:0];
    assign _1953 = _1946 < _1943;
    assign _1954 = f_s2_two & _1953;
    assign _1955 = _1954 ? _1943 : _1946;
    assign _1957 = _1955 < _1956;
    assign _1958 = _1957 ? _1956 : _1955;
    assign _1959 = _1939 ? _1955 : _1958;
    assign _1945 = 12'b000000000000;
    assign _1781 = 12'b111111111111;
    assign _1778 = _1776[11:0];
    assign _1775 = 13'b0000000000000;
    assign _1772 = 10'b0000000000;
    assign _1773 = { _1772,
                     _1769 };
    assign _1774 = _1765 - _1773;
    assign _1768 = 3'b000;
    assign _1743 = f_wt_d[2:0];
    assign _1744 = _712 ? _1743 : _1739;
    assign _2 = _1744;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1769 <= _1768;
        else
            _1769 <= _2;
    end
    assign _1770 = { _1772,
                     _1769 };
    assign _1753 = f_wt_d[16:4];
    assign _1751 = 13'b1111111111111;
    assign _1750 = _1748[12:0];
    assign _1745 = 16'b0001111111111111;
    assign _1749 = _1745 < _1748;
    assign _1752 = _1749 ? _1751 : _1750;
    assign _1754 = _712 ? _1753 : _1752;
    assign _3 = _1754;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1765 <= _1775;
        else
            _1765 <= _3;
    end
    assign _1771 = _1765 < _1770;
    assign _1776 = _1771 ? _1775 : _1774;
    assign _1762 = 13'b0111111111111;
    assign _1777 = _1762 < _1776;
    assign _1780 = _1777 ? _1781 : _1778;
    assign _1760 = 1'b0;
    assign _1757 = f_wt_d[3:3];
    assign _1755 = 16'b1111111111111111;
    assign _1756 = _1748 == _1755;
    assign _1758 = _712 ? _1757 : _1756;
    assign _4 = _1758;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1761 <= _1760;
        else
            _1761 <= _4;
    end
    assign _1782 = _1761 ? _1781 : _1780;
    assign _5 = _1782;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1946 <= _1945;
        else
            _1946 <= _5;
    end
    assign _1785 = _1748[11:0];
    assign _1783 = 16'b0000111111111111;
    assign _1784 = _1783 < _1748;
    assign _1787 = _1784 ? _1781 : _1785;
    assign _6 = _1787;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1943 <= _1945;
        else
            _1943 <= _6;
    end
    assign _1947 = _1943 < _1946;
    assign _1948 = f_s2_two & _1947;
    assign _1949 = _1948 ? _1943 : _1946;
    assign _1940 = _141[23:12];
    assign _1950 = _1940 < _1949;
    assign _1951 = _1950 ? _1940 : _1949;
    assign _1938 = 8'b00000000;
    assign _1939 = _1923 == _1938;
    assign _1952 = _1939 ? _1949 : _1951;
    assign _1936 = 8'b11111111;
    assign _1935 = _1933[7:0];
    assign _1930 = 2'b10;
    assign _1929 = 2'b01;
    assign _7 = _1916;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s2_two <= _1760;
        else
            f_s2_two <= _7;
    end
    assign _1931 = f_s2_two ? _1930 : _1929;
    assign _1925 = 7'b0000000;
    assign _1932 = { _1925,
                     _1931 };
    assign _1923 = _141[31:24];
    assign _1924 = { gnd,
                     _1923 };
    assign _1933 = _1924 + _1932;
    assign _1934 = _1933[8:8];
    assign _1937 = _1934 ? _1936 : _1935;
    assign _1960 = { _1937,
                     _1952,
                     _1959 };
    assign _9 = host_cov_wdata;
    assign _1961 = f_s2_v ? _1960 : _9;
    assign _1963 = f_tw_v ? _1962 : _1961;
    assign _1978 = f_s2_v | f_host_cov_we;
    assign _1979 = _1978 | f_tw_v;
    assign _1983 = ~ f_tw_v;
    assign _1976 = ~ f_sweeping;
    assign _1971 = ~ f_tw_v;
    assign _1969 = ~ f_wt_v;
    assign _1967 = ~ f_s1_v;
    assign _1965 = ~ f_s2_v;
    assign _1964 = _92 & _662;
    assign _1966 = _1964 & _1965;
    assign _1968 = _1966 & _1967;
    assign _1970 = _1968 & _1969;
    assign _1972 = _1970 & _1971;
    assign f_host_cov_we = _1972 & _1976;
    assign _1981 = ~ f_host_cov_we;
    assign _1980 = ~ f_s2_v;
    assign _1982 = _1980 & _1981;
    assign _1984 = _1982 & _1983;
    assign _13 = _1987;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1995 <= _1938;
        else
            _1995 <= _13;
    end
    assign _14 = f_s1_addr;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s2_addr <= _1938;
        else
            f_s2_addr <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1988 = f_s1_v ? f_s1_addr : _16;
    assign _1992 = f_s2_v ? f_s2_addr : _1988;
    assign _1996 = f_tw_v ? _1995 : _1992;
    assign _2196 = _2188 & _2186;
    assign _2195 = _2188 & _2184;
    assign _2194 = _2188 & _2182;
    assign _2193 = _2188 & _2180;
    assign _2192 = _2188 & _2177;
    assign _2191 = _2188 & _2174;
    assign _2190 = _2188 & _2170;
    assign _2188 = ~ _2161;
    assign _2189 = _2188 & _2166;
    assign _2186 = _2179 & _2176;
    assign _2187 = _2161 & _2186;
    assign _2184 = _2179 & _2173;
    assign _2185 = _2161 & _2184;
    assign _2182 = _2179 & _2169;
    assign _2183 = _2161 & _2182;
    assign _2179 = ~ _2162;
    assign _2180 = _2179 & _2165;
    assign _2181 = _2161 & _2180;
    assign _2176 = _2172 & _2168;
    assign _2177 = _2162 & _2176;
    assign _2178 = _2161 & _2177;
    assign _2172 = ~ _2163;
    assign _2173 = _2172 & _2164;
    assign _2174 = _2162 & _2173;
    assign _2175 = _2161 & _2174;
    assign _2168 = ~ _2164;
    assign _2169 = _2163 & _2168;
    assign _2170 = _2162 & _2169;
    assign _2171 = _2161 & _2170;
    assign _2164 = _2160[0:0];
    assign _2163 = _2160[1:1];
    assign _2165 = _2163 & _2164;
    assign _2162 = _2160[2:2];
    assign _2166 = _2162 & _2165;
    assign _2159 = _33[3:0];
    assign _2158 = _2157[3:0];
    assign _2160 = f_store_we ? _2159 : _2158;
    assign _2161 = _2160[3:3];
    assign _2167 = _2161 & _2166;
    assign _2197 = { _2167,
                     _2171,
                     _2175,
                     _2178,
                     _2181,
                     _2183,
                     _2185,
                     _2187,
                     _2189,
                     _2190,
                     _2191,
                     _2192,
                     _2193,
                     _2194,
                     _2195,
                     _2196 };
    assign _20 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte;
    assign _2523 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2523;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wd0 <= _1938;
        else
            f_pkt_wd0 <= _22;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2843 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2843;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wd1 <= _1938;
        else
            f_pkt_wd1 <= _24;
    end
    assign _2884 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _25 = _2884;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_w <= _1938;
        else
            f_tb_w <= _25;
    end
    assign _27 = host_pkt_wdata;
    assign _2897 = _2893 ? _27 : _2896;
    assign _28 = _2897;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2896 <= _1938;
        else
            _2896 <= _28;
    end
    assign _2898 = f_tb_wv ? f_tb_w : _2896;
    assign _2899 = f_pkt_g1 ? f_pkt_wd1 : _2898;
    assign _2900 = f_pkt_g0 ? f_pkt_wd0 : _2899;
    assign _2901 = f_store_we ? _20 : _2900;
    assign _2902 = { _2901,
                     _2901 };
    assign _2903 = { _2902,
                     _2902 };
    assign _2904 = { _2903,
                     _2903 };
    assign _2905 = { _2904,
                     _2904 };
    assign _2923 = f_store_we | _2922;
    assign _2921 = f_pkt_gh & _2920;
    assign _2907 = f_pkt_g1 & _2097;
    assign _2906 = f_pkt_g0 & _2051;
    assign _2908 = _2906 | _2907;
    assign _2909 = _2908 | f_tb_wr;
    assign _2922 = _2909 | _2921;
    assign _2931 = ~ _2922;
    assign _2925 = f_pkt_g0 | f_pkt_g1;
    assign _2929 = _2925 | f_tb_rd;
    assign _2930 = _2929 | f_pkt_gh;
    assign _2932 = _2930 & _2931;
    assign _2924 = f_fetch_rd | f_sweeping;
    assign _2933 = _2924 | _2932;
    assign _2942 = f_beat[1:0];
    assign _2943 = { _240,
                     _2942 };
    assign _2940 = f_sw_cnt[11:4];
    assign _33 = host_rec_waddr;
    assign _2935 = _33[11:4];
    assign _2934 = _2157[11:4];
    assign _2936 = f_store_we ? _2935 : _2934;
    assign _2941 = f_sweeping ? _2940 : _2936;
    assign _2944 = f_fetch_rd ? _2943 : _2941;
    assign _3269 = 4'b0000;
    assign _3299 = { f_slot,
                     _1768 };
    assign _3296 = 3'b001;
    assign _3297 = { f_slot,
                     _3296 };
    assign _3300 = _3014 ? _3299 : _3297;
    assign _3293 = 3'b010;
    assign _3294 = { f_slot,
                     _3293 };
    assign _3291 = 3'b011;
    assign _3292 = { f_slot,
                     _3291 };
    assign _3295 = _3071 ? _3294 : _3292;
    assign _3301 = _3052 ? _3300 : _3295;
    assign _3287 = 3'b100;
    assign _3288 = { f_slot,
                     _3287 };
    assign _3285 = 3'b101;
    assign _3286 = { f_slot,
                     _3285 };
    assign _3289 = _3147 ? _3288 : _3286;
    assign _3281 = _570[2:2];
    assign _3283 = { _3281,
                     _3296 };
    assign _3278 = _570[2:2];
    assign _3280 = { _3278,
                     _3293 };
    assign _3284 = _3196 ? _3283 : _3280;
    assign _3290 = _3167 ? _3289 : _3284;
    assign _3302 = _3118 ? _3301 : _3290;
    assign _3274 = _570[3:3];
    assign _3276 = { _3274,
                     _3296 };
    assign _3271 = _570[3:3];
    assign _3273 = { _3271,
                     _3293 };
    assign _3277 = _3244 ? _3276 : _3273;
    assign _3303 = _3215 ? _3302 : _3277;
    assign _3304 = _3267 ? _3303 : _3270;
    assign _3306 = _98 ? _3269 : _3304;
    assign _35 = _3306;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3270 <= _3269;
        else
            _3270 <= _35;
    end
    assign _3307 = 1'b1;
    assign _3266 = ~ _3265;
    assign _3254 = _570[3:3];
    assign _3253 = _570[0:0];
    assign _3255 = _3253 ^ _3254;
    assign _3256 = _641 & _3255;
    assign _3257 = ~ _3256;
    assign _3249 = _570[3:3];
    assign _3248 = _570[1:1];
    assign _3250 = _3248 ^ _3249;
    assign _3251 = _641 & _3250;
    assign _3252 = ~ _3251;
    assign _3258 = _558 ? _3257 : _3252;
    assign _3259 = ~ _3258;
    assign _3245 = _446 & _467;
    assign _3246 = ~ _3245;
    assign _3247 = _2832 & _3246;
    assign _3260 = _3247 & _3259;
    assign _3239 = _570[3:3];
    assign _3238 = _570[0:0];
    assign _3240 = _3238 ^ _3239;
    assign _3241 = _641 & _3240;
    assign _3242 = ~ _3241;
    assign _3243 = ~ _3242;
    assign _3234 = ~ _467;
    assign _3235 = _446 & _3234;
    assign _3236 = ~ _3235;
    assign _3237 = _3233 & _3236;
    assign _3244 = _3237 & _3243;
    assign _3261 = _3244 | _3260;
    assign _3206 = _570[2:2];
    assign _3205 = _570[0:0];
    assign _3207 = _3205 ^ _3206;
    assign _3208 = _641 & _3207;
    assign _3209 = ~ _3208;
    assign _3201 = _570[2:2];
    assign _3200 = _570[1:1];
    assign _3202 = _3200 ^ _3201;
    assign _3203 = _641 & _3202;
    assign _3204 = ~ _3203;
    assign _3210 = _558 ? _3209 : _3204;
    assign _3211 = ~ _3210;
    assign _3197 = _536 & _552;
    assign _3198 = ~ _3197;
    assign _3199 = _2512 & _3198;
    assign _3212 = _3199 & _3211;
    assign _3191 = _570[2:2];
    assign _3190 = _570[0:0];
    assign _3192 = _3190 ^ _3191;
    assign _3193 = _641 & _3192;
    assign _3194 = ~ _3193;
    assign _3195 = ~ _3194;
    assign _3186 = ~ _552;
    assign _3187 = _536 & _3186;
    assign _3188 = ~ _3187;
    assign _3189 = _3185 & _3188;
    assign _3196 = _3189 & _3195;
    assign _3213 = _3196 | _3212;
    assign _3162 = 2'b11;
    assign _3163 = _3019 == _3162;
    assign _3161 = f_tb_home | f_tb_addr;
    assign _3164 = _3161 & _3163;
    assign _3165 = ~ _3164;
    assign _3159 = ~ _2863;
    assign _3160 = _3158 & _3159;
    assign _3166 = _3160 & _3165;
    assign _3141 = _570[3:3];
    assign _3142 = _3141 ^ f_slot;
    assign _3143 = _641 & _3142;
    assign _3144 = ~ _3143;
    assign _3145 = ~ _3144;
    assign _3138 = 3'b111;
    assign _3139 = f_lane_cmd == _3138;
    assign _3140 = _1906 & _3139;
    assign _3146 = _3140 & _3145;
    assign _3131 = _570[3:3];
    assign _3132 = _3131 ^ f_slot;
    assign _3133 = _641 & _3132;
    assign _3134 = ~ _3133;
    assign _3135 = ~ _3134;
    assign _3128 = 3'b110;
    assign _3129 = f_lane_cmd == _3128;
    assign _3130 = _1906 & _3129;
    assign _3136 = _3130 & _3135;
    assign _3122 = _570[3:3];
    assign _3123 = _3122 ^ f_slot;
    assign _3124 = _641 & _3123;
    assign _3125 = ~ _3124;
    assign _3126 = ~ _3125;
    assign _3120 = f_lane_cmd == _3285;
    assign _3121 = _1906 & _3120;
    assign _3127 = _3121 & _3126;
    assign _3137 = _3127 | _3136;
    assign _3147 = _3137 | _3146;
    assign _3167 = _3147 | _3166;
    assign _3214 = _3167 | _3213;
    assign _3109 = _570[2:2];
    assign _3110 = _3109 ^ f_slot;
    assign _3111 = _641 & _3110;
    assign _3112 = ~ _3111;
    assign _3113 = ~ _3112;
    assign _3107 = f_lane_cmd == _3291;
    assign _3108 = _1906 & _3107;
    assign _3114 = _3108 & _3113;
    assign _3099 = _570[2:2];
    assign _3100 = _3099 ^ f_slot;
    assign _3101 = _641 & _3100;
    assign _3102 = ~ _3101;
    assign _3103 = ~ _3102;
    assign _3097 = f_lane_cmd == _3293;
    assign _3098 = _1906 & _3097;
    assign _3104 = _3098 & _3103;
    assign _3090 = _570[2:2];
    assign _3091 = _3090 ^ f_slot;
    assign _3092 = _641 & _3091;
    assign _3093 = ~ _3092;
    assign _3094 = ~ _3093;
    assign _3088 = f_lane_cmd == _3296;
    assign _3089 = _1906 & _3088;
    assign _3095 = _3089 & _3094;
    assign _3105 = _3095 | _3104;
    assign _3115 = _3105 | _3114;
    assign _3081 = _570[2:2];
    assign _3082 = _3081 ^ f_slot;
    assign _3083 = _641 & _3082;
    assign _3084 = ~ _3083;
    assign _3085 = ~ _3084;
    assign _3075 = _570[3:3];
    assign _3076 = _3075 ^ f_slot;
    assign _3077 = _641 & _3076;
    assign _3078 = ~ _3077;
    assign _3079 = ~ _3078;
    assign _3073 = f_lane_cmd == _3287;
    assign _3074 = _1906 & _3073;
    assign _3080 = _3074 & _3079;
    assign _3086 = _3080 & _3085;
    assign _3116 = _3086 | _3115;
    assign _3069 = ~ _1115;
    assign _3070 = _3068 & _3069;
    assign _3071 = _3070 & _3050;
    assign _3117 = _3071 | _3116;
    assign _3049 = _568 == _1929;
    assign _3050 = ~ _3049;
    assign _3046 = ~ _1100;
    assign _3044 = ~ f_tb_load;
    assign _3027 = f_act_en & _3026;
    assign _3045 = _3027 & _3044;
    assign _3047 = _3045 & _3046;
    assign _3051 = _3047 & _3050;
    assign _3009 = ~ _3008;
    assign _2999 = _2959 | _2998;
    assign _3010 = _2999 & _3009;
    assign _3012 = _3010 == _1938;
    assign _3013 = ~ _3012;
    assign _2952 = f_act_en & f_drive;
    assign _3014 = _2952 & _3013;
    assign _3052 = _3014 | _3051;
    assign _3118 = _3052 | _3117;
    assign _3215 = _3118 | _3214;
    assign _3262 = _3215 | _3261;
    assign _3267 = _3262 & _3266;
    assign _3308 = _3267 ? _3307 : _3265;
    assign _3310 = _98 ? _1760 : _3308;
    assign _37 = _3310;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3265 <= _1760;
        else
            _3265 <= _37;
    end
    assign _3317 = f_slot ? _240 : _3316;
    assign _3311 = { _641,
                     _641 };
    assign _3312 = { _3311,
                     _3311 };
    assign _3313 = { _3312,
                     _3311 };
    assign _3318 = _3313 & _3317;
    assign _3319 = f_slot ? _626 : _658;
    assign _3321 = _3319 == _1929;
    assign _3322 = _641 & _3321;
    assign _3342 = f_slot ? _600 : _3341;
    assign _3338 = f_slot ? _580 : _3337;
    assign _3334 = f_slot ? _578 : _3333;
    assign _3330 = f_slot ? _621 : _3329;
    assign _3343 = { _3330,
                     _3334,
                     _3338,
                     _3342 };
    assign _3344 = _3343[63:0];
    assign _3345 = _3344[60:60];
    assign _3323 = f_slot ? _626 : _658;
    assign _3325 = _3323 == _1930;
    assign _3326 = _641 & _3325;
    assign _3346 = _3326 & _3345;
    assign _3347 = _641 & _129;
    assign _3349 = 2'b00;
    assign _3348 = f_slot ? _626 : _658;
    assign _3350 = _3348 == _3349;
    assign _3351 = ~ _3350;
    assign _3352 = _641 & _3351;
    assign _3353 = ~ _662;
    assign _3398 = 4'b0001;
    assign _3399 = _3393 + _3398;
    assign _3394 = 4'b1111;
    assign _3395 = _3393 == _3394;
    assign _3396 = ~ _3395;
    assign _3397 = f_tb_lost & _3396;
    assign _3400 = _3397 ? _3399 : _3393;
    assign _3402 = _3388 ? _3269 : _3400;
    assign _45 = _3402;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3393 <= _3269;
        else
            _3393 <= _45;
    end
    assign _3389 = ~ f_tb_acc;
    assign f_tb_lost = _2866 & _3389;
    assign _3407 = ~ f_tb_ok;
    assign _3403 = f_tb_load & _2863;
    assign _3408 = _3403 & _3407;
    assign _3409 = _3408 | f_tb_lost;
    assign _3414 = _3409 ? _3307 : _3412;
    assign _3416 = _3388 ? _1760 : _3414;
    assign _47 = _3416;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3412 <= _1760;
        else
            _3412 <= _47;
    end
    assign _3421 = tr_full ? _3307 : _3419;
    assign _3422 = _698 ? _3421 : _3419;
    assign _3424 = _3381 ? _1760 : _3422;
    assign _49 = _3424;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3419 <= _1760;
        else
            _3419 <= _49;
    end
    assign _3431 = f_slot ? _3430 : _296;
    assign _3432 = { _2081,
                     _2030 };
    assign _3459 = _3435 ? _3458 : _3438;
    assign _57 = _3459;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3438 <= _1938;
        else
            _3438 <= _57;
    end
    assign _3535 = _3533 ? _3296 : _3506;
    assign _3505 = f_lane0_out ? _3287 : _3293;
    assign _3506 = _3499 ? _3505 : _3502;
    assign _3536 = _2401 ? _3535 : _3506;
    assign _3538 = _2452 ? _1768 : _3536;
    assign _3540 = _3484 ? _1768 : _3538;
    assign _60 = _3540;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3502 <= _1768;
        else
            _3502 <= _60;
    end
    assign _3614 = { _1162,
                     _1170,
                     _1178,
                     _1186,
                     gnd,
                     _3502 };
    assign _3607 = _3605 ? _3296 : _3578;
    assign _3577 = f_lane1_out ? _3287 : _3293;
    assign _3578 = _3571 ? _3577 : _3574;
    assign _3608 = _2721 ? _3607 : _3578;
    assign _3610 = _2772 ? _1768 : _3608;
    assign _3612 = _3556 ? _1768 : _3610;
    assign _61 = _3612;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3574 <= _1768;
        else
            _3574 <= _61;
    end
    assign _3613 = { _1196,
                     _1204,
                     _1222,
                     _1239,
                     gnd,
                     _3574 };
    assign _3615 = { _3613,
                     _3614 };
    assign _3655 = 8'b00000001;
    assign _3656 = _3650 + _3655;
    assign _3652 = _3650 == _1936;
    assign _3653 = ~ _3652;
    assign _3644 = ~ g_rx_push_0;
    assign _3641 = _2502 == _1768;
    assign _3642 = ~ _3641;
    assign _3638 = _2015 | _1162;
    assign _3635 = ~ _2465;
    assign _3636 = _3484 & _3635;
    assign _3637 = _3636 & _552;
    assign _3639 = _3637 & _3638;
    assign _3643 = _3639 & _3642;
    assign _3645 = _3643 & _3644;
    assign _3634 = _3630 & _3633;
    assign _3646 = _3634 | _3645;
    assign _3647 = _3646 | _121;
    assign _3654 = _3647 & _3653;
    assign _3657 = _3654 ? _3656 : _3650;
    assign _3659 = _68 ? _1938 : _3657;
    assign _63 = _3659;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3650 <= _1938;
        else
            _3650 <= _63;
    end
    assign _3707 = _3701 + _3655;
    assign _3703 = _3701 == _1936;
    assign _3704 = ~ _3703;
    assign _3695 = ~ g_rx_push;
    assign _3692 = _2822 == _1768;
    assign _3693 = ~ _3692;
    assign _3689 = _2066 | _1196;
    assign _3686 = ~ _2785;
    assign _3687 = _3556 & _3686;
    assign _3688 = _3687 & _467;
    assign _3690 = _3688 & _3689;
    assign _3694 = _3690 & _3693;
    assign _3696 = _3694 & _3695;
    assign _3633 = _558 ? _3632 : _1111;
    assign _3684 = _3681 & _3633;
    assign _3685 = _3683 | _3684;
    assign _3697 = _3685 | _3696;
    assign _3698 = _3697 | _120;
    assign _3705 = _3698 & _3704;
    assign _3708 = _3705 ? _3707 : _3701;
    assign _3710 = _68 ? _1938 : _3708;
    assign _64 = _3710;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3701 <= _1938;
        else
            _3701 <= _64;
    end
    assign _3737 = _3731 + _3655;
    assign _3733 = _3731 == _1936;
    assign _3734 = ~ _3733;
    assign _3727 = _3724 & _1111;
    assign _3728 = _3726 | _3727;
    assign _3735 = _3728 & _3734;
    assign _3738 = _3735 ? _3737 : _3731;
    assign _3740 = _68 ? _1938 : _3738;
    assign _65 = _3740;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3731 <= _1938;
        else
            _3731 <= _65;
    end
    assign _3752 = _3746 + _3655;
    assign _3748 = _3746 == _1936;
    assign _3749 = ~ _3748;
    assign _3750 = _3743 & _3749;
    assign _3753 = _3750 ? _3752 : _3746;
    assign _3755 = _68 ? _1938 : _3753;
    assign _66 = _3755;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3746 <= _1938;
        else
            _3746 <= _66;
    end
    assign _3778 = _3772 + _3655;
    assign _3774 = _3772 == _1936;
    assign _3775 = ~ _3774;
    assign _3769 = f_cov_drop | _3768;
    assign _3776 = _3769 & _3775;
    assign _3779 = _3776 ? _3778 : _3772;
    assign _68 = host_drop_clear;
    assign _3781 = _68 ? _1938 : _3779;
    assign _69 = _3781;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3772 <= _1938;
        else
            _3772 <= _69;
    end
    assign _3782 = { _3772,
                     _3746,
                     _3731,
                     _3701,
                     _3650 };
    assign _3942 = _201 == _1938;
    assign _3943 = ~ _3942;
    assign _3940 = _568 == _1929;
    assign _3944 = _3940 & _3943;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3934 <= _1938;
        else
            _3934 <= _206;
    end
    assign _3925 = _206 & _71;
    assign _3926 = ~ _3925;
    assign _3927 = f_poe & _3926;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3930 <= _1938;
        else
            _3930 <= _3927;
    end
    assign _3912 = ~ _206;
    assign _71 = _3895;
    assign _3913 = _71 & _3912;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3916 <= _1938;
        else
            _3916 <= _3913;
    end
    assign _3931 = _3916 & _3930;
    assign _3935 = _3931 & _3934;
    assign _3937 = _3935 == _1938;
    assign _3938 = ~ _3937;
    assign _3909 = _3287 < f_beat;
    assign _3910 = f_in_fetch & _3909;
    assign _3907 = _626 == _3162;
    assign _3911 = _3907 | _3910;
    assign _3903 = f_rx_used < f_rx_rc;
    assign _3901 = 6'b100000;
    assign _3902 = _3901 < f_rx_used;
    assign _3904 = _3902 | _3903;
    assign _3900 = _3901 < _560;
    assign _3905 = _3900 | _3904;
    assign f_trip_now = { _3905,
                          _3911,
                          _3938,
                          _3944 };
    assign _3946 = trip_r | f_trip_now;
    assign _3948 = _98 ? _3269 : _3946;
    assign _72 = _3948;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            trip_r <= _3269;
        else
            trip_r <= _72;
    end
    assign _3981 = 32'b00000000000000000000000000000000;
    assign _4157 = 32'b00000000010000000000000000000111;
    assign _4155 = _4151[31:31];
    assign _4158 = _4155 ? _4157 : _3981;
    assign _4147 = _4143[31:31];
    assign _4150 = _4147 ? _4157 : _3981;
    assign _4139 = _4135[31:31];
    assign _4142 = _4139 ? _4157 : _3981;
    assign _4131 = _4127[31:31];
    assign _4134 = _4131 ? _4157 : _3981;
    assign _4123 = _4119[31:31];
    assign _4126 = _4123 ? _4157 : _3981;
    assign _4115 = _4111[31:31];
    assign _4118 = _4115 ? _4157 : _3981;
    assign _4107 = _4103[31:31];
    assign _4110 = _4107 ? _4157 : _3981;
    assign _4099 = _4095[31:31];
    assign _4102 = _4099 ? _4157 : _3981;
    assign _4091 = _4087[31:31];
    assign _4094 = _4091 ? _4157 : _3981;
    assign _4083 = _4079[31:31];
    assign _4086 = _4083 ? _4157 : _3981;
    assign _4075 = _4071[31:31];
    assign _4078 = _4075 ? _4157 : _3981;
    assign _4067 = _4063[31:31];
    assign _4070 = _4067 ? _4157 : _3981;
    assign _4059 = _4055[31:31];
    assign _4062 = _4059 ? _4157 : _3981;
    assign _4051 = _4047[31:31];
    assign _4054 = _4051 ? _4157 : _3981;
    assign _4043 = _4039[31:31];
    assign _4046 = _4043 ? _4157 : _3981;
    assign _4035 = _4031[31:31];
    assign _4038 = _4035 ? _4157 : _3981;
    assign _4027 = _4023[31:31];
    assign _4030 = _4027 ? _4157 : _3981;
    assign _4019 = _4015[31:31];
    assign _4022 = _4019 ? _4157 : _3981;
    assign _4011 = _4007[31:31];
    assign _4014 = _4011 ? _4157 : _3981;
    assign _4003 = _3999[31:31];
    assign _4006 = _4003 ? _4157 : _3981;
    assign _3995 = _178[7:0];
    assign _3994 = _178[15:10];
    assign _3992 = { _3955,
                     _3955 };
    assign _3993 = _3991 & _3992;
    assign _3996 = { _3955,
                     _3978,
                     _3988,
                     _3993,
                     _3994,
                     _3995 };
    assign _3998 = { _3996,
                     _1945 };
    assign _3999 = _3982 ^ _3998;
    assign _4000 = _3999[30:0];
    assign _4002 = { _4000,
                     _1760 };
    assign _4007 = _4002 ^ _4006;
    assign _4008 = _4007[30:0];
    assign _4010 = { _4008,
                     _1760 };
    assign _4015 = _4010 ^ _4014;
    assign _4016 = _4015[30:0];
    assign _4018 = { _4016,
                     _1760 };
    assign _4023 = _4018 ^ _4022;
    assign _4024 = _4023[30:0];
    assign _4026 = { _4024,
                     _1760 };
    assign _4031 = _4026 ^ _4030;
    assign _4032 = _4031[30:0];
    assign _4034 = { _4032,
                     _1760 };
    assign _4039 = _4034 ^ _4038;
    assign _4040 = _4039[30:0];
    assign _4042 = { _4040,
                     _1760 };
    assign _4047 = _4042 ^ _4046;
    assign _4048 = _4047[30:0];
    assign _4050 = { _4048,
                     _1760 };
    assign _4055 = _4050 ^ _4054;
    assign _4056 = _4055[30:0];
    assign _4058 = { _4056,
                     _1760 };
    assign _4063 = _4058 ^ _4062;
    assign _4064 = _4063[30:0];
    assign _4066 = { _4064,
                     _1760 };
    assign _4071 = _4066 ^ _4070;
    assign _4072 = _4071[30:0];
    assign _4074 = { _4072,
                     _1760 };
    assign _4079 = _4074 ^ _4078;
    assign _4080 = _4079[30:0];
    assign _4082 = { _4080,
                     _1760 };
    assign _4087 = _4082 ^ _4086;
    assign _4088 = _4087[30:0];
    assign _4090 = { _4088,
                     _1760 };
    assign _4095 = _4090 ^ _4094;
    assign _4096 = _4095[30:0];
    assign _4098 = { _4096,
                     _1760 };
    assign _4103 = _4098 ^ _4102;
    assign _4104 = _4103[30:0];
    assign _4106 = { _4104,
                     _1760 };
    assign _4111 = _4106 ^ _4110;
    assign _4112 = _4111[30:0];
    assign _4114 = { _4112,
                     _1760 };
    assign _4119 = _4114 ^ _4118;
    assign _4120 = _4119[30:0];
    assign _4122 = { _4120,
                     _1760 };
    assign _4127 = _4122 ^ _4126;
    assign _4128 = _4127[30:0];
    assign _4130 = { _4128,
                     _1760 };
    assign _4135 = _4130 ^ _4134;
    assign _4136 = _4135[30:0];
    assign _4138 = { _4136,
                     _1760 };
    assign _4143 = _4138 ^ _4142;
    assign _4144 = _4143[30:0];
    assign _4146 = { _4144,
                     _1760 };
    assign _4151 = _4146 ^ _4150;
    assign _4152 = _4151[30:0];
    assign _4154 = { _4152,
                     _1760 };
    assign _4159 = _4154 ^ _4158;
    assign _3979 = _3955 | _3978;
    assign _4160 = _3979 ? _4159 : _3982;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3951 <= _1760;
        else
            _3951 <= f_start_ok;
    end
    assign _3952 = f_start_ok | _3951;
    assign _4162 = _3952 ? _3981 : _4160;
    assign _74 = _4162;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3982 <= _3981;
        else
            _3982 <= _74;
    end
    assign _3221 = _2806 & _3220;
    assign _3233 = _3221 & _3232;
    assign _3173 = _2486 & _3172;
    assign _3185 = _3173 & _3184;
    assign _4168 = _3185 | _3233;
    assign _4167 = _4166 & f_tx_empty;
    assign _4169 = _4167 | _4168;
    assign _4174 = _4169 ? _3307 : _4172;
    assign _4176 = _98 ? _1760 : _4174;
    assign _76 = _4176;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4172 <= _1760;
        else
            _4172 <= _76;
    end
    assign _4192 = _4166 & _4191;
    assign _4197 = _4192 ? _3307 : _4195;
    assign _4199 = _98 ? _1760 : _4197;
    assign _78 = _4199;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4195 <= _1760;
        else
            _4195 <= _78;
    end
    assign _4200 = { _2067,
                     _2016 };
    assign _4265 = _4261 ? _4253 : _4264;
    assign _4267 = _98 ? _1768 : _4265;
    assign _83 = _4267;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4264 <= _1768;
        else
            _4264 <= _83;
    end
    assign _4260 = ~ _4259;
    assign _4250 = _4205 ? _3296 : _3293;
    assign _4247 = _4222 ? _3291 : _3287;
    assign _4251 = _4217 ? _4250 : _4247;
    assign _4243 = _4234 ? _3285 : _3128;
    assign _4244 = _4236 ? _4243 : _3138;
    assign _4252 = _4230 ? _4251 : _4244;
    assign _4235 = _298 & _558;
    assign _4231 = _489 | _92;
    assign _4232 = _4231 | _90;
    assign _4233 = _4232 | _336;
    assign _4234 = f_sweeping & _4233;
    assign _4236 = _4234 | _4235;
    assign _4237 = _4236 | _2889;
    assign _4224 = _222 & _220;
    assign _4225 = ~ _4224;
    assign _4223 = f_image_valid & _3371;
    assign _4226 = _4223 & _4225;
    assign _4227 = ~ _4226;
    assign _4228 = _632 & _4227;
    assign _4220 = _86[1:1];
    assign _4221 = _4220 & _2067;
    assign _86 = host_lane_we;
    assign _4218 = _86[0:0];
    assign _4219 = _4218 & _2016;
    assign _4222 = _4219 | _4221;
    assign _4229 = _4222 | _4228;
    assign _87 = _698;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tw_v <= _1760;
        else
            f_tw_v <= _87;
    end
    assign _4214 = _92 | _90;
    assign _4215 = _4214 & f_tw_v;
    assign _88 = f_s1_v;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s2_v <= _1760;
        else
            f_s2_v <= _88;
    end
    assign _4210 = f_s1_v | f_s2_v;
    assign _4211 = _4210 | f_wt_v;
    assign _4209 = _92 & _662;
    assign _4212 = _4209 & _4211;
    assign _4207 = ~ _662;
    assign _90 = host_cov_re;
    assign _92 = host_cov_we;
    assign _4206 = _92 | _90;
    assign _4208 = _4206 & _4207;
    assign _4213 = _4208 | _4212;
    assign _4216 = _4213 | _4215;
    assign _4204 = ~ _662;
    assign _94 = host_two_we;
    assign _96 = host_tbl_we;
    assign _4201 = _489 | _484;
    assign _4202 = _4201 | _96;
    assign _4203 = _4202 | _94;
    assign _4205 = _4203 & _4204;
    assign _4217 = _4205 | _4216;
    assign _4230 = _4217 | _4229;
    assign _4238 = _4230 | _4237;
    assign _4253 = _4238 ? _4252 : _1768;
    assign _4255 = _4253 == _1768;
    assign _4256 = ~ _4255;
    assign _4261 = _4256 & _4260;
    assign _4269 = _4261 ? _3307 : _4259;
    assign _98 = host_err_clear;
    assign _4271 = _98 ? _1760 : _4269;
    assign _99 = _4271;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4259 <= _1760;
        else
            _4259 <= _99;
    end
    assign _4318 = _3381 ? _1760 : _4316;
    assign _3767 = ~ _103;
    assign _4273 = _1987 + _3655;
    assign _4274 = _698 ? _4273 : _1987;
    assign _4276 = _3381 ? _1938 : _4274;
    assign _101 = _4276;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1987 <= _1938;
        else
            _1987 <= _101;
    end
    assign _4283 = _1987 == _1936;
    assign _4285 = _4283 ? _3307 : tr_full;
    assign _103 = host_trace_wrap;
    assign _696 = ~ tr_full;
    assign _697 = _696 | _103;
    assign _689 = 24'b111111111111111111111111;
    assign _4279 = 24'b000000000000000000000001;
    assign _4278 = f_tr_gap + _4279;
    assign _4280 = _692 ? _4279 : _4278;
    assign _4281 = _664 ? _4280 : f_tr_gap;
    assign _104 = _4281;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tr_gap <= _700;
        else
            f_tr_gap <= _104;
    end
    assign _690 = f_tr_gap == _689;
    assign _685 = f_tr_first | _684;
    assign _691 = _685 | _690;
    assign _692 = _664 & _691;
    assign _698 = _692 & _697;
    assign _4286 = _698 ? _4285 : tr_full;
    assign _4288 = _3381 ? _1760 : _4286;
    assign _105 = _4288;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            tr_full <= _1760;
        else
            tr_full <= _105;
    end
    assign _107 = host_trace_mask;
    assign _679 = f_pins_s ^ _678;
    assign _680 = _679 & _107;
    assign _682 = _680 == _1938;
    assign _683 = ~ _682;
    assign _4290 = _664 ? _1760 : f_tr_first;
    assign _4292 = _3381 ? _3307 : _4290;
    assign _108 = _4292;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tr_first <= _1760;
        else
            f_tr_first <= _108;
    end
    assign _668 = ~ f_tr_first;
    assign _663 = ~ _662;
    assign _664 = f_tr_on & _663;
    assign _669 = _664 & _668;
    assign _684 = _669 & _683;
    assign _3766 = _684 & tr_full;
    assign _3768 = _3766 & _3767;
    assign _3764 = ~ _3763;
    assign _3758 = f_s1_v | f_wt_v;
    assign _1741 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _1739 = f_adjage0;
        1:
            _1739 = f_adjage1;
        2:
            _1739 = f_adjage2;
        default:
            _1739 = f_adjage3;
        endcase
    end
    assign _4299 = _1748 == _1755;
    assign _4295 = _1748[12:0];
    always @* begin
        case (f_winner)
        0:
            _1747 = _745;
        1:
            _1747 = _1360;
        2:
            _1747 = _1528;
        default:
            _1747 = _1746;
        endcase
    end
    always @* begin
        case (_1747)
        0:
            _1748 = f_clk0;
        1:
            _1748 = _608;
        2:
            _1748 = _576;
        default:
            _1748 = _576;
        endcase
    end
    assign _4294 = _1745 < _1748;
    assign _4297 = _4294 ? _1751 : _4295;
    assign _4300 = { f_cov_addr,
                     _4297,
                     _4299,
                     _1739 };
    assign _4301 = _3763 ? _4300 : f_wt_d;
    assign _109 = _4301;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_wt_d <= _1741;
        else
            f_wt_d <= _109;
    end
    assign _4302 = f_wt_d[24:17];
    assign _4303 = _712 ? _4302 : f_cov_addr;
    assign _110 = _4303;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s1_addr <= _1938;
        else
            f_s1_addr <= _110;
    end
    assign f_cov_addr = { _240,
                          f_winner };
    assign _1915 = f_cov_addr == f_s1_addr;
    assign _4308 = ~ f_s1_v;
    assign _4304 = ~ _712;
    assign _4305 = f_wt_v & _4304;
    assign _711 = ~ f_s1_v;
    assign _712 = f_wt_v & _711;
    assign _3761 = ~ f_wt_v;
    assign _3762 = _3761 | _712;
    assign _112 = host_cov_wait;
    assign _3760 = _3759 & _112;
    assign _3763 = _3760 & _3762;
    assign _4306 = _3763 | _4305;
    assign _113 = _4306;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_wt_v <= _1760;
        else
            f_wt_v <= _113;
    end
    assign _4307 = f_cov_fire | f_wt_v;
    assign _4309 = _4307 & _4308;
    assign _114 = _4309;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s1_v <= _1760;
        else
            f_s1_v <= _114;
    end
    assign _1910 = f_cov_fire & f_s1_v;
    assign _1916 = _1910 & _1915;
    assign _3756 = ~ _1916;
    assign _4310 = _3381 ? _222 : f_tr_on;
    assign _115 = _4310;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tr_on <= _1760;
        else
            f_tr_on <= _115;
    end
    assign _1908 = ~ f_tr_on;
    assign _1907 = _1906 & _220;
    assign f_cov_fire = _1907 & _1908;
    assign _3757 = f_cov_fire & _3756;
    assign _3759 = _3757 & _3758;
    assign f_cov_drop = _3759 & _3764;
    assign _4311 = f_cov_drop | _3768;
    assign _4316 = _4311 ? _3307 : _4314;
    assign _4319 = f_start_ok ? _4318 : _4316;
    assign _116 = _4319;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4314 <= _1760;
        else
            _4314 <= _116;
    end
    assign _4326 = _3381 ? _1760 : _4324;
    assign _3743 = _367 & _3742;
    assign _4324 = _3743 ? _3307 : _4322;
    assign _4327 = f_start_ok ? _4326 : _4324;
    assign _118 = _4327;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4322 <= _1760;
        else
            _4322 <= _118;
    end
    assign _4345 = _3381 ? _1760 : _4343;
    assign _4328 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4328;
    assign _120 = f_pkt_drop1;
    assign _4330 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4330;
    assign _121 = f_pkt_drop0;
    assign _4337 = _121 | _120;
    assign _4335 = _559 & _3632;
    assign _3725 = ~ _3724;
    assign _3718 = f_eng_wait & f_eng_push;
    assign _3726 = _3718 & _3725;
    assign _3682 = ~ _3681;
    assign _3678 = _3662 & _3677;
    assign _3683 = _3678 & _3682;
    assign _4332 = _3683 | _3726;
    assign _122 = _4332;
    assign _4333 = f_rx_push & _1111;
    assign _4334 = _4333 | _122;
    assign _4336 = _4334 | _4335;
    assign _4338 = _4336 | _4337;
    assign _4343 = _4338 ? _3307 : _4341;
    assign _4346 = f_start_ok ? _4345 : _4343;
    assign _123 = _4346;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4341 <= _1760;
        else
            _4341 <= _123;
    end
    assign _4357 = _3381 ? _1760 : _4355;
    assign _4347 = _780[61:61];
    assign _4348 = f_entry_now & _4347;
    assign _4353 = _4348 ? _3307 : _4351;
    assign _127 = host_irq_ack;
    assign _4355 = _127 ? _1760 : _4353;
    assign _4358 = f_start_ok ? _4357 : _4355;
    assign _128 = _4358;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4351 <= _1760;
        else
            _4351 <= _128;
    end
    assign _4399 = _641 & _129;
    assign _4380 = ~ f_slot;
    assign _4368 = f_policy == _3162;
    assign _4370 = _4368 ? _3307 : _130;
    assign _4366 = f_policy == _3349;
    assign _4372 = _4366 ? _3307 : _4370;
    assign _4373 = f_viol_now ? _4372 : _130;
    assign _4374 = _1906 ? _130 : _4373;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4361 <= _1760;
        else
            if (f_slot)
                _4361 <= _131;
    end
    assign _129 = _4361;
    assign _4362 = f_slot ? _129 : _132;
    assign _130 = _4362;
    assign _4364 = _626 == _1930;
    assign _4375 = _4364 ? _4374 : _130;
    assign _4377 = f_start_ok ? _1760 : _4375;
    assign _131 = _4377;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4381 <= _1760;
        else
            if (_4380)
                _4381 <= _131;
    end
    assign _132 = _4381;
    assign _4396 = ~ _4395;
    assign _134 = host_tx_wm;
    assign _4389 = { gnd,
                     _134 };
    assign _4390 = _4389 < _560;
    assign _4391 = ~ _4390;
    assign _136 = host_tx_wm_en;
    assign _4392 = _136 & _4391;
    assign _4384 = 5'b00001;
    assign _4382 = 5'b00000;
    assign _138 = host_rx_wm;
    assign _4383 = _138 == _4382;
    assign _4385 = _4383 ? _4384 : _138;
    assign _4386 = { gnd,
                     _4385 };
    assign _4387 = f_rx_rc < _4386;
    assign _4388 = ~ _4387;
    assign _4393 = _4388 | _4392;
    assign _4397 = _4393 | _4396;
    assign _4398 = _4397 | _132;
    assign _4400 = _4398 | _4399;
    assign _4401 = _4400 | _4351;
    assign _141 = ram_cov_rdata;
    assign _4402 = ~ f_sweeping;
    assign _4403 = _662 & _4402;
    assign _4405 = _4403 ? _141 : _3981;
    assign _4993 = _4410 == _3162;
    assign _4994 = _4407 & _4993;
    assign _4991 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4995 <= _4991;
        else
            if (_4994)
                _4995 <= _178;
    end
    assign _4987 = _4410 == _1930;
    assign _4988 = _4407 & _4987;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4989 <= _4991;
        else
            if (_4988)
                _4989 <= _178;
    end
    assign _4981 = _4410 == _1929;
    assign _4982 = _4407 & _4981;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4983 <= _4991;
        else
            if (_4982)
                _4983 <= _178;
    end
    assign _4412 = _4410 + _1929;
    assign _4413 = _4407 ? _4412 : _4410;
    assign _144 = _4413;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4410 <= _3349;
        else
            _4410 <= _144;
    end
    assign _4975 = _4410 == _3349;
    assign _4976 = _4407 & _4975;
    assign _4948 = _4835 - _4943;
    assign _4421 = 28'b0000000000000000000000000000;
    assign _4423 = 28'b0000000000000000000000000001;
    assign _4424 = ts_hi_m1_n - _4423;
    assign _4417 = ts_reg[3:0];
    assign _4419 = _4417 == _3394;
    assign _4425 = _4419 ? _4424 : ts_hi_m1_n;
    assign _145 = _4425;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            ts_hi_m1_n <= _4421;
        else
            ts_hi_m1_n <= _145;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4945 = ts_reg[31:4];
    assign _4942 = { _4940,
                     gnd };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4450 <= _1768;
        else
            _4450 <= _4447;
    end
    assign _4440 = _147 + _3296;
    assign _4436 = _147 == _3138;
    assign _4437 = ~ _4436;
    assign _4434 = _244[0:0];
    assign _4438 = _4434 & _4437;
    assign _4441 = _4438 ? _4440 : _147;
    assign _4431 = _244[0:0];
    assign _4432 = ~ _4431;
    assign _4429 = f_changed[0:0];
    assign _4428 = f_chg_now[0:0];
    assign _4430 = _4428 & _4429;
    assign _4433 = _4430 & _4432;
    assign _4443 = _4433 ? _3296 : _4441;
    assign _4427 = _626 == _1929;
    assign _4444 = _4427 ? _4443 : _147;
    assign _146 = _4444;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4447 <= _1768;
        else
            _4447 <= _146;
    end
    assign _4451 = _641 ? _4450 : _4447;
    assign _147 = _4451;
    assign _4933 = _244[0:0];
    assign _4935 = _4933 ? _147 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4475 <= _1768;
        else
            _4475 <= _4472;
    end
    assign _4465 = _149 + _3296;
    assign _4461 = _149 == _3138;
    assign _4462 = ~ _4461;
    assign _4459 = _244[1:1];
    assign _4463 = _4459 & _4462;
    assign _4466 = _4463 ? _4465 : _149;
    assign _4456 = _244[1:1];
    assign _4457 = ~ _4456;
    assign _4454 = f_changed[1:1];
    assign _4453 = f_chg_now[1:1];
    assign _4455 = _4453 & _4454;
    assign _4458 = _4455 & _4457;
    assign _4468 = _4458 ? _3296 : _4466;
    assign _4452 = _626 == _1929;
    assign _4469 = _4452 ? _4468 : _149;
    assign _148 = _4469;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4472 <= _1768;
        else
            _4472 <= _148;
    end
    assign _4476 = _641 ? _4475 : _4472;
    assign _149 = _4476;
    assign _4930 = _244[1:1];
    assign _4932 = _4930 ? _149 : _1768;
    assign _4936 = _4892 ? _4935 : _4932;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4500 <= _1768;
        else
            _4500 <= _4497;
    end
    assign _4490 = _151 + _3296;
    assign _4486 = _151 == _3138;
    assign _4487 = ~ _4486;
    assign _4484 = _244[2:2];
    assign _4488 = _4484 & _4487;
    assign _4491 = _4488 ? _4490 : _151;
    assign _4481 = _244[2:2];
    assign _4482 = ~ _4481;
    assign _4479 = f_changed[2:2];
    assign _4478 = f_chg_now[2:2];
    assign _4480 = _4478 & _4479;
    assign _4483 = _4480 & _4482;
    assign _4493 = _4483 ? _3296 : _4491;
    assign _4477 = _626 == _1929;
    assign _4494 = _4477 ? _4493 : _151;
    assign _150 = _4494;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4497 <= _1768;
        else
            _4497 <= _150;
    end
    assign _4501 = _641 ? _4500 : _4497;
    assign _151 = _4501;
    assign _4926 = _244[2:2];
    assign _4928 = _4926 ? _151 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4525 <= _1768;
        else
            _4525 <= _4522;
    end
    assign _4515 = _153 + _3296;
    assign _4511 = _153 == _3138;
    assign _4512 = ~ _4511;
    assign _4509 = _244[3:3];
    assign _4513 = _4509 & _4512;
    assign _4516 = _4513 ? _4515 : _153;
    assign _4506 = _244[3:3];
    assign _4507 = ~ _4506;
    assign _4504 = f_changed[3:3];
    assign _4503 = f_chg_now[3:3];
    assign _4505 = _4503 & _4504;
    assign _4508 = _4505 & _4507;
    assign _4518 = _4508 ? _3296 : _4516;
    assign _4502 = _626 == _1929;
    assign _4519 = _4502 ? _4518 : _153;
    assign _152 = _4519;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4522 <= _1768;
        else
            _4522 <= _152;
    end
    assign _4526 = _641 ? _4525 : _4522;
    assign _153 = _4526;
    assign _4923 = _244[3:3];
    assign _4925 = _4923 ? _153 : _1768;
    assign _4929 = _4895 ? _4928 : _4925;
    assign _4937 = _4894 ? _4936 : _4929;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4550 <= _1768;
        else
            _4550 <= _4547;
    end
    assign _4540 = _155 + _3296;
    assign _4536 = _155 == _3138;
    assign _4537 = ~ _4536;
    assign _4534 = _244[4:4];
    assign _4538 = _4534 & _4537;
    assign _4541 = _4538 ? _4540 : _155;
    assign _4531 = _244[4:4];
    assign _4532 = ~ _4531;
    assign _4529 = f_changed[4:4];
    assign _4528 = f_chg_now[4:4];
    assign _4530 = _4528 & _4529;
    assign _4533 = _4530 & _4532;
    assign _4543 = _4533 ? _3296 : _4541;
    assign _4527 = _626 == _1929;
    assign _4544 = _4527 ? _4543 : _155;
    assign _154 = _4544;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4547 <= _1768;
        else
            _4547 <= _154;
    end
    assign _4551 = _641 ? _4550 : _4547;
    assign _155 = _4551;
    assign _4918 = _244[4:4];
    assign _4920 = _4918 ? _155 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4575 <= _1768;
        else
            _4575 <= _4572;
    end
    assign _4565 = _157 + _3296;
    assign _4561 = _157 == _3138;
    assign _4562 = ~ _4561;
    assign _4559 = _244[5:5];
    assign _4563 = _4559 & _4562;
    assign _4566 = _4563 ? _4565 : _157;
    assign _4556 = _244[5:5];
    assign _4557 = ~ _4556;
    assign _4554 = f_changed[5:5];
    assign _4553 = f_chg_now[5:5];
    assign _4555 = _4553 & _4554;
    assign _4558 = _4555 & _4557;
    assign _4568 = _4558 ? _3296 : _4566;
    assign _4552 = _626 == _1929;
    assign _4569 = _4552 ? _4568 : _157;
    assign _156 = _4569;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4572 <= _1768;
        else
            _4572 <= _156;
    end
    assign _4576 = _641 ? _4575 : _4572;
    assign _157 = _4576;
    assign _4915 = _244[5:5];
    assign _4917 = _4915 ? _157 : _1768;
    assign _4921 = _4899 ? _4920 : _4917;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4600 <= _1768;
        else
            _4600 <= _4597;
    end
    assign _4590 = _159 + _3296;
    assign _4586 = _159 == _3138;
    assign _4587 = ~ _4586;
    assign _4584 = _244[6:6];
    assign _4588 = _4584 & _4587;
    assign _4591 = _4588 ? _4590 : _159;
    assign _4581 = _244[6:6];
    assign _4582 = ~ _4581;
    assign _4579 = f_changed[6:6];
    assign _4578 = f_chg_now[6:6];
    assign _4580 = _4578 & _4579;
    assign _4583 = _4580 & _4582;
    assign _4593 = _4583 ? _3296 : _4591;
    assign _4577 = _626 == _1929;
    assign _4594 = _4577 ? _4593 : _159;
    assign _158 = _4594;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4597 <= _1768;
        else
            _4597 <= _158;
    end
    assign _4601 = _641 ? _4600 : _4597;
    assign _159 = _4601;
    assign _4911 = _244[6:6];
    assign _4913 = _4911 ? _159 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4625 <= _1768;
        else
            _4625 <= _4622;
    end
    assign _4615 = _161 + _3296;
    assign _4611 = _161 == _3138;
    assign _4612 = ~ _4611;
    assign _4609 = _244[7:7];
    assign _4613 = _4609 & _4612;
    assign _4616 = _4613 ? _4615 : _161;
    assign _4606 = _244[7:7];
    assign _4607 = ~ _4606;
    assign _4604 = f_changed[7:7];
    assign _4603 = f_chg_now[7:7];
    assign _4605 = _4603 & _4604;
    assign _4608 = _4605 & _4607;
    assign _4618 = _4608 ? _3296 : _4616;
    assign _4602 = _626 == _1929;
    assign _4619 = _4602 ? _4618 : _161;
    assign _160 = _4619;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4622 <= _1768;
        else
            _4622 <= _160;
    end
    assign _4626 = _641 ? _4625 : _4622;
    assign _161 = _4626;
    assign _4908 = _244[7:7];
    assign _4910 = _4908 ? _161 : _1768;
    assign _4914 = _4902 ? _4913 : _4910;
    assign _4922 = _4901 ? _4921 : _4914;
    assign _4938 = _4898 ? _4937 : _4922;
    assign _4903 = _1334[7:7];
    assign _4902 = _1334[6:6];
    assign _4904 = _4902 | _4903;
    assign _4900 = _1334[5:5];
    assign _4899 = _1334[4:4];
    assign _4901 = _4899 | _4900;
    assign _4905 = _4901 | _4904;
    assign _4896 = _1334[3:3];
    assign _4895 = _1334[2:2];
    assign _4897 = _4895 | _4896;
    assign _4893 = _1334[1:1];
    assign _4892 = _1334[0:0];
    assign _4894 = _4892 | _4893;
    assign _4898 = _4894 | _4897;
    assign _4906 = _4898 | _4905;
    assign _4939 = _4906 ? _4938 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4651 <= _1768;
        else
            _4651 <= _4648;
    end
    assign _4641 = _163 + _3296;
    assign _4637 = _163 == _3138;
    assign _4638 = ~ _4637;
    assign _4635 = f_changed[0:0];
    assign _4639 = _4635 & _4638;
    assign _4642 = _4639 ? _4641 : _163;
    assign _4632 = f_changed[0:0];
    assign _4633 = ~ _4632;
    assign _4631 = f_chg_now[0:0];
    assign _4634 = _4631 & _4633;
    assign _4644 = _4634 ? _3296 : _4642;
    assign _4628 = _626 == _1930;
    assign _4630 = _4628 ? _1768 : _163;
    assign _4627 = _626 == _1929;
    assign _4645 = _4627 ? _4644 : _4630;
    assign _162 = _4645;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4648 <= _1768;
        else
            _4648 <= _162;
    end
    assign _4652 = _641 ? _4651 : _4648;
    assign _163 = _4652;
    assign _4881 = f_watch[0:0];
    assign _4880 = f_changed[0:0];
    assign _4882 = _4880 & _4881;
    assign _4884 = _4882 ? _163 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4677 <= _1768;
        else
            _4677 <= _4674;
    end
    assign _4667 = _165 + _3296;
    assign _4663 = _165 == _3138;
    assign _4664 = ~ _4663;
    assign _4661 = f_changed[1:1];
    assign _4665 = _4661 & _4664;
    assign _4668 = _4665 ? _4667 : _165;
    assign _4658 = f_changed[1:1];
    assign _4659 = ~ _4658;
    assign _4657 = f_chg_now[1:1];
    assign _4660 = _4657 & _4659;
    assign _4670 = _4660 ? _3296 : _4668;
    assign _4654 = _626 == _1930;
    assign _4656 = _4654 ? _1768 : _165;
    assign _4653 = _626 == _1929;
    assign _4671 = _4653 ? _4670 : _4656;
    assign _164 = _4671;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4674 <= _1768;
        else
            _4674 <= _164;
    end
    assign _4678 = _641 ? _4677 : _4674;
    assign _165 = _4678;
    assign _4876 = f_watch[1:1];
    assign _4875 = f_changed[1:1];
    assign _4877 = _4875 & _4876;
    assign _4879 = _4877 ? _165 : _1768;
    assign _4885 = _4879 < _4884;
    assign _4886 = _4885 ? _4884 : _4879;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4703 <= _1768;
        else
            _4703 <= _4700;
    end
    assign _4693 = _167 + _3296;
    assign _4689 = _167 == _3138;
    assign _4690 = ~ _4689;
    assign _4687 = f_changed[2:2];
    assign _4691 = _4687 & _4690;
    assign _4694 = _4691 ? _4693 : _167;
    assign _4684 = f_changed[2:2];
    assign _4685 = ~ _4684;
    assign _4683 = f_chg_now[2:2];
    assign _4686 = _4683 & _4685;
    assign _4696 = _4686 ? _3296 : _4694;
    assign _4680 = _626 == _1930;
    assign _4682 = _4680 ? _1768 : _167;
    assign _4679 = _626 == _1929;
    assign _4697 = _4679 ? _4696 : _4682;
    assign _166 = _4697;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4700 <= _1768;
        else
            _4700 <= _166;
    end
    assign _4704 = _641 ? _4703 : _4700;
    assign _167 = _4704;
    assign _4869 = f_watch[2:2];
    assign _4868 = f_changed[2:2];
    assign _4870 = _4868 & _4869;
    assign _4872 = _4870 ? _167 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4729 <= _1768;
        else
            _4729 <= _4726;
    end
    assign _4719 = _169 + _3296;
    assign _4715 = _169 == _3138;
    assign _4716 = ~ _4715;
    assign _4713 = f_changed[3:3];
    assign _4717 = _4713 & _4716;
    assign _4720 = _4717 ? _4719 : _169;
    assign _4710 = f_changed[3:3];
    assign _4711 = ~ _4710;
    assign _4709 = f_chg_now[3:3];
    assign _4712 = _4709 & _4711;
    assign _4722 = _4712 ? _3296 : _4720;
    assign _4706 = _626 == _1930;
    assign _4708 = _4706 ? _1768 : _169;
    assign _4705 = _626 == _1929;
    assign _4723 = _4705 ? _4722 : _4708;
    assign _168 = _4723;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4726 <= _1768;
        else
            _4726 <= _168;
    end
    assign _4730 = _641 ? _4729 : _4726;
    assign _169 = _4730;
    assign _4864 = f_watch[3:3];
    assign _4863 = f_changed[3:3];
    assign _4865 = _4863 & _4864;
    assign _4867 = _4865 ? _169 : _1768;
    assign _4873 = _4867 < _4872;
    assign _4874 = _4873 ? _4872 : _4867;
    assign _4887 = _4874 < _4886;
    assign _4888 = _4887 ? _4886 : _4874;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4755 <= _1768;
        else
            _4755 <= _4752;
    end
    assign _4745 = _171 + _3296;
    assign _4741 = _171 == _3138;
    assign _4742 = ~ _4741;
    assign _4739 = f_changed[4:4];
    assign _4743 = _4739 & _4742;
    assign _4746 = _4743 ? _4745 : _171;
    assign _4736 = f_changed[4:4];
    assign _4737 = ~ _4736;
    assign _4735 = f_chg_now[4:4];
    assign _4738 = _4735 & _4737;
    assign _4748 = _4738 ? _3296 : _4746;
    assign _4732 = _626 == _1930;
    assign _4734 = _4732 ? _1768 : _171;
    assign _4731 = _626 == _1929;
    assign _4749 = _4731 ? _4748 : _4734;
    assign _170 = _4749;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4752 <= _1768;
        else
            _4752 <= _170;
    end
    assign _4756 = _641 ? _4755 : _4752;
    assign _171 = _4756;
    assign _4855 = f_watch[4:4];
    assign _4854 = f_changed[4:4];
    assign _4856 = _4854 & _4855;
    assign _4858 = _4856 ? _171 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4781 <= _1768;
        else
            _4781 <= _4778;
    end
    assign _4771 = _173 + _3296;
    assign _4767 = _173 == _3138;
    assign _4768 = ~ _4767;
    assign _4765 = f_changed[5:5];
    assign _4769 = _4765 & _4768;
    assign _4772 = _4769 ? _4771 : _173;
    assign _4762 = f_changed[5:5];
    assign _4763 = ~ _4762;
    assign _4761 = f_chg_now[5:5];
    assign _4764 = _4761 & _4763;
    assign _4774 = _4764 ? _3296 : _4772;
    assign _4758 = _626 == _1930;
    assign _4760 = _4758 ? _1768 : _173;
    assign _4757 = _626 == _1929;
    assign _4775 = _4757 ? _4774 : _4760;
    assign _172 = _4775;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4778 <= _1768;
        else
            _4778 <= _172;
    end
    assign _4782 = _641 ? _4781 : _4778;
    assign _173 = _4782;
    assign _4850 = f_watch[5:5];
    assign _4849 = f_changed[5:5];
    assign _4851 = _4849 & _4850;
    assign _4853 = _4851 ? _173 : _1768;
    assign _4859 = _4853 < _4858;
    assign _4860 = _4859 ? _4858 : _4853;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4807 <= _1768;
        else
            _4807 <= _4804;
    end
    assign _4797 = _175 + _3296;
    assign _4793 = _175 == _3138;
    assign _4794 = ~ _4793;
    assign _4791 = f_changed[6:6];
    assign _4795 = _4791 & _4794;
    assign _4798 = _4795 ? _4797 : _175;
    assign _4788 = f_changed[6:6];
    assign _4789 = ~ _4788;
    assign _4787 = f_chg_now[6:6];
    assign _4790 = _4787 & _4789;
    assign _4800 = _4790 ? _3296 : _4798;
    assign _4784 = _626 == _1930;
    assign _4786 = _4784 ? _1768 : _175;
    assign _4783 = _626 == _1929;
    assign _4801 = _4783 ? _4800 : _4786;
    assign _174 = _4801;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4804 <= _1768;
        else
            _4804 <= _174;
    end
    assign _4808 = _641 ? _4807 : _4804;
    assign _175 = _4808;
    assign _4843 = f_watch[6:6];
    assign _4842 = f_changed[6:6];
    assign _4844 = _4842 & _4843;
    assign _4846 = _4844 ? _175 : _1768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4833 <= _1768;
        else
            _4833 <= _4830;
    end
    assign _4823 = _177 + _3296;
    assign _4819 = _177 == _3138;
    assign _4820 = ~ _4819;
    assign _4817 = f_changed[7:7];
    assign _4821 = _4817 & _4820;
    assign _4824 = _4821 ? _4823 : _177;
    assign _4814 = f_changed[7:7];
    assign _4815 = ~ _4814;
    assign _4813 = f_chg_now[7:7];
    assign _4816 = _4813 & _4815;
    assign _4826 = _4816 ? _3296 : _4824;
    assign _4810 = _626 == _1930;
    assign _4812 = _4810 ? _1768 : _177;
    assign _4809 = _626 == _1929;
    assign _4827 = _4809 ? _4826 : _4812;
    assign _176 = _4827;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4830 <= _1768;
        else
            _4830 <= _176;
    end
    assign _4834 = _641 ? _4833 : _4830;
    assign _177 = _4834;
    assign _4838 = f_watch[7:7];
    assign _4837 = f_changed[7:7];
    assign _4839 = _4837 & _4838;
    assign _4841 = _4839 ? _177 : _1768;
    assign _4847 = _4841 < _4846;
    assign _4848 = _4847 ? _4846 : _4841;
    assign _4861 = _4848 < _4860;
    assign _4862 = _4861 ? _4860 : _4848;
    assign _4889 = _4862 < _4888;
    assign _4890 = _4889 ? _4888 : _4862;
    assign _4891 = f_unexp_now ? _4890 : _1768;
    assign _4940 = f_amb_now ? _4939 : _4891;
    assign _4941 = { gnd,
                     _4940 };
    assign _4943 = _641 ? _4942 : _4941;
    assign _4835 = ts_reg[3:0];
    assign _4944 = _4835 < _4943;
    assign _4947 = _4944 ? ts_hi_m1 : _4945;
    assign _4949 = { _4947,
                     _4948 };
    assign _4950 = { _4949,
                     _240,
                     _3985,
                     f_pins_s };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4953 <= _4991;
        else
            _4953 <= _4950;
    end
    assign _178 = _4953;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4977 <= _4991;
        else
            if (_4976)
                _4977 <= _178;
    end
    assign _4970 = _4968 + _1929;
    assign _4960 = _179 + _3296;
    assign _4958 = _179 - _3296;
    assign _4961 = _4407 ? _4960 : _4958;
    assign _3742 = _179 == _3287;
    assign _4406 = ~ _3742;
    assign _4407 = _367 & _4406;
    assign _4956 = _4407 ^ _4955;
    assign _4962 = _4956 ? _4961 : _179;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4965 <= _1768;
        else
            _4965 <= _4962;
    end
    assign _179 = _4965;
    assign _4395 = _179 == _1768;
    assign _4954 = ~ _4395;
    assign _181 = host_vlog_pop;
    assign _4955 = _181 & _4954;
    assign _4971 = _4955 ? _4970 : _4968;
    assign _182 = _4971;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4968 <= _3349;
        else
            _4968 <= _182;
    end
    always @* begin
        case (_4968)
        0:
            _4996 = _4977;
        1:
            _4996 = _4983;
        2:
            _4996 = _4989;
        default:
            _4996 = _4995;
        endcase
    end
    assign _5208 = 5'b11111;
    assign _5209 = _185 == _5208;
    assign _5210 = _5002 & _5209;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5211 <= _1938;
        else
            if (_5210)
                _5211 <= _371;
    end
    assign _5202 = 5'b11110;
    assign _5203 = _185 == _5202;
    assign _5204 = _5002 & _5203;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5205 <= _1938;
        else
            if (_5204)
                _5205 <= _371;
    end
    assign _5196 = 5'b11101;
    assign _5197 = _185 == _5196;
    assign _5198 = _5002 & _5197;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5199 <= _1938;
        else
            if (_5198)
                _5199 <= _371;
    end
    assign _5190 = 5'b11100;
    assign _5191 = _185 == _5190;
    assign _5192 = _5002 & _5191;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5193 <= _1938;
        else
            if (_5192)
                _5193 <= _371;
    end
    assign _5184 = 5'b11011;
    assign _5185 = _185 == _5184;
    assign _5186 = _5002 & _5185;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5187 <= _1938;
        else
            if (_5186)
                _5187 <= _371;
    end
    assign _5178 = 5'b11010;
    assign _5179 = _185 == _5178;
    assign _5180 = _5002 & _5179;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5181 <= _1938;
        else
            if (_5180)
                _5181 <= _371;
    end
    assign _5172 = 5'b11001;
    assign _5173 = _185 == _5172;
    assign _5174 = _5002 & _5173;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5175 <= _1938;
        else
            if (_5174)
                _5175 <= _371;
    end
    assign _5166 = 5'b11000;
    assign _5167 = _185 == _5166;
    assign _5168 = _5002 & _5167;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5169 <= _1938;
        else
            if (_5168)
                _5169 <= _371;
    end
    assign _5160 = 5'b10111;
    assign _5161 = _185 == _5160;
    assign _5162 = _5002 & _5161;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5163 <= _1938;
        else
            if (_5162)
                _5163 <= _371;
    end
    assign _5154 = 5'b10110;
    assign _5155 = _185 == _5154;
    assign _5156 = _5002 & _5155;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5157 <= _1938;
        else
            if (_5156)
                _5157 <= _371;
    end
    assign _5148 = 5'b10101;
    assign _5149 = _185 == _5148;
    assign _5150 = _5002 & _5149;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5151 <= _1938;
        else
            if (_5150)
                _5151 <= _371;
    end
    assign _5142 = 5'b10100;
    assign _5143 = _185 == _5142;
    assign _5144 = _5002 & _5143;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5145 <= _1938;
        else
            if (_5144)
                _5145 <= _371;
    end
    assign _5136 = 5'b10011;
    assign _5137 = _185 == _5136;
    assign _5138 = _5002 & _5137;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5139 <= _1938;
        else
            if (_5138)
                _5139 <= _371;
    end
    assign _5130 = 5'b10010;
    assign _5131 = _185 == _5130;
    assign _5132 = _5002 & _5131;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5133 <= _1938;
        else
            if (_5132)
                _5133 <= _371;
    end
    assign _5124 = 5'b10001;
    assign _5125 = _185 == _5124;
    assign _5126 = _5002 & _5125;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5127 <= _1938;
        else
            if (_5126)
                _5127 <= _371;
    end
    assign _5118 = 5'b10000;
    assign _5119 = _185 == _5118;
    assign _5120 = _5002 & _5119;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5121 <= _1938;
        else
            if (_5120)
                _5121 <= _371;
    end
    assign _5112 = 5'b01111;
    assign _5113 = _185 == _5112;
    assign _5114 = _5002 & _5113;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5115 <= _1938;
        else
            if (_5114)
                _5115 <= _371;
    end
    assign _5106 = 5'b01110;
    assign _5107 = _185 == _5106;
    assign _5108 = _5002 & _5107;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5109 <= _1938;
        else
            if (_5108)
                _5109 <= _371;
    end
    assign _5100 = 5'b01101;
    assign _5101 = _185 == _5100;
    assign _5102 = _5002 & _5101;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5103 <= _1938;
        else
            if (_5102)
                _5103 <= _371;
    end
    assign _5094 = 5'b01100;
    assign _5095 = _185 == _5094;
    assign _5096 = _5002 & _5095;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5097 <= _1938;
        else
            if (_5096)
                _5097 <= _371;
    end
    assign _5088 = 5'b01011;
    assign _5089 = _185 == _5088;
    assign _5090 = _5002 & _5089;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5091 <= _1938;
        else
            if (_5090)
                _5091 <= _371;
    end
    assign _5082 = 5'b01010;
    assign _5083 = _185 == _5082;
    assign _5084 = _5002 & _5083;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5085 <= _1938;
        else
            if (_5084)
                _5085 <= _371;
    end
    assign _5076 = 5'b01001;
    assign _5077 = _185 == _5076;
    assign _5078 = _5002 & _5077;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5079 <= _1938;
        else
            if (_5078)
                _5079 <= _371;
    end
    assign _5070 = 5'b01000;
    assign _5071 = _185 == _5070;
    assign _5072 = _5002 & _5071;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5073 <= _1938;
        else
            if (_5072)
                _5073 <= _371;
    end
    assign _5064 = 5'b00111;
    assign _5065 = _185 == _5064;
    assign _5066 = _5002 & _5065;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5067 <= _1938;
        else
            if (_5066)
                _5067 <= _371;
    end
    assign _5058 = 5'b00110;
    assign _5059 = _185 == _5058;
    assign _5060 = _5002 & _5059;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5061 <= _1938;
        else
            if (_5060)
                _5061 <= _371;
    end
    assign _5052 = 5'b00101;
    assign _5053 = _185 == _5052;
    assign _5054 = _5002 & _5053;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5055 <= _1938;
        else
            if (_5054)
                _5055 <= _371;
    end
    assign _5046 = 5'b00100;
    assign _5047 = _185 == _5046;
    assign _5048 = _5002 & _5047;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5049 <= _1938;
        else
            if (_5048)
                _5049 <= _371;
    end
    assign _5040 = 5'b00011;
    assign _5041 = _185 == _5040;
    assign _5042 = _5002 & _5041;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5043 <= _1938;
        else
            if (_5042)
                _5043 <= _371;
    end
    assign _5034 = 5'b00010;
    assign _5035 = _185 == _5034;
    assign _5036 = _5002 & _5035;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5037 <= _1938;
        else
            if (_5036)
                _5037 <= _371;
    end
    assign _5029 = _185 == _4384;
    assign _5030 = _5002 & _5029;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5031 <= _1938;
        else
            if (_5030)
                _5031 <= _371;
    end
    assign _5009 = f_rx_rc[4:0];
    assign _5010 = _5008 + _5009;
    assign _5004 = _185 + _4384;
    assign _5005 = _5002 ? _5004 : _185;
    assign _5011 = _368 ? _5010 : _5005;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5014 <= _4382;
        else
            _5014 <= _5011;
    end
    assign _185 = _5014;
    assign _5023 = _185 == _4382;
    assign _5024 = _5002 & _5023;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5025 <= _1938;
        else
            if (_5024)
                _5025 <= _371;
    end
    assign _5018 = _5008 + _4384;
    assign _5019 = _5016 ? _5018 : _5008;
    assign _186 = _5019;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5008 <= _4382;
        else
            _5008 <= _186;
    end
    always @* begin
        case (_5008)
        0:
            _5212 = _5025;
        1:
            _5212 = _5031;
        2:
            _5212 = _5037;
        3:
            _5212 = _5043;
        4:
            _5212 = _5049;
        5:
            _5212 = _5055;
        6:
            _5212 = _5061;
        7:
            _5212 = _5067;
        8:
            _5212 = _5073;
        9:
            _5212 = _5079;
        10:
            _5212 = _5085;
        11:
            _5212 = _5091;
        12:
            _5212 = _5097;
        13:
            _5212 = _5103;
        14:
            _5212 = _5109;
        15:
            _5212 = _5115;
        16:
            _5212 = _5121;
        17:
            _5212 = _5127;
        18:
            _5212 = _5133;
        19:
            _5212 = _5139;
        20:
            _5212 = _5145;
        21:
            _5212 = _5151;
        22:
            _5212 = _5157;
        23:
            _5212 = _5163;
        24:
            _5212 = _5169;
        25:
            _5212 = _5175;
        26:
            _5212 = _5181;
        27:
            _5212 = _5187;
        28:
            _5212 = _5193;
        29:
            _5212 = _5199;
        30:
            _5212 = _5205;
        default:
            _5212 = _5211;
        endcase
    end
    assign _5213 = 32'b00000000000000000000000000000001;
    assign _5214 = ts_reg + _5213;
    assign _190 = _5214;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            ts_reg <= _3981;
        else
            ts_reg <= _190;
    end
    assign _3983 = { _3966,
                     f_unexp_now };
    assign _3985 = f_amb_now ? _3349 : _3983;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3988 <= _3349;
        else
            _3988 <= _3985;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3978 <= _1760;
        else
            _3978 <= f_viol_now;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3991 <= _3349;
        else
            _3991 <= f_winner;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3955 <= _1760;
        else
            _3955 <= _1906;
    end
    assign _5221 = f_slot ? _3341 : _600;
    assign _5220 = f_slot ? _3337 : _580;
    assign _5219 = f_slot ? _3333 : _578;
    assign _5218 = f_slot ? _3329 : _621;
    assign _5222 = { _5218,
                     _5219,
                     _5220,
                     _5221 };
    assign _5223 = _5222[63:0];
    assign _5224 = _5223[60:60];
    assign _5215 = f_slot ? _658 : _626;
    assign _5217 = _5215 == _1930;
    assign _5225 = _5217 & _5224;
    assign _5226 = f_slot ? _3316 : _240;
    assign _5227 = f_slot ? _658 : _626;
    assign _5229 = _5227 == _1929;
    assign _5230 = f_slot ? _658 : _626;
    assign _5232 = _5230 == _3349;
    assign _5233 = ~ _5232;
    assign _5264 = _206 & _3895;
    assign _5265 = ~ _5264;
    assign _3922 = ~ _3920;
    assign _3923 = _3922 & _200;
    assign _5250 = _780[23:16];
    assign _5248 = _1328[86:79];
    assign _5247 = _1322[86:79];
    assign _5246 = _1316[86:79];
    assign _5245 = _716[86:79];
    always @* begin
        case (f_winner)
        0:
            _5249 = _5245;
        1:
            _5249 = _5246;
        2:
            _5249 = _5247;
        default:
            _5249 = _5248;
        endcase
    end
    assign _5251 = f_entry_now ? _5250 : _5249;
    assign _5252 = _5251 & f_a_mask;
    assign _5243 = ~ f_a_mask;
    assign _5244 = _201 & _5243;
    assign _5253 = _5244 | _5252;
    assign _5255 = _5253 | _5254;
    assign _5236 = ~ f_slot;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5237 <= _1938;
        else
            if (_5236)
                _5237 <= _202;
    end
    assign _200 = _5237;
    assign _5238 = f_slot ? _203 : _200;
    assign _201 = _5238;
    assign _5256 = _5241 ? _5255 : _201;
    assign _5258 = f_stop_me ? _1938 : _5256;
    assign _5260 = f_start_ok ? _1938 : _5258;
    assign _202 = _5260;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5263 <= _1938;
        else
            if (f_slot)
                _5263 <= _202;
    end
    assign _203 = _5263;
    assign _3917 = { _641,
                     _641 };
    assign _3918 = { _3917,
                     _3917 };
    assign _3919 = { _3918,
                     _3918 };
    assign _3920 = _643 & _3919;
    assign _3921 = _3920 & _203;
    assign f_poe = _3921 | _3923;
    assign _5266 = f_poe & _5265;
    assign _206 = host_open_drain;
    assign _8148 = ~ _206;
    always @* begin
        case (_3884)
        0:
            _3893 = f_lane0_ck;
        1:
            _3893 = f_lane1_ck;
        default:
            _3893 = _3885;
        endcase
    end
    assign _3891 = f_lane1_out & _3885;
    assign _3890 = ~ f_lane1_out;
    assign _3888 = ~ f_lane0_out;
    assign _3889 = _3888 & _3885;
    assign _3887 = f_lane0_out & _3885;
    assign _3886 = ~ f_lane0_out;
    assign _3885 = f_pout[0:0];
    assign _3884 = _645[2:0];
    always @* begin
        case (_3884)
        0:
            _3892 = _3885;
        1:
            _3892 = f_lane0_out;
        2:
            _3892 = _3886;
        3:
            _3892 = _3887;
        4:
            _3892 = _3889;
        5:
            _3892 = f_lane1_out;
        6:
            _3892 = _3890;
        default:
            _3892 = _3891;
        endcase
    end
    assign _3883 = _647[0:0];
    assign _3894 = _3883 ? _3893 : _3892;
    always @* begin
        case (_3872)
        0:
            _3881 = f_lane0_ck;
        1:
            _3881 = f_lane1_ck;
        default:
            _3881 = _3873;
        endcase
    end
    assign _3879 = f_lane1_out & _3873;
    assign _3878 = ~ f_lane1_out;
    assign _3876 = ~ f_lane0_out;
    assign _3877 = _3876 & _3873;
    assign _3875 = f_lane0_out & _3873;
    assign _3874 = ~ f_lane0_out;
    assign _3873 = f_pout[1:1];
    assign _3872 = _645[5:3];
    always @* begin
        case (_3872)
        0:
            _3880 = _3873;
        1:
            _3880 = f_lane0_out;
        2:
            _3880 = _3874;
        3:
            _3880 = _3875;
        4:
            _3880 = _3877;
        5:
            _3880 = f_lane1_out;
        6:
            _3880 = _3878;
        default:
            _3880 = _3879;
        endcase
    end
    assign _3871 = _647[1:1];
    assign _3882 = _3871 ? _3881 : _3880;
    always @* begin
        case (_3860)
        0:
            _3869 = f_lane0_ck;
        1:
            _3869 = f_lane1_ck;
        default:
            _3869 = _3861;
        endcase
    end
    assign _3867 = f_lane1_out & _3861;
    assign _3866 = ~ f_lane1_out;
    assign _3864 = ~ f_lane0_out;
    assign _3865 = _3864 & _3861;
    assign _3863 = f_lane0_out & _3861;
    assign _3862 = ~ f_lane0_out;
    assign _3861 = f_pout[2:2];
    assign _3860 = _645[8:6];
    always @* begin
        case (_3860)
        0:
            _3868 = _3861;
        1:
            _3868 = f_lane0_out;
        2:
            _3868 = _3862;
        3:
            _3868 = _3863;
        4:
            _3868 = _3865;
        5:
            _3868 = f_lane1_out;
        6:
            _3868 = _3866;
        default:
            _3868 = _3867;
        endcase
    end
    assign _3859 = _647[2:2];
    assign _3870 = _3859 ? _3869 : _3868;
    always @* begin
        case (_3848)
        0:
            _3857 = f_lane0_ck;
        1:
            _3857 = f_lane1_ck;
        default:
            _3857 = _3849;
        endcase
    end
    assign _3855 = f_lane1_out & _3849;
    assign _3854 = ~ f_lane1_out;
    assign _3852 = ~ f_lane0_out;
    assign _3853 = _3852 & _3849;
    assign _3851 = f_lane0_out & _3849;
    assign _3850 = ~ f_lane0_out;
    assign _3849 = f_pout[3:3];
    assign _3848 = _645[11:9];
    always @* begin
        case (_3848)
        0:
            _3856 = _3849;
        1:
            _3856 = f_lane0_out;
        2:
            _3856 = _3850;
        3:
            _3856 = _3851;
        4:
            _3856 = _3853;
        5:
            _3856 = f_lane1_out;
        6:
            _3856 = _3854;
        default:
            _3856 = _3855;
        endcase
    end
    assign _3847 = _647[3:3];
    assign _3858 = _3847 ? _3857 : _3856;
    always @* begin
        case (_3836)
        0:
            _3845 = f_lane0_ck;
        1:
            _3845 = f_lane1_ck;
        default:
            _3845 = _3837;
        endcase
    end
    assign _3843 = f_lane1_out & _3837;
    assign _3842 = ~ f_lane1_out;
    assign _3840 = ~ f_lane0_out;
    assign _3841 = _3840 & _3837;
    assign _3839 = f_lane0_out & _3837;
    assign _3838 = ~ f_lane0_out;
    assign _3837 = f_pout[4:4];
    assign _3836 = _645[14:12];
    always @* begin
        case (_3836)
        0:
            _3844 = _3837;
        1:
            _3844 = f_lane0_out;
        2:
            _3844 = _3838;
        3:
            _3844 = _3839;
        4:
            _3844 = _3841;
        5:
            _3844 = f_lane1_out;
        6:
            _3844 = _3842;
        default:
            _3844 = _3843;
        endcase
    end
    assign _3835 = _647[4:4];
    assign _3846 = _3835 ? _3845 : _3844;
    always @* begin
        case (_3824)
        0:
            _3833 = f_lane0_ck;
        1:
            _3833 = f_lane1_ck;
        default:
            _3833 = _3825;
        endcase
    end
    assign _3831 = f_lane1_out & _3825;
    assign _3830 = ~ f_lane1_out;
    assign _3828 = ~ f_lane0_out;
    assign _3829 = _3828 & _3825;
    assign _3827 = f_lane0_out & _3825;
    assign _3826 = ~ f_lane0_out;
    assign _3825 = f_pout[5:5];
    assign _3824 = _645[17:15];
    always @* begin
        case (_3824)
        0:
            _3832 = _3825;
        1:
            _3832 = f_lane0_out;
        2:
            _3832 = _3826;
        3:
            _3832 = _3827;
        4:
            _3832 = _3829;
        5:
            _3832 = f_lane1_out;
        6:
            _3832 = _3830;
        default:
            _3832 = _3831;
        endcase
    end
    assign _3823 = _647[5:5];
    assign _3834 = _3823 ? _3833 : _3832;
    always @* begin
        case (_3812)
        0:
            _3821 = f_lane0_ck;
        1:
            _3821 = f_lane1_ck;
        default:
            _3821 = _3813;
        endcase
    end
    assign _3819 = f_lane1_out & _3813;
    assign _3818 = ~ f_lane1_out;
    assign _3816 = ~ f_lane0_out;
    assign _3817 = _3816 & _3813;
    assign _3815 = f_lane0_out & _3813;
    assign _3814 = ~ f_lane0_out;
    assign _3813 = f_pout[6:6];
    assign _3812 = _645[20:18];
    always @* begin
        case (_3812)
        0:
            _3820 = _3813;
        1:
            _3820 = f_lane0_out;
        2:
            _3820 = _3814;
        3:
            _3820 = _3815;
        4:
            _3820 = _3817;
        5:
            _3820 = f_lane1_out;
        6:
            _3820 = _3818;
        default:
            _3820 = _3819;
        endcase
    end
    assign _3811 = _647[6:6];
    assign _3822 = _3811 ? _3821 : _3820;
    assign _5285 = _2814 & _208;
    assign _208 = host_lane1_cpha;
    assign _5283 = ~ _208;
    assign _5284 = f_strobe1 ? _5283 : _3807;
    assign _5286 = _5274 ? _5285 : _5284;
    assign _5288 = _5269 ? _1760 : _5286;
    assign _209 = _5288;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3807 <= _1760;
        else
            _3807 <= _209;
    end
    assign _211 = host_lane1_cpol;
    assign f_lane1_ck = _211 ^ _3807;
    assign _5307 = _2494 & _213;
    assign _213 = host_lane0_cpha;
    assign _5305 = ~ _213;
    assign _5306 = f_strobe0 ? _5305 : _3803;
    assign _5308 = _5296 ? _5307 : _5306;
    assign _5310 = _5291 ? _1760 : _5308;
    assign _214 = _5310;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3803 <= _1760;
        else
            _3803 <= _214;
    end
    assign _216 = host_lane0_cpol;
    assign f_lane0_ck = _216 ^ _3803;
    always @* begin
        case (_3784)
        0:
            _3809 = f_lane0_ck;
        1:
            _3809 = f_lane1_ck;
        default:
            _3809 = _3793;
        endcase
    end
    assign _3799 = f_lane1_out & _3793;
    assign _3798 = ~ f_lane1_out;
    assign _3796 = ~ f_lane0_out;
    assign _3797 = _3796 & _3793;
    assign _3795 = f_lane0_out & _3793;
    assign _3794 = ~ f_lane0_out;
    assign _3790 = ~ _3788;
    assign _3791 = _3790 & _217;
    assign _8136 = _8135[3:0];
    assign _8138 = { _8136,
                     _3269 };
    assign _8132 = _8131[5:0];
    assign _8134 = { _8132,
                     _3349 };
    assign _8128 = f_tx_sr[6:0];
    assign _8130 = { _8128,
                     _1760 };
    assign _8127 = f_w_tx_pin[0:0];
    assign _8131 = _8127 ? _8130 : f_tx_sr;
    assign _8126 = f_w_tx_pin[1:1];
    assign _8135 = _8126 ? _8134 : _8131;
    assign _8125 = f_w_tx_pin[2:2];
    assign _8139 = _8125 ? _8138 : _8135;
    assign _8140 = _8139 & _5254;
    assign _2994 = _2993[3:0];
    assign _2996 = { _2994,
                     _3269 };
    assign _2990 = _2989[5:0];
    assign _2992 = { _2990,
                     _3349 };
    assign _2986 = _2985[6:0];
    assign _2988 = { _2986,
                     _1760 };
    assign _2983 = 8'b00001111;
    assign _2982 = 8'b00000011;
    always @* begin
        case (_2980)
        0:
            _2985 = _3655;
        1:
            _2985 = _2982;
        2:
            _2985 = _2983;
        default:
            _2985 = _1936;
        endcase
    end
    assign _2975 = f_w_tx_pin[0:0];
    assign _2989 = _2975 ? _2988 : _2985;
    assign _2974 = f_w_tx_pin[1:1];
    assign _2993 = _2974 ? _2992 : _2989;
    assign _2973 = f_w_tx_pin[2:2];
    assign _2997 = _2973 ? _2996 : _2993;
    assign _2960 = ~ f_entry_now;
    assign f_a_tx_en = _2960 & _2965;
    assign _2998 = f_a_tx_en ? _2997 : _1938;
    assign _5254 = _2998 & _3008;
    assign _8123 = ~ _5254;
    assign _8119 = _780[15:8];
    assign _8117 = _1328[78:71];
    assign _8116 = _1322[78:71];
    assign _8115 = _1316[78:71];
    assign _8114 = _716[78:71];
    always @* begin
        case (f_winner)
        0:
            _8118 = _8114;
        1:
            _8118 = _8115;
        2:
            _8118 = _8116;
        default:
            _8118 = _8117;
        endcase
    end
    assign _8120 = f_entry_now ? _8119 : _8118;
    assign _8121 = _8120 & f_a_mask;
    assign _3003 = { f_slot,
                     f_slot };
    assign _3004 = { _3003,
                     _3003 };
    assign _3005 = { _3004,
                     _3004 };
    assign _3006 = _643 ^ _3005;
    assign _3000 = { _641,
                     _641 };
    assign _3001 = { _3000,
                     _3000 };
    assign _3002 = { _3001,
                     _3001 };
    assign _3007 = _3002 & _3006;
    assign _3008 = ~ _3007;
    assign _2958 = _780[7:0];
    assign _2956 = _1328[70:63];
    assign _2955 = _1322[70:63];
    assign _2954 = _1316[70:63];
    assign _2953 = _716[70:63];
    always @* begin
        case (f_winner)
        0:
            _2957 = _2953;
        1:
            _2957 = _2954;
        2:
            _2957 = _2955;
        default:
            _2957 = _2956;
        endcase
    end
    assign _2959 = f_entry_now ? _2958 : _2957;
    assign f_a_mask = _2959 & _3008;
    assign _8112 = ~ f_a_mask;
    assign _8113 = _218 & _8112;
    assign _8122 = _8113 | _8121;
    assign _8124 = _8122 & _8123;
    assign _8141 = _8124 | _8140;
    assign _5313 = ~ f_slot;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5314 <= _1938;
        else
            if (_5313)
                _5314 <= _638;
    end
    assign _217 = _5314;
    assign _5315 = f_slot ? _639 : _217;
    assign _218 = _5315;
    assign _2950 = _568 == _3349;
    assign f_drive = _2950 | _1254;
    assign _5241 = f_act_en & f_drive;
    assign _8142 = _5241 ? _8141 : _218;
    assign _3382 = _3381 & _641;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3385 <= _1760;
        else
            _3385 <= _3382;
    end
    assign _3386 = f_slot & _3385;
    assign _3376 = _3375 & f_slot;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3379 <= _1760;
        else
            _3379 <= _3376;
    end
    assign _220 = host_cover_en;
    assign _222 = host_trace_en;
    assign _3373 = _222 & _220;
    assign _3374 = ~ _3373;
    assign _3367 = { gnd,
                     _234 };
    assign _3368 = _3367 < _2040;
    assign _3365 = { gnd,
                     _230 };
    assign _3366 = _3365 < _2040;
    assign _3369 = _3366 & _3368;
    assign _3364 = ~ _641;
    assign _3370 = _3364 | _3369;
    assign _3361 = { gnd,
                     _236 };
    assign _3362 = _3361 < _2040;
    assign _3359 = { gnd,
                     _232 };
    assign _3360 = _3359 < _2040;
    assign _3363 = _3360 & _3362;
    assign _3371 = _3363 & _3370;
    assign _224 = host_crc_expect;
    assign _8103 = 32'b11111111111111111111111111111111;
    assign _5427 = 32'b11101101101110001000001100100000;
    assign _5425 = _5419[31:1];
    assign _5426 = { _1760,
                     _5425 };
    assign _5428 = _5426 ^ _5427;
    assign _5422 = _5419[31:1];
    assign _5423 = { _1760,
                     _5422 };
    assign _5415 = _5409[31:1];
    assign _5416 = { _1760,
                     _5415 };
    assign _5418 = _5416 ^ _5427;
    assign _5412 = _5409[31:1];
    assign _5413 = { _1760,
                     _5412 };
    assign _5405 = _5399[31:1];
    assign _5406 = { _1760,
                     _5405 };
    assign _5408 = _5406 ^ _5427;
    assign _5402 = _5399[31:1];
    assign _5403 = { _1760,
                     _5402 };
    assign _5395 = _5389[31:1];
    assign _5396 = { _1760,
                     _5395 };
    assign _5398 = _5396 ^ _5427;
    assign _5392 = _5389[31:1];
    assign _5393 = { _1760,
                     _5392 };
    assign _5385 = _5379[31:1];
    assign _5386 = { _1760,
                     _5385 };
    assign _5388 = _5386 ^ _5427;
    assign _5382 = _5379[31:1];
    assign _5383 = { _1760,
                     _5382 };
    assign _5375 = _5369[31:1];
    assign _5376 = { _1760,
                     _5375 };
    assign _5378 = _5376 ^ _5427;
    assign _5372 = _5369[31:1];
    assign _5373 = { _1760,
                     _5372 };
    assign _5365 = _5359[31:1];
    assign _5366 = { _1760,
                     _5365 };
    assign _5368 = _5366 ^ _5427;
    assign _5362 = _5359[31:1];
    assign _5363 = { _1760,
                     _5362 };
    assign _5355 = _5349[31:1];
    assign _5356 = { _1760,
                     _5355 };
    assign _5358 = _5356 ^ _5427;
    assign _5352 = _5349[31:1];
    assign _5353 = { _1760,
                     _5352 };
    assign _5346 = _598[127:120];
    assign _5345 = _598[119:112];
    assign _5344 = _598[111:104];
    assign _5343 = _598[103:96];
    assign _5342 = _598[95:88];
    assign _5341 = _598[87:80];
    assign _5340 = _598[79:72];
    assign _5339 = _598[71:64];
    assign _5338 = _598[63:56];
    assign _5337 = _598[55:48];
    assign _5336 = _598[47:40];
    assign _5335 = _598[39:32];
    assign _5334 = _598[31:24];
    assign _5333 = _598[23:16];
    assign _5332 = _598[15:8];
    assign _5331 = _598[7:0];
    assign _5328 = f_sw_cnt[3:0];
    assign _5330 = _5328 - _3398;
    always @* begin
        case (_5330)
        0:
            _5347 = _5331;
        1:
            _5347 = _5332;
        2:
            _5347 = _5333;
        3:
            _5347 = _5334;
        4:
            _5347 = _5335;
        5:
            _5347 = _5336;
        6:
            _5347 = _5337;
        7:
            _5347 = _5338;
        8:
            _5347 = _5339;
        9:
            _5347 = _5340;
        10:
            _5347 = _5341;
        11:
            _5347 = _5342;
        12:
            _5347 = _5343;
        13:
            _5347 = _5344;
        14:
            _5347 = _5345;
        default:
            _5347 = _5346;
        endcase
    end
    assign _5348 = { _700,
                     _5347 };
    assign _5325 = f_sw_cnt == _1775;
    assign _5326 = ~ _5325;
    assign _5430 = _5326 ? _5429 : _5323;
    assign _5323 = _5318 ? _8103 : _5321;
    assign _5431 = f_sweeping ? _5430 : _5323;
    assign _225 = _5431;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5321 <= _8103;
        else
            _5321 <= _225;
    end
    assign _5349 = _5321 ^ _5348;
    assign _5350 = _5349[0:0];
    assign _5359 = _5350 ? _5358 : _5353;
    assign _5360 = _5359[0:0];
    assign _5369 = _5360 ? _5368 : _5363;
    assign _5370 = _5369[0:0];
    assign _5379 = _5370 ? _5378 : _5373;
    assign _5380 = _5379[0:0];
    assign _5389 = _5380 ? _5388 : _5383;
    assign _5390 = _5389[0:0];
    assign _5399 = _5390 ? _5398 : _5393;
    assign _5400 = _5399[0:0];
    assign _5409 = _5400 ? _5408 : _5403;
    assign _5410 = _5409[0:0];
    assign _5419 = _5410 ? _5418 : _5413;
    assign _5420 = _5419[0:0];
    assign _5429 = _5420 ? _5428 : _5423;
    assign _8104 = _5429 ^ _8103;
    assign f_sw_match = _8104 == _224;
    assign _8106 = f_sw_last ? f_sw_match : _8102;
    assign _8108 = _8090 ? _1760 : _8106;
    assign _8097 = f_store_we | _228;
    assign _8098 = _8097 | f_spec_we;
    assign _8100 = _8098 ? _1760 : f_image_valid;
    assign _8102 = _5318 ? _1760 : _8100;
    assign _5434 = 13'b0000000000001;
    assign _5435 = f_sw_cnt + _5434;
    assign _5433 = _5318 ? _1775 : f_sw_cnt;
    assign _5436 = f_sweeping ? _5435 : _5433;
    assign _226 = _5436;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_sw_cnt <= _1775;
        else
            f_sw_cnt <= _226;
    end
    assign f_sw_last = f_sw_cnt == _2042;
    assign _8093 = f_sw_last ? _1760 : _8086;
    assign _228 = host_crc_expect_we;
    assign _8087 = _632 | _489;
    assign _8088 = _8087 | _228;
    assign _8089 = _8088 | f_spec_we;
    assign _8090 = f_sweeping & _8089;
    assign _8095 = _8090 ? _1760 : _8093;
    assign _5317 = ~ f_sweeping;
    assign _660 = _658 == _3349;
    assign _655 = ~ _641;
    assign _661 = _655 | _660;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8083 <= _3349;
        else
            _8083 <= _658;
    end
    assign _8075 = f_entry_now ? _1930 : _626;
    assign _8071 = _5457 ? _1929 : _626;
    assign _8062 = f_policy == _3162;
    assign _8064 = _8062 ? _3349 : _626;
    assign _8061 = f_policy == _1930;
    assign _8066 = _8061 ? _1929 : _8064;
    assign _8060 = f_policy == _3349;
    assign _8068 = _8060 ? _3349 : _8066;
    assign _8069 = f_viol_now ? _8068 : _626;
    assign _8072 = _1906 ? _8071 : _8069;
    assign _8057 = _626 == _3162;
    assign _8059 = _8057 ? _3349 : _626;
    assign _8055 = _626 == _1930;
    assign _8073 = _8055 ? _8072 : _8059;
    assign _8054 = _626 == _1929;
    assign _8076 = _8054 ? _8075 : _8073;
    assign _8050 = f_policy == _1930;
    assign _8048 = f_policy == _1929;
    assign _8051 = _8048 | _8050;
    assign _8052 = ~ _8051;
    assign _1901 = f_chgmask3 & f_multi_eff;
    assign _1903 = _1901 == _1938;
    assign _1894 = _1850 == _1755;
    assign _1889 = 16'b0000000000000000;
    assign _1890 = _1850 == _1889;
    assign _1891 = _1890 & _1872;
    assign _1888 = _1808 == _1846;
    assign _1892 = _1888 | _1891;
    assign _1895 = _1807 ? _1894 : _1892;
    assign _1887 = _1290 == _3269;
    assign _1896 = _1887 | _1895;
    assign _1884 = _1850 == _1755;
    assign _1880 = _1850 == _1889;
    assign _1881 = _1880 & _1872;
    assign _1878 = _1808 == _1846;
    assign _1882 = _1878 | _1881;
    assign _1885 = _1807 ? _1884 : _1882;
    assign _1876 = _1828 == _1755;
    assign _1871 = { _1775,
                     f_adjage3 };
    assign _1872 = _1805 < _1871;
    assign _1869 = _1828 == _1889;
    assign _1873 = _1869 & _1872;
    assign _1867 = _1808 == _1825;
    assign _1874 = _1867 | _1873;
    assign _1877 = _1807 ? _1876 : _1874;
    assign _1866 = _1328[104:103];
    always @* begin
        case (_1866)
        0:
            _1897 = vdd;
        1:
            _1897 = _1877;
        2:
            _1897 = _1885;
        default:
            _1897 = _1896;
        endcase
    end
    assign _1865 = ~ _1254;
    assign _1898 = _1865 | _1897;
    assign _1858 = _1328[62:62];
    assign _1857 = _1855 == _3269;
    assign _1859 = _1857 & _1858;
    assign _1860 = _1859 & f_tx_last;
    assign _1861 = ~ _1860;
    assign _1855 = _1328[61:58];
    always @* begin
        case (_1855)
        0:
            _1862 = _1861;
        1:
            _1862 = _1090;
        2:
            _1862 = _1091;
        3:
            _1862 = _1092;
        4:
            _1862 = _1109;
        5:
            _1862 = _1116;
        6:
            _1862 = f_flag6;
        7:
            _1862 = f_match_a;
        8:
            _1862 = _1167;
        9:
            _1862 = _1175;
        10:
            _1862 = _1183;
        11:
            _1862 = _1191;
        12:
            _1862 = _1201;
        13:
            _1862 = f_flag13;
        14:
            _1862 = _1236;
        default:
            _1862 = f_flag15;
        endcase
    end
    assign _1863 = _1862 ^ _1858;
    assign _1850 = _1328[57:42];
    assign _1852 = _1850 == _1755;
    assign _1844 = 17'b00000000000000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1845 <= _1844;
        else
            _1845 <= _1842;
    end
    assign _1836 = _760[73:58];
    assign _1835 = _621[73:58];
    assign _1833 = f_beat == _3287;
    assign _1834 = f_in_fetch & _1833;
    assign _1837 = _1834 ? _1836 : _1835;
    assign _1838 = { gnd,
                     _1837 };
    assign _1839 = _1838 + _1817;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1842 <= _1844;
        else
            _1842 <= _1839;
    end
    assign _1846 = _641 ? _1845 : _1842;
    assign _1847 = _1846 < _1808;
    assign _1848 = ~ _1847;
    assign _1828 = _1328[41:26];
    assign _1830 = _1828 == _1889;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1824 <= _1844;
        else
            _1824 <= _1821;
    end
    assign _1816 = 14'b00000000000000;
    assign _1817 = { _1816,
                     _1731 };
    assign _1813 = _760[57:42];
    assign _1812 = _621[57:42];
    assign _1810 = f_beat == _3287;
    assign _1811 = f_in_fetch & _1810;
    assign _1814 = _1811 ? _1813 : _1812;
    assign _1815 = { gnd,
                     _1814 };
    assign _1818 = _1815 + _1817;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1821 <= _1844;
        else
            _1821 <= _1818;
    end
    assign _1825 = _641 ? _1824 : _1821;
    assign _1808 = { gnd,
                     _1805 };
    assign _1826 = _1808 < _1825;
    assign _1827 = ~ _1826;
    assign _1831 = _1827 | _1830;
    assign _1849 = _1831 & _1848;
    assign _1746 = _1328[25:24];
    always @* begin
        case (_1746)
        0:
            _1805 = f_clk0;
        1:
            _1805 = _608;
        2:
            _1805 = _576;
        default:
            _1805 = _576;
        endcase
    end
    assign _1807 = _1805 == _1755;
    assign _1853 = _1807 ? _1852 : _1849;
    assign _1799 = f_changed_all & f_chgmask3;
    assign _1801 = _1799 == _1938;
    assign _1802 = ~ _1801;
    assign _1798 = f_chgmask3 == _1938;
    assign _1803 = _1798 | _1802;
    assign _1792 = _1328[7:0];
    assign _1790 = _1328[15:8];
    assign _1791 = f_pins_s ^ _1790;
    assign _1793 = _1791 & _1792;
    assign _1795 = _1793 == _1938;
    assign _1796 = f_valid3 & _1795;
    assign _1804 = _1796 & _1803;
    assign _1854 = _1804 & _1853;
    assign _1864 = _1854 & _1863;
    assign _1899 = _1864 & _1898;
    assign _1900 = f_in_eval & _1899;
    assign _1904 = _1900 & _1903;
    assign f_fire3 = _1904 & _1343;
    assign _1308 = f_chgmask0 & f_multi_eff;
    assign _1310 = _1308 == _1938;
    assign _1299 = _1077 == _1755;
    assign _1295 = _1077 == _1889;
    assign _1296 = _1295 & _1269;
    assign _1293 = _750 == _1073;
    assign _1297 = _1293 | _1296;
    assign _1300 = _748 ? _1299 : _1297;
    assign _1292 = _1290 == _3269;
    assign _1301 = _1292 | _1300;
    assign _1281 = _1077 == _1755;
    assign _1277 = _1077 == _1889;
    assign _1278 = _1277 & _1269;
    assign _1275 = _750 == _1073;
    assign _1279 = _1275 | _1278;
    assign _1282 = _748 ? _1281 : _1279;
    assign _1273 = _1055 == _1755;
    assign _1268 = { _1775,
                     f_adjage0 };
    assign _1269 = _746 < _1268;
    assign _1259 = _1055 == _1889;
    assign _1270 = _1259 & _1269;
    assign _1257 = _750 == _1052;
    assign _1271 = _1257 | _1270;
    assign _1274 = _748 ? _1273 : _1271;
    assign _1256 = _716[104:103];
    always @* begin
        case (_1256)
        0:
            _1302 = vdd;
        1:
            _1302 = _1274;
        2:
            _1302 = _1282;
        default:
            _1302 = _1301;
        endcase
    end
    assign _1255 = ~ _1254;
    assign _1303 = _1255 | _1302;
    assign _1085 = _716[62:62];
    assign _1084 = _1082 == _3269;
    assign _1086 = _1084 & _1085;
    assign _1087 = _1086 & f_tx_last;
    assign _1088 = ~ _1087;
    assign _1082 = _716[61:58];
    always @* begin
        case (_1082)
        0:
            _1250 = _1088;
        1:
            _1250 = _1090;
        2:
            _1250 = _1091;
        3:
            _1250 = _1092;
        4:
            _1250 = _1109;
        5:
            _1250 = _1116;
        6:
            _1250 = f_flag6;
        7:
            _1250 = f_match_a;
        8:
            _1250 = _1167;
        9:
            _1250 = _1175;
        10:
            _1250 = _1183;
        11:
            _1250 = _1191;
        12:
            _1250 = _1201;
        13:
            _1250 = f_flag13;
        14:
            _1250 = _1236;
        default:
            _1250 = f_flag15;
        endcase
    end
    assign _1251 = _1250 ^ _1085;
    assign _1077 = _716[57:42];
    assign _1079 = _1077 == _1755;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1072 <= _1844;
        else
            _1072 <= _1069;
    end
    assign _1063 = _760[121:106];
    assign _1062 = _600[121:106];
    assign _1060 = f_beat == _3296;
    assign _1061 = f_in_fetch & _1060;
    assign _1064 = _1061 ? _1063 : _1062;
    assign _1065 = { gnd,
                     _1064 };
    assign _1066 = _1065 + _1044;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1069 <= _1844;
        else
            _1069 <= _1066;
    end
    assign _1073 = _641 ? _1072 : _1069;
    assign _1074 = _1073 < _750;
    assign _1075 = ~ _1074;
    assign _1055 = _716[41:26];
    assign _1057 = _1055 == _1889;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1051 <= _1844;
        else
            _1051 <= _1048;
    end
    assign _1044 = { _1816,
                     _1043 };
    assign _761 = _760[105:90];
    assign _756 = _600[105:90];
    assign _754 = f_beat == _3296;
    assign _755 = f_in_fetch & _754;
    assign _762 = _755 ? _761 : _756;
    assign _763 = { gnd,
                    _762 };
    assign _1045 = _763 + _1044;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1048 <= _1844;
        else
            _1048 <= _1045;
    end
    assign _1052 = _641 ? _1051 : _1048;
    assign _750 = { gnd,
                    _746 };
    assign _1053 = _750 < _1052;
    assign _1054 = ~ _1053;
    assign _1058 = _1054 | _1057;
    assign _1076 = _1058 & _1075;
    assign _745 = _716[25:24];
    always @* begin
        case (_745)
        0:
            _746 = f_clk0;
        1:
            _746 = _608;
        2:
            _746 = _576;
        default:
            _746 = _576;
        endcase
    end
    assign _748 = _746 == _1755;
    assign _1080 = _748 ? _1079 : _1076;
    assign _739 = f_changed_all & f_chgmask0;
    assign _741 = _739 == _1938;
    assign _742 = ~ _741;
    assign _727 = f_chgmask0 == _1938;
    assign _743 = _727 | _742;
    assign _720 = _716[7:0];
    assign _718 = _716[15:8];
    assign _719 = f_pins_s ^ _718;
    assign _721 = _719 & _720;
    assign _723 = _721 == _1938;
    assign _8041 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8042 <= _8041;
        else
            _8042 <= _3329;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8033 <= _1768;
        else
            _8033 <= _8030;
    end
    assign _8024 = f_beat + _3296;
    assign _5464 = 6'b000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5465 <= _5464;
        else
            _5465 <= _3316;
    end
    assign _230 = host_start_loc_b;
    assign _232 = host_start_loc;
    assign _5461 = f_slot ? _230 : _232;
    assign _5458 = _5457 ? _5455 : _240;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5444 <= _5464;
        else
            _5444 <= _5441;
    end
    assign _234 = host_recover_loc_b;
    assign _236 = host_recover_loc;
    assign _5437 = f_slot ? _234 : _236;
    assign _5438 = f_start_ok ? _5437 : _238;
    assign _237 = _5438;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5441 <= _5464;
        else
            _5441 <= _237;
    end
    assign _5445 = _641 ? _5444 : _5441;
    assign _238 = _5445;
    assign _5448 = f_policy == _1930;
    assign _5449 = _5448 ? _238 : _240;
    assign _5450 = f_viol_now ? _5449 : _240;
    assign _5459 = _1906 ? _5458 : _5450;
    assign _5446 = _626 == _1930;
    assign _5460 = _5446 ? _5459 : _240;
    assign _5462 = f_start_ok ? _5461 : _5460;
    assign _239 = _5462;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3316 <= _5464;
        else
            _3316 <= _239;
    end
    assign _5466 = _641 ? _5465 : _3316;
    assign _240 = _5466;
    assign _5454 = _1328[110:105];
    assign _5453 = _1322[110:105];
    assign _5452 = _1316[110:105];
    assign _5451 = _716[110:105];
    always @* begin
        case (f_winner)
        0:
            _5455 = _5451;
        1:
            _5455 = _5452;
        2:
            _5455 = _5453;
        default:
            _5455 = _5454;
        endcase
    end
    assign _5456 = _5455 == _240;
    assign _5457 = ~ _5456;
    assign _8020 = _5457 ? _1768 : f_beat;
    assign _8015 = f_policy == _1930;
    assign _8017 = _8015 ? _1768 : f_beat;
    assign _3969 = f_changed_all & f_watch;
    assign _3971 = _3969 == _1938;
    assign _3972 = ~ _3971;
    assign _3967 = ~ _1906;
    assign _3968 = f_in_eval & _3967;
    assign f_unexp_now = _3968 & _3972;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5481 <= _1760;
        else
            _5481 <= _5478;
    end
    assign _5470 = ~ f_amb_now;
    assign _5471 = _3966 & _5470;
    assign _5473 = _5471 ? _3307 : _5469;
    assign _5474 = _1906 ? _5469 : _5473;
    assign _5469 = f_act_en ? _1760 : _242;
    assign _5467 = _626 == _1930;
    assign _5475 = _5467 ? _5474 : _5469;
    assign _241 = _5475;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5478 <= _1760;
        else
            _5478 <= _241;
    end
    assign _5482 = _641 ? _5481 : _5478;
    assign _242 = _5482;
    assign _3965 = ~ _242;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8011 <= _1889;
        else
            _8011 <= _8008;
    end
    assign _8002 = { _1775,
                     _7770 };
    assign _7998 = f_pre_fix & f_tick;
    assign _7997 = 15'b000000000000000;
    assign _7999 = { _7997,
                     _7998 };
    assign _7994 = 16'b0000000000000001;
    assign _7995 = f_clk0 + _7994;
    assign _7991 = f_clk0 == _1755;
    assign _7992 = ~ _7991;
    assign _7993 = f_tick & _7992;
    assign _7996 = _7993 ? _7995 : f_clk0;
    assign _7988 = f_ent_rst[0:0];
    assign _7989 = f_pre_fix & _7988;
    assign _8000 = _7989 ? _7999 : _7996;
    assign _7750 = _780[26:24];
    assign _7748 = _1328[93:91];
    assign _7747 = _1322[93:91];
    assign _7746 = _1316[93:91];
    assign _7745 = _716[93:91];
    assign _1676 = f_chgmask2 & f_multi_eff;
    assign _1678 = _1676 == _1938;
    assign _1669 = _1618 == _1755;
    assign _1665 = _1618 == _1889;
    assign _1666 = _1665 & _1647;
    assign _1663 = _1532 == _1614;
    assign _1667 = _1663 | _1666;
    assign _1670 = _1531 ? _1669 : _1667;
    assign _1662 = _1290 == _3269;
    assign _1671 = _1662 | _1670;
    assign _1659 = _1618 == _1755;
    assign _1655 = _1618 == _1889;
    assign _1656 = _1655 & _1647;
    assign _1653 = _1532 == _1614;
    assign _1657 = _1653 | _1656;
    assign _1660 = _1531 ? _1659 : _1657;
    assign _1651 = _1596 == _1755;
    assign _1646 = { _1775,
                     f_adjage2 };
    assign _1647 = _1529 < _1646;
    assign _1637 = _1596 == _1889;
    assign _1648 = _1637 & _1647;
    assign _1635 = _1532 == _1593;
    assign _1649 = _1635 | _1648;
    assign _1652 = _1531 ? _1651 : _1649;
    assign _1634 = _1322[104:103];
    always @* begin
        case (_1634)
        0:
            _1672 = vdd;
        1:
            _1672 = _1652;
        2:
            _1672 = _1660;
        default:
            _1672 = _1671;
        endcase
    end
    assign _1633 = ~ _1254;
    assign _1673 = _1633 | _1672;
    assign _1626 = _1322[62:62];
    assign _1625 = _1623 == _3269;
    assign _1627 = _1625 & _1626;
    assign _1628 = _1627 & f_tx_last;
    assign _1629 = ~ _1628;
    assign _1623 = _1322[61:58];
    always @* begin
        case (_1623)
        0:
            _1630 = _1629;
        1:
            _1630 = _1090;
        2:
            _1630 = _1091;
        3:
            _1630 = _1092;
        4:
            _1630 = _1109;
        5:
            _1630 = _1116;
        6:
            _1630 = f_flag6;
        7:
            _1630 = f_match_a;
        8:
            _1630 = _1167;
        9:
            _1630 = _1175;
        10:
            _1630 = _1183;
        11:
            _1630 = _1191;
        12:
            _1630 = _1201;
        13:
            _1630 = f_flag13;
        14:
            _1630 = _1236;
        default:
            _1630 = f_flag15;
        endcase
    end
    assign _1631 = _1630 ^ _1626;
    assign _1618 = _1322[57:42];
    assign _1620 = _1618 == _1755;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1613 <= _1844;
        else
            _1613 <= _1610;
    end
    assign _1604 = _760[89:74];
    assign _1603 = _578[89:74];
    assign _1601 = f_beat == _3291;
    assign _1602 = f_in_fetch & _1601;
    assign _1605 = _1602 ? _1604 : _1603;
    assign _1606 = { gnd,
                     _1605 };
    assign _1607 = _1606 + _1585;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1610 <= _1844;
        else
            _1610 <= _1607;
    end
    assign _1614 = _641 ? _1613 : _1610;
    assign _1615 = _1614 < _1532;
    assign _1616 = ~ _1615;
    assign _1596 = _1322[41:26];
    assign _1598 = _1596 == _1889;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1592 <= _1844;
        else
            _1592 <= _1589;
    end
    assign _1585 = { _1816,
                     _1584 };
    assign _1537 = _760[73:58];
    assign _1536 = _578[73:58];
    assign _1534 = f_beat == _3291;
    assign _1535 = f_in_fetch & _1534;
    assign _1538 = _1535 ? _1537 : _1536;
    assign _1539 = { gnd,
                     _1538 };
    assign _1586 = _1539 + _1585;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1589 <= _1844;
        else
            _1589 <= _1586;
    end
    assign _1593 = _641 ? _1592 : _1589;
    assign _1532 = { gnd,
                     _1529 };
    assign _1594 = _1532 < _1593;
    assign _1595 = ~ _1594;
    assign _1599 = _1595 | _1598;
    assign _1617 = _1599 & _1616;
    assign _1528 = _1322[25:24];
    always @* begin
        case (_1528)
        0:
            _1529 = f_clk0;
        1:
            _1529 = _608;
        2:
            _1529 = _576;
        default:
            _1529 = _576;
        endcase
    end
    assign _1531 = _1529 == _1755;
    assign _1621 = _1531 ? _1620 : _1617;
    assign _1522 = f_changed_all & f_chgmask2;
    assign _1524 = _1522 == _1938;
    assign _1525 = ~ _1524;
    assign _1521 = f_chgmask2 == _1938;
    assign _1526 = _1521 | _1525;
    assign _1515 = _1322[7:0];
    assign _1513 = _1322[15:8];
    assign _1514 = f_pins_s ^ _1513;
    assign _1516 = _1514 & _1515;
    assign _1518 = _1516 == _1938;
    assign _1519 = f_valid2 & _1518;
    assign _1527 = _1519 & _1526;
    assign _1622 = _1527 & _1621;
    assign _1632 = _1622 & _1631;
    assign _1674 = _1632 & _1673;
    assign _1675 = f_in_eval & _1674;
    assign _1679 = _1675 & _1678;
    assign f_fire2 = _1679 & _1343;
    assign _1683 = f_fire2 ? _1930 : _3162;
    assign f_policy = _780[59:58];
    assign _1342 = f_policy == _1929;
    assign f_valid3 = _1328[111:111];
    assign _1332 = f_valid3 ? f_chgmask3 : _1938;
    assign f_valid2 = _1322[111:111];
    assign _1326 = f_valid2 ? f_chgmask2 : _1938;
    assign _1320 = f_valid1 ? f_chgmask1 : _1938;
    assign _1314 = f_valid0 ? f_chgmask0 : _1938;
    assign _1315 = f_watch | _1314;
    assign _1321 = _1315 | _1320;
    assign _1327 = _1321 | _1326;
    assign f_relevant = _1327 | _1332;
    assign _1334 = f_multi_eff & f_relevant;
    assign _1336 = _1334 == _1938;
    assign _1337 = ~ _1336;
    assign f_amb_now = f_in_eval & _1337;
    assign _1339 = ~ f_amb_now;
    assign _1343 = _1339 | _1342;
    assign _1306 = f_changed & f_chg_now;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5497 <= _1938;
        else
            _5497 <= _5494;
    end
    assign _5487 = f_changed & f_chg_now;
    assign _5488 = _244 | _5487;
    assign _5484 = _626 == _1930;
    assign _5486 = _5484 ? _1938 : _244;
    assign _5483 = _626 == _1929;
    assign _5489 = _5483 ? _5488 : _5486;
    assign _5491 = f_start_ok ? _1938 : _5489;
    assign _243 = _5491;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5494 <= _1938;
        else
            _5494 <= _243;
    end
    assign _5498 = _641 ? _5497 : _5494;
    assign _244 = _5498;
    assign f_multi_eff = _244 | _1306;
    assign _1508 = f_chgmask1 & f_multi_eff;
    assign _1510 = _1508 == _1938;
    assign _1501 = _1450 == _1755;
    assign _1497 = _1450 == _1889;
    assign _1498 = _1497 & _1479;
    assign _1495 = _1364 == _1446;
    assign _1499 = _1495 | _1498;
    assign _1502 = _1363 ? _1501 : _1499;
    assign _1288 = _1285[7:4];
    assign _1287 = _1285[15:12];
    assign _1289 = _1287 ^ _1288;
    assign _1283 = 16'b1010110011100001;
    assign _5503 = _1285[10:10];
    assign _5502 = _1285[12:12];
    assign _5504 = _5502 ^ _5503;
    assign _5501 = _1285[13:13];
    assign _5505 = _5501 ^ _5504;
    assign _5500 = _1285[15:15];
    assign _5506 = _5500 ^ _5505;
    assign _5499 = _1285[14:0];
    assign _5507 = { _5499,
                     _5506 };
    assign _245 = _5507;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1285 <= _1283;
        else
            _1285 <= _245;
    end
    assign _1286 = _1285[3:0];
    assign _1290 = f_slot ? _1289 : _1286;
    assign _1494 = _1290 == _3269;
    assign _1503 = _1494 | _1502;
    assign _1491 = _1450 == _1755;
    assign _1487 = _1450 == _1889;
    assign _1488 = _1487 & _1479;
    assign _1485 = _1364 == _1446;
    assign _1489 = _1485 | _1488;
    assign _1492 = _1363 ? _1491 : _1489;
    assign _1483 = _1428 == _1755;
    assign _1478 = { _1775,
                     f_adjage1 };
    assign _1479 = _1361 < _1478;
    assign _1469 = _1428 == _1889;
    assign _1480 = _1469 & _1479;
    assign _1467 = _1364 == _1425;
    assign _1481 = _1467 | _1480;
    assign _1484 = _1363 ? _1483 : _1481;
    assign _1466 = _1316[104:103];
    always @* begin
        case (_1466)
        0:
            _1504 = vdd;
        1:
            _1504 = _1484;
        2:
            _1504 = _1492;
        default:
            _1504 = _1503;
        endcase
    end
    assign _1254 = _568 == _1930;
    assign _1465 = ~ _1254;
    assign _1505 = _1465 | _1504;
    assign _247 = host_match_b;
    assign _1245 = f_rx_sr ^ _247;
    assign _1246 = _1245 & _266;
    assign _1248 = _1246 == _1938;
    assign _1240 = _570[3:3];
    assign _1241 = _1240 ^ f_slot;
    assign _1242 = _641 & _1241;
    assign _1243 = ~ _1242;
    assign _5511 = _3605 ? _3307 : _5509;
    assign _5509 = _3571 ? _3307 : _1239;
    assign _5512 = _2721 ? _5511 : _5509;
    assign _5514 = _2772 ? _1760 : _5512;
    assign _5516 = _3556 ? _1760 : _5514;
    assign _248 = _5516;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1239 <= _1760;
        else
            _1239 <= _248;
    end
    assign _1244 = _1239 & _1243;
    assign f_flag15 = _270 ? _1248 : _1244;
    assign _6038 = _5541[7:0];
    assign _6039 = _6038 == _5830;
    assign _5997 = _5541[7:0];
    assign _5998 = _5997 + _5830;
    assign _5999 = { _1938,
                     _5998 };
    assign _5993 = 16'b1010000000000001;
    assign _5991 = _5985[15:1];
    assign _5992 = { _1760,
                     _5991 };
    assign _5994 = _5992 ^ _5993;
    assign _5988 = _5985[15:1];
    assign _5989 = { _1760,
                     _5988 };
    assign _5981 = _5975[15:1];
    assign _5982 = { _1760,
                     _5981 };
    assign _5984 = _5982 ^ _5993;
    assign _5978 = _5975[15:1];
    assign _5979 = { _1760,
                     _5978 };
    assign _5971 = _5965[15:1];
    assign _5972 = { _1760,
                     _5971 };
    assign _5974 = _5972 ^ _5993;
    assign _5968 = _5965[15:1];
    assign _5969 = { _1760,
                     _5968 };
    assign _5961 = _5955[15:1];
    assign _5962 = { _1760,
                     _5961 };
    assign _5964 = _5962 ^ _5993;
    assign _5958 = _5955[15:1];
    assign _5959 = { _1760,
                     _5958 };
    assign _5951 = _5945[15:1];
    assign _5952 = { _1760,
                     _5951 };
    assign _5954 = _5952 ^ _5993;
    assign _5948 = _5945[15:1];
    assign _5949 = { _1760,
                     _5948 };
    assign _5941 = _5935[15:1];
    assign _5942 = { _1760,
                     _5941 };
    assign _5944 = _5942 ^ _5993;
    assign _5938 = _5935[15:1];
    assign _5939 = { _1760,
                     _5938 };
    assign _5931 = _5925[15:1];
    assign _5932 = { _1760,
                     _5931 };
    assign _5934 = _5932 ^ _5993;
    assign _5928 = _5925[15:1];
    assign _5929 = { _1760,
                     _5928 };
    assign _5921 = _5915[15:1];
    assign _5922 = { _1760,
                     _5921 };
    assign _5924 = _5922 ^ _5993;
    assign _5918 = _5915[15:1];
    assign _5919 = { _1760,
                     _5918 };
    assign _5914 = { _1938,
                     _5830 };
    assign _5915 = _5541 ^ _5914;
    assign _5916 = _5915[0:0];
    assign _5925 = _5916 ? _5924 : _5919;
    assign _5926 = _5925[0:0];
    assign _5935 = _5926 ? _5934 : _5929;
    assign _5936 = _5935[0:0];
    assign _5945 = _5936 ? _5944 : _5939;
    assign _5946 = _5945[0:0];
    assign _5955 = _5946 ? _5954 : _5949;
    assign _5956 = _5955[0:0];
    assign _5965 = _5956 ? _5964 : _5959;
    assign _5966 = _5965[0:0];
    assign _5975 = _5966 ? _5974 : _5969;
    assign _5976 = _5975[0:0];
    assign _5985 = _5976 ? _5984 : _5979;
    assign _5986 = _5985[0:0];
    assign _5995 = _5986 ? _5994 : _5989;
    assign _5909 = 8'b00000111;
    assign _5906 = _5901[6:0];
    assign _5908 = { _5906,
                     _1760 };
    assign _5910 = _5908 ^ _5909;
    assign _5903 = _5901[6:0];
    assign _5905 = { _5903,
                     _1760 };
    assign _5896 = _5891[6:0];
    assign _5898 = { _5896,
                     _1760 };
    assign _5900 = _5898 ^ _5909;
    assign _5893 = _5891[6:0];
    assign _5895 = { _5893,
                     _1760 };
    assign _5886 = _5881[6:0];
    assign _5888 = { _5886,
                     _1760 };
    assign _5890 = _5888 ^ _5909;
    assign _5883 = _5881[6:0];
    assign _5885 = { _5883,
                     _1760 };
    assign _5876 = _5871[6:0];
    assign _5878 = { _5876,
                     _1760 };
    assign _5880 = _5878 ^ _5909;
    assign _5873 = _5871[6:0];
    assign _5875 = { _5873,
                     _1760 };
    assign _5866 = _5861[6:0];
    assign _5868 = { _5866,
                     _1760 };
    assign _5870 = _5868 ^ _5909;
    assign _5863 = _5861[6:0];
    assign _5865 = { _5863,
                     _1760 };
    assign _5856 = _5851[6:0];
    assign _5858 = { _5856,
                     _1760 };
    assign _5860 = _5858 ^ _5909;
    assign _5853 = _5851[6:0];
    assign _5855 = { _5853,
                     _1760 };
    assign _5846 = _5841[6:0];
    assign _5848 = { _5846,
                     _1760 };
    assign _5850 = _5848 ^ _5909;
    assign _5843 = _5841[6:0];
    assign _5845 = { _5843,
                     _1760 };
    assign _5836 = _5831[6:0];
    assign _5838 = { _5836,
                     _1760 };
    assign _5840 = _5838 ^ _5909;
    assign _5833 = _5831[6:0];
    assign _5835 = { _5833,
                     _1760 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5829 <= _1938;
        else
            _5829 <= _5826;
    end
    assign _5544 = _254[2:2];
    assign _5830 = _5544 ? _5829 : f_eng_d;
    assign _5543 = _5541[7:0];
    assign _5831 = _5543 ^ _5830;
    assign _5832 = _5831[7:7];
    assign _5841 = _5832 ? _5840 : _5835;
    assign _5842 = _5841[7:7];
    assign _5851 = _5842 ? _5850 : _5845;
    assign _5852 = _5851[7:7];
    assign _5861 = _5852 ? _5860 : _5855;
    assign _5862 = _5861[7:7];
    assign _5871 = _5862 ? _5870 : _5865;
    assign _5872 = _5871[7:7];
    assign _5881 = _5872 ? _5880 : _5875;
    assign _5882 = _5881[7:7];
    assign _5891 = _5882 ? _5890 : _5885;
    assign _5892 = _5891[7:7];
    assign _5901 = _5892 ? _5900 : _5895;
    assign _5902 = _5901[7:7];
    assign _5911 = _5902 ? _5910 : _5905;
    assign _5912 = { _1938,
                     _5911 };
    assign _5537 = _5518 == _1930;
    assign _5540 = _5537 ? _1755 : _1889;
    assign _6003 = _5518 == _3349;
    assign _6005 = _6003 ? _1889 : _5540;
    assign _6001 = _5532 ? _6000 : _3427;
    assign _6006 = _5521 ? _6005 : _6001;
    assign _249 = _6006;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3427 <= _1889;
        else
            _3427 <= _249;
    end
    assign _6029 = _5532 ? _1760 : _5535;
    assign _6025 = f_w_rx_pin[2:2];
    assign _6023 = f_w_rx_op == _3349;
    assign _6021 = _1234 & _1906;
    assign _6024 = _6021 & _6023;
    assign _6026 = _6024 & _6025;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6018 <= _1760;
        else
            _6018 <= _1234;
    end
    assign _6015 = _367 & _366;
    assign _6019 = _6015 & _6018;
    assign _6011 = _6010 & _1234;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6014 <= _1760;
        else
            _6014 <= _6011;
    end
    assign _6020 = _6014 | _6019;
    assign _6027 = _6020 | _6026;
    assign _6031 = _6027 ? _3307 : _6029;
    assign _6033 = _5521 ? _1760 : _6031;
    assign _250 = _6033;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5535 <= _1760;
        else
            _5535 <= _250;
    end
    assign _5541 = _5535 ? _5540 : _3427;
    always @* begin
        case (_5518)
        0:
            _6000 = _5541;
        1:
            _6000 = _5912;
        2:
            _6000 = _5995;
        default:
            _6000 = _5999;
        endcase
    end
    assign _6037 = _6000 == _1889;
    assign _6035 = _5518 == _3162;
    assign _6040 = _6035 ? _6039 : _6037;
    assign _5527 = f_act_en & _3026;
    assign _5528 = _5527 & _1234;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5531 <= _1760;
        else
            _5531 <= _5528;
    end
    assign _5523 = _3068 & _1234;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5526 <= _1760;
        else
            _5526 <= _5523;
    end
    assign _5522 = _254[2:2];
    assign _5532 = _5522 ? _5531 : _5526;
    assign _6041 = _5532 ? _6040 : _1230;
    assign _5518 = _254[1:0];
    assign _5520 = _5518 == _3349;
    assign _1231 = _570[5:5];
    assign _1232 = _1231 ^ f_slot;
    assign _1233 = _641 & _1232;
    assign _1234 = ~ _1233;
    assign _5517 = f_start_ok & _1234;
    assign _5521 = _5517 | _5520;
    assign _6043 = _5521 ? _1760 : _6041;
    assign _251 = _6043;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1230 <= _1760;
        else
            _1230 <= _251;
    end
    assign _1235 = _1230 & _1234;
    assign _1223 = _570[3:3];
    assign _1224 = _1223 ^ f_slot;
    assign _1225 = _641 & _1224;
    assign _1226 = ~ _1225;
    assign _6057 = _6055 ? _3307 : _1222;
    assign _6058 = _2730 ? _6057 : _1222;
    assign _6059 = _3605 ? _1222 : _6058;
    assign _6060 = _2721 ? _6059 : _1222;
    assign _6062 = _2772 ? _1760 : _6060;
    assign _6064 = _3556 ? _1760 : _6062;
    assign _252 = _6064;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1222 <= _1760;
        else
            _1222 <= _252;
    end
    assign _1227 = _1222 & _1226;
    assign _254 = host_crc_cfg;
    assign _1216 = _254[1:0];
    assign _1218 = _1216 == _3349;
    assign _1219 = ~ _1218;
    assign _1236 = _1219 ? _1235 : _1227;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6073 <= _1938;
        else
            _6073 <= _6070;
    end
    assign _6065 = _3068 ? _5599 : f_prev_rx;
    assign _6067 = f_start_ok ? _1938 : _6065;
    assign _255 = _6067;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6070 <= _1938;
        else
            _6070 <= _255;
    end
    assign _6074 = _641 ? _6073 : _6070;
    assign f_prev_rx = _6074;
    assign _1210 = ~ f_prev_rx;
    assign _1211 = f_rx_sr ^ _1210;
    assign _1212 = _1211 & _266;
    assign _1214 = _1212 == _1938;
    assign _1205 = _570[3:3];
    assign _1206 = _1205 ^ f_slot;
    assign _1207 = _641 & _1206;
    assign _1208 = ~ _1207;
    assign _6119 = 32'b11000111000001001101110101111011;
    assign _6120 = g_crc_0 == _6119;
    assign _6114 = g_crc_0[31:16];
    assign _6115 = _6114 ^ _425;
    assign _6116 = _6115 & _423;
    assign _6118 = _6116 == _1889;
    assign _6121 = _421 ? _6120 : _6118;
    assign _6089 = _3596 == _6088;
    assign _6090 = ~ _6089;
    assign _6092 = _6083 ? _6091 : g_crc_bad;
    assign _6093 = _2730 ? _6092 : g_crc_bad;
    assign _6094 = _3605 ? g_crc_bad : _6093;
    assign _6095 = _2721 ? _6094 : g_crc_bad;
    assign _6097 = _2772 ? _1760 : _6095;
    assign _257 = _6097;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_crc_bad <= _1760;
        else
            g_crc_bad <= _257;
    end
    assign _6091 = g_crc_bad | _6090;
    assign _6108 = ~ _6091;
    assign _6106 = 6'b000001;
    assign _6107 = g_left == _6106;
    assign _6109 = _6107 ? _6108 : _1204;
    assign _6110 = _6083 ? _6109 : _1204;
    assign _6111 = _2730 ? _6110 : _1204;
    assign _6112 = _3605 ? _1204 : _6111;
    assign _6113 = _2721 ? _6112 : _1204;
    assign _6101 = ~ _3556;
    assign _6099 = ~ _2772;
    assign _6098 = g_rx_push & _439;
    assign _6100 = _6098 & _6099;
    assign _6102 = _6100 & _6101;
    assign _258 = _6102;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_resid_chk <= _1760;
        else
            g_resid_chk <= _258;
    end
    assign _6122 = g_resid_chk ? _6121 : _6113;
    assign _6124 = _2772 ? _1760 : _6122;
    assign _6126 = _3556 ? _1760 : _6124;
    assign _259 = _6126;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1204 <= _1760;
        else
            _1204 <= _259;
    end
    assign _1209 = _1204 & _1208;
    assign f_flag13 = _270 ? _1214 : _1209;
    assign _1197 = _570[3:3];
    assign _1198 = _1197 ^ f_slot;
    assign _1199 = _641 & _1198;
    assign _1200 = ~ _1199;
    assign _1201 = _1196 & _1200;
    assign _1187 = _570[2:2];
    assign _1188 = _1187 ^ f_slot;
    assign _1189 = _641 & _1188;
    assign _1190 = ~ _1189;
    assign _6130 = _3533 ? _3307 : _6128;
    assign _6128 = _3499 ? _3307 : _1186;
    assign _6131 = _2401 ? _6130 : _6128;
    assign _6133 = _2452 ? _1760 : _6131;
    assign _6135 = _3484 ? _1760 : _6133;
    assign _260 = _6135;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1186 <= _1760;
        else
            _1186 <= _260;
    end
    assign _1191 = _1186 & _1190;
    assign _1179 = _570[2:2];
    assign _1180 = _1179 ^ f_slot;
    assign _1181 = _641 & _1180;
    assign _1182 = ~ _1181;
    assign _6149 = _6147 ? _3307 : _1178;
    assign _6150 = _2410 ? _6149 : _1178;
    assign _6151 = _3533 ? _1178 : _6150;
    assign _6152 = _2401 ? _6151 : _1178;
    assign _6154 = _2452 ? _1760 : _6152;
    assign _6156 = _3484 ? _1760 : _6154;
    assign _261 = _6156;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1178 <= _1760;
        else
            _1178 <= _261;
    end
    assign _1183 = _1178 & _1182;
    assign _1171 = _570[2:2];
    assign _1172 = _1171 ^ f_slot;
    assign _1173 = _641 & _1172;
    assign _1174 = ~ _1173;
    assign _6202 = g_crc == _6119;
    assign _6196 = g_crc[31:16];
    assign _6197 = _6196 ^ _513;
    assign _6198 = _6197 & _511;
    assign _6200 = _6198 == _1889;
    assign _6203 = _509 ? _6202 : _6200;
    assign _6171 = _3524 == _6170;
    assign _6172 = ~ _6171;
    assign _6174 = _6165 ? _6173 : g_crc_bad_0;
    assign _6175 = _2410 ? _6174 : g_crc_bad_0;
    assign _6176 = _3533 ? g_crc_bad_0 : _6175;
    assign _6177 = _2401 ? _6176 : g_crc_bad_0;
    assign _6179 = _2452 ? _1760 : _6177;
    assign _262 = _6179;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_crc_bad_0 <= _1760;
        else
            g_crc_bad_0 <= _262;
    end
    assign _6173 = g_crc_bad_0 | _6172;
    assign _6190 = ~ _6173;
    assign _6189 = g_left_0 == _6106;
    assign _6191 = _6189 ? _6190 : _1170;
    assign _6192 = _6165 ? _6191 : _1170;
    assign _6193 = _2410 ? _6192 : _1170;
    assign _6194 = _3533 ? _1170 : _6193;
    assign _6195 = _2401 ? _6194 : _1170;
    assign _6183 = ~ _3484;
    assign _6181 = ~ _2452;
    assign _6180 = g_rx_push_0 & _529;
    assign _6182 = _6180 & _6181;
    assign _6184 = _6182 & _6183;
    assign _263 = _6184;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_resid_chk_0 <= _1760;
        else
            g_resid_chk_0 <= _263;
    end
    assign _6204 = g_resid_chk_0 ? _6203 : _6195;
    assign _6206 = _2452 ? _1760 : _6204;
    assign _6208 = _3484 ? _1760 : _6206;
    assign _264 = _6208;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1170 <= _1760;
        else
            _1170 <= _264;
    end
    assign _1175 = _1170 & _1174;
    assign _1163 = _570[2:2];
    assign _1164 = _1163 ^ f_slot;
    assign _1165 = _641 & _1164;
    assign _1166 = ~ _1165;
    assign _1167 = _1162 & _1166;
    assign _266 = host_match_mask;
    assign _1153 = 8'b11111110;
    assign _1154 = _270 ? _266 : _1153;
    assign _268 = host_match_addr;
    assign _1149 = _268[6:0];
    assign _1150 = { _1149,
                     gnd };
    assign _270 = host_match8;
    assign _1151 = _270 ? _268 : _1150;
    assign _1152 = f_rx_sr ^ _1151;
    assign _1155 = _1152 & _1154;
    assign f_match_a = _1155 == _1938;
    assign _1145 = _272[7:7];
    assign _1143 = _272[6:6];
    assign _1141 = _272[5:5];
    assign _1139 = _272[4:4];
    assign _1137 = _272[3:3];
    assign _1135 = _272[2:2];
    assign _1133 = _272[1:1];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6282 <= _1938;
        else
            _6282 <= _6279;
    end
    assign _6225 = f_w_rx_op == _1930;
    assign _6223 = f_w_rx_op == _1929;
    assign _6226 = _6223 | _6225;
    assign _6227 = _1906 & _6226;
    assign _6274 = _6227 ? _6273 : _1938;
    assign _6276 = _6221 ? _1938 : _6274;
    assign _271 = _6276;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6279 <= _1938;
        else
            _6279 <= _271;
    end
    assign _6283 = _641 ? _6282 : _6279;
    assign _272 = _6283;
    assign _1132 = _272[0:0];
    assign _1134 = _1132 ^ _1133;
    assign _1136 = _1134 ^ _1135;
    assign _1138 = _1136 ^ _1137;
    assign _1140 = _1138 ^ _1139;
    assign _1142 = _1140 ^ _1141;
    assign _1144 = _1142 ^ _1143;
    assign _1146 = _1144 ^ _1145;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6291 <= _1760;
        else
            _6291 <= _6288;
    end
    assign _6217 = ~ _2858;
    assign _6215 = f_w_rx_pin[1:1];
    assign _6214 = f_w_rx_op == _3162;
    assign _6216 = _6214 & _6215;
    assign _6218 = _6216 & _6217;
    assign _6211 = f_w_rx_pin[2:2];
    assign _6210 = f_w_rx_op == _3349;
    assign _6212 = _6210 & _6211;
    assign _6219 = _6212 | _6218;
    assign _6220 = _1906 & _6219;
    assign _6221 = f_start_ok | _6220;
    assign _6285 = _6221 ? _1760 : _1147;
    assign _273 = _6285;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6288 <= _1760;
        else
            _6288 <= _273;
    end
    assign _6292 = _641 ? _6291 : _6288;
    assign _274 = _6292;
    assign _1147 = _274 ^ _1146;
    assign _1130 = f_rx_sr[7:7];
    assign _1128 = f_rx_sr[6:6];
    assign _1126 = f_rx_sr[5:5];
    assign _1124 = f_rx_sr[4:4];
    assign _1122 = f_rx_sr[3:3];
    assign _1120 = f_rx_sr[2:2];
    assign _1118 = f_rx_sr[1:1];
    assign _1117 = f_rx_sr[0:0];
    assign _1119 = _1117 ^ _1118;
    assign _1121 = _1119 ^ _1120;
    assign _1123 = _1121 ^ _1122;
    assign _1125 = _1123 ^ _1124;
    assign _1127 = _1125 ^ _1126;
    assign _1129 = _1127 ^ _1128;
    assign _1131 = _1129 ^ _1130;
    assign _276 = host_par_run;
    assign f_flag6 = _276 ? _1147 : _1131;
    assign _6334 = f_rx_used + _6106;
    assign _6332 = f_rx_used - _6106;
    assign _6335 = _5002 ? _6334 : _6332;
    assign _6328 = f_rx_rc - _6106;
    assign _6329 = _5016 ? _6328 : f_rx_rc;
    assign _6324 = ~ _368;
    assign _6318 = ~ f_eng_push;
    assign _6319 = _6301 & _6318;
    assign _6307 = _6301 & f_eng_push;
    assign _6306 = _6305 | _6301;
    assign _6308 = _3724 ? _6307 : _6306;
    assign _6297 = ~ _3724;
    assign _6302 = _6297 & _6301;
    assign _6309 = f_eng_wait ? _6308 : _6302;
    assign _6294 = ~ f_eng_push;
    assign _6293 = ~ f_eng_wait;
    assign _6295 = _6293 & _6294;
    assign _6296 = _368 | _6295;
    assign _6311 = _6296 ? _1760 : _6309;
    assign _277 = _6311;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6305 <= _1760;
        else
            _6305 <= _277;
    end
    assign _6320 = _6305 | _6319;
    assign _6317 = f_eng_wait & _3724;
    assign _6321 = _6317 & _6320;
    assign _6314 = ~ f_eng_push;
    assign _6315 = _6314 | _3724;
    assign _6009 = f_w_rx_pin[1:1];
    assign _6007 = ~ f_entry_now;
    assign _6008 = _3059 & _6007;
    assign _6010 = _6008 & _6009;
    assign _6298 = _6010 & _1115;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6301 <= _1760;
        else
            _6301 <= _6298;
    end
    assign _6312 = ~ f_eng_wait;
    assign _6313 = _6312 & _6301;
    assign _6316 = _6313 & _6315;
    assign _6322 = _6316 | _6321;
    assign _278 = _6322;
    assign _6325 = _278 & _6324;
    assign _6323 = ~ _366;
    assign _6326 = _6323 | _6325;
    assign _6337 = _6326 ? _6336 : _6329;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6340 <= _5464;
        else
            _6340 <= _6337;
    end
    assign f_rx_rc = _6340;
    assign _4998 = f_rx_rc == _5464;
    assign _5015 = ~ _4998;
    assign _281 = host_rx_pop;
    assign _5016 = _281 & _5015;
    assign _5001 = ~ _368;
    assign _4999 = ~ _1111;
    assign _6347 = ~ _6346;
    assign _6343 = f_eng_wait | f_eng_push;
    assign _6341 = _3662 | _3677;
    assign _6342 = _3630 | _6341;
    assign _6344 = _6342 | _6343;
    assign _6348 = _6344 & _6347;
    assign f_rx_push = _6348;
    assign _5000 = f_rx_push & _4999;
    assign _5002 = _5000 & _5001;
    assign _6330 = _5002 ^ _5016;
    assign _6336 = _6330 ? _6335 : f_rx_used;
    assign _6349 = _368 ? _6329 : _6336;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6352 <= _5464;
        else
            _6352 <= _6349;
    end
    assign f_rx_used = _6352;
    assign _1111 = f_rx_used == _3901;
    assign _1116 = _1111 & _1115;
    assign _1092 = f_rx_sr[0:0];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6401 <= _1938;
        else
            _6401 <= _6398;
    end
    assign _6391 = f_tx_sr[7:1];
    assign _6392 = { vdd,
                     _6391 };
    assign _6387 = f_tx_sr[7:4];
    assign _6388 = { _3394,
                     _6387 };
    assign _6384 = f_tx_sr[7:2];
    assign _6385 = { _3162,
                     _6384 };
    assign _6381 = f_tx_sr[7:1];
    assign _6382 = { vdd,
                     _6381 };
    assign _2979 = f_w_rx_pin[1:0];
    assign _2977 = f_w_rx_op == _3349;
    assign _2980 = _2977 ? _2979 : _3349;
    always @* begin
        case (_2980)
        0:
            _6390 = _6382;
        1:
            _6390 = _6385;
        2:
            _6390 = _6388;
        default:
            _6390 = _1936;
        endcase
    end
    assign _6393 = f_entry_now ? _6392 : _6390;
    assign _6379 = _5826[7:7];
    assign _6378 = _5826[6:6];
    assign _6377 = _5826[5:5];
    assign _6376 = _5826[4:4];
    assign _6375 = _5826[3:3];
    assign _6374 = _5826[2:2];
    assign _6373 = _5826[1:1];
    assign _6372 = _5826[0:0];
    assign _6380 = { _6372,
                     _6373,
                     _6374,
                     _6375,
                     _6376,
                     _6377,
                     _6378,
                     _6379 };
    assign _6358 = f_tb_infl ? _3307 : f_tb_ok;
    assign _6360 = _6353 ? _1760 : _6358;
    assign _6362 = _3388 ? _1760 : _6360;
    assign _284 = _6362;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_ok <= _1760;
        else
            f_tb_ok <= _284;
    end
    assign _5820 = f_tb_ok & _2863;
    assign _5821 = ~ _5820;
    assign _5822 = { _5821,
                     _5821 };
    assign _5823 = { _5822,
                     _5822 };
    assign _5824 = { _5823,
                     _5823 };
    assign _6366 = _6353 ? _1760 : f_tb_rd;
    assign _6368 = _6364 ? _1760 : _6366;
    assign _6370 = _3388 ? _1760 : _6368;
    assign _285 = _6370;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_infl <= _1760;
        else
            f_tb_infl <= _285;
    end
    assign _6371 = f_tb_infl ? _3458 : f_tb_q;
    assign _286 = _6371;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_q <= _1938;
        else
            f_tb_q <= _286;
    end
    assign _5825 = f_tb_q | _5824;
    assign _5814 = _5813[7:0];
    assign _5816 = _1109 ? _1936 : _5814;
    assign _5826 = f_tb_load ? _5825 : _5816;
    always @* begin
        case (f_a_tx_op)
        0:
            _6394 = f_tx_sr;
        1:
            _6394 = _5826;
        2:
            _6394 = _6380;
        default:
            _6394 = _6393;
        endcase
    end
    assign _6395 = f_act_en ? _6394 : f_tx_sr;
    assign _287 = _6395;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6398 <= _1938;
        else
            _6398 <= _287;
    end
    assign _6402 = _641 ? _6401 : _6398;
    assign f_tx_sr = _6402;
    assign _1091 = f_tx_sr[0:0];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6419 <= _1938;
        else
            _6419 <= _3430;
    end
    assign _290 = host_cnt_b;
    assign _6413 = _296 + _3655;
    assign _292 = host_cnt_a;
    assign _294 = host_cnt_updown;
    assign _6414 = _294 ? _6413 : _292;
    assign _6411 = _296 - _3655;
    assign _6408 = _780[30:29];
    assign _6406 = _1328[99:98];
    assign _6405 = _1322[99:98];
    assign _6404 = _1316[99:98];
    assign _6403 = _716[99:98];
    always @* begin
        case (f_winner)
        0:
            _6407 = _6403;
        1:
            _6407 = _6404;
        2:
            _6407 = _6405;
        default:
            _6407 = _6406;
        endcase
    end
    assign _6409 = f_entry_now ? _6408 : _6407;
    always @* begin
        case (_6409)
        0:
            _6415 = _296;
        1:
            _6415 = _6411;
        2:
            _6415 = _6414;
        default:
            _6415 = _290;
        endcase
    end
    assign _6416 = f_act_en ? _6415 : _296;
    assign _295 = _6416;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3430 <= _1938;
        else
            _3430 <= _295;
    end
    assign _6420 = _641 ? _6419 : _3430;
    assign _296 = _6420;
    assign _1090 = _296 == _1938;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7743 <= _1760;
        else
            _7743 <= _7740;
    end
    assign _5811 = 9'b000000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5812 <= _5811;
        else
            _5812 <= _5809;
    end
    assign _5813 = _1100 ? _5809 : _5812;
    assign _7735 = _5813[8:8];
    assign _7710 = _560 + _6106;
    assign _7708 = _560 - _6106;
    assign _7711 = _5615 ? _7710 : _7708;
    assign _3632 = _560 == _3901;
    assign _5614 = ~ _3632;
    assign _5611 = ~ _558;
    assign _298 = host_tx_push;
    assign _5612 = _298 & _5611;
    assign _3625 = _570[2:2];
    assign _3624 = _570[0:0];
    assign _3626 = _3624 ^ _3625;
    assign _3627 = _641 & _3626;
    assign _3628 = ~ _3627;
    assign _3620 = _570[2:2];
    assign _3619 = _570[1:1];
    assign _3621 = _3619 ^ _3620;
    assign _3622 = _641 & _3621;
    assign _3623 = ~ _3622;
    assign _3629 = _558 ? _3628 : _3623;
    assign _3616 = _536 & _552;
    assign _3617 = ~ _3616;
    assign _2507 = ~ g_rx_push_0;
    assign _2501 = g_bitpos_0 + _3296;
    assign _2496 = ~ _2409;
    assign g_tx_bit = _2486 & _2494;
    assign _2497 = g_tx_bit & _2496;
    assign _2498 = _2497 & g_data_left_0;
    assign _2499 = _2439 | _2498;
    assign _2502 = _2499 ? _2501 : g_bitpos_0;
    assign _2504 = _2502 == _1768;
    assign _2505 = ~ _2504;
    assign _2467 = ~ _509;
    assign _2466 = _2465 & _552;
    assign _2468 = _2466 & _2467;
    assign _2506 = _2468 & _2505;
    assign _2508 = _2506 & _2507;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2511 <= _1760;
        else
            _2511 <= _2508;
    end
    assign _2453 = _2452 & _509;
    assign _2454 = ~ _2453;
    assign _2444 = g_bitpos_0 == _3138;
    assign _2435 = g_cnt_0[5:0];
    assign _2436 = _2435 < _499;
    assign _2437 = ~ _2436;
    assign _2431 = g_cnt_0[15:6];
    assign _2433 = _2431 == _1772;
    assign _2434 = ~ _2433;
    assign _2438 = _2434 | _2437;
    assign _2415 = ~ g_hunt_0;
    assign _7697 = ~ _2203;
    assign _7698 = _552 & _7697;
    assign _7699 = _7698 | _2470;
    assign _7702 = _7699 ? _1929 : _1930;
    assign _7690 = ~ _2494;
    assign _7691 = _2486 & _7690;
    assign _7692 = _1162 | _7691;
    assign _7693 = _7692 | _7682;
    assign _7695 = _7693 ? _1930 : _7689;
    assign _7676 = g_run_0 + _3296;
    assign _7673 = g_run_0 + _3296;
    assign _7669 = vdd == g_last;
    assign _7667 = g_run_0 == _1768;
    assign _7668 = ~ _7667;
    assign _7670 = _7668 & _7669;
    assign _7674 = _7670 ? _7673 : _3296;
    assign _7665 = _539 == _1930;
    assign _7677 = _7665 ? _7676 : _7674;
    assign _7678 = _7677 == _302;
    assign _7659 = g_run_0 + _3296;
    assign _7655 = gnd == g_last;
    assign _7653 = g_run_0 == _1768;
    assign _7654 = ~ _7653;
    assign _7656 = _7654 & _7655;
    assign _7660 = _7656 ? _7659 : _3296;
    assign _7651 = _539 == _1930;
    assign _7662 = _7651 ? _1768 : _7660;
    assign _7663 = _7662 == _302;
    assign _7679 = _3524 ? _7678 : _7663;
    assign _7680 = _2404 & _7679;
    assign _7681 = ~ _7680;
    assign _7647 = g_left_0 == _6106;
    assign _7645 = g_left_0 == _5464;
    assign _7648 = _6165 ? _7647 : _7645;
    assign _7640 = g_cnt_0 + _7994;
    assign _7641 = _7640 == _2428;
    assign _7638 = g_cnt_0 == _2428;
    assign _7642 = _2430 ? _7641 : _7638;
    assign _7636 = ~ _3533;
    assign _7634 = ~ g_hunt_0;
    assign _7635 = _2401 & _7634;
    assign _7637 = _7635 & _7636;
    assign _7643 = _7637 & _7642;
    assign _7649 = _7643 & _7648;
    assign _7682 = _7649 & _7681;
    assign _7684 = _7682 ? _3162 : _7633;
    assign _7686 = _3533 ? _3349 : _7684;
    assign _7630 = _2494 ? _7628 : _3162;
    assign _7624 = _2013 & _2222;
    assign _7626 = _7624 ? _1930 : g_mode_0;
    assign _7628 = _2472 ? _1930 : _7626;
    assign _7631 = _2486 ? _7630 : _7628;
    assign _6452 = _2494 ? _6451 : _6423;
    assign _6453 = _2486 ? _6452 : _6423;
    assign _299 = _6453;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6423 <= _1760;
        else
            _6423 <= _299;
    end
    assign _6465 = ~ _6451;
    assign _6463 = ~ f_lane0_out;
    assign _6464 = _6451 ? f_lane0_out : _6463;
    always @* begin
        case (_546)
        0:
            _6466 = _6451;
        1:
            _6466 = _6464;
        2:
            _6466 = _6465;
        default:
            _6466 = _6451;
        endcase
    end
    assign _6467 = _2494 ? _6466 : _3307;
    assign _6468 = _2486 ? _6467 : f_lane0_out;
    assign _6460 = ~ _2485;
    assign _6457 = _546 == _1930;
    assign _6454 = ~ _552;
    assign _6455 = _2015 & _6454;
    assign _6458 = _6455 & _6457;
    assign _6459 = _6458 & _2400;
    assign _6461 = _6459 & _6460;
    assign _6469 = _6461 ? _6423 : _6468;
    assign _6471 = _3499 ? _3307 : _6469;
    assign _6473 = _2465 ? _3307 : _6471;
    assign _6475 = _2452 ? _3307 : _6473;
    assign _6477 = _3484 ? _3307 : _6475;
    assign _300 = _6477;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _300;
    end
    assign _3497 = _2215 == f_lane0_out;
    assign _3498 = ~ _3497;
    assign _2364 = _2358 == _1889;
    assign _2361 = _2277 == _2358;
    assign _2352 = _525[15:2];
    assign _2353 = { _3349,
                     _2352 };
    assign _2349 = _525[15:1];
    assign _2350 = { _1760,
                     _2349 };
    assign _2354 = _2350 + _2353;
    assign _2346 = _525[15:1];
    assign _2347 = { _1760,
                     _2346 };
    assign _2344 = _552 & _2224;
    assign _2355 = _2344 ? _2354 : _2347;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2358 <= _1889;
        else
            _2358 <= _2355;
    end
    assign _2359 = g_ph_0 == _2358;
    assign _2343 = ~ _2342;
    assign _2360 = _2343 & _2359;
    assign _2362 = _2336 ? _2361 : _2360;
    assign _2365 = _2234 ? _2364 : _2362;
    assign _7612 = ~ _2316;
    assign _7610 = ~ _3513;
    assign _7608 = ~ _2203;
    assign _7609 = _2224 & _7608;
    assign _7611 = _7609 & _7610;
    assign _7613 = _7611 & _7612;
    assign _7606 = ~ _6146;
    assign _7607 = g_hunt_0 & _7606;
    assign _7614 = _7607 & _7613;
    assign _7615 = _2410 ? _7614 : _7605;
    assign _3531 = _3524 == _3530;
    assign _3532 = ~ _3531;
    assign _302 = host_lane0_stuff_len;
    assign _7597 = g_run_0 + _3296;
    assign _7598 = _3524 ? _7597 : _1768;
    assign _7593 = g_run_0 + _3296;
    assign _7589 = _3524 == g_last;
    assign _7587 = g_run_0 == _1768;
    assign _7588 = ~ _7587;
    assign _7590 = _7588 & _7589;
    assign _7594 = _7590 ? _7593 : _3296;
    assign _7585 = _539 == _1930;
    assign _7599 = _7585 ? _7598 : _7594;
    assign _7600 = _3533 ? _7583 : _7599;
    assign _7579 = g_run_0 + _3296;
    assign _7580 = _6451 ? _7579 : _1768;
    assign _7575 = g_run_0 + _3296;
    assign _6480 = _3533 ? _6479 : _3524;
    assign _6478 = _2494 ? _6451 : g_last;
    assign _6479 = _2486 ? _6478 : g_last;
    assign _6481 = _2401 ? _6480 : _6479;
    assign _6483 = _2452 ? _3307 : _6481;
    assign _303 = _6483;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_last <= vdd;
        else
            g_last <= _303;
    end
    assign _3529 = ~ g_last;
    assign _3526 = _539 == _1929;
    assign _3530 = _3526 ? _3529 : gnd;
    assign _6448 = _6440[7:7];
    assign _6447 = _6440[6:6];
    assign _6446 = _6440[5:5];
    assign _6445 = _6440[4:4];
    assign _6444 = _6440[3:3];
    assign _6443 = _6440[2:2];
    assign _6442 = _6440[1:1];
    assign _6438 = _6430[7:7];
    assign _6437 = _6430[6:6];
    assign _6436 = _6430[5:5];
    assign _6435 = _6430[4:4];
    assign _6434 = _6430[3:3];
    assign _6433 = _6430[2:2];
    assign _6432 = _6430[1:1];
    assign _6431 = _6430[0:0];
    assign _6439 = { _6431,
                     _6432,
                     _6433,
                     _6434,
                     _6435,
                     _6436,
                     _6437,
                     _6438 };
    assign _6440 = _323 ? _6430 : _6439;
    assign _6441 = _6440[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6449 = _6441;
        1:
            _6449 = _6442;
        2:
            _6449 = _6443;
        3:
            _6449 = _6444;
        4:
            _6449 = _6445;
        5:
            _6449 = _6446;
        6:
            _6449 = _6447;
        default:
            _6449 = _6448;
        endcase
    end
    assign _305 = host_lane0_crc_inv;
    assign _307 = host_lane0_init;
    assign _6519 = g_crc[30:0];
    assign _6521 = { _6519,
                     _1760 };
    assign _6512 = g_crc[31:31];
    assign _6513 = _3524 ^ _6512;
    assign _6515 = _6513 ? _309 : _3981;
    assign _6509 = g_crc[30:0];
    assign _6511 = { _6509,
                     _1760 };
    assign _6516 = _6511 ^ _6515;
    assign _6505 = g_cnt_0[5:0];
    assign _6506 = _6505 < _501;
    assign _6507 = ~ _6506;
    assign _6500 = g_cnt_0[15:6];
    assign _6502 = _6500 == _1772;
    assign _6503 = ~ _6502;
    assign _6499 = ~ _529;
    assign _6504 = _6499 | _6503;
    assign _6508 = _6504 | _6507;
    assign _6517 = _6508 ? _6516 : _6498;
    assign _6518 = _2430 ? _6517 : _6498;
    assign _6522 = _6165 ? _6521 : _6518;
    assign _6523 = _2410 ? _6522 : _6498;
    assign _6524 = _3533 ? _6498 : _6523;
    assign _309 = host_lane0_poly;
    assign _6490 = g_crc[31:31];
    assign _6491 = _6451 ^ _6490;
    assign _6493 = _6491 ? _309 : _3981;
    assign _6487 = g_crc[30:0];
    assign _6489 = { _6487,
                     _1760 };
    assign _6494 = _6489 ^ _6493;
    assign _6484 = g_crc[30:0];
    assign _6486 = { _6484,
                     _1760 };
    assign _6495 = g_data_left_0 ? _6494 : _6486;
    assign _6496 = _2409 ? g_crc : _6495;
    assign _6497 = _2494 ? _6496 : g_crc;
    assign _6498 = _2486 ? _6497 : g_crc;
    assign _6525 = _2401 ? _6524 : _6498;
    assign _6526 = _2452 ? _307 : _6525;
    assign _6528 = _3484 ? _3981 : _6526;
    assign _310 = _6528;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_crc <= _3981;
        else
            g_crc <= _310;
    end
    assign _6169 = g_crc[31:31];
    assign _6170 = _6169 ^ _305;
    assign _6450 = g_data_left_0 ? _6449 : _6170;
    assign _6451 = _2409 ? _3530 : _6450;
    assign _7571 = _6451 == g_last;
    assign _7569 = g_run_0 == _1768;
    assign _7570 = ~ _7569;
    assign _7572 = _7570 & _7571;
    assign _7576 = _7572 ? _7575 : _3296;
    assign _7567 = _539 == _1930;
    assign _7581 = _7567 ? _7580 : _7576;
    assign _7582 = _2494 ? _7581 : g_run_0;
    assign _2397 = f_strobes[7:7];
    assign _2396 = f_strobes[6:6];
    assign _2395 = f_strobes[5:5];
    assign _2394 = f_strobes[4:4];
    assign _2393 = f_strobes[3:3];
    assign _2392 = f_strobes[2:2];
    assign _2391 = f_strobes[1:1];
    assign _5281 = ~ _2805;
    assign _5274 = _2806 & _5273;
    assign _6529 = _5274 ? _2814 : g_ck_slot;
    assign _5267 = _3571 | _2785;
    assign _5268 = _5267 | _2772;
    assign _5269 = _5268 | _3556;
    assign _6531 = _5269 ? _1760 : _6529;
    assign _311 = _6531;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_ck_slot <= _1760;
        else
            g_ck_slot <= _311;
    end
    assign _7228 = ~ _2529;
    assign _7229 = _467 & _7228;
    assign _7230 = _7229 | _2790;
    assign _7233 = _7230 ? _1929 : _1930;
    assign _7221 = ~ _2814;
    assign _7222 = _2806 & _7221;
    assign _7223 = _1196 | _7222;
    assign _7224 = _7223 | _7213;
    assign _7226 = _7224 ? _1930 : _7220;
    assign _7207 = g_run + _3296;
    assign _7204 = g_run + _3296;
    assign _7200 = vdd == g_last_0;
    assign _7198 = g_run == _1768;
    assign _7199 = ~ _7198;
    assign _7201 = _7199 & _7200;
    assign _7205 = _7201 ? _7204 : _3296;
    assign _7196 = _449 == _1930;
    assign _7208 = _7196 ? _7207 : _7205;
    assign _7209 = _7208 == _317;
    assign _7190 = g_run + _3296;
    assign _7186 = gnd == g_last_0;
    assign _7184 = g_run == _1768;
    assign _7185 = ~ _7184;
    assign _7187 = _7185 & _7186;
    assign _7191 = _7187 ? _7190 : _3296;
    assign _7182 = _449 == _1930;
    assign _7193 = _7182 ? _1768 : _7191;
    assign _7194 = _7193 == _317;
    assign _7210 = _3596 ? _7209 : _7194;
    assign _7211 = _2724 & _7210;
    assign _7212 = ~ _7211;
    assign _7178 = g_left == _6106;
    assign _7176 = g_left == _5464;
    assign _7179 = _6083 ? _7178 : _7176;
    assign _7171 = g_cnt + _7994;
    assign _7172 = _7171 == _2748;
    assign _7169 = g_cnt == _2748;
    assign _7173 = _2750 ? _7172 : _7169;
    assign _7167 = ~ _3605;
    assign _7165 = ~ g_hunt;
    assign _7166 = _2721 & _7165;
    assign _7168 = _7166 & _7167;
    assign _7174 = _7168 & _7173;
    assign _7180 = _7174 & _7179;
    assign _7213 = _7180 & _7212;
    assign _7215 = _7213 ? _3162 : _7164;
    assign _7217 = _3605 ? _3349 : _7215;
    assign _7161 = _2814 ? _7159 : _3162;
    assign _7155 = _2064 & _2548;
    assign _7157 = _7155 ? _1930 : g_mode;
    assign _7159 = _2792 ? _1930 : _7157;
    assign _7162 = _2806 ? _7161 : _7159;
    assign _6562 = _2814 ? _6561 : _6534;
    assign _6563 = _2806 ? _6562 : _6534;
    assign _312 = _6563;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6534 <= _1760;
        else
            _6534 <= _312;
    end
    assign _6575 = ~ _6561;
    assign _6573 = ~ f_lane1_out;
    assign _6574 = _6561 ? f_lane1_out : _6573;
    always @* begin
        case (_452)
        0:
            _6576 = _6561;
        1:
            _6576 = _6574;
        2:
            _6576 = _6575;
        default:
            _6576 = _6561;
        endcase
    end
    assign _6577 = _2814 ? _6576 : _3307;
    assign _6578 = _2806 ? _6577 : f_lane1_out;
    assign _6570 = ~ _2805;
    assign _6567 = _452 == _1930;
    assign _6564 = ~ _467;
    assign _6565 = _2066 & _6564;
    assign _6568 = _6565 & _6567;
    assign _6569 = _6568 & _2720;
    assign _6571 = _6569 & _6570;
    assign _6579 = _6571 ? _6534 : _6578;
    assign _6581 = _3571 ? _3307 : _6579;
    assign _6583 = _2785 ? _3307 : _6581;
    assign _6585 = _2772 ? _3307 : _6583;
    assign _6587 = _3556 ? _3307 : _6585;
    assign _313 = _6587;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _313;
    end
    assign _3569 = _2541 == f_lane1_out;
    assign _3570 = ~ _3569;
    assign _3563 = _452 == _1930;
    assign _3564 = ~ _3563;
    assign _3560 = ~ _457;
    assign _315 = host_lane1_readback;
    assign _3557 = ~ _467;
    assign _3558 = _2066 & _3557;
    assign _3559 = _3558 & _315;
    assign _3561 = _3559 & _3560;
    assign _3565 = _3561 & _3564;
    assign _3566 = _3565 & _2720;
    assign _3571 = _3566 & _3570;
    assign _7164 = _3571 ? _3349 : _7162;
    assign _2687 = _2681 == _1889;
    assign _2684 = _2600 == _2681;
    assign _2675 = _435[15:2];
    assign _2676 = { _3349,
                     _2675 };
    assign _2672 = _435[15:1];
    assign _2673 = { _1760,
                     _2672 };
    assign _2677 = _2673 + _2676;
    assign _2669 = _435[15:1];
    assign _2670 = { _1760,
                     _2669 };
    assign _2667 = _467 & _2550;
    assign _2678 = _2667 ? _2677 : _2670;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2681 <= _1889;
        else
            _2681 <= _2678;
    end
    assign _2682 = g_ph == _2681;
    assign _2666 = ~ _2665;
    assign _2683 = _2666 & _2682;
    assign _2685 = _2659 ? _2684 : _2683;
    assign _2688 = _2560 ? _2687 : _2685;
    assign _7147 = ~ _2639;
    assign _7145 = ~ _3585;
    assign _7143 = ~ _2529;
    assign _7144 = _2550 & _7143;
    assign _7146 = _7144 & _7145;
    assign _7148 = _7146 & _7147;
    assign _7141 = ~ _6054;
    assign _7142 = g_hunt & _7141;
    assign _7149 = _7142 & _7148;
    assign _7150 = _2730 ? _7149 : _7140;
    assign _3603 = _3596 == _3602;
    assign _3604 = ~ _3603;
    assign _317 = host_lane1_stuff_len;
    assign _7132 = g_run + _3296;
    assign _7133 = _3596 ? _7132 : _1768;
    assign _7128 = g_run + _3296;
    assign _7124 = _3596 == g_last_0;
    assign _7122 = g_run == _1768;
    assign _7123 = ~ _7122;
    assign _7125 = _7123 & _7124;
    assign _7129 = _7125 ? _7128 : _3296;
    assign _7120 = _449 == _1930;
    assign _7134 = _7120 ? _7133 : _7129;
    assign _7135 = _3605 ? _7118 : _7134;
    assign _7114 = g_run + _3296;
    assign _7115 = _6561 ? _7114 : _1768;
    assign _7110 = g_run + _3296;
    assign _6590 = _3605 ? _6589 : _3596;
    assign _6588 = _2814 ? _6561 : g_last_0;
    assign _6589 = _2806 ? _6588 : g_last_0;
    assign _6591 = _2721 ? _6590 : _6589;
    assign _6593 = _2772 ? _3307 : _6591;
    assign _318 = _6593;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_last_0 <= vdd;
        else
            g_last_0 <= _318;
    end
    assign _3601 = ~ g_last_0;
    assign _3598 = _449 == _1929;
    assign _3602 = _3598 ? _3601 : gnd;
    assign _6558 = _6550[7:7];
    assign _6557 = _6550[6:6];
    assign _6556 = _6550[5:5];
    assign _6555 = _6550[4:4];
    assign _6554 = _6550[3:3];
    assign _6553 = _6550[2:2];
    assign _6552 = _6550[1:1];
    assign _6548 = _6540[7:7];
    assign _6547 = _6540[6:6];
    assign _6546 = _6540[5:5];
    assign _6545 = _6540[4:4];
    assign _6544 = _6540[3:3];
    assign _6543 = _6540[2:2];
    assign _6542 = _6540[1:1];
    assign _6597 = _2076 ? _3458 : _6596;
    assign _319 = _6597;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6596 <= _1938;
        else
            _6596 <= _319;
    end
    assign _320 = _6596;
    assign _5806 = _5618 == _5208;
    assign _5807 = _5615 & _5806;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5808 <= _5811;
        else
            if (_5807)
                _5808 <= _5608;
    end
    assign _5800 = _5618 == _5202;
    assign _5801 = _5615 & _5800;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5802 <= _5811;
        else
            if (_5801)
                _5802 <= _5608;
    end
    assign _5794 = _5618 == _5196;
    assign _5795 = _5615 & _5794;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5796 <= _5811;
        else
            if (_5795)
                _5796 <= _5608;
    end
    assign _5788 = _5618 == _5190;
    assign _5789 = _5615 & _5788;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5790 <= _5811;
        else
            if (_5789)
                _5790 <= _5608;
    end
    assign _5782 = _5618 == _5184;
    assign _5783 = _5615 & _5782;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5784 <= _5811;
        else
            if (_5783)
                _5784 <= _5608;
    end
    assign _5776 = _5618 == _5178;
    assign _5777 = _5615 & _5776;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5778 <= _5811;
        else
            if (_5777)
                _5778 <= _5608;
    end
    assign _5770 = _5618 == _5172;
    assign _5771 = _5615 & _5770;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5772 <= _5811;
        else
            if (_5771)
                _5772 <= _5608;
    end
    assign _5764 = _5618 == _5166;
    assign _5765 = _5615 & _5764;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5766 <= _5811;
        else
            if (_5765)
                _5766 <= _5608;
    end
    assign _5758 = _5618 == _5160;
    assign _5759 = _5615 & _5758;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5760 <= _5811;
        else
            if (_5759)
                _5760 <= _5608;
    end
    assign _5752 = _5618 == _5154;
    assign _5753 = _5615 & _5752;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5754 <= _5811;
        else
            if (_5753)
                _5754 <= _5608;
    end
    assign _5746 = _5618 == _5148;
    assign _5747 = _5615 & _5746;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5748 <= _5811;
        else
            if (_5747)
                _5748 <= _5608;
    end
    assign _5740 = _5618 == _5142;
    assign _5741 = _5615 & _5740;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5742 <= _5811;
        else
            if (_5741)
                _5742 <= _5608;
    end
    assign _5734 = _5618 == _5136;
    assign _5735 = _5615 & _5734;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5736 <= _5811;
        else
            if (_5735)
                _5736 <= _5608;
    end
    assign _5728 = _5618 == _5130;
    assign _5729 = _5615 & _5728;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5730 <= _5811;
        else
            if (_5729)
                _5730 <= _5608;
    end
    assign _5722 = _5618 == _5124;
    assign _5723 = _5615 & _5722;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5724 <= _5811;
        else
            if (_5723)
                _5724 <= _5608;
    end
    assign _5716 = _5618 == _5118;
    assign _5717 = _5615 & _5716;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5718 <= _5811;
        else
            if (_5717)
                _5718 <= _5608;
    end
    assign _5710 = _5618 == _5112;
    assign _5711 = _5615 & _5710;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5712 <= _5811;
        else
            if (_5711)
                _5712 <= _5608;
    end
    assign _5704 = _5618 == _5106;
    assign _5705 = _5615 & _5704;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5706 <= _5811;
        else
            if (_5705)
                _5706 <= _5608;
    end
    assign _5698 = _5618 == _5100;
    assign _5699 = _5615 & _5698;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5700 <= _5811;
        else
            if (_5699)
                _5700 <= _5608;
    end
    assign _5692 = _5618 == _5094;
    assign _5693 = _5615 & _5692;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5694 <= _5811;
        else
            if (_5693)
                _5694 <= _5608;
    end
    assign _5686 = _5618 == _5088;
    assign _5687 = _5615 & _5686;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5688 <= _5811;
        else
            if (_5687)
                _5688 <= _5608;
    end
    assign _5680 = _5618 == _5082;
    assign _5681 = _5615 & _5680;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5682 <= _5811;
        else
            if (_5681)
                _5682 <= _5608;
    end
    assign _5674 = _5618 == _5076;
    assign _5675 = _5615 & _5674;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5676 <= _5811;
        else
            if (_5675)
                _5676 <= _5608;
    end
    assign _5668 = _5618 == _5070;
    assign _5669 = _5615 & _5668;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5670 <= _5811;
        else
            if (_5669)
                _5670 <= _5608;
    end
    assign _5662 = _5618 == _5064;
    assign _5663 = _5615 & _5662;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5664 <= _5811;
        else
            if (_5663)
                _5664 <= _5608;
    end
    assign _5656 = _5618 == _5058;
    assign _5657 = _5615 & _5656;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5658 <= _5811;
        else
            if (_5657)
                _5658 <= _5608;
    end
    assign _5650 = _5618 == _5052;
    assign _5651 = _5615 & _5650;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5652 <= _5811;
        else
            if (_5651)
                _5652 <= _5608;
    end
    assign _5644 = _5618 == _5046;
    assign _5645 = _5615 & _5644;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5646 <= _5811;
        else
            if (_5645)
                _5646 <= _5608;
    end
    assign _5638 = _5618 == _5040;
    assign _5639 = _5615 & _5638;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5640 <= _5811;
        else
            if (_5639)
                _5640 <= _5608;
    end
    assign _5632 = _5618 == _5034;
    assign _5633 = _5615 & _5632;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5634 <= _5811;
        else
            if (_5633)
                _5634 <= _5608;
    end
    assign _5626 = _5618 == _4384;
    assign _5627 = _5615 & _5626;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5628 <= _5811;
        else
            if (_5627)
                _5628 <= _5608;
    end
    assign _6599 = _5618 + _4384;
    assign _6600 = _5615 ? _6599 : _5618;
    assign _321 = _6600;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5618 <= _4382;
        else
            _5618 <= _321;
    end
    assign _5620 = _5618 == _4382;
    assign _5621 = _5615 & _5620;
    assign _6652 = g_byte[7:1];
    assign _6653 = { _3524,
                     _6652 };
    assign _6650 = g_byte[6:0];
    assign _6651 = { _6650,
                     _3524 };
    assign _323 = host_lane0_lsb_first;
    assign _6654 = _323 ? _6653 : _6651;
    assign _6655 = _2439 ? _6654 : _6649;
    assign _6656 = _2430 ? _6655 : _6649;
    assign _6657 = _2410 ? _6656 : _6649;
    assign _6658 = _3533 ? _6649 : _6657;
    assign _3457 = _598[127:120];
    assign _3456 = _598[119:112];
    assign _3455 = _598[111:104];
    assign _3454 = _598[103:96];
    assign _3453 = _598[95:88];
    assign _3452 = _598[87:80];
    assign _3451 = _598[79:72];
    assign _3450 = _598[71:64];
    assign _3449 = _598[63:56];
    assign _3448 = _598[55:48];
    assign _3447 = _598[47:40];
    assign _3446 = _598[39:32];
    assign _3445 = _598[31:24];
    assign _3444 = _598[23:16];
    assign _3443 = _598[15:8];
    assign _3442 = _598[7:0];
    assign _2155 = f_pkt_addr0[11:0];
    assign _6601 = f_pkt_addr0[11:0];
    assign _6602 = f_pkt_acc0 ? _6601 : f_pkt_wa0;
    assign _324 = _6602;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wa0 <= _1945;
        else
            f_pkt_wa0 <= _324;
    end
    assign _2156 = f_pkt_tx_req0 ? _2155 : f_pkt_wa0;
    assign _2149 = f_pkt_addr1[11:0];
    assign _6603 = f_pkt_addr1[11:0];
    assign _6604 = f_pkt_acc1 ? _6603 : f_pkt_wa1;
    assign _325 = _6604;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wa1 <= _1945;
        else
            f_pkt_wa1 <= _325;
    end
    assign _2150 = f_pkt_tx_req1 ? _2149 : f_pkt_wa1;
    assign _6605 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _326 = _6605;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_wa <= _1945;
        else
            f_tb_wa <= _326;
    end
    assign _2144 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _2892 = ~ f_sweeping;
    assign _328 = host_pkt_addr;
    assign _2885 = { gnd,
                     _328 };
    assign _2886 = _2885 < _2042;
    assign _2887 = _330 & _2886;
    assign _330 = host_pkt_we;
    assign _6606 = _2893 ? _330 : _2920;
    assign _331 = _6606;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2920 <= _1760;
        else
            _2920 <= _331;
    end
    assign _6607 = ~ _2920;
    assign _6608 = f_pkt_gh & _6607;
    assign _332 = _6608;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3435 <= _1760;
        else
            _3435 <= _332;
    end
    assign _2912 = ~ f_tb_rv;
    assign _2910 = ~ f_tb_wv;
    assign _2911 = _2877 & _2910;
    assign _2913 = _2911 & _2912;
    assign f_pkt_gh = _2913 & f_pkt_host_v;
    assign _6611 = f_pkt_gh ? _1760 : f_pkt_host_v;
    assign _6613 = _2893 ? _3307 : _6611;
    assign _6615 = f_spec_we ? _1760 : _6613;
    assign _333 = _6615;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_host_v <= _1760;
        else
            f_pkt_host_v <= _333;
    end
    assign _6616 = f_pkt_host_v | _3435;
    assign _334 = _6616;
    assign _2888 = _334 | _2887;
    assign _2889 = _336 & _2888;
    assign _2890 = ~ _2889;
    assign _336 = host_pkt_req;
    assign _2891 = _336 & _2890;
    assign _2893 = _2891 & _2892;
    assign _6617 = _2893 ? _328 : _2109;
    assign _337 = _6617;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2109 <= _1945;
        else
            _2109 <= _337;
    end
    assign _2926 = ~ f_tb_wv;
    assign _2927 = _2877 & _2926;
    assign f_tb_rd = _2927 & f_tb_rv;
    assign _6619 = f_tb_rd ? _1760 : f_tb_rv;
    assign _6621 = _6353 ? _3307 : _6619;
    assign _6363 = f_stop_me | _622;
    assign _6364 = _2863 & _6363;
    assign _6623 = _6364 ? _1760 : _6621;
    assign _6624 = _3388 ? _572 : _6623;
    assign _338 = _6624;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_rv <= _1760;
        else
            f_tb_rv <= _338;
    end
    assign _6636 = f_tb_wr ? _1760 : f_tb_wv;
    assign _2875 = f_pkt_tx_req1 | _2097;
    assign _2876 = ~ _2875;
    assign _2872 = f_pkt_tx_req0 | _2051;
    assign _2873 = ~ _2872;
    assign _2874 = _2005 & _2873;
    assign _2877 = _2874 & _2876;
    assign f_tb_wr = _2877 & f_tb_wv;
    assign _2871 = ~ f_tb_wv;
    assign _2879 = _2871 | f_tb_wr;
    assign _2133 = 4'b0101;
    assign _2134 = _340 < _2133;
    assign _2135 = ~ _2134;
    assign _2130 = 4'b0110;
    assign _2131 = _340 < _2130;
    assign _2132 = ~ _2131;
    assign _2127 = 4'b0111;
    assign _2128 = _340 < _2127;
    assign _2129 = ~ _2128;
    assign _2124 = 4'b1000;
    assign _2125 = _340 < _2124;
    assign _2126 = ~ _2125;
    assign _2121 = 4'b1001;
    assign _2122 = _340 < _2121;
    assign _2123 = ~ _2122;
    assign _2118 = 4'b1010;
    assign _2119 = _340 < _2118;
    assign _2120 = ~ _2119;
    assign _2115 = 4'b1011;
    assign _340 = host_tbl_size;
    assign _2116 = _340 < _2115;
    assign _2117 = ~ _2116;
    assign _2137 = { _2117,
                     _2120,
                     _2123,
                     _2126,
                     _2129,
                     _2132,
                     _2135,
                     _3394 };
    assign _2113 = 11'b00000000000;
    assign _6627 = f_tb_ptr[2:0];
    assign _6628 = { _6627,
                     f_rx_sr };
    assign _6625 = 11'b00000000001;
    assign _6626 = f_tb_ptr + _6625;
    assign _6629 = f_tb_addr ? _6628 : _6626;
    assign _6631 = f_tb_home ? _2113 : _6629;
    assign _3152 = f_w_rx_pin[1:0];
    assign _3154 = _3152 == _1930;
    assign f_tb_addr = _3033 & _3154;
    assign _3148 = f_w_rx_pin[1:0];
    assign _3150 = _3148 == _1929;
    assign f_tb_home = _3033 & _3150;
    assign _3156 = f_tb_home | f_tb_addr;
    assign _3157 = _3156 | f_tb_load;
    assign _3158 = _3157 | f_tb_store;
    assign _6353 = _3158 & _2863;
    assign _6632 = _6353 ? _6631 : f_tb_ptr;
    assign _3388 = f_start_ok & _2863;
    assign _6634 = _3388 ? _2113 : _6632;
    assign _341 = _6634;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_ptr <= _2113;
        else
            f_tb_ptr <= _341;
    end
    assign _2138 = f_tb_ptr & _2137;
    assign _2139 = { gnd,
                     _2138 };
    assign _343 = host_tbl_base;
    assign _2111 = { _343,
                     _3269 };
    assign f_tb_addr_now = _2111 | _2139;
    assign _2867 = { gnd,
                     f_tb_addr_now };
    assign _2868 = _2867 < _2042;
    assign _2869 = ~ _2868;
    assign _345 = host_tbl_ro;
    assign _2865 = ~ _345;
    assign _2860 = _570[4:4];
    assign _2861 = _2860 ^ f_slot;
    assign _2862 = _641 & _2861;
    assign _2863 = ~ _2862;
    assign _2864 = f_tb_store & _2863;
    assign _2866 = _2864 & _2865;
    assign _2870 = _2866 & _2869;
    assign f_tb_acc = _2870 & _2879;
    assign _6638 = f_tb_acc ? _3307 : _6636;
    assign _6640 = f_spec_we ? _1760 : _6638;
    assign _346 = _6640;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_wv <= _1760;
        else
            f_tb_wv <= _346;
    end
    assign _2106 = f_tb_wv | f_tb_rv;
    assign _2145 = _2106 ? _2144 : _2109;
    assign _2151 = f_pkt_g1 ? _2150 : _2145;
    assign _2157 = f_pkt_g0 ? _2156 : _2151;
    assign _6641 = _2157[3:0];
    assign _347 = _6641;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3441 <= _3269;
        else
            _3441 <= _347;
    end
    always @* begin
        case (_3441)
        0:
            _3458 = _3442;
        1:
            _3458 = _3443;
        2:
            _3458 = _3444;
        3:
            _3458 = _3445;
        4:
            _3458 = _3446;
        5:
            _3458 = _3447;
        6:
            _3458 = _3448;
        7:
            _3458 = _3449;
        8:
            _3458 = _3450;
        9:
            _3458 = _3451;
        10:
            _3458 = _3452;
        11:
            _3458 = _3453;
        12:
            _3458 = _3454;
        13:
            _3458 = _3455;
        14:
            _3458 = _3456;
        default:
            _3458 = _3457;
        endcase
    end
    assign _6645 = _2025 ? _3458 : _6644;
    assign _348 = _6645;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6644 <= _1938;
        else
            _6644 <= _348;
    end
    assign _349 = _6644;
    assign _6424 = ~ _552;
    assign _6425 = _536 & _6424;
    assign _6427 = _6425 ? _349 : _6426;
    assign _6429 = _3184 ? _1936 : _6427;
    assign _6430 = _3172 ? _6429 : g_byte;
    assign _6646 = g_data_left_0 ? _6430 : g_byte;
    assign _6647 = _2409 ? g_byte : _6646;
    assign _6648 = _2494 ? _6647 : g_byte;
    assign _6649 = _2486 ? _6648 : g_byte;
    assign _6659 = _2401 ? _6658 : _6649;
    assign _350 = _6659;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_byte <= _1938;
        else
            g_byte <= _350;
    end
    assign _6667 = _6666 ? g_byte_0 : _6664;
    assign _6665 = _6661 ? g_byte_0 : _6664;
    assign _6668 = _3681 ? _6667 : _6665;
    assign _351 = _6668;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6664 <= _1938;
        else
            _6664 <= _351;
    end
    assign _6773 = _3662 ? _6664 : g_byte_0;
    assign _6676 = _6675 ? f_eng_d : _6673;
    assign _6674 = _6670 ? f_eng_d : _6673;
    assign _6677 = _3724 ? _6676 : _6674;
    assign _6678 = _368 ? _6673 : _6677;
    assign _352 = _6678;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6673 <= _1938;
        else
            _6673 <= _352;
    end
    assign _5594 = f_rx_sr[0:0];
    assign _5596 = { _5594,
                     _1925 };
    assign _5592 = f_rx_sr[7:7];
    assign _5593 = { _1925,
                     _5592 };
    assign _5597 = f_rx_msb ? _5596 : _5593;
    assign _5587 = f_rx_sr[1:0];
    assign _5589 = { _5587,
                     _5464 };
    assign _5585 = f_rx_sr[7:6];
    assign _5586 = { _5464,
                     _5585 };
    assign _5590 = f_rx_msb ? _5589 : _5586;
    assign _5580 = f_rx_sr[2:0];
    assign _5582 = { _5580,
                     _4382 };
    assign _5578 = f_rx_sr[7:5];
    assign _5579 = { _4382,
                     _5578 };
    assign _5583 = f_rx_msb ? _5582 : _5579;
    assign _5573 = f_rx_sr[3:0];
    assign _5575 = { _5573,
                     _3269 };
    assign _5571 = f_rx_sr[7:4];
    assign _5572 = { _3269,
                     _5571 };
    assign _5576 = f_rx_msb ? _5575 : _5572;
    assign _5566 = f_rx_sr[4:0];
    assign _5568 = { _5566,
                     _1768 };
    assign _5564 = f_rx_sr[7:3];
    assign _5565 = { _1768,
                     _5564 };
    assign _5569 = f_rx_msb ? _5568 : _5565;
    assign _5559 = f_rx_sr[5:0];
    assign _5561 = { _5559,
                     _3349 };
    assign _5557 = f_rx_sr[7:2];
    assign _5558 = { _3349,
                     _5557 };
    assign _5562 = f_rx_msb ? _5561 : _5558;
    assign _5552 = f_rx_sr[6:0];
    assign _5554 = { _5552,
                     _1760 };
    assign _5550 = f_rx_sr[7:1];
    assign _5551 = { _1760,
                     _5550 };
    assign _5555 = f_rx_msb ? _5554 : _5551;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6693 <= _1760;
        else
            _6693 <= _6690;
    end
    assign _6682 = f_a_rx_op == _1930;
    assign _6684 = _6682 ? _3307 : f_rx_msb;
    assign _6680 = f_a_rx_op == _1929;
    assign _6686 = _6680 ? _1760 : _6684;
    assign _6687 = f_act_en ? _6686 : f_rx_msb;
    assign _353 = _6687;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6690 <= _1760;
        else
            _6690 <= _353;
    end
    assign _6694 = _641 ? _6693 : _6690;
    assign f_rx_msb = _6694;
    assign _5548 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5546 = f_rx_n[2:0];
    assign _5547 = _1768 - _5546;
    always @* begin
        case (_5547)
        0:
            _5598 = _5548;
        1:
            _5598 = _5555;
        2:
            _5598 = _5562;
        3:
            _5598 = _5569;
        4:
            _5598 = _5576;
        5:
            _5598 = _5583;
        6:
            _5598 = _5590;
        default:
            _5598 = _5597;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6722 <= _1938;
        else
            _6722 <= _6719;
    end
    assign _6712 = _6273[3:0];
    assign _6711 = f_rx_sr[3:0];
    assign _6713 = { _6711,
                     _6712 };
    assign _6709 = _6273[1:0];
    assign _6708 = f_rx_sr[5:0];
    assign _6710 = { _6708,
                     _6709 };
    assign _6706 = _6273[0:0];
    assign _6705 = f_rx_sr[6:0];
    assign _6707 = { _6705,
                     _6706 };
    always @* begin
        case (_6267)
        0:
            _6714 = _6707;
        1:
            _6714 = _6710;
        2:
            _6714 = _6713;
        default:
            _6714 = _6273;
        endcase
    end
    assign _6702 = f_rx_sr[7:4];
    assign _6701 = _6273[3:0];
    assign _6703 = { _6701,
                     _6702 };
    assign _6699 = f_rx_sr[7:2];
    assign _6698 = _6273[1:0];
    assign _6700 = { _6698,
                     _6699 };
    assign _6696 = f_rx_sr[7:1];
    always @* begin
        case (_6267)
        0:
            _6272 = _3655;
        1:
            _6272 = _2982;
        2:
            _6272 = _2983;
        default:
            _6272 = _1936;
        endcase
    end
    assign _6255 = _6253[7:4];
    assign _6256 = { _3269,
                     _6255 };
    assign _6251 = _6249[7:2];
    assign _6252 = { _3349,
                     _6251 };
    assign _6247 = _6245[7:1];
    assign _6248 = { _1760,
                     _6247 };
    assign _356 = host_rx_inv;
    assign _6242 = { _356,
                     _356 };
    assign _6243 = { _6242,
                     _6242 };
    assign _6244 = { _6243,
                     _6243 };
    assign _6245 = f_pins_s ^ _6244;
    assign _6241 = _6238[0:0];
    assign _6249 = _6241 ? _6248 : _6245;
    assign _6240 = _6238[1:1];
    assign _6253 = _6240 ? _6252 : _6249;
    assign _6239 = _6238[2:2];
    assign _6257 = _6239 ? _6256 : _6253;
    assign _6273 = _6257 & _6272;
    assign _6695 = _6273[0:0];
    assign _6697 = { _6695,
                     _6696 };
    always @* begin
        case (_6267)
        0:
            _6704 = _6697;
        1:
            _6704 = _6700;
        2:
            _6704 = _6703;
        default:
            _6704 = _6273;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6715 = f_rx_sr;
        1:
            _6715 = _6704;
        2:
            _6715 = _6714;
        default:
            _6715 = f_rx_sr;
        endcase
    end
    assign _6716 = f_act_en ? _6715 : f_rx_sr;
    assign _357 = _6716;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6719 <= _1938;
        else
            _6719 <= _357;
    end
    assign _6723 = _641 ? _6722 : _6719;
    assign f_rx_sr = _6723;
    assign _5599 = f_partial ? _5598 : f_rx_sr;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_eng_d <= _1938;
        else
            f_eng_d <= _5599;
    end
    assign _6675 = f_eng_wait & f_eng_push;
    assign _6763 = _6675 ? f_eng_wait : _1760;
    assign _6669 = ~ f_eng_wait;
    assign _6670 = _6669 & f_eng_push;
    assign _6761 = _6670 ? _3307 : f_eng_wait;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6750 <= _3269;
        else
            _6750 <= _6747;
    end
    assign _6739 = _6737[3:0];
    assign _6265 = _360[4:3];
    assign _360 = host_rx_group;
    assign _6262 = _360[2:0];
    assign _6238 = _6237[2:0];
    assign _6263 = _6238 == _6262;
    assign _6266 = _6263 ? _6265 : _3349;
    assign _6236 = _362[39:35];
    assign _6235 = _362[34:30];
    assign _6234 = _362[29:25];
    assign _6233 = _362[24:20];
    assign _6232 = _362[19:15];
    assign _6231 = _362[14:10];
    assign _6230 = _362[9:5];
    assign _362 = host_rx_map;
    assign _6229 = _362[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6237 = _6229;
        1:
            _6237 = _6230;
        2:
            _6237 = _6231;
        3:
            _6237 = _6232;
        4:
            _6237 = _6233;
        5:
            _6237 = _6234;
        6:
            _6237 = _6235;
        default:
            _6237 = _6236;
        endcase
    end
    assign _6258 = _6237[4:3];
    assign _6260 = _6258 == _3349;
    assign _6261 = ~ _6260;
    assign _6267 = _6261 ? _6258 : _6266;
    always @* begin
        case (_6267)
        0:
            _6736 = _4384;
        1:
            _6736 = _5034;
        2:
            _6736 = _5046;
        default:
            _6736 = _5070;
        endcase
    end
    assign _6731 = { gnd,
                     f_rx_n };
    assign _6737 = _6731 + _6736;
    assign _6738 = _5070 < _6737;
    assign _6741 = _6738 ? _2124 : _6739;
    assign _6727 = f_a_rx_op == _3162;
    assign _6729 = _6727 ? _3269 : f_rx_n;
    assign _6725 = f_a_rx_op == _1930;
    assign _6742 = _6725 ? _6741 : _6729;
    assign _6724 = f_a_rx_op == _1929;
    assign _6743 = _6724 ? _6741 : _6742;
    assign _6744 = f_act_en ? _6743 : f_rx_n;
    assign _363 = _6744;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6747 <= _3269;
        else
            _6747 <= _363;
    end
    assign _6751 = _641 ? _6750 : _6747;
    assign f_rx_n = _6751;
    assign _3065 = f_rx_n == _3269;
    assign _3066 = ~ _3065;
    assign _3061 = f_w_rx_pin[0:0];
    assign _3060 = ~ f_entry_now;
    assign f_partial = _3060 & _3061;
    assign _3063 = ~ f_partial;
    assign _3067 = _3063 | _3066;
    assign _2857 = f_w_rx_op == _3162;
    assign _2849 = f_w_rx_pin[2:2];
    assign _2850 = _572 & _2849;
    assign _2858 = _2850 & _2857;
    assign f_tb_store = _2858 & _1906;
    assign _3058 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _3349 : f_w_rx_op;
    assign _3056 = f_a_rx_op == _3162;
    assign _3057 = f_act_en & _3056;
    assign _3059 = _3057 & _3058;
    assign _3068 = _3059 & _3067;
    assign _3714 = _3068 & _1115;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_eng_push <= _1760;
        else
            f_eng_push <= _3714;
    end
    assign _3723 = f_eng_wait | f_eng_push;
    assign _3720 = _3662 | _3677;
    assign _3721 = ~ _3720;
    assign _3719 = ~ _3630;
    assign _3722 = _3719 & _3721;
    assign _3724 = _3722 & _3723;
    assign _6764 = _3724 ? _6763 : _6761;
    assign _1112 = _570[1:1];
    assign _1113 = _1112 ^ f_slot;
    assign _1114 = _641 & _1113;
    assign _1115 = ~ _1114;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6758 <= _1760;
        else
            _6758 <= _1115;
    end
    assign _366 = host_rx_commit;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6754 <= _1760;
        else
            _6754 <= f_viol_now;
    end
    assign _367 = _6754;
    assign _6755 = _367 & _366;
    assign _6759 = _6755 & _6758;
    assign _368 = _6759;
    assign _6766 = _368 ? _1760 : _6764;
    assign _369 = _6766;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_eng_wait <= _1760;
        else
            f_eng_wait <= _369;
    end
    assign _6772 = f_eng_wait ? _6673 : f_eng_d;
    assign _6666 = _3662 & _3677;
    assign _6770 = _6666 ? _3662 : _1760;
    assign _3672 = _570[3:3];
    assign _3671 = _570[0:0];
    assign _3673 = _3671 ^ _3672;
    assign _3674 = _641 & _3673;
    assign _3675 = ~ _3674;
    assign _3667 = _570[3:3];
    assign _3666 = _570[1:1];
    assign _3668 = _3666 ^ _3667;
    assign _3669 = _641 & _3668;
    assign _3670 = ~ _3669;
    assign _3676 = _558 ? _3675 : _3670;
    assign _3663 = _446 & _467;
    assign _3664 = ~ _3663;
    assign _3665 = _2832 & _3664;
    assign _3677 = _3665 & _3676;
    assign _6660 = ~ _3662;
    assign _6661 = _6660 & _3677;
    assign _6768 = _6661 ? _3307 : _3662;
    assign _6771 = _3681 ? _6770 : _6768;
    assign _370 = _6771;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3662 <= _1760;
        else
            _3662 <= _370;
    end
    assign _3680 = _3662 | _3677;
    assign _3679 = ~ _3630;
    assign _3681 = _3679 & _3680;
    assign _6774 = _3681 ? _6773 : _6772;
    assign _6775 = _3630 ? g_byte : _6774;
    assign _371 = _6775;
    assign _372 = _371;
    assign _5607 = { gnd,
                     _372 };
    assign _374 = host_tx_data;
    assign _376 = host_tx_mark;
    assign _5606 = { _376,
                     _374 };
    assign _5608 = _559 ? _5607 : _5606;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5622 <= _5811;
        else
            if (_5621)
                _5622 <= _5608;
    end
    assign _6780 = _5605 + _4384;
    assign _6777 = ~ f_tx_empty;
    assign _4187 = ~ _467;
    assign _4188 = _446 & _4187;
    assign _4189 = ~ _4188;
    assign _4190 = _4186 & _4189;
    assign _4180 = ~ _552;
    assign _4181 = _536 & _4180;
    assign _4182 = ~ _4181;
    assign _4183 = _4179 & _4182;
    assign _4191 = _4183 | _4190;
    assign _4164 = ~ f_tb_load;
    assign _3025 = f_a_tx_op == _1930;
    assign _3023 = f_a_tx_op == _1929;
    assign _3026 = _3023 | _3025;
    assign _4163 = f_act_en & _3026;
    assign _4165 = _4163 & _4164;
    assign _4166 = _4165 & _1100;
    assign _6776 = _4166 | _4191;
    assign _377 = _6776;
    assign _6778 = _377 & _6777;
    assign _6781 = _6778 ? _6780 : _5605;
    assign _378 = _6781;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5605 <= _4382;
        else
            _5605 <= _378;
    end
    always @* begin
        case (_5605)
        0:
            _5809 = _5622;
        1:
            _5809 = _5628;
        2:
            _5809 = _5634;
        3:
            _5809 = _5640;
        4:
            _5809 = _5646;
        5:
            _5809 = _5652;
        6:
            _5809 = _5658;
        7:
            _5809 = _5664;
        8:
            _5809 = _5670;
        9:
            _5809 = _5676;
        10:
            _5809 = _5682;
        11:
            _5809 = _5688;
        12:
            _5809 = _5694;
        13:
            _5809 = _5700;
        14:
            _5809 = _5706;
        15:
            _5809 = _5712;
        16:
            _5809 = _5718;
        17:
            _5809 = _5724;
        18:
            _5809 = _5730;
        19:
            _5809 = _5736;
        20:
            _5809 = _5742;
        21:
            _5809 = _5748;
        22:
            _5809 = _5754;
        23:
            _5809 = _5760;
        24:
            _5809 = _5766;
        25:
            _5809 = _5772;
        26:
            _5809 = _5778;
        27:
            _5809 = _5784;
        28:
            _5809 = _5790;
        29:
            _5809 = _5796;
        30:
            _5809 = _5802;
        default:
            _5809 = _5808;
        endcase
    end
    assign _6426 = _5809[7:0];
    assign _6535 = ~ _467;
    assign _6536 = _446 & _6535;
    assign _6537 = _6536 ? _320 : _6426;
    assign _6539 = _3232 ? _1936 : _6537;
    assign _6788 = g_byte_0[7:1];
    assign _6789 = { _3596,
                     _6788 };
    assign _6786 = g_byte_0[6:0];
    assign _6787 = { _6786,
                     _3596 };
    assign _6790 = _381 ? _6789 : _6787;
    assign _6791 = _2759 ? _6790 : _6785;
    assign _6792 = _2750 ? _6791 : _6785;
    assign _6793 = _2730 ? _6792 : _6785;
    assign _6794 = _3605 ? _6785 : _6793;
    assign _6782 = g_data_left ? _6540 : g_byte_0;
    assign _6783 = _2729 ? g_byte_0 : _6782;
    assign _6784 = _2814 ? _6783 : g_byte_0;
    assign _6785 = _2806 ? _6784 : g_byte_0;
    assign _6795 = _2721 ? _6794 : _6785;
    assign _379 = _6795;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_byte_0 <= _1938;
        else
            g_byte_0 <= _379;
    end
    assign _6540 = _3220 ? _6539 : g_byte_0;
    assign _6541 = _6540[0:0];
    assign _6549 = { _6541,
                     _6542,
                     _6543,
                     _6544,
                     _6545,
                     _6546,
                     _6547,
                     _6548 };
    assign _381 = host_lane1_lsb_first;
    assign _6550 = _381 ? _6540 : _6549;
    assign _6551 = _6550[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _6559 = _6551;
        1:
            _6559 = _6552;
        2:
            _6559 = _6553;
        3:
            _6559 = _6554;
        4:
            _6559 = _6555;
        5:
            _6559 = _6556;
        6:
            _6559 = _6557;
        default:
            _6559 = _6558;
        endcase
    end
    assign _383 = host_lane1_crc_inv;
    assign _385 = host_lane1_init;
    assign _6831 = g_crc_0[30:0];
    assign _6833 = { _6831,
                     _1760 };
    assign _6824 = g_crc_0[31:31];
    assign _6825 = _3596 ^ _6824;
    assign _6827 = _6825 ? _387 : _3981;
    assign _6821 = g_crc_0[30:0];
    assign _6823 = { _6821,
                     _1760 };
    assign _6828 = _6823 ^ _6827;
    assign _6817 = g_cnt[5:0];
    assign _6818 = _6817 < _413;
    assign _6819 = ~ _6818;
    assign _6812 = g_cnt[15:6];
    assign _6814 = _6812 == _1772;
    assign _6815 = ~ _6814;
    assign _6811 = ~ _439;
    assign _6816 = _6811 | _6815;
    assign _6820 = _6816 | _6819;
    assign _6829 = _6820 ? _6828 : _6810;
    assign _6830 = _2750 ? _6829 : _6810;
    assign _6834 = _6083 ? _6833 : _6830;
    assign _6835 = _2730 ? _6834 : _6810;
    assign _6836 = _3605 ? _6810 : _6835;
    assign _387 = host_lane1_poly;
    assign _6802 = g_crc_0[31:31];
    assign _6803 = _6561 ^ _6802;
    assign _6805 = _6803 ? _387 : _3981;
    assign _6799 = g_crc_0[30:0];
    assign _6801 = { _6799,
                     _1760 };
    assign _6806 = _6801 ^ _6805;
    assign _6796 = g_crc_0[30:0];
    assign _6798 = { _6796,
                     _1760 };
    assign _6807 = g_data_left ? _6806 : _6798;
    assign _6808 = _2729 ? g_crc_0 : _6807;
    assign _6809 = _2814 ? _6808 : g_crc_0;
    assign _6810 = _2806 ? _6809 : g_crc_0;
    assign _6837 = _2721 ? _6836 : _6810;
    assign _6838 = _2772 ? _385 : _6837;
    assign _6840 = _3556 ? _3981 : _6838;
    assign _388 = _6840;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_crc_0 <= _3981;
        else
            g_crc_0 <= _388;
    end
    assign _6087 = g_crc_0[31:31];
    assign _6088 = _6087 ^ _383;
    assign _6560 = g_data_left ? _6559 : _6088;
    assign _6561 = _2729 ? _3602 : _6560;
    assign _7106 = _6561 == g_last_0;
    assign _7104 = g_run == _1768;
    assign _7105 = ~ _7104;
    assign _7107 = _7105 & _7106;
    assign _7111 = _7107 ? _7110 : _3296;
    assign _7102 = _449 == _1930;
    assign _7116 = _7102 ? _7115 : _7111;
    assign _7117 = _2814 ? _7116 : g_run;
    assign _2717 = f_strobes[7:7];
    assign _2716 = f_strobes[6:6];
    assign _2715 = f_strobes[5:5];
    assign _2714 = f_strobes[4:4];
    assign _2713 = f_strobes[3:3];
    assign _2712 = f_strobes[2:2];
    assign _2711 = f_strobes[1:1];
    assign _2710 = f_strobes[0:0];
    assign _390 = host_lane1_samp_dly;
    always @* begin
        case (_390)
        0:
            f_samp1 = _2710;
        1:
            f_samp1 = _2711;
        2:
            f_samp1 = _2712;
        3:
            f_samp1 = _2713;
        4:
            f_samp1 = _2714;
        5:
            f_samp1 = _2715;
        6:
            f_samp1 = _2716;
        default:
            f_samp1 = _2717;
        endcase
    end
    assign _2707 = ~ _2701;
    assign _2708 = _2704 & _2707;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2704 <= _1760;
        else
            _2704 <= _2701;
    end
    assign _2705 = ~ _2704;
    assign _2697 = _672[7:7];
    assign _2696 = _672[6:6];
    assign _2695 = _672[5:5];
    assign _2694 = _672[4:4];
    assign _2693 = _672[3:3];
    assign _2692 = _672[2:2];
    assign _2691 = _672[1:1];
    assign _2690 = _672[0:0];
    assign _392 = host_lane1_clk_pin;
    always @* begin
        case (_392)
        0:
            _2698 = _2690;
        1:
            _2698 = _2691;
        2:
            _2698 = _2692;
        3:
            _2698 = _2693;
        4:
            _2698 = _2694;
        5:
            _2698 = _2695;
        6:
            _2698 = _2696;
        default:
            _2698 = _2697;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2701 <= _1760;
        else
            _2701 <= _2698;
    end
    assign _2706 = _2701 & _2705;
    assign _394 = host_lane1_clk_edge;
    assign _2709 = _394 ? _2708 : _2706;
    assign _2719 = _2528 ? f_samp1 : _2709;
    assign _2801 = g_ph == _1889;
    assign _2798 = ~ _2665;
    assign _2797 = ~ _2659;
    assign _2799 = _2797 & _2798;
    assign _2802 = _2799 & _2801;
    assign _2803 = _2560 ? vdd : _2802;
    assign _2796 = ~ _2556;
    assign _2804 = _2796 & _2803;
    assign _2805 = _2529 ? _2719 : _2804;
    assign _2794 = ~ _467;
    assign _7099 = ~ _2091;
    assign _2089 = f_pkt_addr1 < _2042;
    assign _2090 = ~ _2089;
    assign _2084 = { gnd,
                     _2081 };
    assign _396 = host_pkt1_start;
    assign _2083 = { gnd,
                     _396 };
    assign f_pkt_addr1 = _2083 + _2084;
    assign _2086 = f_pkt_addr1[12:12];
    assign _2087 = ~ _2086;
    assign _398 = host_pkt1_len;
    assign _6858 = 12'b000000000001;
    assign _6859 = _2081 + _6858;
    assign _6856 = _2081 + _6858;
    assign _6854 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6857 = _6854 ? _6856 : _2081;
    assign _2093 = _446 & _467;
    assign _2097 = _2093 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2097;
    assign _6842 = f_pkt_wr1 ? _1760 : f_pkt_wv1;
    assign _6844 = f_pkt_acc1 ? _3307 : _6842;
    assign _6846 = f_spec_we ? _1760 : _6844;
    assign _399 = _6846;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wv1 <= _1760;
        else
            f_pkt_wv1 <= _399;
    end
    assign _2835 = ~ f_pkt_wv1;
    assign _2837 = _2835 | f_pkt_wr1;
    assign _2833 = _446 & _467;
    assign _2827 = ~ g_rx_push;
    assign _2821 = g_bitpos + _3296;
    assign _2816 = ~ _2729;
    assign g_tx_bit_0 = _2806 & _2814;
    assign _2817 = g_tx_bit_0 & _2816;
    assign _2818 = _2817 & g_data_left;
    assign _2819 = _2759 | _2818;
    assign _2822 = _2819 ? _2821 : g_bitpos;
    assign _2824 = _2822 == _1768;
    assign _2825 = ~ _2824;
    assign _2787 = ~ _421;
    assign _2786 = _2785 & _467;
    assign _2788 = _2786 & _2787;
    assign _2826 = _2788 & _2825;
    assign _2828 = _2826 & _2827;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2831 <= _1760;
        else
            _2831 <= _2828;
    end
    assign _2773 = _2772 & _421;
    assign _2774 = ~ _2773;
    assign _2764 = g_bitpos == _3138;
    assign g_rx_push = _2759 & _2764;
    assign _2775 = g_rx_push & _2774;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_push_r <= _1760;
        else
            g_push_r <= _2775;
    end
    assign _2832 = g_push_r | _2831;
    assign f_pkt_push1 = _2832 & _2833;
    assign _2838 = f_pkt_push1 & _2837;
    assign f_pkt_acc1 = _2838 & _2091;
    assign _6860 = f_pkt_acc1 ? _6859 : _6857;
    assign _6862 = _6853 ? _1945 : _6860;
    assign _400 = _6862;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2081 <= _1945;
        else
            _2081 <= _400;
    end
    assign _2082 = _2081 < _398;
    assign _2088 = _2082 & _2087;
    assign _2091 = _2088 & _2090;
    assign _2077 = ~ _2076;
    assign _2072 = ~ _2071;
    assign _2067 = _2064 | _2066;
    assign _6888 = _6853 ? _3307 : _2061;
    assign _6890 = _6886 ? _1760 : _6888;
    assign _401 = _6890;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2061 <= _1760;
        else
            _2061 <= _401;
    end
    assign _2057 = ~ _467;
    assign _2058 = _446 & _2057;
    assign _2062 = _2058 & _2061;
    assign _2068 = _2062 & _2067;
    assign _2073 = _2068 & _2072;
    assign _2078 = _2073 & _2077;
    assign f_pkt_tx_req1 = _2078 & _2091;
    assign _2098 = f_pkt_tx_req1 | _2097;
    assign _2054 = f_pkt_tx_req0 | _2051;
    assign _2055 = ~ _2054;
    assign _2056 = _2005 & _2055;
    assign f_pkt_g1 = _2056 & _2098;
    assign _6891 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6893 = _6853 ? _1760 : _6891;
    assign _6895 = _6886 ? _1760 : _6893;
    assign _402 = _6895;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2076 <= _1760;
        else
            _2076 <= _402;
    end
    assign _7092 = _2076 ? _3307 : _2071;
    assign _403 = _2071;
    assign _3231 = ~ _403;
    assign _3225 = _570[3:3];
    assign _3224 = _570[0:0];
    assign _3226 = _3224 ^ _3225;
    assign _3227 = _641 & _3226;
    assign _3228 = ~ _3227;
    assign _3229 = ~ _3228;
    assign _3230 = f_tx_empty | _3229;
    assign _3222 = ~ _467;
    assign _3223 = _446 & _3222;
    assign _3232 = _3223 ? _3231 : _3230;
    assign _4185 = ~ _3232;
    assign _6903 = g_bitpos + _3296;
    assign _2755 = g_cnt[5:0];
    assign _2756 = _2755 < _411;
    assign _2757 = ~ _2756;
    assign _2751 = g_cnt[15:6];
    assign _2753 = _2751 == _1772;
    assign _2754 = ~ _2753;
    assign _2758 = _2754 | _2757;
    assign _2759 = _2750 & _2758;
    assign _6904 = _2759 ? _6903 : _6901;
    assign _6905 = _2750 ? _6904 : _6901;
    assign _6906 = _2730 ? _6905 : _6901;
    assign _6907 = _3605 ? _6901 : _6906;
    assign _6897 = g_bitpos + _3296;
    assign _6898 = g_data_left ? _6897 : g_bitpos;
    assign _6899 = _2729 ? g_bitpos : _6898;
    assign _6900 = _2814 ? _6899 : g_bitpos;
    assign _6901 = _2806 ? _6900 : g_bitpos;
    assign _6908 = _2721 ? _6907 : _6901;
    assign _6910 = _2772 ? _1768 : _6908;
    assign _404 = _6910;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_bitpos <= _1768;
        else
            g_bitpos <= _404;
    end
    assign _3219 = g_bitpos == _1768;
    assign _6926 = _6925 ? _6923 : g_lim;
    assign _6927 = g_len_cap ? _6926 : g_lim;
    assign _405 = _6927;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_lim <= _1938;
        else
            g_lim <= _405;
    end
    assign _2747 = { _1938,
                     g_lim };
    assign _407 = host_lane1_frame_bits;
    assign _6918 = g_sr[3:0];
    assign _409 = host_lane1_len_max;
    assign _6919 = _409 < _6918;
    assign _6920 = _6919 ? _409 : _6918;
    assign _6922 = { _1760,
                     _6920,
                     _1768 };
    assign _411 = host_lane1_skip;
    assign _6916 = { _3349,
                     _411 };
    assign _6923 = _6916 + _6922;
    assign _6924 = { _1938,
                     _6923 };
    assign _6925 = _6924 < _407;
    assign _6948 = _6925 ? _3307 : g_len_known;
    assign _413 = host_lane1_len_pos;
    assign _6934 = g_cnt[5:0];
    assign _6935 = _6934 == _413;
    assign _6930 = g_cnt[15:6];
    assign _6932 = _6930 == _1772;
    assign _6928 = ~ _439;
    assign _415 = host_lane1_len_en;
    assign _6929 = _415 & _6928;
    assign _6933 = _6929 & _6932;
    assign _6936 = _6933 & _6935;
    assign _6938 = _6936 ? _3307 : g_len_cap;
    assign _6939 = _2750 ? _6938 : g_len_cap;
    assign _6940 = _2730 ? _6939 : g_len_cap;
    assign _6941 = _3605 ? g_len_cap : _6940;
    assign _6942 = _2721 ? _6941 : g_len_cap;
    assign _6944 = g_len_cap ? _1760 : _6942;
    assign _6946 = _2772 ? _1760 : _6944;
    assign _416 = _6946;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_len_cap <= _1760;
        else
            g_len_cap <= _416;
    end
    assign _6949 = g_len_cap ? _6948 : g_len_known;
    assign _6951 = _2772 ? _1760 : _6949;
    assign _417 = _6951;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_len_known <= _1760;
        else
            g_len_known <= _417;
    end
    assign _2748 = g_len_known ? _2747 : _407;
    assign _7081 = g_cnt + _7994;
    assign _2735 = ~ g_hunt;
    assign _2731 = _2721 & _2730;
    assign _2736 = _2731 & _2735;
    assign _2750 = _2736 & g_data_left;
    assign _7082 = _2750 ? _7081 : _7079;
    assign _7083 = _2730 ? _7082 : _7079;
    assign _7084 = _3605 ? _7079 : _7083;
    assign _7075 = g_cnt + _7994;
    assign _7076 = g_data_left ? _7075 : g_cnt;
    assign _7077 = _2729 ? g_cnt : _7076;
    assign _419 = host_lane1_crc_width;
    assign _7066 = g_left - _6106;
    assign _6081 = ~ g_data_left;
    assign _421 = host_lane1_align;
    assign _7050 = _467 & _421;
    assign _423 = host_lane1_sync_mask;
    assign _425 = host_lane1_sync;
    assign _6953 = _452 == _1929;
    assign _6954 = _6953 ? _2541 : g_prev;
    assign _6955 = _2721 ? _6954 : g_prev;
    assign _6957 = _2772 ? _3307 : _6955;
    assign _426 = _6957;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_prev <= vdd;
        else
            g_prev <= _426;
    end
    assign _3595 = _2541 == g_prev;
    assign _6959 = _6958 ? _2541 : _3591;
    assign _6960 = _2721 ? _3591 : _6959;
    assign _427 = _6960;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3591 <= _1760;
        else
            _3591 <= _427;
    end
    assign _3587 = ~ _2639;
    assign _2638 = ~ g_slip;
    assign _2633 = _2630[17:0];
    assign _2629 = 19'b0000000000000000000;
    assign _2627 = _2567 + _2569;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2630 <= _2629;
        else
            _2630 <= _2627;
    end
    assign _2631 = _2630[18:18];
    assign _2632 = ~ _2631;
    assign _2634 = { _2632,
                     _2633 };
    assign _2625 = _2617[17:0];
    assign _2623 = _2617[18:18];
    assign _2624 = ~ _2623;
    assign _2626 = { _2624,
                     _2625 };
    assign _2635 = _2626 < _2634;
    assign _2620 = _2617[17:0];
    assign _2615 = ~ _2595;
    assign _2614 = ~ _2613;
    assign _2616 = _2614 & _2615;
    assign _2610 = { gnd,
                     g_ph };
    assign _2603 = g_ph == _1889;
    assign _2604 = { _2603,
                     _2603 };
    assign _2605 = { _2604,
                     _2604 };
    assign _2606 = { _2605,
                     _2605 };
    assign _2607 = { _2606,
                     _2606 };
    assign _2608 = { _2607,
                     _2603 };
    assign _2601 = { gnd,
                     _2600 };
    assign _2609 = _2601 | _2608;
    assign _2594 = ~ _2593;
    assign _7029 = ~ g_hoff;
    assign _7026 = _2064 & _2548;
    assign _7027 = _7026 & _2550;
    assign _7028 = _7027 ? _2593 : g_hoff;
    assign _2661 = _2645 < g_ph;
    assign _2662 = ~ _2661;
    assign _2600 = g_ph - _7994;
    assign _7011 = g_ph + _7994;
    assign _7012 = _2665 ? _7011 : g_ph;
    assign _7013 = _2659 ? _2600 : _7012;
    assign _7015 = _2560 ? _1889 : _7013;
    assign _7016 = _2556 ? _2645 : _7015;
    assign _7018 = _7016 + _7994;
    assign _6994 = _6990 == _1844;
    assign _6986 = { gnd,
                     _435 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6989 <= _1844;
        else
            _6989 <= _6986;
    end
    assign _6981 = 17'b00000000000000001;
    assign _6980 = { gnd,
                     _435 };
    assign _6982 = _6980 - _6981;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6985 <= _1844;
        else
            _6985 <= _6982;
    end
    assign _429 = host_lane1_div_frac;
    assign _6998 = { gnd,
                     _429 };
    assign _7000 = _6999[7:0];
    assign _7001 = _6996 ? _7000 : _6969;
    assign _7002 = _6966 ? _7001 : _6969;
    assign _7004 = _2772 ? _1938 : _7002;
    assign _430 = _7004;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6969 <= _1938;
        else
            _6969 <= _430;
    end
    assign _6997 = { gnd,
                     _6969 };
    assign _6999 = _6997 + _6998;
    assign _7005 = _6999[8:8];
    assign _7006 = _6996 ? _7005 : g_extra;
    assign _7007 = _6966 ? _7006 : g_extra;
    assign _7009 = _2772 ? _1760 : _7007;
    assign _431 = _7009;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_extra <= _1760;
        else
            g_extra <= _431;
    end
    assign _6990 = g_extra ? _6989 : _6985;
    assign _6976 = { gnd,
                     g_ph };
    assign _6991 = _6976 == _6990;
    assign _2664 = _2639 & _2663;
    assign _2665 = _2664 & g_hoff;
    assign _6974 = ~ _2665;
    assign _2658 = ~ g_hoff;
    assign _2657 = _2639 & _2656;
    assign _2659 = _2657 & _2658;
    assign _6973 = ~ _2659;
    assign _6975 = _6973 & _6974;
    assign _6992 = _6975 & _6991;
    assign _2558 = ~ _2550;
    assign _2559 = _2064 | _2558;
    assign _2560 = _2548 & _2559;
    assign _6995 = _2560 ? _6994 : _6992;
    assign _6971 = ~ _2556;
    assign _6970 = ~ _2529;
    assign _6972 = _6970 & _6971;
    assign _6996 = _6972 & _6995;
    assign _7020 = _6996 ? _1889 : _7018;
    assign _6965 = ~ _2529;
    assign _6962 = _2064 & _2548;
    assign _6961 = _2066 | _1196;
    assign _6963 = _6961 | _6962;
    assign _6964 = _6963 | _2792;
    assign _6966 = _6964 & _6965;
    assign _7021 = _6966 ? _7020 : g_ph;
    assign _7023 = _2772 ? _1889 : _7021;
    assign _432 = _7023;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_ph <= _1889;
        else
            g_ph <= _432;
    end
    assign _2660 = g_ph < _2645;
    assign _2588 = _2257[7:7];
    assign _2587 = _2257[6:6];
    assign _2586 = _2257[5:5];
    assign _2585 = _2257[4:4];
    assign _2584 = _2257[3:3];
    assign _2583 = _2257[2:2];
    assign _2582 = _2257[1:1];
    assign _2581 = _2257[0:0];
    always @* begin
        case (_454)
        0:
            _2589 = _2581;
        1:
            _2589 = _2582;
        2:
            _2589 = _2583;
        3:
            _2589 = _2584;
        4:
            _2589 = _2585;
        5:
            _2589 = _2586;
        6:
            _2589 = _2587;
        default:
            _2589 = _2588;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2592 <= _1760;
        else
            _2592 <= _2589;
    end
    assign _2593 = _2592 == _2541;
    assign _2612 = ~ g_hoff;
    assign _2613 = _2612 & _2593;
    assign _2663 = _2613 ? _2662 : _2660;
    assign _2654 = _2617[17:0];
    assign _2652 = _2617[18:18];
    assign _2653 = ~ _2652;
    assign _2655 = { _2653,
                     _2654 };
    assign _2650 = _2647[17:0];
    assign _2641 = _435[15:1];
    assign _2642 = { _1760,
                     _2641 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2645 <= _1889;
        else
            _2645 <= _2642;
    end
    assign _2647 = { gnd,
                     _2645,
                     _1929 };
    assign _2648 = _2647[18:18];
    assign _2649 = ~ _2648;
    assign _2651 = { _2649,
                     _2650 };
    assign _2656 = _2651 < _2655;
    assign _7024 = _2656 | _2663;
    assign _7025 = _2639 & _7024;
    assign _7030 = _7025 ? _7029 : _7028;
    assign _7031 = _2556 ? _2593 : _7030;
    assign _7033 = _2772 ? _1760 : _7031;
    assign _433 = _7033;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_hoff <= _1760;
        else
            g_hoff <= _433;
    end
    assign _2595 = g_hoff & _2594;
    assign _2611 = _2595 ? _2610 : _2609;
    assign _2617 = { _2611,
                     _2616,
                     vdd };
    assign _2618 = _2617[18:18];
    assign _2619 = ~ _2618;
    assign _2621 = { _2619,
                     _2620 };
    assign _2576 = _2573[17:0];
    assign _2569 = { _1768,
                     _435 };
    assign _435 = host_lane1_div_int;
    assign _2565 = _435[15:1];
    assign _2567 = { _3349,
                     _2565,
                     _3349 };
    assign _2570 = _2567 - _2569;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2573 <= _2629;
        else
            _2573 <= _2570;
    end
    assign _2574 = _2573[18:18];
    assign _2575 = ~ _2574;
    assign _2577 = { _2575,
                     _2576 };
    assign _2622 = _2577 < _2621;
    assign _2636 = _2622 & _2635;
    assign _1196 = g_mode == _3162;
    assign _2562 = _2066 | _1196;
    assign _2561 = _2548 & _2550;
    assign _2563 = _2561 & _2562;
    assign _2637 = _2563 & _2636;
    assign _2639 = _2637 & _2638;
    assign _6958 = _2639 | _2556;
    assign _7035 = _6958 ? _3307 : _3585;
    assign _7037 = _2721 ? _1760 : _7035;
    assign _7039 = _2772 ? _1760 : _7037;
    assign _436 = _7039;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3585 <= _1760;
        else
            _3585 <= _436;
    end
    assign _3581 = ~ _2529;
    assign _3582 = _2550 & _3581;
    assign _3586 = _3582 & _3585;
    assign _3588 = _3586 & _3587;
    assign _3592 = _3588 ? _3591 : _2541;
    assign _3580 = _452 == _1929;
    assign _3596 = _3580 ? _3595 : _3592;
    assign _7040 = _2730 ? _6050 : g_sr;
    assign _7041 = _3605 ? g_sr : _7040;
    assign _7042 = _2721 ? _7041 : g_sr;
    assign _7044 = _2772 ? _1889 : _7042;
    assign _437 = _7044;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_sr <= _1889;
        else
            g_sr <= _437;
    end
    assign _6049 = g_sr[14:0];
    assign _6050 = { _6049,
                     _3596 };
    assign _6051 = _6050 ^ _425;
    assign _6052 = _6051 & _423;
    assign _6054 = _6052 == _1889;
    assign _439 = host_lane1_crc_resid;
    assign _6044 = ~ _439;
    assign _6045 = _6044 | g_hunt;
    assign _6055 = _6045 & _6054;
    assign _7046 = _6055 ? _1760 : g_hunt;
    assign _7047 = _2730 ? _7046 : g_hunt;
    assign _7048 = _3605 ? g_hunt : _7047;
    assign _7049 = _2721 ? _7048 : g_hunt;
    assign _7051 = _2772 ? _7050 : _7049;
    assign _440 = _7051;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_hunt <= _1760;
        else
            g_hunt <= _440;
    end
    assign _6079 = ~ g_hunt;
    assign _6078 = _2721 & _2730;
    assign _6080 = _6078 & _6079;
    assign _6082 = _6080 & _6081;
    assign _6083 = _6082 & _2813;
    assign _7067 = _6083 ? _7066 : _7064;
    assign _2730 = ~ _2729;
    assign _7068 = _2730 ? _7067 : _7064;
    assign _7069 = _3605 ? _7064 : _7068;
    assign _7060 = g_left - _6106;
    assign _7061 = g_data_left ? g_left : _7060;
    assign _7062 = _2729 ? g_left : _7061;
    assign _7063 = _2814 ? _7062 : g_left;
    assign _7064 = _2806 ? _7063 : g_left;
    assign _7070 = _2721 ? _7069 : _7064;
    assign _7071 = _7058 ? _419 : _7070;
    assign _7073 = _2772 ? _5464 : _7071;
    assign _441 = _7073;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_left <= _5464;
        else
            g_left <= _441;
    end
    assign _2812 = g_left == _5464;
    assign _2813 = ~ _2812;
    assign _2807 = _2729 | g_data_left;
    assign _2814 = _2807 | _2813;
    assign _7078 = _2814 ? _7077 : g_cnt;
    assign _7079 = _2806 ? _7078 : g_cnt;
    assign _7085 = _2721 ? _7084 : _7079;
    assign _7087 = _2772 ? _1889 : _7085;
    assign _442 = _7087;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_cnt <= _1889;
        else
            g_cnt <= _442;
    end
    assign g_data_left = g_cnt < _2748;
    assign _3216 = ~ _2729;
    assign _3217 = _3216 & g_data_left;
    assign _3220 = _3217 & _3219;
    assign _4184 = _2806 & _3220;
    assign _4186 = _4184 & _4185;
    assign _7088 = ~ _467;
    assign _7089 = _446 & _7088;
    assign _7090 = _7089 & _4186;
    assign _7094 = _7090 ? _1760 : _7092;
    assign _6852 = f_lane_cmd == _3285;
    assign _6847 = _570[3:3];
    assign _6848 = _6847 ^ f_slot;
    assign _6849 = _641 & _6848;
    assign _6850 = ~ _6849;
    assign _6853 = _6850 & _6852;
    assign _7096 = _6853 ? _1760 : _7094;
    assign _6878 = _570[3:3];
    assign _6879 = _6878 ^ f_slot;
    assign _6880 = _641 & _6879;
    assign _6881 = ~ _6880;
    assign _6882 = ~ _6881;
    assign _6883 = _554 | _6882;
    assign _6884 = _3476 & _6883;
    assign _6875 = f_lane_cmd == _3287;
    assign _6870 = _570[3:3];
    assign _6871 = _6870 ^ f_slot;
    assign _6872 = _641 & _6871;
    assign _6873 = ~ _6872;
    assign _6876 = _6873 & _6875;
    assign _6877 = _6876 | _3471;
    assign _6885 = _6877 | _6884;
    assign _6868 = f_lane_cmd == _3128;
    assign _6863 = _570[3:3];
    assign _6864 = _6863 ^ f_slot;
    assign _6865 = _641 & _6864;
    assign _6866 = ~ _6865;
    assign _6869 = _6866 & _6868;
    assign _6886 = _6869 | _6885;
    assign _7098 = _6886 ? _1760 : _7096;
    assign _443 = _7098;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2071 <= _1760;
        else
            _2071 <= _443;
    end
    assign _7100 = _2071 | _7099;
    assign _444 = _7100;
    assign _2789 = ~ _467;
    assign _446 = host_pkt1_en;
    assign _2790 = _446 & _2789;
    assign _2064 = g_mode == _1929;
    assign _2791 = _2064 & _2790;
    assign _2792 = _2791 & _444;
    assign _2793 = _2066 | _2792;
    assign _2795 = _2793 & _2794;
    assign _2806 = _2795 & _2805;
    assign _7118 = _2806 ? _7117 : g_run;
    assign _7136 = _2721 ? _7135 : _7118;
    assign _7138 = _2772 ? _1768 : _7136;
    assign _447 = _7138;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_run <= _1768;
        else
            g_run <= _447;
    end
    assign _2728 = g_run == _317;
    assign _449 = host_lane1_stuff;
    assign _2723 = _449 == _3349;
    assign _2724 = ~ _2723;
    assign _2729 = _2724 & _2728;
    assign _3605 = _2729 & _3604;
    assign _7151 = _3605 ? _7140 : _7150;
    assign _7140 = _2556 ? _1760 : g_slip;
    assign _7152 = _2721 ? _7151 : _7140;
    assign _7154 = _2772 ? _1760 : _7152;
    assign _450 = _7154;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_slip <= _1760;
        else
            g_slip <= _450;
    end
    assign _452 = host_lane1_code;
    assign _2550 = _452 == _1930;
    assign _2547 = ~ _2529;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2544 <= _1760;
        else
            _2544 <= _2541;
    end
    assign _2537 = _672[7:7];
    assign _2536 = _672[6:6];
    assign _2535 = _672[5:5];
    assign _2534 = _672[4:4];
    assign _2533 = _672[3:3];
    assign _2532 = _672[2:2];
    assign _2531 = _672[1:1];
    assign _2530 = _672[0:0];
    assign _454 = host_lane1_data_pin;
    always @* begin
        case (_454)
        0:
            _2538 = _2530;
        1:
            _2538 = _2531;
        2:
            _2538 = _2532;
        3:
            _2538 = _2533;
        4:
            _2538 = _2534;
        5:
            _2538 = _2535;
        6:
            _2538 = _2536;
        default:
            _2538 = _2537;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2541 <= _1760;
        else
            _2541 <= _2538;
    end
    assign _2545 = _2541 ^ _2544;
    assign _2546 = _467 & _2545;
    assign _2548 = _2546 & _2547;
    assign _2551 = _2548 & _2550;
    assign _2552 = _2551 & _2066;
    assign _2556 = _2552 & g_slip;
    assign _2557 = ~ _2556;
    assign _2689 = _2557 & _2688;
    assign _2528 = _467 & _465;
    assign _2529 = _457 | _2528;
    assign _2720 = _2529 ? _2719 : _2689;
    assign _2527 = _2066 & _467;
    assign _2721 = _2527 & _2720;
    assign _7218 = _2721 ? _7217 : _7164;
    assign _2784 = f_lane_cmd == _3128;
    assign _2779 = _570[3:3];
    assign _2780 = _2779 ^ f_slot;
    assign _2781 = _641 & _2780;
    assign _2782 = ~ _2781;
    assign _2785 = _2782 & _2784;
    assign _7220 = _2785 ? _3349 : _7218;
    assign _7057 = f_lane_cmd == _3138;
    assign _7052 = _570[3:3];
    assign _7053 = _7052 ^ f_slot;
    assign _7054 = _641 & _7053;
    assign _7055 = ~ _7054;
    assign _7058 = _7055 & _7057;
    assign _7227 = _7058 ? _7226 : _7220;
    assign _2771 = f_lane_cmd == _3285;
    assign _2766 = _570[3:3];
    assign _2767 = _2766 ^ f_slot;
    assign _2768 = _641 & _2767;
    assign _2769 = ~ _2768;
    assign _2772 = _2769 & _2771;
    assign _7234 = _2772 ? _7233 : _7227;
    assign _3549 = _570[3:3];
    assign _3550 = _3549 ^ f_slot;
    assign _3551 = _641 & _3550;
    assign _3552 = ~ _3551;
    assign _3553 = ~ _3552;
    assign _3554 = _554 | _3553;
    assign _3555 = _3476 & _3554;
    assign _3546 = f_lane_cmd == _3287;
    assign _3541 = _570[3:3];
    assign _3542 = _3541 ^ f_slot;
    assign _3543 = _641 & _3542;
    assign _3544 = ~ _3543;
    assign _3547 = _3544 & _3546;
    assign _3548 = _3547 | _3471;
    assign _3556 = _3548 | _3555;
    assign _7236 = _3556 ? _3349 : _7234;
    assign _455 = _7236;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_mode <= _3349;
        else
            g_mode <= _455;
    end
    assign _2066 = g_mode == _1930;
    assign _457 = host_lane1_clk_pin_en;
    assign _5272 = ~ _457;
    assign _459 = host_lane1_ck_en;
    assign _5270 = ~ _467;
    assign _5271 = _5270 & _459;
    assign _5273 = _5271 & _5272;
    assign _5275 = _5273 & _2066;
    assign _5279 = _5275 & g_ck_slot;
    assign _5280 = _5279 & _2720;
    assign f_strobe1 = _5280 & _5281;
    assign _5303 = ~ _2485;
    assign _5296 = _2486 & _5295;
    assign _7237 = _5296 ? _2494 : g_ck_slot_0;
    assign _5289 = _3499 | _2465;
    assign _5290 = _5289 | _2452;
    assign _5291 = _5290 | _3484;
    assign _7239 = _5291 ? _1760 : _7237;
    assign _460 = _7239;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_ck_slot_0 <= _1760;
        else
            g_ck_slot_0 <= _460;
    end
    assign _5294 = ~ _548;
    assign _462 = host_lane0_ck_en;
    assign _5292 = ~ _552;
    assign _5293 = _5292 & _462;
    assign _5295 = _5293 & _5294;
    assign _5297 = _5295 & _2015;
    assign _5301 = _5297 & g_ck_slot_0;
    assign _5302 = _5301 & _2400;
    assign f_strobe0 = _5302 & _5303;
    assign _7240 = f_strobe0 | f_strobe1;
    assign _463 = _7240;
    assign _7294 = f_strobes[6:0];
    assign _7295 = { _7294,
                     _463 };
    assign _465 = host_lane1_samp_lane;
    assign _467 = host_lane1_dir;
    assign _7288 = f_lane_cmd == _3285;
    assign _7283 = _570[3:3];
    assign _7284 = _7283 ^ f_slot;
    assign _7285 = _641 & _7284;
    assign _7286 = ~ _7285;
    assign _7289 = _7286 & _7288;
    assign _7290 = _7289 & _467;
    assign _7291 = _7290 & _465;
    assign _7279 = f_lane_cmd == _3296;
    assign _7274 = _570[2:2];
    assign _7275 = _7274 ^ f_slot;
    assign _7276 = _641 & _7275;
    assign _7277 = ~ _7276;
    assign _7280 = _7277 & _7279;
    assign _7281 = _7280 & _552;
    assign _7282 = _7281 & _544;
    assign _7292 = _7282 | _7291;
    assign _7265 = _570[3:3];
    assign _7266 = _7265 ^ f_slot;
    assign _7267 = _641 & _7266;
    assign _7268 = ~ _7267;
    assign _7269 = ~ _7268;
    assign _7270 = _554 | _7269;
    assign _7271 = _3476 & _7270;
    assign _7262 = f_lane_cmd == _3287;
    assign _7257 = _570[3:3];
    assign _7258 = _7257 ^ f_slot;
    assign _7259 = _641 & _7258;
    assign _7260 = ~ _7259;
    assign _7263 = _7260 & _7262;
    assign _7264 = _7263 | _3471;
    assign _7272 = _7264 | _7271;
    assign _7249 = _570[2:2];
    assign _7250 = _7249 ^ f_slot;
    assign _7251 = _641 & _7250;
    assign _7252 = ~ _7251;
    assign _7253 = ~ _7252;
    assign _7254 = _554 | _7253;
    assign _7255 = _3476 & _7254;
    assign _7246 = f_lane_cmd == _3287;
    assign _7241 = _570[2:2];
    assign _7242 = _7241 ^ f_slot;
    assign _7243 = _641 & _7242;
    assign _7244 = ~ _7243;
    assign _7247 = _7244 & _7246;
    assign _7248 = _7247 | _3471;
    assign _7256 = _7248 | _7255;
    assign _7273 = _7256 | _7272;
    assign _7293 = _7273 | _7292;
    assign _468 = _7293;
    assign _7297 = _468 ? _1938 : _7295;
    assign _469 = _7297;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_strobes <= _1938;
        else
            f_strobes <= _469;
    end
    assign _2390 = f_strobes[0:0];
    assign _471 = host_lane0_samp_dly;
    always @* begin
        case (_471)
        0:
            f_samp0 = _2390;
        1:
            f_samp0 = _2391;
        2:
            f_samp0 = _2392;
        3:
            f_samp0 = _2393;
        4:
            f_samp0 = _2394;
        5:
            f_samp0 = _2395;
        6:
            f_samp0 = _2396;
        default:
            f_samp0 = _2397;
        endcase
    end
    assign _2384 = ~ _2378;
    assign _2385 = _2381 & _2384;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2381 <= _1760;
        else
            _2381 <= _2378;
    end
    assign _2382 = ~ _2381;
    assign _2374 = _672[7:7];
    assign _2373 = _672[6:6];
    assign _2372 = _672[5:5];
    assign _2371 = _672[4:4];
    assign _2370 = _672[3:3];
    assign _2369 = _672[2:2];
    assign _2368 = _672[1:1];
    assign _2367 = _672[0:0];
    assign _473 = host_lane0_clk_pin;
    always @* begin
        case (_473)
        0:
            _2375 = _2367;
        1:
            _2375 = _2368;
        2:
            _2375 = _2369;
        3:
            _2375 = _2370;
        4:
            _2375 = _2371;
        5:
            _2375 = _2372;
        6:
            _2375 = _2373;
        default:
            _2375 = _2374;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2378 <= _1760;
        else
            _2378 <= _2375;
    end
    assign _2383 = _2378 & _2382;
    assign _475 = host_lane0_clk_edge;
    assign _2386 = _475 ? _2385 : _2383;
    assign _2399 = _2202 ? f_samp0 : _2386;
    assign _2481 = g_ph_0 == _1889;
    assign _2478 = ~ _2342;
    assign _2477 = ~ _2336;
    assign _2479 = _2477 & _2478;
    assign _2482 = _2479 & _2481;
    assign _2483 = _2234 ? vdd : _2482;
    assign _2476 = ~ _2230;
    assign _2484 = _2476 & _2483;
    assign _2485 = _2203 ? _2399 : _2484;
    assign _2474 = ~ _552;
    assign _7564 = ~ _2045;
    assign _2038 = 7'b1000000;
    assign _7301 = _2038 < _477;
    assign _477 = host_spec_locs;
    assign _7299 = _477 == _1925;
    assign _7302 = _7299 | _7301;
    assign _7304 = _7302 ? _2038 : _477;
    assign _7305 = f_spec_we ? _7304 : _2040;
    assign _478 = _7305;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2040 <= _2038;
        else
            _2040 <= _478;
    end
    assign _2042 = { _2040,
                     _5464 };
    assign _2043 = f_pkt_addr0 < _2042;
    assign _2044 = ~ _2043;
    assign _2033 = { gnd,
                     _2030 };
    assign _480 = host_pkt0_start;
    assign _2032 = { gnd,
                     _480 };
    assign f_pkt_addr0 = _2032 + _2033;
    assign _2035 = f_pkt_addr0[12:12];
    assign _2036 = ~ _2035;
    assign _482 = host_pkt0_len;
    assign _7324 = _2030 + _6858;
    assign _7321 = _2030 + _6858;
    assign _7319 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7322 = _7319 ? _7321 : _2030;
    assign _2047 = _536 & _552;
    assign _2051 = _2047 & f_pkt_wv0;
    assign f_pkt_wr0 = f_pkt_g0 & _2051;
    assign _7307 = f_pkt_wr0 ? _1760 : f_pkt_wv0;
    assign _7309 = f_pkt_acc0 ? _3307 : _7307;
    assign _484 = host_spec_locs_we;
    assign f_spec_we = _484 & _662;
    assign _7311 = f_spec_we ? _1760 : _7309;
    assign _485 = _7311;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wv0 <= _1760;
        else
            f_pkt_wv0 <= _485;
    end
    assign _2515 = ~ f_pkt_wv0;
    assign _2517 = _2515 | f_pkt_wr0;
    assign _2513 = _536 & _552;
    assign f_pkt_push0 = _2512 & _2513;
    assign _2518 = f_pkt_push0 & _2517;
    assign f_pkt_acc0 = _2518 & _2045;
    assign _7325 = f_pkt_acc0 ? _7324 : _7322;
    assign _7327 = _7318 ? _1945 : _7325;
    assign _486 = _7327;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2030 <= _1945;
        else
            _2030 <= _486;
    end
    assign _2031 = _2030 < _482;
    assign _2037 = _2031 & _2036;
    assign _2045 = _2037 & _2044;
    assign _2026 = ~ _2025;
    assign _2021 = ~ _2020;
    assign _2016 = _2013 | _2015;
    assign _7353 = _7318 ? _3307 : _2010;
    assign _7355 = _7351 ? _1760 : _7353;
    assign _487 = _7355;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2010 <= _1760;
        else
            _2010 <= _487;
    end
    assign _2006 = ~ _552;
    assign _2007 = _536 & _2006;
    assign _2011 = _2007 & _2010;
    assign _2017 = _2011 & _2016;
    assign _2022 = _2017 & _2021;
    assign _2027 = _2022 & _2026;
    assign f_pkt_tx_req0 = _2027 & _2045;
    assign _2052 = f_pkt_tx_req0 | _2051;
    assign _1998 = ~ f_sweeping;
    assign _489 = host_rec_we;
    assign _1997 = _489 & _662;
    assign f_store_we = _1997 & _1998;
    assign _2001 = f_beat < _3287;
    assign f_fetch_rd = f_in_fetch & _2001;
    assign _2003 = f_fetch_rd | f_sweeping;
    assign _2004 = _2003 | f_store_we;
    assign _2005 = ~ _2004;
    assign f_pkt_g0 = _2005 & _2052;
    assign _7356 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7358 = _7318 ? _1760 : _7356;
    assign _7360 = _7351 ? _1760 : _7358;
    assign _490 = _7360;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2025 <= _1760;
        else
            _2025 <= _490;
    end
    assign _7557 = _2025 ? _3307 : _2020;
    assign _491 = _2020;
    assign _3183 = ~ _491;
    assign _3177 = _570[2:2];
    assign _3176 = _570[0:0];
    assign _3178 = _3176 ^ _3177;
    assign _3179 = _641 & _3178;
    assign _3180 = ~ _3179;
    assign _3181 = ~ _3180;
    assign _3182 = f_tx_empty | _3181;
    assign _3174 = ~ _552;
    assign _3175 = _536 & _3174;
    assign _3184 = _3175 ? _3183 : _3182;
    assign _4178 = ~ _3184;
    assign _7368 = g_bitpos_0 + _3296;
    assign _7369 = _2439 ? _7368 : _7366;
    assign _7370 = _2430 ? _7369 : _7366;
    assign _7371 = _2410 ? _7370 : _7366;
    assign _7372 = _3533 ? _7366 : _7371;
    assign _7362 = g_bitpos_0 + _3296;
    assign _7363 = g_data_left_0 ? _7362 : g_bitpos_0;
    assign _7364 = _2409 ? g_bitpos_0 : _7363;
    assign _7365 = _2494 ? _7364 : g_bitpos_0;
    assign _7366 = _2486 ? _7365 : g_bitpos_0;
    assign _7373 = _2401 ? _7372 : _7366;
    assign _7375 = _2452 ? _1768 : _7373;
    assign _492 = _7375;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_bitpos_0 <= _1768;
        else
            g_bitpos_0 <= _492;
    end
    assign _3171 = g_bitpos_0 == _1768;
    assign _7391 = _7390 ? _7388 : g_lim_0;
    assign _7392 = g_len_cap_0 ? _7391 : g_lim_0;
    assign _493 = _7392;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_lim_0 <= _1938;
        else
            g_lim_0 <= _493;
    end
    assign _2427 = { _1938,
                     g_lim_0 };
    assign _495 = host_lane0_frame_bits;
    assign _7383 = g_sr_0[3:0];
    assign _497 = host_lane0_len_max;
    assign _7384 = _497 < _7383;
    assign _7385 = _7384 ? _497 : _7383;
    assign _7387 = { _1760,
                     _7385,
                     _1768 };
    assign _499 = host_lane0_skip;
    assign _7381 = { _3349,
                     _499 };
    assign _7388 = _7381 + _7387;
    assign _7389 = { _1938,
                     _7388 };
    assign _7390 = _7389 < _495;
    assign _7413 = _7390 ? _3307 : g_len_known_0;
    assign _501 = host_lane0_len_pos;
    assign _7399 = g_cnt_0[5:0];
    assign _7400 = _7399 == _501;
    assign _7395 = g_cnt_0[15:6];
    assign _7397 = _7395 == _1772;
    assign _7393 = ~ _529;
    assign _503 = host_lane0_len_en;
    assign _7394 = _503 & _7393;
    assign _7398 = _7394 & _7397;
    assign _7401 = _7398 & _7400;
    assign _7403 = _7401 ? _3307 : g_len_cap_0;
    assign _7404 = _2430 ? _7403 : g_len_cap_0;
    assign _7405 = _2410 ? _7404 : g_len_cap_0;
    assign _7406 = _3533 ? g_len_cap_0 : _7405;
    assign _7407 = _2401 ? _7406 : g_len_cap_0;
    assign _7409 = g_len_cap_0 ? _1760 : _7407;
    assign _7411 = _2452 ? _1760 : _7409;
    assign _504 = _7411;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_len_cap_0 <= _1760;
        else
            g_len_cap_0 <= _504;
    end
    assign _7414 = g_len_cap_0 ? _7413 : g_len_known_0;
    assign _7416 = _2452 ? _1760 : _7414;
    assign _505 = _7416;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_len_known_0 <= _1760;
        else
            g_len_known_0 <= _505;
    end
    assign _2428 = g_len_known_0 ? _2427 : _495;
    assign _7546 = g_cnt_0 + _7994;
    assign _7547 = _2430 ? _7546 : _7544;
    assign _7548 = _2410 ? _7547 : _7544;
    assign _7549 = _3533 ? _7544 : _7548;
    assign _7540 = g_cnt_0 + _7994;
    assign _7541 = g_data_left_0 ? _7540 : g_cnt_0;
    assign _7542 = _2409 ? g_cnt_0 : _7541;
    assign _507 = host_lane0_crc_width;
    assign _7531 = g_left_0 - _6106;
    assign _6163 = ~ g_data_left_0;
    assign _509 = host_lane0_align;
    assign _7515 = _552 & _509;
    assign _511 = host_lane0_sync_mask;
    assign _513 = host_lane0_sync;
    assign _7418 = _546 == _1929;
    assign _7419 = _7418 ? _2215 : g_prev_0;
    assign _7420 = _2401 ? _7419 : g_prev_0;
    assign _7422 = _2452 ? _3307 : _7420;
    assign _514 = _7422;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _514;
    end
    assign _3523 = _2215 == g_prev_0;
    assign _7424 = _7423 ? _2215 : _3519;
    assign _7425 = _2401 ? _3519 : _7424;
    assign _515 = _7425;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3519 <= _1760;
        else
            _3519 <= _515;
    end
    assign _3515 = ~ _2316;
    assign _2315 = ~ g_slip_0;
    assign _2310 = _2307[17:0];
    assign _2304 = _2241 + _2243;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2307 <= _2629;
        else
            _2307 <= _2304;
    end
    assign _2308 = _2307[18:18];
    assign _2309 = ~ _2308;
    assign _2311 = { _2309,
                     _2310 };
    assign _2302 = _2294[17:0];
    assign _2300 = _2294[18:18];
    assign _2301 = ~ _2300;
    assign _2303 = { _2301,
                     _2302 };
    assign _2312 = _2303 < _2311;
    assign _2297 = _2294[17:0];
    assign _2292 = ~ _2272;
    assign _2291 = ~ _2290;
    assign _2293 = _2291 & _2292;
    assign _2287 = { gnd,
                     g_ph_0 };
    assign _2280 = g_ph_0 == _1889;
    assign _2281 = { _2280,
                     _2280 };
    assign _2282 = { _2281,
                     _2281 };
    assign _2283 = { _2282,
                     _2282 };
    assign _2284 = { _2283,
                     _2283 };
    assign _2285 = { _2284,
                     _2280 };
    assign _2278 = { gnd,
                     _2277 };
    assign _2286 = _2278 | _2285;
    assign _2271 = ~ _2270;
    assign _7494 = ~ g_hoff_0;
    assign _7491 = _2013 & _2222;
    assign _7492 = _7491 & _2224;
    assign _7493 = _7492 ? _2270 : g_hoff_0;
    assign _2338 = _2322 < g_ph_0;
    assign _2339 = ~ _2338;
    assign _2277 = g_ph_0 - _7994;
    assign _7476 = g_ph_0 + _7994;
    assign _7477 = _2342 ? _7476 : g_ph_0;
    assign _7478 = _2336 ? _2277 : _7477;
    assign _7480 = _2234 ? _1889 : _7478;
    assign _7481 = _2230 ? _2322 : _7480;
    assign _7483 = _7481 + _7994;
    assign _7459 = _7455 == _1844;
    assign _7451 = { gnd,
                     _525 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7454 <= _1844;
        else
            _7454 <= _7451;
    end
    assign _7445 = { gnd,
                     _525 };
    assign _7447 = _7445 - _6981;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7450 <= _1844;
        else
            _7450 <= _7447;
    end
    assign _517 = host_lane0_div_frac;
    assign _7463 = { gnd,
                     _517 };
    assign _7465 = _7464[7:0];
    assign _7466 = _7461 ? _7465 : _7434;
    assign _7467 = _7431 ? _7466 : _7434;
    assign _7469 = _2452 ? _1938 : _7467;
    assign _518 = _7469;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7434 <= _1938;
        else
            _7434 <= _518;
    end
    assign _7462 = { gnd,
                     _7434 };
    assign _7464 = _7462 + _7463;
    assign _7470 = _7464[8:8];
    assign _7471 = _7461 ? _7470 : g_extra_0;
    assign _7472 = _7431 ? _7471 : g_extra_0;
    assign _7474 = _2452 ? _1760 : _7472;
    assign _519 = _7474;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_extra_0 <= _1760;
        else
            g_extra_0 <= _519;
    end
    assign _7455 = g_extra_0 ? _7454 : _7450;
    assign _7441 = { gnd,
                     g_ph_0 };
    assign _7456 = _7441 == _7455;
    assign _2341 = _2316 & _2340;
    assign _2342 = _2341 & g_hoff_0;
    assign _7439 = ~ _2342;
    assign _2335 = ~ g_hoff_0;
    assign _2334 = _2316 & _2333;
    assign _2336 = _2334 & _2335;
    assign _7438 = ~ _2336;
    assign _7440 = _7438 & _7439;
    assign _7457 = _7440 & _7456;
    assign _2232 = ~ _2224;
    assign _2233 = _2013 | _2232;
    assign _2234 = _2222 & _2233;
    assign _7460 = _2234 ? _7459 : _7457;
    assign _7436 = ~ _2230;
    assign _7435 = ~ _2203;
    assign _7437 = _7435 & _7436;
    assign _7461 = _7437 & _7460;
    assign _7485 = _7461 ? _1889 : _7483;
    assign _7430 = ~ _2203;
    assign _7427 = _2013 & _2222;
    assign _7426 = _2015 | _1162;
    assign _7428 = _7426 | _7427;
    assign _7429 = _7428 | _2472;
    assign _7431 = _7429 & _7430;
    assign _7486 = _7431 ? _7485 : g_ph_0;
    assign _7488 = _2452 ? _1889 : _7486;
    assign _520 = _7488;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_ph_0 <= _1889;
        else
            g_ph_0 <= _520;
    end
    assign _2337 = g_ph_0 < _2322;
    assign _2265 = _2257[7:7];
    assign _2264 = _2257[6:6];
    assign _2263 = _2257[5:5];
    assign _2262 = _2257[4:4];
    assign _2261 = _2257[3:3];
    assign _2260 = _2257[2:2];
    assign _2259 = _2257[1:1];
    assign _522 = pins_hn;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2257 <= _1938;
        else
            _2257 <= _522;
    end
    assign _2258 = _2257[0:0];
    always @* begin
        case (_542)
        0:
            _2266 = _2258;
        1:
            _2266 = _2259;
        2:
            _2266 = _2260;
        3:
            _2266 = _2261;
        4:
            _2266 = _2262;
        5:
            _2266 = _2263;
        6:
            _2266 = _2264;
        default:
            _2266 = _2265;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2269 <= _1760;
        else
            _2269 <= _2266;
    end
    assign _2270 = _2269 == _2215;
    assign _2289 = ~ g_hoff_0;
    assign _2290 = _2289 & _2270;
    assign _2340 = _2290 ? _2339 : _2337;
    assign _2331 = _2294[17:0];
    assign _2329 = _2294[18:18];
    assign _2330 = ~ _2329;
    assign _2332 = { _2330,
                     _2331 };
    assign _2327 = _2324[17:0];
    assign _2318 = _525[15:1];
    assign _2319 = { _1760,
                     _2318 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2322 <= _1889;
        else
            _2322 <= _2319;
    end
    assign _2324 = { gnd,
                     _2322,
                     _1929 };
    assign _2325 = _2324[18:18];
    assign _2326 = ~ _2325;
    assign _2328 = { _2326,
                     _2327 };
    assign _2333 = _2328 < _2332;
    assign _7489 = _2333 | _2340;
    assign _7490 = _2316 & _7489;
    assign _7495 = _7490 ? _7494 : _7493;
    assign _7496 = _2230 ? _2270 : _7495;
    assign _7498 = _2452 ? _1760 : _7496;
    assign _523 = _7498;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_hoff_0 <= _1760;
        else
            g_hoff_0 <= _523;
    end
    assign _2272 = g_hoff_0 & _2271;
    assign _2288 = _2272 ? _2287 : _2286;
    assign _2294 = { _2288,
                     _2293,
                     vdd };
    assign _2295 = _2294[18:18];
    assign _2296 = ~ _2295;
    assign _2298 = { _2296,
                     _2297 };
    assign _2250 = _2247[17:0];
    assign _2243 = { _1768,
                     _525 };
    assign _525 = host_lane0_div_int;
    assign _2239 = _525[15:1];
    assign _2241 = { _3349,
                     _2239,
                     _3349 };
    assign _2244 = _2241 - _2243;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2247 <= _2629;
        else
            _2247 <= _2244;
    end
    assign _2248 = _2247[18:18];
    assign _2249 = ~ _2248;
    assign _2251 = { _2249,
                     _2250 };
    assign _2299 = _2251 < _2298;
    assign _2313 = _2299 & _2312;
    assign _1162 = g_mode_0 == _3162;
    assign _2236 = _2015 | _1162;
    assign _2235 = _2222 & _2224;
    assign _2237 = _2235 & _2236;
    assign _2314 = _2237 & _2313;
    assign _2316 = _2314 & _2315;
    assign _7423 = _2316 | _2230;
    assign _7500 = _7423 ? _3307 : _3513;
    assign _7502 = _2401 ? _1760 : _7500;
    assign _7504 = _2452 ? _1760 : _7502;
    assign _526 = _7504;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3513 <= _1760;
        else
            _3513 <= _526;
    end
    assign _3509 = ~ _2203;
    assign _3510 = _2224 & _3509;
    assign _3514 = _3510 & _3513;
    assign _3516 = _3514 & _3515;
    assign _3520 = _3516 ? _3519 : _2215;
    assign _3508 = _546 == _1929;
    assign _3524 = _3508 ? _3523 : _3520;
    assign _7505 = _2410 ? _6142 : g_sr_0;
    assign _7506 = _3533 ? g_sr_0 : _7505;
    assign _7507 = _2401 ? _7506 : g_sr_0;
    assign _7509 = _2452 ? _1889 : _7507;
    assign _527 = _7509;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_sr_0 <= _1889;
        else
            g_sr_0 <= _527;
    end
    assign _6141 = g_sr_0[14:0];
    assign _6142 = { _6141,
                     _3524 };
    assign _6143 = _6142 ^ _513;
    assign _6144 = _6143 & _511;
    assign _6146 = _6144 == _1889;
    assign _529 = host_lane0_crc_resid;
    assign _6136 = ~ _529;
    assign _6137 = _6136 | g_hunt_0;
    assign _6147 = _6137 & _6146;
    assign _7511 = _6147 ? _1760 : g_hunt_0;
    assign _7512 = _2410 ? _7511 : g_hunt_0;
    assign _7513 = _3533 ? g_hunt_0 : _7512;
    assign _7514 = _2401 ? _7513 : g_hunt_0;
    assign _7516 = _2452 ? _7515 : _7514;
    assign _530 = _7516;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_hunt_0 <= _1760;
        else
            g_hunt_0 <= _530;
    end
    assign _6161 = ~ g_hunt_0;
    assign _6160 = _2401 & _2410;
    assign _6162 = _6160 & _6161;
    assign _6164 = _6162 & _6163;
    assign _6165 = _6164 & _2493;
    assign _7532 = _6165 ? _7531 : _7529;
    assign _2410 = ~ _2409;
    assign _7533 = _2410 ? _7532 : _7529;
    assign _7534 = _3533 ? _7529 : _7533;
    assign _7525 = g_left_0 - _6106;
    assign _7526 = g_data_left_0 ? g_left_0 : _7525;
    assign _7527 = _2409 ? g_left_0 : _7526;
    assign _7528 = _2494 ? _7527 : g_left_0;
    assign _7529 = _2486 ? _7528 : g_left_0;
    assign _7535 = _2401 ? _7534 : _7529;
    assign _7536 = _7523 ? _507 : _7535;
    assign _7538 = _2452 ? _5464 : _7536;
    assign _531 = _7538;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_left_0 <= _5464;
        else
            g_left_0 <= _531;
    end
    assign _2492 = g_left_0 == _5464;
    assign _2493 = ~ _2492;
    assign _2487 = _2409 | g_data_left_0;
    assign _2494 = _2487 | _2493;
    assign _7543 = _2494 ? _7542 : g_cnt_0;
    assign _7544 = _2486 ? _7543 : g_cnt_0;
    assign _7550 = _2401 ? _7549 : _7544;
    assign _7552 = _2452 ? _1889 : _7550;
    assign _532 = _7552;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_cnt_0 <= _1889;
        else
            g_cnt_0 <= _532;
    end
    assign g_data_left_0 = g_cnt_0 < _2428;
    assign _3168 = ~ _2409;
    assign _3169 = _3168 & g_data_left_0;
    assign _3172 = _3169 & _3171;
    assign _4177 = _2486 & _3172;
    assign _4179 = _4177 & _4178;
    assign _7553 = ~ _552;
    assign _7554 = _536 & _7553;
    assign _7555 = _7554 & _4179;
    assign _7559 = _7555 ? _1760 : _7557;
    assign _7317 = f_lane_cmd == _3296;
    assign _7312 = _570[2:2];
    assign _7313 = _7312 ^ f_slot;
    assign _7314 = _641 & _7313;
    assign _7315 = ~ _7314;
    assign _7318 = _7315 & _7317;
    assign _7561 = _7318 ? _1760 : _7559;
    assign _7343 = _570[2:2];
    assign _7344 = _7343 ^ f_slot;
    assign _7345 = _641 & _7344;
    assign _7346 = ~ _7345;
    assign _7347 = ~ _7346;
    assign _7348 = _554 | _7347;
    assign _7349 = _3476 & _7348;
    assign _7340 = f_lane_cmd == _3287;
    assign _7335 = _570[2:2];
    assign _7336 = _7335 ^ f_slot;
    assign _7337 = _641 & _7336;
    assign _7338 = ~ _7337;
    assign _7341 = _7338 & _7340;
    assign _7342 = _7341 | _3471;
    assign _7350 = _7342 | _7349;
    assign _7333 = f_lane_cmd == _3293;
    assign _7328 = _570[2:2];
    assign _7329 = _7328 ^ f_slot;
    assign _7330 = _641 & _7329;
    assign _7331 = ~ _7330;
    assign _7334 = _7331 & _7333;
    assign _7351 = _7334 | _7350;
    assign _7563 = _7351 ? _1760 : _7561;
    assign _533 = _7563;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2020 <= _1760;
        else
            _2020 <= _533;
    end
    assign _7565 = _2020 | _7564;
    assign _534 = _7565;
    assign _2469 = ~ _552;
    assign _536 = host_pkt0_en;
    assign _2470 = _536 & _2469;
    assign _2013 = g_mode_0 == _1929;
    assign _2471 = _2013 & _2470;
    assign _2472 = _2471 & _534;
    assign _2473 = _2015 | _2472;
    assign _2475 = _2473 & _2474;
    assign _2486 = _2475 & _2485;
    assign _7583 = _2486 ? _7582 : g_run_0;
    assign _7601 = _2401 ? _7600 : _7583;
    assign _7603 = _2452 ? _1768 : _7601;
    assign _537 = _7603;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_run_0 <= _1768;
        else
            g_run_0 <= _537;
    end
    assign _2408 = g_run_0 == _302;
    assign _539 = host_lane0_stuff;
    assign _2403 = _539 == _3349;
    assign _2404 = ~ _2403;
    assign _2409 = _2404 & _2408;
    assign _3533 = _2409 & _3532;
    assign _7616 = _3533 ? _7605 : _7615;
    assign _7605 = _2230 ? _1760 : g_slip_0;
    assign _7617 = _2401 ? _7616 : _7605;
    assign _7619 = _2452 ? _1760 : _7617;
    assign _540 = _7619;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_slip_0 <= _1760;
        else
            g_slip_0 <= _540;
    end
    assign _2224 = _546 == _1930;
    assign _2221 = ~ _2203;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2218 <= _1760;
        else
            _2218 <= _2215;
    end
    assign _2211 = _672[7:7];
    assign _2210 = _672[6:6];
    assign _2209 = _672[5:5];
    assign _2208 = _672[4:4];
    assign _2207 = _672[3:3];
    assign _2206 = _672[2:2];
    assign _2205 = _672[1:1];
    assign _2204 = _672[0:0];
    assign _542 = host_lane0_data_pin;
    always @* begin
        case (_542)
        0:
            _2212 = _2204;
        1:
            _2212 = _2205;
        2:
            _2212 = _2206;
        3:
            _2212 = _2207;
        4:
            _2212 = _2208;
        5:
            _2212 = _2209;
        6:
            _2212 = _2210;
        default:
            _2212 = _2211;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2215 <= _1760;
        else
            _2215 <= _2212;
    end
    assign _2219 = _2215 ^ _2218;
    assign _2220 = _552 & _2219;
    assign _2222 = _2220 & _2221;
    assign _2225 = _2222 & _2224;
    assign _2226 = _2225 & _2015;
    assign _2230 = _2226 & g_slip_0;
    assign _2231 = ~ _2230;
    assign _2366 = _2231 & _2365;
    assign _544 = host_lane0_samp_lane;
    assign _2202 = _552 & _544;
    assign _2203 = _548 | _2202;
    assign _2400 = _2203 ? _2399 : _2366;
    assign _546 = host_lane0_code;
    assign _3491 = _546 == _1930;
    assign _3492 = ~ _3491;
    assign _548 = host_lane0_clk_pin_en;
    assign _3488 = ~ _548;
    assign _550 = host_lane0_readback;
    assign _552 = host_lane0_dir;
    assign _3485 = ~ _552;
    assign _3486 = _2015 & _3485;
    assign _3487 = _3486 & _550;
    assign _3489 = _3487 & _3488;
    assign _3493 = _3489 & _3492;
    assign _3494 = _3493 & _2400;
    assign _3499 = _3494 & _3498;
    assign _7633 = _3499 ? _3349 : _7631;
    assign _7687 = _2401 ? _7686 : _7633;
    assign _2464 = f_lane_cmd == _3293;
    assign _2459 = _570[2:2];
    assign _2460 = _2459 ^ f_slot;
    assign _2461 = _641 & _2460;
    assign _2462 = ~ _2461;
    assign _2465 = _2462 & _2464;
    assign _7689 = _2465 ? _3349 : _7687;
    assign _7522 = f_lane_cmd == _3291;
    assign _7517 = _570[2:2];
    assign _7518 = _7517 ^ f_slot;
    assign _7519 = _641 & _7518;
    assign _7520 = ~ _7519;
    assign _7523 = _7520 & _7522;
    assign _7696 = _7523 ? _7695 : _7689;
    assign _2451 = f_lane_cmd == _3296;
    assign _2446 = _570[2:2];
    assign _2447 = _2446 ^ f_slot;
    assign _2448 = _641 & _2447;
    assign _2449 = ~ _2448;
    assign _2452 = _2449 & _2451;
    assign _7703 = _2452 ? _7702 : _7696;
    assign _3477 = _570[2:2];
    assign _3478 = _3477 ^ f_slot;
    assign _3479 = _641 & _3478;
    assign _3480 = ~ _3479;
    assign _3481 = ~ _3480;
    assign _554 = host_halt_both;
    assign _3482 = _554 | _3481;
    assign _3483 = _3476 & _3482;
    assign _2971 = _1328[90:88];
    assign _2970 = _1322[90:88];
    assign _2969 = _1316[90:88];
    assign _2968 = _716[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2968;
        1:
            f_w_tx_pin = _2969;
        2:
            f_w_tx_pin = _2970;
        default:
            f_w_tx_pin = _2971;
        endcase
    end
    assign _7620 = ~ _2965;
    assign _7621 = _1906 & _7620;
    assign _7623 = _7621 ? f_w_tx_pin : _1768;
    assign f_lane_cmd = _7623;
    assign _3465 = f_lane_cmd == _3287;
    assign _3460 = _570[2:2];
    assign _3461 = _3460 ^ f_slot;
    assign _3462 = _641 & _3461;
    assign _3463 = ~ _3462;
    assign _3466 = _3463 & _3465;
    assign _3472 = _3466 | _3471;
    assign _3484 = _3472 | _3483;
    assign _7705 = _3484 ? _3349 : _7703;
    assign _556 = _7705;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_mode_0 <= _3349;
        else
            g_mode_0 <= _556;
    end
    assign _2015 = g_mode_0 == _1930;
    assign _2201 = _2015 & _552;
    assign _2401 = _2201 & _2400;
    assign _2411 = _2401 & _2410;
    assign _2416 = _2411 & _2415;
    assign _2430 = _2416 & g_data_left_0;
    assign _2439 = _2430 & _2438;
    assign g_rx_push_0 = _2439 & _2444;
    assign _2455 = g_rx_push_0 & _2454;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_push_r_0 <= _1760;
        else
            g_push_r_0 <= _2455;
    end
    assign _2512 = g_push_r_0 | _2511;
    assign _3618 = _2512 & _3617;
    assign _3630 = _3618 & _3629;
    assign _6345 = _3630 | _3681;
    assign _558 = host_rx_to_tx;
    assign _6346 = _558 & _6345;
    assign _559 = _6346;
    assign _5613 = _559 | _5612;
    assign _5615 = _5613 & _5614;
    assign _7706 = _5615 ^ _6778;
    assign _7712 = _7706 ? _7711 : _560;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7715 <= _5464;
        else
            _7715 <= _7712;
    end
    assign _560 = _7715;
    assign f_tx_empty = _560 == _5464;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1107 <= vdd;
        else
            _1107 <= f_tx_empty;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7718 <= _3349;
        else
            if (f_slot)
                _7718 <= _566;
    end
    assign _561 = _7718;
    assign _7723 = ~ f_slot;
    assign _563 = host_role_b;
    assign _565 = host_role;
    assign _7719 = f_slot ? _563 : _565;
    assign _7720 = f_start_ok ? _7719 : _568;
    assign _566 = _7720;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7724 <= _3349;
        else
            if (_7723)
                _7724 <= _566;
    end
    assign _567 = _7724;
    assign _7725 = f_slot ? _561 : _567;
    assign _568 = _7725;
    assign _1102 = _568 == _1929;
    assign _1103 = ~ _1102;
    assign _1108 = _1103 | _1107;
    assign _570 = host_owners;
    assign _1093 = _570[0:0];
    assign _1098 = _1093 ^ f_slot;
    assign _1099 = _641 & _1098;
    assign _1100 = ~ _1099;
    assign _1109 = _1100 ? f_tx_empty : _1108;
    assign _7733 = ~ _1109;
    assign _3041 = _3019 == _1930;
    assign _3039 = _3019 == _1929;
    assign _3042 = _3039 | _3041;
    assign _2847 = _1328[102:100];
    assign _2846 = _1322[102:100];
    assign _2845 = _1316[102:100];
    assign _2844 = _716[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2844;
        1:
            f_w_rx_pin = _2845;
        2:
            f_w_rx_pin = _2846;
        default:
            f_w_rx_pin = _2847;
        endcase
    end
    assign _3034 = f_w_rx_pin[1:0];
    assign _3036 = _3034 == _3162;
    assign _2964 = _1328[87:87];
    assign _2963 = _1322[87:87];
    assign _2962 = _1316[87:87];
    assign _2961 = _716[87:87];
    always @* begin
        case (f_winner)
        0:
            _2965 = _2961;
        1:
            _2965 = _2962;
        2:
            _2965 = _2963;
        default:
            _2965 = _2964;
        endcase
    end
    assign _3032 = ~ _2965;
    assign _2854 = _1328[97:96];
    assign _2853 = _1322[97:96];
    assign _2852 = _1316[97:96];
    assign _2851 = _716[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2851;
        1:
            f_w_rx_op = _2852;
        2:
            f_w_rx_op = _2853;
        default:
            f_w_rx_op = _2854;
        endcase
    end
    assign _3030 = f_w_rx_op == _3349;
    assign _572 = host_tbl_en;
    assign _3028 = _572 & _1906;
    assign _3031 = _3028 & _3030;
    assign _3033 = _3031 & _3032;
    assign _3037 = _3033 & _3036;
    assign f_tb_load = _3037 & _3042;
    assign _7732 = ~ f_tb_load;
    assign _7734 = _7732 & _7733;
    assign _7736 = _7734 & _7735;
    assign _7729 = f_a_tx_op == _1930;
    assign _3020 = _780[28:27];
    assign _3018 = _1328[95:94];
    assign _3017 = _1322[95:94];
    assign _3016 = _1316[95:94];
    assign _3015 = _716[95:94];
    always @* begin
        case (f_winner)
        0:
            _3019 = _3015;
        1:
            _3019 = _3016;
        2:
            _3019 = _3017;
        default:
            _3019 = _3018;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3020 : _3019;
    assign _7727 = f_a_tx_op == _1929;
    assign _7730 = _7727 | _7729;
    assign _7731 = f_act_en & _7730;
    assign _7737 = _7731 ? _7736 : f_tx_last;
    assign _573 = _7737;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7740 <= _1760;
        else
            _7740 <= _573;
    end
    assign _7744 = _641 ? _7743 : _7740;
    assign f_tx_last = _7744;
    assign _1458 = _1316[62:62];
    assign _1457 = _1455 == _3269;
    assign _1459 = _1457 & _1458;
    assign _1460 = _1459 & f_tx_last;
    assign _1461 = ~ _1460;
    assign _1455 = _1316[61:58];
    always @* begin
        case (_1455)
        0:
            _1462 = _1461;
        1:
            _1462 = _1090;
        2:
            _1462 = _1091;
        3:
            _1462 = _1092;
        4:
            _1462 = _1109;
        5:
            _1462 = _1116;
        6:
            _1462 = f_flag6;
        7:
            _1462 = f_match_a;
        8:
            _1462 = _1167;
        9:
            _1462 = _1175;
        10:
            _1462 = _1183;
        11:
            _1462 = _1191;
        12:
            _1462 = _1201;
        13:
            _1462 = f_flag13;
        14:
            _1462 = _1236;
        default:
            _1462 = f_flag15;
        endcase
    end
    assign _1463 = _1462 ^ _1458;
    assign _1450 = _1316[57:42];
    assign _1452 = _1450 == _1755;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1445 <= _1844;
        else
            _1445 <= _1442;
    end
    assign _1436 = _760[105:90];
    assign _1435 = _580[105:90];
    assign _1433 = f_beat == _3293;
    assign _1434 = f_in_fetch & _1433;
    assign _1437 = _1434 ? _1436 : _1435;
    assign _1438 = { gnd,
                     _1437 };
    assign _1439 = _1438 + _1417;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1442 <= _1844;
        else
            _1442 <= _1439;
    end
    assign _1446 = _641 ? _1445 : _1442;
    assign _1447 = _1446 < _1364;
    assign _1448 = ~ _1447;
    assign _1428 = _1316[41:26];
    assign _1430 = _1428 == _1889;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1424 <= _1844;
        else
            _1424 <= _1421;
    end
    assign _1417 = { _1816,
                     _1416 };
    assign _1369 = _760[89:74];
    assign _1368 = _580[89:74];
    assign _1366 = f_beat == _3293;
    assign _1367 = f_in_fetch & _1366;
    assign _1370 = _1367 ? _1369 : _1368;
    assign _1371 = { gnd,
                     _1370 };
    assign _1418 = _1371 + _1417;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1421 <= _1844;
        else
            _1421 <= _1418;
    end
    assign _1425 = _641 ? _1424 : _1421;
    assign gnd = 1'b0;
    assign _1364 = { gnd,
                     _1361 };
    assign _1426 = _1364 < _1425;
    assign _1427 = ~ _1426;
    assign _1431 = _1427 | _1430;
    assign _1449 = _1431 & _1448;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7780 <= _1889;
        else
            _7780 <= _7777;
    end
    assign _7771 = { _1775,
                     _7770 };
    assign _7764 = f_pre_fix & f_tick;
    assign _7765 = { _7997,
                     _7764 };
    assign _7761 = _576 + _7994;
    assign _7757 = _576 == _1755;
    assign _7758 = ~ _7757;
    assign _7759 = f_tick & _7758;
    assign _7762 = _7759 ? _7761 : _576;
    assign _7754 = f_ent_rst[2:2];
    assign _7755 = f_pre_fix & _7754;
    assign _7766 = _7755 ? _7765 : _7762;
    assign _7752 = f_a_rst[2:2];
    assign _7753 = f_act_en & _7752;
    assign _7772 = _7753 ? _7771 : _7766;
    assign _7774 = f_start_ok ? _1889 : _7772;
    assign _575 = _7774;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7777 <= _1889;
        else
            _7777 <= _575;
    end
    assign _7781 = _641 ? _7780 : _7777;
    assign _576 = _7781;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7953 <= _1889;
        else
            _7953 <= _7950;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1737 <= _1768;
        else
            _1737 <= _1734;
    end
    assign _1723 = _1693[0:0];
    assign _1725 = _1723 ? _1036 : _1768;
    assign _1720 = _1693[1:1];
    assign _1722 = _1720 ? _1006 : _1768;
    assign _1726 = _1722 < _1725;
    assign _1727 = _1726 ? _1725 : _1722;
    assign _1715 = _1693[2:2];
    assign _1717 = _1715 ? _974 : _1768;
    assign _1712 = _1693[3:3];
    assign _1714 = _1712 ? _944 : _1768;
    assign _1718 = _1714 < _1717;
    assign _1719 = _1718 ? _1717 : _1714;
    assign _1728 = _1719 < _1727;
    assign _1729 = _1728 ? _1727 : _1719;
    assign _1705 = _1693[4:4];
    assign _1707 = _1705 ? _910 : _1768;
    assign _1702 = _1693[5:5];
    assign _1704 = _1702 ? _880 : _1768;
    assign _1708 = _1704 < _1707;
    assign _1709 = _1708 ? _1707 : _1704;
    assign _1697 = _1693[6:6];
    assign _1699 = _1697 ? _848 : _1768;
    assign _1692 = _760[39:32];
    assign _1691 = _621[39:32];
    assign _1689 = f_beat == _3287;
    assign _1690 = f_in_fetch & _1689;
    assign _1693 = _1690 ? _1692 : _1691;
    assign _1694 = _1693[7:7];
    assign _1696 = _1694 ? _818 : _1768;
    assign _1700 = _1696 < _1699;
    assign _1701 = _1700 ? _1699 : _1696;
    assign _1710 = _1701 < _1709;
    assign _1711 = _1710 ? _1709 : _1701;
    assign _1730 = _1711 < _1729;
    assign _1731 = _1730 ? _1729 : _1711;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1734 <= _1768;
        else
            _1734 <= _1731;
    end
    assign f_adjage3 = _641 ? _1737 : _1734;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1644 <= _1768;
        else
            _1644 <= _1641;
    end
    assign _1576 = _1546[0:0];
    assign _1578 = _1576 ? _1036 : _1768;
    assign _1573 = _1546[1:1];
    assign _1575 = _1573 ? _1006 : _1768;
    assign _1579 = _1575 < _1578;
    assign _1580 = _1579 ? _1578 : _1575;
    assign _1568 = _1546[2:2];
    assign _1570 = _1568 ? _974 : _1768;
    assign _1565 = _1546[3:3];
    assign _1567 = _1565 ? _944 : _1768;
    assign _1571 = _1567 < _1570;
    assign _1572 = _1571 ? _1570 : _1567;
    assign _1581 = _1572 < _1580;
    assign _1582 = _1581 ? _1580 : _1572;
    assign _1558 = _1546[4:4];
    assign _1560 = _1558 ? _910 : _1768;
    assign _1555 = _1546[5:5];
    assign _1557 = _1555 ? _880 : _1768;
    assign _1561 = _1557 < _1560;
    assign _1562 = _1561 ? _1560 : _1557;
    assign _1550 = _1546[6:6];
    assign _1552 = _1550 ? _848 : _1768;
    assign _1545 = _760[55:48];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7789 <= _8041;
        else
            _7789 <= _3333;
    end
    assign _7784 = f_beat == _3291;
    assign _7785 = _7784 ? _760 : _578;
    assign _7782 = _626 == _1929;
    assign _7786 = _7782 ? _7785 : _578;
    assign _577 = _7786;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3333 <= _8041;
        else
            _3333 <= _577;
    end
    assign _7790 = _641 ? _7789 : _3333;
    assign _578 = _7790;
    assign _1544 = _578[55:48];
    assign _1542 = f_beat == _3291;
    assign _1543 = f_in_fetch & _1542;
    assign _1546 = _1543 ? _1545 : _1544;
    assign _1547 = _1546[7:7];
    assign _1549 = _1547 ? _818 : _1768;
    assign _1553 = _1549 < _1552;
    assign _1554 = _1553 ? _1552 : _1549;
    assign _1563 = _1554 < _1562;
    assign _1564 = _1563 ? _1562 : _1554;
    assign _1583 = _1564 < _1582;
    assign _1584 = _1583 ? _1582 : _1564;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1641 <= _1768;
        else
            _1641 <= _1584;
    end
    assign f_adjage2 = _641 ? _1644 : _1641;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1476 <= _1768;
        else
            _1476 <= _1473;
    end
    assign _1408 = _1378[0:0];
    assign _1410 = _1408 ? _1036 : _1768;
    assign _1405 = _1378[1:1];
    assign _1407 = _1405 ? _1006 : _1768;
    assign _1411 = _1407 < _1410;
    assign _1412 = _1411 ? _1410 : _1407;
    assign _1400 = _1378[2:2];
    assign _1402 = _1400 ? _974 : _1768;
    assign _1397 = _1378[3:3];
    assign _1399 = _1397 ? _944 : _1768;
    assign _1403 = _1399 < _1402;
    assign _1404 = _1403 ? _1402 : _1399;
    assign _1413 = _1404 < _1412;
    assign _1414 = _1413 ? _1412 : _1404;
    assign _1390 = _1378[4:4];
    assign _1392 = _1390 ? _910 : _1768;
    assign _1387 = _1378[5:5];
    assign _1389 = _1387 ? _880 : _1768;
    assign _1393 = _1389 < _1392;
    assign _1394 = _1393 ? _1392 : _1389;
    assign _1382 = _1378[6:6];
    assign _1384 = _1382 ? _848 : _1768;
    assign _1377 = _760[71:64];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7798 <= _8041;
        else
            _7798 <= _3337;
    end
    assign _7793 = f_beat == _3293;
    assign _7794 = _7793 ? _760 : _580;
    assign _7791 = _626 == _1929;
    assign _7795 = _7791 ? _7794 : _580;
    assign _579 = _7795;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3337 <= _8041;
        else
            _3337 <= _579;
    end
    assign _7799 = _641 ? _7798 : _3337;
    assign _580 = _7799;
    assign _1376 = _580[71:64];
    assign _1374 = f_beat == _3293;
    assign _1375 = f_in_fetch & _1374;
    assign _1378 = _1375 ? _1377 : _1376;
    assign _1379 = _1378[7:7];
    assign _1381 = _1379 ? _818 : _1768;
    assign _1385 = _1381 < _1384;
    assign _1386 = _1385 ? _1384 : _1381;
    assign _1395 = _1386 < _1394;
    assign _1396 = _1395 ? _1394 : _1386;
    assign _1415 = _1396 < _1414;
    assign _1416 = _1415 ? _1414 : _1396;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1473 <= _1768;
        else
            _1473 <= _1416;
    end
    assign f_adjage1 = _641 ? _1476 : _1473;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1266 <= _1768;
        else
            _1266 <= _1263;
    end
    assign _1034 = { _3349,
                     f_tick };
    assign _1031 = { _3349,
                     f_tick };
    assign _1028 = f_tage0 + _3296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7810 <= _1768;
        else
            _7810 <= _7807;
    end
    assign _7801 = _626 == _1930;
    assign _7803 = _7801 ? _1768 : f_tage0;
    assign _7800 = _626 == _1929;
    assign _7804 = _7800 ? _1035 : _7803;
    assign _581 = _7804;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7807 <= _1768;
        else
            _7807 <= _581;
    end
    assign _7811 = _641 ? _7810 : _7807;
    assign f_tage0 = _7811;
    assign _1023 = f_tage0 == _3138;
    assign _1024 = ~ _1023;
    assign _1021 = f_changed[0:0];
    assign _1025 = _1021 & _1024;
    assign _1026 = _1025 & f_tick;
    assign _1029 = _1026 ? _1028 : f_tage0;
    assign _1018 = f_changed[0:0];
    assign _1019 = ~ _1018;
    assign _1017 = f_chg_now[0:0];
    assign _1020 = _1017 & _1019;
    assign _1032 = _1020 ? _1031 : _1029;
    assign _1014 = f_changed[0:0];
    assign _1013 = f_chg_now[0:0];
    assign _1015 = _1013 | _1014;
    assign _1016 = f_pre_fix & _1015;
    assign _1035 = _1016 ? _1034 : _1032;
    assign _1010 = f_changed_all[0:0];
    assign _1011 = f_in_fetch & _1010;
    assign _1036 = _1011 ? _1035 : _1768;
    assign _1008 = _770[0:0];
    assign _1037 = _1008 ? _1036 : _1768;
    assign _1004 = { _3349,
                     f_tick };
    assign _1001 = { _3349,
                     f_tick };
    assign _998 = f_tage1 + _3296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7822 <= _1768;
        else
            _7822 <= _7819;
    end
    assign _7813 = _626 == _1930;
    assign _7815 = _7813 ? _1768 : f_tage1;
    assign _7812 = _626 == _1929;
    assign _7816 = _7812 ? _1005 : _7815;
    assign _583 = _7816;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7819 <= _1768;
        else
            _7819 <= _583;
    end
    assign _7823 = _641 ? _7822 : _7819;
    assign f_tage1 = _7823;
    assign _993 = f_tage1 == _3138;
    assign _994 = ~ _993;
    assign _991 = f_changed[1:1];
    assign _995 = _991 & _994;
    assign _996 = _995 & f_tick;
    assign _999 = _996 ? _998 : f_tage1;
    assign _988 = f_changed[1:1];
    assign _989 = ~ _988;
    assign _987 = f_chg_now[1:1];
    assign _990 = _987 & _989;
    assign _1002 = _990 ? _1001 : _999;
    assign _984 = f_changed[1:1];
    assign _983 = f_chg_now[1:1];
    assign _985 = _983 | _984;
    assign _986 = f_pre_fix & _985;
    assign _1005 = _986 ? _1004 : _1002;
    assign _980 = f_changed_all[1:1];
    assign _981 = f_in_fetch & _980;
    assign _1006 = _981 ? _1005 : _1768;
    assign _978 = _770[1:1];
    assign _1007 = _978 ? _1006 : _1768;
    assign _1038 = _1007 < _1037;
    assign _1039 = _1038 ? _1037 : _1007;
    assign _972 = { _3349,
                    f_tick };
    assign _969 = { _3349,
                    f_tick };
    assign _966 = f_tage2 + _3296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7834 <= _1768;
        else
            _7834 <= _7831;
    end
    assign _7825 = _626 == _1930;
    assign _7827 = _7825 ? _1768 : f_tage2;
    assign _7824 = _626 == _1929;
    assign _7828 = _7824 ? _973 : _7827;
    assign _585 = _7828;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7831 <= _1768;
        else
            _7831 <= _585;
    end
    assign _7835 = _641 ? _7834 : _7831;
    assign f_tage2 = _7835;
    assign _961 = f_tage2 == _3138;
    assign _962 = ~ _961;
    assign _959 = f_changed[2:2];
    assign _963 = _959 & _962;
    assign _964 = _963 & f_tick;
    assign _967 = _964 ? _966 : f_tage2;
    assign _956 = f_changed[2:2];
    assign _957 = ~ _956;
    assign _955 = f_chg_now[2:2];
    assign _958 = _955 & _957;
    assign _970 = _958 ? _969 : _967;
    assign _952 = f_changed[2:2];
    assign _951 = f_chg_now[2:2];
    assign _953 = _951 | _952;
    assign _954 = f_pre_fix & _953;
    assign _973 = _954 ? _972 : _970;
    assign _948 = f_changed_all[2:2];
    assign _949 = f_in_fetch & _948;
    assign _974 = _949 ? _973 : _1768;
    assign _946 = _770[2:2];
    assign _975 = _946 ? _974 : _1768;
    assign _942 = { _3349,
                    f_tick };
    assign _939 = { _3349,
                    f_tick };
    assign _936 = f_tage3 + _3296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7846 <= _1768;
        else
            _7846 <= _7843;
    end
    assign _7837 = _626 == _1930;
    assign _7839 = _7837 ? _1768 : f_tage3;
    assign _7836 = _626 == _1929;
    assign _7840 = _7836 ? _943 : _7839;
    assign _587 = _7840;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7843 <= _1768;
        else
            _7843 <= _587;
    end
    assign _7847 = _641 ? _7846 : _7843;
    assign f_tage3 = _7847;
    assign _931 = f_tage3 == _3138;
    assign _932 = ~ _931;
    assign _929 = f_changed[3:3];
    assign _933 = _929 & _932;
    assign _934 = _933 & f_tick;
    assign _937 = _934 ? _936 : f_tage3;
    assign _926 = f_changed[3:3];
    assign _927 = ~ _926;
    assign _925 = f_chg_now[3:3];
    assign _928 = _925 & _927;
    assign _940 = _928 ? _939 : _937;
    assign _922 = f_changed[3:3];
    assign _921 = f_chg_now[3:3];
    assign _923 = _921 | _922;
    assign _924 = f_pre_fix & _923;
    assign _943 = _924 ? _942 : _940;
    assign _918 = f_changed_all[3:3];
    assign _919 = f_in_fetch & _918;
    assign _944 = _919 ? _943 : _1768;
    assign _916 = _770[3:3];
    assign _945 = _916 ? _944 : _1768;
    assign _976 = _945 < _975;
    assign _977 = _976 ? _975 : _945;
    assign _1040 = _977 < _1039;
    assign _1041 = _1040 ? _1039 : _977;
    assign _908 = { _3349,
                    f_tick };
    assign _905 = { _3349,
                    f_tick };
    assign _902 = f_tage4 + _3296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7858 <= _1768;
        else
            _7858 <= _7855;
    end
    assign _7849 = _626 == _1930;
    assign _7851 = _7849 ? _1768 : f_tage4;
    assign _7848 = _626 == _1929;
    assign _7852 = _7848 ? _909 : _7851;
    assign _589 = _7852;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7855 <= _1768;
        else
            _7855 <= _589;
    end
    assign _7859 = _641 ? _7858 : _7855;
    assign f_tage4 = _7859;
    assign _897 = f_tage4 == _3138;
    assign _898 = ~ _897;
    assign _895 = f_changed[4:4];
    assign _899 = _895 & _898;
    assign _900 = _899 & f_tick;
    assign _903 = _900 ? _902 : f_tage4;
    assign _892 = f_changed[4:4];
    assign _893 = ~ _892;
    assign _891 = f_chg_now[4:4];
    assign _894 = _891 & _893;
    assign _906 = _894 ? _905 : _903;
    assign _888 = f_changed[4:4];
    assign _887 = f_chg_now[4:4];
    assign _889 = _887 | _888;
    assign _890 = f_pre_fix & _889;
    assign _909 = _890 ? _908 : _906;
    assign _884 = f_changed_all[4:4];
    assign _885 = f_in_fetch & _884;
    assign _910 = _885 ? _909 : _1768;
    assign _882 = _770[4:4];
    assign _911 = _882 ? _910 : _1768;
    assign _878 = { _3349,
                    f_tick };
    assign _875 = { _3349,
                    f_tick };
    assign _872 = f_tage5 + _3296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7870 <= _1768;
        else
            _7870 <= _7867;
    end
    assign _7861 = _626 == _1930;
    assign _7863 = _7861 ? _1768 : f_tage5;
    assign _7860 = _626 == _1929;
    assign _7864 = _7860 ? _879 : _7863;
    assign _591 = _7864;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7867 <= _1768;
        else
            _7867 <= _591;
    end
    assign _7871 = _641 ? _7870 : _7867;
    assign f_tage5 = _7871;
    assign _867 = f_tage5 == _3138;
    assign _868 = ~ _867;
    assign _865 = f_changed[5:5];
    assign _869 = _865 & _868;
    assign _870 = _869 & f_tick;
    assign _873 = _870 ? _872 : f_tage5;
    assign _862 = f_changed[5:5];
    assign _863 = ~ _862;
    assign _861 = f_chg_now[5:5];
    assign _864 = _861 & _863;
    assign _876 = _864 ? _875 : _873;
    assign _858 = f_changed[5:5];
    assign _857 = f_chg_now[5:5];
    assign _859 = _857 | _858;
    assign _860 = f_pre_fix & _859;
    assign _879 = _860 ? _878 : _876;
    assign _854 = f_changed_all[5:5];
    assign _855 = f_in_fetch & _854;
    assign _880 = _855 ? _879 : _1768;
    assign _852 = _770[5:5];
    assign _881 = _852 ? _880 : _1768;
    assign _912 = _881 < _911;
    assign _913 = _912 ? _911 : _881;
    assign _846 = { _3349,
                    f_tick };
    assign _843 = { _3349,
                    f_tick };
    assign _840 = f_tage6 + _3296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7882 <= _1768;
        else
            _7882 <= _7879;
    end
    assign _7873 = _626 == _1930;
    assign _7875 = _7873 ? _1768 : f_tage6;
    assign _7872 = _626 == _1929;
    assign _7876 = _7872 ? _847 : _7875;
    assign _593 = _7876;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7879 <= _1768;
        else
            _7879 <= _593;
    end
    assign _7883 = _641 ? _7882 : _7879;
    assign f_tage6 = _7883;
    assign _835 = f_tage6 == _3138;
    assign _836 = ~ _835;
    assign _833 = f_changed[6:6];
    assign _837 = _833 & _836;
    assign _838 = _837 & f_tick;
    assign _841 = _838 ? _840 : f_tage6;
    assign _830 = f_changed[6:6];
    assign _831 = ~ _830;
    assign _829 = f_chg_now[6:6];
    assign _832 = _829 & _831;
    assign _844 = _832 ? _843 : _841;
    assign _826 = f_changed[6:6];
    assign _825 = f_chg_now[6:6];
    assign _827 = _825 | _826;
    assign _828 = f_pre_fix & _827;
    assign _847 = _828 ? _846 : _844;
    assign _822 = f_changed_all[6:6];
    assign _823 = f_in_fetch & _822;
    assign _848 = _823 ? _847 : _1768;
    assign _820 = _770[6:6];
    assign _849 = _820 ? _848 : _1768;
    assign _816 = { _3349,
                    f_tick };
    assign _813 = { _3349,
                    f_tick };
    assign _810 = f_tage7 + _3296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7894 <= _1768;
        else
            _7894 <= _7891;
    end
    assign _7885 = _626 == _1930;
    assign _7887 = _7885 ? _1768 : f_tage7;
    assign _7884 = _626 == _1929;
    assign _7888 = _7884 ? _817 : _7887;
    assign _595 = _7888;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7891 <= _1768;
        else
            _7891 <= _595;
    end
    assign _7895 = _641 ? _7894 : _7891;
    assign f_tage7 = _7895;
    assign _796 = f_tage7 == _3138;
    assign _797 = ~ _796;
    assign _794 = f_changed[7:7];
    assign _798 = _794 & _797;
    assign _808 = _798 & f_tick;
    assign _811 = _808 ? _810 : f_tage7;
    assign _791 = f_changed[7:7];
    assign _792 = ~ _791;
    assign _790 = f_chg_now[7:7];
    assign _793 = _790 & _792;
    assign _814 = _793 ? _813 : _811;
    assign _787 = f_changed[7:7];
    assign _786 = f_chg_now[7:7];
    assign _788 = _786 | _787;
    assign _789 = f_pre_fix & _788;
    assign _817 = _789 ? _816 : _814;
    assign _773 = f_changed_all[7:7];
    assign _774 = f_in_fetch & _773;
    assign _818 = _774 ? _817 : _1768;
    assign _769 = _760[87:80];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7903 <= _8041;
        else
            _7903 <= _3341;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _759 <= _8041;
        else
            _759 <= _598;
    end
    assign _598 = ram_rec_rdata;
    assign _760 = _641 ? _759 : _598;
    assign _7898 = f_beat == _3296;
    assign _7899 = _7898 ? _760 : _600;
    assign _7896 = _626 == _1929;
    assign _7900 = _7896 ? _7899 : _600;
    assign _599 = _7900;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3341 <= _8041;
        else
            _3341 <= _599;
    end
    assign _7904 = _641 ? _7903 : _3341;
    assign _600 = _7904;
    assign _768 = _600[87:80];
    assign _766 = f_beat == _3296;
    assign _767 = f_in_fetch & _766;
    assign _770 = _767 ? _769 : _768;
    assign _771 = _770[7:7];
    assign _819 = _771 ? _818 : _1768;
    assign _850 = _819 < _849;
    assign _851 = _850 ? _849 : _819;
    assign _914 = _851 < _913;
    assign _915 = _914 ? _913 : _851;
    assign _1042 = _915 < _1041;
    assign _1043 = _1042 ? _1041 : _915;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1263 <= _1768;
        else
            _1263 <= _1043;
    end
    assign f_adjage0 = _641 ? _1266 : _1263;
    always @* begin
        case (f_winner)
        0:
            _7768 = f_adjage0;
        1:
            _7768 = f_adjage1;
        2:
            _7768 = f_adjage2;
        default:
            _7768 = f_adjage3;
        endcase
    end
    assign _7770 = f_entry_now ? _1768 : _7768;
    assign _7944 = { _1775,
                     _7770 };
    assign _7940 = f_pre_fix & f_tick;
    assign _7941 = { _7997,
                     _7940 };
    assign _7937 = _608 + _7994;
    assign _7933 = _608 == _1755;
    assign _7934 = ~ _7933;
    assign _805 = 9'b111111111;
    assign _806 = _602 == _805;
    assign _803 = 6'b111111;
    assign _802 = _602[5:0];
    assign _804 = _802 == _803;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7914 <= _5811;
        else
            _7914 <= _7911;
    end
    assign _7905 = 9'b000000001;
    assign _7906 = _602 + _7905;
    assign _7908 = f_start_ok ? _5811 : _7906;
    assign _601 = _7908;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7911 <= _5811;
        else
            _7911 <= _601;
    end
    assign _7915 = _641 ? _7914 : _7911;
    assign _602 = _7915;
    assign _799 = _602[2:0];
    assign _801 = _799 == _3138;
    always @* begin
        case (_781)
        0:
            f_tick = vdd;
        1:
            f_tick = _801;
        2:
            f_tick = _804;
        default:
            f_tick = _806;
        endcase
    end
    assign _7935 = f_tick & _7934;
    assign _7938 = _7935 ? _7937 : _608;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7926 <= _1768;
        else
            _7926 <= _7923;
    end
    assign _7917 = _1906 ? _7749 : _1768;
    assign _7918 = f_in_eval ? _7917 : f_ent_rst;
    assign _7920 = f_start_ok ? _3138 : _7918;
    assign _603 = _7920;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7923 <= _1768;
        else
            _7923 <= _603;
    end
    assign _7927 = _641 ? _7926 : _7923;
    assign f_ent_rst = _7927;
    assign _7930 = f_ent_rst[1:1];
    assign _781 = _780[63:62];
    assign _783 = _781 == _3349;
    assign _784 = ~ _783;
    assign _778 = f_beat == _3293;
    assign _606 = host_pre_entry;
    assign _776 = _606 & f_in_fetch;
    assign _779 = _776 & _778;
    assign f_pre_fix = _779 & _784;
    assign _7931 = f_pre_fix & _7930;
    assign _7942 = _7931 ? _7941 : _7938;
    assign _7928 = f_a_rst[1:1];
    assign _7929 = f_act_en & _7928;
    assign _7945 = _7929 ? _7944 : _7942;
    assign _7947 = f_start_ok ? _1889 : _7945;
    assign _607 = _7947;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7950 <= _1889;
        else
            _7950 <= _607;
    end
    assign _7954 = _641 ? _7953 : _7950;
    assign _608 = _7954;
    assign _1360 = _1316[25:24];
    always @* begin
        case (_1360)
        0:
            _1361 = f_clk0;
        1:
            _1361 = _608;
        2:
            _1361 = _576;
        default:
            _1361 = _576;
        endcase
    end
    assign _1363 = _1361 == _1755;
    assign _1453 = _1363 ? _1452 : _1449;
    assign _734 = { f_in_eval,
                    f_in_eval };
    assign _735 = { _734,
                    _734 };
    assign _736 = { _735,
                    _735 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7970 <= _1938;
        else
            _7970 <= _7967;
    end
    assign _1328 = f_rec[511:400];
    assign f_chgmask3 = _1328[23:16];
    assign _1322 = f_rec[399:288];
    assign f_chgmask2 = _1322[23:16];
    assign f_chgmask0 = _716[23:16];
    always @* begin
        case (f_winner)
        0:
            _7960 = f_chgmask0;
        1:
            _7960 = f_chgmask1;
        2:
            _7960 = f_chgmask2;
        default:
            _7960 = f_chgmask3;
        endcase
    end
    assign _7961 = _1906 ? _7960 : _1938;
    assign _7962 = ~ _7961;
    assign f_watch = _780[57:50];
    assign _7957 = ~ f_watch;
    assign _7958 = f_changed_all & _7957;
    assign _7963 = _7958 & _7962;
    assign _610 = host_keep_chg;
    assign _7955 = f_in_eval & _610;
    assign _7964 = _7955 ? _7963 : _1938;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7967 <= _1938;
        else
            _7967 <= _7964;
    end
    assign _7971 = _641 ? _7970 : _7967;
    assign f_kept = _7971;
    assign _737 = f_kept & _736;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _730 <= _1938;
        else
            _730 <= _678;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _678 <= _1938;
        else
            _678 <= f_pins_s;
    end
    assign _731 = _641 ? _730 : _678;
    assign f_chg_now = f_pins_s ^ _731;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7984 <= _1938;
        else
            _7984 <= _7981;
    end
    assign _7973 = _626 == _1930;
    assign _7975 = _7973 ? _1938 : f_changed;
    assign _7972 = _626 == _1929;
    assign _7976 = _7972 ? f_changed_all : _7975;
    assign _7978 = f_start_ok ? _1938 : _7976;
    assign _612 = _7978;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7981 <= _1938;
        else
            _7981 <= _612;
    end
    assign _7985 = _641 ? _7984 : _7981;
    assign f_changed = _7985;
    assign _733 = f_changed | f_chg_now;
    assign f_changed_all = _733 | _737;
    assign _1354 = f_changed_all & f_chgmask1;
    assign _1356 = _1354 == _1938;
    assign _1357 = ~ _1356;
    assign f_chgmask1 = _1316[23:16];
    assign _1353 = f_chgmask1 == _1938;
    assign _1358 = _1353 | _1357;
    assign _1347 = _1316[7:0];
    assign _1345 = _1316[15:8];
    assign _615 = pins_in;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _672 <= _1938;
        else
            _672 <= _615;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pins_s <= _1938;
        else
            f_pins_s <= _672;
    end
    assign _1346 = f_pins_s ^ _1345;
    assign _1348 = _1346 & _1347;
    assign _1350 = _1348 == _1938;
    assign _1316 = f_rec[287:176];
    assign f_valid1 = _1316[111:111];
    assign _1351 = f_valid1 & _1350;
    assign _1359 = _1351 & _1358;
    assign _1454 = _1359 & _1453;
    assign _1464 = _1454 & _1463;
    assign _1506 = _1464 & _1505;
    assign _1507 = f_in_eval & _1506;
    assign _1511 = _1507 & _1510;
    assign f_fire1 = _1511 & _1343;
    assign _1685 = f_fire1 ? _1929 : _1683;
    assign f_winner = f_fire0 ? _3349 : _1685;
    always @* begin
        case (f_winner)
        0:
            _7749 = _7745;
        1:
            _7749 = _7746;
        2:
            _7749 = _7747;
        default:
            _7749 = _7748;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7750 : _7749;
    assign _7986 = f_a_rst[0:0];
    assign _2946 = f_beat == _3287;
    assign f_in_fetch = _626 == _1929;
    assign f_entry_now = f_in_fetch & _2946;
    assign f_act_en = f_entry_now | _1906;
    assign _7987 = f_act_en & _7986;
    assign _8003 = _7987 ? _8002 : _8000;
    assign _8005 = f_start_ok ? _1889 : _8003;
    assign _616 = _8005;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8008 <= _1889;
        else
            _8008 <= _616;
    end
    assign _8012 = _641 ? _8011 : _8008;
    assign f_clk0 = _8012;
    assign _3961 = _780[33:32];
    always @* begin
        case (_3961)
        0:
            _3962 = f_clk0;
        1:
            _3962 = _608;
        2:
            _3962 = _576;
        default:
            _3962 = _576;
        endcase
    end
    assign _3960 = _780[49:34];
    assign _3963 = _3960 < _3962;
    assign _780 = f_rec[63:0];
    assign _3958 = _780[31:31];
    assign _3956 = ~ _1906;
    assign _3957 = f_in_eval & _3956;
    assign _3959 = _3957 & _3958;
    assign _3964 = _3959 & _3963;
    assign _3966 = _3964 & _3965;
    assign _3974 = _3966 | f_unexp_now;
    assign f_viol_now = _3974 | f_amb_now;
    assign _8018 = f_viol_now ? _8017 : f_beat;
    assign _8021 = _1906 ? _8020 : _8018;
    assign _8014 = _626 == _1930;
    assign _8022 = _8014 ? _8021 : f_beat;
    assign _8013 = _626 == _1929;
    assign _8025 = _8013 ? _8024 : _8022;
    assign _8027 = f_start_ok ? _1768 : _8025;
    assign _618 = _8027;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8030 <= _1768;
        else
            _8030 <= _618;
    end
    assign _8034 = _641 ? _8033 : _8030;
    assign f_beat = _8034;
    assign _8037 = f_beat == _3287;
    assign _8038 = _8037 ? _760 : _621;
    assign _8035 = _626 == _1929;
    assign _8039 = _8035 ? _8038 : _621;
    assign _620 = _8039;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3329 <= _8041;
        else
            _3329 <= _620;
    end
    assign _8043 = _641 ? _8042 : _3329;
    assign _621 = _8043;
    assign f_rec = { _621,
                     _578,
                     _580,
                     _600 };
    assign _716 = f_rec[175:64];
    assign f_valid0 = _716[111:111];
    assign _724 = f_valid0 & _723;
    assign _744 = _724 & _743;
    assign _1081 = _744 & _1080;
    assign _1252 = _1081 & _1251;
    assign _1304 = _1252 & _1303;
    assign _1305 = f_in_eval & _1304;
    assign _1311 = _1305 & _1310;
    assign f_fire0 = _1311 & _1343;
    assign _1788 = f_fire0 | f_fire1;
    assign _1789 = _1788 | f_fire2;
    assign _1906 = _1789 | f_fire3;
    assign _8044 = ~ _1906;
    assign f_in_eval = _626 == _1930;
    assign _8045 = f_in_eval & _8044;
    assign _8046 = _8045 & f_viol_now;
    assign _8053 = _8046 & _8052;
    assign _622 = _8053;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3475 <= _1760;
        else
            _3475 <= _622;
    end
    assign _3476 = _641 & _3475;
    assign _5239 = _3476 & _554;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3469 <= _1760;
        else
            _3469 <= _624;
    end
    assign _3470 = _641 & _3469;
    assign _624 = host_stop;
    assign _3471 = _624 | _3470;
    assign f_stop_me = _3471 | _5239;
    assign _8078 = f_stop_me ? _3349 : _8076;
    assign _8080 = f_start_ok ? _1929 : _8078;
    assign _625 = _8080;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _658 <= _3349;
        else
            _658 <= _625;
    end
    assign _8084 = _641 ? _8083 : _658;
    assign _626 = _8084;
    assign _654 = _626 == _3349;
    assign _662 = _654 & _661;
    assign _628 = host_verify;
    assign _5316 = _628 & _662;
    assign _5318 = _5316 & _5317;
    assign _8086 = _5318 ? _3307 : f_sweeping;
    assign _8096 = f_sweeping ? _8095 : _8086;
    assign _629 = _8096;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_sweeping <= _1760;
        else
            f_sweeping <= _629;
    end
    assign _8109 = f_sweeping ? _8108 : _8102;
    assign _630 = _8109;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_image_valid <= _1760;
        else
            f_image_valid <= _630;
    end
    assign _632 = host_start;
    assign _3358 = _632 & f_image_valid;
    assign _3372 = _3358 & _3371;
    assign _3375 = _3372 & _3374;
    assign _3380 = _3375 | _3379;
    assign vdd = 1'b1;
    assign _634 = clear;
    assign _636 = clock;
    assign _8110 = ~ _1096;
    assign _8111 = _641 & _8110;
    assign _637 = _8111;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1096 <= _1760;
        else
            _1096 <= _637;
    end
    assign f_slot = _641 & _1096;
    assign _3354 = ~ f_slot;
    assign _3381 = _3354 & _3380;
    assign f_start_ok = _3381 | _3386;
    assign _8144 = f_start_ok ? _1938 : _8142;
    assign _638 = _8144;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8147 <= _1938;
        else
            if (f_slot)
                _8147 <= _638;
    end
    assign _639 = _8147;
    assign _641 = host_dual;
    assign _3785 = { _641,
                     _641 };
    assign _3786 = { _3785,
                     _3785 };
    assign _3787 = { _3786,
                     _3786 };
    assign _643 = host_own;
    assign _3788 = _643 & _3787;
    assign _3789 = _3788 & _639;
    assign f_pout = _3789 | _3791;
    assign _3793 = f_pout[7:7];
    assign _645 = host_pin_src;
    assign _3784 = _645[23:21];
    always @* begin
        case (_3784)
        0:
            _3800 = _3793;
        1:
            _3800 = f_lane0_out;
        2:
            _3800 = _3794;
        3:
            _3800 = _3795;
        4:
            _3800 = _3797;
        5:
            _3800 = f_lane1_out;
        6:
            _3800 = _3798;
        default:
            _3800 = _3799;
        endcase
    end
    assign _647 = host_pin_src_hi;
    assign _3783 = _647[7:7];
    assign _3810 = _3783 ? _3809 : _3800;
    assign _3895 = { _3810,
                     _3822,
                     _3834,
                     _3846,
                     _3858,
                     _3870,
                     _3882,
                     _3894 };
    assign _8149 = _3895 & _8148;
    assign tr_gap = f_tr_gap;
    assign pins_out = _8149;
    assign pins_oe = _5266;
    assign st_running = _5233;
    assign st_in_entry = _5229;
    assign st_cur_loc = _5226;
    assign st_accepting = _5225;
    assign st_taken = _3955;
    assign st_taken_edge = _3991;
    assign st_viol = _3978;
    assign st_viol_kind = _3988;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _3632;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5212;
    assign st_rx_empty = _4998;
    assign st_vlog_data = _4996;
    assign st_vlog_empty = _4395;
    assign st_cov_rdata = _4405;
    assign st_irq = _4401;
    assign st_halted_viol = _132;
    assign st_rx_overflow = _4341;
    assign st_vlog_overflow = _4322;
    assign st_cov_overrun = _4314;
    assign st_host_err = _4259;
    assign st_host_err_cause = _4264;
    assign st_lane_active = _4200;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _4195;
    assign st_tx_underrun = _4172;
    assign st_digest = _3982;
    assign st_trip = trip_r;
    assign st_drops = _3782;
    assign st_lane_status = _3615;
    assign st_pkt_busy = _334;
    assign st_pkt_rdata = _3438;
    assign st_pkt_cnt = _3432;
    assign st_cnt = _3431;
    assign st_crc = _3427;
    assign st_spec_locs = _2040;
    assign st_trace_ptr = _1987;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3419;
    assign st_tbl_late = _3412;
    assign st_tbl_drops = _3393;
    assign st_busy = _3353;
    assign st_running_b = _3352;
    assign st_halted_viol_b = _3347;
    assign st_accepting_b = _3346;
    assign st_in_entry_b = _3322;
    assign st_cur_loc_b = _3318;
    assign st_own_err = _3265;
    assign st_own_err_what = _3270;
    assign ram_rec_addr = _2944;
    assign ram_rec_re = _2933;
    assign ram_rec_we = _2923;
    assign ram_rec_wdata = _2905;
    assign ram_rec_bm = _2197;
    assign ram_cov_addr = _1996;
    assign ram_cov_re = _1984;
    assign ram_cov_we = _1979;
    assign ram_cov_wdata = _1963;

endmodule
