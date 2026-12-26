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
    host_role_b,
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
    host_owners,
    host_rx_to_tx,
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
    input [1:0] host_role_b;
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
    input [5:0] host_owners;
    input host_rx_to_tx;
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
    wire [31:0] _1957;
    wire [11:0] _1951;
    wire _1948;
    wire _1949;
    wire [11:0] _1950;
    wire _1952;
    wire [11:0] _1953;
    wire [11:0] _1954;
    wire [11:0] _1940;
    wire [11:0] _1776;
    wire [11:0] _1773;
    wire [12:0] _1770;
    wire [9:0] _1767;
    wire [12:0] _1768;
    wire [12:0] _1769;
    wire [2:0] _1763;
    wire [2:0] _1738;
    wire [2:0] _1739;
    wire [2:0] _2;
    reg [2:0] _1764;
    wire [12:0] _1765;
    wire [12:0] _1748;
    wire [12:0] _1746;
    wire [12:0] _1745;
    wire [15:0] _1740;
    wire _1744;
    wire [12:0] _1747;
    wire [12:0] _1749;
    wire [12:0] _3;
    reg [12:0] _1760;
    wire _1766;
    wire [12:0] _1771;
    wire [12:0] _1757;
    wire _1772;
    wire [11:0] _1775;
    wire _1755;
    wire _1752;
    wire [15:0] _1750;
    wire _1751;
    wire _1753;
    wire _4;
    reg _1756;
    wire [11:0] _1777;
    wire [11:0] _5;
    reg [11:0] _1941;
    wire [11:0] _1780;
    wire [15:0] _1778;
    wire _1779;
    wire [11:0] _1782;
    wire [11:0] _6;
    reg [11:0] _1938;
    wire _1942;
    wire _1943;
    wire [11:0] _1944;
    wire [11:0] _1935;
    wire _1945;
    wire [11:0] _1946;
    wire [7:0] _1933;
    wire _1934;
    wire [11:0] _1947;
    wire [7:0] _1931;
    wire [7:0] _1930;
    wire [1:0] _1925;
    wire [1:0] _1924;
    wire _7;
    reg f_s2_two;
    wire [1:0] _1926;
    wire [6:0] _1920;
    wire [8:0] _1927;
    wire [7:0] _1918;
    wire [8:0] _1919;
    wire [8:0] _1928;
    wire _1929;
    wire [7:0] _1932;
    wire [31:0] _1955;
    wire [31:0] _9;
    wire [31:0] _1956;
    wire [31:0] _1958;
    wire _1973;
    wire _1974;
    wire _1978;
    wire _1971;
    wire _1966;
    wire _1964;
    wire _1962;
    wire _1960;
    wire _1959;
    wire _1961;
    wire _1963;
    wire _1965;
    wire _1967;
    wire f_host_cov_we;
    wire _1976;
    wire _1975;
    wire _1977;
    wire _1979;
    wire [7:0] _13;
    reg [7:0] _1990;
    wire [7:0] _14;
    reg [7:0] f_s2_addr;
    wire [7:0] _16;
    wire [7:0] _1983;
    wire [7:0] _1987;
    wire [7:0] _1991;
    wire _2191;
    wire _2190;
    wire _2189;
    wire _2188;
    wire _2187;
    wire _2186;
    wire _2185;
    wire _2183;
    wire _2184;
    wire _2181;
    wire _2182;
    wire _2179;
    wire _2180;
    wire _2177;
    wire _2178;
    wire _2174;
    wire _2175;
    wire _2176;
    wire _2171;
    wire _2172;
    wire _2173;
    wire _2167;
    wire _2168;
    wire _2169;
    wire _2170;
    wire _2163;
    wire _2164;
    wire _2165;
    wire _2166;
    wire _2159;
    wire _2158;
    wire _2160;
    wire _2157;
    wire _2161;
    wire [3:0] _2154;
    wire [3:0] _2153;
    wire [3:0] _2155;
    wire _2156;
    wire _2162;
    wire [15:0] _2192;
    wire [7:0] _20;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2518;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2838;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2879;
    wire [7:0] _25;
    reg [7:0] f_tb_w;
    wire [7:0] _27;
    wire [7:0] _2892;
    wire [7:0] _28;
    reg [7:0] _2891;
    wire [7:0] _2893;
    wire [7:0] _2894;
    wire [7:0] _2895;
    wire [7:0] _2896;
    wire [15:0] _2897;
    wire [31:0] _2898;
    wire [63:0] _2899;
    wire [127:0] _2900;
    wire _2918;
    wire _2916;
    wire _2902;
    wire _2901;
    wire _2903;
    wire _2904;
    wire _2917;
    wire _2926;
    wire _2920;
    wire _2924;
    wire _2925;
    wire _2927;
    wire _2919;
    wire _2928;
    wire [1:0] _2937;
    wire [7:0] _2938;
    wire [7:0] _2935;
    wire [11:0] _33;
    wire [7:0] _2930;
    wire [7:0] _2929;
    wire [7:0] _2931;
    wire [7:0] _2936;
    wire [7:0] _2939;
    wire [3:0] _3263;
    wire [3:0] _3293;
    wire [2:0] _3290;
    wire [3:0] _3291;
    wire [3:0] _3294;
    wire [2:0] _3287;
    wire [3:0] _3288;
    wire [2:0] _3285;
    wire [3:0] _3286;
    wire [3:0] _3289;
    wire [3:0] _3295;
    wire [2:0] _3281;
    wire [3:0] _3282;
    wire [2:0] _3279;
    wire [3:0] _3280;
    wire [3:0] _3283;
    wire _3275;
    wire [3:0] _3277;
    wire _3272;
    wire [3:0] _3274;
    wire [3:0] _3278;
    wire [3:0] _3284;
    wire [3:0] _3296;
    wire _3268;
    wire [3:0] _3270;
    wire _3265;
    wire [3:0] _3267;
    wire [3:0] _3271;
    wire [3:0] _3297;
    wire [3:0] _3298;
    wire [3:0] _3300;
    wire [3:0] _35;
    reg [3:0] _3264;
    wire _3301;
    wire _3260;
    wire _3248;
    wire _3247;
    wire _3249;
    wire _3250;
    wire _3251;
    wire _3243;
    wire _3242;
    wire _3244;
    wire _3245;
    wire _3246;
    wire _3252;
    wire _3253;
    wire _3239;
    wire _3240;
    wire _3241;
    wire _3254;
    wire _3233;
    wire _3232;
    wire _3234;
    wire _3235;
    wire _3236;
    wire _3237;
    wire _3228;
    wire _3229;
    wire _3230;
    wire _3231;
    wire _3238;
    wire _3255;
    wire _3200;
    wire _3199;
    wire _3201;
    wire _3202;
    wire _3203;
    wire _3195;
    wire _3194;
    wire _3196;
    wire _3197;
    wire _3198;
    wire _3204;
    wire _3205;
    wire _3191;
    wire _3192;
    wire _3193;
    wire _3206;
    wire _3185;
    wire _3184;
    wire _3186;
    wire _3187;
    wire _3188;
    wire _3189;
    wire _3180;
    wire _3181;
    wire _3182;
    wire _3183;
    wire _3190;
    wire _3207;
    wire [1:0] _3156;
    wire _3157;
    wire _3155;
    wire _3158;
    wire _3159;
    wire _3153;
    wire _3154;
    wire _3160;
    wire _3135;
    wire _3136;
    wire _3137;
    wire _3138;
    wire _3139;
    wire [2:0] _3132;
    wire _3133;
    wire _3134;
    wire _3140;
    wire _3125;
    wire _3126;
    wire _3127;
    wire _3128;
    wire _3129;
    wire [2:0] _3122;
    wire _3123;
    wire _3124;
    wire _3130;
    wire _3116;
    wire _3117;
    wire _3118;
    wire _3119;
    wire _3120;
    wire _3114;
    wire _3115;
    wire _3121;
    wire _3131;
    wire _3141;
    wire _3161;
    wire _3208;
    wire _3103;
    wire _3104;
    wire _3105;
    wire _3106;
    wire _3107;
    wire _3101;
    wire _3102;
    wire _3108;
    wire _3093;
    wire _3094;
    wire _3095;
    wire _3096;
    wire _3097;
    wire _3091;
    wire _3092;
    wire _3098;
    wire _3084;
    wire _3085;
    wire _3086;
    wire _3087;
    wire _3088;
    wire _3082;
    wire _3083;
    wire _3089;
    wire _3099;
    wire _3109;
    wire _3075;
    wire _3076;
    wire _3077;
    wire _3078;
    wire _3079;
    wire _3069;
    wire _3070;
    wire _3071;
    wire _3072;
    wire _3073;
    wire _3067;
    wire _3068;
    wire _3074;
    wire _3080;
    wire _3110;
    wire _3063;
    wire _3064;
    wire _3060;
    wire _3061;
    wire _3065;
    wire _3111;
    wire _3041;
    wire _3039;
    wire _3022;
    wire _3040;
    wire _3042;
    wire [7:0] _3004;
    wire [7:0] _2994;
    wire [7:0] _3005;
    wire _3007;
    wire _3008;
    wire _2947;
    wire _3009;
    wire _3043;
    wire _3112;
    wire _3209;
    wire _3256;
    wire _3261;
    wire _3302;
    wire _3304;
    wire _37;
    reg _3259;
    wire [5:0] _3311;
    wire [1:0] _3305;
    wire [3:0] _3306;
    wire [5:0] _3307;
    wire [5:0] _3312;
    wire [1:0] _3313;
    wire _3315;
    wire _3316;
    wire [127:0] _3336;
    wire [127:0] _3332;
    wire [127:0] _3328;
    wire [127:0] _3324;
    wire [511:0] _3337;
    wire [63:0] _3338;
    wire _3339;
    wire [1:0] _3317;
    wire _3319;
    wire _3320;
    wire _3340;
    wire _3341;
    wire [1:0] _3343;
    wire [1:0] _3342;
    wire _3344;
    wire _3345;
    wire _3346;
    wire _3347;
    wire [3:0] _3392;
    wire [3:0] _3393;
    wire [3:0] _3388;
    wire _3389;
    wire _3390;
    wire _3391;
    wire [3:0] _3394;
    wire [3:0] _3396;
    wire [3:0] _45;
    reg [3:0] _3387;
    wire _3383;
    wire f_tb_lost;
    wire _3401;
    wire _3397;
    wire _3402;
    wire _3403;
    wire _3408;
    wire _3410;
    wire _47;
    reg _3406;
    wire _3415;
    wire _3416;
    wire _3418;
    wire _49;
    reg _3413;
    wire [7:0] _3425;
    wire [23:0] _3426;
    wire [7:0] _3453;
    wire [7:0] _57;
    reg [7:0] _3432;
    wire [2:0] _3529;
    wire [2:0] _3499;
    wire [2:0] _3500;
    wire [2:0] _3530;
    wire [2:0] _3532;
    wire [2:0] _3534;
    wire [2:0] _60;
    reg [2:0] _3496;
    wire [7:0] _3608;
    wire [2:0] _3601;
    wire [2:0] _3571;
    wire [2:0] _3572;
    wire [2:0] _3602;
    wire [2:0] _3604;
    wire [2:0] _3606;
    wire [2:0] _61;
    reg [2:0] _3568;
    wire [7:0] _3607;
    wire [15:0] _3609;
    wire [7:0] _3649;
    wire [7:0] _3650;
    wire _3646;
    wire _3647;
    wire _3638;
    wire _3635;
    wire _3636;
    wire _3632;
    wire _3629;
    wire _3630;
    wire _3631;
    wire _3633;
    wire _3637;
    wire _3639;
    wire _3628;
    wire _3640;
    wire _3641;
    wire _3648;
    wire [7:0] _3651;
    wire [7:0] _3653;
    wire [7:0] _63;
    reg [7:0] _3644;
    wire [7:0] _3701;
    wire _3697;
    wire _3698;
    wire _3689;
    wire _3686;
    wire _3687;
    wire _3683;
    wire _3680;
    wire _3681;
    wire _3682;
    wire _3684;
    wire _3688;
    wire _3690;
    wire _3627;
    wire _3678;
    wire _3679;
    wire _3691;
    wire _3692;
    wire _3699;
    wire [7:0] _3702;
    wire [7:0] _3704;
    wire [7:0] _64;
    reg [7:0] _3695;
    wire [7:0] _3731;
    wire _3727;
    wire _3728;
    wire _3721;
    wire _3722;
    wire _3729;
    wire [7:0] _3732;
    wire [7:0] _3734;
    wire [7:0] _65;
    reg [7:0] _3725;
    wire [7:0] _3746;
    wire _3742;
    wire _3743;
    wire _3744;
    wire [7:0] _3747;
    wire [7:0] _3749;
    wire [7:0] _66;
    reg [7:0] _3740;
    wire [7:0] _3772;
    wire _3768;
    wire _3769;
    wire _3763;
    wire _3770;
    wire [7:0] _3773;
    wire _68;
    wire [7:0] _3775;
    wire [7:0] _69;
    reg [7:0] _3766;
    wire [39:0] _3776;
    wire _3936;
    wire _3937;
    wire _3934;
    wire _3938;
    reg [7:0] _3928;
    wire [7:0] _3919;
    wire [7:0] _3920;
    wire [7:0] _3921;
    reg [7:0] _3924;
    wire [7:0] _3906;
    wire [7:0] _71;
    wire [7:0] _3907;
    reg [7:0] _3910;
    wire [7:0] _3925;
    wire [7:0] _3929;
    wire _3931;
    wire _3932;
    wire _3903;
    wire _3904;
    wire _3901;
    wire _3905;
    wire _3897;
    wire [5:0] _3895;
    wire _3896;
    wire _3898;
    wire _3894;
    wire _3899;
    wire [3:0] f_trip_now;
    wire [3:0] _3940;
    wire [3:0] _3942;
    wire [3:0] _72;
    reg [3:0] trip_r;
    wire [31:0] _3975;
    wire [31:0] _4151;
    wire _4149;
    wire [31:0] _4152;
    wire _4141;
    wire [31:0] _4144;
    wire _4133;
    wire [31:0] _4136;
    wire _4125;
    wire [31:0] _4128;
    wire _4117;
    wire [31:0] _4120;
    wire _4109;
    wire [31:0] _4112;
    wire _4101;
    wire [31:0] _4104;
    wire _4093;
    wire [31:0] _4096;
    wire _4085;
    wire [31:0] _4088;
    wire _4077;
    wire [31:0] _4080;
    wire _4069;
    wire [31:0] _4072;
    wire _4061;
    wire [31:0] _4064;
    wire _4053;
    wire [31:0] _4056;
    wire _4045;
    wire [31:0] _4048;
    wire _4037;
    wire [31:0] _4040;
    wire _4029;
    wire [31:0] _4032;
    wire _4021;
    wire [31:0] _4024;
    wire _4013;
    wire [31:0] _4016;
    wire _4005;
    wire [31:0] _4008;
    wire _3997;
    wire [31:0] _4000;
    wire [7:0] _3989;
    wire [5:0] _3988;
    wire [1:0] _3986;
    wire [1:0] _3987;
    wire [19:0] _3990;
    wire [31:0] _3992;
    wire [31:0] _3993;
    wire [30:0] _3994;
    wire [31:0] _3996;
    wire [31:0] _4001;
    wire [30:0] _4002;
    wire [31:0] _4004;
    wire [31:0] _4009;
    wire [30:0] _4010;
    wire [31:0] _4012;
    wire [31:0] _4017;
    wire [30:0] _4018;
    wire [31:0] _4020;
    wire [31:0] _4025;
    wire [30:0] _4026;
    wire [31:0] _4028;
    wire [31:0] _4033;
    wire [30:0] _4034;
    wire [31:0] _4036;
    wire [31:0] _4041;
    wire [30:0] _4042;
    wire [31:0] _4044;
    wire [31:0] _4049;
    wire [30:0] _4050;
    wire [31:0] _4052;
    wire [31:0] _4057;
    wire [30:0] _4058;
    wire [31:0] _4060;
    wire [31:0] _4065;
    wire [30:0] _4066;
    wire [31:0] _4068;
    wire [31:0] _4073;
    wire [30:0] _4074;
    wire [31:0] _4076;
    wire [31:0] _4081;
    wire [30:0] _4082;
    wire [31:0] _4084;
    wire [31:0] _4089;
    wire [30:0] _4090;
    wire [31:0] _4092;
    wire [31:0] _4097;
    wire [30:0] _4098;
    wire [31:0] _4100;
    wire [31:0] _4105;
    wire [30:0] _4106;
    wire [31:0] _4108;
    wire [31:0] _4113;
    wire [30:0] _4114;
    wire [31:0] _4116;
    wire [31:0] _4121;
    wire [30:0] _4122;
    wire [31:0] _4124;
    wire [31:0] _4129;
    wire [30:0] _4130;
    wire [31:0] _4132;
    wire [31:0] _4137;
    wire [30:0] _4138;
    wire [31:0] _4140;
    wire [31:0] _4145;
    wire [30:0] _4146;
    wire [31:0] _4148;
    wire [31:0] _4153;
    wire _3973;
    wire [31:0] _4154;
    reg _3945;
    wire _3946;
    wire [31:0] _4156;
    wire [31:0] _74;
    reg [31:0] _3976;
    wire _3215;
    wire _3227;
    wire _3167;
    wire _3179;
    wire _4162;
    wire _4161;
    wire _4163;
    wire _4168;
    wire _4170;
    wire _76;
    reg _4166;
    wire _4186;
    wire _4191;
    wire _4193;
    wire _78;
    reg _4189;
    wire [1:0] _4194;
    wire [2:0] _4259;
    wire [2:0] _4261;
    wire [2:0] _83;
    reg [2:0] _4258;
    wire _4254;
    wire [2:0] _4244;
    wire [2:0] _4241;
    wire [2:0] _4245;
    wire [2:0] _4237;
    wire [2:0] _4238;
    wire [2:0] _4246;
    wire _4229;
    wire _4225;
    wire _4226;
    wire _4227;
    wire _4228;
    wire _4230;
    wire _4231;
    wire _4218;
    wire _4219;
    wire _4217;
    wire _4220;
    wire _4221;
    wire _4222;
    wire _4214;
    wire _4215;
    wire [1:0] _86;
    wire _4212;
    wire _4213;
    wire _4216;
    wire _4223;
    wire _87;
    reg f_tw_v;
    wire _4208;
    wire _4209;
    wire _88;
    reg f_s2_v;
    wire _4204;
    wire _4205;
    wire _4203;
    wire _4206;
    wire _4201;
    wire _90;
    wire _92;
    wire _4200;
    wire _4202;
    wire _4207;
    wire _4210;
    wire _4198;
    wire _94;
    wire _96;
    wire _4195;
    wire _4196;
    wire _4197;
    wire _4199;
    wire _4211;
    wire _4224;
    wire _4232;
    wire [2:0] _4247;
    wire _4249;
    wire _4250;
    wire _4255;
    wire _4263;
    wire _98;
    wire _4265;
    wire _99;
    reg _4253;
    wire _4312;
    wire _3761;
    wire [7:0] _4267;
    wire [7:0] _4268;
    wire [7:0] _4270;
    wire [7:0] _101;
    reg [7:0] _1982;
    wire _4277;
    wire _4279;
    wire _103;
    wire _696;
    wire _697;
    wire [23:0] _689;
    wire [23:0] _4273;
    wire [23:0] _4272;
    wire [23:0] _4274;
    wire [23:0] _4275;
    wire [23:0] _104;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _690;
    wire _685;
    wire _691;
    wire _692;
    wire _698;
    wire _4280;
    wire _4282;
    wire _105;
    reg tr_full;
    wire [7:0] _107;
    wire [7:0] _679;
    wire [7:0] _680;
    wire _682;
    wire _683;
    wire _4284;
    wire _4286;
    wire _108;
    reg f_tr_first;
    wire _668;
    wire _663;
    wire _664;
    wire _669;
    wire _684;
    wire _3760;
    wire _3762;
    wire _3758;
    wire _3752;
    wire [24:0] _1736;
    reg [2:0] _1734;
    wire _4293;
    wire [12:0] _4289;
    reg [1:0] _1742;
    reg [15:0] _1743;
    wire _4288;
    wire [12:0] _4291;
    wire [24:0] _4294;
    wire [24:0] _4295;
    wire [24:0] _109;
    reg [24:0] f_wt_d;
    wire [7:0] _4296;
    wire [7:0] _4297;
    wire [7:0] _110;
    reg [7:0] f_s1_addr;
    wire [7:0] f_cov_addr;
    wire _1910;
    wire _4302;
    wire _4298;
    wire _4299;
    wire _711;
    wire _712;
    wire _3755;
    wire _3756;
    wire _112;
    wire _3754;
    wire _3757;
    wire _4300;
    wire _113;
    reg f_wt_v;
    wire _4301;
    wire _4303;
    wire _114;
    reg f_s1_v;
    wire _1905;
    wire _1911;
    wire _3750;
    wire _4304;
    wire _115;
    reg f_tr_on;
    wire _1903;
    wire _1902;
    wire f_cov_fire;
    wire _3751;
    wire _3753;
    wire f_cov_drop;
    wire _4305;
    wire _4310;
    wire _4313;
    wire _116;
    reg _4308;
    wire _4320;
    wire _3737;
    wire _4318;
    wire _4321;
    wire _118;
    reg _4316;
    wire _4339;
    wire _4322;
    wire f_pkt_drop1;
    wire _120;
    wire _4324;
    wire f_pkt_drop0;
    wire _121;
    wire _4331;
    wire _4329;
    wire _3719;
    wire _3712;
    wire _3720;
    wire _3676;
    wire _3672;
    wire _3677;
    wire _4326;
    wire _122;
    wire _4327;
    wire _4328;
    wire _4330;
    wire _4332;
    wire _4337;
    wire _4340;
    wire _123;
    reg _4335;
    wire _4351;
    wire _4341;
    wire _4342;
    wire _4347;
    wire _127;
    wire _4349;
    wire _4352;
    wire _128;
    reg _4345;
    wire _4393;
    wire _4374;
    wire _4362;
    wire _4364;
    wire _4360;
    wire _4366;
    wire _4367;
    wire _4368;
    reg _4355;
    wire _129;
    wire _4356;
    wire _130;
    wire _4358;
    wire _4369;
    wire _4371;
    wire _131;
    reg _4375;
    wire _132;
    wire _4390;
    wire [4:0] _134;
    wire [5:0] _4383;
    wire _4384;
    wire _4385;
    wire _136;
    wire _4386;
    wire [4:0] _4378;
    wire [4:0] _4376;
    wire [4:0] _138;
    wire _4377;
    wire [4:0] _4379;
    wire [5:0] _4380;
    wire _4381;
    wire _4382;
    wire _4387;
    wire _4391;
    wire _4392;
    wire _4394;
    wire _4395;
    wire [31:0] _141;
    wire _4396;
    wire _4397;
    wire [31:0] _4399;
    wire _4987;
    wire _4988;
    wire [47:0] _4985;
    reg [47:0] _4989;
    wire _4981;
    wire _4982;
    reg [47:0] _4983;
    wire _4975;
    wire _4976;
    reg [47:0] _4977;
    wire [1:0] _4406;
    wire [1:0] _4407;
    wire [1:0] _144;
    reg [1:0] _4404;
    wire _4969;
    wire _4970;
    wire [3:0] _4942;
    wire [27:0] _4415;
    wire [27:0] _4417;
    wire [27:0] _4418;
    wire [3:0] _4411;
    wire _4413;
    wire [27:0] _4419;
    wire [27:0] _145;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _4939;
    wire [3:0] _4936;
    reg [2:0] _4444;
    wire [2:0] _4434;
    wire _4430;
    wire _4431;
    wire _4428;
    wire _4432;
    wire [2:0] _4435;
    wire _4425;
    wire _4426;
    wire _4423;
    wire _4422;
    wire _4424;
    wire _4427;
    wire [2:0] _4437;
    wire _4421;
    wire [2:0] _4438;
    wire [2:0] _146;
    reg [2:0] _4441;
    wire [2:0] _4445;
    wire [2:0] _147;
    wire _4927;
    wire [2:0] _4929;
    reg [2:0] _4469;
    wire [2:0] _4459;
    wire _4455;
    wire _4456;
    wire _4453;
    wire _4457;
    wire [2:0] _4460;
    wire _4450;
    wire _4451;
    wire _4448;
    wire _4447;
    wire _4449;
    wire _4452;
    wire [2:0] _4462;
    wire _4446;
    wire [2:0] _4463;
    wire [2:0] _148;
    reg [2:0] _4466;
    wire [2:0] _4470;
    wire [2:0] _149;
    wire _4924;
    wire [2:0] _4926;
    wire [2:0] _4930;
    reg [2:0] _4494;
    wire [2:0] _4484;
    wire _4480;
    wire _4481;
    wire _4478;
    wire _4482;
    wire [2:0] _4485;
    wire _4475;
    wire _4476;
    wire _4473;
    wire _4472;
    wire _4474;
    wire _4477;
    wire [2:0] _4487;
    wire _4471;
    wire [2:0] _4488;
    wire [2:0] _150;
    reg [2:0] _4491;
    wire [2:0] _4495;
    wire [2:0] _151;
    wire _4920;
    wire [2:0] _4922;
    reg [2:0] _4519;
    wire [2:0] _4509;
    wire _4505;
    wire _4506;
    wire _4503;
    wire _4507;
    wire [2:0] _4510;
    wire _4500;
    wire _4501;
    wire _4498;
    wire _4497;
    wire _4499;
    wire _4502;
    wire [2:0] _4512;
    wire _4496;
    wire [2:0] _4513;
    wire [2:0] _152;
    reg [2:0] _4516;
    wire [2:0] _4520;
    wire [2:0] _153;
    wire _4917;
    wire [2:0] _4919;
    wire [2:0] _4923;
    wire [2:0] _4931;
    reg [2:0] _4544;
    wire [2:0] _4534;
    wire _4530;
    wire _4531;
    wire _4528;
    wire _4532;
    wire [2:0] _4535;
    wire _4525;
    wire _4526;
    wire _4523;
    wire _4522;
    wire _4524;
    wire _4527;
    wire [2:0] _4537;
    wire _4521;
    wire [2:0] _4538;
    wire [2:0] _154;
    reg [2:0] _4541;
    wire [2:0] _4545;
    wire [2:0] _155;
    wire _4912;
    wire [2:0] _4914;
    reg [2:0] _4569;
    wire [2:0] _4559;
    wire _4555;
    wire _4556;
    wire _4553;
    wire _4557;
    wire [2:0] _4560;
    wire _4550;
    wire _4551;
    wire _4548;
    wire _4547;
    wire _4549;
    wire _4552;
    wire [2:0] _4562;
    wire _4546;
    wire [2:0] _4563;
    wire [2:0] _156;
    reg [2:0] _4566;
    wire [2:0] _4570;
    wire [2:0] _157;
    wire _4909;
    wire [2:0] _4911;
    wire [2:0] _4915;
    reg [2:0] _4594;
    wire [2:0] _4584;
    wire _4580;
    wire _4581;
    wire _4578;
    wire _4582;
    wire [2:0] _4585;
    wire _4575;
    wire _4576;
    wire _4573;
    wire _4572;
    wire _4574;
    wire _4577;
    wire [2:0] _4587;
    wire _4571;
    wire [2:0] _4588;
    wire [2:0] _158;
    reg [2:0] _4591;
    wire [2:0] _4595;
    wire [2:0] _159;
    wire _4905;
    wire [2:0] _4907;
    reg [2:0] _4619;
    wire [2:0] _4609;
    wire _4605;
    wire _4606;
    wire _4603;
    wire _4607;
    wire [2:0] _4610;
    wire _4600;
    wire _4601;
    wire _4598;
    wire _4597;
    wire _4599;
    wire _4602;
    wire [2:0] _4612;
    wire _4596;
    wire [2:0] _4613;
    wire [2:0] _160;
    reg [2:0] _4616;
    wire [2:0] _4620;
    wire [2:0] _161;
    wire _4902;
    wire [2:0] _4904;
    wire [2:0] _4908;
    wire [2:0] _4916;
    wire [2:0] _4932;
    wire _4897;
    wire _4896;
    wire _4898;
    wire _4894;
    wire _4893;
    wire _4895;
    wire _4899;
    wire _4890;
    wire _4889;
    wire _4891;
    wire _4887;
    wire _4886;
    wire _4888;
    wire _4892;
    wire _4900;
    wire [2:0] _4933;
    reg [2:0] _4645;
    wire [2:0] _4635;
    wire _4631;
    wire _4632;
    wire _4629;
    wire _4633;
    wire [2:0] _4636;
    wire _4626;
    wire _4627;
    wire _4625;
    wire _4628;
    wire [2:0] _4638;
    wire _4622;
    wire [2:0] _4624;
    wire _4621;
    wire [2:0] _4639;
    wire [2:0] _162;
    reg [2:0] _4642;
    wire [2:0] _4646;
    wire [2:0] _163;
    wire _4875;
    wire _4874;
    wire _4876;
    wire [2:0] _4878;
    reg [2:0] _4671;
    wire [2:0] _4661;
    wire _4657;
    wire _4658;
    wire _4655;
    wire _4659;
    wire [2:0] _4662;
    wire _4652;
    wire _4653;
    wire _4651;
    wire _4654;
    wire [2:0] _4664;
    wire _4648;
    wire [2:0] _4650;
    wire _4647;
    wire [2:0] _4665;
    wire [2:0] _164;
    reg [2:0] _4668;
    wire [2:0] _4672;
    wire [2:0] _165;
    wire _4870;
    wire _4869;
    wire _4871;
    wire [2:0] _4873;
    wire _4879;
    wire [2:0] _4880;
    reg [2:0] _4697;
    wire [2:0] _4687;
    wire _4683;
    wire _4684;
    wire _4681;
    wire _4685;
    wire [2:0] _4688;
    wire _4678;
    wire _4679;
    wire _4677;
    wire _4680;
    wire [2:0] _4690;
    wire _4674;
    wire [2:0] _4676;
    wire _4673;
    wire [2:0] _4691;
    wire [2:0] _166;
    reg [2:0] _4694;
    wire [2:0] _4698;
    wire [2:0] _167;
    wire _4863;
    wire _4862;
    wire _4864;
    wire [2:0] _4866;
    reg [2:0] _4723;
    wire [2:0] _4713;
    wire _4709;
    wire _4710;
    wire _4707;
    wire _4711;
    wire [2:0] _4714;
    wire _4704;
    wire _4705;
    wire _4703;
    wire _4706;
    wire [2:0] _4716;
    wire _4700;
    wire [2:0] _4702;
    wire _4699;
    wire [2:0] _4717;
    wire [2:0] _168;
    reg [2:0] _4720;
    wire [2:0] _4724;
    wire [2:0] _169;
    wire _4858;
    wire _4857;
    wire _4859;
    wire [2:0] _4861;
    wire _4867;
    wire [2:0] _4868;
    wire _4881;
    wire [2:0] _4882;
    reg [2:0] _4749;
    wire [2:0] _4739;
    wire _4735;
    wire _4736;
    wire _4733;
    wire _4737;
    wire [2:0] _4740;
    wire _4730;
    wire _4731;
    wire _4729;
    wire _4732;
    wire [2:0] _4742;
    wire _4726;
    wire [2:0] _4728;
    wire _4725;
    wire [2:0] _4743;
    wire [2:0] _170;
    reg [2:0] _4746;
    wire [2:0] _4750;
    wire [2:0] _171;
    wire _4849;
    wire _4848;
    wire _4850;
    wire [2:0] _4852;
    reg [2:0] _4775;
    wire [2:0] _4765;
    wire _4761;
    wire _4762;
    wire _4759;
    wire _4763;
    wire [2:0] _4766;
    wire _4756;
    wire _4757;
    wire _4755;
    wire _4758;
    wire [2:0] _4768;
    wire _4752;
    wire [2:0] _4754;
    wire _4751;
    wire [2:0] _4769;
    wire [2:0] _172;
    reg [2:0] _4772;
    wire [2:0] _4776;
    wire [2:0] _173;
    wire _4844;
    wire _4843;
    wire _4845;
    wire [2:0] _4847;
    wire _4853;
    wire [2:0] _4854;
    reg [2:0] _4801;
    wire [2:0] _4791;
    wire _4787;
    wire _4788;
    wire _4785;
    wire _4789;
    wire [2:0] _4792;
    wire _4782;
    wire _4783;
    wire _4781;
    wire _4784;
    wire [2:0] _4794;
    wire _4778;
    wire [2:0] _4780;
    wire _4777;
    wire [2:0] _4795;
    wire [2:0] _174;
    reg [2:0] _4798;
    wire [2:0] _4802;
    wire [2:0] _175;
    wire _4837;
    wire _4836;
    wire _4838;
    wire [2:0] _4840;
    reg [2:0] _4827;
    wire [2:0] _4817;
    wire _4813;
    wire _4814;
    wire _4811;
    wire _4815;
    wire [2:0] _4818;
    wire _4808;
    wire _4809;
    wire _4807;
    wire _4810;
    wire [2:0] _4820;
    wire _4804;
    wire [2:0] _4806;
    wire _4803;
    wire [2:0] _4821;
    wire [2:0] _176;
    reg [2:0] _4824;
    wire [2:0] _4828;
    wire [2:0] _177;
    wire _4832;
    wire _4831;
    wire _4833;
    wire [2:0] _4835;
    wire _4841;
    wire [2:0] _4842;
    wire _4855;
    wire [2:0] _4856;
    wire _4883;
    wire [2:0] _4884;
    wire [2:0] _4885;
    wire [2:0] _4934;
    wire [3:0] _4935;
    wire [3:0] _4937;
    wire [3:0] _4829;
    wire _4938;
    wire [27:0] _4941;
    wire [31:0] _4943;
    wire [47:0] _4944;
    reg [47:0] _4947;
    wire [47:0] _178;
    reg [47:0] _4971;
    wire [1:0] _4964;
    wire [2:0] _4954;
    wire [2:0] _4952;
    wire [2:0] _4955;
    wire _3736;
    wire _4400;
    wire _4401;
    wire _4950;
    wire [2:0] _4956;
    reg [2:0] _4959;
    wire [2:0] _179;
    wire _4389;
    wire _4948;
    wire _181;
    wire _4949;
    wire [1:0] _4965;
    wire [1:0] _182;
    reg [1:0] _4962;
    reg [47:0] _4990;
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
    wire [4:0] _5028;
    wire _5029;
    wire _5030;
    reg [7:0] _5031;
    wire _5023;
    wire _5024;
    reg [7:0] _5025;
    wire [4:0] _5003;
    wire [4:0] _5004;
    wire [4:0] _4998;
    wire [4:0] _4999;
    wire [4:0] _5005;
    reg [4:0] _5008;
    wire [4:0] _185;
    wire _5017;
    wire _5018;
    reg [7:0] _5019;
    wire [4:0] _5012;
    wire [4:0] _5013;
    wire [4:0] _186;
    reg [4:0] _5002;
    reg [7:0] _5206;
    wire [31:0] _5207;
    wire [31:0] _5208;
    wire [31:0] _190;
    reg [31:0] ts_reg;
    wire [1:0] _3977;
    wire [1:0] _3979;
    reg [1:0] _3982;
    reg _3972;
    reg [1:0] _3985;
    reg _3949;
    wire [127:0] _5215;
    wire [127:0] _5214;
    wire [127:0] _5213;
    wire [127:0] _5212;
    wire [511:0] _5216;
    wire [63:0] _5217;
    wire _5218;
    wire [1:0] _5209;
    wire _5211;
    wire _5219;
    wire [5:0] _5220;
    wire [1:0] _5221;
    wire _5223;
    wire [1:0] _5224;
    wire _5226;
    wire _5227;
    wire [7:0] _5258;
    wire [7:0] _5259;
    wire [7:0] _3916;
    wire [7:0] _3917;
    wire [7:0] _5244;
    wire [7:0] _5242;
    wire [7:0] _5241;
    wire [7:0] _5240;
    wire [7:0] _5239;
    reg [7:0] _5243;
    wire [7:0] _5245;
    wire [7:0] _5246;
    wire [7:0] _5237;
    wire [7:0] _5238;
    wire [7:0] _5247;
    wire [7:0] _5249;
    wire _5230;
    reg [7:0] _5231;
    wire [7:0] _200;
    wire [7:0] _5232;
    wire [7:0] _201;
    wire [7:0] _5250;
    wire [7:0] _5252;
    wire [7:0] _5254;
    wire [7:0] _202;
    reg [7:0] _5257;
    wire [7:0] _203;
    wire [1:0] _3911;
    wire [3:0] _3912;
    wire [7:0] _3913;
    wire [7:0] _3914;
    wire [7:0] _3915;
    wire [7:0] f_poe;
    wire [7:0] _5260;
    wire [7:0] _206;
    wire [7:0] _8139;
    reg _3887;
    wire _3885;
    wire _3884;
    wire _3882;
    wire _3883;
    wire _3881;
    wire _3880;
    wire _3879;
    wire [2:0] _3878;
    reg _3886;
    wire _3877;
    wire _3888;
    reg _3875;
    wire _3873;
    wire _3872;
    wire _3870;
    wire _3871;
    wire _3869;
    wire _3868;
    wire _3867;
    wire [2:0] _3866;
    reg _3874;
    wire _3865;
    wire _3876;
    reg _3863;
    wire _3861;
    wire _3860;
    wire _3858;
    wire _3859;
    wire _3857;
    wire _3856;
    wire _3855;
    wire [2:0] _3854;
    reg _3862;
    wire _3853;
    wire _3864;
    reg _3851;
    wire _3849;
    wire _3848;
    wire _3846;
    wire _3847;
    wire _3845;
    wire _3844;
    wire _3843;
    wire [2:0] _3842;
    reg _3850;
    wire _3841;
    wire _3852;
    reg _3839;
    wire _3837;
    wire _3836;
    wire _3834;
    wire _3835;
    wire _3833;
    wire _3832;
    wire _3831;
    wire [2:0] _3830;
    reg _3838;
    wire _3829;
    wire _3840;
    reg _3827;
    wire _3825;
    wire _3824;
    wire _3822;
    wire _3823;
    wire _3821;
    wire _3820;
    wire _3819;
    wire [2:0] _3818;
    reg _3826;
    wire _3817;
    wire _3828;
    reg _3815;
    wire _3813;
    wire _3812;
    wire _3810;
    wire _3811;
    wire _3809;
    wire _3808;
    wire _3807;
    wire [2:0] _3806;
    reg _3814;
    wire _3805;
    wire _3816;
    wire _5279;
    wire _208;
    wire _5277;
    wire _5278;
    wire _5280;
    wire _5282;
    wire _209;
    reg _3801;
    wire _211;
    wire f_lane1_ck;
    wire _5301;
    wire _213;
    wire _5299;
    wire _5300;
    wire _5302;
    wire _5304;
    wire _214;
    reg _3797;
    wire _216;
    wire f_lane0_ck;
    reg _3803;
    wire _3793;
    wire _3792;
    wire _3790;
    wire _3791;
    wire _3789;
    wire _3788;
    wire [7:0] _3784;
    wire [7:0] _3785;
    wire [3:0] _8127;
    wire [7:0] _8129;
    wire [5:0] _8123;
    wire [7:0] _8125;
    wire [6:0] _8119;
    wire [7:0] _8121;
    wire _8118;
    wire [7:0] _8122;
    wire _8117;
    wire [7:0] _8126;
    wire _8116;
    wire [7:0] _8130;
    wire [7:0] _8131;
    wire [3:0] _2989;
    wire [7:0] _2991;
    wire [5:0] _2985;
    wire [7:0] _2987;
    wire [6:0] _2981;
    wire [7:0] _2983;
    wire [7:0] _2978;
    wire [7:0] _2977;
    reg [7:0] _2980;
    wire _2970;
    wire [7:0] _2984;
    wire _2969;
    wire [7:0] _2988;
    wire _2968;
    wire [7:0] _2992;
    wire _2955;
    wire f_a_tx_en;
    wire [7:0] _2993;
    wire [7:0] _5248;
    wire [7:0] _8114;
    wire [7:0] _8110;
    wire [7:0] _8108;
    wire [7:0] _8107;
    wire [7:0] _8106;
    wire [7:0] _8105;
    reg [7:0] _8109;
    wire [7:0] _8111;
    wire [7:0] _8112;
    wire [1:0] _2998;
    wire [3:0] _2999;
    wire [7:0] _3000;
    wire [7:0] _3001;
    wire [1:0] _2995;
    wire [3:0] _2996;
    wire [7:0] _2997;
    wire [7:0] _3002;
    wire [7:0] _3003;
    wire [7:0] _2953;
    wire [7:0] _2951;
    wire [7:0] _2950;
    wire [7:0] _2949;
    wire [7:0] _2948;
    reg [7:0] _2952;
    wire [7:0] _2954;
    wire [7:0] f_a_mask;
    wire [7:0] _8103;
    wire [7:0] _8104;
    wire [7:0] _8113;
    wire [7:0] _8115;
    wire [7:0] _8132;
    wire _5307;
    reg [7:0] _5308;
    wire [7:0] _217;
    wire [7:0] _5309;
    wire [7:0] _218;
    wire _2945;
    wire f_drive;
    wire _5235;
    wire [7:0] _8133;
    wire _3376;
    reg _3379;
    wire _3380;
    wire _3370;
    reg _3373;
    wire _220;
    wire _222;
    wire _3367;
    wire _3368;
    wire [6:0] _3361;
    wire _3362;
    wire [6:0] _3359;
    wire _3360;
    wire _3363;
    wire _3358;
    wire _3364;
    wire [6:0] _3355;
    wire _3356;
    wire [6:0] _3353;
    wire _3354;
    wire _3357;
    wire _3365;
    wire [31:0] _224;
    wire [31:0] _8094;
    wire [31:0] _5421;
    wire [30:0] _5419;
    wire [31:0] _5420;
    wire [31:0] _5422;
    wire [30:0] _5416;
    wire [31:0] _5417;
    wire [30:0] _5409;
    wire [31:0] _5410;
    wire [31:0] _5412;
    wire [30:0] _5406;
    wire [31:0] _5407;
    wire [30:0] _5399;
    wire [31:0] _5400;
    wire [31:0] _5402;
    wire [30:0] _5396;
    wire [31:0] _5397;
    wire [30:0] _5389;
    wire [31:0] _5390;
    wire [31:0] _5392;
    wire [30:0] _5386;
    wire [31:0] _5387;
    wire [30:0] _5379;
    wire [31:0] _5380;
    wire [31:0] _5382;
    wire [30:0] _5376;
    wire [31:0] _5377;
    wire [30:0] _5369;
    wire [31:0] _5370;
    wire [31:0] _5372;
    wire [30:0] _5366;
    wire [31:0] _5367;
    wire [30:0] _5359;
    wire [31:0] _5360;
    wire [31:0] _5362;
    wire [30:0] _5356;
    wire [31:0] _5357;
    wire [30:0] _5349;
    wire [31:0] _5350;
    wire [31:0] _5352;
    wire [30:0] _5346;
    wire [31:0] _5347;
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
    wire [7:0] _5330;
    wire [7:0] _5329;
    wire [7:0] _5328;
    wire [7:0] _5327;
    wire [7:0] _5326;
    wire [7:0] _5325;
    wire [3:0] _5322;
    wire [3:0] _5324;
    reg [7:0] _5341;
    wire [31:0] _5342;
    wire _5319;
    wire _5320;
    wire [31:0] _5424;
    wire [31:0] _5317;
    wire [31:0] _5425;
    wire [31:0] _225;
    reg [31:0] _5315;
    wire [31:0] _5343;
    wire _5344;
    wire [31:0] _5353;
    wire _5354;
    wire [31:0] _5363;
    wire _5364;
    wire [31:0] _5373;
    wire _5374;
    wire [31:0] _5383;
    wire _5384;
    wire [31:0] _5393;
    wire _5394;
    wire [31:0] _5403;
    wire _5404;
    wire [31:0] _5413;
    wire _5414;
    wire [31:0] _5423;
    wire [31:0] _8095;
    wire f_sw_match;
    wire _8097;
    wire _8099;
    wire _8088;
    wire _8089;
    wire _8091;
    wire _8093;
    wire [12:0] _5428;
    wire [12:0] _5429;
    wire [12:0] _5427;
    wire [12:0] _5430;
    wire [12:0] _226;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8084;
    wire _228;
    wire _8078;
    wire _8079;
    wire _8080;
    wire _8081;
    wire _8086;
    wire _5311;
    wire _660;
    wire _655;
    wire _661;
    reg [1:0] _8074;
    wire [1:0] _8066;
    wire [1:0] _8062;
    wire _8053;
    wire [1:0] _8055;
    wire _8052;
    wire [1:0] _8057;
    wire _8051;
    wire [1:0] _8059;
    wire [1:0] _8060;
    wire [1:0] _8063;
    wire _8048;
    wire [1:0] _8050;
    wire _8046;
    wire [1:0] _8064;
    wire _8045;
    wire [1:0] _8067;
    wire _8041;
    wire _8039;
    wire _8042;
    wire _8043;
    wire [7:0] _1896;
    wire _1898;
    wire _1889;
    wire [15:0] _1884;
    wire _1885;
    wire _1886;
    wire _1883;
    wire _1887;
    wire _1890;
    wire _1882;
    wire _1891;
    wire _1879;
    wire _1875;
    wire _1876;
    wire _1873;
    wire _1877;
    wire _1880;
    wire _1871;
    wire [15:0] _1866;
    wire _1867;
    wire _1864;
    wire _1868;
    wire _1862;
    wire _1869;
    wire _1872;
    wire [1:0] _1861;
    reg _1892;
    wire _1860;
    wire _1893;
    wire _1853;
    wire _1852;
    wire _1854;
    wire _1855;
    wire _1856;
    wire [3:0] _1850;
    reg _1857;
    wire _1858;
    wire [15:0] _1845;
    wire _1847;
    wire [16:0] _1839;
    reg [16:0] _1840;
    wire [15:0] _1831;
    wire [15:0] _1830;
    wire _1828;
    wire _1829;
    wire [15:0] _1832;
    wire [16:0] _1833;
    wire [16:0] _1834;
    reg [16:0] _1837;
    wire [16:0] _1841;
    wire _1842;
    wire _1843;
    wire [15:0] _1823;
    wire _1825;
    reg [16:0] _1819;
    wire [13:0] _1811;
    wire [16:0] _1812;
    wire [15:0] _1808;
    wire [15:0] _1807;
    wire _1805;
    wire _1806;
    wire [15:0] _1809;
    wire [16:0] _1810;
    wire [16:0] _1813;
    reg [16:0] _1816;
    wire [16:0] _1820;
    wire [16:0] _1803;
    wire _1821;
    wire _1822;
    wire _1826;
    wire _1844;
    wire [1:0] _1741;
    reg [15:0] _1800;
    wire _1802;
    wire _1848;
    wire [7:0] _1794;
    wire _1796;
    wire _1797;
    wire _1793;
    wire _1798;
    wire [7:0] _1787;
    wire [7:0] _1785;
    wire [7:0] _1786;
    wire [7:0] _1788;
    wire _1790;
    wire _1791;
    wire _1799;
    wire _1849;
    wire _1859;
    wire _1894;
    wire _1895;
    wire _1899;
    wire f_fire3;
    wire [7:0] _1303;
    wire _1305;
    wire _1294;
    wire _1290;
    wire _1291;
    wire _1288;
    wire _1292;
    wire _1295;
    wire _1287;
    wire _1296;
    wire _1276;
    wire _1272;
    wire _1273;
    wire _1270;
    wire _1274;
    wire _1277;
    wire _1268;
    wire [15:0] _1263;
    wire _1264;
    wire _1254;
    wire _1265;
    wire _1252;
    wire _1266;
    wire _1269;
    wire [1:0] _1251;
    reg _1297;
    wire _1250;
    wire _1298;
    wire _1085;
    wire _1084;
    wire _1086;
    wire _1087;
    wire _1088;
    wire [3:0] _1082;
    reg _1245;
    wire _1246;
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
    wire [127:0] _8032;
    reg [127:0] _8033;
    reg [2:0] _8024;
    wire [2:0] _8015;
    wire [5:0] _5458;
    reg [5:0] _5459;
    wire [5:0] _230;
    wire [5:0] _232;
    wire [5:0] _5455;
    wire [5:0] _5452;
    reg [5:0] _5438;
    wire [5:0] _234;
    wire [5:0] _236;
    wire [5:0] _5431;
    wire [5:0] _5432;
    wire [5:0] _237;
    reg [5:0] _5435;
    wire [5:0] _5439;
    wire [5:0] _238;
    wire _5442;
    wire [5:0] _5443;
    wire [5:0] _5444;
    wire [5:0] _5453;
    wire _5440;
    wire [5:0] _5454;
    wire [5:0] _5456;
    wire [5:0] _239;
    reg [5:0] _3310;
    wire [5:0] _5460;
    wire [5:0] _240;
    wire [5:0] _5448;
    wire [5:0] _5447;
    wire [5:0] _5446;
    wire [5:0] _5445;
    reg [5:0] _5449;
    wire _5450;
    wire _5451;
    wire [2:0] _8011;
    wire _8006;
    wire [2:0] _8008;
    wire [7:0] _3963;
    wire _3965;
    wire _3966;
    wire _3961;
    wire _3962;
    wire f_unexp_now;
    reg _5475;
    wire _5464;
    wire _5465;
    wire _5467;
    wire _5468;
    wire _5463;
    wire _5461;
    wire _5469;
    wire _241;
    reg _5472;
    wire _5476;
    wire _242;
    wire _3959;
    reg [15:0] _8002;
    wire [15:0] _7993;
    wire _7989;
    wire [14:0] _7988;
    wire [15:0] _7990;
    wire [15:0] _7985;
    wire [15:0] _7986;
    wire _7982;
    wire _7983;
    wire _7984;
    wire [15:0] _7987;
    wire _7979;
    wire _7980;
    wire [15:0] _7991;
    wire [2:0] _7741;
    wire [2:0] _7739;
    wire [2:0] _7738;
    wire [2:0] _7737;
    wire [2:0] _7736;
    wire [7:0] _1671;
    wire _1673;
    wire _1664;
    wire _1660;
    wire _1661;
    wire _1658;
    wire _1662;
    wire _1665;
    wire _1657;
    wire _1666;
    wire _1654;
    wire _1650;
    wire _1651;
    wire _1648;
    wire _1652;
    wire _1655;
    wire _1646;
    wire [15:0] _1641;
    wire _1642;
    wire _1632;
    wire _1643;
    wire _1630;
    wire _1644;
    wire _1647;
    wire [1:0] _1629;
    reg _1667;
    wire _1628;
    wire _1668;
    wire _1621;
    wire _1620;
    wire _1622;
    wire _1623;
    wire _1624;
    wire [3:0] _1618;
    reg _1625;
    wire _1626;
    wire [15:0] _1613;
    wire _1615;
    reg [16:0] _1608;
    wire [15:0] _1599;
    wire [15:0] _1598;
    wire _1596;
    wire _1597;
    wire [15:0] _1600;
    wire [16:0] _1601;
    wire [16:0] _1602;
    reg [16:0] _1605;
    wire [16:0] _1609;
    wire _1610;
    wire _1611;
    wire [15:0] _1591;
    wire _1593;
    reg [16:0] _1587;
    wire [16:0] _1580;
    wire [15:0] _1532;
    wire [15:0] _1531;
    wire _1529;
    wire _1530;
    wire [15:0] _1533;
    wire [16:0] _1534;
    wire [16:0] _1581;
    reg [16:0] _1584;
    wire [16:0] _1588;
    wire [16:0] _1527;
    wire _1589;
    wire _1590;
    wire _1594;
    wire _1612;
    wire [1:0] _1523;
    reg [15:0] _1524;
    wire _1526;
    wire _1616;
    wire [7:0] _1517;
    wire _1519;
    wire _1520;
    wire _1516;
    wire _1521;
    wire [7:0] _1510;
    wire [7:0] _1508;
    wire [7:0] _1509;
    wire [7:0] _1511;
    wire _1513;
    wire _1514;
    wire _1522;
    wire _1617;
    wire _1627;
    wire _1669;
    wire _1670;
    wire _1674;
    wire f_fire2;
    wire [1:0] _1678;
    wire [1:0] f_policy;
    wire _1337;
    wire f_valid3;
    wire [7:0] _1327;
    wire f_valid2;
    wire [7:0] _1321;
    wire [7:0] _1315;
    wire [7:0] _1309;
    wire [7:0] _1310;
    wire [7:0] _1316;
    wire [7:0] _1322;
    wire [7:0] f_relevant;
    wire [7:0] _1329;
    wire _1331;
    wire _1332;
    wire f_amb_now;
    wire _1334;
    wire _1338;
    wire [7:0] _1301;
    reg [7:0] _5491;
    wire [7:0] _5481;
    wire [7:0] _5482;
    wire _5478;
    wire [7:0] _5480;
    wire _5477;
    wire [7:0] _5483;
    wire [7:0] _5485;
    wire [7:0] _243;
    reg [7:0] _5488;
    wire [7:0] _5492;
    wire [7:0] _244;
    wire [7:0] f_multi_eff;
    wire [7:0] _1503;
    wire _1505;
    wire _1496;
    wire _1492;
    wire _1493;
    wire _1490;
    wire _1494;
    wire _1497;
    wire [3:0] _1283;
    wire [3:0] _1282;
    wire [3:0] _1284;
    wire [15:0] _1278;
    wire _5497;
    wire _5496;
    wire _5498;
    wire _5495;
    wire _5499;
    wire _5494;
    wire _5500;
    wire [14:0] _5493;
    wire [15:0] _5501;
    wire [15:0] _245;
    reg [15:0] _1280;
    wire [3:0] _1281;
    wire [3:0] _1285;
    wire _1489;
    wire _1498;
    wire _1486;
    wire _1482;
    wire _1483;
    wire _1480;
    wire _1484;
    wire _1487;
    wire _1478;
    wire [15:0] _1473;
    wire _1474;
    wire _1464;
    wire _1475;
    wire _1462;
    wire _1476;
    wire _1479;
    wire [1:0] _1461;
    reg _1499;
    reg [1:0] _5504;
    wire [1:0] _246;
    wire _5509;
    wire [1:0] _248;
    wire [1:0] _250;
    wire [1:0] _5505;
    wire [1:0] _5506;
    wire [1:0] _251;
    reg [1:0] _5510;
    wire [1:0] _252;
    wire [1:0] _5511;
    wire [1:0] _253;
    wire _1249;
    wire _1460;
    wire _1500;
    wire [7:0] _255;
    wire [7:0] _1240;
    wire [7:0] _1241;
    wire _1243;
    wire _1235;
    wire _1236;
    wire _1237;
    wire _1238;
    wire _5515;
    wire _5513;
    wire _5516;
    wire _5518;
    wire _5520;
    wire _256;
    reg _1234;
    wire _1239;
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
    wire _5548;
    wire [7:0] _5830;
    wire [7:0] _5547;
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
    wire _5541;
    wire [15:0] _5544;
    wire _6003;
    wire [15:0] _6005;
    wire [15:0] _6001;
    wire [15:0] _6006;
    wire [15:0] _257;
    reg [15:0] _3421;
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
    wire _258;
    reg _5539;
    wire [15:0] _5545;
    reg [15:0] _6000;
    wire _6037;
    wire _6035;
    wire _6040;
    wire _5531;
    wire _5532;
    reg _5535;
    wire _5527;
    reg _5530;
    wire _5526;
    wire _5536;
    wire _6041;
    wire [1:0] _5522;
    wire _5524;
    wire _1226;
    wire _1227;
    wire _1228;
    wire _1229;
    wire _5521;
    wire _5525;
    wire _6043;
    wire _259;
    reg _1225;
    wire _1230;
    wire _1218;
    wire _1219;
    wire _1220;
    wire _1221;
    wire _6057;
    wire _6058;
    wire _6059;
    wire _6060;
    wire _6062;
    wire _6064;
    wire _260;
    reg _1217;
    wire _1222;
    wire [2:0] _262;
    wire [1:0] _1211;
    wire _1213;
    wire _1214;
    wire _1231;
    reg [7:0] _6073;
    wire [7:0] _6065;
    wire [7:0] _6067;
    wire [7:0] _263;
    reg [7:0] _6070;
    wire [7:0] _6074;
    wire [7:0] f_prev_rx;
    wire [7:0] _1205;
    wire [7:0] _1206;
    wire [7:0] _1207;
    wire _1209;
    wire _1200;
    wire _1201;
    wire _1202;
    wire _1203;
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
    wire _265;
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
    wire _266;
    reg g_resid_chk;
    wire _6122;
    wire _6124;
    wire _6126;
    wire _267;
    reg _1199;
    wire _1204;
    wire f_flag13;
    wire _1192;
    wire _1193;
    wire _1194;
    wire _1195;
    wire _1196;
    wire _1182;
    wire _1183;
    wire _1184;
    wire _1185;
    wire _6130;
    wire _6128;
    wire _6131;
    wire _6133;
    wire _6135;
    wire _268;
    reg _1181;
    wire _1186;
    wire _1174;
    wire _1175;
    wire _1176;
    wire _1177;
    wire _6149;
    wire _6150;
    wire _6151;
    wire _6152;
    wire _6154;
    wire _6156;
    wire _269;
    reg _1173;
    wire _1178;
    wire _1166;
    wire _1167;
    wire _1168;
    wire _1169;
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
    wire _270;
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
    wire _271;
    reg g_resid_chk_0;
    wire _6204;
    wire _6206;
    wire _6208;
    wire _272;
    reg _1165;
    wire _1170;
    wire _1158;
    wire _1159;
    wire _1160;
    wire _1161;
    wire _1162;
    wire [7:0] _274;
    wire [7:0] _1148;
    wire [7:0] _1149;
    wire [7:0] _276;
    wire [6:0] _1144;
    wire [7:0] _1145;
    wire _278;
    wire [7:0] _1146;
    wire [7:0] _1147;
    wire [7:0] _1150;
    wire f_match_a;
    wire _1140;
    wire _1138;
    wire _1136;
    wire _1134;
    wire _1132;
    wire _1130;
    wire _1128;
    reg [7:0] _6282;
    wire _6225;
    wire _6223;
    wire _6226;
    wire _6227;
    wire [7:0] _6274;
    wire [7:0] _6276;
    wire [7:0] _279;
    reg [7:0] _6279;
    wire [7:0] _6283;
    wire [7:0] _280;
    wire _1127;
    wire _1129;
    wire _1131;
    wire _1133;
    wire _1135;
    wire _1137;
    wire _1139;
    wire _1141;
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
    wire _281;
    reg _6288;
    wire _6292;
    wire _282;
    wire _1142;
    wire _1125;
    wire _1123;
    wire _1121;
    wire _1119;
    wire _1117;
    wire _1115;
    wire _1113;
    wire _1112;
    wire _1114;
    wire _1116;
    wire _1118;
    wire _1120;
    wire _1122;
    wire _1124;
    wire _1126;
    wire _284;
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
    wire _285;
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
    wire _286;
    wire _6325;
    wire _6323;
    wire _6326;
    wire [5:0] _6337;
    reg [5:0] _6340;
    wire [5:0] f_rx_rc;
    wire _4992;
    wire _5009;
    wire _289;
    wire _5010;
    wire _4995;
    wire _4993;
    wire _6347;
    wire _6343;
    wire _6341;
    wire _6342;
    wire _6344;
    wire _6348;
    wire f_rx_push;
    wire _4994;
    wire _4996;
    wire _6330;
    wire [5:0] _6336;
    wire [5:0] _6349;
    reg [5:0] _6352;
    wire [5:0] f_rx_used;
    wire _1106;
    wire _1111;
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
    wire [1:0] _2974;
    wire _2972;
    wire [1:0] _2975;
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
    wire _292;
    reg f_tb_ok;
    wire _5820;
    wire _5821;
    wire [1:0] _5822;
    wire [3:0] _5823;
    wire [7:0] _5824;
    wire _6366;
    wire _6368;
    wire _6370;
    wire _293;
    reg f_tb_infl;
    wire [7:0] _6371;
    wire [7:0] _294;
    reg [7:0] f_tb_q;
    wire [7:0] _5825;
    wire [7:0] _5816;
    wire [7:0] _5826;
    reg [7:0] _6394;
    wire [7:0] _6395;
    wire [7:0] _295;
    reg [7:0] _6398;
    wire [7:0] _6402;
    wire [7:0] f_tx_sr;
    wire _1091;
    reg [7:0] _6419;
    wire [7:0] _298;
    wire [7:0] _6413;
    wire [7:0] _300;
    wire _302;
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
    wire [7:0] _303;
    reg [7:0] _3424;
    wire [7:0] _6420;
    wire [7:0] _304;
    wire _1090;
    reg _7734;
    wire f_tx_head_mark;
    wire [8:0] _7725;
    wire _7726;
    wire _1103;
    wire [5:0] _7709;
    wire [5:0] _7707;
    wire [5:0] _7710;
    wire _3626;
    wire _5618;
    wire _5615;
    wire _306;
    wire _5616;
    wire _3619;
    wire _3618;
    wire _3620;
    wire _3621;
    wire _3622;
    wire _3614;
    wire _3613;
    wire _3615;
    wire _3616;
    wire _3617;
    wire _3623;
    wire _3610;
    wire _3611;
    wire _2502;
    wire [2:0] _2496;
    wire _2491;
    wire g_tx_bit;
    wire _2492;
    wire _2493;
    wire _2494;
    wire [2:0] _2497;
    wire _2499;
    wire _2500;
    wire _2462;
    wire _2461;
    wire _2463;
    wire _2501;
    wire _2503;
    reg _2506;
    wire _2448;
    wire _2449;
    wire _2439;
    wire [5:0] _2430;
    wire _2431;
    wire _2432;
    wire [9:0] _2426;
    wire _2428;
    wire _2429;
    wire _2433;
    wire _2410;
    wire _7696;
    wire _7697;
    wire _7698;
    wire [1:0] _7701;
    wire _7689;
    wire _7690;
    wire _7691;
    wire _7692;
    wire [1:0] _7694;
    wire [2:0] _7675;
    wire [2:0] _7672;
    wire _7668;
    wire _7666;
    wire _7667;
    wire _7669;
    wire [2:0] _7673;
    wire _7664;
    wire [2:0] _7676;
    wire _7677;
    wire [2:0] _7658;
    wire _7654;
    wire _7652;
    wire _7653;
    wire _7655;
    wire [2:0] _7659;
    wire _7650;
    wire [2:0] _7661;
    wire _7662;
    wire _7678;
    wire _7679;
    wire _7680;
    wire _7646;
    wire _7644;
    wire _7647;
    wire [15:0] _7639;
    wire _7640;
    wire _7637;
    wire _7641;
    wire _7635;
    wire _7633;
    wire _7634;
    wire _7636;
    wire _7642;
    wire _7648;
    wire _7681;
    wire [1:0] _7683;
    wire [1:0] _7685;
    wire [1:0] _7629;
    wire _7623;
    wire [1:0] _7625;
    wire [1:0] _7627;
    wire [1:0] _7630;
    wire _6451;
    wire _6452;
    wire _307;
    reg _6423;
    wire _6464;
    wire _6462;
    wire _6463;
    reg _6465;
    wire _6466;
    wire _6467;
    wire _6459;
    wire _6456;
    wire _6453;
    wire _6454;
    wire _6457;
    wire _6458;
    wire _6460;
    wire _6468;
    wire _6470;
    wire _6472;
    wire _6474;
    wire _6476;
    wire _308;
    reg f_lane0_out;
    wire _3491;
    wire _3492;
    wire _2359;
    wire _2356;
    wire [13:0] _2347;
    wire [15:0] _2348;
    wire [14:0] _2344;
    wire [15:0] _2345;
    wire [15:0] _2349;
    wire [14:0] _2341;
    wire [15:0] _2342;
    wire _2339;
    wire [15:0] _2350;
    reg [15:0] _2353;
    wire _2354;
    wire _2338;
    wire _2355;
    wire _2357;
    wire _2360;
    wire _7611;
    wire _7609;
    wire _7607;
    wire _7608;
    wire _7610;
    wire _7612;
    wire _7605;
    wire _7606;
    wire _7613;
    wire _7614;
    wire _3525;
    wire _3526;
    wire [2:0] _310;
    wire [2:0] _7596;
    wire [2:0] _7597;
    wire [2:0] _7592;
    wire _7588;
    wire _7586;
    wire _7587;
    wire _7589;
    wire [2:0] _7593;
    wire _7584;
    wire [2:0] _7598;
    wire [2:0] _7599;
    wire [2:0] _7578;
    wire [2:0] _7579;
    wire [2:0] _7574;
    wire _6479;
    wire _6477;
    wire _6478;
    wire _6480;
    wire _6482;
    wire _311;
    reg g_last;
    wire _3523;
    wire _3520;
    wire _3524;
    wire _6447;
    wire _6446;
    wire _6445;
    wire _6444;
    wire _6443;
    wire _6442;
    wire _6441;
    wire _6437;
    wire _6436;
    wire _6435;
    wire _6434;
    wire _6433;
    wire _6432;
    wire _6431;
    wire _6430;
    wire [7:0] _6438;
    wire [7:0] _6439;
    wire _6440;
    reg _6448;
    wire _313;
    wire [31:0] _315;
    wire [30:0] _6518;
    wire [31:0] _6520;
    wire _6511;
    wire _6512;
    wire [31:0] _6514;
    wire [30:0] _6508;
    wire [31:0] _6510;
    wire [31:0] _6515;
    wire [5:0] _6504;
    wire _6505;
    wire _6506;
    wire [9:0] _6499;
    wire _6501;
    wire _6502;
    wire _6498;
    wire _6503;
    wire _6507;
    wire [31:0] _6516;
    wire [31:0] _6517;
    wire [31:0] _6521;
    wire [31:0] _6522;
    wire [31:0] _6523;
    wire [31:0] _317;
    wire _6489;
    wire _6490;
    wire [31:0] _6492;
    wire [30:0] _6486;
    wire [31:0] _6488;
    wire [31:0] _6493;
    wire [30:0] _6483;
    wire [31:0] _6485;
    wire [31:0] _6494;
    wire [31:0] _6495;
    wire [31:0] _6496;
    wire [31:0] _6497;
    wire [31:0] _6524;
    wire [31:0] _6525;
    wire [31:0] _6527;
    wire [31:0] _318;
    reg [31:0] g_crc;
    wire _6169;
    wire _6170;
    wire _6449;
    wire _6450;
    wire _7570;
    wire _7568;
    wire _7569;
    wire _7571;
    wire [2:0] _7575;
    wire _7566;
    wire [2:0] _7580;
    wire [2:0] _7581;
    wire _2392;
    wire _2391;
    wire _2390;
    wire _2389;
    wire _2388;
    wire _2387;
    wire _2386;
    wire _5275;
    wire _5268;
    wire _6528;
    wire _5261;
    wire _5262;
    wire _5263;
    wire _6530;
    wire _319;
    reg g_ck_slot;
    wire _7227;
    wire _7228;
    wire _7229;
    wire [1:0] _7232;
    wire _7220;
    wire _7221;
    wire _7222;
    wire _7223;
    wire [1:0] _7225;
    wire [2:0] _7206;
    wire [2:0] _7203;
    wire _7199;
    wire _7197;
    wire _7198;
    wire _7200;
    wire [2:0] _7204;
    wire _7195;
    wire [2:0] _7207;
    wire _7208;
    wire [2:0] _7189;
    wire _7185;
    wire _7183;
    wire _7184;
    wire _7186;
    wire [2:0] _7190;
    wire _7181;
    wire [2:0] _7192;
    wire _7193;
    wire _7209;
    wire _7210;
    wire _7211;
    wire _7177;
    wire _7175;
    wire _7178;
    wire [15:0] _7170;
    wire _7171;
    wire _7168;
    wire _7172;
    wire _7166;
    wire _7164;
    wire _7165;
    wire _7167;
    wire _7173;
    wire _7179;
    wire _7212;
    wire [1:0] _7214;
    wire [1:0] _7216;
    wire [1:0] _7160;
    wire _7154;
    wire [1:0] _7156;
    wire [1:0] _7158;
    wire [1:0] _7161;
    wire _6561;
    wire _6562;
    wire _320;
    reg _6533;
    wire _6574;
    wire _6572;
    wire _6573;
    reg _6575;
    wire _6576;
    wire _6577;
    wire _6569;
    wire _6566;
    wire _6563;
    wire _6564;
    wire _6567;
    wire _6568;
    wire _6570;
    wire _6578;
    wire _6580;
    wire _6582;
    wire _6584;
    wire _6586;
    wire _321;
    reg f_lane1_out;
    wire _3563;
    wire _3564;
    wire _3557;
    wire _3558;
    wire _3554;
    wire _323;
    wire _3551;
    wire _3552;
    wire _3553;
    wire _3555;
    wire _3559;
    wire _3560;
    wire _3565;
    wire [1:0] _7163;
    wire _2682;
    wire _2679;
    wire [13:0] _2670;
    wire [15:0] _2671;
    wire [14:0] _2667;
    wire [15:0] _2668;
    wire [15:0] _2672;
    wire [14:0] _2664;
    wire [15:0] _2665;
    wire _2662;
    wire [15:0] _2673;
    reg [15:0] _2676;
    wire _2677;
    wire _2661;
    wire _2678;
    wire _2680;
    wire _2683;
    wire _7146;
    wire _7144;
    wire _7142;
    wire _7143;
    wire _7145;
    wire _7147;
    wire _7140;
    wire _7141;
    wire _7148;
    wire _7149;
    wire _3597;
    wire _3598;
    wire [2:0] _325;
    wire [2:0] _7131;
    wire [2:0] _7132;
    wire [2:0] _7127;
    wire _7123;
    wire _7121;
    wire _7122;
    wire _7124;
    wire [2:0] _7128;
    wire _7119;
    wire [2:0] _7133;
    wire [2:0] _7134;
    wire [2:0] _7113;
    wire [2:0] _7114;
    wire [2:0] _7109;
    wire _6589;
    wire _6587;
    wire _6588;
    wire _6590;
    wire _6592;
    wire _326;
    reg g_last_0;
    wire _3595;
    wire _3592;
    wire _3596;
    wire _6557;
    wire _6556;
    wire _6555;
    wire _6554;
    wire _6553;
    wire _6552;
    wire _6551;
    wire _6547;
    wire _6546;
    wire _6545;
    wire _6544;
    wire _6543;
    wire _6542;
    wire _6541;
    wire [7:0] _6596;
    wire [7:0] _327;
    reg [7:0] _6595;
    wire [7:0] _328;
    wire _5810;
    wire _5811;
    wire [8:0] _5808;
    reg [8:0] _5812;
    wire _5804;
    wire _5805;
    reg [8:0] _5806;
    wire _5798;
    wire _5799;
    reg [8:0] _5800;
    wire _5792;
    wire _5793;
    reg [8:0] _5794;
    wire _5786;
    wire _5787;
    reg [8:0] _5788;
    wire _5780;
    wire _5781;
    reg [8:0] _5782;
    wire _5774;
    wire _5775;
    reg [8:0] _5776;
    wire _5768;
    wire _5769;
    reg [8:0] _5770;
    wire _5762;
    wire _5763;
    reg [8:0] _5764;
    wire _5756;
    wire _5757;
    reg [8:0] _5758;
    wire _5750;
    wire _5751;
    reg [8:0] _5752;
    wire _5744;
    wire _5745;
    reg [8:0] _5746;
    wire _5738;
    wire _5739;
    reg [8:0] _5740;
    wire _5732;
    wire _5733;
    reg [8:0] _5734;
    wire _5726;
    wire _5727;
    reg [8:0] _5728;
    wire _5720;
    wire _5721;
    reg [8:0] _5722;
    wire _5714;
    wire _5715;
    reg [8:0] _5716;
    wire _5708;
    wire _5709;
    reg [8:0] _5710;
    wire _5702;
    wire _5703;
    reg [8:0] _5704;
    wire _5696;
    wire _5697;
    reg [8:0] _5698;
    wire _5690;
    wire _5691;
    reg [8:0] _5692;
    wire _5684;
    wire _5685;
    reg [8:0] _5686;
    wire _5678;
    wire _5679;
    reg [8:0] _5680;
    wire _5672;
    wire _5673;
    reg [8:0] _5674;
    wire _5666;
    wire _5667;
    reg [8:0] _5668;
    wire _5660;
    wire _5661;
    reg [8:0] _5662;
    wire _5654;
    wire _5655;
    reg [8:0] _5656;
    wire _5648;
    wire _5649;
    reg [8:0] _5650;
    wire _5642;
    wire _5643;
    reg [8:0] _5644;
    wire _5636;
    wire _5637;
    reg [8:0] _5638;
    wire _5630;
    wire _5631;
    reg [8:0] _5632;
    wire [4:0] _6598;
    wire [4:0] _6599;
    wire [4:0] _329;
    reg [4:0] _5622;
    wire _5624;
    wire _5625;
    wire [6:0] _6651;
    wire [7:0] _6652;
    wire [6:0] _6649;
    wire [7:0] _6650;
    wire _331;
    wire [7:0] _6653;
    wire [7:0] _6654;
    wire [7:0] _6655;
    wire [7:0] _6656;
    wire [7:0] _6657;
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
    wire [7:0] _3441;
    wire [7:0] _3440;
    wire [7:0] _3439;
    wire [7:0] _3438;
    wire [7:0] _3437;
    wire [7:0] _3436;
    wire [11:0] _2150;
    wire [11:0] _6600;
    wire [11:0] _6601;
    wire [11:0] _332;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2151;
    wire [11:0] _2144;
    wire [11:0] _6602;
    wire [11:0] _6603;
    wire [11:0] _333;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2145;
    wire [11:0] _6604;
    wire [11:0] _334;
    reg [11:0] f_tb_wa;
    wire [11:0] _2139;
    wire _2887;
    wire [11:0] _336;
    wire [12:0] _2880;
    wire _2881;
    wire _2882;
    wire _338;
    wire _6605;
    wire _339;
    reg _2915;
    wire _6606;
    wire _6607;
    wire _340;
    reg _3429;
    wire _2907;
    wire _2905;
    wire _2906;
    wire _2908;
    wire f_pkt_gh;
    wire _6610;
    wire _6612;
    wire _6614;
    wire _341;
    reg f_pkt_host_v;
    wire _6615;
    wire _342;
    wire _2883;
    wire _2884;
    wire _2885;
    wire _344;
    wire _2886;
    wire _2888;
    wire [11:0] _6616;
    wire [11:0] _345;
    reg [11:0] _2104;
    wire _2921;
    wire _2922;
    wire f_tb_rd;
    wire _6618;
    wire _6620;
    wire _6363;
    wire _6364;
    wire _6622;
    wire _6623;
    wire _346;
    reg f_tb_rv;
    wire _6635;
    wire _2870;
    wire _2871;
    wire _2867;
    wire _2868;
    wire _2869;
    wire _2872;
    wire f_tb_wr;
    wire _2866;
    wire _2874;
    wire [3:0] _2128;
    wire _2129;
    wire _2130;
    wire [3:0] _2125;
    wire _2126;
    wire _2127;
    wire [3:0] _2122;
    wire _2123;
    wire _2124;
    wire [3:0] _2119;
    wire _2120;
    wire _2121;
    wire [3:0] _2116;
    wire _2117;
    wire _2118;
    wire [3:0] _2113;
    wire _2114;
    wire _2115;
    wire [3:0] _2110;
    wire [3:0] _348;
    wire _2111;
    wire _2112;
    wire [10:0] _2132;
    wire [10:0] _2108;
    wire [2:0] _6626;
    wire [10:0] _6627;
    wire [10:0] _6624;
    wire [10:0] _6625;
    wire [10:0] _6628;
    wire [10:0] _6630;
    wire [1:0] _3146;
    wire _3148;
    wire f_tb_addr;
    wire [1:0] _3142;
    wire _3144;
    wire f_tb_home;
    wire _3150;
    wire _3151;
    wire _3152;
    wire _6353;
    wire [10:0] _6631;
    wire _3382;
    wire [10:0] _6633;
    wire [10:0] _349;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2133;
    wire [11:0] _2134;
    wire [7:0] _351;
    wire [11:0] _2106;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _2862;
    wire _2863;
    wire _2864;
    wire _353;
    wire _2860;
    wire _2855;
    wire _2856;
    wire _2857;
    wire _2858;
    wire _2859;
    wire _2861;
    wire _2865;
    wire f_tb_acc;
    wire _6637;
    wire _6639;
    wire _354;
    reg f_tb_wv;
    wire _2101;
    wire [11:0] _2140;
    wire [11:0] _2146;
    wire [11:0] _2152;
    wire [3:0] _6640;
    wire [3:0] _355;
    reg [3:0] _3435;
    reg [7:0] _3452;
    wire [7:0] _6644;
    wire [7:0] _356;
    reg [7:0] _6643;
    wire [7:0] _357;
    wire _6424;
    wire _6425;
    wire [7:0] _6426;
    wire [7:0] _6428;
    wire [7:0] _6429;
    wire [7:0] _6645;
    wire [7:0] _6646;
    wire [7:0] _6647;
    wire [7:0] _6648;
    wire [7:0] _6658;
    wire [7:0] _358;
    reg [7:0] g_byte;
    wire [7:0] _6666;
    wire [7:0] _6664;
    wire [7:0] _6667;
    wire [7:0] _359;
    reg [7:0] _6663;
    wire [7:0] _6772;
    wire [7:0] _6675;
    wire [7:0] _6673;
    wire [7:0] _6676;
    wire [7:0] _6677;
    wire [7:0] _360;
    reg [7:0] _6672;
    wire _5598;
    wire [7:0] _5600;
    wire _5596;
    wire [7:0] _5597;
    wire [7:0] _5601;
    wire [1:0] _5591;
    wire [7:0] _5593;
    wire [1:0] _5589;
    wire [7:0] _5590;
    wire [7:0] _5594;
    wire [2:0] _5584;
    wire [7:0] _5586;
    wire [2:0] _5582;
    wire [7:0] _5583;
    wire [7:0] _5587;
    wire [3:0] _5577;
    wire [7:0] _5579;
    wire [3:0] _5575;
    wire [7:0] _5576;
    wire [7:0] _5580;
    wire [4:0] _5570;
    wire [7:0] _5572;
    wire [4:0] _5568;
    wire [7:0] _5569;
    wire [7:0] _5573;
    wire [5:0] _5563;
    wire [7:0] _5565;
    wire [5:0] _5561;
    wire [7:0] _5562;
    wire [7:0] _5566;
    wire [6:0] _5556;
    wire [7:0] _5558;
    wire [6:0] _5554;
    wire [7:0] _5555;
    wire [7:0] _5559;
    reg _6692;
    wire _6681;
    wire _6683;
    wire _6679;
    wire _6685;
    wire _6686;
    wire _361;
    reg _6689;
    wire _6693;
    wire f_rx_msb;
    wire [7:0] _5552;
    wire [2:0] _5550;
    wire [2:0] _5551;
    reg [7:0] _5602;
    reg [7:0] _6721;
    wire [3:0] _6711;
    wire [3:0] _6710;
    wire [7:0] _6712;
    wire [1:0] _6708;
    wire [5:0] _6707;
    wire [7:0] _6709;
    wire _6705;
    wire [6:0] _6704;
    wire [7:0] _6706;
    reg [7:0] _6713;
    wire [3:0] _6701;
    wire [3:0] _6700;
    wire [7:0] _6702;
    wire [5:0] _6698;
    wire [1:0] _6697;
    wire [7:0] _6699;
    wire [6:0] _6695;
    reg [7:0] _6272;
    wire [3:0] _6255;
    wire [7:0] _6256;
    wire [5:0] _6251;
    wire [7:0] _6252;
    wire [6:0] _6247;
    wire [7:0] _6248;
    wire _364;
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
    wire _6694;
    wire [7:0] _6696;
    reg [7:0] _6703;
    reg [7:0] _6714;
    wire [7:0] _6715;
    wire [7:0] _365;
    reg [7:0] _6718;
    wire [7:0] _6722;
    wire [7:0] f_rx_sr;
    wire [7:0] _5603;
    reg [7:0] f_eng_d;
    wire _6674;
    wire _6762;
    wire _6668;
    wire _6669;
    wire _6760;
    reg [3:0] _6749;
    wire [3:0] _6738;
    wire [1:0] _6265;
    wire [4:0] _368;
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
    wire [39:0] _370;
    wire [4:0] _6229;
    reg [4:0] _6237;
    wire [1:0] _6258;
    wire _6260;
    wire _6261;
    wire [1:0] _6267;
    reg [4:0] _6735;
    wire [4:0] _6730;
    wire [4:0] _6736;
    wire _6737;
    wire [3:0] _6740;
    wire _6726;
    wire [3:0] _6728;
    wire _6724;
    wire [3:0] _6741;
    wire _6723;
    wire [3:0] _6742;
    wire [3:0] _6743;
    wire [3:0] _371;
    reg [3:0] _6746;
    wire [3:0] _6750;
    wire [3:0] f_rx_n;
    wire _3056;
    wire _3057;
    wire _3052;
    wire _3051;
    wire f_partial;
    wire _3054;
    wire _3058;
    wire _2852;
    wire _2844;
    wire _2845;
    wire _2853;
    wire f_tb_store;
    wire _3049;
    wire [1:0] f_a_rx_op;
    wire _3047;
    wire _3048;
    wire _3050;
    wire _3059;
    wire _3708;
    reg f_eng_push;
    wire _3717;
    wire _3714;
    wire _3715;
    wire _3713;
    wire _3716;
    wire _3718;
    wire _6763;
    wire _1107;
    wire _1108;
    wire _1109;
    wire _1110;
    reg _6757;
    wire _374;
    reg _6753;
    wire _375;
    wire _6754;
    wire _6758;
    wire _376;
    wire _6765;
    wire _377;
    reg f_eng_wait;
    wire [7:0] _6771;
    wire _6665;
    wire _6769;
    wire _3666;
    wire _3665;
    wire _3667;
    wire _3668;
    wire _3669;
    wire _3661;
    wire _3660;
    wire _3662;
    wire _3663;
    wire _3664;
    wire _3670;
    wire _3657;
    wire _3658;
    wire _3659;
    wire _3671;
    wire _6659;
    wire _6660;
    wire _6767;
    wire _6770;
    wire _378;
    reg _3656;
    wire _3674;
    wire _3673;
    wire _3675;
    wire [7:0] _6773;
    wire [7:0] _6774;
    wire [7:0] _379;
    wire [7:0] _380;
    wire [8:0] _5611;
    wire [7:0] _382;
    wire _384;
    wire [8:0] _5610;
    wire [8:0] _5612;
    reg [8:0] _5626;
    wire [4:0] _6779;
    wire _6776;
    wire _4181;
    wire _4182;
    wire _4183;
    wire _4184;
    wire _4174;
    wire _4175;
    wire _4176;
    wire _4177;
    wire _4185;
    wire _1095;
    wire _1100;
    wire _1101;
    wire _1102;
    wire _4158;
    wire _3020;
    wire _3018;
    wire _3021;
    wire _4157;
    wire _4159;
    wire _4160;
    wire _6775;
    wire _385;
    wire _6777;
    wire [4:0] _6780;
    wire [4:0] _386;
    reg [4:0] _5609;
    reg [8:0] _5813;
    wire [7:0] _5814;
    wire _6534;
    wire _6535;
    wire [7:0] _6536;
    wire [7:0] _6538;
    wire [6:0] _6787;
    wire [7:0] _6788;
    wire [6:0] _6785;
    wire [7:0] _6786;
    wire [7:0] _6789;
    wire [7:0] _6790;
    wire [7:0] _6791;
    wire [7:0] _6792;
    wire [7:0] _6793;
    wire [7:0] _6781;
    wire [7:0] _6782;
    wire [7:0] _6783;
    wire [7:0] _6784;
    wire [7:0] _6794;
    wire [7:0] _387;
    reg [7:0] g_byte_0;
    wire [7:0] _6539;
    wire _6540;
    wire [7:0] _6548;
    wire _389;
    wire [7:0] _6549;
    wire _6550;
    reg _6558;
    wire _391;
    wire [31:0] _393;
    wire [30:0] _6830;
    wire [31:0] _6832;
    wire _6823;
    wire _6824;
    wire [31:0] _6826;
    wire [30:0] _6820;
    wire [31:0] _6822;
    wire [31:0] _6827;
    wire [5:0] _6816;
    wire _6817;
    wire _6818;
    wire [9:0] _6811;
    wire _6813;
    wire _6814;
    wire _6810;
    wire _6815;
    wire _6819;
    wire [31:0] _6828;
    wire [31:0] _6829;
    wire [31:0] _6833;
    wire [31:0] _6834;
    wire [31:0] _6835;
    wire [31:0] _395;
    wire _6801;
    wire _6802;
    wire [31:0] _6804;
    wire [30:0] _6798;
    wire [31:0] _6800;
    wire [31:0] _6805;
    wire [30:0] _6795;
    wire [31:0] _6797;
    wire [31:0] _6806;
    wire [31:0] _6807;
    wire [31:0] _6808;
    wire [31:0] _6809;
    wire [31:0] _6836;
    wire [31:0] _6837;
    wire [31:0] _6839;
    wire [31:0] _396;
    reg [31:0] g_crc_0;
    wire _6087;
    wire _6088;
    wire _6559;
    wire _6560;
    wire _7105;
    wire _7103;
    wire _7104;
    wire _7106;
    wire [2:0] _7110;
    wire _7101;
    wire [2:0] _7115;
    wire [2:0] _7116;
    wire _2712;
    wire _2711;
    wire _2710;
    wire _2709;
    wire _2708;
    wire _2707;
    wire _2706;
    wire _2705;
    wire [2:0] _398;
    reg f_samp1;
    wire _2702;
    wire _2703;
    reg _2699;
    wire _2700;
    wire _2692;
    wire _2691;
    wire _2690;
    wire _2689;
    wire _2688;
    wire _2687;
    wire _2686;
    wire _2685;
    wire [2:0] _400;
    reg _2693;
    reg _2696;
    wire _2701;
    wire _402;
    wire _2704;
    wire _2714;
    wire _2796;
    wire _2793;
    wire _2792;
    wire _2794;
    wire _2797;
    wire _2798;
    wire _2791;
    wire _2799;
    wire _2800;
    wire _2789;
    wire _7098;
    wire _2084;
    wire _2085;
    wire [12:0] _2079;
    wire [11:0] _404;
    wire [12:0] _2078;
    wire [12:0] f_pkt_addr1;
    wire _2081;
    wire _2082;
    wire [11:0] _406;
    wire [11:0] _6857;
    wire [11:0] _6858;
    wire [11:0] _6855;
    wire _6853;
    wire [11:0] _6856;
    wire _2088;
    wire _2092;
    wire f_pkt_wr1;
    wire _6841;
    wire _6843;
    wire _6845;
    wire _407;
    reg f_pkt_wv1;
    wire _2830;
    wire _2832;
    wire _2828;
    wire _2822;
    wire [2:0] _2816;
    wire _2811;
    wire g_tx_bit_0;
    wire _2812;
    wire _2813;
    wire _2814;
    wire [2:0] _2817;
    wire _2819;
    wire _2820;
    wire _2782;
    wire _2781;
    wire _2783;
    wire _2821;
    wire _2823;
    reg _2826;
    wire _2768;
    wire _2769;
    wire _2759;
    wire g_rx_push;
    wire _2770;
    reg g_push_r;
    wire _2827;
    wire f_pkt_push1;
    wire _2833;
    wire f_pkt_acc1;
    wire [11:0] _6859;
    wire [11:0] _6861;
    wire [11:0] _408;
    reg [11:0] _2076;
    wire _2077;
    wire _2083;
    wire _2086;
    wire _2072;
    wire _2067;
    wire _2062;
    wire _6887;
    wire _6889;
    wire _409;
    reg _2056;
    wire _2052;
    wire _2053;
    wire _2057;
    wire _2063;
    wire _2068;
    wire _2073;
    wire f_pkt_tx_req1;
    wire _2093;
    wire _2049;
    wire _2050;
    wire _2051;
    wire f_pkt_g1;
    wire _6890;
    wire _6892;
    wire _6894;
    wire _410;
    reg _2071;
    wire _7091;
    wire _411;
    wire _3225;
    wire _3219;
    wire _3218;
    wire _3220;
    wire _3221;
    wire _3222;
    wire _3223;
    wire _3224;
    wire _3216;
    wire _3217;
    wire _3226;
    wire _4179;
    wire [2:0] _6902;
    wire [5:0] _2750;
    wire _2751;
    wire _2752;
    wire [9:0] _2746;
    wire _2748;
    wire _2749;
    wire _2753;
    wire _2754;
    wire [2:0] _6903;
    wire [2:0] _6904;
    wire [2:0] _6905;
    wire [2:0] _6906;
    wire [2:0] _6896;
    wire [2:0] _6897;
    wire [2:0] _6898;
    wire [2:0] _6899;
    wire [2:0] _6900;
    wire [2:0] _6907;
    wire [2:0] _6909;
    wire [2:0] _412;
    reg [2:0] g_bitpos;
    wire _3213;
    wire [7:0] _6925;
    wire [7:0] _6926;
    wire [7:0] _413;
    reg [7:0] g_lim;
    wire [15:0] _2742;
    wire [15:0] _415;
    wire [3:0] _6917;
    wire [3:0] _417;
    wire _6918;
    wire [3:0] _6919;
    wire [7:0] _6921;
    wire [5:0] _419;
    wire [7:0] _6915;
    wire [7:0] _6922;
    wire [15:0] _6923;
    wire _6924;
    wire _6947;
    wire [5:0] _421;
    wire [5:0] _6933;
    wire _6934;
    wire [9:0] _6929;
    wire _6931;
    wire _6927;
    wire _423;
    wire _6928;
    wire _6932;
    wire _6935;
    wire _6937;
    wire _6938;
    wire _6939;
    wire _6940;
    wire _6941;
    wire _6943;
    wire _6945;
    wire _424;
    reg g_len_cap;
    wire _6948;
    wire _6950;
    wire _425;
    reg g_len_known;
    wire [15:0] _2743;
    wire [15:0] _7080;
    wire _2730;
    wire _2726;
    wire _2731;
    wire _2745;
    wire [15:0] _7081;
    wire [15:0] _7082;
    wire [15:0] _7083;
    wire [15:0] _7074;
    wire [15:0] _7075;
    wire [15:0] _7076;
    wire [5:0] _427;
    wire [5:0] _7065;
    wire _6081;
    wire _429;
    wire _7049;
    wire [15:0] _431;
    wire [15:0] _433;
    wire _6952;
    wire _6953;
    wire _6954;
    wire _6956;
    wire _434;
    reg g_prev;
    wire _3589;
    wire _6958;
    wire _6959;
    wire _435;
    reg _3585;
    wire _3581;
    wire _2633;
    wire [17:0] _2628;
    wire [18:0] _2624;
    wire [18:0] _2622;
    reg [18:0] _2625;
    wire _2626;
    wire _2627;
    wire [18:0] _2629;
    wire [17:0] _2620;
    wire _2618;
    wire _2619;
    wire [18:0] _2621;
    wire _2630;
    wire [17:0] _2615;
    wire _2610;
    wire _2609;
    wire _2611;
    wire [16:0] _2605;
    wire _2598;
    wire [1:0] _2599;
    wire [3:0] _2600;
    wire [7:0] _2601;
    wire [15:0] _2602;
    wire [16:0] _2603;
    wire [16:0] _2596;
    wire [16:0] _2604;
    wire _2589;
    wire _7028;
    wire _7025;
    wire _7026;
    wire _7027;
    wire _2656;
    wire _2657;
    wire [15:0] _2595;
    wire [15:0] _7010;
    wire [15:0] _7011;
    wire [15:0] _7012;
    wire [15:0] _7014;
    wire [15:0] _7015;
    wire [15:0] _7017;
    wire _6993;
    wire [16:0] _6985;
    reg [16:0] _6988;
    wire [16:0] _6980;
    wire [16:0] _6979;
    wire [16:0] _6981;
    reg [16:0] _6984;
    wire [7:0] _437;
    wire [8:0] _6997;
    wire [7:0] _6999;
    wire [7:0] _7000;
    wire [7:0] _7001;
    wire [7:0] _7003;
    wire [7:0] _438;
    reg [7:0] _6968;
    wire [8:0] _6996;
    wire [8:0] _6998;
    wire _7004;
    wire _7005;
    wire _7006;
    wire _7008;
    wire _439;
    reg g_extra;
    wire [16:0] _6989;
    wire [16:0] _6975;
    wire _6990;
    wire _2659;
    wire _2660;
    wire _6973;
    wire _2653;
    wire _2652;
    wire _2654;
    wire _6972;
    wire _6974;
    wire _6991;
    wire _2553;
    wire _2554;
    wire _2555;
    wire _6994;
    wire _6970;
    wire _6969;
    wire _6971;
    wire _6995;
    wire [15:0] _7019;
    wire _6964;
    wire _6961;
    wire _6960;
    wire _6962;
    wire _6963;
    wire _6965;
    wire [15:0] _7020;
    wire [15:0] _7022;
    wire [15:0] _440;
    reg [15:0] g_ph;
    wire _2655;
    wire _2583;
    wire _2582;
    wire _2581;
    wire _2580;
    wire _2579;
    wire _2578;
    wire _2577;
    wire _2576;
    reg _2584;
    reg _2587;
    wire _2588;
    wire _2607;
    wire _2608;
    wire _2658;
    wire [17:0] _2649;
    wire _2647;
    wire _2648;
    wire [18:0] _2650;
    wire [17:0] _2645;
    wire [14:0] _2636;
    wire [15:0] _2637;
    reg [15:0] _2640;
    wire [18:0] _2642;
    wire _2643;
    wire _2644;
    wire [18:0] _2646;
    wire _2651;
    wire _7023;
    wire _7024;
    wire _7029;
    wire _7030;
    wire _7032;
    wire _441;
    reg g_hoff;
    wire _2590;
    wire [16:0] _2606;
    wire [18:0] _2612;
    wire _2613;
    wire _2614;
    wire [18:0] _2616;
    wire [17:0] _2571;
    wire [18:0] _2564;
    wire [15:0] _443;
    wire [14:0] _2560;
    wire [18:0] _2562;
    wire [18:0] _2565;
    reg [18:0] _2568;
    wire _2569;
    wire _2570;
    wire [18:0] _2572;
    wire _2617;
    wire _2631;
    wire _1191;
    wire _2557;
    wire _2556;
    wire _2558;
    wire _2632;
    wire _2634;
    wire _6957;
    wire _7034;
    wire _7036;
    wire _7038;
    wire _444;
    reg _3579;
    wire _3575;
    wire _3576;
    wire _3580;
    wire _3582;
    wire _3586;
    wire _3574;
    wire _3590;
    wire [15:0] _7039;
    wire [15:0] _7040;
    wire [15:0] _7041;
    wire [15:0] _7043;
    wire [15:0] _445;
    reg [15:0] g_sr;
    wire [14:0] _6049;
    wire [15:0] _6050;
    wire [15:0] _6051;
    wire [15:0] _6052;
    wire _6054;
    wire _447;
    wire _6044;
    wire _6045;
    wire _6055;
    wire _7045;
    wire _7046;
    wire _7047;
    wire _7048;
    wire _7050;
    wire _448;
    reg g_hunt;
    wire _6079;
    wire _6078;
    wire _6080;
    wire _6082;
    wire _6083;
    wire [5:0] _7066;
    wire _2725;
    wire [5:0] _7067;
    wire [5:0] _7068;
    wire [5:0] _7059;
    wire [5:0] _7060;
    wire [5:0] _7061;
    wire [5:0] _7062;
    wire [5:0] _7063;
    wire [5:0] _7069;
    wire [5:0] _7070;
    wire [5:0] _7072;
    wire [5:0] _449;
    reg [5:0] g_left;
    wire _2807;
    wire _2808;
    wire _2802;
    wire _2809;
    wire [15:0] _7077;
    wire [15:0] _7078;
    wire [15:0] _7084;
    wire [15:0] _7086;
    wire [15:0] _450;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3210;
    wire _3211;
    wire _3214;
    wire _4178;
    wire _4180;
    wire _7087;
    wire _7088;
    wire _7089;
    wire _7093;
    wire _6851;
    wire _6846;
    wire _6847;
    wire _6848;
    wire _6849;
    wire _6852;
    wire _7095;
    wire _6877;
    wire _6878;
    wire _6879;
    wire _6880;
    wire _6881;
    wire _6882;
    wire _6883;
    wire _6874;
    wire _6869;
    wire _6870;
    wire _6871;
    wire _6872;
    wire _6875;
    wire _6876;
    wire _6884;
    wire _6867;
    wire _6862;
    wire _6863;
    wire _6864;
    wire _6865;
    wire _6868;
    wire _6885;
    wire _7097;
    wire _451;
    reg _2066;
    wire _7099;
    wire _452;
    wire _2784;
    wire _454;
    wire _2785;
    wire _2059;
    wire _2786;
    wire _2787;
    wire _2788;
    wire _2790;
    wire _2801;
    wire [2:0] _7117;
    wire [2:0] _7135;
    wire [2:0] _7137;
    wire [2:0] _455;
    reg [2:0] g_run;
    wire _2723;
    wire [1:0] _457;
    wire _2718;
    wire _2719;
    wire _2724;
    wire _3599;
    wire _7150;
    wire _7139;
    wire _7151;
    wire _7153;
    wire _458;
    reg g_slip;
    wire [1:0] _460;
    wire _2545;
    wire _2542;
    reg _2539;
    wire _2532;
    wire _2531;
    wire _2530;
    wire _2529;
    wire _2528;
    wire _2527;
    wire _2526;
    wire _2525;
    wire [2:0] _462;
    reg _2533;
    reg _2536;
    wire _2540;
    wire _2541;
    wire _2543;
    wire _2546;
    wire _2547;
    wire _2551;
    wire _2552;
    wire _2684;
    wire _2523;
    wire _2524;
    wire _2715;
    wire _2522;
    wire _2716;
    wire [1:0] _7217;
    wire _2779;
    wire _2774;
    wire _2775;
    wire _2776;
    wire _2777;
    wire _2780;
    wire [1:0] _7219;
    wire _7056;
    wire _7051;
    wire _7052;
    wire _7053;
    wire _7054;
    wire _7057;
    wire [1:0] _7226;
    wire _2766;
    wire _2761;
    wire _2762;
    wire _2763;
    wire _2764;
    wire _2767;
    wire [1:0] _7233;
    wire _3543;
    wire _3544;
    wire _3545;
    wire _3546;
    wire _3547;
    wire _3548;
    wire _3549;
    wire _3540;
    wire _3535;
    wire _3536;
    wire _3537;
    wire _3538;
    wire _3541;
    wire _3542;
    wire _3550;
    wire [1:0] _7235;
    wire [1:0] _463;
    reg [1:0] g_mode;
    wire _2061;
    wire _465;
    wire _5266;
    wire _467;
    wire _5264;
    wire _5265;
    wire _5267;
    wire _5269;
    wire _5273;
    wire _5274;
    wire f_strobe1;
    wire _5297;
    wire _5290;
    wire _7236;
    wire _5283;
    wire _5284;
    wire _5285;
    wire _7238;
    wire _468;
    reg g_ck_slot_0;
    wire _5288;
    wire _470;
    wire _5286;
    wire _5287;
    wire _5289;
    wire _5291;
    wire _5295;
    wire _5296;
    wire f_strobe0;
    wire _7239;
    wire _471;
    wire [6:0] _7293;
    wire [7:0] _7294;
    wire _473;
    wire _475;
    wire _7287;
    wire _7282;
    wire _7283;
    wire _7284;
    wire _7285;
    wire _7288;
    wire _7289;
    wire _7290;
    wire _7278;
    wire _7273;
    wire _7274;
    wire _7275;
    wire _7276;
    wire _7279;
    wire _7280;
    wire _7281;
    wire _7291;
    wire _7264;
    wire _7265;
    wire _7266;
    wire _7267;
    wire _7268;
    wire _7269;
    wire _7270;
    wire _7261;
    wire _7256;
    wire _7257;
    wire _7258;
    wire _7259;
    wire _7262;
    wire _7263;
    wire _7271;
    wire _7248;
    wire _7249;
    wire _7250;
    wire _7251;
    wire _7252;
    wire _7253;
    wire _7254;
    wire _7245;
    wire _7240;
    wire _7241;
    wire _7242;
    wire _7243;
    wire _7246;
    wire _7247;
    wire _7255;
    wire _7272;
    wire _7292;
    wire _476;
    wire [7:0] _7296;
    wire [7:0] _477;
    reg [7:0] f_strobes;
    wire _2385;
    wire [2:0] _479;
    reg f_samp0;
    wire _2379;
    wire _2380;
    reg _2376;
    wire _2377;
    wire _2369;
    wire _2368;
    wire _2367;
    wire _2366;
    wire _2365;
    wire _2364;
    wire _2363;
    wire _2362;
    wire [2:0] _481;
    reg _2370;
    reg _2373;
    wire _2378;
    wire _483;
    wire _2381;
    wire _2394;
    wire _2476;
    wire _2473;
    wire _2472;
    wire _2474;
    wire _2477;
    wire _2478;
    wire _2471;
    wire _2479;
    wire _2480;
    wire _2469;
    wire _7563;
    wire [6:0] _2033;
    wire _7300;
    wire [6:0] _485;
    wire _7298;
    wire _7301;
    wire [6:0] _7303;
    wire [6:0] _7304;
    wire [6:0] _486;
    reg [6:0] _2035;
    wire [12:0] _2037;
    wire _2038;
    wire _2039;
    wire [12:0] _2028;
    wire [11:0] _488;
    wire [12:0] _2027;
    wire [12:0] f_pkt_addr0;
    wire _2030;
    wire _2031;
    wire [11:0] _490;
    wire [11:0] _7323;
    wire [11:0] _7320;
    wire _7318;
    wire [11:0] _7321;
    wire _2042;
    wire _2046;
    wire f_pkt_wr0;
    wire _7306;
    wire _7308;
    wire _492;
    wire f_spec_we;
    wire _7310;
    wire _493;
    reg f_pkt_wv0;
    wire _2510;
    wire _2512;
    wire _2508;
    wire f_pkt_push0;
    wire _2513;
    wire f_pkt_acc0;
    wire [11:0] _7324;
    wire [11:0] _7326;
    wire [11:0] _494;
    reg [11:0] _2025;
    wire _2026;
    wire _2032;
    wire _2040;
    wire _2021;
    wire _2016;
    wire _2011;
    wire _7352;
    wire _7354;
    wire _495;
    reg _2005;
    wire _2001;
    wire _2002;
    wire _2006;
    wire _2012;
    wire _2017;
    wire _2022;
    wire f_pkt_tx_req0;
    wire _2047;
    wire _1993;
    wire _497;
    wire _1992;
    wire f_store_we;
    wire _1996;
    wire f_fetch_rd;
    wire _1998;
    wire _1999;
    wire _2000;
    wire f_pkt_g0;
    wire _7355;
    wire _7357;
    wire _7359;
    wire _498;
    reg _2020;
    wire _7556;
    wire _499;
    wire _3177;
    wire _3171;
    wire _3170;
    wire _3172;
    wire _3173;
    wire _3174;
    wire _3175;
    wire _3176;
    wire _3168;
    wire _3169;
    wire _3178;
    wire _4172;
    wire [2:0] _7367;
    wire [2:0] _7368;
    wire [2:0] _7369;
    wire [2:0] _7370;
    wire [2:0] _7371;
    wire [2:0] _7361;
    wire [2:0] _7362;
    wire [2:0] _7363;
    wire [2:0] _7364;
    wire [2:0] _7365;
    wire [2:0] _7372;
    wire [2:0] _7374;
    wire [2:0] _500;
    reg [2:0] g_bitpos_0;
    wire _3165;
    wire [7:0] _7390;
    wire [7:0] _7391;
    wire [7:0] _501;
    reg [7:0] g_lim_0;
    wire [15:0] _2422;
    wire [15:0] _503;
    wire [3:0] _7382;
    wire [3:0] _505;
    wire _7383;
    wire [3:0] _7384;
    wire [7:0] _7386;
    wire [5:0] _507;
    wire [7:0] _7380;
    wire [7:0] _7387;
    wire [15:0] _7388;
    wire _7389;
    wire _7412;
    wire [5:0] _509;
    wire [5:0] _7398;
    wire _7399;
    wire [9:0] _7394;
    wire _7396;
    wire _7392;
    wire _511;
    wire _7393;
    wire _7397;
    wire _7400;
    wire _7402;
    wire _7403;
    wire _7404;
    wire _7405;
    wire _7406;
    wire _7408;
    wire _7410;
    wire _512;
    reg g_len_cap_0;
    wire _7413;
    wire _7415;
    wire _513;
    reg g_len_known_0;
    wire [15:0] _2423;
    wire [15:0] _7545;
    wire [15:0] _7546;
    wire [15:0] _7547;
    wire [15:0] _7548;
    wire [15:0] _7539;
    wire [15:0] _7540;
    wire [15:0] _7541;
    wire [5:0] _515;
    wire [5:0] _7530;
    wire _6163;
    wire _517;
    wire _7514;
    wire [15:0] _519;
    wire [15:0] _521;
    wire _7417;
    wire _7418;
    wire _7419;
    wire _7421;
    wire _522;
    reg g_prev_0;
    wire _3517;
    wire _7423;
    wire _7424;
    wire _523;
    reg _3513;
    wire _3509;
    wire _2310;
    wire [17:0] _2305;
    wire [18:0] _2299;
    reg [18:0] _2302;
    wire _2303;
    wire _2304;
    wire [18:0] _2306;
    wire [17:0] _2297;
    wire _2295;
    wire _2296;
    wire [18:0] _2298;
    wire _2307;
    wire [17:0] _2292;
    wire _2287;
    wire _2286;
    wire _2288;
    wire [16:0] _2282;
    wire _2275;
    wire [1:0] _2276;
    wire [3:0] _2277;
    wire [7:0] _2278;
    wire [15:0] _2279;
    wire [16:0] _2280;
    wire [16:0] _2273;
    wire [16:0] _2281;
    wire _2266;
    wire _7493;
    wire _7490;
    wire _7491;
    wire _7492;
    wire _2333;
    wire _2334;
    wire [15:0] _2272;
    wire [15:0] _7475;
    wire [15:0] _7476;
    wire [15:0] _7477;
    wire [15:0] _7479;
    wire [15:0] _7480;
    wire [15:0] _7482;
    wire _7458;
    wire [16:0] _7450;
    reg [16:0] _7453;
    wire [16:0] _7444;
    wire [16:0] _7446;
    reg [16:0] _7449;
    wire [7:0] _525;
    wire [8:0] _7462;
    wire [7:0] _7464;
    wire [7:0] _7465;
    wire [7:0] _7466;
    wire [7:0] _7468;
    wire [7:0] _526;
    reg [7:0] _7433;
    wire [8:0] _7461;
    wire [8:0] _7463;
    wire _7469;
    wire _7470;
    wire _7471;
    wire _7473;
    wire _527;
    reg g_extra_0;
    wire [16:0] _7454;
    wire [16:0] _7440;
    wire _7455;
    wire _2336;
    wire _2337;
    wire _7438;
    wire _2330;
    wire _2329;
    wire _2331;
    wire _7437;
    wire _7439;
    wire _7456;
    wire _2227;
    wire _2228;
    wire _2229;
    wire _7459;
    wire _7435;
    wire _7434;
    wire _7436;
    wire _7460;
    wire [15:0] _7484;
    wire _7429;
    wire _7426;
    wire _7425;
    wire _7427;
    wire _7428;
    wire _7430;
    wire [15:0] _7485;
    wire [15:0] _7487;
    wire [15:0] _528;
    reg [15:0] g_ph_0;
    wire _2332;
    wire _2260;
    wire _2259;
    wire _2258;
    wire _2257;
    wire _2256;
    wire _2255;
    wire _2254;
    wire [7:0] _530;
    reg [7:0] _2252;
    wire _2253;
    reg _2261;
    reg _2264;
    wire _2265;
    wire _2284;
    wire _2285;
    wire _2335;
    wire [17:0] _2326;
    wire _2324;
    wire _2325;
    wire [18:0] _2327;
    wire [17:0] _2322;
    wire [14:0] _2313;
    wire [15:0] _2314;
    reg [15:0] _2317;
    wire [18:0] _2319;
    wire _2320;
    wire _2321;
    wire [18:0] _2323;
    wire _2328;
    wire _7488;
    wire _7489;
    wire _7494;
    wire _7495;
    wire _7497;
    wire _531;
    reg g_hoff_0;
    wire _2267;
    wire [16:0] _2283;
    wire [18:0] _2289;
    wire _2290;
    wire _2291;
    wire [18:0] _2293;
    wire [17:0] _2245;
    wire [18:0] _2238;
    wire [15:0] _533;
    wire [14:0] _2234;
    wire [18:0] _2236;
    wire [18:0] _2239;
    reg [18:0] _2242;
    wire _2243;
    wire _2244;
    wire [18:0] _2246;
    wire _2294;
    wire _2308;
    wire _1157;
    wire _2231;
    wire _2230;
    wire _2232;
    wire _2309;
    wire _2311;
    wire _7422;
    wire _7499;
    wire _7501;
    wire _7503;
    wire _534;
    reg _3507;
    wire _3503;
    wire _3504;
    wire _3508;
    wire _3510;
    wire _3514;
    wire _3502;
    wire _3518;
    wire [15:0] _7504;
    wire [15:0] _7505;
    wire [15:0] _7506;
    wire [15:0] _7508;
    wire [15:0] _535;
    reg [15:0] g_sr_0;
    wire [14:0] _6141;
    wire [15:0] _6142;
    wire [15:0] _6143;
    wire [15:0] _6144;
    wire _6146;
    wire _537;
    wire _6136;
    wire _6137;
    wire _6147;
    wire _7510;
    wire _7511;
    wire _7512;
    wire _7513;
    wire _7515;
    wire _538;
    reg g_hunt_0;
    wire _6161;
    wire _6160;
    wire _6162;
    wire _6164;
    wire _6165;
    wire [5:0] _7531;
    wire _2405;
    wire [5:0] _7532;
    wire [5:0] _7533;
    wire [5:0] _7524;
    wire [5:0] _7525;
    wire [5:0] _7526;
    wire [5:0] _7527;
    wire [5:0] _7528;
    wire [5:0] _7534;
    wire [5:0] _7535;
    wire [5:0] _7537;
    wire [5:0] _539;
    reg [5:0] g_left_0;
    wire _2487;
    wire _2488;
    wire _2482;
    wire _2489;
    wire [15:0] _7542;
    wire [15:0] _7543;
    wire [15:0] _7549;
    wire [15:0] _7551;
    wire [15:0] _540;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3162;
    wire _3163;
    wire _3166;
    wire _4171;
    wire _4173;
    wire _7552;
    wire _7553;
    wire _7554;
    wire _7558;
    wire _7316;
    wire _7311;
    wire _7312;
    wire _7313;
    wire _7314;
    wire _7317;
    wire _7560;
    wire _7342;
    wire _7343;
    wire _7344;
    wire _7345;
    wire _7346;
    wire _7347;
    wire _7348;
    wire _7339;
    wire _7334;
    wire _7335;
    wire _7336;
    wire _7337;
    wire _7340;
    wire _7341;
    wire _7349;
    wire _7332;
    wire _7327;
    wire _7328;
    wire _7329;
    wire _7330;
    wire _7333;
    wire _7350;
    wire _7562;
    wire _541;
    reg _2015;
    wire _7564;
    wire _542;
    wire _2464;
    wire _544;
    wire _2465;
    wire _2008;
    wire _2466;
    wire _2467;
    wire _2468;
    wire _2470;
    wire _2481;
    wire [2:0] _7582;
    wire [2:0] _7600;
    wire [2:0] _7602;
    wire [2:0] _545;
    reg [2:0] g_run_0;
    wire _2403;
    wire [1:0] _547;
    wire _2398;
    wire _2399;
    wire _2404;
    wire _3527;
    wire _7615;
    wire _7604;
    wire _7616;
    wire _7618;
    wire _548;
    reg g_slip_0;
    wire _2219;
    wire _2216;
    reg _2213;
    wire _2206;
    wire _2205;
    wire _2204;
    wire _2203;
    wire _2202;
    wire _2201;
    wire _2200;
    wire _2199;
    wire [2:0] _550;
    reg _2207;
    reg _2210;
    wire _2214;
    wire _2215;
    wire _2217;
    wire _2220;
    wire _2221;
    wire _2225;
    wire _2226;
    wire _2361;
    wire _552;
    wire _2197;
    wire _2198;
    wire _2395;
    wire [1:0] _554;
    wire _3485;
    wire _3486;
    wire _556;
    wire _3482;
    wire _558;
    wire _560;
    wire _3479;
    wire _3480;
    wire _3481;
    wire _3483;
    wire _3487;
    wire _3488;
    wire _3493;
    wire [1:0] _7632;
    wire [1:0] _7686;
    wire _2459;
    wire _2454;
    wire _2455;
    wire _2456;
    wire _2457;
    wire _2460;
    wire [1:0] _7688;
    wire _7521;
    wire _7516;
    wire _7517;
    wire _7518;
    wire _7519;
    wire _7522;
    wire [1:0] _7695;
    wire _2446;
    wire _2441;
    wire _2442;
    wire _2443;
    wire _2444;
    wire _2447;
    wire [1:0] _7702;
    wire _3471;
    wire _3472;
    wire _3473;
    wire _3474;
    wire _3475;
    wire _562;
    wire _3476;
    wire _3477;
    wire [2:0] _2966;
    wire [2:0] _2965;
    wire [2:0] _2964;
    wire [2:0] _2963;
    reg [2:0] f_w_tx_pin;
    wire _7619;
    wire _7620;
    wire [2:0] _7622;
    wire [2:0] f_lane_cmd;
    wire _3459;
    wire [5:0] _565;
    wire _3454;
    wire _3455;
    wire _3456;
    wire _3457;
    wire _3460;
    wire _3466;
    wire _3478;
    wire [1:0] _7704;
    wire [1:0] _566;
    reg [1:0] g_mode_0;
    wire _2010;
    wire _2196;
    wire _2396;
    wire _2406;
    wire _2411;
    wire _2425;
    wire _2434;
    wire g_rx_push_0;
    wire _2450;
    reg g_push_r_0;
    wire _2507;
    wire _3612;
    wire _3624;
    wire _6345;
    wire _568;
    wire _6346;
    wire _569;
    wire _5617;
    wire _5619;
    wire _7705;
    wire [5:0] _7711;
    reg [5:0] _7714;
    wire [5:0] _570;
    wire f_tx_empty;
    wire _1104;
    wire _7722;
    wire _3036;
    wire _3034;
    wire _3037;
    wire [2:0] _2842;
    wire [2:0] _2841;
    wire [2:0] _2840;
    wire [2:0] _2839;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _3029;
    wire _3031;
    wire _2959;
    wire _2958;
    wire _2957;
    wire _2956;
    reg _2960;
    wire _3027;
    wire [1:0] _2849;
    wire [1:0] _2848;
    wire [1:0] _2847;
    wire [1:0] _2846;
    reg [1:0] f_w_rx_op;
    wire _3025;
    wire _572;
    wire _3023;
    wire _3026;
    wire _3028;
    wire _3032;
    wire f_tb_load;
    wire _7721;
    wire _7723;
    wire _7727;
    wire _7718;
    wire [1:0] _3015;
    wire [1:0] _3013;
    wire [1:0] _3012;
    wire [1:0] _3011;
    wire [1:0] _3010;
    reg [1:0] _3014;
    wire [1:0] f_a_tx_op;
    wire _7716;
    wire _7719;
    wire _7720;
    wire _7728;
    wire _573;
    reg _7731;
    wire _7735;
    wire f_tx_last;
    wire _1453;
    wire _1452;
    wire _1454;
    wire _1455;
    wire _1456;
    wire [3:0] _1450;
    reg _1457;
    wire _1458;
    wire [15:0] _1445;
    wire _1447;
    reg [16:0] _1440;
    wire [15:0] _1431;
    wire [15:0] _1430;
    wire _1428;
    wire _1429;
    wire [15:0] _1432;
    wire [16:0] _1433;
    wire [16:0] _1434;
    reg [16:0] _1437;
    wire [16:0] _1441;
    wire _1442;
    wire _1443;
    wire [15:0] _1423;
    wire _1425;
    reg [16:0] _1419;
    wire [16:0] _1412;
    wire [15:0] _1364;
    wire [15:0] _1363;
    wire _1361;
    wire _1362;
    wire [15:0] _1365;
    wire [16:0] _1366;
    wire [16:0] _1413;
    reg [16:0] _1416;
    wire [16:0] _1420;
    wire gnd;
    wire [16:0] _1359;
    wire _1421;
    wire _1422;
    wire _1426;
    wire _1444;
    reg [15:0] _7771;
    wire [15:0] _7762;
    wire _7755;
    wire [15:0] _7756;
    wire [15:0] _7752;
    wire _7748;
    wire _7749;
    wire _7750;
    wire [15:0] _7753;
    wire _7745;
    wire _7746;
    wire [15:0] _7757;
    wire _7743;
    wire _7744;
    wire [15:0] _7763;
    wire [15:0] _7765;
    wire [15:0] _575;
    reg [15:0] _7768;
    wire [15:0] _7772;
    wire [15:0] _576;
    reg [15:0] _7944;
    reg [2:0] _1732;
    wire _1718;
    wire [2:0] _1720;
    wire _1715;
    wire [2:0] _1717;
    wire _1721;
    wire [2:0] _1722;
    wire _1710;
    wire [2:0] _1712;
    wire _1707;
    wire [2:0] _1709;
    wire _1713;
    wire [2:0] _1714;
    wire _1723;
    wire [2:0] _1724;
    wire _1700;
    wire [2:0] _1702;
    wire _1697;
    wire [2:0] _1699;
    wire _1703;
    wire [2:0] _1704;
    wire _1692;
    wire [2:0] _1694;
    wire [7:0] _1687;
    wire [7:0] _1686;
    wire _1684;
    wire _1685;
    wire [7:0] _1688;
    wire _1689;
    wire [2:0] _1691;
    wire _1695;
    wire [2:0] _1696;
    wire _1705;
    wire [2:0] _1706;
    wire _1725;
    wire [2:0] _1726;
    reg [2:0] _1729;
    wire [2:0] f_adjage3;
    reg [2:0] _1639;
    wire _1571;
    wire [2:0] _1573;
    wire _1568;
    wire [2:0] _1570;
    wire _1574;
    wire [2:0] _1575;
    wire _1563;
    wire [2:0] _1565;
    wire _1560;
    wire [2:0] _1562;
    wire _1566;
    wire [2:0] _1567;
    wire _1576;
    wire [2:0] _1577;
    wire _1553;
    wire [2:0] _1555;
    wire _1550;
    wire [2:0] _1552;
    wire _1556;
    wire [2:0] _1557;
    wire _1545;
    wire [2:0] _1547;
    wire [7:0] _1540;
    reg [127:0] _7780;
    wire _7775;
    wire [127:0] _7776;
    wire _7773;
    wire [127:0] _7777;
    wire [127:0] _577;
    reg [127:0] _3327;
    wire [127:0] _7781;
    wire [127:0] _578;
    wire [7:0] _1539;
    wire _1537;
    wire _1538;
    wire [7:0] _1541;
    wire _1542;
    wire [2:0] _1544;
    wire _1548;
    wire [2:0] _1549;
    wire _1558;
    wire [2:0] _1559;
    wire _1578;
    wire [2:0] _1579;
    reg [2:0] _1636;
    wire [2:0] f_adjage2;
    reg [2:0] _1471;
    wire _1403;
    wire [2:0] _1405;
    wire _1400;
    wire [2:0] _1402;
    wire _1406;
    wire [2:0] _1407;
    wire _1395;
    wire [2:0] _1397;
    wire _1392;
    wire [2:0] _1394;
    wire _1398;
    wire [2:0] _1399;
    wire _1408;
    wire [2:0] _1409;
    wire _1385;
    wire [2:0] _1387;
    wire _1382;
    wire [2:0] _1384;
    wire _1388;
    wire [2:0] _1389;
    wire _1377;
    wire [2:0] _1379;
    wire [7:0] _1372;
    reg [127:0] _7789;
    wire _7784;
    wire [127:0] _7785;
    wire _7782;
    wire [127:0] _7786;
    wire [127:0] _579;
    reg [127:0] _3331;
    wire [127:0] _7790;
    wire [127:0] _580;
    wire [7:0] _1371;
    wire _1369;
    wire _1370;
    wire [7:0] _1373;
    wire _1374;
    wire [2:0] _1376;
    wire _1380;
    wire [2:0] _1381;
    wire _1390;
    wire [2:0] _1391;
    wire _1410;
    wire [2:0] _1411;
    reg [2:0] _1468;
    wire [2:0] f_adjage1;
    reg [2:0] _1261;
    wire [2:0] _1034;
    wire [2:0] _1031;
    wire [2:0] _1028;
    reg [2:0] _7801;
    wire _7792;
    wire [2:0] _7794;
    wire _7791;
    wire [2:0] _7795;
    wire [2:0] _581;
    reg [2:0] _7798;
    wire [2:0] _7802;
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
    reg [2:0] _7813;
    wire _7804;
    wire [2:0] _7806;
    wire _7803;
    wire [2:0] _7807;
    wire [2:0] _583;
    reg [2:0] _7810;
    wire [2:0] _7814;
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
    reg [2:0] _7825;
    wire _7816;
    wire [2:0] _7818;
    wire _7815;
    wire [2:0] _7819;
    wire [2:0] _585;
    reg [2:0] _7822;
    wire [2:0] _7826;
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
    reg [2:0] _7837;
    wire _7828;
    wire [2:0] _7830;
    wire _7827;
    wire [2:0] _7831;
    wire [2:0] _587;
    reg [2:0] _7834;
    wire [2:0] _7838;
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
    reg [2:0] _7849;
    wire _7840;
    wire [2:0] _7842;
    wire _7839;
    wire [2:0] _7843;
    wire [2:0] _589;
    reg [2:0] _7846;
    wire [2:0] _7850;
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
    reg [2:0] _7861;
    wire _7852;
    wire [2:0] _7854;
    wire _7851;
    wire [2:0] _7855;
    wire [2:0] _591;
    reg [2:0] _7858;
    wire [2:0] _7862;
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
    reg [2:0] _7873;
    wire _7864;
    wire [2:0] _7866;
    wire _7863;
    wire [2:0] _7867;
    wire [2:0] _593;
    reg [2:0] _7870;
    wire [2:0] _7874;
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
    reg [2:0] _7885;
    wire _7876;
    wire [2:0] _7878;
    wire _7875;
    wire [2:0] _7879;
    wire [2:0] _595;
    reg [2:0] _7882;
    wire [2:0] _7886;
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
    reg [127:0] _7894;
    reg [127:0] _759;
    wire [127:0] _598;
    wire [127:0] _760;
    wire _7889;
    wire [127:0] _7890;
    wire _7887;
    wire [127:0] _7891;
    wire [127:0] _599;
    reg [127:0] _3335;
    wire [127:0] _7895;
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
    reg [2:0] _1258;
    wire [2:0] f_adjage0;
    reg [2:0] _7759;
    wire [2:0] _7761;
    wire [15:0] _7935;
    wire _7931;
    wire [15:0] _7932;
    wire [15:0] _7928;
    wire _7924;
    wire _7925;
    wire [8:0] _805;
    wire _806;
    wire [5:0] _803;
    wire [5:0] _802;
    wire _804;
    reg [8:0] _7905;
    wire [8:0] _7896;
    wire [8:0] _7897;
    wire [8:0] _7899;
    wire [8:0] _601;
    reg [8:0] _7902;
    wire [8:0] _7906;
    wire [8:0] _602;
    wire [2:0] _799;
    wire _801;
    reg f_tick;
    wire _7926;
    wire [15:0] _7929;
    reg [2:0] _7917;
    wire [2:0] _7908;
    wire [2:0] _7909;
    wire [2:0] _7911;
    wire [2:0] _603;
    reg [2:0] _7914;
    wire [2:0] _7918;
    wire [2:0] f_ent_rst;
    wire _7921;
    wire [1:0] _781;
    wire _783;
    wire _784;
    wire _778;
    wire _606;
    wire _776;
    wire _779;
    wire f_pre_fix;
    wire _7922;
    wire [15:0] _7933;
    wire _7919;
    wire _7920;
    wire [15:0] _7936;
    wire [15:0] _7938;
    wire [15:0] _607;
    reg [15:0] _7941;
    wire [15:0] _7945;
    wire [15:0] _608;
    wire [1:0] _1355;
    reg [15:0] _1356;
    wire _1358;
    wire _1448;
    wire [1:0] _734;
    wire [3:0] _735;
    wire [7:0] _736;
    reg [7:0] _7961;
    wire [111:0] _1323;
    wire [7:0] f_chgmask3;
    wire [111:0] _1317;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7951;
    wire [7:0] _7952;
    wire [7:0] _7953;
    wire [7:0] f_watch;
    wire [7:0] _7948;
    wire [7:0] _7949;
    wire [7:0] _7954;
    wire _610;
    wire _7946;
    wire [7:0] _7955;
    reg [7:0] _7958;
    wire [7:0] _7962;
    wire [7:0] f_kept;
    wire [7:0] _737;
    reg [7:0] _730;
    reg [7:0] _678;
    wire [7:0] _731;
    wire [7:0] f_chg_now;
    reg [7:0] _7975;
    wire _7964;
    wire [7:0] _7966;
    wire _7963;
    wire [7:0] _7967;
    wire [7:0] _7969;
    wire [7:0] _612;
    reg [7:0] _7972;
    wire [7:0] _7976;
    wire [7:0] f_changed;
    wire [7:0] _733;
    wire [7:0] f_changed_all;
    wire [7:0] _1349;
    wire _1351;
    wire _1352;
    wire [7:0] f_chgmask1;
    wire _1348;
    wire _1353;
    wire [7:0] _1342;
    wire [7:0] _1340;
    wire [7:0] _615;
    reg [7:0] _672;
    reg [7:0] f_pins_s;
    wire [7:0] _1341;
    wire [7:0] _1343;
    wire _1345;
    wire [111:0] _1311;
    wire f_valid1;
    wire _1346;
    wire _1354;
    wire _1449;
    wire _1459;
    wire _1501;
    wire _1502;
    wire _1506;
    wire f_fire1;
    wire [1:0] _1680;
    wire [1:0] f_winner;
    reg [2:0] _7740;
    wire [2:0] f_a_rst;
    wire _7977;
    wire _2941;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _7978;
    wire [15:0] _7994;
    wire [15:0] _7996;
    wire [15:0] _616;
    reg [15:0] _7999;
    wire [15:0] _8003;
    wire [15:0] f_clk0;
    wire [1:0] _3955;
    reg [15:0] _3956;
    wire [15:0] _3954;
    wire _3957;
    wire [63:0] _780;
    wire _3952;
    wire _3950;
    wire _3951;
    wire _3953;
    wire _3958;
    wire _3960;
    wire _3968;
    wire f_viol_now;
    wire [2:0] _8009;
    wire [2:0] _8012;
    wire _8005;
    wire [2:0] _8013;
    wire _8004;
    wire [2:0] _8016;
    wire [2:0] _8018;
    wire [2:0] _618;
    reg [2:0] _8021;
    wire [2:0] _8025;
    wire [2:0] f_beat;
    wire _8028;
    wire [127:0] _8029;
    wire _8026;
    wire [127:0] _8030;
    wire [127:0] _620;
    reg [127:0] _3323;
    wire [127:0] _8034;
    wire [127:0] _621;
    wire [511:0] f_rec;
    wire [111:0] _716;
    wire f_valid0;
    wire _724;
    wire _744;
    wire _1081;
    wire _1247;
    wire _1299;
    wire _1300;
    wire _1306;
    wire f_fire0;
    wire _1783;
    wire _1784;
    wire _1901;
    wire _8035;
    wire f_in_eval;
    wire _8036;
    wire _8037;
    wire _8044;
    wire _622;
    reg _3469;
    wire _3470;
    wire _5233;
    reg _3463;
    wire _3464;
    wire _624;
    wire _3465;
    wire f_stop_me;
    wire [1:0] _8069;
    wire [1:0] _8071;
    wire [1:0] _625;
    reg [1:0] _658;
    wire [1:0] _8075;
    wire [1:0] _626;
    wire _654;
    wire _662;
    wire _628;
    wire _5310;
    wire _5312;
    wire _8077;
    wire _8087;
    wire _629;
    reg f_sweeping;
    wire _8100;
    wire _630;
    reg f_image_valid;
    wire _632;
    wire _3352;
    wire _3366;
    wire _3369;
    wire _3374;
    wire vdd;
    wire _634;
    wire _636;
    wire _8101;
    wire _8102;
    wire _637;
    reg _1098;
    wire f_slot;
    wire _3348;
    wire _3375;
    wire f_start_ok;
    wire [7:0] _8135;
    wire [7:0] _638;
    reg [7:0] _8138;
    wire [7:0] _639;
    wire _641;
    wire [1:0] _3779;
    wire [3:0] _3780;
    wire [7:0] _3781;
    wire [7:0] _643;
    wire [7:0] _3782;
    wire [7:0] _3783;
    wire [7:0] f_pout;
    wire _3787;
    wire [23:0] _645;
    wire [2:0] _3778;
    reg _3794;
    wire [7:0] _647;
    wire _3777;
    wire _3804;
    wire [7:0] _3889;
    wire [7:0] _8140;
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
    assign _1957 = { _701,
                     _678 };
    assign _1951 = _141[11:0];
    assign _1948 = _1941 < _1938;
    assign _1949 = f_s2_two & _1948;
    assign _1950 = _1949 ? _1938 : _1941;
    assign _1952 = _1950 < _1951;
    assign _1953 = _1952 ? _1951 : _1950;
    assign _1954 = _1934 ? _1950 : _1953;
    assign _1940 = 12'b000000000000;
    assign _1776 = 12'b111111111111;
    assign _1773 = _1771[11:0];
    assign _1770 = 13'b0000000000000;
    assign _1767 = 10'b0000000000;
    assign _1768 = { _1767,
                     _1764 };
    assign _1769 = _1760 - _1768;
    assign _1763 = 3'b000;
    assign _1738 = f_wt_d[2:0];
    assign _1739 = _712 ? _1738 : _1734;
    assign _2 = _1739;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1764 <= _1763;
        else
            _1764 <= _2;
    end
    assign _1765 = { _1767,
                     _1764 };
    assign _1748 = f_wt_d[16:4];
    assign _1746 = 13'b1111111111111;
    assign _1745 = _1743[12:0];
    assign _1740 = 16'b0001111111111111;
    assign _1744 = _1740 < _1743;
    assign _1747 = _1744 ? _1746 : _1745;
    assign _1749 = _712 ? _1748 : _1747;
    assign _3 = _1749;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1760 <= _1770;
        else
            _1760 <= _3;
    end
    assign _1766 = _1760 < _1765;
    assign _1771 = _1766 ? _1770 : _1769;
    assign _1757 = 13'b0111111111111;
    assign _1772 = _1757 < _1771;
    assign _1775 = _1772 ? _1776 : _1773;
    assign _1755 = 1'b0;
    assign _1752 = f_wt_d[3:3];
    assign _1750 = 16'b1111111111111111;
    assign _1751 = _1743 == _1750;
    assign _1753 = _712 ? _1752 : _1751;
    assign _4 = _1753;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1756 <= _1755;
        else
            _1756 <= _4;
    end
    assign _1777 = _1756 ? _1776 : _1775;
    assign _5 = _1777;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1941 <= _1940;
        else
            _1941 <= _5;
    end
    assign _1780 = _1743[11:0];
    assign _1778 = 16'b0000111111111111;
    assign _1779 = _1778 < _1743;
    assign _1782 = _1779 ? _1776 : _1780;
    assign _6 = _1782;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1938 <= _1940;
        else
            _1938 <= _6;
    end
    assign _1942 = _1938 < _1941;
    assign _1943 = f_s2_two & _1942;
    assign _1944 = _1943 ? _1938 : _1941;
    assign _1935 = _141[23:12];
    assign _1945 = _1935 < _1944;
    assign _1946 = _1945 ? _1935 : _1944;
    assign _1933 = 8'b00000000;
    assign _1934 = _1918 == _1933;
    assign _1947 = _1934 ? _1944 : _1946;
    assign _1931 = 8'b11111111;
    assign _1930 = _1928[7:0];
    assign _1925 = 2'b10;
    assign _1924 = 2'b01;
    assign _7 = _1911;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s2_two <= _1755;
        else
            f_s2_two <= _7;
    end
    assign _1926 = f_s2_two ? _1925 : _1924;
    assign _1920 = 7'b0000000;
    assign _1927 = { _1920,
                     _1926 };
    assign _1918 = _141[31:24];
    assign _1919 = { gnd,
                     _1918 };
    assign _1928 = _1919 + _1927;
    assign _1929 = _1928[8:8];
    assign _1932 = _1929 ? _1931 : _1930;
    assign _1955 = { _1932,
                     _1947,
                     _1954 };
    assign _9 = host_cov_wdata;
    assign _1956 = f_s2_v ? _1955 : _9;
    assign _1958 = f_tw_v ? _1957 : _1956;
    assign _1973 = f_s2_v | f_host_cov_we;
    assign _1974 = _1973 | f_tw_v;
    assign _1978 = ~ f_tw_v;
    assign _1971 = ~ f_sweeping;
    assign _1966 = ~ f_tw_v;
    assign _1964 = ~ f_wt_v;
    assign _1962 = ~ f_s1_v;
    assign _1960 = ~ f_s2_v;
    assign _1959 = _92 & _662;
    assign _1961 = _1959 & _1960;
    assign _1963 = _1961 & _1962;
    assign _1965 = _1963 & _1964;
    assign _1967 = _1965 & _1966;
    assign f_host_cov_we = _1967 & _1971;
    assign _1976 = ~ f_host_cov_we;
    assign _1975 = ~ f_s2_v;
    assign _1977 = _1975 & _1976;
    assign _1979 = _1977 & _1978;
    assign _13 = _1982;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1990 <= _1933;
        else
            _1990 <= _13;
    end
    assign _14 = f_s1_addr;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s2_addr <= _1933;
        else
            f_s2_addr <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1983 = f_s1_v ? f_s1_addr : _16;
    assign _1987 = f_s2_v ? f_s2_addr : _1983;
    assign _1991 = f_tw_v ? _1990 : _1987;
    assign _2191 = _2183 & _2181;
    assign _2190 = _2183 & _2179;
    assign _2189 = _2183 & _2177;
    assign _2188 = _2183 & _2175;
    assign _2187 = _2183 & _2172;
    assign _2186 = _2183 & _2169;
    assign _2185 = _2183 & _2165;
    assign _2183 = ~ _2156;
    assign _2184 = _2183 & _2161;
    assign _2181 = _2174 & _2171;
    assign _2182 = _2156 & _2181;
    assign _2179 = _2174 & _2168;
    assign _2180 = _2156 & _2179;
    assign _2177 = _2174 & _2164;
    assign _2178 = _2156 & _2177;
    assign _2174 = ~ _2157;
    assign _2175 = _2174 & _2160;
    assign _2176 = _2156 & _2175;
    assign _2171 = _2167 & _2163;
    assign _2172 = _2157 & _2171;
    assign _2173 = _2156 & _2172;
    assign _2167 = ~ _2158;
    assign _2168 = _2167 & _2159;
    assign _2169 = _2157 & _2168;
    assign _2170 = _2156 & _2169;
    assign _2163 = ~ _2159;
    assign _2164 = _2158 & _2163;
    assign _2165 = _2157 & _2164;
    assign _2166 = _2156 & _2165;
    assign _2159 = _2155[0:0];
    assign _2158 = _2155[1:1];
    assign _2160 = _2158 & _2159;
    assign _2157 = _2155[2:2];
    assign _2161 = _2157 & _2160;
    assign _2154 = _33[3:0];
    assign _2153 = _2152[3:0];
    assign _2155 = f_store_we ? _2154 : _2153;
    assign _2156 = _2155[3:3];
    assign _2162 = _2156 & _2161;
    assign _2192 = { _2162,
                     _2166,
                     _2170,
                     _2173,
                     _2176,
                     _2178,
                     _2180,
                     _2182,
                     _2184,
                     _2185,
                     _2186,
                     _2187,
                     _2188,
                     _2189,
                     _2190,
                     _2191 };
    assign _20 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte;
    assign _2518 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2518;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wd0 <= _1933;
        else
            f_pkt_wd0 <= _22;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2838 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2838;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wd1 <= _1933;
        else
            f_pkt_wd1 <= _24;
    end
    assign _2879 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _25 = _2879;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_w <= _1933;
        else
            f_tb_w <= _25;
    end
    assign _27 = host_pkt_wdata;
    assign _2892 = _2888 ? _27 : _2891;
    assign _28 = _2892;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2891 <= _1933;
        else
            _2891 <= _28;
    end
    assign _2893 = f_tb_wv ? f_tb_w : _2891;
    assign _2894 = f_pkt_g1 ? f_pkt_wd1 : _2893;
    assign _2895 = f_pkt_g0 ? f_pkt_wd0 : _2894;
    assign _2896 = f_store_we ? _20 : _2895;
    assign _2897 = { _2896,
                     _2896 };
    assign _2898 = { _2897,
                     _2897 };
    assign _2899 = { _2898,
                     _2898 };
    assign _2900 = { _2899,
                     _2899 };
    assign _2918 = f_store_we | _2917;
    assign _2916 = f_pkt_gh & _2915;
    assign _2902 = f_pkt_g1 & _2092;
    assign _2901 = f_pkt_g0 & _2046;
    assign _2903 = _2901 | _2902;
    assign _2904 = _2903 | f_tb_wr;
    assign _2917 = _2904 | _2916;
    assign _2926 = ~ _2917;
    assign _2920 = f_pkt_g0 | f_pkt_g1;
    assign _2924 = _2920 | f_tb_rd;
    assign _2925 = _2924 | f_pkt_gh;
    assign _2927 = _2925 & _2926;
    assign _2919 = f_fetch_rd | f_sweeping;
    assign _2928 = _2919 | _2927;
    assign _2937 = f_beat[1:0];
    assign _2938 = { _240,
                     _2937 };
    assign _2935 = f_sw_cnt[11:4];
    assign _33 = host_rec_waddr;
    assign _2930 = _33[11:4];
    assign _2929 = _2152[11:4];
    assign _2931 = f_store_we ? _2930 : _2929;
    assign _2936 = f_sweeping ? _2935 : _2931;
    assign _2939 = f_fetch_rd ? _2938 : _2936;
    assign _3263 = 4'b0000;
    assign _3293 = { f_slot,
                     _1763 };
    assign _3290 = 3'b001;
    assign _3291 = { f_slot,
                     _3290 };
    assign _3294 = _3009 ? _3293 : _3291;
    assign _3287 = 3'b010;
    assign _3288 = { f_slot,
                     _3287 };
    assign _3285 = 3'b011;
    assign _3286 = { f_slot,
                     _3285 };
    assign _3289 = _3065 ? _3288 : _3286;
    assign _3295 = _3043 ? _3294 : _3289;
    assign _3281 = 3'b100;
    assign _3282 = { f_slot,
                     _3281 };
    assign _3279 = 3'b101;
    assign _3280 = { f_slot,
                     _3279 };
    assign _3283 = _3141 ? _3282 : _3280;
    assign _3275 = _565[2:2];
    assign _3277 = { _3275,
                     _3290 };
    assign _3272 = _565[2:2];
    assign _3274 = { _3272,
                     _3287 };
    assign _3278 = _3190 ? _3277 : _3274;
    assign _3284 = _3161 ? _3283 : _3278;
    assign _3296 = _3112 ? _3295 : _3284;
    assign _3268 = _565[3:3];
    assign _3270 = { _3268,
                     _3290 };
    assign _3265 = _565[3:3];
    assign _3267 = { _3265,
                     _3287 };
    assign _3271 = _3238 ? _3270 : _3267;
    assign _3297 = _3209 ? _3296 : _3271;
    assign _3298 = _3261 ? _3297 : _3264;
    assign _3300 = _98 ? _3263 : _3298;
    assign _35 = _3300;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3264 <= _3263;
        else
            _3264 <= _35;
    end
    assign _3301 = 1'b1;
    assign _3260 = ~ _3259;
    assign _3248 = _565[3:3];
    assign _3247 = _565[0:0];
    assign _3249 = _3247 ^ _3248;
    assign _3250 = _641 & _3249;
    assign _3251 = ~ _3250;
    assign _3243 = _565[3:3];
    assign _3242 = _565[1:1];
    assign _3244 = _3242 ^ _3243;
    assign _3245 = _641 & _3244;
    assign _3246 = ~ _3245;
    assign _3252 = _568 ? _3251 : _3246;
    assign _3253 = ~ _3252;
    assign _3239 = _454 & _475;
    assign _3240 = ~ _3239;
    assign _3241 = _2827 & _3240;
    assign _3254 = _3241 & _3253;
    assign _3233 = _565[3:3];
    assign _3232 = _565[0:0];
    assign _3234 = _3232 ^ _3233;
    assign _3235 = _641 & _3234;
    assign _3236 = ~ _3235;
    assign _3237 = ~ _3236;
    assign _3228 = ~ _475;
    assign _3229 = _454 & _3228;
    assign _3230 = ~ _3229;
    assign _3231 = _3227 & _3230;
    assign _3238 = _3231 & _3237;
    assign _3255 = _3238 | _3254;
    assign _3200 = _565[2:2];
    assign _3199 = _565[0:0];
    assign _3201 = _3199 ^ _3200;
    assign _3202 = _641 & _3201;
    assign _3203 = ~ _3202;
    assign _3195 = _565[2:2];
    assign _3194 = _565[1:1];
    assign _3196 = _3194 ^ _3195;
    assign _3197 = _641 & _3196;
    assign _3198 = ~ _3197;
    assign _3204 = _568 ? _3203 : _3198;
    assign _3205 = ~ _3204;
    assign _3191 = _544 & _560;
    assign _3192 = ~ _3191;
    assign _3193 = _2507 & _3192;
    assign _3206 = _3193 & _3205;
    assign _3185 = _565[2:2];
    assign _3184 = _565[0:0];
    assign _3186 = _3184 ^ _3185;
    assign _3187 = _641 & _3186;
    assign _3188 = ~ _3187;
    assign _3189 = ~ _3188;
    assign _3180 = ~ _560;
    assign _3181 = _544 & _3180;
    assign _3182 = ~ _3181;
    assign _3183 = _3179 & _3182;
    assign _3190 = _3183 & _3189;
    assign _3207 = _3190 | _3206;
    assign _3156 = 2'b11;
    assign _3157 = _3014 == _3156;
    assign _3155 = f_tb_home | f_tb_addr;
    assign _3158 = _3155 & _3157;
    assign _3159 = ~ _3158;
    assign _3153 = ~ _2858;
    assign _3154 = _3152 & _3153;
    assign _3160 = _3154 & _3159;
    assign _3135 = _565[3:3];
    assign _3136 = _3135 ^ f_slot;
    assign _3137 = _641 & _3136;
    assign _3138 = ~ _3137;
    assign _3139 = ~ _3138;
    assign _3132 = 3'b111;
    assign _3133 = f_lane_cmd == _3132;
    assign _3134 = _1901 & _3133;
    assign _3140 = _3134 & _3139;
    assign _3125 = _565[3:3];
    assign _3126 = _3125 ^ f_slot;
    assign _3127 = _641 & _3126;
    assign _3128 = ~ _3127;
    assign _3129 = ~ _3128;
    assign _3122 = 3'b110;
    assign _3123 = f_lane_cmd == _3122;
    assign _3124 = _1901 & _3123;
    assign _3130 = _3124 & _3129;
    assign _3116 = _565[3:3];
    assign _3117 = _3116 ^ f_slot;
    assign _3118 = _641 & _3117;
    assign _3119 = ~ _3118;
    assign _3120 = ~ _3119;
    assign _3114 = f_lane_cmd == _3279;
    assign _3115 = _1901 & _3114;
    assign _3121 = _3115 & _3120;
    assign _3131 = _3121 | _3130;
    assign _3141 = _3131 | _3140;
    assign _3161 = _3141 | _3160;
    assign _3208 = _3161 | _3207;
    assign _3103 = _565[2:2];
    assign _3104 = _3103 ^ f_slot;
    assign _3105 = _641 & _3104;
    assign _3106 = ~ _3105;
    assign _3107 = ~ _3106;
    assign _3101 = f_lane_cmd == _3285;
    assign _3102 = _1901 & _3101;
    assign _3108 = _3102 & _3107;
    assign _3093 = _565[2:2];
    assign _3094 = _3093 ^ f_slot;
    assign _3095 = _641 & _3094;
    assign _3096 = ~ _3095;
    assign _3097 = ~ _3096;
    assign _3091 = f_lane_cmd == _3287;
    assign _3092 = _1901 & _3091;
    assign _3098 = _3092 & _3097;
    assign _3084 = _565[2:2];
    assign _3085 = _3084 ^ f_slot;
    assign _3086 = _641 & _3085;
    assign _3087 = ~ _3086;
    assign _3088 = ~ _3087;
    assign _3082 = f_lane_cmd == _3290;
    assign _3083 = _1901 & _3082;
    assign _3089 = _3083 & _3088;
    assign _3099 = _3089 | _3098;
    assign _3109 = _3099 | _3108;
    assign _3075 = _565[2:2];
    assign _3076 = _3075 ^ f_slot;
    assign _3077 = _641 & _3076;
    assign _3078 = ~ _3077;
    assign _3079 = ~ _3078;
    assign _3069 = _565[3:3];
    assign _3070 = _3069 ^ f_slot;
    assign _3071 = _641 & _3070;
    assign _3072 = ~ _3071;
    assign _3073 = ~ _3072;
    assign _3067 = f_lane_cmd == _3281;
    assign _3068 = _1901 & _3067;
    assign _3074 = _3068 & _3073;
    assign _3080 = _3074 & _3079;
    assign _3110 = _3080 | _3109;
    assign _3063 = _253 == _1924;
    assign _3064 = ~ _3063;
    assign _3060 = ~ _1110;
    assign _3061 = _3059 & _3060;
    assign _3065 = _3061 & _3064;
    assign _3111 = _3065 | _3110;
    assign _3041 = ~ _1102;
    assign _3039 = ~ f_tb_load;
    assign _3022 = f_act_en & _3021;
    assign _3040 = _3022 & _3039;
    assign _3042 = _3040 & _3041;
    assign _3004 = ~ _3003;
    assign _2994 = _2954 | _2993;
    assign _3005 = _2994 & _3004;
    assign _3007 = _3005 == _1933;
    assign _3008 = ~ _3007;
    assign _2947 = f_act_en & f_drive;
    assign _3009 = _2947 & _3008;
    assign _3043 = _3009 | _3042;
    assign _3112 = _3043 | _3111;
    assign _3209 = _3112 | _3208;
    assign _3256 = _3209 | _3255;
    assign _3261 = _3256 & _3260;
    assign _3302 = _3261 ? _3301 : _3259;
    assign _3304 = _98 ? _1755 : _3302;
    assign _37 = _3304;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3259 <= _1755;
        else
            _3259 <= _37;
    end
    assign _3311 = f_slot ? _240 : _3310;
    assign _3305 = { _641,
                     _641 };
    assign _3306 = { _3305,
                     _3305 };
    assign _3307 = { _3306,
                     _3305 };
    assign _3312 = _3307 & _3311;
    assign _3313 = f_slot ? _626 : _658;
    assign _3315 = _3313 == _1924;
    assign _3316 = _641 & _3315;
    assign _3336 = f_slot ? _600 : _3335;
    assign _3332 = f_slot ? _580 : _3331;
    assign _3328 = f_slot ? _578 : _3327;
    assign _3324 = f_slot ? _621 : _3323;
    assign _3337 = { _3324,
                     _3328,
                     _3332,
                     _3336 };
    assign _3338 = _3337[63:0];
    assign _3339 = _3338[60:60];
    assign _3317 = f_slot ? _626 : _658;
    assign _3319 = _3317 == _1925;
    assign _3320 = _641 & _3319;
    assign _3340 = _3320 & _3339;
    assign _3341 = _641 & _129;
    assign _3343 = 2'b00;
    assign _3342 = f_slot ? _626 : _658;
    assign _3344 = _3342 == _3343;
    assign _3345 = ~ _3344;
    assign _3346 = _641 & _3345;
    assign _3347 = ~ _662;
    assign _3392 = 4'b0001;
    assign _3393 = _3387 + _3392;
    assign _3388 = 4'b1111;
    assign _3389 = _3387 == _3388;
    assign _3390 = ~ _3389;
    assign _3391 = f_tb_lost & _3390;
    assign _3394 = _3391 ? _3393 : _3387;
    assign _3396 = _3382 ? _3263 : _3394;
    assign _45 = _3396;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3387 <= _3263;
        else
            _3387 <= _45;
    end
    assign _3383 = ~ f_tb_acc;
    assign f_tb_lost = _2861 & _3383;
    assign _3401 = ~ f_tb_ok;
    assign _3397 = f_tb_load & _2858;
    assign _3402 = _3397 & _3401;
    assign _3403 = _3402 | f_tb_lost;
    assign _3408 = _3403 ? _3301 : _3406;
    assign _3410 = _3382 ? _1755 : _3408;
    assign _47 = _3410;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3406 <= _1755;
        else
            _3406 <= _47;
    end
    assign _3415 = tr_full ? _3301 : _3413;
    assign _3416 = _698 ? _3415 : _3413;
    assign _3418 = _3375 ? _1755 : _3416;
    assign _49 = _3418;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3413 <= _1755;
        else
            _3413 <= _49;
    end
    assign _3425 = f_slot ? _3424 : _304;
    assign _3426 = { _2076,
                     _2025 };
    assign _3453 = _3429 ? _3452 : _3432;
    assign _57 = _3453;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3432 <= _1933;
        else
            _3432 <= _57;
    end
    assign _3529 = _3527 ? _3290 : _3500;
    assign _3499 = f_lane0_out ? _3281 : _3287;
    assign _3500 = _3493 ? _3499 : _3496;
    assign _3530 = _2396 ? _3529 : _3500;
    assign _3532 = _2447 ? _1763 : _3530;
    assign _3534 = _3478 ? _1763 : _3532;
    assign _60 = _3534;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3496 <= _1763;
        else
            _3496 <= _60;
    end
    assign _3608 = { _1157,
                     _1165,
                     _1173,
                     _1181,
                     gnd,
                     _3496 };
    assign _3601 = _3599 ? _3290 : _3572;
    assign _3571 = f_lane1_out ? _3281 : _3287;
    assign _3572 = _3565 ? _3571 : _3568;
    assign _3602 = _2716 ? _3601 : _3572;
    assign _3604 = _2767 ? _1763 : _3602;
    assign _3606 = _3550 ? _1763 : _3604;
    assign _61 = _3606;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3568 <= _1763;
        else
            _3568 <= _61;
    end
    assign _3607 = { _1191,
                     _1199,
                     _1217,
                     _1234,
                     gnd,
                     _3568 };
    assign _3609 = { _3607,
                     _3608 };
    assign _3649 = 8'b00000001;
    assign _3650 = _3644 + _3649;
    assign _3646 = _3644 == _1931;
    assign _3647 = ~ _3646;
    assign _3638 = ~ g_rx_push_0;
    assign _3635 = _2497 == _1763;
    assign _3636 = ~ _3635;
    assign _3632 = _2010 | _1157;
    assign _3629 = ~ _2460;
    assign _3630 = _3478 & _3629;
    assign _3631 = _3630 & _560;
    assign _3633 = _3631 & _3632;
    assign _3637 = _3633 & _3636;
    assign _3639 = _3637 & _3638;
    assign _3628 = _3624 & _3627;
    assign _3640 = _3628 | _3639;
    assign _3641 = _3640 | _121;
    assign _3648 = _3641 & _3647;
    assign _3651 = _3648 ? _3650 : _3644;
    assign _3653 = _68 ? _1933 : _3651;
    assign _63 = _3653;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3644 <= _1933;
        else
            _3644 <= _63;
    end
    assign _3701 = _3695 + _3649;
    assign _3697 = _3695 == _1931;
    assign _3698 = ~ _3697;
    assign _3689 = ~ g_rx_push;
    assign _3686 = _2817 == _1763;
    assign _3687 = ~ _3686;
    assign _3683 = _2061 | _1191;
    assign _3680 = ~ _2780;
    assign _3681 = _3550 & _3680;
    assign _3682 = _3681 & _475;
    assign _3684 = _3682 & _3683;
    assign _3688 = _3684 & _3687;
    assign _3690 = _3688 & _3689;
    assign _3627 = _568 ? _3626 : _1106;
    assign _3678 = _3675 & _3627;
    assign _3679 = _3677 | _3678;
    assign _3691 = _3679 | _3690;
    assign _3692 = _3691 | _120;
    assign _3699 = _3692 & _3698;
    assign _3702 = _3699 ? _3701 : _3695;
    assign _3704 = _68 ? _1933 : _3702;
    assign _64 = _3704;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3695 <= _1933;
        else
            _3695 <= _64;
    end
    assign _3731 = _3725 + _3649;
    assign _3727 = _3725 == _1931;
    assign _3728 = ~ _3727;
    assign _3721 = _3718 & _1106;
    assign _3722 = _3720 | _3721;
    assign _3729 = _3722 & _3728;
    assign _3732 = _3729 ? _3731 : _3725;
    assign _3734 = _68 ? _1933 : _3732;
    assign _65 = _3734;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3725 <= _1933;
        else
            _3725 <= _65;
    end
    assign _3746 = _3740 + _3649;
    assign _3742 = _3740 == _1931;
    assign _3743 = ~ _3742;
    assign _3744 = _3737 & _3743;
    assign _3747 = _3744 ? _3746 : _3740;
    assign _3749 = _68 ? _1933 : _3747;
    assign _66 = _3749;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3740 <= _1933;
        else
            _3740 <= _66;
    end
    assign _3772 = _3766 + _3649;
    assign _3768 = _3766 == _1931;
    assign _3769 = ~ _3768;
    assign _3763 = f_cov_drop | _3762;
    assign _3770 = _3763 & _3769;
    assign _3773 = _3770 ? _3772 : _3766;
    assign _68 = host_drop_clear;
    assign _3775 = _68 ? _1933 : _3773;
    assign _69 = _3775;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3766 <= _1933;
        else
            _3766 <= _69;
    end
    assign _3776 = { _3766,
                     _3740,
                     _3725,
                     _3695,
                     _3644 };
    assign _3936 = _201 == _1933;
    assign _3937 = ~ _3936;
    assign _3934 = _253 == _1924;
    assign _3938 = _3934 & _3937;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3928 <= _1933;
        else
            _3928 <= _206;
    end
    assign _3919 = _206 & _71;
    assign _3920 = ~ _3919;
    assign _3921 = f_poe & _3920;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3924 <= _1933;
        else
            _3924 <= _3921;
    end
    assign _3906 = ~ _206;
    assign _71 = _3889;
    assign _3907 = _71 & _3906;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3910 <= _1933;
        else
            _3910 <= _3907;
    end
    assign _3925 = _3910 & _3924;
    assign _3929 = _3925 & _3928;
    assign _3931 = _3929 == _1933;
    assign _3932 = ~ _3931;
    assign _3903 = _3281 < f_beat;
    assign _3904 = f_in_fetch & _3903;
    assign _3901 = _626 == _3156;
    assign _3905 = _3901 | _3904;
    assign _3897 = f_rx_used < f_rx_rc;
    assign _3895 = 6'b100000;
    assign _3896 = _3895 < f_rx_used;
    assign _3898 = _3896 | _3897;
    assign _3894 = _3895 < _570;
    assign _3899 = _3894 | _3898;
    assign f_trip_now = { _3899,
                          _3905,
                          _3932,
                          _3938 };
    assign _3940 = trip_r | f_trip_now;
    assign _3942 = _98 ? _3263 : _3940;
    assign _72 = _3942;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            trip_r <= _3263;
        else
            trip_r <= _72;
    end
    assign _3975 = 32'b00000000000000000000000000000000;
    assign _4151 = 32'b00000000010000000000000000000111;
    assign _4149 = _4145[31:31];
    assign _4152 = _4149 ? _4151 : _3975;
    assign _4141 = _4137[31:31];
    assign _4144 = _4141 ? _4151 : _3975;
    assign _4133 = _4129[31:31];
    assign _4136 = _4133 ? _4151 : _3975;
    assign _4125 = _4121[31:31];
    assign _4128 = _4125 ? _4151 : _3975;
    assign _4117 = _4113[31:31];
    assign _4120 = _4117 ? _4151 : _3975;
    assign _4109 = _4105[31:31];
    assign _4112 = _4109 ? _4151 : _3975;
    assign _4101 = _4097[31:31];
    assign _4104 = _4101 ? _4151 : _3975;
    assign _4093 = _4089[31:31];
    assign _4096 = _4093 ? _4151 : _3975;
    assign _4085 = _4081[31:31];
    assign _4088 = _4085 ? _4151 : _3975;
    assign _4077 = _4073[31:31];
    assign _4080 = _4077 ? _4151 : _3975;
    assign _4069 = _4065[31:31];
    assign _4072 = _4069 ? _4151 : _3975;
    assign _4061 = _4057[31:31];
    assign _4064 = _4061 ? _4151 : _3975;
    assign _4053 = _4049[31:31];
    assign _4056 = _4053 ? _4151 : _3975;
    assign _4045 = _4041[31:31];
    assign _4048 = _4045 ? _4151 : _3975;
    assign _4037 = _4033[31:31];
    assign _4040 = _4037 ? _4151 : _3975;
    assign _4029 = _4025[31:31];
    assign _4032 = _4029 ? _4151 : _3975;
    assign _4021 = _4017[31:31];
    assign _4024 = _4021 ? _4151 : _3975;
    assign _4013 = _4009[31:31];
    assign _4016 = _4013 ? _4151 : _3975;
    assign _4005 = _4001[31:31];
    assign _4008 = _4005 ? _4151 : _3975;
    assign _3997 = _3993[31:31];
    assign _4000 = _3997 ? _4151 : _3975;
    assign _3989 = _178[7:0];
    assign _3988 = _178[15:10];
    assign _3986 = { _3949,
                     _3949 };
    assign _3987 = _3985 & _3986;
    assign _3990 = { _3949,
                     _3972,
                     _3982,
                     _3987,
                     _3988,
                     _3989 };
    assign _3992 = { _3990,
                     _1940 };
    assign _3993 = _3976 ^ _3992;
    assign _3994 = _3993[30:0];
    assign _3996 = { _3994,
                     _1755 };
    assign _4001 = _3996 ^ _4000;
    assign _4002 = _4001[30:0];
    assign _4004 = { _4002,
                     _1755 };
    assign _4009 = _4004 ^ _4008;
    assign _4010 = _4009[30:0];
    assign _4012 = { _4010,
                     _1755 };
    assign _4017 = _4012 ^ _4016;
    assign _4018 = _4017[30:0];
    assign _4020 = { _4018,
                     _1755 };
    assign _4025 = _4020 ^ _4024;
    assign _4026 = _4025[30:0];
    assign _4028 = { _4026,
                     _1755 };
    assign _4033 = _4028 ^ _4032;
    assign _4034 = _4033[30:0];
    assign _4036 = { _4034,
                     _1755 };
    assign _4041 = _4036 ^ _4040;
    assign _4042 = _4041[30:0];
    assign _4044 = { _4042,
                     _1755 };
    assign _4049 = _4044 ^ _4048;
    assign _4050 = _4049[30:0];
    assign _4052 = { _4050,
                     _1755 };
    assign _4057 = _4052 ^ _4056;
    assign _4058 = _4057[30:0];
    assign _4060 = { _4058,
                     _1755 };
    assign _4065 = _4060 ^ _4064;
    assign _4066 = _4065[30:0];
    assign _4068 = { _4066,
                     _1755 };
    assign _4073 = _4068 ^ _4072;
    assign _4074 = _4073[30:0];
    assign _4076 = { _4074,
                     _1755 };
    assign _4081 = _4076 ^ _4080;
    assign _4082 = _4081[30:0];
    assign _4084 = { _4082,
                     _1755 };
    assign _4089 = _4084 ^ _4088;
    assign _4090 = _4089[30:0];
    assign _4092 = { _4090,
                     _1755 };
    assign _4097 = _4092 ^ _4096;
    assign _4098 = _4097[30:0];
    assign _4100 = { _4098,
                     _1755 };
    assign _4105 = _4100 ^ _4104;
    assign _4106 = _4105[30:0];
    assign _4108 = { _4106,
                     _1755 };
    assign _4113 = _4108 ^ _4112;
    assign _4114 = _4113[30:0];
    assign _4116 = { _4114,
                     _1755 };
    assign _4121 = _4116 ^ _4120;
    assign _4122 = _4121[30:0];
    assign _4124 = { _4122,
                     _1755 };
    assign _4129 = _4124 ^ _4128;
    assign _4130 = _4129[30:0];
    assign _4132 = { _4130,
                     _1755 };
    assign _4137 = _4132 ^ _4136;
    assign _4138 = _4137[30:0];
    assign _4140 = { _4138,
                     _1755 };
    assign _4145 = _4140 ^ _4144;
    assign _4146 = _4145[30:0];
    assign _4148 = { _4146,
                     _1755 };
    assign _4153 = _4148 ^ _4152;
    assign _3973 = _3949 | _3972;
    assign _4154 = _3973 ? _4153 : _3976;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3945 <= _1755;
        else
            _3945 <= f_start_ok;
    end
    assign _3946 = f_start_ok | _3945;
    assign _4156 = _3946 ? _3975 : _4154;
    assign _74 = _4156;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3976 <= _3975;
        else
            _3976 <= _74;
    end
    assign _3215 = _2801 & _3214;
    assign _3227 = _3215 & _3226;
    assign _3167 = _2481 & _3166;
    assign _3179 = _3167 & _3178;
    assign _4162 = _3179 | _3227;
    assign _4161 = _4160 & f_tx_empty;
    assign _4163 = _4161 | _4162;
    assign _4168 = _4163 ? _3301 : _4166;
    assign _4170 = _98 ? _1755 : _4168;
    assign _76 = _4170;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4166 <= _1755;
        else
            _4166 <= _76;
    end
    assign _4186 = _4160 & _4185;
    assign _4191 = _4186 ? _3301 : _4189;
    assign _4193 = _98 ? _1755 : _4191;
    assign _78 = _4193;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4189 <= _1755;
        else
            _4189 <= _78;
    end
    assign _4194 = { _2062,
                     _2011 };
    assign _4259 = _4255 ? _4247 : _4258;
    assign _4261 = _98 ? _1763 : _4259;
    assign _83 = _4261;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4258 <= _1763;
        else
            _4258 <= _83;
    end
    assign _4254 = ~ _4253;
    assign _4244 = _4199 ? _3290 : _3287;
    assign _4241 = _4216 ? _3285 : _3281;
    assign _4245 = _4211 ? _4244 : _4241;
    assign _4237 = _4228 ? _3279 : _3122;
    assign _4238 = _4230 ? _4237 : _3132;
    assign _4246 = _4224 ? _4245 : _4238;
    assign _4229 = _306 & _568;
    assign _4225 = _497 | _92;
    assign _4226 = _4225 | _90;
    assign _4227 = _4226 | _344;
    assign _4228 = f_sweeping & _4227;
    assign _4230 = _4228 | _4229;
    assign _4231 = _4230 | _2884;
    assign _4218 = _222 & _220;
    assign _4219 = ~ _4218;
    assign _4217 = f_image_valid & _3365;
    assign _4220 = _4217 & _4219;
    assign _4221 = ~ _4220;
    assign _4222 = _632 & _4221;
    assign _4214 = _86[1:1];
    assign _4215 = _4214 & _2062;
    assign _86 = host_lane_we;
    assign _4212 = _86[0:0];
    assign _4213 = _4212 & _2011;
    assign _4216 = _4213 | _4215;
    assign _4223 = _4216 | _4222;
    assign _87 = _698;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tw_v <= _1755;
        else
            f_tw_v <= _87;
    end
    assign _4208 = _92 | _90;
    assign _4209 = _4208 & f_tw_v;
    assign _88 = f_s1_v;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s2_v <= _1755;
        else
            f_s2_v <= _88;
    end
    assign _4204 = f_s1_v | f_s2_v;
    assign _4205 = _4204 | f_wt_v;
    assign _4203 = _92 & _662;
    assign _4206 = _4203 & _4205;
    assign _4201 = ~ _662;
    assign _90 = host_cov_re;
    assign _92 = host_cov_we;
    assign _4200 = _92 | _90;
    assign _4202 = _4200 & _4201;
    assign _4207 = _4202 | _4206;
    assign _4210 = _4207 | _4209;
    assign _4198 = ~ _662;
    assign _94 = host_two_we;
    assign _96 = host_tbl_we;
    assign _4195 = _497 | _492;
    assign _4196 = _4195 | _96;
    assign _4197 = _4196 | _94;
    assign _4199 = _4197 & _4198;
    assign _4211 = _4199 | _4210;
    assign _4224 = _4211 | _4223;
    assign _4232 = _4224 | _4231;
    assign _4247 = _4232 ? _4246 : _1763;
    assign _4249 = _4247 == _1763;
    assign _4250 = ~ _4249;
    assign _4255 = _4250 & _4254;
    assign _4263 = _4255 ? _3301 : _4253;
    assign _98 = host_err_clear;
    assign _4265 = _98 ? _1755 : _4263;
    assign _99 = _4265;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4253 <= _1755;
        else
            _4253 <= _99;
    end
    assign _4312 = _3375 ? _1755 : _4310;
    assign _3761 = ~ _103;
    assign _4267 = _1982 + _3649;
    assign _4268 = _698 ? _4267 : _1982;
    assign _4270 = _3375 ? _1933 : _4268;
    assign _101 = _4270;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1982 <= _1933;
        else
            _1982 <= _101;
    end
    assign _4277 = _1982 == _1931;
    assign _4279 = _4277 ? _3301 : tr_full;
    assign _103 = host_trace_wrap;
    assign _696 = ~ tr_full;
    assign _697 = _696 | _103;
    assign _689 = 24'b111111111111111111111111;
    assign _4273 = 24'b000000000000000000000001;
    assign _4272 = f_tr_gap + _4273;
    assign _4274 = _692 ? _4273 : _4272;
    assign _4275 = _664 ? _4274 : f_tr_gap;
    assign _104 = _4275;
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
    assign _4280 = _698 ? _4279 : tr_full;
    assign _4282 = _3375 ? _1755 : _4280;
    assign _105 = _4282;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            tr_full <= _1755;
        else
            tr_full <= _105;
    end
    assign _107 = host_trace_mask;
    assign _679 = f_pins_s ^ _678;
    assign _680 = _679 & _107;
    assign _682 = _680 == _1933;
    assign _683 = ~ _682;
    assign _4284 = _664 ? _1755 : f_tr_first;
    assign _4286 = _3375 ? _3301 : _4284;
    assign _108 = _4286;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tr_first <= _1755;
        else
            f_tr_first <= _108;
    end
    assign _668 = ~ f_tr_first;
    assign _663 = ~ _662;
    assign _664 = f_tr_on & _663;
    assign _669 = _664 & _668;
    assign _684 = _669 & _683;
    assign _3760 = _684 & tr_full;
    assign _3762 = _3760 & _3761;
    assign _3758 = ~ _3757;
    assign _3752 = f_s1_v | f_wt_v;
    assign _1736 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _1734 = f_adjage0;
        1:
            _1734 = f_adjage1;
        2:
            _1734 = f_adjage2;
        default:
            _1734 = f_adjage3;
        endcase
    end
    assign _4293 = _1743 == _1750;
    assign _4289 = _1743[12:0];
    always @* begin
        case (f_winner)
        0:
            _1742 = _745;
        1:
            _1742 = _1355;
        2:
            _1742 = _1523;
        default:
            _1742 = _1741;
        endcase
    end
    always @* begin
        case (_1742)
        0:
            _1743 = f_clk0;
        1:
            _1743 = _608;
        2:
            _1743 = _576;
        default:
            _1743 = _576;
        endcase
    end
    assign _4288 = _1740 < _1743;
    assign _4291 = _4288 ? _1746 : _4289;
    assign _4294 = { f_cov_addr,
                     _4291,
                     _4293,
                     _1734 };
    assign _4295 = _3757 ? _4294 : f_wt_d;
    assign _109 = _4295;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_wt_d <= _1736;
        else
            f_wt_d <= _109;
    end
    assign _4296 = f_wt_d[24:17];
    assign _4297 = _712 ? _4296 : f_cov_addr;
    assign _110 = _4297;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s1_addr <= _1933;
        else
            f_s1_addr <= _110;
    end
    assign f_cov_addr = { _240,
                          f_winner };
    assign _1910 = f_cov_addr == f_s1_addr;
    assign _4302 = ~ f_s1_v;
    assign _4298 = ~ _712;
    assign _4299 = f_wt_v & _4298;
    assign _711 = ~ f_s1_v;
    assign _712 = f_wt_v & _711;
    assign _3755 = ~ f_wt_v;
    assign _3756 = _3755 | _712;
    assign _112 = host_cov_wait;
    assign _3754 = _3753 & _112;
    assign _3757 = _3754 & _3756;
    assign _4300 = _3757 | _4299;
    assign _113 = _4300;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_wt_v <= _1755;
        else
            f_wt_v <= _113;
    end
    assign _4301 = f_cov_fire | f_wt_v;
    assign _4303 = _4301 & _4302;
    assign _114 = _4303;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_s1_v <= _1755;
        else
            f_s1_v <= _114;
    end
    assign _1905 = f_cov_fire & f_s1_v;
    assign _1911 = _1905 & _1910;
    assign _3750 = ~ _1911;
    assign _4304 = _3375 ? _222 : f_tr_on;
    assign _115 = _4304;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tr_on <= _1755;
        else
            f_tr_on <= _115;
    end
    assign _1903 = ~ f_tr_on;
    assign _1902 = _1901 & _220;
    assign f_cov_fire = _1902 & _1903;
    assign _3751 = f_cov_fire & _3750;
    assign _3753 = _3751 & _3752;
    assign f_cov_drop = _3753 & _3758;
    assign _4305 = f_cov_drop | _3762;
    assign _4310 = _4305 ? _3301 : _4308;
    assign _4313 = f_start_ok ? _4312 : _4310;
    assign _116 = _4313;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4308 <= _1755;
        else
            _4308 <= _116;
    end
    assign _4320 = _3375 ? _1755 : _4318;
    assign _3737 = _375 & _3736;
    assign _4318 = _3737 ? _3301 : _4316;
    assign _4321 = f_start_ok ? _4320 : _4318;
    assign _118 = _4321;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4316 <= _1755;
        else
            _4316 <= _118;
    end
    assign _4339 = _3375 ? _1755 : _4337;
    assign _4322 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4322;
    assign _120 = f_pkt_drop1;
    assign _4324 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4324;
    assign _121 = f_pkt_drop0;
    assign _4331 = _121 | _120;
    assign _4329 = _569 & _3626;
    assign _3719 = ~ _3718;
    assign _3712 = f_eng_wait & f_eng_push;
    assign _3720 = _3712 & _3719;
    assign _3676 = ~ _3675;
    assign _3672 = _3656 & _3671;
    assign _3677 = _3672 & _3676;
    assign _4326 = _3677 | _3720;
    assign _122 = _4326;
    assign _4327 = f_rx_push & _1106;
    assign _4328 = _4327 | _122;
    assign _4330 = _4328 | _4329;
    assign _4332 = _4330 | _4331;
    assign _4337 = _4332 ? _3301 : _4335;
    assign _4340 = f_start_ok ? _4339 : _4337;
    assign _123 = _4340;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4335 <= _1755;
        else
            _4335 <= _123;
    end
    assign _4351 = _3375 ? _1755 : _4349;
    assign _4341 = _780[61:61];
    assign _4342 = f_entry_now & _4341;
    assign _4347 = _4342 ? _3301 : _4345;
    assign _127 = host_irq_ack;
    assign _4349 = _127 ? _1755 : _4347;
    assign _4352 = f_start_ok ? _4351 : _4349;
    assign _128 = _4352;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4345 <= _1755;
        else
            _4345 <= _128;
    end
    assign _4393 = _641 & _129;
    assign _4374 = ~ f_slot;
    assign _4362 = f_policy == _3156;
    assign _4364 = _4362 ? _3301 : _130;
    assign _4360 = f_policy == _3343;
    assign _4366 = _4360 ? _3301 : _4364;
    assign _4367 = f_viol_now ? _4366 : _130;
    assign _4368 = _1901 ? _130 : _4367;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4355 <= _1755;
        else
            if (f_slot)
                _4355 <= _131;
    end
    assign _129 = _4355;
    assign _4356 = f_slot ? _129 : _132;
    assign _130 = _4356;
    assign _4358 = _626 == _1925;
    assign _4369 = _4358 ? _4368 : _130;
    assign _4371 = f_start_ok ? _1755 : _4369;
    assign _131 = _4371;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4375 <= _1755;
        else
            if (_4374)
                _4375 <= _131;
    end
    assign _132 = _4375;
    assign _4390 = ~ _4389;
    assign _134 = host_tx_wm;
    assign _4383 = { gnd,
                     _134 };
    assign _4384 = _4383 < _570;
    assign _4385 = ~ _4384;
    assign _136 = host_tx_wm_en;
    assign _4386 = _136 & _4385;
    assign _4378 = 5'b00001;
    assign _4376 = 5'b00000;
    assign _138 = host_rx_wm;
    assign _4377 = _138 == _4376;
    assign _4379 = _4377 ? _4378 : _138;
    assign _4380 = { gnd,
                     _4379 };
    assign _4381 = f_rx_rc < _4380;
    assign _4382 = ~ _4381;
    assign _4387 = _4382 | _4386;
    assign _4391 = _4387 | _4390;
    assign _4392 = _4391 | _132;
    assign _4394 = _4392 | _4393;
    assign _4395 = _4394 | _4345;
    assign _141 = ram_cov_rdata;
    assign _4396 = ~ f_sweeping;
    assign _4397 = _662 & _4396;
    assign _4399 = _4397 ? _141 : _3975;
    assign _4987 = _4404 == _3156;
    assign _4988 = _4401 & _4987;
    assign _4985 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4989 <= _4985;
        else
            if (_4988)
                _4989 <= _178;
    end
    assign _4981 = _4404 == _1925;
    assign _4982 = _4401 & _4981;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4983 <= _4985;
        else
            if (_4982)
                _4983 <= _178;
    end
    assign _4975 = _4404 == _1924;
    assign _4976 = _4401 & _4975;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4977 <= _4985;
        else
            if (_4976)
                _4977 <= _178;
    end
    assign _4406 = _4404 + _1924;
    assign _4407 = _4401 ? _4406 : _4404;
    assign _144 = _4407;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4404 <= _3343;
        else
            _4404 <= _144;
    end
    assign _4969 = _4404 == _3343;
    assign _4970 = _4401 & _4969;
    assign _4942 = _4829 - _4937;
    assign _4415 = 28'b0000000000000000000000000000;
    assign _4417 = 28'b0000000000000000000000000001;
    assign _4418 = ts_hi_m1_n - _4417;
    assign _4411 = ts_reg[3:0];
    assign _4413 = _4411 == _3388;
    assign _4419 = _4413 ? _4418 : ts_hi_m1_n;
    assign _145 = _4419;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            ts_hi_m1_n <= _4415;
        else
            ts_hi_m1_n <= _145;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4939 = ts_reg[31:4];
    assign _4936 = { _4934,
                     gnd };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4444 <= _1763;
        else
            _4444 <= _4441;
    end
    assign _4434 = _147 + _3290;
    assign _4430 = _147 == _3132;
    assign _4431 = ~ _4430;
    assign _4428 = _244[0:0];
    assign _4432 = _4428 & _4431;
    assign _4435 = _4432 ? _4434 : _147;
    assign _4425 = _244[0:0];
    assign _4426 = ~ _4425;
    assign _4423 = f_changed[0:0];
    assign _4422 = f_chg_now[0:0];
    assign _4424 = _4422 & _4423;
    assign _4427 = _4424 & _4426;
    assign _4437 = _4427 ? _3290 : _4435;
    assign _4421 = _626 == _1924;
    assign _4438 = _4421 ? _4437 : _147;
    assign _146 = _4438;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4441 <= _1763;
        else
            _4441 <= _146;
    end
    assign _4445 = _641 ? _4444 : _4441;
    assign _147 = _4445;
    assign _4927 = _244[0:0];
    assign _4929 = _4927 ? _147 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4469 <= _1763;
        else
            _4469 <= _4466;
    end
    assign _4459 = _149 + _3290;
    assign _4455 = _149 == _3132;
    assign _4456 = ~ _4455;
    assign _4453 = _244[1:1];
    assign _4457 = _4453 & _4456;
    assign _4460 = _4457 ? _4459 : _149;
    assign _4450 = _244[1:1];
    assign _4451 = ~ _4450;
    assign _4448 = f_changed[1:1];
    assign _4447 = f_chg_now[1:1];
    assign _4449 = _4447 & _4448;
    assign _4452 = _4449 & _4451;
    assign _4462 = _4452 ? _3290 : _4460;
    assign _4446 = _626 == _1924;
    assign _4463 = _4446 ? _4462 : _149;
    assign _148 = _4463;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4466 <= _1763;
        else
            _4466 <= _148;
    end
    assign _4470 = _641 ? _4469 : _4466;
    assign _149 = _4470;
    assign _4924 = _244[1:1];
    assign _4926 = _4924 ? _149 : _1763;
    assign _4930 = _4886 ? _4929 : _4926;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4494 <= _1763;
        else
            _4494 <= _4491;
    end
    assign _4484 = _151 + _3290;
    assign _4480 = _151 == _3132;
    assign _4481 = ~ _4480;
    assign _4478 = _244[2:2];
    assign _4482 = _4478 & _4481;
    assign _4485 = _4482 ? _4484 : _151;
    assign _4475 = _244[2:2];
    assign _4476 = ~ _4475;
    assign _4473 = f_changed[2:2];
    assign _4472 = f_chg_now[2:2];
    assign _4474 = _4472 & _4473;
    assign _4477 = _4474 & _4476;
    assign _4487 = _4477 ? _3290 : _4485;
    assign _4471 = _626 == _1924;
    assign _4488 = _4471 ? _4487 : _151;
    assign _150 = _4488;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4491 <= _1763;
        else
            _4491 <= _150;
    end
    assign _4495 = _641 ? _4494 : _4491;
    assign _151 = _4495;
    assign _4920 = _244[2:2];
    assign _4922 = _4920 ? _151 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4519 <= _1763;
        else
            _4519 <= _4516;
    end
    assign _4509 = _153 + _3290;
    assign _4505 = _153 == _3132;
    assign _4506 = ~ _4505;
    assign _4503 = _244[3:3];
    assign _4507 = _4503 & _4506;
    assign _4510 = _4507 ? _4509 : _153;
    assign _4500 = _244[3:3];
    assign _4501 = ~ _4500;
    assign _4498 = f_changed[3:3];
    assign _4497 = f_chg_now[3:3];
    assign _4499 = _4497 & _4498;
    assign _4502 = _4499 & _4501;
    assign _4512 = _4502 ? _3290 : _4510;
    assign _4496 = _626 == _1924;
    assign _4513 = _4496 ? _4512 : _153;
    assign _152 = _4513;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4516 <= _1763;
        else
            _4516 <= _152;
    end
    assign _4520 = _641 ? _4519 : _4516;
    assign _153 = _4520;
    assign _4917 = _244[3:3];
    assign _4919 = _4917 ? _153 : _1763;
    assign _4923 = _4889 ? _4922 : _4919;
    assign _4931 = _4888 ? _4930 : _4923;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4544 <= _1763;
        else
            _4544 <= _4541;
    end
    assign _4534 = _155 + _3290;
    assign _4530 = _155 == _3132;
    assign _4531 = ~ _4530;
    assign _4528 = _244[4:4];
    assign _4532 = _4528 & _4531;
    assign _4535 = _4532 ? _4534 : _155;
    assign _4525 = _244[4:4];
    assign _4526 = ~ _4525;
    assign _4523 = f_changed[4:4];
    assign _4522 = f_chg_now[4:4];
    assign _4524 = _4522 & _4523;
    assign _4527 = _4524 & _4526;
    assign _4537 = _4527 ? _3290 : _4535;
    assign _4521 = _626 == _1924;
    assign _4538 = _4521 ? _4537 : _155;
    assign _154 = _4538;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4541 <= _1763;
        else
            _4541 <= _154;
    end
    assign _4545 = _641 ? _4544 : _4541;
    assign _155 = _4545;
    assign _4912 = _244[4:4];
    assign _4914 = _4912 ? _155 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4569 <= _1763;
        else
            _4569 <= _4566;
    end
    assign _4559 = _157 + _3290;
    assign _4555 = _157 == _3132;
    assign _4556 = ~ _4555;
    assign _4553 = _244[5:5];
    assign _4557 = _4553 & _4556;
    assign _4560 = _4557 ? _4559 : _157;
    assign _4550 = _244[5:5];
    assign _4551 = ~ _4550;
    assign _4548 = f_changed[5:5];
    assign _4547 = f_chg_now[5:5];
    assign _4549 = _4547 & _4548;
    assign _4552 = _4549 & _4551;
    assign _4562 = _4552 ? _3290 : _4560;
    assign _4546 = _626 == _1924;
    assign _4563 = _4546 ? _4562 : _157;
    assign _156 = _4563;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4566 <= _1763;
        else
            _4566 <= _156;
    end
    assign _4570 = _641 ? _4569 : _4566;
    assign _157 = _4570;
    assign _4909 = _244[5:5];
    assign _4911 = _4909 ? _157 : _1763;
    assign _4915 = _4893 ? _4914 : _4911;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4594 <= _1763;
        else
            _4594 <= _4591;
    end
    assign _4584 = _159 + _3290;
    assign _4580 = _159 == _3132;
    assign _4581 = ~ _4580;
    assign _4578 = _244[6:6];
    assign _4582 = _4578 & _4581;
    assign _4585 = _4582 ? _4584 : _159;
    assign _4575 = _244[6:6];
    assign _4576 = ~ _4575;
    assign _4573 = f_changed[6:6];
    assign _4572 = f_chg_now[6:6];
    assign _4574 = _4572 & _4573;
    assign _4577 = _4574 & _4576;
    assign _4587 = _4577 ? _3290 : _4585;
    assign _4571 = _626 == _1924;
    assign _4588 = _4571 ? _4587 : _159;
    assign _158 = _4588;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4591 <= _1763;
        else
            _4591 <= _158;
    end
    assign _4595 = _641 ? _4594 : _4591;
    assign _159 = _4595;
    assign _4905 = _244[6:6];
    assign _4907 = _4905 ? _159 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4619 <= _1763;
        else
            _4619 <= _4616;
    end
    assign _4609 = _161 + _3290;
    assign _4605 = _161 == _3132;
    assign _4606 = ~ _4605;
    assign _4603 = _244[7:7];
    assign _4607 = _4603 & _4606;
    assign _4610 = _4607 ? _4609 : _161;
    assign _4600 = _244[7:7];
    assign _4601 = ~ _4600;
    assign _4598 = f_changed[7:7];
    assign _4597 = f_chg_now[7:7];
    assign _4599 = _4597 & _4598;
    assign _4602 = _4599 & _4601;
    assign _4612 = _4602 ? _3290 : _4610;
    assign _4596 = _626 == _1924;
    assign _4613 = _4596 ? _4612 : _161;
    assign _160 = _4613;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4616 <= _1763;
        else
            _4616 <= _160;
    end
    assign _4620 = _641 ? _4619 : _4616;
    assign _161 = _4620;
    assign _4902 = _244[7:7];
    assign _4904 = _4902 ? _161 : _1763;
    assign _4908 = _4896 ? _4907 : _4904;
    assign _4916 = _4895 ? _4915 : _4908;
    assign _4932 = _4892 ? _4931 : _4916;
    assign _4897 = _1329[7:7];
    assign _4896 = _1329[6:6];
    assign _4898 = _4896 | _4897;
    assign _4894 = _1329[5:5];
    assign _4893 = _1329[4:4];
    assign _4895 = _4893 | _4894;
    assign _4899 = _4895 | _4898;
    assign _4890 = _1329[3:3];
    assign _4889 = _1329[2:2];
    assign _4891 = _4889 | _4890;
    assign _4887 = _1329[1:1];
    assign _4886 = _1329[0:0];
    assign _4888 = _4886 | _4887;
    assign _4892 = _4888 | _4891;
    assign _4900 = _4892 | _4899;
    assign _4933 = _4900 ? _4932 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4645 <= _1763;
        else
            _4645 <= _4642;
    end
    assign _4635 = _163 + _3290;
    assign _4631 = _163 == _3132;
    assign _4632 = ~ _4631;
    assign _4629 = f_changed[0:0];
    assign _4633 = _4629 & _4632;
    assign _4636 = _4633 ? _4635 : _163;
    assign _4626 = f_changed[0:0];
    assign _4627 = ~ _4626;
    assign _4625 = f_chg_now[0:0];
    assign _4628 = _4625 & _4627;
    assign _4638 = _4628 ? _3290 : _4636;
    assign _4622 = _626 == _1925;
    assign _4624 = _4622 ? _1763 : _163;
    assign _4621 = _626 == _1924;
    assign _4639 = _4621 ? _4638 : _4624;
    assign _162 = _4639;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4642 <= _1763;
        else
            _4642 <= _162;
    end
    assign _4646 = _641 ? _4645 : _4642;
    assign _163 = _4646;
    assign _4875 = f_watch[0:0];
    assign _4874 = f_changed[0:0];
    assign _4876 = _4874 & _4875;
    assign _4878 = _4876 ? _163 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4671 <= _1763;
        else
            _4671 <= _4668;
    end
    assign _4661 = _165 + _3290;
    assign _4657 = _165 == _3132;
    assign _4658 = ~ _4657;
    assign _4655 = f_changed[1:1];
    assign _4659 = _4655 & _4658;
    assign _4662 = _4659 ? _4661 : _165;
    assign _4652 = f_changed[1:1];
    assign _4653 = ~ _4652;
    assign _4651 = f_chg_now[1:1];
    assign _4654 = _4651 & _4653;
    assign _4664 = _4654 ? _3290 : _4662;
    assign _4648 = _626 == _1925;
    assign _4650 = _4648 ? _1763 : _165;
    assign _4647 = _626 == _1924;
    assign _4665 = _4647 ? _4664 : _4650;
    assign _164 = _4665;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4668 <= _1763;
        else
            _4668 <= _164;
    end
    assign _4672 = _641 ? _4671 : _4668;
    assign _165 = _4672;
    assign _4870 = f_watch[1:1];
    assign _4869 = f_changed[1:1];
    assign _4871 = _4869 & _4870;
    assign _4873 = _4871 ? _165 : _1763;
    assign _4879 = _4873 < _4878;
    assign _4880 = _4879 ? _4878 : _4873;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4697 <= _1763;
        else
            _4697 <= _4694;
    end
    assign _4687 = _167 + _3290;
    assign _4683 = _167 == _3132;
    assign _4684 = ~ _4683;
    assign _4681 = f_changed[2:2];
    assign _4685 = _4681 & _4684;
    assign _4688 = _4685 ? _4687 : _167;
    assign _4678 = f_changed[2:2];
    assign _4679 = ~ _4678;
    assign _4677 = f_chg_now[2:2];
    assign _4680 = _4677 & _4679;
    assign _4690 = _4680 ? _3290 : _4688;
    assign _4674 = _626 == _1925;
    assign _4676 = _4674 ? _1763 : _167;
    assign _4673 = _626 == _1924;
    assign _4691 = _4673 ? _4690 : _4676;
    assign _166 = _4691;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4694 <= _1763;
        else
            _4694 <= _166;
    end
    assign _4698 = _641 ? _4697 : _4694;
    assign _167 = _4698;
    assign _4863 = f_watch[2:2];
    assign _4862 = f_changed[2:2];
    assign _4864 = _4862 & _4863;
    assign _4866 = _4864 ? _167 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4723 <= _1763;
        else
            _4723 <= _4720;
    end
    assign _4713 = _169 + _3290;
    assign _4709 = _169 == _3132;
    assign _4710 = ~ _4709;
    assign _4707 = f_changed[3:3];
    assign _4711 = _4707 & _4710;
    assign _4714 = _4711 ? _4713 : _169;
    assign _4704 = f_changed[3:3];
    assign _4705 = ~ _4704;
    assign _4703 = f_chg_now[3:3];
    assign _4706 = _4703 & _4705;
    assign _4716 = _4706 ? _3290 : _4714;
    assign _4700 = _626 == _1925;
    assign _4702 = _4700 ? _1763 : _169;
    assign _4699 = _626 == _1924;
    assign _4717 = _4699 ? _4716 : _4702;
    assign _168 = _4717;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4720 <= _1763;
        else
            _4720 <= _168;
    end
    assign _4724 = _641 ? _4723 : _4720;
    assign _169 = _4724;
    assign _4858 = f_watch[3:3];
    assign _4857 = f_changed[3:3];
    assign _4859 = _4857 & _4858;
    assign _4861 = _4859 ? _169 : _1763;
    assign _4867 = _4861 < _4866;
    assign _4868 = _4867 ? _4866 : _4861;
    assign _4881 = _4868 < _4880;
    assign _4882 = _4881 ? _4880 : _4868;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4749 <= _1763;
        else
            _4749 <= _4746;
    end
    assign _4739 = _171 + _3290;
    assign _4735 = _171 == _3132;
    assign _4736 = ~ _4735;
    assign _4733 = f_changed[4:4];
    assign _4737 = _4733 & _4736;
    assign _4740 = _4737 ? _4739 : _171;
    assign _4730 = f_changed[4:4];
    assign _4731 = ~ _4730;
    assign _4729 = f_chg_now[4:4];
    assign _4732 = _4729 & _4731;
    assign _4742 = _4732 ? _3290 : _4740;
    assign _4726 = _626 == _1925;
    assign _4728 = _4726 ? _1763 : _171;
    assign _4725 = _626 == _1924;
    assign _4743 = _4725 ? _4742 : _4728;
    assign _170 = _4743;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4746 <= _1763;
        else
            _4746 <= _170;
    end
    assign _4750 = _641 ? _4749 : _4746;
    assign _171 = _4750;
    assign _4849 = f_watch[4:4];
    assign _4848 = f_changed[4:4];
    assign _4850 = _4848 & _4849;
    assign _4852 = _4850 ? _171 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4775 <= _1763;
        else
            _4775 <= _4772;
    end
    assign _4765 = _173 + _3290;
    assign _4761 = _173 == _3132;
    assign _4762 = ~ _4761;
    assign _4759 = f_changed[5:5];
    assign _4763 = _4759 & _4762;
    assign _4766 = _4763 ? _4765 : _173;
    assign _4756 = f_changed[5:5];
    assign _4757 = ~ _4756;
    assign _4755 = f_chg_now[5:5];
    assign _4758 = _4755 & _4757;
    assign _4768 = _4758 ? _3290 : _4766;
    assign _4752 = _626 == _1925;
    assign _4754 = _4752 ? _1763 : _173;
    assign _4751 = _626 == _1924;
    assign _4769 = _4751 ? _4768 : _4754;
    assign _172 = _4769;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4772 <= _1763;
        else
            _4772 <= _172;
    end
    assign _4776 = _641 ? _4775 : _4772;
    assign _173 = _4776;
    assign _4844 = f_watch[5:5];
    assign _4843 = f_changed[5:5];
    assign _4845 = _4843 & _4844;
    assign _4847 = _4845 ? _173 : _1763;
    assign _4853 = _4847 < _4852;
    assign _4854 = _4853 ? _4852 : _4847;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4801 <= _1763;
        else
            _4801 <= _4798;
    end
    assign _4791 = _175 + _3290;
    assign _4787 = _175 == _3132;
    assign _4788 = ~ _4787;
    assign _4785 = f_changed[6:6];
    assign _4789 = _4785 & _4788;
    assign _4792 = _4789 ? _4791 : _175;
    assign _4782 = f_changed[6:6];
    assign _4783 = ~ _4782;
    assign _4781 = f_chg_now[6:6];
    assign _4784 = _4781 & _4783;
    assign _4794 = _4784 ? _3290 : _4792;
    assign _4778 = _626 == _1925;
    assign _4780 = _4778 ? _1763 : _175;
    assign _4777 = _626 == _1924;
    assign _4795 = _4777 ? _4794 : _4780;
    assign _174 = _4795;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4798 <= _1763;
        else
            _4798 <= _174;
    end
    assign _4802 = _641 ? _4801 : _4798;
    assign _175 = _4802;
    assign _4837 = f_watch[6:6];
    assign _4836 = f_changed[6:6];
    assign _4838 = _4836 & _4837;
    assign _4840 = _4838 ? _175 : _1763;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4827 <= _1763;
        else
            _4827 <= _4824;
    end
    assign _4817 = _177 + _3290;
    assign _4813 = _177 == _3132;
    assign _4814 = ~ _4813;
    assign _4811 = f_changed[7:7];
    assign _4815 = _4811 & _4814;
    assign _4818 = _4815 ? _4817 : _177;
    assign _4808 = f_changed[7:7];
    assign _4809 = ~ _4808;
    assign _4807 = f_chg_now[7:7];
    assign _4810 = _4807 & _4809;
    assign _4820 = _4810 ? _3290 : _4818;
    assign _4804 = _626 == _1925;
    assign _4806 = _4804 ? _1763 : _177;
    assign _4803 = _626 == _1924;
    assign _4821 = _4803 ? _4820 : _4806;
    assign _176 = _4821;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4824 <= _1763;
        else
            _4824 <= _176;
    end
    assign _4828 = _641 ? _4827 : _4824;
    assign _177 = _4828;
    assign _4832 = f_watch[7:7];
    assign _4831 = f_changed[7:7];
    assign _4833 = _4831 & _4832;
    assign _4835 = _4833 ? _177 : _1763;
    assign _4841 = _4835 < _4840;
    assign _4842 = _4841 ? _4840 : _4835;
    assign _4855 = _4842 < _4854;
    assign _4856 = _4855 ? _4854 : _4842;
    assign _4883 = _4856 < _4882;
    assign _4884 = _4883 ? _4882 : _4856;
    assign _4885 = f_unexp_now ? _4884 : _1763;
    assign _4934 = f_amb_now ? _4933 : _4885;
    assign _4935 = { gnd,
                     _4934 };
    assign _4937 = _641 ? _4936 : _4935;
    assign _4829 = ts_reg[3:0];
    assign _4938 = _4829 < _4937;
    assign _4941 = _4938 ? ts_hi_m1 : _4939;
    assign _4943 = { _4941,
                     _4942 };
    assign _4944 = { _4943,
                     _240,
                     _3979,
                     f_pins_s };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4947 <= _4985;
        else
            _4947 <= _4944;
    end
    assign _178 = _4947;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4971 <= _4985;
        else
            if (_4970)
                _4971 <= _178;
    end
    assign _4964 = _4962 + _1924;
    assign _4954 = _179 + _3290;
    assign _4952 = _179 - _3290;
    assign _4955 = _4401 ? _4954 : _4952;
    assign _3736 = _179 == _3281;
    assign _4400 = ~ _3736;
    assign _4401 = _375 & _4400;
    assign _4950 = _4401 ^ _4949;
    assign _4956 = _4950 ? _4955 : _179;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4959 <= _1763;
        else
            _4959 <= _4956;
    end
    assign _179 = _4959;
    assign _4389 = _179 == _1763;
    assign _4948 = ~ _4389;
    assign _181 = host_vlog_pop;
    assign _4949 = _181 & _4948;
    assign _4965 = _4949 ? _4964 : _4962;
    assign _182 = _4965;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _4962 <= _3343;
        else
            _4962 <= _182;
    end
    always @* begin
        case (_4962)
        0:
            _4990 = _4971;
        1:
            _4990 = _4977;
        2:
            _4990 = _4983;
        default:
            _4990 = _4989;
        endcase
    end
    assign _5202 = 5'b11111;
    assign _5203 = _185 == _5202;
    assign _5204 = _4996 & _5203;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5205 <= _1933;
        else
            if (_5204)
                _5205 <= _379;
    end
    assign _5196 = 5'b11110;
    assign _5197 = _185 == _5196;
    assign _5198 = _4996 & _5197;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5199 <= _1933;
        else
            if (_5198)
                _5199 <= _379;
    end
    assign _5190 = 5'b11101;
    assign _5191 = _185 == _5190;
    assign _5192 = _4996 & _5191;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5193 <= _1933;
        else
            if (_5192)
                _5193 <= _379;
    end
    assign _5184 = 5'b11100;
    assign _5185 = _185 == _5184;
    assign _5186 = _4996 & _5185;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5187 <= _1933;
        else
            if (_5186)
                _5187 <= _379;
    end
    assign _5178 = 5'b11011;
    assign _5179 = _185 == _5178;
    assign _5180 = _4996 & _5179;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5181 <= _1933;
        else
            if (_5180)
                _5181 <= _379;
    end
    assign _5172 = 5'b11010;
    assign _5173 = _185 == _5172;
    assign _5174 = _4996 & _5173;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5175 <= _1933;
        else
            if (_5174)
                _5175 <= _379;
    end
    assign _5166 = 5'b11001;
    assign _5167 = _185 == _5166;
    assign _5168 = _4996 & _5167;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5169 <= _1933;
        else
            if (_5168)
                _5169 <= _379;
    end
    assign _5160 = 5'b11000;
    assign _5161 = _185 == _5160;
    assign _5162 = _4996 & _5161;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5163 <= _1933;
        else
            if (_5162)
                _5163 <= _379;
    end
    assign _5154 = 5'b10111;
    assign _5155 = _185 == _5154;
    assign _5156 = _4996 & _5155;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5157 <= _1933;
        else
            if (_5156)
                _5157 <= _379;
    end
    assign _5148 = 5'b10110;
    assign _5149 = _185 == _5148;
    assign _5150 = _4996 & _5149;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5151 <= _1933;
        else
            if (_5150)
                _5151 <= _379;
    end
    assign _5142 = 5'b10101;
    assign _5143 = _185 == _5142;
    assign _5144 = _4996 & _5143;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5145 <= _1933;
        else
            if (_5144)
                _5145 <= _379;
    end
    assign _5136 = 5'b10100;
    assign _5137 = _185 == _5136;
    assign _5138 = _4996 & _5137;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5139 <= _1933;
        else
            if (_5138)
                _5139 <= _379;
    end
    assign _5130 = 5'b10011;
    assign _5131 = _185 == _5130;
    assign _5132 = _4996 & _5131;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5133 <= _1933;
        else
            if (_5132)
                _5133 <= _379;
    end
    assign _5124 = 5'b10010;
    assign _5125 = _185 == _5124;
    assign _5126 = _4996 & _5125;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5127 <= _1933;
        else
            if (_5126)
                _5127 <= _379;
    end
    assign _5118 = 5'b10001;
    assign _5119 = _185 == _5118;
    assign _5120 = _4996 & _5119;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5121 <= _1933;
        else
            if (_5120)
                _5121 <= _379;
    end
    assign _5112 = 5'b10000;
    assign _5113 = _185 == _5112;
    assign _5114 = _4996 & _5113;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5115 <= _1933;
        else
            if (_5114)
                _5115 <= _379;
    end
    assign _5106 = 5'b01111;
    assign _5107 = _185 == _5106;
    assign _5108 = _4996 & _5107;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5109 <= _1933;
        else
            if (_5108)
                _5109 <= _379;
    end
    assign _5100 = 5'b01110;
    assign _5101 = _185 == _5100;
    assign _5102 = _4996 & _5101;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5103 <= _1933;
        else
            if (_5102)
                _5103 <= _379;
    end
    assign _5094 = 5'b01101;
    assign _5095 = _185 == _5094;
    assign _5096 = _4996 & _5095;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5097 <= _1933;
        else
            if (_5096)
                _5097 <= _379;
    end
    assign _5088 = 5'b01100;
    assign _5089 = _185 == _5088;
    assign _5090 = _4996 & _5089;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5091 <= _1933;
        else
            if (_5090)
                _5091 <= _379;
    end
    assign _5082 = 5'b01011;
    assign _5083 = _185 == _5082;
    assign _5084 = _4996 & _5083;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5085 <= _1933;
        else
            if (_5084)
                _5085 <= _379;
    end
    assign _5076 = 5'b01010;
    assign _5077 = _185 == _5076;
    assign _5078 = _4996 & _5077;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5079 <= _1933;
        else
            if (_5078)
                _5079 <= _379;
    end
    assign _5070 = 5'b01001;
    assign _5071 = _185 == _5070;
    assign _5072 = _4996 & _5071;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5073 <= _1933;
        else
            if (_5072)
                _5073 <= _379;
    end
    assign _5064 = 5'b01000;
    assign _5065 = _185 == _5064;
    assign _5066 = _4996 & _5065;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5067 <= _1933;
        else
            if (_5066)
                _5067 <= _379;
    end
    assign _5058 = 5'b00111;
    assign _5059 = _185 == _5058;
    assign _5060 = _4996 & _5059;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5061 <= _1933;
        else
            if (_5060)
                _5061 <= _379;
    end
    assign _5052 = 5'b00110;
    assign _5053 = _185 == _5052;
    assign _5054 = _4996 & _5053;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5055 <= _1933;
        else
            if (_5054)
                _5055 <= _379;
    end
    assign _5046 = 5'b00101;
    assign _5047 = _185 == _5046;
    assign _5048 = _4996 & _5047;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5049 <= _1933;
        else
            if (_5048)
                _5049 <= _379;
    end
    assign _5040 = 5'b00100;
    assign _5041 = _185 == _5040;
    assign _5042 = _4996 & _5041;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5043 <= _1933;
        else
            if (_5042)
                _5043 <= _379;
    end
    assign _5034 = 5'b00011;
    assign _5035 = _185 == _5034;
    assign _5036 = _4996 & _5035;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5037 <= _1933;
        else
            if (_5036)
                _5037 <= _379;
    end
    assign _5028 = 5'b00010;
    assign _5029 = _185 == _5028;
    assign _5030 = _4996 & _5029;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5031 <= _1933;
        else
            if (_5030)
                _5031 <= _379;
    end
    assign _5023 = _185 == _4378;
    assign _5024 = _4996 & _5023;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5025 <= _1933;
        else
            if (_5024)
                _5025 <= _379;
    end
    assign _5003 = f_rx_rc[4:0];
    assign _5004 = _5002 + _5003;
    assign _4998 = _185 + _4378;
    assign _4999 = _4996 ? _4998 : _185;
    assign _5005 = _376 ? _5004 : _4999;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5008 <= _4376;
        else
            _5008 <= _5005;
    end
    assign _185 = _5008;
    assign _5017 = _185 == _4376;
    assign _5018 = _4996 & _5017;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5019 <= _1933;
        else
            if (_5018)
                _5019 <= _379;
    end
    assign _5012 = _5002 + _4378;
    assign _5013 = _5010 ? _5012 : _5002;
    assign _186 = _5013;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5002 <= _4376;
        else
            _5002 <= _186;
    end
    always @* begin
        case (_5002)
        0:
            _5206 = _5019;
        1:
            _5206 = _5025;
        2:
            _5206 = _5031;
        3:
            _5206 = _5037;
        4:
            _5206 = _5043;
        5:
            _5206 = _5049;
        6:
            _5206 = _5055;
        7:
            _5206 = _5061;
        8:
            _5206 = _5067;
        9:
            _5206 = _5073;
        10:
            _5206 = _5079;
        11:
            _5206 = _5085;
        12:
            _5206 = _5091;
        13:
            _5206 = _5097;
        14:
            _5206 = _5103;
        15:
            _5206 = _5109;
        16:
            _5206 = _5115;
        17:
            _5206 = _5121;
        18:
            _5206 = _5127;
        19:
            _5206 = _5133;
        20:
            _5206 = _5139;
        21:
            _5206 = _5145;
        22:
            _5206 = _5151;
        23:
            _5206 = _5157;
        24:
            _5206 = _5163;
        25:
            _5206 = _5169;
        26:
            _5206 = _5175;
        27:
            _5206 = _5181;
        28:
            _5206 = _5187;
        29:
            _5206 = _5193;
        30:
            _5206 = _5199;
        default:
            _5206 = _5205;
        endcase
    end
    assign _5207 = 32'b00000000000000000000000000000001;
    assign _5208 = ts_reg + _5207;
    assign _190 = _5208;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            ts_reg <= _3975;
        else
            ts_reg <= _190;
    end
    assign _3977 = { _3960,
                     f_unexp_now };
    assign _3979 = f_amb_now ? _3343 : _3977;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3982 <= _3343;
        else
            _3982 <= _3979;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3972 <= _1755;
        else
            _3972 <= f_viol_now;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3985 <= _3343;
        else
            _3985 <= f_winner;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3949 <= _1755;
        else
            _3949 <= _1901;
    end
    assign _5215 = f_slot ? _3335 : _600;
    assign _5214 = f_slot ? _3331 : _580;
    assign _5213 = f_slot ? _3327 : _578;
    assign _5212 = f_slot ? _3323 : _621;
    assign _5216 = { _5212,
                     _5213,
                     _5214,
                     _5215 };
    assign _5217 = _5216[63:0];
    assign _5218 = _5217[60:60];
    assign _5209 = f_slot ? _658 : _626;
    assign _5211 = _5209 == _1925;
    assign _5219 = _5211 & _5218;
    assign _5220 = f_slot ? _3310 : _240;
    assign _5221 = f_slot ? _658 : _626;
    assign _5223 = _5221 == _1924;
    assign _5224 = f_slot ? _658 : _626;
    assign _5226 = _5224 == _3343;
    assign _5227 = ~ _5226;
    assign _5258 = _206 & _3889;
    assign _5259 = ~ _5258;
    assign _3916 = ~ _3914;
    assign _3917 = _3916 & _200;
    assign _5244 = _780[23:16];
    assign _5242 = _1323[86:79];
    assign _5241 = _1317[86:79];
    assign _5240 = _1311[86:79];
    assign _5239 = _716[86:79];
    always @* begin
        case (f_winner)
        0:
            _5243 = _5239;
        1:
            _5243 = _5240;
        2:
            _5243 = _5241;
        default:
            _5243 = _5242;
        endcase
    end
    assign _5245 = f_entry_now ? _5244 : _5243;
    assign _5246 = _5245 & f_a_mask;
    assign _5237 = ~ f_a_mask;
    assign _5238 = _201 & _5237;
    assign _5247 = _5238 | _5246;
    assign _5249 = _5247 | _5248;
    assign _5230 = ~ f_slot;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5231 <= _1933;
        else
            if (_5230)
                _5231 <= _202;
    end
    assign _200 = _5231;
    assign _5232 = f_slot ? _203 : _200;
    assign _201 = _5232;
    assign _5250 = _5235 ? _5249 : _201;
    assign _5252 = f_stop_me ? _1933 : _5250;
    assign _5254 = f_start_ok ? _1933 : _5252;
    assign _202 = _5254;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5257 <= _1933;
        else
            if (f_slot)
                _5257 <= _202;
    end
    assign _203 = _5257;
    assign _3911 = { _641,
                     _641 };
    assign _3912 = { _3911,
                     _3911 };
    assign _3913 = { _3912,
                     _3912 };
    assign _3914 = _643 & _3913;
    assign _3915 = _3914 & _203;
    assign f_poe = _3915 | _3917;
    assign _5260 = f_poe & _5259;
    assign _206 = host_open_drain;
    assign _8139 = ~ _206;
    always @* begin
        case (_3878)
        0:
            _3887 = f_lane0_ck;
        1:
            _3887 = f_lane1_ck;
        default:
            _3887 = _3879;
        endcase
    end
    assign _3885 = f_lane1_out & _3879;
    assign _3884 = ~ f_lane1_out;
    assign _3882 = ~ f_lane0_out;
    assign _3883 = _3882 & _3879;
    assign _3881 = f_lane0_out & _3879;
    assign _3880 = ~ f_lane0_out;
    assign _3879 = f_pout[0:0];
    assign _3878 = _645[2:0];
    always @* begin
        case (_3878)
        0:
            _3886 = _3879;
        1:
            _3886 = f_lane0_out;
        2:
            _3886 = _3880;
        3:
            _3886 = _3881;
        4:
            _3886 = _3883;
        5:
            _3886 = f_lane1_out;
        6:
            _3886 = _3884;
        default:
            _3886 = _3885;
        endcase
    end
    assign _3877 = _647[0:0];
    assign _3888 = _3877 ? _3887 : _3886;
    always @* begin
        case (_3866)
        0:
            _3875 = f_lane0_ck;
        1:
            _3875 = f_lane1_ck;
        default:
            _3875 = _3867;
        endcase
    end
    assign _3873 = f_lane1_out & _3867;
    assign _3872 = ~ f_lane1_out;
    assign _3870 = ~ f_lane0_out;
    assign _3871 = _3870 & _3867;
    assign _3869 = f_lane0_out & _3867;
    assign _3868 = ~ f_lane0_out;
    assign _3867 = f_pout[1:1];
    assign _3866 = _645[5:3];
    always @* begin
        case (_3866)
        0:
            _3874 = _3867;
        1:
            _3874 = f_lane0_out;
        2:
            _3874 = _3868;
        3:
            _3874 = _3869;
        4:
            _3874 = _3871;
        5:
            _3874 = f_lane1_out;
        6:
            _3874 = _3872;
        default:
            _3874 = _3873;
        endcase
    end
    assign _3865 = _647[1:1];
    assign _3876 = _3865 ? _3875 : _3874;
    always @* begin
        case (_3854)
        0:
            _3863 = f_lane0_ck;
        1:
            _3863 = f_lane1_ck;
        default:
            _3863 = _3855;
        endcase
    end
    assign _3861 = f_lane1_out & _3855;
    assign _3860 = ~ f_lane1_out;
    assign _3858 = ~ f_lane0_out;
    assign _3859 = _3858 & _3855;
    assign _3857 = f_lane0_out & _3855;
    assign _3856 = ~ f_lane0_out;
    assign _3855 = f_pout[2:2];
    assign _3854 = _645[8:6];
    always @* begin
        case (_3854)
        0:
            _3862 = _3855;
        1:
            _3862 = f_lane0_out;
        2:
            _3862 = _3856;
        3:
            _3862 = _3857;
        4:
            _3862 = _3859;
        5:
            _3862 = f_lane1_out;
        6:
            _3862 = _3860;
        default:
            _3862 = _3861;
        endcase
    end
    assign _3853 = _647[2:2];
    assign _3864 = _3853 ? _3863 : _3862;
    always @* begin
        case (_3842)
        0:
            _3851 = f_lane0_ck;
        1:
            _3851 = f_lane1_ck;
        default:
            _3851 = _3843;
        endcase
    end
    assign _3849 = f_lane1_out & _3843;
    assign _3848 = ~ f_lane1_out;
    assign _3846 = ~ f_lane0_out;
    assign _3847 = _3846 & _3843;
    assign _3845 = f_lane0_out & _3843;
    assign _3844 = ~ f_lane0_out;
    assign _3843 = f_pout[3:3];
    assign _3842 = _645[11:9];
    always @* begin
        case (_3842)
        0:
            _3850 = _3843;
        1:
            _3850 = f_lane0_out;
        2:
            _3850 = _3844;
        3:
            _3850 = _3845;
        4:
            _3850 = _3847;
        5:
            _3850 = f_lane1_out;
        6:
            _3850 = _3848;
        default:
            _3850 = _3849;
        endcase
    end
    assign _3841 = _647[3:3];
    assign _3852 = _3841 ? _3851 : _3850;
    always @* begin
        case (_3830)
        0:
            _3839 = f_lane0_ck;
        1:
            _3839 = f_lane1_ck;
        default:
            _3839 = _3831;
        endcase
    end
    assign _3837 = f_lane1_out & _3831;
    assign _3836 = ~ f_lane1_out;
    assign _3834 = ~ f_lane0_out;
    assign _3835 = _3834 & _3831;
    assign _3833 = f_lane0_out & _3831;
    assign _3832 = ~ f_lane0_out;
    assign _3831 = f_pout[4:4];
    assign _3830 = _645[14:12];
    always @* begin
        case (_3830)
        0:
            _3838 = _3831;
        1:
            _3838 = f_lane0_out;
        2:
            _3838 = _3832;
        3:
            _3838 = _3833;
        4:
            _3838 = _3835;
        5:
            _3838 = f_lane1_out;
        6:
            _3838 = _3836;
        default:
            _3838 = _3837;
        endcase
    end
    assign _3829 = _647[4:4];
    assign _3840 = _3829 ? _3839 : _3838;
    always @* begin
        case (_3818)
        0:
            _3827 = f_lane0_ck;
        1:
            _3827 = f_lane1_ck;
        default:
            _3827 = _3819;
        endcase
    end
    assign _3825 = f_lane1_out & _3819;
    assign _3824 = ~ f_lane1_out;
    assign _3822 = ~ f_lane0_out;
    assign _3823 = _3822 & _3819;
    assign _3821 = f_lane0_out & _3819;
    assign _3820 = ~ f_lane0_out;
    assign _3819 = f_pout[5:5];
    assign _3818 = _645[17:15];
    always @* begin
        case (_3818)
        0:
            _3826 = _3819;
        1:
            _3826 = f_lane0_out;
        2:
            _3826 = _3820;
        3:
            _3826 = _3821;
        4:
            _3826 = _3823;
        5:
            _3826 = f_lane1_out;
        6:
            _3826 = _3824;
        default:
            _3826 = _3825;
        endcase
    end
    assign _3817 = _647[5:5];
    assign _3828 = _3817 ? _3827 : _3826;
    always @* begin
        case (_3806)
        0:
            _3815 = f_lane0_ck;
        1:
            _3815 = f_lane1_ck;
        default:
            _3815 = _3807;
        endcase
    end
    assign _3813 = f_lane1_out & _3807;
    assign _3812 = ~ f_lane1_out;
    assign _3810 = ~ f_lane0_out;
    assign _3811 = _3810 & _3807;
    assign _3809 = f_lane0_out & _3807;
    assign _3808 = ~ f_lane0_out;
    assign _3807 = f_pout[6:6];
    assign _3806 = _645[20:18];
    always @* begin
        case (_3806)
        0:
            _3814 = _3807;
        1:
            _3814 = f_lane0_out;
        2:
            _3814 = _3808;
        3:
            _3814 = _3809;
        4:
            _3814 = _3811;
        5:
            _3814 = f_lane1_out;
        6:
            _3814 = _3812;
        default:
            _3814 = _3813;
        endcase
    end
    assign _3805 = _647[6:6];
    assign _3816 = _3805 ? _3815 : _3814;
    assign _5279 = _2809 & _208;
    assign _208 = host_lane1_cpha;
    assign _5277 = ~ _208;
    assign _5278 = f_strobe1 ? _5277 : _3801;
    assign _5280 = _5268 ? _5279 : _5278;
    assign _5282 = _5263 ? _1755 : _5280;
    assign _209 = _5282;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3801 <= _1755;
        else
            _3801 <= _209;
    end
    assign _211 = host_lane1_cpol;
    assign f_lane1_ck = _211 ^ _3801;
    assign _5301 = _2489 & _213;
    assign _213 = host_lane0_cpha;
    assign _5299 = ~ _213;
    assign _5300 = f_strobe0 ? _5299 : _3797;
    assign _5302 = _5290 ? _5301 : _5300;
    assign _5304 = _5285 ? _1755 : _5302;
    assign _214 = _5304;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3797 <= _1755;
        else
            _3797 <= _214;
    end
    assign _216 = host_lane0_cpol;
    assign f_lane0_ck = _216 ^ _3797;
    always @* begin
        case (_3778)
        0:
            _3803 = f_lane0_ck;
        1:
            _3803 = f_lane1_ck;
        default:
            _3803 = _3787;
        endcase
    end
    assign _3793 = f_lane1_out & _3787;
    assign _3792 = ~ f_lane1_out;
    assign _3790 = ~ f_lane0_out;
    assign _3791 = _3790 & _3787;
    assign _3789 = f_lane0_out & _3787;
    assign _3788 = ~ f_lane0_out;
    assign _3784 = ~ _3782;
    assign _3785 = _3784 & _217;
    assign _8127 = _8126[3:0];
    assign _8129 = { _8127,
                     _3263 };
    assign _8123 = _8122[5:0];
    assign _8125 = { _8123,
                     _3343 };
    assign _8119 = f_tx_sr[6:0];
    assign _8121 = { _8119,
                     _1755 };
    assign _8118 = f_w_tx_pin[0:0];
    assign _8122 = _8118 ? _8121 : f_tx_sr;
    assign _8117 = f_w_tx_pin[1:1];
    assign _8126 = _8117 ? _8125 : _8122;
    assign _8116 = f_w_tx_pin[2:2];
    assign _8130 = _8116 ? _8129 : _8126;
    assign _8131 = _8130 & _5248;
    assign _2989 = _2988[3:0];
    assign _2991 = { _2989,
                     _3263 };
    assign _2985 = _2984[5:0];
    assign _2987 = { _2985,
                     _3343 };
    assign _2981 = _2980[6:0];
    assign _2983 = { _2981,
                     _1755 };
    assign _2978 = 8'b00001111;
    assign _2977 = 8'b00000011;
    always @* begin
        case (_2975)
        0:
            _2980 = _3649;
        1:
            _2980 = _2977;
        2:
            _2980 = _2978;
        default:
            _2980 = _1931;
        endcase
    end
    assign _2970 = f_w_tx_pin[0:0];
    assign _2984 = _2970 ? _2983 : _2980;
    assign _2969 = f_w_tx_pin[1:1];
    assign _2988 = _2969 ? _2987 : _2984;
    assign _2968 = f_w_tx_pin[2:2];
    assign _2992 = _2968 ? _2991 : _2988;
    assign _2955 = ~ f_entry_now;
    assign f_a_tx_en = _2955 & _2960;
    assign _2993 = f_a_tx_en ? _2992 : _1933;
    assign _5248 = _2993 & _3003;
    assign _8114 = ~ _5248;
    assign _8110 = _780[15:8];
    assign _8108 = _1323[78:71];
    assign _8107 = _1317[78:71];
    assign _8106 = _1311[78:71];
    assign _8105 = _716[78:71];
    always @* begin
        case (f_winner)
        0:
            _8109 = _8105;
        1:
            _8109 = _8106;
        2:
            _8109 = _8107;
        default:
            _8109 = _8108;
        endcase
    end
    assign _8111 = f_entry_now ? _8110 : _8109;
    assign _8112 = _8111 & f_a_mask;
    assign _2998 = { f_slot,
                     f_slot };
    assign _2999 = { _2998,
                     _2998 };
    assign _3000 = { _2999,
                     _2999 };
    assign _3001 = _643 ^ _3000;
    assign _2995 = { _641,
                     _641 };
    assign _2996 = { _2995,
                     _2995 };
    assign _2997 = { _2996,
                     _2996 };
    assign _3002 = _2997 & _3001;
    assign _3003 = ~ _3002;
    assign _2953 = _780[7:0];
    assign _2951 = _1323[70:63];
    assign _2950 = _1317[70:63];
    assign _2949 = _1311[70:63];
    assign _2948 = _716[70:63];
    always @* begin
        case (f_winner)
        0:
            _2952 = _2948;
        1:
            _2952 = _2949;
        2:
            _2952 = _2950;
        default:
            _2952 = _2951;
        endcase
    end
    assign _2954 = f_entry_now ? _2953 : _2952;
    assign f_a_mask = _2954 & _3003;
    assign _8103 = ~ f_a_mask;
    assign _8104 = _218 & _8103;
    assign _8113 = _8104 | _8112;
    assign _8115 = _8113 & _8114;
    assign _8132 = _8115 | _8131;
    assign _5307 = ~ f_slot;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5308 <= _1933;
        else
            if (_5307)
                _5308 <= _638;
    end
    assign _217 = _5308;
    assign _5309 = f_slot ? _639 : _217;
    assign _218 = _5309;
    assign _2945 = _253 == _3343;
    assign f_drive = _2945 | _1249;
    assign _5235 = f_act_en & f_drive;
    assign _8133 = _5235 ? _8132 : _218;
    assign _3376 = _3375 & _641;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3379 <= _1755;
        else
            _3379 <= _3376;
    end
    assign _3380 = f_slot & _3379;
    assign _3370 = _3369 & f_slot;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3373 <= _1755;
        else
            _3373 <= _3370;
    end
    assign _220 = host_cover_en;
    assign _222 = host_trace_en;
    assign _3367 = _222 & _220;
    assign _3368 = ~ _3367;
    assign _3361 = { gnd,
                     _234 };
    assign _3362 = _3361 < _2035;
    assign _3359 = { gnd,
                     _230 };
    assign _3360 = _3359 < _2035;
    assign _3363 = _3360 & _3362;
    assign _3358 = ~ _641;
    assign _3364 = _3358 | _3363;
    assign _3355 = { gnd,
                     _236 };
    assign _3356 = _3355 < _2035;
    assign _3353 = { gnd,
                     _232 };
    assign _3354 = _3353 < _2035;
    assign _3357 = _3354 & _3356;
    assign _3365 = _3357 & _3364;
    assign _224 = host_crc_expect;
    assign _8094 = 32'b11111111111111111111111111111111;
    assign _5421 = 32'b11101101101110001000001100100000;
    assign _5419 = _5413[31:1];
    assign _5420 = { _1755,
                     _5419 };
    assign _5422 = _5420 ^ _5421;
    assign _5416 = _5413[31:1];
    assign _5417 = { _1755,
                     _5416 };
    assign _5409 = _5403[31:1];
    assign _5410 = { _1755,
                     _5409 };
    assign _5412 = _5410 ^ _5421;
    assign _5406 = _5403[31:1];
    assign _5407 = { _1755,
                     _5406 };
    assign _5399 = _5393[31:1];
    assign _5400 = { _1755,
                     _5399 };
    assign _5402 = _5400 ^ _5421;
    assign _5396 = _5393[31:1];
    assign _5397 = { _1755,
                     _5396 };
    assign _5389 = _5383[31:1];
    assign _5390 = { _1755,
                     _5389 };
    assign _5392 = _5390 ^ _5421;
    assign _5386 = _5383[31:1];
    assign _5387 = { _1755,
                     _5386 };
    assign _5379 = _5373[31:1];
    assign _5380 = { _1755,
                     _5379 };
    assign _5382 = _5380 ^ _5421;
    assign _5376 = _5373[31:1];
    assign _5377 = { _1755,
                     _5376 };
    assign _5369 = _5363[31:1];
    assign _5370 = { _1755,
                     _5369 };
    assign _5372 = _5370 ^ _5421;
    assign _5366 = _5363[31:1];
    assign _5367 = { _1755,
                     _5366 };
    assign _5359 = _5353[31:1];
    assign _5360 = { _1755,
                     _5359 };
    assign _5362 = _5360 ^ _5421;
    assign _5356 = _5353[31:1];
    assign _5357 = { _1755,
                     _5356 };
    assign _5349 = _5343[31:1];
    assign _5350 = { _1755,
                     _5349 };
    assign _5352 = _5350 ^ _5421;
    assign _5346 = _5343[31:1];
    assign _5347 = { _1755,
                     _5346 };
    assign _5340 = _598[127:120];
    assign _5339 = _598[119:112];
    assign _5338 = _598[111:104];
    assign _5337 = _598[103:96];
    assign _5336 = _598[95:88];
    assign _5335 = _598[87:80];
    assign _5334 = _598[79:72];
    assign _5333 = _598[71:64];
    assign _5332 = _598[63:56];
    assign _5331 = _598[55:48];
    assign _5330 = _598[47:40];
    assign _5329 = _598[39:32];
    assign _5328 = _598[31:24];
    assign _5327 = _598[23:16];
    assign _5326 = _598[15:8];
    assign _5325 = _598[7:0];
    assign _5322 = f_sw_cnt[3:0];
    assign _5324 = _5322 - _3392;
    always @* begin
        case (_5324)
        0:
            _5341 = _5325;
        1:
            _5341 = _5326;
        2:
            _5341 = _5327;
        3:
            _5341 = _5328;
        4:
            _5341 = _5329;
        5:
            _5341 = _5330;
        6:
            _5341 = _5331;
        7:
            _5341 = _5332;
        8:
            _5341 = _5333;
        9:
            _5341 = _5334;
        10:
            _5341 = _5335;
        11:
            _5341 = _5336;
        12:
            _5341 = _5337;
        13:
            _5341 = _5338;
        14:
            _5341 = _5339;
        default:
            _5341 = _5340;
        endcase
    end
    assign _5342 = { _700,
                     _5341 };
    assign _5319 = f_sw_cnt == _1770;
    assign _5320 = ~ _5319;
    assign _5424 = _5320 ? _5423 : _5317;
    assign _5317 = _5312 ? _8094 : _5315;
    assign _5425 = f_sweeping ? _5424 : _5317;
    assign _225 = _5425;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5315 <= _8094;
        else
            _5315 <= _225;
    end
    assign _5343 = _5315 ^ _5342;
    assign _5344 = _5343[0:0];
    assign _5353 = _5344 ? _5352 : _5347;
    assign _5354 = _5353[0:0];
    assign _5363 = _5354 ? _5362 : _5357;
    assign _5364 = _5363[0:0];
    assign _5373 = _5364 ? _5372 : _5367;
    assign _5374 = _5373[0:0];
    assign _5383 = _5374 ? _5382 : _5377;
    assign _5384 = _5383[0:0];
    assign _5393 = _5384 ? _5392 : _5387;
    assign _5394 = _5393[0:0];
    assign _5403 = _5394 ? _5402 : _5397;
    assign _5404 = _5403[0:0];
    assign _5413 = _5404 ? _5412 : _5407;
    assign _5414 = _5413[0:0];
    assign _5423 = _5414 ? _5422 : _5417;
    assign _8095 = _5423 ^ _8094;
    assign f_sw_match = _8095 == _224;
    assign _8097 = f_sw_last ? f_sw_match : _8093;
    assign _8099 = _8081 ? _1755 : _8097;
    assign _8088 = f_store_we | _228;
    assign _8089 = _8088 | f_spec_we;
    assign _8091 = _8089 ? _1755 : f_image_valid;
    assign _8093 = _5312 ? _1755 : _8091;
    assign _5428 = 13'b0000000000001;
    assign _5429 = f_sw_cnt + _5428;
    assign _5427 = _5312 ? _1770 : f_sw_cnt;
    assign _5430 = f_sweeping ? _5429 : _5427;
    assign _226 = _5430;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_sw_cnt <= _1770;
        else
            f_sw_cnt <= _226;
    end
    assign f_sw_last = f_sw_cnt == _2037;
    assign _8084 = f_sw_last ? _1755 : _8077;
    assign _228 = host_crc_expect_we;
    assign _8078 = _632 | _497;
    assign _8079 = _8078 | _228;
    assign _8080 = _8079 | f_spec_we;
    assign _8081 = f_sweeping & _8080;
    assign _8086 = _8081 ? _1755 : _8084;
    assign _5311 = ~ f_sweeping;
    assign _660 = _658 == _3343;
    assign _655 = ~ _641;
    assign _661 = _655 | _660;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8074 <= _3343;
        else
            _8074 <= _658;
    end
    assign _8066 = f_entry_now ? _1925 : _626;
    assign _8062 = _5451 ? _1924 : _626;
    assign _8053 = f_policy == _3156;
    assign _8055 = _8053 ? _3343 : _626;
    assign _8052 = f_policy == _1925;
    assign _8057 = _8052 ? _1924 : _8055;
    assign _8051 = f_policy == _3343;
    assign _8059 = _8051 ? _3343 : _8057;
    assign _8060 = f_viol_now ? _8059 : _626;
    assign _8063 = _1901 ? _8062 : _8060;
    assign _8048 = _626 == _3156;
    assign _8050 = _8048 ? _3343 : _626;
    assign _8046 = _626 == _1925;
    assign _8064 = _8046 ? _8063 : _8050;
    assign _8045 = _626 == _1924;
    assign _8067 = _8045 ? _8066 : _8064;
    assign _8041 = f_policy == _1925;
    assign _8039 = f_policy == _1924;
    assign _8042 = _8039 | _8041;
    assign _8043 = ~ _8042;
    assign _1896 = f_chgmask3 & f_multi_eff;
    assign _1898 = _1896 == _1933;
    assign _1889 = _1845 == _1750;
    assign _1884 = 16'b0000000000000000;
    assign _1885 = _1845 == _1884;
    assign _1886 = _1885 & _1867;
    assign _1883 = _1803 == _1841;
    assign _1887 = _1883 | _1886;
    assign _1890 = _1802 ? _1889 : _1887;
    assign _1882 = _1285 == _3263;
    assign _1891 = _1882 | _1890;
    assign _1879 = _1845 == _1750;
    assign _1875 = _1845 == _1884;
    assign _1876 = _1875 & _1867;
    assign _1873 = _1803 == _1841;
    assign _1877 = _1873 | _1876;
    assign _1880 = _1802 ? _1879 : _1877;
    assign _1871 = _1823 == _1750;
    assign _1866 = { _1770,
                     f_adjage3 };
    assign _1867 = _1800 < _1866;
    assign _1864 = _1823 == _1884;
    assign _1868 = _1864 & _1867;
    assign _1862 = _1803 == _1820;
    assign _1869 = _1862 | _1868;
    assign _1872 = _1802 ? _1871 : _1869;
    assign _1861 = _1323[104:103];
    always @* begin
        case (_1861)
        0:
            _1892 = vdd;
        1:
            _1892 = _1872;
        2:
            _1892 = _1880;
        default:
            _1892 = _1891;
        endcase
    end
    assign _1860 = ~ _1249;
    assign _1893 = _1860 | _1892;
    assign _1853 = _1323[62:62];
    assign _1852 = _1850 == _3263;
    assign _1854 = _1852 & _1853;
    assign _1855 = _1854 & f_tx_last;
    assign _1856 = ~ _1855;
    assign _1850 = _1323[61:58];
    always @* begin
        case (_1850)
        0:
            _1857 = _1856;
        1:
            _1857 = _1090;
        2:
            _1857 = _1091;
        3:
            _1857 = _1092;
        4:
            _1857 = _1104;
        5:
            _1857 = _1111;
        6:
            _1857 = f_flag6;
        7:
            _1857 = f_match_a;
        8:
            _1857 = _1162;
        9:
            _1857 = _1170;
        10:
            _1857 = _1178;
        11:
            _1857 = _1186;
        12:
            _1857 = _1196;
        13:
            _1857 = f_flag13;
        14:
            _1857 = _1231;
        default:
            _1857 = f_flag15;
        endcase
    end
    assign _1858 = _1857 ^ _1853;
    assign _1845 = _1323[57:42];
    assign _1847 = _1845 == _1750;
    assign _1839 = 17'b00000000000000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1840 <= _1839;
        else
            _1840 <= _1837;
    end
    assign _1831 = _760[73:58];
    assign _1830 = _621[73:58];
    assign _1828 = f_beat == _3281;
    assign _1829 = f_in_fetch & _1828;
    assign _1832 = _1829 ? _1831 : _1830;
    assign _1833 = { gnd,
                     _1832 };
    assign _1834 = _1833 + _1812;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1837 <= _1839;
        else
            _1837 <= _1834;
    end
    assign _1841 = _641 ? _1840 : _1837;
    assign _1842 = _1841 < _1803;
    assign _1843 = ~ _1842;
    assign _1823 = _1323[41:26];
    assign _1825 = _1823 == _1884;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1819 <= _1839;
        else
            _1819 <= _1816;
    end
    assign _1811 = 14'b00000000000000;
    assign _1812 = { _1811,
                     _1726 };
    assign _1808 = _760[57:42];
    assign _1807 = _621[57:42];
    assign _1805 = f_beat == _3281;
    assign _1806 = f_in_fetch & _1805;
    assign _1809 = _1806 ? _1808 : _1807;
    assign _1810 = { gnd,
                     _1809 };
    assign _1813 = _1810 + _1812;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1816 <= _1839;
        else
            _1816 <= _1813;
    end
    assign _1820 = _641 ? _1819 : _1816;
    assign _1803 = { gnd,
                     _1800 };
    assign _1821 = _1803 < _1820;
    assign _1822 = ~ _1821;
    assign _1826 = _1822 | _1825;
    assign _1844 = _1826 & _1843;
    assign _1741 = _1323[25:24];
    always @* begin
        case (_1741)
        0:
            _1800 = f_clk0;
        1:
            _1800 = _608;
        2:
            _1800 = _576;
        default:
            _1800 = _576;
        endcase
    end
    assign _1802 = _1800 == _1750;
    assign _1848 = _1802 ? _1847 : _1844;
    assign _1794 = f_changed_all & f_chgmask3;
    assign _1796 = _1794 == _1933;
    assign _1797 = ~ _1796;
    assign _1793 = f_chgmask3 == _1933;
    assign _1798 = _1793 | _1797;
    assign _1787 = _1323[7:0];
    assign _1785 = _1323[15:8];
    assign _1786 = f_pins_s ^ _1785;
    assign _1788 = _1786 & _1787;
    assign _1790 = _1788 == _1933;
    assign _1791 = f_valid3 & _1790;
    assign _1799 = _1791 & _1798;
    assign _1849 = _1799 & _1848;
    assign _1859 = _1849 & _1858;
    assign _1894 = _1859 & _1893;
    assign _1895 = f_in_eval & _1894;
    assign _1899 = _1895 & _1898;
    assign f_fire3 = _1899 & _1338;
    assign _1303 = f_chgmask0 & f_multi_eff;
    assign _1305 = _1303 == _1933;
    assign _1294 = _1077 == _1750;
    assign _1290 = _1077 == _1884;
    assign _1291 = _1290 & _1264;
    assign _1288 = _750 == _1073;
    assign _1292 = _1288 | _1291;
    assign _1295 = _748 ? _1294 : _1292;
    assign _1287 = _1285 == _3263;
    assign _1296 = _1287 | _1295;
    assign _1276 = _1077 == _1750;
    assign _1272 = _1077 == _1884;
    assign _1273 = _1272 & _1264;
    assign _1270 = _750 == _1073;
    assign _1274 = _1270 | _1273;
    assign _1277 = _748 ? _1276 : _1274;
    assign _1268 = _1055 == _1750;
    assign _1263 = { _1770,
                     f_adjage0 };
    assign _1264 = _746 < _1263;
    assign _1254 = _1055 == _1884;
    assign _1265 = _1254 & _1264;
    assign _1252 = _750 == _1052;
    assign _1266 = _1252 | _1265;
    assign _1269 = _748 ? _1268 : _1266;
    assign _1251 = _716[104:103];
    always @* begin
        case (_1251)
        0:
            _1297 = vdd;
        1:
            _1297 = _1269;
        2:
            _1297 = _1277;
        default:
            _1297 = _1296;
        endcase
    end
    assign _1250 = ~ _1249;
    assign _1298 = _1250 | _1297;
    assign _1085 = _716[62:62];
    assign _1084 = _1082 == _3263;
    assign _1086 = _1084 & _1085;
    assign _1087 = _1086 & f_tx_last;
    assign _1088 = ~ _1087;
    assign _1082 = _716[61:58];
    always @* begin
        case (_1082)
        0:
            _1245 = _1088;
        1:
            _1245 = _1090;
        2:
            _1245 = _1091;
        3:
            _1245 = _1092;
        4:
            _1245 = _1104;
        5:
            _1245 = _1111;
        6:
            _1245 = f_flag6;
        7:
            _1245 = f_match_a;
        8:
            _1245 = _1162;
        9:
            _1245 = _1170;
        10:
            _1245 = _1178;
        11:
            _1245 = _1186;
        12:
            _1245 = _1196;
        13:
            _1245 = f_flag13;
        14:
            _1245 = _1231;
        default:
            _1245 = f_flag15;
        endcase
    end
    assign _1246 = _1245 ^ _1085;
    assign _1077 = _716[57:42];
    assign _1079 = _1077 == _1750;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1072 <= _1839;
        else
            _1072 <= _1069;
    end
    assign _1063 = _760[121:106];
    assign _1062 = _600[121:106];
    assign _1060 = f_beat == _3290;
    assign _1061 = f_in_fetch & _1060;
    assign _1064 = _1061 ? _1063 : _1062;
    assign _1065 = { gnd,
                     _1064 };
    assign _1066 = _1065 + _1044;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1069 <= _1839;
        else
            _1069 <= _1066;
    end
    assign _1073 = _641 ? _1072 : _1069;
    assign _1074 = _1073 < _750;
    assign _1075 = ~ _1074;
    assign _1055 = _716[41:26];
    assign _1057 = _1055 == _1884;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1051 <= _1839;
        else
            _1051 <= _1048;
    end
    assign _1044 = { _1811,
                     _1043 };
    assign _761 = _760[105:90];
    assign _756 = _600[105:90];
    assign _754 = f_beat == _3290;
    assign _755 = f_in_fetch & _754;
    assign _762 = _755 ? _761 : _756;
    assign _763 = { gnd,
                    _762 };
    assign _1045 = _763 + _1044;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1048 <= _1839;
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
    assign _748 = _746 == _1750;
    assign _1080 = _748 ? _1079 : _1076;
    assign _739 = f_changed_all & f_chgmask0;
    assign _741 = _739 == _1933;
    assign _742 = ~ _741;
    assign _727 = f_chgmask0 == _1933;
    assign _743 = _727 | _742;
    assign _720 = _716[7:0];
    assign _718 = _716[15:8];
    assign _719 = f_pins_s ^ _718;
    assign _721 = _719 & _720;
    assign _723 = _721 == _1933;
    assign _8032 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8033 <= _8032;
        else
            _8033 <= _3323;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8024 <= _1763;
        else
            _8024 <= _8021;
    end
    assign _8015 = f_beat + _3290;
    assign _5458 = 6'b000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5459 <= _5458;
        else
            _5459 <= _3310;
    end
    assign _230 = host_start_loc_b;
    assign _232 = host_start_loc;
    assign _5455 = f_slot ? _230 : _232;
    assign _5452 = _5451 ? _5449 : _240;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5438 <= _5458;
        else
            _5438 <= _5435;
    end
    assign _234 = host_recover_loc_b;
    assign _236 = host_recover_loc;
    assign _5431 = f_slot ? _234 : _236;
    assign _5432 = f_start_ok ? _5431 : _238;
    assign _237 = _5432;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5435 <= _5458;
        else
            _5435 <= _237;
    end
    assign _5439 = _641 ? _5438 : _5435;
    assign _238 = _5439;
    assign _5442 = f_policy == _1925;
    assign _5443 = _5442 ? _238 : _240;
    assign _5444 = f_viol_now ? _5443 : _240;
    assign _5453 = _1901 ? _5452 : _5444;
    assign _5440 = _626 == _1925;
    assign _5454 = _5440 ? _5453 : _240;
    assign _5456 = f_start_ok ? _5455 : _5454;
    assign _239 = _5456;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3310 <= _5458;
        else
            _3310 <= _239;
    end
    assign _5460 = _641 ? _5459 : _3310;
    assign _240 = _5460;
    assign _5448 = _1323[110:105];
    assign _5447 = _1317[110:105];
    assign _5446 = _1311[110:105];
    assign _5445 = _716[110:105];
    always @* begin
        case (f_winner)
        0:
            _5449 = _5445;
        1:
            _5449 = _5446;
        2:
            _5449 = _5447;
        default:
            _5449 = _5448;
        endcase
    end
    assign _5450 = _5449 == _240;
    assign _5451 = ~ _5450;
    assign _8011 = _5451 ? _1763 : f_beat;
    assign _8006 = f_policy == _1925;
    assign _8008 = _8006 ? _1763 : f_beat;
    assign _3963 = f_changed_all & f_watch;
    assign _3965 = _3963 == _1933;
    assign _3966 = ~ _3965;
    assign _3961 = ~ _1901;
    assign _3962 = f_in_eval & _3961;
    assign f_unexp_now = _3962 & _3966;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5475 <= _1755;
        else
            _5475 <= _5472;
    end
    assign _5464 = ~ f_amb_now;
    assign _5465 = _3960 & _5464;
    assign _5467 = _5465 ? _3301 : _5463;
    assign _5468 = _1901 ? _5463 : _5467;
    assign _5463 = f_act_en ? _1755 : _242;
    assign _5461 = _626 == _1925;
    assign _5469 = _5461 ? _5468 : _5463;
    assign _241 = _5469;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5472 <= _1755;
        else
            _5472 <= _241;
    end
    assign _5476 = _641 ? _5475 : _5472;
    assign _242 = _5476;
    assign _3959 = ~ _242;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8002 <= _1884;
        else
            _8002 <= _7999;
    end
    assign _7993 = { _1770,
                     _7761 };
    assign _7989 = f_pre_fix & f_tick;
    assign _7988 = 15'b000000000000000;
    assign _7990 = { _7988,
                     _7989 };
    assign _7985 = 16'b0000000000000001;
    assign _7986 = f_clk0 + _7985;
    assign _7982 = f_clk0 == _1750;
    assign _7983 = ~ _7982;
    assign _7984 = f_tick & _7983;
    assign _7987 = _7984 ? _7986 : f_clk0;
    assign _7979 = f_ent_rst[0:0];
    assign _7980 = f_pre_fix & _7979;
    assign _7991 = _7980 ? _7990 : _7987;
    assign _7741 = _780[26:24];
    assign _7739 = _1323[93:91];
    assign _7738 = _1317[93:91];
    assign _7737 = _1311[93:91];
    assign _7736 = _716[93:91];
    assign _1671 = f_chgmask2 & f_multi_eff;
    assign _1673 = _1671 == _1933;
    assign _1664 = _1613 == _1750;
    assign _1660 = _1613 == _1884;
    assign _1661 = _1660 & _1642;
    assign _1658 = _1527 == _1609;
    assign _1662 = _1658 | _1661;
    assign _1665 = _1526 ? _1664 : _1662;
    assign _1657 = _1285 == _3263;
    assign _1666 = _1657 | _1665;
    assign _1654 = _1613 == _1750;
    assign _1650 = _1613 == _1884;
    assign _1651 = _1650 & _1642;
    assign _1648 = _1527 == _1609;
    assign _1652 = _1648 | _1651;
    assign _1655 = _1526 ? _1654 : _1652;
    assign _1646 = _1591 == _1750;
    assign _1641 = { _1770,
                     f_adjage2 };
    assign _1642 = _1524 < _1641;
    assign _1632 = _1591 == _1884;
    assign _1643 = _1632 & _1642;
    assign _1630 = _1527 == _1588;
    assign _1644 = _1630 | _1643;
    assign _1647 = _1526 ? _1646 : _1644;
    assign _1629 = _1317[104:103];
    always @* begin
        case (_1629)
        0:
            _1667 = vdd;
        1:
            _1667 = _1647;
        2:
            _1667 = _1655;
        default:
            _1667 = _1666;
        endcase
    end
    assign _1628 = ~ _1249;
    assign _1668 = _1628 | _1667;
    assign _1621 = _1317[62:62];
    assign _1620 = _1618 == _3263;
    assign _1622 = _1620 & _1621;
    assign _1623 = _1622 & f_tx_last;
    assign _1624 = ~ _1623;
    assign _1618 = _1317[61:58];
    always @* begin
        case (_1618)
        0:
            _1625 = _1624;
        1:
            _1625 = _1090;
        2:
            _1625 = _1091;
        3:
            _1625 = _1092;
        4:
            _1625 = _1104;
        5:
            _1625 = _1111;
        6:
            _1625 = f_flag6;
        7:
            _1625 = f_match_a;
        8:
            _1625 = _1162;
        9:
            _1625 = _1170;
        10:
            _1625 = _1178;
        11:
            _1625 = _1186;
        12:
            _1625 = _1196;
        13:
            _1625 = f_flag13;
        14:
            _1625 = _1231;
        default:
            _1625 = f_flag15;
        endcase
    end
    assign _1626 = _1625 ^ _1621;
    assign _1613 = _1317[57:42];
    assign _1615 = _1613 == _1750;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1608 <= _1839;
        else
            _1608 <= _1605;
    end
    assign _1599 = _760[89:74];
    assign _1598 = _578[89:74];
    assign _1596 = f_beat == _3285;
    assign _1597 = f_in_fetch & _1596;
    assign _1600 = _1597 ? _1599 : _1598;
    assign _1601 = { gnd,
                     _1600 };
    assign _1602 = _1601 + _1580;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1605 <= _1839;
        else
            _1605 <= _1602;
    end
    assign _1609 = _641 ? _1608 : _1605;
    assign _1610 = _1609 < _1527;
    assign _1611 = ~ _1610;
    assign _1591 = _1317[41:26];
    assign _1593 = _1591 == _1884;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1587 <= _1839;
        else
            _1587 <= _1584;
    end
    assign _1580 = { _1811,
                     _1579 };
    assign _1532 = _760[73:58];
    assign _1531 = _578[73:58];
    assign _1529 = f_beat == _3285;
    assign _1530 = f_in_fetch & _1529;
    assign _1533 = _1530 ? _1532 : _1531;
    assign _1534 = { gnd,
                     _1533 };
    assign _1581 = _1534 + _1580;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1584 <= _1839;
        else
            _1584 <= _1581;
    end
    assign _1588 = _641 ? _1587 : _1584;
    assign _1527 = { gnd,
                     _1524 };
    assign _1589 = _1527 < _1588;
    assign _1590 = ~ _1589;
    assign _1594 = _1590 | _1593;
    assign _1612 = _1594 & _1611;
    assign _1523 = _1317[25:24];
    always @* begin
        case (_1523)
        0:
            _1524 = f_clk0;
        1:
            _1524 = _608;
        2:
            _1524 = _576;
        default:
            _1524 = _576;
        endcase
    end
    assign _1526 = _1524 == _1750;
    assign _1616 = _1526 ? _1615 : _1612;
    assign _1517 = f_changed_all & f_chgmask2;
    assign _1519 = _1517 == _1933;
    assign _1520 = ~ _1519;
    assign _1516 = f_chgmask2 == _1933;
    assign _1521 = _1516 | _1520;
    assign _1510 = _1317[7:0];
    assign _1508 = _1317[15:8];
    assign _1509 = f_pins_s ^ _1508;
    assign _1511 = _1509 & _1510;
    assign _1513 = _1511 == _1933;
    assign _1514 = f_valid2 & _1513;
    assign _1522 = _1514 & _1521;
    assign _1617 = _1522 & _1616;
    assign _1627 = _1617 & _1626;
    assign _1669 = _1627 & _1668;
    assign _1670 = f_in_eval & _1669;
    assign _1674 = _1670 & _1673;
    assign f_fire2 = _1674 & _1338;
    assign _1678 = f_fire2 ? _1925 : _3156;
    assign f_policy = _780[59:58];
    assign _1337 = f_policy == _1924;
    assign f_valid3 = _1323[111:111];
    assign _1327 = f_valid3 ? f_chgmask3 : _1933;
    assign f_valid2 = _1317[111:111];
    assign _1321 = f_valid2 ? f_chgmask2 : _1933;
    assign _1315 = f_valid1 ? f_chgmask1 : _1933;
    assign _1309 = f_valid0 ? f_chgmask0 : _1933;
    assign _1310 = f_watch | _1309;
    assign _1316 = _1310 | _1315;
    assign _1322 = _1316 | _1321;
    assign f_relevant = _1322 | _1327;
    assign _1329 = f_multi_eff & f_relevant;
    assign _1331 = _1329 == _1933;
    assign _1332 = ~ _1331;
    assign f_amb_now = f_in_eval & _1332;
    assign _1334 = ~ f_amb_now;
    assign _1338 = _1334 | _1337;
    assign _1301 = f_changed & f_chg_now;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5491 <= _1933;
        else
            _5491 <= _5488;
    end
    assign _5481 = f_changed & f_chg_now;
    assign _5482 = _244 | _5481;
    assign _5478 = _626 == _1925;
    assign _5480 = _5478 ? _1933 : _244;
    assign _5477 = _626 == _1924;
    assign _5483 = _5477 ? _5482 : _5480;
    assign _5485 = f_start_ok ? _1933 : _5483;
    assign _243 = _5485;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5488 <= _1933;
        else
            _5488 <= _243;
    end
    assign _5492 = _641 ? _5491 : _5488;
    assign _244 = _5492;
    assign f_multi_eff = _244 | _1301;
    assign _1503 = f_chgmask1 & f_multi_eff;
    assign _1505 = _1503 == _1933;
    assign _1496 = _1445 == _1750;
    assign _1492 = _1445 == _1884;
    assign _1493 = _1492 & _1474;
    assign _1490 = _1359 == _1441;
    assign _1494 = _1490 | _1493;
    assign _1497 = _1358 ? _1496 : _1494;
    assign _1283 = _1280[7:4];
    assign _1282 = _1280[15:12];
    assign _1284 = _1282 ^ _1283;
    assign _1278 = 16'b1010110011100001;
    assign _5497 = _1280[10:10];
    assign _5496 = _1280[12:12];
    assign _5498 = _5496 ^ _5497;
    assign _5495 = _1280[13:13];
    assign _5499 = _5495 ^ _5498;
    assign _5494 = _1280[15:15];
    assign _5500 = _5494 ^ _5499;
    assign _5493 = _1280[14:0];
    assign _5501 = { _5493,
                     _5500 };
    assign _245 = _5501;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1280 <= _1278;
        else
            _1280 <= _245;
    end
    assign _1281 = _1280[3:0];
    assign _1285 = f_slot ? _1284 : _1281;
    assign _1489 = _1285 == _3263;
    assign _1498 = _1489 | _1497;
    assign _1486 = _1445 == _1750;
    assign _1482 = _1445 == _1884;
    assign _1483 = _1482 & _1474;
    assign _1480 = _1359 == _1441;
    assign _1484 = _1480 | _1483;
    assign _1487 = _1358 ? _1486 : _1484;
    assign _1478 = _1423 == _1750;
    assign _1473 = { _1770,
                     f_adjage1 };
    assign _1474 = _1356 < _1473;
    assign _1464 = _1423 == _1884;
    assign _1475 = _1464 & _1474;
    assign _1462 = _1359 == _1420;
    assign _1476 = _1462 | _1475;
    assign _1479 = _1358 ? _1478 : _1476;
    assign _1461 = _1311[104:103];
    always @* begin
        case (_1461)
        0:
            _1499 = vdd;
        1:
            _1499 = _1479;
        2:
            _1499 = _1487;
        default:
            _1499 = _1498;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5504 <= _3343;
        else
            if (f_slot)
                _5504 <= _251;
    end
    assign _246 = _5504;
    assign _5509 = ~ f_slot;
    assign _248 = host_role_b;
    assign _250 = host_role;
    assign _5505 = f_slot ? _248 : _250;
    assign _5506 = f_start_ok ? _5505 : _253;
    assign _251 = _5506;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5510 <= _3343;
        else
            if (_5509)
                _5510 <= _251;
    end
    assign _252 = _5510;
    assign _5511 = f_slot ? _246 : _252;
    assign _253 = _5511;
    assign _1249 = _253 == _1925;
    assign _1460 = ~ _1249;
    assign _1500 = _1460 | _1499;
    assign _255 = host_match_b;
    assign _1240 = f_rx_sr ^ _255;
    assign _1241 = _1240 & _274;
    assign _1243 = _1241 == _1933;
    assign _1235 = _565[3:3];
    assign _1236 = _1235 ^ f_slot;
    assign _1237 = _641 & _1236;
    assign _1238 = ~ _1237;
    assign _5515 = _3599 ? _3301 : _5513;
    assign _5513 = _3565 ? _3301 : _1234;
    assign _5516 = _2716 ? _5515 : _5513;
    assign _5518 = _2767 ? _1755 : _5516;
    assign _5520 = _3550 ? _1755 : _5518;
    assign _256 = _5520;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1234 <= _1755;
        else
            _1234 <= _256;
    end
    assign _1239 = _1234 & _1238;
    assign f_flag15 = _278 ? _1243 : _1239;
    assign _6038 = _5545[7:0];
    assign _6039 = _6038 == _5830;
    assign _5997 = _5545[7:0];
    assign _5998 = _5997 + _5830;
    assign _5999 = { _1933,
                     _5998 };
    assign _5993 = 16'b1010000000000001;
    assign _5991 = _5985[15:1];
    assign _5992 = { _1755,
                     _5991 };
    assign _5994 = _5992 ^ _5993;
    assign _5988 = _5985[15:1];
    assign _5989 = { _1755,
                     _5988 };
    assign _5981 = _5975[15:1];
    assign _5982 = { _1755,
                     _5981 };
    assign _5984 = _5982 ^ _5993;
    assign _5978 = _5975[15:1];
    assign _5979 = { _1755,
                     _5978 };
    assign _5971 = _5965[15:1];
    assign _5972 = { _1755,
                     _5971 };
    assign _5974 = _5972 ^ _5993;
    assign _5968 = _5965[15:1];
    assign _5969 = { _1755,
                     _5968 };
    assign _5961 = _5955[15:1];
    assign _5962 = { _1755,
                     _5961 };
    assign _5964 = _5962 ^ _5993;
    assign _5958 = _5955[15:1];
    assign _5959 = { _1755,
                     _5958 };
    assign _5951 = _5945[15:1];
    assign _5952 = { _1755,
                     _5951 };
    assign _5954 = _5952 ^ _5993;
    assign _5948 = _5945[15:1];
    assign _5949 = { _1755,
                     _5948 };
    assign _5941 = _5935[15:1];
    assign _5942 = { _1755,
                     _5941 };
    assign _5944 = _5942 ^ _5993;
    assign _5938 = _5935[15:1];
    assign _5939 = { _1755,
                     _5938 };
    assign _5931 = _5925[15:1];
    assign _5932 = { _1755,
                     _5931 };
    assign _5934 = _5932 ^ _5993;
    assign _5928 = _5925[15:1];
    assign _5929 = { _1755,
                     _5928 };
    assign _5921 = _5915[15:1];
    assign _5922 = { _1755,
                     _5921 };
    assign _5924 = _5922 ^ _5993;
    assign _5918 = _5915[15:1];
    assign _5919 = { _1755,
                     _5918 };
    assign _5914 = { _1933,
                     _5830 };
    assign _5915 = _5545 ^ _5914;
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
                     _1755 };
    assign _5910 = _5908 ^ _5909;
    assign _5903 = _5901[6:0];
    assign _5905 = { _5903,
                     _1755 };
    assign _5896 = _5891[6:0];
    assign _5898 = { _5896,
                     _1755 };
    assign _5900 = _5898 ^ _5909;
    assign _5893 = _5891[6:0];
    assign _5895 = { _5893,
                     _1755 };
    assign _5886 = _5881[6:0];
    assign _5888 = { _5886,
                     _1755 };
    assign _5890 = _5888 ^ _5909;
    assign _5883 = _5881[6:0];
    assign _5885 = { _5883,
                     _1755 };
    assign _5876 = _5871[6:0];
    assign _5878 = { _5876,
                     _1755 };
    assign _5880 = _5878 ^ _5909;
    assign _5873 = _5871[6:0];
    assign _5875 = { _5873,
                     _1755 };
    assign _5866 = _5861[6:0];
    assign _5868 = { _5866,
                     _1755 };
    assign _5870 = _5868 ^ _5909;
    assign _5863 = _5861[6:0];
    assign _5865 = { _5863,
                     _1755 };
    assign _5856 = _5851[6:0];
    assign _5858 = { _5856,
                     _1755 };
    assign _5860 = _5858 ^ _5909;
    assign _5853 = _5851[6:0];
    assign _5855 = { _5853,
                     _1755 };
    assign _5846 = _5841[6:0];
    assign _5848 = { _5846,
                     _1755 };
    assign _5850 = _5848 ^ _5909;
    assign _5843 = _5841[6:0];
    assign _5845 = { _5843,
                     _1755 };
    assign _5836 = _5831[6:0];
    assign _5838 = { _5836,
                     _1755 };
    assign _5840 = _5838 ^ _5909;
    assign _5833 = _5831[6:0];
    assign _5835 = { _5833,
                     _1755 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5829 <= _1933;
        else
            _5829 <= _5826;
    end
    assign _5548 = _262[2:2];
    assign _5830 = _5548 ? _5829 : f_eng_d;
    assign _5547 = _5545[7:0];
    assign _5831 = _5547 ^ _5830;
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
    assign _5912 = { _1933,
                     _5911 };
    assign _5541 = _5522 == _1925;
    assign _5544 = _5541 ? _1750 : _1884;
    assign _6003 = _5522 == _3343;
    assign _6005 = _6003 ? _1884 : _5544;
    assign _6001 = _5536 ? _6000 : _3421;
    assign _6006 = _5525 ? _6005 : _6001;
    assign _257 = _6006;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3421 <= _1884;
        else
            _3421 <= _257;
    end
    assign _6029 = _5536 ? _1755 : _5539;
    assign _6025 = f_w_rx_pin[2:2];
    assign _6023 = f_w_rx_op == _3343;
    assign _6021 = _1229 & _1901;
    assign _6024 = _6021 & _6023;
    assign _6026 = _6024 & _6025;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6018 <= _1755;
        else
            _6018 <= _1229;
    end
    assign _6015 = _375 & _374;
    assign _6019 = _6015 & _6018;
    assign _6011 = _6010 & _1229;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6014 <= _1755;
        else
            _6014 <= _6011;
    end
    assign _6020 = _6014 | _6019;
    assign _6027 = _6020 | _6026;
    assign _6031 = _6027 ? _3301 : _6029;
    assign _6033 = _5525 ? _1755 : _6031;
    assign _258 = _6033;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5539 <= _1755;
        else
            _5539 <= _258;
    end
    assign _5545 = _5539 ? _5544 : _3421;
    always @* begin
        case (_5522)
        0:
            _6000 = _5545;
        1:
            _6000 = _5912;
        2:
            _6000 = _5995;
        default:
            _6000 = _5999;
        endcase
    end
    assign _6037 = _6000 == _1884;
    assign _6035 = _5522 == _3156;
    assign _6040 = _6035 ? _6039 : _6037;
    assign _5531 = f_act_en & _3021;
    assign _5532 = _5531 & _1229;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5535 <= _1755;
        else
            _5535 <= _5532;
    end
    assign _5527 = _3059 & _1229;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5530 <= _1755;
        else
            _5530 <= _5527;
    end
    assign _5526 = _262[2:2];
    assign _5536 = _5526 ? _5535 : _5530;
    assign _6041 = _5536 ? _6040 : _1225;
    assign _5522 = _262[1:0];
    assign _5524 = _5522 == _3343;
    assign _1226 = _565[5:5];
    assign _1227 = _1226 ^ f_slot;
    assign _1228 = _641 & _1227;
    assign _1229 = ~ _1228;
    assign _5521 = f_start_ok & _1229;
    assign _5525 = _5521 | _5524;
    assign _6043 = _5525 ? _1755 : _6041;
    assign _259 = _6043;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1225 <= _1755;
        else
            _1225 <= _259;
    end
    assign _1230 = _1225 & _1229;
    assign _1218 = _565[3:3];
    assign _1219 = _1218 ^ f_slot;
    assign _1220 = _641 & _1219;
    assign _1221 = ~ _1220;
    assign _6057 = _6055 ? _3301 : _1217;
    assign _6058 = _2725 ? _6057 : _1217;
    assign _6059 = _3599 ? _1217 : _6058;
    assign _6060 = _2716 ? _6059 : _1217;
    assign _6062 = _2767 ? _1755 : _6060;
    assign _6064 = _3550 ? _1755 : _6062;
    assign _260 = _6064;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1217 <= _1755;
        else
            _1217 <= _260;
    end
    assign _1222 = _1217 & _1221;
    assign _262 = host_crc_cfg;
    assign _1211 = _262[1:0];
    assign _1213 = _1211 == _3343;
    assign _1214 = ~ _1213;
    assign _1231 = _1214 ? _1230 : _1222;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6073 <= _1933;
        else
            _6073 <= _6070;
    end
    assign _6065 = _3059 ? _5603 : f_prev_rx;
    assign _6067 = f_start_ok ? _1933 : _6065;
    assign _263 = _6067;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6070 <= _1933;
        else
            _6070 <= _263;
    end
    assign _6074 = _641 ? _6073 : _6070;
    assign f_prev_rx = _6074;
    assign _1205 = ~ f_prev_rx;
    assign _1206 = f_rx_sr ^ _1205;
    assign _1207 = _1206 & _274;
    assign _1209 = _1207 == _1933;
    assign _1200 = _565[3:3];
    assign _1201 = _1200 ^ f_slot;
    assign _1202 = _641 & _1201;
    assign _1203 = ~ _1202;
    assign _6119 = 32'b11000111000001001101110101111011;
    assign _6120 = g_crc_0 == _6119;
    assign _6114 = g_crc_0[31:16];
    assign _6115 = _6114 ^ _433;
    assign _6116 = _6115 & _431;
    assign _6118 = _6116 == _1884;
    assign _6121 = _429 ? _6120 : _6118;
    assign _6089 = _3590 == _6088;
    assign _6090 = ~ _6089;
    assign _6092 = _6083 ? _6091 : g_crc_bad;
    assign _6093 = _2725 ? _6092 : g_crc_bad;
    assign _6094 = _3599 ? g_crc_bad : _6093;
    assign _6095 = _2716 ? _6094 : g_crc_bad;
    assign _6097 = _2767 ? _1755 : _6095;
    assign _265 = _6097;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_crc_bad <= _1755;
        else
            g_crc_bad <= _265;
    end
    assign _6091 = g_crc_bad | _6090;
    assign _6108 = ~ _6091;
    assign _6106 = 6'b000001;
    assign _6107 = g_left == _6106;
    assign _6109 = _6107 ? _6108 : _1199;
    assign _6110 = _6083 ? _6109 : _1199;
    assign _6111 = _2725 ? _6110 : _1199;
    assign _6112 = _3599 ? _1199 : _6111;
    assign _6113 = _2716 ? _6112 : _1199;
    assign _6101 = ~ _3550;
    assign _6099 = ~ _2767;
    assign _6098 = g_rx_push & _447;
    assign _6100 = _6098 & _6099;
    assign _6102 = _6100 & _6101;
    assign _266 = _6102;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_resid_chk <= _1755;
        else
            g_resid_chk <= _266;
    end
    assign _6122 = g_resid_chk ? _6121 : _6113;
    assign _6124 = _2767 ? _1755 : _6122;
    assign _6126 = _3550 ? _1755 : _6124;
    assign _267 = _6126;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1199 <= _1755;
        else
            _1199 <= _267;
    end
    assign _1204 = _1199 & _1203;
    assign f_flag13 = _278 ? _1209 : _1204;
    assign _1192 = _565[3:3];
    assign _1193 = _1192 ^ f_slot;
    assign _1194 = _641 & _1193;
    assign _1195 = ~ _1194;
    assign _1196 = _1191 & _1195;
    assign _1182 = _565[2:2];
    assign _1183 = _1182 ^ f_slot;
    assign _1184 = _641 & _1183;
    assign _1185 = ~ _1184;
    assign _6130 = _3527 ? _3301 : _6128;
    assign _6128 = _3493 ? _3301 : _1181;
    assign _6131 = _2396 ? _6130 : _6128;
    assign _6133 = _2447 ? _1755 : _6131;
    assign _6135 = _3478 ? _1755 : _6133;
    assign _268 = _6135;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1181 <= _1755;
        else
            _1181 <= _268;
    end
    assign _1186 = _1181 & _1185;
    assign _1174 = _565[2:2];
    assign _1175 = _1174 ^ f_slot;
    assign _1176 = _641 & _1175;
    assign _1177 = ~ _1176;
    assign _6149 = _6147 ? _3301 : _1173;
    assign _6150 = _2405 ? _6149 : _1173;
    assign _6151 = _3527 ? _1173 : _6150;
    assign _6152 = _2396 ? _6151 : _1173;
    assign _6154 = _2447 ? _1755 : _6152;
    assign _6156 = _3478 ? _1755 : _6154;
    assign _269 = _6156;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1173 <= _1755;
        else
            _1173 <= _269;
    end
    assign _1178 = _1173 & _1177;
    assign _1166 = _565[2:2];
    assign _1167 = _1166 ^ f_slot;
    assign _1168 = _641 & _1167;
    assign _1169 = ~ _1168;
    assign _6202 = g_crc == _6119;
    assign _6196 = g_crc[31:16];
    assign _6197 = _6196 ^ _521;
    assign _6198 = _6197 & _519;
    assign _6200 = _6198 == _1884;
    assign _6203 = _517 ? _6202 : _6200;
    assign _6171 = _3518 == _6170;
    assign _6172 = ~ _6171;
    assign _6174 = _6165 ? _6173 : g_crc_bad_0;
    assign _6175 = _2405 ? _6174 : g_crc_bad_0;
    assign _6176 = _3527 ? g_crc_bad_0 : _6175;
    assign _6177 = _2396 ? _6176 : g_crc_bad_0;
    assign _6179 = _2447 ? _1755 : _6177;
    assign _270 = _6179;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_crc_bad_0 <= _1755;
        else
            g_crc_bad_0 <= _270;
    end
    assign _6173 = g_crc_bad_0 | _6172;
    assign _6190 = ~ _6173;
    assign _6189 = g_left_0 == _6106;
    assign _6191 = _6189 ? _6190 : _1165;
    assign _6192 = _6165 ? _6191 : _1165;
    assign _6193 = _2405 ? _6192 : _1165;
    assign _6194 = _3527 ? _1165 : _6193;
    assign _6195 = _2396 ? _6194 : _1165;
    assign _6183 = ~ _3478;
    assign _6181 = ~ _2447;
    assign _6180 = g_rx_push_0 & _537;
    assign _6182 = _6180 & _6181;
    assign _6184 = _6182 & _6183;
    assign _271 = _6184;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_resid_chk_0 <= _1755;
        else
            g_resid_chk_0 <= _271;
    end
    assign _6204 = g_resid_chk_0 ? _6203 : _6195;
    assign _6206 = _2447 ? _1755 : _6204;
    assign _6208 = _3478 ? _1755 : _6206;
    assign _272 = _6208;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1165 <= _1755;
        else
            _1165 <= _272;
    end
    assign _1170 = _1165 & _1169;
    assign _1158 = _565[2:2];
    assign _1159 = _1158 ^ f_slot;
    assign _1160 = _641 & _1159;
    assign _1161 = ~ _1160;
    assign _1162 = _1157 & _1161;
    assign _274 = host_match_mask;
    assign _1148 = 8'b11111110;
    assign _1149 = _278 ? _274 : _1148;
    assign _276 = host_match_addr;
    assign _1144 = _276[6:0];
    assign _1145 = { _1144,
                     gnd };
    assign _278 = host_match8;
    assign _1146 = _278 ? _276 : _1145;
    assign _1147 = f_rx_sr ^ _1146;
    assign _1150 = _1147 & _1149;
    assign f_match_a = _1150 == _1933;
    assign _1140 = _280[7:7];
    assign _1138 = _280[6:6];
    assign _1136 = _280[5:5];
    assign _1134 = _280[4:4];
    assign _1132 = _280[3:3];
    assign _1130 = _280[2:2];
    assign _1128 = _280[1:1];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6282 <= _1933;
        else
            _6282 <= _6279;
    end
    assign _6225 = f_w_rx_op == _1925;
    assign _6223 = f_w_rx_op == _1924;
    assign _6226 = _6223 | _6225;
    assign _6227 = _1901 & _6226;
    assign _6274 = _6227 ? _6273 : _1933;
    assign _6276 = _6221 ? _1933 : _6274;
    assign _279 = _6276;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6279 <= _1933;
        else
            _6279 <= _279;
    end
    assign _6283 = _641 ? _6282 : _6279;
    assign _280 = _6283;
    assign _1127 = _280[0:0];
    assign _1129 = _1127 ^ _1128;
    assign _1131 = _1129 ^ _1130;
    assign _1133 = _1131 ^ _1132;
    assign _1135 = _1133 ^ _1134;
    assign _1137 = _1135 ^ _1136;
    assign _1139 = _1137 ^ _1138;
    assign _1141 = _1139 ^ _1140;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6291 <= _1755;
        else
            _6291 <= _6288;
    end
    assign _6217 = ~ _2853;
    assign _6215 = f_w_rx_pin[1:1];
    assign _6214 = f_w_rx_op == _3156;
    assign _6216 = _6214 & _6215;
    assign _6218 = _6216 & _6217;
    assign _6211 = f_w_rx_pin[2:2];
    assign _6210 = f_w_rx_op == _3343;
    assign _6212 = _6210 & _6211;
    assign _6219 = _6212 | _6218;
    assign _6220 = _1901 & _6219;
    assign _6221 = f_start_ok | _6220;
    assign _6285 = _6221 ? _1755 : _1142;
    assign _281 = _6285;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6288 <= _1755;
        else
            _6288 <= _281;
    end
    assign _6292 = _641 ? _6291 : _6288;
    assign _282 = _6292;
    assign _1142 = _282 ^ _1141;
    assign _1125 = f_rx_sr[7:7];
    assign _1123 = f_rx_sr[6:6];
    assign _1121 = f_rx_sr[5:5];
    assign _1119 = f_rx_sr[4:4];
    assign _1117 = f_rx_sr[3:3];
    assign _1115 = f_rx_sr[2:2];
    assign _1113 = f_rx_sr[1:1];
    assign _1112 = f_rx_sr[0:0];
    assign _1114 = _1112 ^ _1113;
    assign _1116 = _1114 ^ _1115;
    assign _1118 = _1116 ^ _1117;
    assign _1120 = _1118 ^ _1119;
    assign _1122 = _1120 ^ _1121;
    assign _1124 = _1122 ^ _1123;
    assign _1126 = _1124 ^ _1125;
    assign _284 = host_par_run;
    assign f_flag6 = _284 ? _1142 : _1126;
    assign _6334 = f_rx_used + _6106;
    assign _6332 = f_rx_used - _6106;
    assign _6335 = _4996 ? _6334 : _6332;
    assign _6328 = f_rx_rc - _6106;
    assign _6329 = _5010 ? _6328 : f_rx_rc;
    assign _6324 = ~ _376;
    assign _6318 = ~ f_eng_push;
    assign _6319 = _6301 & _6318;
    assign _6307 = _6301 & f_eng_push;
    assign _6306 = _6305 | _6301;
    assign _6308 = _3718 ? _6307 : _6306;
    assign _6297 = ~ _3718;
    assign _6302 = _6297 & _6301;
    assign _6309 = f_eng_wait ? _6308 : _6302;
    assign _6294 = ~ f_eng_push;
    assign _6293 = ~ f_eng_wait;
    assign _6295 = _6293 & _6294;
    assign _6296 = _376 | _6295;
    assign _6311 = _6296 ? _1755 : _6309;
    assign _285 = _6311;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6305 <= _1755;
        else
            _6305 <= _285;
    end
    assign _6320 = _6305 | _6319;
    assign _6317 = f_eng_wait & _3718;
    assign _6321 = _6317 & _6320;
    assign _6314 = ~ f_eng_push;
    assign _6315 = _6314 | _3718;
    assign _6009 = f_w_rx_pin[1:1];
    assign _6007 = ~ f_entry_now;
    assign _6008 = _3050 & _6007;
    assign _6010 = _6008 & _6009;
    assign _6298 = _6010 & _1110;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6301 <= _1755;
        else
            _6301 <= _6298;
    end
    assign _6312 = ~ f_eng_wait;
    assign _6313 = _6312 & _6301;
    assign _6316 = _6313 & _6315;
    assign _6322 = _6316 | _6321;
    assign _286 = _6322;
    assign _6325 = _286 & _6324;
    assign _6323 = ~ _374;
    assign _6326 = _6323 | _6325;
    assign _6337 = _6326 ? _6336 : _6329;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6340 <= _5458;
        else
            _6340 <= _6337;
    end
    assign f_rx_rc = _6340;
    assign _4992 = f_rx_rc == _5458;
    assign _5009 = ~ _4992;
    assign _289 = host_rx_pop;
    assign _5010 = _289 & _5009;
    assign _4995 = ~ _376;
    assign _4993 = ~ _1106;
    assign _6347 = ~ _6346;
    assign _6343 = f_eng_wait | f_eng_push;
    assign _6341 = _3656 | _3671;
    assign _6342 = _3624 | _6341;
    assign _6344 = _6342 | _6343;
    assign _6348 = _6344 & _6347;
    assign f_rx_push = _6348;
    assign _4994 = f_rx_push & _4993;
    assign _4996 = _4994 & _4995;
    assign _6330 = _4996 ^ _5010;
    assign _6336 = _6330 ? _6335 : f_rx_used;
    assign _6349 = _376 ? _6329 : _6336;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6352 <= _5458;
        else
            _6352 <= _6349;
    end
    assign f_rx_used = _6352;
    assign _1106 = f_rx_used == _3895;
    assign _1111 = _1106 & _1110;
    assign _1092 = f_rx_sr[0:0];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6401 <= _1933;
        else
            _6401 <= _6398;
    end
    assign _6391 = f_tx_sr[7:1];
    assign _6392 = { vdd,
                     _6391 };
    assign _6387 = f_tx_sr[7:4];
    assign _6388 = { _3388,
                     _6387 };
    assign _6384 = f_tx_sr[7:2];
    assign _6385 = { _3156,
                     _6384 };
    assign _6381 = f_tx_sr[7:1];
    assign _6382 = { vdd,
                     _6381 };
    assign _2974 = f_w_rx_pin[1:0];
    assign _2972 = f_w_rx_op == _3343;
    assign _2975 = _2972 ? _2974 : _3343;
    always @* begin
        case (_2975)
        0:
            _6390 = _6382;
        1:
            _6390 = _6385;
        2:
            _6390 = _6388;
        default:
            _6390 = _1931;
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
    assign _6358 = f_tb_infl ? _3301 : f_tb_ok;
    assign _6360 = _6353 ? _1755 : _6358;
    assign _6362 = _3382 ? _1755 : _6360;
    assign _292 = _6362;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_ok <= _1755;
        else
            f_tb_ok <= _292;
    end
    assign _5820 = f_tb_ok & _2858;
    assign _5821 = ~ _5820;
    assign _5822 = { _5821,
                     _5821 };
    assign _5823 = { _5822,
                     _5822 };
    assign _5824 = { _5823,
                     _5823 };
    assign _6366 = _6353 ? _1755 : f_tb_rd;
    assign _6368 = _6364 ? _1755 : _6366;
    assign _6370 = _3382 ? _1755 : _6368;
    assign _293 = _6370;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_infl <= _1755;
        else
            f_tb_infl <= _293;
    end
    assign _6371 = f_tb_infl ? _3452 : f_tb_q;
    assign _294 = _6371;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_q <= _1933;
        else
            f_tb_q <= _294;
    end
    assign _5825 = f_tb_q | _5824;
    assign _5816 = _1104 ? _1931 : _5814;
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
    assign _295 = _6395;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6398 <= _1933;
        else
            _6398 <= _295;
    end
    assign _6402 = _641 ? _6401 : _6398;
    assign f_tx_sr = _6402;
    assign _1091 = f_tx_sr[0:0];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6419 <= _1933;
        else
            _6419 <= _3424;
    end
    assign _298 = host_cnt_b;
    assign _6413 = _304 + _3649;
    assign _300 = host_cnt_a;
    assign _302 = host_cnt_updown;
    assign _6414 = _302 ? _6413 : _300;
    assign _6411 = _304 - _3649;
    assign _6408 = _780[30:29];
    assign _6406 = _1323[99:98];
    assign _6405 = _1317[99:98];
    assign _6404 = _1311[99:98];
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
            _6415 = _304;
        1:
            _6415 = _6411;
        2:
            _6415 = _6414;
        default:
            _6415 = _298;
        endcase
    end
    assign _6416 = f_act_en ? _6415 : _304;
    assign _303 = _6416;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3424 <= _1933;
        else
            _3424 <= _303;
    end
    assign _6420 = _641 ? _6419 : _3424;
    assign _304 = _6420;
    assign _1090 = _304 == _1933;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7734 <= _1755;
        else
            _7734 <= _7731;
    end
    assign f_tx_head_mark = _5813[8:8];
    assign _7725 = { f_tx_head_mark,
                     _5814 };
    assign _7726 = _7725[8:8];
    assign _1103 = ~ _1102;
    assign _7709 = _570 + _6106;
    assign _7707 = _570 - _6106;
    assign _7710 = _5619 ? _7709 : _7707;
    assign _3626 = _570 == _3895;
    assign _5618 = ~ _3626;
    assign _5615 = ~ _568;
    assign _306 = host_tx_push;
    assign _5616 = _306 & _5615;
    assign _3619 = _565[2:2];
    assign _3618 = _565[0:0];
    assign _3620 = _3618 ^ _3619;
    assign _3621 = _641 & _3620;
    assign _3622 = ~ _3621;
    assign _3614 = _565[2:2];
    assign _3613 = _565[1:1];
    assign _3615 = _3613 ^ _3614;
    assign _3616 = _641 & _3615;
    assign _3617 = ~ _3616;
    assign _3623 = _568 ? _3622 : _3617;
    assign _3610 = _544 & _560;
    assign _3611 = ~ _3610;
    assign _2502 = ~ g_rx_push_0;
    assign _2496 = g_bitpos_0 + _3290;
    assign _2491 = ~ _2404;
    assign g_tx_bit = _2481 & _2489;
    assign _2492 = g_tx_bit & _2491;
    assign _2493 = _2492 & g_data_left_0;
    assign _2494 = _2434 | _2493;
    assign _2497 = _2494 ? _2496 : g_bitpos_0;
    assign _2499 = _2497 == _1763;
    assign _2500 = ~ _2499;
    assign _2462 = ~ _517;
    assign _2461 = _2460 & _560;
    assign _2463 = _2461 & _2462;
    assign _2501 = _2463 & _2500;
    assign _2503 = _2501 & _2502;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2506 <= _1755;
        else
            _2506 <= _2503;
    end
    assign _2448 = _2447 & _517;
    assign _2449 = ~ _2448;
    assign _2439 = g_bitpos_0 == _3132;
    assign _2430 = g_cnt_0[5:0];
    assign _2431 = _2430 < _507;
    assign _2432 = ~ _2431;
    assign _2426 = g_cnt_0[15:6];
    assign _2428 = _2426 == _1767;
    assign _2429 = ~ _2428;
    assign _2433 = _2429 | _2432;
    assign _2410 = ~ g_hunt_0;
    assign _7696 = ~ _2198;
    assign _7697 = _560 & _7696;
    assign _7698 = _7697 | _2465;
    assign _7701 = _7698 ? _1924 : _1925;
    assign _7689 = ~ _2489;
    assign _7690 = _2481 & _7689;
    assign _7691 = _1157 | _7690;
    assign _7692 = _7691 | _7681;
    assign _7694 = _7692 ? _1925 : _7688;
    assign _7675 = g_run_0 + _3290;
    assign _7672 = g_run_0 + _3290;
    assign _7668 = vdd == g_last;
    assign _7666 = g_run_0 == _1763;
    assign _7667 = ~ _7666;
    assign _7669 = _7667 & _7668;
    assign _7673 = _7669 ? _7672 : _3290;
    assign _7664 = _547 == _1925;
    assign _7676 = _7664 ? _7675 : _7673;
    assign _7677 = _7676 == _310;
    assign _7658 = g_run_0 + _3290;
    assign _7654 = gnd == g_last;
    assign _7652 = g_run_0 == _1763;
    assign _7653 = ~ _7652;
    assign _7655 = _7653 & _7654;
    assign _7659 = _7655 ? _7658 : _3290;
    assign _7650 = _547 == _1925;
    assign _7661 = _7650 ? _1763 : _7659;
    assign _7662 = _7661 == _310;
    assign _7678 = _3518 ? _7677 : _7662;
    assign _7679 = _2399 & _7678;
    assign _7680 = ~ _7679;
    assign _7646 = g_left_0 == _6106;
    assign _7644 = g_left_0 == _5458;
    assign _7647 = _6165 ? _7646 : _7644;
    assign _7639 = g_cnt_0 + _7985;
    assign _7640 = _7639 == _2423;
    assign _7637 = g_cnt_0 == _2423;
    assign _7641 = _2425 ? _7640 : _7637;
    assign _7635 = ~ _3527;
    assign _7633 = ~ g_hunt_0;
    assign _7634 = _2396 & _7633;
    assign _7636 = _7634 & _7635;
    assign _7642 = _7636 & _7641;
    assign _7648 = _7642 & _7647;
    assign _7681 = _7648 & _7680;
    assign _7683 = _7681 ? _3156 : _7632;
    assign _7685 = _3527 ? _3343 : _7683;
    assign _7629 = _2489 ? _7627 : _3156;
    assign _7623 = _2008 & _2217;
    assign _7625 = _7623 ? _1925 : g_mode_0;
    assign _7627 = _2467 ? _1925 : _7625;
    assign _7630 = _2481 ? _7629 : _7627;
    assign _6451 = _2489 ? _6450 : _6423;
    assign _6452 = _2481 ? _6451 : _6423;
    assign _307 = _6452;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6423 <= _1755;
        else
            _6423 <= _307;
    end
    assign _6464 = ~ _6450;
    assign _6462 = ~ f_lane0_out;
    assign _6463 = _6450 ? f_lane0_out : _6462;
    always @* begin
        case (_554)
        0:
            _6465 = _6450;
        1:
            _6465 = _6463;
        2:
            _6465 = _6464;
        default:
            _6465 = _6450;
        endcase
    end
    assign _6466 = _2489 ? _6465 : _3301;
    assign _6467 = _2481 ? _6466 : f_lane0_out;
    assign _6459 = ~ _2480;
    assign _6456 = _554 == _1925;
    assign _6453 = ~ _560;
    assign _6454 = _2010 & _6453;
    assign _6457 = _6454 & _6456;
    assign _6458 = _6457 & _2395;
    assign _6460 = _6458 & _6459;
    assign _6468 = _6460 ? _6423 : _6467;
    assign _6470 = _3493 ? _3301 : _6468;
    assign _6472 = _2460 ? _3301 : _6470;
    assign _6474 = _2447 ? _3301 : _6472;
    assign _6476 = _3478 ? _3301 : _6474;
    assign _308 = _6476;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _308;
    end
    assign _3491 = _2210 == f_lane0_out;
    assign _3492 = ~ _3491;
    assign _2359 = _2353 == _1884;
    assign _2356 = _2272 == _2353;
    assign _2347 = _533[15:2];
    assign _2348 = { _3343,
                     _2347 };
    assign _2344 = _533[15:1];
    assign _2345 = { _1755,
                     _2344 };
    assign _2349 = _2345 + _2348;
    assign _2341 = _533[15:1];
    assign _2342 = { _1755,
                     _2341 };
    assign _2339 = _560 & _2219;
    assign _2350 = _2339 ? _2349 : _2342;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2353 <= _1884;
        else
            _2353 <= _2350;
    end
    assign _2354 = g_ph_0 == _2353;
    assign _2338 = ~ _2337;
    assign _2355 = _2338 & _2354;
    assign _2357 = _2331 ? _2356 : _2355;
    assign _2360 = _2229 ? _2359 : _2357;
    assign _7611 = ~ _2311;
    assign _7609 = ~ _3507;
    assign _7607 = ~ _2198;
    assign _7608 = _2219 & _7607;
    assign _7610 = _7608 & _7609;
    assign _7612 = _7610 & _7611;
    assign _7605 = ~ _6146;
    assign _7606 = g_hunt_0 & _7605;
    assign _7613 = _7606 & _7612;
    assign _7614 = _2405 ? _7613 : _7604;
    assign _3525 = _3518 == _3524;
    assign _3526 = ~ _3525;
    assign _310 = host_lane0_stuff_len;
    assign _7596 = g_run_0 + _3290;
    assign _7597 = _3518 ? _7596 : _1763;
    assign _7592 = g_run_0 + _3290;
    assign _7588 = _3518 == g_last;
    assign _7586 = g_run_0 == _1763;
    assign _7587 = ~ _7586;
    assign _7589 = _7587 & _7588;
    assign _7593 = _7589 ? _7592 : _3290;
    assign _7584 = _547 == _1925;
    assign _7598 = _7584 ? _7597 : _7593;
    assign _7599 = _3527 ? _7582 : _7598;
    assign _7578 = g_run_0 + _3290;
    assign _7579 = _6450 ? _7578 : _1763;
    assign _7574 = g_run_0 + _3290;
    assign _6479 = _3527 ? _6478 : _3518;
    assign _6477 = _2489 ? _6450 : g_last;
    assign _6478 = _2481 ? _6477 : g_last;
    assign _6480 = _2396 ? _6479 : _6478;
    assign _6482 = _2447 ? _3301 : _6480;
    assign _311 = _6482;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_last <= vdd;
        else
            g_last <= _311;
    end
    assign _3523 = ~ g_last;
    assign _3520 = _547 == _1924;
    assign _3524 = _3520 ? _3523 : gnd;
    assign _6447 = _6439[7:7];
    assign _6446 = _6439[6:6];
    assign _6445 = _6439[5:5];
    assign _6444 = _6439[4:4];
    assign _6443 = _6439[3:3];
    assign _6442 = _6439[2:2];
    assign _6441 = _6439[1:1];
    assign _6437 = _6429[7:7];
    assign _6436 = _6429[6:6];
    assign _6435 = _6429[5:5];
    assign _6434 = _6429[4:4];
    assign _6433 = _6429[3:3];
    assign _6432 = _6429[2:2];
    assign _6431 = _6429[1:1];
    assign _6430 = _6429[0:0];
    assign _6438 = { _6430,
                     _6431,
                     _6432,
                     _6433,
                     _6434,
                     _6435,
                     _6436,
                     _6437 };
    assign _6439 = _331 ? _6429 : _6438;
    assign _6440 = _6439[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6448 = _6440;
        1:
            _6448 = _6441;
        2:
            _6448 = _6442;
        3:
            _6448 = _6443;
        4:
            _6448 = _6444;
        5:
            _6448 = _6445;
        6:
            _6448 = _6446;
        default:
            _6448 = _6447;
        endcase
    end
    assign _313 = host_lane0_crc_inv;
    assign _315 = host_lane0_init;
    assign _6518 = g_crc[30:0];
    assign _6520 = { _6518,
                     _1755 };
    assign _6511 = g_crc[31:31];
    assign _6512 = _3518 ^ _6511;
    assign _6514 = _6512 ? _317 : _3975;
    assign _6508 = g_crc[30:0];
    assign _6510 = { _6508,
                     _1755 };
    assign _6515 = _6510 ^ _6514;
    assign _6504 = g_cnt_0[5:0];
    assign _6505 = _6504 < _509;
    assign _6506 = ~ _6505;
    assign _6499 = g_cnt_0[15:6];
    assign _6501 = _6499 == _1767;
    assign _6502 = ~ _6501;
    assign _6498 = ~ _537;
    assign _6503 = _6498 | _6502;
    assign _6507 = _6503 | _6506;
    assign _6516 = _6507 ? _6515 : _6497;
    assign _6517 = _2425 ? _6516 : _6497;
    assign _6521 = _6165 ? _6520 : _6517;
    assign _6522 = _2405 ? _6521 : _6497;
    assign _6523 = _3527 ? _6497 : _6522;
    assign _317 = host_lane0_poly;
    assign _6489 = g_crc[31:31];
    assign _6490 = _6450 ^ _6489;
    assign _6492 = _6490 ? _317 : _3975;
    assign _6486 = g_crc[30:0];
    assign _6488 = { _6486,
                     _1755 };
    assign _6493 = _6488 ^ _6492;
    assign _6483 = g_crc[30:0];
    assign _6485 = { _6483,
                     _1755 };
    assign _6494 = g_data_left_0 ? _6493 : _6485;
    assign _6495 = _2404 ? g_crc : _6494;
    assign _6496 = _2489 ? _6495 : g_crc;
    assign _6497 = _2481 ? _6496 : g_crc;
    assign _6524 = _2396 ? _6523 : _6497;
    assign _6525 = _2447 ? _315 : _6524;
    assign _6527 = _3478 ? _3975 : _6525;
    assign _318 = _6527;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_crc <= _3975;
        else
            g_crc <= _318;
    end
    assign _6169 = g_crc[31:31];
    assign _6170 = _6169 ^ _313;
    assign _6449 = g_data_left_0 ? _6448 : _6170;
    assign _6450 = _2404 ? _3524 : _6449;
    assign _7570 = _6450 == g_last;
    assign _7568 = g_run_0 == _1763;
    assign _7569 = ~ _7568;
    assign _7571 = _7569 & _7570;
    assign _7575 = _7571 ? _7574 : _3290;
    assign _7566 = _547 == _1925;
    assign _7580 = _7566 ? _7579 : _7575;
    assign _7581 = _2489 ? _7580 : g_run_0;
    assign _2392 = f_strobes[7:7];
    assign _2391 = f_strobes[6:6];
    assign _2390 = f_strobes[5:5];
    assign _2389 = f_strobes[4:4];
    assign _2388 = f_strobes[3:3];
    assign _2387 = f_strobes[2:2];
    assign _2386 = f_strobes[1:1];
    assign _5275 = ~ _2800;
    assign _5268 = _2801 & _5267;
    assign _6528 = _5268 ? _2809 : g_ck_slot;
    assign _5261 = _3565 | _2780;
    assign _5262 = _5261 | _2767;
    assign _5263 = _5262 | _3550;
    assign _6530 = _5263 ? _1755 : _6528;
    assign _319 = _6530;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_ck_slot <= _1755;
        else
            g_ck_slot <= _319;
    end
    assign _7227 = ~ _2524;
    assign _7228 = _475 & _7227;
    assign _7229 = _7228 | _2785;
    assign _7232 = _7229 ? _1924 : _1925;
    assign _7220 = ~ _2809;
    assign _7221 = _2801 & _7220;
    assign _7222 = _1191 | _7221;
    assign _7223 = _7222 | _7212;
    assign _7225 = _7223 ? _1925 : _7219;
    assign _7206 = g_run + _3290;
    assign _7203 = g_run + _3290;
    assign _7199 = vdd == g_last_0;
    assign _7197 = g_run == _1763;
    assign _7198 = ~ _7197;
    assign _7200 = _7198 & _7199;
    assign _7204 = _7200 ? _7203 : _3290;
    assign _7195 = _457 == _1925;
    assign _7207 = _7195 ? _7206 : _7204;
    assign _7208 = _7207 == _325;
    assign _7189 = g_run + _3290;
    assign _7185 = gnd == g_last_0;
    assign _7183 = g_run == _1763;
    assign _7184 = ~ _7183;
    assign _7186 = _7184 & _7185;
    assign _7190 = _7186 ? _7189 : _3290;
    assign _7181 = _457 == _1925;
    assign _7192 = _7181 ? _1763 : _7190;
    assign _7193 = _7192 == _325;
    assign _7209 = _3590 ? _7208 : _7193;
    assign _7210 = _2719 & _7209;
    assign _7211 = ~ _7210;
    assign _7177 = g_left == _6106;
    assign _7175 = g_left == _5458;
    assign _7178 = _6083 ? _7177 : _7175;
    assign _7170 = g_cnt + _7985;
    assign _7171 = _7170 == _2743;
    assign _7168 = g_cnt == _2743;
    assign _7172 = _2745 ? _7171 : _7168;
    assign _7166 = ~ _3599;
    assign _7164 = ~ g_hunt;
    assign _7165 = _2716 & _7164;
    assign _7167 = _7165 & _7166;
    assign _7173 = _7167 & _7172;
    assign _7179 = _7173 & _7178;
    assign _7212 = _7179 & _7211;
    assign _7214 = _7212 ? _3156 : _7163;
    assign _7216 = _3599 ? _3343 : _7214;
    assign _7160 = _2809 ? _7158 : _3156;
    assign _7154 = _2059 & _2543;
    assign _7156 = _7154 ? _1925 : g_mode;
    assign _7158 = _2787 ? _1925 : _7156;
    assign _7161 = _2801 ? _7160 : _7158;
    assign _6561 = _2809 ? _6560 : _6533;
    assign _6562 = _2801 ? _6561 : _6533;
    assign _320 = _6562;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6533 <= _1755;
        else
            _6533 <= _320;
    end
    assign _6574 = ~ _6560;
    assign _6572 = ~ f_lane1_out;
    assign _6573 = _6560 ? f_lane1_out : _6572;
    always @* begin
        case (_460)
        0:
            _6575 = _6560;
        1:
            _6575 = _6573;
        2:
            _6575 = _6574;
        default:
            _6575 = _6560;
        endcase
    end
    assign _6576 = _2809 ? _6575 : _3301;
    assign _6577 = _2801 ? _6576 : f_lane1_out;
    assign _6569 = ~ _2800;
    assign _6566 = _460 == _1925;
    assign _6563 = ~ _475;
    assign _6564 = _2061 & _6563;
    assign _6567 = _6564 & _6566;
    assign _6568 = _6567 & _2715;
    assign _6570 = _6568 & _6569;
    assign _6578 = _6570 ? _6533 : _6577;
    assign _6580 = _3565 ? _3301 : _6578;
    assign _6582 = _2780 ? _3301 : _6580;
    assign _6584 = _2767 ? _3301 : _6582;
    assign _6586 = _3550 ? _3301 : _6584;
    assign _321 = _6586;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _321;
    end
    assign _3563 = _2536 == f_lane1_out;
    assign _3564 = ~ _3563;
    assign _3557 = _460 == _1925;
    assign _3558 = ~ _3557;
    assign _3554 = ~ _465;
    assign _323 = host_lane1_readback;
    assign _3551 = ~ _475;
    assign _3552 = _2061 & _3551;
    assign _3553 = _3552 & _323;
    assign _3555 = _3553 & _3554;
    assign _3559 = _3555 & _3558;
    assign _3560 = _3559 & _2715;
    assign _3565 = _3560 & _3564;
    assign _7163 = _3565 ? _3343 : _7161;
    assign _2682 = _2676 == _1884;
    assign _2679 = _2595 == _2676;
    assign _2670 = _443[15:2];
    assign _2671 = { _3343,
                     _2670 };
    assign _2667 = _443[15:1];
    assign _2668 = { _1755,
                     _2667 };
    assign _2672 = _2668 + _2671;
    assign _2664 = _443[15:1];
    assign _2665 = { _1755,
                     _2664 };
    assign _2662 = _475 & _2545;
    assign _2673 = _2662 ? _2672 : _2665;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2676 <= _1884;
        else
            _2676 <= _2673;
    end
    assign _2677 = g_ph == _2676;
    assign _2661 = ~ _2660;
    assign _2678 = _2661 & _2677;
    assign _2680 = _2654 ? _2679 : _2678;
    assign _2683 = _2555 ? _2682 : _2680;
    assign _7146 = ~ _2634;
    assign _7144 = ~ _3579;
    assign _7142 = ~ _2524;
    assign _7143 = _2545 & _7142;
    assign _7145 = _7143 & _7144;
    assign _7147 = _7145 & _7146;
    assign _7140 = ~ _6054;
    assign _7141 = g_hunt & _7140;
    assign _7148 = _7141 & _7147;
    assign _7149 = _2725 ? _7148 : _7139;
    assign _3597 = _3590 == _3596;
    assign _3598 = ~ _3597;
    assign _325 = host_lane1_stuff_len;
    assign _7131 = g_run + _3290;
    assign _7132 = _3590 ? _7131 : _1763;
    assign _7127 = g_run + _3290;
    assign _7123 = _3590 == g_last_0;
    assign _7121 = g_run == _1763;
    assign _7122 = ~ _7121;
    assign _7124 = _7122 & _7123;
    assign _7128 = _7124 ? _7127 : _3290;
    assign _7119 = _457 == _1925;
    assign _7133 = _7119 ? _7132 : _7128;
    assign _7134 = _3599 ? _7117 : _7133;
    assign _7113 = g_run + _3290;
    assign _7114 = _6560 ? _7113 : _1763;
    assign _7109 = g_run + _3290;
    assign _6589 = _3599 ? _6588 : _3590;
    assign _6587 = _2809 ? _6560 : g_last_0;
    assign _6588 = _2801 ? _6587 : g_last_0;
    assign _6590 = _2716 ? _6589 : _6588;
    assign _6592 = _2767 ? _3301 : _6590;
    assign _326 = _6592;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_last_0 <= vdd;
        else
            g_last_0 <= _326;
    end
    assign _3595 = ~ g_last_0;
    assign _3592 = _457 == _1924;
    assign _3596 = _3592 ? _3595 : gnd;
    assign _6557 = _6549[7:7];
    assign _6556 = _6549[6:6];
    assign _6555 = _6549[5:5];
    assign _6554 = _6549[4:4];
    assign _6553 = _6549[3:3];
    assign _6552 = _6549[2:2];
    assign _6551 = _6549[1:1];
    assign _6547 = _6539[7:7];
    assign _6546 = _6539[6:6];
    assign _6545 = _6539[5:5];
    assign _6544 = _6539[4:4];
    assign _6543 = _6539[3:3];
    assign _6542 = _6539[2:2];
    assign _6541 = _6539[1:1];
    assign _6596 = _2071 ? _3452 : _6595;
    assign _327 = _6596;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6595 <= _1933;
        else
            _6595 <= _327;
    end
    assign _328 = _6595;
    assign _5810 = _5622 == _5202;
    assign _5811 = _5619 & _5810;
    assign _5808 = 9'b000000000;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5812 <= _5808;
        else
            if (_5811)
                _5812 <= _5612;
    end
    assign _5804 = _5622 == _5196;
    assign _5805 = _5619 & _5804;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5806 <= _5808;
        else
            if (_5805)
                _5806 <= _5612;
    end
    assign _5798 = _5622 == _5190;
    assign _5799 = _5619 & _5798;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5800 <= _5808;
        else
            if (_5799)
                _5800 <= _5612;
    end
    assign _5792 = _5622 == _5184;
    assign _5793 = _5619 & _5792;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5794 <= _5808;
        else
            if (_5793)
                _5794 <= _5612;
    end
    assign _5786 = _5622 == _5178;
    assign _5787 = _5619 & _5786;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5788 <= _5808;
        else
            if (_5787)
                _5788 <= _5612;
    end
    assign _5780 = _5622 == _5172;
    assign _5781 = _5619 & _5780;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5782 <= _5808;
        else
            if (_5781)
                _5782 <= _5612;
    end
    assign _5774 = _5622 == _5166;
    assign _5775 = _5619 & _5774;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5776 <= _5808;
        else
            if (_5775)
                _5776 <= _5612;
    end
    assign _5768 = _5622 == _5160;
    assign _5769 = _5619 & _5768;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5770 <= _5808;
        else
            if (_5769)
                _5770 <= _5612;
    end
    assign _5762 = _5622 == _5154;
    assign _5763 = _5619 & _5762;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5764 <= _5808;
        else
            if (_5763)
                _5764 <= _5612;
    end
    assign _5756 = _5622 == _5148;
    assign _5757 = _5619 & _5756;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5758 <= _5808;
        else
            if (_5757)
                _5758 <= _5612;
    end
    assign _5750 = _5622 == _5142;
    assign _5751 = _5619 & _5750;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5752 <= _5808;
        else
            if (_5751)
                _5752 <= _5612;
    end
    assign _5744 = _5622 == _5136;
    assign _5745 = _5619 & _5744;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5746 <= _5808;
        else
            if (_5745)
                _5746 <= _5612;
    end
    assign _5738 = _5622 == _5130;
    assign _5739 = _5619 & _5738;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5740 <= _5808;
        else
            if (_5739)
                _5740 <= _5612;
    end
    assign _5732 = _5622 == _5124;
    assign _5733 = _5619 & _5732;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5734 <= _5808;
        else
            if (_5733)
                _5734 <= _5612;
    end
    assign _5726 = _5622 == _5118;
    assign _5727 = _5619 & _5726;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5728 <= _5808;
        else
            if (_5727)
                _5728 <= _5612;
    end
    assign _5720 = _5622 == _5112;
    assign _5721 = _5619 & _5720;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5722 <= _5808;
        else
            if (_5721)
                _5722 <= _5612;
    end
    assign _5714 = _5622 == _5106;
    assign _5715 = _5619 & _5714;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5716 <= _5808;
        else
            if (_5715)
                _5716 <= _5612;
    end
    assign _5708 = _5622 == _5100;
    assign _5709 = _5619 & _5708;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5710 <= _5808;
        else
            if (_5709)
                _5710 <= _5612;
    end
    assign _5702 = _5622 == _5094;
    assign _5703 = _5619 & _5702;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5704 <= _5808;
        else
            if (_5703)
                _5704 <= _5612;
    end
    assign _5696 = _5622 == _5088;
    assign _5697 = _5619 & _5696;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5698 <= _5808;
        else
            if (_5697)
                _5698 <= _5612;
    end
    assign _5690 = _5622 == _5082;
    assign _5691 = _5619 & _5690;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5692 <= _5808;
        else
            if (_5691)
                _5692 <= _5612;
    end
    assign _5684 = _5622 == _5076;
    assign _5685 = _5619 & _5684;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5686 <= _5808;
        else
            if (_5685)
                _5686 <= _5612;
    end
    assign _5678 = _5622 == _5070;
    assign _5679 = _5619 & _5678;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5680 <= _5808;
        else
            if (_5679)
                _5680 <= _5612;
    end
    assign _5672 = _5622 == _5064;
    assign _5673 = _5619 & _5672;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5674 <= _5808;
        else
            if (_5673)
                _5674 <= _5612;
    end
    assign _5666 = _5622 == _5058;
    assign _5667 = _5619 & _5666;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5668 <= _5808;
        else
            if (_5667)
                _5668 <= _5612;
    end
    assign _5660 = _5622 == _5052;
    assign _5661 = _5619 & _5660;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5662 <= _5808;
        else
            if (_5661)
                _5662 <= _5612;
    end
    assign _5654 = _5622 == _5046;
    assign _5655 = _5619 & _5654;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5656 <= _5808;
        else
            if (_5655)
                _5656 <= _5612;
    end
    assign _5648 = _5622 == _5040;
    assign _5649 = _5619 & _5648;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5650 <= _5808;
        else
            if (_5649)
                _5650 <= _5612;
    end
    assign _5642 = _5622 == _5034;
    assign _5643 = _5619 & _5642;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5644 <= _5808;
        else
            if (_5643)
                _5644 <= _5612;
    end
    assign _5636 = _5622 == _5028;
    assign _5637 = _5619 & _5636;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5638 <= _5808;
        else
            if (_5637)
                _5638 <= _5612;
    end
    assign _5630 = _5622 == _4378;
    assign _5631 = _5619 & _5630;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5632 <= _5808;
        else
            if (_5631)
                _5632 <= _5612;
    end
    assign _6598 = _5622 + _4378;
    assign _6599 = _5619 ? _6598 : _5622;
    assign _329 = _6599;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5622 <= _4376;
        else
            _5622 <= _329;
    end
    assign _5624 = _5622 == _4376;
    assign _5625 = _5619 & _5624;
    assign _6651 = g_byte[7:1];
    assign _6652 = { _3518,
                     _6651 };
    assign _6649 = g_byte[6:0];
    assign _6650 = { _6649,
                     _3518 };
    assign _331 = host_lane0_lsb_first;
    assign _6653 = _331 ? _6652 : _6650;
    assign _6654 = _2434 ? _6653 : _6648;
    assign _6655 = _2425 ? _6654 : _6648;
    assign _6656 = _2405 ? _6655 : _6648;
    assign _6657 = _3527 ? _6648 : _6656;
    assign _3451 = _598[127:120];
    assign _3450 = _598[119:112];
    assign _3449 = _598[111:104];
    assign _3448 = _598[103:96];
    assign _3447 = _598[95:88];
    assign _3446 = _598[87:80];
    assign _3445 = _598[79:72];
    assign _3444 = _598[71:64];
    assign _3443 = _598[63:56];
    assign _3442 = _598[55:48];
    assign _3441 = _598[47:40];
    assign _3440 = _598[39:32];
    assign _3439 = _598[31:24];
    assign _3438 = _598[23:16];
    assign _3437 = _598[15:8];
    assign _3436 = _598[7:0];
    assign _2150 = f_pkt_addr0[11:0];
    assign _6600 = f_pkt_addr0[11:0];
    assign _6601 = f_pkt_acc0 ? _6600 : f_pkt_wa0;
    assign _332 = _6601;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wa0 <= _1940;
        else
            f_pkt_wa0 <= _332;
    end
    assign _2151 = f_pkt_tx_req0 ? _2150 : f_pkt_wa0;
    assign _2144 = f_pkt_addr1[11:0];
    assign _6602 = f_pkt_addr1[11:0];
    assign _6603 = f_pkt_acc1 ? _6602 : f_pkt_wa1;
    assign _333 = _6603;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wa1 <= _1940;
        else
            f_pkt_wa1 <= _333;
    end
    assign _2145 = f_pkt_tx_req1 ? _2144 : f_pkt_wa1;
    assign _6604 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _334 = _6604;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_wa <= _1940;
        else
            f_tb_wa <= _334;
    end
    assign _2139 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _2887 = ~ f_sweeping;
    assign _336 = host_pkt_addr;
    assign _2880 = { gnd,
                     _336 };
    assign _2881 = _2880 < _2037;
    assign _2882 = _338 & _2881;
    assign _338 = host_pkt_we;
    assign _6605 = _2888 ? _338 : _2915;
    assign _339 = _6605;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2915 <= _1755;
        else
            _2915 <= _339;
    end
    assign _6606 = ~ _2915;
    assign _6607 = f_pkt_gh & _6606;
    assign _340 = _6607;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3429 <= _1755;
        else
            _3429 <= _340;
    end
    assign _2907 = ~ f_tb_rv;
    assign _2905 = ~ f_tb_wv;
    assign _2906 = _2872 & _2905;
    assign _2908 = _2906 & _2907;
    assign f_pkt_gh = _2908 & f_pkt_host_v;
    assign _6610 = f_pkt_gh ? _1755 : f_pkt_host_v;
    assign _6612 = _2888 ? _3301 : _6610;
    assign _6614 = f_spec_we ? _1755 : _6612;
    assign _341 = _6614;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_host_v <= _1755;
        else
            f_pkt_host_v <= _341;
    end
    assign _6615 = f_pkt_host_v | _3429;
    assign _342 = _6615;
    assign _2883 = _342 | _2882;
    assign _2884 = _344 & _2883;
    assign _2885 = ~ _2884;
    assign _344 = host_pkt_req;
    assign _2886 = _344 & _2885;
    assign _2888 = _2886 & _2887;
    assign _6616 = _2888 ? _336 : _2104;
    assign _345 = _6616;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2104 <= _1940;
        else
            _2104 <= _345;
    end
    assign _2921 = ~ f_tb_wv;
    assign _2922 = _2872 & _2921;
    assign f_tb_rd = _2922 & f_tb_rv;
    assign _6618 = f_tb_rd ? _1755 : f_tb_rv;
    assign _6620 = _6353 ? _3301 : _6618;
    assign _6363 = f_stop_me | _622;
    assign _6364 = _2858 & _6363;
    assign _6622 = _6364 ? _1755 : _6620;
    assign _6623 = _3382 ? _572 : _6622;
    assign _346 = _6623;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_rv <= _1755;
        else
            f_tb_rv <= _346;
    end
    assign _6635 = f_tb_wr ? _1755 : f_tb_wv;
    assign _2870 = f_pkt_tx_req1 | _2092;
    assign _2871 = ~ _2870;
    assign _2867 = f_pkt_tx_req0 | _2046;
    assign _2868 = ~ _2867;
    assign _2869 = _2000 & _2868;
    assign _2872 = _2869 & _2871;
    assign f_tb_wr = _2872 & f_tb_wv;
    assign _2866 = ~ f_tb_wv;
    assign _2874 = _2866 | f_tb_wr;
    assign _2128 = 4'b0101;
    assign _2129 = _348 < _2128;
    assign _2130 = ~ _2129;
    assign _2125 = 4'b0110;
    assign _2126 = _348 < _2125;
    assign _2127 = ~ _2126;
    assign _2122 = 4'b0111;
    assign _2123 = _348 < _2122;
    assign _2124 = ~ _2123;
    assign _2119 = 4'b1000;
    assign _2120 = _348 < _2119;
    assign _2121 = ~ _2120;
    assign _2116 = 4'b1001;
    assign _2117 = _348 < _2116;
    assign _2118 = ~ _2117;
    assign _2113 = 4'b1010;
    assign _2114 = _348 < _2113;
    assign _2115 = ~ _2114;
    assign _2110 = 4'b1011;
    assign _348 = host_tbl_size;
    assign _2111 = _348 < _2110;
    assign _2112 = ~ _2111;
    assign _2132 = { _2112,
                     _2115,
                     _2118,
                     _2121,
                     _2124,
                     _2127,
                     _2130,
                     _3388 };
    assign _2108 = 11'b00000000000;
    assign _6626 = f_tb_ptr[2:0];
    assign _6627 = { _6626,
                     f_rx_sr };
    assign _6624 = 11'b00000000001;
    assign _6625 = f_tb_ptr + _6624;
    assign _6628 = f_tb_addr ? _6627 : _6625;
    assign _6630 = f_tb_home ? _2108 : _6628;
    assign _3146 = f_w_rx_pin[1:0];
    assign _3148 = _3146 == _1925;
    assign f_tb_addr = _3028 & _3148;
    assign _3142 = f_w_rx_pin[1:0];
    assign _3144 = _3142 == _1924;
    assign f_tb_home = _3028 & _3144;
    assign _3150 = f_tb_home | f_tb_addr;
    assign _3151 = _3150 | f_tb_load;
    assign _3152 = _3151 | f_tb_store;
    assign _6353 = _3152 & _2858;
    assign _6631 = _6353 ? _6630 : f_tb_ptr;
    assign _3382 = f_start_ok & _2858;
    assign _6633 = _3382 ? _2108 : _6631;
    assign _349 = _6633;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_ptr <= _2108;
        else
            f_tb_ptr <= _349;
    end
    assign _2133 = f_tb_ptr & _2132;
    assign _2134 = { gnd,
                     _2133 };
    assign _351 = host_tbl_base;
    assign _2106 = { _351,
                     _3263 };
    assign f_tb_addr_now = _2106 | _2134;
    assign _2862 = { gnd,
                     f_tb_addr_now };
    assign _2863 = _2862 < _2037;
    assign _2864 = ~ _2863;
    assign _353 = host_tbl_ro;
    assign _2860 = ~ _353;
    assign _2855 = _565[4:4];
    assign _2856 = _2855 ^ f_slot;
    assign _2857 = _641 & _2856;
    assign _2858 = ~ _2857;
    assign _2859 = f_tb_store & _2858;
    assign _2861 = _2859 & _2860;
    assign _2865 = _2861 & _2864;
    assign f_tb_acc = _2865 & _2874;
    assign _6637 = f_tb_acc ? _3301 : _6635;
    assign _6639 = f_spec_we ? _1755 : _6637;
    assign _354 = _6639;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_tb_wv <= _1755;
        else
            f_tb_wv <= _354;
    end
    assign _2101 = f_tb_wv | f_tb_rv;
    assign _2140 = _2101 ? _2139 : _2104;
    assign _2146 = f_pkt_g1 ? _2145 : _2140;
    assign _2152 = f_pkt_g0 ? _2151 : _2146;
    assign _6640 = _2152[3:0];
    assign _355 = _6640;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3435 <= _3263;
        else
            _3435 <= _355;
    end
    always @* begin
        case (_3435)
        0:
            _3452 = _3436;
        1:
            _3452 = _3437;
        2:
            _3452 = _3438;
        3:
            _3452 = _3439;
        4:
            _3452 = _3440;
        5:
            _3452 = _3441;
        6:
            _3452 = _3442;
        7:
            _3452 = _3443;
        8:
            _3452 = _3444;
        9:
            _3452 = _3445;
        10:
            _3452 = _3446;
        11:
            _3452 = _3447;
        12:
            _3452 = _3448;
        13:
            _3452 = _3449;
        14:
            _3452 = _3450;
        default:
            _3452 = _3451;
        endcase
    end
    assign _6644 = _2020 ? _3452 : _6643;
    assign _356 = _6644;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6643 <= _1933;
        else
            _6643 <= _356;
    end
    assign _357 = _6643;
    assign _6424 = ~ _560;
    assign _6425 = _544 & _6424;
    assign _6426 = _6425 ? _357 : _5814;
    assign _6428 = _3178 ? _1931 : _6426;
    assign _6429 = _3166 ? _6428 : g_byte;
    assign _6645 = g_data_left_0 ? _6429 : g_byte;
    assign _6646 = _2404 ? g_byte : _6645;
    assign _6647 = _2489 ? _6646 : g_byte;
    assign _6648 = _2481 ? _6647 : g_byte;
    assign _6658 = _2396 ? _6657 : _6648;
    assign _358 = _6658;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_byte <= _1933;
        else
            g_byte <= _358;
    end
    assign _6666 = _6665 ? g_byte_0 : _6663;
    assign _6664 = _6660 ? g_byte_0 : _6663;
    assign _6667 = _3675 ? _6666 : _6664;
    assign _359 = _6667;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6663 <= _1933;
        else
            _6663 <= _359;
    end
    assign _6772 = _3656 ? _6663 : g_byte_0;
    assign _6675 = _6674 ? f_eng_d : _6672;
    assign _6673 = _6669 ? f_eng_d : _6672;
    assign _6676 = _3718 ? _6675 : _6673;
    assign _6677 = _376 ? _6672 : _6676;
    assign _360 = _6677;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6672 <= _1933;
        else
            _6672 <= _360;
    end
    assign _5598 = f_rx_sr[0:0];
    assign _5600 = { _5598,
                     _1920 };
    assign _5596 = f_rx_sr[7:7];
    assign _5597 = { _1920,
                     _5596 };
    assign _5601 = f_rx_msb ? _5600 : _5597;
    assign _5591 = f_rx_sr[1:0];
    assign _5593 = { _5591,
                     _5458 };
    assign _5589 = f_rx_sr[7:6];
    assign _5590 = { _5458,
                     _5589 };
    assign _5594 = f_rx_msb ? _5593 : _5590;
    assign _5584 = f_rx_sr[2:0];
    assign _5586 = { _5584,
                     _4376 };
    assign _5582 = f_rx_sr[7:5];
    assign _5583 = { _4376,
                     _5582 };
    assign _5587 = f_rx_msb ? _5586 : _5583;
    assign _5577 = f_rx_sr[3:0];
    assign _5579 = { _5577,
                     _3263 };
    assign _5575 = f_rx_sr[7:4];
    assign _5576 = { _3263,
                     _5575 };
    assign _5580 = f_rx_msb ? _5579 : _5576;
    assign _5570 = f_rx_sr[4:0];
    assign _5572 = { _5570,
                     _1763 };
    assign _5568 = f_rx_sr[7:3];
    assign _5569 = { _1763,
                     _5568 };
    assign _5573 = f_rx_msb ? _5572 : _5569;
    assign _5563 = f_rx_sr[5:0];
    assign _5565 = { _5563,
                     _3343 };
    assign _5561 = f_rx_sr[7:2];
    assign _5562 = { _3343,
                     _5561 };
    assign _5566 = f_rx_msb ? _5565 : _5562;
    assign _5556 = f_rx_sr[6:0];
    assign _5558 = { _5556,
                     _1755 };
    assign _5554 = f_rx_sr[7:1];
    assign _5555 = { _1755,
                     _5554 };
    assign _5559 = f_rx_msb ? _5558 : _5555;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6692 <= _1755;
        else
            _6692 <= _6689;
    end
    assign _6681 = f_a_rx_op == _1925;
    assign _6683 = _6681 ? _3301 : f_rx_msb;
    assign _6679 = f_a_rx_op == _1924;
    assign _6685 = _6679 ? _1755 : _6683;
    assign _6686 = f_act_en ? _6685 : f_rx_msb;
    assign _361 = _6686;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6689 <= _1755;
        else
            _6689 <= _361;
    end
    assign _6693 = _641 ? _6692 : _6689;
    assign f_rx_msb = _6693;
    assign _5552 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5550 = f_rx_n[2:0];
    assign _5551 = _1763 - _5550;
    always @* begin
        case (_5551)
        0:
            _5602 = _5552;
        1:
            _5602 = _5559;
        2:
            _5602 = _5566;
        3:
            _5602 = _5573;
        4:
            _5602 = _5580;
        5:
            _5602 = _5587;
        6:
            _5602 = _5594;
        default:
            _5602 = _5601;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6721 <= _1933;
        else
            _6721 <= _6718;
    end
    assign _6711 = _6273[3:0];
    assign _6710 = f_rx_sr[3:0];
    assign _6712 = { _6710,
                     _6711 };
    assign _6708 = _6273[1:0];
    assign _6707 = f_rx_sr[5:0];
    assign _6709 = { _6707,
                     _6708 };
    assign _6705 = _6273[0:0];
    assign _6704 = f_rx_sr[6:0];
    assign _6706 = { _6704,
                     _6705 };
    always @* begin
        case (_6267)
        0:
            _6713 = _6706;
        1:
            _6713 = _6709;
        2:
            _6713 = _6712;
        default:
            _6713 = _6273;
        endcase
    end
    assign _6701 = f_rx_sr[7:4];
    assign _6700 = _6273[3:0];
    assign _6702 = { _6700,
                     _6701 };
    assign _6698 = f_rx_sr[7:2];
    assign _6697 = _6273[1:0];
    assign _6699 = { _6697,
                     _6698 };
    assign _6695 = f_rx_sr[7:1];
    always @* begin
        case (_6267)
        0:
            _6272 = _3649;
        1:
            _6272 = _2977;
        2:
            _6272 = _2978;
        default:
            _6272 = _1931;
        endcase
    end
    assign _6255 = _6253[7:4];
    assign _6256 = { _3263,
                     _6255 };
    assign _6251 = _6249[7:2];
    assign _6252 = { _3343,
                     _6251 };
    assign _6247 = _6245[7:1];
    assign _6248 = { _1755,
                     _6247 };
    assign _364 = host_rx_inv;
    assign _6242 = { _364,
                     _364 };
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
    assign _6694 = _6273[0:0];
    assign _6696 = { _6694,
                     _6695 };
    always @* begin
        case (_6267)
        0:
            _6703 = _6696;
        1:
            _6703 = _6699;
        2:
            _6703 = _6702;
        default:
            _6703 = _6273;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6714 = f_rx_sr;
        1:
            _6714 = _6703;
        2:
            _6714 = _6713;
        default:
            _6714 = f_rx_sr;
        endcase
    end
    assign _6715 = f_act_en ? _6714 : f_rx_sr;
    assign _365 = _6715;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6718 <= _1933;
        else
            _6718 <= _365;
    end
    assign _6722 = _641 ? _6721 : _6718;
    assign f_rx_sr = _6722;
    assign _5603 = f_partial ? _5602 : f_rx_sr;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_eng_d <= _1933;
        else
            f_eng_d <= _5603;
    end
    assign _6674 = f_eng_wait & f_eng_push;
    assign _6762 = _6674 ? f_eng_wait : _1755;
    assign _6668 = ~ f_eng_wait;
    assign _6669 = _6668 & f_eng_push;
    assign _6760 = _6669 ? _3301 : f_eng_wait;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6749 <= _3263;
        else
            _6749 <= _6746;
    end
    assign _6738 = _6736[3:0];
    assign _6265 = _368[4:3];
    assign _368 = host_rx_group;
    assign _6262 = _368[2:0];
    assign _6238 = _6237[2:0];
    assign _6263 = _6238 == _6262;
    assign _6266 = _6263 ? _6265 : _3343;
    assign _6236 = _370[39:35];
    assign _6235 = _370[34:30];
    assign _6234 = _370[29:25];
    assign _6233 = _370[24:20];
    assign _6232 = _370[19:15];
    assign _6231 = _370[14:10];
    assign _6230 = _370[9:5];
    assign _370 = host_rx_map;
    assign _6229 = _370[4:0];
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
    assign _6260 = _6258 == _3343;
    assign _6261 = ~ _6260;
    assign _6267 = _6261 ? _6258 : _6266;
    always @* begin
        case (_6267)
        0:
            _6735 = _4378;
        1:
            _6735 = _5028;
        2:
            _6735 = _5040;
        default:
            _6735 = _5064;
        endcase
    end
    assign _6730 = { gnd,
                     f_rx_n };
    assign _6736 = _6730 + _6735;
    assign _6737 = _5064 < _6736;
    assign _6740 = _6737 ? _2119 : _6738;
    assign _6726 = f_a_rx_op == _3156;
    assign _6728 = _6726 ? _3263 : f_rx_n;
    assign _6724 = f_a_rx_op == _1925;
    assign _6741 = _6724 ? _6740 : _6728;
    assign _6723 = f_a_rx_op == _1924;
    assign _6742 = _6723 ? _6740 : _6741;
    assign _6743 = f_act_en ? _6742 : f_rx_n;
    assign _371 = _6743;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6746 <= _3263;
        else
            _6746 <= _371;
    end
    assign _6750 = _641 ? _6749 : _6746;
    assign f_rx_n = _6750;
    assign _3056 = f_rx_n == _3263;
    assign _3057 = ~ _3056;
    assign _3052 = f_w_rx_pin[0:0];
    assign _3051 = ~ f_entry_now;
    assign f_partial = _3051 & _3052;
    assign _3054 = ~ f_partial;
    assign _3058 = _3054 | _3057;
    assign _2852 = f_w_rx_op == _3156;
    assign _2844 = f_w_rx_pin[2:2];
    assign _2845 = _572 & _2844;
    assign _2853 = _2845 & _2852;
    assign f_tb_store = _2853 & _1901;
    assign _3049 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _3343 : f_w_rx_op;
    assign _3047 = f_a_rx_op == _3156;
    assign _3048 = f_act_en & _3047;
    assign _3050 = _3048 & _3049;
    assign _3059 = _3050 & _3058;
    assign _3708 = _3059 & _1110;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_eng_push <= _1755;
        else
            f_eng_push <= _3708;
    end
    assign _3717 = f_eng_wait | f_eng_push;
    assign _3714 = _3656 | _3671;
    assign _3715 = ~ _3714;
    assign _3713 = ~ _3624;
    assign _3716 = _3713 & _3715;
    assign _3718 = _3716 & _3717;
    assign _6763 = _3718 ? _6762 : _6760;
    assign _1107 = _565[1:1];
    assign _1108 = _1107 ^ f_slot;
    assign _1109 = _641 & _1108;
    assign _1110 = ~ _1109;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6757 <= _1755;
        else
            _6757 <= _1110;
    end
    assign _374 = host_rx_commit;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6753 <= _1755;
        else
            _6753 <= f_viol_now;
    end
    assign _375 = _6753;
    assign _6754 = _375 & _374;
    assign _6758 = _6754 & _6757;
    assign _376 = _6758;
    assign _6765 = _376 ? _1755 : _6763;
    assign _377 = _6765;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_eng_wait <= _1755;
        else
            f_eng_wait <= _377;
    end
    assign _6771 = f_eng_wait ? _6672 : f_eng_d;
    assign _6665 = _3656 & _3671;
    assign _6769 = _6665 ? _3656 : _1755;
    assign _3666 = _565[3:3];
    assign _3665 = _565[0:0];
    assign _3667 = _3665 ^ _3666;
    assign _3668 = _641 & _3667;
    assign _3669 = ~ _3668;
    assign _3661 = _565[3:3];
    assign _3660 = _565[1:1];
    assign _3662 = _3660 ^ _3661;
    assign _3663 = _641 & _3662;
    assign _3664 = ~ _3663;
    assign _3670 = _568 ? _3669 : _3664;
    assign _3657 = _454 & _475;
    assign _3658 = ~ _3657;
    assign _3659 = _2827 & _3658;
    assign _3671 = _3659 & _3670;
    assign _6659 = ~ _3656;
    assign _6660 = _6659 & _3671;
    assign _6767 = _6660 ? _3301 : _3656;
    assign _6770 = _3675 ? _6769 : _6767;
    assign _378 = _6770;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3656 <= _1755;
        else
            _3656 <= _378;
    end
    assign _3674 = _3656 | _3671;
    assign _3673 = ~ _3624;
    assign _3675 = _3673 & _3674;
    assign _6773 = _3675 ? _6772 : _6771;
    assign _6774 = _3624 ? g_byte : _6773;
    assign _379 = _6774;
    assign _380 = _379;
    assign _5611 = { gnd,
                     _380 };
    assign _382 = host_tx_data;
    assign _384 = host_tx_mark;
    assign _5610 = { _384,
                     _382 };
    assign _5612 = _569 ? _5611 : _5610;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5626 <= _5808;
        else
            if (_5625)
                _5626 <= _5612;
    end
    assign _6779 = _5609 + _4378;
    assign _6776 = ~ f_tx_empty;
    assign _4181 = ~ _475;
    assign _4182 = _454 & _4181;
    assign _4183 = ~ _4182;
    assign _4184 = _4180 & _4183;
    assign _4174 = ~ _560;
    assign _4175 = _544 & _4174;
    assign _4176 = ~ _4175;
    assign _4177 = _4173 & _4176;
    assign _4185 = _4177 | _4184;
    assign _1095 = _565[0:0];
    assign _1100 = _1095 ^ f_slot;
    assign _1101 = _641 & _1100;
    assign _1102 = ~ _1101;
    assign _4158 = ~ f_tb_load;
    assign _3020 = f_a_tx_op == _1925;
    assign _3018 = f_a_tx_op == _1924;
    assign _3021 = _3018 | _3020;
    assign _4157 = f_act_en & _3021;
    assign _4159 = _4157 & _4158;
    assign _4160 = _4159 & _1102;
    assign _6775 = _4160 | _4185;
    assign _385 = _6775;
    assign _6777 = _385 & _6776;
    assign _6780 = _6777 ? _6779 : _5609;
    assign _386 = _6780;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _5609 <= _4376;
        else
            _5609 <= _386;
    end
    always @* begin
        case (_5609)
        0:
            _5813 = _5626;
        1:
            _5813 = _5632;
        2:
            _5813 = _5638;
        3:
            _5813 = _5644;
        4:
            _5813 = _5650;
        5:
            _5813 = _5656;
        6:
            _5813 = _5662;
        7:
            _5813 = _5668;
        8:
            _5813 = _5674;
        9:
            _5813 = _5680;
        10:
            _5813 = _5686;
        11:
            _5813 = _5692;
        12:
            _5813 = _5698;
        13:
            _5813 = _5704;
        14:
            _5813 = _5710;
        15:
            _5813 = _5716;
        16:
            _5813 = _5722;
        17:
            _5813 = _5728;
        18:
            _5813 = _5734;
        19:
            _5813 = _5740;
        20:
            _5813 = _5746;
        21:
            _5813 = _5752;
        22:
            _5813 = _5758;
        23:
            _5813 = _5764;
        24:
            _5813 = _5770;
        25:
            _5813 = _5776;
        26:
            _5813 = _5782;
        27:
            _5813 = _5788;
        28:
            _5813 = _5794;
        29:
            _5813 = _5800;
        30:
            _5813 = _5806;
        default:
            _5813 = _5812;
        endcase
    end
    assign _5814 = _5813[7:0];
    assign _6534 = ~ _475;
    assign _6535 = _454 & _6534;
    assign _6536 = _6535 ? _328 : _5814;
    assign _6538 = _3226 ? _1931 : _6536;
    assign _6787 = g_byte_0[7:1];
    assign _6788 = { _3590,
                     _6787 };
    assign _6785 = g_byte_0[6:0];
    assign _6786 = { _6785,
                     _3590 };
    assign _6789 = _389 ? _6788 : _6786;
    assign _6790 = _2754 ? _6789 : _6784;
    assign _6791 = _2745 ? _6790 : _6784;
    assign _6792 = _2725 ? _6791 : _6784;
    assign _6793 = _3599 ? _6784 : _6792;
    assign _6781 = g_data_left ? _6539 : g_byte_0;
    assign _6782 = _2724 ? g_byte_0 : _6781;
    assign _6783 = _2809 ? _6782 : g_byte_0;
    assign _6784 = _2801 ? _6783 : g_byte_0;
    assign _6794 = _2716 ? _6793 : _6784;
    assign _387 = _6794;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_byte_0 <= _1933;
        else
            g_byte_0 <= _387;
    end
    assign _6539 = _3214 ? _6538 : g_byte_0;
    assign _6540 = _6539[0:0];
    assign _6548 = { _6540,
                     _6541,
                     _6542,
                     _6543,
                     _6544,
                     _6545,
                     _6546,
                     _6547 };
    assign _389 = host_lane1_lsb_first;
    assign _6549 = _389 ? _6539 : _6548;
    assign _6550 = _6549[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _6558 = _6550;
        1:
            _6558 = _6551;
        2:
            _6558 = _6552;
        3:
            _6558 = _6553;
        4:
            _6558 = _6554;
        5:
            _6558 = _6555;
        6:
            _6558 = _6556;
        default:
            _6558 = _6557;
        endcase
    end
    assign _391 = host_lane1_crc_inv;
    assign _393 = host_lane1_init;
    assign _6830 = g_crc_0[30:0];
    assign _6832 = { _6830,
                     _1755 };
    assign _6823 = g_crc_0[31:31];
    assign _6824 = _3590 ^ _6823;
    assign _6826 = _6824 ? _395 : _3975;
    assign _6820 = g_crc_0[30:0];
    assign _6822 = { _6820,
                     _1755 };
    assign _6827 = _6822 ^ _6826;
    assign _6816 = g_cnt[5:0];
    assign _6817 = _6816 < _421;
    assign _6818 = ~ _6817;
    assign _6811 = g_cnt[15:6];
    assign _6813 = _6811 == _1767;
    assign _6814 = ~ _6813;
    assign _6810 = ~ _447;
    assign _6815 = _6810 | _6814;
    assign _6819 = _6815 | _6818;
    assign _6828 = _6819 ? _6827 : _6809;
    assign _6829 = _2745 ? _6828 : _6809;
    assign _6833 = _6083 ? _6832 : _6829;
    assign _6834 = _2725 ? _6833 : _6809;
    assign _6835 = _3599 ? _6809 : _6834;
    assign _395 = host_lane1_poly;
    assign _6801 = g_crc_0[31:31];
    assign _6802 = _6560 ^ _6801;
    assign _6804 = _6802 ? _395 : _3975;
    assign _6798 = g_crc_0[30:0];
    assign _6800 = { _6798,
                     _1755 };
    assign _6805 = _6800 ^ _6804;
    assign _6795 = g_crc_0[30:0];
    assign _6797 = { _6795,
                     _1755 };
    assign _6806 = g_data_left ? _6805 : _6797;
    assign _6807 = _2724 ? g_crc_0 : _6806;
    assign _6808 = _2809 ? _6807 : g_crc_0;
    assign _6809 = _2801 ? _6808 : g_crc_0;
    assign _6836 = _2716 ? _6835 : _6809;
    assign _6837 = _2767 ? _393 : _6836;
    assign _6839 = _3550 ? _3975 : _6837;
    assign _396 = _6839;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_crc_0 <= _3975;
        else
            g_crc_0 <= _396;
    end
    assign _6087 = g_crc_0[31:31];
    assign _6088 = _6087 ^ _391;
    assign _6559 = g_data_left ? _6558 : _6088;
    assign _6560 = _2724 ? _3596 : _6559;
    assign _7105 = _6560 == g_last_0;
    assign _7103 = g_run == _1763;
    assign _7104 = ~ _7103;
    assign _7106 = _7104 & _7105;
    assign _7110 = _7106 ? _7109 : _3290;
    assign _7101 = _457 == _1925;
    assign _7115 = _7101 ? _7114 : _7110;
    assign _7116 = _2809 ? _7115 : g_run;
    assign _2712 = f_strobes[7:7];
    assign _2711 = f_strobes[6:6];
    assign _2710 = f_strobes[5:5];
    assign _2709 = f_strobes[4:4];
    assign _2708 = f_strobes[3:3];
    assign _2707 = f_strobes[2:2];
    assign _2706 = f_strobes[1:1];
    assign _2705 = f_strobes[0:0];
    assign _398 = host_lane1_samp_dly;
    always @* begin
        case (_398)
        0:
            f_samp1 = _2705;
        1:
            f_samp1 = _2706;
        2:
            f_samp1 = _2707;
        3:
            f_samp1 = _2708;
        4:
            f_samp1 = _2709;
        5:
            f_samp1 = _2710;
        6:
            f_samp1 = _2711;
        default:
            f_samp1 = _2712;
        endcase
    end
    assign _2702 = ~ _2696;
    assign _2703 = _2699 & _2702;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2699 <= _1755;
        else
            _2699 <= _2696;
    end
    assign _2700 = ~ _2699;
    assign _2692 = _672[7:7];
    assign _2691 = _672[6:6];
    assign _2690 = _672[5:5];
    assign _2689 = _672[4:4];
    assign _2688 = _672[3:3];
    assign _2687 = _672[2:2];
    assign _2686 = _672[1:1];
    assign _2685 = _672[0:0];
    assign _400 = host_lane1_clk_pin;
    always @* begin
        case (_400)
        0:
            _2693 = _2685;
        1:
            _2693 = _2686;
        2:
            _2693 = _2687;
        3:
            _2693 = _2688;
        4:
            _2693 = _2689;
        5:
            _2693 = _2690;
        6:
            _2693 = _2691;
        default:
            _2693 = _2692;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2696 <= _1755;
        else
            _2696 <= _2693;
    end
    assign _2701 = _2696 & _2700;
    assign _402 = host_lane1_clk_edge;
    assign _2704 = _402 ? _2703 : _2701;
    assign _2714 = _2523 ? f_samp1 : _2704;
    assign _2796 = g_ph == _1884;
    assign _2793 = ~ _2660;
    assign _2792 = ~ _2654;
    assign _2794 = _2792 & _2793;
    assign _2797 = _2794 & _2796;
    assign _2798 = _2555 ? vdd : _2797;
    assign _2791 = ~ _2551;
    assign _2799 = _2791 & _2798;
    assign _2800 = _2524 ? _2714 : _2799;
    assign _2789 = ~ _475;
    assign _7098 = ~ _2086;
    assign _2084 = f_pkt_addr1 < _2037;
    assign _2085 = ~ _2084;
    assign _2079 = { gnd,
                     _2076 };
    assign _404 = host_pkt1_start;
    assign _2078 = { gnd,
                     _404 };
    assign f_pkt_addr1 = _2078 + _2079;
    assign _2081 = f_pkt_addr1[12:12];
    assign _2082 = ~ _2081;
    assign _406 = host_pkt1_len;
    assign _6857 = 12'b000000000001;
    assign _6858 = _2076 + _6857;
    assign _6855 = _2076 + _6857;
    assign _6853 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6856 = _6853 ? _6855 : _2076;
    assign _2088 = _454 & _475;
    assign _2092 = _2088 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2092;
    assign _6841 = f_pkt_wr1 ? _1755 : f_pkt_wv1;
    assign _6843 = f_pkt_acc1 ? _3301 : _6841;
    assign _6845 = f_spec_we ? _1755 : _6843;
    assign _407 = _6845;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wv1 <= _1755;
        else
            f_pkt_wv1 <= _407;
    end
    assign _2830 = ~ f_pkt_wv1;
    assign _2832 = _2830 | f_pkt_wr1;
    assign _2828 = _454 & _475;
    assign _2822 = ~ g_rx_push;
    assign _2816 = g_bitpos + _3290;
    assign _2811 = ~ _2724;
    assign g_tx_bit_0 = _2801 & _2809;
    assign _2812 = g_tx_bit_0 & _2811;
    assign _2813 = _2812 & g_data_left;
    assign _2814 = _2754 | _2813;
    assign _2817 = _2814 ? _2816 : g_bitpos;
    assign _2819 = _2817 == _1763;
    assign _2820 = ~ _2819;
    assign _2782 = ~ _429;
    assign _2781 = _2780 & _475;
    assign _2783 = _2781 & _2782;
    assign _2821 = _2783 & _2820;
    assign _2823 = _2821 & _2822;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2826 <= _1755;
        else
            _2826 <= _2823;
    end
    assign _2768 = _2767 & _429;
    assign _2769 = ~ _2768;
    assign _2759 = g_bitpos == _3132;
    assign g_rx_push = _2754 & _2759;
    assign _2770 = g_rx_push & _2769;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_push_r <= _1755;
        else
            g_push_r <= _2770;
    end
    assign _2827 = g_push_r | _2826;
    assign f_pkt_push1 = _2827 & _2828;
    assign _2833 = f_pkt_push1 & _2832;
    assign f_pkt_acc1 = _2833 & _2086;
    assign _6859 = f_pkt_acc1 ? _6858 : _6856;
    assign _6861 = _6852 ? _1940 : _6859;
    assign _408 = _6861;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2076 <= _1940;
        else
            _2076 <= _408;
    end
    assign _2077 = _2076 < _406;
    assign _2083 = _2077 & _2082;
    assign _2086 = _2083 & _2085;
    assign _2072 = ~ _2071;
    assign _2067 = ~ _2066;
    assign _2062 = _2059 | _2061;
    assign _6887 = _6852 ? _3301 : _2056;
    assign _6889 = _6885 ? _1755 : _6887;
    assign _409 = _6889;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2056 <= _1755;
        else
            _2056 <= _409;
    end
    assign _2052 = ~ _475;
    assign _2053 = _454 & _2052;
    assign _2057 = _2053 & _2056;
    assign _2063 = _2057 & _2062;
    assign _2068 = _2063 & _2067;
    assign _2073 = _2068 & _2072;
    assign f_pkt_tx_req1 = _2073 & _2086;
    assign _2093 = f_pkt_tx_req1 | _2092;
    assign _2049 = f_pkt_tx_req0 | _2046;
    assign _2050 = ~ _2049;
    assign _2051 = _2000 & _2050;
    assign f_pkt_g1 = _2051 & _2093;
    assign _6890 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6892 = _6852 ? _1755 : _6890;
    assign _6894 = _6885 ? _1755 : _6892;
    assign _410 = _6894;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2071 <= _1755;
        else
            _2071 <= _410;
    end
    assign _7091 = _2071 ? _3301 : _2066;
    assign _411 = _2066;
    assign _3225 = ~ _411;
    assign _3219 = _565[3:3];
    assign _3218 = _565[0:0];
    assign _3220 = _3218 ^ _3219;
    assign _3221 = _641 & _3220;
    assign _3222 = ~ _3221;
    assign _3223 = ~ _3222;
    assign _3224 = f_tx_empty | _3223;
    assign _3216 = ~ _475;
    assign _3217 = _454 & _3216;
    assign _3226 = _3217 ? _3225 : _3224;
    assign _4179 = ~ _3226;
    assign _6902 = g_bitpos + _3290;
    assign _2750 = g_cnt[5:0];
    assign _2751 = _2750 < _419;
    assign _2752 = ~ _2751;
    assign _2746 = g_cnt[15:6];
    assign _2748 = _2746 == _1767;
    assign _2749 = ~ _2748;
    assign _2753 = _2749 | _2752;
    assign _2754 = _2745 & _2753;
    assign _6903 = _2754 ? _6902 : _6900;
    assign _6904 = _2745 ? _6903 : _6900;
    assign _6905 = _2725 ? _6904 : _6900;
    assign _6906 = _3599 ? _6900 : _6905;
    assign _6896 = g_bitpos + _3290;
    assign _6897 = g_data_left ? _6896 : g_bitpos;
    assign _6898 = _2724 ? g_bitpos : _6897;
    assign _6899 = _2809 ? _6898 : g_bitpos;
    assign _6900 = _2801 ? _6899 : g_bitpos;
    assign _6907 = _2716 ? _6906 : _6900;
    assign _6909 = _2767 ? _1763 : _6907;
    assign _412 = _6909;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_bitpos <= _1763;
        else
            g_bitpos <= _412;
    end
    assign _3213 = g_bitpos == _1763;
    assign _6925 = _6924 ? _6922 : g_lim;
    assign _6926 = g_len_cap ? _6925 : g_lim;
    assign _413 = _6926;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_lim <= _1933;
        else
            g_lim <= _413;
    end
    assign _2742 = { _1933,
                     g_lim };
    assign _415 = host_lane1_frame_bits;
    assign _6917 = g_sr[3:0];
    assign _417 = host_lane1_len_max;
    assign _6918 = _417 < _6917;
    assign _6919 = _6918 ? _417 : _6917;
    assign _6921 = { _1755,
                     _6919,
                     _1763 };
    assign _419 = host_lane1_skip;
    assign _6915 = { _3343,
                     _419 };
    assign _6922 = _6915 + _6921;
    assign _6923 = { _1933,
                     _6922 };
    assign _6924 = _6923 < _415;
    assign _6947 = _6924 ? _3301 : g_len_known;
    assign _421 = host_lane1_len_pos;
    assign _6933 = g_cnt[5:0];
    assign _6934 = _6933 == _421;
    assign _6929 = g_cnt[15:6];
    assign _6931 = _6929 == _1767;
    assign _6927 = ~ _447;
    assign _423 = host_lane1_len_en;
    assign _6928 = _423 & _6927;
    assign _6932 = _6928 & _6931;
    assign _6935 = _6932 & _6934;
    assign _6937 = _6935 ? _3301 : g_len_cap;
    assign _6938 = _2745 ? _6937 : g_len_cap;
    assign _6939 = _2725 ? _6938 : g_len_cap;
    assign _6940 = _3599 ? g_len_cap : _6939;
    assign _6941 = _2716 ? _6940 : g_len_cap;
    assign _6943 = g_len_cap ? _1755 : _6941;
    assign _6945 = _2767 ? _1755 : _6943;
    assign _424 = _6945;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_len_cap <= _1755;
        else
            g_len_cap <= _424;
    end
    assign _6948 = g_len_cap ? _6947 : g_len_known;
    assign _6950 = _2767 ? _1755 : _6948;
    assign _425 = _6950;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_len_known <= _1755;
        else
            g_len_known <= _425;
    end
    assign _2743 = g_len_known ? _2742 : _415;
    assign _7080 = g_cnt + _7985;
    assign _2730 = ~ g_hunt;
    assign _2726 = _2716 & _2725;
    assign _2731 = _2726 & _2730;
    assign _2745 = _2731 & g_data_left;
    assign _7081 = _2745 ? _7080 : _7078;
    assign _7082 = _2725 ? _7081 : _7078;
    assign _7083 = _3599 ? _7078 : _7082;
    assign _7074 = g_cnt + _7985;
    assign _7075 = g_data_left ? _7074 : g_cnt;
    assign _7076 = _2724 ? g_cnt : _7075;
    assign _427 = host_lane1_crc_width;
    assign _7065 = g_left - _6106;
    assign _6081 = ~ g_data_left;
    assign _429 = host_lane1_align;
    assign _7049 = _475 & _429;
    assign _431 = host_lane1_sync_mask;
    assign _433 = host_lane1_sync;
    assign _6952 = _460 == _1924;
    assign _6953 = _6952 ? _2536 : g_prev;
    assign _6954 = _2716 ? _6953 : g_prev;
    assign _6956 = _2767 ? _3301 : _6954;
    assign _434 = _6956;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_prev <= vdd;
        else
            g_prev <= _434;
    end
    assign _3589 = _2536 == g_prev;
    assign _6958 = _6957 ? _2536 : _3585;
    assign _6959 = _2716 ? _3585 : _6958;
    assign _435 = _6959;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3585 <= _1755;
        else
            _3585 <= _435;
    end
    assign _3581 = ~ _2634;
    assign _2633 = ~ g_slip;
    assign _2628 = _2625[17:0];
    assign _2624 = 19'b0000000000000000000;
    assign _2622 = _2562 + _2564;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2625 <= _2624;
        else
            _2625 <= _2622;
    end
    assign _2626 = _2625[18:18];
    assign _2627 = ~ _2626;
    assign _2629 = { _2627,
                     _2628 };
    assign _2620 = _2612[17:0];
    assign _2618 = _2612[18:18];
    assign _2619 = ~ _2618;
    assign _2621 = { _2619,
                     _2620 };
    assign _2630 = _2621 < _2629;
    assign _2615 = _2612[17:0];
    assign _2610 = ~ _2590;
    assign _2609 = ~ _2608;
    assign _2611 = _2609 & _2610;
    assign _2605 = { gnd,
                     g_ph };
    assign _2598 = g_ph == _1884;
    assign _2599 = { _2598,
                     _2598 };
    assign _2600 = { _2599,
                     _2599 };
    assign _2601 = { _2600,
                     _2600 };
    assign _2602 = { _2601,
                     _2601 };
    assign _2603 = { _2602,
                     _2598 };
    assign _2596 = { gnd,
                     _2595 };
    assign _2604 = _2596 | _2603;
    assign _2589 = ~ _2588;
    assign _7028 = ~ g_hoff;
    assign _7025 = _2059 & _2543;
    assign _7026 = _7025 & _2545;
    assign _7027 = _7026 ? _2588 : g_hoff;
    assign _2656 = _2640 < g_ph;
    assign _2657 = ~ _2656;
    assign _2595 = g_ph - _7985;
    assign _7010 = g_ph + _7985;
    assign _7011 = _2660 ? _7010 : g_ph;
    assign _7012 = _2654 ? _2595 : _7011;
    assign _7014 = _2555 ? _1884 : _7012;
    assign _7015 = _2551 ? _2640 : _7014;
    assign _7017 = _7015 + _7985;
    assign _6993 = _6989 == _1839;
    assign _6985 = { gnd,
                     _443 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6988 <= _1839;
        else
            _6988 <= _6985;
    end
    assign _6980 = 17'b00000000000000001;
    assign _6979 = { gnd,
                     _443 };
    assign _6981 = _6979 - _6980;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6984 <= _1839;
        else
            _6984 <= _6981;
    end
    assign _437 = host_lane1_div_frac;
    assign _6997 = { gnd,
                     _437 };
    assign _6999 = _6998[7:0];
    assign _7000 = _6995 ? _6999 : _6968;
    assign _7001 = _6965 ? _7000 : _6968;
    assign _7003 = _2767 ? _1933 : _7001;
    assign _438 = _7003;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _6968 <= _1933;
        else
            _6968 <= _438;
    end
    assign _6996 = { gnd,
                     _6968 };
    assign _6998 = _6996 + _6997;
    assign _7004 = _6998[8:8];
    assign _7005 = _6995 ? _7004 : g_extra;
    assign _7006 = _6965 ? _7005 : g_extra;
    assign _7008 = _2767 ? _1755 : _7006;
    assign _439 = _7008;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_extra <= _1755;
        else
            g_extra <= _439;
    end
    assign _6989 = g_extra ? _6988 : _6984;
    assign _6975 = { gnd,
                     g_ph };
    assign _6990 = _6975 == _6989;
    assign _2659 = _2634 & _2658;
    assign _2660 = _2659 & g_hoff;
    assign _6973 = ~ _2660;
    assign _2653 = ~ g_hoff;
    assign _2652 = _2634 & _2651;
    assign _2654 = _2652 & _2653;
    assign _6972 = ~ _2654;
    assign _6974 = _6972 & _6973;
    assign _6991 = _6974 & _6990;
    assign _2553 = ~ _2545;
    assign _2554 = _2059 | _2553;
    assign _2555 = _2543 & _2554;
    assign _6994 = _2555 ? _6993 : _6991;
    assign _6970 = ~ _2551;
    assign _6969 = ~ _2524;
    assign _6971 = _6969 & _6970;
    assign _6995 = _6971 & _6994;
    assign _7019 = _6995 ? _1884 : _7017;
    assign _6964 = ~ _2524;
    assign _6961 = _2059 & _2543;
    assign _6960 = _2061 | _1191;
    assign _6962 = _6960 | _6961;
    assign _6963 = _6962 | _2787;
    assign _6965 = _6963 & _6964;
    assign _7020 = _6965 ? _7019 : g_ph;
    assign _7022 = _2767 ? _1884 : _7020;
    assign _440 = _7022;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_ph <= _1884;
        else
            g_ph <= _440;
    end
    assign _2655 = g_ph < _2640;
    assign _2583 = _2252[7:7];
    assign _2582 = _2252[6:6];
    assign _2581 = _2252[5:5];
    assign _2580 = _2252[4:4];
    assign _2579 = _2252[3:3];
    assign _2578 = _2252[2:2];
    assign _2577 = _2252[1:1];
    assign _2576 = _2252[0:0];
    always @* begin
        case (_462)
        0:
            _2584 = _2576;
        1:
            _2584 = _2577;
        2:
            _2584 = _2578;
        3:
            _2584 = _2579;
        4:
            _2584 = _2580;
        5:
            _2584 = _2581;
        6:
            _2584 = _2582;
        default:
            _2584 = _2583;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2587 <= _1755;
        else
            _2587 <= _2584;
    end
    assign _2588 = _2587 == _2536;
    assign _2607 = ~ g_hoff;
    assign _2608 = _2607 & _2588;
    assign _2658 = _2608 ? _2657 : _2655;
    assign _2649 = _2612[17:0];
    assign _2647 = _2612[18:18];
    assign _2648 = ~ _2647;
    assign _2650 = { _2648,
                     _2649 };
    assign _2645 = _2642[17:0];
    assign _2636 = _443[15:1];
    assign _2637 = { _1755,
                     _2636 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2640 <= _1884;
        else
            _2640 <= _2637;
    end
    assign _2642 = { gnd,
                     _2640,
                     _1924 };
    assign _2643 = _2642[18:18];
    assign _2644 = ~ _2643;
    assign _2646 = { _2644,
                     _2645 };
    assign _2651 = _2646 < _2650;
    assign _7023 = _2651 | _2658;
    assign _7024 = _2634 & _7023;
    assign _7029 = _7024 ? _7028 : _7027;
    assign _7030 = _2551 ? _2588 : _7029;
    assign _7032 = _2767 ? _1755 : _7030;
    assign _441 = _7032;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_hoff <= _1755;
        else
            g_hoff <= _441;
    end
    assign _2590 = g_hoff & _2589;
    assign _2606 = _2590 ? _2605 : _2604;
    assign _2612 = { _2606,
                     _2611,
                     vdd };
    assign _2613 = _2612[18:18];
    assign _2614 = ~ _2613;
    assign _2616 = { _2614,
                     _2615 };
    assign _2571 = _2568[17:0];
    assign _2564 = { _1763,
                     _443 };
    assign _443 = host_lane1_div_int;
    assign _2560 = _443[15:1];
    assign _2562 = { _3343,
                     _2560,
                     _3343 };
    assign _2565 = _2562 - _2564;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2568 <= _2624;
        else
            _2568 <= _2565;
    end
    assign _2569 = _2568[18:18];
    assign _2570 = ~ _2569;
    assign _2572 = { _2570,
                     _2571 };
    assign _2617 = _2572 < _2616;
    assign _2631 = _2617 & _2630;
    assign _1191 = g_mode == _3156;
    assign _2557 = _2061 | _1191;
    assign _2556 = _2543 & _2545;
    assign _2558 = _2556 & _2557;
    assign _2632 = _2558 & _2631;
    assign _2634 = _2632 & _2633;
    assign _6957 = _2634 | _2551;
    assign _7034 = _6957 ? _3301 : _3579;
    assign _7036 = _2716 ? _1755 : _7034;
    assign _7038 = _2767 ? _1755 : _7036;
    assign _444 = _7038;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3579 <= _1755;
        else
            _3579 <= _444;
    end
    assign _3575 = ~ _2524;
    assign _3576 = _2545 & _3575;
    assign _3580 = _3576 & _3579;
    assign _3582 = _3580 & _3581;
    assign _3586 = _3582 ? _3585 : _2536;
    assign _3574 = _460 == _1924;
    assign _3590 = _3574 ? _3589 : _3586;
    assign _7039 = _2725 ? _6050 : g_sr;
    assign _7040 = _3599 ? g_sr : _7039;
    assign _7041 = _2716 ? _7040 : g_sr;
    assign _7043 = _2767 ? _1884 : _7041;
    assign _445 = _7043;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_sr <= _1884;
        else
            g_sr <= _445;
    end
    assign _6049 = g_sr[14:0];
    assign _6050 = { _6049,
                     _3590 };
    assign _6051 = _6050 ^ _433;
    assign _6052 = _6051 & _431;
    assign _6054 = _6052 == _1884;
    assign _447 = host_lane1_crc_resid;
    assign _6044 = ~ _447;
    assign _6045 = _6044 | g_hunt;
    assign _6055 = _6045 & _6054;
    assign _7045 = _6055 ? _1755 : g_hunt;
    assign _7046 = _2725 ? _7045 : g_hunt;
    assign _7047 = _3599 ? g_hunt : _7046;
    assign _7048 = _2716 ? _7047 : g_hunt;
    assign _7050 = _2767 ? _7049 : _7048;
    assign _448 = _7050;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_hunt <= _1755;
        else
            g_hunt <= _448;
    end
    assign _6079 = ~ g_hunt;
    assign _6078 = _2716 & _2725;
    assign _6080 = _6078 & _6079;
    assign _6082 = _6080 & _6081;
    assign _6083 = _6082 & _2808;
    assign _7066 = _6083 ? _7065 : _7063;
    assign _2725 = ~ _2724;
    assign _7067 = _2725 ? _7066 : _7063;
    assign _7068 = _3599 ? _7063 : _7067;
    assign _7059 = g_left - _6106;
    assign _7060 = g_data_left ? g_left : _7059;
    assign _7061 = _2724 ? g_left : _7060;
    assign _7062 = _2809 ? _7061 : g_left;
    assign _7063 = _2801 ? _7062 : g_left;
    assign _7069 = _2716 ? _7068 : _7063;
    assign _7070 = _7057 ? _427 : _7069;
    assign _7072 = _2767 ? _5458 : _7070;
    assign _449 = _7072;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_left <= _5458;
        else
            g_left <= _449;
    end
    assign _2807 = g_left == _5458;
    assign _2808 = ~ _2807;
    assign _2802 = _2724 | g_data_left;
    assign _2809 = _2802 | _2808;
    assign _7077 = _2809 ? _7076 : g_cnt;
    assign _7078 = _2801 ? _7077 : g_cnt;
    assign _7084 = _2716 ? _7083 : _7078;
    assign _7086 = _2767 ? _1884 : _7084;
    assign _450 = _7086;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_cnt <= _1884;
        else
            g_cnt <= _450;
    end
    assign g_data_left = g_cnt < _2743;
    assign _3210 = ~ _2724;
    assign _3211 = _3210 & g_data_left;
    assign _3214 = _3211 & _3213;
    assign _4178 = _2801 & _3214;
    assign _4180 = _4178 & _4179;
    assign _7087 = ~ _475;
    assign _7088 = _454 & _7087;
    assign _7089 = _7088 & _4180;
    assign _7093 = _7089 ? _1755 : _7091;
    assign _6851 = f_lane_cmd == _3279;
    assign _6846 = _565[3:3];
    assign _6847 = _6846 ^ f_slot;
    assign _6848 = _641 & _6847;
    assign _6849 = ~ _6848;
    assign _6852 = _6849 & _6851;
    assign _7095 = _6852 ? _1755 : _7093;
    assign _6877 = _565[3:3];
    assign _6878 = _6877 ^ f_slot;
    assign _6879 = _641 & _6878;
    assign _6880 = ~ _6879;
    assign _6881 = ~ _6880;
    assign _6882 = _562 | _6881;
    assign _6883 = _3470 & _6882;
    assign _6874 = f_lane_cmd == _3281;
    assign _6869 = _565[3:3];
    assign _6870 = _6869 ^ f_slot;
    assign _6871 = _641 & _6870;
    assign _6872 = ~ _6871;
    assign _6875 = _6872 & _6874;
    assign _6876 = _6875 | _3465;
    assign _6884 = _6876 | _6883;
    assign _6867 = f_lane_cmd == _3122;
    assign _6862 = _565[3:3];
    assign _6863 = _6862 ^ f_slot;
    assign _6864 = _641 & _6863;
    assign _6865 = ~ _6864;
    assign _6868 = _6865 & _6867;
    assign _6885 = _6868 | _6884;
    assign _7097 = _6885 ? _1755 : _7095;
    assign _451 = _7097;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2066 <= _1755;
        else
            _2066 <= _451;
    end
    assign _7099 = _2066 | _7098;
    assign _452 = _7099;
    assign _2784 = ~ _475;
    assign _454 = host_pkt1_en;
    assign _2785 = _454 & _2784;
    assign _2059 = g_mode == _1924;
    assign _2786 = _2059 & _2785;
    assign _2787 = _2786 & _452;
    assign _2788 = _2061 | _2787;
    assign _2790 = _2788 & _2789;
    assign _2801 = _2790 & _2800;
    assign _7117 = _2801 ? _7116 : g_run;
    assign _7135 = _2716 ? _7134 : _7117;
    assign _7137 = _2767 ? _1763 : _7135;
    assign _455 = _7137;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_run <= _1763;
        else
            g_run <= _455;
    end
    assign _2723 = g_run == _325;
    assign _457 = host_lane1_stuff;
    assign _2718 = _457 == _3343;
    assign _2719 = ~ _2718;
    assign _2724 = _2719 & _2723;
    assign _3599 = _2724 & _3598;
    assign _7150 = _3599 ? _7139 : _7149;
    assign _7139 = _2551 ? _1755 : g_slip;
    assign _7151 = _2716 ? _7150 : _7139;
    assign _7153 = _2767 ? _1755 : _7151;
    assign _458 = _7153;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_slip <= _1755;
        else
            g_slip <= _458;
    end
    assign _460 = host_lane1_code;
    assign _2545 = _460 == _1925;
    assign _2542 = ~ _2524;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2539 <= _1755;
        else
            _2539 <= _2536;
    end
    assign _2532 = _672[7:7];
    assign _2531 = _672[6:6];
    assign _2530 = _672[5:5];
    assign _2529 = _672[4:4];
    assign _2528 = _672[3:3];
    assign _2527 = _672[2:2];
    assign _2526 = _672[1:1];
    assign _2525 = _672[0:0];
    assign _462 = host_lane1_data_pin;
    always @* begin
        case (_462)
        0:
            _2533 = _2525;
        1:
            _2533 = _2526;
        2:
            _2533 = _2527;
        3:
            _2533 = _2528;
        4:
            _2533 = _2529;
        5:
            _2533 = _2530;
        6:
            _2533 = _2531;
        default:
            _2533 = _2532;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2536 <= _1755;
        else
            _2536 <= _2533;
    end
    assign _2540 = _2536 ^ _2539;
    assign _2541 = _475 & _2540;
    assign _2543 = _2541 & _2542;
    assign _2546 = _2543 & _2545;
    assign _2547 = _2546 & _2061;
    assign _2551 = _2547 & g_slip;
    assign _2552 = ~ _2551;
    assign _2684 = _2552 & _2683;
    assign _2523 = _475 & _473;
    assign _2524 = _465 | _2523;
    assign _2715 = _2524 ? _2714 : _2684;
    assign _2522 = _2061 & _475;
    assign _2716 = _2522 & _2715;
    assign _7217 = _2716 ? _7216 : _7163;
    assign _2779 = f_lane_cmd == _3122;
    assign _2774 = _565[3:3];
    assign _2775 = _2774 ^ f_slot;
    assign _2776 = _641 & _2775;
    assign _2777 = ~ _2776;
    assign _2780 = _2777 & _2779;
    assign _7219 = _2780 ? _3343 : _7217;
    assign _7056 = f_lane_cmd == _3132;
    assign _7051 = _565[3:3];
    assign _7052 = _7051 ^ f_slot;
    assign _7053 = _641 & _7052;
    assign _7054 = ~ _7053;
    assign _7057 = _7054 & _7056;
    assign _7226 = _7057 ? _7225 : _7219;
    assign _2766 = f_lane_cmd == _3279;
    assign _2761 = _565[3:3];
    assign _2762 = _2761 ^ f_slot;
    assign _2763 = _641 & _2762;
    assign _2764 = ~ _2763;
    assign _2767 = _2764 & _2766;
    assign _7233 = _2767 ? _7232 : _7226;
    assign _3543 = _565[3:3];
    assign _3544 = _3543 ^ f_slot;
    assign _3545 = _641 & _3544;
    assign _3546 = ~ _3545;
    assign _3547 = ~ _3546;
    assign _3548 = _562 | _3547;
    assign _3549 = _3470 & _3548;
    assign _3540 = f_lane_cmd == _3281;
    assign _3535 = _565[3:3];
    assign _3536 = _3535 ^ f_slot;
    assign _3537 = _641 & _3536;
    assign _3538 = ~ _3537;
    assign _3541 = _3538 & _3540;
    assign _3542 = _3541 | _3465;
    assign _3550 = _3542 | _3549;
    assign _7235 = _3550 ? _3343 : _7233;
    assign _463 = _7235;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_mode <= _3343;
        else
            g_mode <= _463;
    end
    assign _2061 = g_mode == _1925;
    assign _465 = host_lane1_clk_pin_en;
    assign _5266 = ~ _465;
    assign _467 = host_lane1_ck_en;
    assign _5264 = ~ _475;
    assign _5265 = _5264 & _467;
    assign _5267 = _5265 & _5266;
    assign _5269 = _5267 & _2061;
    assign _5273 = _5269 & g_ck_slot;
    assign _5274 = _5273 & _2715;
    assign f_strobe1 = _5274 & _5275;
    assign _5297 = ~ _2480;
    assign _5290 = _2481 & _5289;
    assign _7236 = _5290 ? _2489 : g_ck_slot_0;
    assign _5283 = _3493 | _2460;
    assign _5284 = _5283 | _2447;
    assign _5285 = _5284 | _3478;
    assign _7238 = _5285 ? _1755 : _7236;
    assign _468 = _7238;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_ck_slot_0 <= _1755;
        else
            g_ck_slot_0 <= _468;
    end
    assign _5288 = ~ _556;
    assign _470 = host_lane0_ck_en;
    assign _5286 = ~ _560;
    assign _5287 = _5286 & _470;
    assign _5289 = _5287 & _5288;
    assign _5291 = _5289 & _2010;
    assign _5295 = _5291 & g_ck_slot_0;
    assign _5296 = _5295 & _2395;
    assign f_strobe0 = _5296 & _5297;
    assign _7239 = f_strobe0 | f_strobe1;
    assign _471 = _7239;
    assign _7293 = f_strobes[6:0];
    assign _7294 = { _7293,
                     _471 };
    assign _473 = host_lane1_samp_lane;
    assign _475 = host_lane1_dir;
    assign _7287 = f_lane_cmd == _3279;
    assign _7282 = _565[3:3];
    assign _7283 = _7282 ^ f_slot;
    assign _7284 = _641 & _7283;
    assign _7285 = ~ _7284;
    assign _7288 = _7285 & _7287;
    assign _7289 = _7288 & _475;
    assign _7290 = _7289 & _473;
    assign _7278 = f_lane_cmd == _3290;
    assign _7273 = _565[2:2];
    assign _7274 = _7273 ^ f_slot;
    assign _7275 = _641 & _7274;
    assign _7276 = ~ _7275;
    assign _7279 = _7276 & _7278;
    assign _7280 = _7279 & _560;
    assign _7281 = _7280 & _552;
    assign _7291 = _7281 | _7290;
    assign _7264 = _565[3:3];
    assign _7265 = _7264 ^ f_slot;
    assign _7266 = _641 & _7265;
    assign _7267 = ~ _7266;
    assign _7268 = ~ _7267;
    assign _7269 = _562 | _7268;
    assign _7270 = _3470 & _7269;
    assign _7261 = f_lane_cmd == _3281;
    assign _7256 = _565[3:3];
    assign _7257 = _7256 ^ f_slot;
    assign _7258 = _641 & _7257;
    assign _7259 = ~ _7258;
    assign _7262 = _7259 & _7261;
    assign _7263 = _7262 | _3465;
    assign _7271 = _7263 | _7270;
    assign _7248 = _565[2:2];
    assign _7249 = _7248 ^ f_slot;
    assign _7250 = _641 & _7249;
    assign _7251 = ~ _7250;
    assign _7252 = ~ _7251;
    assign _7253 = _562 | _7252;
    assign _7254 = _3470 & _7253;
    assign _7245 = f_lane_cmd == _3281;
    assign _7240 = _565[2:2];
    assign _7241 = _7240 ^ f_slot;
    assign _7242 = _641 & _7241;
    assign _7243 = ~ _7242;
    assign _7246 = _7243 & _7245;
    assign _7247 = _7246 | _3465;
    assign _7255 = _7247 | _7254;
    assign _7272 = _7255 | _7271;
    assign _7292 = _7272 | _7291;
    assign _476 = _7292;
    assign _7296 = _476 ? _1933 : _7294;
    assign _477 = _7296;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_strobes <= _1933;
        else
            f_strobes <= _477;
    end
    assign _2385 = f_strobes[0:0];
    assign _479 = host_lane0_samp_dly;
    always @* begin
        case (_479)
        0:
            f_samp0 = _2385;
        1:
            f_samp0 = _2386;
        2:
            f_samp0 = _2387;
        3:
            f_samp0 = _2388;
        4:
            f_samp0 = _2389;
        5:
            f_samp0 = _2390;
        6:
            f_samp0 = _2391;
        default:
            f_samp0 = _2392;
        endcase
    end
    assign _2379 = ~ _2373;
    assign _2380 = _2376 & _2379;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2376 <= _1755;
        else
            _2376 <= _2373;
    end
    assign _2377 = ~ _2376;
    assign _2369 = _672[7:7];
    assign _2368 = _672[6:6];
    assign _2367 = _672[5:5];
    assign _2366 = _672[4:4];
    assign _2365 = _672[3:3];
    assign _2364 = _672[2:2];
    assign _2363 = _672[1:1];
    assign _2362 = _672[0:0];
    assign _481 = host_lane0_clk_pin;
    always @* begin
        case (_481)
        0:
            _2370 = _2362;
        1:
            _2370 = _2363;
        2:
            _2370 = _2364;
        3:
            _2370 = _2365;
        4:
            _2370 = _2366;
        5:
            _2370 = _2367;
        6:
            _2370 = _2368;
        default:
            _2370 = _2369;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2373 <= _1755;
        else
            _2373 <= _2370;
    end
    assign _2378 = _2373 & _2377;
    assign _483 = host_lane0_clk_edge;
    assign _2381 = _483 ? _2380 : _2378;
    assign _2394 = _2197 ? f_samp0 : _2381;
    assign _2476 = g_ph_0 == _1884;
    assign _2473 = ~ _2337;
    assign _2472 = ~ _2331;
    assign _2474 = _2472 & _2473;
    assign _2477 = _2474 & _2476;
    assign _2478 = _2229 ? vdd : _2477;
    assign _2471 = ~ _2225;
    assign _2479 = _2471 & _2478;
    assign _2480 = _2198 ? _2394 : _2479;
    assign _2469 = ~ _560;
    assign _7563 = ~ _2040;
    assign _2033 = 7'b1000000;
    assign _7300 = _2033 < _485;
    assign _485 = host_spec_locs;
    assign _7298 = _485 == _1920;
    assign _7301 = _7298 | _7300;
    assign _7303 = _7301 ? _2033 : _485;
    assign _7304 = f_spec_we ? _7303 : _2035;
    assign _486 = _7304;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2035 <= _2033;
        else
            _2035 <= _486;
    end
    assign _2037 = { _2035,
                     _5458 };
    assign _2038 = f_pkt_addr0 < _2037;
    assign _2039 = ~ _2038;
    assign _2028 = { gnd,
                     _2025 };
    assign _488 = host_pkt0_start;
    assign _2027 = { gnd,
                     _488 };
    assign f_pkt_addr0 = _2027 + _2028;
    assign _2030 = f_pkt_addr0[12:12];
    assign _2031 = ~ _2030;
    assign _490 = host_pkt0_len;
    assign _7323 = _2025 + _6857;
    assign _7320 = _2025 + _6857;
    assign _7318 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7321 = _7318 ? _7320 : _2025;
    assign _2042 = _544 & _560;
    assign _2046 = _2042 & f_pkt_wv0;
    assign f_pkt_wr0 = f_pkt_g0 & _2046;
    assign _7306 = f_pkt_wr0 ? _1755 : f_pkt_wv0;
    assign _7308 = f_pkt_acc0 ? _3301 : _7306;
    assign _492 = host_spec_locs_we;
    assign f_spec_we = _492 & _662;
    assign _7310 = f_spec_we ? _1755 : _7308;
    assign _493 = _7310;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pkt_wv0 <= _1755;
        else
            f_pkt_wv0 <= _493;
    end
    assign _2510 = ~ f_pkt_wv0;
    assign _2512 = _2510 | f_pkt_wr0;
    assign _2508 = _544 & _560;
    assign f_pkt_push0 = _2507 & _2508;
    assign _2513 = f_pkt_push0 & _2512;
    assign f_pkt_acc0 = _2513 & _2040;
    assign _7324 = f_pkt_acc0 ? _7323 : _7321;
    assign _7326 = _7317 ? _1940 : _7324;
    assign _494 = _7326;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2025 <= _1940;
        else
            _2025 <= _494;
    end
    assign _2026 = _2025 < _490;
    assign _2032 = _2026 & _2031;
    assign _2040 = _2032 & _2039;
    assign _2021 = ~ _2020;
    assign _2016 = ~ _2015;
    assign _2011 = _2008 | _2010;
    assign _7352 = _7317 ? _3301 : _2005;
    assign _7354 = _7350 ? _1755 : _7352;
    assign _495 = _7354;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2005 <= _1755;
        else
            _2005 <= _495;
    end
    assign _2001 = ~ _560;
    assign _2002 = _544 & _2001;
    assign _2006 = _2002 & _2005;
    assign _2012 = _2006 & _2011;
    assign _2017 = _2012 & _2016;
    assign _2022 = _2017 & _2021;
    assign f_pkt_tx_req0 = _2022 & _2040;
    assign _2047 = f_pkt_tx_req0 | _2046;
    assign _1993 = ~ f_sweeping;
    assign _497 = host_rec_we;
    assign _1992 = _497 & _662;
    assign f_store_we = _1992 & _1993;
    assign _1996 = f_beat < _3281;
    assign f_fetch_rd = f_in_fetch & _1996;
    assign _1998 = f_fetch_rd | f_sweeping;
    assign _1999 = _1998 | f_store_we;
    assign _2000 = ~ _1999;
    assign f_pkt_g0 = _2000 & _2047;
    assign _7355 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7357 = _7317 ? _1755 : _7355;
    assign _7359 = _7350 ? _1755 : _7357;
    assign _498 = _7359;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2020 <= _1755;
        else
            _2020 <= _498;
    end
    assign _7556 = _2020 ? _3301 : _2015;
    assign _499 = _2015;
    assign _3177 = ~ _499;
    assign _3171 = _565[2:2];
    assign _3170 = _565[0:0];
    assign _3172 = _3170 ^ _3171;
    assign _3173 = _641 & _3172;
    assign _3174 = ~ _3173;
    assign _3175 = ~ _3174;
    assign _3176 = f_tx_empty | _3175;
    assign _3168 = ~ _560;
    assign _3169 = _544 & _3168;
    assign _3178 = _3169 ? _3177 : _3176;
    assign _4172 = ~ _3178;
    assign _7367 = g_bitpos_0 + _3290;
    assign _7368 = _2434 ? _7367 : _7365;
    assign _7369 = _2425 ? _7368 : _7365;
    assign _7370 = _2405 ? _7369 : _7365;
    assign _7371 = _3527 ? _7365 : _7370;
    assign _7361 = g_bitpos_0 + _3290;
    assign _7362 = g_data_left_0 ? _7361 : g_bitpos_0;
    assign _7363 = _2404 ? g_bitpos_0 : _7362;
    assign _7364 = _2489 ? _7363 : g_bitpos_0;
    assign _7365 = _2481 ? _7364 : g_bitpos_0;
    assign _7372 = _2396 ? _7371 : _7365;
    assign _7374 = _2447 ? _1763 : _7372;
    assign _500 = _7374;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_bitpos_0 <= _1763;
        else
            g_bitpos_0 <= _500;
    end
    assign _3165 = g_bitpos_0 == _1763;
    assign _7390 = _7389 ? _7387 : g_lim_0;
    assign _7391 = g_len_cap_0 ? _7390 : g_lim_0;
    assign _501 = _7391;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_lim_0 <= _1933;
        else
            g_lim_0 <= _501;
    end
    assign _2422 = { _1933,
                     g_lim_0 };
    assign _503 = host_lane0_frame_bits;
    assign _7382 = g_sr_0[3:0];
    assign _505 = host_lane0_len_max;
    assign _7383 = _505 < _7382;
    assign _7384 = _7383 ? _505 : _7382;
    assign _7386 = { _1755,
                     _7384,
                     _1763 };
    assign _507 = host_lane0_skip;
    assign _7380 = { _3343,
                     _507 };
    assign _7387 = _7380 + _7386;
    assign _7388 = { _1933,
                     _7387 };
    assign _7389 = _7388 < _503;
    assign _7412 = _7389 ? _3301 : g_len_known_0;
    assign _509 = host_lane0_len_pos;
    assign _7398 = g_cnt_0[5:0];
    assign _7399 = _7398 == _509;
    assign _7394 = g_cnt_0[15:6];
    assign _7396 = _7394 == _1767;
    assign _7392 = ~ _537;
    assign _511 = host_lane0_len_en;
    assign _7393 = _511 & _7392;
    assign _7397 = _7393 & _7396;
    assign _7400 = _7397 & _7399;
    assign _7402 = _7400 ? _3301 : g_len_cap_0;
    assign _7403 = _2425 ? _7402 : g_len_cap_0;
    assign _7404 = _2405 ? _7403 : g_len_cap_0;
    assign _7405 = _3527 ? g_len_cap_0 : _7404;
    assign _7406 = _2396 ? _7405 : g_len_cap_0;
    assign _7408 = g_len_cap_0 ? _1755 : _7406;
    assign _7410 = _2447 ? _1755 : _7408;
    assign _512 = _7410;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_len_cap_0 <= _1755;
        else
            g_len_cap_0 <= _512;
    end
    assign _7413 = g_len_cap_0 ? _7412 : g_len_known_0;
    assign _7415 = _2447 ? _1755 : _7413;
    assign _513 = _7415;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_len_known_0 <= _1755;
        else
            g_len_known_0 <= _513;
    end
    assign _2423 = g_len_known_0 ? _2422 : _503;
    assign _7545 = g_cnt_0 + _7985;
    assign _7546 = _2425 ? _7545 : _7543;
    assign _7547 = _2405 ? _7546 : _7543;
    assign _7548 = _3527 ? _7543 : _7547;
    assign _7539 = g_cnt_0 + _7985;
    assign _7540 = g_data_left_0 ? _7539 : g_cnt_0;
    assign _7541 = _2404 ? g_cnt_0 : _7540;
    assign _515 = host_lane0_crc_width;
    assign _7530 = g_left_0 - _6106;
    assign _6163 = ~ g_data_left_0;
    assign _517 = host_lane0_align;
    assign _7514 = _560 & _517;
    assign _519 = host_lane0_sync_mask;
    assign _521 = host_lane0_sync;
    assign _7417 = _554 == _1924;
    assign _7418 = _7417 ? _2210 : g_prev_0;
    assign _7419 = _2396 ? _7418 : g_prev_0;
    assign _7421 = _2447 ? _3301 : _7419;
    assign _522 = _7421;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _522;
    end
    assign _3517 = _2210 == g_prev_0;
    assign _7423 = _7422 ? _2210 : _3513;
    assign _7424 = _2396 ? _3513 : _7423;
    assign _523 = _7424;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3513 <= _1755;
        else
            _3513 <= _523;
    end
    assign _3509 = ~ _2311;
    assign _2310 = ~ g_slip_0;
    assign _2305 = _2302[17:0];
    assign _2299 = _2236 + _2238;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2302 <= _2624;
        else
            _2302 <= _2299;
    end
    assign _2303 = _2302[18:18];
    assign _2304 = ~ _2303;
    assign _2306 = { _2304,
                     _2305 };
    assign _2297 = _2289[17:0];
    assign _2295 = _2289[18:18];
    assign _2296 = ~ _2295;
    assign _2298 = { _2296,
                     _2297 };
    assign _2307 = _2298 < _2306;
    assign _2292 = _2289[17:0];
    assign _2287 = ~ _2267;
    assign _2286 = ~ _2285;
    assign _2288 = _2286 & _2287;
    assign _2282 = { gnd,
                     g_ph_0 };
    assign _2275 = g_ph_0 == _1884;
    assign _2276 = { _2275,
                     _2275 };
    assign _2277 = { _2276,
                     _2276 };
    assign _2278 = { _2277,
                     _2277 };
    assign _2279 = { _2278,
                     _2278 };
    assign _2280 = { _2279,
                     _2275 };
    assign _2273 = { gnd,
                     _2272 };
    assign _2281 = _2273 | _2280;
    assign _2266 = ~ _2265;
    assign _7493 = ~ g_hoff_0;
    assign _7490 = _2008 & _2217;
    assign _7491 = _7490 & _2219;
    assign _7492 = _7491 ? _2265 : g_hoff_0;
    assign _2333 = _2317 < g_ph_0;
    assign _2334 = ~ _2333;
    assign _2272 = g_ph_0 - _7985;
    assign _7475 = g_ph_0 + _7985;
    assign _7476 = _2337 ? _7475 : g_ph_0;
    assign _7477 = _2331 ? _2272 : _7476;
    assign _7479 = _2229 ? _1884 : _7477;
    assign _7480 = _2225 ? _2317 : _7479;
    assign _7482 = _7480 + _7985;
    assign _7458 = _7454 == _1839;
    assign _7450 = { gnd,
                     _533 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7453 <= _1839;
        else
            _7453 <= _7450;
    end
    assign _7444 = { gnd,
                     _533 };
    assign _7446 = _7444 - _6980;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7449 <= _1839;
        else
            _7449 <= _7446;
    end
    assign _525 = host_lane0_div_frac;
    assign _7462 = { gnd,
                     _525 };
    assign _7464 = _7463[7:0];
    assign _7465 = _7460 ? _7464 : _7433;
    assign _7466 = _7430 ? _7465 : _7433;
    assign _7468 = _2447 ? _1933 : _7466;
    assign _526 = _7468;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7433 <= _1933;
        else
            _7433 <= _526;
    end
    assign _7461 = { gnd,
                     _7433 };
    assign _7463 = _7461 + _7462;
    assign _7469 = _7463[8:8];
    assign _7470 = _7460 ? _7469 : g_extra_0;
    assign _7471 = _7430 ? _7470 : g_extra_0;
    assign _7473 = _2447 ? _1755 : _7471;
    assign _527 = _7473;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_extra_0 <= _1755;
        else
            g_extra_0 <= _527;
    end
    assign _7454 = g_extra_0 ? _7453 : _7449;
    assign _7440 = { gnd,
                     g_ph_0 };
    assign _7455 = _7440 == _7454;
    assign _2336 = _2311 & _2335;
    assign _2337 = _2336 & g_hoff_0;
    assign _7438 = ~ _2337;
    assign _2330 = ~ g_hoff_0;
    assign _2329 = _2311 & _2328;
    assign _2331 = _2329 & _2330;
    assign _7437 = ~ _2331;
    assign _7439 = _7437 & _7438;
    assign _7456 = _7439 & _7455;
    assign _2227 = ~ _2219;
    assign _2228 = _2008 | _2227;
    assign _2229 = _2217 & _2228;
    assign _7459 = _2229 ? _7458 : _7456;
    assign _7435 = ~ _2225;
    assign _7434 = ~ _2198;
    assign _7436 = _7434 & _7435;
    assign _7460 = _7436 & _7459;
    assign _7484 = _7460 ? _1884 : _7482;
    assign _7429 = ~ _2198;
    assign _7426 = _2008 & _2217;
    assign _7425 = _2010 | _1157;
    assign _7427 = _7425 | _7426;
    assign _7428 = _7427 | _2467;
    assign _7430 = _7428 & _7429;
    assign _7485 = _7430 ? _7484 : g_ph_0;
    assign _7487 = _2447 ? _1884 : _7485;
    assign _528 = _7487;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_ph_0 <= _1884;
        else
            g_ph_0 <= _528;
    end
    assign _2332 = g_ph_0 < _2317;
    assign _2260 = _2252[7:7];
    assign _2259 = _2252[6:6];
    assign _2258 = _2252[5:5];
    assign _2257 = _2252[4:4];
    assign _2256 = _2252[3:3];
    assign _2255 = _2252[2:2];
    assign _2254 = _2252[1:1];
    assign _530 = pins_hn;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2252 <= _1933;
        else
            _2252 <= _530;
    end
    assign _2253 = _2252[0:0];
    always @* begin
        case (_550)
        0:
            _2261 = _2253;
        1:
            _2261 = _2254;
        2:
            _2261 = _2255;
        3:
            _2261 = _2256;
        4:
            _2261 = _2257;
        5:
            _2261 = _2258;
        6:
            _2261 = _2259;
        default:
            _2261 = _2260;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2264 <= _1755;
        else
            _2264 <= _2261;
    end
    assign _2265 = _2264 == _2210;
    assign _2284 = ~ g_hoff_0;
    assign _2285 = _2284 & _2265;
    assign _2335 = _2285 ? _2334 : _2332;
    assign _2326 = _2289[17:0];
    assign _2324 = _2289[18:18];
    assign _2325 = ~ _2324;
    assign _2327 = { _2325,
                     _2326 };
    assign _2322 = _2319[17:0];
    assign _2313 = _533[15:1];
    assign _2314 = { _1755,
                     _2313 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2317 <= _1884;
        else
            _2317 <= _2314;
    end
    assign _2319 = { gnd,
                     _2317,
                     _1924 };
    assign _2320 = _2319[18:18];
    assign _2321 = ~ _2320;
    assign _2323 = { _2321,
                     _2322 };
    assign _2328 = _2323 < _2327;
    assign _7488 = _2328 | _2335;
    assign _7489 = _2311 & _7488;
    assign _7494 = _7489 ? _7493 : _7492;
    assign _7495 = _2225 ? _2265 : _7494;
    assign _7497 = _2447 ? _1755 : _7495;
    assign _531 = _7497;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_hoff_0 <= _1755;
        else
            g_hoff_0 <= _531;
    end
    assign _2267 = g_hoff_0 & _2266;
    assign _2283 = _2267 ? _2282 : _2281;
    assign _2289 = { _2283,
                     _2288,
                     vdd };
    assign _2290 = _2289[18:18];
    assign _2291 = ~ _2290;
    assign _2293 = { _2291,
                     _2292 };
    assign _2245 = _2242[17:0];
    assign _2238 = { _1763,
                     _533 };
    assign _533 = host_lane0_div_int;
    assign _2234 = _533[15:1];
    assign _2236 = { _3343,
                     _2234,
                     _3343 };
    assign _2239 = _2236 - _2238;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2242 <= _2624;
        else
            _2242 <= _2239;
    end
    assign _2243 = _2242[18:18];
    assign _2244 = ~ _2243;
    assign _2246 = { _2244,
                     _2245 };
    assign _2294 = _2246 < _2293;
    assign _2308 = _2294 & _2307;
    assign _1157 = g_mode_0 == _3156;
    assign _2231 = _2010 | _1157;
    assign _2230 = _2217 & _2219;
    assign _2232 = _2230 & _2231;
    assign _2309 = _2232 & _2308;
    assign _2311 = _2309 & _2310;
    assign _7422 = _2311 | _2225;
    assign _7499 = _7422 ? _3301 : _3507;
    assign _7501 = _2396 ? _1755 : _7499;
    assign _7503 = _2447 ? _1755 : _7501;
    assign _534 = _7503;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3507 <= _1755;
        else
            _3507 <= _534;
    end
    assign _3503 = ~ _2198;
    assign _3504 = _2219 & _3503;
    assign _3508 = _3504 & _3507;
    assign _3510 = _3508 & _3509;
    assign _3514 = _3510 ? _3513 : _2210;
    assign _3502 = _554 == _1924;
    assign _3518 = _3502 ? _3517 : _3514;
    assign _7504 = _2405 ? _6142 : g_sr_0;
    assign _7505 = _3527 ? g_sr_0 : _7504;
    assign _7506 = _2396 ? _7505 : g_sr_0;
    assign _7508 = _2447 ? _1884 : _7506;
    assign _535 = _7508;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_sr_0 <= _1884;
        else
            g_sr_0 <= _535;
    end
    assign _6141 = g_sr_0[14:0];
    assign _6142 = { _6141,
                     _3518 };
    assign _6143 = _6142 ^ _521;
    assign _6144 = _6143 & _519;
    assign _6146 = _6144 == _1884;
    assign _537 = host_lane0_crc_resid;
    assign _6136 = ~ _537;
    assign _6137 = _6136 | g_hunt_0;
    assign _6147 = _6137 & _6146;
    assign _7510 = _6147 ? _1755 : g_hunt_0;
    assign _7511 = _2405 ? _7510 : g_hunt_0;
    assign _7512 = _3527 ? g_hunt_0 : _7511;
    assign _7513 = _2396 ? _7512 : g_hunt_0;
    assign _7515 = _2447 ? _7514 : _7513;
    assign _538 = _7515;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_hunt_0 <= _1755;
        else
            g_hunt_0 <= _538;
    end
    assign _6161 = ~ g_hunt_0;
    assign _6160 = _2396 & _2405;
    assign _6162 = _6160 & _6161;
    assign _6164 = _6162 & _6163;
    assign _6165 = _6164 & _2488;
    assign _7531 = _6165 ? _7530 : _7528;
    assign _2405 = ~ _2404;
    assign _7532 = _2405 ? _7531 : _7528;
    assign _7533 = _3527 ? _7528 : _7532;
    assign _7524 = g_left_0 - _6106;
    assign _7525 = g_data_left_0 ? g_left_0 : _7524;
    assign _7526 = _2404 ? g_left_0 : _7525;
    assign _7527 = _2489 ? _7526 : g_left_0;
    assign _7528 = _2481 ? _7527 : g_left_0;
    assign _7534 = _2396 ? _7533 : _7528;
    assign _7535 = _7522 ? _515 : _7534;
    assign _7537 = _2447 ? _5458 : _7535;
    assign _539 = _7537;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_left_0 <= _5458;
        else
            g_left_0 <= _539;
    end
    assign _2487 = g_left_0 == _5458;
    assign _2488 = ~ _2487;
    assign _2482 = _2404 | g_data_left_0;
    assign _2489 = _2482 | _2488;
    assign _7542 = _2489 ? _7541 : g_cnt_0;
    assign _7543 = _2481 ? _7542 : g_cnt_0;
    assign _7549 = _2396 ? _7548 : _7543;
    assign _7551 = _2447 ? _1884 : _7549;
    assign _540 = _7551;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_cnt_0 <= _1884;
        else
            g_cnt_0 <= _540;
    end
    assign g_data_left_0 = g_cnt_0 < _2423;
    assign _3162 = ~ _2404;
    assign _3163 = _3162 & g_data_left_0;
    assign _3166 = _3163 & _3165;
    assign _4171 = _2481 & _3166;
    assign _4173 = _4171 & _4172;
    assign _7552 = ~ _560;
    assign _7553 = _544 & _7552;
    assign _7554 = _7553 & _4173;
    assign _7558 = _7554 ? _1755 : _7556;
    assign _7316 = f_lane_cmd == _3290;
    assign _7311 = _565[2:2];
    assign _7312 = _7311 ^ f_slot;
    assign _7313 = _641 & _7312;
    assign _7314 = ~ _7313;
    assign _7317 = _7314 & _7316;
    assign _7560 = _7317 ? _1755 : _7558;
    assign _7342 = _565[2:2];
    assign _7343 = _7342 ^ f_slot;
    assign _7344 = _641 & _7343;
    assign _7345 = ~ _7344;
    assign _7346 = ~ _7345;
    assign _7347 = _562 | _7346;
    assign _7348 = _3470 & _7347;
    assign _7339 = f_lane_cmd == _3281;
    assign _7334 = _565[2:2];
    assign _7335 = _7334 ^ f_slot;
    assign _7336 = _641 & _7335;
    assign _7337 = ~ _7336;
    assign _7340 = _7337 & _7339;
    assign _7341 = _7340 | _3465;
    assign _7349 = _7341 | _7348;
    assign _7332 = f_lane_cmd == _3287;
    assign _7327 = _565[2:2];
    assign _7328 = _7327 ^ f_slot;
    assign _7329 = _641 & _7328;
    assign _7330 = ~ _7329;
    assign _7333 = _7330 & _7332;
    assign _7350 = _7333 | _7349;
    assign _7562 = _7350 ? _1755 : _7560;
    assign _541 = _7562;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2015 <= _1755;
        else
            _2015 <= _541;
    end
    assign _7564 = _2015 | _7563;
    assign _542 = _7564;
    assign _2464 = ~ _560;
    assign _544 = host_pkt0_en;
    assign _2465 = _544 & _2464;
    assign _2008 = g_mode_0 == _1924;
    assign _2466 = _2008 & _2465;
    assign _2467 = _2466 & _542;
    assign _2468 = _2010 | _2467;
    assign _2470 = _2468 & _2469;
    assign _2481 = _2470 & _2480;
    assign _7582 = _2481 ? _7581 : g_run_0;
    assign _7600 = _2396 ? _7599 : _7582;
    assign _7602 = _2447 ? _1763 : _7600;
    assign _545 = _7602;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_run_0 <= _1763;
        else
            g_run_0 <= _545;
    end
    assign _2403 = g_run_0 == _310;
    assign _547 = host_lane0_stuff;
    assign _2398 = _547 == _3343;
    assign _2399 = ~ _2398;
    assign _2404 = _2399 & _2403;
    assign _3527 = _2404 & _3526;
    assign _7615 = _3527 ? _7604 : _7614;
    assign _7604 = _2225 ? _1755 : g_slip_0;
    assign _7616 = _2396 ? _7615 : _7604;
    assign _7618 = _2447 ? _1755 : _7616;
    assign _548 = _7618;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_slip_0 <= _1755;
        else
            g_slip_0 <= _548;
    end
    assign _2219 = _554 == _1925;
    assign _2216 = ~ _2198;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2213 <= _1755;
        else
            _2213 <= _2210;
    end
    assign _2206 = _672[7:7];
    assign _2205 = _672[6:6];
    assign _2204 = _672[5:5];
    assign _2203 = _672[4:4];
    assign _2202 = _672[3:3];
    assign _2201 = _672[2:2];
    assign _2200 = _672[1:1];
    assign _2199 = _672[0:0];
    assign _550 = host_lane0_data_pin;
    always @* begin
        case (_550)
        0:
            _2207 = _2199;
        1:
            _2207 = _2200;
        2:
            _2207 = _2201;
        3:
            _2207 = _2202;
        4:
            _2207 = _2203;
        5:
            _2207 = _2204;
        6:
            _2207 = _2205;
        default:
            _2207 = _2206;
        endcase
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _2210 <= _1755;
        else
            _2210 <= _2207;
    end
    assign _2214 = _2210 ^ _2213;
    assign _2215 = _560 & _2214;
    assign _2217 = _2215 & _2216;
    assign _2220 = _2217 & _2219;
    assign _2221 = _2220 & _2010;
    assign _2225 = _2221 & g_slip_0;
    assign _2226 = ~ _2225;
    assign _2361 = _2226 & _2360;
    assign _552 = host_lane0_samp_lane;
    assign _2197 = _560 & _552;
    assign _2198 = _556 | _2197;
    assign _2395 = _2198 ? _2394 : _2361;
    assign _554 = host_lane0_code;
    assign _3485 = _554 == _1925;
    assign _3486 = ~ _3485;
    assign _556 = host_lane0_clk_pin_en;
    assign _3482 = ~ _556;
    assign _558 = host_lane0_readback;
    assign _560 = host_lane0_dir;
    assign _3479 = ~ _560;
    assign _3480 = _2010 & _3479;
    assign _3481 = _3480 & _558;
    assign _3483 = _3481 & _3482;
    assign _3487 = _3483 & _3486;
    assign _3488 = _3487 & _2395;
    assign _3493 = _3488 & _3492;
    assign _7632 = _3493 ? _3343 : _7630;
    assign _7686 = _2396 ? _7685 : _7632;
    assign _2459 = f_lane_cmd == _3287;
    assign _2454 = _565[2:2];
    assign _2455 = _2454 ^ f_slot;
    assign _2456 = _641 & _2455;
    assign _2457 = ~ _2456;
    assign _2460 = _2457 & _2459;
    assign _7688 = _2460 ? _3343 : _7686;
    assign _7521 = f_lane_cmd == _3285;
    assign _7516 = _565[2:2];
    assign _7517 = _7516 ^ f_slot;
    assign _7518 = _641 & _7517;
    assign _7519 = ~ _7518;
    assign _7522 = _7519 & _7521;
    assign _7695 = _7522 ? _7694 : _7688;
    assign _2446 = f_lane_cmd == _3290;
    assign _2441 = _565[2:2];
    assign _2442 = _2441 ^ f_slot;
    assign _2443 = _641 & _2442;
    assign _2444 = ~ _2443;
    assign _2447 = _2444 & _2446;
    assign _7702 = _2447 ? _7701 : _7695;
    assign _3471 = _565[2:2];
    assign _3472 = _3471 ^ f_slot;
    assign _3473 = _641 & _3472;
    assign _3474 = ~ _3473;
    assign _3475 = ~ _3474;
    assign _562 = host_halt_both;
    assign _3476 = _562 | _3475;
    assign _3477 = _3470 & _3476;
    assign _2966 = _1323[90:88];
    assign _2965 = _1317[90:88];
    assign _2964 = _1311[90:88];
    assign _2963 = _716[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2963;
        1:
            f_w_tx_pin = _2964;
        2:
            f_w_tx_pin = _2965;
        default:
            f_w_tx_pin = _2966;
        endcase
    end
    assign _7619 = ~ _2960;
    assign _7620 = _1901 & _7619;
    assign _7622 = _7620 ? f_w_tx_pin : _1763;
    assign f_lane_cmd = _7622;
    assign _3459 = f_lane_cmd == _3281;
    assign _565 = host_owners;
    assign _3454 = _565[2:2];
    assign _3455 = _3454 ^ f_slot;
    assign _3456 = _641 & _3455;
    assign _3457 = ~ _3456;
    assign _3460 = _3457 & _3459;
    assign _3466 = _3460 | _3465;
    assign _3478 = _3466 | _3477;
    assign _7704 = _3478 ? _3343 : _7702;
    assign _566 = _7704;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_mode_0 <= _3343;
        else
            g_mode_0 <= _566;
    end
    assign _2010 = g_mode_0 == _1925;
    assign _2196 = _2010 & _560;
    assign _2396 = _2196 & _2395;
    assign _2406 = _2396 & _2405;
    assign _2411 = _2406 & _2410;
    assign _2425 = _2411 & g_data_left_0;
    assign _2434 = _2425 & _2433;
    assign g_rx_push_0 = _2434 & _2439;
    assign _2450 = g_rx_push_0 & _2449;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            g_push_r_0 <= _1755;
        else
            g_push_r_0 <= _2450;
    end
    assign _2507 = g_push_r_0 | _2506;
    assign _3612 = _2507 & _3611;
    assign _3624 = _3612 & _3623;
    assign _6345 = _3624 | _3675;
    assign _568 = host_rx_to_tx;
    assign _6346 = _568 & _6345;
    assign _569 = _6346;
    assign _5617 = _569 | _5616;
    assign _5619 = _5617 & _5618;
    assign _7705 = _5619 ^ _6777;
    assign _7711 = _7705 ? _7710 : _570;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7714 <= _5458;
        else
            _7714 <= _7711;
    end
    assign _570 = _7714;
    assign f_tx_empty = _570 == _5458;
    assign _1104 = f_tx_empty | _1103;
    assign _7722 = ~ _1104;
    assign _3036 = _3014 == _1925;
    assign _3034 = _3014 == _1924;
    assign _3037 = _3034 | _3036;
    assign _2842 = _1323[102:100];
    assign _2841 = _1317[102:100];
    assign _2840 = _1311[102:100];
    assign _2839 = _716[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2839;
        1:
            f_w_rx_pin = _2840;
        2:
            f_w_rx_pin = _2841;
        default:
            f_w_rx_pin = _2842;
        endcase
    end
    assign _3029 = f_w_rx_pin[1:0];
    assign _3031 = _3029 == _3156;
    assign _2959 = _1323[87:87];
    assign _2958 = _1317[87:87];
    assign _2957 = _1311[87:87];
    assign _2956 = _716[87:87];
    always @* begin
        case (f_winner)
        0:
            _2960 = _2956;
        1:
            _2960 = _2957;
        2:
            _2960 = _2958;
        default:
            _2960 = _2959;
        endcase
    end
    assign _3027 = ~ _2960;
    assign _2849 = _1323[97:96];
    assign _2848 = _1317[97:96];
    assign _2847 = _1311[97:96];
    assign _2846 = _716[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2846;
        1:
            f_w_rx_op = _2847;
        2:
            f_w_rx_op = _2848;
        default:
            f_w_rx_op = _2849;
        endcase
    end
    assign _3025 = f_w_rx_op == _3343;
    assign _572 = host_tbl_en;
    assign _3023 = _572 & _1901;
    assign _3026 = _3023 & _3025;
    assign _3028 = _3026 & _3027;
    assign _3032 = _3028 & _3031;
    assign f_tb_load = _3032 & _3037;
    assign _7721 = ~ f_tb_load;
    assign _7723 = _7721 & _7722;
    assign _7727 = _7723 & _7726;
    assign _7718 = f_a_tx_op == _1925;
    assign _3015 = _780[28:27];
    assign _3013 = _1323[95:94];
    assign _3012 = _1317[95:94];
    assign _3011 = _1311[95:94];
    assign _3010 = _716[95:94];
    always @* begin
        case (f_winner)
        0:
            _3014 = _3010;
        1:
            _3014 = _3011;
        2:
            _3014 = _3012;
        default:
            _3014 = _3013;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3015 : _3014;
    assign _7716 = f_a_tx_op == _1924;
    assign _7719 = _7716 | _7718;
    assign _7720 = f_act_en & _7719;
    assign _7728 = _7720 ? _7727 : f_tx_last;
    assign _573 = _7728;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7731 <= _1755;
        else
            _7731 <= _573;
    end
    assign _7735 = _641 ? _7734 : _7731;
    assign f_tx_last = _7735;
    assign _1453 = _1311[62:62];
    assign _1452 = _1450 == _3263;
    assign _1454 = _1452 & _1453;
    assign _1455 = _1454 & f_tx_last;
    assign _1456 = ~ _1455;
    assign _1450 = _1311[61:58];
    always @* begin
        case (_1450)
        0:
            _1457 = _1456;
        1:
            _1457 = _1090;
        2:
            _1457 = _1091;
        3:
            _1457 = _1092;
        4:
            _1457 = _1104;
        5:
            _1457 = _1111;
        6:
            _1457 = f_flag6;
        7:
            _1457 = f_match_a;
        8:
            _1457 = _1162;
        9:
            _1457 = _1170;
        10:
            _1457 = _1178;
        11:
            _1457 = _1186;
        12:
            _1457 = _1196;
        13:
            _1457 = f_flag13;
        14:
            _1457 = _1231;
        default:
            _1457 = f_flag15;
        endcase
    end
    assign _1458 = _1457 ^ _1453;
    assign _1445 = _1311[57:42];
    assign _1447 = _1445 == _1750;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1440 <= _1839;
        else
            _1440 <= _1437;
    end
    assign _1431 = _760[105:90];
    assign _1430 = _580[105:90];
    assign _1428 = f_beat == _3287;
    assign _1429 = f_in_fetch & _1428;
    assign _1432 = _1429 ? _1431 : _1430;
    assign _1433 = { gnd,
                     _1432 };
    assign _1434 = _1433 + _1412;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1437 <= _1839;
        else
            _1437 <= _1434;
    end
    assign _1441 = _641 ? _1440 : _1437;
    assign _1442 = _1441 < _1359;
    assign _1443 = ~ _1442;
    assign _1423 = _1311[41:26];
    assign _1425 = _1423 == _1884;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1419 <= _1839;
        else
            _1419 <= _1416;
    end
    assign _1412 = { _1811,
                     _1411 };
    assign _1364 = _760[89:74];
    assign _1363 = _580[89:74];
    assign _1361 = f_beat == _3287;
    assign _1362 = f_in_fetch & _1361;
    assign _1365 = _1362 ? _1364 : _1363;
    assign _1366 = { gnd,
                     _1365 };
    assign _1413 = _1366 + _1412;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1416 <= _1839;
        else
            _1416 <= _1413;
    end
    assign _1420 = _641 ? _1419 : _1416;
    assign gnd = 1'b0;
    assign _1359 = { gnd,
                     _1356 };
    assign _1421 = _1359 < _1420;
    assign _1422 = ~ _1421;
    assign _1426 = _1422 | _1425;
    assign _1444 = _1426 & _1443;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7771 <= _1884;
        else
            _7771 <= _7768;
    end
    assign _7762 = { _1770,
                     _7761 };
    assign _7755 = f_pre_fix & f_tick;
    assign _7756 = { _7988,
                     _7755 };
    assign _7752 = _576 + _7985;
    assign _7748 = _576 == _1750;
    assign _7749 = ~ _7748;
    assign _7750 = f_tick & _7749;
    assign _7753 = _7750 ? _7752 : _576;
    assign _7745 = f_ent_rst[2:2];
    assign _7746 = f_pre_fix & _7745;
    assign _7757 = _7746 ? _7756 : _7753;
    assign _7743 = f_a_rst[2:2];
    assign _7744 = f_act_en & _7743;
    assign _7763 = _7744 ? _7762 : _7757;
    assign _7765 = f_start_ok ? _1884 : _7763;
    assign _575 = _7765;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7768 <= _1884;
        else
            _7768 <= _575;
    end
    assign _7772 = _641 ? _7771 : _7768;
    assign _576 = _7772;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7944 <= _1884;
        else
            _7944 <= _7941;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1732 <= _1763;
        else
            _1732 <= _1729;
    end
    assign _1718 = _1688[0:0];
    assign _1720 = _1718 ? _1036 : _1763;
    assign _1715 = _1688[1:1];
    assign _1717 = _1715 ? _1006 : _1763;
    assign _1721 = _1717 < _1720;
    assign _1722 = _1721 ? _1720 : _1717;
    assign _1710 = _1688[2:2];
    assign _1712 = _1710 ? _974 : _1763;
    assign _1707 = _1688[3:3];
    assign _1709 = _1707 ? _944 : _1763;
    assign _1713 = _1709 < _1712;
    assign _1714 = _1713 ? _1712 : _1709;
    assign _1723 = _1714 < _1722;
    assign _1724 = _1723 ? _1722 : _1714;
    assign _1700 = _1688[4:4];
    assign _1702 = _1700 ? _910 : _1763;
    assign _1697 = _1688[5:5];
    assign _1699 = _1697 ? _880 : _1763;
    assign _1703 = _1699 < _1702;
    assign _1704 = _1703 ? _1702 : _1699;
    assign _1692 = _1688[6:6];
    assign _1694 = _1692 ? _848 : _1763;
    assign _1687 = _760[39:32];
    assign _1686 = _621[39:32];
    assign _1684 = f_beat == _3281;
    assign _1685 = f_in_fetch & _1684;
    assign _1688 = _1685 ? _1687 : _1686;
    assign _1689 = _1688[7:7];
    assign _1691 = _1689 ? _818 : _1763;
    assign _1695 = _1691 < _1694;
    assign _1696 = _1695 ? _1694 : _1691;
    assign _1705 = _1696 < _1704;
    assign _1706 = _1705 ? _1704 : _1696;
    assign _1725 = _1706 < _1724;
    assign _1726 = _1725 ? _1724 : _1706;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1729 <= _1763;
        else
            _1729 <= _1726;
    end
    assign f_adjage3 = _641 ? _1732 : _1729;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1639 <= _1763;
        else
            _1639 <= _1636;
    end
    assign _1571 = _1541[0:0];
    assign _1573 = _1571 ? _1036 : _1763;
    assign _1568 = _1541[1:1];
    assign _1570 = _1568 ? _1006 : _1763;
    assign _1574 = _1570 < _1573;
    assign _1575 = _1574 ? _1573 : _1570;
    assign _1563 = _1541[2:2];
    assign _1565 = _1563 ? _974 : _1763;
    assign _1560 = _1541[3:3];
    assign _1562 = _1560 ? _944 : _1763;
    assign _1566 = _1562 < _1565;
    assign _1567 = _1566 ? _1565 : _1562;
    assign _1576 = _1567 < _1575;
    assign _1577 = _1576 ? _1575 : _1567;
    assign _1553 = _1541[4:4];
    assign _1555 = _1553 ? _910 : _1763;
    assign _1550 = _1541[5:5];
    assign _1552 = _1550 ? _880 : _1763;
    assign _1556 = _1552 < _1555;
    assign _1557 = _1556 ? _1555 : _1552;
    assign _1545 = _1541[6:6];
    assign _1547 = _1545 ? _848 : _1763;
    assign _1540 = _760[55:48];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7780 <= _8032;
        else
            _7780 <= _3327;
    end
    assign _7775 = f_beat == _3285;
    assign _7776 = _7775 ? _760 : _578;
    assign _7773 = _626 == _1924;
    assign _7777 = _7773 ? _7776 : _578;
    assign _577 = _7777;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3327 <= _8032;
        else
            _3327 <= _577;
    end
    assign _7781 = _641 ? _7780 : _3327;
    assign _578 = _7781;
    assign _1539 = _578[55:48];
    assign _1537 = f_beat == _3285;
    assign _1538 = f_in_fetch & _1537;
    assign _1541 = _1538 ? _1540 : _1539;
    assign _1542 = _1541[7:7];
    assign _1544 = _1542 ? _818 : _1763;
    assign _1548 = _1544 < _1547;
    assign _1549 = _1548 ? _1547 : _1544;
    assign _1558 = _1549 < _1557;
    assign _1559 = _1558 ? _1557 : _1549;
    assign _1578 = _1559 < _1577;
    assign _1579 = _1578 ? _1577 : _1559;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1636 <= _1763;
        else
            _1636 <= _1579;
    end
    assign f_adjage2 = _641 ? _1639 : _1636;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1471 <= _1763;
        else
            _1471 <= _1468;
    end
    assign _1403 = _1373[0:0];
    assign _1405 = _1403 ? _1036 : _1763;
    assign _1400 = _1373[1:1];
    assign _1402 = _1400 ? _1006 : _1763;
    assign _1406 = _1402 < _1405;
    assign _1407 = _1406 ? _1405 : _1402;
    assign _1395 = _1373[2:2];
    assign _1397 = _1395 ? _974 : _1763;
    assign _1392 = _1373[3:3];
    assign _1394 = _1392 ? _944 : _1763;
    assign _1398 = _1394 < _1397;
    assign _1399 = _1398 ? _1397 : _1394;
    assign _1408 = _1399 < _1407;
    assign _1409 = _1408 ? _1407 : _1399;
    assign _1385 = _1373[4:4];
    assign _1387 = _1385 ? _910 : _1763;
    assign _1382 = _1373[5:5];
    assign _1384 = _1382 ? _880 : _1763;
    assign _1388 = _1384 < _1387;
    assign _1389 = _1388 ? _1387 : _1384;
    assign _1377 = _1373[6:6];
    assign _1379 = _1377 ? _848 : _1763;
    assign _1372 = _760[71:64];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7789 <= _8032;
        else
            _7789 <= _3331;
    end
    assign _7784 = f_beat == _3287;
    assign _7785 = _7784 ? _760 : _580;
    assign _7782 = _626 == _1924;
    assign _7786 = _7782 ? _7785 : _580;
    assign _579 = _7786;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3331 <= _8032;
        else
            _3331 <= _579;
    end
    assign _7790 = _641 ? _7789 : _3331;
    assign _580 = _7790;
    assign _1371 = _580[71:64];
    assign _1369 = f_beat == _3287;
    assign _1370 = f_in_fetch & _1369;
    assign _1373 = _1370 ? _1372 : _1371;
    assign _1374 = _1373[7:7];
    assign _1376 = _1374 ? _818 : _1763;
    assign _1380 = _1376 < _1379;
    assign _1381 = _1380 ? _1379 : _1376;
    assign _1390 = _1381 < _1389;
    assign _1391 = _1390 ? _1389 : _1381;
    assign _1410 = _1391 < _1409;
    assign _1411 = _1410 ? _1409 : _1391;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1468 <= _1763;
        else
            _1468 <= _1411;
    end
    assign f_adjage1 = _641 ? _1471 : _1468;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1261 <= _1763;
        else
            _1261 <= _1258;
    end
    assign _1034 = { _3343,
                     f_tick };
    assign _1031 = { _3343,
                     f_tick };
    assign _1028 = f_tage0 + _3290;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7801 <= _1763;
        else
            _7801 <= _7798;
    end
    assign _7792 = _626 == _1925;
    assign _7794 = _7792 ? _1763 : f_tage0;
    assign _7791 = _626 == _1924;
    assign _7795 = _7791 ? _1035 : _7794;
    assign _581 = _7795;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7798 <= _1763;
        else
            _7798 <= _581;
    end
    assign _7802 = _641 ? _7801 : _7798;
    assign f_tage0 = _7802;
    assign _1023 = f_tage0 == _3132;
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
    assign _1036 = _1011 ? _1035 : _1763;
    assign _1008 = _770[0:0];
    assign _1037 = _1008 ? _1036 : _1763;
    assign _1004 = { _3343,
                     f_tick };
    assign _1001 = { _3343,
                     f_tick };
    assign _998 = f_tage1 + _3290;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7813 <= _1763;
        else
            _7813 <= _7810;
    end
    assign _7804 = _626 == _1925;
    assign _7806 = _7804 ? _1763 : f_tage1;
    assign _7803 = _626 == _1924;
    assign _7807 = _7803 ? _1005 : _7806;
    assign _583 = _7807;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7810 <= _1763;
        else
            _7810 <= _583;
    end
    assign _7814 = _641 ? _7813 : _7810;
    assign f_tage1 = _7814;
    assign _993 = f_tage1 == _3132;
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
    assign _1006 = _981 ? _1005 : _1763;
    assign _978 = _770[1:1];
    assign _1007 = _978 ? _1006 : _1763;
    assign _1038 = _1007 < _1037;
    assign _1039 = _1038 ? _1037 : _1007;
    assign _972 = { _3343,
                    f_tick };
    assign _969 = { _3343,
                    f_tick };
    assign _966 = f_tage2 + _3290;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7825 <= _1763;
        else
            _7825 <= _7822;
    end
    assign _7816 = _626 == _1925;
    assign _7818 = _7816 ? _1763 : f_tage2;
    assign _7815 = _626 == _1924;
    assign _7819 = _7815 ? _973 : _7818;
    assign _585 = _7819;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7822 <= _1763;
        else
            _7822 <= _585;
    end
    assign _7826 = _641 ? _7825 : _7822;
    assign f_tage2 = _7826;
    assign _961 = f_tage2 == _3132;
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
    assign _974 = _949 ? _973 : _1763;
    assign _946 = _770[2:2];
    assign _975 = _946 ? _974 : _1763;
    assign _942 = { _3343,
                    f_tick };
    assign _939 = { _3343,
                    f_tick };
    assign _936 = f_tage3 + _3290;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7837 <= _1763;
        else
            _7837 <= _7834;
    end
    assign _7828 = _626 == _1925;
    assign _7830 = _7828 ? _1763 : f_tage3;
    assign _7827 = _626 == _1924;
    assign _7831 = _7827 ? _943 : _7830;
    assign _587 = _7831;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7834 <= _1763;
        else
            _7834 <= _587;
    end
    assign _7838 = _641 ? _7837 : _7834;
    assign f_tage3 = _7838;
    assign _931 = f_tage3 == _3132;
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
    assign _944 = _919 ? _943 : _1763;
    assign _916 = _770[3:3];
    assign _945 = _916 ? _944 : _1763;
    assign _976 = _945 < _975;
    assign _977 = _976 ? _975 : _945;
    assign _1040 = _977 < _1039;
    assign _1041 = _1040 ? _1039 : _977;
    assign _908 = { _3343,
                    f_tick };
    assign _905 = { _3343,
                    f_tick };
    assign _902 = f_tage4 + _3290;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7849 <= _1763;
        else
            _7849 <= _7846;
    end
    assign _7840 = _626 == _1925;
    assign _7842 = _7840 ? _1763 : f_tage4;
    assign _7839 = _626 == _1924;
    assign _7843 = _7839 ? _909 : _7842;
    assign _589 = _7843;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7846 <= _1763;
        else
            _7846 <= _589;
    end
    assign _7850 = _641 ? _7849 : _7846;
    assign f_tage4 = _7850;
    assign _897 = f_tage4 == _3132;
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
    assign _910 = _885 ? _909 : _1763;
    assign _882 = _770[4:4];
    assign _911 = _882 ? _910 : _1763;
    assign _878 = { _3343,
                    f_tick };
    assign _875 = { _3343,
                    f_tick };
    assign _872 = f_tage5 + _3290;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7861 <= _1763;
        else
            _7861 <= _7858;
    end
    assign _7852 = _626 == _1925;
    assign _7854 = _7852 ? _1763 : f_tage5;
    assign _7851 = _626 == _1924;
    assign _7855 = _7851 ? _879 : _7854;
    assign _591 = _7855;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7858 <= _1763;
        else
            _7858 <= _591;
    end
    assign _7862 = _641 ? _7861 : _7858;
    assign f_tage5 = _7862;
    assign _867 = f_tage5 == _3132;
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
    assign _880 = _855 ? _879 : _1763;
    assign _852 = _770[5:5];
    assign _881 = _852 ? _880 : _1763;
    assign _912 = _881 < _911;
    assign _913 = _912 ? _911 : _881;
    assign _846 = { _3343,
                    f_tick };
    assign _843 = { _3343,
                    f_tick };
    assign _840 = f_tage6 + _3290;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7873 <= _1763;
        else
            _7873 <= _7870;
    end
    assign _7864 = _626 == _1925;
    assign _7866 = _7864 ? _1763 : f_tage6;
    assign _7863 = _626 == _1924;
    assign _7867 = _7863 ? _847 : _7866;
    assign _593 = _7867;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7870 <= _1763;
        else
            _7870 <= _593;
    end
    assign _7874 = _641 ? _7873 : _7870;
    assign f_tage6 = _7874;
    assign _835 = f_tage6 == _3132;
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
    assign _848 = _823 ? _847 : _1763;
    assign _820 = _770[6:6];
    assign _849 = _820 ? _848 : _1763;
    assign _816 = { _3343,
                    f_tick };
    assign _813 = { _3343,
                    f_tick };
    assign _810 = f_tage7 + _3290;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7885 <= _1763;
        else
            _7885 <= _7882;
    end
    assign _7876 = _626 == _1925;
    assign _7878 = _7876 ? _1763 : f_tage7;
    assign _7875 = _626 == _1924;
    assign _7879 = _7875 ? _817 : _7878;
    assign _595 = _7879;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7882 <= _1763;
        else
            _7882 <= _595;
    end
    assign _7886 = _641 ? _7885 : _7882;
    assign f_tage7 = _7886;
    assign _796 = f_tage7 == _3132;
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
    assign _818 = _774 ? _817 : _1763;
    assign _769 = _760[87:80];
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7894 <= _8032;
        else
            _7894 <= _3335;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _759 <= _8032;
        else
            _759 <= _598;
    end
    assign _598 = ram_rec_rdata;
    assign _760 = _641 ? _759 : _598;
    assign _7889 = f_beat == _3290;
    assign _7890 = _7889 ? _760 : _600;
    assign _7887 = _626 == _1924;
    assign _7891 = _7887 ? _7890 : _600;
    assign _599 = _7891;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3335 <= _8032;
        else
            _3335 <= _599;
    end
    assign _7895 = _641 ? _7894 : _3335;
    assign _600 = _7895;
    assign _768 = _600[87:80];
    assign _766 = f_beat == _3290;
    assign _767 = f_in_fetch & _766;
    assign _770 = _767 ? _769 : _768;
    assign _771 = _770[7:7];
    assign _819 = _771 ? _818 : _1763;
    assign _850 = _819 < _849;
    assign _851 = _850 ? _849 : _819;
    assign _914 = _851 < _913;
    assign _915 = _914 ? _913 : _851;
    assign _1042 = _915 < _1041;
    assign _1043 = _1042 ? _1041 : _915;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1258 <= _1763;
        else
            _1258 <= _1043;
    end
    assign f_adjage0 = _641 ? _1261 : _1258;
    always @* begin
        case (f_winner)
        0:
            _7759 = f_adjage0;
        1:
            _7759 = f_adjage1;
        2:
            _7759 = f_adjage2;
        default:
            _7759 = f_adjage3;
        endcase
    end
    assign _7761 = f_entry_now ? _1763 : _7759;
    assign _7935 = { _1770,
                     _7761 };
    assign _7931 = f_pre_fix & f_tick;
    assign _7932 = { _7988,
                     _7931 };
    assign _7928 = _608 + _7985;
    assign _7924 = _608 == _1750;
    assign _7925 = ~ _7924;
    assign _805 = 9'b111111111;
    assign _806 = _602 == _805;
    assign _803 = 6'b111111;
    assign _802 = _602[5:0];
    assign _804 = _802 == _803;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7905 <= _5808;
        else
            _7905 <= _7902;
    end
    assign _7896 = 9'b000000001;
    assign _7897 = _602 + _7896;
    assign _7899 = f_start_ok ? _5808 : _7897;
    assign _601 = _7899;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7902 <= _5808;
        else
            _7902 <= _601;
    end
    assign _7906 = _641 ? _7905 : _7902;
    assign _602 = _7906;
    assign _799 = _602[2:0];
    assign _801 = _799 == _3132;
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
    assign _7926 = f_tick & _7925;
    assign _7929 = _7926 ? _7928 : _608;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7917 <= _1763;
        else
            _7917 <= _7914;
    end
    assign _7908 = _1901 ? _7740 : _1763;
    assign _7909 = f_in_eval ? _7908 : f_ent_rst;
    assign _7911 = f_start_ok ? _3132 : _7909;
    assign _603 = _7911;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7914 <= _1763;
        else
            _7914 <= _603;
    end
    assign _7918 = _641 ? _7917 : _7914;
    assign f_ent_rst = _7918;
    assign _7921 = f_ent_rst[1:1];
    assign _781 = _780[63:62];
    assign _783 = _781 == _3343;
    assign _784 = ~ _783;
    assign _778 = f_beat == _3287;
    assign _606 = host_pre_entry;
    assign _776 = _606 & f_in_fetch;
    assign _779 = _776 & _778;
    assign f_pre_fix = _779 & _784;
    assign _7922 = f_pre_fix & _7921;
    assign _7933 = _7922 ? _7932 : _7929;
    assign _7919 = f_a_rst[1:1];
    assign _7920 = f_act_en & _7919;
    assign _7936 = _7920 ? _7935 : _7933;
    assign _7938 = f_start_ok ? _1884 : _7936;
    assign _607 = _7938;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7941 <= _1884;
        else
            _7941 <= _607;
    end
    assign _7945 = _641 ? _7944 : _7941;
    assign _608 = _7945;
    assign _1355 = _1311[25:24];
    always @* begin
        case (_1355)
        0:
            _1356 = f_clk0;
        1:
            _1356 = _608;
        2:
            _1356 = _576;
        default:
            _1356 = _576;
        endcase
    end
    assign _1358 = _1356 == _1750;
    assign _1448 = _1358 ? _1447 : _1444;
    assign _734 = { f_in_eval,
                    f_in_eval };
    assign _735 = { _734,
                    _734 };
    assign _736 = { _735,
                    _735 };
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7961 <= _1933;
        else
            _7961 <= _7958;
    end
    assign _1323 = f_rec[511:400];
    assign f_chgmask3 = _1323[23:16];
    assign _1317 = f_rec[399:288];
    assign f_chgmask2 = _1317[23:16];
    assign f_chgmask0 = _716[23:16];
    always @* begin
        case (f_winner)
        0:
            _7951 = f_chgmask0;
        1:
            _7951 = f_chgmask1;
        2:
            _7951 = f_chgmask2;
        default:
            _7951 = f_chgmask3;
        endcase
    end
    assign _7952 = _1901 ? _7951 : _1933;
    assign _7953 = ~ _7952;
    assign f_watch = _780[57:50];
    assign _7948 = ~ f_watch;
    assign _7949 = f_changed_all & _7948;
    assign _7954 = _7949 & _7953;
    assign _610 = host_keep_chg;
    assign _7946 = f_in_eval & _610;
    assign _7955 = _7946 ? _7954 : _1933;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7958 <= _1933;
        else
            _7958 <= _7955;
    end
    assign _7962 = _641 ? _7961 : _7958;
    assign f_kept = _7962;
    assign _737 = f_kept & _736;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _730 <= _1933;
        else
            _730 <= _678;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _678 <= _1933;
        else
            _678 <= f_pins_s;
    end
    assign _731 = _641 ? _730 : _678;
    assign f_chg_now = f_pins_s ^ _731;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7975 <= _1933;
        else
            _7975 <= _7972;
    end
    assign _7964 = _626 == _1925;
    assign _7966 = _7964 ? _1933 : f_changed;
    assign _7963 = _626 == _1924;
    assign _7967 = _7963 ? f_changed_all : _7966;
    assign _7969 = f_start_ok ? _1933 : _7967;
    assign _612 = _7969;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7972 <= _1933;
        else
            _7972 <= _612;
    end
    assign _7976 = _641 ? _7975 : _7972;
    assign f_changed = _7976;
    assign _733 = f_changed | f_chg_now;
    assign f_changed_all = _733 | _737;
    assign _1349 = f_changed_all & f_chgmask1;
    assign _1351 = _1349 == _1933;
    assign _1352 = ~ _1351;
    assign f_chgmask1 = _1311[23:16];
    assign _1348 = f_chgmask1 == _1933;
    assign _1353 = _1348 | _1352;
    assign _1342 = _1311[7:0];
    assign _1340 = _1311[15:8];
    assign _615 = pins_in;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _672 <= _1933;
        else
            _672 <= _615;
    end
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_pins_s <= _1933;
        else
            f_pins_s <= _672;
    end
    assign _1341 = f_pins_s ^ _1340;
    assign _1343 = _1341 & _1342;
    assign _1345 = _1343 == _1933;
    assign _1311 = f_rec[287:176];
    assign f_valid1 = _1311[111:111];
    assign _1346 = f_valid1 & _1345;
    assign _1354 = _1346 & _1353;
    assign _1449 = _1354 & _1448;
    assign _1459 = _1449 & _1458;
    assign _1501 = _1459 & _1500;
    assign _1502 = f_in_eval & _1501;
    assign _1506 = _1502 & _1505;
    assign f_fire1 = _1506 & _1338;
    assign _1680 = f_fire1 ? _1924 : _1678;
    assign f_winner = f_fire0 ? _3343 : _1680;
    always @* begin
        case (f_winner)
        0:
            _7740 = _7736;
        1:
            _7740 = _7737;
        2:
            _7740 = _7738;
        default:
            _7740 = _7739;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7741 : _7740;
    assign _7977 = f_a_rst[0:0];
    assign _2941 = f_beat == _3281;
    assign f_in_fetch = _626 == _1924;
    assign f_entry_now = f_in_fetch & _2941;
    assign f_act_en = f_entry_now | _1901;
    assign _7978 = f_act_en & _7977;
    assign _7994 = _7978 ? _7993 : _7991;
    assign _7996 = f_start_ok ? _1884 : _7994;
    assign _616 = _7996;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _7999 <= _1884;
        else
            _7999 <= _616;
    end
    assign _8003 = _641 ? _8002 : _7999;
    assign f_clk0 = _8003;
    assign _3955 = _780[33:32];
    always @* begin
        case (_3955)
        0:
            _3956 = f_clk0;
        1:
            _3956 = _608;
        2:
            _3956 = _576;
        default:
            _3956 = _576;
        endcase
    end
    assign _3954 = _780[49:34];
    assign _3957 = _3954 < _3956;
    assign _780 = f_rec[63:0];
    assign _3952 = _780[31:31];
    assign _3950 = ~ _1901;
    assign _3951 = f_in_eval & _3950;
    assign _3953 = _3951 & _3952;
    assign _3958 = _3953 & _3957;
    assign _3960 = _3958 & _3959;
    assign _3968 = _3960 | f_unexp_now;
    assign f_viol_now = _3968 | f_amb_now;
    assign _8009 = f_viol_now ? _8008 : f_beat;
    assign _8012 = _1901 ? _8011 : _8009;
    assign _8005 = _626 == _1925;
    assign _8013 = _8005 ? _8012 : f_beat;
    assign _8004 = _626 == _1924;
    assign _8016 = _8004 ? _8015 : _8013;
    assign _8018 = f_start_ok ? _1763 : _8016;
    assign _618 = _8018;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8021 <= _1763;
        else
            _8021 <= _618;
    end
    assign _8025 = _641 ? _8024 : _8021;
    assign f_beat = _8025;
    assign _8028 = f_beat == _3281;
    assign _8029 = _8028 ? _760 : _621;
    assign _8026 = _626 == _1924;
    assign _8030 = _8026 ? _8029 : _621;
    assign _620 = _8030;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3323 <= _8032;
        else
            _3323 <= _620;
    end
    assign _8034 = _641 ? _8033 : _3323;
    assign _621 = _8034;
    assign f_rec = { _621,
                     _578,
                     _580,
                     _600 };
    assign _716 = f_rec[175:64];
    assign f_valid0 = _716[111:111];
    assign _724 = f_valid0 & _723;
    assign _744 = _724 & _743;
    assign _1081 = _744 & _1080;
    assign _1247 = _1081 & _1246;
    assign _1299 = _1247 & _1298;
    assign _1300 = f_in_eval & _1299;
    assign _1306 = _1300 & _1305;
    assign f_fire0 = _1306 & _1338;
    assign _1783 = f_fire0 | f_fire1;
    assign _1784 = _1783 | f_fire2;
    assign _1901 = _1784 | f_fire3;
    assign _8035 = ~ _1901;
    assign f_in_eval = _626 == _1925;
    assign _8036 = f_in_eval & _8035;
    assign _8037 = _8036 & f_viol_now;
    assign _8044 = _8037 & _8043;
    assign _622 = _8044;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3469 <= _1755;
        else
            _3469 <= _622;
    end
    assign _3470 = _641 & _3469;
    assign _5233 = _3470 & _562;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _3463 <= _1755;
        else
            _3463 <= _624;
    end
    assign _3464 = _641 & _3463;
    assign _624 = host_stop;
    assign _3465 = _624 | _3464;
    assign f_stop_me = _3465 | _5233;
    assign _8069 = f_stop_me ? _3343 : _8067;
    assign _8071 = f_start_ok ? _1924 : _8069;
    assign _625 = _8071;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _658 <= _3343;
        else
            _658 <= _625;
    end
    assign _8075 = _641 ? _8074 : _658;
    assign _626 = _8075;
    assign _654 = _626 == _3343;
    assign _662 = _654 & _661;
    assign _628 = host_verify;
    assign _5310 = _628 & _662;
    assign _5312 = _5310 & _5311;
    assign _8077 = _5312 ? _3301 : f_sweeping;
    assign _8087 = f_sweeping ? _8086 : _8077;
    assign _629 = _8087;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_sweeping <= _1755;
        else
            f_sweeping <= _629;
    end
    assign _8100 = f_sweeping ? _8099 : _8093;
    assign _630 = _8100;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            f_image_valid <= _1755;
        else
            f_image_valid <= _630;
    end
    assign _632 = host_start;
    assign _3352 = _632 & f_image_valid;
    assign _3366 = _3352 & _3365;
    assign _3369 = _3366 & _3368;
    assign _3374 = _3369 | _3373;
    assign vdd = 1'b1;
    assign _634 = clear;
    assign _636 = clock;
    assign _8101 = ~ _1098;
    assign _8102 = _641 & _8101;
    assign _637 = _8102;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _1098 <= _1755;
        else
            _1098 <= _637;
    end
    assign f_slot = _641 & _1098;
    assign _3348 = ~ f_slot;
    assign _3375 = _3348 & _3374;
    assign f_start_ok = _3375 | _3380;
    assign _8135 = f_start_ok ? _1933 : _8133;
    assign _638 = _8135;
    always @(posedge _636 or posedge _634) begin
        if (_634)
            _8138 <= _1933;
        else
            if (f_slot)
                _8138 <= _638;
    end
    assign _639 = _8138;
    assign _641 = host_dual;
    assign _3779 = { _641,
                     _641 };
    assign _3780 = { _3779,
                     _3779 };
    assign _3781 = { _3780,
                     _3780 };
    assign _643 = host_own;
    assign _3782 = _643 & _3781;
    assign _3783 = _3782 & _639;
    assign f_pout = _3783 | _3785;
    assign _3787 = f_pout[7:7];
    assign _645 = host_pin_src;
    assign _3778 = _645[23:21];
    always @* begin
        case (_3778)
        0:
            _3794 = _3787;
        1:
            _3794 = f_lane0_out;
        2:
            _3794 = _3788;
        3:
            _3794 = _3789;
        4:
            _3794 = _3791;
        5:
            _3794 = f_lane1_out;
        6:
            _3794 = _3792;
        default:
            _3794 = _3793;
        endcase
    end
    assign _647 = host_pin_src_hi;
    assign _3777 = _647[7:7];
    assign _3804 = _3777 ? _3803 : _3794;
    assign _3889 = { _3804,
                     _3816,
                     _3828,
                     _3840,
                     _3852,
                     _3864,
                     _3876,
                     _3888 };
    assign _8140 = _3889 & _8139;
    assign tr_gap = f_tr_gap;
    assign pins_out = _8140;
    assign pins_oe = _5260;
    assign st_running = _5227;
    assign st_in_entry = _5223;
    assign st_cur_loc = _5220;
    assign st_accepting = _5219;
    assign st_taken = _3949;
    assign st_taken_edge = _3985;
    assign st_viol = _3972;
    assign st_viol_kind = _3982;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _3626;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5206;
    assign st_rx_empty = _4992;
    assign st_vlog_data = _4990;
    assign st_vlog_empty = _4389;
    assign st_cov_rdata = _4399;
    assign st_irq = _4395;
    assign st_halted_viol = _132;
    assign st_rx_overflow = _4335;
    assign st_vlog_overflow = _4316;
    assign st_cov_overrun = _4308;
    assign st_host_err = _4253;
    assign st_host_err_cause = _4258;
    assign st_lane_active = _4194;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _4189;
    assign st_tx_underrun = _4166;
    assign st_digest = _3976;
    assign st_trip = trip_r;
    assign st_drops = _3776;
    assign st_lane_status = _3609;
    assign st_pkt_busy = _342;
    assign st_pkt_rdata = _3432;
    assign st_pkt_cnt = _3426;
    assign st_cnt = _3425;
    assign st_crc = _3421;
    assign st_spec_locs = _2035;
    assign st_trace_ptr = _1982;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3413;
    assign st_tbl_late = _3406;
    assign st_tbl_drops = _3387;
    assign st_busy = _3347;
    assign st_running_b = _3346;
    assign st_halted_viol_b = _3341;
    assign st_accepting_b = _3340;
    assign st_in_entry_b = _3316;
    assign st_cur_loc_b = _3312;
    assign st_own_err = _3259;
    assign st_own_err_what = _3264;
    assign ram_rec_addr = _2939;
    assign ram_rec_re = _2928;
    assign ram_rec_we = _2918;
    assign ram_rec_wdata = _2900;
    assign ram_rec_bm = _2192;
    assign ram_cov_addr = _1991;
    assign ram_cov_re = _1979;
    assign ram_cov_we = _1974;
    assign ram_cov_wdata = _1958;

endmodule
