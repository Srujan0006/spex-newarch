module spex_sim_top (
    host_drop_clear,
    host_lane_we,
    host_cov_re,
    host_two_we,
    host_tbl_we,
    host_err_clear,
    host_irq_ack,
    host_tx_wm,
    host_tx_wm_en,
    host_rx_wm,
    host_cov_we,
    host_cov_wdata,
    host_cov_addr,
    host_cov_wait,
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
    host_role_b,
    host_role,
    host_rec_wdata,
    host_pkt_wdata,
    host_start_loc_b,
    host_start_loc,
    host_recover_loc_b,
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
    host_halt_both,
    host_owners,
    host_lane0_dir,
    host_pkt0_en,
    host_rec_we,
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
    st_own_err_what
);

    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_two_we;
    input host_tbl_we;
    input host_err_clear;
    input host_irq_ack;
    input [4:0] host_tx_wm;
    input host_tx_wm_en;
    input [4:0] host_rx_wm;
    input host_cov_we;
    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
    input host_cov_wait;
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
    input [1:0] host_role_b;
    input [1:0] host_role;
    input [7:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [5:0] host_start_loc_b;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc_b;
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
    input host_halt_both;
    input [5:0] host_owners;
    input host_lane0_dir;
    input host_pkt0_en;
    input host_rec_we;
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

    wire [3:0] _2764;
    wire [2:0] _2793;
    wire [3:0] _2794;
    wire [2:0] _2791;
    wire [3:0] _2792;
    wire [3:0] _2795;
    wire [2:0] _2788;
    wire [3:0] _2789;
    wire [2:0] _2786;
    wire [3:0] _2787;
    wire [3:0] _2790;
    wire [3:0] _2796;
    wire [2:0] _2782;
    wire [3:0] _2783;
    wire [2:0] _2780;
    wire [3:0] _2781;
    wire [3:0] _2784;
    wire _2776;
    wire [3:0] _2778;
    wire _2773;
    wire [3:0] _2775;
    wire [3:0] _2779;
    wire [3:0] _2785;
    wire [3:0] _2797;
    wire _2769;
    wire [3:0] _2771;
    wire _2766;
    wire [3:0] _2768;
    wire [3:0] _2772;
    wire [3:0] _2798;
    wire [3:0] _2799;
    wire [3:0] _2801;
    wire [3:0] _1;
    reg [3:0] _2765;
    wire _2759;
    wire _2802;
    wire _2761;
    wire _2749;
    wire _2748;
    wire _2750;
    wire _2751;
    wire _2752;
    wire _2744;
    wire _2743;
    wire _2745;
    wire _2746;
    wire _2747;
    wire _2753;
    wire _2754;
    wire _2740;
    wire _2741;
    wire _2742;
    wire _2755;
    wire _2637;
    wire _2636;
    wire _2638;
    wire _2639;
    wire _2640;
    wire _2641;
    wire _2632;
    wire _2633;
    wire _2634;
    wire _2635;
    wire _2642;
    wire _2756;
    wire _2391;
    wire _2390;
    wire _2392;
    wire _2393;
    wire _2394;
    wire _2386;
    wire _2385;
    wire _2387;
    wire _2388;
    wire _2389;
    wire _2395;
    wire _2396;
    wire _2382;
    wire _2383;
    wire _2384;
    wire _2397;
    wire _2279;
    wire _2278;
    wire _2280;
    wire _2281;
    wire _2282;
    wire _2283;
    wire _2274;
    wire _2275;
    wire _2276;
    wire _2277;
    wire _2284;
    wire _2398;
    wire [1:0] _2031;
    wire _2032;
    wire _2030;
    wire _2033;
    wire _2034;
    wire _2028;
    wire _2029;
    wire _2035;
    wire _2006;
    wire _2007;
    wire _2008;
    wire _2009;
    wire _2010;
    wire [2:0] _2003;
    wire _2004;
    wire _2005;
    wire _2011;
    wire _1996;
    wire _1997;
    wire _1998;
    wire _1999;
    wire _2000;
    wire [2:0] _1993;
    wire _1994;
    wire _1995;
    wire _2001;
    wire _1987;
    wire _1988;
    wire _1989;
    wire _1990;
    wire _1991;
    wire _1985;
    wire _1986;
    wire _1992;
    wire _2002;
    wire _2012;
    wire _2036;
    wire _2399;
    wire _1974;
    wire _1975;
    wire _1976;
    wire _1977;
    wire _1978;
    wire _1972;
    wire _1973;
    wire _1979;
    wire _1964;
    wire _1965;
    wire _1966;
    wire _1967;
    wire _1968;
    wire _1962;
    wire _1963;
    wire _1969;
    wire _1955;
    wire _1956;
    wire _1957;
    wire _1958;
    wire _1959;
    wire _1953;
    wire _1954;
    wire _1960;
    wire _1970;
    wire _1980;
    wire _1946;
    wire _1947;
    wire _1948;
    wire _1949;
    wire _1950;
    wire _1940;
    wire _1941;
    wire _1942;
    wire _1943;
    wire _1944;
    wire _1938;
    wire _1939;
    wire _1945;
    wire _1951;
    wire _1981;
    wire _1934;
    wire _1935;
    wire _1936;
    wire _1982;
    wire [1:0] _1907;
    wire _1908;
    wire _1909;
    wire _1905;
    wire _1903;
    wire _1886;
    wire _1904;
    wire _1906;
    wire _1910;
    wire [7:0] _1870;
    wire [7:0] _1868;
    wire [7:0] _1858;
    wire [7:0] _1869;
    wire _1871;
    wire _1872;
    wire _1794;
    wire _1873;
    wire _1911;
    wire _1983;
    wire _2400;
    wire _2757;
    wire _2762;
    wire _2803;
    wire _2805;
    wire _3;
    reg _2760;
    wire [5:0] _2812;
    wire [1:0] _2806;
    wire [3:0] _2807;
    wire [5:0] _2808;
    wire [5:0] _2813;
    wire [1:0] _2817;
    wire _2819;
    wire _2820;
    wire [127:0] _2840;
    wire [127:0] _2836;
    wire [127:0] _2832;
    wire [127:0] _2828;
    wire [511:0] _2841;
    wire [63:0] _2842;
    wire _2843;
    wire [1:0] _2822;
    wire [1:0] _2821;
    wire _2823;
    wire _2824;
    wire _2844;
    wire _2845;
    wire [1:0] _2847;
    wire [1:0] _2846;
    wire _2848;
    wire _2849;
    wire _2850;
    wire _2858;
    wire [3:0] _3045;
    wire [3:0] _3046;
    wire [3:0] _3041;
    wire _3042;
    wire _3043;
    wire _3044;
    wire [3:0] _3047;
    wire [3:0] _3049;
    wire [3:0] _11;
    reg [3:0] _3040;
    wire _3036;
    wire f_tb_lost;
    wire _3054;
    wire _3050;
    wire _3055;
    wire _3056;
    wire _3061;
    wire _3063;
    wire _13;
    reg _3059;
    wire _3098;
    wire _3099;
    wire _3101;
    wire _15;
    reg _3096;
    wire [7:0] _3111;
    wire [23:0] _3112;
    wire [7:0] _3139;
    wire [7:0] _23;
    reg [7:0] _3118;
    wire [2:0] _3215;
    wire [2:0] _3185;
    wire [2:0] _3186;
    wire [2:0] _3216;
    wire [2:0] _3218;
    wire [2:0] _3220;
    wire [2:0] _26;
    reg [2:0] _3182;
    wire [7:0] _3294;
    wire [2:0] _3287;
    wire [2:0] _3257;
    wire [2:0] _3258;
    wire [2:0] _3288;
    wire [2:0] _3290;
    wire [2:0] _3292;
    wire [2:0] _27;
    reg [2:0] _3254;
    wire [7:0] _3293;
    wire [15:0] _3295;
    wire [7:0] _3335;
    wire [7:0] _3336;
    wire [7:0] _3331;
    wire _3332;
    wire _3333;
    wire _3324;
    wire _3321;
    wire _3322;
    wire _3318;
    wire _3315;
    wire _3316;
    wire _3317;
    wire _3319;
    wire _3323;
    wire _3325;
    wire _3314;
    wire _3326;
    wire _3327;
    wire _3334;
    wire [7:0] _3337;
    wire [7:0] _3339;
    wire [7:0] _29;
    reg [7:0] _3330;
    wire [7:0] _3387;
    wire _3383;
    wire _3384;
    wire _3375;
    wire _3372;
    wire _3373;
    wire _3369;
    wire _3366;
    wire _3367;
    wire _3368;
    wire _3370;
    wire _3374;
    wire _3376;
    wire _3313;
    wire _3364;
    wire _3365;
    wire _3377;
    wire _3378;
    wire _3385;
    wire [7:0] _3388;
    wire [7:0] _3390;
    wire [7:0] _30;
    reg [7:0] _3381;
    wire [7:0] _3417;
    wire _3413;
    wire _3414;
    wire _3407;
    wire _3408;
    wire _3415;
    wire [7:0] _3418;
    wire [7:0] _3420;
    wire [7:0] _31;
    reg [7:0] _3411;
    wire [7:0] _3432;
    wire _3428;
    wire _3429;
    wire _3430;
    wire [7:0] _3433;
    wire [7:0] _3435;
    wire [7:0] _32;
    reg [7:0] _3426;
    wire [7:0] _3476;
    wire _3472;
    wire _3473;
    wire _3467;
    wire _3474;
    wire [7:0] _3477;
    wire _34;
    wire [7:0] _3479;
    wire [7:0] _35;
    reg [7:0] _3470;
    wire [39:0] _3480;
    wire _3640;
    wire _3641;
    wire _3638;
    wire _3642;
    reg [7:0] _3632;
    wire [7:0] _3623;
    wire [7:0] _3624;
    wire [7:0] _3625;
    reg [7:0] _3628;
    wire [7:0] _3610;
    wire [7:0] _37;
    wire [7:0] _3611;
    reg [7:0] _3614;
    wire [7:0] _3629;
    wire [7:0] _3633;
    wire _3635;
    wire _3636;
    wire _3607;
    wire _3608;
    wire _3605;
    wire _3609;
    wire _3601;
    wire [5:0] _3599;
    wire _3600;
    wire _3602;
    wire _3598;
    wire _3603;
    wire [3:0] f_trip_now;
    wire [3:0] _3644;
    wire [3:0] _3646;
    wire [3:0] _38;
    reg [3:0] trip_r;
    wire [31:0] _3679;
    wire [31:0] _3855;
    wire _3853;
    wire [31:0] _3856;
    wire _3845;
    wire [31:0] _3848;
    wire _3837;
    wire [31:0] _3840;
    wire _3829;
    wire [31:0] _3832;
    wire _3821;
    wire [31:0] _3824;
    wire _3813;
    wire [31:0] _3816;
    wire _3805;
    wire [31:0] _3808;
    wire _3797;
    wire [31:0] _3800;
    wire _3789;
    wire [31:0] _3792;
    wire _3781;
    wire [31:0] _3784;
    wire _3773;
    wire [31:0] _3776;
    wire _3765;
    wire [31:0] _3768;
    wire _3757;
    wire [31:0] _3760;
    wire _3749;
    wire [31:0] _3752;
    wire _3741;
    wire [31:0] _3744;
    wire _3733;
    wire [31:0] _3736;
    wire _3725;
    wire [31:0] _3728;
    wire _3717;
    wire [31:0] _3720;
    wire _3709;
    wire [31:0] _3712;
    wire _3701;
    wire [31:0] _3704;
    wire [11:0] _3695;
    wire [7:0] _3693;
    wire [5:0] _3692;
    wire [1:0] _3690;
    wire [1:0] _3691;
    wire [19:0] _3694;
    wire [31:0] _3696;
    wire [31:0] _3697;
    wire [30:0] _3698;
    wire [31:0] _3700;
    wire [31:0] _3705;
    wire [30:0] _3706;
    wire [31:0] _3708;
    wire [31:0] _3713;
    wire [30:0] _3714;
    wire [31:0] _3716;
    wire [31:0] _3721;
    wire [30:0] _3722;
    wire [31:0] _3724;
    wire [31:0] _3729;
    wire [30:0] _3730;
    wire [31:0] _3732;
    wire [31:0] _3737;
    wire [30:0] _3738;
    wire [31:0] _3740;
    wire [31:0] _3745;
    wire [30:0] _3746;
    wire [31:0] _3748;
    wire [31:0] _3753;
    wire [30:0] _3754;
    wire [31:0] _3756;
    wire [31:0] _3761;
    wire [30:0] _3762;
    wire [31:0] _3764;
    wire [31:0] _3769;
    wire [30:0] _3770;
    wire [31:0] _3772;
    wire [31:0] _3777;
    wire [30:0] _3778;
    wire [31:0] _3780;
    wire [31:0] _3785;
    wire [30:0] _3786;
    wire [31:0] _3788;
    wire [31:0] _3793;
    wire [30:0] _3794;
    wire [31:0] _3796;
    wire [31:0] _3801;
    wire [30:0] _3802;
    wire [31:0] _3804;
    wire [31:0] _3809;
    wire [30:0] _3810;
    wire [31:0] _3812;
    wire [31:0] _3817;
    wire [30:0] _3818;
    wire [31:0] _3820;
    wire [31:0] _3825;
    wire [30:0] _3826;
    wire [31:0] _3828;
    wire [31:0] _3833;
    wire [30:0] _3834;
    wire [31:0] _3836;
    wire [31:0] _3841;
    wire [30:0] _3842;
    wire [31:0] _3844;
    wire [31:0] _3849;
    wire [30:0] _3850;
    wire [31:0] _3852;
    wire [31:0] _3857;
    wire _3677;
    wire [31:0] _3858;
    reg _3649;
    wire _3650;
    wire [31:0] _3860;
    wire [31:0] _40;
    reg [31:0] _3680;
    wire _2619;
    wire _2631;
    wire _2261;
    wire _2273;
    wire _3866;
    wire _3865;
    wire _3867;
    wire _3872;
    wire _3874;
    wire _42;
    reg _3870;
    wire _3890;
    wire _3895;
    wire _3897;
    wire _44;
    reg _3893;
    wire [1:0] _3898;
    wire [2:0] _3974;
    wire [2:0] _3976;
    wire [2:0] _49;
    reg [2:0] _3973;
    wire _3969;
    wire [2:0] _3959;
    wire [2:0] _3956;
    wire [2:0] _3960;
    wire [2:0] _3952;
    wire [2:0] _3953;
    wire [2:0] _3961;
    wire _3939;
    wire _3935;
    wire _3936;
    wire _3937;
    wire _3938;
    wire _3940;
    wire _3946;
    wire _3928;
    wire _3929;
    wire _3927;
    wire _3930;
    wire _3931;
    wire _3932;
    wire _3924;
    wire _3925;
    wire [1:0] _52;
    wire _3922;
    wire _3923;
    wire _3926;
    wire _3933;
    wire _3915;
    wire _3919;
    wire _3911;
    wire _3912;
    wire _3907;
    wire _3913;
    wire _3905;
    wire _54;
    wire _3904;
    wire _3906;
    wire _3914;
    wire _3920;
    wire _3902;
    wire _56;
    wire _58;
    wire _3899;
    wire _3900;
    wire _3901;
    wire _3903;
    wire _3921;
    wire _3934;
    wire _3947;
    wire [2:0] _3962;
    wire _3964;
    wire _3965;
    wire _3970;
    wire _3978;
    wire _60;
    wire _3980;
    wire _61;
    reg _3968;
    wire _3988;
    wire _3465;
    wire _3464;
    wire _3466;
    wire _3462;
    wire f_cov_drop;
    wire _3981;
    wire _3986;
    wire _3989;
    wire _63;
    reg _3984;
    wire _3996;
    wire _3423;
    wire _3994;
    wire _3997;
    wire _65;
    reg _3992;
    wire _4036;
    wire _4010;
    wire f_pkt_drop1;
    wire _67;
    wire _4021;
    wire f_pkt_drop0;
    wire _68;
    wire _4028;
    wire _4026;
    wire _3405;
    wire _3398;
    wire _3406;
    wire _3362;
    wire _3358;
    wire _3363;
    wire _4023;
    wire _69;
    wire _4024;
    wire _4025;
    wire _4027;
    wire _4029;
    wire _4034;
    wire _4037;
    wire _70;
    reg _4032;
    wire _4048;
    wire _4038;
    wire _4039;
    wire _4044;
    wire _74;
    wire _4046;
    wire _4049;
    wire _75;
    reg _4042;
    wire _4090;
    wire _4071;
    wire _4059;
    wire _4061;
    wire _4057;
    wire _4063;
    wire _4064;
    wire _4065;
    reg _4052;
    wire _76;
    wire _4053;
    wire _77;
    wire _4055;
    wire _4066;
    wire _4068;
    wire _78;
    reg _4072;
    wire _79;
    wire _4087;
    wire [4:0] _81;
    wire [5:0] _4080;
    wire _4081;
    wire _4082;
    wire _83;
    wire _4083;
    wire [4:0] _4075;
    wire [4:0] _4073;
    wire [4:0] _85;
    wire _4074;
    wire [4:0] _4076;
    wire [5:0] _4077;
    wire _4078;
    wire _4079;
    wire _4084;
    wire _4088;
    wire _4089;
    wire _4091;
    wire _4092;
    wire _4256;
    wire _4254;
    wire _4253;
    wire _4255;
    wire _4257;
    wire _4245;
    wire _4243;
    wire _4241;
    wire _4239;
    wire _4237;
    wire _88;
    wire _4236;
    wire _4238;
    wire _4240;
    wire _4242;
    wire _4244;
    wire f_host_cov_we;
    wire _4247;
    wire _4248;
    wire [23:0] _4094;
    wire [23:0] _4097;
    wire [23:0] _4098;
    wire [23:0] _89;
    reg [23:0] _4095;
    wire [31:0] _4234;
    wire [11:0] _4228;
    wire _4225;
    wire _4226;
    wire [11:0] _4227;
    wire _4229;
    wire [11:0] _4230;
    wire [11:0] _4231;
    wire [11:0] _4140;
    wire [11:0] _4137;
    wire [12:0] _4134;
    wire [9:0] _4131;
    wire [12:0] _4132;
    wire [12:0] _4133;
    wire [2:0] _4103;
    wire [2:0] _4104;
    wire [2:0] _90;
    reg [2:0] _4128;
    wire [12:0] _4129;
    wire [12:0] _4112;
    wire [12:0] _4110;
    wire [12:0] _4109;
    wire [15:0] _4105;
    wire _4108;
    wire [12:0] _4111;
    wire [12:0] _4113;
    wire [12:0] _91;
    reg [12:0] _4124;
    wire _4130;
    wire [12:0] _4135;
    wire [12:0] _4121;
    wire _4136;
    wire [11:0] _4139;
    wire _4116;
    wire [15:0] _4114;
    wire _4115;
    wire _4117;
    wire _92;
    reg _4120;
    wire [11:0] _4141;
    wire [11:0] _93;
    reg [11:0] _4218;
    wire [11:0] _4144;
    wire [15:0] _4142;
    wire _4143;
    wire [11:0] _4146;
    wire [11:0] _94;
    reg [11:0] _4215;
    wire _4219;
    wire _4220;
    wire [11:0] _4221;
    wire [11:0] _4212;
    wire _4222;
    wire [11:0] _4223;
    wire _4211;
    wire [11:0] _4224;
    wire [7:0] _4207;
    wire _95;
    reg f_s2_two;
    wire [1:0] _4203;
    wire [6:0] _4197;
    wire [8:0] _4204;
    wire [7:0] _4195;
    wire [8:0] _4196;
    wire [8:0] _4205;
    wire _4206;
    wire [7:0] _4209;
    wire [31:0] _4232;
    wire [31:0] _97;
    wire [31:0] _4233;
    wire [31:0] _4235;
    reg [31:0] _4249[0:255];
    wire [7:0] _98;
    reg [7:0] _4193;
    wire [7:0] _99;
    reg [7:0] f_s2_addr;
    wire [7:0] _101;
    wire [7:0] _4186;
    wire _4162;
    wire _4158;
    wire _4159;
    wire _3457;
    wire _3460;
    wire _103;
    wire _3454;
    wire [24:0] _4101;
    reg [2:0] _4099;
    wire _4153;
    wire [12:0] _4149;
    reg [1:0] _4106;
    reg [15:0] _4107;
    wire _4148;
    wire [12:0] _4151;
    wire [24:0] _4154;
    wire [24:0] _4155;
    wire [24:0] _104;
    reg [24:0] f_wt_d;
    wire [7:0] _4156;
    wire _3458;
    wire _3459;
    wire [7:0] _4157;
    wire [7:0] _105;
    reg [7:0] f_s1_addr;
    wire [7:0] f_cov_addr;
    wire _3447;
    wire _3442;
    wire _3448;
    wire _3449;
    wire _3450;
    wire _3455;
    wire _3456;
    wire _3461;
    wire _4160;
    wire _106;
    reg f_wt_v;
    wire _3437;
    wire _3436;
    wire f_cov_fire;
    wire _4161;
    wire _4163;
    wire _107;
    reg f_s1_v;
    wire _108;
    reg f_s2_v;
    wire [7:0] _4190;
    wire _110;
    wire [7:0] _4165;
    wire [7:0] _4166;
    wire [7:0] _4168;
    wire [7:0] _111;
    reg [7:0] _3104;
    wire _4170;
    wire _4172;
    wire _4173;
    wire _4175;
    wire _112;
    reg tr_full;
    wire _3091;
    wire _3092;
    wire [23:0] _3084;
    wire [23:0] _4178;
    wire [23:0] _4177;
    wire [23:0] _4179;
    wire [23:0] _4180;
    wire [23:0] _113;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _3085;
    wire [7:0] _115;
    wire [7:0] _3074;
    wire [7:0] _3075;
    wire _3077;
    wire _3078;
    wire _3072;
    wire _3073;
    wire _3079;
    wire _4182;
    wire _4184;
    wire _116;
    reg f_tr_first;
    wire _3080;
    wire _3086;
    wire _3067;
    wire _4185;
    wire _117;
    reg f_tr_on;
    wire _3068;
    wire _3087;
    wire _3093;
    wire _118;
    reg f_tw_v;
    wire [7:0] _4194;
    wire [31:0] _4250;
    reg [31:0] _4258;
    wire [31:0] _119;
    wire _4259;
    wire _4260;
    wire [31:0] _4262;
    wire _4850;
    wire _4851;
    wire [47:0] _4848;
    reg [47:0] _4852;
    wire _4844;
    wire _4845;
    reg [47:0] _4846;
    wire _4838;
    wire _4839;
    reg [47:0] _4840;
    wire [1:0] _4269;
    wire [1:0] _4270;
    wire [1:0] _122;
    reg [1:0] _4267;
    wire _4832;
    wire _4833;
    wire [3:0] _4805;
    wire [27:0] _4278;
    wire [27:0] _4280;
    wire [27:0] _4281;
    wire [3:0] _4274;
    wire _4276;
    wire [27:0] _4282;
    wire [27:0] _123;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _4802;
    wire [3:0] _4799;
    reg [2:0] _4307;
    wire [2:0] _4297;
    wire _4293;
    wire _4294;
    wire _4291;
    wire _4295;
    wire [2:0] _4298;
    wire _4288;
    wire _4289;
    wire _4286;
    wire _4285;
    wire _4287;
    wire _4290;
    wire [2:0] _4300;
    wire _4284;
    wire [2:0] _4301;
    wire [2:0] _124;
    reg [2:0] _4304;
    wire [2:0] _4308;
    wire [2:0] _125;
    wire _4790;
    wire [2:0] _4792;
    reg [2:0] _4332;
    wire [2:0] _4322;
    wire _4318;
    wire _4319;
    wire _4316;
    wire _4320;
    wire [2:0] _4323;
    wire _4313;
    wire _4314;
    wire _4311;
    wire _4310;
    wire _4312;
    wire _4315;
    wire [2:0] _4325;
    wire _4309;
    wire [2:0] _4326;
    wire [2:0] _126;
    reg [2:0] _4329;
    wire [2:0] _4333;
    wire [2:0] _127;
    wire _4787;
    wire [2:0] _4789;
    wire [2:0] _4793;
    reg [2:0] _4357;
    wire [2:0] _4347;
    wire _4343;
    wire _4344;
    wire _4341;
    wire _4345;
    wire [2:0] _4348;
    wire _4338;
    wire _4339;
    wire _4336;
    wire _4335;
    wire _4337;
    wire _4340;
    wire [2:0] _4350;
    wire _4334;
    wire [2:0] _4351;
    wire [2:0] _128;
    reg [2:0] _4354;
    wire [2:0] _4358;
    wire [2:0] _129;
    wire _4783;
    wire [2:0] _4785;
    reg [2:0] _4382;
    wire [2:0] _4372;
    wire _4368;
    wire _4369;
    wire _4366;
    wire _4370;
    wire [2:0] _4373;
    wire _4363;
    wire _4364;
    wire _4361;
    wire _4360;
    wire _4362;
    wire _4365;
    wire [2:0] _4375;
    wire _4359;
    wire [2:0] _4376;
    wire [2:0] _130;
    reg [2:0] _4379;
    wire [2:0] _4383;
    wire [2:0] _131;
    wire _4780;
    wire [2:0] _4782;
    wire [2:0] _4786;
    wire [2:0] _4794;
    reg [2:0] _4407;
    wire [2:0] _4397;
    wire _4393;
    wire _4394;
    wire _4391;
    wire _4395;
    wire [2:0] _4398;
    wire _4388;
    wire _4389;
    wire _4386;
    wire _4385;
    wire _4387;
    wire _4390;
    wire [2:0] _4400;
    wire _4384;
    wire [2:0] _4401;
    wire [2:0] _132;
    reg [2:0] _4404;
    wire [2:0] _4408;
    wire [2:0] _133;
    wire _4775;
    wire [2:0] _4777;
    reg [2:0] _4432;
    wire [2:0] _4422;
    wire _4418;
    wire _4419;
    wire _4416;
    wire _4420;
    wire [2:0] _4423;
    wire _4413;
    wire _4414;
    wire _4411;
    wire _4410;
    wire _4412;
    wire _4415;
    wire [2:0] _4425;
    wire _4409;
    wire [2:0] _4426;
    wire [2:0] _134;
    reg [2:0] _4429;
    wire [2:0] _4433;
    wire [2:0] _135;
    wire _4772;
    wire [2:0] _4774;
    wire [2:0] _4778;
    reg [2:0] _4457;
    wire [2:0] _4447;
    wire _4443;
    wire _4444;
    wire _4441;
    wire _4445;
    wire [2:0] _4448;
    wire _4438;
    wire _4439;
    wire _4436;
    wire _4435;
    wire _4437;
    wire _4440;
    wire [2:0] _4450;
    wire _4434;
    wire [2:0] _4451;
    wire [2:0] _136;
    reg [2:0] _4454;
    wire [2:0] _4458;
    wire [2:0] _137;
    wire _4768;
    wire [2:0] _4770;
    reg [2:0] _4482;
    wire [2:0] _4472;
    wire _4468;
    wire _4469;
    wire _4466;
    wire _4470;
    wire [2:0] _4473;
    wire _4463;
    wire _4464;
    wire _4461;
    wire _4460;
    wire _4462;
    wire _4465;
    wire [2:0] _4475;
    wire _4459;
    wire [2:0] _4476;
    wire [2:0] _138;
    reg [2:0] _4479;
    wire [2:0] _4483;
    wire [2:0] _139;
    wire _4765;
    wire [2:0] _4767;
    wire [2:0] _4771;
    wire [2:0] _4779;
    wire [2:0] _4795;
    wire _4760;
    wire _4759;
    wire _4761;
    wire _4757;
    wire _4756;
    wire _4758;
    wire _4762;
    wire _4753;
    wire _4752;
    wire _4754;
    wire _4750;
    wire _4749;
    wire _4751;
    wire _4755;
    wire _4763;
    wire [2:0] _4796;
    reg [2:0] _4508;
    wire [2:0] _4498;
    wire _4494;
    wire _4495;
    wire _4492;
    wire _4496;
    wire [2:0] _4499;
    wire _4489;
    wire _4490;
    wire _4488;
    wire _4491;
    wire [2:0] _4501;
    wire _4485;
    wire [2:0] _4487;
    wire _4484;
    wire [2:0] _4502;
    wire [2:0] _140;
    reg [2:0] _4505;
    wire [2:0] _4509;
    wire [2:0] _141;
    wire _4738;
    wire _4737;
    wire _4739;
    wire [2:0] _4741;
    reg [2:0] _4534;
    wire [2:0] _4524;
    wire _4520;
    wire _4521;
    wire _4518;
    wire _4522;
    wire [2:0] _4525;
    wire _4515;
    wire _4516;
    wire _4514;
    wire _4517;
    wire [2:0] _4527;
    wire _4511;
    wire [2:0] _4513;
    wire _4510;
    wire [2:0] _4528;
    wire [2:0] _142;
    reg [2:0] _4531;
    wire [2:0] _4535;
    wire [2:0] _143;
    wire _4733;
    wire _4732;
    wire _4734;
    wire [2:0] _4736;
    wire _4742;
    wire [2:0] _4743;
    reg [2:0] _4560;
    wire [2:0] _4550;
    wire _4546;
    wire _4547;
    wire _4544;
    wire _4548;
    wire [2:0] _4551;
    wire _4541;
    wire _4542;
    wire _4540;
    wire _4543;
    wire [2:0] _4553;
    wire _4537;
    wire [2:0] _4539;
    wire _4536;
    wire [2:0] _4554;
    wire [2:0] _144;
    reg [2:0] _4557;
    wire [2:0] _4561;
    wire [2:0] _145;
    wire _4726;
    wire _4725;
    wire _4727;
    wire [2:0] _4729;
    reg [2:0] _4586;
    wire [2:0] _4576;
    wire _4572;
    wire _4573;
    wire _4570;
    wire _4574;
    wire [2:0] _4577;
    wire _4567;
    wire _4568;
    wire _4566;
    wire _4569;
    wire [2:0] _4579;
    wire _4563;
    wire [2:0] _4565;
    wire _4562;
    wire [2:0] _4580;
    wire [2:0] _146;
    reg [2:0] _4583;
    wire [2:0] _4587;
    wire [2:0] _147;
    wire _4721;
    wire _4720;
    wire _4722;
    wire [2:0] _4724;
    wire _4730;
    wire [2:0] _4731;
    wire _4744;
    wire [2:0] _4745;
    reg [2:0] _4612;
    wire [2:0] _4602;
    wire _4598;
    wire _4599;
    wire _4596;
    wire _4600;
    wire [2:0] _4603;
    wire _4593;
    wire _4594;
    wire _4592;
    wire _4595;
    wire [2:0] _4605;
    wire _4589;
    wire [2:0] _4591;
    wire _4588;
    wire [2:0] _4606;
    wire [2:0] _148;
    reg [2:0] _4609;
    wire [2:0] _4613;
    wire [2:0] _149;
    wire _4712;
    wire _4711;
    wire _4713;
    wire [2:0] _4715;
    reg [2:0] _4638;
    wire [2:0] _4628;
    wire _4624;
    wire _4625;
    wire _4622;
    wire _4626;
    wire [2:0] _4629;
    wire _4619;
    wire _4620;
    wire _4618;
    wire _4621;
    wire [2:0] _4631;
    wire _4615;
    wire [2:0] _4617;
    wire _4614;
    wire [2:0] _4632;
    wire [2:0] _150;
    reg [2:0] _4635;
    wire [2:0] _4639;
    wire [2:0] _151;
    wire _4707;
    wire _4706;
    wire _4708;
    wire [2:0] _4710;
    wire _4716;
    wire [2:0] _4717;
    reg [2:0] _4664;
    wire [2:0] _4654;
    wire _4650;
    wire _4651;
    wire _4648;
    wire _4652;
    wire [2:0] _4655;
    wire _4645;
    wire _4646;
    wire _4644;
    wire _4647;
    wire [2:0] _4657;
    wire _4641;
    wire [2:0] _4643;
    wire _4640;
    wire [2:0] _4658;
    wire [2:0] _152;
    reg [2:0] _4661;
    wire [2:0] _4665;
    wire [2:0] _153;
    wire _4700;
    wire _4699;
    wire _4701;
    wire [2:0] _4703;
    reg [2:0] _4690;
    wire [2:0] _4680;
    wire _4676;
    wire _4677;
    wire _4674;
    wire _4678;
    wire [2:0] _4681;
    wire _4671;
    wire _4672;
    wire _4670;
    wire _4673;
    wire [2:0] _4683;
    wire _4667;
    wire [2:0] _4669;
    wire _4666;
    wire [2:0] _4684;
    wire [2:0] _154;
    reg [2:0] _4687;
    wire [2:0] _4691;
    wire [2:0] _155;
    wire _4695;
    wire _4694;
    wire _4696;
    wire [2:0] _4698;
    wire _4704;
    wire [2:0] _4705;
    wire _4718;
    wire [2:0] _4719;
    wire _4746;
    wire [2:0] _4747;
    wire [2:0] _4748;
    wire [2:0] _4797;
    wire [3:0] _4798;
    wire [3:0] _4800;
    wire [3:0] _4692;
    wire _4801;
    wire [27:0] _4804;
    wire [31:0] _4806;
    wire [47:0] _4807;
    reg [47:0] _4810;
    wire [47:0] _156;
    reg [47:0] _4834;
    wire [1:0] _4827;
    wire [2:0] _4817;
    wire [2:0] _4815;
    wire [2:0] _4818;
    wire _3422;
    wire _4263;
    wire _4264;
    wire _4813;
    wire [2:0] _4819;
    reg [2:0] _4822;
    wire [2:0] _157;
    wire _4086;
    wire _4811;
    wire _159;
    wire _4812;
    wire [1:0] _4828;
    wire [1:0] _160;
    reg [1:0] _4825;
    reg [47:0] _4853;
    wire [4:0] _5065;
    wire _5066;
    wire _5067;
    reg [7:0] _5068;
    wire [4:0] _5059;
    wire _5060;
    wire _5061;
    reg [7:0] _5062;
    wire [4:0] _5053;
    wire _5054;
    wire _5055;
    reg [7:0] _5056;
    wire [4:0] _5047;
    wire _5048;
    wire _5049;
    reg [7:0] _5050;
    wire [4:0] _5041;
    wire _5042;
    wire _5043;
    reg [7:0] _5044;
    wire [4:0] _5035;
    wire _5036;
    wire _5037;
    reg [7:0] _5038;
    wire [4:0] _5029;
    wire _5030;
    wire _5031;
    reg [7:0] _5032;
    wire [4:0] _5023;
    wire _5024;
    wire _5025;
    reg [7:0] _5026;
    wire [4:0] _5017;
    wire _5018;
    wire _5019;
    reg [7:0] _5020;
    wire [4:0] _5011;
    wire _5012;
    wire _5013;
    reg [7:0] _5014;
    wire [4:0] _5005;
    wire _5006;
    wire _5007;
    reg [7:0] _5008;
    wire [4:0] _4999;
    wire _5000;
    wire _5001;
    reg [7:0] _5002;
    wire [4:0] _4993;
    wire _4994;
    wire _4995;
    reg [7:0] _4996;
    wire [4:0] _4987;
    wire _4988;
    wire _4989;
    reg [7:0] _4990;
    wire [4:0] _4981;
    wire _4982;
    wire _4983;
    reg [7:0] _4984;
    wire [4:0] _4975;
    wire _4976;
    wire _4977;
    reg [7:0] _4978;
    wire [4:0] _4969;
    wire _4970;
    wire _4971;
    reg [7:0] _4972;
    wire [4:0] _4963;
    wire _4964;
    wire _4965;
    reg [7:0] _4966;
    wire [4:0] _4957;
    wire _4958;
    wire _4959;
    reg [7:0] _4960;
    wire [4:0] _4951;
    wire _4952;
    wire _4953;
    reg [7:0] _4954;
    wire [4:0] _4945;
    wire _4946;
    wire _4947;
    reg [7:0] _4948;
    wire [4:0] _4939;
    wire _4940;
    wire _4941;
    reg [7:0] _4942;
    wire [4:0] _4933;
    wire _4934;
    wire _4935;
    reg [7:0] _4936;
    wire [4:0] _4927;
    wire _4928;
    wire _4929;
    reg [7:0] _4930;
    wire [4:0] _4921;
    wire _4922;
    wire _4923;
    reg [7:0] _4924;
    wire [4:0] _4915;
    wire _4916;
    wire _4917;
    reg [7:0] _4918;
    wire [4:0] _4909;
    wire _4910;
    wire _4911;
    reg [7:0] _4912;
    wire [4:0] _4903;
    wire _4904;
    wire _4905;
    reg [7:0] _4906;
    wire [4:0] _4897;
    wire _4898;
    wire _4899;
    reg [7:0] _4900;
    wire [4:0] _4891;
    wire _4892;
    wire _4893;
    reg [7:0] _4894;
    wire _4886;
    wire _4887;
    reg [7:0] _4888;
    wire [4:0] _4866;
    wire [4:0] _4867;
    wire [4:0] _4861;
    wire [4:0] _4862;
    wire [4:0] _4868;
    reg [4:0] _4871;
    wire [4:0] _163;
    wire _4880;
    wire _4881;
    reg [7:0] _4882;
    wire [4:0] _4875;
    wire [4:0] _4876;
    wire [4:0] _164;
    reg [4:0] _4865;
    reg [7:0] _5069;
    wire [31:0] _5070;
    wire [31:0] _5071;
    wire [31:0] _168;
    reg [31:0] ts_reg;
    wire [1:0] _3681;
    wire [1:0] _3683;
    reg [1:0] _3686;
    reg _3676;
    reg [1:0] _3689;
    reg _3653;
    wire [127:0] _5078;
    wire [127:0] _5077;
    wire [127:0] _5076;
    wire [127:0] _5075;
    wire [511:0] _5079;
    wire [63:0] _5080;
    wire _5081;
    wire [1:0] _5072;
    wire _5074;
    wire _5082;
    wire [5:0] _5083;
    wire [1:0] _5084;
    wire _5086;
    wire [1:0] _5087;
    wire _5089;
    wire _5090;
    wire [7:0] _5121;
    wire [7:0] _5122;
    wire [7:0] _3620;
    wire [7:0] _3621;
    wire [7:0] _5107;
    wire [7:0] _5105;
    wire [7:0] _5104;
    wire [7:0] _5103;
    wire [7:0] _5102;
    reg [7:0] _5106;
    wire [7:0] _5108;
    wire [7:0] _5109;
    wire [7:0] _5100;
    wire [7:0] _5101;
    wire [7:0] _5110;
    wire [7:0] _5112;
    wire _5093;
    reg [7:0] _5094;
    wire [7:0] _178;
    wire [7:0] _5095;
    wire [7:0] _179;
    wire [7:0] _5113;
    wire [7:0] _5115;
    wire [7:0] _5117;
    wire [7:0] _180;
    reg [7:0] _5120;
    wire [7:0] _181;
    wire [1:0] _3615;
    wire [3:0] _3616;
    wire [7:0] _3617;
    wire [7:0] _3618;
    wire [7:0] _3619;
    wire [7:0] f_poe;
    wire [7:0] _5123;
    wire [7:0] _184;
    wire [7:0] _8273;
    reg _3591;
    wire _3589;
    wire _3588;
    wire _3586;
    wire _3587;
    wire _3585;
    wire _3584;
    wire _3583;
    wire [2:0] _3582;
    reg _3590;
    wire _3581;
    wire _3592;
    reg _3579;
    wire _3577;
    wire _3576;
    wire _3574;
    wire _3575;
    wire _3573;
    wire _3572;
    wire _3571;
    wire [2:0] _3570;
    reg _3578;
    wire _3569;
    wire _3580;
    reg _3567;
    wire _3565;
    wire _3564;
    wire _3562;
    wire _3563;
    wire _3561;
    wire _3560;
    wire _3559;
    wire [2:0] _3558;
    reg _3566;
    wire _3557;
    wire _3568;
    reg _3555;
    wire _3553;
    wire _3552;
    wire _3550;
    wire _3551;
    wire _3549;
    wire _3548;
    wire _3547;
    wire [2:0] _3546;
    reg _3554;
    wire _3545;
    wire _3556;
    reg _3543;
    wire _3541;
    wire _3540;
    wire _3538;
    wire _3539;
    wire _3537;
    wire _3536;
    wire _3535;
    wire [2:0] _3534;
    reg _3542;
    wire _3533;
    wire _3544;
    reg _3531;
    wire _3529;
    wire _3528;
    wire _3526;
    wire _3527;
    wire _3525;
    wire _3524;
    wire _3523;
    wire [2:0] _3522;
    reg _3530;
    wire _3521;
    wire _3532;
    reg _3519;
    wire _3517;
    wire _3516;
    wire _3514;
    wire _3515;
    wire _3513;
    wire _3512;
    wire _3511;
    wire [2:0] _3510;
    reg _3518;
    wire _3509;
    wire _3520;
    wire _5142;
    wire _186;
    wire _5140;
    wire _5141;
    wire _5143;
    wire _5145;
    wire _187;
    reg _3505;
    wire _189;
    wire f_lane1_ck;
    wire _5164;
    wire _191;
    wire _5162;
    wire _5163;
    wire _5165;
    wire _5167;
    wire _192;
    reg _3501;
    wire _194;
    wire f_lane0_ck;
    reg _3507;
    wire _3497;
    wire _3496;
    wire _3494;
    wire _3495;
    wire _3493;
    wire _3492;
    wire [7:0] _3488;
    wire [7:0] _3489;
    wire [3:0] _8261;
    wire [7:0] _8263;
    wire [5:0] _8257;
    wire [7:0] _8259;
    wire [6:0] _8253;
    wire [7:0] _8255;
    wire _8252;
    wire [7:0] _8256;
    wire _8251;
    wire [7:0] _8260;
    wire _8250;
    wire [7:0] _8264;
    wire [7:0] _8265;
    wire [3:0] _1853;
    wire [7:0] _1855;
    wire [5:0] _1849;
    wire [7:0] _1851;
    wire [6:0] _1845;
    wire [7:0] _1847;
    wire [7:0] _1842;
    wire [7:0] _1841;
    reg [7:0] _1844;
    wire _1824;
    wire [7:0] _1848;
    wire _1823;
    wire [7:0] _1852;
    wire _1822;
    wire [7:0] _1856;
    wire _1809;
    wire f_a_tx_en;
    wire [7:0] _1857;
    wire [7:0] _5111;
    wire [7:0] _8248;
    wire [7:0] _8244;
    wire [7:0] _8242;
    wire [7:0] _8241;
    wire [7:0] _8240;
    wire [7:0] _8239;
    reg [7:0] _8243;
    wire [7:0] _8245;
    wire [7:0] _8246;
    wire [1:0] _1862;
    wire [3:0] _1863;
    wire [7:0] _1864;
    wire [7:0] _1865;
    wire [1:0] _1859;
    wire [3:0] _1860;
    wire [7:0] _1861;
    wire [7:0] _1866;
    wire [7:0] _1867;
    wire [7:0] _1807;
    wire [7:0] _1805;
    wire [7:0] _1804;
    wire [7:0] _1803;
    wire [7:0] _1802;
    reg [7:0] _1806;
    wire [7:0] _1808;
    wire [7:0] f_a_mask;
    wire [7:0] _8237;
    wire [7:0] _8238;
    wire [7:0] _8247;
    wire [7:0] _8249;
    wire [7:0] _8266;
    wire _5170;
    reg [7:0] _5171;
    wire [7:0] _195;
    wire [7:0] _5172;
    wire [7:0] _196;
    wire _1792;
    wire f_drive;
    wire _5098;
    wire [7:0] _8267;
    wire _2890;
    reg _2893;
    wire _2894;
    wire _2884;
    reg _2887;
    wire _198;
    wire _200;
    wire _2881;
    wire _2882;
    wire [6:0] _2875;
    wire _2876;
    wire [6:0] _2873;
    wire _2874;
    wire _2877;
    wire _2872;
    wire _2878;
    wire [6:0] _2869;
    wire _2870;
    wire [6:0] _2864;
    wire _2868;
    wire _2871;
    wire _2879;
    wire [31:0] _202;
    wire [31:0] _8228;
    wire [31:0] _5287;
    wire [30:0] _5285;
    wire [31:0] _5286;
    wire [31:0] _5288;
    wire [30:0] _5282;
    wire [31:0] _5283;
    wire [30:0] _5275;
    wire [31:0] _5276;
    wire [31:0] _5278;
    wire [30:0] _5272;
    wire [31:0] _5273;
    wire [30:0] _5265;
    wire [31:0] _5266;
    wire [31:0] _5268;
    wire [30:0] _5262;
    wire [31:0] _5263;
    wire [30:0] _5255;
    wire [31:0] _5256;
    wire [31:0] _5258;
    wire [30:0] _5252;
    wire [31:0] _5253;
    wire [30:0] _5245;
    wire [31:0] _5246;
    wire [31:0] _5248;
    wire [30:0] _5242;
    wire [31:0] _5243;
    wire [30:0] _5235;
    wire [31:0] _5236;
    wire [31:0] _5238;
    wire [30:0] _5232;
    wire [31:0] _5233;
    wire [30:0] _5225;
    wire [31:0] _5226;
    wire [31:0] _5228;
    wire [30:0] _5222;
    wire [31:0] _5223;
    wire [30:0] _5215;
    wire [31:0] _5216;
    wire [31:0] _5218;
    wire [30:0] _5212;
    wire [31:0] _5213;
    wire [7:0] _5206;
    wire [7:0] _5205;
    wire [7:0] _5204;
    wire [7:0] _5203;
    wire [7:0] _5202;
    wire [7:0] _5201;
    wire [7:0] _5200;
    wire [7:0] _5199;
    wire [7:0] _5198;
    wire [7:0] _5197;
    wire [7:0] _5196;
    wire [7:0] _5195;
    wire [7:0] _5194;
    wire [7:0] _5193;
    wire [7:0] _5192;
    wire [7:0] _5191;
    wire [3:0] _5188;
    wire [3:0] _5190;
    reg [7:0] _5207;
    wire [31:0] _5208;
    wire _5185;
    wire _5186;
    wire [31:0] _5290;
    wire [31:0] _5180;
    wire [31:0] _5291;
    wire [31:0] _203;
    reg [31:0] _5178;
    wire [31:0] _5209;
    wire _5210;
    wire [31:0] _5219;
    wire _5220;
    wire [31:0] _5229;
    wire _5230;
    wire [31:0] _5239;
    wire _5240;
    wire [31:0] _5249;
    wire _5250;
    wire [31:0] _5259;
    wire _5260;
    wire [31:0] _5269;
    wire _5270;
    wire [31:0] _5279;
    wire _5280;
    wire [31:0] _5289;
    wire [31:0] _8229;
    wire f_sw_match;
    wire _8231;
    wire _8233;
    wire _8222;
    wire _8223;
    wire _8225;
    wire _8227;
    wire f_sw_last;
    wire _8218;
    wire _205;
    wire _8212;
    wire _8213;
    wire _8214;
    wire _8215;
    wire _8220;
    wire _5174;
    wire _2855;
    wire _2853;
    wire _2856;
    reg [1:0] _8208;
    wire [1:0] _8200;
    wire [1:0] _8196;
    wire _8187;
    wire [1:0] _8189;
    wire _8186;
    wire [1:0] _8191;
    wire _8185;
    wire [1:0] _8193;
    wire [1:0] _8194;
    wire [1:0] _8197;
    wire _8182;
    wire [1:0] _8184;
    wire _8180;
    wire [1:0] _8198;
    wire _8179;
    wire [1:0] _8201;
    wire _8175;
    wire _8173;
    wire _8176;
    wire _8177;
    wire [7:0] _1784;
    wire _1786;
    wire _1777;
    wire [15:0] _1772;
    wire _1773;
    wire _1774;
    wire _1771;
    wire _1775;
    wire _1778;
    wire _1770;
    wire _1779;
    wire _1767;
    wire _1763;
    wire _1764;
    wire _1761;
    wire _1765;
    wire _1768;
    wire _1759;
    wire [15:0] _1754;
    wire _1755;
    wire _1745;
    wire _1756;
    wire _1743;
    wire _1757;
    wire _1760;
    wire [1:0] _1742;
    reg _1780;
    wire _1741;
    wire _1781;
    wire _1734;
    wire _1733;
    wire _1735;
    wire _1736;
    wire _1737;
    wire [3:0] _1731;
    reg _1738;
    wire _1739;
    wire [15:0] _1726;
    wire _1728;
    wire [16:0] _1720;
    reg [16:0] _1721;
    wire [15:0] _1712;
    wire [15:0] _1711;
    wire _1709;
    wire _1710;
    wire [15:0] _1713;
    wire [16:0] _1714;
    wire [16:0] _1715;
    reg [16:0] _1718;
    wire [16:0] _1722;
    wire _1723;
    wire _1724;
    wire [15:0] _1704;
    wire _1706;
    reg [16:0] _1700;
    wire [13:0] _1648;
    wire [16:0] _1693;
    wire [15:0] _1645;
    wire [15:0] _1644;
    wire _1642;
    wire _1643;
    wire [15:0] _1646;
    wire [16:0] _1647;
    wire [16:0] _1694;
    reg [16:0] _1697;
    wire [16:0] _1701;
    wire [16:0] _1640;
    wire _1702;
    wire _1703;
    wire _1707;
    wire _1725;
    wire [1:0] _1636;
    reg [15:0] _1637;
    wire _1639;
    wire _1729;
    wire [7:0] _1630;
    wire _1632;
    wire _1633;
    wire _1629;
    wire _1634;
    wire [7:0] _1623;
    wire [7:0] _1621;
    wire [7:0] _1622;
    wire [7:0] _1624;
    wire _1626;
    wire _1627;
    wire _1635;
    wire _1730;
    wire _1740;
    wire _1782;
    wire _1783;
    wire _1787;
    wire f_fire3;
    wire [7:0] _1246;
    wire _1248;
    wire _1237;
    wire _1233;
    wire _1234;
    wire _1231;
    wire _1235;
    wire _1238;
    wire _1230;
    wire _1239;
    wire _1219;
    wire _1215;
    wire _1216;
    wire _1213;
    wire _1217;
    wire _1220;
    wire _1211;
    wire [15:0] _1206;
    wire _1207;
    wire _1197;
    wire _1208;
    wire _1195;
    wire _1209;
    wire _1212;
    wire [1:0] _1194;
    reg _1240;
    wire _1193;
    wire _1241;
    wire _1023;
    wire _1022;
    wire _1024;
    wire _1025;
    wire _1026;
    wire [3:0] _1020;
    reg _1188;
    wire _1189;
    wire [15:0] _1015;
    wire _1017;
    reg [16:0] _1010;
    wire [15:0] _1001;
    wire [15:0] _1000;
    wire _998;
    wire _999;
    wire [15:0] _1002;
    wire [16:0] _1003;
    wire [16:0] _1004;
    reg [16:0] _1007;
    wire [16:0] _1011;
    wire _1012;
    wire _1013;
    wire [15:0] _993;
    wire _995;
    reg [16:0] _989;
    wire [16:0] _982;
    wire [15:0] _699;
    wire [15:0] _694;
    wire _692;
    wire _693;
    wire [15:0] _700;
    wire [16:0] _701;
    wire [16:0] _983;
    reg [16:0] _986;
    wire [16:0] _990;
    wire [16:0] _690;
    wire _991;
    wire _992;
    wire _996;
    wire _1014;
    wire [1:0] _685;
    reg [15:0] _686;
    wire _688;
    wire _1018;
    wire [7:0] _679;
    wire _681;
    wire _682;
    wire _664;
    wire _683;
    wire [7:0] _657;
    wire [7:0] _655;
    wire [7:0] _656;
    wire [7:0] _658;
    wire _660;
    wire [127:0] _8166;
    reg [127:0] _8167;
    reg [2:0] _8158;
    wire [2:0] _8149;
    wire [2:0] _8145;
    wire _8140;
    wire [2:0] _8142;
    wire [7:0] _3667;
    wire _3669;
    wire _3670;
    wire _3665;
    wire _3666;
    wire f_unexp_now;
    reg _5306;
    wire _5295;
    wire _5296;
    wire _5298;
    wire _5299;
    wire _5294;
    wire _5292;
    wire _5300;
    wire _206;
    reg _5303;
    wire _5307;
    wire _207;
    wire _3663;
    reg [15:0] _8136;
    wire [15:0] _8127;
    wire _8123;
    wire [14:0] _8122;
    wire [15:0] _8124;
    wire [15:0] _8119;
    wire [15:0] _8120;
    wire _8116;
    wire _8117;
    wire _8118;
    wire [15:0] _8121;
    wire _8113;
    wire _8114;
    wire [15:0] _8125;
    wire [2:0] _6289;
    wire [2:0] _6287;
    wire [2:0] _6286;
    wire [2:0] _6285;
    wire [2:0] _6284;
    wire [7:0] _1615;
    wire _1617;
    wire _1608;
    wire _1604;
    wire _1605;
    wire _1602;
    wire _1606;
    wire _1609;
    wire _1601;
    wire _1610;
    wire _1598;
    wire _1594;
    wire _1595;
    wire _1592;
    wire _1596;
    wire _1599;
    wire _1590;
    wire [15:0] _1585;
    wire _1586;
    wire _1576;
    wire _1587;
    wire _1574;
    wire _1588;
    wire _1591;
    wire [1:0] _1573;
    reg _1611;
    wire _1572;
    wire _1612;
    wire _1565;
    wire _1564;
    wire _1566;
    wire _1567;
    wire _1568;
    wire [3:0] _1562;
    reg _1569;
    wire _1570;
    wire [15:0] _1557;
    wire _1559;
    reg [16:0] _1552;
    wire [15:0] _1543;
    wire [15:0] _1542;
    wire _1540;
    wire _1541;
    wire [15:0] _1544;
    wire [16:0] _1545;
    wire [16:0] _1546;
    reg [16:0] _1549;
    wire [16:0] _1553;
    wire _1554;
    wire _1555;
    wire [15:0] _1535;
    wire _1537;
    reg [16:0] _1531;
    wire [16:0] _1524;
    wire [15:0] _1476;
    wire [15:0] _1475;
    wire _1473;
    wire _1474;
    wire [15:0] _1477;
    wire [16:0] _1478;
    wire [16:0] _1525;
    reg [16:0] _1528;
    wire [16:0] _1532;
    wire [16:0] _1471;
    wire _1533;
    wire _1534;
    wire _1538;
    wire _1556;
    wire [1:0] _1467;
    reg [15:0] _1468;
    wire _1470;
    wire _1560;
    wire [7:0] _1461;
    wire _1463;
    wire _1464;
    wire _1460;
    wire _1465;
    wire [7:0] _1454;
    wire [7:0] _1452;
    wire [7:0] _1453;
    wire [7:0] _1455;
    wire _1457;
    wire _1458;
    wire _1466;
    wire _1561;
    wire _1571;
    wire _1613;
    wire _1614;
    wire _1618;
    wire f_fire2;
    wire [1:0] _1797;
    wire _1280;
    wire f_valid3;
    wire [7:0] _1270;
    wire f_valid2;
    wire [7:0] _1264;
    wire [7:0] _1258;
    wire [7:0] _1252;
    wire [7:0] _1253;
    wire [7:0] _1259;
    wire [7:0] _1265;
    wire [7:0] f_relevant;
    wire [7:0] _1272;
    wire _1274;
    wire _1275;
    wire f_amb_now;
    wire _1277;
    wire _1281;
    wire [7:0] _1244;
    reg [7:0] _5322;
    wire [7:0] _5312;
    wire [7:0] _5313;
    wire _5309;
    wire [7:0] _5311;
    wire _5308;
    wire [7:0] _5314;
    wire [7:0] _5316;
    wire [7:0] _208;
    reg [7:0] _5319;
    wire [7:0] _5323;
    wire [7:0] _209;
    wire [7:0] f_multi_eff;
    wire [7:0] _1446;
    wire _1448;
    wire _1439;
    wire _1435;
    wire _1436;
    wire _1433;
    wire _1437;
    wire _1440;
    wire [3:0] _1226;
    wire [3:0] _1225;
    wire [3:0] _1227;
    wire [15:0] _1221;
    wire _5328;
    wire _5327;
    wire _5329;
    wire _5326;
    wire _5330;
    wire _5325;
    wire _5331;
    wire [14:0] _5324;
    wire [15:0] _5332;
    wire [15:0] _210;
    reg [15:0] _1223;
    wire [3:0] _1224;
    wire [3:0] _1228;
    wire _1432;
    wire _1441;
    wire _1429;
    wire _1425;
    wire _1426;
    wire _1423;
    wire _1427;
    wire _1430;
    wire _1421;
    wire [15:0] _1416;
    wire _1417;
    wire _1407;
    wire _1418;
    wire _1405;
    wire _1419;
    wire _1422;
    wire [1:0] _1404;
    reg _1442;
    wire _1192;
    wire _1403;
    wire _1443;
    wire [7:0] _212;
    wire [7:0] _1183;
    wire [7:0] _1184;
    wire _1186;
    wire _1178;
    wire _1179;
    wire _1180;
    wire _1181;
    wire _5336;
    wire _5334;
    wire _5337;
    wire _5339;
    wire _5341;
    wire _213;
    reg _1177;
    wire _1182;
    wire f_flag15;
    wire [7:0] _5866;
    wire _5867;
    wire [7:0] _5825;
    wire [7:0] _5826;
    wire [15:0] _5827;
    wire [15:0] _5821;
    wire [14:0] _5819;
    wire [15:0] _5820;
    wire [15:0] _5822;
    wire [14:0] _5816;
    wire [15:0] _5817;
    wire [14:0] _5809;
    wire [15:0] _5810;
    wire [15:0] _5812;
    wire [14:0] _5806;
    wire [15:0] _5807;
    wire [14:0] _5799;
    wire [15:0] _5800;
    wire [15:0] _5802;
    wire [14:0] _5796;
    wire [15:0] _5797;
    wire [14:0] _5789;
    wire [15:0] _5790;
    wire [15:0] _5792;
    wire [14:0] _5786;
    wire [15:0] _5787;
    wire [14:0] _5779;
    wire [15:0] _5780;
    wire [15:0] _5782;
    wire [14:0] _5776;
    wire [15:0] _5777;
    wire [14:0] _5769;
    wire [15:0] _5770;
    wire [15:0] _5772;
    wire [14:0] _5766;
    wire [15:0] _5767;
    wire [14:0] _5759;
    wire [15:0] _5760;
    wire [15:0] _5762;
    wire [14:0] _5756;
    wire [15:0] _5757;
    wire [14:0] _5749;
    wire [15:0] _5750;
    wire [15:0] _5752;
    wire [14:0] _5746;
    wire [15:0] _5747;
    wire [15:0] _5742;
    wire [15:0] _5743;
    wire _5744;
    wire [15:0] _5753;
    wire _5754;
    wire [15:0] _5763;
    wire _5764;
    wire [15:0] _5773;
    wire _5774;
    wire [15:0] _5783;
    wire _5784;
    wire [15:0] _5793;
    wire _5794;
    wire [15:0] _5803;
    wire _5804;
    wire [15:0] _5813;
    wire _5814;
    wire [15:0] _5823;
    wire [7:0] _5737;
    wire [6:0] _5734;
    wire [7:0] _5736;
    wire [7:0] _5738;
    wire [6:0] _5731;
    wire [7:0] _5733;
    wire [6:0] _5724;
    wire [7:0] _5726;
    wire [7:0] _5728;
    wire [6:0] _5721;
    wire [7:0] _5723;
    wire [6:0] _5714;
    wire [7:0] _5716;
    wire [7:0] _5718;
    wire [6:0] _5711;
    wire [7:0] _5713;
    wire [6:0] _5704;
    wire [7:0] _5706;
    wire [7:0] _5708;
    wire [6:0] _5701;
    wire [7:0] _5703;
    wire [6:0] _5694;
    wire [7:0] _5696;
    wire [7:0] _5698;
    wire [6:0] _5691;
    wire [7:0] _5693;
    wire [6:0] _5684;
    wire [7:0] _5686;
    wire [7:0] _5688;
    wire [6:0] _5681;
    wire [7:0] _5683;
    wire [6:0] _5674;
    wire [7:0] _5676;
    wire [7:0] _5678;
    wire [6:0] _5671;
    wire [7:0] _5673;
    wire [6:0] _5664;
    wire [7:0] _5666;
    wire [7:0] _5668;
    wire [6:0] _5661;
    wire [7:0] _5663;
    reg [7:0] _5657;
    wire _5369;
    wire [7:0] _5658;
    wire [7:0] _5368;
    wire [7:0] _5659;
    wire _5660;
    wire [7:0] _5669;
    wire _5670;
    wire [7:0] _5679;
    wire _5680;
    wire [7:0] _5689;
    wire _5690;
    wire [7:0] _5699;
    wire _5700;
    wire [7:0] _5709;
    wire _5710;
    wire [7:0] _5719;
    wire _5720;
    wire [7:0] _5729;
    wire _5730;
    wire [7:0] _5739;
    wire [15:0] _5740;
    wire _5362;
    wire [15:0] _5365;
    wire _5831;
    wire [15:0] _5833;
    wire [15:0] _5829;
    wire [15:0] _5834;
    wire [15:0] _214;
    reg [15:0] _3107;
    wire _5857;
    wire _5853;
    wire _5851;
    wire _5849;
    wire _5852;
    wire _5854;
    reg _5846;
    wire _5843;
    wire _5847;
    wire _5839;
    reg _5842;
    wire _5848;
    wire _5855;
    wire _5859;
    wire _5861;
    wire _215;
    reg _5360;
    wire [15:0] _5366;
    reg [15:0] _5828;
    wire _5865;
    wire _5863;
    wire _5868;
    wire _5352;
    wire _5353;
    reg _5356;
    wire _5348;
    reg _5351;
    wire _5347;
    wire _5357;
    wire _5869;
    wire [1:0] _5343;
    wire _5345;
    wire _1169;
    wire _1170;
    wire _1171;
    wire _1172;
    wire _5342;
    wire _5346;
    wire _5871;
    wire _216;
    reg _1168;
    wire _1173;
    wire _1161;
    wire _1162;
    wire _1163;
    wire _1164;
    wire _5885;
    wire _5886;
    wire _5887;
    wire _5888;
    wire _5890;
    wire _5892;
    wire _217;
    reg _1160;
    wire _1165;
    wire [2:0] _219;
    wire [1:0] _1154;
    wire _1156;
    wire _1157;
    wire _1174;
    reg [7:0] _5901;
    wire [7:0] _5893;
    wire [7:0] _5895;
    wire [7:0] _220;
    reg [7:0] _5898;
    wire [7:0] _5902;
    wire [7:0] f_prev_rx;
    wire [7:0] _1148;
    wire [7:0] _1149;
    wire [7:0] _1150;
    wire _1152;
    wire _1143;
    wire _1144;
    wire _1145;
    wire _1146;
    wire [31:0] _5947;
    wire _5948;
    wire [15:0] _5942;
    wire [15:0] _5943;
    wire [15:0] _5944;
    wire _5946;
    wire _5949;
    wire _5917;
    wire _5918;
    wire _5920;
    wire _5921;
    wire _5922;
    wire _5923;
    wire _5925;
    wire _222;
    reg g_crc_bad;
    wire _5919;
    wire _5936;
    wire [5:0] _5934;
    wire _5935;
    wire _5937;
    wire _5938;
    wire _5939;
    wire _5940;
    wire _5941;
    wire _5929;
    wire _5927;
    wire _5926;
    wire _5928;
    wire _5930;
    wire _223;
    reg g_resid_chk;
    wire _5950;
    wire _5952;
    wire _5954;
    wire _224;
    reg _1142;
    wire _1147;
    wire f_flag13;
    wire _1135;
    wire _1136;
    wire _1137;
    wire _1138;
    wire _1139;
    wire _1125;
    wire _1126;
    wire _1127;
    wire _1128;
    wire _5958;
    wire _5956;
    wire _5959;
    wire _5961;
    wire _5963;
    wire _225;
    reg _1124;
    wire _1129;
    wire _1117;
    wire _1118;
    wire _1119;
    wire _1120;
    wire _5977;
    wire _5978;
    wire _5979;
    wire _5980;
    wire _5982;
    wire _5984;
    wire _226;
    reg _1116;
    wire _1121;
    wire _1109;
    wire _1110;
    wire _1111;
    wire _1112;
    wire _6030;
    wire [15:0] _6024;
    wire [15:0] _6025;
    wire [15:0] _6026;
    wire _6028;
    wire _6031;
    wire _5999;
    wire _6000;
    wire _6002;
    wire _6003;
    wire _6004;
    wire _6005;
    wire _6007;
    wire _227;
    reg g_crc_bad_0;
    wire _6001;
    wire _6018;
    wire _6017;
    wire _6019;
    wire _6020;
    wire _6021;
    wire _6022;
    wire _6023;
    wire _6011;
    wire _6009;
    wire _6008;
    wire _6010;
    wire _6012;
    wire _228;
    reg g_resid_chk_0;
    wire _6032;
    wire _6034;
    wire _6036;
    wire _229;
    reg _1108;
    wire _1113;
    wire _1101;
    wire _1102;
    wire _1103;
    wire _1104;
    wire _1105;
    wire [7:0] _231;
    wire [7:0] _1091;
    wire [7:0] _1092;
    wire [7:0] _233;
    wire [6:0] _1087;
    wire [7:0] _1088;
    wire _235;
    wire [7:0] _1089;
    wire [7:0] _1090;
    wire [7:0] _1093;
    wire f_match_a;
    wire _1083;
    wire _1081;
    wire _1079;
    wire _1077;
    wire _1075;
    wire _1073;
    wire _1071;
    reg [7:0] _6110;
    wire _6053;
    wire _6051;
    wire _6054;
    wire _6055;
    wire [7:0] _6102;
    wire [7:0] _6104;
    wire [7:0] _236;
    reg [7:0] _6107;
    wire [7:0] _6111;
    wire [7:0] _237;
    wire _1070;
    wire _1072;
    wire _1074;
    wire _1076;
    wire _1078;
    wire _1080;
    wire _1082;
    wire _1084;
    reg _6119;
    wire _6045;
    wire _6043;
    wire _6042;
    wire _6044;
    wire _6046;
    wire _6039;
    wire _6038;
    wire _6040;
    wire _6047;
    wire _6048;
    wire _6049;
    wire _6113;
    wire _238;
    reg _6116;
    wire _6120;
    wire _239;
    wire _1085;
    wire _1068;
    wire _1066;
    wire _1064;
    wire _1062;
    wire _1060;
    wire _1058;
    wire _1056;
    wire _1055;
    wire _1057;
    wire _1059;
    wire _1061;
    wire _1063;
    wire _1065;
    wire _1067;
    wire _1069;
    wire _241;
    wire f_flag6;
    wire [5:0] _6179;
    wire [5:0] _6162;
    wire [5:0] _6160;
    wire [5:0] _6163;
    wire [5:0] _6156;
    wire [5:0] _6157;
    wire _6152;
    wire _6146;
    wire _6147;
    wire _6135;
    wire _6134;
    wire _6136;
    wire _6125;
    wire _6130;
    wire _6137;
    wire _6122;
    wire _6121;
    wire _6123;
    wire _6124;
    wire _6139;
    wire _242;
    reg _6133;
    wire _6148;
    wire _6145;
    wire _6149;
    wire _6142;
    wire _6143;
    wire _5837;
    wire _5835;
    wire _5836;
    wire _5838;
    wire _6126;
    reg _6129;
    wire _6140;
    wire _6141;
    wire _6144;
    wire _6150;
    wire _243;
    wire _6153;
    wire _6151;
    wire _6154;
    wire [5:0] _6165;
    reg [5:0] _6168;
    wire [5:0] f_rx_rc;
    wire _4855;
    wire _4872;
    wire _246;
    wire _4873;
    wire _4858;
    wire _4856;
    wire _6175;
    wire _6171;
    wire _6169;
    wire _6170;
    wire _6172;
    wire _6176;
    wire f_rx_push;
    wire _4857;
    wire _4859;
    wire _6158;
    wire [5:0] _6164;
    wire [5:0] _6177;
    reg [5:0] _6180;
    wire [5:0] f_rx_used;
    wire _1049;
    wire _1054;
    wire _1030;
    reg [7:0] _6235;
    wire [6:0] _6225;
    wire [7:0] _6226;
    wire [3:0] _6221;
    wire [7:0] _6222;
    wire [5:0] _6218;
    wire [7:0] _6219;
    wire [6:0] _6215;
    wire [7:0] _6216;
    wire [1:0] _1838;
    wire _1831;
    wire [1:0] _1839;
    reg [7:0] _6224;
    wire [7:0] _6227;
    wire _6213;
    wire _6212;
    wire _6211;
    wire _6210;
    wire _6209;
    wire _6208;
    wire _6207;
    wire _6206;
    wire [7:0] _6214;
    wire _6186;
    wire _6188;
    wire _6190;
    wire _249;
    reg f_tb_ok;
    wire _5648;
    wire _5649;
    wire [1:0] _5650;
    wire [3:0] _5651;
    wire [7:0] _5652;
    wire _6200;
    wire _6202;
    wire _6204;
    wire _250;
    reg f_tb_infl;
    wire [7:0] _6205;
    wire [7:0] _251;
    reg [7:0] f_tb_q;
    wire [7:0] _5653;
    wire [7:0] _5642;
    wire [7:0] _5644;
    wire [7:0] _5654;
    reg [7:0] _6228;
    wire [7:0] _6229;
    wire [7:0] _252;
    reg [7:0] _6232;
    wire [7:0] _6236;
    wire [7:0] f_tx_sr;
    wire _1029;
    reg [7:0] _6253;
    wire [7:0] _255;
    wire [7:0] _6247;
    wire [7:0] _257;
    wire _259;
    wire [7:0] _6248;
    wire [7:0] _6245;
    wire [1:0] _6242;
    wire [1:0] _6240;
    wire [1:0] _6239;
    wire [1:0] _6238;
    wire [1:0] _6237;
    reg [1:0] _6241;
    wire [1:0] _6243;
    reg [7:0] _6249;
    wire [7:0] _6250;
    wire [7:0] _260;
    reg [7:0] _3110;
    wire [7:0] _6254;
    wire [7:0] _261;
    wire _1028;
    reg _6282;
    wire [8:0] _5639;
    wire f_tx_head_mark;
    wire [8:0] _5637;
    reg [8:0] _5640;
    wire [8:0] _5641;
    wire _6274;
    reg _1045;
    reg [1:0] _6257;
    wire [1:0] _262;
    wire _6262;
    wire [1:0] _264;
    wire [1:0] _266;
    wire [1:0] _6258;
    wire [1:0] _6259;
    wire [1:0] _267;
    reg [1:0] _6263;
    wire [1:0] _268;
    wire [1:0] _6264;
    wire [1:0] _269;
    wire _1040;
    wire _1041;
    wire _1046;
    wire _1047;
    wire _6272;
    wire _6271;
    wire _6273;
    wire _6275;
    wire _6268;
    wire _6266;
    wire _6269;
    wire _6270;
    wire _6276;
    wire _270;
    reg _6279;
    wire _6283;
    wire f_tx_last;
    wire _1396;
    wire _1395;
    wire _1397;
    wire _1398;
    wire _1399;
    wire [3:0] _1393;
    reg _1400;
    wire _1401;
    wire [15:0] _1388;
    wire _1390;
    reg [16:0] _1383;
    wire [15:0] _1374;
    wire [15:0] _1373;
    wire _1371;
    wire _1372;
    wire [15:0] _1375;
    wire [16:0] _1376;
    wire [16:0] _1377;
    reg [16:0] _1380;
    wire [16:0] _1384;
    wire _1385;
    wire _1386;
    wire [15:0] _1366;
    wire _1368;
    reg [16:0] _1362;
    wire [16:0] _1355;
    wire [15:0] _1307;
    wire [15:0] _1306;
    wire _1304;
    wire _1305;
    wire [15:0] _1308;
    wire [16:0] _1309;
    wire [16:0] _1356;
    reg [16:0] _1359;
    wire [16:0] _1363;
    wire [16:0] _1302;
    wire _1364;
    wire _1365;
    wire _1369;
    wire _1387;
    reg [15:0] _6319;
    wire [15:0] _6310;
    wire _6303;
    wire [15:0] _6304;
    wire [15:0] _6300;
    wire _6296;
    wire _6297;
    wire _6298;
    wire [15:0] _6301;
    wire _6293;
    wire _6294;
    wire [15:0] _6305;
    wire _6291;
    wire _6292;
    wire [15:0] _6311;
    wire [15:0] _6313;
    wire [15:0] _272;
    reg [15:0] _6316;
    wire [15:0] _6320;
    wire [15:0] _273;
    reg [15:0] _8078;
    reg [2:0] _1752;
    wire _1684;
    wire [2:0] _1686;
    wire _1681;
    wire [2:0] _1683;
    wire _1687;
    wire [2:0] _1688;
    wire _1676;
    wire [2:0] _1678;
    wire _1673;
    wire [2:0] _1675;
    wire _1679;
    wire [2:0] _1680;
    wire _1689;
    wire [2:0] _1690;
    wire _1666;
    wire [2:0] _1668;
    wire _1663;
    wire [2:0] _1665;
    wire _1669;
    wire [2:0] _1670;
    wire _1658;
    wire [2:0] _1660;
    wire [7:0] _1653;
    wire [7:0] _1652;
    wire _1650;
    wire _1651;
    wire [7:0] _1654;
    wire _1655;
    wire [2:0] _1657;
    wire _1661;
    wire [2:0] _1662;
    wire _1671;
    wire [2:0] _1672;
    wire _1691;
    wire [2:0] _1692;
    reg [2:0] _1749;
    wire [2:0] f_adjage3;
    reg [2:0] _1583;
    wire _1515;
    wire [2:0] _1517;
    wire _1512;
    wire [2:0] _1514;
    wire _1518;
    wire [2:0] _1519;
    wire _1507;
    wire [2:0] _1509;
    wire _1504;
    wire [2:0] _1506;
    wire _1510;
    wire [2:0] _1511;
    wire _1520;
    wire [2:0] _1521;
    wire _1497;
    wire [2:0] _1499;
    wire _1494;
    wire [2:0] _1496;
    wire _1500;
    wire [2:0] _1501;
    wire _1489;
    wire [2:0] _1491;
    wire [7:0] _1484;
    reg [127:0] _6328;
    wire _6323;
    wire [127:0] _6324;
    wire _6321;
    wire [127:0] _6325;
    wire [127:0] _274;
    reg [127:0] _2831;
    wire [127:0] _6329;
    wire [127:0] _275;
    wire [7:0] _1483;
    wire _1481;
    wire _1482;
    wire [7:0] _1485;
    wire _1486;
    wire [2:0] _1488;
    wire _1492;
    wire [2:0] _1493;
    wire _1502;
    wire [2:0] _1503;
    wire _1522;
    wire [2:0] _1523;
    reg [2:0] _1580;
    wire [2:0] f_adjage2;
    reg [2:0] _1414;
    wire _1346;
    wire [2:0] _1348;
    wire _1343;
    wire [2:0] _1345;
    wire _1349;
    wire [2:0] _1350;
    wire _1338;
    wire [2:0] _1340;
    wire _1335;
    wire [2:0] _1337;
    wire _1341;
    wire [2:0] _1342;
    wire _1351;
    wire [2:0] _1352;
    wire _1328;
    wire [2:0] _1330;
    wire _1325;
    wire [2:0] _1327;
    wire _1331;
    wire [2:0] _1332;
    wire _1320;
    wire [2:0] _1322;
    wire [7:0] _1315;
    reg [127:0] _6337;
    wire _6332;
    wire [127:0] _6333;
    wire _6330;
    wire [127:0] _6334;
    wire [127:0] _276;
    reg [127:0] _2835;
    wire [127:0] _6338;
    wire [127:0] _277;
    wire [7:0] _1314;
    wire _1312;
    wire _1313;
    wire [7:0] _1316;
    wire _1317;
    wire [2:0] _1319;
    wire _1323;
    wire [2:0] _1324;
    wire _1333;
    wire [2:0] _1334;
    wire _1353;
    wire [2:0] _1354;
    reg [2:0] _1411;
    wire [2:0] f_adjage1;
    reg [2:0] _1204;
    wire [2:0] _972;
    wire [2:0] _969;
    wire [2:0] _966;
    reg [2:0] _6349;
    wire _6340;
    wire [2:0] _6342;
    wire _6339;
    wire [2:0] _6343;
    wire [2:0] _278;
    reg [2:0] _6346;
    wire [2:0] _6350;
    wire [2:0] f_tage0;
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
    reg [2:0] _6361;
    wire _6352;
    wire [2:0] _6354;
    wire _6351;
    wire [2:0] _6355;
    wire [2:0] _280;
    reg [2:0] _6358;
    wire [2:0] _6362;
    wire [2:0] f_tage1;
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
    wire [2:0] _910;
    wire [2:0] _907;
    wire [2:0] _904;
    reg [2:0] _6373;
    wire _6364;
    wire [2:0] _6366;
    wire _6363;
    wire [2:0] _6367;
    wire [2:0] _282;
    reg [2:0] _6370;
    wire [2:0] _6374;
    wire [2:0] f_tage2;
    wire _899;
    wire _900;
    wire _897;
    wire _901;
    wire _902;
    wire [2:0] _905;
    wire _894;
    wire _895;
    wire _893;
    wire _896;
    wire [2:0] _908;
    wire _890;
    wire _889;
    wire _891;
    wire _892;
    wire [2:0] _911;
    wire _886;
    wire _887;
    wire [2:0] _912;
    wire _884;
    wire [2:0] _913;
    wire [2:0] _880;
    wire [2:0] _877;
    wire [2:0] _874;
    reg [2:0] _6385;
    wire _6376;
    wire [2:0] _6378;
    wire _6375;
    wire [2:0] _6379;
    wire [2:0] _284;
    reg [2:0] _6382;
    wire [2:0] _6386;
    wire [2:0] f_tage3;
    wire _869;
    wire _870;
    wire _867;
    wire _871;
    wire _872;
    wire [2:0] _875;
    wire _864;
    wire _865;
    wire _863;
    wire _866;
    wire [2:0] _878;
    wire _860;
    wire _859;
    wire _861;
    wire _862;
    wire [2:0] _881;
    wire _856;
    wire _857;
    wire [2:0] _882;
    wire _854;
    wire [2:0] _883;
    wire _914;
    wire [2:0] _915;
    wire _978;
    wire [2:0] _979;
    wire [2:0] _846;
    wire [2:0] _843;
    wire [2:0] _840;
    reg [2:0] _6397;
    wire _6388;
    wire [2:0] _6390;
    wire _6387;
    wire [2:0] _6391;
    wire [2:0] _286;
    reg [2:0] _6394;
    wire [2:0] _6398;
    wire [2:0] f_tage4;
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
    reg [2:0] _6409;
    wire _6400;
    wire [2:0] _6402;
    wire _6399;
    wire [2:0] _6403;
    wire [2:0] _288;
    reg [2:0] _6406;
    wire [2:0] _6410;
    wire [2:0] f_tage5;
    wire _805;
    wire _806;
    wire _803;
    wire _807;
    wire _808;
    wire [2:0] _811;
    wire _800;
    wire _801;
    wire _799;
    wire _802;
    wire [2:0] _814;
    wire _796;
    wire _795;
    wire _797;
    wire _798;
    wire [2:0] _817;
    wire _792;
    wire _793;
    wire [2:0] _818;
    wire _790;
    wire [2:0] _819;
    wire _850;
    wire [2:0] _851;
    wire [2:0] _784;
    wire [2:0] _781;
    wire [2:0] _778;
    reg [2:0] _6421;
    wire _6412;
    wire [2:0] _6414;
    wire _6411;
    wire [2:0] _6415;
    wire [2:0] _290;
    reg [2:0] _6418;
    wire [2:0] _6422;
    wire [2:0] f_tage6;
    wire _773;
    wire _774;
    wire _771;
    wire _775;
    wire _776;
    wire [2:0] _779;
    wire _768;
    wire _769;
    wire _767;
    wire _770;
    wire [2:0] _782;
    wire _764;
    wire _763;
    wire _765;
    wire _766;
    wire [2:0] _785;
    wire _760;
    wire _761;
    wire [2:0] _786;
    wire _758;
    wire [2:0] _787;
    wire [2:0] _754;
    wire [2:0] _751;
    wire [2:0] _748;
    reg [2:0] _6433;
    wire _6424;
    wire [2:0] _6426;
    wire _6423;
    wire [2:0] _6427;
    wire [2:0] _292;
    reg [2:0] _6430;
    wire [2:0] _6434;
    wire [2:0] f_tage7;
    wire _734;
    wire _735;
    wire _732;
    wire _736;
    wire _746;
    wire [2:0] _749;
    wire _729;
    wire _730;
    wire _728;
    wire _731;
    wire [2:0] _752;
    wire _725;
    wire _724;
    wire _726;
    wire _727;
    wire [2:0] _755;
    wire _711;
    wire _712;
    wire [2:0] _756;
    wire [7:0] _707;
    reg [127:0] _8028;
    reg [127:0] _697;
    wire _8013;
    wire _8014;
    wire [7:0] _8012;
    reg [7:0] _8015[0:255];
    wire [7:0] _8016;
    reg [7:0] _8019;
    wire _8005;
    wire _8006;
    wire [7:0] _8004;
    reg [7:0] _8007[0:255];
    wire [7:0] _8008;
    reg [7:0] _8011;
    wire _7997;
    wire _7998;
    wire [7:0] _7996;
    reg [7:0] _7999[0:255];
    wire [7:0] _8000;
    reg [7:0] _8003;
    wire _7989;
    wire _7990;
    wire [7:0] _7988;
    reg [7:0] _7991[0:255];
    wire [7:0] _7992;
    reg [7:0] _7995;
    wire _7981;
    wire _7982;
    wire [7:0] _7980;
    reg [7:0] _7983[0:255];
    wire [7:0] _7984;
    reg [7:0] _7987;
    wire _7973;
    wire _7974;
    wire [7:0] _7972;
    reg [7:0] _7975[0:255];
    wire [7:0] _7976;
    reg [7:0] _7979;
    wire _7965;
    wire _7966;
    wire [7:0] _7964;
    reg [7:0] _7967[0:255];
    wire [7:0] _7968;
    reg [7:0] _7971;
    wire _7957;
    wire _7958;
    wire [7:0] _7956;
    reg [7:0] _7959[0:255];
    wire [7:0] _7960;
    reg [7:0] _7963;
    wire _7949;
    wire _7950;
    wire [7:0] _7948;
    reg [7:0] _7951[0:255];
    wire [7:0] _7952;
    reg [7:0] _7955;
    wire _7941;
    wire _7942;
    wire [7:0] _7940;
    reg [7:0] _7943[0:255];
    wire [7:0] _7944;
    reg [7:0] _7947;
    wire _7933;
    wire _7934;
    wire [7:0] _7932;
    reg [7:0] _7935[0:255];
    wire [7:0] _7936;
    reg [7:0] _7939;
    wire _7925;
    wire _7926;
    wire [7:0] _7924;
    reg [7:0] _7927[0:255];
    wire [7:0] _7928;
    reg [7:0] _7931;
    wire _7917;
    wire _7918;
    wire [7:0] _7916;
    reg [7:0] _7919[0:255];
    wire [7:0] _7920;
    reg [7:0] _7923;
    wire _7909;
    wire _7910;
    wire [7:0] _7908;
    reg [7:0] _7911[0:255];
    wire [7:0] _7912;
    reg [7:0] _7915;
    wire _7901;
    wire _7902;
    wire [7:0] _7900;
    reg [7:0] _7903[0:255];
    wire [7:0] _7904;
    reg [7:0] _7907;
    wire _7896;
    wire _7893;
    wire _7894;
    wire _7895;
    wire _7897;
    wire _7892;
    wire _7898;
    wire _7884;
    wire _7883;
    wire _7882;
    wire _7881;
    wire _7880;
    wire _7879;
    wire _7878;
    wire _7876;
    wire _7877;
    wire _7874;
    wire _7875;
    wire _7872;
    wire _7873;
    wire _7870;
    wire _7871;
    wire _7867;
    wire _7868;
    wire _7869;
    wire _7864;
    wire _7865;
    wire _7866;
    wire _7860;
    wire _7861;
    wire _7862;
    wire _7863;
    wire _7856;
    wire _7857;
    wire _7858;
    wire _7859;
    wire _7852;
    wire _7851;
    wire _7853;
    wire _7850;
    wire _7854;
    wire [3:0] _7847;
    wire [3:0] _7846;
    wire [3:0] _7848;
    wire _7849;
    wire _7855;
    wire [15:0] _7885;
    wire _7886;
    wire _7843;
    wire _7840;
    wire _7839;
    wire _7841;
    wire _7842;
    wire _7844;
    wire _7845;
    wire _7887;
    wire [7:0] _295;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _6441;
    wire [7:0] _297;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _6448;
    wire [7:0] _299;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _6452;
    wire [7:0] _300;
    reg [7:0] f_tb_w;
    wire [7:0] _302;
    wire [7:0] _6460;
    wire [7:0] _303;
    reg [7:0] _6459;
    wire [7:0] _7830;
    wire [7:0] _7831;
    wire [7:0] _7832;
    wire [7:0] _7833;
    wire [15:0] _7834;
    wire [31:0] _7835;
    wire [63:0] _7836;
    wire [127:0] _7837;
    wire [7:0] _7838;
    reg [7:0] _7888[0:255];
    wire [1:0] _7827;
    reg [5:0] _6489;
    wire [5:0] _305;
    wire [5:0] _307;
    wire [5:0] _6485;
    wire [5:0] _6478;
    wire [5:0] _6477;
    wire [5:0] _6476;
    wire [5:0] _6475;
    reg [5:0] _6479;
    wire _6480;
    wire _6481;
    wire [5:0] _6482;
    reg [5:0] _6468;
    wire [5:0] _309;
    wire [5:0] _311;
    wire [5:0] _6461;
    wire [5:0] _6462;
    wire [5:0] _312;
    reg [5:0] _6465;
    wire [5:0] _6469;
    wire [5:0] _313;
    wire [1:0] f_policy;
    wire _6472;
    wire [5:0] _6473;
    wire [5:0] _6474;
    wire [5:0] _6483;
    wire _6470;
    wire [5:0] _6484;
    wire [5:0] _6486;
    wire [5:0] _314;
    reg [5:0] _2811;
    wire [5:0] _6490;
    wire [5:0] _315;
    wire [7:0] _7828;
    wire [12:0] _6493;
    wire [12:0] _6494;
    wire [12:0] _6492;
    wire [12:0] _6495;
    wire [12:0] _316;
    reg [12:0] f_sw_cnt;
    wire [7:0] _7825;
    wire [11:0] _318;
    wire [7:0] _7823;
    wire [11:0] _6765;
    wire [11:0] _6499;
    wire [11:0] _6500;
    wire [11:0] _319;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _6766;
    wire [11:0] _6762;
    wire [11:0] _6504;
    wire [11:0] _6505;
    wire [11:0] _320;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _6763;
    wire [11:0] _6509;
    wire [11:0] _321;
    reg [11:0] f_tb_wa;
    wire [11:0] _6760;
    wire _6455;
    wire [11:0] _323;
    wire [12:0] _3941;
    wire _3942;
    wire _3943;
    wire _325;
    wire _6513;
    wire _326;
    reg _6512;
    wire _6522;
    wire _6523;
    wire _327;
    reg _3115;
    wire _6516;
    wire _6514;
    wire _6515;
    wire _6517;
    wire f_pkt_gh;
    wire _6526;
    wire _6528;
    wire _6530;
    wire _328;
    reg f_pkt_host_v;
    wire _6531;
    wire _329;
    wire _3944;
    wire _3945;
    wire _6453;
    wire _331;
    wire _6454;
    wire _6456;
    wire [11:0] _6535;
    wire [11:0] _332;
    reg [11:0] _6534;
    wire _6193;
    wire _6194;
    wire f_tb_rd;
    wire _6537;
    wire _6539;
    wire _6191;
    wire _6192;
    wire _6541;
    wire _6542;
    wire _333;
    reg f_tb_rv;
    wire _6554;
    wire _3030;
    wire _3031;
    wire _2990;
    wire _2991;
    wire _2992;
    wire _3032;
    wire f_tb_wr;
    wire _2940;
    wire _3034;
    wire [3:0] _2923;
    wire _2924;
    wire _2925;
    wire [3:0] _2920;
    wire _2921;
    wire _2922;
    wire [3:0] _2917;
    wire _2918;
    wire _2919;
    wire [3:0] _2914;
    wire _2915;
    wire _2916;
    wire [3:0] _2911;
    wire _2912;
    wire _2913;
    wire [3:0] _2908;
    wire _2909;
    wire _2910;
    wire [3:0] _2905;
    wire [3:0] _335;
    wire _2906;
    wire _2907;
    wire [10:0] _2927;
    wire [10:0] _2903;
    wire [2:0] _6545;
    wire [10:0] _6546;
    wire [10:0] _6543;
    wire [10:0] _6544;
    wire [10:0] _6547;
    wire [10:0] _6549;
    wire [1:0] _2017;
    wire _2019;
    wire f_tb_addr;
    wire [1:0] _2013;
    wire _2015;
    wire f_tb_home;
    wire _2021;
    wire _2022;
    wire _2023;
    wire _6181;
    wire [10:0] _6550;
    wire _2896;
    wire [10:0] _6552;
    wire [10:0] _336;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2928;
    wire [11:0] _2929;
    wire [7:0] _338;
    wire [11:0] _2901;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _2931;
    wire _2934;
    wire _2935;
    wire _340;
    wire _2898;
    wire _2024;
    wire _2025;
    wire _2026;
    wire _2027;
    wire _2897;
    wire _2899;
    wire _2936;
    wire f_tb_acc;
    wire _6556;
    wire _6558;
    wire _341;
    reg f_tb_wv;
    wire _6759;
    wire [11:0] _6761;
    wire [11:0] _6764;
    wire _2969;
    wire _2964;
    wire _7805;
    wire _7806;
    wire _7807;
    wire [1:0] _7810;
    wire _7798;
    wire _7799;
    wire _7800;
    wire _7801;
    wire [1:0] _7803;
    wire [2:0] _7784;
    wire [2:0] _7781;
    wire _7777;
    wire _7775;
    wire _7776;
    wire _7778;
    wire [2:0] _7782;
    wire _7773;
    wire [2:0] _7785;
    wire _7786;
    wire [2:0] _7767;
    wire _7763;
    wire _7761;
    wire _7762;
    wire _7764;
    wire [2:0] _7768;
    wire _7759;
    wire [2:0] _7770;
    wire _7771;
    wire _7787;
    wire _7788;
    wire _7789;
    wire _7755;
    wire _7753;
    wire _7756;
    wire [15:0] _7748;
    wire _7749;
    wire _7746;
    wire _7750;
    wire _7744;
    wire _7742;
    wire _7743;
    wire _7745;
    wire _7751;
    wire _7757;
    wire _7790;
    wire [1:0] _7792;
    wire [1:0] _7794;
    wire [1:0] _7738;
    wire _7732;
    wire [1:0] _7734;
    wire [1:0] _7736;
    wire [1:0] _7739;
    wire [1:0] _7741;
    wire _2308;
    wire _2305;
    wire [13:0] _2296;
    wire [15:0] _2297;
    wire [14:0] _2293;
    wire [15:0] _2294;
    wire [15:0] _2298;
    wire [14:0] _2290;
    wire [15:0] _2291;
    wire _2288;
    wire [15:0] _2299;
    reg [15:0] _2302;
    wire _2303;
    wire _2287;
    wire _2304;
    wire _2306;
    wire _2309;
    wire _7724;
    wire _7722;
    wire _7720;
    wire _7721;
    wire _7723;
    wire _7725;
    wire _7718;
    wire _7719;
    wire _7726;
    wire _7727;
    wire _3211;
    wire _3212;
    wire [2:0] _343;
    wire [2:0] _7709;
    wire [2:0] _7710;
    wire [2:0] _7705;
    wire _7701;
    wire _7699;
    wire _7700;
    wire _7702;
    wire [2:0] _7706;
    wire _7697;
    wire [2:0] _7711;
    wire [2:0] _7712;
    wire [2:0] _7691;
    wire [2:0] _7692;
    wire [2:0] _7687;
    wire _7683;
    wire _7681;
    wire _7682;
    wire _7684;
    wire [2:0] _7688;
    wire _7679;
    wire [2:0] _7693;
    wire [2:0] _7694;
    wire _2046;
    wire _7676;
    wire _7669;
    wire _344;
    wire _2271;
    wire _2265;
    wire _2264;
    wire _2266;
    wire _2267;
    wire _2268;
    wire _2269;
    wire [5:0] _7467;
    wire [5:0] _7465;
    wire [5:0] _7468;
    wire _3312;
    wire _5439;
    wire _5436;
    wire _346;
    wire _5437;
    wire _7461;
    wire _3352;
    wire _3351;
    wire _3353;
    wire _3354;
    wire _3355;
    wire _3347;
    wire _3346;
    wire _3348;
    wire _3349;
    wire _3350;
    wire _3356;
    wire _3343;
    wire _3344;
    wire _2734;
    wire [2:0] _2728;
    wire _2723;
    wire g_tx_bit;
    wire _2724;
    wire _2725;
    wire _2726;
    wire [2:0] _2729;
    wire _2731;
    wire _2732;
    wire _2712;
    wire _2711;
    wire _2713;
    wire _2733;
    wire _2735;
    reg _2738;
    wire _2698;
    wire _2699;
    wire _2689;
    wire [5:0] _2683;
    wire _2684;
    wire _2685;
    wire [9:0] _2679;
    wire _2681;
    wire _2682;
    wire _2686;
    wire _2676;
    wire _7449;
    wire _7450;
    wire _7451;
    wire [1:0] _7454;
    wire _7442;
    wire _7443;
    wire _7444;
    wire _7445;
    wire [1:0] _7447;
    wire [2:0] _7428;
    wire [2:0] _7425;
    wire _7421;
    wire _7419;
    wire _7420;
    wire _7422;
    wire [2:0] _7426;
    wire _7417;
    wire [2:0] _7429;
    wire _7430;
    wire [2:0] _7411;
    wire _7407;
    wire _7405;
    wire _7406;
    wire _7408;
    wire [2:0] _7412;
    wire _7403;
    wire [2:0] _7414;
    wire _7415;
    wire _7431;
    wire _7432;
    wire _7433;
    wire _7399;
    wire _7397;
    wire _7400;
    wire [15:0] _7392;
    wire _7393;
    wire _7390;
    wire _7394;
    wire _7388;
    wire _7386;
    wire _7387;
    wire _7389;
    wire _7395;
    wire _7401;
    wire _7434;
    wire [1:0] _7436;
    wire [1:0] _7438;
    wire [1:0] _7382;
    wire _7376;
    wire [1:0] _7378;
    wire [1:0] _7380;
    wire [1:0] _7383;
    wire _6589;
    wire _6590;
    wire _347;
    reg _6561;
    wire _6602;
    wire _6600;
    wire _6601;
    reg _6603;
    wire _6604;
    wire _6605;
    wire _6597;
    wire _6594;
    wire _6591;
    wire _6592;
    wire _6595;
    wire _6596;
    wire _6598;
    wire _6606;
    wire _6608;
    wire _6610;
    wire _6612;
    wire _6614;
    wire _348;
    reg f_lane1_out;
    wire _3249;
    wire _3250;
    wire _2666;
    wire _2663;
    wire [13:0] _2654;
    wire [15:0] _2655;
    wire [14:0] _2651;
    wire [15:0] _2652;
    wire [15:0] _2656;
    wire [14:0] _2648;
    wire [15:0] _2649;
    wire _2646;
    wire [15:0] _2657;
    reg [15:0] _2660;
    wire _2661;
    wire _2645;
    wire _2662;
    wire _2664;
    wire _2667;
    wire _7368;
    wire _7366;
    wire _7364;
    wire _7365;
    wire _7367;
    wire _7369;
    wire _7362;
    wire _7363;
    wire _7370;
    wire _7371;
    wire _3283;
    wire _3284;
    wire [2:0] _350;
    wire [2:0] _7353;
    wire [2:0] _7354;
    wire [2:0] _7349;
    wire _7345;
    wire _7343;
    wire _7344;
    wire _7346;
    wire [2:0] _7350;
    wire _7341;
    wire [2:0] _7355;
    wire [2:0] _7356;
    wire [2:0] _7335;
    wire [2:0] _7336;
    wire [2:0] _7331;
    wire _6617;
    wire _6615;
    wire _6616;
    wire _6618;
    wire _6620;
    wire _351;
    reg g_last;
    wire _3281;
    wire _3278;
    wire _3282;
    wire _6585;
    wire _6584;
    wire _6583;
    wire _6582;
    wire _6581;
    wire _6580;
    wire _6579;
    wire _6575;
    wire _6574;
    wire _6573;
    wire _6572;
    wire _6571;
    wire _6570;
    wire _6569;
    wire _6568;
    wire [7:0] _6576;
    wire [7:0] _6577;
    wire _6578;
    reg _6586;
    wire _353;
    wire [31:0] _355;
    wire [30:0] _6656;
    wire [31:0] _6658;
    wire _6649;
    wire _6650;
    wire [31:0] _6652;
    wire [30:0] _6646;
    wire [31:0] _6648;
    wire [31:0] _6653;
    wire [5:0] _6642;
    wire _6643;
    wire _6644;
    wire [9:0] _6637;
    wire _6639;
    wire _6640;
    wire _6636;
    wire _6641;
    wire _6645;
    wire [31:0] _6654;
    wire [31:0] _6655;
    wire [31:0] _6659;
    wire [31:0] _6660;
    wire [31:0] _6661;
    wire [31:0] _357;
    wire _6627;
    wire _6628;
    wire [31:0] _6630;
    wire [30:0] _6624;
    wire [31:0] _6626;
    wire [31:0] _6631;
    wire [30:0] _6621;
    wire [31:0] _6623;
    wire [31:0] _6632;
    wire [31:0] _6633;
    wire [31:0] _6634;
    wire [31:0] _6635;
    wire [31:0] _6662;
    wire [31:0] _6663;
    wire [31:0] _6665;
    wire [31:0] _358;
    reg [31:0] g_crc;
    wire _5915;
    wire _5916;
    wire _6587;
    wire _6588;
    wire _7327;
    wire _7325;
    wire _7326;
    wire _7328;
    wire [2:0] _7332;
    wire _7323;
    wire [2:0] _7337;
    wire [2:0] _7338;
    wire _2585;
    wire _2584;
    wire _2583;
    wire _2582;
    wire _2581;
    wire _2580;
    wire _2579;
    wire _5138;
    wire _5131;
    wire _6666;
    wire _5124;
    wire _5125;
    wire _5126;
    wire _6668;
    wire _359;
    reg g_ck_slot;
    wire _5129;
    wire _361;
    wire _5127;
    wire _5128;
    wire _5130;
    wire _5132;
    wire _5136;
    wire _5137;
    wire f_strobe1;
    wire _5160;
    wire _5153;
    wire _6978;
    wire _6699;
    wire _6700;
    wire _362;
    reg _6671;
    wire _6965;
    wire _6963;
    wire _6964;
    wire _6703;
    wire _6701;
    wire _6702;
    wire _6704;
    wire _6706;
    wire _363;
    reg g_last_0;
    wire _3209;
    wire _3206;
    wire _3210;
    wire _6695;
    wire _6694;
    wire _6693;
    wire _6692;
    wire _6691;
    wire _6690;
    wire _6689;
    wire _6685;
    wire _6684;
    wire _6683;
    wire _6682;
    wire _6681;
    wire _6680;
    wire _6679;
    wire _6738;
    wire _6740;
    wire _6742;
    wire _364;
    reg _2968;
    wire [7:0] _6746;
    wire [7:0] _365;
    reg [7:0] _6745;
    wire [7:0] _366;
    wire _5631;
    wire _5632;
    reg [8:0] _5633;
    wire _5625;
    wire _5626;
    reg [8:0] _5627;
    wire _5619;
    wire _5620;
    reg [8:0] _5621;
    wire _5613;
    wire _5614;
    reg [8:0] _5615;
    wire _5607;
    wire _5608;
    reg [8:0] _5609;
    wire _5601;
    wire _5602;
    reg [8:0] _5603;
    wire _5595;
    wire _5596;
    reg [8:0] _5597;
    wire _5589;
    wire _5590;
    reg [8:0] _5591;
    wire _5583;
    wire _5584;
    reg [8:0] _5585;
    wire _5577;
    wire _5578;
    reg [8:0] _5579;
    wire _5571;
    wire _5572;
    reg [8:0] _5573;
    wire _5565;
    wire _5566;
    reg [8:0] _5567;
    wire _5559;
    wire _5560;
    reg [8:0] _5561;
    wire _5553;
    wire _5554;
    reg [8:0] _5555;
    wire _5547;
    wire _5548;
    reg [8:0] _5549;
    wire _5541;
    wire _5542;
    reg [8:0] _5543;
    wire _5535;
    wire _5536;
    reg [8:0] _5537;
    wire _5529;
    wire _5530;
    reg [8:0] _5531;
    wire _5523;
    wire _5524;
    reg [8:0] _5525;
    wire _5517;
    wire _5518;
    reg [8:0] _5519;
    wire _5511;
    wire _5512;
    reg [8:0] _5513;
    wire _5505;
    wire _5506;
    reg [8:0] _5507;
    wire _5499;
    wire _5500;
    reg [8:0] _5501;
    wire _5493;
    wire _5494;
    reg [8:0] _5495;
    wire _5487;
    wire _5488;
    reg [8:0] _5489;
    wire _5481;
    wire _5482;
    reg [8:0] _5483;
    wire _5475;
    wire _5476;
    reg [8:0] _5477;
    wire _5469;
    wire _5470;
    reg [8:0] _5471;
    wire _5463;
    wire _5464;
    reg [8:0] _5465;
    wire _5457;
    wire _5458;
    reg [8:0] _5459;
    wire _5451;
    wire _5452;
    reg [8:0] _5453;
    wire [4:0] _6748;
    wire [4:0] _6749;
    wire [4:0] _367;
    reg [4:0] _5443;
    wire _5445;
    wire _5446;
    wire _6756;
    wire [7:0] _6757;
    wire [7:0] _6755;
    wire [7:0] _6758;
    wire [7:0] _368;
    reg [7:0] _6754;
    wire [6:0] _6779;
    wire [7:0] _6780;
    wire [6:0] _6777;
    wire [7:0] _6778;
    wire _370;
    wire [7:0] _6781;
    wire [7:0] _6782;
    wire [7:0] _6783;
    wire [7:0] _6784;
    wire [7:0] _6785;
    wire [7:0] _3137;
    wire [7:0] _3136;
    wire [7:0] _3135;
    wire [7:0] _3134;
    wire [7:0] _3133;
    wire [7:0] _3132;
    wire [7:0] _3131;
    wire [7:0] _3130;
    wire [7:0] _3129;
    wire [7:0] _3128;
    wire [7:0] _3127;
    wire [7:0] _3126;
    wire [7:0] _3125;
    wire [7:0] _3124;
    wire [7:0] _3123;
    wire [7:0] _3122;
    wire [3:0] _6768;
    wire [3:0] _371;
    reg [3:0] _3121;
    reg [7:0] _3138;
    wire [7:0] _6772;
    wire [7:0] _372;
    reg [7:0] _6771;
    wire [7:0] _373;
    wire _6562;
    wire _6563;
    wire [7:0] _6564;
    wire [7:0] _6566;
    wire [7:0] _6567;
    wire [7:0] _6773;
    wire [7:0] _6774;
    wire [7:0] _6775;
    wire [7:0] _6776;
    wire [7:0] _6786;
    wire [7:0] _374;
    reg [7:0] g_byte;
    wire [7:0] _6886;
    wire [7:0] _6794;
    wire [7:0] _6792;
    wire [7:0] _6795;
    wire [7:0] _6796;
    wire [7:0] _375;
    reg [7:0] _6791;
    wire _5419;
    wire [7:0] _5421;
    wire _5417;
    wire [7:0] _5418;
    wire [7:0] _5422;
    wire [1:0] _5412;
    wire [7:0] _5414;
    wire [1:0] _5410;
    wire [7:0] _5411;
    wire [7:0] _5415;
    wire [2:0] _5405;
    wire [7:0] _5407;
    wire [2:0] _5403;
    wire [7:0] _5404;
    wire [7:0] _5408;
    wire [3:0] _5398;
    wire [7:0] _5400;
    wire [3:0] _5396;
    wire [7:0] _5397;
    wire [7:0] _5401;
    wire [4:0] _5391;
    wire [7:0] _5393;
    wire [4:0] _5389;
    wire [7:0] _5390;
    wire [7:0] _5394;
    wire [5:0] _5384;
    wire [7:0] _5386;
    wire [5:0] _5382;
    wire [7:0] _5383;
    wire [7:0] _5387;
    wire [6:0] _5377;
    wire [7:0] _5379;
    wire [6:0] _5375;
    wire [7:0] _5376;
    wire [7:0] _5380;
    reg _6811;
    wire _6800;
    wire _6802;
    wire _6798;
    wire _6804;
    wire _6805;
    wire _376;
    reg _6808;
    wire _6812;
    wire f_rx_msb;
    wire [7:0] _5373;
    wire [2:0] _5371;
    wire [2:0] _5372;
    reg [7:0] _5423;
    reg [7:0] _6840;
    wire [3:0] _6830;
    wire [3:0] _6829;
    wire [7:0] _6831;
    wire [1:0] _6827;
    wire [5:0] _6826;
    wire [7:0] _6828;
    wire _6824;
    wire [6:0] _6823;
    wire [7:0] _6825;
    reg [7:0] _6832;
    wire [3:0] _6820;
    wire [3:0] _6819;
    wire [7:0] _6821;
    wire [5:0] _6817;
    wire [1:0] _6816;
    wire [7:0] _6818;
    wire [6:0] _6814;
    reg [7:0] _6100;
    wire [3:0] _6083;
    wire [7:0] _6084;
    wire [5:0] _6079;
    wire [7:0] _6080;
    wire [6:0] _6075;
    wire [7:0] _6076;
    wire _379;
    wire [1:0] _6070;
    wire [3:0] _6071;
    wire [7:0] _6072;
    wire [7:0] _6073;
    wire _6069;
    wire [7:0] _6077;
    wire _6068;
    wire [7:0] _6081;
    wire _6067;
    wire [7:0] _6085;
    wire [7:0] _6101;
    wire _6813;
    wire [7:0] _6815;
    reg [7:0] _6822;
    reg [7:0] _6833;
    wire [7:0] _6834;
    wire [7:0] _380;
    reg [7:0] _6837;
    wire [7:0] _6841;
    wire [7:0] f_rx_sr;
    wire [7:0] _5424;
    reg [7:0] f_eng_d;
    wire _6793;
    wire _6881;
    wire _6787;
    wire _6788;
    wire _6879;
    reg [3:0] _6868;
    wire [3:0] _6857;
    wire [1:0] _6093;
    wire [4:0] _383;
    wire [2:0] _6090;
    wire [2:0] _6066;
    wire _6091;
    wire [1:0] _6094;
    wire [4:0] _6064;
    wire [4:0] _6063;
    wire [4:0] _6062;
    wire [4:0] _6061;
    wire [4:0] _6060;
    wire [4:0] _6059;
    wire [4:0] _6058;
    wire [39:0] _385;
    wire [4:0] _6057;
    reg [4:0] _6065;
    wire [1:0] _6086;
    wire _6088;
    wire _6089;
    wire [1:0] _6095;
    reg [4:0] _6854;
    wire [4:0] _6849;
    wire [4:0] _6855;
    wire _6856;
    wire [3:0] _6859;
    wire _6845;
    wire [3:0] _6847;
    wire _6843;
    wire [3:0] _6860;
    wire _6842;
    wire [3:0] _6861;
    wire [3:0] _6862;
    wire [3:0] _386;
    reg [3:0] _6865;
    wire [3:0] _6869;
    wire [3:0] f_rx_n;
    wire _1930;
    wire _1931;
    wire _1926;
    wire _1925;
    wire f_partial;
    wire _1928;
    wire _1932;
    wire _1920;
    wire _1917;
    wire _1918;
    wire _1921;
    wire f_tb_store;
    wire _1923;
    wire [1:0] f_a_rx_op;
    wire _1915;
    wire _1916;
    wire _1924;
    wire _1933;
    wire _3394;
    reg f_eng_push;
    wire _3403;
    wire _3400;
    wire _3401;
    wire _3399;
    wire _3402;
    wire _3404;
    wire _6882;
    wire _1050;
    wire _1051;
    wire _1052;
    wire _1053;
    reg _6876;
    wire _389;
    reg _6872;
    wire _390;
    wire _6873;
    wire _6877;
    wire _391;
    wire _6884;
    wire _392;
    reg f_eng_wait;
    wire [7:0] _6885;
    wire [7:0] _6887;
    wire [7:0] _6888;
    wire [7:0] _393;
    wire [7:0] _394;
    wire [8:0] _5432;
    wire [7:0] _396;
    wire _398;
    wire [8:0] _5431;
    wire [8:0] _5433;
    reg [8:0] _5447;
    wire [4:0] _6893;
    wire _6890;
    wire _3885;
    wire _3886;
    wire _3887;
    wire _3888;
    wire _3878;
    wire _3879;
    wire _3880;
    wire _3881;
    wire _3889;
    wire _1031;
    wire _1036;
    wire _1037;
    wire _1038;
    wire _1900;
    wire _1898;
    wire _1901;
    wire [2:0] _1836;
    wire [2:0] _1835;
    wire [2:0] _1834;
    wire [2:0] _1833;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _1893;
    wire _1895;
    wire _1891;
    wire [1:0] _1828;
    wire [1:0] _1827;
    wire [1:0] _1826;
    wire [1:0] _1825;
    reg [1:0] f_w_rx_op;
    wire _1889;
    wire _400;
    wire _1887;
    wire _1890;
    wire _1892;
    wire _1896;
    wire f_tb_load;
    wire _3862;
    wire _1884;
    wire [1:0] _1879;
    wire [1:0] _1877;
    wire [1:0] _1876;
    wire [1:0] _1875;
    wire [1:0] _1874;
    reg [1:0] _1878;
    wire [1:0] f_a_tx_op;
    wire _1882;
    wire _1885;
    wire _3861;
    wire _3863;
    wire _3864;
    wire _6889;
    wire _401;
    wire _6891;
    wire [4:0] _6894;
    wire [4:0] _402;
    reg [4:0] _5430;
    reg [8:0] _5634;
    wire [7:0] _5636;
    wire _6672;
    wire _6673;
    wire [7:0] _6674;
    wire [7:0] _6676;
    wire [6:0] _6901;
    wire [7:0] _6902;
    wire [6:0] _6899;
    wire [7:0] _6900;
    wire [7:0] _6903;
    wire [7:0] _6904;
    wire [7:0] _6905;
    wire [7:0] _6906;
    wire [7:0] _6907;
    wire [7:0] _6895;
    wire [7:0] _6896;
    wire [7:0] _6897;
    wire [7:0] _6898;
    wire [7:0] _6908;
    wire [7:0] _403;
    reg [7:0] g_byte_0;
    wire [7:0] _6677;
    wire _6678;
    wire [7:0] _6686;
    wire _405;
    wire [7:0] _6687;
    wire _6688;
    reg _6696;
    wire _407;
    wire [31:0] _409;
    wire [30:0] _6944;
    wire [31:0] _6946;
    wire _6937;
    wire _6938;
    wire [31:0] _6940;
    wire [30:0] _6934;
    wire [31:0] _6936;
    wire [31:0] _6941;
    wire [5:0] _6930;
    wire _6931;
    wire _6932;
    wire [9:0] _6925;
    wire _6927;
    wire _6928;
    wire _6924;
    wire _6929;
    wire _6933;
    wire [31:0] _6942;
    wire [31:0] _6943;
    wire [31:0] _6947;
    wire [31:0] _6948;
    wire [31:0] _6949;
    wire [31:0] _411;
    wire _6915;
    wire _6916;
    wire [31:0] _6918;
    wire [30:0] _6912;
    wire [31:0] _6914;
    wire [31:0] _6919;
    wire [30:0] _6909;
    wire [31:0] _6911;
    wire [31:0] _6920;
    wire [31:0] _6921;
    wire [31:0] _6922;
    wire [31:0] _6923;
    wire [31:0] _6950;
    wire [31:0] _6951;
    wire [31:0] _6953;
    wire [31:0] _412;
    reg [31:0] g_crc_0;
    wire _5997;
    wire _5998;
    wire _6697;
    wire _6698;
    reg _6966;
    wire _6967;
    wire _6968;
    wire _2227;
    wire _2226;
    wire _2225;
    wire _2224;
    wire _2223;
    wire _2222;
    wire _2221;
    wire _2220;
    wire [2:0] _414;
    reg f_samp0;
    wire _2214;
    wire _2215;
    reg _2211;
    wire _2212;
    wire _2204;
    wire _2203;
    wire _2202;
    wire _2201;
    wire _2200;
    wire _2199;
    wire _2198;
    wire _2197;
    wire [2:0] _416;
    reg _2205;
    reg _2208;
    wire _2213;
    wire _418;
    wire _2216;
    wire _2229;
    wire _2193;
    wire _2190;
    wire _2183;
    wire _2191;
    wire _2194;
    wire _2195;
    wire _2077;
    wire _2196;
    wire _2230;
    wire _6960;
    wire _6957;
    wire _6954;
    wire _6955;
    wire _6958;
    wire _6959;
    wire _6961;
    wire _6969;
    wire _6971;
    wire _6973;
    wire _6975;
    wire _6977;
    wire _419;
    reg f_lane0_out;
    wire _3177;
    wire _3178;
    wire _3171;
    wire _3172;
    wire _3168;
    wire _421;
    wire _3165;
    wire _3166;
    wire _3167;
    wire _3169;
    wire _3173;
    wire _3174;
    wire _3179;
    wire _5146;
    wire _5147;
    wire _5148;
    wire _6980;
    wire _422;
    reg g_ck_slot_0;
    wire _5151;
    wire _424;
    wire _5149;
    wire _5150;
    wire _5152;
    wire _5154;
    wire _5158;
    wire _5159;
    wire f_strobe0;
    wire _6981;
    wire _425;
    wire [6:0] _7035;
    wire [7:0] _7036;
    wire _7029;
    wire _7024;
    wire _7025;
    wire _7026;
    wire _7027;
    wire _7030;
    wire _7031;
    wire _7032;
    wire _7020;
    wire _7015;
    wire _7016;
    wire _7017;
    wire _7018;
    wire _7021;
    wire _7022;
    wire _7023;
    wire _7033;
    wire _7006;
    wire _7007;
    wire _7008;
    wire _7009;
    wire _7010;
    wire _7011;
    wire _7012;
    wire _7003;
    wire _6998;
    wire _6999;
    wire _7000;
    wire _7001;
    wire _7004;
    wire _7005;
    wire _7013;
    wire _6990;
    wire _6991;
    wire _6992;
    wire _6993;
    wire _6994;
    wire _6995;
    wire _6996;
    wire _6987;
    wire _6982;
    wire _6983;
    wire _6984;
    wire _6985;
    wire _6988;
    wire _6989;
    wire _6997;
    wire _7014;
    wire _7034;
    wire _426;
    wire [7:0] _7038;
    wire [7:0] _427;
    reg [7:0] f_strobes;
    wire _2578;
    wire [2:0] _429;
    reg f_samp1;
    wire _2575;
    wire _2576;
    reg _2572;
    wire _2573;
    wire _2565;
    wire _2564;
    wire _2563;
    wire _2562;
    wire _2561;
    wire _2560;
    wire _2559;
    wire _2558;
    wire [2:0] _431;
    reg _2566;
    reg _2569;
    wire _2574;
    wire _433;
    wire _2577;
    wire _2587;
    wire _2554;
    wire _2551;
    wire _2544;
    wire _2552;
    wire _2555;
    wire _2556;
    wire _2441;
    wire _2557;
    wire _2588;
    wire _2410;
    wire _7320;
    wire _3021;
    wire _3022;
    wire [12:0] _3016;
    wire [11:0] _435;
    wire [12:0] _3015;
    wire [12:0] f_pkt_addr1;
    wire _3018;
    wire _3019;
    wire [11:0] _437;
    wire [11:0] _7056;
    wire [11:0] _7057;
    wire [11:0] _7054;
    wire _7052;
    wire [11:0] _7055;
    wire _3025;
    wire _3029;
    wire f_pkt_wr1;
    wire _7040;
    wire _7042;
    wire _7044;
    wire _438;
    reg f_pkt_wv1;
    wire _4000;
    wire _4007;
    wire _3998;
    wire f_pkt_push1;
    wire _4008;
    wire f_pkt_acc1;
    wire [11:0] _7058;
    wire [11:0] _7060;
    wire [11:0] _439;
    reg [11:0] _3013;
    wire _3014;
    wire _3020;
    wire _3023;
    wire _3009;
    wire _3004;
    wire _2999;
    wire _7086;
    wire _7088;
    wire _440;
    reg _2997;
    wire _2993;
    wire _2994;
    wire _2998;
    wire _3000;
    wire _3005;
    wire _3010;
    wire f_pkt_tx_req1;
    wire _4004;
    wire _7107;
    wire [6:0] _2865;
    wire _7092;
    wire [6:0] _442;
    wire _7090;
    wire _7093;
    wire [6:0] _7095;
    wire [6:0] _7096;
    wire [6:0] _443;
    reg [6:0] _2867;
    wire [12:0] _2933;
    wire _2981;
    wire _2982;
    wire [12:0] _2976;
    wire [11:0] _445;
    wire [12:0] _2975;
    wire [12:0] f_pkt_addr0;
    wire _2978;
    wire _2979;
    wire [11:0] _447;
    wire [11:0] _7102;
    wire [11:0] _7099;
    wire _7097;
    wire [11:0] _7100;
    wire [11:0] _7103;
    wire [11:0] _7105;
    wire [11:0] _448;
    reg [11:0] _2973;
    wire _2974;
    wire _2980;
    wire _2983;
    wire f_pkt_wr0;
    wire _4014;
    wire _4018;
    wire _4012;
    wire f_pkt_push0;
    wire _4019;
    wire f_pkt_acc0;
    wire _7109;
    wire _450;
    wire f_spec_we;
    wire _7111;
    wire _451;
    reg f_pkt_wv0;
    wire _2985;
    wire _2989;
    wire _4001;
    wire _4002;
    wire _4003;
    wire f_pkt_g1;
    wire _7112;
    wire _7114;
    wire _7116;
    wire _452;
    reg _3008;
    wire _7313;
    wire _453;
    wire _2629;
    wire _2623;
    wire _2622;
    wire _2624;
    wire _2625;
    wire _2626;
    wire _2627;
    wire _2628;
    wire _2620;
    wire _2621;
    wire _2630;
    wire _3883;
    wire [2:0] _7124;
    wire [2:0] _7125;
    wire [2:0] _7126;
    wire [2:0] _7127;
    wire [2:0] _7128;
    wire [2:0] _7118;
    wire [2:0] _7119;
    wire [2:0] _7120;
    wire [2:0] _7121;
    wire [2:0] _7122;
    wire [2:0] _7129;
    wire [2:0] _7131;
    wire [2:0] _454;
    reg [2:0] g_bitpos;
    wire _2617;
    wire [7:0] _7147;
    wire [7:0] _7148;
    wire [7:0] _455;
    reg [7:0] g_lim;
    wire [15:0] _2609;
    wire [15:0] _457;
    wire [3:0] _7139;
    wire [3:0] _459;
    wire _7140;
    wire [3:0] _7141;
    wire [7:0] _7143;
    wire [5:0] _461;
    wire [7:0] _7137;
    wire [7:0] _7144;
    wire [15:0] _7145;
    wire _7146;
    wire _7169;
    wire [5:0] _463;
    wire [5:0] _7155;
    wire _7156;
    wire [9:0] _7151;
    wire _7153;
    wire _7149;
    wire _465;
    wire _7150;
    wire _7154;
    wire _7157;
    wire _7159;
    wire _7160;
    wire _7161;
    wire _7162;
    wire _7163;
    wire _7165;
    wire _7167;
    wire _466;
    reg g_len_cap;
    wire _7170;
    wire _7172;
    wire _467;
    reg g_len_known;
    wire [15:0] _2610;
    wire [15:0] _7302;
    wire [15:0] _7303;
    wire [15:0] _7304;
    wire [15:0] _7305;
    wire [15:0] _7296;
    wire [15:0] _7297;
    wire [15:0] _7298;
    wire [5:0] _469;
    wire [5:0] _7287;
    wire _5909;
    wire _471;
    wire _7271;
    wire [15:0] _473;
    wire [15:0] _475;
    wire _7174;
    wire _7175;
    wire _7176;
    wire _7178;
    wire _476;
    reg g_prev;
    wire _3275;
    wire _7180;
    wire _7181;
    wire _477;
    reg _3271;
    wire _3267;
    wire _2522;
    wire [17:0] _2517;
    wire [18:0] _2513;
    wire [18:0] _2511;
    reg [18:0] _2514;
    wire _2515;
    wire _2516;
    wire [18:0] _2518;
    wire [17:0] _2509;
    wire _2507;
    wire _2508;
    wire [18:0] _2510;
    wire _2519;
    wire [17:0] _2504;
    wire _2499;
    wire _2498;
    wire _2500;
    wire [16:0] _2494;
    wire _2487;
    wire [1:0] _2488;
    wire [3:0] _2489;
    wire [7:0] _2490;
    wire [15:0] _2491;
    wire [16:0] _2492;
    wire [16:0] _2485;
    wire [16:0] _2493;
    wire _2478;
    wire _7250;
    wire _7247;
    wire _7248;
    wire _7249;
    wire _2546;
    wire _2547;
    wire [15:0] _2484;
    wire [15:0] _7232;
    wire [15:0] _7233;
    wire [15:0] _7234;
    wire [15:0] _7236;
    wire [15:0] _7237;
    wire [15:0] _7239;
    wire _7215;
    wire [16:0] _7207;
    reg [16:0] _7210;
    wire [16:0] _7202;
    wire [16:0] _7201;
    wire [16:0] _7203;
    reg [16:0] _7206;
    wire [7:0] _479;
    wire [8:0] _7219;
    wire [7:0] _7221;
    wire [7:0] _7222;
    wire [7:0] _7223;
    wire [7:0] _7225;
    wire [7:0] _480;
    reg [7:0] _7190;
    wire [8:0] _7218;
    wire [8:0] _7220;
    wire _7226;
    wire _7227;
    wire _7228;
    wire _7230;
    wire _481;
    reg g_extra;
    wire [16:0] _7211;
    wire [16:0] _7197;
    wire _7212;
    wire _2549;
    wire _2550;
    wire _7195;
    wire _2542;
    wire _2541;
    wire _2543;
    wire _7194;
    wire _7196;
    wire _7213;
    wire _2442;
    wire _2443;
    wire _2444;
    wire _7216;
    wire _7192;
    wire _7191;
    wire _7193;
    wire _7217;
    wire [15:0] _7241;
    wire _7186;
    wire _7183;
    wire _7182;
    wire _7184;
    wire _7185;
    wire _7187;
    wire [15:0] _7242;
    wire [15:0] _7244;
    wire [15:0] _482;
    reg [15:0] g_ph;
    wire _2545;
    wire _2472;
    wire _2471;
    wire _2470;
    wire _2469;
    wire _2468;
    wire _2467;
    wire _2466;
    wire _2465;
    reg _2473;
    reg _2476;
    wire _2477;
    wire _2496;
    wire _2497;
    wire _2548;
    wire [17:0] _2538;
    wire _2536;
    wire _2537;
    wire [18:0] _2539;
    wire [17:0] _2534;
    wire [14:0] _2525;
    wire [15:0] _2526;
    reg [15:0] _2529;
    wire [18:0] _2531;
    wire _2532;
    wire _2533;
    wire [18:0] _2535;
    wire _2540;
    wire _7245;
    wire _7246;
    wire _7251;
    wire _7252;
    wire _7254;
    wire _483;
    reg g_hoff;
    wire _2479;
    wire [16:0] _2495;
    wire [18:0] _2501;
    wire _2502;
    wire _2503;
    wire [18:0] _2505;
    wire [17:0] _2460;
    wire [18:0] _2453;
    wire [15:0] _485;
    wire [14:0] _2449;
    wire [18:0] _2451;
    wire [18:0] _2454;
    reg [18:0] _2457;
    wire _2458;
    wire _2459;
    wire [18:0] _2461;
    wire _2506;
    wire _2520;
    wire _1134;
    wire _2446;
    wire _2445;
    wire _2447;
    wire _2521;
    wire _2523;
    wire _7179;
    wire _7256;
    wire _7258;
    wire _7260;
    wire _486;
    reg _3265;
    wire _3261;
    wire _3262;
    wire _3266;
    wire _3268;
    wire _3272;
    wire _3260;
    wire _3276;
    wire [15:0] _7261;
    wire [15:0] _7262;
    wire [15:0] _7263;
    wire [15:0] _7265;
    wire [15:0] _487;
    reg [15:0] g_sr;
    wire [14:0] _5877;
    wire [15:0] _5878;
    wire [15:0] _5879;
    wire [15:0] _5880;
    wire _5882;
    wire _489;
    wire _5872;
    wire _5873;
    wire _5883;
    wire _7267;
    wire _7268;
    wire _7269;
    wire _7270;
    wire _7272;
    wire _490;
    reg g_hunt;
    wire _5907;
    wire _5906;
    wire _5908;
    wire _5910;
    wire _5911;
    wire [5:0] _7288;
    wire _2671;
    wire [5:0] _7289;
    wire [5:0] _7290;
    wire [5:0] _7281;
    wire [5:0] _7282;
    wire [5:0] _7283;
    wire [5:0] _7284;
    wire [5:0] _7285;
    wire [5:0] _7291;
    wire [5:0] _7292;
    wire [5:0] _7294;
    wire [5:0] _491;
    reg [5:0] g_left;
    wire _2719;
    wire _2720;
    wire _2714;
    wire _2721;
    wire [15:0] _7299;
    wire [15:0] _7300;
    wire [15:0] _7306;
    wire [15:0] _7308;
    wire [15:0] _492;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2598;
    wire _2612;
    wire _2618;
    wire _3882;
    wire _3884;
    wire _7309;
    wire _7310;
    wire _7311;
    wire _7315;
    wire _7050;
    wire _7045;
    wire _7046;
    wire _7047;
    wire _7048;
    wire _7051;
    wire _7317;
    wire _7076;
    wire _7077;
    wire _7078;
    wire _7079;
    wire _7080;
    wire _7081;
    wire _7082;
    wire _7073;
    wire _7068;
    wire _7069;
    wire _7070;
    wire _7071;
    wire _7074;
    wire _7075;
    wire _7083;
    wire _7066;
    wire _7061;
    wire _7062;
    wire _7063;
    wire _7064;
    wire _7067;
    wire _7084;
    wire _7319;
    wire _493;
    reg _3003;
    wire _7321;
    wire _494;
    wire _2405;
    wire _496;
    wire _2406;
    wire _2404;
    wire _2407;
    wire _2408;
    wire _2409;
    wire _2411;
    wire _2589;
    wire [2:0] _7339;
    wire [2:0] _7357;
    wire [2:0] _7359;
    wire [2:0] _497;
    reg [2:0] g_run;
    wire _2596;
    wire [1:0] _499;
    wire _2591;
    wire _2592;
    wire _2597;
    wire _3285;
    wire _7372;
    wire _7361;
    wire _7373;
    wire _7375;
    wire _500;
    reg g_slip;
    wire _2434;
    wire _2431;
    reg _2428;
    wire _2421;
    wire _2420;
    wire _2419;
    wire _2418;
    wire _2417;
    wire _2416;
    wire _2415;
    wire _2414;
    wire [2:0] _502;
    reg _2422;
    reg _2425;
    wire _2429;
    wire _2430;
    wire _2432;
    wire _2435;
    wire _2436;
    wire _2440;
    wire _2644;
    wire _2668;
    wire _504;
    wire _2412;
    wire _2413;
    wire _2669;
    wire [1:0] _506;
    wire _3243;
    wire _3244;
    wire _508;
    wire _3240;
    wire _510;
    wire _512;
    wire _3237;
    wire _3238;
    wire _3239;
    wire _3241;
    wire _3245;
    wire _3246;
    wire _3251;
    wire [1:0] _7385;
    wire [1:0] _7439;
    wire _2709;
    wire _2704;
    wire _2705;
    wire _2706;
    wire _2707;
    wire _2710;
    wire [1:0] _7441;
    wire _7278;
    wire _7273;
    wire _7274;
    wire _7275;
    wire _7276;
    wire _7279;
    wire [1:0] _7448;
    wire _2696;
    wire _2691;
    wire _2692;
    wire _2693;
    wire _2694;
    wire _2697;
    wire [1:0] _7455;
    wire _3229;
    wire _3230;
    wire _3231;
    wire _3232;
    wire _3233;
    wire _3234;
    wire _3235;
    wire _3226;
    wire _3221;
    wire _3222;
    wire _3223;
    wire _3224;
    wire _3227;
    wire _3228;
    wire _3236;
    wire [1:0] _7457;
    wire [1:0] _513;
    reg [1:0] g_mode;
    wire _2402;
    wire _2643;
    wire _2670;
    wire _2672;
    wire _2677;
    wire _2678;
    wire _2687;
    wire g_rx_push;
    wire _2700;
    reg g_push_r;
    wire _2739;
    wire _3345;
    wire _3357;
    wire _6750;
    wire _6751;
    wire _7459;
    wire _7462;
    wire _514;
    reg _3342;
    wire _3360;
    wire _3359;
    wire _3361;
    wire _3305;
    wire _3304;
    wire _3306;
    wire _3307;
    wire _3308;
    wire _3300;
    wire _3299;
    wire _3301;
    wire _3302;
    wire _3303;
    wire _3309;
    wire _3296;
    wire _3297;
    wire _2376;
    wire [2:0] _2370;
    wire _2365;
    wire g_tx_bit_0;
    wire _2366;
    wire _2367;
    wire _2368;
    wire [2:0] _2371;
    wire _2373;
    wire _2374;
    wire _2354;
    wire _2353;
    wire _2355;
    wire _2375;
    wire _2377;
    reg _2380;
    wire _2340;
    wire _2341;
    wire _2331;
    wire g_rx_push_0;
    wire _2342;
    reg g_push_r_0;
    wire _2381;
    wire _3298;
    wire _3310;
    wire _6173;
    wire _516;
    wire _6174;
    wire _517;
    wire _5438;
    wire _5440;
    wire _7463;
    wire [5:0] _7469;
    reg [5:0] _7472;
    wire [5:0] _518;
    wire f_tx_empty;
    wire _2270;
    wire _2262;
    wire _2263;
    wire _2272;
    wire _3876;
    wire [2:0] _7480;
    wire [5:0] _2325;
    wire _2326;
    wire _2327;
    wire [9:0] _2321;
    wire _2323;
    wire _2324;
    wire _2328;
    wire _2329;
    wire [2:0] _7481;
    wire [2:0] _7482;
    wire [2:0] _7483;
    wire [2:0] _7484;
    wire [2:0] _7474;
    wire [2:0] _7475;
    wire [2:0] _7476;
    wire [2:0] _7477;
    wire [2:0] _7478;
    wire [2:0] _7485;
    wire [2:0] _7487;
    wire [2:0] _519;
    reg [2:0] g_bitpos_0;
    wire _2259;
    wire [7:0] _7503;
    wire [7:0] _7504;
    wire [7:0] _520;
    reg [7:0] g_lim_0;
    wire [15:0] _2251;
    wire [15:0] _522;
    wire [3:0] _7495;
    wire [3:0] _524;
    wire _7496;
    wire [3:0] _7497;
    wire [7:0] _7499;
    wire [5:0] _526;
    wire [7:0] _7493;
    wire [7:0] _7500;
    wire [15:0] _7501;
    wire _7502;
    wire _7525;
    wire [5:0] _528;
    wire [5:0] _7511;
    wire _7512;
    wire [9:0] _7507;
    wire _7509;
    wire _7505;
    wire _530;
    wire _7506;
    wire _7510;
    wire _7513;
    wire _7515;
    wire _7516;
    wire _7517;
    wire _7518;
    wire _7519;
    wire _7521;
    wire _7523;
    wire _531;
    reg g_len_cap_0;
    wire _7526;
    wire _7528;
    wire _532;
    reg g_len_known_0;
    wire [15:0] _2252;
    wire [15:0] _7658;
    wire _2318;
    wire _2314;
    wire _2319;
    wire _2320;
    wire [15:0] _7659;
    wire [15:0] _7660;
    wire [15:0] _7661;
    wire [15:0] _7652;
    wire [15:0] _7653;
    wire [15:0] _7654;
    wire [5:0] _534;
    wire [5:0] _7643;
    wire _5991;
    wire _536;
    wire _7627;
    wire [15:0] _538;
    wire [15:0] _540;
    wire _7530;
    wire _7531;
    wire _7532;
    wire _7534;
    wire _541;
    reg g_prev_0;
    wire _3203;
    wire _7536;
    wire _7537;
    wire _542;
    reg _3199;
    wire _3195;
    wire _2161;
    wire [17:0] _2156;
    wire [18:0] _2150;
    reg [18:0] _2153;
    wire _2154;
    wire _2155;
    wire [18:0] _2157;
    wire [17:0] _2148;
    wire _2146;
    wire _2147;
    wire [18:0] _2149;
    wire _2158;
    wire [17:0] _2143;
    wire _2138;
    wire _2137;
    wire _2139;
    wire [16:0] _2133;
    wire _2126;
    wire [1:0] _2127;
    wire [3:0] _2128;
    wire [7:0] _2129;
    wire [15:0] _2130;
    wire [16:0] _2131;
    wire [16:0] _2124;
    wire [16:0] _2132;
    wire _2117;
    wire _7606;
    wire _7603;
    wire _7604;
    wire _7605;
    wire _2185;
    wire _2186;
    wire [15:0] _2123;
    wire [15:0] _7588;
    wire [15:0] _7589;
    wire [15:0] _7590;
    wire [15:0] _7592;
    wire [15:0] _7593;
    wire [15:0] _7595;
    wire _7571;
    wire [16:0] _7563;
    reg [16:0] _7566;
    wire [16:0] _7557;
    wire [16:0] _7559;
    reg [16:0] _7562;
    wire [7:0] _544;
    wire [8:0] _7575;
    wire [7:0] _7577;
    wire [7:0] _7578;
    wire [7:0] _7579;
    wire [7:0] _7581;
    wire [7:0] _545;
    reg [7:0] _7546;
    wire [8:0] _7574;
    wire [8:0] _7576;
    wire _7582;
    wire _7583;
    wire _7584;
    wire _7586;
    wire _546;
    reg g_extra_0;
    wire [16:0] _7567;
    wire [16:0] _7553;
    wire _7568;
    wire _2188;
    wire _2189;
    wire _7551;
    wire _2181;
    wire _2180;
    wire _2182;
    wire _7550;
    wire _7552;
    wire _7569;
    wire _2078;
    wire _2079;
    wire _2080;
    wire _7572;
    wire _7548;
    wire _7547;
    wire _7549;
    wire _7573;
    wire [15:0] _7597;
    wire _7542;
    wire _7539;
    wire _7538;
    wire _7540;
    wire _7541;
    wire _7543;
    wire [15:0] _7598;
    wire [15:0] _7600;
    wire [15:0] _547;
    reg [15:0] g_ph_0;
    wire _2184;
    wire _2111;
    wire _2110;
    wire _2109;
    wire _2108;
    wire _2107;
    wire _2106;
    wire _2105;
    wire [7:0] _549;
    reg [7:0] _2103;
    wire _2104;
    reg _2112;
    reg _2115;
    wire _2116;
    wire _2135;
    wire _2136;
    wire _2187;
    wire [17:0] _2177;
    wire _2175;
    wire _2176;
    wire [18:0] _2178;
    wire [17:0] _2173;
    wire [14:0] _2164;
    wire [15:0] _2165;
    reg [15:0] _2168;
    wire gnd;
    wire [18:0] _2170;
    wire _2171;
    wire _2172;
    wire [18:0] _2174;
    wire _2179;
    wire _7601;
    wire _7602;
    wire _7607;
    wire _7608;
    wire _7610;
    wire _550;
    reg g_hoff_0;
    wire _2118;
    wire [16:0] _2134;
    wire [18:0] _2140;
    wire _2141;
    wire _2142;
    wire [18:0] _2144;
    wire [17:0] _2096;
    wire [18:0] _2089;
    wire [15:0] _552;
    wire [14:0] _2085;
    wire [18:0] _2087;
    wire [18:0] _2090;
    reg [18:0] _2093;
    wire _2094;
    wire _2095;
    wire [18:0] _2097;
    wire _2145;
    wire _2159;
    wire _1100;
    wire _2082;
    wire _2081;
    wire _2083;
    wire _2160;
    wire _2162;
    wire _7535;
    wire _7612;
    wire _7614;
    wire _7616;
    wire _553;
    reg _3193;
    wire _3189;
    wire _3190;
    wire _3194;
    wire _3196;
    wire _3200;
    wire _3188;
    wire _3204;
    wire [15:0] _7617;
    wire [15:0] _7618;
    wire [15:0] _7619;
    wire [15:0] _7621;
    wire [15:0] _554;
    reg [15:0] g_sr_0;
    wire [14:0] _5969;
    wire [15:0] _5970;
    wire [15:0] _5971;
    wire [15:0] _5972;
    wire _5974;
    wire _556;
    wire _5964;
    wire _5965;
    wire _5975;
    wire _7623;
    wire _7624;
    wire _7625;
    wire _7626;
    wire _7628;
    wire _557;
    reg g_hunt_0;
    wire _5989;
    wire _5988;
    wire _5990;
    wire _5992;
    wire _5993;
    wire [5:0] _7644;
    wire _2313;
    wire [5:0] _7645;
    wire [5:0] _7646;
    wire [5:0] _7637;
    wire [5:0] _7638;
    wire [5:0] _7639;
    wire [5:0] _7640;
    wire [5:0] _7641;
    wire [5:0] _7647;
    wire [5:0] _7648;
    wire [5:0] _7650;
    wire [5:0] _558;
    reg [5:0] g_left_0;
    wire _2361;
    wire _2362;
    wire _2356;
    wire _2363;
    wire [15:0] _7655;
    wire [15:0] _7656;
    wire [15:0] _7662;
    wire [15:0] _7664;
    wire [15:0] _559;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2240;
    wire _2254;
    wire _2260;
    wire _3875;
    wire _3877;
    wire _7665;
    wire _7666;
    wire _7667;
    wire _7671;
    wire _7673;
    wire _7675;
    wire _560;
    reg _2963;
    wire _7677;
    wire _561;
    wire _2041;
    wire _2042;
    wire _2043;
    wire _2044;
    wire _2045;
    wire _2047;
    wire _2231;
    wire [2:0] _7695;
    wire [2:0] _7713;
    wire [2:0] _7715;
    wire [2:0] _562;
    reg [2:0] g_run_0;
    wire _2238;
    wire [1:0] _564;
    wire _2233;
    wire _2234;
    wire _2239;
    wire _3213;
    wire _7728;
    wire _7717;
    wire _7729;
    wire _7731;
    wire _565;
    reg g_slip_0;
    wire [1:0] _567;
    wire _2070;
    wire _2067;
    reg _2064;
    wire _2057;
    wire _2056;
    wire _2055;
    wire _2054;
    wire _2053;
    wire _2052;
    wire _2051;
    wire _2050;
    wire [2:0] _569;
    reg _2058;
    reg _2061;
    wire _2065;
    wire _2066;
    wire _2068;
    wire _2071;
    wire _2072;
    wire _2076;
    wire _2286;
    wire _2310;
    wire _571;
    wire _2048;
    wire _573;
    wire _2049;
    wire _2311;
    wire _2038;
    wire _2285;
    wire _2312;
    wire [1:0] _7795;
    wire _2351;
    wire _2346;
    wire _2347;
    wire _2348;
    wire _2349;
    wire _2352;
    wire [1:0] _7797;
    wire _7634;
    wire _7629;
    wire _7630;
    wire _7631;
    wire _7632;
    wire _7635;
    wire [1:0] _7804;
    wire _2338;
    wire _2333;
    wire _2334;
    wire _2335;
    wire _2336;
    wire _2339;
    wire [1:0] _7811;
    wire _3157;
    wire _3158;
    wire _3159;
    wire _3160;
    wire _3161;
    wire _3162;
    wire _3163;
    wire _3145;
    wire _3140;
    wire _3141;
    wire _3142;
    wire _3143;
    wire _3146;
    wire _3152;
    wire _3164;
    wire [1:0] _7813;
    wire [1:0] _574;
    reg [1:0] g_mode_0;
    wire _2040;
    wire _2959;
    wire _6736;
    wire _6731;
    wire _6732;
    wire _6733;
    wire _6734;
    wire _6737;
    wire _7819;
    wire _6722;
    wire _6723;
    wire _6724;
    wire _6725;
    wire _6726;
    wire _576;
    wire _6727;
    wire _6728;
    wire _6719;
    wire _6714;
    wire _6715;
    wire _6716;
    wire _6717;
    wire _6720;
    wire _6721;
    wire _6729;
    wire [2:0] _1820;
    wire [2:0] _1819;
    wire [2:0] _1818;
    wire [2:0] _1817;
    reg [2:0] f_w_tx_pin;
    wire _1813;
    wire _1812;
    wire _1811;
    wire _1810;
    reg _1814;
    wire _7814;
    wire _7815;
    wire [2:0] _7817;
    wire [2:0] f_lane_cmd;
    wire _6712;
    wire [5:0] _579;
    wire _6707;
    wire _6708;
    wire _6709;
    wire _6710;
    wire _6713;
    wire _6730;
    wire _7821;
    wire _580;
    reg _2957;
    wire _582;
    wire _2953;
    wire _584;
    wire _2954;
    wire _2958;
    wire _2960;
    wire _2965;
    wire _2970;
    wire f_pkt_tx_req0;
    wire _4015;
    wire _2947;
    wire _2951;
    wire _2952;
    wire f_pkt_g0;
    wire [11:0] _6767;
    wire [7:0] _7822;
    wire _2949;
    wire _586;
    wire _2948;
    wire f_store_we;
    wire [7:0] _7824;
    wire [7:0] _7826;
    wire _2942;
    wire f_fetch_rd;
    wire [7:0] _7829;
    wire [7:0] _7889;
    reg [7:0] _7899;
    wire [127:0] _8020;
    wire [127:0] _587;
    wire [127:0] _698;
    wire _8023;
    wire [127:0] _8024;
    wire _8021;
    wire [127:0] _8025;
    wire [127:0] _588;
    reg [127:0] _2839;
    wire [127:0] _8029;
    wire [127:0] _589;
    wire [7:0] _706;
    wire _704;
    wire _705;
    wire [7:0] _708;
    wire _709;
    wire [2:0] _757;
    wire _788;
    wire [2:0] _789;
    wire _852;
    wire [2:0] _853;
    wire _980;
    wire [2:0] _981;
    reg [2:0] _1201;
    wire [2:0] f_adjage0;
    reg [2:0] _6307;
    wire [2:0] _6309;
    wire [15:0] _8069;
    wire _8065;
    wire [15:0] _8066;
    wire [15:0] _8062;
    wire _8058;
    wire _8059;
    wire [8:0] _743;
    wire _744;
    wire [5:0] _741;
    wire [5:0] _740;
    wire _742;
    reg [8:0] _8039;
    wire [8:0] _8030;
    wire [8:0] _8031;
    wire [8:0] _8033;
    wire [8:0] _590;
    reg [8:0] _8036;
    wire [8:0] _8040;
    wire [8:0] _591;
    wire [2:0] _737;
    wire _739;
    reg f_tick;
    wire _8060;
    wire [15:0] _8063;
    reg [2:0] _8051;
    wire [2:0] _8042;
    wire [2:0] _8043;
    wire [2:0] _8045;
    wire [2:0] _592;
    reg [2:0] _8048;
    wire [2:0] _8052;
    wire [2:0] f_ent_rst;
    wire _8055;
    wire [1:0] _719;
    wire _721;
    wire _722;
    wire _716;
    wire _595;
    wire _714;
    wire _717;
    wire f_pre_fix;
    wire _8056;
    wire [15:0] _8067;
    wire _8053;
    wire _8054;
    wire [15:0] _8070;
    wire [15:0] _8072;
    wire [15:0] _596;
    reg [15:0] _8075;
    wire [15:0] _8079;
    wire [15:0] _597;
    wire [1:0] _1298;
    reg [15:0] _1299;
    wire _1301;
    wire _1391;
    wire [1:0] _674;
    wire [3:0] _675;
    wire [7:0] _676;
    reg [7:0] _8095;
    wire [111:0] _1266;
    wire [7:0] f_chgmask3;
    wire [111:0] _1260;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8085;
    wire [7:0] _8086;
    wire [7:0] _8087;
    wire [7:0] f_watch;
    wire [7:0] _8082;
    wire [7:0] _8083;
    wire [7:0] _8088;
    wire _599;
    wire _8080;
    wire [7:0] _8089;
    reg [7:0] _8092;
    wire [7:0] _8096;
    wire [7:0] f_kept;
    wire [7:0] _677;
    reg [7:0] _670;
    reg [7:0] _667;
    wire [7:0] _671;
    wire [7:0] f_chg_now;
    reg [7:0] _8109;
    wire _8098;
    wire [7:0] _8100;
    wire _8097;
    wire [7:0] _8101;
    wire [7:0] _8103;
    wire [7:0] _601;
    reg [7:0] _8106;
    wire [7:0] _8110;
    wire [7:0] f_changed;
    wire [7:0] _673;
    wire [7:0] f_changed_all;
    wire [7:0] _1292;
    wire _1294;
    wire _1295;
    wire [7:0] f_chgmask1;
    wire _1291;
    wire _1296;
    wire [7:0] _1285;
    wire [7:0] _1283;
    wire [7:0] _604;
    reg [7:0] _651;
    reg [7:0] f_pins_s;
    wire [7:0] _1284;
    wire [7:0] _1286;
    wire _1288;
    wire [111:0] _1254;
    wire f_valid1;
    wire _1289;
    wire _1297;
    wire _1392;
    wire _1402;
    wire _1444;
    wire _1445;
    wire _1449;
    wire f_fire1;
    wire [1:0] _1799;
    wire [1:0] f_winner;
    reg [2:0] _6288;
    wire [2:0] f_a_rst;
    wire _8111;
    wire _641;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _8112;
    wire [15:0] _8128;
    wire [15:0] _8130;
    wire [15:0] _605;
    reg [15:0] _8133;
    wire [15:0] _8137;
    wire [15:0] f_clk0;
    wire [1:0] _3659;
    reg [15:0] _3660;
    wire [15:0] _3658;
    wire _3661;
    wire [63:0] _718;
    wire _3656;
    wire _3654;
    wire _3655;
    wire _3657;
    wire _3662;
    wire _3664;
    wire _3672;
    wire f_viol_now;
    wire [2:0] _8143;
    wire [2:0] _8146;
    wire _8139;
    wire [2:0] _8147;
    wire _8138;
    wire [2:0] _8150;
    wire [2:0] _8152;
    wire [2:0] _607;
    reg [2:0] _8155;
    wire [2:0] _8159;
    wire [2:0] f_beat;
    wire _8162;
    wire [127:0] _8163;
    wire _8160;
    wire [127:0] _8164;
    wire [127:0] _609;
    reg [127:0] _2827;
    wire [127:0] _8168;
    wire [127:0] _610;
    wire [511:0] f_rec;
    wire [111:0] _646;
    wire f_valid0;
    wire _661;
    wire _684;
    wire _1019;
    wire _1190;
    wire _1242;
    wire _1243;
    wire _1249;
    wire f_fire0;
    wire _1451;
    wire _1620;
    wire _1789;
    wire _8169;
    wire f_in_eval;
    wire _8170;
    wire _8171;
    wire _8178;
    wire _611;
    reg _3155;
    wire _3156;
    wire _5096;
    reg _3149;
    wire _3150;
    wire _613;
    wire _3151;
    wire f_stop_me;
    wire [1:0] _8203;
    wire [1:0] _8205;
    wire [1:0] _614;
    reg [1:0] _2816;
    wire [1:0] _8209;
    wire [1:0] _615;
    wire _2852;
    wire _2857;
    wire _617;
    wire _5173;
    wire _5175;
    wire _8211;
    wire _8221;
    wire _618;
    reg f_sweeping;
    wire _8234;
    wire _619;
    reg f_image_valid;
    wire _621;
    wire _2863;
    wire _2880;
    wire _2883;
    wire _2888;
    wire vdd;
    wire _623;
    wire _625;
    wire _8235;
    wire _8236;
    wire _626;
    reg _1034;
    wire f_slot;
    wire _2859;
    wire _2889;
    wire f_start_ok;
    wire [7:0] _8269;
    wire [7:0] _627;
    reg [7:0] _8272;
    wire [7:0] _628;
    wire _630;
    wire [1:0] _3483;
    wire [3:0] _3484;
    wire [7:0] _3485;
    wire [7:0] _632;
    wire [7:0] _3486;
    wire [7:0] _3487;
    wire [7:0] f_pout;
    wire _3491;
    wire [23:0] _634;
    wire [2:0] _3482;
    reg _3498;
    wire [7:0] _636;
    wire _3481;
    wire _3508;
    wire [7:0] _3593;
    wire [7:0] _8274;
    assign _2764 = 4'b0000;
    assign _2793 = 3'b000;
    assign _2794 = { f_slot,
                     _2793 };
    assign _2791 = 3'b001;
    assign _2792 = { f_slot,
                     _2791 };
    assign _2795 = _1873 ? _2794 : _2792;
    assign _2788 = 3'b010;
    assign _2789 = { f_slot,
                     _2788 };
    assign _2786 = 3'b011;
    assign _2787 = { f_slot,
                     _2786 };
    assign _2790 = _1936 ? _2789 : _2787;
    assign _2796 = _1911 ? _2795 : _2790;
    assign _2782 = 3'b100;
    assign _2783 = { f_slot,
                     _2782 };
    assign _2780 = 3'b101;
    assign _2781 = { f_slot,
                     _2780 };
    assign _2784 = _2012 ? _2783 : _2781;
    assign _2776 = _579[2:2];
    assign _2778 = { _2776,
                     _2791 };
    assign _2773 = _579[2:2];
    assign _2775 = { _2773,
                     _2788 };
    assign _2779 = _2284 ? _2778 : _2775;
    assign _2785 = _2036 ? _2784 : _2779;
    assign _2797 = _1983 ? _2796 : _2785;
    assign _2769 = _579[3:3];
    assign _2771 = { _2769,
                     _2791 };
    assign _2766 = _579[3:3];
    assign _2768 = { _2766,
                     _2788 };
    assign _2772 = _2642 ? _2771 : _2768;
    assign _2798 = _2400 ? _2797 : _2772;
    assign _2799 = _2762 ? _2798 : _2765;
    assign _2801 = _60 ? _2764 : _2799;
    assign _1 = _2801;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2765 <= _2764;
        else
            _2765 <= _1;
    end
    assign _2759 = 1'b0;
    assign _2802 = 1'b1;
    assign _2761 = ~ _2760;
    assign _2749 = _579[3:3];
    assign _2748 = _579[0:0];
    assign _2750 = _2748 ^ _2749;
    assign _2751 = _630 & _2750;
    assign _2752 = ~ _2751;
    assign _2744 = _579[3:3];
    assign _2743 = _579[1:1];
    assign _2745 = _2743 ^ _2744;
    assign _2746 = _630 & _2745;
    assign _2747 = ~ _2746;
    assign _2753 = _516 ? _2752 : _2747;
    assign _2754 = ~ _2753;
    assign _2740 = _496 & _512;
    assign _2741 = ~ _2740;
    assign _2742 = _2739 & _2741;
    assign _2755 = _2742 & _2754;
    assign _2637 = _579[3:3];
    assign _2636 = _579[0:0];
    assign _2638 = _2636 ^ _2637;
    assign _2639 = _630 & _2638;
    assign _2640 = ~ _2639;
    assign _2641 = ~ _2640;
    assign _2632 = ~ _512;
    assign _2633 = _496 & _2632;
    assign _2634 = ~ _2633;
    assign _2635 = _2631 & _2634;
    assign _2642 = _2635 & _2641;
    assign _2756 = _2642 | _2755;
    assign _2391 = _579[2:2];
    assign _2390 = _579[0:0];
    assign _2392 = _2390 ^ _2391;
    assign _2393 = _630 & _2392;
    assign _2394 = ~ _2393;
    assign _2386 = _579[2:2];
    assign _2385 = _579[1:1];
    assign _2387 = _2385 ^ _2386;
    assign _2388 = _630 & _2387;
    assign _2389 = ~ _2388;
    assign _2395 = _516 ? _2394 : _2389;
    assign _2396 = ~ _2395;
    assign _2382 = _584 & _582;
    assign _2383 = ~ _2382;
    assign _2384 = _2381 & _2383;
    assign _2397 = _2384 & _2396;
    assign _2279 = _579[2:2];
    assign _2278 = _579[0:0];
    assign _2280 = _2278 ^ _2279;
    assign _2281 = _630 & _2280;
    assign _2282 = ~ _2281;
    assign _2283 = ~ _2282;
    assign _2274 = ~ _582;
    assign _2275 = _584 & _2274;
    assign _2276 = ~ _2275;
    assign _2277 = _2273 & _2276;
    assign _2284 = _2277 & _2283;
    assign _2398 = _2284 | _2397;
    assign _2031 = 2'b11;
    assign _2032 = _1878 == _2031;
    assign _2030 = f_tb_home | f_tb_addr;
    assign _2033 = _2030 & _2032;
    assign _2034 = ~ _2033;
    assign _2028 = ~ _2027;
    assign _2029 = _2023 & _2028;
    assign _2035 = _2029 & _2034;
    assign _2006 = _579[3:3];
    assign _2007 = _2006 ^ f_slot;
    assign _2008 = _630 & _2007;
    assign _2009 = ~ _2008;
    assign _2010 = ~ _2009;
    assign _2003 = 3'b111;
    assign _2004 = f_lane_cmd == _2003;
    assign _2005 = _1789 & _2004;
    assign _2011 = _2005 & _2010;
    assign _1996 = _579[3:3];
    assign _1997 = _1996 ^ f_slot;
    assign _1998 = _630 & _1997;
    assign _1999 = ~ _1998;
    assign _2000 = ~ _1999;
    assign _1993 = 3'b110;
    assign _1994 = f_lane_cmd == _1993;
    assign _1995 = _1789 & _1994;
    assign _2001 = _1995 & _2000;
    assign _1987 = _579[3:3];
    assign _1988 = _1987 ^ f_slot;
    assign _1989 = _630 & _1988;
    assign _1990 = ~ _1989;
    assign _1991 = ~ _1990;
    assign _1985 = f_lane_cmd == _2780;
    assign _1986 = _1789 & _1985;
    assign _1992 = _1986 & _1991;
    assign _2002 = _1992 | _2001;
    assign _2012 = _2002 | _2011;
    assign _2036 = _2012 | _2035;
    assign _2399 = _2036 | _2398;
    assign _1974 = _579[2:2];
    assign _1975 = _1974 ^ f_slot;
    assign _1976 = _630 & _1975;
    assign _1977 = ~ _1976;
    assign _1978 = ~ _1977;
    assign _1972 = f_lane_cmd == _2786;
    assign _1973 = _1789 & _1972;
    assign _1979 = _1973 & _1978;
    assign _1964 = _579[2:2];
    assign _1965 = _1964 ^ f_slot;
    assign _1966 = _630 & _1965;
    assign _1967 = ~ _1966;
    assign _1968 = ~ _1967;
    assign _1962 = f_lane_cmd == _2788;
    assign _1963 = _1789 & _1962;
    assign _1969 = _1963 & _1968;
    assign _1955 = _579[2:2];
    assign _1956 = _1955 ^ f_slot;
    assign _1957 = _630 & _1956;
    assign _1958 = ~ _1957;
    assign _1959 = ~ _1958;
    assign _1953 = f_lane_cmd == _2791;
    assign _1954 = _1789 & _1953;
    assign _1960 = _1954 & _1959;
    assign _1970 = _1960 | _1969;
    assign _1980 = _1970 | _1979;
    assign _1946 = _579[2:2];
    assign _1947 = _1946 ^ f_slot;
    assign _1948 = _630 & _1947;
    assign _1949 = ~ _1948;
    assign _1950 = ~ _1949;
    assign _1940 = _579[3:3];
    assign _1941 = _1940 ^ f_slot;
    assign _1942 = _630 & _1941;
    assign _1943 = ~ _1942;
    assign _1944 = ~ _1943;
    assign _1938 = f_lane_cmd == _2782;
    assign _1939 = _1789 & _1938;
    assign _1945 = _1939 & _1944;
    assign _1951 = _1945 & _1950;
    assign _1981 = _1951 | _1980;
    assign _1934 = ~ _1053;
    assign _1935 = _1933 & _1934;
    assign _1936 = _1935 & _1909;
    assign _1982 = _1936 | _1981;
    assign _1907 = 2'b01;
    assign _1908 = _269 == _1907;
    assign _1909 = ~ _1908;
    assign _1905 = ~ _1038;
    assign _1903 = ~ f_tb_load;
    assign _1886 = f_act_en & _1885;
    assign _1904 = _1886 & _1903;
    assign _1906 = _1904 & _1905;
    assign _1910 = _1906 & _1909;
    assign _1870 = 8'b00000000;
    assign _1868 = ~ _1867;
    assign _1858 = _1808 | _1857;
    assign _1869 = _1858 & _1868;
    assign _1871 = _1869 == _1870;
    assign _1872 = ~ _1871;
    assign _1794 = f_act_en & f_drive;
    assign _1873 = _1794 & _1872;
    assign _1911 = _1873 | _1910;
    assign _1983 = _1911 | _1982;
    assign _2400 = _1983 | _2399;
    assign _2757 = _2400 | _2756;
    assign _2762 = _2757 & _2761;
    assign _2803 = _2762 ? _2802 : _2760;
    assign _2805 = _60 ? _2759 : _2803;
    assign _3 = _2805;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2760 <= _2759;
        else
            _2760 <= _3;
    end
    assign _2812 = f_slot ? _315 : _2811;
    assign _2806 = { _630,
                     _630 };
    assign _2807 = { _2806,
                     _2806 };
    assign _2808 = { _2807,
                     _2806 };
    assign _2813 = _2808 & _2812;
    assign _2817 = f_slot ? _615 : _2816;
    assign _2819 = _2817 == _1907;
    assign _2820 = _630 & _2819;
    assign _2840 = f_slot ? _589 : _2839;
    assign _2836 = f_slot ? _277 : _2835;
    assign _2832 = f_slot ? _275 : _2831;
    assign _2828 = f_slot ? _610 : _2827;
    assign _2841 = { _2828,
                     _2832,
                     _2836,
                     _2840 };
    assign _2842 = _2841[63:0];
    assign _2843 = _2842[60:60];
    assign _2822 = 2'b10;
    assign _2821 = f_slot ? _615 : _2816;
    assign _2823 = _2821 == _2822;
    assign _2824 = _630 & _2823;
    assign _2844 = _2824 & _2843;
    assign _2845 = _630 & _76;
    assign _2847 = 2'b00;
    assign _2846 = f_slot ? _615 : _2816;
    assign _2848 = _2846 == _2847;
    assign _2849 = ~ _2848;
    assign _2850 = _630 & _2849;
    assign _2858 = ~ _2857;
    assign _3045 = 4'b0001;
    assign _3046 = _3040 + _3045;
    assign _3041 = 4'b1111;
    assign _3042 = _3040 == _3041;
    assign _3043 = ~ _3042;
    assign _3044 = f_tb_lost & _3043;
    assign _3047 = _3044 ? _3046 : _3040;
    assign _3049 = _2896 ? _2764 : _3047;
    assign _11 = _3049;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3040 <= _2764;
        else
            _3040 <= _11;
    end
    assign _3036 = ~ f_tb_acc;
    assign f_tb_lost = _2899 & _3036;
    assign _3054 = ~ f_tb_ok;
    assign _3050 = f_tb_load & _2027;
    assign _3055 = _3050 & _3054;
    assign _3056 = _3055 | f_tb_lost;
    assign _3061 = _3056 ? _2802 : _3059;
    assign _3063 = _2896 ? _2759 : _3061;
    assign _13 = _3063;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3059 <= _2759;
        else
            _3059 <= _13;
    end
    assign _3098 = tr_full ? _2802 : _3096;
    assign _3099 = _3093 ? _3098 : _3096;
    assign _3101 = _2889 ? _2759 : _3099;
    assign _15 = _3101;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3096 <= _2759;
        else
            _3096 <= _15;
    end
    assign _3111 = f_slot ? _3110 : _261;
    assign _3112 = { _3013,
                     _2973 };
    assign _3139 = _3115 ? _3138 : _3118;
    assign _23 = _3139;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3118 <= _1870;
        else
            _3118 <= _23;
    end
    assign _3215 = _3213 ? _2791 : _3186;
    assign _3185 = f_lane0_out ? _2782 : _2788;
    assign _3186 = _3179 ? _3185 : _3182;
    assign _3216 = _2312 ? _3215 : _3186;
    assign _3218 = _2339 ? _2793 : _3216;
    assign _3220 = _3164 ? _2793 : _3218;
    assign _26 = _3220;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3182 <= _2793;
        else
            _3182 <= _26;
    end
    assign _3294 = { _1100,
                     _1108,
                     _1116,
                     _1124,
                     gnd,
                     _3182 };
    assign _3287 = _3285 ? _2791 : _3258;
    assign _3257 = f_lane1_out ? _2782 : _2788;
    assign _3258 = _3251 ? _3257 : _3254;
    assign _3288 = _2670 ? _3287 : _3258;
    assign _3290 = _2697 ? _2793 : _3288;
    assign _3292 = _3236 ? _2793 : _3290;
    assign _27 = _3292;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3254 <= _2793;
        else
            _3254 <= _27;
    end
    assign _3293 = { _1134,
                     _1142,
                     _1160,
                     _1177,
                     gnd,
                     _3254 };
    assign _3295 = { _3293,
                     _3294 };
    assign _3335 = 8'b00000001;
    assign _3336 = _3330 + _3335;
    assign _3331 = 8'b11111111;
    assign _3332 = _3330 == _3331;
    assign _3333 = ~ _3332;
    assign _3324 = ~ g_rx_push_0;
    assign _3321 = _2371 == _2793;
    assign _3322 = ~ _3321;
    assign _3318 = _2038 | _1100;
    assign _3315 = ~ _2352;
    assign _3316 = _3164 & _3315;
    assign _3317 = _3316 & _582;
    assign _3319 = _3317 & _3318;
    assign _3323 = _3319 & _3322;
    assign _3325 = _3323 & _3324;
    assign _3314 = _3310 & _3313;
    assign _3326 = _3314 | _3325;
    assign _3327 = _3326 | _68;
    assign _3334 = _3327 & _3333;
    assign _3337 = _3334 ? _3336 : _3330;
    assign _3339 = _34 ? _1870 : _3337;
    assign _29 = _3339;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3330 <= _1870;
        else
            _3330 <= _29;
    end
    assign _3387 = _3381 + _3335;
    assign _3383 = _3381 == _3331;
    assign _3384 = ~ _3383;
    assign _3375 = ~ g_rx_push;
    assign _3372 = _2729 == _2793;
    assign _3373 = ~ _3372;
    assign _3369 = _2402 | _1134;
    assign _3366 = ~ _2710;
    assign _3367 = _3236 & _3366;
    assign _3368 = _3367 & _512;
    assign _3370 = _3368 & _3369;
    assign _3374 = _3370 & _3373;
    assign _3376 = _3374 & _3375;
    assign _3313 = _516 ? _3312 : _1049;
    assign _3364 = _3361 & _3313;
    assign _3365 = _3363 | _3364;
    assign _3377 = _3365 | _3376;
    assign _3378 = _3377 | _67;
    assign _3385 = _3378 & _3384;
    assign _3388 = _3385 ? _3387 : _3381;
    assign _3390 = _34 ? _1870 : _3388;
    assign _30 = _3390;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3381 <= _1870;
        else
            _3381 <= _30;
    end
    assign _3417 = _3411 + _3335;
    assign _3413 = _3411 == _3331;
    assign _3414 = ~ _3413;
    assign _3407 = _3404 & _1049;
    assign _3408 = _3406 | _3407;
    assign _3415 = _3408 & _3414;
    assign _3418 = _3415 ? _3417 : _3411;
    assign _3420 = _34 ? _1870 : _3418;
    assign _31 = _3420;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3411 <= _1870;
        else
            _3411 <= _31;
    end
    assign _3432 = _3426 + _3335;
    assign _3428 = _3426 == _3331;
    assign _3429 = ~ _3428;
    assign _3430 = _3423 & _3429;
    assign _3433 = _3430 ? _3432 : _3426;
    assign _3435 = _34 ? _1870 : _3433;
    assign _32 = _3435;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3426 <= _1870;
        else
            _3426 <= _32;
    end
    assign _3476 = _3470 + _3335;
    assign _3472 = _3470 == _3331;
    assign _3473 = ~ _3472;
    assign _3467 = f_cov_drop | _3466;
    assign _3474 = _3467 & _3473;
    assign _3477 = _3474 ? _3476 : _3470;
    assign _34 = host_drop_clear;
    assign _3479 = _34 ? _1870 : _3477;
    assign _35 = _3479;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3470 <= _1870;
        else
            _3470 <= _35;
    end
    assign _3480 = { _3470,
                     _3426,
                     _3411,
                     _3381,
                     _3330 };
    assign _3640 = _179 == _1870;
    assign _3641 = ~ _3640;
    assign _3638 = _269 == _1907;
    assign _3642 = _3638 & _3641;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3632 <= _1870;
        else
            _3632 <= _184;
    end
    assign _3623 = _184 & _37;
    assign _3624 = ~ _3623;
    assign _3625 = f_poe & _3624;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3628 <= _1870;
        else
            _3628 <= _3625;
    end
    assign _3610 = ~ _184;
    assign _37 = _3593;
    assign _3611 = _37 & _3610;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3614 <= _1870;
        else
            _3614 <= _3611;
    end
    assign _3629 = _3614 & _3628;
    assign _3633 = _3629 & _3632;
    assign _3635 = _3633 == _1870;
    assign _3636 = ~ _3635;
    assign _3607 = _2782 < f_beat;
    assign _3608 = f_in_fetch & _3607;
    assign _3605 = _615 == _2031;
    assign _3609 = _3605 | _3608;
    assign _3601 = f_rx_used < f_rx_rc;
    assign _3599 = 6'b100000;
    assign _3600 = _3599 < f_rx_used;
    assign _3602 = _3600 | _3601;
    assign _3598 = _3599 < _518;
    assign _3603 = _3598 | _3602;
    assign f_trip_now = { _3603,
                          _3609,
                          _3636,
                          _3642 };
    assign _3644 = trip_r | f_trip_now;
    assign _3646 = _60 ? _2764 : _3644;
    assign _38 = _3646;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            trip_r <= _2764;
        else
            trip_r <= _38;
    end
    assign _3679 = 32'b00000000000000000000000000000000;
    assign _3855 = 32'b00000000010000000000000000000111;
    assign _3853 = _3849[31:31];
    assign _3856 = _3853 ? _3855 : _3679;
    assign _3845 = _3841[31:31];
    assign _3848 = _3845 ? _3855 : _3679;
    assign _3837 = _3833[31:31];
    assign _3840 = _3837 ? _3855 : _3679;
    assign _3829 = _3825[31:31];
    assign _3832 = _3829 ? _3855 : _3679;
    assign _3821 = _3817[31:31];
    assign _3824 = _3821 ? _3855 : _3679;
    assign _3813 = _3809[31:31];
    assign _3816 = _3813 ? _3855 : _3679;
    assign _3805 = _3801[31:31];
    assign _3808 = _3805 ? _3855 : _3679;
    assign _3797 = _3793[31:31];
    assign _3800 = _3797 ? _3855 : _3679;
    assign _3789 = _3785[31:31];
    assign _3792 = _3789 ? _3855 : _3679;
    assign _3781 = _3777[31:31];
    assign _3784 = _3781 ? _3855 : _3679;
    assign _3773 = _3769[31:31];
    assign _3776 = _3773 ? _3855 : _3679;
    assign _3765 = _3761[31:31];
    assign _3768 = _3765 ? _3855 : _3679;
    assign _3757 = _3753[31:31];
    assign _3760 = _3757 ? _3855 : _3679;
    assign _3749 = _3745[31:31];
    assign _3752 = _3749 ? _3855 : _3679;
    assign _3741 = _3737[31:31];
    assign _3744 = _3741 ? _3855 : _3679;
    assign _3733 = _3729[31:31];
    assign _3736 = _3733 ? _3855 : _3679;
    assign _3725 = _3721[31:31];
    assign _3728 = _3725 ? _3855 : _3679;
    assign _3717 = _3713[31:31];
    assign _3720 = _3717 ? _3855 : _3679;
    assign _3709 = _3705[31:31];
    assign _3712 = _3709 ? _3855 : _3679;
    assign _3701 = _3697[31:31];
    assign _3704 = _3701 ? _3855 : _3679;
    assign _3695 = 12'b000000000000;
    assign _3693 = _156[7:0];
    assign _3692 = _156[15:10];
    assign _3690 = { _3653,
                     _3653 };
    assign _3691 = _3689 & _3690;
    assign _3694 = { _3653,
                     _3676,
                     _3686,
                     _3691,
                     _3692,
                     _3693 };
    assign _3696 = { _3694,
                     _3695 };
    assign _3697 = _3680 ^ _3696;
    assign _3698 = _3697[30:0];
    assign _3700 = { _3698,
                     _2759 };
    assign _3705 = _3700 ^ _3704;
    assign _3706 = _3705[30:0];
    assign _3708 = { _3706,
                     _2759 };
    assign _3713 = _3708 ^ _3712;
    assign _3714 = _3713[30:0];
    assign _3716 = { _3714,
                     _2759 };
    assign _3721 = _3716 ^ _3720;
    assign _3722 = _3721[30:0];
    assign _3724 = { _3722,
                     _2759 };
    assign _3729 = _3724 ^ _3728;
    assign _3730 = _3729[30:0];
    assign _3732 = { _3730,
                     _2759 };
    assign _3737 = _3732 ^ _3736;
    assign _3738 = _3737[30:0];
    assign _3740 = { _3738,
                     _2759 };
    assign _3745 = _3740 ^ _3744;
    assign _3746 = _3745[30:0];
    assign _3748 = { _3746,
                     _2759 };
    assign _3753 = _3748 ^ _3752;
    assign _3754 = _3753[30:0];
    assign _3756 = { _3754,
                     _2759 };
    assign _3761 = _3756 ^ _3760;
    assign _3762 = _3761[30:0];
    assign _3764 = { _3762,
                     _2759 };
    assign _3769 = _3764 ^ _3768;
    assign _3770 = _3769[30:0];
    assign _3772 = { _3770,
                     _2759 };
    assign _3777 = _3772 ^ _3776;
    assign _3778 = _3777[30:0];
    assign _3780 = { _3778,
                     _2759 };
    assign _3785 = _3780 ^ _3784;
    assign _3786 = _3785[30:0];
    assign _3788 = { _3786,
                     _2759 };
    assign _3793 = _3788 ^ _3792;
    assign _3794 = _3793[30:0];
    assign _3796 = { _3794,
                     _2759 };
    assign _3801 = _3796 ^ _3800;
    assign _3802 = _3801[30:0];
    assign _3804 = { _3802,
                     _2759 };
    assign _3809 = _3804 ^ _3808;
    assign _3810 = _3809[30:0];
    assign _3812 = { _3810,
                     _2759 };
    assign _3817 = _3812 ^ _3816;
    assign _3818 = _3817[30:0];
    assign _3820 = { _3818,
                     _2759 };
    assign _3825 = _3820 ^ _3824;
    assign _3826 = _3825[30:0];
    assign _3828 = { _3826,
                     _2759 };
    assign _3833 = _3828 ^ _3832;
    assign _3834 = _3833[30:0];
    assign _3836 = { _3834,
                     _2759 };
    assign _3841 = _3836 ^ _3840;
    assign _3842 = _3841[30:0];
    assign _3844 = { _3842,
                     _2759 };
    assign _3849 = _3844 ^ _3848;
    assign _3850 = _3849[30:0];
    assign _3852 = { _3850,
                     _2759 };
    assign _3857 = _3852 ^ _3856;
    assign _3677 = _3653 | _3676;
    assign _3858 = _3677 ? _3857 : _3680;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3649 <= _2759;
        else
            _3649 <= f_start_ok;
    end
    assign _3650 = f_start_ok | _3649;
    assign _3860 = _3650 ? _3679 : _3858;
    assign _40 = _3860;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3680 <= _3679;
        else
            _3680 <= _40;
    end
    assign _2619 = _2589 & _2618;
    assign _2631 = _2619 & _2630;
    assign _2261 = _2231 & _2260;
    assign _2273 = _2261 & _2272;
    assign _3866 = _2273 | _2631;
    assign _3865 = _3864 & f_tx_empty;
    assign _3867 = _3865 | _3866;
    assign _3872 = _3867 ? _2802 : _3870;
    assign _3874 = _60 ? _2759 : _3872;
    assign _42 = _3874;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3870 <= _2759;
        else
            _3870 <= _42;
    end
    assign _3890 = _3864 & _3889;
    assign _3895 = _3890 ? _2802 : _3893;
    assign _3897 = _60 ? _2759 : _3895;
    assign _44 = _3897;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3893 <= _2759;
        else
            _3893 <= _44;
    end
    assign _3898 = { _2999,
                     _2959 };
    assign _3974 = _3970 ? _3962 : _3973;
    assign _3976 = _60 ? _2793 : _3974;
    assign _49 = _3976;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3973 <= _2793;
        else
            _3973 <= _49;
    end
    assign _3969 = ~ _3968;
    assign _3959 = _3903 ? _2791 : _2788;
    assign _3956 = _3926 ? _2786 : _2782;
    assign _3960 = _3921 ? _3959 : _3956;
    assign _3952 = _3938 ? _2780 : _1993;
    assign _3953 = _3940 ? _3952 : _2003;
    assign _3961 = _3934 ? _3960 : _3953;
    assign _3939 = _346 & _516;
    assign _3935 = _586 | _88;
    assign _3936 = _3935 | _54;
    assign _3937 = _3936 | _331;
    assign _3938 = f_sweeping & _3937;
    assign _3940 = _3938 | _3939;
    assign _3946 = _3940 | _3945;
    assign _3928 = _200 & _198;
    assign _3929 = ~ _3928;
    assign _3927 = f_image_valid & _2879;
    assign _3930 = _3927 & _3929;
    assign _3931 = ~ _3930;
    assign _3932 = _621 & _3931;
    assign _3924 = _52[1:1];
    assign _3925 = _3924 & _2999;
    assign _52 = host_lane_we;
    assign _3922 = _52[0:0];
    assign _3923 = _3922 & _2959;
    assign _3926 = _3923 | _3925;
    assign _3933 = _3926 | _3932;
    assign _3915 = _88 | _54;
    assign _3919 = _3915 & f_tw_v;
    assign _3911 = f_s1_v | f_s2_v;
    assign _3912 = _3911 | f_wt_v;
    assign _3907 = _88 & _2857;
    assign _3913 = _3907 & _3912;
    assign _3905 = ~ _2857;
    assign _54 = host_cov_re;
    assign _3904 = _88 | _54;
    assign _3906 = _3904 & _3905;
    assign _3914 = _3906 | _3913;
    assign _3920 = _3914 | _3919;
    assign _3902 = ~ _2857;
    assign _56 = host_two_we;
    assign _58 = host_tbl_we;
    assign _3899 = _586 | _450;
    assign _3900 = _3899 | _58;
    assign _3901 = _3900 | _56;
    assign _3903 = _3901 & _3902;
    assign _3921 = _3903 | _3920;
    assign _3934 = _3921 | _3933;
    assign _3947 = _3934 | _3946;
    assign _3962 = _3947 ? _3961 : _2793;
    assign _3964 = _3962 == _2793;
    assign _3965 = ~ _3964;
    assign _3970 = _3965 & _3969;
    assign _3978 = _3970 ? _2802 : _3968;
    assign _60 = host_err_clear;
    assign _3980 = _60 ? _2759 : _3978;
    assign _61 = _3980;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3968 <= _2759;
        else
            _3968 <= _61;
    end
    assign _3988 = _2889 ? _2759 : _3986;
    assign _3465 = ~ _110;
    assign _3464 = _3079 & tr_full;
    assign _3466 = _3464 & _3465;
    assign _3462 = ~ _3461;
    assign f_cov_drop = _3455 & _3462;
    assign _3981 = f_cov_drop | _3466;
    assign _3986 = _3981 ? _2802 : _3984;
    assign _3989 = f_start_ok ? _3988 : _3986;
    assign _63 = _3989;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3984 <= _2759;
        else
            _3984 <= _63;
    end
    assign _3996 = _2889 ? _2759 : _3994;
    assign _3423 = _390 & _3422;
    assign _3994 = _3423 ? _2802 : _3992;
    assign _3997 = f_start_ok ? _3996 : _3994;
    assign _65 = _3997;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3992 <= _2759;
        else
            _3992 <= _65;
    end
    assign _4036 = _2889 ? _2759 : _4034;
    assign _4010 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4010;
    assign _67 = f_pkt_drop1;
    assign _4021 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4021;
    assign _68 = f_pkt_drop0;
    assign _4028 = _68 | _67;
    assign _4026 = _517 & _3312;
    assign _3405 = ~ _3404;
    assign _3398 = f_eng_wait & f_eng_push;
    assign _3406 = _3398 & _3405;
    assign _3362 = ~ _3361;
    assign _3358 = _3342 & _3357;
    assign _3363 = _3358 & _3362;
    assign _4023 = _3363 | _3406;
    assign _69 = _4023;
    assign _4024 = f_rx_push & _1049;
    assign _4025 = _4024 | _69;
    assign _4027 = _4025 | _4026;
    assign _4029 = _4027 | _4028;
    assign _4034 = _4029 ? _2802 : _4032;
    assign _4037 = f_start_ok ? _4036 : _4034;
    assign _70 = _4037;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4032 <= _2759;
        else
            _4032 <= _70;
    end
    assign _4048 = _2889 ? _2759 : _4046;
    assign _4038 = _718[61:61];
    assign _4039 = f_entry_now & _4038;
    assign _4044 = _4039 ? _2802 : _4042;
    assign _74 = host_irq_ack;
    assign _4046 = _74 ? _2759 : _4044;
    assign _4049 = f_start_ok ? _4048 : _4046;
    assign _75 = _4049;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4042 <= _2759;
        else
            _4042 <= _75;
    end
    assign _4090 = _630 & _76;
    assign _4071 = ~ f_slot;
    assign _4059 = f_policy == _2031;
    assign _4061 = _4059 ? _2802 : _77;
    assign _4057 = f_policy == _2847;
    assign _4063 = _4057 ? _2802 : _4061;
    assign _4064 = f_viol_now ? _4063 : _77;
    assign _4065 = _1789 ? _77 : _4064;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4052 <= _2759;
        else
            if (f_slot)
                _4052 <= _78;
    end
    assign _76 = _4052;
    assign _4053 = f_slot ? _76 : _79;
    assign _77 = _4053;
    assign _4055 = _615 == _2822;
    assign _4066 = _4055 ? _4065 : _77;
    assign _4068 = f_start_ok ? _2759 : _4066;
    assign _78 = _4068;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4072 <= _2759;
        else
            if (_4071)
                _4072 <= _78;
    end
    assign _79 = _4072;
    assign _4087 = ~ _4086;
    assign _81 = host_tx_wm;
    assign _4080 = { gnd,
                     _81 };
    assign _4081 = _4080 < _518;
    assign _4082 = ~ _4081;
    assign _83 = host_tx_wm_en;
    assign _4083 = _83 & _4082;
    assign _4075 = 5'b00001;
    assign _4073 = 5'b00000;
    assign _85 = host_rx_wm;
    assign _4074 = _85 == _4073;
    assign _4076 = _4074 ? _4075 : _85;
    assign _4077 = { gnd,
                     _4076 };
    assign _4078 = f_rx_rc < _4077;
    assign _4079 = ~ _4078;
    assign _4084 = _4079 | _4083;
    assign _4088 = _4084 | _4087;
    assign _4089 = _4088 | _79;
    assign _4091 = _4089 | _4090;
    assign _4092 = _4091 | _4042;
    assign _4256 = ~ f_tw_v;
    assign _4254 = ~ f_host_cov_we;
    assign _4253 = ~ f_s2_v;
    assign _4255 = _4253 & _4254;
    assign _4257 = _4255 & _4256;
    assign _4245 = ~ f_sweeping;
    assign _4243 = ~ f_tw_v;
    assign _4241 = ~ f_wt_v;
    assign _4239 = ~ f_s1_v;
    assign _4237 = ~ f_s2_v;
    assign _88 = host_cov_we;
    assign _4236 = _88 & _2857;
    assign _4238 = _4236 & _4237;
    assign _4240 = _4238 & _4239;
    assign _4242 = _4240 & _4241;
    assign _4244 = _4242 & _4243;
    assign f_host_cov_we = _4244 & _4245;
    assign _4247 = f_s2_v | f_host_cov_we;
    assign _4248 = _4247 | f_tw_v;
    assign _4094 = 24'b000000000000000000000000;
    assign _4097 = f_tr_first ? _4094 : f_tr_gap;
    assign _4098 = _3093 ? _4097 : _4095;
    assign _89 = _4098;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4095 <= _4094;
        else
            _4095 <= _89;
    end
    assign _4234 = { _4095,
                     _667 };
    assign _4228 = _119[11:0];
    assign _4225 = _4218 < _4215;
    assign _4226 = f_s2_two & _4225;
    assign _4227 = _4226 ? _4215 : _4218;
    assign _4229 = _4227 < _4228;
    assign _4230 = _4229 ? _4228 : _4227;
    assign _4231 = _4211 ? _4227 : _4230;
    assign _4140 = 12'b111111111111;
    assign _4137 = _4135[11:0];
    assign _4134 = 13'b0000000000000;
    assign _4131 = 10'b0000000000;
    assign _4132 = { _4131,
                     _4128 };
    assign _4133 = _4124 - _4132;
    assign _4103 = f_wt_d[2:0];
    assign _4104 = _3459 ? _4103 : _4099;
    assign _90 = _4104;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4128 <= _2793;
        else
            _4128 <= _90;
    end
    assign _4129 = { _4131,
                     _4128 };
    assign _4112 = f_wt_d[16:4];
    assign _4110 = 13'b1111111111111;
    assign _4109 = _4107[12:0];
    assign _4105 = 16'b0001111111111111;
    assign _4108 = _4105 < _4107;
    assign _4111 = _4108 ? _4110 : _4109;
    assign _4113 = _3459 ? _4112 : _4111;
    assign _91 = _4113;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4124 <= _4134;
        else
            _4124 <= _91;
    end
    assign _4130 = _4124 < _4129;
    assign _4135 = _4130 ? _4134 : _4133;
    assign _4121 = 13'b0111111111111;
    assign _4136 = _4121 < _4135;
    assign _4139 = _4136 ? _4140 : _4137;
    assign _4116 = f_wt_d[3:3];
    assign _4114 = 16'b1111111111111111;
    assign _4115 = _4107 == _4114;
    assign _4117 = _3459 ? _4116 : _4115;
    assign _92 = _4117;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4120 <= _2759;
        else
            _4120 <= _92;
    end
    assign _4141 = _4120 ? _4140 : _4139;
    assign _93 = _4141;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4218 <= _3695;
        else
            _4218 <= _93;
    end
    assign _4144 = _4107[11:0];
    assign _4142 = 16'b0000111111111111;
    assign _4143 = _4142 < _4107;
    assign _4146 = _4143 ? _4140 : _4144;
    assign _94 = _4146;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4215 <= _3695;
        else
            _4215 <= _94;
    end
    assign _4219 = _4215 < _4218;
    assign _4220 = f_s2_two & _4219;
    assign _4221 = _4220 ? _4215 : _4218;
    assign _4212 = _119[23:12];
    assign _4222 = _4212 < _4221;
    assign _4223 = _4222 ? _4212 : _4221;
    assign _4211 = _4195 == _1870;
    assign _4224 = _4211 ? _4221 : _4223;
    assign _4207 = _4205[7:0];
    assign _95 = _3448;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s2_two <= _2759;
        else
            f_s2_two <= _95;
    end
    assign _4203 = f_s2_two ? _2822 : _1907;
    assign _4197 = 7'b0000000;
    assign _4204 = { _4197,
                     _4203 };
    assign _4195 = _119[31:24];
    assign _4196 = { gnd,
                     _4195 };
    assign _4205 = _4196 + _4204;
    assign _4206 = _4205[8:8];
    assign _4209 = _4206 ? _3331 : _4207;
    assign _4232 = { _4209,
                     _4224,
                     _4231 };
    assign _97 = host_cov_wdata;
    assign _4233 = f_s2_v ? _4232 : _97;
    assign _4235 = f_tw_v ? _4234 : _4233;
    always @(posedge _625) begin
        if (_4248)
            _4249[_4194] <= _4235;
    end
    assign _98 = _3104;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4193 <= _1870;
        else
            _4193 <= _98;
    end
    assign _99 = f_s1_addr;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s2_addr <= _1870;
        else
            f_s2_addr <= _99;
    end
    assign _101 = host_cov_addr;
    assign _4186 = f_s1_v ? f_s1_addr : _101;
    assign _4162 = ~ f_s1_v;
    assign _4158 = ~ _3459;
    assign _4159 = f_wt_v & _4158;
    assign _3457 = ~ f_wt_v;
    assign _3460 = _3457 | _3459;
    assign _103 = host_cov_wait;
    assign _3454 = f_s1_v | f_wt_v;
    assign _4101 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _4099 = f_adjage0;
        1:
            _4099 = f_adjage1;
        2:
            _4099 = f_adjage2;
        default:
            _4099 = f_adjage3;
        endcase
    end
    assign _4153 = _4107 == _4114;
    assign _4149 = _4107[12:0];
    always @* begin
        case (f_winner)
        0:
            _4106 = _685;
        1:
            _4106 = _1298;
        2:
            _4106 = _1467;
        default:
            _4106 = _1636;
        endcase
    end
    always @* begin
        case (_4106)
        0:
            _4107 = f_clk0;
        1:
            _4107 = _597;
        2:
            _4107 = _273;
        default:
            _4107 = _273;
        endcase
    end
    assign _4148 = _4105 < _4107;
    assign _4151 = _4148 ? _4110 : _4149;
    assign _4154 = { f_cov_addr,
                     _4151,
                     _4153,
                     _4099 };
    assign _4155 = _3461 ? _4154 : f_wt_d;
    assign _104 = _4155;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_wt_d <= _4101;
        else
            f_wt_d <= _104;
    end
    assign _4156 = f_wt_d[24:17];
    assign _3458 = ~ f_s1_v;
    assign _3459 = f_wt_v & _3458;
    assign _4157 = _3459 ? _4156 : f_cov_addr;
    assign _105 = _4157;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s1_addr <= _1870;
        else
            f_s1_addr <= _105;
    end
    assign f_cov_addr = { _315,
                          f_winner };
    assign _3447 = f_cov_addr == f_s1_addr;
    assign _3442 = f_cov_fire & f_s1_v;
    assign _3448 = _3442 & _3447;
    assign _3449 = ~ _3448;
    assign _3450 = f_cov_fire & _3449;
    assign _3455 = _3450 & _3454;
    assign _3456 = _3455 & _103;
    assign _3461 = _3456 & _3460;
    assign _4160 = _3461 | _4159;
    assign _106 = _4160;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_wt_v <= _2759;
        else
            f_wt_v <= _106;
    end
    assign _3437 = ~ f_tr_on;
    assign _3436 = _1789 & _198;
    assign f_cov_fire = _3436 & _3437;
    assign _4161 = f_cov_fire | f_wt_v;
    assign _4163 = _4161 & _4162;
    assign _107 = _4163;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s1_v <= _2759;
        else
            f_s1_v <= _107;
    end
    assign _108 = f_s1_v;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s2_v <= _2759;
        else
            f_s2_v <= _108;
    end
    assign _4190 = f_s2_v ? f_s2_addr : _4186;
    assign _110 = host_trace_wrap;
    assign _4165 = _3104 + _3335;
    assign _4166 = _3093 ? _4165 : _3104;
    assign _4168 = _2889 ? _1870 : _4166;
    assign _111 = _4168;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3104 <= _1870;
        else
            _3104 <= _111;
    end
    assign _4170 = _3104 == _3331;
    assign _4172 = _4170 ? _2802 : tr_full;
    assign _4173 = _3093 ? _4172 : tr_full;
    assign _4175 = _2889 ? _2759 : _4173;
    assign _112 = _4175;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            tr_full <= _2759;
        else
            tr_full <= _112;
    end
    assign _3091 = ~ tr_full;
    assign _3092 = _3091 | _110;
    assign _3084 = 24'b111111111111111111111111;
    assign _4178 = 24'b000000000000000000000001;
    assign _4177 = f_tr_gap + _4178;
    assign _4179 = _3087 ? _4178 : _4177;
    assign _4180 = _3068 ? _4179 : f_tr_gap;
    assign _113 = _4180;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tr_gap <= _4094;
        else
            f_tr_gap <= _113;
    end
    assign _3085 = f_tr_gap == _3084;
    assign _115 = host_trace_mask;
    assign _3074 = f_pins_s ^ _667;
    assign _3075 = _3074 & _115;
    assign _3077 = _3075 == _1870;
    assign _3078 = ~ _3077;
    assign _3072 = ~ f_tr_first;
    assign _3073 = _3068 & _3072;
    assign _3079 = _3073 & _3078;
    assign _4182 = _3068 ? _2759 : f_tr_first;
    assign _4184 = _2889 ? _2802 : _4182;
    assign _116 = _4184;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tr_first <= _2759;
        else
            f_tr_first <= _116;
    end
    assign _3080 = f_tr_first | _3079;
    assign _3086 = _3080 | _3085;
    assign _3067 = ~ _2857;
    assign _4185 = _2889 ? _200 : f_tr_on;
    assign _117 = _4185;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tr_on <= _2759;
        else
            f_tr_on <= _117;
    end
    assign _3068 = f_tr_on & _3067;
    assign _3087 = _3068 & _3086;
    assign _3093 = _3087 & _3092;
    assign _118 = _3093;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tw_v <= _2759;
        else
            f_tw_v <= _118;
    end
    assign _4194 = f_tw_v ? _4193 : _4190;
    assign _4250 = _4249[_4194];
    always @(posedge _625) begin
        if (_4257)
            _4258 <= _4250;
    end
    assign _119 = _4258;
    assign _4259 = ~ f_sweeping;
    assign _4260 = _2857 & _4259;
    assign _4262 = _4260 ? _119 : _3679;
    assign _4850 = _4267 == _2031;
    assign _4851 = _4264 & _4850;
    assign _4848 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4852 <= _4848;
        else
            if (_4851)
                _4852 <= _156;
    end
    assign _4844 = _4267 == _2822;
    assign _4845 = _4264 & _4844;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4846 <= _4848;
        else
            if (_4845)
                _4846 <= _156;
    end
    assign _4838 = _4267 == _1907;
    assign _4839 = _4264 & _4838;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4840 <= _4848;
        else
            if (_4839)
                _4840 <= _156;
    end
    assign _4269 = _4267 + _1907;
    assign _4270 = _4264 ? _4269 : _4267;
    assign _122 = _4270;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4267 <= _2847;
        else
            _4267 <= _122;
    end
    assign _4832 = _4267 == _2847;
    assign _4833 = _4264 & _4832;
    assign _4805 = _4692 - _4800;
    assign _4278 = 28'b0000000000000000000000000000;
    assign _4280 = 28'b0000000000000000000000000001;
    assign _4281 = ts_hi_m1_n - _4280;
    assign _4274 = ts_reg[3:0];
    assign _4276 = _4274 == _3041;
    assign _4282 = _4276 ? _4281 : ts_hi_m1_n;
    assign _123 = _4282;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            ts_hi_m1_n <= _4278;
        else
            ts_hi_m1_n <= _123;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4802 = ts_reg[31:4];
    assign _4799 = { _4797,
                     gnd };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4307 <= _2793;
        else
            _4307 <= _4304;
    end
    assign _4297 = _125 + _2791;
    assign _4293 = _125 == _2003;
    assign _4294 = ~ _4293;
    assign _4291 = _209[0:0];
    assign _4295 = _4291 & _4294;
    assign _4298 = _4295 ? _4297 : _125;
    assign _4288 = _209[0:0];
    assign _4289 = ~ _4288;
    assign _4286 = f_changed[0:0];
    assign _4285 = f_chg_now[0:0];
    assign _4287 = _4285 & _4286;
    assign _4290 = _4287 & _4289;
    assign _4300 = _4290 ? _2791 : _4298;
    assign _4284 = _615 == _1907;
    assign _4301 = _4284 ? _4300 : _125;
    assign _124 = _4301;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4304 <= _2793;
        else
            _4304 <= _124;
    end
    assign _4308 = _630 ? _4307 : _4304;
    assign _125 = _4308;
    assign _4790 = _209[0:0];
    assign _4792 = _4790 ? _125 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4332 <= _2793;
        else
            _4332 <= _4329;
    end
    assign _4322 = _127 + _2791;
    assign _4318 = _127 == _2003;
    assign _4319 = ~ _4318;
    assign _4316 = _209[1:1];
    assign _4320 = _4316 & _4319;
    assign _4323 = _4320 ? _4322 : _127;
    assign _4313 = _209[1:1];
    assign _4314 = ~ _4313;
    assign _4311 = f_changed[1:1];
    assign _4310 = f_chg_now[1:1];
    assign _4312 = _4310 & _4311;
    assign _4315 = _4312 & _4314;
    assign _4325 = _4315 ? _2791 : _4323;
    assign _4309 = _615 == _1907;
    assign _4326 = _4309 ? _4325 : _127;
    assign _126 = _4326;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4329 <= _2793;
        else
            _4329 <= _126;
    end
    assign _4333 = _630 ? _4332 : _4329;
    assign _127 = _4333;
    assign _4787 = _209[1:1];
    assign _4789 = _4787 ? _127 : _2793;
    assign _4793 = _4749 ? _4792 : _4789;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4357 <= _2793;
        else
            _4357 <= _4354;
    end
    assign _4347 = _129 + _2791;
    assign _4343 = _129 == _2003;
    assign _4344 = ~ _4343;
    assign _4341 = _209[2:2];
    assign _4345 = _4341 & _4344;
    assign _4348 = _4345 ? _4347 : _129;
    assign _4338 = _209[2:2];
    assign _4339 = ~ _4338;
    assign _4336 = f_changed[2:2];
    assign _4335 = f_chg_now[2:2];
    assign _4337 = _4335 & _4336;
    assign _4340 = _4337 & _4339;
    assign _4350 = _4340 ? _2791 : _4348;
    assign _4334 = _615 == _1907;
    assign _4351 = _4334 ? _4350 : _129;
    assign _128 = _4351;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4354 <= _2793;
        else
            _4354 <= _128;
    end
    assign _4358 = _630 ? _4357 : _4354;
    assign _129 = _4358;
    assign _4783 = _209[2:2];
    assign _4785 = _4783 ? _129 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4382 <= _2793;
        else
            _4382 <= _4379;
    end
    assign _4372 = _131 + _2791;
    assign _4368 = _131 == _2003;
    assign _4369 = ~ _4368;
    assign _4366 = _209[3:3];
    assign _4370 = _4366 & _4369;
    assign _4373 = _4370 ? _4372 : _131;
    assign _4363 = _209[3:3];
    assign _4364 = ~ _4363;
    assign _4361 = f_changed[3:3];
    assign _4360 = f_chg_now[3:3];
    assign _4362 = _4360 & _4361;
    assign _4365 = _4362 & _4364;
    assign _4375 = _4365 ? _2791 : _4373;
    assign _4359 = _615 == _1907;
    assign _4376 = _4359 ? _4375 : _131;
    assign _130 = _4376;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4379 <= _2793;
        else
            _4379 <= _130;
    end
    assign _4383 = _630 ? _4382 : _4379;
    assign _131 = _4383;
    assign _4780 = _209[3:3];
    assign _4782 = _4780 ? _131 : _2793;
    assign _4786 = _4752 ? _4785 : _4782;
    assign _4794 = _4751 ? _4793 : _4786;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4407 <= _2793;
        else
            _4407 <= _4404;
    end
    assign _4397 = _133 + _2791;
    assign _4393 = _133 == _2003;
    assign _4394 = ~ _4393;
    assign _4391 = _209[4:4];
    assign _4395 = _4391 & _4394;
    assign _4398 = _4395 ? _4397 : _133;
    assign _4388 = _209[4:4];
    assign _4389 = ~ _4388;
    assign _4386 = f_changed[4:4];
    assign _4385 = f_chg_now[4:4];
    assign _4387 = _4385 & _4386;
    assign _4390 = _4387 & _4389;
    assign _4400 = _4390 ? _2791 : _4398;
    assign _4384 = _615 == _1907;
    assign _4401 = _4384 ? _4400 : _133;
    assign _132 = _4401;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4404 <= _2793;
        else
            _4404 <= _132;
    end
    assign _4408 = _630 ? _4407 : _4404;
    assign _133 = _4408;
    assign _4775 = _209[4:4];
    assign _4777 = _4775 ? _133 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4432 <= _2793;
        else
            _4432 <= _4429;
    end
    assign _4422 = _135 + _2791;
    assign _4418 = _135 == _2003;
    assign _4419 = ~ _4418;
    assign _4416 = _209[5:5];
    assign _4420 = _4416 & _4419;
    assign _4423 = _4420 ? _4422 : _135;
    assign _4413 = _209[5:5];
    assign _4414 = ~ _4413;
    assign _4411 = f_changed[5:5];
    assign _4410 = f_chg_now[5:5];
    assign _4412 = _4410 & _4411;
    assign _4415 = _4412 & _4414;
    assign _4425 = _4415 ? _2791 : _4423;
    assign _4409 = _615 == _1907;
    assign _4426 = _4409 ? _4425 : _135;
    assign _134 = _4426;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4429 <= _2793;
        else
            _4429 <= _134;
    end
    assign _4433 = _630 ? _4432 : _4429;
    assign _135 = _4433;
    assign _4772 = _209[5:5];
    assign _4774 = _4772 ? _135 : _2793;
    assign _4778 = _4756 ? _4777 : _4774;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4457 <= _2793;
        else
            _4457 <= _4454;
    end
    assign _4447 = _137 + _2791;
    assign _4443 = _137 == _2003;
    assign _4444 = ~ _4443;
    assign _4441 = _209[6:6];
    assign _4445 = _4441 & _4444;
    assign _4448 = _4445 ? _4447 : _137;
    assign _4438 = _209[6:6];
    assign _4439 = ~ _4438;
    assign _4436 = f_changed[6:6];
    assign _4435 = f_chg_now[6:6];
    assign _4437 = _4435 & _4436;
    assign _4440 = _4437 & _4439;
    assign _4450 = _4440 ? _2791 : _4448;
    assign _4434 = _615 == _1907;
    assign _4451 = _4434 ? _4450 : _137;
    assign _136 = _4451;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4454 <= _2793;
        else
            _4454 <= _136;
    end
    assign _4458 = _630 ? _4457 : _4454;
    assign _137 = _4458;
    assign _4768 = _209[6:6];
    assign _4770 = _4768 ? _137 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4482 <= _2793;
        else
            _4482 <= _4479;
    end
    assign _4472 = _139 + _2791;
    assign _4468 = _139 == _2003;
    assign _4469 = ~ _4468;
    assign _4466 = _209[7:7];
    assign _4470 = _4466 & _4469;
    assign _4473 = _4470 ? _4472 : _139;
    assign _4463 = _209[7:7];
    assign _4464 = ~ _4463;
    assign _4461 = f_changed[7:7];
    assign _4460 = f_chg_now[7:7];
    assign _4462 = _4460 & _4461;
    assign _4465 = _4462 & _4464;
    assign _4475 = _4465 ? _2791 : _4473;
    assign _4459 = _615 == _1907;
    assign _4476 = _4459 ? _4475 : _139;
    assign _138 = _4476;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4479 <= _2793;
        else
            _4479 <= _138;
    end
    assign _4483 = _630 ? _4482 : _4479;
    assign _139 = _4483;
    assign _4765 = _209[7:7];
    assign _4767 = _4765 ? _139 : _2793;
    assign _4771 = _4759 ? _4770 : _4767;
    assign _4779 = _4758 ? _4778 : _4771;
    assign _4795 = _4755 ? _4794 : _4779;
    assign _4760 = _1272[7:7];
    assign _4759 = _1272[6:6];
    assign _4761 = _4759 | _4760;
    assign _4757 = _1272[5:5];
    assign _4756 = _1272[4:4];
    assign _4758 = _4756 | _4757;
    assign _4762 = _4758 | _4761;
    assign _4753 = _1272[3:3];
    assign _4752 = _1272[2:2];
    assign _4754 = _4752 | _4753;
    assign _4750 = _1272[1:1];
    assign _4749 = _1272[0:0];
    assign _4751 = _4749 | _4750;
    assign _4755 = _4751 | _4754;
    assign _4763 = _4755 | _4762;
    assign _4796 = _4763 ? _4795 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4508 <= _2793;
        else
            _4508 <= _4505;
    end
    assign _4498 = _141 + _2791;
    assign _4494 = _141 == _2003;
    assign _4495 = ~ _4494;
    assign _4492 = f_changed[0:0];
    assign _4496 = _4492 & _4495;
    assign _4499 = _4496 ? _4498 : _141;
    assign _4489 = f_changed[0:0];
    assign _4490 = ~ _4489;
    assign _4488 = f_chg_now[0:0];
    assign _4491 = _4488 & _4490;
    assign _4501 = _4491 ? _2791 : _4499;
    assign _4485 = _615 == _2822;
    assign _4487 = _4485 ? _2793 : _141;
    assign _4484 = _615 == _1907;
    assign _4502 = _4484 ? _4501 : _4487;
    assign _140 = _4502;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4505 <= _2793;
        else
            _4505 <= _140;
    end
    assign _4509 = _630 ? _4508 : _4505;
    assign _141 = _4509;
    assign _4738 = f_watch[0:0];
    assign _4737 = f_changed[0:0];
    assign _4739 = _4737 & _4738;
    assign _4741 = _4739 ? _141 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4534 <= _2793;
        else
            _4534 <= _4531;
    end
    assign _4524 = _143 + _2791;
    assign _4520 = _143 == _2003;
    assign _4521 = ~ _4520;
    assign _4518 = f_changed[1:1];
    assign _4522 = _4518 & _4521;
    assign _4525 = _4522 ? _4524 : _143;
    assign _4515 = f_changed[1:1];
    assign _4516 = ~ _4515;
    assign _4514 = f_chg_now[1:1];
    assign _4517 = _4514 & _4516;
    assign _4527 = _4517 ? _2791 : _4525;
    assign _4511 = _615 == _2822;
    assign _4513 = _4511 ? _2793 : _143;
    assign _4510 = _615 == _1907;
    assign _4528 = _4510 ? _4527 : _4513;
    assign _142 = _4528;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4531 <= _2793;
        else
            _4531 <= _142;
    end
    assign _4535 = _630 ? _4534 : _4531;
    assign _143 = _4535;
    assign _4733 = f_watch[1:1];
    assign _4732 = f_changed[1:1];
    assign _4734 = _4732 & _4733;
    assign _4736 = _4734 ? _143 : _2793;
    assign _4742 = _4736 < _4741;
    assign _4743 = _4742 ? _4741 : _4736;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4560 <= _2793;
        else
            _4560 <= _4557;
    end
    assign _4550 = _145 + _2791;
    assign _4546 = _145 == _2003;
    assign _4547 = ~ _4546;
    assign _4544 = f_changed[2:2];
    assign _4548 = _4544 & _4547;
    assign _4551 = _4548 ? _4550 : _145;
    assign _4541 = f_changed[2:2];
    assign _4542 = ~ _4541;
    assign _4540 = f_chg_now[2:2];
    assign _4543 = _4540 & _4542;
    assign _4553 = _4543 ? _2791 : _4551;
    assign _4537 = _615 == _2822;
    assign _4539 = _4537 ? _2793 : _145;
    assign _4536 = _615 == _1907;
    assign _4554 = _4536 ? _4553 : _4539;
    assign _144 = _4554;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4557 <= _2793;
        else
            _4557 <= _144;
    end
    assign _4561 = _630 ? _4560 : _4557;
    assign _145 = _4561;
    assign _4726 = f_watch[2:2];
    assign _4725 = f_changed[2:2];
    assign _4727 = _4725 & _4726;
    assign _4729 = _4727 ? _145 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4586 <= _2793;
        else
            _4586 <= _4583;
    end
    assign _4576 = _147 + _2791;
    assign _4572 = _147 == _2003;
    assign _4573 = ~ _4572;
    assign _4570 = f_changed[3:3];
    assign _4574 = _4570 & _4573;
    assign _4577 = _4574 ? _4576 : _147;
    assign _4567 = f_changed[3:3];
    assign _4568 = ~ _4567;
    assign _4566 = f_chg_now[3:3];
    assign _4569 = _4566 & _4568;
    assign _4579 = _4569 ? _2791 : _4577;
    assign _4563 = _615 == _2822;
    assign _4565 = _4563 ? _2793 : _147;
    assign _4562 = _615 == _1907;
    assign _4580 = _4562 ? _4579 : _4565;
    assign _146 = _4580;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4583 <= _2793;
        else
            _4583 <= _146;
    end
    assign _4587 = _630 ? _4586 : _4583;
    assign _147 = _4587;
    assign _4721 = f_watch[3:3];
    assign _4720 = f_changed[3:3];
    assign _4722 = _4720 & _4721;
    assign _4724 = _4722 ? _147 : _2793;
    assign _4730 = _4724 < _4729;
    assign _4731 = _4730 ? _4729 : _4724;
    assign _4744 = _4731 < _4743;
    assign _4745 = _4744 ? _4743 : _4731;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4612 <= _2793;
        else
            _4612 <= _4609;
    end
    assign _4602 = _149 + _2791;
    assign _4598 = _149 == _2003;
    assign _4599 = ~ _4598;
    assign _4596 = f_changed[4:4];
    assign _4600 = _4596 & _4599;
    assign _4603 = _4600 ? _4602 : _149;
    assign _4593 = f_changed[4:4];
    assign _4594 = ~ _4593;
    assign _4592 = f_chg_now[4:4];
    assign _4595 = _4592 & _4594;
    assign _4605 = _4595 ? _2791 : _4603;
    assign _4589 = _615 == _2822;
    assign _4591 = _4589 ? _2793 : _149;
    assign _4588 = _615 == _1907;
    assign _4606 = _4588 ? _4605 : _4591;
    assign _148 = _4606;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4609 <= _2793;
        else
            _4609 <= _148;
    end
    assign _4613 = _630 ? _4612 : _4609;
    assign _149 = _4613;
    assign _4712 = f_watch[4:4];
    assign _4711 = f_changed[4:4];
    assign _4713 = _4711 & _4712;
    assign _4715 = _4713 ? _149 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4638 <= _2793;
        else
            _4638 <= _4635;
    end
    assign _4628 = _151 + _2791;
    assign _4624 = _151 == _2003;
    assign _4625 = ~ _4624;
    assign _4622 = f_changed[5:5];
    assign _4626 = _4622 & _4625;
    assign _4629 = _4626 ? _4628 : _151;
    assign _4619 = f_changed[5:5];
    assign _4620 = ~ _4619;
    assign _4618 = f_chg_now[5:5];
    assign _4621 = _4618 & _4620;
    assign _4631 = _4621 ? _2791 : _4629;
    assign _4615 = _615 == _2822;
    assign _4617 = _4615 ? _2793 : _151;
    assign _4614 = _615 == _1907;
    assign _4632 = _4614 ? _4631 : _4617;
    assign _150 = _4632;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4635 <= _2793;
        else
            _4635 <= _150;
    end
    assign _4639 = _630 ? _4638 : _4635;
    assign _151 = _4639;
    assign _4707 = f_watch[5:5];
    assign _4706 = f_changed[5:5];
    assign _4708 = _4706 & _4707;
    assign _4710 = _4708 ? _151 : _2793;
    assign _4716 = _4710 < _4715;
    assign _4717 = _4716 ? _4715 : _4710;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4664 <= _2793;
        else
            _4664 <= _4661;
    end
    assign _4654 = _153 + _2791;
    assign _4650 = _153 == _2003;
    assign _4651 = ~ _4650;
    assign _4648 = f_changed[6:6];
    assign _4652 = _4648 & _4651;
    assign _4655 = _4652 ? _4654 : _153;
    assign _4645 = f_changed[6:6];
    assign _4646 = ~ _4645;
    assign _4644 = f_chg_now[6:6];
    assign _4647 = _4644 & _4646;
    assign _4657 = _4647 ? _2791 : _4655;
    assign _4641 = _615 == _2822;
    assign _4643 = _4641 ? _2793 : _153;
    assign _4640 = _615 == _1907;
    assign _4658 = _4640 ? _4657 : _4643;
    assign _152 = _4658;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4661 <= _2793;
        else
            _4661 <= _152;
    end
    assign _4665 = _630 ? _4664 : _4661;
    assign _153 = _4665;
    assign _4700 = f_watch[6:6];
    assign _4699 = f_changed[6:6];
    assign _4701 = _4699 & _4700;
    assign _4703 = _4701 ? _153 : _2793;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4690 <= _2793;
        else
            _4690 <= _4687;
    end
    assign _4680 = _155 + _2791;
    assign _4676 = _155 == _2003;
    assign _4677 = ~ _4676;
    assign _4674 = f_changed[7:7];
    assign _4678 = _4674 & _4677;
    assign _4681 = _4678 ? _4680 : _155;
    assign _4671 = f_changed[7:7];
    assign _4672 = ~ _4671;
    assign _4670 = f_chg_now[7:7];
    assign _4673 = _4670 & _4672;
    assign _4683 = _4673 ? _2791 : _4681;
    assign _4667 = _615 == _2822;
    assign _4669 = _4667 ? _2793 : _155;
    assign _4666 = _615 == _1907;
    assign _4684 = _4666 ? _4683 : _4669;
    assign _154 = _4684;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4687 <= _2793;
        else
            _4687 <= _154;
    end
    assign _4691 = _630 ? _4690 : _4687;
    assign _155 = _4691;
    assign _4695 = f_watch[7:7];
    assign _4694 = f_changed[7:7];
    assign _4696 = _4694 & _4695;
    assign _4698 = _4696 ? _155 : _2793;
    assign _4704 = _4698 < _4703;
    assign _4705 = _4704 ? _4703 : _4698;
    assign _4718 = _4705 < _4717;
    assign _4719 = _4718 ? _4717 : _4705;
    assign _4746 = _4719 < _4745;
    assign _4747 = _4746 ? _4745 : _4719;
    assign _4748 = f_unexp_now ? _4747 : _2793;
    assign _4797 = f_amb_now ? _4796 : _4748;
    assign _4798 = { gnd,
                     _4797 };
    assign _4800 = _630 ? _4799 : _4798;
    assign _4692 = ts_reg[3:0];
    assign _4801 = _4692 < _4800;
    assign _4804 = _4801 ? ts_hi_m1 : _4802;
    assign _4806 = { _4804,
                     _4805 };
    assign _4807 = { _4806,
                     _315,
                     _3683,
                     f_pins_s };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4810 <= _4848;
        else
            _4810 <= _4807;
    end
    assign _156 = _4810;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4834 <= _4848;
        else
            if (_4833)
                _4834 <= _156;
    end
    assign _4827 = _4825 + _1907;
    assign _4817 = _157 + _2791;
    assign _4815 = _157 - _2791;
    assign _4818 = _4264 ? _4817 : _4815;
    assign _3422 = _157 == _2782;
    assign _4263 = ~ _3422;
    assign _4264 = _390 & _4263;
    assign _4813 = _4264 ^ _4812;
    assign _4819 = _4813 ? _4818 : _157;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4822 <= _2793;
        else
            _4822 <= _4819;
    end
    assign _157 = _4822;
    assign _4086 = _157 == _2793;
    assign _4811 = ~ _4086;
    assign _159 = host_vlog_pop;
    assign _4812 = _159 & _4811;
    assign _4828 = _4812 ? _4827 : _4825;
    assign _160 = _4828;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4825 <= _2847;
        else
            _4825 <= _160;
    end
    always @* begin
        case (_4825)
        0:
            _4853 = _4834;
        1:
            _4853 = _4840;
        2:
            _4853 = _4846;
        default:
            _4853 = _4852;
        endcase
    end
    assign _5065 = 5'b11111;
    assign _5066 = _163 == _5065;
    assign _5067 = _4859 & _5066;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5068 <= _1870;
        else
            if (_5067)
                _5068 <= _393;
    end
    assign _5059 = 5'b11110;
    assign _5060 = _163 == _5059;
    assign _5061 = _4859 & _5060;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5062 <= _1870;
        else
            if (_5061)
                _5062 <= _393;
    end
    assign _5053 = 5'b11101;
    assign _5054 = _163 == _5053;
    assign _5055 = _4859 & _5054;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5056 <= _1870;
        else
            if (_5055)
                _5056 <= _393;
    end
    assign _5047 = 5'b11100;
    assign _5048 = _163 == _5047;
    assign _5049 = _4859 & _5048;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5050 <= _1870;
        else
            if (_5049)
                _5050 <= _393;
    end
    assign _5041 = 5'b11011;
    assign _5042 = _163 == _5041;
    assign _5043 = _4859 & _5042;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5044 <= _1870;
        else
            if (_5043)
                _5044 <= _393;
    end
    assign _5035 = 5'b11010;
    assign _5036 = _163 == _5035;
    assign _5037 = _4859 & _5036;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5038 <= _1870;
        else
            if (_5037)
                _5038 <= _393;
    end
    assign _5029 = 5'b11001;
    assign _5030 = _163 == _5029;
    assign _5031 = _4859 & _5030;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5032 <= _1870;
        else
            if (_5031)
                _5032 <= _393;
    end
    assign _5023 = 5'b11000;
    assign _5024 = _163 == _5023;
    assign _5025 = _4859 & _5024;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5026 <= _1870;
        else
            if (_5025)
                _5026 <= _393;
    end
    assign _5017 = 5'b10111;
    assign _5018 = _163 == _5017;
    assign _5019 = _4859 & _5018;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5020 <= _1870;
        else
            if (_5019)
                _5020 <= _393;
    end
    assign _5011 = 5'b10110;
    assign _5012 = _163 == _5011;
    assign _5013 = _4859 & _5012;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5014 <= _1870;
        else
            if (_5013)
                _5014 <= _393;
    end
    assign _5005 = 5'b10101;
    assign _5006 = _163 == _5005;
    assign _5007 = _4859 & _5006;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5008 <= _1870;
        else
            if (_5007)
                _5008 <= _393;
    end
    assign _4999 = 5'b10100;
    assign _5000 = _163 == _4999;
    assign _5001 = _4859 & _5000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5002 <= _1870;
        else
            if (_5001)
                _5002 <= _393;
    end
    assign _4993 = 5'b10011;
    assign _4994 = _163 == _4993;
    assign _4995 = _4859 & _4994;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4996 <= _1870;
        else
            if (_4995)
                _4996 <= _393;
    end
    assign _4987 = 5'b10010;
    assign _4988 = _163 == _4987;
    assign _4989 = _4859 & _4988;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4990 <= _1870;
        else
            if (_4989)
                _4990 <= _393;
    end
    assign _4981 = 5'b10001;
    assign _4982 = _163 == _4981;
    assign _4983 = _4859 & _4982;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4984 <= _1870;
        else
            if (_4983)
                _4984 <= _393;
    end
    assign _4975 = 5'b10000;
    assign _4976 = _163 == _4975;
    assign _4977 = _4859 & _4976;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4978 <= _1870;
        else
            if (_4977)
                _4978 <= _393;
    end
    assign _4969 = 5'b01111;
    assign _4970 = _163 == _4969;
    assign _4971 = _4859 & _4970;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4972 <= _1870;
        else
            if (_4971)
                _4972 <= _393;
    end
    assign _4963 = 5'b01110;
    assign _4964 = _163 == _4963;
    assign _4965 = _4859 & _4964;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4966 <= _1870;
        else
            if (_4965)
                _4966 <= _393;
    end
    assign _4957 = 5'b01101;
    assign _4958 = _163 == _4957;
    assign _4959 = _4859 & _4958;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4960 <= _1870;
        else
            if (_4959)
                _4960 <= _393;
    end
    assign _4951 = 5'b01100;
    assign _4952 = _163 == _4951;
    assign _4953 = _4859 & _4952;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4954 <= _1870;
        else
            if (_4953)
                _4954 <= _393;
    end
    assign _4945 = 5'b01011;
    assign _4946 = _163 == _4945;
    assign _4947 = _4859 & _4946;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4948 <= _1870;
        else
            if (_4947)
                _4948 <= _393;
    end
    assign _4939 = 5'b01010;
    assign _4940 = _163 == _4939;
    assign _4941 = _4859 & _4940;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4942 <= _1870;
        else
            if (_4941)
                _4942 <= _393;
    end
    assign _4933 = 5'b01001;
    assign _4934 = _163 == _4933;
    assign _4935 = _4859 & _4934;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4936 <= _1870;
        else
            if (_4935)
                _4936 <= _393;
    end
    assign _4927 = 5'b01000;
    assign _4928 = _163 == _4927;
    assign _4929 = _4859 & _4928;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4930 <= _1870;
        else
            if (_4929)
                _4930 <= _393;
    end
    assign _4921 = 5'b00111;
    assign _4922 = _163 == _4921;
    assign _4923 = _4859 & _4922;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4924 <= _1870;
        else
            if (_4923)
                _4924 <= _393;
    end
    assign _4915 = 5'b00110;
    assign _4916 = _163 == _4915;
    assign _4917 = _4859 & _4916;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4918 <= _1870;
        else
            if (_4917)
                _4918 <= _393;
    end
    assign _4909 = 5'b00101;
    assign _4910 = _163 == _4909;
    assign _4911 = _4859 & _4910;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4912 <= _1870;
        else
            if (_4911)
                _4912 <= _393;
    end
    assign _4903 = 5'b00100;
    assign _4904 = _163 == _4903;
    assign _4905 = _4859 & _4904;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4906 <= _1870;
        else
            if (_4905)
                _4906 <= _393;
    end
    assign _4897 = 5'b00011;
    assign _4898 = _163 == _4897;
    assign _4899 = _4859 & _4898;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4900 <= _1870;
        else
            if (_4899)
                _4900 <= _393;
    end
    assign _4891 = 5'b00010;
    assign _4892 = _163 == _4891;
    assign _4893 = _4859 & _4892;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4894 <= _1870;
        else
            if (_4893)
                _4894 <= _393;
    end
    assign _4886 = _163 == _4075;
    assign _4887 = _4859 & _4886;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4888 <= _1870;
        else
            if (_4887)
                _4888 <= _393;
    end
    assign _4866 = f_rx_rc[4:0];
    assign _4867 = _4865 + _4866;
    assign _4861 = _163 + _4075;
    assign _4862 = _4859 ? _4861 : _163;
    assign _4868 = _391 ? _4867 : _4862;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4871 <= _4073;
        else
            _4871 <= _4868;
    end
    assign _163 = _4871;
    assign _4880 = _163 == _4073;
    assign _4881 = _4859 & _4880;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4882 <= _1870;
        else
            if (_4881)
                _4882 <= _393;
    end
    assign _4875 = _4865 + _4075;
    assign _4876 = _4873 ? _4875 : _4865;
    assign _164 = _4876;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4865 <= _4073;
        else
            _4865 <= _164;
    end
    always @* begin
        case (_4865)
        0:
            _5069 = _4882;
        1:
            _5069 = _4888;
        2:
            _5069 = _4894;
        3:
            _5069 = _4900;
        4:
            _5069 = _4906;
        5:
            _5069 = _4912;
        6:
            _5069 = _4918;
        7:
            _5069 = _4924;
        8:
            _5069 = _4930;
        9:
            _5069 = _4936;
        10:
            _5069 = _4942;
        11:
            _5069 = _4948;
        12:
            _5069 = _4954;
        13:
            _5069 = _4960;
        14:
            _5069 = _4966;
        15:
            _5069 = _4972;
        16:
            _5069 = _4978;
        17:
            _5069 = _4984;
        18:
            _5069 = _4990;
        19:
            _5069 = _4996;
        20:
            _5069 = _5002;
        21:
            _5069 = _5008;
        22:
            _5069 = _5014;
        23:
            _5069 = _5020;
        24:
            _5069 = _5026;
        25:
            _5069 = _5032;
        26:
            _5069 = _5038;
        27:
            _5069 = _5044;
        28:
            _5069 = _5050;
        29:
            _5069 = _5056;
        30:
            _5069 = _5062;
        default:
            _5069 = _5068;
        endcase
    end
    assign _5070 = 32'b00000000000000000000000000000001;
    assign _5071 = ts_reg + _5070;
    assign _168 = _5071;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            ts_reg <= _3679;
        else
            ts_reg <= _168;
    end
    assign _3681 = { _3664,
                     f_unexp_now };
    assign _3683 = f_amb_now ? _2847 : _3681;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3686 <= _2847;
        else
            _3686 <= _3683;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3676 <= _2759;
        else
            _3676 <= f_viol_now;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3689 <= _2847;
        else
            _3689 <= f_winner;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3653 <= _2759;
        else
            _3653 <= _1789;
    end
    assign _5078 = f_slot ? _2839 : _589;
    assign _5077 = f_slot ? _2835 : _277;
    assign _5076 = f_slot ? _2831 : _275;
    assign _5075 = f_slot ? _2827 : _610;
    assign _5079 = { _5075,
                     _5076,
                     _5077,
                     _5078 };
    assign _5080 = _5079[63:0];
    assign _5081 = _5080[60:60];
    assign _5072 = f_slot ? _2816 : _615;
    assign _5074 = _5072 == _2822;
    assign _5082 = _5074 & _5081;
    assign _5083 = f_slot ? _2811 : _315;
    assign _5084 = f_slot ? _2816 : _615;
    assign _5086 = _5084 == _1907;
    assign _5087 = f_slot ? _2816 : _615;
    assign _5089 = _5087 == _2847;
    assign _5090 = ~ _5089;
    assign _5121 = _184 & _3593;
    assign _5122 = ~ _5121;
    assign _3620 = ~ _3618;
    assign _3621 = _3620 & _178;
    assign _5107 = _718[23:16];
    assign _5105 = _1266[86:79];
    assign _5104 = _1260[86:79];
    assign _5103 = _1254[86:79];
    assign _5102 = _646[86:79];
    always @* begin
        case (f_winner)
        0:
            _5106 = _5102;
        1:
            _5106 = _5103;
        2:
            _5106 = _5104;
        default:
            _5106 = _5105;
        endcase
    end
    assign _5108 = f_entry_now ? _5107 : _5106;
    assign _5109 = _5108 & f_a_mask;
    assign _5100 = ~ f_a_mask;
    assign _5101 = _179 & _5100;
    assign _5110 = _5101 | _5109;
    assign _5112 = _5110 | _5111;
    assign _5093 = ~ f_slot;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5094 <= _1870;
        else
            if (_5093)
                _5094 <= _180;
    end
    assign _178 = _5094;
    assign _5095 = f_slot ? _181 : _178;
    assign _179 = _5095;
    assign _5113 = _5098 ? _5112 : _179;
    assign _5115 = f_stop_me ? _1870 : _5113;
    assign _5117 = f_start_ok ? _1870 : _5115;
    assign _180 = _5117;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5120 <= _1870;
        else
            if (f_slot)
                _5120 <= _180;
    end
    assign _181 = _5120;
    assign _3615 = { _630,
                     _630 };
    assign _3616 = { _3615,
                     _3615 };
    assign _3617 = { _3616,
                     _3616 };
    assign _3618 = _632 & _3617;
    assign _3619 = _3618 & _181;
    assign f_poe = _3619 | _3621;
    assign _5123 = f_poe & _5122;
    assign _184 = host_open_drain;
    assign _8273 = ~ _184;
    always @* begin
        case (_3582)
        0:
            _3591 = f_lane0_ck;
        1:
            _3591 = f_lane1_ck;
        default:
            _3591 = _3583;
        endcase
    end
    assign _3589 = f_lane1_out & _3583;
    assign _3588 = ~ f_lane1_out;
    assign _3586 = ~ f_lane0_out;
    assign _3587 = _3586 & _3583;
    assign _3585 = f_lane0_out & _3583;
    assign _3584 = ~ f_lane0_out;
    assign _3583 = f_pout[0:0];
    assign _3582 = _634[2:0];
    always @* begin
        case (_3582)
        0:
            _3590 = _3583;
        1:
            _3590 = f_lane0_out;
        2:
            _3590 = _3584;
        3:
            _3590 = _3585;
        4:
            _3590 = _3587;
        5:
            _3590 = f_lane1_out;
        6:
            _3590 = _3588;
        default:
            _3590 = _3589;
        endcase
    end
    assign _3581 = _636[0:0];
    assign _3592 = _3581 ? _3591 : _3590;
    always @* begin
        case (_3570)
        0:
            _3579 = f_lane0_ck;
        1:
            _3579 = f_lane1_ck;
        default:
            _3579 = _3571;
        endcase
    end
    assign _3577 = f_lane1_out & _3571;
    assign _3576 = ~ f_lane1_out;
    assign _3574 = ~ f_lane0_out;
    assign _3575 = _3574 & _3571;
    assign _3573 = f_lane0_out & _3571;
    assign _3572 = ~ f_lane0_out;
    assign _3571 = f_pout[1:1];
    assign _3570 = _634[5:3];
    always @* begin
        case (_3570)
        0:
            _3578 = _3571;
        1:
            _3578 = f_lane0_out;
        2:
            _3578 = _3572;
        3:
            _3578 = _3573;
        4:
            _3578 = _3575;
        5:
            _3578 = f_lane1_out;
        6:
            _3578 = _3576;
        default:
            _3578 = _3577;
        endcase
    end
    assign _3569 = _636[1:1];
    assign _3580 = _3569 ? _3579 : _3578;
    always @* begin
        case (_3558)
        0:
            _3567 = f_lane0_ck;
        1:
            _3567 = f_lane1_ck;
        default:
            _3567 = _3559;
        endcase
    end
    assign _3565 = f_lane1_out & _3559;
    assign _3564 = ~ f_lane1_out;
    assign _3562 = ~ f_lane0_out;
    assign _3563 = _3562 & _3559;
    assign _3561 = f_lane0_out & _3559;
    assign _3560 = ~ f_lane0_out;
    assign _3559 = f_pout[2:2];
    assign _3558 = _634[8:6];
    always @* begin
        case (_3558)
        0:
            _3566 = _3559;
        1:
            _3566 = f_lane0_out;
        2:
            _3566 = _3560;
        3:
            _3566 = _3561;
        4:
            _3566 = _3563;
        5:
            _3566 = f_lane1_out;
        6:
            _3566 = _3564;
        default:
            _3566 = _3565;
        endcase
    end
    assign _3557 = _636[2:2];
    assign _3568 = _3557 ? _3567 : _3566;
    always @* begin
        case (_3546)
        0:
            _3555 = f_lane0_ck;
        1:
            _3555 = f_lane1_ck;
        default:
            _3555 = _3547;
        endcase
    end
    assign _3553 = f_lane1_out & _3547;
    assign _3552 = ~ f_lane1_out;
    assign _3550 = ~ f_lane0_out;
    assign _3551 = _3550 & _3547;
    assign _3549 = f_lane0_out & _3547;
    assign _3548 = ~ f_lane0_out;
    assign _3547 = f_pout[3:3];
    assign _3546 = _634[11:9];
    always @* begin
        case (_3546)
        0:
            _3554 = _3547;
        1:
            _3554 = f_lane0_out;
        2:
            _3554 = _3548;
        3:
            _3554 = _3549;
        4:
            _3554 = _3551;
        5:
            _3554 = f_lane1_out;
        6:
            _3554 = _3552;
        default:
            _3554 = _3553;
        endcase
    end
    assign _3545 = _636[3:3];
    assign _3556 = _3545 ? _3555 : _3554;
    always @* begin
        case (_3534)
        0:
            _3543 = f_lane0_ck;
        1:
            _3543 = f_lane1_ck;
        default:
            _3543 = _3535;
        endcase
    end
    assign _3541 = f_lane1_out & _3535;
    assign _3540 = ~ f_lane1_out;
    assign _3538 = ~ f_lane0_out;
    assign _3539 = _3538 & _3535;
    assign _3537 = f_lane0_out & _3535;
    assign _3536 = ~ f_lane0_out;
    assign _3535 = f_pout[4:4];
    assign _3534 = _634[14:12];
    always @* begin
        case (_3534)
        0:
            _3542 = _3535;
        1:
            _3542 = f_lane0_out;
        2:
            _3542 = _3536;
        3:
            _3542 = _3537;
        4:
            _3542 = _3539;
        5:
            _3542 = f_lane1_out;
        6:
            _3542 = _3540;
        default:
            _3542 = _3541;
        endcase
    end
    assign _3533 = _636[4:4];
    assign _3544 = _3533 ? _3543 : _3542;
    always @* begin
        case (_3522)
        0:
            _3531 = f_lane0_ck;
        1:
            _3531 = f_lane1_ck;
        default:
            _3531 = _3523;
        endcase
    end
    assign _3529 = f_lane1_out & _3523;
    assign _3528 = ~ f_lane1_out;
    assign _3526 = ~ f_lane0_out;
    assign _3527 = _3526 & _3523;
    assign _3525 = f_lane0_out & _3523;
    assign _3524 = ~ f_lane0_out;
    assign _3523 = f_pout[5:5];
    assign _3522 = _634[17:15];
    always @* begin
        case (_3522)
        0:
            _3530 = _3523;
        1:
            _3530 = f_lane0_out;
        2:
            _3530 = _3524;
        3:
            _3530 = _3525;
        4:
            _3530 = _3527;
        5:
            _3530 = f_lane1_out;
        6:
            _3530 = _3528;
        default:
            _3530 = _3529;
        endcase
    end
    assign _3521 = _636[5:5];
    assign _3532 = _3521 ? _3531 : _3530;
    always @* begin
        case (_3510)
        0:
            _3519 = f_lane0_ck;
        1:
            _3519 = f_lane1_ck;
        default:
            _3519 = _3511;
        endcase
    end
    assign _3517 = f_lane1_out & _3511;
    assign _3516 = ~ f_lane1_out;
    assign _3514 = ~ f_lane0_out;
    assign _3515 = _3514 & _3511;
    assign _3513 = f_lane0_out & _3511;
    assign _3512 = ~ f_lane0_out;
    assign _3511 = f_pout[6:6];
    assign _3510 = _634[20:18];
    always @* begin
        case (_3510)
        0:
            _3518 = _3511;
        1:
            _3518 = f_lane0_out;
        2:
            _3518 = _3512;
        3:
            _3518 = _3513;
        4:
            _3518 = _3515;
        5:
            _3518 = f_lane1_out;
        6:
            _3518 = _3516;
        default:
            _3518 = _3517;
        endcase
    end
    assign _3509 = _636[6:6];
    assign _3520 = _3509 ? _3519 : _3518;
    assign _5142 = _2721 & _186;
    assign _186 = host_lane1_cpha;
    assign _5140 = ~ _186;
    assign _5141 = f_strobe1 ? _5140 : _3505;
    assign _5143 = _5131 ? _5142 : _5141;
    assign _5145 = _5126 ? _2759 : _5143;
    assign _187 = _5145;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3505 <= _2759;
        else
            _3505 <= _187;
    end
    assign _189 = host_lane1_cpol;
    assign f_lane1_ck = _189 ^ _3505;
    assign _5164 = _2363 & _191;
    assign _191 = host_lane0_cpha;
    assign _5162 = ~ _191;
    assign _5163 = f_strobe0 ? _5162 : _3501;
    assign _5165 = _5153 ? _5164 : _5163;
    assign _5167 = _5148 ? _2759 : _5165;
    assign _192 = _5167;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3501 <= _2759;
        else
            _3501 <= _192;
    end
    assign _194 = host_lane0_cpol;
    assign f_lane0_ck = _194 ^ _3501;
    always @* begin
        case (_3482)
        0:
            _3507 = f_lane0_ck;
        1:
            _3507 = f_lane1_ck;
        default:
            _3507 = _3491;
        endcase
    end
    assign _3497 = f_lane1_out & _3491;
    assign _3496 = ~ f_lane1_out;
    assign _3494 = ~ f_lane0_out;
    assign _3495 = _3494 & _3491;
    assign _3493 = f_lane0_out & _3491;
    assign _3492 = ~ f_lane0_out;
    assign _3488 = ~ _3486;
    assign _3489 = _3488 & _195;
    assign _8261 = _8260[3:0];
    assign _8263 = { _8261,
                     _2764 };
    assign _8257 = _8256[5:0];
    assign _8259 = { _8257,
                     _2847 };
    assign _8253 = f_tx_sr[6:0];
    assign _8255 = { _8253,
                     _2759 };
    assign _8252 = f_w_tx_pin[0:0];
    assign _8256 = _8252 ? _8255 : f_tx_sr;
    assign _8251 = f_w_tx_pin[1:1];
    assign _8260 = _8251 ? _8259 : _8256;
    assign _8250 = f_w_tx_pin[2:2];
    assign _8264 = _8250 ? _8263 : _8260;
    assign _8265 = _8264 & _5111;
    assign _1853 = _1852[3:0];
    assign _1855 = { _1853,
                     _2764 };
    assign _1849 = _1848[5:0];
    assign _1851 = { _1849,
                     _2847 };
    assign _1845 = _1844[6:0];
    assign _1847 = { _1845,
                     _2759 };
    assign _1842 = 8'b00001111;
    assign _1841 = 8'b00000011;
    always @* begin
        case (_1839)
        0:
            _1844 = _3335;
        1:
            _1844 = _1841;
        2:
            _1844 = _1842;
        default:
            _1844 = _3331;
        endcase
    end
    assign _1824 = f_w_tx_pin[0:0];
    assign _1848 = _1824 ? _1847 : _1844;
    assign _1823 = f_w_tx_pin[1:1];
    assign _1852 = _1823 ? _1851 : _1848;
    assign _1822 = f_w_tx_pin[2:2];
    assign _1856 = _1822 ? _1855 : _1852;
    assign _1809 = ~ f_entry_now;
    assign f_a_tx_en = _1809 & _1814;
    assign _1857 = f_a_tx_en ? _1856 : _1870;
    assign _5111 = _1857 & _1867;
    assign _8248 = ~ _5111;
    assign _8244 = _718[15:8];
    assign _8242 = _1266[78:71];
    assign _8241 = _1260[78:71];
    assign _8240 = _1254[78:71];
    assign _8239 = _646[78:71];
    always @* begin
        case (f_winner)
        0:
            _8243 = _8239;
        1:
            _8243 = _8240;
        2:
            _8243 = _8241;
        default:
            _8243 = _8242;
        endcase
    end
    assign _8245 = f_entry_now ? _8244 : _8243;
    assign _8246 = _8245 & f_a_mask;
    assign _1862 = { f_slot,
                     f_slot };
    assign _1863 = { _1862,
                     _1862 };
    assign _1864 = { _1863,
                     _1863 };
    assign _1865 = _632 ^ _1864;
    assign _1859 = { _630,
                     _630 };
    assign _1860 = { _1859,
                     _1859 };
    assign _1861 = { _1860,
                     _1860 };
    assign _1866 = _1861 & _1865;
    assign _1867 = ~ _1866;
    assign _1807 = _718[7:0];
    assign _1805 = _1266[70:63];
    assign _1804 = _1260[70:63];
    assign _1803 = _1254[70:63];
    assign _1802 = _646[70:63];
    always @* begin
        case (f_winner)
        0:
            _1806 = _1802;
        1:
            _1806 = _1803;
        2:
            _1806 = _1804;
        default:
            _1806 = _1805;
        endcase
    end
    assign _1808 = f_entry_now ? _1807 : _1806;
    assign f_a_mask = _1808 & _1867;
    assign _8237 = ~ f_a_mask;
    assign _8238 = _196 & _8237;
    assign _8247 = _8238 | _8246;
    assign _8249 = _8247 & _8248;
    assign _8266 = _8249 | _8265;
    assign _5170 = ~ f_slot;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5171 <= _1870;
        else
            if (_5170)
                _5171 <= _627;
    end
    assign _195 = _5171;
    assign _5172 = f_slot ? _628 : _195;
    assign _196 = _5172;
    assign _1792 = _269 == _2847;
    assign f_drive = _1792 | _1192;
    assign _5098 = f_act_en & f_drive;
    assign _8267 = _5098 ? _8266 : _196;
    assign _2890 = _2889 & _630;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2893 <= _2759;
        else
            _2893 <= _2890;
    end
    assign _2894 = f_slot & _2893;
    assign _2884 = _2883 & f_slot;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2887 <= _2759;
        else
            _2887 <= _2884;
    end
    assign _198 = host_cover_en;
    assign _200 = host_trace_en;
    assign _2881 = _200 & _198;
    assign _2882 = ~ _2881;
    assign _2875 = { gnd,
                     _309 };
    assign _2876 = _2875 < _2867;
    assign _2873 = { gnd,
                     _305 };
    assign _2874 = _2873 < _2867;
    assign _2877 = _2874 & _2876;
    assign _2872 = ~ _630;
    assign _2878 = _2872 | _2877;
    assign _2869 = { gnd,
                     _311 };
    assign _2870 = _2869 < _2867;
    assign _2864 = { gnd,
                     _307 };
    assign _2868 = _2864 < _2867;
    assign _2871 = _2868 & _2870;
    assign _2879 = _2871 & _2878;
    assign _202 = host_crc_expect;
    assign _8228 = 32'b11111111111111111111111111111111;
    assign _5287 = 32'b11101101101110001000001100100000;
    assign _5285 = _5279[31:1];
    assign _5286 = { _2759,
                     _5285 };
    assign _5288 = _5286 ^ _5287;
    assign _5282 = _5279[31:1];
    assign _5283 = { _2759,
                     _5282 };
    assign _5275 = _5269[31:1];
    assign _5276 = { _2759,
                     _5275 };
    assign _5278 = _5276 ^ _5287;
    assign _5272 = _5269[31:1];
    assign _5273 = { _2759,
                     _5272 };
    assign _5265 = _5259[31:1];
    assign _5266 = { _2759,
                     _5265 };
    assign _5268 = _5266 ^ _5287;
    assign _5262 = _5259[31:1];
    assign _5263 = { _2759,
                     _5262 };
    assign _5255 = _5249[31:1];
    assign _5256 = { _2759,
                     _5255 };
    assign _5258 = _5256 ^ _5287;
    assign _5252 = _5249[31:1];
    assign _5253 = { _2759,
                     _5252 };
    assign _5245 = _5239[31:1];
    assign _5246 = { _2759,
                     _5245 };
    assign _5248 = _5246 ^ _5287;
    assign _5242 = _5239[31:1];
    assign _5243 = { _2759,
                     _5242 };
    assign _5235 = _5229[31:1];
    assign _5236 = { _2759,
                     _5235 };
    assign _5238 = _5236 ^ _5287;
    assign _5232 = _5229[31:1];
    assign _5233 = { _2759,
                     _5232 };
    assign _5225 = _5219[31:1];
    assign _5226 = { _2759,
                     _5225 };
    assign _5228 = _5226 ^ _5287;
    assign _5222 = _5219[31:1];
    assign _5223 = { _2759,
                     _5222 };
    assign _5215 = _5209[31:1];
    assign _5216 = { _2759,
                     _5215 };
    assign _5218 = _5216 ^ _5287;
    assign _5212 = _5209[31:1];
    assign _5213 = { _2759,
                     _5212 };
    assign _5206 = _587[127:120];
    assign _5205 = _587[119:112];
    assign _5204 = _587[111:104];
    assign _5203 = _587[103:96];
    assign _5202 = _587[95:88];
    assign _5201 = _587[87:80];
    assign _5200 = _587[79:72];
    assign _5199 = _587[71:64];
    assign _5198 = _587[63:56];
    assign _5197 = _587[55:48];
    assign _5196 = _587[47:40];
    assign _5195 = _587[39:32];
    assign _5194 = _587[31:24];
    assign _5193 = _587[23:16];
    assign _5192 = _587[15:8];
    assign _5191 = _587[7:0];
    assign _5188 = f_sw_cnt[3:0];
    assign _5190 = _5188 - _3045;
    always @* begin
        case (_5190)
        0:
            _5207 = _5191;
        1:
            _5207 = _5192;
        2:
            _5207 = _5193;
        3:
            _5207 = _5194;
        4:
            _5207 = _5195;
        5:
            _5207 = _5196;
        6:
            _5207 = _5197;
        7:
            _5207 = _5198;
        8:
            _5207 = _5199;
        9:
            _5207 = _5200;
        10:
            _5207 = _5201;
        11:
            _5207 = _5202;
        12:
            _5207 = _5203;
        13:
            _5207 = _5204;
        14:
            _5207 = _5205;
        default:
            _5207 = _5206;
        endcase
    end
    assign _5208 = { _4094,
                     _5207 };
    assign _5185 = f_sw_cnt == _4134;
    assign _5186 = ~ _5185;
    assign _5290 = _5186 ? _5289 : _5180;
    assign _5180 = _5175 ? _8228 : _5178;
    assign _5291 = f_sweeping ? _5290 : _5180;
    assign _203 = _5291;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5178 <= _8228;
        else
            _5178 <= _203;
    end
    assign _5209 = _5178 ^ _5208;
    assign _5210 = _5209[0:0];
    assign _5219 = _5210 ? _5218 : _5213;
    assign _5220 = _5219[0:0];
    assign _5229 = _5220 ? _5228 : _5223;
    assign _5230 = _5229[0:0];
    assign _5239 = _5230 ? _5238 : _5233;
    assign _5240 = _5239[0:0];
    assign _5249 = _5240 ? _5248 : _5243;
    assign _5250 = _5249[0:0];
    assign _5259 = _5250 ? _5258 : _5253;
    assign _5260 = _5259[0:0];
    assign _5269 = _5260 ? _5268 : _5263;
    assign _5270 = _5269[0:0];
    assign _5279 = _5270 ? _5278 : _5273;
    assign _5280 = _5279[0:0];
    assign _5289 = _5280 ? _5288 : _5283;
    assign _8229 = _5289 ^ _8228;
    assign f_sw_match = _8229 == _202;
    assign _8231 = f_sw_last ? f_sw_match : _8227;
    assign _8233 = _8215 ? _2759 : _8231;
    assign _8222 = f_store_we | _205;
    assign _8223 = _8222 | f_spec_we;
    assign _8225 = _8223 ? _2759 : f_image_valid;
    assign _8227 = _5175 ? _2759 : _8225;
    assign f_sw_last = f_sw_cnt == _2933;
    assign _8218 = f_sw_last ? _2759 : _8211;
    assign _205 = host_crc_expect_we;
    assign _8212 = _621 | _586;
    assign _8213 = _8212 | _205;
    assign _8214 = _8213 | f_spec_we;
    assign _8215 = f_sweeping & _8214;
    assign _8220 = _8215 ? _2759 : _8218;
    assign _5174 = ~ f_sweeping;
    assign _2855 = _2816 == _2847;
    assign _2853 = ~ _630;
    assign _2856 = _2853 | _2855;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8208 <= _2847;
        else
            _8208 <= _2816;
    end
    assign _8200 = f_entry_now ? _2822 : _615;
    assign _8196 = _6481 ? _1907 : _615;
    assign _8187 = f_policy == _2031;
    assign _8189 = _8187 ? _2847 : _615;
    assign _8186 = f_policy == _2822;
    assign _8191 = _8186 ? _1907 : _8189;
    assign _8185 = f_policy == _2847;
    assign _8193 = _8185 ? _2847 : _8191;
    assign _8194 = f_viol_now ? _8193 : _615;
    assign _8197 = _1789 ? _8196 : _8194;
    assign _8182 = _615 == _2031;
    assign _8184 = _8182 ? _2847 : _615;
    assign _8180 = _615 == _2822;
    assign _8198 = _8180 ? _8197 : _8184;
    assign _8179 = _615 == _1907;
    assign _8201 = _8179 ? _8200 : _8198;
    assign _8175 = f_policy == _2822;
    assign _8173 = f_policy == _1907;
    assign _8176 = _8173 | _8175;
    assign _8177 = ~ _8176;
    assign _1784 = f_chgmask3 & f_multi_eff;
    assign _1786 = _1784 == _1870;
    assign _1777 = _1726 == _4114;
    assign _1772 = 16'b0000000000000000;
    assign _1773 = _1726 == _1772;
    assign _1774 = _1773 & _1755;
    assign _1771 = _1640 == _1722;
    assign _1775 = _1771 | _1774;
    assign _1778 = _1639 ? _1777 : _1775;
    assign _1770 = _1228 == _2764;
    assign _1779 = _1770 | _1778;
    assign _1767 = _1726 == _4114;
    assign _1763 = _1726 == _1772;
    assign _1764 = _1763 & _1755;
    assign _1761 = _1640 == _1722;
    assign _1765 = _1761 | _1764;
    assign _1768 = _1639 ? _1767 : _1765;
    assign _1759 = _1704 == _4114;
    assign _1754 = { _4134,
                     f_adjage3 };
    assign _1755 = _1637 < _1754;
    assign _1745 = _1704 == _1772;
    assign _1756 = _1745 & _1755;
    assign _1743 = _1640 == _1701;
    assign _1757 = _1743 | _1756;
    assign _1760 = _1639 ? _1759 : _1757;
    assign _1742 = _1266[104:103];
    always @* begin
        case (_1742)
        0:
            _1780 = vdd;
        1:
            _1780 = _1760;
        2:
            _1780 = _1768;
        default:
            _1780 = _1779;
        endcase
    end
    assign _1741 = ~ _1192;
    assign _1781 = _1741 | _1780;
    assign _1734 = _1266[62:62];
    assign _1733 = _1731 == _2764;
    assign _1735 = _1733 & _1734;
    assign _1736 = _1735 & f_tx_last;
    assign _1737 = ~ _1736;
    assign _1731 = _1266[61:58];
    always @* begin
        case (_1731)
        0:
            _1738 = _1737;
        1:
            _1738 = _1028;
        2:
            _1738 = _1029;
        3:
            _1738 = _1030;
        4:
            _1738 = _1047;
        5:
            _1738 = _1054;
        6:
            _1738 = f_flag6;
        7:
            _1738 = f_match_a;
        8:
            _1738 = _1105;
        9:
            _1738 = _1113;
        10:
            _1738 = _1121;
        11:
            _1738 = _1129;
        12:
            _1738 = _1139;
        13:
            _1738 = f_flag13;
        14:
            _1738 = _1174;
        default:
            _1738 = f_flag15;
        endcase
    end
    assign _1739 = _1738 ^ _1734;
    assign _1726 = _1266[57:42];
    assign _1728 = _1726 == _4114;
    assign _1720 = 17'b00000000000000000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1721 <= _1720;
        else
            _1721 <= _1718;
    end
    assign _1712 = _698[73:58];
    assign _1711 = _610[73:58];
    assign _1709 = f_beat == _2782;
    assign _1710 = f_in_fetch & _1709;
    assign _1713 = _1710 ? _1712 : _1711;
    assign _1714 = { gnd,
                     _1713 };
    assign _1715 = _1714 + _1693;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1718 <= _1720;
        else
            _1718 <= _1715;
    end
    assign _1722 = _630 ? _1721 : _1718;
    assign _1723 = _1722 < _1640;
    assign _1724 = ~ _1723;
    assign _1704 = _1266[41:26];
    assign _1706 = _1704 == _1772;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1700 <= _1720;
        else
            _1700 <= _1697;
    end
    assign _1648 = 14'b00000000000000;
    assign _1693 = { _1648,
                     _1692 };
    assign _1645 = _698[57:42];
    assign _1644 = _610[57:42];
    assign _1642 = f_beat == _2782;
    assign _1643 = f_in_fetch & _1642;
    assign _1646 = _1643 ? _1645 : _1644;
    assign _1647 = { gnd,
                     _1646 };
    assign _1694 = _1647 + _1693;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1697 <= _1720;
        else
            _1697 <= _1694;
    end
    assign _1701 = _630 ? _1700 : _1697;
    assign _1640 = { gnd,
                     _1637 };
    assign _1702 = _1640 < _1701;
    assign _1703 = ~ _1702;
    assign _1707 = _1703 | _1706;
    assign _1725 = _1707 & _1724;
    assign _1636 = _1266[25:24];
    always @* begin
        case (_1636)
        0:
            _1637 = f_clk0;
        1:
            _1637 = _597;
        2:
            _1637 = _273;
        default:
            _1637 = _273;
        endcase
    end
    assign _1639 = _1637 == _4114;
    assign _1729 = _1639 ? _1728 : _1725;
    assign _1630 = f_changed_all & f_chgmask3;
    assign _1632 = _1630 == _1870;
    assign _1633 = ~ _1632;
    assign _1629 = f_chgmask3 == _1870;
    assign _1634 = _1629 | _1633;
    assign _1623 = _1266[7:0];
    assign _1621 = _1266[15:8];
    assign _1622 = f_pins_s ^ _1621;
    assign _1624 = _1622 & _1623;
    assign _1626 = _1624 == _1870;
    assign _1627 = f_valid3 & _1626;
    assign _1635 = _1627 & _1634;
    assign _1730 = _1635 & _1729;
    assign _1740 = _1730 & _1739;
    assign _1782 = _1740 & _1781;
    assign _1783 = f_in_eval & _1782;
    assign _1787 = _1783 & _1786;
    assign f_fire3 = _1787 & _1281;
    assign _1246 = f_chgmask0 & f_multi_eff;
    assign _1248 = _1246 == _1870;
    assign _1237 = _1015 == _4114;
    assign _1233 = _1015 == _1772;
    assign _1234 = _1233 & _1207;
    assign _1231 = _690 == _1011;
    assign _1235 = _1231 | _1234;
    assign _1238 = _688 ? _1237 : _1235;
    assign _1230 = _1228 == _2764;
    assign _1239 = _1230 | _1238;
    assign _1219 = _1015 == _4114;
    assign _1215 = _1015 == _1772;
    assign _1216 = _1215 & _1207;
    assign _1213 = _690 == _1011;
    assign _1217 = _1213 | _1216;
    assign _1220 = _688 ? _1219 : _1217;
    assign _1211 = _993 == _4114;
    assign _1206 = { _4134,
                     f_adjage0 };
    assign _1207 = _686 < _1206;
    assign _1197 = _993 == _1772;
    assign _1208 = _1197 & _1207;
    assign _1195 = _690 == _990;
    assign _1209 = _1195 | _1208;
    assign _1212 = _688 ? _1211 : _1209;
    assign _1194 = _646[104:103];
    always @* begin
        case (_1194)
        0:
            _1240 = vdd;
        1:
            _1240 = _1212;
        2:
            _1240 = _1220;
        default:
            _1240 = _1239;
        endcase
    end
    assign _1193 = ~ _1192;
    assign _1241 = _1193 | _1240;
    assign _1023 = _646[62:62];
    assign _1022 = _1020 == _2764;
    assign _1024 = _1022 & _1023;
    assign _1025 = _1024 & f_tx_last;
    assign _1026 = ~ _1025;
    assign _1020 = _646[61:58];
    always @* begin
        case (_1020)
        0:
            _1188 = _1026;
        1:
            _1188 = _1028;
        2:
            _1188 = _1029;
        3:
            _1188 = _1030;
        4:
            _1188 = _1047;
        5:
            _1188 = _1054;
        6:
            _1188 = f_flag6;
        7:
            _1188 = f_match_a;
        8:
            _1188 = _1105;
        9:
            _1188 = _1113;
        10:
            _1188 = _1121;
        11:
            _1188 = _1129;
        12:
            _1188 = _1139;
        13:
            _1188 = f_flag13;
        14:
            _1188 = _1174;
        default:
            _1188 = f_flag15;
        endcase
    end
    assign _1189 = _1188 ^ _1023;
    assign _1015 = _646[57:42];
    assign _1017 = _1015 == _4114;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1010 <= _1720;
        else
            _1010 <= _1007;
    end
    assign _1001 = _698[121:106];
    assign _1000 = _589[121:106];
    assign _998 = f_beat == _2791;
    assign _999 = f_in_fetch & _998;
    assign _1002 = _999 ? _1001 : _1000;
    assign _1003 = { gnd,
                     _1002 };
    assign _1004 = _1003 + _982;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1007 <= _1720;
        else
            _1007 <= _1004;
    end
    assign _1011 = _630 ? _1010 : _1007;
    assign _1012 = _1011 < _690;
    assign _1013 = ~ _1012;
    assign _993 = _646[41:26];
    assign _995 = _993 == _1772;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _989 <= _1720;
        else
            _989 <= _986;
    end
    assign _982 = { _1648,
                    _981 };
    assign _699 = _698[105:90];
    assign _694 = _589[105:90];
    assign _692 = f_beat == _2791;
    assign _693 = f_in_fetch & _692;
    assign _700 = _693 ? _699 : _694;
    assign _701 = { gnd,
                    _700 };
    assign _983 = _701 + _982;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _986 <= _1720;
        else
            _986 <= _983;
    end
    assign _990 = _630 ? _989 : _986;
    assign _690 = { gnd,
                    _686 };
    assign _991 = _690 < _990;
    assign _992 = ~ _991;
    assign _996 = _992 | _995;
    assign _1014 = _996 & _1013;
    assign _685 = _646[25:24];
    always @* begin
        case (_685)
        0:
            _686 = f_clk0;
        1:
            _686 = _597;
        2:
            _686 = _273;
        default:
            _686 = _273;
        endcase
    end
    assign _688 = _686 == _4114;
    assign _1018 = _688 ? _1017 : _1014;
    assign _679 = f_changed_all & f_chgmask0;
    assign _681 = _679 == _1870;
    assign _682 = ~ _681;
    assign _664 = f_chgmask0 == _1870;
    assign _683 = _664 | _682;
    assign _657 = _646[7:0];
    assign _655 = _646[15:8];
    assign _656 = f_pins_s ^ _655;
    assign _658 = _656 & _657;
    assign _660 = _658 == _1870;
    assign _8166 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8167 <= _8166;
        else
            _8167 <= _2827;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8158 <= _2793;
        else
            _8158 <= _8155;
    end
    assign _8149 = f_beat + _2791;
    assign _8145 = _6481 ? _2793 : f_beat;
    assign _8140 = f_policy == _2822;
    assign _8142 = _8140 ? _2793 : f_beat;
    assign _3667 = f_changed_all & f_watch;
    assign _3669 = _3667 == _1870;
    assign _3670 = ~ _3669;
    assign _3665 = ~ _1789;
    assign _3666 = f_in_eval & _3665;
    assign f_unexp_now = _3666 & _3670;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5306 <= _2759;
        else
            _5306 <= _5303;
    end
    assign _5295 = ~ f_amb_now;
    assign _5296 = _3664 & _5295;
    assign _5298 = _5296 ? _2802 : _5294;
    assign _5299 = _1789 ? _5294 : _5298;
    assign _5294 = f_act_en ? _2759 : _207;
    assign _5292 = _615 == _2822;
    assign _5300 = _5292 ? _5299 : _5294;
    assign _206 = _5300;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5303 <= _2759;
        else
            _5303 <= _206;
    end
    assign _5307 = _630 ? _5306 : _5303;
    assign _207 = _5307;
    assign _3663 = ~ _207;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8136 <= _1772;
        else
            _8136 <= _8133;
    end
    assign _8127 = { _4134,
                     _6309 };
    assign _8123 = f_pre_fix & f_tick;
    assign _8122 = 15'b000000000000000;
    assign _8124 = { _8122,
                     _8123 };
    assign _8119 = 16'b0000000000000001;
    assign _8120 = f_clk0 + _8119;
    assign _8116 = f_clk0 == _4114;
    assign _8117 = ~ _8116;
    assign _8118 = f_tick & _8117;
    assign _8121 = _8118 ? _8120 : f_clk0;
    assign _8113 = f_ent_rst[0:0];
    assign _8114 = f_pre_fix & _8113;
    assign _8125 = _8114 ? _8124 : _8121;
    assign _6289 = _718[26:24];
    assign _6287 = _1266[93:91];
    assign _6286 = _1260[93:91];
    assign _6285 = _1254[93:91];
    assign _6284 = _646[93:91];
    assign _1615 = f_chgmask2 & f_multi_eff;
    assign _1617 = _1615 == _1870;
    assign _1608 = _1557 == _4114;
    assign _1604 = _1557 == _1772;
    assign _1605 = _1604 & _1586;
    assign _1602 = _1471 == _1553;
    assign _1606 = _1602 | _1605;
    assign _1609 = _1470 ? _1608 : _1606;
    assign _1601 = _1228 == _2764;
    assign _1610 = _1601 | _1609;
    assign _1598 = _1557 == _4114;
    assign _1594 = _1557 == _1772;
    assign _1595 = _1594 & _1586;
    assign _1592 = _1471 == _1553;
    assign _1596 = _1592 | _1595;
    assign _1599 = _1470 ? _1598 : _1596;
    assign _1590 = _1535 == _4114;
    assign _1585 = { _4134,
                     f_adjage2 };
    assign _1586 = _1468 < _1585;
    assign _1576 = _1535 == _1772;
    assign _1587 = _1576 & _1586;
    assign _1574 = _1471 == _1532;
    assign _1588 = _1574 | _1587;
    assign _1591 = _1470 ? _1590 : _1588;
    assign _1573 = _1260[104:103];
    always @* begin
        case (_1573)
        0:
            _1611 = vdd;
        1:
            _1611 = _1591;
        2:
            _1611 = _1599;
        default:
            _1611 = _1610;
        endcase
    end
    assign _1572 = ~ _1192;
    assign _1612 = _1572 | _1611;
    assign _1565 = _1260[62:62];
    assign _1564 = _1562 == _2764;
    assign _1566 = _1564 & _1565;
    assign _1567 = _1566 & f_tx_last;
    assign _1568 = ~ _1567;
    assign _1562 = _1260[61:58];
    always @* begin
        case (_1562)
        0:
            _1569 = _1568;
        1:
            _1569 = _1028;
        2:
            _1569 = _1029;
        3:
            _1569 = _1030;
        4:
            _1569 = _1047;
        5:
            _1569 = _1054;
        6:
            _1569 = f_flag6;
        7:
            _1569 = f_match_a;
        8:
            _1569 = _1105;
        9:
            _1569 = _1113;
        10:
            _1569 = _1121;
        11:
            _1569 = _1129;
        12:
            _1569 = _1139;
        13:
            _1569 = f_flag13;
        14:
            _1569 = _1174;
        default:
            _1569 = f_flag15;
        endcase
    end
    assign _1570 = _1569 ^ _1565;
    assign _1557 = _1260[57:42];
    assign _1559 = _1557 == _4114;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1552 <= _1720;
        else
            _1552 <= _1549;
    end
    assign _1543 = _698[89:74];
    assign _1542 = _275[89:74];
    assign _1540 = f_beat == _2786;
    assign _1541 = f_in_fetch & _1540;
    assign _1544 = _1541 ? _1543 : _1542;
    assign _1545 = { gnd,
                     _1544 };
    assign _1546 = _1545 + _1524;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1549 <= _1720;
        else
            _1549 <= _1546;
    end
    assign _1553 = _630 ? _1552 : _1549;
    assign _1554 = _1553 < _1471;
    assign _1555 = ~ _1554;
    assign _1535 = _1260[41:26];
    assign _1537 = _1535 == _1772;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1531 <= _1720;
        else
            _1531 <= _1528;
    end
    assign _1524 = { _1648,
                     _1523 };
    assign _1476 = _698[73:58];
    assign _1475 = _275[73:58];
    assign _1473 = f_beat == _2786;
    assign _1474 = f_in_fetch & _1473;
    assign _1477 = _1474 ? _1476 : _1475;
    assign _1478 = { gnd,
                     _1477 };
    assign _1525 = _1478 + _1524;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1528 <= _1720;
        else
            _1528 <= _1525;
    end
    assign _1532 = _630 ? _1531 : _1528;
    assign _1471 = { gnd,
                     _1468 };
    assign _1533 = _1471 < _1532;
    assign _1534 = ~ _1533;
    assign _1538 = _1534 | _1537;
    assign _1556 = _1538 & _1555;
    assign _1467 = _1260[25:24];
    always @* begin
        case (_1467)
        0:
            _1468 = f_clk0;
        1:
            _1468 = _597;
        2:
            _1468 = _273;
        default:
            _1468 = _273;
        endcase
    end
    assign _1470 = _1468 == _4114;
    assign _1560 = _1470 ? _1559 : _1556;
    assign _1461 = f_changed_all & f_chgmask2;
    assign _1463 = _1461 == _1870;
    assign _1464 = ~ _1463;
    assign _1460 = f_chgmask2 == _1870;
    assign _1465 = _1460 | _1464;
    assign _1454 = _1260[7:0];
    assign _1452 = _1260[15:8];
    assign _1453 = f_pins_s ^ _1452;
    assign _1455 = _1453 & _1454;
    assign _1457 = _1455 == _1870;
    assign _1458 = f_valid2 & _1457;
    assign _1466 = _1458 & _1465;
    assign _1561 = _1466 & _1560;
    assign _1571 = _1561 & _1570;
    assign _1613 = _1571 & _1612;
    assign _1614 = f_in_eval & _1613;
    assign _1618 = _1614 & _1617;
    assign f_fire2 = _1618 & _1281;
    assign _1797 = f_fire2 ? _2822 : _2031;
    assign _1280 = f_policy == _1907;
    assign f_valid3 = _1266[111:111];
    assign _1270 = f_valid3 ? f_chgmask3 : _1870;
    assign f_valid2 = _1260[111:111];
    assign _1264 = f_valid2 ? f_chgmask2 : _1870;
    assign _1258 = f_valid1 ? f_chgmask1 : _1870;
    assign _1252 = f_valid0 ? f_chgmask0 : _1870;
    assign _1253 = f_watch | _1252;
    assign _1259 = _1253 | _1258;
    assign _1265 = _1259 | _1264;
    assign f_relevant = _1265 | _1270;
    assign _1272 = f_multi_eff & f_relevant;
    assign _1274 = _1272 == _1870;
    assign _1275 = ~ _1274;
    assign f_amb_now = f_in_eval & _1275;
    assign _1277 = ~ f_amb_now;
    assign _1281 = _1277 | _1280;
    assign _1244 = f_changed & f_chg_now;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5322 <= _1870;
        else
            _5322 <= _5319;
    end
    assign _5312 = f_changed & f_chg_now;
    assign _5313 = _209 | _5312;
    assign _5309 = _615 == _2822;
    assign _5311 = _5309 ? _1870 : _209;
    assign _5308 = _615 == _1907;
    assign _5314 = _5308 ? _5313 : _5311;
    assign _5316 = f_start_ok ? _1870 : _5314;
    assign _208 = _5316;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5319 <= _1870;
        else
            _5319 <= _208;
    end
    assign _5323 = _630 ? _5322 : _5319;
    assign _209 = _5323;
    assign f_multi_eff = _209 | _1244;
    assign _1446 = f_chgmask1 & f_multi_eff;
    assign _1448 = _1446 == _1870;
    assign _1439 = _1388 == _4114;
    assign _1435 = _1388 == _1772;
    assign _1436 = _1435 & _1417;
    assign _1433 = _1302 == _1384;
    assign _1437 = _1433 | _1436;
    assign _1440 = _1301 ? _1439 : _1437;
    assign _1226 = _1223[7:4];
    assign _1225 = _1223[15:12];
    assign _1227 = _1225 ^ _1226;
    assign _1221 = 16'b1010110011100001;
    assign _5328 = _1223[10:10];
    assign _5327 = _1223[12:12];
    assign _5329 = _5327 ^ _5328;
    assign _5326 = _1223[13:13];
    assign _5330 = _5326 ^ _5329;
    assign _5325 = _1223[15:15];
    assign _5331 = _5325 ^ _5330;
    assign _5324 = _1223[14:0];
    assign _5332 = { _5324,
                     _5331 };
    assign _210 = _5332;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1223 <= _1221;
        else
            _1223 <= _210;
    end
    assign _1224 = _1223[3:0];
    assign _1228 = f_slot ? _1227 : _1224;
    assign _1432 = _1228 == _2764;
    assign _1441 = _1432 | _1440;
    assign _1429 = _1388 == _4114;
    assign _1425 = _1388 == _1772;
    assign _1426 = _1425 & _1417;
    assign _1423 = _1302 == _1384;
    assign _1427 = _1423 | _1426;
    assign _1430 = _1301 ? _1429 : _1427;
    assign _1421 = _1366 == _4114;
    assign _1416 = { _4134,
                     f_adjage1 };
    assign _1417 = _1299 < _1416;
    assign _1407 = _1366 == _1772;
    assign _1418 = _1407 & _1417;
    assign _1405 = _1302 == _1363;
    assign _1419 = _1405 | _1418;
    assign _1422 = _1301 ? _1421 : _1419;
    assign _1404 = _1254[104:103];
    always @* begin
        case (_1404)
        0:
            _1442 = vdd;
        1:
            _1442 = _1422;
        2:
            _1442 = _1430;
        default:
            _1442 = _1441;
        endcase
    end
    assign _1192 = _269 == _2822;
    assign _1403 = ~ _1192;
    assign _1443 = _1403 | _1442;
    assign _212 = host_match_b;
    assign _1183 = f_rx_sr ^ _212;
    assign _1184 = _1183 & _231;
    assign _1186 = _1184 == _1870;
    assign _1178 = _579[3:3];
    assign _1179 = _1178 ^ f_slot;
    assign _1180 = _630 & _1179;
    assign _1181 = ~ _1180;
    assign _5336 = _3285 ? _2802 : _5334;
    assign _5334 = _3251 ? _2802 : _1177;
    assign _5337 = _2670 ? _5336 : _5334;
    assign _5339 = _2697 ? _2759 : _5337;
    assign _5341 = _3236 ? _2759 : _5339;
    assign _213 = _5341;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1177 <= _2759;
        else
            _1177 <= _213;
    end
    assign _1182 = _1177 & _1181;
    assign f_flag15 = _235 ? _1186 : _1182;
    assign _5866 = _5366[7:0];
    assign _5867 = _5866 == _5658;
    assign _5825 = _5366[7:0];
    assign _5826 = _5825 + _5658;
    assign _5827 = { _1870,
                     _5826 };
    assign _5821 = 16'b1010000000000001;
    assign _5819 = _5813[15:1];
    assign _5820 = { _2759,
                     _5819 };
    assign _5822 = _5820 ^ _5821;
    assign _5816 = _5813[15:1];
    assign _5817 = { _2759,
                     _5816 };
    assign _5809 = _5803[15:1];
    assign _5810 = { _2759,
                     _5809 };
    assign _5812 = _5810 ^ _5821;
    assign _5806 = _5803[15:1];
    assign _5807 = { _2759,
                     _5806 };
    assign _5799 = _5793[15:1];
    assign _5800 = { _2759,
                     _5799 };
    assign _5802 = _5800 ^ _5821;
    assign _5796 = _5793[15:1];
    assign _5797 = { _2759,
                     _5796 };
    assign _5789 = _5783[15:1];
    assign _5790 = { _2759,
                     _5789 };
    assign _5792 = _5790 ^ _5821;
    assign _5786 = _5783[15:1];
    assign _5787 = { _2759,
                     _5786 };
    assign _5779 = _5773[15:1];
    assign _5780 = { _2759,
                     _5779 };
    assign _5782 = _5780 ^ _5821;
    assign _5776 = _5773[15:1];
    assign _5777 = { _2759,
                     _5776 };
    assign _5769 = _5763[15:1];
    assign _5770 = { _2759,
                     _5769 };
    assign _5772 = _5770 ^ _5821;
    assign _5766 = _5763[15:1];
    assign _5767 = { _2759,
                     _5766 };
    assign _5759 = _5753[15:1];
    assign _5760 = { _2759,
                     _5759 };
    assign _5762 = _5760 ^ _5821;
    assign _5756 = _5753[15:1];
    assign _5757 = { _2759,
                     _5756 };
    assign _5749 = _5743[15:1];
    assign _5750 = { _2759,
                     _5749 };
    assign _5752 = _5750 ^ _5821;
    assign _5746 = _5743[15:1];
    assign _5747 = { _2759,
                     _5746 };
    assign _5742 = { _1870,
                     _5658 };
    assign _5743 = _5366 ^ _5742;
    assign _5744 = _5743[0:0];
    assign _5753 = _5744 ? _5752 : _5747;
    assign _5754 = _5753[0:0];
    assign _5763 = _5754 ? _5762 : _5757;
    assign _5764 = _5763[0:0];
    assign _5773 = _5764 ? _5772 : _5767;
    assign _5774 = _5773[0:0];
    assign _5783 = _5774 ? _5782 : _5777;
    assign _5784 = _5783[0:0];
    assign _5793 = _5784 ? _5792 : _5787;
    assign _5794 = _5793[0:0];
    assign _5803 = _5794 ? _5802 : _5797;
    assign _5804 = _5803[0:0];
    assign _5813 = _5804 ? _5812 : _5807;
    assign _5814 = _5813[0:0];
    assign _5823 = _5814 ? _5822 : _5817;
    assign _5737 = 8'b00000111;
    assign _5734 = _5729[6:0];
    assign _5736 = { _5734,
                     _2759 };
    assign _5738 = _5736 ^ _5737;
    assign _5731 = _5729[6:0];
    assign _5733 = { _5731,
                     _2759 };
    assign _5724 = _5719[6:0];
    assign _5726 = { _5724,
                     _2759 };
    assign _5728 = _5726 ^ _5737;
    assign _5721 = _5719[6:0];
    assign _5723 = { _5721,
                     _2759 };
    assign _5714 = _5709[6:0];
    assign _5716 = { _5714,
                     _2759 };
    assign _5718 = _5716 ^ _5737;
    assign _5711 = _5709[6:0];
    assign _5713 = { _5711,
                     _2759 };
    assign _5704 = _5699[6:0];
    assign _5706 = { _5704,
                     _2759 };
    assign _5708 = _5706 ^ _5737;
    assign _5701 = _5699[6:0];
    assign _5703 = { _5701,
                     _2759 };
    assign _5694 = _5689[6:0];
    assign _5696 = { _5694,
                     _2759 };
    assign _5698 = _5696 ^ _5737;
    assign _5691 = _5689[6:0];
    assign _5693 = { _5691,
                     _2759 };
    assign _5684 = _5679[6:0];
    assign _5686 = { _5684,
                     _2759 };
    assign _5688 = _5686 ^ _5737;
    assign _5681 = _5679[6:0];
    assign _5683 = { _5681,
                     _2759 };
    assign _5674 = _5669[6:0];
    assign _5676 = { _5674,
                     _2759 };
    assign _5678 = _5676 ^ _5737;
    assign _5671 = _5669[6:0];
    assign _5673 = { _5671,
                     _2759 };
    assign _5664 = _5659[6:0];
    assign _5666 = { _5664,
                     _2759 };
    assign _5668 = _5666 ^ _5737;
    assign _5661 = _5659[6:0];
    assign _5663 = { _5661,
                     _2759 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5657 <= _1870;
        else
            _5657 <= _5654;
    end
    assign _5369 = _219[2:2];
    assign _5658 = _5369 ? _5657 : f_eng_d;
    assign _5368 = _5366[7:0];
    assign _5659 = _5368 ^ _5658;
    assign _5660 = _5659[7:7];
    assign _5669 = _5660 ? _5668 : _5663;
    assign _5670 = _5669[7:7];
    assign _5679 = _5670 ? _5678 : _5673;
    assign _5680 = _5679[7:7];
    assign _5689 = _5680 ? _5688 : _5683;
    assign _5690 = _5689[7:7];
    assign _5699 = _5690 ? _5698 : _5693;
    assign _5700 = _5699[7:7];
    assign _5709 = _5700 ? _5708 : _5703;
    assign _5710 = _5709[7:7];
    assign _5719 = _5710 ? _5718 : _5713;
    assign _5720 = _5719[7:7];
    assign _5729 = _5720 ? _5728 : _5723;
    assign _5730 = _5729[7:7];
    assign _5739 = _5730 ? _5738 : _5733;
    assign _5740 = { _1870,
                     _5739 };
    assign _5362 = _5343 == _2822;
    assign _5365 = _5362 ? _4114 : _1772;
    assign _5831 = _5343 == _2847;
    assign _5833 = _5831 ? _1772 : _5365;
    assign _5829 = _5357 ? _5828 : _3107;
    assign _5834 = _5346 ? _5833 : _5829;
    assign _214 = _5834;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3107 <= _1772;
        else
            _3107 <= _214;
    end
    assign _5857 = _5357 ? _2759 : _5360;
    assign _5853 = f_w_rx_pin[2:2];
    assign _5851 = f_w_rx_op == _2847;
    assign _5849 = _1172 & _1789;
    assign _5852 = _5849 & _5851;
    assign _5854 = _5852 & _5853;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5846 <= _2759;
        else
            _5846 <= _1172;
    end
    assign _5843 = _390 & _389;
    assign _5847 = _5843 & _5846;
    assign _5839 = _5838 & _1172;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5842 <= _2759;
        else
            _5842 <= _5839;
    end
    assign _5848 = _5842 | _5847;
    assign _5855 = _5848 | _5854;
    assign _5859 = _5855 ? _2802 : _5857;
    assign _5861 = _5346 ? _2759 : _5859;
    assign _215 = _5861;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5360 <= _2759;
        else
            _5360 <= _215;
    end
    assign _5366 = _5360 ? _5365 : _3107;
    always @* begin
        case (_5343)
        0:
            _5828 = _5366;
        1:
            _5828 = _5740;
        2:
            _5828 = _5823;
        default:
            _5828 = _5827;
        endcase
    end
    assign _5865 = _5828 == _1772;
    assign _5863 = _5343 == _2031;
    assign _5868 = _5863 ? _5867 : _5865;
    assign _5352 = f_act_en & _1885;
    assign _5353 = _5352 & _1172;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5356 <= _2759;
        else
            _5356 <= _5353;
    end
    assign _5348 = _1933 & _1172;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5351 <= _2759;
        else
            _5351 <= _5348;
    end
    assign _5347 = _219[2:2];
    assign _5357 = _5347 ? _5356 : _5351;
    assign _5869 = _5357 ? _5868 : _1168;
    assign _5343 = _219[1:0];
    assign _5345 = _5343 == _2847;
    assign _1169 = _579[5:5];
    assign _1170 = _1169 ^ f_slot;
    assign _1171 = _630 & _1170;
    assign _1172 = ~ _1171;
    assign _5342 = f_start_ok & _1172;
    assign _5346 = _5342 | _5345;
    assign _5871 = _5346 ? _2759 : _5869;
    assign _216 = _5871;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1168 <= _2759;
        else
            _1168 <= _216;
    end
    assign _1173 = _1168 & _1172;
    assign _1161 = _579[3:3];
    assign _1162 = _1161 ^ f_slot;
    assign _1163 = _630 & _1162;
    assign _1164 = ~ _1163;
    assign _5885 = _5883 ? _2802 : _1160;
    assign _5886 = _2671 ? _5885 : _1160;
    assign _5887 = _3285 ? _1160 : _5886;
    assign _5888 = _2670 ? _5887 : _1160;
    assign _5890 = _2697 ? _2759 : _5888;
    assign _5892 = _3236 ? _2759 : _5890;
    assign _217 = _5892;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1160 <= _2759;
        else
            _1160 <= _217;
    end
    assign _1165 = _1160 & _1164;
    assign _219 = host_crc_cfg;
    assign _1154 = _219[1:0];
    assign _1156 = _1154 == _2847;
    assign _1157 = ~ _1156;
    assign _1174 = _1157 ? _1173 : _1165;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5901 <= _1870;
        else
            _5901 <= _5898;
    end
    assign _5893 = _1933 ? _5424 : f_prev_rx;
    assign _5895 = f_start_ok ? _1870 : _5893;
    assign _220 = _5895;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5898 <= _1870;
        else
            _5898 <= _220;
    end
    assign _5902 = _630 ? _5901 : _5898;
    assign f_prev_rx = _5902;
    assign _1148 = ~ f_prev_rx;
    assign _1149 = f_rx_sr ^ _1148;
    assign _1150 = _1149 & _231;
    assign _1152 = _1150 == _1870;
    assign _1143 = _579[3:3];
    assign _1144 = _1143 ^ f_slot;
    assign _1145 = _630 & _1144;
    assign _1146 = ~ _1145;
    assign _5947 = 32'b11000111000001001101110101111011;
    assign _5948 = g_crc == _5947;
    assign _5942 = g_crc[31:16];
    assign _5943 = _5942 ^ _475;
    assign _5944 = _5943 & _473;
    assign _5946 = _5944 == _1772;
    assign _5949 = _471 ? _5948 : _5946;
    assign _5917 = _3276 == _5916;
    assign _5918 = ~ _5917;
    assign _5920 = _5911 ? _5919 : g_crc_bad;
    assign _5921 = _2671 ? _5920 : g_crc_bad;
    assign _5922 = _3285 ? g_crc_bad : _5921;
    assign _5923 = _2670 ? _5922 : g_crc_bad;
    assign _5925 = _2697 ? _2759 : _5923;
    assign _222 = _5925;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_crc_bad <= _2759;
        else
            g_crc_bad <= _222;
    end
    assign _5919 = g_crc_bad | _5918;
    assign _5936 = ~ _5919;
    assign _5934 = 6'b000001;
    assign _5935 = g_left == _5934;
    assign _5937 = _5935 ? _5936 : _1142;
    assign _5938 = _5911 ? _5937 : _1142;
    assign _5939 = _2671 ? _5938 : _1142;
    assign _5940 = _3285 ? _1142 : _5939;
    assign _5941 = _2670 ? _5940 : _1142;
    assign _5929 = ~ _3236;
    assign _5927 = ~ _2697;
    assign _5926 = g_rx_push & _489;
    assign _5928 = _5926 & _5927;
    assign _5930 = _5928 & _5929;
    assign _223 = _5930;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_resid_chk <= _2759;
        else
            g_resid_chk <= _223;
    end
    assign _5950 = g_resid_chk ? _5949 : _5941;
    assign _5952 = _2697 ? _2759 : _5950;
    assign _5954 = _3236 ? _2759 : _5952;
    assign _224 = _5954;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1142 <= _2759;
        else
            _1142 <= _224;
    end
    assign _1147 = _1142 & _1146;
    assign f_flag13 = _235 ? _1152 : _1147;
    assign _1135 = _579[3:3];
    assign _1136 = _1135 ^ f_slot;
    assign _1137 = _630 & _1136;
    assign _1138 = ~ _1137;
    assign _1139 = _1134 & _1138;
    assign _1125 = _579[2:2];
    assign _1126 = _1125 ^ f_slot;
    assign _1127 = _630 & _1126;
    assign _1128 = ~ _1127;
    assign _5958 = _3213 ? _2802 : _5956;
    assign _5956 = _3179 ? _2802 : _1124;
    assign _5959 = _2312 ? _5958 : _5956;
    assign _5961 = _2339 ? _2759 : _5959;
    assign _5963 = _3164 ? _2759 : _5961;
    assign _225 = _5963;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1124 <= _2759;
        else
            _1124 <= _225;
    end
    assign _1129 = _1124 & _1128;
    assign _1117 = _579[2:2];
    assign _1118 = _1117 ^ f_slot;
    assign _1119 = _630 & _1118;
    assign _1120 = ~ _1119;
    assign _5977 = _5975 ? _2802 : _1116;
    assign _5978 = _2313 ? _5977 : _1116;
    assign _5979 = _3213 ? _1116 : _5978;
    assign _5980 = _2312 ? _5979 : _1116;
    assign _5982 = _2339 ? _2759 : _5980;
    assign _5984 = _3164 ? _2759 : _5982;
    assign _226 = _5984;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1116 <= _2759;
        else
            _1116 <= _226;
    end
    assign _1121 = _1116 & _1120;
    assign _1109 = _579[2:2];
    assign _1110 = _1109 ^ f_slot;
    assign _1111 = _630 & _1110;
    assign _1112 = ~ _1111;
    assign _6030 = g_crc_0 == _5947;
    assign _6024 = g_crc_0[31:16];
    assign _6025 = _6024 ^ _540;
    assign _6026 = _6025 & _538;
    assign _6028 = _6026 == _1772;
    assign _6031 = _536 ? _6030 : _6028;
    assign _5999 = _3204 == _5998;
    assign _6000 = ~ _5999;
    assign _6002 = _5993 ? _6001 : g_crc_bad_0;
    assign _6003 = _2313 ? _6002 : g_crc_bad_0;
    assign _6004 = _3213 ? g_crc_bad_0 : _6003;
    assign _6005 = _2312 ? _6004 : g_crc_bad_0;
    assign _6007 = _2339 ? _2759 : _6005;
    assign _227 = _6007;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_crc_bad_0 <= _2759;
        else
            g_crc_bad_0 <= _227;
    end
    assign _6001 = g_crc_bad_0 | _6000;
    assign _6018 = ~ _6001;
    assign _6017 = g_left_0 == _5934;
    assign _6019 = _6017 ? _6018 : _1108;
    assign _6020 = _5993 ? _6019 : _1108;
    assign _6021 = _2313 ? _6020 : _1108;
    assign _6022 = _3213 ? _1108 : _6021;
    assign _6023 = _2312 ? _6022 : _1108;
    assign _6011 = ~ _3164;
    assign _6009 = ~ _2339;
    assign _6008 = g_rx_push_0 & _556;
    assign _6010 = _6008 & _6009;
    assign _6012 = _6010 & _6011;
    assign _228 = _6012;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_resid_chk_0 <= _2759;
        else
            g_resid_chk_0 <= _228;
    end
    assign _6032 = g_resid_chk_0 ? _6031 : _6023;
    assign _6034 = _2339 ? _2759 : _6032;
    assign _6036 = _3164 ? _2759 : _6034;
    assign _229 = _6036;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1108 <= _2759;
        else
            _1108 <= _229;
    end
    assign _1113 = _1108 & _1112;
    assign _1101 = _579[2:2];
    assign _1102 = _1101 ^ f_slot;
    assign _1103 = _630 & _1102;
    assign _1104 = ~ _1103;
    assign _1105 = _1100 & _1104;
    assign _231 = host_match_mask;
    assign _1091 = 8'b11111110;
    assign _1092 = _235 ? _231 : _1091;
    assign _233 = host_match_addr;
    assign _1087 = _233[6:0];
    assign _1088 = { _1087,
                     gnd };
    assign _235 = host_match8;
    assign _1089 = _235 ? _233 : _1088;
    assign _1090 = f_rx_sr ^ _1089;
    assign _1093 = _1090 & _1092;
    assign f_match_a = _1093 == _1870;
    assign _1083 = _237[7:7];
    assign _1081 = _237[6:6];
    assign _1079 = _237[5:5];
    assign _1077 = _237[4:4];
    assign _1075 = _237[3:3];
    assign _1073 = _237[2:2];
    assign _1071 = _237[1:1];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6110 <= _1870;
        else
            _6110 <= _6107;
    end
    assign _6053 = f_w_rx_op == _2822;
    assign _6051 = f_w_rx_op == _1907;
    assign _6054 = _6051 | _6053;
    assign _6055 = _1789 & _6054;
    assign _6102 = _6055 ? _6101 : _1870;
    assign _6104 = _6049 ? _1870 : _6102;
    assign _236 = _6104;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6107 <= _1870;
        else
            _6107 <= _236;
    end
    assign _6111 = _630 ? _6110 : _6107;
    assign _237 = _6111;
    assign _1070 = _237[0:0];
    assign _1072 = _1070 ^ _1071;
    assign _1074 = _1072 ^ _1073;
    assign _1076 = _1074 ^ _1075;
    assign _1078 = _1076 ^ _1077;
    assign _1080 = _1078 ^ _1079;
    assign _1082 = _1080 ^ _1081;
    assign _1084 = _1082 ^ _1083;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6119 <= _2759;
        else
            _6119 <= _6116;
    end
    assign _6045 = ~ _1921;
    assign _6043 = f_w_rx_pin[1:1];
    assign _6042 = f_w_rx_op == _2031;
    assign _6044 = _6042 & _6043;
    assign _6046 = _6044 & _6045;
    assign _6039 = f_w_rx_pin[2:2];
    assign _6038 = f_w_rx_op == _2847;
    assign _6040 = _6038 & _6039;
    assign _6047 = _6040 | _6046;
    assign _6048 = _1789 & _6047;
    assign _6049 = f_start_ok | _6048;
    assign _6113 = _6049 ? _2759 : _1085;
    assign _238 = _6113;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6116 <= _2759;
        else
            _6116 <= _238;
    end
    assign _6120 = _630 ? _6119 : _6116;
    assign _239 = _6120;
    assign _1085 = _239 ^ _1084;
    assign _1068 = f_rx_sr[7:7];
    assign _1066 = f_rx_sr[6:6];
    assign _1064 = f_rx_sr[5:5];
    assign _1062 = f_rx_sr[4:4];
    assign _1060 = f_rx_sr[3:3];
    assign _1058 = f_rx_sr[2:2];
    assign _1056 = f_rx_sr[1:1];
    assign _1055 = f_rx_sr[0:0];
    assign _1057 = _1055 ^ _1056;
    assign _1059 = _1057 ^ _1058;
    assign _1061 = _1059 ^ _1060;
    assign _1063 = _1061 ^ _1062;
    assign _1065 = _1063 ^ _1064;
    assign _1067 = _1065 ^ _1066;
    assign _1069 = _1067 ^ _1068;
    assign _241 = host_par_run;
    assign f_flag6 = _241 ? _1085 : _1069;
    assign _6179 = 6'b000000;
    assign _6162 = f_rx_used + _5934;
    assign _6160 = f_rx_used - _5934;
    assign _6163 = _4859 ? _6162 : _6160;
    assign _6156 = f_rx_rc - _5934;
    assign _6157 = _4873 ? _6156 : f_rx_rc;
    assign _6152 = ~ _391;
    assign _6146 = ~ f_eng_push;
    assign _6147 = _6129 & _6146;
    assign _6135 = _6129 & f_eng_push;
    assign _6134 = _6133 | _6129;
    assign _6136 = _3404 ? _6135 : _6134;
    assign _6125 = ~ _3404;
    assign _6130 = _6125 & _6129;
    assign _6137 = f_eng_wait ? _6136 : _6130;
    assign _6122 = ~ f_eng_push;
    assign _6121 = ~ f_eng_wait;
    assign _6123 = _6121 & _6122;
    assign _6124 = _391 | _6123;
    assign _6139 = _6124 ? _2759 : _6137;
    assign _242 = _6139;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6133 <= _2759;
        else
            _6133 <= _242;
    end
    assign _6148 = _6133 | _6147;
    assign _6145 = f_eng_wait & _3404;
    assign _6149 = _6145 & _6148;
    assign _6142 = ~ f_eng_push;
    assign _6143 = _6142 | _3404;
    assign _5837 = f_w_rx_pin[1:1];
    assign _5835 = ~ f_entry_now;
    assign _5836 = _1924 & _5835;
    assign _5838 = _5836 & _5837;
    assign _6126 = _5838 & _1053;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6129 <= _2759;
        else
            _6129 <= _6126;
    end
    assign _6140 = ~ f_eng_wait;
    assign _6141 = _6140 & _6129;
    assign _6144 = _6141 & _6143;
    assign _6150 = _6144 | _6149;
    assign _243 = _6150;
    assign _6153 = _243 & _6152;
    assign _6151 = ~ _389;
    assign _6154 = _6151 | _6153;
    assign _6165 = _6154 ? _6164 : _6157;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6168 <= _6179;
        else
            _6168 <= _6165;
    end
    assign f_rx_rc = _6168;
    assign _4855 = f_rx_rc == _6179;
    assign _4872 = ~ _4855;
    assign _246 = host_rx_pop;
    assign _4873 = _246 & _4872;
    assign _4858 = ~ _391;
    assign _4856 = ~ _1049;
    assign _6175 = ~ _6174;
    assign _6171 = f_eng_wait | f_eng_push;
    assign _6169 = _3342 | _3357;
    assign _6170 = _3310 | _6169;
    assign _6172 = _6170 | _6171;
    assign _6176 = _6172 & _6175;
    assign f_rx_push = _6176;
    assign _4857 = f_rx_push & _4856;
    assign _4859 = _4857 & _4858;
    assign _6158 = _4859 ^ _4873;
    assign _6164 = _6158 ? _6163 : f_rx_used;
    assign _6177 = _391 ? _6157 : _6164;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6180 <= _6179;
        else
            _6180 <= _6177;
    end
    assign f_rx_used = _6180;
    assign _1049 = f_rx_used == _3599;
    assign _1054 = _1049 & _1053;
    assign _1030 = f_rx_sr[0:0];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6235 <= _1870;
        else
            _6235 <= _6232;
    end
    assign _6225 = f_tx_sr[7:1];
    assign _6226 = { vdd,
                     _6225 };
    assign _6221 = f_tx_sr[7:4];
    assign _6222 = { _3041,
                     _6221 };
    assign _6218 = f_tx_sr[7:2];
    assign _6219 = { _2031,
                     _6218 };
    assign _6215 = f_tx_sr[7:1];
    assign _6216 = { vdd,
                     _6215 };
    assign _1838 = f_w_rx_pin[1:0];
    assign _1831 = f_w_rx_op == _2847;
    assign _1839 = _1831 ? _1838 : _2847;
    always @* begin
        case (_1839)
        0:
            _6224 = _6216;
        1:
            _6224 = _6219;
        2:
            _6224 = _6222;
        default:
            _6224 = _3331;
        endcase
    end
    assign _6227 = f_entry_now ? _6226 : _6224;
    assign _6213 = _5654[7:7];
    assign _6212 = _5654[6:6];
    assign _6211 = _5654[5:5];
    assign _6210 = _5654[4:4];
    assign _6209 = _5654[3:3];
    assign _6208 = _5654[2:2];
    assign _6207 = _5654[1:1];
    assign _6206 = _5654[0:0];
    assign _6214 = { _6206,
                     _6207,
                     _6208,
                     _6209,
                     _6210,
                     _6211,
                     _6212,
                     _6213 };
    assign _6186 = f_tb_infl ? _2802 : f_tb_ok;
    assign _6188 = _6181 ? _2759 : _6186;
    assign _6190 = _2896 ? _2759 : _6188;
    assign _249 = _6190;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_ok <= _2759;
        else
            f_tb_ok <= _249;
    end
    assign _5648 = f_tb_ok & _2027;
    assign _5649 = ~ _5648;
    assign _5650 = { _5649,
                     _5649 };
    assign _5651 = { _5650,
                     _5650 };
    assign _5652 = { _5651,
                     _5651 };
    assign _6200 = _6181 ? _2759 : f_tb_rd;
    assign _6202 = _6192 ? _2759 : _6200;
    assign _6204 = _2896 ? _2759 : _6202;
    assign _250 = _6204;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_infl <= _2759;
        else
            f_tb_infl <= _250;
    end
    assign _6205 = f_tb_infl ? _3138 : f_tb_q;
    assign _251 = _6205;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_q <= _1870;
        else
            f_tb_q <= _251;
    end
    assign _5653 = f_tb_q | _5652;
    assign _5642 = _5641[7:0];
    assign _5644 = _1047 ? _3331 : _5642;
    assign _5654 = f_tb_load ? _5653 : _5644;
    always @* begin
        case (f_a_tx_op)
        0:
            _6228 = f_tx_sr;
        1:
            _6228 = _5654;
        2:
            _6228 = _6214;
        default:
            _6228 = _6227;
        endcase
    end
    assign _6229 = f_act_en ? _6228 : f_tx_sr;
    assign _252 = _6229;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6232 <= _1870;
        else
            _6232 <= _252;
    end
    assign _6236 = _630 ? _6235 : _6232;
    assign f_tx_sr = _6236;
    assign _1029 = f_tx_sr[0:0];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6253 <= _1870;
        else
            _6253 <= _3110;
    end
    assign _255 = host_cnt_b;
    assign _6247 = _261 + _3335;
    assign _257 = host_cnt_a;
    assign _259 = host_cnt_updown;
    assign _6248 = _259 ? _6247 : _257;
    assign _6245 = _261 - _3335;
    assign _6242 = _718[30:29];
    assign _6240 = _1266[99:98];
    assign _6239 = _1260[99:98];
    assign _6238 = _1254[99:98];
    assign _6237 = _646[99:98];
    always @* begin
        case (f_winner)
        0:
            _6241 = _6237;
        1:
            _6241 = _6238;
        2:
            _6241 = _6239;
        default:
            _6241 = _6240;
        endcase
    end
    assign _6243 = f_entry_now ? _6242 : _6241;
    always @* begin
        case (_6243)
        0:
            _6249 = _261;
        1:
            _6249 = _6245;
        2:
            _6249 = _6248;
        default:
            _6249 = _255;
        endcase
    end
    assign _6250 = f_act_en ? _6249 : _261;
    assign _260 = _6250;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3110 <= _1870;
        else
            _3110 <= _260;
    end
    assign _6254 = _630 ? _6253 : _3110;
    assign _261 = _6254;
    assign _1028 = _261 == _1870;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6282 <= _2759;
        else
            _6282 <= _6279;
    end
    assign _5639 = 9'b000000000;
    assign f_tx_head_mark = _5634[8:8];
    assign _5637 = { f_tx_head_mark,
                     _5636 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5640 <= _5639;
        else
            _5640 <= _5637;
    end
    assign _5641 = _1038 ? _5637 : _5640;
    assign _6274 = _5641[8:8];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1045 <= vdd;
        else
            _1045 <= f_tx_empty;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6257 <= _2847;
        else
            if (f_slot)
                _6257 <= _267;
    end
    assign _262 = _6257;
    assign _6262 = ~ f_slot;
    assign _264 = host_role_b;
    assign _266 = host_role;
    assign _6258 = f_slot ? _264 : _266;
    assign _6259 = f_start_ok ? _6258 : _269;
    assign _267 = _6259;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6263 <= _2847;
        else
            if (_6262)
                _6263 <= _267;
    end
    assign _268 = _6263;
    assign _6264 = f_slot ? _262 : _268;
    assign _269 = _6264;
    assign _1040 = _269 == _1907;
    assign _1041 = ~ _1040;
    assign _1046 = _1041 | _1045;
    assign _1047 = _1038 ? f_tx_empty : _1046;
    assign _6272 = ~ _1047;
    assign _6271 = ~ f_tb_load;
    assign _6273 = _6271 & _6272;
    assign _6275 = _6273 & _6274;
    assign _6268 = f_a_tx_op == _2822;
    assign _6266 = f_a_tx_op == _1907;
    assign _6269 = _6266 | _6268;
    assign _6270 = f_act_en & _6269;
    assign _6276 = _6270 ? _6275 : f_tx_last;
    assign _270 = _6276;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6279 <= _2759;
        else
            _6279 <= _270;
    end
    assign _6283 = _630 ? _6282 : _6279;
    assign f_tx_last = _6283;
    assign _1396 = _1254[62:62];
    assign _1395 = _1393 == _2764;
    assign _1397 = _1395 & _1396;
    assign _1398 = _1397 & f_tx_last;
    assign _1399 = ~ _1398;
    assign _1393 = _1254[61:58];
    always @* begin
        case (_1393)
        0:
            _1400 = _1399;
        1:
            _1400 = _1028;
        2:
            _1400 = _1029;
        3:
            _1400 = _1030;
        4:
            _1400 = _1047;
        5:
            _1400 = _1054;
        6:
            _1400 = f_flag6;
        7:
            _1400 = f_match_a;
        8:
            _1400 = _1105;
        9:
            _1400 = _1113;
        10:
            _1400 = _1121;
        11:
            _1400 = _1129;
        12:
            _1400 = _1139;
        13:
            _1400 = f_flag13;
        14:
            _1400 = _1174;
        default:
            _1400 = f_flag15;
        endcase
    end
    assign _1401 = _1400 ^ _1396;
    assign _1388 = _1254[57:42];
    assign _1390 = _1388 == _4114;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1383 <= _1720;
        else
            _1383 <= _1380;
    end
    assign _1374 = _698[105:90];
    assign _1373 = _277[105:90];
    assign _1371 = f_beat == _2788;
    assign _1372 = f_in_fetch & _1371;
    assign _1375 = _1372 ? _1374 : _1373;
    assign _1376 = { gnd,
                     _1375 };
    assign _1377 = _1376 + _1355;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1380 <= _1720;
        else
            _1380 <= _1377;
    end
    assign _1384 = _630 ? _1383 : _1380;
    assign _1385 = _1384 < _1302;
    assign _1386 = ~ _1385;
    assign _1366 = _1254[41:26];
    assign _1368 = _1366 == _1772;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1362 <= _1720;
        else
            _1362 <= _1359;
    end
    assign _1355 = { _1648,
                     _1354 };
    assign _1307 = _698[89:74];
    assign _1306 = _277[89:74];
    assign _1304 = f_beat == _2788;
    assign _1305 = f_in_fetch & _1304;
    assign _1308 = _1305 ? _1307 : _1306;
    assign _1309 = { gnd,
                     _1308 };
    assign _1356 = _1309 + _1355;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1359 <= _1720;
        else
            _1359 <= _1356;
    end
    assign _1363 = _630 ? _1362 : _1359;
    assign _1302 = { gnd,
                     _1299 };
    assign _1364 = _1302 < _1363;
    assign _1365 = ~ _1364;
    assign _1369 = _1365 | _1368;
    assign _1387 = _1369 & _1386;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6319 <= _1772;
        else
            _6319 <= _6316;
    end
    assign _6310 = { _4134,
                     _6309 };
    assign _6303 = f_pre_fix & f_tick;
    assign _6304 = { _8122,
                     _6303 };
    assign _6300 = _273 + _8119;
    assign _6296 = _273 == _4114;
    assign _6297 = ~ _6296;
    assign _6298 = f_tick & _6297;
    assign _6301 = _6298 ? _6300 : _273;
    assign _6293 = f_ent_rst[2:2];
    assign _6294 = f_pre_fix & _6293;
    assign _6305 = _6294 ? _6304 : _6301;
    assign _6291 = f_a_rst[2:2];
    assign _6292 = f_act_en & _6291;
    assign _6311 = _6292 ? _6310 : _6305;
    assign _6313 = f_start_ok ? _1772 : _6311;
    assign _272 = _6313;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6316 <= _1772;
        else
            _6316 <= _272;
    end
    assign _6320 = _630 ? _6319 : _6316;
    assign _273 = _6320;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8078 <= _1772;
        else
            _8078 <= _8075;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1752 <= _2793;
        else
            _1752 <= _1749;
    end
    assign _1684 = _1654[0:0];
    assign _1686 = _1684 ? _974 : _2793;
    assign _1681 = _1654[1:1];
    assign _1683 = _1681 ? _944 : _2793;
    assign _1687 = _1683 < _1686;
    assign _1688 = _1687 ? _1686 : _1683;
    assign _1676 = _1654[2:2];
    assign _1678 = _1676 ? _912 : _2793;
    assign _1673 = _1654[3:3];
    assign _1675 = _1673 ? _882 : _2793;
    assign _1679 = _1675 < _1678;
    assign _1680 = _1679 ? _1678 : _1675;
    assign _1689 = _1680 < _1688;
    assign _1690 = _1689 ? _1688 : _1680;
    assign _1666 = _1654[4:4];
    assign _1668 = _1666 ? _848 : _2793;
    assign _1663 = _1654[5:5];
    assign _1665 = _1663 ? _818 : _2793;
    assign _1669 = _1665 < _1668;
    assign _1670 = _1669 ? _1668 : _1665;
    assign _1658 = _1654[6:6];
    assign _1660 = _1658 ? _786 : _2793;
    assign _1653 = _698[39:32];
    assign _1652 = _610[39:32];
    assign _1650 = f_beat == _2782;
    assign _1651 = f_in_fetch & _1650;
    assign _1654 = _1651 ? _1653 : _1652;
    assign _1655 = _1654[7:7];
    assign _1657 = _1655 ? _756 : _2793;
    assign _1661 = _1657 < _1660;
    assign _1662 = _1661 ? _1660 : _1657;
    assign _1671 = _1662 < _1670;
    assign _1672 = _1671 ? _1670 : _1662;
    assign _1691 = _1672 < _1690;
    assign _1692 = _1691 ? _1690 : _1672;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1749 <= _2793;
        else
            _1749 <= _1692;
    end
    assign f_adjage3 = _630 ? _1752 : _1749;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1583 <= _2793;
        else
            _1583 <= _1580;
    end
    assign _1515 = _1485[0:0];
    assign _1517 = _1515 ? _974 : _2793;
    assign _1512 = _1485[1:1];
    assign _1514 = _1512 ? _944 : _2793;
    assign _1518 = _1514 < _1517;
    assign _1519 = _1518 ? _1517 : _1514;
    assign _1507 = _1485[2:2];
    assign _1509 = _1507 ? _912 : _2793;
    assign _1504 = _1485[3:3];
    assign _1506 = _1504 ? _882 : _2793;
    assign _1510 = _1506 < _1509;
    assign _1511 = _1510 ? _1509 : _1506;
    assign _1520 = _1511 < _1519;
    assign _1521 = _1520 ? _1519 : _1511;
    assign _1497 = _1485[4:4];
    assign _1499 = _1497 ? _848 : _2793;
    assign _1494 = _1485[5:5];
    assign _1496 = _1494 ? _818 : _2793;
    assign _1500 = _1496 < _1499;
    assign _1501 = _1500 ? _1499 : _1496;
    assign _1489 = _1485[6:6];
    assign _1491 = _1489 ? _786 : _2793;
    assign _1484 = _698[55:48];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6328 <= _8166;
        else
            _6328 <= _2831;
    end
    assign _6323 = f_beat == _2786;
    assign _6324 = _6323 ? _698 : _275;
    assign _6321 = _615 == _1907;
    assign _6325 = _6321 ? _6324 : _275;
    assign _274 = _6325;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2831 <= _8166;
        else
            _2831 <= _274;
    end
    assign _6329 = _630 ? _6328 : _2831;
    assign _275 = _6329;
    assign _1483 = _275[55:48];
    assign _1481 = f_beat == _2786;
    assign _1482 = f_in_fetch & _1481;
    assign _1485 = _1482 ? _1484 : _1483;
    assign _1486 = _1485[7:7];
    assign _1488 = _1486 ? _756 : _2793;
    assign _1492 = _1488 < _1491;
    assign _1493 = _1492 ? _1491 : _1488;
    assign _1502 = _1493 < _1501;
    assign _1503 = _1502 ? _1501 : _1493;
    assign _1522 = _1503 < _1521;
    assign _1523 = _1522 ? _1521 : _1503;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1580 <= _2793;
        else
            _1580 <= _1523;
    end
    assign f_adjage2 = _630 ? _1583 : _1580;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1414 <= _2793;
        else
            _1414 <= _1411;
    end
    assign _1346 = _1316[0:0];
    assign _1348 = _1346 ? _974 : _2793;
    assign _1343 = _1316[1:1];
    assign _1345 = _1343 ? _944 : _2793;
    assign _1349 = _1345 < _1348;
    assign _1350 = _1349 ? _1348 : _1345;
    assign _1338 = _1316[2:2];
    assign _1340 = _1338 ? _912 : _2793;
    assign _1335 = _1316[3:3];
    assign _1337 = _1335 ? _882 : _2793;
    assign _1341 = _1337 < _1340;
    assign _1342 = _1341 ? _1340 : _1337;
    assign _1351 = _1342 < _1350;
    assign _1352 = _1351 ? _1350 : _1342;
    assign _1328 = _1316[4:4];
    assign _1330 = _1328 ? _848 : _2793;
    assign _1325 = _1316[5:5];
    assign _1327 = _1325 ? _818 : _2793;
    assign _1331 = _1327 < _1330;
    assign _1332 = _1331 ? _1330 : _1327;
    assign _1320 = _1316[6:6];
    assign _1322 = _1320 ? _786 : _2793;
    assign _1315 = _698[71:64];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6337 <= _8166;
        else
            _6337 <= _2835;
    end
    assign _6332 = f_beat == _2788;
    assign _6333 = _6332 ? _698 : _277;
    assign _6330 = _615 == _1907;
    assign _6334 = _6330 ? _6333 : _277;
    assign _276 = _6334;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2835 <= _8166;
        else
            _2835 <= _276;
    end
    assign _6338 = _630 ? _6337 : _2835;
    assign _277 = _6338;
    assign _1314 = _277[71:64];
    assign _1312 = f_beat == _2788;
    assign _1313 = f_in_fetch & _1312;
    assign _1316 = _1313 ? _1315 : _1314;
    assign _1317 = _1316[7:7];
    assign _1319 = _1317 ? _756 : _2793;
    assign _1323 = _1319 < _1322;
    assign _1324 = _1323 ? _1322 : _1319;
    assign _1333 = _1324 < _1332;
    assign _1334 = _1333 ? _1332 : _1324;
    assign _1353 = _1334 < _1352;
    assign _1354 = _1353 ? _1352 : _1334;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1411 <= _2793;
        else
            _1411 <= _1354;
    end
    assign f_adjage1 = _630 ? _1414 : _1411;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1204 <= _2793;
        else
            _1204 <= _1201;
    end
    assign _972 = { _2847,
                    f_tick };
    assign _969 = { _2847,
                    f_tick };
    assign _966 = f_tage0 + _2791;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6349 <= _2793;
        else
            _6349 <= _6346;
    end
    assign _6340 = _615 == _2822;
    assign _6342 = _6340 ? _2793 : f_tage0;
    assign _6339 = _615 == _1907;
    assign _6343 = _6339 ? _973 : _6342;
    assign _278 = _6343;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6346 <= _2793;
        else
            _6346 <= _278;
    end
    assign _6350 = _630 ? _6349 : _6346;
    assign f_tage0 = _6350;
    assign _961 = f_tage0 == _2003;
    assign _962 = ~ _961;
    assign _959 = f_changed[0:0];
    assign _963 = _959 & _962;
    assign _964 = _963 & f_tick;
    assign _967 = _964 ? _966 : f_tage0;
    assign _956 = f_changed[0:0];
    assign _957 = ~ _956;
    assign _955 = f_chg_now[0:0];
    assign _958 = _955 & _957;
    assign _970 = _958 ? _969 : _967;
    assign _952 = f_changed[0:0];
    assign _951 = f_chg_now[0:0];
    assign _953 = _951 | _952;
    assign _954 = f_pre_fix & _953;
    assign _973 = _954 ? _972 : _970;
    assign _948 = f_changed_all[0:0];
    assign _949 = f_in_fetch & _948;
    assign _974 = _949 ? _973 : _2793;
    assign _946 = _708[0:0];
    assign _975 = _946 ? _974 : _2793;
    assign _942 = { _2847,
                    f_tick };
    assign _939 = { _2847,
                    f_tick };
    assign _936 = f_tage1 + _2791;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6361 <= _2793;
        else
            _6361 <= _6358;
    end
    assign _6352 = _615 == _2822;
    assign _6354 = _6352 ? _2793 : f_tage1;
    assign _6351 = _615 == _1907;
    assign _6355 = _6351 ? _943 : _6354;
    assign _280 = _6355;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6358 <= _2793;
        else
            _6358 <= _280;
    end
    assign _6362 = _630 ? _6361 : _6358;
    assign f_tage1 = _6362;
    assign _931 = f_tage1 == _2003;
    assign _932 = ~ _931;
    assign _929 = f_changed[1:1];
    assign _933 = _929 & _932;
    assign _934 = _933 & f_tick;
    assign _937 = _934 ? _936 : f_tage1;
    assign _926 = f_changed[1:1];
    assign _927 = ~ _926;
    assign _925 = f_chg_now[1:1];
    assign _928 = _925 & _927;
    assign _940 = _928 ? _939 : _937;
    assign _922 = f_changed[1:1];
    assign _921 = f_chg_now[1:1];
    assign _923 = _921 | _922;
    assign _924 = f_pre_fix & _923;
    assign _943 = _924 ? _942 : _940;
    assign _918 = f_changed_all[1:1];
    assign _919 = f_in_fetch & _918;
    assign _944 = _919 ? _943 : _2793;
    assign _916 = _708[1:1];
    assign _945 = _916 ? _944 : _2793;
    assign _976 = _945 < _975;
    assign _977 = _976 ? _975 : _945;
    assign _910 = { _2847,
                    f_tick };
    assign _907 = { _2847,
                    f_tick };
    assign _904 = f_tage2 + _2791;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6373 <= _2793;
        else
            _6373 <= _6370;
    end
    assign _6364 = _615 == _2822;
    assign _6366 = _6364 ? _2793 : f_tage2;
    assign _6363 = _615 == _1907;
    assign _6367 = _6363 ? _911 : _6366;
    assign _282 = _6367;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6370 <= _2793;
        else
            _6370 <= _282;
    end
    assign _6374 = _630 ? _6373 : _6370;
    assign f_tage2 = _6374;
    assign _899 = f_tage2 == _2003;
    assign _900 = ~ _899;
    assign _897 = f_changed[2:2];
    assign _901 = _897 & _900;
    assign _902 = _901 & f_tick;
    assign _905 = _902 ? _904 : f_tage2;
    assign _894 = f_changed[2:2];
    assign _895 = ~ _894;
    assign _893 = f_chg_now[2:2];
    assign _896 = _893 & _895;
    assign _908 = _896 ? _907 : _905;
    assign _890 = f_changed[2:2];
    assign _889 = f_chg_now[2:2];
    assign _891 = _889 | _890;
    assign _892 = f_pre_fix & _891;
    assign _911 = _892 ? _910 : _908;
    assign _886 = f_changed_all[2:2];
    assign _887 = f_in_fetch & _886;
    assign _912 = _887 ? _911 : _2793;
    assign _884 = _708[2:2];
    assign _913 = _884 ? _912 : _2793;
    assign _880 = { _2847,
                    f_tick };
    assign _877 = { _2847,
                    f_tick };
    assign _874 = f_tage3 + _2791;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6385 <= _2793;
        else
            _6385 <= _6382;
    end
    assign _6376 = _615 == _2822;
    assign _6378 = _6376 ? _2793 : f_tage3;
    assign _6375 = _615 == _1907;
    assign _6379 = _6375 ? _881 : _6378;
    assign _284 = _6379;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6382 <= _2793;
        else
            _6382 <= _284;
    end
    assign _6386 = _630 ? _6385 : _6382;
    assign f_tage3 = _6386;
    assign _869 = f_tage3 == _2003;
    assign _870 = ~ _869;
    assign _867 = f_changed[3:3];
    assign _871 = _867 & _870;
    assign _872 = _871 & f_tick;
    assign _875 = _872 ? _874 : f_tage3;
    assign _864 = f_changed[3:3];
    assign _865 = ~ _864;
    assign _863 = f_chg_now[3:3];
    assign _866 = _863 & _865;
    assign _878 = _866 ? _877 : _875;
    assign _860 = f_changed[3:3];
    assign _859 = f_chg_now[3:3];
    assign _861 = _859 | _860;
    assign _862 = f_pre_fix & _861;
    assign _881 = _862 ? _880 : _878;
    assign _856 = f_changed_all[3:3];
    assign _857 = f_in_fetch & _856;
    assign _882 = _857 ? _881 : _2793;
    assign _854 = _708[3:3];
    assign _883 = _854 ? _882 : _2793;
    assign _914 = _883 < _913;
    assign _915 = _914 ? _913 : _883;
    assign _978 = _915 < _977;
    assign _979 = _978 ? _977 : _915;
    assign _846 = { _2847,
                    f_tick };
    assign _843 = { _2847,
                    f_tick };
    assign _840 = f_tage4 + _2791;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6397 <= _2793;
        else
            _6397 <= _6394;
    end
    assign _6388 = _615 == _2822;
    assign _6390 = _6388 ? _2793 : f_tage4;
    assign _6387 = _615 == _1907;
    assign _6391 = _6387 ? _847 : _6390;
    assign _286 = _6391;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6394 <= _2793;
        else
            _6394 <= _286;
    end
    assign _6398 = _630 ? _6397 : _6394;
    assign f_tage4 = _6398;
    assign _835 = f_tage4 == _2003;
    assign _836 = ~ _835;
    assign _833 = f_changed[4:4];
    assign _837 = _833 & _836;
    assign _838 = _837 & f_tick;
    assign _841 = _838 ? _840 : f_tage4;
    assign _830 = f_changed[4:4];
    assign _831 = ~ _830;
    assign _829 = f_chg_now[4:4];
    assign _832 = _829 & _831;
    assign _844 = _832 ? _843 : _841;
    assign _826 = f_changed[4:4];
    assign _825 = f_chg_now[4:4];
    assign _827 = _825 | _826;
    assign _828 = f_pre_fix & _827;
    assign _847 = _828 ? _846 : _844;
    assign _822 = f_changed_all[4:4];
    assign _823 = f_in_fetch & _822;
    assign _848 = _823 ? _847 : _2793;
    assign _820 = _708[4:4];
    assign _849 = _820 ? _848 : _2793;
    assign _816 = { _2847,
                    f_tick };
    assign _813 = { _2847,
                    f_tick };
    assign _810 = f_tage5 + _2791;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6409 <= _2793;
        else
            _6409 <= _6406;
    end
    assign _6400 = _615 == _2822;
    assign _6402 = _6400 ? _2793 : f_tage5;
    assign _6399 = _615 == _1907;
    assign _6403 = _6399 ? _817 : _6402;
    assign _288 = _6403;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6406 <= _2793;
        else
            _6406 <= _288;
    end
    assign _6410 = _630 ? _6409 : _6406;
    assign f_tage5 = _6410;
    assign _805 = f_tage5 == _2003;
    assign _806 = ~ _805;
    assign _803 = f_changed[5:5];
    assign _807 = _803 & _806;
    assign _808 = _807 & f_tick;
    assign _811 = _808 ? _810 : f_tage5;
    assign _800 = f_changed[5:5];
    assign _801 = ~ _800;
    assign _799 = f_chg_now[5:5];
    assign _802 = _799 & _801;
    assign _814 = _802 ? _813 : _811;
    assign _796 = f_changed[5:5];
    assign _795 = f_chg_now[5:5];
    assign _797 = _795 | _796;
    assign _798 = f_pre_fix & _797;
    assign _817 = _798 ? _816 : _814;
    assign _792 = f_changed_all[5:5];
    assign _793 = f_in_fetch & _792;
    assign _818 = _793 ? _817 : _2793;
    assign _790 = _708[5:5];
    assign _819 = _790 ? _818 : _2793;
    assign _850 = _819 < _849;
    assign _851 = _850 ? _849 : _819;
    assign _784 = { _2847,
                    f_tick };
    assign _781 = { _2847,
                    f_tick };
    assign _778 = f_tage6 + _2791;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6421 <= _2793;
        else
            _6421 <= _6418;
    end
    assign _6412 = _615 == _2822;
    assign _6414 = _6412 ? _2793 : f_tage6;
    assign _6411 = _615 == _1907;
    assign _6415 = _6411 ? _785 : _6414;
    assign _290 = _6415;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6418 <= _2793;
        else
            _6418 <= _290;
    end
    assign _6422 = _630 ? _6421 : _6418;
    assign f_tage6 = _6422;
    assign _773 = f_tage6 == _2003;
    assign _774 = ~ _773;
    assign _771 = f_changed[6:6];
    assign _775 = _771 & _774;
    assign _776 = _775 & f_tick;
    assign _779 = _776 ? _778 : f_tage6;
    assign _768 = f_changed[6:6];
    assign _769 = ~ _768;
    assign _767 = f_chg_now[6:6];
    assign _770 = _767 & _769;
    assign _782 = _770 ? _781 : _779;
    assign _764 = f_changed[6:6];
    assign _763 = f_chg_now[6:6];
    assign _765 = _763 | _764;
    assign _766 = f_pre_fix & _765;
    assign _785 = _766 ? _784 : _782;
    assign _760 = f_changed_all[6:6];
    assign _761 = f_in_fetch & _760;
    assign _786 = _761 ? _785 : _2793;
    assign _758 = _708[6:6];
    assign _787 = _758 ? _786 : _2793;
    assign _754 = { _2847,
                    f_tick };
    assign _751 = { _2847,
                    f_tick };
    assign _748 = f_tage7 + _2791;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6433 <= _2793;
        else
            _6433 <= _6430;
    end
    assign _6424 = _615 == _2822;
    assign _6426 = _6424 ? _2793 : f_tage7;
    assign _6423 = _615 == _1907;
    assign _6427 = _6423 ? _755 : _6426;
    assign _292 = _6427;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6430 <= _2793;
        else
            _6430 <= _292;
    end
    assign _6434 = _630 ? _6433 : _6430;
    assign f_tage7 = _6434;
    assign _734 = f_tage7 == _2003;
    assign _735 = ~ _734;
    assign _732 = f_changed[7:7];
    assign _736 = _732 & _735;
    assign _746 = _736 & f_tick;
    assign _749 = _746 ? _748 : f_tage7;
    assign _729 = f_changed[7:7];
    assign _730 = ~ _729;
    assign _728 = f_chg_now[7:7];
    assign _731 = _728 & _730;
    assign _752 = _731 ? _751 : _749;
    assign _725 = f_changed[7:7];
    assign _724 = f_chg_now[7:7];
    assign _726 = _724 | _725;
    assign _727 = f_pre_fix & _726;
    assign _755 = _727 ? _754 : _752;
    assign _711 = f_changed_all[7:7];
    assign _712 = f_in_fetch & _711;
    assign _756 = _712 ? _755 : _2793;
    assign _707 = _698[87:80];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8028 <= _8166;
        else
            _8028 <= _2839;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _697 <= _8166;
        else
            _697 <= _587;
    end
    assign _8013 = _7885[0:0];
    assign _8014 = _7845 & _8013;
    assign _8012 = _7837[7:0];
    always @(posedge _625) begin
        if (_8014)
            _8015[_7829] <= _8012;
    end
    assign _8016 = _8015[_7829];
    always @(posedge _625) begin
        if (_7898)
            _8019 <= _8016;
    end
    assign _8005 = _7885[1:1];
    assign _8006 = _7845 & _8005;
    assign _8004 = _7837[15:8];
    always @(posedge _625) begin
        if (_8006)
            _8007[_7829] <= _8004;
    end
    assign _8008 = _8007[_7829];
    always @(posedge _625) begin
        if (_7898)
            _8011 <= _8008;
    end
    assign _7997 = _7885[2:2];
    assign _7998 = _7845 & _7997;
    assign _7996 = _7837[23:16];
    always @(posedge _625) begin
        if (_7998)
            _7999[_7829] <= _7996;
    end
    assign _8000 = _7999[_7829];
    always @(posedge _625) begin
        if (_7898)
            _8003 <= _8000;
    end
    assign _7989 = _7885[3:3];
    assign _7990 = _7845 & _7989;
    assign _7988 = _7837[31:24];
    always @(posedge _625) begin
        if (_7990)
            _7991[_7829] <= _7988;
    end
    assign _7992 = _7991[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7995 <= _7992;
    end
    assign _7981 = _7885[4:4];
    assign _7982 = _7845 & _7981;
    assign _7980 = _7837[39:32];
    always @(posedge _625) begin
        if (_7982)
            _7983[_7829] <= _7980;
    end
    assign _7984 = _7983[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7987 <= _7984;
    end
    assign _7973 = _7885[5:5];
    assign _7974 = _7845 & _7973;
    assign _7972 = _7837[47:40];
    always @(posedge _625) begin
        if (_7974)
            _7975[_7829] <= _7972;
    end
    assign _7976 = _7975[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7979 <= _7976;
    end
    assign _7965 = _7885[6:6];
    assign _7966 = _7845 & _7965;
    assign _7964 = _7837[55:48];
    always @(posedge _625) begin
        if (_7966)
            _7967[_7829] <= _7964;
    end
    assign _7968 = _7967[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7971 <= _7968;
    end
    assign _7957 = _7885[7:7];
    assign _7958 = _7845 & _7957;
    assign _7956 = _7837[63:56];
    always @(posedge _625) begin
        if (_7958)
            _7959[_7829] <= _7956;
    end
    assign _7960 = _7959[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7963 <= _7960;
    end
    assign _7949 = _7885[8:8];
    assign _7950 = _7845 & _7949;
    assign _7948 = _7837[71:64];
    always @(posedge _625) begin
        if (_7950)
            _7951[_7829] <= _7948;
    end
    assign _7952 = _7951[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7955 <= _7952;
    end
    assign _7941 = _7885[9:9];
    assign _7942 = _7845 & _7941;
    assign _7940 = _7837[79:72];
    always @(posedge _625) begin
        if (_7942)
            _7943[_7829] <= _7940;
    end
    assign _7944 = _7943[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7947 <= _7944;
    end
    assign _7933 = _7885[10:10];
    assign _7934 = _7845 & _7933;
    assign _7932 = _7837[87:80];
    always @(posedge _625) begin
        if (_7934)
            _7935[_7829] <= _7932;
    end
    assign _7936 = _7935[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7939 <= _7936;
    end
    assign _7925 = _7885[11:11];
    assign _7926 = _7845 & _7925;
    assign _7924 = _7837[95:88];
    always @(posedge _625) begin
        if (_7926)
            _7927[_7829] <= _7924;
    end
    assign _7928 = _7927[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7931 <= _7928;
    end
    assign _7917 = _7885[12:12];
    assign _7918 = _7845 & _7917;
    assign _7916 = _7837[103:96];
    always @(posedge _625) begin
        if (_7918)
            _7919[_7829] <= _7916;
    end
    assign _7920 = _7919[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7923 <= _7920;
    end
    assign _7909 = _7885[13:13];
    assign _7910 = _7845 & _7909;
    assign _7908 = _7837[111:104];
    always @(posedge _625) begin
        if (_7910)
            _7911[_7829] <= _7908;
    end
    assign _7912 = _7911[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7915 <= _7912;
    end
    assign _7901 = _7885[14:14];
    assign _7902 = _7845 & _7901;
    assign _7900 = _7837[119:112];
    always @(posedge _625) begin
        if (_7902)
            _7903[_7829] <= _7900;
    end
    assign _7904 = _7903[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7907 <= _7904;
    end
    assign _7896 = ~ _7844;
    assign _7893 = f_pkt_g0 | f_pkt_g1;
    assign _7894 = _7893 | f_tb_rd;
    assign _7895 = _7894 | f_pkt_gh;
    assign _7897 = _7895 & _7896;
    assign _7892 = f_fetch_rd | f_sweeping;
    assign _7898 = _7892 | _7897;
    assign _7884 = _7876 & _7874;
    assign _7883 = _7876 & _7872;
    assign _7882 = _7876 & _7870;
    assign _7881 = _7876 & _7868;
    assign _7880 = _7876 & _7865;
    assign _7879 = _7876 & _7862;
    assign _7878 = _7876 & _7858;
    assign _7876 = ~ _7849;
    assign _7877 = _7876 & _7854;
    assign _7874 = _7867 & _7864;
    assign _7875 = _7849 & _7874;
    assign _7872 = _7867 & _7861;
    assign _7873 = _7849 & _7872;
    assign _7870 = _7867 & _7857;
    assign _7871 = _7849 & _7870;
    assign _7867 = ~ _7850;
    assign _7868 = _7867 & _7853;
    assign _7869 = _7849 & _7868;
    assign _7864 = _7860 & _7856;
    assign _7865 = _7850 & _7864;
    assign _7866 = _7849 & _7865;
    assign _7860 = ~ _7851;
    assign _7861 = _7860 & _7852;
    assign _7862 = _7850 & _7861;
    assign _7863 = _7849 & _7862;
    assign _7856 = ~ _7852;
    assign _7857 = _7851 & _7856;
    assign _7858 = _7850 & _7857;
    assign _7859 = _7849 & _7858;
    assign _7852 = _7848[0:0];
    assign _7851 = _7848[1:1];
    assign _7853 = _7851 & _7852;
    assign _7850 = _7848[2:2];
    assign _7854 = _7850 & _7853;
    assign _7847 = _318[3:0];
    assign _7846 = _6767[3:0];
    assign _7848 = f_store_we ? _7847 : _7846;
    assign _7849 = _7848[3:3];
    assign _7855 = _7849 & _7854;
    assign _7885 = { _7855,
                     _7859,
                     _7863,
                     _7866,
                     _7869,
                     _7871,
                     _7873,
                     _7875,
                     _7877,
                     _7878,
                     _7879,
                     _7880,
                     _7881,
                     _7882,
                     _7883,
                     _7884 };
    assign _7886 = _7885[15:15];
    assign _7843 = f_pkt_gh & _6512;
    assign _7840 = f_pkt_g1 & _3029;
    assign _7839 = f_pkt_g0 & _2989;
    assign _7841 = _7839 | _7840;
    assign _7842 = _7841 | f_tb_wr;
    assign _7844 = _7842 | _7843;
    assign _7845 = f_store_we | _7844;
    assign _7887 = _7845 & _7886;
    assign _295 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _6441 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _297 = _6441;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wd0 <= _1870;
        else
            f_pkt_wd0 <= _297;
    end
    assign f_pkt_pd1 = g_byte;
    assign _6448 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _299 = _6448;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wd1 <= _1870;
        else
            f_pkt_wd1 <= _299;
    end
    assign _6452 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _300 = _6452;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_w <= _1870;
        else
            f_tb_w <= _300;
    end
    assign _302 = host_pkt_wdata;
    assign _6460 = _6456 ? _302 : _6459;
    assign _303 = _6460;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6459 <= _1870;
        else
            _6459 <= _303;
    end
    assign _7830 = f_tb_wv ? f_tb_w : _6459;
    assign _7831 = f_pkt_g1 ? f_pkt_wd1 : _7830;
    assign _7832 = f_pkt_g0 ? f_pkt_wd0 : _7831;
    assign _7833 = f_store_we ? _295 : _7832;
    assign _7834 = { _7833,
                     _7833 };
    assign _7835 = { _7834,
                     _7834 };
    assign _7836 = { _7835,
                     _7835 };
    assign _7837 = { _7836,
                     _7836 };
    assign _7838 = _7837[127:120];
    always @(posedge _625) begin
        if (_7887)
            _7888[_7829] <= _7838;
    end
    assign _7827 = f_beat[1:0];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6489 <= _6179;
        else
            _6489 <= _2811;
    end
    assign _305 = host_start_loc_b;
    assign _307 = host_start_loc;
    assign _6485 = f_slot ? _305 : _307;
    assign _6478 = _1266[110:105];
    assign _6477 = _1260[110:105];
    assign _6476 = _1254[110:105];
    assign _6475 = _646[110:105];
    always @* begin
        case (f_winner)
        0:
            _6479 = _6475;
        1:
            _6479 = _6476;
        2:
            _6479 = _6477;
        default:
            _6479 = _6478;
        endcase
    end
    assign _6480 = _6479 == _315;
    assign _6481 = ~ _6480;
    assign _6482 = _6481 ? _6479 : _315;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6468 <= _6179;
        else
            _6468 <= _6465;
    end
    assign _309 = host_recover_loc_b;
    assign _311 = host_recover_loc;
    assign _6461 = f_slot ? _309 : _311;
    assign _6462 = f_start_ok ? _6461 : _313;
    assign _312 = _6462;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6465 <= _6179;
        else
            _6465 <= _312;
    end
    assign _6469 = _630 ? _6468 : _6465;
    assign _313 = _6469;
    assign f_policy = _718[59:58];
    assign _6472 = f_policy == _2822;
    assign _6473 = _6472 ? _313 : _315;
    assign _6474 = f_viol_now ? _6473 : _315;
    assign _6483 = _1789 ? _6482 : _6474;
    assign _6470 = _615 == _2822;
    assign _6484 = _6470 ? _6483 : _315;
    assign _6486 = f_start_ok ? _6485 : _6484;
    assign _314 = _6486;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2811 <= _6179;
        else
            _2811 <= _314;
    end
    assign _6490 = _630 ? _6489 : _2811;
    assign _315 = _6490;
    assign _7828 = { _315,
                     _7827 };
    assign _6493 = 13'b0000000000001;
    assign _6494 = f_sw_cnt + _6493;
    assign _6492 = _5175 ? _4134 : f_sw_cnt;
    assign _6495 = f_sweeping ? _6494 : _6492;
    assign _316 = _6495;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_sw_cnt <= _4134;
        else
            f_sw_cnt <= _316;
    end
    assign _7825 = f_sw_cnt[11:4];
    assign _318 = host_rec_waddr;
    assign _7823 = _318[11:4];
    assign _6765 = f_pkt_addr0[11:0];
    assign _6499 = f_pkt_addr0[11:0];
    assign _6500 = f_pkt_acc0 ? _6499 : f_pkt_wa0;
    assign _319 = _6500;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wa0 <= _3695;
        else
            f_pkt_wa0 <= _319;
    end
    assign _6766 = f_pkt_tx_req0 ? _6765 : f_pkt_wa0;
    assign _6762 = f_pkt_addr1[11:0];
    assign _6504 = f_pkt_addr1[11:0];
    assign _6505 = f_pkt_acc1 ? _6504 : f_pkt_wa1;
    assign _320 = _6505;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wa1 <= _3695;
        else
            f_pkt_wa1 <= _320;
    end
    assign _6763 = f_pkt_tx_req1 ? _6762 : f_pkt_wa1;
    assign _6509 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _321 = _6509;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_wa <= _3695;
        else
            f_tb_wa <= _321;
    end
    assign _6760 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _6455 = ~ f_sweeping;
    assign _323 = host_pkt_addr;
    assign _3941 = { gnd,
                     _323 };
    assign _3942 = _3941 < _2933;
    assign _3943 = _325 & _3942;
    assign _325 = host_pkt_we;
    assign _6513 = _6456 ? _325 : _6512;
    assign _326 = _6513;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6512 <= _2759;
        else
            _6512 <= _326;
    end
    assign _6522 = ~ _6512;
    assign _6523 = f_pkt_gh & _6522;
    assign _327 = _6523;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3115 <= _2759;
        else
            _3115 <= _327;
    end
    assign _6516 = ~ f_tb_rv;
    assign _6514 = ~ f_tb_wv;
    assign _6515 = _3032 & _6514;
    assign _6517 = _6515 & _6516;
    assign f_pkt_gh = _6517 & f_pkt_host_v;
    assign _6526 = f_pkt_gh ? _2759 : f_pkt_host_v;
    assign _6528 = _6456 ? _2802 : _6526;
    assign _6530 = f_spec_we ? _2759 : _6528;
    assign _328 = _6530;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_host_v <= _2759;
        else
            f_pkt_host_v <= _328;
    end
    assign _6531 = f_pkt_host_v | _3115;
    assign _329 = _6531;
    assign _3944 = _329 | _3943;
    assign _3945 = _331 & _3944;
    assign _6453 = ~ _3945;
    assign _331 = host_pkt_req;
    assign _6454 = _331 & _6453;
    assign _6456 = _6454 & _6455;
    assign _6535 = _6456 ? _323 : _6534;
    assign _332 = _6535;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6534 <= _3695;
        else
            _6534 <= _332;
    end
    assign _6193 = ~ f_tb_wv;
    assign _6194 = _3032 & _6193;
    assign f_tb_rd = _6194 & f_tb_rv;
    assign _6537 = f_tb_rd ? _2759 : f_tb_rv;
    assign _6539 = _6181 ? _2802 : _6537;
    assign _6191 = f_stop_me | _611;
    assign _6192 = _2027 & _6191;
    assign _6541 = _6192 ? _2759 : _6539;
    assign _6542 = _2896 ? _400 : _6541;
    assign _333 = _6542;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_rv <= _2759;
        else
            f_tb_rv <= _333;
    end
    assign _6554 = f_tb_wr ? _2759 : f_tb_wv;
    assign _3030 = f_pkt_tx_req1 | _3029;
    assign _3031 = ~ _3030;
    assign _2990 = f_pkt_tx_req0 | _2989;
    assign _2991 = ~ _2990;
    assign _2992 = _2952 & _2991;
    assign _3032 = _2992 & _3031;
    assign f_tb_wr = _3032 & f_tb_wv;
    assign _2940 = ~ f_tb_wv;
    assign _3034 = _2940 | f_tb_wr;
    assign _2923 = 4'b0101;
    assign _2924 = _335 < _2923;
    assign _2925 = ~ _2924;
    assign _2920 = 4'b0110;
    assign _2921 = _335 < _2920;
    assign _2922 = ~ _2921;
    assign _2917 = 4'b0111;
    assign _2918 = _335 < _2917;
    assign _2919 = ~ _2918;
    assign _2914 = 4'b1000;
    assign _2915 = _335 < _2914;
    assign _2916 = ~ _2915;
    assign _2911 = 4'b1001;
    assign _2912 = _335 < _2911;
    assign _2913 = ~ _2912;
    assign _2908 = 4'b1010;
    assign _2909 = _335 < _2908;
    assign _2910 = ~ _2909;
    assign _2905 = 4'b1011;
    assign _335 = host_tbl_size;
    assign _2906 = _335 < _2905;
    assign _2907 = ~ _2906;
    assign _2927 = { _2907,
                     _2910,
                     _2913,
                     _2916,
                     _2919,
                     _2922,
                     _2925,
                     _3041 };
    assign _2903 = 11'b00000000000;
    assign _6545 = f_tb_ptr[2:0];
    assign _6546 = { _6545,
                     f_rx_sr };
    assign _6543 = 11'b00000000001;
    assign _6544 = f_tb_ptr + _6543;
    assign _6547 = f_tb_addr ? _6546 : _6544;
    assign _6549 = f_tb_home ? _2903 : _6547;
    assign _2017 = f_w_rx_pin[1:0];
    assign _2019 = _2017 == _2822;
    assign f_tb_addr = _1892 & _2019;
    assign _2013 = f_w_rx_pin[1:0];
    assign _2015 = _2013 == _1907;
    assign f_tb_home = _1892 & _2015;
    assign _2021 = f_tb_home | f_tb_addr;
    assign _2022 = _2021 | f_tb_load;
    assign _2023 = _2022 | f_tb_store;
    assign _6181 = _2023 & _2027;
    assign _6550 = _6181 ? _6549 : f_tb_ptr;
    assign _2896 = f_start_ok & _2027;
    assign _6552 = _2896 ? _2903 : _6550;
    assign _336 = _6552;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_ptr <= _2903;
        else
            f_tb_ptr <= _336;
    end
    assign _2928 = f_tb_ptr & _2927;
    assign _2929 = { gnd,
                     _2928 };
    assign _338 = host_tbl_base;
    assign _2901 = { _338,
                     _2764 };
    assign f_tb_addr_now = _2901 | _2929;
    assign _2931 = { gnd,
                     f_tb_addr_now };
    assign _2934 = _2931 < _2933;
    assign _2935 = ~ _2934;
    assign _340 = host_tbl_ro;
    assign _2898 = ~ _340;
    assign _2024 = _579[4:4];
    assign _2025 = _2024 ^ f_slot;
    assign _2026 = _630 & _2025;
    assign _2027 = ~ _2026;
    assign _2897 = f_tb_store & _2027;
    assign _2899 = _2897 & _2898;
    assign _2936 = _2899 & _2935;
    assign f_tb_acc = _2936 & _3034;
    assign _6556 = f_tb_acc ? _2802 : _6554;
    assign _6558 = f_spec_we ? _2759 : _6556;
    assign _341 = _6558;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_wv <= _2759;
        else
            f_tb_wv <= _341;
    end
    assign _6759 = f_tb_wv | f_tb_rv;
    assign _6761 = _6759 ? _6760 : _6534;
    assign _6764 = f_pkt_g1 ? _6763 : _6761;
    assign _2969 = ~ _2968;
    assign _2964 = ~ _2963;
    assign _7805 = ~ _2049;
    assign _7806 = _582 & _7805;
    assign _7807 = _7806 | _2042;
    assign _7810 = _7807 ? _1907 : _2822;
    assign _7798 = ~ _2363;
    assign _7799 = _2231 & _7798;
    assign _7800 = _1100 | _7799;
    assign _7801 = _7800 | _7790;
    assign _7803 = _7801 ? _2822 : _7797;
    assign _7784 = g_run_0 + _2791;
    assign _7781 = g_run_0 + _2791;
    assign _7777 = vdd == g_last_0;
    assign _7775 = g_run_0 == _2793;
    assign _7776 = ~ _7775;
    assign _7778 = _7776 & _7777;
    assign _7782 = _7778 ? _7781 : _2791;
    assign _7773 = _564 == _2822;
    assign _7785 = _7773 ? _7784 : _7782;
    assign _7786 = _7785 == _343;
    assign _7767 = g_run_0 + _2791;
    assign _7763 = gnd == g_last_0;
    assign _7761 = g_run_0 == _2793;
    assign _7762 = ~ _7761;
    assign _7764 = _7762 & _7763;
    assign _7768 = _7764 ? _7767 : _2791;
    assign _7759 = _564 == _2822;
    assign _7770 = _7759 ? _2793 : _7768;
    assign _7771 = _7770 == _343;
    assign _7787 = _3204 ? _7786 : _7771;
    assign _7788 = _2234 & _7787;
    assign _7789 = ~ _7788;
    assign _7755 = g_left_0 == _5934;
    assign _7753 = g_left_0 == _6179;
    assign _7756 = _5993 ? _7755 : _7753;
    assign _7748 = g_cnt_0 + _8119;
    assign _7749 = _7748 == _2252;
    assign _7746 = g_cnt_0 == _2252;
    assign _7750 = _2320 ? _7749 : _7746;
    assign _7744 = ~ _3213;
    assign _7742 = ~ g_hunt_0;
    assign _7743 = _2312 & _7742;
    assign _7745 = _7743 & _7744;
    assign _7751 = _7745 & _7750;
    assign _7757 = _7751 & _7756;
    assign _7790 = _7757 & _7789;
    assign _7792 = _7790 ? _2031 : _7741;
    assign _7794 = _3213 ? _2847 : _7792;
    assign _7738 = _2363 ? _7736 : _2031;
    assign _7732 = _2040 & _2068;
    assign _7734 = _7732 ? _2822 : g_mode_0;
    assign _7736 = _2044 ? _2822 : _7734;
    assign _7739 = _2231 ? _7738 : _7736;
    assign _7741 = _3179 ? _2847 : _7739;
    assign _2308 = _2302 == _1772;
    assign _2305 = _2123 == _2302;
    assign _2296 = _552[15:2];
    assign _2297 = { _2847,
                     _2296 };
    assign _2293 = _552[15:1];
    assign _2294 = { _2759,
                     _2293 };
    assign _2298 = _2294 + _2297;
    assign _2290 = _552[15:1];
    assign _2291 = { _2759,
                     _2290 };
    assign _2288 = _582 & _2070;
    assign _2299 = _2288 ? _2298 : _2291;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2302 <= _1772;
        else
            _2302 <= _2299;
    end
    assign _2303 = g_ph_0 == _2302;
    assign _2287 = ~ _2189;
    assign _2304 = _2287 & _2303;
    assign _2306 = _2182 ? _2305 : _2304;
    assign _2309 = _2080 ? _2308 : _2306;
    assign _7724 = ~ _2162;
    assign _7722 = ~ _3193;
    assign _7720 = ~ _2049;
    assign _7721 = _2070 & _7720;
    assign _7723 = _7721 & _7722;
    assign _7725 = _7723 & _7724;
    assign _7718 = ~ _5974;
    assign _7719 = g_hunt_0 & _7718;
    assign _7726 = _7719 & _7725;
    assign _7727 = _2313 ? _7726 : _7717;
    assign _3211 = _3204 == _3210;
    assign _3212 = ~ _3211;
    assign _343 = host_lane0_stuff_len;
    assign _7709 = g_run_0 + _2791;
    assign _7710 = _3204 ? _7709 : _2793;
    assign _7705 = g_run_0 + _2791;
    assign _7701 = _3204 == g_last_0;
    assign _7699 = g_run_0 == _2793;
    assign _7700 = ~ _7699;
    assign _7702 = _7700 & _7701;
    assign _7706 = _7702 ? _7705 : _2791;
    assign _7697 = _564 == _2822;
    assign _7711 = _7697 ? _7710 : _7706;
    assign _7712 = _3213 ? _7695 : _7711;
    assign _7691 = g_run_0 + _2791;
    assign _7692 = _6698 ? _7691 : _2793;
    assign _7687 = g_run_0 + _2791;
    assign _7683 = _6698 == g_last_0;
    assign _7681 = g_run_0 == _2793;
    assign _7682 = ~ _7681;
    assign _7684 = _7682 & _7683;
    assign _7688 = _7684 ? _7687 : _2791;
    assign _7679 = _564 == _2822;
    assign _7693 = _7679 ? _7692 : _7688;
    assign _7694 = _2363 ? _7693 : g_run_0;
    assign _2046 = ~ _582;
    assign _7676 = ~ _2983;
    assign _7669 = _2968 ? _2802 : _2963;
    assign _344 = _2963;
    assign _2271 = ~ _344;
    assign _2265 = _579[2:2];
    assign _2264 = _579[0:0];
    assign _2266 = _2264 ^ _2265;
    assign _2267 = _630 & _2266;
    assign _2268 = ~ _2267;
    assign _2269 = ~ _2268;
    assign _7467 = _518 + _5934;
    assign _7465 = _518 - _5934;
    assign _7468 = _5440 ? _7467 : _7465;
    assign _3312 = _518 == _3599;
    assign _5439 = ~ _3312;
    assign _5436 = ~ _516;
    assign _346 = host_tx_push;
    assign _5437 = _346 & _5436;
    assign _7461 = _6756 ? _3342 : _2759;
    assign _3352 = _579[3:3];
    assign _3351 = _579[0:0];
    assign _3353 = _3351 ^ _3352;
    assign _3354 = _630 & _3353;
    assign _3355 = ~ _3354;
    assign _3347 = _579[3:3];
    assign _3346 = _579[1:1];
    assign _3348 = _3346 ^ _3347;
    assign _3349 = _630 & _3348;
    assign _3350 = ~ _3349;
    assign _3356 = _516 ? _3355 : _3350;
    assign _3343 = _496 & _512;
    assign _3344 = ~ _3343;
    assign _2734 = ~ g_rx_push;
    assign _2728 = g_bitpos + _2791;
    assign _2723 = ~ _2597;
    assign g_tx_bit = _2589 & _2721;
    assign _2724 = g_tx_bit & _2723;
    assign _2725 = _2724 & g_data_left;
    assign _2726 = _2687 | _2725;
    assign _2729 = _2726 ? _2728 : g_bitpos;
    assign _2731 = _2729 == _2793;
    assign _2732 = ~ _2731;
    assign _2712 = ~ _471;
    assign _2711 = _2710 & _512;
    assign _2713 = _2711 & _2712;
    assign _2733 = _2713 & _2732;
    assign _2735 = _2733 & _2734;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2738 <= _2759;
        else
            _2738 <= _2735;
    end
    assign _2698 = _2697 & _471;
    assign _2699 = ~ _2698;
    assign _2689 = g_bitpos == _2003;
    assign _2683 = g_cnt[5:0];
    assign _2684 = _2683 < _461;
    assign _2685 = ~ _2684;
    assign _2679 = g_cnt[15:6];
    assign _2681 = _2679 == _4131;
    assign _2682 = ~ _2681;
    assign _2686 = _2682 | _2685;
    assign _2676 = ~ g_hunt;
    assign _7449 = ~ _2413;
    assign _7450 = _512 & _7449;
    assign _7451 = _7450 | _2406;
    assign _7454 = _7451 ? _1907 : _2822;
    assign _7442 = ~ _2721;
    assign _7443 = _2589 & _7442;
    assign _7444 = _1134 | _7443;
    assign _7445 = _7444 | _7434;
    assign _7447 = _7445 ? _2822 : _7441;
    assign _7428 = g_run + _2791;
    assign _7425 = g_run + _2791;
    assign _7421 = vdd == g_last;
    assign _7419 = g_run == _2793;
    assign _7420 = ~ _7419;
    assign _7422 = _7420 & _7421;
    assign _7426 = _7422 ? _7425 : _2791;
    assign _7417 = _499 == _2822;
    assign _7429 = _7417 ? _7428 : _7426;
    assign _7430 = _7429 == _350;
    assign _7411 = g_run + _2791;
    assign _7407 = gnd == g_last;
    assign _7405 = g_run == _2793;
    assign _7406 = ~ _7405;
    assign _7408 = _7406 & _7407;
    assign _7412 = _7408 ? _7411 : _2791;
    assign _7403 = _499 == _2822;
    assign _7414 = _7403 ? _2793 : _7412;
    assign _7415 = _7414 == _350;
    assign _7431 = _3276 ? _7430 : _7415;
    assign _7432 = _2592 & _7431;
    assign _7433 = ~ _7432;
    assign _7399 = g_left == _5934;
    assign _7397 = g_left == _6179;
    assign _7400 = _5911 ? _7399 : _7397;
    assign _7392 = g_cnt + _8119;
    assign _7393 = _7392 == _2610;
    assign _7390 = g_cnt == _2610;
    assign _7394 = _2678 ? _7393 : _7390;
    assign _7388 = ~ _3285;
    assign _7386 = ~ g_hunt;
    assign _7387 = _2670 & _7386;
    assign _7389 = _7387 & _7388;
    assign _7395 = _7389 & _7394;
    assign _7401 = _7395 & _7400;
    assign _7434 = _7401 & _7433;
    assign _7436 = _7434 ? _2031 : _7385;
    assign _7438 = _3285 ? _2847 : _7436;
    assign _7382 = _2721 ? _7380 : _2031;
    assign _7376 = _2404 & _2432;
    assign _7378 = _7376 ? _2822 : g_mode;
    assign _7380 = _2408 ? _2822 : _7378;
    assign _7383 = _2589 ? _7382 : _7380;
    assign _6589 = _2721 ? _6588 : _6561;
    assign _6590 = _2589 ? _6589 : _6561;
    assign _347 = _6590;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6561 <= _2759;
        else
            _6561 <= _347;
    end
    assign _6602 = ~ _6588;
    assign _6600 = ~ f_lane1_out;
    assign _6601 = _6588 ? f_lane1_out : _6600;
    always @* begin
        case (_506)
        0:
            _6603 = _6588;
        1:
            _6603 = _6601;
        2:
            _6603 = _6602;
        default:
            _6603 = _6588;
        endcase
    end
    assign _6604 = _2721 ? _6603 : _2802;
    assign _6605 = _2589 ? _6604 : f_lane1_out;
    assign _6597 = ~ _2588;
    assign _6594 = _506 == _2822;
    assign _6591 = ~ _512;
    assign _6592 = _2402 & _6591;
    assign _6595 = _6592 & _6594;
    assign _6596 = _6595 & _2669;
    assign _6598 = _6596 & _6597;
    assign _6606 = _6598 ? _6561 : _6605;
    assign _6608 = _3251 ? _2802 : _6606;
    assign _6610 = _2710 ? _2802 : _6608;
    assign _6612 = _2697 ? _2802 : _6610;
    assign _6614 = _3236 ? _2802 : _6612;
    assign _348 = _6614;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _348;
    end
    assign _3249 = _2425 == f_lane1_out;
    assign _3250 = ~ _3249;
    assign _2666 = _2660 == _1772;
    assign _2663 = _2484 == _2660;
    assign _2654 = _485[15:2];
    assign _2655 = { _2847,
                     _2654 };
    assign _2651 = _485[15:1];
    assign _2652 = { _2759,
                     _2651 };
    assign _2656 = _2652 + _2655;
    assign _2648 = _485[15:1];
    assign _2649 = { _2759,
                     _2648 };
    assign _2646 = _512 & _2434;
    assign _2657 = _2646 ? _2656 : _2649;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2660 <= _1772;
        else
            _2660 <= _2657;
    end
    assign _2661 = g_ph == _2660;
    assign _2645 = ~ _2550;
    assign _2662 = _2645 & _2661;
    assign _2664 = _2543 ? _2663 : _2662;
    assign _2667 = _2444 ? _2666 : _2664;
    assign _7368 = ~ _2523;
    assign _7366 = ~ _3265;
    assign _7364 = ~ _2413;
    assign _7365 = _2434 & _7364;
    assign _7367 = _7365 & _7366;
    assign _7369 = _7367 & _7368;
    assign _7362 = ~ _5882;
    assign _7363 = g_hunt & _7362;
    assign _7370 = _7363 & _7369;
    assign _7371 = _2671 ? _7370 : _7361;
    assign _3283 = _3276 == _3282;
    assign _3284 = ~ _3283;
    assign _350 = host_lane1_stuff_len;
    assign _7353 = g_run + _2791;
    assign _7354 = _3276 ? _7353 : _2793;
    assign _7349 = g_run + _2791;
    assign _7345 = _3276 == g_last;
    assign _7343 = g_run == _2793;
    assign _7344 = ~ _7343;
    assign _7346 = _7344 & _7345;
    assign _7350 = _7346 ? _7349 : _2791;
    assign _7341 = _499 == _2822;
    assign _7355 = _7341 ? _7354 : _7350;
    assign _7356 = _3285 ? _7339 : _7355;
    assign _7335 = g_run + _2791;
    assign _7336 = _6588 ? _7335 : _2793;
    assign _7331 = g_run + _2791;
    assign _6617 = _3285 ? _6616 : _3276;
    assign _6615 = _2721 ? _6588 : g_last;
    assign _6616 = _2589 ? _6615 : g_last;
    assign _6618 = _2670 ? _6617 : _6616;
    assign _6620 = _2697 ? _2802 : _6618;
    assign _351 = _6620;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_last <= vdd;
        else
            g_last <= _351;
    end
    assign _3281 = ~ g_last;
    assign _3278 = _499 == _1907;
    assign _3282 = _3278 ? _3281 : gnd;
    assign _6585 = _6577[7:7];
    assign _6584 = _6577[6:6];
    assign _6583 = _6577[5:5];
    assign _6582 = _6577[4:4];
    assign _6581 = _6577[3:3];
    assign _6580 = _6577[2:2];
    assign _6579 = _6577[1:1];
    assign _6575 = _6567[7:7];
    assign _6574 = _6567[6:6];
    assign _6573 = _6567[5:5];
    assign _6572 = _6567[4:4];
    assign _6571 = _6567[3:3];
    assign _6570 = _6567[2:2];
    assign _6569 = _6567[1:1];
    assign _6568 = _6567[0:0];
    assign _6576 = { _6568,
                     _6569,
                     _6570,
                     _6571,
                     _6572,
                     _6573,
                     _6574,
                     _6575 };
    assign _6577 = _370 ? _6567 : _6576;
    assign _6578 = _6577[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _6586 = _6578;
        1:
            _6586 = _6579;
        2:
            _6586 = _6580;
        3:
            _6586 = _6581;
        4:
            _6586 = _6582;
        5:
            _6586 = _6583;
        6:
            _6586 = _6584;
        default:
            _6586 = _6585;
        endcase
    end
    assign _353 = host_lane1_crc_inv;
    assign _355 = host_lane1_init;
    assign _6656 = g_crc[30:0];
    assign _6658 = { _6656,
                     _2759 };
    assign _6649 = g_crc[31:31];
    assign _6650 = _3276 ^ _6649;
    assign _6652 = _6650 ? _357 : _3679;
    assign _6646 = g_crc[30:0];
    assign _6648 = { _6646,
                     _2759 };
    assign _6653 = _6648 ^ _6652;
    assign _6642 = g_cnt[5:0];
    assign _6643 = _6642 < _463;
    assign _6644 = ~ _6643;
    assign _6637 = g_cnt[15:6];
    assign _6639 = _6637 == _4131;
    assign _6640 = ~ _6639;
    assign _6636 = ~ _489;
    assign _6641 = _6636 | _6640;
    assign _6645 = _6641 | _6644;
    assign _6654 = _6645 ? _6653 : _6635;
    assign _6655 = _2678 ? _6654 : _6635;
    assign _6659 = _5911 ? _6658 : _6655;
    assign _6660 = _2671 ? _6659 : _6635;
    assign _6661 = _3285 ? _6635 : _6660;
    assign _357 = host_lane1_poly;
    assign _6627 = g_crc[31:31];
    assign _6628 = _6588 ^ _6627;
    assign _6630 = _6628 ? _357 : _3679;
    assign _6624 = g_crc[30:0];
    assign _6626 = { _6624,
                     _2759 };
    assign _6631 = _6626 ^ _6630;
    assign _6621 = g_crc[30:0];
    assign _6623 = { _6621,
                     _2759 };
    assign _6632 = g_data_left ? _6631 : _6623;
    assign _6633 = _2597 ? g_crc : _6632;
    assign _6634 = _2721 ? _6633 : g_crc;
    assign _6635 = _2589 ? _6634 : g_crc;
    assign _6662 = _2670 ? _6661 : _6635;
    assign _6663 = _2697 ? _355 : _6662;
    assign _6665 = _3236 ? _3679 : _6663;
    assign _358 = _6665;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_crc <= _3679;
        else
            g_crc <= _358;
    end
    assign _5915 = g_crc[31:31];
    assign _5916 = _5915 ^ _353;
    assign _6587 = g_data_left ? _6586 : _5916;
    assign _6588 = _2597 ? _3282 : _6587;
    assign _7327 = _6588 == g_last;
    assign _7325 = g_run == _2793;
    assign _7326 = ~ _7325;
    assign _7328 = _7326 & _7327;
    assign _7332 = _7328 ? _7331 : _2791;
    assign _7323 = _499 == _2822;
    assign _7337 = _7323 ? _7336 : _7332;
    assign _7338 = _2721 ? _7337 : g_run;
    assign _2585 = f_strobes[7:7];
    assign _2584 = f_strobes[6:6];
    assign _2583 = f_strobes[5:5];
    assign _2582 = f_strobes[4:4];
    assign _2581 = f_strobes[3:3];
    assign _2580 = f_strobes[2:2];
    assign _2579 = f_strobes[1:1];
    assign _5138 = ~ _2588;
    assign _5131 = _2589 & _5130;
    assign _6666 = _5131 ? _2721 : g_ck_slot;
    assign _5124 = _3251 | _2710;
    assign _5125 = _5124 | _2697;
    assign _5126 = _5125 | _3236;
    assign _6668 = _5126 ? _2759 : _6666;
    assign _359 = _6668;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_ck_slot <= _2759;
        else
            g_ck_slot <= _359;
    end
    assign _5129 = ~ _508;
    assign _361 = host_lane1_ck_en;
    assign _5127 = ~ _512;
    assign _5128 = _5127 & _361;
    assign _5130 = _5128 & _5129;
    assign _5132 = _5130 & _2402;
    assign _5136 = _5132 & g_ck_slot;
    assign _5137 = _5136 & _2669;
    assign f_strobe1 = _5137 & _5138;
    assign _5160 = ~ _2230;
    assign _5153 = _2231 & _5152;
    assign _6978 = _5153 ? _2363 : g_ck_slot_0;
    assign _6699 = _2363 ? _6698 : _6671;
    assign _6700 = _2231 ? _6699 : _6671;
    assign _362 = _6700;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6671 <= _2759;
        else
            _6671 <= _362;
    end
    assign _6965 = ~ _6698;
    assign _6963 = ~ f_lane0_out;
    assign _6964 = _6698 ? f_lane0_out : _6963;
    assign _6703 = _3213 ? _6702 : _3204;
    assign _6701 = _2363 ? _6698 : g_last_0;
    assign _6702 = _2231 ? _6701 : g_last_0;
    assign _6704 = _2312 ? _6703 : _6702;
    assign _6706 = _2339 ? _2802 : _6704;
    assign _363 = _6706;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_last_0 <= vdd;
        else
            g_last_0 <= _363;
    end
    assign _3209 = ~ g_last_0;
    assign _3206 = _564 == _1907;
    assign _3210 = _3206 ? _3209 : gnd;
    assign _6695 = _6687[7:7];
    assign _6694 = _6687[6:6];
    assign _6693 = _6687[5:5];
    assign _6692 = _6687[4:4];
    assign _6691 = _6687[3:3];
    assign _6690 = _6687[2:2];
    assign _6689 = _6687[1:1];
    assign _6685 = _6677[7:7];
    assign _6684 = _6677[6:6];
    assign _6683 = _6677[5:5];
    assign _6682 = _6677[4:4];
    assign _6681 = _6677[3:3];
    assign _6680 = _6677[2:2];
    assign _6679 = _6677[1:1];
    assign _6738 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6740 = _6737 ? _2759 : _6738;
    assign _6742 = _6730 ? _2759 : _6740;
    assign _364 = _6742;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2968 <= _2759;
        else
            _2968 <= _364;
    end
    assign _6746 = _2968 ? _3138 : _6745;
    assign _365 = _6746;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6745 <= _1870;
        else
            _6745 <= _365;
    end
    assign _366 = _6745;
    assign _5631 = _5443 == _5065;
    assign _5632 = _5440 & _5631;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5633 <= _5639;
        else
            if (_5632)
                _5633 <= _5433;
    end
    assign _5625 = _5443 == _5059;
    assign _5626 = _5440 & _5625;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5627 <= _5639;
        else
            if (_5626)
                _5627 <= _5433;
    end
    assign _5619 = _5443 == _5053;
    assign _5620 = _5440 & _5619;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5621 <= _5639;
        else
            if (_5620)
                _5621 <= _5433;
    end
    assign _5613 = _5443 == _5047;
    assign _5614 = _5440 & _5613;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5615 <= _5639;
        else
            if (_5614)
                _5615 <= _5433;
    end
    assign _5607 = _5443 == _5041;
    assign _5608 = _5440 & _5607;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5609 <= _5639;
        else
            if (_5608)
                _5609 <= _5433;
    end
    assign _5601 = _5443 == _5035;
    assign _5602 = _5440 & _5601;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5603 <= _5639;
        else
            if (_5602)
                _5603 <= _5433;
    end
    assign _5595 = _5443 == _5029;
    assign _5596 = _5440 & _5595;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5597 <= _5639;
        else
            if (_5596)
                _5597 <= _5433;
    end
    assign _5589 = _5443 == _5023;
    assign _5590 = _5440 & _5589;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5591 <= _5639;
        else
            if (_5590)
                _5591 <= _5433;
    end
    assign _5583 = _5443 == _5017;
    assign _5584 = _5440 & _5583;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5585 <= _5639;
        else
            if (_5584)
                _5585 <= _5433;
    end
    assign _5577 = _5443 == _5011;
    assign _5578 = _5440 & _5577;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5579 <= _5639;
        else
            if (_5578)
                _5579 <= _5433;
    end
    assign _5571 = _5443 == _5005;
    assign _5572 = _5440 & _5571;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5573 <= _5639;
        else
            if (_5572)
                _5573 <= _5433;
    end
    assign _5565 = _5443 == _4999;
    assign _5566 = _5440 & _5565;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5567 <= _5639;
        else
            if (_5566)
                _5567 <= _5433;
    end
    assign _5559 = _5443 == _4993;
    assign _5560 = _5440 & _5559;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5561 <= _5639;
        else
            if (_5560)
                _5561 <= _5433;
    end
    assign _5553 = _5443 == _4987;
    assign _5554 = _5440 & _5553;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5555 <= _5639;
        else
            if (_5554)
                _5555 <= _5433;
    end
    assign _5547 = _5443 == _4981;
    assign _5548 = _5440 & _5547;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5549 <= _5639;
        else
            if (_5548)
                _5549 <= _5433;
    end
    assign _5541 = _5443 == _4975;
    assign _5542 = _5440 & _5541;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5543 <= _5639;
        else
            if (_5542)
                _5543 <= _5433;
    end
    assign _5535 = _5443 == _4969;
    assign _5536 = _5440 & _5535;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5537 <= _5639;
        else
            if (_5536)
                _5537 <= _5433;
    end
    assign _5529 = _5443 == _4963;
    assign _5530 = _5440 & _5529;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5531 <= _5639;
        else
            if (_5530)
                _5531 <= _5433;
    end
    assign _5523 = _5443 == _4957;
    assign _5524 = _5440 & _5523;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5525 <= _5639;
        else
            if (_5524)
                _5525 <= _5433;
    end
    assign _5517 = _5443 == _4951;
    assign _5518 = _5440 & _5517;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5519 <= _5639;
        else
            if (_5518)
                _5519 <= _5433;
    end
    assign _5511 = _5443 == _4945;
    assign _5512 = _5440 & _5511;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5513 <= _5639;
        else
            if (_5512)
                _5513 <= _5433;
    end
    assign _5505 = _5443 == _4939;
    assign _5506 = _5440 & _5505;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5507 <= _5639;
        else
            if (_5506)
                _5507 <= _5433;
    end
    assign _5499 = _5443 == _4933;
    assign _5500 = _5440 & _5499;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5501 <= _5639;
        else
            if (_5500)
                _5501 <= _5433;
    end
    assign _5493 = _5443 == _4927;
    assign _5494 = _5440 & _5493;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5495 <= _5639;
        else
            if (_5494)
                _5495 <= _5433;
    end
    assign _5487 = _5443 == _4921;
    assign _5488 = _5440 & _5487;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5489 <= _5639;
        else
            if (_5488)
                _5489 <= _5433;
    end
    assign _5481 = _5443 == _4915;
    assign _5482 = _5440 & _5481;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5483 <= _5639;
        else
            if (_5482)
                _5483 <= _5433;
    end
    assign _5475 = _5443 == _4909;
    assign _5476 = _5440 & _5475;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5477 <= _5639;
        else
            if (_5476)
                _5477 <= _5433;
    end
    assign _5469 = _5443 == _4903;
    assign _5470 = _5440 & _5469;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5471 <= _5639;
        else
            if (_5470)
                _5471 <= _5433;
    end
    assign _5463 = _5443 == _4897;
    assign _5464 = _5440 & _5463;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5465 <= _5639;
        else
            if (_5464)
                _5465 <= _5433;
    end
    assign _5457 = _5443 == _4891;
    assign _5458 = _5440 & _5457;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5459 <= _5639;
        else
            if (_5458)
                _5459 <= _5433;
    end
    assign _5451 = _5443 == _4075;
    assign _5452 = _5440 & _5451;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5453 <= _5639;
        else
            if (_5452)
                _5453 <= _5433;
    end
    assign _6748 = _5443 + _4075;
    assign _6749 = _5440 ? _6748 : _5443;
    assign _367 = _6749;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5443 <= _4073;
        else
            _5443 <= _367;
    end
    assign _5445 = _5443 == _4073;
    assign _5446 = _5440 & _5445;
    assign _6756 = _3342 & _3357;
    assign _6757 = _6756 ? g_byte : _6754;
    assign _6755 = _6751 ? g_byte : _6754;
    assign _6758 = _3361 ? _6757 : _6755;
    assign _368 = _6758;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6754 <= _1870;
        else
            _6754 <= _368;
    end
    assign _6779 = g_byte[7:1];
    assign _6780 = { _3276,
                     _6779 };
    assign _6777 = g_byte[6:0];
    assign _6778 = { _6777,
                     _3276 };
    assign _370 = host_lane1_lsb_first;
    assign _6781 = _370 ? _6780 : _6778;
    assign _6782 = _2687 ? _6781 : _6776;
    assign _6783 = _2678 ? _6782 : _6776;
    assign _6784 = _2671 ? _6783 : _6776;
    assign _6785 = _3285 ? _6776 : _6784;
    assign _3137 = _587[127:120];
    assign _3136 = _587[119:112];
    assign _3135 = _587[111:104];
    assign _3134 = _587[103:96];
    assign _3133 = _587[95:88];
    assign _3132 = _587[87:80];
    assign _3131 = _587[79:72];
    assign _3130 = _587[71:64];
    assign _3129 = _587[63:56];
    assign _3128 = _587[55:48];
    assign _3127 = _587[47:40];
    assign _3126 = _587[39:32];
    assign _3125 = _587[31:24];
    assign _3124 = _587[23:16];
    assign _3123 = _587[15:8];
    assign _3122 = _587[7:0];
    assign _6768 = _6767[3:0];
    assign _371 = _6768;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3121 <= _2764;
        else
            _3121 <= _371;
    end
    always @* begin
        case (_3121)
        0:
            _3138 = _3122;
        1:
            _3138 = _3123;
        2:
            _3138 = _3124;
        3:
            _3138 = _3125;
        4:
            _3138 = _3126;
        5:
            _3138 = _3127;
        6:
            _3138 = _3128;
        7:
            _3138 = _3129;
        8:
            _3138 = _3130;
        9:
            _3138 = _3131;
        10:
            _3138 = _3132;
        11:
            _3138 = _3133;
        12:
            _3138 = _3134;
        13:
            _3138 = _3135;
        14:
            _3138 = _3136;
        default:
            _3138 = _3137;
        endcase
    end
    assign _6772 = _3008 ? _3138 : _6771;
    assign _372 = _6772;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6771 <= _1870;
        else
            _6771 <= _372;
    end
    assign _373 = _6771;
    assign _6562 = ~ _512;
    assign _6563 = _496 & _6562;
    assign _6564 = _6563 ? _373 : _5636;
    assign _6566 = _2630 ? _3331 : _6564;
    assign _6567 = _2618 ? _6566 : g_byte;
    assign _6773 = g_data_left ? _6567 : g_byte;
    assign _6774 = _2597 ? g_byte : _6773;
    assign _6775 = _2721 ? _6774 : g_byte;
    assign _6776 = _2589 ? _6775 : g_byte;
    assign _6786 = _2670 ? _6785 : _6776;
    assign _374 = _6786;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_byte <= _1870;
        else
            g_byte <= _374;
    end
    assign _6886 = _3342 ? _6754 : g_byte;
    assign _6794 = _6793 ? f_eng_d : _6791;
    assign _6792 = _6788 ? f_eng_d : _6791;
    assign _6795 = _3404 ? _6794 : _6792;
    assign _6796 = _391 ? _6791 : _6795;
    assign _375 = _6796;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6791 <= _1870;
        else
            _6791 <= _375;
    end
    assign _5419 = f_rx_sr[0:0];
    assign _5421 = { _5419,
                     _4197 };
    assign _5417 = f_rx_sr[7:7];
    assign _5418 = { _4197,
                     _5417 };
    assign _5422 = f_rx_msb ? _5421 : _5418;
    assign _5412 = f_rx_sr[1:0];
    assign _5414 = { _5412,
                     _6179 };
    assign _5410 = f_rx_sr[7:6];
    assign _5411 = { _6179,
                     _5410 };
    assign _5415 = f_rx_msb ? _5414 : _5411;
    assign _5405 = f_rx_sr[2:0];
    assign _5407 = { _5405,
                     _4073 };
    assign _5403 = f_rx_sr[7:5];
    assign _5404 = { _4073,
                     _5403 };
    assign _5408 = f_rx_msb ? _5407 : _5404;
    assign _5398 = f_rx_sr[3:0];
    assign _5400 = { _5398,
                     _2764 };
    assign _5396 = f_rx_sr[7:4];
    assign _5397 = { _2764,
                     _5396 };
    assign _5401 = f_rx_msb ? _5400 : _5397;
    assign _5391 = f_rx_sr[4:0];
    assign _5393 = { _5391,
                     _2793 };
    assign _5389 = f_rx_sr[7:3];
    assign _5390 = { _2793,
                     _5389 };
    assign _5394 = f_rx_msb ? _5393 : _5390;
    assign _5384 = f_rx_sr[5:0];
    assign _5386 = { _5384,
                     _2847 };
    assign _5382 = f_rx_sr[7:2];
    assign _5383 = { _2847,
                     _5382 };
    assign _5387 = f_rx_msb ? _5386 : _5383;
    assign _5377 = f_rx_sr[6:0];
    assign _5379 = { _5377,
                     _2759 };
    assign _5375 = f_rx_sr[7:1];
    assign _5376 = { _2759,
                     _5375 };
    assign _5380 = f_rx_msb ? _5379 : _5376;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6811 <= _2759;
        else
            _6811 <= _6808;
    end
    assign _6800 = f_a_rx_op == _2822;
    assign _6802 = _6800 ? _2802 : f_rx_msb;
    assign _6798 = f_a_rx_op == _1907;
    assign _6804 = _6798 ? _2759 : _6802;
    assign _6805 = f_act_en ? _6804 : f_rx_msb;
    assign _376 = _6805;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6808 <= _2759;
        else
            _6808 <= _376;
    end
    assign _6812 = _630 ? _6811 : _6808;
    assign f_rx_msb = _6812;
    assign _5373 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5371 = f_rx_n[2:0];
    assign _5372 = _2793 - _5371;
    always @* begin
        case (_5372)
        0:
            _5423 = _5373;
        1:
            _5423 = _5380;
        2:
            _5423 = _5387;
        3:
            _5423 = _5394;
        4:
            _5423 = _5401;
        5:
            _5423 = _5408;
        6:
            _5423 = _5415;
        default:
            _5423 = _5422;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6840 <= _1870;
        else
            _6840 <= _6837;
    end
    assign _6830 = _6101[3:0];
    assign _6829 = f_rx_sr[3:0];
    assign _6831 = { _6829,
                     _6830 };
    assign _6827 = _6101[1:0];
    assign _6826 = f_rx_sr[5:0];
    assign _6828 = { _6826,
                     _6827 };
    assign _6824 = _6101[0:0];
    assign _6823 = f_rx_sr[6:0];
    assign _6825 = { _6823,
                     _6824 };
    always @* begin
        case (_6095)
        0:
            _6832 = _6825;
        1:
            _6832 = _6828;
        2:
            _6832 = _6831;
        default:
            _6832 = _6101;
        endcase
    end
    assign _6820 = f_rx_sr[7:4];
    assign _6819 = _6101[3:0];
    assign _6821 = { _6819,
                     _6820 };
    assign _6817 = f_rx_sr[7:2];
    assign _6816 = _6101[1:0];
    assign _6818 = { _6816,
                     _6817 };
    assign _6814 = f_rx_sr[7:1];
    always @* begin
        case (_6095)
        0:
            _6100 = _3335;
        1:
            _6100 = _1841;
        2:
            _6100 = _1842;
        default:
            _6100 = _3331;
        endcase
    end
    assign _6083 = _6081[7:4];
    assign _6084 = { _2764,
                     _6083 };
    assign _6079 = _6077[7:2];
    assign _6080 = { _2847,
                     _6079 };
    assign _6075 = _6073[7:1];
    assign _6076 = { _2759,
                     _6075 };
    assign _379 = host_rx_inv;
    assign _6070 = { _379,
                     _379 };
    assign _6071 = { _6070,
                     _6070 };
    assign _6072 = { _6071,
                     _6071 };
    assign _6073 = f_pins_s ^ _6072;
    assign _6069 = _6066[0:0];
    assign _6077 = _6069 ? _6076 : _6073;
    assign _6068 = _6066[1:1];
    assign _6081 = _6068 ? _6080 : _6077;
    assign _6067 = _6066[2:2];
    assign _6085 = _6067 ? _6084 : _6081;
    assign _6101 = _6085 & _6100;
    assign _6813 = _6101[0:0];
    assign _6815 = { _6813,
                     _6814 };
    always @* begin
        case (_6095)
        0:
            _6822 = _6815;
        1:
            _6822 = _6818;
        2:
            _6822 = _6821;
        default:
            _6822 = _6101;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6833 = f_rx_sr;
        1:
            _6833 = _6822;
        2:
            _6833 = _6832;
        default:
            _6833 = f_rx_sr;
        endcase
    end
    assign _6834 = f_act_en ? _6833 : f_rx_sr;
    assign _380 = _6834;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6837 <= _1870;
        else
            _6837 <= _380;
    end
    assign _6841 = _630 ? _6840 : _6837;
    assign f_rx_sr = _6841;
    assign _5424 = f_partial ? _5423 : f_rx_sr;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_eng_d <= _1870;
        else
            f_eng_d <= _5424;
    end
    assign _6793 = f_eng_wait & f_eng_push;
    assign _6881 = _6793 ? f_eng_wait : _2759;
    assign _6787 = ~ f_eng_wait;
    assign _6788 = _6787 & f_eng_push;
    assign _6879 = _6788 ? _2802 : f_eng_wait;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6868 <= _2764;
        else
            _6868 <= _6865;
    end
    assign _6857 = _6855[3:0];
    assign _6093 = _383[4:3];
    assign _383 = host_rx_group;
    assign _6090 = _383[2:0];
    assign _6066 = _6065[2:0];
    assign _6091 = _6066 == _6090;
    assign _6094 = _6091 ? _6093 : _2847;
    assign _6064 = _385[39:35];
    assign _6063 = _385[34:30];
    assign _6062 = _385[29:25];
    assign _6061 = _385[24:20];
    assign _6060 = _385[19:15];
    assign _6059 = _385[14:10];
    assign _6058 = _385[9:5];
    assign _385 = host_rx_map;
    assign _6057 = _385[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6065 = _6057;
        1:
            _6065 = _6058;
        2:
            _6065 = _6059;
        3:
            _6065 = _6060;
        4:
            _6065 = _6061;
        5:
            _6065 = _6062;
        6:
            _6065 = _6063;
        default:
            _6065 = _6064;
        endcase
    end
    assign _6086 = _6065[4:3];
    assign _6088 = _6086 == _2847;
    assign _6089 = ~ _6088;
    assign _6095 = _6089 ? _6086 : _6094;
    always @* begin
        case (_6095)
        0:
            _6854 = _4075;
        1:
            _6854 = _4891;
        2:
            _6854 = _4903;
        default:
            _6854 = _4927;
        endcase
    end
    assign _6849 = { gnd,
                     f_rx_n };
    assign _6855 = _6849 + _6854;
    assign _6856 = _4927 < _6855;
    assign _6859 = _6856 ? _2914 : _6857;
    assign _6845 = f_a_rx_op == _2031;
    assign _6847 = _6845 ? _2764 : f_rx_n;
    assign _6843 = f_a_rx_op == _2822;
    assign _6860 = _6843 ? _6859 : _6847;
    assign _6842 = f_a_rx_op == _1907;
    assign _6861 = _6842 ? _6859 : _6860;
    assign _6862 = f_act_en ? _6861 : f_rx_n;
    assign _386 = _6862;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6865 <= _2764;
        else
            _6865 <= _386;
    end
    assign _6869 = _630 ? _6868 : _6865;
    assign f_rx_n = _6869;
    assign _1930 = f_rx_n == _2764;
    assign _1931 = ~ _1930;
    assign _1926 = f_w_rx_pin[0:0];
    assign _1925 = ~ f_entry_now;
    assign f_partial = _1925 & _1926;
    assign _1928 = ~ f_partial;
    assign _1932 = _1928 | _1931;
    assign _1920 = f_w_rx_op == _2031;
    assign _1917 = f_w_rx_pin[2:2];
    assign _1918 = _400 & _1917;
    assign _1921 = _1918 & _1920;
    assign f_tb_store = _1921 & _1789;
    assign _1923 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _2847 : f_w_rx_op;
    assign _1915 = f_a_rx_op == _2031;
    assign _1916 = f_act_en & _1915;
    assign _1924 = _1916 & _1923;
    assign _1933 = _1924 & _1932;
    assign _3394 = _1933 & _1053;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_eng_push <= _2759;
        else
            f_eng_push <= _3394;
    end
    assign _3403 = f_eng_wait | f_eng_push;
    assign _3400 = _3342 | _3357;
    assign _3401 = ~ _3400;
    assign _3399 = ~ _3310;
    assign _3402 = _3399 & _3401;
    assign _3404 = _3402 & _3403;
    assign _6882 = _3404 ? _6881 : _6879;
    assign _1050 = _579[1:1];
    assign _1051 = _1050 ^ f_slot;
    assign _1052 = _630 & _1051;
    assign _1053 = ~ _1052;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6876 <= _2759;
        else
            _6876 <= _1053;
    end
    assign _389 = host_rx_commit;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6872 <= _2759;
        else
            _6872 <= f_viol_now;
    end
    assign _390 = _6872;
    assign _6873 = _390 & _389;
    assign _6877 = _6873 & _6876;
    assign _391 = _6877;
    assign _6884 = _391 ? _2759 : _6882;
    assign _392 = _6884;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_eng_wait <= _2759;
        else
            f_eng_wait <= _392;
    end
    assign _6885 = f_eng_wait ? _6791 : f_eng_d;
    assign _6887 = _3361 ? _6886 : _6885;
    assign _6888 = _3310 ? g_byte_0 : _6887;
    assign _393 = _6888;
    assign _394 = _393;
    assign _5432 = { gnd,
                     _394 };
    assign _396 = host_tx_data;
    assign _398 = host_tx_mark;
    assign _5431 = { _398,
                     _396 };
    assign _5433 = _517 ? _5432 : _5431;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5447 <= _5639;
        else
            if (_5446)
                _5447 <= _5433;
    end
    assign _6893 = _5430 + _4075;
    assign _6890 = ~ f_tx_empty;
    assign _3885 = ~ _512;
    assign _3886 = _496 & _3885;
    assign _3887 = ~ _3886;
    assign _3888 = _3884 & _3887;
    assign _3878 = ~ _582;
    assign _3879 = _584 & _3878;
    assign _3880 = ~ _3879;
    assign _3881 = _3877 & _3880;
    assign _3889 = _3881 | _3888;
    assign _1031 = _579[0:0];
    assign _1036 = _1031 ^ f_slot;
    assign _1037 = _630 & _1036;
    assign _1038 = ~ _1037;
    assign _1900 = _1878 == _2822;
    assign _1898 = _1878 == _1907;
    assign _1901 = _1898 | _1900;
    assign _1836 = _1266[102:100];
    assign _1835 = _1260[102:100];
    assign _1834 = _1254[102:100];
    assign _1833 = _646[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _1833;
        1:
            f_w_rx_pin = _1834;
        2:
            f_w_rx_pin = _1835;
        default:
            f_w_rx_pin = _1836;
        endcase
    end
    assign _1893 = f_w_rx_pin[1:0];
    assign _1895 = _1893 == _2031;
    assign _1891 = ~ _1814;
    assign _1828 = _1266[97:96];
    assign _1827 = _1260[97:96];
    assign _1826 = _1254[97:96];
    assign _1825 = _646[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _1825;
        1:
            f_w_rx_op = _1826;
        2:
            f_w_rx_op = _1827;
        default:
            f_w_rx_op = _1828;
        endcase
    end
    assign _1889 = f_w_rx_op == _2847;
    assign _400 = host_tbl_en;
    assign _1887 = _400 & _1789;
    assign _1890 = _1887 & _1889;
    assign _1892 = _1890 & _1891;
    assign _1896 = _1892 & _1895;
    assign f_tb_load = _1896 & _1901;
    assign _3862 = ~ f_tb_load;
    assign _1884 = f_a_tx_op == _2822;
    assign _1879 = _718[28:27];
    assign _1877 = _1266[95:94];
    assign _1876 = _1260[95:94];
    assign _1875 = _1254[95:94];
    assign _1874 = _646[95:94];
    always @* begin
        case (f_winner)
        0:
            _1878 = _1874;
        1:
            _1878 = _1875;
        2:
            _1878 = _1876;
        default:
            _1878 = _1877;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _1879 : _1878;
    assign _1882 = f_a_tx_op == _1907;
    assign _1885 = _1882 | _1884;
    assign _3861 = f_act_en & _1885;
    assign _3863 = _3861 & _3862;
    assign _3864 = _3863 & _1038;
    assign _6889 = _3864 | _3889;
    assign _401 = _6889;
    assign _6891 = _401 & _6890;
    assign _6894 = _6891 ? _6893 : _5430;
    assign _402 = _6894;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5430 <= _4073;
        else
            _5430 <= _402;
    end
    always @* begin
        case (_5430)
        0:
            _5634 = _5447;
        1:
            _5634 = _5453;
        2:
            _5634 = _5459;
        3:
            _5634 = _5465;
        4:
            _5634 = _5471;
        5:
            _5634 = _5477;
        6:
            _5634 = _5483;
        7:
            _5634 = _5489;
        8:
            _5634 = _5495;
        9:
            _5634 = _5501;
        10:
            _5634 = _5507;
        11:
            _5634 = _5513;
        12:
            _5634 = _5519;
        13:
            _5634 = _5525;
        14:
            _5634 = _5531;
        15:
            _5634 = _5537;
        16:
            _5634 = _5543;
        17:
            _5634 = _5549;
        18:
            _5634 = _5555;
        19:
            _5634 = _5561;
        20:
            _5634 = _5567;
        21:
            _5634 = _5573;
        22:
            _5634 = _5579;
        23:
            _5634 = _5585;
        24:
            _5634 = _5591;
        25:
            _5634 = _5597;
        26:
            _5634 = _5603;
        27:
            _5634 = _5609;
        28:
            _5634 = _5615;
        29:
            _5634 = _5621;
        30:
            _5634 = _5627;
        default:
            _5634 = _5633;
        endcase
    end
    assign _5636 = _5634[7:0];
    assign _6672 = ~ _582;
    assign _6673 = _584 & _6672;
    assign _6674 = _6673 ? _366 : _5636;
    assign _6676 = _2272 ? _3331 : _6674;
    assign _6901 = g_byte_0[7:1];
    assign _6902 = { _3204,
                     _6901 };
    assign _6899 = g_byte_0[6:0];
    assign _6900 = { _6899,
                     _3204 };
    assign _6903 = _405 ? _6902 : _6900;
    assign _6904 = _2329 ? _6903 : _6898;
    assign _6905 = _2320 ? _6904 : _6898;
    assign _6906 = _2313 ? _6905 : _6898;
    assign _6907 = _3213 ? _6898 : _6906;
    assign _6895 = g_data_left_0 ? _6677 : g_byte_0;
    assign _6896 = _2239 ? g_byte_0 : _6895;
    assign _6897 = _2363 ? _6896 : g_byte_0;
    assign _6898 = _2231 ? _6897 : g_byte_0;
    assign _6908 = _2312 ? _6907 : _6898;
    assign _403 = _6908;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_byte_0 <= _1870;
        else
            g_byte_0 <= _403;
    end
    assign _6677 = _2260 ? _6676 : g_byte_0;
    assign _6678 = _6677[0:0];
    assign _6686 = { _6678,
                     _6679,
                     _6680,
                     _6681,
                     _6682,
                     _6683,
                     _6684,
                     _6685 };
    assign _405 = host_lane0_lsb_first;
    assign _6687 = _405 ? _6677 : _6686;
    assign _6688 = _6687[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6696 = _6688;
        1:
            _6696 = _6689;
        2:
            _6696 = _6690;
        3:
            _6696 = _6691;
        4:
            _6696 = _6692;
        5:
            _6696 = _6693;
        6:
            _6696 = _6694;
        default:
            _6696 = _6695;
        endcase
    end
    assign _407 = host_lane0_crc_inv;
    assign _409 = host_lane0_init;
    assign _6944 = g_crc_0[30:0];
    assign _6946 = { _6944,
                     _2759 };
    assign _6937 = g_crc_0[31:31];
    assign _6938 = _3204 ^ _6937;
    assign _6940 = _6938 ? _411 : _3679;
    assign _6934 = g_crc_0[30:0];
    assign _6936 = { _6934,
                     _2759 };
    assign _6941 = _6936 ^ _6940;
    assign _6930 = g_cnt_0[5:0];
    assign _6931 = _6930 < _528;
    assign _6932 = ~ _6931;
    assign _6925 = g_cnt_0[15:6];
    assign _6927 = _6925 == _4131;
    assign _6928 = ~ _6927;
    assign _6924 = ~ _556;
    assign _6929 = _6924 | _6928;
    assign _6933 = _6929 | _6932;
    assign _6942 = _6933 ? _6941 : _6923;
    assign _6943 = _2320 ? _6942 : _6923;
    assign _6947 = _5993 ? _6946 : _6943;
    assign _6948 = _2313 ? _6947 : _6923;
    assign _6949 = _3213 ? _6923 : _6948;
    assign _411 = host_lane0_poly;
    assign _6915 = g_crc_0[31:31];
    assign _6916 = _6698 ^ _6915;
    assign _6918 = _6916 ? _411 : _3679;
    assign _6912 = g_crc_0[30:0];
    assign _6914 = { _6912,
                     _2759 };
    assign _6919 = _6914 ^ _6918;
    assign _6909 = g_crc_0[30:0];
    assign _6911 = { _6909,
                     _2759 };
    assign _6920 = g_data_left_0 ? _6919 : _6911;
    assign _6921 = _2239 ? g_crc_0 : _6920;
    assign _6922 = _2363 ? _6921 : g_crc_0;
    assign _6923 = _2231 ? _6922 : g_crc_0;
    assign _6950 = _2312 ? _6949 : _6923;
    assign _6951 = _2339 ? _409 : _6950;
    assign _6953 = _3164 ? _3679 : _6951;
    assign _412 = _6953;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_crc_0 <= _3679;
        else
            g_crc_0 <= _412;
    end
    assign _5997 = g_crc_0[31:31];
    assign _5998 = _5997 ^ _407;
    assign _6697 = g_data_left_0 ? _6696 : _5998;
    assign _6698 = _2239 ? _3210 : _6697;
    always @* begin
        case (_567)
        0:
            _6966 = _6698;
        1:
            _6966 = _6964;
        2:
            _6966 = _6965;
        default:
            _6966 = _6698;
        endcase
    end
    assign _6967 = _2363 ? _6966 : _2802;
    assign _6968 = _2231 ? _6967 : f_lane0_out;
    assign _2227 = f_strobes[7:7];
    assign _2226 = f_strobes[6:6];
    assign _2225 = f_strobes[5:5];
    assign _2224 = f_strobes[4:4];
    assign _2223 = f_strobes[3:3];
    assign _2222 = f_strobes[2:2];
    assign _2221 = f_strobes[1:1];
    assign _2220 = f_strobes[0:0];
    assign _414 = host_lane0_samp_dly;
    always @* begin
        case (_414)
        0:
            f_samp0 = _2220;
        1:
            f_samp0 = _2221;
        2:
            f_samp0 = _2222;
        3:
            f_samp0 = _2223;
        4:
            f_samp0 = _2224;
        5:
            f_samp0 = _2225;
        6:
            f_samp0 = _2226;
        default:
            f_samp0 = _2227;
        endcase
    end
    assign _2214 = ~ _2208;
    assign _2215 = _2211 & _2214;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2211 <= _2759;
        else
            _2211 <= _2208;
    end
    assign _2212 = ~ _2211;
    assign _2204 = _651[7:7];
    assign _2203 = _651[6:6];
    assign _2202 = _651[5:5];
    assign _2201 = _651[4:4];
    assign _2200 = _651[3:3];
    assign _2199 = _651[2:2];
    assign _2198 = _651[1:1];
    assign _2197 = _651[0:0];
    assign _416 = host_lane0_clk_pin;
    always @* begin
        case (_416)
        0:
            _2205 = _2197;
        1:
            _2205 = _2198;
        2:
            _2205 = _2199;
        3:
            _2205 = _2200;
        4:
            _2205 = _2201;
        5:
            _2205 = _2202;
        6:
            _2205 = _2203;
        default:
            _2205 = _2204;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2208 <= _2759;
        else
            _2208 <= _2205;
    end
    assign _2213 = _2208 & _2212;
    assign _418 = host_lane0_clk_edge;
    assign _2216 = _418 ? _2215 : _2213;
    assign _2229 = _2048 ? f_samp0 : _2216;
    assign _2193 = g_ph_0 == _1772;
    assign _2190 = ~ _2189;
    assign _2183 = ~ _2182;
    assign _2191 = _2183 & _2190;
    assign _2194 = _2191 & _2193;
    assign _2195 = _2080 ? vdd : _2194;
    assign _2077 = ~ _2076;
    assign _2196 = _2077 & _2195;
    assign _2230 = _2049 ? _2229 : _2196;
    assign _6960 = ~ _2230;
    assign _6957 = _567 == _2822;
    assign _6954 = ~ _582;
    assign _6955 = _2038 & _6954;
    assign _6958 = _6955 & _6957;
    assign _6959 = _6958 & _2311;
    assign _6961 = _6959 & _6960;
    assign _6969 = _6961 ? _6671 : _6968;
    assign _6971 = _3179 ? _2802 : _6969;
    assign _6973 = _2352 ? _2802 : _6971;
    assign _6975 = _2339 ? _2802 : _6973;
    assign _6977 = _3164 ? _2802 : _6975;
    assign _419 = _6977;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _419;
    end
    assign _3177 = _2061 == f_lane0_out;
    assign _3178 = ~ _3177;
    assign _3171 = _567 == _2822;
    assign _3172 = ~ _3171;
    assign _3168 = ~ _573;
    assign _421 = host_lane0_readback;
    assign _3165 = ~ _582;
    assign _3166 = _2038 & _3165;
    assign _3167 = _3166 & _421;
    assign _3169 = _3167 & _3168;
    assign _3173 = _3169 & _3172;
    assign _3174 = _3173 & _2311;
    assign _3179 = _3174 & _3178;
    assign _5146 = _3179 | _2352;
    assign _5147 = _5146 | _2339;
    assign _5148 = _5147 | _3164;
    assign _6980 = _5148 ? _2759 : _6978;
    assign _422 = _6980;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_ck_slot_0 <= _2759;
        else
            g_ck_slot_0 <= _422;
    end
    assign _5151 = ~ _573;
    assign _424 = host_lane0_ck_en;
    assign _5149 = ~ _582;
    assign _5150 = _5149 & _424;
    assign _5152 = _5150 & _5151;
    assign _5154 = _5152 & _2038;
    assign _5158 = _5154 & g_ck_slot_0;
    assign _5159 = _5158 & _2311;
    assign f_strobe0 = _5159 & _5160;
    assign _6981 = f_strobe0 | f_strobe1;
    assign _425 = _6981;
    assign _7035 = f_strobes[6:0];
    assign _7036 = { _7035,
                     _425 };
    assign _7029 = f_lane_cmd == _2780;
    assign _7024 = _579[3:3];
    assign _7025 = _7024 ^ f_slot;
    assign _7026 = _630 & _7025;
    assign _7027 = ~ _7026;
    assign _7030 = _7027 & _7029;
    assign _7031 = _7030 & _512;
    assign _7032 = _7031 & _504;
    assign _7020 = f_lane_cmd == _2791;
    assign _7015 = _579[2:2];
    assign _7016 = _7015 ^ f_slot;
    assign _7017 = _630 & _7016;
    assign _7018 = ~ _7017;
    assign _7021 = _7018 & _7020;
    assign _7022 = _7021 & _582;
    assign _7023 = _7022 & _571;
    assign _7033 = _7023 | _7032;
    assign _7006 = _579[3:3];
    assign _7007 = _7006 ^ f_slot;
    assign _7008 = _630 & _7007;
    assign _7009 = ~ _7008;
    assign _7010 = ~ _7009;
    assign _7011 = _576 | _7010;
    assign _7012 = _3156 & _7011;
    assign _7003 = f_lane_cmd == _2782;
    assign _6998 = _579[3:3];
    assign _6999 = _6998 ^ f_slot;
    assign _7000 = _630 & _6999;
    assign _7001 = ~ _7000;
    assign _7004 = _7001 & _7003;
    assign _7005 = _7004 | _3151;
    assign _7013 = _7005 | _7012;
    assign _6990 = _579[2:2];
    assign _6991 = _6990 ^ f_slot;
    assign _6992 = _630 & _6991;
    assign _6993 = ~ _6992;
    assign _6994 = ~ _6993;
    assign _6995 = _576 | _6994;
    assign _6996 = _3156 & _6995;
    assign _6987 = f_lane_cmd == _2782;
    assign _6982 = _579[2:2];
    assign _6983 = _6982 ^ f_slot;
    assign _6984 = _630 & _6983;
    assign _6985 = ~ _6984;
    assign _6988 = _6985 & _6987;
    assign _6989 = _6988 | _3151;
    assign _6997 = _6989 | _6996;
    assign _7014 = _6997 | _7013;
    assign _7034 = _7014 | _7033;
    assign _426 = _7034;
    assign _7038 = _426 ? _1870 : _7036;
    assign _427 = _7038;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_strobes <= _1870;
        else
            f_strobes <= _427;
    end
    assign _2578 = f_strobes[0:0];
    assign _429 = host_lane1_samp_dly;
    always @* begin
        case (_429)
        0:
            f_samp1 = _2578;
        1:
            f_samp1 = _2579;
        2:
            f_samp1 = _2580;
        3:
            f_samp1 = _2581;
        4:
            f_samp1 = _2582;
        5:
            f_samp1 = _2583;
        6:
            f_samp1 = _2584;
        default:
            f_samp1 = _2585;
        endcase
    end
    assign _2575 = ~ _2569;
    assign _2576 = _2572 & _2575;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2572 <= _2759;
        else
            _2572 <= _2569;
    end
    assign _2573 = ~ _2572;
    assign _2565 = _651[7:7];
    assign _2564 = _651[6:6];
    assign _2563 = _651[5:5];
    assign _2562 = _651[4:4];
    assign _2561 = _651[3:3];
    assign _2560 = _651[2:2];
    assign _2559 = _651[1:1];
    assign _2558 = _651[0:0];
    assign _431 = host_lane1_clk_pin;
    always @* begin
        case (_431)
        0:
            _2566 = _2558;
        1:
            _2566 = _2559;
        2:
            _2566 = _2560;
        3:
            _2566 = _2561;
        4:
            _2566 = _2562;
        5:
            _2566 = _2563;
        6:
            _2566 = _2564;
        default:
            _2566 = _2565;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2569 <= _2759;
        else
            _2569 <= _2566;
    end
    assign _2574 = _2569 & _2573;
    assign _433 = host_lane1_clk_edge;
    assign _2577 = _433 ? _2576 : _2574;
    assign _2587 = _2412 ? f_samp1 : _2577;
    assign _2554 = g_ph == _1772;
    assign _2551 = ~ _2550;
    assign _2544 = ~ _2543;
    assign _2552 = _2544 & _2551;
    assign _2555 = _2552 & _2554;
    assign _2556 = _2444 ? vdd : _2555;
    assign _2441 = ~ _2440;
    assign _2557 = _2441 & _2556;
    assign _2588 = _2413 ? _2587 : _2557;
    assign _2410 = ~ _512;
    assign _7320 = ~ _3023;
    assign _3021 = f_pkt_addr1 < _2933;
    assign _3022 = ~ _3021;
    assign _3016 = { gnd,
                     _3013 };
    assign _435 = host_pkt1_start;
    assign _3015 = { gnd,
                     _435 };
    assign f_pkt_addr1 = _3015 + _3016;
    assign _3018 = f_pkt_addr1[12:12];
    assign _3019 = ~ _3018;
    assign _437 = host_pkt1_len;
    assign _7056 = 12'b000000000001;
    assign _7057 = _3013 + _7056;
    assign _7054 = _3013 + _7056;
    assign _7052 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7055 = _7052 ? _7054 : _3013;
    assign _3025 = _496 & _512;
    assign _3029 = _3025 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _3029;
    assign _7040 = f_pkt_wr1 ? _2759 : f_pkt_wv1;
    assign _7042 = f_pkt_acc1 ? _2802 : _7040;
    assign _7044 = f_spec_we ? _2759 : _7042;
    assign _438 = _7044;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wv1 <= _2759;
        else
            f_pkt_wv1 <= _438;
    end
    assign _4000 = ~ f_pkt_wv1;
    assign _4007 = _4000 | f_pkt_wr1;
    assign _3998 = _496 & _512;
    assign f_pkt_push1 = _2739 & _3998;
    assign _4008 = f_pkt_push1 & _4007;
    assign f_pkt_acc1 = _4008 & _3023;
    assign _7058 = f_pkt_acc1 ? _7057 : _7055;
    assign _7060 = _7051 ? _3695 : _7058;
    assign _439 = _7060;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3013 <= _3695;
        else
            _3013 <= _439;
    end
    assign _3014 = _3013 < _437;
    assign _3020 = _3014 & _3019;
    assign _3023 = _3020 & _3022;
    assign _3009 = ~ _3008;
    assign _3004 = ~ _3003;
    assign _2999 = _2404 | _2402;
    assign _7086 = _7051 ? _2802 : _2997;
    assign _7088 = _7084 ? _2759 : _7086;
    assign _440 = _7088;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2997 <= _2759;
        else
            _2997 <= _440;
    end
    assign _2993 = ~ _512;
    assign _2994 = _496 & _2993;
    assign _2998 = _2994 & _2997;
    assign _3000 = _2998 & _2999;
    assign _3005 = _3000 & _3004;
    assign _3010 = _3005 & _3009;
    assign f_pkt_tx_req1 = _3010 & _3023;
    assign _4004 = f_pkt_tx_req1 | _3029;
    assign _7107 = f_pkt_wr0 ? _2759 : f_pkt_wv0;
    assign _2865 = 7'b1000000;
    assign _7092 = _2865 < _442;
    assign _442 = host_spec_locs;
    assign _7090 = _442 == _4197;
    assign _7093 = _7090 | _7092;
    assign _7095 = _7093 ? _2865 : _442;
    assign _7096 = f_spec_we ? _7095 : _2867;
    assign _443 = _7096;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2867 <= _2865;
        else
            _2867 <= _443;
    end
    assign _2933 = { _2867,
                     _6179 };
    assign _2981 = f_pkt_addr0 < _2933;
    assign _2982 = ~ _2981;
    assign _2976 = { gnd,
                     _2973 };
    assign _445 = host_pkt0_start;
    assign _2975 = { gnd,
                     _445 };
    assign f_pkt_addr0 = _2975 + _2976;
    assign _2978 = f_pkt_addr0[12:12];
    assign _2979 = ~ _2978;
    assign _447 = host_pkt0_len;
    assign _7102 = _2973 + _7056;
    assign _7099 = _2973 + _7056;
    assign _7097 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7100 = _7097 ? _7099 : _2973;
    assign _7103 = f_pkt_acc0 ? _7102 : _7100;
    assign _7105 = _6737 ? _3695 : _7103;
    assign _448 = _7105;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2973 <= _3695;
        else
            _2973 <= _448;
    end
    assign _2974 = _2973 < _447;
    assign _2980 = _2974 & _2979;
    assign _2983 = _2980 & _2982;
    assign f_pkt_wr0 = f_pkt_g0 & _2989;
    assign _4014 = ~ f_pkt_wv0;
    assign _4018 = _4014 | f_pkt_wr0;
    assign _4012 = _584 & _582;
    assign f_pkt_push0 = _2381 & _4012;
    assign _4019 = f_pkt_push0 & _4018;
    assign f_pkt_acc0 = _4019 & _2983;
    assign _7109 = f_pkt_acc0 ? _2802 : _7107;
    assign _450 = host_spec_locs_we;
    assign f_spec_we = _450 & _2857;
    assign _7111 = f_spec_we ? _2759 : _7109;
    assign _451 = _7111;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wv0 <= _2759;
        else
            f_pkt_wv0 <= _451;
    end
    assign _2985 = _584 & _582;
    assign _2989 = _2985 & f_pkt_wv0;
    assign _4001 = f_pkt_tx_req0 | _2989;
    assign _4002 = ~ _4001;
    assign _4003 = _2952 & _4002;
    assign f_pkt_g1 = _4003 & _4004;
    assign _7112 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7114 = _7051 ? _2759 : _7112;
    assign _7116 = _7084 ? _2759 : _7114;
    assign _452 = _7116;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3008 <= _2759;
        else
            _3008 <= _452;
    end
    assign _7313 = _3008 ? _2802 : _3003;
    assign _453 = _3003;
    assign _2629 = ~ _453;
    assign _2623 = _579[3:3];
    assign _2622 = _579[0:0];
    assign _2624 = _2622 ^ _2623;
    assign _2625 = _630 & _2624;
    assign _2626 = ~ _2625;
    assign _2627 = ~ _2626;
    assign _2628 = f_tx_empty | _2627;
    assign _2620 = ~ _512;
    assign _2621 = _496 & _2620;
    assign _2630 = _2621 ? _2629 : _2628;
    assign _3883 = ~ _2630;
    assign _7124 = g_bitpos + _2791;
    assign _7125 = _2687 ? _7124 : _7122;
    assign _7126 = _2678 ? _7125 : _7122;
    assign _7127 = _2671 ? _7126 : _7122;
    assign _7128 = _3285 ? _7122 : _7127;
    assign _7118 = g_bitpos + _2791;
    assign _7119 = g_data_left ? _7118 : g_bitpos;
    assign _7120 = _2597 ? g_bitpos : _7119;
    assign _7121 = _2721 ? _7120 : g_bitpos;
    assign _7122 = _2589 ? _7121 : g_bitpos;
    assign _7129 = _2670 ? _7128 : _7122;
    assign _7131 = _2697 ? _2793 : _7129;
    assign _454 = _7131;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_bitpos <= _2793;
        else
            g_bitpos <= _454;
    end
    assign _2617 = g_bitpos == _2793;
    assign _7147 = _7146 ? _7144 : g_lim;
    assign _7148 = g_len_cap ? _7147 : g_lim;
    assign _455 = _7148;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_lim <= _1870;
        else
            g_lim <= _455;
    end
    assign _2609 = { _1870,
                     g_lim };
    assign _457 = host_lane1_frame_bits;
    assign _7139 = g_sr[3:0];
    assign _459 = host_lane1_len_max;
    assign _7140 = _459 < _7139;
    assign _7141 = _7140 ? _459 : _7139;
    assign _7143 = { _2759,
                     _7141,
                     _2793 };
    assign _461 = host_lane1_skip;
    assign _7137 = { _2847,
                     _461 };
    assign _7144 = _7137 + _7143;
    assign _7145 = { _1870,
                     _7144 };
    assign _7146 = _7145 < _457;
    assign _7169 = _7146 ? _2802 : g_len_known;
    assign _463 = host_lane1_len_pos;
    assign _7155 = g_cnt[5:0];
    assign _7156 = _7155 == _463;
    assign _7151 = g_cnt[15:6];
    assign _7153 = _7151 == _4131;
    assign _7149 = ~ _489;
    assign _465 = host_lane1_len_en;
    assign _7150 = _465 & _7149;
    assign _7154 = _7150 & _7153;
    assign _7157 = _7154 & _7156;
    assign _7159 = _7157 ? _2802 : g_len_cap;
    assign _7160 = _2678 ? _7159 : g_len_cap;
    assign _7161 = _2671 ? _7160 : g_len_cap;
    assign _7162 = _3285 ? g_len_cap : _7161;
    assign _7163 = _2670 ? _7162 : g_len_cap;
    assign _7165 = g_len_cap ? _2759 : _7163;
    assign _7167 = _2697 ? _2759 : _7165;
    assign _466 = _7167;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_len_cap <= _2759;
        else
            g_len_cap <= _466;
    end
    assign _7170 = g_len_cap ? _7169 : g_len_known;
    assign _7172 = _2697 ? _2759 : _7170;
    assign _467 = _7172;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_len_known <= _2759;
        else
            g_len_known <= _467;
    end
    assign _2610 = g_len_known ? _2609 : _457;
    assign _7302 = g_cnt + _8119;
    assign _7303 = _2678 ? _7302 : _7300;
    assign _7304 = _2671 ? _7303 : _7300;
    assign _7305 = _3285 ? _7300 : _7304;
    assign _7296 = g_cnt + _8119;
    assign _7297 = g_data_left ? _7296 : g_cnt;
    assign _7298 = _2597 ? g_cnt : _7297;
    assign _469 = host_lane1_crc_width;
    assign _7287 = g_left - _5934;
    assign _5909 = ~ g_data_left;
    assign _471 = host_lane1_align;
    assign _7271 = _512 & _471;
    assign _473 = host_lane1_sync_mask;
    assign _475 = host_lane1_sync;
    assign _7174 = _506 == _1907;
    assign _7175 = _7174 ? _2425 : g_prev;
    assign _7176 = _2670 ? _7175 : g_prev;
    assign _7178 = _2697 ? _2802 : _7176;
    assign _476 = _7178;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_prev <= vdd;
        else
            g_prev <= _476;
    end
    assign _3275 = _2425 == g_prev;
    assign _7180 = _7179 ? _2425 : _3271;
    assign _7181 = _2670 ? _3271 : _7180;
    assign _477 = _7181;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3271 <= _2759;
        else
            _3271 <= _477;
    end
    assign _3267 = ~ _2523;
    assign _2522 = ~ g_slip;
    assign _2517 = _2514[17:0];
    assign _2513 = 19'b0000000000000000000;
    assign _2511 = _2451 + _2453;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2514 <= _2513;
        else
            _2514 <= _2511;
    end
    assign _2515 = _2514[18:18];
    assign _2516 = ~ _2515;
    assign _2518 = { _2516,
                     _2517 };
    assign _2509 = _2501[17:0];
    assign _2507 = _2501[18:18];
    assign _2508 = ~ _2507;
    assign _2510 = { _2508,
                     _2509 };
    assign _2519 = _2510 < _2518;
    assign _2504 = _2501[17:0];
    assign _2499 = ~ _2479;
    assign _2498 = ~ _2497;
    assign _2500 = _2498 & _2499;
    assign _2494 = { gnd,
                     g_ph };
    assign _2487 = g_ph == _1772;
    assign _2488 = { _2487,
                     _2487 };
    assign _2489 = { _2488,
                     _2488 };
    assign _2490 = { _2489,
                     _2489 };
    assign _2491 = { _2490,
                     _2490 };
    assign _2492 = { _2491,
                     _2487 };
    assign _2485 = { gnd,
                     _2484 };
    assign _2493 = _2485 | _2492;
    assign _2478 = ~ _2477;
    assign _7250 = ~ g_hoff;
    assign _7247 = _2404 & _2432;
    assign _7248 = _7247 & _2434;
    assign _7249 = _7248 ? _2477 : g_hoff;
    assign _2546 = _2529 < g_ph;
    assign _2547 = ~ _2546;
    assign _2484 = g_ph - _8119;
    assign _7232 = g_ph + _8119;
    assign _7233 = _2550 ? _7232 : g_ph;
    assign _7234 = _2543 ? _2484 : _7233;
    assign _7236 = _2444 ? _1772 : _7234;
    assign _7237 = _2440 ? _2529 : _7236;
    assign _7239 = _7237 + _8119;
    assign _7215 = _7211 == _1720;
    assign _7207 = { gnd,
                     _485 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7210 <= _1720;
        else
            _7210 <= _7207;
    end
    assign _7202 = 17'b00000000000000001;
    assign _7201 = { gnd,
                     _485 };
    assign _7203 = _7201 - _7202;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7206 <= _1720;
        else
            _7206 <= _7203;
    end
    assign _479 = host_lane1_div_frac;
    assign _7219 = { gnd,
                     _479 };
    assign _7221 = _7220[7:0];
    assign _7222 = _7217 ? _7221 : _7190;
    assign _7223 = _7187 ? _7222 : _7190;
    assign _7225 = _2697 ? _1870 : _7223;
    assign _480 = _7225;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7190 <= _1870;
        else
            _7190 <= _480;
    end
    assign _7218 = { gnd,
                     _7190 };
    assign _7220 = _7218 + _7219;
    assign _7226 = _7220[8:8];
    assign _7227 = _7217 ? _7226 : g_extra;
    assign _7228 = _7187 ? _7227 : g_extra;
    assign _7230 = _2697 ? _2759 : _7228;
    assign _481 = _7230;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_extra <= _2759;
        else
            g_extra <= _481;
    end
    assign _7211 = g_extra ? _7210 : _7206;
    assign _7197 = { gnd,
                     g_ph };
    assign _7212 = _7197 == _7211;
    assign _2549 = _2523 & _2548;
    assign _2550 = _2549 & g_hoff;
    assign _7195 = ~ _2550;
    assign _2542 = ~ g_hoff;
    assign _2541 = _2523 & _2540;
    assign _2543 = _2541 & _2542;
    assign _7194 = ~ _2543;
    assign _7196 = _7194 & _7195;
    assign _7213 = _7196 & _7212;
    assign _2442 = ~ _2434;
    assign _2443 = _2404 | _2442;
    assign _2444 = _2432 & _2443;
    assign _7216 = _2444 ? _7215 : _7213;
    assign _7192 = ~ _2440;
    assign _7191 = ~ _2413;
    assign _7193 = _7191 & _7192;
    assign _7217 = _7193 & _7216;
    assign _7241 = _7217 ? _1772 : _7239;
    assign _7186 = ~ _2413;
    assign _7183 = _2404 & _2432;
    assign _7182 = _2402 | _1134;
    assign _7184 = _7182 | _7183;
    assign _7185 = _7184 | _2408;
    assign _7187 = _7185 & _7186;
    assign _7242 = _7187 ? _7241 : g_ph;
    assign _7244 = _2697 ? _1772 : _7242;
    assign _482 = _7244;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_ph <= _1772;
        else
            g_ph <= _482;
    end
    assign _2545 = g_ph < _2529;
    assign _2472 = _2103[7:7];
    assign _2471 = _2103[6:6];
    assign _2470 = _2103[5:5];
    assign _2469 = _2103[4:4];
    assign _2468 = _2103[3:3];
    assign _2467 = _2103[2:2];
    assign _2466 = _2103[1:1];
    assign _2465 = _2103[0:0];
    always @* begin
        case (_502)
        0:
            _2473 = _2465;
        1:
            _2473 = _2466;
        2:
            _2473 = _2467;
        3:
            _2473 = _2468;
        4:
            _2473 = _2469;
        5:
            _2473 = _2470;
        6:
            _2473 = _2471;
        default:
            _2473 = _2472;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2476 <= _2759;
        else
            _2476 <= _2473;
    end
    assign _2477 = _2476 == _2425;
    assign _2496 = ~ g_hoff;
    assign _2497 = _2496 & _2477;
    assign _2548 = _2497 ? _2547 : _2545;
    assign _2538 = _2501[17:0];
    assign _2536 = _2501[18:18];
    assign _2537 = ~ _2536;
    assign _2539 = { _2537,
                     _2538 };
    assign _2534 = _2531[17:0];
    assign _2525 = _485[15:1];
    assign _2526 = { _2759,
                     _2525 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2529 <= _1772;
        else
            _2529 <= _2526;
    end
    assign _2531 = { gnd,
                     _2529,
                     _1907 };
    assign _2532 = _2531[18:18];
    assign _2533 = ~ _2532;
    assign _2535 = { _2533,
                     _2534 };
    assign _2540 = _2535 < _2539;
    assign _7245 = _2540 | _2548;
    assign _7246 = _2523 & _7245;
    assign _7251 = _7246 ? _7250 : _7249;
    assign _7252 = _2440 ? _2477 : _7251;
    assign _7254 = _2697 ? _2759 : _7252;
    assign _483 = _7254;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_hoff <= _2759;
        else
            g_hoff <= _483;
    end
    assign _2479 = g_hoff & _2478;
    assign _2495 = _2479 ? _2494 : _2493;
    assign _2501 = { _2495,
                     _2500,
                     vdd };
    assign _2502 = _2501[18:18];
    assign _2503 = ~ _2502;
    assign _2505 = { _2503,
                     _2504 };
    assign _2460 = _2457[17:0];
    assign _2453 = { _2793,
                     _485 };
    assign _485 = host_lane1_div_int;
    assign _2449 = _485[15:1];
    assign _2451 = { _2847,
                     _2449,
                     _2847 };
    assign _2454 = _2451 - _2453;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2457 <= _2513;
        else
            _2457 <= _2454;
    end
    assign _2458 = _2457[18:18];
    assign _2459 = ~ _2458;
    assign _2461 = { _2459,
                     _2460 };
    assign _2506 = _2461 < _2505;
    assign _2520 = _2506 & _2519;
    assign _1134 = g_mode == _2031;
    assign _2446 = _2402 | _1134;
    assign _2445 = _2432 & _2434;
    assign _2447 = _2445 & _2446;
    assign _2521 = _2447 & _2520;
    assign _2523 = _2521 & _2522;
    assign _7179 = _2523 | _2440;
    assign _7256 = _7179 ? _2802 : _3265;
    assign _7258 = _2670 ? _2759 : _7256;
    assign _7260 = _2697 ? _2759 : _7258;
    assign _486 = _7260;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3265 <= _2759;
        else
            _3265 <= _486;
    end
    assign _3261 = ~ _2413;
    assign _3262 = _2434 & _3261;
    assign _3266 = _3262 & _3265;
    assign _3268 = _3266 & _3267;
    assign _3272 = _3268 ? _3271 : _2425;
    assign _3260 = _506 == _1907;
    assign _3276 = _3260 ? _3275 : _3272;
    assign _7261 = _2671 ? _5878 : g_sr;
    assign _7262 = _3285 ? g_sr : _7261;
    assign _7263 = _2670 ? _7262 : g_sr;
    assign _7265 = _2697 ? _1772 : _7263;
    assign _487 = _7265;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_sr <= _1772;
        else
            g_sr <= _487;
    end
    assign _5877 = g_sr[14:0];
    assign _5878 = { _5877,
                     _3276 };
    assign _5879 = _5878 ^ _475;
    assign _5880 = _5879 & _473;
    assign _5882 = _5880 == _1772;
    assign _489 = host_lane1_crc_resid;
    assign _5872 = ~ _489;
    assign _5873 = _5872 | g_hunt;
    assign _5883 = _5873 & _5882;
    assign _7267 = _5883 ? _2759 : g_hunt;
    assign _7268 = _2671 ? _7267 : g_hunt;
    assign _7269 = _3285 ? g_hunt : _7268;
    assign _7270 = _2670 ? _7269 : g_hunt;
    assign _7272 = _2697 ? _7271 : _7270;
    assign _490 = _7272;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_hunt <= _2759;
        else
            g_hunt <= _490;
    end
    assign _5907 = ~ g_hunt;
    assign _5906 = _2670 & _2671;
    assign _5908 = _5906 & _5907;
    assign _5910 = _5908 & _5909;
    assign _5911 = _5910 & _2720;
    assign _7288 = _5911 ? _7287 : _7285;
    assign _2671 = ~ _2597;
    assign _7289 = _2671 ? _7288 : _7285;
    assign _7290 = _3285 ? _7285 : _7289;
    assign _7281 = g_left - _5934;
    assign _7282 = g_data_left ? g_left : _7281;
    assign _7283 = _2597 ? g_left : _7282;
    assign _7284 = _2721 ? _7283 : g_left;
    assign _7285 = _2589 ? _7284 : g_left;
    assign _7291 = _2670 ? _7290 : _7285;
    assign _7292 = _7279 ? _469 : _7291;
    assign _7294 = _2697 ? _6179 : _7292;
    assign _491 = _7294;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_left <= _6179;
        else
            g_left <= _491;
    end
    assign _2719 = g_left == _6179;
    assign _2720 = ~ _2719;
    assign _2714 = _2597 | g_data_left;
    assign _2721 = _2714 | _2720;
    assign _7299 = _2721 ? _7298 : g_cnt;
    assign _7300 = _2589 ? _7299 : g_cnt;
    assign _7306 = _2670 ? _7305 : _7300;
    assign _7308 = _2697 ? _1772 : _7306;
    assign _492 = _7308;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_cnt <= _1772;
        else
            g_cnt <= _492;
    end
    assign g_data_left = g_cnt < _2610;
    assign _2598 = ~ _2597;
    assign _2612 = _2598 & g_data_left;
    assign _2618 = _2612 & _2617;
    assign _3882 = _2589 & _2618;
    assign _3884 = _3882 & _3883;
    assign _7309 = ~ _512;
    assign _7310 = _496 & _7309;
    assign _7311 = _7310 & _3884;
    assign _7315 = _7311 ? _2759 : _7313;
    assign _7050 = f_lane_cmd == _2780;
    assign _7045 = _579[3:3];
    assign _7046 = _7045 ^ f_slot;
    assign _7047 = _630 & _7046;
    assign _7048 = ~ _7047;
    assign _7051 = _7048 & _7050;
    assign _7317 = _7051 ? _2759 : _7315;
    assign _7076 = _579[3:3];
    assign _7077 = _7076 ^ f_slot;
    assign _7078 = _630 & _7077;
    assign _7079 = ~ _7078;
    assign _7080 = ~ _7079;
    assign _7081 = _576 | _7080;
    assign _7082 = _3156 & _7081;
    assign _7073 = f_lane_cmd == _2782;
    assign _7068 = _579[3:3];
    assign _7069 = _7068 ^ f_slot;
    assign _7070 = _630 & _7069;
    assign _7071 = ~ _7070;
    assign _7074 = _7071 & _7073;
    assign _7075 = _7074 | _3151;
    assign _7083 = _7075 | _7082;
    assign _7066 = f_lane_cmd == _1993;
    assign _7061 = _579[3:3];
    assign _7062 = _7061 ^ f_slot;
    assign _7063 = _630 & _7062;
    assign _7064 = ~ _7063;
    assign _7067 = _7064 & _7066;
    assign _7084 = _7067 | _7083;
    assign _7319 = _7084 ? _2759 : _7317;
    assign _493 = _7319;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3003 <= _2759;
        else
            _3003 <= _493;
    end
    assign _7321 = _3003 | _7320;
    assign _494 = _7321;
    assign _2405 = ~ _512;
    assign _496 = host_pkt1_en;
    assign _2406 = _496 & _2405;
    assign _2404 = g_mode == _1907;
    assign _2407 = _2404 & _2406;
    assign _2408 = _2407 & _494;
    assign _2409 = _2402 | _2408;
    assign _2411 = _2409 & _2410;
    assign _2589 = _2411 & _2588;
    assign _7339 = _2589 ? _7338 : g_run;
    assign _7357 = _2670 ? _7356 : _7339;
    assign _7359 = _2697 ? _2793 : _7357;
    assign _497 = _7359;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_run <= _2793;
        else
            g_run <= _497;
    end
    assign _2596 = g_run == _350;
    assign _499 = host_lane1_stuff;
    assign _2591 = _499 == _2847;
    assign _2592 = ~ _2591;
    assign _2597 = _2592 & _2596;
    assign _3285 = _2597 & _3284;
    assign _7372 = _3285 ? _7361 : _7371;
    assign _7361 = _2440 ? _2759 : g_slip;
    assign _7373 = _2670 ? _7372 : _7361;
    assign _7375 = _2697 ? _2759 : _7373;
    assign _500 = _7375;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_slip <= _2759;
        else
            g_slip <= _500;
    end
    assign _2434 = _506 == _2822;
    assign _2431 = ~ _2413;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2428 <= _2759;
        else
            _2428 <= _2425;
    end
    assign _2421 = _651[7:7];
    assign _2420 = _651[6:6];
    assign _2419 = _651[5:5];
    assign _2418 = _651[4:4];
    assign _2417 = _651[3:3];
    assign _2416 = _651[2:2];
    assign _2415 = _651[1:1];
    assign _2414 = _651[0:0];
    assign _502 = host_lane1_data_pin;
    always @* begin
        case (_502)
        0:
            _2422 = _2414;
        1:
            _2422 = _2415;
        2:
            _2422 = _2416;
        3:
            _2422 = _2417;
        4:
            _2422 = _2418;
        5:
            _2422 = _2419;
        6:
            _2422 = _2420;
        default:
            _2422 = _2421;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2425 <= _2759;
        else
            _2425 <= _2422;
    end
    assign _2429 = _2425 ^ _2428;
    assign _2430 = _512 & _2429;
    assign _2432 = _2430 & _2431;
    assign _2435 = _2432 & _2434;
    assign _2436 = _2435 & _2402;
    assign _2440 = _2436 & g_slip;
    assign _2644 = ~ _2440;
    assign _2668 = _2644 & _2667;
    assign _504 = host_lane1_samp_lane;
    assign _2412 = _512 & _504;
    assign _2413 = _508 | _2412;
    assign _2669 = _2413 ? _2587 : _2668;
    assign _506 = host_lane1_code;
    assign _3243 = _506 == _2822;
    assign _3244 = ~ _3243;
    assign _508 = host_lane1_clk_pin_en;
    assign _3240 = ~ _508;
    assign _510 = host_lane1_readback;
    assign _512 = host_lane1_dir;
    assign _3237 = ~ _512;
    assign _3238 = _2402 & _3237;
    assign _3239 = _3238 & _510;
    assign _3241 = _3239 & _3240;
    assign _3245 = _3241 & _3244;
    assign _3246 = _3245 & _2669;
    assign _3251 = _3246 & _3250;
    assign _7385 = _3251 ? _2847 : _7383;
    assign _7439 = _2670 ? _7438 : _7385;
    assign _2709 = f_lane_cmd == _1993;
    assign _2704 = _579[3:3];
    assign _2705 = _2704 ^ f_slot;
    assign _2706 = _630 & _2705;
    assign _2707 = ~ _2706;
    assign _2710 = _2707 & _2709;
    assign _7441 = _2710 ? _2847 : _7439;
    assign _7278 = f_lane_cmd == _2003;
    assign _7273 = _579[3:3];
    assign _7274 = _7273 ^ f_slot;
    assign _7275 = _630 & _7274;
    assign _7276 = ~ _7275;
    assign _7279 = _7276 & _7278;
    assign _7448 = _7279 ? _7447 : _7441;
    assign _2696 = f_lane_cmd == _2780;
    assign _2691 = _579[3:3];
    assign _2692 = _2691 ^ f_slot;
    assign _2693 = _630 & _2692;
    assign _2694 = ~ _2693;
    assign _2697 = _2694 & _2696;
    assign _7455 = _2697 ? _7454 : _7448;
    assign _3229 = _579[3:3];
    assign _3230 = _3229 ^ f_slot;
    assign _3231 = _630 & _3230;
    assign _3232 = ~ _3231;
    assign _3233 = ~ _3232;
    assign _3234 = _576 | _3233;
    assign _3235 = _3156 & _3234;
    assign _3226 = f_lane_cmd == _2782;
    assign _3221 = _579[3:3];
    assign _3222 = _3221 ^ f_slot;
    assign _3223 = _630 & _3222;
    assign _3224 = ~ _3223;
    assign _3227 = _3224 & _3226;
    assign _3228 = _3227 | _3151;
    assign _3236 = _3228 | _3235;
    assign _7457 = _3236 ? _2847 : _7455;
    assign _513 = _7457;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_mode <= _2847;
        else
            g_mode <= _513;
    end
    assign _2402 = g_mode == _2822;
    assign _2643 = _2402 & _512;
    assign _2670 = _2643 & _2669;
    assign _2672 = _2670 & _2671;
    assign _2677 = _2672 & _2676;
    assign _2678 = _2677 & g_data_left;
    assign _2687 = _2678 & _2686;
    assign g_rx_push = _2687 & _2689;
    assign _2700 = g_rx_push & _2699;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_push_r <= _2759;
        else
            g_push_r <= _2700;
    end
    assign _2739 = g_push_r | _2738;
    assign _3345 = _2739 & _3344;
    assign _3357 = _3345 & _3356;
    assign _6750 = ~ _3342;
    assign _6751 = _6750 & _3357;
    assign _7459 = _6751 ? _2802 : _3342;
    assign _7462 = _3361 ? _7461 : _7459;
    assign _514 = _7462;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3342 <= _2759;
        else
            _3342 <= _514;
    end
    assign _3360 = _3342 | _3357;
    assign _3359 = ~ _3310;
    assign _3361 = _3359 & _3360;
    assign _3305 = _579[2:2];
    assign _3304 = _579[0:0];
    assign _3306 = _3304 ^ _3305;
    assign _3307 = _630 & _3306;
    assign _3308 = ~ _3307;
    assign _3300 = _579[2:2];
    assign _3299 = _579[1:1];
    assign _3301 = _3299 ^ _3300;
    assign _3302 = _630 & _3301;
    assign _3303 = ~ _3302;
    assign _3309 = _516 ? _3308 : _3303;
    assign _3296 = _584 & _582;
    assign _3297 = ~ _3296;
    assign _2376 = ~ g_rx_push_0;
    assign _2370 = g_bitpos_0 + _2791;
    assign _2365 = ~ _2239;
    assign g_tx_bit_0 = _2231 & _2363;
    assign _2366 = g_tx_bit_0 & _2365;
    assign _2367 = _2366 & g_data_left_0;
    assign _2368 = _2329 | _2367;
    assign _2371 = _2368 ? _2370 : g_bitpos_0;
    assign _2373 = _2371 == _2793;
    assign _2374 = ~ _2373;
    assign _2354 = ~ _536;
    assign _2353 = _2352 & _582;
    assign _2355 = _2353 & _2354;
    assign _2375 = _2355 & _2374;
    assign _2377 = _2375 & _2376;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2380 <= _2759;
        else
            _2380 <= _2377;
    end
    assign _2340 = _2339 & _536;
    assign _2341 = ~ _2340;
    assign _2331 = g_bitpos_0 == _2003;
    assign g_rx_push_0 = _2329 & _2331;
    assign _2342 = g_rx_push_0 & _2341;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_push_r_0 <= _2759;
        else
            g_push_r_0 <= _2342;
    end
    assign _2381 = g_push_r_0 | _2380;
    assign _3298 = _2381 & _3297;
    assign _3310 = _3298 & _3309;
    assign _6173 = _3310 | _3361;
    assign _516 = host_rx_to_tx;
    assign _6174 = _516 & _6173;
    assign _517 = _6174;
    assign _5438 = _517 | _5437;
    assign _5440 = _5438 & _5439;
    assign _7463 = _5440 ^ _6891;
    assign _7469 = _7463 ? _7468 : _518;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7472 <= _6179;
        else
            _7472 <= _7469;
    end
    assign _518 = _7472;
    assign f_tx_empty = _518 == _6179;
    assign _2270 = f_tx_empty | _2269;
    assign _2262 = ~ _582;
    assign _2263 = _584 & _2262;
    assign _2272 = _2263 ? _2271 : _2270;
    assign _3876 = ~ _2272;
    assign _7480 = g_bitpos_0 + _2791;
    assign _2325 = g_cnt_0[5:0];
    assign _2326 = _2325 < _526;
    assign _2327 = ~ _2326;
    assign _2321 = g_cnt_0[15:6];
    assign _2323 = _2321 == _4131;
    assign _2324 = ~ _2323;
    assign _2328 = _2324 | _2327;
    assign _2329 = _2320 & _2328;
    assign _7481 = _2329 ? _7480 : _7478;
    assign _7482 = _2320 ? _7481 : _7478;
    assign _7483 = _2313 ? _7482 : _7478;
    assign _7484 = _3213 ? _7478 : _7483;
    assign _7474 = g_bitpos_0 + _2791;
    assign _7475 = g_data_left_0 ? _7474 : g_bitpos_0;
    assign _7476 = _2239 ? g_bitpos_0 : _7475;
    assign _7477 = _2363 ? _7476 : g_bitpos_0;
    assign _7478 = _2231 ? _7477 : g_bitpos_0;
    assign _7485 = _2312 ? _7484 : _7478;
    assign _7487 = _2339 ? _2793 : _7485;
    assign _519 = _7487;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_bitpos_0 <= _2793;
        else
            g_bitpos_0 <= _519;
    end
    assign _2259 = g_bitpos_0 == _2793;
    assign _7503 = _7502 ? _7500 : g_lim_0;
    assign _7504 = g_len_cap_0 ? _7503 : g_lim_0;
    assign _520 = _7504;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_lim_0 <= _1870;
        else
            g_lim_0 <= _520;
    end
    assign _2251 = { _1870,
                     g_lim_0 };
    assign _522 = host_lane0_frame_bits;
    assign _7495 = g_sr_0[3:0];
    assign _524 = host_lane0_len_max;
    assign _7496 = _524 < _7495;
    assign _7497 = _7496 ? _524 : _7495;
    assign _7499 = { _2759,
                     _7497,
                     _2793 };
    assign _526 = host_lane0_skip;
    assign _7493 = { _2847,
                     _526 };
    assign _7500 = _7493 + _7499;
    assign _7501 = { _1870,
                     _7500 };
    assign _7502 = _7501 < _522;
    assign _7525 = _7502 ? _2802 : g_len_known_0;
    assign _528 = host_lane0_len_pos;
    assign _7511 = g_cnt_0[5:0];
    assign _7512 = _7511 == _528;
    assign _7507 = g_cnt_0[15:6];
    assign _7509 = _7507 == _4131;
    assign _7505 = ~ _556;
    assign _530 = host_lane0_len_en;
    assign _7506 = _530 & _7505;
    assign _7510 = _7506 & _7509;
    assign _7513 = _7510 & _7512;
    assign _7515 = _7513 ? _2802 : g_len_cap_0;
    assign _7516 = _2320 ? _7515 : g_len_cap_0;
    assign _7517 = _2313 ? _7516 : g_len_cap_0;
    assign _7518 = _3213 ? g_len_cap_0 : _7517;
    assign _7519 = _2312 ? _7518 : g_len_cap_0;
    assign _7521 = g_len_cap_0 ? _2759 : _7519;
    assign _7523 = _2339 ? _2759 : _7521;
    assign _531 = _7523;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_len_cap_0 <= _2759;
        else
            g_len_cap_0 <= _531;
    end
    assign _7526 = g_len_cap_0 ? _7525 : g_len_known_0;
    assign _7528 = _2339 ? _2759 : _7526;
    assign _532 = _7528;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_len_known_0 <= _2759;
        else
            g_len_known_0 <= _532;
    end
    assign _2252 = g_len_known_0 ? _2251 : _522;
    assign _7658 = g_cnt_0 + _8119;
    assign _2318 = ~ g_hunt_0;
    assign _2314 = _2312 & _2313;
    assign _2319 = _2314 & _2318;
    assign _2320 = _2319 & g_data_left_0;
    assign _7659 = _2320 ? _7658 : _7656;
    assign _7660 = _2313 ? _7659 : _7656;
    assign _7661 = _3213 ? _7656 : _7660;
    assign _7652 = g_cnt_0 + _8119;
    assign _7653 = g_data_left_0 ? _7652 : g_cnt_0;
    assign _7654 = _2239 ? g_cnt_0 : _7653;
    assign _534 = host_lane0_crc_width;
    assign _7643 = g_left_0 - _5934;
    assign _5991 = ~ g_data_left_0;
    assign _536 = host_lane0_align;
    assign _7627 = _582 & _536;
    assign _538 = host_lane0_sync_mask;
    assign _540 = host_lane0_sync;
    assign _7530 = _567 == _1907;
    assign _7531 = _7530 ? _2061 : g_prev_0;
    assign _7532 = _2312 ? _7531 : g_prev_0;
    assign _7534 = _2339 ? _2802 : _7532;
    assign _541 = _7534;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _541;
    end
    assign _3203 = _2061 == g_prev_0;
    assign _7536 = _7535 ? _2061 : _3199;
    assign _7537 = _2312 ? _3199 : _7536;
    assign _542 = _7537;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3199 <= _2759;
        else
            _3199 <= _542;
    end
    assign _3195 = ~ _2162;
    assign _2161 = ~ g_slip_0;
    assign _2156 = _2153[17:0];
    assign _2150 = _2087 + _2089;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2153 <= _2513;
        else
            _2153 <= _2150;
    end
    assign _2154 = _2153[18:18];
    assign _2155 = ~ _2154;
    assign _2157 = { _2155,
                     _2156 };
    assign _2148 = _2140[17:0];
    assign _2146 = _2140[18:18];
    assign _2147 = ~ _2146;
    assign _2149 = { _2147,
                     _2148 };
    assign _2158 = _2149 < _2157;
    assign _2143 = _2140[17:0];
    assign _2138 = ~ _2118;
    assign _2137 = ~ _2136;
    assign _2139 = _2137 & _2138;
    assign _2133 = { gnd,
                     g_ph_0 };
    assign _2126 = g_ph_0 == _1772;
    assign _2127 = { _2126,
                     _2126 };
    assign _2128 = { _2127,
                     _2127 };
    assign _2129 = { _2128,
                     _2128 };
    assign _2130 = { _2129,
                     _2129 };
    assign _2131 = { _2130,
                     _2126 };
    assign _2124 = { gnd,
                     _2123 };
    assign _2132 = _2124 | _2131;
    assign _2117 = ~ _2116;
    assign _7606 = ~ g_hoff_0;
    assign _7603 = _2040 & _2068;
    assign _7604 = _7603 & _2070;
    assign _7605 = _7604 ? _2116 : g_hoff_0;
    assign _2185 = _2168 < g_ph_0;
    assign _2186 = ~ _2185;
    assign _2123 = g_ph_0 - _8119;
    assign _7588 = g_ph_0 + _8119;
    assign _7589 = _2189 ? _7588 : g_ph_0;
    assign _7590 = _2182 ? _2123 : _7589;
    assign _7592 = _2080 ? _1772 : _7590;
    assign _7593 = _2076 ? _2168 : _7592;
    assign _7595 = _7593 + _8119;
    assign _7571 = _7567 == _1720;
    assign _7563 = { gnd,
                     _552 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7566 <= _1720;
        else
            _7566 <= _7563;
    end
    assign _7557 = { gnd,
                     _552 };
    assign _7559 = _7557 - _7202;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7562 <= _1720;
        else
            _7562 <= _7559;
    end
    assign _544 = host_lane0_div_frac;
    assign _7575 = { gnd,
                     _544 };
    assign _7577 = _7576[7:0];
    assign _7578 = _7573 ? _7577 : _7546;
    assign _7579 = _7543 ? _7578 : _7546;
    assign _7581 = _2339 ? _1870 : _7579;
    assign _545 = _7581;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7546 <= _1870;
        else
            _7546 <= _545;
    end
    assign _7574 = { gnd,
                     _7546 };
    assign _7576 = _7574 + _7575;
    assign _7582 = _7576[8:8];
    assign _7583 = _7573 ? _7582 : g_extra_0;
    assign _7584 = _7543 ? _7583 : g_extra_0;
    assign _7586 = _2339 ? _2759 : _7584;
    assign _546 = _7586;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_extra_0 <= _2759;
        else
            g_extra_0 <= _546;
    end
    assign _7567 = g_extra_0 ? _7566 : _7562;
    assign _7553 = { gnd,
                     g_ph_0 };
    assign _7568 = _7553 == _7567;
    assign _2188 = _2162 & _2187;
    assign _2189 = _2188 & g_hoff_0;
    assign _7551 = ~ _2189;
    assign _2181 = ~ g_hoff_0;
    assign _2180 = _2162 & _2179;
    assign _2182 = _2180 & _2181;
    assign _7550 = ~ _2182;
    assign _7552 = _7550 & _7551;
    assign _7569 = _7552 & _7568;
    assign _2078 = ~ _2070;
    assign _2079 = _2040 | _2078;
    assign _2080 = _2068 & _2079;
    assign _7572 = _2080 ? _7571 : _7569;
    assign _7548 = ~ _2076;
    assign _7547 = ~ _2049;
    assign _7549 = _7547 & _7548;
    assign _7573 = _7549 & _7572;
    assign _7597 = _7573 ? _1772 : _7595;
    assign _7542 = ~ _2049;
    assign _7539 = _2040 & _2068;
    assign _7538 = _2038 | _1100;
    assign _7540 = _7538 | _7539;
    assign _7541 = _7540 | _2044;
    assign _7543 = _7541 & _7542;
    assign _7598 = _7543 ? _7597 : g_ph_0;
    assign _7600 = _2339 ? _1772 : _7598;
    assign _547 = _7600;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_ph_0 <= _1772;
        else
            g_ph_0 <= _547;
    end
    assign _2184 = g_ph_0 < _2168;
    assign _2111 = _2103[7:7];
    assign _2110 = _2103[6:6];
    assign _2109 = _2103[5:5];
    assign _2108 = _2103[4:4];
    assign _2107 = _2103[3:3];
    assign _2106 = _2103[2:2];
    assign _2105 = _2103[1:1];
    assign _549 = pins_hn;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2103 <= _1870;
        else
            _2103 <= _549;
    end
    assign _2104 = _2103[0:0];
    always @* begin
        case (_569)
        0:
            _2112 = _2104;
        1:
            _2112 = _2105;
        2:
            _2112 = _2106;
        3:
            _2112 = _2107;
        4:
            _2112 = _2108;
        5:
            _2112 = _2109;
        6:
            _2112 = _2110;
        default:
            _2112 = _2111;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2115 <= _2759;
        else
            _2115 <= _2112;
    end
    assign _2116 = _2115 == _2061;
    assign _2135 = ~ g_hoff_0;
    assign _2136 = _2135 & _2116;
    assign _2187 = _2136 ? _2186 : _2184;
    assign _2177 = _2140[17:0];
    assign _2175 = _2140[18:18];
    assign _2176 = ~ _2175;
    assign _2178 = { _2176,
                     _2177 };
    assign _2173 = _2170[17:0];
    assign _2164 = _552[15:1];
    assign _2165 = { _2759,
                     _2164 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2168 <= _1772;
        else
            _2168 <= _2165;
    end
    assign gnd = 1'b0;
    assign _2170 = { gnd,
                     _2168,
                     _1907 };
    assign _2171 = _2170[18:18];
    assign _2172 = ~ _2171;
    assign _2174 = { _2172,
                     _2173 };
    assign _2179 = _2174 < _2178;
    assign _7601 = _2179 | _2187;
    assign _7602 = _2162 & _7601;
    assign _7607 = _7602 ? _7606 : _7605;
    assign _7608 = _2076 ? _2116 : _7607;
    assign _7610 = _2339 ? _2759 : _7608;
    assign _550 = _7610;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_hoff_0 <= _2759;
        else
            g_hoff_0 <= _550;
    end
    assign _2118 = g_hoff_0 & _2117;
    assign _2134 = _2118 ? _2133 : _2132;
    assign _2140 = { _2134,
                     _2139,
                     vdd };
    assign _2141 = _2140[18:18];
    assign _2142 = ~ _2141;
    assign _2144 = { _2142,
                     _2143 };
    assign _2096 = _2093[17:0];
    assign _2089 = { _2793,
                     _552 };
    assign _552 = host_lane0_div_int;
    assign _2085 = _552[15:1];
    assign _2087 = { _2847,
                     _2085,
                     _2847 };
    assign _2090 = _2087 - _2089;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2093 <= _2513;
        else
            _2093 <= _2090;
    end
    assign _2094 = _2093[18:18];
    assign _2095 = ~ _2094;
    assign _2097 = { _2095,
                     _2096 };
    assign _2145 = _2097 < _2144;
    assign _2159 = _2145 & _2158;
    assign _1100 = g_mode_0 == _2031;
    assign _2082 = _2038 | _1100;
    assign _2081 = _2068 & _2070;
    assign _2083 = _2081 & _2082;
    assign _2160 = _2083 & _2159;
    assign _2162 = _2160 & _2161;
    assign _7535 = _2162 | _2076;
    assign _7612 = _7535 ? _2802 : _3193;
    assign _7614 = _2312 ? _2759 : _7612;
    assign _7616 = _2339 ? _2759 : _7614;
    assign _553 = _7616;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3193 <= _2759;
        else
            _3193 <= _553;
    end
    assign _3189 = ~ _2049;
    assign _3190 = _2070 & _3189;
    assign _3194 = _3190 & _3193;
    assign _3196 = _3194 & _3195;
    assign _3200 = _3196 ? _3199 : _2061;
    assign _3188 = _567 == _1907;
    assign _3204 = _3188 ? _3203 : _3200;
    assign _7617 = _2313 ? _5970 : g_sr_0;
    assign _7618 = _3213 ? g_sr_0 : _7617;
    assign _7619 = _2312 ? _7618 : g_sr_0;
    assign _7621 = _2339 ? _1772 : _7619;
    assign _554 = _7621;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_sr_0 <= _1772;
        else
            g_sr_0 <= _554;
    end
    assign _5969 = g_sr_0[14:0];
    assign _5970 = { _5969,
                     _3204 };
    assign _5971 = _5970 ^ _540;
    assign _5972 = _5971 & _538;
    assign _5974 = _5972 == _1772;
    assign _556 = host_lane0_crc_resid;
    assign _5964 = ~ _556;
    assign _5965 = _5964 | g_hunt_0;
    assign _5975 = _5965 & _5974;
    assign _7623 = _5975 ? _2759 : g_hunt_0;
    assign _7624 = _2313 ? _7623 : g_hunt_0;
    assign _7625 = _3213 ? g_hunt_0 : _7624;
    assign _7626 = _2312 ? _7625 : g_hunt_0;
    assign _7628 = _2339 ? _7627 : _7626;
    assign _557 = _7628;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_hunt_0 <= _2759;
        else
            g_hunt_0 <= _557;
    end
    assign _5989 = ~ g_hunt_0;
    assign _5988 = _2312 & _2313;
    assign _5990 = _5988 & _5989;
    assign _5992 = _5990 & _5991;
    assign _5993 = _5992 & _2362;
    assign _7644 = _5993 ? _7643 : _7641;
    assign _2313 = ~ _2239;
    assign _7645 = _2313 ? _7644 : _7641;
    assign _7646 = _3213 ? _7641 : _7645;
    assign _7637 = g_left_0 - _5934;
    assign _7638 = g_data_left_0 ? g_left_0 : _7637;
    assign _7639 = _2239 ? g_left_0 : _7638;
    assign _7640 = _2363 ? _7639 : g_left_0;
    assign _7641 = _2231 ? _7640 : g_left_0;
    assign _7647 = _2312 ? _7646 : _7641;
    assign _7648 = _7635 ? _534 : _7647;
    assign _7650 = _2339 ? _6179 : _7648;
    assign _558 = _7650;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_left_0 <= _6179;
        else
            g_left_0 <= _558;
    end
    assign _2361 = g_left_0 == _6179;
    assign _2362 = ~ _2361;
    assign _2356 = _2239 | g_data_left_0;
    assign _2363 = _2356 | _2362;
    assign _7655 = _2363 ? _7654 : g_cnt_0;
    assign _7656 = _2231 ? _7655 : g_cnt_0;
    assign _7662 = _2312 ? _7661 : _7656;
    assign _7664 = _2339 ? _1772 : _7662;
    assign _559 = _7664;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_cnt_0 <= _1772;
        else
            g_cnt_0 <= _559;
    end
    assign g_data_left_0 = g_cnt_0 < _2252;
    assign _2240 = ~ _2239;
    assign _2254 = _2240 & g_data_left_0;
    assign _2260 = _2254 & _2259;
    assign _3875 = _2231 & _2260;
    assign _3877 = _3875 & _3876;
    assign _7665 = ~ _582;
    assign _7666 = _584 & _7665;
    assign _7667 = _7666 & _3877;
    assign _7671 = _7667 ? _2759 : _7669;
    assign _7673 = _6737 ? _2759 : _7671;
    assign _7675 = _6730 ? _2759 : _7673;
    assign _560 = _7675;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2963 <= _2759;
        else
            _2963 <= _560;
    end
    assign _7677 = _2963 | _7676;
    assign _561 = _7677;
    assign _2041 = ~ _582;
    assign _2042 = _584 & _2041;
    assign _2043 = _2040 & _2042;
    assign _2044 = _2043 & _561;
    assign _2045 = _2038 | _2044;
    assign _2047 = _2045 & _2046;
    assign _2231 = _2047 & _2230;
    assign _7695 = _2231 ? _7694 : g_run_0;
    assign _7713 = _2312 ? _7712 : _7695;
    assign _7715 = _2339 ? _2793 : _7713;
    assign _562 = _7715;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_run_0 <= _2793;
        else
            g_run_0 <= _562;
    end
    assign _2238 = g_run_0 == _343;
    assign _564 = host_lane0_stuff;
    assign _2233 = _564 == _2847;
    assign _2234 = ~ _2233;
    assign _2239 = _2234 & _2238;
    assign _3213 = _2239 & _3212;
    assign _7728 = _3213 ? _7717 : _7727;
    assign _7717 = _2076 ? _2759 : g_slip_0;
    assign _7729 = _2312 ? _7728 : _7717;
    assign _7731 = _2339 ? _2759 : _7729;
    assign _565 = _7731;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_slip_0 <= _2759;
        else
            g_slip_0 <= _565;
    end
    assign _567 = host_lane0_code;
    assign _2070 = _567 == _2822;
    assign _2067 = ~ _2049;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2064 <= _2759;
        else
            _2064 <= _2061;
    end
    assign _2057 = _651[7:7];
    assign _2056 = _651[6:6];
    assign _2055 = _651[5:5];
    assign _2054 = _651[4:4];
    assign _2053 = _651[3:3];
    assign _2052 = _651[2:2];
    assign _2051 = _651[1:1];
    assign _2050 = _651[0:0];
    assign _569 = host_lane0_data_pin;
    always @* begin
        case (_569)
        0:
            _2058 = _2050;
        1:
            _2058 = _2051;
        2:
            _2058 = _2052;
        3:
            _2058 = _2053;
        4:
            _2058 = _2054;
        5:
            _2058 = _2055;
        6:
            _2058 = _2056;
        default:
            _2058 = _2057;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2061 <= _2759;
        else
            _2061 <= _2058;
    end
    assign _2065 = _2061 ^ _2064;
    assign _2066 = _582 & _2065;
    assign _2068 = _2066 & _2067;
    assign _2071 = _2068 & _2070;
    assign _2072 = _2071 & _2038;
    assign _2076 = _2072 & g_slip_0;
    assign _2286 = ~ _2076;
    assign _2310 = _2286 & _2309;
    assign _571 = host_lane0_samp_lane;
    assign _2048 = _582 & _571;
    assign _573 = host_lane0_clk_pin_en;
    assign _2049 = _573 | _2048;
    assign _2311 = _2049 ? _2229 : _2310;
    assign _2038 = g_mode_0 == _2822;
    assign _2285 = _2038 & _582;
    assign _2312 = _2285 & _2311;
    assign _7795 = _2312 ? _7794 : _7741;
    assign _2351 = f_lane_cmd == _2788;
    assign _2346 = _579[2:2];
    assign _2347 = _2346 ^ f_slot;
    assign _2348 = _630 & _2347;
    assign _2349 = ~ _2348;
    assign _2352 = _2349 & _2351;
    assign _7797 = _2352 ? _2847 : _7795;
    assign _7634 = f_lane_cmd == _2786;
    assign _7629 = _579[2:2];
    assign _7630 = _7629 ^ f_slot;
    assign _7631 = _630 & _7630;
    assign _7632 = ~ _7631;
    assign _7635 = _7632 & _7634;
    assign _7804 = _7635 ? _7803 : _7797;
    assign _2338 = f_lane_cmd == _2791;
    assign _2333 = _579[2:2];
    assign _2334 = _2333 ^ f_slot;
    assign _2335 = _630 & _2334;
    assign _2336 = ~ _2335;
    assign _2339 = _2336 & _2338;
    assign _7811 = _2339 ? _7810 : _7804;
    assign _3157 = _579[2:2];
    assign _3158 = _3157 ^ f_slot;
    assign _3159 = _630 & _3158;
    assign _3160 = ~ _3159;
    assign _3161 = ~ _3160;
    assign _3162 = _576 | _3161;
    assign _3163 = _3156 & _3162;
    assign _3145 = f_lane_cmd == _2782;
    assign _3140 = _579[2:2];
    assign _3141 = _3140 ^ f_slot;
    assign _3142 = _630 & _3141;
    assign _3143 = ~ _3142;
    assign _3146 = _3143 & _3145;
    assign _3152 = _3146 | _3151;
    assign _3164 = _3152 | _3163;
    assign _7813 = _3164 ? _2847 : _7811;
    assign _574 = _7813;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_mode_0 <= _2847;
        else
            g_mode_0 <= _574;
    end
    assign _2040 = g_mode_0 == _1907;
    assign _2959 = _2040 | _2038;
    assign _6736 = f_lane_cmd == _2791;
    assign _6731 = _579[2:2];
    assign _6732 = _6731 ^ f_slot;
    assign _6733 = _630 & _6732;
    assign _6734 = ~ _6733;
    assign _6737 = _6734 & _6736;
    assign _7819 = _6737 ? _2802 : _2957;
    assign _6722 = _579[2:2];
    assign _6723 = _6722 ^ f_slot;
    assign _6724 = _630 & _6723;
    assign _6725 = ~ _6724;
    assign _6726 = ~ _6725;
    assign _576 = host_halt_both;
    assign _6727 = _576 | _6726;
    assign _6728 = _3156 & _6727;
    assign _6719 = f_lane_cmd == _2782;
    assign _6714 = _579[2:2];
    assign _6715 = _6714 ^ f_slot;
    assign _6716 = _630 & _6715;
    assign _6717 = ~ _6716;
    assign _6720 = _6717 & _6719;
    assign _6721 = _6720 | _3151;
    assign _6729 = _6721 | _6728;
    assign _1820 = _1266[90:88];
    assign _1819 = _1260[90:88];
    assign _1818 = _1254[90:88];
    assign _1817 = _646[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _1817;
        1:
            f_w_tx_pin = _1818;
        2:
            f_w_tx_pin = _1819;
        default:
            f_w_tx_pin = _1820;
        endcase
    end
    assign _1813 = _1266[87:87];
    assign _1812 = _1260[87:87];
    assign _1811 = _1254[87:87];
    assign _1810 = _646[87:87];
    always @* begin
        case (f_winner)
        0:
            _1814 = _1810;
        1:
            _1814 = _1811;
        2:
            _1814 = _1812;
        default:
            _1814 = _1813;
        endcase
    end
    assign _7814 = ~ _1814;
    assign _7815 = _1789 & _7814;
    assign _7817 = _7815 ? f_w_tx_pin : _2793;
    assign f_lane_cmd = _7817;
    assign _6712 = f_lane_cmd == _2788;
    assign _579 = host_owners;
    assign _6707 = _579[2:2];
    assign _6708 = _6707 ^ f_slot;
    assign _6709 = _630 & _6708;
    assign _6710 = ~ _6709;
    assign _6713 = _6710 & _6712;
    assign _6730 = _6713 | _6729;
    assign _7821 = _6730 ? _2759 : _7819;
    assign _580 = _7821;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2957 <= _2759;
        else
            _2957 <= _580;
    end
    assign _582 = host_lane0_dir;
    assign _2953 = ~ _582;
    assign _584 = host_pkt0_en;
    assign _2954 = _584 & _2953;
    assign _2958 = _2954 & _2957;
    assign _2960 = _2958 & _2959;
    assign _2965 = _2960 & _2964;
    assign _2970 = _2965 & _2969;
    assign f_pkt_tx_req0 = _2970 & _2983;
    assign _4015 = f_pkt_tx_req0 | _2989;
    assign _2947 = f_fetch_rd | f_sweeping;
    assign _2951 = _2947 | f_store_we;
    assign _2952 = ~ _2951;
    assign f_pkt_g0 = _2952 & _4015;
    assign _6767 = f_pkt_g0 ? _6766 : _6764;
    assign _7822 = _6767[11:4];
    assign _2949 = ~ f_sweeping;
    assign _586 = host_rec_we;
    assign _2948 = _586 & _2857;
    assign f_store_we = _2948 & _2949;
    assign _7824 = f_store_we ? _7823 : _7822;
    assign _7826 = f_sweeping ? _7825 : _7824;
    assign _2942 = f_beat < _2782;
    assign f_fetch_rd = f_in_fetch & _2942;
    assign _7829 = f_fetch_rd ? _7828 : _7826;
    assign _7889 = _7888[_7829];
    always @(posedge _625) begin
        if (_7898)
            _7899 <= _7889;
    end
    assign _8020 = { _7899,
                     _7907,
                     _7915,
                     _7923,
                     _7931,
                     _7939,
                     _7947,
                     _7955,
                     _7963,
                     _7971,
                     _7979,
                     _7987,
                     _7995,
                     _8003,
                     _8011,
                     _8019 };
    assign _587 = _8020;
    assign _698 = _630 ? _697 : _587;
    assign _8023 = f_beat == _2791;
    assign _8024 = _8023 ? _698 : _589;
    assign _8021 = _615 == _1907;
    assign _8025 = _8021 ? _8024 : _589;
    assign _588 = _8025;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2839 <= _8166;
        else
            _2839 <= _588;
    end
    assign _8029 = _630 ? _8028 : _2839;
    assign _589 = _8029;
    assign _706 = _589[87:80];
    assign _704 = f_beat == _2791;
    assign _705 = f_in_fetch & _704;
    assign _708 = _705 ? _707 : _706;
    assign _709 = _708[7:7];
    assign _757 = _709 ? _756 : _2793;
    assign _788 = _757 < _787;
    assign _789 = _788 ? _787 : _757;
    assign _852 = _789 < _851;
    assign _853 = _852 ? _851 : _789;
    assign _980 = _853 < _979;
    assign _981 = _980 ? _979 : _853;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1201 <= _2793;
        else
            _1201 <= _981;
    end
    assign f_adjage0 = _630 ? _1204 : _1201;
    always @* begin
        case (f_winner)
        0:
            _6307 = f_adjage0;
        1:
            _6307 = f_adjage1;
        2:
            _6307 = f_adjage2;
        default:
            _6307 = f_adjage3;
        endcase
    end
    assign _6309 = f_entry_now ? _2793 : _6307;
    assign _8069 = { _4134,
                     _6309 };
    assign _8065 = f_pre_fix & f_tick;
    assign _8066 = { _8122,
                     _8065 };
    assign _8062 = _597 + _8119;
    assign _8058 = _597 == _4114;
    assign _8059 = ~ _8058;
    assign _743 = 9'b111111111;
    assign _744 = _591 == _743;
    assign _741 = 6'b111111;
    assign _740 = _591[5:0];
    assign _742 = _740 == _741;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8039 <= _5639;
        else
            _8039 <= _8036;
    end
    assign _8030 = 9'b000000001;
    assign _8031 = _591 + _8030;
    assign _8033 = f_start_ok ? _5639 : _8031;
    assign _590 = _8033;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8036 <= _5639;
        else
            _8036 <= _590;
    end
    assign _8040 = _630 ? _8039 : _8036;
    assign _591 = _8040;
    assign _737 = _591[2:0];
    assign _739 = _737 == _2003;
    always @* begin
        case (_719)
        0:
            f_tick = vdd;
        1:
            f_tick = _739;
        2:
            f_tick = _742;
        default:
            f_tick = _744;
        endcase
    end
    assign _8060 = f_tick & _8059;
    assign _8063 = _8060 ? _8062 : _597;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8051 <= _2793;
        else
            _8051 <= _8048;
    end
    assign _8042 = _1789 ? _6288 : _2793;
    assign _8043 = f_in_eval ? _8042 : f_ent_rst;
    assign _8045 = f_start_ok ? _2003 : _8043;
    assign _592 = _8045;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8048 <= _2793;
        else
            _8048 <= _592;
    end
    assign _8052 = _630 ? _8051 : _8048;
    assign f_ent_rst = _8052;
    assign _8055 = f_ent_rst[1:1];
    assign _719 = _718[63:62];
    assign _721 = _719 == _2847;
    assign _722 = ~ _721;
    assign _716 = f_beat == _2788;
    assign _595 = host_pre_entry;
    assign _714 = _595 & f_in_fetch;
    assign _717 = _714 & _716;
    assign f_pre_fix = _717 & _722;
    assign _8056 = f_pre_fix & _8055;
    assign _8067 = _8056 ? _8066 : _8063;
    assign _8053 = f_a_rst[1:1];
    assign _8054 = f_act_en & _8053;
    assign _8070 = _8054 ? _8069 : _8067;
    assign _8072 = f_start_ok ? _1772 : _8070;
    assign _596 = _8072;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8075 <= _1772;
        else
            _8075 <= _596;
    end
    assign _8079 = _630 ? _8078 : _8075;
    assign _597 = _8079;
    assign _1298 = _1254[25:24];
    always @* begin
        case (_1298)
        0:
            _1299 = f_clk0;
        1:
            _1299 = _597;
        2:
            _1299 = _273;
        default:
            _1299 = _273;
        endcase
    end
    assign _1301 = _1299 == _4114;
    assign _1391 = _1301 ? _1390 : _1387;
    assign _674 = { f_in_eval,
                    f_in_eval };
    assign _675 = { _674,
                    _674 };
    assign _676 = { _675,
                    _675 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8095 <= _1870;
        else
            _8095 <= _8092;
    end
    assign _1266 = f_rec[511:400];
    assign f_chgmask3 = _1266[23:16];
    assign _1260 = f_rec[399:288];
    assign f_chgmask2 = _1260[23:16];
    assign f_chgmask0 = _646[23:16];
    always @* begin
        case (f_winner)
        0:
            _8085 = f_chgmask0;
        1:
            _8085 = f_chgmask1;
        2:
            _8085 = f_chgmask2;
        default:
            _8085 = f_chgmask3;
        endcase
    end
    assign _8086 = _1789 ? _8085 : _1870;
    assign _8087 = ~ _8086;
    assign f_watch = _718[57:50];
    assign _8082 = ~ f_watch;
    assign _8083 = f_changed_all & _8082;
    assign _8088 = _8083 & _8087;
    assign _599 = host_keep_chg;
    assign _8080 = f_in_eval & _599;
    assign _8089 = _8080 ? _8088 : _1870;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8092 <= _1870;
        else
            _8092 <= _8089;
    end
    assign _8096 = _630 ? _8095 : _8092;
    assign f_kept = _8096;
    assign _677 = f_kept & _676;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _670 <= _1870;
        else
            _670 <= _667;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _667 <= _1870;
        else
            _667 <= f_pins_s;
    end
    assign _671 = _630 ? _670 : _667;
    assign f_chg_now = f_pins_s ^ _671;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8109 <= _1870;
        else
            _8109 <= _8106;
    end
    assign _8098 = _615 == _2822;
    assign _8100 = _8098 ? _1870 : f_changed;
    assign _8097 = _615 == _1907;
    assign _8101 = _8097 ? f_changed_all : _8100;
    assign _8103 = f_start_ok ? _1870 : _8101;
    assign _601 = _8103;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8106 <= _1870;
        else
            _8106 <= _601;
    end
    assign _8110 = _630 ? _8109 : _8106;
    assign f_changed = _8110;
    assign _673 = f_changed | f_chg_now;
    assign f_changed_all = _673 | _677;
    assign _1292 = f_changed_all & f_chgmask1;
    assign _1294 = _1292 == _1870;
    assign _1295 = ~ _1294;
    assign f_chgmask1 = _1254[23:16];
    assign _1291 = f_chgmask1 == _1870;
    assign _1296 = _1291 | _1295;
    assign _1285 = _1254[7:0];
    assign _1283 = _1254[15:8];
    assign _604 = pins_in;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _651 <= _1870;
        else
            _651 <= _604;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pins_s <= _1870;
        else
            f_pins_s <= _651;
    end
    assign _1284 = f_pins_s ^ _1283;
    assign _1286 = _1284 & _1285;
    assign _1288 = _1286 == _1870;
    assign _1254 = f_rec[287:176];
    assign f_valid1 = _1254[111:111];
    assign _1289 = f_valid1 & _1288;
    assign _1297 = _1289 & _1296;
    assign _1392 = _1297 & _1391;
    assign _1402 = _1392 & _1401;
    assign _1444 = _1402 & _1443;
    assign _1445 = f_in_eval & _1444;
    assign _1449 = _1445 & _1448;
    assign f_fire1 = _1449 & _1281;
    assign _1799 = f_fire1 ? _1907 : _1797;
    assign f_winner = f_fire0 ? _2847 : _1799;
    always @* begin
        case (f_winner)
        0:
            _6288 = _6284;
        1:
            _6288 = _6285;
        2:
            _6288 = _6286;
        default:
            _6288 = _6287;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6289 : _6288;
    assign _8111 = f_a_rst[0:0];
    assign _641 = f_beat == _2782;
    assign f_in_fetch = _615 == _1907;
    assign f_entry_now = f_in_fetch & _641;
    assign f_act_en = f_entry_now | _1789;
    assign _8112 = f_act_en & _8111;
    assign _8128 = _8112 ? _8127 : _8125;
    assign _8130 = f_start_ok ? _1772 : _8128;
    assign _605 = _8130;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8133 <= _1772;
        else
            _8133 <= _605;
    end
    assign _8137 = _630 ? _8136 : _8133;
    assign f_clk0 = _8137;
    assign _3659 = _718[33:32];
    always @* begin
        case (_3659)
        0:
            _3660 = f_clk0;
        1:
            _3660 = _597;
        2:
            _3660 = _273;
        default:
            _3660 = _273;
        endcase
    end
    assign _3658 = _718[49:34];
    assign _3661 = _3658 < _3660;
    assign _718 = f_rec[63:0];
    assign _3656 = _718[31:31];
    assign _3654 = ~ _1789;
    assign _3655 = f_in_eval & _3654;
    assign _3657 = _3655 & _3656;
    assign _3662 = _3657 & _3661;
    assign _3664 = _3662 & _3663;
    assign _3672 = _3664 | f_unexp_now;
    assign f_viol_now = _3672 | f_amb_now;
    assign _8143 = f_viol_now ? _8142 : f_beat;
    assign _8146 = _1789 ? _8145 : _8143;
    assign _8139 = _615 == _2822;
    assign _8147 = _8139 ? _8146 : f_beat;
    assign _8138 = _615 == _1907;
    assign _8150 = _8138 ? _8149 : _8147;
    assign _8152 = f_start_ok ? _2793 : _8150;
    assign _607 = _8152;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8155 <= _2793;
        else
            _8155 <= _607;
    end
    assign _8159 = _630 ? _8158 : _8155;
    assign f_beat = _8159;
    assign _8162 = f_beat == _2782;
    assign _8163 = _8162 ? _698 : _610;
    assign _8160 = _615 == _1907;
    assign _8164 = _8160 ? _8163 : _610;
    assign _609 = _8164;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2827 <= _8166;
        else
            _2827 <= _609;
    end
    assign _8168 = _630 ? _8167 : _2827;
    assign _610 = _8168;
    assign f_rec = { _610,
                     _275,
                     _277,
                     _589 };
    assign _646 = f_rec[175:64];
    assign f_valid0 = _646[111:111];
    assign _661 = f_valid0 & _660;
    assign _684 = _661 & _683;
    assign _1019 = _684 & _1018;
    assign _1190 = _1019 & _1189;
    assign _1242 = _1190 & _1241;
    assign _1243 = f_in_eval & _1242;
    assign _1249 = _1243 & _1248;
    assign f_fire0 = _1249 & _1281;
    assign _1451 = f_fire0 | f_fire1;
    assign _1620 = _1451 | f_fire2;
    assign _1789 = _1620 | f_fire3;
    assign _8169 = ~ _1789;
    assign f_in_eval = _615 == _2822;
    assign _8170 = f_in_eval & _8169;
    assign _8171 = _8170 & f_viol_now;
    assign _8178 = _8171 & _8177;
    assign _611 = _8178;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3155 <= _2759;
        else
            _3155 <= _611;
    end
    assign _3156 = _630 & _3155;
    assign _5096 = _3156 & _576;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3149 <= _2759;
        else
            _3149 <= _613;
    end
    assign _3150 = _630 & _3149;
    assign _613 = host_stop;
    assign _3151 = _613 | _3150;
    assign f_stop_me = _3151 | _5096;
    assign _8203 = f_stop_me ? _2847 : _8201;
    assign _8205 = f_start_ok ? _1907 : _8203;
    assign _614 = _8205;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2816 <= _2847;
        else
            _2816 <= _614;
    end
    assign _8209 = _630 ? _8208 : _2816;
    assign _615 = _8209;
    assign _2852 = _615 == _2847;
    assign _2857 = _2852 & _2856;
    assign _617 = host_verify;
    assign _5173 = _617 & _2857;
    assign _5175 = _5173 & _5174;
    assign _8211 = _5175 ? _2802 : f_sweeping;
    assign _8221 = f_sweeping ? _8220 : _8211;
    assign _618 = _8221;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_sweeping <= _2759;
        else
            f_sweeping <= _618;
    end
    assign _8234 = f_sweeping ? _8233 : _8227;
    assign _619 = _8234;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_image_valid <= _2759;
        else
            f_image_valid <= _619;
    end
    assign _621 = host_start;
    assign _2863 = _621 & f_image_valid;
    assign _2880 = _2863 & _2879;
    assign _2883 = _2880 & _2882;
    assign _2888 = _2883 | _2887;
    assign vdd = 1'b1;
    assign _623 = clear;
    assign _625 = clock;
    assign _8235 = ~ _1034;
    assign _8236 = _630 & _8235;
    assign _626 = _8236;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1034 <= _2759;
        else
            _1034 <= _626;
    end
    assign f_slot = _630 & _1034;
    assign _2859 = ~ f_slot;
    assign _2889 = _2859 & _2888;
    assign f_start_ok = _2889 | _2894;
    assign _8269 = f_start_ok ? _1870 : _8267;
    assign _627 = _8269;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8272 <= _1870;
        else
            if (f_slot)
                _8272 <= _627;
    end
    assign _628 = _8272;
    assign _630 = host_dual;
    assign _3483 = { _630,
                     _630 };
    assign _3484 = { _3483,
                     _3483 };
    assign _3485 = { _3484,
                     _3484 };
    assign _632 = host_own;
    assign _3486 = _632 & _3485;
    assign _3487 = _3486 & _628;
    assign f_pout = _3487 | _3489;
    assign _3491 = f_pout[7:7];
    assign _634 = host_pin_src;
    assign _3482 = _634[23:21];
    always @* begin
        case (_3482)
        0:
            _3498 = _3491;
        1:
            _3498 = f_lane0_out;
        2:
            _3498 = _3492;
        3:
            _3498 = _3493;
        4:
            _3498 = _3495;
        5:
            _3498 = f_lane1_out;
        6:
            _3498 = _3496;
        default:
            _3498 = _3497;
        endcase
    end
    assign _636 = host_pin_src_hi;
    assign _3481 = _636[7:7];
    assign _3508 = _3481 ? _3507 : _3498;
    assign _3593 = { _3508,
                     _3520,
                     _3532,
                     _3544,
                     _3556,
                     _3568,
                     _3580,
                     _3592 };
    assign _8274 = _3593 & _8273;
    assign tr_gap = f_tr_gap;
    assign pins_out = _8274;
    assign pins_oe = _5123;
    assign st_running = _5090;
    assign st_in_entry = _5086;
    assign st_cur_loc = _5083;
    assign st_accepting = _5082;
    assign st_taken = _3653;
    assign st_taken_edge = _3689;
    assign st_viol = _3676;
    assign st_viol_kind = _3686;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _3312;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5069;
    assign st_rx_empty = _4855;
    assign st_vlog_data = _4853;
    assign st_vlog_empty = _4086;
    assign st_cov_rdata = _4262;
    assign st_irq = _4092;
    assign st_halted_viol = _79;
    assign st_rx_overflow = _4032;
    assign st_vlog_overflow = _3992;
    assign st_cov_overrun = _3984;
    assign st_host_err = _3968;
    assign st_host_err_cause = _3973;
    assign st_lane_active = _3898;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3893;
    assign st_tx_underrun = _3870;
    assign st_digest = _3680;
    assign st_trip = trip_r;
    assign st_drops = _3480;
    assign st_lane_status = _3295;
    assign st_pkt_busy = _329;
    assign st_pkt_rdata = _3118;
    assign st_pkt_cnt = _3112;
    assign st_cnt = _3111;
    assign st_crc = _3107;
    assign st_spec_locs = _2867;
    assign st_trace_ptr = _3104;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3096;
    assign st_tbl_late = _3059;
    assign st_tbl_drops = _3040;
    assign st_busy = _2858;
    assign st_running_b = _2850;
    assign st_halted_viol_b = _2845;
    assign st_accepting_b = _2844;
    assign st_in_entry_b = _2820;
    assign st_cur_loc_b = _2813;
    assign st_own_err = _2760;
    assign st_own_err_what = _2765;

endmodule
