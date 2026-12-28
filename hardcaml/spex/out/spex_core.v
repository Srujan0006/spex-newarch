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
    host_main_locs,
    host_crc_expect,
    host_crc_expect_we,
    host_stress_mode_b,
    host_stress_mode,
    host_role_b,
    host_role,
    host_match_b,
    host_crc_cfg,
    host_match_mask,
    host_match_addr,
    host_match8,
    host_par_run,
    host_rx_pop,
    host_pre_entry,
    host_keep_chg,
    host_start_loc_b,
    host_start_loc,
    host_recover_loc_b,
    host_recover_loc,
    host_cnt_b,
    host_cnt_a,
    host_cnt_updown,
    host_lane0_stuff_len,
    host_tx_push,
    host_lane1_stuff_len,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_poly,
    host_lane1_ck_en,
    host_lane1_lsb_first,
    ram_rec_rdata,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
    host_tbl_size,
    host_tbl_base,
    host_tbl_ro,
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
    host_main_b_we,
    host_base_b_we,
    host_main_locs_we,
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
    host_lane0_dir,
    host_pkt0_en,
    host_rec_we,
    host_tbl_en,
    host_owners,
    host_rx_inv,
    host_rx_group,
    host_rx_map,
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
    st_main_locs,
    st_base_b,
    st_main_b,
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
    input [6:0] host_main_locs;
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [1:0] host_stress_mode_b;
    input [1:0] host_stress_mode;
    input [1:0] host_role_b;
    input [1:0] host_role;
    input [7:0] host_match_b;
    input [2:0] host_crc_cfg;
    input [7:0] host_match_mask;
    input [7:0] host_match_addr;
    input host_match8;
    input host_par_run;
    input host_rx_pop;
    input host_pre_entry;
    input host_keep_chg;
    input [5:0] host_start_loc_b;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc_b;
    input [5:0] host_recover_loc;
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
    input [2:0] host_lane0_stuff_len;
    input host_tx_push;
    input [2:0] host_lane1_stuff_len;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [31:0] host_lane1_poly;
    input host_lane1_ck_en;
    input host_lane1_lsb_first;
    input [127:0] ram_rec_rdata;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input [3:0] host_tbl_size;
    input [7:0] host_tbl_base;
    input host_tbl_ro;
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
    input [7:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input host_main_b_we;
    input host_base_b_we;
    input host_main_locs_we;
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
    input host_lane0_dir;
    input host_pkt0_en;
    input host_rec_we;
    input host_tbl_en;
    input [5:0] host_owners;
    input host_rx_inv;
    input [4:0] host_rx_group;
    input [39:0] host_rx_map;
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
    output [7:0] st_spec_locs;
    output [6:0] st_main_locs;
    output [6:0] st_base_b;
    output [6:0] st_main_b;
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

    wire [23:0] _735;
    wire [23:0] _738;
    wire [23:0] _739;
    wire [23:0] _1;
    reg [23:0] _736;
    wire [31:0] _2231;
    wire [11:0] _2225;
    wire _2222;
    wire _2223;
    wire [11:0] _2224;
    wire _2226;
    wire [11:0] _2227;
    wire [11:0] _2228;
    wire [11:0] _2214;
    wire [11:0] _1983;
    wire [11:0] _1980;
    wire [12:0] _1977;
    wire [8:0] _1974;
    wire [12:0] _1975;
    wire [12:0] _1976;
    wire [3:0] _1970;
    wire [3:0] _1942;
    wire [3:0] _1943;
    wire [3:0] _2;
    reg [3:0] _1971;
    wire [12:0] _1972;
    wire [12:0] _1955;
    wire [12:0] _1953;
    wire [12:0] _1952;
    wire [15:0] _1944;
    wire _1951;
    wire [12:0] _1954;
    wire [12:0] _1956;
    wire [12:0] _3;
    reg [12:0] _1967;
    wire _1973;
    wire [12:0] _1978;
    wire [12:0] _1964;
    wire _1979;
    wire [11:0] _1982;
    wire _1962;
    wire _1959;
    wire [15:0] _1957;
    wire _1958;
    wire _1960;
    wire _4;
    reg _1963;
    wire [11:0] _1984;
    wire [11:0] _5;
    reg [11:0] _2215;
    wire [11:0] _1987;
    wire [15:0] _1985;
    wire _1986;
    wire [11:0] _1989;
    wire [11:0] _6;
    reg [11:0] _2212;
    wire _2216;
    wire _2217;
    wire [11:0] _2218;
    wire [11:0] _2209;
    wire _2219;
    wire [11:0] _2220;
    wire [7:0] _2207;
    wire _2208;
    wire [11:0] _2221;
    wire [7:0] _2205;
    wire [7:0] _2204;
    wire [1:0] _2199;
    wire [1:0] _2198;
    wire _7;
    reg f_s2_two;
    wire [1:0] _2200;
    wire [6:0] _2194;
    wire [8:0] _2201;
    wire [7:0] _2192;
    wire [8:0] _2193;
    wire [8:0] _2202;
    wire _2203;
    wire [7:0] _2206;
    wire [31:0] _2229;
    wire [31:0] _9;
    wire [31:0] _2230;
    wire [31:0] _2232;
    wire _2247;
    wire _2248;
    wire _2252;
    wire _2245;
    wire _2240;
    wire _2238;
    wire _2236;
    wire _2234;
    wire _2233;
    wire _2235;
    wire _2237;
    wire _2239;
    wire _2241;
    wire f_host_cov_we;
    wire _2250;
    wire _2249;
    wire _2251;
    wire _2253;
    wire [7:0] _13;
    reg [7:0] _2264;
    wire [7:0] _14;
    reg [7:0] f_s2_addr;
    wire [7:0] _16;
    wire [7:0] _2257;
    wire [7:0] _2261;
    wire [7:0] _2265;
    wire _2478;
    wire _2477;
    wire _2476;
    wire _2475;
    wire _2474;
    wire _2473;
    wire _2472;
    wire _2470;
    wire _2471;
    wire _2468;
    wire _2469;
    wire _2466;
    wire _2467;
    wire _2464;
    wire _2465;
    wire _2461;
    wire _2462;
    wire _2463;
    wire _2458;
    wire _2459;
    wire _2460;
    wire _2454;
    wire _2455;
    wire _2456;
    wire _2457;
    wire _2450;
    wire _2451;
    wire _2452;
    wire _2453;
    wire _2446;
    wire _2445;
    wire _2447;
    wire _2444;
    wire _2448;
    wire [3:0] _2441;
    wire [3:0] _2440;
    wire [3:0] _2442;
    wire _2443;
    wire _2449;
    wire [15:0] _2479;
    wire [7:0] _20;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2805;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _3125;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _3166;
    wire [7:0] _25;
    reg [7:0] f_tb_w;
    wire [7:0] _27;
    wire [7:0] _3179;
    wire [7:0] _28;
    reg [7:0] _3178;
    wire [7:0] _3180;
    wire [7:0] _3181;
    wire [7:0] _3182;
    wire [7:0] _3183;
    wire [15:0] _3184;
    wire [31:0] _3185;
    wire [63:0] _3186;
    wire [127:0] _3187;
    wire _3205;
    wire _3203;
    wire _3189;
    wire _3188;
    wire _3190;
    wire _3191;
    wire _3204;
    wire _3213;
    wire _3207;
    wire _3211;
    wire _3212;
    wire _3214;
    wire _3206;
    wire _3215;
    wire _3226;
    wire _3224;
    wire [6:0] _3225;
    wire [7:0] _3227;
    wire [7:0] _3222;
    wire [11:0] _33;
    wire [7:0] _3217;
    wire [7:0] _3216;
    wire [7:0] _3218;
    wire [7:0] _3223;
    wire [7:0] _3228;
    wire [2:0] _3835;
    wire [3:0] _3836;
    wire [2:0] _3833;
    wire [3:0] _3834;
    wire [3:0] _3837;
    wire [2:0] _3830;
    wire [3:0] _3831;
    wire [2:0] _3828;
    wire [3:0] _3829;
    wire [3:0] _3832;
    wire [3:0] _3838;
    wire [2:0] _3824;
    wire [3:0] _3825;
    wire [2:0] _3822;
    wire [3:0] _3823;
    wire [3:0] _3826;
    wire _3818;
    wire [3:0] _3820;
    wire _3815;
    wire [3:0] _3817;
    wire [3:0] _3821;
    wire [3:0] _3827;
    wire [3:0] _3839;
    wire _3811;
    wire [3:0] _3813;
    wire _3808;
    wire [3:0] _3810;
    wire [3:0] _3814;
    wire [3:0] _3840;
    wire [3:0] _3841;
    wire [3:0] _3843;
    wire [3:0] _35;
    reg [3:0] _3807;
    wire _3844;
    wire _3803;
    wire _3791;
    wire _3790;
    wire _3792;
    wire _3793;
    wire _3794;
    wire _3786;
    wire _3785;
    wire _3787;
    wire _3788;
    wire _3789;
    wire _3795;
    wire _3796;
    wire _3782;
    wire _3783;
    wire _3784;
    wire _3797;
    wire _3776;
    wire _3775;
    wire _3777;
    wire _3778;
    wire _3779;
    wire _3780;
    wire _3771;
    wire _3772;
    wire _3773;
    wire _3774;
    wire _3781;
    wire _3798;
    wire _3743;
    wire _3742;
    wire _3744;
    wire _3745;
    wire _3746;
    wire _3738;
    wire _3737;
    wire _3739;
    wire _3740;
    wire _3741;
    wire _3747;
    wire _3748;
    wire _3734;
    wire _3735;
    wire _3736;
    wire _3749;
    wire _3728;
    wire _3727;
    wire _3729;
    wire _3730;
    wire _3731;
    wire _3732;
    wire _3723;
    wire _3724;
    wire _3725;
    wire _3726;
    wire _3733;
    wire _3750;
    wire _3702;
    wire [1:0] _3608;
    wire _3609;
    wire _3607;
    wire _3610;
    wire _3611;
    wire _3612;
    wire _3680;
    wire _3701;
    wire _3703;
    wire _3589;
    wire _3590;
    wire _3591;
    wire _3592;
    wire _3593;
    wire [2:0] _3586;
    wire _3587;
    wire _3588;
    wire _3594;
    wire _3579;
    wire _3580;
    wire _3581;
    wire _3582;
    wire _3583;
    wire [2:0] _3576;
    wire _3577;
    wire _3578;
    wire _3584;
    wire _3570;
    wire _3571;
    wire _3572;
    wire _3573;
    wire _3574;
    wire _3568;
    wire _3569;
    wire _3575;
    wire _3585;
    wire _3595;
    wire _3704;
    wire _3751;
    wire _3557;
    wire _3558;
    wire _3559;
    wire _3560;
    wire _3561;
    wire _3555;
    wire _3556;
    wire _3562;
    wire _3547;
    wire _3548;
    wire _3549;
    wire _3550;
    wire _3551;
    wire _3545;
    wire _3546;
    wire _3552;
    wire _3538;
    wire _3539;
    wire _3540;
    wire _3541;
    wire _3542;
    wire _3536;
    wire _3537;
    wire _3543;
    wire _3553;
    wire _3563;
    wire _3529;
    wire _3530;
    wire _3531;
    wire _3532;
    wire _3533;
    wire _3523;
    wire _3524;
    wire _3525;
    wire _3526;
    wire _3527;
    wire _3521;
    wire _3522;
    wire _3528;
    wire _3534;
    wire _3564;
    wire _3517;
    wire _3518;
    wire _3514;
    wire _3515;
    wire _3519;
    wire _3565;
    wire _3495;
    wire _3493;
    wire _3476;
    wire _3494;
    wire _3496;
    wire [7:0] _3458;
    wire [7:0] _3448;
    wire [7:0] _3459;
    wire _3461;
    wire _3462;
    wire _3236;
    wire _3463;
    wire _3497;
    wire _3566;
    wire _3752;
    wire _3799;
    wire _3804;
    wire _3845;
    wire _3847;
    wire _37;
    reg _3802;
    wire [5:0] _3854;
    wire [1:0] _3848;
    wire [3:0] _3849;
    wire [5:0] _3850;
    wire [5:0] _3855;
    wire [1:0] _3859;
    wire _3861;
    wire [1:0] _3856;
    wire _3858;
    wire _3862;
    wire _3863;
    wire [127:0] _3883;
    wire [127:0] _3879;
    wire [127:0] _3875;
    wire [127:0] _3871;
    wire [511:0] _3884;
    wire _3885;
    wire [1:0] _3864;
    wire _3866;
    wire _3867;
    wire _3886;
    wire _3887;
    wire [1:0] _3889;
    wire [1:0] _3888;
    wire _3890;
    wire _3891;
    wire _3892;
    wire _3893;
    wire [3:0] _3904;
    wire [3:0] _3905;
    wire [3:0] _3900;
    wire _3901;
    wire _3902;
    wire _3903;
    wire [3:0] _3906;
    wire [3:0] _3908;
    wire [3:0] _45;
    reg [3:0] _3899;
    wire _3895;
    wire f_tb_lost;
    wire _3915;
    wire _3696;
    wire _3697;
    wire _3693;
    wire [2:0] _3689;
    wire _3691;
    wire _3694;
    wire _3698;
    wire _3686;
    wire _3687;
    wire [2:0] _3682;
    wire _3684;
    wire _3688;
    wire _3699;
    wire _3681;
    wire _3700;
    wire f_cmp_tbl;
    wire _3909;
    wire _3911;
    wire _3916;
    wire _3917;
    wire _3922;
    wire _3924;
    wire _47;
    reg _3920;
    wire _3929;
    wire _3930;
    wire _3932;
    wire _49;
    reg _3927;
    wire [7:0] _3939;
    wire [23:0] _3940;
    wire [7:0] _3967;
    wire [7:0] _60;
    reg [7:0] _3946;
    wire [2:0] _4043;
    wire [2:0] _4013;
    wire [2:0] _4014;
    wire [2:0] _4044;
    wire [2:0] _4046;
    wire [2:0] _4048;
    wire [2:0] _63;
    reg [2:0] _4010;
    wire [7:0] _4122;
    wire [2:0] _4115;
    wire [2:0] _4085;
    wire [2:0] _4086;
    wire [2:0] _4116;
    wire [2:0] _4118;
    wire [2:0] _4120;
    wire [2:0] _64;
    reg [2:0] _4082;
    wire [7:0] _4121;
    wire [15:0] _4123;
    wire [7:0] _4163;
    wire [7:0] _4164;
    wire _4160;
    wire _4161;
    wire _4152;
    wire _4149;
    wire _4150;
    wire _4146;
    wire _4143;
    wire _4144;
    wire _4145;
    wire _4147;
    wire _4151;
    wire _4153;
    wire _4142;
    wire _4154;
    wire _4155;
    wire _4162;
    wire [7:0] _4165;
    wire [7:0] _4167;
    wire [7:0] _66;
    reg [7:0] _4158;
    wire [7:0] _4215;
    wire _4211;
    wire _4212;
    wire _4203;
    wire _4200;
    wire _4201;
    wire _4197;
    wire _4194;
    wire _4195;
    wire _4196;
    wire _4198;
    wire _4202;
    wire _4204;
    wire _4141;
    wire _4192;
    wire _4193;
    wire _4205;
    wire _4206;
    wire _4213;
    wire [7:0] _4216;
    wire [7:0] _4218;
    wire [7:0] _67;
    reg [7:0] _4209;
    wire [7:0] _4245;
    wire _4241;
    wire _4242;
    wire _4235;
    wire _4236;
    wire _4243;
    wire [7:0] _4246;
    wire [7:0] _4248;
    wire [7:0] _68;
    reg [7:0] _4239;
    wire [7:0] _4260;
    wire _4256;
    wire _4257;
    wire _4258;
    wire [7:0] _4261;
    wire [7:0] _4263;
    wire [7:0] _69;
    reg [7:0] _4254;
    wire [7:0] _4286;
    wire _4282;
    wire _4283;
    wire _4277;
    wire _4284;
    wire [7:0] _4287;
    wire _71;
    wire [7:0] _4289;
    wire [7:0] _72;
    reg [7:0] _4280;
    wire [39:0] _4290;
    wire _4451;
    wire _4452;
    wire _4449;
    wire _4453;
    reg [7:0] _4443;
    wire [7:0] _4434;
    wire [7:0] _4435;
    wire [7:0] _4436;
    reg [7:0] _4439;
    wire [7:0] _4421;
    wire [7:0] _74;
    wire [7:0] _4422;
    reg [7:0] _4425;
    wire [7:0] _4440;
    wire [7:0] _4444;
    wire _4446;
    wire _4447;
    wire _4418;
    wire _4419;
    wire _4415;
    wire _4416;
    wire _4420;
    wire _4411;
    wire [4:0] _4409;
    wire _4410;
    wire _4412;
    wire _4408;
    wire _4413;
    wire [3:0] f_trip_now;
    wire [3:0] _4455;
    wire [3:0] _4457;
    wire [3:0] _75;
    reg [3:0] trip_r;
    wire [31:0] _4497;
    wire [31:0] _4675;
    wire _4673;
    wire [31:0] _4676;
    wire _4665;
    wire [31:0] _4668;
    wire _4657;
    wire [31:0] _4660;
    wire _4649;
    wire [31:0] _4652;
    wire _4641;
    wire [31:0] _4644;
    wire _4633;
    wire [31:0] _4636;
    wire _4625;
    wire [31:0] _4628;
    wire _4617;
    wire [31:0] _4620;
    wire _4609;
    wire [31:0] _4612;
    wire _4601;
    wire [31:0] _4604;
    wire _4593;
    wire [31:0] _4596;
    wire _4585;
    wire [31:0] _4588;
    wire _4577;
    wire [31:0] _4580;
    wire _4569;
    wire [31:0] _4572;
    wire _4561;
    wire [31:0] _4564;
    wire _4553;
    wire [31:0] _4556;
    wire _4545;
    wire [31:0] _4548;
    wire _4537;
    wire [31:0] _4540;
    wire _4529;
    wire [31:0] _4532;
    wire _4521;
    wire [31:0] _4524;
    wire [7:0] _4513;
    wire [5:0] _4512;
    wire [1:0] _4510;
    wire [1:0] _4511;
    wire [19:0] _4514;
    wire [31:0] _4516;
    wire [31:0] _4517;
    wire [30:0] _4518;
    wire [31:0] _4520;
    wire [31:0] _4525;
    wire [30:0] _4526;
    wire [31:0] _4528;
    wire [31:0] _4533;
    wire [30:0] _4534;
    wire [31:0] _4536;
    wire [31:0] _4541;
    wire [30:0] _4542;
    wire [31:0] _4544;
    wire [31:0] _4549;
    wire [30:0] _4550;
    wire [31:0] _4552;
    wire [31:0] _4557;
    wire [30:0] _4558;
    wire [31:0] _4560;
    wire [31:0] _4565;
    wire [30:0] _4566;
    wire [31:0] _4568;
    wire [31:0] _4573;
    wire [30:0] _4574;
    wire [31:0] _4576;
    wire [31:0] _4581;
    wire [30:0] _4582;
    wire [31:0] _4584;
    wire [31:0] _4589;
    wire [30:0] _4590;
    wire [31:0] _4592;
    wire [31:0] _4597;
    wire [30:0] _4598;
    wire [31:0] _4600;
    wire [31:0] _4605;
    wire [30:0] _4606;
    wire [31:0] _4608;
    wire [31:0] _4613;
    wire [30:0] _4614;
    wire [31:0] _4616;
    wire [31:0] _4621;
    wire [30:0] _4622;
    wire [31:0] _4624;
    wire [31:0] _4629;
    wire [30:0] _4630;
    wire [31:0] _4632;
    wire [31:0] _4637;
    wire [30:0] _4638;
    wire [31:0] _4640;
    wire [31:0] _4645;
    wire [30:0] _4646;
    wire [31:0] _4648;
    wire [31:0] _4653;
    wire [30:0] _4654;
    wire [31:0] _4656;
    wire [31:0] _4661;
    wire [30:0] _4662;
    wire [31:0] _4664;
    wire [31:0] _4669;
    wire [30:0] _4670;
    wire [31:0] _4672;
    wire [31:0] _4677;
    wire _4495;
    wire [31:0] _4678;
    reg _4460;
    wire _4461;
    wire [31:0] _4680;
    wire [31:0] _77;
    reg [31:0] _4498;
    wire _3758;
    wire _3770;
    wire _3710;
    wire _3722;
    wire _4686;
    wire _4685;
    wire _4687;
    wire _4692;
    wire _4694;
    wire _79;
    reg _4690;
    wire _4710;
    wire _4715;
    wire _4717;
    wire _81;
    reg _4713;
    wire [1:0] _4718;
    wire [2:0] _4786;
    wire [2:0] _4788;
    wire [2:0] _86;
    reg [2:0] _4785;
    wire _4781;
    wire [2:0] _4771;
    wire [2:0] _4768;
    wire [2:0] _4772;
    wire [2:0] _4764;
    wire [2:0] _4765;
    wire [2:0] _4773;
    wire _4756;
    wire _4752;
    wire _4753;
    wire _4754;
    wire _4755;
    wire _4757;
    wire _4758;
    wire _4745;
    wire _4746;
    wire _4744;
    wire _4747;
    wire _4748;
    wire _4749;
    wire _4741;
    wire _4742;
    wire [1:0] _89;
    wire _4739;
    wire _4740;
    wire _4743;
    wire _4750;
    wire _90;
    reg f_tw_v;
    wire _4735;
    wire _4736;
    wire _91;
    reg f_s2_v;
    wire _4731;
    wire _4732;
    wire _4730;
    wire _4733;
    wire _4728;
    wire _93;
    wire _95;
    wire _4727;
    wire _4729;
    wire _4734;
    wire _4737;
    wire _4725;
    wire _97;
    wire _99;
    wire _4719;
    wire _4720;
    wire _4721;
    wire _4722;
    wire _4723;
    wire _4724;
    wire _4726;
    wire _4738;
    wire _4751;
    wire _4759;
    wire [2:0] _4774;
    wire _4776;
    wire _4777;
    wire _4782;
    wire _4790;
    wire _101;
    wire _4792;
    wire _102;
    reg _4780;
    wire _4839;
    wire _4275;
    wire [7:0] _4794;
    wire [7:0] _4795;
    wire [7:0] _4797;
    wire [7:0] _104;
    reg [7:0] _2256;
    wire _4804;
    wire _4806;
    wire _106;
    wire _731;
    wire _732;
    wire [23:0] _724;
    wire [23:0] _4800;
    wire [23:0] _4799;
    wire [23:0] _4801;
    wire [23:0] _4802;
    wire [23:0] _107;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _725;
    wire _720;
    wire _726;
    wire _727;
    wire _733;
    wire _4807;
    wire _4809;
    wire _108;
    reg tr_full;
    wire [7:0] _110;
    wire [7:0] _714;
    wire [7:0] _715;
    wire _717;
    wire _718;
    wire _4811;
    wire _4813;
    wire _111;
    reg f_tr_first;
    wire _703;
    wire _698;
    wire _699;
    wire _704;
    wire _719;
    wire _4274;
    wire _4276;
    wire _4272;
    wire _4266;
    wire [25:0] _1940;
    wire _1935;
    wire [1:0] _1936;
    wire [3:0] _1937;
    reg [3:0] _1932;
    wire [3:0] _1938;
    wire _4820;
    wire [12:0] _4816;
    wire _1947;
    wire [1:0] _1948;
    reg [1:0] _1946;
    wire [1:0] _1949;
    reg [15:0] _1950;
    wire _4815;
    wire [12:0] _4818;
    wire [25:0] _4821;
    wire [25:0] _4822;
    wire [25:0] _112;
    reg [25:0] f_wt_d;
    wire [7:0] _4823;
    wire [7:0] _4824;
    wire [7:0] _113;
    reg [7:0] f_s1_addr;
    wire _2178;
    wire _2179;
    wire [6:0] _2175;
    wire [6:0] _2176;
    wire [6:0] _2167;
    wire [6:0] _2162;
    wire [6:0] _2168;
    wire _2160;
    wire _2159;
    wire _2161;
    wire [6:0] _2177;
    wire [7:0] f_cov_addr;
    wire _2184;
    wire _4829;
    wire _4825;
    wire _4826;
    wire _746;
    wire _747;
    wire _4269;
    wire _4270;
    wire _115;
    wire _4268;
    wire _4271;
    wire _4827;
    wire _116;
    reg f_wt_v;
    wire _4828;
    wire _4830;
    wire _117;
    reg f_s1_v;
    wire _2158;
    wire _2185;
    wire _4264;
    wire _4831;
    wire _118;
    reg f_tr_on;
    wire _2156;
    wire _2154;
    wire _2155;
    wire f_cov_fire;
    wire _4265;
    wire _4267;
    wire f_cov_drop;
    wire _4832;
    wire _4837;
    wire _4840;
    wire _119;
    reg _4835;
    wire _4847;
    wire _4251;
    wire _4845;
    wire _4848;
    wire _121;
    reg _4843;
    wire _4866;
    wire _4849;
    wire f_pkt_drop1;
    wire _123;
    wire _4851;
    wire f_pkt_drop0;
    wire _124;
    wire _4858;
    wire _4856;
    wire _4233;
    wire _4226;
    wire _4234;
    wire _4190;
    wire _4186;
    wire _4191;
    wire _4853;
    wire _125;
    wire _4854;
    wire _4855;
    wire _4857;
    wire _4859;
    wire _4864;
    wire _4867;
    wire _126;
    reg _4862;
    wire _4878;
    wire _4868;
    wire _4869;
    wire _4874;
    wire _130;
    wire _4876;
    wire _4879;
    wire _131;
    reg _4872;
    wire _4918;
    wire _4901;
    wire _4889;
    wire _4891;
    wire _4887;
    wire _4893;
    wire _4894;
    wire _4895;
    reg _4882;
    wire _132;
    wire _4883;
    wire _133;
    wire _4885;
    wire _4896;
    wire _4898;
    wire _134;
    reg _4902;
    wire _135;
    wire _4915;
    wire [4:0] _137;
    wire _4909;
    wire _4910;
    wire _139;
    wire _4911;
    wire [4:0] _4905;
    wire [4:0] _4903;
    wire [4:0] _141;
    wire _4904;
    wire [4:0] _4906;
    wire _4907;
    wire _4908;
    wire _4912;
    wire _4916;
    wire _4917;
    wire _4919;
    wire _4920;
    wire [31:0] _144;
    wire _4921;
    wire _4922;
    wire [31:0] _4924;
    wire _5644;
    wire _5645;
    wire [47:0] _5642;
    reg [47:0] _5646;
    wire _5638;
    wire _5639;
    reg [47:0] _5640;
    wire _5632;
    wire _5633;
    reg [47:0] _5634;
    wire [1:0] _4931;
    wire [1:0] _4932;
    wire [1:0] _147;
    reg [1:0] _4929;
    wire _5626;
    wire _5627;
    wire [30:0] _5600;
    wire [4:0] _5596;
    wire [26:0] _4940;
    wire [26:0] _4942;
    wire [26:0] _4943;
    wire [4:0] _4937;
    wire [4:0] _4936;
    wire _4938;
    wire [26:0] _4944;
    wire [26:0] _148;
    reg [26:0] ts_hi_m1_n;
    wire [26:0] ts_hi_m1;
    wire [26:0] _5593;
    wire [4:0] _5590;
    reg [3:0] _4979;
    wire [3:0] _4971;
    wire [3:0] _4972;
    wire [3:0] _4967;
    wire [3:0] _4968;
    wire [3:0] _4969;
    wire [3:0] _4962;
    wire _4958;
    wire _4959;
    wire _4956;
    wire _4960;
    wire [3:0] _4963;
    wire _4953;
    wire _4954;
    wire _4951;
    wire _4950;
    wire _4952;
    wire _4955;
    wire [3:0] _4965;
    wire _4949;
    wire [3:0] _4966;
    wire _4947;
    wire [3:0] _4970;
    wire _4946;
    wire [3:0] _4973;
    wire [3:0] _149;
    reg [3:0] x_o46;
    wire [3:0] _4980;
    wire [3:0] x_v46;
    wire _5581;
    wire [3:0] _5583;
    reg [3:0] _5013;
    wire [3:0] _5005;
    wire [3:0] _5006;
    wire [3:0] _5001;
    wire [3:0] _5002;
    wire [3:0] _5003;
    wire [3:0] _4996;
    wire _4992;
    wire _4993;
    wire _4990;
    wire _4994;
    wire [3:0] _4997;
    wire _4987;
    wire _4988;
    wire _4985;
    wire _4984;
    wire _4986;
    wire _4989;
    wire [3:0] _4999;
    wire _4983;
    wire [3:0] _5000;
    wire _4982;
    wire [3:0] _5004;
    wire _4981;
    wire [3:0] _5007;
    wire [3:0] _151;
    reg [3:0] x_o45;
    wire [3:0] _5014;
    wire [3:0] x_v45;
    wire _5578;
    wire [3:0] _5580;
    wire [3:0] _5584;
    reg [3:0] _5047;
    wire [3:0] _5039;
    wire [3:0] _5040;
    wire [3:0] _5035;
    wire [3:0] _5036;
    wire [3:0] _5037;
    wire [3:0] _5030;
    wire _5026;
    wire _5027;
    wire _5024;
    wire _5028;
    wire [3:0] _5031;
    wire _5021;
    wire _5022;
    wire _5019;
    wire _5018;
    wire _5020;
    wire _5023;
    wire [3:0] _5033;
    wire _5017;
    wire [3:0] _5034;
    wire _5016;
    wire [3:0] _5038;
    wire _5015;
    wire [3:0] _5041;
    wire [3:0] _153;
    reg [3:0] x_o44;
    wire [3:0] _5048;
    wire [3:0] x_v44;
    wire _5574;
    wire [3:0] _5576;
    reg [3:0] _5081;
    wire [3:0] _5073;
    wire [3:0] _5074;
    wire [3:0] _5069;
    wire [3:0] _5070;
    wire [3:0] _5071;
    wire [3:0] _5064;
    wire _5060;
    wire _5061;
    wire _5058;
    wire _5062;
    wire [3:0] _5065;
    wire _5055;
    wire _5056;
    wire _5053;
    wire _5052;
    wire _5054;
    wire _5057;
    wire [3:0] _5067;
    wire _5051;
    wire [3:0] _5068;
    wire _5050;
    wire [3:0] _5072;
    wire _5049;
    wire [3:0] _5075;
    wire [3:0] _155;
    reg [3:0] x_o43;
    wire [3:0] _5082;
    wire [3:0] x_v43;
    wire _5571;
    wire [3:0] _5573;
    wire [3:0] _5577;
    wire [3:0] _5585;
    reg [3:0] _5115;
    wire [3:0] _5107;
    wire [3:0] _5108;
    wire [3:0] _5103;
    wire [3:0] _5104;
    wire [3:0] _5105;
    wire [3:0] _5098;
    wire _5094;
    wire _5095;
    wire _5092;
    wire _5096;
    wire [3:0] _5099;
    wire _5089;
    wire _5090;
    wire _5087;
    wire _5086;
    wire _5088;
    wire _5091;
    wire [3:0] _5101;
    wire _5085;
    wire [3:0] _5102;
    wire _5084;
    wire [3:0] _5106;
    wire _5083;
    wire [3:0] _5109;
    wire [3:0] _157;
    reg [3:0] x_o42;
    wire [3:0] _5116;
    wire [3:0] x_v42;
    wire _5566;
    wire [3:0] _5568;
    reg [3:0] _5149;
    wire [3:0] _5141;
    wire [3:0] _5142;
    wire [3:0] _5137;
    wire [3:0] _5138;
    wire [3:0] _5139;
    wire [3:0] _5132;
    wire _5128;
    wire _5129;
    wire _5126;
    wire _5130;
    wire [3:0] _5133;
    wire _5123;
    wire _5124;
    wire _5121;
    wire _5120;
    wire _5122;
    wire _5125;
    wire [3:0] _5135;
    wire _5119;
    wire [3:0] _5136;
    wire _5118;
    wire [3:0] _5140;
    wire _5117;
    wire [3:0] _5143;
    wire [3:0] _159;
    reg [3:0] x_o41;
    wire [3:0] _5150;
    wire [3:0] x_v41;
    wire _5563;
    wire [3:0] _5565;
    wire [3:0] _5569;
    reg [3:0] _5183;
    wire [3:0] _5175;
    wire [3:0] _5176;
    wire [3:0] _5171;
    wire [3:0] _5172;
    wire [3:0] _5173;
    wire [3:0] _5166;
    wire _5162;
    wire _5163;
    wire _5160;
    wire _5164;
    wire [3:0] _5167;
    wire _5157;
    wire _5158;
    wire _5155;
    wire _5154;
    wire _5156;
    wire _5159;
    wire [3:0] _5169;
    wire _5153;
    wire [3:0] _5170;
    wire _5152;
    wire [3:0] _5174;
    wire _5151;
    wire [3:0] _5177;
    wire [3:0] _161;
    reg [3:0] x_o40;
    wire [3:0] _5184;
    wire [3:0] x_v40;
    wire _5559;
    wire [3:0] _5561;
    reg [3:0] _5217;
    wire [3:0] _5209;
    wire [3:0] _5210;
    wire [3:0] _5205;
    wire [3:0] _5206;
    wire [3:0] _5207;
    wire [3:0] _5200;
    wire _5196;
    wire _5197;
    wire _5194;
    wire _5198;
    wire [3:0] _5201;
    wire _5191;
    wire _5192;
    wire _5189;
    wire _5188;
    wire _5190;
    wire _5193;
    wire [3:0] _5203;
    wire _5187;
    wire [3:0] _5204;
    wire _5186;
    wire [3:0] _5208;
    wire _5185;
    wire [3:0] _5211;
    wire [3:0] _163;
    reg [3:0] x_o39;
    wire [3:0] _5218;
    wire [3:0] x_v39;
    wire _5556;
    wire [3:0] _5558;
    wire [3:0] _5562;
    wire [3:0] _5570;
    wire [3:0] _5586;
    wire _5551;
    wire _5550;
    wire _5552;
    wire _5548;
    wire _5547;
    wire _5549;
    wire _5553;
    wire _5544;
    wire _5543;
    wire _5545;
    wire _5541;
    wire _5540;
    wire _5542;
    wire _5546;
    wire _5554;
    wire [3:0] _5587;
    reg [3:0] _5250;
    wire [3:0] _5242;
    wire [3:0] _5243;
    wire [3:0] _5238;
    wire [3:0] _5239;
    wire [3:0] _5240;
    wire [3:0] _5232;
    wire _5228;
    wire _5229;
    wire _5226;
    wire _5230;
    wire [3:0] _5233;
    wire _5223;
    wire _5224;
    wire _5222;
    wire _5225;
    wire [3:0] _5235;
    wire _5221;
    wire [3:0] _5236;
    wire _5220;
    wire [3:0] _5241;
    wire _5219;
    wire [3:0] _5244;
    wire [3:0] _165;
    reg [3:0] x_o29;
    wire [3:0] _5251;
    wire [3:0] f_age0;
    wire [3:0] x_v29;
    wire _5529;
    wire _5528;
    wire _5530;
    wire [3:0] _5532;
    reg [3:0] _5283;
    wire [3:0] _5275;
    wire [3:0] _5276;
    wire [3:0] _5271;
    wire [3:0] _5272;
    wire [3:0] _5273;
    wire [3:0] _5265;
    wire _5261;
    wire _5262;
    wire _5259;
    wire _5263;
    wire [3:0] _5266;
    wire _5256;
    wire _5257;
    wire _5255;
    wire _5258;
    wire [3:0] _5268;
    wire _5254;
    wire [3:0] _5269;
    wire _5253;
    wire [3:0] _5274;
    wire _5252;
    wire [3:0] _5277;
    wire [3:0] _167;
    reg [3:0] x_o28;
    wire [3:0] _5284;
    wire [3:0] f_age1;
    wire [3:0] x_v28;
    wire _5524;
    wire _5523;
    wire _5525;
    wire [3:0] _5527;
    wire _5533;
    wire [3:0] _5534;
    reg [3:0] _5316;
    wire [3:0] _5308;
    wire [3:0] _5309;
    wire [3:0] _5304;
    wire [3:0] _5305;
    wire [3:0] _5306;
    wire [3:0] _5298;
    wire _5294;
    wire _5295;
    wire _5292;
    wire _5296;
    wire [3:0] _5299;
    wire _5289;
    wire _5290;
    wire _5288;
    wire _5291;
    wire [3:0] _5301;
    wire _5287;
    wire [3:0] _5302;
    wire _5286;
    wire [3:0] _5307;
    wire _5285;
    wire [3:0] _5310;
    wire [3:0] _169;
    reg [3:0] x_o27;
    wire [3:0] _5317;
    wire [3:0] f_age2;
    wire [3:0] x_v27;
    wire _5517;
    wire _5516;
    wire _5518;
    wire [3:0] _5520;
    reg [3:0] _5349;
    wire [3:0] _5341;
    wire [3:0] _5342;
    wire [3:0] _5337;
    wire [3:0] _5338;
    wire [3:0] _5339;
    wire [3:0] _5331;
    wire _5327;
    wire _5328;
    wire _5325;
    wire _5329;
    wire [3:0] _5332;
    wire _5322;
    wire _5323;
    wire _5321;
    wire _5324;
    wire [3:0] _5334;
    wire _5320;
    wire [3:0] _5335;
    wire _5319;
    wire [3:0] _5340;
    wire _5318;
    wire [3:0] _5343;
    wire [3:0] _171;
    reg [3:0] x_o26;
    wire [3:0] _5350;
    wire [3:0] f_age3;
    wire [3:0] x_v26;
    wire _5512;
    wire _5511;
    wire _5513;
    wire [3:0] _5515;
    wire _5521;
    wire [3:0] _5522;
    wire _5535;
    wire [3:0] _5536;
    reg [3:0] _5382;
    wire [3:0] _5374;
    wire [3:0] _5375;
    wire [3:0] _5370;
    wire [3:0] _5371;
    wire [3:0] _5372;
    wire [3:0] _5364;
    wire _5360;
    wire _5361;
    wire _5358;
    wire _5362;
    wire [3:0] _5365;
    wire _5355;
    wire _5356;
    wire _5354;
    wire _5357;
    wire [3:0] _5367;
    wire _5353;
    wire [3:0] _5368;
    wire _5352;
    wire [3:0] _5373;
    wire _5351;
    wire [3:0] _5376;
    wire [3:0] _173;
    reg [3:0] x_o25;
    wire [3:0] _5383;
    wire [3:0] f_age4;
    wire [3:0] x_v25;
    wire _5503;
    wire _5502;
    wire _5504;
    wire [3:0] _5506;
    reg [3:0] _5415;
    wire [3:0] _5407;
    wire [3:0] _5408;
    wire [3:0] _5403;
    wire [3:0] _5404;
    wire [3:0] _5405;
    wire [3:0] _5397;
    wire _5393;
    wire _5394;
    wire _5391;
    wire _5395;
    wire [3:0] _5398;
    wire _5388;
    wire _5389;
    wire _5387;
    wire _5390;
    wire [3:0] _5400;
    wire _5386;
    wire [3:0] _5401;
    wire _5385;
    wire [3:0] _5406;
    wire _5384;
    wire [3:0] _5409;
    wire [3:0] _175;
    reg [3:0] x_o24;
    wire [3:0] _5416;
    wire [3:0] f_age5;
    wire [3:0] x_v24;
    wire _5498;
    wire _5497;
    wire _5499;
    wire [3:0] _5501;
    wire _5507;
    wire [3:0] _5508;
    reg [3:0] _5448;
    wire [3:0] _5440;
    wire [3:0] _5441;
    wire [3:0] _5436;
    wire [3:0] _5437;
    wire [3:0] _5438;
    wire [3:0] _5430;
    wire _5426;
    wire _5427;
    wire _5424;
    wire _5428;
    wire [3:0] _5431;
    wire _5421;
    wire _5422;
    wire _5420;
    wire _5423;
    wire [3:0] _5433;
    wire _5419;
    wire [3:0] _5434;
    wire _5418;
    wire [3:0] _5439;
    wire _5417;
    wire [3:0] _5442;
    wire [3:0] _177;
    reg [3:0] x_o23;
    wire [3:0] _5449;
    wire [3:0] f_age6;
    wire [3:0] x_v23;
    wire _5491;
    wire _5490;
    wire _5492;
    wire [3:0] _5494;
    reg [3:0] _5481;
    wire [3:0] _5473;
    wire [3:0] _5474;
    wire [3:0] _5469;
    wire [3:0] _5470;
    wire [3:0] _5471;
    wire [3:0] _5463;
    wire _5459;
    wire _5460;
    wire _5457;
    wire _5461;
    wire [3:0] _5464;
    wire _5454;
    wire _5455;
    wire _5453;
    wire _5456;
    wire [3:0] _5466;
    wire _5452;
    wire [3:0] _5467;
    wire _5451;
    wire [3:0] _5472;
    wire _5450;
    wire [3:0] _5475;
    wire [3:0] _179;
    reg [3:0] x_o22;
    wire [3:0] _5482;
    wire [3:0] f_age7;
    wire [3:0] x_v22;
    wire _5486;
    wire _5485;
    wire _5487;
    wire [3:0] _5489;
    wire _5495;
    wire [3:0] _5496;
    wire _5509;
    wire [3:0] _5510;
    wire _5537;
    wire [3:0] _5538;
    wire [3:0] _5539;
    wire [3:0] _5588;
    wire [4:0] _5589;
    wire [4:0] _5591;
    wire [4:0] _5483;
    wire _5592;
    wire [26:0] _5595;
    wire [31:0] _5597;
    wire _5598;
    wire _5599;
    wire [47:0] _5601;
    reg [47:0] _5604;
    wire [47:0] _181;
    reg [47:0] _5628;
    wire [1:0] _5621;
    wire [2:0] _5611;
    wire [2:0] _5609;
    wire [2:0] _5612;
    wire _4250;
    wire _4925;
    wire _4926;
    wire _5607;
    wire [2:0] _5613;
    reg [2:0] _5616;
    wire [2:0] _182;
    wire _4914;
    wire _5605;
    wire _184;
    wire _5606;
    wire [1:0] _5622;
    wire [1:0] _185;
    reg [1:0] _5619;
    reg [47:0] _5647;
    wire _5764;
    wire _5765;
    reg [7:0] _5766;
    wire [3:0] _5757;
    wire _5758;
    wire _5759;
    reg [7:0] _5760;
    wire [3:0] _5751;
    wire _5752;
    wire _5753;
    reg [7:0] _5754;
    wire [3:0] _5745;
    wire _5746;
    wire _5747;
    reg [7:0] _5748;
    wire [3:0] _5739;
    wire _5740;
    wire _5741;
    reg [7:0] _5742;
    wire [3:0] _5733;
    wire _5734;
    wire _5735;
    reg [7:0] _5736;
    wire [3:0] _5727;
    wire _5728;
    wire _5729;
    reg [7:0] _5730;
    wire [3:0] _5721;
    wire _5722;
    wire _5723;
    reg [7:0] _5724;
    wire [3:0] _5715;
    wire _5716;
    wire _5717;
    reg [7:0] _5718;
    wire [3:0] _5709;
    wire _5710;
    wire _5711;
    reg [7:0] _5712;
    wire [3:0] _5703;
    wire _5704;
    wire _5705;
    reg [7:0] _5706;
    wire [3:0] _5697;
    wire _5698;
    wire _5699;
    reg [7:0] _5700;
    wire [3:0] _5691;
    wire _5692;
    wire _5693;
    reg [7:0] _5694;
    wire [3:0] _5685;
    wire _5686;
    wire _5687;
    reg [7:0] _5688;
    wire _5680;
    wire _5681;
    reg [7:0] _5682;
    wire [3:0] _5660;
    wire [3:0] _5661;
    wire [3:0] _5655;
    wire [3:0] _5656;
    wire [3:0] _5662;
    reg [3:0] _5665;
    wire [3:0] _188;
    wire _5674;
    wire _5675;
    reg [7:0] _5676;
    wire [3:0] _5669;
    wire [3:0] _5670;
    wire [3:0] _189;
    reg [3:0] _5659;
    reg [7:0] _5767;
    wire [31:0] _5768;
    wire [31:0] _5769;
    wire [31:0] _193;
    reg [31:0] ts_reg;
    wire [1:0] _4499;
    wire [1:0] _4501;
    reg [1:0] _4504;
    reg _4494;
    wire _5854;
    wire f_cmp_no;
    wire [1:0] _4505;
    wire [1:0] _4506;
    reg [1:0] _4509;
    wire _4462;
    reg _4465;
    wire [127:0] _5861;
    wire [127:0] _5860;
    wire [127:0] _5859;
    wire [127:0] _5858;
    wire [511:0] _5862;
    wire _5863;
    wire [1:0] _5855;
    wire _5857;
    wire _5864;
    wire [5:0] _5865;
    wire [1:0] _5869;
    wire _5871;
    wire [1:0] _5866;
    wire _5868;
    wire _5872;
    wire [1:0] _5873;
    wire _5875;
    wire _5876;
    wire [7:0] _6147;
    wire [7:0] _6148;
    wire [7:0] _4431;
    wire [7:0] _4432;
    wire _6131;
    wire [1:0] _6127;
    wire _6129;
    wire _6132;
    wire _6125;
    wire [1:0] _6121;
    wire _6123;
    wire _6126;
    wire _6119;
    wire [1:0] _6115;
    wire _6117;
    wire _6120;
    wire _6113;
    wire [1:0] _6109;
    wire _6111;
    wire _6114;
    wire _6107;
    wire [1:0] _6103;
    wire _6105;
    wire _6108;
    wire _6101;
    wire [1:0] _6097;
    wire _6099;
    wire _6102;
    wire _6095;
    wire [1:0] _6091;
    wire _6093;
    wire _6096;
    wire _6089;
    wire [1:0] _6085;
    wire _6087;
    wire _6090;
    wire [7:0] _6133;
    wire _6081;
    wire [1:0] _6077;
    wire _6079;
    wire _6082;
    wire _6075;
    wire [1:0] _6071;
    wire _6073;
    wire _6076;
    wire _6069;
    wire [1:0] _6065;
    wire _6067;
    wire _6070;
    wire _6063;
    wire [1:0] _6059;
    wire _6061;
    wire _6064;
    wire _6057;
    wire [1:0] _6053;
    wire _6055;
    wire _6058;
    wire _6051;
    wire [1:0] _6047;
    wire _6049;
    wire _6052;
    wire _6045;
    wire [1:0] _6041;
    wire _6043;
    wire _6046;
    wire _6039;
    wire [1:0] _6035;
    wire _6037;
    wire _6040;
    wire [7:0] _6083;
    wire _6032;
    wire [1:0] _6028;
    wire _6030;
    wire _6033;
    wire _6026;
    wire [1:0] _6022;
    wire _6024;
    wire _6027;
    wire _6020;
    wire [1:0] _6016;
    wire _6018;
    wire _6021;
    wire _6014;
    wire [1:0] _6010;
    wire _6012;
    wire _6015;
    wire _6008;
    wire [1:0] _6004;
    wire _6006;
    wire _6009;
    wire _6002;
    wire [1:0] _5998;
    wire _6000;
    wire _6003;
    wire _5996;
    wire [1:0] _5992;
    wire _5994;
    wire _5997;
    wire _5990;
    wire [1:0] _5986;
    wire _5988;
    wire _5991;
    wire [7:0] _6034;
    wire _5983;
    wire [1:0] _5979;
    wire _5981;
    wire _5984;
    wire _5977;
    wire [1:0] _5973;
    wire _5975;
    wire _5978;
    wire _5971;
    wire [1:0] _5967;
    wire _5969;
    wire _5972;
    wire _5965;
    wire [1:0] _5961;
    wire _5963;
    wire _5966;
    wire _5959;
    wire [1:0] _5955;
    wire _5957;
    wire _5960;
    wire _5953;
    wire [1:0] _5949;
    wire _5951;
    wire _5954;
    wire _5947;
    wire [1:0] _5943;
    wire _5945;
    wire _5948;
    wire _5941;
    wire [1:0] _5937;
    wire _5939;
    wire _5942;
    wire [7:0] _5985;
    wire _5934;
    wire [1:0] _5930;
    wire _5932;
    wire _5935;
    wire _5928;
    wire [1:0] _5924;
    wire _5926;
    wire _5929;
    wire _5922;
    wire [1:0] _5918;
    wire _5920;
    wire _5923;
    wire _5916;
    wire [1:0] _5912;
    wire _5914;
    wire _5917;
    wire _5910;
    wire [1:0] _5906;
    wire _5908;
    wire _5911;
    wire _5904;
    wire [1:0] _5900;
    wire _5902;
    wire _5905;
    wire _5898;
    wire [1:0] _5894;
    wire _5896;
    wire _5899;
    wire _5892;
    wire [1:0] _5888;
    wire _5890;
    wire _5893;
    wire [7:0] _5936;
    reg [7:0] _6084;
    wire [7:0] _6134;
    wire [7:0] _6135;
    wire [7:0] _5886;
    wire [7:0] _5887;
    wire [7:0] _6136;
    wire [7:0] _6138;
    wire _5879;
    reg [7:0] _5880;
    wire [7:0] _204;
    wire [7:0] _5881;
    wire [7:0] _205;
    wire [7:0] _6139;
    wire [7:0] _6141;
    wire [7:0] _6143;
    wire [7:0] _206;
    reg [7:0] _6146;
    wire [7:0] _207;
    wire [1:0] _4426;
    wire [3:0] _4427;
    wire [7:0] _4428;
    wire [7:0] _4429;
    wire [7:0] _4430;
    wire [7:0] f_poe;
    wire [7:0] _6149;
    wire [7:0] _210;
    wire [7:0] _9341;
    reg _4401;
    wire _4399;
    wire _4398;
    wire _4396;
    wire _4397;
    wire _4395;
    wire _4394;
    wire _4393;
    wire [2:0] _4392;
    reg _4400;
    wire _4391;
    wire _4402;
    reg _4389;
    wire _4387;
    wire _4386;
    wire _4384;
    wire _4385;
    wire _4383;
    wire _4382;
    wire _4381;
    wire [2:0] _4380;
    reg _4388;
    wire _4379;
    wire _4390;
    reg _4377;
    wire _4375;
    wire _4374;
    wire _4372;
    wire _4373;
    wire _4371;
    wire _4370;
    wire _4369;
    wire [2:0] _4368;
    reg _4376;
    wire _4367;
    wire _4378;
    reg _4365;
    wire _4363;
    wire _4362;
    wire _4360;
    wire _4361;
    wire _4359;
    wire _4358;
    wire _4357;
    wire [2:0] _4356;
    reg _4364;
    wire _4355;
    wire _4366;
    reg _4353;
    wire _4351;
    wire _4350;
    wire _4348;
    wire _4349;
    wire _4347;
    wire _4346;
    wire _4345;
    wire [2:0] _4344;
    reg _4352;
    wire _4343;
    wire _4354;
    reg _4341;
    wire _4339;
    wire _4338;
    wire _4336;
    wire _4337;
    wire _4335;
    wire _4334;
    wire _4333;
    wire [2:0] _4332;
    reg _4340;
    wire _4331;
    wire _4342;
    reg _4329;
    wire _4327;
    wire _4326;
    wire _4324;
    wire _4325;
    wire _4323;
    wire _4322;
    wire _4321;
    wire [2:0] _4320;
    reg _4328;
    wire _4319;
    wire _4330;
    wire _6168;
    wire _212;
    wire _6166;
    wire _6167;
    wire _6169;
    wire _6171;
    wire _213;
    reg _4315;
    wire _215;
    wire f_lane1_ck;
    wire _6190;
    wire _217;
    wire _6188;
    wire _6189;
    wire _6191;
    wire _6193;
    wire _218;
    reg _4311;
    wire _220;
    wire f_lane0_ck;
    reg _4317;
    wire _4307;
    wire _4306;
    wire _4304;
    wire _4305;
    wire _4303;
    wire _4302;
    wire [7:0] _4298;
    wire [7:0] _4299;
    wire [3:0] _9329;
    wire [7:0] _9331;
    wire [5:0] _9325;
    wire [7:0] _9327;
    wire [6:0] _9321;
    wire [7:0] _9323;
    wire _9320;
    wire [7:0] _9324;
    wire _9319;
    wire [7:0] _9328;
    wire _9318;
    wire [7:0] _9332;
    wire [7:0] _9333;
    wire [3:0] _3443;
    wire [7:0] _3445;
    wire [5:0] _3439;
    wire [7:0] _3441;
    wire [6:0] _3435;
    wire [7:0] _3437;
    wire [7:0] _3432;
    wire [7:0] _3431;
    reg [7:0] _3434;
    wire _3424;
    wire [7:0] _3438;
    wire _3423;
    wire [7:0] _3442;
    wire _3422;
    wire [7:0] _3446;
    wire _3409;
    wire f_a_tx_en;
    wire [7:0] _3447;
    wire [7:0] _6137;
    wire [7:0] _9316;
    wire [1:0] _9309;
    wire _9311;
    wire [1:0] _9306;
    wire _9308;
    wire [1:0] _9303;
    wire _9305;
    wire [1:0] _9300;
    wire _9302;
    wire [1:0] _9297;
    wire _9299;
    wire [1:0] _9294;
    wire _9296;
    wire [1:0] _9291;
    wire _9293;
    wire [1:0] _9288;
    wire _9290;
    wire [7:0] _9312;
    wire [1:0] _9283;
    wire _9285;
    wire [1:0] _9280;
    wire _9282;
    wire [1:0] _9277;
    wire _9279;
    wire [1:0] _9274;
    wire _9276;
    wire [1:0] _9271;
    wire _9273;
    wire [1:0] _9268;
    wire _9270;
    wire [1:0] _9265;
    wire _9267;
    wire [1:0] _9262;
    wire _9264;
    wire [7:0] _9286;
    wire [1:0] _9258;
    wire _9260;
    wire [1:0] _9255;
    wire _9257;
    wire [1:0] _9252;
    wire _9254;
    wire [1:0] _9249;
    wire _9251;
    wire [1:0] _9246;
    wire _9248;
    wire [1:0] _9243;
    wire _9245;
    wire [1:0] _9240;
    wire _9242;
    wire [1:0] _9237;
    wire _9239;
    wire [7:0] _9261;
    wire [1:0] _9233;
    wire _9235;
    wire [1:0] _9230;
    wire _9232;
    wire [1:0] _9227;
    wire _9229;
    wire [1:0] _9224;
    wire _9226;
    wire [1:0] _9221;
    wire _9223;
    wire [1:0] _9218;
    wire _9220;
    wire [1:0] _9215;
    wire _9217;
    wire [1:0] _9212;
    wire _9214;
    wire [7:0] _9236;
    wire [1:0] _9208;
    wire _9210;
    wire [1:0] _9205;
    wire _9207;
    wire [1:0] _9202;
    wire _9204;
    wire [1:0] _9199;
    wire _9201;
    wire [1:0] _9196;
    wire _9198;
    wire [1:0] _9193;
    wire _9195;
    wire [1:0] _9190;
    wire _9192;
    wire [1:0] _9187;
    wire _9189;
    wire [7:0] _9211;
    reg [7:0] _9287;
    wire [7:0] _9313;
    wire [7:0] _9314;
    wire [1:0] _3452;
    wire [3:0] _3453;
    wire [7:0] _3454;
    wire [7:0] _3455;
    wire [1:0] _3449;
    wire [3:0] _3450;
    wire [7:0] _3451;
    wire [7:0] _3456;
    wire [7:0] _3457;
    wire [1:0] _3403;
    wire _3405;
    wire _3406;
    wire [1:0] _3399;
    wire _3401;
    wire _3402;
    wire [1:0] _3395;
    wire _3397;
    wire _3398;
    wire [1:0] _3391;
    wire _3393;
    wire _3394;
    wire [1:0] _3387;
    wire _3389;
    wire _3390;
    wire [1:0] _3383;
    wire _3385;
    wire _3386;
    wire [1:0] _3379;
    wire _3381;
    wire _3382;
    wire [15:0] _3374;
    wire [1:0] _3375;
    wire _3377;
    wire _3378;
    wire [7:0] _3407;
    wire [1:0] _3368;
    wire _3370;
    wire _3371;
    wire [1:0] _3364;
    wire _3366;
    wire _3367;
    wire [1:0] _3360;
    wire _3362;
    wire _3363;
    wire [1:0] _3356;
    wire _3358;
    wire _3359;
    wire [1:0] _3352;
    wire _3354;
    wire _3355;
    wire [1:0] _3348;
    wire _3350;
    wire _3351;
    wire [1:0] _3344;
    wire _3346;
    wire _3347;
    wire [15:0] _3339;
    wire [1:0] _3340;
    wire _3342;
    wire _3343;
    wire [7:0] _3372;
    wire [1:0] _3334;
    wire _3336;
    wire _3337;
    wire [1:0] _3330;
    wire _3332;
    wire _3333;
    wire [1:0] _3326;
    wire _3328;
    wire _3329;
    wire [1:0] _3322;
    wire _3324;
    wire _3325;
    wire [1:0] _3318;
    wire _3320;
    wire _3321;
    wire [1:0] _3314;
    wire _3316;
    wire _3317;
    wire [1:0] _3310;
    wire _3312;
    wire _3313;
    wire [15:0] _3305;
    wire [1:0] _3306;
    wire _3308;
    wire _3309;
    wire [7:0] _3338;
    wire [1:0] _3300;
    wire _3302;
    wire _3303;
    wire [1:0] _3296;
    wire _3298;
    wire _3299;
    wire [1:0] _3292;
    wire _3294;
    wire _3295;
    wire [1:0] _3288;
    wire _3290;
    wire _3291;
    wire [1:0] _3284;
    wire _3286;
    wire _3287;
    wire [1:0] _3280;
    wire _3282;
    wire _3283;
    wire [1:0] _3276;
    wire _3278;
    wire _3279;
    wire [15:0] _3271;
    wire [1:0] _3272;
    wire _3274;
    wire _3275;
    wire [7:0] _3304;
    wire [1:0] _3266;
    wire _3268;
    wire _3269;
    wire [1:0] _3262;
    wire _3264;
    wire _3265;
    wire [1:0] _3258;
    wire _3260;
    wire _3261;
    wire [1:0] _3254;
    wire _3256;
    wire _3257;
    wire [1:0] _3250;
    wire _3252;
    wire _3253;
    wire [1:0] _3246;
    wire _3248;
    wire _3249;
    wire [1:0] _3242;
    wire _3244;
    wire _3245;
    wire [15:0] _3237;
    wire [1:0] _3238;
    wire _3240;
    wire _3241;
    wire [7:0] _3270;
    reg [7:0] _3373;
    wire [7:0] _3408;
    wire [7:0] f_a_mask;
    wire [7:0] _9185;
    wire [7:0] _9186;
    wire [7:0] _9315;
    wire [7:0] _9317;
    wire [7:0] _9334;
    wire _6196;
    reg [7:0] _6197;
    wire [7:0] _221;
    wire [7:0] _6198;
    wire [7:0] _222;
    wire _3234;
    wire f_drive;
    wire _5884;
    wire [7:0] _9335;
    wire _3654;
    reg _3657;
    wire _3658;
    wire _3648;
    reg _3651;
    wire _224;
    wire _226;
    wire _3645;
    wire _3646;
    wire [7:0] _3637;
    wire [7:0] _3636;
    wire [7:0] _3638;
    wire _3639;
    wire _3640;
    wire _6199;
    wire [6:0] _6200;
    wire [6:0] _227;
    reg [6:0] _2166;
    wire _3633;
    wire _3634;
    wire [6:0] _3630;
    wire _3631;
    wire [6:0] _2172;
    wire _6205;
    wire _6203;
    wire _6206;
    wire [6:0] _6208;
    wire _6201;
    wire [6:0] _6209;
    wire [6:0] _228;
    reg [6:0] _2174;
    wire [6:0] _3628;
    wire _3629;
    wire _3632;
    wire _3635;
    wire _3641;
    wire _3627;
    wire _3642;
    wire [7:0] _3623;
    wire _3624;
    wire _3625;
    wire [6:0] _3620;
    wire _3621;
    wire _6214;
    wire [6:0] _230;
    wire _6212;
    wire _6215;
    wire [6:0] _6217;
    wire _6210;
    wire [6:0] _6218;
    wire [6:0] _231;
    reg [6:0] _2171;
    wire [6:0] _3618;
    wire _3619;
    wire _3622;
    wire _3626;
    wire _3643;
    wire [31:0] _233;
    wire [31:0] _9176;
    wire [31:0] _6330;
    wire [30:0] _6328;
    wire [31:0] _6329;
    wire [31:0] _6331;
    wire [30:0] _6325;
    wire [31:0] _6326;
    wire [30:0] _6318;
    wire [31:0] _6319;
    wire [31:0] _6321;
    wire [30:0] _6315;
    wire [31:0] _6316;
    wire [30:0] _6308;
    wire [31:0] _6309;
    wire [31:0] _6311;
    wire [30:0] _6305;
    wire [31:0] _6306;
    wire [30:0] _6298;
    wire [31:0] _6299;
    wire [31:0] _6301;
    wire [30:0] _6295;
    wire [31:0] _6296;
    wire [30:0] _6288;
    wire [31:0] _6289;
    wire [31:0] _6291;
    wire [30:0] _6285;
    wire [31:0] _6286;
    wire [30:0] _6278;
    wire [31:0] _6279;
    wire [31:0] _6281;
    wire [30:0] _6275;
    wire [31:0] _6276;
    wire [30:0] _6268;
    wire [31:0] _6269;
    wire [31:0] _6271;
    wire [30:0] _6265;
    wire [31:0] _6266;
    wire [30:0] _6258;
    wire [31:0] _6259;
    wire [31:0] _6261;
    wire [30:0] _6255;
    wire [31:0] _6256;
    wire [7:0] _6249;
    wire [7:0] _6248;
    wire [7:0] _6247;
    wire [7:0] _6246;
    wire [7:0] _6245;
    wire [7:0] _6244;
    wire [7:0] _6243;
    wire [7:0] _6242;
    wire [7:0] _6241;
    wire [7:0] _6240;
    wire [7:0] _6239;
    wire [7:0] _6238;
    wire [7:0] _6237;
    wire [7:0] _6236;
    wire [7:0] _6235;
    wire [7:0] _6234;
    wire [3:0] _6231;
    wire [3:0] _6233;
    reg [7:0] _6250;
    wire [31:0] _6251;
    wire _6228;
    wire _6229;
    wire [31:0] _6333;
    wire [31:0] _6226;
    wire [31:0] _6334;
    wire [31:0] _234;
    reg [31:0] _6224;
    wire [31:0] _6252;
    wire _6253;
    wire [31:0] _6262;
    wire _6263;
    wire [31:0] _6272;
    wire _6273;
    wire [31:0] _6282;
    wire _6283;
    wire [31:0] _6292;
    wire _6293;
    wire [31:0] _6302;
    wire _6303;
    wire [31:0] _6312;
    wire _6313;
    wire [31:0] _6322;
    wire _6323;
    wire [31:0] _6332;
    wire [31:0] _9177;
    wire f_sw_match;
    wire _9179;
    wire _9181;
    wire _9170;
    wire _9171;
    wire _9173;
    wire _9175;
    wire [12:0] _6337;
    wire [12:0] _6338;
    wire [12:0] _6336;
    wire [12:0] _6339;
    wire [12:0] _235;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _9166;
    wire _237;
    wire _9160;
    wire _9161;
    wire _9162;
    wire _9163;
    wire _9168;
    wire _6220;
    wire _695;
    wire _690;
    wire _696;
    reg [1:0] _9156;
    wire [1:0] _9147;
    wire [1:0] _9148;
    wire [1:0] _9142;
    wire _9133;
    wire [1:0] _9135;
    wire _9132;
    wire [1:0] _9137;
    wire _9131;
    wire [1:0] _9139;
    wire [1:0] _9140;
    wire [1:0] _9143;
    wire [1:0] _9128;
    wire [1:0] _9129;
    wire _9126;
    wire [1:0] _9130;
    wire _9125;
    wire [1:0] _9144;
    wire _9124;
    wire [1:0] _9149;
    wire _9120;
    wire _9118;
    wire _9121;
    wire _9122;
    wire _2147;
    wire _2148;
    wire _2145;
    wire _2149;
    wire [7:0] _2140;
    wire [7:0] _2139;
    wire [7:0] _2141;
    wire _2143;
    wire _2150;
    wire _2138;
    wire _2151;
    wire [7:0] _2133;
    wire _2135;
    wire _2126;
    wire [15:0] _2121;
    wire _2122;
    wire _2123;
    wire _2120;
    wire _2124;
    wire _2127;
    wire _2119;
    wire _2128;
    wire _2116;
    wire _2112;
    wire _2113;
    wire _2110;
    wire _2114;
    wire _2117;
    wire _2108;
    wire [15:0] _2103;
    wire _2104;
    wire _2101;
    wire _2105;
    wire _2099;
    wire _2106;
    wire _2109;
    wire [1:0] _2098;
    reg _2129;
    wire _2096;
    wire _2094;
    wire _2097;
    wire _2130;
    wire _2087;
    wire _2086;
    wire _2088;
    wire _2089;
    wire _2090;
    wire [3:0] _2084;
    reg _2091;
    wire _2092;
    wire [15:0] _2076;
    wire [15:0] _2075;
    wire [15:0] _2077;
    wire [14:0] _2073;
    wire [14:0] _2072;
    wire _2074;
    wire [15:0] _2079;
    wire _2081;
    wire [16:0] _2066;
    reg [16:0] _2067;
    wire [15:0] _2056;
    wire [15:0] _2055;
    wire [15:0] _2057;
    wire [14:0] _2051;
    wire [14:0] _2050;
    wire _2048;
    wire _2049;
    wire [14:0] _2052;
    wire _2054;
    wire [15:0] _2059;
    wire [16:0] _2060;
    wire [16:0] _2061;
    reg [16:0] _2064;
    wire [16:0] _2068;
    wire _2069;
    wire _2070;
    wire [15:0] _2042;
    wire [14:0] _2040;
    wire [15:0] _2041;
    wire _2039;
    wire [15:0] _2043;
    wire _2045;
    reg [16:0] _2035;
    wire [16:0] _2028;
    wire [15:0] _2024;
    wire [14:0] _2021;
    wire [14:0] _2020;
    wire _2018;
    wire _2019;
    wire [14:0] _2022;
    wire [15:0] _2023;
    wire _2015;
    wire _2014;
    wire _2012;
    wire _2013;
    wire _2016;
    wire [15:0] _2025;
    wire [16:0] _2026;
    wire [16:0] _2029;
    reg [16:0] _2032;
    wire [16:0] _2036;
    wire [16:0] _2010;
    wire _2037;
    wire _2038;
    wire _2046;
    wire _2071;
    wire [1:0] _1945;
    reg [15:0] _2007;
    wire _2009;
    wire _2082;
    wire [7:0] _2001;
    wire _2003;
    wire _2004;
    wire _2000;
    wire _2005;
    wire [7:0] _1994;
    wire [7:0] _1992;
    wire [7:0] _1993;
    wire [7:0] _1995;
    wire _1997;
    wire _1998;
    wire _2006;
    wire _2083;
    wire _2093;
    wire _2131;
    wire _2132;
    wire _2136;
    wire _2137;
    wire f_fire3;
    wire _1442;
    wire _1443;
    wire _1440;
    wire _1444;
    wire [7:0] _1435;
    wire [7:0] _1434;
    wire [7:0] _1436;
    wire _1438;
    wire _1445;
    wire _1433;
    wire _1446;
    wire [7:0] _1376;
    wire _1378;
    wire _1367;
    wire _1363;
    wire _1364;
    wire _1361;
    wire _1365;
    wire _1368;
    wire _1360;
    wire _1369;
    wire _1349;
    wire _1345;
    wire _1346;
    wire _1343;
    wire _1347;
    wire _1350;
    wire _1341;
    wire [15:0] _1336;
    wire _1337;
    wire _1327;
    wire _1338;
    wire _1325;
    wire _1339;
    wire _1342;
    wire [1:0] _1324;
    reg _1370;
    wire _1322;
    wire _1320;
    wire _1323;
    wire _1371;
    wire _1155;
    wire _1154;
    wire _1156;
    wire _1157;
    wire _1158;
    wire [3:0] _1152;
    reg _1315;
    wire _1316;
    wire [15:0] _1144;
    wire [15:0] _1143;
    wire [15:0] _1145;
    wire [14:0] _1140;
    wire _1142;
    wire [15:0] _1147;
    wire _1149;
    reg [16:0] _1135;
    wire [15:0] _1124;
    wire [15:0] _1123;
    wire [15:0] _1125;
    wire [14:0] _1119;
    wire [14:0] _1118;
    wire _1116;
    wire _1117;
    wire [14:0] _1120;
    wire _1122;
    wire [15:0] _1127;
    wire [16:0] _1128;
    wire [16:0] _1129;
    reg [16:0] _1132;
    wire [16:0] _1136;
    wire _1137;
    wire _1138;
    wire [15:0] _1110;
    wire [14:0] _1108;
    wire [15:0] _1109;
    wire _1107;
    wire [15:0] _1111;
    wire _1113;
    reg [16:0] _1103;
    wire [16:0] _1096;
    wire [15:0] _814;
    wire [14:0] _811;
    wire [14:0] _810;
    wire _808;
    wire _809;
    wire [14:0] _812;
    wire [15:0] _813;
    wire _805;
    wire _800;
    wire _798;
    wire _799;
    wire _806;
    wire [15:0] _815;
    wire [16:0] _816;
    wire [16:0] _1097;
    reg [16:0] _1100;
    wire [16:0] _1104;
    wire [16:0] _788;
    wire _1105;
    wire _1106;
    wire _1114;
    wire _1139;
    wire [1:0] _783;
    reg [15:0] _784;
    wire _786;
    wire _1150;
    wire [7:0] _777;
    wire _779;
    wire _780;
    wire _765;
    wire _781;
    wire [7:0] _758;
    wire [7:0] _756;
    wire [7:0] _757;
    wire [7:0] _759;
    wire _761;
    wire [5:0] _753;
    wire [127:0] _9111;
    reg [127:0] _9112;
    wire [127:0] _9108;
    wire [127:0] _9105;
    wire [127:0] _9106;
    reg [2:0] _9094;
    wire _9082;
    wire [2:0] _9084;
    wire [2:0] _9080;
    wire [2:0] _9085;
    wire [2:0] _9076;
    wire _9071;
    wire [2:0] _9073;
    wire [2:0] _9069;
    wire [2:0] _9070;
    wire [7:0] _4485;
    wire _4487;
    wire _4488;
    wire _4483;
    wire _4481;
    wire _4482;
    wire _4484;
    wire f_unexp_now;
    reg _6354;
    wire _6343;
    wire _6344;
    wire _6346;
    wire _6347;
    wire _6342;
    wire _6340;
    wire _6348;
    wire _238;
    reg x_o17;
    wire _6355;
    wire x_v17;
    wire _4479;
    reg [15:0] _9057;
    wire [15:0] _9048;
    wire _9044;
    wire [14:0] _9043;
    wire [15:0] _9045;
    wire [15:0] _9040;
    wire [15:0] _9041;
    wire _9037;
    wire _9038;
    wire _9039;
    wire [15:0] _9042;
    wire _9034;
    wire _9035;
    wire [15:0] _9046;
    wire [2:0] _7211;
    wire [2:0] _7209;
    wire [2:0] _7208;
    wire [2:0] _7207;
    wire [2:0] _7206;
    wire _1868;
    wire _1869;
    wire _1866;
    wire _1870;
    wire [7:0] _1861;
    wire [7:0] _1860;
    wire [7:0] _1862;
    wire _1864;
    wire _1871;
    wire _1859;
    wire _1872;
    wire [7:0] _1854;
    wire _1856;
    wire _1847;
    wire _1843;
    wire _1844;
    wire _1841;
    wire _1845;
    wire _1848;
    wire _1840;
    wire _1849;
    wire _1837;
    wire _1833;
    wire _1834;
    wire _1831;
    wire _1835;
    wire _1838;
    wire _1829;
    wire [15:0] _1824;
    wire _1825;
    wire _1815;
    wire _1826;
    wire _1813;
    wire _1827;
    wire _1830;
    wire [1:0] _1812;
    reg _1850;
    wire _1810;
    wire _1808;
    wire _1811;
    wire _1851;
    wire _1801;
    wire _1800;
    wire _1802;
    wire _1803;
    wire _1804;
    wire [3:0] _1798;
    reg _1805;
    wire _1806;
    wire [15:0] _1790;
    wire [15:0] _1789;
    wire [15:0] _1791;
    wire [14:0] _1786;
    wire _1788;
    wire [15:0] _1793;
    wire _1795;
    reg [16:0] _1781;
    wire [15:0] _1770;
    wire [15:0] _1769;
    wire [15:0] _1771;
    wire [14:0] _1765;
    wire [14:0] _1764;
    wire _1762;
    wire _1763;
    wire [14:0] _1766;
    wire _1768;
    wire [15:0] _1773;
    wire [16:0] _1774;
    wire [16:0] _1775;
    reg [16:0] _1778;
    wire [16:0] _1782;
    wire _1783;
    wire _1784;
    wire [15:0] _1756;
    wire [14:0] _1754;
    wire [15:0] _1755;
    wire _1753;
    wire [15:0] _1757;
    wire _1759;
    reg [16:0] _1749;
    wire [16:0] _1742;
    wire [15:0] _1694;
    wire [14:0] _1691;
    wire [14:0] _1690;
    wire _1688;
    wire _1689;
    wire [14:0] _1692;
    wire [15:0] _1693;
    wire _1685;
    wire _1684;
    wire _1682;
    wire _1683;
    wire _1686;
    wire [15:0] _1695;
    wire [16:0] _1696;
    wire [16:0] _1743;
    reg [16:0] _1746;
    wire [16:0] _1750;
    wire [16:0] _1680;
    wire _1751;
    wire _1752;
    wire _1760;
    wire _1785;
    wire [1:0] _1676;
    reg [15:0] _1677;
    wire _1679;
    wire _1796;
    wire [7:0] _1670;
    wire _1672;
    wire _1673;
    wire _1669;
    wire _1674;
    wire [7:0] _1663;
    wire [7:0] _1661;
    wire [7:0] _1662;
    wire [7:0] _1664;
    wire _1666;
    wire _1667;
    wire _1675;
    wire _1797;
    wire _1807;
    wire _1852;
    wire _1853;
    wire _1857;
    wire _1858;
    wire f_fire2;
    wire [1:0] _1876;
    wire _1655;
    wire _1656;
    wire _1653;
    wire _1657;
    wire [7:0] _1648;
    wire [7:0] _1647;
    wire [7:0] _1649;
    wire _1651;
    wire _1658;
    wire _1646;
    wire _1659;
    wire _1430;
    wire _1427;
    wire _1413;
    wire _1410;
    wire _1411;
    wire _1412;
    wire f_valid3;
    wire [7:0] _1417;
    wire _1401;
    wire _1398;
    wire _1399;
    wire _1400;
    wire f_valid2;
    wire [7:0] _1405;
    wire [7:0] _1393;
    wire [7:0] _1384;
    wire [7:0] _1385;
    wire [7:0] _1394;
    wire [7:0] _1406;
    wire [7:0] f_relevant;
    wire [7:0] _1419;
    wire _1421;
    wire _1422;
    wire _1380;
    wire _1381;
    wire f_amb_now;
    wire _1424;
    wire _1428;
    wire _1431;
    wire [7:0] _1374;
    reg [7:0] _6379;
    wire [7:0] _6368;
    wire [7:0] _6363;
    wire [7:0] _6369;
    wire [7:0] _6359;
    wire [7:0] _6360;
    wire _6358;
    wire [7:0] _6361;
    wire _6357;
    wire [7:0] _6370;
    wire _6356;
    wire [7:0] _6371;
    wire [7:0] _6373;
    wire [7:0] _240;
    reg [7:0] x_o38;
    wire [7:0] _6380;
    wire [7:0] x_v38;
    wire [7:0] f_multi_eff;
    wire [7:0] _1641;
    wire _1643;
    wire _1634;
    wire _1630;
    wire _1631;
    wire _1628;
    wire _1632;
    wire _1635;
    wire [3:0] _1356;
    wire [3:0] _1355;
    wire [3:0] _1357;
    wire [15:0] _1351;
    wire _6385;
    wire _6384;
    wire _6386;
    wire _6383;
    wire _6387;
    wire _6382;
    wire _6388;
    wire [14:0] _6381;
    wire [15:0] _6389;
    wire [15:0] _242;
    reg [15:0] _1353;
    wire [3:0] _1354;
    wire [3:0] _1358;
    wire _1627;
    wire _1636;
    wire _1624;
    wire _1620;
    wire _1621;
    wire _1618;
    wire _1622;
    wire _1625;
    wire _1616;
    wire [15:0] _1611;
    wire _1612;
    wire _1602;
    wire _1613;
    wire _1600;
    wire _1614;
    wire _1617;
    wire [1:0] _244;
    wire [1:0] _246;
    wire [1:0] _1599;
    reg _1637;
    wire _1597;
    reg [1:0] _6392;
    wire [1:0] _247;
    wire _6397;
    wire [1:0] _249;
    wire [1:0] _251;
    wire [1:0] _6393;
    wire [1:0] _6394;
    wire [1:0] _252;
    reg [1:0] _6398;
    wire [1:0] _253;
    wire [1:0] _6399;
    wire [1:0] _254;
    wire _1319;
    wire _1595;
    wire _1598;
    wire _1638;
    wire [7:0] _256;
    wire [7:0] _1310;
    wire [7:0] _1311;
    wire _1313;
    wire _1305;
    wire _1306;
    wire _1307;
    wire _1308;
    wire _6403;
    wire _6401;
    wire _6404;
    wire _6406;
    wire _6408;
    wire _257;
    reg _1304;
    wire _1309;
    wire f_flag15;
    wire [7:0] _6827;
    wire _6828;
    wire [7:0] _6786;
    wire [7:0] _6787;
    wire [15:0] _6788;
    wire [15:0] _6782;
    wire [14:0] _6780;
    wire [15:0] _6781;
    wire [15:0] _6783;
    wire [14:0] _6777;
    wire [15:0] _6778;
    wire [14:0] _6770;
    wire [15:0] _6771;
    wire [15:0] _6773;
    wire [14:0] _6767;
    wire [15:0] _6768;
    wire [14:0] _6760;
    wire [15:0] _6761;
    wire [15:0] _6763;
    wire [14:0] _6757;
    wire [15:0] _6758;
    wire [14:0] _6750;
    wire [15:0] _6751;
    wire [15:0] _6753;
    wire [14:0] _6747;
    wire [15:0] _6748;
    wire [14:0] _6740;
    wire [15:0] _6741;
    wire [15:0] _6743;
    wire [14:0] _6737;
    wire [15:0] _6738;
    wire [14:0] _6730;
    wire [15:0] _6731;
    wire [15:0] _6733;
    wire [14:0] _6727;
    wire [15:0] _6728;
    wire [14:0] _6720;
    wire [15:0] _6721;
    wire [15:0] _6723;
    wire [14:0] _6717;
    wire [15:0] _6718;
    wire [14:0] _6710;
    wire [15:0] _6711;
    wire [15:0] _6713;
    wire [14:0] _6707;
    wire [15:0] _6708;
    wire [15:0] _6703;
    wire [15:0] _6704;
    wire _6705;
    wire [15:0] _6714;
    wire _6715;
    wire [15:0] _6724;
    wire _6725;
    wire [15:0] _6734;
    wire _6735;
    wire [15:0] _6744;
    wire _6745;
    wire [15:0] _6754;
    wire _6755;
    wire [15:0] _6764;
    wire _6765;
    wire [15:0] _6774;
    wire _6775;
    wire [15:0] _6784;
    wire [7:0] _6698;
    wire [6:0] _6695;
    wire [7:0] _6697;
    wire [7:0] _6699;
    wire [6:0] _6692;
    wire [7:0] _6694;
    wire [6:0] _6685;
    wire [7:0] _6687;
    wire [7:0] _6689;
    wire [6:0] _6682;
    wire [7:0] _6684;
    wire [6:0] _6675;
    wire [7:0] _6677;
    wire [7:0] _6679;
    wire [6:0] _6672;
    wire [7:0] _6674;
    wire [6:0] _6665;
    wire [7:0] _6667;
    wire [7:0] _6669;
    wire [6:0] _6662;
    wire [7:0] _6664;
    wire [6:0] _6655;
    wire [7:0] _6657;
    wire [7:0] _6659;
    wire [6:0] _6652;
    wire [7:0] _6654;
    wire [6:0] _6645;
    wire [7:0] _6647;
    wire [7:0] _6649;
    wire [6:0] _6642;
    wire [7:0] _6644;
    wire [6:0] _6635;
    wire [7:0] _6637;
    wire [7:0] _6639;
    wire [6:0] _6632;
    wire [7:0] _6634;
    wire [6:0] _6625;
    wire [7:0] _6627;
    wire [7:0] _6629;
    wire [6:0] _6622;
    wire [7:0] _6624;
    reg [7:0] _6618;
    wire _6436;
    wire [7:0] _6619;
    wire [7:0] _6435;
    wire [7:0] _6620;
    wire _6621;
    wire [7:0] _6630;
    wire _6631;
    wire [7:0] _6640;
    wire _6641;
    wire [7:0] _6650;
    wire _6651;
    wire [7:0] _6660;
    wire _6661;
    wire [7:0] _6670;
    wire _6671;
    wire [7:0] _6680;
    wire _6681;
    wire [7:0] _6690;
    wire _6691;
    wire [7:0] _6700;
    wire [15:0] _6701;
    wire _6429;
    wire [15:0] _6432;
    wire _6792;
    wire [15:0] _6794;
    wire [15:0] _6790;
    wire [15:0] _6795;
    wire [15:0] _258;
    reg [15:0] _3935;
    wire _6818;
    wire _6814;
    wire _6812;
    wire _6810;
    wire _6813;
    wire _6815;
    reg _6807;
    wire _6804;
    wire _6808;
    wire _6800;
    reg _6803;
    wire _6809;
    wire _6816;
    wire _6820;
    wire _6822;
    wire _259;
    reg _6427;
    wire [15:0] _6433;
    reg [15:0] _6789;
    wire _6826;
    wire _6824;
    wire _6829;
    wire _6419;
    wire _6420;
    reg _6423;
    wire _6415;
    reg _6418;
    wire _6414;
    wire _6424;
    wire _6830;
    wire [1:0] _6410;
    wire _6412;
    wire _1296;
    wire _1297;
    wire _1298;
    wire _1299;
    wire _6409;
    wire _6413;
    wire _6832;
    wire _260;
    reg _1295;
    wire _1300;
    wire _1288;
    wire _1289;
    wire _1290;
    wire _1291;
    wire _6846;
    wire _6847;
    wire _6848;
    wire _6849;
    wire _6851;
    wire _6853;
    wire _261;
    reg _1287;
    wire _1292;
    wire [2:0] _263;
    wire [1:0] _1281;
    wire _1283;
    wire _1284;
    wire _1301;
    reg [7:0] _6862;
    wire [7:0] _6854;
    wire [7:0] _6856;
    wire [7:0] _264;
    reg [7:0] x_o13;
    wire [7:0] _6863;
    wire [7:0] f_prev_rx;
    wire [7:0] x_v13;
    wire [7:0] _1275;
    wire [7:0] _1276;
    wire [7:0] _1277;
    wire _1279;
    wire _1270;
    wire _1271;
    wire _1272;
    wire _1273;
    wire [31:0] _6908;
    wire _6909;
    wire [15:0] _6903;
    wire [15:0] _6904;
    wire [15:0] _6905;
    wire _6907;
    wire _6910;
    wire _6878;
    wire _6879;
    wire _6881;
    wire _6882;
    wire _6883;
    wire _6884;
    wire _6886;
    wire _266;
    reg g_crc_bad;
    wire _6880;
    wire _6897;
    wire [5:0] _6895;
    wire _6896;
    wire _6898;
    wire _6899;
    wire _6900;
    wire _6901;
    wire _6902;
    wire _6890;
    wire _6888;
    wire _6887;
    wire _6889;
    wire _6891;
    wire _267;
    reg g_resid_chk;
    wire _6911;
    wire _6913;
    wire _6915;
    wire _268;
    reg _1269;
    wire _1274;
    wire f_flag13;
    wire _1262;
    wire _1263;
    wire _1264;
    wire _1265;
    wire _1266;
    wire _1252;
    wire _1253;
    wire _1254;
    wire _1255;
    wire _6919;
    wire _6917;
    wire _6920;
    wire _6922;
    wire _6924;
    wire _269;
    reg _1251;
    wire _1256;
    wire _1244;
    wire _1245;
    wire _1246;
    wire _1247;
    wire _6938;
    wire _6939;
    wire _6940;
    wire _6941;
    wire _6943;
    wire _6945;
    wire _270;
    reg _1243;
    wire _1248;
    wire _1236;
    wire _1237;
    wire _1238;
    wire _1239;
    wire _6991;
    wire [15:0] _6985;
    wire [15:0] _6986;
    wire [15:0] _6987;
    wire _6989;
    wire _6992;
    wire _6960;
    wire _6961;
    wire _6963;
    wire _6964;
    wire _6965;
    wire _6966;
    wire _6968;
    wire _271;
    reg g_crc_bad_0;
    wire _6962;
    wire _6979;
    wire _6978;
    wire _6980;
    wire _6981;
    wire _6982;
    wire _6983;
    wire _6984;
    wire _6972;
    wire _6970;
    wire _6969;
    wire _6971;
    wire _6973;
    wire _272;
    reg g_resid_chk_0;
    wire _6993;
    wire _6995;
    wire _6997;
    wire _273;
    reg _1235;
    wire _1240;
    wire _1228;
    wire _1229;
    wire _1230;
    wire _1231;
    wire _1232;
    wire [7:0] _275;
    wire [7:0] _1218;
    wire [7:0] _1219;
    wire [7:0] _277;
    wire [6:0] _1214;
    wire [7:0] _1215;
    wire _279;
    wire [7:0] _1216;
    wire [7:0] _1217;
    wire [7:0] _1220;
    wire f_match_a;
    wire _1210;
    wire _1208;
    wire _1206;
    wire _1204;
    wire _1202;
    wire _1200;
    wire _1198;
    reg [7:0] _7071;
    wire _7014;
    wire _7012;
    wire _7015;
    wire _7016;
    wire [7:0] _7063;
    wire [7:0] _7065;
    wire [7:0] _280;
    reg [7:0] x_o20;
    wire [7:0] _7072;
    wire [7:0] x_v20;
    wire _1197;
    wire _1199;
    wire _1201;
    wire _1203;
    wire _1205;
    wire _1207;
    wire _1209;
    wire _1211;
    reg _7080;
    wire _7006;
    wire _7004;
    wire _7003;
    wire _7005;
    wire _7007;
    wire _7000;
    wire _6999;
    wire _7001;
    wire _7008;
    wire _7009;
    wire _7010;
    wire _7074;
    wire _282;
    reg x_o19;
    wire _7081;
    wire x_v19;
    wire _1212;
    wire _1195;
    wire _1193;
    wire _1191;
    wire _1189;
    wire _1187;
    wire _1185;
    wire _1183;
    wire _1182;
    wire _1184;
    wire _1186;
    wire _1188;
    wire _1190;
    wire _1192;
    wire _1194;
    wire _1196;
    wire _285;
    wire f_flag6;
    wire [4:0] _7123;
    wire [4:0] _7121;
    wire [4:0] _7124;
    wire [4:0] _7117;
    wire [4:0] _7118;
    wire _7113;
    wire _7107;
    wire _7108;
    wire _7096;
    wire _7095;
    wire _7097;
    wire _7086;
    wire _7091;
    wire _7098;
    wire _7083;
    wire _7082;
    wire _7084;
    wire _7085;
    wire _7100;
    wire _286;
    reg _7094;
    wire _7109;
    wire _7106;
    wire _7110;
    wire _7103;
    wire _7104;
    wire _6798;
    wire _6796;
    wire _6797;
    wire _6799;
    wire _7087;
    reg _7090;
    wire _7101;
    wire _7102;
    wire _7105;
    wire _7111;
    wire _287;
    wire _7114;
    wire _7112;
    wire _7115;
    wire [4:0] _7126;
    reg [4:0] _7129;
    wire [4:0] f_rx_rc;
    wire _5649;
    wire _5666;
    wire _290;
    wire _5667;
    wire _5652;
    wire _5650;
    wire _7136;
    wire _7132;
    wire _7130;
    wire _7131;
    wire _7133;
    wire _7137;
    wire f_rx_push;
    wire _5651;
    wire _5653;
    wire _7119;
    wire [4:0] _7125;
    wire [4:0] _7138;
    reg [4:0] _7141;
    wire [4:0] f_rx_used;
    wire _1176;
    wire _1181;
    wire _1162;
    reg [7:0] _7183;
    wire [2:0] _7171;
    wire _7173;
    wire _7168;
    wire _7169;
    wire _7170;
    wire _7174;
    wire [7:0] _7175;
    wire [7:0] _7176;
    wire [6:0] _7162;
    wire [7:0] _7163;
    wire [3:0] _7158;
    wire [7:0] _7159;
    wire [5:0] _7155;
    wire [7:0] _7156;
    wire [6:0] _7152;
    wire [7:0] _7153;
    wire [1:0] _3428;
    wire _3426;
    wire [1:0] _3429;
    reg [7:0] _7161;
    wire [7:0] _7164;
    wire _7150;
    wire _7149;
    wire _7148;
    wire _7147;
    wire _7146;
    wire _7145;
    wire _7144;
    wire _7143;
    wire [7:0] _7151;
    wire _6609;
    wire _6610;
    wire [1:0] _6611;
    wire [3:0] _6612;
    wire [7:0] _6613;
    wire [7:0] _6614;
    wire [7:0] _6608;
    wire [7:0] _6615;
    reg [7:0] _7165;
    wire [7:0] _7166;
    wire _7142;
    wire [7:0] _7177;
    wire [7:0] _293;
    reg [7:0] x_o11;
    wire [7:0] _7184;
    wire [7:0] f_tx_sr;
    wire [7:0] x_v11;
    wire _1161;
    wire _1160;
    reg _7204;
    wire f_tx_head_mark;
    wire [8:0] _7195;
    wire _7196;
    wire _1173;
    wire _1174;
    wire _7192;
    wire _7191;
    wire _7193;
    wire _7197;
    wire _7188;
    wire _7186;
    wire _7189;
    wire _7190;
    wire _7198;
    wire _295;
    reg x_o18;
    wire _7205;
    wire f_tx_last;
    wire x_v18;
    wire _1588;
    wire _1587;
    wire _1589;
    wire _1590;
    wire _1591;
    wire [3:0] _1585;
    reg _1592;
    wire _1593;
    wire [15:0] _1577;
    wire [15:0] _1576;
    wire [15:0] _1578;
    wire [14:0] _1573;
    wire _1575;
    wire [15:0] _1580;
    wire _1582;
    reg [16:0] _1568;
    wire [15:0] _1557;
    wire [15:0] _1556;
    wire [15:0] _1558;
    wire [14:0] _1552;
    wire [14:0] _1551;
    wire _1549;
    wire _1550;
    wire [14:0] _1553;
    wire _1555;
    wire [15:0] _1560;
    wire [16:0] _1561;
    wire [16:0] _1562;
    reg [16:0] _1565;
    wire [16:0] _1569;
    wire _1570;
    wire _1571;
    wire [15:0] _1543;
    wire [14:0] _1541;
    wire [15:0] _1542;
    wire _1540;
    wire [15:0] _1544;
    wire _1546;
    reg [16:0] _1536;
    wire [16:0] _1529;
    wire [15:0] _1481;
    wire [14:0] _1478;
    wire [14:0] _1477;
    wire _1475;
    wire _1476;
    wire [14:0] _1479;
    wire [15:0] _1480;
    wire _1472;
    wire _1471;
    wire _1469;
    wire _1470;
    wire _1473;
    wire [15:0] _1482;
    wire [16:0] _1483;
    wire [16:0] _1530;
    reg [16:0] _1533;
    wire [16:0] _1537;
    wire [16:0] _1467;
    wire _1538;
    wire _1539;
    wire _1547;
    wire _1572;
    reg [15:0] _7241;
    wire [15:0] _7232;
    wire _7225;
    wire [15:0] _7226;
    wire [15:0] _7222;
    wire _7218;
    wire _7219;
    wire _7220;
    wire [15:0] _7223;
    wire _7215;
    wire _7216;
    wire [15:0] _7227;
    wire _7213;
    wire _7214;
    wire [15:0] _7233;
    wire [15:0] _7235;
    wire [15:0] _297;
    reg [15:0] x_o8;
    wire [15:0] _7242;
    wire [15:0] x_v8;
    reg [15:0] _7465;
    reg [3:0] _1930;
    wire _1916;
    wire [3:0] _1918;
    wire _1913;
    wire [3:0] _1915;
    wire _1919;
    wire [3:0] _1920;
    wire _1908;
    wire [3:0] _1910;
    wire _1905;
    wire [3:0] _1907;
    wire _1911;
    wire [3:0] _1912;
    wire _1921;
    wire [3:0] _1922;
    wire _1898;
    wire [3:0] _1900;
    wire _1895;
    wire [3:0] _1897;
    wire _1901;
    wire [3:0] _1902;
    wire _1890;
    wire [3:0] _1892;
    wire [7:0] _1885;
    wire [7:0] _1884;
    wire _1882;
    wire _1883;
    wire [7:0] _1886;
    wire _1887;
    wire [3:0] _1889;
    wire _1893;
    wire [3:0] _1894;
    wire _1903;
    wire [3:0] _1904;
    wire _1923;
    wire [3:0] _1924;
    reg [3:0] _1927;
    wire [3:0] f_adjage3;
    reg [3:0] _1822;
    wire _1733;
    wire [3:0] _1735;
    wire _1730;
    wire [3:0] _1732;
    wire _1736;
    wire [3:0] _1737;
    wire _1725;
    wire [3:0] _1727;
    wire _1722;
    wire [3:0] _1724;
    wire _1728;
    wire [3:0] _1729;
    wire _1738;
    wire [3:0] _1739;
    wire _1715;
    wire [3:0] _1717;
    wire _1712;
    wire [3:0] _1714;
    wire _1718;
    wire [3:0] _1719;
    wire _1707;
    wire [3:0] _1709;
    wire [7:0] _1702;
    reg [127:0] _7259;
    wire [127:0] _7255;
    wire [127:0] _7252;
    wire [127:0] _7253;
    wire _7248;
    wire _7246;
    wire _7249;
    wire [127:0] _7250;
    wire _7245;
    wire [127:0] _7251;
    wire _7244;
    wire [127:0] _7254;
    wire _7243;
    wire [127:0] _7256;
    wire [127:0] _299;
    reg [127:0] x_o4;
    wire [127:0] _7260;
    wire [127:0] x_v4;
    wire [7:0] _1701;
    wire _1699;
    wire _1700;
    wire [7:0] _1703;
    wire _1704;
    wire [3:0] _1706;
    wire _1710;
    wire [3:0] _1711;
    wire _1720;
    wire [3:0] _1721;
    wire _1740;
    wire [3:0] _1741;
    reg [3:0] _1819;
    wire [3:0] f_adjage2;
    reg [3:0] _1609;
    wire _1520;
    wire [3:0] _1522;
    wire _1517;
    wire [3:0] _1519;
    wire _1523;
    wire [3:0] _1524;
    wire _1512;
    wire [3:0] _1514;
    wire _1509;
    wire [3:0] _1511;
    wire _1515;
    wire [3:0] _1516;
    wire _1525;
    wire [3:0] _1526;
    wire _1502;
    wire [3:0] _1504;
    wire _1499;
    wire [3:0] _1501;
    wire _1505;
    wire [3:0] _1506;
    wire _1494;
    wire [3:0] _1496;
    wire [7:0] _1489;
    reg [127:0] _7277;
    wire [127:0] _7273;
    wire [127:0] _7270;
    wire [127:0] _7271;
    wire _7266;
    wire _7264;
    wire _7267;
    wire [127:0] _7268;
    wire _7263;
    wire [127:0] _7269;
    wire _7262;
    wire [127:0] _7272;
    wire _7261;
    wire [127:0] _7274;
    wire [127:0] _301;
    reg [127:0] x_o5;
    wire [127:0] _7278;
    wire [127:0] x_v5;
    wire [7:0] _1488;
    wire _1486;
    wire _1487;
    wire [7:0] _1490;
    wire _1491;
    wire [3:0] _1493;
    wire _1497;
    wire [3:0] _1498;
    wire _1507;
    wire [3:0] _1508;
    wire _1527;
    wire [3:0] _1528;
    reg [3:0] _1606;
    wire [3:0] f_adjage1;
    reg [3:0] _1334;
    wire [3:0] _1086;
    wire [3:0] _1083;
    wire [3:0] _1080;
    reg [3:0] _7292;
    wire [3:0] _7284;
    wire _7281;
    wire [3:0] _7282;
    wire _7280;
    wire [3:0] _7285;
    wire _7279;
    wire [3:0] _7286;
    wire [3:0] _303;
    reg [3:0] x_o37;
    wire [3:0] _7293;
    wire [3:0] f_tage0;
    wire [3:0] x_v37;
    wire _1075;
    wire _1076;
    wire _1073;
    wire _1077;
    wire _1078;
    wire [3:0] _1081;
    wire _1070;
    wire _1071;
    wire _1069;
    wire _1072;
    wire [3:0] _1084;
    wire _1066;
    wire _1065;
    wire _1067;
    wire _1068;
    wire [3:0] _1087;
    wire _1062;
    wire _1063;
    wire [3:0] _1088;
    wire _1060;
    wire [3:0] _1089;
    wire [3:0] _1056;
    wire [3:0] _1053;
    wire [3:0] _1050;
    reg [3:0] _7307;
    wire [3:0] _7299;
    wire _7296;
    wire [3:0] _7297;
    wire _7295;
    wire [3:0] _7300;
    wire _7294;
    wire [3:0] _7301;
    wire [3:0] _305;
    reg [3:0] x_o36;
    wire [3:0] _7308;
    wire [3:0] f_tage1;
    wire [3:0] x_v36;
    wire _1045;
    wire _1046;
    wire _1043;
    wire _1047;
    wire _1048;
    wire [3:0] _1051;
    wire _1040;
    wire _1041;
    wire _1039;
    wire _1042;
    wire [3:0] _1054;
    wire _1036;
    wire _1035;
    wire _1037;
    wire _1038;
    wire [3:0] _1057;
    wire _1032;
    wire _1033;
    wire [3:0] _1058;
    wire _1030;
    wire [3:0] _1059;
    wire _1090;
    wire [3:0] _1091;
    wire [3:0] _1024;
    wire [3:0] _1021;
    wire [3:0] _1018;
    reg [3:0] _7322;
    wire [3:0] _7314;
    wire _7311;
    wire [3:0] _7312;
    wire _7310;
    wire [3:0] _7315;
    wire _7309;
    wire [3:0] _7316;
    wire [3:0] _307;
    reg [3:0] x_o35;
    wire [3:0] _7323;
    wire [3:0] f_tage2;
    wire [3:0] x_v35;
    wire _1013;
    wire _1014;
    wire _1011;
    wire _1015;
    wire _1016;
    wire [3:0] _1019;
    wire _1008;
    wire _1009;
    wire _1007;
    wire _1010;
    wire [3:0] _1022;
    wire _1004;
    wire _1003;
    wire _1005;
    wire _1006;
    wire [3:0] _1025;
    wire _1000;
    wire _1001;
    wire [3:0] _1026;
    wire _998;
    wire [3:0] _1027;
    wire [3:0] _994;
    wire [3:0] _991;
    wire [3:0] _988;
    reg [3:0] _7337;
    wire [3:0] _7329;
    wire _7326;
    wire [3:0] _7327;
    wire _7325;
    wire [3:0] _7330;
    wire _7324;
    wire [3:0] _7331;
    wire [3:0] _309;
    reg [3:0] x_o34;
    wire [3:0] _7338;
    wire [3:0] f_tage3;
    wire [3:0] x_v34;
    wire _983;
    wire _984;
    wire _981;
    wire _985;
    wire _986;
    wire [3:0] _989;
    wire _978;
    wire _979;
    wire _977;
    wire _980;
    wire [3:0] _992;
    wire _974;
    wire _973;
    wire _975;
    wire _976;
    wire [3:0] _995;
    wire _970;
    wire _971;
    wire [3:0] _996;
    wire _968;
    wire [3:0] _997;
    wire _1028;
    wire [3:0] _1029;
    wire _1092;
    wire [3:0] _1093;
    wire [3:0] _960;
    wire [3:0] _957;
    wire [3:0] _954;
    reg [3:0] _7352;
    wire [3:0] _7344;
    wire _7341;
    wire [3:0] _7342;
    wire _7340;
    wire [3:0] _7345;
    wire _7339;
    wire [3:0] _7346;
    wire [3:0] _311;
    reg [3:0] x_o33;
    wire [3:0] _7353;
    wire [3:0] f_tage4;
    wire [3:0] x_v33;
    wire _949;
    wire _950;
    wire _947;
    wire _951;
    wire _952;
    wire [3:0] _955;
    wire _944;
    wire _945;
    wire _943;
    wire _946;
    wire [3:0] _958;
    wire _940;
    wire _939;
    wire _941;
    wire _942;
    wire [3:0] _961;
    wire _936;
    wire _937;
    wire [3:0] _962;
    wire _934;
    wire [3:0] _963;
    wire [3:0] _930;
    wire [3:0] _927;
    wire [3:0] _924;
    reg [3:0] _7367;
    wire [3:0] _7359;
    wire _7356;
    wire [3:0] _7357;
    wire _7355;
    wire [3:0] _7360;
    wire _7354;
    wire [3:0] _7361;
    wire [3:0] _313;
    reg [3:0] x_o32;
    wire [3:0] _7368;
    wire [3:0] f_tage5;
    wire [3:0] x_v32;
    wire _919;
    wire _920;
    wire _917;
    wire _921;
    wire _922;
    wire [3:0] _925;
    wire _914;
    wire _915;
    wire _913;
    wire _916;
    wire [3:0] _928;
    wire _910;
    wire _909;
    wire _911;
    wire _912;
    wire [3:0] _931;
    wire _906;
    wire _907;
    wire [3:0] _932;
    wire _904;
    wire [3:0] _933;
    wire _964;
    wire [3:0] _965;
    wire [3:0] _898;
    wire [3:0] _895;
    wire [3:0] _892;
    reg [3:0] _7382;
    wire [3:0] _7374;
    wire _7371;
    wire [3:0] _7372;
    wire _7370;
    wire [3:0] _7375;
    wire _7369;
    wire [3:0] _7376;
    wire [3:0] _315;
    reg [3:0] x_o31;
    wire [3:0] _7383;
    wire [3:0] f_tage6;
    wire [3:0] x_v31;
    wire _887;
    wire _888;
    wire _885;
    wire _889;
    wire _890;
    wire [3:0] _893;
    wire _882;
    wire _883;
    wire _881;
    wire _884;
    wire [3:0] _896;
    wire _878;
    wire _877;
    wire _879;
    wire _880;
    wire [3:0] _899;
    wire _874;
    wire _875;
    wire [3:0] _900;
    wire _872;
    wire [3:0] _901;
    wire [3:0] _868;
    wire [3:0] _865;
    wire [3:0] _862;
    reg [3:0] _7397;
    wire [3:0] _7389;
    wire _7386;
    wire [3:0] _7387;
    wire _7385;
    wire [3:0] _7390;
    wire _7384;
    wire [3:0] _7391;
    wire [3:0] _317;
    reg [3:0] x_o30;
    wire [3:0] _7398;
    wire [3:0] f_tage7;
    wire [3:0] x_v30;
    wire _848;
    wire _849;
    wire _846;
    wire _850;
    wire _860;
    wire [3:0] _863;
    wire _843;
    wire _844;
    wire _842;
    wire _845;
    wire [3:0] _866;
    wire _839;
    wire _838;
    wire _840;
    wire _841;
    wire [3:0] _869;
    wire _826;
    wire _827;
    wire [3:0] _870;
    wire [7:0] _822;
    reg [127:0] _7415;
    wire [127:0] _7411;
    wire [127:0] _7408;
    wire [127:0] _7409;
    reg [127:0] _803;
    wire [127:0] _804;
    wire _7404;
    wire _7402;
    wire _7405;
    wire [127:0] _7406;
    wire _7401;
    wire [127:0] _7407;
    wire _7400;
    wire [127:0] _7410;
    wire _7399;
    wire [127:0] _7412;
    wire [127:0] _319;
    reg [127:0] x_o6;
    wire [127:0] _7416;
    wire [127:0] x_v6;
    wire [7:0] _821;
    wire _819;
    wire _796;
    wire _820;
    wire [7:0] _823;
    wire _824;
    wire [3:0] _871;
    wire _902;
    wire [3:0] _903;
    wire _966;
    wire [3:0] _967;
    wire _1094;
    wire [3:0] _1095;
    reg [3:0] _1331;
    wire [3:0] f_adjage0;
    reg [3:0] _7229;
    wire [3:0] _7231;
    wire [15:0] _7456;
    wire _7452;
    wire [15:0] _7453;
    wire [15:0] _7449;
    wire _7445;
    wire _7446;
    wire [8:0] _857;
    wire _858;
    wire [5:0] _855;
    wire [5:0] _854;
    wire _856;
    reg [8:0] _7426;
    wire [8:0] _7417;
    wire [8:0] _7418;
    wire [8:0] _7420;
    wire [8:0] _321;
    reg [8:0] x_o21;
    wire [8:0] _7427;
    wire [8:0] x_v21;
    wire [2:0] _851;
    wire _853;
    reg f_tick;
    wire _7447;
    wire [15:0] _7450;
    reg [2:0] _7438;
    wire [2:0] _7429;
    wire [2:0] _7430;
    wire [2:0] _7432;
    wire [2:0] _323;
    reg [2:0] x_o48;
    wire [2:0] _7439;
    wire [2:0] f_ent_rst;
    wire [2:0] x_v48;
    wire _7442;
    wire [1:0] _833;
    wire _835;
    wire _836;
    wire _831;
    wire _326;
    wire _829;
    wire _832;
    wire f_pre_fix;
    wire _7443;
    wire [15:0] _7454;
    wire _7440;
    wire _7441;
    wire [15:0] _7457;
    wire [15:0] _7459;
    wire [15:0] _327;
    reg [15:0] x_o9;
    wire [15:0] _7466;
    wire [15:0] x_v9;
    wire [1:0] _1463;
    reg [15:0] _1464;
    wire _1466;
    wire _1583;
    wire [1:0] _772;
    wire [3:0] _773;
    wire [7:0] _774;
    reg [7:0] _7482;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7472;
    wire [7:0] _7473;
    wire [7:0] _7474;
    wire [7:0] f_watch;
    wire [7:0] _7469;
    wire [7:0] _7470;
    wire [7:0] _7475;
    wire _330;
    wire _7467;
    wire [7:0] _7476;
    reg [7:0] _7479;
    wire [7:0] _7483;
    wire [7:0] f_kept;
    wire [7:0] _775;
    reg [7:0] _768;
    reg [7:0] _713;
    wire [7:0] _769;
    wire [7:0] f_chg_now;
    reg [7:0] _9030;
    reg [5:0] _9010;
    wire [5:0] _333;
    wire [5:0] _335;
    wire [5:0] _9006;
    wire [5:0] _9003;
    reg [5:0] _7491;
    wire [5:0] _337;
    wire [5:0] _339;
    wire [5:0] _7484;
    wire [5:0] _7485;
    wire [5:0] _340;
    reg [5:0] x_o47;
    wire [5:0] _7492;
    wire [5:0] x_v47;
    wire [1:0] f_policy;
    wire _9000;
    wire [5:0] _9001;
    wire [5:0] _9002;
    wire [5:0] _9004;
    wire [5:0] _8993;
    wire [5:0] _8992;
    wire _5852;
    wire _5850;
    reg _7503;
    wire _7494;
    wire _7493;
    wire _7495;
    wire _7497;
    wire _342;
    reg x_o55;
    wire _7504;
    wire f_cmp_n;
    wire x_v55;
    wire f_cmp_n1;
    wire _5849;
    wire _5837;
    wire [6:0] _5831;
    wire _5830;
    wire [7:0] _5832;
    wire [7:0] _5829;
    wire [7:0] _5828;
    reg _7515;
    wire _5846;
    wire _5844;
    wire _5845;
    wire _5847;
    wire _5841;
    wire _5838;
    wire _5839;
    wire _5842;
    wire _5843;
    wire f_cmp_c1;
    wire _7506;
    wire _7505;
    wire _7507;
    wire _7509;
    wire _344;
    reg x_o54;
    wire _7516;
    wire f_cmp_c;
    wire x_v54;
    wire _5823;
    wire _5820;
    wire _5819;
    wire _5821;
    wire _5817;
    wire _5822;
    wire _5824;
    wire [8:0] _5825;
    wire _5807;
    wire _5805;
    wire _5808;
    wire [1:0] _5809;
    wire [3:0] _5810;
    wire [7:0] _5811;
    wire [7:0] _5802;
    wire [7:0] _5799;
    wire [7:0] _5798;
    wire [7:0] _5800;
    wire _5792;
    wire _5793;
    wire [1:0] _5794;
    wire [3:0] _5795;
    wire [7:0] _5796;
    wire [7:0] _5797;
    wire [2:0] _5791;
    reg [7:0] _5801;
    wire [7:0] f_cmp_b;
    wire [7:0] _5812;
    wire [8:0] _5813;
    wire [7:0] _5787;
    wire [7:0] _5786;
    wire _5784;
    wire _3692;
    wire _5783;
    wire _5785;
    wire [7:0] _5788;
    reg [7:0] _7545;
    wire [2:0] _7536;
    wire _7538;
    wire _7533;
    wire _7534;
    wire _7535;
    wire _7539;
    wire [7:0] _7540;
    wire [7:0] _7541;
    wire [7:0] _347;
    wire [7:0] _7528;
    wire [7:0] _349;
    wire _351;
    wire [7:0] _7529;
    wire [7:0] _7526;
    wire [1:0] _7523;
    wire [1:0] _7521;
    wire [1:0] _7520;
    wire [1:0] _7519;
    wire [1:0] _7518;
    reg [1:0] _7522;
    wire [1:0] _7524;
    reg [7:0] _7530;
    wire [7:0] _7531;
    wire _7517;
    wire [7:0] _7542;
    wire [7:0] _352;
    reg [7:0] x_o16;
    wire [7:0] _7546;
    wire [7:0] x_v16;
    wire _7553;
    wire _7555;
    wire _7557;
    wire _7559;
    wire _354;
    reg f_tb_ok;
    wire _5777;
    wire _5778;
    wire [1:0] _5779;
    wire [3:0] _5780;
    wire [7:0] _5781;
    wire _3208;
    wire _3157;
    wire _3158;
    wire _2308;
    wire _2303;
    wire _8839;
    wire _8840;
    wire _8841;
    wire [1:0] _8844;
    wire _8832;
    wire _8833;
    wire _8834;
    wire _8835;
    wire [1:0] _8837;
    wire [2:0] _8818;
    wire [2:0] _8815;
    wire _8811;
    wire _8809;
    wire _8810;
    wire _8812;
    wire [2:0] _8816;
    wire _8807;
    wire [2:0] _8819;
    wire _8820;
    wire [2:0] _8801;
    wire _8797;
    wire _8795;
    wire _8796;
    wire _8798;
    wire [2:0] _8802;
    wire _8793;
    wire [2:0] _8804;
    wire _8805;
    wire _8821;
    wire _8822;
    wire _8823;
    wire _8789;
    wire _8787;
    wire _8790;
    wire [15:0] _8782;
    wire _8783;
    wire _8780;
    wire _8784;
    wire _8778;
    wire _8776;
    wire _8777;
    wire _8779;
    wire _8785;
    wire _8791;
    wire _8824;
    wire [1:0] _8826;
    wire [1:0] _8828;
    wire [1:0] _8772;
    wire _8766;
    wire [1:0] _8768;
    wire [1:0] _8770;
    wire [1:0] _8773;
    wire [1:0] _8775;
    wire _2646;
    wire _2643;
    wire [13:0] _2634;
    wire [15:0] _2635;
    wire [14:0] _2631;
    wire [15:0] _2632;
    wire [15:0] _2636;
    wire [14:0] _2628;
    wire [15:0] _2629;
    wire _2626;
    wire [15:0] _2637;
    reg [15:0] _2640;
    wire _2641;
    wire _2625;
    wire _2642;
    wire _2644;
    wire _2647;
    wire _8758;
    wire _8756;
    wire _8754;
    wire _8755;
    wire _8757;
    wire _8759;
    wire _8752;
    wire _8753;
    wire _8760;
    wire _8761;
    wire _4039;
    wire _4040;
    wire [2:0] _356;
    wire [2:0] _8743;
    wire [2:0] _8744;
    wire [2:0] _8739;
    wire _8735;
    wire _8733;
    wire _8734;
    wire _8736;
    wire [2:0] _8740;
    wire _8731;
    wire [2:0] _8745;
    wire [2:0] _8746;
    wire [2:0] _8725;
    wire [2:0] _8726;
    wire [2:0] _8721;
    wire _8717;
    wire _8715;
    wire _8716;
    wire _8718;
    wire [2:0] _8722;
    wire _8713;
    wire [2:0] _8727;
    wire [2:0] _8728;
    wire _2756;
    wire _8710;
    wire _8703;
    wire _357;
    wire _3720;
    wire _3714;
    wire _3713;
    wire _3715;
    wire _3716;
    wire _3717;
    wire _3718;
    wire [4:0] _8501;
    wire [4:0] _8499;
    wire [4:0] _8502;
    wire _4140;
    wire _6506;
    wire _6503;
    wire _359;
    wire _6504;
    wire _8495;
    wire _4180;
    wire _4179;
    wire _4181;
    wire _4182;
    wire _4183;
    wire _4175;
    wire _4174;
    wire _4176;
    wire _4177;
    wire _4178;
    wire _4184;
    wire _4171;
    wire _4172;
    wire _3109;
    wire [2:0] _3103;
    wire _3098;
    wire g_tx_bit;
    wire _3099;
    wire _3100;
    wire _3101;
    wire [2:0] _3104;
    wire _3106;
    wire _3107;
    wire _3069;
    wire _3068;
    wire _3070;
    wire _3108;
    wire _3110;
    reg _3113;
    wire _3055;
    wire _3056;
    wire _3046;
    wire [5:0] _3037;
    wire _3038;
    wire _3039;
    wire [9:0] _3034;
    wire [9:0] _3033;
    wire _3035;
    wire _3036;
    wire _3040;
    wire _3017;
    wire _8483;
    wire _8484;
    wire _8485;
    wire [1:0] _8488;
    wire _8476;
    wire _8477;
    wire _8478;
    wire _8479;
    wire [1:0] _8481;
    wire [2:0] _8462;
    wire [2:0] _8459;
    wire _8455;
    wire _8453;
    wire _8454;
    wire _8456;
    wire [2:0] _8460;
    wire _8451;
    wire [2:0] _8463;
    wire _8464;
    wire [2:0] _8445;
    wire _8441;
    wire _8439;
    wire _8440;
    wire _8442;
    wire [2:0] _8446;
    wire _8437;
    wire [2:0] _8448;
    wire _8449;
    wire _8465;
    wire _8466;
    wire _8467;
    wire _8433;
    wire _8431;
    wire _8434;
    wire [15:0] _8426;
    wire _8427;
    wire _8424;
    wire _8428;
    wire _8422;
    wire _8420;
    wire _8421;
    wire _8423;
    wire _8429;
    wire _8435;
    wire _8468;
    wire [1:0] _8470;
    wire [1:0] _8472;
    wire [1:0] _8416;
    wire _8410;
    wire [1:0] _8412;
    wire [1:0] _8414;
    wire [1:0] _8417;
    wire _7590;
    wire _7591;
    wire _360;
    reg _7562;
    wire _7603;
    wire _7601;
    wire _7602;
    reg _7604;
    wire _7605;
    wire _7606;
    wire _7598;
    wire _7595;
    wire _7592;
    wire _7593;
    wire _7596;
    wire _7597;
    wire _7599;
    wire _7607;
    wire _7609;
    wire _7611;
    wire _7613;
    wire _7615;
    wire _361;
    reg f_lane1_out;
    wire _4077;
    wire _4078;
    wire _2969;
    wire _2966;
    wire [13:0] _2957;
    wire [15:0] _2958;
    wire [14:0] _2954;
    wire [15:0] _2955;
    wire [15:0] _2959;
    wire [14:0] _2951;
    wire [15:0] _2952;
    wire _2949;
    wire [15:0] _2960;
    reg [15:0] _2963;
    wire _2964;
    wire _2948;
    wire _2965;
    wire _2967;
    wire _2970;
    wire _8402;
    wire _8400;
    wire _8398;
    wire _8399;
    wire _8401;
    wire _8403;
    wire _8396;
    wire _8397;
    wire _8404;
    wire _8405;
    wire _4111;
    wire _4112;
    wire [2:0] _363;
    wire [2:0] _8387;
    wire [2:0] _8388;
    wire [2:0] _8383;
    wire _8379;
    wire _8377;
    wire _8378;
    wire _8380;
    wire [2:0] _8384;
    wire _8375;
    wire [2:0] _8389;
    wire [2:0] _8390;
    wire [2:0] _8369;
    wire [2:0] _8370;
    wire [2:0] _8365;
    wire _7618;
    wire _7616;
    wire _7617;
    wire _7619;
    wire _7621;
    wire _364;
    reg g_last;
    wire _4109;
    wire _4106;
    wire _4110;
    wire _7586;
    wire _7585;
    wire _7584;
    wire _7583;
    wire _7582;
    wire _7581;
    wire _7580;
    wire _7576;
    wire _7575;
    wire _7574;
    wire _7573;
    wire _7572;
    wire _7571;
    wire _7570;
    wire _7569;
    wire [7:0] _7577;
    wire [7:0] _7578;
    wire _7579;
    reg _7587;
    wire _366;
    wire [31:0] _368;
    wire [30:0] _7657;
    wire [31:0] _7659;
    wire _7650;
    wire _7651;
    wire [31:0] _7653;
    wire [30:0] _7647;
    wire [31:0] _7649;
    wire [31:0] _7654;
    wire [5:0] _7643;
    wire _7644;
    wire _7645;
    wire [9:0] _7638;
    wire _7640;
    wire _7641;
    wire _7637;
    wire _7642;
    wire _7646;
    wire [31:0] _7655;
    wire [31:0] _7656;
    wire [31:0] _7660;
    wire [31:0] _7661;
    wire [31:0] _7662;
    wire [31:0] _370;
    wire _7628;
    wire _7629;
    wire [31:0] _7631;
    wire [30:0] _7625;
    wire [31:0] _7627;
    wire [31:0] _7632;
    wire [30:0] _7622;
    wire [31:0] _7624;
    wire [31:0] _7633;
    wire [31:0] _7634;
    wire [31:0] _7635;
    wire [31:0] _7636;
    wire [31:0] _7663;
    wire [31:0] _7664;
    wire [31:0] _7666;
    wire [31:0] _371;
    reg [31:0] g_crc;
    wire _6876;
    wire _6877;
    wire _7588;
    wire _7589;
    wire _8361;
    wire _8359;
    wire _8360;
    wire _8362;
    wire [2:0] _8366;
    wire _8357;
    wire [2:0] _8371;
    wire [2:0] _8372;
    wire _2999;
    wire _2998;
    wire _2997;
    wire _2996;
    wire _2995;
    wire _2994;
    wire _2993;
    wire _6164;
    wire _6157;
    wire _7667;
    wire _6150;
    wire _6151;
    wire _6152;
    wire _7669;
    wire _372;
    reg g_ck_slot;
    wire _6155;
    wire _374;
    wire _6153;
    wire _6154;
    wire _6156;
    wire _6158;
    wire _6162;
    wire _6163;
    wire f_strobe1;
    wire _6186;
    wire _6179;
    wire _8011;
    wire _7700;
    wire _7701;
    wire _375;
    reg _7672;
    wire _7998;
    wire _7996;
    wire _7997;
    wire _7704;
    wire _7702;
    wire _7703;
    wire _7705;
    wire _7707;
    wire _376;
    reg g_last_0;
    wire _4037;
    wire _4034;
    wire _4038;
    wire _7696;
    wire _7695;
    wire _7694;
    wire _7693;
    wire _7692;
    wire _7691;
    wire _7690;
    wire _7686;
    wire _7685;
    wire _7684;
    wire _7683;
    wire _7682;
    wire _7681;
    wire _7680;
    wire _7739;
    wire _7741;
    wire _7743;
    wire _377;
    reg _2307;
    wire [7:0] _7747;
    wire [7:0] _378;
    reg [7:0] _7746;
    wire [7:0] _379;
    wire _6602;
    wire _6603;
    reg [8:0] _6604;
    wire _6596;
    wire _6597;
    reg [8:0] _6598;
    wire _6590;
    wire _6591;
    reg [8:0] _6592;
    wire _6584;
    wire _6585;
    reg [8:0] _6586;
    wire _6578;
    wire _6579;
    reg [8:0] _6580;
    wire _6572;
    wire _6573;
    reg [8:0] _6574;
    wire _6566;
    wire _6567;
    reg [8:0] _6568;
    wire _6560;
    wire _6561;
    reg [8:0] _6562;
    wire _6554;
    wire _6555;
    reg [8:0] _6556;
    wire _6548;
    wire _6549;
    reg [8:0] _6550;
    wire _6542;
    wire _6543;
    reg [8:0] _6544;
    wire _6536;
    wire _6537;
    reg [8:0] _6538;
    wire _6530;
    wire _6531;
    reg [8:0] _6532;
    wire _6524;
    wire _6525;
    reg [8:0] _6526;
    wire _6518;
    wire _6519;
    reg [8:0] _6520;
    wire [3:0] _7749;
    wire [3:0] _7750;
    wire [3:0] _380;
    reg [3:0] _6510;
    wire _6512;
    wire _6513;
    wire _7757;
    wire [7:0] _7758;
    wire [7:0] _7756;
    wire [7:0] _7759;
    wire [7:0] _381;
    reg [7:0] _7755;
    wire [6:0] _7841;
    wire [7:0] _7842;
    wire [6:0] _7839;
    wire [7:0] _7840;
    wire _383;
    wire [7:0] _7843;
    wire [7:0] _7844;
    wire [7:0] _7845;
    wire [7:0] _7846;
    wire [7:0] _7847;
    wire [7:0] _3965;
    wire [7:0] _3964;
    wire [7:0] _3963;
    wire [7:0] _3962;
    wire [7:0] _3961;
    wire [7:0] _3960;
    wire [7:0] _3959;
    wire [7:0] _3958;
    wire [7:0] _3957;
    wire [7:0] _3956;
    wire [7:0] _3955;
    wire [7:0] _3954;
    wire [7:0] _3953;
    wire [7:0] _3952;
    wire [7:0] _3951;
    wire [127:0] _385;
    wire [7:0] _3950;
    wire [11:0] _2437;
    wire [11:0] _7760;
    wire [11:0] _7761;
    wire [11:0] _386;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2438;
    wire [11:0] _2431;
    wire [11:0] _7762;
    wire [11:0] _7763;
    wire [11:0] _387;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2432;
    wire [11:0] _7764;
    wire [11:0] _388;
    reg [11:0] f_tb_wa;
    wire [11:0] _2426;
    wire _3174;
    wire [11:0] _390;
    wire [12:0] _3167;
    wire _3168;
    wire _3169;
    wire _392;
    wire _7765;
    wire _393;
    reg _3202;
    wire _7766;
    wire _7767;
    wire _394;
    reg _3943;
    wire _3194;
    wire _3192;
    wire _3193;
    wire _3195;
    wire f_pkt_gh;
    wire _7774;
    wire _7776;
    wire _7778;
    wire _395;
    reg f_pkt_host_v;
    wire _7779;
    wire _396;
    wire _3170;
    wire _3171;
    wire _3172;
    wire _398;
    wire _3173;
    wire _3175;
    wire [11:0] _7780;
    wire [11:0] _399;
    reg [11:0] _2391;
    wire _7801;
    wire _7803;
    wire _7805;
    wire _7788;
    wire _7790;
    wire _7792;
    wire _400;
    reg f_tb_moved;
    wire _7785;
    wire _7797;
    wire f_cmp_fire;
    wire _7781;
    wire f_cmp_ask;
    wire _7807;
    wire _7809;
    wire _7810;
    wire _402;
    reg f_tb_rv;
    wire _7825;
    wire f_tb_wr;
    wire _3153;
    wire _3161;
    wire _2416;
    wire _2417;
    wire _2413;
    wire _2414;
    wire _2410;
    wire _2411;
    wire _2407;
    wire _2408;
    wire _2404;
    wire _2405;
    wire _2401;
    wire _2402;
    wire [3:0] _404;
    wire _2398;
    wire _2399;
    wire [10:0] _2419;
    wire [10:0] _2395;
    wire [2:0] _7819;
    wire [10:0] _7820;
    wire [2:0] _7813;
    wire [10:0] _7814;
    wire [10:0] _7811;
    wire [10:0] _7812;
    wire [10:0] _7815;
    wire [10:0] _7817;
    wire [10:0] _7818;
    wire [10:0] _7821;
    wire [10:0] _7823;
    wire [10:0] _405;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2420;
    wire [11:0] _2421;
    wire [7:0] _407;
    wire [11:0] _2393;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3149;
    wire _3150;
    wire _3151;
    wire _409;
    wire _3147;
    wire _3146;
    wire _3148;
    wire _3152;
    wire f_tb_acc;
    wire _7827;
    wire _7829;
    wire _410;
    reg f_tb_wv;
    wire _2388;
    wire [11:0] _2427;
    wire [11:0] _2433;
    wire [11:0] _2439;
    wire [3:0] _7830;
    wire [3:0] _411;
    reg [3:0] _3949;
    reg [7:0] _3966;
    wire [7:0] _7834;
    wire [7:0] _412;
    reg [7:0] _7833;
    wire [7:0] _413;
    wire _7563;
    wire _7564;
    wire [7:0] _7565;
    wire [7:0] _7567;
    wire [7:0] _7568;
    wire [7:0] _7835;
    wire [7:0] _7836;
    wire [7:0] _7837;
    wire [7:0] _7838;
    wire [7:0] _7848;
    wire [7:0] _414;
    reg [7:0] g_byte;
    wire [7:0] _7919;
    wire [7:0] _7856;
    wire [7:0] _7854;
    wire [7:0] _7857;
    wire [7:0] _7858;
    wire [7:0] _415;
    reg [7:0] _7853;
    wire _6486;
    wire [7:0] _6488;
    wire _6484;
    wire [7:0] _6485;
    wire [7:0] _6489;
    wire [1:0] _6479;
    wire [7:0] _6481;
    wire [1:0] _6477;
    wire [7:0] _6478;
    wire [7:0] _6482;
    wire [2:0] _6472;
    wire [7:0] _6474;
    wire [2:0] _6470;
    wire [7:0] _6471;
    wire [7:0] _6475;
    wire [3:0] _6465;
    wire [7:0] _6467;
    wire [3:0] _6463;
    wire [7:0] _6464;
    wire [7:0] _6468;
    wire [4:0] _6458;
    wire [7:0] _6460;
    wire [4:0] _6456;
    wire [7:0] _6457;
    wire [7:0] _6461;
    wire [5:0] _6451;
    wire [7:0] _6453;
    wire [5:0] _6449;
    wire [7:0] _6450;
    wire [7:0] _6454;
    wire [6:0] _6444;
    wire [7:0] _6446;
    wire [6:0] _6442;
    wire [7:0] _6443;
    wire [7:0] _6447;
    reg _7873;
    wire _7862;
    wire _7864;
    wire _7860;
    wire _7866;
    wire _7867;
    wire _416;
    reg x_o15;
    wire _7874;
    wire f_rx_msb;
    wire x_v15;
    wire [7:0] _6440;
    wire [2:0] _6438;
    wire [2:0] _6439;
    reg [7:0] _6490;
    wire [7:0] _6491;
    reg [7:0] f_eng_d;
    wire _7855;
    wire _7914;
    wire _7849;
    wire _7850;
    wire _7912;
    reg [3:0] _7901;
    wire [3:0] _7890;
    wire [4:0] _7886;
    wire [4:0] _7885;
    wire [4:0] _7884;
    reg [4:0] _7887;
    wire [4:0] _7882;
    wire [4:0] _7888;
    wire _7889;
    wire [3:0] _7892;
    wire _7878;
    wire [3:0] _7880;
    wire _7876;
    wire [3:0] _7893;
    wire _7875;
    wire [3:0] _7894;
    wire [3:0] _7895;
    wire [3:0] _418;
    reg [3:0] x_o14;
    wire [3:0] _7902;
    wire [3:0] f_rx_n;
    wire [3:0] x_v14;
    wire _3510;
    wire _3511;
    wire _3506;
    wire _3505;
    wire f_partial;
    wire _3508;
    wire _3512;
    wire _3503;
    wire _3501;
    wire _3502;
    wire _3504;
    wire _3513;
    wire _4222;
    reg f_eng_push;
    wire _4231;
    wire _4228;
    wire _4229;
    wire _4227;
    wire _4230;
    wire _4232;
    wire _7915;
    wire _1177;
    wire _1178;
    wire _1179;
    wire _1180;
    reg _7909;
    wire _421;
    reg _7905;
    wire _422;
    wire _7906;
    wire _7910;
    wire _423;
    wire _7917;
    wire _424;
    reg f_eng_wait;
    wire [7:0] _7918;
    wire [7:0] _7920;
    wire [7:0] _7921;
    wire [7:0] _425;
    wire [7:0] _426;
    wire [8:0] _6499;
    wire [7:0] _428;
    wire _430;
    wire [8:0] _6498;
    wire [8:0] _6500;
    reg [8:0] _6514;
    wire [3:0] _7926;
    wire _7923;
    wire _4705;
    wire _4706;
    wire _4707;
    wire _4708;
    wire _4698;
    wire _4699;
    wire _4700;
    wire _4701;
    wire _4709;
    wire _1165;
    wire _1170;
    wire _1171;
    wire _1172;
    wire _4682;
    wire _3474;
    wire [1:0] _3469;
    wire [1:0] f_a_tx_op;
    wire _3472;
    wire _3475;
    wire _4681;
    wire _4683;
    wire _4684;
    wire _7922;
    wire _431;
    wire _7924;
    wire [3:0] _7927;
    wire [3:0] _432;
    reg [3:0] _6497;
    reg [8:0] _6605;
    wire [7:0] _6606;
    wire _7673;
    wire _7674;
    wire [7:0] _7675;
    wire [7:0] _7677;
    wire [6:0] _7934;
    wire [7:0] _7935;
    wire [6:0] _7932;
    wire [7:0] _7933;
    wire [7:0] _7936;
    wire [7:0] _7937;
    wire [7:0] _7938;
    wire [7:0] _7939;
    wire [7:0] _7940;
    wire [7:0] _7928;
    wire [7:0] _7929;
    wire [7:0] _7930;
    wire [7:0] _7931;
    wire [7:0] _7941;
    wire [7:0] _433;
    reg [7:0] g_byte_0;
    wire [7:0] _7678;
    wire _7679;
    wire [7:0] _7687;
    wire _435;
    wire [7:0] _7688;
    wire _7689;
    reg _7697;
    wire _437;
    wire [31:0] _439;
    wire [30:0] _7977;
    wire [31:0] _7979;
    wire _7970;
    wire _7971;
    wire [31:0] _7973;
    wire [30:0] _7967;
    wire [31:0] _7969;
    wire [31:0] _7974;
    wire [5:0] _7963;
    wire _7964;
    wire _7965;
    wire [9:0] _7958;
    wire _7960;
    wire _7961;
    wire _7957;
    wire _7962;
    wire _7966;
    wire [31:0] _7975;
    wire [31:0] _7976;
    wire [31:0] _7980;
    wire [31:0] _7981;
    wire [31:0] _7982;
    wire [31:0] _441;
    wire _7948;
    wire _7949;
    wire [31:0] _7951;
    wire [30:0] _7945;
    wire [31:0] _7947;
    wire [31:0] _7952;
    wire [30:0] _7942;
    wire [31:0] _7944;
    wire [31:0] _7953;
    wire [31:0] _7954;
    wire [31:0] _7955;
    wire [31:0] _7956;
    wire [31:0] _7983;
    wire [31:0] _7984;
    wire [31:0] _7986;
    wire [31:0] _442;
    reg [31:0] g_crc_0;
    wire _6958;
    wire _6959;
    wire _7698;
    wire _7699;
    reg _7999;
    wire _8000;
    wire _8001;
    wire _2679;
    wire _2678;
    wire _2677;
    wire _2676;
    wire _2675;
    wire _2674;
    wire _2673;
    wire _2672;
    wire [2:0] _444;
    reg f_samp0;
    wire _2666;
    wire _2667;
    reg _2663;
    wire _2664;
    wire _2656;
    wire _2655;
    wire _2654;
    wire _2653;
    wire _2652;
    wire _2651;
    wire _2650;
    wire _2649;
    wire [2:0] _446;
    reg _2657;
    reg _2660;
    wire _2665;
    wire _448;
    wire _2668;
    wire _2681;
    wire _2763;
    wire _2760;
    wire _2759;
    wire _2761;
    wire _2764;
    wire _2765;
    wire _2758;
    wire _2766;
    wire _2767;
    wire _7993;
    wire _7990;
    wire _7987;
    wire _7988;
    wire _7991;
    wire _7992;
    wire _7994;
    wire _8002;
    wire _8004;
    wire _8006;
    wire _8008;
    wire _8010;
    wire _449;
    reg f_lane0_out;
    wire _4005;
    wire _4006;
    wire _3999;
    wire _4000;
    wire _3996;
    wire _451;
    wire _3993;
    wire _3994;
    wire _3995;
    wire _3997;
    wire _4001;
    wire _4002;
    wire _4007;
    wire _6172;
    wire _6173;
    wire _6174;
    wire _8013;
    wire _452;
    reg g_ck_slot_0;
    wire _6177;
    wire _454;
    wire _6175;
    wire _6176;
    wire _6178;
    wire _6180;
    wire _6184;
    wire _6185;
    wire f_strobe0;
    wire _8014;
    wire _455;
    wire [6:0] _8068;
    wire [7:0] _8069;
    wire _8062;
    wire _8057;
    wire _8058;
    wire _8059;
    wire _8060;
    wire _8063;
    wire _8064;
    wire _8065;
    wire _8053;
    wire _8048;
    wire _8049;
    wire _8050;
    wire _8051;
    wire _8054;
    wire _8055;
    wire _8056;
    wire _8066;
    wire _8039;
    wire _8040;
    wire _8041;
    wire _8042;
    wire _8043;
    wire _8044;
    wire _8045;
    wire _8036;
    wire _8031;
    wire _8032;
    wire _8033;
    wire _8034;
    wire _8037;
    wire _8038;
    wire _8046;
    wire _8023;
    wire _8024;
    wire _8025;
    wire _8026;
    wire _8027;
    wire _8028;
    wire _8029;
    wire _8020;
    wire _8015;
    wire _8016;
    wire _8017;
    wire _8018;
    wire _8021;
    wire _8022;
    wire _8030;
    wire _8047;
    wire _8067;
    wire _456;
    wire [7:0] _8071;
    wire [7:0] _457;
    reg [7:0] f_strobes;
    wire _2992;
    wire [2:0] _459;
    reg f_samp1;
    wire _2989;
    wire _2990;
    reg _2986;
    wire _2987;
    wire _2979;
    wire _2978;
    wire _2977;
    wire _2976;
    wire _2975;
    wire _2974;
    wire _2973;
    wire _2972;
    wire [2:0] _461;
    reg _2980;
    reg _2983;
    wire _2988;
    wire _463;
    wire _2991;
    wire _3001;
    wire _3083;
    wire _3080;
    wire _3079;
    wire _3081;
    wire _3084;
    wire _3085;
    wire _3078;
    wire _3086;
    wire _3087;
    wire _3076;
    wire _8354;
    wire _2371;
    wire _2372;
    wire [12:0] _2366;
    wire [11:0] _465;
    wire [12:0] _2365;
    wire [12:0] f_pkt_addr1;
    wire _2368;
    wire _2369;
    wire [11:0] _467;
    wire [11:0] _8089;
    wire [11:0] _8090;
    wire [11:0] _8087;
    wire _8085;
    wire [11:0] _8088;
    wire _2375;
    wire _2379;
    wire f_pkt_wr1;
    wire _8073;
    wire _8075;
    wire _8077;
    wire _468;
    reg f_pkt_wv1;
    wire _3117;
    wire _3119;
    wire _3115;
    wire f_pkt_push1;
    wire _3120;
    wire f_pkt_acc1;
    wire [11:0] _8091;
    wire [11:0] _8093;
    wire [11:0] _469;
    reg [11:0] _2363;
    wire _2364;
    wire _2370;
    wire _2373;
    wire _2359;
    wire _2354;
    wire _2349;
    wire _8119;
    wire _8121;
    wire _470;
    reg _2343;
    wire _2339;
    wire _2340;
    wire _2344;
    wire _2350;
    wire _2355;
    wire _2360;
    wire f_pkt_tx_req1;
    wire _2380;
    wire _8141;
    wire [7:0] _2320;
    wire _8126;
    wire [7:0] _472;
    wire _8124;
    wire _8127;
    wire [7:0] _8129;
    wire _8122;
    wire [7:0] _8130;
    wire [7:0] _473;
    reg [7:0] _2322;
    wire [12:0] _2324;
    wire _2325;
    wire _2326;
    wire [12:0] _2315;
    wire [11:0] _475;
    wire [12:0] _2314;
    wire [12:0] f_pkt_addr0;
    wire _2317;
    wire _2318;
    wire [11:0] _477;
    wire [11:0] _8136;
    wire [11:0] _8133;
    wire _8131;
    wire [11:0] _8134;
    wire [11:0] _8137;
    wire [11:0] _8139;
    wire [11:0] _478;
    reg [11:0] _2312;
    wire _2313;
    wire _2319;
    wire _2327;
    wire _2334;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _2797;
    wire _2799;
    wire _2795;
    wire f_pkt_push0;
    wire _2800;
    wire f_pkt_acc0;
    wire _8143;
    wire _480;
    wire _482;
    wire _484;
    wire _7769;
    wire _7770;
    wire _7771;
    wire _486;
    wire _7768;
    wire f_spec_we;
    wire _8145;
    wire _487;
    reg f_pkt_wv0;
    wire _2329;
    wire _2333;
    wire _2336;
    wire _2337;
    wire _2338;
    wire f_pkt_g1;
    wire _8146;
    wire _8148;
    wire _8150;
    wire _488;
    reg _2358;
    wire _8347;
    wire _489;
    wire _3768;
    wire _3762;
    wire _3761;
    wire _3763;
    wire _3764;
    wire _3765;
    wire _3766;
    wire _3767;
    wire _3759;
    wire _3760;
    wire _3769;
    wire _4703;
    wire [2:0] _8158;
    wire [2:0] _8159;
    wire [2:0] _8160;
    wire [2:0] _8161;
    wire [2:0] _8162;
    wire [2:0] _8152;
    wire [2:0] _8153;
    wire [2:0] _8154;
    wire [2:0] _8155;
    wire [2:0] _8156;
    wire [2:0] _8163;
    wire [2:0] _8165;
    wire [2:0] _490;
    reg [2:0] g_bitpos;
    wire _3756;
    wire [7:0] _8181;
    wire [7:0] _8182;
    wire [7:0] _491;
    reg [7:0] g_lim;
    wire [15:0] _3029;
    wire [15:0] _493;
    wire [3:0] _8173;
    wire [3:0] _495;
    wire _8174;
    wire [3:0] _8175;
    wire [7:0] _8177;
    wire [5:0] _497;
    wire [7:0] _8171;
    wire [7:0] _8178;
    wire [15:0] _8179;
    wire _8180;
    wire _8203;
    wire [5:0] _499;
    wire [5:0] _8189;
    wire _8190;
    wire [9:0] _8185;
    wire _8187;
    wire _8183;
    wire _501;
    wire _8184;
    wire _8188;
    wire _8191;
    wire _8193;
    wire _8194;
    wire _8195;
    wire _8196;
    wire _8197;
    wire _8199;
    wire _8201;
    wire _502;
    reg g_len_cap;
    wire _8204;
    wire _8206;
    wire _503;
    reg g_len_known;
    wire [15:0] _3030;
    wire [15:0] _8336;
    wire [15:0] _8337;
    wire [15:0] _8338;
    wire [15:0] _8339;
    wire [15:0] _8330;
    wire [15:0] _8331;
    wire [15:0] _8332;
    wire [5:0] _505;
    wire [5:0] _8321;
    wire _6870;
    wire _507;
    wire _8305;
    wire [15:0] _509;
    wire [15:0] _511;
    wire _8208;
    wire _8209;
    wire _8210;
    wire _8212;
    wire _512;
    reg g_prev;
    wire _4103;
    wire _8214;
    wire _8215;
    wire _513;
    reg _4099;
    wire _4095;
    wire _2920;
    wire [17:0] _2915;
    wire [18:0] _2911;
    wire [18:0] _2909;
    reg [18:0] _2912;
    wire _2913;
    wire _2914;
    wire [18:0] _2916;
    wire [17:0] _2907;
    wire _2905;
    wire _2906;
    wire [18:0] _2908;
    wire _2917;
    wire [17:0] _2902;
    wire _2897;
    wire _2896;
    wire _2898;
    wire [16:0] _2892;
    wire _2885;
    wire [1:0] _2886;
    wire [3:0] _2887;
    wire [7:0] _2888;
    wire [15:0] _2889;
    wire [16:0] _2890;
    wire [16:0] _2883;
    wire [16:0] _2891;
    wire _2876;
    wire _8284;
    wire _8281;
    wire _8282;
    wire _8283;
    wire _2943;
    wire _2944;
    wire [15:0] _2882;
    wire [15:0] _8266;
    wire [15:0] _8267;
    wire [15:0] _8268;
    wire [15:0] _8270;
    wire [15:0] _8271;
    wire [15:0] _8273;
    wire _8249;
    wire [16:0] _8241;
    reg [16:0] _8244;
    wire [16:0] _8236;
    wire [16:0] _8235;
    wire [16:0] _8237;
    reg [16:0] _8240;
    wire [7:0] _515;
    wire [8:0] _8253;
    wire [7:0] _8255;
    wire [7:0] _8256;
    wire [7:0] _8257;
    wire [7:0] _8259;
    wire [7:0] _516;
    reg [7:0] _8224;
    wire [8:0] _8252;
    wire [8:0] _8254;
    wire _8260;
    wire _8261;
    wire _8262;
    wire _8264;
    wire _517;
    reg g_extra;
    wire [16:0] _8245;
    wire [16:0] _8231;
    wire _8246;
    wire _2946;
    wire _2947;
    wire _8229;
    wire _2940;
    wire _2939;
    wire _2941;
    wire _8228;
    wire _8230;
    wire _8247;
    wire _2840;
    wire _2841;
    wire _2842;
    wire _8250;
    wire _8226;
    wire _8225;
    wire _8227;
    wire _8251;
    wire [15:0] _8275;
    wire _8220;
    wire _8217;
    wire _8216;
    wire _8218;
    wire _8219;
    wire _8221;
    wire [15:0] _8276;
    wire [15:0] _8278;
    wire [15:0] _518;
    reg [15:0] g_ph;
    wire _2942;
    wire _2870;
    wire _2869;
    wire _2868;
    wire _2867;
    wire _2866;
    wire _2865;
    wire _2864;
    wire _2863;
    reg _2871;
    reg _2874;
    wire _2875;
    wire _2894;
    wire _2895;
    wire _2945;
    wire [17:0] _2936;
    wire _2934;
    wire _2935;
    wire [18:0] _2937;
    wire [17:0] _2932;
    wire [14:0] _2923;
    wire [15:0] _2924;
    reg [15:0] _2927;
    wire [18:0] _2929;
    wire _2930;
    wire _2931;
    wire [18:0] _2933;
    wire _2938;
    wire _8279;
    wire _8280;
    wire _8285;
    wire _8286;
    wire _8288;
    wire _519;
    reg g_hoff;
    wire _2877;
    wire [16:0] _2893;
    wire [18:0] _2899;
    wire _2900;
    wire _2901;
    wire [18:0] _2903;
    wire [17:0] _2858;
    wire [18:0] _2851;
    wire [15:0] _521;
    wire [14:0] _2847;
    wire [18:0] _2849;
    wire [18:0] _2852;
    reg [18:0] _2855;
    wire _2856;
    wire _2857;
    wire [18:0] _2859;
    wire _2904;
    wire _2918;
    wire _1261;
    wire _2844;
    wire _2843;
    wire _2845;
    wire _2919;
    wire _2921;
    wire _8213;
    wire _8290;
    wire _8292;
    wire _8294;
    wire _522;
    reg _4093;
    wire _4089;
    wire _4090;
    wire _4094;
    wire _4096;
    wire _4100;
    wire _4088;
    wire _4104;
    wire [15:0] _8295;
    wire [15:0] _8296;
    wire [15:0] _8297;
    wire [15:0] _8299;
    wire [15:0] _523;
    reg [15:0] g_sr;
    wire [14:0] _6838;
    wire [15:0] _6839;
    wire [15:0] _6840;
    wire [15:0] _6841;
    wire _6843;
    wire _525;
    wire _6833;
    wire _6834;
    wire _6844;
    wire _8301;
    wire _8302;
    wire _8303;
    wire _8304;
    wire _8306;
    wire _526;
    reg g_hunt;
    wire _6868;
    wire _6867;
    wire _6869;
    wire _6871;
    wire _6872;
    wire [5:0] _8322;
    wire _3012;
    wire [5:0] _8323;
    wire [5:0] _8324;
    wire [5:0] _8315;
    wire [5:0] _8316;
    wire [5:0] _8317;
    wire [5:0] _8318;
    wire [5:0] _8319;
    wire [5:0] _8325;
    wire [5:0] _8326;
    wire [5:0] _8328;
    wire [5:0] _527;
    reg [5:0] g_left;
    wire _3094;
    wire _3095;
    wire _3089;
    wire _3096;
    wire [15:0] _8333;
    wire [15:0] _8334;
    wire [15:0] _8340;
    wire [15:0] _8342;
    wire [15:0] _528;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3753;
    wire _3754;
    wire _3757;
    wire _4702;
    wire _4704;
    wire _8343;
    wire _8344;
    wire _8345;
    wire _8349;
    wire _8083;
    wire _8078;
    wire _8079;
    wire _8080;
    wire _8081;
    wire _8084;
    wire _8351;
    wire _8109;
    wire _8110;
    wire _8111;
    wire _8112;
    wire _8113;
    wire _8114;
    wire _8115;
    wire _8106;
    wire _8101;
    wire _8102;
    wire _8103;
    wire _8104;
    wire _8107;
    wire _8108;
    wire _8116;
    wire _8099;
    wire _8094;
    wire _8095;
    wire _8096;
    wire _8097;
    wire _8100;
    wire _8117;
    wire _8353;
    wire _529;
    reg _2353;
    wire _8355;
    wire _530;
    wire _3071;
    wire _532;
    wire _3072;
    wire _2346;
    wire _3073;
    wire _3074;
    wire _3075;
    wire _3077;
    wire _3088;
    wire [2:0] _8373;
    wire [2:0] _8391;
    wire [2:0] _8393;
    wire [2:0] _533;
    reg [2:0] g_run;
    wire _3010;
    wire [1:0] _535;
    wire _3005;
    wire _3006;
    wire _3011;
    wire _4113;
    wire _8406;
    wire _8395;
    wire _8407;
    wire _8409;
    wire _536;
    reg g_slip;
    wire _2832;
    wire _2829;
    reg _2826;
    wire _2819;
    wire _2818;
    wire _2817;
    wire _2816;
    wire _2815;
    wire _2814;
    wire _2813;
    wire _2812;
    wire [2:0] _538;
    reg _2820;
    reg _2823;
    wire _2827;
    wire _2828;
    wire _2830;
    wire _2833;
    wire _2834;
    wire _2838;
    wire _2839;
    wire _2971;
    wire _540;
    wire _2810;
    wire _2811;
    wire _3002;
    wire [1:0] _542;
    wire _4071;
    wire _4072;
    wire _544;
    wire _4068;
    wire _546;
    wire _548;
    wire _4065;
    wire _4066;
    wire _4067;
    wire _4069;
    wire _4073;
    wire _4074;
    wire _4079;
    wire [1:0] _8419;
    wire [1:0] _8473;
    wire _3066;
    wire _3061;
    wire _3062;
    wire _3063;
    wire _3064;
    wire _3067;
    wire [1:0] _8475;
    wire _8312;
    wire _8307;
    wire _8308;
    wire _8309;
    wire _8310;
    wire _8313;
    wire [1:0] _8482;
    wire _3053;
    wire _3048;
    wire _3049;
    wire _3050;
    wire _3051;
    wire _3054;
    wire [1:0] _8489;
    wire _4057;
    wire _4058;
    wire _4059;
    wire _4060;
    wire _4061;
    wire _4062;
    wire _4063;
    wire _4054;
    wire _4049;
    wire _4050;
    wire _4051;
    wire _4052;
    wire _4055;
    wire _4056;
    wire _4064;
    wire [1:0] _8491;
    wire [1:0] _549;
    reg [1:0] g_mode;
    wire _2348;
    wire _2809;
    wire _3003;
    wire _3013;
    wire _3018;
    wire _3032;
    wire _3041;
    wire g_rx_push;
    wire _3057;
    reg g_push_r;
    wire _3114;
    wire _4173;
    wire _4185;
    wire _7751;
    wire _7752;
    wire _8493;
    wire _8496;
    wire _550;
    reg _4170;
    wire _4188;
    wire _4187;
    wire _4189;
    wire _4133;
    wire _4132;
    wire _4134;
    wire _4135;
    wire _4136;
    wire _4128;
    wire _4127;
    wire _4129;
    wire _4130;
    wire _4131;
    wire _4137;
    wire _4124;
    wire _4125;
    wire _2789;
    wire [2:0] _2783;
    wire _2778;
    wire g_tx_bit_0;
    wire _2779;
    wire _2780;
    wire _2781;
    wire [2:0] _2784;
    wire _2786;
    wire _2787;
    wire _2749;
    wire _2748;
    wire _2750;
    wire _2788;
    wire _2790;
    reg _2793;
    wire _2735;
    wire _2736;
    wire _2726;
    wire g_rx_push_0;
    wire _2737;
    reg g_push_r_0;
    wire _2794;
    wire _4126;
    wire _4138;
    wire _7134;
    wire _552;
    wire _7135;
    wire _553;
    wire _6505;
    wire _6507;
    wire _8497;
    wire [4:0] _8503;
    reg [4:0] _8506;
    wire [4:0] _554;
    wire f_tx_empty;
    wire _3719;
    wire _3711;
    wire _3712;
    wire _3721;
    wire _4696;
    wire [2:0] _8514;
    wire [5:0] _2717;
    wire _2718;
    wire _2719;
    wire [9:0] _2713;
    wire _2715;
    wire _2716;
    wire _2720;
    wire _2721;
    wire [2:0] _8515;
    wire [2:0] _8516;
    wire [2:0] _8517;
    wire [2:0] _8518;
    wire [2:0] _8508;
    wire [2:0] _8509;
    wire [2:0] _8510;
    wire [2:0] _8511;
    wire [2:0] _8512;
    wire [2:0] _8519;
    wire [2:0] _8521;
    wire [2:0] _555;
    reg [2:0] g_bitpos_0;
    wire _3708;
    wire [7:0] _8537;
    wire [7:0] _8538;
    wire [7:0] _556;
    reg [7:0] g_lim_0;
    wire [15:0] _2709;
    wire [15:0] _558;
    wire [3:0] _8529;
    wire [3:0] _560;
    wire _8530;
    wire [3:0] _8531;
    wire [7:0] _8533;
    wire [5:0] _562;
    wire [7:0] _8527;
    wire [7:0] _8534;
    wire [15:0] _8535;
    wire _8536;
    wire _8559;
    wire [5:0] _564;
    wire [5:0] _8545;
    wire _8546;
    wire [9:0] _8541;
    wire _8543;
    wire _8539;
    wire _566;
    wire _8540;
    wire _8544;
    wire _8547;
    wire _8549;
    wire _8550;
    wire _8551;
    wire _8552;
    wire _8553;
    wire _8555;
    wire _8557;
    wire _567;
    reg g_len_cap_0;
    wire _8560;
    wire _8562;
    wire _568;
    reg g_len_known_0;
    wire [15:0] _2710;
    wire [15:0] _8692;
    wire _2697;
    wire _2693;
    wire _2698;
    wire _2712;
    wire [15:0] _8693;
    wire [15:0] _8694;
    wire [15:0] _8695;
    wire [15:0] _8686;
    wire [15:0] _8687;
    wire [15:0] _8688;
    wire [5:0] _570;
    wire [5:0] _8677;
    wire _6952;
    wire _572;
    wire _8661;
    wire [15:0] _574;
    wire [15:0] _576;
    wire _8564;
    wire _8565;
    wire _8566;
    wire _8568;
    wire _577;
    reg g_prev_0;
    wire _4031;
    wire _8570;
    wire _8571;
    wire _578;
    reg _4027;
    wire _4023;
    wire _2597;
    wire [17:0] _2592;
    wire [18:0] _2586;
    reg [18:0] _2589;
    wire _2590;
    wire _2591;
    wire [18:0] _2593;
    wire [17:0] _2584;
    wire _2582;
    wire _2583;
    wire [18:0] _2585;
    wire _2594;
    wire [17:0] _2579;
    wire _2574;
    wire _2573;
    wire _2575;
    wire [16:0] _2569;
    wire _2562;
    wire [1:0] _2563;
    wire [3:0] _2564;
    wire [7:0] _2565;
    wire [15:0] _2566;
    wire [16:0] _2567;
    wire [16:0] _2560;
    wire [16:0] _2568;
    wire _2553;
    wire _8640;
    wire _8637;
    wire _8638;
    wire _8639;
    wire _2620;
    wire _2621;
    wire [15:0] _2559;
    wire [15:0] _8622;
    wire [15:0] _8623;
    wire [15:0] _8624;
    wire [15:0] _8626;
    wire [15:0] _8627;
    wire [15:0] _8629;
    wire _8605;
    wire [16:0] _8597;
    reg [16:0] _8600;
    wire [16:0] _8591;
    wire [16:0] _8593;
    reg [16:0] _8596;
    wire [7:0] _580;
    wire [8:0] _8609;
    wire [7:0] _8611;
    wire [7:0] _8612;
    wire [7:0] _8613;
    wire [7:0] _8615;
    wire [7:0] _581;
    reg [7:0] _8580;
    wire [8:0] _8608;
    wire [8:0] _8610;
    wire _8616;
    wire _8617;
    wire _8618;
    wire _8620;
    wire _582;
    reg g_extra_0;
    wire [16:0] _8601;
    wire [16:0] _8587;
    wire _8602;
    wire _2623;
    wire _2624;
    wire _8585;
    wire _2617;
    wire _2616;
    wire _2618;
    wire _8584;
    wire _8586;
    wire _8603;
    wire _2514;
    wire _2515;
    wire _2516;
    wire _8606;
    wire _8582;
    wire _8581;
    wire _8583;
    wire _8607;
    wire [15:0] _8631;
    wire _8576;
    wire _8573;
    wire _8572;
    wire _8574;
    wire _8575;
    wire _8577;
    wire [15:0] _8632;
    wire [15:0] _8634;
    wire [15:0] _583;
    reg [15:0] g_ph_0;
    wire _2619;
    wire _2547;
    wire _2546;
    wire _2545;
    wire _2544;
    wire _2543;
    wire _2542;
    wire _2541;
    wire [7:0] _585;
    reg [7:0] _2539;
    wire _2540;
    reg _2548;
    reg _2551;
    wire _2552;
    wire _2571;
    wire _2572;
    wire _2622;
    wire [17:0] _2613;
    wire _2611;
    wire _2612;
    wire [18:0] _2614;
    wire [17:0] _2609;
    wire [14:0] _2600;
    wire [15:0] _2601;
    reg [15:0] _2604;
    wire [18:0] _2606;
    wire _2607;
    wire _2608;
    wire [18:0] _2610;
    wire _2615;
    wire _8635;
    wire _8636;
    wire _8641;
    wire _8642;
    wire _8644;
    wire _586;
    reg g_hoff_0;
    wire _2554;
    wire [16:0] _2570;
    wire [18:0] _2576;
    wire _2577;
    wire _2578;
    wire [18:0] _2580;
    wire [17:0] _2532;
    wire [18:0] _2525;
    wire [15:0] _588;
    wire [14:0] _2521;
    wire [18:0] _2523;
    wire [18:0] _2526;
    reg [18:0] _2529;
    wire _2530;
    wire _2531;
    wire [18:0] _2533;
    wire _2581;
    wire _2595;
    wire _1227;
    wire _2518;
    wire _2517;
    wire _2519;
    wire _2596;
    wire _2598;
    wire _8569;
    wire _8646;
    wire _8648;
    wire _8650;
    wire _589;
    reg _4021;
    wire _4017;
    wire _4018;
    wire _4022;
    wire _4024;
    wire _4028;
    wire _4016;
    wire _4032;
    wire [15:0] _8651;
    wire [15:0] _8652;
    wire [15:0] _8653;
    wire [15:0] _8655;
    wire [15:0] _590;
    reg [15:0] g_sr_0;
    wire [14:0] _6930;
    wire [15:0] _6931;
    wire [15:0] _6932;
    wire [15:0] _6933;
    wire _6935;
    wire _592;
    wire _6925;
    wire _6926;
    wire _6936;
    wire _8657;
    wire _8658;
    wire _8659;
    wire _8660;
    wire _8662;
    wire _593;
    reg g_hunt_0;
    wire _6950;
    wire _6949;
    wire _6951;
    wire _6953;
    wire _6954;
    wire [5:0] _8678;
    wire _2692;
    wire [5:0] _8679;
    wire [5:0] _8680;
    wire [5:0] _8671;
    wire [5:0] _8672;
    wire [5:0] _8673;
    wire [5:0] _8674;
    wire [5:0] _8675;
    wire [5:0] _8681;
    wire [5:0] _8682;
    wire [5:0] _8684;
    wire [5:0] _594;
    reg [5:0] g_left_0;
    wire _2774;
    wire _2775;
    wire _2769;
    wire _2776;
    wire [15:0] _8689;
    wire [15:0] _8690;
    wire [15:0] _8696;
    wire [15:0] _8698;
    wire [15:0] _595;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3705;
    wire _3706;
    wire _3709;
    wire _4695;
    wire _4697;
    wire _8699;
    wire _8700;
    wire _8701;
    wire _8705;
    wire _8707;
    wire _8709;
    wire _596;
    reg _2302;
    wire _8711;
    wire _597;
    wire _2751;
    wire _2752;
    wire _2753;
    wire _2754;
    wire _2755;
    wire _2757;
    wire _2768;
    wire [2:0] _8729;
    wire [2:0] _8747;
    wire [2:0] _8749;
    wire [2:0] _598;
    reg [2:0] g_run_0;
    wire _2690;
    wire [1:0] _600;
    wire _2685;
    wire _2686;
    wire _2691;
    wire _4041;
    wire _8762;
    wire _8751;
    wire _8763;
    wire _8765;
    wire _601;
    reg g_slip_0;
    wire [1:0] _603;
    wire _2506;
    wire _2503;
    reg _2500;
    wire _2493;
    wire _2492;
    wire _2491;
    wire _2490;
    wire _2489;
    wire _2488;
    wire _2487;
    wire _2486;
    wire [2:0] _605;
    reg _2494;
    reg _2497;
    wire _2501;
    wire _2502;
    wire _2504;
    wire _2507;
    wire _2508;
    wire _2512;
    wire _2513;
    wire _2648;
    wire _607;
    wire _2484;
    wire _609;
    wire _2485;
    wire _2682;
    wire _2297;
    wire _2483;
    wire _2683;
    wire [1:0] _8829;
    wire _2746;
    wire _2741;
    wire _2742;
    wire _2743;
    wire _2744;
    wire _2747;
    wire [1:0] _8831;
    wire _8668;
    wire _8663;
    wire _8664;
    wire _8665;
    wire _8666;
    wire _8669;
    wire [1:0] _8838;
    wire _2733;
    wire _2728;
    wire _2729;
    wire _2730;
    wire _2731;
    wire _2734;
    wire [1:0] _8845;
    wire _3985;
    wire _3986;
    wire _3987;
    wire _3988;
    wire _3989;
    wire _3990;
    wire _3991;
    wire _3973;
    wire _3968;
    wire _3969;
    wire _3970;
    wire _3971;
    wire _3974;
    wire _3980;
    wire _3992;
    wire [1:0] _8847;
    wire [1:0] _610;
    reg [1:0] g_mode_0;
    wire _2295;
    wire _2298;
    wire _7737;
    wire _7732;
    wire _7733;
    wire _7734;
    wire _7735;
    wire _7738;
    wire _8853;
    wire _7723;
    wire _7724;
    wire _7725;
    wire _7726;
    wire _7727;
    wire _612;
    wire _7728;
    wire _7729;
    wire _7720;
    wire _7715;
    wire _7716;
    wire _7717;
    wire _7718;
    wire _7721;
    wire _7722;
    wire _7730;
    wire [2:0] _3420;
    wire [2:0] _3419;
    wire [2:0] _3418;
    wire [2:0] _3417;
    reg [2:0] f_w_tx_pin;
    wire _8848;
    wire _8849;
    wire [2:0] _8851;
    wire [2:0] f_lane_cmd;
    wire _7713;
    wire _7708;
    wire _7709;
    wire _7710;
    wire _7711;
    wire _7714;
    wire _7731;
    wire _8855;
    wire _614;
    reg _2292;
    wire _616;
    wire _2288;
    wire _618;
    wire _2289;
    wire _2293;
    wire _2299;
    wire _2304;
    wire _2309;
    wire f_pkt_tx_req0;
    wire _3154;
    wire _3155;
    wire _2267;
    wire _620;
    wire _2266;
    wire f_store_we;
    wire _2279;
    wire _2280;
    wire _2276;
    wire _2277;
    wire _2278;
    wire f_late_leaves;
    wire _2282;
    wire _2274;
    wire _2275;
    wire _2283;
    wire _2270;
    wire _2271;
    wire _2272;
    wire f_fetch_rd;
    wire _2285;
    wire _2286;
    wire _2287;
    wire _3156;
    wire _3159;
    wire _3209;
    wire f_tb_rd;
    wire _3139;
    wire _3131;
    wire _3132;
    wire _3140;
    wire f_tb_store;
    wire _3490;
    wire [1:0] _3467;
    wire [1:0] _3466;
    wire [1:0] _3465;
    wire [1:0] _3464;
    reg [1:0] _3468;
    wire _3488;
    wire _3491;
    wire [1:0] _3483;
    wire _3485;
    wire _3486;
    wire f_tb_load;
    wire [1:0] _3600;
    wire _3602;
    wire f_tb_addr;
    wire [1:0] _3596;
    wire _3598;
    wire _3413;
    wire _3412;
    wire _3411;
    wire _3410;
    reg _3414;
    wire _3481;
    wire _3479;
    wire _3477;
    wire _3480;
    wire _3482;
    wire f_tb_home;
    wire _3604;
    wire _3605;
    wire _3606;
    wire _7548;
    wire _8857;
    wire _622;
    wire [2:0] _3675;
    wire _3677;
    wire _3672;
    wire _3673;
    wire _3674;
    wire _3678;
    wire _3679;
    wire f_cmp_ptr;
    wire _8859;
    wire _7798;
    wire _7799;
    wire _8861;
    wire [5:0] _624;
    wire _3142;
    wire _3143;
    wire _3144;
    wire _3145;
    wire _3894;
    wire _8863;
    wire _625;
    reg f_tb_infl;
    wire [7:0] _8864;
    wire [7:0] _626;
    reg [7:0] f_tb_q;
    wire [7:0] _5782;
    reg [7:0] _8892;
    wire [3:0] _8882;
    wire [3:0] _8881;
    wire [7:0] _8883;
    wire [1:0] _8879;
    wire [5:0] _8878;
    wire [7:0] _8880;
    wire _8876;
    wire [6:0] _8875;
    wire [7:0] _8877;
    reg [7:0] _8884;
    wire [3:0] _8872;
    wire [3:0] _8871;
    wire [7:0] _8873;
    wire [5:0] _8869;
    wire [1:0] _8868;
    wire [7:0] _8870;
    wire [6:0] _8866;
    reg [7:0] _7061;
    wire [3:0] _7044;
    wire [7:0] _7045;
    wire [5:0] _7040;
    wire [7:0] _7041;
    wire [6:0] _7036;
    wire [7:0] _7037;
    wire _628;
    wire [1:0] _7031;
    wire [3:0] _7032;
    wire [7:0] _7033;
    wire [7:0] _7034;
    wire _7030;
    wire [7:0] _7038;
    wire _7029;
    wire [7:0] _7042;
    wire _7028;
    wire [7:0] _7046;
    wire [7:0] _7062;
    wire _8865;
    wire [7:0] _8867;
    wire [1:0] _7054;
    wire [4:0] _630;
    wire [2:0] _7051;
    wire [2:0] _7027;
    wire _7052;
    wire [1:0] _7055;
    wire [4:0] _7025;
    wire [4:0] _7024;
    wire [4:0] _7023;
    wire [4:0] _7022;
    wire [4:0] _7021;
    wire [4:0] _7020;
    wire [4:0] _7019;
    wire [39:0] _632;
    wire [4:0] _7018;
    wire [2:0] _3129;
    wire [2:0] _3128;
    wire [2:0] _3127;
    wire [2:0] _3126;
    reg [2:0] f_w_rx_pin;
    reg [4:0] _7026;
    wire [1:0] _7047;
    wire _7049;
    wire _7050;
    wire [1:0] _7056;
    reg [7:0] _8874;
    wire [1:0] _3136;
    wire [1:0] _3135;
    wire [1:0] _3134;
    wire [1:0] _3133;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    reg [7:0] _8885;
    wire [7:0] _8886;
    wire [7:0] _633;
    reg [7:0] x_o12;
    wire [7:0] _8893;
    wire [7:0] f_rx_sr;
    wire [7:0] x_v12;
    reg [7:0] _8913;
    wire [2:0] _8899;
    wire _8901;
    wire _8896;
    wire _8897;
    wire _8898;
    wire _8902;
    wire [7:0] _8903;
    wire [7:0] _8904;
    wire _8894;
    wire [7:0] _8905;
    wire [7:0] _8907;
    wire [7:0] _635;
    reg [7:0] f_cmp_o3;
    wire [7:0] x_o49;
    wire [7:0] _8914;
    wire [7:0] f_cmp_r3;
    wire [7:0] x_v49;
    reg [7:0] _8934;
    wire [2:0] _8920;
    wire _8922;
    wire _8917;
    wire _8918;
    wire _8919;
    wire _8923;
    wire [7:0] _8924;
    wire [7:0] _8925;
    wire _8915;
    wire [7:0] _8926;
    wire [7:0] _8928;
    wire [7:0] _637;
    reg [7:0] f_cmp_o2;
    wire [7:0] x_o50;
    wire [7:0] _8935;
    wire [7:0] f_cmp_r2;
    wire [7:0] x_v50;
    reg [7:0] _8955;
    wire [2:0] _8941;
    wire _8943;
    wire _8938;
    wire _8939;
    wire _8940;
    wire _8944;
    wire [7:0] _8945;
    wire [7:0] _8946;
    wire _8936;
    wire [7:0] _8947;
    wire [7:0] _8949;
    wire [7:0] _639;
    reg [7:0] f_cmp_o1;
    wire [7:0] x_o51;
    wire [7:0] _8956;
    wire [7:0] f_cmp_r1;
    wire [7:0] x_v51;
    reg [7:0] _8976;
    wire [2:0] _8962;
    wire _8964;
    wire _8959;
    wire _8960;
    wire _8961;
    wire _8965;
    wire [7:0] _8966;
    wire [7:0] _8967;
    wire _8957;
    wire [7:0] _8968;
    wire [7:0] _8970;
    wire [7:0] _641;
    reg [7:0] f_cmp_o0;
    wire [7:0] x_o52;
    wire [7:0] _8977;
    wire [7:0] f_cmp_r0;
    wire [7:0] x_v52;
    wire [2:0] _5773;
    reg [7:0] f_cmp_a;
    wire gnd;
    wire [8:0] _5790;
    wire [8:0] _5814;
    wire [8:0] _5826;
    wire [7:0] _5827;
    wire [2:0] _3670;
    reg [7:0] f_cmp_res;
    wire _5835;
    reg _8988;
    wire _8979;
    wire _8978;
    wire _8980;
    wire _8982;
    wire _643;
    reg x_o53;
    wire _8989;
    wire f_cmp_z;
    wire x_v53;
    wire _5772;
    wire f_cmp_z1;
    wire [15:0] _5770;
    wire [2:0] _5771;
    reg _5853;
    wire [5:0] _8994;
    wire [5:0] _8995;
    wire [5:0] _8996;
    wire [5:0] _8997;
    wire _8991;
    wire [5:0] _8998;
    wire _8990;
    wire [5:0] _9005;
    wire [5:0] _9007;
    wire [5:0] _645;
    reg [5:0] x_o2;
    wire [5:0] _9011;
    wire [5:0] x_v2;
    wire [99:0] _1407;
    wire [5:0] _1408;
    wire [5:0] _2146;
    wire [99:0] _1395;
    wire [5:0] _1396;
    wire [5:0] _1867;
    wire [5:0] _1654;
    wire [5:0] _1441;
    reg [5:0] _6364;
    wire _6365;
    wire _6366;
    wire [7:0] _9019;
    wire [7:0] _9017;
    wire [7:0] _9020;
    wire _9014;
    wire [7:0] _9015;
    wire _9013;
    wire [7:0] _9021;
    wire _9012;
    wire [7:0] _9022;
    wire [7:0] _9024;
    wire [7:0] _647;
    reg [7:0] x_o7;
    wire [7:0] _9031;
    wire [7:0] f_changed;
    wire [7:0] x_v7;
    wire [7:0] _771;
    wire [7:0] f_changed_all;
    wire [7:0] _1457;
    wire _1459;
    wire _1460;
    wire [7:0] f_chgmask1;
    wire _1456;
    wire _1461;
    wire [7:0] _1450;
    wire [7:0] _1448;
    wire [7:0] _650;
    reg [7:0] _707;
    reg [7:0] f_pins_s;
    wire [7:0] _1449;
    wire [7:0] _1451;
    wire _1453;
    wire [99:0] _1386;
    wire [5:0] _1387;
    wire _1389;
    wire f_valid1;
    wire _1454;
    wire _1462;
    wire _1584;
    wire _1594;
    wire _1639;
    wire _1640;
    wire _1644;
    wire _1645;
    wire f_fire1;
    wire [1:0] _1878;
    wire [1:0] f_winner;
    reg [2:0] _7210;
    wire [2:0] f_a_rst;
    wire _9032;
    wire _3230;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _9033;
    wire [15:0] _9049;
    wire [15:0] _9051;
    wire [15:0] _651;
    reg [15:0] ck0_reg;
    wire [15:0] x_o10;
    wire [15:0] _9058;
    wire [15:0] f_clk0;
    wire [15:0] x_v10;
    reg [15:0] _4476;
    wire [15:0] _4475;
    wire _4477;
    wire [1:0] _4470;
    wire _4472;
    wire _4473;
    wire _4468;
    wire _794;
    wire _791;
    wire _792;
    wire f_late;
    wire _4466;
    wire _4467;
    wire _4469;
    wire _4474;
    wire _4478;
    wire _4480;
    wire _4490;
    wire f_viol_now;
    wire [2:0] _9074;
    wire [2:0] _9077;
    wire _7795;
    wire [23:0] _3668;
    wire [23:0] _3667;
    wire [23:0] _3666;
    wire [23:0] _3665;
    wire [23:0] _3664;
    wire [23:0] _3663;
    wire [23:0] _3662;
    reg [23:0] f_cmp_op;
    wire _7793;
    wire _7796;
    wire [2:0] _9065;
    wire [2:0] _9063;
    wire _3660;
    wire f_cmp_run;
    wire [2:0] _9066;
    wire _9061;
    wire [2:0] _9067;
    wire _9060;
    wire [2:0] _9078;
    wire _9059;
    wire [2:0] _9086;
    wire [2:0] _9088;
    wire [2:0] _653;
    reg [2:0] x_o1;
    wire [2:0] _9095;
    wire [2:0] f_beat;
    wire [2:0] x_v1;
    wire _9101;
    wire f_in_compute;
    wire _9099;
    wire _9102;
    wire [127:0] _9103;
    wire _9098;
    wire [127:0] _9104;
    wire _9097;
    wire [127:0] _9107;
    wire _9096;
    wire [127:0] _9109;
    wire [127:0] _655;
    reg [127:0] x_o3;
    wire [127:0] _9113;
    wire [127:0] x_v3;
    wire [511:0] f_rec;
    wire [99:0] _751;
    wire [5:0] _752;
    wire _754;
    wire f_valid0;
    wire _762;
    wire _782;
    wire _1151;
    wire _1317;
    wire _1372;
    wire _1373;
    wire _1379;
    wire _1432;
    wire f_fire0;
    wire _1990;
    wire _1991;
    wire _2153;
    wire _9114;
    wire f_in_eval;
    wire _9115;
    wire _9116;
    wire _9123;
    wire _657;
    reg _3983;
    wire _3984;
    wire _5882;
    reg _3977;
    wire _3978;
    wire _659;
    wire _3979;
    wire f_stop_me;
    wire [1:0] _9151;
    wire [1:0] _9153;
    wire [1:0] _660;
    reg [1:0] x_o0;
    wire [1:0] _9157;
    wire [1:0] x_v0;
    wire _689;
    wire _697;
    wire _663;
    wire _6219;
    wire _6221;
    wire _9159;
    wire _9169;
    wire _664;
    reg f_sweeping;
    wire _9182;
    wire _665;
    reg f_image_valid;
    wire _667;
    wire _3617;
    wire _3644;
    wire _3647;
    wire _3652;
    wire vdd;
    wire _669;
    wire _671;
    wire _9183;
    wire _9184;
    wire _672;
    reg _1168;
    wire f_slot;
    wire _3613;
    wire _3653;
    wire f_start_ok;
    wire [7:0] _9337;
    wire [7:0] _673;
    reg [7:0] _9340;
    wire [7:0] _674;
    wire _676;
    wire [1:0] _4293;
    wire [3:0] _4294;
    wire [7:0] _4295;
    wire [7:0] _678;
    wire [7:0] _4296;
    wire [7:0] _4297;
    wire [7:0] f_pout;
    wire _4301;
    wire [23:0] _680;
    wire [2:0] _4292;
    reg _4308;
    wire [7:0] _682;
    wire _4291;
    wire _4318;
    wire [7:0] _4403;
    wire [7:0] _9342;
    assign _735 = 24'b000000000000000000000000;
    assign _738 = f_tr_first ? _735 : f_tr_gap;
    assign _739 = _733 ? _738 : _736;
    assign _1 = _739;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _736 <= _735;
        else
            _736 <= _1;
    end
    assign _2231 = { _736,
                     _713 };
    assign _2225 = _144[11:0];
    assign _2222 = _2215 < _2212;
    assign _2223 = f_s2_two & _2222;
    assign _2224 = _2223 ? _2212 : _2215;
    assign _2226 = _2224 < _2225;
    assign _2227 = _2226 ? _2225 : _2224;
    assign _2228 = _2208 ? _2224 : _2227;
    assign _2214 = 12'b000000000000;
    assign _1983 = 12'b111111111111;
    assign _1980 = _1978[11:0];
    assign _1977 = 13'b0000000000000;
    assign _1974 = 9'b000000000;
    assign _1975 = { _1974,
                     _1971 };
    assign _1976 = _1967 - _1975;
    assign _1970 = 4'b0000;
    assign _1942 = f_wt_d[3:0];
    assign _1943 = _747 ? _1942 : _1938;
    assign _2 = _1943;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1971 <= _1970;
        else
            _1971 <= _2;
    end
    assign _1972 = { _1974,
                     _1971 };
    assign _1955 = f_wt_d[17:5];
    assign _1953 = 13'b1111111111111;
    assign _1952 = _1950[12:0];
    assign _1944 = 16'b0001111111111111;
    assign _1951 = _1944 < _1950;
    assign _1954 = _1951 ? _1953 : _1952;
    assign _1956 = _747 ? _1955 : _1954;
    assign _3 = _1956;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1967 <= _1977;
        else
            _1967 <= _3;
    end
    assign _1973 = _1967 < _1972;
    assign _1978 = _1973 ? _1977 : _1976;
    assign _1964 = 13'b0111111111111;
    assign _1979 = _1964 < _1978;
    assign _1982 = _1979 ? _1983 : _1980;
    assign _1962 = 1'b0;
    assign _1959 = f_wt_d[4:4];
    assign _1957 = 16'b1111111111111111;
    assign _1958 = _1950 == _1957;
    assign _1960 = _747 ? _1959 : _1958;
    assign _4 = _1960;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1963 <= _1962;
        else
            _1963 <= _4;
    end
    assign _1984 = _1963 ? _1983 : _1982;
    assign _5 = _1984;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2215 <= _2214;
        else
            _2215 <= _5;
    end
    assign _1987 = _1950[11:0];
    assign _1985 = 16'b0000111111111111;
    assign _1986 = _1985 < _1950;
    assign _1989 = _1986 ? _1983 : _1987;
    assign _6 = _1989;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2212 <= _2214;
        else
            _2212 <= _6;
    end
    assign _2216 = _2212 < _2215;
    assign _2217 = f_s2_two & _2216;
    assign _2218 = _2217 ? _2212 : _2215;
    assign _2209 = _144[23:12];
    assign _2219 = _2209 < _2218;
    assign _2220 = _2219 ? _2209 : _2218;
    assign _2207 = 8'b00000000;
    assign _2208 = _2192 == _2207;
    assign _2221 = _2208 ? _2218 : _2220;
    assign _2205 = 8'b11111111;
    assign _2204 = _2202[7:0];
    assign _2199 = 2'b10;
    assign _2198 = 2'b01;
    assign _7 = _2185;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_s2_two <= _1962;
        else
            f_s2_two <= _7;
    end
    assign _2200 = f_s2_two ? _2199 : _2198;
    assign _2194 = 7'b0000000;
    assign _2201 = { _2194,
                     _2200 };
    assign _2192 = _144[31:24];
    assign _2193 = { gnd,
                     _2192 };
    assign _2202 = _2193 + _2201;
    assign _2203 = _2202[8:8];
    assign _2206 = _2203 ? _2205 : _2204;
    assign _2229 = { _2206,
                     _2221,
                     _2228 };
    assign _9 = host_cov_wdata;
    assign _2230 = f_s2_v ? _2229 : _9;
    assign _2232 = f_tw_v ? _2231 : _2230;
    assign _2247 = f_s2_v | f_host_cov_we;
    assign _2248 = _2247 | f_tw_v;
    assign _2252 = ~ f_tw_v;
    assign _2245 = ~ f_sweeping;
    assign _2240 = ~ f_tw_v;
    assign _2238 = ~ f_wt_v;
    assign _2236 = ~ f_s1_v;
    assign _2234 = ~ f_s2_v;
    assign _2233 = _95 & _697;
    assign _2235 = _2233 & _2234;
    assign _2237 = _2235 & _2236;
    assign _2239 = _2237 & _2238;
    assign _2241 = _2239 & _2240;
    assign f_host_cov_we = _2241 & _2245;
    assign _2250 = ~ f_host_cov_we;
    assign _2249 = ~ f_s2_v;
    assign _2251 = _2249 & _2250;
    assign _2253 = _2251 & _2252;
    assign _13 = _2256;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2264 <= _2207;
        else
            _2264 <= _13;
    end
    assign _14 = f_s1_addr;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_s2_addr <= _2207;
        else
            f_s2_addr <= _14;
    end
    assign _16 = host_cov_addr;
    assign _2257 = f_s1_v ? f_s1_addr : _16;
    assign _2261 = f_s2_v ? f_s2_addr : _2257;
    assign _2265 = f_tw_v ? _2264 : _2261;
    assign _2478 = _2470 & _2468;
    assign _2477 = _2470 & _2466;
    assign _2476 = _2470 & _2464;
    assign _2475 = _2470 & _2462;
    assign _2474 = _2470 & _2459;
    assign _2473 = _2470 & _2456;
    assign _2472 = _2470 & _2452;
    assign _2470 = ~ _2443;
    assign _2471 = _2470 & _2448;
    assign _2468 = _2461 & _2458;
    assign _2469 = _2443 & _2468;
    assign _2466 = _2461 & _2455;
    assign _2467 = _2443 & _2466;
    assign _2464 = _2461 & _2451;
    assign _2465 = _2443 & _2464;
    assign _2461 = ~ _2444;
    assign _2462 = _2461 & _2447;
    assign _2463 = _2443 & _2462;
    assign _2458 = _2454 & _2450;
    assign _2459 = _2444 & _2458;
    assign _2460 = _2443 & _2459;
    assign _2454 = ~ _2445;
    assign _2455 = _2454 & _2446;
    assign _2456 = _2444 & _2455;
    assign _2457 = _2443 & _2456;
    assign _2450 = ~ _2446;
    assign _2451 = _2445 & _2450;
    assign _2452 = _2444 & _2451;
    assign _2453 = _2443 & _2452;
    assign _2446 = _2442[0:0];
    assign _2445 = _2442[1:1];
    assign _2447 = _2445 & _2446;
    assign _2444 = _2442[2:2];
    assign _2448 = _2444 & _2447;
    assign _2441 = _33[3:0];
    assign _2440 = _2439[3:0];
    assign _2442 = f_store_we ? _2441 : _2440;
    assign _2443 = _2442[3:3];
    assign _2449 = _2443 & _2448;
    assign _2479 = { _2449,
                     _2453,
                     _2457,
                     _2460,
                     _2463,
                     _2465,
                     _2467,
                     _2469,
                     _2471,
                     _2472,
                     _2473,
                     _2474,
                     _2475,
                     _2476,
                     _2477,
                     _2478 };
    assign _20 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _2805 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2805;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_pkt_wd0 <= _2207;
        else
            f_pkt_wd0 <= _22;
    end
    assign f_pkt_pd1 = g_byte;
    assign _3125 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _3125;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_pkt_wd1 <= _2207;
        else
            f_pkt_wd1 <= _24;
    end
    assign _3166 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _25 = _3166;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_w <= _2207;
        else
            f_tb_w <= _25;
    end
    assign _27 = host_pkt_wdata;
    assign _3179 = _3175 ? _27 : _3178;
    assign _28 = _3179;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3178 <= _2207;
        else
            _3178 <= _28;
    end
    assign _3180 = f_tb_wv ? f_tb_w : _3178;
    assign _3181 = f_pkt_g1 ? f_pkt_wd1 : _3180;
    assign _3182 = f_pkt_g0 ? f_pkt_wd0 : _3181;
    assign _3183 = f_store_we ? _20 : _3182;
    assign _3184 = { _3183,
                     _3183 };
    assign _3185 = { _3184,
                     _3184 };
    assign _3186 = { _3185,
                     _3185 };
    assign _3187 = { _3186,
                     _3186 };
    assign _3205 = f_store_we | _3204;
    assign _3203 = f_pkt_gh & _3202;
    assign _3189 = f_pkt_g1 & _2379;
    assign _3188 = f_pkt_g0 & _2333;
    assign _3190 = _3188 | _3189;
    assign _3191 = _3190 | f_tb_wr;
    assign _3204 = _3191 | _3203;
    assign _3213 = ~ _3204;
    assign _3207 = f_pkt_g0 | f_pkt_g1;
    assign _3211 = _3207 | f_tb_rd;
    assign _3212 = _3211 | f_pkt_gh;
    assign _3214 = _3212 & _3213;
    assign _3206 = f_fetch_rd | f_sweeping;
    assign _3215 = _3206 | _3214;
    assign _3226 = f_beat[0:0];
    assign _3224 = f_beat[1:1];
    assign _3225 = _3224 ? _2176 : _2168;
    assign _3227 = { _3225,
                     _3226 };
    assign _3222 = f_sw_cnt[11:4];
    assign _33 = host_rec_waddr;
    assign _3217 = _33[11:4];
    assign _3216 = _2439[11:4];
    assign _3218 = f_store_we ? _3217 : _3216;
    assign _3223 = f_sweeping ? _3222 : _3218;
    assign _3228 = f_fetch_rd ? _3227 : _3223;
    assign _3835 = 3'b000;
    assign _3836 = { f_slot,
                     _3835 };
    assign _3833 = 3'b001;
    assign _3834 = { f_slot,
                     _3833 };
    assign _3837 = _3463 ? _3836 : _3834;
    assign _3830 = 3'b010;
    assign _3831 = { f_slot,
                     _3830 };
    assign _3828 = 3'b011;
    assign _3829 = { f_slot,
                     _3828 };
    assign _3832 = _3519 ? _3831 : _3829;
    assign _3838 = _3497 ? _3837 : _3832;
    assign _3824 = 3'b100;
    assign _3825 = { f_slot,
                     _3824 };
    assign _3822 = 3'b101;
    assign _3823 = { f_slot,
                     _3822 };
    assign _3826 = _3595 ? _3825 : _3823;
    assign _3818 = _624[2:2];
    assign _3820 = { _3818,
                     _3833 };
    assign _3815 = _624[2:2];
    assign _3817 = { _3815,
                     _3830 };
    assign _3821 = _3733 ? _3820 : _3817;
    assign _3827 = _3704 ? _3826 : _3821;
    assign _3839 = _3566 ? _3838 : _3827;
    assign _3811 = _624[3:3];
    assign _3813 = { _3811,
                     _3833 };
    assign _3808 = _624[3:3];
    assign _3810 = { _3808,
                     _3830 };
    assign _3814 = _3781 ? _3813 : _3810;
    assign _3840 = _3752 ? _3839 : _3814;
    assign _3841 = _3804 ? _3840 : _3807;
    assign _3843 = _101 ? _1970 : _3841;
    assign _35 = _3843;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3807 <= _1970;
        else
            _3807 <= _35;
    end
    assign _3844 = 1'b1;
    assign _3803 = ~ _3802;
    assign _3791 = _624[3:3];
    assign _3790 = _624[0:0];
    assign _3792 = _3790 ^ _3791;
    assign _3793 = _676 & _3792;
    assign _3794 = ~ _3793;
    assign _3786 = _624[3:3];
    assign _3785 = _624[1:1];
    assign _3787 = _3785 ^ _3786;
    assign _3788 = _676 & _3787;
    assign _3789 = ~ _3788;
    assign _3795 = _552 ? _3794 : _3789;
    assign _3796 = ~ _3795;
    assign _3782 = _532 & _548;
    assign _3783 = ~ _3782;
    assign _3784 = _3114 & _3783;
    assign _3797 = _3784 & _3796;
    assign _3776 = _624[3:3];
    assign _3775 = _624[0:0];
    assign _3777 = _3775 ^ _3776;
    assign _3778 = _676 & _3777;
    assign _3779 = ~ _3778;
    assign _3780 = ~ _3779;
    assign _3771 = ~ _548;
    assign _3772 = _532 & _3771;
    assign _3773 = ~ _3772;
    assign _3774 = _3770 & _3773;
    assign _3781 = _3774 & _3780;
    assign _3798 = _3781 | _3797;
    assign _3743 = _624[2:2];
    assign _3742 = _624[0:0];
    assign _3744 = _3742 ^ _3743;
    assign _3745 = _676 & _3744;
    assign _3746 = ~ _3745;
    assign _3738 = _624[2:2];
    assign _3737 = _624[1:1];
    assign _3739 = _3737 ^ _3738;
    assign _3740 = _676 & _3739;
    assign _3741 = ~ _3740;
    assign _3747 = _552 ? _3746 : _3741;
    assign _3748 = ~ _3747;
    assign _3734 = _618 & _616;
    assign _3735 = ~ _3734;
    assign _3736 = _2794 & _3735;
    assign _3749 = _3736 & _3748;
    assign _3728 = _624[2:2];
    assign _3727 = _624[0:0];
    assign _3729 = _3727 ^ _3728;
    assign _3730 = _676 & _3729;
    assign _3731 = ~ _3730;
    assign _3732 = ~ _3731;
    assign _3723 = ~ _616;
    assign _3724 = _618 & _3723;
    assign _3725 = ~ _3724;
    assign _3726 = _3722 & _3725;
    assign _3733 = _3726 & _3732;
    assign _3750 = _3733 | _3749;
    assign _3702 = ~ _3145;
    assign _3608 = 2'b11;
    assign _3609 = _3468 == _3608;
    assign _3607 = f_tb_home | f_tb_addr;
    assign _3610 = _3607 & _3609;
    assign _3611 = ~ _3610;
    assign _3612 = _3606 & _3611;
    assign _3680 = _3612 | _3679;
    assign _3701 = _3680 | _3700;
    assign _3703 = _3701 & _3702;
    assign _3589 = _624[3:3];
    assign _3590 = _3589 ^ f_slot;
    assign _3591 = _676 & _3590;
    assign _3592 = ~ _3591;
    assign _3593 = ~ _3592;
    assign _3586 = 3'b111;
    assign _3587 = f_lane_cmd == _3586;
    assign _3588 = _2153 & _3587;
    assign _3594 = _3588 & _3593;
    assign _3579 = _624[3:3];
    assign _3580 = _3579 ^ f_slot;
    assign _3581 = _676 & _3580;
    assign _3582 = ~ _3581;
    assign _3583 = ~ _3582;
    assign _3576 = 3'b110;
    assign _3577 = f_lane_cmd == _3576;
    assign _3578 = _2153 & _3577;
    assign _3584 = _3578 & _3583;
    assign _3570 = _624[3:3];
    assign _3571 = _3570 ^ f_slot;
    assign _3572 = _676 & _3571;
    assign _3573 = ~ _3572;
    assign _3574 = ~ _3573;
    assign _3568 = f_lane_cmd == _3822;
    assign _3569 = _2153 & _3568;
    assign _3575 = _3569 & _3574;
    assign _3585 = _3575 | _3584;
    assign _3595 = _3585 | _3594;
    assign _3704 = _3595 | _3703;
    assign _3751 = _3704 | _3750;
    assign _3557 = _624[2:2];
    assign _3558 = _3557 ^ f_slot;
    assign _3559 = _676 & _3558;
    assign _3560 = ~ _3559;
    assign _3561 = ~ _3560;
    assign _3555 = f_lane_cmd == _3828;
    assign _3556 = _2153 & _3555;
    assign _3562 = _3556 & _3561;
    assign _3547 = _624[2:2];
    assign _3548 = _3547 ^ f_slot;
    assign _3549 = _676 & _3548;
    assign _3550 = ~ _3549;
    assign _3551 = ~ _3550;
    assign _3545 = f_lane_cmd == _3830;
    assign _3546 = _2153 & _3545;
    assign _3552 = _3546 & _3551;
    assign _3538 = _624[2:2];
    assign _3539 = _3538 ^ f_slot;
    assign _3540 = _676 & _3539;
    assign _3541 = ~ _3540;
    assign _3542 = ~ _3541;
    assign _3536 = f_lane_cmd == _3833;
    assign _3537 = _2153 & _3536;
    assign _3543 = _3537 & _3542;
    assign _3553 = _3543 | _3552;
    assign _3563 = _3553 | _3562;
    assign _3529 = _624[2:2];
    assign _3530 = _3529 ^ f_slot;
    assign _3531 = _676 & _3530;
    assign _3532 = ~ _3531;
    assign _3533 = ~ _3532;
    assign _3523 = _624[3:3];
    assign _3524 = _3523 ^ f_slot;
    assign _3525 = _676 & _3524;
    assign _3526 = ~ _3525;
    assign _3527 = ~ _3526;
    assign _3521 = f_lane_cmd == _3824;
    assign _3522 = _2153 & _3521;
    assign _3528 = _3522 & _3527;
    assign _3534 = _3528 & _3533;
    assign _3564 = _3534 | _3563;
    assign _3517 = _254 == _2198;
    assign _3518 = ~ _3517;
    assign _3514 = ~ _1180;
    assign _3515 = _3513 & _3514;
    assign _3519 = _3515 & _3518;
    assign _3565 = _3519 | _3564;
    assign _3495 = ~ _1172;
    assign _3493 = ~ f_tb_load;
    assign _3476 = f_act_en & _3475;
    assign _3494 = _3476 & _3493;
    assign _3496 = _3494 & _3495;
    assign _3458 = ~ _3457;
    assign _3448 = _3408 | _3447;
    assign _3459 = _3448 & _3458;
    assign _3461 = _3459 == _2207;
    assign _3462 = ~ _3461;
    assign _3236 = f_act_en & f_drive;
    assign _3463 = _3236 & _3462;
    assign _3497 = _3463 | _3496;
    assign _3566 = _3497 | _3565;
    assign _3752 = _3566 | _3751;
    assign _3799 = _3752 | _3798;
    assign _3804 = _3799 & _3803;
    assign _3845 = _3804 ? _3844 : _3802;
    assign _3847 = _101 ? _1962 : _3845;
    assign _37 = _3847;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3802 <= _1962;
        else
            _3802 <= _37;
    end
    assign _3854 = f_slot ? x_v2 : x_o2;
    assign _3848 = { _676,
                     _676 };
    assign _3849 = { _3848,
                     _3848 };
    assign _3850 = { _3849,
                     _3848 };
    assign _3855 = _3850 & _3854;
    assign _3859 = f_slot ? x_v0 : x_o0;
    assign _3861 = _3859 == _3608;
    assign _3856 = f_slot ? x_v0 : x_o0;
    assign _3858 = _3856 == _2198;
    assign _3862 = _3858 | _3861;
    assign _3863 = _676 & _3862;
    assign _3883 = f_slot ? x_v6 : x_o6;
    assign _3879 = f_slot ? x_v5 : x_o5;
    assign _3875 = f_slot ? x_v4 : x_o4;
    assign _3871 = f_slot ? x_v3 : x_o3;
    assign _3884 = { _3871,
                     _3875,
                     _3879,
                     _3883 };
    assign _3885 = _3884[51:51];
    assign _3864 = f_slot ? x_v0 : x_o0;
    assign _3866 = _3864 == _2199;
    assign _3867 = _676 & _3866;
    assign _3886 = _3867 & _3885;
    assign _3887 = _676 & _132;
    assign _3889 = 2'b00;
    assign _3888 = f_slot ? x_v0 : x_o0;
    assign _3890 = _3888 == _3889;
    assign _3891 = ~ _3890;
    assign _3892 = _676 & _3891;
    assign _3893 = ~ _697;
    assign _3904 = 4'b0001;
    assign _3905 = _3899 + _3904;
    assign _3900 = 4'b1111;
    assign _3901 = _3899 == _3900;
    assign _3902 = ~ _3901;
    assign _3903 = f_tb_lost & _3902;
    assign _3906 = _3903 ? _3905 : _3899;
    assign _3908 = _3894 ? _1970 : _3906;
    assign _45 = _3908;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3899 <= _1970;
        else
            _3899 <= _45;
    end
    assign _3895 = ~ f_tb_acc;
    assign f_tb_lost = _3148 & _3895;
    assign _3915 = ~ f_tb_ok;
    assign _3696 = _3670 == _3586;
    assign _3697 = ~ _3696;
    assign _3693 = ~ _3692;
    assign _3689 = f_cmp_op[12:10];
    assign _3691 = _3689 == _3822;
    assign _3694 = _3691 & _3693;
    assign _3698 = _3694 & _3697;
    assign _3686 = _3670 == _3576;
    assign _3687 = ~ _3686;
    assign _3682 = f_cmp_op[9:7];
    assign _3684 = _3682 == _3822;
    assign _3688 = _3684 & _3687;
    assign _3699 = _3688 | _3698;
    assign _3681 = f_cmp_run & _622;
    assign _3700 = _3681 & _3699;
    assign f_cmp_tbl = _3700 & _3145;
    assign _3909 = f_tb_load & _3145;
    assign _3911 = _3909 | f_cmp_tbl;
    assign _3916 = _3911 & _3915;
    assign _3917 = _3916 | f_tb_lost;
    assign _3922 = _3917 ? _3844 : _3920;
    assign _3924 = _3894 ? _1962 : _3922;
    assign _47 = _3924;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3920 <= _1962;
        else
            _3920 <= _47;
    end
    assign _3929 = tr_full ? _3844 : _3927;
    assign _3930 = _733 ? _3929 : _3927;
    assign _3932 = _3653 ? _1962 : _3930;
    assign _49 = _3932;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3927 <= _1962;
        else
            _3927 <= _49;
    end
    assign _3939 = f_slot ? x_o16 : x_v16;
    assign _3940 = { _2363,
                     _2312 };
    assign _3967 = _3943 ? _3966 : _3946;
    assign _60 = _3967;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3946 <= _2207;
        else
            _3946 <= _60;
    end
    assign _4043 = _4041 ? _3833 : _4014;
    assign _4013 = f_lane0_out ? _3824 : _3830;
    assign _4014 = _4007 ? _4013 : _4010;
    assign _4044 = _2683 ? _4043 : _4014;
    assign _4046 = _2734 ? _3835 : _4044;
    assign _4048 = _3992 ? _3835 : _4046;
    assign _63 = _4048;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4010 <= _3835;
        else
            _4010 <= _63;
    end
    assign _4122 = { _1227,
                     _1235,
                     _1243,
                     _1251,
                     gnd,
                     _4010 };
    assign _4115 = _4113 ? _3833 : _4086;
    assign _4085 = f_lane1_out ? _3824 : _3830;
    assign _4086 = _4079 ? _4085 : _4082;
    assign _4116 = _3003 ? _4115 : _4086;
    assign _4118 = _3054 ? _3835 : _4116;
    assign _4120 = _4064 ? _3835 : _4118;
    assign _64 = _4120;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4082 <= _3835;
        else
            _4082 <= _64;
    end
    assign _4121 = { _1261,
                     _1269,
                     _1287,
                     _1304,
                     gnd,
                     _4082 };
    assign _4123 = { _4121,
                     _4122 };
    assign _4163 = 8'b00000001;
    assign _4164 = _4158 + _4163;
    assign _4160 = _4158 == _2205;
    assign _4161 = ~ _4160;
    assign _4152 = ~ g_rx_push_0;
    assign _4149 = _2784 == _3835;
    assign _4150 = ~ _4149;
    assign _4146 = _2297 | _1227;
    assign _4143 = ~ _2747;
    assign _4144 = _3992 & _4143;
    assign _4145 = _4144 & _616;
    assign _4147 = _4145 & _4146;
    assign _4151 = _4147 & _4150;
    assign _4153 = _4151 & _4152;
    assign _4142 = _4138 & _4141;
    assign _4154 = _4142 | _4153;
    assign _4155 = _4154 | _124;
    assign _4162 = _4155 & _4161;
    assign _4165 = _4162 ? _4164 : _4158;
    assign _4167 = _71 ? _2207 : _4165;
    assign _66 = _4167;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4158 <= _2207;
        else
            _4158 <= _66;
    end
    assign _4215 = _4209 + _4163;
    assign _4211 = _4209 == _2205;
    assign _4212 = ~ _4211;
    assign _4203 = ~ g_rx_push;
    assign _4200 = _3104 == _3835;
    assign _4201 = ~ _4200;
    assign _4197 = _2348 | _1261;
    assign _4194 = ~ _3067;
    assign _4195 = _4064 & _4194;
    assign _4196 = _4195 & _548;
    assign _4198 = _4196 & _4197;
    assign _4202 = _4198 & _4201;
    assign _4204 = _4202 & _4203;
    assign _4141 = _552 ? _4140 : _1176;
    assign _4192 = _4189 & _4141;
    assign _4193 = _4191 | _4192;
    assign _4205 = _4193 | _4204;
    assign _4206 = _4205 | _123;
    assign _4213 = _4206 & _4212;
    assign _4216 = _4213 ? _4215 : _4209;
    assign _4218 = _71 ? _2207 : _4216;
    assign _67 = _4218;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4209 <= _2207;
        else
            _4209 <= _67;
    end
    assign _4245 = _4239 + _4163;
    assign _4241 = _4239 == _2205;
    assign _4242 = ~ _4241;
    assign _4235 = _4232 & _1176;
    assign _4236 = _4234 | _4235;
    assign _4243 = _4236 & _4242;
    assign _4246 = _4243 ? _4245 : _4239;
    assign _4248 = _71 ? _2207 : _4246;
    assign _68 = _4248;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4239 <= _2207;
        else
            _4239 <= _68;
    end
    assign _4260 = _4254 + _4163;
    assign _4256 = _4254 == _2205;
    assign _4257 = ~ _4256;
    assign _4258 = _4251 & _4257;
    assign _4261 = _4258 ? _4260 : _4254;
    assign _4263 = _71 ? _2207 : _4261;
    assign _69 = _4263;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4254 <= _2207;
        else
            _4254 <= _69;
    end
    assign _4286 = _4280 + _4163;
    assign _4282 = _4280 == _2205;
    assign _4283 = ~ _4282;
    assign _4277 = f_cov_drop | _4276;
    assign _4284 = _4277 & _4283;
    assign _4287 = _4284 ? _4286 : _4280;
    assign _71 = host_drop_clear;
    assign _4289 = _71 ? _2207 : _4287;
    assign _72 = _4289;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4280 <= _2207;
        else
            _4280 <= _72;
    end
    assign _4290 = { _4280,
                     _4254,
                     _4239,
                     _4209,
                     _4158 };
    assign _4451 = _205 == _2207;
    assign _4452 = ~ _4451;
    assign _4449 = _254 == _2198;
    assign _4453 = _4449 & _4452;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4443 <= _2207;
        else
            _4443 <= _210;
    end
    assign _4434 = _210 & _74;
    assign _4435 = ~ _4434;
    assign _4436 = f_poe & _4435;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4439 <= _2207;
        else
            _4439 <= _4436;
    end
    assign _4421 = ~ _210;
    assign _74 = _4403;
    assign _4422 = _74 & _4421;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4425 <= _2207;
        else
            _4425 <= _4422;
    end
    assign _4440 = _4425 & _4439;
    assign _4444 = _4440 & _4443;
    assign _4446 = _4444 == _2207;
    assign _4447 = ~ _4446;
    assign _4418 = _3824 < f_beat;
    assign _4419 = f_in_fetch & _4418;
    assign _4415 = f_beat == _3586;
    assign _4416 = f_in_compute & _4415;
    assign _4420 = _4416 | _4419;
    assign _4411 = f_rx_used < f_rx_rc;
    assign _4409 = 5'b10000;
    assign _4410 = _4409 < f_rx_used;
    assign _4412 = _4410 | _4411;
    assign _4408 = _4409 < _554;
    assign _4413 = _4408 | _4412;
    assign f_trip_now = { _4413,
                          _4420,
                          _4447,
                          _4453 };
    assign _4455 = trip_r | f_trip_now;
    assign _4457 = _101 ? _1970 : _4455;
    assign _75 = _4457;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            trip_r <= _1970;
        else
            trip_r <= _75;
    end
    assign _4497 = 32'b00000000000000000000000000000000;
    assign _4675 = 32'b00000000010000000000000000000111;
    assign _4673 = _4669[31:31];
    assign _4676 = _4673 ? _4675 : _4497;
    assign _4665 = _4661[31:31];
    assign _4668 = _4665 ? _4675 : _4497;
    assign _4657 = _4653[31:31];
    assign _4660 = _4657 ? _4675 : _4497;
    assign _4649 = _4645[31:31];
    assign _4652 = _4649 ? _4675 : _4497;
    assign _4641 = _4637[31:31];
    assign _4644 = _4641 ? _4675 : _4497;
    assign _4633 = _4629[31:31];
    assign _4636 = _4633 ? _4675 : _4497;
    assign _4625 = _4621[31:31];
    assign _4628 = _4625 ? _4675 : _4497;
    assign _4617 = _4613[31:31];
    assign _4620 = _4617 ? _4675 : _4497;
    assign _4609 = _4605[31:31];
    assign _4612 = _4609 ? _4675 : _4497;
    assign _4601 = _4597[31:31];
    assign _4604 = _4601 ? _4675 : _4497;
    assign _4593 = _4589[31:31];
    assign _4596 = _4593 ? _4675 : _4497;
    assign _4585 = _4581[31:31];
    assign _4588 = _4585 ? _4675 : _4497;
    assign _4577 = _4573[31:31];
    assign _4580 = _4577 ? _4675 : _4497;
    assign _4569 = _4565[31:31];
    assign _4572 = _4569 ? _4675 : _4497;
    assign _4561 = _4557[31:31];
    assign _4564 = _4561 ? _4675 : _4497;
    assign _4553 = _4549[31:31];
    assign _4556 = _4553 ? _4675 : _4497;
    assign _4545 = _4541[31:31];
    assign _4548 = _4545 ? _4675 : _4497;
    assign _4537 = _4533[31:31];
    assign _4540 = _4537 ? _4675 : _4497;
    assign _4529 = _4525[31:31];
    assign _4532 = _4529 ? _4675 : _4497;
    assign _4521 = _4517[31:31];
    assign _4524 = _4521 ? _4675 : _4497;
    assign _4513 = _181[7:0];
    assign _4512 = _181[15:10];
    assign _4510 = { _4465,
                     _4465 };
    assign _4511 = _4509 & _4510;
    assign _4514 = { _4465,
                     _4494,
                     _4504,
                     _4511,
                     _4512,
                     _4513 };
    assign _4516 = { _4514,
                     _2214 };
    assign _4517 = _4498 ^ _4516;
    assign _4518 = _4517[30:0];
    assign _4520 = { _4518,
                     _1962 };
    assign _4525 = _4520 ^ _4524;
    assign _4526 = _4525[30:0];
    assign _4528 = { _4526,
                     _1962 };
    assign _4533 = _4528 ^ _4532;
    assign _4534 = _4533[30:0];
    assign _4536 = { _4534,
                     _1962 };
    assign _4541 = _4536 ^ _4540;
    assign _4542 = _4541[30:0];
    assign _4544 = { _4542,
                     _1962 };
    assign _4549 = _4544 ^ _4548;
    assign _4550 = _4549[30:0];
    assign _4552 = { _4550,
                     _1962 };
    assign _4557 = _4552 ^ _4556;
    assign _4558 = _4557[30:0];
    assign _4560 = { _4558,
                     _1962 };
    assign _4565 = _4560 ^ _4564;
    assign _4566 = _4565[30:0];
    assign _4568 = { _4566,
                     _1962 };
    assign _4573 = _4568 ^ _4572;
    assign _4574 = _4573[30:0];
    assign _4576 = { _4574,
                     _1962 };
    assign _4581 = _4576 ^ _4580;
    assign _4582 = _4581[30:0];
    assign _4584 = { _4582,
                     _1962 };
    assign _4589 = _4584 ^ _4588;
    assign _4590 = _4589[30:0];
    assign _4592 = { _4590,
                     _1962 };
    assign _4597 = _4592 ^ _4596;
    assign _4598 = _4597[30:0];
    assign _4600 = { _4598,
                     _1962 };
    assign _4605 = _4600 ^ _4604;
    assign _4606 = _4605[30:0];
    assign _4608 = { _4606,
                     _1962 };
    assign _4613 = _4608 ^ _4612;
    assign _4614 = _4613[30:0];
    assign _4616 = { _4614,
                     _1962 };
    assign _4621 = _4616 ^ _4620;
    assign _4622 = _4621[30:0];
    assign _4624 = { _4622,
                     _1962 };
    assign _4629 = _4624 ^ _4628;
    assign _4630 = _4629[30:0];
    assign _4632 = { _4630,
                     _1962 };
    assign _4637 = _4632 ^ _4636;
    assign _4638 = _4637[30:0];
    assign _4640 = { _4638,
                     _1962 };
    assign _4645 = _4640 ^ _4644;
    assign _4646 = _4645[30:0];
    assign _4648 = { _4646,
                     _1962 };
    assign _4653 = _4648 ^ _4652;
    assign _4654 = _4653[30:0];
    assign _4656 = { _4654,
                     _1962 };
    assign _4661 = _4656 ^ _4660;
    assign _4662 = _4661[30:0];
    assign _4664 = { _4662,
                     _1962 };
    assign _4669 = _4664 ^ _4668;
    assign _4670 = _4669[30:0];
    assign _4672 = { _4670,
                     _1962 };
    assign _4677 = _4672 ^ _4676;
    assign _4495 = _4465 | _4494;
    assign _4678 = _4495 ? _4677 : _4498;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4460 <= _1962;
        else
            _4460 <= f_start_ok;
    end
    assign _4461 = f_start_ok | _4460;
    assign _4680 = _4461 ? _4497 : _4678;
    assign _77 = _4680;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4498 <= _4497;
        else
            _4498 <= _77;
    end
    assign _3758 = _3088 & _3757;
    assign _3770 = _3758 & _3769;
    assign _3710 = _2768 & _3709;
    assign _3722 = _3710 & _3721;
    assign _4686 = _3722 | _3770;
    assign _4685 = _4684 & f_tx_empty;
    assign _4687 = _4685 | _4686;
    assign _4692 = _4687 ? _3844 : _4690;
    assign _4694 = _101 ? _1962 : _4692;
    assign _79 = _4694;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4690 <= _1962;
        else
            _4690 <= _79;
    end
    assign _4710 = _4684 & _4709;
    assign _4715 = _4710 ? _3844 : _4713;
    assign _4717 = _101 ? _1962 : _4715;
    assign _81 = _4717;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4713 <= _1962;
        else
            _4713 <= _81;
    end
    assign _4718 = { _2349,
                     _2298 };
    assign _4786 = _4782 ? _4774 : _4785;
    assign _4788 = _101 ? _3835 : _4786;
    assign _86 = _4788;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4785 <= _3835;
        else
            _4785 <= _86;
    end
    assign _4781 = ~ _4780;
    assign _4771 = _4726 ? _3833 : _3830;
    assign _4768 = _4743 ? _3828 : _3824;
    assign _4772 = _4738 ? _4771 : _4768;
    assign _4764 = _4755 ? _3822 : _3576;
    assign _4765 = _4757 ? _4764 : _3586;
    assign _4773 = _4751 ? _4772 : _4765;
    assign _4756 = _359 & _552;
    assign _4752 = _620 | _95;
    assign _4753 = _4752 | _93;
    assign _4754 = _4753 | _398;
    assign _4755 = f_sweeping & _4754;
    assign _4757 = _4755 | _4756;
    assign _4758 = _4757 | _3171;
    assign _4745 = _226 & _224;
    assign _4746 = ~ _4745;
    assign _4744 = f_image_valid & _3643;
    assign _4747 = _4744 & _4746;
    assign _4748 = ~ _4747;
    assign _4749 = _667 & _4748;
    assign _4741 = _89[1:1];
    assign _4742 = _4741 & _2349;
    assign _89 = host_lane_we;
    assign _4739 = _89[0:0];
    assign _4740 = _4739 & _2298;
    assign _4743 = _4740 | _4742;
    assign _4750 = _4743 | _4749;
    assign _90 = _733;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tw_v <= _1962;
        else
            f_tw_v <= _90;
    end
    assign _4735 = _95 | _93;
    assign _4736 = _4735 & f_tw_v;
    assign _91 = f_s1_v;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_s2_v <= _1962;
        else
            f_s2_v <= _91;
    end
    assign _4731 = f_s1_v | f_s2_v;
    assign _4732 = _4731 | f_wt_v;
    assign _4730 = _95 & _697;
    assign _4733 = _4730 & _4732;
    assign _4728 = ~ _697;
    assign _93 = host_cov_re;
    assign _95 = host_cov_we;
    assign _4727 = _95 | _93;
    assign _4729 = _4727 & _4728;
    assign _4734 = _4729 | _4733;
    assign _4737 = _4734 | _4736;
    assign _4725 = ~ _697;
    assign _97 = host_two_we;
    assign _99 = host_tbl_we;
    assign _4719 = _620 | _486;
    assign _4720 = _4719 | _484;
    assign _4721 = _4720 | _482;
    assign _4722 = _4721 | _480;
    assign _4723 = _4722 | _99;
    assign _4724 = _4723 | _97;
    assign _4726 = _4724 & _4725;
    assign _4738 = _4726 | _4737;
    assign _4751 = _4738 | _4750;
    assign _4759 = _4751 | _4758;
    assign _4774 = _4759 ? _4773 : _3835;
    assign _4776 = _4774 == _3835;
    assign _4777 = ~ _4776;
    assign _4782 = _4777 & _4781;
    assign _4790 = _4782 ? _3844 : _4780;
    assign _101 = host_err_clear;
    assign _4792 = _101 ? _1962 : _4790;
    assign _102 = _4792;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4780 <= _1962;
        else
            _4780 <= _102;
    end
    assign _4839 = _3653 ? _1962 : _4837;
    assign _4275 = ~ _106;
    assign _4794 = _2256 + _4163;
    assign _4795 = _733 ? _4794 : _2256;
    assign _4797 = _3653 ? _2207 : _4795;
    assign _104 = _4797;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2256 <= _2207;
        else
            _2256 <= _104;
    end
    assign _4804 = _2256 == _2205;
    assign _4806 = _4804 ? _3844 : tr_full;
    assign _106 = host_trace_wrap;
    assign _731 = ~ tr_full;
    assign _732 = _731 | _106;
    assign _724 = 24'b111111111111111111111111;
    assign _4800 = 24'b000000000000000000000001;
    assign _4799 = f_tr_gap + _4800;
    assign _4801 = _727 ? _4800 : _4799;
    assign _4802 = _699 ? _4801 : f_tr_gap;
    assign _107 = _4802;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tr_gap <= _735;
        else
            f_tr_gap <= _107;
    end
    assign _725 = f_tr_gap == _724;
    assign _720 = f_tr_first | _719;
    assign _726 = _720 | _725;
    assign _727 = _699 & _726;
    assign _733 = _727 & _732;
    assign _4807 = _733 ? _4806 : tr_full;
    assign _4809 = _3653 ? _1962 : _4807;
    assign _108 = _4809;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            tr_full <= _1962;
        else
            tr_full <= _108;
    end
    assign _110 = host_trace_mask;
    assign _714 = f_pins_s ^ _713;
    assign _715 = _714 & _110;
    assign _717 = _715 == _2207;
    assign _718 = ~ _717;
    assign _4811 = _699 ? _1962 : f_tr_first;
    assign _4813 = _3653 ? _3844 : _4811;
    assign _111 = _4813;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tr_first <= _1962;
        else
            f_tr_first <= _111;
    end
    assign _703 = ~ f_tr_first;
    assign _698 = ~ _697;
    assign _699 = f_tr_on & _698;
    assign _704 = _699 & _703;
    assign _719 = _704 & _718;
    assign _4274 = _719 & tr_full;
    assign _4276 = _4274 & _4275;
    assign _4272 = ~ _4271;
    assign _4266 = f_s1_v | f_wt_v;
    assign _1940 = 26'b00000000000000000000000000;
    assign _1935 = ~ f_in_compute;
    assign _1936 = { _1935,
                     _1935 };
    assign _1937 = { _1936,
                     _1936 };
    always @* begin
        case (f_winner)
        0:
            _1932 = f_adjage0;
        1:
            _1932 = f_adjage1;
        2:
            _1932 = f_adjage2;
        default:
            _1932 = f_adjage3;
        endcase
    end
    assign _1938 = _1932 & _1937;
    assign _4820 = _1950 == _1957;
    assign _4816 = _1950[12:0];
    assign _1947 = ~ f_in_compute;
    assign _1948 = { _1947,
                     _1947 };
    always @* begin
        case (f_winner)
        0:
            _1946 = _783;
        1:
            _1946 = _1463;
        2:
            _1946 = _1676;
        default:
            _1946 = _1945;
        endcase
    end
    assign _1949 = _1946 & _1948;
    always @* begin
        case (_1949)
        0:
            _1950 = f_clk0;
        1:
            _1950 = x_v9;
        2:
            _1950 = x_v8;
        default:
            _1950 = x_v8;
        endcase
    end
    assign _4815 = _1944 < _1950;
    assign _4818 = _4815 ? _1953 : _4816;
    assign _4821 = { f_cov_addr,
                     _4818,
                     _4820,
                     _1938 };
    assign _4822 = _4271 ? _4821 : f_wt_d;
    assign _112 = _4822;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_wt_d <= _1940;
        else
            f_wt_d <= _112;
    end
    assign _4823 = f_wt_d[25:18];
    assign _4824 = _747 ? _4823 : f_cov_addr;
    assign _113 = _4824;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_s1_addr <= _2207;
        else
            f_s1_addr <= _113;
    end
    assign _2178 = f_winner[0:0];
    assign _2179 = f_in_compute ? f_cmp_no : _2178;
    assign _2175 = f_slot ? _2174 : _2171;
    assign _2176 = _2168 + _2175;
    assign _2167 = f_slot ? _2166 : _2194;
    assign _2162 = { gnd,
                     x_v2 };
    assign _2168 = _2162 + _2167;
    assign _2160 = ~ f_in_compute;
    assign _2159 = f_winner[1:1];
    assign _2161 = _2159 & _2160;
    assign _2177 = _2161 ? _2176 : _2168;
    assign f_cov_addr = { _2177,
                          _2179 };
    assign _2184 = f_cov_addr == f_s1_addr;
    assign _4829 = ~ f_s1_v;
    assign _4825 = ~ _747;
    assign _4826 = f_wt_v & _4825;
    assign _746 = ~ f_s1_v;
    assign _747 = f_wt_v & _746;
    assign _4269 = ~ f_wt_v;
    assign _4270 = _4269 | _747;
    assign _115 = host_cov_wait;
    assign _4268 = _4267 & _115;
    assign _4271 = _4268 & _4270;
    assign _4827 = _4271 | _4826;
    assign _116 = _4827;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_wt_v <= _1962;
        else
            f_wt_v <= _116;
    end
    assign _4828 = f_cov_fire | f_wt_v;
    assign _4830 = _4828 & _4829;
    assign _117 = _4830;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_s1_v <= _1962;
        else
            f_s1_v <= _117;
    end
    assign _2158 = f_cov_fire & f_s1_v;
    assign _2185 = _2158 & _2184;
    assign _4264 = ~ _2185;
    assign _4831 = _3653 ? _226 : f_tr_on;
    assign _118 = _4831;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tr_on <= _1962;
        else
            f_tr_on <= _118;
    end
    assign _2156 = ~ f_tr_on;
    assign _2154 = _2153 | f_cmp_fire;
    assign _2155 = _2154 & _224;
    assign f_cov_fire = _2155 & _2156;
    assign _4265 = f_cov_fire & _4264;
    assign _4267 = _4265 & _4266;
    assign f_cov_drop = _4267 & _4272;
    assign _4832 = f_cov_drop | _4276;
    assign _4837 = _4832 ? _3844 : _4835;
    assign _4840 = f_start_ok ? _4839 : _4837;
    assign _119 = _4840;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4835 <= _1962;
        else
            _4835 <= _119;
    end
    assign _4847 = _3653 ? _1962 : _4845;
    assign _4251 = _422 & _4250;
    assign _4845 = _4251 ? _3844 : _4843;
    assign _4848 = f_start_ok ? _4847 : _4845;
    assign _121 = _4848;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4843 <= _1962;
        else
            _4843 <= _121;
    end
    assign _4866 = _3653 ? _1962 : _4864;
    assign _4849 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4849;
    assign _123 = f_pkt_drop1;
    assign _4851 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4851;
    assign _124 = f_pkt_drop0;
    assign _4858 = _124 | _123;
    assign _4856 = _553 & _4140;
    assign _4233 = ~ _4232;
    assign _4226 = f_eng_wait & f_eng_push;
    assign _4234 = _4226 & _4233;
    assign _4190 = ~ _4189;
    assign _4186 = _4170 & _4185;
    assign _4191 = _4186 & _4190;
    assign _4853 = _4191 | _4234;
    assign _125 = _4853;
    assign _4854 = f_rx_push & _1176;
    assign _4855 = _4854 | _125;
    assign _4857 = _4855 | _4856;
    assign _4859 = _4857 | _4858;
    assign _4864 = _4859 ? _3844 : _4862;
    assign _4867 = f_start_ok ? _4866 : _4864;
    assign _126 = _4867;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4862 <= _1962;
        else
            _4862 <= _126;
    end
    assign _4878 = _3653 ? _1962 : _4876;
    assign _4868 = f_rec[52:52];
    assign _4869 = f_entry_now & _4868;
    assign _4874 = _4869 ? _3844 : _4872;
    assign _130 = host_irq_ack;
    assign _4876 = _130 ? _1962 : _4874;
    assign _4879 = f_start_ok ? _4878 : _4876;
    assign _131 = _4879;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4872 <= _1962;
        else
            _4872 <= _131;
    end
    assign _4918 = _676 & _132;
    assign _4901 = ~ f_slot;
    assign _4889 = f_policy == _3608;
    assign _4891 = _4889 ? _3844 : _133;
    assign _4887 = f_policy == _3889;
    assign _4893 = _4887 ? _3844 : _4891;
    assign _4894 = f_viol_now ? _4893 : _133;
    assign _4895 = _2153 ? _133 : _4894;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4882 <= _1962;
        else
            if (f_slot)
                _4882 <= _134;
    end
    assign _132 = _4882;
    assign _4883 = f_slot ? _132 : _135;
    assign _133 = _4883;
    assign _4885 = x_v0 == _2199;
    assign _4896 = _4885 ? _4895 : _133;
    assign _4898 = f_start_ok ? _1962 : _4896;
    assign _134 = _4898;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4902 <= _1962;
        else
            if (_4901)
                _4902 <= _134;
    end
    assign _135 = _4902;
    assign _4915 = ~ _4914;
    assign _137 = host_tx_wm;
    assign _4909 = _137 < _554;
    assign _4910 = ~ _4909;
    assign _139 = host_tx_wm_en;
    assign _4911 = _139 & _4910;
    assign _4905 = 5'b00001;
    assign _4903 = 5'b00000;
    assign _141 = host_rx_wm;
    assign _4904 = _141 == _4903;
    assign _4906 = _4904 ? _4905 : _141;
    assign _4907 = f_rx_rc < _4906;
    assign _4908 = ~ _4907;
    assign _4912 = _4908 | _4911;
    assign _4916 = _4912 | _4915;
    assign _4917 = _4916 | _135;
    assign _4919 = _4917 | _4918;
    assign _4920 = _4919 | _4872;
    assign _144 = ram_cov_rdata;
    assign _4921 = ~ f_sweeping;
    assign _4922 = _697 & _4921;
    assign _4924 = _4922 ? _144 : _4497;
    assign _5644 = _4929 == _3608;
    assign _5645 = _4926 & _5644;
    assign _5642 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5646 <= _5642;
        else
            if (_5645)
                _5646 <= _181;
    end
    assign _5638 = _4929 == _2199;
    assign _5639 = _4926 & _5638;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5640 <= _5642;
        else
            if (_5639)
                _5640 <= _181;
    end
    assign _5632 = _4929 == _2198;
    assign _5633 = _4926 & _5632;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5634 <= _5642;
        else
            if (_5633)
                _5634 <= _181;
    end
    assign _4931 = _4929 + _2198;
    assign _4932 = _4926 ? _4931 : _4929;
    assign _147 = _4932;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4929 <= _3889;
        else
            _4929 <= _147;
    end
    assign _5626 = _4929 == _3889;
    assign _5627 = _4926 & _5626;
    assign _5600 = _5597[30:0];
    assign _5596 = _5483 - _5591;
    assign _4940 = 27'b000000000000000000000000000;
    assign _4942 = 27'b000000000000000000000000001;
    assign _4943 = ts_hi_m1_n - _4942;
    assign _4937 = 5'b11111;
    assign _4936 = ts_reg[4:0];
    assign _4938 = _4936 == _4937;
    assign _4944 = _4938 ? _4943 : ts_hi_m1_n;
    assign _148 = _4944;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            ts_hi_m1_n <= _4940;
        else
            ts_hi_m1_n <= _148;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5593 = ts_reg[31:5];
    assign _5590 = { _5588,
                     gnd };
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4979 <= _1970;
        else
            _4979 <= x_o46;
    end
    assign _4971 = _4960 ? _4962 : x_v46;
    assign _4972 = _4955 ? _3904 : _4971;
    assign _4967 = _4960 ? _4962 : x_v46;
    assign _4968 = _4955 ? _3904 : _4967;
    assign _4969 = f_late ? _4968 : x_v46;
    assign _4962 = x_v46 + _3904;
    assign _4958 = x_v46 == _3900;
    assign _4959 = ~ _4958;
    assign _4956 = x_v38[0:0];
    assign _4960 = _4956 & _4959;
    assign _4963 = _4960 ? _4962 : x_v46;
    assign _4953 = x_v38[0:0];
    assign _4954 = ~ _4953;
    assign _4951 = f_changed[0:0];
    assign _4950 = f_chg_now[0:0];
    assign _4952 = _4950 & _4951;
    assign _4955 = _4952 & _4954;
    assign _4965 = _4955 ? _3904 : _4963;
    assign _4949 = x_v0 == _3608;
    assign _4966 = _4949 ? _4965 : x_v46;
    assign _4947 = x_v0 == _2199;
    assign _4970 = _4947 ? _4969 : _4966;
    assign _4946 = x_v0 == _2198;
    assign _4973 = _4946 ? _4972 : _4970;
    assign _149 = _4973;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o46 <= _1970;
        else
            x_o46 <= _149;
    end
    assign _4980 = _676 ? _4979 : x_o46;
    assign x_v46 = _4980;
    assign _5581 = x_v38[0:0];
    assign _5583 = _5581 ? x_v46 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5013 <= _1970;
        else
            _5013 <= x_o45;
    end
    assign _5005 = _4994 ? _4996 : x_v45;
    assign _5006 = _4989 ? _3904 : _5005;
    assign _5001 = _4994 ? _4996 : x_v45;
    assign _5002 = _4989 ? _3904 : _5001;
    assign _5003 = f_late ? _5002 : x_v45;
    assign _4996 = x_v45 + _3904;
    assign _4992 = x_v45 == _3900;
    assign _4993 = ~ _4992;
    assign _4990 = x_v38[1:1];
    assign _4994 = _4990 & _4993;
    assign _4997 = _4994 ? _4996 : x_v45;
    assign _4987 = x_v38[1:1];
    assign _4988 = ~ _4987;
    assign _4985 = f_changed[1:1];
    assign _4984 = f_chg_now[1:1];
    assign _4986 = _4984 & _4985;
    assign _4989 = _4986 & _4988;
    assign _4999 = _4989 ? _3904 : _4997;
    assign _4983 = x_v0 == _3608;
    assign _5000 = _4983 ? _4999 : x_v45;
    assign _4982 = x_v0 == _2199;
    assign _5004 = _4982 ? _5003 : _5000;
    assign _4981 = x_v0 == _2198;
    assign _5007 = _4981 ? _5006 : _5004;
    assign _151 = _5007;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o45 <= _1970;
        else
            x_o45 <= _151;
    end
    assign _5014 = _676 ? _5013 : x_o45;
    assign x_v45 = _5014;
    assign _5578 = x_v38[1:1];
    assign _5580 = _5578 ? x_v45 : _1970;
    assign _5584 = _5540 ? _5583 : _5580;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5047 <= _1970;
        else
            _5047 <= x_o44;
    end
    assign _5039 = _5028 ? _5030 : x_v44;
    assign _5040 = _5023 ? _3904 : _5039;
    assign _5035 = _5028 ? _5030 : x_v44;
    assign _5036 = _5023 ? _3904 : _5035;
    assign _5037 = f_late ? _5036 : x_v44;
    assign _5030 = x_v44 + _3904;
    assign _5026 = x_v44 == _3900;
    assign _5027 = ~ _5026;
    assign _5024 = x_v38[2:2];
    assign _5028 = _5024 & _5027;
    assign _5031 = _5028 ? _5030 : x_v44;
    assign _5021 = x_v38[2:2];
    assign _5022 = ~ _5021;
    assign _5019 = f_changed[2:2];
    assign _5018 = f_chg_now[2:2];
    assign _5020 = _5018 & _5019;
    assign _5023 = _5020 & _5022;
    assign _5033 = _5023 ? _3904 : _5031;
    assign _5017 = x_v0 == _3608;
    assign _5034 = _5017 ? _5033 : x_v44;
    assign _5016 = x_v0 == _2199;
    assign _5038 = _5016 ? _5037 : _5034;
    assign _5015 = x_v0 == _2198;
    assign _5041 = _5015 ? _5040 : _5038;
    assign _153 = _5041;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o44 <= _1970;
        else
            x_o44 <= _153;
    end
    assign _5048 = _676 ? _5047 : x_o44;
    assign x_v44 = _5048;
    assign _5574 = x_v38[2:2];
    assign _5576 = _5574 ? x_v44 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5081 <= _1970;
        else
            _5081 <= x_o43;
    end
    assign _5073 = _5062 ? _5064 : x_v43;
    assign _5074 = _5057 ? _3904 : _5073;
    assign _5069 = _5062 ? _5064 : x_v43;
    assign _5070 = _5057 ? _3904 : _5069;
    assign _5071 = f_late ? _5070 : x_v43;
    assign _5064 = x_v43 + _3904;
    assign _5060 = x_v43 == _3900;
    assign _5061 = ~ _5060;
    assign _5058 = x_v38[3:3];
    assign _5062 = _5058 & _5061;
    assign _5065 = _5062 ? _5064 : x_v43;
    assign _5055 = x_v38[3:3];
    assign _5056 = ~ _5055;
    assign _5053 = f_changed[3:3];
    assign _5052 = f_chg_now[3:3];
    assign _5054 = _5052 & _5053;
    assign _5057 = _5054 & _5056;
    assign _5067 = _5057 ? _3904 : _5065;
    assign _5051 = x_v0 == _3608;
    assign _5068 = _5051 ? _5067 : x_v43;
    assign _5050 = x_v0 == _2199;
    assign _5072 = _5050 ? _5071 : _5068;
    assign _5049 = x_v0 == _2198;
    assign _5075 = _5049 ? _5074 : _5072;
    assign _155 = _5075;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o43 <= _1970;
        else
            x_o43 <= _155;
    end
    assign _5082 = _676 ? _5081 : x_o43;
    assign x_v43 = _5082;
    assign _5571 = x_v38[3:3];
    assign _5573 = _5571 ? x_v43 : _1970;
    assign _5577 = _5543 ? _5576 : _5573;
    assign _5585 = _5542 ? _5584 : _5577;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5115 <= _1970;
        else
            _5115 <= x_o42;
    end
    assign _5107 = _5096 ? _5098 : x_v42;
    assign _5108 = _5091 ? _3904 : _5107;
    assign _5103 = _5096 ? _5098 : x_v42;
    assign _5104 = _5091 ? _3904 : _5103;
    assign _5105 = f_late ? _5104 : x_v42;
    assign _5098 = x_v42 + _3904;
    assign _5094 = x_v42 == _3900;
    assign _5095 = ~ _5094;
    assign _5092 = x_v38[4:4];
    assign _5096 = _5092 & _5095;
    assign _5099 = _5096 ? _5098 : x_v42;
    assign _5089 = x_v38[4:4];
    assign _5090 = ~ _5089;
    assign _5087 = f_changed[4:4];
    assign _5086 = f_chg_now[4:4];
    assign _5088 = _5086 & _5087;
    assign _5091 = _5088 & _5090;
    assign _5101 = _5091 ? _3904 : _5099;
    assign _5085 = x_v0 == _3608;
    assign _5102 = _5085 ? _5101 : x_v42;
    assign _5084 = x_v0 == _2199;
    assign _5106 = _5084 ? _5105 : _5102;
    assign _5083 = x_v0 == _2198;
    assign _5109 = _5083 ? _5108 : _5106;
    assign _157 = _5109;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o42 <= _1970;
        else
            x_o42 <= _157;
    end
    assign _5116 = _676 ? _5115 : x_o42;
    assign x_v42 = _5116;
    assign _5566 = x_v38[4:4];
    assign _5568 = _5566 ? x_v42 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5149 <= _1970;
        else
            _5149 <= x_o41;
    end
    assign _5141 = _5130 ? _5132 : x_v41;
    assign _5142 = _5125 ? _3904 : _5141;
    assign _5137 = _5130 ? _5132 : x_v41;
    assign _5138 = _5125 ? _3904 : _5137;
    assign _5139 = f_late ? _5138 : x_v41;
    assign _5132 = x_v41 + _3904;
    assign _5128 = x_v41 == _3900;
    assign _5129 = ~ _5128;
    assign _5126 = x_v38[5:5];
    assign _5130 = _5126 & _5129;
    assign _5133 = _5130 ? _5132 : x_v41;
    assign _5123 = x_v38[5:5];
    assign _5124 = ~ _5123;
    assign _5121 = f_changed[5:5];
    assign _5120 = f_chg_now[5:5];
    assign _5122 = _5120 & _5121;
    assign _5125 = _5122 & _5124;
    assign _5135 = _5125 ? _3904 : _5133;
    assign _5119 = x_v0 == _3608;
    assign _5136 = _5119 ? _5135 : x_v41;
    assign _5118 = x_v0 == _2199;
    assign _5140 = _5118 ? _5139 : _5136;
    assign _5117 = x_v0 == _2198;
    assign _5143 = _5117 ? _5142 : _5140;
    assign _159 = _5143;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o41 <= _1970;
        else
            x_o41 <= _159;
    end
    assign _5150 = _676 ? _5149 : x_o41;
    assign x_v41 = _5150;
    assign _5563 = x_v38[5:5];
    assign _5565 = _5563 ? x_v41 : _1970;
    assign _5569 = _5547 ? _5568 : _5565;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5183 <= _1970;
        else
            _5183 <= x_o40;
    end
    assign _5175 = _5164 ? _5166 : x_v40;
    assign _5176 = _5159 ? _3904 : _5175;
    assign _5171 = _5164 ? _5166 : x_v40;
    assign _5172 = _5159 ? _3904 : _5171;
    assign _5173 = f_late ? _5172 : x_v40;
    assign _5166 = x_v40 + _3904;
    assign _5162 = x_v40 == _3900;
    assign _5163 = ~ _5162;
    assign _5160 = x_v38[6:6];
    assign _5164 = _5160 & _5163;
    assign _5167 = _5164 ? _5166 : x_v40;
    assign _5157 = x_v38[6:6];
    assign _5158 = ~ _5157;
    assign _5155 = f_changed[6:6];
    assign _5154 = f_chg_now[6:6];
    assign _5156 = _5154 & _5155;
    assign _5159 = _5156 & _5158;
    assign _5169 = _5159 ? _3904 : _5167;
    assign _5153 = x_v0 == _3608;
    assign _5170 = _5153 ? _5169 : x_v40;
    assign _5152 = x_v0 == _2199;
    assign _5174 = _5152 ? _5173 : _5170;
    assign _5151 = x_v0 == _2198;
    assign _5177 = _5151 ? _5176 : _5174;
    assign _161 = _5177;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o40 <= _1970;
        else
            x_o40 <= _161;
    end
    assign _5184 = _676 ? _5183 : x_o40;
    assign x_v40 = _5184;
    assign _5559 = x_v38[6:6];
    assign _5561 = _5559 ? x_v40 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5217 <= _1970;
        else
            _5217 <= x_o39;
    end
    assign _5209 = _5198 ? _5200 : x_v39;
    assign _5210 = _5193 ? _3904 : _5209;
    assign _5205 = _5198 ? _5200 : x_v39;
    assign _5206 = _5193 ? _3904 : _5205;
    assign _5207 = f_late ? _5206 : x_v39;
    assign _5200 = x_v39 + _3904;
    assign _5196 = x_v39 == _3900;
    assign _5197 = ~ _5196;
    assign _5194 = x_v38[7:7];
    assign _5198 = _5194 & _5197;
    assign _5201 = _5198 ? _5200 : x_v39;
    assign _5191 = x_v38[7:7];
    assign _5192 = ~ _5191;
    assign _5189 = f_changed[7:7];
    assign _5188 = f_chg_now[7:7];
    assign _5190 = _5188 & _5189;
    assign _5193 = _5190 & _5192;
    assign _5203 = _5193 ? _3904 : _5201;
    assign _5187 = x_v0 == _3608;
    assign _5204 = _5187 ? _5203 : x_v39;
    assign _5186 = x_v0 == _2199;
    assign _5208 = _5186 ? _5207 : _5204;
    assign _5185 = x_v0 == _2198;
    assign _5211 = _5185 ? _5210 : _5208;
    assign _163 = _5211;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o39 <= _1970;
        else
            x_o39 <= _163;
    end
    assign _5218 = _676 ? _5217 : x_o39;
    assign x_v39 = _5218;
    assign _5556 = x_v38[7:7];
    assign _5558 = _5556 ? x_v39 : _1970;
    assign _5562 = _5550 ? _5561 : _5558;
    assign _5570 = _5549 ? _5569 : _5562;
    assign _5586 = _5546 ? _5585 : _5570;
    assign _5551 = _1419[7:7];
    assign _5550 = _1419[6:6];
    assign _5552 = _5550 | _5551;
    assign _5548 = _1419[5:5];
    assign _5547 = _1419[4:4];
    assign _5549 = _5547 | _5548;
    assign _5553 = _5549 | _5552;
    assign _5544 = _1419[3:3];
    assign _5543 = _1419[2:2];
    assign _5545 = _5543 | _5544;
    assign _5541 = _1419[1:1];
    assign _5540 = _1419[0:0];
    assign _5542 = _5540 | _5541;
    assign _5546 = _5542 | _5545;
    assign _5554 = _5546 | _5553;
    assign _5587 = _5554 ? _5586 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5250 <= _1970;
        else
            _5250 <= x_o29;
    end
    assign _5242 = _5230 ? _5232 : f_age0;
    assign _5243 = _5225 ? _3904 : _5242;
    assign _5238 = _5230 ? _5232 : f_age0;
    assign _5239 = _5225 ? _3904 : _5238;
    assign _5240 = f_late ? _5239 : _1970;
    assign _5232 = f_age0 + _3904;
    assign _5228 = f_age0 == _3900;
    assign _5229 = ~ _5228;
    assign _5226 = f_changed[0:0];
    assign _5230 = _5226 & _5229;
    assign _5233 = _5230 ? _5232 : f_age0;
    assign _5223 = f_changed[0:0];
    assign _5224 = ~ _5223;
    assign _5222 = f_chg_now[0:0];
    assign _5225 = _5222 & _5224;
    assign _5235 = _5225 ? _3904 : _5233;
    assign _5221 = x_v0 == _3608;
    assign _5236 = _5221 ? _5235 : f_age0;
    assign _5220 = x_v0 == _2199;
    assign _5241 = _5220 ? _5240 : _5236;
    assign _5219 = x_v0 == _2198;
    assign _5244 = _5219 ? _5243 : _5241;
    assign _165 = _5244;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o29 <= _1970;
        else
            x_o29 <= _165;
    end
    assign _5251 = _676 ? _5250 : x_o29;
    assign f_age0 = _5251;
    assign _5529 = f_watch[0:0];
    assign _5528 = f_changed[0:0];
    assign _5530 = _5528 & _5529;
    assign _5532 = _5530 ? f_age0 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5283 <= _1970;
        else
            _5283 <= x_o28;
    end
    assign _5275 = _5263 ? _5265 : f_age1;
    assign _5276 = _5258 ? _3904 : _5275;
    assign _5271 = _5263 ? _5265 : f_age1;
    assign _5272 = _5258 ? _3904 : _5271;
    assign _5273 = f_late ? _5272 : _1970;
    assign _5265 = f_age1 + _3904;
    assign _5261 = f_age1 == _3900;
    assign _5262 = ~ _5261;
    assign _5259 = f_changed[1:1];
    assign _5263 = _5259 & _5262;
    assign _5266 = _5263 ? _5265 : f_age1;
    assign _5256 = f_changed[1:1];
    assign _5257 = ~ _5256;
    assign _5255 = f_chg_now[1:1];
    assign _5258 = _5255 & _5257;
    assign _5268 = _5258 ? _3904 : _5266;
    assign _5254 = x_v0 == _3608;
    assign _5269 = _5254 ? _5268 : f_age1;
    assign _5253 = x_v0 == _2199;
    assign _5274 = _5253 ? _5273 : _5269;
    assign _5252 = x_v0 == _2198;
    assign _5277 = _5252 ? _5276 : _5274;
    assign _167 = _5277;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o28 <= _1970;
        else
            x_o28 <= _167;
    end
    assign _5284 = _676 ? _5283 : x_o28;
    assign f_age1 = _5284;
    assign _5524 = f_watch[1:1];
    assign _5523 = f_changed[1:1];
    assign _5525 = _5523 & _5524;
    assign _5527 = _5525 ? f_age1 : _1970;
    assign _5533 = _5527 < _5532;
    assign _5534 = _5533 ? _5532 : _5527;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5316 <= _1970;
        else
            _5316 <= x_o27;
    end
    assign _5308 = _5296 ? _5298 : f_age2;
    assign _5309 = _5291 ? _3904 : _5308;
    assign _5304 = _5296 ? _5298 : f_age2;
    assign _5305 = _5291 ? _3904 : _5304;
    assign _5306 = f_late ? _5305 : _1970;
    assign _5298 = f_age2 + _3904;
    assign _5294 = f_age2 == _3900;
    assign _5295 = ~ _5294;
    assign _5292 = f_changed[2:2];
    assign _5296 = _5292 & _5295;
    assign _5299 = _5296 ? _5298 : f_age2;
    assign _5289 = f_changed[2:2];
    assign _5290 = ~ _5289;
    assign _5288 = f_chg_now[2:2];
    assign _5291 = _5288 & _5290;
    assign _5301 = _5291 ? _3904 : _5299;
    assign _5287 = x_v0 == _3608;
    assign _5302 = _5287 ? _5301 : f_age2;
    assign _5286 = x_v0 == _2199;
    assign _5307 = _5286 ? _5306 : _5302;
    assign _5285 = x_v0 == _2198;
    assign _5310 = _5285 ? _5309 : _5307;
    assign _169 = _5310;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o27 <= _1970;
        else
            x_o27 <= _169;
    end
    assign _5317 = _676 ? _5316 : x_o27;
    assign f_age2 = _5317;
    assign _5517 = f_watch[2:2];
    assign _5516 = f_changed[2:2];
    assign _5518 = _5516 & _5517;
    assign _5520 = _5518 ? f_age2 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5349 <= _1970;
        else
            _5349 <= x_o26;
    end
    assign _5341 = _5329 ? _5331 : f_age3;
    assign _5342 = _5324 ? _3904 : _5341;
    assign _5337 = _5329 ? _5331 : f_age3;
    assign _5338 = _5324 ? _3904 : _5337;
    assign _5339 = f_late ? _5338 : _1970;
    assign _5331 = f_age3 + _3904;
    assign _5327 = f_age3 == _3900;
    assign _5328 = ~ _5327;
    assign _5325 = f_changed[3:3];
    assign _5329 = _5325 & _5328;
    assign _5332 = _5329 ? _5331 : f_age3;
    assign _5322 = f_changed[3:3];
    assign _5323 = ~ _5322;
    assign _5321 = f_chg_now[3:3];
    assign _5324 = _5321 & _5323;
    assign _5334 = _5324 ? _3904 : _5332;
    assign _5320 = x_v0 == _3608;
    assign _5335 = _5320 ? _5334 : f_age3;
    assign _5319 = x_v0 == _2199;
    assign _5340 = _5319 ? _5339 : _5335;
    assign _5318 = x_v0 == _2198;
    assign _5343 = _5318 ? _5342 : _5340;
    assign _171 = _5343;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o26 <= _1970;
        else
            x_o26 <= _171;
    end
    assign _5350 = _676 ? _5349 : x_o26;
    assign f_age3 = _5350;
    assign _5512 = f_watch[3:3];
    assign _5511 = f_changed[3:3];
    assign _5513 = _5511 & _5512;
    assign _5515 = _5513 ? f_age3 : _1970;
    assign _5521 = _5515 < _5520;
    assign _5522 = _5521 ? _5520 : _5515;
    assign _5535 = _5522 < _5534;
    assign _5536 = _5535 ? _5534 : _5522;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5382 <= _1970;
        else
            _5382 <= x_o25;
    end
    assign _5374 = _5362 ? _5364 : f_age4;
    assign _5375 = _5357 ? _3904 : _5374;
    assign _5370 = _5362 ? _5364 : f_age4;
    assign _5371 = _5357 ? _3904 : _5370;
    assign _5372 = f_late ? _5371 : _1970;
    assign _5364 = f_age4 + _3904;
    assign _5360 = f_age4 == _3900;
    assign _5361 = ~ _5360;
    assign _5358 = f_changed[4:4];
    assign _5362 = _5358 & _5361;
    assign _5365 = _5362 ? _5364 : f_age4;
    assign _5355 = f_changed[4:4];
    assign _5356 = ~ _5355;
    assign _5354 = f_chg_now[4:4];
    assign _5357 = _5354 & _5356;
    assign _5367 = _5357 ? _3904 : _5365;
    assign _5353 = x_v0 == _3608;
    assign _5368 = _5353 ? _5367 : f_age4;
    assign _5352 = x_v0 == _2199;
    assign _5373 = _5352 ? _5372 : _5368;
    assign _5351 = x_v0 == _2198;
    assign _5376 = _5351 ? _5375 : _5373;
    assign _173 = _5376;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o25 <= _1970;
        else
            x_o25 <= _173;
    end
    assign _5383 = _676 ? _5382 : x_o25;
    assign f_age4 = _5383;
    assign _5503 = f_watch[4:4];
    assign _5502 = f_changed[4:4];
    assign _5504 = _5502 & _5503;
    assign _5506 = _5504 ? f_age4 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5415 <= _1970;
        else
            _5415 <= x_o24;
    end
    assign _5407 = _5395 ? _5397 : f_age5;
    assign _5408 = _5390 ? _3904 : _5407;
    assign _5403 = _5395 ? _5397 : f_age5;
    assign _5404 = _5390 ? _3904 : _5403;
    assign _5405 = f_late ? _5404 : _1970;
    assign _5397 = f_age5 + _3904;
    assign _5393 = f_age5 == _3900;
    assign _5394 = ~ _5393;
    assign _5391 = f_changed[5:5];
    assign _5395 = _5391 & _5394;
    assign _5398 = _5395 ? _5397 : f_age5;
    assign _5388 = f_changed[5:5];
    assign _5389 = ~ _5388;
    assign _5387 = f_chg_now[5:5];
    assign _5390 = _5387 & _5389;
    assign _5400 = _5390 ? _3904 : _5398;
    assign _5386 = x_v0 == _3608;
    assign _5401 = _5386 ? _5400 : f_age5;
    assign _5385 = x_v0 == _2199;
    assign _5406 = _5385 ? _5405 : _5401;
    assign _5384 = x_v0 == _2198;
    assign _5409 = _5384 ? _5408 : _5406;
    assign _175 = _5409;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o24 <= _1970;
        else
            x_o24 <= _175;
    end
    assign _5416 = _676 ? _5415 : x_o24;
    assign f_age5 = _5416;
    assign _5498 = f_watch[5:5];
    assign _5497 = f_changed[5:5];
    assign _5499 = _5497 & _5498;
    assign _5501 = _5499 ? f_age5 : _1970;
    assign _5507 = _5501 < _5506;
    assign _5508 = _5507 ? _5506 : _5501;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5448 <= _1970;
        else
            _5448 <= x_o23;
    end
    assign _5440 = _5428 ? _5430 : f_age6;
    assign _5441 = _5423 ? _3904 : _5440;
    assign _5436 = _5428 ? _5430 : f_age6;
    assign _5437 = _5423 ? _3904 : _5436;
    assign _5438 = f_late ? _5437 : _1970;
    assign _5430 = f_age6 + _3904;
    assign _5426 = f_age6 == _3900;
    assign _5427 = ~ _5426;
    assign _5424 = f_changed[6:6];
    assign _5428 = _5424 & _5427;
    assign _5431 = _5428 ? _5430 : f_age6;
    assign _5421 = f_changed[6:6];
    assign _5422 = ~ _5421;
    assign _5420 = f_chg_now[6:6];
    assign _5423 = _5420 & _5422;
    assign _5433 = _5423 ? _3904 : _5431;
    assign _5419 = x_v0 == _3608;
    assign _5434 = _5419 ? _5433 : f_age6;
    assign _5418 = x_v0 == _2199;
    assign _5439 = _5418 ? _5438 : _5434;
    assign _5417 = x_v0 == _2198;
    assign _5442 = _5417 ? _5441 : _5439;
    assign _177 = _5442;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o23 <= _1970;
        else
            x_o23 <= _177;
    end
    assign _5449 = _676 ? _5448 : x_o23;
    assign f_age6 = _5449;
    assign _5491 = f_watch[6:6];
    assign _5490 = f_changed[6:6];
    assign _5492 = _5490 & _5491;
    assign _5494 = _5492 ? f_age6 : _1970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5481 <= _1970;
        else
            _5481 <= x_o22;
    end
    assign _5473 = _5461 ? _5463 : f_age7;
    assign _5474 = _5456 ? _3904 : _5473;
    assign _5469 = _5461 ? _5463 : f_age7;
    assign _5470 = _5456 ? _3904 : _5469;
    assign _5471 = f_late ? _5470 : _1970;
    assign _5463 = f_age7 + _3904;
    assign _5459 = f_age7 == _3900;
    assign _5460 = ~ _5459;
    assign _5457 = f_changed[7:7];
    assign _5461 = _5457 & _5460;
    assign _5464 = _5461 ? _5463 : f_age7;
    assign _5454 = f_changed[7:7];
    assign _5455 = ~ _5454;
    assign _5453 = f_chg_now[7:7];
    assign _5456 = _5453 & _5455;
    assign _5466 = _5456 ? _3904 : _5464;
    assign _5452 = x_v0 == _3608;
    assign _5467 = _5452 ? _5466 : f_age7;
    assign _5451 = x_v0 == _2199;
    assign _5472 = _5451 ? _5471 : _5467;
    assign _5450 = x_v0 == _2198;
    assign _5475 = _5450 ? _5474 : _5472;
    assign _179 = _5475;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o22 <= _1970;
        else
            x_o22 <= _179;
    end
    assign _5482 = _676 ? _5481 : x_o22;
    assign f_age7 = _5482;
    assign _5486 = f_watch[7:7];
    assign _5485 = f_changed[7:7];
    assign _5487 = _5485 & _5486;
    assign _5489 = _5487 ? f_age7 : _1970;
    assign _5495 = _5489 < _5494;
    assign _5496 = _5495 ? _5494 : _5489;
    assign _5509 = _5496 < _5508;
    assign _5510 = _5509 ? _5508 : _5496;
    assign _5537 = _5510 < _5536;
    assign _5538 = _5537 ? _5536 : _5510;
    assign _5539 = f_unexp_now ? _5538 : _1970;
    assign _5588 = f_amb_now ? _5587 : _5539;
    assign _5589 = { gnd,
                     _5588 };
    assign _5591 = _676 ? _5590 : _5589;
    assign _5483 = ts_reg[4:0];
    assign _5592 = _5483 < _5591;
    assign _5595 = _5592 ? ts_hi_m1 : _5593;
    assign _5597 = { _5595,
                     _5596 };
    assign _5598 = _5597[31:31];
    assign _5599 = _676 ? f_slot : _5598;
    assign _5601 = { _5599,
                     _5600,
                     x_v2,
                     _4501,
                     f_pins_s };
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5604 <= _5642;
        else
            _5604 <= _5601;
    end
    assign _181 = _5604;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5628 <= _5642;
        else
            if (_5627)
                _5628 <= _181;
    end
    assign _5621 = _5619 + _2198;
    assign _5611 = _182 + _3833;
    assign _5609 = _182 - _3833;
    assign _5612 = _4926 ? _5611 : _5609;
    assign _4250 = _182 == _3824;
    assign _4925 = ~ _4250;
    assign _4926 = _422 & _4925;
    assign _5607 = _4926 ^ _5606;
    assign _5613 = _5607 ? _5612 : _182;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5616 <= _3835;
        else
            _5616 <= _5613;
    end
    assign _182 = _5616;
    assign _4914 = _182 == _3835;
    assign _5605 = ~ _4914;
    assign _184 = host_vlog_pop;
    assign _5606 = _184 & _5605;
    assign _5622 = _5606 ? _5621 : _5619;
    assign _185 = _5622;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5619 <= _3889;
        else
            _5619 <= _185;
    end
    always @* begin
        case (_5619)
        0:
            _5647 = _5628;
        1:
            _5647 = _5634;
        2:
            _5647 = _5640;
        default:
            _5647 = _5646;
        endcase
    end
    assign _5764 = _188 == _3900;
    assign _5765 = _5653 & _5764;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5766 <= _2207;
        else
            if (_5765)
                _5766 <= _425;
    end
    assign _5757 = 4'b1110;
    assign _5758 = _188 == _5757;
    assign _5759 = _5653 & _5758;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5760 <= _2207;
        else
            if (_5759)
                _5760 <= _425;
    end
    assign _5751 = 4'b1101;
    assign _5752 = _188 == _5751;
    assign _5753 = _5653 & _5752;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5754 <= _2207;
        else
            if (_5753)
                _5754 <= _425;
    end
    assign _5745 = 4'b1100;
    assign _5746 = _188 == _5745;
    assign _5747 = _5653 & _5746;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5748 <= _2207;
        else
            if (_5747)
                _5748 <= _425;
    end
    assign _5739 = 4'b1011;
    assign _5740 = _188 == _5739;
    assign _5741 = _5653 & _5740;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5742 <= _2207;
        else
            if (_5741)
                _5742 <= _425;
    end
    assign _5733 = 4'b1010;
    assign _5734 = _188 == _5733;
    assign _5735 = _5653 & _5734;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5736 <= _2207;
        else
            if (_5735)
                _5736 <= _425;
    end
    assign _5727 = 4'b1001;
    assign _5728 = _188 == _5727;
    assign _5729 = _5653 & _5728;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5730 <= _2207;
        else
            if (_5729)
                _5730 <= _425;
    end
    assign _5721 = 4'b1000;
    assign _5722 = _188 == _5721;
    assign _5723 = _5653 & _5722;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5724 <= _2207;
        else
            if (_5723)
                _5724 <= _425;
    end
    assign _5715 = 4'b0111;
    assign _5716 = _188 == _5715;
    assign _5717 = _5653 & _5716;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5718 <= _2207;
        else
            if (_5717)
                _5718 <= _425;
    end
    assign _5709 = 4'b0110;
    assign _5710 = _188 == _5709;
    assign _5711 = _5653 & _5710;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5712 <= _2207;
        else
            if (_5711)
                _5712 <= _425;
    end
    assign _5703 = 4'b0101;
    assign _5704 = _188 == _5703;
    assign _5705 = _5653 & _5704;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5706 <= _2207;
        else
            if (_5705)
                _5706 <= _425;
    end
    assign _5697 = 4'b0100;
    assign _5698 = _188 == _5697;
    assign _5699 = _5653 & _5698;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5700 <= _2207;
        else
            if (_5699)
                _5700 <= _425;
    end
    assign _5691 = 4'b0011;
    assign _5692 = _188 == _5691;
    assign _5693 = _5653 & _5692;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5694 <= _2207;
        else
            if (_5693)
                _5694 <= _425;
    end
    assign _5685 = 4'b0010;
    assign _5686 = _188 == _5685;
    assign _5687 = _5653 & _5686;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5688 <= _2207;
        else
            if (_5687)
                _5688 <= _425;
    end
    assign _5680 = _188 == _3904;
    assign _5681 = _5653 & _5680;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5682 <= _2207;
        else
            if (_5681)
                _5682 <= _425;
    end
    assign _5660 = f_rx_rc[3:0];
    assign _5661 = _5659 + _5660;
    assign _5655 = _188 + _3904;
    assign _5656 = _5653 ? _5655 : _188;
    assign _5662 = _423 ? _5661 : _5656;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5665 <= _1970;
        else
            _5665 <= _5662;
    end
    assign _188 = _5665;
    assign _5674 = _188 == _1970;
    assign _5675 = _5653 & _5674;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5676 <= _2207;
        else
            if (_5675)
                _5676 <= _425;
    end
    assign _5669 = _5659 + _3904;
    assign _5670 = _5667 ? _5669 : _5659;
    assign _189 = _5670;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5659 <= _1970;
        else
            _5659 <= _189;
    end
    always @* begin
        case (_5659)
        0:
            _5767 = _5676;
        1:
            _5767 = _5682;
        2:
            _5767 = _5688;
        3:
            _5767 = _5694;
        4:
            _5767 = _5700;
        5:
            _5767 = _5706;
        6:
            _5767 = _5712;
        7:
            _5767 = _5718;
        8:
            _5767 = _5724;
        9:
            _5767 = _5730;
        10:
            _5767 = _5736;
        11:
            _5767 = _5742;
        12:
            _5767 = _5748;
        13:
            _5767 = _5754;
        14:
            _5767 = _5760;
        default:
            _5767 = _5766;
        endcase
    end
    assign _5768 = 32'b00000000000000000000000000000001;
    assign _5769 = ts_reg + _5768;
    assign _193 = _5769;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            ts_reg <= _4497;
        else
            ts_reg <= _193;
    end
    assign _4499 = { _4480,
                     f_unexp_now };
    assign _4501 = f_amb_now ? _3889 : _4499;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4504 <= _3889;
        else
            _4504 <= _4501;
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4494 <= _1962;
        else
            _4494 <= f_viol_now;
    end
    assign _5854 = ~ _5853;
    assign f_cmp_no = _5854;
    assign _4505 = { gnd,
                     f_cmp_no };
    assign _4506 = f_cmp_fire ? _4505 : f_winner;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4509 <= _3889;
        else
            _4509 <= _4506;
    end
    assign _4462 = _2153 | f_cmp_fire;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4465 <= _1962;
        else
            _4465 <= _4462;
    end
    assign _5861 = f_slot ? x_o6 : x_v6;
    assign _5860 = f_slot ? x_o5 : x_v5;
    assign _5859 = f_slot ? x_o4 : x_v4;
    assign _5858 = f_slot ? x_o3 : x_v3;
    assign _5862 = { _5858,
                     _5859,
                     _5860,
                     _5861 };
    assign _5863 = _5862[51:51];
    assign _5855 = f_slot ? x_o0 : x_v0;
    assign _5857 = _5855 == _2199;
    assign _5864 = _5857 & _5863;
    assign _5865 = f_slot ? x_o2 : x_v2;
    assign _5869 = f_slot ? x_o0 : x_v0;
    assign _5871 = _5869 == _3608;
    assign _5866 = f_slot ? x_o0 : x_v0;
    assign _5868 = _5866 == _2198;
    assign _5872 = _5868 | _5871;
    assign _5873 = f_slot ? x_o0 : x_v0;
    assign _5875 = _5873 == _3889;
    assign _5876 = ~ _5875;
    assign _6147 = _210 & _4403;
    assign _6148 = ~ _6147;
    assign _4431 = ~ _4429;
    assign _4432 = _4431 & _204;
    assign _6131 = _6127 == _2199;
    assign _6127 = _3374[1:0];
    assign _6129 = _6127 == _2198;
    assign _6132 = _6129 | _6131;
    assign _6125 = _6121 == _2199;
    assign _6121 = _3374[3:2];
    assign _6123 = _6121 == _2198;
    assign _6126 = _6123 | _6125;
    assign _6119 = _6115 == _2199;
    assign _6115 = _3374[5:4];
    assign _6117 = _6115 == _2198;
    assign _6120 = _6117 | _6119;
    assign _6113 = _6109 == _2199;
    assign _6109 = _3374[7:6];
    assign _6111 = _6109 == _2198;
    assign _6114 = _6111 | _6113;
    assign _6107 = _6103 == _2199;
    assign _6103 = _3374[9:8];
    assign _6105 = _6103 == _2198;
    assign _6108 = _6105 | _6107;
    assign _6101 = _6097 == _2199;
    assign _6097 = _3374[11:10];
    assign _6099 = _6097 == _2198;
    assign _6102 = _6099 | _6101;
    assign _6095 = _6091 == _2199;
    assign _6091 = _3374[13:12];
    assign _6093 = _6091 == _2198;
    assign _6096 = _6093 | _6095;
    assign _6089 = _6085 == _2199;
    assign _6085 = _3374[15:14];
    assign _6087 = _6085 == _2198;
    assign _6090 = _6087 | _6089;
    assign _6133 = { _6090,
                     _6096,
                     _6102,
                     _6108,
                     _6114,
                     _6120,
                     _6126,
                     _6132 };
    assign _6081 = _6077 == _2199;
    assign _6077 = _3339[1:0];
    assign _6079 = _6077 == _2198;
    assign _6082 = _6079 | _6081;
    assign _6075 = _6071 == _2199;
    assign _6071 = _3339[3:2];
    assign _6073 = _6071 == _2198;
    assign _6076 = _6073 | _6075;
    assign _6069 = _6065 == _2199;
    assign _6065 = _3339[5:4];
    assign _6067 = _6065 == _2198;
    assign _6070 = _6067 | _6069;
    assign _6063 = _6059 == _2199;
    assign _6059 = _3339[7:6];
    assign _6061 = _6059 == _2198;
    assign _6064 = _6061 | _6063;
    assign _6057 = _6053 == _2199;
    assign _6053 = _3339[9:8];
    assign _6055 = _6053 == _2198;
    assign _6058 = _6055 | _6057;
    assign _6051 = _6047 == _2199;
    assign _6047 = _3339[11:10];
    assign _6049 = _6047 == _2198;
    assign _6052 = _6049 | _6051;
    assign _6045 = _6041 == _2199;
    assign _6041 = _3339[13:12];
    assign _6043 = _6041 == _2198;
    assign _6046 = _6043 | _6045;
    assign _6039 = _6035 == _2199;
    assign _6035 = _3339[15:14];
    assign _6037 = _6035 == _2198;
    assign _6040 = _6037 | _6039;
    assign _6083 = { _6040,
                     _6046,
                     _6052,
                     _6058,
                     _6064,
                     _6070,
                     _6076,
                     _6082 };
    assign _6032 = _6028 == _2199;
    assign _6028 = _3305[1:0];
    assign _6030 = _6028 == _2198;
    assign _6033 = _6030 | _6032;
    assign _6026 = _6022 == _2199;
    assign _6022 = _3305[3:2];
    assign _6024 = _6022 == _2198;
    assign _6027 = _6024 | _6026;
    assign _6020 = _6016 == _2199;
    assign _6016 = _3305[5:4];
    assign _6018 = _6016 == _2198;
    assign _6021 = _6018 | _6020;
    assign _6014 = _6010 == _2199;
    assign _6010 = _3305[7:6];
    assign _6012 = _6010 == _2198;
    assign _6015 = _6012 | _6014;
    assign _6008 = _6004 == _2199;
    assign _6004 = _3305[9:8];
    assign _6006 = _6004 == _2198;
    assign _6009 = _6006 | _6008;
    assign _6002 = _5998 == _2199;
    assign _5998 = _3305[11:10];
    assign _6000 = _5998 == _2198;
    assign _6003 = _6000 | _6002;
    assign _5996 = _5992 == _2199;
    assign _5992 = _3305[13:12];
    assign _5994 = _5992 == _2198;
    assign _5997 = _5994 | _5996;
    assign _5990 = _5986 == _2199;
    assign _5986 = _3305[15:14];
    assign _5988 = _5986 == _2198;
    assign _5991 = _5988 | _5990;
    assign _6034 = { _5991,
                     _5997,
                     _6003,
                     _6009,
                     _6015,
                     _6021,
                     _6027,
                     _6033 };
    assign _5983 = _5979 == _2199;
    assign _5979 = _3271[1:0];
    assign _5981 = _5979 == _2198;
    assign _5984 = _5981 | _5983;
    assign _5977 = _5973 == _2199;
    assign _5973 = _3271[3:2];
    assign _5975 = _5973 == _2198;
    assign _5978 = _5975 | _5977;
    assign _5971 = _5967 == _2199;
    assign _5967 = _3271[5:4];
    assign _5969 = _5967 == _2198;
    assign _5972 = _5969 | _5971;
    assign _5965 = _5961 == _2199;
    assign _5961 = _3271[7:6];
    assign _5963 = _5961 == _2198;
    assign _5966 = _5963 | _5965;
    assign _5959 = _5955 == _2199;
    assign _5955 = _3271[9:8];
    assign _5957 = _5955 == _2198;
    assign _5960 = _5957 | _5959;
    assign _5953 = _5949 == _2199;
    assign _5949 = _3271[11:10];
    assign _5951 = _5949 == _2198;
    assign _5954 = _5951 | _5953;
    assign _5947 = _5943 == _2199;
    assign _5943 = _3271[13:12];
    assign _5945 = _5943 == _2198;
    assign _5948 = _5945 | _5947;
    assign _5941 = _5937 == _2199;
    assign _5937 = _3271[15:14];
    assign _5939 = _5937 == _2198;
    assign _5942 = _5939 | _5941;
    assign _5985 = { _5942,
                     _5948,
                     _5954,
                     _5960,
                     _5966,
                     _5972,
                     _5978,
                     _5984 };
    assign _5934 = _5930 == _2199;
    assign _5930 = _3237[1:0];
    assign _5932 = _5930 == _2198;
    assign _5935 = _5932 | _5934;
    assign _5928 = _5924 == _2199;
    assign _5924 = _3237[3:2];
    assign _5926 = _5924 == _2198;
    assign _5929 = _5926 | _5928;
    assign _5922 = _5918 == _2199;
    assign _5918 = _3237[5:4];
    assign _5920 = _5918 == _2198;
    assign _5923 = _5920 | _5922;
    assign _5916 = _5912 == _2199;
    assign _5912 = _3237[7:6];
    assign _5914 = _5912 == _2198;
    assign _5917 = _5914 | _5916;
    assign _5910 = _5906 == _2199;
    assign _5906 = _3237[9:8];
    assign _5908 = _5906 == _2198;
    assign _5911 = _5908 | _5910;
    assign _5904 = _5900 == _2199;
    assign _5900 = _3237[11:10];
    assign _5902 = _5900 == _2198;
    assign _5905 = _5902 | _5904;
    assign _5898 = _5894 == _2199;
    assign _5894 = _3237[13:12];
    assign _5896 = _5894 == _2198;
    assign _5899 = _5896 | _5898;
    assign _5892 = _5888 == _2199;
    assign _5888 = _3237[15:14];
    assign _5890 = _5888 == _2198;
    assign _5893 = _5890 | _5892;
    assign _5936 = { _5893,
                     _5899,
                     _5905,
                     _5911,
                     _5917,
                     _5923,
                     _5929,
                     _5935 };
    always @* begin
        case (f_winner)
        0:
            _6084 = _5936;
        1:
            _6084 = _5985;
        2:
            _6084 = _6034;
        default:
            _6084 = _6083;
        endcase
    end
    assign _6134 = f_entry_now ? _6133 : _6084;
    assign _6135 = _6134 & f_a_mask;
    assign _5886 = ~ f_a_mask;
    assign _5887 = _205 & _5886;
    assign _6136 = _5887 | _6135;
    assign _6138 = _6136 | _6137;
    assign _5879 = ~ f_slot;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _5880 <= _2207;
        else
            if (_5879)
                _5880 <= _206;
    end
    assign _204 = _5880;
    assign _5881 = f_slot ? _207 : _204;
    assign _205 = _5881;
    assign _6139 = _5884 ? _6138 : _205;
    assign _6141 = f_stop_me ? _2207 : _6139;
    assign _6143 = f_start_ok ? _2207 : _6141;
    assign _206 = _6143;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6146 <= _2207;
        else
            if (f_slot)
                _6146 <= _206;
    end
    assign _207 = _6146;
    assign _4426 = { _676,
                     _676 };
    assign _4427 = { _4426,
                     _4426 };
    assign _4428 = { _4427,
                     _4427 };
    assign _4429 = _678 & _4428;
    assign _4430 = _4429 & _207;
    assign f_poe = _4430 | _4432;
    assign _6149 = f_poe & _6148;
    assign _210 = host_open_drain;
    assign _9341 = ~ _210;
    always @* begin
        case (_4392)
        0:
            _4401 = f_lane0_ck;
        1:
            _4401 = f_lane1_ck;
        default:
            _4401 = _4393;
        endcase
    end
    assign _4399 = f_lane1_out & _4393;
    assign _4398 = ~ f_lane1_out;
    assign _4396 = ~ f_lane0_out;
    assign _4397 = _4396 & _4393;
    assign _4395 = f_lane0_out & _4393;
    assign _4394 = ~ f_lane0_out;
    assign _4393 = f_pout[0:0];
    assign _4392 = _680[2:0];
    always @* begin
        case (_4392)
        0:
            _4400 = _4393;
        1:
            _4400 = f_lane0_out;
        2:
            _4400 = _4394;
        3:
            _4400 = _4395;
        4:
            _4400 = _4397;
        5:
            _4400 = f_lane1_out;
        6:
            _4400 = _4398;
        default:
            _4400 = _4399;
        endcase
    end
    assign _4391 = _682[0:0];
    assign _4402 = _4391 ? _4401 : _4400;
    always @* begin
        case (_4380)
        0:
            _4389 = f_lane0_ck;
        1:
            _4389 = f_lane1_ck;
        default:
            _4389 = _4381;
        endcase
    end
    assign _4387 = f_lane1_out & _4381;
    assign _4386 = ~ f_lane1_out;
    assign _4384 = ~ f_lane0_out;
    assign _4385 = _4384 & _4381;
    assign _4383 = f_lane0_out & _4381;
    assign _4382 = ~ f_lane0_out;
    assign _4381 = f_pout[1:1];
    assign _4380 = _680[5:3];
    always @* begin
        case (_4380)
        0:
            _4388 = _4381;
        1:
            _4388 = f_lane0_out;
        2:
            _4388 = _4382;
        3:
            _4388 = _4383;
        4:
            _4388 = _4385;
        5:
            _4388 = f_lane1_out;
        6:
            _4388 = _4386;
        default:
            _4388 = _4387;
        endcase
    end
    assign _4379 = _682[1:1];
    assign _4390 = _4379 ? _4389 : _4388;
    always @* begin
        case (_4368)
        0:
            _4377 = f_lane0_ck;
        1:
            _4377 = f_lane1_ck;
        default:
            _4377 = _4369;
        endcase
    end
    assign _4375 = f_lane1_out & _4369;
    assign _4374 = ~ f_lane1_out;
    assign _4372 = ~ f_lane0_out;
    assign _4373 = _4372 & _4369;
    assign _4371 = f_lane0_out & _4369;
    assign _4370 = ~ f_lane0_out;
    assign _4369 = f_pout[2:2];
    assign _4368 = _680[8:6];
    always @* begin
        case (_4368)
        0:
            _4376 = _4369;
        1:
            _4376 = f_lane0_out;
        2:
            _4376 = _4370;
        3:
            _4376 = _4371;
        4:
            _4376 = _4373;
        5:
            _4376 = f_lane1_out;
        6:
            _4376 = _4374;
        default:
            _4376 = _4375;
        endcase
    end
    assign _4367 = _682[2:2];
    assign _4378 = _4367 ? _4377 : _4376;
    always @* begin
        case (_4356)
        0:
            _4365 = f_lane0_ck;
        1:
            _4365 = f_lane1_ck;
        default:
            _4365 = _4357;
        endcase
    end
    assign _4363 = f_lane1_out & _4357;
    assign _4362 = ~ f_lane1_out;
    assign _4360 = ~ f_lane0_out;
    assign _4361 = _4360 & _4357;
    assign _4359 = f_lane0_out & _4357;
    assign _4358 = ~ f_lane0_out;
    assign _4357 = f_pout[3:3];
    assign _4356 = _680[11:9];
    always @* begin
        case (_4356)
        0:
            _4364 = _4357;
        1:
            _4364 = f_lane0_out;
        2:
            _4364 = _4358;
        3:
            _4364 = _4359;
        4:
            _4364 = _4361;
        5:
            _4364 = f_lane1_out;
        6:
            _4364 = _4362;
        default:
            _4364 = _4363;
        endcase
    end
    assign _4355 = _682[3:3];
    assign _4366 = _4355 ? _4365 : _4364;
    always @* begin
        case (_4344)
        0:
            _4353 = f_lane0_ck;
        1:
            _4353 = f_lane1_ck;
        default:
            _4353 = _4345;
        endcase
    end
    assign _4351 = f_lane1_out & _4345;
    assign _4350 = ~ f_lane1_out;
    assign _4348 = ~ f_lane0_out;
    assign _4349 = _4348 & _4345;
    assign _4347 = f_lane0_out & _4345;
    assign _4346 = ~ f_lane0_out;
    assign _4345 = f_pout[4:4];
    assign _4344 = _680[14:12];
    always @* begin
        case (_4344)
        0:
            _4352 = _4345;
        1:
            _4352 = f_lane0_out;
        2:
            _4352 = _4346;
        3:
            _4352 = _4347;
        4:
            _4352 = _4349;
        5:
            _4352 = f_lane1_out;
        6:
            _4352 = _4350;
        default:
            _4352 = _4351;
        endcase
    end
    assign _4343 = _682[4:4];
    assign _4354 = _4343 ? _4353 : _4352;
    always @* begin
        case (_4332)
        0:
            _4341 = f_lane0_ck;
        1:
            _4341 = f_lane1_ck;
        default:
            _4341 = _4333;
        endcase
    end
    assign _4339 = f_lane1_out & _4333;
    assign _4338 = ~ f_lane1_out;
    assign _4336 = ~ f_lane0_out;
    assign _4337 = _4336 & _4333;
    assign _4335 = f_lane0_out & _4333;
    assign _4334 = ~ f_lane0_out;
    assign _4333 = f_pout[5:5];
    assign _4332 = _680[17:15];
    always @* begin
        case (_4332)
        0:
            _4340 = _4333;
        1:
            _4340 = f_lane0_out;
        2:
            _4340 = _4334;
        3:
            _4340 = _4335;
        4:
            _4340 = _4337;
        5:
            _4340 = f_lane1_out;
        6:
            _4340 = _4338;
        default:
            _4340 = _4339;
        endcase
    end
    assign _4331 = _682[5:5];
    assign _4342 = _4331 ? _4341 : _4340;
    always @* begin
        case (_4320)
        0:
            _4329 = f_lane0_ck;
        1:
            _4329 = f_lane1_ck;
        default:
            _4329 = _4321;
        endcase
    end
    assign _4327 = f_lane1_out & _4321;
    assign _4326 = ~ f_lane1_out;
    assign _4324 = ~ f_lane0_out;
    assign _4325 = _4324 & _4321;
    assign _4323 = f_lane0_out & _4321;
    assign _4322 = ~ f_lane0_out;
    assign _4321 = f_pout[6:6];
    assign _4320 = _680[20:18];
    always @* begin
        case (_4320)
        0:
            _4328 = _4321;
        1:
            _4328 = f_lane0_out;
        2:
            _4328 = _4322;
        3:
            _4328 = _4323;
        4:
            _4328 = _4325;
        5:
            _4328 = f_lane1_out;
        6:
            _4328 = _4326;
        default:
            _4328 = _4327;
        endcase
    end
    assign _4319 = _682[6:6];
    assign _4330 = _4319 ? _4329 : _4328;
    assign _6168 = _3096 & _212;
    assign _212 = host_lane1_cpha;
    assign _6166 = ~ _212;
    assign _6167 = f_strobe1 ? _6166 : _4315;
    assign _6169 = _6157 ? _6168 : _6167;
    assign _6171 = _6152 ? _1962 : _6169;
    assign _213 = _6171;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4315 <= _1962;
        else
            _4315 <= _213;
    end
    assign _215 = host_lane1_cpol;
    assign f_lane1_ck = _215 ^ _4315;
    assign _6190 = _2776 & _217;
    assign _217 = host_lane0_cpha;
    assign _6188 = ~ _217;
    assign _6189 = f_strobe0 ? _6188 : _4311;
    assign _6191 = _6179 ? _6190 : _6189;
    assign _6193 = _6174 ? _1962 : _6191;
    assign _218 = _6193;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4311 <= _1962;
        else
            _4311 <= _218;
    end
    assign _220 = host_lane0_cpol;
    assign f_lane0_ck = _220 ^ _4311;
    always @* begin
        case (_4292)
        0:
            _4317 = f_lane0_ck;
        1:
            _4317 = f_lane1_ck;
        default:
            _4317 = _4301;
        endcase
    end
    assign _4307 = f_lane1_out & _4301;
    assign _4306 = ~ f_lane1_out;
    assign _4304 = ~ f_lane0_out;
    assign _4305 = _4304 & _4301;
    assign _4303 = f_lane0_out & _4301;
    assign _4302 = ~ f_lane0_out;
    assign _4298 = ~ _4296;
    assign _4299 = _4298 & _221;
    assign _9329 = _9328[3:0];
    assign _9331 = { _9329,
                     _1970 };
    assign _9325 = _9324[5:0];
    assign _9327 = { _9325,
                     _3889 };
    assign _9321 = f_tx_sr[6:0];
    assign _9323 = { _9321,
                     _1962 };
    assign _9320 = f_w_tx_pin[0:0];
    assign _9324 = _9320 ? _9323 : f_tx_sr;
    assign _9319 = f_w_tx_pin[1:1];
    assign _9328 = _9319 ? _9327 : _9324;
    assign _9318 = f_w_tx_pin[2:2];
    assign _9332 = _9318 ? _9331 : _9328;
    assign _9333 = _9332 & _6137;
    assign _3443 = _3442[3:0];
    assign _3445 = { _3443,
                     _1970 };
    assign _3439 = _3438[5:0];
    assign _3441 = { _3439,
                     _3889 };
    assign _3435 = _3434[6:0];
    assign _3437 = { _3435,
                     _1962 };
    assign _3432 = 8'b00001111;
    assign _3431 = 8'b00000011;
    always @* begin
        case (_3429)
        0:
            _3434 = _4163;
        1:
            _3434 = _3431;
        2:
            _3434 = _3432;
        default:
            _3434 = _2205;
        endcase
    end
    assign _3424 = f_w_tx_pin[0:0];
    assign _3438 = _3424 ? _3437 : _3434;
    assign _3423 = f_w_tx_pin[1:1];
    assign _3442 = _3423 ? _3441 : _3438;
    assign _3422 = f_w_tx_pin[2:2];
    assign _3446 = _3422 ? _3445 : _3442;
    assign _3409 = ~ f_entry_now;
    assign f_a_tx_en = _3409 & _3414;
    assign _3447 = f_a_tx_en ? _3446 : _2207;
    assign _6137 = _3447 & _3457;
    assign _9316 = ~ _6137;
    assign _9309 = _3374[1:0];
    assign _9311 = _9309 == _2199;
    assign _9306 = _3374[3:2];
    assign _9308 = _9306 == _2199;
    assign _9303 = _3374[5:4];
    assign _9305 = _9303 == _2199;
    assign _9300 = _3374[7:6];
    assign _9302 = _9300 == _2199;
    assign _9297 = _3374[9:8];
    assign _9299 = _9297 == _2199;
    assign _9294 = _3374[11:10];
    assign _9296 = _9294 == _2199;
    assign _9291 = _3374[13:12];
    assign _9293 = _9291 == _2199;
    assign _9288 = _3374[15:14];
    assign _9290 = _9288 == _2199;
    assign _9312 = { _9290,
                     _9293,
                     _9296,
                     _9299,
                     _9302,
                     _9305,
                     _9308,
                     _9311 };
    assign _9283 = _3339[1:0];
    assign _9285 = _9283 == _2199;
    assign _9280 = _3339[3:2];
    assign _9282 = _9280 == _2199;
    assign _9277 = _3339[5:4];
    assign _9279 = _9277 == _2199;
    assign _9274 = _3339[7:6];
    assign _9276 = _9274 == _2199;
    assign _9271 = _3339[9:8];
    assign _9273 = _9271 == _2199;
    assign _9268 = _3339[11:10];
    assign _9270 = _9268 == _2199;
    assign _9265 = _3339[13:12];
    assign _9267 = _9265 == _2199;
    assign _9262 = _3339[15:14];
    assign _9264 = _9262 == _2199;
    assign _9286 = { _9264,
                     _9267,
                     _9270,
                     _9273,
                     _9276,
                     _9279,
                     _9282,
                     _9285 };
    assign _9258 = _3305[1:0];
    assign _9260 = _9258 == _2199;
    assign _9255 = _3305[3:2];
    assign _9257 = _9255 == _2199;
    assign _9252 = _3305[5:4];
    assign _9254 = _9252 == _2199;
    assign _9249 = _3305[7:6];
    assign _9251 = _9249 == _2199;
    assign _9246 = _3305[9:8];
    assign _9248 = _9246 == _2199;
    assign _9243 = _3305[11:10];
    assign _9245 = _9243 == _2199;
    assign _9240 = _3305[13:12];
    assign _9242 = _9240 == _2199;
    assign _9237 = _3305[15:14];
    assign _9239 = _9237 == _2199;
    assign _9261 = { _9239,
                     _9242,
                     _9245,
                     _9248,
                     _9251,
                     _9254,
                     _9257,
                     _9260 };
    assign _9233 = _3271[1:0];
    assign _9235 = _9233 == _2199;
    assign _9230 = _3271[3:2];
    assign _9232 = _9230 == _2199;
    assign _9227 = _3271[5:4];
    assign _9229 = _9227 == _2199;
    assign _9224 = _3271[7:6];
    assign _9226 = _9224 == _2199;
    assign _9221 = _3271[9:8];
    assign _9223 = _9221 == _2199;
    assign _9218 = _3271[11:10];
    assign _9220 = _9218 == _2199;
    assign _9215 = _3271[13:12];
    assign _9217 = _9215 == _2199;
    assign _9212 = _3271[15:14];
    assign _9214 = _9212 == _2199;
    assign _9236 = { _9214,
                     _9217,
                     _9220,
                     _9223,
                     _9226,
                     _9229,
                     _9232,
                     _9235 };
    assign _9208 = _3237[1:0];
    assign _9210 = _9208 == _2199;
    assign _9205 = _3237[3:2];
    assign _9207 = _9205 == _2199;
    assign _9202 = _3237[5:4];
    assign _9204 = _9202 == _2199;
    assign _9199 = _3237[7:6];
    assign _9201 = _9199 == _2199;
    assign _9196 = _3237[9:8];
    assign _9198 = _9196 == _2199;
    assign _9193 = _3237[11:10];
    assign _9195 = _9193 == _2199;
    assign _9190 = _3237[13:12];
    assign _9192 = _9190 == _2199;
    assign _9187 = _3237[15:14];
    assign _9189 = _9187 == _2199;
    assign _9211 = { _9189,
                     _9192,
                     _9195,
                     _9198,
                     _9201,
                     _9204,
                     _9207,
                     _9210 };
    always @* begin
        case (f_winner)
        0:
            _9287 = _9211;
        1:
            _9287 = _9236;
        2:
            _9287 = _9261;
        default:
            _9287 = _9286;
        endcase
    end
    assign _9313 = f_entry_now ? _9312 : _9287;
    assign _9314 = _9313 & f_a_mask;
    assign _3452 = { f_slot,
                     f_slot };
    assign _3453 = { _3452,
                     _3452 };
    assign _3454 = { _3453,
                     _3453 };
    assign _3455 = _678 ^ _3454;
    assign _3449 = { _676,
                     _676 };
    assign _3450 = { _3449,
                     _3449 };
    assign _3451 = { _3450,
                     _3450 };
    assign _3456 = _3451 & _3455;
    assign _3457 = ~ _3456;
    assign _3403 = _3374[1:0];
    assign _3405 = _3403 == _3889;
    assign _3406 = ~ _3405;
    assign _3399 = _3374[3:2];
    assign _3401 = _3399 == _3889;
    assign _3402 = ~ _3401;
    assign _3395 = _3374[5:4];
    assign _3397 = _3395 == _3889;
    assign _3398 = ~ _3397;
    assign _3391 = _3374[7:6];
    assign _3393 = _3391 == _3889;
    assign _3394 = ~ _3393;
    assign _3387 = _3374[9:8];
    assign _3389 = _3387 == _3889;
    assign _3390 = ~ _3389;
    assign _3383 = _3374[11:10];
    assign _3385 = _3383 == _3889;
    assign _3386 = ~ _3385;
    assign _3379 = _3374[13:12];
    assign _3381 = _3379 == _3889;
    assign _3382 = ~ _3381;
    assign _3374 = f_rec[15:0];
    assign _3375 = _3374[15:14];
    assign _3377 = _3375 == _3889;
    assign _3378 = ~ _3377;
    assign _3407 = { _3378,
                     _3382,
                     _3386,
                     _3390,
                     _3394,
                     _3398,
                     _3402,
                     _3406 };
    assign _3368 = _3339[1:0];
    assign _3370 = _3368 == _3889;
    assign _3371 = ~ _3370;
    assign _3364 = _3339[3:2];
    assign _3366 = _3364 == _3889;
    assign _3367 = ~ _3366;
    assign _3360 = _3339[5:4];
    assign _3362 = _3360 == _3889;
    assign _3363 = ~ _3362;
    assign _3356 = _3339[7:6];
    assign _3358 = _3356 == _3889;
    assign _3359 = ~ _3358;
    assign _3352 = _3339[9:8];
    assign _3354 = _3352 == _3889;
    assign _3355 = ~ _3354;
    assign _3348 = _3339[11:10];
    assign _3350 = _3348 == _3889;
    assign _3351 = ~ _3350;
    assign _3344 = _3339[13:12];
    assign _3346 = _3344 == _3889;
    assign _3347 = ~ _3346;
    assign _3339 = _1407[77:62];
    assign _3340 = _3339[15:14];
    assign _3342 = _3340 == _3889;
    assign _3343 = ~ _3342;
    assign _3372 = { _3343,
                     _3347,
                     _3351,
                     _3355,
                     _3359,
                     _3363,
                     _3367,
                     _3371 };
    assign _3334 = _3305[1:0];
    assign _3336 = _3334 == _3889;
    assign _3337 = ~ _3336;
    assign _3330 = _3305[3:2];
    assign _3332 = _3330 == _3889;
    assign _3333 = ~ _3332;
    assign _3326 = _3305[5:4];
    assign _3328 = _3326 == _3889;
    assign _3329 = ~ _3328;
    assign _3322 = _3305[7:6];
    assign _3324 = _3322 == _3889;
    assign _3325 = ~ _3324;
    assign _3318 = _3305[9:8];
    assign _3320 = _3318 == _3889;
    assign _3321 = ~ _3320;
    assign _3314 = _3305[11:10];
    assign _3316 = _3314 == _3889;
    assign _3317 = ~ _3316;
    assign _3310 = _3305[13:12];
    assign _3312 = _3310 == _3889;
    assign _3313 = ~ _3312;
    assign _3305 = _1395[77:62];
    assign _3306 = _3305[15:14];
    assign _3308 = _3306 == _3889;
    assign _3309 = ~ _3308;
    assign _3338 = { _3309,
                     _3313,
                     _3317,
                     _3321,
                     _3325,
                     _3329,
                     _3333,
                     _3337 };
    assign _3300 = _3271[1:0];
    assign _3302 = _3300 == _3889;
    assign _3303 = ~ _3302;
    assign _3296 = _3271[3:2];
    assign _3298 = _3296 == _3889;
    assign _3299 = ~ _3298;
    assign _3292 = _3271[5:4];
    assign _3294 = _3292 == _3889;
    assign _3295 = ~ _3294;
    assign _3288 = _3271[7:6];
    assign _3290 = _3288 == _3889;
    assign _3291 = ~ _3290;
    assign _3284 = _3271[9:8];
    assign _3286 = _3284 == _3889;
    assign _3287 = ~ _3286;
    assign _3280 = _3271[11:10];
    assign _3282 = _3280 == _3889;
    assign _3283 = ~ _3282;
    assign _3276 = _3271[13:12];
    assign _3278 = _3276 == _3889;
    assign _3279 = ~ _3278;
    assign _3271 = _1386[77:62];
    assign _3272 = _3271[15:14];
    assign _3274 = _3272 == _3889;
    assign _3275 = ~ _3274;
    assign _3304 = { _3275,
                     _3279,
                     _3283,
                     _3287,
                     _3291,
                     _3295,
                     _3299,
                     _3303 };
    assign _3266 = _3237[1:0];
    assign _3268 = _3266 == _3889;
    assign _3269 = ~ _3268;
    assign _3262 = _3237[3:2];
    assign _3264 = _3262 == _3889;
    assign _3265 = ~ _3264;
    assign _3258 = _3237[5:4];
    assign _3260 = _3258 == _3889;
    assign _3261 = ~ _3260;
    assign _3254 = _3237[7:6];
    assign _3256 = _3254 == _3889;
    assign _3257 = ~ _3256;
    assign _3250 = _3237[9:8];
    assign _3252 = _3250 == _3889;
    assign _3253 = ~ _3252;
    assign _3246 = _3237[11:10];
    assign _3248 = _3246 == _3889;
    assign _3249 = ~ _3248;
    assign _3242 = _3237[13:12];
    assign _3244 = _3242 == _3889;
    assign _3245 = ~ _3244;
    assign _3237 = _751[77:62];
    assign _3238 = _3237[15:14];
    assign _3240 = _3238 == _3889;
    assign _3241 = ~ _3240;
    assign _3270 = { _3241,
                     _3245,
                     _3249,
                     _3253,
                     _3257,
                     _3261,
                     _3265,
                     _3269 };
    always @* begin
        case (f_winner)
        0:
            _3373 = _3270;
        1:
            _3373 = _3304;
        2:
            _3373 = _3338;
        default:
            _3373 = _3372;
        endcase
    end
    assign _3408 = f_entry_now ? _3407 : _3373;
    assign f_a_mask = _3408 & _3457;
    assign _9185 = ~ f_a_mask;
    assign _9186 = _222 & _9185;
    assign _9315 = _9186 | _9314;
    assign _9317 = _9315 & _9316;
    assign _9334 = _9317 | _9333;
    assign _6196 = ~ f_slot;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6197 <= _2207;
        else
            if (_6196)
                _6197 <= _673;
    end
    assign _221 = _6197;
    assign _6198 = f_slot ? _674 : _221;
    assign _222 = _6198;
    assign _3234 = _254 == _3889;
    assign f_drive = _3234 | _1319;
    assign _5884 = f_act_en & f_drive;
    assign _9335 = _5884 ? _9334 : _222;
    assign _3654 = _3653 & _676;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3657 <= _1962;
        else
            _3657 <= _3654;
    end
    assign _3658 = f_slot & _3657;
    assign _3648 = _3647 & f_slot;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3651 <= _1962;
        else
            _3651 <= _3648;
    end
    assign _224 = host_cover_en;
    assign _226 = host_trace_en;
    assign _3645 = _226 & _224;
    assign _3646 = ~ _3645;
    assign _3637 = { gnd,
                     _2174 };
    assign _3636 = { gnd,
                     _2166 };
    assign _3638 = _3636 + _3637;
    assign _3639 = _2322 < _3638;
    assign _3640 = ~ _3639;
    assign _6199 = _482 & _697;
    assign _6200 = _6199 ? _230 : _2166;
    assign _227 = _6200;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2166 <= _2194;
        else
            _2166 <= _227;
    end
    assign _3633 = _2166 < _2171;
    assign _3634 = ~ _3633;
    assign _3630 = { gnd,
                     _337 };
    assign _3631 = _3630 < _2174;
    assign _2172 = 7'b1000000;
    assign _6205 = _2172 < _230;
    assign _6203 = _230 == _2194;
    assign _6206 = _6203 | _6205;
    assign _6208 = _6206 ? _2172 : _230;
    assign _6201 = _480 & _697;
    assign _6209 = _6201 ? _6208 : _2174;
    assign _228 = _6209;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2174 <= _2172;
        else
            _2174 <= _228;
    end
    assign _3628 = { gnd,
                     _333 };
    assign _3629 = _3628 < _2174;
    assign _3632 = _3629 & _3631;
    assign _3635 = _3632 & _3634;
    assign _3641 = _3635 & _3640;
    assign _3627 = ~ _676;
    assign _3642 = _3627 | _3641;
    assign _3623 = { gnd,
                     _2171 };
    assign _3624 = _2322 < _3623;
    assign _3625 = ~ _3624;
    assign _3620 = { gnd,
                     _339 };
    assign _3621 = _3620 < _2171;
    assign _6214 = _2172 < _230;
    assign _230 = host_main_locs;
    assign _6212 = _230 == _2194;
    assign _6215 = _6212 | _6214;
    assign _6217 = _6215 ? _2172 : _230;
    assign _6210 = _484 & _697;
    assign _6218 = _6210 ? _6217 : _2171;
    assign _231 = _6218;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2171 <= _2172;
        else
            _2171 <= _231;
    end
    assign _3618 = { gnd,
                     _335 };
    assign _3619 = _3618 < _2171;
    assign _3622 = _3619 & _3621;
    assign _3626 = _3622 & _3625;
    assign _3643 = _3626 & _3642;
    assign _233 = host_crc_expect;
    assign _9176 = 32'b11111111111111111111111111111111;
    assign _6330 = 32'b11101101101110001000001100100000;
    assign _6328 = _6322[31:1];
    assign _6329 = { _1962,
                     _6328 };
    assign _6331 = _6329 ^ _6330;
    assign _6325 = _6322[31:1];
    assign _6326 = { _1962,
                     _6325 };
    assign _6318 = _6312[31:1];
    assign _6319 = { _1962,
                     _6318 };
    assign _6321 = _6319 ^ _6330;
    assign _6315 = _6312[31:1];
    assign _6316 = { _1962,
                     _6315 };
    assign _6308 = _6302[31:1];
    assign _6309 = { _1962,
                     _6308 };
    assign _6311 = _6309 ^ _6330;
    assign _6305 = _6302[31:1];
    assign _6306 = { _1962,
                     _6305 };
    assign _6298 = _6292[31:1];
    assign _6299 = { _1962,
                     _6298 };
    assign _6301 = _6299 ^ _6330;
    assign _6295 = _6292[31:1];
    assign _6296 = { _1962,
                     _6295 };
    assign _6288 = _6282[31:1];
    assign _6289 = { _1962,
                     _6288 };
    assign _6291 = _6289 ^ _6330;
    assign _6285 = _6282[31:1];
    assign _6286 = { _1962,
                     _6285 };
    assign _6278 = _6272[31:1];
    assign _6279 = { _1962,
                     _6278 };
    assign _6281 = _6279 ^ _6330;
    assign _6275 = _6272[31:1];
    assign _6276 = { _1962,
                     _6275 };
    assign _6268 = _6262[31:1];
    assign _6269 = { _1962,
                     _6268 };
    assign _6271 = _6269 ^ _6330;
    assign _6265 = _6262[31:1];
    assign _6266 = { _1962,
                     _6265 };
    assign _6258 = _6252[31:1];
    assign _6259 = { _1962,
                     _6258 };
    assign _6261 = _6259 ^ _6330;
    assign _6255 = _6252[31:1];
    assign _6256 = { _1962,
                     _6255 };
    assign _6249 = _385[127:120];
    assign _6248 = _385[119:112];
    assign _6247 = _385[111:104];
    assign _6246 = _385[103:96];
    assign _6245 = _385[95:88];
    assign _6244 = _385[87:80];
    assign _6243 = _385[79:72];
    assign _6242 = _385[71:64];
    assign _6241 = _385[63:56];
    assign _6240 = _385[55:48];
    assign _6239 = _385[47:40];
    assign _6238 = _385[39:32];
    assign _6237 = _385[31:24];
    assign _6236 = _385[23:16];
    assign _6235 = _385[15:8];
    assign _6234 = _385[7:0];
    assign _6231 = f_sw_cnt[3:0];
    assign _6233 = _6231 - _3904;
    always @* begin
        case (_6233)
        0:
            _6250 = _6234;
        1:
            _6250 = _6235;
        2:
            _6250 = _6236;
        3:
            _6250 = _6237;
        4:
            _6250 = _6238;
        5:
            _6250 = _6239;
        6:
            _6250 = _6240;
        7:
            _6250 = _6241;
        8:
            _6250 = _6242;
        9:
            _6250 = _6243;
        10:
            _6250 = _6244;
        11:
            _6250 = _6245;
        12:
            _6250 = _6246;
        13:
            _6250 = _6247;
        14:
            _6250 = _6248;
        default:
            _6250 = _6249;
        endcase
    end
    assign _6251 = { _735,
                     _6250 };
    assign _6228 = f_sw_cnt == _1977;
    assign _6229 = ~ _6228;
    assign _6333 = _6229 ? _6332 : _6226;
    assign _6226 = _6221 ? _9176 : _6224;
    assign _6334 = f_sweeping ? _6333 : _6226;
    assign _234 = _6334;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6224 <= _9176;
        else
            _6224 <= _234;
    end
    assign _6252 = _6224 ^ _6251;
    assign _6253 = _6252[0:0];
    assign _6262 = _6253 ? _6261 : _6256;
    assign _6263 = _6262[0:0];
    assign _6272 = _6263 ? _6271 : _6266;
    assign _6273 = _6272[0:0];
    assign _6282 = _6273 ? _6281 : _6276;
    assign _6283 = _6282[0:0];
    assign _6292 = _6283 ? _6291 : _6286;
    assign _6293 = _6292[0:0];
    assign _6302 = _6293 ? _6301 : _6296;
    assign _6303 = _6302[0:0];
    assign _6312 = _6303 ? _6311 : _6306;
    assign _6313 = _6312[0:0];
    assign _6322 = _6313 ? _6321 : _6316;
    assign _6323 = _6322[0:0];
    assign _6332 = _6323 ? _6331 : _6326;
    assign _9177 = _6332 ^ _9176;
    assign f_sw_match = _9177 == _233;
    assign _9179 = f_sw_last ? f_sw_match : _9175;
    assign _9181 = _9163 ? _1962 : _9179;
    assign _9170 = f_store_we | _237;
    assign _9171 = _9170 | f_spec_we;
    assign _9173 = _9171 ? _1962 : f_image_valid;
    assign _9175 = _6221 ? _1962 : _9173;
    assign _6337 = 13'b0000000000001;
    assign _6338 = f_sw_cnt + _6337;
    assign _6336 = _6221 ? _1977 : f_sw_cnt;
    assign _6339 = f_sweeping ? _6338 : _6336;
    assign _235 = _6339;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_sw_cnt <= _1977;
        else
            f_sw_cnt <= _235;
    end
    assign f_sw_last = f_sw_cnt == _2324;
    assign _9166 = f_sw_last ? _1962 : _9159;
    assign _237 = host_crc_expect_we;
    assign _9160 = _667 | _620;
    assign _9161 = _9160 | _237;
    assign _9162 = _9161 | f_spec_we;
    assign _9163 = f_sweeping & _9162;
    assign _9168 = _9163 ? _1962 : _9166;
    assign _6220 = ~ f_sweeping;
    assign _695 = x_o0 == _3889;
    assign _690 = ~ _676;
    assign _696 = _690 | _695;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _9156 <= _3889;
        else
            _9156 <= x_o0;
    end
    assign _9147 = _9082 ? _3608 : _2199;
    assign _9148 = f_entry_now ? _9147 : x_v0;
    assign _9142 = _6366 ? _2198 : x_v0;
    assign _9133 = f_policy == _3608;
    assign _9135 = _9133 ? _3889 : x_v0;
    assign _9132 = f_policy == _2199;
    assign _9137 = _9132 ? _2198 : _9135;
    assign _9131 = f_policy == _3889;
    assign _9139 = _9131 ? _3889 : _9137;
    assign _9140 = f_viol_now ? _9139 : x_v0;
    assign _9143 = _2153 ? _9142 : _9140;
    assign _9128 = _7796 ? _2198 : x_v0;
    assign _9129 = f_cmp_run ? _9128 : x_v0;
    assign _9126 = x_v0 == _3608;
    assign _9130 = _9126 ? _9129 : x_v0;
    assign _9125 = x_v0 == _2199;
    assign _9144 = _9125 ? _9143 : _9130;
    assign _9124 = x_v0 == _2198;
    assign _9149 = _9124 ? _9148 : _9144;
    assign _9120 = f_policy == _2199;
    assign _9118 = f_policy == _2198;
    assign _9121 = _9118 | _9120;
    assign _9122 = ~ _9121;
    assign _2147 = _2146 == x_v2;
    assign _2148 = ~ _2147;
    assign _2145 = f_chgmask3 == _2207;
    assign _2149 = _2145 | _2148;
    assign _2140 = ~ f_chgmask3;
    assign _2139 = f_changed & f_watch;
    assign _2141 = _2139 & _2140;
    assign _2143 = _2141 == _2207;
    assign _2150 = _2143 & _2149;
    assign _2138 = ~ f_late;
    assign _2151 = _2138 | _2150;
    assign _2133 = f_chgmask3 & f_multi_eff;
    assign _2135 = _2133 == _2207;
    assign _2126 = _2079 == _1957;
    assign _2121 = 16'b0000000000000000;
    assign _2122 = _2079 == _2121;
    assign _2123 = _2122 & _2104;
    assign _2120 = _2010 == _2068;
    assign _2124 = _2120 | _2123;
    assign _2127 = _2009 ? _2126 : _2124;
    assign _2119 = _1358 == _1970;
    assign _2128 = _2119 | _2127;
    assign _2116 = _2079 == _1957;
    assign _2112 = _2079 == _2121;
    assign _2113 = _2112 & _2104;
    assign _2110 = _2010 == _2068;
    assign _2114 = _2110 | _2113;
    assign _2117 = _2009 ? _2116 : _2114;
    assign _2108 = _2043 == _1957;
    assign _2103 = { _2214,
                     f_adjage3 };
    assign _2104 = _2007 < _2103;
    assign _2101 = _2043 == _2121;
    assign _2105 = _2101 & _2104;
    assign _2099 = _2010 == _2036;
    assign _2106 = _2099 | _2105;
    assign _2109 = _2009 ? _2108 : _2106;
    assign _2098 = f_slot ? _244 : _246;
    always @* begin
        case (_2098)
        0:
            _2129 = vdd;
        1:
            _2129 = _2109;
        2:
            _2129 = _2117;
        default:
            _2129 = _2128;
        endcase
    end
    assign _2096 = _2079 == _1957;
    assign _2094 = ~ _1319;
    assign _2097 = _2094 | _2096;
    assign _2130 = _2097 | _2129;
    assign _2087 = _1407[61:61];
    assign _2086 = _2084 == _1970;
    assign _2088 = _2086 & _2087;
    assign _2089 = _2088 & f_tx_last;
    assign _2090 = ~ _2089;
    assign _2084 = _1407[60:57];
    always @* begin
        case (_2084)
        0:
            _2091 = _2090;
        1:
            _2091 = _1160;
        2:
            _2091 = _1161;
        3:
            _2091 = _1162;
        4:
            _2091 = _1174;
        5:
            _2091 = _1181;
        6:
            _2091 = f_flag6;
        7:
            _2091 = f_match_a;
        8:
            _2091 = _1232;
        9:
            _2091 = _1240;
        10:
            _2091 = _1248;
        11:
            _2091 = _1256;
        12:
            _2091 = _1266;
        13:
            _2091 = f_flag13;
        14:
            _2091 = _1301;
        default:
            _2091 = f_flag15;
        endcase
    end
    assign _2092 = _2091 ^ _2087;
    assign _2076 = { _2072,
                     gnd };
    assign _2075 = { gnd,
                     _2072 };
    assign _2077 = _2039 ? _2076 : _2075;
    assign _2073 = 15'b111111111111111;
    assign _2072 = _1407[37:23];
    assign _2074 = _2072 == _2073;
    assign _2079 = _2074 ? _1957 : _2077;
    assign _2081 = _2079 == _1957;
    assign _2066 = 17'b00000000000000000;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2067 <= _2066;
        else
            _2067 <= _2064;
    end
    assign _2056 = { _2052,
                     gnd };
    assign _2055 = { gnd,
                     _2052 };
    assign _2057 = _2016 ? _2056 : _2055;
    assign _2051 = _804[65:51];
    assign _2050 = x_v3[65:51];
    assign _2048 = f_beat == _3824;
    assign _2049 = _796 & _2048;
    assign _2052 = _2049 ? _2051 : _2050;
    assign _2054 = _2052 == _2073;
    assign _2059 = _2054 ? _1957 : _2057;
    assign _2060 = { gnd,
                     _2059 };
    assign _2061 = _2060 + _2028;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2064 <= _2066;
        else
            _2064 <= _2061;
    end
    assign _2068 = _676 ? _2067 : _2064;
    assign _2069 = _2068 < _2010;
    assign _2070 = ~ _2069;
    assign _2042 = { _2040,
                     gnd };
    assign _2040 = _1407[22:8];
    assign _2041 = { gnd,
                     _2040 };
    assign _2039 = _1407[38:38];
    assign _2043 = _2039 ? _2042 : _2041;
    assign _2045 = _2043 == _2121;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2035 <= _2066;
        else
            _2035 <= _2032;
    end
    assign _2028 = { _1977,
                     _1924 };
    assign _2024 = { _2022,
                     gnd };
    assign _2021 = _804[50:36];
    assign _2020 = x_v3[50:36];
    assign _2018 = f_beat == _3824;
    assign _2019 = _796 & _2018;
    assign _2022 = _2019 ? _2021 : _2020;
    assign _2023 = { gnd,
                     _2022 };
    assign _2015 = _804[66:66];
    assign _2014 = x_v3[66:66];
    assign _2012 = f_beat == _3824;
    assign _2013 = _796 & _2012;
    assign _2016 = _2013 ? _2015 : _2014;
    assign _2025 = _2016 ? _2024 : _2023;
    assign _2026 = { gnd,
                     _2025 };
    assign _2029 = _2026 + _2028;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2032 <= _2066;
        else
            _2032 <= _2029;
    end
    assign _2036 = _676 ? _2035 : _2032;
    assign _2010 = { gnd,
                     _2007 };
    assign _2037 = _2010 < _2036;
    assign _2038 = ~ _2037;
    assign _2046 = _2038 | _2045;
    assign _2071 = _2046 & _2070;
    assign _1945 = _1407[56:55];
    always @* begin
        case (_1945)
        0:
            _2007 = f_clk0;
        1:
            _2007 = x_v9;
        2:
            _2007 = x_v8;
        default:
            _2007 = x_v8;
        endcase
    end
    assign _2009 = _2007 == _1957;
    assign _2082 = _2009 ? _2081 : _2071;
    assign _2001 = f_changed_all & f_chgmask3;
    assign _2003 = _2001 == _2207;
    assign _2004 = ~ _2003;
    assign _2000 = f_chgmask3 == _2207;
    assign _2005 = _2000 | _2004;
    assign _1994 = _1407[46:39];
    assign _1992 = _1407[54:47];
    assign _1993 = f_pins_s ^ _1992;
    assign _1995 = _1993 & _1994;
    assign _1997 = _1995 == _2207;
    assign _1998 = f_valid3 & _1997;
    assign _2006 = _1998 & _2005;
    assign _2083 = _2006 & _2082;
    assign _2093 = _2083 & _2092;
    assign _2131 = _2093 & _2130;
    assign _2132 = f_in_eval & _2131;
    assign _2136 = _2132 & _2135;
    assign _2137 = _2136 & _1431;
    assign f_fire3 = _2137 & _2151;
    assign _1442 = _1441 == x_v2;
    assign _1443 = ~ _1442;
    assign _1440 = f_chgmask0 == _2207;
    assign _1444 = _1440 | _1443;
    assign _1435 = ~ f_chgmask0;
    assign _1434 = f_changed & f_watch;
    assign _1436 = _1434 & _1435;
    assign _1438 = _1436 == _2207;
    assign _1445 = _1438 & _1444;
    assign _1433 = ~ f_late;
    assign _1446 = _1433 | _1445;
    assign _1376 = f_chgmask0 & f_multi_eff;
    assign _1378 = _1376 == _2207;
    assign _1367 = _1147 == _1957;
    assign _1363 = _1147 == _2121;
    assign _1364 = _1363 & _1337;
    assign _1361 = _788 == _1136;
    assign _1365 = _1361 | _1364;
    assign _1368 = _786 ? _1367 : _1365;
    assign _1360 = _1358 == _1970;
    assign _1369 = _1360 | _1368;
    assign _1349 = _1147 == _1957;
    assign _1345 = _1147 == _2121;
    assign _1346 = _1345 & _1337;
    assign _1343 = _788 == _1136;
    assign _1347 = _1343 | _1346;
    assign _1350 = _786 ? _1349 : _1347;
    assign _1341 = _1111 == _1957;
    assign _1336 = { _2214,
                     f_adjage0 };
    assign _1337 = _784 < _1336;
    assign _1327 = _1111 == _2121;
    assign _1338 = _1327 & _1337;
    assign _1325 = _788 == _1104;
    assign _1339 = _1325 | _1338;
    assign _1342 = _786 ? _1341 : _1339;
    assign _1324 = f_slot ? _244 : _246;
    always @* begin
        case (_1324)
        0:
            _1370 = vdd;
        1:
            _1370 = _1342;
        2:
            _1370 = _1350;
        default:
            _1370 = _1369;
        endcase
    end
    assign _1322 = _1147 == _1957;
    assign _1320 = ~ _1319;
    assign _1323 = _1320 | _1322;
    assign _1371 = _1323 | _1370;
    assign _1155 = _751[61:61];
    assign _1154 = _1152 == _1970;
    assign _1156 = _1154 & _1155;
    assign _1157 = _1156 & f_tx_last;
    assign _1158 = ~ _1157;
    assign _1152 = _751[60:57];
    always @* begin
        case (_1152)
        0:
            _1315 = _1158;
        1:
            _1315 = _1160;
        2:
            _1315 = _1161;
        3:
            _1315 = _1162;
        4:
            _1315 = _1174;
        5:
            _1315 = _1181;
        6:
            _1315 = f_flag6;
        7:
            _1315 = f_match_a;
        8:
            _1315 = _1232;
        9:
            _1315 = _1240;
        10:
            _1315 = _1248;
        11:
            _1315 = _1256;
        12:
            _1315 = _1266;
        13:
            _1315 = f_flag13;
        14:
            _1315 = _1301;
        default:
            _1315 = f_flag15;
        endcase
    end
    assign _1316 = _1315 ^ _1155;
    assign _1144 = { _1140,
                     gnd };
    assign _1143 = { gnd,
                     _1140 };
    assign _1145 = _1107 ? _1144 : _1143;
    assign _1140 = _751[37:23];
    assign _1142 = _1140 == _2073;
    assign _1147 = _1142 ? _1957 : _1145;
    assign _1149 = _1147 == _1957;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1135 <= _2066;
        else
            _1135 <= _1132;
    end
    assign _1124 = { _1120,
                     gnd };
    assign _1123 = { gnd,
                     _1120 };
    assign _1125 = _806 ? _1124 : _1123;
    assign _1119 = _804[93:79];
    assign _1118 = x_v6[93:79];
    assign _1116 = f_beat == _3833;
    assign _1117 = _796 & _1116;
    assign _1120 = _1117 ? _1119 : _1118;
    assign _1122 = _1120 == _2073;
    assign _1127 = _1122 ? _1957 : _1125;
    assign _1128 = { gnd,
                     _1127 };
    assign _1129 = _1128 + _1096;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1132 <= _2066;
        else
            _1132 <= _1129;
    end
    assign _1136 = _676 ? _1135 : _1132;
    assign _1137 = _1136 < _788;
    assign _1138 = ~ _1137;
    assign _1110 = { _1108,
                     gnd };
    assign _1108 = _751[22:8];
    assign _1109 = { gnd,
                     _1108 };
    assign _1107 = _751[38:38];
    assign _1111 = _1107 ? _1110 : _1109;
    assign _1113 = _1111 == _2121;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1103 <= _2066;
        else
            _1103 <= _1100;
    end
    assign _1096 = { _1977,
                     _1095 };
    assign _814 = { _812,
                    gnd };
    assign _811 = _804[78:64];
    assign _810 = x_v6[78:64];
    assign _808 = f_beat == _3833;
    assign _809 = _796 & _808;
    assign _812 = _809 ? _811 : _810;
    assign _813 = { gnd,
                    _812 };
    assign _805 = _804[94:94];
    assign _800 = x_v6[94:94];
    assign _798 = f_beat == _3833;
    assign _799 = _796 & _798;
    assign _806 = _799 ? _805 : _800;
    assign _815 = _806 ? _814 : _813;
    assign _816 = { gnd,
                    _815 };
    assign _1097 = _816 + _1096;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1100 <= _2066;
        else
            _1100 <= _1097;
    end
    assign _1104 = _676 ? _1103 : _1100;
    assign _788 = { gnd,
                    _784 };
    assign _1105 = _788 < _1104;
    assign _1106 = ~ _1105;
    assign _1114 = _1106 | _1113;
    assign _1139 = _1114 & _1138;
    assign _783 = _751[56:55];
    always @* begin
        case (_783)
        0:
            _784 = f_clk0;
        1:
            _784 = x_v9;
        2:
            _784 = x_v8;
        default:
            _784 = x_v8;
        endcase
    end
    assign _786 = _784 == _1957;
    assign _1150 = _786 ? _1149 : _1139;
    assign _777 = f_changed_all & f_chgmask0;
    assign _779 = _777 == _2207;
    assign _780 = ~ _779;
    assign _765 = f_chgmask0 == _2207;
    assign _781 = _765 | _780;
    assign _758 = _751[46:39];
    assign _756 = _751[54:47];
    assign _757 = f_pins_s ^ _756;
    assign _759 = _757 & _758;
    assign _761 = _759 == _2207;
    assign _753 = 6'b000000;
    assign _9111 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _9112 <= _9111;
        else
            _9112 <= x_o3;
    end
    assign _9108 = _9102 ? _804 : x_v3;
    assign _9105 = _9102 ? _804 : x_v3;
    assign _9106 = f_late ? _9105 : x_v3;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _9094 <= _3835;
        else
            _9094 <= x_o1;
    end
    assign _9082 = f_policy == _3608;
    assign _9084 = _9082 ? _3835 : _9080;
    assign _9080 = f_beat + _3833;
    assign _9085 = f_entry_now ? _9084 : _9080;
    assign _9076 = _6366 ? _3835 : _9070;
    assign _9071 = f_policy == _2199;
    assign _9073 = _9071 ? _3835 : _9070;
    assign _9069 = f_beat + _3833;
    assign _9070 = f_late ? _9069 : f_beat;
    assign _4485 = f_changed_all & f_watch;
    assign _4487 = _4485 == _2207;
    assign _4488 = ~ _4487;
    assign _4483 = ~ _2153;
    assign _4481 = ~ f_late;
    assign _4482 = f_in_eval & _4481;
    assign _4484 = _4482 & _4483;
    assign f_unexp_now = _4484 & _4488;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6354 <= _1962;
        else
            _6354 <= x_o17;
    end
    assign _6343 = ~ f_amb_now;
    assign _6344 = _4480 & _6343;
    assign _6346 = _6344 ? _3844 : _6342;
    assign _6347 = _2153 ? _6342 : _6346;
    assign _6342 = f_act_en ? _1962 : x_v17;
    assign _6340 = x_v0 == _2199;
    assign _6348 = _6340 ? _6347 : _6342;
    assign _238 = _6348;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o17 <= _1962;
        else
            x_o17 <= _238;
    end
    assign _6355 = _676 ? _6354 : x_o17;
    assign x_v17 = _6355;
    assign _4479 = ~ x_v17;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _9057 <= _2121;
        else
            _9057 <= ck0_reg;
    end
    assign _9048 = { _2214,
                     _7231 };
    assign _9044 = f_pre_fix & f_tick;
    assign _9043 = 15'b000000000000000;
    assign _9045 = { _9043,
                     _9044 };
    assign _9040 = 16'b0000000000000001;
    assign _9041 = f_clk0 + _9040;
    assign _9037 = f_clk0 == _1957;
    assign _9038 = ~ _9037;
    assign _9039 = f_tick & _9038;
    assign _9042 = _9039 ? _9041 : f_clk0;
    assign _9034 = f_ent_rst[0:0];
    assign _9035 = f_pre_fix & _9034;
    assign _9046 = _9035 ? _9045 : _9042;
    assign _7211 = f_rec[18:16];
    assign _7209 = _1407[84:82];
    assign _7208 = _1395[84:82];
    assign _7207 = _1386[84:82];
    assign _7206 = _751[84:82];
    assign _1868 = _1867 == x_v2;
    assign _1869 = ~ _1868;
    assign _1866 = f_chgmask2 == _2207;
    assign _1870 = _1866 | _1869;
    assign _1861 = ~ f_chgmask2;
    assign _1860 = f_changed & f_watch;
    assign _1862 = _1860 & _1861;
    assign _1864 = _1862 == _2207;
    assign _1871 = _1864 & _1870;
    assign _1859 = ~ f_late;
    assign _1872 = _1859 | _1871;
    assign _1854 = f_chgmask2 & f_multi_eff;
    assign _1856 = _1854 == _2207;
    assign _1847 = _1793 == _1957;
    assign _1843 = _1793 == _2121;
    assign _1844 = _1843 & _1825;
    assign _1841 = _1680 == _1782;
    assign _1845 = _1841 | _1844;
    assign _1848 = _1679 ? _1847 : _1845;
    assign _1840 = _1358 == _1970;
    assign _1849 = _1840 | _1848;
    assign _1837 = _1793 == _1957;
    assign _1833 = _1793 == _2121;
    assign _1834 = _1833 & _1825;
    assign _1831 = _1680 == _1782;
    assign _1835 = _1831 | _1834;
    assign _1838 = _1679 ? _1837 : _1835;
    assign _1829 = _1757 == _1957;
    assign _1824 = { _2214,
                     f_adjage2 };
    assign _1825 = _1677 < _1824;
    assign _1815 = _1757 == _2121;
    assign _1826 = _1815 & _1825;
    assign _1813 = _1680 == _1750;
    assign _1827 = _1813 | _1826;
    assign _1830 = _1679 ? _1829 : _1827;
    assign _1812 = f_slot ? _244 : _246;
    always @* begin
        case (_1812)
        0:
            _1850 = vdd;
        1:
            _1850 = _1830;
        2:
            _1850 = _1838;
        default:
            _1850 = _1849;
        endcase
    end
    assign _1810 = _1793 == _1957;
    assign _1808 = ~ _1319;
    assign _1811 = _1808 | _1810;
    assign _1851 = _1811 | _1850;
    assign _1801 = _1395[61:61];
    assign _1800 = _1798 == _1970;
    assign _1802 = _1800 & _1801;
    assign _1803 = _1802 & f_tx_last;
    assign _1804 = ~ _1803;
    assign _1798 = _1395[60:57];
    always @* begin
        case (_1798)
        0:
            _1805 = _1804;
        1:
            _1805 = _1160;
        2:
            _1805 = _1161;
        3:
            _1805 = _1162;
        4:
            _1805 = _1174;
        5:
            _1805 = _1181;
        6:
            _1805 = f_flag6;
        7:
            _1805 = f_match_a;
        8:
            _1805 = _1232;
        9:
            _1805 = _1240;
        10:
            _1805 = _1248;
        11:
            _1805 = _1256;
        12:
            _1805 = _1266;
        13:
            _1805 = f_flag13;
        14:
            _1805 = _1301;
        default:
            _1805 = f_flag15;
        endcase
    end
    assign _1806 = _1805 ^ _1801;
    assign _1790 = { _1786,
                     gnd };
    assign _1789 = { gnd,
                     _1786 };
    assign _1791 = _1753 ? _1790 : _1789;
    assign _1786 = _1395[37:23];
    assign _1788 = _1786 == _2073;
    assign _1793 = _1788 ? _1957 : _1791;
    assign _1795 = _1793 == _1957;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1781 <= _2066;
        else
            _1781 <= _1778;
    end
    assign _1770 = { _1766,
                     gnd };
    assign _1769 = { gnd,
                     _1766 };
    assign _1771 = _1686 ? _1770 : _1769;
    assign _1765 = _804[93:79];
    assign _1764 = x_v4[93:79];
    assign _1762 = f_beat == _3828;
    assign _1763 = _796 & _1762;
    assign _1766 = _1763 ? _1765 : _1764;
    assign _1768 = _1766 == _2073;
    assign _1773 = _1768 ? _1957 : _1771;
    assign _1774 = { gnd,
                     _1773 };
    assign _1775 = _1774 + _1742;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1778 <= _2066;
        else
            _1778 <= _1775;
    end
    assign _1782 = _676 ? _1781 : _1778;
    assign _1783 = _1782 < _1680;
    assign _1784 = ~ _1783;
    assign _1756 = { _1754,
                     gnd };
    assign _1754 = _1395[22:8];
    assign _1755 = { gnd,
                     _1754 };
    assign _1753 = _1395[38:38];
    assign _1757 = _1753 ? _1756 : _1755;
    assign _1759 = _1757 == _2121;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1749 <= _2066;
        else
            _1749 <= _1746;
    end
    assign _1742 = { _1977,
                     _1741 };
    assign _1694 = { _1692,
                     gnd };
    assign _1691 = _804[78:64];
    assign _1690 = x_v4[78:64];
    assign _1688 = f_beat == _3828;
    assign _1689 = _796 & _1688;
    assign _1692 = _1689 ? _1691 : _1690;
    assign _1693 = { gnd,
                     _1692 };
    assign _1685 = _804[94:94];
    assign _1684 = x_v4[94:94];
    assign _1682 = f_beat == _3828;
    assign _1683 = _796 & _1682;
    assign _1686 = _1683 ? _1685 : _1684;
    assign _1695 = _1686 ? _1694 : _1693;
    assign _1696 = { gnd,
                     _1695 };
    assign _1743 = _1696 + _1742;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1746 <= _2066;
        else
            _1746 <= _1743;
    end
    assign _1750 = _676 ? _1749 : _1746;
    assign _1680 = { gnd,
                     _1677 };
    assign _1751 = _1680 < _1750;
    assign _1752 = ~ _1751;
    assign _1760 = _1752 | _1759;
    assign _1785 = _1760 & _1784;
    assign _1676 = _1395[56:55];
    always @* begin
        case (_1676)
        0:
            _1677 = f_clk0;
        1:
            _1677 = x_v9;
        2:
            _1677 = x_v8;
        default:
            _1677 = x_v8;
        endcase
    end
    assign _1679 = _1677 == _1957;
    assign _1796 = _1679 ? _1795 : _1785;
    assign _1670 = f_changed_all & f_chgmask2;
    assign _1672 = _1670 == _2207;
    assign _1673 = ~ _1672;
    assign _1669 = f_chgmask2 == _2207;
    assign _1674 = _1669 | _1673;
    assign _1663 = _1395[46:39];
    assign _1661 = _1395[54:47];
    assign _1662 = f_pins_s ^ _1661;
    assign _1664 = _1662 & _1663;
    assign _1666 = _1664 == _2207;
    assign _1667 = f_valid2 & _1666;
    assign _1675 = _1667 & _1674;
    assign _1797 = _1675 & _1796;
    assign _1807 = _1797 & _1806;
    assign _1852 = _1807 & _1851;
    assign _1853 = f_in_eval & _1852;
    assign _1857 = _1853 & _1856;
    assign _1858 = _1857 & _1431;
    assign f_fire2 = _1858 & _1872;
    assign _1876 = f_fire2 ? _2199 : _3608;
    assign _1655 = _1654 == x_v2;
    assign _1656 = ~ _1655;
    assign _1653 = f_chgmask1 == _2207;
    assign _1657 = _1653 | _1656;
    assign _1648 = ~ f_chgmask1;
    assign _1647 = f_changed & f_watch;
    assign _1649 = _1647 & _1648;
    assign _1651 = _1649 == _2207;
    assign _1658 = _1651 & _1657;
    assign _1646 = ~ f_late;
    assign _1659 = _1646 | _1658;
    assign _1430 = _1419 == _2207;
    assign _1427 = f_policy == _2198;
    assign _1413 = ~ f_late;
    assign _1410 = _1408 == _753;
    assign _1411 = ~ _1410;
    assign _1412 = _1411 & _791;
    assign f_valid3 = _1412 & _1413;
    assign _1417 = f_valid3 ? f_chgmask3 : _2207;
    assign _1401 = ~ f_late;
    assign _1398 = _1396 == _753;
    assign _1399 = ~ _1398;
    assign _1400 = _1399 & _791;
    assign f_valid2 = _1400 & _1401;
    assign _1405 = f_valid2 ? f_chgmask2 : _2207;
    assign _1393 = f_valid1 ? f_chgmask1 : _2207;
    assign _1384 = f_valid0 ? f_chgmask0 : _2207;
    assign _1385 = f_watch | _1384;
    assign _1394 = _1385 | _1393;
    assign _1406 = _1394 | _1405;
    assign f_relevant = _1406 | _1417;
    assign _1419 = f_multi_eff & f_relevant;
    assign _1421 = _1419 == _2207;
    assign _1422 = ~ _1421;
    assign _1380 = ~ f_late;
    assign _1381 = f_in_eval & _1380;
    assign f_amb_now = _1381 & _1422;
    assign _1424 = ~ f_amb_now;
    assign _1428 = _1424 | _1427;
    assign _1431 = f_late ? _1430 : _1428;
    assign _1374 = f_changed & f_chg_now;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6379 <= _2207;
        else
            _6379 <= x_o38;
    end
    assign _6368 = _6366 ? _2207 : _6363;
    assign _6363 = f_late ? _6360 : _2207;
    assign _6369 = _2153 ? _6368 : _6363;
    assign _6359 = f_changed & f_chg_now;
    assign _6360 = x_v38 | _6359;
    assign _6358 = x_v0 == _3608;
    assign _6361 = _6358 ? _6360 : x_v38;
    assign _6357 = x_v0 == _2199;
    assign _6370 = _6357 ? _6369 : _6361;
    assign _6356 = x_v0 == _2198;
    assign _6371 = _6356 ? _6360 : _6370;
    assign _6373 = f_start_ok ? _2207 : _6371;
    assign _240 = _6373;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o38 <= _2207;
        else
            x_o38 <= _240;
    end
    assign _6380 = _676 ? _6379 : x_o38;
    assign x_v38 = _6380;
    assign f_multi_eff = x_v38 | _1374;
    assign _1641 = f_chgmask1 & f_multi_eff;
    assign _1643 = _1641 == _2207;
    assign _1634 = _1580 == _1957;
    assign _1630 = _1580 == _2121;
    assign _1631 = _1630 & _1612;
    assign _1628 = _1467 == _1569;
    assign _1632 = _1628 | _1631;
    assign _1635 = _1466 ? _1634 : _1632;
    assign _1356 = _1353[7:4];
    assign _1355 = _1353[15:12];
    assign _1357 = _1355 ^ _1356;
    assign _1351 = 16'b1010110011100001;
    assign _6385 = _1353[10:10];
    assign _6384 = _1353[12:12];
    assign _6386 = _6384 ^ _6385;
    assign _6383 = _1353[13:13];
    assign _6387 = _6383 ^ _6386;
    assign _6382 = _1353[15:15];
    assign _6388 = _6382 ^ _6387;
    assign _6381 = _1353[14:0];
    assign _6389 = { _6381,
                     _6388 };
    assign _242 = _6389;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1353 <= _1351;
        else
            _1353 <= _242;
    end
    assign _1354 = _1353[3:0];
    assign _1358 = f_slot ? _1357 : _1354;
    assign _1627 = _1358 == _1970;
    assign _1636 = _1627 | _1635;
    assign _1624 = _1580 == _1957;
    assign _1620 = _1580 == _2121;
    assign _1621 = _1620 & _1612;
    assign _1618 = _1467 == _1569;
    assign _1622 = _1618 | _1621;
    assign _1625 = _1466 ? _1624 : _1622;
    assign _1616 = _1544 == _1957;
    assign _1611 = { _2214,
                     f_adjage1 };
    assign _1612 = _1464 < _1611;
    assign _1602 = _1544 == _2121;
    assign _1613 = _1602 & _1612;
    assign _1600 = _1467 == _1537;
    assign _1614 = _1600 | _1613;
    assign _1617 = _1466 ? _1616 : _1614;
    assign _244 = host_stress_mode_b;
    assign _246 = host_stress_mode;
    assign _1599 = f_slot ? _244 : _246;
    always @* begin
        case (_1599)
        0:
            _1637 = vdd;
        1:
            _1637 = _1617;
        2:
            _1637 = _1625;
        default:
            _1637 = _1636;
        endcase
    end
    assign _1597 = _1580 == _1957;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6392 <= _3889;
        else
            if (f_slot)
                _6392 <= _252;
    end
    assign _247 = _6392;
    assign _6397 = ~ f_slot;
    assign _249 = host_role_b;
    assign _251 = host_role;
    assign _6393 = f_slot ? _249 : _251;
    assign _6394 = f_start_ok ? _6393 : _254;
    assign _252 = _6394;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6398 <= _3889;
        else
            if (_6397)
                _6398 <= _252;
    end
    assign _253 = _6398;
    assign _6399 = f_slot ? _247 : _253;
    assign _254 = _6399;
    assign _1319 = _254 == _2199;
    assign _1595 = ~ _1319;
    assign _1598 = _1595 | _1597;
    assign _1638 = _1598 | _1637;
    assign _256 = host_match_b;
    assign _1310 = f_rx_sr ^ _256;
    assign _1311 = _1310 & _275;
    assign _1313 = _1311 == _2207;
    assign _1305 = _624[3:3];
    assign _1306 = _1305 ^ f_slot;
    assign _1307 = _676 & _1306;
    assign _1308 = ~ _1307;
    assign _6403 = _4113 ? _3844 : _6401;
    assign _6401 = _4079 ? _3844 : _1304;
    assign _6404 = _3003 ? _6403 : _6401;
    assign _6406 = _3054 ? _1962 : _6404;
    assign _6408 = _4064 ? _1962 : _6406;
    assign _257 = _6408;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1304 <= _1962;
        else
            _1304 <= _257;
    end
    assign _1309 = _1304 & _1308;
    assign f_flag15 = _279 ? _1313 : _1309;
    assign _6827 = _6433[7:0];
    assign _6828 = _6827 == _6619;
    assign _6786 = _6433[7:0];
    assign _6787 = _6786 + _6619;
    assign _6788 = { _2207,
                     _6787 };
    assign _6782 = 16'b1010000000000001;
    assign _6780 = _6774[15:1];
    assign _6781 = { _1962,
                     _6780 };
    assign _6783 = _6781 ^ _6782;
    assign _6777 = _6774[15:1];
    assign _6778 = { _1962,
                     _6777 };
    assign _6770 = _6764[15:1];
    assign _6771 = { _1962,
                     _6770 };
    assign _6773 = _6771 ^ _6782;
    assign _6767 = _6764[15:1];
    assign _6768 = { _1962,
                     _6767 };
    assign _6760 = _6754[15:1];
    assign _6761 = { _1962,
                     _6760 };
    assign _6763 = _6761 ^ _6782;
    assign _6757 = _6754[15:1];
    assign _6758 = { _1962,
                     _6757 };
    assign _6750 = _6744[15:1];
    assign _6751 = { _1962,
                     _6750 };
    assign _6753 = _6751 ^ _6782;
    assign _6747 = _6744[15:1];
    assign _6748 = { _1962,
                     _6747 };
    assign _6740 = _6734[15:1];
    assign _6741 = { _1962,
                     _6740 };
    assign _6743 = _6741 ^ _6782;
    assign _6737 = _6734[15:1];
    assign _6738 = { _1962,
                     _6737 };
    assign _6730 = _6724[15:1];
    assign _6731 = { _1962,
                     _6730 };
    assign _6733 = _6731 ^ _6782;
    assign _6727 = _6724[15:1];
    assign _6728 = { _1962,
                     _6727 };
    assign _6720 = _6714[15:1];
    assign _6721 = { _1962,
                     _6720 };
    assign _6723 = _6721 ^ _6782;
    assign _6717 = _6714[15:1];
    assign _6718 = { _1962,
                     _6717 };
    assign _6710 = _6704[15:1];
    assign _6711 = { _1962,
                     _6710 };
    assign _6713 = _6711 ^ _6782;
    assign _6707 = _6704[15:1];
    assign _6708 = { _1962,
                     _6707 };
    assign _6703 = { _2207,
                     _6619 };
    assign _6704 = _6433 ^ _6703;
    assign _6705 = _6704[0:0];
    assign _6714 = _6705 ? _6713 : _6708;
    assign _6715 = _6714[0:0];
    assign _6724 = _6715 ? _6723 : _6718;
    assign _6725 = _6724[0:0];
    assign _6734 = _6725 ? _6733 : _6728;
    assign _6735 = _6734[0:0];
    assign _6744 = _6735 ? _6743 : _6738;
    assign _6745 = _6744[0:0];
    assign _6754 = _6745 ? _6753 : _6748;
    assign _6755 = _6754[0:0];
    assign _6764 = _6755 ? _6763 : _6758;
    assign _6765 = _6764[0:0];
    assign _6774 = _6765 ? _6773 : _6768;
    assign _6775 = _6774[0:0];
    assign _6784 = _6775 ? _6783 : _6778;
    assign _6698 = 8'b00000111;
    assign _6695 = _6690[6:0];
    assign _6697 = { _6695,
                     _1962 };
    assign _6699 = _6697 ^ _6698;
    assign _6692 = _6690[6:0];
    assign _6694 = { _6692,
                     _1962 };
    assign _6685 = _6680[6:0];
    assign _6687 = { _6685,
                     _1962 };
    assign _6689 = _6687 ^ _6698;
    assign _6682 = _6680[6:0];
    assign _6684 = { _6682,
                     _1962 };
    assign _6675 = _6670[6:0];
    assign _6677 = { _6675,
                     _1962 };
    assign _6679 = _6677 ^ _6698;
    assign _6672 = _6670[6:0];
    assign _6674 = { _6672,
                     _1962 };
    assign _6665 = _6660[6:0];
    assign _6667 = { _6665,
                     _1962 };
    assign _6669 = _6667 ^ _6698;
    assign _6662 = _6660[6:0];
    assign _6664 = { _6662,
                     _1962 };
    assign _6655 = _6650[6:0];
    assign _6657 = { _6655,
                     _1962 };
    assign _6659 = _6657 ^ _6698;
    assign _6652 = _6650[6:0];
    assign _6654 = { _6652,
                     _1962 };
    assign _6645 = _6640[6:0];
    assign _6647 = { _6645,
                     _1962 };
    assign _6649 = _6647 ^ _6698;
    assign _6642 = _6640[6:0];
    assign _6644 = { _6642,
                     _1962 };
    assign _6635 = _6630[6:0];
    assign _6637 = { _6635,
                     _1962 };
    assign _6639 = _6637 ^ _6698;
    assign _6632 = _6630[6:0];
    assign _6634 = { _6632,
                     _1962 };
    assign _6625 = _6620[6:0];
    assign _6627 = { _6625,
                     _1962 };
    assign _6629 = _6627 ^ _6698;
    assign _6622 = _6620[6:0];
    assign _6624 = { _6622,
                     _1962 };
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6618 <= _2207;
        else
            _6618 <= _6615;
    end
    assign _6436 = _263[2:2];
    assign _6619 = _6436 ? _6618 : f_eng_d;
    assign _6435 = _6433[7:0];
    assign _6620 = _6435 ^ _6619;
    assign _6621 = _6620[7:7];
    assign _6630 = _6621 ? _6629 : _6624;
    assign _6631 = _6630[7:7];
    assign _6640 = _6631 ? _6639 : _6634;
    assign _6641 = _6640[7:7];
    assign _6650 = _6641 ? _6649 : _6644;
    assign _6651 = _6650[7:7];
    assign _6660 = _6651 ? _6659 : _6654;
    assign _6661 = _6660[7:7];
    assign _6670 = _6661 ? _6669 : _6664;
    assign _6671 = _6670[7:7];
    assign _6680 = _6671 ? _6679 : _6674;
    assign _6681 = _6680[7:7];
    assign _6690 = _6681 ? _6689 : _6684;
    assign _6691 = _6690[7:7];
    assign _6700 = _6691 ? _6699 : _6694;
    assign _6701 = { _2207,
                     _6700 };
    assign _6429 = _6410 == _2199;
    assign _6432 = _6429 ? _1957 : _2121;
    assign _6792 = _6410 == _3889;
    assign _6794 = _6792 ? _2121 : _6432;
    assign _6790 = _6424 ? _6789 : _3935;
    assign _6795 = _6413 ? _6794 : _6790;
    assign _258 = _6795;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3935 <= _2121;
        else
            _3935 <= _258;
    end
    assign _6818 = _6424 ? _1962 : _6427;
    assign _6814 = f_w_rx_pin[2:2];
    assign _6812 = f_w_rx_op == _3889;
    assign _6810 = _1299 & _2153;
    assign _6813 = _6810 & _6812;
    assign _6815 = _6813 & _6814;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6807 <= _1962;
        else
            _6807 <= _1299;
    end
    assign _6804 = _422 & _421;
    assign _6808 = _6804 & _6807;
    assign _6800 = _6799 & _1299;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6803 <= _1962;
        else
            _6803 <= _6800;
    end
    assign _6809 = _6803 | _6808;
    assign _6816 = _6809 | _6815;
    assign _6820 = _6816 ? _3844 : _6818;
    assign _6822 = _6413 ? _1962 : _6820;
    assign _259 = _6822;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6427 <= _1962;
        else
            _6427 <= _259;
    end
    assign _6433 = _6427 ? _6432 : _3935;
    always @* begin
        case (_6410)
        0:
            _6789 = _6433;
        1:
            _6789 = _6701;
        2:
            _6789 = _6784;
        default:
            _6789 = _6788;
        endcase
    end
    assign _6826 = _6789 == _2121;
    assign _6824 = _6410 == _3608;
    assign _6829 = _6824 ? _6828 : _6826;
    assign _6419 = f_act_en & _3475;
    assign _6420 = _6419 & _1299;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6423 <= _1962;
        else
            _6423 <= _6420;
    end
    assign _6415 = _3513 & _1299;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6418 <= _1962;
        else
            _6418 <= _6415;
    end
    assign _6414 = _263[2:2];
    assign _6424 = _6414 ? _6423 : _6418;
    assign _6830 = _6424 ? _6829 : _1295;
    assign _6410 = _263[1:0];
    assign _6412 = _6410 == _3889;
    assign _1296 = _624[5:5];
    assign _1297 = _1296 ^ f_slot;
    assign _1298 = _676 & _1297;
    assign _1299 = ~ _1298;
    assign _6409 = f_start_ok & _1299;
    assign _6413 = _6409 | _6412;
    assign _6832 = _6413 ? _1962 : _6830;
    assign _260 = _6832;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1295 <= _1962;
        else
            _1295 <= _260;
    end
    assign _1300 = _1295 & _1299;
    assign _1288 = _624[3:3];
    assign _1289 = _1288 ^ f_slot;
    assign _1290 = _676 & _1289;
    assign _1291 = ~ _1290;
    assign _6846 = _6844 ? _3844 : _1287;
    assign _6847 = _3012 ? _6846 : _1287;
    assign _6848 = _4113 ? _1287 : _6847;
    assign _6849 = _3003 ? _6848 : _1287;
    assign _6851 = _3054 ? _1962 : _6849;
    assign _6853 = _4064 ? _1962 : _6851;
    assign _261 = _6853;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1287 <= _1962;
        else
            _1287 <= _261;
    end
    assign _1292 = _1287 & _1291;
    assign _263 = host_crc_cfg;
    assign _1281 = _263[1:0];
    assign _1283 = _1281 == _3889;
    assign _1284 = ~ _1283;
    assign _1301 = _1284 ? _1300 : _1292;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6862 <= _2207;
        else
            _6862 <= x_o13;
    end
    assign _6854 = _3513 ? _6491 : f_prev_rx;
    assign _6856 = f_start_ok ? _2207 : _6854;
    assign _264 = _6856;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o13 <= _2207;
        else
            x_o13 <= _264;
    end
    assign _6863 = _676 ? _6862 : x_o13;
    assign f_prev_rx = _6863;
    assign _1275 = ~ f_prev_rx;
    assign _1276 = f_rx_sr ^ _1275;
    assign _1277 = _1276 & _275;
    assign _1279 = _1277 == _2207;
    assign _1270 = _624[3:3];
    assign _1271 = _1270 ^ f_slot;
    assign _1272 = _676 & _1271;
    assign _1273 = ~ _1272;
    assign _6908 = 32'b11000111000001001101110101111011;
    assign _6909 = g_crc == _6908;
    assign _6903 = g_crc[31:16];
    assign _6904 = _6903 ^ _511;
    assign _6905 = _6904 & _509;
    assign _6907 = _6905 == _2121;
    assign _6910 = _507 ? _6909 : _6907;
    assign _6878 = _4104 == _6877;
    assign _6879 = ~ _6878;
    assign _6881 = _6872 ? _6880 : g_crc_bad;
    assign _6882 = _3012 ? _6881 : g_crc_bad;
    assign _6883 = _4113 ? g_crc_bad : _6882;
    assign _6884 = _3003 ? _6883 : g_crc_bad;
    assign _6886 = _3054 ? _1962 : _6884;
    assign _266 = _6886;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_crc_bad <= _1962;
        else
            g_crc_bad <= _266;
    end
    assign _6880 = g_crc_bad | _6879;
    assign _6897 = ~ _6880;
    assign _6895 = 6'b000001;
    assign _6896 = g_left == _6895;
    assign _6898 = _6896 ? _6897 : _1269;
    assign _6899 = _6872 ? _6898 : _1269;
    assign _6900 = _3012 ? _6899 : _1269;
    assign _6901 = _4113 ? _1269 : _6900;
    assign _6902 = _3003 ? _6901 : _1269;
    assign _6890 = ~ _4064;
    assign _6888 = ~ _3054;
    assign _6887 = g_rx_push & _525;
    assign _6889 = _6887 & _6888;
    assign _6891 = _6889 & _6890;
    assign _267 = _6891;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_resid_chk <= _1962;
        else
            g_resid_chk <= _267;
    end
    assign _6911 = g_resid_chk ? _6910 : _6902;
    assign _6913 = _3054 ? _1962 : _6911;
    assign _6915 = _4064 ? _1962 : _6913;
    assign _268 = _6915;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1269 <= _1962;
        else
            _1269 <= _268;
    end
    assign _1274 = _1269 & _1273;
    assign f_flag13 = _279 ? _1279 : _1274;
    assign _1262 = _624[3:3];
    assign _1263 = _1262 ^ f_slot;
    assign _1264 = _676 & _1263;
    assign _1265 = ~ _1264;
    assign _1266 = _1261 & _1265;
    assign _1252 = _624[2:2];
    assign _1253 = _1252 ^ f_slot;
    assign _1254 = _676 & _1253;
    assign _1255 = ~ _1254;
    assign _6919 = _4041 ? _3844 : _6917;
    assign _6917 = _4007 ? _3844 : _1251;
    assign _6920 = _2683 ? _6919 : _6917;
    assign _6922 = _2734 ? _1962 : _6920;
    assign _6924 = _3992 ? _1962 : _6922;
    assign _269 = _6924;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1251 <= _1962;
        else
            _1251 <= _269;
    end
    assign _1256 = _1251 & _1255;
    assign _1244 = _624[2:2];
    assign _1245 = _1244 ^ f_slot;
    assign _1246 = _676 & _1245;
    assign _1247 = ~ _1246;
    assign _6938 = _6936 ? _3844 : _1243;
    assign _6939 = _2692 ? _6938 : _1243;
    assign _6940 = _4041 ? _1243 : _6939;
    assign _6941 = _2683 ? _6940 : _1243;
    assign _6943 = _2734 ? _1962 : _6941;
    assign _6945 = _3992 ? _1962 : _6943;
    assign _270 = _6945;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1243 <= _1962;
        else
            _1243 <= _270;
    end
    assign _1248 = _1243 & _1247;
    assign _1236 = _624[2:2];
    assign _1237 = _1236 ^ f_slot;
    assign _1238 = _676 & _1237;
    assign _1239 = ~ _1238;
    assign _6991 = g_crc_0 == _6908;
    assign _6985 = g_crc_0[31:16];
    assign _6986 = _6985 ^ _576;
    assign _6987 = _6986 & _574;
    assign _6989 = _6987 == _2121;
    assign _6992 = _572 ? _6991 : _6989;
    assign _6960 = _4032 == _6959;
    assign _6961 = ~ _6960;
    assign _6963 = _6954 ? _6962 : g_crc_bad_0;
    assign _6964 = _2692 ? _6963 : g_crc_bad_0;
    assign _6965 = _4041 ? g_crc_bad_0 : _6964;
    assign _6966 = _2683 ? _6965 : g_crc_bad_0;
    assign _6968 = _2734 ? _1962 : _6966;
    assign _271 = _6968;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_crc_bad_0 <= _1962;
        else
            g_crc_bad_0 <= _271;
    end
    assign _6962 = g_crc_bad_0 | _6961;
    assign _6979 = ~ _6962;
    assign _6978 = g_left_0 == _6895;
    assign _6980 = _6978 ? _6979 : _1235;
    assign _6981 = _6954 ? _6980 : _1235;
    assign _6982 = _2692 ? _6981 : _1235;
    assign _6983 = _4041 ? _1235 : _6982;
    assign _6984 = _2683 ? _6983 : _1235;
    assign _6972 = ~ _3992;
    assign _6970 = ~ _2734;
    assign _6969 = g_rx_push_0 & _592;
    assign _6971 = _6969 & _6970;
    assign _6973 = _6971 & _6972;
    assign _272 = _6973;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_resid_chk_0 <= _1962;
        else
            g_resid_chk_0 <= _272;
    end
    assign _6993 = g_resid_chk_0 ? _6992 : _6984;
    assign _6995 = _2734 ? _1962 : _6993;
    assign _6997 = _3992 ? _1962 : _6995;
    assign _273 = _6997;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1235 <= _1962;
        else
            _1235 <= _273;
    end
    assign _1240 = _1235 & _1239;
    assign _1228 = _624[2:2];
    assign _1229 = _1228 ^ f_slot;
    assign _1230 = _676 & _1229;
    assign _1231 = ~ _1230;
    assign _1232 = _1227 & _1231;
    assign _275 = host_match_mask;
    assign _1218 = 8'b11111110;
    assign _1219 = _279 ? _275 : _1218;
    assign _277 = host_match_addr;
    assign _1214 = _277[6:0];
    assign _1215 = { _1214,
                     gnd };
    assign _279 = host_match8;
    assign _1216 = _279 ? _277 : _1215;
    assign _1217 = f_rx_sr ^ _1216;
    assign _1220 = _1217 & _1219;
    assign f_match_a = _1220 == _2207;
    assign _1210 = x_v20[7:7];
    assign _1208 = x_v20[6:6];
    assign _1206 = x_v20[5:5];
    assign _1204 = x_v20[4:4];
    assign _1202 = x_v20[3:3];
    assign _1200 = x_v20[2:2];
    assign _1198 = x_v20[1:1];
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7071 <= _2207;
        else
            _7071 <= x_o20;
    end
    assign _7014 = f_w_rx_op == _2199;
    assign _7012 = f_w_rx_op == _2198;
    assign _7015 = _7012 | _7014;
    assign _7016 = _2153 & _7015;
    assign _7063 = _7016 ? _7062 : _2207;
    assign _7065 = _7010 ? _2207 : _7063;
    assign _280 = _7065;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o20 <= _2207;
        else
            x_o20 <= _280;
    end
    assign _7072 = _676 ? _7071 : x_o20;
    assign x_v20 = _7072;
    assign _1197 = x_v20[0:0];
    assign _1199 = _1197 ^ _1198;
    assign _1201 = _1199 ^ _1200;
    assign _1203 = _1201 ^ _1202;
    assign _1205 = _1203 ^ _1204;
    assign _1207 = _1205 ^ _1206;
    assign _1209 = _1207 ^ _1208;
    assign _1211 = _1209 ^ _1210;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7080 <= _1962;
        else
            _7080 <= x_o19;
    end
    assign _7006 = ~ _3140;
    assign _7004 = f_w_rx_pin[1:1];
    assign _7003 = f_w_rx_op == _3608;
    assign _7005 = _7003 & _7004;
    assign _7007 = _7005 & _7006;
    assign _7000 = f_w_rx_pin[2:2];
    assign _6999 = f_w_rx_op == _3889;
    assign _7001 = _6999 & _7000;
    assign _7008 = _7001 | _7007;
    assign _7009 = _2153 & _7008;
    assign _7010 = f_start_ok | _7009;
    assign _7074 = _7010 ? _1962 : _1212;
    assign _282 = _7074;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o19 <= _1962;
        else
            x_o19 <= _282;
    end
    assign _7081 = _676 ? _7080 : x_o19;
    assign x_v19 = _7081;
    assign _1212 = x_v19 ^ _1211;
    assign _1195 = f_rx_sr[7:7];
    assign _1193 = f_rx_sr[6:6];
    assign _1191 = f_rx_sr[5:5];
    assign _1189 = f_rx_sr[4:4];
    assign _1187 = f_rx_sr[3:3];
    assign _1185 = f_rx_sr[2:2];
    assign _1183 = f_rx_sr[1:1];
    assign _1182 = f_rx_sr[0:0];
    assign _1184 = _1182 ^ _1183;
    assign _1186 = _1184 ^ _1185;
    assign _1188 = _1186 ^ _1187;
    assign _1190 = _1188 ^ _1189;
    assign _1192 = _1190 ^ _1191;
    assign _1194 = _1192 ^ _1193;
    assign _1196 = _1194 ^ _1195;
    assign _285 = host_par_run;
    assign f_flag6 = _285 ? _1212 : _1196;
    assign _7123 = f_rx_used + _4905;
    assign _7121 = f_rx_used - _4905;
    assign _7124 = _5653 ? _7123 : _7121;
    assign _7117 = f_rx_rc - _4905;
    assign _7118 = _5667 ? _7117 : f_rx_rc;
    assign _7113 = ~ _423;
    assign _7107 = ~ f_eng_push;
    assign _7108 = _7090 & _7107;
    assign _7096 = _7090 & f_eng_push;
    assign _7095 = _7094 | _7090;
    assign _7097 = _4232 ? _7096 : _7095;
    assign _7086 = ~ _4232;
    assign _7091 = _7086 & _7090;
    assign _7098 = f_eng_wait ? _7097 : _7091;
    assign _7083 = ~ f_eng_push;
    assign _7082 = ~ f_eng_wait;
    assign _7084 = _7082 & _7083;
    assign _7085 = _423 | _7084;
    assign _7100 = _7085 ? _1962 : _7098;
    assign _286 = _7100;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7094 <= _1962;
        else
            _7094 <= _286;
    end
    assign _7109 = _7094 | _7108;
    assign _7106 = f_eng_wait & _4232;
    assign _7110 = _7106 & _7109;
    assign _7103 = ~ f_eng_push;
    assign _7104 = _7103 | _4232;
    assign _6798 = f_w_rx_pin[1:1];
    assign _6796 = ~ f_entry_now;
    assign _6797 = _3504 & _6796;
    assign _6799 = _6797 & _6798;
    assign _7087 = _6799 & _1180;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7090 <= _1962;
        else
            _7090 <= _7087;
    end
    assign _7101 = ~ f_eng_wait;
    assign _7102 = _7101 & _7090;
    assign _7105 = _7102 & _7104;
    assign _7111 = _7105 | _7110;
    assign _287 = _7111;
    assign _7114 = _287 & _7113;
    assign _7112 = ~ _421;
    assign _7115 = _7112 | _7114;
    assign _7126 = _7115 ? _7125 : _7118;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7129 <= _4903;
        else
            _7129 <= _7126;
    end
    assign f_rx_rc = _7129;
    assign _5649 = f_rx_rc == _4903;
    assign _5666 = ~ _5649;
    assign _290 = host_rx_pop;
    assign _5667 = _290 & _5666;
    assign _5652 = ~ _423;
    assign _5650 = ~ _1176;
    assign _7136 = ~ _7135;
    assign _7132 = f_eng_wait | f_eng_push;
    assign _7130 = _4170 | _4185;
    assign _7131 = _4138 | _7130;
    assign _7133 = _7131 | _7132;
    assign _7137 = _7133 & _7136;
    assign f_rx_push = _7137;
    assign _5651 = f_rx_push & _5650;
    assign _5653 = _5651 & _5652;
    assign _7119 = _5653 ^ _5667;
    assign _7125 = _7119 ? _7124 : f_rx_used;
    assign _7138 = _423 ? _7118 : _7125;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7141 <= _4903;
        else
            _7141 <= _7138;
    end
    assign f_rx_used = _7141;
    assign _1176 = f_rx_used == _4409;
    assign _1181 = _1176 & _1180;
    assign _1162 = f_rx_sr[0:0];
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7183 <= _2207;
        else
            _7183 <= x_o11;
    end
    assign _7171 = f_cmp_op[6:4];
    assign _7173 = _7171 == _3824;
    assign _7168 = _3670 == _3830;
    assign _7169 = ~ _7168;
    assign _7170 = f_cmp_run & _7169;
    assign _7174 = _7170 & _7173;
    assign _7175 = _7174 ? f_cmp_res : _7166;
    assign _7176 = f_cmp_run ? _7175 : _7166;
    assign _7162 = f_tx_sr[7:1];
    assign _7163 = { vdd,
                     _7162 };
    assign _7158 = f_tx_sr[7:4];
    assign _7159 = { _3900,
                     _7158 };
    assign _7155 = f_tx_sr[7:2];
    assign _7156 = { _3608,
                     _7155 };
    assign _7152 = f_tx_sr[7:1];
    assign _7153 = { vdd,
                     _7152 };
    assign _3428 = f_w_rx_pin[1:0];
    assign _3426 = f_w_rx_op == _3889;
    assign _3429 = _3426 ? _3428 : _3889;
    always @* begin
        case (_3429)
        0:
            _7161 = _7153;
        1:
            _7161 = _7156;
        2:
            _7161 = _7159;
        default:
            _7161 = _2205;
        endcase
    end
    assign _7164 = f_entry_now ? _7163 : _7161;
    assign _7150 = _6615[7:7];
    assign _7149 = _6615[6:6];
    assign _7148 = _6615[5:5];
    assign _7147 = _6615[4:4];
    assign _7146 = _6615[3:3];
    assign _7145 = _6615[2:2];
    assign _7144 = _6615[1:1];
    assign _7143 = _6615[0:0];
    assign _7151 = { _7143,
                     _7144,
                     _7145,
                     _7146,
                     _7147,
                     _7148,
                     _7149,
                     _7150 };
    assign _6609 = f_tb_ok & _3145;
    assign _6610 = ~ _6609;
    assign _6611 = { _6610,
                     _6610 };
    assign _6612 = { _6611,
                     _6611 };
    assign _6613 = { _6612,
                     _6612 };
    assign _6614 = f_tb_q | _6613;
    assign _6608 = _1174 ? _2205 : _6606;
    assign _6615 = f_tb_load ? _6614 : _6608;
    always @* begin
        case (f_a_tx_op)
        0:
            _7165 = f_tx_sr;
        1:
            _7165 = _6615;
        2:
            _7165 = _7151;
        default:
            _7165 = _7164;
        endcase
    end
    assign _7166 = f_act_en ? _7165 : f_tx_sr;
    assign _7142 = x_v0 == _3608;
    assign _7177 = _7142 ? _7176 : _7166;
    assign _293 = _7177;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o11 <= _2207;
        else
            x_o11 <= _293;
    end
    assign _7184 = _676 ? _7183 : x_o11;
    assign f_tx_sr = _7184;
    assign _1161 = f_tx_sr[0:0];
    assign _1160 = x_v16 == _2207;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7204 <= _1962;
        else
            _7204 <= x_o18;
    end
    assign f_tx_head_mark = _6605[8:8];
    assign _7195 = { f_tx_head_mark,
                     _6606 };
    assign _7196 = _7195[8:8];
    assign _1173 = ~ _1172;
    assign _1174 = f_tx_empty | _1173;
    assign _7192 = ~ _1174;
    assign _7191 = ~ f_tb_load;
    assign _7193 = _7191 & _7192;
    assign _7197 = _7193 & _7196;
    assign _7188 = f_a_tx_op == _2199;
    assign _7186 = f_a_tx_op == _2198;
    assign _7189 = _7186 | _7188;
    assign _7190 = f_act_en & _7189;
    assign _7198 = _7190 ? _7197 : f_tx_last;
    assign _295 = _7198;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o18 <= _1962;
        else
            x_o18 <= _295;
    end
    assign _7205 = _676 ? _7204 : x_o18;
    assign f_tx_last = _7205;
    assign _1588 = _1386[61:61];
    assign _1587 = _1585 == _1970;
    assign _1589 = _1587 & _1588;
    assign _1590 = _1589 & f_tx_last;
    assign _1591 = ~ _1590;
    assign _1585 = _1386[60:57];
    always @* begin
        case (_1585)
        0:
            _1592 = _1591;
        1:
            _1592 = _1160;
        2:
            _1592 = _1161;
        3:
            _1592 = _1162;
        4:
            _1592 = _1174;
        5:
            _1592 = _1181;
        6:
            _1592 = f_flag6;
        7:
            _1592 = f_match_a;
        8:
            _1592 = _1232;
        9:
            _1592 = _1240;
        10:
            _1592 = _1248;
        11:
            _1592 = _1256;
        12:
            _1592 = _1266;
        13:
            _1592 = f_flag13;
        14:
            _1592 = _1301;
        default:
            _1592 = f_flag15;
        endcase
    end
    assign _1593 = _1592 ^ _1588;
    assign _1577 = { _1573,
                     gnd };
    assign _1576 = { gnd,
                     _1573 };
    assign _1578 = _1540 ? _1577 : _1576;
    assign _1573 = _1386[37:23];
    assign _1575 = _1573 == _2073;
    assign _1580 = _1575 ? _1957 : _1578;
    assign _1582 = _1580 == _1957;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1568 <= _2066;
        else
            _1568 <= _1565;
    end
    assign _1557 = { _1553,
                     gnd };
    assign _1556 = { gnd,
                     _1553 };
    assign _1558 = _1473 ? _1557 : _1556;
    assign _1552 = _804[65:51];
    assign _1551 = x_v5[65:51];
    assign _1549 = f_beat == _3830;
    assign _1550 = _796 & _1549;
    assign _1553 = _1550 ? _1552 : _1551;
    assign _1555 = _1553 == _2073;
    assign _1560 = _1555 ? _1957 : _1558;
    assign _1561 = { gnd,
                     _1560 };
    assign _1562 = _1561 + _1529;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1565 <= _2066;
        else
            _1565 <= _1562;
    end
    assign _1569 = _676 ? _1568 : _1565;
    assign _1570 = _1569 < _1467;
    assign _1571 = ~ _1570;
    assign _1543 = { _1541,
                     gnd };
    assign _1541 = _1386[22:8];
    assign _1542 = { gnd,
                     _1541 };
    assign _1540 = _1386[38:38];
    assign _1544 = _1540 ? _1543 : _1542;
    assign _1546 = _1544 == _2121;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1536 <= _2066;
        else
            _1536 <= _1533;
    end
    assign _1529 = { _1977,
                     _1528 };
    assign _1481 = { _1479,
                     gnd };
    assign _1478 = _804[50:36];
    assign _1477 = x_v5[50:36];
    assign _1475 = f_beat == _3830;
    assign _1476 = _796 & _1475;
    assign _1479 = _1476 ? _1478 : _1477;
    assign _1480 = { gnd,
                     _1479 };
    assign _1472 = _804[66:66];
    assign _1471 = x_v5[66:66];
    assign _1469 = f_beat == _3830;
    assign _1470 = _796 & _1469;
    assign _1473 = _1470 ? _1472 : _1471;
    assign _1482 = _1473 ? _1481 : _1480;
    assign _1483 = { gnd,
                     _1482 };
    assign _1530 = _1483 + _1529;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1533 <= _2066;
        else
            _1533 <= _1530;
    end
    assign _1537 = _676 ? _1536 : _1533;
    assign _1467 = { gnd,
                     _1464 };
    assign _1538 = _1467 < _1537;
    assign _1539 = ~ _1538;
    assign _1547 = _1539 | _1546;
    assign _1572 = _1547 & _1571;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7241 <= _2121;
        else
            _7241 <= x_o8;
    end
    assign _7232 = { _2214,
                     _7231 };
    assign _7225 = f_pre_fix & f_tick;
    assign _7226 = { _9043,
                     _7225 };
    assign _7222 = x_v8 + _9040;
    assign _7218 = x_v8 == _1957;
    assign _7219 = ~ _7218;
    assign _7220 = f_tick & _7219;
    assign _7223 = _7220 ? _7222 : x_v8;
    assign _7215 = f_ent_rst[2:2];
    assign _7216 = f_pre_fix & _7215;
    assign _7227 = _7216 ? _7226 : _7223;
    assign _7213 = f_a_rst[2:2];
    assign _7214 = f_act_en & _7213;
    assign _7233 = _7214 ? _7232 : _7227;
    assign _7235 = f_start_ok ? _2121 : _7233;
    assign _297 = _7235;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o8 <= _2121;
        else
            x_o8 <= _297;
    end
    assign _7242 = _676 ? _7241 : x_o8;
    assign x_v8 = _7242;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7465 <= _2121;
        else
            _7465 <= x_o9;
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1930 <= _1970;
        else
            _1930 <= _1927;
    end
    assign _1916 = _1886[0:0];
    assign _1918 = _1916 ? _1088 : _1970;
    assign _1913 = _1886[1:1];
    assign _1915 = _1913 ? _1058 : _1970;
    assign _1919 = _1915 < _1918;
    assign _1920 = _1919 ? _1918 : _1915;
    assign _1908 = _1886[2:2];
    assign _1910 = _1908 ? _1026 : _1970;
    assign _1905 = _1886[3:3];
    assign _1907 = _1905 ? _996 : _1970;
    assign _1911 = _1907 < _1910;
    assign _1912 = _1911 ? _1910 : _1907;
    assign _1921 = _1912 < _1920;
    assign _1922 = _1921 ? _1920 : _1912;
    assign _1898 = _1886[4:4];
    assign _1900 = _1898 ? _962 : _1970;
    assign _1895 = _1886[5:5];
    assign _1897 = _1895 ? _932 : _1970;
    assign _1901 = _1897 < _1900;
    assign _1902 = _1901 ? _1900 : _1897;
    assign _1890 = _1886[6:6];
    assign _1892 = _1890 ? _900 : _1970;
    assign _1885 = _804[35:28];
    assign _1884 = x_v3[35:28];
    assign _1882 = f_beat == _3824;
    assign _1883 = _796 & _1882;
    assign _1886 = _1883 ? _1885 : _1884;
    assign _1887 = _1886[7:7];
    assign _1889 = _1887 ? _870 : _1970;
    assign _1893 = _1889 < _1892;
    assign _1894 = _1893 ? _1892 : _1889;
    assign _1903 = _1894 < _1902;
    assign _1904 = _1903 ? _1902 : _1894;
    assign _1923 = _1904 < _1922;
    assign _1924 = _1923 ? _1922 : _1904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1927 <= _1970;
        else
            _1927 <= _1924;
    end
    assign f_adjage3 = _676 ? _1930 : _1927;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1822 <= _1970;
        else
            _1822 <= _1819;
    end
    assign _1733 = _1703[0:0];
    assign _1735 = _1733 ? _1088 : _1970;
    assign _1730 = _1703[1:1];
    assign _1732 = _1730 ? _1058 : _1970;
    assign _1736 = _1732 < _1735;
    assign _1737 = _1736 ? _1735 : _1732;
    assign _1725 = _1703[2:2];
    assign _1727 = _1725 ? _1026 : _1970;
    assign _1722 = _1703[3:3];
    assign _1724 = _1722 ? _996 : _1970;
    assign _1728 = _1724 < _1727;
    assign _1729 = _1728 ? _1727 : _1724;
    assign _1738 = _1729 < _1737;
    assign _1739 = _1738 ? _1737 : _1729;
    assign _1715 = _1703[4:4];
    assign _1717 = _1715 ? _962 : _1970;
    assign _1712 = _1703[5:5];
    assign _1714 = _1712 ? _932 : _1970;
    assign _1718 = _1714 < _1717;
    assign _1719 = _1718 ? _1717 : _1714;
    assign _1707 = _1703[6:6];
    assign _1709 = _1707 ? _900 : _1970;
    assign _1702 = _804[63:56];
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7259 <= _9111;
        else
            _7259 <= x_o4;
    end
    assign _7255 = _7249 ? _804 : x_v4;
    assign _7252 = _7249 ? _804 : x_v4;
    assign _7253 = f_late ? _7252 : x_v4;
    assign _7248 = f_beat == _3828;
    assign _7246 = ~ f_in_compute;
    assign _7249 = _7246 & _7248;
    assign _7250 = _7249 ? _804 : x_v4;
    assign _7245 = x_v0 == _3608;
    assign _7251 = _7245 ? _7250 : x_v4;
    assign _7244 = x_v0 == _2199;
    assign _7254 = _7244 ? _7253 : _7251;
    assign _7243 = x_v0 == _2198;
    assign _7256 = _7243 ? _7255 : _7254;
    assign _299 = _7256;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o4 <= _9111;
        else
            x_o4 <= _299;
    end
    assign _7260 = _676 ? _7259 : x_o4;
    assign x_v4 = _7260;
    assign _1701 = x_v4[63:56];
    assign _1699 = f_beat == _3828;
    assign _1700 = _796 & _1699;
    assign _1703 = _1700 ? _1702 : _1701;
    assign _1704 = _1703[7:7];
    assign _1706 = _1704 ? _870 : _1970;
    assign _1710 = _1706 < _1709;
    assign _1711 = _1710 ? _1709 : _1706;
    assign _1720 = _1711 < _1719;
    assign _1721 = _1720 ? _1719 : _1711;
    assign _1740 = _1721 < _1739;
    assign _1741 = _1740 ? _1739 : _1721;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1819 <= _1970;
        else
            _1819 <= _1741;
    end
    assign f_adjage2 = _676 ? _1822 : _1819;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1609 <= _1970;
        else
            _1609 <= _1606;
    end
    assign _1520 = _1490[0:0];
    assign _1522 = _1520 ? _1088 : _1970;
    assign _1517 = _1490[1:1];
    assign _1519 = _1517 ? _1058 : _1970;
    assign _1523 = _1519 < _1522;
    assign _1524 = _1523 ? _1522 : _1519;
    assign _1512 = _1490[2:2];
    assign _1514 = _1512 ? _1026 : _1970;
    assign _1509 = _1490[3:3];
    assign _1511 = _1509 ? _996 : _1970;
    assign _1515 = _1511 < _1514;
    assign _1516 = _1515 ? _1514 : _1511;
    assign _1525 = _1516 < _1524;
    assign _1526 = _1525 ? _1524 : _1516;
    assign _1502 = _1490[4:4];
    assign _1504 = _1502 ? _962 : _1970;
    assign _1499 = _1490[5:5];
    assign _1501 = _1499 ? _932 : _1970;
    assign _1505 = _1501 < _1504;
    assign _1506 = _1505 ? _1504 : _1501;
    assign _1494 = _1490[6:6];
    assign _1496 = _1494 ? _900 : _1970;
    assign _1489 = _804[35:28];
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7277 <= _9111;
        else
            _7277 <= x_o5;
    end
    assign _7273 = _7267 ? _804 : x_v5;
    assign _7270 = _7267 ? _804 : x_v5;
    assign _7271 = f_late ? _7270 : x_v5;
    assign _7266 = f_beat == _3830;
    assign _7264 = ~ f_in_compute;
    assign _7267 = _7264 & _7266;
    assign _7268 = _7267 ? _804 : x_v5;
    assign _7263 = x_v0 == _3608;
    assign _7269 = _7263 ? _7268 : x_v5;
    assign _7262 = x_v0 == _2199;
    assign _7272 = _7262 ? _7271 : _7269;
    assign _7261 = x_v0 == _2198;
    assign _7274 = _7261 ? _7273 : _7272;
    assign _301 = _7274;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o5 <= _9111;
        else
            x_o5 <= _301;
    end
    assign _7278 = _676 ? _7277 : x_o5;
    assign x_v5 = _7278;
    assign _1488 = x_v5[35:28];
    assign _1486 = f_beat == _3830;
    assign _1487 = _796 & _1486;
    assign _1490 = _1487 ? _1489 : _1488;
    assign _1491 = _1490[7:7];
    assign _1493 = _1491 ? _870 : _1970;
    assign _1497 = _1493 < _1496;
    assign _1498 = _1497 ? _1496 : _1493;
    assign _1507 = _1498 < _1506;
    assign _1508 = _1507 ? _1506 : _1498;
    assign _1527 = _1508 < _1526;
    assign _1528 = _1527 ? _1526 : _1508;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1606 <= _1970;
        else
            _1606 <= _1528;
    end
    assign f_adjage1 = _676 ? _1609 : _1606;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1334 <= _1970;
        else
            _1334 <= _1331;
    end
    assign _1086 = { _3835,
                     f_tick };
    assign _1083 = { _3835,
                     f_tick };
    assign _1080 = f_tage0 + _3904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7292 <= _1970;
        else
            _7292 <= x_o37;
    end
    assign _7284 = f_late ? _1087 : _1970;
    assign _7281 = x_v0 == _3608;
    assign _7282 = _7281 ? _1087 : f_tage0;
    assign _7280 = x_v0 == _2199;
    assign _7285 = _7280 ? _7284 : _7282;
    assign _7279 = x_v0 == _2198;
    assign _7286 = _7279 ? _1087 : _7285;
    assign _303 = _7286;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o37 <= _1970;
        else
            x_o37 <= _303;
    end
    assign _7293 = _676 ? _7292 : x_o37;
    assign f_tage0 = _7293;
    assign _1075 = f_tage0 == _3900;
    assign _1076 = ~ _1075;
    assign _1073 = f_changed[0:0];
    assign _1077 = _1073 & _1076;
    assign _1078 = _1077 & f_tick;
    assign _1081 = _1078 ? _1080 : f_tage0;
    assign _1070 = f_changed[0:0];
    assign _1071 = ~ _1070;
    assign _1069 = f_chg_now[0:0];
    assign _1072 = _1069 & _1071;
    assign _1084 = _1072 ? _1083 : _1081;
    assign _1066 = f_changed[0:0];
    assign _1065 = f_chg_now[0:0];
    assign _1067 = _1065 | _1066;
    assign _1068 = f_pre_fix & _1067;
    assign _1087 = _1068 ? _1086 : _1084;
    assign _1062 = f_changed_all[0:0];
    assign _1063 = _796 & _1062;
    assign _1088 = _1063 ? _1087 : _1970;
    assign _1060 = _823[0:0];
    assign _1089 = _1060 ? _1088 : _1970;
    assign _1056 = { _3835,
                     f_tick };
    assign _1053 = { _3835,
                     f_tick };
    assign _1050 = f_tage1 + _3904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7307 <= _1970;
        else
            _7307 <= x_o36;
    end
    assign _7299 = f_late ? _1057 : _1970;
    assign _7296 = x_v0 == _3608;
    assign _7297 = _7296 ? _1057 : f_tage1;
    assign _7295 = x_v0 == _2199;
    assign _7300 = _7295 ? _7299 : _7297;
    assign _7294 = x_v0 == _2198;
    assign _7301 = _7294 ? _1057 : _7300;
    assign _305 = _7301;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o36 <= _1970;
        else
            x_o36 <= _305;
    end
    assign _7308 = _676 ? _7307 : x_o36;
    assign f_tage1 = _7308;
    assign _1045 = f_tage1 == _3900;
    assign _1046 = ~ _1045;
    assign _1043 = f_changed[1:1];
    assign _1047 = _1043 & _1046;
    assign _1048 = _1047 & f_tick;
    assign _1051 = _1048 ? _1050 : f_tage1;
    assign _1040 = f_changed[1:1];
    assign _1041 = ~ _1040;
    assign _1039 = f_chg_now[1:1];
    assign _1042 = _1039 & _1041;
    assign _1054 = _1042 ? _1053 : _1051;
    assign _1036 = f_changed[1:1];
    assign _1035 = f_chg_now[1:1];
    assign _1037 = _1035 | _1036;
    assign _1038 = f_pre_fix & _1037;
    assign _1057 = _1038 ? _1056 : _1054;
    assign _1032 = f_changed_all[1:1];
    assign _1033 = _796 & _1032;
    assign _1058 = _1033 ? _1057 : _1970;
    assign _1030 = _823[1:1];
    assign _1059 = _1030 ? _1058 : _1970;
    assign _1090 = _1059 < _1089;
    assign _1091 = _1090 ? _1089 : _1059;
    assign _1024 = { _3835,
                     f_tick };
    assign _1021 = { _3835,
                     f_tick };
    assign _1018 = f_tage2 + _3904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7322 <= _1970;
        else
            _7322 <= x_o35;
    end
    assign _7314 = f_late ? _1025 : _1970;
    assign _7311 = x_v0 == _3608;
    assign _7312 = _7311 ? _1025 : f_tage2;
    assign _7310 = x_v0 == _2199;
    assign _7315 = _7310 ? _7314 : _7312;
    assign _7309 = x_v0 == _2198;
    assign _7316 = _7309 ? _1025 : _7315;
    assign _307 = _7316;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o35 <= _1970;
        else
            x_o35 <= _307;
    end
    assign _7323 = _676 ? _7322 : x_o35;
    assign f_tage2 = _7323;
    assign _1013 = f_tage2 == _3900;
    assign _1014 = ~ _1013;
    assign _1011 = f_changed[2:2];
    assign _1015 = _1011 & _1014;
    assign _1016 = _1015 & f_tick;
    assign _1019 = _1016 ? _1018 : f_tage2;
    assign _1008 = f_changed[2:2];
    assign _1009 = ~ _1008;
    assign _1007 = f_chg_now[2:2];
    assign _1010 = _1007 & _1009;
    assign _1022 = _1010 ? _1021 : _1019;
    assign _1004 = f_changed[2:2];
    assign _1003 = f_chg_now[2:2];
    assign _1005 = _1003 | _1004;
    assign _1006 = f_pre_fix & _1005;
    assign _1025 = _1006 ? _1024 : _1022;
    assign _1000 = f_changed_all[2:2];
    assign _1001 = _796 & _1000;
    assign _1026 = _1001 ? _1025 : _1970;
    assign _998 = _823[2:2];
    assign _1027 = _998 ? _1026 : _1970;
    assign _994 = { _3835,
                    f_tick };
    assign _991 = { _3835,
                    f_tick };
    assign _988 = f_tage3 + _3904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7337 <= _1970;
        else
            _7337 <= x_o34;
    end
    assign _7329 = f_late ? _995 : _1970;
    assign _7326 = x_v0 == _3608;
    assign _7327 = _7326 ? _995 : f_tage3;
    assign _7325 = x_v0 == _2199;
    assign _7330 = _7325 ? _7329 : _7327;
    assign _7324 = x_v0 == _2198;
    assign _7331 = _7324 ? _995 : _7330;
    assign _309 = _7331;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o34 <= _1970;
        else
            x_o34 <= _309;
    end
    assign _7338 = _676 ? _7337 : x_o34;
    assign f_tage3 = _7338;
    assign _983 = f_tage3 == _3900;
    assign _984 = ~ _983;
    assign _981 = f_changed[3:3];
    assign _985 = _981 & _984;
    assign _986 = _985 & f_tick;
    assign _989 = _986 ? _988 : f_tage3;
    assign _978 = f_changed[3:3];
    assign _979 = ~ _978;
    assign _977 = f_chg_now[3:3];
    assign _980 = _977 & _979;
    assign _992 = _980 ? _991 : _989;
    assign _974 = f_changed[3:3];
    assign _973 = f_chg_now[3:3];
    assign _975 = _973 | _974;
    assign _976 = f_pre_fix & _975;
    assign _995 = _976 ? _994 : _992;
    assign _970 = f_changed_all[3:3];
    assign _971 = _796 & _970;
    assign _996 = _971 ? _995 : _1970;
    assign _968 = _823[3:3];
    assign _997 = _968 ? _996 : _1970;
    assign _1028 = _997 < _1027;
    assign _1029 = _1028 ? _1027 : _997;
    assign _1092 = _1029 < _1091;
    assign _1093 = _1092 ? _1091 : _1029;
    assign _960 = { _3835,
                    f_tick };
    assign _957 = { _3835,
                    f_tick };
    assign _954 = f_tage4 + _3904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7352 <= _1970;
        else
            _7352 <= x_o33;
    end
    assign _7344 = f_late ? _961 : _1970;
    assign _7341 = x_v0 == _3608;
    assign _7342 = _7341 ? _961 : f_tage4;
    assign _7340 = x_v0 == _2199;
    assign _7345 = _7340 ? _7344 : _7342;
    assign _7339 = x_v0 == _2198;
    assign _7346 = _7339 ? _961 : _7345;
    assign _311 = _7346;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o33 <= _1970;
        else
            x_o33 <= _311;
    end
    assign _7353 = _676 ? _7352 : x_o33;
    assign f_tage4 = _7353;
    assign _949 = f_tage4 == _3900;
    assign _950 = ~ _949;
    assign _947 = f_changed[4:4];
    assign _951 = _947 & _950;
    assign _952 = _951 & f_tick;
    assign _955 = _952 ? _954 : f_tage4;
    assign _944 = f_changed[4:4];
    assign _945 = ~ _944;
    assign _943 = f_chg_now[4:4];
    assign _946 = _943 & _945;
    assign _958 = _946 ? _957 : _955;
    assign _940 = f_changed[4:4];
    assign _939 = f_chg_now[4:4];
    assign _941 = _939 | _940;
    assign _942 = f_pre_fix & _941;
    assign _961 = _942 ? _960 : _958;
    assign _936 = f_changed_all[4:4];
    assign _937 = _796 & _936;
    assign _962 = _937 ? _961 : _1970;
    assign _934 = _823[4:4];
    assign _963 = _934 ? _962 : _1970;
    assign _930 = { _3835,
                    f_tick };
    assign _927 = { _3835,
                    f_tick };
    assign _924 = f_tage5 + _3904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7367 <= _1970;
        else
            _7367 <= x_o32;
    end
    assign _7359 = f_late ? _931 : _1970;
    assign _7356 = x_v0 == _3608;
    assign _7357 = _7356 ? _931 : f_tage5;
    assign _7355 = x_v0 == _2199;
    assign _7360 = _7355 ? _7359 : _7357;
    assign _7354 = x_v0 == _2198;
    assign _7361 = _7354 ? _931 : _7360;
    assign _313 = _7361;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o32 <= _1970;
        else
            x_o32 <= _313;
    end
    assign _7368 = _676 ? _7367 : x_o32;
    assign f_tage5 = _7368;
    assign _919 = f_tage5 == _3900;
    assign _920 = ~ _919;
    assign _917 = f_changed[5:5];
    assign _921 = _917 & _920;
    assign _922 = _921 & f_tick;
    assign _925 = _922 ? _924 : f_tage5;
    assign _914 = f_changed[5:5];
    assign _915 = ~ _914;
    assign _913 = f_chg_now[5:5];
    assign _916 = _913 & _915;
    assign _928 = _916 ? _927 : _925;
    assign _910 = f_changed[5:5];
    assign _909 = f_chg_now[5:5];
    assign _911 = _909 | _910;
    assign _912 = f_pre_fix & _911;
    assign _931 = _912 ? _930 : _928;
    assign _906 = f_changed_all[5:5];
    assign _907 = _796 & _906;
    assign _932 = _907 ? _931 : _1970;
    assign _904 = _823[5:5];
    assign _933 = _904 ? _932 : _1970;
    assign _964 = _933 < _963;
    assign _965 = _964 ? _963 : _933;
    assign _898 = { _3835,
                    f_tick };
    assign _895 = { _3835,
                    f_tick };
    assign _892 = f_tage6 + _3904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7382 <= _1970;
        else
            _7382 <= x_o31;
    end
    assign _7374 = f_late ? _899 : _1970;
    assign _7371 = x_v0 == _3608;
    assign _7372 = _7371 ? _899 : f_tage6;
    assign _7370 = x_v0 == _2199;
    assign _7375 = _7370 ? _7374 : _7372;
    assign _7369 = x_v0 == _2198;
    assign _7376 = _7369 ? _899 : _7375;
    assign _315 = _7376;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o31 <= _1970;
        else
            x_o31 <= _315;
    end
    assign _7383 = _676 ? _7382 : x_o31;
    assign f_tage6 = _7383;
    assign _887 = f_tage6 == _3900;
    assign _888 = ~ _887;
    assign _885 = f_changed[6:6];
    assign _889 = _885 & _888;
    assign _890 = _889 & f_tick;
    assign _893 = _890 ? _892 : f_tage6;
    assign _882 = f_changed[6:6];
    assign _883 = ~ _882;
    assign _881 = f_chg_now[6:6];
    assign _884 = _881 & _883;
    assign _896 = _884 ? _895 : _893;
    assign _878 = f_changed[6:6];
    assign _877 = f_chg_now[6:6];
    assign _879 = _877 | _878;
    assign _880 = f_pre_fix & _879;
    assign _899 = _880 ? _898 : _896;
    assign _874 = f_changed_all[6:6];
    assign _875 = _796 & _874;
    assign _900 = _875 ? _899 : _1970;
    assign _872 = _823[6:6];
    assign _901 = _872 ? _900 : _1970;
    assign _868 = { _3835,
                    f_tick };
    assign _865 = { _3835,
                    f_tick };
    assign _862 = f_tage7 + _3904;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7397 <= _1970;
        else
            _7397 <= x_o30;
    end
    assign _7389 = f_late ? _869 : _1970;
    assign _7386 = x_v0 == _3608;
    assign _7387 = _7386 ? _869 : f_tage7;
    assign _7385 = x_v0 == _2199;
    assign _7390 = _7385 ? _7389 : _7387;
    assign _7384 = x_v0 == _2198;
    assign _7391 = _7384 ? _869 : _7390;
    assign _317 = _7391;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o30 <= _1970;
        else
            x_o30 <= _317;
    end
    assign _7398 = _676 ? _7397 : x_o30;
    assign f_tage7 = _7398;
    assign _848 = f_tage7 == _3900;
    assign _849 = ~ _848;
    assign _846 = f_changed[7:7];
    assign _850 = _846 & _849;
    assign _860 = _850 & f_tick;
    assign _863 = _860 ? _862 : f_tage7;
    assign _843 = f_changed[7:7];
    assign _844 = ~ _843;
    assign _842 = f_chg_now[7:7];
    assign _845 = _842 & _844;
    assign _866 = _845 ? _865 : _863;
    assign _839 = f_changed[7:7];
    assign _838 = f_chg_now[7:7];
    assign _840 = _838 | _839;
    assign _841 = f_pre_fix & _840;
    assign _869 = _841 ? _868 : _866;
    assign _826 = f_changed_all[7:7];
    assign _827 = _796 & _826;
    assign _870 = _827 ? _869 : _1970;
    assign _822 = _804[63:56];
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7415 <= _9111;
        else
            _7415 <= x_o6;
    end
    assign _7411 = _7405 ? _804 : x_v6;
    assign _7408 = _7405 ? _804 : x_v6;
    assign _7409 = f_late ? _7408 : x_v6;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _803 <= _9111;
        else
            _803 <= _385;
    end
    assign _804 = _676 ? _803 : _385;
    assign _7404 = f_beat == _3833;
    assign _7402 = ~ f_in_compute;
    assign _7405 = _7402 & _7404;
    assign _7406 = _7405 ? _804 : x_v6;
    assign _7401 = x_v0 == _3608;
    assign _7407 = _7401 ? _7406 : x_v6;
    assign _7400 = x_v0 == _2199;
    assign _7410 = _7400 ? _7409 : _7407;
    assign _7399 = x_v0 == _2198;
    assign _7412 = _7399 ? _7411 : _7410;
    assign _319 = _7412;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o6 <= _9111;
        else
            x_o6 <= _319;
    end
    assign _7416 = _676 ? _7415 : x_o6;
    assign x_v6 = _7416;
    assign _821 = x_v6[63:56];
    assign _819 = f_beat == _3833;
    assign _796 = f_in_fetch | f_late;
    assign _820 = _796 & _819;
    assign _823 = _820 ? _822 : _821;
    assign _824 = _823[7:7];
    assign _871 = _824 ? _870 : _1970;
    assign _902 = _871 < _901;
    assign _903 = _902 ? _901 : _871;
    assign _966 = _903 < _965;
    assign _967 = _966 ? _965 : _903;
    assign _1094 = _967 < _1093;
    assign _1095 = _1094 ? _1093 : _967;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1331 <= _1970;
        else
            _1331 <= _1095;
    end
    assign f_adjage0 = _676 ? _1334 : _1331;
    always @* begin
        case (f_winner)
        0:
            _7229 = f_adjage0;
        1:
            _7229 = f_adjage1;
        2:
            _7229 = f_adjage2;
        default:
            _7229 = f_adjage3;
        endcase
    end
    assign _7231 = f_entry_now ? _1970 : _7229;
    assign _7456 = { _2214,
                     _7231 };
    assign _7452 = f_pre_fix & f_tick;
    assign _7453 = { _9043,
                     _7452 };
    assign _7449 = x_v9 + _9040;
    assign _7445 = x_v9 == _1957;
    assign _7446 = ~ _7445;
    assign _857 = 9'b111111111;
    assign _858 = x_v21 == _857;
    assign _855 = 6'b111111;
    assign _854 = x_v21[5:0];
    assign _856 = _854 == _855;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7426 <= _1974;
        else
            _7426 <= x_o21;
    end
    assign _7417 = 9'b000000001;
    assign _7418 = x_v21 + _7417;
    assign _7420 = f_start_ok ? _1974 : _7418;
    assign _321 = _7420;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o21 <= _1974;
        else
            x_o21 <= _321;
    end
    assign _7427 = _676 ? _7426 : x_o21;
    assign x_v21 = _7427;
    assign _851 = x_v21[2:0];
    assign _853 = _851 == _3586;
    always @* begin
        case (_833)
        0:
            f_tick = vdd;
        1:
            f_tick = _853;
        2:
            f_tick = _856;
        default:
            f_tick = _858;
        endcase
    end
    assign _7447 = f_tick & _7446;
    assign _7450 = _7447 ? _7449 : x_v9;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7438 <= _3835;
        else
            _7438 <= x_o48;
    end
    assign _7429 = _2153 ? _7210 : _3835;
    assign _7430 = f_in_eval ? _7429 : f_ent_rst;
    assign _7432 = f_start_ok ? _3586 : _7430;
    assign _323 = _7432;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o48 <= _3835;
        else
            x_o48 <= _323;
    end
    assign _7439 = _676 ? _7438 : x_o48;
    assign f_ent_rst = _7439;
    assign _7442 = f_ent_rst[1:1];
    assign _833 = f_rec[54:53];
    assign _835 = _833 == _3889;
    assign _836 = ~ _835;
    assign _831 = f_beat == _3830;
    assign _326 = host_pre_entry;
    assign _829 = _326 & f_in_fetch;
    assign _832 = _829 & _831;
    assign f_pre_fix = _832 & _836;
    assign _7443 = f_pre_fix & _7442;
    assign _7454 = _7443 ? _7453 : _7450;
    assign _7440 = f_a_rst[1:1];
    assign _7441 = f_act_en & _7440;
    assign _7457 = _7441 ? _7456 : _7454;
    assign _7459 = f_start_ok ? _2121 : _7457;
    assign _327 = _7459;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o9 <= _2121;
        else
            x_o9 <= _327;
    end
    assign _7466 = _676 ? _7465 : x_o9;
    assign x_v9 = _7466;
    assign _1463 = _1386[56:55];
    always @* begin
        case (_1463)
        0:
            _1464 = f_clk0;
        1:
            _1464 = x_v9;
        2:
            _1464 = x_v8;
        default:
            _1464 = x_v8;
        endcase
    end
    assign _1466 = _1464 == _1957;
    assign _1583 = _1466 ? _1582 : _1572;
    assign _772 = { f_in_eval,
                    f_in_eval };
    assign _773 = { _772,
                    _772 };
    assign _774 = { _773,
                    _773 };
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7482 <= _2207;
        else
            _7482 <= _7479;
    end
    assign f_chgmask3 = _1407[7:0];
    assign f_chgmask2 = _1395[7:0];
    assign f_chgmask0 = _751[7:0];
    always @* begin
        case (f_winner)
        0:
            _7472 = f_chgmask0;
        1:
            _7472 = f_chgmask1;
        2:
            _7472 = f_chgmask2;
        default:
            _7472 = f_chgmask3;
        endcase
    end
    assign _7473 = _2153 ? _7472 : _2207;
    assign _7474 = ~ _7473;
    assign f_watch = f_rec[48:41];
    assign _7469 = ~ f_watch;
    assign _7470 = f_changed_all & _7469;
    assign _7475 = _7470 & _7474;
    assign _330 = host_keep_chg;
    assign _7467 = f_in_eval & _330;
    assign _7476 = _7467 ? _7475 : _2207;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7479 <= _2207;
        else
            _7479 <= _7476;
    end
    assign _7483 = _676 ? _7482 : _7479;
    assign f_kept = _7483;
    assign _775 = f_kept & _774;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _768 <= _2207;
        else
            _768 <= _713;
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _713 <= _2207;
        else
            _713 <= f_pins_s;
    end
    assign _769 = _676 ? _768 : _713;
    assign f_chg_now = f_pins_s ^ _769;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _9030 <= _2207;
        else
            _9030 <= x_o7;
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _9010 <= _753;
        else
            _9010 <= x_o2;
    end
    assign _333 = host_start_loc_b;
    assign _335 = host_start_loc;
    assign _9006 = f_slot ? _333 : _335;
    assign _9003 = _6366 ? _6364 : x_v2;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7491 <= _753;
        else
            _7491 <= x_o47;
    end
    assign _337 = host_recover_loc_b;
    assign _339 = host_recover_loc;
    assign _7484 = f_slot ? _337 : _339;
    assign _7485 = f_start_ok ? _7484 : x_v47;
    assign _340 = _7485;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o47 <= _753;
        else
            x_o47 <= _340;
    end
    assign _7492 = _676 ? _7491 : x_o47;
    assign x_v47 = _7492;
    assign f_policy = f_rec[50:49];
    assign _9000 = f_policy == _2199;
    assign _9001 = _9000 ? x_v47 : x_v2;
    assign _9002 = f_viol_now ? _9001 : x_v2;
    assign _9004 = _2153 ? _9003 : _9002;
    assign _8993 = _5770[9:4];
    assign _8992 = _5770[15:10];
    assign _5852 = ~ f_cmp_n1;
    assign _5850 = f_cmp_res[7:7];
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7503 <= _1962;
        else
            _7503 <= x_o55;
    end
    assign _7494 = f_cmp_run ? f_cmp_n1 : f_cmp_n;
    assign _7493 = x_v0 == _3608;
    assign _7495 = _7493 ? _7494 : f_cmp_n;
    assign _7497 = f_start_ok ? _1962 : _7495;
    assign _342 = _7497;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o55 <= _1962;
        else
            x_o55 <= _342;
    end
    assign _7504 = _676 ? _7503 : x_o55;
    assign f_cmp_n = _7504;
    assign f_cmp_n1 = _5772 ? _5850 : f_cmp_n;
    assign _5849 = ~ f_cmp_c1;
    assign _5837 = ~ f_cmp_z1;
    assign _5831 = f_cmp_a[7:1];
    assign _5830 = _5820 & f_cmp_c;
    assign _5832 = { _5830,
                     _5831 };
    assign _5829 = f_cmp_a ^ f_cmp_b;
    assign _5828 = f_cmp_a & f_cmp_b;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7515 <= _1962;
        else
            _7515 <= x_o54;
    end
    assign _5846 = f_cmp_a[0:0];
    assign _5844 = _5826[8:8];
    assign _5845 = _5844 ^ _5808;
    assign _5847 = _5841 ? _5846 : _5845;
    assign _5841 = _3670 == _3586;
    assign _5838 = _3670[2:2];
    assign _5839 = ~ _5838;
    assign _5842 = _5839 | _5841;
    assign _5843 = _5772 & _5842;
    assign f_cmp_c1 = _5843 ? _5847 : f_cmp_c;
    assign _7506 = f_cmp_run ? f_cmp_c1 : f_cmp_c;
    assign _7505 = x_v0 == _3608;
    assign _7507 = _7505 ? _7506 : f_cmp_c;
    assign _7509 = f_start_ok ? _1962 : _7507;
    assign _344 = _7509;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o54 <= _1962;
        else
            x_o54 <= _344;
    end
    assign _7516 = _676 ? _7515 : x_o54;
    assign f_cmp_c = _7516;
    assign _5823 = f_cmp_c ^ _5808;
    assign _5820 = f_cmp_op[3:3];
    assign _5819 = _3670 == _3833;
    assign _5821 = _5819 & _5820;
    assign _5817 = _3670 == _3828;
    assign _5822 = _5817 | _5821;
    assign _5824 = _5822 ? _5823 : _5808;
    assign _5825 = { _2207,
                     _5824 };
    assign _5807 = _3670 == _3830;
    assign _5805 = _3670 == _3833;
    assign _5808 = _5805 | _5807;
    assign _5809 = { _5808,
                     _5808 };
    assign _5810 = { _5809,
                     _5809 };
    assign _5811 = { _5810,
                     _5810 };
    assign _5802 = f_cmp_op[21:14];
    assign _5799 = f_clk0[15:8];
    assign _5798 = f_clk0[7:0];
    assign _5800 = _5785 ? _5799 : _5798;
    assign _5792 = f_tb_ok & _3145;
    assign _5793 = ~ _5792;
    assign _5794 = { _5793,
                     _5793 };
    assign _5795 = { _5794,
                     _5794 };
    assign _5796 = { _5795,
                     _5795 };
    assign _5797 = f_tb_q | _5796;
    assign _5791 = f_cmp_op[12:10];
    always @* begin
        case (_5791)
        0:
            _5801 = f_cmp_r0;
        1:
            _5801 = f_cmp_r1;
        2:
            _5801 = f_cmp_r2;
        3:
            _5801 = f_cmp_r3;
        4:
            _5801 = f_rx_sr;
        5:
            _5801 = _5797;
        6:
            _5801 = x_v16;
        default:
            _5801 = _5800;
        endcase
    end
    assign f_cmp_b = _3692 ? _5802 : _5801;
    assign _5812 = f_cmp_b ^ _5811;
    assign _5813 = { gnd,
                     _5812 };
    assign _5787 = f_clk0[15:8];
    assign _5786 = f_clk0[7:0];
    assign _5784 = f_cmp_op[14:14];
    assign _3692 = f_cmp_op[13:13];
    assign _5783 = ~ _3692;
    assign _5785 = _5783 & _5784;
    assign _5788 = _5785 ? _5787 : _5786;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7545 <= _2207;
        else
            _7545 <= x_o16;
    end
    assign _7536 = f_cmp_op[6:4];
    assign _7538 = _7536 == _3822;
    assign _7533 = _3670 == _3830;
    assign _7534 = ~ _7533;
    assign _7535 = f_cmp_run & _7534;
    assign _7539 = _7535 & _7538;
    assign _7540 = _7539 ? f_cmp_res : _7531;
    assign _7541 = f_cmp_run ? _7540 : _7531;
    assign _347 = host_cnt_b;
    assign _7528 = x_v16 + _4163;
    assign _349 = host_cnt_a;
    assign _351 = host_cnt_updown;
    assign _7529 = _351 ? _7528 : _349;
    assign _7526 = x_v16 - _4163;
    assign _7523 = f_rec[22:21];
    assign _7521 = _1407[90:89];
    assign _7520 = _1395[90:89];
    assign _7519 = _1386[90:89];
    assign _7518 = _751[90:89];
    always @* begin
        case (f_winner)
        0:
            _7522 = _7518;
        1:
            _7522 = _7519;
        2:
            _7522 = _7520;
        default:
            _7522 = _7521;
        endcase
    end
    assign _7524 = f_entry_now ? _7523 : _7522;
    always @* begin
        case (_7524)
        0:
            _7530 = x_v16;
        1:
            _7530 = _7526;
        2:
            _7530 = _7529;
        default:
            _7530 = _347;
        endcase
    end
    assign _7531 = f_act_en ? _7530 : x_v16;
    assign _7517 = x_v0 == _3608;
    assign _7542 = _7517 ? _7541 : _7531;
    assign _352 = _7542;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o16 <= _2207;
        else
            x_o16 <= _352;
    end
    assign _7546 = _676 ? _7545 : x_o16;
    assign x_v16 = _7546;
    assign _7553 = f_tb_infl ? _3844 : f_tb_ok;
    assign _7555 = _7548 ? _1962 : _7553;
    assign _7557 = f_cmp_ptr ? _1962 : _7555;
    assign _7559 = _3894 ? _1962 : _7557;
    assign _354 = _7559;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_ok <= _1962;
        else
            f_tb_ok <= _354;
    end
    assign _5777 = f_tb_ok & _3145;
    assign _5778 = ~ _5777;
    assign _5779 = { _5778,
                     _5778 };
    assign _5780 = { _5779,
                     _5779 };
    assign _5781 = { _5780,
                     _5780 };
    assign _3208 = ~ f_tb_wv;
    assign _3157 = f_pkt_tx_req1 | _2379;
    assign _3158 = ~ _3157;
    assign _2308 = ~ _2307;
    assign _2303 = ~ _2302;
    assign _8839 = ~ _2485;
    assign _8840 = _616 & _8839;
    assign _8841 = _8840 | _2752;
    assign _8844 = _8841 ? _2198 : _2199;
    assign _8832 = ~ _2776;
    assign _8833 = _2768 & _8832;
    assign _8834 = _1227 | _8833;
    assign _8835 = _8834 | _8824;
    assign _8837 = _8835 ? _2199 : _8831;
    assign _8818 = g_run_0 + _3833;
    assign _8815 = g_run_0 + _3833;
    assign _8811 = vdd == g_last_0;
    assign _8809 = g_run_0 == _3835;
    assign _8810 = ~ _8809;
    assign _8812 = _8810 & _8811;
    assign _8816 = _8812 ? _8815 : _3833;
    assign _8807 = _600 == _2199;
    assign _8819 = _8807 ? _8818 : _8816;
    assign _8820 = _8819 == _356;
    assign _8801 = g_run_0 + _3833;
    assign _8797 = gnd == g_last_0;
    assign _8795 = g_run_0 == _3835;
    assign _8796 = ~ _8795;
    assign _8798 = _8796 & _8797;
    assign _8802 = _8798 ? _8801 : _3833;
    assign _8793 = _600 == _2199;
    assign _8804 = _8793 ? _3835 : _8802;
    assign _8805 = _8804 == _356;
    assign _8821 = _4032 ? _8820 : _8805;
    assign _8822 = _2686 & _8821;
    assign _8823 = ~ _8822;
    assign _8789 = g_left_0 == _6895;
    assign _8787 = g_left_0 == _753;
    assign _8790 = _6954 ? _8789 : _8787;
    assign _8782 = g_cnt_0 + _9040;
    assign _8783 = _8782 == _2710;
    assign _8780 = g_cnt_0 == _2710;
    assign _8784 = _2712 ? _8783 : _8780;
    assign _8778 = ~ _4041;
    assign _8776 = ~ g_hunt_0;
    assign _8777 = _2683 & _8776;
    assign _8779 = _8777 & _8778;
    assign _8785 = _8779 & _8784;
    assign _8791 = _8785 & _8790;
    assign _8824 = _8791 & _8823;
    assign _8826 = _8824 ? _3608 : _8775;
    assign _8828 = _4041 ? _3889 : _8826;
    assign _8772 = _2776 ? _8770 : _3608;
    assign _8766 = _2295 & _2504;
    assign _8768 = _8766 ? _2199 : g_mode_0;
    assign _8770 = _2754 ? _2199 : _8768;
    assign _8773 = _2768 ? _8772 : _8770;
    assign _8775 = _4007 ? _3889 : _8773;
    assign _2646 = _2640 == _2121;
    assign _2643 = _2559 == _2640;
    assign _2634 = _588[15:2];
    assign _2635 = { _3889,
                     _2634 };
    assign _2631 = _588[15:1];
    assign _2632 = { _1962,
                     _2631 };
    assign _2636 = _2632 + _2635;
    assign _2628 = _588[15:1];
    assign _2629 = { _1962,
                     _2628 };
    assign _2626 = _616 & _2506;
    assign _2637 = _2626 ? _2636 : _2629;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2640 <= _2121;
        else
            _2640 <= _2637;
    end
    assign _2641 = g_ph_0 == _2640;
    assign _2625 = ~ _2624;
    assign _2642 = _2625 & _2641;
    assign _2644 = _2618 ? _2643 : _2642;
    assign _2647 = _2516 ? _2646 : _2644;
    assign _8758 = ~ _2598;
    assign _8756 = ~ _4021;
    assign _8754 = ~ _2485;
    assign _8755 = _2506 & _8754;
    assign _8757 = _8755 & _8756;
    assign _8759 = _8757 & _8758;
    assign _8752 = ~ _6935;
    assign _8753 = g_hunt_0 & _8752;
    assign _8760 = _8753 & _8759;
    assign _8761 = _2692 ? _8760 : _8751;
    assign _4039 = _4032 == _4038;
    assign _4040 = ~ _4039;
    assign _356 = host_lane0_stuff_len;
    assign _8743 = g_run_0 + _3833;
    assign _8744 = _4032 ? _8743 : _3835;
    assign _8739 = g_run_0 + _3833;
    assign _8735 = _4032 == g_last_0;
    assign _8733 = g_run_0 == _3835;
    assign _8734 = ~ _8733;
    assign _8736 = _8734 & _8735;
    assign _8740 = _8736 ? _8739 : _3833;
    assign _8731 = _600 == _2199;
    assign _8745 = _8731 ? _8744 : _8740;
    assign _8746 = _4041 ? _8729 : _8745;
    assign _8725 = g_run_0 + _3833;
    assign _8726 = _7699 ? _8725 : _3835;
    assign _8721 = g_run_0 + _3833;
    assign _8717 = _7699 == g_last_0;
    assign _8715 = g_run_0 == _3835;
    assign _8716 = ~ _8715;
    assign _8718 = _8716 & _8717;
    assign _8722 = _8718 ? _8721 : _3833;
    assign _8713 = _600 == _2199;
    assign _8727 = _8713 ? _8726 : _8722;
    assign _8728 = _2776 ? _8727 : g_run_0;
    assign _2756 = ~ _616;
    assign _8710 = ~ _2327;
    assign _8703 = _2307 ? _3844 : _2302;
    assign _357 = _2302;
    assign _3720 = ~ _357;
    assign _3714 = _624[2:2];
    assign _3713 = _624[0:0];
    assign _3715 = _3713 ^ _3714;
    assign _3716 = _676 & _3715;
    assign _3717 = ~ _3716;
    assign _3718 = ~ _3717;
    assign _8501 = _554 + _4905;
    assign _8499 = _554 - _4905;
    assign _8502 = _6507 ? _8501 : _8499;
    assign _4140 = _554 == _4409;
    assign _6506 = ~ _4140;
    assign _6503 = ~ _552;
    assign _359 = host_tx_push;
    assign _6504 = _359 & _6503;
    assign _8495 = _7757 ? _4170 : _1962;
    assign _4180 = _624[3:3];
    assign _4179 = _624[0:0];
    assign _4181 = _4179 ^ _4180;
    assign _4182 = _676 & _4181;
    assign _4183 = ~ _4182;
    assign _4175 = _624[3:3];
    assign _4174 = _624[1:1];
    assign _4176 = _4174 ^ _4175;
    assign _4177 = _676 & _4176;
    assign _4178 = ~ _4177;
    assign _4184 = _552 ? _4183 : _4178;
    assign _4171 = _532 & _548;
    assign _4172 = ~ _4171;
    assign _3109 = ~ g_rx_push;
    assign _3103 = g_bitpos + _3833;
    assign _3098 = ~ _3011;
    assign g_tx_bit = _3088 & _3096;
    assign _3099 = g_tx_bit & _3098;
    assign _3100 = _3099 & g_data_left;
    assign _3101 = _3041 | _3100;
    assign _3104 = _3101 ? _3103 : g_bitpos;
    assign _3106 = _3104 == _3835;
    assign _3107 = ~ _3106;
    assign _3069 = ~ _507;
    assign _3068 = _3067 & _548;
    assign _3070 = _3068 & _3069;
    assign _3108 = _3070 & _3107;
    assign _3110 = _3108 & _3109;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3113 <= _1962;
        else
            _3113 <= _3110;
    end
    assign _3055 = _3054 & _507;
    assign _3056 = ~ _3055;
    assign _3046 = g_bitpos == _3586;
    assign _3037 = g_cnt[5:0];
    assign _3038 = _3037 < _497;
    assign _3039 = ~ _3038;
    assign _3034 = 10'b0000000000;
    assign _3033 = g_cnt[15:6];
    assign _3035 = _3033 == _3034;
    assign _3036 = ~ _3035;
    assign _3040 = _3036 | _3039;
    assign _3017 = ~ g_hunt;
    assign _8483 = ~ _2811;
    assign _8484 = _548 & _8483;
    assign _8485 = _8484 | _3072;
    assign _8488 = _8485 ? _2198 : _2199;
    assign _8476 = ~ _3096;
    assign _8477 = _3088 & _8476;
    assign _8478 = _1261 | _8477;
    assign _8479 = _8478 | _8468;
    assign _8481 = _8479 ? _2199 : _8475;
    assign _8462 = g_run + _3833;
    assign _8459 = g_run + _3833;
    assign _8455 = vdd == g_last;
    assign _8453 = g_run == _3835;
    assign _8454 = ~ _8453;
    assign _8456 = _8454 & _8455;
    assign _8460 = _8456 ? _8459 : _3833;
    assign _8451 = _535 == _2199;
    assign _8463 = _8451 ? _8462 : _8460;
    assign _8464 = _8463 == _363;
    assign _8445 = g_run + _3833;
    assign _8441 = gnd == g_last;
    assign _8439 = g_run == _3835;
    assign _8440 = ~ _8439;
    assign _8442 = _8440 & _8441;
    assign _8446 = _8442 ? _8445 : _3833;
    assign _8437 = _535 == _2199;
    assign _8448 = _8437 ? _3835 : _8446;
    assign _8449 = _8448 == _363;
    assign _8465 = _4104 ? _8464 : _8449;
    assign _8466 = _3006 & _8465;
    assign _8467 = ~ _8466;
    assign _8433 = g_left == _6895;
    assign _8431 = g_left == _753;
    assign _8434 = _6872 ? _8433 : _8431;
    assign _8426 = g_cnt + _9040;
    assign _8427 = _8426 == _3030;
    assign _8424 = g_cnt == _3030;
    assign _8428 = _3032 ? _8427 : _8424;
    assign _8422 = ~ _4113;
    assign _8420 = ~ g_hunt;
    assign _8421 = _3003 & _8420;
    assign _8423 = _8421 & _8422;
    assign _8429 = _8423 & _8428;
    assign _8435 = _8429 & _8434;
    assign _8468 = _8435 & _8467;
    assign _8470 = _8468 ? _3608 : _8419;
    assign _8472 = _4113 ? _3889 : _8470;
    assign _8416 = _3096 ? _8414 : _3608;
    assign _8410 = _2346 & _2830;
    assign _8412 = _8410 ? _2199 : g_mode;
    assign _8414 = _3074 ? _2199 : _8412;
    assign _8417 = _3088 ? _8416 : _8414;
    assign _7590 = _3096 ? _7589 : _7562;
    assign _7591 = _3088 ? _7590 : _7562;
    assign _360 = _7591;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7562 <= _1962;
        else
            _7562 <= _360;
    end
    assign _7603 = ~ _7589;
    assign _7601 = ~ f_lane1_out;
    assign _7602 = _7589 ? f_lane1_out : _7601;
    always @* begin
        case (_542)
        0:
            _7604 = _7589;
        1:
            _7604 = _7602;
        2:
            _7604 = _7603;
        default:
            _7604 = _7589;
        endcase
    end
    assign _7605 = _3096 ? _7604 : _3844;
    assign _7606 = _3088 ? _7605 : f_lane1_out;
    assign _7598 = ~ _3087;
    assign _7595 = _542 == _2199;
    assign _7592 = ~ _548;
    assign _7593 = _2348 & _7592;
    assign _7596 = _7593 & _7595;
    assign _7597 = _7596 & _3002;
    assign _7599 = _7597 & _7598;
    assign _7607 = _7599 ? _7562 : _7606;
    assign _7609 = _4079 ? _3844 : _7607;
    assign _7611 = _3067 ? _3844 : _7609;
    assign _7613 = _3054 ? _3844 : _7611;
    assign _7615 = _4064 ? _3844 : _7613;
    assign _361 = _7615;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _361;
    end
    assign _4077 = _2823 == f_lane1_out;
    assign _4078 = ~ _4077;
    assign _2969 = _2963 == _2121;
    assign _2966 = _2882 == _2963;
    assign _2957 = _521[15:2];
    assign _2958 = { _3889,
                     _2957 };
    assign _2954 = _521[15:1];
    assign _2955 = { _1962,
                     _2954 };
    assign _2959 = _2955 + _2958;
    assign _2951 = _521[15:1];
    assign _2952 = { _1962,
                     _2951 };
    assign _2949 = _548 & _2832;
    assign _2960 = _2949 ? _2959 : _2952;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2963 <= _2121;
        else
            _2963 <= _2960;
    end
    assign _2964 = g_ph == _2963;
    assign _2948 = ~ _2947;
    assign _2965 = _2948 & _2964;
    assign _2967 = _2941 ? _2966 : _2965;
    assign _2970 = _2842 ? _2969 : _2967;
    assign _8402 = ~ _2921;
    assign _8400 = ~ _4093;
    assign _8398 = ~ _2811;
    assign _8399 = _2832 & _8398;
    assign _8401 = _8399 & _8400;
    assign _8403 = _8401 & _8402;
    assign _8396 = ~ _6843;
    assign _8397 = g_hunt & _8396;
    assign _8404 = _8397 & _8403;
    assign _8405 = _3012 ? _8404 : _8395;
    assign _4111 = _4104 == _4110;
    assign _4112 = ~ _4111;
    assign _363 = host_lane1_stuff_len;
    assign _8387 = g_run + _3833;
    assign _8388 = _4104 ? _8387 : _3835;
    assign _8383 = g_run + _3833;
    assign _8379 = _4104 == g_last;
    assign _8377 = g_run == _3835;
    assign _8378 = ~ _8377;
    assign _8380 = _8378 & _8379;
    assign _8384 = _8380 ? _8383 : _3833;
    assign _8375 = _535 == _2199;
    assign _8389 = _8375 ? _8388 : _8384;
    assign _8390 = _4113 ? _8373 : _8389;
    assign _8369 = g_run + _3833;
    assign _8370 = _7589 ? _8369 : _3835;
    assign _8365 = g_run + _3833;
    assign _7618 = _4113 ? _7617 : _4104;
    assign _7616 = _3096 ? _7589 : g_last;
    assign _7617 = _3088 ? _7616 : g_last;
    assign _7619 = _3003 ? _7618 : _7617;
    assign _7621 = _3054 ? _3844 : _7619;
    assign _364 = _7621;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_last <= vdd;
        else
            g_last <= _364;
    end
    assign _4109 = ~ g_last;
    assign _4106 = _535 == _2198;
    assign _4110 = _4106 ? _4109 : gnd;
    assign _7586 = _7578[7:7];
    assign _7585 = _7578[6:6];
    assign _7584 = _7578[5:5];
    assign _7583 = _7578[4:4];
    assign _7582 = _7578[3:3];
    assign _7581 = _7578[2:2];
    assign _7580 = _7578[1:1];
    assign _7576 = _7568[7:7];
    assign _7575 = _7568[6:6];
    assign _7574 = _7568[5:5];
    assign _7573 = _7568[4:4];
    assign _7572 = _7568[3:3];
    assign _7571 = _7568[2:2];
    assign _7570 = _7568[1:1];
    assign _7569 = _7568[0:0];
    assign _7577 = { _7569,
                     _7570,
                     _7571,
                     _7572,
                     _7573,
                     _7574,
                     _7575,
                     _7576 };
    assign _7578 = _383 ? _7568 : _7577;
    assign _7579 = _7578[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _7587 = _7579;
        1:
            _7587 = _7580;
        2:
            _7587 = _7581;
        3:
            _7587 = _7582;
        4:
            _7587 = _7583;
        5:
            _7587 = _7584;
        6:
            _7587 = _7585;
        default:
            _7587 = _7586;
        endcase
    end
    assign _366 = host_lane1_crc_inv;
    assign _368 = host_lane1_init;
    assign _7657 = g_crc[30:0];
    assign _7659 = { _7657,
                     _1962 };
    assign _7650 = g_crc[31:31];
    assign _7651 = _4104 ^ _7650;
    assign _7653 = _7651 ? _370 : _4497;
    assign _7647 = g_crc[30:0];
    assign _7649 = { _7647,
                     _1962 };
    assign _7654 = _7649 ^ _7653;
    assign _7643 = g_cnt[5:0];
    assign _7644 = _7643 < _499;
    assign _7645 = ~ _7644;
    assign _7638 = g_cnt[15:6];
    assign _7640 = _7638 == _3034;
    assign _7641 = ~ _7640;
    assign _7637 = ~ _525;
    assign _7642 = _7637 | _7641;
    assign _7646 = _7642 | _7645;
    assign _7655 = _7646 ? _7654 : _7636;
    assign _7656 = _3032 ? _7655 : _7636;
    assign _7660 = _6872 ? _7659 : _7656;
    assign _7661 = _3012 ? _7660 : _7636;
    assign _7662 = _4113 ? _7636 : _7661;
    assign _370 = host_lane1_poly;
    assign _7628 = g_crc[31:31];
    assign _7629 = _7589 ^ _7628;
    assign _7631 = _7629 ? _370 : _4497;
    assign _7625 = g_crc[30:0];
    assign _7627 = { _7625,
                     _1962 };
    assign _7632 = _7627 ^ _7631;
    assign _7622 = g_crc[30:0];
    assign _7624 = { _7622,
                     _1962 };
    assign _7633 = g_data_left ? _7632 : _7624;
    assign _7634 = _3011 ? g_crc : _7633;
    assign _7635 = _3096 ? _7634 : g_crc;
    assign _7636 = _3088 ? _7635 : g_crc;
    assign _7663 = _3003 ? _7662 : _7636;
    assign _7664 = _3054 ? _368 : _7663;
    assign _7666 = _4064 ? _4497 : _7664;
    assign _371 = _7666;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_crc <= _4497;
        else
            g_crc <= _371;
    end
    assign _6876 = g_crc[31:31];
    assign _6877 = _6876 ^ _366;
    assign _7588 = g_data_left ? _7587 : _6877;
    assign _7589 = _3011 ? _4110 : _7588;
    assign _8361 = _7589 == g_last;
    assign _8359 = g_run == _3835;
    assign _8360 = ~ _8359;
    assign _8362 = _8360 & _8361;
    assign _8366 = _8362 ? _8365 : _3833;
    assign _8357 = _535 == _2199;
    assign _8371 = _8357 ? _8370 : _8366;
    assign _8372 = _3096 ? _8371 : g_run;
    assign _2999 = f_strobes[7:7];
    assign _2998 = f_strobes[6:6];
    assign _2997 = f_strobes[5:5];
    assign _2996 = f_strobes[4:4];
    assign _2995 = f_strobes[3:3];
    assign _2994 = f_strobes[2:2];
    assign _2993 = f_strobes[1:1];
    assign _6164 = ~ _3087;
    assign _6157 = _3088 & _6156;
    assign _7667 = _6157 ? _3096 : g_ck_slot;
    assign _6150 = _4079 | _3067;
    assign _6151 = _6150 | _3054;
    assign _6152 = _6151 | _4064;
    assign _7669 = _6152 ? _1962 : _7667;
    assign _372 = _7669;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_ck_slot <= _1962;
        else
            g_ck_slot <= _372;
    end
    assign _6155 = ~ _544;
    assign _374 = host_lane1_ck_en;
    assign _6153 = ~ _548;
    assign _6154 = _6153 & _374;
    assign _6156 = _6154 & _6155;
    assign _6158 = _6156 & _2348;
    assign _6162 = _6158 & g_ck_slot;
    assign _6163 = _6162 & _3002;
    assign f_strobe1 = _6163 & _6164;
    assign _6186 = ~ _2767;
    assign _6179 = _2768 & _6178;
    assign _8011 = _6179 ? _2776 : g_ck_slot_0;
    assign _7700 = _2776 ? _7699 : _7672;
    assign _7701 = _2768 ? _7700 : _7672;
    assign _375 = _7701;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7672 <= _1962;
        else
            _7672 <= _375;
    end
    assign _7998 = ~ _7699;
    assign _7996 = ~ f_lane0_out;
    assign _7997 = _7699 ? f_lane0_out : _7996;
    assign _7704 = _4041 ? _7703 : _4032;
    assign _7702 = _2776 ? _7699 : g_last_0;
    assign _7703 = _2768 ? _7702 : g_last_0;
    assign _7705 = _2683 ? _7704 : _7703;
    assign _7707 = _2734 ? _3844 : _7705;
    assign _376 = _7707;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_last_0 <= vdd;
        else
            g_last_0 <= _376;
    end
    assign _4037 = ~ g_last_0;
    assign _4034 = _600 == _2198;
    assign _4038 = _4034 ? _4037 : gnd;
    assign _7696 = _7688[7:7];
    assign _7695 = _7688[6:6];
    assign _7694 = _7688[5:5];
    assign _7693 = _7688[4:4];
    assign _7692 = _7688[3:3];
    assign _7691 = _7688[2:2];
    assign _7690 = _7688[1:1];
    assign _7686 = _7678[7:7];
    assign _7685 = _7678[6:6];
    assign _7684 = _7678[5:5];
    assign _7683 = _7678[4:4];
    assign _7682 = _7678[3:3];
    assign _7681 = _7678[2:2];
    assign _7680 = _7678[1:1];
    assign _7739 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7741 = _7738 ? _1962 : _7739;
    assign _7743 = _7731 ? _1962 : _7741;
    assign _377 = _7743;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2307 <= _1962;
        else
            _2307 <= _377;
    end
    assign _7747 = _2307 ? _3966 : _7746;
    assign _378 = _7747;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7746 <= _2207;
        else
            _7746 <= _378;
    end
    assign _379 = _7746;
    assign _6602 = _6510 == _3900;
    assign _6603 = _6507 & _6602;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6604 <= _1974;
        else
            if (_6603)
                _6604 <= _6500;
    end
    assign _6596 = _6510 == _5757;
    assign _6597 = _6507 & _6596;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6598 <= _1974;
        else
            if (_6597)
                _6598 <= _6500;
    end
    assign _6590 = _6510 == _5751;
    assign _6591 = _6507 & _6590;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6592 <= _1974;
        else
            if (_6591)
                _6592 <= _6500;
    end
    assign _6584 = _6510 == _5745;
    assign _6585 = _6507 & _6584;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6586 <= _1974;
        else
            if (_6585)
                _6586 <= _6500;
    end
    assign _6578 = _6510 == _5739;
    assign _6579 = _6507 & _6578;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6580 <= _1974;
        else
            if (_6579)
                _6580 <= _6500;
    end
    assign _6572 = _6510 == _5733;
    assign _6573 = _6507 & _6572;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6574 <= _1974;
        else
            if (_6573)
                _6574 <= _6500;
    end
    assign _6566 = _6510 == _5727;
    assign _6567 = _6507 & _6566;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6568 <= _1974;
        else
            if (_6567)
                _6568 <= _6500;
    end
    assign _6560 = _6510 == _5721;
    assign _6561 = _6507 & _6560;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6562 <= _1974;
        else
            if (_6561)
                _6562 <= _6500;
    end
    assign _6554 = _6510 == _5715;
    assign _6555 = _6507 & _6554;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6556 <= _1974;
        else
            if (_6555)
                _6556 <= _6500;
    end
    assign _6548 = _6510 == _5709;
    assign _6549 = _6507 & _6548;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6550 <= _1974;
        else
            if (_6549)
                _6550 <= _6500;
    end
    assign _6542 = _6510 == _5703;
    assign _6543 = _6507 & _6542;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6544 <= _1974;
        else
            if (_6543)
                _6544 <= _6500;
    end
    assign _6536 = _6510 == _5697;
    assign _6537 = _6507 & _6536;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6538 <= _1974;
        else
            if (_6537)
                _6538 <= _6500;
    end
    assign _6530 = _6510 == _5691;
    assign _6531 = _6507 & _6530;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6532 <= _1974;
        else
            if (_6531)
                _6532 <= _6500;
    end
    assign _6524 = _6510 == _5685;
    assign _6525 = _6507 & _6524;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6526 <= _1974;
        else
            if (_6525)
                _6526 <= _6500;
    end
    assign _6518 = _6510 == _3904;
    assign _6519 = _6507 & _6518;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6520 <= _1974;
        else
            if (_6519)
                _6520 <= _6500;
    end
    assign _7749 = _6510 + _3904;
    assign _7750 = _6507 ? _7749 : _6510;
    assign _380 = _7750;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6510 <= _1970;
        else
            _6510 <= _380;
    end
    assign _6512 = _6510 == _1970;
    assign _6513 = _6507 & _6512;
    assign _7757 = _4170 & _4185;
    assign _7758 = _7757 ? g_byte : _7755;
    assign _7756 = _7752 ? g_byte : _7755;
    assign _7759 = _4189 ? _7758 : _7756;
    assign _381 = _7759;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7755 <= _2207;
        else
            _7755 <= _381;
    end
    assign _7841 = g_byte[7:1];
    assign _7842 = { _4104,
                     _7841 };
    assign _7839 = g_byte[6:0];
    assign _7840 = { _7839,
                     _4104 };
    assign _383 = host_lane1_lsb_first;
    assign _7843 = _383 ? _7842 : _7840;
    assign _7844 = _3041 ? _7843 : _7838;
    assign _7845 = _3032 ? _7844 : _7838;
    assign _7846 = _3012 ? _7845 : _7838;
    assign _7847 = _4113 ? _7838 : _7846;
    assign _3965 = _385[127:120];
    assign _3964 = _385[119:112];
    assign _3963 = _385[111:104];
    assign _3962 = _385[103:96];
    assign _3961 = _385[95:88];
    assign _3960 = _385[87:80];
    assign _3959 = _385[79:72];
    assign _3958 = _385[71:64];
    assign _3957 = _385[63:56];
    assign _3956 = _385[55:48];
    assign _3955 = _385[47:40];
    assign _3954 = _385[39:32];
    assign _3953 = _385[31:24];
    assign _3952 = _385[23:16];
    assign _3951 = _385[15:8];
    assign _385 = ram_rec_rdata;
    assign _3950 = _385[7:0];
    assign _2437 = f_pkt_addr0[11:0];
    assign _7760 = f_pkt_addr0[11:0];
    assign _7761 = f_pkt_acc0 ? _7760 : f_pkt_wa0;
    assign _386 = _7761;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_pkt_wa0 <= _2214;
        else
            f_pkt_wa0 <= _386;
    end
    assign _2438 = f_pkt_tx_req0 ? _2437 : f_pkt_wa0;
    assign _2431 = f_pkt_addr1[11:0];
    assign _7762 = f_pkt_addr1[11:0];
    assign _7763 = f_pkt_acc1 ? _7762 : f_pkt_wa1;
    assign _387 = _7763;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_pkt_wa1 <= _2214;
        else
            f_pkt_wa1 <= _387;
    end
    assign _2432 = f_pkt_tx_req1 ? _2431 : f_pkt_wa1;
    assign _7764 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _388 = _7764;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_wa <= _2214;
        else
            f_tb_wa <= _388;
    end
    assign _2426 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _3174 = ~ f_sweeping;
    assign _390 = host_pkt_addr;
    assign _3167 = { gnd,
                     _390 };
    assign _3168 = _3167 < _2324;
    assign _3169 = _392 & _3168;
    assign _392 = host_pkt_we;
    assign _7765 = _3175 ? _392 : _3202;
    assign _393 = _7765;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3202 <= _1962;
        else
            _3202 <= _393;
    end
    assign _7766 = ~ _3202;
    assign _7767 = f_pkt_gh & _7766;
    assign _394 = _7767;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3943 <= _1962;
        else
            _3943 <= _394;
    end
    assign _3194 = ~ f_tb_rv;
    assign _3192 = ~ f_tb_wv;
    assign _3193 = _3159 & _3192;
    assign _3195 = _3193 & _3194;
    assign f_pkt_gh = _3195 & f_pkt_host_v;
    assign _7774 = f_pkt_gh ? _1962 : f_pkt_host_v;
    assign _7776 = _3175 ? _3844 : _7774;
    assign _7778 = f_spec_we ? _1962 : _7776;
    assign _395 = _7778;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_pkt_host_v <= _1962;
        else
            f_pkt_host_v <= _395;
    end
    assign _7779 = f_pkt_host_v | _3943;
    assign _396 = _7779;
    assign _3170 = _396 | _3169;
    assign _3171 = _398 & _3170;
    assign _3172 = ~ _3171;
    assign _398 = host_pkt_req;
    assign _3173 = _398 & _3172;
    assign _3175 = _3173 & _3174;
    assign _7780 = _3175 ? _390 : _2391;
    assign _399 = _7780;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2391 <= _2214;
        else
            _2391 <= _399;
    end
    assign _7801 = f_tb_rd ? _1962 : f_tb_rv;
    assign _7803 = _7548 ? _3844 : _7801;
    assign _7805 = f_cmp_ptr ? _1962 : _7803;
    assign _7788 = f_cmp_ptr ? _3844 : f_tb_moved;
    assign _7790 = f_cmp_ask ? _1962 : _7788;
    assign _7792 = _3894 ? _1962 : _7790;
    assign _400 = _7792;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_moved <= _1962;
        else
            f_tb_moved <= _400;
    end
    assign _7785 = f_cmp_ptr | f_tb_moved;
    assign _7797 = f_cmp_run & _7796;
    assign f_cmp_fire = _7797;
    assign _7781 = f_cmp_fire & _3145;
    assign f_cmp_ask = _7781 & _7785;
    assign _7807 = f_cmp_ask ? _3844 : _7805;
    assign _7809 = _7799 ? _1962 : _7807;
    assign _7810 = _3894 ? _622 : _7809;
    assign _402 = _7810;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_rv <= _1962;
        else
            f_tb_rv <= _402;
    end
    assign _7825 = f_tb_wr ? _1962 : f_tb_wv;
    assign f_tb_wr = _3159 & f_tb_wv;
    assign _3153 = ~ f_tb_wv;
    assign _3161 = _3153 | f_tb_wr;
    assign _2416 = _404 < _5703;
    assign _2417 = ~ _2416;
    assign _2413 = _404 < _5709;
    assign _2414 = ~ _2413;
    assign _2410 = _404 < _5715;
    assign _2411 = ~ _2410;
    assign _2407 = _404 < _5721;
    assign _2408 = ~ _2407;
    assign _2404 = _404 < _5727;
    assign _2405 = ~ _2404;
    assign _2401 = _404 < _5733;
    assign _2402 = ~ _2401;
    assign _404 = host_tbl_size;
    assign _2398 = _404 < _5739;
    assign _2399 = ~ _2398;
    assign _2419 = { _2399,
                     _2402,
                     _2405,
                     _2408,
                     _2411,
                     _2414,
                     _2417,
                     _3900 };
    assign _2395 = 11'b00000000000;
    assign _7819 = f_tb_ptr[2:0];
    assign _7820 = { _7819,
                     f_cmp_res };
    assign _7813 = f_tb_ptr[2:0];
    assign _7814 = { _7813,
                     f_rx_sr };
    assign _7811 = 11'b00000000001;
    assign _7812 = f_tb_ptr + _7811;
    assign _7815 = f_tb_addr ? _7814 : _7812;
    assign _7817 = f_tb_home ? _2395 : _7815;
    assign _7818 = _7548 ? _7817 : f_tb_ptr;
    assign _7821 = f_cmp_ptr ? _7820 : _7818;
    assign _7823 = _3894 ? _2395 : _7821;
    assign _405 = _7823;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_ptr <= _2395;
        else
            f_tb_ptr <= _405;
    end
    assign _2420 = f_tb_ptr & _2419;
    assign _2421 = { gnd,
                     _2420 };
    assign _407 = host_tbl_base;
    assign _2393 = { _407,
                     _1970 };
    assign f_tb_addr_now = _2393 | _2421;
    assign _3149 = { gnd,
                     f_tb_addr_now };
    assign _3150 = _3149 < _2324;
    assign _3151 = ~ _3150;
    assign _409 = host_tbl_ro;
    assign _3147 = ~ _409;
    assign _3146 = f_tb_store & _3145;
    assign _3148 = _3146 & _3147;
    assign _3152 = _3148 & _3151;
    assign f_tb_acc = _3152 & _3161;
    assign _7827 = f_tb_acc ? _3844 : _7825;
    assign _7829 = f_spec_we ? _1962 : _7827;
    assign _410 = _7829;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_wv <= _1962;
        else
            f_tb_wv <= _410;
    end
    assign _2388 = f_tb_wv | f_tb_rv;
    assign _2427 = _2388 ? _2426 : _2391;
    assign _2433 = f_pkt_g1 ? _2432 : _2427;
    assign _2439 = f_pkt_g0 ? _2438 : _2433;
    assign _7830 = _2439[3:0];
    assign _411 = _7830;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3949 <= _1970;
        else
            _3949 <= _411;
    end
    always @* begin
        case (_3949)
        0:
            _3966 = _3950;
        1:
            _3966 = _3951;
        2:
            _3966 = _3952;
        3:
            _3966 = _3953;
        4:
            _3966 = _3954;
        5:
            _3966 = _3955;
        6:
            _3966 = _3956;
        7:
            _3966 = _3957;
        8:
            _3966 = _3958;
        9:
            _3966 = _3959;
        10:
            _3966 = _3960;
        11:
            _3966 = _3961;
        12:
            _3966 = _3962;
        13:
            _3966 = _3963;
        14:
            _3966 = _3964;
        default:
            _3966 = _3965;
        endcase
    end
    assign _7834 = _2358 ? _3966 : _7833;
    assign _412 = _7834;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7833 <= _2207;
        else
            _7833 <= _412;
    end
    assign _413 = _7833;
    assign _7563 = ~ _548;
    assign _7564 = _532 & _7563;
    assign _7565 = _7564 ? _413 : _6606;
    assign _7567 = _3769 ? _2205 : _7565;
    assign _7568 = _3757 ? _7567 : g_byte;
    assign _7835 = g_data_left ? _7568 : g_byte;
    assign _7836 = _3011 ? g_byte : _7835;
    assign _7837 = _3096 ? _7836 : g_byte;
    assign _7838 = _3088 ? _7837 : g_byte;
    assign _7848 = _3003 ? _7847 : _7838;
    assign _414 = _7848;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_byte <= _2207;
        else
            g_byte <= _414;
    end
    assign _7919 = _4170 ? _7755 : g_byte;
    assign _7856 = _7855 ? f_eng_d : _7853;
    assign _7854 = _7850 ? f_eng_d : _7853;
    assign _7857 = _4232 ? _7856 : _7854;
    assign _7858 = _423 ? _7853 : _7857;
    assign _415 = _7858;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7853 <= _2207;
        else
            _7853 <= _415;
    end
    assign _6486 = f_rx_sr[0:0];
    assign _6488 = { _6486,
                     _2194 };
    assign _6484 = f_rx_sr[7:7];
    assign _6485 = { _2194,
                     _6484 };
    assign _6489 = f_rx_msb ? _6488 : _6485;
    assign _6479 = f_rx_sr[1:0];
    assign _6481 = { _6479,
                     _753 };
    assign _6477 = f_rx_sr[7:6];
    assign _6478 = { _753,
                     _6477 };
    assign _6482 = f_rx_msb ? _6481 : _6478;
    assign _6472 = f_rx_sr[2:0];
    assign _6474 = { _6472,
                     _4903 };
    assign _6470 = f_rx_sr[7:5];
    assign _6471 = { _4903,
                     _6470 };
    assign _6475 = f_rx_msb ? _6474 : _6471;
    assign _6465 = f_rx_sr[3:0];
    assign _6467 = { _6465,
                     _1970 };
    assign _6463 = f_rx_sr[7:4];
    assign _6464 = { _1970,
                     _6463 };
    assign _6468 = f_rx_msb ? _6467 : _6464;
    assign _6458 = f_rx_sr[4:0];
    assign _6460 = { _6458,
                     _3835 };
    assign _6456 = f_rx_sr[7:3];
    assign _6457 = { _3835,
                     _6456 };
    assign _6461 = f_rx_msb ? _6460 : _6457;
    assign _6451 = f_rx_sr[5:0];
    assign _6453 = { _6451,
                     _3889 };
    assign _6449 = f_rx_sr[7:2];
    assign _6450 = { _3889,
                     _6449 };
    assign _6454 = f_rx_msb ? _6453 : _6450;
    assign _6444 = f_rx_sr[6:0];
    assign _6446 = { _6444,
                     _1962 };
    assign _6442 = f_rx_sr[7:1];
    assign _6443 = { _1962,
                     _6442 };
    assign _6447 = f_rx_msb ? _6446 : _6443;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7873 <= _1962;
        else
            _7873 <= x_o15;
    end
    assign _7862 = f_a_rx_op == _2199;
    assign _7864 = _7862 ? _3844 : f_rx_msb;
    assign _7860 = f_a_rx_op == _2198;
    assign _7866 = _7860 ? _1962 : _7864;
    assign _7867 = f_act_en ? _7866 : f_rx_msb;
    assign _416 = _7867;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o15 <= _1962;
        else
            x_o15 <= _416;
    end
    assign _7874 = _676 ? _7873 : x_o15;
    assign f_rx_msb = _7874;
    assign _6440 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _6438 = f_rx_n[2:0];
    assign _6439 = _3835 - _6438;
    always @* begin
        case (_6439)
        0:
            _6490 = _6440;
        1:
            _6490 = _6447;
        2:
            _6490 = _6454;
        3:
            _6490 = _6461;
        4:
            _6490 = _6468;
        5:
            _6490 = _6475;
        6:
            _6490 = _6482;
        default:
            _6490 = _6489;
        endcase
    end
    assign _6491 = f_partial ? _6490 : f_rx_sr;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_eng_d <= _2207;
        else
            f_eng_d <= _6491;
    end
    assign _7855 = f_eng_wait & f_eng_push;
    assign _7914 = _7855 ? f_eng_wait : _1962;
    assign _7849 = ~ f_eng_wait;
    assign _7850 = _7849 & f_eng_push;
    assign _7912 = _7850 ? _3844 : f_eng_wait;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7901 <= _1970;
        else
            _7901 <= x_o14;
    end
    assign _7890 = _7888[3:0];
    assign _7886 = 5'b01000;
    assign _7885 = 5'b00100;
    assign _7884 = 5'b00010;
    always @* begin
        case (_7056)
        0:
            _7887 = _4905;
        1:
            _7887 = _7884;
        2:
            _7887 = _7885;
        default:
            _7887 = _7886;
        endcase
    end
    assign _7882 = { gnd,
                     f_rx_n };
    assign _7888 = _7882 + _7887;
    assign _7889 = _7886 < _7888;
    assign _7892 = _7889 ? _5721 : _7890;
    assign _7878 = f_a_rx_op == _3608;
    assign _7880 = _7878 ? _1970 : f_rx_n;
    assign _7876 = f_a_rx_op == _2199;
    assign _7893 = _7876 ? _7892 : _7880;
    assign _7875 = f_a_rx_op == _2198;
    assign _7894 = _7875 ? _7892 : _7893;
    assign _7895 = f_act_en ? _7894 : f_rx_n;
    assign _418 = _7895;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o14 <= _1970;
        else
            x_o14 <= _418;
    end
    assign _7902 = _676 ? _7901 : x_o14;
    assign f_rx_n = _7902;
    assign _3510 = f_rx_n == _1970;
    assign _3511 = ~ _3510;
    assign _3506 = f_w_rx_pin[0:0];
    assign _3505 = ~ f_entry_now;
    assign f_partial = _3505 & _3506;
    assign _3508 = ~ f_partial;
    assign _3512 = _3508 | _3511;
    assign _3503 = ~ f_tb_store;
    assign _3501 = f_a_rx_op == _3608;
    assign _3502 = f_act_en & _3501;
    assign _3504 = _3502 & _3503;
    assign _3513 = _3504 & _3512;
    assign _4222 = _3513 & _1180;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_eng_push <= _1962;
        else
            f_eng_push <= _4222;
    end
    assign _4231 = f_eng_wait | f_eng_push;
    assign _4228 = _4170 | _4185;
    assign _4229 = ~ _4228;
    assign _4227 = ~ _4138;
    assign _4230 = _4227 & _4229;
    assign _4232 = _4230 & _4231;
    assign _7915 = _4232 ? _7914 : _7912;
    assign _1177 = _624[1:1];
    assign _1178 = _1177 ^ f_slot;
    assign _1179 = _676 & _1178;
    assign _1180 = ~ _1179;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7909 <= _1962;
        else
            _7909 <= _1180;
    end
    assign _421 = host_rx_commit;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _7905 <= _1962;
        else
            _7905 <= f_viol_now;
    end
    assign _422 = _7905;
    assign _7906 = _422 & _421;
    assign _7910 = _7906 & _7909;
    assign _423 = _7910;
    assign _7917 = _423 ? _1962 : _7915;
    assign _424 = _7917;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_eng_wait <= _1962;
        else
            f_eng_wait <= _424;
    end
    assign _7918 = f_eng_wait ? _7853 : f_eng_d;
    assign _7920 = _4189 ? _7919 : _7918;
    assign _7921 = _4138 ? g_byte_0 : _7920;
    assign _425 = _7921;
    assign _426 = _425;
    assign _6499 = { gnd,
                     _426 };
    assign _428 = host_tx_data;
    assign _430 = host_tx_mark;
    assign _6498 = { _430,
                     _428 };
    assign _6500 = _553 ? _6499 : _6498;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6514 <= _1974;
        else
            if (_6513)
                _6514 <= _6500;
    end
    assign _7926 = _6497 + _3904;
    assign _7923 = ~ f_tx_empty;
    assign _4705 = ~ _548;
    assign _4706 = _532 & _4705;
    assign _4707 = ~ _4706;
    assign _4708 = _4704 & _4707;
    assign _4698 = ~ _616;
    assign _4699 = _618 & _4698;
    assign _4700 = ~ _4699;
    assign _4701 = _4697 & _4700;
    assign _4709 = _4701 | _4708;
    assign _1165 = _624[0:0];
    assign _1170 = _1165 ^ f_slot;
    assign _1171 = _676 & _1170;
    assign _1172 = ~ _1171;
    assign _4682 = ~ f_tb_load;
    assign _3474 = f_a_tx_op == _2199;
    assign _3469 = f_rec[20:19];
    assign f_a_tx_op = f_entry_now ? _3469 : _3468;
    assign _3472 = f_a_tx_op == _2198;
    assign _3475 = _3472 | _3474;
    assign _4681 = f_act_en & _3475;
    assign _4683 = _4681 & _4682;
    assign _4684 = _4683 & _1172;
    assign _7922 = _4684 | _4709;
    assign _431 = _7922;
    assign _7924 = _431 & _7923;
    assign _7927 = _7924 ? _7926 : _6497;
    assign _432 = _7927;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _6497 <= _1970;
        else
            _6497 <= _432;
    end
    always @* begin
        case (_6497)
        0:
            _6605 = _6514;
        1:
            _6605 = _6520;
        2:
            _6605 = _6526;
        3:
            _6605 = _6532;
        4:
            _6605 = _6538;
        5:
            _6605 = _6544;
        6:
            _6605 = _6550;
        7:
            _6605 = _6556;
        8:
            _6605 = _6562;
        9:
            _6605 = _6568;
        10:
            _6605 = _6574;
        11:
            _6605 = _6580;
        12:
            _6605 = _6586;
        13:
            _6605 = _6592;
        14:
            _6605 = _6598;
        default:
            _6605 = _6604;
        endcase
    end
    assign _6606 = _6605[7:0];
    assign _7673 = ~ _616;
    assign _7674 = _618 & _7673;
    assign _7675 = _7674 ? _379 : _6606;
    assign _7677 = _3721 ? _2205 : _7675;
    assign _7934 = g_byte_0[7:1];
    assign _7935 = { _4032,
                     _7934 };
    assign _7932 = g_byte_0[6:0];
    assign _7933 = { _7932,
                     _4032 };
    assign _7936 = _435 ? _7935 : _7933;
    assign _7937 = _2721 ? _7936 : _7931;
    assign _7938 = _2712 ? _7937 : _7931;
    assign _7939 = _2692 ? _7938 : _7931;
    assign _7940 = _4041 ? _7931 : _7939;
    assign _7928 = g_data_left_0 ? _7678 : g_byte_0;
    assign _7929 = _2691 ? g_byte_0 : _7928;
    assign _7930 = _2776 ? _7929 : g_byte_0;
    assign _7931 = _2768 ? _7930 : g_byte_0;
    assign _7941 = _2683 ? _7940 : _7931;
    assign _433 = _7941;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_byte_0 <= _2207;
        else
            g_byte_0 <= _433;
    end
    assign _7678 = _3709 ? _7677 : g_byte_0;
    assign _7679 = _7678[0:0];
    assign _7687 = { _7679,
                     _7680,
                     _7681,
                     _7682,
                     _7683,
                     _7684,
                     _7685,
                     _7686 };
    assign _435 = host_lane0_lsb_first;
    assign _7688 = _435 ? _7678 : _7687;
    assign _7689 = _7688[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _7697 = _7689;
        1:
            _7697 = _7690;
        2:
            _7697 = _7691;
        3:
            _7697 = _7692;
        4:
            _7697 = _7693;
        5:
            _7697 = _7694;
        6:
            _7697 = _7695;
        default:
            _7697 = _7696;
        endcase
    end
    assign _437 = host_lane0_crc_inv;
    assign _439 = host_lane0_init;
    assign _7977 = g_crc_0[30:0];
    assign _7979 = { _7977,
                     _1962 };
    assign _7970 = g_crc_0[31:31];
    assign _7971 = _4032 ^ _7970;
    assign _7973 = _7971 ? _441 : _4497;
    assign _7967 = g_crc_0[30:0];
    assign _7969 = { _7967,
                     _1962 };
    assign _7974 = _7969 ^ _7973;
    assign _7963 = g_cnt_0[5:0];
    assign _7964 = _7963 < _564;
    assign _7965 = ~ _7964;
    assign _7958 = g_cnt_0[15:6];
    assign _7960 = _7958 == _3034;
    assign _7961 = ~ _7960;
    assign _7957 = ~ _592;
    assign _7962 = _7957 | _7961;
    assign _7966 = _7962 | _7965;
    assign _7975 = _7966 ? _7974 : _7956;
    assign _7976 = _2712 ? _7975 : _7956;
    assign _7980 = _6954 ? _7979 : _7976;
    assign _7981 = _2692 ? _7980 : _7956;
    assign _7982 = _4041 ? _7956 : _7981;
    assign _441 = host_lane0_poly;
    assign _7948 = g_crc_0[31:31];
    assign _7949 = _7699 ^ _7948;
    assign _7951 = _7949 ? _441 : _4497;
    assign _7945 = g_crc_0[30:0];
    assign _7947 = { _7945,
                     _1962 };
    assign _7952 = _7947 ^ _7951;
    assign _7942 = g_crc_0[30:0];
    assign _7944 = { _7942,
                     _1962 };
    assign _7953 = g_data_left_0 ? _7952 : _7944;
    assign _7954 = _2691 ? g_crc_0 : _7953;
    assign _7955 = _2776 ? _7954 : g_crc_0;
    assign _7956 = _2768 ? _7955 : g_crc_0;
    assign _7983 = _2683 ? _7982 : _7956;
    assign _7984 = _2734 ? _439 : _7983;
    assign _7986 = _3992 ? _4497 : _7984;
    assign _442 = _7986;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_crc_0 <= _4497;
        else
            g_crc_0 <= _442;
    end
    assign _6958 = g_crc_0[31:31];
    assign _6959 = _6958 ^ _437;
    assign _7698 = g_data_left_0 ? _7697 : _6959;
    assign _7699 = _2691 ? _4038 : _7698;
    always @* begin
        case (_603)
        0:
            _7999 = _7699;
        1:
            _7999 = _7997;
        2:
            _7999 = _7998;
        default:
            _7999 = _7699;
        endcase
    end
    assign _8000 = _2776 ? _7999 : _3844;
    assign _8001 = _2768 ? _8000 : f_lane0_out;
    assign _2679 = f_strobes[7:7];
    assign _2678 = f_strobes[6:6];
    assign _2677 = f_strobes[5:5];
    assign _2676 = f_strobes[4:4];
    assign _2675 = f_strobes[3:3];
    assign _2674 = f_strobes[2:2];
    assign _2673 = f_strobes[1:1];
    assign _2672 = f_strobes[0:0];
    assign _444 = host_lane0_samp_dly;
    always @* begin
        case (_444)
        0:
            f_samp0 = _2672;
        1:
            f_samp0 = _2673;
        2:
            f_samp0 = _2674;
        3:
            f_samp0 = _2675;
        4:
            f_samp0 = _2676;
        5:
            f_samp0 = _2677;
        6:
            f_samp0 = _2678;
        default:
            f_samp0 = _2679;
        endcase
    end
    assign _2666 = ~ _2660;
    assign _2667 = _2663 & _2666;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2663 <= _1962;
        else
            _2663 <= _2660;
    end
    assign _2664 = ~ _2663;
    assign _2656 = _707[7:7];
    assign _2655 = _707[6:6];
    assign _2654 = _707[5:5];
    assign _2653 = _707[4:4];
    assign _2652 = _707[3:3];
    assign _2651 = _707[2:2];
    assign _2650 = _707[1:1];
    assign _2649 = _707[0:0];
    assign _446 = host_lane0_clk_pin;
    always @* begin
        case (_446)
        0:
            _2657 = _2649;
        1:
            _2657 = _2650;
        2:
            _2657 = _2651;
        3:
            _2657 = _2652;
        4:
            _2657 = _2653;
        5:
            _2657 = _2654;
        6:
            _2657 = _2655;
        default:
            _2657 = _2656;
        endcase
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2660 <= _1962;
        else
            _2660 <= _2657;
    end
    assign _2665 = _2660 & _2664;
    assign _448 = host_lane0_clk_edge;
    assign _2668 = _448 ? _2667 : _2665;
    assign _2681 = _2484 ? f_samp0 : _2668;
    assign _2763 = g_ph_0 == _2121;
    assign _2760 = ~ _2624;
    assign _2759 = ~ _2618;
    assign _2761 = _2759 & _2760;
    assign _2764 = _2761 & _2763;
    assign _2765 = _2516 ? vdd : _2764;
    assign _2758 = ~ _2512;
    assign _2766 = _2758 & _2765;
    assign _2767 = _2485 ? _2681 : _2766;
    assign _7993 = ~ _2767;
    assign _7990 = _603 == _2199;
    assign _7987 = ~ _616;
    assign _7988 = _2297 & _7987;
    assign _7991 = _7988 & _7990;
    assign _7992 = _7991 & _2682;
    assign _7994 = _7992 & _7993;
    assign _8002 = _7994 ? _7672 : _8001;
    assign _8004 = _4007 ? _3844 : _8002;
    assign _8006 = _2747 ? _3844 : _8004;
    assign _8008 = _2734 ? _3844 : _8006;
    assign _8010 = _3992 ? _3844 : _8008;
    assign _449 = _8010;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _449;
    end
    assign _4005 = _2497 == f_lane0_out;
    assign _4006 = ~ _4005;
    assign _3999 = _603 == _2199;
    assign _4000 = ~ _3999;
    assign _3996 = ~ _609;
    assign _451 = host_lane0_readback;
    assign _3993 = ~ _616;
    assign _3994 = _2297 & _3993;
    assign _3995 = _3994 & _451;
    assign _3997 = _3995 & _3996;
    assign _4001 = _3997 & _4000;
    assign _4002 = _4001 & _2682;
    assign _4007 = _4002 & _4006;
    assign _6172 = _4007 | _2747;
    assign _6173 = _6172 | _2734;
    assign _6174 = _6173 | _3992;
    assign _8013 = _6174 ? _1962 : _8011;
    assign _452 = _8013;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_ck_slot_0 <= _1962;
        else
            g_ck_slot_0 <= _452;
    end
    assign _6177 = ~ _609;
    assign _454 = host_lane0_ck_en;
    assign _6175 = ~ _616;
    assign _6176 = _6175 & _454;
    assign _6178 = _6176 & _6177;
    assign _6180 = _6178 & _2297;
    assign _6184 = _6180 & g_ck_slot_0;
    assign _6185 = _6184 & _2682;
    assign f_strobe0 = _6185 & _6186;
    assign _8014 = f_strobe0 | f_strobe1;
    assign _455 = _8014;
    assign _8068 = f_strobes[6:0];
    assign _8069 = { _8068,
                     _455 };
    assign _8062 = f_lane_cmd == _3822;
    assign _8057 = _624[3:3];
    assign _8058 = _8057 ^ f_slot;
    assign _8059 = _676 & _8058;
    assign _8060 = ~ _8059;
    assign _8063 = _8060 & _8062;
    assign _8064 = _8063 & _548;
    assign _8065 = _8064 & _540;
    assign _8053 = f_lane_cmd == _3833;
    assign _8048 = _624[2:2];
    assign _8049 = _8048 ^ f_slot;
    assign _8050 = _676 & _8049;
    assign _8051 = ~ _8050;
    assign _8054 = _8051 & _8053;
    assign _8055 = _8054 & _616;
    assign _8056 = _8055 & _607;
    assign _8066 = _8056 | _8065;
    assign _8039 = _624[3:3];
    assign _8040 = _8039 ^ f_slot;
    assign _8041 = _676 & _8040;
    assign _8042 = ~ _8041;
    assign _8043 = ~ _8042;
    assign _8044 = _612 | _8043;
    assign _8045 = _3984 & _8044;
    assign _8036 = f_lane_cmd == _3824;
    assign _8031 = _624[3:3];
    assign _8032 = _8031 ^ f_slot;
    assign _8033 = _676 & _8032;
    assign _8034 = ~ _8033;
    assign _8037 = _8034 & _8036;
    assign _8038 = _8037 | _3979;
    assign _8046 = _8038 | _8045;
    assign _8023 = _624[2:2];
    assign _8024 = _8023 ^ f_slot;
    assign _8025 = _676 & _8024;
    assign _8026 = ~ _8025;
    assign _8027 = ~ _8026;
    assign _8028 = _612 | _8027;
    assign _8029 = _3984 & _8028;
    assign _8020 = f_lane_cmd == _3824;
    assign _8015 = _624[2:2];
    assign _8016 = _8015 ^ f_slot;
    assign _8017 = _676 & _8016;
    assign _8018 = ~ _8017;
    assign _8021 = _8018 & _8020;
    assign _8022 = _8021 | _3979;
    assign _8030 = _8022 | _8029;
    assign _8047 = _8030 | _8046;
    assign _8067 = _8047 | _8066;
    assign _456 = _8067;
    assign _8071 = _456 ? _2207 : _8069;
    assign _457 = _8071;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_strobes <= _2207;
        else
            f_strobes <= _457;
    end
    assign _2992 = f_strobes[0:0];
    assign _459 = host_lane1_samp_dly;
    always @* begin
        case (_459)
        0:
            f_samp1 = _2992;
        1:
            f_samp1 = _2993;
        2:
            f_samp1 = _2994;
        3:
            f_samp1 = _2995;
        4:
            f_samp1 = _2996;
        5:
            f_samp1 = _2997;
        6:
            f_samp1 = _2998;
        default:
            f_samp1 = _2999;
        endcase
    end
    assign _2989 = ~ _2983;
    assign _2990 = _2986 & _2989;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2986 <= _1962;
        else
            _2986 <= _2983;
    end
    assign _2987 = ~ _2986;
    assign _2979 = _707[7:7];
    assign _2978 = _707[6:6];
    assign _2977 = _707[5:5];
    assign _2976 = _707[4:4];
    assign _2975 = _707[3:3];
    assign _2974 = _707[2:2];
    assign _2973 = _707[1:1];
    assign _2972 = _707[0:0];
    assign _461 = host_lane1_clk_pin;
    always @* begin
        case (_461)
        0:
            _2980 = _2972;
        1:
            _2980 = _2973;
        2:
            _2980 = _2974;
        3:
            _2980 = _2975;
        4:
            _2980 = _2976;
        5:
            _2980 = _2977;
        6:
            _2980 = _2978;
        default:
            _2980 = _2979;
        endcase
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2983 <= _1962;
        else
            _2983 <= _2980;
    end
    assign _2988 = _2983 & _2987;
    assign _463 = host_lane1_clk_edge;
    assign _2991 = _463 ? _2990 : _2988;
    assign _3001 = _2810 ? f_samp1 : _2991;
    assign _3083 = g_ph == _2121;
    assign _3080 = ~ _2947;
    assign _3079 = ~ _2941;
    assign _3081 = _3079 & _3080;
    assign _3084 = _3081 & _3083;
    assign _3085 = _2842 ? vdd : _3084;
    assign _3078 = ~ _2838;
    assign _3086 = _3078 & _3085;
    assign _3087 = _2811 ? _3001 : _3086;
    assign _3076 = ~ _548;
    assign _8354 = ~ _2373;
    assign _2371 = f_pkt_addr1 < _2324;
    assign _2372 = ~ _2371;
    assign _2366 = { gnd,
                     _2363 };
    assign _465 = host_pkt1_start;
    assign _2365 = { gnd,
                     _465 };
    assign f_pkt_addr1 = _2365 + _2366;
    assign _2368 = f_pkt_addr1[12:12];
    assign _2369 = ~ _2368;
    assign _467 = host_pkt1_len;
    assign _8089 = 12'b000000000001;
    assign _8090 = _2363 + _8089;
    assign _8087 = _2363 + _8089;
    assign _8085 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8088 = _8085 ? _8087 : _2363;
    assign _2375 = _532 & _548;
    assign _2379 = _2375 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2379;
    assign _8073 = f_pkt_wr1 ? _1962 : f_pkt_wv1;
    assign _8075 = f_pkt_acc1 ? _3844 : _8073;
    assign _8077 = f_spec_we ? _1962 : _8075;
    assign _468 = _8077;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_pkt_wv1 <= _1962;
        else
            f_pkt_wv1 <= _468;
    end
    assign _3117 = ~ f_pkt_wv1;
    assign _3119 = _3117 | f_pkt_wr1;
    assign _3115 = _532 & _548;
    assign f_pkt_push1 = _3114 & _3115;
    assign _3120 = f_pkt_push1 & _3119;
    assign f_pkt_acc1 = _3120 & _2373;
    assign _8091 = f_pkt_acc1 ? _8090 : _8088;
    assign _8093 = _8084 ? _2214 : _8091;
    assign _469 = _8093;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2363 <= _2214;
        else
            _2363 <= _469;
    end
    assign _2364 = _2363 < _467;
    assign _2370 = _2364 & _2369;
    assign _2373 = _2370 & _2372;
    assign _2359 = ~ _2358;
    assign _2354 = ~ _2353;
    assign _2349 = _2346 | _2348;
    assign _8119 = _8084 ? _3844 : _2343;
    assign _8121 = _8117 ? _1962 : _8119;
    assign _470 = _8121;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2343 <= _1962;
        else
            _2343 <= _470;
    end
    assign _2339 = ~ _548;
    assign _2340 = _532 & _2339;
    assign _2344 = _2340 & _2343;
    assign _2350 = _2344 & _2349;
    assign _2355 = _2350 & _2354;
    assign _2360 = _2355 & _2359;
    assign f_pkt_tx_req1 = _2360 & _2373;
    assign _2380 = f_pkt_tx_req1 | _2379;
    assign _8141 = f_pkt_wr0 ? _1962 : f_pkt_wv0;
    assign _2320 = 8'b10000000;
    assign _8126 = _2320 < _472;
    assign _472 = host_spec_locs;
    assign _8124 = _472 == _2207;
    assign _8127 = _8124 | _8126;
    assign _8129 = _8127 ? _2320 : _472;
    assign _8122 = _486 & _697;
    assign _8130 = _8122 ? _8129 : _2322;
    assign _473 = _8130;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2322 <= _2320;
        else
            _2322 <= _473;
    end
    assign _2324 = { _2322,
                     _4903 };
    assign _2325 = f_pkt_addr0 < _2324;
    assign _2326 = ~ _2325;
    assign _2315 = { gnd,
                     _2312 };
    assign _475 = host_pkt0_start;
    assign _2314 = { gnd,
                     _475 };
    assign f_pkt_addr0 = _2314 + _2315;
    assign _2317 = f_pkt_addr0[12:12];
    assign _2318 = ~ _2317;
    assign _477 = host_pkt0_len;
    assign _8136 = _2312 + _8089;
    assign _8133 = _2312 + _8089;
    assign _8131 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8134 = _8131 ? _8133 : _2312;
    assign _8137 = f_pkt_acc0 ? _8136 : _8134;
    assign _8139 = _7738 ? _2214 : _8137;
    assign _478 = _8139;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2312 <= _2214;
        else
            _2312 <= _478;
    end
    assign _2313 = _2312 < _477;
    assign _2319 = _2313 & _2318;
    assign _2327 = _2319 & _2326;
    assign _2334 = f_pkt_tx_req0 | _2333;
    assign f_pkt_g0 = _2287 & _2334;
    assign f_pkt_wr0 = f_pkt_g0 & _2333;
    assign _2797 = ~ f_pkt_wv0;
    assign _2799 = _2797 | f_pkt_wr0;
    assign _2795 = _618 & _616;
    assign f_pkt_push0 = _2794 & _2795;
    assign _2800 = f_pkt_push0 & _2799;
    assign f_pkt_acc0 = _2800 & _2327;
    assign _8143 = f_pkt_acc0 ? _3844 : _8141;
    assign _480 = host_main_b_we;
    assign _482 = host_base_b_we;
    assign _484 = host_main_locs_we;
    assign _7769 = _484 | _482;
    assign _7770 = _7769 | _480;
    assign _7771 = _7770 & _697;
    assign _486 = host_spec_locs_we;
    assign _7768 = _486 & _697;
    assign f_spec_we = _7768 | _7771;
    assign _8145 = f_spec_we ? _1962 : _8143;
    assign _487 = _8145;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_pkt_wv0 <= _1962;
        else
            f_pkt_wv0 <= _487;
    end
    assign _2329 = _618 & _616;
    assign _2333 = _2329 & f_pkt_wv0;
    assign _2336 = f_pkt_tx_req0 | _2333;
    assign _2337 = ~ _2336;
    assign _2338 = _2287 & _2337;
    assign f_pkt_g1 = _2338 & _2380;
    assign _8146 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8148 = _8084 ? _1962 : _8146;
    assign _8150 = _8117 ? _1962 : _8148;
    assign _488 = _8150;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2358 <= _1962;
        else
            _2358 <= _488;
    end
    assign _8347 = _2358 ? _3844 : _2353;
    assign _489 = _2353;
    assign _3768 = ~ _489;
    assign _3762 = _624[3:3];
    assign _3761 = _624[0:0];
    assign _3763 = _3761 ^ _3762;
    assign _3764 = _676 & _3763;
    assign _3765 = ~ _3764;
    assign _3766 = ~ _3765;
    assign _3767 = f_tx_empty | _3766;
    assign _3759 = ~ _548;
    assign _3760 = _532 & _3759;
    assign _3769 = _3760 ? _3768 : _3767;
    assign _4703 = ~ _3769;
    assign _8158 = g_bitpos + _3833;
    assign _8159 = _3041 ? _8158 : _8156;
    assign _8160 = _3032 ? _8159 : _8156;
    assign _8161 = _3012 ? _8160 : _8156;
    assign _8162 = _4113 ? _8156 : _8161;
    assign _8152 = g_bitpos + _3833;
    assign _8153 = g_data_left ? _8152 : g_bitpos;
    assign _8154 = _3011 ? g_bitpos : _8153;
    assign _8155 = _3096 ? _8154 : g_bitpos;
    assign _8156 = _3088 ? _8155 : g_bitpos;
    assign _8163 = _3003 ? _8162 : _8156;
    assign _8165 = _3054 ? _3835 : _8163;
    assign _490 = _8165;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_bitpos <= _3835;
        else
            g_bitpos <= _490;
    end
    assign _3756 = g_bitpos == _3835;
    assign _8181 = _8180 ? _8178 : g_lim;
    assign _8182 = g_len_cap ? _8181 : g_lim;
    assign _491 = _8182;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_lim <= _2207;
        else
            g_lim <= _491;
    end
    assign _3029 = { _2207,
                     g_lim };
    assign _493 = host_lane1_frame_bits;
    assign _8173 = g_sr[3:0];
    assign _495 = host_lane1_len_max;
    assign _8174 = _495 < _8173;
    assign _8175 = _8174 ? _495 : _8173;
    assign _8177 = { _1962,
                     _8175,
                     _3835 };
    assign _497 = host_lane1_skip;
    assign _8171 = { _3889,
                     _497 };
    assign _8178 = _8171 + _8177;
    assign _8179 = { _2207,
                     _8178 };
    assign _8180 = _8179 < _493;
    assign _8203 = _8180 ? _3844 : g_len_known;
    assign _499 = host_lane1_len_pos;
    assign _8189 = g_cnt[5:0];
    assign _8190 = _8189 == _499;
    assign _8185 = g_cnt[15:6];
    assign _8187 = _8185 == _3034;
    assign _8183 = ~ _525;
    assign _501 = host_lane1_len_en;
    assign _8184 = _501 & _8183;
    assign _8188 = _8184 & _8187;
    assign _8191 = _8188 & _8190;
    assign _8193 = _8191 ? _3844 : g_len_cap;
    assign _8194 = _3032 ? _8193 : g_len_cap;
    assign _8195 = _3012 ? _8194 : g_len_cap;
    assign _8196 = _4113 ? g_len_cap : _8195;
    assign _8197 = _3003 ? _8196 : g_len_cap;
    assign _8199 = g_len_cap ? _1962 : _8197;
    assign _8201 = _3054 ? _1962 : _8199;
    assign _502 = _8201;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_len_cap <= _1962;
        else
            g_len_cap <= _502;
    end
    assign _8204 = g_len_cap ? _8203 : g_len_known;
    assign _8206 = _3054 ? _1962 : _8204;
    assign _503 = _8206;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_len_known <= _1962;
        else
            g_len_known <= _503;
    end
    assign _3030 = g_len_known ? _3029 : _493;
    assign _8336 = g_cnt + _9040;
    assign _8337 = _3032 ? _8336 : _8334;
    assign _8338 = _3012 ? _8337 : _8334;
    assign _8339 = _4113 ? _8334 : _8338;
    assign _8330 = g_cnt + _9040;
    assign _8331 = g_data_left ? _8330 : g_cnt;
    assign _8332 = _3011 ? g_cnt : _8331;
    assign _505 = host_lane1_crc_width;
    assign _8321 = g_left - _6895;
    assign _6870 = ~ g_data_left;
    assign _507 = host_lane1_align;
    assign _8305 = _548 & _507;
    assign _509 = host_lane1_sync_mask;
    assign _511 = host_lane1_sync;
    assign _8208 = _542 == _2198;
    assign _8209 = _8208 ? _2823 : g_prev;
    assign _8210 = _3003 ? _8209 : g_prev;
    assign _8212 = _3054 ? _3844 : _8210;
    assign _512 = _8212;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_prev <= vdd;
        else
            g_prev <= _512;
    end
    assign _4103 = _2823 == g_prev;
    assign _8214 = _8213 ? _2823 : _4099;
    assign _8215 = _3003 ? _4099 : _8214;
    assign _513 = _8215;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4099 <= _1962;
        else
            _4099 <= _513;
    end
    assign _4095 = ~ _2921;
    assign _2920 = ~ g_slip;
    assign _2915 = _2912[17:0];
    assign _2911 = 19'b0000000000000000000;
    assign _2909 = _2849 + _2851;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2912 <= _2911;
        else
            _2912 <= _2909;
    end
    assign _2913 = _2912[18:18];
    assign _2914 = ~ _2913;
    assign _2916 = { _2914,
                     _2915 };
    assign _2907 = _2899[17:0];
    assign _2905 = _2899[18:18];
    assign _2906 = ~ _2905;
    assign _2908 = { _2906,
                     _2907 };
    assign _2917 = _2908 < _2916;
    assign _2902 = _2899[17:0];
    assign _2897 = ~ _2877;
    assign _2896 = ~ _2895;
    assign _2898 = _2896 & _2897;
    assign _2892 = { gnd,
                     g_ph };
    assign _2885 = g_ph == _2121;
    assign _2886 = { _2885,
                     _2885 };
    assign _2887 = { _2886,
                     _2886 };
    assign _2888 = { _2887,
                     _2887 };
    assign _2889 = { _2888,
                     _2888 };
    assign _2890 = { _2889,
                     _2885 };
    assign _2883 = { gnd,
                     _2882 };
    assign _2891 = _2883 | _2890;
    assign _2876 = ~ _2875;
    assign _8284 = ~ g_hoff;
    assign _8281 = _2346 & _2830;
    assign _8282 = _8281 & _2832;
    assign _8283 = _8282 ? _2875 : g_hoff;
    assign _2943 = _2927 < g_ph;
    assign _2944 = ~ _2943;
    assign _2882 = g_ph - _9040;
    assign _8266 = g_ph + _9040;
    assign _8267 = _2947 ? _8266 : g_ph;
    assign _8268 = _2941 ? _2882 : _8267;
    assign _8270 = _2842 ? _2121 : _8268;
    assign _8271 = _2838 ? _2927 : _8270;
    assign _8273 = _8271 + _9040;
    assign _8249 = _8245 == _2066;
    assign _8241 = { gnd,
                     _521 };
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8244 <= _2066;
        else
            _8244 <= _8241;
    end
    assign _8236 = 17'b00000000000000001;
    assign _8235 = { gnd,
                     _521 };
    assign _8237 = _8235 - _8236;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8240 <= _2066;
        else
            _8240 <= _8237;
    end
    assign _515 = host_lane1_div_frac;
    assign _8253 = { gnd,
                     _515 };
    assign _8255 = _8254[7:0];
    assign _8256 = _8251 ? _8255 : _8224;
    assign _8257 = _8221 ? _8256 : _8224;
    assign _8259 = _3054 ? _2207 : _8257;
    assign _516 = _8259;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8224 <= _2207;
        else
            _8224 <= _516;
    end
    assign _8252 = { gnd,
                     _8224 };
    assign _8254 = _8252 + _8253;
    assign _8260 = _8254[8:8];
    assign _8261 = _8251 ? _8260 : g_extra;
    assign _8262 = _8221 ? _8261 : g_extra;
    assign _8264 = _3054 ? _1962 : _8262;
    assign _517 = _8264;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_extra <= _1962;
        else
            g_extra <= _517;
    end
    assign _8245 = g_extra ? _8244 : _8240;
    assign _8231 = { gnd,
                     g_ph };
    assign _8246 = _8231 == _8245;
    assign _2946 = _2921 & _2945;
    assign _2947 = _2946 & g_hoff;
    assign _8229 = ~ _2947;
    assign _2940 = ~ g_hoff;
    assign _2939 = _2921 & _2938;
    assign _2941 = _2939 & _2940;
    assign _8228 = ~ _2941;
    assign _8230 = _8228 & _8229;
    assign _8247 = _8230 & _8246;
    assign _2840 = ~ _2832;
    assign _2841 = _2346 | _2840;
    assign _2842 = _2830 & _2841;
    assign _8250 = _2842 ? _8249 : _8247;
    assign _8226 = ~ _2838;
    assign _8225 = ~ _2811;
    assign _8227 = _8225 & _8226;
    assign _8251 = _8227 & _8250;
    assign _8275 = _8251 ? _2121 : _8273;
    assign _8220 = ~ _2811;
    assign _8217 = _2346 & _2830;
    assign _8216 = _2348 | _1261;
    assign _8218 = _8216 | _8217;
    assign _8219 = _8218 | _3074;
    assign _8221 = _8219 & _8220;
    assign _8276 = _8221 ? _8275 : g_ph;
    assign _8278 = _3054 ? _2121 : _8276;
    assign _518 = _8278;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_ph <= _2121;
        else
            g_ph <= _518;
    end
    assign _2942 = g_ph < _2927;
    assign _2870 = _2539[7:7];
    assign _2869 = _2539[6:6];
    assign _2868 = _2539[5:5];
    assign _2867 = _2539[4:4];
    assign _2866 = _2539[3:3];
    assign _2865 = _2539[2:2];
    assign _2864 = _2539[1:1];
    assign _2863 = _2539[0:0];
    always @* begin
        case (_538)
        0:
            _2871 = _2863;
        1:
            _2871 = _2864;
        2:
            _2871 = _2865;
        3:
            _2871 = _2866;
        4:
            _2871 = _2867;
        5:
            _2871 = _2868;
        6:
            _2871 = _2869;
        default:
            _2871 = _2870;
        endcase
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2874 <= _1962;
        else
            _2874 <= _2871;
    end
    assign _2875 = _2874 == _2823;
    assign _2894 = ~ g_hoff;
    assign _2895 = _2894 & _2875;
    assign _2945 = _2895 ? _2944 : _2942;
    assign _2936 = _2899[17:0];
    assign _2934 = _2899[18:18];
    assign _2935 = ~ _2934;
    assign _2937 = { _2935,
                     _2936 };
    assign _2932 = _2929[17:0];
    assign _2923 = _521[15:1];
    assign _2924 = { _1962,
                     _2923 };
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2927 <= _2121;
        else
            _2927 <= _2924;
    end
    assign _2929 = { gnd,
                     _2927,
                     _2198 };
    assign _2930 = _2929[18:18];
    assign _2931 = ~ _2930;
    assign _2933 = { _2931,
                     _2932 };
    assign _2938 = _2933 < _2937;
    assign _8279 = _2938 | _2945;
    assign _8280 = _2921 & _8279;
    assign _8285 = _8280 ? _8284 : _8283;
    assign _8286 = _2838 ? _2875 : _8285;
    assign _8288 = _3054 ? _1962 : _8286;
    assign _519 = _8288;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_hoff <= _1962;
        else
            g_hoff <= _519;
    end
    assign _2877 = g_hoff & _2876;
    assign _2893 = _2877 ? _2892 : _2891;
    assign _2899 = { _2893,
                     _2898,
                     vdd };
    assign _2900 = _2899[18:18];
    assign _2901 = ~ _2900;
    assign _2903 = { _2901,
                     _2902 };
    assign _2858 = _2855[17:0];
    assign _2851 = { _3835,
                     _521 };
    assign _521 = host_lane1_div_int;
    assign _2847 = _521[15:1];
    assign _2849 = { _3889,
                     _2847,
                     _3889 };
    assign _2852 = _2849 - _2851;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2855 <= _2911;
        else
            _2855 <= _2852;
    end
    assign _2856 = _2855[18:18];
    assign _2857 = ~ _2856;
    assign _2859 = { _2857,
                     _2858 };
    assign _2904 = _2859 < _2903;
    assign _2918 = _2904 & _2917;
    assign _1261 = g_mode == _3608;
    assign _2844 = _2348 | _1261;
    assign _2843 = _2830 & _2832;
    assign _2845 = _2843 & _2844;
    assign _2919 = _2845 & _2918;
    assign _2921 = _2919 & _2920;
    assign _8213 = _2921 | _2838;
    assign _8290 = _8213 ? _3844 : _4093;
    assign _8292 = _3003 ? _1962 : _8290;
    assign _8294 = _3054 ? _1962 : _8292;
    assign _522 = _8294;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4093 <= _1962;
        else
            _4093 <= _522;
    end
    assign _4089 = ~ _2811;
    assign _4090 = _2832 & _4089;
    assign _4094 = _4090 & _4093;
    assign _4096 = _4094 & _4095;
    assign _4100 = _4096 ? _4099 : _2823;
    assign _4088 = _542 == _2198;
    assign _4104 = _4088 ? _4103 : _4100;
    assign _8295 = _3012 ? _6839 : g_sr;
    assign _8296 = _4113 ? g_sr : _8295;
    assign _8297 = _3003 ? _8296 : g_sr;
    assign _8299 = _3054 ? _2121 : _8297;
    assign _523 = _8299;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_sr <= _2121;
        else
            g_sr <= _523;
    end
    assign _6838 = g_sr[14:0];
    assign _6839 = { _6838,
                     _4104 };
    assign _6840 = _6839 ^ _511;
    assign _6841 = _6840 & _509;
    assign _6843 = _6841 == _2121;
    assign _525 = host_lane1_crc_resid;
    assign _6833 = ~ _525;
    assign _6834 = _6833 | g_hunt;
    assign _6844 = _6834 & _6843;
    assign _8301 = _6844 ? _1962 : g_hunt;
    assign _8302 = _3012 ? _8301 : g_hunt;
    assign _8303 = _4113 ? g_hunt : _8302;
    assign _8304 = _3003 ? _8303 : g_hunt;
    assign _8306 = _3054 ? _8305 : _8304;
    assign _526 = _8306;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_hunt <= _1962;
        else
            g_hunt <= _526;
    end
    assign _6868 = ~ g_hunt;
    assign _6867 = _3003 & _3012;
    assign _6869 = _6867 & _6868;
    assign _6871 = _6869 & _6870;
    assign _6872 = _6871 & _3095;
    assign _8322 = _6872 ? _8321 : _8319;
    assign _3012 = ~ _3011;
    assign _8323 = _3012 ? _8322 : _8319;
    assign _8324 = _4113 ? _8319 : _8323;
    assign _8315 = g_left - _6895;
    assign _8316 = g_data_left ? g_left : _8315;
    assign _8317 = _3011 ? g_left : _8316;
    assign _8318 = _3096 ? _8317 : g_left;
    assign _8319 = _3088 ? _8318 : g_left;
    assign _8325 = _3003 ? _8324 : _8319;
    assign _8326 = _8313 ? _505 : _8325;
    assign _8328 = _3054 ? _753 : _8326;
    assign _527 = _8328;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_left <= _753;
        else
            g_left <= _527;
    end
    assign _3094 = g_left == _753;
    assign _3095 = ~ _3094;
    assign _3089 = _3011 | g_data_left;
    assign _3096 = _3089 | _3095;
    assign _8333 = _3096 ? _8332 : g_cnt;
    assign _8334 = _3088 ? _8333 : g_cnt;
    assign _8340 = _3003 ? _8339 : _8334;
    assign _8342 = _3054 ? _2121 : _8340;
    assign _528 = _8342;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_cnt <= _2121;
        else
            g_cnt <= _528;
    end
    assign g_data_left = g_cnt < _3030;
    assign _3753 = ~ _3011;
    assign _3754 = _3753 & g_data_left;
    assign _3757 = _3754 & _3756;
    assign _4702 = _3088 & _3757;
    assign _4704 = _4702 & _4703;
    assign _8343 = ~ _548;
    assign _8344 = _532 & _8343;
    assign _8345 = _8344 & _4704;
    assign _8349 = _8345 ? _1962 : _8347;
    assign _8083 = f_lane_cmd == _3822;
    assign _8078 = _624[3:3];
    assign _8079 = _8078 ^ f_slot;
    assign _8080 = _676 & _8079;
    assign _8081 = ~ _8080;
    assign _8084 = _8081 & _8083;
    assign _8351 = _8084 ? _1962 : _8349;
    assign _8109 = _624[3:3];
    assign _8110 = _8109 ^ f_slot;
    assign _8111 = _676 & _8110;
    assign _8112 = ~ _8111;
    assign _8113 = ~ _8112;
    assign _8114 = _612 | _8113;
    assign _8115 = _3984 & _8114;
    assign _8106 = f_lane_cmd == _3824;
    assign _8101 = _624[3:3];
    assign _8102 = _8101 ^ f_slot;
    assign _8103 = _676 & _8102;
    assign _8104 = ~ _8103;
    assign _8107 = _8104 & _8106;
    assign _8108 = _8107 | _3979;
    assign _8116 = _8108 | _8115;
    assign _8099 = f_lane_cmd == _3576;
    assign _8094 = _624[3:3];
    assign _8095 = _8094 ^ f_slot;
    assign _8096 = _676 & _8095;
    assign _8097 = ~ _8096;
    assign _8100 = _8097 & _8099;
    assign _8117 = _8100 | _8116;
    assign _8353 = _8117 ? _1962 : _8351;
    assign _529 = _8353;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2353 <= _1962;
        else
            _2353 <= _529;
    end
    assign _8355 = _2353 | _8354;
    assign _530 = _8355;
    assign _3071 = ~ _548;
    assign _532 = host_pkt1_en;
    assign _3072 = _532 & _3071;
    assign _2346 = g_mode == _2198;
    assign _3073 = _2346 & _3072;
    assign _3074 = _3073 & _530;
    assign _3075 = _2348 | _3074;
    assign _3077 = _3075 & _3076;
    assign _3088 = _3077 & _3087;
    assign _8373 = _3088 ? _8372 : g_run;
    assign _8391 = _3003 ? _8390 : _8373;
    assign _8393 = _3054 ? _3835 : _8391;
    assign _533 = _8393;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_run <= _3835;
        else
            g_run <= _533;
    end
    assign _3010 = g_run == _363;
    assign _535 = host_lane1_stuff;
    assign _3005 = _535 == _3889;
    assign _3006 = ~ _3005;
    assign _3011 = _3006 & _3010;
    assign _4113 = _3011 & _4112;
    assign _8406 = _4113 ? _8395 : _8405;
    assign _8395 = _2838 ? _1962 : g_slip;
    assign _8407 = _3003 ? _8406 : _8395;
    assign _8409 = _3054 ? _1962 : _8407;
    assign _536 = _8409;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_slip <= _1962;
        else
            g_slip <= _536;
    end
    assign _2832 = _542 == _2199;
    assign _2829 = ~ _2811;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2826 <= _1962;
        else
            _2826 <= _2823;
    end
    assign _2819 = _707[7:7];
    assign _2818 = _707[6:6];
    assign _2817 = _707[5:5];
    assign _2816 = _707[4:4];
    assign _2815 = _707[3:3];
    assign _2814 = _707[2:2];
    assign _2813 = _707[1:1];
    assign _2812 = _707[0:0];
    assign _538 = host_lane1_data_pin;
    always @* begin
        case (_538)
        0:
            _2820 = _2812;
        1:
            _2820 = _2813;
        2:
            _2820 = _2814;
        3:
            _2820 = _2815;
        4:
            _2820 = _2816;
        5:
            _2820 = _2817;
        6:
            _2820 = _2818;
        default:
            _2820 = _2819;
        endcase
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2823 <= _1962;
        else
            _2823 <= _2820;
    end
    assign _2827 = _2823 ^ _2826;
    assign _2828 = _548 & _2827;
    assign _2830 = _2828 & _2829;
    assign _2833 = _2830 & _2832;
    assign _2834 = _2833 & _2348;
    assign _2838 = _2834 & g_slip;
    assign _2839 = ~ _2838;
    assign _2971 = _2839 & _2970;
    assign _540 = host_lane1_samp_lane;
    assign _2810 = _548 & _540;
    assign _2811 = _544 | _2810;
    assign _3002 = _2811 ? _3001 : _2971;
    assign _542 = host_lane1_code;
    assign _4071 = _542 == _2199;
    assign _4072 = ~ _4071;
    assign _544 = host_lane1_clk_pin_en;
    assign _4068 = ~ _544;
    assign _546 = host_lane1_readback;
    assign _548 = host_lane1_dir;
    assign _4065 = ~ _548;
    assign _4066 = _2348 & _4065;
    assign _4067 = _4066 & _546;
    assign _4069 = _4067 & _4068;
    assign _4073 = _4069 & _4072;
    assign _4074 = _4073 & _3002;
    assign _4079 = _4074 & _4078;
    assign _8419 = _4079 ? _3889 : _8417;
    assign _8473 = _3003 ? _8472 : _8419;
    assign _3066 = f_lane_cmd == _3576;
    assign _3061 = _624[3:3];
    assign _3062 = _3061 ^ f_slot;
    assign _3063 = _676 & _3062;
    assign _3064 = ~ _3063;
    assign _3067 = _3064 & _3066;
    assign _8475 = _3067 ? _3889 : _8473;
    assign _8312 = f_lane_cmd == _3586;
    assign _8307 = _624[3:3];
    assign _8308 = _8307 ^ f_slot;
    assign _8309 = _676 & _8308;
    assign _8310 = ~ _8309;
    assign _8313 = _8310 & _8312;
    assign _8482 = _8313 ? _8481 : _8475;
    assign _3053 = f_lane_cmd == _3822;
    assign _3048 = _624[3:3];
    assign _3049 = _3048 ^ f_slot;
    assign _3050 = _676 & _3049;
    assign _3051 = ~ _3050;
    assign _3054 = _3051 & _3053;
    assign _8489 = _3054 ? _8488 : _8482;
    assign _4057 = _624[3:3];
    assign _4058 = _4057 ^ f_slot;
    assign _4059 = _676 & _4058;
    assign _4060 = ~ _4059;
    assign _4061 = ~ _4060;
    assign _4062 = _612 | _4061;
    assign _4063 = _3984 & _4062;
    assign _4054 = f_lane_cmd == _3824;
    assign _4049 = _624[3:3];
    assign _4050 = _4049 ^ f_slot;
    assign _4051 = _676 & _4050;
    assign _4052 = ~ _4051;
    assign _4055 = _4052 & _4054;
    assign _4056 = _4055 | _3979;
    assign _4064 = _4056 | _4063;
    assign _8491 = _4064 ? _3889 : _8489;
    assign _549 = _8491;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_mode <= _3889;
        else
            g_mode <= _549;
    end
    assign _2348 = g_mode == _2199;
    assign _2809 = _2348 & _548;
    assign _3003 = _2809 & _3002;
    assign _3013 = _3003 & _3012;
    assign _3018 = _3013 & _3017;
    assign _3032 = _3018 & g_data_left;
    assign _3041 = _3032 & _3040;
    assign g_rx_push = _3041 & _3046;
    assign _3057 = g_rx_push & _3056;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_push_r <= _1962;
        else
            g_push_r <= _3057;
    end
    assign _3114 = g_push_r | _3113;
    assign _4173 = _3114 & _4172;
    assign _4185 = _4173 & _4184;
    assign _7751 = ~ _4170;
    assign _7752 = _7751 & _4185;
    assign _8493 = _7752 ? _3844 : _4170;
    assign _8496 = _4189 ? _8495 : _8493;
    assign _550 = _8496;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4170 <= _1962;
        else
            _4170 <= _550;
    end
    assign _4188 = _4170 | _4185;
    assign _4187 = ~ _4138;
    assign _4189 = _4187 & _4188;
    assign _4133 = _624[2:2];
    assign _4132 = _624[0:0];
    assign _4134 = _4132 ^ _4133;
    assign _4135 = _676 & _4134;
    assign _4136 = ~ _4135;
    assign _4128 = _624[2:2];
    assign _4127 = _624[1:1];
    assign _4129 = _4127 ^ _4128;
    assign _4130 = _676 & _4129;
    assign _4131 = ~ _4130;
    assign _4137 = _552 ? _4136 : _4131;
    assign _4124 = _618 & _616;
    assign _4125 = ~ _4124;
    assign _2789 = ~ g_rx_push_0;
    assign _2783 = g_bitpos_0 + _3833;
    assign _2778 = ~ _2691;
    assign g_tx_bit_0 = _2768 & _2776;
    assign _2779 = g_tx_bit_0 & _2778;
    assign _2780 = _2779 & g_data_left_0;
    assign _2781 = _2721 | _2780;
    assign _2784 = _2781 ? _2783 : g_bitpos_0;
    assign _2786 = _2784 == _3835;
    assign _2787 = ~ _2786;
    assign _2749 = ~ _572;
    assign _2748 = _2747 & _616;
    assign _2750 = _2748 & _2749;
    assign _2788 = _2750 & _2787;
    assign _2790 = _2788 & _2789;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2793 <= _1962;
        else
            _2793 <= _2790;
    end
    assign _2735 = _2734 & _572;
    assign _2736 = ~ _2735;
    assign _2726 = g_bitpos_0 == _3586;
    assign g_rx_push_0 = _2721 & _2726;
    assign _2737 = g_rx_push_0 & _2736;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_push_r_0 <= _1962;
        else
            g_push_r_0 <= _2737;
    end
    assign _2794 = g_push_r_0 | _2793;
    assign _4126 = _2794 & _4125;
    assign _4138 = _4126 & _4137;
    assign _7134 = _4138 | _4189;
    assign _552 = host_rx_to_tx;
    assign _7135 = _552 & _7134;
    assign _553 = _7135;
    assign _6505 = _553 | _6504;
    assign _6507 = _6505 & _6506;
    assign _8497 = _6507 ^ _7924;
    assign _8503 = _8497 ? _8502 : _554;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8506 <= _4903;
        else
            _8506 <= _8503;
    end
    assign _554 = _8506;
    assign f_tx_empty = _554 == _4903;
    assign _3719 = f_tx_empty | _3718;
    assign _3711 = ~ _616;
    assign _3712 = _618 & _3711;
    assign _3721 = _3712 ? _3720 : _3719;
    assign _4696 = ~ _3721;
    assign _8514 = g_bitpos_0 + _3833;
    assign _2717 = g_cnt_0[5:0];
    assign _2718 = _2717 < _562;
    assign _2719 = ~ _2718;
    assign _2713 = g_cnt_0[15:6];
    assign _2715 = _2713 == _3034;
    assign _2716 = ~ _2715;
    assign _2720 = _2716 | _2719;
    assign _2721 = _2712 & _2720;
    assign _8515 = _2721 ? _8514 : _8512;
    assign _8516 = _2712 ? _8515 : _8512;
    assign _8517 = _2692 ? _8516 : _8512;
    assign _8518 = _4041 ? _8512 : _8517;
    assign _8508 = g_bitpos_0 + _3833;
    assign _8509 = g_data_left_0 ? _8508 : g_bitpos_0;
    assign _8510 = _2691 ? g_bitpos_0 : _8509;
    assign _8511 = _2776 ? _8510 : g_bitpos_0;
    assign _8512 = _2768 ? _8511 : g_bitpos_0;
    assign _8519 = _2683 ? _8518 : _8512;
    assign _8521 = _2734 ? _3835 : _8519;
    assign _555 = _8521;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_bitpos_0 <= _3835;
        else
            g_bitpos_0 <= _555;
    end
    assign _3708 = g_bitpos_0 == _3835;
    assign _8537 = _8536 ? _8534 : g_lim_0;
    assign _8538 = g_len_cap_0 ? _8537 : g_lim_0;
    assign _556 = _8538;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_lim_0 <= _2207;
        else
            g_lim_0 <= _556;
    end
    assign _2709 = { _2207,
                     g_lim_0 };
    assign _558 = host_lane0_frame_bits;
    assign _8529 = g_sr_0[3:0];
    assign _560 = host_lane0_len_max;
    assign _8530 = _560 < _8529;
    assign _8531 = _8530 ? _560 : _8529;
    assign _8533 = { _1962,
                     _8531,
                     _3835 };
    assign _562 = host_lane0_skip;
    assign _8527 = { _3889,
                     _562 };
    assign _8534 = _8527 + _8533;
    assign _8535 = { _2207,
                     _8534 };
    assign _8536 = _8535 < _558;
    assign _8559 = _8536 ? _3844 : g_len_known_0;
    assign _564 = host_lane0_len_pos;
    assign _8545 = g_cnt_0[5:0];
    assign _8546 = _8545 == _564;
    assign _8541 = g_cnt_0[15:6];
    assign _8543 = _8541 == _3034;
    assign _8539 = ~ _592;
    assign _566 = host_lane0_len_en;
    assign _8540 = _566 & _8539;
    assign _8544 = _8540 & _8543;
    assign _8547 = _8544 & _8546;
    assign _8549 = _8547 ? _3844 : g_len_cap_0;
    assign _8550 = _2712 ? _8549 : g_len_cap_0;
    assign _8551 = _2692 ? _8550 : g_len_cap_0;
    assign _8552 = _4041 ? g_len_cap_0 : _8551;
    assign _8553 = _2683 ? _8552 : g_len_cap_0;
    assign _8555 = g_len_cap_0 ? _1962 : _8553;
    assign _8557 = _2734 ? _1962 : _8555;
    assign _567 = _8557;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_len_cap_0 <= _1962;
        else
            g_len_cap_0 <= _567;
    end
    assign _8560 = g_len_cap_0 ? _8559 : g_len_known_0;
    assign _8562 = _2734 ? _1962 : _8560;
    assign _568 = _8562;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_len_known_0 <= _1962;
        else
            g_len_known_0 <= _568;
    end
    assign _2710 = g_len_known_0 ? _2709 : _558;
    assign _8692 = g_cnt_0 + _9040;
    assign _2697 = ~ g_hunt_0;
    assign _2693 = _2683 & _2692;
    assign _2698 = _2693 & _2697;
    assign _2712 = _2698 & g_data_left_0;
    assign _8693 = _2712 ? _8692 : _8690;
    assign _8694 = _2692 ? _8693 : _8690;
    assign _8695 = _4041 ? _8690 : _8694;
    assign _8686 = g_cnt_0 + _9040;
    assign _8687 = g_data_left_0 ? _8686 : g_cnt_0;
    assign _8688 = _2691 ? g_cnt_0 : _8687;
    assign _570 = host_lane0_crc_width;
    assign _8677 = g_left_0 - _6895;
    assign _6952 = ~ g_data_left_0;
    assign _572 = host_lane0_align;
    assign _8661 = _616 & _572;
    assign _574 = host_lane0_sync_mask;
    assign _576 = host_lane0_sync;
    assign _8564 = _603 == _2198;
    assign _8565 = _8564 ? _2497 : g_prev_0;
    assign _8566 = _2683 ? _8565 : g_prev_0;
    assign _8568 = _2734 ? _3844 : _8566;
    assign _577 = _8568;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _577;
    end
    assign _4031 = _2497 == g_prev_0;
    assign _8570 = _8569 ? _2497 : _4027;
    assign _8571 = _2683 ? _4027 : _8570;
    assign _578 = _8571;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4027 <= _1962;
        else
            _4027 <= _578;
    end
    assign _4023 = ~ _2598;
    assign _2597 = ~ g_slip_0;
    assign _2592 = _2589[17:0];
    assign _2586 = _2523 + _2525;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2589 <= _2911;
        else
            _2589 <= _2586;
    end
    assign _2590 = _2589[18:18];
    assign _2591 = ~ _2590;
    assign _2593 = { _2591,
                     _2592 };
    assign _2584 = _2576[17:0];
    assign _2582 = _2576[18:18];
    assign _2583 = ~ _2582;
    assign _2585 = { _2583,
                     _2584 };
    assign _2594 = _2585 < _2593;
    assign _2579 = _2576[17:0];
    assign _2574 = ~ _2554;
    assign _2573 = ~ _2572;
    assign _2575 = _2573 & _2574;
    assign _2569 = { gnd,
                     g_ph_0 };
    assign _2562 = g_ph_0 == _2121;
    assign _2563 = { _2562,
                     _2562 };
    assign _2564 = { _2563,
                     _2563 };
    assign _2565 = { _2564,
                     _2564 };
    assign _2566 = { _2565,
                     _2565 };
    assign _2567 = { _2566,
                     _2562 };
    assign _2560 = { gnd,
                     _2559 };
    assign _2568 = _2560 | _2567;
    assign _2553 = ~ _2552;
    assign _8640 = ~ g_hoff_0;
    assign _8637 = _2295 & _2504;
    assign _8638 = _8637 & _2506;
    assign _8639 = _8638 ? _2552 : g_hoff_0;
    assign _2620 = _2604 < g_ph_0;
    assign _2621 = ~ _2620;
    assign _2559 = g_ph_0 - _9040;
    assign _8622 = g_ph_0 + _9040;
    assign _8623 = _2624 ? _8622 : g_ph_0;
    assign _8624 = _2618 ? _2559 : _8623;
    assign _8626 = _2516 ? _2121 : _8624;
    assign _8627 = _2512 ? _2604 : _8626;
    assign _8629 = _8627 + _9040;
    assign _8605 = _8601 == _2066;
    assign _8597 = { gnd,
                     _588 };
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8600 <= _2066;
        else
            _8600 <= _8597;
    end
    assign _8591 = { gnd,
                     _588 };
    assign _8593 = _8591 - _8236;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8596 <= _2066;
        else
            _8596 <= _8593;
    end
    assign _580 = host_lane0_div_frac;
    assign _8609 = { gnd,
                     _580 };
    assign _8611 = _8610[7:0];
    assign _8612 = _8607 ? _8611 : _8580;
    assign _8613 = _8577 ? _8612 : _8580;
    assign _8615 = _2734 ? _2207 : _8613;
    assign _581 = _8615;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8580 <= _2207;
        else
            _8580 <= _581;
    end
    assign _8608 = { gnd,
                     _8580 };
    assign _8610 = _8608 + _8609;
    assign _8616 = _8610[8:8];
    assign _8617 = _8607 ? _8616 : g_extra_0;
    assign _8618 = _8577 ? _8617 : g_extra_0;
    assign _8620 = _2734 ? _1962 : _8618;
    assign _582 = _8620;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_extra_0 <= _1962;
        else
            g_extra_0 <= _582;
    end
    assign _8601 = g_extra_0 ? _8600 : _8596;
    assign _8587 = { gnd,
                     g_ph_0 };
    assign _8602 = _8587 == _8601;
    assign _2623 = _2598 & _2622;
    assign _2624 = _2623 & g_hoff_0;
    assign _8585 = ~ _2624;
    assign _2617 = ~ g_hoff_0;
    assign _2616 = _2598 & _2615;
    assign _2618 = _2616 & _2617;
    assign _8584 = ~ _2618;
    assign _8586 = _8584 & _8585;
    assign _8603 = _8586 & _8602;
    assign _2514 = ~ _2506;
    assign _2515 = _2295 | _2514;
    assign _2516 = _2504 & _2515;
    assign _8606 = _2516 ? _8605 : _8603;
    assign _8582 = ~ _2512;
    assign _8581 = ~ _2485;
    assign _8583 = _8581 & _8582;
    assign _8607 = _8583 & _8606;
    assign _8631 = _8607 ? _2121 : _8629;
    assign _8576 = ~ _2485;
    assign _8573 = _2295 & _2504;
    assign _8572 = _2297 | _1227;
    assign _8574 = _8572 | _8573;
    assign _8575 = _8574 | _2754;
    assign _8577 = _8575 & _8576;
    assign _8632 = _8577 ? _8631 : g_ph_0;
    assign _8634 = _2734 ? _2121 : _8632;
    assign _583 = _8634;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_ph_0 <= _2121;
        else
            g_ph_0 <= _583;
    end
    assign _2619 = g_ph_0 < _2604;
    assign _2547 = _2539[7:7];
    assign _2546 = _2539[6:6];
    assign _2545 = _2539[5:5];
    assign _2544 = _2539[4:4];
    assign _2543 = _2539[3:3];
    assign _2542 = _2539[2:2];
    assign _2541 = _2539[1:1];
    assign _585 = pins_hn;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2539 <= _2207;
        else
            _2539 <= _585;
    end
    assign _2540 = _2539[0:0];
    always @* begin
        case (_605)
        0:
            _2548 = _2540;
        1:
            _2548 = _2541;
        2:
            _2548 = _2542;
        3:
            _2548 = _2543;
        4:
            _2548 = _2544;
        5:
            _2548 = _2545;
        6:
            _2548 = _2546;
        default:
            _2548 = _2547;
        endcase
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2551 <= _1962;
        else
            _2551 <= _2548;
    end
    assign _2552 = _2551 == _2497;
    assign _2571 = ~ g_hoff_0;
    assign _2572 = _2571 & _2552;
    assign _2622 = _2572 ? _2621 : _2619;
    assign _2613 = _2576[17:0];
    assign _2611 = _2576[18:18];
    assign _2612 = ~ _2611;
    assign _2614 = { _2612,
                     _2613 };
    assign _2609 = _2606[17:0];
    assign _2600 = _588[15:1];
    assign _2601 = { _1962,
                     _2600 };
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2604 <= _2121;
        else
            _2604 <= _2601;
    end
    assign _2606 = { gnd,
                     _2604,
                     _2198 };
    assign _2607 = _2606[18:18];
    assign _2608 = ~ _2607;
    assign _2610 = { _2608,
                     _2609 };
    assign _2615 = _2610 < _2614;
    assign _8635 = _2615 | _2622;
    assign _8636 = _2598 & _8635;
    assign _8641 = _8636 ? _8640 : _8639;
    assign _8642 = _2512 ? _2552 : _8641;
    assign _8644 = _2734 ? _1962 : _8642;
    assign _586 = _8644;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_hoff_0 <= _1962;
        else
            g_hoff_0 <= _586;
    end
    assign _2554 = g_hoff_0 & _2553;
    assign _2570 = _2554 ? _2569 : _2568;
    assign _2576 = { _2570,
                     _2575,
                     vdd };
    assign _2577 = _2576[18:18];
    assign _2578 = ~ _2577;
    assign _2580 = { _2578,
                     _2579 };
    assign _2532 = _2529[17:0];
    assign _2525 = { _3835,
                     _588 };
    assign _588 = host_lane0_div_int;
    assign _2521 = _588[15:1];
    assign _2523 = { _3889,
                     _2521,
                     _3889 };
    assign _2526 = _2523 - _2525;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2529 <= _2911;
        else
            _2529 <= _2526;
    end
    assign _2530 = _2529[18:18];
    assign _2531 = ~ _2530;
    assign _2533 = { _2531,
                     _2532 };
    assign _2581 = _2533 < _2580;
    assign _2595 = _2581 & _2594;
    assign _1227 = g_mode_0 == _3608;
    assign _2518 = _2297 | _1227;
    assign _2517 = _2504 & _2506;
    assign _2519 = _2517 & _2518;
    assign _2596 = _2519 & _2595;
    assign _2598 = _2596 & _2597;
    assign _8569 = _2598 | _2512;
    assign _8646 = _8569 ? _3844 : _4021;
    assign _8648 = _2683 ? _1962 : _8646;
    assign _8650 = _2734 ? _1962 : _8648;
    assign _589 = _8650;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _4021 <= _1962;
        else
            _4021 <= _589;
    end
    assign _4017 = ~ _2485;
    assign _4018 = _2506 & _4017;
    assign _4022 = _4018 & _4021;
    assign _4024 = _4022 & _4023;
    assign _4028 = _4024 ? _4027 : _2497;
    assign _4016 = _603 == _2198;
    assign _4032 = _4016 ? _4031 : _4028;
    assign _8651 = _2692 ? _6931 : g_sr_0;
    assign _8652 = _4041 ? g_sr_0 : _8651;
    assign _8653 = _2683 ? _8652 : g_sr_0;
    assign _8655 = _2734 ? _2121 : _8653;
    assign _590 = _8655;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_sr_0 <= _2121;
        else
            g_sr_0 <= _590;
    end
    assign _6930 = g_sr_0[14:0];
    assign _6931 = { _6930,
                     _4032 };
    assign _6932 = _6931 ^ _576;
    assign _6933 = _6932 & _574;
    assign _6935 = _6933 == _2121;
    assign _592 = host_lane0_crc_resid;
    assign _6925 = ~ _592;
    assign _6926 = _6925 | g_hunt_0;
    assign _6936 = _6926 & _6935;
    assign _8657 = _6936 ? _1962 : g_hunt_0;
    assign _8658 = _2692 ? _8657 : g_hunt_0;
    assign _8659 = _4041 ? g_hunt_0 : _8658;
    assign _8660 = _2683 ? _8659 : g_hunt_0;
    assign _8662 = _2734 ? _8661 : _8660;
    assign _593 = _8662;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_hunt_0 <= _1962;
        else
            g_hunt_0 <= _593;
    end
    assign _6950 = ~ g_hunt_0;
    assign _6949 = _2683 & _2692;
    assign _6951 = _6949 & _6950;
    assign _6953 = _6951 & _6952;
    assign _6954 = _6953 & _2775;
    assign _8678 = _6954 ? _8677 : _8675;
    assign _2692 = ~ _2691;
    assign _8679 = _2692 ? _8678 : _8675;
    assign _8680 = _4041 ? _8675 : _8679;
    assign _8671 = g_left_0 - _6895;
    assign _8672 = g_data_left_0 ? g_left_0 : _8671;
    assign _8673 = _2691 ? g_left_0 : _8672;
    assign _8674 = _2776 ? _8673 : g_left_0;
    assign _8675 = _2768 ? _8674 : g_left_0;
    assign _8681 = _2683 ? _8680 : _8675;
    assign _8682 = _8669 ? _570 : _8681;
    assign _8684 = _2734 ? _753 : _8682;
    assign _594 = _8684;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_left_0 <= _753;
        else
            g_left_0 <= _594;
    end
    assign _2774 = g_left_0 == _753;
    assign _2775 = ~ _2774;
    assign _2769 = _2691 | g_data_left_0;
    assign _2776 = _2769 | _2775;
    assign _8689 = _2776 ? _8688 : g_cnt_0;
    assign _8690 = _2768 ? _8689 : g_cnt_0;
    assign _8696 = _2683 ? _8695 : _8690;
    assign _8698 = _2734 ? _2121 : _8696;
    assign _595 = _8698;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_cnt_0 <= _2121;
        else
            g_cnt_0 <= _595;
    end
    assign g_data_left_0 = g_cnt_0 < _2710;
    assign _3705 = ~ _2691;
    assign _3706 = _3705 & g_data_left_0;
    assign _3709 = _3706 & _3708;
    assign _4695 = _2768 & _3709;
    assign _4697 = _4695 & _4696;
    assign _8699 = ~ _616;
    assign _8700 = _618 & _8699;
    assign _8701 = _8700 & _4697;
    assign _8705 = _8701 ? _1962 : _8703;
    assign _8707 = _7738 ? _1962 : _8705;
    assign _8709 = _7731 ? _1962 : _8707;
    assign _596 = _8709;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2302 <= _1962;
        else
            _2302 <= _596;
    end
    assign _8711 = _2302 | _8710;
    assign _597 = _8711;
    assign _2751 = ~ _616;
    assign _2752 = _618 & _2751;
    assign _2753 = _2295 & _2752;
    assign _2754 = _2753 & _597;
    assign _2755 = _2297 | _2754;
    assign _2757 = _2755 & _2756;
    assign _2768 = _2757 & _2767;
    assign _8729 = _2768 ? _8728 : g_run_0;
    assign _8747 = _2683 ? _8746 : _8729;
    assign _8749 = _2734 ? _3835 : _8747;
    assign _598 = _8749;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_run_0 <= _3835;
        else
            g_run_0 <= _598;
    end
    assign _2690 = g_run_0 == _356;
    assign _600 = host_lane0_stuff;
    assign _2685 = _600 == _3889;
    assign _2686 = ~ _2685;
    assign _2691 = _2686 & _2690;
    assign _4041 = _2691 & _4040;
    assign _8762 = _4041 ? _8751 : _8761;
    assign _8751 = _2512 ? _1962 : g_slip_0;
    assign _8763 = _2683 ? _8762 : _8751;
    assign _8765 = _2734 ? _1962 : _8763;
    assign _601 = _8765;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_slip_0 <= _1962;
        else
            g_slip_0 <= _601;
    end
    assign _603 = host_lane0_code;
    assign _2506 = _603 == _2199;
    assign _2503 = ~ _2485;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2500 <= _1962;
        else
            _2500 <= _2497;
    end
    assign _2493 = _707[7:7];
    assign _2492 = _707[6:6];
    assign _2491 = _707[5:5];
    assign _2490 = _707[4:4];
    assign _2489 = _707[3:3];
    assign _2488 = _707[2:2];
    assign _2487 = _707[1:1];
    assign _2486 = _707[0:0];
    assign _605 = host_lane0_data_pin;
    always @* begin
        case (_605)
        0:
            _2494 = _2486;
        1:
            _2494 = _2487;
        2:
            _2494 = _2488;
        3:
            _2494 = _2489;
        4:
            _2494 = _2490;
        5:
            _2494 = _2491;
        6:
            _2494 = _2492;
        default:
            _2494 = _2493;
        endcase
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2497 <= _1962;
        else
            _2497 <= _2494;
    end
    assign _2501 = _2497 ^ _2500;
    assign _2502 = _616 & _2501;
    assign _2504 = _2502 & _2503;
    assign _2507 = _2504 & _2506;
    assign _2508 = _2507 & _2297;
    assign _2512 = _2508 & g_slip_0;
    assign _2513 = ~ _2512;
    assign _2648 = _2513 & _2647;
    assign _607 = host_lane0_samp_lane;
    assign _2484 = _616 & _607;
    assign _609 = host_lane0_clk_pin_en;
    assign _2485 = _609 | _2484;
    assign _2682 = _2485 ? _2681 : _2648;
    assign _2297 = g_mode_0 == _2199;
    assign _2483 = _2297 & _616;
    assign _2683 = _2483 & _2682;
    assign _8829 = _2683 ? _8828 : _8775;
    assign _2746 = f_lane_cmd == _3830;
    assign _2741 = _624[2:2];
    assign _2742 = _2741 ^ f_slot;
    assign _2743 = _676 & _2742;
    assign _2744 = ~ _2743;
    assign _2747 = _2744 & _2746;
    assign _8831 = _2747 ? _3889 : _8829;
    assign _8668 = f_lane_cmd == _3828;
    assign _8663 = _624[2:2];
    assign _8664 = _8663 ^ f_slot;
    assign _8665 = _676 & _8664;
    assign _8666 = ~ _8665;
    assign _8669 = _8666 & _8668;
    assign _8838 = _8669 ? _8837 : _8831;
    assign _2733 = f_lane_cmd == _3833;
    assign _2728 = _624[2:2];
    assign _2729 = _2728 ^ f_slot;
    assign _2730 = _676 & _2729;
    assign _2731 = ~ _2730;
    assign _2734 = _2731 & _2733;
    assign _8845 = _2734 ? _8844 : _8838;
    assign _3985 = _624[2:2];
    assign _3986 = _3985 ^ f_slot;
    assign _3987 = _676 & _3986;
    assign _3988 = ~ _3987;
    assign _3989 = ~ _3988;
    assign _3990 = _612 | _3989;
    assign _3991 = _3984 & _3990;
    assign _3973 = f_lane_cmd == _3824;
    assign _3968 = _624[2:2];
    assign _3969 = _3968 ^ f_slot;
    assign _3970 = _676 & _3969;
    assign _3971 = ~ _3970;
    assign _3974 = _3971 & _3973;
    assign _3980 = _3974 | _3979;
    assign _3992 = _3980 | _3991;
    assign _8847 = _3992 ? _3889 : _8845;
    assign _610 = _8847;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            g_mode_0 <= _3889;
        else
            g_mode_0 <= _610;
    end
    assign _2295 = g_mode_0 == _2198;
    assign _2298 = _2295 | _2297;
    assign _7737 = f_lane_cmd == _3833;
    assign _7732 = _624[2:2];
    assign _7733 = _7732 ^ f_slot;
    assign _7734 = _676 & _7733;
    assign _7735 = ~ _7734;
    assign _7738 = _7735 & _7737;
    assign _8853 = _7738 ? _3844 : _2292;
    assign _7723 = _624[2:2];
    assign _7724 = _7723 ^ f_slot;
    assign _7725 = _676 & _7724;
    assign _7726 = ~ _7725;
    assign _7727 = ~ _7726;
    assign _612 = host_halt_both;
    assign _7728 = _612 | _7727;
    assign _7729 = _3984 & _7728;
    assign _7720 = f_lane_cmd == _3824;
    assign _7715 = _624[2:2];
    assign _7716 = _7715 ^ f_slot;
    assign _7717 = _676 & _7716;
    assign _7718 = ~ _7717;
    assign _7721 = _7718 & _7720;
    assign _7722 = _7721 | _3979;
    assign _7730 = _7722 | _7729;
    assign _3420 = _1407[81:79];
    assign _3419 = _1395[81:79];
    assign _3418 = _1386[81:79];
    assign _3417 = _751[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3417;
        1:
            f_w_tx_pin = _3418;
        2:
            f_w_tx_pin = _3419;
        default:
            f_w_tx_pin = _3420;
        endcase
    end
    assign _8848 = ~ _3414;
    assign _8849 = _2153 & _8848;
    assign _8851 = _8849 ? f_w_tx_pin : _3835;
    assign f_lane_cmd = _8851;
    assign _7713 = f_lane_cmd == _3830;
    assign _7708 = _624[2:2];
    assign _7709 = _7708 ^ f_slot;
    assign _7710 = _676 & _7709;
    assign _7711 = ~ _7710;
    assign _7714 = _7711 & _7713;
    assign _7731 = _7714 | _7730;
    assign _8855 = _7731 ? _1962 : _8853;
    assign _614 = _8855;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _2292 <= _1962;
        else
            _2292 <= _614;
    end
    assign _616 = host_lane0_dir;
    assign _2288 = ~ _616;
    assign _618 = host_pkt0_en;
    assign _2289 = _618 & _2288;
    assign _2293 = _2289 & _2292;
    assign _2299 = _2293 & _2298;
    assign _2304 = _2299 & _2303;
    assign _2309 = _2304 & _2308;
    assign f_pkt_tx_req0 = _2309 & _2327;
    assign _3154 = f_pkt_tx_req0 | _2333;
    assign _3155 = ~ _3154;
    assign _2267 = ~ f_sweeping;
    assign _620 = host_rec_we;
    assign _2266 = _620 & _697;
    assign f_store_we = _2266 & _2267;
    assign _2279 = _1441 == x_v2;
    assign _2280 = ~ _2279;
    assign _2276 = _1654 == x_v2;
    assign _2277 = ~ _2276;
    assign _2278 = f_fire1 & _2277;
    assign f_late_leaves = f_fire0 ? _2280 : _2278;
    assign _2282 = ~ f_late_leaves;
    assign _2274 = f_beat == _3828;
    assign _2275 = f_late & _2274;
    assign _2283 = _2275 & _2282;
    assign _2270 = f_beat < _3830;
    assign _2271 = _2270 | _791;
    assign _2272 = f_in_fetch & _2271;
    assign f_fetch_rd = _2272 | _2283;
    assign _2285 = f_fetch_rd | f_sweeping;
    assign _2286 = _2285 | f_store_we;
    assign _2287 = ~ _2286;
    assign _3156 = _2287 & _3155;
    assign _3159 = _3156 & _3158;
    assign _3209 = _3159 & _3208;
    assign f_tb_rd = _3209 & f_tb_rv;
    assign _3139 = f_w_rx_op == _3608;
    assign _3131 = f_w_rx_pin[2:2];
    assign _3132 = _622 & _3131;
    assign _3140 = _3132 & _3139;
    assign f_tb_store = _3140 & _2153;
    assign _3490 = _3468 == _2199;
    assign _3467 = _1407[86:85];
    assign _3466 = _1395[86:85];
    assign _3465 = _1386[86:85];
    assign _3464 = _751[86:85];
    always @* begin
        case (f_winner)
        0:
            _3468 = _3464;
        1:
            _3468 = _3465;
        2:
            _3468 = _3466;
        default:
            _3468 = _3467;
        endcase
    end
    assign _3488 = _3468 == _2198;
    assign _3491 = _3488 | _3490;
    assign _3483 = f_w_rx_pin[1:0];
    assign _3485 = _3483 == _3608;
    assign _3486 = _3482 & _3485;
    assign f_tb_load = _3486 & _3491;
    assign _3600 = f_w_rx_pin[1:0];
    assign _3602 = _3600 == _2199;
    assign f_tb_addr = _3482 & _3602;
    assign _3596 = f_w_rx_pin[1:0];
    assign _3598 = _3596 == _2198;
    assign _3413 = _1407[78:78];
    assign _3412 = _1395[78:78];
    assign _3411 = _1386[78:78];
    assign _3410 = _751[78:78];
    always @* begin
        case (f_winner)
        0:
            _3414 = _3410;
        1:
            _3414 = _3411;
        2:
            _3414 = _3412;
        default:
            _3414 = _3413;
        endcase
    end
    assign _3481 = ~ _3414;
    assign _3479 = f_w_rx_op == _3889;
    assign _3477 = _622 & _2153;
    assign _3480 = _3477 & _3479;
    assign _3482 = _3480 & _3481;
    assign f_tb_home = _3482 & _3598;
    assign _3604 = f_tb_home | f_tb_addr;
    assign _3605 = _3604 | f_tb_load;
    assign _3606 = _3605 | f_tb_store;
    assign _7548 = _3606 & _3145;
    assign _8857 = _7548 ? _1962 : f_tb_rd;
    assign _622 = host_tbl_en;
    assign _3675 = f_cmp_op[6:4];
    assign _3677 = _3675 == _3576;
    assign _3672 = _3670 == _3830;
    assign _3673 = ~ _3672;
    assign _3674 = f_cmp_run & _3673;
    assign _3678 = _3674 & _3677;
    assign _3679 = _3678 & _622;
    assign f_cmp_ptr = _3679 & _3145;
    assign _8859 = f_cmp_ptr ? _1962 : _8857;
    assign _7798 = f_stop_me | _657;
    assign _7799 = _3145 & _7798;
    assign _8861 = _7799 ? _1962 : _8859;
    assign _624 = host_owners;
    assign _3142 = _624[4:4];
    assign _3143 = _3142 ^ f_slot;
    assign _3144 = _676 & _3143;
    assign _3145 = ~ _3144;
    assign _3894 = f_start_ok & _3145;
    assign _8863 = _3894 ? _1962 : _8861;
    assign _625 = _8863;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_infl <= _1962;
        else
            f_tb_infl <= _625;
    end
    assign _8864 = f_tb_infl ? _3966 : f_tb_q;
    assign _626 = _8864;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_tb_q <= _2207;
        else
            f_tb_q <= _626;
    end
    assign _5782 = f_tb_q | _5781;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8892 <= _2207;
        else
            _8892 <= x_o12;
    end
    assign _8882 = _7062[3:0];
    assign _8881 = f_rx_sr[3:0];
    assign _8883 = { _8881,
                     _8882 };
    assign _8879 = _7062[1:0];
    assign _8878 = f_rx_sr[5:0];
    assign _8880 = { _8878,
                     _8879 };
    assign _8876 = _7062[0:0];
    assign _8875 = f_rx_sr[6:0];
    assign _8877 = { _8875,
                     _8876 };
    always @* begin
        case (_7056)
        0:
            _8884 = _8877;
        1:
            _8884 = _8880;
        2:
            _8884 = _8883;
        default:
            _8884 = _7062;
        endcase
    end
    assign _8872 = f_rx_sr[7:4];
    assign _8871 = _7062[3:0];
    assign _8873 = { _8871,
                     _8872 };
    assign _8869 = f_rx_sr[7:2];
    assign _8868 = _7062[1:0];
    assign _8870 = { _8868,
                     _8869 };
    assign _8866 = f_rx_sr[7:1];
    always @* begin
        case (_7056)
        0:
            _7061 = _4163;
        1:
            _7061 = _3431;
        2:
            _7061 = _3432;
        default:
            _7061 = _2205;
        endcase
    end
    assign _7044 = _7042[7:4];
    assign _7045 = { _1970,
                     _7044 };
    assign _7040 = _7038[7:2];
    assign _7041 = { _3889,
                     _7040 };
    assign _7036 = _7034[7:1];
    assign _7037 = { _1962,
                     _7036 };
    assign _628 = host_rx_inv;
    assign _7031 = { _628,
                     _628 };
    assign _7032 = { _7031,
                     _7031 };
    assign _7033 = { _7032,
                     _7032 };
    assign _7034 = f_pins_s ^ _7033;
    assign _7030 = _7027[0:0];
    assign _7038 = _7030 ? _7037 : _7034;
    assign _7029 = _7027[1:1];
    assign _7042 = _7029 ? _7041 : _7038;
    assign _7028 = _7027[2:2];
    assign _7046 = _7028 ? _7045 : _7042;
    assign _7062 = _7046 & _7061;
    assign _8865 = _7062[0:0];
    assign _8867 = { _8865,
                     _8866 };
    assign _7054 = _630[4:3];
    assign _630 = host_rx_group;
    assign _7051 = _630[2:0];
    assign _7027 = _7026[2:0];
    assign _7052 = _7027 == _7051;
    assign _7055 = _7052 ? _7054 : _3889;
    assign _7025 = _632[39:35];
    assign _7024 = _632[34:30];
    assign _7023 = _632[29:25];
    assign _7022 = _632[24:20];
    assign _7021 = _632[19:15];
    assign _7020 = _632[14:10];
    assign _7019 = _632[9:5];
    assign _632 = host_rx_map;
    assign _7018 = _632[4:0];
    assign _3129 = _1407[93:91];
    assign _3128 = _1395[93:91];
    assign _3127 = _1386[93:91];
    assign _3126 = _751[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3126;
        1:
            f_w_rx_pin = _3127;
        2:
            f_w_rx_pin = _3128;
        default:
            f_w_rx_pin = _3129;
        endcase
    end
    always @* begin
        case (f_w_rx_pin)
        0:
            _7026 = _7018;
        1:
            _7026 = _7019;
        2:
            _7026 = _7020;
        3:
            _7026 = _7021;
        4:
            _7026 = _7022;
        5:
            _7026 = _7023;
        6:
            _7026 = _7024;
        default:
            _7026 = _7025;
        endcase
    end
    assign _7047 = _7026[4:3];
    assign _7049 = _7047 == _3889;
    assign _7050 = ~ _7049;
    assign _7056 = _7050 ? _7047 : _7055;
    always @* begin
        case (_7056)
        0:
            _8874 = _8867;
        1:
            _8874 = _8870;
        2:
            _8874 = _8873;
        default:
            _8874 = _7062;
        endcase
    end
    assign _3136 = _1407[88:87];
    assign _3135 = _1395[88:87];
    assign _3134 = _1386[88:87];
    assign _3133 = _751[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3133;
        1:
            f_w_rx_op = _3134;
        2:
            f_w_rx_op = _3135;
        default:
            f_w_rx_op = _3136;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3889 : f_w_rx_op;
    always @* begin
        case (f_a_rx_op)
        0:
            _8885 = f_rx_sr;
        1:
            _8885 = _8874;
        2:
            _8885 = _8884;
        default:
            _8885 = f_rx_sr;
        endcase
    end
    assign _8886 = f_act_en ? _8885 : f_rx_sr;
    assign _633 = _8886;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o12 <= _2207;
        else
            x_o12 <= _633;
    end
    assign _8893 = _676 ? _8892 : x_o12;
    assign f_rx_sr = _8893;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8913 <= _2207;
        else
            _8913 <= f_cmp_o3;
    end
    assign _8899 = f_cmp_op[6:4];
    assign _8901 = _8899 == _3828;
    assign _8896 = _3670 == _3830;
    assign _8897 = ~ _8896;
    assign _8898 = f_cmp_run & _8897;
    assign _8902 = _8898 & _8901;
    assign _8903 = _8902 ? f_cmp_res : f_cmp_r3;
    assign _8904 = f_cmp_run ? _8903 : f_cmp_r3;
    assign _8894 = x_v0 == _3608;
    assign _8905 = _8894 ? _8904 : f_cmp_r3;
    assign _8907 = f_start_ok ? _2207 : _8905;
    assign _635 = _8907;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_cmp_o3 <= _2207;
        else
            f_cmp_o3 <= _635;
    end
    assign _8914 = _676 ? _8913 : f_cmp_o3;
    assign f_cmp_r3 = _8914;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8934 <= _2207;
        else
            _8934 <= f_cmp_o2;
    end
    assign _8920 = f_cmp_op[6:4];
    assign _8922 = _8920 == _3830;
    assign _8917 = _3670 == _3830;
    assign _8918 = ~ _8917;
    assign _8919 = f_cmp_run & _8918;
    assign _8923 = _8919 & _8922;
    assign _8924 = _8923 ? f_cmp_res : f_cmp_r2;
    assign _8925 = f_cmp_run ? _8924 : f_cmp_r2;
    assign _8915 = x_v0 == _3608;
    assign _8926 = _8915 ? _8925 : f_cmp_r2;
    assign _8928 = f_start_ok ? _2207 : _8926;
    assign _637 = _8928;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_cmp_o2 <= _2207;
        else
            f_cmp_o2 <= _637;
    end
    assign _8935 = _676 ? _8934 : f_cmp_o2;
    assign f_cmp_r2 = _8935;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8955 <= _2207;
        else
            _8955 <= f_cmp_o1;
    end
    assign _8941 = f_cmp_op[6:4];
    assign _8943 = _8941 == _3833;
    assign _8938 = _3670 == _3830;
    assign _8939 = ~ _8938;
    assign _8940 = f_cmp_run & _8939;
    assign _8944 = _8940 & _8943;
    assign _8945 = _8944 ? f_cmp_res : f_cmp_r1;
    assign _8946 = f_cmp_run ? _8945 : f_cmp_r1;
    assign _8936 = x_v0 == _3608;
    assign _8947 = _8936 ? _8946 : f_cmp_r1;
    assign _8949 = f_start_ok ? _2207 : _8947;
    assign _639 = _8949;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_cmp_o1 <= _2207;
        else
            f_cmp_o1 <= _639;
    end
    assign _8956 = _676 ? _8955 : f_cmp_o1;
    assign f_cmp_r1 = _8956;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8976 <= _2207;
        else
            _8976 <= f_cmp_o0;
    end
    assign _8962 = f_cmp_op[6:4];
    assign _8964 = _8962 == _3835;
    assign _8959 = _3670 == _3830;
    assign _8960 = ~ _8959;
    assign _8961 = f_cmp_run & _8960;
    assign _8965 = _8961 & _8964;
    assign _8966 = _8965 ? f_cmp_res : f_cmp_r0;
    assign _8967 = f_cmp_run ? _8966 : f_cmp_r0;
    assign _8957 = x_v0 == _3608;
    assign _8968 = _8957 ? _8967 : f_cmp_r0;
    assign _8970 = f_start_ok ? _2207 : _8968;
    assign _641 = _8970;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_cmp_o0 <= _2207;
        else
            f_cmp_o0 <= _641;
    end
    assign _8977 = _676 ? _8976 : f_cmp_o0;
    assign f_cmp_r0 = _8977;
    assign _5773 = f_cmp_op[9:7];
    always @* begin
        case (_5773)
        0:
            f_cmp_a = f_cmp_r0;
        1:
            f_cmp_a = f_cmp_r1;
        2:
            f_cmp_a = f_cmp_r2;
        3:
            f_cmp_a = f_cmp_r3;
        4:
            f_cmp_a = f_rx_sr;
        5:
            f_cmp_a = _5782;
        6:
            f_cmp_a = x_v16;
        default:
            f_cmp_a = _5788;
        endcase
    end
    assign gnd = 1'b0;
    assign _5790 = { gnd,
                     f_cmp_a };
    assign _5814 = _5790 + _5813;
    assign _5826 = _5814 + _5825;
    assign _5827 = _5826[7:0];
    assign _3670 = f_cmp_op[2:0];
    always @* begin
        case (_3670)
        0:
            f_cmp_res = _5827;
        1:
            f_cmp_res = _5827;
        2:
            f_cmp_res = _5827;
        3:
            f_cmp_res = _5827;
        4:
            f_cmp_res = _5828;
        5:
            f_cmp_res = _5829;
        6:
            f_cmp_res = f_cmp_b;
        default:
            f_cmp_res = _5832;
        endcase
    end
    assign _5835 = f_cmp_res == _2207;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _8988 <= _1962;
        else
            _8988 <= x_o53;
    end
    assign _8979 = f_cmp_run ? f_cmp_z1 : f_cmp_z;
    assign _8978 = x_v0 == _3608;
    assign _8980 = _8978 ? _8979 : f_cmp_z;
    assign _8982 = f_start_ok ? _1962 : _8980;
    assign _643 = _8982;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o53 <= _1962;
        else
            x_o53 <= _643;
    end
    assign _8989 = _676 ? _8988 : x_o53;
    assign f_cmp_z = _8989;
    assign _5772 = f_cmp_op[22:22];
    assign f_cmp_z1 = _5772 ? _5835 : f_cmp_z;
    assign _5770 = f_rec[239:224];
    assign _5771 = _5770[2:0];
    always @* begin
        case (_5771)
        0:
            _5853 = vdd;
        1:
            _5853 = f_cmp_z1;
        2:
            _5853 = _5837;
        3:
            _5853 = f_cmp_c1;
        4:
            _5853 = _5849;
        5:
            _5853 = f_cmp_n1;
        6:
            _5853 = _5852;
        default:
            _5853 = gnd;
        endcase
    end
    assign _8994 = _5853 ? _8993 : _8992;
    assign _8995 = ~ _8994;
    assign _8996 = _7796 ? _8995 : x_v2;
    assign _8997 = f_cmp_run ? _8996 : x_v2;
    assign _8991 = x_v0 == _3608;
    assign _8998 = _8991 ? _8997 : x_v2;
    assign _8990 = x_v0 == _2199;
    assign _9005 = _8990 ? _9004 : _8998;
    assign _9007 = f_start_ok ? _9006 : _9005;
    assign _645 = _9007;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o2 <= _753;
        else
            x_o2 <= _645;
    end
    assign _9011 = _676 ? _9010 : x_o2;
    assign x_v2 = _9011;
    assign _1407 = f_rec[511:412];
    assign _1408 = _1407[99:94];
    assign _2146 = ~ _1408;
    assign _1395 = f_rec[411:312];
    assign _1396 = _1395[99:94];
    assign _1867 = ~ _1396;
    assign _1654 = ~ _1387;
    assign _1441 = ~ _752;
    always @* begin
        case (f_winner)
        0:
            _6364 = _1441;
        1:
            _6364 = _1654;
        2:
            _6364 = _1867;
        default:
            _6364 = _2146;
        endcase
    end
    assign _6365 = _6364 == x_v2;
    assign _6366 = ~ _6365;
    assign _9019 = _6366 ? _2207 : _9017;
    assign _9017 = f_late ? f_changed_all : _2207;
    assign _9020 = _2153 ? _9019 : _9017;
    assign _9014 = x_v0 == _3608;
    assign _9015 = _9014 ? f_changed_all : f_changed;
    assign _9013 = x_v0 == _2199;
    assign _9021 = _9013 ? _9020 : _9015;
    assign _9012 = x_v0 == _2198;
    assign _9022 = _9012 ? f_changed_all : _9021;
    assign _9024 = f_start_ok ? _2207 : _9022;
    assign _647 = _9024;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o7 <= _2207;
        else
            x_o7 <= _647;
    end
    assign _9031 = _676 ? _9030 : x_o7;
    assign f_changed = _9031;
    assign _771 = f_changed | f_chg_now;
    assign f_changed_all = _771 | _775;
    assign _1457 = f_changed_all & f_chgmask1;
    assign _1459 = _1457 == _2207;
    assign _1460 = ~ _1459;
    assign f_chgmask1 = _1386[7:0];
    assign _1456 = f_chgmask1 == _2207;
    assign _1461 = _1456 | _1460;
    assign _1450 = _1386[46:39];
    assign _1448 = _1386[54:47];
    assign _650 = pins_in;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _707 <= _2207;
        else
            _707 <= _650;
    end
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_pins_s <= _2207;
        else
            f_pins_s <= _707;
    end
    assign _1449 = f_pins_s ^ _1448;
    assign _1451 = _1449 & _1450;
    assign _1453 = _1451 == _2207;
    assign _1386 = f_rec[255:156];
    assign _1387 = _1386[99:94];
    assign _1389 = _1387 == _753;
    assign f_valid1 = ~ _1389;
    assign _1454 = f_valid1 & _1453;
    assign _1462 = _1454 & _1461;
    assign _1584 = _1462 & _1583;
    assign _1594 = _1584 & _1593;
    assign _1639 = _1594 & _1638;
    assign _1640 = f_in_eval & _1639;
    assign _1644 = _1640 & _1643;
    assign _1645 = _1644 & _1431;
    assign f_fire1 = _1645 & _1659;
    assign _1878 = f_fire1 ? _2198 : _1876;
    assign f_winner = f_fire0 ? _3889 : _1878;
    always @* begin
        case (f_winner)
        0:
            _7210 = _7206;
        1:
            _7210 = _7207;
        2:
            _7210 = _7208;
        default:
            _7210 = _7209;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7211 : _7210;
    assign _9032 = f_a_rst[0:0];
    assign _3230 = f_beat == _3830;
    assign f_in_fetch = x_v0 == _2198;
    assign f_entry_now = f_in_fetch & _3230;
    assign f_act_en = f_entry_now | _2153;
    assign _9033 = f_act_en & _9032;
    assign _9049 = _9033 ? _9048 : _9046;
    assign _9051 = f_start_ok ? _2121 : _9049;
    assign _651 = _9051;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            ck0_reg <= _2121;
        else
            ck0_reg <= _651;
    end
    assign _9058 = _676 ? _9057 : ck0_reg;
    assign f_clk0 = _9058;
    always @* begin
        case (_4470)
        0:
            _4476 = f_clk0;
        1:
            _4476 = x_v9;
        2:
            _4476 = x_v8;
        default:
            _4476 = x_v8;
        endcase
    end
    assign _4475 = f_rec[40:25];
    assign _4477 = _4475 < _4476;
    assign _4470 = f_rec[24:23];
    assign _4472 = _4470 == _3608;
    assign _4473 = ~ _4472;
    assign _4468 = ~ _2153;
    assign _794 = f_beat < _3822;
    assign _791 = f_rec[55:55];
    assign _792 = f_in_eval & _791;
    assign f_late = _792 & _794;
    assign _4466 = ~ f_late;
    assign _4467 = f_in_eval & _4466;
    assign _4469 = _4467 & _4468;
    assign _4474 = _4469 & _4473;
    assign _4478 = _4474 & _4477;
    assign _4480 = _4478 & _4479;
    assign _4490 = _4480 | f_unexp_now;
    assign f_viol_now = _4490 | f_amb_now;
    assign _9074 = f_viol_now ? _9073 : _9070;
    assign _9077 = _2153 ? _9076 : _9074;
    assign _7795 = f_beat == _3576;
    assign _3668 = f_rec[223:200];
    assign _3667 = f_rec[199:176];
    assign _3666 = f_rec[175:152];
    assign _3665 = f_rec[151:128];
    assign _3664 = f_rec[127:104];
    assign _3663 = f_rec[103:80];
    assign _3662 = f_rec[79:56];
    always @* begin
        case (f_beat)
        0:
            f_cmp_op = _3662;
        1:
            f_cmp_op = _3663;
        2:
            f_cmp_op = _3664;
        3:
            f_cmp_op = _3665;
        4:
            f_cmp_op = _3666;
        5:
            f_cmp_op = _3667;
        default:
            f_cmp_op = _3668;
        endcase
    end
    assign _7793 = f_cmp_op[23:23];
    assign _7796 = _7793 | _7795;
    assign _9065 = _7796 ? _3835 : _9063;
    assign _9063 = f_beat + _3833;
    assign _3660 = ~ f_start_ok;
    assign f_cmp_run = f_in_compute & _3660;
    assign _9066 = f_cmp_run ? _9065 : _9063;
    assign _9061 = x_v0 == _3608;
    assign _9067 = _9061 ? _9066 : f_beat;
    assign _9060 = x_v0 == _2199;
    assign _9078 = _9060 ? _9077 : _9067;
    assign _9059 = x_v0 == _2198;
    assign _9086 = _9059 ? _9085 : _9078;
    assign _9088 = f_start_ok ? _3835 : _9086;
    assign _653 = _9088;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o1 <= _3835;
        else
            x_o1 <= _653;
    end
    assign _9095 = _676 ? _9094 : x_o1;
    assign f_beat = _9095;
    assign _9101 = f_beat == _3824;
    assign f_in_compute = x_v0 == _3608;
    assign _9099 = ~ f_in_compute;
    assign _9102 = _9099 & _9101;
    assign _9103 = _9102 ? _804 : x_v3;
    assign _9098 = x_v0 == _3608;
    assign _9104 = _9098 ? _9103 : x_v3;
    assign _9097 = x_v0 == _2199;
    assign _9107 = _9097 ? _9106 : _9104;
    assign _9096 = x_v0 == _2198;
    assign _9109 = _9096 ? _9108 : _9107;
    assign _655 = _9109;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o3 <= _9111;
        else
            x_o3 <= _655;
    end
    assign _9113 = _676 ? _9112 : x_o3;
    assign x_v3 = _9113;
    assign f_rec = { x_v3,
                     x_v4,
                     x_v5,
                     x_v6 };
    assign _751 = f_rec[155:56];
    assign _752 = _751[99:94];
    assign _754 = _752 == _753;
    assign f_valid0 = ~ _754;
    assign _762 = f_valid0 & _761;
    assign _782 = _762 & _781;
    assign _1151 = _782 & _1150;
    assign _1317 = _1151 & _1316;
    assign _1372 = _1317 & _1371;
    assign _1373 = f_in_eval & _1372;
    assign _1379 = _1373 & _1378;
    assign _1432 = _1379 & _1431;
    assign f_fire0 = _1432 & _1446;
    assign _1990 = f_fire0 | f_fire1;
    assign _1991 = _1990 | f_fire2;
    assign _2153 = _1991 | f_fire3;
    assign _9114 = ~ _2153;
    assign f_in_eval = x_v0 == _2199;
    assign _9115 = f_in_eval & _9114;
    assign _9116 = _9115 & f_viol_now;
    assign _9123 = _9116 & _9122;
    assign _657 = _9123;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3983 <= _1962;
        else
            _3983 <= _657;
    end
    assign _3984 = _676 & _3983;
    assign _5882 = _3984 & _612;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _3977 <= _1962;
        else
            _3977 <= _659;
    end
    assign _3978 = _676 & _3977;
    assign _659 = host_stop;
    assign _3979 = _659 | _3978;
    assign f_stop_me = _3979 | _5882;
    assign _9151 = f_stop_me ? _3889 : _9149;
    assign _9153 = f_start_ok ? _2198 : _9151;
    assign _660 = _9153;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            x_o0 <= _3889;
        else
            x_o0 <= _660;
    end
    assign _9157 = _676 ? _9156 : x_o0;
    assign x_v0 = _9157;
    assign _689 = x_v0 == _3889;
    assign _697 = _689 & _696;
    assign _663 = host_verify;
    assign _6219 = _663 & _697;
    assign _6221 = _6219 & _6220;
    assign _9159 = _6221 ? _3844 : f_sweeping;
    assign _9169 = f_sweeping ? _9168 : _9159;
    assign _664 = _9169;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_sweeping <= _1962;
        else
            f_sweeping <= _664;
    end
    assign _9182 = f_sweeping ? _9181 : _9175;
    assign _665 = _9182;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            f_image_valid <= _1962;
        else
            f_image_valid <= _665;
    end
    assign _667 = host_start;
    assign _3617 = _667 & f_image_valid;
    assign _3644 = _3617 & _3643;
    assign _3647 = _3644 & _3646;
    assign _3652 = _3647 | _3651;
    assign vdd = 1'b1;
    assign _669 = clear;
    assign _671 = clock;
    assign _9183 = ~ _1168;
    assign _9184 = _676 & _9183;
    assign _672 = _9184;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _1168 <= _1962;
        else
            _1168 <= _672;
    end
    assign f_slot = _676 & _1168;
    assign _3613 = ~ f_slot;
    assign _3653 = _3613 & _3652;
    assign f_start_ok = _3653 | _3658;
    assign _9337 = f_start_ok ? _2207 : _9335;
    assign _673 = _9337;
    always @(posedge _671 or posedge _669) begin
        if (_669)
            _9340 <= _2207;
        else
            if (f_slot)
                _9340 <= _673;
    end
    assign _674 = _9340;
    assign _676 = host_dual;
    assign _4293 = { _676,
                     _676 };
    assign _4294 = { _4293,
                     _4293 };
    assign _4295 = { _4294,
                     _4294 };
    assign _678 = host_own;
    assign _4296 = _678 & _4295;
    assign _4297 = _4296 & _674;
    assign f_pout = _4297 | _4299;
    assign _4301 = f_pout[7:7];
    assign _680 = host_pin_src;
    assign _4292 = _680[23:21];
    always @* begin
        case (_4292)
        0:
            _4308 = _4301;
        1:
            _4308 = f_lane0_out;
        2:
            _4308 = _4302;
        3:
            _4308 = _4303;
        4:
            _4308 = _4305;
        5:
            _4308 = f_lane1_out;
        6:
            _4308 = _4306;
        default:
            _4308 = _4307;
        endcase
    end
    assign _682 = host_pin_src_hi;
    assign _4291 = _682[7:7];
    assign _4318 = _4291 ? _4317 : _4308;
    assign _4403 = { _4318,
                     _4330,
                     _4342,
                     _4354,
                     _4366,
                     _4378,
                     _4390,
                     _4402 };
    assign _9342 = _4403 & _9341;
    assign tr_gap = f_tr_gap;
    assign x_v29 = f_age0;
    assign x_v28 = f_age1;
    assign x_v27 = f_age2;
    assign x_v26 = f_age3;
    assign x_v25 = f_age4;
    assign x_v24 = f_age5;
    assign x_v23 = f_age6;
    assign x_v22 = f_age7;
    assign x_v13 = f_prev_rx;
    assign x_v11 = f_tx_sr;
    assign x_v18 = f_tx_last;
    assign x_v37 = f_tage0;
    assign x_v36 = f_tage1;
    assign x_v35 = f_tage2;
    assign x_v34 = f_tage3;
    assign x_v33 = f_tage4;
    assign x_v32 = f_tage5;
    assign x_v31 = f_tage6;
    assign x_v30 = f_tage7;
    assign x_v48 = f_ent_rst;
    assign x_v55 = f_cmp_n;
    assign x_v54 = f_cmp_c;
    assign x_v15 = f_rx_msb;
    assign x_v14 = f_rx_n;
    assign x_v12 = f_rx_sr;
    assign x_o49 = f_cmp_o3;
    assign x_v49 = f_cmp_r3;
    assign x_o50 = f_cmp_o2;
    assign x_v50 = f_cmp_r2;
    assign x_o51 = f_cmp_o1;
    assign x_v51 = f_cmp_r1;
    assign x_o52 = f_cmp_o0;
    assign x_v52 = f_cmp_r0;
    assign x_v53 = f_cmp_z;
    assign x_v7 = f_changed;
    assign x_o10 = ck0_reg;
    assign x_v10 = f_clk0;
    assign x_v1 = f_beat;
    assign pins_out = _9342;
    assign pins_oe = _6149;
    assign st_running = _5876;
    assign st_in_entry = _5872;
    assign st_cur_loc = _5865;
    assign st_accepting = _5864;
    assign st_taken = _4465;
    assign st_taken_edge = _4509;
    assign st_viol = _4494;
    assign st_viol_kind = _4504;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _4140;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5767;
    assign st_rx_empty = _5649;
    assign st_vlog_data = _5647;
    assign st_vlog_empty = _4914;
    assign st_cov_rdata = _4924;
    assign st_irq = _4920;
    assign st_halted_viol = _135;
    assign st_rx_overflow = _4862;
    assign st_vlog_overflow = _4843;
    assign st_cov_overrun = _4835;
    assign st_host_err = _4780;
    assign st_host_err_cause = _4785;
    assign st_lane_active = _4718;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _4713;
    assign st_tx_underrun = _4690;
    assign st_digest = _4498;
    assign st_trip = trip_r;
    assign st_drops = _4290;
    assign st_lane_status = _4123;
    assign st_pkt_busy = _396;
    assign st_pkt_rdata = _3946;
    assign st_pkt_cnt = _3940;
    assign st_cnt = _3939;
    assign st_crc = _3935;
    assign st_spec_locs = _2322;
    assign st_main_locs = _2171;
    assign st_base_b = _2166;
    assign st_main_b = _2174;
    assign st_trace_ptr = _2256;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3927;
    assign st_tbl_late = _3920;
    assign st_tbl_drops = _3899;
    assign st_busy = _3893;
    assign st_running_b = _3892;
    assign st_halted_viol_b = _3887;
    assign st_accepting_b = _3886;
    assign st_in_entry_b = _3863;
    assign st_cur_loc_b = _3855;
    assign st_own_err = _3802;
    assign st_own_err_what = _3807;
    assign ram_rec_addr = _3228;
    assign ram_rec_re = _3215;
    assign ram_rec_we = _3205;
    assign ram_rec_wdata = _3187;
    assign ram_rec_bm = _2479;
    assign ram_cov_addr = _2265;
    assign ram_cov_re = _2253;
    assign ram_cov_we = _2248;
    assign ram_cov_wdata = _2232;

endmodule
