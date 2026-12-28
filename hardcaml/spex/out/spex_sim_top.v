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
    host_out_sel,
    host_cover_en,
    host_trace_en,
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
    host_rec_wdata,
    host_pkt_wdata,
    host_main_locs,
    host_rec_waddr,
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
    input [15:0] host_out_sel;
    input host_cover_en;
    input host_trace_en;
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
    input [7:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [6:0] host_main_locs;
    input [11:0] host_rec_waddr;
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

    wire [3:0] _3494;
    wire [2:0] _3523;
    wire [3:0] _3524;
    wire [2:0] _3521;
    wire [3:0] _3522;
    wire [3:0] _3525;
    wire [2:0] _3518;
    wire [3:0] _3519;
    wire [2:0] _3516;
    wire [3:0] _3517;
    wire [3:0] _3520;
    wire [3:0] _3526;
    wire [2:0] _3512;
    wire [3:0] _3513;
    wire [2:0] _3510;
    wire [3:0] _3511;
    wire [3:0] _3514;
    wire _3506;
    wire [3:0] _3508;
    wire _3503;
    wire [3:0] _3505;
    wire [3:0] _3509;
    wire [3:0] _3515;
    wire [3:0] _3527;
    wire _3499;
    wire [3:0] _3501;
    wire _3496;
    wire [3:0] _3498;
    wire [3:0] _3502;
    wire [3:0] _3528;
    wire [3:0] _3529;
    wire [3:0] _3531;
    wire [3:0] _1;
    reg [3:0] _3495;
    wire _3489;
    wire _3532;
    wire _3491;
    wire _3479;
    wire _3478;
    wire _3480;
    wire _3481;
    wire _3482;
    wire _3474;
    wire _3473;
    wire _3475;
    wire _3476;
    wire _3477;
    wire _3483;
    wire _3484;
    wire _3470;
    wire _3471;
    wire _3472;
    wire _3485;
    wire _3367;
    wire _3366;
    wire _3368;
    wire _3369;
    wire _3370;
    wire _3371;
    wire _3362;
    wire _3363;
    wire _3364;
    wire _3365;
    wire _3372;
    wire _3486;
    wire _3113;
    wire _3112;
    wire _3114;
    wire _3115;
    wire _3116;
    wire _3108;
    wire _3107;
    wire _3109;
    wire _3110;
    wire _3111;
    wire _3117;
    wire _3118;
    wire _3104;
    wire _3105;
    wire _3106;
    wire _3119;
    wire _3001;
    wire _3000;
    wire _3002;
    wire _3003;
    wire _3004;
    wire _3005;
    wire _2996;
    wire _2997;
    wire _2998;
    wire _2999;
    wire _3006;
    wire _3120;
    wire _2748;
    wire [1:0] _2636;
    wire _2637;
    wire _2635;
    wire _2638;
    wire _2639;
    wire _2640;
    wire _2722;
    wire _2743;
    wire _2749;
    wire _2617;
    wire _2618;
    wire _2619;
    wire _2620;
    wire _2621;
    wire [2:0] _2614;
    wire _2615;
    wire _2616;
    wire _2622;
    wire _2607;
    wire _2608;
    wire _2609;
    wire _2610;
    wire _2611;
    wire [2:0] _2604;
    wire _2605;
    wire _2606;
    wire _2612;
    wire _2598;
    wire _2599;
    wire _2600;
    wire _2601;
    wire _2602;
    wire _2596;
    wire _2597;
    wire _2603;
    wire _2613;
    wire _2623;
    wire _2750;
    wire _3121;
    wire _2585;
    wire _2586;
    wire _2587;
    wire _2588;
    wire _2589;
    wire _2583;
    wire _2584;
    wire _2590;
    wire _2575;
    wire _2576;
    wire _2577;
    wire _2578;
    wire _2579;
    wire _2573;
    wire _2574;
    wire _2580;
    wire _2566;
    wire _2567;
    wire _2568;
    wire _2569;
    wire _2570;
    wire _2564;
    wire _2565;
    wire _2571;
    wire _2581;
    wire _2591;
    wire _2557;
    wire _2558;
    wire _2559;
    wire _2560;
    wire _2561;
    wire _2551;
    wire _2552;
    wire _2553;
    wire _2554;
    wire _2555;
    wire _2549;
    wire _2550;
    wire _2556;
    wire _2562;
    wire _2592;
    wire [1:0] _2544;
    wire _2545;
    wire _2546;
    wire _2542;
    wire _2543;
    wire _2547;
    wire _2593;
    wire _2517;
    wire _2515;
    wire _2498;
    wire _2516;
    wire _2518;
    wire [7:0] _2482;
    wire [7:0] _2480;
    wire [7:0] _2311;
    wire [7:0] _2481;
    wire _2483;
    wire _2484;
    wire _2082;
    wire _2485;
    wire _2519;
    wire _2594;
    wire _3122;
    wire _3487;
    wire _3492;
    wire _3533;
    wire _3535;
    wire _3;
    reg _3490;
    wire [5:0] _3542;
    wire [1:0] _3536;
    wire [3:0] _3537;
    wire [5:0] _3538;
    wire [5:0] _3543;
    wire [1:0] _3550;
    wire _3552;
    wire [1:0] _3547;
    wire _3549;
    wire _3553;
    wire _3554;
    wire [127:0] _3574;
    wire [127:0] _3570;
    wire [127:0] _3566;
    wire [127:0] _3562;
    wire [511:0] _3575;
    wire _3576;
    wire [1:0] _3556;
    wire [1:0] _3555;
    wire _3557;
    wire _3558;
    wire _3577;
    wire _3578;
    wire [1:0] _3580;
    wire [1:0] _3579;
    wire _3581;
    wire _3582;
    wire _3583;
    wire _3591;
    wire [3:0] _3754;
    wire [3:0] _3755;
    wire [3:0] _3750;
    wire _3751;
    wire _3752;
    wire _3753;
    wire [3:0] _3756;
    wire [3:0] _3758;
    wire [3:0] _11;
    reg [3:0] _3749;
    wire _3745;
    wire f_tb_lost;
    wire _3765;
    wire _2738;
    wire _2739;
    wire _2735;
    wire [2:0] _2731;
    wire _2733;
    wire _2736;
    wire _2740;
    wire _2728;
    wire _2729;
    wire [2:0] _2724;
    wire _2726;
    wire _2730;
    wire _2741;
    wire _2723;
    wire _2742;
    wire f_cmp_tbl;
    wire _3759;
    wire _3761;
    wire _3766;
    wire _3767;
    wire _3772;
    wire _3774;
    wire _13;
    reg _3770;
    wire _3809;
    wire _3810;
    wire _3812;
    wire _15;
    reg _3807;
    wire [7:0] _3822;
    wire [23:0] _3823;
    wire [7:0] _3850;
    wire [7:0] _26;
    reg [7:0] _3829;
    wire [2:0] _3926;
    wire [2:0] _3896;
    wire [2:0] _3897;
    wire [2:0] _3927;
    wire [2:0] _3929;
    wire [2:0] _3931;
    wire [2:0] _29;
    reg [2:0] _3893;
    wire [7:0] _4005;
    wire [2:0] _3998;
    wire [2:0] _3968;
    wire [2:0] _3969;
    wire [2:0] _3999;
    wire [2:0] _4001;
    wire [2:0] _4003;
    wire [2:0] _30;
    reg [2:0] _3965;
    wire [7:0] _4004;
    wire [15:0] _4006;
    wire [7:0] _4046;
    wire [7:0] _4047;
    wire [7:0] _4042;
    wire _4043;
    wire _4044;
    wire _4035;
    wire _4032;
    wire _4033;
    wire _4029;
    wire _4026;
    wire _4027;
    wire _4028;
    wire _4030;
    wire _4034;
    wire _4036;
    wire _4025;
    wire _4037;
    wire _4038;
    wire _4045;
    wire [7:0] _4048;
    wire [7:0] _4050;
    wire [7:0] _32;
    reg [7:0] _4041;
    wire [7:0] _4098;
    wire _4094;
    wire _4095;
    wire _4086;
    wire _4083;
    wire _4084;
    wire _4080;
    wire _4077;
    wire _4078;
    wire _4079;
    wire _4081;
    wire _4085;
    wire _4087;
    wire _4024;
    wire _4075;
    wire _4076;
    wire _4088;
    wire _4089;
    wire _4096;
    wire [7:0] _4099;
    wire [7:0] _4101;
    wire [7:0] _33;
    reg [7:0] _4092;
    wire [7:0] _4128;
    wire _4124;
    wire _4125;
    wire _4118;
    wire _4119;
    wire _4126;
    wire [7:0] _4129;
    wire [7:0] _4131;
    wire [7:0] _34;
    reg [7:0] _4122;
    wire [7:0] _4143;
    wire _4139;
    wire _4140;
    wire _4141;
    wire [7:0] _4144;
    wire [7:0] _4146;
    wire [7:0] _35;
    reg [7:0] _4137;
    wire [7:0] _4200;
    wire _4196;
    wire _4197;
    wire _4191;
    wire _4198;
    wire [7:0] _4201;
    wire _37;
    wire [7:0] _4203;
    wire [7:0] _38;
    reg [7:0] _4194;
    wire [39:0] _4204;
    wire _4397;
    wire _4398;
    wire _4395;
    wire _4399;
    reg [7:0] _4389;
    wire [7:0] _4380;
    wire [7:0] _4381;
    wire [7:0] _4382;
    reg [7:0] _4385;
    wire [7:0] _4367;
    wire [7:0] _40;
    wire [7:0] _4368;
    reg [7:0] _4371;
    wire [7:0] _4386;
    wire [7:0] _4390;
    wire _4392;
    wire _4393;
    wire _4364;
    wire _4365;
    wire _4361;
    wire _4362;
    wire _4366;
    wire _4357;
    wire [4:0] _4355;
    wire _4356;
    wire _4358;
    wire _4354;
    wire _4359;
    wire [3:0] f_trip_now;
    wire [3:0] _4401;
    wire [3:0] _4403;
    wire [3:0] _41;
    reg [3:0] trip_r;
    wire [31:0] _4443;
    wire [31:0] _4621;
    wire _4619;
    wire [31:0] _4622;
    wire _4611;
    wire [31:0] _4614;
    wire _4603;
    wire [31:0] _4606;
    wire _4595;
    wire [31:0] _4598;
    wire _4587;
    wire [31:0] _4590;
    wire _4579;
    wire [31:0] _4582;
    wire _4571;
    wire [31:0] _4574;
    wire _4563;
    wire [31:0] _4566;
    wire _4555;
    wire [31:0] _4558;
    wire _4547;
    wire [31:0] _4550;
    wire _4539;
    wire [31:0] _4542;
    wire _4531;
    wire [31:0] _4534;
    wire _4523;
    wire [31:0] _4526;
    wire _4515;
    wire [31:0] _4518;
    wire _4507;
    wire [31:0] _4510;
    wire _4499;
    wire [31:0] _4502;
    wire _4491;
    wire [31:0] _4494;
    wire _4483;
    wire [31:0] _4486;
    wire _4475;
    wire [31:0] _4478;
    wire _4467;
    wire [31:0] _4470;
    wire [11:0] _4461;
    wire [7:0] _4459;
    wire [5:0] _4458;
    wire [1:0] _4456;
    wire [1:0] _4457;
    wire [19:0] _4460;
    wire [31:0] _4462;
    wire [31:0] _4463;
    wire [30:0] _4464;
    wire [31:0] _4466;
    wire [31:0] _4471;
    wire [30:0] _4472;
    wire [31:0] _4474;
    wire [31:0] _4479;
    wire [30:0] _4480;
    wire [31:0] _4482;
    wire [31:0] _4487;
    wire [30:0] _4488;
    wire [31:0] _4490;
    wire [31:0] _4495;
    wire [30:0] _4496;
    wire [31:0] _4498;
    wire [31:0] _4503;
    wire [30:0] _4504;
    wire [31:0] _4506;
    wire [31:0] _4511;
    wire [30:0] _4512;
    wire [31:0] _4514;
    wire [31:0] _4519;
    wire [30:0] _4520;
    wire [31:0] _4522;
    wire [31:0] _4527;
    wire [30:0] _4528;
    wire [31:0] _4530;
    wire [31:0] _4535;
    wire [30:0] _4536;
    wire [31:0] _4538;
    wire [31:0] _4543;
    wire [30:0] _4544;
    wire [31:0] _4546;
    wire [31:0] _4551;
    wire [30:0] _4552;
    wire [31:0] _4554;
    wire [31:0] _4559;
    wire [30:0] _4560;
    wire [31:0] _4562;
    wire [31:0] _4567;
    wire [30:0] _4568;
    wire [31:0] _4570;
    wire [31:0] _4575;
    wire [30:0] _4576;
    wire [31:0] _4578;
    wire [31:0] _4583;
    wire [30:0] _4584;
    wire [31:0] _4586;
    wire [31:0] _4591;
    wire [30:0] _4592;
    wire [31:0] _4594;
    wire [31:0] _4599;
    wire [30:0] _4600;
    wire [31:0] _4602;
    wire [31:0] _4607;
    wire [30:0] _4608;
    wire [31:0] _4610;
    wire [31:0] _4615;
    wire [30:0] _4616;
    wire [31:0] _4618;
    wire [31:0] _4623;
    wire _4441;
    wire [31:0] _4624;
    reg _4406;
    wire _4407;
    wire [31:0] _4626;
    wire [31:0] _43;
    reg [31:0] _4444;
    wire _3349;
    wire _3361;
    wire _2983;
    wire _2995;
    wire _4632;
    wire _4631;
    wire _4633;
    wire _4638;
    wire _4640;
    wire _45;
    reg _4636;
    wire _4656;
    wire _4661;
    wire _4663;
    wire _47;
    reg _4659;
    wire [1:0] _4664;
    wire [2:0] _4743;
    wire [2:0] _4745;
    wire [2:0] _52;
    reg [2:0] _4742;
    wire _4738;
    wire [2:0] _4728;
    wire [2:0] _4725;
    wire [2:0] _4729;
    wire [2:0] _4721;
    wire [2:0] _4722;
    wire [2:0] _4730;
    wire _4708;
    wire _4704;
    wire _4705;
    wire _4706;
    wire _4707;
    wire _4709;
    wire _4715;
    wire _4697;
    wire _4698;
    wire _4696;
    wire _4699;
    wire _4700;
    wire _4701;
    wire _4693;
    wire _4694;
    wire [1:0] _55;
    wire _4691;
    wire _4692;
    wire _4695;
    wire _4702;
    wire _4684;
    wire _4688;
    wire _4680;
    wire _4681;
    wire _4676;
    wire _4682;
    wire _4674;
    wire _57;
    wire _4673;
    wire _4675;
    wire _4683;
    wire _4689;
    wire _4671;
    wire _59;
    wire _61;
    wire _4665;
    wire _4666;
    wire _4667;
    wire _4668;
    wire _4669;
    wire _4670;
    wire _4672;
    wire _4690;
    wire _4703;
    wire _4716;
    wire [2:0] _4731;
    wire _4733;
    wire _4734;
    wire _4739;
    wire _4747;
    wire _63;
    wire _4749;
    wire _64;
    reg _4737;
    wire _4757;
    wire _4189;
    wire _4188;
    wire _4190;
    wire _4186;
    wire f_cov_drop;
    wire _4750;
    wire _4755;
    wire _4758;
    wire _66;
    reg _4753;
    wire _4765;
    wire _4134;
    wire _4763;
    wire _4766;
    wire _68;
    reg _4761;
    wire _4805;
    wire _4779;
    wire f_pkt_drop1;
    wire _70;
    wire _4790;
    wire f_pkt_drop0;
    wire _71;
    wire _4797;
    wire _4795;
    wire _4116;
    wire _4109;
    wire _4117;
    wire _4073;
    wire _4069;
    wire _4074;
    wire _4792;
    wire _72;
    wire _4793;
    wire _4794;
    wire _4796;
    wire _4798;
    wire _4803;
    wire _4806;
    wire _73;
    reg _4801;
    wire _4817;
    wire _4807;
    wire _4808;
    wire _4813;
    wire _77;
    wire _4815;
    wire _4818;
    wire _78;
    reg _4811;
    wire _4857;
    wire _4840;
    wire _4828;
    wire _4830;
    wire _4826;
    wire _4832;
    wire _4833;
    wire _4834;
    reg _4821;
    wire _79;
    wire _4822;
    wire _80;
    wire _4824;
    wire _4835;
    wire _4837;
    wire _81;
    reg _4841;
    wire _82;
    wire _4854;
    wire [4:0] _84;
    wire _4848;
    wire _4849;
    wire _86;
    wire _4850;
    wire [4:0] _4844;
    wire [4:0] _4842;
    wire [4:0] _88;
    wire _4843;
    wire [4:0] _4845;
    wire _4846;
    wire _4847;
    wire _4851;
    wire _4855;
    wire _4856;
    wire _4858;
    wire _4859;
    wire _5030;
    wire _5028;
    wire _5027;
    wire _5029;
    wire _5031;
    wire _5019;
    wire _5017;
    wire _5015;
    wire _5013;
    wire _5011;
    wire _91;
    wire _5010;
    wire _5012;
    wire _5014;
    wire _5016;
    wire _5018;
    wire f_host_cov_we;
    wire _5021;
    wire _5022;
    wire [23:0] _4861;
    wire [23:0] _4864;
    wire [23:0] _4865;
    wire [23:0] _92;
    reg [23:0] _4862;
    wire [31:0] _5008;
    wire [11:0] _5002;
    wire _4999;
    wire _5000;
    wire [11:0] _5001;
    wire _5003;
    wire [11:0] _5004;
    wire [11:0] _5005;
    wire [11:0] _4914;
    wire [11:0] _4911;
    wire [12:0] _4908;
    wire [8:0] _4905;
    wire [12:0] _4906;
    wire [12:0] _4907;
    wire [3:0] _4874;
    wire [3:0] _4875;
    wire [3:0] _93;
    reg [3:0] _4902;
    wire [12:0] _4903;
    wire [12:0] _4886;
    wire [12:0] _4884;
    wire [12:0] _4883;
    wire [15:0] _4876;
    wire _4882;
    wire [12:0] _4885;
    wire [12:0] _4887;
    wire [12:0] _94;
    reg [12:0] _4898;
    wire _4904;
    wire [12:0] _4909;
    wire [12:0] _4895;
    wire _4910;
    wire [11:0] _4913;
    wire _4890;
    wire [15:0] _4888;
    wire _4889;
    wire _4891;
    wire _95;
    reg _4894;
    wire [11:0] _4915;
    wire [11:0] _96;
    reg [11:0] _4992;
    wire [11:0] _4918;
    wire [15:0] _4916;
    wire _4917;
    wire [11:0] _4920;
    wire [11:0] _97;
    reg [11:0] _4989;
    wire _4993;
    wire _4994;
    wire [11:0] _4995;
    wire [11:0] _4986;
    wire _4996;
    wire [11:0] _4997;
    wire _4985;
    wire [11:0] _4998;
    wire [7:0] _4981;
    wire _98;
    reg f_s2_two;
    wire [1:0] _4977;
    wire [6:0] _4971;
    wire [8:0] _4978;
    wire [7:0] _4969;
    wire [8:0] _4970;
    wire [8:0] _4979;
    wire _4980;
    wire [7:0] _4983;
    wire [31:0] _5006;
    wire [31:0] _100;
    wire [31:0] _5007;
    wire [31:0] _5009;
    reg [31:0] _5023[0:255];
    wire [7:0] _101;
    reg [7:0] _4967;
    wire [7:0] _102;
    reg [7:0] f_s2_addr;
    wire [7:0] _104;
    wire [7:0] _4960;
    wire _4936;
    wire _4932;
    wire _4933;
    wire _4181;
    wire _4184;
    wire _106;
    wire _4178;
    wire [25:0] _4872;
    wire _4867;
    wire [1:0] _4868;
    wire [3:0] _4869;
    reg [3:0] _4866;
    wire [3:0] _4870;
    wire _4927;
    wire [12:0] _4923;
    wire _4878;
    wire [1:0] _4879;
    reg [1:0] _4877;
    wire [1:0] _4880;
    reg [15:0] _4881;
    wire _4922;
    wire [12:0] _4925;
    wire [25:0] _4928;
    wire [25:0] _4929;
    wire [25:0] _107;
    reg [25:0] f_wt_d;
    wire [7:0] _4930;
    wire _4182;
    wire _4183;
    wire [7:0] _4931;
    wire [7:0] _108;
    reg [7:0] f_s1_addr;
    wire _4165;
    wire _4166;
    wire _4156;
    wire _4155;
    wire _4157;
    wire [6:0] _4164;
    wire [7:0] f_cov_addr;
    wire _4171;
    wire _4154;
    wire _4172;
    wire _4173;
    wire _4174;
    wire _4179;
    wire _4180;
    wire _4185;
    wire _4934;
    wire _109;
    reg f_wt_v;
    wire _4149;
    wire _4147;
    wire _4148;
    wire f_cov_fire;
    wire _4935;
    wire _4937;
    wire _110;
    reg f_s1_v;
    wire _111;
    reg f_s2_v;
    wire [7:0] _4964;
    wire _113;
    wire [7:0] _4939;
    wire [7:0] _4940;
    wire [7:0] _4942;
    wire [7:0] _114;
    reg [7:0] _3815;
    wire _4944;
    wire _4946;
    wire _4947;
    wire _4949;
    wire _115;
    reg tr_full;
    wire _3802;
    wire _3803;
    wire [23:0] _3795;
    wire [23:0] _4952;
    wire [23:0] _4951;
    wire [23:0] _4953;
    wire [23:0] _4954;
    wire [23:0] _116;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _3796;
    wire [7:0] _118;
    wire [7:0] _3785;
    wire [7:0] _3786;
    wire _3788;
    wire _3789;
    wire _3783;
    wire _3784;
    wire _3790;
    wire _4956;
    wire _4958;
    wire _119;
    reg f_tr_first;
    wire _3791;
    wire _3797;
    wire _3778;
    wire _4959;
    wire _120;
    reg f_tr_on;
    wire _3779;
    wire _3798;
    wire _3804;
    wire _121;
    reg f_tw_v;
    wire [7:0] _4968;
    wire [31:0] _5024;
    reg [31:0] _5032;
    wire [31:0] _122;
    wire _5033;
    wire _5034;
    wire [31:0] _5036;
    wire _5756;
    wire _5757;
    wire [47:0] _5754;
    reg [47:0] _5758;
    wire _5750;
    wire _5751;
    reg [47:0] _5752;
    wire _5744;
    wire _5745;
    reg [47:0] _5746;
    wire [1:0] _5043;
    wire [1:0] _5044;
    wire [1:0] _125;
    reg [1:0] _5041;
    wire _5738;
    wire _5739;
    wire [30:0] _5712;
    wire [4:0] _5708;
    wire [26:0] _5052;
    wire [26:0] _5054;
    wire [26:0] _5055;
    wire [4:0] _5049;
    wire [4:0] _5048;
    wire _5050;
    wire [26:0] _5056;
    wire [26:0] _126;
    reg [26:0] ts_hi_m1_n;
    wire [26:0] ts_hi_m1;
    wire [26:0] _5705;
    wire [4:0] _5702;
    reg [3:0] _5091;
    wire [3:0] _5083;
    wire [3:0] _5084;
    wire [3:0] _5079;
    wire [3:0] _5080;
    wire [3:0] _5081;
    wire [3:0] _5074;
    wire _5070;
    wire _5071;
    wire _5068;
    wire _5072;
    wire [3:0] _5075;
    wire _5065;
    wire _5066;
    wire _5063;
    wire _5062;
    wire _5064;
    wire _5067;
    wire [3:0] _5077;
    wire _5061;
    wire [3:0] _5078;
    wire _5059;
    wire [3:0] _5082;
    wire _5058;
    wire [3:0] _5085;
    wire [3:0] _127;
    reg [3:0] x_o46;
    wire [3:0] _5092;
    wire [3:0] x_v46;
    wire _5693;
    wire [3:0] _5695;
    reg [3:0] _5125;
    wire [3:0] _5117;
    wire [3:0] _5118;
    wire [3:0] _5113;
    wire [3:0] _5114;
    wire [3:0] _5115;
    wire [3:0] _5108;
    wire _5104;
    wire _5105;
    wire _5102;
    wire _5106;
    wire [3:0] _5109;
    wire _5099;
    wire _5100;
    wire _5097;
    wire _5096;
    wire _5098;
    wire _5101;
    wire [3:0] _5111;
    wire _5095;
    wire [3:0] _5112;
    wire _5094;
    wire [3:0] _5116;
    wire _5093;
    wire [3:0] _5119;
    wire [3:0] _129;
    reg [3:0] x_o45;
    wire [3:0] _5126;
    wire [3:0] x_v45;
    wire _5690;
    wire [3:0] _5692;
    wire [3:0] _5696;
    reg [3:0] _5159;
    wire [3:0] _5151;
    wire [3:0] _5152;
    wire [3:0] _5147;
    wire [3:0] _5148;
    wire [3:0] _5149;
    wire [3:0] _5142;
    wire _5138;
    wire _5139;
    wire _5136;
    wire _5140;
    wire [3:0] _5143;
    wire _5133;
    wire _5134;
    wire _5131;
    wire _5130;
    wire _5132;
    wire _5135;
    wire [3:0] _5145;
    wire _5129;
    wire [3:0] _5146;
    wire _5128;
    wire [3:0] _5150;
    wire _5127;
    wire [3:0] _5153;
    wire [3:0] _131;
    reg [3:0] x_o44;
    wire [3:0] _5160;
    wire [3:0] x_v44;
    wire _5686;
    wire [3:0] _5688;
    reg [3:0] _5193;
    wire [3:0] _5185;
    wire [3:0] _5186;
    wire [3:0] _5181;
    wire [3:0] _5182;
    wire [3:0] _5183;
    wire [3:0] _5176;
    wire _5172;
    wire _5173;
    wire _5170;
    wire _5174;
    wire [3:0] _5177;
    wire _5167;
    wire _5168;
    wire _5165;
    wire _5164;
    wire _5166;
    wire _5169;
    wire [3:0] _5179;
    wire _5163;
    wire [3:0] _5180;
    wire _5162;
    wire [3:0] _5184;
    wire _5161;
    wire [3:0] _5187;
    wire [3:0] _133;
    reg [3:0] x_o43;
    wire [3:0] _5194;
    wire [3:0] x_v43;
    wire _5683;
    wire [3:0] _5685;
    wire [3:0] _5689;
    wire [3:0] _5697;
    reg [3:0] _5227;
    wire [3:0] _5219;
    wire [3:0] _5220;
    wire [3:0] _5215;
    wire [3:0] _5216;
    wire [3:0] _5217;
    wire [3:0] _5210;
    wire _5206;
    wire _5207;
    wire _5204;
    wire _5208;
    wire [3:0] _5211;
    wire _5201;
    wire _5202;
    wire _5199;
    wire _5198;
    wire _5200;
    wire _5203;
    wire [3:0] _5213;
    wire _5197;
    wire [3:0] _5214;
    wire _5196;
    wire [3:0] _5218;
    wire _5195;
    wire [3:0] _5221;
    wire [3:0] _135;
    reg [3:0] x_o42;
    wire [3:0] _5228;
    wire [3:0] x_v42;
    wire _5678;
    wire [3:0] _5680;
    reg [3:0] _5261;
    wire [3:0] _5253;
    wire [3:0] _5254;
    wire [3:0] _5249;
    wire [3:0] _5250;
    wire [3:0] _5251;
    wire [3:0] _5244;
    wire _5240;
    wire _5241;
    wire _5238;
    wire _5242;
    wire [3:0] _5245;
    wire _5235;
    wire _5236;
    wire _5233;
    wire _5232;
    wire _5234;
    wire _5237;
    wire [3:0] _5247;
    wire _5231;
    wire [3:0] _5248;
    wire _5230;
    wire [3:0] _5252;
    wire _5229;
    wire [3:0] _5255;
    wire [3:0] _137;
    reg [3:0] x_o41;
    wire [3:0] _5262;
    wire [3:0] x_v41;
    wire _5675;
    wire [3:0] _5677;
    wire [3:0] _5681;
    reg [3:0] _5295;
    wire [3:0] _5287;
    wire [3:0] _5288;
    wire [3:0] _5283;
    wire [3:0] _5284;
    wire [3:0] _5285;
    wire [3:0] _5278;
    wire _5274;
    wire _5275;
    wire _5272;
    wire _5276;
    wire [3:0] _5279;
    wire _5269;
    wire _5270;
    wire _5267;
    wire _5266;
    wire _5268;
    wire _5271;
    wire [3:0] _5281;
    wire _5265;
    wire [3:0] _5282;
    wire _5264;
    wire [3:0] _5286;
    wire _5263;
    wire [3:0] _5289;
    wire [3:0] _139;
    reg [3:0] x_o40;
    wire [3:0] _5296;
    wire [3:0] x_v40;
    wire _5671;
    wire [3:0] _5673;
    reg [3:0] _5329;
    wire [3:0] _5321;
    wire [3:0] _5322;
    wire [3:0] _5317;
    wire [3:0] _5318;
    wire [3:0] _5319;
    wire [3:0] _5312;
    wire _5308;
    wire _5309;
    wire _5306;
    wire _5310;
    wire [3:0] _5313;
    wire _5303;
    wire _5304;
    wire _5301;
    wire _5300;
    wire _5302;
    wire _5305;
    wire [3:0] _5315;
    wire _5299;
    wire [3:0] _5316;
    wire _5298;
    wire [3:0] _5320;
    wire _5297;
    wire [3:0] _5323;
    wire [3:0] _141;
    reg [3:0] x_o39;
    wire [3:0] _5330;
    wire [3:0] x_v39;
    wire _5668;
    wire [3:0] _5670;
    wire [3:0] _5674;
    wire [3:0] _5682;
    wire [3:0] _5698;
    wire _5663;
    wire _5662;
    wire _5664;
    wire _5660;
    wire _5659;
    wire _5661;
    wire _5665;
    wire _5656;
    wire _5655;
    wire _5657;
    wire _5653;
    wire _5652;
    wire _5654;
    wire _5658;
    wire _5666;
    wire [3:0] _5699;
    reg [3:0] _5362;
    wire [3:0] _5354;
    wire [3:0] _5355;
    wire [3:0] _5350;
    wire [3:0] _5351;
    wire [3:0] _5352;
    wire [3:0] _5344;
    wire _5340;
    wire _5341;
    wire _5338;
    wire _5342;
    wire [3:0] _5345;
    wire _5335;
    wire _5336;
    wire _5334;
    wire _5337;
    wire [3:0] _5347;
    wire _5333;
    wire [3:0] _5348;
    wire _5332;
    wire [3:0] _5353;
    wire _5331;
    wire [3:0] _5356;
    wire [3:0] _143;
    reg [3:0] x_o29;
    wire [3:0] _5363;
    wire [3:0] f_age0;
    wire [3:0] x_v29;
    wire _5641;
    wire _5640;
    wire _5642;
    wire [3:0] _5644;
    reg [3:0] _5395;
    wire [3:0] _5387;
    wire [3:0] _5388;
    wire [3:0] _5383;
    wire [3:0] _5384;
    wire [3:0] _5385;
    wire [3:0] _5377;
    wire _5373;
    wire _5374;
    wire _5371;
    wire _5375;
    wire [3:0] _5378;
    wire _5368;
    wire _5369;
    wire _5367;
    wire _5370;
    wire [3:0] _5380;
    wire _5366;
    wire [3:0] _5381;
    wire _5365;
    wire [3:0] _5386;
    wire _5364;
    wire [3:0] _5389;
    wire [3:0] _145;
    reg [3:0] x_o28;
    wire [3:0] _5396;
    wire [3:0] f_age1;
    wire [3:0] x_v28;
    wire _5636;
    wire _5635;
    wire _5637;
    wire [3:0] _5639;
    wire _5645;
    wire [3:0] _5646;
    reg [3:0] _5428;
    wire [3:0] _5420;
    wire [3:0] _5421;
    wire [3:0] _5416;
    wire [3:0] _5417;
    wire [3:0] _5418;
    wire [3:0] _5410;
    wire _5406;
    wire _5407;
    wire _5404;
    wire _5408;
    wire [3:0] _5411;
    wire _5401;
    wire _5402;
    wire _5400;
    wire _5403;
    wire [3:0] _5413;
    wire _5399;
    wire [3:0] _5414;
    wire _5398;
    wire [3:0] _5419;
    wire _5397;
    wire [3:0] _5422;
    wire [3:0] _147;
    reg [3:0] x_o27;
    wire [3:0] _5429;
    wire [3:0] f_age2;
    wire [3:0] x_v27;
    wire _5629;
    wire _5628;
    wire _5630;
    wire [3:0] _5632;
    reg [3:0] _5461;
    wire [3:0] _5453;
    wire [3:0] _5454;
    wire [3:0] _5449;
    wire [3:0] _5450;
    wire [3:0] _5451;
    wire [3:0] _5443;
    wire _5439;
    wire _5440;
    wire _5437;
    wire _5441;
    wire [3:0] _5444;
    wire _5434;
    wire _5435;
    wire _5433;
    wire _5436;
    wire [3:0] _5446;
    wire _5432;
    wire [3:0] _5447;
    wire _5431;
    wire [3:0] _5452;
    wire _5430;
    wire [3:0] _5455;
    wire [3:0] _149;
    reg [3:0] x_o26;
    wire [3:0] _5462;
    wire [3:0] f_age3;
    wire [3:0] x_v26;
    wire _5624;
    wire _5623;
    wire _5625;
    wire [3:0] _5627;
    wire _5633;
    wire [3:0] _5634;
    wire _5647;
    wire [3:0] _5648;
    reg [3:0] _5494;
    wire [3:0] _5486;
    wire [3:0] _5487;
    wire [3:0] _5482;
    wire [3:0] _5483;
    wire [3:0] _5484;
    wire [3:0] _5476;
    wire _5472;
    wire _5473;
    wire _5470;
    wire _5474;
    wire [3:0] _5477;
    wire _5467;
    wire _5468;
    wire _5466;
    wire _5469;
    wire [3:0] _5479;
    wire _5465;
    wire [3:0] _5480;
    wire _5464;
    wire [3:0] _5485;
    wire _5463;
    wire [3:0] _5488;
    wire [3:0] _151;
    reg [3:0] x_o25;
    wire [3:0] _5495;
    wire [3:0] f_age4;
    wire [3:0] x_v25;
    wire _5615;
    wire _5614;
    wire _5616;
    wire [3:0] _5618;
    reg [3:0] _5527;
    wire [3:0] _5519;
    wire [3:0] _5520;
    wire [3:0] _5515;
    wire [3:0] _5516;
    wire [3:0] _5517;
    wire [3:0] _5509;
    wire _5505;
    wire _5506;
    wire _5503;
    wire _5507;
    wire [3:0] _5510;
    wire _5500;
    wire _5501;
    wire _5499;
    wire _5502;
    wire [3:0] _5512;
    wire _5498;
    wire [3:0] _5513;
    wire _5497;
    wire [3:0] _5518;
    wire _5496;
    wire [3:0] _5521;
    wire [3:0] _153;
    reg [3:0] x_o24;
    wire [3:0] _5528;
    wire [3:0] f_age5;
    wire [3:0] x_v24;
    wire _5610;
    wire _5609;
    wire _5611;
    wire [3:0] _5613;
    wire _5619;
    wire [3:0] _5620;
    reg [3:0] _5560;
    wire [3:0] _5552;
    wire [3:0] _5553;
    wire [3:0] _5548;
    wire [3:0] _5549;
    wire [3:0] _5550;
    wire [3:0] _5542;
    wire _5538;
    wire _5539;
    wire _5536;
    wire _5540;
    wire [3:0] _5543;
    wire _5533;
    wire _5534;
    wire _5532;
    wire _5535;
    wire [3:0] _5545;
    wire _5531;
    wire [3:0] _5546;
    wire _5530;
    wire [3:0] _5551;
    wire _5529;
    wire [3:0] _5554;
    wire [3:0] _155;
    reg [3:0] x_o23;
    wire [3:0] _5561;
    wire [3:0] f_age6;
    wire [3:0] x_v23;
    wire _5603;
    wire _5602;
    wire _5604;
    wire [3:0] _5606;
    reg [3:0] _5593;
    wire [3:0] _5585;
    wire [3:0] _5586;
    wire [3:0] _5581;
    wire [3:0] _5582;
    wire [3:0] _5583;
    wire [3:0] _5575;
    wire _5571;
    wire _5572;
    wire _5569;
    wire _5573;
    wire [3:0] _5576;
    wire _5566;
    wire _5567;
    wire _5565;
    wire _5568;
    wire [3:0] _5578;
    wire _5564;
    wire [3:0] _5579;
    wire _5563;
    wire [3:0] _5584;
    wire _5562;
    wire [3:0] _5587;
    wire [3:0] _157;
    reg [3:0] x_o22;
    wire [3:0] _5594;
    wire [3:0] f_age7;
    wire [3:0] x_v22;
    wire _5598;
    wire _5597;
    wire _5599;
    wire [3:0] _5601;
    wire _5607;
    wire [3:0] _5608;
    wire _5621;
    wire [3:0] _5622;
    wire _5649;
    wire [3:0] _5650;
    wire [3:0] _5651;
    wire [3:0] _5700;
    wire [4:0] _5701;
    wire [4:0] _5703;
    wire [4:0] _5595;
    wire _5704;
    wire [26:0] _5707;
    wire [31:0] _5709;
    wire _5710;
    wire _5711;
    wire [47:0] _5713;
    reg [47:0] _5716;
    wire [47:0] _159;
    reg [47:0] _5740;
    wire [1:0] _5733;
    wire [2:0] _5723;
    wire [2:0] _5721;
    wire [2:0] _5724;
    wire _4133;
    wire _5037;
    wire _5038;
    wire _5719;
    wire [2:0] _5725;
    reg [2:0] _5728;
    wire [2:0] _160;
    wire _4853;
    wire _5717;
    wire _162;
    wire _5718;
    wire [1:0] _5734;
    wire [1:0] _163;
    reg [1:0] _5731;
    reg [47:0] _5759;
    wire _5876;
    wire _5877;
    reg [7:0] _5878;
    wire [3:0] _5869;
    wire _5870;
    wire _5871;
    reg [7:0] _5872;
    wire [3:0] _5863;
    wire _5864;
    wire _5865;
    reg [7:0] _5866;
    wire [3:0] _5857;
    wire _5858;
    wire _5859;
    reg [7:0] _5860;
    wire [3:0] _5851;
    wire _5852;
    wire _5853;
    reg [7:0] _5854;
    wire [3:0] _5845;
    wire _5846;
    wire _5847;
    reg [7:0] _5848;
    wire [3:0] _5839;
    wire _5840;
    wire _5841;
    reg [7:0] _5842;
    wire [3:0] _5833;
    wire _5834;
    wire _5835;
    reg [7:0] _5836;
    wire [3:0] _5827;
    wire _5828;
    wire _5829;
    reg [7:0] _5830;
    wire [3:0] _5821;
    wire _5822;
    wire _5823;
    reg [7:0] _5824;
    wire [3:0] _5815;
    wire _5816;
    wire _5817;
    reg [7:0] _5818;
    wire [3:0] _5809;
    wire _5810;
    wire _5811;
    reg [7:0] _5812;
    wire [3:0] _5803;
    wire _5804;
    wire _5805;
    reg [7:0] _5806;
    wire [3:0] _5797;
    wire _5798;
    wire _5799;
    reg [7:0] _5800;
    wire _5792;
    wire _5793;
    reg [7:0] _5794;
    wire [3:0] _5772;
    wire [3:0] _5773;
    wire [3:0] _5767;
    wire [3:0] _5768;
    wire [3:0] _5774;
    reg [3:0] _5777;
    wire [3:0] _166;
    wire _5786;
    wire _5787;
    reg [7:0] _5788;
    wire [3:0] _5781;
    wire [3:0] _5782;
    wire [3:0] _167;
    reg [3:0] _5771;
    reg [7:0] _5879;
    wire [31:0] _5880;
    wire [31:0] _5881;
    wire [31:0] _171;
    reg [31:0] ts_reg;
    wire [1:0] _4445;
    wire [1:0] _4447;
    reg [1:0] _4450;
    reg _4440;
    wire _5966;
    wire f_cmp_no;
    wire [1:0] _4451;
    wire [1:0] _4452;
    reg [1:0] _4455;
    wire _4408;
    reg _4411;
    wire [127:0] _5973;
    wire [127:0] _5972;
    wire [127:0] _5971;
    wire [127:0] _5970;
    wire [511:0] _5974;
    wire _5975;
    wire [1:0] _5967;
    wire _5969;
    wire _5976;
    wire [5:0] _5977;
    wire [1:0] _5981;
    wire _5983;
    wire [1:0] _5978;
    wire _5980;
    wire _5984;
    wire [1:0] _5985;
    wire _5987;
    wire _5988;
    wire [2:0] _6204;
    reg _6205;
    wire _6202;
    wire _6201;
    wire _6199;
    wire _6200;
    wire _6198;
    wire _6197;
    wire _6194;
    wire _6193;
    wire _6192;
    wire _6191;
    reg _6195;
    wire _6189;
    wire _6188;
    wire _6187;
    wire _6186;
    reg _6190;
    wire _6196;
    wire [2:0] _6185;
    reg _6203;
    wire [2:0] _6181;
    wire _6180;
    wire [3:0] _6182;
    wire [2:0] _6178;
    wire _6177;
    wire [3:0] _6179;
    wire [2:0] _6175;
    wire _6174;
    wire [3:0] _6176;
    wire [2:0] _6172;
    wire _6171;
    wire [3:0] _6173;
    reg [3:0] _6183;
    wire _6184;
    wire _6206;
    wire _6166;
    wire _6165;
    wire _6164;
    wire _6163;
    reg _6167;
    wire _6168;
    wire _6161;
    wire _6160;
    wire _6159;
    wire _6158;
    wire [1:0] _6157;
    reg _6162;
    wire _6156;
    wire _6169;
    wire _6170;
    wire _6207;
    wire _6155;
    wire _6208;
    wire [2:0] _6149;
    reg _6150;
    wire _6147;
    wire _6146;
    wire _6144;
    wire _6145;
    wire _6143;
    wire _6142;
    wire _6139;
    wire _6138;
    wire _6137;
    wire _6136;
    reg _6140;
    wire _6134;
    wire _6133;
    wire _6132;
    wire _6131;
    reg _6135;
    wire _6141;
    wire [2:0] _6130;
    reg _6148;
    wire [2:0] _6126;
    wire _6125;
    wire [3:0] _6127;
    wire [2:0] _6123;
    wire _6122;
    wire [3:0] _6124;
    wire [2:0] _6120;
    wire _6119;
    wire [3:0] _6121;
    wire [2:0] _6117;
    wire _6116;
    wire [3:0] _6118;
    reg [3:0] _6128;
    wire _6129;
    wire _6151;
    wire _6111;
    wire _6110;
    wire _6109;
    wire _6108;
    reg _6112;
    wire _6113;
    wire _6106;
    wire _6105;
    wire _6104;
    wire _6103;
    wire [1:0] _6102;
    reg _6107;
    wire _6101;
    wire _6114;
    wire _6115;
    wire _6152;
    wire _6100;
    wire _6153;
    wire [2:0] _6094;
    reg _6095;
    wire _6092;
    wire _6091;
    wire _6089;
    wire _6090;
    wire _6088;
    wire _6087;
    wire _6084;
    wire _6083;
    wire _6082;
    wire _6081;
    reg _6085;
    wire _6079;
    wire _6078;
    wire _6077;
    wire _6076;
    reg _6080;
    wire _6086;
    wire [2:0] _6075;
    reg _6093;
    wire [2:0] _6071;
    wire _6070;
    wire [3:0] _6072;
    wire [2:0] _6068;
    wire _6067;
    wire [3:0] _6069;
    wire [2:0] _6065;
    wire _6064;
    wire [3:0] _6066;
    wire [2:0] _6062;
    wire _6061;
    wire [3:0] _6063;
    reg [3:0] _6073;
    wire _6074;
    wire _6096;
    wire _6056;
    wire _6055;
    wire _6054;
    wire _6053;
    reg _6057;
    wire _6058;
    wire _6051;
    wire _6050;
    wire _6049;
    wire _6048;
    wire [1:0] _6047;
    reg _6052;
    wire _6046;
    wire _6059;
    wire _6060;
    wire _6097;
    wire _6045;
    wire _6098;
    wire [2:0] _6039;
    reg _6040;
    wire _6037;
    wire _6036;
    wire _6034;
    wire _6035;
    wire _6033;
    wire _6032;
    wire _6029;
    wire _6028;
    wire _6027;
    wire _6026;
    reg _6030;
    wire _6024;
    wire _6023;
    wire _6022;
    wire _6021;
    reg _6025;
    wire _6031;
    wire [2:0] _6020;
    reg _6038;
    wire [2:0] _6016;
    wire _6015;
    wire [3:0] _6017;
    wire [2:0] _6013;
    wire _6012;
    wire [3:0] _6014;
    wire [2:0] _6010;
    wire _6009;
    wire [3:0] _6011;
    wire [2:0] _6007;
    wire _6006;
    wire [3:0] _6008;
    reg [3:0] _6018;
    wire _6019;
    wire _6041;
    wire _6001;
    wire _6000;
    wire _5999;
    wire _5998;
    reg _6002;
    wire _6003;
    wire _5996;
    wire _5995;
    wire _5994;
    wire _5993;
    wire [1:0] _5992;
    reg _5997;
    wire _5991;
    wire _6004;
    wire _6005;
    wire _6042;
    wire _5990;
    wire _6043;
    wire [3:0] _6209;
    wire [3:0] _6154;
    wire _6213;
    wire [3:0] _6099;
    wire _6212;
    wire [3:0] _6044;
    wire _6211;
    wire [3:0] _5989;
    wire _6210;
    wire [3:0] _6214;
    wire [7:0] _6485;
    wire [7:0] _6486;
    wire [7:0] _4377;
    wire [7:0] _4378;
    wire _6469;
    wire [1:0] _6465;
    wire _6467;
    wire _6470;
    wire _6463;
    wire [1:0] _6459;
    wire _6461;
    wire _6464;
    wire _6457;
    wire [1:0] _6453;
    wire _6455;
    wire _6458;
    wire _6451;
    wire [1:0] _6447;
    wire _6449;
    wire _6452;
    wire _6445;
    wire [1:0] _6441;
    wire _6443;
    wire _6446;
    wire _6439;
    wire [1:0] _6435;
    wire _6437;
    wire _6440;
    wire _6433;
    wire [1:0] _6429;
    wire _6431;
    wire _6434;
    wire _6427;
    wire [1:0] _6423;
    wire _6425;
    wire _6428;
    wire [7:0] _6471;
    wire _6419;
    wire [1:0] _6415;
    wire _6417;
    wire _6420;
    wire _6413;
    wire [1:0] _6409;
    wire _6411;
    wire _6414;
    wire _6407;
    wire [1:0] _6403;
    wire _6405;
    wire _6408;
    wire _6401;
    wire [1:0] _6397;
    wire _6399;
    wire _6402;
    wire _6395;
    wire [1:0] _6391;
    wire _6393;
    wire _6396;
    wire _6389;
    wire [1:0] _6385;
    wire _6387;
    wire _6390;
    wire _6383;
    wire [1:0] _6379;
    wire _6381;
    wire _6384;
    wire _6377;
    wire [1:0] _6373;
    wire _6375;
    wire _6378;
    wire [7:0] _6421;
    wire _6370;
    wire [1:0] _6366;
    wire _6368;
    wire _6371;
    wire _6364;
    wire [1:0] _6360;
    wire _6362;
    wire _6365;
    wire _6358;
    wire [1:0] _6354;
    wire _6356;
    wire _6359;
    wire _6352;
    wire [1:0] _6348;
    wire _6350;
    wire _6353;
    wire _6346;
    wire [1:0] _6342;
    wire _6344;
    wire _6347;
    wire _6340;
    wire [1:0] _6336;
    wire _6338;
    wire _6341;
    wire _6334;
    wire [1:0] _6330;
    wire _6332;
    wire _6335;
    wire _6328;
    wire [1:0] _6324;
    wire _6326;
    wire _6329;
    wire [7:0] _6372;
    wire _6321;
    wire [1:0] _6317;
    wire _6319;
    wire _6322;
    wire _6315;
    wire [1:0] _6311;
    wire _6313;
    wire _6316;
    wire _6309;
    wire [1:0] _6305;
    wire _6307;
    wire _6310;
    wire _6303;
    wire [1:0] _6299;
    wire _6301;
    wire _6304;
    wire _6297;
    wire [1:0] _6293;
    wire _6295;
    wire _6298;
    wire _6291;
    wire [1:0] _6287;
    wire _6289;
    wire _6292;
    wire _6285;
    wire [1:0] _6281;
    wire _6283;
    wire _6286;
    wire _6279;
    wire [1:0] _6275;
    wire _6277;
    wire _6280;
    wire [7:0] _6323;
    wire _6272;
    wire [1:0] _6268;
    wire _6270;
    wire _6273;
    wire _6266;
    wire [1:0] _6262;
    wire _6264;
    wire _6267;
    wire _6260;
    wire [1:0] _6256;
    wire _6258;
    wire _6261;
    wire _6254;
    wire [1:0] _6250;
    wire _6252;
    wire _6255;
    wire _6248;
    wire [1:0] _6244;
    wire _6246;
    wire _6249;
    wire _6242;
    wire [1:0] _6238;
    wire _6240;
    wire _6243;
    wire _6236;
    wire [1:0] _6232;
    wire _6234;
    wire _6237;
    wire _6230;
    wire [1:0] _6226;
    wire _6228;
    wire _6231;
    wire [7:0] _6274;
    reg [7:0] _6422;
    wire [7:0] _6472;
    wire [7:0] _6473;
    wire [7:0] _6224;
    wire [7:0] _6225;
    wire [7:0] _6474;
    wire [7:0] _6476;
    wire _6217;
    reg [7:0] _6218;
    wire [7:0] _184;
    wire [7:0] _6219;
    wire [7:0] _185;
    wire [7:0] _6477;
    wire [7:0] _6479;
    wire [7:0] _6481;
    wire [7:0] _186;
    reg [7:0] _6484;
    wire [7:0] _187;
    wire [1:0] _4372;
    wire [3:0] _4373;
    wire [7:0] _4374;
    wire [7:0] _4375;
    wire [7:0] _4376;
    wire [7:0] f_poe;
    wire [7:0] _6487;
    wire [7:0] _190;
    wire [7:0] _9970;
    wire [2:0] _4346;
    reg _4347;
    wire _4344;
    wire _4343;
    wire _4341;
    wire _4342;
    wire _4340;
    wire _4339;
    wire _4338;
    wire [2:0] _4337;
    reg _4345;
    wire [2:0] _4334;
    wire _4333;
    wire [3:0] _4335;
    wire _4336;
    wire _4348;
    wire [2:0] _4330;
    reg _4331;
    wire _4328;
    wire _4327;
    wire _4325;
    wire _4326;
    wire _4324;
    wire _4323;
    wire _4322;
    wire [2:0] _4321;
    reg _4329;
    wire [2:0] _4318;
    wire _4317;
    wire [3:0] _4319;
    wire _4320;
    wire _4332;
    wire [2:0] _4314;
    reg _4315;
    wire _4312;
    wire _4311;
    wire _4309;
    wire _4310;
    wire _4308;
    wire _4307;
    wire _4306;
    wire [2:0] _4305;
    reg _4313;
    wire [2:0] _4302;
    wire _4301;
    wire [3:0] _4303;
    wire _4304;
    wire _4316;
    wire [2:0] _4298;
    reg _4299;
    wire _4296;
    wire _4295;
    wire _4293;
    wire _4294;
    wire _4292;
    wire _4291;
    wire _4290;
    wire [2:0] _4289;
    reg _4297;
    wire [2:0] _4286;
    wire _4285;
    wire [3:0] _4287;
    wire _4288;
    wire _4300;
    wire [2:0] _4282;
    reg _4283;
    wire _4280;
    wire _4279;
    wire _4277;
    wire _4278;
    wire _4276;
    wire _4275;
    wire _4274;
    wire [2:0] _4273;
    reg _4281;
    wire [2:0] _4270;
    wire _4269;
    wire [3:0] _4271;
    wire _4272;
    wire _4284;
    wire [2:0] _4266;
    reg _4267;
    wire _4264;
    wire _4263;
    wire _4261;
    wire _4262;
    wire _4260;
    wire _4259;
    wire _4258;
    wire [2:0] _4257;
    reg _4265;
    wire [2:0] _4254;
    wire _4253;
    wire [3:0] _4255;
    wire _4256;
    wire _4268;
    wire [2:0] _4250;
    reg _4251;
    wire _4248;
    wire _4247;
    wire _4245;
    wire _4246;
    wire _4244;
    wire _4243;
    wire _4242;
    wire [2:0] _4241;
    reg _4249;
    wire [2:0] _4238;
    wire _4237;
    wire [3:0] _4239;
    wire _4240;
    wire _4252;
    wire _6506;
    wire _192;
    wire _6504;
    wire _6505;
    wire _6507;
    wire _6509;
    wire _193;
    reg _4233;
    wire _195;
    wire f_lane1_ck;
    wire _6528;
    wire _197;
    wire _6526;
    wire _6527;
    wire _6529;
    wire _6531;
    wire _198;
    reg _4229;
    wire _200;
    wire f_lane0_ck;
    wire [2:0] _4226;
    reg _4235;
    wire _4224;
    wire _4223;
    wire _4221;
    wire _4222;
    wire _4220;
    wire _4219;
    wire [7:0] _4215;
    wire [7:0] _4216;
    wire [3:0] _9958;
    wire [7:0] _9960;
    wire [5:0] _9954;
    wire [7:0] _9956;
    wire [6:0] _9950;
    wire [7:0] _9952;
    wire _9949;
    wire [7:0] _9953;
    wire _9948;
    wire [7:0] _9957;
    wire _9947;
    wire [7:0] _9961;
    wire [7:0] _9962;
    wire [3:0] _2306;
    wire [7:0] _2308;
    wire [5:0] _2302;
    wire [7:0] _2304;
    wire [6:0] _2298;
    wire [7:0] _2300;
    wire [7:0] _2295;
    wire [7:0] _2294;
    reg [7:0] _2297;
    wire _2277;
    wire [7:0] _2301;
    wire _2276;
    wire [7:0] _2305;
    wire _2275;
    wire [7:0] _2309;
    wire _2262;
    wire f_a_tx_en;
    wire [7:0] _2310;
    wire [7:0] _6475;
    wire [7:0] _9945;
    wire [1:0] _9938;
    wire _9940;
    wire [1:0] _9935;
    wire _9937;
    wire [1:0] _9932;
    wire _9934;
    wire [1:0] _9929;
    wire _9931;
    wire [1:0] _9926;
    wire _9928;
    wire [1:0] _9923;
    wire _9925;
    wire [1:0] _9920;
    wire _9922;
    wire [1:0] _9917;
    wire _9919;
    wire [7:0] _9941;
    wire [1:0] _9912;
    wire _9914;
    wire [1:0] _9909;
    wire _9911;
    wire [1:0] _9906;
    wire _9908;
    wire [1:0] _9903;
    wire _9905;
    wire [1:0] _9900;
    wire _9902;
    wire [1:0] _9897;
    wire _9899;
    wire [1:0] _9894;
    wire _9896;
    wire [1:0] _9891;
    wire _9893;
    wire [7:0] _9915;
    wire [1:0] _9887;
    wire _9889;
    wire [1:0] _9884;
    wire _9886;
    wire [1:0] _9881;
    wire _9883;
    wire [1:0] _9878;
    wire _9880;
    wire [1:0] _9875;
    wire _9877;
    wire [1:0] _9872;
    wire _9874;
    wire [1:0] _9869;
    wire _9871;
    wire [1:0] _9866;
    wire _9868;
    wire [7:0] _9890;
    wire [1:0] _9862;
    wire _9864;
    wire [1:0] _9859;
    wire _9861;
    wire [1:0] _9856;
    wire _9858;
    wire [1:0] _9853;
    wire _9855;
    wire [1:0] _9850;
    wire _9852;
    wire [1:0] _9847;
    wire _9849;
    wire [1:0] _9844;
    wire _9846;
    wire [1:0] _9841;
    wire _9843;
    wire [7:0] _9865;
    wire [1:0] _9837;
    wire _9839;
    wire [1:0] _9834;
    wire _9836;
    wire [1:0] _9831;
    wire _9833;
    wire [1:0] _9828;
    wire _9830;
    wire [1:0] _9825;
    wire _9827;
    wire [1:0] _9822;
    wire _9824;
    wire [1:0] _9819;
    wire _9821;
    wire [1:0] _9816;
    wire _9818;
    wire [7:0] _9840;
    reg [7:0] _9916;
    wire [7:0] _9942;
    wire [7:0] _9943;
    wire [1:0] _2473;
    wire _2475;
    wire _2470;
    wire _2471;
    wire [3:0] _2468;
    wire _2469;
    wire _2472;
    wire _2476;
    wire [1:0] _2463;
    wire _2465;
    wire _2460;
    wire _2461;
    wire [3:0] _2458;
    wire _2459;
    wire _2462;
    wire _2466;
    wire [1:0] _2453;
    wire _2455;
    wire _2450;
    wire _2451;
    wire [3:0] _2448;
    wire _2449;
    wire _2452;
    wire _2456;
    wire [1:0] _2444;
    wire _2446;
    wire _2441;
    wire _2442;
    wire [3:0] _2439;
    wire _2440;
    wire _2443;
    wire _2447;
    wire _2457;
    wire _2467;
    wire _2477;
    wire [1:0] _2434;
    wire _2436;
    wire _2431;
    wire _2432;
    wire [3:0] _2429;
    wire _2430;
    wire _2433;
    wire _2437;
    wire [1:0] _2424;
    wire _2426;
    wire _2421;
    wire _2422;
    wire [3:0] _2419;
    wire _2420;
    wire _2423;
    wire _2427;
    wire [1:0] _2414;
    wire _2416;
    wire _2411;
    wire _2412;
    wire [3:0] _2409;
    wire _2410;
    wire _2413;
    wire _2417;
    wire [1:0] _2405;
    wire _2407;
    wire _2402;
    wire _2403;
    wire [3:0] _2400;
    wire _2401;
    wire _2404;
    wire _2408;
    wire _2418;
    wire _2428;
    wire _2438;
    wire [1:0] _2395;
    wire _2397;
    wire _2392;
    wire _2393;
    wire [3:0] _2390;
    wire _2391;
    wire _2394;
    wire _2398;
    wire [1:0] _2385;
    wire _2387;
    wire _2382;
    wire _2383;
    wire [3:0] _2380;
    wire _2381;
    wire _2384;
    wire _2388;
    wire [1:0] _2375;
    wire _2377;
    wire _2372;
    wire _2373;
    wire [3:0] _2370;
    wire _2371;
    wire _2374;
    wire _2378;
    wire [1:0] _2366;
    wire _2368;
    wire _2363;
    wire _2364;
    wire [3:0] _2361;
    wire _2362;
    wire _2365;
    wire _2369;
    wire _2379;
    wire _2389;
    wire _2399;
    wire [1:0] _2356;
    wire _2358;
    wire _2353;
    wire _2354;
    wire [3:0] _2351;
    wire _2352;
    wire _2355;
    wire _2359;
    wire [1:0] _2346;
    wire _2348;
    wire _2343;
    wire _2344;
    wire [3:0] _2341;
    wire _2342;
    wire _2345;
    wire _2349;
    wire [1:0] _2336;
    wire _2338;
    wire _2333;
    wire _2334;
    wire [3:0] _2331;
    wire _2332;
    wire _2335;
    wire _2339;
    wire [1:0] _2327;
    wire _2329;
    wire _2324;
    wire _2325;
    wire [15:0] _202;
    wire [3:0] _2322;
    wire _2323;
    wire _2326;
    wire _2330;
    wire _2340;
    wire _2350;
    wire _2360;
    wire [7:0] _2478;
    wire [1:0] _2315;
    wire [3:0] _2316;
    wire [7:0] _2317;
    wire [7:0] _2318;
    wire [1:0] _2312;
    wire [3:0] _2313;
    wire [7:0] _2314;
    wire [7:0] _2319;
    wire [7:0] _2320;
    wire [7:0] _2479;
    wire [1:0] _2256;
    wire _2258;
    wire _2259;
    wire [1:0] _2252;
    wire _2254;
    wire _2255;
    wire [1:0] _2248;
    wire _2250;
    wire _2251;
    wire [1:0] _2244;
    wire _2246;
    wire _2247;
    wire [1:0] _2240;
    wire _2242;
    wire _2243;
    wire [1:0] _2236;
    wire _2238;
    wire _2239;
    wire [1:0] _2232;
    wire _2234;
    wire _2235;
    wire [15:0] _2227;
    wire [1:0] _2228;
    wire _2230;
    wire _2231;
    wire [7:0] _2260;
    wire [1:0] _2221;
    wire _2223;
    wire _2224;
    wire [1:0] _2217;
    wire _2219;
    wire _2220;
    wire [1:0] _2213;
    wire _2215;
    wire _2216;
    wire [1:0] _2209;
    wire _2211;
    wire _2212;
    wire [1:0] _2205;
    wire _2207;
    wire _2208;
    wire [1:0] _2201;
    wire _2203;
    wire _2204;
    wire [1:0] _2197;
    wire _2199;
    wire _2200;
    wire [15:0] _2192;
    wire [1:0] _2193;
    wire _2195;
    wire _2196;
    wire [7:0] _2225;
    wire [1:0] _2187;
    wire _2189;
    wire _2190;
    wire [1:0] _2183;
    wire _2185;
    wire _2186;
    wire [1:0] _2179;
    wire _2181;
    wire _2182;
    wire [1:0] _2175;
    wire _2177;
    wire _2178;
    wire [1:0] _2171;
    wire _2173;
    wire _2174;
    wire [1:0] _2167;
    wire _2169;
    wire _2170;
    wire [1:0] _2163;
    wire _2165;
    wire _2166;
    wire [15:0] _2158;
    wire [1:0] _2159;
    wire _2161;
    wire _2162;
    wire [7:0] _2191;
    wire [1:0] _2153;
    wire _2155;
    wire _2156;
    wire [1:0] _2149;
    wire _2151;
    wire _2152;
    wire [1:0] _2145;
    wire _2147;
    wire _2148;
    wire [1:0] _2141;
    wire _2143;
    wire _2144;
    wire [1:0] _2137;
    wire _2139;
    wire _2140;
    wire [1:0] _2133;
    wire _2135;
    wire _2136;
    wire [1:0] _2129;
    wire _2131;
    wire _2132;
    wire [15:0] _2124;
    wire [1:0] _2125;
    wire _2127;
    wire _2128;
    wire [7:0] _2157;
    wire [1:0] _2119;
    wire _2121;
    wire _2122;
    wire [1:0] _2115;
    wire _2117;
    wire _2118;
    wire [1:0] _2111;
    wire _2113;
    wire _2114;
    wire [1:0] _2107;
    wire _2109;
    wire _2110;
    wire [1:0] _2103;
    wire _2105;
    wire _2106;
    wire [1:0] _2099;
    wire _2101;
    wire _2102;
    wire [1:0] _2095;
    wire _2097;
    wire _2098;
    wire [15:0] _2090;
    wire [1:0] _2091;
    wire _2093;
    wire _2094;
    wire [7:0] _2123;
    reg [7:0] _2226;
    wire [7:0] _2261;
    wire [7:0] f_a_mask;
    wire [7:0] _9814;
    wire [7:0] _9815;
    wire [7:0] _9944;
    wire [7:0] _9946;
    wire [7:0] _9963;
    wire _6534;
    reg [7:0] _6535;
    wire [7:0] _203;
    wire [7:0] _6536;
    wire [7:0] _204;
    wire _2080;
    wire f_drive;
    wire _6222;
    wire [7:0] _9964;
    wire _2696;
    reg _2699;
    wire _2700;
    wire _2690;
    reg _2693;
    wire _206;
    wire _208;
    wire _2687;
    wire _2688;
    wire [7:0] _2679;
    wire [7:0] _2678;
    wire [7:0] _2680;
    wire _2681;
    wire _2682;
    wire _2675;
    wire _2676;
    wire [6:0] _2669;
    wire _2670;
    wire [6:0] _2664;
    wire _2668;
    wire _2671;
    wire _2677;
    wire _2683;
    wire _2663;
    wire _2684;
    wire [7:0] _2659;
    wire _2660;
    wire _2661;
    wire [6:0] _2653;
    wire _2654;
    wire [6:0] _2648;
    wire _2652;
    wire _2655;
    wire _2662;
    wire _2685;
    wire [31:0] _210;
    wire [31:0] _9805;
    wire [31:0] _6651;
    wire [30:0] _6649;
    wire [31:0] _6650;
    wire [31:0] _6652;
    wire [30:0] _6646;
    wire [31:0] _6647;
    wire [30:0] _6639;
    wire [31:0] _6640;
    wire [31:0] _6642;
    wire [30:0] _6636;
    wire [31:0] _6637;
    wire [30:0] _6629;
    wire [31:0] _6630;
    wire [31:0] _6632;
    wire [30:0] _6626;
    wire [31:0] _6627;
    wire [30:0] _6619;
    wire [31:0] _6620;
    wire [31:0] _6622;
    wire [30:0] _6616;
    wire [31:0] _6617;
    wire [30:0] _6609;
    wire [31:0] _6610;
    wire [31:0] _6612;
    wire [30:0] _6606;
    wire [31:0] _6607;
    wire [30:0] _6599;
    wire [31:0] _6600;
    wire [31:0] _6602;
    wire [30:0] _6596;
    wire [31:0] _6597;
    wire [30:0] _6589;
    wire [31:0] _6590;
    wire [31:0] _6592;
    wire [30:0] _6586;
    wire [31:0] _6587;
    wire [30:0] _6579;
    wire [31:0] _6580;
    wire [31:0] _6582;
    wire [30:0] _6576;
    wire [31:0] _6577;
    wire [7:0] _6570;
    wire [7:0] _6569;
    wire [7:0] _6568;
    wire [7:0] _6567;
    wire [7:0] _6566;
    wire [7:0] _6565;
    wire [7:0] _6564;
    wire [7:0] _6563;
    wire [7:0] _6562;
    wire [7:0] _6561;
    wire [7:0] _6560;
    wire [7:0] _6559;
    wire [7:0] _6558;
    wire [7:0] _6557;
    wire [7:0] _6556;
    wire [7:0] _6555;
    wire [3:0] _6552;
    wire [3:0] _6554;
    reg [7:0] _6571;
    wire [31:0] _6572;
    wire _6549;
    wire _6550;
    wire [31:0] _6654;
    wire [31:0] _6544;
    wire [31:0] _6655;
    wire [31:0] _211;
    reg [31:0] _6542;
    wire [31:0] _6573;
    wire _6574;
    wire [31:0] _6583;
    wire _6584;
    wire [31:0] _6593;
    wire _6594;
    wire [31:0] _6603;
    wire _6604;
    wire [31:0] _6613;
    wire _6614;
    wire [31:0] _6623;
    wire _6624;
    wire [31:0] _6633;
    wire _6634;
    wire [31:0] _6643;
    wire _6644;
    wire [31:0] _6653;
    wire [31:0] _9806;
    wire f_sw_match;
    wire _9808;
    wire _9810;
    wire _9799;
    wire _9800;
    wire _9802;
    wire _9804;
    wire f_sw_last;
    wire _9795;
    wire _213;
    wire _9789;
    wire _9790;
    wire _9791;
    wire _9792;
    wire _9797;
    wire _6538;
    wire _3588;
    wire _3586;
    wire _3589;
    reg [1:0] _9785;
    wire [1:0] _9776;
    wire [1:0] _9777;
    wire [1:0] _9771;
    wire _9762;
    wire [1:0] _9764;
    wire _9761;
    wire [1:0] _9766;
    wire _9760;
    wire [1:0] _9768;
    wire [1:0] _9769;
    wire [1:0] _9772;
    wire [1:0] _9757;
    wire [1:0] _9758;
    wire _9755;
    wire [1:0] _9759;
    wire _9754;
    wire [1:0] _9773;
    wire _9753;
    wire [1:0] _9778;
    wire _9749;
    wire _9747;
    wire _9750;
    wire _9751;
    wire _2071;
    wire _2072;
    wire _2069;
    wire _2073;
    wire [7:0] _2064;
    wire [7:0] _2063;
    wire [7:0] _2065;
    wire _2067;
    wire _2074;
    wire _2062;
    wire _2075;
    wire [7:0] _2057;
    wire _2059;
    wire _2050;
    wire [15:0] _2045;
    wire _2046;
    wire _2047;
    wire _2044;
    wire _2048;
    wire _2051;
    wire _2043;
    wire _2052;
    wire _2040;
    wire _2036;
    wire _2037;
    wire _2034;
    wire _2038;
    wire _2041;
    wire _2032;
    wire [15:0] _2027;
    wire _2028;
    wire _2018;
    wire _2029;
    wire _2016;
    wire _2030;
    wire _2033;
    wire [1:0] _2015;
    reg _2053;
    wire _2013;
    wire _2011;
    wire _2014;
    wire _2054;
    wire _2004;
    wire _2003;
    wire _2005;
    wire _2006;
    wire _2007;
    wire [3:0] _2001;
    reg _2008;
    wire _2009;
    wire [15:0] _1993;
    wire [15:0] _1992;
    wire [15:0] _1994;
    wire [14:0] _1990;
    wire [14:0] _1989;
    wire _1991;
    wire [15:0] _1996;
    wire _1998;
    wire [16:0] _1983;
    reg [16:0] _1984;
    wire [15:0] _1973;
    wire [15:0] _1972;
    wire [15:0] _1974;
    wire [14:0] _1968;
    wire [14:0] _1967;
    wire _1965;
    wire _1966;
    wire [14:0] _1969;
    wire _1971;
    wire [15:0] _1976;
    wire [16:0] _1977;
    wire [16:0] _1978;
    reg [16:0] _1981;
    wire [16:0] _1985;
    wire _1986;
    wire _1987;
    wire [15:0] _1959;
    wire [14:0] _1957;
    wire [15:0] _1958;
    wire _1956;
    wire [15:0] _1960;
    wire _1962;
    reg [16:0] _1952;
    wire [16:0] _1945;
    wire [15:0] _1897;
    wire [14:0] _1894;
    wire [14:0] _1893;
    wire _1891;
    wire _1892;
    wire [14:0] _1895;
    wire [15:0] _1896;
    wire _1888;
    wire _1887;
    wire _1885;
    wire _1886;
    wire _1889;
    wire [15:0] _1898;
    wire [16:0] _1899;
    wire [16:0] _1946;
    reg [16:0] _1949;
    wire [16:0] _1953;
    wire [16:0] _1883;
    wire _1954;
    wire _1955;
    wire _1963;
    wire _1988;
    wire [1:0] _1879;
    reg [15:0] _1880;
    wire _1882;
    wire _1999;
    wire [7:0] _1873;
    wire _1875;
    wire _1876;
    wire _1872;
    wire _1877;
    wire [7:0] _1866;
    wire [7:0] _1864;
    wire [7:0] _1865;
    wire [7:0] _1867;
    wire _1869;
    wire _1870;
    wire _1878;
    wire _2000;
    wire _2010;
    wire _2055;
    wire _2056;
    wire _2060;
    wire _2061;
    wire f_fire3;
    wire _1430;
    wire _1431;
    wire _1428;
    wire _1432;
    wire [7:0] _1423;
    wire [7:0] _1422;
    wire [7:0] _1424;
    wire _1426;
    wire _1433;
    wire _1421;
    wire _1434;
    wire [7:0] _1364;
    wire _1366;
    wire _1355;
    wire _1351;
    wire _1352;
    wire _1349;
    wire _1353;
    wire _1356;
    wire _1348;
    wire _1357;
    wire _1337;
    wire _1333;
    wire _1334;
    wire _1331;
    wire _1335;
    wire _1338;
    wire _1329;
    wire [15:0] _1324;
    wire _1325;
    wire _1315;
    wire _1326;
    wire _1313;
    wire _1327;
    wire _1330;
    wire [1:0] _1312;
    reg _1358;
    wire _1310;
    wire _1308;
    wire _1311;
    wire _1359;
    wire _1147;
    wire _1146;
    wire _1148;
    wire _1149;
    wire _1150;
    wire [3:0] _1144;
    reg _1303;
    wire _1304;
    wire [15:0] _1136;
    wire [15:0] _1135;
    wire [15:0] _1137;
    wire [14:0] _1132;
    wire _1134;
    wire [15:0] _1139;
    wire _1141;
    reg [16:0] _1127;
    wire [15:0] _1116;
    wire [15:0] _1115;
    wire [15:0] _1117;
    wire [14:0] _1111;
    wire [14:0] _1110;
    wire _1108;
    wire _1109;
    wire [14:0] _1112;
    wire _1114;
    wire [15:0] _1119;
    wire [16:0] _1120;
    wire [16:0] _1121;
    reg [16:0] _1124;
    wire [16:0] _1128;
    wire _1129;
    wire _1130;
    wire [15:0] _1102;
    wire [14:0] _1100;
    wire [15:0] _1101;
    wire _1099;
    wire [15:0] _1103;
    wire _1105;
    reg [16:0] _1095;
    wire [16:0] _1088;
    wire [15:0] _806;
    wire [14:0] _803;
    wire [14:0] _802;
    wire _800;
    wire _801;
    wire [14:0] _804;
    wire [15:0] _805;
    wire _797;
    wire _792;
    wire _790;
    wire _791;
    wire _798;
    wire [15:0] _807;
    wire [16:0] _808;
    wire [16:0] _1089;
    reg [16:0] _1092;
    wire [16:0] _1096;
    wire [16:0] _782;
    wire _1097;
    wire _1098;
    wire _1106;
    wire _1131;
    wire [1:0] _777;
    reg [15:0] _778;
    wire _780;
    wire _1142;
    wire [7:0] _771;
    wire _773;
    wire _774;
    wire _735;
    wire _775;
    wire [7:0] _728;
    wire [7:0] _726;
    wire [7:0] _727;
    wire [7:0] _729;
    wire _731;
    wire [5:0] _697;
    wire [127:0] _9740;
    reg [127:0] _9741;
    wire [127:0] _9737;
    wire [127:0] _9734;
    wire [127:0] _9735;
    reg [2:0] _9723;
    wire _9711;
    wire [2:0] _9713;
    wire [2:0] _9709;
    wire [2:0] _9714;
    wire [2:0] _9705;
    wire _9700;
    wire [2:0] _9702;
    wire [2:0] _9698;
    wire [2:0] _9699;
    wire [7:0] _4431;
    wire _4433;
    wire _4434;
    wire _4429;
    wire _4427;
    wire _4428;
    wire _4430;
    wire f_unexp_now;
    reg _6670;
    wire _6659;
    wire _6660;
    wire _6662;
    wire _6663;
    wire _6658;
    wire _6656;
    wire _6664;
    wire _214;
    reg x_o17;
    wire _6671;
    wire x_v17;
    wire _4425;
    reg [15:0] _9686;
    wire [15:0] _9677;
    wire _9673;
    wire [14:0] _9672;
    wire [15:0] _9674;
    wire [15:0] _9669;
    wire [15:0] _9670;
    wire _9666;
    wire _9667;
    wire _9668;
    wire [15:0] _9671;
    wire _9663;
    wire _9664;
    wire [15:0] _9675;
    wire [2:0] _7527;
    wire [2:0] _7525;
    wire [2:0] _7524;
    wire [2:0] _7523;
    wire [2:0] _7522;
    wire _1857;
    wire _1858;
    wire _1855;
    wire _1859;
    wire [7:0] _1850;
    wire [7:0] _1849;
    wire [7:0] _1851;
    wire _1853;
    wire _1860;
    wire _1848;
    wire _1861;
    wire [7:0] _1843;
    wire _1845;
    wire _1836;
    wire _1832;
    wire _1833;
    wire _1830;
    wire _1834;
    wire _1837;
    wire _1829;
    wire _1838;
    wire _1826;
    wire _1822;
    wire _1823;
    wire _1820;
    wire _1824;
    wire _1827;
    wire _1818;
    wire [15:0] _1813;
    wire _1814;
    wire _1804;
    wire _1815;
    wire _1802;
    wire _1816;
    wire _1819;
    wire [1:0] _1801;
    reg _1839;
    wire _1799;
    wire _1797;
    wire _1800;
    wire _1840;
    wire _1790;
    wire _1789;
    wire _1791;
    wire _1792;
    wire _1793;
    wire [3:0] _1787;
    reg _1794;
    wire _1795;
    wire [15:0] _1779;
    wire [15:0] _1778;
    wire [15:0] _1780;
    wire [14:0] _1775;
    wire _1777;
    wire [15:0] _1782;
    wire _1784;
    reg [16:0] _1770;
    wire [15:0] _1759;
    wire [15:0] _1758;
    wire [15:0] _1760;
    wire [14:0] _1754;
    wire [14:0] _1753;
    wire _1751;
    wire _1752;
    wire [14:0] _1755;
    wire _1757;
    wire [15:0] _1762;
    wire [16:0] _1763;
    wire [16:0] _1764;
    reg [16:0] _1767;
    wire [16:0] _1771;
    wire _1772;
    wire _1773;
    wire [15:0] _1745;
    wire [14:0] _1743;
    wire [15:0] _1744;
    wire _1742;
    wire [15:0] _1746;
    wire _1748;
    reg [16:0] _1738;
    wire [16:0] _1731;
    wire [15:0] _1683;
    wire [14:0] _1680;
    wire [14:0] _1679;
    wire _1677;
    wire _1678;
    wire [14:0] _1681;
    wire [15:0] _1682;
    wire _1674;
    wire _1673;
    wire _1671;
    wire _1672;
    wire _1675;
    wire [15:0] _1684;
    wire [16:0] _1685;
    wire [16:0] _1732;
    reg [16:0] _1735;
    wire [16:0] _1739;
    wire [16:0] _1669;
    wire _1740;
    wire _1741;
    wire _1749;
    wire _1774;
    wire [1:0] _1665;
    reg [15:0] _1666;
    wire _1668;
    wire _1785;
    wire [7:0] _1659;
    wire _1661;
    wire _1662;
    wire _1658;
    wire _1663;
    wire [7:0] _1652;
    wire [7:0] _1650;
    wire [7:0] _1651;
    wire [7:0] _1653;
    wire _1655;
    wire _1656;
    wire _1664;
    wire _1786;
    wire _1796;
    wire _1841;
    wire _1842;
    wire _1846;
    wire _1847;
    wire f_fire2;
    wire [1:0] _2085;
    wire _1643;
    wire _1644;
    wire _1641;
    wire _1645;
    wire [7:0] _1636;
    wire [7:0] _1635;
    wire [7:0] _1637;
    wire _1639;
    wire _1646;
    wire _1634;
    wire _1647;
    wire _1418;
    wire _1415;
    wire _1401;
    wire _1398;
    wire _1399;
    wire _1400;
    wire f_valid3;
    wire [7:0] _1405;
    wire _1389;
    wire _1386;
    wire _1387;
    wire _1388;
    wire f_valid2;
    wire [7:0] _1393;
    wire [7:0] _1381;
    wire [7:0] _1372;
    wire [7:0] _1373;
    wire [7:0] _1382;
    wire [7:0] _1394;
    wire [7:0] f_relevant;
    wire [7:0] _1407;
    wire _1409;
    wire _1410;
    wire _1368;
    wire _1369;
    wire f_amb_now;
    wire _1412;
    wire _1416;
    wire _1419;
    wire [7:0] _1362;
    reg [7:0] _6695;
    wire [7:0] _6684;
    wire [7:0] _6679;
    wire [7:0] _6685;
    wire [7:0] _6675;
    wire [7:0] _6676;
    wire _6674;
    wire [7:0] _6677;
    wire _6673;
    wire [7:0] _6686;
    wire _6672;
    wire [7:0] _6687;
    wire [7:0] _6689;
    wire [7:0] _216;
    reg [7:0] x_o38;
    wire [7:0] _6696;
    wire [7:0] x_v38;
    wire [7:0] f_multi_eff;
    wire [7:0] _1629;
    wire _1631;
    wire _1622;
    wire _1618;
    wire _1619;
    wire _1616;
    wire _1620;
    wire _1623;
    wire [3:0] _1344;
    wire [3:0] _1343;
    wire [3:0] _1345;
    wire [15:0] _1339;
    wire _6701;
    wire _6700;
    wire _6702;
    wire _6699;
    wire _6703;
    wire _6698;
    wire _6704;
    wire [14:0] _6697;
    wire [15:0] _6705;
    wire [15:0] _218;
    reg [15:0] _1341;
    wire [3:0] _1342;
    wire [3:0] _1346;
    wire _1615;
    wire _1624;
    wire _1612;
    wire _1608;
    wire _1609;
    wire _1606;
    wire _1610;
    wire _1613;
    wire _1604;
    wire [15:0] _1599;
    wire _1600;
    wire _1590;
    wire _1601;
    wire _1588;
    wire _1602;
    wire _1605;
    wire [1:0] _220;
    wire [1:0] _222;
    wire [1:0] _1587;
    reg _1625;
    wire _1585;
    reg [1:0] _6708;
    wire [1:0] _223;
    wire _6713;
    wire [1:0] _225;
    wire [1:0] _227;
    wire [1:0] _6709;
    wire [1:0] _6710;
    wire [1:0] _228;
    reg [1:0] _6714;
    wire [1:0] _229;
    wire [1:0] _6715;
    wire [1:0] _230;
    wire _1307;
    wire _1583;
    wire _1586;
    wire _1626;
    wire [7:0] _232;
    wire [7:0] _1298;
    wire [7:0] _1299;
    wire _1301;
    wire _1293;
    wire _1294;
    wire _1295;
    wire _1296;
    wire _6719;
    wire _6717;
    wire _6720;
    wire _6722;
    wire _6724;
    wire _233;
    reg _1292;
    wire _1297;
    wire f_flag15;
    wire [7:0] _7143;
    wire _7144;
    wire [7:0] _7102;
    wire [7:0] _7103;
    wire [15:0] _7104;
    wire [15:0] _7098;
    wire [14:0] _7096;
    wire [15:0] _7097;
    wire [15:0] _7099;
    wire [14:0] _7093;
    wire [15:0] _7094;
    wire [14:0] _7086;
    wire [15:0] _7087;
    wire [15:0] _7089;
    wire [14:0] _7083;
    wire [15:0] _7084;
    wire [14:0] _7076;
    wire [15:0] _7077;
    wire [15:0] _7079;
    wire [14:0] _7073;
    wire [15:0] _7074;
    wire [14:0] _7066;
    wire [15:0] _7067;
    wire [15:0] _7069;
    wire [14:0] _7063;
    wire [15:0] _7064;
    wire [14:0] _7056;
    wire [15:0] _7057;
    wire [15:0] _7059;
    wire [14:0] _7053;
    wire [15:0] _7054;
    wire [14:0] _7046;
    wire [15:0] _7047;
    wire [15:0] _7049;
    wire [14:0] _7043;
    wire [15:0] _7044;
    wire [14:0] _7036;
    wire [15:0] _7037;
    wire [15:0] _7039;
    wire [14:0] _7033;
    wire [15:0] _7034;
    wire [14:0] _7026;
    wire [15:0] _7027;
    wire [15:0] _7029;
    wire [14:0] _7023;
    wire [15:0] _7024;
    wire [15:0] _7019;
    wire [15:0] _7020;
    wire _7021;
    wire [15:0] _7030;
    wire _7031;
    wire [15:0] _7040;
    wire _7041;
    wire [15:0] _7050;
    wire _7051;
    wire [15:0] _7060;
    wire _7061;
    wire [15:0] _7070;
    wire _7071;
    wire [15:0] _7080;
    wire _7081;
    wire [15:0] _7090;
    wire _7091;
    wire [15:0] _7100;
    wire [7:0] _7014;
    wire [6:0] _7011;
    wire [7:0] _7013;
    wire [7:0] _7015;
    wire [6:0] _7008;
    wire [7:0] _7010;
    wire [6:0] _7001;
    wire [7:0] _7003;
    wire [7:0] _7005;
    wire [6:0] _6998;
    wire [7:0] _7000;
    wire [6:0] _6991;
    wire [7:0] _6993;
    wire [7:0] _6995;
    wire [6:0] _6988;
    wire [7:0] _6990;
    wire [6:0] _6981;
    wire [7:0] _6983;
    wire [7:0] _6985;
    wire [6:0] _6978;
    wire [7:0] _6980;
    wire [6:0] _6971;
    wire [7:0] _6973;
    wire [7:0] _6975;
    wire [6:0] _6968;
    wire [7:0] _6970;
    wire [6:0] _6961;
    wire [7:0] _6963;
    wire [7:0] _6965;
    wire [6:0] _6958;
    wire [7:0] _6960;
    wire [6:0] _6951;
    wire [7:0] _6953;
    wire [7:0] _6955;
    wire [6:0] _6948;
    wire [7:0] _6950;
    wire [6:0] _6941;
    wire [7:0] _6943;
    wire [7:0] _6945;
    wire [6:0] _6938;
    wire [7:0] _6940;
    reg [7:0] _6934;
    wire _6752;
    wire [7:0] _6935;
    wire [7:0] _6751;
    wire [7:0] _6936;
    wire _6937;
    wire [7:0] _6946;
    wire _6947;
    wire [7:0] _6956;
    wire _6957;
    wire [7:0] _6966;
    wire _6967;
    wire [7:0] _6976;
    wire _6977;
    wire [7:0] _6986;
    wire _6987;
    wire [7:0] _6996;
    wire _6997;
    wire [7:0] _7006;
    wire _7007;
    wire [7:0] _7016;
    wire [15:0] _7017;
    wire _6745;
    wire [15:0] _6748;
    wire _7108;
    wire [15:0] _7110;
    wire [15:0] _7106;
    wire [15:0] _7111;
    wire [15:0] _234;
    reg [15:0] _3818;
    wire _7134;
    wire _7130;
    wire _7128;
    wire _7126;
    wire _7129;
    wire _7131;
    reg _7123;
    wire _7120;
    wire _7124;
    wire _7116;
    reg _7119;
    wire _7125;
    wire _7132;
    wire _7136;
    wire _7138;
    wire _235;
    reg _6743;
    wire [15:0] _6749;
    reg [15:0] _7105;
    wire _7142;
    wire _7140;
    wire _7145;
    wire _6735;
    wire _6736;
    reg _6739;
    wire _6731;
    reg _6734;
    wire _6730;
    wire _6740;
    wire _7146;
    wire [1:0] _6726;
    wire _6728;
    wire _1284;
    wire _1285;
    wire _1286;
    wire _1287;
    wire _6725;
    wire _6729;
    wire _7148;
    wire _236;
    reg _1283;
    wire _1288;
    wire _1276;
    wire _1277;
    wire _1278;
    wire _1279;
    wire _7162;
    wire _7163;
    wire _7164;
    wire _7165;
    wire _7167;
    wire _7169;
    wire _237;
    reg _1275;
    wire _1280;
    wire [2:0] _239;
    wire [1:0] _1269;
    wire _1271;
    wire _1272;
    wire _1289;
    reg [7:0] _7178;
    wire [7:0] _7170;
    wire [7:0] _7172;
    wire [7:0] _240;
    reg [7:0] x_o13;
    wire [7:0] _7179;
    wire [7:0] f_prev_rx;
    wire [7:0] x_v13;
    wire [7:0] _1263;
    wire [7:0] _1264;
    wire [7:0] _1265;
    wire _1267;
    wire _1258;
    wire _1259;
    wire _1260;
    wire _1261;
    wire [31:0] _7224;
    wire _7225;
    wire [15:0] _7219;
    wire [15:0] _7220;
    wire [15:0] _7221;
    wire _7223;
    wire _7226;
    wire _7194;
    wire _7195;
    wire _7197;
    wire _7198;
    wire _7199;
    wire _7200;
    wire _7202;
    wire _242;
    reg g_crc_bad;
    wire _7196;
    wire _7213;
    wire [5:0] _7211;
    wire _7212;
    wire _7214;
    wire _7215;
    wire _7216;
    wire _7217;
    wire _7218;
    wire _7206;
    wire _7204;
    wire _7203;
    wire _7205;
    wire _7207;
    wire _243;
    reg g_resid_chk;
    wire _7227;
    wire _7229;
    wire _7231;
    wire _244;
    reg _1257;
    wire _1262;
    wire f_flag13;
    wire _1250;
    wire _1251;
    wire _1252;
    wire _1253;
    wire _1254;
    wire _1240;
    wire _1241;
    wire _1242;
    wire _1243;
    wire _7235;
    wire _7233;
    wire _7236;
    wire _7238;
    wire _7240;
    wire _245;
    reg _1239;
    wire _1244;
    wire _1232;
    wire _1233;
    wire _1234;
    wire _1235;
    wire _7254;
    wire _7255;
    wire _7256;
    wire _7257;
    wire _7259;
    wire _7261;
    wire _246;
    reg _1231;
    wire _1236;
    wire _1224;
    wire _1225;
    wire _1226;
    wire _1227;
    wire _7307;
    wire [15:0] _7301;
    wire [15:0] _7302;
    wire [15:0] _7303;
    wire _7305;
    wire _7308;
    wire _7276;
    wire _7277;
    wire _7279;
    wire _7280;
    wire _7281;
    wire _7282;
    wire _7284;
    wire _247;
    reg g_crc_bad_0;
    wire _7278;
    wire _7295;
    wire _7294;
    wire _7296;
    wire _7297;
    wire _7298;
    wire _7299;
    wire _7300;
    wire _7288;
    wire _7286;
    wire _7285;
    wire _7287;
    wire _7289;
    wire _248;
    reg g_resid_chk_0;
    wire _7309;
    wire _7311;
    wire _7313;
    wire _249;
    reg _1223;
    wire _1228;
    wire _1216;
    wire _1217;
    wire _1218;
    wire _1219;
    wire _1220;
    wire [7:0] _251;
    wire [7:0] _1206;
    wire [7:0] _1207;
    wire [7:0] _253;
    wire [6:0] _1202;
    wire [7:0] _1203;
    wire _255;
    wire [7:0] _1204;
    wire [7:0] _1205;
    wire [7:0] _1208;
    wire f_match_a;
    wire _1198;
    wire _1196;
    wire _1194;
    wire _1192;
    wire _1190;
    wire _1188;
    wire _1186;
    reg [7:0] _7387;
    wire _7330;
    wire _7328;
    wire _7331;
    wire _7332;
    wire [7:0] _7379;
    wire [7:0] _7381;
    wire [7:0] _256;
    reg [7:0] x_o20;
    wire [7:0] _7388;
    wire [7:0] x_v20;
    wire _1185;
    wire _1187;
    wire _1189;
    wire _1191;
    wire _1193;
    wire _1195;
    wire _1197;
    wire _1199;
    reg _7396;
    wire _7322;
    wire _7320;
    wire _7319;
    wire _7321;
    wire _7323;
    wire _7316;
    wire _7315;
    wire _7317;
    wire _7324;
    wire _7325;
    wire _7326;
    wire _7390;
    wire _258;
    reg x_o19;
    wire _7397;
    wire x_v19;
    wire _1200;
    wire _1183;
    wire _1181;
    wire _1179;
    wire _1177;
    wire _1175;
    wire _1173;
    wire _1171;
    wire _1170;
    wire _1172;
    wire _1174;
    wire _1176;
    wire _1178;
    wire _1180;
    wire _1182;
    wire _1184;
    wire _261;
    wire f_flag6;
    wire [4:0] _7439;
    wire [4:0] _7437;
    wire [4:0] _7440;
    wire [4:0] _7433;
    wire [4:0] _7434;
    wire _7429;
    wire _7423;
    wire _7424;
    wire _7412;
    wire _7411;
    wire _7413;
    wire _7402;
    wire _7407;
    wire _7414;
    wire _7399;
    wire _7398;
    wire _7400;
    wire _7401;
    wire _7416;
    wire _262;
    reg _7410;
    wire _7425;
    wire _7422;
    wire _7426;
    wire _7419;
    wire _7420;
    wire _7114;
    wire _7112;
    wire _7113;
    wire _7115;
    wire _7403;
    reg _7406;
    wire _7417;
    wire _7418;
    wire _7421;
    wire _7427;
    wire _263;
    wire _7430;
    wire _7428;
    wire _7431;
    wire [4:0] _7442;
    reg [4:0] _7445;
    wire [4:0] f_rx_rc;
    wire _5761;
    wire _5778;
    wire _266;
    wire _5779;
    wire _5764;
    wire _5762;
    wire _7452;
    wire _7448;
    wire _7446;
    wire _7447;
    wire _7449;
    wire _7453;
    wire f_rx_push;
    wire _5763;
    wire _5765;
    wire _7435;
    wire [4:0] _7441;
    wire [4:0] _7454;
    reg [4:0] _7457;
    wire [4:0] f_rx_used;
    wire _1164;
    wire _1169;
    wire _1154;
    reg [7:0] _7499;
    wire [2:0] _7487;
    wire _7489;
    wire _7484;
    wire _7485;
    wire _7486;
    wire _7490;
    wire [7:0] _7491;
    wire [7:0] _7492;
    wire [6:0] _7478;
    wire [7:0] _7479;
    wire [3:0] _7474;
    wire [7:0] _7475;
    wire [5:0] _7471;
    wire [7:0] _7472;
    wire [6:0] _7468;
    wire [7:0] _7469;
    wire [1:0] _2291;
    wire _2284;
    wire [1:0] _2292;
    reg [7:0] _7477;
    wire [7:0] _7480;
    wire _7466;
    wire _7465;
    wire _7464;
    wire _7463;
    wire _7462;
    wire _7461;
    wire _7460;
    wire _7459;
    wire [7:0] _7467;
    wire _6925;
    wire _6926;
    wire [1:0] _6927;
    wire [3:0] _6928;
    wire [7:0] _6929;
    wire [7:0] _6930;
    wire [7:0] _6924;
    wire [7:0] _6931;
    reg [7:0] _7481;
    wire [7:0] _7482;
    wire _7458;
    wire [7:0] _7493;
    wire [7:0] _269;
    reg [7:0] x_o11;
    wire [7:0] _7500;
    wire [7:0] f_tx_sr;
    wire [7:0] x_v11;
    wire _1153;
    wire _1152;
    reg _7520;
    wire f_tx_head_mark;
    wire [8:0] _7511;
    wire _7512;
    wire _1161;
    wire _1162;
    wire _7508;
    wire _7507;
    wire _7509;
    wire _7513;
    wire _7504;
    wire _7502;
    wire _7505;
    wire _7506;
    wire _7514;
    wire _271;
    reg x_o18;
    wire _7521;
    wire f_tx_last;
    wire x_v18;
    wire _1576;
    wire _1575;
    wire _1577;
    wire _1578;
    wire _1579;
    wire [3:0] _1573;
    reg _1580;
    wire _1581;
    wire [15:0] _1565;
    wire [15:0] _1564;
    wire [15:0] _1566;
    wire [14:0] _1561;
    wire _1563;
    wire [15:0] _1568;
    wire _1570;
    reg [16:0] _1556;
    wire [15:0] _1545;
    wire [15:0] _1544;
    wire [15:0] _1546;
    wire [14:0] _1540;
    wire [14:0] _1539;
    wire _1537;
    wire _1538;
    wire [14:0] _1541;
    wire _1543;
    wire [15:0] _1548;
    wire [16:0] _1549;
    wire [16:0] _1550;
    reg [16:0] _1553;
    wire [16:0] _1557;
    wire _1558;
    wire _1559;
    wire [15:0] _1531;
    wire [14:0] _1529;
    wire [15:0] _1530;
    wire _1528;
    wire [15:0] _1532;
    wire _1534;
    reg [16:0] _1524;
    wire [16:0] _1517;
    wire [15:0] _1469;
    wire [14:0] _1466;
    wire [14:0] _1465;
    wire _1463;
    wire _1464;
    wire [14:0] _1467;
    wire [15:0] _1468;
    wire _1460;
    wire _1459;
    wire _1457;
    wire _1458;
    wire _1461;
    wire [15:0] _1470;
    wire [16:0] _1471;
    wire [16:0] _1518;
    reg [16:0] _1521;
    wire [16:0] _1525;
    wire [16:0] _1455;
    wire _1526;
    wire _1527;
    wire _1535;
    wire _1560;
    reg [15:0] _7557;
    wire [15:0] _7548;
    wire _7541;
    wire [15:0] _7542;
    wire [15:0] _7538;
    wire _7534;
    wire _7535;
    wire _7536;
    wire [15:0] _7539;
    wire _7531;
    wire _7532;
    wire [15:0] _7543;
    wire _7529;
    wire _7530;
    wire [15:0] _7549;
    wire [15:0] _7551;
    wire [15:0] _273;
    reg [15:0] x_o8;
    wire [15:0] _7558;
    wire [15:0] x_v8;
    reg [15:0] _7781;
    reg [3:0] _2025;
    wire _1936;
    wire [3:0] _1938;
    wire _1933;
    wire [3:0] _1935;
    wire _1939;
    wire [3:0] _1940;
    wire _1928;
    wire [3:0] _1930;
    wire _1925;
    wire [3:0] _1927;
    wire _1931;
    wire [3:0] _1932;
    wire _1941;
    wire [3:0] _1942;
    wire _1918;
    wire [3:0] _1920;
    wire _1915;
    wire [3:0] _1917;
    wire _1921;
    wire [3:0] _1922;
    wire _1910;
    wire [3:0] _1912;
    wire [7:0] _1905;
    wire [7:0] _1904;
    wire _1902;
    wire _1903;
    wire [7:0] _1906;
    wire _1907;
    wire [3:0] _1909;
    wire _1913;
    wire [3:0] _1914;
    wire _1923;
    wire [3:0] _1924;
    wire _1943;
    wire [3:0] _1944;
    reg [3:0] _2022;
    wire [3:0] f_adjage3;
    reg [3:0] _1811;
    wire _1722;
    wire [3:0] _1724;
    wire _1719;
    wire [3:0] _1721;
    wire _1725;
    wire [3:0] _1726;
    wire _1714;
    wire [3:0] _1716;
    wire _1711;
    wire [3:0] _1713;
    wire _1717;
    wire [3:0] _1718;
    wire _1727;
    wire [3:0] _1728;
    wire _1704;
    wire [3:0] _1706;
    wire _1701;
    wire [3:0] _1703;
    wire _1707;
    wire [3:0] _1708;
    wire _1696;
    wire [3:0] _1698;
    wire [7:0] _1691;
    reg [127:0] _7575;
    wire [127:0] _7571;
    wire [127:0] _7568;
    wire [127:0] _7569;
    wire _7564;
    wire _7562;
    wire _7565;
    wire [127:0] _7566;
    wire _7561;
    wire [127:0] _7567;
    wire _7560;
    wire [127:0] _7570;
    wire _7559;
    wire [127:0] _7572;
    wire [127:0] _275;
    reg [127:0] x_o4;
    wire [127:0] _7576;
    wire [127:0] x_v4;
    wire [7:0] _1690;
    wire _1688;
    wire _1689;
    wire [7:0] _1692;
    wire _1693;
    wire [3:0] _1695;
    wire _1699;
    wire [3:0] _1700;
    wire _1709;
    wire [3:0] _1710;
    wire _1729;
    wire [3:0] _1730;
    reg [3:0] _1808;
    wire [3:0] f_adjage2;
    reg [3:0] _1597;
    wire _1508;
    wire [3:0] _1510;
    wire _1505;
    wire [3:0] _1507;
    wire _1511;
    wire [3:0] _1512;
    wire _1500;
    wire [3:0] _1502;
    wire _1497;
    wire [3:0] _1499;
    wire _1503;
    wire [3:0] _1504;
    wire _1513;
    wire [3:0] _1514;
    wire _1490;
    wire [3:0] _1492;
    wire _1487;
    wire [3:0] _1489;
    wire _1493;
    wire [3:0] _1494;
    wire _1482;
    wire [3:0] _1484;
    wire [7:0] _1477;
    reg [127:0] _7593;
    wire [127:0] _7589;
    wire [127:0] _7586;
    wire [127:0] _7587;
    wire _7582;
    wire _7580;
    wire _7583;
    wire [127:0] _7584;
    wire _7579;
    wire [127:0] _7585;
    wire _7578;
    wire [127:0] _7588;
    wire _7577;
    wire [127:0] _7590;
    wire [127:0] _277;
    reg [127:0] x_o5;
    wire [127:0] _7594;
    wire [127:0] x_v5;
    wire [7:0] _1476;
    wire _1474;
    wire _1475;
    wire [7:0] _1478;
    wire _1479;
    wire [3:0] _1481;
    wire _1485;
    wire [3:0] _1486;
    wire _1495;
    wire [3:0] _1496;
    wire _1515;
    wire [3:0] _1516;
    reg [3:0] _1594;
    wire [3:0] f_adjage1;
    reg [3:0] _1322;
    wire [3:0] _1078;
    wire [3:0] _1075;
    wire [3:0] _1072;
    reg [3:0] _7608;
    wire [3:0] _7600;
    wire _7597;
    wire [3:0] _7598;
    wire _7596;
    wire [3:0] _7601;
    wire _7595;
    wire [3:0] _7602;
    wire [3:0] _279;
    reg [3:0] x_o37;
    wire [3:0] _7609;
    wire [3:0] f_tage0;
    wire [3:0] x_v37;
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
    reg [3:0] _7623;
    wire [3:0] _7615;
    wire _7612;
    wire [3:0] _7613;
    wire _7611;
    wire [3:0] _7616;
    wire _7610;
    wire [3:0] _7617;
    wire [3:0] _281;
    reg [3:0] x_o36;
    wire [3:0] _7624;
    wire [3:0] f_tage1;
    wire [3:0] x_v36;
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
    wire [3:0] _1016;
    wire [3:0] _1013;
    wire [3:0] _1010;
    reg [3:0] _7638;
    wire [3:0] _7630;
    wire _7627;
    wire [3:0] _7628;
    wire _7626;
    wire [3:0] _7631;
    wire _7625;
    wire [3:0] _7632;
    wire [3:0] _283;
    reg [3:0] x_o35;
    wire [3:0] _7639;
    wire [3:0] f_tage2;
    wire [3:0] x_v35;
    wire _1005;
    wire _1006;
    wire _1003;
    wire _1007;
    wire _1008;
    wire [3:0] _1011;
    wire _1000;
    wire _1001;
    wire _999;
    wire _1002;
    wire [3:0] _1014;
    wire _996;
    wire _995;
    wire _997;
    wire _998;
    wire [3:0] _1017;
    wire _992;
    wire _993;
    wire [3:0] _1018;
    wire _990;
    wire [3:0] _1019;
    wire [3:0] _986;
    wire [3:0] _983;
    wire [3:0] _980;
    reg [3:0] _7653;
    wire [3:0] _7645;
    wire _7642;
    wire [3:0] _7643;
    wire _7641;
    wire [3:0] _7646;
    wire _7640;
    wire [3:0] _7647;
    wire [3:0] _285;
    reg [3:0] x_o34;
    wire [3:0] _7654;
    wire [3:0] f_tage3;
    wire [3:0] x_v34;
    wire _975;
    wire _976;
    wire _973;
    wire _977;
    wire _978;
    wire [3:0] _981;
    wire _970;
    wire _971;
    wire _969;
    wire _972;
    wire [3:0] _984;
    wire _966;
    wire _965;
    wire _967;
    wire _968;
    wire [3:0] _987;
    wire _962;
    wire _963;
    wire [3:0] _988;
    wire _960;
    wire [3:0] _989;
    wire _1020;
    wire [3:0] _1021;
    wire _1084;
    wire [3:0] _1085;
    wire [3:0] _952;
    wire [3:0] _949;
    wire [3:0] _946;
    reg [3:0] _7668;
    wire [3:0] _7660;
    wire _7657;
    wire [3:0] _7658;
    wire _7656;
    wire [3:0] _7661;
    wire _7655;
    wire [3:0] _7662;
    wire [3:0] _287;
    reg [3:0] x_o33;
    wire [3:0] _7669;
    wire [3:0] f_tage4;
    wire [3:0] x_v33;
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
    reg [3:0] _7683;
    wire [3:0] _7675;
    wire _7672;
    wire [3:0] _7673;
    wire _7671;
    wire [3:0] _7676;
    wire _7670;
    wire [3:0] _7677;
    wire [3:0] _289;
    reg [3:0] x_o32;
    wire [3:0] _7684;
    wire [3:0] f_tage5;
    wire [3:0] x_v32;
    wire _911;
    wire _912;
    wire _909;
    wire _913;
    wire _914;
    wire [3:0] _917;
    wire _906;
    wire _907;
    wire _905;
    wire _908;
    wire [3:0] _920;
    wire _902;
    wire _901;
    wire _903;
    wire _904;
    wire [3:0] _923;
    wire _898;
    wire _899;
    wire [3:0] _924;
    wire _896;
    wire [3:0] _925;
    wire _956;
    wire [3:0] _957;
    wire [3:0] _890;
    wire [3:0] _887;
    wire [3:0] _884;
    reg [3:0] _7698;
    wire [3:0] _7690;
    wire _7687;
    wire [3:0] _7688;
    wire _7686;
    wire [3:0] _7691;
    wire _7685;
    wire [3:0] _7692;
    wire [3:0] _291;
    reg [3:0] x_o31;
    wire [3:0] _7699;
    wire [3:0] f_tage6;
    wire [3:0] x_v31;
    wire _879;
    wire _880;
    wire _877;
    wire _881;
    wire _882;
    wire [3:0] _885;
    wire _874;
    wire _875;
    wire _873;
    wire _876;
    wire [3:0] _888;
    wire _870;
    wire _869;
    wire _871;
    wire _872;
    wire [3:0] _891;
    wire _866;
    wire _867;
    wire [3:0] _892;
    wire _864;
    wire [3:0] _893;
    wire [3:0] _860;
    wire [3:0] _857;
    wire [3:0] _854;
    reg [3:0] _7713;
    wire [3:0] _7705;
    wire _7702;
    wire [3:0] _7703;
    wire _7701;
    wire [3:0] _7706;
    wire _7700;
    wire [3:0] _7707;
    wire [3:0] _293;
    reg [3:0] x_o30;
    wire [3:0] _7714;
    wire [3:0] f_tage7;
    wire [3:0] x_v30;
    wire _840;
    wire _841;
    wire _838;
    wire _842;
    wire _852;
    wire [3:0] _855;
    wire _835;
    wire _836;
    wire _834;
    wire _837;
    wire [3:0] _858;
    wire _831;
    wire _830;
    wire _832;
    wire _833;
    wire [3:0] _861;
    wire _818;
    wire _819;
    wire [3:0] _862;
    wire [7:0] _814;
    reg [127:0] _7731;
    wire [127:0] _7727;
    wire [127:0] _7724;
    wire [127:0] _7725;
    reg [127:0] _795;
    wire [127:0] _796;
    wire _7720;
    wire _7718;
    wire _7721;
    wire [127:0] _7722;
    wire _7717;
    wire [127:0] _7723;
    wire _7716;
    wire [127:0] _7726;
    wire _7715;
    wire [127:0] _7728;
    wire [127:0] _295;
    reg [127:0] x_o6;
    wire [127:0] _7732;
    wire [127:0] x_v6;
    wire [7:0] _813;
    wire _811;
    wire _788;
    wire _812;
    wire [7:0] _815;
    wire _816;
    wire [3:0] _863;
    wire _894;
    wire [3:0] _895;
    wire _958;
    wire [3:0] _959;
    wire _1086;
    wire [3:0] _1087;
    reg [3:0] _1319;
    wire [3:0] f_adjage0;
    reg [3:0] _7545;
    wire [3:0] _7547;
    wire [15:0] _7772;
    wire _7768;
    wire [15:0] _7769;
    wire [15:0] _7765;
    wire _7761;
    wire _7762;
    wire [8:0] _849;
    wire _850;
    wire [5:0] _847;
    wire [5:0] _846;
    wire _848;
    reg [8:0] _7742;
    wire [8:0] _7733;
    wire [8:0] _7734;
    wire [8:0] _7736;
    wire [8:0] _297;
    reg [8:0] x_o21;
    wire [8:0] _7743;
    wire [8:0] x_v21;
    wire [2:0] _843;
    wire _845;
    reg f_tick;
    wire _7763;
    wire [15:0] _7766;
    reg [2:0] _7754;
    wire [2:0] _7745;
    wire [2:0] _7746;
    wire [2:0] _7748;
    wire [2:0] _299;
    reg [2:0] x_o48;
    wire [2:0] _7755;
    wire [2:0] f_ent_rst;
    wire [2:0] x_v48;
    wire _7758;
    wire [1:0] _825;
    wire _827;
    wire _828;
    wire _823;
    wire _302;
    wire _821;
    wire _824;
    wire f_pre_fix;
    wire _7759;
    wire [15:0] _7770;
    wire _7756;
    wire _7757;
    wire [15:0] _7773;
    wire [15:0] _7775;
    wire [15:0] _303;
    reg [15:0] x_o9;
    wire [15:0] _7782;
    wire [15:0] x_v9;
    wire [1:0] _1451;
    reg [15:0] _1452;
    wire _1454;
    wire _1571;
    wire [1:0] _766;
    wire [3:0] _767;
    wire [7:0] _768;
    reg [7:0] _7798;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7788;
    wire [7:0] _7789;
    wire [7:0] _7790;
    wire [7:0] f_watch;
    wire [7:0] _7785;
    wire [7:0] _7786;
    wire [7:0] _7791;
    wire _306;
    wire _7783;
    wire [7:0] _7792;
    reg [7:0] _7795;
    wire [7:0] _7799;
    wire [7:0] f_kept;
    wire [7:0] _769;
    wire [4:0] _756;
    wire [2:0] _753;
    wire [2:0] _755;
    wire [7:0] _757;
    reg [7:0] _760;
    wire [4:0] _748;
    wire [2:0] _745;
    wire f_chip_idle;
    wire [2:0] _747;
    wire [7:0] _749;
    reg [7:0] _752;
    wire [7:0] _761;
    wire [7:0] _762;
    wire [7:0] _743;
    reg [7:0] _741;
    reg [7:0] _738;
    wire [7:0] _742;
    wire [7:0] _744;
    wire [7:0] _763;
    wire [7:0] f_chg_now;
    reg [7:0] _7818;
    wire [7:0] _7807;
    wire [7:0] _7805;
    wire [7:0] _7808;
    wire _7802;
    wire [7:0] _7803;
    wire _7801;
    wire [7:0] _7809;
    wire _7800;
    wire [7:0] _7810;
    wire [7:0] _7812;
    wire [7:0] _309;
    reg [7:0] x_o7;
    wire [7:0] _7819;
    wire [7:0] f_changed;
    wire [7:0] x_v7;
    wire [7:0] _765;
    wire [7:0] f_changed_all;
    wire [7:0] _1445;
    wire _1447;
    wire _1448;
    wire [7:0] f_chgmask1;
    wire _1444;
    wire _1449;
    wire [7:0] _1438;
    wire [7:0] _1436;
    reg [4:0] _722;
    wire [6:0] _5943;
    wire _5942;
    wire [7:0] _5944;
    wire [7:0] _5941;
    wire [7:0] _5940;
    wire _5935;
    wire _5932;
    wire _5931;
    wire _5933;
    wire _5929;
    wire _5934;
    wire _5936;
    wire [8:0] _5937;
    wire [1:0] _5921;
    wire [3:0] _5922;
    wire [7:0] _5923;
    wire [7:0] _5914;
    wire [7:0] _5911;
    wire [7:0] _5910;
    wire [7:0] _5912;
    wire _5904;
    wire _5905;
    wire [1:0] _5906;
    wire [3:0] _5907;
    wire [7:0] _5908;
    wire [7:0] _5909;
    wire [2:0] _5903;
    reg [7:0] _5913;
    wire [7:0] f_cmp_b;
    wire [7:0] _5924;
    wire [8:0] _5925;
    wire [7:0] _5899;
    wire [7:0] _5898;
    wire _5896;
    wire _2734;
    wire _5895;
    wire _5897;
    wire [7:0] _5900;
    reg [7:0] _7848;
    wire [2:0] _7839;
    wire _7841;
    wire _7836;
    wire _7837;
    wire _7838;
    wire _7842;
    wire [7:0] _7843;
    wire [7:0] _7844;
    wire [7:0] _312;
    wire [7:0] _7831;
    wire [7:0] _314;
    wire _316;
    wire [7:0] _7832;
    wire [7:0] _7829;
    wire [1:0] _7826;
    wire [1:0] _7824;
    wire [1:0] _7823;
    wire [1:0] _7822;
    wire [1:0] _7821;
    reg [1:0] _7825;
    wire [1:0] _7827;
    reg [7:0] _7833;
    wire [7:0] _7834;
    wire _7820;
    wire [7:0] _7845;
    wire [7:0] _317;
    reg [7:0] x_o16;
    wire [7:0] _7849;
    wire [7:0] x_v16;
    wire _7856;
    wire _7858;
    wire _7860;
    wire _7862;
    wire _319;
    reg f_tb_ok;
    wire _5889;
    wire _5890;
    wire [1:0] _5891;
    wire [3:0] _5892;
    wire [7:0] _5893;
    wire _8223;
    wire _3739;
    wire _3740;
    wire _3678;
    wire _3673;
    wire _9432;
    wire _9433;
    wire _9434;
    wire [1:0] _9437;
    wire _9425;
    wire _9426;
    wire _9427;
    wire _9428;
    wire [1:0] _9430;
    wire [2:0] _9411;
    wire [2:0] _9408;
    wire _9404;
    wire _9402;
    wire _9403;
    wire _9405;
    wire [2:0] _9409;
    wire _9400;
    wire [2:0] _9412;
    wire _9413;
    wire [2:0] _9394;
    wire _9390;
    wire _9388;
    wire _9389;
    wire _9391;
    wire [2:0] _9395;
    wire _9386;
    wire [2:0] _9397;
    wire _9398;
    wire _9414;
    wire _9415;
    wire _9416;
    wire _9382;
    wire _9380;
    wire _9383;
    wire [15:0] _9375;
    wire _9376;
    wire _9373;
    wire _9377;
    wire _9371;
    wire _9369;
    wire _9370;
    wire _9372;
    wire _9378;
    wire _9384;
    wire _9417;
    wire [1:0] _9419;
    wire [1:0] _9421;
    wire [1:0] _9365;
    wire _9359;
    wire [1:0] _9361;
    wire [1:0] _9363;
    wire [1:0] _9366;
    wire [1:0] _9368;
    wire _3030;
    wire _3027;
    wire [13:0] _3018;
    wire [15:0] _3019;
    wire [14:0] _3015;
    wire [15:0] _3016;
    wire [15:0] _3020;
    wire [14:0] _3012;
    wire [15:0] _3013;
    wire _3010;
    wire [15:0] _3021;
    reg [15:0] _3024;
    wire _3025;
    wire _3009;
    wire _3026;
    wire _3028;
    wire _3031;
    wire _9351;
    wire _9349;
    wire _9347;
    wire _9348;
    wire _9350;
    wire _9352;
    wire _9345;
    wire _9346;
    wire _9353;
    wire _9354;
    wire _3922;
    wire _3923;
    wire [2:0] _321;
    wire [2:0] _9336;
    wire [2:0] _9337;
    wire [2:0] _9332;
    wire _9328;
    wire _9326;
    wire _9327;
    wire _9329;
    wire [2:0] _9333;
    wire _9324;
    wire [2:0] _9338;
    wire [2:0] _9339;
    wire [2:0] _9318;
    wire [2:0] _9319;
    wire [2:0] _9314;
    wire _9310;
    wire _9308;
    wire _9309;
    wire _9311;
    wire [2:0] _9315;
    wire _9306;
    wire [2:0] _9320;
    wire [2:0] _9321;
    wire _2760;
    wire _9303;
    wire _9296;
    wire _322;
    wire _2993;
    wire _2987;
    wire _2986;
    wire _2988;
    wire _2989;
    wire _2990;
    wire _2991;
    wire [4:0] _9094;
    wire [4:0] _9092;
    wire [4:0] _9095;
    wire _4023;
    wire _6822;
    wire _6819;
    wire _324;
    wire _6820;
    wire _9088;
    wire _4063;
    wire _4062;
    wire _4064;
    wire _4065;
    wire _4066;
    wire _4058;
    wire _4057;
    wire _4059;
    wire _4060;
    wire _4061;
    wire _4067;
    wire _4054;
    wire _4055;
    wire _3464;
    wire [2:0] _3458;
    wire _3453;
    wire g_tx_bit;
    wire _3454;
    wire _3455;
    wire _3456;
    wire [2:0] _3459;
    wire _3461;
    wire _3462;
    wire _3442;
    wire _3441;
    wire _3443;
    wire _3463;
    wire _3465;
    reg _3468;
    wire _3428;
    wire _3429;
    wire _3419;
    wire [5:0] _3413;
    wire _3414;
    wire _3415;
    wire [9:0] _3410;
    wire [9:0] _3409;
    wire _3411;
    wire _3412;
    wire _3416;
    wire _3406;
    wire _9076;
    wire _9077;
    wire _9078;
    wire [1:0] _9081;
    wire _9069;
    wire _9070;
    wire _9071;
    wire _9072;
    wire [1:0] _9074;
    wire [2:0] _9055;
    wire [2:0] _9052;
    wire _9048;
    wire _9046;
    wire _9047;
    wire _9049;
    wire [2:0] _9053;
    wire _9044;
    wire [2:0] _9056;
    wire _9057;
    wire [2:0] _9038;
    wire _9034;
    wire _9032;
    wire _9033;
    wire _9035;
    wire [2:0] _9039;
    wire _9030;
    wire [2:0] _9041;
    wire _9042;
    wire _9058;
    wire _9059;
    wire _9060;
    wire _9026;
    wire _9024;
    wire _9027;
    wire [15:0] _9019;
    wire _9020;
    wire _9017;
    wire _9021;
    wire _9015;
    wire _9013;
    wire _9014;
    wire _9016;
    wire _9022;
    wire _9028;
    wire _9061;
    wire [1:0] _9063;
    wire [1:0] _9065;
    wire [1:0] _9009;
    wire _9003;
    wire [1:0] _9005;
    wire [1:0] _9007;
    wire [1:0] _9010;
    wire _7896;
    wire _7897;
    wire _325;
    reg _7865;
    wire _7909;
    wire _7907;
    wire _7908;
    reg _7910;
    wire _7911;
    wire _7912;
    wire _7904;
    wire _7901;
    wire _7898;
    wire _7899;
    wire _7902;
    wire _7903;
    wire _7905;
    wire _7913;
    wire _7915;
    wire _7917;
    wire _7919;
    wire _7921;
    wire _326;
    reg f_lane1_out;
    wire _3960;
    wire _3961;
    wire _3396;
    wire _3393;
    wire [13:0] _3384;
    wire [15:0] _3385;
    wire [14:0] _3381;
    wire [15:0] _3382;
    wire [15:0] _3386;
    wire [14:0] _3378;
    wire [15:0] _3379;
    wire _3376;
    wire [15:0] _3387;
    reg [15:0] _3390;
    wire _3391;
    wire _3375;
    wire _3392;
    wire _3394;
    wire _3397;
    wire _8995;
    wire _8993;
    wire _8991;
    wire _8992;
    wire _8994;
    wire _8996;
    wire _8989;
    wire _8990;
    wire _8997;
    wire _8998;
    wire _3994;
    wire _3995;
    wire [2:0] _328;
    wire [2:0] _8980;
    wire [2:0] _8981;
    wire [2:0] _8976;
    wire _8972;
    wire _8970;
    wire _8971;
    wire _8973;
    wire [2:0] _8977;
    wire _8968;
    wire [2:0] _8982;
    wire [2:0] _8983;
    wire [2:0] _8962;
    wire [2:0] _8963;
    wire [2:0] _8958;
    wire _7924;
    wire _7922;
    wire _7923;
    wire _7925;
    wire _7927;
    wire _329;
    reg g_last;
    wire _3992;
    wire _3989;
    wire _3993;
    wire _7892;
    wire _7891;
    wire _7890;
    wire _7889;
    wire _7888;
    wire _7887;
    wire _7886;
    wire _7882;
    wire _7881;
    wire _7880;
    wire _7879;
    wire _7878;
    wire _7877;
    wire _7876;
    wire _7875;
    wire [7:0] _7883;
    wire [7:0] _7884;
    wire _7885;
    reg _7893;
    wire _331;
    wire [31:0] _333;
    wire [30:0] _7963;
    wire [31:0] _7965;
    wire _7956;
    wire _7957;
    wire [31:0] _7959;
    wire [30:0] _7953;
    wire [31:0] _7955;
    wire [31:0] _7960;
    wire [5:0] _7949;
    wire _7950;
    wire _7951;
    wire [9:0] _7944;
    wire _7946;
    wire _7947;
    wire _7943;
    wire _7948;
    wire _7952;
    wire [31:0] _7961;
    wire [31:0] _7962;
    wire [31:0] _7966;
    wire [31:0] _7967;
    wire [31:0] _7968;
    wire [31:0] _335;
    wire _7934;
    wire _7935;
    wire [31:0] _7937;
    wire [30:0] _7931;
    wire [31:0] _7933;
    wire [31:0] _7938;
    wire [30:0] _7928;
    wire [31:0] _7930;
    wire [31:0] _7939;
    wire [31:0] _7940;
    wire [31:0] _7941;
    wire [31:0] _7942;
    wire [31:0] _7969;
    wire [31:0] _7970;
    wire [31:0] _7972;
    wire [31:0] _336;
    reg [31:0] g_crc;
    wire _7192;
    wire _7193;
    wire _7894;
    wire _7895;
    wire _8954;
    wire _8952;
    wire _8953;
    wire _8955;
    wire [2:0] _8959;
    wire _8950;
    wire [2:0] _8964;
    wire [2:0] _8965;
    wire _3315;
    wire _3314;
    wire _3313;
    wire _3312;
    wire _3311;
    wire _3310;
    wire _3309;
    wire _6502;
    wire _6495;
    wire _7973;
    wire _6488;
    wire _6489;
    wire _6490;
    wire _7975;
    wire _337;
    reg g_ck_slot;
    wire _6493;
    wire _339;
    wire _6491;
    wire _6492;
    wire _6494;
    wire _6496;
    wire _6500;
    wire _6501;
    wire f_strobe1;
    wire _6524;
    wire _6517;
    wire _8604;
    wire _8009;
    wire _8010;
    wire _340;
    reg _7978;
    wire _8591;
    wire _8589;
    wire _8590;
    wire _8013;
    wire _8011;
    wire _8012;
    wire _8014;
    wire _8016;
    wire _341;
    reg g_last_0;
    wire _3920;
    wire _3917;
    wire _3921;
    wire _8005;
    wire _8004;
    wire _8003;
    wire _8002;
    wire _8001;
    wire _8000;
    wire _7999;
    wire _7995;
    wire _7994;
    wire _7993;
    wire _7992;
    wire _7991;
    wire _7990;
    wire _7989;
    wire _8048;
    wire _8050;
    wire _8052;
    wire _342;
    reg _3677;
    wire [7:0] _8056;
    wire [7:0] _343;
    reg [7:0] _8055;
    wire [7:0] _344;
    wire _6918;
    wire _6919;
    reg [8:0] _6920;
    wire _6912;
    wire _6913;
    reg [8:0] _6914;
    wire _6906;
    wire _6907;
    reg [8:0] _6908;
    wire _6900;
    wire _6901;
    reg [8:0] _6902;
    wire _6894;
    wire _6895;
    reg [8:0] _6896;
    wire _6888;
    wire _6889;
    reg [8:0] _6890;
    wire _6882;
    wire _6883;
    reg [8:0] _6884;
    wire _6876;
    wire _6877;
    reg [8:0] _6878;
    wire _6870;
    wire _6871;
    reg [8:0] _6872;
    wire _6864;
    wire _6865;
    reg [8:0] _6866;
    wire _6858;
    wire _6859;
    reg [8:0] _6860;
    wire _6852;
    wire _6853;
    reg [8:0] _6854;
    wire _6846;
    wire _6847;
    reg [8:0] _6848;
    wire _6840;
    wire _6841;
    reg [8:0] _6842;
    wire _6834;
    wire _6835;
    reg [8:0] _6836;
    wire [3:0] _8058;
    wire [3:0] _8059;
    wire [3:0] _345;
    reg [3:0] _6826;
    wire _6828;
    wire _6829;
    wire _8066;
    wire [7:0] _8067;
    wire [7:0] _8065;
    wire [7:0] _8068;
    wire [7:0] _346;
    reg [7:0] _8064;
    wire [6:0] _8434;
    wire [7:0] _8435;
    wire [6:0] _8432;
    wire [7:0] _8433;
    wire _348;
    wire [7:0] _8436;
    wire [7:0] _8437;
    wire [7:0] _8438;
    wire [7:0] _8439;
    wire [7:0] _8440;
    wire [7:0] _3848;
    wire [7:0] _3847;
    wire [7:0] _3846;
    wire [7:0] _3845;
    wire [7:0] _3844;
    wire [7:0] _3843;
    wire [7:0] _3842;
    wire [7:0] _3841;
    wire [7:0] _3840;
    wire [7:0] _3839;
    wire [7:0] _3838;
    wire [7:0] _3837;
    wire [7:0] _3836;
    wire [7:0] _3835;
    wire [7:0] _3834;
    wire _8345;
    wire _8346;
    wire [7:0] _8344;
    reg [7:0] _8347[0:255];
    wire [7:0] _8348;
    reg [7:0] _8351;
    wire _8337;
    wire _8338;
    wire [7:0] _8336;
    reg [7:0] _8339[0:255];
    wire [7:0] _8340;
    reg [7:0] _8343;
    wire _8329;
    wire _8330;
    wire [7:0] _8328;
    reg [7:0] _8331[0:255];
    wire [7:0] _8332;
    reg [7:0] _8335;
    wire _8321;
    wire _8322;
    wire [7:0] _8320;
    reg [7:0] _8323[0:255];
    wire [7:0] _8324;
    reg [7:0] _8327;
    wire _8313;
    wire _8314;
    wire [7:0] _8312;
    reg [7:0] _8315[0:255];
    wire [7:0] _8316;
    reg [7:0] _8319;
    wire _8305;
    wire _8306;
    wire [7:0] _8304;
    reg [7:0] _8307[0:255];
    wire [7:0] _8308;
    reg [7:0] _8311;
    wire _8297;
    wire _8298;
    wire [7:0] _8296;
    reg [7:0] _8299[0:255];
    wire [7:0] _8300;
    reg [7:0] _8303;
    wire _8289;
    wire _8290;
    wire [7:0] _8288;
    reg [7:0] _8291[0:255];
    wire [7:0] _8292;
    reg [7:0] _8295;
    wire _8281;
    wire _8282;
    wire [7:0] _8280;
    reg [7:0] _8283[0:255];
    wire [7:0] _8284;
    reg [7:0] _8287;
    wire _8273;
    wire _8274;
    wire [7:0] _8272;
    reg [7:0] _8275[0:255];
    wire [7:0] _8276;
    reg [7:0] _8279;
    wire _8265;
    wire _8266;
    wire [7:0] _8264;
    reg [7:0] _8267[0:255];
    wire [7:0] _8268;
    reg [7:0] _8271;
    wire _8257;
    wire _8258;
    wire [7:0] _8256;
    reg [7:0] _8259[0:255];
    wire [7:0] _8260;
    reg [7:0] _8263;
    wire _8249;
    wire _8250;
    wire [7:0] _8248;
    reg [7:0] _8251[0:255];
    wire [7:0] _8252;
    reg [7:0] _8255;
    wire _8241;
    wire _8242;
    wire [7:0] _8240;
    reg [7:0] _8243[0:255];
    wire [7:0] _8244;
    reg [7:0] _8247;
    wire _8233;
    wire _8234;
    wire [7:0] _8232;
    reg [7:0] _8235[0:255];
    wire [7:0] _8236;
    reg [7:0] _8239;
    wire _8228;
    wire _8222;
    wire _8226;
    wire _8227;
    wire _8229;
    wire _8221;
    wire _8230;
    wire _8213;
    wire _8212;
    wire _8211;
    wire _8210;
    wire _8209;
    wire _8208;
    wire _8207;
    wire _8205;
    wire _8206;
    wire _8203;
    wire _8204;
    wire _8201;
    wire _8202;
    wire _8199;
    wire _8200;
    wire _8196;
    wire _8197;
    wire _8198;
    wire _8193;
    wire _8194;
    wire _8195;
    wire _8189;
    wire _8190;
    wire _8191;
    wire _8192;
    wire _8185;
    wire _8186;
    wire _8187;
    wire _8188;
    wire _8181;
    wire _8180;
    wire _8182;
    wire _8179;
    wire _8183;
    wire [3:0] _8176;
    wire [3:0] _8175;
    wire [3:0] _8177;
    wire _8178;
    wire _8184;
    wire [15:0] _8214;
    wire _8215;
    wire _8172;
    wire _8158;
    wire _8157;
    wire _8159;
    wire _8160;
    wire _8173;
    wire _8174;
    wire _8216;
    wire [7:0] _350;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _8072;
    wire [7:0] _352;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _8076;
    wire [7:0] _354;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _8080;
    wire [7:0] _355;
    reg [7:0] f_tb_w;
    wire [7:0] _357;
    wire [7:0] _8088;
    wire [7:0] _358;
    reg [7:0] _8087;
    wire [7:0] _8148;
    wire [7:0] _8149;
    wire [7:0] _8150;
    wire [7:0] _8151;
    wire [15:0] _8152;
    wire [31:0] _8153;
    wire [63:0] _8154;
    wire [127:0] _8155;
    wire [7:0] _8156;
    reg [7:0] _8217[0:255];
    wire _8145;
    wire [6:0] _2665;
    wire _8093;
    wire _8091;
    wire _8094;
    wire [6:0] _8096;
    wire _8089;
    wire [6:0] _8097;
    wire [6:0] _359;
    reg [6:0] _2667;
    wire _8102;
    wire _8100;
    wire _8103;
    wire [6:0] _8105;
    wire _8098;
    wire [6:0] _8106;
    wire [6:0] _360;
    reg [6:0] _2651;
    wire [6:0] _4162;
    wire [6:0] _4163;
    wire [6:0] _362;
    wire _8107;
    wire [6:0] _8108;
    wire [6:0] _363;
    reg [6:0] _2674;
    wire [6:0] _4160;
    wire [6:0] _4158;
    wire [6:0] _4161;
    wire _8143;
    wire [6:0] _8144;
    wire [7:0] _8146;
    wire [12:0] _8111;
    wire [12:0] _8112;
    wire [12:0] _8110;
    wire [12:0] _8113;
    wire [12:0] _364;
    reg [12:0] f_sw_cnt;
    wire [7:0] _8141;
    wire [11:0] _366;
    wire [7:0] _8139;
    wire [7:0] _8138;
    wire [7:0] _8140;
    wire [7:0] _8142;
    wire [7:0] _8147;
    wire [7:0] _8218;
    reg [7:0] _8231;
    wire [127:0] _8352;
    wire [127:0] _367;
    wire [7:0] _3833;
    wire [11:0] _8135;
    wire [11:0] _8353;
    wire [11:0] _8354;
    wire [11:0] _368;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _8136;
    wire [11:0] _8129;
    wire [11:0] _8355;
    wire [11:0] _8356;
    wire [11:0] _369;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _8130;
    wire [11:0] _8357;
    wire [11:0] _370;
    reg [11:0] f_tb_wa;
    wire [11:0] _8124;
    wire _8083;
    wire [11:0] _372;
    wire [12:0] _4710;
    wire _4711;
    wire _4712;
    wire _374;
    wire _8358;
    wire _375;
    reg _8171;
    wire _8359;
    wire _8360;
    wire _376;
    reg _3826;
    wire _8163;
    wire _8161;
    wire _8162;
    wire _8164;
    wire f_pkt_gh;
    wire _8367;
    wire _8369;
    wire _8371;
    wire _377;
    reg f_pkt_host_v;
    wire _8372;
    wire _378;
    wire _4713;
    wire _4714;
    wire _8081;
    wire _380;
    wire _8082;
    wire _8084;
    wire [11:0] _8373;
    wire [11:0] _381;
    reg [11:0] _8120;
    wire _8394;
    wire _8396;
    wire _8398;
    wire _8381;
    wire _8383;
    wire _8385;
    wire _382;
    reg f_tb_moved;
    wire _8378;
    wire _8390;
    wire f_cmp_fire;
    wire _8374;
    wire f_cmp_ask;
    wire _8400;
    wire _8402;
    wire _8403;
    wire _384;
    reg f_tb_rv;
    wire _8418;
    wire f_tb_wr;
    wire _3636;
    wire _3743;
    wire _3620;
    wire _3621;
    wire _3617;
    wire _3618;
    wire _3614;
    wire _3615;
    wire _3611;
    wire _3612;
    wire _3608;
    wire _3609;
    wire _3605;
    wire _3606;
    wire [3:0] _386;
    wire _3602;
    wire _3603;
    wire [10:0] _3623;
    wire [10:0] _3599;
    wire [2:0] _8412;
    wire [10:0] _8413;
    wire [2:0] _8406;
    wire [10:0] _8407;
    wire [10:0] _8404;
    wire [10:0] _8405;
    wire [10:0] _8408;
    wire [10:0] _8410;
    wire [10:0] _8411;
    wire [10:0] _8414;
    wire [10:0] _8416;
    wire [10:0] _387;
    reg [10:0] f_tb_ptr;
    wire [10:0] _3624;
    wire [11:0] _3625;
    wire [7:0] _389;
    wire [11:0] _3597;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3627;
    wire _3630;
    wire _3631;
    wire _391;
    wire _3594;
    wire _3593;
    wire _3595;
    wire _3632;
    wire f_tb_acc;
    wire _8420;
    wire _8422;
    wire _392;
    reg f_tb_wv;
    wire _8117;
    wire [11:0] _8125;
    wire [11:0] _8131;
    wire [11:0] _8137;
    wire [3:0] _8423;
    wire [3:0] _393;
    reg [3:0] _3832;
    reg [7:0] _3849;
    wire [7:0] _8427;
    wire [7:0] _394;
    reg [7:0] _8426;
    wire [7:0] _395;
    wire _7869;
    wire _7870;
    wire [7:0] _7871;
    wire [7:0] _7873;
    wire [7:0] _7874;
    wire [7:0] _8428;
    wire [7:0] _8429;
    wire [7:0] _8430;
    wire [7:0] _8431;
    wire [7:0] _8441;
    wire [7:0] _396;
    reg [7:0] g_byte;
    wire [7:0] _8512;
    wire [7:0] _8449;
    wire [7:0] _8447;
    wire [7:0] _8450;
    wire [7:0] _8451;
    wire [7:0] _397;
    reg [7:0] _8446;
    wire _6802;
    wire [7:0] _6804;
    wire _6800;
    wire [7:0] _6801;
    wire [7:0] _6805;
    wire [1:0] _6795;
    wire [7:0] _6797;
    wire [1:0] _6793;
    wire [7:0] _6794;
    wire [7:0] _6798;
    wire [2:0] _6788;
    wire [7:0] _6790;
    wire [2:0] _6786;
    wire [7:0] _6787;
    wire [7:0] _6791;
    wire [3:0] _6781;
    wire [7:0] _6783;
    wire [3:0] _6779;
    wire [7:0] _6780;
    wire [7:0] _6784;
    wire [4:0] _6774;
    wire [7:0] _6776;
    wire [4:0] _6772;
    wire [7:0] _6773;
    wire [7:0] _6777;
    wire [5:0] _6767;
    wire [7:0] _6769;
    wire [5:0] _6765;
    wire [7:0] _6766;
    wire [7:0] _6770;
    wire [6:0] _6760;
    wire [7:0] _6762;
    wire [6:0] _6758;
    wire [7:0] _6759;
    wire [7:0] _6763;
    reg _8466;
    wire _8455;
    wire _8457;
    wire _8453;
    wire _8459;
    wire _8460;
    wire _398;
    reg x_o15;
    wire _8467;
    wire f_rx_msb;
    wire x_v15;
    wire [7:0] _6756;
    wire [2:0] _6754;
    wire [2:0] _6755;
    reg [7:0] _6806;
    wire [7:0] _6807;
    reg [7:0] f_eng_d;
    wire _8448;
    wire _8507;
    wire _8442;
    wire _8443;
    wire _8505;
    reg [3:0] _8494;
    wire [3:0] _8483;
    wire [4:0] _8479;
    wire [4:0] _8478;
    wire [4:0] _8477;
    reg [4:0] _8480;
    wire [4:0] _8475;
    wire [4:0] _8481;
    wire _8482;
    wire [3:0] _8485;
    wire _8471;
    wire [3:0] _8473;
    wire _8469;
    wire [3:0] _8486;
    wire _8468;
    wire [3:0] _8487;
    wire [3:0] _8488;
    wire [3:0] _400;
    reg [3:0] x_o14;
    wire [3:0] _8495;
    wire [3:0] f_rx_n;
    wire [3:0] x_v14;
    wire _2538;
    wire _2539;
    wire _2534;
    wire _2533;
    wire f_partial;
    wire _2536;
    wire _2540;
    wire _2531;
    wire _2523;
    wire _2524;
    wire _2532;
    wire _2541;
    wire _4105;
    reg f_eng_push;
    wire _4114;
    wire _4111;
    wire _4112;
    wire _4110;
    wire _4113;
    wire _4115;
    wire _8508;
    wire _1165;
    wire _1166;
    wire _1167;
    wire _1168;
    reg _8502;
    wire _403;
    reg _8498;
    wire _404;
    wire _8499;
    wire _8503;
    wire _405;
    wire _8510;
    wire _406;
    reg f_eng_wait;
    wire [7:0] _8511;
    wire [7:0] _8513;
    wire [7:0] _8514;
    wire [7:0] _407;
    wire [7:0] _408;
    wire [8:0] _6815;
    wire [7:0] _410;
    wire _412;
    wire [8:0] _6814;
    wire [8:0] _6816;
    reg [8:0] _6830;
    wire [3:0] _8519;
    wire _8516;
    wire _4651;
    wire _4652;
    wire _4653;
    wire _4654;
    wire _4644;
    wire _4645;
    wire _4646;
    wire _4647;
    wire _4655;
    wire _1157;
    wire _1158;
    wire _1159;
    wire _1160;
    wire _4628;
    wire _2496;
    wire [1:0] _2491;
    wire [1:0] f_a_tx_op;
    wire _2494;
    wire _2497;
    wire _4627;
    wire _4629;
    wire _4630;
    wire _8515;
    wire _413;
    wire _8517;
    wire [3:0] _8520;
    wire [3:0] _414;
    reg [3:0] _6813;
    reg [8:0] _6921;
    wire [7:0] _6922;
    wire _7982;
    wire _7983;
    wire [7:0] _7984;
    wire [7:0] _7986;
    wire [6:0] _8527;
    wire [7:0] _8528;
    wire [6:0] _8525;
    wire [7:0] _8526;
    wire [7:0] _8529;
    wire [7:0] _8530;
    wire [7:0] _8531;
    wire [7:0] _8532;
    wire [7:0] _8533;
    wire [7:0] _8521;
    wire [7:0] _8522;
    wire [7:0] _8523;
    wire [7:0] _8524;
    wire [7:0] _8534;
    wire [7:0] _415;
    reg [7:0] g_byte_0;
    wire [7:0] _7987;
    wire _7988;
    wire [7:0] _7996;
    wire _417;
    wire [7:0] _7997;
    wire _7998;
    reg _8006;
    wire _419;
    wire [31:0] _421;
    wire [30:0] _8570;
    wire [31:0] _8572;
    wire _8563;
    wire _8564;
    wire [31:0] _8566;
    wire [30:0] _8560;
    wire [31:0] _8562;
    wire [31:0] _8567;
    wire [5:0] _8556;
    wire _8557;
    wire _8558;
    wire [9:0] _8551;
    wire _8553;
    wire _8554;
    wire _8550;
    wire _8555;
    wire _8559;
    wire [31:0] _8568;
    wire [31:0] _8569;
    wire [31:0] _8573;
    wire [31:0] _8574;
    wire [31:0] _8575;
    wire [31:0] _423;
    wire _8541;
    wire _8542;
    wire [31:0] _8544;
    wire [30:0] _8538;
    wire [31:0] _8540;
    wire [31:0] _8545;
    wire [30:0] _8535;
    wire [31:0] _8537;
    wire [31:0] _8546;
    wire [31:0] _8547;
    wire [31:0] _8548;
    wire [31:0] _8549;
    wire [31:0] _8576;
    wire [31:0] _8577;
    wire [31:0] _8579;
    wire [31:0] _424;
    reg [31:0] g_crc_0;
    wire _7274;
    wire _7275;
    wire _8007;
    wire _8008;
    reg _8592;
    wire _8593;
    wire _8594;
    wire _2949;
    wire _2948;
    wire _2947;
    wire _2946;
    wire _2945;
    wire _2944;
    wire _2943;
    wire _2942;
    wire [2:0] _426;
    reg f_samp0;
    wire _2936;
    wire _2937;
    reg _2933;
    wire _2934;
    wire _2926;
    wire _2925;
    wire _2924;
    wire _2923;
    wire _2922;
    wire _2921;
    wire _2920;
    wire _2919;
    wire [2:0] _428;
    reg _2927;
    reg _2930;
    wire _2935;
    wire _430;
    wire _2938;
    wire _2951;
    wire _2915;
    wire _2912;
    wire _2905;
    wire _2913;
    wire _2916;
    wire _2917;
    wire _2799;
    wire _2918;
    wire _2952;
    wire _8586;
    wire _8583;
    wire _8580;
    wire _8581;
    wire _8584;
    wire _8585;
    wire _8587;
    wire _8595;
    wire _8597;
    wire _8599;
    wire _8601;
    wire _8603;
    wire _431;
    reg f_lane0_out;
    wire _3888;
    wire _3889;
    wire _3882;
    wire _3883;
    wire _3879;
    wire _433;
    wire _3876;
    wire _3877;
    wire _3878;
    wire _3880;
    wire _3884;
    wire _3885;
    wire _3890;
    wire _6510;
    wire _6511;
    wire _6512;
    wire _8606;
    wire _434;
    reg g_ck_slot_0;
    wire _6515;
    wire _436;
    wire _6513;
    wire _6514;
    wire _6516;
    wire _6518;
    wire _6522;
    wire _6523;
    wire f_strobe0;
    wire _8607;
    wire _437;
    wire [6:0] _8661;
    wire [7:0] _8662;
    wire _8655;
    wire _8650;
    wire _8651;
    wire _8652;
    wire _8653;
    wire _8656;
    wire _8657;
    wire _8658;
    wire _8646;
    wire _8641;
    wire _8642;
    wire _8643;
    wire _8644;
    wire _8647;
    wire _8648;
    wire _8649;
    wire _8659;
    wire _8632;
    wire _8633;
    wire _8634;
    wire _8635;
    wire _8636;
    wire _8637;
    wire _8638;
    wire _8629;
    wire _8624;
    wire _8625;
    wire _8626;
    wire _8627;
    wire _8630;
    wire _8631;
    wire _8639;
    wire _8616;
    wire _8617;
    wire _8618;
    wire _8619;
    wire _8620;
    wire _8621;
    wire _8622;
    wire _8613;
    wire _8608;
    wire _8609;
    wire _8610;
    wire _8611;
    wire _8614;
    wire _8615;
    wire _8623;
    wire _8640;
    wire _8660;
    wire _438;
    wire [7:0] _8664;
    wire [7:0] _439;
    reg [7:0] f_strobes;
    wire _3308;
    wire [2:0] _441;
    reg f_samp1;
    wire _3305;
    wire _3306;
    reg _3302;
    wire _3303;
    wire _3295;
    wire _3294;
    wire _3293;
    wire _3292;
    wire _3291;
    wire _3290;
    wire _3289;
    wire _3288;
    wire [2:0] _443;
    reg _3296;
    reg _3299;
    wire _3304;
    wire _445;
    wire _3307;
    wire _3317;
    wire _3284;
    wire _3281;
    wire _3274;
    wire _3282;
    wire _3285;
    wire _3286;
    wire _3171;
    wire _3287;
    wire _3318;
    wire _3132;
    wire _8947;
    wire _3730;
    wire _3731;
    wire [12:0] _3725;
    wire [11:0] _447;
    wire [12:0] _3724;
    wire [12:0] f_pkt_addr1;
    wire _3727;
    wire _3728;
    wire [11:0] _449;
    wire [11:0] _8682;
    wire [11:0] _8683;
    wire [11:0] _8680;
    wire _8678;
    wire [11:0] _8681;
    wire _3734;
    wire _3738;
    wire f_pkt_wr1;
    wire _8666;
    wire _8668;
    wire _8670;
    wire _450;
    reg f_pkt_wv1;
    wire _4769;
    wire _4776;
    wire _4767;
    wire f_pkt_push1;
    wire _4777;
    wire f_pkt_acc1;
    wire [11:0] _8684;
    wire [11:0] _8686;
    wire [11:0] _451;
    reg [11:0] _3722;
    wire _3723;
    wire _3729;
    wire _3732;
    wire _3718;
    wire _3713;
    wire _3708;
    wire _8712;
    wire _8714;
    wire _452;
    reg _3706;
    wire _3702;
    wire _3703;
    wire _3707;
    wire _3709;
    wire _3714;
    wire _3719;
    wire f_pkt_tx_req1;
    wire _4773;
    wire _8734;
    wire [7:0] _2656;
    wire _8719;
    wire [7:0] _454;
    wire _8717;
    wire _8720;
    wire [7:0] _8722;
    wire _8715;
    wire [7:0] _8723;
    wire [7:0] _455;
    reg [7:0] _2658;
    wire [12:0] _3629;
    wire _3690;
    wire _3691;
    wire [12:0] _3685;
    wire [11:0] _457;
    wire [12:0] _3684;
    wire [12:0] f_pkt_addr0;
    wire _3687;
    wire _3688;
    wire [11:0] _459;
    wire [11:0] _8729;
    wire [11:0] _8726;
    wire _8724;
    wire [11:0] _8727;
    wire [11:0] _8730;
    wire [11:0] _8732;
    wire [11:0] _460;
    reg [11:0] _3682;
    wire _3683;
    wire _3689;
    wire _3692;
    wire _4784;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _4783;
    wire _4787;
    wire _4781;
    wire f_pkt_push0;
    wire _4788;
    wire f_pkt_acc0;
    wire _8736;
    wire _462;
    wire _464;
    wire _466;
    wire _8362;
    wire _8363;
    wire _8364;
    wire _468;
    wire _8361;
    wire f_spec_we;
    wire _8738;
    wire _469;
    reg f_pkt_wv0;
    wire _3694;
    wire _3698;
    wire _4770;
    wire _4771;
    wire _4772;
    wire f_pkt_g1;
    wire _8739;
    wire _8741;
    wire _8743;
    wire _470;
    reg _3717;
    wire _8940;
    wire _471;
    wire _3359;
    wire _3353;
    wire _3352;
    wire _3354;
    wire _3355;
    wire _3356;
    wire _3357;
    wire _3358;
    wire _3350;
    wire _3351;
    wire _3360;
    wire _4649;
    wire [2:0] _8751;
    wire [2:0] _8752;
    wire [2:0] _8753;
    wire [2:0] _8754;
    wire [2:0] _8755;
    wire [2:0] _8745;
    wire [2:0] _8746;
    wire [2:0] _8747;
    wire [2:0] _8748;
    wire [2:0] _8749;
    wire [2:0] _8756;
    wire [2:0] _8758;
    wire [2:0] _472;
    reg [2:0] g_bitpos;
    wire _3347;
    wire [7:0] _8774;
    wire [7:0] _8775;
    wire [7:0] _473;
    reg [7:0] g_lim;
    wire [15:0] _3339;
    wire [15:0] _475;
    wire [3:0] _8766;
    wire [3:0] _477;
    wire _8767;
    wire [3:0] _8768;
    wire [7:0] _8770;
    wire [5:0] _479;
    wire [7:0] _8764;
    wire [7:0] _8771;
    wire [15:0] _8772;
    wire _8773;
    wire _8796;
    wire [5:0] _481;
    wire [5:0] _8782;
    wire _8783;
    wire [9:0] _8778;
    wire _8780;
    wire _8776;
    wire _483;
    wire _8777;
    wire _8781;
    wire _8784;
    wire _8786;
    wire _8787;
    wire _8788;
    wire _8789;
    wire _8790;
    wire _8792;
    wire _8794;
    wire _484;
    reg g_len_cap;
    wire _8797;
    wire _8799;
    wire _485;
    reg g_len_known;
    wire [15:0] _3340;
    wire [15:0] _8929;
    wire [15:0] _8930;
    wire [15:0] _8931;
    wire [15:0] _8932;
    wire [15:0] _8923;
    wire [15:0] _8924;
    wire [15:0] _8925;
    wire [5:0] _487;
    wire [5:0] _8914;
    wire _7186;
    wire _489;
    wire _8898;
    wire [15:0] _491;
    wire [15:0] _493;
    wire _8801;
    wire _8802;
    wire _8803;
    wire _8805;
    wire _494;
    reg g_prev;
    wire _3986;
    wire _8807;
    wire _8808;
    wire _495;
    reg _3982;
    wire _3978;
    wire _3252;
    wire [17:0] _3247;
    wire [18:0] _3243;
    wire [18:0] _3241;
    reg [18:0] _3244;
    wire _3245;
    wire _3246;
    wire [18:0] _3248;
    wire [17:0] _3239;
    wire _3237;
    wire _3238;
    wire [18:0] _3240;
    wire _3249;
    wire [17:0] _3234;
    wire _3229;
    wire _3228;
    wire _3230;
    wire [16:0] _3224;
    wire _3217;
    wire [1:0] _3218;
    wire [3:0] _3219;
    wire [7:0] _3220;
    wire [15:0] _3221;
    wire [16:0] _3222;
    wire [16:0] _3215;
    wire [16:0] _3223;
    wire _3208;
    wire _8877;
    wire _8874;
    wire _8875;
    wire _8876;
    wire _3276;
    wire _3277;
    wire [15:0] _3214;
    wire [15:0] _8859;
    wire [15:0] _8860;
    wire [15:0] _8861;
    wire [15:0] _8863;
    wire [15:0] _8864;
    wire [15:0] _8866;
    wire _8842;
    wire [16:0] _8834;
    reg [16:0] _8837;
    wire [16:0] _8829;
    wire [16:0] _8828;
    wire [16:0] _8830;
    reg [16:0] _8833;
    wire [7:0] _497;
    wire [8:0] _8846;
    wire [7:0] _8848;
    wire [7:0] _8849;
    wire [7:0] _8850;
    wire [7:0] _8852;
    wire [7:0] _498;
    reg [7:0] _8817;
    wire [8:0] _8845;
    wire [8:0] _8847;
    wire _8853;
    wire _8854;
    wire _8855;
    wire _8857;
    wire _499;
    reg g_extra;
    wire [16:0] _8838;
    wire [16:0] _8824;
    wire _8839;
    wire _3279;
    wire _3280;
    wire _8822;
    wire _3272;
    wire _3271;
    wire _3273;
    wire _8821;
    wire _8823;
    wire _8840;
    wire _3172;
    wire _3173;
    wire _3174;
    wire _8843;
    wire _8819;
    wire _8818;
    wire _8820;
    wire _8844;
    wire [15:0] _8868;
    wire _8813;
    wire _8810;
    wire _8809;
    wire _8811;
    wire _8812;
    wire _8814;
    wire [15:0] _8869;
    wire [15:0] _8871;
    wire [15:0] _500;
    reg [15:0] g_ph;
    wire _3275;
    wire _3202;
    wire _3201;
    wire _3200;
    wire _3199;
    wire _3198;
    wire _3197;
    wire _3196;
    wire _3195;
    reg _3203;
    reg _3206;
    wire _3207;
    wire _3226;
    wire _3227;
    wire _3278;
    wire [17:0] _3268;
    wire _3266;
    wire _3267;
    wire [18:0] _3269;
    wire [17:0] _3264;
    wire [14:0] _3255;
    wire [15:0] _3256;
    reg [15:0] _3259;
    wire [18:0] _3261;
    wire _3262;
    wire _3263;
    wire [18:0] _3265;
    wire _3270;
    wire _8872;
    wire _8873;
    wire _8878;
    wire _8879;
    wire _8881;
    wire _501;
    reg g_hoff;
    wire _3209;
    wire [16:0] _3225;
    wire [18:0] _3231;
    wire _3232;
    wire _3233;
    wire [18:0] _3235;
    wire [17:0] _3190;
    wire [18:0] _3183;
    wire [15:0] _503;
    wire [14:0] _3179;
    wire [18:0] _3181;
    wire [18:0] _3184;
    reg [18:0] _3187;
    wire _3188;
    wire _3189;
    wire [18:0] _3191;
    wire _3236;
    wire _3250;
    wire _1249;
    wire _3176;
    wire _3175;
    wire _3177;
    wire _3251;
    wire _3253;
    wire _8806;
    wire _8883;
    wire _8885;
    wire _8887;
    wire _504;
    reg _3976;
    wire _3972;
    wire _3973;
    wire _3977;
    wire _3979;
    wire _3983;
    wire _3971;
    wire _3987;
    wire [15:0] _8888;
    wire [15:0] _8889;
    wire [15:0] _8890;
    wire [15:0] _8892;
    wire [15:0] _505;
    reg [15:0] g_sr;
    wire [14:0] _7154;
    wire [15:0] _7155;
    wire [15:0] _7156;
    wire [15:0] _7157;
    wire _7159;
    wire _507;
    wire _7149;
    wire _7150;
    wire _7160;
    wire _8894;
    wire _8895;
    wire _8896;
    wire _8897;
    wire _8899;
    wire _508;
    reg g_hunt;
    wire _7184;
    wire _7183;
    wire _7185;
    wire _7187;
    wire _7188;
    wire [5:0] _8915;
    wire _3401;
    wire [5:0] _8916;
    wire [5:0] _8917;
    wire [5:0] _8908;
    wire [5:0] _8909;
    wire [5:0] _8910;
    wire [5:0] _8911;
    wire [5:0] _8912;
    wire [5:0] _8918;
    wire [5:0] _8919;
    wire [5:0] _8921;
    wire [5:0] _509;
    reg [5:0] g_left;
    wire _3449;
    wire _3450;
    wire _3444;
    wire _3451;
    wire [15:0] _8926;
    wire [15:0] _8927;
    wire [15:0] _8933;
    wire [15:0] _8935;
    wire [15:0] _510;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3328;
    wire _3342;
    wire _3348;
    wire _4648;
    wire _4650;
    wire _8936;
    wire _8937;
    wire _8938;
    wire _8942;
    wire _8676;
    wire _8671;
    wire _8672;
    wire _8673;
    wire _8674;
    wire _8677;
    wire _8944;
    wire _8702;
    wire _8703;
    wire _8704;
    wire _8705;
    wire _8706;
    wire _8707;
    wire _8708;
    wire _8699;
    wire _8694;
    wire _8695;
    wire _8696;
    wire _8697;
    wire _8700;
    wire _8701;
    wire _8709;
    wire _8692;
    wire _8687;
    wire _8688;
    wire _8689;
    wire _8690;
    wire _8693;
    wire _8710;
    wire _8946;
    wire _511;
    reg _3712;
    wire _8948;
    wire _512;
    wire _3127;
    wire _514;
    wire _3128;
    wire _3126;
    wire _3129;
    wire _3130;
    wire _3131;
    wire _3133;
    wire _3319;
    wire [2:0] _8966;
    wire [2:0] _8984;
    wire [2:0] _8986;
    wire [2:0] _515;
    reg [2:0] g_run;
    wire _3326;
    wire [1:0] _517;
    wire _3321;
    wire _3322;
    wire _3327;
    wire _3996;
    wire _8999;
    wire _8988;
    wire _9000;
    wire _9002;
    wire _518;
    reg g_slip;
    wire _3164;
    wire _3161;
    reg _3158;
    wire _3151;
    wire _3150;
    wire _3149;
    wire _3148;
    wire _3147;
    wire _3146;
    wire _3145;
    wire [7:0] _3141;
    wire [7:0] _3142;
    wire _3136;
    wire _3137;
    wire [7:0] _3138;
    wire [7:0] _3139;
    wire [7:0] _3140;
    wire [7:0] _3143;
    wire _3144;
    wire [2:0] _520;
    reg _3152;
    reg _3155;
    wire _3159;
    wire _3160;
    wire _3162;
    wire _3165;
    wire _3166;
    wire _3170;
    wire _3374;
    wire _3398;
    wire _522;
    wire _3134;
    wire _3135;
    wire _3399;
    wire [1:0] _524;
    wire _3954;
    wire _3955;
    wire _526;
    wire _3951;
    wire _528;
    wire _530;
    wire _3948;
    wire _3949;
    wire _3950;
    wire _3952;
    wire _3956;
    wire _3957;
    wire _3962;
    wire [1:0] _9012;
    wire [1:0] _9066;
    wire _3439;
    wire _3434;
    wire _3435;
    wire _3436;
    wire _3437;
    wire _3440;
    wire [1:0] _9068;
    wire _8905;
    wire _8900;
    wire _8901;
    wire _8902;
    wire _8903;
    wire _8906;
    wire [1:0] _9075;
    wire _3426;
    wire _3421;
    wire _3422;
    wire _3423;
    wire _3424;
    wire _3427;
    wire [1:0] _9082;
    wire _3940;
    wire _3941;
    wire _3942;
    wire _3943;
    wire _3944;
    wire _3945;
    wire _3946;
    wire _3937;
    wire _3932;
    wire _3933;
    wire _3934;
    wire _3935;
    wire _3938;
    wire _3939;
    wire _3947;
    wire [1:0] _9084;
    wire [1:0] _531;
    reg [1:0] g_mode;
    wire _3124;
    wire _3373;
    wire _3400;
    wire _3402;
    wire _3407;
    wire _3408;
    wire _3417;
    wire g_rx_push;
    wire _3430;
    reg g_push_r;
    wire _3469;
    wire _4056;
    wire _4068;
    wire _8060;
    wire _8061;
    wire _9086;
    wire _9089;
    wire _532;
    reg _4053;
    wire _4071;
    wire _4070;
    wire _4072;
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
    wire _4007;
    wire _4008;
    wire _3098;
    wire [2:0] _3092;
    wire _3087;
    wire g_tx_bit_0;
    wire _3088;
    wire _3089;
    wire _3090;
    wire [2:0] _3093;
    wire _3095;
    wire _3096;
    wire _3076;
    wire _3075;
    wire _3077;
    wire _3097;
    wire _3099;
    reg _3102;
    wire _3062;
    wire _3063;
    wire _3053;
    wire g_rx_push_0;
    wire _3064;
    reg g_push_r_0;
    wire _3103;
    wire _4009;
    wire _4021;
    wire _7450;
    wire _534;
    wire _7451;
    wire _535;
    wire _6821;
    wire _6823;
    wire _9090;
    wire [4:0] _9096;
    reg [4:0] _9099;
    wire [4:0] _536;
    wire f_tx_empty;
    wire _2992;
    wire _2984;
    wire _2985;
    wire _2994;
    wire _4642;
    wire [2:0] _9107;
    wire [5:0] _3047;
    wire _3048;
    wire _3049;
    wire [9:0] _3043;
    wire _3045;
    wire _3046;
    wire _3050;
    wire _3051;
    wire [2:0] _9108;
    wire [2:0] _9109;
    wire [2:0] _9110;
    wire [2:0] _9111;
    wire [2:0] _9101;
    wire [2:0] _9102;
    wire [2:0] _9103;
    wire [2:0] _9104;
    wire [2:0] _9105;
    wire [2:0] _9112;
    wire [2:0] _9114;
    wire [2:0] _537;
    reg [2:0] g_bitpos_0;
    wire _2981;
    wire [7:0] _9130;
    wire [7:0] _9131;
    wire [7:0] _538;
    reg [7:0] g_lim_0;
    wire [15:0] _2973;
    wire [15:0] _540;
    wire [3:0] _9122;
    wire [3:0] _542;
    wire _9123;
    wire [3:0] _9124;
    wire [7:0] _9126;
    wire [5:0] _544;
    wire [7:0] _9120;
    wire [7:0] _9127;
    wire [15:0] _9128;
    wire _9129;
    wire _9152;
    wire [5:0] _546;
    wire [5:0] _9138;
    wire _9139;
    wire [9:0] _9134;
    wire _9136;
    wire _9132;
    wire _548;
    wire _9133;
    wire _9137;
    wire _9140;
    wire _9142;
    wire _9143;
    wire _9144;
    wire _9145;
    wire _9146;
    wire _9148;
    wire _9150;
    wire _549;
    reg g_len_cap_0;
    wire _9153;
    wire _9155;
    wire _550;
    reg g_len_known_0;
    wire [15:0] _2974;
    wire [15:0] _9285;
    wire _3040;
    wire _3036;
    wire _3041;
    wire _3042;
    wire [15:0] _9286;
    wire [15:0] _9287;
    wire [15:0] _9288;
    wire [15:0] _9279;
    wire [15:0] _9280;
    wire [15:0] _9281;
    wire [5:0] _552;
    wire [5:0] _9270;
    wire _7268;
    wire _554;
    wire _9254;
    wire [15:0] _556;
    wire [15:0] _558;
    wire _9157;
    wire _9158;
    wire _9159;
    wire _9161;
    wire _559;
    reg g_prev_0;
    wire _3914;
    wire _9163;
    wire _9164;
    wire _560;
    reg _3910;
    wire _3906;
    wire _2883;
    wire [17:0] _2878;
    wire [18:0] _2872;
    reg [18:0] _2875;
    wire _2876;
    wire _2877;
    wire [18:0] _2879;
    wire [17:0] _2870;
    wire _2868;
    wire _2869;
    wire [18:0] _2871;
    wire _2880;
    wire [17:0] _2865;
    wire _2860;
    wire _2859;
    wire _2861;
    wire [16:0] _2855;
    wire _2848;
    wire [1:0] _2849;
    wire [3:0] _2850;
    wire [7:0] _2851;
    wire [15:0] _2852;
    wire [16:0] _2853;
    wire [16:0] _2846;
    wire [16:0] _2854;
    wire _2839;
    wire _9233;
    wire _9230;
    wire _9231;
    wire _9232;
    wire _2907;
    wire _2908;
    wire [15:0] _2845;
    wire [15:0] _9215;
    wire [15:0] _9216;
    wire [15:0] _9217;
    wire [15:0] _9219;
    wire [15:0] _9220;
    wire [15:0] _9222;
    wire _9198;
    wire [16:0] _9190;
    reg [16:0] _9193;
    wire [16:0] _9184;
    wire [16:0] _9186;
    reg [16:0] _9189;
    wire [7:0] _562;
    wire [8:0] _9202;
    wire [7:0] _9204;
    wire [7:0] _9205;
    wire [7:0] _9206;
    wire [7:0] _9208;
    wire [7:0] _563;
    reg [7:0] _9173;
    wire [8:0] _9201;
    wire [8:0] _9203;
    wire _9209;
    wire _9210;
    wire _9211;
    wire _9213;
    wire _564;
    reg g_extra_0;
    wire [16:0] _9194;
    wire [16:0] _9180;
    wire _9195;
    wire _2910;
    wire _2911;
    wire _9178;
    wire _2903;
    wire _2902;
    wire _2904;
    wire _9177;
    wire _9179;
    wire _9196;
    wire _2800;
    wire _2801;
    wire _2802;
    wire _9199;
    wire _9175;
    wire _9174;
    wire _9176;
    wire _9200;
    wire [15:0] _9224;
    wire _9169;
    wire _9166;
    wire _9165;
    wire _9167;
    wire _9168;
    wire _9170;
    wire [15:0] _9225;
    wire [15:0] _9227;
    wire [15:0] _565;
    reg [15:0] g_ph_0;
    wire _2906;
    wire _2833;
    wire _2832;
    wire _2831;
    wire _2830;
    wire _2829;
    wire _2828;
    wire _2827;
    wire [7:0] _567;
    reg [7:0] _2825;
    wire _2826;
    reg _2834;
    reg _2837;
    wire _2838;
    wire _2857;
    wire _2858;
    wire _2909;
    wire [17:0] _2899;
    wire _2897;
    wire _2898;
    wire [18:0] _2900;
    wire [17:0] _2895;
    wire [14:0] _2886;
    wire [15:0] _2887;
    reg [15:0] _2890;
    wire [18:0] _2892;
    wire _2893;
    wire _2894;
    wire [18:0] _2896;
    wire _2901;
    wire _9228;
    wire _9229;
    wire _9234;
    wire _9235;
    wire _9237;
    wire _568;
    reg g_hoff_0;
    wire _2840;
    wire [16:0] _2856;
    wire [18:0] _2862;
    wire _2863;
    wire _2864;
    wire [18:0] _2866;
    wire [17:0] _2818;
    wire [18:0] _2811;
    wire [15:0] _570;
    wire [14:0] _2807;
    wire [18:0] _2809;
    wire [18:0] _2812;
    reg [18:0] _2815;
    wire _2816;
    wire _2817;
    wire [18:0] _2819;
    wire _2867;
    wire _2881;
    wire _1215;
    wire _2804;
    wire _2803;
    wire _2805;
    wire _2882;
    wire _2884;
    wire _9162;
    wire _9239;
    wire _9241;
    wire _9243;
    wire _571;
    reg _3904;
    wire _3900;
    wire _3901;
    wire _3905;
    wire _3907;
    wire _3911;
    wire _3899;
    wire _3915;
    wire [15:0] _9244;
    wire [15:0] _9245;
    wire [15:0] _9246;
    wire [15:0] _9248;
    wire [15:0] _572;
    reg [15:0] g_sr_0;
    wire [14:0] _7246;
    wire [15:0] _7247;
    wire [15:0] _7248;
    wire [15:0] _7249;
    wire _7251;
    wire _574;
    wire _7241;
    wire _7242;
    wire _7252;
    wire _9250;
    wire _9251;
    wire _9252;
    wire _9253;
    wire _9255;
    wire _575;
    reg g_hunt_0;
    wire _7266;
    wire _7265;
    wire _7267;
    wire _7269;
    wire _7270;
    wire [5:0] _9271;
    wire _3035;
    wire [5:0] _9272;
    wire [5:0] _9273;
    wire [5:0] _9264;
    wire [5:0] _9265;
    wire [5:0] _9266;
    wire [5:0] _9267;
    wire [5:0] _9268;
    wire [5:0] _9274;
    wire [5:0] _9275;
    wire [5:0] _9277;
    wire [5:0] _576;
    reg [5:0] g_left_0;
    wire _3083;
    wire _3084;
    wire _3078;
    wire _3085;
    wire [15:0] _9282;
    wire [15:0] _9283;
    wire [15:0] _9289;
    wire [15:0] _9291;
    wire [15:0] _577;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2962;
    wire _2976;
    wire _2982;
    wire _4641;
    wire _4643;
    wire _9292;
    wire _9293;
    wire _9294;
    wire _9298;
    wire _9300;
    wire _9302;
    wire _578;
    reg _3672;
    wire _9304;
    wire _579;
    wire _2755;
    wire _2756;
    wire _2757;
    wire _2758;
    wire _2759;
    wire _2761;
    wire _2953;
    wire [2:0] _9322;
    wire [2:0] _9340;
    wire [2:0] _9342;
    wire [2:0] _580;
    reg [2:0] g_run_0;
    wire _2960;
    wire [1:0] _582;
    wire _2955;
    wire _2956;
    wire _2961;
    wire _3924;
    wire _9355;
    wire _9344;
    wire _9356;
    wire _9358;
    wire _583;
    reg g_slip_0;
    wire [1:0] _585;
    wire _2792;
    wire _2789;
    reg _2786;
    wire _2779;
    wire _2778;
    wire _2777;
    wire _2776;
    wire _2775;
    wire _2774;
    wire _2773;
    wire [4:0] _587;
    reg [4:0] _719;
    wire [7:0] _2769;
    wire [7:0] _2770;
    wire _2764;
    wire _2765;
    wire [7:0] _2766;
    wire [7:0] _2767;
    wire [7:0] _2768;
    wire [7:0] _2771;
    wire _2772;
    wire [2:0] _589;
    reg _2780;
    reg _2783;
    wire _2787;
    wire _2788;
    wire _2790;
    wire _2793;
    wire _2794;
    wire _2798;
    wire _3008;
    wire _3032;
    wire _591;
    wire _2762;
    wire _593;
    wire _2763;
    wire _3033;
    wire _2752;
    wire _3007;
    wire _3034;
    wire [1:0] _9422;
    wire _3073;
    wire _3068;
    wire _3069;
    wire _3070;
    wire _3071;
    wire _3074;
    wire [1:0] _9424;
    wire _9261;
    wire _9256;
    wire _9257;
    wire _9258;
    wire _9259;
    wire _9262;
    wire [1:0] _9431;
    wire _3060;
    wire _3055;
    wire _3056;
    wire _3057;
    wire _3058;
    wire _3061;
    wire [1:0] _9438;
    wire _3868;
    wire _3869;
    wire _3870;
    wire _3871;
    wire _3872;
    wire _3873;
    wire _3874;
    wire _3856;
    wire _3851;
    wire _3852;
    wire _3853;
    wire _3854;
    wire _3857;
    wire _3863;
    wire _3875;
    wire [1:0] _9440;
    wire [1:0] _594;
    reg [1:0] g_mode_0;
    wire _2754;
    wire _3668;
    wire _8046;
    wire _8041;
    wire _8042;
    wire _8043;
    wire _8044;
    wire _8047;
    wire _9446;
    wire _8032;
    wire _8033;
    wire _8034;
    wire _8035;
    wire _8036;
    wire _596;
    wire _8037;
    wire _8038;
    wire _8029;
    wire _8024;
    wire _8025;
    wire _8026;
    wire _8027;
    wire _8030;
    wire _8031;
    wire _8039;
    wire [2:0] _2273;
    wire [2:0] _2272;
    wire [2:0] _2271;
    wire [2:0] _2270;
    reg [2:0] f_w_tx_pin;
    wire _9441;
    wire _9442;
    wire [2:0] _9444;
    wire [2:0] f_lane_cmd;
    wire _8022;
    wire _8017;
    wire _8018;
    wire _8019;
    wire _8020;
    wire _8023;
    wire _8040;
    wire _9448;
    wire _598;
    reg _3666;
    wire _600;
    wire _3662;
    wire _602;
    wire _3663;
    wire _3667;
    wire _3669;
    wire _3674;
    wire _3679;
    wire f_pkt_tx_req0;
    wire _3699;
    wire _3700;
    wire _3658;
    wire _604;
    wire _3657;
    wire f_store_we;
    wire _3647;
    wire _3648;
    reg [5:0] _9514;
    wire [5:0] _606;
    wire [5:0] _608;
    wire [5:0] _9510;
    wire [5:0] _1396;
    wire [5:0] _2070;
    wire [5:0] _1384;
    wire [5:0] _1856;
    wire [5:0] _1429;
    reg [5:0] _6680;
    wire _6681;
    wire _6682;
    wire [5:0] _9507;
    reg [5:0] _9456;
    wire [5:0] _610;
    wire [5:0] _612;
    wire [5:0] _9449;
    wire [5:0] _9450;
    wire [5:0] _613;
    reg [5:0] x_o47;
    wire [5:0] _9457;
    wire [5:0] x_v47;
    wire [1:0] f_policy;
    wire _9504;
    wire [5:0] _9505;
    wire [5:0] _9506;
    wire [5:0] _9508;
    wire [5:0] _9497;
    wire [5:0] _9496;
    wire _5964;
    wire _5962;
    reg _9468;
    wire _9459;
    wire _9458;
    wire _9460;
    wire _9462;
    wire _615;
    reg x_o55;
    wire _9469;
    wire f_cmp_n;
    wire x_v55;
    wire f_cmp_n1;
    wire _5961;
    wire _5958;
    wire _5919;
    wire _5917;
    wire _5920;
    wire _5956;
    wire _5957;
    wire _5959;
    reg _9480;
    wire _9471;
    wire _9470;
    wire _9472;
    wire _9474;
    wire _617;
    reg x_o54;
    wire _9481;
    wire f_cmp_c;
    wire x_v54;
    wire _5953;
    wire _5950;
    wire _5951;
    wire _5954;
    wire _5955;
    wire f_cmp_c1;
    wire _5949;
    wire _5947;
    reg _9492;
    wire _9483;
    wire _9482;
    wire _9484;
    wire _9486;
    wire _619;
    reg x_o53;
    wire _9493;
    wire f_cmp_z;
    wire x_v53;
    wire _5884;
    wire f_cmp_z1;
    wire [15:0] _5882;
    wire [2:0] _5883;
    reg _5965;
    wire [5:0] _9498;
    wire [5:0] _9499;
    wire [5:0] _9500;
    wire [5:0] _9501;
    wire _9495;
    wire [5:0] _9502;
    wire _9494;
    wire [5:0] _9509;
    wire [5:0] _9511;
    wire [5:0] _621;
    reg [5:0] x_o2;
    wire [5:0] _9515;
    wire [5:0] x_v2;
    wire [5:0] _1642;
    wire _3644;
    wire _3645;
    wire _3646;
    wire f_late_leaves;
    wire _3650;
    wire _3642;
    wire _3643;
    wire _3651;
    wire _3638;
    wire _3639;
    wire _3640;
    wire f_fetch_rd;
    wire _3656;
    wire _3660;
    wire _3661;
    wire _3701;
    wire _3741;
    wire _8224;
    wire f_tb_rd;
    wire _2528;
    wire _2525;
    wire _2526;
    wire _2529;
    wire f_tb_store;
    wire _2512;
    wire [1:0] _2489;
    wire [1:0] _2488;
    wire [1:0] _2487;
    wire [1:0] _2486;
    reg [1:0] _2490;
    wire _2510;
    wire _2513;
    wire [1:0] _2505;
    wire _2507;
    wire _2508;
    wire f_tb_load;
    wire [1:0] _2628;
    wire _2630;
    wire f_tb_addr;
    wire [1:0] _2624;
    wire _2626;
    wire _2266;
    wire _2265;
    wire _2264;
    wire _2263;
    reg _2267;
    wire _2503;
    wire _2501;
    wire _2499;
    wire _2502;
    wire _2504;
    wire f_tb_home;
    wire _2632;
    wire _2633;
    wire _2634;
    wire _7851;
    wire _9517;
    wire _624;
    wire [2:0] _2717;
    wire _2719;
    wire _2714;
    wire _2715;
    wire _2716;
    wire _2720;
    wire _2721;
    wire f_cmp_ptr;
    wire _9519;
    wire _8391;
    wire _8392;
    wire _9521;
    wire [5:0] _626;
    wire _2744;
    wire _2745;
    wire _2746;
    wire _2747;
    wire _3592;
    wire _9523;
    wire _627;
    reg f_tb_infl;
    wire [7:0] _9524;
    wire [7:0] _628;
    reg [7:0] f_tb_q;
    wire [7:0] _5894;
    reg [7:0] _9552;
    wire [3:0] _9542;
    wire [3:0] _9541;
    wire [7:0] _9543;
    wire [1:0] _9539;
    wire [5:0] _9538;
    wire [7:0] _9540;
    wire _9536;
    wire [6:0] _9535;
    wire [7:0] _9537;
    reg [7:0] _9544;
    wire [3:0] _9532;
    wire [3:0] _9531;
    wire [7:0] _9533;
    wire [5:0] _9529;
    wire [1:0] _9528;
    wire [7:0] _9530;
    wire [6:0] _9526;
    reg [7:0] _7377;
    wire [3:0] _7360;
    wire [7:0] _7361;
    wire [5:0] _7356;
    wire [7:0] _7357;
    wire [6:0] _7352;
    wire [7:0] _7353;
    wire _630;
    wire [1:0] _7347;
    wire [3:0] _7348;
    wire [7:0] _7349;
    wire [7:0] _7350;
    wire _7346;
    wire [7:0] _7354;
    wire _7345;
    wire [7:0] _7358;
    wire _7344;
    wire [7:0] _7362;
    wire [7:0] _7378;
    wire _9525;
    wire [7:0] _9527;
    wire [1:0] _7370;
    wire [4:0] _632;
    wire [2:0] _7367;
    wire [2:0] _7343;
    wire _7368;
    wire [1:0] _7371;
    wire [4:0] _7341;
    wire [4:0] _7340;
    wire [4:0] _7339;
    wire [4:0] _7338;
    wire [4:0] _7337;
    wire [4:0] _7336;
    wire [4:0] _7335;
    wire [39:0] _634;
    wire [4:0] _7334;
    wire [2:0] _2289;
    wire [2:0] _2288;
    wire [2:0] _2287;
    wire [2:0] _2286;
    reg [2:0] f_w_rx_pin;
    reg [4:0] _7342;
    wire [1:0] _7363;
    wire _7365;
    wire _7366;
    wire [1:0] _7372;
    reg [7:0] _9534;
    wire [99:0] _1395;
    wire [1:0] _2281;
    wire [99:0] _1383;
    wire [1:0] _2280;
    wire [1:0] _2279;
    wire [1:0] _2278;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    reg [7:0] _9545;
    wire [7:0] _9546;
    wire [7:0] _635;
    reg [7:0] x_o12;
    wire [7:0] _9553;
    wire [7:0] f_rx_sr;
    wire [7:0] x_v12;
    reg [7:0] _9573;
    wire [2:0] _9559;
    wire _9561;
    wire _9556;
    wire _9557;
    wire _9558;
    wire _9562;
    wire [7:0] _9563;
    wire [7:0] _9564;
    wire _9554;
    wire [7:0] _9565;
    wire [7:0] _9567;
    wire [7:0] _637;
    reg [7:0] f_cmp_o3;
    wire [7:0] x_o49;
    wire [7:0] _9574;
    wire [7:0] f_cmp_r3;
    wire [7:0] x_v49;
    reg [7:0] _9594;
    wire [2:0] _9580;
    wire _9582;
    wire _9577;
    wire _9578;
    wire _9579;
    wire _9583;
    wire [7:0] _9584;
    wire [7:0] _9585;
    wire _9575;
    wire [7:0] _9586;
    wire [7:0] _9588;
    wire [7:0] _639;
    reg [7:0] f_cmp_o2;
    wire [7:0] x_o50;
    wire [7:0] _9595;
    wire [7:0] f_cmp_r2;
    wire [7:0] x_v50;
    reg [7:0] _9615;
    wire [2:0] _9601;
    wire _9603;
    wire _9598;
    wire _9599;
    wire _9600;
    wire _9604;
    wire [7:0] _9605;
    wire [7:0] _9606;
    wire _9596;
    wire [7:0] _9607;
    wire [7:0] _9609;
    wire [7:0] _641;
    reg [7:0] f_cmp_o1;
    wire [7:0] x_o51;
    wire [7:0] _9616;
    wire [7:0] f_cmp_r1;
    wire [7:0] x_v51;
    reg [7:0] _9636;
    wire [2:0] _9622;
    wire _9624;
    wire _9619;
    wire _9620;
    wire _9621;
    wire _9625;
    wire [7:0] _9626;
    wire [7:0] _9627;
    wire _9617;
    wire [7:0] _9628;
    wire [7:0] _9630;
    wire [7:0] _643;
    reg [7:0] f_cmp_o0;
    wire [7:0] x_o52;
    wire [7:0] _9637;
    wire [7:0] f_cmp_r0;
    wire [7:0] x_v52;
    wire [2:0] _5885;
    reg [7:0] f_cmp_a;
    wire gnd;
    wire [8:0] _5902;
    wire [8:0] _5926;
    wire [8:0] _5938;
    wire [7:0] _5939;
    reg [7:0] f_cmp_res;
    wire [2:0] _9655;
    wire [2:0] _9656;
    wire [1:0] _9648;
    wire [2:0] _9649;
    wire [2:0] _646;
    wire [2:0] _9650;
    wire [1:0] _9646;
    wire [2:0] _9647;
    wire [2:0] _9651;
    wire [2:0] _9652;
    wire [2:0] _9653;
    wire [2:0] _9654;
    wire [2:0] _9657;
    wire [2:0] _9642;
    wire _9644;
    wire [2:0] _2712;
    wire _9639;
    wire _9640;
    wire _9641;
    wire _9645;
    wire [2:0] _9658;
    wire [2:0] _9660;
    wire [2:0] _647;
    reg [2:0] f_wires;
    wire [7:0] _723;
    wire [7:0] _724;
    wire [7:0] _649;
    wire [7:0] _651;
    wire [7:0] f_alt;
    wire [7:0] _712;
    wire [7:0] _653;
    reg [7:0] _703;
    reg [7:0] f_pins_c;
    wire [7:0] _713;
    wire [7:0] f_pins_s;
    wire [7:0] _1437;
    wire [7:0] _1439;
    wire _1441;
    wire [99:0] _1374;
    wire [5:0] _1375;
    wire _1377;
    wire f_valid1;
    wire _1442;
    wire _1450;
    wire _1572;
    wire _1582;
    wire _1627;
    wire _1628;
    wire _1632;
    wire _1633;
    wire f_fire1;
    wire [1:0] _2087;
    wire [1:0] f_winner;
    reg [2:0] _7526;
    wire [2:0] f_a_rst;
    wire _9661;
    wire _690;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _9662;
    wire [15:0] _9678;
    wire [15:0] _9680;
    wire [15:0] _654;
    reg [15:0] ck0_reg;
    wire [15:0] x_o10;
    wire [15:0] _9687;
    wire [15:0] f_clk0;
    wire [15:0] x_v10;
    reg [15:0] _4422;
    wire [15:0] _4421;
    wire _4423;
    wire [1:0] _4416;
    wire _4418;
    wire _4419;
    wire _4414;
    wire _786;
    wire _783;
    wire _784;
    wire f_late;
    wire _4412;
    wire _4413;
    wire _4415;
    wire _4420;
    wire _4424;
    wire _4426;
    wire _4436;
    wire f_viol_now;
    wire [2:0] _9703;
    wire [2:0] _9706;
    wire _8388;
    wire [23:0] _2710;
    wire [23:0] _2709;
    wire [23:0] _2708;
    wire [23:0] _2707;
    wire [23:0] _2706;
    wire [23:0] _2705;
    wire [23:0] _2704;
    reg [23:0] f_cmp_op;
    wire _8386;
    wire _8389;
    wire [2:0] _9694;
    wire [2:0] _9692;
    wire _2702;
    wire f_cmp_run;
    wire [2:0] _9695;
    wire _9690;
    wire [2:0] _9696;
    wire _9689;
    wire [2:0] _9707;
    wire _9688;
    wire [2:0] _9715;
    wire [2:0] _9717;
    wire [2:0] _656;
    reg [2:0] x_o1;
    wire [2:0] _9724;
    wire [2:0] f_beat;
    wire [2:0] x_v1;
    wire _9730;
    wire f_in_compute;
    wire _9728;
    wire _9731;
    wire [127:0] _9732;
    wire _9727;
    wire [127:0] _9733;
    wire _9726;
    wire [127:0] _9736;
    wire _9725;
    wire [127:0] _9738;
    wire [127:0] _658;
    reg [127:0] x_o3;
    wire [127:0] _9742;
    wire [127:0] x_v3;
    wire [511:0] f_rec;
    wire [99:0] _695;
    wire [5:0] _696;
    wire _698;
    wire f_valid0;
    wire _732;
    wire _776;
    wire _1143;
    wire _1305;
    wire _1360;
    wire _1361;
    wire _1367;
    wire _1420;
    wire f_fire0;
    wire _1649;
    wire _1863;
    wire _2077;
    wire _9743;
    wire f_in_eval;
    wire _9744;
    wire _9745;
    wire _9752;
    wire _660;
    reg _3866;
    wire _3867;
    wire _6220;
    reg _3860;
    wire _3861;
    wire _662;
    wire _3862;
    wire f_stop_me;
    wire [1:0] _9780;
    wire [1:0] _9782;
    wire [1:0] _663;
    reg [1:0] x_o0;
    wire [1:0] _9786;
    wire [1:0] x_v0;
    wire _3585;
    wire _3590;
    wire _666;
    wire _6537;
    wire _6539;
    wire _9788;
    wire _9798;
    wire _667;
    reg f_sweeping;
    wire _9811;
    wire _668;
    reg f_image_valid;
    wire _670;
    wire _2647;
    wire _2686;
    wire _2689;
    wire _2694;
    wire vdd;
    wire _672;
    wire _674;
    wire _9812;
    wire _9813;
    wire _675;
    reg _709;
    wire f_slot;
    wire _2643;
    wire _2695;
    wire f_start_ok;
    wire [7:0] _9966;
    wire [7:0] _676;
    reg [7:0] _9969;
    wire [7:0] _677;
    wire _679;
    wire [1:0] _4210;
    wire [3:0] _4211;
    wire [7:0] _4212;
    wire [7:0] _681;
    wire [7:0] _4213;
    wire [7:0] _4214;
    wire [7:0] f_pout;
    wire _4218;
    wire [2:0] _4209;
    reg _4225;
    wire [23:0] _683;
    wire [2:0] _4206;
    wire [7:0] _685;
    wire _4205;
    wire [3:0] _4207;
    wire _4208;
    wire _4236;
    wire [7:0] _4349;
    wire [7:0] _9971;
    assign _3494 = 4'b0000;
    assign _3523 = 3'b000;
    assign _3524 = { f_slot,
                     _3523 };
    assign _3521 = 3'b001;
    assign _3522 = { f_slot,
                     _3521 };
    assign _3525 = _2485 ? _3524 : _3522;
    assign _3518 = 3'b010;
    assign _3519 = { f_slot,
                     _3518 };
    assign _3516 = 3'b011;
    assign _3517 = { f_slot,
                     _3516 };
    assign _3520 = _2547 ? _3519 : _3517;
    assign _3526 = _2519 ? _3525 : _3520;
    assign _3512 = 3'b100;
    assign _3513 = { f_slot,
                     _3512 };
    assign _3510 = 3'b101;
    assign _3511 = { f_slot,
                     _3510 };
    assign _3514 = _2623 ? _3513 : _3511;
    assign _3506 = _626[2:2];
    assign _3508 = { _3506,
                     _3521 };
    assign _3503 = _626[2:2];
    assign _3505 = { _3503,
                     _3518 };
    assign _3509 = _3006 ? _3508 : _3505;
    assign _3515 = _2750 ? _3514 : _3509;
    assign _3527 = _2594 ? _3526 : _3515;
    assign _3499 = _626[3:3];
    assign _3501 = { _3499,
                     _3521 };
    assign _3496 = _626[3:3];
    assign _3498 = { _3496,
                     _3518 };
    assign _3502 = _3372 ? _3501 : _3498;
    assign _3528 = _3122 ? _3527 : _3502;
    assign _3529 = _3492 ? _3528 : _3495;
    assign _3531 = _63 ? _3494 : _3529;
    assign _1 = _3531;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3495 <= _3494;
        else
            _3495 <= _1;
    end
    assign _3489 = 1'b0;
    assign _3532 = 1'b1;
    assign _3491 = ~ _3490;
    assign _3479 = _626[3:3];
    assign _3478 = _626[0:0];
    assign _3480 = _3478 ^ _3479;
    assign _3481 = _679 & _3480;
    assign _3482 = ~ _3481;
    assign _3474 = _626[3:3];
    assign _3473 = _626[1:1];
    assign _3475 = _3473 ^ _3474;
    assign _3476 = _679 & _3475;
    assign _3477 = ~ _3476;
    assign _3483 = _534 ? _3482 : _3477;
    assign _3484 = ~ _3483;
    assign _3470 = _514 & _530;
    assign _3471 = ~ _3470;
    assign _3472 = _3469 & _3471;
    assign _3485 = _3472 & _3484;
    assign _3367 = _626[3:3];
    assign _3366 = _626[0:0];
    assign _3368 = _3366 ^ _3367;
    assign _3369 = _679 & _3368;
    assign _3370 = ~ _3369;
    assign _3371 = ~ _3370;
    assign _3362 = ~ _530;
    assign _3363 = _514 & _3362;
    assign _3364 = ~ _3363;
    assign _3365 = _3361 & _3364;
    assign _3372 = _3365 & _3371;
    assign _3486 = _3372 | _3485;
    assign _3113 = _626[2:2];
    assign _3112 = _626[0:0];
    assign _3114 = _3112 ^ _3113;
    assign _3115 = _679 & _3114;
    assign _3116 = ~ _3115;
    assign _3108 = _626[2:2];
    assign _3107 = _626[1:1];
    assign _3109 = _3107 ^ _3108;
    assign _3110 = _679 & _3109;
    assign _3111 = ~ _3110;
    assign _3117 = _534 ? _3116 : _3111;
    assign _3118 = ~ _3117;
    assign _3104 = _602 & _600;
    assign _3105 = ~ _3104;
    assign _3106 = _3103 & _3105;
    assign _3119 = _3106 & _3118;
    assign _3001 = _626[2:2];
    assign _3000 = _626[0:0];
    assign _3002 = _3000 ^ _3001;
    assign _3003 = _679 & _3002;
    assign _3004 = ~ _3003;
    assign _3005 = ~ _3004;
    assign _2996 = ~ _600;
    assign _2997 = _602 & _2996;
    assign _2998 = ~ _2997;
    assign _2999 = _2995 & _2998;
    assign _3006 = _2999 & _3005;
    assign _3120 = _3006 | _3119;
    assign _2748 = ~ _2747;
    assign _2636 = 2'b11;
    assign _2637 = _2490 == _2636;
    assign _2635 = f_tb_home | f_tb_addr;
    assign _2638 = _2635 & _2637;
    assign _2639 = ~ _2638;
    assign _2640 = _2634 & _2639;
    assign _2722 = _2640 | _2721;
    assign _2743 = _2722 | _2742;
    assign _2749 = _2743 & _2748;
    assign _2617 = _626[3:3];
    assign _2618 = _2617 ^ f_slot;
    assign _2619 = _679 & _2618;
    assign _2620 = ~ _2619;
    assign _2621 = ~ _2620;
    assign _2614 = 3'b111;
    assign _2615 = f_lane_cmd == _2614;
    assign _2616 = _2077 & _2615;
    assign _2622 = _2616 & _2621;
    assign _2607 = _626[3:3];
    assign _2608 = _2607 ^ f_slot;
    assign _2609 = _679 & _2608;
    assign _2610 = ~ _2609;
    assign _2611 = ~ _2610;
    assign _2604 = 3'b110;
    assign _2605 = f_lane_cmd == _2604;
    assign _2606 = _2077 & _2605;
    assign _2612 = _2606 & _2611;
    assign _2598 = _626[3:3];
    assign _2599 = _2598 ^ f_slot;
    assign _2600 = _679 & _2599;
    assign _2601 = ~ _2600;
    assign _2602 = ~ _2601;
    assign _2596 = f_lane_cmd == _3510;
    assign _2597 = _2077 & _2596;
    assign _2603 = _2597 & _2602;
    assign _2613 = _2603 | _2612;
    assign _2623 = _2613 | _2622;
    assign _2750 = _2623 | _2749;
    assign _3121 = _2750 | _3120;
    assign _2585 = _626[2:2];
    assign _2586 = _2585 ^ f_slot;
    assign _2587 = _679 & _2586;
    assign _2588 = ~ _2587;
    assign _2589 = ~ _2588;
    assign _2583 = f_lane_cmd == _3516;
    assign _2584 = _2077 & _2583;
    assign _2590 = _2584 & _2589;
    assign _2575 = _626[2:2];
    assign _2576 = _2575 ^ f_slot;
    assign _2577 = _679 & _2576;
    assign _2578 = ~ _2577;
    assign _2579 = ~ _2578;
    assign _2573 = f_lane_cmd == _3518;
    assign _2574 = _2077 & _2573;
    assign _2580 = _2574 & _2579;
    assign _2566 = _626[2:2];
    assign _2567 = _2566 ^ f_slot;
    assign _2568 = _679 & _2567;
    assign _2569 = ~ _2568;
    assign _2570 = ~ _2569;
    assign _2564 = f_lane_cmd == _3521;
    assign _2565 = _2077 & _2564;
    assign _2571 = _2565 & _2570;
    assign _2581 = _2571 | _2580;
    assign _2591 = _2581 | _2590;
    assign _2557 = _626[2:2];
    assign _2558 = _2557 ^ f_slot;
    assign _2559 = _679 & _2558;
    assign _2560 = ~ _2559;
    assign _2561 = ~ _2560;
    assign _2551 = _626[3:3];
    assign _2552 = _2551 ^ f_slot;
    assign _2553 = _679 & _2552;
    assign _2554 = ~ _2553;
    assign _2555 = ~ _2554;
    assign _2549 = f_lane_cmd == _3512;
    assign _2550 = _2077 & _2549;
    assign _2556 = _2550 & _2555;
    assign _2562 = _2556 & _2561;
    assign _2592 = _2562 | _2591;
    assign _2544 = 2'b01;
    assign _2545 = _230 == _2544;
    assign _2546 = ~ _2545;
    assign _2542 = ~ _1168;
    assign _2543 = _2541 & _2542;
    assign _2547 = _2543 & _2546;
    assign _2593 = _2547 | _2592;
    assign _2517 = ~ _1160;
    assign _2515 = ~ f_tb_load;
    assign _2498 = f_act_en & _2497;
    assign _2516 = _2498 & _2515;
    assign _2518 = _2516 & _2517;
    assign _2482 = 8'b00000000;
    assign _2480 = ~ _2479;
    assign _2311 = _2261 | _2310;
    assign _2481 = _2311 & _2480;
    assign _2483 = _2481 == _2482;
    assign _2484 = ~ _2483;
    assign _2082 = f_act_en & f_drive;
    assign _2485 = _2082 & _2484;
    assign _2519 = _2485 | _2518;
    assign _2594 = _2519 | _2593;
    assign _3122 = _2594 | _3121;
    assign _3487 = _3122 | _3486;
    assign _3492 = _3487 & _3491;
    assign _3533 = _3492 ? _3532 : _3490;
    assign _3535 = _63 ? _3489 : _3533;
    assign _3 = _3535;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3490 <= _3489;
        else
            _3490 <= _3;
    end
    assign _3542 = f_slot ? x_v2 : x_o2;
    assign _3536 = { _679,
                     _679 };
    assign _3537 = { _3536,
                     _3536 };
    assign _3538 = { _3537,
                     _3536 };
    assign _3543 = _3538 & _3542;
    assign _3550 = f_slot ? x_v0 : x_o0;
    assign _3552 = _3550 == _2636;
    assign _3547 = f_slot ? x_v0 : x_o0;
    assign _3549 = _3547 == _2544;
    assign _3553 = _3549 | _3552;
    assign _3554 = _679 & _3553;
    assign _3574 = f_slot ? x_v6 : x_o6;
    assign _3570 = f_slot ? x_v5 : x_o5;
    assign _3566 = f_slot ? x_v4 : x_o4;
    assign _3562 = f_slot ? x_v3 : x_o3;
    assign _3575 = { _3562,
                     _3566,
                     _3570,
                     _3574 };
    assign _3576 = _3575[51:51];
    assign _3556 = 2'b10;
    assign _3555 = f_slot ? x_v0 : x_o0;
    assign _3557 = _3555 == _3556;
    assign _3558 = _679 & _3557;
    assign _3577 = _3558 & _3576;
    assign _3578 = _679 & _79;
    assign _3580 = 2'b00;
    assign _3579 = f_slot ? x_v0 : x_o0;
    assign _3581 = _3579 == _3580;
    assign _3582 = ~ _3581;
    assign _3583 = _679 & _3582;
    assign _3591 = ~ _3590;
    assign _3754 = 4'b0001;
    assign _3755 = _3749 + _3754;
    assign _3750 = 4'b1111;
    assign _3751 = _3749 == _3750;
    assign _3752 = ~ _3751;
    assign _3753 = f_tb_lost & _3752;
    assign _3756 = _3753 ? _3755 : _3749;
    assign _3758 = _3592 ? _3494 : _3756;
    assign _11 = _3758;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3749 <= _3494;
        else
            _3749 <= _11;
    end
    assign _3745 = ~ f_tb_acc;
    assign f_tb_lost = _3595 & _3745;
    assign _3765 = ~ f_tb_ok;
    assign _2738 = _2712 == _2614;
    assign _2739 = ~ _2738;
    assign _2735 = ~ _2734;
    assign _2731 = f_cmp_op[12:10];
    assign _2733 = _2731 == _3510;
    assign _2736 = _2733 & _2735;
    assign _2740 = _2736 & _2739;
    assign _2728 = _2712 == _2604;
    assign _2729 = ~ _2728;
    assign _2724 = f_cmp_op[9:7];
    assign _2726 = _2724 == _3510;
    assign _2730 = _2726 & _2729;
    assign _2741 = _2730 | _2740;
    assign _2723 = f_cmp_run & _624;
    assign _2742 = _2723 & _2741;
    assign f_cmp_tbl = _2742 & _2747;
    assign _3759 = f_tb_load & _2747;
    assign _3761 = _3759 | f_cmp_tbl;
    assign _3766 = _3761 & _3765;
    assign _3767 = _3766 | f_tb_lost;
    assign _3772 = _3767 ? _3532 : _3770;
    assign _3774 = _3592 ? _3489 : _3772;
    assign _13 = _3774;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3770 <= _3489;
        else
            _3770 <= _13;
    end
    assign _3809 = tr_full ? _3532 : _3807;
    assign _3810 = _3804 ? _3809 : _3807;
    assign _3812 = _2695 ? _3489 : _3810;
    assign _15 = _3812;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3807 <= _3489;
        else
            _3807 <= _15;
    end
    assign _3822 = f_slot ? x_o16 : x_v16;
    assign _3823 = { _3722,
                     _3682 };
    assign _3850 = _3826 ? _3849 : _3829;
    assign _26 = _3850;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3829 <= _2482;
        else
            _3829 <= _26;
    end
    assign _3926 = _3924 ? _3521 : _3897;
    assign _3896 = f_lane0_out ? _3512 : _3518;
    assign _3897 = _3890 ? _3896 : _3893;
    assign _3927 = _3034 ? _3926 : _3897;
    assign _3929 = _3061 ? _3523 : _3927;
    assign _3931 = _3875 ? _3523 : _3929;
    assign _29 = _3931;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3893 <= _3523;
        else
            _3893 <= _29;
    end
    assign _4005 = { _1215,
                     _1223,
                     _1231,
                     _1239,
                     gnd,
                     _3893 };
    assign _3998 = _3996 ? _3521 : _3969;
    assign _3968 = f_lane1_out ? _3512 : _3518;
    assign _3969 = _3962 ? _3968 : _3965;
    assign _3999 = _3400 ? _3998 : _3969;
    assign _4001 = _3427 ? _3523 : _3999;
    assign _4003 = _3947 ? _3523 : _4001;
    assign _30 = _4003;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3965 <= _3523;
        else
            _3965 <= _30;
    end
    assign _4004 = { _1249,
                     _1257,
                     _1275,
                     _1292,
                     gnd,
                     _3965 };
    assign _4006 = { _4004,
                     _4005 };
    assign _4046 = 8'b00000001;
    assign _4047 = _4041 + _4046;
    assign _4042 = 8'b11111111;
    assign _4043 = _4041 == _4042;
    assign _4044 = ~ _4043;
    assign _4035 = ~ g_rx_push_0;
    assign _4032 = _3093 == _3523;
    assign _4033 = ~ _4032;
    assign _4029 = _2752 | _1215;
    assign _4026 = ~ _3074;
    assign _4027 = _3875 & _4026;
    assign _4028 = _4027 & _600;
    assign _4030 = _4028 & _4029;
    assign _4034 = _4030 & _4033;
    assign _4036 = _4034 & _4035;
    assign _4025 = _4021 & _4024;
    assign _4037 = _4025 | _4036;
    assign _4038 = _4037 | _71;
    assign _4045 = _4038 & _4044;
    assign _4048 = _4045 ? _4047 : _4041;
    assign _4050 = _37 ? _2482 : _4048;
    assign _32 = _4050;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4041 <= _2482;
        else
            _4041 <= _32;
    end
    assign _4098 = _4092 + _4046;
    assign _4094 = _4092 == _4042;
    assign _4095 = ~ _4094;
    assign _4086 = ~ g_rx_push;
    assign _4083 = _3459 == _3523;
    assign _4084 = ~ _4083;
    assign _4080 = _3124 | _1249;
    assign _4077 = ~ _3440;
    assign _4078 = _3947 & _4077;
    assign _4079 = _4078 & _530;
    assign _4081 = _4079 & _4080;
    assign _4085 = _4081 & _4084;
    assign _4087 = _4085 & _4086;
    assign _4024 = _534 ? _4023 : _1164;
    assign _4075 = _4072 & _4024;
    assign _4076 = _4074 | _4075;
    assign _4088 = _4076 | _4087;
    assign _4089 = _4088 | _70;
    assign _4096 = _4089 & _4095;
    assign _4099 = _4096 ? _4098 : _4092;
    assign _4101 = _37 ? _2482 : _4099;
    assign _33 = _4101;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4092 <= _2482;
        else
            _4092 <= _33;
    end
    assign _4128 = _4122 + _4046;
    assign _4124 = _4122 == _4042;
    assign _4125 = ~ _4124;
    assign _4118 = _4115 & _1164;
    assign _4119 = _4117 | _4118;
    assign _4126 = _4119 & _4125;
    assign _4129 = _4126 ? _4128 : _4122;
    assign _4131 = _37 ? _2482 : _4129;
    assign _34 = _4131;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4122 <= _2482;
        else
            _4122 <= _34;
    end
    assign _4143 = _4137 + _4046;
    assign _4139 = _4137 == _4042;
    assign _4140 = ~ _4139;
    assign _4141 = _4134 & _4140;
    assign _4144 = _4141 ? _4143 : _4137;
    assign _4146 = _37 ? _2482 : _4144;
    assign _35 = _4146;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4137 <= _2482;
        else
            _4137 <= _35;
    end
    assign _4200 = _4194 + _4046;
    assign _4196 = _4194 == _4042;
    assign _4197 = ~ _4196;
    assign _4191 = f_cov_drop | _4190;
    assign _4198 = _4191 & _4197;
    assign _4201 = _4198 ? _4200 : _4194;
    assign _37 = host_drop_clear;
    assign _4203 = _37 ? _2482 : _4201;
    assign _38 = _4203;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4194 <= _2482;
        else
            _4194 <= _38;
    end
    assign _4204 = { _4194,
                     _4137,
                     _4122,
                     _4092,
                     _4041 };
    assign _4397 = _185 == _2482;
    assign _4398 = ~ _4397;
    assign _4395 = _230 == _2544;
    assign _4399 = _4395 & _4398;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4389 <= _2482;
        else
            _4389 <= _190;
    end
    assign _4380 = _190 & _40;
    assign _4381 = ~ _4380;
    assign _4382 = f_poe & _4381;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4385 <= _2482;
        else
            _4385 <= _4382;
    end
    assign _4367 = ~ _190;
    assign _40 = _4349;
    assign _4368 = _40 & _4367;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4371 <= _2482;
        else
            _4371 <= _4368;
    end
    assign _4386 = _4371 & _4385;
    assign _4390 = _4386 & _4389;
    assign _4392 = _4390 == _2482;
    assign _4393 = ~ _4392;
    assign _4364 = _3512 < f_beat;
    assign _4365 = f_in_fetch & _4364;
    assign _4361 = f_beat == _2614;
    assign _4362 = f_in_compute & _4361;
    assign _4366 = _4362 | _4365;
    assign _4357 = f_rx_used < f_rx_rc;
    assign _4355 = 5'b10000;
    assign _4356 = _4355 < f_rx_used;
    assign _4358 = _4356 | _4357;
    assign _4354 = _4355 < _536;
    assign _4359 = _4354 | _4358;
    assign f_trip_now = { _4359,
                          _4366,
                          _4393,
                          _4399 };
    assign _4401 = trip_r | f_trip_now;
    assign _4403 = _63 ? _3494 : _4401;
    assign _41 = _4403;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            trip_r <= _3494;
        else
            trip_r <= _41;
    end
    assign _4443 = 32'b00000000000000000000000000000000;
    assign _4621 = 32'b00000000010000000000000000000111;
    assign _4619 = _4615[31:31];
    assign _4622 = _4619 ? _4621 : _4443;
    assign _4611 = _4607[31:31];
    assign _4614 = _4611 ? _4621 : _4443;
    assign _4603 = _4599[31:31];
    assign _4606 = _4603 ? _4621 : _4443;
    assign _4595 = _4591[31:31];
    assign _4598 = _4595 ? _4621 : _4443;
    assign _4587 = _4583[31:31];
    assign _4590 = _4587 ? _4621 : _4443;
    assign _4579 = _4575[31:31];
    assign _4582 = _4579 ? _4621 : _4443;
    assign _4571 = _4567[31:31];
    assign _4574 = _4571 ? _4621 : _4443;
    assign _4563 = _4559[31:31];
    assign _4566 = _4563 ? _4621 : _4443;
    assign _4555 = _4551[31:31];
    assign _4558 = _4555 ? _4621 : _4443;
    assign _4547 = _4543[31:31];
    assign _4550 = _4547 ? _4621 : _4443;
    assign _4539 = _4535[31:31];
    assign _4542 = _4539 ? _4621 : _4443;
    assign _4531 = _4527[31:31];
    assign _4534 = _4531 ? _4621 : _4443;
    assign _4523 = _4519[31:31];
    assign _4526 = _4523 ? _4621 : _4443;
    assign _4515 = _4511[31:31];
    assign _4518 = _4515 ? _4621 : _4443;
    assign _4507 = _4503[31:31];
    assign _4510 = _4507 ? _4621 : _4443;
    assign _4499 = _4495[31:31];
    assign _4502 = _4499 ? _4621 : _4443;
    assign _4491 = _4487[31:31];
    assign _4494 = _4491 ? _4621 : _4443;
    assign _4483 = _4479[31:31];
    assign _4486 = _4483 ? _4621 : _4443;
    assign _4475 = _4471[31:31];
    assign _4478 = _4475 ? _4621 : _4443;
    assign _4467 = _4463[31:31];
    assign _4470 = _4467 ? _4621 : _4443;
    assign _4461 = 12'b000000000000;
    assign _4459 = _159[7:0];
    assign _4458 = _159[15:10];
    assign _4456 = { _4411,
                     _4411 };
    assign _4457 = _4455 & _4456;
    assign _4460 = { _4411,
                     _4440,
                     _4450,
                     _4457,
                     _4458,
                     _4459 };
    assign _4462 = { _4460,
                     _4461 };
    assign _4463 = _4444 ^ _4462;
    assign _4464 = _4463[30:0];
    assign _4466 = { _4464,
                     _3489 };
    assign _4471 = _4466 ^ _4470;
    assign _4472 = _4471[30:0];
    assign _4474 = { _4472,
                     _3489 };
    assign _4479 = _4474 ^ _4478;
    assign _4480 = _4479[30:0];
    assign _4482 = { _4480,
                     _3489 };
    assign _4487 = _4482 ^ _4486;
    assign _4488 = _4487[30:0];
    assign _4490 = { _4488,
                     _3489 };
    assign _4495 = _4490 ^ _4494;
    assign _4496 = _4495[30:0];
    assign _4498 = { _4496,
                     _3489 };
    assign _4503 = _4498 ^ _4502;
    assign _4504 = _4503[30:0];
    assign _4506 = { _4504,
                     _3489 };
    assign _4511 = _4506 ^ _4510;
    assign _4512 = _4511[30:0];
    assign _4514 = { _4512,
                     _3489 };
    assign _4519 = _4514 ^ _4518;
    assign _4520 = _4519[30:0];
    assign _4522 = { _4520,
                     _3489 };
    assign _4527 = _4522 ^ _4526;
    assign _4528 = _4527[30:0];
    assign _4530 = { _4528,
                     _3489 };
    assign _4535 = _4530 ^ _4534;
    assign _4536 = _4535[30:0];
    assign _4538 = { _4536,
                     _3489 };
    assign _4543 = _4538 ^ _4542;
    assign _4544 = _4543[30:0];
    assign _4546 = { _4544,
                     _3489 };
    assign _4551 = _4546 ^ _4550;
    assign _4552 = _4551[30:0];
    assign _4554 = { _4552,
                     _3489 };
    assign _4559 = _4554 ^ _4558;
    assign _4560 = _4559[30:0];
    assign _4562 = { _4560,
                     _3489 };
    assign _4567 = _4562 ^ _4566;
    assign _4568 = _4567[30:0];
    assign _4570 = { _4568,
                     _3489 };
    assign _4575 = _4570 ^ _4574;
    assign _4576 = _4575[30:0];
    assign _4578 = { _4576,
                     _3489 };
    assign _4583 = _4578 ^ _4582;
    assign _4584 = _4583[30:0];
    assign _4586 = { _4584,
                     _3489 };
    assign _4591 = _4586 ^ _4590;
    assign _4592 = _4591[30:0];
    assign _4594 = { _4592,
                     _3489 };
    assign _4599 = _4594 ^ _4598;
    assign _4600 = _4599[30:0];
    assign _4602 = { _4600,
                     _3489 };
    assign _4607 = _4602 ^ _4606;
    assign _4608 = _4607[30:0];
    assign _4610 = { _4608,
                     _3489 };
    assign _4615 = _4610 ^ _4614;
    assign _4616 = _4615[30:0];
    assign _4618 = { _4616,
                     _3489 };
    assign _4623 = _4618 ^ _4622;
    assign _4441 = _4411 | _4440;
    assign _4624 = _4441 ? _4623 : _4444;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4406 <= _3489;
        else
            _4406 <= f_start_ok;
    end
    assign _4407 = f_start_ok | _4406;
    assign _4626 = _4407 ? _4443 : _4624;
    assign _43 = _4626;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4444 <= _4443;
        else
            _4444 <= _43;
    end
    assign _3349 = _3319 & _3348;
    assign _3361 = _3349 & _3360;
    assign _2983 = _2953 & _2982;
    assign _2995 = _2983 & _2994;
    assign _4632 = _2995 | _3361;
    assign _4631 = _4630 & f_tx_empty;
    assign _4633 = _4631 | _4632;
    assign _4638 = _4633 ? _3532 : _4636;
    assign _4640 = _63 ? _3489 : _4638;
    assign _45 = _4640;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4636 <= _3489;
        else
            _4636 <= _45;
    end
    assign _4656 = _4630 & _4655;
    assign _4661 = _4656 ? _3532 : _4659;
    assign _4663 = _63 ? _3489 : _4661;
    assign _47 = _4663;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4659 <= _3489;
        else
            _4659 <= _47;
    end
    assign _4664 = { _3708,
                     _3668 };
    assign _4743 = _4739 ? _4731 : _4742;
    assign _4745 = _63 ? _3523 : _4743;
    assign _52 = _4745;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4742 <= _3523;
        else
            _4742 <= _52;
    end
    assign _4738 = ~ _4737;
    assign _4728 = _4672 ? _3521 : _3518;
    assign _4725 = _4695 ? _3516 : _3512;
    assign _4729 = _4690 ? _4728 : _4725;
    assign _4721 = _4707 ? _3510 : _2604;
    assign _4722 = _4709 ? _4721 : _2614;
    assign _4730 = _4703 ? _4729 : _4722;
    assign _4708 = _324 & _534;
    assign _4704 = _604 | _91;
    assign _4705 = _4704 | _57;
    assign _4706 = _4705 | _380;
    assign _4707 = f_sweeping & _4706;
    assign _4709 = _4707 | _4708;
    assign _4715 = _4709 | _4714;
    assign _4697 = _208 & _206;
    assign _4698 = ~ _4697;
    assign _4696 = f_image_valid & _2685;
    assign _4699 = _4696 & _4698;
    assign _4700 = ~ _4699;
    assign _4701 = _670 & _4700;
    assign _4693 = _55[1:1];
    assign _4694 = _4693 & _3708;
    assign _55 = host_lane_we;
    assign _4691 = _55[0:0];
    assign _4692 = _4691 & _3668;
    assign _4695 = _4692 | _4694;
    assign _4702 = _4695 | _4701;
    assign _4684 = _91 | _57;
    assign _4688 = _4684 & f_tw_v;
    assign _4680 = f_s1_v | f_s2_v;
    assign _4681 = _4680 | f_wt_v;
    assign _4676 = _91 & _3590;
    assign _4682 = _4676 & _4681;
    assign _4674 = ~ _3590;
    assign _57 = host_cov_re;
    assign _4673 = _91 | _57;
    assign _4675 = _4673 & _4674;
    assign _4683 = _4675 | _4682;
    assign _4689 = _4683 | _4688;
    assign _4671 = ~ _3590;
    assign _59 = host_two_we;
    assign _61 = host_tbl_we;
    assign _4665 = _604 | _468;
    assign _4666 = _4665 | _466;
    assign _4667 = _4666 | _464;
    assign _4668 = _4667 | _462;
    assign _4669 = _4668 | _61;
    assign _4670 = _4669 | _59;
    assign _4672 = _4670 & _4671;
    assign _4690 = _4672 | _4689;
    assign _4703 = _4690 | _4702;
    assign _4716 = _4703 | _4715;
    assign _4731 = _4716 ? _4730 : _3523;
    assign _4733 = _4731 == _3523;
    assign _4734 = ~ _4733;
    assign _4739 = _4734 & _4738;
    assign _4747 = _4739 ? _3532 : _4737;
    assign _63 = host_err_clear;
    assign _4749 = _63 ? _3489 : _4747;
    assign _64 = _4749;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4737 <= _3489;
        else
            _4737 <= _64;
    end
    assign _4757 = _2695 ? _3489 : _4755;
    assign _4189 = ~ _113;
    assign _4188 = _3790 & tr_full;
    assign _4190 = _4188 & _4189;
    assign _4186 = ~ _4185;
    assign f_cov_drop = _4179 & _4186;
    assign _4750 = f_cov_drop | _4190;
    assign _4755 = _4750 ? _3532 : _4753;
    assign _4758 = f_start_ok ? _4757 : _4755;
    assign _66 = _4758;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4753 <= _3489;
        else
            _4753 <= _66;
    end
    assign _4765 = _2695 ? _3489 : _4763;
    assign _4134 = _404 & _4133;
    assign _4763 = _4134 ? _3532 : _4761;
    assign _4766 = f_start_ok ? _4765 : _4763;
    assign _68 = _4766;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4761 <= _3489;
        else
            _4761 <= _68;
    end
    assign _4805 = _2695 ? _3489 : _4803;
    assign _4779 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4779;
    assign _70 = f_pkt_drop1;
    assign _4790 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4790;
    assign _71 = f_pkt_drop0;
    assign _4797 = _71 | _70;
    assign _4795 = _535 & _4023;
    assign _4116 = ~ _4115;
    assign _4109 = f_eng_wait & f_eng_push;
    assign _4117 = _4109 & _4116;
    assign _4073 = ~ _4072;
    assign _4069 = _4053 & _4068;
    assign _4074 = _4069 & _4073;
    assign _4792 = _4074 | _4117;
    assign _72 = _4792;
    assign _4793 = f_rx_push & _1164;
    assign _4794 = _4793 | _72;
    assign _4796 = _4794 | _4795;
    assign _4798 = _4796 | _4797;
    assign _4803 = _4798 ? _3532 : _4801;
    assign _4806 = f_start_ok ? _4805 : _4803;
    assign _73 = _4806;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4801 <= _3489;
        else
            _4801 <= _73;
    end
    assign _4817 = _2695 ? _3489 : _4815;
    assign _4807 = f_rec[52:52];
    assign _4808 = f_entry_now & _4807;
    assign _4813 = _4808 ? _3532 : _4811;
    assign _77 = host_irq_ack;
    assign _4815 = _77 ? _3489 : _4813;
    assign _4818 = f_start_ok ? _4817 : _4815;
    assign _78 = _4818;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4811 <= _3489;
        else
            _4811 <= _78;
    end
    assign _4857 = _679 & _79;
    assign _4840 = ~ f_slot;
    assign _4828 = f_policy == _2636;
    assign _4830 = _4828 ? _3532 : _80;
    assign _4826 = f_policy == _3580;
    assign _4832 = _4826 ? _3532 : _4830;
    assign _4833 = f_viol_now ? _4832 : _80;
    assign _4834 = _2077 ? _80 : _4833;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4821 <= _3489;
        else
            if (f_slot)
                _4821 <= _81;
    end
    assign _79 = _4821;
    assign _4822 = f_slot ? _79 : _82;
    assign _80 = _4822;
    assign _4824 = x_v0 == _3556;
    assign _4835 = _4824 ? _4834 : _80;
    assign _4837 = f_start_ok ? _3489 : _4835;
    assign _81 = _4837;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4841 <= _3489;
        else
            if (_4840)
                _4841 <= _81;
    end
    assign _82 = _4841;
    assign _4854 = ~ _4853;
    assign _84 = host_tx_wm;
    assign _4848 = _84 < _536;
    assign _4849 = ~ _4848;
    assign _86 = host_tx_wm_en;
    assign _4850 = _86 & _4849;
    assign _4844 = 5'b00001;
    assign _4842 = 5'b00000;
    assign _88 = host_rx_wm;
    assign _4843 = _88 == _4842;
    assign _4845 = _4843 ? _4844 : _88;
    assign _4846 = f_rx_rc < _4845;
    assign _4847 = ~ _4846;
    assign _4851 = _4847 | _4850;
    assign _4855 = _4851 | _4854;
    assign _4856 = _4855 | _82;
    assign _4858 = _4856 | _4857;
    assign _4859 = _4858 | _4811;
    assign _5030 = ~ f_tw_v;
    assign _5028 = ~ f_host_cov_we;
    assign _5027 = ~ f_s2_v;
    assign _5029 = _5027 & _5028;
    assign _5031 = _5029 & _5030;
    assign _5019 = ~ f_sweeping;
    assign _5017 = ~ f_tw_v;
    assign _5015 = ~ f_wt_v;
    assign _5013 = ~ f_s1_v;
    assign _5011 = ~ f_s2_v;
    assign _91 = host_cov_we;
    assign _5010 = _91 & _3590;
    assign _5012 = _5010 & _5011;
    assign _5014 = _5012 & _5013;
    assign _5016 = _5014 & _5015;
    assign _5018 = _5016 & _5017;
    assign f_host_cov_we = _5018 & _5019;
    assign _5021 = f_s2_v | f_host_cov_we;
    assign _5022 = _5021 | f_tw_v;
    assign _4861 = 24'b000000000000000000000000;
    assign _4864 = f_tr_first ? _4861 : f_tr_gap;
    assign _4865 = _3804 ? _4864 : _4862;
    assign _92 = _4865;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4862 <= _4861;
        else
            _4862 <= _92;
    end
    assign _5008 = { _4862,
                     _738 };
    assign _5002 = _122[11:0];
    assign _4999 = _4992 < _4989;
    assign _5000 = f_s2_two & _4999;
    assign _5001 = _5000 ? _4989 : _4992;
    assign _5003 = _5001 < _5002;
    assign _5004 = _5003 ? _5002 : _5001;
    assign _5005 = _4985 ? _5001 : _5004;
    assign _4914 = 12'b111111111111;
    assign _4911 = _4909[11:0];
    assign _4908 = 13'b0000000000000;
    assign _4905 = 9'b000000000;
    assign _4906 = { _4905,
                     _4902 };
    assign _4907 = _4898 - _4906;
    assign _4874 = f_wt_d[3:0];
    assign _4875 = _4183 ? _4874 : _4870;
    assign _93 = _4875;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4902 <= _3494;
        else
            _4902 <= _93;
    end
    assign _4903 = { _4905,
                     _4902 };
    assign _4886 = f_wt_d[17:5];
    assign _4884 = 13'b1111111111111;
    assign _4883 = _4881[12:0];
    assign _4876 = 16'b0001111111111111;
    assign _4882 = _4876 < _4881;
    assign _4885 = _4882 ? _4884 : _4883;
    assign _4887 = _4183 ? _4886 : _4885;
    assign _94 = _4887;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4898 <= _4908;
        else
            _4898 <= _94;
    end
    assign _4904 = _4898 < _4903;
    assign _4909 = _4904 ? _4908 : _4907;
    assign _4895 = 13'b0111111111111;
    assign _4910 = _4895 < _4909;
    assign _4913 = _4910 ? _4914 : _4911;
    assign _4890 = f_wt_d[4:4];
    assign _4888 = 16'b1111111111111111;
    assign _4889 = _4881 == _4888;
    assign _4891 = _4183 ? _4890 : _4889;
    assign _95 = _4891;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4894 <= _3489;
        else
            _4894 <= _95;
    end
    assign _4915 = _4894 ? _4914 : _4913;
    assign _96 = _4915;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4992 <= _4461;
        else
            _4992 <= _96;
    end
    assign _4918 = _4881[11:0];
    assign _4916 = 16'b0000111111111111;
    assign _4917 = _4916 < _4881;
    assign _4920 = _4917 ? _4914 : _4918;
    assign _97 = _4920;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4989 <= _4461;
        else
            _4989 <= _97;
    end
    assign _4993 = _4989 < _4992;
    assign _4994 = f_s2_two & _4993;
    assign _4995 = _4994 ? _4989 : _4992;
    assign _4986 = _122[23:12];
    assign _4996 = _4986 < _4995;
    assign _4997 = _4996 ? _4986 : _4995;
    assign _4985 = _4969 == _2482;
    assign _4998 = _4985 ? _4995 : _4997;
    assign _4981 = _4979[7:0];
    assign _98 = _4172;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_s2_two <= _3489;
        else
            f_s2_two <= _98;
    end
    assign _4977 = f_s2_two ? _3556 : _2544;
    assign _4971 = 7'b0000000;
    assign _4978 = { _4971,
                     _4977 };
    assign _4969 = _122[31:24];
    assign _4970 = { gnd,
                     _4969 };
    assign _4979 = _4970 + _4978;
    assign _4980 = _4979[8:8];
    assign _4983 = _4980 ? _4042 : _4981;
    assign _5006 = { _4983,
                     _4998,
                     _5005 };
    assign _100 = host_cov_wdata;
    assign _5007 = f_s2_v ? _5006 : _100;
    assign _5009 = f_tw_v ? _5008 : _5007;
    always @(posedge _674) begin
        if (_5022)
            _5023[_4968] <= _5009;
    end
    assign _101 = _3815;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4967 <= _2482;
        else
            _4967 <= _101;
    end
    assign _102 = f_s1_addr;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_s2_addr <= _2482;
        else
            f_s2_addr <= _102;
    end
    assign _104 = host_cov_addr;
    assign _4960 = f_s1_v ? f_s1_addr : _104;
    assign _4936 = ~ f_s1_v;
    assign _4932 = ~ _4183;
    assign _4933 = f_wt_v & _4932;
    assign _4181 = ~ f_wt_v;
    assign _4184 = _4181 | _4183;
    assign _106 = host_cov_wait;
    assign _4178 = f_s1_v | f_wt_v;
    assign _4872 = 26'b00000000000000000000000000;
    assign _4867 = ~ f_in_compute;
    assign _4868 = { _4867,
                     _4867 };
    assign _4869 = { _4868,
                     _4868 };
    always @* begin
        case (f_winner)
        0:
            _4866 = f_adjage0;
        1:
            _4866 = f_adjage1;
        2:
            _4866 = f_adjage2;
        default:
            _4866 = f_adjage3;
        endcase
    end
    assign _4870 = _4866 & _4869;
    assign _4927 = _4881 == _4888;
    assign _4923 = _4881[12:0];
    assign _4878 = ~ f_in_compute;
    assign _4879 = { _4878,
                     _4878 };
    always @* begin
        case (f_winner)
        0:
            _4877 = _777;
        1:
            _4877 = _1451;
        2:
            _4877 = _1665;
        default:
            _4877 = _1879;
        endcase
    end
    assign _4880 = _4877 & _4879;
    always @* begin
        case (_4880)
        0:
            _4881 = f_clk0;
        1:
            _4881 = x_v9;
        2:
            _4881 = x_v8;
        default:
            _4881 = x_v8;
        endcase
    end
    assign _4922 = _4876 < _4881;
    assign _4925 = _4922 ? _4884 : _4923;
    assign _4928 = { f_cov_addr,
                     _4925,
                     _4927,
                     _4870 };
    assign _4929 = _4185 ? _4928 : f_wt_d;
    assign _107 = _4929;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_wt_d <= _4872;
        else
            f_wt_d <= _107;
    end
    assign _4930 = f_wt_d[25:18];
    assign _4182 = ~ f_s1_v;
    assign _4183 = f_wt_v & _4182;
    assign _4931 = _4183 ? _4930 : f_cov_addr;
    assign _108 = _4931;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_s1_addr <= _2482;
        else
            f_s1_addr <= _108;
    end
    assign _4165 = f_winner[0:0];
    assign _4166 = f_in_compute ? f_cmp_no : _4165;
    assign _4156 = ~ f_in_compute;
    assign _4155 = f_winner[1:1];
    assign _4157 = _4155 & _4156;
    assign _4164 = _4157 ? _4163 : _4161;
    assign f_cov_addr = { _4164,
                          _4166 };
    assign _4171 = f_cov_addr == f_s1_addr;
    assign _4154 = f_cov_fire & f_s1_v;
    assign _4172 = _4154 & _4171;
    assign _4173 = ~ _4172;
    assign _4174 = f_cov_fire & _4173;
    assign _4179 = _4174 & _4178;
    assign _4180 = _4179 & _106;
    assign _4185 = _4180 & _4184;
    assign _4934 = _4185 | _4933;
    assign _109 = _4934;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_wt_v <= _3489;
        else
            f_wt_v <= _109;
    end
    assign _4149 = ~ f_tr_on;
    assign _4147 = _2077 | f_cmp_fire;
    assign _4148 = _4147 & _206;
    assign f_cov_fire = _4148 & _4149;
    assign _4935 = f_cov_fire | f_wt_v;
    assign _4937 = _4935 & _4936;
    assign _110 = _4937;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_s1_v <= _3489;
        else
            f_s1_v <= _110;
    end
    assign _111 = f_s1_v;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_s2_v <= _3489;
        else
            f_s2_v <= _111;
    end
    assign _4964 = f_s2_v ? f_s2_addr : _4960;
    assign _113 = host_trace_wrap;
    assign _4939 = _3815 + _4046;
    assign _4940 = _3804 ? _4939 : _3815;
    assign _4942 = _2695 ? _2482 : _4940;
    assign _114 = _4942;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3815 <= _2482;
        else
            _3815 <= _114;
    end
    assign _4944 = _3815 == _4042;
    assign _4946 = _4944 ? _3532 : tr_full;
    assign _4947 = _3804 ? _4946 : tr_full;
    assign _4949 = _2695 ? _3489 : _4947;
    assign _115 = _4949;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            tr_full <= _3489;
        else
            tr_full <= _115;
    end
    assign _3802 = ~ tr_full;
    assign _3803 = _3802 | _113;
    assign _3795 = 24'b111111111111111111111111;
    assign _4952 = 24'b000000000000000000000001;
    assign _4951 = f_tr_gap + _4952;
    assign _4953 = _3798 ? _4952 : _4951;
    assign _4954 = _3779 ? _4953 : f_tr_gap;
    assign _116 = _4954;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tr_gap <= _4861;
        else
            f_tr_gap <= _116;
    end
    assign _3796 = f_tr_gap == _3795;
    assign _118 = host_trace_mask;
    assign _3785 = f_pins_c ^ _738;
    assign _3786 = _3785 & _118;
    assign _3788 = _3786 == _2482;
    assign _3789 = ~ _3788;
    assign _3783 = ~ f_tr_first;
    assign _3784 = _3779 & _3783;
    assign _3790 = _3784 & _3789;
    assign _4956 = _3779 ? _3489 : f_tr_first;
    assign _4958 = _2695 ? _3532 : _4956;
    assign _119 = _4958;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tr_first <= _3489;
        else
            f_tr_first <= _119;
    end
    assign _3791 = f_tr_first | _3790;
    assign _3797 = _3791 | _3796;
    assign _3778 = ~ _3590;
    assign _4959 = _2695 ? _208 : f_tr_on;
    assign _120 = _4959;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tr_on <= _3489;
        else
            f_tr_on <= _120;
    end
    assign _3779 = f_tr_on & _3778;
    assign _3798 = _3779 & _3797;
    assign _3804 = _3798 & _3803;
    assign _121 = _3804;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tw_v <= _3489;
        else
            f_tw_v <= _121;
    end
    assign _4968 = f_tw_v ? _4967 : _4964;
    assign _5024 = _5023[_4968];
    always @(posedge _674) begin
        if (_5031)
            _5032 <= _5024;
    end
    assign _122 = _5032;
    assign _5033 = ~ f_sweeping;
    assign _5034 = _3590 & _5033;
    assign _5036 = _5034 ? _122 : _4443;
    assign _5756 = _5041 == _2636;
    assign _5757 = _5038 & _5756;
    assign _5754 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5758 <= _5754;
        else
            if (_5757)
                _5758 <= _159;
    end
    assign _5750 = _5041 == _3556;
    assign _5751 = _5038 & _5750;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5752 <= _5754;
        else
            if (_5751)
                _5752 <= _159;
    end
    assign _5744 = _5041 == _2544;
    assign _5745 = _5038 & _5744;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5746 <= _5754;
        else
            if (_5745)
                _5746 <= _159;
    end
    assign _5043 = _5041 + _2544;
    assign _5044 = _5038 ? _5043 : _5041;
    assign _125 = _5044;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5041 <= _3580;
        else
            _5041 <= _125;
    end
    assign _5738 = _5041 == _3580;
    assign _5739 = _5038 & _5738;
    assign _5712 = _5709[30:0];
    assign _5708 = _5595 - _5703;
    assign _5052 = 27'b000000000000000000000000000;
    assign _5054 = 27'b000000000000000000000000001;
    assign _5055 = ts_hi_m1_n - _5054;
    assign _5049 = 5'b11111;
    assign _5048 = ts_reg[4:0];
    assign _5050 = _5048 == _5049;
    assign _5056 = _5050 ? _5055 : ts_hi_m1_n;
    assign _126 = _5056;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            ts_hi_m1_n <= _5052;
        else
            ts_hi_m1_n <= _126;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5705 = ts_reg[31:5];
    assign _5702 = { _5700,
                     gnd };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5091 <= _3494;
        else
            _5091 <= x_o46;
    end
    assign _5083 = _5072 ? _5074 : x_v46;
    assign _5084 = _5067 ? _3754 : _5083;
    assign _5079 = _5072 ? _5074 : x_v46;
    assign _5080 = _5067 ? _3754 : _5079;
    assign _5081 = f_late ? _5080 : x_v46;
    assign _5074 = x_v46 + _3754;
    assign _5070 = x_v46 == _3750;
    assign _5071 = ~ _5070;
    assign _5068 = x_v38[0:0];
    assign _5072 = _5068 & _5071;
    assign _5075 = _5072 ? _5074 : x_v46;
    assign _5065 = x_v38[0:0];
    assign _5066 = ~ _5065;
    assign _5063 = f_changed[0:0];
    assign _5062 = f_chg_now[0:0];
    assign _5064 = _5062 & _5063;
    assign _5067 = _5064 & _5066;
    assign _5077 = _5067 ? _3754 : _5075;
    assign _5061 = x_v0 == _2636;
    assign _5078 = _5061 ? _5077 : x_v46;
    assign _5059 = x_v0 == _3556;
    assign _5082 = _5059 ? _5081 : _5078;
    assign _5058 = x_v0 == _2544;
    assign _5085 = _5058 ? _5084 : _5082;
    assign _127 = _5085;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o46 <= _3494;
        else
            x_o46 <= _127;
    end
    assign _5092 = _679 ? _5091 : x_o46;
    assign x_v46 = _5092;
    assign _5693 = x_v38[0:0];
    assign _5695 = _5693 ? x_v46 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5125 <= _3494;
        else
            _5125 <= x_o45;
    end
    assign _5117 = _5106 ? _5108 : x_v45;
    assign _5118 = _5101 ? _3754 : _5117;
    assign _5113 = _5106 ? _5108 : x_v45;
    assign _5114 = _5101 ? _3754 : _5113;
    assign _5115 = f_late ? _5114 : x_v45;
    assign _5108 = x_v45 + _3754;
    assign _5104 = x_v45 == _3750;
    assign _5105 = ~ _5104;
    assign _5102 = x_v38[1:1];
    assign _5106 = _5102 & _5105;
    assign _5109 = _5106 ? _5108 : x_v45;
    assign _5099 = x_v38[1:1];
    assign _5100 = ~ _5099;
    assign _5097 = f_changed[1:1];
    assign _5096 = f_chg_now[1:1];
    assign _5098 = _5096 & _5097;
    assign _5101 = _5098 & _5100;
    assign _5111 = _5101 ? _3754 : _5109;
    assign _5095 = x_v0 == _2636;
    assign _5112 = _5095 ? _5111 : x_v45;
    assign _5094 = x_v0 == _3556;
    assign _5116 = _5094 ? _5115 : _5112;
    assign _5093 = x_v0 == _2544;
    assign _5119 = _5093 ? _5118 : _5116;
    assign _129 = _5119;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o45 <= _3494;
        else
            x_o45 <= _129;
    end
    assign _5126 = _679 ? _5125 : x_o45;
    assign x_v45 = _5126;
    assign _5690 = x_v38[1:1];
    assign _5692 = _5690 ? x_v45 : _3494;
    assign _5696 = _5652 ? _5695 : _5692;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5159 <= _3494;
        else
            _5159 <= x_o44;
    end
    assign _5151 = _5140 ? _5142 : x_v44;
    assign _5152 = _5135 ? _3754 : _5151;
    assign _5147 = _5140 ? _5142 : x_v44;
    assign _5148 = _5135 ? _3754 : _5147;
    assign _5149 = f_late ? _5148 : x_v44;
    assign _5142 = x_v44 + _3754;
    assign _5138 = x_v44 == _3750;
    assign _5139 = ~ _5138;
    assign _5136 = x_v38[2:2];
    assign _5140 = _5136 & _5139;
    assign _5143 = _5140 ? _5142 : x_v44;
    assign _5133 = x_v38[2:2];
    assign _5134 = ~ _5133;
    assign _5131 = f_changed[2:2];
    assign _5130 = f_chg_now[2:2];
    assign _5132 = _5130 & _5131;
    assign _5135 = _5132 & _5134;
    assign _5145 = _5135 ? _3754 : _5143;
    assign _5129 = x_v0 == _2636;
    assign _5146 = _5129 ? _5145 : x_v44;
    assign _5128 = x_v0 == _3556;
    assign _5150 = _5128 ? _5149 : _5146;
    assign _5127 = x_v0 == _2544;
    assign _5153 = _5127 ? _5152 : _5150;
    assign _131 = _5153;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o44 <= _3494;
        else
            x_o44 <= _131;
    end
    assign _5160 = _679 ? _5159 : x_o44;
    assign x_v44 = _5160;
    assign _5686 = x_v38[2:2];
    assign _5688 = _5686 ? x_v44 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5193 <= _3494;
        else
            _5193 <= x_o43;
    end
    assign _5185 = _5174 ? _5176 : x_v43;
    assign _5186 = _5169 ? _3754 : _5185;
    assign _5181 = _5174 ? _5176 : x_v43;
    assign _5182 = _5169 ? _3754 : _5181;
    assign _5183 = f_late ? _5182 : x_v43;
    assign _5176 = x_v43 + _3754;
    assign _5172 = x_v43 == _3750;
    assign _5173 = ~ _5172;
    assign _5170 = x_v38[3:3];
    assign _5174 = _5170 & _5173;
    assign _5177 = _5174 ? _5176 : x_v43;
    assign _5167 = x_v38[3:3];
    assign _5168 = ~ _5167;
    assign _5165 = f_changed[3:3];
    assign _5164 = f_chg_now[3:3];
    assign _5166 = _5164 & _5165;
    assign _5169 = _5166 & _5168;
    assign _5179 = _5169 ? _3754 : _5177;
    assign _5163 = x_v0 == _2636;
    assign _5180 = _5163 ? _5179 : x_v43;
    assign _5162 = x_v0 == _3556;
    assign _5184 = _5162 ? _5183 : _5180;
    assign _5161 = x_v0 == _2544;
    assign _5187 = _5161 ? _5186 : _5184;
    assign _133 = _5187;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o43 <= _3494;
        else
            x_o43 <= _133;
    end
    assign _5194 = _679 ? _5193 : x_o43;
    assign x_v43 = _5194;
    assign _5683 = x_v38[3:3];
    assign _5685 = _5683 ? x_v43 : _3494;
    assign _5689 = _5655 ? _5688 : _5685;
    assign _5697 = _5654 ? _5696 : _5689;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5227 <= _3494;
        else
            _5227 <= x_o42;
    end
    assign _5219 = _5208 ? _5210 : x_v42;
    assign _5220 = _5203 ? _3754 : _5219;
    assign _5215 = _5208 ? _5210 : x_v42;
    assign _5216 = _5203 ? _3754 : _5215;
    assign _5217 = f_late ? _5216 : x_v42;
    assign _5210 = x_v42 + _3754;
    assign _5206 = x_v42 == _3750;
    assign _5207 = ~ _5206;
    assign _5204 = x_v38[4:4];
    assign _5208 = _5204 & _5207;
    assign _5211 = _5208 ? _5210 : x_v42;
    assign _5201 = x_v38[4:4];
    assign _5202 = ~ _5201;
    assign _5199 = f_changed[4:4];
    assign _5198 = f_chg_now[4:4];
    assign _5200 = _5198 & _5199;
    assign _5203 = _5200 & _5202;
    assign _5213 = _5203 ? _3754 : _5211;
    assign _5197 = x_v0 == _2636;
    assign _5214 = _5197 ? _5213 : x_v42;
    assign _5196 = x_v0 == _3556;
    assign _5218 = _5196 ? _5217 : _5214;
    assign _5195 = x_v0 == _2544;
    assign _5221 = _5195 ? _5220 : _5218;
    assign _135 = _5221;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o42 <= _3494;
        else
            x_o42 <= _135;
    end
    assign _5228 = _679 ? _5227 : x_o42;
    assign x_v42 = _5228;
    assign _5678 = x_v38[4:4];
    assign _5680 = _5678 ? x_v42 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5261 <= _3494;
        else
            _5261 <= x_o41;
    end
    assign _5253 = _5242 ? _5244 : x_v41;
    assign _5254 = _5237 ? _3754 : _5253;
    assign _5249 = _5242 ? _5244 : x_v41;
    assign _5250 = _5237 ? _3754 : _5249;
    assign _5251 = f_late ? _5250 : x_v41;
    assign _5244 = x_v41 + _3754;
    assign _5240 = x_v41 == _3750;
    assign _5241 = ~ _5240;
    assign _5238 = x_v38[5:5];
    assign _5242 = _5238 & _5241;
    assign _5245 = _5242 ? _5244 : x_v41;
    assign _5235 = x_v38[5:5];
    assign _5236 = ~ _5235;
    assign _5233 = f_changed[5:5];
    assign _5232 = f_chg_now[5:5];
    assign _5234 = _5232 & _5233;
    assign _5237 = _5234 & _5236;
    assign _5247 = _5237 ? _3754 : _5245;
    assign _5231 = x_v0 == _2636;
    assign _5248 = _5231 ? _5247 : x_v41;
    assign _5230 = x_v0 == _3556;
    assign _5252 = _5230 ? _5251 : _5248;
    assign _5229 = x_v0 == _2544;
    assign _5255 = _5229 ? _5254 : _5252;
    assign _137 = _5255;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o41 <= _3494;
        else
            x_o41 <= _137;
    end
    assign _5262 = _679 ? _5261 : x_o41;
    assign x_v41 = _5262;
    assign _5675 = x_v38[5:5];
    assign _5677 = _5675 ? x_v41 : _3494;
    assign _5681 = _5659 ? _5680 : _5677;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5295 <= _3494;
        else
            _5295 <= x_o40;
    end
    assign _5287 = _5276 ? _5278 : x_v40;
    assign _5288 = _5271 ? _3754 : _5287;
    assign _5283 = _5276 ? _5278 : x_v40;
    assign _5284 = _5271 ? _3754 : _5283;
    assign _5285 = f_late ? _5284 : x_v40;
    assign _5278 = x_v40 + _3754;
    assign _5274 = x_v40 == _3750;
    assign _5275 = ~ _5274;
    assign _5272 = x_v38[6:6];
    assign _5276 = _5272 & _5275;
    assign _5279 = _5276 ? _5278 : x_v40;
    assign _5269 = x_v38[6:6];
    assign _5270 = ~ _5269;
    assign _5267 = f_changed[6:6];
    assign _5266 = f_chg_now[6:6];
    assign _5268 = _5266 & _5267;
    assign _5271 = _5268 & _5270;
    assign _5281 = _5271 ? _3754 : _5279;
    assign _5265 = x_v0 == _2636;
    assign _5282 = _5265 ? _5281 : x_v40;
    assign _5264 = x_v0 == _3556;
    assign _5286 = _5264 ? _5285 : _5282;
    assign _5263 = x_v0 == _2544;
    assign _5289 = _5263 ? _5288 : _5286;
    assign _139 = _5289;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o40 <= _3494;
        else
            x_o40 <= _139;
    end
    assign _5296 = _679 ? _5295 : x_o40;
    assign x_v40 = _5296;
    assign _5671 = x_v38[6:6];
    assign _5673 = _5671 ? x_v40 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5329 <= _3494;
        else
            _5329 <= x_o39;
    end
    assign _5321 = _5310 ? _5312 : x_v39;
    assign _5322 = _5305 ? _3754 : _5321;
    assign _5317 = _5310 ? _5312 : x_v39;
    assign _5318 = _5305 ? _3754 : _5317;
    assign _5319 = f_late ? _5318 : x_v39;
    assign _5312 = x_v39 + _3754;
    assign _5308 = x_v39 == _3750;
    assign _5309 = ~ _5308;
    assign _5306 = x_v38[7:7];
    assign _5310 = _5306 & _5309;
    assign _5313 = _5310 ? _5312 : x_v39;
    assign _5303 = x_v38[7:7];
    assign _5304 = ~ _5303;
    assign _5301 = f_changed[7:7];
    assign _5300 = f_chg_now[7:7];
    assign _5302 = _5300 & _5301;
    assign _5305 = _5302 & _5304;
    assign _5315 = _5305 ? _3754 : _5313;
    assign _5299 = x_v0 == _2636;
    assign _5316 = _5299 ? _5315 : x_v39;
    assign _5298 = x_v0 == _3556;
    assign _5320 = _5298 ? _5319 : _5316;
    assign _5297 = x_v0 == _2544;
    assign _5323 = _5297 ? _5322 : _5320;
    assign _141 = _5323;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o39 <= _3494;
        else
            x_o39 <= _141;
    end
    assign _5330 = _679 ? _5329 : x_o39;
    assign x_v39 = _5330;
    assign _5668 = x_v38[7:7];
    assign _5670 = _5668 ? x_v39 : _3494;
    assign _5674 = _5662 ? _5673 : _5670;
    assign _5682 = _5661 ? _5681 : _5674;
    assign _5698 = _5658 ? _5697 : _5682;
    assign _5663 = _1407[7:7];
    assign _5662 = _1407[6:6];
    assign _5664 = _5662 | _5663;
    assign _5660 = _1407[5:5];
    assign _5659 = _1407[4:4];
    assign _5661 = _5659 | _5660;
    assign _5665 = _5661 | _5664;
    assign _5656 = _1407[3:3];
    assign _5655 = _1407[2:2];
    assign _5657 = _5655 | _5656;
    assign _5653 = _1407[1:1];
    assign _5652 = _1407[0:0];
    assign _5654 = _5652 | _5653;
    assign _5658 = _5654 | _5657;
    assign _5666 = _5658 | _5665;
    assign _5699 = _5666 ? _5698 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5362 <= _3494;
        else
            _5362 <= x_o29;
    end
    assign _5354 = _5342 ? _5344 : f_age0;
    assign _5355 = _5337 ? _3754 : _5354;
    assign _5350 = _5342 ? _5344 : f_age0;
    assign _5351 = _5337 ? _3754 : _5350;
    assign _5352 = f_late ? _5351 : _3494;
    assign _5344 = f_age0 + _3754;
    assign _5340 = f_age0 == _3750;
    assign _5341 = ~ _5340;
    assign _5338 = f_changed[0:0];
    assign _5342 = _5338 & _5341;
    assign _5345 = _5342 ? _5344 : f_age0;
    assign _5335 = f_changed[0:0];
    assign _5336 = ~ _5335;
    assign _5334 = f_chg_now[0:0];
    assign _5337 = _5334 & _5336;
    assign _5347 = _5337 ? _3754 : _5345;
    assign _5333 = x_v0 == _2636;
    assign _5348 = _5333 ? _5347 : f_age0;
    assign _5332 = x_v0 == _3556;
    assign _5353 = _5332 ? _5352 : _5348;
    assign _5331 = x_v0 == _2544;
    assign _5356 = _5331 ? _5355 : _5353;
    assign _143 = _5356;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o29 <= _3494;
        else
            x_o29 <= _143;
    end
    assign _5363 = _679 ? _5362 : x_o29;
    assign f_age0 = _5363;
    assign _5641 = f_watch[0:0];
    assign _5640 = f_changed[0:0];
    assign _5642 = _5640 & _5641;
    assign _5644 = _5642 ? f_age0 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5395 <= _3494;
        else
            _5395 <= x_o28;
    end
    assign _5387 = _5375 ? _5377 : f_age1;
    assign _5388 = _5370 ? _3754 : _5387;
    assign _5383 = _5375 ? _5377 : f_age1;
    assign _5384 = _5370 ? _3754 : _5383;
    assign _5385 = f_late ? _5384 : _3494;
    assign _5377 = f_age1 + _3754;
    assign _5373 = f_age1 == _3750;
    assign _5374 = ~ _5373;
    assign _5371 = f_changed[1:1];
    assign _5375 = _5371 & _5374;
    assign _5378 = _5375 ? _5377 : f_age1;
    assign _5368 = f_changed[1:1];
    assign _5369 = ~ _5368;
    assign _5367 = f_chg_now[1:1];
    assign _5370 = _5367 & _5369;
    assign _5380 = _5370 ? _3754 : _5378;
    assign _5366 = x_v0 == _2636;
    assign _5381 = _5366 ? _5380 : f_age1;
    assign _5365 = x_v0 == _3556;
    assign _5386 = _5365 ? _5385 : _5381;
    assign _5364 = x_v0 == _2544;
    assign _5389 = _5364 ? _5388 : _5386;
    assign _145 = _5389;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o28 <= _3494;
        else
            x_o28 <= _145;
    end
    assign _5396 = _679 ? _5395 : x_o28;
    assign f_age1 = _5396;
    assign _5636 = f_watch[1:1];
    assign _5635 = f_changed[1:1];
    assign _5637 = _5635 & _5636;
    assign _5639 = _5637 ? f_age1 : _3494;
    assign _5645 = _5639 < _5644;
    assign _5646 = _5645 ? _5644 : _5639;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5428 <= _3494;
        else
            _5428 <= x_o27;
    end
    assign _5420 = _5408 ? _5410 : f_age2;
    assign _5421 = _5403 ? _3754 : _5420;
    assign _5416 = _5408 ? _5410 : f_age2;
    assign _5417 = _5403 ? _3754 : _5416;
    assign _5418 = f_late ? _5417 : _3494;
    assign _5410 = f_age2 + _3754;
    assign _5406 = f_age2 == _3750;
    assign _5407 = ~ _5406;
    assign _5404 = f_changed[2:2];
    assign _5408 = _5404 & _5407;
    assign _5411 = _5408 ? _5410 : f_age2;
    assign _5401 = f_changed[2:2];
    assign _5402 = ~ _5401;
    assign _5400 = f_chg_now[2:2];
    assign _5403 = _5400 & _5402;
    assign _5413 = _5403 ? _3754 : _5411;
    assign _5399 = x_v0 == _2636;
    assign _5414 = _5399 ? _5413 : f_age2;
    assign _5398 = x_v0 == _3556;
    assign _5419 = _5398 ? _5418 : _5414;
    assign _5397 = x_v0 == _2544;
    assign _5422 = _5397 ? _5421 : _5419;
    assign _147 = _5422;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o27 <= _3494;
        else
            x_o27 <= _147;
    end
    assign _5429 = _679 ? _5428 : x_o27;
    assign f_age2 = _5429;
    assign _5629 = f_watch[2:2];
    assign _5628 = f_changed[2:2];
    assign _5630 = _5628 & _5629;
    assign _5632 = _5630 ? f_age2 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5461 <= _3494;
        else
            _5461 <= x_o26;
    end
    assign _5453 = _5441 ? _5443 : f_age3;
    assign _5454 = _5436 ? _3754 : _5453;
    assign _5449 = _5441 ? _5443 : f_age3;
    assign _5450 = _5436 ? _3754 : _5449;
    assign _5451 = f_late ? _5450 : _3494;
    assign _5443 = f_age3 + _3754;
    assign _5439 = f_age3 == _3750;
    assign _5440 = ~ _5439;
    assign _5437 = f_changed[3:3];
    assign _5441 = _5437 & _5440;
    assign _5444 = _5441 ? _5443 : f_age3;
    assign _5434 = f_changed[3:3];
    assign _5435 = ~ _5434;
    assign _5433 = f_chg_now[3:3];
    assign _5436 = _5433 & _5435;
    assign _5446 = _5436 ? _3754 : _5444;
    assign _5432 = x_v0 == _2636;
    assign _5447 = _5432 ? _5446 : f_age3;
    assign _5431 = x_v0 == _3556;
    assign _5452 = _5431 ? _5451 : _5447;
    assign _5430 = x_v0 == _2544;
    assign _5455 = _5430 ? _5454 : _5452;
    assign _149 = _5455;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o26 <= _3494;
        else
            x_o26 <= _149;
    end
    assign _5462 = _679 ? _5461 : x_o26;
    assign f_age3 = _5462;
    assign _5624 = f_watch[3:3];
    assign _5623 = f_changed[3:3];
    assign _5625 = _5623 & _5624;
    assign _5627 = _5625 ? f_age3 : _3494;
    assign _5633 = _5627 < _5632;
    assign _5634 = _5633 ? _5632 : _5627;
    assign _5647 = _5634 < _5646;
    assign _5648 = _5647 ? _5646 : _5634;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5494 <= _3494;
        else
            _5494 <= x_o25;
    end
    assign _5486 = _5474 ? _5476 : f_age4;
    assign _5487 = _5469 ? _3754 : _5486;
    assign _5482 = _5474 ? _5476 : f_age4;
    assign _5483 = _5469 ? _3754 : _5482;
    assign _5484 = f_late ? _5483 : _3494;
    assign _5476 = f_age4 + _3754;
    assign _5472 = f_age4 == _3750;
    assign _5473 = ~ _5472;
    assign _5470 = f_changed[4:4];
    assign _5474 = _5470 & _5473;
    assign _5477 = _5474 ? _5476 : f_age4;
    assign _5467 = f_changed[4:4];
    assign _5468 = ~ _5467;
    assign _5466 = f_chg_now[4:4];
    assign _5469 = _5466 & _5468;
    assign _5479 = _5469 ? _3754 : _5477;
    assign _5465 = x_v0 == _2636;
    assign _5480 = _5465 ? _5479 : f_age4;
    assign _5464 = x_v0 == _3556;
    assign _5485 = _5464 ? _5484 : _5480;
    assign _5463 = x_v0 == _2544;
    assign _5488 = _5463 ? _5487 : _5485;
    assign _151 = _5488;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o25 <= _3494;
        else
            x_o25 <= _151;
    end
    assign _5495 = _679 ? _5494 : x_o25;
    assign f_age4 = _5495;
    assign _5615 = f_watch[4:4];
    assign _5614 = f_changed[4:4];
    assign _5616 = _5614 & _5615;
    assign _5618 = _5616 ? f_age4 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5527 <= _3494;
        else
            _5527 <= x_o24;
    end
    assign _5519 = _5507 ? _5509 : f_age5;
    assign _5520 = _5502 ? _3754 : _5519;
    assign _5515 = _5507 ? _5509 : f_age5;
    assign _5516 = _5502 ? _3754 : _5515;
    assign _5517 = f_late ? _5516 : _3494;
    assign _5509 = f_age5 + _3754;
    assign _5505 = f_age5 == _3750;
    assign _5506 = ~ _5505;
    assign _5503 = f_changed[5:5];
    assign _5507 = _5503 & _5506;
    assign _5510 = _5507 ? _5509 : f_age5;
    assign _5500 = f_changed[5:5];
    assign _5501 = ~ _5500;
    assign _5499 = f_chg_now[5:5];
    assign _5502 = _5499 & _5501;
    assign _5512 = _5502 ? _3754 : _5510;
    assign _5498 = x_v0 == _2636;
    assign _5513 = _5498 ? _5512 : f_age5;
    assign _5497 = x_v0 == _3556;
    assign _5518 = _5497 ? _5517 : _5513;
    assign _5496 = x_v0 == _2544;
    assign _5521 = _5496 ? _5520 : _5518;
    assign _153 = _5521;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o24 <= _3494;
        else
            x_o24 <= _153;
    end
    assign _5528 = _679 ? _5527 : x_o24;
    assign f_age5 = _5528;
    assign _5610 = f_watch[5:5];
    assign _5609 = f_changed[5:5];
    assign _5611 = _5609 & _5610;
    assign _5613 = _5611 ? f_age5 : _3494;
    assign _5619 = _5613 < _5618;
    assign _5620 = _5619 ? _5618 : _5613;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5560 <= _3494;
        else
            _5560 <= x_o23;
    end
    assign _5552 = _5540 ? _5542 : f_age6;
    assign _5553 = _5535 ? _3754 : _5552;
    assign _5548 = _5540 ? _5542 : f_age6;
    assign _5549 = _5535 ? _3754 : _5548;
    assign _5550 = f_late ? _5549 : _3494;
    assign _5542 = f_age6 + _3754;
    assign _5538 = f_age6 == _3750;
    assign _5539 = ~ _5538;
    assign _5536 = f_changed[6:6];
    assign _5540 = _5536 & _5539;
    assign _5543 = _5540 ? _5542 : f_age6;
    assign _5533 = f_changed[6:6];
    assign _5534 = ~ _5533;
    assign _5532 = f_chg_now[6:6];
    assign _5535 = _5532 & _5534;
    assign _5545 = _5535 ? _3754 : _5543;
    assign _5531 = x_v0 == _2636;
    assign _5546 = _5531 ? _5545 : f_age6;
    assign _5530 = x_v0 == _3556;
    assign _5551 = _5530 ? _5550 : _5546;
    assign _5529 = x_v0 == _2544;
    assign _5554 = _5529 ? _5553 : _5551;
    assign _155 = _5554;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o23 <= _3494;
        else
            x_o23 <= _155;
    end
    assign _5561 = _679 ? _5560 : x_o23;
    assign f_age6 = _5561;
    assign _5603 = f_watch[6:6];
    assign _5602 = f_changed[6:6];
    assign _5604 = _5602 & _5603;
    assign _5606 = _5604 ? f_age6 : _3494;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5593 <= _3494;
        else
            _5593 <= x_o22;
    end
    assign _5585 = _5573 ? _5575 : f_age7;
    assign _5586 = _5568 ? _3754 : _5585;
    assign _5581 = _5573 ? _5575 : f_age7;
    assign _5582 = _5568 ? _3754 : _5581;
    assign _5583 = f_late ? _5582 : _3494;
    assign _5575 = f_age7 + _3754;
    assign _5571 = f_age7 == _3750;
    assign _5572 = ~ _5571;
    assign _5569 = f_changed[7:7];
    assign _5573 = _5569 & _5572;
    assign _5576 = _5573 ? _5575 : f_age7;
    assign _5566 = f_changed[7:7];
    assign _5567 = ~ _5566;
    assign _5565 = f_chg_now[7:7];
    assign _5568 = _5565 & _5567;
    assign _5578 = _5568 ? _3754 : _5576;
    assign _5564 = x_v0 == _2636;
    assign _5579 = _5564 ? _5578 : f_age7;
    assign _5563 = x_v0 == _3556;
    assign _5584 = _5563 ? _5583 : _5579;
    assign _5562 = x_v0 == _2544;
    assign _5587 = _5562 ? _5586 : _5584;
    assign _157 = _5587;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o22 <= _3494;
        else
            x_o22 <= _157;
    end
    assign _5594 = _679 ? _5593 : x_o22;
    assign f_age7 = _5594;
    assign _5598 = f_watch[7:7];
    assign _5597 = f_changed[7:7];
    assign _5599 = _5597 & _5598;
    assign _5601 = _5599 ? f_age7 : _3494;
    assign _5607 = _5601 < _5606;
    assign _5608 = _5607 ? _5606 : _5601;
    assign _5621 = _5608 < _5620;
    assign _5622 = _5621 ? _5620 : _5608;
    assign _5649 = _5622 < _5648;
    assign _5650 = _5649 ? _5648 : _5622;
    assign _5651 = f_unexp_now ? _5650 : _3494;
    assign _5700 = f_amb_now ? _5699 : _5651;
    assign _5701 = { gnd,
                     _5700 };
    assign _5703 = _679 ? _5702 : _5701;
    assign _5595 = ts_reg[4:0];
    assign _5704 = _5595 < _5703;
    assign _5707 = _5704 ? ts_hi_m1 : _5705;
    assign _5709 = { _5707,
                     _5708 };
    assign _5710 = _5709[31:31];
    assign _5711 = _679 ? f_slot : _5710;
    assign _5713 = { _5711,
                     _5712,
                     x_v2,
                     _4447,
                     f_pins_s };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5716 <= _5754;
        else
            _5716 <= _5713;
    end
    assign _159 = _5716;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5740 <= _5754;
        else
            if (_5739)
                _5740 <= _159;
    end
    assign _5733 = _5731 + _2544;
    assign _5723 = _160 + _3521;
    assign _5721 = _160 - _3521;
    assign _5724 = _5038 ? _5723 : _5721;
    assign _4133 = _160 == _3512;
    assign _5037 = ~ _4133;
    assign _5038 = _404 & _5037;
    assign _5719 = _5038 ^ _5718;
    assign _5725 = _5719 ? _5724 : _160;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5728 <= _3523;
        else
            _5728 <= _5725;
    end
    assign _160 = _5728;
    assign _4853 = _160 == _3523;
    assign _5717 = ~ _4853;
    assign _162 = host_vlog_pop;
    assign _5718 = _162 & _5717;
    assign _5734 = _5718 ? _5733 : _5731;
    assign _163 = _5734;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5731 <= _3580;
        else
            _5731 <= _163;
    end
    always @* begin
        case (_5731)
        0:
            _5759 = _5740;
        1:
            _5759 = _5746;
        2:
            _5759 = _5752;
        default:
            _5759 = _5758;
        endcase
    end
    assign _5876 = _166 == _3750;
    assign _5877 = _5765 & _5876;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5878 <= _2482;
        else
            if (_5877)
                _5878 <= _407;
    end
    assign _5869 = 4'b1110;
    assign _5870 = _166 == _5869;
    assign _5871 = _5765 & _5870;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5872 <= _2482;
        else
            if (_5871)
                _5872 <= _407;
    end
    assign _5863 = 4'b1101;
    assign _5864 = _166 == _5863;
    assign _5865 = _5765 & _5864;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5866 <= _2482;
        else
            if (_5865)
                _5866 <= _407;
    end
    assign _5857 = 4'b1100;
    assign _5858 = _166 == _5857;
    assign _5859 = _5765 & _5858;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5860 <= _2482;
        else
            if (_5859)
                _5860 <= _407;
    end
    assign _5851 = 4'b1011;
    assign _5852 = _166 == _5851;
    assign _5853 = _5765 & _5852;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5854 <= _2482;
        else
            if (_5853)
                _5854 <= _407;
    end
    assign _5845 = 4'b1010;
    assign _5846 = _166 == _5845;
    assign _5847 = _5765 & _5846;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5848 <= _2482;
        else
            if (_5847)
                _5848 <= _407;
    end
    assign _5839 = 4'b1001;
    assign _5840 = _166 == _5839;
    assign _5841 = _5765 & _5840;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5842 <= _2482;
        else
            if (_5841)
                _5842 <= _407;
    end
    assign _5833 = 4'b1000;
    assign _5834 = _166 == _5833;
    assign _5835 = _5765 & _5834;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5836 <= _2482;
        else
            if (_5835)
                _5836 <= _407;
    end
    assign _5827 = 4'b0111;
    assign _5828 = _166 == _5827;
    assign _5829 = _5765 & _5828;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5830 <= _2482;
        else
            if (_5829)
                _5830 <= _407;
    end
    assign _5821 = 4'b0110;
    assign _5822 = _166 == _5821;
    assign _5823 = _5765 & _5822;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5824 <= _2482;
        else
            if (_5823)
                _5824 <= _407;
    end
    assign _5815 = 4'b0101;
    assign _5816 = _166 == _5815;
    assign _5817 = _5765 & _5816;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5818 <= _2482;
        else
            if (_5817)
                _5818 <= _407;
    end
    assign _5809 = 4'b0100;
    assign _5810 = _166 == _5809;
    assign _5811 = _5765 & _5810;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5812 <= _2482;
        else
            if (_5811)
                _5812 <= _407;
    end
    assign _5803 = 4'b0011;
    assign _5804 = _166 == _5803;
    assign _5805 = _5765 & _5804;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5806 <= _2482;
        else
            if (_5805)
                _5806 <= _407;
    end
    assign _5797 = 4'b0010;
    assign _5798 = _166 == _5797;
    assign _5799 = _5765 & _5798;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5800 <= _2482;
        else
            if (_5799)
                _5800 <= _407;
    end
    assign _5792 = _166 == _3754;
    assign _5793 = _5765 & _5792;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5794 <= _2482;
        else
            if (_5793)
                _5794 <= _407;
    end
    assign _5772 = f_rx_rc[3:0];
    assign _5773 = _5771 + _5772;
    assign _5767 = _166 + _3754;
    assign _5768 = _5765 ? _5767 : _166;
    assign _5774 = _405 ? _5773 : _5768;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5777 <= _3494;
        else
            _5777 <= _5774;
    end
    assign _166 = _5777;
    assign _5786 = _166 == _3494;
    assign _5787 = _5765 & _5786;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5788 <= _2482;
        else
            if (_5787)
                _5788 <= _407;
    end
    assign _5781 = _5771 + _3754;
    assign _5782 = _5779 ? _5781 : _5771;
    assign _167 = _5782;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _5771 <= _3494;
        else
            _5771 <= _167;
    end
    always @* begin
        case (_5771)
        0:
            _5879 = _5788;
        1:
            _5879 = _5794;
        2:
            _5879 = _5800;
        3:
            _5879 = _5806;
        4:
            _5879 = _5812;
        5:
            _5879 = _5818;
        6:
            _5879 = _5824;
        7:
            _5879 = _5830;
        8:
            _5879 = _5836;
        9:
            _5879 = _5842;
        10:
            _5879 = _5848;
        11:
            _5879 = _5854;
        12:
            _5879 = _5860;
        13:
            _5879 = _5866;
        14:
            _5879 = _5872;
        default:
            _5879 = _5878;
        endcase
    end
    assign _5880 = 32'b00000000000000000000000000000001;
    assign _5881 = ts_reg + _5880;
    assign _171 = _5881;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            ts_reg <= _4443;
        else
            ts_reg <= _171;
    end
    assign _4445 = { _4426,
                     f_unexp_now };
    assign _4447 = f_amb_now ? _3580 : _4445;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4450 <= _3580;
        else
            _4450 <= _4447;
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4440 <= _3489;
        else
            _4440 <= f_viol_now;
    end
    assign _5966 = ~ _5965;
    assign f_cmp_no = _5966;
    assign _4451 = { gnd,
                     f_cmp_no };
    assign _4452 = f_cmp_fire ? _4451 : f_winner;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4455 <= _3580;
        else
            _4455 <= _4452;
    end
    assign _4408 = _2077 | f_cmp_fire;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4411 <= _3489;
        else
            _4411 <= _4408;
    end
    assign _5973 = f_slot ? x_o6 : x_v6;
    assign _5972 = f_slot ? x_o5 : x_v5;
    assign _5971 = f_slot ? x_o4 : x_v4;
    assign _5970 = f_slot ? x_o3 : x_v3;
    assign _5974 = { _5970,
                     _5971,
                     _5972,
                     _5973 };
    assign _5975 = _5974[51:51];
    assign _5967 = f_slot ? x_o0 : x_v0;
    assign _5969 = _5967 == _3556;
    assign _5976 = _5969 & _5975;
    assign _5977 = f_slot ? x_o2 : x_v2;
    assign _5981 = f_slot ? x_o0 : x_v0;
    assign _5983 = _5981 == _2636;
    assign _5978 = f_slot ? x_o0 : x_v0;
    assign _5980 = _5978 == _2544;
    assign _5984 = _5980 | _5983;
    assign _5985 = f_slot ? x_o0 : x_v0;
    assign _5987 = _5985 == _3580;
    assign _5988 = ~ _5987;
    assign _6204 = _6183[2:0];
    always @* begin
        case (_6204)
        0:
            _6205 = f_lane0_ck;
        1:
            _6205 = f_lane1_ck;
        default:
            _6205 = _6196;
        endcase
    end
    assign _6202 = f_lane1_out & _6196;
    assign _6201 = ~ f_lane1_out;
    assign _6199 = ~ f_lane0_out;
    assign _6200 = _6199 & _6196;
    assign _6198 = f_lane0_out & _6196;
    assign _6197 = ~ f_lane0_out;
    assign _6194 = _677[3:3];
    assign _6193 = _677[2:2];
    assign _6192 = _677[1:1];
    assign _6191 = _677[0:0];
    always @* begin
        case (_6157)
        0:
            _6195 = _6191;
        1:
            _6195 = _6192;
        2:
            _6195 = _6193;
        default:
            _6195 = _6194;
        endcase
    end
    assign _6189 = _203[3:3];
    assign _6188 = _203[2:2];
    assign _6187 = _203[1:1];
    assign _6186 = _203[0:0];
    always @* begin
        case (_6157)
        0:
            _6190 = _6186;
        1:
            _6190 = _6187;
        2:
            _6190 = _6188;
        default:
            _6190 = _6189;
        endcase
    end
    assign _6196 = _6156 ? _6195 : _6190;
    assign _6185 = _6183[2:0];
    always @* begin
        case (_6185)
        0:
            _6203 = _6196;
        1:
            _6203 = f_lane0_out;
        2:
            _6203 = _6197;
        3:
            _6203 = _6198;
        4:
            _6203 = _6200;
        5:
            _6203 = f_lane1_out;
        6:
            _6203 = _6201;
        default:
            _6203 = _6202;
        endcase
    end
    assign _6181 = _683[11:9];
    assign _6180 = _685[3:3];
    assign _6182 = { _6180,
                     _6181 };
    assign _6178 = _683[8:6];
    assign _6177 = _685[2:2];
    assign _6179 = { _6177,
                     _6178 };
    assign _6175 = _683[5:3];
    assign _6174 = _685[1:1];
    assign _6176 = { _6174,
                     _6175 };
    assign _6172 = _683[2:0];
    assign _6171 = _685[0:0];
    assign _6173 = { _6171,
                     _6172 };
    always @* begin
        case (_6157)
        0:
            _6183 = _6173;
        1:
            _6183 = _6176;
        2:
            _6183 = _6179;
        default:
            _6183 = _6182;
        endcase
    end
    assign _6184 = _6183[3:3];
    assign _6206 = _6184 ? _6205 : _6203;
    assign _6166 = _187[3:3];
    assign _6165 = _187[2:2];
    assign _6164 = _187[1:1];
    assign _6163 = _187[0:0];
    always @* begin
        case (_6157)
        0:
            _6167 = _6163;
        1:
            _6167 = _6164;
        2:
            _6167 = _6165;
        default:
            _6167 = _6166;
        endcase
    end
    assign _6168 = _679 & _6167;
    assign _6161 = _184[3:3];
    assign _6160 = _184[2:2];
    assign _6159 = _184[1:1];
    assign _6158 = _184[0:0];
    assign _6157 = _6154[1:0];
    always @* begin
        case (_6157)
        0:
            _6162 = _6158;
        1:
            _6162 = _6159;
        2:
            _6162 = _6160;
        default:
            _6162 = _6161;
        endcase
    end
    assign _6156 = _6154[2:2];
    assign _6169 = _6156 ? _6168 : _6162;
    assign _6170 = ~ _6169;
    assign _6207 = _6170 | _6206;
    assign _6155 = _6154[3:3];
    assign _6208 = _6155 & _6207;
    assign _6149 = _6128[2:0];
    always @* begin
        case (_6149)
        0:
            _6150 = f_lane0_ck;
        1:
            _6150 = f_lane1_ck;
        default:
            _6150 = _6141;
        endcase
    end
    assign _6147 = f_lane1_out & _6141;
    assign _6146 = ~ f_lane1_out;
    assign _6144 = ~ f_lane0_out;
    assign _6145 = _6144 & _6141;
    assign _6143 = f_lane0_out & _6141;
    assign _6142 = ~ f_lane0_out;
    assign _6139 = _677[3:3];
    assign _6138 = _677[2:2];
    assign _6137 = _677[1:1];
    assign _6136 = _677[0:0];
    always @* begin
        case (_6102)
        0:
            _6140 = _6136;
        1:
            _6140 = _6137;
        2:
            _6140 = _6138;
        default:
            _6140 = _6139;
        endcase
    end
    assign _6134 = _203[3:3];
    assign _6133 = _203[2:2];
    assign _6132 = _203[1:1];
    assign _6131 = _203[0:0];
    always @* begin
        case (_6102)
        0:
            _6135 = _6131;
        1:
            _6135 = _6132;
        2:
            _6135 = _6133;
        default:
            _6135 = _6134;
        endcase
    end
    assign _6141 = _6101 ? _6140 : _6135;
    assign _6130 = _6128[2:0];
    always @* begin
        case (_6130)
        0:
            _6148 = _6141;
        1:
            _6148 = f_lane0_out;
        2:
            _6148 = _6142;
        3:
            _6148 = _6143;
        4:
            _6148 = _6145;
        5:
            _6148 = f_lane1_out;
        6:
            _6148 = _6146;
        default:
            _6148 = _6147;
        endcase
    end
    assign _6126 = _683[11:9];
    assign _6125 = _685[3:3];
    assign _6127 = { _6125,
                     _6126 };
    assign _6123 = _683[8:6];
    assign _6122 = _685[2:2];
    assign _6124 = { _6122,
                     _6123 };
    assign _6120 = _683[5:3];
    assign _6119 = _685[1:1];
    assign _6121 = { _6119,
                     _6120 };
    assign _6117 = _683[2:0];
    assign _6116 = _685[0:0];
    assign _6118 = { _6116,
                     _6117 };
    always @* begin
        case (_6102)
        0:
            _6128 = _6118;
        1:
            _6128 = _6121;
        2:
            _6128 = _6124;
        default:
            _6128 = _6127;
        endcase
    end
    assign _6129 = _6128[3:3];
    assign _6151 = _6129 ? _6150 : _6148;
    assign _6111 = _187[3:3];
    assign _6110 = _187[2:2];
    assign _6109 = _187[1:1];
    assign _6108 = _187[0:0];
    always @* begin
        case (_6102)
        0:
            _6112 = _6108;
        1:
            _6112 = _6109;
        2:
            _6112 = _6110;
        default:
            _6112 = _6111;
        endcase
    end
    assign _6113 = _679 & _6112;
    assign _6106 = _184[3:3];
    assign _6105 = _184[2:2];
    assign _6104 = _184[1:1];
    assign _6103 = _184[0:0];
    assign _6102 = _6099[1:0];
    always @* begin
        case (_6102)
        0:
            _6107 = _6103;
        1:
            _6107 = _6104;
        2:
            _6107 = _6105;
        default:
            _6107 = _6106;
        endcase
    end
    assign _6101 = _6099[2:2];
    assign _6114 = _6101 ? _6113 : _6107;
    assign _6115 = ~ _6114;
    assign _6152 = _6115 | _6151;
    assign _6100 = _6099[3:3];
    assign _6153 = _6100 & _6152;
    assign _6094 = _6073[2:0];
    always @* begin
        case (_6094)
        0:
            _6095 = f_lane0_ck;
        1:
            _6095 = f_lane1_ck;
        default:
            _6095 = _6086;
        endcase
    end
    assign _6092 = f_lane1_out & _6086;
    assign _6091 = ~ f_lane1_out;
    assign _6089 = ~ f_lane0_out;
    assign _6090 = _6089 & _6086;
    assign _6088 = f_lane0_out & _6086;
    assign _6087 = ~ f_lane0_out;
    assign _6084 = _677[3:3];
    assign _6083 = _677[2:2];
    assign _6082 = _677[1:1];
    assign _6081 = _677[0:0];
    always @* begin
        case (_6047)
        0:
            _6085 = _6081;
        1:
            _6085 = _6082;
        2:
            _6085 = _6083;
        default:
            _6085 = _6084;
        endcase
    end
    assign _6079 = _203[3:3];
    assign _6078 = _203[2:2];
    assign _6077 = _203[1:1];
    assign _6076 = _203[0:0];
    always @* begin
        case (_6047)
        0:
            _6080 = _6076;
        1:
            _6080 = _6077;
        2:
            _6080 = _6078;
        default:
            _6080 = _6079;
        endcase
    end
    assign _6086 = _6046 ? _6085 : _6080;
    assign _6075 = _6073[2:0];
    always @* begin
        case (_6075)
        0:
            _6093 = _6086;
        1:
            _6093 = f_lane0_out;
        2:
            _6093 = _6087;
        3:
            _6093 = _6088;
        4:
            _6093 = _6090;
        5:
            _6093 = f_lane1_out;
        6:
            _6093 = _6091;
        default:
            _6093 = _6092;
        endcase
    end
    assign _6071 = _683[11:9];
    assign _6070 = _685[3:3];
    assign _6072 = { _6070,
                     _6071 };
    assign _6068 = _683[8:6];
    assign _6067 = _685[2:2];
    assign _6069 = { _6067,
                     _6068 };
    assign _6065 = _683[5:3];
    assign _6064 = _685[1:1];
    assign _6066 = { _6064,
                     _6065 };
    assign _6062 = _683[2:0];
    assign _6061 = _685[0:0];
    assign _6063 = { _6061,
                     _6062 };
    always @* begin
        case (_6047)
        0:
            _6073 = _6063;
        1:
            _6073 = _6066;
        2:
            _6073 = _6069;
        default:
            _6073 = _6072;
        endcase
    end
    assign _6074 = _6073[3:3];
    assign _6096 = _6074 ? _6095 : _6093;
    assign _6056 = _187[3:3];
    assign _6055 = _187[2:2];
    assign _6054 = _187[1:1];
    assign _6053 = _187[0:0];
    always @* begin
        case (_6047)
        0:
            _6057 = _6053;
        1:
            _6057 = _6054;
        2:
            _6057 = _6055;
        default:
            _6057 = _6056;
        endcase
    end
    assign _6058 = _679 & _6057;
    assign _6051 = _184[3:3];
    assign _6050 = _184[2:2];
    assign _6049 = _184[1:1];
    assign _6048 = _184[0:0];
    assign _6047 = _6044[1:0];
    always @* begin
        case (_6047)
        0:
            _6052 = _6048;
        1:
            _6052 = _6049;
        2:
            _6052 = _6050;
        default:
            _6052 = _6051;
        endcase
    end
    assign _6046 = _6044[2:2];
    assign _6059 = _6046 ? _6058 : _6052;
    assign _6060 = ~ _6059;
    assign _6097 = _6060 | _6096;
    assign _6045 = _6044[3:3];
    assign _6098 = _6045 & _6097;
    assign _6039 = _6018[2:0];
    always @* begin
        case (_6039)
        0:
            _6040 = f_lane0_ck;
        1:
            _6040 = f_lane1_ck;
        default:
            _6040 = _6031;
        endcase
    end
    assign _6037 = f_lane1_out & _6031;
    assign _6036 = ~ f_lane1_out;
    assign _6034 = ~ f_lane0_out;
    assign _6035 = _6034 & _6031;
    assign _6033 = f_lane0_out & _6031;
    assign _6032 = ~ f_lane0_out;
    assign _6029 = _677[3:3];
    assign _6028 = _677[2:2];
    assign _6027 = _677[1:1];
    assign _6026 = _677[0:0];
    always @* begin
        case (_5992)
        0:
            _6030 = _6026;
        1:
            _6030 = _6027;
        2:
            _6030 = _6028;
        default:
            _6030 = _6029;
        endcase
    end
    assign _6024 = _203[3:3];
    assign _6023 = _203[2:2];
    assign _6022 = _203[1:1];
    assign _6021 = _203[0:0];
    always @* begin
        case (_5992)
        0:
            _6025 = _6021;
        1:
            _6025 = _6022;
        2:
            _6025 = _6023;
        default:
            _6025 = _6024;
        endcase
    end
    assign _6031 = _5991 ? _6030 : _6025;
    assign _6020 = _6018[2:0];
    always @* begin
        case (_6020)
        0:
            _6038 = _6031;
        1:
            _6038 = f_lane0_out;
        2:
            _6038 = _6032;
        3:
            _6038 = _6033;
        4:
            _6038 = _6035;
        5:
            _6038 = f_lane1_out;
        6:
            _6038 = _6036;
        default:
            _6038 = _6037;
        endcase
    end
    assign _6016 = _683[11:9];
    assign _6015 = _685[3:3];
    assign _6017 = { _6015,
                     _6016 };
    assign _6013 = _683[8:6];
    assign _6012 = _685[2:2];
    assign _6014 = { _6012,
                     _6013 };
    assign _6010 = _683[5:3];
    assign _6009 = _685[1:1];
    assign _6011 = { _6009,
                     _6010 };
    assign _6007 = _683[2:0];
    assign _6006 = _685[0:0];
    assign _6008 = { _6006,
                     _6007 };
    always @* begin
        case (_5992)
        0:
            _6018 = _6008;
        1:
            _6018 = _6011;
        2:
            _6018 = _6014;
        default:
            _6018 = _6017;
        endcase
    end
    assign _6019 = _6018[3:3];
    assign _6041 = _6019 ? _6040 : _6038;
    assign _6001 = _187[3:3];
    assign _6000 = _187[2:2];
    assign _5999 = _187[1:1];
    assign _5998 = _187[0:0];
    always @* begin
        case (_5992)
        0:
            _6002 = _5998;
        1:
            _6002 = _5999;
        2:
            _6002 = _6000;
        default:
            _6002 = _6001;
        endcase
    end
    assign _6003 = _679 & _6002;
    assign _5996 = _184[3:3];
    assign _5995 = _184[2:2];
    assign _5994 = _184[1:1];
    assign _5993 = _184[0:0];
    assign _5992 = _5989[1:0];
    always @* begin
        case (_5992)
        0:
            _5997 = _5993;
        1:
            _5997 = _5994;
        2:
            _5997 = _5995;
        default:
            _5997 = _5996;
        endcase
    end
    assign _5991 = _5989[2:2];
    assign _6004 = _5991 ? _6003 : _5997;
    assign _6005 = ~ _6004;
    assign _6042 = _6005 | _6041;
    assign _5990 = _5989[3:3];
    assign _6043 = _5990 & _6042;
    assign _6209 = { _6043,
                     _6098,
                     _6153,
                     _6208 };
    assign _6154 = _202[3:0];
    assign _6213 = _6154[3:3];
    assign _6099 = _202[7:4];
    assign _6212 = _6099[3:3];
    assign _6044 = _202[11:8];
    assign _6211 = _6044[3:3];
    assign _5989 = _202[15:12];
    assign _6210 = _5989[3:3];
    assign _6214 = { _6210,
                     _6211,
                     _6212,
                     _6213 };
    assign _6485 = _190 & _4349;
    assign _6486 = ~ _6485;
    assign _4377 = ~ _4375;
    assign _4378 = _4377 & _184;
    assign _6469 = _6465 == _3556;
    assign _6465 = _2227[1:0];
    assign _6467 = _6465 == _2544;
    assign _6470 = _6467 | _6469;
    assign _6463 = _6459 == _3556;
    assign _6459 = _2227[3:2];
    assign _6461 = _6459 == _2544;
    assign _6464 = _6461 | _6463;
    assign _6457 = _6453 == _3556;
    assign _6453 = _2227[5:4];
    assign _6455 = _6453 == _2544;
    assign _6458 = _6455 | _6457;
    assign _6451 = _6447 == _3556;
    assign _6447 = _2227[7:6];
    assign _6449 = _6447 == _2544;
    assign _6452 = _6449 | _6451;
    assign _6445 = _6441 == _3556;
    assign _6441 = _2227[9:8];
    assign _6443 = _6441 == _2544;
    assign _6446 = _6443 | _6445;
    assign _6439 = _6435 == _3556;
    assign _6435 = _2227[11:10];
    assign _6437 = _6435 == _2544;
    assign _6440 = _6437 | _6439;
    assign _6433 = _6429 == _3556;
    assign _6429 = _2227[13:12];
    assign _6431 = _6429 == _2544;
    assign _6434 = _6431 | _6433;
    assign _6427 = _6423 == _3556;
    assign _6423 = _2227[15:14];
    assign _6425 = _6423 == _2544;
    assign _6428 = _6425 | _6427;
    assign _6471 = { _6428,
                     _6434,
                     _6440,
                     _6446,
                     _6452,
                     _6458,
                     _6464,
                     _6470 };
    assign _6419 = _6415 == _3556;
    assign _6415 = _2192[1:0];
    assign _6417 = _6415 == _2544;
    assign _6420 = _6417 | _6419;
    assign _6413 = _6409 == _3556;
    assign _6409 = _2192[3:2];
    assign _6411 = _6409 == _2544;
    assign _6414 = _6411 | _6413;
    assign _6407 = _6403 == _3556;
    assign _6403 = _2192[5:4];
    assign _6405 = _6403 == _2544;
    assign _6408 = _6405 | _6407;
    assign _6401 = _6397 == _3556;
    assign _6397 = _2192[7:6];
    assign _6399 = _6397 == _2544;
    assign _6402 = _6399 | _6401;
    assign _6395 = _6391 == _3556;
    assign _6391 = _2192[9:8];
    assign _6393 = _6391 == _2544;
    assign _6396 = _6393 | _6395;
    assign _6389 = _6385 == _3556;
    assign _6385 = _2192[11:10];
    assign _6387 = _6385 == _2544;
    assign _6390 = _6387 | _6389;
    assign _6383 = _6379 == _3556;
    assign _6379 = _2192[13:12];
    assign _6381 = _6379 == _2544;
    assign _6384 = _6381 | _6383;
    assign _6377 = _6373 == _3556;
    assign _6373 = _2192[15:14];
    assign _6375 = _6373 == _2544;
    assign _6378 = _6375 | _6377;
    assign _6421 = { _6378,
                     _6384,
                     _6390,
                     _6396,
                     _6402,
                     _6408,
                     _6414,
                     _6420 };
    assign _6370 = _6366 == _3556;
    assign _6366 = _2158[1:0];
    assign _6368 = _6366 == _2544;
    assign _6371 = _6368 | _6370;
    assign _6364 = _6360 == _3556;
    assign _6360 = _2158[3:2];
    assign _6362 = _6360 == _2544;
    assign _6365 = _6362 | _6364;
    assign _6358 = _6354 == _3556;
    assign _6354 = _2158[5:4];
    assign _6356 = _6354 == _2544;
    assign _6359 = _6356 | _6358;
    assign _6352 = _6348 == _3556;
    assign _6348 = _2158[7:6];
    assign _6350 = _6348 == _2544;
    assign _6353 = _6350 | _6352;
    assign _6346 = _6342 == _3556;
    assign _6342 = _2158[9:8];
    assign _6344 = _6342 == _2544;
    assign _6347 = _6344 | _6346;
    assign _6340 = _6336 == _3556;
    assign _6336 = _2158[11:10];
    assign _6338 = _6336 == _2544;
    assign _6341 = _6338 | _6340;
    assign _6334 = _6330 == _3556;
    assign _6330 = _2158[13:12];
    assign _6332 = _6330 == _2544;
    assign _6335 = _6332 | _6334;
    assign _6328 = _6324 == _3556;
    assign _6324 = _2158[15:14];
    assign _6326 = _6324 == _2544;
    assign _6329 = _6326 | _6328;
    assign _6372 = { _6329,
                     _6335,
                     _6341,
                     _6347,
                     _6353,
                     _6359,
                     _6365,
                     _6371 };
    assign _6321 = _6317 == _3556;
    assign _6317 = _2124[1:0];
    assign _6319 = _6317 == _2544;
    assign _6322 = _6319 | _6321;
    assign _6315 = _6311 == _3556;
    assign _6311 = _2124[3:2];
    assign _6313 = _6311 == _2544;
    assign _6316 = _6313 | _6315;
    assign _6309 = _6305 == _3556;
    assign _6305 = _2124[5:4];
    assign _6307 = _6305 == _2544;
    assign _6310 = _6307 | _6309;
    assign _6303 = _6299 == _3556;
    assign _6299 = _2124[7:6];
    assign _6301 = _6299 == _2544;
    assign _6304 = _6301 | _6303;
    assign _6297 = _6293 == _3556;
    assign _6293 = _2124[9:8];
    assign _6295 = _6293 == _2544;
    assign _6298 = _6295 | _6297;
    assign _6291 = _6287 == _3556;
    assign _6287 = _2124[11:10];
    assign _6289 = _6287 == _2544;
    assign _6292 = _6289 | _6291;
    assign _6285 = _6281 == _3556;
    assign _6281 = _2124[13:12];
    assign _6283 = _6281 == _2544;
    assign _6286 = _6283 | _6285;
    assign _6279 = _6275 == _3556;
    assign _6275 = _2124[15:14];
    assign _6277 = _6275 == _2544;
    assign _6280 = _6277 | _6279;
    assign _6323 = { _6280,
                     _6286,
                     _6292,
                     _6298,
                     _6304,
                     _6310,
                     _6316,
                     _6322 };
    assign _6272 = _6268 == _3556;
    assign _6268 = _2090[1:0];
    assign _6270 = _6268 == _2544;
    assign _6273 = _6270 | _6272;
    assign _6266 = _6262 == _3556;
    assign _6262 = _2090[3:2];
    assign _6264 = _6262 == _2544;
    assign _6267 = _6264 | _6266;
    assign _6260 = _6256 == _3556;
    assign _6256 = _2090[5:4];
    assign _6258 = _6256 == _2544;
    assign _6261 = _6258 | _6260;
    assign _6254 = _6250 == _3556;
    assign _6250 = _2090[7:6];
    assign _6252 = _6250 == _2544;
    assign _6255 = _6252 | _6254;
    assign _6248 = _6244 == _3556;
    assign _6244 = _2090[9:8];
    assign _6246 = _6244 == _2544;
    assign _6249 = _6246 | _6248;
    assign _6242 = _6238 == _3556;
    assign _6238 = _2090[11:10];
    assign _6240 = _6238 == _2544;
    assign _6243 = _6240 | _6242;
    assign _6236 = _6232 == _3556;
    assign _6232 = _2090[13:12];
    assign _6234 = _6232 == _2544;
    assign _6237 = _6234 | _6236;
    assign _6230 = _6226 == _3556;
    assign _6226 = _2090[15:14];
    assign _6228 = _6226 == _2544;
    assign _6231 = _6228 | _6230;
    assign _6274 = { _6231,
                     _6237,
                     _6243,
                     _6249,
                     _6255,
                     _6261,
                     _6267,
                     _6273 };
    always @* begin
        case (f_winner)
        0:
            _6422 = _6274;
        1:
            _6422 = _6323;
        2:
            _6422 = _6372;
        default:
            _6422 = _6421;
        endcase
    end
    assign _6472 = f_entry_now ? _6471 : _6422;
    assign _6473 = _6472 & f_a_mask;
    assign _6224 = ~ f_a_mask;
    assign _6225 = _185 & _6224;
    assign _6474 = _6225 | _6473;
    assign _6476 = _6474 | _6475;
    assign _6217 = ~ f_slot;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6218 <= _2482;
        else
            if (_6217)
                _6218 <= _186;
    end
    assign _184 = _6218;
    assign _6219 = f_slot ? _187 : _184;
    assign _185 = _6219;
    assign _6477 = _6222 ? _6476 : _185;
    assign _6479 = f_stop_me ? _2482 : _6477;
    assign _6481 = f_start_ok ? _2482 : _6479;
    assign _186 = _6481;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6484 <= _2482;
        else
            if (f_slot)
                _6484 <= _186;
    end
    assign _187 = _6484;
    assign _4372 = { _679,
                     _679 };
    assign _4373 = { _4372,
                     _4372 };
    assign _4374 = { _4373,
                     _4373 };
    assign _4375 = _681 & _4374;
    assign _4376 = _4375 & _187;
    assign f_poe = _4376 | _4378;
    assign _6487 = f_poe & _6486;
    assign _190 = host_open_drain;
    assign _9970 = ~ _190;
    assign _4346 = _4335[2:0];
    always @* begin
        case (_4346)
        0:
            _4347 = f_lane0_ck;
        1:
            _4347 = f_lane1_ck;
        default:
            _4347 = _4338;
        endcase
    end
    assign _4344 = f_lane1_out & _4338;
    assign _4343 = ~ f_lane1_out;
    assign _4341 = ~ f_lane0_out;
    assign _4342 = _4341 & _4338;
    assign _4340 = f_lane0_out & _4338;
    assign _4339 = ~ f_lane0_out;
    assign _4338 = f_pout[0:0];
    assign _4337 = _4335[2:0];
    always @* begin
        case (_4337)
        0:
            _4345 = _4338;
        1:
            _4345 = f_lane0_out;
        2:
            _4345 = _4339;
        3:
            _4345 = _4340;
        4:
            _4345 = _4342;
        5:
            _4345 = f_lane1_out;
        6:
            _4345 = _4343;
        default:
            _4345 = _4344;
        endcase
    end
    assign _4334 = _683[2:0];
    assign _4333 = _685[0:0];
    assign _4335 = { _4333,
                     _4334 };
    assign _4336 = _4335[3:3];
    assign _4348 = _4336 ? _4347 : _4345;
    assign _4330 = _4319[2:0];
    always @* begin
        case (_4330)
        0:
            _4331 = f_lane0_ck;
        1:
            _4331 = f_lane1_ck;
        default:
            _4331 = _4322;
        endcase
    end
    assign _4328 = f_lane1_out & _4322;
    assign _4327 = ~ f_lane1_out;
    assign _4325 = ~ f_lane0_out;
    assign _4326 = _4325 & _4322;
    assign _4324 = f_lane0_out & _4322;
    assign _4323 = ~ f_lane0_out;
    assign _4322 = f_pout[1:1];
    assign _4321 = _4319[2:0];
    always @* begin
        case (_4321)
        0:
            _4329 = _4322;
        1:
            _4329 = f_lane0_out;
        2:
            _4329 = _4323;
        3:
            _4329 = _4324;
        4:
            _4329 = _4326;
        5:
            _4329 = f_lane1_out;
        6:
            _4329 = _4327;
        default:
            _4329 = _4328;
        endcase
    end
    assign _4318 = _683[5:3];
    assign _4317 = _685[1:1];
    assign _4319 = { _4317,
                     _4318 };
    assign _4320 = _4319[3:3];
    assign _4332 = _4320 ? _4331 : _4329;
    assign _4314 = _4303[2:0];
    always @* begin
        case (_4314)
        0:
            _4315 = f_lane0_ck;
        1:
            _4315 = f_lane1_ck;
        default:
            _4315 = _4306;
        endcase
    end
    assign _4312 = f_lane1_out & _4306;
    assign _4311 = ~ f_lane1_out;
    assign _4309 = ~ f_lane0_out;
    assign _4310 = _4309 & _4306;
    assign _4308 = f_lane0_out & _4306;
    assign _4307 = ~ f_lane0_out;
    assign _4306 = f_pout[2:2];
    assign _4305 = _4303[2:0];
    always @* begin
        case (_4305)
        0:
            _4313 = _4306;
        1:
            _4313 = f_lane0_out;
        2:
            _4313 = _4307;
        3:
            _4313 = _4308;
        4:
            _4313 = _4310;
        5:
            _4313 = f_lane1_out;
        6:
            _4313 = _4311;
        default:
            _4313 = _4312;
        endcase
    end
    assign _4302 = _683[8:6];
    assign _4301 = _685[2:2];
    assign _4303 = { _4301,
                     _4302 };
    assign _4304 = _4303[3:3];
    assign _4316 = _4304 ? _4315 : _4313;
    assign _4298 = _4287[2:0];
    always @* begin
        case (_4298)
        0:
            _4299 = f_lane0_ck;
        1:
            _4299 = f_lane1_ck;
        default:
            _4299 = _4290;
        endcase
    end
    assign _4296 = f_lane1_out & _4290;
    assign _4295 = ~ f_lane1_out;
    assign _4293 = ~ f_lane0_out;
    assign _4294 = _4293 & _4290;
    assign _4292 = f_lane0_out & _4290;
    assign _4291 = ~ f_lane0_out;
    assign _4290 = f_pout[3:3];
    assign _4289 = _4287[2:0];
    always @* begin
        case (_4289)
        0:
            _4297 = _4290;
        1:
            _4297 = f_lane0_out;
        2:
            _4297 = _4291;
        3:
            _4297 = _4292;
        4:
            _4297 = _4294;
        5:
            _4297 = f_lane1_out;
        6:
            _4297 = _4295;
        default:
            _4297 = _4296;
        endcase
    end
    assign _4286 = _683[11:9];
    assign _4285 = _685[3:3];
    assign _4287 = { _4285,
                     _4286 };
    assign _4288 = _4287[3:3];
    assign _4300 = _4288 ? _4299 : _4297;
    assign _4282 = _4271[2:0];
    always @* begin
        case (_4282)
        0:
            _4283 = f_lane0_ck;
        1:
            _4283 = f_lane1_ck;
        default:
            _4283 = _4274;
        endcase
    end
    assign _4280 = f_lane1_out & _4274;
    assign _4279 = ~ f_lane1_out;
    assign _4277 = ~ f_lane0_out;
    assign _4278 = _4277 & _4274;
    assign _4276 = f_lane0_out & _4274;
    assign _4275 = ~ f_lane0_out;
    assign _4274 = f_pout[4:4];
    assign _4273 = _4271[2:0];
    always @* begin
        case (_4273)
        0:
            _4281 = _4274;
        1:
            _4281 = f_lane0_out;
        2:
            _4281 = _4275;
        3:
            _4281 = _4276;
        4:
            _4281 = _4278;
        5:
            _4281 = f_lane1_out;
        6:
            _4281 = _4279;
        default:
            _4281 = _4280;
        endcase
    end
    assign _4270 = _683[14:12];
    assign _4269 = _685[4:4];
    assign _4271 = { _4269,
                     _4270 };
    assign _4272 = _4271[3:3];
    assign _4284 = _4272 ? _4283 : _4281;
    assign _4266 = _4255[2:0];
    always @* begin
        case (_4266)
        0:
            _4267 = f_lane0_ck;
        1:
            _4267 = f_lane1_ck;
        default:
            _4267 = _4258;
        endcase
    end
    assign _4264 = f_lane1_out & _4258;
    assign _4263 = ~ f_lane1_out;
    assign _4261 = ~ f_lane0_out;
    assign _4262 = _4261 & _4258;
    assign _4260 = f_lane0_out & _4258;
    assign _4259 = ~ f_lane0_out;
    assign _4258 = f_pout[5:5];
    assign _4257 = _4255[2:0];
    always @* begin
        case (_4257)
        0:
            _4265 = _4258;
        1:
            _4265 = f_lane0_out;
        2:
            _4265 = _4259;
        3:
            _4265 = _4260;
        4:
            _4265 = _4262;
        5:
            _4265 = f_lane1_out;
        6:
            _4265 = _4263;
        default:
            _4265 = _4264;
        endcase
    end
    assign _4254 = _683[17:15];
    assign _4253 = _685[5:5];
    assign _4255 = { _4253,
                     _4254 };
    assign _4256 = _4255[3:3];
    assign _4268 = _4256 ? _4267 : _4265;
    assign _4250 = _4239[2:0];
    always @* begin
        case (_4250)
        0:
            _4251 = f_lane0_ck;
        1:
            _4251 = f_lane1_ck;
        default:
            _4251 = _4242;
        endcase
    end
    assign _4248 = f_lane1_out & _4242;
    assign _4247 = ~ f_lane1_out;
    assign _4245 = ~ f_lane0_out;
    assign _4246 = _4245 & _4242;
    assign _4244 = f_lane0_out & _4242;
    assign _4243 = ~ f_lane0_out;
    assign _4242 = f_pout[6:6];
    assign _4241 = _4239[2:0];
    always @* begin
        case (_4241)
        0:
            _4249 = _4242;
        1:
            _4249 = f_lane0_out;
        2:
            _4249 = _4243;
        3:
            _4249 = _4244;
        4:
            _4249 = _4246;
        5:
            _4249 = f_lane1_out;
        6:
            _4249 = _4247;
        default:
            _4249 = _4248;
        endcase
    end
    assign _4238 = _683[20:18];
    assign _4237 = _685[6:6];
    assign _4239 = { _4237,
                     _4238 };
    assign _4240 = _4239[3:3];
    assign _4252 = _4240 ? _4251 : _4249;
    assign _6506 = _3451 & _192;
    assign _192 = host_lane1_cpha;
    assign _6504 = ~ _192;
    assign _6505 = f_strobe1 ? _6504 : _4233;
    assign _6507 = _6495 ? _6506 : _6505;
    assign _6509 = _6490 ? _3489 : _6507;
    assign _193 = _6509;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4233 <= _3489;
        else
            _4233 <= _193;
    end
    assign _195 = host_lane1_cpol;
    assign f_lane1_ck = _195 ^ _4233;
    assign _6528 = _3085 & _197;
    assign _197 = host_lane0_cpha;
    assign _6526 = ~ _197;
    assign _6527 = f_strobe0 ? _6526 : _4229;
    assign _6529 = _6517 ? _6528 : _6527;
    assign _6531 = _6512 ? _3489 : _6529;
    assign _198 = _6531;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4229 <= _3489;
        else
            _4229 <= _198;
    end
    assign _200 = host_lane0_cpol;
    assign f_lane0_ck = _200 ^ _4229;
    assign _4226 = _4207[2:0];
    always @* begin
        case (_4226)
        0:
            _4235 = f_lane0_ck;
        1:
            _4235 = f_lane1_ck;
        default:
            _4235 = _4218;
        endcase
    end
    assign _4224 = f_lane1_out & _4218;
    assign _4223 = ~ f_lane1_out;
    assign _4221 = ~ f_lane0_out;
    assign _4222 = _4221 & _4218;
    assign _4220 = f_lane0_out & _4218;
    assign _4219 = ~ f_lane0_out;
    assign _4215 = ~ _4213;
    assign _4216 = _4215 & _203;
    assign _9958 = _9957[3:0];
    assign _9960 = { _9958,
                     _3494 };
    assign _9954 = _9953[5:0];
    assign _9956 = { _9954,
                     _3580 };
    assign _9950 = f_tx_sr[6:0];
    assign _9952 = { _9950,
                     _3489 };
    assign _9949 = f_w_tx_pin[0:0];
    assign _9953 = _9949 ? _9952 : f_tx_sr;
    assign _9948 = f_w_tx_pin[1:1];
    assign _9957 = _9948 ? _9956 : _9953;
    assign _9947 = f_w_tx_pin[2:2];
    assign _9961 = _9947 ? _9960 : _9957;
    assign _9962 = _9961 & _6475;
    assign _2306 = _2305[3:0];
    assign _2308 = { _2306,
                     _3494 };
    assign _2302 = _2301[5:0];
    assign _2304 = { _2302,
                     _3580 };
    assign _2298 = _2297[6:0];
    assign _2300 = { _2298,
                     _3489 };
    assign _2295 = 8'b00001111;
    assign _2294 = 8'b00000011;
    always @* begin
        case (_2292)
        0:
            _2297 = _4046;
        1:
            _2297 = _2294;
        2:
            _2297 = _2295;
        default:
            _2297 = _4042;
        endcase
    end
    assign _2277 = f_w_tx_pin[0:0];
    assign _2301 = _2277 ? _2300 : _2297;
    assign _2276 = f_w_tx_pin[1:1];
    assign _2305 = _2276 ? _2304 : _2301;
    assign _2275 = f_w_tx_pin[2:2];
    assign _2309 = _2275 ? _2308 : _2305;
    assign _2262 = ~ f_entry_now;
    assign f_a_tx_en = _2262 & _2267;
    assign _2310 = f_a_tx_en ? _2309 : _2482;
    assign _6475 = _2310 & _2479;
    assign _9945 = ~ _6475;
    assign _9938 = _2227[1:0];
    assign _9940 = _9938 == _3556;
    assign _9935 = _2227[3:2];
    assign _9937 = _9935 == _3556;
    assign _9932 = _2227[5:4];
    assign _9934 = _9932 == _3556;
    assign _9929 = _2227[7:6];
    assign _9931 = _9929 == _3556;
    assign _9926 = _2227[9:8];
    assign _9928 = _9926 == _3556;
    assign _9923 = _2227[11:10];
    assign _9925 = _9923 == _3556;
    assign _9920 = _2227[13:12];
    assign _9922 = _9920 == _3556;
    assign _9917 = _2227[15:14];
    assign _9919 = _9917 == _3556;
    assign _9941 = { _9919,
                     _9922,
                     _9925,
                     _9928,
                     _9931,
                     _9934,
                     _9937,
                     _9940 };
    assign _9912 = _2192[1:0];
    assign _9914 = _9912 == _3556;
    assign _9909 = _2192[3:2];
    assign _9911 = _9909 == _3556;
    assign _9906 = _2192[5:4];
    assign _9908 = _9906 == _3556;
    assign _9903 = _2192[7:6];
    assign _9905 = _9903 == _3556;
    assign _9900 = _2192[9:8];
    assign _9902 = _9900 == _3556;
    assign _9897 = _2192[11:10];
    assign _9899 = _9897 == _3556;
    assign _9894 = _2192[13:12];
    assign _9896 = _9894 == _3556;
    assign _9891 = _2192[15:14];
    assign _9893 = _9891 == _3556;
    assign _9915 = { _9893,
                     _9896,
                     _9899,
                     _9902,
                     _9905,
                     _9908,
                     _9911,
                     _9914 };
    assign _9887 = _2158[1:0];
    assign _9889 = _9887 == _3556;
    assign _9884 = _2158[3:2];
    assign _9886 = _9884 == _3556;
    assign _9881 = _2158[5:4];
    assign _9883 = _9881 == _3556;
    assign _9878 = _2158[7:6];
    assign _9880 = _9878 == _3556;
    assign _9875 = _2158[9:8];
    assign _9877 = _9875 == _3556;
    assign _9872 = _2158[11:10];
    assign _9874 = _9872 == _3556;
    assign _9869 = _2158[13:12];
    assign _9871 = _9869 == _3556;
    assign _9866 = _2158[15:14];
    assign _9868 = _9866 == _3556;
    assign _9890 = { _9868,
                     _9871,
                     _9874,
                     _9877,
                     _9880,
                     _9883,
                     _9886,
                     _9889 };
    assign _9862 = _2124[1:0];
    assign _9864 = _9862 == _3556;
    assign _9859 = _2124[3:2];
    assign _9861 = _9859 == _3556;
    assign _9856 = _2124[5:4];
    assign _9858 = _9856 == _3556;
    assign _9853 = _2124[7:6];
    assign _9855 = _9853 == _3556;
    assign _9850 = _2124[9:8];
    assign _9852 = _9850 == _3556;
    assign _9847 = _2124[11:10];
    assign _9849 = _9847 == _3556;
    assign _9844 = _2124[13:12];
    assign _9846 = _9844 == _3556;
    assign _9841 = _2124[15:14];
    assign _9843 = _9841 == _3556;
    assign _9865 = { _9843,
                     _9846,
                     _9849,
                     _9852,
                     _9855,
                     _9858,
                     _9861,
                     _9864 };
    assign _9837 = _2090[1:0];
    assign _9839 = _9837 == _3556;
    assign _9834 = _2090[3:2];
    assign _9836 = _9834 == _3556;
    assign _9831 = _2090[5:4];
    assign _9833 = _9831 == _3556;
    assign _9828 = _2090[7:6];
    assign _9830 = _9828 == _3556;
    assign _9825 = _2090[9:8];
    assign _9827 = _9825 == _3556;
    assign _9822 = _2090[11:10];
    assign _9824 = _9822 == _3556;
    assign _9819 = _2090[13:12];
    assign _9821 = _9819 == _3556;
    assign _9816 = _2090[15:14];
    assign _9818 = _9816 == _3556;
    assign _9840 = { _9818,
                     _9821,
                     _9824,
                     _9827,
                     _9830,
                     _9833,
                     _9836,
                     _9839 };
    always @* begin
        case (f_winner)
        0:
            _9916 = _9840;
        1:
            _9916 = _9865;
        2:
            _9916 = _9890;
        default:
            _9916 = _9915;
        endcase
    end
    assign _9942 = f_entry_now ? _9941 : _9916;
    assign _9943 = _9942 & f_a_mask;
    assign _2473 = _2468[1:0];
    assign _2475 = _2473 == _3580;
    assign _2470 = _2468[2:2];
    assign _2471 = _2470 == f_slot;
    assign _2468 = _202[15:12];
    assign _2469 = _2468[3:3];
    assign _2472 = _2469 & _2471;
    assign _2476 = _2472 & _2475;
    assign _2463 = _2458[1:0];
    assign _2465 = _2463 == _3580;
    assign _2460 = _2458[2:2];
    assign _2461 = _2460 == f_slot;
    assign _2458 = _202[11:8];
    assign _2459 = _2458[3:3];
    assign _2462 = _2459 & _2461;
    assign _2466 = _2462 & _2465;
    assign _2453 = _2448[1:0];
    assign _2455 = _2453 == _3580;
    assign _2450 = _2448[2:2];
    assign _2451 = _2450 == f_slot;
    assign _2448 = _202[7:4];
    assign _2449 = _2448[3:3];
    assign _2452 = _2449 & _2451;
    assign _2456 = _2452 & _2455;
    assign _2444 = _2439[1:0];
    assign _2446 = _2444 == _3580;
    assign _2441 = _2439[2:2];
    assign _2442 = _2441 == f_slot;
    assign _2439 = _202[3:0];
    assign _2440 = _2439[3:3];
    assign _2443 = _2440 & _2442;
    assign _2447 = _2443 & _2446;
    assign _2457 = _2447 | _2456;
    assign _2467 = _2457 | _2466;
    assign _2477 = _2467 | _2476;
    assign _2434 = _2429[1:0];
    assign _2436 = _2434 == _2544;
    assign _2431 = _2429[2:2];
    assign _2432 = _2431 == f_slot;
    assign _2429 = _202[15:12];
    assign _2430 = _2429[3:3];
    assign _2433 = _2430 & _2432;
    assign _2437 = _2433 & _2436;
    assign _2424 = _2419[1:0];
    assign _2426 = _2424 == _2544;
    assign _2421 = _2419[2:2];
    assign _2422 = _2421 == f_slot;
    assign _2419 = _202[11:8];
    assign _2420 = _2419[3:3];
    assign _2423 = _2420 & _2422;
    assign _2427 = _2423 & _2426;
    assign _2414 = _2409[1:0];
    assign _2416 = _2414 == _2544;
    assign _2411 = _2409[2:2];
    assign _2412 = _2411 == f_slot;
    assign _2409 = _202[7:4];
    assign _2410 = _2409[3:3];
    assign _2413 = _2410 & _2412;
    assign _2417 = _2413 & _2416;
    assign _2405 = _2400[1:0];
    assign _2407 = _2405 == _2544;
    assign _2402 = _2400[2:2];
    assign _2403 = _2402 == f_slot;
    assign _2400 = _202[3:0];
    assign _2401 = _2400[3:3];
    assign _2404 = _2401 & _2403;
    assign _2408 = _2404 & _2407;
    assign _2418 = _2408 | _2417;
    assign _2428 = _2418 | _2427;
    assign _2438 = _2428 | _2437;
    assign _2395 = _2390[1:0];
    assign _2397 = _2395 == _3556;
    assign _2392 = _2390[2:2];
    assign _2393 = _2392 == f_slot;
    assign _2390 = _202[15:12];
    assign _2391 = _2390[3:3];
    assign _2394 = _2391 & _2393;
    assign _2398 = _2394 & _2397;
    assign _2385 = _2380[1:0];
    assign _2387 = _2385 == _3556;
    assign _2382 = _2380[2:2];
    assign _2383 = _2382 == f_slot;
    assign _2380 = _202[11:8];
    assign _2381 = _2380[3:3];
    assign _2384 = _2381 & _2383;
    assign _2388 = _2384 & _2387;
    assign _2375 = _2370[1:0];
    assign _2377 = _2375 == _3556;
    assign _2372 = _2370[2:2];
    assign _2373 = _2372 == f_slot;
    assign _2370 = _202[7:4];
    assign _2371 = _2370[3:3];
    assign _2374 = _2371 & _2373;
    assign _2378 = _2374 & _2377;
    assign _2366 = _2361[1:0];
    assign _2368 = _2366 == _3556;
    assign _2363 = _2361[2:2];
    assign _2364 = _2363 == f_slot;
    assign _2361 = _202[3:0];
    assign _2362 = _2361[3:3];
    assign _2365 = _2362 & _2364;
    assign _2369 = _2365 & _2368;
    assign _2379 = _2369 | _2378;
    assign _2389 = _2379 | _2388;
    assign _2399 = _2389 | _2398;
    assign _2356 = _2351[1:0];
    assign _2358 = _2356 == _2636;
    assign _2353 = _2351[2:2];
    assign _2354 = _2353 == f_slot;
    assign _2351 = _202[15:12];
    assign _2352 = _2351[3:3];
    assign _2355 = _2352 & _2354;
    assign _2359 = _2355 & _2358;
    assign _2346 = _2341[1:0];
    assign _2348 = _2346 == _2636;
    assign _2343 = _2341[2:2];
    assign _2344 = _2343 == f_slot;
    assign _2341 = _202[11:8];
    assign _2342 = _2341[3:3];
    assign _2345 = _2342 & _2344;
    assign _2349 = _2345 & _2348;
    assign _2336 = _2331[1:0];
    assign _2338 = _2336 == _2636;
    assign _2333 = _2331[2:2];
    assign _2334 = _2333 == f_slot;
    assign _2331 = _202[7:4];
    assign _2332 = _2331[3:3];
    assign _2335 = _2332 & _2334;
    assign _2339 = _2335 & _2338;
    assign _2327 = _2322[1:0];
    assign _2329 = _2327 == _2636;
    assign _2324 = _2322[2:2];
    assign _2325 = _2324 == f_slot;
    assign _202 = host_out_sel;
    assign _2322 = _202[3:0];
    assign _2323 = _2322[3:3];
    assign _2326 = _2323 & _2325;
    assign _2330 = _2326 & _2329;
    assign _2340 = _2330 | _2339;
    assign _2350 = _2340 | _2349;
    assign _2360 = _2350 | _2359;
    assign _2478 = { _3494,
                     _2360,
                     _2399,
                     _2438,
                     _2477 };
    assign _2315 = { f_slot,
                     f_slot };
    assign _2316 = { _2315,
                     _2315 };
    assign _2317 = { _2316,
                     _2316 };
    assign _2318 = _681 ^ _2317;
    assign _2312 = { _679,
                     _679 };
    assign _2313 = { _2312,
                     _2312 };
    assign _2314 = { _2313,
                     _2313 };
    assign _2319 = _2314 & _2318;
    assign _2320 = ~ _2319;
    assign _2479 = _2320 | _2478;
    assign _2256 = _2227[1:0];
    assign _2258 = _2256 == _3580;
    assign _2259 = ~ _2258;
    assign _2252 = _2227[3:2];
    assign _2254 = _2252 == _3580;
    assign _2255 = ~ _2254;
    assign _2248 = _2227[5:4];
    assign _2250 = _2248 == _3580;
    assign _2251 = ~ _2250;
    assign _2244 = _2227[7:6];
    assign _2246 = _2244 == _3580;
    assign _2247 = ~ _2246;
    assign _2240 = _2227[9:8];
    assign _2242 = _2240 == _3580;
    assign _2243 = ~ _2242;
    assign _2236 = _2227[11:10];
    assign _2238 = _2236 == _3580;
    assign _2239 = ~ _2238;
    assign _2232 = _2227[13:12];
    assign _2234 = _2232 == _3580;
    assign _2235 = ~ _2234;
    assign _2227 = f_rec[15:0];
    assign _2228 = _2227[15:14];
    assign _2230 = _2228 == _3580;
    assign _2231 = ~ _2230;
    assign _2260 = { _2231,
                     _2235,
                     _2239,
                     _2243,
                     _2247,
                     _2251,
                     _2255,
                     _2259 };
    assign _2221 = _2192[1:0];
    assign _2223 = _2221 == _3580;
    assign _2224 = ~ _2223;
    assign _2217 = _2192[3:2];
    assign _2219 = _2217 == _3580;
    assign _2220 = ~ _2219;
    assign _2213 = _2192[5:4];
    assign _2215 = _2213 == _3580;
    assign _2216 = ~ _2215;
    assign _2209 = _2192[7:6];
    assign _2211 = _2209 == _3580;
    assign _2212 = ~ _2211;
    assign _2205 = _2192[9:8];
    assign _2207 = _2205 == _3580;
    assign _2208 = ~ _2207;
    assign _2201 = _2192[11:10];
    assign _2203 = _2201 == _3580;
    assign _2204 = ~ _2203;
    assign _2197 = _2192[13:12];
    assign _2199 = _2197 == _3580;
    assign _2200 = ~ _2199;
    assign _2192 = _1395[77:62];
    assign _2193 = _2192[15:14];
    assign _2195 = _2193 == _3580;
    assign _2196 = ~ _2195;
    assign _2225 = { _2196,
                     _2200,
                     _2204,
                     _2208,
                     _2212,
                     _2216,
                     _2220,
                     _2224 };
    assign _2187 = _2158[1:0];
    assign _2189 = _2187 == _3580;
    assign _2190 = ~ _2189;
    assign _2183 = _2158[3:2];
    assign _2185 = _2183 == _3580;
    assign _2186 = ~ _2185;
    assign _2179 = _2158[5:4];
    assign _2181 = _2179 == _3580;
    assign _2182 = ~ _2181;
    assign _2175 = _2158[7:6];
    assign _2177 = _2175 == _3580;
    assign _2178 = ~ _2177;
    assign _2171 = _2158[9:8];
    assign _2173 = _2171 == _3580;
    assign _2174 = ~ _2173;
    assign _2167 = _2158[11:10];
    assign _2169 = _2167 == _3580;
    assign _2170 = ~ _2169;
    assign _2163 = _2158[13:12];
    assign _2165 = _2163 == _3580;
    assign _2166 = ~ _2165;
    assign _2158 = _1383[77:62];
    assign _2159 = _2158[15:14];
    assign _2161 = _2159 == _3580;
    assign _2162 = ~ _2161;
    assign _2191 = { _2162,
                     _2166,
                     _2170,
                     _2174,
                     _2178,
                     _2182,
                     _2186,
                     _2190 };
    assign _2153 = _2124[1:0];
    assign _2155 = _2153 == _3580;
    assign _2156 = ~ _2155;
    assign _2149 = _2124[3:2];
    assign _2151 = _2149 == _3580;
    assign _2152 = ~ _2151;
    assign _2145 = _2124[5:4];
    assign _2147 = _2145 == _3580;
    assign _2148 = ~ _2147;
    assign _2141 = _2124[7:6];
    assign _2143 = _2141 == _3580;
    assign _2144 = ~ _2143;
    assign _2137 = _2124[9:8];
    assign _2139 = _2137 == _3580;
    assign _2140 = ~ _2139;
    assign _2133 = _2124[11:10];
    assign _2135 = _2133 == _3580;
    assign _2136 = ~ _2135;
    assign _2129 = _2124[13:12];
    assign _2131 = _2129 == _3580;
    assign _2132 = ~ _2131;
    assign _2124 = _1374[77:62];
    assign _2125 = _2124[15:14];
    assign _2127 = _2125 == _3580;
    assign _2128 = ~ _2127;
    assign _2157 = { _2128,
                     _2132,
                     _2136,
                     _2140,
                     _2144,
                     _2148,
                     _2152,
                     _2156 };
    assign _2119 = _2090[1:0];
    assign _2121 = _2119 == _3580;
    assign _2122 = ~ _2121;
    assign _2115 = _2090[3:2];
    assign _2117 = _2115 == _3580;
    assign _2118 = ~ _2117;
    assign _2111 = _2090[5:4];
    assign _2113 = _2111 == _3580;
    assign _2114 = ~ _2113;
    assign _2107 = _2090[7:6];
    assign _2109 = _2107 == _3580;
    assign _2110 = ~ _2109;
    assign _2103 = _2090[9:8];
    assign _2105 = _2103 == _3580;
    assign _2106 = ~ _2105;
    assign _2099 = _2090[11:10];
    assign _2101 = _2099 == _3580;
    assign _2102 = ~ _2101;
    assign _2095 = _2090[13:12];
    assign _2097 = _2095 == _3580;
    assign _2098 = ~ _2097;
    assign _2090 = _695[77:62];
    assign _2091 = _2090[15:14];
    assign _2093 = _2091 == _3580;
    assign _2094 = ~ _2093;
    assign _2123 = { _2094,
                     _2098,
                     _2102,
                     _2106,
                     _2110,
                     _2114,
                     _2118,
                     _2122 };
    always @* begin
        case (f_winner)
        0:
            _2226 = _2123;
        1:
            _2226 = _2157;
        2:
            _2226 = _2191;
        default:
            _2226 = _2225;
        endcase
    end
    assign _2261 = f_entry_now ? _2260 : _2226;
    assign f_a_mask = _2261 & _2479;
    assign _9814 = ~ f_a_mask;
    assign _9815 = _204 & _9814;
    assign _9944 = _9815 | _9943;
    assign _9946 = _9944 & _9945;
    assign _9963 = _9946 | _9962;
    assign _6534 = ~ f_slot;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6535 <= _2482;
        else
            if (_6534)
                _6535 <= _676;
    end
    assign _203 = _6535;
    assign _6536 = f_slot ? _677 : _203;
    assign _204 = _6536;
    assign _2080 = _230 == _3580;
    assign f_drive = _2080 | _1307;
    assign _6222 = f_act_en & f_drive;
    assign _9964 = _6222 ? _9963 : _204;
    assign _2696 = _2695 & _679;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2699 <= _3489;
        else
            _2699 <= _2696;
    end
    assign _2700 = f_slot & _2699;
    assign _2690 = _2689 & f_slot;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2693 <= _3489;
        else
            _2693 <= _2690;
    end
    assign _206 = host_cover_en;
    assign _208 = host_trace_en;
    assign _2687 = _208 & _206;
    assign _2688 = ~ _2687;
    assign _2679 = { gnd,
                     _2667 };
    assign _2678 = { gnd,
                     _2674 };
    assign _2680 = _2678 + _2679;
    assign _2681 = _2658 < _2680;
    assign _2682 = ~ _2681;
    assign _2675 = _2674 < _2651;
    assign _2676 = ~ _2675;
    assign _2669 = { gnd,
                     _610 };
    assign _2670 = _2669 < _2667;
    assign _2664 = { gnd,
                     _606 };
    assign _2668 = _2664 < _2667;
    assign _2671 = _2668 & _2670;
    assign _2677 = _2671 & _2676;
    assign _2683 = _2677 & _2682;
    assign _2663 = ~ _679;
    assign _2684 = _2663 | _2683;
    assign _2659 = { gnd,
                     _2651 };
    assign _2660 = _2658 < _2659;
    assign _2661 = ~ _2660;
    assign _2653 = { gnd,
                     _612 };
    assign _2654 = _2653 < _2651;
    assign _2648 = { gnd,
                     _608 };
    assign _2652 = _2648 < _2651;
    assign _2655 = _2652 & _2654;
    assign _2662 = _2655 & _2661;
    assign _2685 = _2662 & _2684;
    assign _210 = host_crc_expect;
    assign _9805 = 32'b11111111111111111111111111111111;
    assign _6651 = 32'b11101101101110001000001100100000;
    assign _6649 = _6643[31:1];
    assign _6650 = { _3489,
                     _6649 };
    assign _6652 = _6650 ^ _6651;
    assign _6646 = _6643[31:1];
    assign _6647 = { _3489,
                     _6646 };
    assign _6639 = _6633[31:1];
    assign _6640 = { _3489,
                     _6639 };
    assign _6642 = _6640 ^ _6651;
    assign _6636 = _6633[31:1];
    assign _6637 = { _3489,
                     _6636 };
    assign _6629 = _6623[31:1];
    assign _6630 = { _3489,
                     _6629 };
    assign _6632 = _6630 ^ _6651;
    assign _6626 = _6623[31:1];
    assign _6627 = { _3489,
                     _6626 };
    assign _6619 = _6613[31:1];
    assign _6620 = { _3489,
                     _6619 };
    assign _6622 = _6620 ^ _6651;
    assign _6616 = _6613[31:1];
    assign _6617 = { _3489,
                     _6616 };
    assign _6609 = _6603[31:1];
    assign _6610 = { _3489,
                     _6609 };
    assign _6612 = _6610 ^ _6651;
    assign _6606 = _6603[31:1];
    assign _6607 = { _3489,
                     _6606 };
    assign _6599 = _6593[31:1];
    assign _6600 = { _3489,
                     _6599 };
    assign _6602 = _6600 ^ _6651;
    assign _6596 = _6593[31:1];
    assign _6597 = { _3489,
                     _6596 };
    assign _6589 = _6583[31:1];
    assign _6590 = { _3489,
                     _6589 };
    assign _6592 = _6590 ^ _6651;
    assign _6586 = _6583[31:1];
    assign _6587 = { _3489,
                     _6586 };
    assign _6579 = _6573[31:1];
    assign _6580 = { _3489,
                     _6579 };
    assign _6582 = _6580 ^ _6651;
    assign _6576 = _6573[31:1];
    assign _6577 = { _3489,
                     _6576 };
    assign _6570 = _367[127:120];
    assign _6569 = _367[119:112];
    assign _6568 = _367[111:104];
    assign _6567 = _367[103:96];
    assign _6566 = _367[95:88];
    assign _6565 = _367[87:80];
    assign _6564 = _367[79:72];
    assign _6563 = _367[71:64];
    assign _6562 = _367[63:56];
    assign _6561 = _367[55:48];
    assign _6560 = _367[47:40];
    assign _6559 = _367[39:32];
    assign _6558 = _367[31:24];
    assign _6557 = _367[23:16];
    assign _6556 = _367[15:8];
    assign _6555 = _367[7:0];
    assign _6552 = f_sw_cnt[3:0];
    assign _6554 = _6552 - _3754;
    always @* begin
        case (_6554)
        0:
            _6571 = _6555;
        1:
            _6571 = _6556;
        2:
            _6571 = _6557;
        3:
            _6571 = _6558;
        4:
            _6571 = _6559;
        5:
            _6571 = _6560;
        6:
            _6571 = _6561;
        7:
            _6571 = _6562;
        8:
            _6571 = _6563;
        9:
            _6571 = _6564;
        10:
            _6571 = _6565;
        11:
            _6571 = _6566;
        12:
            _6571 = _6567;
        13:
            _6571 = _6568;
        14:
            _6571 = _6569;
        default:
            _6571 = _6570;
        endcase
    end
    assign _6572 = { _4861,
                     _6571 };
    assign _6549 = f_sw_cnt == _4908;
    assign _6550 = ~ _6549;
    assign _6654 = _6550 ? _6653 : _6544;
    assign _6544 = _6539 ? _9805 : _6542;
    assign _6655 = f_sweeping ? _6654 : _6544;
    assign _211 = _6655;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6542 <= _9805;
        else
            _6542 <= _211;
    end
    assign _6573 = _6542 ^ _6572;
    assign _6574 = _6573[0:0];
    assign _6583 = _6574 ? _6582 : _6577;
    assign _6584 = _6583[0:0];
    assign _6593 = _6584 ? _6592 : _6587;
    assign _6594 = _6593[0:0];
    assign _6603 = _6594 ? _6602 : _6597;
    assign _6604 = _6603[0:0];
    assign _6613 = _6604 ? _6612 : _6607;
    assign _6614 = _6613[0:0];
    assign _6623 = _6614 ? _6622 : _6617;
    assign _6624 = _6623[0:0];
    assign _6633 = _6624 ? _6632 : _6627;
    assign _6634 = _6633[0:0];
    assign _6643 = _6634 ? _6642 : _6637;
    assign _6644 = _6643[0:0];
    assign _6653 = _6644 ? _6652 : _6647;
    assign _9806 = _6653 ^ _9805;
    assign f_sw_match = _9806 == _210;
    assign _9808 = f_sw_last ? f_sw_match : _9804;
    assign _9810 = _9792 ? _3489 : _9808;
    assign _9799 = f_store_we | _213;
    assign _9800 = _9799 | f_spec_we;
    assign _9802 = _9800 ? _3489 : f_image_valid;
    assign _9804 = _6539 ? _3489 : _9802;
    assign f_sw_last = f_sw_cnt == _3629;
    assign _9795 = f_sw_last ? _3489 : _9788;
    assign _213 = host_crc_expect_we;
    assign _9789 = _670 | _604;
    assign _9790 = _9789 | _213;
    assign _9791 = _9790 | f_spec_we;
    assign _9792 = f_sweeping & _9791;
    assign _9797 = _9792 ? _3489 : _9795;
    assign _6538 = ~ f_sweeping;
    assign _3588 = x_o0 == _3580;
    assign _3586 = ~ _679;
    assign _3589 = _3586 | _3588;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9785 <= _3580;
        else
            _9785 <= x_o0;
    end
    assign _9776 = _9711 ? _2636 : _3556;
    assign _9777 = f_entry_now ? _9776 : x_v0;
    assign _9771 = _6682 ? _2544 : x_v0;
    assign _9762 = f_policy == _2636;
    assign _9764 = _9762 ? _3580 : x_v0;
    assign _9761 = f_policy == _3556;
    assign _9766 = _9761 ? _2544 : _9764;
    assign _9760 = f_policy == _3580;
    assign _9768 = _9760 ? _3580 : _9766;
    assign _9769 = f_viol_now ? _9768 : x_v0;
    assign _9772 = _2077 ? _9771 : _9769;
    assign _9757 = _8389 ? _2544 : x_v0;
    assign _9758 = f_cmp_run ? _9757 : x_v0;
    assign _9755 = x_v0 == _2636;
    assign _9759 = _9755 ? _9758 : x_v0;
    assign _9754 = x_v0 == _3556;
    assign _9773 = _9754 ? _9772 : _9759;
    assign _9753 = x_v0 == _2544;
    assign _9778 = _9753 ? _9777 : _9773;
    assign _9749 = f_policy == _3556;
    assign _9747 = f_policy == _2544;
    assign _9750 = _9747 | _9749;
    assign _9751 = ~ _9750;
    assign _2071 = _2070 == x_v2;
    assign _2072 = ~ _2071;
    assign _2069 = f_chgmask3 == _2482;
    assign _2073 = _2069 | _2072;
    assign _2064 = ~ f_chgmask3;
    assign _2063 = f_changed & f_watch;
    assign _2065 = _2063 & _2064;
    assign _2067 = _2065 == _2482;
    assign _2074 = _2067 & _2073;
    assign _2062 = ~ f_late;
    assign _2075 = _2062 | _2074;
    assign _2057 = f_chgmask3 & f_multi_eff;
    assign _2059 = _2057 == _2482;
    assign _2050 = _1996 == _4888;
    assign _2045 = 16'b0000000000000000;
    assign _2046 = _1996 == _2045;
    assign _2047 = _2046 & _2028;
    assign _2044 = _1883 == _1985;
    assign _2048 = _2044 | _2047;
    assign _2051 = _1882 ? _2050 : _2048;
    assign _2043 = _1346 == _3494;
    assign _2052 = _2043 | _2051;
    assign _2040 = _1996 == _4888;
    assign _2036 = _1996 == _2045;
    assign _2037 = _2036 & _2028;
    assign _2034 = _1883 == _1985;
    assign _2038 = _2034 | _2037;
    assign _2041 = _1882 ? _2040 : _2038;
    assign _2032 = _1960 == _4888;
    assign _2027 = { _4461,
                     f_adjage3 };
    assign _2028 = _1880 < _2027;
    assign _2018 = _1960 == _2045;
    assign _2029 = _2018 & _2028;
    assign _2016 = _1883 == _1953;
    assign _2030 = _2016 | _2029;
    assign _2033 = _1882 ? _2032 : _2030;
    assign _2015 = f_slot ? _220 : _222;
    always @* begin
        case (_2015)
        0:
            _2053 = vdd;
        1:
            _2053 = _2033;
        2:
            _2053 = _2041;
        default:
            _2053 = _2052;
        endcase
    end
    assign _2013 = _1996 == _4888;
    assign _2011 = ~ _1307;
    assign _2014 = _2011 | _2013;
    assign _2054 = _2014 | _2053;
    assign _2004 = _1395[61:61];
    assign _2003 = _2001 == _3494;
    assign _2005 = _2003 & _2004;
    assign _2006 = _2005 & f_tx_last;
    assign _2007 = ~ _2006;
    assign _2001 = _1395[60:57];
    always @* begin
        case (_2001)
        0:
            _2008 = _2007;
        1:
            _2008 = _1152;
        2:
            _2008 = _1153;
        3:
            _2008 = _1154;
        4:
            _2008 = _1162;
        5:
            _2008 = _1169;
        6:
            _2008 = f_flag6;
        7:
            _2008 = f_match_a;
        8:
            _2008 = _1220;
        9:
            _2008 = _1228;
        10:
            _2008 = _1236;
        11:
            _2008 = _1244;
        12:
            _2008 = _1254;
        13:
            _2008 = f_flag13;
        14:
            _2008 = _1289;
        default:
            _2008 = f_flag15;
        endcase
    end
    assign _2009 = _2008 ^ _2004;
    assign _1993 = { _1989,
                     gnd };
    assign _1992 = { gnd,
                     _1989 };
    assign _1994 = _1956 ? _1993 : _1992;
    assign _1990 = 15'b111111111111111;
    assign _1989 = _1395[37:23];
    assign _1991 = _1989 == _1990;
    assign _1996 = _1991 ? _4888 : _1994;
    assign _1998 = _1996 == _4888;
    assign _1983 = 17'b00000000000000000;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1984 <= _1983;
        else
            _1984 <= _1981;
    end
    assign _1973 = { _1969,
                     gnd };
    assign _1972 = { gnd,
                     _1969 };
    assign _1974 = _1889 ? _1973 : _1972;
    assign _1968 = _796[65:51];
    assign _1967 = x_v3[65:51];
    assign _1965 = f_beat == _3512;
    assign _1966 = _788 & _1965;
    assign _1969 = _1966 ? _1968 : _1967;
    assign _1971 = _1969 == _1990;
    assign _1976 = _1971 ? _4888 : _1974;
    assign _1977 = { gnd,
                     _1976 };
    assign _1978 = _1977 + _1945;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1981 <= _1983;
        else
            _1981 <= _1978;
    end
    assign _1985 = _679 ? _1984 : _1981;
    assign _1986 = _1985 < _1883;
    assign _1987 = ~ _1986;
    assign _1959 = { _1957,
                     gnd };
    assign _1957 = _1395[22:8];
    assign _1958 = { gnd,
                     _1957 };
    assign _1956 = _1395[38:38];
    assign _1960 = _1956 ? _1959 : _1958;
    assign _1962 = _1960 == _2045;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1952 <= _1983;
        else
            _1952 <= _1949;
    end
    assign _1945 = { _4908,
                     _1944 };
    assign _1897 = { _1895,
                     gnd };
    assign _1894 = _796[50:36];
    assign _1893 = x_v3[50:36];
    assign _1891 = f_beat == _3512;
    assign _1892 = _788 & _1891;
    assign _1895 = _1892 ? _1894 : _1893;
    assign _1896 = { gnd,
                     _1895 };
    assign _1888 = _796[66:66];
    assign _1887 = x_v3[66:66];
    assign _1885 = f_beat == _3512;
    assign _1886 = _788 & _1885;
    assign _1889 = _1886 ? _1888 : _1887;
    assign _1898 = _1889 ? _1897 : _1896;
    assign _1899 = { gnd,
                     _1898 };
    assign _1946 = _1899 + _1945;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1949 <= _1983;
        else
            _1949 <= _1946;
    end
    assign _1953 = _679 ? _1952 : _1949;
    assign _1883 = { gnd,
                     _1880 };
    assign _1954 = _1883 < _1953;
    assign _1955 = ~ _1954;
    assign _1963 = _1955 | _1962;
    assign _1988 = _1963 & _1987;
    assign _1879 = _1395[56:55];
    always @* begin
        case (_1879)
        0:
            _1880 = f_clk0;
        1:
            _1880 = x_v9;
        2:
            _1880 = x_v8;
        default:
            _1880 = x_v8;
        endcase
    end
    assign _1882 = _1880 == _4888;
    assign _1999 = _1882 ? _1998 : _1988;
    assign _1873 = f_changed_all & f_chgmask3;
    assign _1875 = _1873 == _2482;
    assign _1876 = ~ _1875;
    assign _1872 = f_chgmask3 == _2482;
    assign _1877 = _1872 | _1876;
    assign _1866 = _1395[46:39];
    assign _1864 = _1395[54:47];
    assign _1865 = f_pins_s ^ _1864;
    assign _1867 = _1865 & _1866;
    assign _1869 = _1867 == _2482;
    assign _1870 = f_valid3 & _1869;
    assign _1878 = _1870 & _1877;
    assign _2000 = _1878 & _1999;
    assign _2010 = _2000 & _2009;
    assign _2055 = _2010 & _2054;
    assign _2056 = f_in_eval & _2055;
    assign _2060 = _2056 & _2059;
    assign _2061 = _2060 & _1419;
    assign f_fire3 = _2061 & _2075;
    assign _1430 = _1429 == x_v2;
    assign _1431 = ~ _1430;
    assign _1428 = f_chgmask0 == _2482;
    assign _1432 = _1428 | _1431;
    assign _1423 = ~ f_chgmask0;
    assign _1422 = f_changed & f_watch;
    assign _1424 = _1422 & _1423;
    assign _1426 = _1424 == _2482;
    assign _1433 = _1426 & _1432;
    assign _1421 = ~ f_late;
    assign _1434 = _1421 | _1433;
    assign _1364 = f_chgmask0 & f_multi_eff;
    assign _1366 = _1364 == _2482;
    assign _1355 = _1139 == _4888;
    assign _1351 = _1139 == _2045;
    assign _1352 = _1351 & _1325;
    assign _1349 = _782 == _1128;
    assign _1353 = _1349 | _1352;
    assign _1356 = _780 ? _1355 : _1353;
    assign _1348 = _1346 == _3494;
    assign _1357 = _1348 | _1356;
    assign _1337 = _1139 == _4888;
    assign _1333 = _1139 == _2045;
    assign _1334 = _1333 & _1325;
    assign _1331 = _782 == _1128;
    assign _1335 = _1331 | _1334;
    assign _1338 = _780 ? _1337 : _1335;
    assign _1329 = _1103 == _4888;
    assign _1324 = { _4461,
                     f_adjage0 };
    assign _1325 = _778 < _1324;
    assign _1315 = _1103 == _2045;
    assign _1326 = _1315 & _1325;
    assign _1313 = _782 == _1096;
    assign _1327 = _1313 | _1326;
    assign _1330 = _780 ? _1329 : _1327;
    assign _1312 = f_slot ? _220 : _222;
    always @* begin
        case (_1312)
        0:
            _1358 = vdd;
        1:
            _1358 = _1330;
        2:
            _1358 = _1338;
        default:
            _1358 = _1357;
        endcase
    end
    assign _1310 = _1139 == _4888;
    assign _1308 = ~ _1307;
    assign _1311 = _1308 | _1310;
    assign _1359 = _1311 | _1358;
    assign _1147 = _695[61:61];
    assign _1146 = _1144 == _3494;
    assign _1148 = _1146 & _1147;
    assign _1149 = _1148 & f_tx_last;
    assign _1150 = ~ _1149;
    assign _1144 = _695[60:57];
    always @* begin
        case (_1144)
        0:
            _1303 = _1150;
        1:
            _1303 = _1152;
        2:
            _1303 = _1153;
        3:
            _1303 = _1154;
        4:
            _1303 = _1162;
        5:
            _1303 = _1169;
        6:
            _1303 = f_flag6;
        7:
            _1303 = f_match_a;
        8:
            _1303 = _1220;
        9:
            _1303 = _1228;
        10:
            _1303 = _1236;
        11:
            _1303 = _1244;
        12:
            _1303 = _1254;
        13:
            _1303 = f_flag13;
        14:
            _1303 = _1289;
        default:
            _1303 = f_flag15;
        endcase
    end
    assign _1304 = _1303 ^ _1147;
    assign _1136 = { _1132,
                     gnd };
    assign _1135 = { gnd,
                     _1132 };
    assign _1137 = _1099 ? _1136 : _1135;
    assign _1132 = _695[37:23];
    assign _1134 = _1132 == _1990;
    assign _1139 = _1134 ? _4888 : _1137;
    assign _1141 = _1139 == _4888;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1127 <= _1983;
        else
            _1127 <= _1124;
    end
    assign _1116 = { _1112,
                     gnd };
    assign _1115 = { gnd,
                     _1112 };
    assign _1117 = _798 ? _1116 : _1115;
    assign _1111 = _796[93:79];
    assign _1110 = x_v6[93:79];
    assign _1108 = f_beat == _3521;
    assign _1109 = _788 & _1108;
    assign _1112 = _1109 ? _1111 : _1110;
    assign _1114 = _1112 == _1990;
    assign _1119 = _1114 ? _4888 : _1117;
    assign _1120 = { gnd,
                     _1119 };
    assign _1121 = _1120 + _1088;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1124 <= _1983;
        else
            _1124 <= _1121;
    end
    assign _1128 = _679 ? _1127 : _1124;
    assign _1129 = _1128 < _782;
    assign _1130 = ~ _1129;
    assign _1102 = { _1100,
                     gnd };
    assign _1100 = _695[22:8];
    assign _1101 = { gnd,
                     _1100 };
    assign _1099 = _695[38:38];
    assign _1103 = _1099 ? _1102 : _1101;
    assign _1105 = _1103 == _2045;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1095 <= _1983;
        else
            _1095 <= _1092;
    end
    assign _1088 = { _4908,
                     _1087 };
    assign _806 = { _804,
                    gnd };
    assign _803 = _796[78:64];
    assign _802 = x_v6[78:64];
    assign _800 = f_beat == _3521;
    assign _801 = _788 & _800;
    assign _804 = _801 ? _803 : _802;
    assign _805 = { gnd,
                    _804 };
    assign _797 = _796[94:94];
    assign _792 = x_v6[94:94];
    assign _790 = f_beat == _3521;
    assign _791 = _788 & _790;
    assign _798 = _791 ? _797 : _792;
    assign _807 = _798 ? _806 : _805;
    assign _808 = { gnd,
                    _807 };
    assign _1089 = _808 + _1088;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1092 <= _1983;
        else
            _1092 <= _1089;
    end
    assign _1096 = _679 ? _1095 : _1092;
    assign _782 = { gnd,
                    _778 };
    assign _1097 = _782 < _1096;
    assign _1098 = ~ _1097;
    assign _1106 = _1098 | _1105;
    assign _1131 = _1106 & _1130;
    assign _777 = _695[56:55];
    always @* begin
        case (_777)
        0:
            _778 = f_clk0;
        1:
            _778 = x_v9;
        2:
            _778 = x_v8;
        default:
            _778 = x_v8;
        endcase
    end
    assign _780 = _778 == _4888;
    assign _1142 = _780 ? _1141 : _1131;
    assign _771 = f_changed_all & f_chgmask0;
    assign _773 = _771 == _2482;
    assign _774 = ~ _773;
    assign _735 = f_chgmask0 == _2482;
    assign _775 = _735 | _774;
    assign _728 = _695[46:39];
    assign _726 = _695[54:47];
    assign _727 = f_pins_s ^ _726;
    assign _729 = _727 & _728;
    assign _731 = _729 == _2482;
    assign _697 = 6'b000000;
    assign _9740 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9741 <= _9740;
        else
            _9741 <= x_o3;
    end
    assign _9737 = _9731 ? _796 : x_v3;
    assign _9734 = _9731 ? _796 : x_v3;
    assign _9735 = f_late ? _9734 : x_v3;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9723 <= _3523;
        else
            _9723 <= x_o1;
    end
    assign _9711 = f_policy == _2636;
    assign _9713 = _9711 ? _3523 : _9709;
    assign _9709 = f_beat + _3521;
    assign _9714 = f_entry_now ? _9713 : _9709;
    assign _9705 = _6682 ? _3523 : _9699;
    assign _9700 = f_policy == _3556;
    assign _9702 = _9700 ? _3523 : _9699;
    assign _9698 = f_beat + _3521;
    assign _9699 = f_late ? _9698 : f_beat;
    assign _4431 = f_changed_all & f_watch;
    assign _4433 = _4431 == _2482;
    assign _4434 = ~ _4433;
    assign _4429 = ~ _2077;
    assign _4427 = ~ f_late;
    assign _4428 = f_in_eval & _4427;
    assign _4430 = _4428 & _4429;
    assign f_unexp_now = _4430 & _4434;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6670 <= _3489;
        else
            _6670 <= x_o17;
    end
    assign _6659 = ~ f_amb_now;
    assign _6660 = _4426 & _6659;
    assign _6662 = _6660 ? _3532 : _6658;
    assign _6663 = _2077 ? _6658 : _6662;
    assign _6658 = f_act_en ? _3489 : x_v17;
    assign _6656 = x_v0 == _3556;
    assign _6664 = _6656 ? _6663 : _6658;
    assign _214 = _6664;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o17 <= _3489;
        else
            x_o17 <= _214;
    end
    assign _6671 = _679 ? _6670 : x_o17;
    assign x_v17 = _6671;
    assign _4425 = ~ x_v17;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9686 <= _2045;
        else
            _9686 <= ck0_reg;
    end
    assign _9677 = { _4461,
                     _7547 };
    assign _9673 = f_pre_fix & f_tick;
    assign _9672 = 15'b000000000000000;
    assign _9674 = { _9672,
                     _9673 };
    assign _9669 = 16'b0000000000000001;
    assign _9670 = f_clk0 + _9669;
    assign _9666 = f_clk0 == _4888;
    assign _9667 = ~ _9666;
    assign _9668 = f_tick & _9667;
    assign _9671 = _9668 ? _9670 : f_clk0;
    assign _9663 = f_ent_rst[0:0];
    assign _9664 = f_pre_fix & _9663;
    assign _9675 = _9664 ? _9674 : _9671;
    assign _7527 = f_rec[18:16];
    assign _7525 = _1395[84:82];
    assign _7524 = _1383[84:82];
    assign _7523 = _1374[84:82];
    assign _7522 = _695[84:82];
    assign _1857 = _1856 == x_v2;
    assign _1858 = ~ _1857;
    assign _1855 = f_chgmask2 == _2482;
    assign _1859 = _1855 | _1858;
    assign _1850 = ~ f_chgmask2;
    assign _1849 = f_changed & f_watch;
    assign _1851 = _1849 & _1850;
    assign _1853 = _1851 == _2482;
    assign _1860 = _1853 & _1859;
    assign _1848 = ~ f_late;
    assign _1861 = _1848 | _1860;
    assign _1843 = f_chgmask2 & f_multi_eff;
    assign _1845 = _1843 == _2482;
    assign _1836 = _1782 == _4888;
    assign _1832 = _1782 == _2045;
    assign _1833 = _1832 & _1814;
    assign _1830 = _1669 == _1771;
    assign _1834 = _1830 | _1833;
    assign _1837 = _1668 ? _1836 : _1834;
    assign _1829 = _1346 == _3494;
    assign _1838 = _1829 | _1837;
    assign _1826 = _1782 == _4888;
    assign _1822 = _1782 == _2045;
    assign _1823 = _1822 & _1814;
    assign _1820 = _1669 == _1771;
    assign _1824 = _1820 | _1823;
    assign _1827 = _1668 ? _1826 : _1824;
    assign _1818 = _1746 == _4888;
    assign _1813 = { _4461,
                     f_adjage2 };
    assign _1814 = _1666 < _1813;
    assign _1804 = _1746 == _2045;
    assign _1815 = _1804 & _1814;
    assign _1802 = _1669 == _1739;
    assign _1816 = _1802 | _1815;
    assign _1819 = _1668 ? _1818 : _1816;
    assign _1801 = f_slot ? _220 : _222;
    always @* begin
        case (_1801)
        0:
            _1839 = vdd;
        1:
            _1839 = _1819;
        2:
            _1839 = _1827;
        default:
            _1839 = _1838;
        endcase
    end
    assign _1799 = _1782 == _4888;
    assign _1797 = ~ _1307;
    assign _1800 = _1797 | _1799;
    assign _1840 = _1800 | _1839;
    assign _1790 = _1383[61:61];
    assign _1789 = _1787 == _3494;
    assign _1791 = _1789 & _1790;
    assign _1792 = _1791 & f_tx_last;
    assign _1793 = ~ _1792;
    assign _1787 = _1383[60:57];
    always @* begin
        case (_1787)
        0:
            _1794 = _1793;
        1:
            _1794 = _1152;
        2:
            _1794 = _1153;
        3:
            _1794 = _1154;
        4:
            _1794 = _1162;
        5:
            _1794 = _1169;
        6:
            _1794 = f_flag6;
        7:
            _1794 = f_match_a;
        8:
            _1794 = _1220;
        9:
            _1794 = _1228;
        10:
            _1794 = _1236;
        11:
            _1794 = _1244;
        12:
            _1794 = _1254;
        13:
            _1794 = f_flag13;
        14:
            _1794 = _1289;
        default:
            _1794 = f_flag15;
        endcase
    end
    assign _1795 = _1794 ^ _1790;
    assign _1779 = { _1775,
                     gnd };
    assign _1778 = { gnd,
                     _1775 };
    assign _1780 = _1742 ? _1779 : _1778;
    assign _1775 = _1383[37:23];
    assign _1777 = _1775 == _1990;
    assign _1782 = _1777 ? _4888 : _1780;
    assign _1784 = _1782 == _4888;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1770 <= _1983;
        else
            _1770 <= _1767;
    end
    assign _1759 = { _1755,
                     gnd };
    assign _1758 = { gnd,
                     _1755 };
    assign _1760 = _1675 ? _1759 : _1758;
    assign _1754 = _796[93:79];
    assign _1753 = x_v4[93:79];
    assign _1751 = f_beat == _3516;
    assign _1752 = _788 & _1751;
    assign _1755 = _1752 ? _1754 : _1753;
    assign _1757 = _1755 == _1990;
    assign _1762 = _1757 ? _4888 : _1760;
    assign _1763 = { gnd,
                     _1762 };
    assign _1764 = _1763 + _1731;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1767 <= _1983;
        else
            _1767 <= _1764;
    end
    assign _1771 = _679 ? _1770 : _1767;
    assign _1772 = _1771 < _1669;
    assign _1773 = ~ _1772;
    assign _1745 = { _1743,
                     gnd };
    assign _1743 = _1383[22:8];
    assign _1744 = { gnd,
                     _1743 };
    assign _1742 = _1383[38:38];
    assign _1746 = _1742 ? _1745 : _1744;
    assign _1748 = _1746 == _2045;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1738 <= _1983;
        else
            _1738 <= _1735;
    end
    assign _1731 = { _4908,
                     _1730 };
    assign _1683 = { _1681,
                     gnd };
    assign _1680 = _796[78:64];
    assign _1679 = x_v4[78:64];
    assign _1677 = f_beat == _3516;
    assign _1678 = _788 & _1677;
    assign _1681 = _1678 ? _1680 : _1679;
    assign _1682 = { gnd,
                     _1681 };
    assign _1674 = _796[94:94];
    assign _1673 = x_v4[94:94];
    assign _1671 = f_beat == _3516;
    assign _1672 = _788 & _1671;
    assign _1675 = _1672 ? _1674 : _1673;
    assign _1684 = _1675 ? _1683 : _1682;
    assign _1685 = { gnd,
                     _1684 };
    assign _1732 = _1685 + _1731;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1735 <= _1983;
        else
            _1735 <= _1732;
    end
    assign _1739 = _679 ? _1738 : _1735;
    assign _1669 = { gnd,
                     _1666 };
    assign _1740 = _1669 < _1739;
    assign _1741 = ~ _1740;
    assign _1749 = _1741 | _1748;
    assign _1774 = _1749 & _1773;
    assign _1665 = _1383[56:55];
    always @* begin
        case (_1665)
        0:
            _1666 = f_clk0;
        1:
            _1666 = x_v9;
        2:
            _1666 = x_v8;
        default:
            _1666 = x_v8;
        endcase
    end
    assign _1668 = _1666 == _4888;
    assign _1785 = _1668 ? _1784 : _1774;
    assign _1659 = f_changed_all & f_chgmask2;
    assign _1661 = _1659 == _2482;
    assign _1662 = ~ _1661;
    assign _1658 = f_chgmask2 == _2482;
    assign _1663 = _1658 | _1662;
    assign _1652 = _1383[46:39];
    assign _1650 = _1383[54:47];
    assign _1651 = f_pins_s ^ _1650;
    assign _1653 = _1651 & _1652;
    assign _1655 = _1653 == _2482;
    assign _1656 = f_valid2 & _1655;
    assign _1664 = _1656 & _1663;
    assign _1786 = _1664 & _1785;
    assign _1796 = _1786 & _1795;
    assign _1841 = _1796 & _1840;
    assign _1842 = f_in_eval & _1841;
    assign _1846 = _1842 & _1845;
    assign _1847 = _1846 & _1419;
    assign f_fire2 = _1847 & _1861;
    assign _2085 = f_fire2 ? _3556 : _2636;
    assign _1643 = _1642 == x_v2;
    assign _1644 = ~ _1643;
    assign _1641 = f_chgmask1 == _2482;
    assign _1645 = _1641 | _1644;
    assign _1636 = ~ f_chgmask1;
    assign _1635 = f_changed & f_watch;
    assign _1637 = _1635 & _1636;
    assign _1639 = _1637 == _2482;
    assign _1646 = _1639 & _1645;
    assign _1634 = ~ f_late;
    assign _1647 = _1634 | _1646;
    assign _1418 = _1407 == _2482;
    assign _1415 = f_policy == _2544;
    assign _1401 = ~ f_late;
    assign _1398 = _1396 == _697;
    assign _1399 = ~ _1398;
    assign _1400 = _1399 & _783;
    assign f_valid3 = _1400 & _1401;
    assign _1405 = f_valid3 ? f_chgmask3 : _2482;
    assign _1389 = ~ f_late;
    assign _1386 = _1384 == _697;
    assign _1387 = ~ _1386;
    assign _1388 = _1387 & _783;
    assign f_valid2 = _1388 & _1389;
    assign _1393 = f_valid2 ? f_chgmask2 : _2482;
    assign _1381 = f_valid1 ? f_chgmask1 : _2482;
    assign _1372 = f_valid0 ? f_chgmask0 : _2482;
    assign _1373 = f_watch | _1372;
    assign _1382 = _1373 | _1381;
    assign _1394 = _1382 | _1393;
    assign f_relevant = _1394 | _1405;
    assign _1407 = f_multi_eff & f_relevant;
    assign _1409 = _1407 == _2482;
    assign _1410 = ~ _1409;
    assign _1368 = ~ f_late;
    assign _1369 = f_in_eval & _1368;
    assign f_amb_now = _1369 & _1410;
    assign _1412 = ~ f_amb_now;
    assign _1416 = _1412 | _1415;
    assign _1419 = f_late ? _1418 : _1416;
    assign _1362 = f_changed & f_chg_now;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6695 <= _2482;
        else
            _6695 <= x_o38;
    end
    assign _6684 = _6682 ? _2482 : _6679;
    assign _6679 = f_late ? _6676 : _2482;
    assign _6685 = _2077 ? _6684 : _6679;
    assign _6675 = f_changed & f_chg_now;
    assign _6676 = x_v38 | _6675;
    assign _6674 = x_v0 == _2636;
    assign _6677 = _6674 ? _6676 : x_v38;
    assign _6673 = x_v0 == _3556;
    assign _6686 = _6673 ? _6685 : _6677;
    assign _6672 = x_v0 == _2544;
    assign _6687 = _6672 ? _6676 : _6686;
    assign _6689 = f_start_ok ? _2482 : _6687;
    assign _216 = _6689;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o38 <= _2482;
        else
            x_o38 <= _216;
    end
    assign _6696 = _679 ? _6695 : x_o38;
    assign x_v38 = _6696;
    assign f_multi_eff = x_v38 | _1362;
    assign _1629 = f_chgmask1 & f_multi_eff;
    assign _1631 = _1629 == _2482;
    assign _1622 = _1568 == _4888;
    assign _1618 = _1568 == _2045;
    assign _1619 = _1618 & _1600;
    assign _1616 = _1455 == _1557;
    assign _1620 = _1616 | _1619;
    assign _1623 = _1454 ? _1622 : _1620;
    assign _1344 = _1341[7:4];
    assign _1343 = _1341[15:12];
    assign _1345 = _1343 ^ _1344;
    assign _1339 = 16'b1010110011100001;
    assign _6701 = _1341[10:10];
    assign _6700 = _1341[12:12];
    assign _6702 = _6700 ^ _6701;
    assign _6699 = _1341[13:13];
    assign _6703 = _6699 ^ _6702;
    assign _6698 = _1341[15:15];
    assign _6704 = _6698 ^ _6703;
    assign _6697 = _1341[14:0];
    assign _6705 = { _6697,
                     _6704 };
    assign _218 = _6705;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1341 <= _1339;
        else
            _1341 <= _218;
    end
    assign _1342 = _1341[3:0];
    assign _1346 = f_slot ? _1345 : _1342;
    assign _1615 = _1346 == _3494;
    assign _1624 = _1615 | _1623;
    assign _1612 = _1568 == _4888;
    assign _1608 = _1568 == _2045;
    assign _1609 = _1608 & _1600;
    assign _1606 = _1455 == _1557;
    assign _1610 = _1606 | _1609;
    assign _1613 = _1454 ? _1612 : _1610;
    assign _1604 = _1532 == _4888;
    assign _1599 = { _4461,
                     f_adjage1 };
    assign _1600 = _1452 < _1599;
    assign _1590 = _1532 == _2045;
    assign _1601 = _1590 & _1600;
    assign _1588 = _1455 == _1525;
    assign _1602 = _1588 | _1601;
    assign _1605 = _1454 ? _1604 : _1602;
    assign _220 = host_stress_mode_b;
    assign _222 = host_stress_mode;
    assign _1587 = f_slot ? _220 : _222;
    always @* begin
        case (_1587)
        0:
            _1625 = vdd;
        1:
            _1625 = _1605;
        2:
            _1625 = _1613;
        default:
            _1625 = _1624;
        endcase
    end
    assign _1585 = _1568 == _4888;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6708 <= _3580;
        else
            if (f_slot)
                _6708 <= _228;
    end
    assign _223 = _6708;
    assign _6713 = ~ f_slot;
    assign _225 = host_role_b;
    assign _227 = host_role;
    assign _6709 = f_slot ? _225 : _227;
    assign _6710 = f_start_ok ? _6709 : _230;
    assign _228 = _6710;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6714 <= _3580;
        else
            if (_6713)
                _6714 <= _228;
    end
    assign _229 = _6714;
    assign _6715 = f_slot ? _223 : _229;
    assign _230 = _6715;
    assign _1307 = _230 == _3556;
    assign _1583 = ~ _1307;
    assign _1586 = _1583 | _1585;
    assign _1626 = _1586 | _1625;
    assign _232 = host_match_b;
    assign _1298 = f_rx_sr ^ _232;
    assign _1299 = _1298 & _251;
    assign _1301 = _1299 == _2482;
    assign _1293 = _626[3:3];
    assign _1294 = _1293 ^ f_slot;
    assign _1295 = _679 & _1294;
    assign _1296 = ~ _1295;
    assign _6719 = _3996 ? _3532 : _6717;
    assign _6717 = _3962 ? _3532 : _1292;
    assign _6720 = _3400 ? _6719 : _6717;
    assign _6722 = _3427 ? _3489 : _6720;
    assign _6724 = _3947 ? _3489 : _6722;
    assign _233 = _6724;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1292 <= _3489;
        else
            _1292 <= _233;
    end
    assign _1297 = _1292 & _1296;
    assign f_flag15 = _255 ? _1301 : _1297;
    assign _7143 = _6749[7:0];
    assign _7144 = _7143 == _6935;
    assign _7102 = _6749[7:0];
    assign _7103 = _7102 + _6935;
    assign _7104 = { _2482,
                     _7103 };
    assign _7098 = 16'b1010000000000001;
    assign _7096 = _7090[15:1];
    assign _7097 = { _3489,
                     _7096 };
    assign _7099 = _7097 ^ _7098;
    assign _7093 = _7090[15:1];
    assign _7094 = { _3489,
                     _7093 };
    assign _7086 = _7080[15:1];
    assign _7087 = { _3489,
                     _7086 };
    assign _7089 = _7087 ^ _7098;
    assign _7083 = _7080[15:1];
    assign _7084 = { _3489,
                     _7083 };
    assign _7076 = _7070[15:1];
    assign _7077 = { _3489,
                     _7076 };
    assign _7079 = _7077 ^ _7098;
    assign _7073 = _7070[15:1];
    assign _7074 = { _3489,
                     _7073 };
    assign _7066 = _7060[15:1];
    assign _7067 = { _3489,
                     _7066 };
    assign _7069 = _7067 ^ _7098;
    assign _7063 = _7060[15:1];
    assign _7064 = { _3489,
                     _7063 };
    assign _7056 = _7050[15:1];
    assign _7057 = { _3489,
                     _7056 };
    assign _7059 = _7057 ^ _7098;
    assign _7053 = _7050[15:1];
    assign _7054 = { _3489,
                     _7053 };
    assign _7046 = _7040[15:1];
    assign _7047 = { _3489,
                     _7046 };
    assign _7049 = _7047 ^ _7098;
    assign _7043 = _7040[15:1];
    assign _7044 = { _3489,
                     _7043 };
    assign _7036 = _7030[15:1];
    assign _7037 = { _3489,
                     _7036 };
    assign _7039 = _7037 ^ _7098;
    assign _7033 = _7030[15:1];
    assign _7034 = { _3489,
                     _7033 };
    assign _7026 = _7020[15:1];
    assign _7027 = { _3489,
                     _7026 };
    assign _7029 = _7027 ^ _7098;
    assign _7023 = _7020[15:1];
    assign _7024 = { _3489,
                     _7023 };
    assign _7019 = { _2482,
                     _6935 };
    assign _7020 = _6749 ^ _7019;
    assign _7021 = _7020[0:0];
    assign _7030 = _7021 ? _7029 : _7024;
    assign _7031 = _7030[0:0];
    assign _7040 = _7031 ? _7039 : _7034;
    assign _7041 = _7040[0:0];
    assign _7050 = _7041 ? _7049 : _7044;
    assign _7051 = _7050[0:0];
    assign _7060 = _7051 ? _7059 : _7054;
    assign _7061 = _7060[0:0];
    assign _7070 = _7061 ? _7069 : _7064;
    assign _7071 = _7070[0:0];
    assign _7080 = _7071 ? _7079 : _7074;
    assign _7081 = _7080[0:0];
    assign _7090 = _7081 ? _7089 : _7084;
    assign _7091 = _7090[0:0];
    assign _7100 = _7091 ? _7099 : _7094;
    assign _7014 = 8'b00000111;
    assign _7011 = _7006[6:0];
    assign _7013 = { _7011,
                     _3489 };
    assign _7015 = _7013 ^ _7014;
    assign _7008 = _7006[6:0];
    assign _7010 = { _7008,
                     _3489 };
    assign _7001 = _6996[6:0];
    assign _7003 = { _7001,
                     _3489 };
    assign _7005 = _7003 ^ _7014;
    assign _6998 = _6996[6:0];
    assign _7000 = { _6998,
                     _3489 };
    assign _6991 = _6986[6:0];
    assign _6993 = { _6991,
                     _3489 };
    assign _6995 = _6993 ^ _7014;
    assign _6988 = _6986[6:0];
    assign _6990 = { _6988,
                     _3489 };
    assign _6981 = _6976[6:0];
    assign _6983 = { _6981,
                     _3489 };
    assign _6985 = _6983 ^ _7014;
    assign _6978 = _6976[6:0];
    assign _6980 = { _6978,
                     _3489 };
    assign _6971 = _6966[6:0];
    assign _6973 = { _6971,
                     _3489 };
    assign _6975 = _6973 ^ _7014;
    assign _6968 = _6966[6:0];
    assign _6970 = { _6968,
                     _3489 };
    assign _6961 = _6956[6:0];
    assign _6963 = { _6961,
                     _3489 };
    assign _6965 = _6963 ^ _7014;
    assign _6958 = _6956[6:0];
    assign _6960 = { _6958,
                     _3489 };
    assign _6951 = _6946[6:0];
    assign _6953 = { _6951,
                     _3489 };
    assign _6955 = _6953 ^ _7014;
    assign _6948 = _6946[6:0];
    assign _6950 = { _6948,
                     _3489 };
    assign _6941 = _6936[6:0];
    assign _6943 = { _6941,
                     _3489 };
    assign _6945 = _6943 ^ _7014;
    assign _6938 = _6936[6:0];
    assign _6940 = { _6938,
                     _3489 };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6934 <= _2482;
        else
            _6934 <= _6931;
    end
    assign _6752 = _239[2:2];
    assign _6935 = _6752 ? _6934 : f_eng_d;
    assign _6751 = _6749[7:0];
    assign _6936 = _6751 ^ _6935;
    assign _6937 = _6936[7:7];
    assign _6946 = _6937 ? _6945 : _6940;
    assign _6947 = _6946[7:7];
    assign _6956 = _6947 ? _6955 : _6950;
    assign _6957 = _6956[7:7];
    assign _6966 = _6957 ? _6965 : _6960;
    assign _6967 = _6966[7:7];
    assign _6976 = _6967 ? _6975 : _6970;
    assign _6977 = _6976[7:7];
    assign _6986 = _6977 ? _6985 : _6980;
    assign _6987 = _6986[7:7];
    assign _6996 = _6987 ? _6995 : _6990;
    assign _6997 = _6996[7:7];
    assign _7006 = _6997 ? _7005 : _7000;
    assign _7007 = _7006[7:7];
    assign _7016 = _7007 ? _7015 : _7010;
    assign _7017 = { _2482,
                     _7016 };
    assign _6745 = _6726 == _3556;
    assign _6748 = _6745 ? _4888 : _2045;
    assign _7108 = _6726 == _3580;
    assign _7110 = _7108 ? _2045 : _6748;
    assign _7106 = _6740 ? _7105 : _3818;
    assign _7111 = _6729 ? _7110 : _7106;
    assign _234 = _7111;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3818 <= _2045;
        else
            _3818 <= _234;
    end
    assign _7134 = _6740 ? _3489 : _6743;
    assign _7130 = f_w_rx_pin[2:2];
    assign _7128 = f_w_rx_op == _3580;
    assign _7126 = _1287 & _2077;
    assign _7129 = _7126 & _7128;
    assign _7131 = _7129 & _7130;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7123 <= _3489;
        else
            _7123 <= _1287;
    end
    assign _7120 = _404 & _403;
    assign _7124 = _7120 & _7123;
    assign _7116 = _7115 & _1287;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7119 <= _3489;
        else
            _7119 <= _7116;
    end
    assign _7125 = _7119 | _7124;
    assign _7132 = _7125 | _7131;
    assign _7136 = _7132 ? _3532 : _7134;
    assign _7138 = _6729 ? _3489 : _7136;
    assign _235 = _7138;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6743 <= _3489;
        else
            _6743 <= _235;
    end
    assign _6749 = _6743 ? _6748 : _3818;
    always @* begin
        case (_6726)
        0:
            _7105 = _6749;
        1:
            _7105 = _7017;
        2:
            _7105 = _7100;
        default:
            _7105 = _7104;
        endcase
    end
    assign _7142 = _7105 == _2045;
    assign _7140 = _6726 == _2636;
    assign _7145 = _7140 ? _7144 : _7142;
    assign _6735 = f_act_en & _2497;
    assign _6736 = _6735 & _1287;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6739 <= _3489;
        else
            _6739 <= _6736;
    end
    assign _6731 = _2541 & _1287;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6734 <= _3489;
        else
            _6734 <= _6731;
    end
    assign _6730 = _239[2:2];
    assign _6740 = _6730 ? _6739 : _6734;
    assign _7146 = _6740 ? _7145 : _1283;
    assign _6726 = _239[1:0];
    assign _6728 = _6726 == _3580;
    assign _1284 = _626[5:5];
    assign _1285 = _1284 ^ f_slot;
    assign _1286 = _679 & _1285;
    assign _1287 = ~ _1286;
    assign _6725 = f_start_ok & _1287;
    assign _6729 = _6725 | _6728;
    assign _7148 = _6729 ? _3489 : _7146;
    assign _236 = _7148;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1283 <= _3489;
        else
            _1283 <= _236;
    end
    assign _1288 = _1283 & _1287;
    assign _1276 = _626[3:3];
    assign _1277 = _1276 ^ f_slot;
    assign _1278 = _679 & _1277;
    assign _1279 = ~ _1278;
    assign _7162 = _7160 ? _3532 : _1275;
    assign _7163 = _3401 ? _7162 : _1275;
    assign _7164 = _3996 ? _1275 : _7163;
    assign _7165 = _3400 ? _7164 : _1275;
    assign _7167 = _3427 ? _3489 : _7165;
    assign _7169 = _3947 ? _3489 : _7167;
    assign _237 = _7169;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1275 <= _3489;
        else
            _1275 <= _237;
    end
    assign _1280 = _1275 & _1279;
    assign _239 = host_crc_cfg;
    assign _1269 = _239[1:0];
    assign _1271 = _1269 == _3580;
    assign _1272 = ~ _1271;
    assign _1289 = _1272 ? _1288 : _1280;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7178 <= _2482;
        else
            _7178 <= x_o13;
    end
    assign _7170 = _2541 ? _6807 : f_prev_rx;
    assign _7172 = f_start_ok ? _2482 : _7170;
    assign _240 = _7172;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o13 <= _2482;
        else
            x_o13 <= _240;
    end
    assign _7179 = _679 ? _7178 : x_o13;
    assign f_prev_rx = _7179;
    assign _1263 = ~ f_prev_rx;
    assign _1264 = f_rx_sr ^ _1263;
    assign _1265 = _1264 & _251;
    assign _1267 = _1265 == _2482;
    assign _1258 = _626[3:3];
    assign _1259 = _1258 ^ f_slot;
    assign _1260 = _679 & _1259;
    assign _1261 = ~ _1260;
    assign _7224 = 32'b11000111000001001101110101111011;
    assign _7225 = g_crc == _7224;
    assign _7219 = g_crc[31:16];
    assign _7220 = _7219 ^ _493;
    assign _7221 = _7220 & _491;
    assign _7223 = _7221 == _2045;
    assign _7226 = _489 ? _7225 : _7223;
    assign _7194 = _3987 == _7193;
    assign _7195 = ~ _7194;
    assign _7197 = _7188 ? _7196 : g_crc_bad;
    assign _7198 = _3401 ? _7197 : g_crc_bad;
    assign _7199 = _3996 ? g_crc_bad : _7198;
    assign _7200 = _3400 ? _7199 : g_crc_bad;
    assign _7202 = _3427 ? _3489 : _7200;
    assign _242 = _7202;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_crc_bad <= _3489;
        else
            g_crc_bad <= _242;
    end
    assign _7196 = g_crc_bad | _7195;
    assign _7213 = ~ _7196;
    assign _7211 = 6'b000001;
    assign _7212 = g_left == _7211;
    assign _7214 = _7212 ? _7213 : _1257;
    assign _7215 = _7188 ? _7214 : _1257;
    assign _7216 = _3401 ? _7215 : _1257;
    assign _7217 = _3996 ? _1257 : _7216;
    assign _7218 = _3400 ? _7217 : _1257;
    assign _7206 = ~ _3947;
    assign _7204 = ~ _3427;
    assign _7203 = g_rx_push & _507;
    assign _7205 = _7203 & _7204;
    assign _7207 = _7205 & _7206;
    assign _243 = _7207;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_resid_chk <= _3489;
        else
            g_resid_chk <= _243;
    end
    assign _7227 = g_resid_chk ? _7226 : _7218;
    assign _7229 = _3427 ? _3489 : _7227;
    assign _7231 = _3947 ? _3489 : _7229;
    assign _244 = _7231;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1257 <= _3489;
        else
            _1257 <= _244;
    end
    assign _1262 = _1257 & _1261;
    assign f_flag13 = _255 ? _1267 : _1262;
    assign _1250 = _626[3:3];
    assign _1251 = _1250 ^ f_slot;
    assign _1252 = _679 & _1251;
    assign _1253 = ~ _1252;
    assign _1254 = _1249 & _1253;
    assign _1240 = _626[2:2];
    assign _1241 = _1240 ^ f_slot;
    assign _1242 = _679 & _1241;
    assign _1243 = ~ _1242;
    assign _7235 = _3924 ? _3532 : _7233;
    assign _7233 = _3890 ? _3532 : _1239;
    assign _7236 = _3034 ? _7235 : _7233;
    assign _7238 = _3061 ? _3489 : _7236;
    assign _7240 = _3875 ? _3489 : _7238;
    assign _245 = _7240;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1239 <= _3489;
        else
            _1239 <= _245;
    end
    assign _1244 = _1239 & _1243;
    assign _1232 = _626[2:2];
    assign _1233 = _1232 ^ f_slot;
    assign _1234 = _679 & _1233;
    assign _1235 = ~ _1234;
    assign _7254 = _7252 ? _3532 : _1231;
    assign _7255 = _3035 ? _7254 : _1231;
    assign _7256 = _3924 ? _1231 : _7255;
    assign _7257 = _3034 ? _7256 : _1231;
    assign _7259 = _3061 ? _3489 : _7257;
    assign _7261 = _3875 ? _3489 : _7259;
    assign _246 = _7261;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1231 <= _3489;
        else
            _1231 <= _246;
    end
    assign _1236 = _1231 & _1235;
    assign _1224 = _626[2:2];
    assign _1225 = _1224 ^ f_slot;
    assign _1226 = _679 & _1225;
    assign _1227 = ~ _1226;
    assign _7307 = g_crc_0 == _7224;
    assign _7301 = g_crc_0[31:16];
    assign _7302 = _7301 ^ _558;
    assign _7303 = _7302 & _556;
    assign _7305 = _7303 == _2045;
    assign _7308 = _554 ? _7307 : _7305;
    assign _7276 = _3915 == _7275;
    assign _7277 = ~ _7276;
    assign _7279 = _7270 ? _7278 : g_crc_bad_0;
    assign _7280 = _3035 ? _7279 : g_crc_bad_0;
    assign _7281 = _3924 ? g_crc_bad_0 : _7280;
    assign _7282 = _3034 ? _7281 : g_crc_bad_0;
    assign _7284 = _3061 ? _3489 : _7282;
    assign _247 = _7284;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_crc_bad_0 <= _3489;
        else
            g_crc_bad_0 <= _247;
    end
    assign _7278 = g_crc_bad_0 | _7277;
    assign _7295 = ~ _7278;
    assign _7294 = g_left_0 == _7211;
    assign _7296 = _7294 ? _7295 : _1223;
    assign _7297 = _7270 ? _7296 : _1223;
    assign _7298 = _3035 ? _7297 : _1223;
    assign _7299 = _3924 ? _1223 : _7298;
    assign _7300 = _3034 ? _7299 : _1223;
    assign _7288 = ~ _3875;
    assign _7286 = ~ _3061;
    assign _7285 = g_rx_push_0 & _574;
    assign _7287 = _7285 & _7286;
    assign _7289 = _7287 & _7288;
    assign _248 = _7289;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_resid_chk_0 <= _3489;
        else
            g_resid_chk_0 <= _248;
    end
    assign _7309 = g_resid_chk_0 ? _7308 : _7300;
    assign _7311 = _3061 ? _3489 : _7309;
    assign _7313 = _3875 ? _3489 : _7311;
    assign _249 = _7313;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1223 <= _3489;
        else
            _1223 <= _249;
    end
    assign _1228 = _1223 & _1227;
    assign _1216 = _626[2:2];
    assign _1217 = _1216 ^ f_slot;
    assign _1218 = _679 & _1217;
    assign _1219 = ~ _1218;
    assign _1220 = _1215 & _1219;
    assign _251 = host_match_mask;
    assign _1206 = 8'b11111110;
    assign _1207 = _255 ? _251 : _1206;
    assign _253 = host_match_addr;
    assign _1202 = _253[6:0];
    assign _1203 = { _1202,
                     gnd };
    assign _255 = host_match8;
    assign _1204 = _255 ? _253 : _1203;
    assign _1205 = f_rx_sr ^ _1204;
    assign _1208 = _1205 & _1207;
    assign f_match_a = _1208 == _2482;
    assign _1198 = x_v20[7:7];
    assign _1196 = x_v20[6:6];
    assign _1194 = x_v20[5:5];
    assign _1192 = x_v20[4:4];
    assign _1190 = x_v20[3:3];
    assign _1188 = x_v20[2:2];
    assign _1186 = x_v20[1:1];
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7387 <= _2482;
        else
            _7387 <= x_o20;
    end
    assign _7330 = f_w_rx_op == _3556;
    assign _7328 = f_w_rx_op == _2544;
    assign _7331 = _7328 | _7330;
    assign _7332 = _2077 & _7331;
    assign _7379 = _7332 ? _7378 : _2482;
    assign _7381 = _7326 ? _2482 : _7379;
    assign _256 = _7381;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o20 <= _2482;
        else
            x_o20 <= _256;
    end
    assign _7388 = _679 ? _7387 : x_o20;
    assign x_v20 = _7388;
    assign _1185 = x_v20[0:0];
    assign _1187 = _1185 ^ _1186;
    assign _1189 = _1187 ^ _1188;
    assign _1191 = _1189 ^ _1190;
    assign _1193 = _1191 ^ _1192;
    assign _1195 = _1193 ^ _1194;
    assign _1197 = _1195 ^ _1196;
    assign _1199 = _1197 ^ _1198;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7396 <= _3489;
        else
            _7396 <= x_o19;
    end
    assign _7322 = ~ _2529;
    assign _7320 = f_w_rx_pin[1:1];
    assign _7319 = f_w_rx_op == _2636;
    assign _7321 = _7319 & _7320;
    assign _7323 = _7321 & _7322;
    assign _7316 = f_w_rx_pin[2:2];
    assign _7315 = f_w_rx_op == _3580;
    assign _7317 = _7315 & _7316;
    assign _7324 = _7317 | _7323;
    assign _7325 = _2077 & _7324;
    assign _7326 = f_start_ok | _7325;
    assign _7390 = _7326 ? _3489 : _1200;
    assign _258 = _7390;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o19 <= _3489;
        else
            x_o19 <= _258;
    end
    assign _7397 = _679 ? _7396 : x_o19;
    assign x_v19 = _7397;
    assign _1200 = x_v19 ^ _1199;
    assign _1183 = f_rx_sr[7:7];
    assign _1181 = f_rx_sr[6:6];
    assign _1179 = f_rx_sr[5:5];
    assign _1177 = f_rx_sr[4:4];
    assign _1175 = f_rx_sr[3:3];
    assign _1173 = f_rx_sr[2:2];
    assign _1171 = f_rx_sr[1:1];
    assign _1170 = f_rx_sr[0:0];
    assign _1172 = _1170 ^ _1171;
    assign _1174 = _1172 ^ _1173;
    assign _1176 = _1174 ^ _1175;
    assign _1178 = _1176 ^ _1177;
    assign _1180 = _1178 ^ _1179;
    assign _1182 = _1180 ^ _1181;
    assign _1184 = _1182 ^ _1183;
    assign _261 = host_par_run;
    assign f_flag6 = _261 ? _1200 : _1184;
    assign _7439 = f_rx_used + _4844;
    assign _7437 = f_rx_used - _4844;
    assign _7440 = _5765 ? _7439 : _7437;
    assign _7433 = f_rx_rc - _4844;
    assign _7434 = _5779 ? _7433 : f_rx_rc;
    assign _7429 = ~ _405;
    assign _7423 = ~ f_eng_push;
    assign _7424 = _7406 & _7423;
    assign _7412 = _7406 & f_eng_push;
    assign _7411 = _7410 | _7406;
    assign _7413 = _4115 ? _7412 : _7411;
    assign _7402 = ~ _4115;
    assign _7407 = _7402 & _7406;
    assign _7414 = f_eng_wait ? _7413 : _7407;
    assign _7399 = ~ f_eng_push;
    assign _7398 = ~ f_eng_wait;
    assign _7400 = _7398 & _7399;
    assign _7401 = _405 | _7400;
    assign _7416 = _7401 ? _3489 : _7414;
    assign _262 = _7416;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7410 <= _3489;
        else
            _7410 <= _262;
    end
    assign _7425 = _7410 | _7424;
    assign _7422 = f_eng_wait & _4115;
    assign _7426 = _7422 & _7425;
    assign _7419 = ~ f_eng_push;
    assign _7420 = _7419 | _4115;
    assign _7114 = f_w_rx_pin[1:1];
    assign _7112 = ~ f_entry_now;
    assign _7113 = _2532 & _7112;
    assign _7115 = _7113 & _7114;
    assign _7403 = _7115 & _1168;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7406 <= _3489;
        else
            _7406 <= _7403;
    end
    assign _7417 = ~ f_eng_wait;
    assign _7418 = _7417 & _7406;
    assign _7421 = _7418 & _7420;
    assign _7427 = _7421 | _7426;
    assign _263 = _7427;
    assign _7430 = _263 & _7429;
    assign _7428 = ~ _403;
    assign _7431 = _7428 | _7430;
    assign _7442 = _7431 ? _7441 : _7434;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7445 <= _4842;
        else
            _7445 <= _7442;
    end
    assign f_rx_rc = _7445;
    assign _5761 = f_rx_rc == _4842;
    assign _5778 = ~ _5761;
    assign _266 = host_rx_pop;
    assign _5779 = _266 & _5778;
    assign _5764 = ~ _405;
    assign _5762 = ~ _1164;
    assign _7452 = ~ _7451;
    assign _7448 = f_eng_wait | f_eng_push;
    assign _7446 = _4053 | _4068;
    assign _7447 = _4021 | _7446;
    assign _7449 = _7447 | _7448;
    assign _7453 = _7449 & _7452;
    assign f_rx_push = _7453;
    assign _5763 = f_rx_push & _5762;
    assign _5765 = _5763 & _5764;
    assign _7435 = _5765 ^ _5779;
    assign _7441 = _7435 ? _7440 : f_rx_used;
    assign _7454 = _405 ? _7434 : _7441;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7457 <= _4842;
        else
            _7457 <= _7454;
    end
    assign f_rx_used = _7457;
    assign _1164 = f_rx_used == _4355;
    assign _1169 = _1164 & _1168;
    assign _1154 = f_rx_sr[0:0];
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7499 <= _2482;
        else
            _7499 <= x_o11;
    end
    assign _7487 = f_cmp_op[6:4];
    assign _7489 = _7487 == _3512;
    assign _7484 = _2712 == _3518;
    assign _7485 = ~ _7484;
    assign _7486 = f_cmp_run & _7485;
    assign _7490 = _7486 & _7489;
    assign _7491 = _7490 ? f_cmp_res : _7482;
    assign _7492 = f_cmp_run ? _7491 : _7482;
    assign _7478 = f_tx_sr[7:1];
    assign _7479 = { vdd,
                     _7478 };
    assign _7474 = f_tx_sr[7:4];
    assign _7475 = { _3750,
                     _7474 };
    assign _7471 = f_tx_sr[7:2];
    assign _7472 = { _2636,
                     _7471 };
    assign _7468 = f_tx_sr[7:1];
    assign _7469 = { vdd,
                     _7468 };
    assign _2291 = f_w_rx_pin[1:0];
    assign _2284 = f_w_rx_op == _3580;
    assign _2292 = _2284 ? _2291 : _3580;
    always @* begin
        case (_2292)
        0:
            _7477 = _7469;
        1:
            _7477 = _7472;
        2:
            _7477 = _7475;
        default:
            _7477 = _4042;
        endcase
    end
    assign _7480 = f_entry_now ? _7479 : _7477;
    assign _7466 = _6931[7:7];
    assign _7465 = _6931[6:6];
    assign _7464 = _6931[5:5];
    assign _7463 = _6931[4:4];
    assign _7462 = _6931[3:3];
    assign _7461 = _6931[2:2];
    assign _7460 = _6931[1:1];
    assign _7459 = _6931[0:0];
    assign _7467 = { _7459,
                     _7460,
                     _7461,
                     _7462,
                     _7463,
                     _7464,
                     _7465,
                     _7466 };
    assign _6925 = f_tb_ok & _2747;
    assign _6926 = ~ _6925;
    assign _6927 = { _6926,
                     _6926 };
    assign _6928 = { _6927,
                     _6927 };
    assign _6929 = { _6928,
                     _6928 };
    assign _6930 = f_tb_q | _6929;
    assign _6924 = _1162 ? _4042 : _6922;
    assign _6931 = f_tb_load ? _6930 : _6924;
    always @* begin
        case (f_a_tx_op)
        0:
            _7481 = f_tx_sr;
        1:
            _7481 = _6931;
        2:
            _7481 = _7467;
        default:
            _7481 = _7480;
        endcase
    end
    assign _7482 = f_act_en ? _7481 : f_tx_sr;
    assign _7458 = x_v0 == _2636;
    assign _7493 = _7458 ? _7492 : _7482;
    assign _269 = _7493;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o11 <= _2482;
        else
            x_o11 <= _269;
    end
    assign _7500 = _679 ? _7499 : x_o11;
    assign f_tx_sr = _7500;
    assign _1153 = f_tx_sr[0:0];
    assign _1152 = x_v16 == _2482;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7520 <= _3489;
        else
            _7520 <= x_o18;
    end
    assign f_tx_head_mark = _6921[8:8];
    assign _7511 = { f_tx_head_mark,
                     _6922 };
    assign _7512 = _7511[8:8];
    assign _1161 = ~ _1160;
    assign _1162 = f_tx_empty | _1161;
    assign _7508 = ~ _1162;
    assign _7507 = ~ f_tb_load;
    assign _7509 = _7507 & _7508;
    assign _7513 = _7509 & _7512;
    assign _7504 = f_a_tx_op == _3556;
    assign _7502 = f_a_tx_op == _2544;
    assign _7505 = _7502 | _7504;
    assign _7506 = f_act_en & _7505;
    assign _7514 = _7506 ? _7513 : f_tx_last;
    assign _271 = _7514;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o18 <= _3489;
        else
            x_o18 <= _271;
    end
    assign _7521 = _679 ? _7520 : x_o18;
    assign f_tx_last = _7521;
    assign _1576 = _1374[61:61];
    assign _1575 = _1573 == _3494;
    assign _1577 = _1575 & _1576;
    assign _1578 = _1577 & f_tx_last;
    assign _1579 = ~ _1578;
    assign _1573 = _1374[60:57];
    always @* begin
        case (_1573)
        0:
            _1580 = _1579;
        1:
            _1580 = _1152;
        2:
            _1580 = _1153;
        3:
            _1580 = _1154;
        4:
            _1580 = _1162;
        5:
            _1580 = _1169;
        6:
            _1580 = f_flag6;
        7:
            _1580 = f_match_a;
        8:
            _1580 = _1220;
        9:
            _1580 = _1228;
        10:
            _1580 = _1236;
        11:
            _1580 = _1244;
        12:
            _1580 = _1254;
        13:
            _1580 = f_flag13;
        14:
            _1580 = _1289;
        default:
            _1580 = f_flag15;
        endcase
    end
    assign _1581 = _1580 ^ _1576;
    assign _1565 = { _1561,
                     gnd };
    assign _1564 = { gnd,
                     _1561 };
    assign _1566 = _1528 ? _1565 : _1564;
    assign _1561 = _1374[37:23];
    assign _1563 = _1561 == _1990;
    assign _1568 = _1563 ? _4888 : _1566;
    assign _1570 = _1568 == _4888;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1556 <= _1983;
        else
            _1556 <= _1553;
    end
    assign _1545 = { _1541,
                     gnd };
    assign _1544 = { gnd,
                     _1541 };
    assign _1546 = _1461 ? _1545 : _1544;
    assign _1540 = _796[65:51];
    assign _1539 = x_v5[65:51];
    assign _1537 = f_beat == _3518;
    assign _1538 = _788 & _1537;
    assign _1541 = _1538 ? _1540 : _1539;
    assign _1543 = _1541 == _1990;
    assign _1548 = _1543 ? _4888 : _1546;
    assign _1549 = { gnd,
                     _1548 };
    assign _1550 = _1549 + _1517;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1553 <= _1983;
        else
            _1553 <= _1550;
    end
    assign _1557 = _679 ? _1556 : _1553;
    assign _1558 = _1557 < _1455;
    assign _1559 = ~ _1558;
    assign _1531 = { _1529,
                     gnd };
    assign _1529 = _1374[22:8];
    assign _1530 = { gnd,
                     _1529 };
    assign _1528 = _1374[38:38];
    assign _1532 = _1528 ? _1531 : _1530;
    assign _1534 = _1532 == _2045;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1524 <= _1983;
        else
            _1524 <= _1521;
    end
    assign _1517 = { _4908,
                     _1516 };
    assign _1469 = { _1467,
                     gnd };
    assign _1466 = _796[50:36];
    assign _1465 = x_v5[50:36];
    assign _1463 = f_beat == _3518;
    assign _1464 = _788 & _1463;
    assign _1467 = _1464 ? _1466 : _1465;
    assign _1468 = { gnd,
                     _1467 };
    assign _1460 = _796[66:66];
    assign _1459 = x_v5[66:66];
    assign _1457 = f_beat == _3518;
    assign _1458 = _788 & _1457;
    assign _1461 = _1458 ? _1460 : _1459;
    assign _1470 = _1461 ? _1469 : _1468;
    assign _1471 = { gnd,
                     _1470 };
    assign _1518 = _1471 + _1517;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1521 <= _1983;
        else
            _1521 <= _1518;
    end
    assign _1525 = _679 ? _1524 : _1521;
    assign _1455 = { gnd,
                     _1452 };
    assign _1526 = _1455 < _1525;
    assign _1527 = ~ _1526;
    assign _1535 = _1527 | _1534;
    assign _1560 = _1535 & _1559;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7557 <= _2045;
        else
            _7557 <= x_o8;
    end
    assign _7548 = { _4461,
                     _7547 };
    assign _7541 = f_pre_fix & f_tick;
    assign _7542 = { _9672,
                     _7541 };
    assign _7538 = x_v8 + _9669;
    assign _7534 = x_v8 == _4888;
    assign _7535 = ~ _7534;
    assign _7536 = f_tick & _7535;
    assign _7539 = _7536 ? _7538 : x_v8;
    assign _7531 = f_ent_rst[2:2];
    assign _7532 = f_pre_fix & _7531;
    assign _7543 = _7532 ? _7542 : _7539;
    assign _7529 = f_a_rst[2:2];
    assign _7530 = f_act_en & _7529;
    assign _7549 = _7530 ? _7548 : _7543;
    assign _7551 = f_start_ok ? _2045 : _7549;
    assign _273 = _7551;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o8 <= _2045;
        else
            x_o8 <= _273;
    end
    assign _7558 = _679 ? _7557 : x_o8;
    assign x_v8 = _7558;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7781 <= _2045;
        else
            _7781 <= x_o9;
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2025 <= _3494;
        else
            _2025 <= _2022;
    end
    assign _1936 = _1906[0:0];
    assign _1938 = _1936 ? _1080 : _3494;
    assign _1933 = _1906[1:1];
    assign _1935 = _1933 ? _1050 : _3494;
    assign _1939 = _1935 < _1938;
    assign _1940 = _1939 ? _1938 : _1935;
    assign _1928 = _1906[2:2];
    assign _1930 = _1928 ? _1018 : _3494;
    assign _1925 = _1906[3:3];
    assign _1927 = _1925 ? _988 : _3494;
    assign _1931 = _1927 < _1930;
    assign _1932 = _1931 ? _1930 : _1927;
    assign _1941 = _1932 < _1940;
    assign _1942 = _1941 ? _1940 : _1932;
    assign _1918 = _1906[4:4];
    assign _1920 = _1918 ? _954 : _3494;
    assign _1915 = _1906[5:5];
    assign _1917 = _1915 ? _924 : _3494;
    assign _1921 = _1917 < _1920;
    assign _1922 = _1921 ? _1920 : _1917;
    assign _1910 = _1906[6:6];
    assign _1912 = _1910 ? _892 : _3494;
    assign _1905 = _796[35:28];
    assign _1904 = x_v3[35:28];
    assign _1902 = f_beat == _3512;
    assign _1903 = _788 & _1902;
    assign _1906 = _1903 ? _1905 : _1904;
    assign _1907 = _1906[7:7];
    assign _1909 = _1907 ? _862 : _3494;
    assign _1913 = _1909 < _1912;
    assign _1914 = _1913 ? _1912 : _1909;
    assign _1923 = _1914 < _1922;
    assign _1924 = _1923 ? _1922 : _1914;
    assign _1943 = _1924 < _1942;
    assign _1944 = _1943 ? _1942 : _1924;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2022 <= _3494;
        else
            _2022 <= _1944;
    end
    assign f_adjage3 = _679 ? _2025 : _2022;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1811 <= _3494;
        else
            _1811 <= _1808;
    end
    assign _1722 = _1692[0:0];
    assign _1724 = _1722 ? _1080 : _3494;
    assign _1719 = _1692[1:1];
    assign _1721 = _1719 ? _1050 : _3494;
    assign _1725 = _1721 < _1724;
    assign _1726 = _1725 ? _1724 : _1721;
    assign _1714 = _1692[2:2];
    assign _1716 = _1714 ? _1018 : _3494;
    assign _1711 = _1692[3:3];
    assign _1713 = _1711 ? _988 : _3494;
    assign _1717 = _1713 < _1716;
    assign _1718 = _1717 ? _1716 : _1713;
    assign _1727 = _1718 < _1726;
    assign _1728 = _1727 ? _1726 : _1718;
    assign _1704 = _1692[4:4];
    assign _1706 = _1704 ? _954 : _3494;
    assign _1701 = _1692[5:5];
    assign _1703 = _1701 ? _924 : _3494;
    assign _1707 = _1703 < _1706;
    assign _1708 = _1707 ? _1706 : _1703;
    assign _1696 = _1692[6:6];
    assign _1698 = _1696 ? _892 : _3494;
    assign _1691 = _796[63:56];
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7575 <= _9740;
        else
            _7575 <= x_o4;
    end
    assign _7571 = _7565 ? _796 : x_v4;
    assign _7568 = _7565 ? _796 : x_v4;
    assign _7569 = f_late ? _7568 : x_v4;
    assign _7564 = f_beat == _3516;
    assign _7562 = ~ f_in_compute;
    assign _7565 = _7562 & _7564;
    assign _7566 = _7565 ? _796 : x_v4;
    assign _7561 = x_v0 == _2636;
    assign _7567 = _7561 ? _7566 : x_v4;
    assign _7560 = x_v0 == _3556;
    assign _7570 = _7560 ? _7569 : _7567;
    assign _7559 = x_v0 == _2544;
    assign _7572 = _7559 ? _7571 : _7570;
    assign _275 = _7572;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o4 <= _9740;
        else
            x_o4 <= _275;
    end
    assign _7576 = _679 ? _7575 : x_o4;
    assign x_v4 = _7576;
    assign _1690 = x_v4[63:56];
    assign _1688 = f_beat == _3516;
    assign _1689 = _788 & _1688;
    assign _1692 = _1689 ? _1691 : _1690;
    assign _1693 = _1692[7:7];
    assign _1695 = _1693 ? _862 : _3494;
    assign _1699 = _1695 < _1698;
    assign _1700 = _1699 ? _1698 : _1695;
    assign _1709 = _1700 < _1708;
    assign _1710 = _1709 ? _1708 : _1700;
    assign _1729 = _1710 < _1728;
    assign _1730 = _1729 ? _1728 : _1710;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1808 <= _3494;
        else
            _1808 <= _1730;
    end
    assign f_adjage2 = _679 ? _1811 : _1808;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1597 <= _3494;
        else
            _1597 <= _1594;
    end
    assign _1508 = _1478[0:0];
    assign _1510 = _1508 ? _1080 : _3494;
    assign _1505 = _1478[1:1];
    assign _1507 = _1505 ? _1050 : _3494;
    assign _1511 = _1507 < _1510;
    assign _1512 = _1511 ? _1510 : _1507;
    assign _1500 = _1478[2:2];
    assign _1502 = _1500 ? _1018 : _3494;
    assign _1497 = _1478[3:3];
    assign _1499 = _1497 ? _988 : _3494;
    assign _1503 = _1499 < _1502;
    assign _1504 = _1503 ? _1502 : _1499;
    assign _1513 = _1504 < _1512;
    assign _1514 = _1513 ? _1512 : _1504;
    assign _1490 = _1478[4:4];
    assign _1492 = _1490 ? _954 : _3494;
    assign _1487 = _1478[5:5];
    assign _1489 = _1487 ? _924 : _3494;
    assign _1493 = _1489 < _1492;
    assign _1494 = _1493 ? _1492 : _1489;
    assign _1482 = _1478[6:6];
    assign _1484 = _1482 ? _892 : _3494;
    assign _1477 = _796[35:28];
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7593 <= _9740;
        else
            _7593 <= x_o5;
    end
    assign _7589 = _7583 ? _796 : x_v5;
    assign _7586 = _7583 ? _796 : x_v5;
    assign _7587 = f_late ? _7586 : x_v5;
    assign _7582 = f_beat == _3518;
    assign _7580 = ~ f_in_compute;
    assign _7583 = _7580 & _7582;
    assign _7584 = _7583 ? _796 : x_v5;
    assign _7579 = x_v0 == _2636;
    assign _7585 = _7579 ? _7584 : x_v5;
    assign _7578 = x_v0 == _3556;
    assign _7588 = _7578 ? _7587 : _7585;
    assign _7577 = x_v0 == _2544;
    assign _7590 = _7577 ? _7589 : _7588;
    assign _277 = _7590;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o5 <= _9740;
        else
            x_o5 <= _277;
    end
    assign _7594 = _679 ? _7593 : x_o5;
    assign x_v5 = _7594;
    assign _1476 = x_v5[35:28];
    assign _1474 = f_beat == _3518;
    assign _1475 = _788 & _1474;
    assign _1478 = _1475 ? _1477 : _1476;
    assign _1479 = _1478[7:7];
    assign _1481 = _1479 ? _862 : _3494;
    assign _1485 = _1481 < _1484;
    assign _1486 = _1485 ? _1484 : _1481;
    assign _1495 = _1486 < _1494;
    assign _1496 = _1495 ? _1494 : _1486;
    assign _1515 = _1496 < _1514;
    assign _1516 = _1515 ? _1514 : _1496;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1594 <= _3494;
        else
            _1594 <= _1516;
    end
    assign f_adjage1 = _679 ? _1597 : _1594;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1322 <= _3494;
        else
            _1322 <= _1319;
    end
    assign _1078 = { _3523,
                     f_tick };
    assign _1075 = { _3523,
                     f_tick };
    assign _1072 = f_tage0 + _3754;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7608 <= _3494;
        else
            _7608 <= x_o37;
    end
    assign _7600 = f_late ? _1079 : _3494;
    assign _7597 = x_v0 == _2636;
    assign _7598 = _7597 ? _1079 : f_tage0;
    assign _7596 = x_v0 == _3556;
    assign _7601 = _7596 ? _7600 : _7598;
    assign _7595 = x_v0 == _2544;
    assign _7602 = _7595 ? _1079 : _7601;
    assign _279 = _7602;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o37 <= _3494;
        else
            x_o37 <= _279;
    end
    assign _7609 = _679 ? _7608 : x_o37;
    assign f_tage0 = _7609;
    assign _1067 = f_tage0 == _3750;
    assign _1068 = ~ _1067;
    assign _1065 = f_changed[0:0];
    assign _1069 = _1065 & _1068;
    assign _1070 = _1069 & f_tick;
    assign _1073 = _1070 ? _1072 : f_tage0;
    assign _1062 = f_changed[0:0];
    assign _1063 = ~ _1062;
    assign _1061 = f_chg_now[0:0];
    assign _1064 = _1061 & _1063;
    assign _1076 = _1064 ? _1075 : _1073;
    assign _1058 = f_changed[0:0];
    assign _1057 = f_chg_now[0:0];
    assign _1059 = _1057 | _1058;
    assign _1060 = f_pre_fix & _1059;
    assign _1079 = _1060 ? _1078 : _1076;
    assign _1054 = f_changed_all[0:0];
    assign _1055 = _788 & _1054;
    assign _1080 = _1055 ? _1079 : _3494;
    assign _1052 = _815[0:0];
    assign _1081 = _1052 ? _1080 : _3494;
    assign _1048 = { _3523,
                     f_tick };
    assign _1045 = { _3523,
                     f_tick };
    assign _1042 = f_tage1 + _3754;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7623 <= _3494;
        else
            _7623 <= x_o36;
    end
    assign _7615 = f_late ? _1049 : _3494;
    assign _7612 = x_v0 == _2636;
    assign _7613 = _7612 ? _1049 : f_tage1;
    assign _7611 = x_v0 == _3556;
    assign _7616 = _7611 ? _7615 : _7613;
    assign _7610 = x_v0 == _2544;
    assign _7617 = _7610 ? _1049 : _7616;
    assign _281 = _7617;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o36 <= _3494;
        else
            x_o36 <= _281;
    end
    assign _7624 = _679 ? _7623 : x_o36;
    assign f_tage1 = _7624;
    assign _1037 = f_tage1 == _3750;
    assign _1038 = ~ _1037;
    assign _1035 = f_changed[1:1];
    assign _1039 = _1035 & _1038;
    assign _1040 = _1039 & f_tick;
    assign _1043 = _1040 ? _1042 : f_tage1;
    assign _1032 = f_changed[1:1];
    assign _1033 = ~ _1032;
    assign _1031 = f_chg_now[1:1];
    assign _1034 = _1031 & _1033;
    assign _1046 = _1034 ? _1045 : _1043;
    assign _1028 = f_changed[1:1];
    assign _1027 = f_chg_now[1:1];
    assign _1029 = _1027 | _1028;
    assign _1030 = f_pre_fix & _1029;
    assign _1049 = _1030 ? _1048 : _1046;
    assign _1024 = f_changed_all[1:1];
    assign _1025 = _788 & _1024;
    assign _1050 = _1025 ? _1049 : _3494;
    assign _1022 = _815[1:1];
    assign _1051 = _1022 ? _1050 : _3494;
    assign _1082 = _1051 < _1081;
    assign _1083 = _1082 ? _1081 : _1051;
    assign _1016 = { _3523,
                     f_tick };
    assign _1013 = { _3523,
                     f_tick };
    assign _1010 = f_tage2 + _3754;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7638 <= _3494;
        else
            _7638 <= x_o35;
    end
    assign _7630 = f_late ? _1017 : _3494;
    assign _7627 = x_v0 == _2636;
    assign _7628 = _7627 ? _1017 : f_tage2;
    assign _7626 = x_v0 == _3556;
    assign _7631 = _7626 ? _7630 : _7628;
    assign _7625 = x_v0 == _2544;
    assign _7632 = _7625 ? _1017 : _7631;
    assign _283 = _7632;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o35 <= _3494;
        else
            x_o35 <= _283;
    end
    assign _7639 = _679 ? _7638 : x_o35;
    assign f_tage2 = _7639;
    assign _1005 = f_tage2 == _3750;
    assign _1006 = ~ _1005;
    assign _1003 = f_changed[2:2];
    assign _1007 = _1003 & _1006;
    assign _1008 = _1007 & f_tick;
    assign _1011 = _1008 ? _1010 : f_tage2;
    assign _1000 = f_changed[2:2];
    assign _1001 = ~ _1000;
    assign _999 = f_chg_now[2:2];
    assign _1002 = _999 & _1001;
    assign _1014 = _1002 ? _1013 : _1011;
    assign _996 = f_changed[2:2];
    assign _995 = f_chg_now[2:2];
    assign _997 = _995 | _996;
    assign _998 = f_pre_fix & _997;
    assign _1017 = _998 ? _1016 : _1014;
    assign _992 = f_changed_all[2:2];
    assign _993 = _788 & _992;
    assign _1018 = _993 ? _1017 : _3494;
    assign _990 = _815[2:2];
    assign _1019 = _990 ? _1018 : _3494;
    assign _986 = { _3523,
                    f_tick };
    assign _983 = { _3523,
                    f_tick };
    assign _980 = f_tage3 + _3754;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7653 <= _3494;
        else
            _7653 <= x_o34;
    end
    assign _7645 = f_late ? _987 : _3494;
    assign _7642 = x_v0 == _2636;
    assign _7643 = _7642 ? _987 : f_tage3;
    assign _7641 = x_v0 == _3556;
    assign _7646 = _7641 ? _7645 : _7643;
    assign _7640 = x_v0 == _2544;
    assign _7647 = _7640 ? _987 : _7646;
    assign _285 = _7647;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o34 <= _3494;
        else
            x_o34 <= _285;
    end
    assign _7654 = _679 ? _7653 : x_o34;
    assign f_tage3 = _7654;
    assign _975 = f_tage3 == _3750;
    assign _976 = ~ _975;
    assign _973 = f_changed[3:3];
    assign _977 = _973 & _976;
    assign _978 = _977 & f_tick;
    assign _981 = _978 ? _980 : f_tage3;
    assign _970 = f_changed[3:3];
    assign _971 = ~ _970;
    assign _969 = f_chg_now[3:3];
    assign _972 = _969 & _971;
    assign _984 = _972 ? _983 : _981;
    assign _966 = f_changed[3:3];
    assign _965 = f_chg_now[3:3];
    assign _967 = _965 | _966;
    assign _968 = f_pre_fix & _967;
    assign _987 = _968 ? _986 : _984;
    assign _962 = f_changed_all[3:3];
    assign _963 = _788 & _962;
    assign _988 = _963 ? _987 : _3494;
    assign _960 = _815[3:3];
    assign _989 = _960 ? _988 : _3494;
    assign _1020 = _989 < _1019;
    assign _1021 = _1020 ? _1019 : _989;
    assign _1084 = _1021 < _1083;
    assign _1085 = _1084 ? _1083 : _1021;
    assign _952 = { _3523,
                    f_tick };
    assign _949 = { _3523,
                    f_tick };
    assign _946 = f_tage4 + _3754;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7668 <= _3494;
        else
            _7668 <= x_o33;
    end
    assign _7660 = f_late ? _953 : _3494;
    assign _7657 = x_v0 == _2636;
    assign _7658 = _7657 ? _953 : f_tage4;
    assign _7656 = x_v0 == _3556;
    assign _7661 = _7656 ? _7660 : _7658;
    assign _7655 = x_v0 == _2544;
    assign _7662 = _7655 ? _953 : _7661;
    assign _287 = _7662;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o33 <= _3494;
        else
            x_o33 <= _287;
    end
    assign _7669 = _679 ? _7668 : x_o33;
    assign f_tage4 = _7669;
    assign _941 = f_tage4 == _3750;
    assign _942 = ~ _941;
    assign _939 = f_changed[4:4];
    assign _943 = _939 & _942;
    assign _944 = _943 & f_tick;
    assign _947 = _944 ? _946 : f_tage4;
    assign _936 = f_changed[4:4];
    assign _937 = ~ _936;
    assign _935 = f_chg_now[4:4];
    assign _938 = _935 & _937;
    assign _950 = _938 ? _949 : _947;
    assign _932 = f_changed[4:4];
    assign _931 = f_chg_now[4:4];
    assign _933 = _931 | _932;
    assign _934 = f_pre_fix & _933;
    assign _953 = _934 ? _952 : _950;
    assign _928 = f_changed_all[4:4];
    assign _929 = _788 & _928;
    assign _954 = _929 ? _953 : _3494;
    assign _926 = _815[4:4];
    assign _955 = _926 ? _954 : _3494;
    assign _922 = { _3523,
                    f_tick };
    assign _919 = { _3523,
                    f_tick };
    assign _916 = f_tage5 + _3754;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7683 <= _3494;
        else
            _7683 <= x_o32;
    end
    assign _7675 = f_late ? _923 : _3494;
    assign _7672 = x_v0 == _2636;
    assign _7673 = _7672 ? _923 : f_tage5;
    assign _7671 = x_v0 == _3556;
    assign _7676 = _7671 ? _7675 : _7673;
    assign _7670 = x_v0 == _2544;
    assign _7677 = _7670 ? _923 : _7676;
    assign _289 = _7677;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o32 <= _3494;
        else
            x_o32 <= _289;
    end
    assign _7684 = _679 ? _7683 : x_o32;
    assign f_tage5 = _7684;
    assign _911 = f_tage5 == _3750;
    assign _912 = ~ _911;
    assign _909 = f_changed[5:5];
    assign _913 = _909 & _912;
    assign _914 = _913 & f_tick;
    assign _917 = _914 ? _916 : f_tage5;
    assign _906 = f_changed[5:5];
    assign _907 = ~ _906;
    assign _905 = f_chg_now[5:5];
    assign _908 = _905 & _907;
    assign _920 = _908 ? _919 : _917;
    assign _902 = f_changed[5:5];
    assign _901 = f_chg_now[5:5];
    assign _903 = _901 | _902;
    assign _904 = f_pre_fix & _903;
    assign _923 = _904 ? _922 : _920;
    assign _898 = f_changed_all[5:5];
    assign _899 = _788 & _898;
    assign _924 = _899 ? _923 : _3494;
    assign _896 = _815[5:5];
    assign _925 = _896 ? _924 : _3494;
    assign _956 = _925 < _955;
    assign _957 = _956 ? _955 : _925;
    assign _890 = { _3523,
                    f_tick };
    assign _887 = { _3523,
                    f_tick };
    assign _884 = f_tage6 + _3754;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7698 <= _3494;
        else
            _7698 <= x_o31;
    end
    assign _7690 = f_late ? _891 : _3494;
    assign _7687 = x_v0 == _2636;
    assign _7688 = _7687 ? _891 : f_tage6;
    assign _7686 = x_v0 == _3556;
    assign _7691 = _7686 ? _7690 : _7688;
    assign _7685 = x_v0 == _2544;
    assign _7692 = _7685 ? _891 : _7691;
    assign _291 = _7692;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o31 <= _3494;
        else
            x_o31 <= _291;
    end
    assign _7699 = _679 ? _7698 : x_o31;
    assign f_tage6 = _7699;
    assign _879 = f_tage6 == _3750;
    assign _880 = ~ _879;
    assign _877 = f_changed[6:6];
    assign _881 = _877 & _880;
    assign _882 = _881 & f_tick;
    assign _885 = _882 ? _884 : f_tage6;
    assign _874 = f_changed[6:6];
    assign _875 = ~ _874;
    assign _873 = f_chg_now[6:6];
    assign _876 = _873 & _875;
    assign _888 = _876 ? _887 : _885;
    assign _870 = f_changed[6:6];
    assign _869 = f_chg_now[6:6];
    assign _871 = _869 | _870;
    assign _872 = f_pre_fix & _871;
    assign _891 = _872 ? _890 : _888;
    assign _866 = f_changed_all[6:6];
    assign _867 = _788 & _866;
    assign _892 = _867 ? _891 : _3494;
    assign _864 = _815[6:6];
    assign _893 = _864 ? _892 : _3494;
    assign _860 = { _3523,
                    f_tick };
    assign _857 = { _3523,
                    f_tick };
    assign _854 = f_tage7 + _3754;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7713 <= _3494;
        else
            _7713 <= x_o30;
    end
    assign _7705 = f_late ? _861 : _3494;
    assign _7702 = x_v0 == _2636;
    assign _7703 = _7702 ? _861 : f_tage7;
    assign _7701 = x_v0 == _3556;
    assign _7706 = _7701 ? _7705 : _7703;
    assign _7700 = x_v0 == _2544;
    assign _7707 = _7700 ? _861 : _7706;
    assign _293 = _7707;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o30 <= _3494;
        else
            x_o30 <= _293;
    end
    assign _7714 = _679 ? _7713 : x_o30;
    assign f_tage7 = _7714;
    assign _840 = f_tage7 == _3750;
    assign _841 = ~ _840;
    assign _838 = f_changed[7:7];
    assign _842 = _838 & _841;
    assign _852 = _842 & f_tick;
    assign _855 = _852 ? _854 : f_tage7;
    assign _835 = f_changed[7:7];
    assign _836 = ~ _835;
    assign _834 = f_chg_now[7:7];
    assign _837 = _834 & _836;
    assign _858 = _837 ? _857 : _855;
    assign _831 = f_changed[7:7];
    assign _830 = f_chg_now[7:7];
    assign _832 = _830 | _831;
    assign _833 = f_pre_fix & _832;
    assign _861 = _833 ? _860 : _858;
    assign _818 = f_changed_all[7:7];
    assign _819 = _788 & _818;
    assign _862 = _819 ? _861 : _3494;
    assign _814 = _796[63:56];
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7731 <= _9740;
        else
            _7731 <= x_o6;
    end
    assign _7727 = _7721 ? _796 : x_v6;
    assign _7724 = _7721 ? _796 : x_v6;
    assign _7725 = f_late ? _7724 : x_v6;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _795 <= _9740;
        else
            _795 <= _367;
    end
    assign _796 = _679 ? _795 : _367;
    assign _7720 = f_beat == _3521;
    assign _7718 = ~ f_in_compute;
    assign _7721 = _7718 & _7720;
    assign _7722 = _7721 ? _796 : x_v6;
    assign _7717 = x_v0 == _2636;
    assign _7723 = _7717 ? _7722 : x_v6;
    assign _7716 = x_v0 == _3556;
    assign _7726 = _7716 ? _7725 : _7723;
    assign _7715 = x_v0 == _2544;
    assign _7728 = _7715 ? _7727 : _7726;
    assign _295 = _7728;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o6 <= _9740;
        else
            x_o6 <= _295;
    end
    assign _7732 = _679 ? _7731 : x_o6;
    assign x_v6 = _7732;
    assign _813 = x_v6[63:56];
    assign _811 = f_beat == _3521;
    assign _788 = f_in_fetch | f_late;
    assign _812 = _788 & _811;
    assign _815 = _812 ? _814 : _813;
    assign _816 = _815[7:7];
    assign _863 = _816 ? _862 : _3494;
    assign _894 = _863 < _893;
    assign _895 = _894 ? _893 : _863;
    assign _958 = _895 < _957;
    assign _959 = _958 ? _957 : _895;
    assign _1086 = _959 < _1085;
    assign _1087 = _1086 ? _1085 : _959;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _1319 <= _3494;
        else
            _1319 <= _1087;
    end
    assign f_adjage0 = _679 ? _1322 : _1319;
    always @* begin
        case (f_winner)
        0:
            _7545 = f_adjage0;
        1:
            _7545 = f_adjage1;
        2:
            _7545 = f_adjage2;
        default:
            _7545 = f_adjage3;
        endcase
    end
    assign _7547 = f_entry_now ? _3494 : _7545;
    assign _7772 = { _4461,
                     _7547 };
    assign _7768 = f_pre_fix & f_tick;
    assign _7769 = { _9672,
                     _7768 };
    assign _7765 = x_v9 + _9669;
    assign _7761 = x_v9 == _4888;
    assign _7762 = ~ _7761;
    assign _849 = 9'b111111111;
    assign _850 = x_v21 == _849;
    assign _847 = 6'b111111;
    assign _846 = x_v21[5:0];
    assign _848 = _846 == _847;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7742 <= _4905;
        else
            _7742 <= x_o21;
    end
    assign _7733 = 9'b000000001;
    assign _7734 = x_v21 + _7733;
    assign _7736 = f_start_ok ? _4905 : _7734;
    assign _297 = _7736;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o21 <= _4905;
        else
            x_o21 <= _297;
    end
    assign _7743 = _679 ? _7742 : x_o21;
    assign x_v21 = _7743;
    assign _843 = x_v21[2:0];
    assign _845 = _843 == _2614;
    always @* begin
        case (_825)
        0:
            f_tick = vdd;
        1:
            f_tick = _845;
        2:
            f_tick = _848;
        default:
            f_tick = _850;
        endcase
    end
    assign _7763 = f_tick & _7762;
    assign _7766 = _7763 ? _7765 : x_v9;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7754 <= _3523;
        else
            _7754 <= x_o48;
    end
    assign _7745 = _2077 ? _7526 : _3523;
    assign _7746 = f_in_eval ? _7745 : f_ent_rst;
    assign _7748 = f_start_ok ? _2614 : _7746;
    assign _299 = _7748;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o48 <= _3523;
        else
            x_o48 <= _299;
    end
    assign _7755 = _679 ? _7754 : x_o48;
    assign f_ent_rst = _7755;
    assign _7758 = f_ent_rst[1:1];
    assign _825 = f_rec[54:53];
    assign _827 = _825 == _3580;
    assign _828 = ~ _827;
    assign _823 = f_beat == _3518;
    assign _302 = host_pre_entry;
    assign _821 = _302 & f_in_fetch;
    assign _824 = _821 & _823;
    assign f_pre_fix = _824 & _828;
    assign _7759 = f_pre_fix & _7758;
    assign _7770 = _7759 ? _7769 : _7766;
    assign _7756 = f_a_rst[1:1];
    assign _7757 = f_act_en & _7756;
    assign _7773 = _7757 ? _7772 : _7770;
    assign _7775 = f_start_ok ? _2045 : _7773;
    assign _303 = _7775;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o9 <= _2045;
        else
            x_o9 <= _303;
    end
    assign _7782 = _679 ? _7781 : x_o9;
    assign x_v9 = _7782;
    assign _1451 = _1374[56:55];
    always @* begin
        case (_1451)
        0:
            _1452 = f_clk0;
        1:
            _1452 = x_v9;
        2:
            _1452 = x_v8;
        default:
            _1452 = x_v8;
        endcase
    end
    assign _1454 = _1452 == _4888;
    assign _1571 = _1454 ? _1570 : _1560;
    assign _766 = { f_in_eval,
                    f_in_eval };
    assign _767 = { _766,
                    _766 };
    assign _768 = { _767,
                    _767 };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7798 <= _2482;
        else
            _7798 <= _7795;
    end
    assign f_chgmask3 = _1395[7:0];
    assign f_chgmask2 = _1383[7:0];
    assign f_chgmask0 = _695[7:0];
    always @* begin
        case (f_winner)
        0:
            _7788 = f_chgmask0;
        1:
            _7788 = f_chgmask1;
        2:
            _7788 = f_chgmask2;
        default:
            _7788 = f_chgmask3;
        endcase
    end
    assign _7789 = _2077 ? _7788 : _2482;
    assign _7790 = ~ _7789;
    assign f_watch = f_rec[48:41];
    assign _7785 = ~ f_watch;
    assign _7786 = f_changed_all & _7785;
    assign _7791 = _7786 & _7790;
    assign _306 = host_keep_chg;
    assign _7783 = f_in_eval & _306;
    assign _7792 = _7783 ? _7791 : _2482;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7795 <= _2482;
        else
            _7795 <= _7792;
    end
    assign _7799 = _679 ? _7798 : _7795;
    assign f_kept = _7799;
    assign _769 = f_kept & _768;
    assign _756 = _752[4:0];
    assign _753 = _752[7:5];
    assign _755 = f_chip_idle ? _3523 : _753;
    assign _757 = { _755,
                    _756 };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _760 <= _2482;
        else
            _760 <= _757;
    end
    assign _748 = _723[4:0];
    assign _745 = _723[7:5];
    assign f_chip_idle = _3590;
    assign _747 = f_chip_idle ? _3523 : _745;
    assign _749 = { _747,
                    _748 };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _752 <= _2482;
        else
            _752 <= _749;
    end
    assign _761 = _679 ? _760 : _752;
    assign _762 = _761 & f_alt;
    assign _743 = ~ f_alt;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _741 <= _2482;
        else
            _741 <= _738;
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _738 <= _2482;
        else
            _738 <= f_pins_c;
    end
    assign _742 = _679 ? _741 : _738;
    assign _744 = _742 & _743;
    assign _763 = _744 | _762;
    assign f_chg_now = f_pins_s ^ _763;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7818 <= _2482;
        else
            _7818 <= x_o7;
    end
    assign _7807 = _6682 ? _2482 : _7805;
    assign _7805 = f_late ? f_changed_all : _2482;
    assign _7808 = _2077 ? _7807 : _7805;
    assign _7802 = x_v0 == _2636;
    assign _7803 = _7802 ? f_changed_all : f_changed;
    assign _7801 = x_v0 == _3556;
    assign _7809 = _7801 ? _7808 : _7803;
    assign _7800 = x_v0 == _2544;
    assign _7810 = _7800 ? f_changed_all : _7809;
    assign _7812 = f_start_ok ? _2482 : _7810;
    assign _309 = _7812;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o7 <= _2482;
        else
            x_o7 <= _309;
    end
    assign _7819 = _679 ? _7818 : x_o7;
    assign f_changed = _7819;
    assign _765 = f_changed | f_chg_now;
    assign f_changed_all = _765 | _769;
    assign _1445 = f_changed_all & f_chgmask1;
    assign _1447 = _1445 == _2482;
    assign _1448 = ~ _1447;
    assign f_chgmask1 = _1374[7:0];
    assign _1444 = f_chgmask1 == _2482;
    assign _1449 = _1444 | _1448;
    assign _1438 = _1374[46:39];
    assign _1436 = _1374[54:47];
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _722 <= _4842;
        else
            _722 <= _719;
    end
    assign _5943 = f_cmp_a[7:1];
    assign _5942 = _5932 & f_cmp_c;
    assign _5944 = { _5942,
                     _5943 };
    assign _5941 = f_cmp_a ^ f_cmp_b;
    assign _5940 = f_cmp_a & f_cmp_b;
    assign _5935 = f_cmp_c ^ _5920;
    assign _5932 = f_cmp_op[3:3];
    assign _5931 = _2712 == _3521;
    assign _5933 = _5931 & _5932;
    assign _5929 = _2712 == _3516;
    assign _5934 = _5929 | _5933;
    assign _5936 = _5934 ? _5935 : _5920;
    assign _5937 = { _2482,
                     _5936 };
    assign _5921 = { _5920,
                     _5920 };
    assign _5922 = { _5921,
                     _5921 };
    assign _5923 = { _5922,
                     _5922 };
    assign _5914 = f_cmp_op[21:14];
    assign _5911 = f_clk0[15:8];
    assign _5910 = f_clk0[7:0];
    assign _5912 = _5897 ? _5911 : _5910;
    assign _5904 = f_tb_ok & _2747;
    assign _5905 = ~ _5904;
    assign _5906 = { _5905,
                     _5905 };
    assign _5907 = { _5906,
                     _5906 };
    assign _5908 = { _5907,
                     _5907 };
    assign _5909 = f_tb_q | _5908;
    assign _5903 = f_cmp_op[12:10];
    always @* begin
        case (_5903)
        0:
            _5913 = f_cmp_r0;
        1:
            _5913 = f_cmp_r1;
        2:
            _5913 = f_cmp_r2;
        3:
            _5913 = f_cmp_r3;
        4:
            _5913 = f_rx_sr;
        5:
            _5913 = _5909;
        6:
            _5913 = x_v16;
        default:
            _5913 = _5912;
        endcase
    end
    assign f_cmp_b = _2734 ? _5914 : _5913;
    assign _5924 = f_cmp_b ^ _5923;
    assign _5925 = { gnd,
                     _5924 };
    assign _5899 = f_clk0[15:8];
    assign _5898 = f_clk0[7:0];
    assign _5896 = f_cmp_op[14:14];
    assign _2734 = f_cmp_op[13:13];
    assign _5895 = ~ _2734;
    assign _5897 = _5895 & _5896;
    assign _5900 = _5897 ? _5899 : _5898;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7848 <= _2482;
        else
            _7848 <= x_o16;
    end
    assign _7839 = f_cmp_op[6:4];
    assign _7841 = _7839 == _3510;
    assign _7836 = _2712 == _3518;
    assign _7837 = ~ _7836;
    assign _7838 = f_cmp_run & _7837;
    assign _7842 = _7838 & _7841;
    assign _7843 = _7842 ? f_cmp_res : _7834;
    assign _7844 = f_cmp_run ? _7843 : _7834;
    assign _312 = host_cnt_b;
    assign _7831 = x_v16 + _4046;
    assign _314 = host_cnt_a;
    assign _316 = host_cnt_updown;
    assign _7832 = _316 ? _7831 : _314;
    assign _7829 = x_v16 - _4046;
    assign _7826 = f_rec[22:21];
    assign _7824 = _1395[90:89];
    assign _7823 = _1383[90:89];
    assign _7822 = _1374[90:89];
    assign _7821 = _695[90:89];
    always @* begin
        case (f_winner)
        0:
            _7825 = _7821;
        1:
            _7825 = _7822;
        2:
            _7825 = _7823;
        default:
            _7825 = _7824;
        endcase
    end
    assign _7827 = f_entry_now ? _7826 : _7825;
    always @* begin
        case (_7827)
        0:
            _7833 = x_v16;
        1:
            _7833 = _7829;
        2:
            _7833 = _7832;
        default:
            _7833 = _312;
        endcase
    end
    assign _7834 = f_act_en ? _7833 : x_v16;
    assign _7820 = x_v0 == _2636;
    assign _7845 = _7820 ? _7844 : _7834;
    assign _317 = _7845;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o16 <= _2482;
        else
            x_o16 <= _317;
    end
    assign _7849 = _679 ? _7848 : x_o16;
    assign x_v16 = _7849;
    assign _7856 = f_tb_infl ? _3532 : f_tb_ok;
    assign _7858 = _7851 ? _3489 : _7856;
    assign _7860 = f_cmp_ptr ? _3489 : _7858;
    assign _7862 = _3592 ? _3489 : _7860;
    assign _319 = _7862;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_ok <= _3489;
        else
            f_tb_ok <= _319;
    end
    assign _5889 = f_tb_ok & _2747;
    assign _5890 = ~ _5889;
    assign _5891 = { _5890,
                     _5890 };
    assign _5892 = { _5891,
                     _5891 };
    assign _5893 = { _5892,
                     _5892 };
    assign _8223 = ~ f_tb_wv;
    assign _3739 = f_pkt_tx_req1 | _3738;
    assign _3740 = ~ _3739;
    assign _3678 = ~ _3677;
    assign _3673 = ~ _3672;
    assign _9432 = ~ _2763;
    assign _9433 = _600 & _9432;
    assign _9434 = _9433 | _2756;
    assign _9437 = _9434 ? _2544 : _3556;
    assign _9425 = ~ _3085;
    assign _9426 = _2953 & _9425;
    assign _9427 = _1215 | _9426;
    assign _9428 = _9427 | _9417;
    assign _9430 = _9428 ? _3556 : _9424;
    assign _9411 = g_run_0 + _3521;
    assign _9408 = g_run_0 + _3521;
    assign _9404 = vdd == g_last_0;
    assign _9402 = g_run_0 == _3523;
    assign _9403 = ~ _9402;
    assign _9405 = _9403 & _9404;
    assign _9409 = _9405 ? _9408 : _3521;
    assign _9400 = _582 == _3556;
    assign _9412 = _9400 ? _9411 : _9409;
    assign _9413 = _9412 == _321;
    assign _9394 = g_run_0 + _3521;
    assign _9390 = gnd == g_last_0;
    assign _9388 = g_run_0 == _3523;
    assign _9389 = ~ _9388;
    assign _9391 = _9389 & _9390;
    assign _9395 = _9391 ? _9394 : _3521;
    assign _9386 = _582 == _3556;
    assign _9397 = _9386 ? _3523 : _9395;
    assign _9398 = _9397 == _321;
    assign _9414 = _3915 ? _9413 : _9398;
    assign _9415 = _2956 & _9414;
    assign _9416 = ~ _9415;
    assign _9382 = g_left_0 == _7211;
    assign _9380 = g_left_0 == _697;
    assign _9383 = _7270 ? _9382 : _9380;
    assign _9375 = g_cnt_0 + _9669;
    assign _9376 = _9375 == _2974;
    assign _9373 = g_cnt_0 == _2974;
    assign _9377 = _3042 ? _9376 : _9373;
    assign _9371 = ~ _3924;
    assign _9369 = ~ g_hunt_0;
    assign _9370 = _3034 & _9369;
    assign _9372 = _9370 & _9371;
    assign _9378 = _9372 & _9377;
    assign _9384 = _9378 & _9383;
    assign _9417 = _9384 & _9416;
    assign _9419 = _9417 ? _2636 : _9368;
    assign _9421 = _3924 ? _3580 : _9419;
    assign _9365 = _3085 ? _9363 : _2636;
    assign _9359 = _2754 & _2790;
    assign _9361 = _9359 ? _3556 : g_mode_0;
    assign _9363 = _2758 ? _3556 : _9361;
    assign _9366 = _2953 ? _9365 : _9363;
    assign _9368 = _3890 ? _3580 : _9366;
    assign _3030 = _3024 == _2045;
    assign _3027 = _2845 == _3024;
    assign _3018 = _570[15:2];
    assign _3019 = { _3580,
                     _3018 };
    assign _3015 = _570[15:1];
    assign _3016 = { _3489,
                     _3015 };
    assign _3020 = _3016 + _3019;
    assign _3012 = _570[15:1];
    assign _3013 = { _3489,
                     _3012 };
    assign _3010 = _600 & _2792;
    assign _3021 = _3010 ? _3020 : _3013;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3024 <= _2045;
        else
            _3024 <= _3021;
    end
    assign _3025 = g_ph_0 == _3024;
    assign _3009 = ~ _2911;
    assign _3026 = _3009 & _3025;
    assign _3028 = _2904 ? _3027 : _3026;
    assign _3031 = _2802 ? _3030 : _3028;
    assign _9351 = ~ _2884;
    assign _9349 = ~ _3904;
    assign _9347 = ~ _2763;
    assign _9348 = _2792 & _9347;
    assign _9350 = _9348 & _9349;
    assign _9352 = _9350 & _9351;
    assign _9345 = ~ _7251;
    assign _9346 = g_hunt_0 & _9345;
    assign _9353 = _9346 & _9352;
    assign _9354 = _3035 ? _9353 : _9344;
    assign _3922 = _3915 == _3921;
    assign _3923 = ~ _3922;
    assign _321 = host_lane0_stuff_len;
    assign _9336 = g_run_0 + _3521;
    assign _9337 = _3915 ? _9336 : _3523;
    assign _9332 = g_run_0 + _3521;
    assign _9328 = _3915 == g_last_0;
    assign _9326 = g_run_0 == _3523;
    assign _9327 = ~ _9326;
    assign _9329 = _9327 & _9328;
    assign _9333 = _9329 ? _9332 : _3521;
    assign _9324 = _582 == _3556;
    assign _9338 = _9324 ? _9337 : _9333;
    assign _9339 = _3924 ? _9322 : _9338;
    assign _9318 = g_run_0 + _3521;
    assign _9319 = _8008 ? _9318 : _3523;
    assign _9314 = g_run_0 + _3521;
    assign _9310 = _8008 == g_last_0;
    assign _9308 = g_run_0 == _3523;
    assign _9309 = ~ _9308;
    assign _9311 = _9309 & _9310;
    assign _9315 = _9311 ? _9314 : _3521;
    assign _9306 = _582 == _3556;
    assign _9320 = _9306 ? _9319 : _9315;
    assign _9321 = _3085 ? _9320 : g_run_0;
    assign _2760 = ~ _600;
    assign _9303 = ~ _3692;
    assign _9296 = _3677 ? _3532 : _3672;
    assign _322 = _3672;
    assign _2993 = ~ _322;
    assign _2987 = _626[2:2];
    assign _2986 = _626[0:0];
    assign _2988 = _2986 ^ _2987;
    assign _2989 = _679 & _2988;
    assign _2990 = ~ _2989;
    assign _2991 = ~ _2990;
    assign _9094 = _536 + _4844;
    assign _9092 = _536 - _4844;
    assign _9095 = _6823 ? _9094 : _9092;
    assign _4023 = _536 == _4355;
    assign _6822 = ~ _4023;
    assign _6819 = ~ _534;
    assign _324 = host_tx_push;
    assign _6820 = _324 & _6819;
    assign _9088 = _8066 ? _4053 : _3489;
    assign _4063 = _626[3:3];
    assign _4062 = _626[0:0];
    assign _4064 = _4062 ^ _4063;
    assign _4065 = _679 & _4064;
    assign _4066 = ~ _4065;
    assign _4058 = _626[3:3];
    assign _4057 = _626[1:1];
    assign _4059 = _4057 ^ _4058;
    assign _4060 = _679 & _4059;
    assign _4061 = ~ _4060;
    assign _4067 = _534 ? _4066 : _4061;
    assign _4054 = _514 & _530;
    assign _4055 = ~ _4054;
    assign _3464 = ~ g_rx_push;
    assign _3458 = g_bitpos + _3521;
    assign _3453 = ~ _3327;
    assign g_tx_bit = _3319 & _3451;
    assign _3454 = g_tx_bit & _3453;
    assign _3455 = _3454 & g_data_left;
    assign _3456 = _3417 | _3455;
    assign _3459 = _3456 ? _3458 : g_bitpos;
    assign _3461 = _3459 == _3523;
    assign _3462 = ~ _3461;
    assign _3442 = ~ _489;
    assign _3441 = _3440 & _530;
    assign _3443 = _3441 & _3442;
    assign _3463 = _3443 & _3462;
    assign _3465 = _3463 & _3464;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3468 <= _3489;
        else
            _3468 <= _3465;
    end
    assign _3428 = _3427 & _489;
    assign _3429 = ~ _3428;
    assign _3419 = g_bitpos == _2614;
    assign _3413 = g_cnt[5:0];
    assign _3414 = _3413 < _479;
    assign _3415 = ~ _3414;
    assign _3410 = 10'b0000000000;
    assign _3409 = g_cnt[15:6];
    assign _3411 = _3409 == _3410;
    assign _3412 = ~ _3411;
    assign _3416 = _3412 | _3415;
    assign _3406 = ~ g_hunt;
    assign _9076 = ~ _3135;
    assign _9077 = _530 & _9076;
    assign _9078 = _9077 | _3128;
    assign _9081 = _9078 ? _2544 : _3556;
    assign _9069 = ~ _3451;
    assign _9070 = _3319 & _9069;
    assign _9071 = _1249 | _9070;
    assign _9072 = _9071 | _9061;
    assign _9074 = _9072 ? _3556 : _9068;
    assign _9055 = g_run + _3521;
    assign _9052 = g_run + _3521;
    assign _9048 = vdd == g_last;
    assign _9046 = g_run == _3523;
    assign _9047 = ~ _9046;
    assign _9049 = _9047 & _9048;
    assign _9053 = _9049 ? _9052 : _3521;
    assign _9044 = _517 == _3556;
    assign _9056 = _9044 ? _9055 : _9053;
    assign _9057 = _9056 == _328;
    assign _9038 = g_run + _3521;
    assign _9034 = gnd == g_last;
    assign _9032 = g_run == _3523;
    assign _9033 = ~ _9032;
    assign _9035 = _9033 & _9034;
    assign _9039 = _9035 ? _9038 : _3521;
    assign _9030 = _517 == _3556;
    assign _9041 = _9030 ? _3523 : _9039;
    assign _9042 = _9041 == _328;
    assign _9058 = _3987 ? _9057 : _9042;
    assign _9059 = _3322 & _9058;
    assign _9060 = ~ _9059;
    assign _9026 = g_left == _7211;
    assign _9024 = g_left == _697;
    assign _9027 = _7188 ? _9026 : _9024;
    assign _9019 = g_cnt + _9669;
    assign _9020 = _9019 == _3340;
    assign _9017 = g_cnt == _3340;
    assign _9021 = _3408 ? _9020 : _9017;
    assign _9015 = ~ _3996;
    assign _9013 = ~ g_hunt;
    assign _9014 = _3400 & _9013;
    assign _9016 = _9014 & _9015;
    assign _9022 = _9016 & _9021;
    assign _9028 = _9022 & _9027;
    assign _9061 = _9028 & _9060;
    assign _9063 = _9061 ? _2636 : _9012;
    assign _9065 = _3996 ? _3580 : _9063;
    assign _9009 = _3451 ? _9007 : _2636;
    assign _9003 = _3126 & _3162;
    assign _9005 = _9003 ? _3556 : g_mode;
    assign _9007 = _3130 ? _3556 : _9005;
    assign _9010 = _3319 ? _9009 : _9007;
    assign _7896 = _3451 ? _7895 : _7865;
    assign _7897 = _3319 ? _7896 : _7865;
    assign _325 = _7897;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7865 <= _3489;
        else
            _7865 <= _325;
    end
    assign _7909 = ~ _7895;
    assign _7907 = ~ f_lane1_out;
    assign _7908 = _7895 ? f_lane1_out : _7907;
    always @* begin
        case (_524)
        0:
            _7910 = _7895;
        1:
            _7910 = _7908;
        2:
            _7910 = _7909;
        default:
            _7910 = _7895;
        endcase
    end
    assign _7911 = _3451 ? _7910 : _3532;
    assign _7912 = _3319 ? _7911 : f_lane1_out;
    assign _7904 = ~ _3318;
    assign _7901 = _524 == _3556;
    assign _7898 = ~ _530;
    assign _7899 = _3124 & _7898;
    assign _7902 = _7899 & _7901;
    assign _7903 = _7902 & _3399;
    assign _7905 = _7903 & _7904;
    assign _7913 = _7905 ? _7865 : _7912;
    assign _7915 = _3962 ? _3532 : _7913;
    assign _7917 = _3440 ? _3532 : _7915;
    assign _7919 = _3427 ? _3532 : _7917;
    assign _7921 = _3947 ? _3532 : _7919;
    assign _326 = _7921;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _326;
    end
    assign _3960 = _3155 == f_lane1_out;
    assign _3961 = ~ _3960;
    assign _3396 = _3390 == _2045;
    assign _3393 = _3214 == _3390;
    assign _3384 = _503[15:2];
    assign _3385 = { _3580,
                     _3384 };
    assign _3381 = _503[15:1];
    assign _3382 = { _3489,
                     _3381 };
    assign _3386 = _3382 + _3385;
    assign _3378 = _503[15:1];
    assign _3379 = { _3489,
                     _3378 };
    assign _3376 = _530 & _3164;
    assign _3387 = _3376 ? _3386 : _3379;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3390 <= _2045;
        else
            _3390 <= _3387;
    end
    assign _3391 = g_ph == _3390;
    assign _3375 = ~ _3280;
    assign _3392 = _3375 & _3391;
    assign _3394 = _3273 ? _3393 : _3392;
    assign _3397 = _3174 ? _3396 : _3394;
    assign _8995 = ~ _3253;
    assign _8993 = ~ _3976;
    assign _8991 = ~ _3135;
    assign _8992 = _3164 & _8991;
    assign _8994 = _8992 & _8993;
    assign _8996 = _8994 & _8995;
    assign _8989 = ~ _7159;
    assign _8990 = g_hunt & _8989;
    assign _8997 = _8990 & _8996;
    assign _8998 = _3401 ? _8997 : _8988;
    assign _3994 = _3987 == _3993;
    assign _3995 = ~ _3994;
    assign _328 = host_lane1_stuff_len;
    assign _8980 = g_run + _3521;
    assign _8981 = _3987 ? _8980 : _3523;
    assign _8976 = g_run + _3521;
    assign _8972 = _3987 == g_last;
    assign _8970 = g_run == _3523;
    assign _8971 = ~ _8970;
    assign _8973 = _8971 & _8972;
    assign _8977 = _8973 ? _8976 : _3521;
    assign _8968 = _517 == _3556;
    assign _8982 = _8968 ? _8981 : _8977;
    assign _8983 = _3996 ? _8966 : _8982;
    assign _8962 = g_run + _3521;
    assign _8963 = _7895 ? _8962 : _3523;
    assign _8958 = g_run + _3521;
    assign _7924 = _3996 ? _7923 : _3987;
    assign _7922 = _3451 ? _7895 : g_last;
    assign _7923 = _3319 ? _7922 : g_last;
    assign _7925 = _3400 ? _7924 : _7923;
    assign _7927 = _3427 ? _3532 : _7925;
    assign _329 = _7927;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_last <= vdd;
        else
            g_last <= _329;
    end
    assign _3992 = ~ g_last;
    assign _3989 = _517 == _2544;
    assign _3993 = _3989 ? _3992 : gnd;
    assign _7892 = _7884[7:7];
    assign _7891 = _7884[6:6];
    assign _7890 = _7884[5:5];
    assign _7889 = _7884[4:4];
    assign _7888 = _7884[3:3];
    assign _7887 = _7884[2:2];
    assign _7886 = _7884[1:1];
    assign _7882 = _7874[7:7];
    assign _7881 = _7874[6:6];
    assign _7880 = _7874[5:5];
    assign _7879 = _7874[4:4];
    assign _7878 = _7874[3:3];
    assign _7877 = _7874[2:2];
    assign _7876 = _7874[1:1];
    assign _7875 = _7874[0:0];
    assign _7883 = { _7875,
                     _7876,
                     _7877,
                     _7878,
                     _7879,
                     _7880,
                     _7881,
                     _7882 };
    assign _7884 = _348 ? _7874 : _7883;
    assign _7885 = _7884[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _7893 = _7885;
        1:
            _7893 = _7886;
        2:
            _7893 = _7887;
        3:
            _7893 = _7888;
        4:
            _7893 = _7889;
        5:
            _7893 = _7890;
        6:
            _7893 = _7891;
        default:
            _7893 = _7892;
        endcase
    end
    assign _331 = host_lane1_crc_inv;
    assign _333 = host_lane1_init;
    assign _7963 = g_crc[30:0];
    assign _7965 = { _7963,
                     _3489 };
    assign _7956 = g_crc[31:31];
    assign _7957 = _3987 ^ _7956;
    assign _7959 = _7957 ? _335 : _4443;
    assign _7953 = g_crc[30:0];
    assign _7955 = { _7953,
                     _3489 };
    assign _7960 = _7955 ^ _7959;
    assign _7949 = g_cnt[5:0];
    assign _7950 = _7949 < _481;
    assign _7951 = ~ _7950;
    assign _7944 = g_cnt[15:6];
    assign _7946 = _7944 == _3410;
    assign _7947 = ~ _7946;
    assign _7943 = ~ _507;
    assign _7948 = _7943 | _7947;
    assign _7952 = _7948 | _7951;
    assign _7961 = _7952 ? _7960 : _7942;
    assign _7962 = _3408 ? _7961 : _7942;
    assign _7966 = _7188 ? _7965 : _7962;
    assign _7967 = _3401 ? _7966 : _7942;
    assign _7968 = _3996 ? _7942 : _7967;
    assign _335 = host_lane1_poly;
    assign _7934 = g_crc[31:31];
    assign _7935 = _7895 ^ _7934;
    assign _7937 = _7935 ? _335 : _4443;
    assign _7931 = g_crc[30:0];
    assign _7933 = { _7931,
                     _3489 };
    assign _7938 = _7933 ^ _7937;
    assign _7928 = g_crc[30:0];
    assign _7930 = { _7928,
                     _3489 };
    assign _7939 = g_data_left ? _7938 : _7930;
    assign _7940 = _3327 ? g_crc : _7939;
    assign _7941 = _3451 ? _7940 : g_crc;
    assign _7942 = _3319 ? _7941 : g_crc;
    assign _7969 = _3400 ? _7968 : _7942;
    assign _7970 = _3427 ? _333 : _7969;
    assign _7972 = _3947 ? _4443 : _7970;
    assign _336 = _7972;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_crc <= _4443;
        else
            g_crc <= _336;
    end
    assign _7192 = g_crc[31:31];
    assign _7193 = _7192 ^ _331;
    assign _7894 = g_data_left ? _7893 : _7193;
    assign _7895 = _3327 ? _3993 : _7894;
    assign _8954 = _7895 == g_last;
    assign _8952 = g_run == _3523;
    assign _8953 = ~ _8952;
    assign _8955 = _8953 & _8954;
    assign _8959 = _8955 ? _8958 : _3521;
    assign _8950 = _517 == _3556;
    assign _8964 = _8950 ? _8963 : _8959;
    assign _8965 = _3451 ? _8964 : g_run;
    assign _3315 = f_strobes[7:7];
    assign _3314 = f_strobes[6:6];
    assign _3313 = f_strobes[5:5];
    assign _3312 = f_strobes[4:4];
    assign _3311 = f_strobes[3:3];
    assign _3310 = f_strobes[2:2];
    assign _3309 = f_strobes[1:1];
    assign _6502 = ~ _3318;
    assign _6495 = _3319 & _6494;
    assign _7973 = _6495 ? _3451 : g_ck_slot;
    assign _6488 = _3962 | _3440;
    assign _6489 = _6488 | _3427;
    assign _6490 = _6489 | _3947;
    assign _7975 = _6490 ? _3489 : _7973;
    assign _337 = _7975;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_ck_slot <= _3489;
        else
            g_ck_slot <= _337;
    end
    assign _6493 = ~ _526;
    assign _339 = host_lane1_ck_en;
    assign _6491 = ~ _530;
    assign _6492 = _6491 & _339;
    assign _6494 = _6492 & _6493;
    assign _6496 = _6494 & _3124;
    assign _6500 = _6496 & g_ck_slot;
    assign _6501 = _6500 & _3399;
    assign f_strobe1 = _6501 & _6502;
    assign _6524 = ~ _2952;
    assign _6517 = _2953 & _6516;
    assign _8604 = _6517 ? _3085 : g_ck_slot_0;
    assign _8009 = _3085 ? _8008 : _7978;
    assign _8010 = _2953 ? _8009 : _7978;
    assign _340 = _8010;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _7978 <= _3489;
        else
            _7978 <= _340;
    end
    assign _8591 = ~ _8008;
    assign _8589 = ~ f_lane0_out;
    assign _8590 = _8008 ? f_lane0_out : _8589;
    assign _8013 = _3924 ? _8012 : _3915;
    assign _8011 = _3085 ? _8008 : g_last_0;
    assign _8012 = _2953 ? _8011 : g_last_0;
    assign _8014 = _3034 ? _8013 : _8012;
    assign _8016 = _3061 ? _3532 : _8014;
    assign _341 = _8016;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_last_0 <= vdd;
        else
            g_last_0 <= _341;
    end
    assign _3920 = ~ g_last_0;
    assign _3917 = _582 == _2544;
    assign _3921 = _3917 ? _3920 : gnd;
    assign _8005 = _7997[7:7];
    assign _8004 = _7997[6:6];
    assign _8003 = _7997[5:5];
    assign _8002 = _7997[4:4];
    assign _8001 = _7997[3:3];
    assign _8000 = _7997[2:2];
    assign _7999 = _7997[1:1];
    assign _7995 = _7987[7:7];
    assign _7994 = _7987[6:6];
    assign _7993 = _7987[5:5];
    assign _7992 = _7987[4:4];
    assign _7991 = _7987[3:3];
    assign _7990 = _7987[2:2];
    assign _7989 = _7987[1:1];
    assign _8048 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8050 = _8047 ? _3489 : _8048;
    assign _8052 = _8040 ? _3489 : _8050;
    assign _342 = _8052;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3677 <= _3489;
        else
            _3677 <= _342;
    end
    assign _8056 = _3677 ? _3849 : _8055;
    assign _343 = _8056;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8055 <= _2482;
        else
            _8055 <= _343;
    end
    assign _344 = _8055;
    assign _6918 = _6826 == _3750;
    assign _6919 = _6823 & _6918;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6920 <= _4905;
        else
            if (_6919)
                _6920 <= _6816;
    end
    assign _6912 = _6826 == _5869;
    assign _6913 = _6823 & _6912;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6914 <= _4905;
        else
            if (_6913)
                _6914 <= _6816;
    end
    assign _6906 = _6826 == _5863;
    assign _6907 = _6823 & _6906;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6908 <= _4905;
        else
            if (_6907)
                _6908 <= _6816;
    end
    assign _6900 = _6826 == _5857;
    assign _6901 = _6823 & _6900;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6902 <= _4905;
        else
            if (_6901)
                _6902 <= _6816;
    end
    assign _6894 = _6826 == _5851;
    assign _6895 = _6823 & _6894;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6896 <= _4905;
        else
            if (_6895)
                _6896 <= _6816;
    end
    assign _6888 = _6826 == _5845;
    assign _6889 = _6823 & _6888;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6890 <= _4905;
        else
            if (_6889)
                _6890 <= _6816;
    end
    assign _6882 = _6826 == _5839;
    assign _6883 = _6823 & _6882;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6884 <= _4905;
        else
            if (_6883)
                _6884 <= _6816;
    end
    assign _6876 = _6826 == _5833;
    assign _6877 = _6823 & _6876;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6878 <= _4905;
        else
            if (_6877)
                _6878 <= _6816;
    end
    assign _6870 = _6826 == _5827;
    assign _6871 = _6823 & _6870;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6872 <= _4905;
        else
            if (_6871)
                _6872 <= _6816;
    end
    assign _6864 = _6826 == _5821;
    assign _6865 = _6823 & _6864;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6866 <= _4905;
        else
            if (_6865)
                _6866 <= _6816;
    end
    assign _6858 = _6826 == _5815;
    assign _6859 = _6823 & _6858;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6860 <= _4905;
        else
            if (_6859)
                _6860 <= _6816;
    end
    assign _6852 = _6826 == _5809;
    assign _6853 = _6823 & _6852;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6854 <= _4905;
        else
            if (_6853)
                _6854 <= _6816;
    end
    assign _6846 = _6826 == _5803;
    assign _6847 = _6823 & _6846;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6848 <= _4905;
        else
            if (_6847)
                _6848 <= _6816;
    end
    assign _6840 = _6826 == _5797;
    assign _6841 = _6823 & _6840;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6842 <= _4905;
        else
            if (_6841)
                _6842 <= _6816;
    end
    assign _6834 = _6826 == _3754;
    assign _6835 = _6823 & _6834;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6836 <= _4905;
        else
            if (_6835)
                _6836 <= _6816;
    end
    assign _8058 = _6826 + _3754;
    assign _8059 = _6823 ? _8058 : _6826;
    assign _345 = _8059;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6826 <= _3494;
        else
            _6826 <= _345;
    end
    assign _6828 = _6826 == _3494;
    assign _6829 = _6823 & _6828;
    assign _8066 = _4053 & _4068;
    assign _8067 = _8066 ? g_byte : _8064;
    assign _8065 = _8061 ? g_byte : _8064;
    assign _8068 = _4072 ? _8067 : _8065;
    assign _346 = _8068;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8064 <= _2482;
        else
            _8064 <= _346;
    end
    assign _8434 = g_byte[7:1];
    assign _8435 = { _3987,
                     _8434 };
    assign _8432 = g_byte[6:0];
    assign _8433 = { _8432,
                     _3987 };
    assign _348 = host_lane1_lsb_first;
    assign _8436 = _348 ? _8435 : _8433;
    assign _8437 = _3417 ? _8436 : _8431;
    assign _8438 = _3408 ? _8437 : _8431;
    assign _8439 = _3401 ? _8438 : _8431;
    assign _8440 = _3996 ? _8431 : _8439;
    assign _3848 = _367[127:120];
    assign _3847 = _367[119:112];
    assign _3846 = _367[111:104];
    assign _3845 = _367[103:96];
    assign _3844 = _367[95:88];
    assign _3843 = _367[87:80];
    assign _3842 = _367[79:72];
    assign _3841 = _367[71:64];
    assign _3840 = _367[63:56];
    assign _3839 = _367[55:48];
    assign _3838 = _367[47:40];
    assign _3837 = _367[39:32];
    assign _3836 = _367[31:24];
    assign _3835 = _367[23:16];
    assign _3834 = _367[15:8];
    assign _8345 = _8214[0:0];
    assign _8346 = _8174 & _8345;
    assign _8344 = _8155[7:0];
    always @(posedge _674) begin
        if (_8346)
            _8347[_8147] <= _8344;
    end
    assign _8348 = _8347[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8351 <= _8348;
    end
    assign _8337 = _8214[1:1];
    assign _8338 = _8174 & _8337;
    assign _8336 = _8155[15:8];
    always @(posedge _674) begin
        if (_8338)
            _8339[_8147] <= _8336;
    end
    assign _8340 = _8339[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8343 <= _8340;
    end
    assign _8329 = _8214[2:2];
    assign _8330 = _8174 & _8329;
    assign _8328 = _8155[23:16];
    always @(posedge _674) begin
        if (_8330)
            _8331[_8147] <= _8328;
    end
    assign _8332 = _8331[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8335 <= _8332;
    end
    assign _8321 = _8214[3:3];
    assign _8322 = _8174 & _8321;
    assign _8320 = _8155[31:24];
    always @(posedge _674) begin
        if (_8322)
            _8323[_8147] <= _8320;
    end
    assign _8324 = _8323[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8327 <= _8324;
    end
    assign _8313 = _8214[4:4];
    assign _8314 = _8174 & _8313;
    assign _8312 = _8155[39:32];
    always @(posedge _674) begin
        if (_8314)
            _8315[_8147] <= _8312;
    end
    assign _8316 = _8315[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8319 <= _8316;
    end
    assign _8305 = _8214[5:5];
    assign _8306 = _8174 & _8305;
    assign _8304 = _8155[47:40];
    always @(posedge _674) begin
        if (_8306)
            _8307[_8147] <= _8304;
    end
    assign _8308 = _8307[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8311 <= _8308;
    end
    assign _8297 = _8214[6:6];
    assign _8298 = _8174 & _8297;
    assign _8296 = _8155[55:48];
    always @(posedge _674) begin
        if (_8298)
            _8299[_8147] <= _8296;
    end
    assign _8300 = _8299[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8303 <= _8300;
    end
    assign _8289 = _8214[7:7];
    assign _8290 = _8174 & _8289;
    assign _8288 = _8155[63:56];
    always @(posedge _674) begin
        if (_8290)
            _8291[_8147] <= _8288;
    end
    assign _8292 = _8291[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8295 <= _8292;
    end
    assign _8281 = _8214[8:8];
    assign _8282 = _8174 & _8281;
    assign _8280 = _8155[71:64];
    always @(posedge _674) begin
        if (_8282)
            _8283[_8147] <= _8280;
    end
    assign _8284 = _8283[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8287 <= _8284;
    end
    assign _8273 = _8214[9:9];
    assign _8274 = _8174 & _8273;
    assign _8272 = _8155[79:72];
    always @(posedge _674) begin
        if (_8274)
            _8275[_8147] <= _8272;
    end
    assign _8276 = _8275[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8279 <= _8276;
    end
    assign _8265 = _8214[10:10];
    assign _8266 = _8174 & _8265;
    assign _8264 = _8155[87:80];
    always @(posedge _674) begin
        if (_8266)
            _8267[_8147] <= _8264;
    end
    assign _8268 = _8267[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8271 <= _8268;
    end
    assign _8257 = _8214[11:11];
    assign _8258 = _8174 & _8257;
    assign _8256 = _8155[95:88];
    always @(posedge _674) begin
        if (_8258)
            _8259[_8147] <= _8256;
    end
    assign _8260 = _8259[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8263 <= _8260;
    end
    assign _8249 = _8214[12:12];
    assign _8250 = _8174 & _8249;
    assign _8248 = _8155[103:96];
    always @(posedge _674) begin
        if (_8250)
            _8251[_8147] <= _8248;
    end
    assign _8252 = _8251[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8255 <= _8252;
    end
    assign _8241 = _8214[13:13];
    assign _8242 = _8174 & _8241;
    assign _8240 = _8155[111:104];
    always @(posedge _674) begin
        if (_8242)
            _8243[_8147] <= _8240;
    end
    assign _8244 = _8243[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8247 <= _8244;
    end
    assign _8233 = _8214[14:14];
    assign _8234 = _8174 & _8233;
    assign _8232 = _8155[119:112];
    always @(posedge _674) begin
        if (_8234)
            _8235[_8147] <= _8232;
    end
    assign _8236 = _8235[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8239 <= _8236;
    end
    assign _8228 = ~ _8173;
    assign _8222 = f_pkt_g0 | f_pkt_g1;
    assign _8226 = _8222 | f_tb_rd;
    assign _8227 = _8226 | f_pkt_gh;
    assign _8229 = _8227 & _8228;
    assign _8221 = f_fetch_rd | f_sweeping;
    assign _8230 = _8221 | _8229;
    assign _8213 = _8205 & _8203;
    assign _8212 = _8205 & _8201;
    assign _8211 = _8205 & _8199;
    assign _8210 = _8205 & _8197;
    assign _8209 = _8205 & _8194;
    assign _8208 = _8205 & _8191;
    assign _8207 = _8205 & _8187;
    assign _8205 = ~ _8178;
    assign _8206 = _8205 & _8183;
    assign _8203 = _8196 & _8193;
    assign _8204 = _8178 & _8203;
    assign _8201 = _8196 & _8190;
    assign _8202 = _8178 & _8201;
    assign _8199 = _8196 & _8186;
    assign _8200 = _8178 & _8199;
    assign _8196 = ~ _8179;
    assign _8197 = _8196 & _8182;
    assign _8198 = _8178 & _8197;
    assign _8193 = _8189 & _8185;
    assign _8194 = _8179 & _8193;
    assign _8195 = _8178 & _8194;
    assign _8189 = ~ _8180;
    assign _8190 = _8189 & _8181;
    assign _8191 = _8179 & _8190;
    assign _8192 = _8178 & _8191;
    assign _8185 = ~ _8181;
    assign _8186 = _8180 & _8185;
    assign _8187 = _8179 & _8186;
    assign _8188 = _8178 & _8187;
    assign _8181 = _8177[0:0];
    assign _8180 = _8177[1:1];
    assign _8182 = _8180 & _8181;
    assign _8179 = _8177[2:2];
    assign _8183 = _8179 & _8182;
    assign _8176 = _366[3:0];
    assign _8175 = _8137[3:0];
    assign _8177 = f_store_we ? _8176 : _8175;
    assign _8178 = _8177[3:3];
    assign _8184 = _8178 & _8183;
    assign _8214 = { _8184,
                     _8188,
                     _8192,
                     _8195,
                     _8198,
                     _8200,
                     _8202,
                     _8204,
                     _8206,
                     _8207,
                     _8208,
                     _8209,
                     _8210,
                     _8211,
                     _8212,
                     _8213 };
    assign _8215 = _8214[15:15];
    assign _8172 = f_pkt_gh & _8171;
    assign _8158 = f_pkt_g1 & _3738;
    assign _8157 = f_pkt_g0 & _3698;
    assign _8159 = _8157 | _8158;
    assign _8160 = _8159 | f_tb_wr;
    assign _8173 = _8160 | _8172;
    assign _8174 = f_store_we | _8173;
    assign _8216 = _8174 & _8215;
    assign _350 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _8072 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _352 = _8072;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_pkt_wd0 <= _2482;
        else
            f_pkt_wd0 <= _352;
    end
    assign f_pkt_pd1 = g_byte;
    assign _8076 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _354 = _8076;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_pkt_wd1 <= _2482;
        else
            f_pkt_wd1 <= _354;
    end
    assign _8080 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _355 = _8080;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_w <= _2482;
        else
            f_tb_w <= _355;
    end
    assign _357 = host_pkt_wdata;
    assign _8088 = _8084 ? _357 : _8087;
    assign _358 = _8088;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8087 <= _2482;
        else
            _8087 <= _358;
    end
    assign _8148 = f_tb_wv ? f_tb_w : _8087;
    assign _8149 = f_pkt_g1 ? f_pkt_wd1 : _8148;
    assign _8150 = f_pkt_g0 ? f_pkt_wd0 : _8149;
    assign _8151 = f_store_we ? _350 : _8150;
    assign _8152 = { _8151,
                     _8151 };
    assign _8153 = { _8152,
                     _8152 };
    assign _8154 = { _8153,
                     _8153 };
    assign _8155 = { _8154,
                     _8154 };
    assign _8156 = _8155[127:120];
    always @(posedge _674) begin
        if (_8216)
            _8217[_8147] <= _8156;
    end
    assign _8145 = f_beat[0:0];
    assign _2665 = 7'b1000000;
    assign _8093 = _2665 < _362;
    assign _8091 = _362 == _4971;
    assign _8094 = _8091 | _8093;
    assign _8096 = _8094 ? _2665 : _362;
    assign _8089 = _462 & _3590;
    assign _8097 = _8089 ? _8096 : _2667;
    assign _359 = _8097;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2667 <= _2665;
        else
            _2667 <= _359;
    end
    assign _8102 = _2665 < _362;
    assign _8100 = _362 == _4971;
    assign _8103 = _8100 | _8102;
    assign _8105 = _8103 ? _2665 : _362;
    assign _8098 = _466 & _3590;
    assign _8106 = _8098 ? _8105 : _2651;
    assign _360 = _8106;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2651 <= _2665;
        else
            _2651 <= _360;
    end
    assign _4162 = f_slot ? _2667 : _2651;
    assign _4163 = _4161 + _4162;
    assign _362 = host_main_locs;
    assign _8107 = _464 & _3590;
    assign _8108 = _8107 ? _362 : _2674;
    assign _363 = _8108;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2674 <= _4971;
        else
            _2674 <= _363;
    end
    assign _4160 = f_slot ? _2674 : _4971;
    assign _4158 = { gnd,
                     x_v2 };
    assign _4161 = _4158 + _4160;
    assign _8143 = f_beat[1:1];
    assign _8144 = _8143 ? _4163 : _4161;
    assign _8146 = { _8144,
                     _8145 };
    assign _8111 = 13'b0000000000001;
    assign _8112 = f_sw_cnt + _8111;
    assign _8110 = _6539 ? _4908 : f_sw_cnt;
    assign _8113 = f_sweeping ? _8112 : _8110;
    assign _364 = _8113;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_sw_cnt <= _4908;
        else
            f_sw_cnt <= _364;
    end
    assign _8141 = f_sw_cnt[11:4];
    assign _366 = host_rec_waddr;
    assign _8139 = _366[11:4];
    assign _8138 = _8137[11:4];
    assign _8140 = f_store_we ? _8139 : _8138;
    assign _8142 = f_sweeping ? _8141 : _8140;
    assign _8147 = f_fetch_rd ? _8146 : _8142;
    assign _8218 = _8217[_8147];
    always @(posedge _674) begin
        if (_8230)
            _8231 <= _8218;
    end
    assign _8352 = { _8231,
                     _8239,
                     _8247,
                     _8255,
                     _8263,
                     _8271,
                     _8279,
                     _8287,
                     _8295,
                     _8303,
                     _8311,
                     _8319,
                     _8327,
                     _8335,
                     _8343,
                     _8351 };
    assign _367 = _8352;
    assign _3833 = _367[7:0];
    assign _8135 = f_pkt_addr0[11:0];
    assign _8353 = f_pkt_addr0[11:0];
    assign _8354 = f_pkt_acc0 ? _8353 : f_pkt_wa0;
    assign _368 = _8354;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_pkt_wa0 <= _4461;
        else
            f_pkt_wa0 <= _368;
    end
    assign _8136 = f_pkt_tx_req0 ? _8135 : f_pkt_wa0;
    assign _8129 = f_pkt_addr1[11:0];
    assign _8355 = f_pkt_addr1[11:0];
    assign _8356 = f_pkt_acc1 ? _8355 : f_pkt_wa1;
    assign _369 = _8356;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_pkt_wa1 <= _4461;
        else
            f_pkt_wa1 <= _369;
    end
    assign _8130 = f_pkt_tx_req1 ? _8129 : f_pkt_wa1;
    assign _8357 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _370 = _8357;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_wa <= _4461;
        else
            f_tb_wa <= _370;
    end
    assign _8124 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _8083 = ~ f_sweeping;
    assign _372 = host_pkt_addr;
    assign _4710 = { gnd,
                     _372 };
    assign _4711 = _4710 < _3629;
    assign _4712 = _374 & _4711;
    assign _374 = host_pkt_we;
    assign _8358 = _8084 ? _374 : _8171;
    assign _375 = _8358;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8171 <= _3489;
        else
            _8171 <= _375;
    end
    assign _8359 = ~ _8171;
    assign _8360 = f_pkt_gh & _8359;
    assign _376 = _8360;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3826 <= _3489;
        else
            _3826 <= _376;
    end
    assign _8163 = ~ f_tb_rv;
    assign _8161 = ~ f_tb_wv;
    assign _8162 = _3741 & _8161;
    assign _8164 = _8162 & _8163;
    assign f_pkt_gh = _8164 & f_pkt_host_v;
    assign _8367 = f_pkt_gh ? _3489 : f_pkt_host_v;
    assign _8369 = _8084 ? _3532 : _8367;
    assign _8371 = f_spec_we ? _3489 : _8369;
    assign _377 = _8371;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_pkt_host_v <= _3489;
        else
            f_pkt_host_v <= _377;
    end
    assign _8372 = f_pkt_host_v | _3826;
    assign _378 = _8372;
    assign _4713 = _378 | _4712;
    assign _4714 = _380 & _4713;
    assign _8081 = ~ _4714;
    assign _380 = host_pkt_req;
    assign _8082 = _380 & _8081;
    assign _8084 = _8082 & _8083;
    assign _8373 = _8084 ? _372 : _8120;
    assign _381 = _8373;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8120 <= _4461;
        else
            _8120 <= _381;
    end
    assign _8394 = f_tb_rd ? _3489 : f_tb_rv;
    assign _8396 = _7851 ? _3532 : _8394;
    assign _8398 = f_cmp_ptr ? _3489 : _8396;
    assign _8381 = f_cmp_ptr ? _3532 : f_tb_moved;
    assign _8383 = f_cmp_ask ? _3489 : _8381;
    assign _8385 = _3592 ? _3489 : _8383;
    assign _382 = _8385;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_moved <= _3489;
        else
            f_tb_moved <= _382;
    end
    assign _8378 = f_cmp_ptr | f_tb_moved;
    assign _8390 = f_cmp_run & _8389;
    assign f_cmp_fire = _8390;
    assign _8374 = f_cmp_fire & _2747;
    assign f_cmp_ask = _8374 & _8378;
    assign _8400 = f_cmp_ask ? _3532 : _8398;
    assign _8402 = _8392 ? _3489 : _8400;
    assign _8403 = _3592 ? _624 : _8402;
    assign _384 = _8403;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_rv <= _3489;
        else
            f_tb_rv <= _384;
    end
    assign _8418 = f_tb_wr ? _3489 : f_tb_wv;
    assign f_tb_wr = _3741 & f_tb_wv;
    assign _3636 = ~ f_tb_wv;
    assign _3743 = _3636 | f_tb_wr;
    assign _3620 = _386 < _5815;
    assign _3621 = ~ _3620;
    assign _3617 = _386 < _5821;
    assign _3618 = ~ _3617;
    assign _3614 = _386 < _5827;
    assign _3615 = ~ _3614;
    assign _3611 = _386 < _5833;
    assign _3612 = ~ _3611;
    assign _3608 = _386 < _5839;
    assign _3609 = ~ _3608;
    assign _3605 = _386 < _5845;
    assign _3606 = ~ _3605;
    assign _386 = host_tbl_size;
    assign _3602 = _386 < _5851;
    assign _3603 = ~ _3602;
    assign _3623 = { _3603,
                     _3606,
                     _3609,
                     _3612,
                     _3615,
                     _3618,
                     _3621,
                     _3750 };
    assign _3599 = 11'b00000000000;
    assign _8412 = f_tb_ptr[2:0];
    assign _8413 = { _8412,
                     f_cmp_res };
    assign _8406 = f_tb_ptr[2:0];
    assign _8407 = { _8406,
                     f_rx_sr };
    assign _8404 = 11'b00000000001;
    assign _8405 = f_tb_ptr + _8404;
    assign _8408 = f_tb_addr ? _8407 : _8405;
    assign _8410 = f_tb_home ? _3599 : _8408;
    assign _8411 = _7851 ? _8410 : f_tb_ptr;
    assign _8414 = f_cmp_ptr ? _8413 : _8411;
    assign _8416 = _3592 ? _3599 : _8414;
    assign _387 = _8416;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_ptr <= _3599;
        else
            f_tb_ptr <= _387;
    end
    assign _3624 = f_tb_ptr & _3623;
    assign _3625 = { gnd,
                     _3624 };
    assign _389 = host_tbl_base;
    assign _3597 = { _389,
                     _3494 };
    assign f_tb_addr_now = _3597 | _3625;
    assign _3627 = { gnd,
                     f_tb_addr_now };
    assign _3630 = _3627 < _3629;
    assign _3631 = ~ _3630;
    assign _391 = host_tbl_ro;
    assign _3594 = ~ _391;
    assign _3593 = f_tb_store & _2747;
    assign _3595 = _3593 & _3594;
    assign _3632 = _3595 & _3631;
    assign f_tb_acc = _3632 & _3743;
    assign _8420 = f_tb_acc ? _3532 : _8418;
    assign _8422 = f_spec_we ? _3489 : _8420;
    assign _392 = _8422;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_wv <= _3489;
        else
            f_tb_wv <= _392;
    end
    assign _8117 = f_tb_wv | f_tb_rv;
    assign _8125 = _8117 ? _8124 : _8120;
    assign _8131 = f_pkt_g1 ? _8130 : _8125;
    assign _8137 = f_pkt_g0 ? _8136 : _8131;
    assign _8423 = _8137[3:0];
    assign _393 = _8423;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3832 <= _3494;
        else
            _3832 <= _393;
    end
    always @* begin
        case (_3832)
        0:
            _3849 = _3833;
        1:
            _3849 = _3834;
        2:
            _3849 = _3835;
        3:
            _3849 = _3836;
        4:
            _3849 = _3837;
        5:
            _3849 = _3838;
        6:
            _3849 = _3839;
        7:
            _3849 = _3840;
        8:
            _3849 = _3841;
        9:
            _3849 = _3842;
        10:
            _3849 = _3843;
        11:
            _3849 = _3844;
        12:
            _3849 = _3845;
        13:
            _3849 = _3846;
        14:
            _3849 = _3847;
        default:
            _3849 = _3848;
        endcase
    end
    assign _8427 = _3717 ? _3849 : _8426;
    assign _394 = _8427;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8426 <= _2482;
        else
            _8426 <= _394;
    end
    assign _395 = _8426;
    assign _7869 = ~ _530;
    assign _7870 = _514 & _7869;
    assign _7871 = _7870 ? _395 : _6922;
    assign _7873 = _3360 ? _4042 : _7871;
    assign _7874 = _3348 ? _7873 : g_byte;
    assign _8428 = g_data_left ? _7874 : g_byte;
    assign _8429 = _3327 ? g_byte : _8428;
    assign _8430 = _3451 ? _8429 : g_byte;
    assign _8431 = _3319 ? _8430 : g_byte;
    assign _8441 = _3400 ? _8440 : _8431;
    assign _396 = _8441;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_byte <= _2482;
        else
            g_byte <= _396;
    end
    assign _8512 = _4053 ? _8064 : g_byte;
    assign _8449 = _8448 ? f_eng_d : _8446;
    assign _8447 = _8443 ? f_eng_d : _8446;
    assign _8450 = _4115 ? _8449 : _8447;
    assign _8451 = _405 ? _8446 : _8450;
    assign _397 = _8451;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8446 <= _2482;
        else
            _8446 <= _397;
    end
    assign _6802 = f_rx_sr[0:0];
    assign _6804 = { _6802,
                     _4971 };
    assign _6800 = f_rx_sr[7:7];
    assign _6801 = { _4971,
                     _6800 };
    assign _6805 = f_rx_msb ? _6804 : _6801;
    assign _6795 = f_rx_sr[1:0];
    assign _6797 = { _6795,
                     _697 };
    assign _6793 = f_rx_sr[7:6];
    assign _6794 = { _697,
                     _6793 };
    assign _6798 = f_rx_msb ? _6797 : _6794;
    assign _6788 = f_rx_sr[2:0];
    assign _6790 = { _6788,
                     _4842 };
    assign _6786 = f_rx_sr[7:5];
    assign _6787 = { _4842,
                     _6786 };
    assign _6791 = f_rx_msb ? _6790 : _6787;
    assign _6781 = f_rx_sr[3:0];
    assign _6783 = { _6781,
                     _3494 };
    assign _6779 = f_rx_sr[7:4];
    assign _6780 = { _3494,
                     _6779 };
    assign _6784 = f_rx_msb ? _6783 : _6780;
    assign _6774 = f_rx_sr[4:0];
    assign _6776 = { _6774,
                     _3523 };
    assign _6772 = f_rx_sr[7:3];
    assign _6773 = { _3523,
                     _6772 };
    assign _6777 = f_rx_msb ? _6776 : _6773;
    assign _6767 = f_rx_sr[5:0];
    assign _6769 = { _6767,
                     _3580 };
    assign _6765 = f_rx_sr[7:2];
    assign _6766 = { _3580,
                     _6765 };
    assign _6770 = f_rx_msb ? _6769 : _6766;
    assign _6760 = f_rx_sr[6:0];
    assign _6762 = { _6760,
                     _3489 };
    assign _6758 = f_rx_sr[7:1];
    assign _6759 = { _3489,
                     _6758 };
    assign _6763 = f_rx_msb ? _6762 : _6759;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8466 <= _3489;
        else
            _8466 <= x_o15;
    end
    assign _8455 = f_a_rx_op == _3556;
    assign _8457 = _8455 ? _3532 : f_rx_msb;
    assign _8453 = f_a_rx_op == _2544;
    assign _8459 = _8453 ? _3489 : _8457;
    assign _8460 = f_act_en ? _8459 : f_rx_msb;
    assign _398 = _8460;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o15 <= _3489;
        else
            x_o15 <= _398;
    end
    assign _8467 = _679 ? _8466 : x_o15;
    assign f_rx_msb = _8467;
    assign _6756 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _6754 = f_rx_n[2:0];
    assign _6755 = _3523 - _6754;
    always @* begin
        case (_6755)
        0:
            _6806 = _6756;
        1:
            _6806 = _6763;
        2:
            _6806 = _6770;
        3:
            _6806 = _6777;
        4:
            _6806 = _6784;
        5:
            _6806 = _6791;
        6:
            _6806 = _6798;
        default:
            _6806 = _6805;
        endcase
    end
    assign _6807 = f_partial ? _6806 : f_rx_sr;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_eng_d <= _2482;
        else
            f_eng_d <= _6807;
    end
    assign _8448 = f_eng_wait & f_eng_push;
    assign _8507 = _8448 ? f_eng_wait : _3489;
    assign _8442 = ~ f_eng_wait;
    assign _8443 = _8442 & f_eng_push;
    assign _8505 = _8443 ? _3532 : f_eng_wait;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8494 <= _3494;
        else
            _8494 <= x_o14;
    end
    assign _8483 = _8481[3:0];
    assign _8479 = 5'b01000;
    assign _8478 = 5'b00100;
    assign _8477 = 5'b00010;
    always @* begin
        case (_7372)
        0:
            _8480 = _4844;
        1:
            _8480 = _8477;
        2:
            _8480 = _8478;
        default:
            _8480 = _8479;
        endcase
    end
    assign _8475 = { gnd,
                     f_rx_n };
    assign _8481 = _8475 + _8480;
    assign _8482 = _8479 < _8481;
    assign _8485 = _8482 ? _5833 : _8483;
    assign _8471 = f_a_rx_op == _2636;
    assign _8473 = _8471 ? _3494 : f_rx_n;
    assign _8469 = f_a_rx_op == _3556;
    assign _8486 = _8469 ? _8485 : _8473;
    assign _8468 = f_a_rx_op == _2544;
    assign _8487 = _8468 ? _8485 : _8486;
    assign _8488 = f_act_en ? _8487 : f_rx_n;
    assign _400 = _8488;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o14 <= _3494;
        else
            x_o14 <= _400;
    end
    assign _8495 = _679 ? _8494 : x_o14;
    assign f_rx_n = _8495;
    assign _2538 = f_rx_n == _3494;
    assign _2539 = ~ _2538;
    assign _2534 = f_w_rx_pin[0:0];
    assign _2533 = ~ f_entry_now;
    assign f_partial = _2533 & _2534;
    assign _2536 = ~ f_partial;
    assign _2540 = _2536 | _2539;
    assign _2531 = ~ f_tb_store;
    assign _2523 = f_a_rx_op == _2636;
    assign _2524 = f_act_en & _2523;
    assign _2532 = _2524 & _2531;
    assign _2541 = _2532 & _2540;
    assign _4105 = _2541 & _1168;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_eng_push <= _3489;
        else
            f_eng_push <= _4105;
    end
    assign _4114 = f_eng_wait | f_eng_push;
    assign _4111 = _4053 | _4068;
    assign _4112 = ~ _4111;
    assign _4110 = ~ _4021;
    assign _4113 = _4110 & _4112;
    assign _4115 = _4113 & _4114;
    assign _8508 = _4115 ? _8507 : _8505;
    assign _1165 = _626[1:1];
    assign _1166 = _1165 ^ f_slot;
    assign _1167 = _679 & _1166;
    assign _1168 = ~ _1167;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8502 <= _3489;
        else
            _8502 <= _1168;
    end
    assign _403 = host_rx_commit;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8498 <= _3489;
        else
            _8498 <= f_viol_now;
    end
    assign _404 = _8498;
    assign _8499 = _404 & _403;
    assign _8503 = _8499 & _8502;
    assign _405 = _8503;
    assign _8510 = _405 ? _3489 : _8508;
    assign _406 = _8510;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_eng_wait <= _3489;
        else
            f_eng_wait <= _406;
    end
    assign _8511 = f_eng_wait ? _8446 : f_eng_d;
    assign _8513 = _4072 ? _8512 : _8511;
    assign _8514 = _4021 ? g_byte_0 : _8513;
    assign _407 = _8514;
    assign _408 = _407;
    assign _6815 = { gnd,
                     _408 };
    assign _410 = host_tx_data;
    assign _412 = host_tx_mark;
    assign _6814 = { _412,
                     _410 };
    assign _6816 = _535 ? _6815 : _6814;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6830 <= _4905;
        else
            if (_6829)
                _6830 <= _6816;
    end
    assign _8519 = _6813 + _3754;
    assign _8516 = ~ f_tx_empty;
    assign _4651 = ~ _530;
    assign _4652 = _514 & _4651;
    assign _4653 = ~ _4652;
    assign _4654 = _4650 & _4653;
    assign _4644 = ~ _600;
    assign _4645 = _602 & _4644;
    assign _4646 = ~ _4645;
    assign _4647 = _4643 & _4646;
    assign _4655 = _4647 | _4654;
    assign _1157 = _626[0:0];
    assign _1158 = _1157 ^ f_slot;
    assign _1159 = _679 & _1158;
    assign _1160 = ~ _1159;
    assign _4628 = ~ f_tb_load;
    assign _2496 = f_a_tx_op == _3556;
    assign _2491 = f_rec[20:19];
    assign f_a_tx_op = f_entry_now ? _2491 : _2490;
    assign _2494 = f_a_tx_op == _2544;
    assign _2497 = _2494 | _2496;
    assign _4627 = f_act_en & _2497;
    assign _4629 = _4627 & _4628;
    assign _4630 = _4629 & _1160;
    assign _8515 = _4630 | _4655;
    assign _413 = _8515;
    assign _8517 = _413 & _8516;
    assign _8520 = _8517 ? _8519 : _6813;
    assign _414 = _8520;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _6813 <= _3494;
        else
            _6813 <= _414;
    end
    always @* begin
        case (_6813)
        0:
            _6921 = _6830;
        1:
            _6921 = _6836;
        2:
            _6921 = _6842;
        3:
            _6921 = _6848;
        4:
            _6921 = _6854;
        5:
            _6921 = _6860;
        6:
            _6921 = _6866;
        7:
            _6921 = _6872;
        8:
            _6921 = _6878;
        9:
            _6921 = _6884;
        10:
            _6921 = _6890;
        11:
            _6921 = _6896;
        12:
            _6921 = _6902;
        13:
            _6921 = _6908;
        14:
            _6921 = _6914;
        default:
            _6921 = _6920;
        endcase
    end
    assign _6922 = _6921[7:0];
    assign _7982 = ~ _600;
    assign _7983 = _602 & _7982;
    assign _7984 = _7983 ? _344 : _6922;
    assign _7986 = _2994 ? _4042 : _7984;
    assign _8527 = g_byte_0[7:1];
    assign _8528 = { _3915,
                     _8527 };
    assign _8525 = g_byte_0[6:0];
    assign _8526 = { _8525,
                     _3915 };
    assign _8529 = _417 ? _8528 : _8526;
    assign _8530 = _3051 ? _8529 : _8524;
    assign _8531 = _3042 ? _8530 : _8524;
    assign _8532 = _3035 ? _8531 : _8524;
    assign _8533 = _3924 ? _8524 : _8532;
    assign _8521 = g_data_left_0 ? _7987 : g_byte_0;
    assign _8522 = _2961 ? g_byte_0 : _8521;
    assign _8523 = _3085 ? _8522 : g_byte_0;
    assign _8524 = _2953 ? _8523 : g_byte_0;
    assign _8534 = _3034 ? _8533 : _8524;
    assign _415 = _8534;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_byte_0 <= _2482;
        else
            g_byte_0 <= _415;
    end
    assign _7987 = _2982 ? _7986 : g_byte_0;
    assign _7988 = _7987[0:0];
    assign _7996 = { _7988,
                     _7989,
                     _7990,
                     _7991,
                     _7992,
                     _7993,
                     _7994,
                     _7995 };
    assign _417 = host_lane0_lsb_first;
    assign _7997 = _417 ? _7987 : _7996;
    assign _7998 = _7997[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _8006 = _7998;
        1:
            _8006 = _7999;
        2:
            _8006 = _8000;
        3:
            _8006 = _8001;
        4:
            _8006 = _8002;
        5:
            _8006 = _8003;
        6:
            _8006 = _8004;
        default:
            _8006 = _8005;
        endcase
    end
    assign _419 = host_lane0_crc_inv;
    assign _421 = host_lane0_init;
    assign _8570 = g_crc_0[30:0];
    assign _8572 = { _8570,
                     _3489 };
    assign _8563 = g_crc_0[31:31];
    assign _8564 = _3915 ^ _8563;
    assign _8566 = _8564 ? _423 : _4443;
    assign _8560 = g_crc_0[30:0];
    assign _8562 = { _8560,
                     _3489 };
    assign _8567 = _8562 ^ _8566;
    assign _8556 = g_cnt_0[5:0];
    assign _8557 = _8556 < _546;
    assign _8558 = ~ _8557;
    assign _8551 = g_cnt_0[15:6];
    assign _8553 = _8551 == _3410;
    assign _8554 = ~ _8553;
    assign _8550 = ~ _574;
    assign _8555 = _8550 | _8554;
    assign _8559 = _8555 | _8558;
    assign _8568 = _8559 ? _8567 : _8549;
    assign _8569 = _3042 ? _8568 : _8549;
    assign _8573 = _7270 ? _8572 : _8569;
    assign _8574 = _3035 ? _8573 : _8549;
    assign _8575 = _3924 ? _8549 : _8574;
    assign _423 = host_lane0_poly;
    assign _8541 = g_crc_0[31:31];
    assign _8542 = _8008 ^ _8541;
    assign _8544 = _8542 ? _423 : _4443;
    assign _8538 = g_crc_0[30:0];
    assign _8540 = { _8538,
                     _3489 };
    assign _8545 = _8540 ^ _8544;
    assign _8535 = g_crc_0[30:0];
    assign _8537 = { _8535,
                     _3489 };
    assign _8546 = g_data_left_0 ? _8545 : _8537;
    assign _8547 = _2961 ? g_crc_0 : _8546;
    assign _8548 = _3085 ? _8547 : g_crc_0;
    assign _8549 = _2953 ? _8548 : g_crc_0;
    assign _8576 = _3034 ? _8575 : _8549;
    assign _8577 = _3061 ? _421 : _8576;
    assign _8579 = _3875 ? _4443 : _8577;
    assign _424 = _8579;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_crc_0 <= _4443;
        else
            g_crc_0 <= _424;
    end
    assign _7274 = g_crc_0[31:31];
    assign _7275 = _7274 ^ _419;
    assign _8007 = g_data_left_0 ? _8006 : _7275;
    assign _8008 = _2961 ? _3921 : _8007;
    always @* begin
        case (_585)
        0:
            _8592 = _8008;
        1:
            _8592 = _8590;
        2:
            _8592 = _8591;
        default:
            _8592 = _8008;
        endcase
    end
    assign _8593 = _3085 ? _8592 : _3532;
    assign _8594 = _2953 ? _8593 : f_lane0_out;
    assign _2949 = f_strobes[7:7];
    assign _2948 = f_strobes[6:6];
    assign _2947 = f_strobes[5:5];
    assign _2946 = f_strobes[4:4];
    assign _2945 = f_strobes[3:3];
    assign _2944 = f_strobes[2:2];
    assign _2943 = f_strobes[1:1];
    assign _2942 = f_strobes[0:0];
    assign _426 = host_lane0_samp_dly;
    always @* begin
        case (_426)
        0:
            f_samp0 = _2942;
        1:
            f_samp0 = _2943;
        2:
            f_samp0 = _2944;
        3:
            f_samp0 = _2945;
        4:
            f_samp0 = _2946;
        5:
            f_samp0 = _2947;
        6:
            f_samp0 = _2948;
        default:
            f_samp0 = _2949;
        endcase
    end
    assign _2936 = ~ _2930;
    assign _2937 = _2933 & _2936;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2933 <= _3489;
        else
            _2933 <= _2930;
    end
    assign _2934 = ~ _2933;
    assign _2926 = _2771[7:7];
    assign _2925 = _2771[6:6];
    assign _2924 = _2771[5:5];
    assign _2923 = _2771[4:4];
    assign _2922 = _2771[3:3];
    assign _2921 = _2771[2:2];
    assign _2920 = _2771[1:1];
    assign _2919 = _2771[0:0];
    assign _428 = host_lane0_clk_pin;
    always @* begin
        case (_428)
        0:
            _2927 = _2919;
        1:
            _2927 = _2920;
        2:
            _2927 = _2921;
        3:
            _2927 = _2922;
        4:
            _2927 = _2923;
        5:
            _2927 = _2924;
        6:
            _2927 = _2925;
        default:
            _2927 = _2926;
        endcase
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2930 <= _3489;
        else
            _2930 <= _2927;
    end
    assign _2935 = _2930 & _2934;
    assign _430 = host_lane0_clk_edge;
    assign _2938 = _430 ? _2937 : _2935;
    assign _2951 = _2762 ? f_samp0 : _2938;
    assign _2915 = g_ph_0 == _2045;
    assign _2912 = ~ _2911;
    assign _2905 = ~ _2904;
    assign _2913 = _2905 & _2912;
    assign _2916 = _2913 & _2915;
    assign _2917 = _2802 ? vdd : _2916;
    assign _2799 = ~ _2798;
    assign _2918 = _2799 & _2917;
    assign _2952 = _2763 ? _2951 : _2918;
    assign _8586 = ~ _2952;
    assign _8583 = _585 == _3556;
    assign _8580 = ~ _600;
    assign _8581 = _2752 & _8580;
    assign _8584 = _8581 & _8583;
    assign _8585 = _8584 & _3033;
    assign _8587 = _8585 & _8586;
    assign _8595 = _8587 ? _7978 : _8594;
    assign _8597 = _3890 ? _3532 : _8595;
    assign _8599 = _3074 ? _3532 : _8597;
    assign _8601 = _3061 ? _3532 : _8599;
    assign _8603 = _3875 ? _3532 : _8601;
    assign _431 = _8603;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _431;
    end
    assign _3888 = _2783 == f_lane0_out;
    assign _3889 = ~ _3888;
    assign _3882 = _585 == _3556;
    assign _3883 = ~ _3882;
    assign _3879 = ~ _593;
    assign _433 = host_lane0_readback;
    assign _3876 = ~ _600;
    assign _3877 = _2752 & _3876;
    assign _3878 = _3877 & _433;
    assign _3880 = _3878 & _3879;
    assign _3884 = _3880 & _3883;
    assign _3885 = _3884 & _3033;
    assign _3890 = _3885 & _3889;
    assign _6510 = _3890 | _3074;
    assign _6511 = _6510 | _3061;
    assign _6512 = _6511 | _3875;
    assign _8606 = _6512 ? _3489 : _8604;
    assign _434 = _8606;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_ck_slot_0 <= _3489;
        else
            g_ck_slot_0 <= _434;
    end
    assign _6515 = ~ _593;
    assign _436 = host_lane0_ck_en;
    assign _6513 = ~ _600;
    assign _6514 = _6513 & _436;
    assign _6516 = _6514 & _6515;
    assign _6518 = _6516 & _2752;
    assign _6522 = _6518 & g_ck_slot_0;
    assign _6523 = _6522 & _3033;
    assign f_strobe0 = _6523 & _6524;
    assign _8607 = f_strobe0 | f_strobe1;
    assign _437 = _8607;
    assign _8661 = f_strobes[6:0];
    assign _8662 = { _8661,
                     _437 };
    assign _8655 = f_lane_cmd == _3510;
    assign _8650 = _626[3:3];
    assign _8651 = _8650 ^ f_slot;
    assign _8652 = _679 & _8651;
    assign _8653 = ~ _8652;
    assign _8656 = _8653 & _8655;
    assign _8657 = _8656 & _530;
    assign _8658 = _8657 & _522;
    assign _8646 = f_lane_cmd == _3521;
    assign _8641 = _626[2:2];
    assign _8642 = _8641 ^ f_slot;
    assign _8643 = _679 & _8642;
    assign _8644 = ~ _8643;
    assign _8647 = _8644 & _8646;
    assign _8648 = _8647 & _600;
    assign _8649 = _8648 & _591;
    assign _8659 = _8649 | _8658;
    assign _8632 = _626[3:3];
    assign _8633 = _8632 ^ f_slot;
    assign _8634 = _679 & _8633;
    assign _8635 = ~ _8634;
    assign _8636 = ~ _8635;
    assign _8637 = _596 | _8636;
    assign _8638 = _3867 & _8637;
    assign _8629 = f_lane_cmd == _3512;
    assign _8624 = _626[3:3];
    assign _8625 = _8624 ^ f_slot;
    assign _8626 = _679 & _8625;
    assign _8627 = ~ _8626;
    assign _8630 = _8627 & _8629;
    assign _8631 = _8630 | _3862;
    assign _8639 = _8631 | _8638;
    assign _8616 = _626[2:2];
    assign _8617 = _8616 ^ f_slot;
    assign _8618 = _679 & _8617;
    assign _8619 = ~ _8618;
    assign _8620 = ~ _8619;
    assign _8621 = _596 | _8620;
    assign _8622 = _3867 & _8621;
    assign _8613 = f_lane_cmd == _3512;
    assign _8608 = _626[2:2];
    assign _8609 = _8608 ^ f_slot;
    assign _8610 = _679 & _8609;
    assign _8611 = ~ _8610;
    assign _8614 = _8611 & _8613;
    assign _8615 = _8614 | _3862;
    assign _8623 = _8615 | _8622;
    assign _8640 = _8623 | _8639;
    assign _8660 = _8640 | _8659;
    assign _438 = _8660;
    assign _8664 = _438 ? _2482 : _8662;
    assign _439 = _8664;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_strobes <= _2482;
        else
            f_strobes <= _439;
    end
    assign _3308 = f_strobes[0:0];
    assign _441 = host_lane1_samp_dly;
    always @* begin
        case (_441)
        0:
            f_samp1 = _3308;
        1:
            f_samp1 = _3309;
        2:
            f_samp1 = _3310;
        3:
            f_samp1 = _3311;
        4:
            f_samp1 = _3312;
        5:
            f_samp1 = _3313;
        6:
            f_samp1 = _3314;
        default:
            f_samp1 = _3315;
        endcase
    end
    assign _3305 = ~ _3299;
    assign _3306 = _3302 & _3305;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3302 <= _3489;
        else
            _3302 <= _3299;
    end
    assign _3303 = ~ _3302;
    assign _3295 = _3143[7:7];
    assign _3294 = _3143[6:6];
    assign _3293 = _3143[5:5];
    assign _3292 = _3143[4:4];
    assign _3291 = _3143[3:3];
    assign _3290 = _3143[2:2];
    assign _3289 = _3143[1:1];
    assign _3288 = _3143[0:0];
    assign _443 = host_lane1_clk_pin;
    always @* begin
        case (_443)
        0:
            _3296 = _3288;
        1:
            _3296 = _3289;
        2:
            _3296 = _3290;
        3:
            _3296 = _3291;
        4:
            _3296 = _3292;
        5:
            _3296 = _3293;
        6:
            _3296 = _3294;
        default:
            _3296 = _3295;
        endcase
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3299 <= _3489;
        else
            _3299 <= _3296;
    end
    assign _3304 = _3299 & _3303;
    assign _445 = host_lane1_clk_edge;
    assign _3307 = _445 ? _3306 : _3304;
    assign _3317 = _3134 ? f_samp1 : _3307;
    assign _3284 = g_ph == _2045;
    assign _3281 = ~ _3280;
    assign _3274 = ~ _3273;
    assign _3282 = _3274 & _3281;
    assign _3285 = _3282 & _3284;
    assign _3286 = _3174 ? vdd : _3285;
    assign _3171 = ~ _3170;
    assign _3287 = _3171 & _3286;
    assign _3318 = _3135 ? _3317 : _3287;
    assign _3132 = ~ _530;
    assign _8947 = ~ _3732;
    assign _3730 = f_pkt_addr1 < _3629;
    assign _3731 = ~ _3730;
    assign _3725 = { gnd,
                     _3722 };
    assign _447 = host_pkt1_start;
    assign _3724 = { gnd,
                     _447 };
    assign f_pkt_addr1 = _3724 + _3725;
    assign _3727 = f_pkt_addr1[12:12];
    assign _3728 = ~ _3727;
    assign _449 = host_pkt1_len;
    assign _8682 = 12'b000000000001;
    assign _8683 = _3722 + _8682;
    assign _8680 = _3722 + _8682;
    assign _8678 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8681 = _8678 ? _8680 : _3722;
    assign _3734 = _514 & _530;
    assign _3738 = _3734 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _3738;
    assign _8666 = f_pkt_wr1 ? _3489 : f_pkt_wv1;
    assign _8668 = f_pkt_acc1 ? _3532 : _8666;
    assign _8670 = f_spec_we ? _3489 : _8668;
    assign _450 = _8670;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_pkt_wv1 <= _3489;
        else
            f_pkt_wv1 <= _450;
    end
    assign _4769 = ~ f_pkt_wv1;
    assign _4776 = _4769 | f_pkt_wr1;
    assign _4767 = _514 & _530;
    assign f_pkt_push1 = _3469 & _4767;
    assign _4777 = f_pkt_push1 & _4776;
    assign f_pkt_acc1 = _4777 & _3732;
    assign _8684 = f_pkt_acc1 ? _8683 : _8681;
    assign _8686 = _8677 ? _4461 : _8684;
    assign _451 = _8686;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3722 <= _4461;
        else
            _3722 <= _451;
    end
    assign _3723 = _3722 < _449;
    assign _3729 = _3723 & _3728;
    assign _3732 = _3729 & _3731;
    assign _3718 = ~ _3717;
    assign _3713 = ~ _3712;
    assign _3708 = _3126 | _3124;
    assign _8712 = _8677 ? _3532 : _3706;
    assign _8714 = _8710 ? _3489 : _8712;
    assign _452 = _8714;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3706 <= _3489;
        else
            _3706 <= _452;
    end
    assign _3702 = ~ _530;
    assign _3703 = _514 & _3702;
    assign _3707 = _3703 & _3706;
    assign _3709 = _3707 & _3708;
    assign _3714 = _3709 & _3713;
    assign _3719 = _3714 & _3718;
    assign f_pkt_tx_req1 = _3719 & _3732;
    assign _4773 = f_pkt_tx_req1 | _3738;
    assign _8734 = f_pkt_wr0 ? _3489 : f_pkt_wv0;
    assign _2656 = 8'b10000000;
    assign _8719 = _2656 < _454;
    assign _454 = host_spec_locs;
    assign _8717 = _454 == _2482;
    assign _8720 = _8717 | _8719;
    assign _8722 = _8720 ? _2656 : _454;
    assign _8715 = _468 & _3590;
    assign _8723 = _8715 ? _8722 : _2658;
    assign _455 = _8723;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2658 <= _2656;
        else
            _2658 <= _455;
    end
    assign _3629 = { _2658,
                     _4842 };
    assign _3690 = f_pkt_addr0 < _3629;
    assign _3691 = ~ _3690;
    assign _3685 = { gnd,
                     _3682 };
    assign _457 = host_pkt0_start;
    assign _3684 = { gnd,
                     _457 };
    assign f_pkt_addr0 = _3684 + _3685;
    assign _3687 = f_pkt_addr0[12:12];
    assign _3688 = ~ _3687;
    assign _459 = host_pkt0_len;
    assign _8729 = _3682 + _8682;
    assign _8726 = _3682 + _8682;
    assign _8724 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8727 = _8724 ? _8726 : _3682;
    assign _8730 = f_pkt_acc0 ? _8729 : _8727;
    assign _8732 = _8047 ? _4461 : _8730;
    assign _460 = _8732;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3682 <= _4461;
        else
            _3682 <= _460;
    end
    assign _3683 = _3682 < _459;
    assign _3689 = _3683 & _3688;
    assign _3692 = _3689 & _3691;
    assign _4784 = f_pkt_tx_req0 | _3698;
    assign f_pkt_g0 = _3661 & _4784;
    assign f_pkt_wr0 = f_pkt_g0 & _3698;
    assign _4783 = ~ f_pkt_wv0;
    assign _4787 = _4783 | f_pkt_wr0;
    assign _4781 = _602 & _600;
    assign f_pkt_push0 = _3103 & _4781;
    assign _4788 = f_pkt_push0 & _4787;
    assign f_pkt_acc0 = _4788 & _3692;
    assign _8736 = f_pkt_acc0 ? _3532 : _8734;
    assign _462 = host_main_b_we;
    assign _464 = host_base_b_we;
    assign _466 = host_main_locs_we;
    assign _8362 = _466 | _464;
    assign _8363 = _8362 | _462;
    assign _8364 = _8363 & _3590;
    assign _468 = host_spec_locs_we;
    assign _8361 = _468 & _3590;
    assign f_spec_we = _8361 | _8364;
    assign _8738 = f_spec_we ? _3489 : _8736;
    assign _469 = _8738;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_pkt_wv0 <= _3489;
        else
            f_pkt_wv0 <= _469;
    end
    assign _3694 = _602 & _600;
    assign _3698 = _3694 & f_pkt_wv0;
    assign _4770 = f_pkt_tx_req0 | _3698;
    assign _4771 = ~ _4770;
    assign _4772 = _3661 & _4771;
    assign f_pkt_g1 = _4772 & _4773;
    assign _8739 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8741 = _8677 ? _3489 : _8739;
    assign _8743 = _8710 ? _3489 : _8741;
    assign _470 = _8743;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3717 <= _3489;
        else
            _3717 <= _470;
    end
    assign _8940 = _3717 ? _3532 : _3712;
    assign _471 = _3712;
    assign _3359 = ~ _471;
    assign _3353 = _626[3:3];
    assign _3352 = _626[0:0];
    assign _3354 = _3352 ^ _3353;
    assign _3355 = _679 & _3354;
    assign _3356 = ~ _3355;
    assign _3357 = ~ _3356;
    assign _3358 = f_tx_empty | _3357;
    assign _3350 = ~ _530;
    assign _3351 = _514 & _3350;
    assign _3360 = _3351 ? _3359 : _3358;
    assign _4649 = ~ _3360;
    assign _8751 = g_bitpos + _3521;
    assign _8752 = _3417 ? _8751 : _8749;
    assign _8753 = _3408 ? _8752 : _8749;
    assign _8754 = _3401 ? _8753 : _8749;
    assign _8755 = _3996 ? _8749 : _8754;
    assign _8745 = g_bitpos + _3521;
    assign _8746 = g_data_left ? _8745 : g_bitpos;
    assign _8747 = _3327 ? g_bitpos : _8746;
    assign _8748 = _3451 ? _8747 : g_bitpos;
    assign _8749 = _3319 ? _8748 : g_bitpos;
    assign _8756 = _3400 ? _8755 : _8749;
    assign _8758 = _3427 ? _3523 : _8756;
    assign _472 = _8758;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_bitpos <= _3523;
        else
            g_bitpos <= _472;
    end
    assign _3347 = g_bitpos == _3523;
    assign _8774 = _8773 ? _8771 : g_lim;
    assign _8775 = g_len_cap ? _8774 : g_lim;
    assign _473 = _8775;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_lim <= _2482;
        else
            g_lim <= _473;
    end
    assign _3339 = { _2482,
                     g_lim };
    assign _475 = host_lane1_frame_bits;
    assign _8766 = g_sr[3:0];
    assign _477 = host_lane1_len_max;
    assign _8767 = _477 < _8766;
    assign _8768 = _8767 ? _477 : _8766;
    assign _8770 = { _3489,
                     _8768,
                     _3523 };
    assign _479 = host_lane1_skip;
    assign _8764 = { _3580,
                     _479 };
    assign _8771 = _8764 + _8770;
    assign _8772 = { _2482,
                     _8771 };
    assign _8773 = _8772 < _475;
    assign _8796 = _8773 ? _3532 : g_len_known;
    assign _481 = host_lane1_len_pos;
    assign _8782 = g_cnt[5:0];
    assign _8783 = _8782 == _481;
    assign _8778 = g_cnt[15:6];
    assign _8780 = _8778 == _3410;
    assign _8776 = ~ _507;
    assign _483 = host_lane1_len_en;
    assign _8777 = _483 & _8776;
    assign _8781 = _8777 & _8780;
    assign _8784 = _8781 & _8783;
    assign _8786 = _8784 ? _3532 : g_len_cap;
    assign _8787 = _3408 ? _8786 : g_len_cap;
    assign _8788 = _3401 ? _8787 : g_len_cap;
    assign _8789 = _3996 ? g_len_cap : _8788;
    assign _8790 = _3400 ? _8789 : g_len_cap;
    assign _8792 = g_len_cap ? _3489 : _8790;
    assign _8794 = _3427 ? _3489 : _8792;
    assign _484 = _8794;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_len_cap <= _3489;
        else
            g_len_cap <= _484;
    end
    assign _8797 = g_len_cap ? _8796 : g_len_known;
    assign _8799 = _3427 ? _3489 : _8797;
    assign _485 = _8799;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_len_known <= _3489;
        else
            g_len_known <= _485;
    end
    assign _3340 = g_len_known ? _3339 : _475;
    assign _8929 = g_cnt + _9669;
    assign _8930 = _3408 ? _8929 : _8927;
    assign _8931 = _3401 ? _8930 : _8927;
    assign _8932 = _3996 ? _8927 : _8931;
    assign _8923 = g_cnt + _9669;
    assign _8924 = g_data_left ? _8923 : g_cnt;
    assign _8925 = _3327 ? g_cnt : _8924;
    assign _487 = host_lane1_crc_width;
    assign _8914 = g_left - _7211;
    assign _7186 = ~ g_data_left;
    assign _489 = host_lane1_align;
    assign _8898 = _530 & _489;
    assign _491 = host_lane1_sync_mask;
    assign _493 = host_lane1_sync;
    assign _8801 = _524 == _2544;
    assign _8802 = _8801 ? _3155 : g_prev;
    assign _8803 = _3400 ? _8802 : g_prev;
    assign _8805 = _3427 ? _3532 : _8803;
    assign _494 = _8805;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_prev <= vdd;
        else
            g_prev <= _494;
    end
    assign _3986 = _3155 == g_prev;
    assign _8807 = _8806 ? _3155 : _3982;
    assign _8808 = _3400 ? _3982 : _8807;
    assign _495 = _8808;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3982 <= _3489;
        else
            _3982 <= _495;
    end
    assign _3978 = ~ _3253;
    assign _3252 = ~ g_slip;
    assign _3247 = _3244[17:0];
    assign _3243 = 19'b0000000000000000000;
    assign _3241 = _3181 + _3183;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3244 <= _3243;
        else
            _3244 <= _3241;
    end
    assign _3245 = _3244[18:18];
    assign _3246 = ~ _3245;
    assign _3248 = { _3246,
                     _3247 };
    assign _3239 = _3231[17:0];
    assign _3237 = _3231[18:18];
    assign _3238 = ~ _3237;
    assign _3240 = { _3238,
                     _3239 };
    assign _3249 = _3240 < _3248;
    assign _3234 = _3231[17:0];
    assign _3229 = ~ _3209;
    assign _3228 = ~ _3227;
    assign _3230 = _3228 & _3229;
    assign _3224 = { gnd,
                     g_ph };
    assign _3217 = g_ph == _2045;
    assign _3218 = { _3217,
                     _3217 };
    assign _3219 = { _3218,
                     _3218 };
    assign _3220 = { _3219,
                     _3219 };
    assign _3221 = { _3220,
                     _3220 };
    assign _3222 = { _3221,
                     _3217 };
    assign _3215 = { gnd,
                     _3214 };
    assign _3223 = _3215 | _3222;
    assign _3208 = ~ _3207;
    assign _8877 = ~ g_hoff;
    assign _8874 = _3126 & _3162;
    assign _8875 = _8874 & _3164;
    assign _8876 = _8875 ? _3207 : g_hoff;
    assign _3276 = _3259 < g_ph;
    assign _3277 = ~ _3276;
    assign _3214 = g_ph - _9669;
    assign _8859 = g_ph + _9669;
    assign _8860 = _3280 ? _8859 : g_ph;
    assign _8861 = _3273 ? _3214 : _8860;
    assign _8863 = _3174 ? _2045 : _8861;
    assign _8864 = _3170 ? _3259 : _8863;
    assign _8866 = _8864 + _9669;
    assign _8842 = _8838 == _1983;
    assign _8834 = { gnd,
                     _503 };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8837 <= _1983;
        else
            _8837 <= _8834;
    end
    assign _8829 = 17'b00000000000000001;
    assign _8828 = { gnd,
                     _503 };
    assign _8830 = _8828 - _8829;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8833 <= _1983;
        else
            _8833 <= _8830;
    end
    assign _497 = host_lane1_div_frac;
    assign _8846 = { gnd,
                     _497 };
    assign _8848 = _8847[7:0];
    assign _8849 = _8844 ? _8848 : _8817;
    assign _8850 = _8814 ? _8849 : _8817;
    assign _8852 = _3427 ? _2482 : _8850;
    assign _498 = _8852;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _8817 <= _2482;
        else
            _8817 <= _498;
    end
    assign _8845 = { gnd,
                     _8817 };
    assign _8847 = _8845 + _8846;
    assign _8853 = _8847[8:8];
    assign _8854 = _8844 ? _8853 : g_extra;
    assign _8855 = _8814 ? _8854 : g_extra;
    assign _8857 = _3427 ? _3489 : _8855;
    assign _499 = _8857;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_extra <= _3489;
        else
            g_extra <= _499;
    end
    assign _8838 = g_extra ? _8837 : _8833;
    assign _8824 = { gnd,
                     g_ph };
    assign _8839 = _8824 == _8838;
    assign _3279 = _3253 & _3278;
    assign _3280 = _3279 & g_hoff;
    assign _8822 = ~ _3280;
    assign _3272 = ~ g_hoff;
    assign _3271 = _3253 & _3270;
    assign _3273 = _3271 & _3272;
    assign _8821 = ~ _3273;
    assign _8823 = _8821 & _8822;
    assign _8840 = _8823 & _8839;
    assign _3172 = ~ _3164;
    assign _3173 = _3126 | _3172;
    assign _3174 = _3162 & _3173;
    assign _8843 = _3174 ? _8842 : _8840;
    assign _8819 = ~ _3170;
    assign _8818 = ~ _3135;
    assign _8820 = _8818 & _8819;
    assign _8844 = _8820 & _8843;
    assign _8868 = _8844 ? _2045 : _8866;
    assign _8813 = ~ _3135;
    assign _8810 = _3126 & _3162;
    assign _8809 = _3124 | _1249;
    assign _8811 = _8809 | _8810;
    assign _8812 = _8811 | _3130;
    assign _8814 = _8812 & _8813;
    assign _8869 = _8814 ? _8868 : g_ph;
    assign _8871 = _3427 ? _2045 : _8869;
    assign _500 = _8871;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_ph <= _2045;
        else
            g_ph <= _500;
    end
    assign _3275 = g_ph < _3259;
    assign _3202 = _2825[7:7];
    assign _3201 = _2825[6:6];
    assign _3200 = _2825[5:5];
    assign _3199 = _2825[4:4];
    assign _3198 = _2825[3:3];
    assign _3197 = _2825[2:2];
    assign _3196 = _2825[1:1];
    assign _3195 = _2825[0:0];
    always @* begin
        case (_520)
        0:
            _3203 = _3195;
        1:
            _3203 = _3196;
        2:
            _3203 = _3197;
        3:
            _3203 = _3198;
        4:
            _3203 = _3199;
        5:
            _3203 = _3200;
        6:
            _3203 = _3201;
        default:
            _3203 = _3202;
        endcase
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3206 <= _3489;
        else
            _3206 <= _3203;
    end
    assign _3207 = _3206 == _3155;
    assign _3226 = ~ g_hoff;
    assign _3227 = _3226 & _3207;
    assign _3278 = _3227 ? _3277 : _3275;
    assign _3268 = _3231[17:0];
    assign _3266 = _3231[18:18];
    assign _3267 = ~ _3266;
    assign _3269 = { _3267,
                     _3268 };
    assign _3264 = _3261[17:0];
    assign _3255 = _503[15:1];
    assign _3256 = { _3489,
                     _3255 };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3259 <= _2045;
        else
            _3259 <= _3256;
    end
    assign _3261 = { gnd,
                     _3259,
                     _2544 };
    assign _3262 = _3261[18:18];
    assign _3263 = ~ _3262;
    assign _3265 = { _3263,
                     _3264 };
    assign _3270 = _3265 < _3269;
    assign _8872 = _3270 | _3278;
    assign _8873 = _3253 & _8872;
    assign _8878 = _8873 ? _8877 : _8876;
    assign _8879 = _3170 ? _3207 : _8878;
    assign _8881 = _3427 ? _3489 : _8879;
    assign _501 = _8881;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_hoff <= _3489;
        else
            g_hoff <= _501;
    end
    assign _3209 = g_hoff & _3208;
    assign _3225 = _3209 ? _3224 : _3223;
    assign _3231 = { _3225,
                     _3230,
                     vdd };
    assign _3232 = _3231[18:18];
    assign _3233 = ~ _3232;
    assign _3235 = { _3233,
                     _3234 };
    assign _3190 = _3187[17:0];
    assign _3183 = { _3523,
                     _503 };
    assign _503 = host_lane1_div_int;
    assign _3179 = _503[15:1];
    assign _3181 = { _3580,
                     _3179,
                     _3580 };
    assign _3184 = _3181 - _3183;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3187 <= _3243;
        else
            _3187 <= _3184;
    end
    assign _3188 = _3187[18:18];
    assign _3189 = ~ _3188;
    assign _3191 = { _3189,
                     _3190 };
    assign _3236 = _3191 < _3235;
    assign _3250 = _3236 & _3249;
    assign _1249 = g_mode == _2636;
    assign _3176 = _3124 | _1249;
    assign _3175 = _3162 & _3164;
    assign _3177 = _3175 & _3176;
    assign _3251 = _3177 & _3250;
    assign _3253 = _3251 & _3252;
    assign _8806 = _3253 | _3170;
    assign _8883 = _8806 ? _3532 : _3976;
    assign _8885 = _3400 ? _3489 : _8883;
    assign _8887 = _3427 ? _3489 : _8885;
    assign _504 = _8887;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3976 <= _3489;
        else
            _3976 <= _504;
    end
    assign _3972 = ~ _3135;
    assign _3973 = _3164 & _3972;
    assign _3977 = _3973 & _3976;
    assign _3979 = _3977 & _3978;
    assign _3983 = _3979 ? _3982 : _3155;
    assign _3971 = _524 == _2544;
    assign _3987 = _3971 ? _3986 : _3983;
    assign _8888 = _3401 ? _7155 : g_sr;
    assign _8889 = _3996 ? g_sr : _8888;
    assign _8890 = _3400 ? _8889 : g_sr;
    assign _8892 = _3427 ? _2045 : _8890;
    assign _505 = _8892;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_sr <= _2045;
        else
            g_sr <= _505;
    end
    assign _7154 = g_sr[14:0];
    assign _7155 = { _7154,
                     _3987 };
    assign _7156 = _7155 ^ _493;
    assign _7157 = _7156 & _491;
    assign _7159 = _7157 == _2045;
    assign _507 = host_lane1_crc_resid;
    assign _7149 = ~ _507;
    assign _7150 = _7149 | g_hunt;
    assign _7160 = _7150 & _7159;
    assign _8894 = _7160 ? _3489 : g_hunt;
    assign _8895 = _3401 ? _8894 : g_hunt;
    assign _8896 = _3996 ? g_hunt : _8895;
    assign _8897 = _3400 ? _8896 : g_hunt;
    assign _8899 = _3427 ? _8898 : _8897;
    assign _508 = _8899;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_hunt <= _3489;
        else
            g_hunt <= _508;
    end
    assign _7184 = ~ g_hunt;
    assign _7183 = _3400 & _3401;
    assign _7185 = _7183 & _7184;
    assign _7187 = _7185 & _7186;
    assign _7188 = _7187 & _3450;
    assign _8915 = _7188 ? _8914 : _8912;
    assign _3401 = ~ _3327;
    assign _8916 = _3401 ? _8915 : _8912;
    assign _8917 = _3996 ? _8912 : _8916;
    assign _8908 = g_left - _7211;
    assign _8909 = g_data_left ? g_left : _8908;
    assign _8910 = _3327 ? g_left : _8909;
    assign _8911 = _3451 ? _8910 : g_left;
    assign _8912 = _3319 ? _8911 : g_left;
    assign _8918 = _3400 ? _8917 : _8912;
    assign _8919 = _8906 ? _487 : _8918;
    assign _8921 = _3427 ? _697 : _8919;
    assign _509 = _8921;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_left <= _697;
        else
            g_left <= _509;
    end
    assign _3449 = g_left == _697;
    assign _3450 = ~ _3449;
    assign _3444 = _3327 | g_data_left;
    assign _3451 = _3444 | _3450;
    assign _8926 = _3451 ? _8925 : g_cnt;
    assign _8927 = _3319 ? _8926 : g_cnt;
    assign _8933 = _3400 ? _8932 : _8927;
    assign _8935 = _3427 ? _2045 : _8933;
    assign _510 = _8935;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_cnt <= _2045;
        else
            g_cnt <= _510;
    end
    assign g_data_left = g_cnt < _3340;
    assign _3328 = ~ _3327;
    assign _3342 = _3328 & g_data_left;
    assign _3348 = _3342 & _3347;
    assign _4648 = _3319 & _3348;
    assign _4650 = _4648 & _4649;
    assign _8936 = ~ _530;
    assign _8937 = _514 & _8936;
    assign _8938 = _8937 & _4650;
    assign _8942 = _8938 ? _3489 : _8940;
    assign _8676 = f_lane_cmd == _3510;
    assign _8671 = _626[3:3];
    assign _8672 = _8671 ^ f_slot;
    assign _8673 = _679 & _8672;
    assign _8674 = ~ _8673;
    assign _8677 = _8674 & _8676;
    assign _8944 = _8677 ? _3489 : _8942;
    assign _8702 = _626[3:3];
    assign _8703 = _8702 ^ f_slot;
    assign _8704 = _679 & _8703;
    assign _8705 = ~ _8704;
    assign _8706 = ~ _8705;
    assign _8707 = _596 | _8706;
    assign _8708 = _3867 & _8707;
    assign _8699 = f_lane_cmd == _3512;
    assign _8694 = _626[3:3];
    assign _8695 = _8694 ^ f_slot;
    assign _8696 = _679 & _8695;
    assign _8697 = ~ _8696;
    assign _8700 = _8697 & _8699;
    assign _8701 = _8700 | _3862;
    assign _8709 = _8701 | _8708;
    assign _8692 = f_lane_cmd == _2604;
    assign _8687 = _626[3:3];
    assign _8688 = _8687 ^ f_slot;
    assign _8689 = _679 & _8688;
    assign _8690 = ~ _8689;
    assign _8693 = _8690 & _8692;
    assign _8710 = _8693 | _8709;
    assign _8946 = _8710 ? _3489 : _8944;
    assign _511 = _8946;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3712 <= _3489;
        else
            _3712 <= _511;
    end
    assign _8948 = _3712 | _8947;
    assign _512 = _8948;
    assign _3127 = ~ _530;
    assign _514 = host_pkt1_en;
    assign _3128 = _514 & _3127;
    assign _3126 = g_mode == _2544;
    assign _3129 = _3126 & _3128;
    assign _3130 = _3129 & _512;
    assign _3131 = _3124 | _3130;
    assign _3133 = _3131 & _3132;
    assign _3319 = _3133 & _3318;
    assign _8966 = _3319 ? _8965 : g_run;
    assign _8984 = _3400 ? _8983 : _8966;
    assign _8986 = _3427 ? _3523 : _8984;
    assign _515 = _8986;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_run <= _3523;
        else
            g_run <= _515;
    end
    assign _3326 = g_run == _328;
    assign _517 = host_lane1_stuff;
    assign _3321 = _517 == _3580;
    assign _3322 = ~ _3321;
    assign _3327 = _3322 & _3326;
    assign _3996 = _3327 & _3995;
    assign _8999 = _3996 ? _8988 : _8998;
    assign _8988 = _3170 ? _3489 : g_slip;
    assign _9000 = _3400 ? _8999 : _8988;
    assign _9002 = _3427 ? _3489 : _9000;
    assign _518 = _9002;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_slip <= _3489;
        else
            g_slip <= _518;
    end
    assign _3164 = _524 == _3556;
    assign _3161 = ~ _3135;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3158 <= _3489;
        else
            _3158 <= _3155;
    end
    assign _3151 = _3143[7:7];
    assign _3150 = _3143[6:6];
    assign _3149 = _3143[5:5];
    assign _3148 = _3143[4:4];
    assign _3147 = _3143[3:3];
    assign _3146 = _3143[2:2];
    assign _3145 = _3143[1:1];
    assign _3141 = { f_wires,
                     _719 };
    assign _3142 = _3141 & _3138;
    assign _3136 = _626[3:3];
    assign _3137 = _679 & _3136;
    assign _3138 = _3137 ? _649 : _651;
    assign _3139 = ~ _3138;
    assign _3140 = _703 & _3139;
    assign _3143 = _3140 | _3142;
    assign _3144 = _3143[0:0];
    assign _520 = host_lane1_data_pin;
    always @* begin
        case (_520)
        0:
            _3152 = _3144;
        1:
            _3152 = _3145;
        2:
            _3152 = _3146;
        3:
            _3152 = _3147;
        4:
            _3152 = _3148;
        5:
            _3152 = _3149;
        6:
            _3152 = _3150;
        default:
            _3152 = _3151;
        endcase
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3155 <= _3489;
        else
            _3155 <= _3152;
    end
    assign _3159 = _3155 ^ _3158;
    assign _3160 = _530 & _3159;
    assign _3162 = _3160 & _3161;
    assign _3165 = _3162 & _3164;
    assign _3166 = _3165 & _3124;
    assign _3170 = _3166 & g_slip;
    assign _3374 = ~ _3170;
    assign _3398 = _3374 & _3397;
    assign _522 = host_lane1_samp_lane;
    assign _3134 = _530 & _522;
    assign _3135 = _526 | _3134;
    assign _3399 = _3135 ? _3317 : _3398;
    assign _524 = host_lane1_code;
    assign _3954 = _524 == _3556;
    assign _3955 = ~ _3954;
    assign _526 = host_lane1_clk_pin_en;
    assign _3951 = ~ _526;
    assign _528 = host_lane1_readback;
    assign _530 = host_lane1_dir;
    assign _3948 = ~ _530;
    assign _3949 = _3124 & _3948;
    assign _3950 = _3949 & _528;
    assign _3952 = _3950 & _3951;
    assign _3956 = _3952 & _3955;
    assign _3957 = _3956 & _3399;
    assign _3962 = _3957 & _3961;
    assign _9012 = _3962 ? _3580 : _9010;
    assign _9066 = _3400 ? _9065 : _9012;
    assign _3439 = f_lane_cmd == _2604;
    assign _3434 = _626[3:3];
    assign _3435 = _3434 ^ f_slot;
    assign _3436 = _679 & _3435;
    assign _3437 = ~ _3436;
    assign _3440 = _3437 & _3439;
    assign _9068 = _3440 ? _3580 : _9066;
    assign _8905 = f_lane_cmd == _2614;
    assign _8900 = _626[3:3];
    assign _8901 = _8900 ^ f_slot;
    assign _8902 = _679 & _8901;
    assign _8903 = ~ _8902;
    assign _8906 = _8903 & _8905;
    assign _9075 = _8906 ? _9074 : _9068;
    assign _3426 = f_lane_cmd == _3510;
    assign _3421 = _626[3:3];
    assign _3422 = _3421 ^ f_slot;
    assign _3423 = _679 & _3422;
    assign _3424 = ~ _3423;
    assign _3427 = _3424 & _3426;
    assign _9082 = _3427 ? _9081 : _9075;
    assign _3940 = _626[3:3];
    assign _3941 = _3940 ^ f_slot;
    assign _3942 = _679 & _3941;
    assign _3943 = ~ _3942;
    assign _3944 = ~ _3943;
    assign _3945 = _596 | _3944;
    assign _3946 = _3867 & _3945;
    assign _3937 = f_lane_cmd == _3512;
    assign _3932 = _626[3:3];
    assign _3933 = _3932 ^ f_slot;
    assign _3934 = _679 & _3933;
    assign _3935 = ~ _3934;
    assign _3938 = _3935 & _3937;
    assign _3939 = _3938 | _3862;
    assign _3947 = _3939 | _3946;
    assign _9084 = _3947 ? _3580 : _9082;
    assign _531 = _9084;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_mode <= _3580;
        else
            g_mode <= _531;
    end
    assign _3124 = g_mode == _3556;
    assign _3373 = _3124 & _530;
    assign _3400 = _3373 & _3399;
    assign _3402 = _3400 & _3401;
    assign _3407 = _3402 & _3406;
    assign _3408 = _3407 & g_data_left;
    assign _3417 = _3408 & _3416;
    assign g_rx_push = _3417 & _3419;
    assign _3430 = g_rx_push & _3429;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_push_r <= _3489;
        else
            g_push_r <= _3430;
    end
    assign _3469 = g_push_r | _3468;
    assign _4056 = _3469 & _4055;
    assign _4068 = _4056 & _4067;
    assign _8060 = ~ _4053;
    assign _8061 = _8060 & _4068;
    assign _9086 = _8061 ? _3532 : _4053;
    assign _9089 = _4072 ? _9088 : _9086;
    assign _532 = _9089;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _4053 <= _3489;
        else
            _4053 <= _532;
    end
    assign _4071 = _4053 | _4068;
    assign _4070 = ~ _4021;
    assign _4072 = _4070 & _4071;
    assign _4016 = _626[2:2];
    assign _4015 = _626[0:0];
    assign _4017 = _4015 ^ _4016;
    assign _4018 = _679 & _4017;
    assign _4019 = ~ _4018;
    assign _4011 = _626[2:2];
    assign _4010 = _626[1:1];
    assign _4012 = _4010 ^ _4011;
    assign _4013 = _679 & _4012;
    assign _4014 = ~ _4013;
    assign _4020 = _534 ? _4019 : _4014;
    assign _4007 = _602 & _600;
    assign _4008 = ~ _4007;
    assign _3098 = ~ g_rx_push_0;
    assign _3092 = g_bitpos_0 + _3521;
    assign _3087 = ~ _2961;
    assign g_tx_bit_0 = _2953 & _3085;
    assign _3088 = g_tx_bit_0 & _3087;
    assign _3089 = _3088 & g_data_left_0;
    assign _3090 = _3051 | _3089;
    assign _3093 = _3090 ? _3092 : g_bitpos_0;
    assign _3095 = _3093 == _3523;
    assign _3096 = ~ _3095;
    assign _3076 = ~ _554;
    assign _3075 = _3074 & _600;
    assign _3077 = _3075 & _3076;
    assign _3097 = _3077 & _3096;
    assign _3099 = _3097 & _3098;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3102 <= _3489;
        else
            _3102 <= _3099;
    end
    assign _3062 = _3061 & _554;
    assign _3063 = ~ _3062;
    assign _3053 = g_bitpos_0 == _2614;
    assign g_rx_push_0 = _3051 & _3053;
    assign _3064 = g_rx_push_0 & _3063;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_push_r_0 <= _3489;
        else
            g_push_r_0 <= _3064;
    end
    assign _3103 = g_push_r_0 | _3102;
    assign _4009 = _3103 & _4008;
    assign _4021 = _4009 & _4020;
    assign _7450 = _4021 | _4072;
    assign _534 = host_rx_to_tx;
    assign _7451 = _534 & _7450;
    assign _535 = _7451;
    assign _6821 = _535 | _6820;
    assign _6823 = _6821 & _6822;
    assign _9090 = _6823 ^ _8517;
    assign _9096 = _9090 ? _9095 : _536;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9099 <= _4842;
        else
            _9099 <= _9096;
    end
    assign _536 = _9099;
    assign f_tx_empty = _536 == _4842;
    assign _2992 = f_tx_empty | _2991;
    assign _2984 = ~ _600;
    assign _2985 = _602 & _2984;
    assign _2994 = _2985 ? _2993 : _2992;
    assign _4642 = ~ _2994;
    assign _9107 = g_bitpos_0 + _3521;
    assign _3047 = g_cnt_0[5:0];
    assign _3048 = _3047 < _544;
    assign _3049 = ~ _3048;
    assign _3043 = g_cnt_0[15:6];
    assign _3045 = _3043 == _3410;
    assign _3046 = ~ _3045;
    assign _3050 = _3046 | _3049;
    assign _3051 = _3042 & _3050;
    assign _9108 = _3051 ? _9107 : _9105;
    assign _9109 = _3042 ? _9108 : _9105;
    assign _9110 = _3035 ? _9109 : _9105;
    assign _9111 = _3924 ? _9105 : _9110;
    assign _9101 = g_bitpos_0 + _3521;
    assign _9102 = g_data_left_0 ? _9101 : g_bitpos_0;
    assign _9103 = _2961 ? g_bitpos_0 : _9102;
    assign _9104 = _3085 ? _9103 : g_bitpos_0;
    assign _9105 = _2953 ? _9104 : g_bitpos_0;
    assign _9112 = _3034 ? _9111 : _9105;
    assign _9114 = _3061 ? _3523 : _9112;
    assign _537 = _9114;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_bitpos_0 <= _3523;
        else
            g_bitpos_0 <= _537;
    end
    assign _2981 = g_bitpos_0 == _3523;
    assign _9130 = _9129 ? _9127 : g_lim_0;
    assign _9131 = g_len_cap_0 ? _9130 : g_lim_0;
    assign _538 = _9131;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_lim_0 <= _2482;
        else
            g_lim_0 <= _538;
    end
    assign _2973 = { _2482,
                     g_lim_0 };
    assign _540 = host_lane0_frame_bits;
    assign _9122 = g_sr_0[3:0];
    assign _542 = host_lane0_len_max;
    assign _9123 = _542 < _9122;
    assign _9124 = _9123 ? _542 : _9122;
    assign _9126 = { _3489,
                     _9124,
                     _3523 };
    assign _544 = host_lane0_skip;
    assign _9120 = { _3580,
                     _544 };
    assign _9127 = _9120 + _9126;
    assign _9128 = { _2482,
                     _9127 };
    assign _9129 = _9128 < _540;
    assign _9152 = _9129 ? _3532 : g_len_known_0;
    assign _546 = host_lane0_len_pos;
    assign _9138 = g_cnt_0[5:0];
    assign _9139 = _9138 == _546;
    assign _9134 = g_cnt_0[15:6];
    assign _9136 = _9134 == _3410;
    assign _9132 = ~ _574;
    assign _548 = host_lane0_len_en;
    assign _9133 = _548 & _9132;
    assign _9137 = _9133 & _9136;
    assign _9140 = _9137 & _9139;
    assign _9142 = _9140 ? _3532 : g_len_cap_0;
    assign _9143 = _3042 ? _9142 : g_len_cap_0;
    assign _9144 = _3035 ? _9143 : g_len_cap_0;
    assign _9145 = _3924 ? g_len_cap_0 : _9144;
    assign _9146 = _3034 ? _9145 : g_len_cap_0;
    assign _9148 = g_len_cap_0 ? _3489 : _9146;
    assign _9150 = _3061 ? _3489 : _9148;
    assign _549 = _9150;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_len_cap_0 <= _3489;
        else
            g_len_cap_0 <= _549;
    end
    assign _9153 = g_len_cap_0 ? _9152 : g_len_known_0;
    assign _9155 = _3061 ? _3489 : _9153;
    assign _550 = _9155;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_len_known_0 <= _3489;
        else
            g_len_known_0 <= _550;
    end
    assign _2974 = g_len_known_0 ? _2973 : _540;
    assign _9285 = g_cnt_0 + _9669;
    assign _3040 = ~ g_hunt_0;
    assign _3036 = _3034 & _3035;
    assign _3041 = _3036 & _3040;
    assign _3042 = _3041 & g_data_left_0;
    assign _9286 = _3042 ? _9285 : _9283;
    assign _9287 = _3035 ? _9286 : _9283;
    assign _9288 = _3924 ? _9283 : _9287;
    assign _9279 = g_cnt_0 + _9669;
    assign _9280 = g_data_left_0 ? _9279 : g_cnt_0;
    assign _9281 = _2961 ? g_cnt_0 : _9280;
    assign _552 = host_lane0_crc_width;
    assign _9270 = g_left_0 - _7211;
    assign _7268 = ~ g_data_left_0;
    assign _554 = host_lane0_align;
    assign _9254 = _600 & _554;
    assign _556 = host_lane0_sync_mask;
    assign _558 = host_lane0_sync;
    assign _9157 = _585 == _2544;
    assign _9158 = _9157 ? _2783 : g_prev_0;
    assign _9159 = _3034 ? _9158 : g_prev_0;
    assign _9161 = _3061 ? _3532 : _9159;
    assign _559 = _9161;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _559;
    end
    assign _3914 = _2783 == g_prev_0;
    assign _9163 = _9162 ? _2783 : _3910;
    assign _9164 = _3034 ? _3910 : _9163;
    assign _560 = _9164;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3910 <= _3489;
        else
            _3910 <= _560;
    end
    assign _3906 = ~ _2884;
    assign _2883 = ~ g_slip_0;
    assign _2878 = _2875[17:0];
    assign _2872 = _2809 + _2811;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2875 <= _3243;
        else
            _2875 <= _2872;
    end
    assign _2876 = _2875[18:18];
    assign _2877 = ~ _2876;
    assign _2879 = { _2877,
                     _2878 };
    assign _2870 = _2862[17:0];
    assign _2868 = _2862[18:18];
    assign _2869 = ~ _2868;
    assign _2871 = { _2869,
                     _2870 };
    assign _2880 = _2871 < _2879;
    assign _2865 = _2862[17:0];
    assign _2860 = ~ _2840;
    assign _2859 = ~ _2858;
    assign _2861 = _2859 & _2860;
    assign _2855 = { gnd,
                     g_ph_0 };
    assign _2848 = g_ph_0 == _2045;
    assign _2849 = { _2848,
                     _2848 };
    assign _2850 = { _2849,
                     _2849 };
    assign _2851 = { _2850,
                     _2850 };
    assign _2852 = { _2851,
                     _2851 };
    assign _2853 = { _2852,
                     _2848 };
    assign _2846 = { gnd,
                     _2845 };
    assign _2854 = _2846 | _2853;
    assign _2839 = ~ _2838;
    assign _9233 = ~ g_hoff_0;
    assign _9230 = _2754 & _2790;
    assign _9231 = _9230 & _2792;
    assign _9232 = _9231 ? _2838 : g_hoff_0;
    assign _2907 = _2890 < g_ph_0;
    assign _2908 = ~ _2907;
    assign _2845 = g_ph_0 - _9669;
    assign _9215 = g_ph_0 + _9669;
    assign _9216 = _2911 ? _9215 : g_ph_0;
    assign _9217 = _2904 ? _2845 : _9216;
    assign _9219 = _2802 ? _2045 : _9217;
    assign _9220 = _2798 ? _2890 : _9219;
    assign _9222 = _9220 + _9669;
    assign _9198 = _9194 == _1983;
    assign _9190 = { gnd,
                     _570 };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9193 <= _1983;
        else
            _9193 <= _9190;
    end
    assign _9184 = { gnd,
                     _570 };
    assign _9186 = _9184 - _8829;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9189 <= _1983;
        else
            _9189 <= _9186;
    end
    assign _562 = host_lane0_div_frac;
    assign _9202 = { gnd,
                     _562 };
    assign _9204 = _9203[7:0];
    assign _9205 = _9200 ? _9204 : _9173;
    assign _9206 = _9170 ? _9205 : _9173;
    assign _9208 = _3061 ? _2482 : _9206;
    assign _563 = _9208;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9173 <= _2482;
        else
            _9173 <= _563;
    end
    assign _9201 = { gnd,
                     _9173 };
    assign _9203 = _9201 + _9202;
    assign _9209 = _9203[8:8];
    assign _9210 = _9200 ? _9209 : g_extra_0;
    assign _9211 = _9170 ? _9210 : g_extra_0;
    assign _9213 = _3061 ? _3489 : _9211;
    assign _564 = _9213;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_extra_0 <= _3489;
        else
            g_extra_0 <= _564;
    end
    assign _9194 = g_extra_0 ? _9193 : _9189;
    assign _9180 = { gnd,
                     g_ph_0 };
    assign _9195 = _9180 == _9194;
    assign _2910 = _2884 & _2909;
    assign _2911 = _2910 & g_hoff_0;
    assign _9178 = ~ _2911;
    assign _2903 = ~ g_hoff_0;
    assign _2902 = _2884 & _2901;
    assign _2904 = _2902 & _2903;
    assign _9177 = ~ _2904;
    assign _9179 = _9177 & _9178;
    assign _9196 = _9179 & _9195;
    assign _2800 = ~ _2792;
    assign _2801 = _2754 | _2800;
    assign _2802 = _2790 & _2801;
    assign _9199 = _2802 ? _9198 : _9196;
    assign _9175 = ~ _2798;
    assign _9174 = ~ _2763;
    assign _9176 = _9174 & _9175;
    assign _9200 = _9176 & _9199;
    assign _9224 = _9200 ? _2045 : _9222;
    assign _9169 = ~ _2763;
    assign _9166 = _2754 & _2790;
    assign _9165 = _2752 | _1215;
    assign _9167 = _9165 | _9166;
    assign _9168 = _9167 | _2758;
    assign _9170 = _9168 & _9169;
    assign _9225 = _9170 ? _9224 : g_ph_0;
    assign _9227 = _3061 ? _2045 : _9225;
    assign _565 = _9227;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_ph_0 <= _2045;
        else
            g_ph_0 <= _565;
    end
    assign _2906 = g_ph_0 < _2890;
    assign _2833 = _2825[7:7];
    assign _2832 = _2825[6:6];
    assign _2831 = _2825[5:5];
    assign _2830 = _2825[4:4];
    assign _2829 = _2825[3:3];
    assign _2828 = _2825[2:2];
    assign _2827 = _2825[1:1];
    assign _567 = pins_hn;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2825 <= _2482;
        else
            _2825 <= _567;
    end
    assign _2826 = _2825[0:0];
    always @* begin
        case (_589)
        0:
            _2834 = _2826;
        1:
            _2834 = _2827;
        2:
            _2834 = _2828;
        3:
            _2834 = _2829;
        4:
            _2834 = _2830;
        5:
            _2834 = _2831;
        6:
            _2834 = _2832;
        default:
            _2834 = _2833;
        endcase
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2837 <= _3489;
        else
            _2837 <= _2834;
    end
    assign _2838 = _2837 == _2783;
    assign _2857 = ~ g_hoff_0;
    assign _2858 = _2857 & _2838;
    assign _2909 = _2858 ? _2908 : _2906;
    assign _2899 = _2862[17:0];
    assign _2897 = _2862[18:18];
    assign _2898 = ~ _2897;
    assign _2900 = { _2898,
                     _2899 };
    assign _2895 = _2892[17:0];
    assign _2886 = _570[15:1];
    assign _2887 = { _3489,
                     _2886 };
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2890 <= _2045;
        else
            _2890 <= _2887;
    end
    assign _2892 = { gnd,
                     _2890,
                     _2544 };
    assign _2893 = _2892[18:18];
    assign _2894 = ~ _2893;
    assign _2896 = { _2894,
                     _2895 };
    assign _2901 = _2896 < _2900;
    assign _9228 = _2901 | _2909;
    assign _9229 = _2884 & _9228;
    assign _9234 = _9229 ? _9233 : _9232;
    assign _9235 = _2798 ? _2838 : _9234;
    assign _9237 = _3061 ? _3489 : _9235;
    assign _568 = _9237;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_hoff_0 <= _3489;
        else
            g_hoff_0 <= _568;
    end
    assign _2840 = g_hoff_0 & _2839;
    assign _2856 = _2840 ? _2855 : _2854;
    assign _2862 = { _2856,
                     _2861,
                     vdd };
    assign _2863 = _2862[18:18];
    assign _2864 = ~ _2863;
    assign _2866 = { _2864,
                     _2865 };
    assign _2818 = _2815[17:0];
    assign _2811 = { _3523,
                     _570 };
    assign _570 = host_lane0_div_int;
    assign _2807 = _570[15:1];
    assign _2809 = { _3580,
                     _2807,
                     _3580 };
    assign _2812 = _2809 - _2811;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2815 <= _3243;
        else
            _2815 <= _2812;
    end
    assign _2816 = _2815[18:18];
    assign _2817 = ~ _2816;
    assign _2819 = { _2817,
                     _2818 };
    assign _2867 = _2819 < _2866;
    assign _2881 = _2867 & _2880;
    assign _1215 = g_mode_0 == _2636;
    assign _2804 = _2752 | _1215;
    assign _2803 = _2790 & _2792;
    assign _2805 = _2803 & _2804;
    assign _2882 = _2805 & _2881;
    assign _2884 = _2882 & _2883;
    assign _9162 = _2884 | _2798;
    assign _9239 = _9162 ? _3532 : _3904;
    assign _9241 = _3034 ? _3489 : _9239;
    assign _9243 = _3061 ? _3489 : _9241;
    assign _571 = _9243;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3904 <= _3489;
        else
            _3904 <= _571;
    end
    assign _3900 = ~ _2763;
    assign _3901 = _2792 & _3900;
    assign _3905 = _3901 & _3904;
    assign _3907 = _3905 & _3906;
    assign _3911 = _3907 ? _3910 : _2783;
    assign _3899 = _585 == _2544;
    assign _3915 = _3899 ? _3914 : _3911;
    assign _9244 = _3035 ? _7247 : g_sr_0;
    assign _9245 = _3924 ? g_sr_0 : _9244;
    assign _9246 = _3034 ? _9245 : g_sr_0;
    assign _9248 = _3061 ? _2045 : _9246;
    assign _572 = _9248;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_sr_0 <= _2045;
        else
            g_sr_0 <= _572;
    end
    assign _7246 = g_sr_0[14:0];
    assign _7247 = { _7246,
                     _3915 };
    assign _7248 = _7247 ^ _558;
    assign _7249 = _7248 & _556;
    assign _7251 = _7249 == _2045;
    assign _574 = host_lane0_crc_resid;
    assign _7241 = ~ _574;
    assign _7242 = _7241 | g_hunt_0;
    assign _7252 = _7242 & _7251;
    assign _9250 = _7252 ? _3489 : g_hunt_0;
    assign _9251 = _3035 ? _9250 : g_hunt_0;
    assign _9252 = _3924 ? g_hunt_0 : _9251;
    assign _9253 = _3034 ? _9252 : g_hunt_0;
    assign _9255 = _3061 ? _9254 : _9253;
    assign _575 = _9255;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_hunt_0 <= _3489;
        else
            g_hunt_0 <= _575;
    end
    assign _7266 = ~ g_hunt_0;
    assign _7265 = _3034 & _3035;
    assign _7267 = _7265 & _7266;
    assign _7269 = _7267 & _7268;
    assign _7270 = _7269 & _3084;
    assign _9271 = _7270 ? _9270 : _9268;
    assign _3035 = ~ _2961;
    assign _9272 = _3035 ? _9271 : _9268;
    assign _9273 = _3924 ? _9268 : _9272;
    assign _9264 = g_left_0 - _7211;
    assign _9265 = g_data_left_0 ? g_left_0 : _9264;
    assign _9266 = _2961 ? g_left_0 : _9265;
    assign _9267 = _3085 ? _9266 : g_left_0;
    assign _9268 = _2953 ? _9267 : g_left_0;
    assign _9274 = _3034 ? _9273 : _9268;
    assign _9275 = _9262 ? _552 : _9274;
    assign _9277 = _3061 ? _697 : _9275;
    assign _576 = _9277;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_left_0 <= _697;
        else
            g_left_0 <= _576;
    end
    assign _3083 = g_left_0 == _697;
    assign _3084 = ~ _3083;
    assign _3078 = _2961 | g_data_left_0;
    assign _3085 = _3078 | _3084;
    assign _9282 = _3085 ? _9281 : g_cnt_0;
    assign _9283 = _2953 ? _9282 : g_cnt_0;
    assign _9289 = _3034 ? _9288 : _9283;
    assign _9291 = _3061 ? _2045 : _9289;
    assign _577 = _9291;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_cnt_0 <= _2045;
        else
            g_cnt_0 <= _577;
    end
    assign g_data_left_0 = g_cnt_0 < _2974;
    assign _2962 = ~ _2961;
    assign _2976 = _2962 & g_data_left_0;
    assign _2982 = _2976 & _2981;
    assign _4641 = _2953 & _2982;
    assign _4643 = _4641 & _4642;
    assign _9292 = ~ _600;
    assign _9293 = _602 & _9292;
    assign _9294 = _9293 & _4643;
    assign _9298 = _9294 ? _3489 : _9296;
    assign _9300 = _8047 ? _3489 : _9298;
    assign _9302 = _8040 ? _3489 : _9300;
    assign _578 = _9302;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3672 <= _3489;
        else
            _3672 <= _578;
    end
    assign _9304 = _3672 | _9303;
    assign _579 = _9304;
    assign _2755 = ~ _600;
    assign _2756 = _602 & _2755;
    assign _2757 = _2754 & _2756;
    assign _2758 = _2757 & _579;
    assign _2759 = _2752 | _2758;
    assign _2761 = _2759 & _2760;
    assign _2953 = _2761 & _2952;
    assign _9322 = _2953 ? _9321 : g_run_0;
    assign _9340 = _3034 ? _9339 : _9322;
    assign _9342 = _3061 ? _3523 : _9340;
    assign _580 = _9342;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_run_0 <= _3523;
        else
            g_run_0 <= _580;
    end
    assign _2960 = g_run_0 == _321;
    assign _582 = host_lane0_stuff;
    assign _2955 = _582 == _3580;
    assign _2956 = ~ _2955;
    assign _2961 = _2956 & _2960;
    assign _3924 = _2961 & _3923;
    assign _9355 = _3924 ? _9344 : _9354;
    assign _9344 = _2798 ? _3489 : g_slip_0;
    assign _9356 = _3034 ? _9355 : _9344;
    assign _9358 = _3061 ? _3489 : _9356;
    assign _583 = _9358;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_slip_0 <= _3489;
        else
            g_slip_0 <= _583;
    end
    assign _585 = host_lane0_code;
    assign _2792 = _585 == _3556;
    assign _2789 = ~ _2763;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2786 <= _3489;
        else
            _2786 <= _2783;
    end
    assign _2779 = _2771[7:7];
    assign _2778 = _2771[6:6];
    assign _2777 = _2771[5:5];
    assign _2776 = _2771[4:4];
    assign _2775 = _2771[3:3];
    assign _2774 = _2771[2:2];
    assign _2773 = _2771[1:1];
    assign _587 = ui_in;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _719 <= _4842;
        else
            _719 <= _587;
    end
    assign _2769 = { f_wires,
                     _719 };
    assign _2770 = _2769 & _2766;
    assign _2764 = _626[2:2];
    assign _2765 = _679 & _2764;
    assign _2766 = _2765 ? _649 : _651;
    assign _2767 = ~ _2766;
    assign _2768 = _703 & _2767;
    assign _2771 = _2768 | _2770;
    assign _2772 = _2771[0:0];
    assign _589 = host_lane0_data_pin;
    always @* begin
        case (_589)
        0:
            _2780 = _2772;
        1:
            _2780 = _2773;
        2:
            _2780 = _2774;
        3:
            _2780 = _2775;
        4:
            _2780 = _2776;
        5:
            _2780 = _2777;
        6:
            _2780 = _2778;
        default:
            _2780 = _2779;
        endcase
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _2783 <= _3489;
        else
            _2783 <= _2780;
    end
    assign _2787 = _2783 ^ _2786;
    assign _2788 = _600 & _2787;
    assign _2790 = _2788 & _2789;
    assign _2793 = _2790 & _2792;
    assign _2794 = _2793 & _2752;
    assign _2798 = _2794 & g_slip_0;
    assign _3008 = ~ _2798;
    assign _3032 = _3008 & _3031;
    assign _591 = host_lane0_samp_lane;
    assign _2762 = _600 & _591;
    assign _593 = host_lane0_clk_pin_en;
    assign _2763 = _593 | _2762;
    assign _3033 = _2763 ? _2951 : _3032;
    assign _2752 = g_mode_0 == _3556;
    assign _3007 = _2752 & _600;
    assign _3034 = _3007 & _3033;
    assign _9422 = _3034 ? _9421 : _9368;
    assign _3073 = f_lane_cmd == _3518;
    assign _3068 = _626[2:2];
    assign _3069 = _3068 ^ f_slot;
    assign _3070 = _679 & _3069;
    assign _3071 = ~ _3070;
    assign _3074 = _3071 & _3073;
    assign _9424 = _3074 ? _3580 : _9422;
    assign _9261 = f_lane_cmd == _3516;
    assign _9256 = _626[2:2];
    assign _9257 = _9256 ^ f_slot;
    assign _9258 = _679 & _9257;
    assign _9259 = ~ _9258;
    assign _9262 = _9259 & _9261;
    assign _9431 = _9262 ? _9430 : _9424;
    assign _3060 = f_lane_cmd == _3521;
    assign _3055 = _626[2:2];
    assign _3056 = _3055 ^ f_slot;
    assign _3057 = _679 & _3056;
    assign _3058 = ~ _3057;
    assign _3061 = _3058 & _3060;
    assign _9438 = _3061 ? _9437 : _9431;
    assign _3868 = _626[2:2];
    assign _3869 = _3868 ^ f_slot;
    assign _3870 = _679 & _3869;
    assign _3871 = ~ _3870;
    assign _3872 = ~ _3871;
    assign _3873 = _596 | _3872;
    assign _3874 = _3867 & _3873;
    assign _3856 = f_lane_cmd == _3512;
    assign _3851 = _626[2:2];
    assign _3852 = _3851 ^ f_slot;
    assign _3853 = _679 & _3852;
    assign _3854 = ~ _3853;
    assign _3857 = _3854 & _3856;
    assign _3863 = _3857 | _3862;
    assign _3875 = _3863 | _3874;
    assign _9440 = _3875 ? _3580 : _9438;
    assign _594 = _9440;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            g_mode_0 <= _3580;
        else
            g_mode_0 <= _594;
    end
    assign _2754 = g_mode_0 == _2544;
    assign _3668 = _2754 | _2752;
    assign _8046 = f_lane_cmd == _3521;
    assign _8041 = _626[2:2];
    assign _8042 = _8041 ^ f_slot;
    assign _8043 = _679 & _8042;
    assign _8044 = ~ _8043;
    assign _8047 = _8044 & _8046;
    assign _9446 = _8047 ? _3532 : _3666;
    assign _8032 = _626[2:2];
    assign _8033 = _8032 ^ f_slot;
    assign _8034 = _679 & _8033;
    assign _8035 = ~ _8034;
    assign _8036 = ~ _8035;
    assign _596 = host_halt_both;
    assign _8037 = _596 | _8036;
    assign _8038 = _3867 & _8037;
    assign _8029 = f_lane_cmd == _3512;
    assign _8024 = _626[2:2];
    assign _8025 = _8024 ^ f_slot;
    assign _8026 = _679 & _8025;
    assign _8027 = ~ _8026;
    assign _8030 = _8027 & _8029;
    assign _8031 = _8030 | _3862;
    assign _8039 = _8031 | _8038;
    assign _2273 = _1395[81:79];
    assign _2272 = _1383[81:79];
    assign _2271 = _1374[81:79];
    assign _2270 = _695[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2270;
        1:
            f_w_tx_pin = _2271;
        2:
            f_w_tx_pin = _2272;
        default:
            f_w_tx_pin = _2273;
        endcase
    end
    assign _9441 = ~ _2267;
    assign _9442 = _2077 & _9441;
    assign _9444 = _9442 ? f_w_tx_pin : _3523;
    assign f_lane_cmd = _9444;
    assign _8022 = f_lane_cmd == _3518;
    assign _8017 = _626[2:2];
    assign _8018 = _8017 ^ f_slot;
    assign _8019 = _679 & _8018;
    assign _8020 = ~ _8019;
    assign _8023 = _8020 & _8022;
    assign _8040 = _8023 | _8039;
    assign _9448 = _8040 ? _3489 : _9446;
    assign _598 = _9448;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3666 <= _3489;
        else
            _3666 <= _598;
    end
    assign _600 = host_lane0_dir;
    assign _3662 = ~ _600;
    assign _602 = host_pkt0_en;
    assign _3663 = _602 & _3662;
    assign _3667 = _3663 & _3666;
    assign _3669 = _3667 & _3668;
    assign _3674 = _3669 & _3673;
    assign _3679 = _3674 & _3678;
    assign f_pkt_tx_req0 = _3679 & _3692;
    assign _3699 = f_pkt_tx_req0 | _3698;
    assign _3700 = ~ _3699;
    assign _3658 = ~ f_sweeping;
    assign _604 = host_rec_we;
    assign _3657 = _604 & _3590;
    assign f_store_we = _3657 & _3658;
    assign _3647 = _1429 == x_v2;
    assign _3648 = ~ _3647;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9514 <= _697;
        else
            _9514 <= x_o2;
    end
    assign _606 = host_start_loc_b;
    assign _608 = host_start_loc;
    assign _9510 = f_slot ? _606 : _608;
    assign _1396 = _1395[99:94];
    assign _2070 = ~ _1396;
    assign _1384 = _1383[99:94];
    assign _1856 = ~ _1384;
    assign _1429 = ~ _696;
    always @* begin
        case (f_winner)
        0:
            _6680 = _1429;
        1:
            _6680 = _1642;
        2:
            _6680 = _1856;
        default:
            _6680 = _2070;
        endcase
    end
    assign _6681 = _6680 == x_v2;
    assign _6682 = ~ _6681;
    assign _9507 = _6682 ? _6680 : x_v2;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9456 <= _697;
        else
            _9456 <= x_o47;
    end
    assign _610 = host_recover_loc_b;
    assign _612 = host_recover_loc;
    assign _9449 = f_slot ? _610 : _612;
    assign _9450 = f_start_ok ? _9449 : x_v47;
    assign _613 = _9450;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o47 <= _697;
        else
            x_o47 <= _613;
    end
    assign _9457 = _679 ? _9456 : x_o47;
    assign x_v47 = _9457;
    assign f_policy = f_rec[50:49];
    assign _9504 = f_policy == _3556;
    assign _9505 = _9504 ? x_v47 : x_v2;
    assign _9506 = f_viol_now ? _9505 : x_v2;
    assign _9508 = _2077 ? _9507 : _9506;
    assign _9497 = _5882[9:4];
    assign _9496 = _5882[15:10];
    assign _5964 = ~ f_cmp_n1;
    assign _5962 = f_cmp_res[7:7];
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9468 <= _3489;
        else
            _9468 <= x_o55;
    end
    assign _9459 = f_cmp_run ? f_cmp_n1 : f_cmp_n;
    assign _9458 = x_v0 == _2636;
    assign _9460 = _9458 ? _9459 : f_cmp_n;
    assign _9462 = f_start_ok ? _3489 : _9460;
    assign _615 = _9462;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o55 <= _3489;
        else
            x_o55 <= _615;
    end
    assign _9469 = _679 ? _9468 : x_o55;
    assign f_cmp_n = _9469;
    assign f_cmp_n1 = _5884 ? _5962 : f_cmp_n;
    assign _5961 = ~ f_cmp_c1;
    assign _5958 = f_cmp_a[0:0];
    assign _5919 = _2712 == _3518;
    assign _5917 = _2712 == _3521;
    assign _5920 = _5917 | _5919;
    assign _5956 = _5938[8:8];
    assign _5957 = _5956 ^ _5920;
    assign _5959 = _5953 ? _5958 : _5957;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9480 <= _3489;
        else
            _9480 <= x_o54;
    end
    assign _9471 = f_cmp_run ? f_cmp_c1 : f_cmp_c;
    assign _9470 = x_v0 == _2636;
    assign _9472 = _9470 ? _9471 : f_cmp_c;
    assign _9474 = f_start_ok ? _3489 : _9472;
    assign _617 = _9474;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o54 <= _3489;
        else
            x_o54 <= _617;
    end
    assign _9481 = _679 ? _9480 : x_o54;
    assign f_cmp_c = _9481;
    assign _5953 = _2712 == _2614;
    assign _5950 = _2712[2:2];
    assign _5951 = ~ _5950;
    assign _5954 = _5951 | _5953;
    assign _5955 = _5884 & _5954;
    assign f_cmp_c1 = _5955 ? _5959 : f_cmp_c;
    assign _5949 = ~ f_cmp_z1;
    assign _5947 = f_cmp_res == _2482;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9492 <= _3489;
        else
            _9492 <= x_o53;
    end
    assign _9483 = f_cmp_run ? f_cmp_z1 : f_cmp_z;
    assign _9482 = x_v0 == _2636;
    assign _9484 = _9482 ? _9483 : f_cmp_z;
    assign _9486 = f_start_ok ? _3489 : _9484;
    assign _619 = _9486;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o53 <= _3489;
        else
            x_o53 <= _619;
    end
    assign _9493 = _679 ? _9492 : x_o53;
    assign f_cmp_z = _9493;
    assign _5884 = f_cmp_op[22:22];
    assign f_cmp_z1 = _5884 ? _5947 : f_cmp_z;
    assign _5882 = f_rec[239:224];
    assign _5883 = _5882[2:0];
    always @* begin
        case (_5883)
        0:
            _5965 = vdd;
        1:
            _5965 = f_cmp_z1;
        2:
            _5965 = _5949;
        3:
            _5965 = f_cmp_c1;
        4:
            _5965 = _5961;
        5:
            _5965 = f_cmp_n1;
        6:
            _5965 = _5964;
        default:
            _5965 = gnd;
        endcase
    end
    assign _9498 = _5965 ? _9497 : _9496;
    assign _9499 = ~ _9498;
    assign _9500 = _8389 ? _9499 : x_v2;
    assign _9501 = f_cmp_run ? _9500 : x_v2;
    assign _9495 = x_v0 == _2636;
    assign _9502 = _9495 ? _9501 : x_v2;
    assign _9494 = x_v0 == _3556;
    assign _9509 = _9494 ? _9508 : _9502;
    assign _9511 = f_start_ok ? _9510 : _9509;
    assign _621 = _9511;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o2 <= _697;
        else
            x_o2 <= _621;
    end
    assign _9515 = _679 ? _9514 : x_o2;
    assign x_v2 = _9515;
    assign _1642 = ~ _1375;
    assign _3644 = _1642 == x_v2;
    assign _3645 = ~ _3644;
    assign _3646 = f_fire1 & _3645;
    assign f_late_leaves = f_fire0 ? _3648 : _3646;
    assign _3650 = ~ f_late_leaves;
    assign _3642 = f_beat == _3516;
    assign _3643 = f_late & _3642;
    assign _3651 = _3643 & _3650;
    assign _3638 = f_beat < _3518;
    assign _3639 = _3638 | _783;
    assign _3640 = f_in_fetch & _3639;
    assign f_fetch_rd = _3640 | _3651;
    assign _3656 = f_fetch_rd | f_sweeping;
    assign _3660 = _3656 | f_store_we;
    assign _3661 = ~ _3660;
    assign _3701 = _3661 & _3700;
    assign _3741 = _3701 & _3740;
    assign _8224 = _3741 & _8223;
    assign f_tb_rd = _8224 & f_tb_rv;
    assign _2528 = f_w_rx_op == _2636;
    assign _2525 = f_w_rx_pin[2:2];
    assign _2526 = _624 & _2525;
    assign _2529 = _2526 & _2528;
    assign f_tb_store = _2529 & _2077;
    assign _2512 = _2490 == _3556;
    assign _2489 = _1395[86:85];
    assign _2488 = _1383[86:85];
    assign _2487 = _1374[86:85];
    assign _2486 = _695[86:85];
    always @* begin
        case (f_winner)
        0:
            _2490 = _2486;
        1:
            _2490 = _2487;
        2:
            _2490 = _2488;
        default:
            _2490 = _2489;
        endcase
    end
    assign _2510 = _2490 == _2544;
    assign _2513 = _2510 | _2512;
    assign _2505 = f_w_rx_pin[1:0];
    assign _2507 = _2505 == _2636;
    assign _2508 = _2504 & _2507;
    assign f_tb_load = _2508 & _2513;
    assign _2628 = f_w_rx_pin[1:0];
    assign _2630 = _2628 == _3556;
    assign f_tb_addr = _2504 & _2630;
    assign _2624 = f_w_rx_pin[1:0];
    assign _2626 = _2624 == _2544;
    assign _2266 = _1395[78:78];
    assign _2265 = _1383[78:78];
    assign _2264 = _1374[78:78];
    assign _2263 = _695[78:78];
    always @* begin
        case (f_winner)
        0:
            _2267 = _2263;
        1:
            _2267 = _2264;
        2:
            _2267 = _2265;
        default:
            _2267 = _2266;
        endcase
    end
    assign _2503 = ~ _2267;
    assign _2501 = f_w_rx_op == _3580;
    assign _2499 = _624 & _2077;
    assign _2502 = _2499 & _2501;
    assign _2504 = _2502 & _2503;
    assign f_tb_home = _2504 & _2626;
    assign _2632 = f_tb_home | f_tb_addr;
    assign _2633 = _2632 | f_tb_load;
    assign _2634 = _2633 | f_tb_store;
    assign _7851 = _2634 & _2747;
    assign _9517 = _7851 ? _3489 : f_tb_rd;
    assign _624 = host_tbl_en;
    assign _2717 = f_cmp_op[6:4];
    assign _2719 = _2717 == _2604;
    assign _2714 = _2712 == _3518;
    assign _2715 = ~ _2714;
    assign _2716 = f_cmp_run & _2715;
    assign _2720 = _2716 & _2719;
    assign _2721 = _2720 & _624;
    assign f_cmp_ptr = _2721 & _2747;
    assign _9519 = f_cmp_ptr ? _3489 : _9517;
    assign _8391 = f_stop_me | _660;
    assign _8392 = _2747 & _8391;
    assign _9521 = _8392 ? _3489 : _9519;
    assign _626 = host_owners;
    assign _2744 = _626[4:4];
    assign _2745 = _2744 ^ f_slot;
    assign _2746 = _679 & _2745;
    assign _2747 = ~ _2746;
    assign _3592 = f_start_ok & _2747;
    assign _9523 = _3592 ? _3489 : _9521;
    assign _627 = _9523;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_infl <= _3489;
        else
            f_tb_infl <= _627;
    end
    assign _9524 = f_tb_infl ? _3849 : f_tb_q;
    assign _628 = _9524;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_tb_q <= _2482;
        else
            f_tb_q <= _628;
    end
    assign _5894 = f_tb_q | _5893;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9552 <= _2482;
        else
            _9552 <= x_o12;
    end
    assign _9542 = _7378[3:0];
    assign _9541 = f_rx_sr[3:0];
    assign _9543 = { _9541,
                     _9542 };
    assign _9539 = _7378[1:0];
    assign _9538 = f_rx_sr[5:0];
    assign _9540 = { _9538,
                     _9539 };
    assign _9536 = _7378[0:0];
    assign _9535 = f_rx_sr[6:0];
    assign _9537 = { _9535,
                     _9536 };
    always @* begin
        case (_7372)
        0:
            _9544 = _9537;
        1:
            _9544 = _9540;
        2:
            _9544 = _9543;
        default:
            _9544 = _7378;
        endcase
    end
    assign _9532 = f_rx_sr[7:4];
    assign _9531 = _7378[3:0];
    assign _9533 = { _9531,
                     _9532 };
    assign _9529 = f_rx_sr[7:2];
    assign _9528 = _7378[1:0];
    assign _9530 = { _9528,
                     _9529 };
    assign _9526 = f_rx_sr[7:1];
    always @* begin
        case (_7372)
        0:
            _7377 = _4046;
        1:
            _7377 = _2294;
        2:
            _7377 = _2295;
        default:
            _7377 = _4042;
        endcase
    end
    assign _7360 = _7358[7:4];
    assign _7361 = { _3494,
                     _7360 };
    assign _7356 = _7354[7:2];
    assign _7357 = { _3580,
                     _7356 };
    assign _7352 = _7350[7:1];
    assign _7353 = { _3489,
                     _7352 };
    assign _630 = host_rx_inv;
    assign _7347 = { _630,
                     _630 };
    assign _7348 = { _7347,
                     _7347 };
    assign _7349 = { _7348,
                     _7348 };
    assign _7350 = f_pins_s ^ _7349;
    assign _7346 = _7343[0:0];
    assign _7354 = _7346 ? _7353 : _7350;
    assign _7345 = _7343[1:1];
    assign _7358 = _7345 ? _7357 : _7354;
    assign _7344 = _7343[2:2];
    assign _7362 = _7344 ? _7361 : _7358;
    assign _7378 = _7362 & _7377;
    assign _9525 = _7378[0:0];
    assign _9527 = { _9525,
                     _9526 };
    assign _7370 = _632[4:3];
    assign _632 = host_rx_group;
    assign _7367 = _632[2:0];
    assign _7343 = _7342[2:0];
    assign _7368 = _7343 == _7367;
    assign _7371 = _7368 ? _7370 : _3580;
    assign _7341 = _634[39:35];
    assign _7340 = _634[34:30];
    assign _7339 = _634[29:25];
    assign _7338 = _634[24:20];
    assign _7337 = _634[19:15];
    assign _7336 = _634[14:10];
    assign _7335 = _634[9:5];
    assign _634 = host_rx_map;
    assign _7334 = _634[4:0];
    assign _2289 = _1395[93:91];
    assign _2288 = _1383[93:91];
    assign _2287 = _1374[93:91];
    assign _2286 = _695[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2286;
        1:
            f_w_rx_pin = _2287;
        2:
            f_w_rx_pin = _2288;
        default:
            f_w_rx_pin = _2289;
        endcase
    end
    always @* begin
        case (f_w_rx_pin)
        0:
            _7342 = _7334;
        1:
            _7342 = _7335;
        2:
            _7342 = _7336;
        3:
            _7342 = _7337;
        4:
            _7342 = _7338;
        5:
            _7342 = _7339;
        6:
            _7342 = _7340;
        default:
            _7342 = _7341;
        endcase
    end
    assign _7363 = _7342[4:3];
    assign _7365 = _7363 == _3580;
    assign _7366 = ~ _7365;
    assign _7372 = _7366 ? _7363 : _7371;
    always @* begin
        case (_7372)
        0:
            _9534 = _9527;
        1:
            _9534 = _9530;
        2:
            _9534 = _9533;
        default:
            _9534 = _7378;
        endcase
    end
    assign _1395 = f_rec[511:412];
    assign _2281 = _1395[88:87];
    assign _1383 = f_rec[411:312];
    assign _2280 = _1383[88:87];
    assign _2279 = _1374[88:87];
    assign _2278 = _695[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2278;
        1:
            f_w_rx_op = _2279;
        2:
            f_w_rx_op = _2280;
        default:
            f_w_rx_op = _2281;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3580 : f_w_rx_op;
    always @* begin
        case (f_a_rx_op)
        0:
            _9545 = f_rx_sr;
        1:
            _9545 = _9534;
        2:
            _9545 = _9544;
        default:
            _9545 = f_rx_sr;
        endcase
    end
    assign _9546 = f_act_en ? _9545 : f_rx_sr;
    assign _635 = _9546;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o12 <= _2482;
        else
            x_o12 <= _635;
    end
    assign _9553 = _679 ? _9552 : x_o12;
    assign f_rx_sr = _9553;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9573 <= _2482;
        else
            _9573 <= f_cmp_o3;
    end
    assign _9559 = f_cmp_op[6:4];
    assign _9561 = _9559 == _3516;
    assign _9556 = _2712 == _3518;
    assign _9557 = ~ _9556;
    assign _9558 = f_cmp_run & _9557;
    assign _9562 = _9558 & _9561;
    assign _9563 = _9562 ? f_cmp_res : f_cmp_r3;
    assign _9564 = f_cmp_run ? _9563 : f_cmp_r3;
    assign _9554 = x_v0 == _2636;
    assign _9565 = _9554 ? _9564 : f_cmp_r3;
    assign _9567 = f_start_ok ? _2482 : _9565;
    assign _637 = _9567;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_cmp_o3 <= _2482;
        else
            f_cmp_o3 <= _637;
    end
    assign _9574 = _679 ? _9573 : f_cmp_o3;
    assign f_cmp_r3 = _9574;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9594 <= _2482;
        else
            _9594 <= f_cmp_o2;
    end
    assign _9580 = f_cmp_op[6:4];
    assign _9582 = _9580 == _3518;
    assign _9577 = _2712 == _3518;
    assign _9578 = ~ _9577;
    assign _9579 = f_cmp_run & _9578;
    assign _9583 = _9579 & _9582;
    assign _9584 = _9583 ? f_cmp_res : f_cmp_r2;
    assign _9585 = f_cmp_run ? _9584 : f_cmp_r2;
    assign _9575 = x_v0 == _2636;
    assign _9586 = _9575 ? _9585 : f_cmp_r2;
    assign _9588 = f_start_ok ? _2482 : _9586;
    assign _639 = _9588;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_cmp_o2 <= _2482;
        else
            f_cmp_o2 <= _639;
    end
    assign _9595 = _679 ? _9594 : f_cmp_o2;
    assign f_cmp_r2 = _9595;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9615 <= _2482;
        else
            _9615 <= f_cmp_o1;
    end
    assign _9601 = f_cmp_op[6:4];
    assign _9603 = _9601 == _3521;
    assign _9598 = _2712 == _3518;
    assign _9599 = ~ _9598;
    assign _9600 = f_cmp_run & _9599;
    assign _9604 = _9600 & _9603;
    assign _9605 = _9604 ? f_cmp_res : f_cmp_r1;
    assign _9606 = f_cmp_run ? _9605 : f_cmp_r1;
    assign _9596 = x_v0 == _2636;
    assign _9607 = _9596 ? _9606 : f_cmp_r1;
    assign _9609 = f_start_ok ? _2482 : _9607;
    assign _641 = _9609;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_cmp_o1 <= _2482;
        else
            f_cmp_o1 <= _641;
    end
    assign _9616 = _679 ? _9615 : f_cmp_o1;
    assign f_cmp_r1 = _9616;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9636 <= _2482;
        else
            _9636 <= f_cmp_o0;
    end
    assign _9622 = f_cmp_op[6:4];
    assign _9624 = _9622 == _3523;
    assign _9619 = _2712 == _3518;
    assign _9620 = ~ _9619;
    assign _9621 = f_cmp_run & _9620;
    assign _9625 = _9621 & _9624;
    assign _9626 = _9625 ? f_cmp_res : f_cmp_r0;
    assign _9627 = f_cmp_run ? _9626 : f_cmp_r0;
    assign _9617 = x_v0 == _2636;
    assign _9628 = _9617 ? _9627 : f_cmp_r0;
    assign _9630 = f_start_ok ? _2482 : _9628;
    assign _643 = _9630;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_cmp_o0 <= _2482;
        else
            f_cmp_o0 <= _643;
    end
    assign _9637 = _679 ? _9636 : f_cmp_o0;
    assign f_cmp_r0 = _9637;
    assign _5885 = f_cmp_op[9:7];
    always @* begin
        case (_5885)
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
            f_cmp_a = _5894;
        6:
            f_cmp_a = x_v16;
        default:
            f_cmp_a = _5900;
        endcase
    end
    assign gnd = 1'b0;
    assign _5902 = { gnd,
                     f_cmp_a };
    assign _5926 = _5902 + _5925;
    assign _5938 = _5926 + _5937;
    assign _5939 = _5938[7:0];
    always @* begin
        case (_2712)
        0:
            f_cmp_res = _5939;
        1:
            f_cmp_res = _5939;
        2:
            f_cmp_res = _5939;
        3:
            f_cmp_res = _5939;
        4:
            f_cmp_res = _5940;
        5:
            f_cmp_res = _5941;
        6:
            f_cmp_res = f_cmp_b;
        default:
            f_cmp_res = _5944;
        endcase
    end
    assign _9655 = f_cmp_res[2:0];
    assign _9656 = _9655 & _9652;
    assign _9648 = { f_slot,
                     f_slot };
    assign _9649 = { _9648,
                     f_slot };
    assign _646 = host_wire_own;
    assign _9650 = _646 ^ _9649;
    assign _9646 = { _679,
                     _679 };
    assign _9647 = { _9646,
                     _679 };
    assign _9651 = _9647 & _9650;
    assign _9652 = ~ _9651;
    assign _9653 = ~ _9652;
    assign _9654 = f_wires & _9653;
    assign _9657 = _9654 | _9656;
    assign _9642 = f_cmp_op[6:4];
    assign _9644 = _9642 == _2614;
    assign _2712 = f_cmp_op[2:0];
    assign _9639 = _2712 == _3518;
    assign _9640 = ~ _9639;
    assign _9641 = f_cmp_run & _9640;
    assign _9645 = _9641 & _9644;
    assign _9658 = _9645 ? _9657 : f_wires;
    assign _9660 = _3590 ? _3523 : _9658;
    assign _647 = _9660;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_wires <= _3523;
        else
            f_wires <= _647;
    end
    assign _723 = { f_wires,
                    _722 };
    assign _724 = _723 & f_alt;
    assign _649 = host_alt_b;
    assign _651 = host_alt_a;
    assign f_alt = f_slot ? _649 : _651;
    assign _712 = ~ f_alt;
    assign _653 = pins_in;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _703 <= _2482;
        else
            _703 <= _653;
    end
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_pins_c <= _2482;
        else
            f_pins_c <= _703;
    end
    assign _713 = f_pins_c & _712;
    assign f_pins_s = _713 | _724;
    assign _1437 = f_pins_s ^ _1436;
    assign _1439 = _1437 & _1438;
    assign _1441 = _1439 == _2482;
    assign _1374 = f_rec[255:156];
    assign _1375 = _1374[99:94];
    assign _1377 = _1375 == _697;
    assign f_valid1 = ~ _1377;
    assign _1442 = f_valid1 & _1441;
    assign _1450 = _1442 & _1449;
    assign _1572 = _1450 & _1571;
    assign _1582 = _1572 & _1581;
    assign _1627 = _1582 & _1626;
    assign _1628 = f_in_eval & _1627;
    assign _1632 = _1628 & _1631;
    assign _1633 = _1632 & _1419;
    assign f_fire1 = _1633 & _1647;
    assign _2087 = f_fire1 ? _2544 : _2085;
    assign f_winner = f_fire0 ? _3580 : _2087;
    always @* begin
        case (f_winner)
        0:
            _7526 = _7522;
        1:
            _7526 = _7523;
        2:
            _7526 = _7524;
        default:
            _7526 = _7525;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7527 : _7526;
    assign _9661 = f_a_rst[0:0];
    assign _690 = f_beat == _3518;
    assign f_in_fetch = x_v0 == _2544;
    assign f_entry_now = f_in_fetch & _690;
    assign f_act_en = f_entry_now | _2077;
    assign _9662 = f_act_en & _9661;
    assign _9678 = _9662 ? _9677 : _9675;
    assign _9680 = f_start_ok ? _2045 : _9678;
    assign _654 = _9680;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            ck0_reg <= _2045;
        else
            ck0_reg <= _654;
    end
    assign _9687 = _679 ? _9686 : ck0_reg;
    assign f_clk0 = _9687;
    always @* begin
        case (_4416)
        0:
            _4422 = f_clk0;
        1:
            _4422 = x_v9;
        2:
            _4422 = x_v8;
        default:
            _4422 = x_v8;
        endcase
    end
    assign _4421 = f_rec[40:25];
    assign _4423 = _4421 < _4422;
    assign _4416 = f_rec[24:23];
    assign _4418 = _4416 == _2636;
    assign _4419 = ~ _4418;
    assign _4414 = ~ _2077;
    assign _786 = f_beat < _3510;
    assign _783 = f_rec[55:55];
    assign _784 = f_in_eval & _783;
    assign f_late = _784 & _786;
    assign _4412 = ~ f_late;
    assign _4413 = f_in_eval & _4412;
    assign _4415 = _4413 & _4414;
    assign _4420 = _4415 & _4419;
    assign _4424 = _4420 & _4423;
    assign _4426 = _4424 & _4425;
    assign _4436 = _4426 | f_unexp_now;
    assign f_viol_now = _4436 | f_amb_now;
    assign _9703 = f_viol_now ? _9702 : _9699;
    assign _9706 = _2077 ? _9705 : _9703;
    assign _8388 = f_beat == _2604;
    assign _2710 = f_rec[223:200];
    assign _2709 = f_rec[199:176];
    assign _2708 = f_rec[175:152];
    assign _2707 = f_rec[151:128];
    assign _2706 = f_rec[127:104];
    assign _2705 = f_rec[103:80];
    assign _2704 = f_rec[79:56];
    always @* begin
        case (f_beat)
        0:
            f_cmp_op = _2704;
        1:
            f_cmp_op = _2705;
        2:
            f_cmp_op = _2706;
        3:
            f_cmp_op = _2707;
        4:
            f_cmp_op = _2708;
        5:
            f_cmp_op = _2709;
        default:
            f_cmp_op = _2710;
        endcase
    end
    assign _8386 = f_cmp_op[23:23];
    assign _8389 = _8386 | _8388;
    assign _9694 = _8389 ? _3523 : _9692;
    assign _9692 = f_beat + _3521;
    assign _2702 = ~ f_start_ok;
    assign f_cmp_run = f_in_compute & _2702;
    assign _9695 = f_cmp_run ? _9694 : _9692;
    assign _9690 = x_v0 == _2636;
    assign _9696 = _9690 ? _9695 : f_beat;
    assign _9689 = x_v0 == _3556;
    assign _9707 = _9689 ? _9706 : _9696;
    assign _9688 = x_v0 == _2544;
    assign _9715 = _9688 ? _9714 : _9707;
    assign _9717 = f_start_ok ? _3523 : _9715;
    assign _656 = _9717;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o1 <= _3523;
        else
            x_o1 <= _656;
    end
    assign _9724 = _679 ? _9723 : x_o1;
    assign f_beat = _9724;
    assign _9730 = f_beat == _3512;
    assign f_in_compute = x_v0 == _2636;
    assign _9728 = ~ f_in_compute;
    assign _9731 = _9728 & _9730;
    assign _9732 = _9731 ? _796 : x_v3;
    assign _9727 = x_v0 == _2636;
    assign _9733 = _9727 ? _9732 : x_v3;
    assign _9726 = x_v0 == _3556;
    assign _9736 = _9726 ? _9735 : _9733;
    assign _9725 = x_v0 == _2544;
    assign _9738 = _9725 ? _9737 : _9736;
    assign _658 = _9738;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o3 <= _9740;
        else
            x_o3 <= _658;
    end
    assign _9742 = _679 ? _9741 : x_o3;
    assign x_v3 = _9742;
    assign f_rec = { x_v3,
                     x_v4,
                     x_v5,
                     x_v6 };
    assign _695 = f_rec[155:56];
    assign _696 = _695[99:94];
    assign _698 = _696 == _697;
    assign f_valid0 = ~ _698;
    assign _732 = f_valid0 & _731;
    assign _776 = _732 & _775;
    assign _1143 = _776 & _1142;
    assign _1305 = _1143 & _1304;
    assign _1360 = _1305 & _1359;
    assign _1361 = f_in_eval & _1360;
    assign _1367 = _1361 & _1366;
    assign _1420 = _1367 & _1419;
    assign f_fire0 = _1420 & _1434;
    assign _1649 = f_fire0 | f_fire1;
    assign _1863 = _1649 | f_fire2;
    assign _2077 = _1863 | f_fire3;
    assign _9743 = ~ _2077;
    assign f_in_eval = x_v0 == _3556;
    assign _9744 = f_in_eval & _9743;
    assign _9745 = _9744 & f_viol_now;
    assign _9752 = _9745 & _9751;
    assign _660 = _9752;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3866 <= _3489;
        else
            _3866 <= _660;
    end
    assign _3867 = _679 & _3866;
    assign _6220 = _3867 & _596;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _3860 <= _3489;
        else
            _3860 <= _662;
    end
    assign _3861 = _679 & _3860;
    assign _662 = host_stop;
    assign _3862 = _662 | _3861;
    assign f_stop_me = _3862 | _6220;
    assign _9780 = f_stop_me ? _3580 : _9778;
    assign _9782 = f_start_ok ? _2544 : _9780;
    assign _663 = _9782;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            x_o0 <= _3580;
        else
            x_o0 <= _663;
    end
    assign _9786 = _679 ? _9785 : x_o0;
    assign x_v0 = _9786;
    assign _3585 = x_v0 == _3580;
    assign _3590 = _3585 & _3589;
    assign _666 = host_verify;
    assign _6537 = _666 & _3590;
    assign _6539 = _6537 & _6538;
    assign _9788 = _6539 ? _3532 : f_sweeping;
    assign _9798 = f_sweeping ? _9797 : _9788;
    assign _667 = _9798;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_sweeping <= _3489;
        else
            f_sweeping <= _667;
    end
    assign _9811 = f_sweeping ? _9810 : _9804;
    assign _668 = _9811;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            f_image_valid <= _3489;
        else
            f_image_valid <= _668;
    end
    assign _670 = host_start;
    assign _2647 = _670 & f_image_valid;
    assign _2686 = _2647 & _2685;
    assign _2689 = _2686 & _2688;
    assign _2694 = _2689 | _2693;
    assign vdd = 1'b1;
    assign _672 = clear;
    assign _674 = clock;
    assign _9812 = ~ _709;
    assign _9813 = _679 & _9812;
    assign _675 = _9813;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _709 <= _3489;
        else
            _709 <= _675;
    end
    assign f_slot = _679 & _709;
    assign _2643 = ~ f_slot;
    assign _2695 = _2643 & _2694;
    assign f_start_ok = _2695 | _2700;
    assign _9966 = f_start_ok ? _2482 : _9964;
    assign _676 = _9966;
    always @(posedge _674 or posedge _672) begin
        if (_672)
            _9969 <= _2482;
        else
            if (f_slot)
                _9969 <= _676;
    end
    assign _677 = _9969;
    assign _679 = host_dual;
    assign _4210 = { _679,
                     _679 };
    assign _4211 = { _4210,
                     _4210 };
    assign _4212 = { _4211,
                     _4211 };
    assign _681 = host_own;
    assign _4213 = _681 & _4212;
    assign _4214 = _4213 & _677;
    assign f_pout = _4214 | _4216;
    assign _4218 = f_pout[7:7];
    assign _4209 = _4207[2:0];
    always @* begin
        case (_4209)
        0:
            _4225 = _4218;
        1:
            _4225 = f_lane0_out;
        2:
            _4225 = _4219;
        3:
            _4225 = _4220;
        4:
            _4225 = _4222;
        5:
            _4225 = f_lane1_out;
        6:
            _4225 = _4223;
        default:
            _4225 = _4224;
        endcase
    end
    assign _683 = host_pin_src;
    assign _4206 = _683[23:21];
    assign _685 = host_pin_src_hi;
    assign _4205 = _685[7:7];
    assign _4207 = { _4205,
                     _4206 };
    assign _4208 = _4207[3:3];
    assign _4236 = _4208 ? _4235 : _4225;
    assign _4349 = { _4236,
                     _4252,
                     _4268,
                     _4284,
                     _4300,
                     _4316,
                     _4332,
                     _4348 };
    assign _9971 = _4349 & _9970;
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
    assign pins_out = _9971;
    assign pins_oe = _6487;
    assign uo_on = _6214;
    assign uo_val = _6209;
    assign st_running = _5988;
    assign st_in_entry = _5984;
    assign st_cur_loc = _5977;
    assign st_accepting = _5976;
    assign st_taken = _4411;
    assign st_taken_edge = _4455;
    assign st_viol = _4440;
    assign st_viol_kind = _4450;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _4023;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5879;
    assign st_rx_empty = _5761;
    assign st_vlog_data = _5759;
    assign st_vlog_empty = _4853;
    assign st_cov_rdata = _5036;
    assign st_irq = _4859;
    assign st_halted_viol = _82;
    assign st_rx_overflow = _4801;
    assign st_vlog_overflow = _4761;
    assign st_cov_overrun = _4753;
    assign st_host_err = _4737;
    assign st_host_err_cause = _4742;
    assign st_lane_active = _4664;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _4659;
    assign st_tx_underrun = _4636;
    assign st_digest = _4444;
    assign st_trip = trip_r;
    assign st_drops = _4204;
    assign st_lane_status = _4006;
    assign st_pkt_busy = _378;
    assign st_pkt_rdata = _3829;
    assign st_pkt_cnt = _3823;
    assign st_cnt = _3822;
    assign st_crc = _3818;
    assign st_spec_locs = _2658;
    assign st_main_locs = _2651;
    assign st_base_b = _2674;
    assign st_main_b = _2667;
    assign st_trace_ptr = _3815;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3807;
    assign st_tbl_late = _3770;
    assign st_tbl_drops = _3749;
    assign st_busy = _3591;
    assign st_running_b = _3583;
    assign st_halted_viol_b = _3578;
    assign st_accepting_b = _3577;
    assign st_in_entry_b = _3554;
    assign st_cur_loc_b = _3543;
    assign st_own_err = _3490;
    assign st_own_err_what = _3495;

endmodule
