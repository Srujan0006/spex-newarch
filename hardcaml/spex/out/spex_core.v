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
    host_out_sel,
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
    ui_in,
    host_lane0_data_pin,
    host_lane0_samp_lane,
    host_lane0_clk_pin_en,
    host_halt_both,
    host_lane0_dir,
    host_pkt0_en,
    host_rec_we,
    host_start_loc_b,
    host_start_loc,
    host_recover_loc_b,
    host_recover_loc,
    host_tbl_en,
    host_owners,
    host_rx_inv,
    host_rx_group,
    host_rx_map,
    host_wire_own,
    host_alt_b,
    host_alt_a,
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
    uo_on,
    uo_val,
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
    input [15:0] host_out_sel;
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
    input [4:0] ui_in;
    input [2:0] host_lane0_data_pin;
    input host_lane0_samp_lane;
    input host_lane0_clk_pin_en;
    input host_halt_both;
    input host_lane0_dir;
    input host_pkt0_en;
    input host_rec_we;
    input [5:0] host_start_loc_b;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc_b;
    input [5:0] host_recover_loc;
    input host_tbl_en;
    input [5:0] host_owners;
    input host_rx_inv;
    input [4:0] host_rx_group;
    input [39:0] host_rx_map;
    input [2:0] host_wire_own;
    input [7:0] host_alt_b;
    input [7:0] host_alt_a;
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
    output [3:0] uo_on;
    output [3:0] uo_val;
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

    wire [23:0] _749;
    wire [23:0] _752;
    wire [23:0] _753;
    wire [23:0] _1;
    reg [23:0] _750;
    wire [31:0] _2281;
    wire [11:0] _2275;
    wire _2272;
    wire _2273;
    wire [11:0] _2274;
    wire _2276;
    wire [11:0] _2277;
    wire [11:0] _2278;
    wire [11:0] _2264;
    wire [11:0] _2033;
    wire [11:0] _2030;
    wire [12:0] _2027;
    wire [8:0] _2024;
    wire [12:0] _2025;
    wire [12:0] _2026;
    wire [3:0] _2020;
    wire [3:0] _1992;
    wire [3:0] _1993;
    wire [3:0] _2;
    reg [3:0] _2021;
    wire [12:0] _2022;
    wire [12:0] _2005;
    wire [12:0] _2003;
    wire [12:0] _2002;
    wire [15:0] _1994;
    wire _2001;
    wire [12:0] _2004;
    wire [12:0] _2006;
    wire [12:0] _3;
    reg [12:0] _2017;
    wire _2023;
    wire [12:0] _2028;
    wire [12:0] _2014;
    wire _2029;
    wire [11:0] _2032;
    wire _2012;
    wire _2009;
    wire [15:0] _2007;
    wire _2008;
    wire _2010;
    wire _4;
    reg _2013;
    wire [11:0] _2034;
    wire [11:0] _5;
    reg [11:0] _2265;
    wire [11:0] _2037;
    wire [15:0] _2035;
    wire _2036;
    wire [11:0] _2039;
    wire [11:0] _6;
    reg [11:0] _2262;
    wire _2266;
    wire _2267;
    wire [11:0] _2268;
    wire [11:0] _2259;
    wire _2269;
    wire [11:0] _2270;
    wire [7:0] _2257;
    wire _2258;
    wire [11:0] _2271;
    wire [7:0] _2255;
    wire [7:0] _2254;
    wire [1:0] _2249;
    wire [1:0] _2248;
    wire _7;
    reg f_s2_two;
    wire [1:0] _2250;
    wire [6:0] _2244;
    wire [8:0] _2251;
    wire [7:0] _2242;
    wire [8:0] _2243;
    wire [8:0] _2252;
    wire _2253;
    wire [7:0] _2256;
    wire [31:0] _2279;
    wire [31:0] _9;
    wire [31:0] _2280;
    wire [31:0] _2282;
    wire _2297;
    wire _2298;
    wire _2302;
    wire _2295;
    wire _2290;
    wire _2288;
    wire _2286;
    wire _2284;
    wire _2283;
    wire _2285;
    wire _2287;
    wire _2289;
    wire _2291;
    wire f_host_cov_we;
    wire _2300;
    wire _2299;
    wire _2301;
    wire _2303;
    wire [7:0] _13;
    reg [7:0] _2314;
    wire [7:0] _14;
    reg [7:0] f_s2_addr;
    wire [7:0] _16;
    wire [7:0] _2307;
    wire [7:0] _2311;
    wire [7:0] _2315;
    wire _2528;
    wire _2527;
    wire _2526;
    wire _2525;
    wire _2524;
    wire _2523;
    wire _2522;
    wire _2520;
    wire _2521;
    wire _2518;
    wire _2519;
    wire _2516;
    wire _2517;
    wire _2514;
    wire _2515;
    wire _2511;
    wire _2512;
    wire _2513;
    wire _2508;
    wire _2509;
    wire _2510;
    wire _2504;
    wire _2505;
    wire _2506;
    wire _2507;
    wire _2500;
    wire _2501;
    wire _2502;
    wire _2503;
    wire _2496;
    wire _2495;
    wire _2497;
    wire _2494;
    wire _2498;
    wire [3:0] _2491;
    wire [3:0] _2490;
    wire [3:0] _2492;
    wire _2493;
    wire _2499;
    wire [15:0] _2529;
    wire [7:0] _20;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2863;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _3191;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _3232;
    wire [7:0] _25;
    reg [7:0] f_tb_w;
    wire [7:0] _27;
    wire [7:0] _3245;
    wire [7:0] _28;
    reg [7:0] _3244;
    wire [7:0] _3246;
    wire [7:0] _3247;
    wire [7:0] _3248;
    wire [7:0] _3249;
    wire [15:0] _3250;
    wire [31:0] _3251;
    wire [63:0] _3252;
    wire [127:0] _3253;
    wire _3271;
    wire _3269;
    wire _3255;
    wire _3254;
    wire _3256;
    wire _3257;
    wire _3270;
    wire _3279;
    wire _3273;
    wire _3277;
    wire _3278;
    wire _3280;
    wire _3272;
    wire _3281;
    wire _3292;
    wire _3290;
    wire [6:0] _3291;
    wire [7:0] _3293;
    wire [7:0] _3288;
    wire [11:0] _33;
    wire [7:0] _3283;
    wire [7:0] _3282;
    wire [7:0] _3284;
    wire [7:0] _3289;
    wire [7:0] _3294;
    wire [2:0] _4060;
    wire [3:0] _4061;
    wire [2:0] _4058;
    wire [3:0] _4059;
    wire [3:0] _4062;
    wire [2:0] _4055;
    wire [3:0] _4056;
    wire [2:0] _4053;
    wire [3:0] _4054;
    wire [3:0] _4057;
    wire [3:0] _4063;
    wire [2:0] _4049;
    wire [3:0] _4050;
    wire [2:0] _4047;
    wire [3:0] _4048;
    wire [3:0] _4051;
    wire _4043;
    wire [3:0] _4045;
    wire _4040;
    wire [3:0] _4042;
    wire [3:0] _4046;
    wire [3:0] _4052;
    wire [3:0] _4064;
    wire _4036;
    wire [3:0] _4038;
    wire _4033;
    wire [3:0] _4035;
    wire [3:0] _4039;
    wire [3:0] _4065;
    wire [3:0] _4066;
    wire [3:0] _4068;
    wire [3:0] _35;
    reg [3:0] _4032;
    wire _4069;
    wire _4028;
    wire _4016;
    wire _4015;
    wire _4017;
    wire _4018;
    wire _4019;
    wire _4011;
    wire _4010;
    wire _4012;
    wire _4013;
    wire _4014;
    wire _4020;
    wire _4021;
    wire _4007;
    wire _4008;
    wire _4009;
    wire _4022;
    wire _4001;
    wire _4000;
    wire _4002;
    wire _4003;
    wire _4004;
    wire _4005;
    wire _3996;
    wire _3997;
    wire _3998;
    wire _3999;
    wire _4006;
    wire _4023;
    wire _3968;
    wire _3967;
    wire _3969;
    wire _3970;
    wire _3971;
    wire _3963;
    wire _3962;
    wire _3964;
    wire _3965;
    wire _3966;
    wire _3972;
    wire _3973;
    wire _3959;
    wire _3960;
    wire _3961;
    wire _3974;
    wire _3953;
    wire _3952;
    wire _3954;
    wire _3955;
    wire _3956;
    wire _3957;
    wire _3948;
    wire _3949;
    wire _3950;
    wire _3951;
    wire _3958;
    wire _3975;
    wire _3927;
    wire [1:0] _3833;
    wire _3834;
    wire _3832;
    wire _3835;
    wire _3836;
    wire _3837;
    wire _3905;
    wire _3926;
    wire _3928;
    wire _3814;
    wire _3815;
    wire _3816;
    wire _3817;
    wire _3818;
    wire [2:0] _3811;
    wire _3812;
    wire _3813;
    wire _3819;
    wire _3804;
    wire _3805;
    wire _3806;
    wire _3807;
    wire _3808;
    wire [2:0] _3801;
    wire _3802;
    wire _3803;
    wire _3809;
    wire _3795;
    wire _3796;
    wire _3797;
    wire _3798;
    wire _3799;
    wire _3793;
    wire _3794;
    wire _3800;
    wire _3810;
    wire _3820;
    wire _3929;
    wire _3976;
    wire _3782;
    wire _3783;
    wire _3784;
    wire _3785;
    wire _3786;
    wire _3780;
    wire _3781;
    wire _3787;
    wire _3772;
    wire _3773;
    wire _3774;
    wire _3775;
    wire _3776;
    wire _3770;
    wire _3771;
    wire _3777;
    wire _3763;
    wire _3764;
    wire _3765;
    wire _3766;
    wire _3767;
    wire _3761;
    wire _3762;
    wire _3768;
    wire _3778;
    wire _3788;
    wire _3754;
    wire _3755;
    wire _3756;
    wire _3757;
    wire _3758;
    wire _3748;
    wire _3749;
    wire _3750;
    wire _3751;
    wire _3752;
    wire _3746;
    wire _3747;
    wire _3753;
    wire _3759;
    wire _3789;
    wire _3742;
    wire _3743;
    wire _3739;
    wire _3740;
    wire _3744;
    wire _3790;
    wire _3720;
    wire _3718;
    wire _3701;
    wire _3719;
    wire _3721;
    wire [7:0] _3683;
    wire [7:0] _3514;
    wire [7:0] _3684;
    wire _3686;
    wire _3687;
    wire _3302;
    wire _3688;
    wire _3722;
    wire _3791;
    wire _3977;
    wire _4024;
    wire _4029;
    wire _4070;
    wire _4072;
    wire _37;
    reg _4027;
    wire [5:0] _4079;
    wire [1:0] _4073;
    wire [3:0] _4074;
    wire [5:0] _4075;
    wire [5:0] _4080;
    wire [1:0] _4084;
    wire _4086;
    wire [1:0] _4081;
    wire _4083;
    wire _4087;
    wire _4088;
    wire [127:0] _4108;
    wire [127:0] _4104;
    wire [127:0] _4100;
    wire [127:0] _4096;
    wire [511:0] _4109;
    wire _4110;
    wire [1:0] _4089;
    wire _4091;
    wire _4092;
    wire _4111;
    wire _4112;
    wire [1:0] _4114;
    wire [1:0] _4113;
    wire _4115;
    wire _4116;
    wire _4117;
    wire _4118;
    wire [3:0] _4129;
    wire [3:0] _4130;
    wire [3:0] _4125;
    wire _4126;
    wire _4127;
    wire _4128;
    wire [3:0] _4131;
    wire [3:0] _4133;
    wire [3:0] _45;
    reg [3:0] _4124;
    wire _4120;
    wire f_tb_lost;
    wire _4140;
    wire _3921;
    wire _3922;
    wire _3918;
    wire [2:0] _3914;
    wire _3916;
    wire _3919;
    wire _3923;
    wire _3911;
    wire _3912;
    wire [2:0] _3907;
    wire _3909;
    wire _3913;
    wire _3924;
    wire _3906;
    wire _3925;
    wire f_cmp_tbl;
    wire _4134;
    wire _4136;
    wire _4141;
    wire _4142;
    wire _4147;
    wire _4149;
    wire _47;
    reg _4145;
    wire _4154;
    wire _4155;
    wire _4157;
    wire _49;
    reg _4152;
    wire [7:0] _4164;
    wire [23:0] _4165;
    wire [7:0] _4192;
    wire [7:0] _60;
    reg [7:0] _4171;
    wire [2:0] _4268;
    wire [2:0] _4238;
    wire [2:0] _4239;
    wire [2:0] _4269;
    wire [2:0] _4271;
    wire [2:0] _4273;
    wire [2:0] _63;
    reg [2:0] _4235;
    wire [7:0] _4347;
    wire [2:0] _4340;
    wire [2:0] _4310;
    wire [2:0] _4311;
    wire [2:0] _4341;
    wire [2:0] _4343;
    wire [2:0] _4345;
    wire [2:0] _64;
    reg [2:0] _4307;
    wire [7:0] _4346;
    wire [15:0] _4348;
    wire [7:0] _4388;
    wire [7:0] _4389;
    wire _4385;
    wire _4386;
    wire _4377;
    wire _4374;
    wire _4375;
    wire _4371;
    wire _4368;
    wire _4369;
    wire _4370;
    wire _4372;
    wire _4376;
    wire _4378;
    wire _4367;
    wire _4379;
    wire _4380;
    wire _4387;
    wire [7:0] _4390;
    wire [7:0] _4392;
    wire [7:0] _66;
    reg [7:0] _4383;
    wire [7:0] _4440;
    wire _4436;
    wire _4437;
    wire _4428;
    wire _4425;
    wire _4426;
    wire _4422;
    wire _4419;
    wire _4420;
    wire _4421;
    wire _4423;
    wire _4427;
    wire _4429;
    wire _4366;
    wire _4417;
    wire _4418;
    wire _4430;
    wire _4431;
    wire _4438;
    wire [7:0] _4441;
    wire [7:0] _4443;
    wire [7:0] _67;
    reg [7:0] _4434;
    wire [7:0] _4470;
    wire _4466;
    wire _4467;
    wire _4460;
    wire _4461;
    wire _4468;
    wire [7:0] _4471;
    wire [7:0] _4473;
    wire [7:0] _68;
    reg [7:0] _4464;
    wire [7:0] _4485;
    wire _4481;
    wire _4482;
    wire _4483;
    wire [7:0] _4486;
    wire [7:0] _4488;
    wire [7:0] _69;
    reg [7:0] _4479;
    wire [7:0] _4511;
    wire _4507;
    wire _4508;
    wire _4502;
    wire _4509;
    wire [7:0] _4512;
    wire _71;
    wire [7:0] _4514;
    wire [7:0] _72;
    reg [7:0] _4505;
    wire [39:0] _4515;
    wire _4708;
    wire _4709;
    wire _4706;
    wire _4710;
    reg [7:0] _4700;
    wire [7:0] _4691;
    wire [7:0] _4692;
    wire [7:0] _4693;
    reg [7:0] _4696;
    wire [7:0] _4678;
    wire [7:0] _74;
    wire [7:0] _4679;
    reg [7:0] _4682;
    wire [7:0] _4697;
    wire [7:0] _4701;
    wire _4703;
    wire _4704;
    wire _4675;
    wire _4676;
    wire _4672;
    wire _4673;
    wire _4677;
    wire _4668;
    wire [4:0] _4666;
    wire _4667;
    wire _4669;
    wire _4665;
    wire _4670;
    wire [3:0] f_trip_now;
    wire [3:0] _4712;
    wire [3:0] _4714;
    wire [3:0] _75;
    reg [3:0] trip_r;
    wire [31:0] _4754;
    wire [31:0] _4932;
    wire _4930;
    wire [31:0] _4933;
    wire _4922;
    wire [31:0] _4925;
    wire _4914;
    wire [31:0] _4917;
    wire _4906;
    wire [31:0] _4909;
    wire _4898;
    wire [31:0] _4901;
    wire _4890;
    wire [31:0] _4893;
    wire _4882;
    wire [31:0] _4885;
    wire _4874;
    wire [31:0] _4877;
    wire _4866;
    wire [31:0] _4869;
    wire _4858;
    wire [31:0] _4861;
    wire _4850;
    wire [31:0] _4853;
    wire _4842;
    wire [31:0] _4845;
    wire _4834;
    wire [31:0] _4837;
    wire _4826;
    wire [31:0] _4829;
    wire _4818;
    wire [31:0] _4821;
    wire _4810;
    wire [31:0] _4813;
    wire _4802;
    wire [31:0] _4805;
    wire _4794;
    wire [31:0] _4797;
    wire _4786;
    wire [31:0] _4789;
    wire _4778;
    wire [31:0] _4781;
    wire [7:0] _4770;
    wire [5:0] _4769;
    wire [1:0] _4767;
    wire [1:0] _4768;
    wire [19:0] _4771;
    wire [31:0] _4773;
    wire [31:0] _4774;
    wire [30:0] _4775;
    wire [31:0] _4777;
    wire [31:0] _4782;
    wire [30:0] _4783;
    wire [31:0] _4785;
    wire [31:0] _4790;
    wire [30:0] _4791;
    wire [31:0] _4793;
    wire [31:0] _4798;
    wire [30:0] _4799;
    wire [31:0] _4801;
    wire [31:0] _4806;
    wire [30:0] _4807;
    wire [31:0] _4809;
    wire [31:0] _4814;
    wire [30:0] _4815;
    wire [31:0] _4817;
    wire [31:0] _4822;
    wire [30:0] _4823;
    wire [31:0] _4825;
    wire [31:0] _4830;
    wire [30:0] _4831;
    wire [31:0] _4833;
    wire [31:0] _4838;
    wire [30:0] _4839;
    wire [31:0] _4841;
    wire [31:0] _4846;
    wire [30:0] _4847;
    wire [31:0] _4849;
    wire [31:0] _4854;
    wire [30:0] _4855;
    wire [31:0] _4857;
    wire [31:0] _4862;
    wire [30:0] _4863;
    wire [31:0] _4865;
    wire [31:0] _4870;
    wire [30:0] _4871;
    wire [31:0] _4873;
    wire [31:0] _4878;
    wire [30:0] _4879;
    wire [31:0] _4881;
    wire [31:0] _4886;
    wire [30:0] _4887;
    wire [31:0] _4889;
    wire [31:0] _4894;
    wire [30:0] _4895;
    wire [31:0] _4897;
    wire [31:0] _4902;
    wire [30:0] _4903;
    wire [31:0] _4905;
    wire [31:0] _4910;
    wire [30:0] _4911;
    wire [31:0] _4913;
    wire [31:0] _4918;
    wire [30:0] _4919;
    wire [31:0] _4921;
    wire [31:0] _4926;
    wire [30:0] _4927;
    wire [31:0] _4929;
    wire [31:0] _4934;
    wire _4752;
    wire [31:0] _4935;
    reg _4717;
    wire _4718;
    wire [31:0] _4937;
    wire [31:0] _77;
    reg [31:0] _4755;
    wire _3983;
    wire _3995;
    wire _3935;
    wire _3947;
    wire _4943;
    wire _4942;
    wire _4944;
    wire _4949;
    wire _4951;
    wire _79;
    reg _4947;
    wire _4967;
    wire _4972;
    wire _4974;
    wire _81;
    reg _4970;
    wire [1:0] _4975;
    wire [2:0] _5043;
    wire [2:0] _5045;
    wire [2:0] _86;
    reg [2:0] _5042;
    wire _5038;
    wire [2:0] _5028;
    wire [2:0] _5025;
    wire [2:0] _5029;
    wire [2:0] _5021;
    wire [2:0] _5022;
    wire [2:0] _5030;
    wire _5013;
    wire _5009;
    wire _5010;
    wire _5011;
    wire _5012;
    wire _5014;
    wire _5015;
    wire _5002;
    wire _5003;
    wire _5001;
    wire _5004;
    wire _5005;
    wire _5006;
    wire _4998;
    wire _4999;
    wire [1:0] _89;
    wire _4996;
    wire _4997;
    wire _5000;
    wire _5007;
    wire _90;
    reg f_tw_v;
    wire _4992;
    wire _4993;
    wire _91;
    reg f_s2_v;
    wire _4988;
    wire _4989;
    wire _4987;
    wire _4990;
    wire _4985;
    wire _93;
    wire _95;
    wire _4984;
    wire _4986;
    wire _4991;
    wire _4994;
    wire _4982;
    wire _97;
    wire _99;
    wire _4976;
    wire _4977;
    wire _4978;
    wire _4979;
    wire _4980;
    wire _4981;
    wire _4983;
    wire _4995;
    wire _5008;
    wire _5016;
    wire [2:0] _5031;
    wire _5033;
    wire _5034;
    wire _5039;
    wire _5047;
    wire _101;
    wire _5049;
    wire _102;
    reg _5037;
    wire _5096;
    wire _4500;
    wire [7:0] _5051;
    wire [7:0] _5052;
    wire [7:0] _5054;
    wire [7:0] _104;
    reg [7:0] _2306;
    wire _5061;
    wire _5063;
    wire _106;
    wire _745;
    wire _746;
    wire [23:0] _738;
    wire [23:0] _5057;
    wire [23:0] _5056;
    wire [23:0] _5058;
    wire [23:0] _5059;
    wire [23:0] _107;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _739;
    wire _734;
    wire _740;
    wire _741;
    wire _747;
    wire _5064;
    wire _5066;
    wire _108;
    reg tr_full;
    wire [7:0] _110;
    wire [7:0] _728;
    wire [7:0] _729;
    wire _731;
    wire _732;
    wire _5068;
    wire _5070;
    wire _111;
    reg f_tr_first;
    wire _717;
    wire _712;
    wire _713;
    wire _718;
    wire _733;
    wire _4499;
    wire _4501;
    wire _4497;
    wire _4491;
    wire [25:0] _1990;
    wire _1985;
    wire [1:0] _1986;
    wire [3:0] _1987;
    reg [3:0] _1982;
    wire [3:0] _1988;
    wire _5077;
    wire [12:0] _5073;
    wire _1997;
    wire [1:0] _1998;
    reg [1:0] _1996;
    wire [1:0] _1999;
    reg [15:0] _2000;
    wire _5072;
    wire [12:0] _5075;
    wire [25:0] _5078;
    wire [25:0] _5079;
    wire [25:0] _112;
    reg [25:0] f_wt_d;
    wire [7:0] _5080;
    wire [7:0] _5081;
    wire [7:0] _113;
    reg [7:0] f_s1_addr;
    wire _2228;
    wire _2229;
    wire [6:0] _2225;
    wire [6:0] _2226;
    wire [6:0] _2217;
    wire [6:0] _2212;
    wire [6:0] _2218;
    wire _2210;
    wire _2209;
    wire _2211;
    wire [6:0] _2227;
    wire [7:0] f_cov_addr;
    wire _2234;
    wire _5086;
    wire _5082;
    wire _5083;
    wire _760;
    wire _761;
    wire _4494;
    wire _4495;
    wire _115;
    wire _4493;
    wire _4496;
    wire _5084;
    wire _116;
    reg f_wt_v;
    wire _5085;
    wire _5087;
    wire _117;
    reg f_s1_v;
    wire _2208;
    wire _2235;
    wire _4489;
    wire _5088;
    wire _118;
    reg f_tr_on;
    wire _2206;
    wire _2204;
    wire _2205;
    wire f_cov_fire;
    wire _4490;
    wire _4492;
    wire f_cov_drop;
    wire _5089;
    wire _5094;
    wire _5097;
    wire _119;
    reg _5092;
    wire _5104;
    wire _4476;
    wire _5102;
    wire _5105;
    wire _121;
    reg _5100;
    wire _5123;
    wire _5106;
    wire f_pkt_drop1;
    wire _123;
    wire _5108;
    wire f_pkt_drop0;
    wire _124;
    wire _5115;
    wire _5113;
    wire _4458;
    wire _4451;
    wire _4459;
    wire _4415;
    wire _4411;
    wire _4416;
    wire _5110;
    wire _125;
    wire _5111;
    wire _5112;
    wire _5114;
    wire _5116;
    wire _5121;
    wire _5124;
    wire _126;
    reg _5119;
    wire _5135;
    wire _5125;
    wire _5126;
    wire _5131;
    wire _130;
    wire _5133;
    wire _5136;
    wire _131;
    reg _5129;
    wire _5175;
    wire _5158;
    wire _5146;
    wire _5148;
    wire _5144;
    wire _5150;
    wire _5151;
    wire _5152;
    reg _5139;
    wire _132;
    wire _5140;
    wire _133;
    wire _5142;
    wire _5153;
    wire _5155;
    wire _134;
    reg _5159;
    wire _135;
    wire _5172;
    wire [4:0] _137;
    wire _5166;
    wire _5167;
    wire _139;
    wire _5168;
    wire [4:0] _5162;
    wire [4:0] _5160;
    wire [4:0] _141;
    wire _5161;
    wire [4:0] _5163;
    wire _5164;
    wire _5165;
    wire _5169;
    wire _5173;
    wire _5174;
    wire _5176;
    wire _5177;
    wire [31:0] _144;
    wire _5178;
    wire _5179;
    wire [31:0] _5181;
    wire _5901;
    wire _5902;
    wire [47:0] _5899;
    reg [47:0] _5903;
    wire _5895;
    wire _5896;
    reg [47:0] _5897;
    wire _5889;
    wire _5890;
    reg [47:0] _5891;
    wire [1:0] _5188;
    wire [1:0] _5189;
    wire [1:0] _147;
    reg [1:0] _5186;
    wire _5883;
    wire _5884;
    wire [30:0] _5857;
    wire [4:0] _5853;
    wire [26:0] _5197;
    wire [26:0] _5199;
    wire [26:0] _5200;
    wire [4:0] _5194;
    wire [4:0] _5193;
    wire _5195;
    wire [26:0] _5201;
    wire [26:0] _148;
    reg [26:0] ts_hi_m1_n;
    wire [26:0] ts_hi_m1;
    wire [26:0] _5850;
    wire [4:0] _5847;
    reg [3:0] _5236;
    wire [3:0] _5228;
    wire [3:0] _5229;
    wire [3:0] _5224;
    wire [3:0] _5225;
    wire [3:0] _5226;
    wire [3:0] _5219;
    wire _5215;
    wire _5216;
    wire _5213;
    wire _5217;
    wire [3:0] _5220;
    wire _5210;
    wire _5211;
    wire _5208;
    wire _5207;
    wire _5209;
    wire _5212;
    wire [3:0] _5222;
    wire _5206;
    wire [3:0] _5223;
    wire _5204;
    wire [3:0] _5227;
    wire _5203;
    wire [3:0] _5230;
    wire [3:0] _149;
    reg [3:0] x_o46;
    wire [3:0] _5237;
    wire [3:0] x_v46;
    wire _5838;
    wire [3:0] _5840;
    reg [3:0] _5270;
    wire [3:0] _5262;
    wire [3:0] _5263;
    wire [3:0] _5258;
    wire [3:0] _5259;
    wire [3:0] _5260;
    wire [3:0] _5253;
    wire _5249;
    wire _5250;
    wire _5247;
    wire _5251;
    wire [3:0] _5254;
    wire _5244;
    wire _5245;
    wire _5242;
    wire _5241;
    wire _5243;
    wire _5246;
    wire [3:0] _5256;
    wire _5240;
    wire [3:0] _5257;
    wire _5239;
    wire [3:0] _5261;
    wire _5238;
    wire [3:0] _5264;
    wire [3:0] _151;
    reg [3:0] x_o45;
    wire [3:0] _5271;
    wire [3:0] x_v45;
    wire _5835;
    wire [3:0] _5837;
    wire [3:0] _5841;
    reg [3:0] _5304;
    wire [3:0] _5296;
    wire [3:0] _5297;
    wire [3:0] _5292;
    wire [3:0] _5293;
    wire [3:0] _5294;
    wire [3:0] _5287;
    wire _5283;
    wire _5284;
    wire _5281;
    wire _5285;
    wire [3:0] _5288;
    wire _5278;
    wire _5279;
    wire _5276;
    wire _5275;
    wire _5277;
    wire _5280;
    wire [3:0] _5290;
    wire _5274;
    wire [3:0] _5291;
    wire _5273;
    wire [3:0] _5295;
    wire _5272;
    wire [3:0] _5298;
    wire [3:0] _153;
    reg [3:0] x_o44;
    wire [3:0] _5305;
    wire [3:0] x_v44;
    wire _5831;
    wire [3:0] _5833;
    reg [3:0] _5338;
    wire [3:0] _5330;
    wire [3:0] _5331;
    wire [3:0] _5326;
    wire [3:0] _5327;
    wire [3:0] _5328;
    wire [3:0] _5321;
    wire _5317;
    wire _5318;
    wire _5315;
    wire _5319;
    wire [3:0] _5322;
    wire _5312;
    wire _5313;
    wire _5310;
    wire _5309;
    wire _5311;
    wire _5314;
    wire [3:0] _5324;
    wire _5308;
    wire [3:0] _5325;
    wire _5307;
    wire [3:0] _5329;
    wire _5306;
    wire [3:0] _5332;
    wire [3:0] _155;
    reg [3:0] x_o43;
    wire [3:0] _5339;
    wire [3:0] x_v43;
    wire _5828;
    wire [3:0] _5830;
    wire [3:0] _5834;
    wire [3:0] _5842;
    reg [3:0] _5372;
    wire [3:0] _5364;
    wire [3:0] _5365;
    wire [3:0] _5360;
    wire [3:0] _5361;
    wire [3:0] _5362;
    wire [3:0] _5355;
    wire _5351;
    wire _5352;
    wire _5349;
    wire _5353;
    wire [3:0] _5356;
    wire _5346;
    wire _5347;
    wire _5344;
    wire _5343;
    wire _5345;
    wire _5348;
    wire [3:0] _5358;
    wire _5342;
    wire [3:0] _5359;
    wire _5341;
    wire [3:0] _5363;
    wire _5340;
    wire [3:0] _5366;
    wire [3:0] _157;
    reg [3:0] x_o42;
    wire [3:0] _5373;
    wire [3:0] x_v42;
    wire _5823;
    wire [3:0] _5825;
    reg [3:0] _5406;
    wire [3:0] _5398;
    wire [3:0] _5399;
    wire [3:0] _5394;
    wire [3:0] _5395;
    wire [3:0] _5396;
    wire [3:0] _5389;
    wire _5385;
    wire _5386;
    wire _5383;
    wire _5387;
    wire [3:0] _5390;
    wire _5380;
    wire _5381;
    wire _5378;
    wire _5377;
    wire _5379;
    wire _5382;
    wire [3:0] _5392;
    wire _5376;
    wire [3:0] _5393;
    wire _5375;
    wire [3:0] _5397;
    wire _5374;
    wire [3:0] _5400;
    wire [3:0] _159;
    reg [3:0] x_o41;
    wire [3:0] _5407;
    wire [3:0] x_v41;
    wire _5820;
    wire [3:0] _5822;
    wire [3:0] _5826;
    reg [3:0] _5440;
    wire [3:0] _5432;
    wire [3:0] _5433;
    wire [3:0] _5428;
    wire [3:0] _5429;
    wire [3:0] _5430;
    wire [3:0] _5423;
    wire _5419;
    wire _5420;
    wire _5417;
    wire _5421;
    wire [3:0] _5424;
    wire _5414;
    wire _5415;
    wire _5412;
    wire _5411;
    wire _5413;
    wire _5416;
    wire [3:0] _5426;
    wire _5410;
    wire [3:0] _5427;
    wire _5409;
    wire [3:0] _5431;
    wire _5408;
    wire [3:0] _5434;
    wire [3:0] _161;
    reg [3:0] x_o40;
    wire [3:0] _5441;
    wire [3:0] x_v40;
    wire _5816;
    wire [3:0] _5818;
    reg [3:0] _5474;
    wire [3:0] _5466;
    wire [3:0] _5467;
    wire [3:0] _5462;
    wire [3:0] _5463;
    wire [3:0] _5464;
    wire [3:0] _5457;
    wire _5453;
    wire _5454;
    wire _5451;
    wire _5455;
    wire [3:0] _5458;
    wire _5448;
    wire _5449;
    wire _5446;
    wire _5445;
    wire _5447;
    wire _5450;
    wire [3:0] _5460;
    wire _5444;
    wire [3:0] _5461;
    wire _5443;
    wire [3:0] _5465;
    wire _5442;
    wire [3:0] _5468;
    wire [3:0] _163;
    reg [3:0] x_o39;
    wire [3:0] _5475;
    wire [3:0] x_v39;
    wire _5813;
    wire [3:0] _5815;
    wire [3:0] _5819;
    wire [3:0] _5827;
    wire [3:0] _5843;
    wire _5808;
    wire _5807;
    wire _5809;
    wire _5805;
    wire _5804;
    wire _5806;
    wire _5810;
    wire _5801;
    wire _5800;
    wire _5802;
    wire _5798;
    wire _5797;
    wire _5799;
    wire _5803;
    wire _5811;
    wire [3:0] _5844;
    reg [3:0] _5507;
    wire [3:0] _5499;
    wire [3:0] _5500;
    wire [3:0] _5495;
    wire [3:0] _5496;
    wire [3:0] _5497;
    wire [3:0] _5489;
    wire _5485;
    wire _5486;
    wire _5483;
    wire _5487;
    wire [3:0] _5490;
    wire _5480;
    wire _5481;
    wire _5479;
    wire _5482;
    wire [3:0] _5492;
    wire _5478;
    wire [3:0] _5493;
    wire _5477;
    wire [3:0] _5498;
    wire _5476;
    wire [3:0] _5501;
    wire [3:0] _165;
    reg [3:0] x_o29;
    wire [3:0] _5508;
    wire [3:0] f_age0;
    wire [3:0] x_v29;
    wire _5786;
    wire _5785;
    wire _5787;
    wire [3:0] _5789;
    reg [3:0] _5540;
    wire [3:0] _5532;
    wire [3:0] _5533;
    wire [3:0] _5528;
    wire [3:0] _5529;
    wire [3:0] _5530;
    wire [3:0] _5522;
    wire _5518;
    wire _5519;
    wire _5516;
    wire _5520;
    wire [3:0] _5523;
    wire _5513;
    wire _5514;
    wire _5512;
    wire _5515;
    wire [3:0] _5525;
    wire _5511;
    wire [3:0] _5526;
    wire _5510;
    wire [3:0] _5531;
    wire _5509;
    wire [3:0] _5534;
    wire [3:0] _167;
    reg [3:0] x_o28;
    wire [3:0] _5541;
    wire [3:0] f_age1;
    wire [3:0] x_v28;
    wire _5781;
    wire _5780;
    wire _5782;
    wire [3:0] _5784;
    wire _5790;
    wire [3:0] _5791;
    reg [3:0] _5573;
    wire [3:0] _5565;
    wire [3:0] _5566;
    wire [3:0] _5561;
    wire [3:0] _5562;
    wire [3:0] _5563;
    wire [3:0] _5555;
    wire _5551;
    wire _5552;
    wire _5549;
    wire _5553;
    wire [3:0] _5556;
    wire _5546;
    wire _5547;
    wire _5545;
    wire _5548;
    wire [3:0] _5558;
    wire _5544;
    wire [3:0] _5559;
    wire _5543;
    wire [3:0] _5564;
    wire _5542;
    wire [3:0] _5567;
    wire [3:0] _169;
    reg [3:0] x_o27;
    wire [3:0] _5574;
    wire [3:0] f_age2;
    wire [3:0] x_v27;
    wire _5774;
    wire _5773;
    wire _5775;
    wire [3:0] _5777;
    reg [3:0] _5606;
    wire [3:0] _5598;
    wire [3:0] _5599;
    wire [3:0] _5594;
    wire [3:0] _5595;
    wire [3:0] _5596;
    wire [3:0] _5588;
    wire _5584;
    wire _5585;
    wire _5582;
    wire _5586;
    wire [3:0] _5589;
    wire _5579;
    wire _5580;
    wire _5578;
    wire _5581;
    wire [3:0] _5591;
    wire _5577;
    wire [3:0] _5592;
    wire _5576;
    wire [3:0] _5597;
    wire _5575;
    wire [3:0] _5600;
    wire [3:0] _171;
    reg [3:0] x_o26;
    wire [3:0] _5607;
    wire [3:0] f_age3;
    wire [3:0] x_v26;
    wire _5769;
    wire _5768;
    wire _5770;
    wire [3:0] _5772;
    wire _5778;
    wire [3:0] _5779;
    wire _5792;
    wire [3:0] _5793;
    reg [3:0] _5639;
    wire [3:0] _5631;
    wire [3:0] _5632;
    wire [3:0] _5627;
    wire [3:0] _5628;
    wire [3:0] _5629;
    wire [3:0] _5621;
    wire _5617;
    wire _5618;
    wire _5615;
    wire _5619;
    wire [3:0] _5622;
    wire _5612;
    wire _5613;
    wire _5611;
    wire _5614;
    wire [3:0] _5624;
    wire _5610;
    wire [3:0] _5625;
    wire _5609;
    wire [3:0] _5630;
    wire _5608;
    wire [3:0] _5633;
    wire [3:0] _173;
    reg [3:0] x_o25;
    wire [3:0] _5640;
    wire [3:0] f_age4;
    wire [3:0] x_v25;
    wire _5760;
    wire _5759;
    wire _5761;
    wire [3:0] _5763;
    reg [3:0] _5672;
    wire [3:0] _5664;
    wire [3:0] _5665;
    wire [3:0] _5660;
    wire [3:0] _5661;
    wire [3:0] _5662;
    wire [3:0] _5654;
    wire _5650;
    wire _5651;
    wire _5648;
    wire _5652;
    wire [3:0] _5655;
    wire _5645;
    wire _5646;
    wire _5644;
    wire _5647;
    wire [3:0] _5657;
    wire _5643;
    wire [3:0] _5658;
    wire _5642;
    wire [3:0] _5663;
    wire _5641;
    wire [3:0] _5666;
    wire [3:0] _175;
    reg [3:0] x_o24;
    wire [3:0] _5673;
    wire [3:0] f_age5;
    wire [3:0] x_v24;
    wire _5755;
    wire _5754;
    wire _5756;
    wire [3:0] _5758;
    wire _5764;
    wire [3:0] _5765;
    reg [3:0] _5705;
    wire [3:0] _5697;
    wire [3:0] _5698;
    wire [3:0] _5693;
    wire [3:0] _5694;
    wire [3:0] _5695;
    wire [3:0] _5687;
    wire _5683;
    wire _5684;
    wire _5681;
    wire _5685;
    wire [3:0] _5688;
    wire _5678;
    wire _5679;
    wire _5677;
    wire _5680;
    wire [3:0] _5690;
    wire _5676;
    wire [3:0] _5691;
    wire _5675;
    wire [3:0] _5696;
    wire _5674;
    wire [3:0] _5699;
    wire [3:0] _177;
    reg [3:0] x_o23;
    wire [3:0] _5706;
    wire [3:0] f_age6;
    wire [3:0] x_v23;
    wire _5748;
    wire _5747;
    wire _5749;
    wire [3:0] _5751;
    reg [3:0] _5738;
    wire [3:0] _5730;
    wire [3:0] _5731;
    wire [3:0] _5726;
    wire [3:0] _5727;
    wire [3:0] _5728;
    wire [3:0] _5720;
    wire _5716;
    wire _5717;
    wire _5714;
    wire _5718;
    wire [3:0] _5721;
    wire _5711;
    wire _5712;
    wire _5710;
    wire _5713;
    wire [3:0] _5723;
    wire _5709;
    wire [3:0] _5724;
    wire _5708;
    wire [3:0] _5729;
    wire _5707;
    wire [3:0] _5732;
    wire [3:0] _179;
    reg [3:0] x_o22;
    wire [3:0] _5739;
    wire [3:0] f_age7;
    wire [3:0] x_v22;
    wire _5743;
    wire _5742;
    wire _5744;
    wire [3:0] _5746;
    wire _5752;
    wire [3:0] _5753;
    wire _5766;
    wire [3:0] _5767;
    wire _5794;
    wire [3:0] _5795;
    wire [3:0] _5796;
    wire [3:0] _5845;
    wire [4:0] _5846;
    wire [4:0] _5848;
    wire [4:0] _5740;
    wire _5849;
    wire [26:0] _5852;
    wire [31:0] _5854;
    wire _5855;
    wire _5856;
    wire [47:0] _5858;
    reg [47:0] _5861;
    wire [47:0] _181;
    reg [47:0] _5885;
    wire [1:0] _5878;
    wire [2:0] _5868;
    wire [2:0] _5866;
    wire [2:0] _5869;
    wire _4475;
    wire _5182;
    wire _5183;
    wire _5864;
    wire [2:0] _5870;
    reg [2:0] _5873;
    wire [2:0] _182;
    wire _5171;
    wire _5862;
    wire _184;
    wire _5863;
    wire [1:0] _5879;
    wire [1:0] _185;
    reg [1:0] _5876;
    reg [47:0] _5904;
    wire _6021;
    wire _6022;
    reg [7:0] _6023;
    wire [3:0] _6014;
    wire _6015;
    wire _6016;
    reg [7:0] _6017;
    wire [3:0] _6008;
    wire _6009;
    wire _6010;
    reg [7:0] _6011;
    wire [3:0] _6002;
    wire _6003;
    wire _6004;
    reg [7:0] _6005;
    wire [3:0] _5996;
    wire _5997;
    wire _5998;
    reg [7:0] _5999;
    wire [3:0] _5990;
    wire _5991;
    wire _5992;
    reg [7:0] _5993;
    wire [3:0] _5984;
    wire _5985;
    wire _5986;
    reg [7:0] _5987;
    wire [3:0] _5978;
    wire _5979;
    wire _5980;
    reg [7:0] _5981;
    wire [3:0] _5972;
    wire _5973;
    wire _5974;
    reg [7:0] _5975;
    wire [3:0] _5966;
    wire _5967;
    wire _5968;
    reg [7:0] _5969;
    wire [3:0] _5960;
    wire _5961;
    wire _5962;
    reg [7:0] _5963;
    wire [3:0] _5954;
    wire _5955;
    wire _5956;
    reg [7:0] _5957;
    wire [3:0] _5948;
    wire _5949;
    wire _5950;
    reg [7:0] _5951;
    wire [3:0] _5942;
    wire _5943;
    wire _5944;
    reg [7:0] _5945;
    wire _5937;
    wire _5938;
    reg [7:0] _5939;
    wire [3:0] _5917;
    wire [3:0] _5918;
    wire [3:0] _5912;
    wire [3:0] _5913;
    wire [3:0] _5919;
    reg [3:0] _5922;
    wire [3:0] _188;
    wire _5931;
    wire _5932;
    reg [7:0] _5933;
    wire [3:0] _5926;
    wire [3:0] _5927;
    wire [3:0] _189;
    reg [3:0] _5916;
    reg [7:0] _6024;
    wire [31:0] _6025;
    wire [31:0] _6026;
    wire [31:0] _193;
    reg [31:0] ts_reg;
    wire [1:0] _4756;
    wire [1:0] _4758;
    reg [1:0] _4761;
    reg _4751;
    wire _6111;
    wire f_cmp_no;
    wire [1:0] _4762;
    wire [1:0] _4763;
    reg [1:0] _4766;
    wire _4719;
    reg _4722;
    wire [127:0] _6118;
    wire [127:0] _6117;
    wire [127:0] _6116;
    wire [127:0] _6115;
    wire [511:0] _6119;
    wire _6120;
    wire [1:0] _6112;
    wire _6114;
    wire _6121;
    wire [5:0] _6122;
    wire [1:0] _6126;
    wire _6128;
    wire [1:0] _6123;
    wire _6125;
    wire _6129;
    wire [1:0] _6130;
    wire _6132;
    wire _6133;
    wire [2:0] _6349;
    reg _6350;
    wire _6347;
    wire _6346;
    wire _6344;
    wire _6345;
    wire _6343;
    wire _6342;
    wire _6339;
    wire _6338;
    wire _6337;
    wire _6336;
    reg _6340;
    wire _6334;
    wire _6333;
    wire _6332;
    wire _6331;
    reg _6335;
    wire _6341;
    wire [2:0] _6330;
    reg _6348;
    wire [2:0] _6326;
    wire _6325;
    wire [3:0] _6327;
    wire [2:0] _6323;
    wire _6322;
    wire [3:0] _6324;
    wire [2:0] _6320;
    wire _6319;
    wire [3:0] _6321;
    wire [2:0] _6317;
    wire _6316;
    wire [3:0] _6318;
    reg [3:0] _6328;
    wire _6329;
    wire _6351;
    wire _6311;
    wire _6310;
    wire _6309;
    wire _6308;
    reg _6312;
    wire _6313;
    wire _6306;
    wire _6305;
    wire _6304;
    wire _6303;
    wire [1:0] _6302;
    reg _6307;
    wire _6301;
    wire _6314;
    wire _6315;
    wire _6352;
    wire _6300;
    wire _6353;
    wire [2:0] _6294;
    reg _6295;
    wire _6292;
    wire _6291;
    wire _6289;
    wire _6290;
    wire _6288;
    wire _6287;
    wire _6284;
    wire _6283;
    wire _6282;
    wire _6281;
    reg _6285;
    wire _6279;
    wire _6278;
    wire _6277;
    wire _6276;
    reg _6280;
    wire _6286;
    wire [2:0] _6275;
    reg _6293;
    wire [2:0] _6271;
    wire _6270;
    wire [3:0] _6272;
    wire [2:0] _6268;
    wire _6267;
    wire [3:0] _6269;
    wire [2:0] _6265;
    wire _6264;
    wire [3:0] _6266;
    wire [2:0] _6262;
    wire _6261;
    wire [3:0] _6263;
    reg [3:0] _6273;
    wire _6274;
    wire _6296;
    wire _6256;
    wire _6255;
    wire _6254;
    wire _6253;
    reg _6257;
    wire _6258;
    wire _6251;
    wire _6250;
    wire _6249;
    wire _6248;
    wire [1:0] _6247;
    reg _6252;
    wire _6246;
    wire _6259;
    wire _6260;
    wire _6297;
    wire _6245;
    wire _6298;
    wire [2:0] _6239;
    reg _6240;
    wire _6237;
    wire _6236;
    wire _6234;
    wire _6235;
    wire _6233;
    wire _6232;
    wire _6229;
    wire _6228;
    wire _6227;
    wire _6226;
    reg _6230;
    wire _6224;
    wire _6223;
    wire _6222;
    wire _6221;
    reg _6225;
    wire _6231;
    wire [2:0] _6220;
    reg _6238;
    wire [2:0] _6216;
    wire _6215;
    wire [3:0] _6217;
    wire [2:0] _6213;
    wire _6212;
    wire [3:0] _6214;
    wire [2:0] _6210;
    wire _6209;
    wire [3:0] _6211;
    wire [2:0] _6207;
    wire _6206;
    wire [3:0] _6208;
    reg [3:0] _6218;
    wire _6219;
    wire _6241;
    wire _6201;
    wire _6200;
    wire _6199;
    wire _6198;
    reg _6202;
    wire _6203;
    wire _6196;
    wire _6195;
    wire _6194;
    wire _6193;
    wire [1:0] _6192;
    reg _6197;
    wire _6191;
    wire _6204;
    wire _6205;
    wire _6242;
    wire _6190;
    wire _6243;
    wire [2:0] _6184;
    reg _6185;
    wire _6182;
    wire _6181;
    wire _6179;
    wire _6180;
    wire _6178;
    wire _6177;
    wire _6174;
    wire _6173;
    wire _6172;
    wire _6171;
    reg _6175;
    wire _6169;
    wire _6168;
    wire _6167;
    wire _6166;
    reg _6170;
    wire _6176;
    wire [2:0] _6165;
    reg _6183;
    wire [2:0] _6161;
    wire _6160;
    wire [3:0] _6162;
    wire [2:0] _6158;
    wire _6157;
    wire [3:0] _6159;
    wire [2:0] _6155;
    wire _6154;
    wire [3:0] _6156;
    wire [2:0] _6152;
    wire _6151;
    wire [3:0] _6153;
    reg [3:0] _6163;
    wire _6164;
    wire _6186;
    wire _6146;
    wire _6145;
    wire _6144;
    wire _6143;
    reg _6147;
    wire _6148;
    wire _6141;
    wire _6140;
    wire _6139;
    wire _6138;
    wire [1:0] _6137;
    reg _6142;
    wire _6136;
    wire _6149;
    wire _6150;
    wire _6187;
    wire _6135;
    wire _6188;
    wire [3:0] _6354;
    wire [3:0] _6299;
    wire _6358;
    wire [3:0] _6244;
    wire _6357;
    wire [3:0] _6189;
    wire _6356;
    wire [3:0] _6134;
    wire _6355;
    wire [3:0] _6359;
    wire [7:0] _6630;
    wire [7:0] _6631;
    wire [7:0] _4688;
    wire [7:0] _4689;
    wire _6614;
    wire [1:0] _6610;
    wire _6612;
    wire _6615;
    wire _6608;
    wire [1:0] _6604;
    wire _6606;
    wire _6609;
    wire _6602;
    wire [1:0] _6598;
    wire _6600;
    wire _6603;
    wire _6596;
    wire [1:0] _6592;
    wire _6594;
    wire _6597;
    wire _6590;
    wire [1:0] _6586;
    wire _6588;
    wire _6591;
    wire _6584;
    wire [1:0] _6580;
    wire _6582;
    wire _6585;
    wire _6578;
    wire [1:0] _6574;
    wire _6576;
    wire _6579;
    wire _6572;
    wire [1:0] _6568;
    wire _6570;
    wire _6573;
    wire [7:0] _6616;
    wire _6564;
    wire [1:0] _6560;
    wire _6562;
    wire _6565;
    wire _6558;
    wire [1:0] _6554;
    wire _6556;
    wire _6559;
    wire _6552;
    wire [1:0] _6548;
    wire _6550;
    wire _6553;
    wire _6546;
    wire [1:0] _6542;
    wire _6544;
    wire _6547;
    wire _6540;
    wire [1:0] _6536;
    wire _6538;
    wire _6541;
    wire _6534;
    wire [1:0] _6530;
    wire _6532;
    wire _6535;
    wire _6528;
    wire [1:0] _6524;
    wire _6526;
    wire _6529;
    wire _6522;
    wire [1:0] _6518;
    wire _6520;
    wire _6523;
    wire [7:0] _6566;
    wire _6515;
    wire [1:0] _6511;
    wire _6513;
    wire _6516;
    wire _6509;
    wire [1:0] _6505;
    wire _6507;
    wire _6510;
    wire _6503;
    wire [1:0] _6499;
    wire _6501;
    wire _6504;
    wire _6497;
    wire [1:0] _6493;
    wire _6495;
    wire _6498;
    wire _6491;
    wire [1:0] _6487;
    wire _6489;
    wire _6492;
    wire _6485;
    wire [1:0] _6481;
    wire _6483;
    wire _6486;
    wire _6479;
    wire [1:0] _6475;
    wire _6477;
    wire _6480;
    wire _6473;
    wire [1:0] _6469;
    wire _6471;
    wire _6474;
    wire [7:0] _6517;
    wire _6466;
    wire [1:0] _6462;
    wire _6464;
    wire _6467;
    wire _6460;
    wire [1:0] _6456;
    wire _6458;
    wire _6461;
    wire _6454;
    wire [1:0] _6450;
    wire _6452;
    wire _6455;
    wire _6448;
    wire [1:0] _6444;
    wire _6446;
    wire _6449;
    wire _6442;
    wire [1:0] _6438;
    wire _6440;
    wire _6443;
    wire _6436;
    wire [1:0] _6432;
    wire _6434;
    wire _6437;
    wire _6430;
    wire [1:0] _6426;
    wire _6428;
    wire _6431;
    wire _6424;
    wire [1:0] _6420;
    wire _6422;
    wire _6425;
    wire [7:0] _6468;
    wire _6417;
    wire [1:0] _6413;
    wire _6415;
    wire _6418;
    wire _6411;
    wire [1:0] _6407;
    wire _6409;
    wire _6412;
    wire _6405;
    wire [1:0] _6401;
    wire _6403;
    wire _6406;
    wire _6399;
    wire [1:0] _6395;
    wire _6397;
    wire _6400;
    wire _6393;
    wire [1:0] _6389;
    wire _6391;
    wire _6394;
    wire _6387;
    wire [1:0] _6383;
    wire _6385;
    wire _6388;
    wire _6381;
    wire [1:0] _6377;
    wire _6379;
    wire _6382;
    wire _6375;
    wire [1:0] _6371;
    wire _6373;
    wire _6376;
    wire [7:0] _6419;
    reg [7:0] _6567;
    wire [7:0] _6617;
    wire [7:0] _6618;
    wire [7:0] _6369;
    wire [7:0] _6370;
    wire [7:0] _6619;
    wire [7:0] _6621;
    wire _6362;
    reg [7:0] _6363;
    wire [7:0] _206;
    wire [7:0] _6364;
    wire [7:0] _207;
    wire [7:0] _6622;
    wire [7:0] _6624;
    wire [7:0] _6626;
    wire [7:0] _208;
    reg [7:0] _6629;
    wire [7:0] _209;
    wire [1:0] _4683;
    wire [3:0] _4684;
    wire [7:0] _4685;
    wire [7:0] _4686;
    wire [7:0] _4687;
    wire [7:0] f_poe;
    wire [7:0] _6632;
    wire [7:0] _212;
    wire [7:0] _9847;
    wire [2:0] _4657;
    reg _4658;
    wire _4655;
    wire _4654;
    wire _4652;
    wire _4653;
    wire _4651;
    wire _4650;
    wire _4649;
    wire [2:0] _4648;
    reg _4656;
    wire [2:0] _4645;
    wire _4644;
    wire [3:0] _4646;
    wire _4647;
    wire _4659;
    wire [2:0] _4641;
    reg _4642;
    wire _4639;
    wire _4638;
    wire _4636;
    wire _4637;
    wire _4635;
    wire _4634;
    wire _4633;
    wire [2:0] _4632;
    reg _4640;
    wire [2:0] _4629;
    wire _4628;
    wire [3:0] _4630;
    wire _4631;
    wire _4643;
    wire [2:0] _4625;
    reg _4626;
    wire _4623;
    wire _4622;
    wire _4620;
    wire _4621;
    wire _4619;
    wire _4618;
    wire _4617;
    wire [2:0] _4616;
    reg _4624;
    wire [2:0] _4613;
    wire _4612;
    wire [3:0] _4614;
    wire _4615;
    wire _4627;
    wire [2:0] _4609;
    reg _4610;
    wire _4607;
    wire _4606;
    wire _4604;
    wire _4605;
    wire _4603;
    wire _4602;
    wire _4601;
    wire [2:0] _4600;
    reg _4608;
    wire [2:0] _4597;
    wire _4596;
    wire [3:0] _4598;
    wire _4599;
    wire _4611;
    wire [2:0] _4593;
    reg _4594;
    wire _4591;
    wire _4590;
    wire _4588;
    wire _4589;
    wire _4587;
    wire _4586;
    wire _4585;
    wire [2:0] _4584;
    reg _4592;
    wire [2:0] _4581;
    wire _4580;
    wire [3:0] _4582;
    wire _4583;
    wire _4595;
    wire [2:0] _4577;
    reg _4578;
    wire _4575;
    wire _4574;
    wire _4572;
    wire _4573;
    wire _4571;
    wire _4570;
    wire _4569;
    wire [2:0] _4568;
    reg _4576;
    wire [2:0] _4565;
    wire _4564;
    wire [3:0] _4566;
    wire _4567;
    wire _4579;
    wire [2:0] _4561;
    reg _4562;
    wire _4559;
    wire _4558;
    wire _4556;
    wire _4557;
    wire _4555;
    wire _4554;
    wire _4553;
    wire [2:0] _4552;
    reg _4560;
    wire [2:0] _4549;
    wire _4548;
    wire [3:0] _4550;
    wire _4551;
    wire _4563;
    wire _6651;
    wire _214;
    wire _6649;
    wire _6650;
    wire _6652;
    wire _6654;
    wire _215;
    reg _4544;
    wire _217;
    wire f_lane1_ck;
    wire _6673;
    wire _219;
    wire _6671;
    wire _6672;
    wire _6674;
    wire _6676;
    wire _220;
    reg _4540;
    wire _222;
    wire f_lane0_ck;
    wire [2:0] _4537;
    reg _4546;
    wire _4535;
    wire _4534;
    wire _4532;
    wire _4533;
    wire _4531;
    wire _4530;
    wire [7:0] _4526;
    wire [7:0] _4527;
    wire [3:0] _9835;
    wire [7:0] _9837;
    wire [5:0] _9831;
    wire [7:0] _9833;
    wire [6:0] _9827;
    wire [7:0] _9829;
    wire _9826;
    wire [7:0] _9830;
    wire _9825;
    wire [7:0] _9834;
    wire _9824;
    wire [7:0] _9838;
    wire [7:0] _9839;
    wire [3:0] _3509;
    wire [7:0] _3511;
    wire [5:0] _3505;
    wire [7:0] _3507;
    wire [6:0] _3501;
    wire [7:0] _3503;
    wire [7:0] _3498;
    wire [7:0] _3497;
    reg [7:0] _3500;
    wire _3490;
    wire [7:0] _3504;
    wire _3489;
    wire [7:0] _3508;
    wire _3488;
    wire [7:0] _3512;
    wire _3475;
    wire f_a_tx_en;
    wire [7:0] _3513;
    wire [7:0] _6620;
    wire [7:0] _9822;
    wire [1:0] _9815;
    wire _9817;
    wire [1:0] _9812;
    wire _9814;
    wire [1:0] _9809;
    wire _9811;
    wire [1:0] _9806;
    wire _9808;
    wire [1:0] _9803;
    wire _9805;
    wire [1:0] _9800;
    wire _9802;
    wire [1:0] _9797;
    wire _9799;
    wire [1:0] _9794;
    wire _9796;
    wire [7:0] _9818;
    wire [1:0] _9789;
    wire _9791;
    wire [1:0] _9786;
    wire _9788;
    wire [1:0] _9783;
    wire _9785;
    wire [1:0] _9780;
    wire _9782;
    wire [1:0] _9777;
    wire _9779;
    wire [1:0] _9774;
    wire _9776;
    wire [1:0] _9771;
    wire _9773;
    wire [1:0] _9768;
    wire _9770;
    wire [7:0] _9792;
    wire [1:0] _9764;
    wire _9766;
    wire [1:0] _9761;
    wire _9763;
    wire [1:0] _9758;
    wire _9760;
    wire [1:0] _9755;
    wire _9757;
    wire [1:0] _9752;
    wire _9754;
    wire [1:0] _9749;
    wire _9751;
    wire [1:0] _9746;
    wire _9748;
    wire [1:0] _9743;
    wire _9745;
    wire [7:0] _9767;
    wire [1:0] _9739;
    wire _9741;
    wire [1:0] _9736;
    wire _9738;
    wire [1:0] _9733;
    wire _9735;
    wire [1:0] _9730;
    wire _9732;
    wire [1:0] _9727;
    wire _9729;
    wire [1:0] _9724;
    wire _9726;
    wire [1:0] _9721;
    wire _9723;
    wire [1:0] _9718;
    wire _9720;
    wire [7:0] _9742;
    wire [1:0] _9714;
    wire _9716;
    wire [1:0] _9711;
    wire _9713;
    wire [1:0] _9708;
    wire _9710;
    wire [1:0] _9705;
    wire _9707;
    wire [1:0] _9702;
    wire _9704;
    wire [1:0] _9699;
    wire _9701;
    wire [1:0] _9696;
    wire _9698;
    wire [1:0] _9693;
    wire _9695;
    wire [7:0] _9717;
    reg [7:0] _9793;
    wire [7:0] _9819;
    wire [7:0] _9820;
    wire [1:0] _3676;
    wire _3678;
    wire _3673;
    wire _3674;
    wire [3:0] _3671;
    wire _3672;
    wire _3675;
    wire _3679;
    wire [1:0] _3666;
    wire _3668;
    wire _3663;
    wire _3664;
    wire [3:0] _3661;
    wire _3662;
    wire _3665;
    wire _3669;
    wire [1:0] _3656;
    wire _3658;
    wire _3653;
    wire _3654;
    wire [3:0] _3651;
    wire _3652;
    wire _3655;
    wire _3659;
    wire [1:0] _3647;
    wire _3649;
    wire _3644;
    wire _3645;
    wire [3:0] _3642;
    wire _3643;
    wire _3646;
    wire _3650;
    wire _3660;
    wire _3670;
    wire _3680;
    wire [1:0] _3637;
    wire _3639;
    wire _3634;
    wire _3635;
    wire [3:0] _3632;
    wire _3633;
    wire _3636;
    wire _3640;
    wire [1:0] _3627;
    wire _3629;
    wire _3624;
    wire _3625;
    wire [3:0] _3622;
    wire _3623;
    wire _3626;
    wire _3630;
    wire [1:0] _3617;
    wire _3619;
    wire _3614;
    wire _3615;
    wire [3:0] _3612;
    wire _3613;
    wire _3616;
    wire _3620;
    wire [1:0] _3608;
    wire _3610;
    wire _3605;
    wire _3606;
    wire [3:0] _3603;
    wire _3604;
    wire _3607;
    wire _3611;
    wire _3621;
    wire _3631;
    wire _3641;
    wire [1:0] _3598;
    wire _3600;
    wire _3595;
    wire _3596;
    wire [3:0] _3593;
    wire _3594;
    wire _3597;
    wire _3601;
    wire [1:0] _3588;
    wire _3590;
    wire _3585;
    wire _3586;
    wire [3:0] _3583;
    wire _3584;
    wire _3587;
    wire _3591;
    wire [1:0] _3578;
    wire _3580;
    wire _3575;
    wire _3576;
    wire [3:0] _3573;
    wire _3574;
    wire _3577;
    wire _3581;
    wire [1:0] _3569;
    wire _3571;
    wire _3566;
    wire _3567;
    wire [3:0] _3564;
    wire _3565;
    wire _3568;
    wire _3572;
    wire _3582;
    wire _3592;
    wire _3602;
    wire [1:0] _3559;
    wire _3561;
    wire _3556;
    wire _3557;
    wire [3:0] _3554;
    wire _3555;
    wire _3558;
    wire _3562;
    wire [1:0] _3549;
    wire _3551;
    wire _3546;
    wire _3547;
    wire [3:0] _3544;
    wire _3545;
    wire _3548;
    wire _3552;
    wire [1:0] _3539;
    wire _3541;
    wire _3536;
    wire _3537;
    wire [3:0] _3534;
    wire _3535;
    wire _3538;
    wire _3542;
    wire [1:0] _3530;
    wire _3532;
    wire _3527;
    wire _3528;
    wire [15:0] _224;
    wire [3:0] _3525;
    wire _3526;
    wire _3529;
    wire _3533;
    wire _3543;
    wire _3553;
    wire _3563;
    wire [7:0] _3681;
    wire [1:0] _3518;
    wire [3:0] _3519;
    wire [7:0] _3520;
    wire [7:0] _3521;
    wire [1:0] _3515;
    wire [3:0] _3516;
    wire [7:0] _3517;
    wire [7:0] _3522;
    wire [7:0] _3523;
    wire [7:0] _3682;
    wire [1:0] _3469;
    wire _3471;
    wire _3472;
    wire [1:0] _3465;
    wire _3467;
    wire _3468;
    wire [1:0] _3461;
    wire _3463;
    wire _3464;
    wire [1:0] _3457;
    wire _3459;
    wire _3460;
    wire [1:0] _3453;
    wire _3455;
    wire _3456;
    wire [1:0] _3449;
    wire _3451;
    wire _3452;
    wire [1:0] _3445;
    wire _3447;
    wire _3448;
    wire [15:0] _3440;
    wire [1:0] _3441;
    wire _3443;
    wire _3444;
    wire [7:0] _3473;
    wire [1:0] _3434;
    wire _3436;
    wire _3437;
    wire [1:0] _3430;
    wire _3432;
    wire _3433;
    wire [1:0] _3426;
    wire _3428;
    wire _3429;
    wire [1:0] _3422;
    wire _3424;
    wire _3425;
    wire [1:0] _3418;
    wire _3420;
    wire _3421;
    wire [1:0] _3414;
    wire _3416;
    wire _3417;
    wire [1:0] _3410;
    wire _3412;
    wire _3413;
    wire [15:0] _3405;
    wire [1:0] _3406;
    wire _3408;
    wire _3409;
    wire [7:0] _3438;
    wire [1:0] _3400;
    wire _3402;
    wire _3403;
    wire [1:0] _3396;
    wire _3398;
    wire _3399;
    wire [1:0] _3392;
    wire _3394;
    wire _3395;
    wire [1:0] _3388;
    wire _3390;
    wire _3391;
    wire [1:0] _3384;
    wire _3386;
    wire _3387;
    wire [1:0] _3380;
    wire _3382;
    wire _3383;
    wire [1:0] _3376;
    wire _3378;
    wire _3379;
    wire [15:0] _3371;
    wire [1:0] _3372;
    wire _3374;
    wire _3375;
    wire [7:0] _3404;
    wire [1:0] _3366;
    wire _3368;
    wire _3369;
    wire [1:0] _3362;
    wire _3364;
    wire _3365;
    wire [1:0] _3358;
    wire _3360;
    wire _3361;
    wire [1:0] _3354;
    wire _3356;
    wire _3357;
    wire [1:0] _3350;
    wire _3352;
    wire _3353;
    wire [1:0] _3346;
    wire _3348;
    wire _3349;
    wire [1:0] _3342;
    wire _3344;
    wire _3345;
    wire [15:0] _3337;
    wire [1:0] _3338;
    wire _3340;
    wire _3341;
    wire [7:0] _3370;
    wire [1:0] _3332;
    wire _3334;
    wire _3335;
    wire [1:0] _3328;
    wire _3330;
    wire _3331;
    wire [1:0] _3324;
    wire _3326;
    wire _3327;
    wire [1:0] _3320;
    wire _3322;
    wire _3323;
    wire [1:0] _3316;
    wire _3318;
    wire _3319;
    wire [1:0] _3312;
    wire _3314;
    wire _3315;
    wire [1:0] _3308;
    wire _3310;
    wire _3311;
    wire [15:0] _3303;
    wire [1:0] _3304;
    wire _3306;
    wire _3307;
    wire [7:0] _3336;
    reg [7:0] _3439;
    wire [7:0] _3474;
    wire [7:0] f_a_mask;
    wire [7:0] _9691;
    wire [7:0] _9692;
    wire [7:0] _9821;
    wire [7:0] _9823;
    wire [7:0] _9840;
    wire _6679;
    reg [7:0] _6680;
    wire [7:0] _225;
    wire [7:0] _6681;
    wire [7:0] _226;
    wire _3300;
    wire f_drive;
    wire _6367;
    wire [7:0] _9841;
    wire _3879;
    reg _3882;
    wire _3883;
    wire _3873;
    reg _3876;
    wire _228;
    wire _230;
    wire _3870;
    wire _3871;
    wire [7:0] _3862;
    wire [7:0] _3861;
    wire [7:0] _3863;
    wire _3864;
    wire _3865;
    wire _6682;
    wire [6:0] _6683;
    wire [6:0] _231;
    reg [6:0] _2216;
    wire _3858;
    wire _3859;
    wire [6:0] _3855;
    wire _3856;
    wire [6:0] _2222;
    wire _6688;
    wire _6686;
    wire _6689;
    wire [6:0] _6691;
    wire _6684;
    wire [6:0] _6692;
    wire [6:0] _232;
    reg [6:0] _2224;
    wire [6:0] _3853;
    wire _3854;
    wire _3857;
    wire _3860;
    wire _3866;
    wire _3852;
    wire _3867;
    wire [7:0] _3848;
    wire _3849;
    wire _3850;
    wire [6:0] _3845;
    wire _3846;
    wire _6697;
    wire [6:0] _234;
    wire _6695;
    wire _6698;
    wire [6:0] _6700;
    wire _6693;
    wire [6:0] _6701;
    wire [6:0] _235;
    reg [6:0] _2221;
    wire [6:0] _3843;
    wire _3844;
    wire _3847;
    wire _3851;
    wire _3868;
    wire [31:0] _237;
    wire [31:0] _9682;
    wire [31:0] _6813;
    wire [30:0] _6811;
    wire [31:0] _6812;
    wire [31:0] _6814;
    wire [30:0] _6808;
    wire [31:0] _6809;
    wire [30:0] _6801;
    wire [31:0] _6802;
    wire [31:0] _6804;
    wire [30:0] _6798;
    wire [31:0] _6799;
    wire [30:0] _6791;
    wire [31:0] _6792;
    wire [31:0] _6794;
    wire [30:0] _6788;
    wire [31:0] _6789;
    wire [30:0] _6781;
    wire [31:0] _6782;
    wire [31:0] _6784;
    wire [30:0] _6778;
    wire [31:0] _6779;
    wire [30:0] _6771;
    wire [31:0] _6772;
    wire [31:0] _6774;
    wire [30:0] _6768;
    wire [31:0] _6769;
    wire [30:0] _6761;
    wire [31:0] _6762;
    wire [31:0] _6764;
    wire [30:0] _6758;
    wire [31:0] _6759;
    wire [30:0] _6751;
    wire [31:0] _6752;
    wire [31:0] _6754;
    wire [30:0] _6748;
    wire [31:0] _6749;
    wire [30:0] _6741;
    wire [31:0] _6742;
    wire [31:0] _6744;
    wire [30:0] _6738;
    wire [31:0] _6739;
    wire [7:0] _6732;
    wire [7:0] _6731;
    wire [7:0] _6730;
    wire [7:0] _6729;
    wire [7:0] _6728;
    wire [7:0] _6727;
    wire [7:0] _6726;
    wire [7:0] _6725;
    wire [7:0] _6724;
    wire [7:0] _6723;
    wire [7:0] _6722;
    wire [7:0] _6721;
    wire [7:0] _6720;
    wire [7:0] _6719;
    wire [7:0] _6718;
    wire [7:0] _6717;
    wire [3:0] _6714;
    wire [3:0] _6716;
    reg [7:0] _6733;
    wire [31:0] _6734;
    wire _6711;
    wire _6712;
    wire [31:0] _6816;
    wire [31:0] _6709;
    wire [31:0] _6817;
    wire [31:0] _238;
    reg [31:0] _6707;
    wire [31:0] _6735;
    wire _6736;
    wire [31:0] _6745;
    wire _6746;
    wire [31:0] _6755;
    wire _6756;
    wire [31:0] _6765;
    wire _6766;
    wire [31:0] _6775;
    wire _6776;
    wire [31:0] _6785;
    wire _6786;
    wire [31:0] _6795;
    wire _6796;
    wire [31:0] _6805;
    wire _6806;
    wire [31:0] _6815;
    wire [31:0] _9683;
    wire f_sw_match;
    wire _9685;
    wire _9687;
    wire _9676;
    wire _9677;
    wire _9679;
    wire _9681;
    wire [12:0] _6820;
    wire [12:0] _6821;
    wire [12:0] _6819;
    wire [12:0] _6822;
    wire [12:0] _239;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _9672;
    wire _241;
    wire _9666;
    wire _9667;
    wire _9668;
    wire _9669;
    wire _9674;
    wire _6703;
    wire _709;
    wire _704;
    wire _710;
    reg [1:0] _9662;
    wire [1:0] _9653;
    wire [1:0] _9654;
    wire [1:0] _9648;
    wire _9639;
    wire [1:0] _9641;
    wire _9638;
    wire [1:0] _9643;
    wire _9637;
    wire [1:0] _9645;
    wire [1:0] _9646;
    wire [1:0] _9649;
    wire [1:0] _9634;
    wire [1:0] _9635;
    wire _9632;
    wire [1:0] _9636;
    wire _9631;
    wire [1:0] _9650;
    wire _9630;
    wire [1:0] _9655;
    wire _9626;
    wire _9624;
    wire _9627;
    wire _9628;
    wire _2197;
    wire _2198;
    wire _2195;
    wire _2199;
    wire [7:0] _2190;
    wire [7:0] _2189;
    wire [7:0] _2191;
    wire _2193;
    wire _2200;
    wire _2188;
    wire _2201;
    wire [7:0] _2183;
    wire _2185;
    wire _2176;
    wire [15:0] _2171;
    wire _2172;
    wire _2173;
    wire _2170;
    wire _2174;
    wire _2177;
    wire _2169;
    wire _2178;
    wire _2166;
    wire _2162;
    wire _2163;
    wire _2160;
    wire _2164;
    wire _2167;
    wire _2158;
    wire [15:0] _2153;
    wire _2154;
    wire _2151;
    wire _2155;
    wire _2149;
    wire _2156;
    wire _2159;
    wire [1:0] _2148;
    reg _2179;
    wire _2146;
    wire _2144;
    wire _2147;
    wire _2180;
    wire _2137;
    wire _2136;
    wire _2138;
    wire _2139;
    wire _2140;
    wire [3:0] _2134;
    reg _2141;
    wire _2142;
    wire [15:0] _2126;
    wire [15:0] _2125;
    wire [15:0] _2127;
    wire [14:0] _2123;
    wire [14:0] _2122;
    wire _2124;
    wire [15:0] _2129;
    wire _2131;
    wire [16:0] _2116;
    reg [16:0] _2117;
    wire [15:0] _2106;
    wire [15:0] _2105;
    wire [15:0] _2107;
    wire [14:0] _2101;
    wire [14:0] _2100;
    wire _2098;
    wire _2099;
    wire [14:0] _2102;
    wire _2104;
    wire [15:0] _2109;
    wire [16:0] _2110;
    wire [16:0] _2111;
    reg [16:0] _2114;
    wire [16:0] _2118;
    wire _2119;
    wire _2120;
    wire [15:0] _2092;
    wire [14:0] _2090;
    wire [15:0] _2091;
    wire _2089;
    wire [15:0] _2093;
    wire _2095;
    reg [16:0] _2085;
    wire [16:0] _2078;
    wire [15:0] _2074;
    wire [14:0] _2071;
    wire [14:0] _2070;
    wire _2068;
    wire _2069;
    wire [14:0] _2072;
    wire [15:0] _2073;
    wire _2065;
    wire _2064;
    wire _2062;
    wire _2063;
    wire _2066;
    wire [15:0] _2075;
    wire [16:0] _2076;
    wire [16:0] _2079;
    reg [16:0] _2082;
    wire [16:0] _2086;
    wire [16:0] _2060;
    wire _2087;
    wire _2088;
    wire _2096;
    wire _2121;
    wire [1:0] _1995;
    reg [15:0] _2057;
    wire _2059;
    wire _2132;
    wire [7:0] _2051;
    wire _2053;
    wire _2054;
    wire _2050;
    wire _2055;
    wire [7:0] _2044;
    wire [7:0] _2042;
    wire [7:0] _2043;
    wire [7:0] _2045;
    wire _2047;
    wire _2048;
    wire _2056;
    wire _2133;
    wire _2143;
    wire _2181;
    wire _2182;
    wire _2186;
    wire _2187;
    wire f_fire3;
    wire _1492;
    wire _1493;
    wire _1490;
    wire _1494;
    wire [7:0] _1485;
    wire [7:0] _1484;
    wire [7:0] _1486;
    wire _1488;
    wire _1495;
    wire _1483;
    wire _1496;
    wire [7:0] _1426;
    wire _1428;
    wire _1417;
    wire _1413;
    wire _1414;
    wire _1411;
    wire _1415;
    wire _1418;
    wire _1410;
    wire _1419;
    wire _1399;
    wire _1395;
    wire _1396;
    wire _1393;
    wire _1397;
    wire _1400;
    wire _1391;
    wire [15:0] _1386;
    wire _1387;
    wire _1377;
    wire _1388;
    wire _1375;
    wire _1389;
    wire _1392;
    wire [1:0] _1374;
    reg _1420;
    wire _1372;
    wire _1370;
    wire _1373;
    wire _1421;
    wire _1209;
    wire _1208;
    wire _1210;
    wire _1211;
    wire _1212;
    wire [3:0] _1206;
    reg _1365;
    wire _1366;
    wire [15:0] _1198;
    wire [15:0] _1197;
    wire [15:0] _1199;
    wire [14:0] _1194;
    wire _1196;
    wire [15:0] _1201;
    wire _1203;
    reg [16:0] _1189;
    wire [15:0] _1178;
    wire [15:0] _1177;
    wire [15:0] _1179;
    wire [14:0] _1173;
    wire [14:0] _1172;
    wire _1170;
    wire _1171;
    wire [14:0] _1174;
    wire _1176;
    wire [15:0] _1181;
    wire [16:0] _1182;
    wire [16:0] _1183;
    reg [16:0] _1186;
    wire [16:0] _1190;
    wire _1191;
    wire _1192;
    wire [15:0] _1164;
    wire [14:0] _1162;
    wire [15:0] _1163;
    wire _1161;
    wire [15:0] _1165;
    wire _1167;
    reg [16:0] _1157;
    wire [16:0] _1150;
    wire [15:0] _868;
    wire [14:0] _865;
    wire [14:0] _864;
    wire _862;
    wire _863;
    wire [14:0] _866;
    wire [15:0] _867;
    wire _859;
    wire _854;
    wire _852;
    wire _853;
    wire _860;
    wire [15:0] _869;
    wire [16:0] _870;
    wire [16:0] _1151;
    reg [16:0] _1154;
    wire [16:0] _1158;
    wire [16:0] _842;
    wire _1159;
    wire _1160;
    wire _1168;
    wire _1193;
    wire [1:0] _837;
    reg [15:0] _838;
    wire _840;
    wire _1204;
    wire [7:0] _831;
    wire _833;
    wire _834;
    wire _798;
    wire _835;
    wire [7:0] _791;
    wire [7:0] _789;
    wire [7:0] _790;
    wire [7:0] _792;
    wire _794;
    wire [5:0] _767;
    wire [127:0] _9617;
    reg [127:0] _9618;
    wire [127:0] _9614;
    wire [127:0] _9611;
    wire [127:0] _9612;
    reg [2:0] _9600;
    wire _9588;
    wire [2:0] _9590;
    wire [2:0] _9586;
    wire [2:0] _9591;
    wire [2:0] _9582;
    wire _9577;
    wire [2:0] _9579;
    wire [2:0] _9575;
    wire [2:0] _9576;
    wire [7:0] _4742;
    wire _4744;
    wire _4745;
    wire _4740;
    wire _4738;
    wire _4739;
    wire _4741;
    wire f_unexp_now;
    reg _6837;
    wire _6826;
    wire _6827;
    wire _6829;
    wire _6830;
    wire _6825;
    wire _6823;
    wire _6831;
    wire _242;
    reg x_o17;
    wire _6838;
    wire x_v17;
    wire _4736;
    reg [15:0] _9563;
    wire [15:0] _9554;
    wire _9550;
    wire [14:0] _9549;
    wire [15:0] _9551;
    wire [15:0] _9546;
    wire [15:0] _9547;
    wire _9543;
    wire _9544;
    wire _9545;
    wire [15:0] _9548;
    wire _9540;
    wire _9541;
    wire [15:0] _9552;
    wire [2:0] _7694;
    wire [2:0] _7692;
    wire [2:0] _7691;
    wire [2:0] _7690;
    wire [2:0] _7689;
    wire _1918;
    wire _1919;
    wire _1916;
    wire _1920;
    wire [7:0] _1911;
    wire [7:0] _1910;
    wire [7:0] _1912;
    wire _1914;
    wire _1921;
    wire _1909;
    wire _1922;
    wire [7:0] _1904;
    wire _1906;
    wire _1897;
    wire _1893;
    wire _1894;
    wire _1891;
    wire _1895;
    wire _1898;
    wire _1890;
    wire _1899;
    wire _1887;
    wire _1883;
    wire _1884;
    wire _1881;
    wire _1885;
    wire _1888;
    wire _1879;
    wire [15:0] _1874;
    wire _1875;
    wire _1865;
    wire _1876;
    wire _1863;
    wire _1877;
    wire _1880;
    wire [1:0] _1862;
    reg _1900;
    wire _1860;
    wire _1858;
    wire _1861;
    wire _1901;
    wire _1851;
    wire _1850;
    wire _1852;
    wire _1853;
    wire _1854;
    wire [3:0] _1848;
    reg _1855;
    wire _1856;
    wire [15:0] _1840;
    wire [15:0] _1839;
    wire [15:0] _1841;
    wire [14:0] _1836;
    wire _1838;
    wire [15:0] _1843;
    wire _1845;
    reg [16:0] _1831;
    wire [15:0] _1820;
    wire [15:0] _1819;
    wire [15:0] _1821;
    wire [14:0] _1815;
    wire [14:0] _1814;
    wire _1812;
    wire _1813;
    wire [14:0] _1816;
    wire _1818;
    wire [15:0] _1823;
    wire [16:0] _1824;
    wire [16:0] _1825;
    reg [16:0] _1828;
    wire [16:0] _1832;
    wire _1833;
    wire _1834;
    wire [15:0] _1806;
    wire [14:0] _1804;
    wire [15:0] _1805;
    wire _1803;
    wire [15:0] _1807;
    wire _1809;
    reg [16:0] _1799;
    wire [16:0] _1792;
    wire [15:0] _1744;
    wire [14:0] _1741;
    wire [14:0] _1740;
    wire _1738;
    wire _1739;
    wire [14:0] _1742;
    wire [15:0] _1743;
    wire _1735;
    wire _1734;
    wire _1732;
    wire _1733;
    wire _1736;
    wire [15:0] _1745;
    wire [16:0] _1746;
    wire [16:0] _1793;
    reg [16:0] _1796;
    wire [16:0] _1800;
    wire [16:0] _1730;
    wire _1801;
    wire _1802;
    wire _1810;
    wire _1835;
    wire [1:0] _1726;
    reg [15:0] _1727;
    wire _1729;
    wire _1846;
    wire [7:0] _1720;
    wire _1722;
    wire _1723;
    wire _1719;
    wire _1724;
    wire [7:0] _1713;
    wire [7:0] _1711;
    wire [7:0] _1712;
    wire [7:0] _1714;
    wire _1716;
    wire _1717;
    wire _1725;
    wire _1847;
    wire _1857;
    wire _1902;
    wire _1903;
    wire _1907;
    wire _1908;
    wire f_fire2;
    wire [1:0] _1926;
    wire _1705;
    wire _1706;
    wire _1703;
    wire _1707;
    wire [7:0] _1698;
    wire [7:0] _1697;
    wire [7:0] _1699;
    wire _1701;
    wire _1708;
    wire _1696;
    wire _1709;
    wire _1480;
    wire _1477;
    wire _1463;
    wire _1460;
    wire _1461;
    wire _1462;
    wire f_valid3;
    wire [7:0] _1467;
    wire _1451;
    wire _1448;
    wire _1449;
    wire _1450;
    wire f_valid2;
    wire [7:0] _1455;
    wire [7:0] _1443;
    wire [7:0] _1434;
    wire [7:0] _1435;
    wire [7:0] _1444;
    wire [7:0] _1456;
    wire [7:0] f_relevant;
    wire [7:0] _1469;
    wire _1471;
    wire _1472;
    wire _1430;
    wire _1431;
    wire f_amb_now;
    wire _1474;
    wire _1478;
    wire _1481;
    wire [7:0] _1424;
    reg [7:0] _6862;
    wire [7:0] _6851;
    wire [7:0] _6846;
    wire [7:0] _6852;
    wire [7:0] _6842;
    wire [7:0] _6843;
    wire _6841;
    wire [7:0] _6844;
    wire _6840;
    wire [7:0] _6853;
    wire _6839;
    wire [7:0] _6854;
    wire [7:0] _6856;
    wire [7:0] _244;
    reg [7:0] x_o38;
    wire [7:0] _6863;
    wire [7:0] x_v38;
    wire [7:0] f_multi_eff;
    wire [7:0] _1691;
    wire _1693;
    wire _1684;
    wire _1680;
    wire _1681;
    wire _1678;
    wire _1682;
    wire _1685;
    wire [3:0] _1406;
    wire [3:0] _1405;
    wire [3:0] _1407;
    wire [15:0] _1401;
    wire _6868;
    wire _6867;
    wire _6869;
    wire _6866;
    wire _6870;
    wire _6865;
    wire _6871;
    wire [14:0] _6864;
    wire [15:0] _6872;
    wire [15:0] _246;
    reg [15:0] _1403;
    wire [3:0] _1404;
    wire [3:0] _1408;
    wire _1677;
    wire _1686;
    wire _1674;
    wire _1670;
    wire _1671;
    wire _1668;
    wire _1672;
    wire _1675;
    wire _1666;
    wire [15:0] _1661;
    wire _1662;
    wire _1652;
    wire _1663;
    wire _1650;
    wire _1664;
    wire _1667;
    wire [1:0] _248;
    wire [1:0] _250;
    wire [1:0] _1649;
    reg _1687;
    wire _1647;
    reg [1:0] _6875;
    wire [1:0] _251;
    wire _6880;
    wire [1:0] _253;
    wire [1:0] _255;
    wire [1:0] _6876;
    wire [1:0] _6877;
    wire [1:0] _256;
    reg [1:0] _6881;
    wire [1:0] _257;
    wire [1:0] _6882;
    wire [1:0] _258;
    wire _1369;
    wire _1645;
    wire _1648;
    wire _1688;
    wire [7:0] _260;
    wire [7:0] _1360;
    wire [7:0] _1361;
    wire _1363;
    wire _1355;
    wire _1356;
    wire _1357;
    wire _1358;
    wire _6886;
    wire _6884;
    wire _6887;
    wire _6889;
    wire _6891;
    wire _261;
    reg _1354;
    wire _1359;
    wire f_flag15;
    wire [7:0] _7310;
    wire _7311;
    wire [7:0] _7269;
    wire [7:0] _7270;
    wire [15:0] _7271;
    wire [15:0] _7265;
    wire [14:0] _7263;
    wire [15:0] _7264;
    wire [15:0] _7266;
    wire [14:0] _7260;
    wire [15:0] _7261;
    wire [14:0] _7253;
    wire [15:0] _7254;
    wire [15:0] _7256;
    wire [14:0] _7250;
    wire [15:0] _7251;
    wire [14:0] _7243;
    wire [15:0] _7244;
    wire [15:0] _7246;
    wire [14:0] _7240;
    wire [15:0] _7241;
    wire [14:0] _7233;
    wire [15:0] _7234;
    wire [15:0] _7236;
    wire [14:0] _7230;
    wire [15:0] _7231;
    wire [14:0] _7223;
    wire [15:0] _7224;
    wire [15:0] _7226;
    wire [14:0] _7220;
    wire [15:0] _7221;
    wire [14:0] _7213;
    wire [15:0] _7214;
    wire [15:0] _7216;
    wire [14:0] _7210;
    wire [15:0] _7211;
    wire [14:0] _7203;
    wire [15:0] _7204;
    wire [15:0] _7206;
    wire [14:0] _7200;
    wire [15:0] _7201;
    wire [14:0] _7193;
    wire [15:0] _7194;
    wire [15:0] _7196;
    wire [14:0] _7190;
    wire [15:0] _7191;
    wire [15:0] _7186;
    wire [15:0] _7187;
    wire _7188;
    wire [15:0] _7197;
    wire _7198;
    wire [15:0] _7207;
    wire _7208;
    wire [15:0] _7217;
    wire _7218;
    wire [15:0] _7227;
    wire _7228;
    wire [15:0] _7237;
    wire _7238;
    wire [15:0] _7247;
    wire _7248;
    wire [15:0] _7257;
    wire _7258;
    wire [15:0] _7267;
    wire [7:0] _7181;
    wire [6:0] _7178;
    wire [7:0] _7180;
    wire [7:0] _7182;
    wire [6:0] _7175;
    wire [7:0] _7177;
    wire [6:0] _7168;
    wire [7:0] _7170;
    wire [7:0] _7172;
    wire [6:0] _7165;
    wire [7:0] _7167;
    wire [6:0] _7158;
    wire [7:0] _7160;
    wire [7:0] _7162;
    wire [6:0] _7155;
    wire [7:0] _7157;
    wire [6:0] _7148;
    wire [7:0] _7150;
    wire [7:0] _7152;
    wire [6:0] _7145;
    wire [7:0] _7147;
    wire [6:0] _7138;
    wire [7:0] _7140;
    wire [7:0] _7142;
    wire [6:0] _7135;
    wire [7:0] _7137;
    wire [6:0] _7128;
    wire [7:0] _7130;
    wire [7:0] _7132;
    wire [6:0] _7125;
    wire [7:0] _7127;
    wire [6:0] _7118;
    wire [7:0] _7120;
    wire [7:0] _7122;
    wire [6:0] _7115;
    wire [7:0] _7117;
    wire [6:0] _7108;
    wire [7:0] _7110;
    wire [7:0] _7112;
    wire [6:0] _7105;
    wire [7:0] _7107;
    reg [7:0] _7101;
    wire _6919;
    wire [7:0] _7102;
    wire [7:0] _6918;
    wire [7:0] _7103;
    wire _7104;
    wire [7:0] _7113;
    wire _7114;
    wire [7:0] _7123;
    wire _7124;
    wire [7:0] _7133;
    wire _7134;
    wire [7:0] _7143;
    wire _7144;
    wire [7:0] _7153;
    wire _7154;
    wire [7:0] _7163;
    wire _7164;
    wire [7:0] _7173;
    wire _7174;
    wire [7:0] _7183;
    wire [15:0] _7184;
    wire _6912;
    wire [15:0] _6915;
    wire _7275;
    wire [15:0] _7277;
    wire [15:0] _7273;
    wire [15:0] _7278;
    wire [15:0] _262;
    reg [15:0] _4160;
    wire _7301;
    wire _7297;
    wire _7295;
    wire _7293;
    wire _7296;
    wire _7298;
    reg _7290;
    wire _7287;
    wire _7291;
    wire _7283;
    reg _7286;
    wire _7292;
    wire _7299;
    wire _7303;
    wire _7305;
    wire _263;
    reg _6910;
    wire [15:0] _6916;
    reg [15:0] _7272;
    wire _7309;
    wire _7307;
    wire _7312;
    wire _6902;
    wire _6903;
    reg _6906;
    wire _6898;
    reg _6901;
    wire _6897;
    wire _6907;
    wire _7313;
    wire [1:0] _6893;
    wire _6895;
    wire _1346;
    wire _1347;
    wire _1348;
    wire _1349;
    wire _6892;
    wire _6896;
    wire _7315;
    wire _264;
    reg _1345;
    wire _1350;
    wire _1338;
    wire _1339;
    wire _1340;
    wire _1341;
    wire _7329;
    wire _7330;
    wire _7331;
    wire _7332;
    wire _7334;
    wire _7336;
    wire _265;
    reg _1337;
    wire _1342;
    wire [2:0] _267;
    wire [1:0] _1331;
    wire _1333;
    wire _1334;
    wire _1351;
    reg [7:0] _7345;
    wire [7:0] _7337;
    wire [7:0] _7339;
    wire [7:0] _268;
    reg [7:0] x_o13;
    wire [7:0] _7346;
    wire [7:0] f_prev_rx;
    wire [7:0] x_v13;
    wire [7:0] _1325;
    wire [7:0] _1326;
    wire [7:0] _1327;
    wire _1329;
    wire _1320;
    wire _1321;
    wire _1322;
    wire _1323;
    wire [31:0] _7391;
    wire _7392;
    wire [15:0] _7386;
    wire [15:0] _7387;
    wire [15:0] _7388;
    wire _7390;
    wire _7393;
    wire _7361;
    wire _7362;
    wire _7364;
    wire _7365;
    wire _7366;
    wire _7367;
    wire _7369;
    wire _270;
    reg g_crc_bad;
    wire _7363;
    wire _7380;
    wire [5:0] _7378;
    wire _7379;
    wire _7381;
    wire _7382;
    wire _7383;
    wire _7384;
    wire _7385;
    wire _7373;
    wire _7371;
    wire _7370;
    wire _7372;
    wire _7374;
    wire _271;
    reg g_resid_chk;
    wire _7394;
    wire _7396;
    wire _7398;
    wire _272;
    reg _1319;
    wire _1324;
    wire f_flag13;
    wire _1312;
    wire _1313;
    wire _1314;
    wire _1315;
    wire _1316;
    wire _1302;
    wire _1303;
    wire _1304;
    wire _1305;
    wire _7402;
    wire _7400;
    wire _7403;
    wire _7405;
    wire _7407;
    wire _273;
    reg _1301;
    wire _1306;
    wire _1294;
    wire _1295;
    wire _1296;
    wire _1297;
    wire _7421;
    wire _7422;
    wire _7423;
    wire _7424;
    wire _7426;
    wire _7428;
    wire _274;
    reg _1293;
    wire _1298;
    wire _1286;
    wire _1287;
    wire _1288;
    wire _1289;
    wire _7474;
    wire [15:0] _7468;
    wire [15:0] _7469;
    wire [15:0] _7470;
    wire _7472;
    wire _7475;
    wire _7443;
    wire _7444;
    wire _7446;
    wire _7447;
    wire _7448;
    wire _7449;
    wire _7451;
    wire _275;
    reg g_crc_bad_0;
    wire _7445;
    wire _7462;
    wire _7461;
    wire _7463;
    wire _7464;
    wire _7465;
    wire _7466;
    wire _7467;
    wire _7455;
    wire _7453;
    wire _7452;
    wire _7454;
    wire _7456;
    wire _276;
    reg g_resid_chk_0;
    wire _7476;
    wire _7478;
    wire _7480;
    wire _277;
    reg _1285;
    wire _1290;
    wire _1278;
    wire _1279;
    wire _1280;
    wire _1281;
    wire _1282;
    wire [7:0] _279;
    wire [7:0] _1268;
    wire [7:0] _1269;
    wire [7:0] _281;
    wire [6:0] _1264;
    wire [7:0] _1265;
    wire _283;
    wire [7:0] _1266;
    wire [7:0] _1267;
    wire [7:0] _1270;
    wire f_match_a;
    wire _1260;
    wire _1258;
    wire _1256;
    wire _1254;
    wire _1252;
    wire _1250;
    wire _1248;
    reg [7:0] _7554;
    wire _7497;
    wire _7495;
    wire _7498;
    wire _7499;
    wire [7:0] _7546;
    wire [7:0] _7548;
    wire [7:0] _284;
    reg [7:0] x_o20;
    wire [7:0] _7555;
    wire [7:0] x_v20;
    wire _1247;
    wire _1249;
    wire _1251;
    wire _1253;
    wire _1255;
    wire _1257;
    wire _1259;
    wire _1261;
    reg _7563;
    wire _7489;
    wire _7487;
    wire _7486;
    wire _7488;
    wire _7490;
    wire _7483;
    wire _7482;
    wire _7484;
    wire _7491;
    wire _7492;
    wire _7493;
    wire _7557;
    wire _286;
    reg x_o19;
    wire _7564;
    wire x_v19;
    wire _1262;
    wire _1245;
    wire _1243;
    wire _1241;
    wire _1239;
    wire _1237;
    wire _1235;
    wire _1233;
    wire _1232;
    wire _1234;
    wire _1236;
    wire _1238;
    wire _1240;
    wire _1242;
    wire _1244;
    wire _1246;
    wire _289;
    wire f_flag6;
    wire [4:0] _7606;
    wire [4:0] _7604;
    wire [4:0] _7607;
    wire [4:0] _7600;
    wire [4:0] _7601;
    wire _7596;
    wire _7590;
    wire _7591;
    wire _7579;
    wire _7578;
    wire _7580;
    wire _7569;
    wire _7574;
    wire _7581;
    wire _7566;
    wire _7565;
    wire _7567;
    wire _7568;
    wire _7583;
    wire _290;
    reg _7577;
    wire _7592;
    wire _7589;
    wire _7593;
    wire _7586;
    wire _7587;
    wire _7281;
    wire _7279;
    wire _7280;
    wire _7282;
    wire _7570;
    reg _7573;
    wire _7584;
    wire _7585;
    wire _7588;
    wire _7594;
    wire _291;
    wire _7597;
    wire _7595;
    wire _7598;
    wire [4:0] _7609;
    reg [4:0] _7612;
    wire [4:0] f_rx_rc;
    wire _5906;
    wire _5923;
    wire _294;
    wire _5924;
    wire _5909;
    wire _5907;
    wire _7619;
    wire _7615;
    wire _7613;
    wire _7614;
    wire _7616;
    wire _7620;
    wire f_rx_push;
    wire _5908;
    wire _5910;
    wire _7602;
    wire [4:0] _7608;
    wire [4:0] _7621;
    reg [4:0] _7624;
    wire [4:0] f_rx_used;
    wire _1226;
    wire _1231;
    wire _1216;
    reg [7:0] _7666;
    wire [2:0] _7654;
    wire _7656;
    wire _7651;
    wire _7652;
    wire _7653;
    wire _7657;
    wire [7:0] _7658;
    wire [7:0] _7659;
    wire [6:0] _7645;
    wire [7:0] _7646;
    wire [3:0] _7641;
    wire [7:0] _7642;
    wire [5:0] _7638;
    wire [7:0] _7639;
    wire [6:0] _7635;
    wire [7:0] _7636;
    wire [1:0] _3494;
    wire _3492;
    wire [1:0] _3495;
    reg [7:0] _7644;
    wire [7:0] _7647;
    wire _7633;
    wire _7632;
    wire _7631;
    wire _7630;
    wire _7629;
    wire _7628;
    wire _7627;
    wire _7626;
    wire [7:0] _7634;
    wire _7092;
    wire _7093;
    wire [1:0] _7094;
    wire [3:0] _7095;
    wire [7:0] _7096;
    wire [7:0] _7097;
    wire [7:0] _7091;
    wire [7:0] _7098;
    reg [7:0] _7648;
    wire [7:0] _7649;
    wire _7625;
    wire [7:0] _7660;
    wire [7:0] _297;
    reg [7:0] x_o11;
    wire [7:0] _7667;
    wire [7:0] f_tx_sr;
    wire [7:0] x_v11;
    wire _1215;
    wire _1214;
    reg _7687;
    wire f_tx_head_mark;
    wire [8:0] _7678;
    wire _7679;
    wire _1223;
    wire _1224;
    wire _7675;
    wire _7674;
    wire _7676;
    wire _7680;
    wire _7671;
    wire _7669;
    wire _7672;
    wire _7673;
    wire _7681;
    wire _299;
    reg x_o18;
    wire _7688;
    wire f_tx_last;
    wire x_v18;
    wire _1638;
    wire _1637;
    wire _1639;
    wire _1640;
    wire _1641;
    wire [3:0] _1635;
    reg _1642;
    wire _1643;
    wire [15:0] _1627;
    wire [15:0] _1626;
    wire [15:0] _1628;
    wire [14:0] _1623;
    wire _1625;
    wire [15:0] _1630;
    wire _1632;
    reg [16:0] _1618;
    wire [15:0] _1607;
    wire [15:0] _1606;
    wire [15:0] _1608;
    wire [14:0] _1602;
    wire [14:0] _1601;
    wire _1599;
    wire _1600;
    wire [14:0] _1603;
    wire _1605;
    wire [15:0] _1610;
    wire [16:0] _1611;
    wire [16:0] _1612;
    reg [16:0] _1615;
    wire [16:0] _1619;
    wire _1620;
    wire _1621;
    wire [15:0] _1593;
    wire [14:0] _1591;
    wire [15:0] _1592;
    wire _1590;
    wire [15:0] _1594;
    wire _1596;
    reg [16:0] _1586;
    wire [16:0] _1579;
    wire [15:0] _1531;
    wire [14:0] _1528;
    wire [14:0] _1527;
    wire _1525;
    wire _1526;
    wire [14:0] _1529;
    wire [15:0] _1530;
    wire _1522;
    wire _1521;
    wire _1519;
    wire _1520;
    wire _1523;
    wire [15:0] _1532;
    wire [16:0] _1533;
    wire [16:0] _1580;
    reg [16:0] _1583;
    wire [16:0] _1587;
    wire [16:0] _1517;
    wire _1588;
    wire _1589;
    wire _1597;
    wire _1622;
    reg [15:0] _7724;
    wire [15:0] _7715;
    wire _7708;
    wire [15:0] _7709;
    wire [15:0] _7705;
    wire _7701;
    wire _7702;
    wire _7703;
    wire [15:0] _7706;
    wire _7698;
    wire _7699;
    wire [15:0] _7710;
    wire _7696;
    wire _7697;
    wire [15:0] _7716;
    wire [15:0] _7718;
    wire [15:0] _301;
    reg [15:0] x_o8;
    wire [15:0] _7725;
    wire [15:0] x_v8;
    reg [15:0] _7948;
    reg [3:0] _1980;
    wire _1966;
    wire [3:0] _1968;
    wire _1963;
    wire [3:0] _1965;
    wire _1969;
    wire [3:0] _1970;
    wire _1958;
    wire [3:0] _1960;
    wire _1955;
    wire [3:0] _1957;
    wire _1961;
    wire [3:0] _1962;
    wire _1971;
    wire [3:0] _1972;
    wire _1948;
    wire [3:0] _1950;
    wire _1945;
    wire [3:0] _1947;
    wire _1951;
    wire [3:0] _1952;
    wire _1940;
    wire [3:0] _1942;
    wire [7:0] _1935;
    wire [7:0] _1934;
    wire _1932;
    wire _1933;
    wire [7:0] _1936;
    wire _1937;
    wire [3:0] _1939;
    wire _1943;
    wire [3:0] _1944;
    wire _1953;
    wire [3:0] _1954;
    wire _1973;
    wire [3:0] _1974;
    reg [3:0] _1977;
    wire [3:0] f_adjage3;
    reg [3:0] _1872;
    wire _1783;
    wire [3:0] _1785;
    wire _1780;
    wire [3:0] _1782;
    wire _1786;
    wire [3:0] _1787;
    wire _1775;
    wire [3:0] _1777;
    wire _1772;
    wire [3:0] _1774;
    wire _1778;
    wire [3:0] _1779;
    wire _1788;
    wire [3:0] _1789;
    wire _1765;
    wire [3:0] _1767;
    wire _1762;
    wire [3:0] _1764;
    wire _1768;
    wire [3:0] _1769;
    wire _1757;
    wire [3:0] _1759;
    wire [7:0] _1752;
    reg [127:0] _7742;
    wire [127:0] _7738;
    wire [127:0] _7735;
    wire [127:0] _7736;
    wire _7731;
    wire _7729;
    wire _7732;
    wire [127:0] _7733;
    wire _7728;
    wire [127:0] _7734;
    wire _7727;
    wire [127:0] _7737;
    wire _7726;
    wire [127:0] _7739;
    wire [127:0] _303;
    reg [127:0] x_o4;
    wire [127:0] _7743;
    wire [127:0] x_v4;
    wire [7:0] _1751;
    wire _1749;
    wire _1750;
    wire [7:0] _1753;
    wire _1754;
    wire [3:0] _1756;
    wire _1760;
    wire [3:0] _1761;
    wire _1770;
    wire [3:0] _1771;
    wire _1790;
    wire [3:0] _1791;
    reg [3:0] _1869;
    wire [3:0] f_adjage2;
    reg [3:0] _1659;
    wire _1570;
    wire [3:0] _1572;
    wire _1567;
    wire [3:0] _1569;
    wire _1573;
    wire [3:0] _1574;
    wire _1562;
    wire [3:0] _1564;
    wire _1559;
    wire [3:0] _1561;
    wire _1565;
    wire [3:0] _1566;
    wire _1575;
    wire [3:0] _1576;
    wire _1552;
    wire [3:0] _1554;
    wire _1549;
    wire [3:0] _1551;
    wire _1555;
    wire [3:0] _1556;
    wire _1544;
    wire [3:0] _1546;
    wire [7:0] _1539;
    reg [127:0] _7760;
    wire [127:0] _7756;
    wire [127:0] _7753;
    wire [127:0] _7754;
    wire _7749;
    wire _7747;
    wire _7750;
    wire [127:0] _7751;
    wire _7746;
    wire [127:0] _7752;
    wire _7745;
    wire [127:0] _7755;
    wire _7744;
    wire [127:0] _7757;
    wire [127:0] _305;
    reg [127:0] x_o5;
    wire [127:0] _7761;
    wire [127:0] x_v5;
    wire [7:0] _1538;
    wire _1536;
    wire _1537;
    wire [7:0] _1540;
    wire _1541;
    wire [3:0] _1543;
    wire _1547;
    wire [3:0] _1548;
    wire _1557;
    wire [3:0] _1558;
    wire _1577;
    wire [3:0] _1578;
    reg [3:0] _1656;
    wire [3:0] f_adjage1;
    reg [3:0] _1384;
    wire [3:0] _1140;
    wire [3:0] _1137;
    wire [3:0] _1134;
    reg [3:0] _7775;
    wire [3:0] _7767;
    wire _7764;
    wire [3:0] _7765;
    wire _7763;
    wire [3:0] _7768;
    wire _7762;
    wire [3:0] _7769;
    wire [3:0] _307;
    reg [3:0] x_o37;
    wire [3:0] _7776;
    wire [3:0] f_tage0;
    wire [3:0] x_v37;
    wire _1129;
    wire _1130;
    wire _1127;
    wire _1131;
    wire _1132;
    wire [3:0] _1135;
    wire _1124;
    wire _1125;
    wire _1123;
    wire _1126;
    wire [3:0] _1138;
    wire _1120;
    wire _1119;
    wire _1121;
    wire _1122;
    wire [3:0] _1141;
    wire _1116;
    wire _1117;
    wire [3:0] _1142;
    wire _1114;
    wire [3:0] _1143;
    wire [3:0] _1110;
    wire [3:0] _1107;
    wire [3:0] _1104;
    reg [3:0] _7790;
    wire [3:0] _7782;
    wire _7779;
    wire [3:0] _7780;
    wire _7778;
    wire [3:0] _7783;
    wire _7777;
    wire [3:0] _7784;
    wire [3:0] _309;
    reg [3:0] x_o36;
    wire [3:0] _7791;
    wire [3:0] f_tage1;
    wire [3:0] x_v36;
    wire _1099;
    wire _1100;
    wire _1097;
    wire _1101;
    wire _1102;
    wire [3:0] _1105;
    wire _1094;
    wire _1095;
    wire _1093;
    wire _1096;
    wire [3:0] _1108;
    wire _1090;
    wire _1089;
    wire _1091;
    wire _1092;
    wire [3:0] _1111;
    wire _1086;
    wire _1087;
    wire [3:0] _1112;
    wire _1084;
    wire [3:0] _1113;
    wire _1144;
    wire [3:0] _1145;
    wire [3:0] _1078;
    wire [3:0] _1075;
    wire [3:0] _1072;
    reg [3:0] _7805;
    wire [3:0] _7797;
    wire _7794;
    wire [3:0] _7795;
    wire _7793;
    wire [3:0] _7798;
    wire _7792;
    wire [3:0] _7799;
    wire [3:0] _311;
    reg [3:0] x_o35;
    wire [3:0] _7806;
    wire [3:0] f_tage2;
    wire [3:0] x_v35;
    wire _1067;
    wire _1068;
    wire _1065;
    wire _1069;
    wire _1070;
    wire [3:0] _1073;
    wire _1062;
    wire _1063;
    wire _1061;
    wire _1064;
    wire [3:0] _1076;
    wire _1058;
    wire _1057;
    wire _1059;
    wire _1060;
    wire [3:0] _1079;
    wire _1054;
    wire _1055;
    wire [3:0] _1080;
    wire _1052;
    wire [3:0] _1081;
    wire [3:0] _1048;
    wire [3:0] _1045;
    wire [3:0] _1042;
    reg [3:0] _7820;
    wire [3:0] _7812;
    wire _7809;
    wire [3:0] _7810;
    wire _7808;
    wire [3:0] _7813;
    wire _7807;
    wire [3:0] _7814;
    wire [3:0] _313;
    reg [3:0] x_o34;
    wire [3:0] _7821;
    wire [3:0] f_tage3;
    wire [3:0] x_v34;
    wire _1037;
    wire _1038;
    wire _1035;
    wire _1039;
    wire _1040;
    wire [3:0] _1043;
    wire _1032;
    wire _1033;
    wire _1031;
    wire _1034;
    wire [3:0] _1046;
    wire _1028;
    wire _1027;
    wire _1029;
    wire _1030;
    wire [3:0] _1049;
    wire _1024;
    wire _1025;
    wire [3:0] _1050;
    wire _1022;
    wire [3:0] _1051;
    wire _1082;
    wire [3:0] _1083;
    wire _1146;
    wire [3:0] _1147;
    wire [3:0] _1014;
    wire [3:0] _1011;
    wire [3:0] _1008;
    reg [3:0] _7835;
    wire [3:0] _7827;
    wire _7824;
    wire [3:0] _7825;
    wire _7823;
    wire [3:0] _7828;
    wire _7822;
    wire [3:0] _7829;
    wire [3:0] _315;
    reg [3:0] x_o33;
    wire [3:0] _7836;
    wire [3:0] f_tage4;
    wire [3:0] x_v33;
    wire _1003;
    wire _1004;
    wire _1001;
    wire _1005;
    wire _1006;
    wire [3:0] _1009;
    wire _998;
    wire _999;
    wire _997;
    wire _1000;
    wire [3:0] _1012;
    wire _994;
    wire _993;
    wire _995;
    wire _996;
    wire [3:0] _1015;
    wire _990;
    wire _991;
    wire [3:0] _1016;
    wire _988;
    wire [3:0] _1017;
    wire [3:0] _984;
    wire [3:0] _981;
    wire [3:0] _978;
    reg [3:0] _7850;
    wire [3:0] _7842;
    wire _7839;
    wire [3:0] _7840;
    wire _7838;
    wire [3:0] _7843;
    wire _7837;
    wire [3:0] _7844;
    wire [3:0] _317;
    reg [3:0] x_o32;
    wire [3:0] _7851;
    wire [3:0] f_tage5;
    wire [3:0] x_v32;
    wire _973;
    wire _974;
    wire _971;
    wire _975;
    wire _976;
    wire [3:0] _979;
    wire _968;
    wire _969;
    wire _967;
    wire _970;
    wire [3:0] _982;
    wire _964;
    wire _963;
    wire _965;
    wire _966;
    wire [3:0] _985;
    wire _960;
    wire _961;
    wire [3:0] _986;
    wire _958;
    wire [3:0] _987;
    wire _1018;
    wire [3:0] _1019;
    wire [3:0] _952;
    wire [3:0] _949;
    wire [3:0] _946;
    reg [3:0] _7865;
    wire [3:0] _7857;
    wire _7854;
    wire [3:0] _7855;
    wire _7853;
    wire [3:0] _7858;
    wire _7852;
    wire [3:0] _7859;
    wire [3:0] _319;
    reg [3:0] x_o31;
    wire [3:0] _7866;
    wire [3:0] f_tage6;
    wire [3:0] x_v31;
    wire _941;
    wire _942;
    wire _939;
    wire _943;
    wire _944;
    wire [3:0] _947;
    wire _936;
    wire _937;
    wire _935;
    wire _938;
    wire [3:0] _950;
    wire _932;
    wire _931;
    wire _933;
    wire _934;
    wire [3:0] _953;
    wire _928;
    wire _929;
    wire [3:0] _954;
    wire _926;
    wire [3:0] _955;
    wire [3:0] _922;
    wire [3:0] _919;
    wire [3:0] _916;
    reg [3:0] _7880;
    wire [3:0] _7872;
    wire _7869;
    wire [3:0] _7870;
    wire _7868;
    wire [3:0] _7873;
    wire _7867;
    wire [3:0] _7874;
    wire [3:0] _321;
    reg [3:0] x_o30;
    wire [3:0] _7881;
    wire [3:0] f_tage7;
    wire [3:0] x_v30;
    wire _902;
    wire _903;
    wire _900;
    wire _904;
    wire _914;
    wire [3:0] _917;
    wire _897;
    wire _898;
    wire _896;
    wire _899;
    wire [3:0] _920;
    wire _893;
    wire _892;
    wire _894;
    wire _895;
    wire [3:0] _923;
    wire _880;
    wire _881;
    wire [3:0] _924;
    wire [7:0] _876;
    reg [127:0] _7898;
    wire [127:0] _7894;
    wire [127:0] _7891;
    wire [127:0] _7892;
    reg [127:0] _857;
    wire [127:0] _858;
    wire _7887;
    wire _7885;
    wire _7888;
    wire [127:0] _7889;
    wire _7884;
    wire [127:0] _7890;
    wire _7883;
    wire [127:0] _7893;
    wire _7882;
    wire [127:0] _7895;
    wire [127:0] _323;
    reg [127:0] x_o6;
    wire [127:0] _7899;
    wire [127:0] x_v6;
    wire [7:0] _875;
    wire _873;
    wire _850;
    wire _874;
    wire [7:0] _877;
    wire _878;
    wire [3:0] _925;
    wire _956;
    wire [3:0] _957;
    wire _1020;
    wire [3:0] _1021;
    wire _1148;
    wire [3:0] _1149;
    reg [3:0] _1381;
    wire [3:0] f_adjage0;
    reg [3:0] _7712;
    wire [3:0] _7714;
    wire [15:0] _7939;
    wire _7935;
    wire [15:0] _7936;
    wire [15:0] _7932;
    wire _7928;
    wire _7929;
    wire [8:0] _911;
    wire _912;
    wire [5:0] _909;
    wire [5:0] _908;
    wire _910;
    reg [8:0] _7909;
    wire [8:0] _7900;
    wire [8:0] _7901;
    wire [8:0] _7903;
    wire [8:0] _325;
    reg [8:0] x_o21;
    wire [8:0] _7910;
    wire [8:0] x_v21;
    wire [2:0] _905;
    wire _907;
    reg f_tick;
    wire _7930;
    wire [15:0] _7933;
    reg [2:0] _7921;
    wire [2:0] _7912;
    wire [2:0] _7913;
    wire [2:0] _7915;
    wire [2:0] _327;
    reg [2:0] x_o48;
    wire [2:0] _7922;
    wire [2:0] f_ent_rst;
    wire [2:0] x_v48;
    wire _7925;
    wire [1:0] _887;
    wire _889;
    wire _890;
    wire _885;
    wire _330;
    wire _883;
    wire _886;
    wire f_pre_fix;
    wire _7926;
    wire [15:0] _7937;
    wire _7923;
    wire _7924;
    wire [15:0] _7940;
    wire [15:0] _7942;
    wire [15:0] _331;
    reg [15:0] x_o9;
    wire [15:0] _7949;
    wire [15:0] x_v9;
    wire [1:0] _1513;
    reg [15:0] _1514;
    wire _1516;
    wire _1633;
    wire [1:0] _826;
    wire [3:0] _827;
    wire [7:0] _828;
    reg [7:0] _7965;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7955;
    wire [7:0] _7956;
    wire [7:0] _7957;
    wire [7:0] f_watch;
    wire [7:0] _7952;
    wire [7:0] _7953;
    wire [7:0] _7958;
    wire _334;
    wire _7950;
    wire [7:0] _7959;
    reg [7:0] _7962;
    wire [7:0] _7966;
    wire [7:0] f_kept;
    wire [7:0] _829;
    wire [4:0] _816;
    wire [2:0] _813;
    wire [2:0] _815;
    wire [7:0] _817;
    reg [7:0] _820;
    wire [4:0] _808;
    wire [2:0] _805;
    wire f_chip_idle;
    wire [2:0] _807;
    wire [7:0] _809;
    reg [7:0] _812;
    wire [7:0] _821;
    wire [7:0] _822;
    wire [7:0] _803;
    reg [7:0] _801;
    reg [7:0] _727;
    wire [7:0] _802;
    wire [7:0] _804;
    wire [7:0] _823;
    wire [7:0] f_chg_now;
    reg [7:0] _7985;
    wire [7:0] _7974;
    wire [7:0] _7972;
    wire [7:0] _7975;
    wire _7969;
    wire [7:0] _7970;
    wire _7968;
    wire [7:0] _7976;
    wire _7967;
    wire [7:0] _7977;
    wire [7:0] _7979;
    wire [7:0] _337;
    reg [7:0] x_o7;
    wire [7:0] _7986;
    wire [7:0] f_changed;
    wire [7:0] x_v7;
    wire [7:0] _825;
    wire [7:0] f_changed_all;
    wire [7:0] _1507;
    wire _1509;
    wire _1510;
    wire [7:0] f_chgmask1;
    wire _1506;
    wire _1511;
    wire [7:0] _1500;
    wire [7:0] _1498;
    reg [4:0] _785;
    wire [6:0] _6088;
    wire _6087;
    wire [7:0] _6089;
    wire [7:0] _6086;
    wire [7:0] _6085;
    wire _6080;
    wire _6077;
    wire _6076;
    wire _6078;
    wire _6074;
    wire _6079;
    wire _6081;
    wire [8:0] _6082;
    wire [1:0] _6066;
    wire [3:0] _6067;
    wire [7:0] _6068;
    wire [7:0] _6059;
    wire [7:0] _6056;
    wire [7:0] _6055;
    wire [7:0] _6057;
    wire _6049;
    wire _6050;
    wire [1:0] _6051;
    wire [3:0] _6052;
    wire [7:0] _6053;
    wire [7:0] _6054;
    wire [2:0] _6048;
    reg [7:0] _6058;
    wire [7:0] f_cmp_b;
    wire [7:0] _6069;
    wire [8:0] _6070;
    wire [7:0] _6044;
    wire [7:0] _6043;
    wire _6041;
    wire _3917;
    wire _6040;
    wire _6042;
    wire [7:0] _6045;
    reg [7:0] _8015;
    wire [2:0] _8006;
    wire _8008;
    wire _8003;
    wire _8004;
    wire _8005;
    wire _8009;
    wire [7:0] _8010;
    wire [7:0] _8011;
    wire [7:0] _340;
    wire [7:0] _7998;
    wire [7:0] _342;
    wire _344;
    wire [7:0] _7999;
    wire [7:0] _7996;
    wire [1:0] _7993;
    wire [1:0] _7991;
    wire [1:0] _7990;
    wire [1:0] _7989;
    wire [1:0] _7988;
    reg [1:0] _7992;
    wire [1:0] _7994;
    reg [7:0] _8000;
    wire [7:0] _8001;
    wire _7987;
    wire [7:0] _8012;
    wire [7:0] _345;
    reg [7:0] x_o16;
    wire [7:0] _8016;
    wire [7:0] x_v16;
    wire _8023;
    wire _8025;
    wire _8027;
    wire _8029;
    wire _347;
    reg f_tb_ok;
    wire _6034;
    wire _6035;
    wire [1:0] _6036;
    wire [3:0] _6037;
    wire [7:0] _6038;
    wire _3274;
    wire _3223;
    wire _3224;
    wire _2358;
    wire _2353;
    wire _9309;
    wire _9310;
    wire _9311;
    wire [1:0] _9314;
    wire _9302;
    wire _9303;
    wire _9304;
    wire _9305;
    wire [1:0] _9307;
    wire [2:0] _9288;
    wire [2:0] _9285;
    wire _9281;
    wire _9279;
    wire _9280;
    wire _9282;
    wire [2:0] _9286;
    wire _9277;
    wire [2:0] _9289;
    wire _9290;
    wire [2:0] _9271;
    wire _9267;
    wire _9265;
    wire _9266;
    wire _9268;
    wire [2:0] _9272;
    wire _9263;
    wire [2:0] _9274;
    wire _9275;
    wire _9291;
    wire _9292;
    wire _9293;
    wire _9259;
    wire _9257;
    wire _9260;
    wire [15:0] _9252;
    wire _9253;
    wire _9250;
    wire _9254;
    wire _9248;
    wire _9246;
    wire _9247;
    wire _9249;
    wire _9255;
    wire _9261;
    wire _9294;
    wire [1:0] _9296;
    wire [1:0] _9298;
    wire [1:0] _9242;
    wire _9236;
    wire [1:0] _9238;
    wire [1:0] _9240;
    wire [1:0] _9243;
    wire [1:0] _9245;
    wire _2704;
    wire _2701;
    wire [13:0] _2692;
    wire [15:0] _2693;
    wire [14:0] _2689;
    wire [15:0] _2690;
    wire [15:0] _2694;
    wire [14:0] _2686;
    wire [15:0] _2687;
    wire _2684;
    wire [15:0] _2695;
    reg [15:0] _2698;
    wire _2699;
    wire _2683;
    wire _2700;
    wire _2702;
    wire _2705;
    wire _9228;
    wire _9226;
    wire _9224;
    wire _9225;
    wire _9227;
    wire _9229;
    wire _9222;
    wire _9223;
    wire _9230;
    wire _9231;
    wire _4264;
    wire _4265;
    wire [2:0] _349;
    wire [2:0] _9213;
    wire [2:0] _9214;
    wire [2:0] _9209;
    wire _9205;
    wire _9203;
    wire _9204;
    wire _9206;
    wire [2:0] _9210;
    wire _9201;
    wire [2:0] _9215;
    wire [2:0] _9216;
    wire [2:0] _9195;
    wire [2:0] _9196;
    wire [2:0] _9191;
    wire _9187;
    wire _9185;
    wire _9186;
    wire _9188;
    wire [2:0] _9192;
    wire _9183;
    wire [2:0] _9197;
    wire [2:0] _9198;
    wire _2814;
    wire _9180;
    wire _9173;
    wire _350;
    wire _3945;
    wire _3939;
    wire _3938;
    wire _3940;
    wire _3941;
    wire _3942;
    wire _3943;
    wire [4:0] _8971;
    wire [4:0] _8969;
    wire [4:0] _8972;
    wire _4365;
    wire _6989;
    wire _6986;
    wire _352;
    wire _6987;
    wire _8965;
    wire _4405;
    wire _4404;
    wire _4406;
    wire _4407;
    wire _4408;
    wire _4400;
    wire _4399;
    wire _4401;
    wire _4402;
    wire _4403;
    wire _4409;
    wire _4396;
    wire _4397;
    wire _3175;
    wire [2:0] _3169;
    wire _3164;
    wire g_tx_bit;
    wire _3165;
    wire _3166;
    wire _3167;
    wire [2:0] _3170;
    wire _3172;
    wire _3173;
    wire _3135;
    wire _3134;
    wire _3136;
    wire _3174;
    wire _3176;
    reg _3179;
    wire _3121;
    wire _3122;
    wire _3112;
    wire [5:0] _3103;
    wire _3104;
    wire _3105;
    wire [9:0] _3100;
    wire [9:0] _3099;
    wire _3101;
    wire _3102;
    wire _3106;
    wire _3083;
    wire _8953;
    wire _8954;
    wire _8955;
    wire [1:0] _8958;
    wire _8946;
    wire _8947;
    wire _8948;
    wire _8949;
    wire [1:0] _8951;
    wire [2:0] _8932;
    wire [2:0] _8929;
    wire _8925;
    wire _8923;
    wire _8924;
    wire _8926;
    wire [2:0] _8930;
    wire _8921;
    wire [2:0] _8933;
    wire _8934;
    wire [2:0] _8915;
    wire _8911;
    wire _8909;
    wire _8910;
    wire _8912;
    wire [2:0] _8916;
    wire _8907;
    wire [2:0] _8918;
    wire _8919;
    wire _8935;
    wire _8936;
    wire _8937;
    wire _8903;
    wire _8901;
    wire _8904;
    wire [15:0] _8896;
    wire _8897;
    wire _8894;
    wire _8898;
    wire _8892;
    wire _8890;
    wire _8891;
    wire _8893;
    wire _8899;
    wire _8905;
    wire _8938;
    wire [1:0] _8940;
    wire [1:0] _8942;
    wire [1:0] _8886;
    wire _8880;
    wire [1:0] _8882;
    wire [1:0] _8884;
    wire [1:0] _8887;
    wire _8060;
    wire _8061;
    wire _353;
    reg _8032;
    wire _8073;
    wire _8071;
    wire _8072;
    reg _8074;
    wire _8075;
    wire _8076;
    wire _8068;
    wire _8065;
    wire _8062;
    wire _8063;
    wire _8066;
    wire _8067;
    wire _8069;
    wire _8077;
    wire _8079;
    wire _8081;
    wire _8083;
    wire _8085;
    wire _354;
    reg f_lane1_out;
    wire _4302;
    wire _4303;
    wire _3035;
    wire _3032;
    wire [13:0] _3023;
    wire [15:0] _3024;
    wire [14:0] _3020;
    wire [15:0] _3021;
    wire [15:0] _3025;
    wire [14:0] _3017;
    wire [15:0] _3018;
    wire _3015;
    wire [15:0] _3026;
    reg [15:0] _3029;
    wire _3030;
    wire _3014;
    wire _3031;
    wire _3033;
    wire _3036;
    wire _8872;
    wire _8870;
    wire _8868;
    wire _8869;
    wire _8871;
    wire _8873;
    wire _8866;
    wire _8867;
    wire _8874;
    wire _8875;
    wire _4336;
    wire _4337;
    wire [2:0] _356;
    wire [2:0] _8857;
    wire [2:0] _8858;
    wire [2:0] _8853;
    wire _8849;
    wire _8847;
    wire _8848;
    wire _8850;
    wire [2:0] _8854;
    wire _8845;
    wire [2:0] _8859;
    wire [2:0] _8860;
    wire [2:0] _8839;
    wire [2:0] _8840;
    wire [2:0] _8835;
    wire _8088;
    wire _8086;
    wire _8087;
    wire _8089;
    wire _8091;
    wire _357;
    reg g_last;
    wire _4334;
    wire _4331;
    wire _4335;
    wire _8056;
    wire _8055;
    wire _8054;
    wire _8053;
    wire _8052;
    wire _8051;
    wire _8050;
    wire _8046;
    wire _8045;
    wire _8044;
    wire _8043;
    wire _8042;
    wire _8041;
    wire _8040;
    wire _8039;
    wire [7:0] _8047;
    wire [7:0] _8048;
    wire _8049;
    reg _8057;
    wire _359;
    wire [31:0] _361;
    wire [30:0] _8127;
    wire [31:0] _8129;
    wire _8120;
    wire _8121;
    wire [31:0] _8123;
    wire [30:0] _8117;
    wire [31:0] _8119;
    wire [31:0] _8124;
    wire [5:0] _8113;
    wire _8114;
    wire _8115;
    wire [9:0] _8108;
    wire _8110;
    wire _8111;
    wire _8107;
    wire _8112;
    wire _8116;
    wire [31:0] _8125;
    wire [31:0] _8126;
    wire [31:0] _8130;
    wire [31:0] _8131;
    wire [31:0] _8132;
    wire [31:0] _363;
    wire _8098;
    wire _8099;
    wire [31:0] _8101;
    wire [30:0] _8095;
    wire [31:0] _8097;
    wire [31:0] _8102;
    wire [30:0] _8092;
    wire [31:0] _8094;
    wire [31:0] _8103;
    wire [31:0] _8104;
    wire [31:0] _8105;
    wire [31:0] _8106;
    wire [31:0] _8133;
    wire [31:0] _8134;
    wire [31:0] _8136;
    wire [31:0] _364;
    reg [31:0] g_crc;
    wire _7359;
    wire _7360;
    wire _8058;
    wire _8059;
    wire _8831;
    wire _8829;
    wire _8830;
    wire _8832;
    wire [2:0] _8836;
    wire _8827;
    wire [2:0] _8841;
    wire [2:0] _8842;
    wire _3065;
    wire _3064;
    wire _3063;
    wire _3062;
    wire _3061;
    wire _3060;
    wire _3059;
    wire _6647;
    wire _6640;
    wire _8137;
    wire _6633;
    wire _6634;
    wire _6635;
    wire _8139;
    wire _365;
    reg g_ck_slot;
    wire _6638;
    wire _367;
    wire _6636;
    wire _6637;
    wire _6639;
    wire _6641;
    wire _6645;
    wire _6646;
    wire f_strobe1;
    wire _6669;
    wire _6662;
    wire _8481;
    wire _8170;
    wire _8171;
    wire _368;
    reg _8142;
    wire _8468;
    wire _8466;
    wire _8467;
    wire _8174;
    wire _8172;
    wire _8173;
    wire _8175;
    wire _8177;
    wire _369;
    reg g_last_0;
    wire _4262;
    wire _4259;
    wire _4263;
    wire _8166;
    wire _8165;
    wire _8164;
    wire _8163;
    wire _8162;
    wire _8161;
    wire _8160;
    wire _8156;
    wire _8155;
    wire _8154;
    wire _8153;
    wire _8152;
    wire _8151;
    wire _8150;
    wire _8209;
    wire _8211;
    wire _8213;
    wire _370;
    reg _2357;
    wire [7:0] _8217;
    wire [7:0] _371;
    reg [7:0] _8216;
    wire [7:0] _372;
    wire _7085;
    wire _7086;
    reg [8:0] _7087;
    wire _7079;
    wire _7080;
    reg [8:0] _7081;
    wire _7073;
    wire _7074;
    reg [8:0] _7075;
    wire _7067;
    wire _7068;
    reg [8:0] _7069;
    wire _7061;
    wire _7062;
    reg [8:0] _7063;
    wire _7055;
    wire _7056;
    reg [8:0] _7057;
    wire _7049;
    wire _7050;
    reg [8:0] _7051;
    wire _7043;
    wire _7044;
    reg [8:0] _7045;
    wire _7037;
    wire _7038;
    reg [8:0] _7039;
    wire _7031;
    wire _7032;
    reg [8:0] _7033;
    wire _7025;
    wire _7026;
    reg [8:0] _7027;
    wire _7019;
    wire _7020;
    reg [8:0] _7021;
    wire _7013;
    wire _7014;
    reg [8:0] _7015;
    wire _7007;
    wire _7008;
    reg [8:0] _7009;
    wire _7001;
    wire _7002;
    reg [8:0] _7003;
    wire [3:0] _8219;
    wire [3:0] _8220;
    wire [3:0] _373;
    reg [3:0] _6993;
    wire _6995;
    wire _6996;
    wire _8227;
    wire [7:0] _8228;
    wire [7:0] _8226;
    wire [7:0] _8229;
    wire [7:0] _374;
    reg [7:0] _8225;
    wire [6:0] _8311;
    wire [7:0] _8312;
    wire [6:0] _8309;
    wire [7:0] _8310;
    wire _376;
    wire [7:0] _8313;
    wire [7:0] _8314;
    wire [7:0] _8315;
    wire [7:0] _8316;
    wire [7:0] _8317;
    wire [7:0] _4190;
    wire [7:0] _4189;
    wire [7:0] _4188;
    wire [7:0] _4187;
    wire [7:0] _4186;
    wire [7:0] _4185;
    wire [7:0] _4184;
    wire [7:0] _4183;
    wire [7:0] _4182;
    wire [7:0] _4181;
    wire [7:0] _4180;
    wire [7:0] _4179;
    wire [7:0] _4178;
    wire [7:0] _4177;
    wire [7:0] _4176;
    wire [127:0] _378;
    wire [7:0] _4175;
    wire [11:0] _2487;
    wire [11:0] _8230;
    wire [11:0] _8231;
    wire [11:0] _379;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2488;
    wire [11:0] _2481;
    wire [11:0] _8232;
    wire [11:0] _8233;
    wire [11:0] _380;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2482;
    wire [11:0] _8234;
    wire [11:0] _381;
    reg [11:0] f_tb_wa;
    wire [11:0] _2476;
    wire _3240;
    wire [11:0] _383;
    wire [12:0] _3233;
    wire _3234;
    wire _3235;
    wire _385;
    wire _8235;
    wire _386;
    reg _3268;
    wire _8236;
    wire _8237;
    wire _387;
    reg _4168;
    wire _3260;
    wire _3258;
    wire _3259;
    wire _3261;
    wire f_pkt_gh;
    wire _8244;
    wire _8246;
    wire _8248;
    wire _388;
    reg f_pkt_host_v;
    wire _8249;
    wire _389;
    wire _3236;
    wire _3237;
    wire _3238;
    wire _391;
    wire _3239;
    wire _3241;
    wire [11:0] _8250;
    wire [11:0] _392;
    reg [11:0] _2441;
    wire _8271;
    wire _8273;
    wire _8275;
    wire _8258;
    wire _8260;
    wire _8262;
    wire _393;
    reg f_tb_moved;
    wire _8255;
    wire _8267;
    wire f_cmp_fire;
    wire _8251;
    wire f_cmp_ask;
    wire _8277;
    wire _8279;
    wire _8280;
    wire _395;
    reg f_tb_rv;
    wire _8295;
    wire f_tb_wr;
    wire _3219;
    wire _3227;
    wire _2466;
    wire _2467;
    wire _2463;
    wire _2464;
    wire _2460;
    wire _2461;
    wire _2457;
    wire _2458;
    wire _2454;
    wire _2455;
    wire _2451;
    wire _2452;
    wire [3:0] _397;
    wire _2448;
    wire _2449;
    wire [10:0] _2469;
    wire [10:0] _2445;
    wire [2:0] _8289;
    wire [10:0] _8290;
    wire [2:0] _8283;
    wire [10:0] _8284;
    wire [10:0] _8281;
    wire [10:0] _8282;
    wire [10:0] _8285;
    wire [10:0] _8287;
    wire [10:0] _8288;
    wire [10:0] _8291;
    wire [10:0] _8293;
    wire [10:0] _398;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2470;
    wire [11:0] _2471;
    wire [7:0] _400;
    wire [11:0] _2443;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3215;
    wire _3216;
    wire _3217;
    wire _402;
    wire _3213;
    wire _3212;
    wire _3214;
    wire _3218;
    wire f_tb_acc;
    wire _8297;
    wire _8299;
    wire _403;
    reg f_tb_wv;
    wire _2438;
    wire [11:0] _2477;
    wire [11:0] _2483;
    wire [11:0] _2489;
    wire [3:0] _8300;
    wire [3:0] _404;
    reg [3:0] _4174;
    reg [7:0] _4191;
    wire [7:0] _8304;
    wire [7:0] _405;
    reg [7:0] _8303;
    wire [7:0] _406;
    wire _8033;
    wire _8034;
    wire [7:0] _8035;
    wire [7:0] _8037;
    wire [7:0] _8038;
    wire [7:0] _8305;
    wire [7:0] _8306;
    wire [7:0] _8307;
    wire [7:0] _8308;
    wire [7:0] _8318;
    wire [7:0] _407;
    reg [7:0] g_byte;
    wire [7:0] _8389;
    wire [7:0] _8326;
    wire [7:0] _8324;
    wire [7:0] _8327;
    wire [7:0] _8328;
    wire [7:0] _408;
    reg [7:0] _8323;
    wire _6969;
    wire [7:0] _6971;
    wire _6967;
    wire [7:0] _6968;
    wire [7:0] _6972;
    wire [1:0] _6962;
    wire [7:0] _6964;
    wire [1:0] _6960;
    wire [7:0] _6961;
    wire [7:0] _6965;
    wire [2:0] _6955;
    wire [7:0] _6957;
    wire [2:0] _6953;
    wire [7:0] _6954;
    wire [7:0] _6958;
    wire [3:0] _6948;
    wire [7:0] _6950;
    wire [3:0] _6946;
    wire [7:0] _6947;
    wire [7:0] _6951;
    wire [4:0] _6941;
    wire [7:0] _6943;
    wire [4:0] _6939;
    wire [7:0] _6940;
    wire [7:0] _6944;
    wire [5:0] _6934;
    wire [7:0] _6936;
    wire [5:0] _6932;
    wire [7:0] _6933;
    wire [7:0] _6937;
    wire [6:0] _6927;
    wire [7:0] _6929;
    wire [6:0] _6925;
    wire [7:0] _6926;
    wire [7:0] _6930;
    reg _8343;
    wire _8332;
    wire _8334;
    wire _8330;
    wire _8336;
    wire _8337;
    wire _409;
    reg x_o15;
    wire _8344;
    wire f_rx_msb;
    wire x_v15;
    wire [7:0] _6923;
    wire [2:0] _6921;
    wire [2:0] _6922;
    reg [7:0] _6973;
    wire [7:0] _6974;
    reg [7:0] f_eng_d;
    wire _8325;
    wire _8384;
    wire _8319;
    wire _8320;
    wire _8382;
    reg [3:0] _8371;
    wire [3:0] _8360;
    wire [4:0] _8356;
    wire [4:0] _8355;
    wire [4:0] _8354;
    reg [4:0] _8357;
    wire [4:0] _8352;
    wire [4:0] _8358;
    wire _8359;
    wire [3:0] _8362;
    wire _8348;
    wire [3:0] _8350;
    wire _8346;
    wire [3:0] _8363;
    wire _8345;
    wire [3:0] _8364;
    wire [3:0] _8365;
    wire [3:0] _411;
    reg [3:0] x_o14;
    wire [3:0] _8372;
    wire [3:0] f_rx_n;
    wire [3:0] x_v14;
    wire _3735;
    wire _3736;
    wire _3731;
    wire _3730;
    wire f_partial;
    wire _3733;
    wire _3737;
    wire _3728;
    wire _3726;
    wire _3727;
    wire _3729;
    wire _3738;
    wire _4447;
    reg f_eng_push;
    wire _4456;
    wire _4453;
    wire _4454;
    wire _4452;
    wire _4455;
    wire _4457;
    wire _8385;
    wire _1227;
    wire _1228;
    wire _1229;
    wire _1230;
    reg _8379;
    wire _414;
    reg _8375;
    wire _415;
    wire _8376;
    wire _8380;
    wire _416;
    wire _8387;
    wire _417;
    reg f_eng_wait;
    wire [7:0] _8388;
    wire [7:0] _8390;
    wire [7:0] _8391;
    wire [7:0] _418;
    wire [7:0] _419;
    wire [8:0] _6982;
    wire [7:0] _421;
    wire _423;
    wire [8:0] _6981;
    wire [8:0] _6983;
    reg [8:0] _6997;
    wire [3:0] _8396;
    wire _8393;
    wire _4962;
    wire _4963;
    wire _4964;
    wire _4965;
    wire _4955;
    wire _4956;
    wire _4957;
    wire _4958;
    wire _4966;
    wire _1219;
    wire _1220;
    wire _1221;
    wire _1222;
    wire _4939;
    wire _3699;
    wire [1:0] _3694;
    wire [1:0] f_a_tx_op;
    wire _3697;
    wire _3700;
    wire _4938;
    wire _4940;
    wire _4941;
    wire _8392;
    wire _424;
    wire _8394;
    wire [3:0] _8397;
    wire [3:0] _425;
    reg [3:0] _6980;
    reg [8:0] _7088;
    wire [7:0] _7089;
    wire _8143;
    wire _8144;
    wire [7:0] _8145;
    wire [7:0] _8147;
    wire [6:0] _8404;
    wire [7:0] _8405;
    wire [6:0] _8402;
    wire [7:0] _8403;
    wire [7:0] _8406;
    wire [7:0] _8407;
    wire [7:0] _8408;
    wire [7:0] _8409;
    wire [7:0] _8410;
    wire [7:0] _8398;
    wire [7:0] _8399;
    wire [7:0] _8400;
    wire [7:0] _8401;
    wire [7:0] _8411;
    wire [7:0] _426;
    reg [7:0] g_byte_0;
    wire [7:0] _8148;
    wire _8149;
    wire [7:0] _8157;
    wire _428;
    wire [7:0] _8158;
    wire _8159;
    reg _8167;
    wire _430;
    wire [31:0] _432;
    wire [30:0] _8447;
    wire [31:0] _8449;
    wire _8440;
    wire _8441;
    wire [31:0] _8443;
    wire [30:0] _8437;
    wire [31:0] _8439;
    wire [31:0] _8444;
    wire [5:0] _8433;
    wire _8434;
    wire _8435;
    wire [9:0] _8428;
    wire _8430;
    wire _8431;
    wire _8427;
    wire _8432;
    wire _8436;
    wire [31:0] _8445;
    wire [31:0] _8446;
    wire [31:0] _8450;
    wire [31:0] _8451;
    wire [31:0] _8452;
    wire [31:0] _434;
    wire _8418;
    wire _8419;
    wire [31:0] _8421;
    wire [30:0] _8415;
    wire [31:0] _8417;
    wire [31:0] _8422;
    wire [30:0] _8412;
    wire [31:0] _8414;
    wire [31:0] _8423;
    wire [31:0] _8424;
    wire [31:0] _8425;
    wire [31:0] _8426;
    wire [31:0] _8453;
    wire [31:0] _8454;
    wire [31:0] _8456;
    wire [31:0] _435;
    reg [31:0] g_crc_0;
    wire _7441;
    wire _7442;
    wire _8168;
    wire _8169;
    reg _8469;
    wire _8470;
    wire _8471;
    wire _2737;
    wire _2736;
    wire _2735;
    wire _2734;
    wire _2733;
    wire _2732;
    wire _2731;
    wire _2730;
    wire [2:0] _437;
    reg f_samp0;
    wire _2724;
    wire _2725;
    reg _2721;
    wire _2722;
    wire _2714;
    wire _2713;
    wire _2712;
    wire _2711;
    wire _2710;
    wire _2709;
    wire _2708;
    wire _2707;
    wire [2:0] _439;
    reg _2715;
    reg _2718;
    wire _2723;
    wire _441;
    wire _2726;
    wire _2739;
    wire _2821;
    wire _2818;
    wire _2817;
    wire _2819;
    wire _2822;
    wire _2823;
    wire _2816;
    wire _2824;
    wire _2825;
    wire _8463;
    wire _8460;
    wire _8457;
    wire _8458;
    wire _8461;
    wire _8462;
    wire _8464;
    wire _8472;
    wire _8474;
    wire _8476;
    wire _8478;
    wire _8480;
    wire _442;
    reg f_lane0_out;
    wire _4230;
    wire _4231;
    wire _4224;
    wire _4225;
    wire _4221;
    wire _444;
    wire _4218;
    wire _4219;
    wire _4220;
    wire _4222;
    wire _4226;
    wire _4227;
    wire _4232;
    wire _6655;
    wire _6656;
    wire _6657;
    wire _8483;
    wire _445;
    reg g_ck_slot_0;
    wire _6660;
    wire _447;
    wire _6658;
    wire _6659;
    wire _6661;
    wire _6663;
    wire _6667;
    wire _6668;
    wire f_strobe0;
    wire _8484;
    wire _448;
    wire [6:0] _8538;
    wire [7:0] _8539;
    wire _8532;
    wire _8527;
    wire _8528;
    wire _8529;
    wire _8530;
    wire _8533;
    wire _8534;
    wire _8535;
    wire _8523;
    wire _8518;
    wire _8519;
    wire _8520;
    wire _8521;
    wire _8524;
    wire _8525;
    wire _8526;
    wire _8536;
    wire _8509;
    wire _8510;
    wire _8511;
    wire _8512;
    wire _8513;
    wire _8514;
    wire _8515;
    wire _8506;
    wire _8501;
    wire _8502;
    wire _8503;
    wire _8504;
    wire _8507;
    wire _8508;
    wire _8516;
    wire _8493;
    wire _8494;
    wire _8495;
    wire _8496;
    wire _8497;
    wire _8498;
    wire _8499;
    wire _8490;
    wire _8485;
    wire _8486;
    wire _8487;
    wire _8488;
    wire _8491;
    wire _8492;
    wire _8500;
    wire _8517;
    wire _8537;
    wire _449;
    wire [7:0] _8541;
    wire [7:0] _450;
    reg [7:0] f_strobes;
    wire _3058;
    wire [2:0] _452;
    reg f_samp1;
    wire _3055;
    wire _3056;
    reg _3052;
    wire _3053;
    wire _3045;
    wire _3044;
    wire _3043;
    wire _3042;
    wire _3041;
    wire _3040;
    wire _3039;
    wire _3038;
    wire [2:0] _454;
    reg _3046;
    reg _3049;
    wire _3054;
    wire _456;
    wire _3057;
    wire _3067;
    wire _3149;
    wire _3146;
    wire _3145;
    wire _3147;
    wire _3150;
    wire _3151;
    wire _3144;
    wire _3152;
    wire _3153;
    wire _3142;
    wire _8824;
    wire _2421;
    wire _2422;
    wire [12:0] _2416;
    wire [11:0] _458;
    wire [12:0] _2415;
    wire [12:0] f_pkt_addr1;
    wire _2418;
    wire _2419;
    wire [11:0] _460;
    wire [11:0] _8559;
    wire [11:0] _8560;
    wire [11:0] _8557;
    wire _8555;
    wire [11:0] _8558;
    wire _2425;
    wire _2429;
    wire f_pkt_wr1;
    wire _8543;
    wire _8545;
    wire _8547;
    wire _461;
    reg f_pkt_wv1;
    wire _3183;
    wire _3185;
    wire _3181;
    wire f_pkt_push1;
    wire _3186;
    wire f_pkt_acc1;
    wire [11:0] _8561;
    wire [11:0] _8563;
    wire [11:0] _462;
    reg [11:0] _2413;
    wire _2414;
    wire _2420;
    wire _2423;
    wire _2409;
    wire _2404;
    wire _2399;
    wire _8589;
    wire _8591;
    wire _463;
    reg _2393;
    wire _2389;
    wire _2390;
    wire _2394;
    wire _2400;
    wire _2405;
    wire _2410;
    wire f_pkt_tx_req1;
    wire _2430;
    wire _8611;
    wire [7:0] _2370;
    wire _8596;
    wire [7:0] _465;
    wire _8594;
    wire _8597;
    wire [7:0] _8599;
    wire _8592;
    wire [7:0] _8600;
    wire [7:0] _466;
    reg [7:0] _2372;
    wire [12:0] _2374;
    wire _2375;
    wire _2376;
    wire [12:0] _2365;
    wire [11:0] _468;
    wire [12:0] _2364;
    wire [12:0] f_pkt_addr0;
    wire _2367;
    wire _2368;
    wire [11:0] _470;
    wire [11:0] _8606;
    wire [11:0] _8603;
    wire _8601;
    wire [11:0] _8604;
    wire [11:0] _8607;
    wire [11:0] _8609;
    wire [11:0] _471;
    reg [11:0] _2362;
    wire _2363;
    wire _2369;
    wire _2377;
    wire _2384;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _2855;
    wire _2857;
    wire _2853;
    wire f_pkt_push0;
    wire _2858;
    wire f_pkt_acc0;
    wire _8613;
    wire _473;
    wire _475;
    wire _477;
    wire _8239;
    wire _8240;
    wire _8241;
    wire _479;
    wire _8238;
    wire f_spec_we;
    wire _8615;
    wire _480;
    reg f_pkt_wv0;
    wire _2379;
    wire _2383;
    wire _2386;
    wire _2387;
    wire _2388;
    wire f_pkt_g1;
    wire _8616;
    wire _8618;
    wire _8620;
    wire _481;
    reg _2408;
    wire _8817;
    wire _482;
    wire _3993;
    wire _3987;
    wire _3986;
    wire _3988;
    wire _3989;
    wire _3990;
    wire _3991;
    wire _3992;
    wire _3984;
    wire _3985;
    wire _3994;
    wire _4960;
    wire [2:0] _8628;
    wire [2:0] _8629;
    wire [2:0] _8630;
    wire [2:0] _8631;
    wire [2:0] _8632;
    wire [2:0] _8622;
    wire [2:0] _8623;
    wire [2:0] _8624;
    wire [2:0] _8625;
    wire [2:0] _8626;
    wire [2:0] _8633;
    wire [2:0] _8635;
    wire [2:0] _483;
    reg [2:0] g_bitpos;
    wire _3981;
    wire [7:0] _8651;
    wire [7:0] _8652;
    wire [7:0] _484;
    reg [7:0] g_lim;
    wire [15:0] _3095;
    wire [15:0] _486;
    wire [3:0] _8643;
    wire [3:0] _488;
    wire _8644;
    wire [3:0] _8645;
    wire [7:0] _8647;
    wire [5:0] _490;
    wire [7:0] _8641;
    wire [7:0] _8648;
    wire [15:0] _8649;
    wire _8650;
    wire _8673;
    wire [5:0] _492;
    wire [5:0] _8659;
    wire _8660;
    wire [9:0] _8655;
    wire _8657;
    wire _8653;
    wire _494;
    wire _8654;
    wire _8658;
    wire _8661;
    wire _8663;
    wire _8664;
    wire _8665;
    wire _8666;
    wire _8667;
    wire _8669;
    wire _8671;
    wire _495;
    reg g_len_cap;
    wire _8674;
    wire _8676;
    wire _496;
    reg g_len_known;
    wire [15:0] _3096;
    wire [15:0] _8806;
    wire [15:0] _8807;
    wire [15:0] _8808;
    wire [15:0] _8809;
    wire [15:0] _8800;
    wire [15:0] _8801;
    wire [15:0] _8802;
    wire [5:0] _498;
    wire [5:0] _8791;
    wire _7353;
    wire _500;
    wire _8775;
    wire [15:0] _502;
    wire [15:0] _504;
    wire _8678;
    wire _8679;
    wire _8680;
    wire _8682;
    wire _505;
    reg g_prev;
    wire _4328;
    wire _8684;
    wire _8685;
    wire _506;
    reg _4324;
    wire _4320;
    wire _2986;
    wire [17:0] _2981;
    wire [18:0] _2977;
    wire [18:0] _2975;
    reg [18:0] _2978;
    wire _2979;
    wire _2980;
    wire [18:0] _2982;
    wire [17:0] _2973;
    wire _2971;
    wire _2972;
    wire [18:0] _2974;
    wire _2983;
    wire [17:0] _2968;
    wire _2963;
    wire _2962;
    wire _2964;
    wire [16:0] _2958;
    wire _2951;
    wire [1:0] _2952;
    wire [3:0] _2953;
    wire [7:0] _2954;
    wire [15:0] _2955;
    wire [16:0] _2956;
    wire [16:0] _2949;
    wire [16:0] _2957;
    wire _2942;
    wire _8754;
    wire _8751;
    wire _8752;
    wire _8753;
    wire _3009;
    wire _3010;
    wire [15:0] _2948;
    wire [15:0] _8736;
    wire [15:0] _8737;
    wire [15:0] _8738;
    wire [15:0] _8740;
    wire [15:0] _8741;
    wire [15:0] _8743;
    wire _8719;
    wire [16:0] _8711;
    reg [16:0] _8714;
    wire [16:0] _8706;
    wire [16:0] _8705;
    wire [16:0] _8707;
    reg [16:0] _8710;
    wire [7:0] _508;
    wire [8:0] _8723;
    wire [7:0] _8725;
    wire [7:0] _8726;
    wire [7:0] _8727;
    wire [7:0] _8729;
    wire [7:0] _509;
    reg [7:0] _8694;
    wire [8:0] _8722;
    wire [8:0] _8724;
    wire _8730;
    wire _8731;
    wire _8732;
    wire _8734;
    wire _510;
    reg g_extra;
    wire [16:0] _8715;
    wire [16:0] _8701;
    wire _8716;
    wire _3012;
    wire _3013;
    wire _8699;
    wire _3006;
    wire _3005;
    wire _3007;
    wire _8698;
    wire _8700;
    wire _8717;
    wire _2906;
    wire _2907;
    wire _2908;
    wire _8720;
    wire _8696;
    wire _8695;
    wire _8697;
    wire _8721;
    wire [15:0] _8745;
    wire _8690;
    wire _8687;
    wire _8686;
    wire _8688;
    wire _8689;
    wire _8691;
    wire [15:0] _8746;
    wire [15:0] _8748;
    wire [15:0] _511;
    reg [15:0] g_ph;
    wire _3008;
    wire _2936;
    wire _2935;
    wire _2934;
    wire _2933;
    wire _2932;
    wire _2931;
    wire _2930;
    wire _2929;
    reg _2937;
    reg _2940;
    wire _2941;
    wire _2960;
    wire _2961;
    wire _3011;
    wire [17:0] _3002;
    wire _3000;
    wire _3001;
    wire [18:0] _3003;
    wire [17:0] _2998;
    wire [14:0] _2989;
    wire [15:0] _2990;
    reg [15:0] _2993;
    wire [18:0] _2995;
    wire _2996;
    wire _2997;
    wire [18:0] _2999;
    wire _3004;
    wire _8749;
    wire _8750;
    wire _8755;
    wire _8756;
    wire _8758;
    wire _512;
    reg g_hoff;
    wire _2943;
    wire [16:0] _2959;
    wire [18:0] _2965;
    wire _2966;
    wire _2967;
    wire [18:0] _2969;
    wire [17:0] _2924;
    wire [18:0] _2917;
    wire [15:0] _514;
    wire [14:0] _2913;
    wire [18:0] _2915;
    wire [18:0] _2918;
    reg [18:0] _2921;
    wire _2922;
    wire _2923;
    wire [18:0] _2925;
    wire _2970;
    wire _2984;
    wire _1311;
    wire _2910;
    wire _2909;
    wire _2911;
    wire _2985;
    wire _2987;
    wire _8683;
    wire _8760;
    wire _8762;
    wire _8764;
    wire _515;
    reg _4318;
    wire _4314;
    wire _4315;
    wire _4319;
    wire _4321;
    wire _4325;
    wire _4313;
    wire _4329;
    wire [15:0] _8765;
    wire [15:0] _8766;
    wire [15:0] _8767;
    wire [15:0] _8769;
    wire [15:0] _516;
    reg [15:0] g_sr;
    wire [14:0] _7321;
    wire [15:0] _7322;
    wire [15:0] _7323;
    wire [15:0] _7324;
    wire _7326;
    wire _518;
    wire _7316;
    wire _7317;
    wire _7327;
    wire _8771;
    wire _8772;
    wire _8773;
    wire _8774;
    wire _8776;
    wire _519;
    reg g_hunt;
    wire _7351;
    wire _7350;
    wire _7352;
    wire _7354;
    wire _7355;
    wire [5:0] _8792;
    wire _3078;
    wire [5:0] _8793;
    wire [5:0] _8794;
    wire [5:0] _8785;
    wire [5:0] _8786;
    wire [5:0] _8787;
    wire [5:0] _8788;
    wire [5:0] _8789;
    wire [5:0] _8795;
    wire [5:0] _8796;
    wire [5:0] _8798;
    wire [5:0] _520;
    reg [5:0] g_left;
    wire _3160;
    wire _3161;
    wire _3155;
    wire _3162;
    wire [15:0] _8803;
    wire [15:0] _8804;
    wire [15:0] _8810;
    wire [15:0] _8812;
    wire [15:0] _521;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3978;
    wire _3979;
    wire _3982;
    wire _4959;
    wire _4961;
    wire _8813;
    wire _8814;
    wire _8815;
    wire _8819;
    wire _8553;
    wire _8548;
    wire _8549;
    wire _8550;
    wire _8551;
    wire _8554;
    wire _8821;
    wire _8579;
    wire _8580;
    wire _8581;
    wire _8582;
    wire _8583;
    wire _8584;
    wire _8585;
    wire _8576;
    wire _8571;
    wire _8572;
    wire _8573;
    wire _8574;
    wire _8577;
    wire _8578;
    wire _8586;
    wire _8569;
    wire _8564;
    wire _8565;
    wire _8566;
    wire _8567;
    wire _8570;
    wire _8587;
    wire _8823;
    wire _522;
    reg _2403;
    wire _8825;
    wire _523;
    wire _3137;
    wire _525;
    wire _3138;
    wire _2396;
    wire _3139;
    wire _3140;
    wire _3141;
    wire _3143;
    wire _3154;
    wire [2:0] _8843;
    wire [2:0] _8861;
    wire [2:0] _8863;
    wire [2:0] _526;
    reg [2:0] g_run;
    wire _3076;
    wire [1:0] _528;
    wire _3071;
    wire _3072;
    wire _3077;
    wire _4338;
    wire _8876;
    wire _8865;
    wire _8877;
    wire _8879;
    wire _529;
    reg g_slip;
    wire _2898;
    wire _2895;
    reg _2892;
    wire _2885;
    wire _2884;
    wire _2883;
    wire _2882;
    wire _2881;
    wire _2880;
    wire _2879;
    wire [7:0] _2875;
    wire [7:0] _2876;
    wire _2870;
    wire _2871;
    wire [7:0] _2872;
    wire [7:0] _2873;
    wire [7:0] _2874;
    wire [7:0] _2877;
    wire _2878;
    wire [2:0] _531;
    reg _2886;
    reg _2889;
    wire _2893;
    wire _2894;
    wire _2896;
    wire _2899;
    wire _2900;
    wire _2904;
    wire _2905;
    wire _3037;
    wire _533;
    wire _2868;
    wire _2869;
    wire _3068;
    wire [1:0] _535;
    wire _4296;
    wire _4297;
    wire _537;
    wire _4293;
    wire _539;
    wire _541;
    wire _4290;
    wire _4291;
    wire _4292;
    wire _4294;
    wire _4298;
    wire _4299;
    wire _4304;
    wire [1:0] _8889;
    wire [1:0] _8943;
    wire _3132;
    wire _3127;
    wire _3128;
    wire _3129;
    wire _3130;
    wire _3133;
    wire [1:0] _8945;
    wire _8782;
    wire _8777;
    wire _8778;
    wire _8779;
    wire _8780;
    wire _8783;
    wire [1:0] _8952;
    wire _3119;
    wire _3114;
    wire _3115;
    wire _3116;
    wire _3117;
    wire _3120;
    wire [1:0] _8959;
    wire _4282;
    wire _4283;
    wire _4284;
    wire _4285;
    wire _4286;
    wire _4287;
    wire _4288;
    wire _4279;
    wire _4274;
    wire _4275;
    wire _4276;
    wire _4277;
    wire _4280;
    wire _4281;
    wire _4289;
    wire [1:0] _8961;
    wire [1:0] _542;
    reg [1:0] g_mode;
    wire _2398;
    wire _2867;
    wire _3069;
    wire _3079;
    wire _3084;
    wire _3098;
    wire _3107;
    wire g_rx_push;
    wire _3123;
    reg g_push_r;
    wire _3180;
    wire _4398;
    wire _4410;
    wire _8221;
    wire _8222;
    wire _8963;
    wire _8966;
    wire _543;
    reg _4395;
    wire _4413;
    wire _4412;
    wire _4414;
    wire _4358;
    wire _4357;
    wire _4359;
    wire _4360;
    wire _4361;
    wire _4353;
    wire _4352;
    wire _4354;
    wire _4355;
    wire _4356;
    wire _4362;
    wire _4349;
    wire _4350;
    wire _2847;
    wire [2:0] _2841;
    wire _2836;
    wire g_tx_bit_0;
    wire _2837;
    wire _2838;
    wire _2839;
    wire [2:0] _2842;
    wire _2844;
    wire _2845;
    wire _2807;
    wire _2806;
    wire _2808;
    wire _2846;
    wire _2848;
    reg _2851;
    wire _2793;
    wire _2794;
    wire _2784;
    wire g_rx_push_0;
    wire _2795;
    reg g_push_r_0;
    wire _2852;
    wire _4351;
    wire _4363;
    wire _7617;
    wire _545;
    wire _7618;
    wire _546;
    wire _6988;
    wire _6990;
    wire _8967;
    wire [4:0] _8973;
    reg [4:0] _8976;
    wire [4:0] _547;
    wire f_tx_empty;
    wire _3944;
    wire _3936;
    wire _3937;
    wire _3946;
    wire _4953;
    wire [2:0] _8984;
    wire [5:0] _2775;
    wire _2776;
    wire _2777;
    wire [9:0] _2771;
    wire _2773;
    wire _2774;
    wire _2778;
    wire _2779;
    wire [2:0] _8985;
    wire [2:0] _8986;
    wire [2:0] _8987;
    wire [2:0] _8988;
    wire [2:0] _8978;
    wire [2:0] _8979;
    wire [2:0] _8980;
    wire [2:0] _8981;
    wire [2:0] _8982;
    wire [2:0] _8989;
    wire [2:0] _8991;
    wire [2:0] _548;
    reg [2:0] g_bitpos_0;
    wire _3933;
    wire [7:0] _9007;
    wire [7:0] _9008;
    wire [7:0] _549;
    reg [7:0] g_lim_0;
    wire [15:0] _2767;
    wire [15:0] _551;
    wire [3:0] _8999;
    wire [3:0] _553;
    wire _9000;
    wire [3:0] _9001;
    wire [7:0] _9003;
    wire [5:0] _555;
    wire [7:0] _8997;
    wire [7:0] _9004;
    wire [15:0] _9005;
    wire _9006;
    wire _9029;
    wire [5:0] _557;
    wire [5:0] _9015;
    wire _9016;
    wire [9:0] _9011;
    wire _9013;
    wire _9009;
    wire _559;
    wire _9010;
    wire _9014;
    wire _9017;
    wire _9019;
    wire _9020;
    wire _9021;
    wire _9022;
    wire _9023;
    wire _9025;
    wire _9027;
    wire _560;
    reg g_len_cap_0;
    wire _9030;
    wire _9032;
    wire _561;
    reg g_len_known_0;
    wire [15:0] _2768;
    wire [15:0] _9162;
    wire _2755;
    wire _2751;
    wire _2756;
    wire _2770;
    wire [15:0] _9163;
    wire [15:0] _9164;
    wire [15:0] _9165;
    wire [15:0] _9156;
    wire [15:0] _9157;
    wire [15:0] _9158;
    wire [5:0] _563;
    wire [5:0] _9147;
    wire _7435;
    wire _565;
    wire _9131;
    wire [15:0] _567;
    wire [15:0] _569;
    wire _9034;
    wire _9035;
    wire _9036;
    wire _9038;
    wire _570;
    reg g_prev_0;
    wire _4256;
    wire _9040;
    wire _9041;
    wire _571;
    reg _4252;
    wire _4248;
    wire _2655;
    wire [17:0] _2650;
    wire [18:0] _2644;
    reg [18:0] _2647;
    wire _2648;
    wire _2649;
    wire [18:0] _2651;
    wire [17:0] _2642;
    wire _2640;
    wire _2641;
    wire [18:0] _2643;
    wire _2652;
    wire [17:0] _2637;
    wire _2632;
    wire _2631;
    wire _2633;
    wire [16:0] _2627;
    wire _2620;
    wire [1:0] _2621;
    wire [3:0] _2622;
    wire [7:0] _2623;
    wire [15:0] _2624;
    wire [16:0] _2625;
    wire [16:0] _2618;
    wire [16:0] _2626;
    wire _2611;
    wire _9110;
    wire _9107;
    wire _9108;
    wire _9109;
    wire _2678;
    wire _2679;
    wire [15:0] _2617;
    wire [15:0] _9092;
    wire [15:0] _9093;
    wire [15:0] _9094;
    wire [15:0] _9096;
    wire [15:0] _9097;
    wire [15:0] _9099;
    wire _9075;
    wire [16:0] _9067;
    reg [16:0] _9070;
    wire [16:0] _9061;
    wire [16:0] _9063;
    reg [16:0] _9066;
    wire [7:0] _573;
    wire [8:0] _9079;
    wire [7:0] _9081;
    wire [7:0] _9082;
    wire [7:0] _9083;
    wire [7:0] _9085;
    wire [7:0] _574;
    reg [7:0] _9050;
    wire [8:0] _9078;
    wire [8:0] _9080;
    wire _9086;
    wire _9087;
    wire _9088;
    wire _9090;
    wire _575;
    reg g_extra_0;
    wire [16:0] _9071;
    wire [16:0] _9057;
    wire _9072;
    wire _2681;
    wire _2682;
    wire _9055;
    wire _2675;
    wire _2674;
    wire _2676;
    wire _9054;
    wire _9056;
    wire _9073;
    wire _2572;
    wire _2573;
    wire _2574;
    wire _9076;
    wire _9052;
    wire _9051;
    wire _9053;
    wire _9077;
    wire [15:0] _9101;
    wire _9046;
    wire _9043;
    wire _9042;
    wire _9044;
    wire _9045;
    wire _9047;
    wire [15:0] _9102;
    wire [15:0] _9104;
    wire [15:0] _576;
    reg [15:0] g_ph_0;
    wire _2677;
    wire _2605;
    wire _2604;
    wire _2603;
    wire _2602;
    wire _2601;
    wire _2600;
    wire _2599;
    wire [7:0] _578;
    reg [7:0] _2597;
    wire _2598;
    reg _2606;
    reg _2609;
    wire _2610;
    wire _2629;
    wire _2630;
    wire _2680;
    wire [17:0] _2671;
    wire _2669;
    wire _2670;
    wire [18:0] _2672;
    wire [17:0] _2667;
    wire [14:0] _2658;
    wire [15:0] _2659;
    reg [15:0] _2662;
    wire [18:0] _2664;
    wire _2665;
    wire _2666;
    wire [18:0] _2668;
    wire _2673;
    wire _9105;
    wire _9106;
    wire _9111;
    wire _9112;
    wire _9114;
    wire _579;
    reg g_hoff_0;
    wire _2612;
    wire [16:0] _2628;
    wire [18:0] _2634;
    wire _2635;
    wire _2636;
    wire [18:0] _2638;
    wire [17:0] _2590;
    wire [18:0] _2583;
    wire [15:0] _581;
    wire [14:0] _2579;
    wire [18:0] _2581;
    wire [18:0] _2584;
    reg [18:0] _2587;
    wire _2588;
    wire _2589;
    wire [18:0] _2591;
    wire _2639;
    wire _2653;
    wire _1277;
    wire _2576;
    wire _2575;
    wire _2577;
    wire _2654;
    wire _2656;
    wire _9039;
    wire _9116;
    wire _9118;
    wire _9120;
    wire _582;
    reg _4246;
    wire _4242;
    wire _4243;
    wire _4247;
    wire _4249;
    wire _4253;
    wire _4241;
    wire _4257;
    wire [15:0] _9121;
    wire [15:0] _9122;
    wire [15:0] _9123;
    wire [15:0] _9125;
    wire [15:0] _583;
    reg [15:0] g_sr_0;
    wire [14:0] _7413;
    wire [15:0] _7414;
    wire [15:0] _7415;
    wire [15:0] _7416;
    wire _7418;
    wire _585;
    wire _7408;
    wire _7409;
    wire _7419;
    wire _9127;
    wire _9128;
    wire _9129;
    wire _9130;
    wire _9132;
    wire _586;
    reg g_hunt_0;
    wire _7433;
    wire _7432;
    wire _7434;
    wire _7436;
    wire _7437;
    wire [5:0] _9148;
    wire _2750;
    wire [5:0] _9149;
    wire [5:0] _9150;
    wire [5:0] _9141;
    wire [5:0] _9142;
    wire [5:0] _9143;
    wire [5:0] _9144;
    wire [5:0] _9145;
    wire [5:0] _9151;
    wire [5:0] _9152;
    wire [5:0] _9154;
    wire [5:0] _587;
    reg [5:0] g_left_0;
    wire _2832;
    wire _2833;
    wire _2827;
    wire _2834;
    wire [15:0] _9159;
    wire [15:0] _9160;
    wire [15:0] _9166;
    wire [15:0] _9168;
    wire [15:0] _588;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3930;
    wire _3931;
    wire _3934;
    wire _4952;
    wire _4954;
    wire _9169;
    wire _9170;
    wire _9171;
    wire _9175;
    wire _9177;
    wire _9179;
    wire _589;
    reg _2352;
    wire _9181;
    wire _590;
    wire _2809;
    wire _2810;
    wire _2811;
    wire _2812;
    wire _2813;
    wire _2815;
    wire _2826;
    wire [2:0] _9199;
    wire [2:0] _9217;
    wire [2:0] _9219;
    wire [2:0] _591;
    reg [2:0] g_run_0;
    wire _2748;
    wire [1:0] _593;
    wire _2743;
    wire _2744;
    wire _2749;
    wire _4266;
    wire _9232;
    wire _9221;
    wire _9233;
    wire _9235;
    wire _594;
    reg g_slip_0;
    wire [1:0] _596;
    wire _2564;
    wire _2561;
    reg _2558;
    wire _2551;
    wire _2550;
    wire _2549;
    wire _2548;
    wire _2547;
    wire _2546;
    wire _2545;
    wire [4:0] _598;
    reg [4:0] _782;
    wire [7:0] _2541;
    wire [7:0] _2542;
    wire _2536;
    wire _2537;
    wire [7:0] _2538;
    wire [7:0] _2539;
    wire [7:0] _2540;
    wire [7:0] _2543;
    wire _2544;
    wire [2:0] _600;
    reg _2552;
    reg _2555;
    wire _2559;
    wire _2560;
    wire _2562;
    wire _2565;
    wire _2566;
    wire _2570;
    wire _2571;
    wire _2706;
    wire _602;
    wire _2534;
    wire _604;
    wire _2535;
    wire _2740;
    wire _2347;
    wire _2533;
    wire _2741;
    wire [1:0] _9299;
    wire _2804;
    wire _2799;
    wire _2800;
    wire _2801;
    wire _2802;
    wire _2805;
    wire [1:0] _9301;
    wire _9138;
    wire _9133;
    wire _9134;
    wire _9135;
    wire _9136;
    wire _9139;
    wire [1:0] _9308;
    wire _2791;
    wire _2786;
    wire _2787;
    wire _2788;
    wire _2789;
    wire _2792;
    wire [1:0] _9315;
    wire _4210;
    wire _4211;
    wire _4212;
    wire _4213;
    wire _4214;
    wire _4215;
    wire _4216;
    wire _4198;
    wire _4193;
    wire _4194;
    wire _4195;
    wire _4196;
    wire _4199;
    wire _4205;
    wire _4217;
    wire [1:0] _9317;
    wire [1:0] _605;
    reg [1:0] g_mode_0;
    wire _2345;
    wire _2348;
    wire _8207;
    wire _8202;
    wire _8203;
    wire _8204;
    wire _8205;
    wire _8208;
    wire _9323;
    wire _8193;
    wire _8194;
    wire _8195;
    wire _8196;
    wire _8197;
    wire _607;
    wire _8198;
    wire _8199;
    wire _8190;
    wire _8185;
    wire _8186;
    wire _8187;
    wire _8188;
    wire _8191;
    wire _8192;
    wire _8200;
    wire [2:0] _3486;
    wire [2:0] _3485;
    wire [2:0] _3484;
    wire [2:0] _3483;
    reg [2:0] f_w_tx_pin;
    wire _9318;
    wire _9319;
    wire [2:0] _9321;
    wire [2:0] f_lane_cmd;
    wire _8183;
    wire _8178;
    wire _8179;
    wire _8180;
    wire _8181;
    wire _8184;
    wire _8201;
    wire _9325;
    wire _609;
    reg _2342;
    wire _611;
    wire _2338;
    wire _613;
    wire _2339;
    wire _2343;
    wire _2349;
    wire _2354;
    wire _2359;
    wire f_pkt_tx_req0;
    wire _3220;
    wire _3221;
    wire _2317;
    wire _615;
    wire _2316;
    wire f_store_we;
    wire _2329;
    wire _2330;
    reg [5:0] _9391;
    wire [5:0] _617;
    wire [5:0] _619;
    wire [5:0] _9387;
    wire [5:0] _1458;
    wire [5:0] _2196;
    wire [5:0] _1446;
    wire [5:0] _1917;
    wire [5:0] _1491;
    reg [5:0] _6847;
    wire _6848;
    wire _6849;
    wire [5:0] _9384;
    reg [5:0] _9333;
    wire [5:0] _621;
    wire [5:0] _623;
    wire [5:0] _9326;
    wire [5:0] _9327;
    wire [5:0] _624;
    reg [5:0] x_o47;
    wire [5:0] _9334;
    wire [5:0] x_v47;
    wire [1:0] f_policy;
    wire _9381;
    wire [5:0] _9382;
    wire [5:0] _9383;
    wire [5:0] _9385;
    wire [5:0] _9374;
    wire [5:0] _9373;
    wire _6109;
    wire _6107;
    reg _9345;
    wire _9336;
    wire _9335;
    wire _9337;
    wire _9339;
    wire _626;
    reg x_o55;
    wire _9346;
    wire f_cmp_n;
    wire x_v55;
    wire f_cmp_n1;
    wire _6106;
    wire _6103;
    wire _6064;
    wire _6062;
    wire _6065;
    wire _6101;
    wire _6102;
    wire _6104;
    reg _9357;
    wire _9348;
    wire _9347;
    wire _9349;
    wire _9351;
    wire _628;
    reg x_o54;
    wire _9358;
    wire f_cmp_c;
    wire x_v54;
    wire _6098;
    wire _6095;
    wire _6096;
    wire _6099;
    wire _6100;
    wire f_cmp_c1;
    wire _6094;
    wire _6092;
    reg _9369;
    wire _9360;
    wire _9359;
    wire _9361;
    wire _9363;
    wire _630;
    reg x_o53;
    wire _9370;
    wire f_cmp_z;
    wire x_v53;
    wire _6029;
    wire f_cmp_z1;
    wire [15:0] _6027;
    wire [2:0] _6028;
    reg _6110;
    wire [5:0] _9375;
    wire [5:0] _9376;
    wire [5:0] _9377;
    wire [5:0] _9378;
    wire _9372;
    wire [5:0] _9379;
    wire _9371;
    wire [5:0] _9386;
    wire [5:0] _9388;
    wire [5:0] _632;
    reg [5:0] x_o2;
    wire [5:0] _9392;
    wire [5:0] x_v2;
    wire [5:0] _1704;
    wire _2326;
    wire _2327;
    wire _2328;
    wire f_late_leaves;
    wire _2332;
    wire _2324;
    wire _2325;
    wire _2333;
    wire _2320;
    wire _2321;
    wire _2322;
    wire f_fetch_rd;
    wire _2335;
    wire _2336;
    wire _2337;
    wire _3222;
    wire _3225;
    wire _3275;
    wire f_tb_rd;
    wire _3205;
    wire _3197;
    wire _3198;
    wire _3206;
    wire f_tb_store;
    wire _3715;
    wire [1:0] _3692;
    wire [1:0] _3691;
    wire [1:0] _3690;
    wire [1:0] _3689;
    reg [1:0] _3693;
    wire _3713;
    wire _3716;
    wire [1:0] _3708;
    wire _3710;
    wire _3711;
    wire f_tb_load;
    wire [1:0] _3825;
    wire _3827;
    wire f_tb_addr;
    wire [1:0] _3821;
    wire _3823;
    wire _3479;
    wire _3478;
    wire _3477;
    wire _3476;
    reg _3480;
    wire _3706;
    wire _3704;
    wire _3702;
    wire _3705;
    wire _3707;
    wire f_tb_home;
    wire _3829;
    wire _3830;
    wire _3831;
    wire _8018;
    wire _9394;
    wire _635;
    wire [2:0] _3900;
    wire _3902;
    wire _3897;
    wire _3898;
    wire _3899;
    wire _3903;
    wire _3904;
    wire f_cmp_ptr;
    wire _9396;
    wire _8268;
    wire _8269;
    wire _9398;
    wire [5:0] _637;
    wire _3208;
    wire _3209;
    wire _3210;
    wire _3211;
    wire _4119;
    wire _9400;
    wire _638;
    reg f_tb_infl;
    wire [7:0] _9401;
    wire [7:0] _639;
    reg [7:0] f_tb_q;
    wire [7:0] _6039;
    reg [7:0] _9429;
    wire [3:0] _9419;
    wire [3:0] _9418;
    wire [7:0] _9420;
    wire [1:0] _9416;
    wire [5:0] _9415;
    wire [7:0] _9417;
    wire _9413;
    wire [6:0] _9412;
    wire [7:0] _9414;
    reg [7:0] _9421;
    wire [3:0] _9409;
    wire [3:0] _9408;
    wire [7:0] _9410;
    wire [5:0] _9406;
    wire [1:0] _9405;
    wire [7:0] _9407;
    wire [6:0] _9403;
    reg [7:0] _7544;
    wire [3:0] _7527;
    wire [7:0] _7528;
    wire [5:0] _7523;
    wire [7:0] _7524;
    wire [6:0] _7519;
    wire [7:0] _7520;
    wire _641;
    wire [1:0] _7514;
    wire [3:0] _7515;
    wire [7:0] _7516;
    wire [7:0] _7517;
    wire _7513;
    wire [7:0] _7521;
    wire _7512;
    wire [7:0] _7525;
    wire _7511;
    wire [7:0] _7529;
    wire [7:0] _7545;
    wire _9402;
    wire [7:0] _9404;
    wire [1:0] _7537;
    wire [4:0] _643;
    wire [2:0] _7534;
    wire [2:0] _7510;
    wire _7535;
    wire [1:0] _7538;
    wire [4:0] _7508;
    wire [4:0] _7507;
    wire [4:0] _7506;
    wire [4:0] _7505;
    wire [4:0] _7504;
    wire [4:0] _7503;
    wire [4:0] _7502;
    wire [39:0] _645;
    wire [4:0] _7501;
    wire [2:0] _3195;
    wire [2:0] _3194;
    wire [2:0] _3193;
    wire [2:0] _3192;
    reg [2:0] f_w_rx_pin;
    reg [4:0] _7509;
    wire [1:0] _7530;
    wire _7532;
    wire _7533;
    wire [1:0] _7539;
    reg [7:0] _9411;
    wire [99:0] _1457;
    wire [1:0] _3202;
    wire [99:0] _1445;
    wire [1:0] _3201;
    wire [1:0] _3200;
    wire [1:0] _3199;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    reg [7:0] _9422;
    wire [7:0] _9423;
    wire [7:0] _646;
    reg [7:0] x_o12;
    wire [7:0] _9430;
    wire [7:0] f_rx_sr;
    wire [7:0] x_v12;
    reg [7:0] _9450;
    wire [2:0] _9436;
    wire _9438;
    wire _9433;
    wire _9434;
    wire _9435;
    wire _9439;
    wire [7:0] _9440;
    wire [7:0] _9441;
    wire _9431;
    wire [7:0] _9442;
    wire [7:0] _9444;
    wire [7:0] _648;
    reg [7:0] f_cmp_o3;
    wire [7:0] x_o49;
    wire [7:0] _9451;
    wire [7:0] f_cmp_r3;
    wire [7:0] x_v49;
    reg [7:0] _9471;
    wire [2:0] _9457;
    wire _9459;
    wire _9454;
    wire _9455;
    wire _9456;
    wire _9460;
    wire [7:0] _9461;
    wire [7:0] _9462;
    wire _9452;
    wire [7:0] _9463;
    wire [7:0] _9465;
    wire [7:0] _650;
    reg [7:0] f_cmp_o2;
    wire [7:0] x_o50;
    wire [7:0] _9472;
    wire [7:0] f_cmp_r2;
    wire [7:0] x_v50;
    reg [7:0] _9492;
    wire [2:0] _9478;
    wire _9480;
    wire _9475;
    wire _9476;
    wire _9477;
    wire _9481;
    wire [7:0] _9482;
    wire [7:0] _9483;
    wire _9473;
    wire [7:0] _9484;
    wire [7:0] _9486;
    wire [7:0] _652;
    reg [7:0] f_cmp_o1;
    wire [7:0] x_o51;
    wire [7:0] _9493;
    wire [7:0] f_cmp_r1;
    wire [7:0] x_v51;
    reg [7:0] _9513;
    wire [2:0] _9499;
    wire _9501;
    wire _9496;
    wire _9497;
    wire _9498;
    wire _9502;
    wire [7:0] _9503;
    wire [7:0] _9504;
    wire _9494;
    wire [7:0] _9505;
    wire [7:0] _9507;
    wire [7:0] _654;
    reg [7:0] f_cmp_o0;
    wire [7:0] x_o52;
    wire [7:0] _9514;
    wire [7:0] f_cmp_r0;
    wire [7:0] x_v52;
    wire [2:0] _6030;
    reg [7:0] f_cmp_a;
    wire gnd;
    wire [8:0] _6047;
    wire [8:0] _6071;
    wire [8:0] _6083;
    wire [7:0] _6084;
    reg [7:0] f_cmp_res;
    wire [2:0] _9532;
    wire [2:0] _9533;
    wire [1:0] _9525;
    wire [2:0] _9526;
    wire [2:0] _657;
    wire [2:0] _9527;
    wire [1:0] _9523;
    wire [2:0] _9524;
    wire [2:0] _9528;
    wire [2:0] _9529;
    wire [2:0] _9530;
    wire [2:0] _9531;
    wire [2:0] _9534;
    wire [2:0] _9519;
    wire _9521;
    wire [2:0] _3895;
    wire _9516;
    wire _9517;
    wire _9518;
    wire _9522;
    wire [2:0] _9535;
    wire [2:0] _9537;
    wire [2:0] _658;
    reg [2:0] f_wires;
    wire [7:0] _786;
    wire [7:0] _787;
    wire [7:0] _660;
    wire [7:0] _662;
    wire [7:0] f_alt;
    wire [7:0] _775;
    wire [7:0] _664;
    reg [7:0] _721;
    reg [7:0] f_pins_c;
    wire [7:0] _776;
    wire [7:0] f_pins_s;
    wire [7:0] _1499;
    wire [7:0] _1501;
    wire _1503;
    wire [99:0] _1436;
    wire [5:0] _1437;
    wire _1439;
    wire f_valid1;
    wire _1504;
    wire _1512;
    wire _1634;
    wire _1644;
    wire _1689;
    wire _1690;
    wire _1694;
    wire _1695;
    wire f_fire1;
    wire [1:0] _1928;
    wire [1:0] f_winner;
    reg [2:0] _7693;
    wire [2:0] f_a_rst;
    wire _9538;
    wire _3296;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _9539;
    wire [15:0] _9555;
    wire [15:0] _9557;
    wire [15:0] _665;
    reg [15:0] ck0_reg;
    wire [15:0] x_o10;
    wire [15:0] _9564;
    wire [15:0] f_clk0;
    wire [15:0] x_v10;
    reg [15:0] _4733;
    wire [15:0] _4732;
    wire _4734;
    wire [1:0] _4727;
    wire _4729;
    wire _4730;
    wire _4725;
    wire _848;
    wire _845;
    wire _846;
    wire f_late;
    wire _4723;
    wire _4724;
    wire _4726;
    wire _4731;
    wire _4735;
    wire _4737;
    wire _4747;
    wire f_viol_now;
    wire [2:0] _9580;
    wire [2:0] _9583;
    wire _8265;
    wire [23:0] _3893;
    wire [23:0] _3892;
    wire [23:0] _3891;
    wire [23:0] _3890;
    wire [23:0] _3889;
    wire [23:0] _3888;
    wire [23:0] _3887;
    reg [23:0] f_cmp_op;
    wire _8263;
    wire _8266;
    wire [2:0] _9571;
    wire [2:0] _9569;
    wire _3885;
    wire f_cmp_run;
    wire [2:0] _9572;
    wire _9567;
    wire [2:0] _9573;
    wire _9566;
    wire [2:0] _9584;
    wire _9565;
    wire [2:0] _9592;
    wire [2:0] _9594;
    wire [2:0] _667;
    reg [2:0] x_o1;
    wire [2:0] _9601;
    wire [2:0] f_beat;
    wire [2:0] x_v1;
    wire _9607;
    wire f_in_compute;
    wire _9605;
    wire _9608;
    wire [127:0] _9609;
    wire _9604;
    wire [127:0] _9610;
    wire _9603;
    wire [127:0] _9613;
    wire _9602;
    wire [127:0] _9615;
    wire [127:0] _669;
    reg [127:0] x_o3;
    wire [127:0] _9619;
    wire [127:0] x_v3;
    wire [511:0] f_rec;
    wire [99:0] _765;
    wire [5:0] _766;
    wire _768;
    wire f_valid0;
    wire _795;
    wire _836;
    wire _1205;
    wire _1367;
    wire _1422;
    wire _1423;
    wire _1429;
    wire _1482;
    wire f_fire0;
    wire _2040;
    wire _2041;
    wire _2203;
    wire _9620;
    wire f_in_eval;
    wire _9621;
    wire _9622;
    wire _9629;
    wire _671;
    reg _4208;
    wire _4209;
    wire _6365;
    reg _4202;
    wire _4203;
    wire _673;
    wire _4204;
    wire f_stop_me;
    wire [1:0] _9657;
    wire [1:0] _9659;
    wire [1:0] _674;
    reg [1:0] x_o0;
    wire [1:0] _9663;
    wire [1:0] x_v0;
    wire _703;
    wire _711;
    wire _677;
    wire _6702;
    wire _6704;
    wire _9665;
    wire _9675;
    wire _678;
    reg f_sweeping;
    wire _9688;
    wire _679;
    reg f_image_valid;
    wire _681;
    wire _3842;
    wire _3869;
    wire _3872;
    wire _3877;
    wire vdd;
    wire _683;
    wire _685;
    wire _9689;
    wire _9690;
    wire _686;
    reg _772;
    wire f_slot;
    wire _3838;
    wire _3878;
    wire f_start_ok;
    wire [7:0] _9843;
    wire [7:0] _687;
    reg [7:0] _9846;
    wire [7:0] _688;
    wire _690;
    wire [1:0] _4521;
    wire [3:0] _4522;
    wire [7:0] _4523;
    wire [7:0] _692;
    wire [7:0] _4524;
    wire [7:0] _4525;
    wire [7:0] f_pout;
    wire _4529;
    wire [2:0] _4520;
    reg _4536;
    wire [23:0] _694;
    wire [2:0] _4517;
    wire [7:0] _696;
    wire _4516;
    wire [3:0] _4518;
    wire _4519;
    wire _4547;
    wire [7:0] _4660;
    wire [7:0] _9848;
    assign _749 = 24'b000000000000000000000000;
    assign _752 = f_tr_first ? _749 : f_tr_gap;
    assign _753 = _747 ? _752 : _750;
    assign _1 = _753;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _750 <= _749;
        else
            _750 <= _1;
    end
    assign _2281 = { _750,
                     _727 };
    assign _2275 = _144[11:0];
    assign _2272 = _2265 < _2262;
    assign _2273 = f_s2_two & _2272;
    assign _2274 = _2273 ? _2262 : _2265;
    assign _2276 = _2274 < _2275;
    assign _2277 = _2276 ? _2275 : _2274;
    assign _2278 = _2258 ? _2274 : _2277;
    assign _2264 = 12'b000000000000;
    assign _2033 = 12'b111111111111;
    assign _2030 = _2028[11:0];
    assign _2027 = 13'b0000000000000;
    assign _2024 = 9'b000000000;
    assign _2025 = { _2024,
                     _2021 };
    assign _2026 = _2017 - _2025;
    assign _2020 = 4'b0000;
    assign _1992 = f_wt_d[3:0];
    assign _1993 = _761 ? _1992 : _1988;
    assign _2 = _1993;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2021 <= _2020;
        else
            _2021 <= _2;
    end
    assign _2022 = { _2024,
                     _2021 };
    assign _2005 = f_wt_d[17:5];
    assign _2003 = 13'b1111111111111;
    assign _2002 = _2000[12:0];
    assign _1994 = 16'b0001111111111111;
    assign _2001 = _1994 < _2000;
    assign _2004 = _2001 ? _2003 : _2002;
    assign _2006 = _761 ? _2005 : _2004;
    assign _3 = _2006;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2017 <= _2027;
        else
            _2017 <= _3;
    end
    assign _2023 = _2017 < _2022;
    assign _2028 = _2023 ? _2027 : _2026;
    assign _2014 = 13'b0111111111111;
    assign _2029 = _2014 < _2028;
    assign _2032 = _2029 ? _2033 : _2030;
    assign _2012 = 1'b0;
    assign _2009 = f_wt_d[4:4];
    assign _2007 = 16'b1111111111111111;
    assign _2008 = _2000 == _2007;
    assign _2010 = _761 ? _2009 : _2008;
    assign _4 = _2010;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2013 <= _2012;
        else
            _2013 <= _4;
    end
    assign _2034 = _2013 ? _2033 : _2032;
    assign _5 = _2034;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2265 <= _2264;
        else
            _2265 <= _5;
    end
    assign _2037 = _2000[11:0];
    assign _2035 = 16'b0000111111111111;
    assign _2036 = _2035 < _2000;
    assign _2039 = _2036 ? _2033 : _2037;
    assign _6 = _2039;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2262 <= _2264;
        else
            _2262 <= _6;
    end
    assign _2266 = _2262 < _2265;
    assign _2267 = f_s2_two & _2266;
    assign _2268 = _2267 ? _2262 : _2265;
    assign _2259 = _144[23:12];
    assign _2269 = _2259 < _2268;
    assign _2270 = _2269 ? _2259 : _2268;
    assign _2257 = 8'b00000000;
    assign _2258 = _2242 == _2257;
    assign _2271 = _2258 ? _2268 : _2270;
    assign _2255 = 8'b11111111;
    assign _2254 = _2252[7:0];
    assign _2249 = 2'b10;
    assign _2248 = 2'b01;
    assign _7 = _2235;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_s2_two <= _2012;
        else
            f_s2_two <= _7;
    end
    assign _2250 = f_s2_two ? _2249 : _2248;
    assign _2244 = 7'b0000000;
    assign _2251 = { _2244,
                     _2250 };
    assign _2242 = _144[31:24];
    assign _2243 = { gnd,
                     _2242 };
    assign _2252 = _2243 + _2251;
    assign _2253 = _2252[8:8];
    assign _2256 = _2253 ? _2255 : _2254;
    assign _2279 = { _2256,
                     _2271,
                     _2278 };
    assign _9 = host_cov_wdata;
    assign _2280 = f_s2_v ? _2279 : _9;
    assign _2282 = f_tw_v ? _2281 : _2280;
    assign _2297 = f_s2_v | f_host_cov_we;
    assign _2298 = _2297 | f_tw_v;
    assign _2302 = ~ f_tw_v;
    assign _2295 = ~ f_sweeping;
    assign _2290 = ~ f_tw_v;
    assign _2288 = ~ f_wt_v;
    assign _2286 = ~ f_s1_v;
    assign _2284 = ~ f_s2_v;
    assign _2283 = _95 & _711;
    assign _2285 = _2283 & _2284;
    assign _2287 = _2285 & _2286;
    assign _2289 = _2287 & _2288;
    assign _2291 = _2289 & _2290;
    assign f_host_cov_we = _2291 & _2295;
    assign _2300 = ~ f_host_cov_we;
    assign _2299 = ~ f_s2_v;
    assign _2301 = _2299 & _2300;
    assign _2303 = _2301 & _2302;
    assign _13 = _2306;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2314 <= _2257;
        else
            _2314 <= _13;
    end
    assign _14 = f_s1_addr;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_s2_addr <= _2257;
        else
            f_s2_addr <= _14;
    end
    assign _16 = host_cov_addr;
    assign _2307 = f_s1_v ? f_s1_addr : _16;
    assign _2311 = f_s2_v ? f_s2_addr : _2307;
    assign _2315 = f_tw_v ? _2314 : _2311;
    assign _2528 = _2520 & _2518;
    assign _2527 = _2520 & _2516;
    assign _2526 = _2520 & _2514;
    assign _2525 = _2520 & _2512;
    assign _2524 = _2520 & _2509;
    assign _2523 = _2520 & _2506;
    assign _2522 = _2520 & _2502;
    assign _2520 = ~ _2493;
    assign _2521 = _2520 & _2498;
    assign _2518 = _2511 & _2508;
    assign _2519 = _2493 & _2518;
    assign _2516 = _2511 & _2505;
    assign _2517 = _2493 & _2516;
    assign _2514 = _2511 & _2501;
    assign _2515 = _2493 & _2514;
    assign _2511 = ~ _2494;
    assign _2512 = _2511 & _2497;
    assign _2513 = _2493 & _2512;
    assign _2508 = _2504 & _2500;
    assign _2509 = _2494 & _2508;
    assign _2510 = _2493 & _2509;
    assign _2504 = ~ _2495;
    assign _2505 = _2504 & _2496;
    assign _2506 = _2494 & _2505;
    assign _2507 = _2493 & _2506;
    assign _2500 = ~ _2496;
    assign _2501 = _2495 & _2500;
    assign _2502 = _2494 & _2501;
    assign _2503 = _2493 & _2502;
    assign _2496 = _2492[0:0];
    assign _2495 = _2492[1:1];
    assign _2497 = _2495 & _2496;
    assign _2494 = _2492[2:2];
    assign _2498 = _2494 & _2497;
    assign _2491 = _33[3:0];
    assign _2490 = _2489[3:0];
    assign _2492 = f_store_we ? _2491 : _2490;
    assign _2493 = _2492[3:3];
    assign _2499 = _2493 & _2498;
    assign _2529 = { _2499,
                     _2503,
                     _2507,
                     _2510,
                     _2513,
                     _2515,
                     _2517,
                     _2519,
                     _2521,
                     _2522,
                     _2523,
                     _2524,
                     _2525,
                     _2526,
                     _2527,
                     _2528 };
    assign _20 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _2863 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2863;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_pkt_wd0 <= _2257;
        else
            f_pkt_wd0 <= _22;
    end
    assign f_pkt_pd1 = g_byte;
    assign _3191 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _3191;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_pkt_wd1 <= _2257;
        else
            f_pkt_wd1 <= _24;
    end
    assign _3232 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _25 = _3232;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_w <= _2257;
        else
            f_tb_w <= _25;
    end
    assign _27 = host_pkt_wdata;
    assign _3245 = _3241 ? _27 : _3244;
    assign _28 = _3245;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _3244 <= _2257;
        else
            _3244 <= _28;
    end
    assign _3246 = f_tb_wv ? f_tb_w : _3244;
    assign _3247 = f_pkt_g1 ? f_pkt_wd1 : _3246;
    assign _3248 = f_pkt_g0 ? f_pkt_wd0 : _3247;
    assign _3249 = f_store_we ? _20 : _3248;
    assign _3250 = { _3249,
                     _3249 };
    assign _3251 = { _3250,
                     _3250 };
    assign _3252 = { _3251,
                     _3251 };
    assign _3253 = { _3252,
                     _3252 };
    assign _3271 = f_store_we | _3270;
    assign _3269 = f_pkt_gh & _3268;
    assign _3255 = f_pkt_g1 & _2429;
    assign _3254 = f_pkt_g0 & _2383;
    assign _3256 = _3254 | _3255;
    assign _3257 = _3256 | f_tb_wr;
    assign _3270 = _3257 | _3269;
    assign _3279 = ~ _3270;
    assign _3273 = f_pkt_g0 | f_pkt_g1;
    assign _3277 = _3273 | f_tb_rd;
    assign _3278 = _3277 | f_pkt_gh;
    assign _3280 = _3278 & _3279;
    assign _3272 = f_fetch_rd | f_sweeping;
    assign _3281 = _3272 | _3280;
    assign _3292 = f_beat[0:0];
    assign _3290 = f_beat[1:1];
    assign _3291 = _3290 ? _2226 : _2218;
    assign _3293 = { _3291,
                     _3292 };
    assign _3288 = f_sw_cnt[11:4];
    assign _33 = host_rec_waddr;
    assign _3283 = _33[11:4];
    assign _3282 = _2489[11:4];
    assign _3284 = f_store_we ? _3283 : _3282;
    assign _3289 = f_sweeping ? _3288 : _3284;
    assign _3294 = f_fetch_rd ? _3293 : _3289;
    assign _4060 = 3'b000;
    assign _4061 = { f_slot,
                     _4060 };
    assign _4058 = 3'b001;
    assign _4059 = { f_slot,
                     _4058 };
    assign _4062 = _3688 ? _4061 : _4059;
    assign _4055 = 3'b010;
    assign _4056 = { f_slot,
                     _4055 };
    assign _4053 = 3'b011;
    assign _4054 = { f_slot,
                     _4053 };
    assign _4057 = _3744 ? _4056 : _4054;
    assign _4063 = _3722 ? _4062 : _4057;
    assign _4049 = 3'b100;
    assign _4050 = { f_slot,
                     _4049 };
    assign _4047 = 3'b101;
    assign _4048 = { f_slot,
                     _4047 };
    assign _4051 = _3820 ? _4050 : _4048;
    assign _4043 = _637[2:2];
    assign _4045 = { _4043,
                     _4058 };
    assign _4040 = _637[2:2];
    assign _4042 = { _4040,
                     _4055 };
    assign _4046 = _3958 ? _4045 : _4042;
    assign _4052 = _3929 ? _4051 : _4046;
    assign _4064 = _3791 ? _4063 : _4052;
    assign _4036 = _637[3:3];
    assign _4038 = { _4036,
                     _4058 };
    assign _4033 = _637[3:3];
    assign _4035 = { _4033,
                     _4055 };
    assign _4039 = _4006 ? _4038 : _4035;
    assign _4065 = _3977 ? _4064 : _4039;
    assign _4066 = _4029 ? _4065 : _4032;
    assign _4068 = _101 ? _2020 : _4066;
    assign _35 = _4068;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4032 <= _2020;
        else
            _4032 <= _35;
    end
    assign _4069 = 1'b1;
    assign _4028 = ~ _4027;
    assign _4016 = _637[3:3];
    assign _4015 = _637[0:0];
    assign _4017 = _4015 ^ _4016;
    assign _4018 = _690 & _4017;
    assign _4019 = ~ _4018;
    assign _4011 = _637[3:3];
    assign _4010 = _637[1:1];
    assign _4012 = _4010 ^ _4011;
    assign _4013 = _690 & _4012;
    assign _4014 = ~ _4013;
    assign _4020 = _545 ? _4019 : _4014;
    assign _4021 = ~ _4020;
    assign _4007 = _525 & _541;
    assign _4008 = ~ _4007;
    assign _4009 = _3180 & _4008;
    assign _4022 = _4009 & _4021;
    assign _4001 = _637[3:3];
    assign _4000 = _637[0:0];
    assign _4002 = _4000 ^ _4001;
    assign _4003 = _690 & _4002;
    assign _4004 = ~ _4003;
    assign _4005 = ~ _4004;
    assign _3996 = ~ _541;
    assign _3997 = _525 & _3996;
    assign _3998 = ~ _3997;
    assign _3999 = _3995 & _3998;
    assign _4006 = _3999 & _4005;
    assign _4023 = _4006 | _4022;
    assign _3968 = _637[2:2];
    assign _3967 = _637[0:0];
    assign _3969 = _3967 ^ _3968;
    assign _3970 = _690 & _3969;
    assign _3971 = ~ _3970;
    assign _3963 = _637[2:2];
    assign _3962 = _637[1:1];
    assign _3964 = _3962 ^ _3963;
    assign _3965 = _690 & _3964;
    assign _3966 = ~ _3965;
    assign _3972 = _545 ? _3971 : _3966;
    assign _3973 = ~ _3972;
    assign _3959 = _613 & _611;
    assign _3960 = ~ _3959;
    assign _3961 = _2852 & _3960;
    assign _3974 = _3961 & _3973;
    assign _3953 = _637[2:2];
    assign _3952 = _637[0:0];
    assign _3954 = _3952 ^ _3953;
    assign _3955 = _690 & _3954;
    assign _3956 = ~ _3955;
    assign _3957 = ~ _3956;
    assign _3948 = ~ _611;
    assign _3949 = _613 & _3948;
    assign _3950 = ~ _3949;
    assign _3951 = _3947 & _3950;
    assign _3958 = _3951 & _3957;
    assign _3975 = _3958 | _3974;
    assign _3927 = ~ _3211;
    assign _3833 = 2'b11;
    assign _3834 = _3693 == _3833;
    assign _3832 = f_tb_home | f_tb_addr;
    assign _3835 = _3832 & _3834;
    assign _3836 = ~ _3835;
    assign _3837 = _3831 & _3836;
    assign _3905 = _3837 | _3904;
    assign _3926 = _3905 | _3925;
    assign _3928 = _3926 & _3927;
    assign _3814 = _637[3:3];
    assign _3815 = _3814 ^ f_slot;
    assign _3816 = _690 & _3815;
    assign _3817 = ~ _3816;
    assign _3818 = ~ _3817;
    assign _3811 = 3'b111;
    assign _3812 = f_lane_cmd == _3811;
    assign _3813 = _2203 & _3812;
    assign _3819 = _3813 & _3818;
    assign _3804 = _637[3:3];
    assign _3805 = _3804 ^ f_slot;
    assign _3806 = _690 & _3805;
    assign _3807 = ~ _3806;
    assign _3808 = ~ _3807;
    assign _3801 = 3'b110;
    assign _3802 = f_lane_cmd == _3801;
    assign _3803 = _2203 & _3802;
    assign _3809 = _3803 & _3808;
    assign _3795 = _637[3:3];
    assign _3796 = _3795 ^ f_slot;
    assign _3797 = _690 & _3796;
    assign _3798 = ~ _3797;
    assign _3799 = ~ _3798;
    assign _3793 = f_lane_cmd == _4047;
    assign _3794 = _2203 & _3793;
    assign _3800 = _3794 & _3799;
    assign _3810 = _3800 | _3809;
    assign _3820 = _3810 | _3819;
    assign _3929 = _3820 | _3928;
    assign _3976 = _3929 | _3975;
    assign _3782 = _637[2:2];
    assign _3783 = _3782 ^ f_slot;
    assign _3784 = _690 & _3783;
    assign _3785 = ~ _3784;
    assign _3786 = ~ _3785;
    assign _3780 = f_lane_cmd == _4053;
    assign _3781 = _2203 & _3780;
    assign _3787 = _3781 & _3786;
    assign _3772 = _637[2:2];
    assign _3773 = _3772 ^ f_slot;
    assign _3774 = _690 & _3773;
    assign _3775 = ~ _3774;
    assign _3776 = ~ _3775;
    assign _3770 = f_lane_cmd == _4055;
    assign _3771 = _2203 & _3770;
    assign _3777 = _3771 & _3776;
    assign _3763 = _637[2:2];
    assign _3764 = _3763 ^ f_slot;
    assign _3765 = _690 & _3764;
    assign _3766 = ~ _3765;
    assign _3767 = ~ _3766;
    assign _3761 = f_lane_cmd == _4058;
    assign _3762 = _2203 & _3761;
    assign _3768 = _3762 & _3767;
    assign _3778 = _3768 | _3777;
    assign _3788 = _3778 | _3787;
    assign _3754 = _637[2:2];
    assign _3755 = _3754 ^ f_slot;
    assign _3756 = _690 & _3755;
    assign _3757 = ~ _3756;
    assign _3758 = ~ _3757;
    assign _3748 = _637[3:3];
    assign _3749 = _3748 ^ f_slot;
    assign _3750 = _690 & _3749;
    assign _3751 = ~ _3750;
    assign _3752 = ~ _3751;
    assign _3746 = f_lane_cmd == _4049;
    assign _3747 = _2203 & _3746;
    assign _3753 = _3747 & _3752;
    assign _3759 = _3753 & _3758;
    assign _3789 = _3759 | _3788;
    assign _3742 = _258 == _2248;
    assign _3743 = ~ _3742;
    assign _3739 = ~ _1230;
    assign _3740 = _3738 & _3739;
    assign _3744 = _3740 & _3743;
    assign _3790 = _3744 | _3789;
    assign _3720 = ~ _1222;
    assign _3718 = ~ f_tb_load;
    assign _3701 = f_act_en & _3700;
    assign _3719 = _3701 & _3718;
    assign _3721 = _3719 & _3720;
    assign _3683 = ~ _3682;
    assign _3514 = _3474 | _3513;
    assign _3684 = _3514 & _3683;
    assign _3686 = _3684 == _2257;
    assign _3687 = ~ _3686;
    assign _3302 = f_act_en & f_drive;
    assign _3688 = _3302 & _3687;
    assign _3722 = _3688 | _3721;
    assign _3791 = _3722 | _3790;
    assign _3977 = _3791 | _3976;
    assign _4024 = _3977 | _4023;
    assign _4029 = _4024 & _4028;
    assign _4070 = _4029 ? _4069 : _4027;
    assign _4072 = _101 ? _2012 : _4070;
    assign _37 = _4072;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4027 <= _2012;
        else
            _4027 <= _37;
    end
    assign _4079 = f_slot ? x_v2 : x_o2;
    assign _4073 = { _690,
                     _690 };
    assign _4074 = { _4073,
                     _4073 };
    assign _4075 = { _4074,
                     _4073 };
    assign _4080 = _4075 & _4079;
    assign _4084 = f_slot ? x_v0 : x_o0;
    assign _4086 = _4084 == _3833;
    assign _4081 = f_slot ? x_v0 : x_o0;
    assign _4083 = _4081 == _2248;
    assign _4087 = _4083 | _4086;
    assign _4088 = _690 & _4087;
    assign _4108 = f_slot ? x_v6 : x_o6;
    assign _4104 = f_slot ? x_v5 : x_o5;
    assign _4100 = f_slot ? x_v4 : x_o4;
    assign _4096 = f_slot ? x_v3 : x_o3;
    assign _4109 = { _4096,
                     _4100,
                     _4104,
                     _4108 };
    assign _4110 = _4109[51:51];
    assign _4089 = f_slot ? x_v0 : x_o0;
    assign _4091 = _4089 == _2249;
    assign _4092 = _690 & _4091;
    assign _4111 = _4092 & _4110;
    assign _4112 = _690 & _132;
    assign _4114 = 2'b00;
    assign _4113 = f_slot ? x_v0 : x_o0;
    assign _4115 = _4113 == _4114;
    assign _4116 = ~ _4115;
    assign _4117 = _690 & _4116;
    assign _4118 = ~ _711;
    assign _4129 = 4'b0001;
    assign _4130 = _4124 + _4129;
    assign _4125 = 4'b1111;
    assign _4126 = _4124 == _4125;
    assign _4127 = ~ _4126;
    assign _4128 = f_tb_lost & _4127;
    assign _4131 = _4128 ? _4130 : _4124;
    assign _4133 = _4119 ? _2020 : _4131;
    assign _45 = _4133;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4124 <= _2020;
        else
            _4124 <= _45;
    end
    assign _4120 = ~ f_tb_acc;
    assign f_tb_lost = _3214 & _4120;
    assign _4140 = ~ f_tb_ok;
    assign _3921 = _3895 == _3811;
    assign _3922 = ~ _3921;
    assign _3918 = ~ _3917;
    assign _3914 = f_cmp_op[12:10];
    assign _3916 = _3914 == _4047;
    assign _3919 = _3916 & _3918;
    assign _3923 = _3919 & _3922;
    assign _3911 = _3895 == _3801;
    assign _3912 = ~ _3911;
    assign _3907 = f_cmp_op[9:7];
    assign _3909 = _3907 == _4047;
    assign _3913 = _3909 & _3912;
    assign _3924 = _3913 | _3923;
    assign _3906 = f_cmp_run & _635;
    assign _3925 = _3906 & _3924;
    assign f_cmp_tbl = _3925 & _3211;
    assign _4134 = f_tb_load & _3211;
    assign _4136 = _4134 | f_cmp_tbl;
    assign _4141 = _4136 & _4140;
    assign _4142 = _4141 | f_tb_lost;
    assign _4147 = _4142 ? _4069 : _4145;
    assign _4149 = _4119 ? _2012 : _4147;
    assign _47 = _4149;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4145 <= _2012;
        else
            _4145 <= _47;
    end
    assign _4154 = tr_full ? _4069 : _4152;
    assign _4155 = _747 ? _4154 : _4152;
    assign _4157 = _3878 ? _2012 : _4155;
    assign _49 = _4157;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4152 <= _2012;
        else
            _4152 <= _49;
    end
    assign _4164 = f_slot ? x_o16 : x_v16;
    assign _4165 = { _2413,
                     _2362 };
    assign _4192 = _4168 ? _4191 : _4171;
    assign _60 = _4192;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4171 <= _2257;
        else
            _4171 <= _60;
    end
    assign _4268 = _4266 ? _4058 : _4239;
    assign _4238 = f_lane0_out ? _4049 : _4055;
    assign _4239 = _4232 ? _4238 : _4235;
    assign _4269 = _2741 ? _4268 : _4239;
    assign _4271 = _2792 ? _4060 : _4269;
    assign _4273 = _4217 ? _4060 : _4271;
    assign _63 = _4273;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4235 <= _4060;
        else
            _4235 <= _63;
    end
    assign _4347 = { _1277,
                     _1285,
                     _1293,
                     _1301,
                     gnd,
                     _4235 };
    assign _4340 = _4338 ? _4058 : _4311;
    assign _4310 = f_lane1_out ? _4049 : _4055;
    assign _4311 = _4304 ? _4310 : _4307;
    assign _4341 = _3069 ? _4340 : _4311;
    assign _4343 = _3120 ? _4060 : _4341;
    assign _4345 = _4289 ? _4060 : _4343;
    assign _64 = _4345;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4307 <= _4060;
        else
            _4307 <= _64;
    end
    assign _4346 = { _1311,
                     _1319,
                     _1337,
                     _1354,
                     gnd,
                     _4307 };
    assign _4348 = { _4346,
                     _4347 };
    assign _4388 = 8'b00000001;
    assign _4389 = _4383 + _4388;
    assign _4385 = _4383 == _2255;
    assign _4386 = ~ _4385;
    assign _4377 = ~ g_rx_push_0;
    assign _4374 = _2842 == _4060;
    assign _4375 = ~ _4374;
    assign _4371 = _2347 | _1277;
    assign _4368 = ~ _2805;
    assign _4369 = _4217 & _4368;
    assign _4370 = _4369 & _611;
    assign _4372 = _4370 & _4371;
    assign _4376 = _4372 & _4375;
    assign _4378 = _4376 & _4377;
    assign _4367 = _4363 & _4366;
    assign _4379 = _4367 | _4378;
    assign _4380 = _4379 | _124;
    assign _4387 = _4380 & _4386;
    assign _4390 = _4387 ? _4389 : _4383;
    assign _4392 = _71 ? _2257 : _4390;
    assign _66 = _4392;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4383 <= _2257;
        else
            _4383 <= _66;
    end
    assign _4440 = _4434 + _4388;
    assign _4436 = _4434 == _2255;
    assign _4437 = ~ _4436;
    assign _4428 = ~ g_rx_push;
    assign _4425 = _3170 == _4060;
    assign _4426 = ~ _4425;
    assign _4422 = _2398 | _1311;
    assign _4419 = ~ _3133;
    assign _4420 = _4289 & _4419;
    assign _4421 = _4420 & _541;
    assign _4423 = _4421 & _4422;
    assign _4427 = _4423 & _4426;
    assign _4429 = _4427 & _4428;
    assign _4366 = _545 ? _4365 : _1226;
    assign _4417 = _4414 & _4366;
    assign _4418 = _4416 | _4417;
    assign _4430 = _4418 | _4429;
    assign _4431 = _4430 | _123;
    assign _4438 = _4431 & _4437;
    assign _4441 = _4438 ? _4440 : _4434;
    assign _4443 = _71 ? _2257 : _4441;
    assign _67 = _4443;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4434 <= _2257;
        else
            _4434 <= _67;
    end
    assign _4470 = _4464 + _4388;
    assign _4466 = _4464 == _2255;
    assign _4467 = ~ _4466;
    assign _4460 = _4457 & _1226;
    assign _4461 = _4459 | _4460;
    assign _4468 = _4461 & _4467;
    assign _4471 = _4468 ? _4470 : _4464;
    assign _4473 = _71 ? _2257 : _4471;
    assign _68 = _4473;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4464 <= _2257;
        else
            _4464 <= _68;
    end
    assign _4485 = _4479 + _4388;
    assign _4481 = _4479 == _2255;
    assign _4482 = ~ _4481;
    assign _4483 = _4476 & _4482;
    assign _4486 = _4483 ? _4485 : _4479;
    assign _4488 = _71 ? _2257 : _4486;
    assign _69 = _4488;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4479 <= _2257;
        else
            _4479 <= _69;
    end
    assign _4511 = _4505 + _4388;
    assign _4507 = _4505 == _2255;
    assign _4508 = ~ _4507;
    assign _4502 = f_cov_drop | _4501;
    assign _4509 = _4502 & _4508;
    assign _4512 = _4509 ? _4511 : _4505;
    assign _71 = host_drop_clear;
    assign _4514 = _71 ? _2257 : _4512;
    assign _72 = _4514;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4505 <= _2257;
        else
            _4505 <= _72;
    end
    assign _4515 = { _4505,
                     _4479,
                     _4464,
                     _4434,
                     _4383 };
    assign _4708 = _207 == _2257;
    assign _4709 = ~ _4708;
    assign _4706 = _258 == _2248;
    assign _4710 = _4706 & _4709;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4700 <= _2257;
        else
            _4700 <= _212;
    end
    assign _4691 = _212 & _74;
    assign _4692 = ~ _4691;
    assign _4693 = f_poe & _4692;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4696 <= _2257;
        else
            _4696 <= _4693;
    end
    assign _4678 = ~ _212;
    assign _74 = _4660;
    assign _4679 = _74 & _4678;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4682 <= _2257;
        else
            _4682 <= _4679;
    end
    assign _4697 = _4682 & _4696;
    assign _4701 = _4697 & _4700;
    assign _4703 = _4701 == _2257;
    assign _4704 = ~ _4703;
    assign _4675 = _4049 < f_beat;
    assign _4676 = f_in_fetch & _4675;
    assign _4672 = f_beat == _3811;
    assign _4673 = f_in_compute & _4672;
    assign _4677 = _4673 | _4676;
    assign _4668 = f_rx_used < f_rx_rc;
    assign _4666 = 5'b10000;
    assign _4667 = _4666 < f_rx_used;
    assign _4669 = _4667 | _4668;
    assign _4665 = _4666 < _547;
    assign _4670 = _4665 | _4669;
    assign f_trip_now = { _4670,
                          _4677,
                          _4704,
                          _4710 };
    assign _4712 = trip_r | f_trip_now;
    assign _4714 = _101 ? _2020 : _4712;
    assign _75 = _4714;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            trip_r <= _2020;
        else
            trip_r <= _75;
    end
    assign _4754 = 32'b00000000000000000000000000000000;
    assign _4932 = 32'b00000000010000000000000000000111;
    assign _4930 = _4926[31:31];
    assign _4933 = _4930 ? _4932 : _4754;
    assign _4922 = _4918[31:31];
    assign _4925 = _4922 ? _4932 : _4754;
    assign _4914 = _4910[31:31];
    assign _4917 = _4914 ? _4932 : _4754;
    assign _4906 = _4902[31:31];
    assign _4909 = _4906 ? _4932 : _4754;
    assign _4898 = _4894[31:31];
    assign _4901 = _4898 ? _4932 : _4754;
    assign _4890 = _4886[31:31];
    assign _4893 = _4890 ? _4932 : _4754;
    assign _4882 = _4878[31:31];
    assign _4885 = _4882 ? _4932 : _4754;
    assign _4874 = _4870[31:31];
    assign _4877 = _4874 ? _4932 : _4754;
    assign _4866 = _4862[31:31];
    assign _4869 = _4866 ? _4932 : _4754;
    assign _4858 = _4854[31:31];
    assign _4861 = _4858 ? _4932 : _4754;
    assign _4850 = _4846[31:31];
    assign _4853 = _4850 ? _4932 : _4754;
    assign _4842 = _4838[31:31];
    assign _4845 = _4842 ? _4932 : _4754;
    assign _4834 = _4830[31:31];
    assign _4837 = _4834 ? _4932 : _4754;
    assign _4826 = _4822[31:31];
    assign _4829 = _4826 ? _4932 : _4754;
    assign _4818 = _4814[31:31];
    assign _4821 = _4818 ? _4932 : _4754;
    assign _4810 = _4806[31:31];
    assign _4813 = _4810 ? _4932 : _4754;
    assign _4802 = _4798[31:31];
    assign _4805 = _4802 ? _4932 : _4754;
    assign _4794 = _4790[31:31];
    assign _4797 = _4794 ? _4932 : _4754;
    assign _4786 = _4782[31:31];
    assign _4789 = _4786 ? _4932 : _4754;
    assign _4778 = _4774[31:31];
    assign _4781 = _4778 ? _4932 : _4754;
    assign _4770 = _181[7:0];
    assign _4769 = _181[15:10];
    assign _4767 = { _4722,
                     _4722 };
    assign _4768 = _4766 & _4767;
    assign _4771 = { _4722,
                     _4751,
                     _4761,
                     _4768,
                     _4769,
                     _4770 };
    assign _4773 = { _4771,
                     _2264 };
    assign _4774 = _4755 ^ _4773;
    assign _4775 = _4774[30:0];
    assign _4777 = { _4775,
                     _2012 };
    assign _4782 = _4777 ^ _4781;
    assign _4783 = _4782[30:0];
    assign _4785 = { _4783,
                     _2012 };
    assign _4790 = _4785 ^ _4789;
    assign _4791 = _4790[30:0];
    assign _4793 = { _4791,
                     _2012 };
    assign _4798 = _4793 ^ _4797;
    assign _4799 = _4798[30:0];
    assign _4801 = { _4799,
                     _2012 };
    assign _4806 = _4801 ^ _4805;
    assign _4807 = _4806[30:0];
    assign _4809 = { _4807,
                     _2012 };
    assign _4814 = _4809 ^ _4813;
    assign _4815 = _4814[30:0];
    assign _4817 = { _4815,
                     _2012 };
    assign _4822 = _4817 ^ _4821;
    assign _4823 = _4822[30:0];
    assign _4825 = { _4823,
                     _2012 };
    assign _4830 = _4825 ^ _4829;
    assign _4831 = _4830[30:0];
    assign _4833 = { _4831,
                     _2012 };
    assign _4838 = _4833 ^ _4837;
    assign _4839 = _4838[30:0];
    assign _4841 = { _4839,
                     _2012 };
    assign _4846 = _4841 ^ _4845;
    assign _4847 = _4846[30:0];
    assign _4849 = { _4847,
                     _2012 };
    assign _4854 = _4849 ^ _4853;
    assign _4855 = _4854[30:0];
    assign _4857 = { _4855,
                     _2012 };
    assign _4862 = _4857 ^ _4861;
    assign _4863 = _4862[30:0];
    assign _4865 = { _4863,
                     _2012 };
    assign _4870 = _4865 ^ _4869;
    assign _4871 = _4870[30:0];
    assign _4873 = { _4871,
                     _2012 };
    assign _4878 = _4873 ^ _4877;
    assign _4879 = _4878[30:0];
    assign _4881 = { _4879,
                     _2012 };
    assign _4886 = _4881 ^ _4885;
    assign _4887 = _4886[30:0];
    assign _4889 = { _4887,
                     _2012 };
    assign _4894 = _4889 ^ _4893;
    assign _4895 = _4894[30:0];
    assign _4897 = { _4895,
                     _2012 };
    assign _4902 = _4897 ^ _4901;
    assign _4903 = _4902[30:0];
    assign _4905 = { _4903,
                     _2012 };
    assign _4910 = _4905 ^ _4909;
    assign _4911 = _4910[30:0];
    assign _4913 = { _4911,
                     _2012 };
    assign _4918 = _4913 ^ _4917;
    assign _4919 = _4918[30:0];
    assign _4921 = { _4919,
                     _2012 };
    assign _4926 = _4921 ^ _4925;
    assign _4927 = _4926[30:0];
    assign _4929 = { _4927,
                     _2012 };
    assign _4934 = _4929 ^ _4933;
    assign _4752 = _4722 | _4751;
    assign _4935 = _4752 ? _4934 : _4755;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4717 <= _2012;
        else
            _4717 <= f_start_ok;
    end
    assign _4718 = f_start_ok | _4717;
    assign _4937 = _4718 ? _4754 : _4935;
    assign _77 = _4937;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4755 <= _4754;
        else
            _4755 <= _77;
    end
    assign _3983 = _3154 & _3982;
    assign _3995 = _3983 & _3994;
    assign _3935 = _2826 & _3934;
    assign _3947 = _3935 & _3946;
    assign _4943 = _3947 | _3995;
    assign _4942 = _4941 & f_tx_empty;
    assign _4944 = _4942 | _4943;
    assign _4949 = _4944 ? _4069 : _4947;
    assign _4951 = _101 ? _2012 : _4949;
    assign _79 = _4951;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4947 <= _2012;
        else
            _4947 <= _79;
    end
    assign _4967 = _4941 & _4966;
    assign _4972 = _4967 ? _4069 : _4970;
    assign _4974 = _101 ? _2012 : _4972;
    assign _81 = _4974;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4970 <= _2012;
        else
            _4970 <= _81;
    end
    assign _4975 = { _2399,
                     _2348 };
    assign _5043 = _5039 ? _5031 : _5042;
    assign _5045 = _101 ? _4060 : _5043;
    assign _86 = _5045;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5042 <= _4060;
        else
            _5042 <= _86;
    end
    assign _5038 = ~ _5037;
    assign _5028 = _4983 ? _4058 : _4055;
    assign _5025 = _5000 ? _4053 : _4049;
    assign _5029 = _4995 ? _5028 : _5025;
    assign _5021 = _5012 ? _4047 : _3801;
    assign _5022 = _5014 ? _5021 : _3811;
    assign _5030 = _5008 ? _5029 : _5022;
    assign _5013 = _352 & _545;
    assign _5009 = _615 | _95;
    assign _5010 = _5009 | _93;
    assign _5011 = _5010 | _391;
    assign _5012 = f_sweeping & _5011;
    assign _5014 = _5012 | _5013;
    assign _5015 = _5014 | _3237;
    assign _5002 = _230 & _228;
    assign _5003 = ~ _5002;
    assign _5001 = f_image_valid & _3868;
    assign _5004 = _5001 & _5003;
    assign _5005 = ~ _5004;
    assign _5006 = _681 & _5005;
    assign _4998 = _89[1:1];
    assign _4999 = _4998 & _2399;
    assign _89 = host_lane_we;
    assign _4996 = _89[0:0];
    assign _4997 = _4996 & _2348;
    assign _5000 = _4997 | _4999;
    assign _5007 = _5000 | _5006;
    assign _90 = _747;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tw_v <= _2012;
        else
            f_tw_v <= _90;
    end
    assign _4992 = _95 | _93;
    assign _4993 = _4992 & f_tw_v;
    assign _91 = f_s1_v;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_s2_v <= _2012;
        else
            f_s2_v <= _91;
    end
    assign _4988 = f_s1_v | f_s2_v;
    assign _4989 = _4988 | f_wt_v;
    assign _4987 = _95 & _711;
    assign _4990 = _4987 & _4989;
    assign _4985 = ~ _711;
    assign _93 = host_cov_re;
    assign _95 = host_cov_we;
    assign _4984 = _95 | _93;
    assign _4986 = _4984 & _4985;
    assign _4991 = _4986 | _4990;
    assign _4994 = _4991 | _4993;
    assign _4982 = ~ _711;
    assign _97 = host_two_we;
    assign _99 = host_tbl_we;
    assign _4976 = _615 | _479;
    assign _4977 = _4976 | _477;
    assign _4978 = _4977 | _475;
    assign _4979 = _4978 | _473;
    assign _4980 = _4979 | _99;
    assign _4981 = _4980 | _97;
    assign _4983 = _4981 & _4982;
    assign _4995 = _4983 | _4994;
    assign _5008 = _4995 | _5007;
    assign _5016 = _5008 | _5015;
    assign _5031 = _5016 ? _5030 : _4060;
    assign _5033 = _5031 == _4060;
    assign _5034 = ~ _5033;
    assign _5039 = _5034 & _5038;
    assign _5047 = _5039 ? _4069 : _5037;
    assign _101 = host_err_clear;
    assign _5049 = _101 ? _2012 : _5047;
    assign _102 = _5049;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5037 <= _2012;
        else
            _5037 <= _102;
    end
    assign _5096 = _3878 ? _2012 : _5094;
    assign _4500 = ~ _106;
    assign _5051 = _2306 + _4388;
    assign _5052 = _747 ? _5051 : _2306;
    assign _5054 = _3878 ? _2257 : _5052;
    assign _104 = _5054;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2306 <= _2257;
        else
            _2306 <= _104;
    end
    assign _5061 = _2306 == _2255;
    assign _5063 = _5061 ? _4069 : tr_full;
    assign _106 = host_trace_wrap;
    assign _745 = ~ tr_full;
    assign _746 = _745 | _106;
    assign _738 = 24'b111111111111111111111111;
    assign _5057 = 24'b000000000000000000000001;
    assign _5056 = f_tr_gap + _5057;
    assign _5058 = _741 ? _5057 : _5056;
    assign _5059 = _713 ? _5058 : f_tr_gap;
    assign _107 = _5059;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tr_gap <= _749;
        else
            f_tr_gap <= _107;
    end
    assign _739 = f_tr_gap == _738;
    assign _734 = f_tr_first | _733;
    assign _740 = _734 | _739;
    assign _741 = _713 & _740;
    assign _747 = _741 & _746;
    assign _5064 = _747 ? _5063 : tr_full;
    assign _5066 = _3878 ? _2012 : _5064;
    assign _108 = _5066;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            tr_full <= _2012;
        else
            tr_full <= _108;
    end
    assign _110 = host_trace_mask;
    assign _728 = f_pins_c ^ _727;
    assign _729 = _728 & _110;
    assign _731 = _729 == _2257;
    assign _732 = ~ _731;
    assign _5068 = _713 ? _2012 : f_tr_first;
    assign _5070 = _3878 ? _4069 : _5068;
    assign _111 = _5070;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tr_first <= _2012;
        else
            f_tr_first <= _111;
    end
    assign _717 = ~ f_tr_first;
    assign _712 = ~ _711;
    assign _713 = f_tr_on & _712;
    assign _718 = _713 & _717;
    assign _733 = _718 & _732;
    assign _4499 = _733 & tr_full;
    assign _4501 = _4499 & _4500;
    assign _4497 = ~ _4496;
    assign _4491 = f_s1_v | f_wt_v;
    assign _1990 = 26'b00000000000000000000000000;
    assign _1985 = ~ f_in_compute;
    assign _1986 = { _1985,
                     _1985 };
    assign _1987 = { _1986,
                     _1986 };
    always @* begin
        case (f_winner)
        0:
            _1982 = f_adjage0;
        1:
            _1982 = f_adjage1;
        2:
            _1982 = f_adjage2;
        default:
            _1982 = f_adjage3;
        endcase
    end
    assign _1988 = _1982 & _1987;
    assign _5077 = _2000 == _2007;
    assign _5073 = _2000[12:0];
    assign _1997 = ~ f_in_compute;
    assign _1998 = { _1997,
                     _1997 };
    always @* begin
        case (f_winner)
        0:
            _1996 = _837;
        1:
            _1996 = _1513;
        2:
            _1996 = _1726;
        default:
            _1996 = _1995;
        endcase
    end
    assign _1999 = _1996 & _1998;
    always @* begin
        case (_1999)
        0:
            _2000 = f_clk0;
        1:
            _2000 = x_v9;
        2:
            _2000 = x_v8;
        default:
            _2000 = x_v8;
        endcase
    end
    assign _5072 = _1994 < _2000;
    assign _5075 = _5072 ? _2003 : _5073;
    assign _5078 = { f_cov_addr,
                     _5075,
                     _5077,
                     _1988 };
    assign _5079 = _4496 ? _5078 : f_wt_d;
    assign _112 = _5079;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_wt_d <= _1990;
        else
            f_wt_d <= _112;
    end
    assign _5080 = f_wt_d[25:18];
    assign _5081 = _761 ? _5080 : f_cov_addr;
    assign _113 = _5081;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_s1_addr <= _2257;
        else
            f_s1_addr <= _113;
    end
    assign _2228 = f_winner[0:0];
    assign _2229 = f_in_compute ? f_cmp_no : _2228;
    assign _2225 = f_slot ? _2224 : _2221;
    assign _2226 = _2218 + _2225;
    assign _2217 = f_slot ? _2216 : _2244;
    assign _2212 = { gnd,
                     x_v2 };
    assign _2218 = _2212 + _2217;
    assign _2210 = ~ f_in_compute;
    assign _2209 = f_winner[1:1];
    assign _2211 = _2209 & _2210;
    assign _2227 = _2211 ? _2226 : _2218;
    assign f_cov_addr = { _2227,
                          _2229 };
    assign _2234 = f_cov_addr == f_s1_addr;
    assign _5086 = ~ f_s1_v;
    assign _5082 = ~ _761;
    assign _5083 = f_wt_v & _5082;
    assign _760 = ~ f_s1_v;
    assign _761 = f_wt_v & _760;
    assign _4494 = ~ f_wt_v;
    assign _4495 = _4494 | _761;
    assign _115 = host_cov_wait;
    assign _4493 = _4492 & _115;
    assign _4496 = _4493 & _4495;
    assign _5084 = _4496 | _5083;
    assign _116 = _5084;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_wt_v <= _2012;
        else
            f_wt_v <= _116;
    end
    assign _5085 = f_cov_fire | f_wt_v;
    assign _5087 = _5085 & _5086;
    assign _117 = _5087;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_s1_v <= _2012;
        else
            f_s1_v <= _117;
    end
    assign _2208 = f_cov_fire & f_s1_v;
    assign _2235 = _2208 & _2234;
    assign _4489 = ~ _2235;
    assign _5088 = _3878 ? _230 : f_tr_on;
    assign _118 = _5088;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tr_on <= _2012;
        else
            f_tr_on <= _118;
    end
    assign _2206 = ~ f_tr_on;
    assign _2204 = _2203 | f_cmp_fire;
    assign _2205 = _2204 & _228;
    assign f_cov_fire = _2205 & _2206;
    assign _4490 = f_cov_fire & _4489;
    assign _4492 = _4490 & _4491;
    assign f_cov_drop = _4492 & _4497;
    assign _5089 = f_cov_drop | _4501;
    assign _5094 = _5089 ? _4069 : _5092;
    assign _5097 = f_start_ok ? _5096 : _5094;
    assign _119 = _5097;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5092 <= _2012;
        else
            _5092 <= _119;
    end
    assign _5104 = _3878 ? _2012 : _5102;
    assign _4476 = _415 & _4475;
    assign _5102 = _4476 ? _4069 : _5100;
    assign _5105 = f_start_ok ? _5104 : _5102;
    assign _121 = _5105;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5100 <= _2012;
        else
            _5100 <= _121;
    end
    assign _5123 = _3878 ? _2012 : _5121;
    assign _5106 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _5106;
    assign _123 = f_pkt_drop1;
    assign _5108 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _5108;
    assign _124 = f_pkt_drop0;
    assign _5115 = _124 | _123;
    assign _5113 = _546 & _4365;
    assign _4458 = ~ _4457;
    assign _4451 = f_eng_wait & f_eng_push;
    assign _4459 = _4451 & _4458;
    assign _4415 = ~ _4414;
    assign _4411 = _4395 & _4410;
    assign _4416 = _4411 & _4415;
    assign _5110 = _4416 | _4459;
    assign _125 = _5110;
    assign _5111 = f_rx_push & _1226;
    assign _5112 = _5111 | _125;
    assign _5114 = _5112 | _5113;
    assign _5116 = _5114 | _5115;
    assign _5121 = _5116 ? _4069 : _5119;
    assign _5124 = f_start_ok ? _5123 : _5121;
    assign _126 = _5124;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5119 <= _2012;
        else
            _5119 <= _126;
    end
    assign _5135 = _3878 ? _2012 : _5133;
    assign _5125 = f_rec[52:52];
    assign _5126 = f_entry_now & _5125;
    assign _5131 = _5126 ? _4069 : _5129;
    assign _130 = host_irq_ack;
    assign _5133 = _130 ? _2012 : _5131;
    assign _5136 = f_start_ok ? _5135 : _5133;
    assign _131 = _5136;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5129 <= _2012;
        else
            _5129 <= _131;
    end
    assign _5175 = _690 & _132;
    assign _5158 = ~ f_slot;
    assign _5146 = f_policy == _3833;
    assign _5148 = _5146 ? _4069 : _133;
    assign _5144 = f_policy == _4114;
    assign _5150 = _5144 ? _4069 : _5148;
    assign _5151 = f_viol_now ? _5150 : _133;
    assign _5152 = _2203 ? _133 : _5151;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5139 <= _2012;
        else
            if (f_slot)
                _5139 <= _134;
    end
    assign _132 = _5139;
    assign _5140 = f_slot ? _132 : _135;
    assign _133 = _5140;
    assign _5142 = x_v0 == _2249;
    assign _5153 = _5142 ? _5152 : _133;
    assign _5155 = f_start_ok ? _2012 : _5153;
    assign _134 = _5155;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5159 <= _2012;
        else
            if (_5158)
                _5159 <= _134;
    end
    assign _135 = _5159;
    assign _5172 = ~ _5171;
    assign _137 = host_tx_wm;
    assign _5166 = _137 < _547;
    assign _5167 = ~ _5166;
    assign _139 = host_tx_wm_en;
    assign _5168 = _139 & _5167;
    assign _5162 = 5'b00001;
    assign _5160 = 5'b00000;
    assign _141 = host_rx_wm;
    assign _5161 = _141 == _5160;
    assign _5163 = _5161 ? _5162 : _141;
    assign _5164 = f_rx_rc < _5163;
    assign _5165 = ~ _5164;
    assign _5169 = _5165 | _5168;
    assign _5173 = _5169 | _5172;
    assign _5174 = _5173 | _135;
    assign _5176 = _5174 | _5175;
    assign _5177 = _5176 | _5129;
    assign _144 = ram_cov_rdata;
    assign _5178 = ~ f_sweeping;
    assign _5179 = _711 & _5178;
    assign _5181 = _5179 ? _144 : _4754;
    assign _5901 = _5186 == _3833;
    assign _5902 = _5183 & _5901;
    assign _5899 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5903 <= _5899;
        else
            if (_5902)
                _5903 <= _181;
    end
    assign _5895 = _5186 == _2249;
    assign _5896 = _5183 & _5895;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5897 <= _5899;
        else
            if (_5896)
                _5897 <= _181;
    end
    assign _5889 = _5186 == _2248;
    assign _5890 = _5183 & _5889;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5891 <= _5899;
        else
            if (_5890)
                _5891 <= _181;
    end
    assign _5188 = _5186 + _2248;
    assign _5189 = _5183 ? _5188 : _5186;
    assign _147 = _5189;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5186 <= _4114;
        else
            _5186 <= _147;
    end
    assign _5883 = _5186 == _4114;
    assign _5884 = _5183 & _5883;
    assign _5857 = _5854[30:0];
    assign _5853 = _5740 - _5848;
    assign _5197 = 27'b000000000000000000000000000;
    assign _5199 = 27'b000000000000000000000000001;
    assign _5200 = ts_hi_m1_n - _5199;
    assign _5194 = 5'b11111;
    assign _5193 = ts_reg[4:0];
    assign _5195 = _5193 == _5194;
    assign _5201 = _5195 ? _5200 : ts_hi_m1_n;
    assign _148 = _5201;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            ts_hi_m1_n <= _5197;
        else
            ts_hi_m1_n <= _148;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5850 = ts_reg[31:5];
    assign _5847 = { _5845,
                     gnd };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5236 <= _2020;
        else
            _5236 <= x_o46;
    end
    assign _5228 = _5217 ? _5219 : x_v46;
    assign _5229 = _5212 ? _4129 : _5228;
    assign _5224 = _5217 ? _5219 : x_v46;
    assign _5225 = _5212 ? _4129 : _5224;
    assign _5226 = f_late ? _5225 : x_v46;
    assign _5219 = x_v46 + _4129;
    assign _5215 = x_v46 == _4125;
    assign _5216 = ~ _5215;
    assign _5213 = x_v38[0:0];
    assign _5217 = _5213 & _5216;
    assign _5220 = _5217 ? _5219 : x_v46;
    assign _5210 = x_v38[0:0];
    assign _5211 = ~ _5210;
    assign _5208 = f_changed[0:0];
    assign _5207 = f_chg_now[0:0];
    assign _5209 = _5207 & _5208;
    assign _5212 = _5209 & _5211;
    assign _5222 = _5212 ? _4129 : _5220;
    assign _5206 = x_v0 == _3833;
    assign _5223 = _5206 ? _5222 : x_v46;
    assign _5204 = x_v0 == _2249;
    assign _5227 = _5204 ? _5226 : _5223;
    assign _5203 = x_v0 == _2248;
    assign _5230 = _5203 ? _5229 : _5227;
    assign _149 = _5230;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o46 <= _2020;
        else
            x_o46 <= _149;
    end
    assign _5237 = _690 ? _5236 : x_o46;
    assign x_v46 = _5237;
    assign _5838 = x_v38[0:0];
    assign _5840 = _5838 ? x_v46 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5270 <= _2020;
        else
            _5270 <= x_o45;
    end
    assign _5262 = _5251 ? _5253 : x_v45;
    assign _5263 = _5246 ? _4129 : _5262;
    assign _5258 = _5251 ? _5253 : x_v45;
    assign _5259 = _5246 ? _4129 : _5258;
    assign _5260 = f_late ? _5259 : x_v45;
    assign _5253 = x_v45 + _4129;
    assign _5249 = x_v45 == _4125;
    assign _5250 = ~ _5249;
    assign _5247 = x_v38[1:1];
    assign _5251 = _5247 & _5250;
    assign _5254 = _5251 ? _5253 : x_v45;
    assign _5244 = x_v38[1:1];
    assign _5245 = ~ _5244;
    assign _5242 = f_changed[1:1];
    assign _5241 = f_chg_now[1:1];
    assign _5243 = _5241 & _5242;
    assign _5246 = _5243 & _5245;
    assign _5256 = _5246 ? _4129 : _5254;
    assign _5240 = x_v0 == _3833;
    assign _5257 = _5240 ? _5256 : x_v45;
    assign _5239 = x_v0 == _2249;
    assign _5261 = _5239 ? _5260 : _5257;
    assign _5238 = x_v0 == _2248;
    assign _5264 = _5238 ? _5263 : _5261;
    assign _151 = _5264;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o45 <= _2020;
        else
            x_o45 <= _151;
    end
    assign _5271 = _690 ? _5270 : x_o45;
    assign x_v45 = _5271;
    assign _5835 = x_v38[1:1];
    assign _5837 = _5835 ? x_v45 : _2020;
    assign _5841 = _5797 ? _5840 : _5837;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5304 <= _2020;
        else
            _5304 <= x_o44;
    end
    assign _5296 = _5285 ? _5287 : x_v44;
    assign _5297 = _5280 ? _4129 : _5296;
    assign _5292 = _5285 ? _5287 : x_v44;
    assign _5293 = _5280 ? _4129 : _5292;
    assign _5294 = f_late ? _5293 : x_v44;
    assign _5287 = x_v44 + _4129;
    assign _5283 = x_v44 == _4125;
    assign _5284 = ~ _5283;
    assign _5281 = x_v38[2:2];
    assign _5285 = _5281 & _5284;
    assign _5288 = _5285 ? _5287 : x_v44;
    assign _5278 = x_v38[2:2];
    assign _5279 = ~ _5278;
    assign _5276 = f_changed[2:2];
    assign _5275 = f_chg_now[2:2];
    assign _5277 = _5275 & _5276;
    assign _5280 = _5277 & _5279;
    assign _5290 = _5280 ? _4129 : _5288;
    assign _5274 = x_v0 == _3833;
    assign _5291 = _5274 ? _5290 : x_v44;
    assign _5273 = x_v0 == _2249;
    assign _5295 = _5273 ? _5294 : _5291;
    assign _5272 = x_v0 == _2248;
    assign _5298 = _5272 ? _5297 : _5295;
    assign _153 = _5298;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o44 <= _2020;
        else
            x_o44 <= _153;
    end
    assign _5305 = _690 ? _5304 : x_o44;
    assign x_v44 = _5305;
    assign _5831 = x_v38[2:2];
    assign _5833 = _5831 ? x_v44 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5338 <= _2020;
        else
            _5338 <= x_o43;
    end
    assign _5330 = _5319 ? _5321 : x_v43;
    assign _5331 = _5314 ? _4129 : _5330;
    assign _5326 = _5319 ? _5321 : x_v43;
    assign _5327 = _5314 ? _4129 : _5326;
    assign _5328 = f_late ? _5327 : x_v43;
    assign _5321 = x_v43 + _4129;
    assign _5317 = x_v43 == _4125;
    assign _5318 = ~ _5317;
    assign _5315 = x_v38[3:3];
    assign _5319 = _5315 & _5318;
    assign _5322 = _5319 ? _5321 : x_v43;
    assign _5312 = x_v38[3:3];
    assign _5313 = ~ _5312;
    assign _5310 = f_changed[3:3];
    assign _5309 = f_chg_now[3:3];
    assign _5311 = _5309 & _5310;
    assign _5314 = _5311 & _5313;
    assign _5324 = _5314 ? _4129 : _5322;
    assign _5308 = x_v0 == _3833;
    assign _5325 = _5308 ? _5324 : x_v43;
    assign _5307 = x_v0 == _2249;
    assign _5329 = _5307 ? _5328 : _5325;
    assign _5306 = x_v0 == _2248;
    assign _5332 = _5306 ? _5331 : _5329;
    assign _155 = _5332;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o43 <= _2020;
        else
            x_o43 <= _155;
    end
    assign _5339 = _690 ? _5338 : x_o43;
    assign x_v43 = _5339;
    assign _5828 = x_v38[3:3];
    assign _5830 = _5828 ? x_v43 : _2020;
    assign _5834 = _5800 ? _5833 : _5830;
    assign _5842 = _5799 ? _5841 : _5834;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5372 <= _2020;
        else
            _5372 <= x_o42;
    end
    assign _5364 = _5353 ? _5355 : x_v42;
    assign _5365 = _5348 ? _4129 : _5364;
    assign _5360 = _5353 ? _5355 : x_v42;
    assign _5361 = _5348 ? _4129 : _5360;
    assign _5362 = f_late ? _5361 : x_v42;
    assign _5355 = x_v42 + _4129;
    assign _5351 = x_v42 == _4125;
    assign _5352 = ~ _5351;
    assign _5349 = x_v38[4:4];
    assign _5353 = _5349 & _5352;
    assign _5356 = _5353 ? _5355 : x_v42;
    assign _5346 = x_v38[4:4];
    assign _5347 = ~ _5346;
    assign _5344 = f_changed[4:4];
    assign _5343 = f_chg_now[4:4];
    assign _5345 = _5343 & _5344;
    assign _5348 = _5345 & _5347;
    assign _5358 = _5348 ? _4129 : _5356;
    assign _5342 = x_v0 == _3833;
    assign _5359 = _5342 ? _5358 : x_v42;
    assign _5341 = x_v0 == _2249;
    assign _5363 = _5341 ? _5362 : _5359;
    assign _5340 = x_v0 == _2248;
    assign _5366 = _5340 ? _5365 : _5363;
    assign _157 = _5366;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o42 <= _2020;
        else
            x_o42 <= _157;
    end
    assign _5373 = _690 ? _5372 : x_o42;
    assign x_v42 = _5373;
    assign _5823 = x_v38[4:4];
    assign _5825 = _5823 ? x_v42 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5406 <= _2020;
        else
            _5406 <= x_o41;
    end
    assign _5398 = _5387 ? _5389 : x_v41;
    assign _5399 = _5382 ? _4129 : _5398;
    assign _5394 = _5387 ? _5389 : x_v41;
    assign _5395 = _5382 ? _4129 : _5394;
    assign _5396 = f_late ? _5395 : x_v41;
    assign _5389 = x_v41 + _4129;
    assign _5385 = x_v41 == _4125;
    assign _5386 = ~ _5385;
    assign _5383 = x_v38[5:5];
    assign _5387 = _5383 & _5386;
    assign _5390 = _5387 ? _5389 : x_v41;
    assign _5380 = x_v38[5:5];
    assign _5381 = ~ _5380;
    assign _5378 = f_changed[5:5];
    assign _5377 = f_chg_now[5:5];
    assign _5379 = _5377 & _5378;
    assign _5382 = _5379 & _5381;
    assign _5392 = _5382 ? _4129 : _5390;
    assign _5376 = x_v0 == _3833;
    assign _5393 = _5376 ? _5392 : x_v41;
    assign _5375 = x_v0 == _2249;
    assign _5397 = _5375 ? _5396 : _5393;
    assign _5374 = x_v0 == _2248;
    assign _5400 = _5374 ? _5399 : _5397;
    assign _159 = _5400;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o41 <= _2020;
        else
            x_o41 <= _159;
    end
    assign _5407 = _690 ? _5406 : x_o41;
    assign x_v41 = _5407;
    assign _5820 = x_v38[5:5];
    assign _5822 = _5820 ? x_v41 : _2020;
    assign _5826 = _5804 ? _5825 : _5822;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5440 <= _2020;
        else
            _5440 <= x_o40;
    end
    assign _5432 = _5421 ? _5423 : x_v40;
    assign _5433 = _5416 ? _4129 : _5432;
    assign _5428 = _5421 ? _5423 : x_v40;
    assign _5429 = _5416 ? _4129 : _5428;
    assign _5430 = f_late ? _5429 : x_v40;
    assign _5423 = x_v40 + _4129;
    assign _5419 = x_v40 == _4125;
    assign _5420 = ~ _5419;
    assign _5417 = x_v38[6:6];
    assign _5421 = _5417 & _5420;
    assign _5424 = _5421 ? _5423 : x_v40;
    assign _5414 = x_v38[6:6];
    assign _5415 = ~ _5414;
    assign _5412 = f_changed[6:6];
    assign _5411 = f_chg_now[6:6];
    assign _5413 = _5411 & _5412;
    assign _5416 = _5413 & _5415;
    assign _5426 = _5416 ? _4129 : _5424;
    assign _5410 = x_v0 == _3833;
    assign _5427 = _5410 ? _5426 : x_v40;
    assign _5409 = x_v0 == _2249;
    assign _5431 = _5409 ? _5430 : _5427;
    assign _5408 = x_v0 == _2248;
    assign _5434 = _5408 ? _5433 : _5431;
    assign _161 = _5434;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o40 <= _2020;
        else
            x_o40 <= _161;
    end
    assign _5441 = _690 ? _5440 : x_o40;
    assign x_v40 = _5441;
    assign _5816 = x_v38[6:6];
    assign _5818 = _5816 ? x_v40 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5474 <= _2020;
        else
            _5474 <= x_o39;
    end
    assign _5466 = _5455 ? _5457 : x_v39;
    assign _5467 = _5450 ? _4129 : _5466;
    assign _5462 = _5455 ? _5457 : x_v39;
    assign _5463 = _5450 ? _4129 : _5462;
    assign _5464 = f_late ? _5463 : x_v39;
    assign _5457 = x_v39 + _4129;
    assign _5453 = x_v39 == _4125;
    assign _5454 = ~ _5453;
    assign _5451 = x_v38[7:7];
    assign _5455 = _5451 & _5454;
    assign _5458 = _5455 ? _5457 : x_v39;
    assign _5448 = x_v38[7:7];
    assign _5449 = ~ _5448;
    assign _5446 = f_changed[7:7];
    assign _5445 = f_chg_now[7:7];
    assign _5447 = _5445 & _5446;
    assign _5450 = _5447 & _5449;
    assign _5460 = _5450 ? _4129 : _5458;
    assign _5444 = x_v0 == _3833;
    assign _5461 = _5444 ? _5460 : x_v39;
    assign _5443 = x_v0 == _2249;
    assign _5465 = _5443 ? _5464 : _5461;
    assign _5442 = x_v0 == _2248;
    assign _5468 = _5442 ? _5467 : _5465;
    assign _163 = _5468;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o39 <= _2020;
        else
            x_o39 <= _163;
    end
    assign _5475 = _690 ? _5474 : x_o39;
    assign x_v39 = _5475;
    assign _5813 = x_v38[7:7];
    assign _5815 = _5813 ? x_v39 : _2020;
    assign _5819 = _5807 ? _5818 : _5815;
    assign _5827 = _5806 ? _5826 : _5819;
    assign _5843 = _5803 ? _5842 : _5827;
    assign _5808 = _1469[7:7];
    assign _5807 = _1469[6:6];
    assign _5809 = _5807 | _5808;
    assign _5805 = _1469[5:5];
    assign _5804 = _1469[4:4];
    assign _5806 = _5804 | _5805;
    assign _5810 = _5806 | _5809;
    assign _5801 = _1469[3:3];
    assign _5800 = _1469[2:2];
    assign _5802 = _5800 | _5801;
    assign _5798 = _1469[1:1];
    assign _5797 = _1469[0:0];
    assign _5799 = _5797 | _5798;
    assign _5803 = _5799 | _5802;
    assign _5811 = _5803 | _5810;
    assign _5844 = _5811 ? _5843 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5507 <= _2020;
        else
            _5507 <= x_o29;
    end
    assign _5499 = _5487 ? _5489 : f_age0;
    assign _5500 = _5482 ? _4129 : _5499;
    assign _5495 = _5487 ? _5489 : f_age0;
    assign _5496 = _5482 ? _4129 : _5495;
    assign _5497 = f_late ? _5496 : _2020;
    assign _5489 = f_age0 + _4129;
    assign _5485 = f_age0 == _4125;
    assign _5486 = ~ _5485;
    assign _5483 = f_changed[0:0];
    assign _5487 = _5483 & _5486;
    assign _5490 = _5487 ? _5489 : f_age0;
    assign _5480 = f_changed[0:0];
    assign _5481 = ~ _5480;
    assign _5479 = f_chg_now[0:0];
    assign _5482 = _5479 & _5481;
    assign _5492 = _5482 ? _4129 : _5490;
    assign _5478 = x_v0 == _3833;
    assign _5493 = _5478 ? _5492 : f_age0;
    assign _5477 = x_v0 == _2249;
    assign _5498 = _5477 ? _5497 : _5493;
    assign _5476 = x_v0 == _2248;
    assign _5501 = _5476 ? _5500 : _5498;
    assign _165 = _5501;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o29 <= _2020;
        else
            x_o29 <= _165;
    end
    assign _5508 = _690 ? _5507 : x_o29;
    assign f_age0 = _5508;
    assign _5786 = f_watch[0:0];
    assign _5785 = f_changed[0:0];
    assign _5787 = _5785 & _5786;
    assign _5789 = _5787 ? f_age0 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5540 <= _2020;
        else
            _5540 <= x_o28;
    end
    assign _5532 = _5520 ? _5522 : f_age1;
    assign _5533 = _5515 ? _4129 : _5532;
    assign _5528 = _5520 ? _5522 : f_age1;
    assign _5529 = _5515 ? _4129 : _5528;
    assign _5530 = f_late ? _5529 : _2020;
    assign _5522 = f_age1 + _4129;
    assign _5518 = f_age1 == _4125;
    assign _5519 = ~ _5518;
    assign _5516 = f_changed[1:1];
    assign _5520 = _5516 & _5519;
    assign _5523 = _5520 ? _5522 : f_age1;
    assign _5513 = f_changed[1:1];
    assign _5514 = ~ _5513;
    assign _5512 = f_chg_now[1:1];
    assign _5515 = _5512 & _5514;
    assign _5525 = _5515 ? _4129 : _5523;
    assign _5511 = x_v0 == _3833;
    assign _5526 = _5511 ? _5525 : f_age1;
    assign _5510 = x_v0 == _2249;
    assign _5531 = _5510 ? _5530 : _5526;
    assign _5509 = x_v0 == _2248;
    assign _5534 = _5509 ? _5533 : _5531;
    assign _167 = _5534;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o28 <= _2020;
        else
            x_o28 <= _167;
    end
    assign _5541 = _690 ? _5540 : x_o28;
    assign f_age1 = _5541;
    assign _5781 = f_watch[1:1];
    assign _5780 = f_changed[1:1];
    assign _5782 = _5780 & _5781;
    assign _5784 = _5782 ? f_age1 : _2020;
    assign _5790 = _5784 < _5789;
    assign _5791 = _5790 ? _5789 : _5784;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5573 <= _2020;
        else
            _5573 <= x_o27;
    end
    assign _5565 = _5553 ? _5555 : f_age2;
    assign _5566 = _5548 ? _4129 : _5565;
    assign _5561 = _5553 ? _5555 : f_age2;
    assign _5562 = _5548 ? _4129 : _5561;
    assign _5563 = f_late ? _5562 : _2020;
    assign _5555 = f_age2 + _4129;
    assign _5551 = f_age2 == _4125;
    assign _5552 = ~ _5551;
    assign _5549 = f_changed[2:2];
    assign _5553 = _5549 & _5552;
    assign _5556 = _5553 ? _5555 : f_age2;
    assign _5546 = f_changed[2:2];
    assign _5547 = ~ _5546;
    assign _5545 = f_chg_now[2:2];
    assign _5548 = _5545 & _5547;
    assign _5558 = _5548 ? _4129 : _5556;
    assign _5544 = x_v0 == _3833;
    assign _5559 = _5544 ? _5558 : f_age2;
    assign _5543 = x_v0 == _2249;
    assign _5564 = _5543 ? _5563 : _5559;
    assign _5542 = x_v0 == _2248;
    assign _5567 = _5542 ? _5566 : _5564;
    assign _169 = _5567;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o27 <= _2020;
        else
            x_o27 <= _169;
    end
    assign _5574 = _690 ? _5573 : x_o27;
    assign f_age2 = _5574;
    assign _5774 = f_watch[2:2];
    assign _5773 = f_changed[2:2];
    assign _5775 = _5773 & _5774;
    assign _5777 = _5775 ? f_age2 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5606 <= _2020;
        else
            _5606 <= x_o26;
    end
    assign _5598 = _5586 ? _5588 : f_age3;
    assign _5599 = _5581 ? _4129 : _5598;
    assign _5594 = _5586 ? _5588 : f_age3;
    assign _5595 = _5581 ? _4129 : _5594;
    assign _5596 = f_late ? _5595 : _2020;
    assign _5588 = f_age3 + _4129;
    assign _5584 = f_age3 == _4125;
    assign _5585 = ~ _5584;
    assign _5582 = f_changed[3:3];
    assign _5586 = _5582 & _5585;
    assign _5589 = _5586 ? _5588 : f_age3;
    assign _5579 = f_changed[3:3];
    assign _5580 = ~ _5579;
    assign _5578 = f_chg_now[3:3];
    assign _5581 = _5578 & _5580;
    assign _5591 = _5581 ? _4129 : _5589;
    assign _5577 = x_v0 == _3833;
    assign _5592 = _5577 ? _5591 : f_age3;
    assign _5576 = x_v0 == _2249;
    assign _5597 = _5576 ? _5596 : _5592;
    assign _5575 = x_v0 == _2248;
    assign _5600 = _5575 ? _5599 : _5597;
    assign _171 = _5600;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o26 <= _2020;
        else
            x_o26 <= _171;
    end
    assign _5607 = _690 ? _5606 : x_o26;
    assign f_age3 = _5607;
    assign _5769 = f_watch[3:3];
    assign _5768 = f_changed[3:3];
    assign _5770 = _5768 & _5769;
    assign _5772 = _5770 ? f_age3 : _2020;
    assign _5778 = _5772 < _5777;
    assign _5779 = _5778 ? _5777 : _5772;
    assign _5792 = _5779 < _5791;
    assign _5793 = _5792 ? _5791 : _5779;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5639 <= _2020;
        else
            _5639 <= x_o25;
    end
    assign _5631 = _5619 ? _5621 : f_age4;
    assign _5632 = _5614 ? _4129 : _5631;
    assign _5627 = _5619 ? _5621 : f_age4;
    assign _5628 = _5614 ? _4129 : _5627;
    assign _5629 = f_late ? _5628 : _2020;
    assign _5621 = f_age4 + _4129;
    assign _5617 = f_age4 == _4125;
    assign _5618 = ~ _5617;
    assign _5615 = f_changed[4:4];
    assign _5619 = _5615 & _5618;
    assign _5622 = _5619 ? _5621 : f_age4;
    assign _5612 = f_changed[4:4];
    assign _5613 = ~ _5612;
    assign _5611 = f_chg_now[4:4];
    assign _5614 = _5611 & _5613;
    assign _5624 = _5614 ? _4129 : _5622;
    assign _5610 = x_v0 == _3833;
    assign _5625 = _5610 ? _5624 : f_age4;
    assign _5609 = x_v0 == _2249;
    assign _5630 = _5609 ? _5629 : _5625;
    assign _5608 = x_v0 == _2248;
    assign _5633 = _5608 ? _5632 : _5630;
    assign _173 = _5633;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o25 <= _2020;
        else
            x_o25 <= _173;
    end
    assign _5640 = _690 ? _5639 : x_o25;
    assign f_age4 = _5640;
    assign _5760 = f_watch[4:4];
    assign _5759 = f_changed[4:4];
    assign _5761 = _5759 & _5760;
    assign _5763 = _5761 ? f_age4 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5672 <= _2020;
        else
            _5672 <= x_o24;
    end
    assign _5664 = _5652 ? _5654 : f_age5;
    assign _5665 = _5647 ? _4129 : _5664;
    assign _5660 = _5652 ? _5654 : f_age5;
    assign _5661 = _5647 ? _4129 : _5660;
    assign _5662 = f_late ? _5661 : _2020;
    assign _5654 = f_age5 + _4129;
    assign _5650 = f_age5 == _4125;
    assign _5651 = ~ _5650;
    assign _5648 = f_changed[5:5];
    assign _5652 = _5648 & _5651;
    assign _5655 = _5652 ? _5654 : f_age5;
    assign _5645 = f_changed[5:5];
    assign _5646 = ~ _5645;
    assign _5644 = f_chg_now[5:5];
    assign _5647 = _5644 & _5646;
    assign _5657 = _5647 ? _4129 : _5655;
    assign _5643 = x_v0 == _3833;
    assign _5658 = _5643 ? _5657 : f_age5;
    assign _5642 = x_v0 == _2249;
    assign _5663 = _5642 ? _5662 : _5658;
    assign _5641 = x_v0 == _2248;
    assign _5666 = _5641 ? _5665 : _5663;
    assign _175 = _5666;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o24 <= _2020;
        else
            x_o24 <= _175;
    end
    assign _5673 = _690 ? _5672 : x_o24;
    assign f_age5 = _5673;
    assign _5755 = f_watch[5:5];
    assign _5754 = f_changed[5:5];
    assign _5756 = _5754 & _5755;
    assign _5758 = _5756 ? f_age5 : _2020;
    assign _5764 = _5758 < _5763;
    assign _5765 = _5764 ? _5763 : _5758;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5705 <= _2020;
        else
            _5705 <= x_o23;
    end
    assign _5697 = _5685 ? _5687 : f_age6;
    assign _5698 = _5680 ? _4129 : _5697;
    assign _5693 = _5685 ? _5687 : f_age6;
    assign _5694 = _5680 ? _4129 : _5693;
    assign _5695 = f_late ? _5694 : _2020;
    assign _5687 = f_age6 + _4129;
    assign _5683 = f_age6 == _4125;
    assign _5684 = ~ _5683;
    assign _5681 = f_changed[6:6];
    assign _5685 = _5681 & _5684;
    assign _5688 = _5685 ? _5687 : f_age6;
    assign _5678 = f_changed[6:6];
    assign _5679 = ~ _5678;
    assign _5677 = f_chg_now[6:6];
    assign _5680 = _5677 & _5679;
    assign _5690 = _5680 ? _4129 : _5688;
    assign _5676 = x_v0 == _3833;
    assign _5691 = _5676 ? _5690 : f_age6;
    assign _5675 = x_v0 == _2249;
    assign _5696 = _5675 ? _5695 : _5691;
    assign _5674 = x_v0 == _2248;
    assign _5699 = _5674 ? _5698 : _5696;
    assign _177 = _5699;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o23 <= _2020;
        else
            x_o23 <= _177;
    end
    assign _5706 = _690 ? _5705 : x_o23;
    assign f_age6 = _5706;
    assign _5748 = f_watch[6:6];
    assign _5747 = f_changed[6:6];
    assign _5749 = _5747 & _5748;
    assign _5751 = _5749 ? f_age6 : _2020;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5738 <= _2020;
        else
            _5738 <= x_o22;
    end
    assign _5730 = _5718 ? _5720 : f_age7;
    assign _5731 = _5713 ? _4129 : _5730;
    assign _5726 = _5718 ? _5720 : f_age7;
    assign _5727 = _5713 ? _4129 : _5726;
    assign _5728 = f_late ? _5727 : _2020;
    assign _5720 = f_age7 + _4129;
    assign _5716 = f_age7 == _4125;
    assign _5717 = ~ _5716;
    assign _5714 = f_changed[7:7];
    assign _5718 = _5714 & _5717;
    assign _5721 = _5718 ? _5720 : f_age7;
    assign _5711 = f_changed[7:7];
    assign _5712 = ~ _5711;
    assign _5710 = f_chg_now[7:7];
    assign _5713 = _5710 & _5712;
    assign _5723 = _5713 ? _4129 : _5721;
    assign _5709 = x_v0 == _3833;
    assign _5724 = _5709 ? _5723 : f_age7;
    assign _5708 = x_v0 == _2249;
    assign _5729 = _5708 ? _5728 : _5724;
    assign _5707 = x_v0 == _2248;
    assign _5732 = _5707 ? _5731 : _5729;
    assign _179 = _5732;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o22 <= _2020;
        else
            x_o22 <= _179;
    end
    assign _5739 = _690 ? _5738 : x_o22;
    assign f_age7 = _5739;
    assign _5743 = f_watch[7:7];
    assign _5742 = f_changed[7:7];
    assign _5744 = _5742 & _5743;
    assign _5746 = _5744 ? f_age7 : _2020;
    assign _5752 = _5746 < _5751;
    assign _5753 = _5752 ? _5751 : _5746;
    assign _5766 = _5753 < _5765;
    assign _5767 = _5766 ? _5765 : _5753;
    assign _5794 = _5767 < _5793;
    assign _5795 = _5794 ? _5793 : _5767;
    assign _5796 = f_unexp_now ? _5795 : _2020;
    assign _5845 = f_amb_now ? _5844 : _5796;
    assign _5846 = { gnd,
                     _5845 };
    assign _5848 = _690 ? _5847 : _5846;
    assign _5740 = ts_reg[4:0];
    assign _5849 = _5740 < _5848;
    assign _5852 = _5849 ? ts_hi_m1 : _5850;
    assign _5854 = { _5852,
                     _5853 };
    assign _5855 = _5854[31:31];
    assign _5856 = _690 ? f_slot : _5855;
    assign _5858 = { _5856,
                     _5857,
                     x_v2,
                     _4758,
                     f_pins_s };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5861 <= _5899;
        else
            _5861 <= _5858;
    end
    assign _181 = _5861;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5885 <= _5899;
        else
            if (_5884)
                _5885 <= _181;
    end
    assign _5878 = _5876 + _2248;
    assign _5868 = _182 + _4058;
    assign _5866 = _182 - _4058;
    assign _5869 = _5183 ? _5868 : _5866;
    assign _4475 = _182 == _4049;
    assign _5182 = ~ _4475;
    assign _5183 = _415 & _5182;
    assign _5864 = _5183 ^ _5863;
    assign _5870 = _5864 ? _5869 : _182;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5873 <= _4060;
        else
            _5873 <= _5870;
    end
    assign _182 = _5873;
    assign _5171 = _182 == _4060;
    assign _5862 = ~ _5171;
    assign _184 = host_vlog_pop;
    assign _5863 = _184 & _5862;
    assign _5879 = _5863 ? _5878 : _5876;
    assign _185 = _5879;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5876 <= _4114;
        else
            _5876 <= _185;
    end
    always @* begin
        case (_5876)
        0:
            _5904 = _5885;
        1:
            _5904 = _5891;
        2:
            _5904 = _5897;
        default:
            _5904 = _5903;
        endcase
    end
    assign _6021 = _188 == _4125;
    assign _6022 = _5910 & _6021;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6023 <= _2257;
        else
            if (_6022)
                _6023 <= _418;
    end
    assign _6014 = 4'b1110;
    assign _6015 = _188 == _6014;
    assign _6016 = _5910 & _6015;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6017 <= _2257;
        else
            if (_6016)
                _6017 <= _418;
    end
    assign _6008 = 4'b1101;
    assign _6009 = _188 == _6008;
    assign _6010 = _5910 & _6009;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6011 <= _2257;
        else
            if (_6010)
                _6011 <= _418;
    end
    assign _6002 = 4'b1100;
    assign _6003 = _188 == _6002;
    assign _6004 = _5910 & _6003;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6005 <= _2257;
        else
            if (_6004)
                _6005 <= _418;
    end
    assign _5996 = 4'b1011;
    assign _5997 = _188 == _5996;
    assign _5998 = _5910 & _5997;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5999 <= _2257;
        else
            if (_5998)
                _5999 <= _418;
    end
    assign _5990 = 4'b1010;
    assign _5991 = _188 == _5990;
    assign _5992 = _5910 & _5991;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5993 <= _2257;
        else
            if (_5992)
                _5993 <= _418;
    end
    assign _5984 = 4'b1001;
    assign _5985 = _188 == _5984;
    assign _5986 = _5910 & _5985;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5987 <= _2257;
        else
            if (_5986)
                _5987 <= _418;
    end
    assign _5978 = 4'b1000;
    assign _5979 = _188 == _5978;
    assign _5980 = _5910 & _5979;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5981 <= _2257;
        else
            if (_5980)
                _5981 <= _418;
    end
    assign _5972 = 4'b0111;
    assign _5973 = _188 == _5972;
    assign _5974 = _5910 & _5973;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5975 <= _2257;
        else
            if (_5974)
                _5975 <= _418;
    end
    assign _5966 = 4'b0110;
    assign _5967 = _188 == _5966;
    assign _5968 = _5910 & _5967;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5969 <= _2257;
        else
            if (_5968)
                _5969 <= _418;
    end
    assign _5960 = 4'b0101;
    assign _5961 = _188 == _5960;
    assign _5962 = _5910 & _5961;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5963 <= _2257;
        else
            if (_5962)
                _5963 <= _418;
    end
    assign _5954 = 4'b0100;
    assign _5955 = _188 == _5954;
    assign _5956 = _5910 & _5955;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5957 <= _2257;
        else
            if (_5956)
                _5957 <= _418;
    end
    assign _5948 = 4'b0011;
    assign _5949 = _188 == _5948;
    assign _5950 = _5910 & _5949;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5951 <= _2257;
        else
            if (_5950)
                _5951 <= _418;
    end
    assign _5942 = 4'b0010;
    assign _5943 = _188 == _5942;
    assign _5944 = _5910 & _5943;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5945 <= _2257;
        else
            if (_5944)
                _5945 <= _418;
    end
    assign _5937 = _188 == _4129;
    assign _5938 = _5910 & _5937;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5939 <= _2257;
        else
            if (_5938)
                _5939 <= _418;
    end
    assign _5917 = f_rx_rc[3:0];
    assign _5918 = _5916 + _5917;
    assign _5912 = _188 + _4129;
    assign _5913 = _5910 ? _5912 : _188;
    assign _5919 = _416 ? _5918 : _5913;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5922 <= _2020;
        else
            _5922 <= _5919;
    end
    assign _188 = _5922;
    assign _5931 = _188 == _2020;
    assign _5932 = _5910 & _5931;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5933 <= _2257;
        else
            if (_5932)
                _5933 <= _418;
    end
    assign _5926 = _5916 + _4129;
    assign _5927 = _5924 ? _5926 : _5916;
    assign _189 = _5927;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _5916 <= _2020;
        else
            _5916 <= _189;
    end
    always @* begin
        case (_5916)
        0:
            _6024 = _5933;
        1:
            _6024 = _5939;
        2:
            _6024 = _5945;
        3:
            _6024 = _5951;
        4:
            _6024 = _5957;
        5:
            _6024 = _5963;
        6:
            _6024 = _5969;
        7:
            _6024 = _5975;
        8:
            _6024 = _5981;
        9:
            _6024 = _5987;
        10:
            _6024 = _5993;
        11:
            _6024 = _5999;
        12:
            _6024 = _6005;
        13:
            _6024 = _6011;
        14:
            _6024 = _6017;
        default:
            _6024 = _6023;
        endcase
    end
    assign _6025 = 32'b00000000000000000000000000000001;
    assign _6026 = ts_reg + _6025;
    assign _193 = _6026;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            ts_reg <= _4754;
        else
            ts_reg <= _193;
    end
    assign _4756 = { _4737,
                     f_unexp_now };
    assign _4758 = f_amb_now ? _4114 : _4756;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4761 <= _4114;
        else
            _4761 <= _4758;
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4751 <= _2012;
        else
            _4751 <= f_viol_now;
    end
    assign _6111 = ~ _6110;
    assign f_cmp_no = _6111;
    assign _4762 = { gnd,
                     f_cmp_no };
    assign _4763 = f_cmp_fire ? _4762 : f_winner;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4766 <= _4114;
        else
            _4766 <= _4763;
    end
    assign _4719 = _2203 | f_cmp_fire;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4722 <= _2012;
        else
            _4722 <= _4719;
    end
    assign _6118 = f_slot ? x_o6 : x_v6;
    assign _6117 = f_slot ? x_o5 : x_v5;
    assign _6116 = f_slot ? x_o4 : x_v4;
    assign _6115 = f_slot ? x_o3 : x_v3;
    assign _6119 = { _6115,
                     _6116,
                     _6117,
                     _6118 };
    assign _6120 = _6119[51:51];
    assign _6112 = f_slot ? x_o0 : x_v0;
    assign _6114 = _6112 == _2249;
    assign _6121 = _6114 & _6120;
    assign _6122 = f_slot ? x_o2 : x_v2;
    assign _6126 = f_slot ? x_o0 : x_v0;
    assign _6128 = _6126 == _3833;
    assign _6123 = f_slot ? x_o0 : x_v0;
    assign _6125 = _6123 == _2248;
    assign _6129 = _6125 | _6128;
    assign _6130 = f_slot ? x_o0 : x_v0;
    assign _6132 = _6130 == _4114;
    assign _6133 = ~ _6132;
    assign _6349 = _6328[2:0];
    always @* begin
        case (_6349)
        0:
            _6350 = f_lane0_ck;
        1:
            _6350 = f_lane1_ck;
        default:
            _6350 = _6341;
        endcase
    end
    assign _6347 = f_lane1_out & _6341;
    assign _6346 = ~ f_lane1_out;
    assign _6344 = ~ f_lane0_out;
    assign _6345 = _6344 & _6341;
    assign _6343 = f_lane0_out & _6341;
    assign _6342 = ~ f_lane0_out;
    assign _6339 = _688[3:3];
    assign _6338 = _688[2:2];
    assign _6337 = _688[1:1];
    assign _6336 = _688[0:0];
    always @* begin
        case (_6302)
        0:
            _6340 = _6336;
        1:
            _6340 = _6337;
        2:
            _6340 = _6338;
        default:
            _6340 = _6339;
        endcase
    end
    assign _6334 = _225[3:3];
    assign _6333 = _225[2:2];
    assign _6332 = _225[1:1];
    assign _6331 = _225[0:0];
    always @* begin
        case (_6302)
        0:
            _6335 = _6331;
        1:
            _6335 = _6332;
        2:
            _6335 = _6333;
        default:
            _6335 = _6334;
        endcase
    end
    assign _6341 = _6301 ? _6340 : _6335;
    assign _6330 = _6328[2:0];
    always @* begin
        case (_6330)
        0:
            _6348 = _6341;
        1:
            _6348 = f_lane0_out;
        2:
            _6348 = _6342;
        3:
            _6348 = _6343;
        4:
            _6348 = _6345;
        5:
            _6348 = f_lane1_out;
        6:
            _6348 = _6346;
        default:
            _6348 = _6347;
        endcase
    end
    assign _6326 = _694[11:9];
    assign _6325 = _696[3:3];
    assign _6327 = { _6325,
                     _6326 };
    assign _6323 = _694[8:6];
    assign _6322 = _696[2:2];
    assign _6324 = { _6322,
                     _6323 };
    assign _6320 = _694[5:3];
    assign _6319 = _696[1:1];
    assign _6321 = { _6319,
                     _6320 };
    assign _6317 = _694[2:0];
    assign _6316 = _696[0:0];
    assign _6318 = { _6316,
                     _6317 };
    always @* begin
        case (_6302)
        0:
            _6328 = _6318;
        1:
            _6328 = _6321;
        2:
            _6328 = _6324;
        default:
            _6328 = _6327;
        endcase
    end
    assign _6329 = _6328[3:3];
    assign _6351 = _6329 ? _6350 : _6348;
    assign _6311 = _209[3:3];
    assign _6310 = _209[2:2];
    assign _6309 = _209[1:1];
    assign _6308 = _209[0:0];
    always @* begin
        case (_6302)
        0:
            _6312 = _6308;
        1:
            _6312 = _6309;
        2:
            _6312 = _6310;
        default:
            _6312 = _6311;
        endcase
    end
    assign _6313 = _690 & _6312;
    assign _6306 = _206[3:3];
    assign _6305 = _206[2:2];
    assign _6304 = _206[1:1];
    assign _6303 = _206[0:0];
    assign _6302 = _6299[1:0];
    always @* begin
        case (_6302)
        0:
            _6307 = _6303;
        1:
            _6307 = _6304;
        2:
            _6307 = _6305;
        default:
            _6307 = _6306;
        endcase
    end
    assign _6301 = _6299[2:2];
    assign _6314 = _6301 ? _6313 : _6307;
    assign _6315 = ~ _6314;
    assign _6352 = _6315 | _6351;
    assign _6300 = _6299[3:3];
    assign _6353 = _6300 & _6352;
    assign _6294 = _6273[2:0];
    always @* begin
        case (_6294)
        0:
            _6295 = f_lane0_ck;
        1:
            _6295 = f_lane1_ck;
        default:
            _6295 = _6286;
        endcase
    end
    assign _6292 = f_lane1_out & _6286;
    assign _6291 = ~ f_lane1_out;
    assign _6289 = ~ f_lane0_out;
    assign _6290 = _6289 & _6286;
    assign _6288 = f_lane0_out & _6286;
    assign _6287 = ~ f_lane0_out;
    assign _6284 = _688[3:3];
    assign _6283 = _688[2:2];
    assign _6282 = _688[1:1];
    assign _6281 = _688[0:0];
    always @* begin
        case (_6247)
        0:
            _6285 = _6281;
        1:
            _6285 = _6282;
        2:
            _6285 = _6283;
        default:
            _6285 = _6284;
        endcase
    end
    assign _6279 = _225[3:3];
    assign _6278 = _225[2:2];
    assign _6277 = _225[1:1];
    assign _6276 = _225[0:0];
    always @* begin
        case (_6247)
        0:
            _6280 = _6276;
        1:
            _6280 = _6277;
        2:
            _6280 = _6278;
        default:
            _6280 = _6279;
        endcase
    end
    assign _6286 = _6246 ? _6285 : _6280;
    assign _6275 = _6273[2:0];
    always @* begin
        case (_6275)
        0:
            _6293 = _6286;
        1:
            _6293 = f_lane0_out;
        2:
            _6293 = _6287;
        3:
            _6293 = _6288;
        4:
            _6293 = _6290;
        5:
            _6293 = f_lane1_out;
        6:
            _6293 = _6291;
        default:
            _6293 = _6292;
        endcase
    end
    assign _6271 = _694[11:9];
    assign _6270 = _696[3:3];
    assign _6272 = { _6270,
                     _6271 };
    assign _6268 = _694[8:6];
    assign _6267 = _696[2:2];
    assign _6269 = { _6267,
                     _6268 };
    assign _6265 = _694[5:3];
    assign _6264 = _696[1:1];
    assign _6266 = { _6264,
                     _6265 };
    assign _6262 = _694[2:0];
    assign _6261 = _696[0:0];
    assign _6263 = { _6261,
                     _6262 };
    always @* begin
        case (_6247)
        0:
            _6273 = _6263;
        1:
            _6273 = _6266;
        2:
            _6273 = _6269;
        default:
            _6273 = _6272;
        endcase
    end
    assign _6274 = _6273[3:3];
    assign _6296 = _6274 ? _6295 : _6293;
    assign _6256 = _209[3:3];
    assign _6255 = _209[2:2];
    assign _6254 = _209[1:1];
    assign _6253 = _209[0:0];
    always @* begin
        case (_6247)
        0:
            _6257 = _6253;
        1:
            _6257 = _6254;
        2:
            _6257 = _6255;
        default:
            _6257 = _6256;
        endcase
    end
    assign _6258 = _690 & _6257;
    assign _6251 = _206[3:3];
    assign _6250 = _206[2:2];
    assign _6249 = _206[1:1];
    assign _6248 = _206[0:0];
    assign _6247 = _6244[1:0];
    always @* begin
        case (_6247)
        0:
            _6252 = _6248;
        1:
            _6252 = _6249;
        2:
            _6252 = _6250;
        default:
            _6252 = _6251;
        endcase
    end
    assign _6246 = _6244[2:2];
    assign _6259 = _6246 ? _6258 : _6252;
    assign _6260 = ~ _6259;
    assign _6297 = _6260 | _6296;
    assign _6245 = _6244[3:3];
    assign _6298 = _6245 & _6297;
    assign _6239 = _6218[2:0];
    always @* begin
        case (_6239)
        0:
            _6240 = f_lane0_ck;
        1:
            _6240 = f_lane1_ck;
        default:
            _6240 = _6231;
        endcase
    end
    assign _6237 = f_lane1_out & _6231;
    assign _6236 = ~ f_lane1_out;
    assign _6234 = ~ f_lane0_out;
    assign _6235 = _6234 & _6231;
    assign _6233 = f_lane0_out & _6231;
    assign _6232 = ~ f_lane0_out;
    assign _6229 = _688[3:3];
    assign _6228 = _688[2:2];
    assign _6227 = _688[1:1];
    assign _6226 = _688[0:0];
    always @* begin
        case (_6192)
        0:
            _6230 = _6226;
        1:
            _6230 = _6227;
        2:
            _6230 = _6228;
        default:
            _6230 = _6229;
        endcase
    end
    assign _6224 = _225[3:3];
    assign _6223 = _225[2:2];
    assign _6222 = _225[1:1];
    assign _6221 = _225[0:0];
    always @* begin
        case (_6192)
        0:
            _6225 = _6221;
        1:
            _6225 = _6222;
        2:
            _6225 = _6223;
        default:
            _6225 = _6224;
        endcase
    end
    assign _6231 = _6191 ? _6230 : _6225;
    assign _6220 = _6218[2:0];
    always @* begin
        case (_6220)
        0:
            _6238 = _6231;
        1:
            _6238 = f_lane0_out;
        2:
            _6238 = _6232;
        3:
            _6238 = _6233;
        4:
            _6238 = _6235;
        5:
            _6238 = f_lane1_out;
        6:
            _6238 = _6236;
        default:
            _6238 = _6237;
        endcase
    end
    assign _6216 = _694[11:9];
    assign _6215 = _696[3:3];
    assign _6217 = { _6215,
                     _6216 };
    assign _6213 = _694[8:6];
    assign _6212 = _696[2:2];
    assign _6214 = { _6212,
                     _6213 };
    assign _6210 = _694[5:3];
    assign _6209 = _696[1:1];
    assign _6211 = { _6209,
                     _6210 };
    assign _6207 = _694[2:0];
    assign _6206 = _696[0:0];
    assign _6208 = { _6206,
                     _6207 };
    always @* begin
        case (_6192)
        0:
            _6218 = _6208;
        1:
            _6218 = _6211;
        2:
            _6218 = _6214;
        default:
            _6218 = _6217;
        endcase
    end
    assign _6219 = _6218[3:3];
    assign _6241 = _6219 ? _6240 : _6238;
    assign _6201 = _209[3:3];
    assign _6200 = _209[2:2];
    assign _6199 = _209[1:1];
    assign _6198 = _209[0:0];
    always @* begin
        case (_6192)
        0:
            _6202 = _6198;
        1:
            _6202 = _6199;
        2:
            _6202 = _6200;
        default:
            _6202 = _6201;
        endcase
    end
    assign _6203 = _690 & _6202;
    assign _6196 = _206[3:3];
    assign _6195 = _206[2:2];
    assign _6194 = _206[1:1];
    assign _6193 = _206[0:0];
    assign _6192 = _6189[1:0];
    always @* begin
        case (_6192)
        0:
            _6197 = _6193;
        1:
            _6197 = _6194;
        2:
            _6197 = _6195;
        default:
            _6197 = _6196;
        endcase
    end
    assign _6191 = _6189[2:2];
    assign _6204 = _6191 ? _6203 : _6197;
    assign _6205 = ~ _6204;
    assign _6242 = _6205 | _6241;
    assign _6190 = _6189[3:3];
    assign _6243 = _6190 & _6242;
    assign _6184 = _6163[2:0];
    always @* begin
        case (_6184)
        0:
            _6185 = f_lane0_ck;
        1:
            _6185 = f_lane1_ck;
        default:
            _6185 = _6176;
        endcase
    end
    assign _6182 = f_lane1_out & _6176;
    assign _6181 = ~ f_lane1_out;
    assign _6179 = ~ f_lane0_out;
    assign _6180 = _6179 & _6176;
    assign _6178 = f_lane0_out & _6176;
    assign _6177 = ~ f_lane0_out;
    assign _6174 = _688[3:3];
    assign _6173 = _688[2:2];
    assign _6172 = _688[1:1];
    assign _6171 = _688[0:0];
    always @* begin
        case (_6137)
        0:
            _6175 = _6171;
        1:
            _6175 = _6172;
        2:
            _6175 = _6173;
        default:
            _6175 = _6174;
        endcase
    end
    assign _6169 = _225[3:3];
    assign _6168 = _225[2:2];
    assign _6167 = _225[1:1];
    assign _6166 = _225[0:0];
    always @* begin
        case (_6137)
        0:
            _6170 = _6166;
        1:
            _6170 = _6167;
        2:
            _6170 = _6168;
        default:
            _6170 = _6169;
        endcase
    end
    assign _6176 = _6136 ? _6175 : _6170;
    assign _6165 = _6163[2:0];
    always @* begin
        case (_6165)
        0:
            _6183 = _6176;
        1:
            _6183 = f_lane0_out;
        2:
            _6183 = _6177;
        3:
            _6183 = _6178;
        4:
            _6183 = _6180;
        5:
            _6183 = f_lane1_out;
        6:
            _6183 = _6181;
        default:
            _6183 = _6182;
        endcase
    end
    assign _6161 = _694[11:9];
    assign _6160 = _696[3:3];
    assign _6162 = { _6160,
                     _6161 };
    assign _6158 = _694[8:6];
    assign _6157 = _696[2:2];
    assign _6159 = { _6157,
                     _6158 };
    assign _6155 = _694[5:3];
    assign _6154 = _696[1:1];
    assign _6156 = { _6154,
                     _6155 };
    assign _6152 = _694[2:0];
    assign _6151 = _696[0:0];
    assign _6153 = { _6151,
                     _6152 };
    always @* begin
        case (_6137)
        0:
            _6163 = _6153;
        1:
            _6163 = _6156;
        2:
            _6163 = _6159;
        default:
            _6163 = _6162;
        endcase
    end
    assign _6164 = _6163[3:3];
    assign _6186 = _6164 ? _6185 : _6183;
    assign _6146 = _209[3:3];
    assign _6145 = _209[2:2];
    assign _6144 = _209[1:1];
    assign _6143 = _209[0:0];
    always @* begin
        case (_6137)
        0:
            _6147 = _6143;
        1:
            _6147 = _6144;
        2:
            _6147 = _6145;
        default:
            _6147 = _6146;
        endcase
    end
    assign _6148 = _690 & _6147;
    assign _6141 = _206[3:3];
    assign _6140 = _206[2:2];
    assign _6139 = _206[1:1];
    assign _6138 = _206[0:0];
    assign _6137 = _6134[1:0];
    always @* begin
        case (_6137)
        0:
            _6142 = _6138;
        1:
            _6142 = _6139;
        2:
            _6142 = _6140;
        default:
            _6142 = _6141;
        endcase
    end
    assign _6136 = _6134[2:2];
    assign _6149 = _6136 ? _6148 : _6142;
    assign _6150 = ~ _6149;
    assign _6187 = _6150 | _6186;
    assign _6135 = _6134[3:3];
    assign _6188 = _6135 & _6187;
    assign _6354 = { _6188,
                     _6243,
                     _6298,
                     _6353 };
    assign _6299 = _224[3:0];
    assign _6358 = _6299[3:3];
    assign _6244 = _224[7:4];
    assign _6357 = _6244[3:3];
    assign _6189 = _224[11:8];
    assign _6356 = _6189[3:3];
    assign _6134 = _224[15:12];
    assign _6355 = _6134[3:3];
    assign _6359 = { _6355,
                     _6356,
                     _6357,
                     _6358 };
    assign _6630 = _212 & _4660;
    assign _6631 = ~ _6630;
    assign _4688 = ~ _4686;
    assign _4689 = _4688 & _206;
    assign _6614 = _6610 == _2249;
    assign _6610 = _3440[1:0];
    assign _6612 = _6610 == _2248;
    assign _6615 = _6612 | _6614;
    assign _6608 = _6604 == _2249;
    assign _6604 = _3440[3:2];
    assign _6606 = _6604 == _2248;
    assign _6609 = _6606 | _6608;
    assign _6602 = _6598 == _2249;
    assign _6598 = _3440[5:4];
    assign _6600 = _6598 == _2248;
    assign _6603 = _6600 | _6602;
    assign _6596 = _6592 == _2249;
    assign _6592 = _3440[7:6];
    assign _6594 = _6592 == _2248;
    assign _6597 = _6594 | _6596;
    assign _6590 = _6586 == _2249;
    assign _6586 = _3440[9:8];
    assign _6588 = _6586 == _2248;
    assign _6591 = _6588 | _6590;
    assign _6584 = _6580 == _2249;
    assign _6580 = _3440[11:10];
    assign _6582 = _6580 == _2248;
    assign _6585 = _6582 | _6584;
    assign _6578 = _6574 == _2249;
    assign _6574 = _3440[13:12];
    assign _6576 = _6574 == _2248;
    assign _6579 = _6576 | _6578;
    assign _6572 = _6568 == _2249;
    assign _6568 = _3440[15:14];
    assign _6570 = _6568 == _2248;
    assign _6573 = _6570 | _6572;
    assign _6616 = { _6573,
                     _6579,
                     _6585,
                     _6591,
                     _6597,
                     _6603,
                     _6609,
                     _6615 };
    assign _6564 = _6560 == _2249;
    assign _6560 = _3405[1:0];
    assign _6562 = _6560 == _2248;
    assign _6565 = _6562 | _6564;
    assign _6558 = _6554 == _2249;
    assign _6554 = _3405[3:2];
    assign _6556 = _6554 == _2248;
    assign _6559 = _6556 | _6558;
    assign _6552 = _6548 == _2249;
    assign _6548 = _3405[5:4];
    assign _6550 = _6548 == _2248;
    assign _6553 = _6550 | _6552;
    assign _6546 = _6542 == _2249;
    assign _6542 = _3405[7:6];
    assign _6544 = _6542 == _2248;
    assign _6547 = _6544 | _6546;
    assign _6540 = _6536 == _2249;
    assign _6536 = _3405[9:8];
    assign _6538 = _6536 == _2248;
    assign _6541 = _6538 | _6540;
    assign _6534 = _6530 == _2249;
    assign _6530 = _3405[11:10];
    assign _6532 = _6530 == _2248;
    assign _6535 = _6532 | _6534;
    assign _6528 = _6524 == _2249;
    assign _6524 = _3405[13:12];
    assign _6526 = _6524 == _2248;
    assign _6529 = _6526 | _6528;
    assign _6522 = _6518 == _2249;
    assign _6518 = _3405[15:14];
    assign _6520 = _6518 == _2248;
    assign _6523 = _6520 | _6522;
    assign _6566 = { _6523,
                     _6529,
                     _6535,
                     _6541,
                     _6547,
                     _6553,
                     _6559,
                     _6565 };
    assign _6515 = _6511 == _2249;
    assign _6511 = _3371[1:0];
    assign _6513 = _6511 == _2248;
    assign _6516 = _6513 | _6515;
    assign _6509 = _6505 == _2249;
    assign _6505 = _3371[3:2];
    assign _6507 = _6505 == _2248;
    assign _6510 = _6507 | _6509;
    assign _6503 = _6499 == _2249;
    assign _6499 = _3371[5:4];
    assign _6501 = _6499 == _2248;
    assign _6504 = _6501 | _6503;
    assign _6497 = _6493 == _2249;
    assign _6493 = _3371[7:6];
    assign _6495 = _6493 == _2248;
    assign _6498 = _6495 | _6497;
    assign _6491 = _6487 == _2249;
    assign _6487 = _3371[9:8];
    assign _6489 = _6487 == _2248;
    assign _6492 = _6489 | _6491;
    assign _6485 = _6481 == _2249;
    assign _6481 = _3371[11:10];
    assign _6483 = _6481 == _2248;
    assign _6486 = _6483 | _6485;
    assign _6479 = _6475 == _2249;
    assign _6475 = _3371[13:12];
    assign _6477 = _6475 == _2248;
    assign _6480 = _6477 | _6479;
    assign _6473 = _6469 == _2249;
    assign _6469 = _3371[15:14];
    assign _6471 = _6469 == _2248;
    assign _6474 = _6471 | _6473;
    assign _6517 = { _6474,
                     _6480,
                     _6486,
                     _6492,
                     _6498,
                     _6504,
                     _6510,
                     _6516 };
    assign _6466 = _6462 == _2249;
    assign _6462 = _3337[1:0];
    assign _6464 = _6462 == _2248;
    assign _6467 = _6464 | _6466;
    assign _6460 = _6456 == _2249;
    assign _6456 = _3337[3:2];
    assign _6458 = _6456 == _2248;
    assign _6461 = _6458 | _6460;
    assign _6454 = _6450 == _2249;
    assign _6450 = _3337[5:4];
    assign _6452 = _6450 == _2248;
    assign _6455 = _6452 | _6454;
    assign _6448 = _6444 == _2249;
    assign _6444 = _3337[7:6];
    assign _6446 = _6444 == _2248;
    assign _6449 = _6446 | _6448;
    assign _6442 = _6438 == _2249;
    assign _6438 = _3337[9:8];
    assign _6440 = _6438 == _2248;
    assign _6443 = _6440 | _6442;
    assign _6436 = _6432 == _2249;
    assign _6432 = _3337[11:10];
    assign _6434 = _6432 == _2248;
    assign _6437 = _6434 | _6436;
    assign _6430 = _6426 == _2249;
    assign _6426 = _3337[13:12];
    assign _6428 = _6426 == _2248;
    assign _6431 = _6428 | _6430;
    assign _6424 = _6420 == _2249;
    assign _6420 = _3337[15:14];
    assign _6422 = _6420 == _2248;
    assign _6425 = _6422 | _6424;
    assign _6468 = { _6425,
                     _6431,
                     _6437,
                     _6443,
                     _6449,
                     _6455,
                     _6461,
                     _6467 };
    assign _6417 = _6413 == _2249;
    assign _6413 = _3303[1:0];
    assign _6415 = _6413 == _2248;
    assign _6418 = _6415 | _6417;
    assign _6411 = _6407 == _2249;
    assign _6407 = _3303[3:2];
    assign _6409 = _6407 == _2248;
    assign _6412 = _6409 | _6411;
    assign _6405 = _6401 == _2249;
    assign _6401 = _3303[5:4];
    assign _6403 = _6401 == _2248;
    assign _6406 = _6403 | _6405;
    assign _6399 = _6395 == _2249;
    assign _6395 = _3303[7:6];
    assign _6397 = _6395 == _2248;
    assign _6400 = _6397 | _6399;
    assign _6393 = _6389 == _2249;
    assign _6389 = _3303[9:8];
    assign _6391 = _6389 == _2248;
    assign _6394 = _6391 | _6393;
    assign _6387 = _6383 == _2249;
    assign _6383 = _3303[11:10];
    assign _6385 = _6383 == _2248;
    assign _6388 = _6385 | _6387;
    assign _6381 = _6377 == _2249;
    assign _6377 = _3303[13:12];
    assign _6379 = _6377 == _2248;
    assign _6382 = _6379 | _6381;
    assign _6375 = _6371 == _2249;
    assign _6371 = _3303[15:14];
    assign _6373 = _6371 == _2248;
    assign _6376 = _6373 | _6375;
    assign _6419 = { _6376,
                     _6382,
                     _6388,
                     _6394,
                     _6400,
                     _6406,
                     _6412,
                     _6418 };
    always @* begin
        case (f_winner)
        0:
            _6567 = _6419;
        1:
            _6567 = _6468;
        2:
            _6567 = _6517;
        default:
            _6567 = _6566;
        endcase
    end
    assign _6617 = f_entry_now ? _6616 : _6567;
    assign _6618 = _6617 & f_a_mask;
    assign _6369 = ~ f_a_mask;
    assign _6370 = _207 & _6369;
    assign _6619 = _6370 | _6618;
    assign _6621 = _6619 | _6620;
    assign _6362 = ~ f_slot;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6363 <= _2257;
        else
            if (_6362)
                _6363 <= _208;
    end
    assign _206 = _6363;
    assign _6364 = f_slot ? _209 : _206;
    assign _207 = _6364;
    assign _6622 = _6367 ? _6621 : _207;
    assign _6624 = f_stop_me ? _2257 : _6622;
    assign _6626 = f_start_ok ? _2257 : _6624;
    assign _208 = _6626;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6629 <= _2257;
        else
            if (f_slot)
                _6629 <= _208;
    end
    assign _209 = _6629;
    assign _4683 = { _690,
                     _690 };
    assign _4684 = { _4683,
                     _4683 };
    assign _4685 = { _4684,
                     _4684 };
    assign _4686 = _692 & _4685;
    assign _4687 = _4686 & _209;
    assign f_poe = _4687 | _4689;
    assign _6632 = f_poe & _6631;
    assign _212 = host_open_drain;
    assign _9847 = ~ _212;
    assign _4657 = _4646[2:0];
    always @* begin
        case (_4657)
        0:
            _4658 = f_lane0_ck;
        1:
            _4658 = f_lane1_ck;
        default:
            _4658 = _4649;
        endcase
    end
    assign _4655 = f_lane1_out & _4649;
    assign _4654 = ~ f_lane1_out;
    assign _4652 = ~ f_lane0_out;
    assign _4653 = _4652 & _4649;
    assign _4651 = f_lane0_out & _4649;
    assign _4650 = ~ f_lane0_out;
    assign _4649 = f_pout[0:0];
    assign _4648 = _4646[2:0];
    always @* begin
        case (_4648)
        0:
            _4656 = _4649;
        1:
            _4656 = f_lane0_out;
        2:
            _4656 = _4650;
        3:
            _4656 = _4651;
        4:
            _4656 = _4653;
        5:
            _4656 = f_lane1_out;
        6:
            _4656 = _4654;
        default:
            _4656 = _4655;
        endcase
    end
    assign _4645 = _694[2:0];
    assign _4644 = _696[0:0];
    assign _4646 = { _4644,
                     _4645 };
    assign _4647 = _4646[3:3];
    assign _4659 = _4647 ? _4658 : _4656;
    assign _4641 = _4630[2:0];
    always @* begin
        case (_4641)
        0:
            _4642 = f_lane0_ck;
        1:
            _4642 = f_lane1_ck;
        default:
            _4642 = _4633;
        endcase
    end
    assign _4639 = f_lane1_out & _4633;
    assign _4638 = ~ f_lane1_out;
    assign _4636 = ~ f_lane0_out;
    assign _4637 = _4636 & _4633;
    assign _4635 = f_lane0_out & _4633;
    assign _4634 = ~ f_lane0_out;
    assign _4633 = f_pout[1:1];
    assign _4632 = _4630[2:0];
    always @* begin
        case (_4632)
        0:
            _4640 = _4633;
        1:
            _4640 = f_lane0_out;
        2:
            _4640 = _4634;
        3:
            _4640 = _4635;
        4:
            _4640 = _4637;
        5:
            _4640 = f_lane1_out;
        6:
            _4640 = _4638;
        default:
            _4640 = _4639;
        endcase
    end
    assign _4629 = _694[5:3];
    assign _4628 = _696[1:1];
    assign _4630 = { _4628,
                     _4629 };
    assign _4631 = _4630[3:3];
    assign _4643 = _4631 ? _4642 : _4640;
    assign _4625 = _4614[2:0];
    always @* begin
        case (_4625)
        0:
            _4626 = f_lane0_ck;
        1:
            _4626 = f_lane1_ck;
        default:
            _4626 = _4617;
        endcase
    end
    assign _4623 = f_lane1_out & _4617;
    assign _4622 = ~ f_lane1_out;
    assign _4620 = ~ f_lane0_out;
    assign _4621 = _4620 & _4617;
    assign _4619 = f_lane0_out & _4617;
    assign _4618 = ~ f_lane0_out;
    assign _4617 = f_pout[2:2];
    assign _4616 = _4614[2:0];
    always @* begin
        case (_4616)
        0:
            _4624 = _4617;
        1:
            _4624 = f_lane0_out;
        2:
            _4624 = _4618;
        3:
            _4624 = _4619;
        4:
            _4624 = _4621;
        5:
            _4624 = f_lane1_out;
        6:
            _4624 = _4622;
        default:
            _4624 = _4623;
        endcase
    end
    assign _4613 = _694[8:6];
    assign _4612 = _696[2:2];
    assign _4614 = { _4612,
                     _4613 };
    assign _4615 = _4614[3:3];
    assign _4627 = _4615 ? _4626 : _4624;
    assign _4609 = _4598[2:0];
    always @* begin
        case (_4609)
        0:
            _4610 = f_lane0_ck;
        1:
            _4610 = f_lane1_ck;
        default:
            _4610 = _4601;
        endcase
    end
    assign _4607 = f_lane1_out & _4601;
    assign _4606 = ~ f_lane1_out;
    assign _4604 = ~ f_lane0_out;
    assign _4605 = _4604 & _4601;
    assign _4603 = f_lane0_out & _4601;
    assign _4602 = ~ f_lane0_out;
    assign _4601 = f_pout[3:3];
    assign _4600 = _4598[2:0];
    always @* begin
        case (_4600)
        0:
            _4608 = _4601;
        1:
            _4608 = f_lane0_out;
        2:
            _4608 = _4602;
        3:
            _4608 = _4603;
        4:
            _4608 = _4605;
        5:
            _4608 = f_lane1_out;
        6:
            _4608 = _4606;
        default:
            _4608 = _4607;
        endcase
    end
    assign _4597 = _694[11:9];
    assign _4596 = _696[3:3];
    assign _4598 = { _4596,
                     _4597 };
    assign _4599 = _4598[3:3];
    assign _4611 = _4599 ? _4610 : _4608;
    assign _4593 = _4582[2:0];
    always @* begin
        case (_4593)
        0:
            _4594 = f_lane0_ck;
        1:
            _4594 = f_lane1_ck;
        default:
            _4594 = _4585;
        endcase
    end
    assign _4591 = f_lane1_out & _4585;
    assign _4590 = ~ f_lane1_out;
    assign _4588 = ~ f_lane0_out;
    assign _4589 = _4588 & _4585;
    assign _4587 = f_lane0_out & _4585;
    assign _4586 = ~ f_lane0_out;
    assign _4585 = f_pout[4:4];
    assign _4584 = _4582[2:0];
    always @* begin
        case (_4584)
        0:
            _4592 = _4585;
        1:
            _4592 = f_lane0_out;
        2:
            _4592 = _4586;
        3:
            _4592 = _4587;
        4:
            _4592 = _4589;
        5:
            _4592 = f_lane1_out;
        6:
            _4592 = _4590;
        default:
            _4592 = _4591;
        endcase
    end
    assign _4581 = _694[14:12];
    assign _4580 = _696[4:4];
    assign _4582 = { _4580,
                     _4581 };
    assign _4583 = _4582[3:3];
    assign _4595 = _4583 ? _4594 : _4592;
    assign _4577 = _4566[2:0];
    always @* begin
        case (_4577)
        0:
            _4578 = f_lane0_ck;
        1:
            _4578 = f_lane1_ck;
        default:
            _4578 = _4569;
        endcase
    end
    assign _4575 = f_lane1_out & _4569;
    assign _4574 = ~ f_lane1_out;
    assign _4572 = ~ f_lane0_out;
    assign _4573 = _4572 & _4569;
    assign _4571 = f_lane0_out & _4569;
    assign _4570 = ~ f_lane0_out;
    assign _4569 = f_pout[5:5];
    assign _4568 = _4566[2:0];
    always @* begin
        case (_4568)
        0:
            _4576 = _4569;
        1:
            _4576 = f_lane0_out;
        2:
            _4576 = _4570;
        3:
            _4576 = _4571;
        4:
            _4576 = _4573;
        5:
            _4576 = f_lane1_out;
        6:
            _4576 = _4574;
        default:
            _4576 = _4575;
        endcase
    end
    assign _4565 = _694[17:15];
    assign _4564 = _696[5:5];
    assign _4566 = { _4564,
                     _4565 };
    assign _4567 = _4566[3:3];
    assign _4579 = _4567 ? _4578 : _4576;
    assign _4561 = _4550[2:0];
    always @* begin
        case (_4561)
        0:
            _4562 = f_lane0_ck;
        1:
            _4562 = f_lane1_ck;
        default:
            _4562 = _4553;
        endcase
    end
    assign _4559 = f_lane1_out & _4553;
    assign _4558 = ~ f_lane1_out;
    assign _4556 = ~ f_lane0_out;
    assign _4557 = _4556 & _4553;
    assign _4555 = f_lane0_out & _4553;
    assign _4554 = ~ f_lane0_out;
    assign _4553 = f_pout[6:6];
    assign _4552 = _4550[2:0];
    always @* begin
        case (_4552)
        0:
            _4560 = _4553;
        1:
            _4560 = f_lane0_out;
        2:
            _4560 = _4554;
        3:
            _4560 = _4555;
        4:
            _4560 = _4557;
        5:
            _4560 = f_lane1_out;
        6:
            _4560 = _4558;
        default:
            _4560 = _4559;
        endcase
    end
    assign _4549 = _694[20:18];
    assign _4548 = _696[6:6];
    assign _4550 = { _4548,
                     _4549 };
    assign _4551 = _4550[3:3];
    assign _4563 = _4551 ? _4562 : _4560;
    assign _6651 = _3162 & _214;
    assign _214 = host_lane1_cpha;
    assign _6649 = ~ _214;
    assign _6650 = f_strobe1 ? _6649 : _4544;
    assign _6652 = _6640 ? _6651 : _6650;
    assign _6654 = _6635 ? _2012 : _6652;
    assign _215 = _6654;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4544 <= _2012;
        else
            _4544 <= _215;
    end
    assign _217 = host_lane1_cpol;
    assign f_lane1_ck = _217 ^ _4544;
    assign _6673 = _2834 & _219;
    assign _219 = host_lane0_cpha;
    assign _6671 = ~ _219;
    assign _6672 = f_strobe0 ? _6671 : _4540;
    assign _6674 = _6662 ? _6673 : _6672;
    assign _6676 = _6657 ? _2012 : _6674;
    assign _220 = _6676;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4540 <= _2012;
        else
            _4540 <= _220;
    end
    assign _222 = host_lane0_cpol;
    assign f_lane0_ck = _222 ^ _4540;
    assign _4537 = _4518[2:0];
    always @* begin
        case (_4537)
        0:
            _4546 = f_lane0_ck;
        1:
            _4546 = f_lane1_ck;
        default:
            _4546 = _4529;
        endcase
    end
    assign _4535 = f_lane1_out & _4529;
    assign _4534 = ~ f_lane1_out;
    assign _4532 = ~ f_lane0_out;
    assign _4533 = _4532 & _4529;
    assign _4531 = f_lane0_out & _4529;
    assign _4530 = ~ f_lane0_out;
    assign _4526 = ~ _4524;
    assign _4527 = _4526 & _225;
    assign _9835 = _9834[3:0];
    assign _9837 = { _9835,
                     _2020 };
    assign _9831 = _9830[5:0];
    assign _9833 = { _9831,
                     _4114 };
    assign _9827 = f_tx_sr[6:0];
    assign _9829 = { _9827,
                     _2012 };
    assign _9826 = f_w_tx_pin[0:0];
    assign _9830 = _9826 ? _9829 : f_tx_sr;
    assign _9825 = f_w_tx_pin[1:1];
    assign _9834 = _9825 ? _9833 : _9830;
    assign _9824 = f_w_tx_pin[2:2];
    assign _9838 = _9824 ? _9837 : _9834;
    assign _9839 = _9838 & _6620;
    assign _3509 = _3508[3:0];
    assign _3511 = { _3509,
                     _2020 };
    assign _3505 = _3504[5:0];
    assign _3507 = { _3505,
                     _4114 };
    assign _3501 = _3500[6:0];
    assign _3503 = { _3501,
                     _2012 };
    assign _3498 = 8'b00001111;
    assign _3497 = 8'b00000011;
    always @* begin
        case (_3495)
        0:
            _3500 = _4388;
        1:
            _3500 = _3497;
        2:
            _3500 = _3498;
        default:
            _3500 = _2255;
        endcase
    end
    assign _3490 = f_w_tx_pin[0:0];
    assign _3504 = _3490 ? _3503 : _3500;
    assign _3489 = f_w_tx_pin[1:1];
    assign _3508 = _3489 ? _3507 : _3504;
    assign _3488 = f_w_tx_pin[2:2];
    assign _3512 = _3488 ? _3511 : _3508;
    assign _3475 = ~ f_entry_now;
    assign f_a_tx_en = _3475 & _3480;
    assign _3513 = f_a_tx_en ? _3512 : _2257;
    assign _6620 = _3513 & _3682;
    assign _9822 = ~ _6620;
    assign _9815 = _3440[1:0];
    assign _9817 = _9815 == _2249;
    assign _9812 = _3440[3:2];
    assign _9814 = _9812 == _2249;
    assign _9809 = _3440[5:4];
    assign _9811 = _9809 == _2249;
    assign _9806 = _3440[7:6];
    assign _9808 = _9806 == _2249;
    assign _9803 = _3440[9:8];
    assign _9805 = _9803 == _2249;
    assign _9800 = _3440[11:10];
    assign _9802 = _9800 == _2249;
    assign _9797 = _3440[13:12];
    assign _9799 = _9797 == _2249;
    assign _9794 = _3440[15:14];
    assign _9796 = _9794 == _2249;
    assign _9818 = { _9796,
                     _9799,
                     _9802,
                     _9805,
                     _9808,
                     _9811,
                     _9814,
                     _9817 };
    assign _9789 = _3405[1:0];
    assign _9791 = _9789 == _2249;
    assign _9786 = _3405[3:2];
    assign _9788 = _9786 == _2249;
    assign _9783 = _3405[5:4];
    assign _9785 = _9783 == _2249;
    assign _9780 = _3405[7:6];
    assign _9782 = _9780 == _2249;
    assign _9777 = _3405[9:8];
    assign _9779 = _9777 == _2249;
    assign _9774 = _3405[11:10];
    assign _9776 = _9774 == _2249;
    assign _9771 = _3405[13:12];
    assign _9773 = _9771 == _2249;
    assign _9768 = _3405[15:14];
    assign _9770 = _9768 == _2249;
    assign _9792 = { _9770,
                     _9773,
                     _9776,
                     _9779,
                     _9782,
                     _9785,
                     _9788,
                     _9791 };
    assign _9764 = _3371[1:0];
    assign _9766 = _9764 == _2249;
    assign _9761 = _3371[3:2];
    assign _9763 = _9761 == _2249;
    assign _9758 = _3371[5:4];
    assign _9760 = _9758 == _2249;
    assign _9755 = _3371[7:6];
    assign _9757 = _9755 == _2249;
    assign _9752 = _3371[9:8];
    assign _9754 = _9752 == _2249;
    assign _9749 = _3371[11:10];
    assign _9751 = _9749 == _2249;
    assign _9746 = _3371[13:12];
    assign _9748 = _9746 == _2249;
    assign _9743 = _3371[15:14];
    assign _9745 = _9743 == _2249;
    assign _9767 = { _9745,
                     _9748,
                     _9751,
                     _9754,
                     _9757,
                     _9760,
                     _9763,
                     _9766 };
    assign _9739 = _3337[1:0];
    assign _9741 = _9739 == _2249;
    assign _9736 = _3337[3:2];
    assign _9738 = _9736 == _2249;
    assign _9733 = _3337[5:4];
    assign _9735 = _9733 == _2249;
    assign _9730 = _3337[7:6];
    assign _9732 = _9730 == _2249;
    assign _9727 = _3337[9:8];
    assign _9729 = _9727 == _2249;
    assign _9724 = _3337[11:10];
    assign _9726 = _9724 == _2249;
    assign _9721 = _3337[13:12];
    assign _9723 = _9721 == _2249;
    assign _9718 = _3337[15:14];
    assign _9720 = _9718 == _2249;
    assign _9742 = { _9720,
                     _9723,
                     _9726,
                     _9729,
                     _9732,
                     _9735,
                     _9738,
                     _9741 };
    assign _9714 = _3303[1:0];
    assign _9716 = _9714 == _2249;
    assign _9711 = _3303[3:2];
    assign _9713 = _9711 == _2249;
    assign _9708 = _3303[5:4];
    assign _9710 = _9708 == _2249;
    assign _9705 = _3303[7:6];
    assign _9707 = _9705 == _2249;
    assign _9702 = _3303[9:8];
    assign _9704 = _9702 == _2249;
    assign _9699 = _3303[11:10];
    assign _9701 = _9699 == _2249;
    assign _9696 = _3303[13:12];
    assign _9698 = _9696 == _2249;
    assign _9693 = _3303[15:14];
    assign _9695 = _9693 == _2249;
    assign _9717 = { _9695,
                     _9698,
                     _9701,
                     _9704,
                     _9707,
                     _9710,
                     _9713,
                     _9716 };
    always @* begin
        case (f_winner)
        0:
            _9793 = _9717;
        1:
            _9793 = _9742;
        2:
            _9793 = _9767;
        default:
            _9793 = _9792;
        endcase
    end
    assign _9819 = f_entry_now ? _9818 : _9793;
    assign _9820 = _9819 & f_a_mask;
    assign _3676 = _3671[1:0];
    assign _3678 = _3676 == _4114;
    assign _3673 = _3671[2:2];
    assign _3674 = _3673 == f_slot;
    assign _3671 = _224[15:12];
    assign _3672 = _3671[3:3];
    assign _3675 = _3672 & _3674;
    assign _3679 = _3675 & _3678;
    assign _3666 = _3661[1:0];
    assign _3668 = _3666 == _4114;
    assign _3663 = _3661[2:2];
    assign _3664 = _3663 == f_slot;
    assign _3661 = _224[11:8];
    assign _3662 = _3661[3:3];
    assign _3665 = _3662 & _3664;
    assign _3669 = _3665 & _3668;
    assign _3656 = _3651[1:0];
    assign _3658 = _3656 == _4114;
    assign _3653 = _3651[2:2];
    assign _3654 = _3653 == f_slot;
    assign _3651 = _224[7:4];
    assign _3652 = _3651[3:3];
    assign _3655 = _3652 & _3654;
    assign _3659 = _3655 & _3658;
    assign _3647 = _3642[1:0];
    assign _3649 = _3647 == _4114;
    assign _3644 = _3642[2:2];
    assign _3645 = _3644 == f_slot;
    assign _3642 = _224[3:0];
    assign _3643 = _3642[3:3];
    assign _3646 = _3643 & _3645;
    assign _3650 = _3646 & _3649;
    assign _3660 = _3650 | _3659;
    assign _3670 = _3660 | _3669;
    assign _3680 = _3670 | _3679;
    assign _3637 = _3632[1:0];
    assign _3639 = _3637 == _2248;
    assign _3634 = _3632[2:2];
    assign _3635 = _3634 == f_slot;
    assign _3632 = _224[15:12];
    assign _3633 = _3632[3:3];
    assign _3636 = _3633 & _3635;
    assign _3640 = _3636 & _3639;
    assign _3627 = _3622[1:0];
    assign _3629 = _3627 == _2248;
    assign _3624 = _3622[2:2];
    assign _3625 = _3624 == f_slot;
    assign _3622 = _224[11:8];
    assign _3623 = _3622[3:3];
    assign _3626 = _3623 & _3625;
    assign _3630 = _3626 & _3629;
    assign _3617 = _3612[1:0];
    assign _3619 = _3617 == _2248;
    assign _3614 = _3612[2:2];
    assign _3615 = _3614 == f_slot;
    assign _3612 = _224[7:4];
    assign _3613 = _3612[3:3];
    assign _3616 = _3613 & _3615;
    assign _3620 = _3616 & _3619;
    assign _3608 = _3603[1:0];
    assign _3610 = _3608 == _2248;
    assign _3605 = _3603[2:2];
    assign _3606 = _3605 == f_slot;
    assign _3603 = _224[3:0];
    assign _3604 = _3603[3:3];
    assign _3607 = _3604 & _3606;
    assign _3611 = _3607 & _3610;
    assign _3621 = _3611 | _3620;
    assign _3631 = _3621 | _3630;
    assign _3641 = _3631 | _3640;
    assign _3598 = _3593[1:0];
    assign _3600 = _3598 == _2249;
    assign _3595 = _3593[2:2];
    assign _3596 = _3595 == f_slot;
    assign _3593 = _224[15:12];
    assign _3594 = _3593[3:3];
    assign _3597 = _3594 & _3596;
    assign _3601 = _3597 & _3600;
    assign _3588 = _3583[1:0];
    assign _3590 = _3588 == _2249;
    assign _3585 = _3583[2:2];
    assign _3586 = _3585 == f_slot;
    assign _3583 = _224[11:8];
    assign _3584 = _3583[3:3];
    assign _3587 = _3584 & _3586;
    assign _3591 = _3587 & _3590;
    assign _3578 = _3573[1:0];
    assign _3580 = _3578 == _2249;
    assign _3575 = _3573[2:2];
    assign _3576 = _3575 == f_slot;
    assign _3573 = _224[7:4];
    assign _3574 = _3573[3:3];
    assign _3577 = _3574 & _3576;
    assign _3581 = _3577 & _3580;
    assign _3569 = _3564[1:0];
    assign _3571 = _3569 == _2249;
    assign _3566 = _3564[2:2];
    assign _3567 = _3566 == f_slot;
    assign _3564 = _224[3:0];
    assign _3565 = _3564[3:3];
    assign _3568 = _3565 & _3567;
    assign _3572 = _3568 & _3571;
    assign _3582 = _3572 | _3581;
    assign _3592 = _3582 | _3591;
    assign _3602 = _3592 | _3601;
    assign _3559 = _3554[1:0];
    assign _3561 = _3559 == _3833;
    assign _3556 = _3554[2:2];
    assign _3557 = _3556 == f_slot;
    assign _3554 = _224[15:12];
    assign _3555 = _3554[3:3];
    assign _3558 = _3555 & _3557;
    assign _3562 = _3558 & _3561;
    assign _3549 = _3544[1:0];
    assign _3551 = _3549 == _3833;
    assign _3546 = _3544[2:2];
    assign _3547 = _3546 == f_slot;
    assign _3544 = _224[11:8];
    assign _3545 = _3544[3:3];
    assign _3548 = _3545 & _3547;
    assign _3552 = _3548 & _3551;
    assign _3539 = _3534[1:0];
    assign _3541 = _3539 == _3833;
    assign _3536 = _3534[2:2];
    assign _3537 = _3536 == f_slot;
    assign _3534 = _224[7:4];
    assign _3535 = _3534[3:3];
    assign _3538 = _3535 & _3537;
    assign _3542 = _3538 & _3541;
    assign _3530 = _3525[1:0];
    assign _3532 = _3530 == _3833;
    assign _3527 = _3525[2:2];
    assign _3528 = _3527 == f_slot;
    assign _224 = host_out_sel;
    assign _3525 = _224[3:0];
    assign _3526 = _3525[3:3];
    assign _3529 = _3526 & _3528;
    assign _3533 = _3529 & _3532;
    assign _3543 = _3533 | _3542;
    assign _3553 = _3543 | _3552;
    assign _3563 = _3553 | _3562;
    assign _3681 = { _2020,
                     _3563,
                     _3602,
                     _3641,
                     _3680 };
    assign _3518 = { f_slot,
                     f_slot };
    assign _3519 = { _3518,
                     _3518 };
    assign _3520 = { _3519,
                     _3519 };
    assign _3521 = _692 ^ _3520;
    assign _3515 = { _690,
                     _690 };
    assign _3516 = { _3515,
                     _3515 };
    assign _3517 = { _3516,
                     _3516 };
    assign _3522 = _3517 & _3521;
    assign _3523 = ~ _3522;
    assign _3682 = _3523 | _3681;
    assign _3469 = _3440[1:0];
    assign _3471 = _3469 == _4114;
    assign _3472 = ~ _3471;
    assign _3465 = _3440[3:2];
    assign _3467 = _3465 == _4114;
    assign _3468 = ~ _3467;
    assign _3461 = _3440[5:4];
    assign _3463 = _3461 == _4114;
    assign _3464 = ~ _3463;
    assign _3457 = _3440[7:6];
    assign _3459 = _3457 == _4114;
    assign _3460 = ~ _3459;
    assign _3453 = _3440[9:8];
    assign _3455 = _3453 == _4114;
    assign _3456 = ~ _3455;
    assign _3449 = _3440[11:10];
    assign _3451 = _3449 == _4114;
    assign _3452 = ~ _3451;
    assign _3445 = _3440[13:12];
    assign _3447 = _3445 == _4114;
    assign _3448 = ~ _3447;
    assign _3440 = f_rec[15:0];
    assign _3441 = _3440[15:14];
    assign _3443 = _3441 == _4114;
    assign _3444 = ~ _3443;
    assign _3473 = { _3444,
                     _3448,
                     _3452,
                     _3456,
                     _3460,
                     _3464,
                     _3468,
                     _3472 };
    assign _3434 = _3405[1:0];
    assign _3436 = _3434 == _4114;
    assign _3437 = ~ _3436;
    assign _3430 = _3405[3:2];
    assign _3432 = _3430 == _4114;
    assign _3433 = ~ _3432;
    assign _3426 = _3405[5:4];
    assign _3428 = _3426 == _4114;
    assign _3429 = ~ _3428;
    assign _3422 = _3405[7:6];
    assign _3424 = _3422 == _4114;
    assign _3425 = ~ _3424;
    assign _3418 = _3405[9:8];
    assign _3420 = _3418 == _4114;
    assign _3421 = ~ _3420;
    assign _3414 = _3405[11:10];
    assign _3416 = _3414 == _4114;
    assign _3417 = ~ _3416;
    assign _3410 = _3405[13:12];
    assign _3412 = _3410 == _4114;
    assign _3413 = ~ _3412;
    assign _3405 = _1457[77:62];
    assign _3406 = _3405[15:14];
    assign _3408 = _3406 == _4114;
    assign _3409 = ~ _3408;
    assign _3438 = { _3409,
                     _3413,
                     _3417,
                     _3421,
                     _3425,
                     _3429,
                     _3433,
                     _3437 };
    assign _3400 = _3371[1:0];
    assign _3402 = _3400 == _4114;
    assign _3403 = ~ _3402;
    assign _3396 = _3371[3:2];
    assign _3398 = _3396 == _4114;
    assign _3399 = ~ _3398;
    assign _3392 = _3371[5:4];
    assign _3394 = _3392 == _4114;
    assign _3395 = ~ _3394;
    assign _3388 = _3371[7:6];
    assign _3390 = _3388 == _4114;
    assign _3391 = ~ _3390;
    assign _3384 = _3371[9:8];
    assign _3386 = _3384 == _4114;
    assign _3387 = ~ _3386;
    assign _3380 = _3371[11:10];
    assign _3382 = _3380 == _4114;
    assign _3383 = ~ _3382;
    assign _3376 = _3371[13:12];
    assign _3378 = _3376 == _4114;
    assign _3379 = ~ _3378;
    assign _3371 = _1445[77:62];
    assign _3372 = _3371[15:14];
    assign _3374 = _3372 == _4114;
    assign _3375 = ~ _3374;
    assign _3404 = { _3375,
                     _3379,
                     _3383,
                     _3387,
                     _3391,
                     _3395,
                     _3399,
                     _3403 };
    assign _3366 = _3337[1:0];
    assign _3368 = _3366 == _4114;
    assign _3369 = ~ _3368;
    assign _3362 = _3337[3:2];
    assign _3364 = _3362 == _4114;
    assign _3365 = ~ _3364;
    assign _3358 = _3337[5:4];
    assign _3360 = _3358 == _4114;
    assign _3361 = ~ _3360;
    assign _3354 = _3337[7:6];
    assign _3356 = _3354 == _4114;
    assign _3357 = ~ _3356;
    assign _3350 = _3337[9:8];
    assign _3352 = _3350 == _4114;
    assign _3353 = ~ _3352;
    assign _3346 = _3337[11:10];
    assign _3348 = _3346 == _4114;
    assign _3349 = ~ _3348;
    assign _3342 = _3337[13:12];
    assign _3344 = _3342 == _4114;
    assign _3345 = ~ _3344;
    assign _3337 = _1436[77:62];
    assign _3338 = _3337[15:14];
    assign _3340 = _3338 == _4114;
    assign _3341 = ~ _3340;
    assign _3370 = { _3341,
                     _3345,
                     _3349,
                     _3353,
                     _3357,
                     _3361,
                     _3365,
                     _3369 };
    assign _3332 = _3303[1:0];
    assign _3334 = _3332 == _4114;
    assign _3335 = ~ _3334;
    assign _3328 = _3303[3:2];
    assign _3330 = _3328 == _4114;
    assign _3331 = ~ _3330;
    assign _3324 = _3303[5:4];
    assign _3326 = _3324 == _4114;
    assign _3327 = ~ _3326;
    assign _3320 = _3303[7:6];
    assign _3322 = _3320 == _4114;
    assign _3323 = ~ _3322;
    assign _3316 = _3303[9:8];
    assign _3318 = _3316 == _4114;
    assign _3319 = ~ _3318;
    assign _3312 = _3303[11:10];
    assign _3314 = _3312 == _4114;
    assign _3315 = ~ _3314;
    assign _3308 = _3303[13:12];
    assign _3310 = _3308 == _4114;
    assign _3311 = ~ _3310;
    assign _3303 = _765[77:62];
    assign _3304 = _3303[15:14];
    assign _3306 = _3304 == _4114;
    assign _3307 = ~ _3306;
    assign _3336 = { _3307,
                     _3311,
                     _3315,
                     _3319,
                     _3323,
                     _3327,
                     _3331,
                     _3335 };
    always @* begin
        case (f_winner)
        0:
            _3439 = _3336;
        1:
            _3439 = _3370;
        2:
            _3439 = _3404;
        default:
            _3439 = _3438;
        endcase
    end
    assign _3474 = f_entry_now ? _3473 : _3439;
    assign f_a_mask = _3474 & _3682;
    assign _9691 = ~ f_a_mask;
    assign _9692 = _226 & _9691;
    assign _9821 = _9692 | _9820;
    assign _9823 = _9821 & _9822;
    assign _9840 = _9823 | _9839;
    assign _6679 = ~ f_slot;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6680 <= _2257;
        else
            if (_6679)
                _6680 <= _687;
    end
    assign _225 = _6680;
    assign _6681 = f_slot ? _688 : _225;
    assign _226 = _6681;
    assign _3300 = _258 == _4114;
    assign f_drive = _3300 | _1369;
    assign _6367 = f_act_en & f_drive;
    assign _9841 = _6367 ? _9840 : _226;
    assign _3879 = _3878 & _690;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _3882 <= _2012;
        else
            _3882 <= _3879;
    end
    assign _3883 = f_slot & _3882;
    assign _3873 = _3872 & f_slot;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _3876 <= _2012;
        else
            _3876 <= _3873;
    end
    assign _228 = host_cover_en;
    assign _230 = host_trace_en;
    assign _3870 = _230 & _228;
    assign _3871 = ~ _3870;
    assign _3862 = { gnd,
                     _2224 };
    assign _3861 = { gnd,
                     _2216 };
    assign _3863 = _3861 + _3862;
    assign _3864 = _2372 < _3863;
    assign _3865 = ~ _3864;
    assign _6682 = _475 & _711;
    assign _6683 = _6682 ? _234 : _2216;
    assign _231 = _6683;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2216 <= _2244;
        else
            _2216 <= _231;
    end
    assign _3858 = _2216 < _2221;
    assign _3859 = ~ _3858;
    assign _3855 = { gnd,
                     _621 };
    assign _3856 = _3855 < _2224;
    assign _2222 = 7'b1000000;
    assign _6688 = _2222 < _234;
    assign _6686 = _234 == _2244;
    assign _6689 = _6686 | _6688;
    assign _6691 = _6689 ? _2222 : _234;
    assign _6684 = _473 & _711;
    assign _6692 = _6684 ? _6691 : _2224;
    assign _232 = _6692;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2224 <= _2222;
        else
            _2224 <= _232;
    end
    assign _3853 = { gnd,
                     _617 };
    assign _3854 = _3853 < _2224;
    assign _3857 = _3854 & _3856;
    assign _3860 = _3857 & _3859;
    assign _3866 = _3860 & _3865;
    assign _3852 = ~ _690;
    assign _3867 = _3852 | _3866;
    assign _3848 = { gnd,
                     _2221 };
    assign _3849 = _2372 < _3848;
    assign _3850 = ~ _3849;
    assign _3845 = { gnd,
                     _623 };
    assign _3846 = _3845 < _2221;
    assign _6697 = _2222 < _234;
    assign _234 = host_main_locs;
    assign _6695 = _234 == _2244;
    assign _6698 = _6695 | _6697;
    assign _6700 = _6698 ? _2222 : _234;
    assign _6693 = _477 & _711;
    assign _6701 = _6693 ? _6700 : _2221;
    assign _235 = _6701;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2221 <= _2222;
        else
            _2221 <= _235;
    end
    assign _3843 = { gnd,
                     _619 };
    assign _3844 = _3843 < _2221;
    assign _3847 = _3844 & _3846;
    assign _3851 = _3847 & _3850;
    assign _3868 = _3851 & _3867;
    assign _237 = host_crc_expect;
    assign _9682 = 32'b11111111111111111111111111111111;
    assign _6813 = 32'b11101101101110001000001100100000;
    assign _6811 = _6805[31:1];
    assign _6812 = { _2012,
                     _6811 };
    assign _6814 = _6812 ^ _6813;
    assign _6808 = _6805[31:1];
    assign _6809 = { _2012,
                     _6808 };
    assign _6801 = _6795[31:1];
    assign _6802 = { _2012,
                     _6801 };
    assign _6804 = _6802 ^ _6813;
    assign _6798 = _6795[31:1];
    assign _6799 = { _2012,
                     _6798 };
    assign _6791 = _6785[31:1];
    assign _6792 = { _2012,
                     _6791 };
    assign _6794 = _6792 ^ _6813;
    assign _6788 = _6785[31:1];
    assign _6789 = { _2012,
                     _6788 };
    assign _6781 = _6775[31:1];
    assign _6782 = { _2012,
                     _6781 };
    assign _6784 = _6782 ^ _6813;
    assign _6778 = _6775[31:1];
    assign _6779 = { _2012,
                     _6778 };
    assign _6771 = _6765[31:1];
    assign _6772 = { _2012,
                     _6771 };
    assign _6774 = _6772 ^ _6813;
    assign _6768 = _6765[31:1];
    assign _6769 = { _2012,
                     _6768 };
    assign _6761 = _6755[31:1];
    assign _6762 = { _2012,
                     _6761 };
    assign _6764 = _6762 ^ _6813;
    assign _6758 = _6755[31:1];
    assign _6759 = { _2012,
                     _6758 };
    assign _6751 = _6745[31:1];
    assign _6752 = { _2012,
                     _6751 };
    assign _6754 = _6752 ^ _6813;
    assign _6748 = _6745[31:1];
    assign _6749 = { _2012,
                     _6748 };
    assign _6741 = _6735[31:1];
    assign _6742 = { _2012,
                     _6741 };
    assign _6744 = _6742 ^ _6813;
    assign _6738 = _6735[31:1];
    assign _6739 = { _2012,
                     _6738 };
    assign _6732 = _378[127:120];
    assign _6731 = _378[119:112];
    assign _6730 = _378[111:104];
    assign _6729 = _378[103:96];
    assign _6728 = _378[95:88];
    assign _6727 = _378[87:80];
    assign _6726 = _378[79:72];
    assign _6725 = _378[71:64];
    assign _6724 = _378[63:56];
    assign _6723 = _378[55:48];
    assign _6722 = _378[47:40];
    assign _6721 = _378[39:32];
    assign _6720 = _378[31:24];
    assign _6719 = _378[23:16];
    assign _6718 = _378[15:8];
    assign _6717 = _378[7:0];
    assign _6714 = f_sw_cnt[3:0];
    assign _6716 = _6714 - _4129;
    always @* begin
        case (_6716)
        0:
            _6733 = _6717;
        1:
            _6733 = _6718;
        2:
            _6733 = _6719;
        3:
            _6733 = _6720;
        4:
            _6733 = _6721;
        5:
            _6733 = _6722;
        6:
            _6733 = _6723;
        7:
            _6733 = _6724;
        8:
            _6733 = _6725;
        9:
            _6733 = _6726;
        10:
            _6733 = _6727;
        11:
            _6733 = _6728;
        12:
            _6733 = _6729;
        13:
            _6733 = _6730;
        14:
            _6733 = _6731;
        default:
            _6733 = _6732;
        endcase
    end
    assign _6734 = { _749,
                     _6733 };
    assign _6711 = f_sw_cnt == _2027;
    assign _6712 = ~ _6711;
    assign _6816 = _6712 ? _6815 : _6709;
    assign _6709 = _6704 ? _9682 : _6707;
    assign _6817 = f_sweeping ? _6816 : _6709;
    assign _238 = _6817;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6707 <= _9682;
        else
            _6707 <= _238;
    end
    assign _6735 = _6707 ^ _6734;
    assign _6736 = _6735[0:0];
    assign _6745 = _6736 ? _6744 : _6739;
    assign _6746 = _6745[0:0];
    assign _6755 = _6746 ? _6754 : _6749;
    assign _6756 = _6755[0:0];
    assign _6765 = _6756 ? _6764 : _6759;
    assign _6766 = _6765[0:0];
    assign _6775 = _6766 ? _6774 : _6769;
    assign _6776 = _6775[0:0];
    assign _6785 = _6776 ? _6784 : _6779;
    assign _6786 = _6785[0:0];
    assign _6795 = _6786 ? _6794 : _6789;
    assign _6796 = _6795[0:0];
    assign _6805 = _6796 ? _6804 : _6799;
    assign _6806 = _6805[0:0];
    assign _6815 = _6806 ? _6814 : _6809;
    assign _9683 = _6815 ^ _9682;
    assign f_sw_match = _9683 == _237;
    assign _9685 = f_sw_last ? f_sw_match : _9681;
    assign _9687 = _9669 ? _2012 : _9685;
    assign _9676 = f_store_we | _241;
    assign _9677 = _9676 | f_spec_we;
    assign _9679 = _9677 ? _2012 : f_image_valid;
    assign _9681 = _6704 ? _2012 : _9679;
    assign _6820 = 13'b0000000000001;
    assign _6821 = f_sw_cnt + _6820;
    assign _6819 = _6704 ? _2027 : f_sw_cnt;
    assign _6822 = f_sweeping ? _6821 : _6819;
    assign _239 = _6822;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_sw_cnt <= _2027;
        else
            f_sw_cnt <= _239;
    end
    assign f_sw_last = f_sw_cnt == _2374;
    assign _9672 = f_sw_last ? _2012 : _9665;
    assign _241 = host_crc_expect_we;
    assign _9666 = _681 | _615;
    assign _9667 = _9666 | _241;
    assign _9668 = _9667 | f_spec_we;
    assign _9669 = f_sweeping & _9668;
    assign _9674 = _9669 ? _2012 : _9672;
    assign _6703 = ~ f_sweeping;
    assign _709 = x_o0 == _4114;
    assign _704 = ~ _690;
    assign _710 = _704 | _709;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9662 <= _4114;
        else
            _9662 <= x_o0;
    end
    assign _9653 = _9588 ? _3833 : _2249;
    assign _9654 = f_entry_now ? _9653 : x_v0;
    assign _9648 = _6849 ? _2248 : x_v0;
    assign _9639 = f_policy == _3833;
    assign _9641 = _9639 ? _4114 : x_v0;
    assign _9638 = f_policy == _2249;
    assign _9643 = _9638 ? _2248 : _9641;
    assign _9637 = f_policy == _4114;
    assign _9645 = _9637 ? _4114 : _9643;
    assign _9646 = f_viol_now ? _9645 : x_v0;
    assign _9649 = _2203 ? _9648 : _9646;
    assign _9634 = _8266 ? _2248 : x_v0;
    assign _9635 = f_cmp_run ? _9634 : x_v0;
    assign _9632 = x_v0 == _3833;
    assign _9636 = _9632 ? _9635 : x_v0;
    assign _9631 = x_v0 == _2249;
    assign _9650 = _9631 ? _9649 : _9636;
    assign _9630 = x_v0 == _2248;
    assign _9655 = _9630 ? _9654 : _9650;
    assign _9626 = f_policy == _2249;
    assign _9624 = f_policy == _2248;
    assign _9627 = _9624 | _9626;
    assign _9628 = ~ _9627;
    assign _2197 = _2196 == x_v2;
    assign _2198 = ~ _2197;
    assign _2195 = f_chgmask3 == _2257;
    assign _2199 = _2195 | _2198;
    assign _2190 = ~ f_chgmask3;
    assign _2189 = f_changed & f_watch;
    assign _2191 = _2189 & _2190;
    assign _2193 = _2191 == _2257;
    assign _2200 = _2193 & _2199;
    assign _2188 = ~ f_late;
    assign _2201 = _2188 | _2200;
    assign _2183 = f_chgmask3 & f_multi_eff;
    assign _2185 = _2183 == _2257;
    assign _2176 = _2129 == _2007;
    assign _2171 = 16'b0000000000000000;
    assign _2172 = _2129 == _2171;
    assign _2173 = _2172 & _2154;
    assign _2170 = _2060 == _2118;
    assign _2174 = _2170 | _2173;
    assign _2177 = _2059 ? _2176 : _2174;
    assign _2169 = _1408 == _2020;
    assign _2178 = _2169 | _2177;
    assign _2166 = _2129 == _2007;
    assign _2162 = _2129 == _2171;
    assign _2163 = _2162 & _2154;
    assign _2160 = _2060 == _2118;
    assign _2164 = _2160 | _2163;
    assign _2167 = _2059 ? _2166 : _2164;
    assign _2158 = _2093 == _2007;
    assign _2153 = { _2264,
                     f_adjage3 };
    assign _2154 = _2057 < _2153;
    assign _2151 = _2093 == _2171;
    assign _2155 = _2151 & _2154;
    assign _2149 = _2060 == _2086;
    assign _2156 = _2149 | _2155;
    assign _2159 = _2059 ? _2158 : _2156;
    assign _2148 = f_slot ? _248 : _250;
    always @* begin
        case (_2148)
        0:
            _2179 = vdd;
        1:
            _2179 = _2159;
        2:
            _2179 = _2167;
        default:
            _2179 = _2178;
        endcase
    end
    assign _2146 = _2129 == _2007;
    assign _2144 = ~ _1369;
    assign _2147 = _2144 | _2146;
    assign _2180 = _2147 | _2179;
    assign _2137 = _1457[61:61];
    assign _2136 = _2134 == _2020;
    assign _2138 = _2136 & _2137;
    assign _2139 = _2138 & f_tx_last;
    assign _2140 = ~ _2139;
    assign _2134 = _1457[60:57];
    always @* begin
        case (_2134)
        0:
            _2141 = _2140;
        1:
            _2141 = _1214;
        2:
            _2141 = _1215;
        3:
            _2141 = _1216;
        4:
            _2141 = _1224;
        5:
            _2141 = _1231;
        6:
            _2141 = f_flag6;
        7:
            _2141 = f_match_a;
        8:
            _2141 = _1282;
        9:
            _2141 = _1290;
        10:
            _2141 = _1298;
        11:
            _2141 = _1306;
        12:
            _2141 = _1316;
        13:
            _2141 = f_flag13;
        14:
            _2141 = _1351;
        default:
            _2141 = f_flag15;
        endcase
    end
    assign _2142 = _2141 ^ _2137;
    assign _2126 = { _2122,
                     gnd };
    assign _2125 = { gnd,
                     _2122 };
    assign _2127 = _2089 ? _2126 : _2125;
    assign _2123 = 15'b111111111111111;
    assign _2122 = _1457[37:23];
    assign _2124 = _2122 == _2123;
    assign _2129 = _2124 ? _2007 : _2127;
    assign _2131 = _2129 == _2007;
    assign _2116 = 17'b00000000000000000;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2117 <= _2116;
        else
            _2117 <= _2114;
    end
    assign _2106 = { _2102,
                     gnd };
    assign _2105 = { gnd,
                     _2102 };
    assign _2107 = _2066 ? _2106 : _2105;
    assign _2101 = _858[65:51];
    assign _2100 = x_v3[65:51];
    assign _2098 = f_beat == _4049;
    assign _2099 = _850 & _2098;
    assign _2102 = _2099 ? _2101 : _2100;
    assign _2104 = _2102 == _2123;
    assign _2109 = _2104 ? _2007 : _2107;
    assign _2110 = { gnd,
                     _2109 };
    assign _2111 = _2110 + _2078;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2114 <= _2116;
        else
            _2114 <= _2111;
    end
    assign _2118 = _690 ? _2117 : _2114;
    assign _2119 = _2118 < _2060;
    assign _2120 = ~ _2119;
    assign _2092 = { _2090,
                     gnd };
    assign _2090 = _1457[22:8];
    assign _2091 = { gnd,
                     _2090 };
    assign _2089 = _1457[38:38];
    assign _2093 = _2089 ? _2092 : _2091;
    assign _2095 = _2093 == _2171;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2085 <= _2116;
        else
            _2085 <= _2082;
    end
    assign _2078 = { _2027,
                     _1974 };
    assign _2074 = { _2072,
                     gnd };
    assign _2071 = _858[50:36];
    assign _2070 = x_v3[50:36];
    assign _2068 = f_beat == _4049;
    assign _2069 = _850 & _2068;
    assign _2072 = _2069 ? _2071 : _2070;
    assign _2073 = { gnd,
                     _2072 };
    assign _2065 = _858[66:66];
    assign _2064 = x_v3[66:66];
    assign _2062 = f_beat == _4049;
    assign _2063 = _850 & _2062;
    assign _2066 = _2063 ? _2065 : _2064;
    assign _2075 = _2066 ? _2074 : _2073;
    assign _2076 = { gnd,
                     _2075 };
    assign _2079 = _2076 + _2078;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2082 <= _2116;
        else
            _2082 <= _2079;
    end
    assign _2086 = _690 ? _2085 : _2082;
    assign _2060 = { gnd,
                     _2057 };
    assign _2087 = _2060 < _2086;
    assign _2088 = ~ _2087;
    assign _2096 = _2088 | _2095;
    assign _2121 = _2096 & _2120;
    assign _1995 = _1457[56:55];
    always @* begin
        case (_1995)
        0:
            _2057 = f_clk0;
        1:
            _2057 = x_v9;
        2:
            _2057 = x_v8;
        default:
            _2057 = x_v8;
        endcase
    end
    assign _2059 = _2057 == _2007;
    assign _2132 = _2059 ? _2131 : _2121;
    assign _2051 = f_changed_all & f_chgmask3;
    assign _2053 = _2051 == _2257;
    assign _2054 = ~ _2053;
    assign _2050 = f_chgmask3 == _2257;
    assign _2055 = _2050 | _2054;
    assign _2044 = _1457[46:39];
    assign _2042 = _1457[54:47];
    assign _2043 = f_pins_s ^ _2042;
    assign _2045 = _2043 & _2044;
    assign _2047 = _2045 == _2257;
    assign _2048 = f_valid3 & _2047;
    assign _2056 = _2048 & _2055;
    assign _2133 = _2056 & _2132;
    assign _2143 = _2133 & _2142;
    assign _2181 = _2143 & _2180;
    assign _2182 = f_in_eval & _2181;
    assign _2186 = _2182 & _2185;
    assign _2187 = _2186 & _1481;
    assign f_fire3 = _2187 & _2201;
    assign _1492 = _1491 == x_v2;
    assign _1493 = ~ _1492;
    assign _1490 = f_chgmask0 == _2257;
    assign _1494 = _1490 | _1493;
    assign _1485 = ~ f_chgmask0;
    assign _1484 = f_changed & f_watch;
    assign _1486 = _1484 & _1485;
    assign _1488 = _1486 == _2257;
    assign _1495 = _1488 & _1494;
    assign _1483 = ~ f_late;
    assign _1496 = _1483 | _1495;
    assign _1426 = f_chgmask0 & f_multi_eff;
    assign _1428 = _1426 == _2257;
    assign _1417 = _1201 == _2007;
    assign _1413 = _1201 == _2171;
    assign _1414 = _1413 & _1387;
    assign _1411 = _842 == _1190;
    assign _1415 = _1411 | _1414;
    assign _1418 = _840 ? _1417 : _1415;
    assign _1410 = _1408 == _2020;
    assign _1419 = _1410 | _1418;
    assign _1399 = _1201 == _2007;
    assign _1395 = _1201 == _2171;
    assign _1396 = _1395 & _1387;
    assign _1393 = _842 == _1190;
    assign _1397 = _1393 | _1396;
    assign _1400 = _840 ? _1399 : _1397;
    assign _1391 = _1165 == _2007;
    assign _1386 = { _2264,
                     f_adjage0 };
    assign _1387 = _838 < _1386;
    assign _1377 = _1165 == _2171;
    assign _1388 = _1377 & _1387;
    assign _1375 = _842 == _1158;
    assign _1389 = _1375 | _1388;
    assign _1392 = _840 ? _1391 : _1389;
    assign _1374 = f_slot ? _248 : _250;
    always @* begin
        case (_1374)
        0:
            _1420 = vdd;
        1:
            _1420 = _1392;
        2:
            _1420 = _1400;
        default:
            _1420 = _1419;
        endcase
    end
    assign _1372 = _1201 == _2007;
    assign _1370 = ~ _1369;
    assign _1373 = _1370 | _1372;
    assign _1421 = _1373 | _1420;
    assign _1209 = _765[61:61];
    assign _1208 = _1206 == _2020;
    assign _1210 = _1208 & _1209;
    assign _1211 = _1210 & f_tx_last;
    assign _1212 = ~ _1211;
    assign _1206 = _765[60:57];
    always @* begin
        case (_1206)
        0:
            _1365 = _1212;
        1:
            _1365 = _1214;
        2:
            _1365 = _1215;
        3:
            _1365 = _1216;
        4:
            _1365 = _1224;
        5:
            _1365 = _1231;
        6:
            _1365 = f_flag6;
        7:
            _1365 = f_match_a;
        8:
            _1365 = _1282;
        9:
            _1365 = _1290;
        10:
            _1365 = _1298;
        11:
            _1365 = _1306;
        12:
            _1365 = _1316;
        13:
            _1365 = f_flag13;
        14:
            _1365 = _1351;
        default:
            _1365 = f_flag15;
        endcase
    end
    assign _1366 = _1365 ^ _1209;
    assign _1198 = { _1194,
                     gnd };
    assign _1197 = { gnd,
                     _1194 };
    assign _1199 = _1161 ? _1198 : _1197;
    assign _1194 = _765[37:23];
    assign _1196 = _1194 == _2123;
    assign _1201 = _1196 ? _2007 : _1199;
    assign _1203 = _1201 == _2007;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1189 <= _2116;
        else
            _1189 <= _1186;
    end
    assign _1178 = { _1174,
                     gnd };
    assign _1177 = { gnd,
                     _1174 };
    assign _1179 = _860 ? _1178 : _1177;
    assign _1173 = _858[93:79];
    assign _1172 = x_v6[93:79];
    assign _1170 = f_beat == _4058;
    assign _1171 = _850 & _1170;
    assign _1174 = _1171 ? _1173 : _1172;
    assign _1176 = _1174 == _2123;
    assign _1181 = _1176 ? _2007 : _1179;
    assign _1182 = { gnd,
                     _1181 };
    assign _1183 = _1182 + _1150;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1186 <= _2116;
        else
            _1186 <= _1183;
    end
    assign _1190 = _690 ? _1189 : _1186;
    assign _1191 = _1190 < _842;
    assign _1192 = ~ _1191;
    assign _1164 = { _1162,
                     gnd };
    assign _1162 = _765[22:8];
    assign _1163 = { gnd,
                     _1162 };
    assign _1161 = _765[38:38];
    assign _1165 = _1161 ? _1164 : _1163;
    assign _1167 = _1165 == _2171;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1157 <= _2116;
        else
            _1157 <= _1154;
    end
    assign _1150 = { _2027,
                     _1149 };
    assign _868 = { _866,
                    gnd };
    assign _865 = _858[78:64];
    assign _864 = x_v6[78:64];
    assign _862 = f_beat == _4058;
    assign _863 = _850 & _862;
    assign _866 = _863 ? _865 : _864;
    assign _867 = { gnd,
                    _866 };
    assign _859 = _858[94:94];
    assign _854 = x_v6[94:94];
    assign _852 = f_beat == _4058;
    assign _853 = _850 & _852;
    assign _860 = _853 ? _859 : _854;
    assign _869 = _860 ? _868 : _867;
    assign _870 = { gnd,
                    _869 };
    assign _1151 = _870 + _1150;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1154 <= _2116;
        else
            _1154 <= _1151;
    end
    assign _1158 = _690 ? _1157 : _1154;
    assign _842 = { gnd,
                    _838 };
    assign _1159 = _842 < _1158;
    assign _1160 = ~ _1159;
    assign _1168 = _1160 | _1167;
    assign _1193 = _1168 & _1192;
    assign _837 = _765[56:55];
    always @* begin
        case (_837)
        0:
            _838 = f_clk0;
        1:
            _838 = x_v9;
        2:
            _838 = x_v8;
        default:
            _838 = x_v8;
        endcase
    end
    assign _840 = _838 == _2007;
    assign _1204 = _840 ? _1203 : _1193;
    assign _831 = f_changed_all & f_chgmask0;
    assign _833 = _831 == _2257;
    assign _834 = ~ _833;
    assign _798 = f_chgmask0 == _2257;
    assign _835 = _798 | _834;
    assign _791 = _765[46:39];
    assign _789 = _765[54:47];
    assign _790 = f_pins_s ^ _789;
    assign _792 = _790 & _791;
    assign _794 = _792 == _2257;
    assign _767 = 6'b000000;
    assign _9617 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9618 <= _9617;
        else
            _9618 <= x_o3;
    end
    assign _9614 = _9608 ? _858 : x_v3;
    assign _9611 = _9608 ? _858 : x_v3;
    assign _9612 = f_late ? _9611 : x_v3;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9600 <= _4060;
        else
            _9600 <= x_o1;
    end
    assign _9588 = f_policy == _3833;
    assign _9590 = _9588 ? _4060 : _9586;
    assign _9586 = f_beat + _4058;
    assign _9591 = f_entry_now ? _9590 : _9586;
    assign _9582 = _6849 ? _4060 : _9576;
    assign _9577 = f_policy == _2249;
    assign _9579 = _9577 ? _4060 : _9576;
    assign _9575 = f_beat + _4058;
    assign _9576 = f_late ? _9575 : f_beat;
    assign _4742 = f_changed_all & f_watch;
    assign _4744 = _4742 == _2257;
    assign _4745 = ~ _4744;
    assign _4740 = ~ _2203;
    assign _4738 = ~ f_late;
    assign _4739 = f_in_eval & _4738;
    assign _4741 = _4739 & _4740;
    assign f_unexp_now = _4741 & _4745;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6837 <= _2012;
        else
            _6837 <= x_o17;
    end
    assign _6826 = ~ f_amb_now;
    assign _6827 = _4737 & _6826;
    assign _6829 = _6827 ? _4069 : _6825;
    assign _6830 = _2203 ? _6825 : _6829;
    assign _6825 = f_act_en ? _2012 : x_v17;
    assign _6823 = x_v0 == _2249;
    assign _6831 = _6823 ? _6830 : _6825;
    assign _242 = _6831;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o17 <= _2012;
        else
            x_o17 <= _242;
    end
    assign _6838 = _690 ? _6837 : x_o17;
    assign x_v17 = _6838;
    assign _4736 = ~ x_v17;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9563 <= _2171;
        else
            _9563 <= ck0_reg;
    end
    assign _9554 = { _2264,
                     _7714 };
    assign _9550 = f_pre_fix & f_tick;
    assign _9549 = 15'b000000000000000;
    assign _9551 = { _9549,
                     _9550 };
    assign _9546 = 16'b0000000000000001;
    assign _9547 = f_clk0 + _9546;
    assign _9543 = f_clk0 == _2007;
    assign _9544 = ~ _9543;
    assign _9545 = f_tick & _9544;
    assign _9548 = _9545 ? _9547 : f_clk0;
    assign _9540 = f_ent_rst[0:0];
    assign _9541 = f_pre_fix & _9540;
    assign _9552 = _9541 ? _9551 : _9548;
    assign _7694 = f_rec[18:16];
    assign _7692 = _1457[84:82];
    assign _7691 = _1445[84:82];
    assign _7690 = _1436[84:82];
    assign _7689 = _765[84:82];
    assign _1918 = _1917 == x_v2;
    assign _1919 = ~ _1918;
    assign _1916 = f_chgmask2 == _2257;
    assign _1920 = _1916 | _1919;
    assign _1911 = ~ f_chgmask2;
    assign _1910 = f_changed & f_watch;
    assign _1912 = _1910 & _1911;
    assign _1914 = _1912 == _2257;
    assign _1921 = _1914 & _1920;
    assign _1909 = ~ f_late;
    assign _1922 = _1909 | _1921;
    assign _1904 = f_chgmask2 & f_multi_eff;
    assign _1906 = _1904 == _2257;
    assign _1897 = _1843 == _2007;
    assign _1893 = _1843 == _2171;
    assign _1894 = _1893 & _1875;
    assign _1891 = _1730 == _1832;
    assign _1895 = _1891 | _1894;
    assign _1898 = _1729 ? _1897 : _1895;
    assign _1890 = _1408 == _2020;
    assign _1899 = _1890 | _1898;
    assign _1887 = _1843 == _2007;
    assign _1883 = _1843 == _2171;
    assign _1884 = _1883 & _1875;
    assign _1881 = _1730 == _1832;
    assign _1885 = _1881 | _1884;
    assign _1888 = _1729 ? _1887 : _1885;
    assign _1879 = _1807 == _2007;
    assign _1874 = { _2264,
                     f_adjage2 };
    assign _1875 = _1727 < _1874;
    assign _1865 = _1807 == _2171;
    assign _1876 = _1865 & _1875;
    assign _1863 = _1730 == _1800;
    assign _1877 = _1863 | _1876;
    assign _1880 = _1729 ? _1879 : _1877;
    assign _1862 = f_slot ? _248 : _250;
    always @* begin
        case (_1862)
        0:
            _1900 = vdd;
        1:
            _1900 = _1880;
        2:
            _1900 = _1888;
        default:
            _1900 = _1899;
        endcase
    end
    assign _1860 = _1843 == _2007;
    assign _1858 = ~ _1369;
    assign _1861 = _1858 | _1860;
    assign _1901 = _1861 | _1900;
    assign _1851 = _1445[61:61];
    assign _1850 = _1848 == _2020;
    assign _1852 = _1850 & _1851;
    assign _1853 = _1852 & f_tx_last;
    assign _1854 = ~ _1853;
    assign _1848 = _1445[60:57];
    always @* begin
        case (_1848)
        0:
            _1855 = _1854;
        1:
            _1855 = _1214;
        2:
            _1855 = _1215;
        3:
            _1855 = _1216;
        4:
            _1855 = _1224;
        5:
            _1855 = _1231;
        6:
            _1855 = f_flag6;
        7:
            _1855 = f_match_a;
        8:
            _1855 = _1282;
        9:
            _1855 = _1290;
        10:
            _1855 = _1298;
        11:
            _1855 = _1306;
        12:
            _1855 = _1316;
        13:
            _1855 = f_flag13;
        14:
            _1855 = _1351;
        default:
            _1855 = f_flag15;
        endcase
    end
    assign _1856 = _1855 ^ _1851;
    assign _1840 = { _1836,
                     gnd };
    assign _1839 = { gnd,
                     _1836 };
    assign _1841 = _1803 ? _1840 : _1839;
    assign _1836 = _1445[37:23];
    assign _1838 = _1836 == _2123;
    assign _1843 = _1838 ? _2007 : _1841;
    assign _1845 = _1843 == _2007;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1831 <= _2116;
        else
            _1831 <= _1828;
    end
    assign _1820 = { _1816,
                     gnd };
    assign _1819 = { gnd,
                     _1816 };
    assign _1821 = _1736 ? _1820 : _1819;
    assign _1815 = _858[93:79];
    assign _1814 = x_v4[93:79];
    assign _1812 = f_beat == _4053;
    assign _1813 = _850 & _1812;
    assign _1816 = _1813 ? _1815 : _1814;
    assign _1818 = _1816 == _2123;
    assign _1823 = _1818 ? _2007 : _1821;
    assign _1824 = { gnd,
                     _1823 };
    assign _1825 = _1824 + _1792;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1828 <= _2116;
        else
            _1828 <= _1825;
    end
    assign _1832 = _690 ? _1831 : _1828;
    assign _1833 = _1832 < _1730;
    assign _1834 = ~ _1833;
    assign _1806 = { _1804,
                     gnd };
    assign _1804 = _1445[22:8];
    assign _1805 = { gnd,
                     _1804 };
    assign _1803 = _1445[38:38];
    assign _1807 = _1803 ? _1806 : _1805;
    assign _1809 = _1807 == _2171;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1799 <= _2116;
        else
            _1799 <= _1796;
    end
    assign _1792 = { _2027,
                     _1791 };
    assign _1744 = { _1742,
                     gnd };
    assign _1741 = _858[78:64];
    assign _1740 = x_v4[78:64];
    assign _1738 = f_beat == _4053;
    assign _1739 = _850 & _1738;
    assign _1742 = _1739 ? _1741 : _1740;
    assign _1743 = { gnd,
                     _1742 };
    assign _1735 = _858[94:94];
    assign _1734 = x_v4[94:94];
    assign _1732 = f_beat == _4053;
    assign _1733 = _850 & _1732;
    assign _1736 = _1733 ? _1735 : _1734;
    assign _1745 = _1736 ? _1744 : _1743;
    assign _1746 = { gnd,
                     _1745 };
    assign _1793 = _1746 + _1792;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1796 <= _2116;
        else
            _1796 <= _1793;
    end
    assign _1800 = _690 ? _1799 : _1796;
    assign _1730 = { gnd,
                     _1727 };
    assign _1801 = _1730 < _1800;
    assign _1802 = ~ _1801;
    assign _1810 = _1802 | _1809;
    assign _1835 = _1810 & _1834;
    assign _1726 = _1445[56:55];
    always @* begin
        case (_1726)
        0:
            _1727 = f_clk0;
        1:
            _1727 = x_v9;
        2:
            _1727 = x_v8;
        default:
            _1727 = x_v8;
        endcase
    end
    assign _1729 = _1727 == _2007;
    assign _1846 = _1729 ? _1845 : _1835;
    assign _1720 = f_changed_all & f_chgmask2;
    assign _1722 = _1720 == _2257;
    assign _1723 = ~ _1722;
    assign _1719 = f_chgmask2 == _2257;
    assign _1724 = _1719 | _1723;
    assign _1713 = _1445[46:39];
    assign _1711 = _1445[54:47];
    assign _1712 = f_pins_s ^ _1711;
    assign _1714 = _1712 & _1713;
    assign _1716 = _1714 == _2257;
    assign _1717 = f_valid2 & _1716;
    assign _1725 = _1717 & _1724;
    assign _1847 = _1725 & _1846;
    assign _1857 = _1847 & _1856;
    assign _1902 = _1857 & _1901;
    assign _1903 = f_in_eval & _1902;
    assign _1907 = _1903 & _1906;
    assign _1908 = _1907 & _1481;
    assign f_fire2 = _1908 & _1922;
    assign _1926 = f_fire2 ? _2249 : _3833;
    assign _1705 = _1704 == x_v2;
    assign _1706 = ~ _1705;
    assign _1703 = f_chgmask1 == _2257;
    assign _1707 = _1703 | _1706;
    assign _1698 = ~ f_chgmask1;
    assign _1697 = f_changed & f_watch;
    assign _1699 = _1697 & _1698;
    assign _1701 = _1699 == _2257;
    assign _1708 = _1701 & _1707;
    assign _1696 = ~ f_late;
    assign _1709 = _1696 | _1708;
    assign _1480 = _1469 == _2257;
    assign _1477 = f_policy == _2248;
    assign _1463 = ~ f_late;
    assign _1460 = _1458 == _767;
    assign _1461 = ~ _1460;
    assign _1462 = _1461 & _845;
    assign f_valid3 = _1462 & _1463;
    assign _1467 = f_valid3 ? f_chgmask3 : _2257;
    assign _1451 = ~ f_late;
    assign _1448 = _1446 == _767;
    assign _1449 = ~ _1448;
    assign _1450 = _1449 & _845;
    assign f_valid2 = _1450 & _1451;
    assign _1455 = f_valid2 ? f_chgmask2 : _2257;
    assign _1443 = f_valid1 ? f_chgmask1 : _2257;
    assign _1434 = f_valid0 ? f_chgmask0 : _2257;
    assign _1435 = f_watch | _1434;
    assign _1444 = _1435 | _1443;
    assign _1456 = _1444 | _1455;
    assign f_relevant = _1456 | _1467;
    assign _1469 = f_multi_eff & f_relevant;
    assign _1471 = _1469 == _2257;
    assign _1472 = ~ _1471;
    assign _1430 = ~ f_late;
    assign _1431 = f_in_eval & _1430;
    assign f_amb_now = _1431 & _1472;
    assign _1474 = ~ f_amb_now;
    assign _1478 = _1474 | _1477;
    assign _1481 = f_late ? _1480 : _1478;
    assign _1424 = f_changed & f_chg_now;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6862 <= _2257;
        else
            _6862 <= x_o38;
    end
    assign _6851 = _6849 ? _2257 : _6846;
    assign _6846 = f_late ? _6843 : _2257;
    assign _6852 = _2203 ? _6851 : _6846;
    assign _6842 = f_changed & f_chg_now;
    assign _6843 = x_v38 | _6842;
    assign _6841 = x_v0 == _3833;
    assign _6844 = _6841 ? _6843 : x_v38;
    assign _6840 = x_v0 == _2249;
    assign _6853 = _6840 ? _6852 : _6844;
    assign _6839 = x_v0 == _2248;
    assign _6854 = _6839 ? _6843 : _6853;
    assign _6856 = f_start_ok ? _2257 : _6854;
    assign _244 = _6856;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o38 <= _2257;
        else
            x_o38 <= _244;
    end
    assign _6863 = _690 ? _6862 : x_o38;
    assign x_v38 = _6863;
    assign f_multi_eff = x_v38 | _1424;
    assign _1691 = f_chgmask1 & f_multi_eff;
    assign _1693 = _1691 == _2257;
    assign _1684 = _1630 == _2007;
    assign _1680 = _1630 == _2171;
    assign _1681 = _1680 & _1662;
    assign _1678 = _1517 == _1619;
    assign _1682 = _1678 | _1681;
    assign _1685 = _1516 ? _1684 : _1682;
    assign _1406 = _1403[7:4];
    assign _1405 = _1403[15:12];
    assign _1407 = _1405 ^ _1406;
    assign _1401 = 16'b1010110011100001;
    assign _6868 = _1403[10:10];
    assign _6867 = _1403[12:12];
    assign _6869 = _6867 ^ _6868;
    assign _6866 = _1403[13:13];
    assign _6870 = _6866 ^ _6869;
    assign _6865 = _1403[15:15];
    assign _6871 = _6865 ^ _6870;
    assign _6864 = _1403[14:0];
    assign _6872 = { _6864,
                     _6871 };
    assign _246 = _6872;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1403 <= _1401;
        else
            _1403 <= _246;
    end
    assign _1404 = _1403[3:0];
    assign _1408 = f_slot ? _1407 : _1404;
    assign _1677 = _1408 == _2020;
    assign _1686 = _1677 | _1685;
    assign _1674 = _1630 == _2007;
    assign _1670 = _1630 == _2171;
    assign _1671 = _1670 & _1662;
    assign _1668 = _1517 == _1619;
    assign _1672 = _1668 | _1671;
    assign _1675 = _1516 ? _1674 : _1672;
    assign _1666 = _1594 == _2007;
    assign _1661 = { _2264,
                     f_adjage1 };
    assign _1662 = _1514 < _1661;
    assign _1652 = _1594 == _2171;
    assign _1663 = _1652 & _1662;
    assign _1650 = _1517 == _1587;
    assign _1664 = _1650 | _1663;
    assign _1667 = _1516 ? _1666 : _1664;
    assign _248 = host_stress_mode_b;
    assign _250 = host_stress_mode;
    assign _1649 = f_slot ? _248 : _250;
    always @* begin
        case (_1649)
        0:
            _1687 = vdd;
        1:
            _1687 = _1667;
        2:
            _1687 = _1675;
        default:
            _1687 = _1686;
        endcase
    end
    assign _1647 = _1630 == _2007;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6875 <= _4114;
        else
            if (f_slot)
                _6875 <= _256;
    end
    assign _251 = _6875;
    assign _6880 = ~ f_slot;
    assign _253 = host_role_b;
    assign _255 = host_role;
    assign _6876 = f_slot ? _253 : _255;
    assign _6877 = f_start_ok ? _6876 : _258;
    assign _256 = _6877;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6881 <= _4114;
        else
            if (_6880)
                _6881 <= _256;
    end
    assign _257 = _6881;
    assign _6882 = f_slot ? _251 : _257;
    assign _258 = _6882;
    assign _1369 = _258 == _2249;
    assign _1645 = ~ _1369;
    assign _1648 = _1645 | _1647;
    assign _1688 = _1648 | _1687;
    assign _260 = host_match_b;
    assign _1360 = f_rx_sr ^ _260;
    assign _1361 = _1360 & _279;
    assign _1363 = _1361 == _2257;
    assign _1355 = _637[3:3];
    assign _1356 = _1355 ^ f_slot;
    assign _1357 = _690 & _1356;
    assign _1358 = ~ _1357;
    assign _6886 = _4338 ? _4069 : _6884;
    assign _6884 = _4304 ? _4069 : _1354;
    assign _6887 = _3069 ? _6886 : _6884;
    assign _6889 = _3120 ? _2012 : _6887;
    assign _6891 = _4289 ? _2012 : _6889;
    assign _261 = _6891;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1354 <= _2012;
        else
            _1354 <= _261;
    end
    assign _1359 = _1354 & _1358;
    assign f_flag15 = _283 ? _1363 : _1359;
    assign _7310 = _6916[7:0];
    assign _7311 = _7310 == _7102;
    assign _7269 = _6916[7:0];
    assign _7270 = _7269 + _7102;
    assign _7271 = { _2257,
                     _7270 };
    assign _7265 = 16'b1010000000000001;
    assign _7263 = _7257[15:1];
    assign _7264 = { _2012,
                     _7263 };
    assign _7266 = _7264 ^ _7265;
    assign _7260 = _7257[15:1];
    assign _7261 = { _2012,
                     _7260 };
    assign _7253 = _7247[15:1];
    assign _7254 = { _2012,
                     _7253 };
    assign _7256 = _7254 ^ _7265;
    assign _7250 = _7247[15:1];
    assign _7251 = { _2012,
                     _7250 };
    assign _7243 = _7237[15:1];
    assign _7244 = { _2012,
                     _7243 };
    assign _7246 = _7244 ^ _7265;
    assign _7240 = _7237[15:1];
    assign _7241 = { _2012,
                     _7240 };
    assign _7233 = _7227[15:1];
    assign _7234 = { _2012,
                     _7233 };
    assign _7236 = _7234 ^ _7265;
    assign _7230 = _7227[15:1];
    assign _7231 = { _2012,
                     _7230 };
    assign _7223 = _7217[15:1];
    assign _7224 = { _2012,
                     _7223 };
    assign _7226 = _7224 ^ _7265;
    assign _7220 = _7217[15:1];
    assign _7221 = { _2012,
                     _7220 };
    assign _7213 = _7207[15:1];
    assign _7214 = { _2012,
                     _7213 };
    assign _7216 = _7214 ^ _7265;
    assign _7210 = _7207[15:1];
    assign _7211 = { _2012,
                     _7210 };
    assign _7203 = _7197[15:1];
    assign _7204 = { _2012,
                     _7203 };
    assign _7206 = _7204 ^ _7265;
    assign _7200 = _7197[15:1];
    assign _7201 = { _2012,
                     _7200 };
    assign _7193 = _7187[15:1];
    assign _7194 = { _2012,
                     _7193 };
    assign _7196 = _7194 ^ _7265;
    assign _7190 = _7187[15:1];
    assign _7191 = { _2012,
                     _7190 };
    assign _7186 = { _2257,
                     _7102 };
    assign _7187 = _6916 ^ _7186;
    assign _7188 = _7187[0:0];
    assign _7197 = _7188 ? _7196 : _7191;
    assign _7198 = _7197[0:0];
    assign _7207 = _7198 ? _7206 : _7201;
    assign _7208 = _7207[0:0];
    assign _7217 = _7208 ? _7216 : _7211;
    assign _7218 = _7217[0:0];
    assign _7227 = _7218 ? _7226 : _7221;
    assign _7228 = _7227[0:0];
    assign _7237 = _7228 ? _7236 : _7231;
    assign _7238 = _7237[0:0];
    assign _7247 = _7238 ? _7246 : _7241;
    assign _7248 = _7247[0:0];
    assign _7257 = _7248 ? _7256 : _7251;
    assign _7258 = _7257[0:0];
    assign _7267 = _7258 ? _7266 : _7261;
    assign _7181 = 8'b00000111;
    assign _7178 = _7173[6:0];
    assign _7180 = { _7178,
                     _2012 };
    assign _7182 = _7180 ^ _7181;
    assign _7175 = _7173[6:0];
    assign _7177 = { _7175,
                     _2012 };
    assign _7168 = _7163[6:0];
    assign _7170 = { _7168,
                     _2012 };
    assign _7172 = _7170 ^ _7181;
    assign _7165 = _7163[6:0];
    assign _7167 = { _7165,
                     _2012 };
    assign _7158 = _7153[6:0];
    assign _7160 = { _7158,
                     _2012 };
    assign _7162 = _7160 ^ _7181;
    assign _7155 = _7153[6:0];
    assign _7157 = { _7155,
                     _2012 };
    assign _7148 = _7143[6:0];
    assign _7150 = { _7148,
                     _2012 };
    assign _7152 = _7150 ^ _7181;
    assign _7145 = _7143[6:0];
    assign _7147 = { _7145,
                     _2012 };
    assign _7138 = _7133[6:0];
    assign _7140 = { _7138,
                     _2012 };
    assign _7142 = _7140 ^ _7181;
    assign _7135 = _7133[6:0];
    assign _7137 = { _7135,
                     _2012 };
    assign _7128 = _7123[6:0];
    assign _7130 = { _7128,
                     _2012 };
    assign _7132 = _7130 ^ _7181;
    assign _7125 = _7123[6:0];
    assign _7127 = { _7125,
                     _2012 };
    assign _7118 = _7113[6:0];
    assign _7120 = { _7118,
                     _2012 };
    assign _7122 = _7120 ^ _7181;
    assign _7115 = _7113[6:0];
    assign _7117 = { _7115,
                     _2012 };
    assign _7108 = _7103[6:0];
    assign _7110 = { _7108,
                     _2012 };
    assign _7112 = _7110 ^ _7181;
    assign _7105 = _7103[6:0];
    assign _7107 = { _7105,
                     _2012 };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7101 <= _2257;
        else
            _7101 <= _7098;
    end
    assign _6919 = _267[2:2];
    assign _7102 = _6919 ? _7101 : f_eng_d;
    assign _6918 = _6916[7:0];
    assign _7103 = _6918 ^ _7102;
    assign _7104 = _7103[7:7];
    assign _7113 = _7104 ? _7112 : _7107;
    assign _7114 = _7113[7:7];
    assign _7123 = _7114 ? _7122 : _7117;
    assign _7124 = _7123[7:7];
    assign _7133 = _7124 ? _7132 : _7127;
    assign _7134 = _7133[7:7];
    assign _7143 = _7134 ? _7142 : _7137;
    assign _7144 = _7143[7:7];
    assign _7153 = _7144 ? _7152 : _7147;
    assign _7154 = _7153[7:7];
    assign _7163 = _7154 ? _7162 : _7157;
    assign _7164 = _7163[7:7];
    assign _7173 = _7164 ? _7172 : _7167;
    assign _7174 = _7173[7:7];
    assign _7183 = _7174 ? _7182 : _7177;
    assign _7184 = { _2257,
                     _7183 };
    assign _6912 = _6893 == _2249;
    assign _6915 = _6912 ? _2007 : _2171;
    assign _7275 = _6893 == _4114;
    assign _7277 = _7275 ? _2171 : _6915;
    assign _7273 = _6907 ? _7272 : _4160;
    assign _7278 = _6896 ? _7277 : _7273;
    assign _262 = _7278;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4160 <= _2171;
        else
            _4160 <= _262;
    end
    assign _7301 = _6907 ? _2012 : _6910;
    assign _7297 = f_w_rx_pin[2:2];
    assign _7295 = f_w_rx_op == _4114;
    assign _7293 = _1349 & _2203;
    assign _7296 = _7293 & _7295;
    assign _7298 = _7296 & _7297;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7290 <= _2012;
        else
            _7290 <= _1349;
    end
    assign _7287 = _415 & _414;
    assign _7291 = _7287 & _7290;
    assign _7283 = _7282 & _1349;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7286 <= _2012;
        else
            _7286 <= _7283;
    end
    assign _7292 = _7286 | _7291;
    assign _7299 = _7292 | _7298;
    assign _7303 = _7299 ? _4069 : _7301;
    assign _7305 = _6896 ? _2012 : _7303;
    assign _263 = _7305;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6910 <= _2012;
        else
            _6910 <= _263;
    end
    assign _6916 = _6910 ? _6915 : _4160;
    always @* begin
        case (_6893)
        0:
            _7272 = _6916;
        1:
            _7272 = _7184;
        2:
            _7272 = _7267;
        default:
            _7272 = _7271;
        endcase
    end
    assign _7309 = _7272 == _2171;
    assign _7307 = _6893 == _3833;
    assign _7312 = _7307 ? _7311 : _7309;
    assign _6902 = f_act_en & _3700;
    assign _6903 = _6902 & _1349;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6906 <= _2012;
        else
            _6906 <= _6903;
    end
    assign _6898 = _3738 & _1349;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6901 <= _2012;
        else
            _6901 <= _6898;
    end
    assign _6897 = _267[2:2];
    assign _6907 = _6897 ? _6906 : _6901;
    assign _7313 = _6907 ? _7312 : _1345;
    assign _6893 = _267[1:0];
    assign _6895 = _6893 == _4114;
    assign _1346 = _637[5:5];
    assign _1347 = _1346 ^ f_slot;
    assign _1348 = _690 & _1347;
    assign _1349 = ~ _1348;
    assign _6892 = f_start_ok & _1349;
    assign _6896 = _6892 | _6895;
    assign _7315 = _6896 ? _2012 : _7313;
    assign _264 = _7315;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1345 <= _2012;
        else
            _1345 <= _264;
    end
    assign _1350 = _1345 & _1349;
    assign _1338 = _637[3:3];
    assign _1339 = _1338 ^ f_slot;
    assign _1340 = _690 & _1339;
    assign _1341 = ~ _1340;
    assign _7329 = _7327 ? _4069 : _1337;
    assign _7330 = _3078 ? _7329 : _1337;
    assign _7331 = _4338 ? _1337 : _7330;
    assign _7332 = _3069 ? _7331 : _1337;
    assign _7334 = _3120 ? _2012 : _7332;
    assign _7336 = _4289 ? _2012 : _7334;
    assign _265 = _7336;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1337 <= _2012;
        else
            _1337 <= _265;
    end
    assign _1342 = _1337 & _1341;
    assign _267 = host_crc_cfg;
    assign _1331 = _267[1:0];
    assign _1333 = _1331 == _4114;
    assign _1334 = ~ _1333;
    assign _1351 = _1334 ? _1350 : _1342;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7345 <= _2257;
        else
            _7345 <= x_o13;
    end
    assign _7337 = _3738 ? _6974 : f_prev_rx;
    assign _7339 = f_start_ok ? _2257 : _7337;
    assign _268 = _7339;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o13 <= _2257;
        else
            x_o13 <= _268;
    end
    assign _7346 = _690 ? _7345 : x_o13;
    assign f_prev_rx = _7346;
    assign _1325 = ~ f_prev_rx;
    assign _1326 = f_rx_sr ^ _1325;
    assign _1327 = _1326 & _279;
    assign _1329 = _1327 == _2257;
    assign _1320 = _637[3:3];
    assign _1321 = _1320 ^ f_slot;
    assign _1322 = _690 & _1321;
    assign _1323 = ~ _1322;
    assign _7391 = 32'b11000111000001001101110101111011;
    assign _7392 = g_crc == _7391;
    assign _7386 = g_crc[31:16];
    assign _7387 = _7386 ^ _504;
    assign _7388 = _7387 & _502;
    assign _7390 = _7388 == _2171;
    assign _7393 = _500 ? _7392 : _7390;
    assign _7361 = _4329 == _7360;
    assign _7362 = ~ _7361;
    assign _7364 = _7355 ? _7363 : g_crc_bad;
    assign _7365 = _3078 ? _7364 : g_crc_bad;
    assign _7366 = _4338 ? g_crc_bad : _7365;
    assign _7367 = _3069 ? _7366 : g_crc_bad;
    assign _7369 = _3120 ? _2012 : _7367;
    assign _270 = _7369;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_crc_bad <= _2012;
        else
            g_crc_bad <= _270;
    end
    assign _7363 = g_crc_bad | _7362;
    assign _7380 = ~ _7363;
    assign _7378 = 6'b000001;
    assign _7379 = g_left == _7378;
    assign _7381 = _7379 ? _7380 : _1319;
    assign _7382 = _7355 ? _7381 : _1319;
    assign _7383 = _3078 ? _7382 : _1319;
    assign _7384 = _4338 ? _1319 : _7383;
    assign _7385 = _3069 ? _7384 : _1319;
    assign _7373 = ~ _4289;
    assign _7371 = ~ _3120;
    assign _7370 = g_rx_push & _518;
    assign _7372 = _7370 & _7371;
    assign _7374 = _7372 & _7373;
    assign _271 = _7374;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_resid_chk <= _2012;
        else
            g_resid_chk <= _271;
    end
    assign _7394 = g_resid_chk ? _7393 : _7385;
    assign _7396 = _3120 ? _2012 : _7394;
    assign _7398 = _4289 ? _2012 : _7396;
    assign _272 = _7398;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1319 <= _2012;
        else
            _1319 <= _272;
    end
    assign _1324 = _1319 & _1323;
    assign f_flag13 = _283 ? _1329 : _1324;
    assign _1312 = _637[3:3];
    assign _1313 = _1312 ^ f_slot;
    assign _1314 = _690 & _1313;
    assign _1315 = ~ _1314;
    assign _1316 = _1311 & _1315;
    assign _1302 = _637[2:2];
    assign _1303 = _1302 ^ f_slot;
    assign _1304 = _690 & _1303;
    assign _1305 = ~ _1304;
    assign _7402 = _4266 ? _4069 : _7400;
    assign _7400 = _4232 ? _4069 : _1301;
    assign _7403 = _2741 ? _7402 : _7400;
    assign _7405 = _2792 ? _2012 : _7403;
    assign _7407 = _4217 ? _2012 : _7405;
    assign _273 = _7407;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1301 <= _2012;
        else
            _1301 <= _273;
    end
    assign _1306 = _1301 & _1305;
    assign _1294 = _637[2:2];
    assign _1295 = _1294 ^ f_slot;
    assign _1296 = _690 & _1295;
    assign _1297 = ~ _1296;
    assign _7421 = _7419 ? _4069 : _1293;
    assign _7422 = _2750 ? _7421 : _1293;
    assign _7423 = _4266 ? _1293 : _7422;
    assign _7424 = _2741 ? _7423 : _1293;
    assign _7426 = _2792 ? _2012 : _7424;
    assign _7428 = _4217 ? _2012 : _7426;
    assign _274 = _7428;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1293 <= _2012;
        else
            _1293 <= _274;
    end
    assign _1298 = _1293 & _1297;
    assign _1286 = _637[2:2];
    assign _1287 = _1286 ^ f_slot;
    assign _1288 = _690 & _1287;
    assign _1289 = ~ _1288;
    assign _7474 = g_crc_0 == _7391;
    assign _7468 = g_crc_0[31:16];
    assign _7469 = _7468 ^ _569;
    assign _7470 = _7469 & _567;
    assign _7472 = _7470 == _2171;
    assign _7475 = _565 ? _7474 : _7472;
    assign _7443 = _4257 == _7442;
    assign _7444 = ~ _7443;
    assign _7446 = _7437 ? _7445 : g_crc_bad_0;
    assign _7447 = _2750 ? _7446 : g_crc_bad_0;
    assign _7448 = _4266 ? g_crc_bad_0 : _7447;
    assign _7449 = _2741 ? _7448 : g_crc_bad_0;
    assign _7451 = _2792 ? _2012 : _7449;
    assign _275 = _7451;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_crc_bad_0 <= _2012;
        else
            g_crc_bad_0 <= _275;
    end
    assign _7445 = g_crc_bad_0 | _7444;
    assign _7462 = ~ _7445;
    assign _7461 = g_left_0 == _7378;
    assign _7463 = _7461 ? _7462 : _1285;
    assign _7464 = _7437 ? _7463 : _1285;
    assign _7465 = _2750 ? _7464 : _1285;
    assign _7466 = _4266 ? _1285 : _7465;
    assign _7467 = _2741 ? _7466 : _1285;
    assign _7455 = ~ _4217;
    assign _7453 = ~ _2792;
    assign _7452 = g_rx_push_0 & _585;
    assign _7454 = _7452 & _7453;
    assign _7456 = _7454 & _7455;
    assign _276 = _7456;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_resid_chk_0 <= _2012;
        else
            g_resid_chk_0 <= _276;
    end
    assign _7476 = g_resid_chk_0 ? _7475 : _7467;
    assign _7478 = _2792 ? _2012 : _7476;
    assign _7480 = _4217 ? _2012 : _7478;
    assign _277 = _7480;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1285 <= _2012;
        else
            _1285 <= _277;
    end
    assign _1290 = _1285 & _1289;
    assign _1278 = _637[2:2];
    assign _1279 = _1278 ^ f_slot;
    assign _1280 = _690 & _1279;
    assign _1281 = ~ _1280;
    assign _1282 = _1277 & _1281;
    assign _279 = host_match_mask;
    assign _1268 = 8'b11111110;
    assign _1269 = _283 ? _279 : _1268;
    assign _281 = host_match_addr;
    assign _1264 = _281[6:0];
    assign _1265 = { _1264,
                     gnd };
    assign _283 = host_match8;
    assign _1266 = _283 ? _281 : _1265;
    assign _1267 = f_rx_sr ^ _1266;
    assign _1270 = _1267 & _1269;
    assign f_match_a = _1270 == _2257;
    assign _1260 = x_v20[7:7];
    assign _1258 = x_v20[6:6];
    assign _1256 = x_v20[5:5];
    assign _1254 = x_v20[4:4];
    assign _1252 = x_v20[3:3];
    assign _1250 = x_v20[2:2];
    assign _1248 = x_v20[1:1];
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7554 <= _2257;
        else
            _7554 <= x_o20;
    end
    assign _7497 = f_w_rx_op == _2249;
    assign _7495 = f_w_rx_op == _2248;
    assign _7498 = _7495 | _7497;
    assign _7499 = _2203 & _7498;
    assign _7546 = _7499 ? _7545 : _2257;
    assign _7548 = _7493 ? _2257 : _7546;
    assign _284 = _7548;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o20 <= _2257;
        else
            x_o20 <= _284;
    end
    assign _7555 = _690 ? _7554 : x_o20;
    assign x_v20 = _7555;
    assign _1247 = x_v20[0:0];
    assign _1249 = _1247 ^ _1248;
    assign _1251 = _1249 ^ _1250;
    assign _1253 = _1251 ^ _1252;
    assign _1255 = _1253 ^ _1254;
    assign _1257 = _1255 ^ _1256;
    assign _1259 = _1257 ^ _1258;
    assign _1261 = _1259 ^ _1260;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7563 <= _2012;
        else
            _7563 <= x_o19;
    end
    assign _7489 = ~ _3206;
    assign _7487 = f_w_rx_pin[1:1];
    assign _7486 = f_w_rx_op == _3833;
    assign _7488 = _7486 & _7487;
    assign _7490 = _7488 & _7489;
    assign _7483 = f_w_rx_pin[2:2];
    assign _7482 = f_w_rx_op == _4114;
    assign _7484 = _7482 & _7483;
    assign _7491 = _7484 | _7490;
    assign _7492 = _2203 & _7491;
    assign _7493 = f_start_ok | _7492;
    assign _7557 = _7493 ? _2012 : _1262;
    assign _286 = _7557;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o19 <= _2012;
        else
            x_o19 <= _286;
    end
    assign _7564 = _690 ? _7563 : x_o19;
    assign x_v19 = _7564;
    assign _1262 = x_v19 ^ _1261;
    assign _1245 = f_rx_sr[7:7];
    assign _1243 = f_rx_sr[6:6];
    assign _1241 = f_rx_sr[5:5];
    assign _1239 = f_rx_sr[4:4];
    assign _1237 = f_rx_sr[3:3];
    assign _1235 = f_rx_sr[2:2];
    assign _1233 = f_rx_sr[1:1];
    assign _1232 = f_rx_sr[0:0];
    assign _1234 = _1232 ^ _1233;
    assign _1236 = _1234 ^ _1235;
    assign _1238 = _1236 ^ _1237;
    assign _1240 = _1238 ^ _1239;
    assign _1242 = _1240 ^ _1241;
    assign _1244 = _1242 ^ _1243;
    assign _1246 = _1244 ^ _1245;
    assign _289 = host_par_run;
    assign f_flag6 = _289 ? _1262 : _1246;
    assign _7606 = f_rx_used + _5162;
    assign _7604 = f_rx_used - _5162;
    assign _7607 = _5910 ? _7606 : _7604;
    assign _7600 = f_rx_rc - _5162;
    assign _7601 = _5924 ? _7600 : f_rx_rc;
    assign _7596 = ~ _416;
    assign _7590 = ~ f_eng_push;
    assign _7591 = _7573 & _7590;
    assign _7579 = _7573 & f_eng_push;
    assign _7578 = _7577 | _7573;
    assign _7580 = _4457 ? _7579 : _7578;
    assign _7569 = ~ _4457;
    assign _7574 = _7569 & _7573;
    assign _7581 = f_eng_wait ? _7580 : _7574;
    assign _7566 = ~ f_eng_push;
    assign _7565 = ~ f_eng_wait;
    assign _7567 = _7565 & _7566;
    assign _7568 = _416 | _7567;
    assign _7583 = _7568 ? _2012 : _7581;
    assign _290 = _7583;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7577 <= _2012;
        else
            _7577 <= _290;
    end
    assign _7592 = _7577 | _7591;
    assign _7589 = f_eng_wait & _4457;
    assign _7593 = _7589 & _7592;
    assign _7586 = ~ f_eng_push;
    assign _7587 = _7586 | _4457;
    assign _7281 = f_w_rx_pin[1:1];
    assign _7279 = ~ f_entry_now;
    assign _7280 = _3729 & _7279;
    assign _7282 = _7280 & _7281;
    assign _7570 = _7282 & _1230;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7573 <= _2012;
        else
            _7573 <= _7570;
    end
    assign _7584 = ~ f_eng_wait;
    assign _7585 = _7584 & _7573;
    assign _7588 = _7585 & _7587;
    assign _7594 = _7588 | _7593;
    assign _291 = _7594;
    assign _7597 = _291 & _7596;
    assign _7595 = ~ _414;
    assign _7598 = _7595 | _7597;
    assign _7609 = _7598 ? _7608 : _7601;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7612 <= _5160;
        else
            _7612 <= _7609;
    end
    assign f_rx_rc = _7612;
    assign _5906 = f_rx_rc == _5160;
    assign _5923 = ~ _5906;
    assign _294 = host_rx_pop;
    assign _5924 = _294 & _5923;
    assign _5909 = ~ _416;
    assign _5907 = ~ _1226;
    assign _7619 = ~ _7618;
    assign _7615 = f_eng_wait | f_eng_push;
    assign _7613 = _4395 | _4410;
    assign _7614 = _4363 | _7613;
    assign _7616 = _7614 | _7615;
    assign _7620 = _7616 & _7619;
    assign f_rx_push = _7620;
    assign _5908 = f_rx_push & _5907;
    assign _5910 = _5908 & _5909;
    assign _7602 = _5910 ^ _5924;
    assign _7608 = _7602 ? _7607 : f_rx_used;
    assign _7621 = _416 ? _7601 : _7608;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7624 <= _5160;
        else
            _7624 <= _7621;
    end
    assign f_rx_used = _7624;
    assign _1226 = f_rx_used == _4666;
    assign _1231 = _1226 & _1230;
    assign _1216 = f_rx_sr[0:0];
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7666 <= _2257;
        else
            _7666 <= x_o11;
    end
    assign _7654 = f_cmp_op[6:4];
    assign _7656 = _7654 == _4049;
    assign _7651 = _3895 == _4055;
    assign _7652 = ~ _7651;
    assign _7653 = f_cmp_run & _7652;
    assign _7657 = _7653 & _7656;
    assign _7658 = _7657 ? f_cmp_res : _7649;
    assign _7659 = f_cmp_run ? _7658 : _7649;
    assign _7645 = f_tx_sr[7:1];
    assign _7646 = { vdd,
                     _7645 };
    assign _7641 = f_tx_sr[7:4];
    assign _7642 = { _4125,
                     _7641 };
    assign _7638 = f_tx_sr[7:2];
    assign _7639 = { _3833,
                     _7638 };
    assign _7635 = f_tx_sr[7:1];
    assign _7636 = { vdd,
                     _7635 };
    assign _3494 = f_w_rx_pin[1:0];
    assign _3492 = f_w_rx_op == _4114;
    assign _3495 = _3492 ? _3494 : _4114;
    always @* begin
        case (_3495)
        0:
            _7644 = _7636;
        1:
            _7644 = _7639;
        2:
            _7644 = _7642;
        default:
            _7644 = _2255;
        endcase
    end
    assign _7647 = f_entry_now ? _7646 : _7644;
    assign _7633 = _7098[7:7];
    assign _7632 = _7098[6:6];
    assign _7631 = _7098[5:5];
    assign _7630 = _7098[4:4];
    assign _7629 = _7098[3:3];
    assign _7628 = _7098[2:2];
    assign _7627 = _7098[1:1];
    assign _7626 = _7098[0:0];
    assign _7634 = { _7626,
                     _7627,
                     _7628,
                     _7629,
                     _7630,
                     _7631,
                     _7632,
                     _7633 };
    assign _7092 = f_tb_ok & _3211;
    assign _7093 = ~ _7092;
    assign _7094 = { _7093,
                     _7093 };
    assign _7095 = { _7094,
                     _7094 };
    assign _7096 = { _7095,
                     _7095 };
    assign _7097 = f_tb_q | _7096;
    assign _7091 = _1224 ? _2255 : _7089;
    assign _7098 = f_tb_load ? _7097 : _7091;
    always @* begin
        case (f_a_tx_op)
        0:
            _7648 = f_tx_sr;
        1:
            _7648 = _7098;
        2:
            _7648 = _7634;
        default:
            _7648 = _7647;
        endcase
    end
    assign _7649 = f_act_en ? _7648 : f_tx_sr;
    assign _7625 = x_v0 == _3833;
    assign _7660 = _7625 ? _7659 : _7649;
    assign _297 = _7660;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o11 <= _2257;
        else
            x_o11 <= _297;
    end
    assign _7667 = _690 ? _7666 : x_o11;
    assign f_tx_sr = _7667;
    assign _1215 = f_tx_sr[0:0];
    assign _1214 = x_v16 == _2257;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7687 <= _2012;
        else
            _7687 <= x_o18;
    end
    assign f_tx_head_mark = _7088[8:8];
    assign _7678 = { f_tx_head_mark,
                     _7089 };
    assign _7679 = _7678[8:8];
    assign _1223 = ~ _1222;
    assign _1224 = f_tx_empty | _1223;
    assign _7675 = ~ _1224;
    assign _7674 = ~ f_tb_load;
    assign _7676 = _7674 & _7675;
    assign _7680 = _7676 & _7679;
    assign _7671 = f_a_tx_op == _2249;
    assign _7669 = f_a_tx_op == _2248;
    assign _7672 = _7669 | _7671;
    assign _7673 = f_act_en & _7672;
    assign _7681 = _7673 ? _7680 : f_tx_last;
    assign _299 = _7681;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o18 <= _2012;
        else
            x_o18 <= _299;
    end
    assign _7688 = _690 ? _7687 : x_o18;
    assign f_tx_last = _7688;
    assign _1638 = _1436[61:61];
    assign _1637 = _1635 == _2020;
    assign _1639 = _1637 & _1638;
    assign _1640 = _1639 & f_tx_last;
    assign _1641 = ~ _1640;
    assign _1635 = _1436[60:57];
    always @* begin
        case (_1635)
        0:
            _1642 = _1641;
        1:
            _1642 = _1214;
        2:
            _1642 = _1215;
        3:
            _1642 = _1216;
        4:
            _1642 = _1224;
        5:
            _1642 = _1231;
        6:
            _1642 = f_flag6;
        7:
            _1642 = f_match_a;
        8:
            _1642 = _1282;
        9:
            _1642 = _1290;
        10:
            _1642 = _1298;
        11:
            _1642 = _1306;
        12:
            _1642 = _1316;
        13:
            _1642 = f_flag13;
        14:
            _1642 = _1351;
        default:
            _1642 = f_flag15;
        endcase
    end
    assign _1643 = _1642 ^ _1638;
    assign _1627 = { _1623,
                     gnd };
    assign _1626 = { gnd,
                     _1623 };
    assign _1628 = _1590 ? _1627 : _1626;
    assign _1623 = _1436[37:23];
    assign _1625 = _1623 == _2123;
    assign _1630 = _1625 ? _2007 : _1628;
    assign _1632 = _1630 == _2007;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1618 <= _2116;
        else
            _1618 <= _1615;
    end
    assign _1607 = { _1603,
                     gnd };
    assign _1606 = { gnd,
                     _1603 };
    assign _1608 = _1523 ? _1607 : _1606;
    assign _1602 = _858[65:51];
    assign _1601 = x_v5[65:51];
    assign _1599 = f_beat == _4055;
    assign _1600 = _850 & _1599;
    assign _1603 = _1600 ? _1602 : _1601;
    assign _1605 = _1603 == _2123;
    assign _1610 = _1605 ? _2007 : _1608;
    assign _1611 = { gnd,
                     _1610 };
    assign _1612 = _1611 + _1579;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1615 <= _2116;
        else
            _1615 <= _1612;
    end
    assign _1619 = _690 ? _1618 : _1615;
    assign _1620 = _1619 < _1517;
    assign _1621 = ~ _1620;
    assign _1593 = { _1591,
                     gnd };
    assign _1591 = _1436[22:8];
    assign _1592 = { gnd,
                     _1591 };
    assign _1590 = _1436[38:38];
    assign _1594 = _1590 ? _1593 : _1592;
    assign _1596 = _1594 == _2171;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1586 <= _2116;
        else
            _1586 <= _1583;
    end
    assign _1579 = { _2027,
                     _1578 };
    assign _1531 = { _1529,
                     gnd };
    assign _1528 = _858[50:36];
    assign _1527 = x_v5[50:36];
    assign _1525 = f_beat == _4055;
    assign _1526 = _850 & _1525;
    assign _1529 = _1526 ? _1528 : _1527;
    assign _1530 = { gnd,
                     _1529 };
    assign _1522 = _858[66:66];
    assign _1521 = x_v5[66:66];
    assign _1519 = f_beat == _4055;
    assign _1520 = _850 & _1519;
    assign _1523 = _1520 ? _1522 : _1521;
    assign _1532 = _1523 ? _1531 : _1530;
    assign _1533 = { gnd,
                     _1532 };
    assign _1580 = _1533 + _1579;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1583 <= _2116;
        else
            _1583 <= _1580;
    end
    assign _1587 = _690 ? _1586 : _1583;
    assign _1517 = { gnd,
                     _1514 };
    assign _1588 = _1517 < _1587;
    assign _1589 = ~ _1588;
    assign _1597 = _1589 | _1596;
    assign _1622 = _1597 & _1621;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7724 <= _2171;
        else
            _7724 <= x_o8;
    end
    assign _7715 = { _2264,
                     _7714 };
    assign _7708 = f_pre_fix & f_tick;
    assign _7709 = { _9549,
                     _7708 };
    assign _7705 = x_v8 + _9546;
    assign _7701 = x_v8 == _2007;
    assign _7702 = ~ _7701;
    assign _7703 = f_tick & _7702;
    assign _7706 = _7703 ? _7705 : x_v8;
    assign _7698 = f_ent_rst[2:2];
    assign _7699 = f_pre_fix & _7698;
    assign _7710 = _7699 ? _7709 : _7706;
    assign _7696 = f_a_rst[2:2];
    assign _7697 = f_act_en & _7696;
    assign _7716 = _7697 ? _7715 : _7710;
    assign _7718 = f_start_ok ? _2171 : _7716;
    assign _301 = _7718;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o8 <= _2171;
        else
            x_o8 <= _301;
    end
    assign _7725 = _690 ? _7724 : x_o8;
    assign x_v8 = _7725;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7948 <= _2171;
        else
            _7948 <= x_o9;
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1980 <= _2020;
        else
            _1980 <= _1977;
    end
    assign _1966 = _1936[0:0];
    assign _1968 = _1966 ? _1142 : _2020;
    assign _1963 = _1936[1:1];
    assign _1965 = _1963 ? _1112 : _2020;
    assign _1969 = _1965 < _1968;
    assign _1970 = _1969 ? _1968 : _1965;
    assign _1958 = _1936[2:2];
    assign _1960 = _1958 ? _1080 : _2020;
    assign _1955 = _1936[3:3];
    assign _1957 = _1955 ? _1050 : _2020;
    assign _1961 = _1957 < _1960;
    assign _1962 = _1961 ? _1960 : _1957;
    assign _1971 = _1962 < _1970;
    assign _1972 = _1971 ? _1970 : _1962;
    assign _1948 = _1936[4:4];
    assign _1950 = _1948 ? _1016 : _2020;
    assign _1945 = _1936[5:5];
    assign _1947 = _1945 ? _986 : _2020;
    assign _1951 = _1947 < _1950;
    assign _1952 = _1951 ? _1950 : _1947;
    assign _1940 = _1936[6:6];
    assign _1942 = _1940 ? _954 : _2020;
    assign _1935 = _858[35:28];
    assign _1934 = x_v3[35:28];
    assign _1932 = f_beat == _4049;
    assign _1933 = _850 & _1932;
    assign _1936 = _1933 ? _1935 : _1934;
    assign _1937 = _1936[7:7];
    assign _1939 = _1937 ? _924 : _2020;
    assign _1943 = _1939 < _1942;
    assign _1944 = _1943 ? _1942 : _1939;
    assign _1953 = _1944 < _1952;
    assign _1954 = _1953 ? _1952 : _1944;
    assign _1973 = _1954 < _1972;
    assign _1974 = _1973 ? _1972 : _1954;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1977 <= _2020;
        else
            _1977 <= _1974;
    end
    assign f_adjage3 = _690 ? _1980 : _1977;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1872 <= _2020;
        else
            _1872 <= _1869;
    end
    assign _1783 = _1753[0:0];
    assign _1785 = _1783 ? _1142 : _2020;
    assign _1780 = _1753[1:1];
    assign _1782 = _1780 ? _1112 : _2020;
    assign _1786 = _1782 < _1785;
    assign _1787 = _1786 ? _1785 : _1782;
    assign _1775 = _1753[2:2];
    assign _1777 = _1775 ? _1080 : _2020;
    assign _1772 = _1753[3:3];
    assign _1774 = _1772 ? _1050 : _2020;
    assign _1778 = _1774 < _1777;
    assign _1779 = _1778 ? _1777 : _1774;
    assign _1788 = _1779 < _1787;
    assign _1789 = _1788 ? _1787 : _1779;
    assign _1765 = _1753[4:4];
    assign _1767 = _1765 ? _1016 : _2020;
    assign _1762 = _1753[5:5];
    assign _1764 = _1762 ? _986 : _2020;
    assign _1768 = _1764 < _1767;
    assign _1769 = _1768 ? _1767 : _1764;
    assign _1757 = _1753[6:6];
    assign _1759 = _1757 ? _954 : _2020;
    assign _1752 = _858[63:56];
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7742 <= _9617;
        else
            _7742 <= x_o4;
    end
    assign _7738 = _7732 ? _858 : x_v4;
    assign _7735 = _7732 ? _858 : x_v4;
    assign _7736 = f_late ? _7735 : x_v4;
    assign _7731 = f_beat == _4053;
    assign _7729 = ~ f_in_compute;
    assign _7732 = _7729 & _7731;
    assign _7733 = _7732 ? _858 : x_v4;
    assign _7728 = x_v0 == _3833;
    assign _7734 = _7728 ? _7733 : x_v4;
    assign _7727 = x_v0 == _2249;
    assign _7737 = _7727 ? _7736 : _7734;
    assign _7726 = x_v0 == _2248;
    assign _7739 = _7726 ? _7738 : _7737;
    assign _303 = _7739;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o4 <= _9617;
        else
            x_o4 <= _303;
    end
    assign _7743 = _690 ? _7742 : x_o4;
    assign x_v4 = _7743;
    assign _1751 = x_v4[63:56];
    assign _1749 = f_beat == _4053;
    assign _1750 = _850 & _1749;
    assign _1753 = _1750 ? _1752 : _1751;
    assign _1754 = _1753[7:7];
    assign _1756 = _1754 ? _924 : _2020;
    assign _1760 = _1756 < _1759;
    assign _1761 = _1760 ? _1759 : _1756;
    assign _1770 = _1761 < _1769;
    assign _1771 = _1770 ? _1769 : _1761;
    assign _1790 = _1771 < _1789;
    assign _1791 = _1790 ? _1789 : _1771;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1869 <= _2020;
        else
            _1869 <= _1791;
    end
    assign f_adjage2 = _690 ? _1872 : _1869;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1659 <= _2020;
        else
            _1659 <= _1656;
    end
    assign _1570 = _1540[0:0];
    assign _1572 = _1570 ? _1142 : _2020;
    assign _1567 = _1540[1:1];
    assign _1569 = _1567 ? _1112 : _2020;
    assign _1573 = _1569 < _1572;
    assign _1574 = _1573 ? _1572 : _1569;
    assign _1562 = _1540[2:2];
    assign _1564 = _1562 ? _1080 : _2020;
    assign _1559 = _1540[3:3];
    assign _1561 = _1559 ? _1050 : _2020;
    assign _1565 = _1561 < _1564;
    assign _1566 = _1565 ? _1564 : _1561;
    assign _1575 = _1566 < _1574;
    assign _1576 = _1575 ? _1574 : _1566;
    assign _1552 = _1540[4:4];
    assign _1554 = _1552 ? _1016 : _2020;
    assign _1549 = _1540[5:5];
    assign _1551 = _1549 ? _986 : _2020;
    assign _1555 = _1551 < _1554;
    assign _1556 = _1555 ? _1554 : _1551;
    assign _1544 = _1540[6:6];
    assign _1546 = _1544 ? _954 : _2020;
    assign _1539 = _858[35:28];
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7760 <= _9617;
        else
            _7760 <= x_o5;
    end
    assign _7756 = _7750 ? _858 : x_v5;
    assign _7753 = _7750 ? _858 : x_v5;
    assign _7754 = f_late ? _7753 : x_v5;
    assign _7749 = f_beat == _4055;
    assign _7747 = ~ f_in_compute;
    assign _7750 = _7747 & _7749;
    assign _7751 = _7750 ? _858 : x_v5;
    assign _7746 = x_v0 == _3833;
    assign _7752 = _7746 ? _7751 : x_v5;
    assign _7745 = x_v0 == _2249;
    assign _7755 = _7745 ? _7754 : _7752;
    assign _7744 = x_v0 == _2248;
    assign _7757 = _7744 ? _7756 : _7755;
    assign _305 = _7757;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o5 <= _9617;
        else
            x_o5 <= _305;
    end
    assign _7761 = _690 ? _7760 : x_o5;
    assign x_v5 = _7761;
    assign _1538 = x_v5[35:28];
    assign _1536 = f_beat == _4055;
    assign _1537 = _850 & _1536;
    assign _1540 = _1537 ? _1539 : _1538;
    assign _1541 = _1540[7:7];
    assign _1543 = _1541 ? _924 : _2020;
    assign _1547 = _1543 < _1546;
    assign _1548 = _1547 ? _1546 : _1543;
    assign _1557 = _1548 < _1556;
    assign _1558 = _1557 ? _1556 : _1548;
    assign _1577 = _1558 < _1576;
    assign _1578 = _1577 ? _1576 : _1558;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1656 <= _2020;
        else
            _1656 <= _1578;
    end
    assign f_adjage1 = _690 ? _1659 : _1656;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1384 <= _2020;
        else
            _1384 <= _1381;
    end
    assign _1140 = { _4060,
                     f_tick };
    assign _1137 = { _4060,
                     f_tick };
    assign _1134 = f_tage0 + _4129;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7775 <= _2020;
        else
            _7775 <= x_o37;
    end
    assign _7767 = f_late ? _1141 : _2020;
    assign _7764 = x_v0 == _3833;
    assign _7765 = _7764 ? _1141 : f_tage0;
    assign _7763 = x_v0 == _2249;
    assign _7768 = _7763 ? _7767 : _7765;
    assign _7762 = x_v0 == _2248;
    assign _7769 = _7762 ? _1141 : _7768;
    assign _307 = _7769;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o37 <= _2020;
        else
            x_o37 <= _307;
    end
    assign _7776 = _690 ? _7775 : x_o37;
    assign f_tage0 = _7776;
    assign _1129 = f_tage0 == _4125;
    assign _1130 = ~ _1129;
    assign _1127 = f_changed[0:0];
    assign _1131 = _1127 & _1130;
    assign _1132 = _1131 & f_tick;
    assign _1135 = _1132 ? _1134 : f_tage0;
    assign _1124 = f_changed[0:0];
    assign _1125 = ~ _1124;
    assign _1123 = f_chg_now[0:0];
    assign _1126 = _1123 & _1125;
    assign _1138 = _1126 ? _1137 : _1135;
    assign _1120 = f_changed[0:0];
    assign _1119 = f_chg_now[0:0];
    assign _1121 = _1119 | _1120;
    assign _1122 = f_pre_fix & _1121;
    assign _1141 = _1122 ? _1140 : _1138;
    assign _1116 = f_changed_all[0:0];
    assign _1117 = _850 & _1116;
    assign _1142 = _1117 ? _1141 : _2020;
    assign _1114 = _877[0:0];
    assign _1143 = _1114 ? _1142 : _2020;
    assign _1110 = { _4060,
                     f_tick };
    assign _1107 = { _4060,
                     f_tick };
    assign _1104 = f_tage1 + _4129;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7790 <= _2020;
        else
            _7790 <= x_o36;
    end
    assign _7782 = f_late ? _1111 : _2020;
    assign _7779 = x_v0 == _3833;
    assign _7780 = _7779 ? _1111 : f_tage1;
    assign _7778 = x_v0 == _2249;
    assign _7783 = _7778 ? _7782 : _7780;
    assign _7777 = x_v0 == _2248;
    assign _7784 = _7777 ? _1111 : _7783;
    assign _309 = _7784;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o36 <= _2020;
        else
            x_o36 <= _309;
    end
    assign _7791 = _690 ? _7790 : x_o36;
    assign f_tage1 = _7791;
    assign _1099 = f_tage1 == _4125;
    assign _1100 = ~ _1099;
    assign _1097 = f_changed[1:1];
    assign _1101 = _1097 & _1100;
    assign _1102 = _1101 & f_tick;
    assign _1105 = _1102 ? _1104 : f_tage1;
    assign _1094 = f_changed[1:1];
    assign _1095 = ~ _1094;
    assign _1093 = f_chg_now[1:1];
    assign _1096 = _1093 & _1095;
    assign _1108 = _1096 ? _1107 : _1105;
    assign _1090 = f_changed[1:1];
    assign _1089 = f_chg_now[1:1];
    assign _1091 = _1089 | _1090;
    assign _1092 = f_pre_fix & _1091;
    assign _1111 = _1092 ? _1110 : _1108;
    assign _1086 = f_changed_all[1:1];
    assign _1087 = _850 & _1086;
    assign _1112 = _1087 ? _1111 : _2020;
    assign _1084 = _877[1:1];
    assign _1113 = _1084 ? _1112 : _2020;
    assign _1144 = _1113 < _1143;
    assign _1145 = _1144 ? _1143 : _1113;
    assign _1078 = { _4060,
                     f_tick };
    assign _1075 = { _4060,
                     f_tick };
    assign _1072 = f_tage2 + _4129;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7805 <= _2020;
        else
            _7805 <= x_o35;
    end
    assign _7797 = f_late ? _1079 : _2020;
    assign _7794 = x_v0 == _3833;
    assign _7795 = _7794 ? _1079 : f_tage2;
    assign _7793 = x_v0 == _2249;
    assign _7798 = _7793 ? _7797 : _7795;
    assign _7792 = x_v0 == _2248;
    assign _7799 = _7792 ? _1079 : _7798;
    assign _311 = _7799;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o35 <= _2020;
        else
            x_o35 <= _311;
    end
    assign _7806 = _690 ? _7805 : x_o35;
    assign f_tage2 = _7806;
    assign _1067 = f_tage2 == _4125;
    assign _1068 = ~ _1067;
    assign _1065 = f_changed[2:2];
    assign _1069 = _1065 & _1068;
    assign _1070 = _1069 & f_tick;
    assign _1073 = _1070 ? _1072 : f_tage2;
    assign _1062 = f_changed[2:2];
    assign _1063 = ~ _1062;
    assign _1061 = f_chg_now[2:2];
    assign _1064 = _1061 & _1063;
    assign _1076 = _1064 ? _1075 : _1073;
    assign _1058 = f_changed[2:2];
    assign _1057 = f_chg_now[2:2];
    assign _1059 = _1057 | _1058;
    assign _1060 = f_pre_fix & _1059;
    assign _1079 = _1060 ? _1078 : _1076;
    assign _1054 = f_changed_all[2:2];
    assign _1055 = _850 & _1054;
    assign _1080 = _1055 ? _1079 : _2020;
    assign _1052 = _877[2:2];
    assign _1081 = _1052 ? _1080 : _2020;
    assign _1048 = { _4060,
                     f_tick };
    assign _1045 = { _4060,
                     f_tick };
    assign _1042 = f_tage3 + _4129;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7820 <= _2020;
        else
            _7820 <= x_o34;
    end
    assign _7812 = f_late ? _1049 : _2020;
    assign _7809 = x_v0 == _3833;
    assign _7810 = _7809 ? _1049 : f_tage3;
    assign _7808 = x_v0 == _2249;
    assign _7813 = _7808 ? _7812 : _7810;
    assign _7807 = x_v0 == _2248;
    assign _7814 = _7807 ? _1049 : _7813;
    assign _313 = _7814;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o34 <= _2020;
        else
            x_o34 <= _313;
    end
    assign _7821 = _690 ? _7820 : x_o34;
    assign f_tage3 = _7821;
    assign _1037 = f_tage3 == _4125;
    assign _1038 = ~ _1037;
    assign _1035 = f_changed[3:3];
    assign _1039 = _1035 & _1038;
    assign _1040 = _1039 & f_tick;
    assign _1043 = _1040 ? _1042 : f_tage3;
    assign _1032 = f_changed[3:3];
    assign _1033 = ~ _1032;
    assign _1031 = f_chg_now[3:3];
    assign _1034 = _1031 & _1033;
    assign _1046 = _1034 ? _1045 : _1043;
    assign _1028 = f_changed[3:3];
    assign _1027 = f_chg_now[3:3];
    assign _1029 = _1027 | _1028;
    assign _1030 = f_pre_fix & _1029;
    assign _1049 = _1030 ? _1048 : _1046;
    assign _1024 = f_changed_all[3:3];
    assign _1025 = _850 & _1024;
    assign _1050 = _1025 ? _1049 : _2020;
    assign _1022 = _877[3:3];
    assign _1051 = _1022 ? _1050 : _2020;
    assign _1082 = _1051 < _1081;
    assign _1083 = _1082 ? _1081 : _1051;
    assign _1146 = _1083 < _1145;
    assign _1147 = _1146 ? _1145 : _1083;
    assign _1014 = { _4060,
                     f_tick };
    assign _1011 = { _4060,
                     f_tick };
    assign _1008 = f_tage4 + _4129;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7835 <= _2020;
        else
            _7835 <= x_o33;
    end
    assign _7827 = f_late ? _1015 : _2020;
    assign _7824 = x_v0 == _3833;
    assign _7825 = _7824 ? _1015 : f_tage4;
    assign _7823 = x_v0 == _2249;
    assign _7828 = _7823 ? _7827 : _7825;
    assign _7822 = x_v0 == _2248;
    assign _7829 = _7822 ? _1015 : _7828;
    assign _315 = _7829;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o33 <= _2020;
        else
            x_o33 <= _315;
    end
    assign _7836 = _690 ? _7835 : x_o33;
    assign f_tage4 = _7836;
    assign _1003 = f_tage4 == _4125;
    assign _1004 = ~ _1003;
    assign _1001 = f_changed[4:4];
    assign _1005 = _1001 & _1004;
    assign _1006 = _1005 & f_tick;
    assign _1009 = _1006 ? _1008 : f_tage4;
    assign _998 = f_changed[4:4];
    assign _999 = ~ _998;
    assign _997 = f_chg_now[4:4];
    assign _1000 = _997 & _999;
    assign _1012 = _1000 ? _1011 : _1009;
    assign _994 = f_changed[4:4];
    assign _993 = f_chg_now[4:4];
    assign _995 = _993 | _994;
    assign _996 = f_pre_fix & _995;
    assign _1015 = _996 ? _1014 : _1012;
    assign _990 = f_changed_all[4:4];
    assign _991 = _850 & _990;
    assign _1016 = _991 ? _1015 : _2020;
    assign _988 = _877[4:4];
    assign _1017 = _988 ? _1016 : _2020;
    assign _984 = { _4060,
                    f_tick };
    assign _981 = { _4060,
                    f_tick };
    assign _978 = f_tage5 + _4129;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7850 <= _2020;
        else
            _7850 <= x_o32;
    end
    assign _7842 = f_late ? _985 : _2020;
    assign _7839 = x_v0 == _3833;
    assign _7840 = _7839 ? _985 : f_tage5;
    assign _7838 = x_v0 == _2249;
    assign _7843 = _7838 ? _7842 : _7840;
    assign _7837 = x_v0 == _2248;
    assign _7844 = _7837 ? _985 : _7843;
    assign _317 = _7844;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o32 <= _2020;
        else
            x_o32 <= _317;
    end
    assign _7851 = _690 ? _7850 : x_o32;
    assign f_tage5 = _7851;
    assign _973 = f_tage5 == _4125;
    assign _974 = ~ _973;
    assign _971 = f_changed[5:5];
    assign _975 = _971 & _974;
    assign _976 = _975 & f_tick;
    assign _979 = _976 ? _978 : f_tage5;
    assign _968 = f_changed[5:5];
    assign _969 = ~ _968;
    assign _967 = f_chg_now[5:5];
    assign _970 = _967 & _969;
    assign _982 = _970 ? _981 : _979;
    assign _964 = f_changed[5:5];
    assign _963 = f_chg_now[5:5];
    assign _965 = _963 | _964;
    assign _966 = f_pre_fix & _965;
    assign _985 = _966 ? _984 : _982;
    assign _960 = f_changed_all[5:5];
    assign _961 = _850 & _960;
    assign _986 = _961 ? _985 : _2020;
    assign _958 = _877[5:5];
    assign _987 = _958 ? _986 : _2020;
    assign _1018 = _987 < _1017;
    assign _1019 = _1018 ? _1017 : _987;
    assign _952 = { _4060,
                    f_tick };
    assign _949 = { _4060,
                    f_tick };
    assign _946 = f_tage6 + _4129;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7865 <= _2020;
        else
            _7865 <= x_o31;
    end
    assign _7857 = f_late ? _953 : _2020;
    assign _7854 = x_v0 == _3833;
    assign _7855 = _7854 ? _953 : f_tage6;
    assign _7853 = x_v0 == _2249;
    assign _7858 = _7853 ? _7857 : _7855;
    assign _7852 = x_v0 == _2248;
    assign _7859 = _7852 ? _953 : _7858;
    assign _319 = _7859;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o31 <= _2020;
        else
            x_o31 <= _319;
    end
    assign _7866 = _690 ? _7865 : x_o31;
    assign f_tage6 = _7866;
    assign _941 = f_tage6 == _4125;
    assign _942 = ~ _941;
    assign _939 = f_changed[6:6];
    assign _943 = _939 & _942;
    assign _944 = _943 & f_tick;
    assign _947 = _944 ? _946 : f_tage6;
    assign _936 = f_changed[6:6];
    assign _937 = ~ _936;
    assign _935 = f_chg_now[6:6];
    assign _938 = _935 & _937;
    assign _950 = _938 ? _949 : _947;
    assign _932 = f_changed[6:6];
    assign _931 = f_chg_now[6:6];
    assign _933 = _931 | _932;
    assign _934 = f_pre_fix & _933;
    assign _953 = _934 ? _952 : _950;
    assign _928 = f_changed_all[6:6];
    assign _929 = _850 & _928;
    assign _954 = _929 ? _953 : _2020;
    assign _926 = _877[6:6];
    assign _955 = _926 ? _954 : _2020;
    assign _922 = { _4060,
                    f_tick };
    assign _919 = { _4060,
                    f_tick };
    assign _916 = f_tage7 + _4129;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7880 <= _2020;
        else
            _7880 <= x_o30;
    end
    assign _7872 = f_late ? _923 : _2020;
    assign _7869 = x_v0 == _3833;
    assign _7870 = _7869 ? _923 : f_tage7;
    assign _7868 = x_v0 == _2249;
    assign _7873 = _7868 ? _7872 : _7870;
    assign _7867 = x_v0 == _2248;
    assign _7874 = _7867 ? _923 : _7873;
    assign _321 = _7874;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o30 <= _2020;
        else
            x_o30 <= _321;
    end
    assign _7881 = _690 ? _7880 : x_o30;
    assign f_tage7 = _7881;
    assign _902 = f_tage7 == _4125;
    assign _903 = ~ _902;
    assign _900 = f_changed[7:7];
    assign _904 = _900 & _903;
    assign _914 = _904 & f_tick;
    assign _917 = _914 ? _916 : f_tage7;
    assign _897 = f_changed[7:7];
    assign _898 = ~ _897;
    assign _896 = f_chg_now[7:7];
    assign _899 = _896 & _898;
    assign _920 = _899 ? _919 : _917;
    assign _893 = f_changed[7:7];
    assign _892 = f_chg_now[7:7];
    assign _894 = _892 | _893;
    assign _895 = f_pre_fix & _894;
    assign _923 = _895 ? _922 : _920;
    assign _880 = f_changed_all[7:7];
    assign _881 = _850 & _880;
    assign _924 = _881 ? _923 : _2020;
    assign _876 = _858[63:56];
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7898 <= _9617;
        else
            _7898 <= x_o6;
    end
    assign _7894 = _7888 ? _858 : x_v6;
    assign _7891 = _7888 ? _858 : x_v6;
    assign _7892 = f_late ? _7891 : x_v6;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _857 <= _9617;
        else
            _857 <= _378;
    end
    assign _858 = _690 ? _857 : _378;
    assign _7887 = f_beat == _4058;
    assign _7885 = ~ f_in_compute;
    assign _7888 = _7885 & _7887;
    assign _7889 = _7888 ? _858 : x_v6;
    assign _7884 = x_v0 == _3833;
    assign _7890 = _7884 ? _7889 : x_v6;
    assign _7883 = x_v0 == _2249;
    assign _7893 = _7883 ? _7892 : _7890;
    assign _7882 = x_v0 == _2248;
    assign _7895 = _7882 ? _7894 : _7893;
    assign _323 = _7895;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o6 <= _9617;
        else
            x_o6 <= _323;
    end
    assign _7899 = _690 ? _7898 : x_o6;
    assign x_v6 = _7899;
    assign _875 = x_v6[63:56];
    assign _873 = f_beat == _4058;
    assign _850 = f_in_fetch | f_late;
    assign _874 = _850 & _873;
    assign _877 = _874 ? _876 : _875;
    assign _878 = _877[7:7];
    assign _925 = _878 ? _924 : _2020;
    assign _956 = _925 < _955;
    assign _957 = _956 ? _955 : _925;
    assign _1020 = _957 < _1019;
    assign _1021 = _1020 ? _1019 : _957;
    assign _1148 = _1021 < _1147;
    assign _1149 = _1148 ? _1147 : _1021;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _1381 <= _2020;
        else
            _1381 <= _1149;
    end
    assign f_adjage0 = _690 ? _1384 : _1381;
    always @* begin
        case (f_winner)
        0:
            _7712 = f_adjage0;
        1:
            _7712 = f_adjage1;
        2:
            _7712 = f_adjage2;
        default:
            _7712 = f_adjage3;
        endcase
    end
    assign _7714 = f_entry_now ? _2020 : _7712;
    assign _7939 = { _2264,
                     _7714 };
    assign _7935 = f_pre_fix & f_tick;
    assign _7936 = { _9549,
                     _7935 };
    assign _7932 = x_v9 + _9546;
    assign _7928 = x_v9 == _2007;
    assign _7929 = ~ _7928;
    assign _911 = 9'b111111111;
    assign _912 = x_v21 == _911;
    assign _909 = 6'b111111;
    assign _908 = x_v21[5:0];
    assign _910 = _908 == _909;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7909 <= _2024;
        else
            _7909 <= x_o21;
    end
    assign _7900 = 9'b000000001;
    assign _7901 = x_v21 + _7900;
    assign _7903 = f_start_ok ? _2024 : _7901;
    assign _325 = _7903;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o21 <= _2024;
        else
            x_o21 <= _325;
    end
    assign _7910 = _690 ? _7909 : x_o21;
    assign x_v21 = _7910;
    assign _905 = x_v21[2:0];
    assign _907 = _905 == _3811;
    always @* begin
        case (_887)
        0:
            f_tick = vdd;
        1:
            f_tick = _907;
        2:
            f_tick = _910;
        default:
            f_tick = _912;
        endcase
    end
    assign _7930 = f_tick & _7929;
    assign _7933 = _7930 ? _7932 : x_v9;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7921 <= _4060;
        else
            _7921 <= x_o48;
    end
    assign _7912 = _2203 ? _7693 : _4060;
    assign _7913 = f_in_eval ? _7912 : f_ent_rst;
    assign _7915 = f_start_ok ? _3811 : _7913;
    assign _327 = _7915;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o48 <= _4060;
        else
            x_o48 <= _327;
    end
    assign _7922 = _690 ? _7921 : x_o48;
    assign f_ent_rst = _7922;
    assign _7925 = f_ent_rst[1:1];
    assign _887 = f_rec[54:53];
    assign _889 = _887 == _4114;
    assign _890 = ~ _889;
    assign _885 = f_beat == _4055;
    assign _330 = host_pre_entry;
    assign _883 = _330 & f_in_fetch;
    assign _886 = _883 & _885;
    assign f_pre_fix = _886 & _890;
    assign _7926 = f_pre_fix & _7925;
    assign _7937 = _7926 ? _7936 : _7933;
    assign _7923 = f_a_rst[1:1];
    assign _7924 = f_act_en & _7923;
    assign _7940 = _7924 ? _7939 : _7937;
    assign _7942 = f_start_ok ? _2171 : _7940;
    assign _331 = _7942;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o9 <= _2171;
        else
            x_o9 <= _331;
    end
    assign _7949 = _690 ? _7948 : x_o9;
    assign x_v9 = _7949;
    assign _1513 = _1436[56:55];
    always @* begin
        case (_1513)
        0:
            _1514 = f_clk0;
        1:
            _1514 = x_v9;
        2:
            _1514 = x_v8;
        default:
            _1514 = x_v8;
        endcase
    end
    assign _1516 = _1514 == _2007;
    assign _1633 = _1516 ? _1632 : _1622;
    assign _826 = { f_in_eval,
                    f_in_eval };
    assign _827 = { _826,
                    _826 };
    assign _828 = { _827,
                    _827 };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7965 <= _2257;
        else
            _7965 <= _7962;
    end
    assign f_chgmask3 = _1457[7:0];
    assign f_chgmask2 = _1445[7:0];
    assign f_chgmask0 = _765[7:0];
    always @* begin
        case (f_winner)
        0:
            _7955 = f_chgmask0;
        1:
            _7955 = f_chgmask1;
        2:
            _7955 = f_chgmask2;
        default:
            _7955 = f_chgmask3;
        endcase
    end
    assign _7956 = _2203 ? _7955 : _2257;
    assign _7957 = ~ _7956;
    assign f_watch = f_rec[48:41];
    assign _7952 = ~ f_watch;
    assign _7953 = f_changed_all & _7952;
    assign _7958 = _7953 & _7957;
    assign _334 = host_keep_chg;
    assign _7950 = f_in_eval & _334;
    assign _7959 = _7950 ? _7958 : _2257;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7962 <= _2257;
        else
            _7962 <= _7959;
    end
    assign _7966 = _690 ? _7965 : _7962;
    assign f_kept = _7966;
    assign _829 = f_kept & _828;
    assign _816 = _812[4:0];
    assign _813 = _812[7:5];
    assign _815 = f_chip_idle ? _4060 : _813;
    assign _817 = { _815,
                    _816 };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _820 <= _2257;
        else
            _820 <= _817;
    end
    assign _808 = _786[4:0];
    assign _805 = _786[7:5];
    assign f_chip_idle = _711;
    assign _807 = f_chip_idle ? _4060 : _805;
    assign _809 = { _807,
                    _808 };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _812 <= _2257;
        else
            _812 <= _809;
    end
    assign _821 = _690 ? _820 : _812;
    assign _822 = _821 & f_alt;
    assign _803 = ~ f_alt;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _801 <= _2257;
        else
            _801 <= _727;
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _727 <= _2257;
        else
            _727 <= f_pins_c;
    end
    assign _802 = _690 ? _801 : _727;
    assign _804 = _802 & _803;
    assign _823 = _804 | _822;
    assign f_chg_now = f_pins_s ^ _823;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7985 <= _2257;
        else
            _7985 <= x_o7;
    end
    assign _7974 = _6849 ? _2257 : _7972;
    assign _7972 = f_late ? f_changed_all : _2257;
    assign _7975 = _2203 ? _7974 : _7972;
    assign _7969 = x_v0 == _3833;
    assign _7970 = _7969 ? f_changed_all : f_changed;
    assign _7968 = x_v0 == _2249;
    assign _7976 = _7968 ? _7975 : _7970;
    assign _7967 = x_v0 == _2248;
    assign _7977 = _7967 ? f_changed_all : _7976;
    assign _7979 = f_start_ok ? _2257 : _7977;
    assign _337 = _7979;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o7 <= _2257;
        else
            x_o7 <= _337;
    end
    assign _7986 = _690 ? _7985 : x_o7;
    assign f_changed = _7986;
    assign _825 = f_changed | f_chg_now;
    assign f_changed_all = _825 | _829;
    assign _1507 = f_changed_all & f_chgmask1;
    assign _1509 = _1507 == _2257;
    assign _1510 = ~ _1509;
    assign f_chgmask1 = _1436[7:0];
    assign _1506 = f_chgmask1 == _2257;
    assign _1511 = _1506 | _1510;
    assign _1500 = _1436[46:39];
    assign _1498 = _1436[54:47];
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _785 <= _5160;
        else
            _785 <= _782;
    end
    assign _6088 = f_cmp_a[7:1];
    assign _6087 = _6077 & f_cmp_c;
    assign _6089 = { _6087,
                     _6088 };
    assign _6086 = f_cmp_a ^ f_cmp_b;
    assign _6085 = f_cmp_a & f_cmp_b;
    assign _6080 = f_cmp_c ^ _6065;
    assign _6077 = f_cmp_op[3:3];
    assign _6076 = _3895 == _4058;
    assign _6078 = _6076 & _6077;
    assign _6074 = _3895 == _4053;
    assign _6079 = _6074 | _6078;
    assign _6081 = _6079 ? _6080 : _6065;
    assign _6082 = { _2257,
                     _6081 };
    assign _6066 = { _6065,
                     _6065 };
    assign _6067 = { _6066,
                     _6066 };
    assign _6068 = { _6067,
                     _6067 };
    assign _6059 = f_cmp_op[21:14];
    assign _6056 = f_clk0[15:8];
    assign _6055 = f_clk0[7:0];
    assign _6057 = _6042 ? _6056 : _6055;
    assign _6049 = f_tb_ok & _3211;
    assign _6050 = ~ _6049;
    assign _6051 = { _6050,
                     _6050 };
    assign _6052 = { _6051,
                     _6051 };
    assign _6053 = { _6052,
                     _6052 };
    assign _6054 = f_tb_q | _6053;
    assign _6048 = f_cmp_op[12:10];
    always @* begin
        case (_6048)
        0:
            _6058 = f_cmp_r0;
        1:
            _6058 = f_cmp_r1;
        2:
            _6058 = f_cmp_r2;
        3:
            _6058 = f_cmp_r3;
        4:
            _6058 = f_rx_sr;
        5:
            _6058 = _6054;
        6:
            _6058 = x_v16;
        default:
            _6058 = _6057;
        endcase
    end
    assign f_cmp_b = _3917 ? _6059 : _6058;
    assign _6069 = f_cmp_b ^ _6068;
    assign _6070 = { gnd,
                     _6069 };
    assign _6044 = f_clk0[15:8];
    assign _6043 = f_clk0[7:0];
    assign _6041 = f_cmp_op[14:14];
    assign _3917 = f_cmp_op[13:13];
    assign _6040 = ~ _3917;
    assign _6042 = _6040 & _6041;
    assign _6045 = _6042 ? _6044 : _6043;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8015 <= _2257;
        else
            _8015 <= x_o16;
    end
    assign _8006 = f_cmp_op[6:4];
    assign _8008 = _8006 == _4047;
    assign _8003 = _3895 == _4055;
    assign _8004 = ~ _8003;
    assign _8005 = f_cmp_run & _8004;
    assign _8009 = _8005 & _8008;
    assign _8010 = _8009 ? f_cmp_res : _8001;
    assign _8011 = f_cmp_run ? _8010 : _8001;
    assign _340 = host_cnt_b;
    assign _7998 = x_v16 + _4388;
    assign _342 = host_cnt_a;
    assign _344 = host_cnt_updown;
    assign _7999 = _344 ? _7998 : _342;
    assign _7996 = x_v16 - _4388;
    assign _7993 = f_rec[22:21];
    assign _7991 = _1457[90:89];
    assign _7990 = _1445[90:89];
    assign _7989 = _1436[90:89];
    assign _7988 = _765[90:89];
    always @* begin
        case (f_winner)
        0:
            _7992 = _7988;
        1:
            _7992 = _7989;
        2:
            _7992 = _7990;
        default:
            _7992 = _7991;
        endcase
    end
    assign _7994 = f_entry_now ? _7993 : _7992;
    always @* begin
        case (_7994)
        0:
            _8000 = x_v16;
        1:
            _8000 = _7996;
        2:
            _8000 = _7999;
        default:
            _8000 = _340;
        endcase
    end
    assign _8001 = f_act_en ? _8000 : x_v16;
    assign _7987 = x_v0 == _3833;
    assign _8012 = _7987 ? _8011 : _8001;
    assign _345 = _8012;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o16 <= _2257;
        else
            x_o16 <= _345;
    end
    assign _8016 = _690 ? _8015 : x_o16;
    assign x_v16 = _8016;
    assign _8023 = f_tb_infl ? _4069 : f_tb_ok;
    assign _8025 = _8018 ? _2012 : _8023;
    assign _8027 = f_cmp_ptr ? _2012 : _8025;
    assign _8029 = _4119 ? _2012 : _8027;
    assign _347 = _8029;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_ok <= _2012;
        else
            f_tb_ok <= _347;
    end
    assign _6034 = f_tb_ok & _3211;
    assign _6035 = ~ _6034;
    assign _6036 = { _6035,
                     _6035 };
    assign _6037 = { _6036,
                     _6036 };
    assign _6038 = { _6037,
                     _6037 };
    assign _3274 = ~ f_tb_wv;
    assign _3223 = f_pkt_tx_req1 | _2429;
    assign _3224 = ~ _3223;
    assign _2358 = ~ _2357;
    assign _2353 = ~ _2352;
    assign _9309 = ~ _2535;
    assign _9310 = _611 & _9309;
    assign _9311 = _9310 | _2810;
    assign _9314 = _9311 ? _2248 : _2249;
    assign _9302 = ~ _2834;
    assign _9303 = _2826 & _9302;
    assign _9304 = _1277 | _9303;
    assign _9305 = _9304 | _9294;
    assign _9307 = _9305 ? _2249 : _9301;
    assign _9288 = g_run_0 + _4058;
    assign _9285 = g_run_0 + _4058;
    assign _9281 = vdd == g_last_0;
    assign _9279 = g_run_0 == _4060;
    assign _9280 = ~ _9279;
    assign _9282 = _9280 & _9281;
    assign _9286 = _9282 ? _9285 : _4058;
    assign _9277 = _593 == _2249;
    assign _9289 = _9277 ? _9288 : _9286;
    assign _9290 = _9289 == _349;
    assign _9271 = g_run_0 + _4058;
    assign _9267 = gnd == g_last_0;
    assign _9265 = g_run_0 == _4060;
    assign _9266 = ~ _9265;
    assign _9268 = _9266 & _9267;
    assign _9272 = _9268 ? _9271 : _4058;
    assign _9263 = _593 == _2249;
    assign _9274 = _9263 ? _4060 : _9272;
    assign _9275 = _9274 == _349;
    assign _9291 = _4257 ? _9290 : _9275;
    assign _9292 = _2744 & _9291;
    assign _9293 = ~ _9292;
    assign _9259 = g_left_0 == _7378;
    assign _9257 = g_left_0 == _767;
    assign _9260 = _7437 ? _9259 : _9257;
    assign _9252 = g_cnt_0 + _9546;
    assign _9253 = _9252 == _2768;
    assign _9250 = g_cnt_0 == _2768;
    assign _9254 = _2770 ? _9253 : _9250;
    assign _9248 = ~ _4266;
    assign _9246 = ~ g_hunt_0;
    assign _9247 = _2741 & _9246;
    assign _9249 = _9247 & _9248;
    assign _9255 = _9249 & _9254;
    assign _9261 = _9255 & _9260;
    assign _9294 = _9261 & _9293;
    assign _9296 = _9294 ? _3833 : _9245;
    assign _9298 = _4266 ? _4114 : _9296;
    assign _9242 = _2834 ? _9240 : _3833;
    assign _9236 = _2345 & _2562;
    assign _9238 = _9236 ? _2249 : g_mode_0;
    assign _9240 = _2812 ? _2249 : _9238;
    assign _9243 = _2826 ? _9242 : _9240;
    assign _9245 = _4232 ? _4114 : _9243;
    assign _2704 = _2698 == _2171;
    assign _2701 = _2617 == _2698;
    assign _2692 = _581[15:2];
    assign _2693 = { _4114,
                     _2692 };
    assign _2689 = _581[15:1];
    assign _2690 = { _2012,
                     _2689 };
    assign _2694 = _2690 + _2693;
    assign _2686 = _581[15:1];
    assign _2687 = { _2012,
                     _2686 };
    assign _2684 = _611 & _2564;
    assign _2695 = _2684 ? _2694 : _2687;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2698 <= _2171;
        else
            _2698 <= _2695;
    end
    assign _2699 = g_ph_0 == _2698;
    assign _2683 = ~ _2682;
    assign _2700 = _2683 & _2699;
    assign _2702 = _2676 ? _2701 : _2700;
    assign _2705 = _2574 ? _2704 : _2702;
    assign _9228 = ~ _2656;
    assign _9226 = ~ _4246;
    assign _9224 = ~ _2535;
    assign _9225 = _2564 & _9224;
    assign _9227 = _9225 & _9226;
    assign _9229 = _9227 & _9228;
    assign _9222 = ~ _7418;
    assign _9223 = g_hunt_0 & _9222;
    assign _9230 = _9223 & _9229;
    assign _9231 = _2750 ? _9230 : _9221;
    assign _4264 = _4257 == _4263;
    assign _4265 = ~ _4264;
    assign _349 = host_lane0_stuff_len;
    assign _9213 = g_run_0 + _4058;
    assign _9214 = _4257 ? _9213 : _4060;
    assign _9209 = g_run_0 + _4058;
    assign _9205 = _4257 == g_last_0;
    assign _9203 = g_run_0 == _4060;
    assign _9204 = ~ _9203;
    assign _9206 = _9204 & _9205;
    assign _9210 = _9206 ? _9209 : _4058;
    assign _9201 = _593 == _2249;
    assign _9215 = _9201 ? _9214 : _9210;
    assign _9216 = _4266 ? _9199 : _9215;
    assign _9195 = g_run_0 + _4058;
    assign _9196 = _8169 ? _9195 : _4060;
    assign _9191 = g_run_0 + _4058;
    assign _9187 = _8169 == g_last_0;
    assign _9185 = g_run_0 == _4060;
    assign _9186 = ~ _9185;
    assign _9188 = _9186 & _9187;
    assign _9192 = _9188 ? _9191 : _4058;
    assign _9183 = _593 == _2249;
    assign _9197 = _9183 ? _9196 : _9192;
    assign _9198 = _2834 ? _9197 : g_run_0;
    assign _2814 = ~ _611;
    assign _9180 = ~ _2377;
    assign _9173 = _2357 ? _4069 : _2352;
    assign _350 = _2352;
    assign _3945 = ~ _350;
    assign _3939 = _637[2:2];
    assign _3938 = _637[0:0];
    assign _3940 = _3938 ^ _3939;
    assign _3941 = _690 & _3940;
    assign _3942 = ~ _3941;
    assign _3943 = ~ _3942;
    assign _8971 = _547 + _5162;
    assign _8969 = _547 - _5162;
    assign _8972 = _6990 ? _8971 : _8969;
    assign _4365 = _547 == _4666;
    assign _6989 = ~ _4365;
    assign _6986 = ~ _545;
    assign _352 = host_tx_push;
    assign _6987 = _352 & _6986;
    assign _8965 = _8227 ? _4395 : _2012;
    assign _4405 = _637[3:3];
    assign _4404 = _637[0:0];
    assign _4406 = _4404 ^ _4405;
    assign _4407 = _690 & _4406;
    assign _4408 = ~ _4407;
    assign _4400 = _637[3:3];
    assign _4399 = _637[1:1];
    assign _4401 = _4399 ^ _4400;
    assign _4402 = _690 & _4401;
    assign _4403 = ~ _4402;
    assign _4409 = _545 ? _4408 : _4403;
    assign _4396 = _525 & _541;
    assign _4397 = ~ _4396;
    assign _3175 = ~ g_rx_push;
    assign _3169 = g_bitpos + _4058;
    assign _3164 = ~ _3077;
    assign g_tx_bit = _3154 & _3162;
    assign _3165 = g_tx_bit & _3164;
    assign _3166 = _3165 & g_data_left;
    assign _3167 = _3107 | _3166;
    assign _3170 = _3167 ? _3169 : g_bitpos;
    assign _3172 = _3170 == _4060;
    assign _3173 = ~ _3172;
    assign _3135 = ~ _500;
    assign _3134 = _3133 & _541;
    assign _3136 = _3134 & _3135;
    assign _3174 = _3136 & _3173;
    assign _3176 = _3174 & _3175;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _3179 <= _2012;
        else
            _3179 <= _3176;
    end
    assign _3121 = _3120 & _500;
    assign _3122 = ~ _3121;
    assign _3112 = g_bitpos == _3811;
    assign _3103 = g_cnt[5:0];
    assign _3104 = _3103 < _490;
    assign _3105 = ~ _3104;
    assign _3100 = 10'b0000000000;
    assign _3099 = g_cnt[15:6];
    assign _3101 = _3099 == _3100;
    assign _3102 = ~ _3101;
    assign _3106 = _3102 | _3105;
    assign _3083 = ~ g_hunt;
    assign _8953 = ~ _2869;
    assign _8954 = _541 & _8953;
    assign _8955 = _8954 | _3138;
    assign _8958 = _8955 ? _2248 : _2249;
    assign _8946 = ~ _3162;
    assign _8947 = _3154 & _8946;
    assign _8948 = _1311 | _8947;
    assign _8949 = _8948 | _8938;
    assign _8951 = _8949 ? _2249 : _8945;
    assign _8932 = g_run + _4058;
    assign _8929 = g_run + _4058;
    assign _8925 = vdd == g_last;
    assign _8923 = g_run == _4060;
    assign _8924 = ~ _8923;
    assign _8926 = _8924 & _8925;
    assign _8930 = _8926 ? _8929 : _4058;
    assign _8921 = _528 == _2249;
    assign _8933 = _8921 ? _8932 : _8930;
    assign _8934 = _8933 == _356;
    assign _8915 = g_run + _4058;
    assign _8911 = gnd == g_last;
    assign _8909 = g_run == _4060;
    assign _8910 = ~ _8909;
    assign _8912 = _8910 & _8911;
    assign _8916 = _8912 ? _8915 : _4058;
    assign _8907 = _528 == _2249;
    assign _8918 = _8907 ? _4060 : _8916;
    assign _8919 = _8918 == _356;
    assign _8935 = _4329 ? _8934 : _8919;
    assign _8936 = _3072 & _8935;
    assign _8937 = ~ _8936;
    assign _8903 = g_left == _7378;
    assign _8901 = g_left == _767;
    assign _8904 = _7355 ? _8903 : _8901;
    assign _8896 = g_cnt + _9546;
    assign _8897 = _8896 == _3096;
    assign _8894 = g_cnt == _3096;
    assign _8898 = _3098 ? _8897 : _8894;
    assign _8892 = ~ _4338;
    assign _8890 = ~ g_hunt;
    assign _8891 = _3069 & _8890;
    assign _8893 = _8891 & _8892;
    assign _8899 = _8893 & _8898;
    assign _8905 = _8899 & _8904;
    assign _8938 = _8905 & _8937;
    assign _8940 = _8938 ? _3833 : _8889;
    assign _8942 = _4338 ? _4114 : _8940;
    assign _8886 = _3162 ? _8884 : _3833;
    assign _8880 = _2396 & _2896;
    assign _8882 = _8880 ? _2249 : g_mode;
    assign _8884 = _3140 ? _2249 : _8882;
    assign _8887 = _3154 ? _8886 : _8884;
    assign _8060 = _3162 ? _8059 : _8032;
    assign _8061 = _3154 ? _8060 : _8032;
    assign _353 = _8061;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8032 <= _2012;
        else
            _8032 <= _353;
    end
    assign _8073 = ~ _8059;
    assign _8071 = ~ f_lane1_out;
    assign _8072 = _8059 ? f_lane1_out : _8071;
    always @* begin
        case (_535)
        0:
            _8074 = _8059;
        1:
            _8074 = _8072;
        2:
            _8074 = _8073;
        default:
            _8074 = _8059;
        endcase
    end
    assign _8075 = _3162 ? _8074 : _4069;
    assign _8076 = _3154 ? _8075 : f_lane1_out;
    assign _8068 = ~ _3153;
    assign _8065 = _535 == _2249;
    assign _8062 = ~ _541;
    assign _8063 = _2398 & _8062;
    assign _8066 = _8063 & _8065;
    assign _8067 = _8066 & _3068;
    assign _8069 = _8067 & _8068;
    assign _8077 = _8069 ? _8032 : _8076;
    assign _8079 = _4304 ? _4069 : _8077;
    assign _8081 = _3133 ? _4069 : _8079;
    assign _8083 = _3120 ? _4069 : _8081;
    assign _8085 = _4289 ? _4069 : _8083;
    assign _354 = _8085;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _354;
    end
    assign _4302 = _2889 == f_lane1_out;
    assign _4303 = ~ _4302;
    assign _3035 = _3029 == _2171;
    assign _3032 = _2948 == _3029;
    assign _3023 = _514[15:2];
    assign _3024 = { _4114,
                     _3023 };
    assign _3020 = _514[15:1];
    assign _3021 = { _2012,
                     _3020 };
    assign _3025 = _3021 + _3024;
    assign _3017 = _514[15:1];
    assign _3018 = { _2012,
                     _3017 };
    assign _3015 = _541 & _2898;
    assign _3026 = _3015 ? _3025 : _3018;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _3029 <= _2171;
        else
            _3029 <= _3026;
    end
    assign _3030 = g_ph == _3029;
    assign _3014 = ~ _3013;
    assign _3031 = _3014 & _3030;
    assign _3033 = _3007 ? _3032 : _3031;
    assign _3036 = _2908 ? _3035 : _3033;
    assign _8872 = ~ _2987;
    assign _8870 = ~ _4318;
    assign _8868 = ~ _2869;
    assign _8869 = _2898 & _8868;
    assign _8871 = _8869 & _8870;
    assign _8873 = _8871 & _8872;
    assign _8866 = ~ _7326;
    assign _8867 = g_hunt & _8866;
    assign _8874 = _8867 & _8873;
    assign _8875 = _3078 ? _8874 : _8865;
    assign _4336 = _4329 == _4335;
    assign _4337 = ~ _4336;
    assign _356 = host_lane1_stuff_len;
    assign _8857 = g_run + _4058;
    assign _8858 = _4329 ? _8857 : _4060;
    assign _8853 = g_run + _4058;
    assign _8849 = _4329 == g_last;
    assign _8847 = g_run == _4060;
    assign _8848 = ~ _8847;
    assign _8850 = _8848 & _8849;
    assign _8854 = _8850 ? _8853 : _4058;
    assign _8845 = _528 == _2249;
    assign _8859 = _8845 ? _8858 : _8854;
    assign _8860 = _4338 ? _8843 : _8859;
    assign _8839 = g_run + _4058;
    assign _8840 = _8059 ? _8839 : _4060;
    assign _8835 = g_run + _4058;
    assign _8088 = _4338 ? _8087 : _4329;
    assign _8086 = _3162 ? _8059 : g_last;
    assign _8087 = _3154 ? _8086 : g_last;
    assign _8089 = _3069 ? _8088 : _8087;
    assign _8091 = _3120 ? _4069 : _8089;
    assign _357 = _8091;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_last <= vdd;
        else
            g_last <= _357;
    end
    assign _4334 = ~ g_last;
    assign _4331 = _528 == _2248;
    assign _4335 = _4331 ? _4334 : gnd;
    assign _8056 = _8048[7:7];
    assign _8055 = _8048[6:6];
    assign _8054 = _8048[5:5];
    assign _8053 = _8048[4:4];
    assign _8052 = _8048[3:3];
    assign _8051 = _8048[2:2];
    assign _8050 = _8048[1:1];
    assign _8046 = _8038[7:7];
    assign _8045 = _8038[6:6];
    assign _8044 = _8038[5:5];
    assign _8043 = _8038[4:4];
    assign _8042 = _8038[3:3];
    assign _8041 = _8038[2:2];
    assign _8040 = _8038[1:1];
    assign _8039 = _8038[0:0];
    assign _8047 = { _8039,
                     _8040,
                     _8041,
                     _8042,
                     _8043,
                     _8044,
                     _8045,
                     _8046 };
    assign _8048 = _376 ? _8038 : _8047;
    assign _8049 = _8048[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _8057 = _8049;
        1:
            _8057 = _8050;
        2:
            _8057 = _8051;
        3:
            _8057 = _8052;
        4:
            _8057 = _8053;
        5:
            _8057 = _8054;
        6:
            _8057 = _8055;
        default:
            _8057 = _8056;
        endcase
    end
    assign _359 = host_lane1_crc_inv;
    assign _361 = host_lane1_init;
    assign _8127 = g_crc[30:0];
    assign _8129 = { _8127,
                     _2012 };
    assign _8120 = g_crc[31:31];
    assign _8121 = _4329 ^ _8120;
    assign _8123 = _8121 ? _363 : _4754;
    assign _8117 = g_crc[30:0];
    assign _8119 = { _8117,
                     _2012 };
    assign _8124 = _8119 ^ _8123;
    assign _8113 = g_cnt[5:0];
    assign _8114 = _8113 < _492;
    assign _8115 = ~ _8114;
    assign _8108 = g_cnt[15:6];
    assign _8110 = _8108 == _3100;
    assign _8111 = ~ _8110;
    assign _8107 = ~ _518;
    assign _8112 = _8107 | _8111;
    assign _8116 = _8112 | _8115;
    assign _8125 = _8116 ? _8124 : _8106;
    assign _8126 = _3098 ? _8125 : _8106;
    assign _8130 = _7355 ? _8129 : _8126;
    assign _8131 = _3078 ? _8130 : _8106;
    assign _8132 = _4338 ? _8106 : _8131;
    assign _363 = host_lane1_poly;
    assign _8098 = g_crc[31:31];
    assign _8099 = _8059 ^ _8098;
    assign _8101 = _8099 ? _363 : _4754;
    assign _8095 = g_crc[30:0];
    assign _8097 = { _8095,
                     _2012 };
    assign _8102 = _8097 ^ _8101;
    assign _8092 = g_crc[30:0];
    assign _8094 = { _8092,
                     _2012 };
    assign _8103 = g_data_left ? _8102 : _8094;
    assign _8104 = _3077 ? g_crc : _8103;
    assign _8105 = _3162 ? _8104 : g_crc;
    assign _8106 = _3154 ? _8105 : g_crc;
    assign _8133 = _3069 ? _8132 : _8106;
    assign _8134 = _3120 ? _361 : _8133;
    assign _8136 = _4289 ? _4754 : _8134;
    assign _364 = _8136;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_crc <= _4754;
        else
            g_crc <= _364;
    end
    assign _7359 = g_crc[31:31];
    assign _7360 = _7359 ^ _359;
    assign _8058 = g_data_left ? _8057 : _7360;
    assign _8059 = _3077 ? _4335 : _8058;
    assign _8831 = _8059 == g_last;
    assign _8829 = g_run == _4060;
    assign _8830 = ~ _8829;
    assign _8832 = _8830 & _8831;
    assign _8836 = _8832 ? _8835 : _4058;
    assign _8827 = _528 == _2249;
    assign _8841 = _8827 ? _8840 : _8836;
    assign _8842 = _3162 ? _8841 : g_run;
    assign _3065 = f_strobes[7:7];
    assign _3064 = f_strobes[6:6];
    assign _3063 = f_strobes[5:5];
    assign _3062 = f_strobes[4:4];
    assign _3061 = f_strobes[3:3];
    assign _3060 = f_strobes[2:2];
    assign _3059 = f_strobes[1:1];
    assign _6647 = ~ _3153;
    assign _6640 = _3154 & _6639;
    assign _8137 = _6640 ? _3162 : g_ck_slot;
    assign _6633 = _4304 | _3133;
    assign _6634 = _6633 | _3120;
    assign _6635 = _6634 | _4289;
    assign _8139 = _6635 ? _2012 : _8137;
    assign _365 = _8139;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_ck_slot <= _2012;
        else
            g_ck_slot <= _365;
    end
    assign _6638 = ~ _537;
    assign _367 = host_lane1_ck_en;
    assign _6636 = ~ _541;
    assign _6637 = _6636 & _367;
    assign _6639 = _6637 & _6638;
    assign _6641 = _6639 & _2398;
    assign _6645 = _6641 & g_ck_slot;
    assign _6646 = _6645 & _3068;
    assign f_strobe1 = _6646 & _6647;
    assign _6669 = ~ _2825;
    assign _6662 = _2826 & _6661;
    assign _8481 = _6662 ? _2834 : g_ck_slot_0;
    assign _8170 = _2834 ? _8169 : _8142;
    assign _8171 = _2826 ? _8170 : _8142;
    assign _368 = _8171;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8142 <= _2012;
        else
            _8142 <= _368;
    end
    assign _8468 = ~ _8169;
    assign _8466 = ~ f_lane0_out;
    assign _8467 = _8169 ? f_lane0_out : _8466;
    assign _8174 = _4266 ? _8173 : _4257;
    assign _8172 = _2834 ? _8169 : g_last_0;
    assign _8173 = _2826 ? _8172 : g_last_0;
    assign _8175 = _2741 ? _8174 : _8173;
    assign _8177 = _2792 ? _4069 : _8175;
    assign _369 = _8177;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_last_0 <= vdd;
        else
            g_last_0 <= _369;
    end
    assign _4262 = ~ g_last_0;
    assign _4259 = _593 == _2248;
    assign _4263 = _4259 ? _4262 : gnd;
    assign _8166 = _8158[7:7];
    assign _8165 = _8158[6:6];
    assign _8164 = _8158[5:5];
    assign _8163 = _8158[4:4];
    assign _8162 = _8158[3:3];
    assign _8161 = _8158[2:2];
    assign _8160 = _8158[1:1];
    assign _8156 = _8148[7:7];
    assign _8155 = _8148[6:6];
    assign _8154 = _8148[5:5];
    assign _8153 = _8148[4:4];
    assign _8152 = _8148[3:3];
    assign _8151 = _8148[2:2];
    assign _8150 = _8148[1:1];
    assign _8209 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8211 = _8208 ? _2012 : _8209;
    assign _8213 = _8201 ? _2012 : _8211;
    assign _370 = _8213;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2357 <= _2012;
        else
            _2357 <= _370;
    end
    assign _8217 = _2357 ? _4191 : _8216;
    assign _371 = _8217;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8216 <= _2257;
        else
            _8216 <= _371;
    end
    assign _372 = _8216;
    assign _7085 = _6993 == _4125;
    assign _7086 = _6990 & _7085;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7087 <= _2024;
        else
            if (_7086)
                _7087 <= _6983;
    end
    assign _7079 = _6993 == _6014;
    assign _7080 = _6990 & _7079;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7081 <= _2024;
        else
            if (_7080)
                _7081 <= _6983;
    end
    assign _7073 = _6993 == _6008;
    assign _7074 = _6990 & _7073;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7075 <= _2024;
        else
            if (_7074)
                _7075 <= _6983;
    end
    assign _7067 = _6993 == _6002;
    assign _7068 = _6990 & _7067;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7069 <= _2024;
        else
            if (_7068)
                _7069 <= _6983;
    end
    assign _7061 = _6993 == _5996;
    assign _7062 = _6990 & _7061;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7063 <= _2024;
        else
            if (_7062)
                _7063 <= _6983;
    end
    assign _7055 = _6993 == _5990;
    assign _7056 = _6990 & _7055;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7057 <= _2024;
        else
            if (_7056)
                _7057 <= _6983;
    end
    assign _7049 = _6993 == _5984;
    assign _7050 = _6990 & _7049;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7051 <= _2024;
        else
            if (_7050)
                _7051 <= _6983;
    end
    assign _7043 = _6993 == _5978;
    assign _7044 = _6990 & _7043;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7045 <= _2024;
        else
            if (_7044)
                _7045 <= _6983;
    end
    assign _7037 = _6993 == _5972;
    assign _7038 = _6990 & _7037;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7039 <= _2024;
        else
            if (_7038)
                _7039 <= _6983;
    end
    assign _7031 = _6993 == _5966;
    assign _7032 = _6990 & _7031;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7033 <= _2024;
        else
            if (_7032)
                _7033 <= _6983;
    end
    assign _7025 = _6993 == _5960;
    assign _7026 = _6990 & _7025;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7027 <= _2024;
        else
            if (_7026)
                _7027 <= _6983;
    end
    assign _7019 = _6993 == _5954;
    assign _7020 = _6990 & _7019;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7021 <= _2024;
        else
            if (_7020)
                _7021 <= _6983;
    end
    assign _7013 = _6993 == _5948;
    assign _7014 = _6990 & _7013;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7015 <= _2024;
        else
            if (_7014)
                _7015 <= _6983;
    end
    assign _7007 = _6993 == _5942;
    assign _7008 = _6990 & _7007;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7009 <= _2024;
        else
            if (_7008)
                _7009 <= _6983;
    end
    assign _7001 = _6993 == _4129;
    assign _7002 = _6990 & _7001;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _7003 <= _2024;
        else
            if (_7002)
                _7003 <= _6983;
    end
    assign _8219 = _6993 + _4129;
    assign _8220 = _6990 ? _8219 : _6993;
    assign _373 = _8220;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6993 <= _2020;
        else
            _6993 <= _373;
    end
    assign _6995 = _6993 == _2020;
    assign _6996 = _6990 & _6995;
    assign _8227 = _4395 & _4410;
    assign _8228 = _8227 ? g_byte : _8225;
    assign _8226 = _8222 ? g_byte : _8225;
    assign _8229 = _4414 ? _8228 : _8226;
    assign _374 = _8229;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8225 <= _2257;
        else
            _8225 <= _374;
    end
    assign _8311 = g_byte[7:1];
    assign _8312 = { _4329,
                     _8311 };
    assign _8309 = g_byte[6:0];
    assign _8310 = { _8309,
                     _4329 };
    assign _376 = host_lane1_lsb_first;
    assign _8313 = _376 ? _8312 : _8310;
    assign _8314 = _3107 ? _8313 : _8308;
    assign _8315 = _3098 ? _8314 : _8308;
    assign _8316 = _3078 ? _8315 : _8308;
    assign _8317 = _4338 ? _8308 : _8316;
    assign _4190 = _378[127:120];
    assign _4189 = _378[119:112];
    assign _4188 = _378[111:104];
    assign _4187 = _378[103:96];
    assign _4186 = _378[95:88];
    assign _4185 = _378[87:80];
    assign _4184 = _378[79:72];
    assign _4183 = _378[71:64];
    assign _4182 = _378[63:56];
    assign _4181 = _378[55:48];
    assign _4180 = _378[47:40];
    assign _4179 = _378[39:32];
    assign _4178 = _378[31:24];
    assign _4177 = _378[23:16];
    assign _4176 = _378[15:8];
    assign _378 = ram_rec_rdata;
    assign _4175 = _378[7:0];
    assign _2487 = f_pkt_addr0[11:0];
    assign _8230 = f_pkt_addr0[11:0];
    assign _8231 = f_pkt_acc0 ? _8230 : f_pkt_wa0;
    assign _379 = _8231;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_pkt_wa0 <= _2264;
        else
            f_pkt_wa0 <= _379;
    end
    assign _2488 = f_pkt_tx_req0 ? _2487 : f_pkt_wa0;
    assign _2481 = f_pkt_addr1[11:0];
    assign _8232 = f_pkt_addr1[11:0];
    assign _8233 = f_pkt_acc1 ? _8232 : f_pkt_wa1;
    assign _380 = _8233;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_pkt_wa1 <= _2264;
        else
            f_pkt_wa1 <= _380;
    end
    assign _2482 = f_pkt_tx_req1 ? _2481 : f_pkt_wa1;
    assign _8234 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _381 = _8234;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_wa <= _2264;
        else
            f_tb_wa <= _381;
    end
    assign _2476 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _3240 = ~ f_sweeping;
    assign _383 = host_pkt_addr;
    assign _3233 = { gnd,
                     _383 };
    assign _3234 = _3233 < _2374;
    assign _3235 = _385 & _3234;
    assign _385 = host_pkt_we;
    assign _8235 = _3241 ? _385 : _3268;
    assign _386 = _8235;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _3268 <= _2012;
        else
            _3268 <= _386;
    end
    assign _8236 = ~ _3268;
    assign _8237 = f_pkt_gh & _8236;
    assign _387 = _8237;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4168 <= _2012;
        else
            _4168 <= _387;
    end
    assign _3260 = ~ f_tb_rv;
    assign _3258 = ~ f_tb_wv;
    assign _3259 = _3225 & _3258;
    assign _3261 = _3259 & _3260;
    assign f_pkt_gh = _3261 & f_pkt_host_v;
    assign _8244 = f_pkt_gh ? _2012 : f_pkt_host_v;
    assign _8246 = _3241 ? _4069 : _8244;
    assign _8248 = f_spec_we ? _2012 : _8246;
    assign _388 = _8248;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_pkt_host_v <= _2012;
        else
            f_pkt_host_v <= _388;
    end
    assign _8249 = f_pkt_host_v | _4168;
    assign _389 = _8249;
    assign _3236 = _389 | _3235;
    assign _3237 = _391 & _3236;
    assign _3238 = ~ _3237;
    assign _391 = host_pkt_req;
    assign _3239 = _391 & _3238;
    assign _3241 = _3239 & _3240;
    assign _8250 = _3241 ? _383 : _2441;
    assign _392 = _8250;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2441 <= _2264;
        else
            _2441 <= _392;
    end
    assign _8271 = f_tb_rd ? _2012 : f_tb_rv;
    assign _8273 = _8018 ? _4069 : _8271;
    assign _8275 = f_cmp_ptr ? _2012 : _8273;
    assign _8258 = f_cmp_ptr ? _4069 : f_tb_moved;
    assign _8260 = f_cmp_ask ? _2012 : _8258;
    assign _8262 = _4119 ? _2012 : _8260;
    assign _393 = _8262;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_moved <= _2012;
        else
            f_tb_moved <= _393;
    end
    assign _8255 = f_cmp_ptr | f_tb_moved;
    assign _8267 = f_cmp_run & _8266;
    assign f_cmp_fire = _8267;
    assign _8251 = f_cmp_fire & _3211;
    assign f_cmp_ask = _8251 & _8255;
    assign _8277 = f_cmp_ask ? _4069 : _8275;
    assign _8279 = _8269 ? _2012 : _8277;
    assign _8280 = _4119 ? _635 : _8279;
    assign _395 = _8280;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_rv <= _2012;
        else
            f_tb_rv <= _395;
    end
    assign _8295 = f_tb_wr ? _2012 : f_tb_wv;
    assign f_tb_wr = _3225 & f_tb_wv;
    assign _3219 = ~ f_tb_wv;
    assign _3227 = _3219 | f_tb_wr;
    assign _2466 = _397 < _5960;
    assign _2467 = ~ _2466;
    assign _2463 = _397 < _5966;
    assign _2464 = ~ _2463;
    assign _2460 = _397 < _5972;
    assign _2461 = ~ _2460;
    assign _2457 = _397 < _5978;
    assign _2458 = ~ _2457;
    assign _2454 = _397 < _5984;
    assign _2455 = ~ _2454;
    assign _2451 = _397 < _5990;
    assign _2452 = ~ _2451;
    assign _397 = host_tbl_size;
    assign _2448 = _397 < _5996;
    assign _2449 = ~ _2448;
    assign _2469 = { _2449,
                     _2452,
                     _2455,
                     _2458,
                     _2461,
                     _2464,
                     _2467,
                     _4125 };
    assign _2445 = 11'b00000000000;
    assign _8289 = f_tb_ptr[2:0];
    assign _8290 = { _8289,
                     f_cmp_res };
    assign _8283 = f_tb_ptr[2:0];
    assign _8284 = { _8283,
                     f_rx_sr };
    assign _8281 = 11'b00000000001;
    assign _8282 = f_tb_ptr + _8281;
    assign _8285 = f_tb_addr ? _8284 : _8282;
    assign _8287 = f_tb_home ? _2445 : _8285;
    assign _8288 = _8018 ? _8287 : f_tb_ptr;
    assign _8291 = f_cmp_ptr ? _8290 : _8288;
    assign _8293 = _4119 ? _2445 : _8291;
    assign _398 = _8293;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_ptr <= _2445;
        else
            f_tb_ptr <= _398;
    end
    assign _2470 = f_tb_ptr & _2469;
    assign _2471 = { gnd,
                     _2470 };
    assign _400 = host_tbl_base;
    assign _2443 = { _400,
                     _2020 };
    assign f_tb_addr_now = _2443 | _2471;
    assign _3215 = { gnd,
                     f_tb_addr_now };
    assign _3216 = _3215 < _2374;
    assign _3217 = ~ _3216;
    assign _402 = host_tbl_ro;
    assign _3213 = ~ _402;
    assign _3212 = f_tb_store & _3211;
    assign _3214 = _3212 & _3213;
    assign _3218 = _3214 & _3217;
    assign f_tb_acc = _3218 & _3227;
    assign _8297 = f_tb_acc ? _4069 : _8295;
    assign _8299 = f_spec_we ? _2012 : _8297;
    assign _403 = _8299;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_wv <= _2012;
        else
            f_tb_wv <= _403;
    end
    assign _2438 = f_tb_wv | f_tb_rv;
    assign _2477 = _2438 ? _2476 : _2441;
    assign _2483 = f_pkt_g1 ? _2482 : _2477;
    assign _2489 = f_pkt_g0 ? _2488 : _2483;
    assign _8300 = _2489[3:0];
    assign _404 = _8300;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4174 <= _2020;
        else
            _4174 <= _404;
    end
    always @* begin
        case (_4174)
        0:
            _4191 = _4175;
        1:
            _4191 = _4176;
        2:
            _4191 = _4177;
        3:
            _4191 = _4178;
        4:
            _4191 = _4179;
        5:
            _4191 = _4180;
        6:
            _4191 = _4181;
        7:
            _4191 = _4182;
        8:
            _4191 = _4183;
        9:
            _4191 = _4184;
        10:
            _4191 = _4185;
        11:
            _4191 = _4186;
        12:
            _4191 = _4187;
        13:
            _4191 = _4188;
        14:
            _4191 = _4189;
        default:
            _4191 = _4190;
        endcase
    end
    assign _8304 = _2408 ? _4191 : _8303;
    assign _405 = _8304;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8303 <= _2257;
        else
            _8303 <= _405;
    end
    assign _406 = _8303;
    assign _8033 = ~ _541;
    assign _8034 = _525 & _8033;
    assign _8035 = _8034 ? _406 : _7089;
    assign _8037 = _3994 ? _2255 : _8035;
    assign _8038 = _3982 ? _8037 : g_byte;
    assign _8305 = g_data_left ? _8038 : g_byte;
    assign _8306 = _3077 ? g_byte : _8305;
    assign _8307 = _3162 ? _8306 : g_byte;
    assign _8308 = _3154 ? _8307 : g_byte;
    assign _8318 = _3069 ? _8317 : _8308;
    assign _407 = _8318;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_byte <= _2257;
        else
            g_byte <= _407;
    end
    assign _8389 = _4395 ? _8225 : g_byte;
    assign _8326 = _8325 ? f_eng_d : _8323;
    assign _8324 = _8320 ? f_eng_d : _8323;
    assign _8327 = _4457 ? _8326 : _8324;
    assign _8328 = _416 ? _8323 : _8327;
    assign _408 = _8328;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8323 <= _2257;
        else
            _8323 <= _408;
    end
    assign _6969 = f_rx_sr[0:0];
    assign _6971 = { _6969,
                     _2244 };
    assign _6967 = f_rx_sr[7:7];
    assign _6968 = { _2244,
                     _6967 };
    assign _6972 = f_rx_msb ? _6971 : _6968;
    assign _6962 = f_rx_sr[1:0];
    assign _6964 = { _6962,
                     _767 };
    assign _6960 = f_rx_sr[7:6];
    assign _6961 = { _767,
                     _6960 };
    assign _6965 = f_rx_msb ? _6964 : _6961;
    assign _6955 = f_rx_sr[2:0];
    assign _6957 = { _6955,
                     _5160 };
    assign _6953 = f_rx_sr[7:5];
    assign _6954 = { _5160,
                     _6953 };
    assign _6958 = f_rx_msb ? _6957 : _6954;
    assign _6948 = f_rx_sr[3:0];
    assign _6950 = { _6948,
                     _2020 };
    assign _6946 = f_rx_sr[7:4];
    assign _6947 = { _2020,
                     _6946 };
    assign _6951 = f_rx_msb ? _6950 : _6947;
    assign _6941 = f_rx_sr[4:0];
    assign _6943 = { _6941,
                     _4060 };
    assign _6939 = f_rx_sr[7:3];
    assign _6940 = { _4060,
                     _6939 };
    assign _6944 = f_rx_msb ? _6943 : _6940;
    assign _6934 = f_rx_sr[5:0];
    assign _6936 = { _6934,
                     _4114 };
    assign _6932 = f_rx_sr[7:2];
    assign _6933 = { _4114,
                     _6932 };
    assign _6937 = f_rx_msb ? _6936 : _6933;
    assign _6927 = f_rx_sr[6:0];
    assign _6929 = { _6927,
                     _2012 };
    assign _6925 = f_rx_sr[7:1];
    assign _6926 = { _2012,
                     _6925 };
    assign _6930 = f_rx_msb ? _6929 : _6926;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8343 <= _2012;
        else
            _8343 <= x_o15;
    end
    assign _8332 = f_a_rx_op == _2249;
    assign _8334 = _8332 ? _4069 : f_rx_msb;
    assign _8330 = f_a_rx_op == _2248;
    assign _8336 = _8330 ? _2012 : _8334;
    assign _8337 = f_act_en ? _8336 : f_rx_msb;
    assign _409 = _8337;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o15 <= _2012;
        else
            x_o15 <= _409;
    end
    assign _8344 = _690 ? _8343 : x_o15;
    assign f_rx_msb = _8344;
    assign _6923 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _6921 = f_rx_n[2:0];
    assign _6922 = _4060 - _6921;
    always @* begin
        case (_6922)
        0:
            _6973 = _6923;
        1:
            _6973 = _6930;
        2:
            _6973 = _6937;
        3:
            _6973 = _6944;
        4:
            _6973 = _6951;
        5:
            _6973 = _6958;
        6:
            _6973 = _6965;
        default:
            _6973 = _6972;
        endcase
    end
    assign _6974 = f_partial ? _6973 : f_rx_sr;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_eng_d <= _2257;
        else
            f_eng_d <= _6974;
    end
    assign _8325 = f_eng_wait & f_eng_push;
    assign _8384 = _8325 ? f_eng_wait : _2012;
    assign _8319 = ~ f_eng_wait;
    assign _8320 = _8319 & f_eng_push;
    assign _8382 = _8320 ? _4069 : f_eng_wait;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8371 <= _2020;
        else
            _8371 <= x_o14;
    end
    assign _8360 = _8358[3:0];
    assign _8356 = 5'b01000;
    assign _8355 = 5'b00100;
    assign _8354 = 5'b00010;
    always @* begin
        case (_7539)
        0:
            _8357 = _5162;
        1:
            _8357 = _8354;
        2:
            _8357 = _8355;
        default:
            _8357 = _8356;
        endcase
    end
    assign _8352 = { gnd,
                     f_rx_n };
    assign _8358 = _8352 + _8357;
    assign _8359 = _8356 < _8358;
    assign _8362 = _8359 ? _5978 : _8360;
    assign _8348 = f_a_rx_op == _3833;
    assign _8350 = _8348 ? _2020 : f_rx_n;
    assign _8346 = f_a_rx_op == _2249;
    assign _8363 = _8346 ? _8362 : _8350;
    assign _8345 = f_a_rx_op == _2248;
    assign _8364 = _8345 ? _8362 : _8363;
    assign _8365 = f_act_en ? _8364 : f_rx_n;
    assign _411 = _8365;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o14 <= _2020;
        else
            x_o14 <= _411;
    end
    assign _8372 = _690 ? _8371 : x_o14;
    assign f_rx_n = _8372;
    assign _3735 = f_rx_n == _2020;
    assign _3736 = ~ _3735;
    assign _3731 = f_w_rx_pin[0:0];
    assign _3730 = ~ f_entry_now;
    assign f_partial = _3730 & _3731;
    assign _3733 = ~ f_partial;
    assign _3737 = _3733 | _3736;
    assign _3728 = ~ f_tb_store;
    assign _3726 = f_a_rx_op == _3833;
    assign _3727 = f_act_en & _3726;
    assign _3729 = _3727 & _3728;
    assign _3738 = _3729 & _3737;
    assign _4447 = _3738 & _1230;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_eng_push <= _2012;
        else
            f_eng_push <= _4447;
    end
    assign _4456 = f_eng_wait | f_eng_push;
    assign _4453 = _4395 | _4410;
    assign _4454 = ~ _4453;
    assign _4452 = ~ _4363;
    assign _4455 = _4452 & _4454;
    assign _4457 = _4455 & _4456;
    assign _8385 = _4457 ? _8384 : _8382;
    assign _1227 = _637[1:1];
    assign _1228 = _1227 ^ f_slot;
    assign _1229 = _690 & _1228;
    assign _1230 = ~ _1229;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8379 <= _2012;
        else
            _8379 <= _1230;
    end
    assign _414 = host_rx_commit;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8375 <= _2012;
        else
            _8375 <= f_viol_now;
    end
    assign _415 = _8375;
    assign _8376 = _415 & _414;
    assign _8380 = _8376 & _8379;
    assign _416 = _8380;
    assign _8387 = _416 ? _2012 : _8385;
    assign _417 = _8387;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_eng_wait <= _2012;
        else
            f_eng_wait <= _417;
    end
    assign _8388 = f_eng_wait ? _8323 : f_eng_d;
    assign _8390 = _4414 ? _8389 : _8388;
    assign _8391 = _4363 ? g_byte_0 : _8390;
    assign _418 = _8391;
    assign _419 = _418;
    assign _6982 = { gnd,
                     _419 };
    assign _421 = host_tx_data;
    assign _423 = host_tx_mark;
    assign _6981 = { _423,
                     _421 };
    assign _6983 = _546 ? _6982 : _6981;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6997 <= _2024;
        else
            if (_6996)
                _6997 <= _6983;
    end
    assign _8396 = _6980 + _4129;
    assign _8393 = ~ f_tx_empty;
    assign _4962 = ~ _541;
    assign _4963 = _525 & _4962;
    assign _4964 = ~ _4963;
    assign _4965 = _4961 & _4964;
    assign _4955 = ~ _611;
    assign _4956 = _613 & _4955;
    assign _4957 = ~ _4956;
    assign _4958 = _4954 & _4957;
    assign _4966 = _4958 | _4965;
    assign _1219 = _637[0:0];
    assign _1220 = _1219 ^ f_slot;
    assign _1221 = _690 & _1220;
    assign _1222 = ~ _1221;
    assign _4939 = ~ f_tb_load;
    assign _3699 = f_a_tx_op == _2249;
    assign _3694 = f_rec[20:19];
    assign f_a_tx_op = f_entry_now ? _3694 : _3693;
    assign _3697 = f_a_tx_op == _2248;
    assign _3700 = _3697 | _3699;
    assign _4938 = f_act_en & _3700;
    assign _4940 = _4938 & _4939;
    assign _4941 = _4940 & _1222;
    assign _8392 = _4941 | _4966;
    assign _424 = _8392;
    assign _8394 = _424 & _8393;
    assign _8397 = _8394 ? _8396 : _6980;
    assign _425 = _8397;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _6980 <= _2020;
        else
            _6980 <= _425;
    end
    always @* begin
        case (_6980)
        0:
            _7088 = _6997;
        1:
            _7088 = _7003;
        2:
            _7088 = _7009;
        3:
            _7088 = _7015;
        4:
            _7088 = _7021;
        5:
            _7088 = _7027;
        6:
            _7088 = _7033;
        7:
            _7088 = _7039;
        8:
            _7088 = _7045;
        9:
            _7088 = _7051;
        10:
            _7088 = _7057;
        11:
            _7088 = _7063;
        12:
            _7088 = _7069;
        13:
            _7088 = _7075;
        14:
            _7088 = _7081;
        default:
            _7088 = _7087;
        endcase
    end
    assign _7089 = _7088[7:0];
    assign _8143 = ~ _611;
    assign _8144 = _613 & _8143;
    assign _8145 = _8144 ? _372 : _7089;
    assign _8147 = _3946 ? _2255 : _8145;
    assign _8404 = g_byte_0[7:1];
    assign _8405 = { _4257,
                     _8404 };
    assign _8402 = g_byte_0[6:0];
    assign _8403 = { _8402,
                     _4257 };
    assign _8406 = _428 ? _8405 : _8403;
    assign _8407 = _2779 ? _8406 : _8401;
    assign _8408 = _2770 ? _8407 : _8401;
    assign _8409 = _2750 ? _8408 : _8401;
    assign _8410 = _4266 ? _8401 : _8409;
    assign _8398 = g_data_left_0 ? _8148 : g_byte_0;
    assign _8399 = _2749 ? g_byte_0 : _8398;
    assign _8400 = _2834 ? _8399 : g_byte_0;
    assign _8401 = _2826 ? _8400 : g_byte_0;
    assign _8411 = _2741 ? _8410 : _8401;
    assign _426 = _8411;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_byte_0 <= _2257;
        else
            g_byte_0 <= _426;
    end
    assign _8148 = _3934 ? _8147 : g_byte_0;
    assign _8149 = _8148[0:0];
    assign _8157 = { _8149,
                     _8150,
                     _8151,
                     _8152,
                     _8153,
                     _8154,
                     _8155,
                     _8156 };
    assign _428 = host_lane0_lsb_first;
    assign _8158 = _428 ? _8148 : _8157;
    assign _8159 = _8158[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _8167 = _8159;
        1:
            _8167 = _8160;
        2:
            _8167 = _8161;
        3:
            _8167 = _8162;
        4:
            _8167 = _8163;
        5:
            _8167 = _8164;
        6:
            _8167 = _8165;
        default:
            _8167 = _8166;
        endcase
    end
    assign _430 = host_lane0_crc_inv;
    assign _432 = host_lane0_init;
    assign _8447 = g_crc_0[30:0];
    assign _8449 = { _8447,
                     _2012 };
    assign _8440 = g_crc_0[31:31];
    assign _8441 = _4257 ^ _8440;
    assign _8443 = _8441 ? _434 : _4754;
    assign _8437 = g_crc_0[30:0];
    assign _8439 = { _8437,
                     _2012 };
    assign _8444 = _8439 ^ _8443;
    assign _8433 = g_cnt_0[5:0];
    assign _8434 = _8433 < _557;
    assign _8435 = ~ _8434;
    assign _8428 = g_cnt_0[15:6];
    assign _8430 = _8428 == _3100;
    assign _8431 = ~ _8430;
    assign _8427 = ~ _585;
    assign _8432 = _8427 | _8431;
    assign _8436 = _8432 | _8435;
    assign _8445 = _8436 ? _8444 : _8426;
    assign _8446 = _2770 ? _8445 : _8426;
    assign _8450 = _7437 ? _8449 : _8446;
    assign _8451 = _2750 ? _8450 : _8426;
    assign _8452 = _4266 ? _8426 : _8451;
    assign _434 = host_lane0_poly;
    assign _8418 = g_crc_0[31:31];
    assign _8419 = _8169 ^ _8418;
    assign _8421 = _8419 ? _434 : _4754;
    assign _8415 = g_crc_0[30:0];
    assign _8417 = { _8415,
                     _2012 };
    assign _8422 = _8417 ^ _8421;
    assign _8412 = g_crc_0[30:0];
    assign _8414 = { _8412,
                     _2012 };
    assign _8423 = g_data_left_0 ? _8422 : _8414;
    assign _8424 = _2749 ? g_crc_0 : _8423;
    assign _8425 = _2834 ? _8424 : g_crc_0;
    assign _8426 = _2826 ? _8425 : g_crc_0;
    assign _8453 = _2741 ? _8452 : _8426;
    assign _8454 = _2792 ? _432 : _8453;
    assign _8456 = _4217 ? _4754 : _8454;
    assign _435 = _8456;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_crc_0 <= _4754;
        else
            g_crc_0 <= _435;
    end
    assign _7441 = g_crc_0[31:31];
    assign _7442 = _7441 ^ _430;
    assign _8168 = g_data_left_0 ? _8167 : _7442;
    assign _8169 = _2749 ? _4263 : _8168;
    always @* begin
        case (_596)
        0:
            _8469 = _8169;
        1:
            _8469 = _8467;
        2:
            _8469 = _8468;
        default:
            _8469 = _8169;
        endcase
    end
    assign _8470 = _2834 ? _8469 : _4069;
    assign _8471 = _2826 ? _8470 : f_lane0_out;
    assign _2737 = f_strobes[7:7];
    assign _2736 = f_strobes[6:6];
    assign _2735 = f_strobes[5:5];
    assign _2734 = f_strobes[4:4];
    assign _2733 = f_strobes[3:3];
    assign _2732 = f_strobes[2:2];
    assign _2731 = f_strobes[1:1];
    assign _2730 = f_strobes[0:0];
    assign _437 = host_lane0_samp_dly;
    always @* begin
        case (_437)
        0:
            f_samp0 = _2730;
        1:
            f_samp0 = _2731;
        2:
            f_samp0 = _2732;
        3:
            f_samp0 = _2733;
        4:
            f_samp0 = _2734;
        5:
            f_samp0 = _2735;
        6:
            f_samp0 = _2736;
        default:
            f_samp0 = _2737;
        endcase
    end
    assign _2724 = ~ _2718;
    assign _2725 = _2721 & _2724;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2721 <= _2012;
        else
            _2721 <= _2718;
    end
    assign _2722 = ~ _2721;
    assign _2714 = _2543[7:7];
    assign _2713 = _2543[6:6];
    assign _2712 = _2543[5:5];
    assign _2711 = _2543[4:4];
    assign _2710 = _2543[3:3];
    assign _2709 = _2543[2:2];
    assign _2708 = _2543[1:1];
    assign _2707 = _2543[0:0];
    assign _439 = host_lane0_clk_pin;
    always @* begin
        case (_439)
        0:
            _2715 = _2707;
        1:
            _2715 = _2708;
        2:
            _2715 = _2709;
        3:
            _2715 = _2710;
        4:
            _2715 = _2711;
        5:
            _2715 = _2712;
        6:
            _2715 = _2713;
        default:
            _2715 = _2714;
        endcase
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2718 <= _2012;
        else
            _2718 <= _2715;
    end
    assign _2723 = _2718 & _2722;
    assign _441 = host_lane0_clk_edge;
    assign _2726 = _441 ? _2725 : _2723;
    assign _2739 = _2534 ? f_samp0 : _2726;
    assign _2821 = g_ph_0 == _2171;
    assign _2818 = ~ _2682;
    assign _2817 = ~ _2676;
    assign _2819 = _2817 & _2818;
    assign _2822 = _2819 & _2821;
    assign _2823 = _2574 ? vdd : _2822;
    assign _2816 = ~ _2570;
    assign _2824 = _2816 & _2823;
    assign _2825 = _2535 ? _2739 : _2824;
    assign _8463 = ~ _2825;
    assign _8460 = _596 == _2249;
    assign _8457 = ~ _611;
    assign _8458 = _2347 & _8457;
    assign _8461 = _8458 & _8460;
    assign _8462 = _8461 & _2740;
    assign _8464 = _8462 & _8463;
    assign _8472 = _8464 ? _8142 : _8471;
    assign _8474 = _4232 ? _4069 : _8472;
    assign _8476 = _2805 ? _4069 : _8474;
    assign _8478 = _2792 ? _4069 : _8476;
    assign _8480 = _4217 ? _4069 : _8478;
    assign _442 = _8480;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _442;
    end
    assign _4230 = _2555 == f_lane0_out;
    assign _4231 = ~ _4230;
    assign _4224 = _596 == _2249;
    assign _4225 = ~ _4224;
    assign _4221 = ~ _604;
    assign _444 = host_lane0_readback;
    assign _4218 = ~ _611;
    assign _4219 = _2347 & _4218;
    assign _4220 = _4219 & _444;
    assign _4222 = _4220 & _4221;
    assign _4226 = _4222 & _4225;
    assign _4227 = _4226 & _2740;
    assign _4232 = _4227 & _4231;
    assign _6655 = _4232 | _2805;
    assign _6656 = _6655 | _2792;
    assign _6657 = _6656 | _4217;
    assign _8483 = _6657 ? _2012 : _8481;
    assign _445 = _8483;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_ck_slot_0 <= _2012;
        else
            g_ck_slot_0 <= _445;
    end
    assign _6660 = ~ _604;
    assign _447 = host_lane0_ck_en;
    assign _6658 = ~ _611;
    assign _6659 = _6658 & _447;
    assign _6661 = _6659 & _6660;
    assign _6663 = _6661 & _2347;
    assign _6667 = _6663 & g_ck_slot_0;
    assign _6668 = _6667 & _2740;
    assign f_strobe0 = _6668 & _6669;
    assign _8484 = f_strobe0 | f_strobe1;
    assign _448 = _8484;
    assign _8538 = f_strobes[6:0];
    assign _8539 = { _8538,
                     _448 };
    assign _8532 = f_lane_cmd == _4047;
    assign _8527 = _637[3:3];
    assign _8528 = _8527 ^ f_slot;
    assign _8529 = _690 & _8528;
    assign _8530 = ~ _8529;
    assign _8533 = _8530 & _8532;
    assign _8534 = _8533 & _541;
    assign _8535 = _8534 & _533;
    assign _8523 = f_lane_cmd == _4058;
    assign _8518 = _637[2:2];
    assign _8519 = _8518 ^ f_slot;
    assign _8520 = _690 & _8519;
    assign _8521 = ~ _8520;
    assign _8524 = _8521 & _8523;
    assign _8525 = _8524 & _611;
    assign _8526 = _8525 & _602;
    assign _8536 = _8526 | _8535;
    assign _8509 = _637[3:3];
    assign _8510 = _8509 ^ f_slot;
    assign _8511 = _690 & _8510;
    assign _8512 = ~ _8511;
    assign _8513 = ~ _8512;
    assign _8514 = _607 | _8513;
    assign _8515 = _4209 & _8514;
    assign _8506 = f_lane_cmd == _4049;
    assign _8501 = _637[3:3];
    assign _8502 = _8501 ^ f_slot;
    assign _8503 = _690 & _8502;
    assign _8504 = ~ _8503;
    assign _8507 = _8504 & _8506;
    assign _8508 = _8507 | _4204;
    assign _8516 = _8508 | _8515;
    assign _8493 = _637[2:2];
    assign _8494 = _8493 ^ f_slot;
    assign _8495 = _690 & _8494;
    assign _8496 = ~ _8495;
    assign _8497 = ~ _8496;
    assign _8498 = _607 | _8497;
    assign _8499 = _4209 & _8498;
    assign _8490 = f_lane_cmd == _4049;
    assign _8485 = _637[2:2];
    assign _8486 = _8485 ^ f_slot;
    assign _8487 = _690 & _8486;
    assign _8488 = ~ _8487;
    assign _8491 = _8488 & _8490;
    assign _8492 = _8491 | _4204;
    assign _8500 = _8492 | _8499;
    assign _8517 = _8500 | _8516;
    assign _8537 = _8517 | _8536;
    assign _449 = _8537;
    assign _8541 = _449 ? _2257 : _8539;
    assign _450 = _8541;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_strobes <= _2257;
        else
            f_strobes <= _450;
    end
    assign _3058 = f_strobes[0:0];
    assign _452 = host_lane1_samp_dly;
    always @* begin
        case (_452)
        0:
            f_samp1 = _3058;
        1:
            f_samp1 = _3059;
        2:
            f_samp1 = _3060;
        3:
            f_samp1 = _3061;
        4:
            f_samp1 = _3062;
        5:
            f_samp1 = _3063;
        6:
            f_samp1 = _3064;
        default:
            f_samp1 = _3065;
        endcase
    end
    assign _3055 = ~ _3049;
    assign _3056 = _3052 & _3055;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _3052 <= _2012;
        else
            _3052 <= _3049;
    end
    assign _3053 = ~ _3052;
    assign _3045 = _2877[7:7];
    assign _3044 = _2877[6:6];
    assign _3043 = _2877[5:5];
    assign _3042 = _2877[4:4];
    assign _3041 = _2877[3:3];
    assign _3040 = _2877[2:2];
    assign _3039 = _2877[1:1];
    assign _3038 = _2877[0:0];
    assign _454 = host_lane1_clk_pin;
    always @* begin
        case (_454)
        0:
            _3046 = _3038;
        1:
            _3046 = _3039;
        2:
            _3046 = _3040;
        3:
            _3046 = _3041;
        4:
            _3046 = _3042;
        5:
            _3046 = _3043;
        6:
            _3046 = _3044;
        default:
            _3046 = _3045;
        endcase
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _3049 <= _2012;
        else
            _3049 <= _3046;
    end
    assign _3054 = _3049 & _3053;
    assign _456 = host_lane1_clk_edge;
    assign _3057 = _456 ? _3056 : _3054;
    assign _3067 = _2868 ? f_samp1 : _3057;
    assign _3149 = g_ph == _2171;
    assign _3146 = ~ _3013;
    assign _3145 = ~ _3007;
    assign _3147 = _3145 & _3146;
    assign _3150 = _3147 & _3149;
    assign _3151 = _2908 ? vdd : _3150;
    assign _3144 = ~ _2904;
    assign _3152 = _3144 & _3151;
    assign _3153 = _2869 ? _3067 : _3152;
    assign _3142 = ~ _541;
    assign _8824 = ~ _2423;
    assign _2421 = f_pkt_addr1 < _2374;
    assign _2422 = ~ _2421;
    assign _2416 = { gnd,
                     _2413 };
    assign _458 = host_pkt1_start;
    assign _2415 = { gnd,
                     _458 };
    assign f_pkt_addr1 = _2415 + _2416;
    assign _2418 = f_pkt_addr1[12:12];
    assign _2419 = ~ _2418;
    assign _460 = host_pkt1_len;
    assign _8559 = 12'b000000000001;
    assign _8560 = _2413 + _8559;
    assign _8557 = _2413 + _8559;
    assign _8555 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8558 = _8555 ? _8557 : _2413;
    assign _2425 = _525 & _541;
    assign _2429 = _2425 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2429;
    assign _8543 = f_pkt_wr1 ? _2012 : f_pkt_wv1;
    assign _8545 = f_pkt_acc1 ? _4069 : _8543;
    assign _8547 = f_spec_we ? _2012 : _8545;
    assign _461 = _8547;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_pkt_wv1 <= _2012;
        else
            f_pkt_wv1 <= _461;
    end
    assign _3183 = ~ f_pkt_wv1;
    assign _3185 = _3183 | f_pkt_wr1;
    assign _3181 = _525 & _541;
    assign f_pkt_push1 = _3180 & _3181;
    assign _3186 = f_pkt_push1 & _3185;
    assign f_pkt_acc1 = _3186 & _2423;
    assign _8561 = f_pkt_acc1 ? _8560 : _8558;
    assign _8563 = _8554 ? _2264 : _8561;
    assign _462 = _8563;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2413 <= _2264;
        else
            _2413 <= _462;
    end
    assign _2414 = _2413 < _460;
    assign _2420 = _2414 & _2419;
    assign _2423 = _2420 & _2422;
    assign _2409 = ~ _2408;
    assign _2404 = ~ _2403;
    assign _2399 = _2396 | _2398;
    assign _8589 = _8554 ? _4069 : _2393;
    assign _8591 = _8587 ? _2012 : _8589;
    assign _463 = _8591;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2393 <= _2012;
        else
            _2393 <= _463;
    end
    assign _2389 = ~ _541;
    assign _2390 = _525 & _2389;
    assign _2394 = _2390 & _2393;
    assign _2400 = _2394 & _2399;
    assign _2405 = _2400 & _2404;
    assign _2410 = _2405 & _2409;
    assign f_pkt_tx_req1 = _2410 & _2423;
    assign _2430 = f_pkt_tx_req1 | _2429;
    assign _8611 = f_pkt_wr0 ? _2012 : f_pkt_wv0;
    assign _2370 = 8'b10000000;
    assign _8596 = _2370 < _465;
    assign _465 = host_spec_locs;
    assign _8594 = _465 == _2257;
    assign _8597 = _8594 | _8596;
    assign _8599 = _8597 ? _2370 : _465;
    assign _8592 = _479 & _711;
    assign _8600 = _8592 ? _8599 : _2372;
    assign _466 = _8600;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2372 <= _2370;
        else
            _2372 <= _466;
    end
    assign _2374 = { _2372,
                     _5160 };
    assign _2375 = f_pkt_addr0 < _2374;
    assign _2376 = ~ _2375;
    assign _2365 = { gnd,
                     _2362 };
    assign _468 = host_pkt0_start;
    assign _2364 = { gnd,
                     _468 };
    assign f_pkt_addr0 = _2364 + _2365;
    assign _2367 = f_pkt_addr0[12:12];
    assign _2368 = ~ _2367;
    assign _470 = host_pkt0_len;
    assign _8606 = _2362 + _8559;
    assign _8603 = _2362 + _8559;
    assign _8601 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8604 = _8601 ? _8603 : _2362;
    assign _8607 = f_pkt_acc0 ? _8606 : _8604;
    assign _8609 = _8208 ? _2264 : _8607;
    assign _471 = _8609;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2362 <= _2264;
        else
            _2362 <= _471;
    end
    assign _2363 = _2362 < _470;
    assign _2369 = _2363 & _2368;
    assign _2377 = _2369 & _2376;
    assign _2384 = f_pkt_tx_req0 | _2383;
    assign f_pkt_g0 = _2337 & _2384;
    assign f_pkt_wr0 = f_pkt_g0 & _2383;
    assign _2855 = ~ f_pkt_wv0;
    assign _2857 = _2855 | f_pkt_wr0;
    assign _2853 = _613 & _611;
    assign f_pkt_push0 = _2852 & _2853;
    assign _2858 = f_pkt_push0 & _2857;
    assign f_pkt_acc0 = _2858 & _2377;
    assign _8613 = f_pkt_acc0 ? _4069 : _8611;
    assign _473 = host_main_b_we;
    assign _475 = host_base_b_we;
    assign _477 = host_main_locs_we;
    assign _8239 = _477 | _475;
    assign _8240 = _8239 | _473;
    assign _8241 = _8240 & _711;
    assign _479 = host_spec_locs_we;
    assign _8238 = _479 & _711;
    assign f_spec_we = _8238 | _8241;
    assign _8615 = f_spec_we ? _2012 : _8613;
    assign _480 = _8615;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_pkt_wv0 <= _2012;
        else
            f_pkt_wv0 <= _480;
    end
    assign _2379 = _613 & _611;
    assign _2383 = _2379 & f_pkt_wv0;
    assign _2386 = f_pkt_tx_req0 | _2383;
    assign _2387 = ~ _2386;
    assign _2388 = _2337 & _2387;
    assign f_pkt_g1 = _2388 & _2430;
    assign _8616 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8618 = _8554 ? _2012 : _8616;
    assign _8620 = _8587 ? _2012 : _8618;
    assign _481 = _8620;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2408 <= _2012;
        else
            _2408 <= _481;
    end
    assign _8817 = _2408 ? _4069 : _2403;
    assign _482 = _2403;
    assign _3993 = ~ _482;
    assign _3987 = _637[3:3];
    assign _3986 = _637[0:0];
    assign _3988 = _3986 ^ _3987;
    assign _3989 = _690 & _3988;
    assign _3990 = ~ _3989;
    assign _3991 = ~ _3990;
    assign _3992 = f_tx_empty | _3991;
    assign _3984 = ~ _541;
    assign _3985 = _525 & _3984;
    assign _3994 = _3985 ? _3993 : _3992;
    assign _4960 = ~ _3994;
    assign _8628 = g_bitpos + _4058;
    assign _8629 = _3107 ? _8628 : _8626;
    assign _8630 = _3098 ? _8629 : _8626;
    assign _8631 = _3078 ? _8630 : _8626;
    assign _8632 = _4338 ? _8626 : _8631;
    assign _8622 = g_bitpos + _4058;
    assign _8623 = g_data_left ? _8622 : g_bitpos;
    assign _8624 = _3077 ? g_bitpos : _8623;
    assign _8625 = _3162 ? _8624 : g_bitpos;
    assign _8626 = _3154 ? _8625 : g_bitpos;
    assign _8633 = _3069 ? _8632 : _8626;
    assign _8635 = _3120 ? _4060 : _8633;
    assign _483 = _8635;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_bitpos <= _4060;
        else
            g_bitpos <= _483;
    end
    assign _3981 = g_bitpos == _4060;
    assign _8651 = _8650 ? _8648 : g_lim;
    assign _8652 = g_len_cap ? _8651 : g_lim;
    assign _484 = _8652;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_lim <= _2257;
        else
            g_lim <= _484;
    end
    assign _3095 = { _2257,
                     g_lim };
    assign _486 = host_lane1_frame_bits;
    assign _8643 = g_sr[3:0];
    assign _488 = host_lane1_len_max;
    assign _8644 = _488 < _8643;
    assign _8645 = _8644 ? _488 : _8643;
    assign _8647 = { _2012,
                     _8645,
                     _4060 };
    assign _490 = host_lane1_skip;
    assign _8641 = { _4114,
                     _490 };
    assign _8648 = _8641 + _8647;
    assign _8649 = { _2257,
                     _8648 };
    assign _8650 = _8649 < _486;
    assign _8673 = _8650 ? _4069 : g_len_known;
    assign _492 = host_lane1_len_pos;
    assign _8659 = g_cnt[5:0];
    assign _8660 = _8659 == _492;
    assign _8655 = g_cnt[15:6];
    assign _8657 = _8655 == _3100;
    assign _8653 = ~ _518;
    assign _494 = host_lane1_len_en;
    assign _8654 = _494 & _8653;
    assign _8658 = _8654 & _8657;
    assign _8661 = _8658 & _8660;
    assign _8663 = _8661 ? _4069 : g_len_cap;
    assign _8664 = _3098 ? _8663 : g_len_cap;
    assign _8665 = _3078 ? _8664 : g_len_cap;
    assign _8666 = _4338 ? g_len_cap : _8665;
    assign _8667 = _3069 ? _8666 : g_len_cap;
    assign _8669 = g_len_cap ? _2012 : _8667;
    assign _8671 = _3120 ? _2012 : _8669;
    assign _495 = _8671;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_len_cap <= _2012;
        else
            g_len_cap <= _495;
    end
    assign _8674 = g_len_cap ? _8673 : g_len_known;
    assign _8676 = _3120 ? _2012 : _8674;
    assign _496 = _8676;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_len_known <= _2012;
        else
            g_len_known <= _496;
    end
    assign _3096 = g_len_known ? _3095 : _486;
    assign _8806 = g_cnt + _9546;
    assign _8807 = _3098 ? _8806 : _8804;
    assign _8808 = _3078 ? _8807 : _8804;
    assign _8809 = _4338 ? _8804 : _8808;
    assign _8800 = g_cnt + _9546;
    assign _8801 = g_data_left ? _8800 : g_cnt;
    assign _8802 = _3077 ? g_cnt : _8801;
    assign _498 = host_lane1_crc_width;
    assign _8791 = g_left - _7378;
    assign _7353 = ~ g_data_left;
    assign _500 = host_lane1_align;
    assign _8775 = _541 & _500;
    assign _502 = host_lane1_sync_mask;
    assign _504 = host_lane1_sync;
    assign _8678 = _535 == _2248;
    assign _8679 = _8678 ? _2889 : g_prev;
    assign _8680 = _3069 ? _8679 : g_prev;
    assign _8682 = _3120 ? _4069 : _8680;
    assign _505 = _8682;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_prev <= vdd;
        else
            g_prev <= _505;
    end
    assign _4328 = _2889 == g_prev;
    assign _8684 = _8683 ? _2889 : _4324;
    assign _8685 = _3069 ? _4324 : _8684;
    assign _506 = _8685;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4324 <= _2012;
        else
            _4324 <= _506;
    end
    assign _4320 = ~ _2987;
    assign _2986 = ~ g_slip;
    assign _2981 = _2978[17:0];
    assign _2977 = 19'b0000000000000000000;
    assign _2975 = _2915 + _2917;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2978 <= _2977;
        else
            _2978 <= _2975;
    end
    assign _2979 = _2978[18:18];
    assign _2980 = ~ _2979;
    assign _2982 = { _2980,
                     _2981 };
    assign _2973 = _2965[17:0];
    assign _2971 = _2965[18:18];
    assign _2972 = ~ _2971;
    assign _2974 = { _2972,
                     _2973 };
    assign _2983 = _2974 < _2982;
    assign _2968 = _2965[17:0];
    assign _2963 = ~ _2943;
    assign _2962 = ~ _2961;
    assign _2964 = _2962 & _2963;
    assign _2958 = { gnd,
                     g_ph };
    assign _2951 = g_ph == _2171;
    assign _2952 = { _2951,
                     _2951 };
    assign _2953 = { _2952,
                     _2952 };
    assign _2954 = { _2953,
                     _2953 };
    assign _2955 = { _2954,
                     _2954 };
    assign _2956 = { _2955,
                     _2951 };
    assign _2949 = { gnd,
                     _2948 };
    assign _2957 = _2949 | _2956;
    assign _2942 = ~ _2941;
    assign _8754 = ~ g_hoff;
    assign _8751 = _2396 & _2896;
    assign _8752 = _8751 & _2898;
    assign _8753 = _8752 ? _2941 : g_hoff;
    assign _3009 = _2993 < g_ph;
    assign _3010 = ~ _3009;
    assign _2948 = g_ph - _9546;
    assign _8736 = g_ph + _9546;
    assign _8737 = _3013 ? _8736 : g_ph;
    assign _8738 = _3007 ? _2948 : _8737;
    assign _8740 = _2908 ? _2171 : _8738;
    assign _8741 = _2904 ? _2993 : _8740;
    assign _8743 = _8741 + _9546;
    assign _8719 = _8715 == _2116;
    assign _8711 = { gnd,
                     _514 };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8714 <= _2116;
        else
            _8714 <= _8711;
    end
    assign _8706 = 17'b00000000000000001;
    assign _8705 = { gnd,
                     _514 };
    assign _8707 = _8705 - _8706;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8710 <= _2116;
        else
            _8710 <= _8707;
    end
    assign _508 = host_lane1_div_frac;
    assign _8723 = { gnd,
                     _508 };
    assign _8725 = _8724[7:0];
    assign _8726 = _8721 ? _8725 : _8694;
    assign _8727 = _8691 ? _8726 : _8694;
    assign _8729 = _3120 ? _2257 : _8727;
    assign _509 = _8729;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8694 <= _2257;
        else
            _8694 <= _509;
    end
    assign _8722 = { gnd,
                     _8694 };
    assign _8724 = _8722 + _8723;
    assign _8730 = _8724[8:8];
    assign _8731 = _8721 ? _8730 : g_extra;
    assign _8732 = _8691 ? _8731 : g_extra;
    assign _8734 = _3120 ? _2012 : _8732;
    assign _510 = _8734;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_extra <= _2012;
        else
            g_extra <= _510;
    end
    assign _8715 = g_extra ? _8714 : _8710;
    assign _8701 = { gnd,
                     g_ph };
    assign _8716 = _8701 == _8715;
    assign _3012 = _2987 & _3011;
    assign _3013 = _3012 & g_hoff;
    assign _8699 = ~ _3013;
    assign _3006 = ~ g_hoff;
    assign _3005 = _2987 & _3004;
    assign _3007 = _3005 & _3006;
    assign _8698 = ~ _3007;
    assign _8700 = _8698 & _8699;
    assign _8717 = _8700 & _8716;
    assign _2906 = ~ _2898;
    assign _2907 = _2396 | _2906;
    assign _2908 = _2896 & _2907;
    assign _8720 = _2908 ? _8719 : _8717;
    assign _8696 = ~ _2904;
    assign _8695 = ~ _2869;
    assign _8697 = _8695 & _8696;
    assign _8721 = _8697 & _8720;
    assign _8745 = _8721 ? _2171 : _8743;
    assign _8690 = ~ _2869;
    assign _8687 = _2396 & _2896;
    assign _8686 = _2398 | _1311;
    assign _8688 = _8686 | _8687;
    assign _8689 = _8688 | _3140;
    assign _8691 = _8689 & _8690;
    assign _8746 = _8691 ? _8745 : g_ph;
    assign _8748 = _3120 ? _2171 : _8746;
    assign _511 = _8748;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_ph <= _2171;
        else
            g_ph <= _511;
    end
    assign _3008 = g_ph < _2993;
    assign _2936 = _2597[7:7];
    assign _2935 = _2597[6:6];
    assign _2934 = _2597[5:5];
    assign _2933 = _2597[4:4];
    assign _2932 = _2597[3:3];
    assign _2931 = _2597[2:2];
    assign _2930 = _2597[1:1];
    assign _2929 = _2597[0:0];
    always @* begin
        case (_531)
        0:
            _2937 = _2929;
        1:
            _2937 = _2930;
        2:
            _2937 = _2931;
        3:
            _2937 = _2932;
        4:
            _2937 = _2933;
        5:
            _2937 = _2934;
        6:
            _2937 = _2935;
        default:
            _2937 = _2936;
        endcase
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2940 <= _2012;
        else
            _2940 <= _2937;
    end
    assign _2941 = _2940 == _2889;
    assign _2960 = ~ g_hoff;
    assign _2961 = _2960 & _2941;
    assign _3011 = _2961 ? _3010 : _3008;
    assign _3002 = _2965[17:0];
    assign _3000 = _2965[18:18];
    assign _3001 = ~ _3000;
    assign _3003 = { _3001,
                     _3002 };
    assign _2998 = _2995[17:0];
    assign _2989 = _514[15:1];
    assign _2990 = { _2012,
                     _2989 };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2993 <= _2171;
        else
            _2993 <= _2990;
    end
    assign _2995 = { gnd,
                     _2993,
                     _2248 };
    assign _2996 = _2995[18:18];
    assign _2997 = ~ _2996;
    assign _2999 = { _2997,
                     _2998 };
    assign _3004 = _2999 < _3003;
    assign _8749 = _3004 | _3011;
    assign _8750 = _2987 & _8749;
    assign _8755 = _8750 ? _8754 : _8753;
    assign _8756 = _2904 ? _2941 : _8755;
    assign _8758 = _3120 ? _2012 : _8756;
    assign _512 = _8758;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_hoff <= _2012;
        else
            g_hoff <= _512;
    end
    assign _2943 = g_hoff & _2942;
    assign _2959 = _2943 ? _2958 : _2957;
    assign _2965 = { _2959,
                     _2964,
                     vdd };
    assign _2966 = _2965[18:18];
    assign _2967 = ~ _2966;
    assign _2969 = { _2967,
                     _2968 };
    assign _2924 = _2921[17:0];
    assign _2917 = { _4060,
                     _514 };
    assign _514 = host_lane1_div_int;
    assign _2913 = _514[15:1];
    assign _2915 = { _4114,
                     _2913,
                     _4114 };
    assign _2918 = _2915 - _2917;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2921 <= _2977;
        else
            _2921 <= _2918;
    end
    assign _2922 = _2921[18:18];
    assign _2923 = ~ _2922;
    assign _2925 = { _2923,
                     _2924 };
    assign _2970 = _2925 < _2969;
    assign _2984 = _2970 & _2983;
    assign _1311 = g_mode == _3833;
    assign _2910 = _2398 | _1311;
    assign _2909 = _2896 & _2898;
    assign _2911 = _2909 & _2910;
    assign _2985 = _2911 & _2984;
    assign _2987 = _2985 & _2986;
    assign _8683 = _2987 | _2904;
    assign _8760 = _8683 ? _4069 : _4318;
    assign _8762 = _3069 ? _2012 : _8760;
    assign _8764 = _3120 ? _2012 : _8762;
    assign _515 = _8764;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4318 <= _2012;
        else
            _4318 <= _515;
    end
    assign _4314 = ~ _2869;
    assign _4315 = _2898 & _4314;
    assign _4319 = _4315 & _4318;
    assign _4321 = _4319 & _4320;
    assign _4325 = _4321 ? _4324 : _2889;
    assign _4313 = _535 == _2248;
    assign _4329 = _4313 ? _4328 : _4325;
    assign _8765 = _3078 ? _7322 : g_sr;
    assign _8766 = _4338 ? g_sr : _8765;
    assign _8767 = _3069 ? _8766 : g_sr;
    assign _8769 = _3120 ? _2171 : _8767;
    assign _516 = _8769;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_sr <= _2171;
        else
            g_sr <= _516;
    end
    assign _7321 = g_sr[14:0];
    assign _7322 = { _7321,
                     _4329 };
    assign _7323 = _7322 ^ _504;
    assign _7324 = _7323 & _502;
    assign _7326 = _7324 == _2171;
    assign _518 = host_lane1_crc_resid;
    assign _7316 = ~ _518;
    assign _7317 = _7316 | g_hunt;
    assign _7327 = _7317 & _7326;
    assign _8771 = _7327 ? _2012 : g_hunt;
    assign _8772 = _3078 ? _8771 : g_hunt;
    assign _8773 = _4338 ? g_hunt : _8772;
    assign _8774 = _3069 ? _8773 : g_hunt;
    assign _8776 = _3120 ? _8775 : _8774;
    assign _519 = _8776;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_hunt <= _2012;
        else
            g_hunt <= _519;
    end
    assign _7351 = ~ g_hunt;
    assign _7350 = _3069 & _3078;
    assign _7352 = _7350 & _7351;
    assign _7354 = _7352 & _7353;
    assign _7355 = _7354 & _3161;
    assign _8792 = _7355 ? _8791 : _8789;
    assign _3078 = ~ _3077;
    assign _8793 = _3078 ? _8792 : _8789;
    assign _8794 = _4338 ? _8789 : _8793;
    assign _8785 = g_left - _7378;
    assign _8786 = g_data_left ? g_left : _8785;
    assign _8787 = _3077 ? g_left : _8786;
    assign _8788 = _3162 ? _8787 : g_left;
    assign _8789 = _3154 ? _8788 : g_left;
    assign _8795 = _3069 ? _8794 : _8789;
    assign _8796 = _8783 ? _498 : _8795;
    assign _8798 = _3120 ? _767 : _8796;
    assign _520 = _8798;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_left <= _767;
        else
            g_left <= _520;
    end
    assign _3160 = g_left == _767;
    assign _3161 = ~ _3160;
    assign _3155 = _3077 | g_data_left;
    assign _3162 = _3155 | _3161;
    assign _8803 = _3162 ? _8802 : g_cnt;
    assign _8804 = _3154 ? _8803 : g_cnt;
    assign _8810 = _3069 ? _8809 : _8804;
    assign _8812 = _3120 ? _2171 : _8810;
    assign _521 = _8812;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_cnt <= _2171;
        else
            g_cnt <= _521;
    end
    assign g_data_left = g_cnt < _3096;
    assign _3978 = ~ _3077;
    assign _3979 = _3978 & g_data_left;
    assign _3982 = _3979 & _3981;
    assign _4959 = _3154 & _3982;
    assign _4961 = _4959 & _4960;
    assign _8813 = ~ _541;
    assign _8814 = _525 & _8813;
    assign _8815 = _8814 & _4961;
    assign _8819 = _8815 ? _2012 : _8817;
    assign _8553 = f_lane_cmd == _4047;
    assign _8548 = _637[3:3];
    assign _8549 = _8548 ^ f_slot;
    assign _8550 = _690 & _8549;
    assign _8551 = ~ _8550;
    assign _8554 = _8551 & _8553;
    assign _8821 = _8554 ? _2012 : _8819;
    assign _8579 = _637[3:3];
    assign _8580 = _8579 ^ f_slot;
    assign _8581 = _690 & _8580;
    assign _8582 = ~ _8581;
    assign _8583 = ~ _8582;
    assign _8584 = _607 | _8583;
    assign _8585 = _4209 & _8584;
    assign _8576 = f_lane_cmd == _4049;
    assign _8571 = _637[3:3];
    assign _8572 = _8571 ^ f_slot;
    assign _8573 = _690 & _8572;
    assign _8574 = ~ _8573;
    assign _8577 = _8574 & _8576;
    assign _8578 = _8577 | _4204;
    assign _8586 = _8578 | _8585;
    assign _8569 = f_lane_cmd == _3801;
    assign _8564 = _637[3:3];
    assign _8565 = _8564 ^ f_slot;
    assign _8566 = _690 & _8565;
    assign _8567 = ~ _8566;
    assign _8570 = _8567 & _8569;
    assign _8587 = _8570 | _8586;
    assign _8823 = _8587 ? _2012 : _8821;
    assign _522 = _8823;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2403 <= _2012;
        else
            _2403 <= _522;
    end
    assign _8825 = _2403 | _8824;
    assign _523 = _8825;
    assign _3137 = ~ _541;
    assign _525 = host_pkt1_en;
    assign _3138 = _525 & _3137;
    assign _2396 = g_mode == _2248;
    assign _3139 = _2396 & _3138;
    assign _3140 = _3139 & _523;
    assign _3141 = _2398 | _3140;
    assign _3143 = _3141 & _3142;
    assign _3154 = _3143 & _3153;
    assign _8843 = _3154 ? _8842 : g_run;
    assign _8861 = _3069 ? _8860 : _8843;
    assign _8863 = _3120 ? _4060 : _8861;
    assign _526 = _8863;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_run <= _4060;
        else
            g_run <= _526;
    end
    assign _3076 = g_run == _356;
    assign _528 = host_lane1_stuff;
    assign _3071 = _528 == _4114;
    assign _3072 = ~ _3071;
    assign _3077 = _3072 & _3076;
    assign _4338 = _3077 & _4337;
    assign _8876 = _4338 ? _8865 : _8875;
    assign _8865 = _2904 ? _2012 : g_slip;
    assign _8877 = _3069 ? _8876 : _8865;
    assign _8879 = _3120 ? _2012 : _8877;
    assign _529 = _8879;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_slip <= _2012;
        else
            g_slip <= _529;
    end
    assign _2898 = _535 == _2249;
    assign _2895 = ~ _2869;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2892 <= _2012;
        else
            _2892 <= _2889;
    end
    assign _2885 = _2877[7:7];
    assign _2884 = _2877[6:6];
    assign _2883 = _2877[5:5];
    assign _2882 = _2877[4:4];
    assign _2881 = _2877[3:3];
    assign _2880 = _2877[2:2];
    assign _2879 = _2877[1:1];
    assign _2875 = { f_wires,
                     _782 };
    assign _2876 = _2875 & _2872;
    assign _2870 = _637[3:3];
    assign _2871 = _690 & _2870;
    assign _2872 = _2871 ? _660 : _662;
    assign _2873 = ~ _2872;
    assign _2874 = _721 & _2873;
    assign _2877 = _2874 | _2876;
    assign _2878 = _2877[0:0];
    assign _531 = host_lane1_data_pin;
    always @* begin
        case (_531)
        0:
            _2886 = _2878;
        1:
            _2886 = _2879;
        2:
            _2886 = _2880;
        3:
            _2886 = _2881;
        4:
            _2886 = _2882;
        5:
            _2886 = _2883;
        6:
            _2886 = _2884;
        default:
            _2886 = _2885;
        endcase
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2889 <= _2012;
        else
            _2889 <= _2886;
    end
    assign _2893 = _2889 ^ _2892;
    assign _2894 = _541 & _2893;
    assign _2896 = _2894 & _2895;
    assign _2899 = _2896 & _2898;
    assign _2900 = _2899 & _2398;
    assign _2904 = _2900 & g_slip;
    assign _2905 = ~ _2904;
    assign _3037 = _2905 & _3036;
    assign _533 = host_lane1_samp_lane;
    assign _2868 = _541 & _533;
    assign _2869 = _537 | _2868;
    assign _3068 = _2869 ? _3067 : _3037;
    assign _535 = host_lane1_code;
    assign _4296 = _535 == _2249;
    assign _4297 = ~ _4296;
    assign _537 = host_lane1_clk_pin_en;
    assign _4293 = ~ _537;
    assign _539 = host_lane1_readback;
    assign _541 = host_lane1_dir;
    assign _4290 = ~ _541;
    assign _4291 = _2398 & _4290;
    assign _4292 = _4291 & _539;
    assign _4294 = _4292 & _4293;
    assign _4298 = _4294 & _4297;
    assign _4299 = _4298 & _3068;
    assign _4304 = _4299 & _4303;
    assign _8889 = _4304 ? _4114 : _8887;
    assign _8943 = _3069 ? _8942 : _8889;
    assign _3132 = f_lane_cmd == _3801;
    assign _3127 = _637[3:3];
    assign _3128 = _3127 ^ f_slot;
    assign _3129 = _690 & _3128;
    assign _3130 = ~ _3129;
    assign _3133 = _3130 & _3132;
    assign _8945 = _3133 ? _4114 : _8943;
    assign _8782 = f_lane_cmd == _3811;
    assign _8777 = _637[3:3];
    assign _8778 = _8777 ^ f_slot;
    assign _8779 = _690 & _8778;
    assign _8780 = ~ _8779;
    assign _8783 = _8780 & _8782;
    assign _8952 = _8783 ? _8951 : _8945;
    assign _3119 = f_lane_cmd == _4047;
    assign _3114 = _637[3:3];
    assign _3115 = _3114 ^ f_slot;
    assign _3116 = _690 & _3115;
    assign _3117 = ~ _3116;
    assign _3120 = _3117 & _3119;
    assign _8959 = _3120 ? _8958 : _8952;
    assign _4282 = _637[3:3];
    assign _4283 = _4282 ^ f_slot;
    assign _4284 = _690 & _4283;
    assign _4285 = ~ _4284;
    assign _4286 = ~ _4285;
    assign _4287 = _607 | _4286;
    assign _4288 = _4209 & _4287;
    assign _4279 = f_lane_cmd == _4049;
    assign _4274 = _637[3:3];
    assign _4275 = _4274 ^ f_slot;
    assign _4276 = _690 & _4275;
    assign _4277 = ~ _4276;
    assign _4280 = _4277 & _4279;
    assign _4281 = _4280 | _4204;
    assign _4289 = _4281 | _4288;
    assign _8961 = _4289 ? _4114 : _8959;
    assign _542 = _8961;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_mode <= _4114;
        else
            g_mode <= _542;
    end
    assign _2398 = g_mode == _2249;
    assign _2867 = _2398 & _541;
    assign _3069 = _2867 & _3068;
    assign _3079 = _3069 & _3078;
    assign _3084 = _3079 & _3083;
    assign _3098 = _3084 & g_data_left;
    assign _3107 = _3098 & _3106;
    assign g_rx_push = _3107 & _3112;
    assign _3123 = g_rx_push & _3122;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_push_r <= _2012;
        else
            g_push_r <= _3123;
    end
    assign _3180 = g_push_r | _3179;
    assign _4398 = _3180 & _4397;
    assign _4410 = _4398 & _4409;
    assign _8221 = ~ _4395;
    assign _8222 = _8221 & _4410;
    assign _8963 = _8222 ? _4069 : _4395;
    assign _8966 = _4414 ? _8965 : _8963;
    assign _543 = _8966;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4395 <= _2012;
        else
            _4395 <= _543;
    end
    assign _4413 = _4395 | _4410;
    assign _4412 = ~ _4363;
    assign _4414 = _4412 & _4413;
    assign _4358 = _637[2:2];
    assign _4357 = _637[0:0];
    assign _4359 = _4357 ^ _4358;
    assign _4360 = _690 & _4359;
    assign _4361 = ~ _4360;
    assign _4353 = _637[2:2];
    assign _4352 = _637[1:1];
    assign _4354 = _4352 ^ _4353;
    assign _4355 = _690 & _4354;
    assign _4356 = ~ _4355;
    assign _4362 = _545 ? _4361 : _4356;
    assign _4349 = _613 & _611;
    assign _4350 = ~ _4349;
    assign _2847 = ~ g_rx_push_0;
    assign _2841 = g_bitpos_0 + _4058;
    assign _2836 = ~ _2749;
    assign g_tx_bit_0 = _2826 & _2834;
    assign _2837 = g_tx_bit_0 & _2836;
    assign _2838 = _2837 & g_data_left_0;
    assign _2839 = _2779 | _2838;
    assign _2842 = _2839 ? _2841 : g_bitpos_0;
    assign _2844 = _2842 == _4060;
    assign _2845 = ~ _2844;
    assign _2807 = ~ _565;
    assign _2806 = _2805 & _611;
    assign _2808 = _2806 & _2807;
    assign _2846 = _2808 & _2845;
    assign _2848 = _2846 & _2847;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2851 <= _2012;
        else
            _2851 <= _2848;
    end
    assign _2793 = _2792 & _565;
    assign _2794 = ~ _2793;
    assign _2784 = g_bitpos_0 == _3811;
    assign g_rx_push_0 = _2779 & _2784;
    assign _2795 = g_rx_push_0 & _2794;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_push_r_0 <= _2012;
        else
            g_push_r_0 <= _2795;
    end
    assign _2852 = g_push_r_0 | _2851;
    assign _4351 = _2852 & _4350;
    assign _4363 = _4351 & _4362;
    assign _7617 = _4363 | _4414;
    assign _545 = host_rx_to_tx;
    assign _7618 = _545 & _7617;
    assign _546 = _7618;
    assign _6988 = _546 | _6987;
    assign _6990 = _6988 & _6989;
    assign _8967 = _6990 ^ _8394;
    assign _8973 = _8967 ? _8972 : _547;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _8976 <= _5160;
        else
            _8976 <= _8973;
    end
    assign _547 = _8976;
    assign f_tx_empty = _547 == _5160;
    assign _3944 = f_tx_empty | _3943;
    assign _3936 = ~ _611;
    assign _3937 = _613 & _3936;
    assign _3946 = _3937 ? _3945 : _3944;
    assign _4953 = ~ _3946;
    assign _8984 = g_bitpos_0 + _4058;
    assign _2775 = g_cnt_0[5:0];
    assign _2776 = _2775 < _555;
    assign _2777 = ~ _2776;
    assign _2771 = g_cnt_0[15:6];
    assign _2773 = _2771 == _3100;
    assign _2774 = ~ _2773;
    assign _2778 = _2774 | _2777;
    assign _2779 = _2770 & _2778;
    assign _8985 = _2779 ? _8984 : _8982;
    assign _8986 = _2770 ? _8985 : _8982;
    assign _8987 = _2750 ? _8986 : _8982;
    assign _8988 = _4266 ? _8982 : _8987;
    assign _8978 = g_bitpos_0 + _4058;
    assign _8979 = g_data_left_0 ? _8978 : g_bitpos_0;
    assign _8980 = _2749 ? g_bitpos_0 : _8979;
    assign _8981 = _2834 ? _8980 : g_bitpos_0;
    assign _8982 = _2826 ? _8981 : g_bitpos_0;
    assign _8989 = _2741 ? _8988 : _8982;
    assign _8991 = _2792 ? _4060 : _8989;
    assign _548 = _8991;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_bitpos_0 <= _4060;
        else
            g_bitpos_0 <= _548;
    end
    assign _3933 = g_bitpos_0 == _4060;
    assign _9007 = _9006 ? _9004 : g_lim_0;
    assign _9008 = g_len_cap_0 ? _9007 : g_lim_0;
    assign _549 = _9008;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_lim_0 <= _2257;
        else
            g_lim_0 <= _549;
    end
    assign _2767 = { _2257,
                     g_lim_0 };
    assign _551 = host_lane0_frame_bits;
    assign _8999 = g_sr_0[3:0];
    assign _553 = host_lane0_len_max;
    assign _9000 = _553 < _8999;
    assign _9001 = _9000 ? _553 : _8999;
    assign _9003 = { _2012,
                     _9001,
                     _4060 };
    assign _555 = host_lane0_skip;
    assign _8997 = { _4114,
                     _555 };
    assign _9004 = _8997 + _9003;
    assign _9005 = { _2257,
                     _9004 };
    assign _9006 = _9005 < _551;
    assign _9029 = _9006 ? _4069 : g_len_known_0;
    assign _557 = host_lane0_len_pos;
    assign _9015 = g_cnt_0[5:0];
    assign _9016 = _9015 == _557;
    assign _9011 = g_cnt_0[15:6];
    assign _9013 = _9011 == _3100;
    assign _9009 = ~ _585;
    assign _559 = host_lane0_len_en;
    assign _9010 = _559 & _9009;
    assign _9014 = _9010 & _9013;
    assign _9017 = _9014 & _9016;
    assign _9019 = _9017 ? _4069 : g_len_cap_0;
    assign _9020 = _2770 ? _9019 : g_len_cap_0;
    assign _9021 = _2750 ? _9020 : g_len_cap_0;
    assign _9022 = _4266 ? g_len_cap_0 : _9021;
    assign _9023 = _2741 ? _9022 : g_len_cap_0;
    assign _9025 = g_len_cap_0 ? _2012 : _9023;
    assign _9027 = _2792 ? _2012 : _9025;
    assign _560 = _9027;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_len_cap_0 <= _2012;
        else
            g_len_cap_0 <= _560;
    end
    assign _9030 = g_len_cap_0 ? _9029 : g_len_known_0;
    assign _9032 = _2792 ? _2012 : _9030;
    assign _561 = _9032;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_len_known_0 <= _2012;
        else
            g_len_known_0 <= _561;
    end
    assign _2768 = g_len_known_0 ? _2767 : _551;
    assign _9162 = g_cnt_0 + _9546;
    assign _2755 = ~ g_hunt_0;
    assign _2751 = _2741 & _2750;
    assign _2756 = _2751 & _2755;
    assign _2770 = _2756 & g_data_left_0;
    assign _9163 = _2770 ? _9162 : _9160;
    assign _9164 = _2750 ? _9163 : _9160;
    assign _9165 = _4266 ? _9160 : _9164;
    assign _9156 = g_cnt_0 + _9546;
    assign _9157 = g_data_left_0 ? _9156 : g_cnt_0;
    assign _9158 = _2749 ? g_cnt_0 : _9157;
    assign _563 = host_lane0_crc_width;
    assign _9147 = g_left_0 - _7378;
    assign _7435 = ~ g_data_left_0;
    assign _565 = host_lane0_align;
    assign _9131 = _611 & _565;
    assign _567 = host_lane0_sync_mask;
    assign _569 = host_lane0_sync;
    assign _9034 = _596 == _2248;
    assign _9035 = _9034 ? _2555 : g_prev_0;
    assign _9036 = _2741 ? _9035 : g_prev_0;
    assign _9038 = _2792 ? _4069 : _9036;
    assign _570 = _9038;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _570;
    end
    assign _4256 = _2555 == g_prev_0;
    assign _9040 = _9039 ? _2555 : _4252;
    assign _9041 = _2741 ? _4252 : _9040;
    assign _571 = _9041;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4252 <= _2012;
        else
            _4252 <= _571;
    end
    assign _4248 = ~ _2656;
    assign _2655 = ~ g_slip_0;
    assign _2650 = _2647[17:0];
    assign _2644 = _2581 + _2583;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2647 <= _2977;
        else
            _2647 <= _2644;
    end
    assign _2648 = _2647[18:18];
    assign _2649 = ~ _2648;
    assign _2651 = { _2649,
                     _2650 };
    assign _2642 = _2634[17:0];
    assign _2640 = _2634[18:18];
    assign _2641 = ~ _2640;
    assign _2643 = { _2641,
                     _2642 };
    assign _2652 = _2643 < _2651;
    assign _2637 = _2634[17:0];
    assign _2632 = ~ _2612;
    assign _2631 = ~ _2630;
    assign _2633 = _2631 & _2632;
    assign _2627 = { gnd,
                     g_ph_0 };
    assign _2620 = g_ph_0 == _2171;
    assign _2621 = { _2620,
                     _2620 };
    assign _2622 = { _2621,
                     _2621 };
    assign _2623 = { _2622,
                     _2622 };
    assign _2624 = { _2623,
                     _2623 };
    assign _2625 = { _2624,
                     _2620 };
    assign _2618 = { gnd,
                     _2617 };
    assign _2626 = _2618 | _2625;
    assign _2611 = ~ _2610;
    assign _9110 = ~ g_hoff_0;
    assign _9107 = _2345 & _2562;
    assign _9108 = _9107 & _2564;
    assign _9109 = _9108 ? _2610 : g_hoff_0;
    assign _2678 = _2662 < g_ph_0;
    assign _2679 = ~ _2678;
    assign _2617 = g_ph_0 - _9546;
    assign _9092 = g_ph_0 + _9546;
    assign _9093 = _2682 ? _9092 : g_ph_0;
    assign _9094 = _2676 ? _2617 : _9093;
    assign _9096 = _2574 ? _2171 : _9094;
    assign _9097 = _2570 ? _2662 : _9096;
    assign _9099 = _9097 + _9546;
    assign _9075 = _9071 == _2116;
    assign _9067 = { gnd,
                     _581 };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9070 <= _2116;
        else
            _9070 <= _9067;
    end
    assign _9061 = { gnd,
                     _581 };
    assign _9063 = _9061 - _8706;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9066 <= _2116;
        else
            _9066 <= _9063;
    end
    assign _573 = host_lane0_div_frac;
    assign _9079 = { gnd,
                     _573 };
    assign _9081 = _9080[7:0];
    assign _9082 = _9077 ? _9081 : _9050;
    assign _9083 = _9047 ? _9082 : _9050;
    assign _9085 = _2792 ? _2257 : _9083;
    assign _574 = _9085;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9050 <= _2257;
        else
            _9050 <= _574;
    end
    assign _9078 = { gnd,
                     _9050 };
    assign _9080 = _9078 + _9079;
    assign _9086 = _9080[8:8];
    assign _9087 = _9077 ? _9086 : g_extra_0;
    assign _9088 = _9047 ? _9087 : g_extra_0;
    assign _9090 = _2792 ? _2012 : _9088;
    assign _575 = _9090;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_extra_0 <= _2012;
        else
            g_extra_0 <= _575;
    end
    assign _9071 = g_extra_0 ? _9070 : _9066;
    assign _9057 = { gnd,
                     g_ph_0 };
    assign _9072 = _9057 == _9071;
    assign _2681 = _2656 & _2680;
    assign _2682 = _2681 & g_hoff_0;
    assign _9055 = ~ _2682;
    assign _2675 = ~ g_hoff_0;
    assign _2674 = _2656 & _2673;
    assign _2676 = _2674 & _2675;
    assign _9054 = ~ _2676;
    assign _9056 = _9054 & _9055;
    assign _9073 = _9056 & _9072;
    assign _2572 = ~ _2564;
    assign _2573 = _2345 | _2572;
    assign _2574 = _2562 & _2573;
    assign _9076 = _2574 ? _9075 : _9073;
    assign _9052 = ~ _2570;
    assign _9051 = ~ _2535;
    assign _9053 = _9051 & _9052;
    assign _9077 = _9053 & _9076;
    assign _9101 = _9077 ? _2171 : _9099;
    assign _9046 = ~ _2535;
    assign _9043 = _2345 & _2562;
    assign _9042 = _2347 | _1277;
    assign _9044 = _9042 | _9043;
    assign _9045 = _9044 | _2812;
    assign _9047 = _9045 & _9046;
    assign _9102 = _9047 ? _9101 : g_ph_0;
    assign _9104 = _2792 ? _2171 : _9102;
    assign _576 = _9104;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_ph_0 <= _2171;
        else
            g_ph_0 <= _576;
    end
    assign _2677 = g_ph_0 < _2662;
    assign _2605 = _2597[7:7];
    assign _2604 = _2597[6:6];
    assign _2603 = _2597[5:5];
    assign _2602 = _2597[4:4];
    assign _2601 = _2597[3:3];
    assign _2600 = _2597[2:2];
    assign _2599 = _2597[1:1];
    assign _578 = pins_hn;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2597 <= _2257;
        else
            _2597 <= _578;
    end
    assign _2598 = _2597[0:0];
    always @* begin
        case (_600)
        0:
            _2606 = _2598;
        1:
            _2606 = _2599;
        2:
            _2606 = _2600;
        3:
            _2606 = _2601;
        4:
            _2606 = _2602;
        5:
            _2606 = _2603;
        6:
            _2606 = _2604;
        default:
            _2606 = _2605;
        endcase
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2609 <= _2012;
        else
            _2609 <= _2606;
    end
    assign _2610 = _2609 == _2555;
    assign _2629 = ~ g_hoff_0;
    assign _2630 = _2629 & _2610;
    assign _2680 = _2630 ? _2679 : _2677;
    assign _2671 = _2634[17:0];
    assign _2669 = _2634[18:18];
    assign _2670 = ~ _2669;
    assign _2672 = { _2670,
                     _2671 };
    assign _2667 = _2664[17:0];
    assign _2658 = _581[15:1];
    assign _2659 = { _2012,
                     _2658 };
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2662 <= _2171;
        else
            _2662 <= _2659;
    end
    assign _2664 = { gnd,
                     _2662,
                     _2248 };
    assign _2665 = _2664[18:18];
    assign _2666 = ~ _2665;
    assign _2668 = { _2666,
                     _2667 };
    assign _2673 = _2668 < _2672;
    assign _9105 = _2673 | _2680;
    assign _9106 = _2656 & _9105;
    assign _9111 = _9106 ? _9110 : _9109;
    assign _9112 = _2570 ? _2610 : _9111;
    assign _9114 = _2792 ? _2012 : _9112;
    assign _579 = _9114;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_hoff_0 <= _2012;
        else
            g_hoff_0 <= _579;
    end
    assign _2612 = g_hoff_0 & _2611;
    assign _2628 = _2612 ? _2627 : _2626;
    assign _2634 = { _2628,
                     _2633,
                     vdd };
    assign _2635 = _2634[18:18];
    assign _2636 = ~ _2635;
    assign _2638 = { _2636,
                     _2637 };
    assign _2590 = _2587[17:0];
    assign _2583 = { _4060,
                     _581 };
    assign _581 = host_lane0_div_int;
    assign _2579 = _581[15:1];
    assign _2581 = { _4114,
                     _2579,
                     _4114 };
    assign _2584 = _2581 - _2583;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2587 <= _2977;
        else
            _2587 <= _2584;
    end
    assign _2588 = _2587[18:18];
    assign _2589 = ~ _2588;
    assign _2591 = { _2589,
                     _2590 };
    assign _2639 = _2591 < _2638;
    assign _2653 = _2639 & _2652;
    assign _1277 = g_mode_0 == _3833;
    assign _2576 = _2347 | _1277;
    assign _2575 = _2562 & _2564;
    assign _2577 = _2575 & _2576;
    assign _2654 = _2577 & _2653;
    assign _2656 = _2654 & _2655;
    assign _9039 = _2656 | _2570;
    assign _9116 = _9039 ? _4069 : _4246;
    assign _9118 = _2741 ? _2012 : _9116;
    assign _9120 = _2792 ? _2012 : _9118;
    assign _582 = _9120;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4246 <= _2012;
        else
            _4246 <= _582;
    end
    assign _4242 = ~ _2535;
    assign _4243 = _2564 & _4242;
    assign _4247 = _4243 & _4246;
    assign _4249 = _4247 & _4248;
    assign _4253 = _4249 ? _4252 : _2555;
    assign _4241 = _596 == _2248;
    assign _4257 = _4241 ? _4256 : _4253;
    assign _9121 = _2750 ? _7414 : g_sr_0;
    assign _9122 = _4266 ? g_sr_0 : _9121;
    assign _9123 = _2741 ? _9122 : g_sr_0;
    assign _9125 = _2792 ? _2171 : _9123;
    assign _583 = _9125;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_sr_0 <= _2171;
        else
            g_sr_0 <= _583;
    end
    assign _7413 = g_sr_0[14:0];
    assign _7414 = { _7413,
                     _4257 };
    assign _7415 = _7414 ^ _569;
    assign _7416 = _7415 & _567;
    assign _7418 = _7416 == _2171;
    assign _585 = host_lane0_crc_resid;
    assign _7408 = ~ _585;
    assign _7409 = _7408 | g_hunt_0;
    assign _7419 = _7409 & _7418;
    assign _9127 = _7419 ? _2012 : g_hunt_0;
    assign _9128 = _2750 ? _9127 : g_hunt_0;
    assign _9129 = _4266 ? g_hunt_0 : _9128;
    assign _9130 = _2741 ? _9129 : g_hunt_0;
    assign _9132 = _2792 ? _9131 : _9130;
    assign _586 = _9132;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_hunt_0 <= _2012;
        else
            g_hunt_0 <= _586;
    end
    assign _7433 = ~ g_hunt_0;
    assign _7432 = _2741 & _2750;
    assign _7434 = _7432 & _7433;
    assign _7436 = _7434 & _7435;
    assign _7437 = _7436 & _2833;
    assign _9148 = _7437 ? _9147 : _9145;
    assign _2750 = ~ _2749;
    assign _9149 = _2750 ? _9148 : _9145;
    assign _9150 = _4266 ? _9145 : _9149;
    assign _9141 = g_left_0 - _7378;
    assign _9142 = g_data_left_0 ? g_left_0 : _9141;
    assign _9143 = _2749 ? g_left_0 : _9142;
    assign _9144 = _2834 ? _9143 : g_left_0;
    assign _9145 = _2826 ? _9144 : g_left_0;
    assign _9151 = _2741 ? _9150 : _9145;
    assign _9152 = _9139 ? _563 : _9151;
    assign _9154 = _2792 ? _767 : _9152;
    assign _587 = _9154;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_left_0 <= _767;
        else
            g_left_0 <= _587;
    end
    assign _2832 = g_left_0 == _767;
    assign _2833 = ~ _2832;
    assign _2827 = _2749 | g_data_left_0;
    assign _2834 = _2827 | _2833;
    assign _9159 = _2834 ? _9158 : g_cnt_0;
    assign _9160 = _2826 ? _9159 : g_cnt_0;
    assign _9166 = _2741 ? _9165 : _9160;
    assign _9168 = _2792 ? _2171 : _9166;
    assign _588 = _9168;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_cnt_0 <= _2171;
        else
            g_cnt_0 <= _588;
    end
    assign g_data_left_0 = g_cnt_0 < _2768;
    assign _3930 = ~ _2749;
    assign _3931 = _3930 & g_data_left_0;
    assign _3934 = _3931 & _3933;
    assign _4952 = _2826 & _3934;
    assign _4954 = _4952 & _4953;
    assign _9169 = ~ _611;
    assign _9170 = _613 & _9169;
    assign _9171 = _9170 & _4954;
    assign _9175 = _9171 ? _2012 : _9173;
    assign _9177 = _8208 ? _2012 : _9175;
    assign _9179 = _8201 ? _2012 : _9177;
    assign _589 = _9179;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2352 <= _2012;
        else
            _2352 <= _589;
    end
    assign _9181 = _2352 | _9180;
    assign _590 = _9181;
    assign _2809 = ~ _611;
    assign _2810 = _613 & _2809;
    assign _2811 = _2345 & _2810;
    assign _2812 = _2811 & _590;
    assign _2813 = _2347 | _2812;
    assign _2815 = _2813 & _2814;
    assign _2826 = _2815 & _2825;
    assign _9199 = _2826 ? _9198 : g_run_0;
    assign _9217 = _2741 ? _9216 : _9199;
    assign _9219 = _2792 ? _4060 : _9217;
    assign _591 = _9219;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_run_0 <= _4060;
        else
            g_run_0 <= _591;
    end
    assign _2748 = g_run_0 == _349;
    assign _593 = host_lane0_stuff;
    assign _2743 = _593 == _4114;
    assign _2744 = ~ _2743;
    assign _2749 = _2744 & _2748;
    assign _4266 = _2749 & _4265;
    assign _9232 = _4266 ? _9221 : _9231;
    assign _9221 = _2570 ? _2012 : g_slip_0;
    assign _9233 = _2741 ? _9232 : _9221;
    assign _9235 = _2792 ? _2012 : _9233;
    assign _594 = _9235;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_slip_0 <= _2012;
        else
            g_slip_0 <= _594;
    end
    assign _596 = host_lane0_code;
    assign _2564 = _596 == _2249;
    assign _2561 = ~ _2535;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2558 <= _2012;
        else
            _2558 <= _2555;
    end
    assign _2551 = _2543[7:7];
    assign _2550 = _2543[6:6];
    assign _2549 = _2543[5:5];
    assign _2548 = _2543[4:4];
    assign _2547 = _2543[3:3];
    assign _2546 = _2543[2:2];
    assign _2545 = _2543[1:1];
    assign _598 = ui_in;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _782 <= _5160;
        else
            _782 <= _598;
    end
    assign _2541 = { f_wires,
                     _782 };
    assign _2542 = _2541 & _2538;
    assign _2536 = _637[2:2];
    assign _2537 = _690 & _2536;
    assign _2538 = _2537 ? _660 : _662;
    assign _2539 = ~ _2538;
    assign _2540 = _721 & _2539;
    assign _2543 = _2540 | _2542;
    assign _2544 = _2543[0:0];
    assign _600 = host_lane0_data_pin;
    always @* begin
        case (_600)
        0:
            _2552 = _2544;
        1:
            _2552 = _2545;
        2:
            _2552 = _2546;
        3:
            _2552 = _2547;
        4:
            _2552 = _2548;
        5:
            _2552 = _2549;
        6:
            _2552 = _2550;
        default:
            _2552 = _2551;
        endcase
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2555 <= _2012;
        else
            _2555 <= _2552;
    end
    assign _2559 = _2555 ^ _2558;
    assign _2560 = _611 & _2559;
    assign _2562 = _2560 & _2561;
    assign _2565 = _2562 & _2564;
    assign _2566 = _2565 & _2347;
    assign _2570 = _2566 & g_slip_0;
    assign _2571 = ~ _2570;
    assign _2706 = _2571 & _2705;
    assign _602 = host_lane0_samp_lane;
    assign _2534 = _611 & _602;
    assign _604 = host_lane0_clk_pin_en;
    assign _2535 = _604 | _2534;
    assign _2740 = _2535 ? _2739 : _2706;
    assign _2347 = g_mode_0 == _2249;
    assign _2533 = _2347 & _611;
    assign _2741 = _2533 & _2740;
    assign _9299 = _2741 ? _9298 : _9245;
    assign _2804 = f_lane_cmd == _4055;
    assign _2799 = _637[2:2];
    assign _2800 = _2799 ^ f_slot;
    assign _2801 = _690 & _2800;
    assign _2802 = ~ _2801;
    assign _2805 = _2802 & _2804;
    assign _9301 = _2805 ? _4114 : _9299;
    assign _9138 = f_lane_cmd == _4053;
    assign _9133 = _637[2:2];
    assign _9134 = _9133 ^ f_slot;
    assign _9135 = _690 & _9134;
    assign _9136 = ~ _9135;
    assign _9139 = _9136 & _9138;
    assign _9308 = _9139 ? _9307 : _9301;
    assign _2791 = f_lane_cmd == _4058;
    assign _2786 = _637[2:2];
    assign _2787 = _2786 ^ f_slot;
    assign _2788 = _690 & _2787;
    assign _2789 = ~ _2788;
    assign _2792 = _2789 & _2791;
    assign _9315 = _2792 ? _9314 : _9308;
    assign _4210 = _637[2:2];
    assign _4211 = _4210 ^ f_slot;
    assign _4212 = _690 & _4211;
    assign _4213 = ~ _4212;
    assign _4214 = ~ _4213;
    assign _4215 = _607 | _4214;
    assign _4216 = _4209 & _4215;
    assign _4198 = f_lane_cmd == _4049;
    assign _4193 = _637[2:2];
    assign _4194 = _4193 ^ f_slot;
    assign _4195 = _690 & _4194;
    assign _4196 = ~ _4195;
    assign _4199 = _4196 & _4198;
    assign _4205 = _4199 | _4204;
    assign _4217 = _4205 | _4216;
    assign _9317 = _4217 ? _4114 : _9315;
    assign _605 = _9317;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            g_mode_0 <= _4114;
        else
            g_mode_0 <= _605;
    end
    assign _2345 = g_mode_0 == _2248;
    assign _2348 = _2345 | _2347;
    assign _8207 = f_lane_cmd == _4058;
    assign _8202 = _637[2:2];
    assign _8203 = _8202 ^ f_slot;
    assign _8204 = _690 & _8203;
    assign _8205 = ~ _8204;
    assign _8208 = _8205 & _8207;
    assign _9323 = _8208 ? _4069 : _2342;
    assign _8193 = _637[2:2];
    assign _8194 = _8193 ^ f_slot;
    assign _8195 = _690 & _8194;
    assign _8196 = ~ _8195;
    assign _8197 = ~ _8196;
    assign _607 = host_halt_both;
    assign _8198 = _607 | _8197;
    assign _8199 = _4209 & _8198;
    assign _8190 = f_lane_cmd == _4049;
    assign _8185 = _637[2:2];
    assign _8186 = _8185 ^ f_slot;
    assign _8187 = _690 & _8186;
    assign _8188 = ~ _8187;
    assign _8191 = _8188 & _8190;
    assign _8192 = _8191 | _4204;
    assign _8200 = _8192 | _8199;
    assign _3486 = _1457[81:79];
    assign _3485 = _1445[81:79];
    assign _3484 = _1436[81:79];
    assign _3483 = _765[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3483;
        1:
            f_w_tx_pin = _3484;
        2:
            f_w_tx_pin = _3485;
        default:
            f_w_tx_pin = _3486;
        endcase
    end
    assign _9318 = ~ _3480;
    assign _9319 = _2203 & _9318;
    assign _9321 = _9319 ? f_w_tx_pin : _4060;
    assign f_lane_cmd = _9321;
    assign _8183 = f_lane_cmd == _4055;
    assign _8178 = _637[2:2];
    assign _8179 = _8178 ^ f_slot;
    assign _8180 = _690 & _8179;
    assign _8181 = ~ _8180;
    assign _8184 = _8181 & _8183;
    assign _8201 = _8184 | _8200;
    assign _9325 = _8201 ? _2012 : _9323;
    assign _609 = _9325;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _2342 <= _2012;
        else
            _2342 <= _609;
    end
    assign _611 = host_lane0_dir;
    assign _2338 = ~ _611;
    assign _613 = host_pkt0_en;
    assign _2339 = _613 & _2338;
    assign _2343 = _2339 & _2342;
    assign _2349 = _2343 & _2348;
    assign _2354 = _2349 & _2353;
    assign _2359 = _2354 & _2358;
    assign f_pkt_tx_req0 = _2359 & _2377;
    assign _3220 = f_pkt_tx_req0 | _2383;
    assign _3221 = ~ _3220;
    assign _2317 = ~ f_sweeping;
    assign _615 = host_rec_we;
    assign _2316 = _615 & _711;
    assign f_store_we = _2316 & _2317;
    assign _2329 = _1491 == x_v2;
    assign _2330 = ~ _2329;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9391 <= _767;
        else
            _9391 <= x_o2;
    end
    assign _617 = host_start_loc_b;
    assign _619 = host_start_loc;
    assign _9387 = f_slot ? _617 : _619;
    assign _1458 = _1457[99:94];
    assign _2196 = ~ _1458;
    assign _1446 = _1445[99:94];
    assign _1917 = ~ _1446;
    assign _1491 = ~ _766;
    always @* begin
        case (f_winner)
        0:
            _6847 = _1491;
        1:
            _6847 = _1704;
        2:
            _6847 = _1917;
        default:
            _6847 = _2196;
        endcase
    end
    assign _6848 = _6847 == x_v2;
    assign _6849 = ~ _6848;
    assign _9384 = _6849 ? _6847 : x_v2;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9333 <= _767;
        else
            _9333 <= x_o47;
    end
    assign _621 = host_recover_loc_b;
    assign _623 = host_recover_loc;
    assign _9326 = f_slot ? _621 : _623;
    assign _9327 = f_start_ok ? _9326 : x_v47;
    assign _624 = _9327;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o47 <= _767;
        else
            x_o47 <= _624;
    end
    assign _9334 = _690 ? _9333 : x_o47;
    assign x_v47 = _9334;
    assign f_policy = f_rec[50:49];
    assign _9381 = f_policy == _2249;
    assign _9382 = _9381 ? x_v47 : x_v2;
    assign _9383 = f_viol_now ? _9382 : x_v2;
    assign _9385 = _2203 ? _9384 : _9383;
    assign _9374 = _6027[9:4];
    assign _9373 = _6027[15:10];
    assign _6109 = ~ f_cmp_n1;
    assign _6107 = f_cmp_res[7:7];
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9345 <= _2012;
        else
            _9345 <= x_o55;
    end
    assign _9336 = f_cmp_run ? f_cmp_n1 : f_cmp_n;
    assign _9335 = x_v0 == _3833;
    assign _9337 = _9335 ? _9336 : f_cmp_n;
    assign _9339 = f_start_ok ? _2012 : _9337;
    assign _626 = _9339;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o55 <= _2012;
        else
            x_o55 <= _626;
    end
    assign _9346 = _690 ? _9345 : x_o55;
    assign f_cmp_n = _9346;
    assign f_cmp_n1 = _6029 ? _6107 : f_cmp_n;
    assign _6106 = ~ f_cmp_c1;
    assign _6103 = f_cmp_a[0:0];
    assign _6064 = _3895 == _4055;
    assign _6062 = _3895 == _4058;
    assign _6065 = _6062 | _6064;
    assign _6101 = _6083[8:8];
    assign _6102 = _6101 ^ _6065;
    assign _6104 = _6098 ? _6103 : _6102;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9357 <= _2012;
        else
            _9357 <= x_o54;
    end
    assign _9348 = f_cmp_run ? f_cmp_c1 : f_cmp_c;
    assign _9347 = x_v0 == _3833;
    assign _9349 = _9347 ? _9348 : f_cmp_c;
    assign _9351 = f_start_ok ? _2012 : _9349;
    assign _628 = _9351;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o54 <= _2012;
        else
            x_o54 <= _628;
    end
    assign _9358 = _690 ? _9357 : x_o54;
    assign f_cmp_c = _9358;
    assign _6098 = _3895 == _3811;
    assign _6095 = _3895[2:2];
    assign _6096 = ~ _6095;
    assign _6099 = _6096 | _6098;
    assign _6100 = _6029 & _6099;
    assign f_cmp_c1 = _6100 ? _6104 : f_cmp_c;
    assign _6094 = ~ f_cmp_z1;
    assign _6092 = f_cmp_res == _2257;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9369 <= _2012;
        else
            _9369 <= x_o53;
    end
    assign _9360 = f_cmp_run ? f_cmp_z1 : f_cmp_z;
    assign _9359 = x_v0 == _3833;
    assign _9361 = _9359 ? _9360 : f_cmp_z;
    assign _9363 = f_start_ok ? _2012 : _9361;
    assign _630 = _9363;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o53 <= _2012;
        else
            x_o53 <= _630;
    end
    assign _9370 = _690 ? _9369 : x_o53;
    assign f_cmp_z = _9370;
    assign _6029 = f_cmp_op[22:22];
    assign f_cmp_z1 = _6029 ? _6092 : f_cmp_z;
    assign _6027 = f_rec[239:224];
    assign _6028 = _6027[2:0];
    always @* begin
        case (_6028)
        0:
            _6110 = vdd;
        1:
            _6110 = f_cmp_z1;
        2:
            _6110 = _6094;
        3:
            _6110 = f_cmp_c1;
        4:
            _6110 = _6106;
        5:
            _6110 = f_cmp_n1;
        6:
            _6110 = _6109;
        default:
            _6110 = gnd;
        endcase
    end
    assign _9375 = _6110 ? _9374 : _9373;
    assign _9376 = ~ _9375;
    assign _9377 = _8266 ? _9376 : x_v2;
    assign _9378 = f_cmp_run ? _9377 : x_v2;
    assign _9372 = x_v0 == _3833;
    assign _9379 = _9372 ? _9378 : x_v2;
    assign _9371 = x_v0 == _2249;
    assign _9386 = _9371 ? _9385 : _9379;
    assign _9388 = f_start_ok ? _9387 : _9386;
    assign _632 = _9388;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o2 <= _767;
        else
            x_o2 <= _632;
    end
    assign _9392 = _690 ? _9391 : x_o2;
    assign x_v2 = _9392;
    assign _1704 = ~ _1437;
    assign _2326 = _1704 == x_v2;
    assign _2327 = ~ _2326;
    assign _2328 = f_fire1 & _2327;
    assign f_late_leaves = f_fire0 ? _2330 : _2328;
    assign _2332 = ~ f_late_leaves;
    assign _2324 = f_beat == _4053;
    assign _2325 = f_late & _2324;
    assign _2333 = _2325 & _2332;
    assign _2320 = f_beat < _4055;
    assign _2321 = _2320 | _845;
    assign _2322 = f_in_fetch & _2321;
    assign f_fetch_rd = _2322 | _2333;
    assign _2335 = f_fetch_rd | f_sweeping;
    assign _2336 = _2335 | f_store_we;
    assign _2337 = ~ _2336;
    assign _3222 = _2337 & _3221;
    assign _3225 = _3222 & _3224;
    assign _3275 = _3225 & _3274;
    assign f_tb_rd = _3275 & f_tb_rv;
    assign _3205 = f_w_rx_op == _3833;
    assign _3197 = f_w_rx_pin[2:2];
    assign _3198 = _635 & _3197;
    assign _3206 = _3198 & _3205;
    assign f_tb_store = _3206 & _2203;
    assign _3715 = _3693 == _2249;
    assign _3692 = _1457[86:85];
    assign _3691 = _1445[86:85];
    assign _3690 = _1436[86:85];
    assign _3689 = _765[86:85];
    always @* begin
        case (f_winner)
        0:
            _3693 = _3689;
        1:
            _3693 = _3690;
        2:
            _3693 = _3691;
        default:
            _3693 = _3692;
        endcase
    end
    assign _3713 = _3693 == _2248;
    assign _3716 = _3713 | _3715;
    assign _3708 = f_w_rx_pin[1:0];
    assign _3710 = _3708 == _3833;
    assign _3711 = _3707 & _3710;
    assign f_tb_load = _3711 & _3716;
    assign _3825 = f_w_rx_pin[1:0];
    assign _3827 = _3825 == _2249;
    assign f_tb_addr = _3707 & _3827;
    assign _3821 = f_w_rx_pin[1:0];
    assign _3823 = _3821 == _2248;
    assign _3479 = _1457[78:78];
    assign _3478 = _1445[78:78];
    assign _3477 = _1436[78:78];
    assign _3476 = _765[78:78];
    always @* begin
        case (f_winner)
        0:
            _3480 = _3476;
        1:
            _3480 = _3477;
        2:
            _3480 = _3478;
        default:
            _3480 = _3479;
        endcase
    end
    assign _3706 = ~ _3480;
    assign _3704 = f_w_rx_op == _4114;
    assign _3702 = _635 & _2203;
    assign _3705 = _3702 & _3704;
    assign _3707 = _3705 & _3706;
    assign f_tb_home = _3707 & _3823;
    assign _3829 = f_tb_home | f_tb_addr;
    assign _3830 = _3829 | f_tb_load;
    assign _3831 = _3830 | f_tb_store;
    assign _8018 = _3831 & _3211;
    assign _9394 = _8018 ? _2012 : f_tb_rd;
    assign _635 = host_tbl_en;
    assign _3900 = f_cmp_op[6:4];
    assign _3902 = _3900 == _3801;
    assign _3897 = _3895 == _4055;
    assign _3898 = ~ _3897;
    assign _3899 = f_cmp_run & _3898;
    assign _3903 = _3899 & _3902;
    assign _3904 = _3903 & _635;
    assign f_cmp_ptr = _3904 & _3211;
    assign _9396 = f_cmp_ptr ? _2012 : _9394;
    assign _8268 = f_stop_me | _671;
    assign _8269 = _3211 & _8268;
    assign _9398 = _8269 ? _2012 : _9396;
    assign _637 = host_owners;
    assign _3208 = _637[4:4];
    assign _3209 = _3208 ^ f_slot;
    assign _3210 = _690 & _3209;
    assign _3211 = ~ _3210;
    assign _4119 = f_start_ok & _3211;
    assign _9400 = _4119 ? _2012 : _9398;
    assign _638 = _9400;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_infl <= _2012;
        else
            f_tb_infl <= _638;
    end
    assign _9401 = f_tb_infl ? _4191 : f_tb_q;
    assign _639 = _9401;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_tb_q <= _2257;
        else
            f_tb_q <= _639;
    end
    assign _6039 = f_tb_q | _6038;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9429 <= _2257;
        else
            _9429 <= x_o12;
    end
    assign _9419 = _7545[3:0];
    assign _9418 = f_rx_sr[3:0];
    assign _9420 = { _9418,
                     _9419 };
    assign _9416 = _7545[1:0];
    assign _9415 = f_rx_sr[5:0];
    assign _9417 = { _9415,
                     _9416 };
    assign _9413 = _7545[0:0];
    assign _9412 = f_rx_sr[6:0];
    assign _9414 = { _9412,
                     _9413 };
    always @* begin
        case (_7539)
        0:
            _9421 = _9414;
        1:
            _9421 = _9417;
        2:
            _9421 = _9420;
        default:
            _9421 = _7545;
        endcase
    end
    assign _9409 = f_rx_sr[7:4];
    assign _9408 = _7545[3:0];
    assign _9410 = { _9408,
                     _9409 };
    assign _9406 = f_rx_sr[7:2];
    assign _9405 = _7545[1:0];
    assign _9407 = { _9405,
                     _9406 };
    assign _9403 = f_rx_sr[7:1];
    always @* begin
        case (_7539)
        0:
            _7544 = _4388;
        1:
            _7544 = _3497;
        2:
            _7544 = _3498;
        default:
            _7544 = _2255;
        endcase
    end
    assign _7527 = _7525[7:4];
    assign _7528 = { _2020,
                     _7527 };
    assign _7523 = _7521[7:2];
    assign _7524 = { _4114,
                     _7523 };
    assign _7519 = _7517[7:1];
    assign _7520 = { _2012,
                     _7519 };
    assign _641 = host_rx_inv;
    assign _7514 = { _641,
                     _641 };
    assign _7515 = { _7514,
                     _7514 };
    assign _7516 = { _7515,
                     _7515 };
    assign _7517 = f_pins_s ^ _7516;
    assign _7513 = _7510[0:0];
    assign _7521 = _7513 ? _7520 : _7517;
    assign _7512 = _7510[1:1];
    assign _7525 = _7512 ? _7524 : _7521;
    assign _7511 = _7510[2:2];
    assign _7529 = _7511 ? _7528 : _7525;
    assign _7545 = _7529 & _7544;
    assign _9402 = _7545[0:0];
    assign _9404 = { _9402,
                     _9403 };
    assign _7537 = _643[4:3];
    assign _643 = host_rx_group;
    assign _7534 = _643[2:0];
    assign _7510 = _7509[2:0];
    assign _7535 = _7510 == _7534;
    assign _7538 = _7535 ? _7537 : _4114;
    assign _7508 = _645[39:35];
    assign _7507 = _645[34:30];
    assign _7506 = _645[29:25];
    assign _7505 = _645[24:20];
    assign _7504 = _645[19:15];
    assign _7503 = _645[14:10];
    assign _7502 = _645[9:5];
    assign _645 = host_rx_map;
    assign _7501 = _645[4:0];
    assign _3195 = _1457[93:91];
    assign _3194 = _1445[93:91];
    assign _3193 = _1436[93:91];
    assign _3192 = _765[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3192;
        1:
            f_w_rx_pin = _3193;
        2:
            f_w_rx_pin = _3194;
        default:
            f_w_rx_pin = _3195;
        endcase
    end
    always @* begin
        case (f_w_rx_pin)
        0:
            _7509 = _7501;
        1:
            _7509 = _7502;
        2:
            _7509 = _7503;
        3:
            _7509 = _7504;
        4:
            _7509 = _7505;
        5:
            _7509 = _7506;
        6:
            _7509 = _7507;
        default:
            _7509 = _7508;
        endcase
    end
    assign _7530 = _7509[4:3];
    assign _7532 = _7530 == _4114;
    assign _7533 = ~ _7532;
    assign _7539 = _7533 ? _7530 : _7538;
    always @* begin
        case (_7539)
        0:
            _9411 = _9404;
        1:
            _9411 = _9407;
        2:
            _9411 = _9410;
        default:
            _9411 = _7545;
        endcase
    end
    assign _1457 = f_rec[511:412];
    assign _3202 = _1457[88:87];
    assign _1445 = f_rec[411:312];
    assign _3201 = _1445[88:87];
    assign _3200 = _1436[88:87];
    assign _3199 = _765[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3199;
        1:
            f_w_rx_op = _3200;
        2:
            f_w_rx_op = _3201;
        default:
            f_w_rx_op = _3202;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _4114 : f_w_rx_op;
    always @* begin
        case (f_a_rx_op)
        0:
            _9422 = f_rx_sr;
        1:
            _9422 = _9411;
        2:
            _9422 = _9421;
        default:
            _9422 = f_rx_sr;
        endcase
    end
    assign _9423 = f_act_en ? _9422 : f_rx_sr;
    assign _646 = _9423;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o12 <= _2257;
        else
            x_o12 <= _646;
    end
    assign _9430 = _690 ? _9429 : x_o12;
    assign f_rx_sr = _9430;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9450 <= _2257;
        else
            _9450 <= f_cmp_o3;
    end
    assign _9436 = f_cmp_op[6:4];
    assign _9438 = _9436 == _4053;
    assign _9433 = _3895 == _4055;
    assign _9434 = ~ _9433;
    assign _9435 = f_cmp_run & _9434;
    assign _9439 = _9435 & _9438;
    assign _9440 = _9439 ? f_cmp_res : f_cmp_r3;
    assign _9441 = f_cmp_run ? _9440 : f_cmp_r3;
    assign _9431 = x_v0 == _3833;
    assign _9442 = _9431 ? _9441 : f_cmp_r3;
    assign _9444 = f_start_ok ? _2257 : _9442;
    assign _648 = _9444;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_cmp_o3 <= _2257;
        else
            f_cmp_o3 <= _648;
    end
    assign _9451 = _690 ? _9450 : f_cmp_o3;
    assign f_cmp_r3 = _9451;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9471 <= _2257;
        else
            _9471 <= f_cmp_o2;
    end
    assign _9457 = f_cmp_op[6:4];
    assign _9459 = _9457 == _4055;
    assign _9454 = _3895 == _4055;
    assign _9455 = ~ _9454;
    assign _9456 = f_cmp_run & _9455;
    assign _9460 = _9456 & _9459;
    assign _9461 = _9460 ? f_cmp_res : f_cmp_r2;
    assign _9462 = f_cmp_run ? _9461 : f_cmp_r2;
    assign _9452 = x_v0 == _3833;
    assign _9463 = _9452 ? _9462 : f_cmp_r2;
    assign _9465 = f_start_ok ? _2257 : _9463;
    assign _650 = _9465;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_cmp_o2 <= _2257;
        else
            f_cmp_o2 <= _650;
    end
    assign _9472 = _690 ? _9471 : f_cmp_o2;
    assign f_cmp_r2 = _9472;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9492 <= _2257;
        else
            _9492 <= f_cmp_o1;
    end
    assign _9478 = f_cmp_op[6:4];
    assign _9480 = _9478 == _4058;
    assign _9475 = _3895 == _4055;
    assign _9476 = ~ _9475;
    assign _9477 = f_cmp_run & _9476;
    assign _9481 = _9477 & _9480;
    assign _9482 = _9481 ? f_cmp_res : f_cmp_r1;
    assign _9483 = f_cmp_run ? _9482 : f_cmp_r1;
    assign _9473 = x_v0 == _3833;
    assign _9484 = _9473 ? _9483 : f_cmp_r1;
    assign _9486 = f_start_ok ? _2257 : _9484;
    assign _652 = _9486;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_cmp_o1 <= _2257;
        else
            f_cmp_o1 <= _652;
    end
    assign _9493 = _690 ? _9492 : f_cmp_o1;
    assign f_cmp_r1 = _9493;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9513 <= _2257;
        else
            _9513 <= f_cmp_o0;
    end
    assign _9499 = f_cmp_op[6:4];
    assign _9501 = _9499 == _4060;
    assign _9496 = _3895 == _4055;
    assign _9497 = ~ _9496;
    assign _9498 = f_cmp_run & _9497;
    assign _9502 = _9498 & _9501;
    assign _9503 = _9502 ? f_cmp_res : f_cmp_r0;
    assign _9504 = f_cmp_run ? _9503 : f_cmp_r0;
    assign _9494 = x_v0 == _3833;
    assign _9505 = _9494 ? _9504 : f_cmp_r0;
    assign _9507 = f_start_ok ? _2257 : _9505;
    assign _654 = _9507;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_cmp_o0 <= _2257;
        else
            f_cmp_o0 <= _654;
    end
    assign _9514 = _690 ? _9513 : f_cmp_o0;
    assign f_cmp_r0 = _9514;
    assign _6030 = f_cmp_op[9:7];
    always @* begin
        case (_6030)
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
            f_cmp_a = _6039;
        6:
            f_cmp_a = x_v16;
        default:
            f_cmp_a = _6045;
        endcase
    end
    assign gnd = 1'b0;
    assign _6047 = { gnd,
                     f_cmp_a };
    assign _6071 = _6047 + _6070;
    assign _6083 = _6071 + _6082;
    assign _6084 = _6083[7:0];
    always @* begin
        case (_3895)
        0:
            f_cmp_res = _6084;
        1:
            f_cmp_res = _6084;
        2:
            f_cmp_res = _6084;
        3:
            f_cmp_res = _6084;
        4:
            f_cmp_res = _6085;
        5:
            f_cmp_res = _6086;
        6:
            f_cmp_res = f_cmp_b;
        default:
            f_cmp_res = _6089;
        endcase
    end
    assign _9532 = f_cmp_res[2:0];
    assign _9533 = _9532 & _9529;
    assign _9525 = { f_slot,
                     f_slot };
    assign _9526 = { _9525,
                     f_slot };
    assign _657 = host_wire_own;
    assign _9527 = _657 ^ _9526;
    assign _9523 = { _690,
                     _690 };
    assign _9524 = { _9523,
                     _690 };
    assign _9528 = _9524 & _9527;
    assign _9529 = ~ _9528;
    assign _9530 = ~ _9529;
    assign _9531 = f_wires & _9530;
    assign _9534 = _9531 | _9533;
    assign _9519 = f_cmp_op[6:4];
    assign _9521 = _9519 == _3811;
    assign _3895 = f_cmp_op[2:0];
    assign _9516 = _3895 == _4055;
    assign _9517 = ~ _9516;
    assign _9518 = f_cmp_run & _9517;
    assign _9522 = _9518 & _9521;
    assign _9535 = _9522 ? _9534 : f_wires;
    assign _9537 = _711 ? _4060 : _9535;
    assign _658 = _9537;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_wires <= _4060;
        else
            f_wires <= _658;
    end
    assign _786 = { f_wires,
                    _785 };
    assign _787 = _786 & f_alt;
    assign _660 = host_alt_b;
    assign _662 = host_alt_a;
    assign f_alt = f_slot ? _660 : _662;
    assign _775 = ~ f_alt;
    assign _664 = pins_in;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _721 <= _2257;
        else
            _721 <= _664;
    end
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_pins_c <= _2257;
        else
            f_pins_c <= _721;
    end
    assign _776 = f_pins_c & _775;
    assign f_pins_s = _776 | _787;
    assign _1499 = f_pins_s ^ _1498;
    assign _1501 = _1499 & _1500;
    assign _1503 = _1501 == _2257;
    assign _1436 = f_rec[255:156];
    assign _1437 = _1436[99:94];
    assign _1439 = _1437 == _767;
    assign f_valid1 = ~ _1439;
    assign _1504 = f_valid1 & _1503;
    assign _1512 = _1504 & _1511;
    assign _1634 = _1512 & _1633;
    assign _1644 = _1634 & _1643;
    assign _1689 = _1644 & _1688;
    assign _1690 = f_in_eval & _1689;
    assign _1694 = _1690 & _1693;
    assign _1695 = _1694 & _1481;
    assign f_fire1 = _1695 & _1709;
    assign _1928 = f_fire1 ? _2248 : _1926;
    assign f_winner = f_fire0 ? _4114 : _1928;
    always @* begin
        case (f_winner)
        0:
            _7693 = _7689;
        1:
            _7693 = _7690;
        2:
            _7693 = _7691;
        default:
            _7693 = _7692;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7694 : _7693;
    assign _9538 = f_a_rst[0:0];
    assign _3296 = f_beat == _4055;
    assign f_in_fetch = x_v0 == _2248;
    assign f_entry_now = f_in_fetch & _3296;
    assign f_act_en = f_entry_now | _2203;
    assign _9539 = f_act_en & _9538;
    assign _9555 = _9539 ? _9554 : _9552;
    assign _9557 = f_start_ok ? _2171 : _9555;
    assign _665 = _9557;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            ck0_reg <= _2171;
        else
            ck0_reg <= _665;
    end
    assign _9564 = _690 ? _9563 : ck0_reg;
    assign f_clk0 = _9564;
    always @* begin
        case (_4727)
        0:
            _4733 = f_clk0;
        1:
            _4733 = x_v9;
        2:
            _4733 = x_v8;
        default:
            _4733 = x_v8;
        endcase
    end
    assign _4732 = f_rec[40:25];
    assign _4734 = _4732 < _4733;
    assign _4727 = f_rec[24:23];
    assign _4729 = _4727 == _3833;
    assign _4730 = ~ _4729;
    assign _4725 = ~ _2203;
    assign _848 = f_beat < _4047;
    assign _845 = f_rec[55:55];
    assign _846 = f_in_eval & _845;
    assign f_late = _846 & _848;
    assign _4723 = ~ f_late;
    assign _4724 = f_in_eval & _4723;
    assign _4726 = _4724 & _4725;
    assign _4731 = _4726 & _4730;
    assign _4735 = _4731 & _4734;
    assign _4737 = _4735 & _4736;
    assign _4747 = _4737 | f_unexp_now;
    assign f_viol_now = _4747 | f_amb_now;
    assign _9580 = f_viol_now ? _9579 : _9576;
    assign _9583 = _2203 ? _9582 : _9580;
    assign _8265 = f_beat == _3801;
    assign _3893 = f_rec[223:200];
    assign _3892 = f_rec[199:176];
    assign _3891 = f_rec[175:152];
    assign _3890 = f_rec[151:128];
    assign _3889 = f_rec[127:104];
    assign _3888 = f_rec[103:80];
    assign _3887 = f_rec[79:56];
    always @* begin
        case (f_beat)
        0:
            f_cmp_op = _3887;
        1:
            f_cmp_op = _3888;
        2:
            f_cmp_op = _3889;
        3:
            f_cmp_op = _3890;
        4:
            f_cmp_op = _3891;
        5:
            f_cmp_op = _3892;
        default:
            f_cmp_op = _3893;
        endcase
    end
    assign _8263 = f_cmp_op[23:23];
    assign _8266 = _8263 | _8265;
    assign _9571 = _8266 ? _4060 : _9569;
    assign _9569 = f_beat + _4058;
    assign _3885 = ~ f_start_ok;
    assign f_cmp_run = f_in_compute & _3885;
    assign _9572 = f_cmp_run ? _9571 : _9569;
    assign _9567 = x_v0 == _3833;
    assign _9573 = _9567 ? _9572 : f_beat;
    assign _9566 = x_v0 == _2249;
    assign _9584 = _9566 ? _9583 : _9573;
    assign _9565 = x_v0 == _2248;
    assign _9592 = _9565 ? _9591 : _9584;
    assign _9594 = f_start_ok ? _4060 : _9592;
    assign _667 = _9594;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o1 <= _4060;
        else
            x_o1 <= _667;
    end
    assign _9601 = _690 ? _9600 : x_o1;
    assign f_beat = _9601;
    assign _9607 = f_beat == _4049;
    assign f_in_compute = x_v0 == _3833;
    assign _9605 = ~ f_in_compute;
    assign _9608 = _9605 & _9607;
    assign _9609 = _9608 ? _858 : x_v3;
    assign _9604 = x_v0 == _3833;
    assign _9610 = _9604 ? _9609 : x_v3;
    assign _9603 = x_v0 == _2249;
    assign _9613 = _9603 ? _9612 : _9610;
    assign _9602 = x_v0 == _2248;
    assign _9615 = _9602 ? _9614 : _9613;
    assign _669 = _9615;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o3 <= _9617;
        else
            x_o3 <= _669;
    end
    assign _9619 = _690 ? _9618 : x_o3;
    assign x_v3 = _9619;
    assign f_rec = { x_v3,
                     x_v4,
                     x_v5,
                     x_v6 };
    assign _765 = f_rec[155:56];
    assign _766 = _765[99:94];
    assign _768 = _766 == _767;
    assign f_valid0 = ~ _768;
    assign _795 = f_valid0 & _794;
    assign _836 = _795 & _835;
    assign _1205 = _836 & _1204;
    assign _1367 = _1205 & _1366;
    assign _1422 = _1367 & _1421;
    assign _1423 = f_in_eval & _1422;
    assign _1429 = _1423 & _1428;
    assign _1482 = _1429 & _1481;
    assign f_fire0 = _1482 & _1496;
    assign _2040 = f_fire0 | f_fire1;
    assign _2041 = _2040 | f_fire2;
    assign _2203 = _2041 | f_fire3;
    assign _9620 = ~ _2203;
    assign f_in_eval = x_v0 == _2249;
    assign _9621 = f_in_eval & _9620;
    assign _9622 = _9621 & f_viol_now;
    assign _9629 = _9622 & _9628;
    assign _671 = _9629;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4208 <= _2012;
        else
            _4208 <= _671;
    end
    assign _4209 = _690 & _4208;
    assign _6365 = _4209 & _607;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _4202 <= _2012;
        else
            _4202 <= _673;
    end
    assign _4203 = _690 & _4202;
    assign _673 = host_stop;
    assign _4204 = _673 | _4203;
    assign f_stop_me = _4204 | _6365;
    assign _9657 = f_stop_me ? _4114 : _9655;
    assign _9659 = f_start_ok ? _2248 : _9657;
    assign _674 = _9659;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            x_o0 <= _4114;
        else
            x_o0 <= _674;
    end
    assign _9663 = _690 ? _9662 : x_o0;
    assign x_v0 = _9663;
    assign _703 = x_v0 == _4114;
    assign _711 = _703 & _710;
    assign _677 = host_verify;
    assign _6702 = _677 & _711;
    assign _6704 = _6702 & _6703;
    assign _9665 = _6704 ? _4069 : f_sweeping;
    assign _9675 = f_sweeping ? _9674 : _9665;
    assign _678 = _9675;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_sweeping <= _2012;
        else
            f_sweeping <= _678;
    end
    assign _9688 = f_sweeping ? _9687 : _9681;
    assign _679 = _9688;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            f_image_valid <= _2012;
        else
            f_image_valid <= _679;
    end
    assign _681 = host_start;
    assign _3842 = _681 & f_image_valid;
    assign _3869 = _3842 & _3868;
    assign _3872 = _3869 & _3871;
    assign _3877 = _3872 | _3876;
    assign vdd = 1'b1;
    assign _683 = clear;
    assign _685 = clock;
    assign _9689 = ~ _772;
    assign _9690 = _690 & _9689;
    assign _686 = _9690;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _772 <= _2012;
        else
            _772 <= _686;
    end
    assign f_slot = _690 & _772;
    assign _3838 = ~ f_slot;
    assign _3878 = _3838 & _3877;
    assign f_start_ok = _3878 | _3883;
    assign _9843 = f_start_ok ? _2257 : _9841;
    assign _687 = _9843;
    always @(posedge _685 or posedge _683) begin
        if (_683)
            _9846 <= _2257;
        else
            if (f_slot)
                _9846 <= _687;
    end
    assign _688 = _9846;
    assign _690 = host_dual;
    assign _4521 = { _690,
                     _690 };
    assign _4522 = { _4521,
                     _4521 };
    assign _4523 = { _4522,
                     _4522 };
    assign _692 = host_own;
    assign _4524 = _692 & _4523;
    assign _4525 = _4524 & _688;
    assign f_pout = _4525 | _4527;
    assign _4529 = f_pout[7:7];
    assign _4520 = _4518[2:0];
    always @* begin
        case (_4520)
        0:
            _4536 = _4529;
        1:
            _4536 = f_lane0_out;
        2:
            _4536 = _4530;
        3:
            _4536 = _4531;
        4:
            _4536 = _4533;
        5:
            _4536 = f_lane1_out;
        6:
            _4536 = _4534;
        default:
            _4536 = _4535;
        endcase
    end
    assign _694 = host_pin_src;
    assign _4517 = _694[23:21];
    assign _696 = host_pin_src_hi;
    assign _4516 = _696[7:7];
    assign _4518 = { _4516,
                     _4517 };
    assign _4519 = _4518[3:3];
    assign _4547 = _4519 ? _4546 : _4536;
    assign _4660 = { _4547,
                     _4563,
                     _4579,
                     _4595,
                     _4611,
                     _4627,
                     _4643,
                     _4659 };
    assign _9848 = _4660 & _9847;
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
    assign x_v7 = f_changed;
    assign x_v15 = f_rx_msb;
    assign x_v14 = f_rx_n;
    assign x_v55 = f_cmp_n;
    assign x_v54 = f_cmp_c;
    assign x_v53 = f_cmp_z;
    assign x_v12 = f_rx_sr;
    assign x_o49 = f_cmp_o3;
    assign x_v49 = f_cmp_r3;
    assign x_o50 = f_cmp_o2;
    assign x_v50 = f_cmp_r2;
    assign x_o51 = f_cmp_o1;
    assign x_v51 = f_cmp_r1;
    assign x_o52 = f_cmp_o0;
    assign x_v52 = f_cmp_r0;
    assign x_o10 = ck0_reg;
    assign x_v10 = f_clk0;
    assign x_v1 = f_beat;
    assign pins_out = _9848;
    assign pins_oe = _6632;
    assign uo_on = _6359;
    assign uo_val = _6354;
    assign st_running = _6133;
    assign st_in_entry = _6129;
    assign st_cur_loc = _6122;
    assign st_accepting = _6121;
    assign st_taken = _4722;
    assign st_taken_edge = _4766;
    assign st_viol = _4751;
    assign st_viol_kind = _4761;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _4365;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _6024;
    assign st_rx_empty = _5906;
    assign st_vlog_data = _5904;
    assign st_vlog_empty = _5171;
    assign st_cov_rdata = _5181;
    assign st_irq = _5177;
    assign st_halted_viol = _135;
    assign st_rx_overflow = _5119;
    assign st_vlog_overflow = _5100;
    assign st_cov_overrun = _5092;
    assign st_host_err = _5037;
    assign st_host_err_cause = _5042;
    assign st_lane_active = _4975;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _4970;
    assign st_tx_underrun = _4947;
    assign st_digest = _4755;
    assign st_trip = trip_r;
    assign st_drops = _4515;
    assign st_lane_status = _4348;
    assign st_pkt_busy = _389;
    assign st_pkt_rdata = _4171;
    assign st_pkt_cnt = _4165;
    assign st_cnt = _4164;
    assign st_crc = _4160;
    assign st_spec_locs = _2372;
    assign st_main_locs = _2221;
    assign st_base_b = _2216;
    assign st_main_b = _2224;
    assign st_trace_ptr = _2306;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _4152;
    assign st_tbl_late = _4145;
    assign st_tbl_drops = _4124;
    assign st_busy = _4118;
    assign st_running_b = _4117;
    assign st_halted_viol_b = _4112;
    assign st_accepting_b = _4111;
    assign st_in_entry_b = _4088;
    assign st_cur_loc_b = _4080;
    assign st_own_err = _4027;
    assign st_own_err_what = _4032;
    assign ram_rec_addr = _3294;
    assign ram_rec_re = _3281;
    assign ram_rec_we = _3271;
    assign ram_rec_wdata = _3253;
    assign ram_rec_bm = _2529;
    assign ram_cov_addr = _2315;
    assign ram_cov_re = _2303;
    assign ram_cov_we = _2298;
    assign ram_cov_wdata = _2282;

endmodule
