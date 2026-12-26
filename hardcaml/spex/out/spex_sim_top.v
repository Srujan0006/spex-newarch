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

    wire [3:0] _2758;
    wire [2:0] _2787;
    wire [3:0] _2788;
    wire [2:0] _2785;
    wire [3:0] _2786;
    wire [3:0] _2789;
    wire [2:0] _2782;
    wire [3:0] _2783;
    wire [2:0] _2780;
    wire [3:0] _2781;
    wire [3:0] _2784;
    wire [3:0] _2790;
    wire [2:0] _2776;
    wire [3:0] _2777;
    wire [2:0] _2774;
    wire [3:0] _2775;
    wire [3:0] _2778;
    wire _2770;
    wire [3:0] _2772;
    wire _2767;
    wire [3:0] _2769;
    wire [3:0] _2773;
    wire [3:0] _2779;
    wire [3:0] _2791;
    wire _2763;
    wire [3:0] _2765;
    wire _2760;
    wire [3:0] _2762;
    wire [3:0] _2766;
    wire [3:0] _2792;
    wire [3:0] _2793;
    wire [3:0] _2795;
    wire [3:0] _1;
    reg [3:0] _2759;
    wire _2753;
    wire _2796;
    wire _2755;
    wire _2743;
    wire _2742;
    wire _2744;
    wire _2745;
    wire _2746;
    wire _2738;
    wire _2737;
    wire _2739;
    wire _2740;
    wire _2741;
    wire _2747;
    wire _2748;
    wire _2734;
    wire _2735;
    wire _2736;
    wire _2749;
    wire _2631;
    wire _2630;
    wire _2632;
    wire _2633;
    wire _2634;
    wire _2635;
    wire _2626;
    wire _2627;
    wire _2628;
    wire _2629;
    wire _2636;
    wire _2750;
    wire _2385;
    wire _2384;
    wire _2386;
    wire _2387;
    wire _2388;
    wire _2380;
    wire _2379;
    wire _2381;
    wire _2382;
    wire _2383;
    wire _2389;
    wire _2390;
    wire _2376;
    wire _2377;
    wire _2378;
    wire _2391;
    wire _2273;
    wire _2272;
    wire _2274;
    wire _2275;
    wire _2276;
    wire _2277;
    wire _2268;
    wire _2269;
    wire _2270;
    wire _2271;
    wire _2278;
    wire _2392;
    wire [1:0] _2025;
    wire _2026;
    wire _2024;
    wire _2027;
    wire _2028;
    wire _2022;
    wire _2023;
    wire _2029;
    wire _2000;
    wire _2001;
    wire _2002;
    wire _2003;
    wire _2004;
    wire [2:0] _1997;
    wire _1998;
    wire _1999;
    wire _2005;
    wire _1990;
    wire _1991;
    wire _1992;
    wire _1993;
    wire _1994;
    wire [2:0] _1987;
    wire _1988;
    wire _1989;
    wire _1995;
    wire _1981;
    wire _1982;
    wire _1983;
    wire _1984;
    wire _1985;
    wire _1979;
    wire _1980;
    wire _1986;
    wire _1996;
    wire _2006;
    wire _2030;
    wire _2393;
    wire _1968;
    wire _1969;
    wire _1970;
    wire _1971;
    wire _1972;
    wire _1966;
    wire _1967;
    wire _1973;
    wire _1958;
    wire _1959;
    wire _1960;
    wire _1961;
    wire _1962;
    wire _1956;
    wire _1957;
    wire _1963;
    wire _1949;
    wire _1950;
    wire _1951;
    wire _1952;
    wire _1953;
    wire _1947;
    wire _1948;
    wire _1954;
    wire _1964;
    wire _1974;
    wire _1940;
    wire _1941;
    wire _1942;
    wire _1943;
    wire _1944;
    wire _1934;
    wire _1935;
    wire _1936;
    wire _1937;
    wire _1938;
    wire _1932;
    wire _1933;
    wire _1939;
    wire _1945;
    wire _1975;
    wire [1:0] _1927;
    wire _1928;
    wire _1929;
    wire _1925;
    wire _1926;
    wire _1930;
    wire _1976;
    wire _1900;
    wire _1898;
    wire _1881;
    wire _1899;
    wire _1901;
    wire [7:0] _1865;
    wire [7:0] _1863;
    wire [7:0] _1853;
    wire [7:0] _1864;
    wire _1866;
    wire _1867;
    wire _1789;
    wire _1868;
    wire _1902;
    wire _1977;
    wire _2394;
    wire _2751;
    wire _2756;
    wire _2797;
    wire _2799;
    wire _3;
    reg _2754;
    wire [5:0] _2806;
    wire [1:0] _2800;
    wire [3:0] _2801;
    wire [5:0] _2802;
    wire [5:0] _2807;
    wire [1:0] _2811;
    wire _2813;
    wire _2814;
    wire [127:0] _2834;
    wire [127:0] _2830;
    wire [127:0] _2826;
    wire [127:0] _2822;
    wire [511:0] _2835;
    wire [63:0] _2836;
    wire _2837;
    wire [1:0] _2816;
    wire [1:0] _2815;
    wire _2817;
    wire _2818;
    wire _2838;
    wire _2839;
    wire [1:0] _2841;
    wire [1:0] _2840;
    wire _2842;
    wire _2843;
    wire _2844;
    wire _2852;
    wire [3:0] _3039;
    wire [3:0] _3040;
    wire [3:0] _3035;
    wire _3036;
    wire _3037;
    wire _3038;
    wire [3:0] _3041;
    wire [3:0] _3043;
    wire [3:0] _11;
    reg [3:0] _3034;
    wire _3030;
    wire f_tb_lost;
    wire _3048;
    wire _3044;
    wire _3049;
    wire _3050;
    wire _3055;
    wire _3057;
    wire _13;
    reg _3053;
    wire _3092;
    wire _3093;
    wire _3095;
    wire _15;
    reg _3090;
    wire [7:0] _3105;
    wire [23:0] _3106;
    wire [7:0] _3133;
    wire [7:0] _23;
    reg [7:0] _3112;
    wire [2:0] _3209;
    wire [2:0] _3179;
    wire [2:0] _3180;
    wire [2:0] _3210;
    wire [2:0] _3212;
    wire [2:0] _3214;
    wire [2:0] _26;
    reg [2:0] _3176;
    wire [7:0] _3288;
    wire [2:0] _3281;
    wire [2:0] _3251;
    wire [2:0] _3252;
    wire [2:0] _3282;
    wire [2:0] _3284;
    wire [2:0] _3286;
    wire [2:0] _27;
    reg [2:0] _3248;
    wire [7:0] _3287;
    wire [15:0] _3289;
    wire [7:0] _3329;
    wire [7:0] _3330;
    wire [7:0] _3325;
    wire _3326;
    wire _3327;
    wire _3318;
    wire _3315;
    wire _3316;
    wire _3312;
    wire _3309;
    wire _3310;
    wire _3311;
    wire _3313;
    wire _3317;
    wire _3319;
    wire _3308;
    wire _3320;
    wire _3321;
    wire _3328;
    wire [7:0] _3331;
    wire [7:0] _3333;
    wire [7:0] _29;
    reg [7:0] _3324;
    wire [7:0] _3381;
    wire _3377;
    wire _3378;
    wire _3369;
    wire _3366;
    wire _3367;
    wire _3363;
    wire _3360;
    wire _3361;
    wire _3362;
    wire _3364;
    wire _3368;
    wire _3370;
    wire _3307;
    wire _3358;
    wire _3359;
    wire _3371;
    wire _3372;
    wire _3379;
    wire [7:0] _3382;
    wire [7:0] _3384;
    wire [7:0] _30;
    reg [7:0] _3375;
    wire [7:0] _3411;
    wire _3407;
    wire _3408;
    wire _3401;
    wire _3402;
    wire _3409;
    wire [7:0] _3412;
    wire [7:0] _3414;
    wire [7:0] _31;
    reg [7:0] _3405;
    wire [7:0] _3426;
    wire _3422;
    wire _3423;
    wire _3424;
    wire [7:0] _3427;
    wire [7:0] _3429;
    wire [7:0] _32;
    reg [7:0] _3420;
    wire [7:0] _3470;
    wire _3466;
    wire _3467;
    wire _3461;
    wire _3468;
    wire [7:0] _3471;
    wire _34;
    wire [7:0] _3473;
    wire [7:0] _35;
    reg [7:0] _3464;
    wire [39:0] _3474;
    wire _3634;
    wire _3635;
    wire _3632;
    wire _3636;
    reg [7:0] _3626;
    wire [7:0] _3617;
    wire [7:0] _3618;
    wire [7:0] _3619;
    reg [7:0] _3622;
    wire [7:0] _3604;
    wire [7:0] _37;
    wire [7:0] _3605;
    reg [7:0] _3608;
    wire [7:0] _3623;
    wire [7:0] _3627;
    wire _3629;
    wire _3630;
    wire _3601;
    wire _3602;
    wire _3599;
    wire _3603;
    wire _3595;
    wire [5:0] _3593;
    wire _3594;
    wire _3596;
    wire _3592;
    wire _3597;
    wire [3:0] f_trip_now;
    wire [3:0] _3638;
    wire [3:0] _3640;
    wire [3:0] _38;
    reg [3:0] trip_r;
    wire [31:0] _3673;
    wire [31:0] _3849;
    wire _3847;
    wire [31:0] _3850;
    wire _3839;
    wire [31:0] _3842;
    wire _3831;
    wire [31:0] _3834;
    wire _3823;
    wire [31:0] _3826;
    wire _3815;
    wire [31:0] _3818;
    wire _3807;
    wire [31:0] _3810;
    wire _3799;
    wire [31:0] _3802;
    wire _3791;
    wire [31:0] _3794;
    wire _3783;
    wire [31:0] _3786;
    wire _3775;
    wire [31:0] _3778;
    wire _3767;
    wire [31:0] _3770;
    wire _3759;
    wire [31:0] _3762;
    wire _3751;
    wire [31:0] _3754;
    wire _3743;
    wire [31:0] _3746;
    wire _3735;
    wire [31:0] _3738;
    wire _3727;
    wire [31:0] _3730;
    wire _3719;
    wire [31:0] _3722;
    wire _3711;
    wire [31:0] _3714;
    wire _3703;
    wire [31:0] _3706;
    wire _3695;
    wire [31:0] _3698;
    wire [11:0] _3689;
    wire [7:0] _3687;
    wire [5:0] _3686;
    wire [1:0] _3684;
    wire [1:0] _3685;
    wire [19:0] _3688;
    wire [31:0] _3690;
    wire [31:0] _3691;
    wire [30:0] _3692;
    wire [31:0] _3694;
    wire [31:0] _3699;
    wire [30:0] _3700;
    wire [31:0] _3702;
    wire [31:0] _3707;
    wire [30:0] _3708;
    wire [31:0] _3710;
    wire [31:0] _3715;
    wire [30:0] _3716;
    wire [31:0] _3718;
    wire [31:0] _3723;
    wire [30:0] _3724;
    wire [31:0] _3726;
    wire [31:0] _3731;
    wire [30:0] _3732;
    wire [31:0] _3734;
    wire [31:0] _3739;
    wire [30:0] _3740;
    wire [31:0] _3742;
    wire [31:0] _3747;
    wire [30:0] _3748;
    wire [31:0] _3750;
    wire [31:0] _3755;
    wire [30:0] _3756;
    wire [31:0] _3758;
    wire [31:0] _3763;
    wire [30:0] _3764;
    wire [31:0] _3766;
    wire [31:0] _3771;
    wire [30:0] _3772;
    wire [31:0] _3774;
    wire [31:0] _3779;
    wire [30:0] _3780;
    wire [31:0] _3782;
    wire [31:0] _3787;
    wire [30:0] _3788;
    wire [31:0] _3790;
    wire [31:0] _3795;
    wire [30:0] _3796;
    wire [31:0] _3798;
    wire [31:0] _3803;
    wire [30:0] _3804;
    wire [31:0] _3806;
    wire [31:0] _3811;
    wire [30:0] _3812;
    wire [31:0] _3814;
    wire [31:0] _3819;
    wire [30:0] _3820;
    wire [31:0] _3822;
    wire [31:0] _3827;
    wire [30:0] _3828;
    wire [31:0] _3830;
    wire [31:0] _3835;
    wire [30:0] _3836;
    wire [31:0] _3838;
    wire [31:0] _3843;
    wire [30:0] _3844;
    wire [31:0] _3846;
    wire [31:0] _3851;
    wire _3671;
    wire [31:0] _3852;
    reg _3643;
    wire _3644;
    wire [31:0] _3854;
    wire [31:0] _40;
    reg [31:0] _3674;
    wire _2613;
    wire _2625;
    wire _2255;
    wire _2267;
    wire _3860;
    wire _3859;
    wire _3861;
    wire _3866;
    wire _3868;
    wire _42;
    reg _3864;
    wire _3884;
    wire _3889;
    wire _3891;
    wire _44;
    reg _3887;
    wire [1:0] _3892;
    wire [2:0] _3968;
    wire [2:0] _3970;
    wire [2:0] _49;
    reg [2:0] _3967;
    wire _3963;
    wire [2:0] _3953;
    wire [2:0] _3950;
    wire [2:0] _3954;
    wire [2:0] _3946;
    wire [2:0] _3947;
    wire [2:0] _3955;
    wire _3933;
    wire _3929;
    wire _3930;
    wire _3931;
    wire _3932;
    wire _3934;
    wire _3940;
    wire _3922;
    wire _3923;
    wire _3921;
    wire _3924;
    wire _3925;
    wire _3926;
    wire _3918;
    wire _3919;
    wire [1:0] _52;
    wire _3916;
    wire _3917;
    wire _3920;
    wire _3927;
    wire _3909;
    wire _3913;
    wire _3905;
    wire _3906;
    wire _3901;
    wire _3907;
    wire _3899;
    wire _54;
    wire _3898;
    wire _3900;
    wire _3908;
    wire _3914;
    wire _3896;
    wire _56;
    wire _58;
    wire _3893;
    wire _3894;
    wire _3895;
    wire _3897;
    wire _3915;
    wire _3928;
    wire _3941;
    wire [2:0] _3956;
    wire _3958;
    wire _3959;
    wire _3964;
    wire _3972;
    wire _60;
    wire _3974;
    wire _61;
    reg _3962;
    wire _3982;
    wire _3459;
    wire _3458;
    wire _3460;
    wire _3456;
    wire f_cov_drop;
    wire _3975;
    wire _3980;
    wire _3983;
    wire _63;
    reg _3978;
    wire _3990;
    wire _3417;
    wire _3988;
    wire _3991;
    wire _65;
    reg _3986;
    wire _4030;
    wire _4004;
    wire f_pkt_drop1;
    wire _67;
    wire _4015;
    wire f_pkt_drop0;
    wire _68;
    wire _4022;
    wire _4020;
    wire _3399;
    wire _3392;
    wire _3400;
    wire _3356;
    wire _3352;
    wire _3357;
    wire _4017;
    wire _69;
    wire _4018;
    wire _4019;
    wire _4021;
    wire _4023;
    wire _4028;
    wire _4031;
    wire _70;
    reg _4026;
    wire _4042;
    wire _4032;
    wire _4033;
    wire _4038;
    wire _74;
    wire _4040;
    wire _4043;
    wire _75;
    reg _4036;
    wire _4084;
    wire _4065;
    wire _4053;
    wire _4055;
    wire _4051;
    wire _4057;
    wire _4058;
    wire _4059;
    reg _4046;
    wire _76;
    wire _4047;
    wire _77;
    wire _4049;
    wire _4060;
    wire _4062;
    wire _78;
    reg _4066;
    wire _79;
    wire _4081;
    wire [4:0] _81;
    wire [5:0] _4074;
    wire _4075;
    wire _4076;
    wire _83;
    wire _4077;
    wire [4:0] _4069;
    wire [4:0] _4067;
    wire [4:0] _85;
    wire _4068;
    wire [4:0] _4070;
    wire [5:0] _4071;
    wire _4072;
    wire _4073;
    wire _4078;
    wire _4082;
    wire _4083;
    wire _4085;
    wire _4086;
    wire _4250;
    wire _4248;
    wire _4247;
    wire _4249;
    wire _4251;
    wire _4239;
    wire _4237;
    wire _4235;
    wire _4233;
    wire _4231;
    wire _88;
    wire _4230;
    wire _4232;
    wire _4234;
    wire _4236;
    wire _4238;
    wire f_host_cov_we;
    wire _4241;
    wire _4242;
    wire [23:0] _4088;
    wire [23:0] _4091;
    wire [23:0] _4092;
    wire [23:0] _89;
    reg [23:0] _4089;
    wire [31:0] _4228;
    wire [11:0] _4222;
    wire _4219;
    wire _4220;
    wire [11:0] _4221;
    wire _4223;
    wire [11:0] _4224;
    wire [11:0] _4225;
    wire [11:0] _4134;
    wire [11:0] _4131;
    wire [12:0] _4128;
    wire [9:0] _4125;
    wire [12:0] _4126;
    wire [12:0] _4127;
    wire [2:0] _4097;
    wire [2:0] _4098;
    wire [2:0] _90;
    reg [2:0] _4122;
    wire [12:0] _4123;
    wire [12:0] _4106;
    wire [12:0] _4104;
    wire [12:0] _4103;
    wire [15:0] _4099;
    wire _4102;
    wire [12:0] _4105;
    wire [12:0] _4107;
    wire [12:0] _91;
    reg [12:0] _4118;
    wire _4124;
    wire [12:0] _4129;
    wire [12:0] _4115;
    wire _4130;
    wire [11:0] _4133;
    wire _4110;
    wire [15:0] _4108;
    wire _4109;
    wire _4111;
    wire _92;
    reg _4114;
    wire [11:0] _4135;
    wire [11:0] _93;
    reg [11:0] _4212;
    wire [11:0] _4138;
    wire [15:0] _4136;
    wire _4137;
    wire [11:0] _4140;
    wire [11:0] _94;
    reg [11:0] _4209;
    wire _4213;
    wire _4214;
    wire [11:0] _4215;
    wire [11:0] _4206;
    wire _4216;
    wire [11:0] _4217;
    wire _4205;
    wire [11:0] _4218;
    wire [7:0] _4201;
    wire _95;
    reg f_s2_two;
    wire [1:0] _4197;
    wire [6:0] _4191;
    wire [8:0] _4198;
    wire [7:0] _4189;
    wire [8:0] _4190;
    wire [8:0] _4199;
    wire _4200;
    wire [7:0] _4203;
    wire [31:0] _4226;
    wire [31:0] _97;
    wire [31:0] _4227;
    wire [31:0] _4229;
    reg [31:0] _4243[0:255];
    wire [7:0] _98;
    reg [7:0] _4187;
    wire [7:0] _99;
    reg [7:0] f_s2_addr;
    wire [7:0] _101;
    wire [7:0] _4180;
    wire _4156;
    wire _4152;
    wire _4153;
    wire _3451;
    wire _3454;
    wire _103;
    wire _3448;
    wire [24:0] _4095;
    reg [2:0] _4093;
    wire _4147;
    wire [12:0] _4143;
    reg [1:0] _4100;
    reg [15:0] _4101;
    wire _4142;
    wire [12:0] _4145;
    wire [24:0] _4148;
    wire [24:0] _4149;
    wire [24:0] _104;
    reg [24:0] f_wt_d;
    wire [7:0] _4150;
    wire _3452;
    wire _3453;
    wire [7:0] _4151;
    wire [7:0] _105;
    reg [7:0] f_s1_addr;
    wire [7:0] f_cov_addr;
    wire _3441;
    wire _3436;
    wire _3442;
    wire _3443;
    wire _3444;
    wire _3449;
    wire _3450;
    wire _3455;
    wire _4154;
    wire _106;
    reg f_wt_v;
    wire _3431;
    wire _3430;
    wire f_cov_fire;
    wire _4155;
    wire _4157;
    wire _107;
    reg f_s1_v;
    wire _108;
    reg f_s2_v;
    wire [7:0] _4184;
    wire _110;
    wire [7:0] _4159;
    wire [7:0] _4160;
    wire [7:0] _4162;
    wire [7:0] _111;
    reg [7:0] _3098;
    wire _4164;
    wire _4166;
    wire _4167;
    wire _4169;
    wire _112;
    reg tr_full;
    wire _3085;
    wire _3086;
    wire [23:0] _3078;
    wire [23:0] _4172;
    wire [23:0] _4171;
    wire [23:0] _4173;
    wire [23:0] _4174;
    wire [23:0] _113;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _3079;
    wire [7:0] _115;
    wire [7:0] _3068;
    wire [7:0] _3069;
    wire _3071;
    wire _3072;
    wire _3066;
    wire _3067;
    wire _3073;
    wire _4176;
    wire _4178;
    wire _116;
    reg f_tr_first;
    wire _3074;
    wire _3080;
    wire _3061;
    wire _4179;
    wire _117;
    reg f_tr_on;
    wire _3062;
    wire _3081;
    wire _3087;
    wire _118;
    reg f_tw_v;
    wire [7:0] _4188;
    wire [31:0] _4244;
    reg [31:0] _4252;
    wire [31:0] _119;
    wire _4253;
    wire _4254;
    wire [31:0] _4256;
    wire _4844;
    wire _4845;
    wire [47:0] _4842;
    reg [47:0] _4846;
    wire _4838;
    wire _4839;
    reg [47:0] _4840;
    wire _4832;
    wire _4833;
    reg [47:0] _4834;
    wire [1:0] _4263;
    wire [1:0] _4264;
    wire [1:0] _122;
    reg [1:0] _4261;
    wire _4826;
    wire _4827;
    wire [3:0] _4799;
    wire [27:0] _4272;
    wire [27:0] _4274;
    wire [27:0] _4275;
    wire [3:0] _4268;
    wire _4270;
    wire [27:0] _4276;
    wire [27:0] _123;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _4796;
    wire [3:0] _4793;
    reg [2:0] _4301;
    wire [2:0] _4291;
    wire _4287;
    wire _4288;
    wire _4285;
    wire _4289;
    wire [2:0] _4292;
    wire _4282;
    wire _4283;
    wire _4280;
    wire _4279;
    wire _4281;
    wire _4284;
    wire [2:0] _4294;
    wire _4278;
    wire [2:0] _4295;
    wire [2:0] _124;
    reg [2:0] _4298;
    wire [2:0] _4302;
    wire [2:0] _125;
    wire _4784;
    wire [2:0] _4786;
    reg [2:0] _4326;
    wire [2:0] _4316;
    wire _4312;
    wire _4313;
    wire _4310;
    wire _4314;
    wire [2:0] _4317;
    wire _4307;
    wire _4308;
    wire _4305;
    wire _4304;
    wire _4306;
    wire _4309;
    wire [2:0] _4319;
    wire _4303;
    wire [2:0] _4320;
    wire [2:0] _126;
    reg [2:0] _4323;
    wire [2:0] _4327;
    wire [2:0] _127;
    wire _4781;
    wire [2:0] _4783;
    wire [2:0] _4787;
    reg [2:0] _4351;
    wire [2:0] _4341;
    wire _4337;
    wire _4338;
    wire _4335;
    wire _4339;
    wire [2:0] _4342;
    wire _4332;
    wire _4333;
    wire _4330;
    wire _4329;
    wire _4331;
    wire _4334;
    wire [2:0] _4344;
    wire _4328;
    wire [2:0] _4345;
    wire [2:0] _128;
    reg [2:0] _4348;
    wire [2:0] _4352;
    wire [2:0] _129;
    wire _4777;
    wire [2:0] _4779;
    reg [2:0] _4376;
    wire [2:0] _4366;
    wire _4362;
    wire _4363;
    wire _4360;
    wire _4364;
    wire [2:0] _4367;
    wire _4357;
    wire _4358;
    wire _4355;
    wire _4354;
    wire _4356;
    wire _4359;
    wire [2:0] _4369;
    wire _4353;
    wire [2:0] _4370;
    wire [2:0] _130;
    reg [2:0] _4373;
    wire [2:0] _4377;
    wire [2:0] _131;
    wire _4774;
    wire [2:0] _4776;
    wire [2:0] _4780;
    wire [2:0] _4788;
    reg [2:0] _4401;
    wire [2:0] _4391;
    wire _4387;
    wire _4388;
    wire _4385;
    wire _4389;
    wire [2:0] _4392;
    wire _4382;
    wire _4383;
    wire _4380;
    wire _4379;
    wire _4381;
    wire _4384;
    wire [2:0] _4394;
    wire _4378;
    wire [2:0] _4395;
    wire [2:0] _132;
    reg [2:0] _4398;
    wire [2:0] _4402;
    wire [2:0] _133;
    wire _4769;
    wire [2:0] _4771;
    reg [2:0] _4426;
    wire [2:0] _4416;
    wire _4412;
    wire _4413;
    wire _4410;
    wire _4414;
    wire [2:0] _4417;
    wire _4407;
    wire _4408;
    wire _4405;
    wire _4404;
    wire _4406;
    wire _4409;
    wire [2:0] _4419;
    wire _4403;
    wire [2:0] _4420;
    wire [2:0] _134;
    reg [2:0] _4423;
    wire [2:0] _4427;
    wire [2:0] _135;
    wire _4766;
    wire [2:0] _4768;
    wire [2:0] _4772;
    reg [2:0] _4451;
    wire [2:0] _4441;
    wire _4437;
    wire _4438;
    wire _4435;
    wire _4439;
    wire [2:0] _4442;
    wire _4432;
    wire _4433;
    wire _4430;
    wire _4429;
    wire _4431;
    wire _4434;
    wire [2:0] _4444;
    wire _4428;
    wire [2:0] _4445;
    wire [2:0] _136;
    reg [2:0] _4448;
    wire [2:0] _4452;
    wire [2:0] _137;
    wire _4762;
    wire [2:0] _4764;
    reg [2:0] _4476;
    wire [2:0] _4466;
    wire _4462;
    wire _4463;
    wire _4460;
    wire _4464;
    wire [2:0] _4467;
    wire _4457;
    wire _4458;
    wire _4455;
    wire _4454;
    wire _4456;
    wire _4459;
    wire [2:0] _4469;
    wire _4453;
    wire [2:0] _4470;
    wire [2:0] _138;
    reg [2:0] _4473;
    wire [2:0] _4477;
    wire [2:0] _139;
    wire _4759;
    wire [2:0] _4761;
    wire [2:0] _4765;
    wire [2:0] _4773;
    wire [2:0] _4789;
    wire _4754;
    wire _4753;
    wire _4755;
    wire _4751;
    wire _4750;
    wire _4752;
    wire _4756;
    wire _4747;
    wire _4746;
    wire _4748;
    wire _4744;
    wire _4743;
    wire _4745;
    wire _4749;
    wire _4757;
    wire [2:0] _4790;
    reg [2:0] _4502;
    wire [2:0] _4492;
    wire _4488;
    wire _4489;
    wire _4486;
    wire _4490;
    wire [2:0] _4493;
    wire _4483;
    wire _4484;
    wire _4482;
    wire _4485;
    wire [2:0] _4495;
    wire _4479;
    wire [2:0] _4481;
    wire _4478;
    wire [2:0] _4496;
    wire [2:0] _140;
    reg [2:0] _4499;
    wire [2:0] _4503;
    wire [2:0] _141;
    wire _4732;
    wire _4731;
    wire _4733;
    wire [2:0] _4735;
    reg [2:0] _4528;
    wire [2:0] _4518;
    wire _4514;
    wire _4515;
    wire _4512;
    wire _4516;
    wire [2:0] _4519;
    wire _4509;
    wire _4510;
    wire _4508;
    wire _4511;
    wire [2:0] _4521;
    wire _4505;
    wire [2:0] _4507;
    wire _4504;
    wire [2:0] _4522;
    wire [2:0] _142;
    reg [2:0] _4525;
    wire [2:0] _4529;
    wire [2:0] _143;
    wire _4727;
    wire _4726;
    wire _4728;
    wire [2:0] _4730;
    wire _4736;
    wire [2:0] _4737;
    reg [2:0] _4554;
    wire [2:0] _4544;
    wire _4540;
    wire _4541;
    wire _4538;
    wire _4542;
    wire [2:0] _4545;
    wire _4535;
    wire _4536;
    wire _4534;
    wire _4537;
    wire [2:0] _4547;
    wire _4531;
    wire [2:0] _4533;
    wire _4530;
    wire [2:0] _4548;
    wire [2:0] _144;
    reg [2:0] _4551;
    wire [2:0] _4555;
    wire [2:0] _145;
    wire _4720;
    wire _4719;
    wire _4721;
    wire [2:0] _4723;
    reg [2:0] _4580;
    wire [2:0] _4570;
    wire _4566;
    wire _4567;
    wire _4564;
    wire _4568;
    wire [2:0] _4571;
    wire _4561;
    wire _4562;
    wire _4560;
    wire _4563;
    wire [2:0] _4573;
    wire _4557;
    wire [2:0] _4559;
    wire _4556;
    wire [2:0] _4574;
    wire [2:0] _146;
    reg [2:0] _4577;
    wire [2:0] _4581;
    wire [2:0] _147;
    wire _4715;
    wire _4714;
    wire _4716;
    wire [2:0] _4718;
    wire _4724;
    wire [2:0] _4725;
    wire _4738;
    wire [2:0] _4739;
    reg [2:0] _4606;
    wire [2:0] _4596;
    wire _4592;
    wire _4593;
    wire _4590;
    wire _4594;
    wire [2:0] _4597;
    wire _4587;
    wire _4588;
    wire _4586;
    wire _4589;
    wire [2:0] _4599;
    wire _4583;
    wire [2:0] _4585;
    wire _4582;
    wire [2:0] _4600;
    wire [2:0] _148;
    reg [2:0] _4603;
    wire [2:0] _4607;
    wire [2:0] _149;
    wire _4706;
    wire _4705;
    wire _4707;
    wire [2:0] _4709;
    reg [2:0] _4632;
    wire [2:0] _4622;
    wire _4618;
    wire _4619;
    wire _4616;
    wire _4620;
    wire [2:0] _4623;
    wire _4613;
    wire _4614;
    wire _4612;
    wire _4615;
    wire [2:0] _4625;
    wire _4609;
    wire [2:0] _4611;
    wire _4608;
    wire [2:0] _4626;
    wire [2:0] _150;
    reg [2:0] _4629;
    wire [2:0] _4633;
    wire [2:0] _151;
    wire _4701;
    wire _4700;
    wire _4702;
    wire [2:0] _4704;
    wire _4710;
    wire [2:0] _4711;
    reg [2:0] _4658;
    wire [2:0] _4648;
    wire _4644;
    wire _4645;
    wire _4642;
    wire _4646;
    wire [2:0] _4649;
    wire _4639;
    wire _4640;
    wire _4638;
    wire _4641;
    wire [2:0] _4651;
    wire _4635;
    wire [2:0] _4637;
    wire _4634;
    wire [2:0] _4652;
    wire [2:0] _152;
    reg [2:0] _4655;
    wire [2:0] _4659;
    wire [2:0] _153;
    wire _4694;
    wire _4693;
    wire _4695;
    wire [2:0] _4697;
    reg [2:0] _4684;
    wire [2:0] _4674;
    wire _4670;
    wire _4671;
    wire _4668;
    wire _4672;
    wire [2:0] _4675;
    wire _4665;
    wire _4666;
    wire _4664;
    wire _4667;
    wire [2:0] _4677;
    wire _4661;
    wire [2:0] _4663;
    wire _4660;
    wire [2:0] _4678;
    wire [2:0] _154;
    reg [2:0] _4681;
    wire [2:0] _4685;
    wire [2:0] _155;
    wire _4689;
    wire _4688;
    wire _4690;
    wire [2:0] _4692;
    wire _4698;
    wire [2:0] _4699;
    wire _4712;
    wire [2:0] _4713;
    wire _4740;
    wire [2:0] _4741;
    wire [2:0] _4742;
    wire [2:0] _4791;
    wire [3:0] _4792;
    wire [3:0] _4794;
    wire [3:0] _4686;
    wire _4795;
    wire [27:0] _4798;
    wire [31:0] _4800;
    wire [47:0] _4801;
    reg [47:0] _4804;
    wire [47:0] _156;
    reg [47:0] _4828;
    wire [1:0] _4821;
    wire [2:0] _4811;
    wire [2:0] _4809;
    wire [2:0] _4812;
    wire _3416;
    wire _4257;
    wire _4258;
    wire _4807;
    wire [2:0] _4813;
    reg [2:0] _4816;
    wire [2:0] _157;
    wire _4080;
    wire _4805;
    wire _159;
    wire _4806;
    wire [1:0] _4822;
    wire [1:0] _160;
    reg [1:0] _4819;
    reg [47:0] _4847;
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
    wire [4:0] _4885;
    wire _4886;
    wire _4887;
    reg [7:0] _4888;
    wire _4880;
    wire _4881;
    reg [7:0] _4882;
    wire [4:0] _4860;
    wire [4:0] _4861;
    wire [4:0] _4855;
    wire [4:0] _4856;
    wire [4:0] _4862;
    reg [4:0] _4865;
    wire [4:0] _163;
    wire _4874;
    wire _4875;
    reg [7:0] _4876;
    wire [4:0] _4869;
    wire [4:0] _4870;
    wire [4:0] _164;
    reg [4:0] _4859;
    reg [7:0] _5063;
    wire [31:0] _5064;
    wire [31:0] _5065;
    wire [31:0] _168;
    reg [31:0] ts_reg;
    wire [1:0] _3675;
    wire [1:0] _3677;
    reg [1:0] _3680;
    reg _3670;
    reg [1:0] _3683;
    reg _3647;
    wire [127:0] _5072;
    wire [127:0] _5071;
    wire [127:0] _5070;
    wire [127:0] _5069;
    wire [511:0] _5073;
    wire [63:0] _5074;
    wire _5075;
    wire [1:0] _5066;
    wire _5068;
    wire _5076;
    wire [5:0] _5077;
    wire [1:0] _5078;
    wire _5080;
    wire [1:0] _5081;
    wire _5083;
    wire _5084;
    wire [7:0] _5115;
    wire [7:0] _5116;
    wire [7:0] _3614;
    wire [7:0] _3615;
    wire [7:0] _5101;
    wire [7:0] _5099;
    wire [7:0] _5098;
    wire [7:0] _5097;
    wire [7:0] _5096;
    reg [7:0] _5100;
    wire [7:0] _5102;
    wire [7:0] _5103;
    wire [7:0] _5094;
    wire [7:0] _5095;
    wire [7:0] _5104;
    wire [7:0] _5106;
    wire _5087;
    reg [7:0] _5088;
    wire [7:0] _178;
    wire [7:0] _5089;
    wire [7:0] _179;
    wire [7:0] _5107;
    wire [7:0] _5109;
    wire [7:0] _5111;
    wire [7:0] _180;
    reg [7:0] _5114;
    wire [7:0] _181;
    wire [1:0] _3609;
    wire [3:0] _3610;
    wire [7:0] _3611;
    wire [7:0] _3612;
    wire [7:0] _3613;
    wire [7:0] f_poe;
    wire [7:0] _5117;
    wire [7:0] _184;
    wire [7:0] _8262;
    reg _3585;
    wire _3583;
    wire _3582;
    wire _3580;
    wire _3581;
    wire _3579;
    wire _3578;
    wire _3577;
    wire [2:0] _3576;
    reg _3584;
    wire _3575;
    wire _3586;
    reg _3573;
    wire _3571;
    wire _3570;
    wire _3568;
    wire _3569;
    wire _3567;
    wire _3566;
    wire _3565;
    wire [2:0] _3564;
    reg _3572;
    wire _3563;
    wire _3574;
    reg _3561;
    wire _3559;
    wire _3558;
    wire _3556;
    wire _3557;
    wire _3555;
    wire _3554;
    wire _3553;
    wire [2:0] _3552;
    reg _3560;
    wire _3551;
    wire _3562;
    reg _3549;
    wire _3547;
    wire _3546;
    wire _3544;
    wire _3545;
    wire _3543;
    wire _3542;
    wire _3541;
    wire [2:0] _3540;
    reg _3548;
    wire _3539;
    wire _3550;
    reg _3537;
    wire _3535;
    wire _3534;
    wire _3532;
    wire _3533;
    wire _3531;
    wire _3530;
    wire _3529;
    wire [2:0] _3528;
    reg _3536;
    wire _3527;
    wire _3538;
    reg _3525;
    wire _3523;
    wire _3522;
    wire _3520;
    wire _3521;
    wire _3519;
    wire _3518;
    wire _3517;
    wire [2:0] _3516;
    reg _3524;
    wire _3515;
    wire _3526;
    reg _3513;
    wire _3511;
    wire _3510;
    wire _3508;
    wire _3509;
    wire _3507;
    wire _3506;
    wire _3505;
    wire [2:0] _3504;
    reg _3512;
    wire _3503;
    wire _3514;
    wire _5136;
    wire _186;
    wire _5134;
    wire _5135;
    wire _5137;
    wire _5139;
    wire _187;
    reg _3499;
    wire _189;
    wire f_lane1_ck;
    wire _5158;
    wire _191;
    wire _5156;
    wire _5157;
    wire _5159;
    wire _5161;
    wire _192;
    reg _3495;
    wire _194;
    wire f_lane0_ck;
    reg _3501;
    wire _3491;
    wire _3490;
    wire _3488;
    wire _3489;
    wire _3487;
    wire _3486;
    wire [7:0] _3482;
    wire [7:0] _3483;
    wire [3:0] _8250;
    wire [7:0] _8252;
    wire [5:0] _8246;
    wire [7:0] _8248;
    wire [6:0] _8242;
    wire [7:0] _8244;
    wire _8241;
    wire [7:0] _8245;
    wire _8240;
    wire [7:0] _8249;
    wire _8239;
    wire [7:0] _8253;
    wire [7:0] _8254;
    wire [3:0] _1848;
    wire [7:0] _1850;
    wire [5:0] _1844;
    wire [7:0] _1846;
    wire [6:0] _1840;
    wire [7:0] _1842;
    wire [7:0] _1837;
    wire [7:0] _1836;
    reg [7:0] _1839;
    wire _1819;
    wire [7:0] _1843;
    wire _1818;
    wire [7:0] _1847;
    wire _1817;
    wire [7:0] _1851;
    wire _1804;
    wire f_a_tx_en;
    wire [7:0] _1852;
    wire [7:0] _5105;
    wire [7:0] _8237;
    wire [7:0] _8233;
    wire [7:0] _8231;
    wire [7:0] _8230;
    wire [7:0] _8229;
    wire [7:0] _8228;
    reg [7:0] _8232;
    wire [7:0] _8234;
    wire [7:0] _8235;
    wire [1:0] _1857;
    wire [3:0] _1858;
    wire [7:0] _1859;
    wire [7:0] _1860;
    wire [1:0] _1854;
    wire [3:0] _1855;
    wire [7:0] _1856;
    wire [7:0] _1861;
    wire [7:0] _1862;
    wire [7:0] _1802;
    wire [7:0] _1800;
    wire [7:0] _1799;
    wire [7:0] _1798;
    wire [7:0] _1797;
    reg [7:0] _1801;
    wire [7:0] _1803;
    wire [7:0] f_a_mask;
    wire [7:0] _8226;
    wire [7:0] _8227;
    wire [7:0] _8236;
    wire [7:0] _8238;
    wire [7:0] _8255;
    wire _5164;
    reg [7:0] _5165;
    wire [7:0] _195;
    wire [7:0] _5166;
    wire [7:0] _196;
    wire _1787;
    wire f_drive;
    wire _5092;
    wire [7:0] _8256;
    wire _2884;
    reg _2887;
    wire _2888;
    wire _2878;
    reg _2881;
    wire _198;
    wire _200;
    wire _2875;
    wire _2876;
    wire [6:0] _2869;
    wire _2870;
    wire [6:0] _2867;
    wire _2868;
    wire _2871;
    wire _2866;
    wire _2872;
    wire [6:0] _2863;
    wire _2864;
    wire [6:0] _2858;
    wire _2862;
    wire _2865;
    wire _2873;
    wire [31:0] _202;
    wire [31:0] _8217;
    wire [31:0] _5281;
    wire [30:0] _5279;
    wire [31:0] _5280;
    wire [31:0] _5282;
    wire [30:0] _5276;
    wire [31:0] _5277;
    wire [30:0] _5269;
    wire [31:0] _5270;
    wire [31:0] _5272;
    wire [30:0] _5266;
    wire [31:0] _5267;
    wire [30:0] _5259;
    wire [31:0] _5260;
    wire [31:0] _5262;
    wire [30:0] _5256;
    wire [31:0] _5257;
    wire [30:0] _5249;
    wire [31:0] _5250;
    wire [31:0] _5252;
    wire [30:0] _5246;
    wire [31:0] _5247;
    wire [30:0] _5239;
    wire [31:0] _5240;
    wire [31:0] _5242;
    wire [30:0] _5236;
    wire [31:0] _5237;
    wire [30:0] _5229;
    wire [31:0] _5230;
    wire [31:0] _5232;
    wire [30:0] _5226;
    wire [31:0] _5227;
    wire [30:0] _5219;
    wire [31:0] _5220;
    wire [31:0] _5222;
    wire [30:0] _5216;
    wire [31:0] _5217;
    wire [30:0] _5209;
    wire [31:0] _5210;
    wire [31:0] _5212;
    wire [30:0] _5206;
    wire [31:0] _5207;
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
    wire [7:0] _5190;
    wire [7:0] _5189;
    wire [7:0] _5188;
    wire [7:0] _5187;
    wire [7:0] _5186;
    wire [7:0] _5185;
    wire [3:0] _5182;
    wire [3:0] _5184;
    reg [7:0] _5201;
    wire [31:0] _5202;
    wire _5179;
    wire _5180;
    wire [31:0] _5284;
    wire [31:0] _5174;
    wire [31:0] _5285;
    wire [31:0] _203;
    reg [31:0] _5172;
    wire [31:0] _5203;
    wire _5204;
    wire [31:0] _5213;
    wire _5214;
    wire [31:0] _5223;
    wire _5224;
    wire [31:0] _5233;
    wire _5234;
    wire [31:0] _5243;
    wire _5244;
    wire [31:0] _5253;
    wire _5254;
    wire [31:0] _5263;
    wire _5264;
    wire [31:0] _5273;
    wire _5274;
    wire [31:0] _5283;
    wire [31:0] _8218;
    wire f_sw_match;
    wire _8220;
    wire _8222;
    wire _8211;
    wire _8212;
    wire _8214;
    wire _8216;
    wire f_sw_last;
    wire _8207;
    wire _205;
    wire _8201;
    wire _8202;
    wire _8203;
    wire _8204;
    wire _8209;
    wire _5168;
    wire _2849;
    wire _2847;
    wire _2850;
    reg [1:0] _8197;
    wire [1:0] _8189;
    wire [1:0] _8185;
    wire _8176;
    wire [1:0] _8178;
    wire _8175;
    wire [1:0] _8180;
    wire _8174;
    wire [1:0] _8182;
    wire [1:0] _8183;
    wire [1:0] _8186;
    wire _8171;
    wire [1:0] _8173;
    wire _8169;
    wire [1:0] _8187;
    wire _8168;
    wire [1:0] _8190;
    wire _8164;
    wire _8162;
    wire _8165;
    wire _8166;
    wire [7:0] _1779;
    wire _1781;
    wire _1772;
    wire [15:0] _1767;
    wire _1768;
    wire _1769;
    wire _1766;
    wire _1770;
    wire _1773;
    wire _1765;
    wire _1774;
    wire _1762;
    wire _1758;
    wire _1759;
    wire _1756;
    wire _1760;
    wire _1763;
    wire _1754;
    wire [15:0] _1749;
    wire _1750;
    wire _1740;
    wire _1751;
    wire _1738;
    wire _1752;
    wire _1755;
    wire [1:0] _1737;
    reg _1775;
    wire _1736;
    wire _1776;
    wire _1729;
    wire _1728;
    wire _1730;
    wire _1731;
    wire _1732;
    wire [3:0] _1726;
    reg _1733;
    wire _1734;
    wire [15:0] _1721;
    wire _1723;
    wire [16:0] _1715;
    reg [16:0] _1716;
    wire [15:0] _1707;
    wire [15:0] _1706;
    wire _1704;
    wire _1705;
    wire [15:0] _1708;
    wire [16:0] _1709;
    wire [16:0] _1710;
    reg [16:0] _1713;
    wire [16:0] _1717;
    wire _1718;
    wire _1719;
    wire [15:0] _1699;
    wire _1701;
    reg [16:0] _1695;
    wire [13:0] _1643;
    wire [16:0] _1688;
    wire [15:0] _1640;
    wire [15:0] _1639;
    wire _1637;
    wire _1638;
    wire [15:0] _1641;
    wire [16:0] _1642;
    wire [16:0] _1689;
    reg [16:0] _1692;
    wire [16:0] _1696;
    wire [16:0] _1635;
    wire _1697;
    wire _1698;
    wire _1702;
    wire _1720;
    wire [1:0] _1631;
    reg [15:0] _1632;
    wire _1634;
    wire _1724;
    wire [7:0] _1625;
    wire _1627;
    wire _1628;
    wire _1624;
    wire _1629;
    wire [7:0] _1618;
    wire [7:0] _1616;
    wire [7:0] _1617;
    wire [7:0] _1619;
    wire _1621;
    wire _1622;
    wire _1630;
    wire _1725;
    wire _1735;
    wire _1777;
    wire _1778;
    wire _1782;
    wire f_fire3;
    wire [7:0] _1241;
    wire _1243;
    wire _1232;
    wire _1228;
    wire _1229;
    wire _1226;
    wire _1230;
    wire _1233;
    wire _1225;
    wire _1234;
    wire _1214;
    wire _1210;
    wire _1211;
    wire _1208;
    wire _1212;
    wire _1215;
    wire _1206;
    wire [15:0] _1201;
    wire _1202;
    wire _1192;
    wire _1203;
    wire _1190;
    wire _1204;
    wire _1207;
    wire [1:0] _1189;
    reg _1235;
    wire _1188;
    wire _1236;
    wire _1023;
    wire _1022;
    wire _1024;
    wire _1025;
    wire _1026;
    wire [3:0] _1020;
    reg _1183;
    wire _1184;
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
    wire [127:0] _8155;
    reg [127:0] _8156;
    reg [2:0] _8147;
    wire [2:0] _8138;
    wire [2:0] _8134;
    wire _8129;
    wire [2:0] _8131;
    wire [7:0] _3661;
    wire _3663;
    wire _3664;
    wire _3659;
    wire _3660;
    wire f_unexp_now;
    reg _5300;
    wire _5289;
    wire _5290;
    wire _5292;
    wire _5293;
    wire _5288;
    wire _5286;
    wire _5294;
    wire _206;
    reg _5297;
    wire _5301;
    wire _207;
    wire _3657;
    reg [15:0] _8125;
    wire [15:0] _8116;
    wire _8112;
    wire [14:0] _8111;
    wire [15:0] _8113;
    wire [15:0] _8108;
    wire [15:0] _8109;
    wire _8105;
    wire _8106;
    wire _8107;
    wire [15:0] _8110;
    wire _8102;
    wire _8103;
    wire [15:0] _8114;
    wire [2:0] _6278;
    wire [2:0] _6276;
    wire [2:0] _6275;
    wire [2:0] _6274;
    wire [2:0] _6273;
    wire [7:0] _1610;
    wire _1612;
    wire _1603;
    wire _1599;
    wire _1600;
    wire _1597;
    wire _1601;
    wire _1604;
    wire _1596;
    wire _1605;
    wire _1593;
    wire _1589;
    wire _1590;
    wire _1587;
    wire _1591;
    wire _1594;
    wire _1585;
    wire [15:0] _1580;
    wire _1581;
    wire _1571;
    wire _1582;
    wire _1569;
    wire _1583;
    wire _1586;
    wire [1:0] _1568;
    reg _1606;
    wire _1567;
    wire _1607;
    wire _1560;
    wire _1559;
    wire _1561;
    wire _1562;
    wire _1563;
    wire [3:0] _1557;
    reg _1564;
    wire _1565;
    wire [15:0] _1552;
    wire _1554;
    reg [16:0] _1547;
    wire [15:0] _1538;
    wire [15:0] _1537;
    wire _1535;
    wire _1536;
    wire [15:0] _1539;
    wire [16:0] _1540;
    wire [16:0] _1541;
    reg [16:0] _1544;
    wire [16:0] _1548;
    wire _1549;
    wire _1550;
    wire [15:0] _1530;
    wire _1532;
    reg [16:0] _1526;
    wire [16:0] _1519;
    wire [15:0] _1471;
    wire [15:0] _1470;
    wire _1468;
    wire _1469;
    wire [15:0] _1472;
    wire [16:0] _1473;
    wire [16:0] _1520;
    reg [16:0] _1523;
    wire [16:0] _1527;
    wire [16:0] _1466;
    wire _1528;
    wire _1529;
    wire _1533;
    wire _1551;
    wire [1:0] _1462;
    reg [15:0] _1463;
    wire _1465;
    wire _1555;
    wire [7:0] _1456;
    wire _1458;
    wire _1459;
    wire _1455;
    wire _1460;
    wire [7:0] _1449;
    wire [7:0] _1447;
    wire [7:0] _1448;
    wire [7:0] _1450;
    wire _1452;
    wire _1453;
    wire _1461;
    wire _1556;
    wire _1566;
    wire _1608;
    wire _1609;
    wire _1613;
    wire f_fire2;
    wire [1:0] _1792;
    wire _1275;
    wire f_valid3;
    wire [7:0] _1265;
    wire f_valid2;
    wire [7:0] _1259;
    wire [7:0] _1253;
    wire [7:0] _1247;
    wire [7:0] _1248;
    wire [7:0] _1254;
    wire [7:0] _1260;
    wire [7:0] f_relevant;
    wire [7:0] _1267;
    wire _1269;
    wire _1270;
    wire f_amb_now;
    wire _1272;
    wire _1276;
    wire [7:0] _1239;
    reg [7:0] _5316;
    wire [7:0] _5306;
    wire [7:0] _5307;
    wire _5303;
    wire [7:0] _5305;
    wire _5302;
    wire [7:0] _5308;
    wire [7:0] _5310;
    wire [7:0] _208;
    reg [7:0] _5313;
    wire [7:0] _5317;
    wire [7:0] _209;
    wire [7:0] f_multi_eff;
    wire [7:0] _1441;
    wire _1443;
    wire _1434;
    wire _1430;
    wire _1431;
    wire _1428;
    wire _1432;
    wire _1435;
    wire [3:0] _1221;
    wire [3:0] _1220;
    wire [3:0] _1222;
    wire [15:0] _1216;
    wire _5322;
    wire _5321;
    wire _5323;
    wire _5320;
    wire _5324;
    wire _5319;
    wire _5325;
    wire [14:0] _5318;
    wire [15:0] _5326;
    wire [15:0] _210;
    reg [15:0] _1218;
    wire [3:0] _1219;
    wire [3:0] _1223;
    wire _1427;
    wire _1436;
    wire _1424;
    wire _1420;
    wire _1421;
    wire _1418;
    wire _1422;
    wire _1425;
    wire _1416;
    wire [15:0] _1411;
    wire _1412;
    wire _1402;
    wire _1413;
    wire _1400;
    wire _1414;
    wire _1417;
    wire [1:0] _1399;
    reg _1437;
    reg [1:0] _5329;
    wire [1:0] _211;
    wire _5334;
    wire [1:0] _213;
    wire [1:0] _215;
    wire [1:0] _5330;
    wire [1:0] _5331;
    wire [1:0] _216;
    reg [1:0] _5335;
    wire [1:0] _217;
    wire [1:0] _5336;
    wire [1:0] _218;
    wire _1187;
    wire _1398;
    wire _1438;
    wire [7:0] _220;
    wire [7:0] _1178;
    wire [7:0] _1179;
    wire _1181;
    wire _1173;
    wire _1174;
    wire _1175;
    wire _1176;
    wire _5340;
    wire _5338;
    wire _5341;
    wire _5343;
    wire _5345;
    wire _221;
    reg _1172;
    wire _1177;
    wire f_flag15;
    wire [7:0] _5863;
    wire _5864;
    wire [7:0] _5822;
    wire [7:0] _5823;
    wire [15:0] _5824;
    wire [15:0] _5818;
    wire [14:0] _5816;
    wire [15:0] _5817;
    wire [15:0] _5819;
    wire [14:0] _5813;
    wire [15:0] _5814;
    wire [14:0] _5806;
    wire [15:0] _5807;
    wire [15:0] _5809;
    wire [14:0] _5803;
    wire [15:0] _5804;
    wire [14:0] _5796;
    wire [15:0] _5797;
    wire [15:0] _5799;
    wire [14:0] _5793;
    wire [15:0] _5794;
    wire [14:0] _5786;
    wire [15:0] _5787;
    wire [15:0] _5789;
    wire [14:0] _5783;
    wire [15:0] _5784;
    wire [14:0] _5776;
    wire [15:0] _5777;
    wire [15:0] _5779;
    wire [14:0] _5773;
    wire [15:0] _5774;
    wire [14:0] _5766;
    wire [15:0] _5767;
    wire [15:0] _5769;
    wire [14:0] _5763;
    wire [15:0] _5764;
    wire [14:0] _5756;
    wire [15:0] _5757;
    wire [15:0] _5759;
    wire [14:0] _5753;
    wire [15:0] _5754;
    wire [14:0] _5746;
    wire [15:0] _5747;
    wire [15:0] _5749;
    wire [14:0] _5743;
    wire [15:0] _5744;
    wire [15:0] _5739;
    wire [15:0] _5740;
    wire _5741;
    wire [15:0] _5750;
    wire _5751;
    wire [15:0] _5760;
    wire _5761;
    wire [15:0] _5770;
    wire _5771;
    wire [15:0] _5780;
    wire _5781;
    wire [15:0] _5790;
    wire _5791;
    wire [15:0] _5800;
    wire _5801;
    wire [15:0] _5810;
    wire _5811;
    wire [15:0] _5820;
    wire [7:0] _5734;
    wire [6:0] _5731;
    wire [7:0] _5733;
    wire [7:0] _5735;
    wire [6:0] _5728;
    wire [7:0] _5730;
    wire [6:0] _5721;
    wire [7:0] _5723;
    wire [7:0] _5725;
    wire [6:0] _5718;
    wire [7:0] _5720;
    wire [6:0] _5711;
    wire [7:0] _5713;
    wire [7:0] _5715;
    wire [6:0] _5708;
    wire [7:0] _5710;
    wire [6:0] _5701;
    wire [7:0] _5703;
    wire [7:0] _5705;
    wire [6:0] _5698;
    wire [7:0] _5700;
    wire [6:0] _5691;
    wire [7:0] _5693;
    wire [7:0] _5695;
    wire [6:0] _5688;
    wire [7:0] _5690;
    wire [6:0] _5681;
    wire [7:0] _5683;
    wire [7:0] _5685;
    wire [6:0] _5678;
    wire [7:0] _5680;
    wire [6:0] _5671;
    wire [7:0] _5673;
    wire [7:0] _5675;
    wire [6:0] _5668;
    wire [7:0] _5670;
    wire [6:0] _5661;
    wire [7:0] _5663;
    wire [7:0] _5665;
    wire [6:0] _5658;
    wire [7:0] _5660;
    reg [7:0] _5654;
    wire _5373;
    wire [7:0] _5655;
    wire [7:0] _5372;
    wire [7:0] _5656;
    wire _5657;
    wire [7:0] _5666;
    wire _5667;
    wire [7:0] _5676;
    wire _5677;
    wire [7:0] _5686;
    wire _5687;
    wire [7:0] _5696;
    wire _5697;
    wire [7:0] _5706;
    wire _5707;
    wire [7:0] _5716;
    wire _5717;
    wire [7:0] _5726;
    wire _5727;
    wire [7:0] _5736;
    wire [15:0] _5737;
    wire _5366;
    wire [15:0] _5369;
    wire _5828;
    wire [15:0] _5830;
    wire [15:0] _5826;
    wire [15:0] _5831;
    wire [15:0] _222;
    reg [15:0] _3101;
    wire _5854;
    wire _5850;
    wire _5848;
    wire _5846;
    wire _5849;
    wire _5851;
    reg _5843;
    wire _5840;
    wire _5844;
    wire _5836;
    reg _5839;
    wire _5845;
    wire _5852;
    wire _5856;
    wire _5858;
    wire _223;
    reg _5364;
    wire [15:0] _5370;
    reg [15:0] _5825;
    wire _5862;
    wire _5860;
    wire _5865;
    wire _5356;
    wire _5357;
    reg _5360;
    wire _5352;
    reg _5355;
    wire _5351;
    wire _5361;
    wire _5866;
    wire [1:0] _5347;
    wire _5349;
    wire _1164;
    wire _1165;
    wire _1166;
    wire _1167;
    wire _5346;
    wire _5350;
    wire _5868;
    wire _224;
    reg _1163;
    wire _1168;
    wire _1156;
    wire _1157;
    wire _1158;
    wire _1159;
    wire _5882;
    wire _5883;
    wire _5884;
    wire _5885;
    wire _5887;
    wire _5889;
    wire _225;
    reg _1155;
    wire _1160;
    wire [2:0] _227;
    wire [1:0] _1149;
    wire _1151;
    wire _1152;
    wire _1169;
    reg [7:0] _5898;
    wire [7:0] _5890;
    wire [7:0] _5892;
    wire [7:0] _228;
    reg [7:0] _5895;
    wire [7:0] _5899;
    wire [7:0] f_prev_rx;
    wire [7:0] _1143;
    wire [7:0] _1144;
    wire [7:0] _1145;
    wire _1147;
    wire _1138;
    wire _1139;
    wire _1140;
    wire _1141;
    wire [31:0] _5944;
    wire _5945;
    wire [15:0] _5939;
    wire [15:0] _5940;
    wire [15:0] _5941;
    wire _5943;
    wire _5946;
    wire _5914;
    wire _5915;
    wire _5917;
    wire _5918;
    wire _5919;
    wire _5920;
    wire _5922;
    wire _230;
    reg g_crc_bad;
    wire _5916;
    wire _5933;
    wire [5:0] _5931;
    wire _5932;
    wire _5934;
    wire _5935;
    wire _5936;
    wire _5937;
    wire _5938;
    wire _5926;
    wire _5924;
    wire _5923;
    wire _5925;
    wire _5927;
    wire _231;
    reg g_resid_chk;
    wire _5947;
    wire _5949;
    wire _5951;
    wire _232;
    reg _1137;
    wire _1142;
    wire f_flag13;
    wire _1130;
    wire _1131;
    wire _1132;
    wire _1133;
    wire _1134;
    wire _1120;
    wire _1121;
    wire _1122;
    wire _1123;
    wire _5955;
    wire _5953;
    wire _5956;
    wire _5958;
    wire _5960;
    wire _233;
    reg _1119;
    wire _1124;
    wire _1112;
    wire _1113;
    wire _1114;
    wire _1115;
    wire _5974;
    wire _5975;
    wire _5976;
    wire _5977;
    wire _5979;
    wire _5981;
    wire _234;
    reg _1111;
    wire _1116;
    wire _1104;
    wire _1105;
    wire _1106;
    wire _1107;
    wire _6027;
    wire [15:0] _6021;
    wire [15:0] _6022;
    wire [15:0] _6023;
    wire _6025;
    wire _6028;
    wire _5996;
    wire _5997;
    wire _5999;
    wire _6000;
    wire _6001;
    wire _6002;
    wire _6004;
    wire _235;
    reg g_crc_bad_0;
    wire _5998;
    wire _6015;
    wire _6014;
    wire _6016;
    wire _6017;
    wire _6018;
    wire _6019;
    wire _6020;
    wire _6008;
    wire _6006;
    wire _6005;
    wire _6007;
    wire _6009;
    wire _236;
    reg g_resid_chk_0;
    wire _6029;
    wire _6031;
    wire _6033;
    wire _237;
    reg _1103;
    wire _1108;
    wire _1096;
    wire _1097;
    wire _1098;
    wire _1099;
    wire _1100;
    wire [7:0] _239;
    wire [7:0] _1086;
    wire [7:0] _1087;
    wire [7:0] _241;
    wire [6:0] _1082;
    wire [7:0] _1083;
    wire _243;
    wire [7:0] _1084;
    wire [7:0] _1085;
    wire [7:0] _1088;
    wire f_match_a;
    wire _1078;
    wire _1076;
    wire _1074;
    wire _1072;
    wire _1070;
    wire _1068;
    wire _1066;
    reg [7:0] _6107;
    wire _6050;
    wire _6048;
    wire _6051;
    wire _6052;
    wire [7:0] _6099;
    wire [7:0] _6101;
    wire [7:0] _244;
    reg [7:0] _6104;
    wire [7:0] _6108;
    wire [7:0] _245;
    wire _1065;
    wire _1067;
    wire _1069;
    wire _1071;
    wire _1073;
    wire _1075;
    wire _1077;
    wire _1079;
    reg _6116;
    wire _6042;
    wire _6040;
    wire _6039;
    wire _6041;
    wire _6043;
    wire _6036;
    wire _6035;
    wire _6037;
    wire _6044;
    wire _6045;
    wire _6046;
    wire _6110;
    wire _246;
    reg _6113;
    wire _6117;
    wire _247;
    wire _1080;
    wire _1063;
    wire _1061;
    wire _1059;
    wire _1057;
    wire _1055;
    wire _1053;
    wire _1051;
    wire _1050;
    wire _1052;
    wire _1054;
    wire _1056;
    wire _1058;
    wire _1060;
    wire _1062;
    wire _1064;
    wire _249;
    wire f_flag6;
    wire [5:0] _6176;
    wire [5:0] _6159;
    wire [5:0] _6157;
    wire [5:0] _6160;
    wire [5:0] _6153;
    wire [5:0] _6154;
    wire _6149;
    wire _6143;
    wire _6144;
    wire _6132;
    wire _6131;
    wire _6133;
    wire _6122;
    wire _6127;
    wire _6134;
    wire _6119;
    wire _6118;
    wire _6120;
    wire _6121;
    wire _6136;
    wire _250;
    reg _6130;
    wire _6145;
    wire _6142;
    wire _6146;
    wire _6139;
    wire _6140;
    wire _5834;
    wire _5832;
    wire _5833;
    wire _5835;
    wire _6123;
    reg _6126;
    wire _6137;
    wire _6138;
    wire _6141;
    wire _6147;
    wire _251;
    wire _6150;
    wire _6148;
    wire _6151;
    wire [5:0] _6162;
    reg [5:0] _6165;
    wire [5:0] f_rx_rc;
    wire _4849;
    wire _4866;
    wire _254;
    wire _4867;
    wire _4852;
    wire _4850;
    wire _6172;
    wire _6168;
    wire _6166;
    wire _6167;
    wire _6169;
    wire _6173;
    wire f_rx_push;
    wire _4851;
    wire _4853;
    wire _6155;
    wire [5:0] _6161;
    wire [5:0] _6174;
    reg [5:0] _6177;
    wire [5:0] f_rx_used;
    wire _1044;
    wire _1049;
    wire _1030;
    reg [7:0] _6232;
    wire [6:0] _6222;
    wire [7:0] _6223;
    wire [3:0] _6218;
    wire [7:0] _6219;
    wire [5:0] _6215;
    wire [7:0] _6216;
    wire [6:0] _6212;
    wire [7:0] _6213;
    wire [1:0] _1833;
    wire _1826;
    wire [1:0] _1834;
    reg [7:0] _6221;
    wire [7:0] _6224;
    wire _6210;
    wire _6209;
    wire _6208;
    wire _6207;
    wire _6206;
    wire _6205;
    wire _6204;
    wire _6203;
    wire [7:0] _6211;
    wire _6183;
    wire _6185;
    wire _6187;
    wire _257;
    reg f_tb_ok;
    wire _5645;
    wire _5646;
    wire [1:0] _5647;
    wire [3:0] _5648;
    wire [7:0] _5649;
    wire _6197;
    wire _6199;
    wire _6201;
    wire _258;
    reg f_tb_infl;
    wire [7:0] _6202;
    wire [7:0] _259;
    reg [7:0] f_tb_q;
    wire [7:0] _5650;
    wire [7:0] _5641;
    wire [7:0] _5651;
    reg [7:0] _6225;
    wire [7:0] _6226;
    wire [7:0] _260;
    reg [7:0] _6229;
    wire [7:0] _6233;
    wire [7:0] f_tx_sr;
    wire _1029;
    reg [7:0] _6250;
    wire [7:0] _263;
    wire [7:0] _6244;
    wire [7:0] _265;
    wire _267;
    wire [7:0] _6245;
    wire [7:0] _6242;
    wire [1:0] _6239;
    wire [1:0] _6237;
    wire [1:0] _6236;
    wire [1:0] _6235;
    wire [1:0] _6234;
    reg [1:0] _6238;
    wire [1:0] _6240;
    reg [7:0] _6246;
    wire [7:0] _6247;
    wire [7:0] _268;
    reg [7:0] _3104;
    wire [7:0] _6251;
    wire [7:0] _269;
    wire _1028;
    reg _6271;
    wire f_tx_head_mark;
    wire [8:0] _6262;
    wire _6263;
    wire _1041;
    wire _1042;
    wire _6259;
    wire _6258;
    wire _6260;
    wire _6264;
    wire _6255;
    wire _6253;
    wire _6256;
    wire _6257;
    wire _6265;
    wire _270;
    reg _6268;
    wire _6272;
    wire f_tx_last;
    wire _1391;
    wire _1390;
    wire _1392;
    wire _1393;
    wire _1394;
    wire [3:0] _1388;
    reg _1395;
    wire _1396;
    wire [15:0] _1383;
    wire _1385;
    reg [16:0] _1378;
    wire [15:0] _1369;
    wire [15:0] _1368;
    wire _1366;
    wire _1367;
    wire [15:0] _1370;
    wire [16:0] _1371;
    wire [16:0] _1372;
    reg [16:0] _1375;
    wire [16:0] _1379;
    wire _1380;
    wire _1381;
    wire [15:0] _1361;
    wire _1363;
    reg [16:0] _1357;
    wire [16:0] _1350;
    wire [15:0] _1302;
    wire [15:0] _1301;
    wire _1299;
    wire _1300;
    wire [15:0] _1303;
    wire [16:0] _1304;
    wire [16:0] _1351;
    reg [16:0] _1354;
    wire [16:0] _1358;
    wire [16:0] _1297;
    wire _1359;
    wire _1360;
    wire _1364;
    wire _1382;
    reg [15:0] _6308;
    wire [15:0] _6299;
    wire _6292;
    wire [15:0] _6293;
    wire [15:0] _6289;
    wire _6285;
    wire _6286;
    wire _6287;
    wire [15:0] _6290;
    wire _6282;
    wire _6283;
    wire [15:0] _6294;
    wire _6280;
    wire _6281;
    wire [15:0] _6300;
    wire [15:0] _6302;
    wire [15:0] _272;
    reg [15:0] _6305;
    wire [15:0] _6309;
    wire [15:0] _273;
    reg [15:0] _8067;
    reg [2:0] _1747;
    wire _1679;
    wire [2:0] _1681;
    wire _1676;
    wire [2:0] _1678;
    wire _1682;
    wire [2:0] _1683;
    wire _1671;
    wire [2:0] _1673;
    wire _1668;
    wire [2:0] _1670;
    wire _1674;
    wire [2:0] _1675;
    wire _1684;
    wire [2:0] _1685;
    wire _1661;
    wire [2:0] _1663;
    wire _1658;
    wire [2:0] _1660;
    wire _1664;
    wire [2:0] _1665;
    wire _1653;
    wire [2:0] _1655;
    wire [7:0] _1648;
    wire [7:0] _1647;
    wire _1645;
    wire _1646;
    wire [7:0] _1649;
    wire _1650;
    wire [2:0] _1652;
    wire _1656;
    wire [2:0] _1657;
    wire _1666;
    wire [2:0] _1667;
    wire _1686;
    wire [2:0] _1687;
    reg [2:0] _1744;
    wire [2:0] f_adjage3;
    reg [2:0] _1578;
    wire _1510;
    wire [2:0] _1512;
    wire _1507;
    wire [2:0] _1509;
    wire _1513;
    wire [2:0] _1514;
    wire _1502;
    wire [2:0] _1504;
    wire _1499;
    wire [2:0] _1501;
    wire _1505;
    wire [2:0] _1506;
    wire _1515;
    wire [2:0] _1516;
    wire _1492;
    wire [2:0] _1494;
    wire _1489;
    wire [2:0] _1491;
    wire _1495;
    wire [2:0] _1496;
    wire _1484;
    wire [2:0] _1486;
    wire [7:0] _1479;
    reg [127:0] _6317;
    wire _6312;
    wire [127:0] _6313;
    wire _6310;
    wire [127:0] _6314;
    wire [127:0] _274;
    reg [127:0] _2825;
    wire [127:0] _6318;
    wire [127:0] _275;
    wire [7:0] _1478;
    wire _1476;
    wire _1477;
    wire [7:0] _1480;
    wire _1481;
    wire [2:0] _1483;
    wire _1487;
    wire [2:0] _1488;
    wire _1497;
    wire [2:0] _1498;
    wire _1517;
    wire [2:0] _1518;
    reg [2:0] _1575;
    wire [2:0] f_adjage2;
    reg [2:0] _1409;
    wire _1341;
    wire [2:0] _1343;
    wire _1338;
    wire [2:0] _1340;
    wire _1344;
    wire [2:0] _1345;
    wire _1333;
    wire [2:0] _1335;
    wire _1330;
    wire [2:0] _1332;
    wire _1336;
    wire [2:0] _1337;
    wire _1346;
    wire [2:0] _1347;
    wire _1323;
    wire [2:0] _1325;
    wire _1320;
    wire [2:0] _1322;
    wire _1326;
    wire [2:0] _1327;
    wire _1315;
    wire [2:0] _1317;
    wire [7:0] _1310;
    reg [127:0] _6326;
    wire _6321;
    wire [127:0] _6322;
    wire _6319;
    wire [127:0] _6323;
    wire [127:0] _276;
    reg [127:0] _2829;
    wire [127:0] _6327;
    wire [127:0] _277;
    wire [7:0] _1309;
    wire _1307;
    wire _1308;
    wire [7:0] _1311;
    wire _1312;
    wire [2:0] _1314;
    wire _1318;
    wire [2:0] _1319;
    wire _1328;
    wire [2:0] _1329;
    wire _1348;
    wire [2:0] _1349;
    reg [2:0] _1406;
    wire [2:0] f_adjage1;
    reg [2:0] _1199;
    wire [2:0] _972;
    wire [2:0] _969;
    wire [2:0] _966;
    reg [2:0] _6338;
    wire _6329;
    wire [2:0] _6331;
    wire _6328;
    wire [2:0] _6332;
    wire [2:0] _278;
    reg [2:0] _6335;
    wire [2:0] _6339;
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
    reg [2:0] _6350;
    wire _6341;
    wire [2:0] _6343;
    wire _6340;
    wire [2:0] _6344;
    wire [2:0] _280;
    reg [2:0] _6347;
    wire [2:0] _6351;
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
    reg [2:0] _6362;
    wire _6353;
    wire [2:0] _6355;
    wire _6352;
    wire [2:0] _6356;
    wire [2:0] _282;
    reg [2:0] _6359;
    wire [2:0] _6363;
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
    reg [2:0] _6374;
    wire _6365;
    wire [2:0] _6367;
    wire _6364;
    wire [2:0] _6368;
    wire [2:0] _284;
    reg [2:0] _6371;
    wire [2:0] _6375;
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
    reg [2:0] _6386;
    wire _6377;
    wire [2:0] _6379;
    wire _6376;
    wire [2:0] _6380;
    wire [2:0] _286;
    reg [2:0] _6383;
    wire [2:0] _6387;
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
    reg [2:0] _6398;
    wire _6389;
    wire [2:0] _6391;
    wire _6388;
    wire [2:0] _6392;
    wire [2:0] _288;
    reg [2:0] _6395;
    wire [2:0] _6399;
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
    reg [2:0] _6410;
    wire _6401;
    wire [2:0] _6403;
    wire _6400;
    wire [2:0] _6404;
    wire [2:0] _290;
    reg [2:0] _6407;
    wire [2:0] _6411;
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
    reg [2:0] _6422;
    wire _6413;
    wire [2:0] _6415;
    wire _6412;
    wire [2:0] _6416;
    wire [2:0] _292;
    reg [2:0] _6419;
    wire [2:0] _6423;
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
    reg [127:0] _8017;
    reg [127:0] _697;
    wire _8002;
    wire _8003;
    wire [7:0] _8001;
    reg [7:0] _8004[0:255];
    wire [7:0] _8005;
    reg [7:0] _8008;
    wire _7994;
    wire _7995;
    wire [7:0] _7993;
    reg [7:0] _7996[0:255];
    wire [7:0] _7997;
    reg [7:0] _8000;
    wire _7986;
    wire _7987;
    wire [7:0] _7985;
    reg [7:0] _7988[0:255];
    wire [7:0] _7989;
    reg [7:0] _7992;
    wire _7978;
    wire _7979;
    wire [7:0] _7977;
    reg [7:0] _7980[0:255];
    wire [7:0] _7981;
    reg [7:0] _7984;
    wire _7970;
    wire _7971;
    wire [7:0] _7969;
    reg [7:0] _7972[0:255];
    wire [7:0] _7973;
    reg [7:0] _7976;
    wire _7962;
    wire _7963;
    wire [7:0] _7961;
    reg [7:0] _7964[0:255];
    wire [7:0] _7965;
    reg [7:0] _7968;
    wire _7954;
    wire _7955;
    wire [7:0] _7953;
    reg [7:0] _7956[0:255];
    wire [7:0] _7957;
    reg [7:0] _7960;
    wire _7946;
    wire _7947;
    wire [7:0] _7945;
    reg [7:0] _7948[0:255];
    wire [7:0] _7949;
    reg [7:0] _7952;
    wire _7938;
    wire _7939;
    wire [7:0] _7937;
    reg [7:0] _7940[0:255];
    wire [7:0] _7941;
    reg [7:0] _7944;
    wire _7930;
    wire _7931;
    wire [7:0] _7929;
    reg [7:0] _7932[0:255];
    wire [7:0] _7933;
    reg [7:0] _7936;
    wire _7922;
    wire _7923;
    wire [7:0] _7921;
    reg [7:0] _7924[0:255];
    wire [7:0] _7925;
    reg [7:0] _7928;
    wire _7914;
    wire _7915;
    wire [7:0] _7913;
    reg [7:0] _7916[0:255];
    wire [7:0] _7917;
    reg [7:0] _7920;
    wire _7906;
    wire _7907;
    wire [7:0] _7905;
    reg [7:0] _7908[0:255];
    wire [7:0] _7909;
    reg [7:0] _7912;
    wire _7898;
    wire _7899;
    wire [7:0] _7897;
    reg [7:0] _7900[0:255];
    wire [7:0] _7901;
    reg [7:0] _7904;
    wire _7890;
    wire _7891;
    wire [7:0] _7889;
    reg [7:0] _7892[0:255];
    wire [7:0] _7893;
    reg [7:0] _7896;
    wire _7885;
    wire _7882;
    wire _7883;
    wire _7884;
    wire _7886;
    wire _7881;
    wire _7887;
    wire _7873;
    wire _7872;
    wire _7871;
    wire _7870;
    wire _7869;
    wire _7868;
    wire _7867;
    wire _7865;
    wire _7866;
    wire _7863;
    wire _7864;
    wire _7861;
    wire _7862;
    wire _7859;
    wire _7860;
    wire _7856;
    wire _7857;
    wire _7858;
    wire _7853;
    wire _7854;
    wire _7855;
    wire _7849;
    wire _7850;
    wire _7851;
    wire _7852;
    wire _7845;
    wire _7846;
    wire _7847;
    wire _7848;
    wire _7841;
    wire _7840;
    wire _7842;
    wire _7839;
    wire _7843;
    wire [3:0] _7836;
    wire [3:0] _7835;
    wire [3:0] _7837;
    wire _7838;
    wire _7844;
    wire [15:0] _7874;
    wire _7875;
    wire _7832;
    wire _7829;
    wire _7828;
    wire _7830;
    wire _7831;
    wire _7833;
    wire _7834;
    wire _7876;
    wire [7:0] _295;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _6430;
    wire [7:0] _297;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _6437;
    wire [7:0] _299;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _6441;
    wire [7:0] _300;
    reg [7:0] f_tb_w;
    wire [7:0] _302;
    wire [7:0] _6449;
    wire [7:0] _303;
    reg [7:0] _6448;
    wire [7:0] _7819;
    wire [7:0] _7820;
    wire [7:0] _7821;
    wire [7:0] _7822;
    wire [15:0] _7823;
    wire [31:0] _7824;
    wire [63:0] _7825;
    wire [127:0] _7826;
    wire [7:0] _7827;
    reg [7:0] _7877[0:255];
    wire [1:0] _7816;
    reg [5:0] _6478;
    wire [5:0] _305;
    wire [5:0] _307;
    wire [5:0] _6474;
    wire [5:0] _6467;
    wire [5:0] _6466;
    wire [5:0] _6465;
    wire [5:0] _6464;
    reg [5:0] _6468;
    wire _6469;
    wire _6470;
    wire [5:0] _6471;
    reg [5:0] _6457;
    wire [5:0] _309;
    wire [5:0] _311;
    wire [5:0] _6450;
    wire [5:0] _6451;
    wire [5:0] _312;
    reg [5:0] _6454;
    wire [5:0] _6458;
    wire [5:0] _313;
    wire [1:0] f_policy;
    wire _6461;
    wire [5:0] _6462;
    wire [5:0] _6463;
    wire [5:0] _6472;
    wire _6459;
    wire [5:0] _6473;
    wire [5:0] _6475;
    wire [5:0] _314;
    reg [5:0] _2805;
    wire [5:0] _6479;
    wire [5:0] _315;
    wire [7:0] _7817;
    wire [12:0] _6482;
    wire [12:0] _6483;
    wire [12:0] _6481;
    wire [12:0] _6484;
    wire [12:0] _316;
    reg [12:0] f_sw_cnt;
    wire [7:0] _7814;
    wire [11:0] _318;
    wire [7:0] _7812;
    wire [11:0] _6754;
    wire [11:0] _6488;
    wire [11:0] _6489;
    wire [11:0] _319;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _6755;
    wire [11:0] _6751;
    wire [11:0] _6493;
    wire [11:0] _6494;
    wire [11:0] _320;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _6752;
    wire [11:0] _6498;
    wire [11:0] _321;
    reg [11:0] f_tb_wa;
    wire [11:0] _6749;
    wire _6444;
    wire [11:0] _323;
    wire [12:0] _3935;
    wire _3936;
    wire _3937;
    wire _325;
    wire _6502;
    wire _326;
    reg _6501;
    wire _6511;
    wire _6512;
    wire _327;
    reg _3109;
    wire _6505;
    wire _6503;
    wire _6504;
    wire _6506;
    wire f_pkt_gh;
    wire _6515;
    wire _6517;
    wire _6519;
    wire _328;
    reg f_pkt_host_v;
    wire _6520;
    wire _329;
    wire _3938;
    wire _3939;
    wire _6442;
    wire _331;
    wire _6443;
    wire _6445;
    wire [11:0] _6524;
    wire [11:0] _332;
    reg [11:0] _6523;
    wire _6190;
    wire _6191;
    wire f_tb_rd;
    wire _6526;
    wire _6528;
    wire _6188;
    wire _6189;
    wire _6530;
    wire _6531;
    wire _333;
    reg f_tb_rv;
    wire _6543;
    wire _3024;
    wire _3025;
    wire _2984;
    wire _2985;
    wire _2986;
    wire _3026;
    wire f_tb_wr;
    wire _2934;
    wire _3028;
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
    wire _2906;
    wire _2907;
    wire [3:0] _2902;
    wire _2903;
    wire _2904;
    wire [3:0] _2899;
    wire [3:0] _335;
    wire _2900;
    wire _2901;
    wire [10:0] _2921;
    wire [10:0] _2897;
    wire [2:0] _6534;
    wire [10:0] _6535;
    wire [10:0] _6532;
    wire [10:0] _6533;
    wire [10:0] _6536;
    wire [10:0] _6538;
    wire [1:0] _2011;
    wire _2013;
    wire f_tb_addr;
    wire [1:0] _2007;
    wire _2009;
    wire f_tb_home;
    wire _2015;
    wire _2016;
    wire _2017;
    wire _6178;
    wire [10:0] _6539;
    wire _2890;
    wire [10:0] _6541;
    wire [10:0] _336;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2922;
    wire [11:0] _2923;
    wire [7:0] _338;
    wire [11:0] _2895;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _2925;
    wire _2928;
    wire _2929;
    wire _340;
    wire _2892;
    wire _2018;
    wire _2019;
    wire _2020;
    wire _2021;
    wire _2891;
    wire _2893;
    wire _2930;
    wire f_tb_acc;
    wire _6545;
    wire _6547;
    wire _341;
    reg f_tb_wv;
    wire _6748;
    wire [11:0] _6750;
    wire [11:0] _6753;
    wire _2963;
    wire _2958;
    wire _7794;
    wire _7795;
    wire _7796;
    wire [1:0] _7799;
    wire _7787;
    wire _7788;
    wire _7789;
    wire _7790;
    wire [1:0] _7792;
    wire [2:0] _7773;
    wire [2:0] _7770;
    wire _7766;
    wire _7764;
    wire _7765;
    wire _7767;
    wire [2:0] _7771;
    wire _7762;
    wire [2:0] _7774;
    wire _7775;
    wire [2:0] _7756;
    wire _7752;
    wire _7750;
    wire _7751;
    wire _7753;
    wire [2:0] _7757;
    wire _7748;
    wire [2:0] _7759;
    wire _7760;
    wire _7776;
    wire _7777;
    wire _7778;
    wire _7744;
    wire _7742;
    wire _7745;
    wire [15:0] _7737;
    wire _7738;
    wire _7735;
    wire _7739;
    wire _7733;
    wire _7731;
    wire _7732;
    wire _7734;
    wire _7740;
    wire _7746;
    wire _7779;
    wire [1:0] _7781;
    wire [1:0] _7783;
    wire [1:0] _7727;
    wire _7721;
    wire [1:0] _7723;
    wire [1:0] _7725;
    wire [1:0] _7728;
    wire [1:0] _7730;
    wire _2302;
    wire _2299;
    wire [13:0] _2290;
    wire [15:0] _2291;
    wire [14:0] _2287;
    wire [15:0] _2288;
    wire [15:0] _2292;
    wire [14:0] _2284;
    wire [15:0] _2285;
    wire _2282;
    wire [15:0] _2293;
    reg [15:0] _2296;
    wire _2297;
    wire _2281;
    wire _2298;
    wire _2300;
    wire _2303;
    wire _7713;
    wire _7711;
    wire _7709;
    wire _7710;
    wire _7712;
    wire _7714;
    wire _7707;
    wire _7708;
    wire _7715;
    wire _7716;
    wire _3205;
    wire _3206;
    wire [2:0] _343;
    wire [2:0] _7698;
    wire [2:0] _7699;
    wire [2:0] _7694;
    wire _7690;
    wire _7688;
    wire _7689;
    wire _7691;
    wire [2:0] _7695;
    wire _7686;
    wire [2:0] _7700;
    wire [2:0] _7701;
    wire [2:0] _7680;
    wire [2:0] _7681;
    wire [2:0] _7676;
    wire _7672;
    wire _7670;
    wire _7671;
    wire _7673;
    wire [2:0] _7677;
    wire _7668;
    wire [2:0] _7682;
    wire [2:0] _7683;
    wire _2040;
    wire _7665;
    wire _7658;
    wire _344;
    wire _2265;
    wire _2259;
    wire _2258;
    wire _2260;
    wire _2261;
    wire _2262;
    wire _2263;
    wire [5:0] _7456;
    wire [5:0] _7454;
    wire [5:0] _7457;
    wire _3306;
    wire _5443;
    wire _5440;
    wire _346;
    wire _5441;
    wire _7450;
    wire _3346;
    wire _3345;
    wire _3347;
    wire _3348;
    wire _3349;
    wire _3341;
    wire _3340;
    wire _3342;
    wire _3343;
    wire _3344;
    wire _3350;
    wire _3337;
    wire _3338;
    wire _2728;
    wire [2:0] _2722;
    wire _2717;
    wire g_tx_bit;
    wire _2718;
    wire _2719;
    wire _2720;
    wire [2:0] _2723;
    wire _2725;
    wire _2726;
    wire _2706;
    wire _2705;
    wire _2707;
    wire _2727;
    wire _2729;
    reg _2732;
    wire _2692;
    wire _2693;
    wire _2683;
    wire [5:0] _2677;
    wire _2678;
    wire _2679;
    wire [9:0] _2673;
    wire _2675;
    wire _2676;
    wire _2680;
    wire _2670;
    wire _7438;
    wire _7439;
    wire _7440;
    wire [1:0] _7443;
    wire _7431;
    wire _7432;
    wire _7433;
    wire _7434;
    wire [1:0] _7436;
    wire [2:0] _7417;
    wire [2:0] _7414;
    wire _7410;
    wire _7408;
    wire _7409;
    wire _7411;
    wire [2:0] _7415;
    wire _7406;
    wire [2:0] _7418;
    wire _7419;
    wire [2:0] _7400;
    wire _7396;
    wire _7394;
    wire _7395;
    wire _7397;
    wire [2:0] _7401;
    wire _7392;
    wire [2:0] _7403;
    wire _7404;
    wire _7420;
    wire _7421;
    wire _7422;
    wire _7388;
    wire _7386;
    wire _7389;
    wire [15:0] _7381;
    wire _7382;
    wire _7379;
    wire _7383;
    wire _7377;
    wire _7375;
    wire _7376;
    wire _7378;
    wire _7384;
    wire _7390;
    wire _7423;
    wire [1:0] _7425;
    wire [1:0] _7427;
    wire [1:0] _7371;
    wire _7365;
    wire [1:0] _7367;
    wire [1:0] _7369;
    wire [1:0] _7372;
    wire _6578;
    wire _6579;
    wire _347;
    reg _6550;
    wire _6591;
    wire _6589;
    wire _6590;
    reg _6592;
    wire _6593;
    wire _6594;
    wire _6586;
    wire _6583;
    wire _6580;
    wire _6581;
    wire _6584;
    wire _6585;
    wire _6587;
    wire _6595;
    wire _6597;
    wire _6599;
    wire _6601;
    wire _6603;
    wire _348;
    reg f_lane1_out;
    wire _3243;
    wire _3244;
    wire _2660;
    wire _2657;
    wire [13:0] _2648;
    wire [15:0] _2649;
    wire [14:0] _2645;
    wire [15:0] _2646;
    wire [15:0] _2650;
    wire [14:0] _2642;
    wire [15:0] _2643;
    wire _2640;
    wire [15:0] _2651;
    reg [15:0] _2654;
    wire _2655;
    wire _2639;
    wire _2656;
    wire _2658;
    wire _2661;
    wire _7357;
    wire _7355;
    wire _7353;
    wire _7354;
    wire _7356;
    wire _7358;
    wire _7351;
    wire _7352;
    wire _7359;
    wire _7360;
    wire _3277;
    wire _3278;
    wire [2:0] _350;
    wire [2:0] _7342;
    wire [2:0] _7343;
    wire [2:0] _7338;
    wire _7334;
    wire _7332;
    wire _7333;
    wire _7335;
    wire [2:0] _7339;
    wire _7330;
    wire [2:0] _7344;
    wire [2:0] _7345;
    wire [2:0] _7324;
    wire [2:0] _7325;
    wire [2:0] _7320;
    wire _6606;
    wire _6604;
    wire _6605;
    wire _6607;
    wire _6609;
    wire _351;
    reg g_last;
    wire _3275;
    wire _3272;
    wire _3276;
    wire _6574;
    wire _6573;
    wire _6572;
    wire _6571;
    wire _6570;
    wire _6569;
    wire _6568;
    wire _6564;
    wire _6563;
    wire _6562;
    wire _6561;
    wire _6560;
    wire _6559;
    wire _6558;
    wire _6557;
    wire [7:0] _6565;
    wire [7:0] _6566;
    wire _6567;
    reg _6575;
    wire _353;
    wire [31:0] _355;
    wire [30:0] _6645;
    wire [31:0] _6647;
    wire _6638;
    wire _6639;
    wire [31:0] _6641;
    wire [30:0] _6635;
    wire [31:0] _6637;
    wire [31:0] _6642;
    wire [5:0] _6631;
    wire _6632;
    wire _6633;
    wire [9:0] _6626;
    wire _6628;
    wire _6629;
    wire _6625;
    wire _6630;
    wire _6634;
    wire [31:0] _6643;
    wire [31:0] _6644;
    wire [31:0] _6648;
    wire [31:0] _6649;
    wire [31:0] _6650;
    wire [31:0] _357;
    wire _6616;
    wire _6617;
    wire [31:0] _6619;
    wire [30:0] _6613;
    wire [31:0] _6615;
    wire [31:0] _6620;
    wire [30:0] _6610;
    wire [31:0] _6612;
    wire [31:0] _6621;
    wire [31:0] _6622;
    wire [31:0] _6623;
    wire [31:0] _6624;
    wire [31:0] _6651;
    wire [31:0] _6652;
    wire [31:0] _6654;
    wire [31:0] _358;
    reg [31:0] g_crc;
    wire _5912;
    wire _5913;
    wire _6576;
    wire _6577;
    wire _7316;
    wire _7314;
    wire _7315;
    wire _7317;
    wire [2:0] _7321;
    wire _7312;
    wire [2:0] _7326;
    wire [2:0] _7327;
    wire _2579;
    wire _2578;
    wire _2577;
    wire _2576;
    wire _2575;
    wire _2574;
    wire _2573;
    wire _5132;
    wire _5125;
    wire _6655;
    wire _5118;
    wire _5119;
    wire _5120;
    wire _6657;
    wire _359;
    reg g_ck_slot;
    wire _5123;
    wire _361;
    wire _5121;
    wire _5122;
    wire _5124;
    wire _5126;
    wire _5130;
    wire _5131;
    wire f_strobe1;
    wire _5154;
    wire _5147;
    wire _6967;
    wire _6688;
    wire _6689;
    wire _362;
    reg _6660;
    wire _6954;
    wire _6952;
    wire _6953;
    wire _6692;
    wire _6690;
    wire _6691;
    wire _6693;
    wire _6695;
    wire _363;
    reg g_last_0;
    wire _3203;
    wire _3200;
    wire _3204;
    wire _6684;
    wire _6683;
    wire _6682;
    wire _6681;
    wire _6680;
    wire _6679;
    wire _6678;
    wire _6674;
    wire _6673;
    wire _6672;
    wire _6671;
    wire _6670;
    wire _6669;
    wire _6668;
    wire _6727;
    wire _6729;
    wire _6731;
    wire _364;
    reg _2962;
    wire [7:0] _6735;
    wire [7:0] _365;
    reg [7:0] _6734;
    wire [7:0] _366;
    wire _5635;
    wire _5636;
    wire [8:0] _5633;
    reg [8:0] _5637;
    wire _5629;
    wire _5630;
    reg [8:0] _5631;
    wire _5623;
    wire _5624;
    reg [8:0] _5625;
    wire _5617;
    wire _5618;
    reg [8:0] _5619;
    wire _5611;
    wire _5612;
    reg [8:0] _5613;
    wire _5605;
    wire _5606;
    reg [8:0] _5607;
    wire _5599;
    wire _5600;
    reg [8:0] _5601;
    wire _5593;
    wire _5594;
    reg [8:0] _5595;
    wire _5587;
    wire _5588;
    reg [8:0] _5589;
    wire _5581;
    wire _5582;
    reg [8:0] _5583;
    wire _5575;
    wire _5576;
    reg [8:0] _5577;
    wire _5569;
    wire _5570;
    reg [8:0] _5571;
    wire _5563;
    wire _5564;
    reg [8:0] _5565;
    wire _5557;
    wire _5558;
    reg [8:0] _5559;
    wire _5551;
    wire _5552;
    reg [8:0] _5553;
    wire _5545;
    wire _5546;
    reg [8:0] _5547;
    wire _5539;
    wire _5540;
    reg [8:0] _5541;
    wire _5533;
    wire _5534;
    reg [8:0] _5535;
    wire _5527;
    wire _5528;
    reg [8:0] _5529;
    wire _5521;
    wire _5522;
    reg [8:0] _5523;
    wire _5515;
    wire _5516;
    reg [8:0] _5517;
    wire _5509;
    wire _5510;
    reg [8:0] _5511;
    wire _5503;
    wire _5504;
    reg [8:0] _5505;
    wire _5497;
    wire _5498;
    reg [8:0] _5499;
    wire _5491;
    wire _5492;
    reg [8:0] _5493;
    wire _5485;
    wire _5486;
    reg [8:0] _5487;
    wire _5479;
    wire _5480;
    reg [8:0] _5481;
    wire _5473;
    wire _5474;
    reg [8:0] _5475;
    wire _5467;
    wire _5468;
    reg [8:0] _5469;
    wire _5461;
    wire _5462;
    reg [8:0] _5463;
    wire _5455;
    wire _5456;
    reg [8:0] _5457;
    wire [4:0] _6737;
    wire [4:0] _6738;
    wire [4:0] _367;
    reg [4:0] _5447;
    wire _5449;
    wire _5450;
    wire _6745;
    wire [7:0] _6746;
    wire [7:0] _6744;
    wire [7:0] _6747;
    wire [7:0] _368;
    reg [7:0] _6743;
    wire [6:0] _6768;
    wire [7:0] _6769;
    wire [6:0] _6766;
    wire [7:0] _6767;
    wire _370;
    wire [7:0] _6770;
    wire [7:0] _6771;
    wire [7:0] _6772;
    wire [7:0] _6773;
    wire [7:0] _6774;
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
    wire [7:0] _3121;
    wire [7:0] _3120;
    wire [7:0] _3119;
    wire [7:0] _3118;
    wire [7:0] _3117;
    wire [7:0] _3116;
    wire [3:0] _6757;
    wire [3:0] _371;
    reg [3:0] _3115;
    reg [7:0] _3132;
    wire [7:0] _6761;
    wire [7:0] _372;
    reg [7:0] _6760;
    wire [7:0] _373;
    wire _6551;
    wire _6552;
    wire [7:0] _6553;
    wire [7:0] _6555;
    wire [7:0] _6556;
    wire [7:0] _6762;
    wire [7:0] _6763;
    wire [7:0] _6764;
    wire [7:0] _6765;
    wire [7:0] _6775;
    wire [7:0] _374;
    reg [7:0] g_byte;
    wire [7:0] _6875;
    wire [7:0] _6783;
    wire [7:0] _6781;
    wire [7:0] _6784;
    wire [7:0] _6785;
    wire [7:0] _375;
    reg [7:0] _6780;
    wire _5423;
    wire [7:0] _5425;
    wire _5421;
    wire [7:0] _5422;
    wire [7:0] _5426;
    wire [1:0] _5416;
    wire [7:0] _5418;
    wire [1:0] _5414;
    wire [7:0] _5415;
    wire [7:0] _5419;
    wire [2:0] _5409;
    wire [7:0] _5411;
    wire [2:0] _5407;
    wire [7:0] _5408;
    wire [7:0] _5412;
    wire [3:0] _5402;
    wire [7:0] _5404;
    wire [3:0] _5400;
    wire [7:0] _5401;
    wire [7:0] _5405;
    wire [4:0] _5395;
    wire [7:0] _5397;
    wire [4:0] _5393;
    wire [7:0] _5394;
    wire [7:0] _5398;
    wire [5:0] _5388;
    wire [7:0] _5390;
    wire [5:0] _5386;
    wire [7:0] _5387;
    wire [7:0] _5391;
    wire [6:0] _5381;
    wire [7:0] _5383;
    wire [6:0] _5379;
    wire [7:0] _5380;
    wire [7:0] _5384;
    reg _6800;
    wire _6789;
    wire _6791;
    wire _6787;
    wire _6793;
    wire _6794;
    wire _376;
    reg _6797;
    wire _6801;
    wire f_rx_msb;
    wire [7:0] _5377;
    wire [2:0] _5375;
    wire [2:0] _5376;
    reg [7:0] _5427;
    reg [7:0] _6829;
    wire [3:0] _6819;
    wire [3:0] _6818;
    wire [7:0] _6820;
    wire [1:0] _6816;
    wire [5:0] _6815;
    wire [7:0] _6817;
    wire _6813;
    wire [6:0] _6812;
    wire [7:0] _6814;
    reg [7:0] _6821;
    wire [3:0] _6809;
    wire [3:0] _6808;
    wire [7:0] _6810;
    wire [5:0] _6806;
    wire [1:0] _6805;
    wire [7:0] _6807;
    wire [6:0] _6803;
    reg [7:0] _6097;
    wire [3:0] _6080;
    wire [7:0] _6081;
    wire [5:0] _6076;
    wire [7:0] _6077;
    wire [6:0] _6072;
    wire [7:0] _6073;
    wire _379;
    wire [1:0] _6067;
    wire [3:0] _6068;
    wire [7:0] _6069;
    wire [7:0] _6070;
    wire _6066;
    wire [7:0] _6074;
    wire _6065;
    wire [7:0] _6078;
    wire _6064;
    wire [7:0] _6082;
    wire [7:0] _6098;
    wire _6802;
    wire [7:0] _6804;
    reg [7:0] _6811;
    reg [7:0] _6822;
    wire [7:0] _6823;
    wire [7:0] _380;
    reg [7:0] _6826;
    wire [7:0] _6830;
    wire [7:0] f_rx_sr;
    wire [7:0] _5428;
    reg [7:0] f_eng_d;
    wire _6782;
    wire _6870;
    wire _6776;
    wire _6777;
    wire _6868;
    reg [3:0] _6857;
    wire [3:0] _6846;
    wire [1:0] _6090;
    wire [4:0] _383;
    wire [2:0] _6087;
    wire [2:0] _6063;
    wire _6088;
    wire [1:0] _6091;
    wire [4:0] _6061;
    wire [4:0] _6060;
    wire [4:0] _6059;
    wire [4:0] _6058;
    wire [4:0] _6057;
    wire [4:0] _6056;
    wire [4:0] _6055;
    wire [39:0] _385;
    wire [4:0] _6054;
    reg [4:0] _6062;
    wire [1:0] _6083;
    wire _6085;
    wire _6086;
    wire [1:0] _6092;
    reg [4:0] _6843;
    wire [4:0] _6838;
    wire [4:0] _6844;
    wire _6845;
    wire [3:0] _6848;
    wire _6834;
    wire [3:0] _6836;
    wire _6832;
    wire [3:0] _6849;
    wire _6831;
    wire [3:0] _6850;
    wire [3:0] _6851;
    wire [3:0] _386;
    reg [3:0] _6854;
    wire [3:0] _6858;
    wire [3:0] f_rx_n;
    wire _1921;
    wire _1922;
    wire _1917;
    wire _1916;
    wire f_partial;
    wire _1919;
    wire _1923;
    wire _1911;
    wire _1908;
    wire _1909;
    wire _1912;
    wire f_tb_store;
    wire _1914;
    wire [1:0] f_a_rx_op;
    wire _1906;
    wire _1907;
    wire _1915;
    wire _1924;
    wire _3388;
    reg f_eng_push;
    wire _3397;
    wire _3394;
    wire _3395;
    wire _3393;
    wire _3396;
    wire _3398;
    wire _6871;
    wire _1045;
    wire _1046;
    wire _1047;
    wire _1048;
    reg _6865;
    wire _389;
    reg _6861;
    wire _390;
    wire _6862;
    wire _6866;
    wire _391;
    wire _6873;
    wire _392;
    reg f_eng_wait;
    wire [7:0] _6874;
    wire [7:0] _6876;
    wire [7:0] _6877;
    wire [7:0] _393;
    wire [7:0] _394;
    wire [8:0] _5436;
    wire [7:0] _396;
    wire _398;
    wire [8:0] _5435;
    wire [8:0] _5437;
    reg [8:0] _5451;
    wire [4:0] _6882;
    wire _6879;
    wire _3879;
    wire _3880;
    wire _3881;
    wire _3882;
    wire _3872;
    wire _3873;
    wire _3874;
    wire _3875;
    wire _3883;
    wire _1033;
    wire _1038;
    wire _1039;
    wire _1040;
    wire _1895;
    wire _1893;
    wire _1896;
    wire [2:0] _1831;
    wire [2:0] _1830;
    wire [2:0] _1829;
    wire [2:0] _1828;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _1888;
    wire _1890;
    wire _1886;
    wire [1:0] _1823;
    wire [1:0] _1822;
    wire [1:0] _1821;
    wire [1:0] _1820;
    reg [1:0] f_w_rx_op;
    wire _1884;
    wire _400;
    wire _1882;
    wire _1885;
    wire _1887;
    wire _1891;
    wire f_tb_load;
    wire _3856;
    wire _1879;
    wire [1:0] _1874;
    wire [1:0] _1872;
    wire [1:0] _1871;
    wire [1:0] _1870;
    wire [1:0] _1869;
    reg [1:0] _1873;
    wire [1:0] f_a_tx_op;
    wire _1877;
    wire _1880;
    wire _3855;
    wire _3857;
    wire _3858;
    wire _6878;
    wire _401;
    wire _6880;
    wire [4:0] _6883;
    wire [4:0] _402;
    reg [4:0] _5434;
    reg [8:0] _5638;
    wire [7:0] _5639;
    wire _6661;
    wire _6662;
    wire [7:0] _6663;
    wire [7:0] _6665;
    wire [6:0] _6890;
    wire [7:0] _6891;
    wire [6:0] _6888;
    wire [7:0] _6889;
    wire [7:0] _6892;
    wire [7:0] _6893;
    wire [7:0] _6894;
    wire [7:0] _6895;
    wire [7:0] _6896;
    wire [7:0] _6884;
    wire [7:0] _6885;
    wire [7:0] _6886;
    wire [7:0] _6887;
    wire [7:0] _6897;
    wire [7:0] _403;
    reg [7:0] g_byte_0;
    wire [7:0] _6666;
    wire _6667;
    wire [7:0] _6675;
    wire _405;
    wire [7:0] _6676;
    wire _6677;
    reg _6685;
    wire _407;
    wire [31:0] _409;
    wire [30:0] _6933;
    wire [31:0] _6935;
    wire _6926;
    wire _6927;
    wire [31:0] _6929;
    wire [30:0] _6923;
    wire [31:0] _6925;
    wire [31:0] _6930;
    wire [5:0] _6919;
    wire _6920;
    wire _6921;
    wire [9:0] _6914;
    wire _6916;
    wire _6917;
    wire _6913;
    wire _6918;
    wire _6922;
    wire [31:0] _6931;
    wire [31:0] _6932;
    wire [31:0] _6936;
    wire [31:0] _6937;
    wire [31:0] _6938;
    wire [31:0] _411;
    wire _6904;
    wire _6905;
    wire [31:0] _6907;
    wire [30:0] _6901;
    wire [31:0] _6903;
    wire [31:0] _6908;
    wire [30:0] _6898;
    wire [31:0] _6900;
    wire [31:0] _6909;
    wire [31:0] _6910;
    wire [31:0] _6911;
    wire [31:0] _6912;
    wire [31:0] _6939;
    wire [31:0] _6940;
    wire [31:0] _6942;
    wire [31:0] _412;
    reg [31:0] g_crc_0;
    wire _5994;
    wire _5995;
    wire _6686;
    wire _6687;
    reg _6955;
    wire _6956;
    wire _6957;
    wire _2221;
    wire _2220;
    wire _2219;
    wire _2218;
    wire _2217;
    wire _2216;
    wire _2215;
    wire _2214;
    wire [2:0] _414;
    reg f_samp0;
    wire _2208;
    wire _2209;
    reg _2205;
    wire _2206;
    wire _2198;
    wire _2197;
    wire _2196;
    wire _2195;
    wire _2194;
    wire _2193;
    wire _2192;
    wire _2191;
    wire [2:0] _416;
    reg _2199;
    reg _2202;
    wire _2207;
    wire _418;
    wire _2210;
    wire _2223;
    wire _2187;
    wire _2184;
    wire _2177;
    wire _2185;
    wire _2188;
    wire _2189;
    wire _2071;
    wire _2190;
    wire _2224;
    wire _6949;
    wire _6946;
    wire _6943;
    wire _6944;
    wire _6947;
    wire _6948;
    wire _6950;
    wire _6958;
    wire _6960;
    wire _6962;
    wire _6964;
    wire _6966;
    wire _419;
    reg f_lane0_out;
    wire _3171;
    wire _3172;
    wire _3165;
    wire _3166;
    wire _3162;
    wire _421;
    wire _3159;
    wire _3160;
    wire _3161;
    wire _3163;
    wire _3167;
    wire _3168;
    wire _3173;
    wire _5140;
    wire _5141;
    wire _5142;
    wire _6969;
    wire _422;
    reg g_ck_slot_0;
    wire _5145;
    wire _424;
    wire _5143;
    wire _5144;
    wire _5146;
    wire _5148;
    wire _5152;
    wire _5153;
    wire f_strobe0;
    wire _6970;
    wire _425;
    wire [6:0] _7024;
    wire [7:0] _7025;
    wire _7018;
    wire _7013;
    wire _7014;
    wire _7015;
    wire _7016;
    wire _7019;
    wire _7020;
    wire _7021;
    wire _7009;
    wire _7004;
    wire _7005;
    wire _7006;
    wire _7007;
    wire _7010;
    wire _7011;
    wire _7012;
    wire _7022;
    wire _6995;
    wire _6996;
    wire _6997;
    wire _6998;
    wire _6999;
    wire _7000;
    wire _7001;
    wire _6992;
    wire _6987;
    wire _6988;
    wire _6989;
    wire _6990;
    wire _6993;
    wire _6994;
    wire _7002;
    wire _6979;
    wire _6980;
    wire _6981;
    wire _6982;
    wire _6983;
    wire _6984;
    wire _6985;
    wire _6976;
    wire _6971;
    wire _6972;
    wire _6973;
    wire _6974;
    wire _6977;
    wire _6978;
    wire _6986;
    wire _7003;
    wire _7023;
    wire _426;
    wire [7:0] _7027;
    wire [7:0] _427;
    reg [7:0] f_strobes;
    wire _2572;
    wire [2:0] _429;
    reg f_samp1;
    wire _2569;
    wire _2570;
    reg _2566;
    wire _2567;
    wire _2559;
    wire _2558;
    wire _2557;
    wire _2556;
    wire _2555;
    wire _2554;
    wire _2553;
    wire _2552;
    wire [2:0] _431;
    reg _2560;
    reg _2563;
    wire _2568;
    wire _433;
    wire _2571;
    wire _2581;
    wire _2548;
    wire _2545;
    wire _2538;
    wire _2546;
    wire _2549;
    wire _2550;
    wire _2435;
    wire _2551;
    wire _2582;
    wire _2404;
    wire _7309;
    wire _3015;
    wire _3016;
    wire [12:0] _3010;
    wire [11:0] _435;
    wire [12:0] _3009;
    wire [12:0] f_pkt_addr1;
    wire _3012;
    wire _3013;
    wire [11:0] _437;
    wire [11:0] _7045;
    wire [11:0] _7046;
    wire [11:0] _7043;
    wire _7041;
    wire [11:0] _7044;
    wire _3019;
    wire _3023;
    wire f_pkt_wr1;
    wire _7029;
    wire _7031;
    wire _7033;
    wire _438;
    reg f_pkt_wv1;
    wire _3994;
    wire _4001;
    wire _3992;
    wire f_pkt_push1;
    wire _4002;
    wire f_pkt_acc1;
    wire [11:0] _7047;
    wire [11:0] _7049;
    wire [11:0] _439;
    reg [11:0] _3007;
    wire _3008;
    wire _3014;
    wire _3017;
    wire _3003;
    wire _2998;
    wire _2993;
    wire _7075;
    wire _7077;
    wire _440;
    reg _2991;
    wire _2987;
    wire _2988;
    wire _2992;
    wire _2994;
    wire _2999;
    wire _3004;
    wire f_pkt_tx_req1;
    wire _3998;
    wire _7096;
    wire [6:0] _2859;
    wire _7081;
    wire [6:0] _442;
    wire _7079;
    wire _7082;
    wire [6:0] _7084;
    wire [6:0] _7085;
    wire [6:0] _443;
    reg [6:0] _2861;
    wire [12:0] _2927;
    wire _2975;
    wire _2976;
    wire [12:0] _2970;
    wire [11:0] _445;
    wire [12:0] _2969;
    wire [12:0] f_pkt_addr0;
    wire _2972;
    wire _2973;
    wire [11:0] _447;
    wire [11:0] _7091;
    wire [11:0] _7088;
    wire _7086;
    wire [11:0] _7089;
    wire [11:0] _7092;
    wire [11:0] _7094;
    wire [11:0] _448;
    reg [11:0] _2967;
    wire _2968;
    wire _2974;
    wire _2977;
    wire f_pkt_wr0;
    wire _4008;
    wire _4012;
    wire _4006;
    wire f_pkt_push0;
    wire _4013;
    wire f_pkt_acc0;
    wire _7098;
    wire _450;
    wire f_spec_we;
    wire _7100;
    wire _451;
    reg f_pkt_wv0;
    wire _2979;
    wire _2983;
    wire _3995;
    wire _3996;
    wire _3997;
    wire f_pkt_g1;
    wire _7101;
    wire _7103;
    wire _7105;
    wire _452;
    reg _3002;
    wire _7302;
    wire _453;
    wire _2623;
    wire _2617;
    wire _2616;
    wire _2618;
    wire _2619;
    wire _2620;
    wire _2621;
    wire _2622;
    wire _2614;
    wire _2615;
    wire _2624;
    wire _3877;
    wire [2:0] _7113;
    wire [2:0] _7114;
    wire [2:0] _7115;
    wire [2:0] _7116;
    wire [2:0] _7117;
    wire [2:0] _7107;
    wire [2:0] _7108;
    wire [2:0] _7109;
    wire [2:0] _7110;
    wire [2:0] _7111;
    wire [2:0] _7118;
    wire [2:0] _7120;
    wire [2:0] _454;
    reg [2:0] g_bitpos;
    wire _2611;
    wire [7:0] _7136;
    wire [7:0] _7137;
    wire [7:0] _455;
    reg [7:0] g_lim;
    wire [15:0] _2603;
    wire [15:0] _457;
    wire [3:0] _7128;
    wire [3:0] _459;
    wire _7129;
    wire [3:0] _7130;
    wire [7:0] _7132;
    wire [5:0] _461;
    wire [7:0] _7126;
    wire [7:0] _7133;
    wire [15:0] _7134;
    wire _7135;
    wire _7158;
    wire [5:0] _463;
    wire [5:0] _7144;
    wire _7145;
    wire [9:0] _7140;
    wire _7142;
    wire _7138;
    wire _465;
    wire _7139;
    wire _7143;
    wire _7146;
    wire _7148;
    wire _7149;
    wire _7150;
    wire _7151;
    wire _7152;
    wire _7154;
    wire _7156;
    wire _466;
    reg g_len_cap;
    wire _7159;
    wire _7161;
    wire _467;
    reg g_len_known;
    wire [15:0] _2604;
    wire [15:0] _7291;
    wire [15:0] _7292;
    wire [15:0] _7293;
    wire [15:0] _7294;
    wire [15:0] _7285;
    wire [15:0] _7286;
    wire [15:0] _7287;
    wire [5:0] _469;
    wire [5:0] _7276;
    wire _5906;
    wire _471;
    wire _7260;
    wire [15:0] _473;
    wire [15:0] _475;
    wire _7163;
    wire _7164;
    wire _7165;
    wire _7167;
    wire _476;
    reg g_prev;
    wire _3269;
    wire _7169;
    wire _7170;
    wire _477;
    reg _3265;
    wire _3261;
    wire _2516;
    wire [17:0] _2511;
    wire [18:0] _2507;
    wire [18:0] _2505;
    reg [18:0] _2508;
    wire _2509;
    wire _2510;
    wire [18:0] _2512;
    wire [17:0] _2503;
    wire _2501;
    wire _2502;
    wire [18:0] _2504;
    wire _2513;
    wire [17:0] _2498;
    wire _2493;
    wire _2492;
    wire _2494;
    wire [16:0] _2488;
    wire _2481;
    wire [1:0] _2482;
    wire [3:0] _2483;
    wire [7:0] _2484;
    wire [15:0] _2485;
    wire [16:0] _2486;
    wire [16:0] _2479;
    wire [16:0] _2487;
    wire _2472;
    wire _7239;
    wire _7236;
    wire _7237;
    wire _7238;
    wire _2540;
    wire _2541;
    wire [15:0] _2478;
    wire [15:0] _7221;
    wire [15:0] _7222;
    wire [15:0] _7223;
    wire [15:0] _7225;
    wire [15:0] _7226;
    wire [15:0] _7228;
    wire _7204;
    wire [16:0] _7196;
    reg [16:0] _7199;
    wire [16:0] _7191;
    wire [16:0] _7190;
    wire [16:0] _7192;
    reg [16:0] _7195;
    wire [7:0] _479;
    wire [8:0] _7208;
    wire [7:0] _7210;
    wire [7:0] _7211;
    wire [7:0] _7212;
    wire [7:0] _7214;
    wire [7:0] _480;
    reg [7:0] _7179;
    wire [8:0] _7207;
    wire [8:0] _7209;
    wire _7215;
    wire _7216;
    wire _7217;
    wire _7219;
    wire _481;
    reg g_extra;
    wire [16:0] _7200;
    wire [16:0] _7186;
    wire _7201;
    wire _2543;
    wire _2544;
    wire _7184;
    wire _2536;
    wire _2535;
    wire _2537;
    wire _7183;
    wire _7185;
    wire _7202;
    wire _2436;
    wire _2437;
    wire _2438;
    wire _7205;
    wire _7181;
    wire _7180;
    wire _7182;
    wire _7206;
    wire [15:0] _7230;
    wire _7175;
    wire _7172;
    wire _7171;
    wire _7173;
    wire _7174;
    wire _7176;
    wire [15:0] _7231;
    wire [15:0] _7233;
    wire [15:0] _482;
    reg [15:0] g_ph;
    wire _2539;
    wire _2466;
    wire _2465;
    wire _2464;
    wire _2463;
    wire _2462;
    wire _2461;
    wire _2460;
    wire _2459;
    reg _2467;
    reg _2470;
    wire _2471;
    wire _2490;
    wire _2491;
    wire _2542;
    wire [17:0] _2532;
    wire _2530;
    wire _2531;
    wire [18:0] _2533;
    wire [17:0] _2528;
    wire [14:0] _2519;
    wire [15:0] _2520;
    reg [15:0] _2523;
    wire [18:0] _2525;
    wire _2526;
    wire _2527;
    wire [18:0] _2529;
    wire _2534;
    wire _7234;
    wire _7235;
    wire _7240;
    wire _7241;
    wire _7243;
    wire _483;
    reg g_hoff;
    wire _2473;
    wire [16:0] _2489;
    wire [18:0] _2495;
    wire _2496;
    wire _2497;
    wire [18:0] _2499;
    wire [17:0] _2454;
    wire [18:0] _2447;
    wire [15:0] _485;
    wire [14:0] _2443;
    wire [18:0] _2445;
    wire [18:0] _2448;
    reg [18:0] _2451;
    wire _2452;
    wire _2453;
    wire [18:0] _2455;
    wire _2500;
    wire _2514;
    wire _1129;
    wire _2440;
    wire _2439;
    wire _2441;
    wire _2515;
    wire _2517;
    wire _7168;
    wire _7245;
    wire _7247;
    wire _7249;
    wire _486;
    reg _3259;
    wire _3255;
    wire _3256;
    wire _3260;
    wire _3262;
    wire _3266;
    wire _3254;
    wire _3270;
    wire [15:0] _7250;
    wire [15:0] _7251;
    wire [15:0] _7252;
    wire [15:0] _7254;
    wire [15:0] _487;
    reg [15:0] g_sr;
    wire [14:0] _5874;
    wire [15:0] _5875;
    wire [15:0] _5876;
    wire [15:0] _5877;
    wire _5879;
    wire _489;
    wire _5869;
    wire _5870;
    wire _5880;
    wire _7256;
    wire _7257;
    wire _7258;
    wire _7259;
    wire _7261;
    wire _490;
    reg g_hunt;
    wire _5904;
    wire _5903;
    wire _5905;
    wire _5907;
    wire _5908;
    wire [5:0] _7277;
    wire _2665;
    wire [5:0] _7278;
    wire [5:0] _7279;
    wire [5:0] _7270;
    wire [5:0] _7271;
    wire [5:0] _7272;
    wire [5:0] _7273;
    wire [5:0] _7274;
    wire [5:0] _7280;
    wire [5:0] _7281;
    wire [5:0] _7283;
    wire [5:0] _491;
    reg [5:0] g_left;
    wire _2713;
    wire _2714;
    wire _2708;
    wire _2715;
    wire [15:0] _7288;
    wire [15:0] _7289;
    wire [15:0] _7295;
    wire [15:0] _7297;
    wire [15:0] _492;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2592;
    wire _2606;
    wire _2612;
    wire _3876;
    wire _3878;
    wire _7298;
    wire _7299;
    wire _7300;
    wire _7304;
    wire _7039;
    wire _7034;
    wire _7035;
    wire _7036;
    wire _7037;
    wire _7040;
    wire _7306;
    wire _7065;
    wire _7066;
    wire _7067;
    wire _7068;
    wire _7069;
    wire _7070;
    wire _7071;
    wire _7062;
    wire _7057;
    wire _7058;
    wire _7059;
    wire _7060;
    wire _7063;
    wire _7064;
    wire _7072;
    wire _7055;
    wire _7050;
    wire _7051;
    wire _7052;
    wire _7053;
    wire _7056;
    wire _7073;
    wire _7308;
    wire _493;
    reg _2997;
    wire _7310;
    wire _494;
    wire _2399;
    wire _496;
    wire _2400;
    wire _2398;
    wire _2401;
    wire _2402;
    wire _2403;
    wire _2405;
    wire _2583;
    wire [2:0] _7328;
    wire [2:0] _7346;
    wire [2:0] _7348;
    wire [2:0] _497;
    reg [2:0] g_run;
    wire _2590;
    wire [1:0] _499;
    wire _2585;
    wire _2586;
    wire _2591;
    wire _3279;
    wire _7361;
    wire _7350;
    wire _7362;
    wire _7364;
    wire _500;
    reg g_slip;
    wire _2428;
    wire _2425;
    reg _2422;
    wire _2415;
    wire _2414;
    wire _2413;
    wire _2412;
    wire _2411;
    wire _2410;
    wire _2409;
    wire _2408;
    wire [2:0] _502;
    reg _2416;
    reg _2419;
    wire _2423;
    wire _2424;
    wire _2426;
    wire _2429;
    wire _2430;
    wire _2434;
    wire _2638;
    wire _2662;
    wire _504;
    wire _2406;
    wire _2407;
    wire _2663;
    wire [1:0] _506;
    wire _3237;
    wire _3238;
    wire _508;
    wire _3234;
    wire _510;
    wire _512;
    wire _3231;
    wire _3232;
    wire _3233;
    wire _3235;
    wire _3239;
    wire _3240;
    wire _3245;
    wire [1:0] _7374;
    wire [1:0] _7428;
    wire _2703;
    wire _2698;
    wire _2699;
    wire _2700;
    wire _2701;
    wire _2704;
    wire [1:0] _7430;
    wire _7267;
    wire _7262;
    wire _7263;
    wire _7264;
    wire _7265;
    wire _7268;
    wire [1:0] _7437;
    wire _2690;
    wire _2685;
    wire _2686;
    wire _2687;
    wire _2688;
    wire _2691;
    wire [1:0] _7444;
    wire _3223;
    wire _3224;
    wire _3225;
    wire _3226;
    wire _3227;
    wire _3228;
    wire _3229;
    wire _3220;
    wire _3215;
    wire _3216;
    wire _3217;
    wire _3218;
    wire _3221;
    wire _3222;
    wire _3230;
    wire [1:0] _7446;
    wire [1:0] _513;
    reg [1:0] g_mode;
    wire _2396;
    wire _2637;
    wire _2664;
    wire _2666;
    wire _2671;
    wire _2672;
    wire _2681;
    wire g_rx_push;
    wire _2694;
    reg g_push_r;
    wire _2733;
    wire _3339;
    wire _3351;
    wire _6739;
    wire _6740;
    wire _7448;
    wire _7451;
    wire _514;
    reg _3336;
    wire _3354;
    wire _3353;
    wire _3355;
    wire _3299;
    wire _3298;
    wire _3300;
    wire _3301;
    wire _3302;
    wire _3294;
    wire _3293;
    wire _3295;
    wire _3296;
    wire _3297;
    wire _3303;
    wire _3290;
    wire _3291;
    wire _2370;
    wire [2:0] _2364;
    wire _2359;
    wire g_tx_bit_0;
    wire _2360;
    wire _2361;
    wire _2362;
    wire [2:0] _2365;
    wire _2367;
    wire _2368;
    wire _2348;
    wire _2347;
    wire _2349;
    wire _2369;
    wire _2371;
    reg _2374;
    wire _2334;
    wire _2335;
    wire _2325;
    wire g_rx_push_0;
    wire _2336;
    reg g_push_r_0;
    wire _2375;
    wire _3292;
    wire _3304;
    wire _6170;
    wire _516;
    wire _6171;
    wire _517;
    wire _5442;
    wire _5444;
    wire _7452;
    wire [5:0] _7458;
    reg [5:0] _7461;
    wire [5:0] _518;
    wire f_tx_empty;
    wire _2264;
    wire _2256;
    wire _2257;
    wire _2266;
    wire _3870;
    wire [2:0] _7469;
    wire [5:0] _2319;
    wire _2320;
    wire _2321;
    wire [9:0] _2315;
    wire _2317;
    wire _2318;
    wire _2322;
    wire _2323;
    wire [2:0] _7470;
    wire [2:0] _7471;
    wire [2:0] _7472;
    wire [2:0] _7473;
    wire [2:0] _7463;
    wire [2:0] _7464;
    wire [2:0] _7465;
    wire [2:0] _7466;
    wire [2:0] _7467;
    wire [2:0] _7474;
    wire [2:0] _7476;
    wire [2:0] _519;
    reg [2:0] g_bitpos_0;
    wire _2253;
    wire [7:0] _7492;
    wire [7:0] _7493;
    wire [7:0] _520;
    reg [7:0] g_lim_0;
    wire [15:0] _2245;
    wire [15:0] _522;
    wire [3:0] _7484;
    wire [3:0] _524;
    wire _7485;
    wire [3:0] _7486;
    wire [7:0] _7488;
    wire [5:0] _526;
    wire [7:0] _7482;
    wire [7:0] _7489;
    wire [15:0] _7490;
    wire _7491;
    wire _7514;
    wire [5:0] _528;
    wire [5:0] _7500;
    wire _7501;
    wire [9:0] _7496;
    wire _7498;
    wire _7494;
    wire _530;
    wire _7495;
    wire _7499;
    wire _7502;
    wire _7504;
    wire _7505;
    wire _7506;
    wire _7507;
    wire _7508;
    wire _7510;
    wire _7512;
    wire _531;
    reg g_len_cap_0;
    wire _7515;
    wire _7517;
    wire _532;
    reg g_len_known_0;
    wire [15:0] _2246;
    wire [15:0] _7647;
    wire _2312;
    wire _2308;
    wire _2313;
    wire _2314;
    wire [15:0] _7648;
    wire [15:0] _7649;
    wire [15:0] _7650;
    wire [15:0] _7641;
    wire [15:0] _7642;
    wire [15:0] _7643;
    wire [5:0] _534;
    wire [5:0] _7632;
    wire _5988;
    wire _536;
    wire _7616;
    wire [15:0] _538;
    wire [15:0] _540;
    wire _7519;
    wire _7520;
    wire _7521;
    wire _7523;
    wire _541;
    reg g_prev_0;
    wire _3197;
    wire _7525;
    wire _7526;
    wire _542;
    reg _3193;
    wire _3189;
    wire _2155;
    wire [17:0] _2150;
    wire [18:0] _2144;
    reg [18:0] _2147;
    wire _2148;
    wire _2149;
    wire [18:0] _2151;
    wire [17:0] _2142;
    wire _2140;
    wire _2141;
    wire [18:0] _2143;
    wire _2152;
    wire [17:0] _2137;
    wire _2132;
    wire _2131;
    wire _2133;
    wire [16:0] _2127;
    wire _2120;
    wire [1:0] _2121;
    wire [3:0] _2122;
    wire [7:0] _2123;
    wire [15:0] _2124;
    wire [16:0] _2125;
    wire [16:0] _2118;
    wire [16:0] _2126;
    wire _2111;
    wire _7595;
    wire _7592;
    wire _7593;
    wire _7594;
    wire _2179;
    wire _2180;
    wire [15:0] _2117;
    wire [15:0] _7577;
    wire [15:0] _7578;
    wire [15:0] _7579;
    wire [15:0] _7581;
    wire [15:0] _7582;
    wire [15:0] _7584;
    wire _7560;
    wire [16:0] _7552;
    reg [16:0] _7555;
    wire [16:0] _7546;
    wire [16:0] _7548;
    reg [16:0] _7551;
    wire [7:0] _544;
    wire [8:0] _7564;
    wire [7:0] _7566;
    wire [7:0] _7567;
    wire [7:0] _7568;
    wire [7:0] _7570;
    wire [7:0] _545;
    reg [7:0] _7535;
    wire [8:0] _7563;
    wire [8:0] _7565;
    wire _7571;
    wire _7572;
    wire _7573;
    wire _7575;
    wire _546;
    reg g_extra_0;
    wire [16:0] _7556;
    wire [16:0] _7542;
    wire _7557;
    wire _2182;
    wire _2183;
    wire _7540;
    wire _2175;
    wire _2174;
    wire _2176;
    wire _7539;
    wire _7541;
    wire _7558;
    wire _2072;
    wire _2073;
    wire _2074;
    wire _7561;
    wire _7537;
    wire _7536;
    wire _7538;
    wire _7562;
    wire [15:0] _7586;
    wire _7531;
    wire _7528;
    wire _7527;
    wire _7529;
    wire _7530;
    wire _7532;
    wire [15:0] _7587;
    wire [15:0] _7589;
    wire [15:0] _547;
    reg [15:0] g_ph_0;
    wire _2178;
    wire _2105;
    wire _2104;
    wire _2103;
    wire _2102;
    wire _2101;
    wire _2100;
    wire _2099;
    wire [7:0] _549;
    reg [7:0] _2097;
    wire _2098;
    reg _2106;
    reg _2109;
    wire _2110;
    wire _2129;
    wire _2130;
    wire _2181;
    wire [17:0] _2171;
    wire _2169;
    wire _2170;
    wire [18:0] _2172;
    wire [17:0] _2167;
    wire [14:0] _2158;
    wire [15:0] _2159;
    reg [15:0] _2162;
    wire gnd;
    wire [18:0] _2164;
    wire _2165;
    wire _2166;
    wire [18:0] _2168;
    wire _2173;
    wire _7590;
    wire _7591;
    wire _7596;
    wire _7597;
    wire _7599;
    wire _550;
    reg g_hoff_0;
    wire _2112;
    wire [16:0] _2128;
    wire [18:0] _2134;
    wire _2135;
    wire _2136;
    wire [18:0] _2138;
    wire [17:0] _2090;
    wire [18:0] _2083;
    wire [15:0] _552;
    wire [14:0] _2079;
    wire [18:0] _2081;
    wire [18:0] _2084;
    reg [18:0] _2087;
    wire _2088;
    wire _2089;
    wire [18:0] _2091;
    wire _2139;
    wire _2153;
    wire _1095;
    wire _2076;
    wire _2075;
    wire _2077;
    wire _2154;
    wire _2156;
    wire _7524;
    wire _7601;
    wire _7603;
    wire _7605;
    wire _553;
    reg _3187;
    wire _3183;
    wire _3184;
    wire _3188;
    wire _3190;
    wire _3194;
    wire _3182;
    wire _3198;
    wire [15:0] _7606;
    wire [15:0] _7607;
    wire [15:0] _7608;
    wire [15:0] _7610;
    wire [15:0] _554;
    reg [15:0] g_sr_0;
    wire [14:0] _5966;
    wire [15:0] _5967;
    wire [15:0] _5968;
    wire [15:0] _5969;
    wire _5971;
    wire _556;
    wire _5961;
    wire _5962;
    wire _5972;
    wire _7612;
    wire _7613;
    wire _7614;
    wire _7615;
    wire _7617;
    wire _557;
    reg g_hunt_0;
    wire _5986;
    wire _5985;
    wire _5987;
    wire _5989;
    wire _5990;
    wire [5:0] _7633;
    wire _2307;
    wire [5:0] _7634;
    wire [5:0] _7635;
    wire [5:0] _7626;
    wire [5:0] _7627;
    wire [5:0] _7628;
    wire [5:0] _7629;
    wire [5:0] _7630;
    wire [5:0] _7636;
    wire [5:0] _7637;
    wire [5:0] _7639;
    wire [5:0] _558;
    reg [5:0] g_left_0;
    wire _2355;
    wire _2356;
    wire _2350;
    wire _2357;
    wire [15:0] _7644;
    wire [15:0] _7645;
    wire [15:0] _7651;
    wire [15:0] _7653;
    wire [15:0] _559;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2234;
    wire _2248;
    wire _2254;
    wire _3869;
    wire _3871;
    wire _7654;
    wire _7655;
    wire _7656;
    wire _7660;
    wire _7662;
    wire _7664;
    wire _560;
    reg _2957;
    wire _7666;
    wire _561;
    wire _2035;
    wire _2036;
    wire _2037;
    wire _2038;
    wire _2039;
    wire _2041;
    wire _2225;
    wire [2:0] _7684;
    wire [2:0] _7702;
    wire [2:0] _7704;
    wire [2:0] _562;
    reg [2:0] g_run_0;
    wire _2232;
    wire [1:0] _564;
    wire _2227;
    wire _2228;
    wire _2233;
    wire _3207;
    wire _7717;
    wire _7706;
    wire _7718;
    wire _7720;
    wire _565;
    reg g_slip_0;
    wire [1:0] _567;
    wire _2064;
    wire _2061;
    reg _2058;
    wire _2051;
    wire _2050;
    wire _2049;
    wire _2048;
    wire _2047;
    wire _2046;
    wire _2045;
    wire _2044;
    wire [2:0] _569;
    reg _2052;
    reg _2055;
    wire _2059;
    wire _2060;
    wire _2062;
    wire _2065;
    wire _2066;
    wire _2070;
    wire _2280;
    wire _2304;
    wire _571;
    wire _2042;
    wire _573;
    wire _2043;
    wire _2305;
    wire _2032;
    wire _2279;
    wire _2306;
    wire [1:0] _7784;
    wire _2345;
    wire _2340;
    wire _2341;
    wire _2342;
    wire _2343;
    wire _2346;
    wire [1:0] _7786;
    wire _7623;
    wire _7618;
    wire _7619;
    wire _7620;
    wire _7621;
    wire _7624;
    wire [1:0] _7793;
    wire _2332;
    wire _2327;
    wire _2328;
    wire _2329;
    wire _2330;
    wire _2333;
    wire [1:0] _7800;
    wire _3151;
    wire _3152;
    wire _3153;
    wire _3154;
    wire _3155;
    wire _3156;
    wire _3157;
    wire _3139;
    wire _3134;
    wire _3135;
    wire _3136;
    wire _3137;
    wire _3140;
    wire _3146;
    wire _3158;
    wire [1:0] _7802;
    wire [1:0] _574;
    reg [1:0] g_mode_0;
    wire _2034;
    wire _2953;
    wire _6725;
    wire _6720;
    wire _6721;
    wire _6722;
    wire _6723;
    wire _6726;
    wire _7808;
    wire _6711;
    wire _6712;
    wire _6713;
    wire _6714;
    wire _6715;
    wire _576;
    wire _6716;
    wire _6717;
    wire _6708;
    wire _6703;
    wire _6704;
    wire _6705;
    wire _6706;
    wire _6709;
    wire _6710;
    wire _6718;
    wire [2:0] _1815;
    wire [2:0] _1814;
    wire [2:0] _1813;
    wire [2:0] _1812;
    reg [2:0] f_w_tx_pin;
    wire _1808;
    wire _1807;
    wire _1806;
    wire _1805;
    reg _1809;
    wire _7803;
    wire _7804;
    wire [2:0] _7806;
    wire [2:0] f_lane_cmd;
    wire _6701;
    wire [5:0] _579;
    wire _6696;
    wire _6697;
    wire _6698;
    wire _6699;
    wire _6702;
    wire _6719;
    wire _7810;
    wire _580;
    reg _2951;
    wire _582;
    wire _2947;
    wire _584;
    wire _2948;
    wire _2952;
    wire _2954;
    wire _2959;
    wire _2964;
    wire f_pkt_tx_req0;
    wire _4009;
    wire _2941;
    wire _2945;
    wire _2946;
    wire f_pkt_g0;
    wire [11:0] _6756;
    wire [7:0] _7811;
    wire _2943;
    wire _586;
    wire _2942;
    wire f_store_we;
    wire [7:0] _7813;
    wire [7:0] _7815;
    wire _2936;
    wire f_fetch_rd;
    wire [7:0] _7818;
    wire [7:0] _7878;
    reg [7:0] _7888;
    wire [127:0] _8009;
    wire [127:0] _587;
    wire [127:0] _698;
    wire _8012;
    wire [127:0] _8013;
    wire _8010;
    wire [127:0] _8014;
    wire [127:0] _588;
    reg [127:0] _2833;
    wire [127:0] _8018;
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
    reg [2:0] _1196;
    wire [2:0] f_adjage0;
    reg [2:0] _6296;
    wire [2:0] _6298;
    wire [15:0] _8058;
    wire _8054;
    wire [15:0] _8055;
    wire [15:0] _8051;
    wire _8047;
    wire _8048;
    wire [8:0] _743;
    wire _744;
    wire [5:0] _741;
    wire [5:0] _740;
    wire _742;
    reg [8:0] _8028;
    wire [8:0] _8019;
    wire [8:0] _8020;
    wire [8:0] _8022;
    wire [8:0] _590;
    reg [8:0] _8025;
    wire [8:0] _8029;
    wire [8:0] _591;
    wire [2:0] _737;
    wire _739;
    reg f_tick;
    wire _8049;
    wire [15:0] _8052;
    reg [2:0] _8040;
    wire [2:0] _8031;
    wire [2:0] _8032;
    wire [2:0] _8034;
    wire [2:0] _592;
    reg [2:0] _8037;
    wire [2:0] _8041;
    wire [2:0] f_ent_rst;
    wire _8044;
    wire [1:0] _719;
    wire _721;
    wire _722;
    wire _716;
    wire _595;
    wire _714;
    wire _717;
    wire f_pre_fix;
    wire _8045;
    wire [15:0] _8056;
    wire _8042;
    wire _8043;
    wire [15:0] _8059;
    wire [15:0] _8061;
    wire [15:0] _596;
    reg [15:0] _8064;
    wire [15:0] _8068;
    wire [15:0] _597;
    wire [1:0] _1293;
    reg [15:0] _1294;
    wire _1296;
    wire _1386;
    wire [1:0] _674;
    wire [3:0] _675;
    wire [7:0] _676;
    reg [7:0] _8084;
    wire [111:0] _1261;
    wire [7:0] f_chgmask3;
    wire [111:0] _1255;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8074;
    wire [7:0] _8075;
    wire [7:0] _8076;
    wire [7:0] f_watch;
    wire [7:0] _8071;
    wire [7:0] _8072;
    wire [7:0] _8077;
    wire _599;
    wire _8069;
    wire [7:0] _8078;
    reg [7:0] _8081;
    wire [7:0] _8085;
    wire [7:0] f_kept;
    wire [7:0] _677;
    reg [7:0] _670;
    reg [7:0] _667;
    wire [7:0] _671;
    wire [7:0] f_chg_now;
    reg [7:0] _8098;
    wire _8087;
    wire [7:0] _8089;
    wire _8086;
    wire [7:0] _8090;
    wire [7:0] _8092;
    wire [7:0] _601;
    reg [7:0] _8095;
    wire [7:0] _8099;
    wire [7:0] f_changed;
    wire [7:0] _673;
    wire [7:0] f_changed_all;
    wire [7:0] _1287;
    wire _1289;
    wire _1290;
    wire [7:0] f_chgmask1;
    wire _1286;
    wire _1291;
    wire [7:0] _1280;
    wire [7:0] _1278;
    wire [7:0] _604;
    reg [7:0] _651;
    reg [7:0] f_pins_s;
    wire [7:0] _1279;
    wire [7:0] _1281;
    wire _1283;
    wire [111:0] _1249;
    wire f_valid1;
    wire _1284;
    wire _1292;
    wire _1387;
    wire _1397;
    wire _1439;
    wire _1440;
    wire _1444;
    wire f_fire1;
    wire [1:0] _1794;
    wire [1:0] f_winner;
    reg [2:0] _6277;
    wire [2:0] f_a_rst;
    wire _8100;
    wire _641;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _8101;
    wire [15:0] _8117;
    wire [15:0] _8119;
    wire [15:0] _605;
    reg [15:0] _8122;
    wire [15:0] _8126;
    wire [15:0] f_clk0;
    wire [1:0] _3653;
    reg [15:0] _3654;
    wire [15:0] _3652;
    wire _3655;
    wire [63:0] _718;
    wire _3650;
    wire _3648;
    wire _3649;
    wire _3651;
    wire _3656;
    wire _3658;
    wire _3666;
    wire f_viol_now;
    wire [2:0] _8132;
    wire [2:0] _8135;
    wire _8128;
    wire [2:0] _8136;
    wire _8127;
    wire [2:0] _8139;
    wire [2:0] _8141;
    wire [2:0] _607;
    reg [2:0] _8144;
    wire [2:0] _8148;
    wire [2:0] f_beat;
    wire _8151;
    wire [127:0] _8152;
    wire _8149;
    wire [127:0] _8153;
    wire [127:0] _609;
    reg [127:0] _2821;
    wire [127:0] _8157;
    wire [127:0] _610;
    wire [511:0] f_rec;
    wire [111:0] _646;
    wire f_valid0;
    wire _661;
    wire _684;
    wire _1019;
    wire _1185;
    wire _1237;
    wire _1238;
    wire _1244;
    wire f_fire0;
    wire _1446;
    wire _1615;
    wire _1784;
    wire _8158;
    wire f_in_eval;
    wire _8159;
    wire _8160;
    wire _8167;
    wire _611;
    reg _3149;
    wire _3150;
    wire _5090;
    reg _3143;
    wire _3144;
    wire _613;
    wire _3145;
    wire f_stop_me;
    wire [1:0] _8192;
    wire [1:0] _8194;
    wire [1:0] _614;
    reg [1:0] _2810;
    wire [1:0] _8198;
    wire [1:0] _615;
    wire _2846;
    wire _2851;
    wire _617;
    wire _5167;
    wire _5169;
    wire _8200;
    wire _8210;
    wire _618;
    reg f_sweeping;
    wire _8223;
    wire _619;
    reg f_image_valid;
    wire _621;
    wire _2857;
    wire _2874;
    wire _2877;
    wire _2882;
    wire vdd;
    wire _623;
    wire _625;
    wire _8224;
    wire _8225;
    wire _626;
    reg _1036;
    wire f_slot;
    wire _2853;
    wire _2883;
    wire f_start_ok;
    wire [7:0] _8258;
    wire [7:0] _627;
    reg [7:0] _8261;
    wire [7:0] _628;
    wire _630;
    wire [1:0] _3477;
    wire [3:0] _3478;
    wire [7:0] _3479;
    wire [7:0] _632;
    wire [7:0] _3480;
    wire [7:0] _3481;
    wire [7:0] f_pout;
    wire _3485;
    wire [23:0] _634;
    wire [2:0] _3476;
    reg _3492;
    wire [7:0] _636;
    wire _3475;
    wire _3502;
    wire [7:0] _3587;
    wire [7:0] _8263;
    assign _2758 = 4'b0000;
    assign _2787 = 3'b000;
    assign _2788 = { f_slot,
                     _2787 };
    assign _2785 = 3'b001;
    assign _2786 = { f_slot,
                     _2785 };
    assign _2789 = _1868 ? _2788 : _2786;
    assign _2782 = 3'b010;
    assign _2783 = { f_slot,
                     _2782 };
    assign _2780 = 3'b011;
    assign _2781 = { f_slot,
                     _2780 };
    assign _2784 = _1930 ? _2783 : _2781;
    assign _2790 = _1902 ? _2789 : _2784;
    assign _2776 = 3'b100;
    assign _2777 = { f_slot,
                     _2776 };
    assign _2774 = 3'b101;
    assign _2775 = { f_slot,
                     _2774 };
    assign _2778 = _2006 ? _2777 : _2775;
    assign _2770 = _579[2:2];
    assign _2772 = { _2770,
                     _2785 };
    assign _2767 = _579[2:2];
    assign _2769 = { _2767,
                     _2782 };
    assign _2773 = _2278 ? _2772 : _2769;
    assign _2779 = _2030 ? _2778 : _2773;
    assign _2791 = _1977 ? _2790 : _2779;
    assign _2763 = _579[3:3];
    assign _2765 = { _2763,
                     _2785 };
    assign _2760 = _579[3:3];
    assign _2762 = { _2760,
                     _2782 };
    assign _2766 = _2636 ? _2765 : _2762;
    assign _2792 = _2394 ? _2791 : _2766;
    assign _2793 = _2756 ? _2792 : _2759;
    assign _2795 = _60 ? _2758 : _2793;
    assign _1 = _2795;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2759 <= _2758;
        else
            _2759 <= _1;
    end
    assign _2753 = 1'b0;
    assign _2796 = 1'b1;
    assign _2755 = ~ _2754;
    assign _2743 = _579[3:3];
    assign _2742 = _579[0:0];
    assign _2744 = _2742 ^ _2743;
    assign _2745 = _630 & _2744;
    assign _2746 = ~ _2745;
    assign _2738 = _579[3:3];
    assign _2737 = _579[1:1];
    assign _2739 = _2737 ^ _2738;
    assign _2740 = _630 & _2739;
    assign _2741 = ~ _2740;
    assign _2747 = _516 ? _2746 : _2741;
    assign _2748 = ~ _2747;
    assign _2734 = _496 & _512;
    assign _2735 = ~ _2734;
    assign _2736 = _2733 & _2735;
    assign _2749 = _2736 & _2748;
    assign _2631 = _579[3:3];
    assign _2630 = _579[0:0];
    assign _2632 = _2630 ^ _2631;
    assign _2633 = _630 & _2632;
    assign _2634 = ~ _2633;
    assign _2635 = ~ _2634;
    assign _2626 = ~ _512;
    assign _2627 = _496 & _2626;
    assign _2628 = ~ _2627;
    assign _2629 = _2625 & _2628;
    assign _2636 = _2629 & _2635;
    assign _2750 = _2636 | _2749;
    assign _2385 = _579[2:2];
    assign _2384 = _579[0:0];
    assign _2386 = _2384 ^ _2385;
    assign _2387 = _630 & _2386;
    assign _2388 = ~ _2387;
    assign _2380 = _579[2:2];
    assign _2379 = _579[1:1];
    assign _2381 = _2379 ^ _2380;
    assign _2382 = _630 & _2381;
    assign _2383 = ~ _2382;
    assign _2389 = _516 ? _2388 : _2383;
    assign _2390 = ~ _2389;
    assign _2376 = _584 & _582;
    assign _2377 = ~ _2376;
    assign _2378 = _2375 & _2377;
    assign _2391 = _2378 & _2390;
    assign _2273 = _579[2:2];
    assign _2272 = _579[0:0];
    assign _2274 = _2272 ^ _2273;
    assign _2275 = _630 & _2274;
    assign _2276 = ~ _2275;
    assign _2277 = ~ _2276;
    assign _2268 = ~ _582;
    assign _2269 = _584 & _2268;
    assign _2270 = ~ _2269;
    assign _2271 = _2267 & _2270;
    assign _2278 = _2271 & _2277;
    assign _2392 = _2278 | _2391;
    assign _2025 = 2'b11;
    assign _2026 = _1873 == _2025;
    assign _2024 = f_tb_home | f_tb_addr;
    assign _2027 = _2024 & _2026;
    assign _2028 = ~ _2027;
    assign _2022 = ~ _2021;
    assign _2023 = _2017 & _2022;
    assign _2029 = _2023 & _2028;
    assign _2000 = _579[3:3];
    assign _2001 = _2000 ^ f_slot;
    assign _2002 = _630 & _2001;
    assign _2003 = ~ _2002;
    assign _2004 = ~ _2003;
    assign _1997 = 3'b111;
    assign _1998 = f_lane_cmd == _1997;
    assign _1999 = _1784 & _1998;
    assign _2005 = _1999 & _2004;
    assign _1990 = _579[3:3];
    assign _1991 = _1990 ^ f_slot;
    assign _1992 = _630 & _1991;
    assign _1993 = ~ _1992;
    assign _1994 = ~ _1993;
    assign _1987 = 3'b110;
    assign _1988 = f_lane_cmd == _1987;
    assign _1989 = _1784 & _1988;
    assign _1995 = _1989 & _1994;
    assign _1981 = _579[3:3];
    assign _1982 = _1981 ^ f_slot;
    assign _1983 = _630 & _1982;
    assign _1984 = ~ _1983;
    assign _1985 = ~ _1984;
    assign _1979 = f_lane_cmd == _2774;
    assign _1980 = _1784 & _1979;
    assign _1986 = _1980 & _1985;
    assign _1996 = _1986 | _1995;
    assign _2006 = _1996 | _2005;
    assign _2030 = _2006 | _2029;
    assign _2393 = _2030 | _2392;
    assign _1968 = _579[2:2];
    assign _1969 = _1968 ^ f_slot;
    assign _1970 = _630 & _1969;
    assign _1971 = ~ _1970;
    assign _1972 = ~ _1971;
    assign _1966 = f_lane_cmd == _2780;
    assign _1967 = _1784 & _1966;
    assign _1973 = _1967 & _1972;
    assign _1958 = _579[2:2];
    assign _1959 = _1958 ^ f_slot;
    assign _1960 = _630 & _1959;
    assign _1961 = ~ _1960;
    assign _1962 = ~ _1961;
    assign _1956 = f_lane_cmd == _2782;
    assign _1957 = _1784 & _1956;
    assign _1963 = _1957 & _1962;
    assign _1949 = _579[2:2];
    assign _1950 = _1949 ^ f_slot;
    assign _1951 = _630 & _1950;
    assign _1952 = ~ _1951;
    assign _1953 = ~ _1952;
    assign _1947 = f_lane_cmd == _2785;
    assign _1948 = _1784 & _1947;
    assign _1954 = _1948 & _1953;
    assign _1964 = _1954 | _1963;
    assign _1974 = _1964 | _1973;
    assign _1940 = _579[2:2];
    assign _1941 = _1940 ^ f_slot;
    assign _1942 = _630 & _1941;
    assign _1943 = ~ _1942;
    assign _1944 = ~ _1943;
    assign _1934 = _579[3:3];
    assign _1935 = _1934 ^ f_slot;
    assign _1936 = _630 & _1935;
    assign _1937 = ~ _1936;
    assign _1938 = ~ _1937;
    assign _1932 = f_lane_cmd == _2776;
    assign _1933 = _1784 & _1932;
    assign _1939 = _1933 & _1938;
    assign _1945 = _1939 & _1944;
    assign _1975 = _1945 | _1974;
    assign _1927 = 2'b01;
    assign _1928 = _218 == _1927;
    assign _1929 = ~ _1928;
    assign _1925 = ~ _1048;
    assign _1926 = _1924 & _1925;
    assign _1930 = _1926 & _1929;
    assign _1976 = _1930 | _1975;
    assign _1900 = ~ _1040;
    assign _1898 = ~ f_tb_load;
    assign _1881 = f_act_en & _1880;
    assign _1899 = _1881 & _1898;
    assign _1901 = _1899 & _1900;
    assign _1865 = 8'b00000000;
    assign _1863 = ~ _1862;
    assign _1853 = _1803 | _1852;
    assign _1864 = _1853 & _1863;
    assign _1866 = _1864 == _1865;
    assign _1867 = ~ _1866;
    assign _1789 = f_act_en & f_drive;
    assign _1868 = _1789 & _1867;
    assign _1902 = _1868 | _1901;
    assign _1977 = _1902 | _1976;
    assign _2394 = _1977 | _2393;
    assign _2751 = _2394 | _2750;
    assign _2756 = _2751 & _2755;
    assign _2797 = _2756 ? _2796 : _2754;
    assign _2799 = _60 ? _2753 : _2797;
    assign _3 = _2799;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2754 <= _2753;
        else
            _2754 <= _3;
    end
    assign _2806 = f_slot ? _315 : _2805;
    assign _2800 = { _630,
                     _630 };
    assign _2801 = { _2800,
                     _2800 };
    assign _2802 = { _2801,
                     _2800 };
    assign _2807 = _2802 & _2806;
    assign _2811 = f_slot ? _615 : _2810;
    assign _2813 = _2811 == _1927;
    assign _2814 = _630 & _2813;
    assign _2834 = f_slot ? _589 : _2833;
    assign _2830 = f_slot ? _277 : _2829;
    assign _2826 = f_slot ? _275 : _2825;
    assign _2822 = f_slot ? _610 : _2821;
    assign _2835 = { _2822,
                     _2826,
                     _2830,
                     _2834 };
    assign _2836 = _2835[63:0];
    assign _2837 = _2836[60:60];
    assign _2816 = 2'b10;
    assign _2815 = f_slot ? _615 : _2810;
    assign _2817 = _2815 == _2816;
    assign _2818 = _630 & _2817;
    assign _2838 = _2818 & _2837;
    assign _2839 = _630 & _76;
    assign _2841 = 2'b00;
    assign _2840 = f_slot ? _615 : _2810;
    assign _2842 = _2840 == _2841;
    assign _2843 = ~ _2842;
    assign _2844 = _630 & _2843;
    assign _2852 = ~ _2851;
    assign _3039 = 4'b0001;
    assign _3040 = _3034 + _3039;
    assign _3035 = 4'b1111;
    assign _3036 = _3034 == _3035;
    assign _3037 = ~ _3036;
    assign _3038 = f_tb_lost & _3037;
    assign _3041 = _3038 ? _3040 : _3034;
    assign _3043 = _2890 ? _2758 : _3041;
    assign _11 = _3043;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3034 <= _2758;
        else
            _3034 <= _11;
    end
    assign _3030 = ~ f_tb_acc;
    assign f_tb_lost = _2893 & _3030;
    assign _3048 = ~ f_tb_ok;
    assign _3044 = f_tb_load & _2021;
    assign _3049 = _3044 & _3048;
    assign _3050 = _3049 | f_tb_lost;
    assign _3055 = _3050 ? _2796 : _3053;
    assign _3057 = _2890 ? _2753 : _3055;
    assign _13 = _3057;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3053 <= _2753;
        else
            _3053 <= _13;
    end
    assign _3092 = tr_full ? _2796 : _3090;
    assign _3093 = _3087 ? _3092 : _3090;
    assign _3095 = _2883 ? _2753 : _3093;
    assign _15 = _3095;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3090 <= _2753;
        else
            _3090 <= _15;
    end
    assign _3105 = f_slot ? _3104 : _269;
    assign _3106 = { _3007,
                     _2967 };
    assign _3133 = _3109 ? _3132 : _3112;
    assign _23 = _3133;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3112 <= _1865;
        else
            _3112 <= _23;
    end
    assign _3209 = _3207 ? _2785 : _3180;
    assign _3179 = f_lane0_out ? _2776 : _2782;
    assign _3180 = _3173 ? _3179 : _3176;
    assign _3210 = _2306 ? _3209 : _3180;
    assign _3212 = _2333 ? _2787 : _3210;
    assign _3214 = _3158 ? _2787 : _3212;
    assign _26 = _3214;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3176 <= _2787;
        else
            _3176 <= _26;
    end
    assign _3288 = { _1095,
                     _1103,
                     _1111,
                     _1119,
                     gnd,
                     _3176 };
    assign _3281 = _3279 ? _2785 : _3252;
    assign _3251 = f_lane1_out ? _2776 : _2782;
    assign _3252 = _3245 ? _3251 : _3248;
    assign _3282 = _2664 ? _3281 : _3252;
    assign _3284 = _2691 ? _2787 : _3282;
    assign _3286 = _3230 ? _2787 : _3284;
    assign _27 = _3286;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3248 <= _2787;
        else
            _3248 <= _27;
    end
    assign _3287 = { _1129,
                     _1137,
                     _1155,
                     _1172,
                     gnd,
                     _3248 };
    assign _3289 = { _3287,
                     _3288 };
    assign _3329 = 8'b00000001;
    assign _3330 = _3324 + _3329;
    assign _3325 = 8'b11111111;
    assign _3326 = _3324 == _3325;
    assign _3327 = ~ _3326;
    assign _3318 = ~ g_rx_push_0;
    assign _3315 = _2365 == _2787;
    assign _3316 = ~ _3315;
    assign _3312 = _2032 | _1095;
    assign _3309 = ~ _2346;
    assign _3310 = _3158 & _3309;
    assign _3311 = _3310 & _582;
    assign _3313 = _3311 & _3312;
    assign _3317 = _3313 & _3316;
    assign _3319 = _3317 & _3318;
    assign _3308 = _3304 & _3307;
    assign _3320 = _3308 | _3319;
    assign _3321 = _3320 | _68;
    assign _3328 = _3321 & _3327;
    assign _3331 = _3328 ? _3330 : _3324;
    assign _3333 = _34 ? _1865 : _3331;
    assign _29 = _3333;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3324 <= _1865;
        else
            _3324 <= _29;
    end
    assign _3381 = _3375 + _3329;
    assign _3377 = _3375 == _3325;
    assign _3378 = ~ _3377;
    assign _3369 = ~ g_rx_push;
    assign _3366 = _2723 == _2787;
    assign _3367 = ~ _3366;
    assign _3363 = _2396 | _1129;
    assign _3360 = ~ _2704;
    assign _3361 = _3230 & _3360;
    assign _3362 = _3361 & _512;
    assign _3364 = _3362 & _3363;
    assign _3368 = _3364 & _3367;
    assign _3370 = _3368 & _3369;
    assign _3307 = _516 ? _3306 : _1044;
    assign _3358 = _3355 & _3307;
    assign _3359 = _3357 | _3358;
    assign _3371 = _3359 | _3370;
    assign _3372 = _3371 | _67;
    assign _3379 = _3372 & _3378;
    assign _3382 = _3379 ? _3381 : _3375;
    assign _3384 = _34 ? _1865 : _3382;
    assign _30 = _3384;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3375 <= _1865;
        else
            _3375 <= _30;
    end
    assign _3411 = _3405 + _3329;
    assign _3407 = _3405 == _3325;
    assign _3408 = ~ _3407;
    assign _3401 = _3398 & _1044;
    assign _3402 = _3400 | _3401;
    assign _3409 = _3402 & _3408;
    assign _3412 = _3409 ? _3411 : _3405;
    assign _3414 = _34 ? _1865 : _3412;
    assign _31 = _3414;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3405 <= _1865;
        else
            _3405 <= _31;
    end
    assign _3426 = _3420 + _3329;
    assign _3422 = _3420 == _3325;
    assign _3423 = ~ _3422;
    assign _3424 = _3417 & _3423;
    assign _3427 = _3424 ? _3426 : _3420;
    assign _3429 = _34 ? _1865 : _3427;
    assign _32 = _3429;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3420 <= _1865;
        else
            _3420 <= _32;
    end
    assign _3470 = _3464 + _3329;
    assign _3466 = _3464 == _3325;
    assign _3467 = ~ _3466;
    assign _3461 = f_cov_drop | _3460;
    assign _3468 = _3461 & _3467;
    assign _3471 = _3468 ? _3470 : _3464;
    assign _34 = host_drop_clear;
    assign _3473 = _34 ? _1865 : _3471;
    assign _35 = _3473;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3464 <= _1865;
        else
            _3464 <= _35;
    end
    assign _3474 = { _3464,
                     _3420,
                     _3405,
                     _3375,
                     _3324 };
    assign _3634 = _179 == _1865;
    assign _3635 = ~ _3634;
    assign _3632 = _218 == _1927;
    assign _3636 = _3632 & _3635;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3626 <= _1865;
        else
            _3626 <= _184;
    end
    assign _3617 = _184 & _37;
    assign _3618 = ~ _3617;
    assign _3619 = f_poe & _3618;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3622 <= _1865;
        else
            _3622 <= _3619;
    end
    assign _3604 = ~ _184;
    assign _37 = _3587;
    assign _3605 = _37 & _3604;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3608 <= _1865;
        else
            _3608 <= _3605;
    end
    assign _3623 = _3608 & _3622;
    assign _3627 = _3623 & _3626;
    assign _3629 = _3627 == _1865;
    assign _3630 = ~ _3629;
    assign _3601 = _2776 < f_beat;
    assign _3602 = f_in_fetch & _3601;
    assign _3599 = _615 == _2025;
    assign _3603 = _3599 | _3602;
    assign _3595 = f_rx_used < f_rx_rc;
    assign _3593 = 6'b100000;
    assign _3594 = _3593 < f_rx_used;
    assign _3596 = _3594 | _3595;
    assign _3592 = _3593 < _518;
    assign _3597 = _3592 | _3596;
    assign f_trip_now = { _3597,
                          _3603,
                          _3630,
                          _3636 };
    assign _3638 = trip_r | f_trip_now;
    assign _3640 = _60 ? _2758 : _3638;
    assign _38 = _3640;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            trip_r <= _2758;
        else
            trip_r <= _38;
    end
    assign _3673 = 32'b00000000000000000000000000000000;
    assign _3849 = 32'b00000000010000000000000000000111;
    assign _3847 = _3843[31:31];
    assign _3850 = _3847 ? _3849 : _3673;
    assign _3839 = _3835[31:31];
    assign _3842 = _3839 ? _3849 : _3673;
    assign _3831 = _3827[31:31];
    assign _3834 = _3831 ? _3849 : _3673;
    assign _3823 = _3819[31:31];
    assign _3826 = _3823 ? _3849 : _3673;
    assign _3815 = _3811[31:31];
    assign _3818 = _3815 ? _3849 : _3673;
    assign _3807 = _3803[31:31];
    assign _3810 = _3807 ? _3849 : _3673;
    assign _3799 = _3795[31:31];
    assign _3802 = _3799 ? _3849 : _3673;
    assign _3791 = _3787[31:31];
    assign _3794 = _3791 ? _3849 : _3673;
    assign _3783 = _3779[31:31];
    assign _3786 = _3783 ? _3849 : _3673;
    assign _3775 = _3771[31:31];
    assign _3778 = _3775 ? _3849 : _3673;
    assign _3767 = _3763[31:31];
    assign _3770 = _3767 ? _3849 : _3673;
    assign _3759 = _3755[31:31];
    assign _3762 = _3759 ? _3849 : _3673;
    assign _3751 = _3747[31:31];
    assign _3754 = _3751 ? _3849 : _3673;
    assign _3743 = _3739[31:31];
    assign _3746 = _3743 ? _3849 : _3673;
    assign _3735 = _3731[31:31];
    assign _3738 = _3735 ? _3849 : _3673;
    assign _3727 = _3723[31:31];
    assign _3730 = _3727 ? _3849 : _3673;
    assign _3719 = _3715[31:31];
    assign _3722 = _3719 ? _3849 : _3673;
    assign _3711 = _3707[31:31];
    assign _3714 = _3711 ? _3849 : _3673;
    assign _3703 = _3699[31:31];
    assign _3706 = _3703 ? _3849 : _3673;
    assign _3695 = _3691[31:31];
    assign _3698 = _3695 ? _3849 : _3673;
    assign _3689 = 12'b000000000000;
    assign _3687 = _156[7:0];
    assign _3686 = _156[15:10];
    assign _3684 = { _3647,
                     _3647 };
    assign _3685 = _3683 & _3684;
    assign _3688 = { _3647,
                     _3670,
                     _3680,
                     _3685,
                     _3686,
                     _3687 };
    assign _3690 = { _3688,
                     _3689 };
    assign _3691 = _3674 ^ _3690;
    assign _3692 = _3691[30:0];
    assign _3694 = { _3692,
                     _2753 };
    assign _3699 = _3694 ^ _3698;
    assign _3700 = _3699[30:0];
    assign _3702 = { _3700,
                     _2753 };
    assign _3707 = _3702 ^ _3706;
    assign _3708 = _3707[30:0];
    assign _3710 = { _3708,
                     _2753 };
    assign _3715 = _3710 ^ _3714;
    assign _3716 = _3715[30:0];
    assign _3718 = { _3716,
                     _2753 };
    assign _3723 = _3718 ^ _3722;
    assign _3724 = _3723[30:0];
    assign _3726 = { _3724,
                     _2753 };
    assign _3731 = _3726 ^ _3730;
    assign _3732 = _3731[30:0];
    assign _3734 = { _3732,
                     _2753 };
    assign _3739 = _3734 ^ _3738;
    assign _3740 = _3739[30:0];
    assign _3742 = { _3740,
                     _2753 };
    assign _3747 = _3742 ^ _3746;
    assign _3748 = _3747[30:0];
    assign _3750 = { _3748,
                     _2753 };
    assign _3755 = _3750 ^ _3754;
    assign _3756 = _3755[30:0];
    assign _3758 = { _3756,
                     _2753 };
    assign _3763 = _3758 ^ _3762;
    assign _3764 = _3763[30:0];
    assign _3766 = { _3764,
                     _2753 };
    assign _3771 = _3766 ^ _3770;
    assign _3772 = _3771[30:0];
    assign _3774 = { _3772,
                     _2753 };
    assign _3779 = _3774 ^ _3778;
    assign _3780 = _3779[30:0];
    assign _3782 = { _3780,
                     _2753 };
    assign _3787 = _3782 ^ _3786;
    assign _3788 = _3787[30:0];
    assign _3790 = { _3788,
                     _2753 };
    assign _3795 = _3790 ^ _3794;
    assign _3796 = _3795[30:0];
    assign _3798 = { _3796,
                     _2753 };
    assign _3803 = _3798 ^ _3802;
    assign _3804 = _3803[30:0];
    assign _3806 = { _3804,
                     _2753 };
    assign _3811 = _3806 ^ _3810;
    assign _3812 = _3811[30:0];
    assign _3814 = { _3812,
                     _2753 };
    assign _3819 = _3814 ^ _3818;
    assign _3820 = _3819[30:0];
    assign _3822 = { _3820,
                     _2753 };
    assign _3827 = _3822 ^ _3826;
    assign _3828 = _3827[30:0];
    assign _3830 = { _3828,
                     _2753 };
    assign _3835 = _3830 ^ _3834;
    assign _3836 = _3835[30:0];
    assign _3838 = { _3836,
                     _2753 };
    assign _3843 = _3838 ^ _3842;
    assign _3844 = _3843[30:0];
    assign _3846 = { _3844,
                     _2753 };
    assign _3851 = _3846 ^ _3850;
    assign _3671 = _3647 | _3670;
    assign _3852 = _3671 ? _3851 : _3674;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3643 <= _2753;
        else
            _3643 <= f_start_ok;
    end
    assign _3644 = f_start_ok | _3643;
    assign _3854 = _3644 ? _3673 : _3852;
    assign _40 = _3854;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3674 <= _3673;
        else
            _3674 <= _40;
    end
    assign _2613 = _2583 & _2612;
    assign _2625 = _2613 & _2624;
    assign _2255 = _2225 & _2254;
    assign _2267 = _2255 & _2266;
    assign _3860 = _2267 | _2625;
    assign _3859 = _3858 & f_tx_empty;
    assign _3861 = _3859 | _3860;
    assign _3866 = _3861 ? _2796 : _3864;
    assign _3868 = _60 ? _2753 : _3866;
    assign _42 = _3868;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3864 <= _2753;
        else
            _3864 <= _42;
    end
    assign _3884 = _3858 & _3883;
    assign _3889 = _3884 ? _2796 : _3887;
    assign _3891 = _60 ? _2753 : _3889;
    assign _44 = _3891;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3887 <= _2753;
        else
            _3887 <= _44;
    end
    assign _3892 = { _2993,
                     _2953 };
    assign _3968 = _3964 ? _3956 : _3967;
    assign _3970 = _60 ? _2787 : _3968;
    assign _49 = _3970;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3967 <= _2787;
        else
            _3967 <= _49;
    end
    assign _3963 = ~ _3962;
    assign _3953 = _3897 ? _2785 : _2782;
    assign _3950 = _3920 ? _2780 : _2776;
    assign _3954 = _3915 ? _3953 : _3950;
    assign _3946 = _3932 ? _2774 : _1987;
    assign _3947 = _3934 ? _3946 : _1997;
    assign _3955 = _3928 ? _3954 : _3947;
    assign _3933 = _346 & _516;
    assign _3929 = _586 | _88;
    assign _3930 = _3929 | _54;
    assign _3931 = _3930 | _331;
    assign _3932 = f_sweeping & _3931;
    assign _3934 = _3932 | _3933;
    assign _3940 = _3934 | _3939;
    assign _3922 = _200 & _198;
    assign _3923 = ~ _3922;
    assign _3921 = f_image_valid & _2873;
    assign _3924 = _3921 & _3923;
    assign _3925 = ~ _3924;
    assign _3926 = _621 & _3925;
    assign _3918 = _52[1:1];
    assign _3919 = _3918 & _2993;
    assign _52 = host_lane_we;
    assign _3916 = _52[0:0];
    assign _3917 = _3916 & _2953;
    assign _3920 = _3917 | _3919;
    assign _3927 = _3920 | _3926;
    assign _3909 = _88 | _54;
    assign _3913 = _3909 & f_tw_v;
    assign _3905 = f_s1_v | f_s2_v;
    assign _3906 = _3905 | f_wt_v;
    assign _3901 = _88 & _2851;
    assign _3907 = _3901 & _3906;
    assign _3899 = ~ _2851;
    assign _54 = host_cov_re;
    assign _3898 = _88 | _54;
    assign _3900 = _3898 & _3899;
    assign _3908 = _3900 | _3907;
    assign _3914 = _3908 | _3913;
    assign _3896 = ~ _2851;
    assign _56 = host_two_we;
    assign _58 = host_tbl_we;
    assign _3893 = _586 | _450;
    assign _3894 = _3893 | _58;
    assign _3895 = _3894 | _56;
    assign _3897 = _3895 & _3896;
    assign _3915 = _3897 | _3914;
    assign _3928 = _3915 | _3927;
    assign _3941 = _3928 | _3940;
    assign _3956 = _3941 ? _3955 : _2787;
    assign _3958 = _3956 == _2787;
    assign _3959 = ~ _3958;
    assign _3964 = _3959 & _3963;
    assign _3972 = _3964 ? _2796 : _3962;
    assign _60 = host_err_clear;
    assign _3974 = _60 ? _2753 : _3972;
    assign _61 = _3974;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3962 <= _2753;
        else
            _3962 <= _61;
    end
    assign _3982 = _2883 ? _2753 : _3980;
    assign _3459 = ~ _110;
    assign _3458 = _3073 & tr_full;
    assign _3460 = _3458 & _3459;
    assign _3456 = ~ _3455;
    assign f_cov_drop = _3449 & _3456;
    assign _3975 = f_cov_drop | _3460;
    assign _3980 = _3975 ? _2796 : _3978;
    assign _3983 = f_start_ok ? _3982 : _3980;
    assign _63 = _3983;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3978 <= _2753;
        else
            _3978 <= _63;
    end
    assign _3990 = _2883 ? _2753 : _3988;
    assign _3417 = _390 & _3416;
    assign _3988 = _3417 ? _2796 : _3986;
    assign _3991 = f_start_ok ? _3990 : _3988;
    assign _65 = _3991;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3986 <= _2753;
        else
            _3986 <= _65;
    end
    assign _4030 = _2883 ? _2753 : _4028;
    assign _4004 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4004;
    assign _67 = f_pkt_drop1;
    assign _4015 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4015;
    assign _68 = f_pkt_drop0;
    assign _4022 = _68 | _67;
    assign _4020 = _517 & _3306;
    assign _3399 = ~ _3398;
    assign _3392 = f_eng_wait & f_eng_push;
    assign _3400 = _3392 & _3399;
    assign _3356 = ~ _3355;
    assign _3352 = _3336 & _3351;
    assign _3357 = _3352 & _3356;
    assign _4017 = _3357 | _3400;
    assign _69 = _4017;
    assign _4018 = f_rx_push & _1044;
    assign _4019 = _4018 | _69;
    assign _4021 = _4019 | _4020;
    assign _4023 = _4021 | _4022;
    assign _4028 = _4023 ? _2796 : _4026;
    assign _4031 = f_start_ok ? _4030 : _4028;
    assign _70 = _4031;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4026 <= _2753;
        else
            _4026 <= _70;
    end
    assign _4042 = _2883 ? _2753 : _4040;
    assign _4032 = _718[61:61];
    assign _4033 = f_entry_now & _4032;
    assign _4038 = _4033 ? _2796 : _4036;
    assign _74 = host_irq_ack;
    assign _4040 = _74 ? _2753 : _4038;
    assign _4043 = f_start_ok ? _4042 : _4040;
    assign _75 = _4043;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4036 <= _2753;
        else
            _4036 <= _75;
    end
    assign _4084 = _630 & _76;
    assign _4065 = ~ f_slot;
    assign _4053 = f_policy == _2025;
    assign _4055 = _4053 ? _2796 : _77;
    assign _4051 = f_policy == _2841;
    assign _4057 = _4051 ? _2796 : _4055;
    assign _4058 = f_viol_now ? _4057 : _77;
    assign _4059 = _1784 ? _77 : _4058;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4046 <= _2753;
        else
            if (f_slot)
                _4046 <= _78;
    end
    assign _76 = _4046;
    assign _4047 = f_slot ? _76 : _79;
    assign _77 = _4047;
    assign _4049 = _615 == _2816;
    assign _4060 = _4049 ? _4059 : _77;
    assign _4062 = f_start_ok ? _2753 : _4060;
    assign _78 = _4062;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4066 <= _2753;
        else
            if (_4065)
                _4066 <= _78;
    end
    assign _79 = _4066;
    assign _4081 = ~ _4080;
    assign _81 = host_tx_wm;
    assign _4074 = { gnd,
                     _81 };
    assign _4075 = _4074 < _518;
    assign _4076 = ~ _4075;
    assign _83 = host_tx_wm_en;
    assign _4077 = _83 & _4076;
    assign _4069 = 5'b00001;
    assign _4067 = 5'b00000;
    assign _85 = host_rx_wm;
    assign _4068 = _85 == _4067;
    assign _4070 = _4068 ? _4069 : _85;
    assign _4071 = { gnd,
                     _4070 };
    assign _4072 = f_rx_rc < _4071;
    assign _4073 = ~ _4072;
    assign _4078 = _4073 | _4077;
    assign _4082 = _4078 | _4081;
    assign _4083 = _4082 | _79;
    assign _4085 = _4083 | _4084;
    assign _4086 = _4085 | _4036;
    assign _4250 = ~ f_tw_v;
    assign _4248 = ~ f_host_cov_we;
    assign _4247 = ~ f_s2_v;
    assign _4249 = _4247 & _4248;
    assign _4251 = _4249 & _4250;
    assign _4239 = ~ f_sweeping;
    assign _4237 = ~ f_tw_v;
    assign _4235 = ~ f_wt_v;
    assign _4233 = ~ f_s1_v;
    assign _4231 = ~ f_s2_v;
    assign _88 = host_cov_we;
    assign _4230 = _88 & _2851;
    assign _4232 = _4230 & _4231;
    assign _4234 = _4232 & _4233;
    assign _4236 = _4234 & _4235;
    assign _4238 = _4236 & _4237;
    assign f_host_cov_we = _4238 & _4239;
    assign _4241 = f_s2_v | f_host_cov_we;
    assign _4242 = _4241 | f_tw_v;
    assign _4088 = 24'b000000000000000000000000;
    assign _4091 = f_tr_first ? _4088 : f_tr_gap;
    assign _4092 = _3087 ? _4091 : _4089;
    assign _89 = _4092;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4089 <= _4088;
        else
            _4089 <= _89;
    end
    assign _4228 = { _4089,
                     _667 };
    assign _4222 = _119[11:0];
    assign _4219 = _4212 < _4209;
    assign _4220 = f_s2_two & _4219;
    assign _4221 = _4220 ? _4209 : _4212;
    assign _4223 = _4221 < _4222;
    assign _4224 = _4223 ? _4222 : _4221;
    assign _4225 = _4205 ? _4221 : _4224;
    assign _4134 = 12'b111111111111;
    assign _4131 = _4129[11:0];
    assign _4128 = 13'b0000000000000;
    assign _4125 = 10'b0000000000;
    assign _4126 = { _4125,
                     _4122 };
    assign _4127 = _4118 - _4126;
    assign _4097 = f_wt_d[2:0];
    assign _4098 = _3453 ? _4097 : _4093;
    assign _90 = _4098;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4122 <= _2787;
        else
            _4122 <= _90;
    end
    assign _4123 = { _4125,
                     _4122 };
    assign _4106 = f_wt_d[16:4];
    assign _4104 = 13'b1111111111111;
    assign _4103 = _4101[12:0];
    assign _4099 = 16'b0001111111111111;
    assign _4102 = _4099 < _4101;
    assign _4105 = _4102 ? _4104 : _4103;
    assign _4107 = _3453 ? _4106 : _4105;
    assign _91 = _4107;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4118 <= _4128;
        else
            _4118 <= _91;
    end
    assign _4124 = _4118 < _4123;
    assign _4129 = _4124 ? _4128 : _4127;
    assign _4115 = 13'b0111111111111;
    assign _4130 = _4115 < _4129;
    assign _4133 = _4130 ? _4134 : _4131;
    assign _4110 = f_wt_d[3:3];
    assign _4108 = 16'b1111111111111111;
    assign _4109 = _4101 == _4108;
    assign _4111 = _3453 ? _4110 : _4109;
    assign _92 = _4111;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4114 <= _2753;
        else
            _4114 <= _92;
    end
    assign _4135 = _4114 ? _4134 : _4133;
    assign _93 = _4135;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4212 <= _3689;
        else
            _4212 <= _93;
    end
    assign _4138 = _4101[11:0];
    assign _4136 = 16'b0000111111111111;
    assign _4137 = _4136 < _4101;
    assign _4140 = _4137 ? _4134 : _4138;
    assign _94 = _4140;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4209 <= _3689;
        else
            _4209 <= _94;
    end
    assign _4213 = _4209 < _4212;
    assign _4214 = f_s2_two & _4213;
    assign _4215 = _4214 ? _4209 : _4212;
    assign _4206 = _119[23:12];
    assign _4216 = _4206 < _4215;
    assign _4217 = _4216 ? _4206 : _4215;
    assign _4205 = _4189 == _1865;
    assign _4218 = _4205 ? _4215 : _4217;
    assign _4201 = _4199[7:0];
    assign _95 = _3442;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s2_two <= _2753;
        else
            f_s2_two <= _95;
    end
    assign _4197 = f_s2_two ? _2816 : _1927;
    assign _4191 = 7'b0000000;
    assign _4198 = { _4191,
                     _4197 };
    assign _4189 = _119[31:24];
    assign _4190 = { gnd,
                     _4189 };
    assign _4199 = _4190 + _4198;
    assign _4200 = _4199[8:8];
    assign _4203 = _4200 ? _3325 : _4201;
    assign _4226 = { _4203,
                     _4218,
                     _4225 };
    assign _97 = host_cov_wdata;
    assign _4227 = f_s2_v ? _4226 : _97;
    assign _4229 = f_tw_v ? _4228 : _4227;
    always @(posedge _625) begin
        if (_4242)
            _4243[_4188] <= _4229;
    end
    assign _98 = _3098;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4187 <= _1865;
        else
            _4187 <= _98;
    end
    assign _99 = f_s1_addr;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s2_addr <= _1865;
        else
            f_s2_addr <= _99;
    end
    assign _101 = host_cov_addr;
    assign _4180 = f_s1_v ? f_s1_addr : _101;
    assign _4156 = ~ f_s1_v;
    assign _4152 = ~ _3453;
    assign _4153 = f_wt_v & _4152;
    assign _3451 = ~ f_wt_v;
    assign _3454 = _3451 | _3453;
    assign _103 = host_cov_wait;
    assign _3448 = f_s1_v | f_wt_v;
    assign _4095 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _4093 = f_adjage0;
        1:
            _4093 = f_adjage1;
        2:
            _4093 = f_adjage2;
        default:
            _4093 = f_adjage3;
        endcase
    end
    assign _4147 = _4101 == _4108;
    assign _4143 = _4101[12:0];
    always @* begin
        case (f_winner)
        0:
            _4100 = _685;
        1:
            _4100 = _1293;
        2:
            _4100 = _1462;
        default:
            _4100 = _1631;
        endcase
    end
    always @* begin
        case (_4100)
        0:
            _4101 = f_clk0;
        1:
            _4101 = _597;
        2:
            _4101 = _273;
        default:
            _4101 = _273;
        endcase
    end
    assign _4142 = _4099 < _4101;
    assign _4145 = _4142 ? _4104 : _4143;
    assign _4148 = { f_cov_addr,
                     _4145,
                     _4147,
                     _4093 };
    assign _4149 = _3455 ? _4148 : f_wt_d;
    assign _104 = _4149;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_wt_d <= _4095;
        else
            f_wt_d <= _104;
    end
    assign _4150 = f_wt_d[24:17];
    assign _3452 = ~ f_s1_v;
    assign _3453 = f_wt_v & _3452;
    assign _4151 = _3453 ? _4150 : f_cov_addr;
    assign _105 = _4151;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s1_addr <= _1865;
        else
            f_s1_addr <= _105;
    end
    assign f_cov_addr = { _315,
                          f_winner };
    assign _3441 = f_cov_addr == f_s1_addr;
    assign _3436 = f_cov_fire & f_s1_v;
    assign _3442 = _3436 & _3441;
    assign _3443 = ~ _3442;
    assign _3444 = f_cov_fire & _3443;
    assign _3449 = _3444 & _3448;
    assign _3450 = _3449 & _103;
    assign _3455 = _3450 & _3454;
    assign _4154 = _3455 | _4153;
    assign _106 = _4154;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_wt_v <= _2753;
        else
            f_wt_v <= _106;
    end
    assign _3431 = ~ f_tr_on;
    assign _3430 = _1784 & _198;
    assign f_cov_fire = _3430 & _3431;
    assign _4155 = f_cov_fire | f_wt_v;
    assign _4157 = _4155 & _4156;
    assign _107 = _4157;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s1_v <= _2753;
        else
            f_s1_v <= _107;
    end
    assign _108 = f_s1_v;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_s2_v <= _2753;
        else
            f_s2_v <= _108;
    end
    assign _4184 = f_s2_v ? f_s2_addr : _4180;
    assign _110 = host_trace_wrap;
    assign _4159 = _3098 + _3329;
    assign _4160 = _3087 ? _4159 : _3098;
    assign _4162 = _2883 ? _1865 : _4160;
    assign _111 = _4162;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3098 <= _1865;
        else
            _3098 <= _111;
    end
    assign _4164 = _3098 == _3325;
    assign _4166 = _4164 ? _2796 : tr_full;
    assign _4167 = _3087 ? _4166 : tr_full;
    assign _4169 = _2883 ? _2753 : _4167;
    assign _112 = _4169;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            tr_full <= _2753;
        else
            tr_full <= _112;
    end
    assign _3085 = ~ tr_full;
    assign _3086 = _3085 | _110;
    assign _3078 = 24'b111111111111111111111111;
    assign _4172 = 24'b000000000000000000000001;
    assign _4171 = f_tr_gap + _4172;
    assign _4173 = _3081 ? _4172 : _4171;
    assign _4174 = _3062 ? _4173 : f_tr_gap;
    assign _113 = _4174;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tr_gap <= _4088;
        else
            f_tr_gap <= _113;
    end
    assign _3079 = f_tr_gap == _3078;
    assign _115 = host_trace_mask;
    assign _3068 = f_pins_s ^ _667;
    assign _3069 = _3068 & _115;
    assign _3071 = _3069 == _1865;
    assign _3072 = ~ _3071;
    assign _3066 = ~ f_tr_first;
    assign _3067 = _3062 & _3066;
    assign _3073 = _3067 & _3072;
    assign _4176 = _3062 ? _2753 : f_tr_first;
    assign _4178 = _2883 ? _2796 : _4176;
    assign _116 = _4178;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tr_first <= _2753;
        else
            f_tr_first <= _116;
    end
    assign _3074 = f_tr_first | _3073;
    assign _3080 = _3074 | _3079;
    assign _3061 = ~ _2851;
    assign _4179 = _2883 ? _200 : f_tr_on;
    assign _117 = _4179;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tr_on <= _2753;
        else
            f_tr_on <= _117;
    end
    assign _3062 = f_tr_on & _3061;
    assign _3081 = _3062 & _3080;
    assign _3087 = _3081 & _3086;
    assign _118 = _3087;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tw_v <= _2753;
        else
            f_tw_v <= _118;
    end
    assign _4188 = f_tw_v ? _4187 : _4184;
    assign _4244 = _4243[_4188];
    always @(posedge _625) begin
        if (_4251)
            _4252 <= _4244;
    end
    assign _119 = _4252;
    assign _4253 = ~ f_sweeping;
    assign _4254 = _2851 & _4253;
    assign _4256 = _4254 ? _119 : _3673;
    assign _4844 = _4261 == _2025;
    assign _4845 = _4258 & _4844;
    assign _4842 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4846 <= _4842;
        else
            if (_4845)
                _4846 <= _156;
    end
    assign _4838 = _4261 == _2816;
    assign _4839 = _4258 & _4838;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4840 <= _4842;
        else
            if (_4839)
                _4840 <= _156;
    end
    assign _4832 = _4261 == _1927;
    assign _4833 = _4258 & _4832;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4834 <= _4842;
        else
            if (_4833)
                _4834 <= _156;
    end
    assign _4263 = _4261 + _1927;
    assign _4264 = _4258 ? _4263 : _4261;
    assign _122 = _4264;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4261 <= _2841;
        else
            _4261 <= _122;
    end
    assign _4826 = _4261 == _2841;
    assign _4827 = _4258 & _4826;
    assign _4799 = _4686 - _4794;
    assign _4272 = 28'b0000000000000000000000000000;
    assign _4274 = 28'b0000000000000000000000000001;
    assign _4275 = ts_hi_m1_n - _4274;
    assign _4268 = ts_reg[3:0];
    assign _4270 = _4268 == _3035;
    assign _4276 = _4270 ? _4275 : ts_hi_m1_n;
    assign _123 = _4276;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            ts_hi_m1_n <= _4272;
        else
            ts_hi_m1_n <= _123;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4796 = ts_reg[31:4];
    assign _4793 = { _4791,
                     gnd };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4301 <= _2787;
        else
            _4301 <= _4298;
    end
    assign _4291 = _125 + _2785;
    assign _4287 = _125 == _1997;
    assign _4288 = ~ _4287;
    assign _4285 = _209[0:0];
    assign _4289 = _4285 & _4288;
    assign _4292 = _4289 ? _4291 : _125;
    assign _4282 = _209[0:0];
    assign _4283 = ~ _4282;
    assign _4280 = f_changed[0:0];
    assign _4279 = f_chg_now[0:0];
    assign _4281 = _4279 & _4280;
    assign _4284 = _4281 & _4283;
    assign _4294 = _4284 ? _2785 : _4292;
    assign _4278 = _615 == _1927;
    assign _4295 = _4278 ? _4294 : _125;
    assign _124 = _4295;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4298 <= _2787;
        else
            _4298 <= _124;
    end
    assign _4302 = _630 ? _4301 : _4298;
    assign _125 = _4302;
    assign _4784 = _209[0:0];
    assign _4786 = _4784 ? _125 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4326 <= _2787;
        else
            _4326 <= _4323;
    end
    assign _4316 = _127 + _2785;
    assign _4312 = _127 == _1997;
    assign _4313 = ~ _4312;
    assign _4310 = _209[1:1];
    assign _4314 = _4310 & _4313;
    assign _4317 = _4314 ? _4316 : _127;
    assign _4307 = _209[1:1];
    assign _4308 = ~ _4307;
    assign _4305 = f_changed[1:1];
    assign _4304 = f_chg_now[1:1];
    assign _4306 = _4304 & _4305;
    assign _4309 = _4306 & _4308;
    assign _4319 = _4309 ? _2785 : _4317;
    assign _4303 = _615 == _1927;
    assign _4320 = _4303 ? _4319 : _127;
    assign _126 = _4320;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4323 <= _2787;
        else
            _4323 <= _126;
    end
    assign _4327 = _630 ? _4326 : _4323;
    assign _127 = _4327;
    assign _4781 = _209[1:1];
    assign _4783 = _4781 ? _127 : _2787;
    assign _4787 = _4743 ? _4786 : _4783;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4351 <= _2787;
        else
            _4351 <= _4348;
    end
    assign _4341 = _129 + _2785;
    assign _4337 = _129 == _1997;
    assign _4338 = ~ _4337;
    assign _4335 = _209[2:2];
    assign _4339 = _4335 & _4338;
    assign _4342 = _4339 ? _4341 : _129;
    assign _4332 = _209[2:2];
    assign _4333 = ~ _4332;
    assign _4330 = f_changed[2:2];
    assign _4329 = f_chg_now[2:2];
    assign _4331 = _4329 & _4330;
    assign _4334 = _4331 & _4333;
    assign _4344 = _4334 ? _2785 : _4342;
    assign _4328 = _615 == _1927;
    assign _4345 = _4328 ? _4344 : _129;
    assign _128 = _4345;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4348 <= _2787;
        else
            _4348 <= _128;
    end
    assign _4352 = _630 ? _4351 : _4348;
    assign _129 = _4352;
    assign _4777 = _209[2:2];
    assign _4779 = _4777 ? _129 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4376 <= _2787;
        else
            _4376 <= _4373;
    end
    assign _4366 = _131 + _2785;
    assign _4362 = _131 == _1997;
    assign _4363 = ~ _4362;
    assign _4360 = _209[3:3];
    assign _4364 = _4360 & _4363;
    assign _4367 = _4364 ? _4366 : _131;
    assign _4357 = _209[3:3];
    assign _4358 = ~ _4357;
    assign _4355 = f_changed[3:3];
    assign _4354 = f_chg_now[3:3];
    assign _4356 = _4354 & _4355;
    assign _4359 = _4356 & _4358;
    assign _4369 = _4359 ? _2785 : _4367;
    assign _4353 = _615 == _1927;
    assign _4370 = _4353 ? _4369 : _131;
    assign _130 = _4370;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4373 <= _2787;
        else
            _4373 <= _130;
    end
    assign _4377 = _630 ? _4376 : _4373;
    assign _131 = _4377;
    assign _4774 = _209[3:3];
    assign _4776 = _4774 ? _131 : _2787;
    assign _4780 = _4746 ? _4779 : _4776;
    assign _4788 = _4745 ? _4787 : _4780;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4401 <= _2787;
        else
            _4401 <= _4398;
    end
    assign _4391 = _133 + _2785;
    assign _4387 = _133 == _1997;
    assign _4388 = ~ _4387;
    assign _4385 = _209[4:4];
    assign _4389 = _4385 & _4388;
    assign _4392 = _4389 ? _4391 : _133;
    assign _4382 = _209[4:4];
    assign _4383 = ~ _4382;
    assign _4380 = f_changed[4:4];
    assign _4379 = f_chg_now[4:4];
    assign _4381 = _4379 & _4380;
    assign _4384 = _4381 & _4383;
    assign _4394 = _4384 ? _2785 : _4392;
    assign _4378 = _615 == _1927;
    assign _4395 = _4378 ? _4394 : _133;
    assign _132 = _4395;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4398 <= _2787;
        else
            _4398 <= _132;
    end
    assign _4402 = _630 ? _4401 : _4398;
    assign _133 = _4402;
    assign _4769 = _209[4:4];
    assign _4771 = _4769 ? _133 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4426 <= _2787;
        else
            _4426 <= _4423;
    end
    assign _4416 = _135 + _2785;
    assign _4412 = _135 == _1997;
    assign _4413 = ~ _4412;
    assign _4410 = _209[5:5];
    assign _4414 = _4410 & _4413;
    assign _4417 = _4414 ? _4416 : _135;
    assign _4407 = _209[5:5];
    assign _4408 = ~ _4407;
    assign _4405 = f_changed[5:5];
    assign _4404 = f_chg_now[5:5];
    assign _4406 = _4404 & _4405;
    assign _4409 = _4406 & _4408;
    assign _4419 = _4409 ? _2785 : _4417;
    assign _4403 = _615 == _1927;
    assign _4420 = _4403 ? _4419 : _135;
    assign _134 = _4420;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4423 <= _2787;
        else
            _4423 <= _134;
    end
    assign _4427 = _630 ? _4426 : _4423;
    assign _135 = _4427;
    assign _4766 = _209[5:5];
    assign _4768 = _4766 ? _135 : _2787;
    assign _4772 = _4750 ? _4771 : _4768;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4451 <= _2787;
        else
            _4451 <= _4448;
    end
    assign _4441 = _137 + _2785;
    assign _4437 = _137 == _1997;
    assign _4438 = ~ _4437;
    assign _4435 = _209[6:6];
    assign _4439 = _4435 & _4438;
    assign _4442 = _4439 ? _4441 : _137;
    assign _4432 = _209[6:6];
    assign _4433 = ~ _4432;
    assign _4430 = f_changed[6:6];
    assign _4429 = f_chg_now[6:6];
    assign _4431 = _4429 & _4430;
    assign _4434 = _4431 & _4433;
    assign _4444 = _4434 ? _2785 : _4442;
    assign _4428 = _615 == _1927;
    assign _4445 = _4428 ? _4444 : _137;
    assign _136 = _4445;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4448 <= _2787;
        else
            _4448 <= _136;
    end
    assign _4452 = _630 ? _4451 : _4448;
    assign _137 = _4452;
    assign _4762 = _209[6:6];
    assign _4764 = _4762 ? _137 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4476 <= _2787;
        else
            _4476 <= _4473;
    end
    assign _4466 = _139 + _2785;
    assign _4462 = _139 == _1997;
    assign _4463 = ~ _4462;
    assign _4460 = _209[7:7];
    assign _4464 = _4460 & _4463;
    assign _4467 = _4464 ? _4466 : _139;
    assign _4457 = _209[7:7];
    assign _4458 = ~ _4457;
    assign _4455 = f_changed[7:7];
    assign _4454 = f_chg_now[7:7];
    assign _4456 = _4454 & _4455;
    assign _4459 = _4456 & _4458;
    assign _4469 = _4459 ? _2785 : _4467;
    assign _4453 = _615 == _1927;
    assign _4470 = _4453 ? _4469 : _139;
    assign _138 = _4470;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4473 <= _2787;
        else
            _4473 <= _138;
    end
    assign _4477 = _630 ? _4476 : _4473;
    assign _139 = _4477;
    assign _4759 = _209[7:7];
    assign _4761 = _4759 ? _139 : _2787;
    assign _4765 = _4753 ? _4764 : _4761;
    assign _4773 = _4752 ? _4772 : _4765;
    assign _4789 = _4749 ? _4788 : _4773;
    assign _4754 = _1267[7:7];
    assign _4753 = _1267[6:6];
    assign _4755 = _4753 | _4754;
    assign _4751 = _1267[5:5];
    assign _4750 = _1267[4:4];
    assign _4752 = _4750 | _4751;
    assign _4756 = _4752 | _4755;
    assign _4747 = _1267[3:3];
    assign _4746 = _1267[2:2];
    assign _4748 = _4746 | _4747;
    assign _4744 = _1267[1:1];
    assign _4743 = _1267[0:0];
    assign _4745 = _4743 | _4744;
    assign _4749 = _4745 | _4748;
    assign _4757 = _4749 | _4756;
    assign _4790 = _4757 ? _4789 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4502 <= _2787;
        else
            _4502 <= _4499;
    end
    assign _4492 = _141 + _2785;
    assign _4488 = _141 == _1997;
    assign _4489 = ~ _4488;
    assign _4486 = f_changed[0:0];
    assign _4490 = _4486 & _4489;
    assign _4493 = _4490 ? _4492 : _141;
    assign _4483 = f_changed[0:0];
    assign _4484 = ~ _4483;
    assign _4482 = f_chg_now[0:0];
    assign _4485 = _4482 & _4484;
    assign _4495 = _4485 ? _2785 : _4493;
    assign _4479 = _615 == _2816;
    assign _4481 = _4479 ? _2787 : _141;
    assign _4478 = _615 == _1927;
    assign _4496 = _4478 ? _4495 : _4481;
    assign _140 = _4496;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4499 <= _2787;
        else
            _4499 <= _140;
    end
    assign _4503 = _630 ? _4502 : _4499;
    assign _141 = _4503;
    assign _4732 = f_watch[0:0];
    assign _4731 = f_changed[0:0];
    assign _4733 = _4731 & _4732;
    assign _4735 = _4733 ? _141 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4528 <= _2787;
        else
            _4528 <= _4525;
    end
    assign _4518 = _143 + _2785;
    assign _4514 = _143 == _1997;
    assign _4515 = ~ _4514;
    assign _4512 = f_changed[1:1];
    assign _4516 = _4512 & _4515;
    assign _4519 = _4516 ? _4518 : _143;
    assign _4509 = f_changed[1:1];
    assign _4510 = ~ _4509;
    assign _4508 = f_chg_now[1:1];
    assign _4511 = _4508 & _4510;
    assign _4521 = _4511 ? _2785 : _4519;
    assign _4505 = _615 == _2816;
    assign _4507 = _4505 ? _2787 : _143;
    assign _4504 = _615 == _1927;
    assign _4522 = _4504 ? _4521 : _4507;
    assign _142 = _4522;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4525 <= _2787;
        else
            _4525 <= _142;
    end
    assign _4529 = _630 ? _4528 : _4525;
    assign _143 = _4529;
    assign _4727 = f_watch[1:1];
    assign _4726 = f_changed[1:1];
    assign _4728 = _4726 & _4727;
    assign _4730 = _4728 ? _143 : _2787;
    assign _4736 = _4730 < _4735;
    assign _4737 = _4736 ? _4735 : _4730;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4554 <= _2787;
        else
            _4554 <= _4551;
    end
    assign _4544 = _145 + _2785;
    assign _4540 = _145 == _1997;
    assign _4541 = ~ _4540;
    assign _4538 = f_changed[2:2];
    assign _4542 = _4538 & _4541;
    assign _4545 = _4542 ? _4544 : _145;
    assign _4535 = f_changed[2:2];
    assign _4536 = ~ _4535;
    assign _4534 = f_chg_now[2:2];
    assign _4537 = _4534 & _4536;
    assign _4547 = _4537 ? _2785 : _4545;
    assign _4531 = _615 == _2816;
    assign _4533 = _4531 ? _2787 : _145;
    assign _4530 = _615 == _1927;
    assign _4548 = _4530 ? _4547 : _4533;
    assign _144 = _4548;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4551 <= _2787;
        else
            _4551 <= _144;
    end
    assign _4555 = _630 ? _4554 : _4551;
    assign _145 = _4555;
    assign _4720 = f_watch[2:2];
    assign _4719 = f_changed[2:2];
    assign _4721 = _4719 & _4720;
    assign _4723 = _4721 ? _145 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4580 <= _2787;
        else
            _4580 <= _4577;
    end
    assign _4570 = _147 + _2785;
    assign _4566 = _147 == _1997;
    assign _4567 = ~ _4566;
    assign _4564 = f_changed[3:3];
    assign _4568 = _4564 & _4567;
    assign _4571 = _4568 ? _4570 : _147;
    assign _4561 = f_changed[3:3];
    assign _4562 = ~ _4561;
    assign _4560 = f_chg_now[3:3];
    assign _4563 = _4560 & _4562;
    assign _4573 = _4563 ? _2785 : _4571;
    assign _4557 = _615 == _2816;
    assign _4559 = _4557 ? _2787 : _147;
    assign _4556 = _615 == _1927;
    assign _4574 = _4556 ? _4573 : _4559;
    assign _146 = _4574;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4577 <= _2787;
        else
            _4577 <= _146;
    end
    assign _4581 = _630 ? _4580 : _4577;
    assign _147 = _4581;
    assign _4715 = f_watch[3:3];
    assign _4714 = f_changed[3:3];
    assign _4716 = _4714 & _4715;
    assign _4718 = _4716 ? _147 : _2787;
    assign _4724 = _4718 < _4723;
    assign _4725 = _4724 ? _4723 : _4718;
    assign _4738 = _4725 < _4737;
    assign _4739 = _4738 ? _4737 : _4725;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4606 <= _2787;
        else
            _4606 <= _4603;
    end
    assign _4596 = _149 + _2785;
    assign _4592 = _149 == _1997;
    assign _4593 = ~ _4592;
    assign _4590 = f_changed[4:4];
    assign _4594 = _4590 & _4593;
    assign _4597 = _4594 ? _4596 : _149;
    assign _4587 = f_changed[4:4];
    assign _4588 = ~ _4587;
    assign _4586 = f_chg_now[4:4];
    assign _4589 = _4586 & _4588;
    assign _4599 = _4589 ? _2785 : _4597;
    assign _4583 = _615 == _2816;
    assign _4585 = _4583 ? _2787 : _149;
    assign _4582 = _615 == _1927;
    assign _4600 = _4582 ? _4599 : _4585;
    assign _148 = _4600;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4603 <= _2787;
        else
            _4603 <= _148;
    end
    assign _4607 = _630 ? _4606 : _4603;
    assign _149 = _4607;
    assign _4706 = f_watch[4:4];
    assign _4705 = f_changed[4:4];
    assign _4707 = _4705 & _4706;
    assign _4709 = _4707 ? _149 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4632 <= _2787;
        else
            _4632 <= _4629;
    end
    assign _4622 = _151 + _2785;
    assign _4618 = _151 == _1997;
    assign _4619 = ~ _4618;
    assign _4616 = f_changed[5:5];
    assign _4620 = _4616 & _4619;
    assign _4623 = _4620 ? _4622 : _151;
    assign _4613 = f_changed[5:5];
    assign _4614 = ~ _4613;
    assign _4612 = f_chg_now[5:5];
    assign _4615 = _4612 & _4614;
    assign _4625 = _4615 ? _2785 : _4623;
    assign _4609 = _615 == _2816;
    assign _4611 = _4609 ? _2787 : _151;
    assign _4608 = _615 == _1927;
    assign _4626 = _4608 ? _4625 : _4611;
    assign _150 = _4626;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4629 <= _2787;
        else
            _4629 <= _150;
    end
    assign _4633 = _630 ? _4632 : _4629;
    assign _151 = _4633;
    assign _4701 = f_watch[5:5];
    assign _4700 = f_changed[5:5];
    assign _4702 = _4700 & _4701;
    assign _4704 = _4702 ? _151 : _2787;
    assign _4710 = _4704 < _4709;
    assign _4711 = _4710 ? _4709 : _4704;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4658 <= _2787;
        else
            _4658 <= _4655;
    end
    assign _4648 = _153 + _2785;
    assign _4644 = _153 == _1997;
    assign _4645 = ~ _4644;
    assign _4642 = f_changed[6:6];
    assign _4646 = _4642 & _4645;
    assign _4649 = _4646 ? _4648 : _153;
    assign _4639 = f_changed[6:6];
    assign _4640 = ~ _4639;
    assign _4638 = f_chg_now[6:6];
    assign _4641 = _4638 & _4640;
    assign _4651 = _4641 ? _2785 : _4649;
    assign _4635 = _615 == _2816;
    assign _4637 = _4635 ? _2787 : _153;
    assign _4634 = _615 == _1927;
    assign _4652 = _4634 ? _4651 : _4637;
    assign _152 = _4652;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4655 <= _2787;
        else
            _4655 <= _152;
    end
    assign _4659 = _630 ? _4658 : _4655;
    assign _153 = _4659;
    assign _4694 = f_watch[6:6];
    assign _4693 = f_changed[6:6];
    assign _4695 = _4693 & _4694;
    assign _4697 = _4695 ? _153 : _2787;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4684 <= _2787;
        else
            _4684 <= _4681;
    end
    assign _4674 = _155 + _2785;
    assign _4670 = _155 == _1997;
    assign _4671 = ~ _4670;
    assign _4668 = f_changed[7:7];
    assign _4672 = _4668 & _4671;
    assign _4675 = _4672 ? _4674 : _155;
    assign _4665 = f_changed[7:7];
    assign _4666 = ~ _4665;
    assign _4664 = f_chg_now[7:7];
    assign _4667 = _4664 & _4666;
    assign _4677 = _4667 ? _2785 : _4675;
    assign _4661 = _615 == _2816;
    assign _4663 = _4661 ? _2787 : _155;
    assign _4660 = _615 == _1927;
    assign _4678 = _4660 ? _4677 : _4663;
    assign _154 = _4678;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4681 <= _2787;
        else
            _4681 <= _154;
    end
    assign _4685 = _630 ? _4684 : _4681;
    assign _155 = _4685;
    assign _4689 = f_watch[7:7];
    assign _4688 = f_changed[7:7];
    assign _4690 = _4688 & _4689;
    assign _4692 = _4690 ? _155 : _2787;
    assign _4698 = _4692 < _4697;
    assign _4699 = _4698 ? _4697 : _4692;
    assign _4712 = _4699 < _4711;
    assign _4713 = _4712 ? _4711 : _4699;
    assign _4740 = _4713 < _4739;
    assign _4741 = _4740 ? _4739 : _4713;
    assign _4742 = f_unexp_now ? _4741 : _2787;
    assign _4791 = f_amb_now ? _4790 : _4742;
    assign _4792 = { gnd,
                     _4791 };
    assign _4794 = _630 ? _4793 : _4792;
    assign _4686 = ts_reg[3:0];
    assign _4795 = _4686 < _4794;
    assign _4798 = _4795 ? ts_hi_m1 : _4796;
    assign _4800 = { _4798,
                     _4799 };
    assign _4801 = { _4800,
                     _315,
                     _3677,
                     f_pins_s };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4804 <= _4842;
        else
            _4804 <= _4801;
    end
    assign _156 = _4804;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4828 <= _4842;
        else
            if (_4827)
                _4828 <= _156;
    end
    assign _4821 = _4819 + _1927;
    assign _4811 = _157 + _2785;
    assign _4809 = _157 - _2785;
    assign _4812 = _4258 ? _4811 : _4809;
    assign _3416 = _157 == _2776;
    assign _4257 = ~ _3416;
    assign _4258 = _390 & _4257;
    assign _4807 = _4258 ^ _4806;
    assign _4813 = _4807 ? _4812 : _157;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4816 <= _2787;
        else
            _4816 <= _4813;
    end
    assign _157 = _4816;
    assign _4080 = _157 == _2787;
    assign _4805 = ~ _4080;
    assign _159 = host_vlog_pop;
    assign _4806 = _159 & _4805;
    assign _4822 = _4806 ? _4821 : _4819;
    assign _160 = _4822;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4819 <= _2841;
        else
            _4819 <= _160;
    end
    always @* begin
        case (_4819)
        0:
            _4847 = _4828;
        1:
            _4847 = _4834;
        2:
            _4847 = _4840;
        default:
            _4847 = _4846;
        endcase
    end
    assign _5059 = 5'b11111;
    assign _5060 = _163 == _5059;
    assign _5061 = _4853 & _5060;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5062 <= _1865;
        else
            if (_5061)
                _5062 <= _393;
    end
    assign _5053 = 5'b11110;
    assign _5054 = _163 == _5053;
    assign _5055 = _4853 & _5054;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5056 <= _1865;
        else
            if (_5055)
                _5056 <= _393;
    end
    assign _5047 = 5'b11101;
    assign _5048 = _163 == _5047;
    assign _5049 = _4853 & _5048;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5050 <= _1865;
        else
            if (_5049)
                _5050 <= _393;
    end
    assign _5041 = 5'b11100;
    assign _5042 = _163 == _5041;
    assign _5043 = _4853 & _5042;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5044 <= _1865;
        else
            if (_5043)
                _5044 <= _393;
    end
    assign _5035 = 5'b11011;
    assign _5036 = _163 == _5035;
    assign _5037 = _4853 & _5036;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5038 <= _1865;
        else
            if (_5037)
                _5038 <= _393;
    end
    assign _5029 = 5'b11010;
    assign _5030 = _163 == _5029;
    assign _5031 = _4853 & _5030;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5032 <= _1865;
        else
            if (_5031)
                _5032 <= _393;
    end
    assign _5023 = 5'b11001;
    assign _5024 = _163 == _5023;
    assign _5025 = _4853 & _5024;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5026 <= _1865;
        else
            if (_5025)
                _5026 <= _393;
    end
    assign _5017 = 5'b11000;
    assign _5018 = _163 == _5017;
    assign _5019 = _4853 & _5018;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5020 <= _1865;
        else
            if (_5019)
                _5020 <= _393;
    end
    assign _5011 = 5'b10111;
    assign _5012 = _163 == _5011;
    assign _5013 = _4853 & _5012;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5014 <= _1865;
        else
            if (_5013)
                _5014 <= _393;
    end
    assign _5005 = 5'b10110;
    assign _5006 = _163 == _5005;
    assign _5007 = _4853 & _5006;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5008 <= _1865;
        else
            if (_5007)
                _5008 <= _393;
    end
    assign _4999 = 5'b10101;
    assign _5000 = _163 == _4999;
    assign _5001 = _4853 & _5000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5002 <= _1865;
        else
            if (_5001)
                _5002 <= _393;
    end
    assign _4993 = 5'b10100;
    assign _4994 = _163 == _4993;
    assign _4995 = _4853 & _4994;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4996 <= _1865;
        else
            if (_4995)
                _4996 <= _393;
    end
    assign _4987 = 5'b10011;
    assign _4988 = _163 == _4987;
    assign _4989 = _4853 & _4988;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4990 <= _1865;
        else
            if (_4989)
                _4990 <= _393;
    end
    assign _4981 = 5'b10010;
    assign _4982 = _163 == _4981;
    assign _4983 = _4853 & _4982;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4984 <= _1865;
        else
            if (_4983)
                _4984 <= _393;
    end
    assign _4975 = 5'b10001;
    assign _4976 = _163 == _4975;
    assign _4977 = _4853 & _4976;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4978 <= _1865;
        else
            if (_4977)
                _4978 <= _393;
    end
    assign _4969 = 5'b10000;
    assign _4970 = _163 == _4969;
    assign _4971 = _4853 & _4970;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4972 <= _1865;
        else
            if (_4971)
                _4972 <= _393;
    end
    assign _4963 = 5'b01111;
    assign _4964 = _163 == _4963;
    assign _4965 = _4853 & _4964;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4966 <= _1865;
        else
            if (_4965)
                _4966 <= _393;
    end
    assign _4957 = 5'b01110;
    assign _4958 = _163 == _4957;
    assign _4959 = _4853 & _4958;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4960 <= _1865;
        else
            if (_4959)
                _4960 <= _393;
    end
    assign _4951 = 5'b01101;
    assign _4952 = _163 == _4951;
    assign _4953 = _4853 & _4952;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4954 <= _1865;
        else
            if (_4953)
                _4954 <= _393;
    end
    assign _4945 = 5'b01100;
    assign _4946 = _163 == _4945;
    assign _4947 = _4853 & _4946;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4948 <= _1865;
        else
            if (_4947)
                _4948 <= _393;
    end
    assign _4939 = 5'b01011;
    assign _4940 = _163 == _4939;
    assign _4941 = _4853 & _4940;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4942 <= _1865;
        else
            if (_4941)
                _4942 <= _393;
    end
    assign _4933 = 5'b01010;
    assign _4934 = _163 == _4933;
    assign _4935 = _4853 & _4934;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4936 <= _1865;
        else
            if (_4935)
                _4936 <= _393;
    end
    assign _4927 = 5'b01001;
    assign _4928 = _163 == _4927;
    assign _4929 = _4853 & _4928;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4930 <= _1865;
        else
            if (_4929)
                _4930 <= _393;
    end
    assign _4921 = 5'b01000;
    assign _4922 = _163 == _4921;
    assign _4923 = _4853 & _4922;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4924 <= _1865;
        else
            if (_4923)
                _4924 <= _393;
    end
    assign _4915 = 5'b00111;
    assign _4916 = _163 == _4915;
    assign _4917 = _4853 & _4916;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4918 <= _1865;
        else
            if (_4917)
                _4918 <= _393;
    end
    assign _4909 = 5'b00110;
    assign _4910 = _163 == _4909;
    assign _4911 = _4853 & _4910;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4912 <= _1865;
        else
            if (_4911)
                _4912 <= _393;
    end
    assign _4903 = 5'b00101;
    assign _4904 = _163 == _4903;
    assign _4905 = _4853 & _4904;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4906 <= _1865;
        else
            if (_4905)
                _4906 <= _393;
    end
    assign _4897 = 5'b00100;
    assign _4898 = _163 == _4897;
    assign _4899 = _4853 & _4898;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4900 <= _1865;
        else
            if (_4899)
                _4900 <= _393;
    end
    assign _4891 = 5'b00011;
    assign _4892 = _163 == _4891;
    assign _4893 = _4853 & _4892;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4894 <= _1865;
        else
            if (_4893)
                _4894 <= _393;
    end
    assign _4885 = 5'b00010;
    assign _4886 = _163 == _4885;
    assign _4887 = _4853 & _4886;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4888 <= _1865;
        else
            if (_4887)
                _4888 <= _393;
    end
    assign _4880 = _163 == _4069;
    assign _4881 = _4853 & _4880;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4882 <= _1865;
        else
            if (_4881)
                _4882 <= _393;
    end
    assign _4860 = f_rx_rc[4:0];
    assign _4861 = _4859 + _4860;
    assign _4855 = _163 + _4069;
    assign _4856 = _4853 ? _4855 : _163;
    assign _4862 = _391 ? _4861 : _4856;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4865 <= _4067;
        else
            _4865 <= _4862;
    end
    assign _163 = _4865;
    assign _4874 = _163 == _4067;
    assign _4875 = _4853 & _4874;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4876 <= _1865;
        else
            if (_4875)
                _4876 <= _393;
    end
    assign _4869 = _4859 + _4069;
    assign _4870 = _4867 ? _4869 : _4859;
    assign _164 = _4870;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _4859 <= _4067;
        else
            _4859 <= _164;
    end
    always @* begin
        case (_4859)
        0:
            _5063 = _4876;
        1:
            _5063 = _4882;
        2:
            _5063 = _4888;
        3:
            _5063 = _4894;
        4:
            _5063 = _4900;
        5:
            _5063 = _4906;
        6:
            _5063 = _4912;
        7:
            _5063 = _4918;
        8:
            _5063 = _4924;
        9:
            _5063 = _4930;
        10:
            _5063 = _4936;
        11:
            _5063 = _4942;
        12:
            _5063 = _4948;
        13:
            _5063 = _4954;
        14:
            _5063 = _4960;
        15:
            _5063 = _4966;
        16:
            _5063 = _4972;
        17:
            _5063 = _4978;
        18:
            _5063 = _4984;
        19:
            _5063 = _4990;
        20:
            _5063 = _4996;
        21:
            _5063 = _5002;
        22:
            _5063 = _5008;
        23:
            _5063 = _5014;
        24:
            _5063 = _5020;
        25:
            _5063 = _5026;
        26:
            _5063 = _5032;
        27:
            _5063 = _5038;
        28:
            _5063 = _5044;
        29:
            _5063 = _5050;
        30:
            _5063 = _5056;
        default:
            _5063 = _5062;
        endcase
    end
    assign _5064 = 32'b00000000000000000000000000000001;
    assign _5065 = ts_reg + _5064;
    assign _168 = _5065;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            ts_reg <= _3673;
        else
            ts_reg <= _168;
    end
    assign _3675 = { _3658,
                     f_unexp_now };
    assign _3677 = f_amb_now ? _2841 : _3675;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3680 <= _2841;
        else
            _3680 <= _3677;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3670 <= _2753;
        else
            _3670 <= f_viol_now;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3683 <= _2841;
        else
            _3683 <= f_winner;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3647 <= _2753;
        else
            _3647 <= _1784;
    end
    assign _5072 = f_slot ? _2833 : _589;
    assign _5071 = f_slot ? _2829 : _277;
    assign _5070 = f_slot ? _2825 : _275;
    assign _5069 = f_slot ? _2821 : _610;
    assign _5073 = { _5069,
                     _5070,
                     _5071,
                     _5072 };
    assign _5074 = _5073[63:0];
    assign _5075 = _5074[60:60];
    assign _5066 = f_slot ? _2810 : _615;
    assign _5068 = _5066 == _2816;
    assign _5076 = _5068 & _5075;
    assign _5077 = f_slot ? _2805 : _315;
    assign _5078 = f_slot ? _2810 : _615;
    assign _5080 = _5078 == _1927;
    assign _5081 = f_slot ? _2810 : _615;
    assign _5083 = _5081 == _2841;
    assign _5084 = ~ _5083;
    assign _5115 = _184 & _3587;
    assign _5116 = ~ _5115;
    assign _3614 = ~ _3612;
    assign _3615 = _3614 & _178;
    assign _5101 = _718[23:16];
    assign _5099 = _1261[86:79];
    assign _5098 = _1255[86:79];
    assign _5097 = _1249[86:79];
    assign _5096 = _646[86:79];
    always @* begin
        case (f_winner)
        0:
            _5100 = _5096;
        1:
            _5100 = _5097;
        2:
            _5100 = _5098;
        default:
            _5100 = _5099;
        endcase
    end
    assign _5102 = f_entry_now ? _5101 : _5100;
    assign _5103 = _5102 & f_a_mask;
    assign _5094 = ~ f_a_mask;
    assign _5095 = _179 & _5094;
    assign _5104 = _5095 | _5103;
    assign _5106 = _5104 | _5105;
    assign _5087 = ~ f_slot;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5088 <= _1865;
        else
            if (_5087)
                _5088 <= _180;
    end
    assign _178 = _5088;
    assign _5089 = f_slot ? _181 : _178;
    assign _179 = _5089;
    assign _5107 = _5092 ? _5106 : _179;
    assign _5109 = f_stop_me ? _1865 : _5107;
    assign _5111 = f_start_ok ? _1865 : _5109;
    assign _180 = _5111;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5114 <= _1865;
        else
            if (f_slot)
                _5114 <= _180;
    end
    assign _181 = _5114;
    assign _3609 = { _630,
                     _630 };
    assign _3610 = { _3609,
                     _3609 };
    assign _3611 = { _3610,
                     _3610 };
    assign _3612 = _632 & _3611;
    assign _3613 = _3612 & _181;
    assign f_poe = _3613 | _3615;
    assign _5117 = f_poe & _5116;
    assign _184 = host_open_drain;
    assign _8262 = ~ _184;
    always @* begin
        case (_3576)
        0:
            _3585 = f_lane0_ck;
        1:
            _3585 = f_lane1_ck;
        default:
            _3585 = _3577;
        endcase
    end
    assign _3583 = f_lane1_out & _3577;
    assign _3582 = ~ f_lane1_out;
    assign _3580 = ~ f_lane0_out;
    assign _3581 = _3580 & _3577;
    assign _3579 = f_lane0_out & _3577;
    assign _3578 = ~ f_lane0_out;
    assign _3577 = f_pout[0:0];
    assign _3576 = _634[2:0];
    always @* begin
        case (_3576)
        0:
            _3584 = _3577;
        1:
            _3584 = f_lane0_out;
        2:
            _3584 = _3578;
        3:
            _3584 = _3579;
        4:
            _3584 = _3581;
        5:
            _3584 = f_lane1_out;
        6:
            _3584 = _3582;
        default:
            _3584 = _3583;
        endcase
    end
    assign _3575 = _636[0:0];
    assign _3586 = _3575 ? _3585 : _3584;
    always @* begin
        case (_3564)
        0:
            _3573 = f_lane0_ck;
        1:
            _3573 = f_lane1_ck;
        default:
            _3573 = _3565;
        endcase
    end
    assign _3571 = f_lane1_out & _3565;
    assign _3570 = ~ f_lane1_out;
    assign _3568 = ~ f_lane0_out;
    assign _3569 = _3568 & _3565;
    assign _3567 = f_lane0_out & _3565;
    assign _3566 = ~ f_lane0_out;
    assign _3565 = f_pout[1:1];
    assign _3564 = _634[5:3];
    always @* begin
        case (_3564)
        0:
            _3572 = _3565;
        1:
            _3572 = f_lane0_out;
        2:
            _3572 = _3566;
        3:
            _3572 = _3567;
        4:
            _3572 = _3569;
        5:
            _3572 = f_lane1_out;
        6:
            _3572 = _3570;
        default:
            _3572 = _3571;
        endcase
    end
    assign _3563 = _636[1:1];
    assign _3574 = _3563 ? _3573 : _3572;
    always @* begin
        case (_3552)
        0:
            _3561 = f_lane0_ck;
        1:
            _3561 = f_lane1_ck;
        default:
            _3561 = _3553;
        endcase
    end
    assign _3559 = f_lane1_out & _3553;
    assign _3558 = ~ f_lane1_out;
    assign _3556 = ~ f_lane0_out;
    assign _3557 = _3556 & _3553;
    assign _3555 = f_lane0_out & _3553;
    assign _3554 = ~ f_lane0_out;
    assign _3553 = f_pout[2:2];
    assign _3552 = _634[8:6];
    always @* begin
        case (_3552)
        0:
            _3560 = _3553;
        1:
            _3560 = f_lane0_out;
        2:
            _3560 = _3554;
        3:
            _3560 = _3555;
        4:
            _3560 = _3557;
        5:
            _3560 = f_lane1_out;
        6:
            _3560 = _3558;
        default:
            _3560 = _3559;
        endcase
    end
    assign _3551 = _636[2:2];
    assign _3562 = _3551 ? _3561 : _3560;
    always @* begin
        case (_3540)
        0:
            _3549 = f_lane0_ck;
        1:
            _3549 = f_lane1_ck;
        default:
            _3549 = _3541;
        endcase
    end
    assign _3547 = f_lane1_out & _3541;
    assign _3546 = ~ f_lane1_out;
    assign _3544 = ~ f_lane0_out;
    assign _3545 = _3544 & _3541;
    assign _3543 = f_lane0_out & _3541;
    assign _3542 = ~ f_lane0_out;
    assign _3541 = f_pout[3:3];
    assign _3540 = _634[11:9];
    always @* begin
        case (_3540)
        0:
            _3548 = _3541;
        1:
            _3548 = f_lane0_out;
        2:
            _3548 = _3542;
        3:
            _3548 = _3543;
        4:
            _3548 = _3545;
        5:
            _3548 = f_lane1_out;
        6:
            _3548 = _3546;
        default:
            _3548 = _3547;
        endcase
    end
    assign _3539 = _636[3:3];
    assign _3550 = _3539 ? _3549 : _3548;
    always @* begin
        case (_3528)
        0:
            _3537 = f_lane0_ck;
        1:
            _3537 = f_lane1_ck;
        default:
            _3537 = _3529;
        endcase
    end
    assign _3535 = f_lane1_out & _3529;
    assign _3534 = ~ f_lane1_out;
    assign _3532 = ~ f_lane0_out;
    assign _3533 = _3532 & _3529;
    assign _3531 = f_lane0_out & _3529;
    assign _3530 = ~ f_lane0_out;
    assign _3529 = f_pout[4:4];
    assign _3528 = _634[14:12];
    always @* begin
        case (_3528)
        0:
            _3536 = _3529;
        1:
            _3536 = f_lane0_out;
        2:
            _3536 = _3530;
        3:
            _3536 = _3531;
        4:
            _3536 = _3533;
        5:
            _3536 = f_lane1_out;
        6:
            _3536 = _3534;
        default:
            _3536 = _3535;
        endcase
    end
    assign _3527 = _636[4:4];
    assign _3538 = _3527 ? _3537 : _3536;
    always @* begin
        case (_3516)
        0:
            _3525 = f_lane0_ck;
        1:
            _3525 = f_lane1_ck;
        default:
            _3525 = _3517;
        endcase
    end
    assign _3523 = f_lane1_out & _3517;
    assign _3522 = ~ f_lane1_out;
    assign _3520 = ~ f_lane0_out;
    assign _3521 = _3520 & _3517;
    assign _3519 = f_lane0_out & _3517;
    assign _3518 = ~ f_lane0_out;
    assign _3517 = f_pout[5:5];
    assign _3516 = _634[17:15];
    always @* begin
        case (_3516)
        0:
            _3524 = _3517;
        1:
            _3524 = f_lane0_out;
        2:
            _3524 = _3518;
        3:
            _3524 = _3519;
        4:
            _3524 = _3521;
        5:
            _3524 = f_lane1_out;
        6:
            _3524 = _3522;
        default:
            _3524 = _3523;
        endcase
    end
    assign _3515 = _636[5:5];
    assign _3526 = _3515 ? _3525 : _3524;
    always @* begin
        case (_3504)
        0:
            _3513 = f_lane0_ck;
        1:
            _3513 = f_lane1_ck;
        default:
            _3513 = _3505;
        endcase
    end
    assign _3511 = f_lane1_out & _3505;
    assign _3510 = ~ f_lane1_out;
    assign _3508 = ~ f_lane0_out;
    assign _3509 = _3508 & _3505;
    assign _3507 = f_lane0_out & _3505;
    assign _3506 = ~ f_lane0_out;
    assign _3505 = f_pout[6:6];
    assign _3504 = _634[20:18];
    always @* begin
        case (_3504)
        0:
            _3512 = _3505;
        1:
            _3512 = f_lane0_out;
        2:
            _3512 = _3506;
        3:
            _3512 = _3507;
        4:
            _3512 = _3509;
        5:
            _3512 = f_lane1_out;
        6:
            _3512 = _3510;
        default:
            _3512 = _3511;
        endcase
    end
    assign _3503 = _636[6:6];
    assign _3514 = _3503 ? _3513 : _3512;
    assign _5136 = _2715 & _186;
    assign _186 = host_lane1_cpha;
    assign _5134 = ~ _186;
    assign _5135 = f_strobe1 ? _5134 : _3499;
    assign _5137 = _5125 ? _5136 : _5135;
    assign _5139 = _5120 ? _2753 : _5137;
    assign _187 = _5139;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3499 <= _2753;
        else
            _3499 <= _187;
    end
    assign _189 = host_lane1_cpol;
    assign f_lane1_ck = _189 ^ _3499;
    assign _5158 = _2357 & _191;
    assign _191 = host_lane0_cpha;
    assign _5156 = ~ _191;
    assign _5157 = f_strobe0 ? _5156 : _3495;
    assign _5159 = _5147 ? _5158 : _5157;
    assign _5161 = _5142 ? _2753 : _5159;
    assign _192 = _5161;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3495 <= _2753;
        else
            _3495 <= _192;
    end
    assign _194 = host_lane0_cpol;
    assign f_lane0_ck = _194 ^ _3495;
    always @* begin
        case (_3476)
        0:
            _3501 = f_lane0_ck;
        1:
            _3501 = f_lane1_ck;
        default:
            _3501 = _3485;
        endcase
    end
    assign _3491 = f_lane1_out & _3485;
    assign _3490 = ~ f_lane1_out;
    assign _3488 = ~ f_lane0_out;
    assign _3489 = _3488 & _3485;
    assign _3487 = f_lane0_out & _3485;
    assign _3486 = ~ f_lane0_out;
    assign _3482 = ~ _3480;
    assign _3483 = _3482 & _195;
    assign _8250 = _8249[3:0];
    assign _8252 = { _8250,
                     _2758 };
    assign _8246 = _8245[5:0];
    assign _8248 = { _8246,
                     _2841 };
    assign _8242 = f_tx_sr[6:0];
    assign _8244 = { _8242,
                     _2753 };
    assign _8241 = f_w_tx_pin[0:0];
    assign _8245 = _8241 ? _8244 : f_tx_sr;
    assign _8240 = f_w_tx_pin[1:1];
    assign _8249 = _8240 ? _8248 : _8245;
    assign _8239 = f_w_tx_pin[2:2];
    assign _8253 = _8239 ? _8252 : _8249;
    assign _8254 = _8253 & _5105;
    assign _1848 = _1847[3:0];
    assign _1850 = { _1848,
                     _2758 };
    assign _1844 = _1843[5:0];
    assign _1846 = { _1844,
                     _2841 };
    assign _1840 = _1839[6:0];
    assign _1842 = { _1840,
                     _2753 };
    assign _1837 = 8'b00001111;
    assign _1836 = 8'b00000011;
    always @* begin
        case (_1834)
        0:
            _1839 = _3329;
        1:
            _1839 = _1836;
        2:
            _1839 = _1837;
        default:
            _1839 = _3325;
        endcase
    end
    assign _1819 = f_w_tx_pin[0:0];
    assign _1843 = _1819 ? _1842 : _1839;
    assign _1818 = f_w_tx_pin[1:1];
    assign _1847 = _1818 ? _1846 : _1843;
    assign _1817 = f_w_tx_pin[2:2];
    assign _1851 = _1817 ? _1850 : _1847;
    assign _1804 = ~ f_entry_now;
    assign f_a_tx_en = _1804 & _1809;
    assign _1852 = f_a_tx_en ? _1851 : _1865;
    assign _5105 = _1852 & _1862;
    assign _8237 = ~ _5105;
    assign _8233 = _718[15:8];
    assign _8231 = _1261[78:71];
    assign _8230 = _1255[78:71];
    assign _8229 = _1249[78:71];
    assign _8228 = _646[78:71];
    always @* begin
        case (f_winner)
        0:
            _8232 = _8228;
        1:
            _8232 = _8229;
        2:
            _8232 = _8230;
        default:
            _8232 = _8231;
        endcase
    end
    assign _8234 = f_entry_now ? _8233 : _8232;
    assign _8235 = _8234 & f_a_mask;
    assign _1857 = { f_slot,
                     f_slot };
    assign _1858 = { _1857,
                     _1857 };
    assign _1859 = { _1858,
                     _1858 };
    assign _1860 = _632 ^ _1859;
    assign _1854 = { _630,
                     _630 };
    assign _1855 = { _1854,
                     _1854 };
    assign _1856 = { _1855,
                     _1855 };
    assign _1861 = _1856 & _1860;
    assign _1862 = ~ _1861;
    assign _1802 = _718[7:0];
    assign _1800 = _1261[70:63];
    assign _1799 = _1255[70:63];
    assign _1798 = _1249[70:63];
    assign _1797 = _646[70:63];
    always @* begin
        case (f_winner)
        0:
            _1801 = _1797;
        1:
            _1801 = _1798;
        2:
            _1801 = _1799;
        default:
            _1801 = _1800;
        endcase
    end
    assign _1803 = f_entry_now ? _1802 : _1801;
    assign f_a_mask = _1803 & _1862;
    assign _8226 = ~ f_a_mask;
    assign _8227 = _196 & _8226;
    assign _8236 = _8227 | _8235;
    assign _8238 = _8236 & _8237;
    assign _8255 = _8238 | _8254;
    assign _5164 = ~ f_slot;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5165 <= _1865;
        else
            if (_5164)
                _5165 <= _627;
    end
    assign _195 = _5165;
    assign _5166 = f_slot ? _628 : _195;
    assign _196 = _5166;
    assign _1787 = _218 == _2841;
    assign f_drive = _1787 | _1187;
    assign _5092 = f_act_en & f_drive;
    assign _8256 = _5092 ? _8255 : _196;
    assign _2884 = _2883 & _630;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2887 <= _2753;
        else
            _2887 <= _2884;
    end
    assign _2888 = f_slot & _2887;
    assign _2878 = _2877 & f_slot;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2881 <= _2753;
        else
            _2881 <= _2878;
    end
    assign _198 = host_cover_en;
    assign _200 = host_trace_en;
    assign _2875 = _200 & _198;
    assign _2876 = ~ _2875;
    assign _2869 = { gnd,
                     _309 };
    assign _2870 = _2869 < _2861;
    assign _2867 = { gnd,
                     _305 };
    assign _2868 = _2867 < _2861;
    assign _2871 = _2868 & _2870;
    assign _2866 = ~ _630;
    assign _2872 = _2866 | _2871;
    assign _2863 = { gnd,
                     _311 };
    assign _2864 = _2863 < _2861;
    assign _2858 = { gnd,
                     _307 };
    assign _2862 = _2858 < _2861;
    assign _2865 = _2862 & _2864;
    assign _2873 = _2865 & _2872;
    assign _202 = host_crc_expect;
    assign _8217 = 32'b11111111111111111111111111111111;
    assign _5281 = 32'b11101101101110001000001100100000;
    assign _5279 = _5273[31:1];
    assign _5280 = { _2753,
                     _5279 };
    assign _5282 = _5280 ^ _5281;
    assign _5276 = _5273[31:1];
    assign _5277 = { _2753,
                     _5276 };
    assign _5269 = _5263[31:1];
    assign _5270 = { _2753,
                     _5269 };
    assign _5272 = _5270 ^ _5281;
    assign _5266 = _5263[31:1];
    assign _5267 = { _2753,
                     _5266 };
    assign _5259 = _5253[31:1];
    assign _5260 = { _2753,
                     _5259 };
    assign _5262 = _5260 ^ _5281;
    assign _5256 = _5253[31:1];
    assign _5257 = { _2753,
                     _5256 };
    assign _5249 = _5243[31:1];
    assign _5250 = { _2753,
                     _5249 };
    assign _5252 = _5250 ^ _5281;
    assign _5246 = _5243[31:1];
    assign _5247 = { _2753,
                     _5246 };
    assign _5239 = _5233[31:1];
    assign _5240 = { _2753,
                     _5239 };
    assign _5242 = _5240 ^ _5281;
    assign _5236 = _5233[31:1];
    assign _5237 = { _2753,
                     _5236 };
    assign _5229 = _5223[31:1];
    assign _5230 = { _2753,
                     _5229 };
    assign _5232 = _5230 ^ _5281;
    assign _5226 = _5223[31:1];
    assign _5227 = { _2753,
                     _5226 };
    assign _5219 = _5213[31:1];
    assign _5220 = { _2753,
                     _5219 };
    assign _5222 = _5220 ^ _5281;
    assign _5216 = _5213[31:1];
    assign _5217 = { _2753,
                     _5216 };
    assign _5209 = _5203[31:1];
    assign _5210 = { _2753,
                     _5209 };
    assign _5212 = _5210 ^ _5281;
    assign _5206 = _5203[31:1];
    assign _5207 = { _2753,
                     _5206 };
    assign _5200 = _587[127:120];
    assign _5199 = _587[119:112];
    assign _5198 = _587[111:104];
    assign _5197 = _587[103:96];
    assign _5196 = _587[95:88];
    assign _5195 = _587[87:80];
    assign _5194 = _587[79:72];
    assign _5193 = _587[71:64];
    assign _5192 = _587[63:56];
    assign _5191 = _587[55:48];
    assign _5190 = _587[47:40];
    assign _5189 = _587[39:32];
    assign _5188 = _587[31:24];
    assign _5187 = _587[23:16];
    assign _5186 = _587[15:8];
    assign _5185 = _587[7:0];
    assign _5182 = f_sw_cnt[3:0];
    assign _5184 = _5182 - _3039;
    always @* begin
        case (_5184)
        0:
            _5201 = _5185;
        1:
            _5201 = _5186;
        2:
            _5201 = _5187;
        3:
            _5201 = _5188;
        4:
            _5201 = _5189;
        5:
            _5201 = _5190;
        6:
            _5201 = _5191;
        7:
            _5201 = _5192;
        8:
            _5201 = _5193;
        9:
            _5201 = _5194;
        10:
            _5201 = _5195;
        11:
            _5201 = _5196;
        12:
            _5201 = _5197;
        13:
            _5201 = _5198;
        14:
            _5201 = _5199;
        default:
            _5201 = _5200;
        endcase
    end
    assign _5202 = { _4088,
                     _5201 };
    assign _5179 = f_sw_cnt == _4128;
    assign _5180 = ~ _5179;
    assign _5284 = _5180 ? _5283 : _5174;
    assign _5174 = _5169 ? _8217 : _5172;
    assign _5285 = f_sweeping ? _5284 : _5174;
    assign _203 = _5285;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5172 <= _8217;
        else
            _5172 <= _203;
    end
    assign _5203 = _5172 ^ _5202;
    assign _5204 = _5203[0:0];
    assign _5213 = _5204 ? _5212 : _5207;
    assign _5214 = _5213[0:0];
    assign _5223 = _5214 ? _5222 : _5217;
    assign _5224 = _5223[0:0];
    assign _5233 = _5224 ? _5232 : _5227;
    assign _5234 = _5233[0:0];
    assign _5243 = _5234 ? _5242 : _5237;
    assign _5244 = _5243[0:0];
    assign _5253 = _5244 ? _5252 : _5247;
    assign _5254 = _5253[0:0];
    assign _5263 = _5254 ? _5262 : _5257;
    assign _5264 = _5263[0:0];
    assign _5273 = _5264 ? _5272 : _5267;
    assign _5274 = _5273[0:0];
    assign _5283 = _5274 ? _5282 : _5277;
    assign _8218 = _5283 ^ _8217;
    assign f_sw_match = _8218 == _202;
    assign _8220 = f_sw_last ? f_sw_match : _8216;
    assign _8222 = _8204 ? _2753 : _8220;
    assign _8211 = f_store_we | _205;
    assign _8212 = _8211 | f_spec_we;
    assign _8214 = _8212 ? _2753 : f_image_valid;
    assign _8216 = _5169 ? _2753 : _8214;
    assign f_sw_last = f_sw_cnt == _2927;
    assign _8207 = f_sw_last ? _2753 : _8200;
    assign _205 = host_crc_expect_we;
    assign _8201 = _621 | _586;
    assign _8202 = _8201 | _205;
    assign _8203 = _8202 | f_spec_we;
    assign _8204 = f_sweeping & _8203;
    assign _8209 = _8204 ? _2753 : _8207;
    assign _5168 = ~ f_sweeping;
    assign _2849 = _2810 == _2841;
    assign _2847 = ~ _630;
    assign _2850 = _2847 | _2849;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8197 <= _2841;
        else
            _8197 <= _2810;
    end
    assign _8189 = f_entry_now ? _2816 : _615;
    assign _8185 = _6470 ? _1927 : _615;
    assign _8176 = f_policy == _2025;
    assign _8178 = _8176 ? _2841 : _615;
    assign _8175 = f_policy == _2816;
    assign _8180 = _8175 ? _1927 : _8178;
    assign _8174 = f_policy == _2841;
    assign _8182 = _8174 ? _2841 : _8180;
    assign _8183 = f_viol_now ? _8182 : _615;
    assign _8186 = _1784 ? _8185 : _8183;
    assign _8171 = _615 == _2025;
    assign _8173 = _8171 ? _2841 : _615;
    assign _8169 = _615 == _2816;
    assign _8187 = _8169 ? _8186 : _8173;
    assign _8168 = _615 == _1927;
    assign _8190 = _8168 ? _8189 : _8187;
    assign _8164 = f_policy == _2816;
    assign _8162 = f_policy == _1927;
    assign _8165 = _8162 | _8164;
    assign _8166 = ~ _8165;
    assign _1779 = f_chgmask3 & f_multi_eff;
    assign _1781 = _1779 == _1865;
    assign _1772 = _1721 == _4108;
    assign _1767 = 16'b0000000000000000;
    assign _1768 = _1721 == _1767;
    assign _1769 = _1768 & _1750;
    assign _1766 = _1635 == _1717;
    assign _1770 = _1766 | _1769;
    assign _1773 = _1634 ? _1772 : _1770;
    assign _1765 = _1223 == _2758;
    assign _1774 = _1765 | _1773;
    assign _1762 = _1721 == _4108;
    assign _1758 = _1721 == _1767;
    assign _1759 = _1758 & _1750;
    assign _1756 = _1635 == _1717;
    assign _1760 = _1756 | _1759;
    assign _1763 = _1634 ? _1762 : _1760;
    assign _1754 = _1699 == _4108;
    assign _1749 = { _4128,
                     f_adjage3 };
    assign _1750 = _1632 < _1749;
    assign _1740 = _1699 == _1767;
    assign _1751 = _1740 & _1750;
    assign _1738 = _1635 == _1696;
    assign _1752 = _1738 | _1751;
    assign _1755 = _1634 ? _1754 : _1752;
    assign _1737 = _1261[104:103];
    always @* begin
        case (_1737)
        0:
            _1775 = vdd;
        1:
            _1775 = _1755;
        2:
            _1775 = _1763;
        default:
            _1775 = _1774;
        endcase
    end
    assign _1736 = ~ _1187;
    assign _1776 = _1736 | _1775;
    assign _1729 = _1261[62:62];
    assign _1728 = _1726 == _2758;
    assign _1730 = _1728 & _1729;
    assign _1731 = _1730 & f_tx_last;
    assign _1732 = ~ _1731;
    assign _1726 = _1261[61:58];
    always @* begin
        case (_1726)
        0:
            _1733 = _1732;
        1:
            _1733 = _1028;
        2:
            _1733 = _1029;
        3:
            _1733 = _1030;
        4:
            _1733 = _1042;
        5:
            _1733 = _1049;
        6:
            _1733 = f_flag6;
        7:
            _1733 = f_match_a;
        8:
            _1733 = _1100;
        9:
            _1733 = _1108;
        10:
            _1733 = _1116;
        11:
            _1733 = _1124;
        12:
            _1733 = _1134;
        13:
            _1733 = f_flag13;
        14:
            _1733 = _1169;
        default:
            _1733 = f_flag15;
        endcase
    end
    assign _1734 = _1733 ^ _1729;
    assign _1721 = _1261[57:42];
    assign _1723 = _1721 == _4108;
    assign _1715 = 17'b00000000000000000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1716 <= _1715;
        else
            _1716 <= _1713;
    end
    assign _1707 = _698[73:58];
    assign _1706 = _610[73:58];
    assign _1704 = f_beat == _2776;
    assign _1705 = f_in_fetch & _1704;
    assign _1708 = _1705 ? _1707 : _1706;
    assign _1709 = { gnd,
                     _1708 };
    assign _1710 = _1709 + _1688;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1713 <= _1715;
        else
            _1713 <= _1710;
    end
    assign _1717 = _630 ? _1716 : _1713;
    assign _1718 = _1717 < _1635;
    assign _1719 = ~ _1718;
    assign _1699 = _1261[41:26];
    assign _1701 = _1699 == _1767;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1695 <= _1715;
        else
            _1695 <= _1692;
    end
    assign _1643 = 14'b00000000000000;
    assign _1688 = { _1643,
                     _1687 };
    assign _1640 = _698[57:42];
    assign _1639 = _610[57:42];
    assign _1637 = f_beat == _2776;
    assign _1638 = f_in_fetch & _1637;
    assign _1641 = _1638 ? _1640 : _1639;
    assign _1642 = { gnd,
                     _1641 };
    assign _1689 = _1642 + _1688;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1692 <= _1715;
        else
            _1692 <= _1689;
    end
    assign _1696 = _630 ? _1695 : _1692;
    assign _1635 = { gnd,
                     _1632 };
    assign _1697 = _1635 < _1696;
    assign _1698 = ~ _1697;
    assign _1702 = _1698 | _1701;
    assign _1720 = _1702 & _1719;
    assign _1631 = _1261[25:24];
    always @* begin
        case (_1631)
        0:
            _1632 = f_clk0;
        1:
            _1632 = _597;
        2:
            _1632 = _273;
        default:
            _1632 = _273;
        endcase
    end
    assign _1634 = _1632 == _4108;
    assign _1724 = _1634 ? _1723 : _1720;
    assign _1625 = f_changed_all & f_chgmask3;
    assign _1627 = _1625 == _1865;
    assign _1628 = ~ _1627;
    assign _1624 = f_chgmask3 == _1865;
    assign _1629 = _1624 | _1628;
    assign _1618 = _1261[7:0];
    assign _1616 = _1261[15:8];
    assign _1617 = f_pins_s ^ _1616;
    assign _1619 = _1617 & _1618;
    assign _1621 = _1619 == _1865;
    assign _1622 = f_valid3 & _1621;
    assign _1630 = _1622 & _1629;
    assign _1725 = _1630 & _1724;
    assign _1735 = _1725 & _1734;
    assign _1777 = _1735 & _1776;
    assign _1778 = f_in_eval & _1777;
    assign _1782 = _1778 & _1781;
    assign f_fire3 = _1782 & _1276;
    assign _1241 = f_chgmask0 & f_multi_eff;
    assign _1243 = _1241 == _1865;
    assign _1232 = _1015 == _4108;
    assign _1228 = _1015 == _1767;
    assign _1229 = _1228 & _1202;
    assign _1226 = _690 == _1011;
    assign _1230 = _1226 | _1229;
    assign _1233 = _688 ? _1232 : _1230;
    assign _1225 = _1223 == _2758;
    assign _1234 = _1225 | _1233;
    assign _1214 = _1015 == _4108;
    assign _1210 = _1015 == _1767;
    assign _1211 = _1210 & _1202;
    assign _1208 = _690 == _1011;
    assign _1212 = _1208 | _1211;
    assign _1215 = _688 ? _1214 : _1212;
    assign _1206 = _993 == _4108;
    assign _1201 = { _4128,
                     f_adjage0 };
    assign _1202 = _686 < _1201;
    assign _1192 = _993 == _1767;
    assign _1203 = _1192 & _1202;
    assign _1190 = _690 == _990;
    assign _1204 = _1190 | _1203;
    assign _1207 = _688 ? _1206 : _1204;
    assign _1189 = _646[104:103];
    always @* begin
        case (_1189)
        0:
            _1235 = vdd;
        1:
            _1235 = _1207;
        2:
            _1235 = _1215;
        default:
            _1235 = _1234;
        endcase
    end
    assign _1188 = ~ _1187;
    assign _1236 = _1188 | _1235;
    assign _1023 = _646[62:62];
    assign _1022 = _1020 == _2758;
    assign _1024 = _1022 & _1023;
    assign _1025 = _1024 & f_tx_last;
    assign _1026 = ~ _1025;
    assign _1020 = _646[61:58];
    always @* begin
        case (_1020)
        0:
            _1183 = _1026;
        1:
            _1183 = _1028;
        2:
            _1183 = _1029;
        3:
            _1183 = _1030;
        4:
            _1183 = _1042;
        5:
            _1183 = _1049;
        6:
            _1183 = f_flag6;
        7:
            _1183 = f_match_a;
        8:
            _1183 = _1100;
        9:
            _1183 = _1108;
        10:
            _1183 = _1116;
        11:
            _1183 = _1124;
        12:
            _1183 = _1134;
        13:
            _1183 = f_flag13;
        14:
            _1183 = _1169;
        default:
            _1183 = f_flag15;
        endcase
    end
    assign _1184 = _1183 ^ _1023;
    assign _1015 = _646[57:42];
    assign _1017 = _1015 == _4108;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1010 <= _1715;
        else
            _1010 <= _1007;
    end
    assign _1001 = _698[121:106];
    assign _1000 = _589[121:106];
    assign _998 = f_beat == _2785;
    assign _999 = f_in_fetch & _998;
    assign _1002 = _999 ? _1001 : _1000;
    assign _1003 = { gnd,
                     _1002 };
    assign _1004 = _1003 + _982;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1007 <= _1715;
        else
            _1007 <= _1004;
    end
    assign _1011 = _630 ? _1010 : _1007;
    assign _1012 = _1011 < _690;
    assign _1013 = ~ _1012;
    assign _993 = _646[41:26];
    assign _995 = _993 == _1767;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _989 <= _1715;
        else
            _989 <= _986;
    end
    assign _982 = { _1643,
                    _981 };
    assign _699 = _698[105:90];
    assign _694 = _589[105:90];
    assign _692 = f_beat == _2785;
    assign _693 = f_in_fetch & _692;
    assign _700 = _693 ? _699 : _694;
    assign _701 = { gnd,
                    _700 };
    assign _983 = _701 + _982;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _986 <= _1715;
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
    assign _688 = _686 == _4108;
    assign _1018 = _688 ? _1017 : _1014;
    assign _679 = f_changed_all & f_chgmask0;
    assign _681 = _679 == _1865;
    assign _682 = ~ _681;
    assign _664 = f_chgmask0 == _1865;
    assign _683 = _664 | _682;
    assign _657 = _646[7:0];
    assign _655 = _646[15:8];
    assign _656 = f_pins_s ^ _655;
    assign _658 = _656 & _657;
    assign _660 = _658 == _1865;
    assign _8155 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8156 <= _8155;
        else
            _8156 <= _2821;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8147 <= _2787;
        else
            _8147 <= _8144;
    end
    assign _8138 = f_beat + _2785;
    assign _8134 = _6470 ? _2787 : f_beat;
    assign _8129 = f_policy == _2816;
    assign _8131 = _8129 ? _2787 : f_beat;
    assign _3661 = f_changed_all & f_watch;
    assign _3663 = _3661 == _1865;
    assign _3664 = ~ _3663;
    assign _3659 = ~ _1784;
    assign _3660 = f_in_eval & _3659;
    assign f_unexp_now = _3660 & _3664;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5300 <= _2753;
        else
            _5300 <= _5297;
    end
    assign _5289 = ~ f_amb_now;
    assign _5290 = _3658 & _5289;
    assign _5292 = _5290 ? _2796 : _5288;
    assign _5293 = _1784 ? _5288 : _5292;
    assign _5288 = f_act_en ? _2753 : _207;
    assign _5286 = _615 == _2816;
    assign _5294 = _5286 ? _5293 : _5288;
    assign _206 = _5294;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5297 <= _2753;
        else
            _5297 <= _206;
    end
    assign _5301 = _630 ? _5300 : _5297;
    assign _207 = _5301;
    assign _3657 = ~ _207;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8125 <= _1767;
        else
            _8125 <= _8122;
    end
    assign _8116 = { _4128,
                     _6298 };
    assign _8112 = f_pre_fix & f_tick;
    assign _8111 = 15'b000000000000000;
    assign _8113 = { _8111,
                     _8112 };
    assign _8108 = 16'b0000000000000001;
    assign _8109 = f_clk0 + _8108;
    assign _8105 = f_clk0 == _4108;
    assign _8106 = ~ _8105;
    assign _8107 = f_tick & _8106;
    assign _8110 = _8107 ? _8109 : f_clk0;
    assign _8102 = f_ent_rst[0:0];
    assign _8103 = f_pre_fix & _8102;
    assign _8114 = _8103 ? _8113 : _8110;
    assign _6278 = _718[26:24];
    assign _6276 = _1261[93:91];
    assign _6275 = _1255[93:91];
    assign _6274 = _1249[93:91];
    assign _6273 = _646[93:91];
    assign _1610 = f_chgmask2 & f_multi_eff;
    assign _1612 = _1610 == _1865;
    assign _1603 = _1552 == _4108;
    assign _1599 = _1552 == _1767;
    assign _1600 = _1599 & _1581;
    assign _1597 = _1466 == _1548;
    assign _1601 = _1597 | _1600;
    assign _1604 = _1465 ? _1603 : _1601;
    assign _1596 = _1223 == _2758;
    assign _1605 = _1596 | _1604;
    assign _1593 = _1552 == _4108;
    assign _1589 = _1552 == _1767;
    assign _1590 = _1589 & _1581;
    assign _1587 = _1466 == _1548;
    assign _1591 = _1587 | _1590;
    assign _1594 = _1465 ? _1593 : _1591;
    assign _1585 = _1530 == _4108;
    assign _1580 = { _4128,
                     f_adjage2 };
    assign _1581 = _1463 < _1580;
    assign _1571 = _1530 == _1767;
    assign _1582 = _1571 & _1581;
    assign _1569 = _1466 == _1527;
    assign _1583 = _1569 | _1582;
    assign _1586 = _1465 ? _1585 : _1583;
    assign _1568 = _1255[104:103];
    always @* begin
        case (_1568)
        0:
            _1606 = vdd;
        1:
            _1606 = _1586;
        2:
            _1606 = _1594;
        default:
            _1606 = _1605;
        endcase
    end
    assign _1567 = ~ _1187;
    assign _1607 = _1567 | _1606;
    assign _1560 = _1255[62:62];
    assign _1559 = _1557 == _2758;
    assign _1561 = _1559 & _1560;
    assign _1562 = _1561 & f_tx_last;
    assign _1563 = ~ _1562;
    assign _1557 = _1255[61:58];
    always @* begin
        case (_1557)
        0:
            _1564 = _1563;
        1:
            _1564 = _1028;
        2:
            _1564 = _1029;
        3:
            _1564 = _1030;
        4:
            _1564 = _1042;
        5:
            _1564 = _1049;
        6:
            _1564 = f_flag6;
        7:
            _1564 = f_match_a;
        8:
            _1564 = _1100;
        9:
            _1564 = _1108;
        10:
            _1564 = _1116;
        11:
            _1564 = _1124;
        12:
            _1564 = _1134;
        13:
            _1564 = f_flag13;
        14:
            _1564 = _1169;
        default:
            _1564 = f_flag15;
        endcase
    end
    assign _1565 = _1564 ^ _1560;
    assign _1552 = _1255[57:42];
    assign _1554 = _1552 == _4108;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1547 <= _1715;
        else
            _1547 <= _1544;
    end
    assign _1538 = _698[89:74];
    assign _1537 = _275[89:74];
    assign _1535 = f_beat == _2780;
    assign _1536 = f_in_fetch & _1535;
    assign _1539 = _1536 ? _1538 : _1537;
    assign _1540 = { gnd,
                     _1539 };
    assign _1541 = _1540 + _1519;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1544 <= _1715;
        else
            _1544 <= _1541;
    end
    assign _1548 = _630 ? _1547 : _1544;
    assign _1549 = _1548 < _1466;
    assign _1550 = ~ _1549;
    assign _1530 = _1255[41:26];
    assign _1532 = _1530 == _1767;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1526 <= _1715;
        else
            _1526 <= _1523;
    end
    assign _1519 = { _1643,
                     _1518 };
    assign _1471 = _698[73:58];
    assign _1470 = _275[73:58];
    assign _1468 = f_beat == _2780;
    assign _1469 = f_in_fetch & _1468;
    assign _1472 = _1469 ? _1471 : _1470;
    assign _1473 = { gnd,
                     _1472 };
    assign _1520 = _1473 + _1519;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1523 <= _1715;
        else
            _1523 <= _1520;
    end
    assign _1527 = _630 ? _1526 : _1523;
    assign _1466 = { gnd,
                     _1463 };
    assign _1528 = _1466 < _1527;
    assign _1529 = ~ _1528;
    assign _1533 = _1529 | _1532;
    assign _1551 = _1533 & _1550;
    assign _1462 = _1255[25:24];
    always @* begin
        case (_1462)
        0:
            _1463 = f_clk0;
        1:
            _1463 = _597;
        2:
            _1463 = _273;
        default:
            _1463 = _273;
        endcase
    end
    assign _1465 = _1463 == _4108;
    assign _1555 = _1465 ? _1554 : _1551;
    assign _1456 = f_changed_all & f_chgmask2;
    assign _1458 = _1456 == _1865;
    assign _1459 = ~ _1458;
    assign _1455 = f_chgmask2 == _1865;
    assign _1460 = _1455 | _1459;
    assign _1449 = _1255[7:0];
    assign _1447 = _1255[15:8];
    assign _1448 = f_pins_s ^ _1447;
    assign _1450 = _1448 & _1449;
    assign _1452 = _1450 == _1865;
    assign _1453 = f_valid2 & _1452;
    assign _1461 = _1453 & _1460;
    assign _1556 = _1461 & _1555;
    assign _1566 = _1556 & _1565;
    assign _1608 = _1566 & _1607;
    assign _1609 = f_in_eval & _1608;
    assign _1613 = _1609 & _1612;
    assign f_fire2 = _1613 & _1276;
    assign _1792 = f_fire2 ? _2816 : _2025;
    assign _1275 = f_policy == _1927;
    assign f_valid3 = _1261[111:111];
    assign _1265 = f_valid3 ? f_chgmask3 : _1865;
    assign f_valid2 = _1255[111:111];
    assign _1259 = f_valid2 ? f_chgmask2 : _1865;
    assign _1253 = f_valid1 ? f_chgmask1 : _1865;
    assign _1247 = f_valid0 ? f_chgmask0 : _1865;
    assign _1248 = f_watch | _1247;
    assign _1254 = _1248 | _1253;
    assign _1260 = _1254 | _1259;
    assign f_relevant = _1260 | _1265;
    assign _1267 = f_multi_eff & f_relevant;
    assign _1269 = _1267 == _1865;
    assign _1270 = ~ _1269;
    assign f_amb_now = f_in_eval & _1270;
    assign _1272 = ~ f_amb_now;
    assign _1276 = _1272 | _1275;
    assign _1239 = f_changed & f_chg_now;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5316 <= _1865;
        else
            _5316 <= _5313;
    end
    assign _5306 = f_changed & f_chg_now;
    assign _5307 = _209 | _5306;
    assign _5303 = _615 == _2816;
    assign _5305 = _5303 ? _1865 : _209;
    assign _5302 = _615 == _1927;
    assign _5308 = _5302 ? _5307 : _5305;
    assign _5310 = f_start_ok ? _1865 : _5308;
    assign _208 = _5310;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5313 <= _1865;
        else
            _5313 <= _208;
    end
    assign _5317 = _630 ? _5316 : _5313;
    assign _209 = _5317;
    assign f_multi_eff = _209 | _1239;
    assign _1441 = f_chgmask1 & f_multi_eff;
    assign _1443 = _1441 == _1865;
    assign _1434 = _1383 == _4108;
    assign _1430 = _1383 == _1767;
    assign _1431 = _1430 & _1412;
    assign _1428 = _1297 == _1379;
    assign _1432 = _1428 | _1431;
    assign _1435 = _1296 ? _1434 : _1432;
    assign _1221 = _1218[7:4];
    assign _1220 = _1218[15:12];
    assign _1222 = _1220 ^ _1221;
    assign _1216 = 16'b1010110011100001;
    assign _5322 = _1218[10:10];
    assign _5321 = _1218[12:12];
    assign _5323 = _5321 ^ _5322;
    assign _5320 = _1218[13:13];
    assign _5324 = _5320 ^ _5323;
    assign _5319 = _1218[15:15];
    assign _5325 = _5319 ^ _5324;
    assign _5318 = _1218[14:0];
    assign _5326 = { _5318,
                     _5325 };
    assign _210 = _5326;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1218 <= _1216;
        else
            _1218 <= _210;
    end
    assign _1219 = _1218[3:0];
    assign _1223 = f_slot ? _1222 : _1219;
    assign _1427 = _1223 == _2758;
    assign _1436 = _1427 | _1435;
    assign _1424 = _1383 == _4108;
    assign _1420 = _1383 == _1767;
    assign _1421 = _1420 & _1412;
    assign _1418 = _1297 == _1379;
    assign _1422 = _1418 | _1421;
    assign _1425 = _1296 ? _1424 : _1422;
    assign _1416 = _1361 == _4108;
    assign _1411 = { _4128,
                     f_adjage1 };
    assign _1412 = _1294 < _1411;
    assign _1402 = _1361 == _1767;
    assign _1413 = _1402 & _1412;
    assign _1400 = _1297 == _1358;
    assign _1414 = _1400 | _1413;
    assign _1417 = _1296 ? _1416 : _1414;
    assign _1399 = _1249[104:103];
    always @* begin
        case (_1399)
        0:
            _1437 = vdd;
        1:
            _1437 = _1417;
        2:
            _1437 = _1425;
        default:
            _1437 = _1436;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5329 <= _2841;
        else
            if (f_slot)
                _5329 <= _216;
    end
    assign _211 = _5329;
    assign _5334 = ~ f_slot;
    assign _213 = host_role_b;
    assign _215 = host_role;
    assign _5330 = f_slot ? _213 : _215;
    assign _5331 = f_start_ok ? _5330 : _218;
    assign _216 = _5331;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5335 <= _2841;
        else
            if (_5334)
                _5335 <= _216;
    end
    assign _217 = _5335;
    assign _5336 = f_slot ? _211 : _217;
    assign _218 = _5336;
    assign _1187 = _218 == _2816;
    assign _1398 = ~ _1187;
    assign _1438 = _1398 | _1437;
    assign _220 = host_match_b;
    assign _1178 = f_rx_sr ^ _220;
    assign _1179 = _1178 & _239;
    assign _1181 = _1179 == _1865;
    assign _1173 = _579[3:3];
    assign _1174 = _1173 ^ f_slot;
    assign _1175 = _630 & _1174;
    assign _1176 = ~ _1175;
    assign _5340 = _3279 ? _2796 : _5338;
    assign _5338 = _3245 ? _2796 : _1172;
    assign _5341 = _2664 ? _5340 : _5338;
    assign _5343 = _2691 ? _2753 : _5341;
    assign _5345 = _3230 ? _2753 : _5343;
    assign _221 = _5345;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1172 <= _2753;
        else
            _1172 <= _221;
    end
    assign _1177 = _1172 & _1176;
    assign f_flag15 = _243 ? _1181 : _1177;
    assign _5863 = _5370[7:0];
    assign _5864 = _5863 == _5655;
    assign _5822 = _5370[7:0];
    assign _5823 = _5822 + _5655;
    assign _5824 = { _1865,
                     _5823 };
    assign _5818 = 16'b1010000000000001;
    assign _5816 = _5810[15:1];
    assign _5817 = { _2753,
                     _5816 };
    assign _5819 = _5817 ^ _5818;
    assign _5813 = _5810[15:1];
    assign _5814 = { _2753,
                     _5813 };
    assign _5806 = _5800[15:1];
    assign _5807 = { _2753,
                     _5806 };
    assign _5809 = _5807 ^ _5818;
    assign _5803 = _5800[15:1];
    assign _5804 = { _2753,
                     _5803 };
    assign _5796 = _5790[15:1];
    assign _5797 = { _2753,
                     _5796 };
    assign _5799 = _5797 ^ _5818;
    assign _5793 = _5790[15:1];
    assign _5794 = { _2753,
                     _5793 };
    assign _5786 = _5780[15:1];
    assign _5787 = { _2753,
                     _5786 };
    assign _5789 = _5787 ^ _5818;
    assign _5783 = _5780[15:1];
    assign _5784 = { _2753,
                     _5783 };
    assign _5776 = _5770[15:1];
    assign _5777 = { _2753,
                     _5776 };
    assign _5779 = _5777 ^ _5818;
    assign _5773 = _5770[15:1];
    assign _5774 = { _2753,
                     _5773 };
    assign _5766 = _5760[15:1];
    assign _5767 = { _2753,
                     _5766 };
    assign _5769 = _5767 ^ _5818;
    assign _5763 = _5760[15:1];
    assign _5764 = { _2753,
                     _5763 };
    assign _5756 = _5750[15:1];
    assign _5757 = { _2753,
                     _5756 };
    assign _5759 = _5757 ^ _5818;
    assign _5753 = _5750[15:1];
    assign _5754 = { _2753,
                     _5753 };
    assign _5746 = _5740[15:1];
    assign _5747 = { _2753,
                     _5746 };
    assign _5749 = _5747 ^ _5818;
    assign _5743 = _5740[15:1];
    assign _5744 = { _2753,
                     _5743 };
    assign _5739 = { _1865,
                     _5655 };
    assign _5740 = _5370 ^ _5739;
    assign _5741 = _5740[0:0];
    assign _5750 = _5741 ? _5749 : _5744;
    assign _5751 = _5750[0:0];
    assign _5760 = _5751 ? _5759 : _5754;
    assign _5761 = _5760[0:0];
    assign _5770 = _5761 ? _5769 : _5764;
    assign _5771 = _5770[0:0];
    assign _5780 = _5771 ? _5779 : _5774;
    assign _5781 = _5780[0:0];
    assign _5790 = _5781 ? _5789 : _5784;
    assign _5791 = _5790[0:0];
    assign _5800 = _5791 ? _5799 : _5794;
    assign _5801 = _5800[0:0];
    assign _5810 = _5801 ? _5809 : _5804;
    assign _5811 = _5810[0:0];
    assign _5820 = _5811 ? _5819 : _5814;
    assign _5734 = 8'b00000111;
    assign _5731 = _5726[6:0];
    assign _5733 = { _5731,
                     _2753 };
    assign _5735 = _5733 ^ _5734;
    assign _5728 = _5726[6:0];
    assign _5730 = { _5728,
                     _2753 };
    assign _5721 = _5716[6:0];
    assign _5723 = { _5721,
                     _2753 };
    assign _5725 = _5723 ^ _5734;
    assign _5718 = _5716[6:0];
    assign _5720 = { _5718,
                     _2753 };
    assign _5711 = _5706[6:0];
    assign _5713 = { _5711,
                     _2753 };
    assign _5715 = _5713 ^ _5734;
    assign _5708 = _5706[6:0];
    assign _5710 = { _5708,
                     _2753 };
    assign _5701 = _5696[6:0];
    assign _5703 = { _5701,
                     _2753 };
    assign _5705 = _5703 ^ _5734;
    assign _5698 = _5696[6:0];
    assign _5700 = { _5698,
                     _2753 };
    assign _5691 = _5686[6:0];
    assign _5693 = { _5691,
                     _2753 };
    assign _5695 = _5693 ^ _5734;
    assign _5688 = _5686[6:0];
    assign _5690 = { _5688,
                     _2753 };
    assign _5681 = _5676[6:0];
    assign _5683 = { _5681,
                     _2753 };
    assign _5685 = _5683 ^ _5734;
    assign _5678 = _5676[6:0];
    assign _5680 = { _5678,
                     _2753 };
    assign _5671 = _5666[6:0];
    assign _5673 = { _5671,
                     _2753 };
    assign _5675 = _5673 ^ _5734;
    assign _5668 = _5666[6:0];
    assign _5670 = { _5668,
                     _2753 };
    assign _5661 = _5656[6:0];
    assign _5663 = { _5661,
                     _2753 };
    assign _5665 = _5663 ^ _5734;
    assign _5658 = _5656[6:0];
    assign _5660 = { _5658,
                     _2753 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5654 <= _1865;
        else
            _5654 <= _5651;
    end
    assign _5373 = _227[2:2];
    assign _5655 = _5373 ? _5654 : f_eng_d;
    assign _5372 = _5370[7:0];
    assign _5656 = _5372 ^ _5655;
    assign _5657 = _5656[7:7];
    assign _5666 = _5657 ? _5665 : _5660;
    assign _5667 = _5666[7:7];
    assign _5676 = _5667 ? _5675 : _5670;
    assign _5677 = _5676[7:7];
    assign _5686 = _5677 ? _5685 : _5680;
    assign _5687 = _5686[7:7];
    assign _5696 = _5687 ? _5695 : _5690;
    assign _5697 = _5696[7:7];
    assign _5706 = _5697 ? _5705 : _5700;
    assign _5707 = _5706[7:7];
    assign _5716 = _5707 ? _5715 : _5710;
    assign _5717 = _5716[7:7];
    assign _5726 = _5717 ? _5725 : _5720;
    assign _5727 = _5726[7:7];
    assign _5736 = _5727 ? _5735 : _5730;
    assign _5737 = { _1865,
                     _5736 };
    assign _5366 = _5347 == _2816;
    assign _5369 = _5366 ? _4108 : _1767;
    assign _5828 = _5347 == _2841;
    assign _5830 = _5828 ? _1767 : _5369;
    assign _5826 = _5361 ? _5825 : _3101;
    assign _5831 = _5350 ? _5830 : _5826;
    assign _222 = _5831;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3101 <= _1767;
        else
            _3101 <= _222;
    end
    assign _5854 = _5361 ? _2753 : _5364;
    assign _5850 = f_w_rx_pin[2:2];
    assign _5848 = f_w_rx_op == _2841;
    assign _5846 = _1167 & _1784;
    assign _5849 = _5846 & _5848;
    assign _5851 = _5849 & _5850;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5843 <= _2753;
        else
            _5843 <= _1167;
    end
    assign _5840 = _390 & _389;
    assign _5844 = _5840 & _5843;
    assign _5836 = _5835 & _1167;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5839 <= _2753;
        else
            _5839 <= _5836;
    end
    assign _5845 = _5839 | _5844;
    assign _5852 = _5845 | _5851;
    assign _5856 = _5852 ? _2796 : _5854;
    assign _5858 = _5350 ? _2753 : _5856;
    assign _223 = _5858;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5364 <= _2753;
        else
            _5364 <= _223;
    end
    assign _5370 = _5364 ? _5369 : _3101;
    always @* begin
        case (_5347)
        0:
            _5825 = _5370;
        1:
            _5825 = _5737;
        2:
            _5825 = _5820;
        default:
            _5825 = _5824;
        endcase
    end
    assign _5862 = _5825 == _1767;
    assign _5860 = _5347 == _2025;
    assign _5865 = _5860 ? _5864 : _5862;
    assign _5356 = f_act_en & _1880;
    assign _5357 = _5356 & _1167;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5360 <= _2753;
        else
            _5360 <= _5357;
    end
    assign _5352 = _1924 & _1167;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5355 <= _2753;
        else
            _5355 <= _5352;
    end
    assign _5351 = _227[2:2];
    assign _5361 = _5351 ? _5360 : _5355;
    assign _5866 = _5361 ? _5865 : _1163;
    assign _5347 = _227[1:0];
    assign _5349 = _5347 == _2841;
    assign _1164 = _579[5:5];
    assign _1165 = _1164 ^ f_slot;
    assign _1166 = _630 & _1165;
    assign _1167 = ~ _1166;
    assign _5346 = f_start_ok & _1167;
    assign _5350 = _5346 | _5349;
    assign _5868 = _5350 ? _2753 : _5866;
    assign _224 = _5868;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1163 <= _2753;
        else
            _1163 <= _224;
    end
    assign _1168 = _1163 & _1167;
    assign _1156 = _579[3:3];
    assign _1157 = _1156 ^ f_slot;
    assign _1158 = _630 & _1157;
    assign _1159 = ~ _1158;
    assign _5882 = _5880 ? _2796 : _1155;
    assign _5883 = _2665 ? _5882 : _1155;
    assign _5884 = _3279 ? _1155 : _5883;
    assign _5885 = _2664 ? _5884 : _1155;
    assign _5887 = _2691 ? _2753 : _5885;
    assign _5889 = _3230 ? _2753 : _5887;
    assign _225 = _5889;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1155 <= _2753;
        else
            _1155 <= _225;
    end
    assign _1160 = _1155 & _1159;
    assign _227 = host_crc_cfg;
    assign _1149 = _227[1:0];
    assign _1151 = _1149 == _2841;
    assign _1152 = ~ _1151;
    assign _1169 = _1152 ? _1168 : _1160;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5898 <= _1865;
        else
            _5898 <= _5895;
    end
    assign _5890 = _1924 ? _5428 : f_prev_rx;
    assign _5892 = f_start_ok ? _1865 : _5890;
    assign _228 = _5892;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5895 <= _1865;
        else
            _5895 <= _228;
    end
    assign _5899 = _630 ? _5898 : _5895;
    assign f_prev_rx = _5899;
    assign _1143 = ~ f_prev_rx;
    assign _1144 = f_rx_sr ^ _1143;
    assign _1145 = _1144 & _239;
    assign _1147 = _1145 == _1865;
    assign _1138 = _579[3:3];
    assign _1139 = _1138 ^ f_slot;
    assign _1140 = _630 & _1139;
    assign _1141 = ~ _1140;
    assign _5944 = 32'b11000111000001001101110101111011;
    assign _5945 = g_crc == _5944;
    assign _5939 = g_crc[31:16];
    assign _5940 = _5939 ^ _475;
    assign _5941 = _5940 & _473;
    assign _5943 = _5941 == _1767;
    assign _5946 = _471 ? _5945 : _5943;
    assign _5914 = _3270 == _5913;
    assign _5915 = ~ _5914;
    assign _5917 = _5908 ? _5916 : g_crc_bad;
    assign _5918 = _2665 ? _5917 : g_crc_bad;
    assign _5919 = _3279 ? g_crc_bad : _5918;
    assign _5920 = _2664 ? _5919 : g_crc_bad;
    assign _5922 = _2691 ? _2753 : _5920;
    assign _230 = _5922;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_crc_bad <= _2753;
        else
            g_crc_bad <= _230;
    end
    assign _5916 = g_crc_bad | _5915;
    assign _5933 = ~ _5916;
    assign _5931 = 6'b000001;
    assign _5932 = g_left == _5931;
    assign _5934 = _5932 ? _5933 : _1137;
    assign _5935 = _5908 ? _5934 : _1137;
    assign _5936 = _2665 ? _5935 : _1137;
    assign _5937 = _3279 ? _1137 : _5936;
    assign _5938 = _2664 ? _5937 : _1137;
    assign _5926 = ~ _3230;
    assign _5924 = ~ _2691;
    assign _5923 = g_rx_push & _489;
    assign _5925 = _5923 & _5924;
    assign _5927 = _5925 & _5926;
    assign _231 = _5927;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_resid_chk <= _2753;
        else
            g_resid_chk <= _231;
    end
    assign _5947 = g_resid_chk ? _5946 : _5938;
    assign _5949 = _2691 ? _2753 : _5947;
    assign _5951 = _3230 ? _2753 : _5949;
    assign _232 = _5951;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1137 <= _2753;
        else
            _1137 <= _232;
    end
    assign _1142 = _1137 & _1141;
    assign f_flag13 = _243 ? _1147 : _1142;
    assign _1130 = _579[3:3];
    assign _1131 = _1130 ^ f_slot;
    assign _1132 = _630 & _1131;
    assign _1133 = ~ _1132;
    assign _1134 = _1129 & _1133;
    assign _1120 = _579[2:2];
    assign _1121 = _1120 ^ f_slot;
    assign _1122 = _630 & _1121;
    assign _1123 = ~ _1122;
    assign _5955 = _3207 ? _2796 : _5953;
    assign _5953 = _3173 ? _2796 : _1119;
    assign _5956 = _2306 ? _5955 : _5953;
    assign _5958 = _2333 ? _2753 : _5956;
    assign _5960 = _3158 ? _2753 : _5958;
    assign _233 = _5960;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1119 <= _2753;
        else
            _1119 <= _233;
    end
    assign _1124 = _1119 & _1123;
    assign _1112 = _579[2:2];
    assign _1113 = _1112 ^ f_slot;
    assign _1114 = _630 & _1113;
    assign _1115 = ~ _1114;
    assign _5974 = _5972 ? _2796 : _1111;
    assign _5975 = _2307 ? _5974 : _1111;
    assign _5976 = _3207 ? _1111 : _5975;
    assign _5977 = _2306 ? _5976 : _1111;
    assign _5979 = _2333 ? _2753 : _5977;
    assign _5981 = _3158 ? _2753 : _5979;
    assign _234 = _5981;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1111 <= _2753;
        else
            _1111 <= _234;
    end
    assign _1116 = _1111 & _1115;
    assign _1104 = _579[2:2];
    assign _1105 = _1104 ^ f_slot;
    assign _1106 = _630 & _1105;
    assign _1107 = ~ _1106;
    assign _6027 = g_crc_0 == _5944;
    assign _6021 = g_crc_0[31:16];
    assign _6022 = _6021 ^ _540;
    assign _6023 = _6022 & _538;
    assign _6025 = _6023 == _1767;
    assign _6028 = _536 ? _6027 : _6025;
    assign _5996 = _3198 == _5995;
    assign _5997 = ~ _5996;
    assign _5999 = _5990 ? _5998 : g_crc_bad_0;
    assign _6000 = _2307 ? _5999 : g_crc_bad_0;
    assign _6001 = _3207 ? g_crc_bad_0 : _6000;
    assign _6002 = _2306 ? _6001 : g_crc_bad_0;
    assign _6004 = _2333 ? _2753 : _6002;
    assign _235 = _6004;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_crc_bad_0 <= _2753;
        else
            g_crc_bad_0 <= _235;
    end
    assign _5998 = g_crc_bad_0 | _5997;
    assign _6015 = ~ _5998;
    assign _6014 = g_left_0 == _5931;
    assign _6016 = _6014 ? _6015 : _1103;
    assign _6017 = _5990 ? _6016 : _1103;
    assign _6018 = _2307 ? _6017 : _1103;
    assign _6019 = _3207 ? _1103 : _6018;
    assign _6020 = _2306 ? _6019 : _1103;
    assign _6008 = ~ _3158;
    assign _6006 = ~ _2333;
    assign _6005 = g_rx_push_0 & _556;
    assign _6007 = _6005 & _6006;
    assign _6009 = _6007 & _6008;
    assign _236 = _6009;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_resid_chk_0 <= _2753;
        else
            g_resid_chk_0 <= _236;
    end
    assign _6029 = g_resid_chk_0 ? _6028 : _6020;
    assign _6031 = _2333 ? _2753 : _6029;
    assign _6033 = _3158 ? _2753 : _6031;
    assign _237 = _6033;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1103 <= _2753;
        else
            _1103 <= _237;
    end
    assign _1108 = _1103 & _1107;
    assign _1096 = _579[2:2];
    assign _1097 = _1096 ^ f_slot;
    assign _1098 = _630 & _1097;
    assign _1099 = ~ _1098;
    assign _1100 = _1095 & _1099;
    assign _239 = host_match_mask;
    assign _1086 = 8'b11111110;
    assign _1087 = _243 ? _239 : _1086;
    assign _241 = host_match_addr;
    assign _1082 = _241[6:0];
    assign _1083 = { _1082,
                     gnd };
    assign _243 = host_match8;
    assign _1084 = _243 ? _241 : _1083;
    assign _1085 = f_rx_sr ^ _1084;
    assign _1088 = _1085 & _1087;
    assign f_match_a = _1088 == _1865;
    assign _1078 = _245[7:7];
    assign _1076 = _245[6:6];
    assign _1074 = _245[5:5];
    assign _1072 = _245[4:4];
    assign _1070 = _245[3:3];
    assign _1068 = _245[2:2];
    assign _1066 = _245[1:1];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6107 <= _1865;
        else
            _6107 <= _6104;
    end
    assign _6050 = f_w_rx_op == _2816;
    assign _6048 = f_w_rx_op == _1927;
    assign _6051 = _6048 | _6050;
    assign _6052 = _1784 & _6051;
    assign _6099 = _6052 ? _6098 : _1865;
    assign _6101 = _6046 ? _1865 : _6099;
    assign _244 = _6101;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6104 <= _1865;
        else
            _6104 <= _244;
    end
    assign _6108 = _630 ? _6107 : _6104;
    assign _245 = _6108;
    assign _1065 = _245[0:0];
    assign _1067 = _1065 ^ _1066;
    assign _1069 = _1067 ^ _1068;
    assign _1071 = _1069 ^ _1070;
    assign _1073 = _1071 ^ _1072;
    assign _1075 = _1073 ^ _1074;
    assign _1077 = _1075 ^ _1076;
    assign _1079 = _1077 ^ _1078;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6116 <= _2753;
        else
            _6116 <= _6113;
    end
    assign _6042 = ~ _1912;
    assign _6040 = f_w_rx_pin[1:1];
    assign _6039 = f_w_rx_op == _2025;
    assign _6041 = _6039 & _6040;
    assign _6043 = _6041 & _6042;
    assign _6036 = f_w_rx_pin[2:2];
    assign _6035 = f_w_rx_op == _2841;
    assign _6037 = _6035 & _6036;
    assign _6044 = _6037 | _6043;
    assign _6045 = _1784 & _6044;
    assign _6046 = f_start_ok | _6045;
    assign _6110 = _6046 ? _2753 : _1080;
    assign _246 = _6110;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6113 <= _2753;
        else
            _6113 <= _246;
    end
    assign _6117 = _630 ? _6116 : _6113;
    assign _247 = _6117;
    assign _1080 = _247 ^ _1079;
    assign _1063 = f_rx_sr[7:7];
    assign _1061 = f_rx_sr[6:6];
    assign _1059 = f_rx_sr[5:5];
    assign _1057 = f_rx_sr[4:4];
    assign _1055 = f_rx_sr[3:3];
    assign _1053 = f_rx_sr[2:2];
    assign _1051 = f_rx_sr[1:1];
    assign _1050 = f_rx_sr[0:0];
    assign _1052 = _1050 ^ _1051;
    assign _1054 = _1052 ^ _1053;
    assign _1056 = _1054 ^ _1055;
    assign _1058 = _1056 ^ _1057;
    assign _1060 = _1058 ^ _1059;
    assign _1062 = _1060 ^ _1061;
    assign _1064 = _1062 ^ _1063;
    assign _249 = host_par_run;
    assign f_flag6 = _249 ? _1080 : _1064;
    assign _6176 = 6'b000000;
    assign _6159 = f_rx_used + _5931;
    assign _6157 = f_rx_used - _5931;
    assign _6160 = _4853 ? _6159 : _6157;
    assign _6153 = f_rx_rc - _5931;
    assign _6154 = _4867 ? _6153 : f_rx_rc;
    assign _6149 = ~ _391;
    assign _6143 = ~ f_eng_push;
    assign _6144 = _6126 & _6143;
    assign _6132 = _6126 & f_eng_push;
    assign _6131 = _6130 | _6126;
    assign _6133 = _3398 ? _6132 : _6131;
    assign _6122 = ~ _3398;
    assign _6127 = _6122 & _6126;
    assign _6134 = f_eng_wait ? _6133 : _6127;
    assign _6119 = ~ f_eng_push;
    assign _6118 = ~ f_eng_wait;
    assign _6120 = _6118 & _6119;
    assign _6121 = _391 | _6120;
    assign _6136 = _6121 ? _2753 : _6134;
    assign _250 = _6136;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6130 <= _2753;
        else
            _6130 <= _250;
    end
    assign _6145 = _6130 | _6144;
    assign _6142 = f_eng_wait & _3398;
    assign _6146 = _6142 & _6145;
    assign _6139 = ~ f_eng_push;
    assign _6140 = _6139 | _3398;
    assign _5834 = f_w_rx_pin[1:1];
    assign _5832 = ~ f_entry_now;
    assign _5833 = _1915 & _5832;
    assign _5835 = _5833 & _5834;
    assign _6123 = _5835 & _1048;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6126 <= _2753;
        else
            _6126 <= _6123;
    end
    assign _6137 = ~ f_eng_wait;
    assign _6138 = _6137 & _6126;
    assign _6141 = _6138 & _6140;
    assign _6147 = _6141 | _6146;
    assign _251 = _6147;
    assign _6150 = _251 & _6149;
    assign _6148 = ~ _389;
    assign _6151 = _6148 | _6150;
    assign _6162 = _6151 ? _6161 : _6154;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6165 <= _6176;
        else
            _6165 <= _6162;
    end
    assign f_rx_rc = _6165;
    assign _4849 = f_rx_rc == _6176;
    assign _4866 = ~ _4849;
    assign _254 = host_rx_pop;
    assign _4867 = _254 & _4866;
    assign _4852 = ~ _391;
    assign _4850 = ~ _1044;
    assign _6172 = ~ _6171;
    assign _6168 = f_eng_wait | f_eng_push;
    assign _6166 = _3336 | _3351;
    assign _6167 = _3304 | _6166;
    assign _6169 = _6167 | _6168;
    assign _6173 = _6169 & _6172;
    assign f_rx_push = _6173;
    assign _4851 = f_rx_push & _4850;
    assign _4853 = _4851 & _4852;
    assign _6155 = _4853 ^ _4867;
    assign _6161 = _6155 ? _6160 : f_rx_used;
    assign _6174 = _391 ? _6154 : _6161;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6177 <= _6176;
        else
            _6177 <= _6174;
    end
    assign f_rx_used = _6177;
    assign _1044 = f_rx_used == _3593;
    assign _1049 = _1044 & _1048;
    assign _1030 = f_rx_sr[0:0];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6232 <= _1865;
        else
            _6232 <= _6229;
    end
    assign _6222 = f_tx_sr[7:1];
    assign _6223 = { vdd,
                     _6222 };
    assign _6218 = f_tx_sr[7:4];
    assign _6219 = { _3035,
                     _6218 };
    assign _6215 = f_tx_sr[7:2];
    assign _6216 = { _2025,
                     _6215 };
    assign _6212 = f_tx_sr[7:1];
    assign _6213 = { vdd,
                     _6212 };
    assign _1833 = f_w_rx_pin[1:0];
    assign _1826 = f_w_rx_op == _2841;
    assign _1834 = _1826 ? _1833 : _2841;
    always @* begin
        case (_1834)
        0:
            _6221 = _6213;
        1:
            _6221 = _6216;
        2:
            _6221 = _6219;
        default:
            _6221 = _3325;
        endcase
    end
    assign _6224 = f_entry_now ? _6223 : _6221;
    assign _6210 = _5651[7:7];
    assign _6209 = _5651[6:6];
    assign _6208 = _5651[5:5];
    assign _6207 = _5651[4:4];
    assign _6206 = _5651[3:3];
    assign _6205 = _5651[2:2];
    assign _6204 = _5651[1:1];
    assign _6203 = _5651[0:0];
    assign _6211 = { _6203,
                     _6204,
                     _6205,
                     _6206,
                     _6207,
                     _6208,
                     _6209,
                     _6210 };
    assign _6183 = f_tb_infl ? _2796 : f_tb_ok;
    assign _6185 = _6178 ? _2753 : _6183;
    assign _6187 = _2890 ? _2753 : _6185;
    assign _257 = _6187;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_ok <= _2753;
        else
            f_tb_ok <= _257;
    end
    assign _5645 = f_tb_ok & _2021;
    assign _5646 = ~ _5645;
    assign _5647 = { _5646,
                     _5646 };
    assign _5648 = { _5647,
                     _5647 };
    assign _5649 = { _5648,
                     _5648 };
    assign _6197 = _6178 ? _2753 : f_tb_rd;
    assign _6199 = _6189 ? _2753 : _6197;
    assign _6201 = _2890 ? _2753 : _6199;
    assign _258 = _6201;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_infl <= _2753;
        else
            f_tb_infl <= _258;
    end
    assign _6202 = f_tb_infl ? _3132 : f_tb_q;
    assign _259 = _6202;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_q <= _1865;
        else
            f_tb_q <= _259;
    end
    assign _5650 = f_tb_q | _5649;
    assign _5641 = _1042 ? _3325 : _5639;
    assign _5651 = f_tb_load ? _5650 : _5641;
    always @* begin
        case (f_a_tx_op)
        0:
            _6225 = f_tx_sr;
        1:
            _6225 = _5651;
        2:
            _6225 = _6211;
        default:
            _6225 = _6224;
        endcase
    end
    assign _6226 = f_act_en ? _6225 : f_tx_sr;
    assign _260 = _6226;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6229 <= _1865;
        else
            _6229 <= _260;
    end
    assign _6233 = _630 ? _6232 : _6229;
    assign f_tx_sr = _6233;
    assign _1029 = f_tx_sr[0:0];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6250 <= _1865;
        else
            _6250 <= _3104;
    end
    assign _263 = host_cnt_b;
    assign _6244 = _269 + _3329;
    assign _265 = host_cnt_a;
    assign _267 = host_cnt_updown;
    assign _6245 = _267 ? _6244 : _265;
    assign _6242 = _269 - _3329;
    assign _6239 = _718[30:29];
    assign _6237 = _1261[99:98];
    assign _6236 = _1255[99:98];
    assign _6235 = _1249[99:98];
    assign _6234 = _646[99:98];
    always @* begin
        case (f_winner)
        0:
            _6238 = _6234;
        1:
            _6238 = _6235;
        2:
            _6238 = _6236;
        default:
            _6238 = _6237;
        endcase
    end
    assign _6240 = f_entry_now ? _6239 : _6238;
    always @* begin
        case (_6240)
        0:
            _6246 = _269;
        1:
            _6246 = _6242;
        2:
            _6246 = _6245;
        default:
            _6246 = _263;
        endcase
    end
    assign _6247 = f_act_en ? _6246 : _269;
    assign _268 = _6247;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3104 <= _1865;
        else
            _3104 <= _268;
    end
    assign _6251 = _630 ? _6250 : _3104;
    assign _269 = _6251;
    assign _1028 = _269 == _1865;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6271 <= _2753;
        else
            _6271 <= _6268;
    end
    assign f_tx_head_mark = _5638[8:8];
    assign _6262 = { f_tx_head_mark,
                     _5639 };
    assign _6263 = _6262[8:8];
    assign _1041 = ~ _1040;
    assign _1042 = f_tx_empty | _1041;
    assign _6259 = ~ _1042;
    assign _6258 = ~ f_tb_load;
    assign _6260 = _6258 & _6259;
    assign _6264 = _6260 & _6263;
    assign _6255 = f_a_tx_op == _2816;
    assign _6253 = f_a_tx_op == _1927;
    assign _6256 = _6253 | _6255;
    assign _6257 = f_act_en & _6256;
    assign _6265 = _6257 ? _6264 : f_tx_last;
    assign _270 = _6265;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6268 <= _2753;
        else
            _6268 <= _270;
    end
    assign _6272 = _630 ? _6271 : _6268;
    assign f_tx_last = _6272;
    assign _1391 = _1249[62:62];
    assign _1390 = _1388 == _2758;
    assign _1392 = _1390 & _1391;
    assign _1393 = _1392 & f_tx_last;
    assign _1394 = ~ _1393;
    assign _1388 = _1249[61:58];
    always @* begin
        case (_1388)
        0:
            _1395 = _1394;
        1:
            _1395 = _1028;
        2:
            _1395 = _1029;
        3:
            _1395 = _1030;
        4:
            _1395 = _1042;
        5:
            _1395 = _1049;
        6:
            _1395 = f_flag6;
        7:
            _1395 = f_match_a;
        8:
            _1395 = _1100;
        9:
            _1395 = _1108;
        10:
            _1395 = _1116;
        11:
            _1395 = _1124;
        12:
            _1395 = _1134;
        13:
            _1395 = f_flag13;
        14:
            _1395 = _1169;
        default:
            _1395 = f_flag15;
        endcase
    end
    assign _1396 = _1395 ^ _1391;
    assign _1383 = _1249[57:42];
    assign _1385 = _1383 == _4108;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1378 <= _1715;
        else
            _1378 <= _1375;
    end
    assign _1369 = _698[105:90];
    assign _1368 = _277[105:90];
    assign _1366 = f_beat == _2782;
    assign _1367 = f_in_fetch & _1366;
    assign _1370 = _1367 ? _1369 : _1368;
    assign _1371 = { gnd,
                     _1370 };
    assign _1372 = _1371 + _1350;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1375 <= _1715;
        else
            _1375 <= _1372;
    end
    assign _1379 = _630 ? _1378 : _1375;
    assign _1380 = _1379 < _1297;
    assign _1381 = ~ _1380;
    assign _1361 = _1249[41:26];
    assign _1363 = _1361 == _1767;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1357 <= _1715;
        else
            _1357 <= _1354;
    end
    assign _1350 = { _1643,
                     _1349 };
    assign _1302 = _698[89:74];
    assign _1301 = _277[89:74];
    assign _1299 = f_beat == _2782;
    assign _1300 = f_in_fetch & _1299;
    assign _1303 = _1300 ? _1302 : _1301;
    assign _1304 = { gnd,
                     _1303 };
    assign _1351 = _1304 + _1350;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1354 <= _1715;
        else
            _1354 <= _1351;
    end
    assign _1358 = _630 ? _1357 : _1354;
    assign _1297 = { gnd,
                     _1294 };
    assign _1359 = _1297 < _1358;
    assign _1360 = ~ _1359;
    assign _1364 = _1360 | _1363;
    assign _1382 = _1364 & _1381;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6308 <= _1767;
        else
            _6308 <= _6305;
    end
    assign _6299 = { _4128,
                     _6298 };
    assign _6292 = f_pre_fix & f_tick;
    assign _6293 = { _8111,
                     _6292 };
    assign _6289 = _273 + _8108;
    assign _6285 = _273 == _4108;
    assign _6286 = ~ _6285;
    assign _6287 = f_tick & _6286;
    assign _6290 = _6287 ? _6289 : _273;
    assign _6282 = f_ent_rst[2:2];
    assign _6283 = f_pre_fix & _6282;
    assign _6294 = _6283 ? _6293 : _6290;
    assign _6280 = f_a_rst[2:2];
    assign _6281 = f_act_en & _6280;
    assign _6300 = _6281 ? _6299 : _6294;
    assign _6302 = f_start_ok ? _1767 : _6300;
    assign _272 = _6302;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6305 <= _1767;
        else
            _6305 <= _272;
    end
    assign _6309 = _630 ? _6308 : _6305;
    assign _273 = _6309;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8067 <= _1767;
        else
            _8067 <= _8064;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1747 <= _2787;
        else
            _1747 <= _1744;
    end
    assign _1679 = _1649[0:0];
    assign _1681 = _1679 ? _974 : _2787;
    assign _1676 = _1649[1:1];
    assign _1678 = _1676 ? _944 : _2787;
    assign _1682 = _1678 < _1681;
    assign _1683 = _1682 ? _1681 : _1678;
    assign _1671 = _1649[2:2];
    assign _1673 = _1671 ? _912 : _2787;
    assign _1668 = _1649[3:3];
    assign _1670 = _1668 ? _882 : _2787;
    assign _1674 = _1670 < _1673;
    assign _1675 = _1674 ? _1673 : _1670;
    assign _1684 = _1675 < _1683;
    assign _1685 = _1684 ? _1683 : _1675;
    assign _1661 = _1649[4:4];
    assign _1663 = _1661 ? _848 : _2787;
    assign _1658 = _1649[5:5];
    assign _1660 = _1658 ? _818 : _2787;
    assign _1664 = _1660 < _1663;
    assign _1665 = _1664 ? _1663 : _1660;
    assign _1653 = _1649[6:6];
    assign _1655 = _1653 ? _786 : _2787;
    assign _1648 = _698[39:32];
    assign _1647 = _610[39:32];
    assign _1645 = f_beat == _2776;
    assign _1646 = f_in_fetch & _1645;
    assign _1649 = _1646 ? _1648 : _1647;
    assign _1650 = _1649[7:7];
    assign _1652 = _1650 ? _756 : _2787;
    assign _1656 = _1652 < _1655;
    assign _1657 = _1656 ? _1655 : _1652;
    assign _1666 = _1657 < _1665;
    assign _1667 = _1666 ? _1665 : _1657;
    assign _1686 = _1667 < _1685;
    assign _1687 = _1686 ? _1685 : _1667;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1744 <= _2787;
        else
            _1744 <= _1687;
    end
    assign f_adjage3 = _630 ? _1747 : _1744;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1578 <= _2787;
        else
            _1578 <= _1575;
    end
    assign _1510 = _1480[0:0];
    assign _1512 = _1510 ? _974 : _2787;
    assign _1507 = _1480[1:1];
    assign _1509 = _1507 ? _944 : _2787;
    assign _1513 = _1509 < _1512;
    assign _1514 = _1513 ? _1512 : _1509;
    assign _1502 = _1480[2:2];
    assign _1504 = _1502 ? _912 : _2787;
    assign _1499 = _1480[3:3];
    assign _1501 = _1499 ? _882 : _2787;
    assign _1505 = _1501 < _1504;
    assign _1506 = _1505 ? _1504 : _1501;
    assign _1515 = _1506 < _1514;
    assign _1516 = _1515 ? _1514 : _1506;
    assign _1492 = _1480[4:4];
    assign _1494 = _1492 ? _848 : _2787;
    assign _1489 = _1480[5:5];
    assign _1491 = _1489 ? _818 : _2787;
    assign _1495 = _1491 < _1494;
    assign _1496 = _1495 ? _1494 : _1491;
    assign _1484 = _1480[6:6];
    assign _1486 = _1484 ? _786 : _2787;
    assign _1479 = _698[55:48];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6317 <= _8155;
        else
            _6317 <= _2825;
    end
    assign _6312 = f_beat == _2780;
    assign _6313 = _6312 ? _698 : _275;
    assign _6310 = _615 == _1927;
    assign _6314 = _6310 ? _6313 : _275;
    assign _274 = _6314;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2825 <= _8155;
        else
            _2825 <= _274;
    end
    assign _6318 = _630 ? _6317 : _2825;
    assign _275 = _6318;
    assign _1478 = _275[55:48];
    assign _1476 = f_beat == _2780;
    assign _1477 = f_in_fetch & _1476;
    assign _1480 = _1477 ? _1479 : _1478;
    assign _1481 = _1480[7:7];
    assign _1483 = _1481 ? _756 : _2787;
    assign _1487 = _1483 < _1486;
    assign _1488 = _1487 ? _1486 : _1483;
    assign _1497 = _1488 < _1496;
    assign _1498 = _1497 ? _1496 : _1488;
    assign _1517 = _1498 < _1516;
    assign _1518 = _1517 ? _1516 : _1498;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1575 <= _2787;
        else
            _1575 <= _1518;
    end
    assign f_adjage2 = _630 ? _1578 : _1575;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1409 <= _2787;
        else
            _1409 <= _1406;
    end
    assign _1341 = _1311[0:0];
    assign _1343 = _1341 ? _974 : _2787;
    assign _1338 = _1311[1:1];
    assign _1340 = _1338 ? _944 : _2787;
    assign _1344 = _1340 < _1343;
    assign _1345 = _1344 ? _1343 : _1340;
    assign _1333 = _1311[2:2];
    assign _1335 = _1333 ? _912 : _2787;
    assign _1330 = _1311[3:3];
    assign _1332 = _1330 ? _882 : _2787;
    assign _1336 = _1332 < _1335;
    assign _1337 = _1336 ? _1335 : _1332;
    assign _1346 = _1337 < _1345;
    assign _1347 = _1346 ? _1345 : _1337;
    assign _1323 = _1311[4:4];
    assign _1325 = _1323 ? _848 : _2787;
    assign _1320 = _1311[5:5];
    assign _1322 = _1320 ? _818 : _2787;
    assign _1326 = _1322 < _1325;
    assign _1327 = _1326 ? _1325 : _1322;
    assign _1315 = _1311[6:6];
    assign _1317 = _1315 ? _786 : _2787;
    assign _1310 = _698[71:64];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6326 <= _8155;
        else
            _6326 <= _2829;
    end
    assign _6321 = f_beat == _2782;
    assign _6322 = _6321 ? _698 : _277;
    assign _6319 = _615 == _1927;
    assign _6323 = _6319 ? _6322 : _277;
    assign _276 = _6323;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2829 <= _8155;
        else
            _2829 <= _276;
    end
    assign _6327 = _630 ? _6326 : _2829;
    assign _277 = _6327;
    assign _1309 = _277[71:64];
    assign _1307 = f_beat == _2782;
    assign _1308 = f_in_fetch & _1307;
    assign _1311 = _1308 ? _1310 : _1309;
    assign _1312 = _1311[7:7];
    assign _1314 = _1312 ? _756 : _2787;
    assign _1318 = _1314 < _1317;
    assign _1319 = _1318 ? _1317 : _1314;
    assign _1328 = _1319 < _1327;
    assign _1329 = _1328 ? _1327 : _1319;
    assign _1348 = _1329 < _1347;
    assign _1349 = _1348 ? _1347 : _1329;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1406 <= _2787;
        else
            _1406 <= _1349;
    end
    assign f_adjage1 = _630 ? _1409 : _1406;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1199 <= _2787;
        else
            _1199 <= _1196;
    end
    assign _972 = { _2841,
                    f_tick };
    assign _969 = { _2841,
                    f_tick };
    assign _966 = f_tage0 + _2785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6338 <= _2787;
        else
            _6338 <= _6335;
    end
    assign _6329 = _615 == _2816;
    assign _6331 = _6329 ? _2787 : f_tage0;
    assign _6328 = _615 == _1927;
    assign _6332 = _6328 ? _973 : _6331;
    assign _278 = _6332;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6335 <= _2787;
        else
            _6335 <= _278;
    end
    assign _6339 = _630 ? _6338 : _6335;
    assign f_tage0 = _6339;
    assign _961 = f_tage0 == _1997;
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
    assign _974 = _949 ? _973 : _2787;
    assign _946 = _708[0:0];
    assign _975 = _946 ? _974 : _2787;
    assign _942 = { _2841,
                    f_tick };
    assign _939 = { _2841,
                    f_tick };
    assign _936 = f_tage1 + _2785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6350 <= _2787;
        else
            _6350 <= _6347;
    end
    assign _6341 = _615 == _2816;
    assign _6343 = _6341 ? _2787 : f_tage1;
    assign _6340 = _615 == _1927;
    assign _6344 = _6340 ? _943 : _6343;
    assign _280 = _6344;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6347 <= _2787;
        else
            _6347 <= _280;
    end
    assign _6351 = _630 ? _6350 : _6347;
    assign f_tage1 = _6351;
    assign _931 = f_tage1 == _1997;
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
    assign _944 = _919 ? _943 : _2787;
    assign _916 = _708[1:1];
    assign _945 = _916 ? _944 : _2787;
    assign _976 = _945 < _975;
    assign _977 = _976 ? _975 : _945;
    assign _910 = { _2841,
                    f_tick };
    assign _907 = { _2841,
                    f_tick };
    assign _904 = f_tage2 + _2785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6362 <= _2787;
        else
            _6362 <= _6359;
    end
    assign _6353 = _615 == _2816;
    assign _6355 = _6353 ? _2787 : f_tage2;
    assign _6352 = _615 == _1927;
    assign _6356 = _6352 ? _911 : _6355;
    assign _282 = _6356;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6359 <= _2787;
        else
            _6359 <= _282;
    end
    assign _6363 = _630 ? _6362 : _6359;
    assign f_tage2 = _6363;
    assign _899 = f_tage2 == _1997;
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
    assign _912 = _887 ? _911 : _2787;
    assign _884 = _708[2:2];
    assign _913 = _884 ? _912 : _2787;
    assign _880 = { _2841,
                    f_tick };
    assign _877 = { _2841,
                    f_tick };
    assign _874 = f_tage3 + _2785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6374 <= _2787;
        else
            _6374 <= _6371;
    end
    assign _6365 = _615 == _2816;
    assign _6367 = _6365 ? _2787 : f_tage3;
    assign _6364 = _615 == _1927;
    assign _6368 = _6364 ? _881 : _6367;
    assign _284 = _6368;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6371 <= _2787;
        else
            _6371 <= _284;
    end
    assign _6375 = _630 ? _6374 : _6371;
    assign f_tage3 = _6375;
    assign _869 = f_tage3 == _1997;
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
    assign _882 = _857 ? _881 : _2787;
    assign _854 = _708[3:3];
    assign _883 = _854 ? _882 : _2787;
    assign _914 = _883 < _913;
    assign _915 = _914 ? _913 : _883;
    assign _978 = _915 < _977;
    assign _979 = _978 ? _977 : _915;
    assign _846 = { _2841,
                    f_tick };
    assign _843 = { _2841,
                    f_tick };
    assign _840 = f_tage4 + _2785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6386 <= _2787;
        else
            _6386 <= _6383;
    end
    assign _6377 = _615 == _2816;
    assign _6379 = _6377 ? _2787 : f_tage4;
    assign _6376 = _615 == _1927;
    assign _6380 = _6376 ? _847 : _6379;
    assign _286 = _6380;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6383 <= _2787;
        else
            _6383 <= _286;
    end
    assign _6387 = _630 ? _6386 : _6383;
    assign f_tage4 = _6387;
    assign _835 = f_tage4 == _1997;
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
    assign _848 = _823 ? _847 : _2787;
    assign _820 = _708[4:4];
    assign _849 = _820 ? _848 : _2787;
    assign _816 = { _2841,
                    f_tick };
    assign _813 = { _2841,
                    f_tick };
    assign _810 = f_tage5 + _2785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6398 <= _2787;
        else
            _6398 <= _6395;
    end
    assign _6389 = _615 == _2816;
    assign _6391 = _6389 ? _2787 : f_tage5;
    assign _6388 = _615 == _1927;
    assign _6392 = _6388 ? _817 : _6391;
    assign _288 = _6392;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6395 <= _2787;
        else
            _6395 <= _288;
    end
    assign _6399 = _630 ? _6398 : _6395;
    assign f_tage5 = _6399;
    assign _805 = f_tage5 == _1997;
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
    assign _818 = _793 ? _817 : _2787;
    assign _790 = _708[5:5];
    assign _819 = _790 ? _818 : _2787;
    assign _850 = _819 < _849;
    assign _851 = _850 ? _849 : _819;
    assign _784 = { _2841,
                    f_tick };
    assign _781 = { _2841,
                    f_tick };
    assign _778 = f_tage6 + _2785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6410 <= _2787;
        else
            _6410 <= _6407;
    end
    assign _6401 = _615 == _2816;
    assign _6403 = _6401 ? _2787 : f_tage6;
    assign _6400 = _615 == _1927;
    assign _6404 = _6400 ? _785 : _6403;
    assign _290 = _6404;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6407 <= _2787;
        else
            _6407 <= _290;
    end
    assign _6411 = _630 ? _6410 : _6407;
    assign f_tage6 = _6411;
    assign _773 = f_tage6 == _1997;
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
    assign _786 = _761 ? _785 : _2787;
    assign _758 = _708[6:6];
    assign _787 = _758 ? _786 : _2787;
    assign _754 = { _2841,
                    f_tick };
    assign _751 = { _2841,
                    f_tick };
    assign _748 = f_tage7 + _2785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6422 <= _2787;
        else
            _6422 <= _6419;
    end
    assign _6413 = _615 == _2816;
    assign _6415 = _6413 ? _2787 : f_tage7;
    assign _6412 = _615 == _1927;
    assign _6416 = _6412 ? _755 : _6415;
    assign _292 = _6416;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6419 <= _2787;
        else
            _6419 <= _292;
    end
    assign _6423 = _630 ? _6422 : _6419;
    assign f_tage7 = _6423;
    assign _734 = f_tage7 == _1997;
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
    assign _756 = _712 ? _755 : _2787;
    assign _707 = _698[87:80];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8017 <= _8155;
        else
            _8017 <= _2833;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _697 <= _8155;
        else
            _697 <= _587;
    end
    assign _8002 = _7874[0:0];
    assign _8003 = _7834 & _8002;
    assign _8001 = _7826[7:0];
    always @(posedge _625) begin
        if (_8003)
            _8004[_7818] <= _8001;
    end
    assign _8005 = _8004[_7818];
    always @(posedge _625) begin
        if (_7887)
            _8008 <= _8005;
    end
    assign _7994 = _7874[1:1];
    assign _7995 = _7834 & _7994;
    assign _7993 = _7826[15:8];
    always @(posedge _625) begin
        if (_7995)
            _7996[_7818] <= _7993;
    end
    assign _7997 = _7996[_7818];
    always @(posedge _625) begin
        if (_7887)
            _8000 <= _7997;
    end
    assign _7986 = _7874[2:2];
    assign _7987 = _7834 & _7986;
    assign _7985 = _7826[23:16];
    always @(posedge _625) begin
        if (_7987)
            _7988[_7818] <= _7985;
    end
    assign _7989 = _7988[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7992 <= _7989;
    end
    assign _7978 = _7874[3:3];
    assign _7979 = _7834 & _7978;
    assign _7977 = _7826[31:24];
    always @(posedge _625) begin
        if (_7979)
            _7980[_7818] <= _7977;
    end
    assign _7981 = _7980[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7984 <= _7981;
    end
    assign _7970 = _7874[4:4];
    assign _7971 = _7834 & _7970;
    assign _7969 = _7826[39:32];
    always @(posedge _625) begin
        if (_7971)
            _7972[_7818] <= _7969;
    end
    assign _7973 = _7972[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7976 <= _7973;
    end
    assign _7962 = _7874[5:5];
    assign _7963 = _7834 & _7962;
    assign _7961 = _7826[47:40];
    always @(posedge _625) begin
        if (_7963)
            _7964[_7818] <= _7961;
    end
    assign _7965 = _7964[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7968 <= _7965;
    end
    assign _7954 = _7874[6:6];
    assign _7955 = _7834 & _7954;
    assign _7953 = _7826[55:48];
    always @(posedge _625) begin
        if (_7955)
            _7956[_7818] <= _7953;
    end
    assign _7957 = _7956[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7960 <= _7957;
    end
    assign _7946 = _7874[7:7];
    assign _7947 = _7834 & _7946;
    assign _7945 = _7826[63:56];
    always @(posedge _625) begin
        if (_7947)
            _7948[_7818] <= _7945;
    end
    assign _7949 = _7948[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7952 <= _7949;
    end
    assign _7938 = _7874[8:8];
    assign _7939 = _7834 & _7938;
    assign _7937 = _7826[71:64];
    always @(posedge _625) begin
        if (_7939)
            _7940[_7818] <= _7937;
    end
    assign _7941 = _7940[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7944 <= _7941;
    end
    assign _7930 = _7874[9:9];
    assign _7931 = _7834 & _7930;
    assign _7929 = _7826[79:72];
    always @(posedge _625) begin
        if (_7931)
            _7932[_7818] <= _7929;
    end
    assign _7933 = _7932[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7936 <= _7933;
    end
    assign _7922 = _7874[10:10];
    assign _7923 = _7834 & _7922;
    assign _7921 = _7826[87:80];
    always @(posedge _625) begin
        if (_7923)
            _7924[_7818] <= _7921;
    end
    assign _7925 = _7924[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7928 <= _7925;
    end
    assign _7914 = _7874[11:11];
    assign _7915 = _7834 & _7914;
    assign _7913 = _7826[95:88];
    always @(posedge _625) begin
        if (_7915)
            _7916[_7818] <= _7913;
    end
    assign _7917 = _7916[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7920 <= _7917;
    end
    assign _7906 = _7874[12:12];
    assign _7907 = _7834 & _7906;
    assign _7905 = _7826[103:96];
    always @(posedge _625) begin
        if (_7907)
            _7908[_7818] <= _7905;
    end
    assign _7909 = _7908[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7912 <= _7909;
    end
    assign _7898 = _7874[13:13];
    assign _7899 = _7834 & _7898;
    assign _7897 = _7826[111:104];
    always @(posedge _625) begin
        if (_7899)
            _7900[_7818] <= _7897;
    end
    assign _7901 = _7900[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7904 <= _7901;
    end
    assign _7890 = _7874[14:14];
    assign _7891 = _7834 & _7890;
    assign _7889 = _7826[119:112];
    always @(posedge _625) begin
        if (_7891)
            _7892[_7818] <= _7889;
    end
    assign _7893 = _7892[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7896 <= _7893;
    end
    assign _7885 = ~ _7833;
    assign _7882 = f_pkt_g0 | f_pkt_g1;
    assign _7883 = _7882 | f_tb_rd;
    assign _7884 = _7883 | f_pkt_gh;
    assign _7886 = _7884 & _7885;
    assign _7881 = f_fetch_rd | f_sweeping;
    assign _7887 = _7881 | _7886;
    assign _7873 = _7865 & _7863;
    assign _7872 = _7865 & _7861;
    assign _7871 = _7865 & _7859;
    assign _7870 = _7865 & _7857;
    assign _7869 = _7865 & _7854;
    assign _7868 = _7865 & _7851;
    assign _7867 = _7865 & _7847;
    assign _7865 = ~ _7838;
    assign _7866 = _7865 & _7843;
    assign _7863 = _7856 & _7853;
    assign _7864 = _7838 & _7863;
    assign _7861 = _7856 & _7850;
    assign _7862 = _7838 & _7861;
    assign _7859 = _7856 & _7846;
    assign _7860 = _7838 & _7859;
    assign _7856 = ~ _7839;
    assign _7857 = _7856 & _7842;
    assign _7858 = _7838 & _7857;
    assign _7853 = _7849 & _7845;
    assign _7854 = _7839 & _7853;
    assign _7855 = _7838 & _7854;
    assign _7849 = ~ _7840;
    assign _7850 = _7849 & _7841;
    assign _7851 = _7839 & _7850;
    assign _7852 = _7838 & _7851;
    assign _7845 = ~ _7841;
    assign _7846 = _7840 & _7845;
    assign _7847 = _7839 & _7846;
    assign _7848 = _7838 & _7847;
    assign _7841 = _7837[0:0];
    assign _7840 = _7837[1:1];
    assign _7842 = _7840 & _7841;
    assign _7839 = _7837[2:2];
    assign _7843 = _7839 & _7842;
    assign _7836 = _318[3:0];
    assign _7835 = _6756[3:0];
    assign _7837 = f_store_we ? _7836 : _7835;
    assign _7838 = _7837[3:3];
    assign _7844 = _7838 & _7843;
    assign _7874 = { _7844,
                     _7848,
                     _7852,
                     _7855,
                     _7858,
                     _7860,
                     _7862,
                     _7864,
                     _7866,
                     _7867,
                     _7868,
                     _7869,
                     _7870,
                     _7871,
                     _7872,
                     _7873 };
    assign _7875 = _7874[15:15];
    assign _7832 = f_pkt_gh & _6501;
    assign _7829 = f_pkt_g1 & _3023;
    assign _7828 = f_pkt_g0 & _2983;
    assign _7830 = _7828 | _7829;
    assign _7831 = _7830 | f_tb_wr;
    assign _7833 = _7831 | _7832;
    assign _7834 = f_store_we | _7833;
    assign _7876 = _7834 & _7875;
    assign _295 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _6430 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _297 = _6430;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wd0 <= _1865;
        else
            f_pkt_wd0 <= _297;
    end
    assign f_pkt_pd1 = g_byte;
    assign _6437 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _299 = _6437;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wd1 <= _1865;
        else
            f_pkt_wd1 <= _299;
    end
    assign _6441 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _300 = _6441;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_w <= _1865;
        else
            f_tb_w <= _300;
    end
    assign _302 = host_pkt_wdata;
    assign _6449 = _6445 ? _302 : _6448;
    assign _303 = _6449;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6448 <= _1865;
        else
            _6448 <= _303;
    end
    assign _7819 = f_tb_wv ? f_tb_w : _6448;
    assign _7820 = f_pkt_g1 ? f_pkt_wd1 : _7819;
    assign _7821 = f_pkt_g0 ? f_pkt_wd0 : _7820;
    assign _7822 = f_store_we ? _295 : _7821;
    assign _7823 = { _7822,
                     _7822 };
    assign _7824 = { _7823,
                     _7823 };
    assign _7825 = { _7824,
                     _7824 };
    assign _7826 = { _7825,
                     _7825 };
    assign _7827 = _7826[127:120];
    always @(posedge _625) begin
        if (_7876)
            _7877[_7818] <= _7827;
    end
    assign _7816 = f_beat[1:0];
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6478 <= _6176;
        else
            _6478 <= _2805;
    end
    assign _305 = host_start_loc_b;
    assign _307 = host_start_loc;
    assign _6474 = f_slot ? _305 : _307;
    assign _6467 = _1261[110:105];
    assign _6466 = _1255[110:105];
    assign _6465 = _1249[110:105];
    assign _6464 = _646[110:105];
    always @* begin
        case (f_winner)
        0:
            _6468 = _6464;
        1:
            _6468 = _6465;
        2:
            _6468 = _6466;
        default:
            _6468 = _6467;
        endcase
    end
    assign _6469 = _6468 == _315;
    assign _6470 = ~ _6469;
    assign _6471 = _6470 ? _6468 : _315;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6457 <= _6176;
        else
            _6457 <= _6454;
    end
    assign _309 = host_recover_loc_b;
    assign _311 = host_recover_loc;
    assign _6450 = f_slot ? _309 : _311;
    assign _6451 = f_start_ok ? _6450 : _313;
    assign _312 = _6451;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6454 <= _6176;
        else
            _6454 <= _312;
    end
    assign _6458 = _630 ? _6457 : _6454;
    assign _313 = _6458;
    assign f_policy = _718[59:58];
    assign _6461 = f_policy == _2816;
    assign _6462 = _6461 ? _313 : _315;
    assign _6463 = f_viol_now ? _6462 : _315;
    assign _6472 = _1784 ? _6471 : _6463;
    assign _6459 = _615 == _2816;
    assign _6473 = _6459 ? _6472 : _315;
    assign _6475 = f_start_ok ? _6474 : _6473;
    assign _314 = _6475;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2805 <= _6176;
        else
            _2805 <= _314;
    end
    assign _6479 = _630 ? _6478 : _2805;
    assign _315 = _6479;
    assign _7817 = { _315,
                     _7816 };
    assign _6482 = 13'b0000000000001;
    assign _6483 = f_sw_cnt + _6482;
    assign _6481 = _5169 ? _4128 : f_sw_cnt;
    assign _6484 = f_sweeping ? _6483 : _6481;
    assign _316 = _6484;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_sw_cnt <= _4128;
        else
            f_sw_cnt <= _316;
    end
    assign _7814 = f_sw_cnt[11:4];
    assign _318 = host_rec_waddr;
    assign _7812 = _318[11:4];
    assign _6754 = f_pkt_addr0[11:0];
    assign _6488 = f_pkt_addr0[11:0];
    assign _6489 = f_pkt_acc0 ? _6488 : f_pkt_wa0;
    assign _319 = _6489;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wa0 <= _3689;
        else
            f_pkt_wa0 <= _319;
    end
    assign _6755 = f_pkt_tx_req0 ? _6754 : f_pkt_wa0;
    assign _6751 = f_pkt_addr1[11:0];
    assign _6493 = f_pkt_addr1[11:0];
    assign _6494 = f_pkt_acc1 ? _6493 : f_pkt_wa1;
    assign _320 = _6494;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wa1 <= _3689;
        else
            f_pkt_wa1 <= _320;
    end
    assign _6752 = f_pkt_tx_req1 ? _6751 : f_pkt_wa1;
    assign _6498 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _321 = _6498;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_wa <= _3689;
        else
            f_tb_wa <= _321;
    end
    assign _6749 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _6444 = ~ f_sweeping;
    assign _323 = host_pkt_addr;
    assign _3935 = { gnd,
                     _323 };
    assign _3936 = _3935 < _2927;
    assign _3937 = _325 & _3936;
    assign _325 = host_pkt_we;
    assign _6502 = _6445 ? _325 : _6501;
    assign _326 = _6502;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6501 <= _2753;
        else
            _6501 <= _326;
    end
    assign _6511 = ~ _6501;
    assign _6512 = f_pkt_gh & _6511;
    assign _327 = _6512;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3109 <= _2753;
        else
            _3109 <= _327;
    end
    assign _6505 = ~ f_tb_rv;
    assign _6503 = ~ f_tb_wv;
    assign _6504 = _3026 & _6503;
    assign _6506 = _6504 & _6505;
    assign f_pkt_gh = _6506 & f_pkt_host_v;
    assign _6515 = f_pkt_gh ? _2753 : f_pkt_host_v;
    assign _6517 = _6445 ? _2796 : _6515;
    assign _6519 = f_spec_we ? _2753 : _6517;
    assign _328 = _6519;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_host_v <= _2753;
        else
            f_pkt_host_v <= _328;
    end
    assign _6520 = f_pkt_host_v | _3109;
    assign _329 = _6520;
    assign _3938 = _329 | _3937;
    assign _3939 = _331 & _3938;
    assign _6442 = ~ _3939;
    assign _331 = host_pkt_req;
    assign _6443 = _331 & _6442;
    assign _6445 = _6443 & _6444;
    assign _6524 = _6445 ? _323 : _6523;
    assign _332 = _6524;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6523 <= _3689;
        else
            _6523 <= _332;
    end
    assign _6190 = ~ f_tb_wv;
    assign _6191 = _3026 & _6190;
    assign f_tb_rd = _6191 & f_tb_rv;
    assign _6526 = f_tb_rd ? _2753 : f_tb_rv;
    assign _6528 = _6178 ? _2796 : _6526;
    assign _6188 = f_stop_me | _611;
    assign _6189 = _2021 & _6188;
    assign _6530 = _6189 ? _2753 : _6528;
    assign _6531 = _2890 ? _400 : _6530;
    assign _333 = _6531;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_rv <= _2753;
        else
            f_tb_rv <= _333;
    end
    assign _6543 = f_tb_wr ? _2753 : f_tb_wv;
    assign _3024 = f_pkt_tx_req1 | _3023;
    assign _3025 = ~ _3024;
    assign _2984 = f_pkt_tx_req0 | _2983;
    assign _2985 = ~ _2984;
    assign _2986 = _2946 & _2985;
    assign _3026 = _2986 & _3025;
    assign f_tb_wr = _3026 & f_tb_wv;
    assign _2934 = ~ f_tb_wv;
    assign _3028 = _2934 | f_tb_wr;
    assign _2917 = 4'b0101;
    assign _2918 = _335 < _2917;
    assign _2919 = ~ _2918;
    assign _2914 = 4'b0110;
    assign _2915 = _335 < _2914;
    assign _2916 = ~ _2915;
    assign _2911 = 4'b0111;
    assign _2912 = _335 < _2911;
    assign _2913 = ~ _2912;
    assign _2908 = 4'b1000;
    assign _2909 = _335 < _2908;
    assign _2910 = ~ _2909;
    assign _2905 = 4'b1001;
    assign _2906 = _335 < _2905;
    assign _2907 = ~ _2906;
    assign _2902 = 4'b1010;
    assign _2903 = _335 < _2902;
    assign _2904 = ~ _2903;
    assign _2899 = 4'b1011;
    assign _335 = host_tbl_size;
    assign _2900 = _335 < _2899;
    assign _2901 = ~ _2900;
    assign _2921 = { _2901,
                     _2904,
                     _2907,
                     _2910,
                     _2913,
                     _2916,
                     _2919,
                     _3035 };
    assign _2897 = 11'b00000000000;
    assign _6534 = f_tb_ptr[2:0];
    assign _6535 = { _6534,
                     f_rx_sr };
    assign _6532 = 11'b00000000001;
    assign _6533 = f_tb_ptr + _6532;
    assign _6536 = f_tb_addr ? _6535 : _6533;
    assign _6538 = f_tb_home ? _2897 : _6536;
    assign _2011 = f_w_rx_pin[1:0];
    assign _2013 = _2011 == _2816;
    assign f_tb_addr = _1887 & _2013;
    assign _2007 = f_w_rx_pin[1:0];
    assign _2009 = _2007 == _1927;
    assign f_tb_home = _1887 & _2009;
    assign _2015 = f_tb_home | f_tb_addr;
    assign _2016 = _2015 | f_tb_load;
    assign _2017 = _2016 | f_tb_store;
    assign _6178 = _2017 & _2021;
    assign _6539 = _6178 ? _6538 : f_tb_ptr;
    assign _2890 = f_start_ok & _2021;
    assign _6541 = _2890 ? _2897 : _6539;
    assign _336 = _6541;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_ptr <= _2897;
        else
            f_tb_ptr <= _336;
    end
    assign _2922 = f_tb_ptr & _2921;
    assign _2923 = { gnd,
                     _2922 };
    assign _338 = host_tbl_base;
    assign _2895 = { _338,
                     _2758 };
    assign f_tb_addr_now = _2895 | _2923;
    assign _2925 = { gnd,
                     f_tb_addr_now };
    assign _2928 = _2925 < _2927;
    assign _2929 = ~ _2928;
    assign _340 = host_tbl_ro;
    assign _2892 = ~ _340;
    assign _2018 = _579[4:4];
    assign _2019 = _2018 ^ f_slot;
    assign _2020 = _630 & _2019;
    assign _2021 = ~ _2020;
    assign _2891 = f_tb_store & _2021;
    assign _2893 = _2891 & _2892;
    assign _2930 = _2893 & _2929;
    assign f_tb_acc = _2930 & _3028;
    assign _6545 = f_tb_acc ? _2796 : _6543;
    assign _6547 = f_spec_we ? _2753 : _6545;
    assign _341 = _6547;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_tb_wv <= _2753;
        else
            f_tb_wv <= _341;
    end
    assign _6748 = f_tb_wv | f_tb_rv;
    assign _6750 = _6748 ? _6749 : _6523;
    assign _6753 = f_pkt_g1 ? _6752 : _6750;
    assign _2963 = ~ _2962;
    assign _2958 = ~ _2957;
    assign _7794 = ~ _2043;
    assign _7795 = _582 & _7794;
    assign _7796 = _7795 | _2036;
    assign _7799 = _7796 ? _1927 : _2816;
    assign _7787 = ~ _2357;
    assign _7788 = _2225 & _7787;
    assign _7789 = _1095 | _7788;
    assign _7790 = _7789 | _7779;
    assign _7792 = _7790 ? _2816 : _7786;
    assign _7773 = g_run_0 + _2785;
    assign _7770 = g_run_0 + _2785;
    assign _7766 = vdd == g_last_0;
    assign _7764 = g_run_0 == _2787;
    assign _7765 = ~ _7764;
    assign _7767 = _7765 & _7766;
    assign _7771 = _7767 ? _7770 : _2785;
    assign _7762 = _564 == _2816;
    assign _7774 = _7762 ? _7773 : _7771;
    assign _7775 = _7774 == _343;
    assign _7756 = g_run_0 + _2785;
    assign _7752 = gnd == g_last_0;
    assign _7750 = g_run_0 == _2787;
    assign _7751 = ~ _7750;
    assign _7753 = _7751 & _7752;
    assign _7757 = _7753 ? _7756 : _2785;
    assign _7748 = _564 == _2816;
    assign _7759 = _7748 ? _2787 : _7757;
    assign _7760 = _7759 == _343;
    assign _7776 = _3198 ? _7775 : _7760;
    assign _7777 = _2228 & _7776;
    assign _7778 = ~ _7777;
    assign _7744 = g_left_0 == _5931;
    assign _7742 = g_left_0 == _6176;
    assign _7745 = _5990 ? _7744 : _7742;
    assign _7737 = g_cnt_0 + _8108;
    assign _7738 = _7737 == _2246;
    assign _7735 = g_cnt_0 == _2246;
    assign _7739 = _2314 ? _7738 : _7735;
    assign _7733 = ~ _3207;
    assign _7731 = ~ g_hunt_0;
    assign _7732 = _2306 & _7731;
    assign _7734 = _7732 & _7733;
    assign _7740 = _7734 & _7739;
    assign _7746 = _7740 & _7745;
    assign _7779 = _7746 & _7778;
    assign _7781 = _7779 ? _2025 : _7730;
    assign _7783 = _3207 ? _2841 : _7781;
    assign _7727 = _2357 ? _7725 : _2025;
    assign _7721 = _2034 & _2062;
    assign _7723 = _7721 ? _2816 : g_mode_0;
    assign _7725 = _2038 ? _2816 : _7723;
    assign _7728 = _2225 ? _7727 : _7725;
    assign _7730 = _3173 ? _2841 : _7728;
    assign _2302 = _2296 == _1767;
    assign _2299 = _2117 == _2296;
    assign _2290 = _552[15:2];
    assign _2291 = { _2841,
                     _2290 };
    assign _2287 = _552[15:1];
    assign _2288 = { _2753,
                     _2287 };
    assign _2292 = _2288 + _2291;
    assign _2284 = _552[15:1];
    assign _2285 = { _2753,
                     _2284 };
    assign _2282 = _582 & _2064;
    assign _2293 = _2282 ? _2292 : _2285;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2296 <= _1767;
        else
            _2296 <= _2293;
    end
    assign _2297 = g_ph_0 == _2296;
    assign _2281 = ~ _2183;
    assign _2298 = _2281 & _2297;
    assign _2300 = _2176 ? _2299 : _2298;
    assign _2303 = _2074 ? _2302 : _2300;
    assign _7713 = ~ _2156;
    assign _7711 = ~ _3187;
    assign _7709 = ~ _2043;
    assign _7710 = _2064 & _7709;
    assign _7712 = _7710 & _7711;
    assign _7714 = _7712 & _7713;
    assign _7707 = ~ _5971;
    assign _7708 = g_hunt_0 & _7707;
    assign _7715 = _7708 & _7714;
    assign _7716 = _2307 ? _7715 : _7706;
    assign _3205 = _3198 == _3204;
    assign _3206 = ~ _3205;
    assign _343 = host_lane0_stuff_len;
    assign _7698 = g_run_0 + _2785;
    assign _7699 = _3198 ? _7698 : _2787;
    assign _7694 = g_run_0 + _2785;
    assign _7690 = _3198 == g_last_0;
    assign _7688 = g_run_0 == _2787;
    assign _7689 = ~ _7688;
    assign _7691 = _7689 & _7690;
    assign _7695 = _7691 ? _7694 : _2785;
    assign _7686 = _564 == _2816;
    assign _7700 = _7686 ? _7699 : _7695;
    assign _7701 = _3207 ? _7684 : _7700;
    assign _7680 = g_run_0 + _2785;
    assign _7681 = _6687 ? _7680 : _2787;
    assign _7676 = g_run_0 + _2785;
    assign _7672 = _6687 == g_last_0;
    assign _7670 = g_run_0 == _2787;
    assign _7671 = ~ _7670;
    assign _7673 = _7671 & _7672;
    assign _7677 = _7673 ? _7676 : _2785;
    assign _7668 = _564 == _2816;
    assign _7682 = _7668 ? _7681 : _7677;
    assign _7683 = _2357 ? _7682 : g_run_0;
    assign _2040 = ~ _582;
    assign _7665 = ~ _2977;
    assign _7658 = _2962 ? _2796 : _2957;
    assign _344 = _2957;
    assign _2265 = ~ _344;
    assign _2259 = _579[2:2];
    assign _2258 = _579[0:0];
    assign _2260 = _2258 ^ _2259;
    assign _2261 = _630 & _2260;
    assign _2262 = ~ _2261;
    assign _2263 = ~ _2262;
    assign _7456 = _518 + _5931;
    assign _7454 = _518 - _5931;
    assign _7457 = _5444 ? _7456 : _7454;
    assign _3306 = _518 == _3593;
    assign _5443 = ~ _3306;
    assign _5440 = ~ _516;
    assign _346 = host_tx_push;
    assign _5441 = _346 & _5440;
    assign _7450 = _6745 ? _3336 : _2753;
    assign _3346 = _579[3:3];
    assign _3345 = _579[0:0];
    assign _3347 = _3345 ^ _3346;
    assign _3348 = _630 & _3347;
    assign _3349 = ~ _3348;
    assign _3341 = _579[3:3];
    assign _3340 = _579[1:1];
    assign _3342 = _3340 ^ _3341;
    assign _3343 = _630 & _3342;
    assign _3344 = ~ _3343;
    assign _3350 = _516 ? _3349 : _3344;
    assign _3337 = _496 & _512;
    assign _3338 = ~ _3337;
    assign _2728 = ~ g_rx_push;
    assign _2722 = g_bitpos + _2785;
    assign _2717 = ~ _2591;
    assign g_tx_bit = _2583 & _2715;
    assign _2718 = g_tx_bit & _2717;
    assign _2719 = _2718 & g_data_left;
    assign _2720 = _2681 | _2719;
    assign _2723 = _2720 ? _2722 : g_bitpos;
    assign _2725 = _2723 == _2787;
    assign _2726 = ~ _2725;
    assign _2706 = ~ _471;
    assign _2705 = _2704 & _512;
    assign _2707 = _2705 & _2706;
    assign _2727 = _2707 & _2726;
    assign _2729 = _2727 & _2728;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2732 <= _2753;
        else
            _2732 <= _2729;
    end
    assign _2692 = _2691 & _471;
    assign _2693 = ~ _2692;
    assign _2683 = g_bitpos == _1997;
    assign _2677 = g_cnt[5:0];
    assign _2678 = _2677 < _461;
    assign _2679 = ~ _2678;
    assign _2673 = g_cnt[15:6];
    assign _2675 = _2673 == _4125;
    assign _2676 = ~ _2675;
    assign _2680 = _2676 | _2679;
    assign _2670 = ~ g_hunt;
    assign _7438 = ~ _2407;
    assign _7439 = _512 & _7438;
    assign _7440 = _7439 | _2400;
    assign _7443 = _7440 ? _1927 : _2816;
    assign _7431 = ~ _2715;
    assign _7432 = _2583 & _7431;
    assign _7433 = _1129 | _7432;
    assign _7434 = _7433 | _7423;
    assign _7436 = _7434 ? _2816 : _7430;
    assign _7417 = g_run + _2785;
    assign _7414 = g_run + _2785;
    assign _7410 = vdd == g_last;
    assign _7408 = g_run == _2787;
    assign _7409 = ~ _7408;
    assign _7411 = _7409 & _7410;
    assign _7415 = _7411 ? _7414 : _2785;
    assign _7406 = _499 == _2816;
    assign _7418 = _7406 ? _7417 : _7415;
    assign _7419 = _7418 == _350;
    assign _7400 = g_run + _2785;
    assign _7396 = gnd == g_last;
    assign _7394 = g_run == _2787;
    assign _7395 = ~ _7394;
    assign _7397 = _7395 & _7396;
    assign _7401 = _7397 ? _7400 : _2785;
    assign _7392 = _499 == _2816;
    assign _7403 = _7392 ? _2787 : _7401;
    assign _7404 = _7403 == _350;
    assign _7420 = _3270 ? _7419 : _7404;
    assign _7421 = _2586 & _7420;
    assign _7422 = ~ _7421;
    assign _7388 = g_left == _5931;
    assign _7386 = g_left == _6176;
    assign _7389 = _5908 ? _7388 : _7386;
    assign _7381 = g_cnt + _8108;
    assign _7382 = _7381 == _2604;
    assign _7379 = g_cnt == _2604;
    assign _7383 = _2672 ? _7382 : _7379;
    assign _7377 = ~ _3279;
    assign _7375 = ~ g_hunt;
    assign _7376 = _2664 & _7375;
    assign _7378 = _7376 & _7377;
    assign _7384 = _7378 & _7383;
    assign _7390 = _7384 & _7389;
    assign _7423 = _7390 & _7422;
    assign _7425 = _7423 ? _2025 : _7374;
    assign _7427 = _3279 ? _2841 : _7425;
    assign _7371 = _2715 ? _7369 : _2025;
    assign _7365 = _2398 & _2426;
    assign _7367 = _7365 ? _2816 : g_mode;
    assign _7369 = _2402 ? _2816 : _7367;
    assign _7372 = _2583 ? _7371 : _7369;
    assign _6578 = _2715 ? _6577 : _6550;
    assign _6579 = _2583 ? _6578 : _6550;
    assign _347 = _6579;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6550 <= _2753;
        else
            _6550 <= _347;
    end
    assign _6591 = ~ _6577;
    assign _6589 = ~ f_lane1_out;
    assign _6590 = _6577 ? f_lane1_out : _6589;
    always @* begin
        case (_506)
        0:
            _6592 = _6577;
        1:
            _6592 = _6590;
        2:
            _6592 = _6591;
        default:
            _6592 = _6577;
        endcase
    end
    assign _6593 = _2715 ? _6592 : _2796;
    assign _6594 = _2583 ? _6593 : f_lane1_out;
    assign _6586 = ~ _2582;
    assign _6583 = _506 == _2816;
    assign _6580 = ~ _512;
    assign _6581 = _2396 & _6580;
    assign _6584 = _6581 & _6583;
    assign _6585 = _6584 & _2663;
    assign _6587 = _6585 & _6586;
    assign _6595 = _6587 ? _6550 : _6594;
    assign _6597 = _3245 ? _2796 : _6595;
    assign _6599 = _2704 ? _2796 : _6597;
    assign _6601 = _2691 ? _2796 : _6599;
    assign _6603 = _3230 ? _2796 : _6601;
    assign _348 = _6603;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _348;
    end
    assign _3243 = _2419 == f_lane1_out;
    assign _3244 = ~ _3243;
    assign _2660 = _2654 == _1767;
    assign _2657 = _2478 == _2654;
    assign _2648 = _485[15:2];
    assign _2649 = { _2841,
                     _2648 };
    assign _2645 = _485[15:1];
    assign _2646 = { _2753,
                     _2645 };
    assign _2650 = _2646 + _2649;
    assign _2642 = _485[15:1];
    assign _2643 = { _2753,
                     _2642 };
    assign _2640 = _512 & _2428;
    assign _2651 = _2640 ? _2650 : _2643;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2654 <= _1767;
        else
            _2654 <= _2651;
    end
    assign _2655 = g_ph == _2654;
    assign _2639 = ~ _2544;
    assign _2656 = _2639 & _2655;
    assign _2658 = _2537 ? _2657 : _2656;
    assign _2661 = _2438 ? _2660 : _2658;
    assign _7357 = ~ _2517;
    assign _7355 = ~ _3259;
    assign _7353 = ~ _2407;
    assign _7354 = _2428 & _7353;
    assign _7356 = _7354 & _7355;
    assign _7358 = _7356 & _7357;
    assign _7351 = ~ _5879;
    assign _7352 = g_hunt & _7351;
    assign _7359 = _7352 & _7358;
    assign _7360 = _2665 ? _7359 : _7350;
    assign _3277 = _3270 == _3276;
    assign _3278 = ~ _3277;
    assign _350 = host_lane1_stuff_len;
    assign _7342 = g_run + _2785;
    assign _7343 = _3270 ? _7342 : _2787;
    assign _7338 = g_run + _2785;
    assign _7334 = _3270 == g_last;
    assign _7332 = g_run == _2787;
    assign _7333 = ~ _7332;
    assign _7335 = _7333 & _7334;
    assign _7339 = _7335 ? _7338 : _2785;
    assign _7330 = _499 == _2816;
    assign _7344 = _7330 ? _7343 : _7339;
    assign _7345 = _3279 ? _7328 : _7344;
    assign _7324 = g_run + _2785;
    assign _7325 = _6577 ? _7324 : _2787;
    assign _7320 = g_run + _2785;
    assign _6606 = _3279 ? _6605 : _3270;
    assign _6604 = _2715 ? _6577 : g_last;
    assign _6605 = _2583 ? _6604 : g_last;
    assign _6607 = _2664 ? _6606 : _6605;
    assign _6609 = _2691 ? _2796 : _6607;
    assign _351 = _6609;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_last <= vdd;
        else
            g_last <= _351;
    end
    assign _3275 = ~ g_last;
    assign _3272 = _499 == _1927;
    assign _3276 = _3272 ? _3275 : gnd;
    assign _6574 = _6566[7:7];
    assign _6573 = _6566[6:6];
    assign _6572 = _6566[5:5];
    assign _6571 = _6566[4:4];
    assign _6570 = _6566[3:3];
    assign _6569 = _6566[2:2];
    assign _6568 = _6566[1:1];
    assign _6564 = _6556[7:7];
    assign _6563 = _6556[6:6];
    assign _6562 = _6556[5:5];
    assign _6561 = _6556[4:4];
    assign _6560 = _6556[3:3];
    assign _6559 = _6556[2:2];
    assign _6558 = _6556[1:1];
    assign _6557 = _6556[0:0];
    assign _6565 = { _6557,
                     _6558,
                     _6559,
                     _6560,
                     _6561,
                     _6562,
                     _6563,
                     _6564 };
    assign _6566 = _370 ? _6556 : _6565;
    assign _6567 = _6566[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _6575 = _6567;
        1:
            _6575 = _6568;
        2:
            _6575 = _6569;
        3:
            _6575 = _6570;
        4:
            _6575 = _6571;
        5:
            _6575 = _6572;
        6:
            _6575 = _6573;
        default:
            _6575 = _6574;
        endcase
    end
    assign _353 = host_lane1_crc_inv;
    assign _355 = host_lane1_init;
    assign _6645 = g_crc[30:0];
    assign _6647 = { _6645,
                     _2753 };
    assign _6638 = g_crc[31:31];
    assign _6639 = _3270 ^ _6638;
    assign _6641 = _6639 ? _357 : _3673;
    assign _6635 = g_crc[30:0];
    assign _6637 = { _6635,
                     _2753 };
    assign _6642 = _6637 ^ _6641;
    assign _6631 = g_cnt[5:0];
    assign _6632 = _6631 < _463;
    assign _6633 = ~ _6632;
    assign _6626 = g_cnt[15:6];
    assign _6628 = _6626 == _4125;
    assign _6629 = ~ _6628;
    assign _6625 = ~ _489;
    assign _6630 = _6625 | _6629;
    assign _6634 = _6630 | _6633;
    assign _6643 = _6634 ? _6642 : _6624;
    assign _6644 = _2672 ? _6643 : _6624;
    assign _6648 = _5908 ? _6647 : _6644;
    assign _6649 = _2665 ? _6648 : _6624;
    assign _6650 = _3279 ? _6624 : _6649;
    assign _357 = host_lane1_poly;
    assign _6616 = g_crc[31:31];
    assign _6617 = _6577 ^ _6616;
    assign _6619 = _6617 ? _357 : _3673;
    assign _6613 = g_crc[30:0];
    assign _6615 = { _6613,
                     _2753 };
    assign _6620 = _6615 ^ _6619;
    assign _6610 = g_crc[30:0];
    assign _6612 = { _6610,
                     _2753 };
    assign _6621 = g_data_left ? _6620 : _6612;
    assign _6622 = _2591 ? g_crc : _6621;
    assign _6623 = _2715 ? _6622 : g_crc;
    assign _6624 = _2583 ? _6623 : g_crc;
    assign _6651 = _2664 ? _6650 : _6624;
    assign _6652 = _2691 ? _355 : _6651;
    assign _6654 = _3230 ? _3673 : _6652;
    assign _358 = _6654;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_crc <= _3673;
        else
            g_crc <= _358;
    end
    assign _5912 = g_crc[31:31];
    assign _5913 = _5912 ^ _353;
    assign _6576 = g_data_left ? _6575 : _5913;
    assign _6577 = _2591 ? _3276 : _6576;
    assign _7316 = _6577 == g_last;
    assign _7314 = g_run == _2787;
    assign _7315 = ~ _7314;
    assign _7317 = _7315 & _7316;
    assign _7321 = _7317 ? _7320 : _2785;
    assign _7312 = _499 == _2816;
    assign _7326 = _7312 ? _7325 : _7321;
    assign _7327 = _2715 ? _7326 : g_run;
    assign _2579 = f_strobes[7:7];
    assign _2578 = f_strobes[6:6];
    assign _2577 = f_strobes[5:5];
    assign _2576 = f_strobes[4:4];
    assign _2575 = f_strobes[3:3];
    assign _2574 = f_strobes[2:2];
    assign _2573 = f_strobes[1:1];
    assign _5132 = ~ _2582;
    assign _5125 = _2583 & _5124;
    assign _6655 = _5125 ? _2715 : g_ck_slot;
    assign _5118 = _3245 | _2704;
    assign _5119 = _5118 | _2691;
    assign _5120 = _5119 | _3230;
    assign _6657 = _5120 ? _2753 : _6655;
    assign _359 = _6657;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_ck_slot <= _2753;
        else
            g_ck_slot <= _359;
    end
    assign _5123 = ~ _508;
    assign _361 = host_lane1_ck_en;
    assign _5121 = ~ _512;
    assign _5122 = _5121 & _361;
    assign _5124 = _5122 & _5123;
    assign _5126 = _5124 & _2396;
    assign _5130 = _5126 & g_ck_slot;
    assign _5131 = _5130 & _2663;
    assign f_strobe1 = _5131 & _5132;
    assign _5154 = ~ _2224;
    assign _5147 = _2225 & _5146;
    assign _6967 = _5147 ? _2357 : g_ck_slot_0;
    assign _6688 = _2357 ? _6687 : _6660;
    assign _6689 = _2225 ? _6688 : _6660;
    assign _362 = _6689;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6660 <= _2753;
        else
            _6660 <= _362;
    end
    assign _6954 = ~ _6687;
    assign _6952 = ~ f_lane0_out;
    assign _6953 = _6687 ? f_lane0_out : _6952;
    assign _6692 = _3207 ? _6691 : _3198;
    assign _6690 = _2357 ? _6687 : g_last_0;
    assign _6691 = _2225 ? _6690 : g_last_0;
    assign _6693 = _2306 ? _6692 : _6691;
    assign _6695 = _2333 ? _2796 : _6693;
    assign _363 = _6695;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_last_0 <= vdd;
        else
            g_last_0 <= _363;
    end
    assign _3203 = ~ g_last_0;
    assign _3200 = _564 == _1927;
    assign _3204 = _3200 ? _3203 : gnd;
    assign _6684 = _6676[7:7];
    assign _6683 = _6676[6:6];
    assign _6682 = _6676[5:5];
    assign _6681 = _6676[4:4];
    assign _6680 = _6676[3:3];
    assign _6679 = _6676[2:2];
    assign _6678 = _6676[1:1];
    assign _6674 = _6666[7:7];
    assign _6673 = _6666[6:6];
    assign _6672 = _6666[5:5];
    assign _6671 = _6666[4:4];
    assign _6670 = _6666[3:3];
    assign _6669 = _6666[2:2];
    assign _6668 = _6666[1:1];
    assign _6727 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6729 = _6726 ? _2753 : _6727;
    assign _6731 = _6719 ? _2753 : _6729;
    assign _364 = _6731;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2962 <= _2753;
        else
            _2962 <= _364;
    end
    assign _6735 = _2962 ? _3132 : _6734;
    assign _365 = _6735;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6734 <= _1865;
        else
            _6734 <= _365;
    end
    assign _366 = _6734;
    assign _5635 = _5447 == _5059;
    assign _5636 = _5444 & _5635;
    assign _5633 = 9'b000000000;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5637 <= _5633;
        else
            if (_5636)
                _5637 <= _5437;
    end
    assign _5629 = _5447 == _5053;
    assign _5630 = _5444 & _5629;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5631 <= _5633;
        else
            if (_5630)
                _5631 <= _5437;
    end
    assign _5623 = _5447 == _5047;
    assign _5624 = _5444 & _5623;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5625 <= _5633;
        else
            if (_5624)
                _5625 <= _5437;
    end
    assign _5617 = _5447 == _5041;
    assign _5618 = _5444 & _5617;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5619 <= _5633;
        else
            if (_5618)
                _5619 <= _5437;
    end
    assign _5611 = _5447 == _5035;
    assign _5612 = _5444 & _5611;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5613 <= _5633;
        else
            if (_5612)
                _5613 <= _5437;
    end
    assign _5605 = _5447 == _5029;
    assign _5606 = _5444 & _5605;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5607 <= _5633;
        else
            if (_5606)
                _5607 <= _5437;
    end
    assign _5599 = _5447 == _5023;
    assign _5600 = _5444 & _5599;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5601 <= _5633;
        else
            if (_5600)
                _5601 <= _5437;
    end
    assign _5593 = _5447 == _5017;
    assign _5594 = _5444 & _5593;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5595 <= _5633;
        else
            if (_5594)
                _5595 <= _5437;
    end
    assign _5587 = _5447 == _5011;
    assign _5588 = _5444 & _5587;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5589 <= _5633;
        else
            if (_5588)
                _5589 <= _5437;
    end
    assign _5581 = _5447 == _5005;
    assign _5582 = _5444 & _5581;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5583 <= _5633;
        else
            if (_5582)
                _5583 <= _5437;
    end
    assign _5575 = _5447 == _4999;
    assign _5576 = _5444 & _5575;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5577 <= _5633;
        else
            if (_5576)
                _5577 <= _5437;
    end
    assign _5569 = _5447 == _4993;
    assign _5570 = _5444 & _5569;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5571 <= _5633;
        else
            if (_5570)
                _5571 <= _5437;
    end
    assign _5563 = _5447 == _4987;
    assign _5564 = _5444 & _5563;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5565 <= _5633;
        else
            if (_5564)
                _5565 <= _5437;
    end
    assign _5557 = _5447 == _4981;
    assign _5558 = _5444 & _5557;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5559 <= _5633;
        else
            if (_5558)
                _5559 <= _5437;
    end
    assign _5551 = _5447 == _4975;
    assign _5552 = _5444 & _5551;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5553 <= _5633;
        else
            if (_5552)
                _5553 <= _5437;
    end
    assign _5545 = _5447 == _4969;
    assign _5546 = _5444 & _5545;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5547 <= _5633;
        else
            if (_5546)
                _5547 <= _5437;
    end
    assign _5539 = _5447 == _4963;
    assign _5540 = _5444 & _5539;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5541 <= _5633;
        else
            if (_5540)
                _5541 <= _5437;
    end
    assign _5533 = _5447 == _4957;
    assign _5534 = _5444 & _5533;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5535 <= _5633;
        else
            if (_5534)
                _5535 <= _5437;
    end
    assign _5527 = _5447 == _4951;
    assign _5528 = _5444 & _5527;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5529 <= _5633;
        else
            if (_5528)
                _5529 <= _5437;
    end
    assign _5521 = _5447 == _4945;
    assign _5522 = _5444 & _5521;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5523 <= _5633;
        else
            if (_5522)
                _5523 <= _5437;
    end
    assign _5515 = _5447 == _4939;
    assign _5516 = _5444 & _5515;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5517 <= _5633;
        else
            if (_5516)
                _5517 <= _5437;
    end
    assign _5509 = _5447 == _4933;
    assign _5510 = _5444 & _5509;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5511 <= _5633;
        else
            if (_5510)
                _5511 <= _5437;
    end
    assign _5503 = _5447 == _4927;
    assign _5504 = _5444 & _5503;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5505 <= _5633;
        else
            if (_5504)
                _5505 <= _5437;
    end
    assign _5497 = _5447 == _4921;
    assign _5498 = _5444 & _5497;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5499 <= _5633;
        else
            if (_5498)
                _5499 <= _5437;
    end
    assign _5491 = _5447 == _4915;
    assign _5492 = _5444 & _5491;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5493 <= _5633;
        else
            if (_5492)
                _5493 <= _5437;
    end
    assign _5485 = _5447 == _4909;
    assign _5486 = _5444 & _5485;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5487 <= _5633;
        else
            if (_5486)
                _5487 <= _5437;
    end
    assign _5479 = _5447 == _4903;
    assign _5480 = _5444 & _5479;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5481 <= _5633;
        else
            if (_5480)
                _5481 <= _5437;
    end
    assign _5473 = _5447 == _4897;
    assign _5474 = _5444 & _5473;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5475 <= _5633;
        else
            if (_5474)
                _5475 <= _5437;
    end
    assign _5467 = _5447 == _4891;
    assign _5468 = _5444 & _5467;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5469 <= _5633;
        else
            if (_5468)
                _5469 <= _5437;
    end
    assign _5461 = _5447 == _4885;
    assign _5462 = _5444 & _5461;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5463 <= _5633;
        else
            if (_5462)
                _5463 <= _5437;
    end
    assign _5455 = _5447 == _4069;
    assign _5456 = _5444 & _5455;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5457 <= _5633;
        else
            if (_5456)
                _5457 <= _5437;
    end
    assign _6737 = _5447 + _4069;
    assign _6738 = _5444 ? _6737 : _5447;
    assign _367 = _6738;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5447 <= _4067;
        else
            _5447 <= _367;
    end
    assign _5449 = _5447 == _4067;
    assign _5450 = _5444 & _5449;
    assign _6745 = _3336 & _3351;
    assign _6746 = _6745 ? g_byte : _6743;
    assign _6744 = _6740 ? g_byte : _6743;
    assign _6747 = _3355 ? _6746 : _6744;
    assign _368 = _6747;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6743 <= _1865;
        else
            _6743 <= _368;
    end
    assign _6768 = g_byte[7:1];
    assign _6769 = { _3270,
                     _6768 };
    assign _6766 = g_byte[6:0];
    assign _6767 = { _6766,
                     _3270 };
    assign _370 = host_lane1_lsb_first;
    assign _6770 = _370 ? _6769 : _6767;
    assign _6771 = _2681 ? _6770 : _6765;
    assign _6772 = _2672 ? _6771 : _6765;
    assign _6773 = _2665 ? _6772 : _6765;
    assign _6774 = _3279 ? _6765 : _6773;
    assign _3131 = _587[127:120];
    assign _3130 = _587[119:112];
    assign _3129 = _587[111:104];
    assign _3128 = _587[103:96];
    assign _3127 = _587[95:88];
    assign _3126 = _587[87:80];
    assign _3125 = _587[79:72];
    assign _3124 = _587[71:64];
    assign _3123 = _587[63:56];
    assign _3122 = _587[55:48];
    assign _3121 = _587[47:40];
    assign _3120 = _587[39:32];
    assign _3119 = _587[31:24];
    assign _3118 = _587[23:16];
    assign _3117 = _587[15:8];
    assign _3116 = _587[7:0];
    assign _6757 = _6756[3:0];
    assign _371 = _6757;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3115 <= _2758;
        else
            _3115 <= _371;
    end
    always @* begin
        case (_3115)
        0:
            _3132 = _3116;
        1:
            _3132 = _3117;
        2:
            _3132 = _3118;
        3:
            _3132 = _3119;
        4:
            _3132 = _3120;
        5:
            _3132 = _3121;
        6:
            _3132 = _3122;
        7:
            _3132 = _3123;
        8:
            _3132 = _3124;
        9:
            _3132 = _3125;
        10:
            _3132 = _3126;
        11:
            _3132 = _3127;
        12:
            _3132 = _3128;
        13:
            _3132 = _3129;
        14:
            _3132 = _3130;
        default:
            _3132 = _3131;
        endcase
    end
    assign _6761 = _3002 ? _3132 : _6760;
    assign _372 = _6761;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6760 <= _1865;
        else
            _6760 <= _372;
    end
    assign _373 = _6760;
    assign _6551 = ~ _512;
    assign _6552 = _496 & _6551;
    assign _6553 = _6552 ? _373 : _5639;
    assign _6555 = _2624 ? _3325 : _6553;
    assign _6556 = _2612 ? _6555 : g_byte;
    assign _6762 = g_data_left ? _6556 : g_byte;
    assign _6763 = _2591 ? g_byte : _6762;
    assign _6764 = _2715 ? _6763 : g_byte;
    assign _6765 = _2583 ? _6764 : g_byte;
    assign _6775 = _2664 ? _6774 : _6765;
    assign _374 = _6775;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_byte <= _1865;
        else
            g_byte <= _374;
    end
    assign _6875 = _3336 ? _6743 : g_byte;
    assign _6783 = _6782 ? f_eng_d : _6780;
    assign _6781 = _6777 ? f_eng_d : _6780;
    assign _6784 = _3398 ? _6783 : _6781;
    assign _6785 = _391 ? _6780 : _6784;
    assign _375 = _6785;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6780 <= _1865;
        else
            _6780 <= _375;
    end
    assign _5423 = f_rx_sr[0:0];
    assign _5425 = { _5423,
                     _4191 };
    assign _5421 = f_rx_sr[7:7];
    assign _5422 = { _4191,
                     _5421 };
    assign _5426 = f_rx_msb ? _5425 : _5422;
    assign _5416 = f_rx_sr[1:0];
    assign _5418 = { _5416,
                     _6176 };
    assign _5414 = f_rx_sr[7:6];
    assign _5415 = { _6176,
                     _5414 };
    assign _5419 = f_rx_msb ? _5418 : _5415;
    assign _5409 = f_rx_sr[2:0];
    assign _5411 = { _5409,
                     _4067 };
    assign _5407 = f_rx_sr[7:5];
    assign _5408 = { _4067,
                     _5407 };
    assign _5412 = f_rx_msb ? _5411 : _5408;
    assign _5402 = f_rx_sr[3:0];
    assign _5404 = { _5402,
                     _2758 };
    assign _5400 = f_rx_sr[7:4];
    assign _5401 = { _2758,
                     _5400 };
    assign _5405 = f_rx_msb ? _5404 : _5401;
    assign _5395 = f_rx_sr[4:0];
    assign _5397 = { _5395,
                     _2787 };
    assign _5393 = f_rx_sr[7:3];
    assign _5394 = { _2787,
                     _5393 };
    assign _5398 = f_rx_msb ? _5397 : _5394;
    assign _5388 = f_rx_sr[5:0];
    assign _5390 = { _5388,
                     _2841 };
    assign _5386 = f_rx_sr[7:2];
    assign _5387 = { _2841,
                     _5386 };
    assign _5391 = f_rx_msb ? _5390 : _5387;
    assign _5381 = f_rx_sr[6:0];
    assign _5383 = { _5381,
                     _2753 };
    assign _5379 = f_rx_sr[7:1];
    assign _5380 = { _2753,
                     _5379 };
    assign _5384 = f_rx_msb ? _5383 : _5380;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6800 <= _2753;
        else
            _6800 <= _6797;
    end
    assign _6789 = f_a_rx_op == _2816;
    assign _6791 = _6789 ? _2796 : f_rx_msb;
    assign _6787 = f_a_rx_op == _1927;
    assign _6793 = _6787 ? _2753 : _6791;
    assign _6794 = f_act_en ? _6793 : f_rx_msb;
    assign _376 = _6794;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6797 <= _2753;
        else
            _6797 <= _376;
    end
    assign _6801 = _630 ? _6800 : _6797;
    assign f_rx_msb = _6801;
    assign _5377 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5375 = f_rx_n[2:0];
    assign _5376 = _2787 - _5375;
    always @* begin
        case (_5376)
        0:
            _5427 = _5377;
        1:
            _5427 = _5384;
        2:
            _5427 = _5391;
        3:
            _5427 = _5398;
        4:
            _5427 = _5405;
        5:
            _5427 = _5412;
        6:
            _5427 = _5419;
        default:
            _5427 = _5426;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6829 <= _1865;
        else
            _6829 <= _6826;
    end
    assign _6819 = _6098[3:0];
    assign _6818 = f_rx_sr[3:0];
    assign _6820 = { _6818,
                     _6819 };
    assign _6816 = _6098[1:0];
    assign _6815 = f_rx_sr[5:0];
    assign _6817 = { _6815,
                     _6816 };
    assign _6813 = _6098[0:0];
    assign _6812 = f_rx_sr[6:0];
    assign _6814 = { _6812,
                     _6813 };
    always @* begin
        case (_6092)
        0:
            _6821 = _6814;
        1:
            _6821 = _6817;
        2:
            _6821 = _6820;
        default:
            _6821 = _6098;
        endcase
    end
    assign _6809 = f_rx_sr[7:4];
    assign _6808 = _6098[3:0];
    assign _6810 = { _6808,
                     _6809 };
    assign _6806 = f_rx_sr[7:2];
    assign _6805 = _6098[1:0];
    assign _6807 = { _6805,
                     _6806 };
    assign _6803 = f_rx_sr[7:1];
    always @* begin
        case (_6092)
        0:
            _6097 = _3329;
        1:
            _6097 = _1836;
        2:
            _6097 = _1837;
        default:
            _6097 = _3325;
        endcase
    end
    assign _6080 = _6078[7:4];
    assign _6081 = { _2758,
                     _6080 };
    assign _6076 = _6074[7:2];
    assign _6077 = { _2841,
                     _6076 };
    assign _6072 = _6070[7:1];
    assign _6073 = { _2753,
                     _6072 };
    assign _379 = host_rx_inv;
    assign _6067 = { _379,
                     _379 };
    assign _6068 = { _6067,
                     _6067 };
    assign _6069 = { _6068,
                     _6068 };
    assign _6070 = f_pins_s ^ _6069;
    assign _6066 = _6063[0:0];
    assign _6074 = _6066 ? _6073 : _6070;
    assign _6065 = _6063[1:1];
    assign _6078 = _6065 ? _6077 : _6074;
    assign _6064 = _6063[2:2];
    assign _6082 = _6064 ? _6081 : _6078;
    assign _6098 = _6082 & _6097;
    assign _6802 = _6098[0:0];
    assign _6804 = { _6802,
                     _6803 };
    always @* begin
        case (_6092)
        0:
            _6811 = _6804;
        1:
            _6811 = _6807;
        2:
            _6811 = _6810;
        default:
            _6811 = _6098;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6822 = f_rx_sr;
        1:
            _6822 = _6811;
        2:
            _6822 = _6821;
        default:
            _6822 = f_rx_sr;
        endcase
    end
    assign _6823 = f_act_en ? _6822 : f_rx_sr;
    assign _380 = _6823;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6826 <= _1865;
        else
            _6826 <= _380;
    end
    assign _6830 = _630 ? _6829 : _6826;
    assign f_rx_sr = _6830;
    assign _5428 = f_partial ? _5427 : f_rx_sr;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_eng_d <= _1865;
        else
            f_eng_d <= _5428;
    end
    assign _6782 = f_eng_wait & f_eng_push;
    assign _6870 = _6782 ? f_eng_wait : _2753;
    assign _6776 = ~ f_eng_wait;
    assign _6777 = _6776 & f_eng_push;
    assign _6868 = _6777 ? _2796 : f_eng_wait;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6857 <= _2758;
        else
            _6857 <= _6854;
    end
    assign _6846 = _6844[3:0];
    assign _6090 = _383[4:3];
    assign _383 = host_rx_group;
    assign _6087 = _383[2:0];
    assign _6063 = _6062[2:0];
    assign _6088 = _6063 == _6087;
    assign _6091 = _6088 ? _6090 : _2841;
    assign _6061 = _385[39:35];
    assign _6060 = _385[34:30];
    assign _6059 = _385[29:25];
    assign _6058 = _385[24:20];
    assign _6057 = _385[19:15];
    assign _6056 = _385[14:10];
    assign _6055 = _385[9:5];
    assign _385 = host_rx_map;
    assign _6054 = _385[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6062 = _6054;
        1:
            _6062 = _6055;
        2:
            _6062 = _6056;
        3:
            _6062 = _6057;
        4:
            _6062 = _6058;
        5:
            _6062 = _6059;
        6:
            _6062 = _6060;
        default:
            _6062 = _6061;
        endcase
    end
    assign _6083 = _6062[4:3];
    assign _6085 = _6083 == _2841;
    assign _6086 = ~ _6085;
    assign _6092 = _6086 ? _6083 : _6091;
    always @* begin
        case (_6092)
        0:
            _6843 = _4069;
        1:
            _6843 = _4885;
        2:
            _6843 = _4897;
        default:
            _6843 = _4921;
        endcase
    end
    assign _6838 = { gnd,
                     f_rx_n };
    assign _6844 = _6838 + _6843;
    assign _6845 = _4921 < _6844;
    assign _6848 = _6845 ? _2908 : _6846;
    assign _6834 = f_a_rx_op == _2025;
    assign _6836 = _6834 ? _2758 : f_rx_n;
    assign _6832 = f_a_rx_op == _2816;
    assign _6849 = _6832 ? _6848 : _6836;
    assign _6831 = f_a_rx_op == _1927;
    assign _6850 = _6831 ? _6848 : _6849;
    assign _6851 = f_act_en ? _6850 : f_rx_n;
    assign _386 = _6851;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6854 <= _2758;
        else
            _6854 <= _386;
    end
    assign _6858 = _630 ? _6857 : _6854;
    assign f_rx_n = _6858;
    assign _1921 = f_rx_n == _2758;
    assign _1922 = ~ _1921;
    assign _1917 = f_w_rx_pin[0:0];
    assign _1916 = ~ f_entry_now;
    assign f_partial = _1916 & _1917;
    assign _1919 = ~ f_partial;
    assign _1923 = _1919 | _1922;
    assign _1911 = f_w_rx_op == _2025;
    assign _1908 = f_w_rx_pin[2:2];
    assign _1909 = _400 & _1908;
    assign _1912 = _1909 & _1911;
    assign f_tb_store = _1912 & _1784;
    assign _1914 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _2841 : f_w_rx_op;
    assign _1906 = f_a_rx_op == _2025;
    assign _1907 = f_act_en & _1906;
    assign _1915 = _1907 & _1914;
    assign _1924 = _1915 & _1923;
    assign _3388 = _1924 & _1048;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_eng_push <= _2753;
        else
            f_eng_push <= _3388;
    end
    assign _3397 = f_eng_wait | f_eng_push;
    assign _3394 = _3336 | _3351;
    assign _3395 = ~ _3394;
    assign _3393 = ~ _3304;
    assign _3396 = _3393 & _3395;
    assign _3398 = _3396 & _3397;
    assign _6871 = _3398 ? _6870 : _6868;
    assign _1045 = _579[1:1];
    assign _1046 = _1045 ^ f_slot;
    assign _1047 = _630 & _1046;
    assign _1048 = ~ _1047;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6865 <= _2753;
        else
            _6865 <= _1048;
    end
    assign _389 = host_rx_commit;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _6861 <= _2753;
        else
            _6861 <= f_viol_now;
    end
    assign _390 = _6861;
    assign _6862 = _390 & _389;
    assign _6866 = _6862 & _6865;
    assign _391 = _6866;
    assign _6873 = _391 ? _2753 : _6871;
    assign _392 = _6873;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_eng_wait <= _2753;
        else
            f_eng_wait <= _392;
    end
    assign _6874 = f_eng_wait ? _6780 : f_eng_d;
    assign _6876 = _3355 ? _6875 : _6874;
    assign _6877 = _3304 ? g_byte_0 : _6876;
    assign _393 = _6877;
    assign _394 = _393;
    assign _5436 = { gnd,
                     _394 };
    assign _396 = host_tx_data;
    assign _398 = host_tx_mark;
    assign _5435 = { _398,
                     _396 };
    assign _5437 = _517 ? _5436 : _5435;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5451 <= _5633;
        else
            if (_5450)
                _5451 <= _5437;
    end
    assign _6882 = _5434 + _4069;
    assign _6879 = ~ f_tx_empty;
    assign _3879 = ~ _512;
    assign _3880 = _496 & _3879;
    assign _3881 = ~ _3880;
    assign _3882 = _3878 & _3881;
    assign _3872 = ~ _582;
    assign _3873 = _584 & _3872;
    assign _3874 = ~ _3873;
    assign _3875 = _3871 & _3874;
    assign _3883 = _3875 | _3882;
    assign _1033 = _579[0:0];
    assign _1038 = _1033 ^ f_slot;
    assign _1039 = _630 & _1038;
    assign _1040 = ~ _1039;
    assign _1895 = _1873 == _2816;
    assign _1893 = _1873 == _1927;
    assign _1896 = _1893 | _1895;
    assign _1831 = _1261[102:100];
    assign _1830 = _1255[102:100];
    assign _1829 = _1249[102:100];
    assign _1828 = _646[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _1828;
        1:
            f_w_rx_pin = _1829;
        2:
            f_w_rx_pin = _1830;
        default:
            f_w_rx_pin = _1831;
        endcase
    end
    assign _1888 = f_w_rx_pin[1:0];
    assign _1890 = _1888 == _2025;
    assign _1886 = ~ _1809;
    assign _1823 = _1261[97:96];
    assign _1822 = _1255[97:96];
    assign _1821 = _1249[97:96];
    assign _1820 = _646[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _1820;
        1:
            f_w_rx_op = _1821;
        2:
            f_w_rx_op = _1822;
        default:
            f_w_rx_op = _1823;
        endcase
    end
    assign _1884 = f_w_rx_op == _2841;
    assign _400 = host_tbl_en;
    assign _1882 = _400 & _1784;
    assign _1885 = _1882 & _1884;
    assign _1887 = _1885 & _1886;
    assign _1891 = _1887 & _1890;
    assign f_tb_load = _1891 & _1896;
    assign _3856 = ~ f_tb_load;
    assign _1879 = f_a_tx_op == _2816;
    assign _1874 = _718[28:27];
    assign _1872 = _1261[95:94];
    assign _1871 = _1255[95:94];
    assign _1870 = _1249[95:94];
    assign _1869 = _646[95:94];
    always @* begin
        case (f_winner)
        0:
            _1873 = _1869;
        1:
            _1873 = _1870;
        2:
            _1873 = _1871;
        default:
            _1873 = _1872;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _1874 : _1873;
    assign _1877 = f_a_tx_op == _1927;
    assign _1880 = _1877 | _1879;
    assign _3855 = f_act_en & _1880;
    assign _3857 = _3855 & _3856;
    assign _3858 = _3857 & _1040;
    assign _6878 = _3858 | _3883;
    assign _401 = _6878;
    assign _6880 = _401 & _6879;
    assign _6883 = _6880 ? _6882 : _5434;
    assign _402 = _6883;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _5434 <= _4067;
        else
            _5434 <= _402;
    end
    always @* begin
        case (_5434)
        0:
            _5638 = _5451;
        1:
            _5638 = _5457;
        2:
            _5638 = _5463;
        3:
            _5638 = _5469;
        4:
            _5638 = _5475;
        5:
            _5638 = _5481;
        6:
            _5638 = _5487;
        7:
            _5638 = _5493;
        8:
            _5638 = _5499;
        9:
            _5638 = _5505;
        10:
            _5638 = _5511;
        11:
            _5638 = _5517;
        12:
            _5638 = _5523;
        13:
            _5638 = _5529;
        14:
            _5638 = _5535;
        15:
            _5638 = _5541;
        16:
            _5638 = _5547;
        17:
            _5638 = _5553;
        18:
            _5638 = _5559;
        19:
            _5638 = _5565;
        20:
            _5638 = _5571;
        21:
            _5638 = _5577;
        22:
            _5638 = _5583;
        23:
            _5638 = _5589;
        24:
            _5638 = _5595;
        25:
            _5638 = _5601;
        26:
            _5638 = _5607;
        27:
            _5638 = _5613;
        28:
            _5638 = _5619;
        29:
            _5638 = _5625;
        30:
            _5638 = _5631;
        default:
            _5638 = _5637;
        endcase
    end
    assign _5639 = _5638[7:0];
    assign _6661 = ~ _582;
    assign _6662 = _584 & _6661;
    assign _6663 = _6662 ? _366 : _5639;
    assign _6665 = _2266 ? _3325 : _6663;
    assign _6890 = g_byte_0[7:1];
    assign _6891 = { _3198,
                     _6890 };
    assign _6888 = g_byte_0[6:0];
    assign _6889 = { _6888,
                     _3198 };
    assign _6892 = _405 ? _6891 : _6889;
    assign _6893 = _2323 ? _6892 : _6887;
    assign _6894 = _2314 ? _6893 : _6887;
    assign _6895 = _2307 ? _6894 : _6887;
    assign _6896 = _3207 ? _6887 : _6895;
    assign _6884 = g_data_left_0 ? _6666 : g_byte_0;
    assign _6885 = _2233 ? g_byte_0 : _6884;
    assign _6886 = _2357 ? _6885 : g_byte_0;
    assign _6887 = _2225 ? _6886 : g_byte_0;
    assign _6897 = _2306 ? _6896 : _6887;
    assign _403 = _6897;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_byte_0 <= _1865;
        else
            g_byte_0 <= _403;
    end
    assign _6666 = _2254 ? _6665 : g_byte_0;
    assign _6667 = _6666[0:0];
    assign _6675 = { _6667,
                     _6668,
                     _6669,
                     _6670,
                     _6671,
                     _6672,
                     _6673,
                     _6674 };
    assign _405 = host_lane0_lsb_first;
    assign _6676 = _405 ? _6666 : _6675;
    assign _6677 = _6676[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _6685 = _6677;
        1:
            _6685 = _6678;
        2:
            _6685 = _6679;
        3:
            _6685 = _6680;
        4:
            _6685 = _6681;
        5:
            _6685 = _6682;
        6:
            _6685 = _6683;
        default:
            _6685 = _6684;
        endcase
    end
    assign _407 = host_lane0_crc_inv;
    assign _409 = host_lane0_init;
    assign _6933 = g_crc_0[30:0];
    assign _6935 = { _6933,
                     _2753 };
    assign _6926 = g_crc_0[31:31];
    assign _6927 = _3198 ^ _6926;
    assign _6929 = _6927 ? _411 : _3673;
    assign _6923 = g_crc_0[30:0];
    assign _6925 = { _6923,
                     _2753 };
    assign _6930 = _6925 ^ _6929;
    assign _6919 = g_cnt_0[5:0];
    assign _6920 = _6919 < _528;
    assign _6921 = ~ _6920;
    assign _6914 = g_cnt_0[15:6];
    assign _6916 = _6914 == _4125;
    assign _6917 = ~ _6916;
    assign _6913 = ~ _556;
    assign _6918 = _6913 | _6917;
    assign _6922 = _6918 | _6921;
    assign _6931 = _6922 ? _6930 : _6912;
    assign _6932 = _2314 ? _6931 : _6912;
    assign _6936 = _5990 ? _6935 : _6932;
    assign _6937 = _2307 ? _6936 : _6912;
    assign _6938 = _3207 ? _6912 : _6937;
    assign _411 = host_lane0_poly;
    assign _6904 = g_crc_0[31:31];
    assign _6905 = _6687 ^ _6904;
    assign _6907 = _6905 ? _411 : _3673;
    assign _6901 = g_crc_0[30:0];
    assign _6903 = { _6901,
                     _2753 };
    assign _6908 = _6903 ^ _6907;
    assign _6898 = g_crc_0[30:0];
    assign _6900 = { _6898,
                     _2753 };
    assign _6909 = g_data_left_0 ? _6908 : _6900;
    assign _6910 = _2233 ? g_crc_0 : _6909;
    assign _6911 = _2357 ? _6910 : g_crc_0;
    assign _6912 = _2225 ? _6911 : g_crc_0;
    assign _6939 = _2306 ? _6938 : _6912;
    assign _6940 = _2333 ? _409 : _6939;
    assign _6942 = _3158 ? _3673 : _6940;
    assign _412 = _6942;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_crc_0 <= _3673;
        else
            g_crc_0 <= _412;
    end
    assign _5994 = g_crc_0[31:31];
    assign _5995 = _5994 ^ _407;
    assign _6686 = g_data_left_0 ? _6685 : _5995;
    assign _6687 = _2233 ? _3204 : _6686;
    always @* begin
        case (_567)
        0:
            _6955 = _6687;
        1:
            _6955 = _6953;
        2:
            _6955 = _6954;
        default:
            _6955 = _6687;
        endcase
    end
    assign _6956 = _2357 ? _6955 : _2796;
    assign _6957 = _2225 ? _6956 : f_lane0_out;
    assign _2221 = f_strobes[7:7];
    assign _2220 = f_strobes[6:6];
    assign _2219 = f_strobes[5:5];
    assign _2218 = f_strobes[4:4];
    assign _2217 = f_strobes[3:3];
    assign _2216 = f_strobes[2:2];
    assign _2215 = f_strobes[1:1];
    assign _2214 = f_strobes[0:0];
    assign _414 = host_lane0_samp_dly;
    always @* begin
        case (_414)
        0:
            f_samp0 = _2214;
        1:
            f_samp0 = _2215;
        2:
            f_samp0 = _2216;
        3:
            f_samp0 = _2217;
        4:
            f_samp0 = _2218;
        5:
            f_samp0 = _2219;
        6:
            f_samp0 = _2220;
        default:
            f_samp0 = _2221;
        endcase
    end
    assign _2208 = ~ _2202;
    assign _2209 = _2205 & _2208;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2205 <= _2753;
        else
            _2205 <= _2202;
    end
    assign _2206 = ~ _2205;
    assign _2198 = _651[7:7];
    assign _2197 = _651[6:6];
    assign _2196 = _651[5:5];
    assign _2195 = _651[4:4];
    assign _2194 = _651[3:3];
    assign _2193 = _651[2:2];
    assign _2192 = _651[1:1];
    assign _2191 = _651[0:0];
    assign _416 = host_lane0_clk_pin;
    always @* begin
        case (_416)
        0:
            _2199 = _2191;
        1:
            _2199 = _2192;
        2:
            _2199 = _2193;
        3:
            _2199 = _2194;
        4:
            _2199 = _2195;
        5:
            _2199 = _2196;
        6:
            _2199 = _2197;
        default:
            _2199 = _2198;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2202 <= _2753;
        else
            _2202 <= _2199;
    end
    assign _2207 = _2202 & _2206;
    assign _418 = host_lane0_clk_edge;
    assign _2210 = _418 ? _2209 : _2207;
    assign _2223 = _2042 ? f_samp0 : _2210;
    assign _2187 = g_ph_0 == _1767;
    assign _2184 = ~ _2183;
    assign _2177 = ~ _2176;
    assign _2185 = _2177 & _2184;
    assign _2188 = _2185 & _2187;
    assign _2189 = _2074 ? vdd : _2188;
    assign _2071 = ~ _2070;
    assign _2190 = _2071 & _2189;
    assign _2224 = _2043 ? _2223 : _2190;
    assign _6949 = ~ _2224;
    assign _6946 = _567 == _2816;
    assign _6943 = ~ _582;
    assign _6944 = _2032 & _6943;
    assign _6947 = _6944 & _6946;
    assign _6948 = _6947 & _2305;
    assign _6950 = _6948 & _6949;
    assign _6958 = _6950 ? _6660 : _6957;
    assign _6960 = _3173 ? _2796 : _6958;
    assign _6962 = _2346 ? _2796 : _6960;
    assign _6964 = _2333 ? _2796 : _6962;
    assign _6966 = _3158 ? _2796 : _6964;
    assign _419 = _6966;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _419;
    end
    assign _3171 = _2055 == f_lane0_out;
    assign _3172 = ~ _3171;
    assign _3165 = _567 == _2816;
    assign _3166 = ~ _3165;
    assign _3162 = ~ _573;
    assign _421 = host_lane0_readback;
    assign _3159 = ~ _582;
    assign _3160 = _2032 & _3159;
    assign _3161 = _3160 & _421;
    assign _3163 = _3161 & _3162;
    assign _3167 = _3163 & _3166;
    assign _3168 = _3167 & _2305;
    assign _3173 = _3168 & _3172;
    assign _5140 = _3173 | _2346;
    assign _5141 = _5140 | _2333;
    assign _5142 = _5141 | _3158;
    assign _6969 = _5142 ? _2753 : _6967;
    assign _422 = _6969;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_ck_slot_0 <= _2753;
        else
            g_ck_slot_0 <= _422;
    end
    assign _5145 = ~ _573;
    assign _424 = host_lane0_ck_en;
    assign _5143 = ~ _582;
    assign _5144 = _5143 & _424;
    assign _5146 = _5144 & _5145;
    assign _5148 = _5146 & _2032;
    assign _5152 = _5148 & g_ck_slot_0;
    assign _5153 = _5152 & _2305;
    assign f_strobe0 = _5153 & _5154;
    assign _6970 = f_strobe0 | f_strobe1;
    assign _425 = _6970;
    assign _7024 = f_strobes[6:0];
    assign _7025 = { _7024,
                     _425 };
    assign _7018 = f_lane_cmd == _2774;
    assign _7013 = _579[3:3];
    assign _7014 = _7013 ^ f_slot;
    assign _7015 = _630 & _7014;
    assign _7016 = ~ _7015;
    assign _7019 = _7016 & _7018;
    assign _7020 = _7019 & _512;
    assign _7021 = _7020 & _504;
    assign _7009 = f_lane_cmd == _2785;
    assign _7004 = _579[2:2];
    assign _7005 = _7004 ^ f_slot;
    assign _7006 = _630 & _7005;
    assign _7007 = ~ _7006;
    assign _7010 = _7007 & _7009;
    assign _7011 = _7010 & _582;
    assign _7012 = _7011 & _571;
    assign _7022 = _7012 | _7021;
    assign _6995 = _579[3:3];
    assign _6996 = _6995 ^ f_slot;
    assign _6997 = _630 & _6996;
    assign _6998 = ~ _6997;
    assign _6999 = ~ _6998;
    assign _7000 = _576 | _6999;
    assign _7001 = _3150 & _7000;
    assign _6992 = f_lane_cmd == _2776;
    assign _6987 = _579[3:3];
    assign _6988 = _6987 ^ f_slot;
    assign _6989 = _630 & _6988;
    assign _6990 = ~ _6989;
    assign _6993 = _6990 & _6992;
    assign _6994 = _6993 | _3145;
    assign _7002 = _6994 | _7001;
    assign _6979 = _579[2:2];
    assign _6980 = _6979 ^ f_slot;
    assign _6981 = _630 & _6980;
    assign _6982 = ~ _6981;
    assign _6983 = ~ _6982;
    assign _6984 = _576 | _6983;
    assign _6985 = _3150 & _6984;
    assign _6976 = f_lane_cmd == _2776;
    assign _6971 = _579[2:2];
    assign _6972 = _6971 ^ f_slot;
    assign _6973 = _630 & _6972;
    assign _6974 = ~ _6973;
    assign _6977 = _6974 & _6976;
    assign _6978 = _6977 | _3145;
    assign _6986 = _6978 | _6985;
    assign _7003 = _6986 | _7002;
    assign _7023 = _7003 | _7022;
    assign _426 = _7023;
    assign _7027 = _426 ? _1865 : _7025;
    assign _427 = _7027;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_strobes <= _1865;
        else
            f_strobes <= _427;
    end
    assign _2572 = f_strobes[0:0];
    assign _429 = host_lane1_samp_dly;
    always @* begin
        case (_429)
        0:
            f_samp1 = _2572;
        1:
            f_samp1 = _2573;
        2:
            f_samp1 = _2574;
        3:
            f_samp1 = _2575;
        4:
            f_samp1 = _2576;
        5:
            f_samp1 = _2577;
        6:
            f_samp1 = _2578;
        default:
            f_samp1 = _2579;
        endcase
    end
    assign _2569 = ~ _2563;
    assign _2570 = _2566 & _2569;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2566 <= _2753;
        else
            _2566 <= _2563;
    end
    assign _2567 = ~ _2566;
    assign _2559 = _651[7:7];
    assign _2558 = _651[6:6];
    assign _2557 = _651[5:5];
    assign _2556 = _651[4:4];
    assign _2555 = _651[3:3];
    assign _2554 = _651[2:2];
    assign _2553 = _651[1:1];
    assign _2552 = _651[0:0];
    assign _431 = host_lane1_clk_pin;
    always @* begin
        case (_431)
        0:
            _2560 = _2552;
        1:
            _2560 = _2553;
        2:
            _2560 = _2554;
        3:
            _2560 = _2555;
        4:
            _2560 = _2556;
        5:
            _2560 = _2557;
        6:
            _2560 = _2558;
        default:
            _2560 = _2559;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2563 <= _2753;
        else
            _2563 <= _2560;
    end
    assign _2568 = _2563 & _2567;
    assign _433 = host_lane1_clk_edge;
    assign _2571 = _433 ? _2570 : _2568;
    assign _2581 = _2406 ? f_samp1 : _2571;
    assign _2548 = g_ph == _1767;
    assign _2545 = ~ _2544;
    assign _2538 = ~ _2537;
    assign _2546 = _2538 & _2545;
    assign _2549 = _2546 & _2548;
    assign _2550 = _2438 ? vdd : _2549;
    assign _2435 = ~ _2434;
    assign _2551 = _2435 & _2550;
    assign _2582 = _2407 ? _2581 : _2551;
    assign _2404 = ~ _512;
    assign _7309 = ~ _3017;
    assign _3015 = f_pkt_addr1 < _2927;
    assign _3016 = ~ _3015;
    assign _3010 = { gnd,
                     _3007 };
    assign _435 = host_pkt1_start;
    assign _3009 = { gnd,
                     _435 };
    assign f_pkt_addr1 = _3009 + _3010;
    assign _3012 = f_pkt_addr1[12:12];
    assign _3013 = ~ _3012;
    assign _437 = host_pkt1_len;
    assign _7045 = 12'b000000000001;
    assign _7046 = _3007 + _7045;
    assign _7043 = _3007 + _7045;
    assign _7041 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7044 = _7041 ? _7043 : _3007;
    assign _3019 = _496 & _512;
    assign _3023 = _3019 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _3023;
    assign _7029 = f_pkt_wr1 ? _2753 : f_pkt_wv1;
    assign _7031 = f_pkt_acc1 ? _2796 : _7029;
    assign _7033 = f_spec_we ? _2753 : _7031;
    assign _438 = _7033;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wv1 <= _2753;
        else
            f_pkt_wv1 <= _438;
    end
    assign _3994 = ~ f_pkt_wv1;
    assign _4001 = _3994 | f_pkt_wr1;
    assign _3992 = _496 & _512;
    assign f_pkt_push1 = _2733 & _3992;
    assign _4002 = f_pkt_push1 & _4001;
    assign f_pkt_acc1 = _4002 & _3017;
    assign _7047 = f_pkt_acc1 ? _7046 : _7044;
    assign _7049 = _7040 ? _3689 : _7047;
    assign _439 = _7049;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3007 <= _3689;
        else
            _3007 <= _439;
    end
    assign _3008 = _3007 < _437;
    assign _3014 = _3008 & _3013;
    assign _3017 = _3014 & _3016;
    assign _3003 = ~ _3002;
    assign _2998 = ~ _2997;
    assign _2993 = _2398 | _2396;
    assign _7075 = _7040 ? _2796 : _2991;
    assign _7077 = _7073 ? _2753 : _7075;
    assign _440 = _7077;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2991 <= _2753;
        else
            _2991 <= _440;
    end
    assign _2987 = ~ _512;
    assign _2988 = _496 & _2987;
    assign _2992 = _2988 & _2991;
    assign _2994 = _2992 & _2993;
    assign _2999 = _2994 & _2998;
    assign _3004 = _2999 & _3003;
    assign f_pkt_tx_req1 = _3004 & _3017;
    assign _3998 = f_pkt_tx_req1 | _3023;
    assign _7096 = f_pkt_wr0 ? _2753 : f_pkt_wv0;
    assign _2859 = 7'b1000000;
    assign _7081 = _2859 < _442;
    assign _442 = host_spec_locs;
    assign _7079 = _442 == _4191;
    assign _7082 = _7079 | _7081;
    assign _7084 = _7082 ? _2859 : _442;
    assign _7085 = f_spec_we ? _7084 : _2861;
    assign _443 = _7085;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2861 <= _2859;
        else
            _2861 <= _443;
    end
    assign _2927 = { _2861,
                     _6176 };
    assign _2975 = f_pkt_addr0 < _2927;
    assign _2976 = ~ _2975;
    assign _2970 = { gnd,
                     _2967 };
    assign _445 = host_pkt0_start;
    assign _2969 = { gnd,
                     _445 };
    assign f_pkt_addr0 = _2969 + _2970;
    assign _2972 = f_pkt_addr0[12:12];
    assign _2973 = ~ _2972;
    assign _447 = host_pkt0_len;
    assign _7091 = _2967 + _7045;
    assign _7088 = _2967 + _7045;
    assign _7086 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7089 = _7086 ? _7088 : _2967;
    assign _7092 = f_pkt_acc0 ? _7091 : _7089;
    assign _7094 = _6726 ? _3689 : _7092;
    assign _448 = _7094;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2967 <= _3689;
        else
            _2967 <= _448;
    end
    assign _2968 = _2967 < _447;
    assign _2974 = _2968 & _2973;
    assign _2977 = _2974 & _2976;
    assign f_pkt_wr0 = f_pkt_g0 & _2983;
    assign _4008 = ~ f_pkt_wv0;
    assign _4012 = _4008 | f_pkt_wr0;
    assign _4006 = _584 & _582;
    assign f_pkt_push0 = _2375 & _4006;
    assign _4013 = f_pkt_push0 & _4012;
    assign f_pkt_acc0 = _4013 & _2977;
    assign _7098 = f_pkt_acc0 ? _2796 : _7096;
    assign _450 = host_spec_locs_we;
    assign f_spec_we = _450 & _2851;
    assign _7100 = f_spec_we ? _2753 : _7098;
    assign _451 = _7100;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pkt_wv0 <= _2753;
        else
            f_pkt_wv0 <= _451;
    end
    assign _2979 = _584 & _582;
    assign _2983 = _2979 & f_pkt_wv0;
    assign _3995 = f_pkt_tx_req0 | _2983;
    assign _3996 = ~ _3995;
    assign _3997 = _2946 & _3996;
    assign f_pkt_g1 = _3997 & _3998;
    assign _7101 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7103 = _7040 ? _2753 : _7101;
    assign _7105 = _7073 ? _2753 : _7103;
    assign _452 = _7105;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3002 <= _2753;
        else
            _3002 <= _452;
    end
    assign _7302 = _3002 ? _2796 : _2997;
    assign _453 = _2997;
    assign _2623 = ~ _453;
    assign _2617 = _579[3:3];
    assign _2616 = _579[0:0];
    assign _2618 = _2616 ^ _2617;
    assign _2619 = _630 & _2618;
    assign _2620 = ~ _2619;
    assign _2621 = ~ _2620;
    assign _2622 = f_tx_empty | _2621;
    assign _2614 = ~ _512;
    assign _2615 = _496 & _2614;
    assign _2624 = _2615 ? _2623 : _2622;
    assign _3877 = ~ _2624;
    assign _7113 = g_bitpos + _2785;
    assign _7114 = _2681 ? _7113 : _7111;
    assign _7115 = _2672 ? _7114 : _7111;
    assign _7116 = _2665 ? _7115 : _7111;
    assign _7117 = _3279 ? _7111 : _7116;
    assign _7107 = g_bitpos + _2785;
    assign _7108 = g_data_left ? _7107 : g_bitpos;
    assign _7109 = _2591 ? g_bitpos : _7108;
    assign _7110 = _2715 ? _7109 : g_bitpos;
    assign _7111 = _2583 ? _7110 : g_bitpos;
    assign _7118 = _2664 ? _7117 : _7111;
    assign _7120 = _2691 ? _2787 : _7118;
    assign _454 = _7120;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_bitpos <= _2787;
        else
            g_bitpos <= _454;
    end
    assign _2611 = g_bitpos == _2787;
    assign _7136 = _7135 ? _7133 : g_lim;
    assign _7137 = g_len_cap ? _7136 : g_lim;
    assign _455 = _7137;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_lim <= _1865;
        else
            g_lim <= _455;
    end
    assign _2603 = { _1865,
                     g_lim };
    assign _457 = host_lane1_frame_bits;
    assign _7128 = g_sr[3:0];
    assign _459 = host_lane1_len_max;
    assign _7129 = _459 < _7128;
    assign _7130 = _7129 ? _459 : _7128;
    assign _7132 = { _2753,
                     _7130,
                     _2787 };
    assign _461 = host_lane1_skip;
    assign _7126 = { _2841,
                     _461 };
    assign _7133 = _7126 + _7132;
    assign _7134 = { _1865,
                     _7133 };
    assign _7135 = _7134 < _457;
    assign _7158 = _7135 ? _2796 : g_len_known;
    assign _463 = host_lane1_len_pos;
    assign _7144 = g_cnt[5:0];
    assign _7145 = _7144 == _463;
    assign _7140 = g_cnt[15:6];
    assign _7142 = _7140 == _4125;
    assign _7138 = ~ _489;
    assign _465 = host_lane1_len_en;
    assign _7139 = _465 & _7138;
    assign _7143 = _7139 & _7142;
    assign _7146 = _7143 & _7145;
    assign _7148 = _7146 ? _2796 : g_len_cap;
    assign _7149 = _2672 ? _7148 : g_len_cap;
    assign _7150 = _2665 ? _7149 : g_len_cap;
    assign _7151 = _3279 ? g_len_cap : _7150;
    assign _7152 = _2664 ? _7151 : g_len_cap;
    assign _7154 = g_len_cap ? _2753 : _7152;
    assign _7156 = _2691 ? _2753 : _7154;
    assign _466 = _7156;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_len_cap <= _2753;
        else
            g_len_cap <= _466;
    end
    assign _7159 = g_len_cap ? _7158 : g_len_known;
    assign _7161 = _2691 ? _2753 : _7159;
    assign _467 = _7161;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_len_known <= _2753;
        else
            g_len_known <= _467;
    end
    assign _2604 = g_len_known ? _2603 : _457;
    assign _7291 = g_cnt + _8108;
    assign _7292 = _2672 ? _7291 : _7289;
    assign _7293 = _2665 ? _7292 : _7289;
    assign _7294 = _3279 ? _7289 : _7293;
    assign _7285 = g_cnt + _8108;
    assign _7286 = g_data_left ? _7285 : g_cnt;
    assign _7287 = _2591 ? g_cnt : _7286;
    assign _469 = host_lane1_crc_width;
    assign _7276 = g_left - _5931;
    assign _5906 = ~ g_data_left;
    assign _471 = host_lane1_align;
    assign _7260 = _512 & _471;
    assign _473 = host_lane1_sync_mask;
    assign _475 = host_lane1_sync;
    assign _7163 = _506 == _1927;
    assign _7164 = _7163 ? _2419 : g_prev;
    assign _7165 = _2664 ? _7164 : g_prev;
    assign _7167 = _2691 ? _2796 : _7165;
    assign _476 = _7167;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_prev <= vdd;
        else
            g_prev <= _476;
    end
    assign _3269 = _2419 == g_prev;
    assign _7169 = _7168 ? _2419 : _3265;
    assign _7170 = _2664 ? _3265 : _7169;
    assign _477 = _7170;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3265 <= _2753;
        else
            _3265 <= _477;
    end
    assign _3261 = ~ _2517;
    assign _2516 = ~ g_slip;
    assign _2511 = _2508[17:0];
    assign _2507 = 19'b0000000000000000000;
    assign _2505 = _2445 + _2447;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2508 <= _2507;
        else
            _2508 <= _2505;
    end
    assign _2509 = _2508[18:18];
    assign _2510 = ~ _2509;
    assign _2512 = { _2510,
                     _2511 };
    assign _2503 = _2495[17:0];
    assign _2501 = _2495[18:18];
    assign _2502 = ~ _2501;
    assign _2504 = { _2502,
                     _2503 };
    assign _2513 = _2504 < _2512;
    assign _2498 = _2495[17:0];
    assign _2493 = ~ _2473;
    assign _2492 = ~ _2491;
    assign _2494 = _2492 & _2493;
    assign _2488 = { gnd,
                     g_ph };
    assign _2481 = g_ph == _1767;
    assign _2482 = { _2481,
                     _2481 };
    assign _2483 = { _2482,
                     _2482 };
    assign _2484 = { _2483,
                     _2483 };
    assign _2485 = { _2484,
                     _2484 };
    assign _2486 = { _2485,
                     _2481 };
    assign _2479 = { gnd,
                     _2478 };
    assign _2487 = _2479 | _2486;
    assign _2472 = ~ _2471;
    assign _7239 = ~ g_hoff;
    assign _7236 = _2398 & _2426;
    assign _7237 = _7236 & _2428;
    assign _7238 = _7237 ? _2471 : g_hoff;
    assign _2540 = _2523 < g_ph;
    assign _2541 = ~ _2540;
    assign _2478 = g_ph - _8108;
    assign _7221 = g_ph + _8108;
    assign _7222 = _2544 ? _7221 : g_ph;
    assign _7223 = _2537 ? _2478 : _7222;
    assign _7225 = _2438 ? _1767 : _7223;
    assign _7226 = _2434 ? _2523 : _7225;
    assign _7228 = _7226 + _8108;
    assign _7204 = _7200 == _1715;
    assign _7196 = { gnd,
                     _485 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7199 <= _1715;
        else
            _7199 <= _7196;
    end
    assign _7191 = 17'b00000000000000001;
    assign _7190 = { gnd,
                     _485 };
    assign _7192 = _7190 - _7191;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7195 <= _1715;
        else
            _7195 <= _7192;
    end
    assign _479 = host_lane1_div_frac;
    assign _7208 = { gnd,
                     _479 };
    assign _7210 = _7209[7:0];
    assign _7211 = _7206 ? _7210 : _7179;
    assign _7212 = _7176 ? _7211 : _7179;
    assign _7214 = _2691 ? _1865 : _7212;
    assign _480 = _7214;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7179 <= _1865;
        else
            _7179 <= _480;
    end
    assign _7207 = { gnd,
                     _7179 };
    assign _7209 = _7207 + _7208;
    assign _7215 = _7209[8:8];
    assign _7216 = _7206 ? _7215 : g_extra;
    assign _7217 = _7176 ? _7216 : g_extra;
    assign _7219 = _2691 ? _2753 : _7217;
    assign _481 = _7219;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_extra <= _2753;
        else
            g_extra <= _481;
    end
    assign _7200 = g_extra ? _7199 : _7195;
    assign _7186 = { gnd,
                     g_ph };
    assign _7201 = _7186 == _7200;
    assign _2543 = _2517 & _2542;
    assign _2544 = _2543 & g_hoff;
    assign _7184 = ~ _2544;
    assign _2536 = ~ g_hoff;
    assign _2535 = _2517 & _2534;
    assign _2537 = _2535 & _2536;
    assign _7183 = ~ _2537;
    assign _7185 = _7183 & _7184;
    assign _7202 = _7185 & _7201;
    assign _2436 = ~ _2428;
    assign _2437 = _2398 | _2436;
    assign _2438 = _2426 & _2437;
    assign _7205 = _2438 ? _7204 : _7202;
    assign _7181 = ~ _2434;
    assign _7180 = ~ _2407;
    assign _7182 = _7180 & _7181;
    assign _7206 = _7182 & _7205;
    assign _7230 = _7206 ? _1767 : _7228;
    assign _7175 = ~ _2407;
    assign _7172 = _2398 & _2426;
    assign _7171 = _2396 | _1129;
    assign _7173 = _7171 | _7172;
    assign _7174 = _7173 | _2402;
    assign _7176 = _7174 & _7175;
    assign _7231 = _7176 ? _7230 : g_ph;
    assign _7233 = _2691 ? _1767 : _7231;
    assign _482 = _7233;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_ph <= _1767;
        else
            g_ph <= _482;
    end
    assign _2539 = g_ph < _2523;
    assign _2466 = _2097[7:7];
    assign _2465 = _2097[6:6];
    assign _2464 = _2097[5:5];
    assign _2463 = _2097[4:4];
    assign _2462 = _2097[3:3];
    assign _2461 = _2097[2:2];
    assign _2460 = _2097[1:1];
    assign _2459 = _2097[0:0];
    always @* begin
        case (_502)
        0:
            _2467 = _2459;
        1:
            _2467 = _2460;
        2:
            _2467 = _2461;
        3:
            _2467 = _2462;
        4:
            _2467 = _2463;
        5:
            _2467 = _2464;
        6:
            _2467 = _2465;
        default:
            _2467 = _2466;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2470 <= _2753;
        else
            _2470 <= _2467;
    end
    assign _2471 = _2470 == _2419;
    assign _2490 = ~ g_hoff;
    assign _2491 = _2490 & _2471;
    assign _2542 = _2491 ? _2541 : _2539;
    assign _2532 = _2495[17:0];
    assign _2530 = _2495[18:18];
    assign _2531 = ~ _2530;
    assign _2533 = { _2531,
                     _2532 };
    assign _2528 = _2525[17:0];
    assign _2519 = _485[15:1];
    assign _2520 = { _2753,
                     _2519 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2523 <= _1767;
        else
            _2523 <= _2520;
    end
    assign _2525 = { gnd,
                     _2523,
                     _1927 };
    assign _2526 = _2525[18:18];
    assign _2527 = ~ _2526;
    assign _2529 = { _2527,
                     _2528 };
    assign _2534 = _2529 < _2533;
    assign _7234 = _2534 | _2542;
    assign _7235 = _2517 & _7234;
    assign _7240 = _7235 ? _7239 : _7238;
    assign _7241 = _2434 ? _2471 : _7240;
    assign _7243 = _2691 ? _2753 : _7241;
    assign _483 = _7243;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_hoff <= _2753;
        else
            g_hoff <= _483;
    end
    assign _2473 = g_hoff & _2472;
    assign _2489 = _2473 ? _2488 : _2487;
    assign _2495 = { _2489,
                     _2494,
                     vdd };
    assign _2496 = _2495[18:18];
    assign _2497 = ~ _2496;
    assign _2499 = { _2497,
                     _2498 };
    assign _2454 = _2451[17:0];
    assign _2447 = { _2787,
                     _485 };
    assign _485 = host_lane1_div_int;
    assign _2443 = _485[15:1];
    assign _2445 = { _2841,
                     _2443,
                     _2841 };
    assign _2448 = _2445 - _2447;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2451 <= _2507;
        else
            _2451 <= _2448;
    end
    assign _2452 = _2451[18:18];
    assign _2453 = ~ _2452;
    assign _2455 = { _2453,
                     _2454 };
    assign _2500 = _2455 < _2499;
    assign _2514 = _2500 & _2513;
    assign _1129 = g_mode == _2025;
    assign _2440 = _2396 | _1129;
    assign _2439 = _2426 & _2428;
    assign _2441 = _2439 & _2440;
    assign _2515 = _2441 & _2514;
    assign _2517 = _2515 & _2516;
    assign _7168 = _2517 | _2434;
    assign _7245 = _7168 ? _2796 : _3259;
    assign _7247 = _2664 ? _2753 : _7245;
    assign _7249 = _2691 ? _2753 : _7247;
    assign _486 = _7249;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3259 <= _2753;
        else
            _3259 <= _486;
    end
    assign _3255 = ~ _2407;
    assign _3256 = _2428 & _3255;
    assign _3260 = _3256 & _3259;
    assign _3262 = _3260 & _3261;
    assign _3266 = _3262 ? _3265 : _2419;
    assign _3254 = _506 == _1927;
    assign _3270 = _3254 ? _3269 : _3266;
    assign _7250 = _2665 ? _5875 : g_sr;
    assign _7251 = _3279 ? g_sr : _7250;
    assign _7252 = _2664 ? _7251 : g_sr;
    assign _7254 = _2691 ? _1767 : _7252;
    assign _487 = _7254;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_sr <= _1767;
        else
            g_sr <= _487;
    end
    assign _5874 = g_sr[14:0];
    assign _5875 = { _5874,
                     _3270 };
    assign _5876 = _5875 ^ _475;
    assign _5877 = _5876 & _473;
    assign _5879 = _5877 == _1767;
    assign _489 = host_lane1_crc_resid;
    assign _5869 = ~ _489;
    assign _5870 = _5869 | g_hunt;
    assign _5880 = _5870 & _5879;
    assign _7256 = _5880 ? _2753 : g_hunt;
    assign _7257 = _2665 ? _7256 : g_hunt;
    assign _7258 = _3279 ? g_hunt : _7257;
    assign _7259 = _2664 ? _7258 : g_hunt;
    assign _7261 = _2691 ? _7260 : _7259;
    assign _490 = _7261;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_hunt <= _2753;
        else
            g_hunt <= _490;
    end
    assign _5904 = ~ g_hunt;
    assign _5903 = _2664 & _2665;
    assign _5905 = _5903 & _5904;
    assign _5907 = _5905 & _5906;
    assign _5908 = _5907 & _2714;
    assign _7277 = _5908 ? _7276 : _7274;
    assign _2665 = ~ _2591;
    assign _7278 = _2665 ? _7277 : _7274;
    assign _7279 = _3279 ? _7274 : _7278;
    assign _7270 = g_left - _5931;
    assign _7271 = g_data_left ? g_left : _7270;
    assign _7272 = _2591 ? g_left : _7271;
    assign _7273 = _2715 ? _7272 : g_left;
    assign _7274 = _2583 ? _7273 : g_left;
    assign _7280 = _2664 ? _7279 : _7274;
    assign _7281 = _7268 ? _469 : _7280;
    assign _7283 = _2691 ? _6176 : _7281;
    assign _491 = _7283;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_left <= _6176;
        else
            g_left <= _491;
    end
    assign _2713 = g_left == _6176;
    assign _2714 = ~ _2713;
    assign _2708 = _2591 | g_data_left;
    assign _2715 = _2708 | _2714;
    assign _7288 = _2715 ? _7287 : g_cnt;
    assign _7289 = _2583 ? _7288 : g_cnt;
    assign _7295 = _2664 ? _7294 : _7289;
    assign _7297 = _2691 ? _1767 : _7295;
    assign _492 = _7297;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_cnt <= _1767;
        else
            g_cnt <= _492;
    end
    assign g_data_left = g_cnt < _2604;
    assign _2592 = ~ _2591;
    assign _2606 = _2592 & g_data_left;
    assign _2612 = _2606 & _2611;
    assign _3876 = _2583 & _2612;
    assign _3878 = _3876 & _3877;
    assign _7298 = ~ _512;
    assign _7299 = _496 & _7298;
    assign _7300 = _7299 & _3878;
    assign _7304 = _7300 ? _2753 : _7302;
    assign _7039 = f_lane_cmd == _2774;
    assign _7034 = _579[3:3];
    assign _7035 = _7034 ^ f_slot;
    assign _7036 = _630 & _7035;
    assign _7037 = ~ _7036;
    assign _7040 = _7037 & _7039;
    assign _7306 = _7040 ? _2753 : _7304;
    assign _7065 = _579[3:3];
    assign _7066 = _7065 ^ f_slot;
    assign _7067 = _630 & _7066;
    assign _7068 = ~ _7067;
    assign _7069 = ~ _7068;
    assign _7070 = _576 | _7069;
    assign _7071 = _3150 & _7070;
    assign _7062 = f_lane_cmd == _2776;
    assign _7057 = _579[3:3];
    assign _7058 = _7057 ^ f_slot;
    assign _7059 = _630 & _7058;
    assign _7060 = ~ _7059;
    assign _7063 = _7060 & _7062;
    assign _7064 = _7063 | _3145;
    assign _7072 = _7064 | _7071;
    assign _7055 = f_lane_cmd == _1987;
    assign _7050 = _579[3:3];
    assign _7051 = _7050 ^ f_slot;
    assign _7052 = _630 & _7051;
    assign _7053 = ~ _7052;
    assign _7056 = _7053 & _7055;
    assign _7073 = _7056 | _7072;
    assign _7308 = _7073 ? _2753 : _7306;
    assign _493 = _7308;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2997 <= _2753;
        else
            _2997 <= _493;
    end
    assign _7310 = _2997 | _7309;
    assign _494 = _7310;
    assign _2399 = ~ _512;
    assign _496 = host_pkt1_en;
    assign _2400 = _496 & _2399;
    assign _2398 = g_mode == _1927;
    assign _2401 = _2398 & _2400;
    assign _2402 = _2401 & _494;
    assign _2403 = _2396 | _2402;
    assign _2405 = _2403 & _2404;
    assign _2583 = _2405 & _2582;
    assign _7328 = _2583 ? _7327 : g_run;
    assign _7346 = _2664 ? _7345 : _7328;
    assign _7348 = _2691 ? _2787 : _7346;
    assign _497 = _7348;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_run <= _2787;
        else
            g_run <= _497;
    end
    assign _2590 = g_run == _350;
    assign _499 = host_lane1_stuff;
    assign _2585 = _499 == _2841;
    assign _2586 = ~ _2585;
    assign _2591 = _2586 & _2590;
    assign _3279 = _2591 & _3278;
    assign _7361 = _3279 ? _7350 : _7360;
    assign _7350 = _2434 ? _2753 : g_slip;
    assign _7362 = _2664 ? _7361 : _7350;
    assign _7364 = _2691 ? _2753 : _7362;
    assign _500 = _7364;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_slip <= _2753;
        else
            g_slip <= _500;
    end
    assign _2428 = _506 == _2816;
    assign _2425 = ~ _2407;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2422 <= _2753;
        else
            _2422 <= _2419;
    end
    assign _2415 = _651[7:7];
    assign _2414 = _651[6:6];
    assign _2413 = _651[5:5];
    assign _2412 = _651[4:4];
    assign _2411 = _651[3:3];
    assign _2410 = _651[2:2];
    assign _2409 = _651[1:1];
    assign _2408 = _651[0:0];
    assign _502 = host_lane1_data_pin;
    always @* begin
        case (_502)
        0:
            _2416 = _2408;
        1:
            _2416 = _2409;
        2:
            _2416 = _2410;
        3:
            _2416 = _2411;
        4:
            _2416 = _2412;
        5:
            _2416 = _2413;
        6:
            _2416 = _2414;
        default:
            _2416 = _2415;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2419 <= _2753;
        else
            _2419 <= _2416;
    end
    assign _2423 = _2419 ^ _2422;
    assign _2424 = _512 & _2423;
    assign _2426 = _2424 & _2425;
    assign _2429 = _2426 & _2428;
    assign _2430 = _2429 & _2396;
    assign _2434 = _2430 & g_slip;
    assign _2638 = ~ _2434;
    assign _2662 = _2638 & _2661;
    assign _504 = host_lane1_samp_lane;
    assign _2406 = _512 & _504;
    assign _2407 = _508 | _2406;
    assign _2663 = _2407 ? _2581 : _2662;
    assign _506 = host_lane1_code;
    assign _3237 = _506 == _2816;
    assign _3238 = ~ _3237;
    assign _508 = host_lane1_clk_pin_en;
    assign _3234 = ~ _508;
    assign _510 = host_lane1_readback;
    assign _512 = host_lane1_dir;
    assign _3231 = ~ _512;
    assign _3232 = _2396 & _3231;
    assign _3233 = _3232 & _510;
    assign _3235 = _3233 & _3234;
    assign _3239 = _3235 & _3238;
    assign _3240 = _3239 & _2663;
    assign _3245 = _3240 & _3244;
    assign _7374 = _3245 ? _2841 : _7372;
    assign _7428 = _2664 ? _7427 : _7374;
    assign _2703 = f_lane_cmd == _1987;
    assign _2698 = _579[3:3];
    assign _2699 = _2698 ^ f_slot;
    assign _2700 = _630 & _2699;
    assign _2701 = ~ _2700;
    assign _2704 = _2701 & _2703;
    assign _7430 = _2704 ? _2841 : _7428;
    assign _7267 = f_lane_cmd == _1997;
    assign _7262 = _579[3:3];
    assign _7263 = _7262 ^ f_slot;
    assign _7264 = _630 & _7263;
    assign _7265 = ~ _7264;
    assign _7268 = _7265 & _7267;
    assign _7437 = _7268 ? _7436 : _7430;
    assign _2690 = f_lane_cmd == _2774;
    assign _2685 = _579[3:3];
    assign _2686 = _2685 ^ f_slot;
    assign _2687 = _630 & _2686;
    assign _2688 = ~ _2687;
    assign _2691 = _2688 & _2690;
    assign _7444 = _2691 ? _7443 : _7437;
    assign _3223 = _579[3:3];
    assign _3224 = _3223 ^ f_slot;
    assign _3225 = _630 & _3224;
    assign _3226 = ~ _3225;
    assign _3227 = ~ _3226;
    assign _3228 = _576 | _3227;
    assign _3229 = _3150 & _3228;
    assign _3220 = f_lane_cmd == _2776;
    assign _3215 = _579[3:3];
    assign _3216 = _3215 ^ f_slot;
    assign _3217 = _630 & _3216;
    assign _3218 = ~ _3217;
    assign _3221 = _3218 & _3220;
    assign _3222 = _3221 | _3145;
    assign _3230 = _3222 | _3229;
    assign _7446 = _3230 ? _2841 : _7444;
    assign _513 = _7446;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_mode <= _2841;
        else
            g_mode <= _513;
    end
    assign _2396 = g_mode == _2816;
    assign _2637 = _2396 & _512;
    assign _2664 = _2637 & _2663;
    assign _2666 = _2664 & _2665;
    assign _2671 = _2666 & _2670;
    assign _2672 = _2671 & g_data_left;
    assign _2681 = _2672 & _2680;
    assign g_rx_push = _2681 & _2683;
    assign _2694 = g_rx_push & _2693;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_push_r <= _2753;
        else
            g_push_r <= _2694;
    end
    assign _2733 = g_push_r | _2732;
    assign _3339 = _2733 & _3338;
    assign _3351 = _3339 & _3350;
    assign _6739 = ~ _3336;
    assign _6740 = _6739 & _3351;
    assign _7448 = _6740 ? _2796 : _3336;
    assign _7451 = _3355 ? _7450 : _7448;
    assign _514 = _7451;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3336 <= _2753;
        else
            _3336 <= _514;
    end
    assign _3354 = _3336 | _3351;
    assign _3353 = ~ _3304;
    assign _3355 = _3353 & _3354;
    assign _3299 = _579[2:2];
    assign _3298 = _579[0:0];
    assign _3300 = _3298 ^ _3299;
    assign _3301 = _630 & _3300;
    assign _3302 = ~ _3301;
    assign _3294 = _579[2:2];
    assign _3293 = _579[1:1];
    assign _3295 = _3293 ^ _3294;
    assign _3296 = _630 & _3295;
    assign _3297 = ~ _3296;
    assign _3303 = _516 ? _3302 : _3297;
    assign _3290 = _584 & _582;
    assign _3291 = ~ _3290;
    assign _2370 = ~ g_rx_push_0;
    assign _2364 = g_bitpos_0 + _2785;
    assign _2359 = ~ _2233;
    assign g_tx_bit_0 = _2225 & _2357;
    assign _2360 = g_tx_bit_0 & _2359;
    assign _2361 = _2360 & g_data_left_0;
    assign _2362 = _2323 | _2361;
    assign _2365 = _2362 ? _2364 : g_bitpos_0;
    assign _2367 = _2365 == _2787;
    assign _2368 = ~ _2367;
    assign _2348 = ~ _536;
    assign _2347 = _2346 & _582;
    assign _2349 = _2347 & _2348;
    assign _2369 = _2349 & _2368;
    assign _2371 = _2369 & _2370;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2374 <= _2753;
        else
            _2374 <= _2371;
    end
    assign _2334 = _2333 & _536;
    assign _2335 = ~ _2334;
    assign _2325 = g_bitpos_0 == _1997;
    assign g_rx_push_0 = _2323 & _2325;
    assign _2336 = g_rx_push_0 & _2335;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_push_r_0 <= _2753;
        else
            g_push_r_0 <= _2336;
    end
    assign _2375 = g_push_r_0 | _2374;
    assign _3292 = _2375 & _3291;
    assign _3304 = _3292 & _3303;
    assign _6170 = _3304 | _3355;
    assign _516 = host_rx_to_tx;
    assign _6171 = _516 & _6170;
    assign _517 = _6171;
    assign _5442 = _517 | _5441;
    assign _5444 = _5442 & _5443;
    assign _7452 = _5444 ^ _6880;
    assign _7458 = _7452 ? _7457 : _518;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7461 <= _6176;
        else
            _7461 <= _7458;
    end
    assign _518 = _7461;
    assign f_tx_empty = _518 == _6176;
    assign _2264 = f_tx_empty | _2263;
    assign _2256 = ~ _582;
    assign _2257 = _584 & _2256;
    assign _2266 = _2257 ? _2265 : _2264;
    assign _3870 = ~ _2266;
    assign _7469 = g_bitpos_0 + _2785;
    assign _2319 = g_cnt_0[5:0];
    assign _2320 = _2319 < _526;
    assign _2321 = ~ _2320;
    assign _2315 = g_cnt_0[15:6];
    assign _2317 = _2315 == _4125;
    assign _2318 = ~ _2317;
    assign _2322 = _2318 | _2321;
    assign _2323 = _2314 & _2322;
    assign _7470 = _2323 ? _7469 : _7467;
    assign _7471 = _2314 ? _7470 : _7467;
    assign _7472 = _2307 ? _7471 : _7467;
    assign _7473 = _3207 ? _7467 : _7472;
    assign _7463 = g_bitpos_0 + _2785;
    assign _7464 = g_data_left_0 ? _7463 : g_bitpos_0;
    assign _7465 = _2233 ? g_bitpos_0 : _7464;
    assign _7466 = _2357 ? _7465 : g_bitpos_0;
    assign _7467 = _2225 ? _7466 : g_bitpos_0;
    assign _7474 = _2306 ? _7473 : _7467;
    assign _7476 = _2333 ? _2787 : _7474;
    assign _519 = _7476;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_bitpos_0 <= _2787;
        else
            g_bitpos_0 <= _519;
    end
    assign _2253 = g_bitpos_0 == _2787;
    assign _7492 = _7491 ? _7489 : g_lim_0;
    assign _7493 = g_len_cap_0 ? _7492 : g_lim_0;
    assign _520 = _7493;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_lim_0 <= _1865;
        else
            g_lim_0 <= _520;
    end
    assign _2245 = { _1865,
                     g_lim_0 };
    assign _522 = host_lane0_frame_bits;
    assign _7484 = g_sr_0[3:0];
    assign _524 = host_lane0_len_max;
    assign _7485 = _524 < _7484;
    assign _7486 = _7485 ? _524 : _7484;
    assign _7488 = { _2753,
                     _7486,
                     _2787 };
    assign _526 = host_lane0_skip;
    assign _7482 = { _2841,
                     _526 };
    assign _7489 = _7482 + _7488;
    assign _7490 = { _1865,
                     _7489 };
    assign _7491 = _7490 < _522;
    assign _7514 = _7491 ? _2796 : g_len_known_0;
    assign _528 = host_lane0_len_pos;
    assign _7500 = g_cnt_0[5:0];
    assign _7501 = _7500 == _528;
    assign _7496 = g_cnt_0[15:6];
    assign _7498 = _7496 == _4125;
    assign _7494 = ~ _556;
    assign _530 = host_lane0_len_en;
    assign _7495 = _530 & _7494;
    assign _7499 = _7495 & _7498;
    assign _7502 = _7499 & _7501;
    assign _7504 = _7502 ? _2796 : g_len_cap_0;
    assign _7505 = _2314 ? _7504 : g_len_cap_0;
    assign _7506 = _2307 ? _7505 : g_len_cap_0;
    assign _7507 = _3207 ? g_len_cap_0 : _7506;
    assign _7508 = _2306 ? _7507 : g_len_cap_0;
    assign _7510 = g_len_cap_0 ? _2753 : _7508;
    assign _7512 = _2333 ? _2753 : _7510;
    assign _531 = _7512;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_len_cap_0 <= _2753;
        else
            g_len_cap_0 <= _531;
    end
    assign _7515 = g_len_cap_0 ? _7514 : g_len_known_0;
    assign _7517 = _2333 ? _2753 : _7515;
    assign _532 = _7517;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_len_known_0 <= _2753;
        else
            g_len_known_0 <= _532;
    end
    assign _2246 = g_len_known_0 ? _2245 : _522;
    assign _7647 = g_cnt_0 + _8108;
    assign _2312 = ~ g_hunt_0;
    assign _2308 = _2306 & _2307;
    assign _2313 = _2308 & _2312;
    assign _2314 = _2313 & g_data_left_0;
    assign _7648 = _2314 ? _7647 : _7645;
    assign _7649 = _2307 ? _7648 : _7645;
    assign _7650 = _3207 ? _7645 : _7649;
    assign _7641 = g_cnt_0 + _8108;
    assign _7642 = g_data_left_0 ? _7641 : g_cnt_0;
    assign _7643 = _2233 ? g_cnt_0 : _7642;
    assign _534 = host_lane0_crc_width;
    assign _7632 = g_left_0 - _5931;
    assign _5988 = ~ g_data_left_0;
    assign _536 = host_lane0_align;
    assign _7616 = _582 & _536;
    assign _538 = host_lane0_sync_mask;
    assign _540 = host_lane0_sync;
    assign _7519 = _567 == _1927;
    assign _7520 = _7519 ? _2055 : g_prev_0;
    assign _7521 = _2306 ? _7520 : g_prev_0;
    assign _7523 = _2333 ? _2796 : _7521;
    assign _541 = _7523;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _541;
    end
    assign _3197 = _2055 == g_prev_0;
    assign _7525 = _7524 ? _2055 : _3193;
    assign _7526 = _2306 ? _3193 : _7525;
    assign _542 = _7526;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3193 <= _2753;
        else
            _3193 <= _542;
    end
    assign _3189 = ~ _2156;
    assign _2155 = ~ g_slip_0;
    assign _2150 = _2147[17:0];
    assign _2144 = _2081 + _2083;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2147 <= _2507;
        else
            _2147 <= _2144;
    end
    assign _2148 = _2147[18:18];
    assign _2149 = ~ _2148;
    assign _2151 = { _2149,
                     _2150 };
    assign _2142 = _2134[17:0];
    assign _2140 = _2134[18:18];
    assign _2141 = ~ _2140;
    assign _2143 = { _2141,
                     _2142 };
    assign _2152 = _2143 < _2151;
    assign _2137 = _2134[17:0];
    assign _2132 = ~ _2112;
    assign _2131 = ~ _2130;
    assign _2133 = _2131 & _2132;
    assign _2127 = { gnd,
                     g_ph_0 };
    assign _2120 = g_ph_0 == _1767;
    assign _2121 = { _2120,
                     _2120 };
    assign _2122 = { _2121,
                     _2121 };
    assign _2123 = { _2122,
                     _2122 };
    assign _2124 = { _2123,
                     _2123 };
    assign _2125 = { _2124,
                     _2120 };
    assign _2118 = { gnd,
                     _2117 };
    assign _2126 = _2118 | _2125;
    assign _2111 = ~ _2110;
    assign _7595 = ~ g_hoff_0;
    assign _7592 = _2034 & _2062;
    assign _7593 = _7592 & _2064;
    assign _7594 = _7593 ? _2110 : g_hoff_0;
    assign _2179 = _2162 < g_ph_0;
    assign _2180 = ~ _2179;
    assign _2117 = g_ph_0 - _8108;
    assign _7577 = g_ph_0 + _8108;
    assign _7578 = _2183 ? _7577 : g_ph_0;
    assign _7579 = _2176 ? _2117 : _7578;
    assign _7581 = _2074 ? _1767 : _7579;
    assign _7582 = _2070 ? _2162 : _7581;
    assign _7584 = _7582 + _8108;
    assign _7560 = _7556 == _1715;
    assign _7552 = { gnd,
                     _552 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7555 <= _1715;
        else
            _7555 <= _7552;
    end
    assign _7546 = { gnd,
                     _552 };
    assign _7548 = _7546 - _7191;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7551 <= _1715;
        else
            _7551 <= _7548;
    end
    assign _544 = host_lane0_div_frac;
    assign _7564 = { gnd,
                     _544 };
    assign _7566 = _7565[7:0];
    assign _7567 = _7562 ? _7566 : _7535;
    assign _7568 = _7532 ? _7567 : _7535;
    assign _7570 = _2333 ? _1865 : _7568;
    assign _545 = _7570;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _7535 <= _1865;
        else
            _7535 <= _545;
    end
    assign _7563 = { gnd,
                     _7535 };
    assign _7565 = _7563 + _7564;
    assign _7571 = _7565[8:8];
    assign _7572 = _7562 ? _7571 : g_extra_0;
    assign _7573 = _7532 ? _7572 : g_extra_0;
    assign _7575 = _2333 ? _2753 : _7573;
    assign _546 = _7575;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_extra_0 <= _2753;
        else
            g_extra_0 <= _546;
    end
    assign _7556 = g_extra_0 ? _7555 : _7551;
    assign _7542 = { gnd,
                     g_ph_0 };
    assign _7557 = _7542 == _7556;
    assign _2182 = _2156 & _2181;
    assign _2183 = _2182 & g_hoff_0;
    assign _7540 = ~ _2183;
    assign _2175 = ~ g_hoff_0;
    assign _2174 = _2156 & _2173;
    assign _2176 = _2174 & _2175;
    assign _7539 = ~ _2176;
    assign _7541 = _7539 & _7540;
    assign _7558 = _7541 & _7557;
    assign _2072 = ~ _2064;
    assign _2073 = _2034 | _2072;
    assign _2074 = _2062 & _2073;
    assign _7561 = _2074 ? _7560 : _7558;
    assign _7537 = ~ _2070;
    assign _7536 = ~ _2043;
    assign _7538 = _7536 & _7537;
    assign _7562 = _7538 & _7561;
    assign _7586 = _7562 ? _1767 : _7584;
    assign _7531 = ~ _2043;
    assign _7528 = _2034 & _2062;
    assign _7527 = _2032 | _1095;
    assign _7529 = _7527 | _7528;
    assign _7530 = _7529 | _2038;
    assign _7532 = _7530 & _7531;
    assign _7587 = _7532 ? _7586 : g_ph_0;
    assign _7589 = _2333 ? _1767 : _7587;
    assign _547 = _7589;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_ph_0 <= _1767;
        else
            g_ph_0 <= _547;
    end
    assign _2178 = g_ph_0 < _2162;
    assign _2105 = _2097[7:7];
    assign _2104 = _2097[6:6];
    assign _2103 = _2097[5:5];
    assign _2102 = _2097[4:4];
    assign _2101 = _2097[3:3];
    assign _2100 = _2097[2:2];
    assign _2099 = _2097[1:1];
    assign _549 = pins_hn;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2097 <= _1865;
        else
            _2097 <= _549;
    end
    assign _2098 = _2097[0:0];
    always @* begin
        case (_569)
        0:
            _2106 = _2098;
        1:
            _2106 = _2099;
        2:
            _2106 = _2100;
        3:
            _2106 = _2101;
        4:
            _2106 = _2102;
        5:
            _2106 = _2103;
        6:
            _2106 = _2104;
        default:
            _2106 = _2105;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2109 <= _2753;
        else
            _2109 <= _2106;
    end
    assign _2110 = _2109 == _2055;
    assign _2129 = ~ g_hoff_0;
    assign _2130 = _2129 & _2110;
    assign _2181 = _2130 ? _2180 : _2178;
    assign _2171 = _2134[17:0];
    assign _2169 = _2134[18:18];
    assign _2170 = ~ _2169;
    assign _2172 = { _2170,
                     _2171 };
    assign _2167 = _2164[17:0];
    assign _2158 = _552[15:1];
    assign _2159 = { _2753,
                     _2158 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2162 <= _1767;
        else
            _2162 <= _2159;
    end
    assign gnd = 1'b0;
    assign _2164 = { gnd,
                     _2162,
                     _1927 };
    assign _2165 = _2164[18:18];
    assign _2166 = ~ _2165;
    assign _2168 = { _2166,
                     _2167 };
    assign _2173 = _2168 < _2172;
    assign _7590 = _2173 | _2181;
    assign _7591 = _2156 & _7590;
    assign _7596 = _7591 ? _7595 : _7594;
    assign _7597 = _2070 ? _2110 : _7596;
    assign _7599 = _2333 ? _2753 : _7597;
    assign _550 = _7599;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_hoff_0 <= _2753;
        else
            g_hoff_0 <= _550;
    end
    assign _2112 = g_hoff_0 & _2111;
    assign _2128 = _2112 ? _2127 : _2126;
    assign _2134 = { _2128,
                     _2133,
                     vdd };
    assign _2135 = _2134[18:18];
    assign _2136 = ~ _2135;
    assign _2138 = { _2136,
                     _2137 };
    assign _2090 = _2087[17:0];
    assign _2083 = { _2787,
                     _552 };
    assign _552 = host_lane0_div_int;
    assign _2079 = _552[15:1];
    assign _2081 = { _2841,
                     _2079,
                     _2841 };
    assign _2084 = _2081 - _2083;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2087 <= _2507;
        else
            _2087 <= _2084;
    end
    assign _2088 = _2087[18:18];
    assign _2089 = ~ _2088;
    assign _2091 = { _2089,
                     _2090 };
    assign _2139 = _2091 < _2138;
    assign _2153 = _2139 & _2152;
    assign _1095 = g_mode_0 == _2025;
    assign _2076 = _2032 | _1095;
    assign _2075 = _2062 & _2064;
    assign _2077 = _2075 & _2076;
    assign _2154 = _2077 & _2153;
    assign _2156 = _2154 & _2155;
    assign _7524 = _2156 | _2070;
    assign _7601 = _7524 ? _2796 : _3187;
    assign _7603 = _2306 ? _2753 : _7601;
    assign _7605 = _2333 ? _2753 : _7603;
    assign _553 = _7605;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3187 <= _2753;
        else
            _3187 <= _553;
    end
    assign _3183 = ~ _2043;
    assign _3184 = _2064 & _3183;
    assign _3188 = _3184 & _3187;
    assign _3190 = _3188 & _3189;
    assign _3194 = _3190 ? _3193 : _2055;
    assign _3182 = _567 == _1927;
    assign _3198 = _3182 ? _3197 : _3194;
    assign _7606 = _2307 ? _5967 : g_sr_0;
    assign _7607 = _3207 ? g_sr_0 : _7606;
    assign _7608 = _2306 ? _7607 : g_sr_0;
    assign _7610 = _2333 ? _1767 : _7608;
    assign _554 = _7610;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_sr_0 <= _1767;
        else
            g_sr_0 <= _554;
    end
    assign _5966 = g_sr_0[14:0];
    assign _5967 = { _5966,
                     _3198 };
    assign _5968 = _5967 ^ _540;
    assign _5969 = _5968 & _538;
    assign _5971 = _5969 == _1767;
    assign _556 = host_lane0_crc_resid;
    assign _5961 = ~ _556;
    assign _5962 = _5961 | g_hunt_0;
    assign _5972 = _5962 & _5971;
    assign _7612 = _5972 ? _2753 : g_hunt_0;
    assign _7613 = _2307 ? _7612 : g_hunt_0;
    assign _7614 = _3207 ? g_hunt_0 : _7613;
    assign _7615 = _2306 ? _7614 : g_hunt_0;
    assign _7617 = _2333 ? _7616 : _7615;
    assign _557 = _7617;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_hunt_0 <= _2753;
        else
            g_hunt_0 <= _557;
    end
    assign _5986 = ~ g_hunt_0;
    assign _5985 = _2306 & _2307;
    assign _5987 = _5985 & _5986;
    assign _5989 = _5987 & _5988;
    assign _5990 = _5989 & _2356;
    assign _7633 = _5990 ? _7632 : _7630;
    assign _2307 = ~ _2233;
    assign _7634 = _2307 ? _7633 : _7630;
    assign _7635 = _3207 ? _7630 : _7634;
    assign _7626 = g_left_0 - _5931;
    assign _7627 = g_data_left_0 ? g_left_0 : _7626;
    assign _7628 = _2233 ? g_left_0 : _7627;
    assign _7629 = _2357 ? _7628 : g_left_0;
    assign _7630 = _2225 ? _7629 : g_left_0;
    assign _7636 = _2306 ? _7635 : _7630;
    assign _7637 = _7624 ? _534 : _7636;
    assign _7639 = _2333 ? _6176 : _7637;
    assign _558 = _7639;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_left_0 <= _6176;
        else
            g_left_0 <= _558;
    end
    assign _2355 = g_left_0 == _6176;
    assign _2356 = ~ _2355;
    assign _2350 = _2233 | g_data_left_0;
    assign _2357 = _2350 | _2356;
    assign _7644 = _2357 ? _7643 : g_cnt_0;
    assign _7645 = _2225 ? _7644 : g_cnt_0;
    assign _7651 = _2306 ? _7650 : _7645;
    assign _7653 = _2333 ? _1767 : _7651;
    assign _559 = _7653;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_cnt_0 <= _1767;
        else
            g_cnt_0 <= _559;
    end
    assign g_data_left_0 = g_cnt_0 < _2246;
    assign _2234 = ~ _2233;
    assign _2248 = _2234 & g_data_left_0;
    assign _2254 = _2248 & _2253;
    assign _3869 = _2225 & _2254;
    assign _3871 = _3869 & _3870;
    assign _7654 = ~ _582;
    assign _7655 = _584 & _7654;
    assign _7656 = _7655 & _3871;
    assign _7660 = _7656 ? _2753 : _7658;
    assign _7662 = _6726 ? _2753 : _7660;
    assign _7664 = _6719 ? _2753 : _7662;
    assign _560 = _7664;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2957 <= _2753;
        else
            _2957 <= _560;
    end
    assign _7666 = _2957 | _7665;
    assign _561 = _7666;
    assign _2035 = ~ _582;
    assign _2036 = _584 & _2035;
    assign _2037 = _2034 & _2036;
    assign _2038 = _2037 & _561;
    assign _2039 = _2032 | _2038;
    assign _2041 = _2039 & _2040;
    assign _2225 = _2041 & _2224;
    assign _7684 = _2225 ? _7683 : g_run_0;
    assign _7702 = _2306 ? _7701 : _7684;
    assign _7704 = _2333 ? _2787 : _7702;
    assign _562 = _7704;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_run_0 <= _2787;
        else
            g_run_0 <= _562;
    end
    assign _2232 = g_run_0 == _343;
    assign _564 = host_lane0_stuff;
    assign _2227 = _564 == _2841;
    assign _2228 = ~ _2227;
    assign _2233 = _2228 & _2232;
    assign _3207 = _2233 & _3206;
    assign _7717 = _3207 ? _7706 : _7716;
    assign _7706 = _2070 ? _2753 : g_slip_0;
    assign _7718 = _2306 ? _7717 : _7706;
    assign _7720 = _2333 ? _2753 : _7718;
    assign _565 = _7720;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_slip_0 <= _2753;
        else
            g_slip_0 <= _565;
    end
    assign _567 = host_lane0_code;
    assign _2064 = _567 == _2816;
    assign _2061 = ~ _2043;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2058 <= _2753;
        else
            _2058 <= _2055;
    end
    assign _2051 = _651[7:7];
    assign _2050 = _651[6:6];
    assign _2049 = _651[5:5];
    assign _2048 = _651[4:4];
    assign _2047 = _651[3:3];
    assign _2046 = _651[2:2];
    assign _2045 = _651[1:1];
    assign _2044 = _651[0:0];
    assign _569 = host_lane0_data_pin;
    always @* begin
        case (_569)
        0:
            _2052 = _2044;
        1:
            _2052 = _2045;
        2:
            _2052 = _2046;
        3:
            _2052 = _2047;
        4:
            _2052 = _2048;
        5:
            _2052 = _2049;
        6:
            _2052 = _2050;
        default:
            _2052 = _2051;
        endcase
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2055 <= _2753;
        else
            _2055 <= _2052;
    end
    assign _2059 = _2055 ^ _2058;
    assign _2060 = _582 & _2059;
    assign _2062 = _2060 & _2061;
    assign _2065 = _2062 & _2064;
    assign _2066 = _2065 & _2032;
    assign _2070 = _2066 & g_slip_0;
    assign _2280 = ~ _2070;
    assign _2304 = _2280 & _2303;
    assign _571 = host_lane0_samp_lane;
    assign _2042 = _582 & _571;
    assign _573 = host_lane0_clk_pin_en;
    assign _2043 = _573 | _2042;
    assign _2305 = _2043 ? _2223 : _2304;
    assign _2032 = g_mode_0 == _2816;
    assign _2279 = _2032 & _582;
    assign _2306 = _2279 & _2305;
    assign _7784 = _2306 ? _7783 : _7730;
    assign _2345 = f_lane_cmd == _2782;
    assign _2340 = _579[2:2];
    assign _2341 = _2340 ^ f_slot;
    assign _2342 = _630 & _2341;
    assign _2343 = ~ _2342;
    assign _2346 = _2343 & _2345;
    assign _7786 = _2346 ? _2841 : _7784;
    assign _7623 = f_lane_cmd == _2780;
    assign _7618 = _579[2:2];
    assign _7619 = _7618 ^ f_slot;
    assign _7620 = _630 & _7619;
    assign _7621 = ~ _7620;
    assign _7624 = _7621 & _7623;
    assign _7793 = _7624 ? _7792 : _7786;
    assign _2332 = f_lane_cmd == _2785;
    assign _2327 = _579[2:2];
    assign _2328 = _2327 ^ f_slot;
    assign _2329 = _630 & _2328;
    assign _2330 = ~ _2329;
    assign _2333 = _2330 & _2332;
    assign _7800 = _2333 ? _7799 : _7793;
    assign _3151 = _579[2:2];
    assign _3152 = _3151 ^ f_slot;
    assign _3153 = _630 & _3152;
    assign _3154 = ~ _3153;
    assign _3155 = ~ _3154;
    assign _3156 = _576 | _3155;
    assign _3157 = _3150 & _3156;
    assign _3139 = f_lane_cmd == _2776;
    assign _3134 = _579[2:2];
    assign _3135 = _3134 ^ f_slot;
    assign _3136 = _630 & _3135;
    assign _3137 = ~ _3136;
    assign _3140 = _3137 & _3139;
    assign _3146 = _3140 | _3145;
    assign _3158 = _3146 | _3157;
    assign _7802 = _3158 ? _2841 : _7800;
    assign _574 = _7802;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            g_mode_0 <= _2841;
        else
            g_mode_0 <= _574;
    end
    assign _2034 = g_mode_0 == _1927;
    assign _2953 = _2034 | _2032;
    assign _6725 = f_lane_cmd == _2785;
    assign _6720 = _579[2:2];
    assign _6721 = _6720 ^ f_slot;
    assign _6722 = _630 & _6721;
    assign _6723 = ~ _6722;
    assign _6726 = _6723 & _6725;
    assign _7808 = _6726 ? _2796 : _2951;
    assign _6711 = _579[2:2];
    assign _6712 = _6711 ^ f_slot;
    assign _6713 = _630 & _6712;
    assign _6714 = ~ _6713;
    assign _6715 = ~ _6714;
    assign _576 = host_halt_both;
    assign _6716 = _576 | _6715;
    assign _6717 = _3150 & _6716;
    assign _6708 = f_lane_cmd == _2776;
    assign _6703 = _579[2:2];
    assign _6704 = _6703 ^ f_slot;
    assign _6705 = _630 & _6704;
    assign _6706 = ~ _6705;
    assign _6709 = _6706 & _6708;
    assign _6710 = _6709 | _3145;
    assign _6718 = _6710 | _6717;
    assign _1815 = _1261[90:88];
    assign _1814 = _1255[90:88];
    assign _1813 = _1249[90:88];
    assign _1812 = _646[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _1812;
        1:
            f_w_tx_pin = _1813;
        2:
            f_w_tx_pin = _1814;
        default:
            f_w_tx_pin = _1815;
        endcase
    end
    assign _1808 = _1261[87:87];
    assign _1807 = _1255[87:87];
    assign _1806 = _1249[87:87];
    assign _1805 = _646[87:87];
    always @* begin
        case (f_winner)
        0:
            _1809 = _1805;
        1:
            _1809 = _1806;
        2:
            _1809 = _1807;
        default:
            _1809 = _1808;
        endcase
    end
    assign _7803 = ~ _1809;
    assign _7804 = _1784 & _7803;
    assign _7806 = _7804 ? f_w_tx_pin : _2787;
    assign f_lane_cmd = _7806;
    assign _6701 = f_lane_cmd == _2782;
    assign _579 = host_owners;
    assign _6696 = _579[2:2];
    assign _6697 = _6696 ^ f_slot;
    assign _6698 = _630 & _6697;
    assign _6699 = ~ _6698;
    assign _6702 = _6699 & _6701;
    assign _6719 = _6702 | _6718;
    assign _7810 = _6719 ? _2753 : _7808;
    assign _580 = _7810;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2951 <= _2753;
        else
            _2951 <= _580;
    end
    assign _582 = host_lane0_dir;
    assign _2947 = ~ _582;
    assign _584 = host_pkt0_en;
    assign _2948 = _584 & _2947;
    assign _2952 = _2948 & _2951;
    assign _2954 = _2952 & _2953;
    assign _2959 = _2954 & _2958;
    assign _2964 = _2959 & _2963;
    assign f_pkt_tx_req0 = _2964 & _2977;
    assign _4009 = f_pkt_tx_req0 | _2983;
    assign _2941 = f_fetch_rd | f_sweeping;
    assign _2945 = _2941 | f_store_we;
    assign _2946 = ~ _2945;
    assign f_pkt_g0 = _2946 & _4009;
    assign _6756 = f_pkt_g0 ? _6755 : _6753;
    assign _7811 = _6756[11:4];
    assign _2943 = ~ f_sweeping;
    assign _586 = host_rec_we;
    assign _2942 = _586 & _2851;
    assign f_store_we = _2942 & _2943;
    assign _7813 = f_store_we ? _7812 : _7811;
    assign _7815 = f_sweeping ? _7814 : _7813;
    assign _2936 = f_beat < _2776;
    assign f_fetch_rd = f_in_fetch & _2936;
    assign _7818 = f_fetch_rd ? _7817 : _7815;
    assign _7878 = _7877[_7818];
    always @(posedge _625) begin
        if (_7887)
            _7888 <= _7878;
    end
    assign _8009 = { _7888,
                     _7896,
                     _7904,
                     _7912,
                     _7920,
                     _7928,
                     _7936,
                     _7944,
                     _7952,
                     _7960,
                     _7968,
                     _7976,
                     _7984,
                     _7992,
                     _8000,
                     _8008 };
    assign _587 = _8009;
    assign _698 = _630 ? _697 : _587;
    assign _8012 = f_beat == _2785;
    assign _8013 = _8012 ? _698 : _589;
    assign _8010 = _615 == _1927;
    assign _8014 = _8010 ? _8013 : _589;
    assign _588 = _8014;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2833 <= _8155;
        else
            _2833 <= _588;
    end
    assign _8018 = _630 ? _8017 : _2833;
    assign _589 = _8018;
    assign _706 = _589[87:80];
    assign _704 = f_beat == _2785;
    assign _705 = f_in_fetch & _704;
    assign _708 = _705 ? _707 : _706;
    assign _709 = _708[7:7];
    assign _757 = _709 ? _756 : _2787;
    assign _788 = _757 < _787;
    assign _789 = _788 ? _787 : _757;
    assign _852 = _789 < _851;
    assign _853 = _852 ? _851 : _789;
    assign _980 = _853 < _979;
    assign _981 = _980 ? _979 : _853;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1196 <= _2787;
        else
            _1196 <= _981;
    end
    assign f_adjage0 = _630 ? _1199 : _1196;
    always @* begin
        case (f_winner)
        0:
            _6296 = f_adjage0;
        1:
            _6296 = f_adjage1;
        2:
            _6296 = f_adjage2;
        default:
            _6296 = f_adjage3;
        endcase
    end
    assign _6298 = f_entry_now ? _2787 : _6296;
    assign _8058 = { _4128,
                     _6298 };
    assign _8054 = f_pre_fix & f_tick;
    assign _8055 = { _8111,
                     _8054 };
    assign _8051 = _597 + _8108;
    assign _8047 = _597 == _4108;
    assign _8048 = ~ _8047;
    assign _743 = 9'b111111111;
    assign _744 = _591 == _743;
    assign _741 = 6'b111111;
    assign _740 = _591[5:0];
    assign _742 = _740 == _741;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8028 <= _5633;
        else
            _8028 <= _8025;
    end
    assign _8019 = 9'b000000001;
    assign _8020 = _591 + _8019;
    assign _8022 = f_start_ok ? _5633 : _8020;
    assign _590 = _8022;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8025 <= _5633;
        else
            _8025 <= _590;
    end
    assign _8029 = _630 ? _8028 : _8025;
    assign _591 = _8029;
    assign _737 = _591[2:0];
    assign _739 = _737 == _1997;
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
    assign _8049 = f_tick & _8048;
    assign _8052 = _8049 ? _8051 : _597;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8040 <= _2787;
        else
            _8040 <= _8037;
    end
    assign _8031 = _1784 ? _6277 : _2787;
    assign _8032 = f_in_eval ? _8031 : f_ent_rst;
    assign _8034 = f_start_ok ? _1997 : _8032;
    assign _592 = _8034;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8037 <= _2787;
        else
            _8037 <= _592;
    end
    assign _8041 = _630 ? _8040 : _8037;
    assign f_ent_rst = _8041;
    assign _8044 = f_ent_rst[1:1];
    assign _719 = _718[63:62];
    assign _721 = _719 == _2841;
    assign _722 = ~ _721;
    assign _716 = f_beat == _2782;
    assign _595 = host_pre_entry;
    assign _714 = _595 & f_in_fetch;
    assign _717 = _714 & _716;
    assign f_pre_fix = _717 & _722;
    assign _8045 = f_pre_fix & _8044;
    assign _8056 = _8045 ? _8055 : _8052;
    assign _8042 = f_a_rst[1:1];
    assign _8043 = f_act_en & _8042;
    assign _8059 = _8043 ? _8058 : _8056;
    assign _8061 = f_start_ok ? _1767 : _8059;
    assign _596 = _8061;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8064 <= _1767;
        else
            _8064 <= _596;
    end
    assign _8068 = _630 ? _8067 : _8064;
    assign _597 = _8068;
    assign _1293 = _1249[25:24];
    always @* begin
        case (_1293)
        0:
            _1294 = f_clk0;
        1:
            _1294 = _597;
        2:
            _1294 = _273;
        default:
            _1294 = _273;
        endcase
    end
    assign _1296 = _1294 == _4108;
    assign _1386 = _1296 ? _1385 : _1382;
    assign _674 = { f_in_eval,
                    f_in_eval };
    assign _675 = { _674,
                    _674 };
    assign _676 = { _675,
                    _675 };
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8084 <= _1865;
        else
            _8084 <= _8081;
    end
    assign _1261 = f_rec[511:400];
    assign f_chgmask3 = _1261[23:16];
    assign _1255 = f_rec[399:288];
    assign f_chgmask2 = _1255[23:16];
    assign f_chgmask0 = _646[23:16];
    always @* begin
        case (f_winner)
        0:
            _8074 = f_chgmask0;
        1:
            _8074 = f_chgmask1;
        2:
            _8074 = f_chgmask2;
        default:
            _8074 = f_chgmask3;
        endcase
    end
    assign _8075 = _1784 ? _8074 : _1865;
    assign _8076 = ~ _8075;
    assign f_watch = _718[57:50];
    assign _8071 = ~ f_watch;
    assign _8072 = f_changed_all & _8071;
    assign _8077 = _8072 & _8076;
    assign _599 = host_keep_chg;
    assign _8069 = f_in_eval & _599;
    assign _8078 = _8069 ? _8077 : _1865;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8081 <= _1865;
        else
            _8081 <= _8078;
    end
    assign _8085 = _630 ? _8084 : _8081;
    assign f_kept = _8085;
    assign _677 = f_kept & _676;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _670 <= _1865;
        else
            _670 <= _667;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _667 <= _1865;
        else
            _667 <= f_pins_s;
    end
    assign _671 = _630 ? _670 : _667;
    assign f_chg_now = f_pins_s ^ _671;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8098 <= _1865;
        else
            _8098 <= _8095;
    end
    assign _8087 = _615 == _2816;
    assign _8089 = _8087 ? _1865 : f_changed;
    assign _8086 = _615 == _1927;
    assign _8090 = _8086 ? f_changed_all : _8089;
    assign _8092 = f_start_ok ? _1865 : _8090;
    assign _601 = _8092;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8095 <= _1865;
        else
            _8095 <= _601;
    end
    assign _8099 = _630 ? _8098 : _8095;
    assign f_changed = _8099;
    assign _673 = f_changed | f_chg_now;
    assign f_changed_all = _673 | _677;
    assign _1287 = f_changed_all & f_chgmask1;
    assign _1289 = _1287 == _1865;
    assign _1290 = ~ _1289;
    assign f_chgmask1 = _1249[23:16];
    assign _1286 = f_chgmask1 == _1865;
    assign _1291 = _1286 | _1290;
    assign _1280 = _1249[7:0];
    assign _1278 = _1249[15:8];
    assign _604 = pins_in;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _651 <= _1865;
        else
            _651 <= _604;
    end
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_pins_s <= _1865;
        else
            f_pins_s <= _651;
    end
    assign _1279 = f_pins_s ^ _1278;
    assign _1281 = _1279 & _1280;
    assign _1283 = _1281 == _1865;
    assign _1249 = f_rec[287:176];
    assign f_valid1 = _1249[111:111];
    assign _1284 = f_valid1 & _1283;
    assign _1292 = _1284 & _1291;
    assign _1387 = _1292 & _1386;
    assign _1397 = _1387 & _1396;
    assign _1439 = _1397 & _1438;
    assign _1440 = f_in_eval & _1439;
    assign _1444 = _1440 & _1443;
    assign f_fire1 = _1444 & _1276;
    assign _1794 = f_fire1 ? _1927 : _1792;
    assign f_winner = f_fire0 ? _2841 : _1794;
    always @* begin
        case (f_winner)
        0:
            _6277 = _6273;
        1:
            _6277 = _6274;
        2:
            _6277 = _6275;
        default:
            _6277 = _6276;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6278 : _6277;
    assign _8100 = f_a_rst[0:0];
    assign _641 = f_beat == _2776;
    assign f_in_fetch = _615 == _1927;
    assign f_entry_now = f_in_fetch & _641;
    assign f_act_en = f_entry_now | _1784;
    assign _8101 = f_act_en & _8100;
    assign _8117 = _8101 ? _8116 : _8114;
    assign _8119 = f_start_ok ? _1767 : _8117;
    assign _605 = _8119;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8122 <= _1767;
        else
            _8122 <= _605;
    end
    assign _8126 = _630 ? _8125 : _8122;
    assign f_clk0 = _8126;
    assign _3653 = _718[33:32];
    always @* begin
        case (_3653)
        0:
            _3654 = f_clk0;
        1:
            _3654 = _597;
        2:
            _3654 = _273;
        default:
            _3654 = _273;
        endcase
    end
    assign _3652 = _718[49:34];
    assign _3655 = _3652 < _3654;
    assign _718 = f_rec[63:0];
    assign _3650 = _718[31:31];
    assign _3648 = ~ _1784;
    assign _3649 = f_in_eval & _3648;
    assign _3651 = _3649 & _3650;
    assign _3656 = _3651 & _3655;
    assign _3658 = _3656 & _3657;
    assign _3666 = _3658 | f_unexp_now;
    assign f_viol_now = _3666 | f_amb_now;
    assign _8132 = f_viol_now ? _8131 : f_beat;
    assign _8135 = _1784 ? _8134 : _8132;
    assign _8128 = _615 == _2816;
    assign _8136 = _8128 ? _8135 : f_beat;
    assign _8127 = _615 == _1927;
    assign _8139 = _8127 ? _8138 : _8136;
    assign _8141 = f_start_ok ? _2787 : _8139;
    assign _607 = _8141;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8144 <= _2787;
        else
            _8144 <= _607;
    end
    assign _8148 = _630 ? _8147 : _8144;
    assign f_beat = _8148;
    assign _8151 = f_beat == _2776;
    assign _8152 = _8151 ? _698 : _610;
    assign _8149 = _615 == _1927;
    assign _8153 = _8149 ? _8152 : _610;
    assign _609 = _8153;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2821 <= _8155;
        else
            _2821 <= _609;
    end
    assign _8157 = _630 ? _8156 : _2821;
    assign _610 = _8157;
    assign f_rec = { _610,
                     _275,
                     _277,
                     _589 };
    assign _646 = f_rec[175:64];
    assign f_valid0 = _646[111:111];
    assign _661 = f_valid0 & _660;
    assign _684 = _661 & _683;
    assign _1019 = _684 & _1018;
    assign _1185 = _1019 & _1184;
    assign _1237 = _1185 & _1236;
    assign _1238 = f_in_eval & _1237;
    assign _1244 = _1238 & _1243;
    assign f_fire0 = _1244 & _1276;
    assign _1446 = f_fire0 | f_fire1;
    assign _1615 = _1446 | f_fire2;
    assign _1784 = _1615 | f_fire3;
    assign _8158 = ~ _1784;
    assign f_in_eval = _615 == _2816;
    assign _8159 = f_in_eval & _8158;
    assign _8160 = _8159 & f_viol_now;
    assign _8167 = _8160 & _8166;
    assign _611 = _8167;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3149 <= _2753;
        else
            _3149 <= _611;
    end
    assign _3150 = _630 & _3149;
    assign _5090 = _3150 & _576;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _3143 <= _2753;
        else
            _3143 <= _613;
    end
    assign _3144 = _630 & _3143;
    assign _613 = host_stop;
    assign _3145 = _613 | _3144;
    assign f_stop_me = _3145 | _5090;
    assign _8192 = f_stop_me ? _2841 : _8190;
    assign _8194 = f_start_ok ? _1927 : _8192;
    assign _614 = _8194;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _2810 <= _2841;
        else
            _2810 <= _614;
    end
    assign _8198 = _630 ? _8197 : _2810;
    assign _615 = _8198;
    assign _2846 = _615 == _2841;
    assign _2851 = _2846 & _2850;
    assign _617 = host_verify;
    assign _5167 = _617 & _2851;
    assign _5169 = _5167 & _5168;
    assign _8200 = _5169 ? _2796 : f_sweeping;
    assign _8210 = f_sweeping ? _8209 : _8200;
    assign _618 = _8210;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_sweeping <= _2753;
        else
            f_sweeping <= _618;
    end
    assign _8223 = f_sweeping ? _8222 : _8216;
    assign _619 = _8223;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            f_image_valid <= _2753;
        else
            f_image_valid <= _619;
    end
    assign _621 = host_start;
    assign _2857 = _621 & f_image_valid;
    assign _2874 = _2857 & _2873;
    assign _2877 = _2874 & _2876;
    assign _2882 = _2877 | _2881;
    assign vdd = 1'b1;
    assign _623 = clear;
    assign _625 = clock;
    assign _8224 = ~ _1036;
    assign _8225 = _630 & _8224;
    assign _626 = _8225;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _1036 <= _2753;
        else
            _1036 <= _626;
    end
    assign f_slot = _630 & _1036;
    assign _2853 = ~ f_slot;
    assign _2883 = _2853 & _2882;
    assign f_start_ok = _2883 | _2888;
    assign _8258 = f_start_ok ? _1865 : _8256;
    assign _627 = _8258;
    always @(posedge _625 or posedge _623) begin
        if (_623)
            _8261 <= _1865;
        else
            if (f_slot)
                _8261 <= _627;
    end
    assign _628 = _8261;
    assign _630 = host_dual;
    assign _3477 = { _630,
                     _630 };
    assign _3478 = { _3477,
                     _3477 };
    assign _3479 = { _3478,
                     _3478 };
    assign _632 = host_own;
    assign _3480 = _632 & _3479;
    assign _3481 = _3480 & _628;
    assign f_pout = _3481 | _3483;
    assign _3485 = f_pout[7:7];
    assign _634 = host_pin_src;
    assign _3476 = _634[23:21];
    always @* begin
        case (_3476)
        0:
            _3492 = _3485;
        1:
            _3492 = f_lane0_out;
        2:
            _3492 = _3486;
        3:
            _3492 = _3487;
        4:
            _3492 = _3489;
        5:
            _3492 = f_lane1_out;
        6:
            _3492 = _3490;
        default:
            _3492 = _3491;
        endcase
    end
    assign _636 = host_pin_src_hi;
    assign _3475 = _636[7:7];
    assign _3502 = _3475 ? _3501 : _3492;
    assign _3587 = { _3502,
                     _3514,
                     _3526,
                     _3538,
                     _3550,
                     _3562,
                     _3574,
                     _3586 };
    assign _8263 = _3587 & _8262;
    assign tr_gap = f_tr_gap;
    assign pins_out = _8263;
    assign pins_oe = _5117;
    assign st_running = _5084;
    assign st_in_entry = _5080;
    assign st_cur_loc = _5077;
    assign st_accepting = _5076;
    assign st_taken = _3647;
    assign st_taken_edge = _3683;
    assign st_viol = _3670;
    assign st_viol_kind = _3680;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _3306;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5063;
    assign st_rx_empty = _4849;
    assign st_vlog_data = _4847;
    assign st_vlog_empty = _4080;
    assign st_cov_rdata = _4256;
    assign st_irq = _4086;
    assign st_halted_viol = _79;
    assign st_rx_overflow = _4026;
    assign st_vlog_overflow = _3986;
    assign st_cov_overrun = _3978;
    assign st_host_err = _3962;
    assign st_host_err_cause = _3967;
    assign st_lane_active = _3892;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3887;
    assign st_tx_underrun = _3864;
    assign st_digest = _3674;
    assign st_trip = trip_r;
    assign st_drops = _3474;
    assign st_lane_status = _3289;
    assign st_pkt_busy = _329;
    assign st_pkt_rdata = _3112;
    assign st_pkt_cnt = _3106;
    assign st_cnt = _3105;
    assign st_crc = _3101;
    assign st_spec_locs = _2861;
    assign st_trace_ptr = _3098;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3090;
    assign st_tbl_late = _3053;
    assign st_tbl_drops = _3034;
    assign st_busy = _2852;
    assign st_running_b = _2844;
    assign st_halted_viol_b = _2839;
    assign st_accepting_b = _2838;
    assign st_in_entry_b = _2814;
    assign st_cur_loc_b = _2807;
    assign st_own_err = _2754;
    assign st_own_err_what = _2759;

endmodule
