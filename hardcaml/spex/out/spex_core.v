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
    host_main_b_we,
    host_base_b_we,
    host_main_locs_we,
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
    host_start_loc_b,
    host_start_loc,
    host_recover_loc_b,
    host_recover_loc,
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
    input [7:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input host_main_b_we;
    input host_base_b_we;
    input host_main_locs_we;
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
    input [5:0] host_start_loc_b;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc_b;
    input [5:0] host_recover_loc;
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

    wire [23:0] _718;
    wire [23:0] _721;
    wire [23:0] _722;
    wire [23:0] _1;
    reg [23:0] _719;
    wire [31:0] _2201;
    wire [11:0] _2195;
    wire _2192;
    wire _2193;
    wire [11:0] _2194;
    wire _2196;
    wire [11:0] _2197;
    wire [11:0] _2198;
    wire [11:0] _2184;
    wire [11:0] _1957;
    wire [11:0] _1954;
    wire [12:0] _1951;
    wire [9:0] _1948;
    wire [12:0] _1949;
    wire [12:0] _1950;
    wire [2:0] _1944;
    wire [2:0] _1919;
    wire [2:0] _1920;
    wire [2:0] _2;
    reg [2:0] _1945;
    wire [12:0] _1946;
    wire [12:0] _1929;
    wire [12:0] _1927;
    wire [12:0] _1926;
    wire [15:0] _1921;
    wire _1925;
    wire [12:0] _1928;
    wire [12:0] _1930;
    wire [12:0] _3;
    reg [12:0] _1941;
    wire _1947;
    wire [12:0] _1952;
    wire [12:0] _1938;
    wire _1953;
    wire [11:0] _1956;
    wire _1936;
    wire _1933;
    wire [15:0] _1931;
    wire _1932;
    wire _1934;
    wire _4;
    reg _1937;
    wire [11:0] _1958;
    wire [11:0] _5;
    reg [11:0] _2185;
    wire [11:0] _1961;
    wire [15:0] _1959;
    wire _1960;
    wire [11:0] _1963;
    wire [11:0] _6;
    reg [11:0] _2182;
    wire _2186;
    wire _2187;
    wire [11:0] _2188;
    wire [11:0] _2179;
    wire _2189;
    wire [11:0] _2190;
    wire [7:0] _2177;
    wire _2178;
    wire [11:0] _2191;
    wire [7:0] _2175;
    wire [7:0] _2174;
    wire [1:0] _2169;
    wire [1:0] _2168;
    wire _7;
    reg f_s2_two;
    wire [1:0] _2170;
    wire [6:0] _2164;
    wire [8:0] _2171;
    wire [7:0] _2162;
    wire [8:0] _2163;
    wire [8:0] _2172;
    wire _2173;
    wire [7:0] _2176;
    wire [31:0] _2199;
    wire [31:0] _9;
    wire [31:0] _2200;
    wire [31:0] _2202;
    wire _2217;
    wire _2218;
    wire _2222;
    wire _2215;
    wire _2210;
    wire _2208;
    wire _2206;
    wire _2204;
    wire _2203;
    wire _2205;
    wire _2207;
    wire _2209;
    wire _2211;
    wire f_host_cov_we;
    wire _2220;
    wire _2219;
    wire _2221;
    wire _2223;
    wire [7:0] _13;
    reg [7:0] _2234;
    wire [7:0] _14;
    reg [7:0] f_s2_addr;
    wire [7:0] _16;
    wire [7:0] _2227;
    wire [7:0] _2231;
    wire [7:0] _2235;
    wire _2448;
    wire _2447;
    wire _2446;
    wire _2445;
    wire _2444;
    wire _2443;
    wire _2442;
    wire _2440;
    wire _2441;
    wire _2438;
    wire _2439;
    wire _2436;
    wire _2437;
    wire _2434;
    wire _2435;
    wire _2431;
    wire _2432;
    wire _2433;
    wire _2428;
    wire _2429;
    wire _2430;
    wire _2424;
    wire _2425;
    wire _2426;
    wire _2427;
    wire _2420;
    wire _2421;
    wire _2422;
    wire _2423;
    wire _2416;
    wire _2415;
    wire _2417;
    wire _2414;
    wire _2418;
    wire [3:0] _2411;
    wire [3:0] _2410;
    wire [3:0] _2412;
    wire _2413;
    wire _2419;
    wire [15:0] _2449;
    wire [7:0] _20;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2775;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _3095;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _3136;
    wire [7:0] _25;
    reg [7:0] f_tb_w;
    wire [7:0] _27;
    wire [7:0] _3149;
    wire [7:0] _28;
    reg [7:0] _3148;
    wire [7:0] _3150;
    wire [7:0] _3151;
    wire [7:0] _3152;
    wire [7:0] _3153;
    wire [15:0] _3154;
    wire [31:0] _3155;
    wire [63:0] _3156;
    wire [127:0] _3157;
    wire _3175;
    wire _3173;
    wire _3159;
    wire _3158;
    wire _3160;
    wire _3161;
    wire _3174;
    wire _3183;
    wire _3177;
    wire _3181;
    wire _3182;
    wire _3184;
    wire _3176;
    wire _3185;
    wire _3196;
    wire _3194;
    wire [6:0] _3195;
    wire [7:0] _3197;
    wire [7:0] _3192;
    wire [11:0] _33;
    wire [7:0] _3187;
    wire [7:0] _3186;
    wire [7:0] _3188;
    wire [7:0] _3193;
    wire [7:0] _3198;
    wire [3:0] _3687;
    wire [3:0] _3717;
    wire [2:0] _3714;
    wire [3:0] _3715;
    wire [3:0] _3718;
    wire [2:0] _3711;
    wire [3:0] _3712;
    wire [2:0] _3709;
    wire [3:0] _3710;
    wire [3:0] _3713;
    wire [3:0] _3719;
    wire [2:0] _3705;
    wire [3:0] _3706;
    wire [2:0] _3703;
    wire [3:0] _3704;
    wire [3:0] _3707;
    wire _3699;
    wire [3:0] _3701;
    wire _3696;
    wire [3:0] _3698;
    wire [3:0] _3702;
    wire [3:0] _3708;
    wire [3:0] _3720;
    wire _3692;
    wire [3:0] _3694;
    wire _3689;
    wire [3:0] _3691;
    wire [3:0] _3695;
    wire [3:0] _3721;
    wire [3:0] _3722;
    wire [3:0] _3724;
    wire [3:0] _35;
    reg [3:0] _3688;
    wire _3725;
    wire _3684;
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
    wire _3677;
    wire _3663;
    wire _3664;
    wire _3665;
    wire _3678;
    wire _3657;
    wire _3656;
    wire _3658;
    wire _3659;
    wire _3660;
    wire _3661;
    wire _3652;
    wire _3653;
    wire _3654;
    wire _3655;
    wire _3662;
    wire _3679;
    wire _3624;
    wire _3623;
    wire _3625;
    wire _3626;
    wire _3627;
    wire _3619;
    wire _3618;
    wire _3620;
    wire _3621;
    wire _3622;
    wire _3628;
    wire _3629;
    wire _3615;
    wire _3616;
    wire _3617;
    wire _3630;
    wire _3609;
    wire _3608;
    wire _3610;
    wire _3611;
    wire _3612;
    wire _3613;
    wire _3604;
    wire _3605;
    wire _3606;
    wire _3607;
    wire _3614;
    wire _3631;
    wire [1:0] _3580;
    wire _3581;
    wire _3579;
    wire _3582;
    wire _3583;
    wire _3577;
    wire _3578;
    wire _3584;
    wire _3559;
    wire _3560;
    wire _3561;
    wire _3562;
    wire _3563;
    wire [2:0] _3556;
    wire _3557;
    wire _3558;
    wire _3564;
    wire _3549;
    wire _3550;
    wire _3551;
    wire _3552;
    wire _3553;
    wire [2:0] _3546;
    wire _3547;
    wire _3548;
    wire _3554;
    wire _3540;
    wire _3541;
    wire _3542;
    wire _3543;
    wire _3544;
    wire _3538;
    wire _3539;
    wire _3545;
    wire _3555;
    wire _3565;
    wire _3585;
    wire _3632;
    wire _3527;
    wire _3528;
    wire _3529;
    wire _3530;
    wire _3531;
    wire _3525;
    wire _3526;
    wire _3532;
    wire _3517;
    wire _3518;
    wire _3519;
    wire _3520;
    wire _3521;
    wire _3515;
    wire _3516;
    wire _3522;
    wire _3508;
    wire _3509;
    wire _3510;
    wire _3511;
    wire _3512;
    wire _3506;
    wire _3507;
    wire _3513;
    wire _3523;
    wire _3533;
    wire _3499;
    wire _3500;
    wire _3501;
    wire _3502;
    wire _3503;
    wire _3493;
    wire _3494;
    wire _3495;
    wire _3496;
    wire _3497;
    wire _3491;
    wire _3492;
    wire _3498;
    wire _3504;
    wire _3534;
    wire _3487;
    wire _3488;
    wire _3484;
    wire _3485;
    wire _3489;
    wire _3535;
    wire _3465;
    wire _3463;
    wire _3446;
    wire _3464;
    wire _3466;
    wire [7:0] _3428;
    wire [7:0] _3418;
    wire [7:0] _3429;
    wire _3431;
    wire _3432;
    wire _3206;
    wire _3433;
    wire _3467;
    wire _3536;
    wire _3633;
    wire _3680;
    wire _3685;
    wire _3726;
    wire _3728;
    wire _37;
    reg _3683;
    wire [5:0] _3735;
    wire [1:0] _3729;
    wire [3:0] _3730;
    wire [5:0] _3731;
    wire [5:0] _3736;
    wire [1:0] _3737;
    wire _3739;
    wire _3740;
    wire [127:0] _3760;
    wire [127:0] _3756;
    wire [127:0] _3752;
    wire [127:0] _3748;
    wire [511:0] _3761;
    wire _3762;
    wire [1:0] _3741;
    wire _3743;
    wire _3744;
    wire _3763;
    wire _3764;
    wire [1:0] _3766;
    wire [1:0] _3765;
    wire _3767;
    wire _3768;
    wire _3769;
    wire _3770;
    wire [3:0] _3828;
    wire [3:0] _3829;
    wire [3:0] _3824;
    wire _3825;
    wire _3826;
    wire _3827;
    wire [3:0] _3830;
    wire [3:0] _3832;
    wire [3:0] _45;
    reg [3:0] _3823;
    wire _3819;
    wire f_tb_lost;
    wire _3837;
    wire _3833;
    wire _3838;
    wire _3839;
    wire _3844;
    wire _3846;
    wire _47;
    reg _3842;
    wire _3851;
    wire _3852;
    wire _3854;
    wire _49;
    reg _3849;
    wire [7:0] _3861;
    wire [23:0] _3862;
    wire [7:0] _3889;
    wire [7:0] _60;
    reg [7:0] _3868;
    wire [2:0] _3965;
    wire [2:0] _3935;
    wire [2:0] _3936;
    wire [2:0] _3966;
    wire [2:0] _3968;
    wire [2:0] _3970;
    wire [2:0] _63;
    reg [2:0] _3932;
    wire [7:0] _4044;
    wire [2:0] _4037;
    wire [2:0] _4007;
    wire [2:0] _4008;
    wire [2:0] _4038;
    wire [2:0] _4040;
    wire [2:0] _4042;
    wire [2:0] _64;
    reg [2:0] _4004;
    wire [7:0] _4043;
    wire [15:0] _4045;
    wire [7:0] _4085;
    wire [7:0] _4086;
    wire _4082;
    wire _4083;
    wire _4074;
    wire _4071;
    wire _4072;
    wire _4068;
    wire _4065;
    wire _4066;
    wire _4067;
    wire _4069;
    wire _4073;
    wire _4075;
    wire _4064;
    wire _4076;
    wire _4077;
    wire _4084;
    wire [7:0] _4087;
    wire [7:0] _4089;
    wire [7:0] _66;
    reg [7:0] _4080;
    wire [7:0] _4137;
    wire _4133;
    wire _4134;
    wire _4125;
    wire _4122;
    wire _4123;
    wire _4119;
    wire _4116;
    wire _4117;
    wire _4118;
    wire _4120;
    wire _4124;
    wire _4126;
    wire _4063;
    wire _4114;
    wire _4115;
    wire _4127;
    wire _4128;
    wire _4135;
    wire [7:0] _4138;
    wire [7:0] _4140;
    wire [7:0] _67;
    reg [7:0] _4131;
    wire [7:0] _4167;
    wire _4163;
    wire _4164;
    wire _4157;
    wire _4158;
    wire _4165;
    wire [7:0] _4168;
    wire [7:0] _4170;
    wire [7:0] _68;
    reg [7:0] _4161;
    wire [7:0] _4182;
    wire _4178;
    wire _4179;
    wire _4180;
    wire [7:0] _4183;
    wire [7:0] _4185;
    wire [7:0] _69;
    reg [7:0] _4176;
    wire [7:0] _4208;
    wire _4204;
    wire _4205;
    wire _4199;
    wire _4206;
    wire [7:0] _4209;
    wire _71;
    wire [7:0] _4211;
    wire [7:0] _72;
    reg [7:0] _4202;
    wire [39:0] _4212;
    wire _4372;
    wire _4373;
    wire _4370;
    wire _4374;
    reg [7:0] _4364;
    wire [7:0] _4355;
    wire [7:0] _4356;
    wire [7:0] _4357;
    reg [7:0] _4360;
    wire [7:0] _4342;
    wire [7:0] _74;
    wire [7:0] _4343;
    reg [7:0] _4346;
    wire [7:0] _4361;
    wire [7:0] _4365;
    wire _4367;
    wire _4368;
    wire _4339;
    wire _4340;
    wire _4337;
    wire _4341;
    wire _4333;
    wire [5:0] _4331;
    wire _4332;
    wire _4334;
    wire _4330;
    wire _4335;
    wire [3:0] f_trip_now;
    wire [3:0] _4376;
    wire [3:0] _4378;
    wire [3:0] _75;
    reg [3:0] trip_r;
    wire [31:0] _4417;
    wire [31:0] _4593;
    wire _4591;
    wire [31:0] _4594;
    wire _4583;
    wire [31:0] _4586;
    wire _4575;
    wire [31:0] _4578;
    wire _4567;
    wire [31:0] _4570;
    wire _4559;
    wire [31:0] _4562;
    wire _4551;
    wire [31:0] _4554;
    wire _4543;
    wire [31:0] _4546;
    wire _4535;
    wire [31:0] _4538;
    wire _4527;
    wire [31:0] _4530;
    wire _4519;
    wire [31:0] _4522;
    wire _4511;
    wire [31:0] _4514;
    wire _4503;
    wire [31:0] _4506;
    wire _4495;
    wire [31:0] _4498;
    wire _4487;
    wire [31:0] _4490;
    wire _4479;
    wire [31:0] _4482;
    wire _4471;
    wire [31:0] _4474;
    wire _4463;
    wire [31:0] _4466;
    wire _4455;
    wire [31:0] _4458;
    wire _4447;
    wire [31:0] _4450;
    wire _4439;
    wire [31:0] _4442;
    wire [7:0] _4431;
    wire [5:0] _4430;
    wire [1:0] _4428;
    wire [1:0] _4429;
    wire [19:0] _4432;
    wire [31:0] _4434;
    wire [31:0] _4435;
    wire [30:0] _4436;
    wire [31:0] _4438;
    wire [31:0] _4443;
    wire [30:0] _4444;
    wire [31:0] _4446;
    wire [31:0] _4451;
    wire [30:0] _4452;
    wire [31:0] _4454;
    wire [31:0] _4459;
    wire [30:0] _4460;
    wire [31:0] _4462;
    wire [31:0] _4467;
    wire [30:0] _4468;
    wire [31:0] _4470;
    wire [31:0] _4475;
    wire [30:0] _4476;
    wire [31:0] _4478;
    wire [31:0] _4483;
    wire [30:0] _4484;
    wire [31:0] _4486;
    wire [31:0] _4491;
    wire [30:0] _4492;
    wire [31:0] _4494;
    wire [31:0] _4499;
    wire [30:0] _4500;
    wire [31:0] _4502;
    wire [31:0] _4507;
    wire [30:0] _4508;
    wire [31:0] _4510;
    wire [31:0] _4515;
    wire [30:0] _4516;
    wire [31:0] _4518;
    wire [31:0] _4523;
    wire [30:0] _4524;
    wire [31:0] _4526;
    wire [31:0] _4531;
    wire [30:0] _4532;
    wire [31:0] _4534;
    wire [31:0] _4539;
    wire [30:0] _4540;
    wire [31:0] _4542;
    wire [31:0] _4547;
    wire [30:0] _4548;
    wire [31:0] _4550;
    wire [31:0] _4555;
    wire [30:0] _4556;
    wire [31:0] _4558;
    wire [31:0] _4563;
    wire [30:0] _4564;
    wire [31:0] _4566;
    wire [31:0] _4571;
    wire [30:0] _4572;
    wire [31:0] _4574;
    wire [31:0] _4579;
    wire [30:0] _4580;
    wire [31:0] _4582;
    wire [31:0] _4587;
    wire [30:0] _4588;
    wire [31:0] _4590;
    wire [31:0] _4595;
    wire _4415;
    wire [31:0] _4596;
    reg _4381;
    wire _4382;
    wire [31:0] _4598;
    wire [31:0] _77;
    reg [31:0] _4418;
    wire _3639;
    wire _3651;
    wire _3591;
    wire _3603;
    wire _4604;
    wire _4603;
    wire _4605;
    wire _4610;
    wire _4612;
    wire _79;
    reg _4608;
    wire _4628;
    wire _4633;
    wire _4635;
    wire _81;
    reg _4631;
    wire [1:0] _4636;
    wire [2:0] _4704;
    wire [2:0] _4706;
    wire [2:0] _86;
    reg [2:0] _4703;
    wire _4699;
    wire [2:0] _4689;
    wire [2:0] _4686;
    wire [2:0] _4690;
    wire [2:0] _4682;
    wire [2:0] _4683;
    wire [2:0] _4691;
    wire _4674;
    wire _4670;
    wire _4671;
    wire _4672;
    wire _4673;
    wire _4675;
    wire _4676;
    wire _4663;
    wire _4664;
    wire _4662;
    wire _4665;
    wire _4666;
    wire _4667;
    wire _4659;
    wire _4660;
    wire [1:0] _89;
    wire _4657;
    wire _4658;
    wire _4661;
    wire _4668;
    wire _90;
    reg f_tw_v;
    wire _4653;
    wire _4654;
    wire _91;
    reg f_s2_v;
    wire _4649;
    wire _4650;
    wire _4648;
    wire _4651;
    wire _4646;
    wire _93;
    wire _95;
    wire _4645;
    wire _4647;
    wire _4652;
    wire _4655;
    wire _4643;
    wire _97;
    wire _99;
    wire _4637;
    wire _4638;
    wire _4639;
    wire _4640;
    wire _4641;
    wire _4642;
    wire _4644;
    wire _4656;
    wire _4669;
    wire _4677;
    wire [2:0] _4692;
    wire _4694;
    wire _4695;
    wire _4700;
    wire _4708;
    wire _101;
    wire _4710;
    wire _102;
    reg _4698;
    wire _4757;
    wire _4197;
    wire [7:0] _4712;
    wire [7:0] _4713;
    wire [7:0] _4715;
    wire [7:0] _104;
    reg [7:0] _2226;
    wire _4722;
    wire _4724;
    wire _106;
    wire _714;
    wire _715;
    wire [23:0] _707;
    wire [23:0] _4718;
    wire [23:0] _4717;
    wire [23:0] _4719;
    wire [23:0] _4720;
    wire [23:0] _107;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _708;
    wire _703;
    wire _709;
    wire _710;
    wire _716;
    wire _4725;
    wire _4727;
    wire _108;
    reg tr_full;
    wire [7:0] _110;
    wire [7:0] _697;
    wire [7:0] _698;
    wire _700;
    wire _701;
    wire _4729;
    wire _4731;
    wire _111;
    reg f_tr_first;
    wire _686;
    wire _681;
    wire _682;
    wire _687;
    wire _702;
    wire _4196;
    wire _4198;
    wire _4194;
    wire _4188;
    wire [24:0] _1917;
    reg [2:0] _1915;
    wire _4738;
    wire [12:0] _4734;
    reg [1:0] _1923;
    reg [15:0] _1924;
    wire _4733;
    wire [12:0] _4736;
    wire [24:0] _4739;
    wire [24:0] _4740;
    wire [24:0] _112;
    reg [24:0] f_wt_d;
    wire [7:0] _4741;
    wire [7:0] _4742;
    wire [7:0] _113;
    reg [7:0] f_s1_addr;
    wire _2149;
    wire [6:0] _2146;
    wire [6:0] _2147;
    wire [6:0] _2138;
    wire [6:0] _2133;
    wire [6:0] _2139;
    wire _2132;
    wire [6:0] _2148;
    wire [7:0] f_cov_addr;
    wire _2154;
    wire _4747;
    wire _4743;
    wire _4744;
    wire _729;
    wire _730;
    wire _4191;
    wire _4192;
    wire _115;
    wire _4190;
    wire _4193;
    wire _4745;
    wire _116;
    reg f_wt_v;
    wire _4746;
    wire _4748;
    wire _117;
    reg f_s1_v;
    wire _2131;
    wire _2155;
    wire _4186;
    wire _4749;
    wire _118;
    reg f_tr_on;
    wire _2129;
    wire _2128;
    wire f_cov_fire;
    wire _4187;
    wire _4189;
    wire f_cov_drop;
    wire _4750;
    wire _4755;
    wire _4758;
    wire _119;
    reg _4753;
    wire _4765;
    wire _4173;
    wire _4763;
    wire _4766;
    wire _121;
    reg _4761;
    wire _4784;
    wire _4767;
    wire f_pkt_drop1;
    wire _123;
    wire _4769;
    wire f_pkt_drop0;
    wire _124;
    wire _4776;
    wire _4774;
    wire _4155;
    wire _4148;
    wire _4156;
    wire _4112;
    wire _4108;
    wire _4113;
    wire _4771;
    wire _125;
    wire _4772;
    wire _4773;
    wire _4775;
    wire _4777;
    wire _4782;
    wire _4785;
    wire _126;
    reg _4780;
    wire _4796;
    wire _4786;
    wire _4787;
    wire _4792;
    wire _130;
    wire _4794;
    wire _4797;
    wire _131;
    reg _4790;
    wire _4838;
    wire _4819;
    wire _4807;
    wire _4809;
    wire _4805;
    wire _4811;
    wire _4812;
    wire _4813;
    reg _4800;
    wire _132;
    wire _4801;
    wire _133;
    wire _4803;
    wire _4814;
    wire _4816;
    wire _134;
    reg _4820;
    wire _135;
    wire _4835;
    wire [4:0] _137;
    wire [5:0] _4828;
    wire _4829;
    wire _4830;
    wire _139;
    wire _4831;
    wire [4:0] _4823;
    wire [4:0] _4821;
    wire [4:0] _141;
    wire _4822;
    wire [4:0] _4824;
    wire [5:0] _4825;
    wire _4826;
    wire _4827;
    wire _4832;
    wire _4836;
    wire _4837;
    wire _4839;
    wire _4840;
    wire [31:0] _144;
    wire _4841;
    wire _4842;
    wire [31:0] _4844;
    wire _5499;
    wire _5500;
    wire [47:0] _5497;
    reg [47:0] _5501;
    wire _5493;
    wire _5494;
    reg [47:0] _5495;
    wire _5487;
    wire _5488;
    reg [47:0] _5489;
    wire [1:0] _4851;
    wire [1:0] _4852;
    wire [1:0] _147;
    reg [1:0] _4849;
    wire _5481;
    wire _5482;
    wire [30:0] _5455;
    wire [3:0] _5451;
    wire [27:0] _4860;
    wire [27:0] _4862;
    wire [27:0] _4863;
    wire [3:0] _4856;
    wire _4858;
    wire [27:0] _4864;
    wire [27:0] _148;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _5448;
    wire [3:0] _5445;
    reg [2:0] _4894;
    wire [2:0] _4886;
    wire [2:0] _4887;
    wire [2:0] _4880;
    wire _4876;
    wire _4877;
    wire _4874;
    wire _4878;
    wire [2:0] _4881;
    wire _4871;
    wire _4872;
    wire _4869;
    wire _4868;
    wire _4870;
    wire _4873;
    wire [2:0] _4883;
    wire [2:0] _4884;
    wire _4867;
    wire [2:0] _4885;
    wire _4866;
    wire [2:0] _4888;
    wire [2:0] _149;
    reg [2:0] _4891;
    wire [2:0] _4895;
    wire [2:0] _150;
    wire _5436;
    wire [2:0] _5438;
    reg [2:0] _4924;
    wire [2:0] _4916;
    wire [2:0] _4917;
    wire [2:0] _4910;
    wire _4906;
    wire _4907;
    wire _4904;
    wire _4908;
    wire [2:0] _4911;
    wire _4901;
    wire _4902;
    wire _4899;
    wire _4898;
    wire _4900;
    wire _4903;
    wire [2:0] _4913;
    wire [2:0] _4914;
    wire _4897;
    wire [2:0] _4915;
    wire _4896;
    wire [2:0] _4918;
    wire [2:0] _151;
    reg [2:0] _4921;
    wire [2:0] _4925;
    wire [2:0] _152;
    wire _5433;
    wire [2:0] _5435;
    wire [2:0] _5439;
    reg [2:0] _4954;
    wire [2:0] _4946;
    wire [2:0] _4947;
    wire [2:0] _4940;
    wire _4936;
    wire _4937;
    wire _4934;
    wire _4938;
    wire [2:0] _4941;
    wire _4931;
    wire _4932;
    wire _4929;
    wire _4928;
    wire _4930;
    wire _4933;
    wire [2:0] _4943;
    wire [2:0] _4944;
    wire _4927;
    wire [2:0] _4945;
    wire _4926;
    wire [2:0] _4948;
    wire [2:0] _153;
    reg [2:0] _4951;
    wire [2:0] _4955;
    wire [2:0] _154;
    wire _5429;
    wire [2:0] _5431;
    reg [2:0] _4984;
    wire [2:0] _4976;
    wire [2:0] _4977;
    wire [2:0] _4970;
    wire _4966;
    wire _4967;
    wire _4964;
    wire _4968;
    wire [2:0] _4971;
    wire _4961;
    wire _4962;
    wire _4959;
    wire _4958;
    wire _4960;
    wire _4963;
    wire [2:0] _4973;
    wire [2:0] _4974;
    wire _4957;
    wire [2:0] _4975;
    wire _4956;
    wire [2:0] _4978;
    wire [2:0] _155;
    reg [2:0] _4981;
    wire [2:0] _4985;
    wire [2:0] _156;
    wire _5426;
    wire [2:0] _5428;
    wire [2:0] _5432;
    wire [2:0] _5440;
    reg [2:0] _5014;
    wire [2:0] _5006;
    wire [2:0] _5007;
    wire [2:0] _5000;
    wire _4996;
    wire _4997;
    wire _4994;
    wire _4998;
    wire [2:0] _5001;
    wire _4991;
    wire _4992;
    wire _4989;
    wire _4988;
    wire _4990;
    wire _4993;
    wire [2:0] _5003;
    wire [2:0] _5004;
    wire _4987;
    wire [2:0] _5005;
    wire _4986;
    wire [2:0] _5008;
    wire [2:0] _157;
    reg [2:0] _5011;
    wire [2:0] _5015;
    wire [2:0] _158;
    wire _5421;
    wire [2:0] _5423;
    reg [2:0] _5044;
    wire [2:0] _5036;
    wire [2:0] _5037;
    wire [2:0] _5030;
    wire _5026;
    wire _5027;
    wire _5024;
    wire _5028;
    wire [2:0] _5031;
    wire _5021;
    wire _5022;
    wire _5019;
    wire _5018;
    wire _5020;
    wire _5023;
    wire [2:0] _5033;
    wire [2:0] _5034;
    wire _5017;
    wire [2:0] _5035;
    wire _5016;
    wire [2:0] _5038;
    wire [2:0] _159;
    reg [2:0] _5041;
    wire [2:0] _5045;
    wire [2:0] _160;
    wire _5418;
    wire [2:0] _5420;
    wire [2:0] _5424;
    reg [2:0] _5074;
    wire [2:0] _5066;
    wire [2:0] _5067;
    wire [2:0] _5060;
    wire _5056;
    wire _5057;
    wire _5054;
    wire _5058;
    wire [2:0] _5061;
    wire _5051;
    wire _5052;
    wire _5049;
    wire _5048;
    wire _5050;
    wire _5053;
    wire [2:0] _5063;
    wire [2:0] _5064;
    wire _5047;
    wire [2:0] _5065;
    wire _5046;
    wire [2:0] _5068;
    wire [2:0] _161;
    reg [2:0] _5071;
    wire [2:0] _5075;
    wire [2:0] _162;
    wire _5414;
    wire [2:0] _5416;
    reg [2:0] _5104;
    wire [2:0] _5096;
    wire [2:0] _5097;
    wire [2:0] _5090;
    wire _5086;
    wire _5087;
    wire _5084;
    wire _5088;
    wire [2:0] _5091;
    wire _5081;
    wire _5082;
    wire _5079;
    wire _5078;
    wire _5080;
    wire _5083;
    wire [2:0] _5093;
    wire [2:0] _5094;
    wire _5077;
    wire [2:0] _5095;
    wire _5076;
    wire [2:0] _5098;
    wire [2:0] _163;
    reg [2:0] _5101;
    wire [2:0] _5105;
    wire [2:0] _164;
    wire _5411;
    wire [2:0] _5413;
    wire [2:0] _5417;
    wire [2:0] _5425;
    wire [2:0] _5441;
    wire _5406;
    wire _5405;
    wire _5407;
    wire _5403;
    wire _5402;
    wire _5404;
    wire _5408;
    wire _5399;
    wire _5398;
    wire _5400;
    wire _5396;
    wire _5395;
    wire _5397;
    wire _5401;
    wire _5409;
    wire [2:0] _5442;
    reg [2:0] _5133;
    wire [2:0] _5125;
    wire [2:0] _5126;
    wire [2:0] _5119;
    wire _5115;
    wire _5116;
    wire _5113;
    wire _5117;
    wire [2:0] _5120;
    wire _5110;
    wire _5111;
    wire _5109;
    wire _5112;
    wire [2:0] _5122;
    wire [2:0] _5123;
    wire _5107;
    wire [2:0] _5124;
    wire _5106;
    wire [2:0] _5127;
    wire [2:0] _165;
    reg [2:0] _5130;
    wire [2:0] _5134;
    wire [2:0] _166;
    wire _5384;
    wire _5383;
    wire _5385;
    wire [2:0] _5387;
    reg [2:0] _5162;
    wire [2:0] _5154;
    wire [2:0] _5155;
    wire [2:0] _5148;
    wire _5144;
    wire _5145;
    wire _5142;
    wire _5146;
    wire [2:0] _5149;
    wire _5139;
    wire _5140;
    wire _5138;
    wire _5141;
    wire [2:0] _5151;
    wire [2:0] _5152;
    wire _5136;
    wire [2:0] _5153;
    wire _5135;
    wire [2:0] _5156;
    wire [2:0] _167;
    reg [2:0] _5159;
    wire [2:0] _5163;
    wire [2:0] _168;
    wire _5379;
    wire _5378;
    wire _5380;
    wire [2:0] _5382;
    wire _5388;
    wire [2:0] _5389;
    reg [2:0] _5191;
    wire [2:0] _5183;
    wire [2:0] _5184;
    wire [2:0] _5177;
    wire _5173;
    wire _5174;
    wire _5171;
    wire _5175;
    wire [2:0] _5178;
    wire _5168;
    wire _5169;
    wire _5167;
    wire _5170;
    wire [2:0] _5180;
    wire [2:0] _5181;
    wire _5165;
    wire [2:0] _5182;
    wire _5164;
    wire [2:0] _5185;
    wire [2:0] _169;
    reg [2:0] _5188;
    wire [2:0] _5192;
    wire [2:0] _170;
    wire _5372;
    wire _5371;
    wire _5373;
    wire [2:0] _5375;
    reg [2:0] _5220;
    wire [2:0] _5212;
    wire [2:0] _5213;
    wire [2:0] _5206;
    wire _5202;
    wire _5203;
    wire _5200;
    wire _5204;
    wire [2:0] _5207;
    wire _5197;
    wire _5198;
    wire _5196;
    wire _5199;
    wire [2:0] _5209;
    wire [2:0] _5210;
    wire _5194;
    wire [2:0] _5211;
    wire _5193;
    wire [2:0] _5214;
    wire [2:0] _171;
    reg [2:0] _5217;
    wire [2:0] _5221;
    wire [2:0] _172;
    wire _5367;
    wire _5366;
    wire _5368;
    wire [2:0] _5370;
    wire _5376;
    wire [2:0] _5377;
    wire _5390;
    wire [2:0] _5391;
    reg [2:0] _5249;
    wire [2:0] _5241;
    wire [2:0] _5242;
    wire [2:0] _5235;
    wire _5231;
    wire _5232;
    wire _5229;
    wire _5233;
    wire [2:0] _5236;
    wire _5226;
    wire _5227;
    wire _5225;
    wire _5228;
    wire [2:0] _5238;
    wire [2:0] _5239;
    wire _5223;
    wire [2:0] _5240;
    wire _5222;
    wire [2:0] _5243;
    wire [2:0] _173;
    reg [2:0] _5246;
    wire [2:0] _5250;
    wire [2:0] _174;
    wire _5358;
    wire _5357;
    wire _5359;
    wire [2:0] _5361;
    reg [2:0] _5278;
    wire [2:0] _5270;
    wire [2:0] _5271;
    wire [2:0] _5264;
    wire _5260;
    wire _5261;
    wire _5258;
    wire _5262;
    wire [2:0] _5265;
    wire _5255;
    wire _5256;
    wire _5254;
    wire _5257;
    wire [2:0] _5267;
    wire [2:0] _5268;
    wire _5252;
    wire [2:0] _5269;
    wire _5251;
    wire [2:0] _5272;
    wire [2:0] _175;
    reg [2:0] _5275;
    wire [2:0] _5279;
    wire [2:0] _176;
    wire _5353;
    wire _5352;
    wire _5354;
    wire [2:0] _5356;
    wire _5362;
    wire [2:0] _5363;
    reg [2:0] _5307;
    wire [2:0] _5299;
    wire [2:0] _5300;
    wire [2:0] _5293;
    wire _5289;
    wire _5290;
    wire _5287;
    wire _5291;
    wire [2:0] _5294;
    wire _5284;
    wire _5285;
    wire _5283;
    wire _5286;
    wire [2:0] _5296;
    wire [2:0] _5297;
    wire _5281;
    wire [2:0] _5298;
    wire _5280;
    wire [2:0] _5301;
    wire [2:0] _177;
    reg [2:0] _5304;
    wire [2:0] _5308;
    wire [2:0] _178;
    wire _5346;
    wire _5345;
    wire _5347;
    wire [2:0] _5349;
    reg [2:0] _5336;
    wire [2:0] _5328;
    wire [2:0] _5329;
    wire [2:0] _5322;
    wire _5318;
    wire _5319;
    wire _5316;
    wire _5320;
    wire [2:0] _5323;
    wire _5313;
    wire _5314;
    wire _5312;
    wire _5315;
    wire [2:0] _5325;
    wire [2:0] _5326;
    wire _5310;
    wire [2:0] _5327;
    wire _5309;
    wire [2:0] _5330;
    wire [2:0] _179;
    reg [2:0] _5333;
    wire [2:0] _5337;
    wire [2:0] _180;
    wire _5341;
    wire _5340;
    wire _5342;
    wire [2:0] _5344;
    wire _5350;
    wire [2:0] _5351;
    wire _5364;
    wire [2:0] _5365;
    wire _5392;
    wire [2:0] _5393;
    wire [2:0] _5394;
    wire [2:0] _5443;
    wire [3:0] _5444;
    wire [3:0] _5446;
    wire [3:0] _5338;
    wire _5447;
    wire [27:0] _5450;
    wire [31:0] _5452;
    wire _5453;
    wire _5454;
    wire [47:0] _5456;
    reg [47:0] _5459;
    wire [47:0] _181;
    reg [47:0] _5483;
    wire [1:0] _5476;
    wire [2:0] _5466;
    wire [2:0] _5464;
    wire [2:0] _5467;
    wire _4172;
    wire _4845;
    wire _4846;
    wire _5462;
    wire [2:0] _5468;
    reg [2:0] _5471;
    wire [2:0] _182;
    wire _4834;
    wire _5460;
    wire _184;
    wire _5461;
    wire [1:0] _5477;
    wire [1:0] _185;
    reg [1:0] _5474;
    reg [47:0] _5502;
    wire [4:0] _5714;
    wire _5715;
    wire _5716;
    reg [7:0] _5717;
    wire [4:0] _5708;
    wire _5709;
    wire _5710;
    reg [7:0] _5711;
    wire [4:0] _5702;
    wire _5703;
    wire _5704;
    reg [7:0] _5705;
    wire [4:0] _5696;
    wire _5697;
    wire _5698;
    reg [7:0] _5699;
    wire [4:0] _5690;
    wire _5691;
    wire _5692;
    reg [7:0] _5693;
    wire [4:0] _5684;
    wire _5685;
    wire _5686;
    reg [7:0] _5687;
    wire [4:0] _5678;
    wire _5679;
    wire _5680;
    reg [7:0] _5681;
    wire [4:0] _5672;
    wire _5673;
    wire _5674;
    reg [7:0] _5675;
    wire [4:0] _5666;
    wire _5667;
    wire _5668;
    reg [7:0] _5669;
    wire [4:0] _5660;
    wire _5661;
    wire _5662;
    reg [7:0] _5663;
    wire [4:0] _5654;
    wire _5655;
    wire _5656;
    reg [7:0] _5657;
    wire [4:0] _5648;
    wire _5649;
    wire _5650;
    reg [7:0] _5651;
    wire [4:0] _5642;
    wire _5643;
    wire _5644;
    reg [7:0] _5645;
    wire [4:0] _5636;
    wire _5637;
    wire _5638;
    reg [7:0] _5639;
    wire [4:0] _5630;
    wire _5631;
    wire _5632;
    reg [7:0] _5633;
    wire [4:0] _5624;
    wire _5625;
    wire _5626;
    reg [7:0] _5627;
    wire [4:0] _5618;
    wire _5619;
    wire _5620;
    reg [7:0] _5621;
    wire [4:0] _5612;
    wire _5613;
    wire _5614;
    reg [7:0] _5615;
    wire [4:0] _5606;
    wire _5607;
    wire _5608;
    reg [7:0] _5609;
    wire [4:0] _5600;
    wire _5601;
    wire _5602;
    reg [7:0] _5603;
    wire [4:0] _5594;
    wire _5595;
    wire _5596;
    reg [7:0] _5597;
    wire [4:0] _5588;
    wire _5589;
    wire _5590;
    reg [7:0] _5591;
    wire [4:0] _5582;
    wire _5583;
    wire _5584;
    reg [7:0] _5585;
    wire [4:0] _5576;
    wire _5577;
    wire _5578;
    reg [7:0] _5579;
    wire [4:0] _5570;
    wire _5571;
    wire _5572;
    reg [7:0] _5573;
    wire [4:0] _5564;
    wire _5565;
    wire _5566;
    reg [7:0] _5567;
    wire [4:0] _5558;
    wire _5559;
    wire _5560;
    reg [7:0] _5561;
    wire [4:0] _5552;
    wire _5553;
    wire _5554;
    reg [7:0] _5555;
    wire [4:0] _5546;
    wire _5547;
    wire _5548;
    reg [7:0] _5549;
    wire [4:0] _5540;
    wire _5541;
    wire _5542;
    reg [7:0] _5543;
    wire _5535;
    wire _5536;
    reg [7:0] _5537;
    wire [4:0] _5515;
    wire [4:0] _5516;
    wire [4:0] _5510;
    wire [4:0] _5511;
    wire [4:0] _5517;
    reg [4:0] _5520;
    wire [4:0] _188;
    wire _5529;
    wire _5530;
    reg [7:0] _5531;
    wire [4:0] _5524;
    wire [4:0] _5525;
    wire [4:0] _189;
    reg [4:0] _5514;
    reg [7:0] _5718;
    wire [31:0] _5719;
    wire [31:0] _5720;
    wire [31:0] _193;
    reg [31:0] ts_reg;
    wire [1:0] _4419;
    wire [1:0] _4421;
    reg [1:0] _4424;
    reg _4414;
    reg [1:0] _4427;
    reg _4385;
    wire [127:0] _5727;
    wire [127:0] _5726;
    wire [127:0] _5725;
    wire [127:0] _5724;
    wire [511:0] _5728;
    wire _5729;
    wire [1:0] _5721;
    wire _5723;
    wire _5730;
    wire [5:0] _5731;
    wire [1:0] _5732;
    wire _5734;
    wire [1:0] _5735;
    wire _5737;
    wire _5738;
    wire [7:0] _6009;
    wire [7:0] _6010;
    wire [7:0] _4352;
    wire [7:0] _4353;
    wire _5993;
    wire [1:0] _5989;
    wire _5991;
    wire _5994;
    wire _5987;
    wire [1:0] _5983;
    wire _5985;
    wire _5988;
    wire _5981;
    wire [1:0] _5977;
    wire _5979;
    wire _5982;
    wire _5975;
    wire [1:0] _5971;
    wire _5973;
    wire _5976;
    wire _5969;
    wire [1:0] _5965;
    wire _5967;
    wire _5970;
    wire _5963;
    wire [1:0] _5959;
    wire _5961;
    wire _5964;
    wire _5957;
    wire [1:0] _5953;
    wire _5955;
    wire _5958;
    wire _5951;
    wire [1:0] _5947;
    wire _5949;
    wire _5952;
    wire [7:0] _5995;
    wire _5943;
    wire [1:0] _5939;
    wire _5941;
    wire _5944;
    wire _5937;
    wire [1:0] _5933;
    wire _5935;
    wire _5938;
    wire _5931;
    wire [1:0] _5927;
    wire _5929;
    wire _5932;
    wire _5925;
    wire [1:0] _5921;
    wire _5923;
    wire _5926;
    wire _5919;
    wire [1:0] _5915;
    wire _5917;
    wire _5920;
    wire _5913;
    wire [1:0] _5909;
    wire _5911;
    wire _5914;
    wire _5907;
    wire [1:0] _5903;
    wire _5905;
    wire _5908;
    wire _5901;
    wire [1:0] _5897;
    wire _5899;
    wire _5902;
    wire [7:0] _5945;
    wire _5894;
    wire [1:0] _5890;
    wire _5892;
    wire _5895;
    wire _5888;
    wire [1:0] _5884;
    wire _5886;
    wire _5889;
    wire _5882;
    wire [1:0] _5878;
    wire _5880;
    wire _5883;
    wire _5876;
    wire [1:0] _5872;
    wire _5874;
    wire _5877;
    wire _5870;
    wire [1:0] _5866;
    wire _5868;
    wire _5871;
    wire _5864;
    wire [1:0] _5860;
    wire _5862;
    wire _5865;
    wire _5858;
    wire [1:0] _5854;
    wire _5856;
    wire _5859;
    wire _5852;
    wire [1:0] _5848;
    wire _5850;
    wire _5853;
    wire [7:0] _5896;
    wire _5845;
    wire [1:0] _5841;
    wire _5843;
    wire _5846;
    wire _5839;
    wire [1:0] _5835;
    wire _5837;
    wire _5840;
    wire _5833;
    wire [1:0] _5829;
    wire _5831;
    wire _5834;
    wire _5827;
    wire [1:0] _5823;
    wire _5825;
    wire _5828;
    wire _5821;
    wire [1:0] _5817;
    wire _5819;
    wire _5822;
    wire _5815;
    wire [1:0] _5811;
    wire _5813;
    wire _5816;
    wire _5809;
    wire [1:0] _5805;
    wire _5807;
    wire _5810;
    wire _5803;
    wire [1:0] _5799;
    wire _5801;
    wire _5804;
    wire [7:0] _5847;
    wire _5796;
    wire [1:0] _5792;
    wire _5794;
    wire _5797;
    wire _5790;
    wire [1:0] _5786;
    wire _5788;
    wire _5791;
    wire _5784;
    wire [1:0] _5780;
    wire _5782;
    wire _5785;
    wire _5778;
    wire [1:0] _5774;
    wire _5776;
    wire _5779;
    wire _5772;
    wire [1:0] _5768;
    wire _5770;
    wire _5773;
    wire _5766;
    wire [1:0] _5762;
    wire _5764;
    wire _5767;
    wire _5760;
    wire [1:0] _5756;
    wire _5758;
    wire _5761;
    wire _5754;
    wire [1:0] _5750;
    wire _5752;
    wire _5755;
    wire [7:0] _5798;
    reg [7:0] _5946;
    wire [7:0] _5996;
    wire [7:0] _5997;
    wire [7:0] _5748;
    wire [7:0] _5749;
    wire [7:0] _5998;
    wire [7:0] _6000;
    wire _5741;
    reg [7:0] _5742;
    wire [7:0] _203;
    wire [7:0] _5743;
    wire [7:0] _204;
    wire [7:0] _6001;
    wire [7:0] _6003;
    wire [7:0] _6005;
    wire [7:0] _205;
    reg [7:0] _6008;
    wire [7:0] _206;
    wire [1:0] _4347;
    wire [3:0] _4348;
    wire [7:0] _4349;
    wire [7:0] _4350;
    wire [7:0] _4351;
    wire [7:0] f_poe;
    wire [7:0] _6011;
    wire [7:0] _209;
    wire [7:0] _9066;
    reg _4323;
    wire _4321;
    wire _4320;
    wire _4318;
    wire _4319;
    wire _4317;
    wire _4316;
    wire _4315;
    wire [2:0] _4314;
    reg _4322;
    wire _4313;
    wire _4324;
    reg _4311;
    wire _4309;
    wire _4308;
    wire _4306;
    wire _4307;
    wire _4305;
    wire _4304;
    wire _4303;
    wire [2:0] _4302;
    reg _4310;
    wire _4301;
    wire _4312;
    reg _4299;
    wire _4297;
    wire _4296;
    wire _4294;
    wire _4295;
    wire _4293;
    wire _4292;
    wire _4291;
    wire [2:0] _4290;
    reg _4298;
    wire _4289;
    wire _4300;
    reg _4287;
    wire _4285;
    wire _4284;
    wire _4282;
    wire _4283;
    wire _4281;
    wire _4280;
    wire _4279;
    wire [2:0] _4278;
    reg _4286;
    wire _4277;
    wire _4288;
    reg _4275;
    wire _4273;
    wire _4272;
    wire _4270;
    wire _4271;
    wire _4269;
    wire _4268;
    wire _4267;
    wire [2:0] _4266;
    reg _4274;
    wire _4265;
    wire _4276;
    reg _4263;
    wire _4261;
    wire _4260;
    wire _4258;
    wire _4259;
    wire _4257;
    wire _4256;
    wire _4255;
    wire [2:0] _4254;
    reg _4262;
    wire _4253;
    wire _4264;
    reg _4251;
    wire _4249;
    wire _4248;
    wire _4246;
    wire _4247;
    wire _4245;
    wire _4244;
    wire _4243;
    wire [2:0] _4242;
    reg _4250;
    wire _4241;
    wire _4252;
    wire _6030;
    wire _211;
    wire _6028;
    wire _6029;
    wire _6031;
    wire _6033;
    wire _212;
    reg _4237;
    wire _214;
    wire f_lane1_ck;
    wire _6052;
    wire _216;
    wire _6050;
    wire _6051;
    wire _6053;
    wire _6055;
    wire _217;
    reg _4233;
    wire _219;
    wire f_lane0_ck;
    reg _4239;
    wire _4229;
    wire _4228;
    wire _4226;
    wire _4227;
    wire _4225;
    wire _4224;
    wire [7:0] _4220;
    wire [7:0] _4221;
    wire [3:0] _9054;
    wire [7:0] _9056;
    wire [5:0] _9050;
    wire [7:0] _9052;
    wire [6:0] _9046;
    wire [7:0] _9048;
    wire _9045;
    wire [7:0] _9049;
    wire _9044;
    wire [7:0] _9053;
    wire _9043;
    wire [7:0] _9057;
    wire [7:0] _9058;
    wire [3:0] _3413;
    wire [7:0] _3415;
    wire [5:0] _3409;
    wire [7:0] _3411;
    wire [6:0] _3405;
    wire [7:0] _3407;
    wire [7:0] _3402;
    wire [7:0] _3401;
    reg [7:0] _3404;
    wire _3394;
    wire [7:0] _3408;
    wire _3393;
    wire [7:0] _3412;
    wire _3392;
    wire [7:0] _3416;
    wire _3379;
    wire f_a_tx_en;
    wire [7:0] _3417;
    wire [7:0] _5999;
    wire [7:0] _9041;
    wire [1:0] _9034;
    wire _9036;
    wire [1:0] _9031;
    wire _9033;
    wire [1:0] _9028;
    wire _9030;
    wire [1:0] _9025;
    wire _9027;
    wire [1:0] _9022;
    wire _9024;
    wire [1:0] _9019;
    wire _9021;
    wire [1:0] _9016;
    wire _9018;
    wire [1:0] _9013;
    wire _9015;
    wire [7:0] _9037;
    wire [1:0] _9008;
    wire _9010;
    wire [1:0] _9005;
    wire _9007;
    wire [1:0] _9002;
    wire _9004;
    wire [1:0] _8999;
    wire _9001;
    wire [1:0] _8996;
    wire _8998;
    wire [1:0] _8993;
    wire _8995;
    wire [1:0] _8990;
    wire _8992;
    wire [1:0] _8987;
    wire _8989;
    wire [7:0] _9011;
    wire [1:0] _8983;
    wire _8985;
    wire [1:0] _8980;
    wire _8982;
    wire [1:0] _8977;
    wire _8979;
    wire [1:0] _8974;
    wire _8976;
    wire [1:0] _8971;
    wire _8973;
    wire [1:0] _8968;
    wire _8970;
    wire [1:0] _8965;
    wire _8967;
    wire [1:0] _8962;
    wire _8964;
    wire [7:0] _8986;
    wire [1:0] _8958;
    wire _8960;
    wire [1:0] _8955;
    wire _8957;
    wire [1:0] _8952;
    wire _8954;
    wire [1:0] _8949;
    wire _8951;
    wire [1:0] _8946;
    wire _8948;
    wire [1:0] _8943;
    wire _8945;
    wire [1:0] _8940;
    wire _8942;
    wire [1:0] _8937;
    wire _8939;
    wire [7:0] _8961;
    wire [1:0] _8933;
    wire _8935;
    wire [1:0] _8930;
    wire _8932;
    wire [1:0] _8927;
    wire _8929;
    wire [1:0] _8924;
    wire _8926;
    wire [1:0] _8921;
    wire _8923;
    wire [1:0] _8918;
    wire _8920;
    wire [1:0] _8915;
    wire _8917;
    wire [1:0] _8912;
    wire _8914;
    wire [7:0] _8936;
    reg [7:0] _9012;
    wire [7:0] _9038;
    wire [7:0] _9039;
    wire [1:0] _3422;
    wire [3:0] _3423;
    wire [7:0] _3424;
    wire [7:0] _3425;
    wire [1:0] _3419;
    wire [3:0] _3420;
    wire [7:0] _3421;
    wire [7:0] _3426;
    wire [7:0] _3427;
    wire [1:0] _3373;
    wire _3375;
    wire _3376;
    wire [1:0] _3369;
    wire _3371;
    wire _3372;
    wire [1:0] _3365;
    wire _3367;
    wire _3368;
    wire [1:0] _3361;
    wire _3363;
    wire _3364;
    wire [1:0] _3357;
    wire _3359;
    wire _3360;
    wire [1:0] _3353;
    wire _3355;
    wire _3356;
    wire [1:0] _3349;
    wire _3351;
    wire _3352;
    wire [15:0] _3344;
    wire [1:0] _3345;
    wire _3347;
    wire _3348;
    wire [7:0] _3377;
    wire [1:0] _3338;
    wire _3340;
    wire _3341;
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
    wire [15:0] _3309;
    wire [1:0] _3310;
    wire _3312;
    wire _3313;
    wire [7:0] _3342;
    wire [1:0] _3304;
    wire _3306;
    wire _3307;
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
    wire [15:0] _3275;
    wire [1:0] _3276;
    wire _3278;
    wire _3279;
    wire [7:0] _3308;
    wire [1:0] _3270;
    wire _3272;
    wire _3273;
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
    wire [15:0] _3241;
    wire [1:0] _3242;
    wire _3244;
    wire _3245;
    wire [7:0] _3274;
    wire [1:0] _3236;
    wire _3238;
    wire _3239;
    wire [1:0] _3232;
    wire _3234;
    wire _3235;
    wire [1:0] _3228;
    wire _3230;
    wire _3231;
    wire [1:0] _3224;
    wire _3226;
    wire _3227;
    wire [1:0] _3220;
    wire _3222;
    wire _3223;
    wire [1:0] _3216;
    wire _3218;
    wire _3219;
    wire [1:0] _3212;
    wire _3214;
    wire _3215;
    wire [15:0] _3207;
    wire [1:0] _3208;
    wire _3210;
    wire _3211;
    wire [7:0] _3240;
    reg [7:0] _3343;
    wire [7:0] _3378;
    wire [7:0] f_a_mask;
    wire [7:0] _8910;
    wire [7:0] _8911;
    wire [7:0] _9040;
    wire [7:0] _9042;
    wire [7:0] _9059;
    wire _6058;
    reg [7:0] _6059;
    wire [7:0] _220;
    wire [7:0] _6060;
    wire [7:0] _221;
    wire _3204;
    wire f_drive;
    wire _5746;
    wire [7:0] _9060;
    wire _3812;
    reg _3815;
    wire _3816;
    wire _3806;
    reg _3809;
    wire _223;
    wire _225;
    wire _3803;
    wire _3804;
    wire [7:0] _3795;
    wire [7:0] _3794;
    wire [7:0] _3796;
    wire _3797;
    wire _3798;
    wire _6061;
    wire [6:0] _6062;
    wire [6:0] _226;
    reg [6:0] _2137;
    wire _3791;
    wire _3792;
    wire [6:0] _3788;
    wire _3789;
    wire [6:0] _2143;
    wire _6067;
    wire _6065;
    wire _6068;
    wire [6:0] _6070;
    wire _6063;
    wire [6:0] _6071;
    wire [6:0] _227;
    reg [6:0] _2145;
    wire [6:0] _3786;
    wire _3787;
    wire _3790;
    wire _3793;
    wire _3799;
    wire _3785;
    wire _3800;
    wire [7:0] _3781;
    wire _3782;
    wire _3783;
    wire [6:0] _3778;
    wire _3779;
    wire _6076;
    wire [6:0] _229;
    wire _6074;
    wire _6077;
    wire [6:0] _6079;
    wire _6072;
    wire [6:0] _6080;
    wire [6:0] _230;
    reg [6:0] _2142;
    wire [6:0] _3776;
    wire _3777;
    wire _3780;
    wire _3784;
    wire _3801;
    wire [31:0] _232;
    wire [31:0] _8901;
    wire [31:0] _6192;
    wire [30:0] _6190;
    wire [31:0] _6191;
    wire [31:0] _6193;
    wire [30:0] _6187;
    wire [31:0] _6188;
    wire [30:0] _6180;
    wire [31:0] _6181;
    wire [31:0] _6183;
    wire [30:0] _6177;
    wire [31:0] _6178;
    wire [30:0] _6170;
    wire [31:0] _6171;
    wire [31:0] _6173;
    wire [30:0] _6167;
    wire [31:0] _6168;
    wire [30:0] _6160;
    wire [31:0] _6161;
    wire [31:0] _6163;
    wire [30:0] _6157;
    wire [31:0] _6158;
    wire [30:0] _6150;
    wire [31:0] _6151;
    wire [31:0] _6153;
    wire [30:0] _6147;
    wire [31:0] _6148;
    wire [30:0] _6140;
    wire [31:0] _6141;
    wire [31:0] _6143;
    wire [30:0] _6137;
    wire [31:0] _6138;
    wire [30:0] _6130;
    wire [31:0] _6131;
    wire [31:0] _6133;
    wire [30:0] _6127;
    wire [31:0] _6128;
    wire [30:0] _6120;
    wire [31:0] _6121;
    wire [31:0] _6123;
    wire [30:0] _6117;
    wire [31:0] _6118;
    wire [7:0] _6111;
    wire [7:0] _6110;
    wire [7:0] _6109;
    wire [7:0] _6108;
    wire [7:0] _6107;
    wire [7:0] _6106;
    wire [7:0] _6105;
    wire [7:0] _6104;
    wire [7:0] _6103;
    wire [7:0] _6102;
    wire [7:0] _6101;
    wire [7:0] _6100;
    wire [7:0] _6099;
    wire [7:0] _6098;
    wire [7:0] _6097;
    wire [7:0] _6096;
    wire [3:0] _6093;
    wire [3:0] _6095;
    reg [7:0] _6112;
    wire [31:0] _6113;
    wire _6090;
    wire _6091;
    wire [31:0] _6195;
    wire [31:0] _6088;
    wire [31:0] _6196;
    wire [31:0] _233;
    reg [31:0] _6086;
    wire [31:0] _6114;
    wire _6115;
    wire [31:0] _6124;
    wire _6125;
    wire [31:0] _6134;
    wire _6135;
    wire [31:0] _6144;
    wire _6145;
    wire [31:0] _6154;
    wire _6155;
    wire [31:0] _6164;
    wire _6165;
    wire [31:0] _6174;
    wire _6175;
    wire [31:0] _6184;
    wire _6185;
    wire [31:0] _6194;
    wire [31:0] _8902;
    wire f_sw_match;
    wire _8904;
    wire _8906;
    wire _8895;
    wire _8896;
    wire _8898;
    wire _8900;
    wire [12:0] _6199;
    wire [12:0] _6200;
    wire [12:0] _6198;
    wire [12:0] _6201;
    wire [12:0] _234;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _8891;
    wire _236;
    wire _8885;
    wire _8886;
    wire _8887;
    wire _8888;
    wire _8893;
    wire _6082;
    wire _678;
    wire _673;
    wire _679;
    reg [1:0] _8881;
    wire [1:0] _8873;
    wire [1:0] _8869;
    wire _8860;
    wire [1:0] _8862;
    wire _8859;
    wire [1:0] _8864;
    wire _8858;
    wire [1:0] _8866;
    wire [1:0] _8867;
    wire [1:0] _8870;
    wire _8855;
    wire [1:0] _8857;
    wire _8853;
    wire [1:0] _8871;
    wire _8852;
    wire [1:0] _8874;
    wire _8848;
    wire _8846;
    wire _8849;
    wire _8850;
    wire _2121;
    wire _2122;
    wire _2119;
    wire _2123;
    wire [7:0] _2114;
    wire [7:0] _2113;
    wire [7:0] _2115;
    wire _2117;
    wire _2124;
    wire _2112;
    wire _2125;
    wire [7:0] _2107;
    wire _2109;
    wire _2100;
    wire [15:0] _2095;
    wire _2096;
    wire _2097;
    wire _2094;
    wire _2098;
    wire _2101;
    wire _2093;
    wire _2102;
    wire _2090;
    wire _2086;
    wire _2087;
    wire _2084;
    wire _2088;
    wire _2091;
    wire _2082;
    wire [15:0] _2077;
    wire _2078;
    wire _2075;
    wire _2079;
    wire _2073;
    wire _2080;
    wire _2083;
    wire [1:0] _2072;
    reg _2103;
    wire _2070;
    wire _2068;
    wire _2071;
    wire _2104;
    wire _2061;
    wire _2060;
    wire _2062;
    wire _2063;
    wire _2064;
    wire [3:0] _2058;
    reg _2065;
    wire _2066;
    wire [15:0] _2050;
    wire [15:0] _2049;
    wire [15:0] _2051;
    wire [14:0] _2047;
    wire [14:0] _2046;
    wire _2048;
    wire [15:0] _2053;
    wire _2055;
    wire [16:0] _2040;
    reg [16:0] _2041;
    wire [15:0] _2030;
    wire [15:0] _2029;
    wire [15:0] _2031;
    wire [14:0] _2025;
    wire [14:0] _2024;
    wire _2022;
    wire _2023;
    wire [14:0] _2026;
    wire _2028;
    wire [15:0] _2033;
    wire [16:0] _2034;
    wire [16:0] _2035;
    reg [16:0] _2038;
    wire [16:0] _2042;
    wire _2043;
    wire _2044;
    wire [15:0] _2016;
    wire [14:0] _2014;
    wire [15:0] _2015;
    wire _2013;
    wire [15:0] _2017;
    wire _2019;
    reg [16:0] _2009;
    wire [13:0] _2001;
    wire [16:0] _2002;
    wire [15:0] _1998;
    wire [14:0] _1995;
    wire [14:0] _1994;
    wire _1992;
    wire _1993;
    wire [14:0] _1996;
    wire [15:0] _1997;
    wire _1989;
    wire _1988;
    wire _1986;
    wire _1987;
    wire _1990;
    wire [15:0] _1999;
    wire [16:0] _2000;
    wire [16:0] _2003;
    reg [16:0] _2006;
    wire [16:0] _2010;
    wire [16:0] _1984;
    wire _2011;
    wire _2012;
    wire _2020;
    wire _2045;
    wire [1:0] _1922;
    reg [15:0] _1981;
    wire _1983;
    wire _2056;
    wire [7:0] _1975;
    wire _1977;
    wire _1978;
    wire _1974;
    wire _1979;
    wire [7:0] _1968;
    wire [7:0] _1966;
    wire [7:0] _1967;
    wire [7:0] _1969;
    wire _1971;
    wire _1972;
    wire _1980;
    wire _2057;
    wire _2067;
    wire _2105;
    wire _2106;
    wire _2110;
    wire _2111;
    wire f_fire3;
    wire _1425;
    wire _1426;
    wire _1423;
    wire _1427;
    wire [7:0] _1418;
    wire [7:0] _1417;
    wire [7:0] _1419;
    wire _1421;
    wire _1428;
    wire _1416;
    wire _1429;
    wire [7:0] _1359;
    wire _1361;
    wire _1350;
    wire _1346;
    wire _1347;
    wire _1344;
    wire _1348;
    wire _1351;
    wire _1343;
    wire _1352;
    wire _1332;
    wire _1328;
    wire _1329;
    wire _1326;
    wire _1330;
    wire _1333;
    wire _1324;
    wire [15:0] _1319;
    wire _1320;
    wire _1310;
    wire _1321;
    wire _1308;
    wire _1322;
    wire _1325;
    wire [1:0] _1307;
    reg _1353;
    wire _1305;
    wire _1303;
    wire _1306;
    wire _1354;
    wire _1138;
    wire _1137;
    wire _1139;
    wire _1140;
    wire _1141;
    wire [3:0] _1135;
    reg _1298;
    wire _1299;
    wire [15:0] _1127;
    wire [15:0] _1126;
    wire [15:0] _1128;
    wire [14:0] _1123;
    wire _1125;
    wire [15:0] _1130;
    wire _1132;
    reg [16:0] _1118;
    wire [15:0] _1107;
    wire [15:0] _1106;
    wire [15:0] _1108;
    wire [14:0] _1102;
    wire [14:0] _1101;
    wire _1099;
    wire _1100;
    wire [14:0] _1103;
    wire _1105;
    wire [15:0] _1110;
    wire [16:0] _1111;
    wire [16:0] _1112;
    reg [16:0] _1115;
    wire [16:0] _1119;
    wire _1120;
    wire _1121;
    wire [15:0] _1093;
    wire [14:0] _1091;
    wire [15:0] _1092;
    wire _1090;
    wire [15:0] _1094;
    wire _1096;
    reg [16:0] _1086;
    wire [16:0] _1079;
    wire [15:0] _797;
    wire [14:0] _794;
    wire [14:0] _793;
    wire _791;
    wire _792;
    wire [14:0] _795;
    wire [15:0] _796;
    wire _788;
    wire _783;
    wire _781;
    wire _782;
    wire _789;
    wire [15:0] _798;
    wire [16:0] _799;
    wire [16:0] _1080;
    reg [16:0] _1083;
    wire [16:0] _1087;
    wire [16:0] _771;
    wire _1088;
    wire _1089;
    wire _1097;
    wire _1122;
    wire [1:0] _766;
    reg [15:0] _767;
    wire _769;
    wire _1133;
    wire [7:0] _760;
    wire _762;
    wire _763;
    wire _748;
    wire _764;
    wire [7:0] _741;
    wire [7:0] _739;
    wire [7:0] _740;
    wire [7:0] _742;
    wire _744;
    wire [5:0] _736;
    wire [127:0] _8839;
    reg [127:0] _8840;
    wire [127:0] _8836;
    wire _8832;
    wire [127:0] _8833;
    reg [2:0] _8827;
    wire [2:0] _8818;
    wire [2:0] _8814;
    wire _8809;
    wire [2:0] _8811;
    wire [2:0] _8807;
    wire [2:0] _8808;
    wire [7:0] _4405;
    wire _4407;
    wire _4408;
    wire _4403;
    wire _4401;
    wire _4402;
    wire _4404;
    wire f_unexp_now;
    reg _6216;
    wire _6205;
    wire _6206;
    wire _6208;
    wire _6209;
    wire _6204;
    wire _6202;
    wire _6210;
    wire _237;
    reg _6213;
    wire _6217;
    wire _238;
    wire _4399;
    reg [15:0] _8802;
    wire [15:0] _8793;
    wire _8789;
    wire [14:0] _8788;
    wire [15:0] _8790;
    wire [15:0] _8785;
    wire [15:0] _8786;
    wire _8782;
    wire _8783;
    wire _8784;
    wire [15:0] _8787;
    wire _8779;
    wire _8780;
    wire [15:0] _8791;
    wire [2:0] _8494;
    wire [2:0] _8492;
    wire [2:0] _8491;
    wire [2:0] _8490;
    wire [2:0] _8489;
    wire _1851;
    wire _1852;
    wire _1849;
    wire _1853;
    wire [7:0] _1844;
    wire [7:0] _1843;
    wire [7:0] _1845;
    wire _1847;
    wire _1854;
    wire _1842;
    wire _1855;
    wire [7:0] _1837;
    wire _1839;
    wire _1830;
    wire _1826;
    wire _1827;
    wire _1824;
    wire _1828;
    wire _1831;
    wire _1823;
    wire _1832;
    wire _1820;
    wire _1816;
    wire _1817;
    wire _1814;
    wire _1818;
    wire _1821;
    wire _1812;
    wire [15:0] _1807;
    wire _1808;
    wire _1798;
    wire _1809;
    wire _1796;
    wire _1810;
    wire _1813;
    wire [1:0] _1795;
    reg _1833;
    wire _1793;
    wire _1791;
    wire _1794;
    wire _1834;
    wire _1784;
    wire _1783;
    wire _1785;
    wire _1786;
    wire _1787;
    wire [3:0] _1781;
    reg _1788;
    wire _1789;
    wire [15:0] _1773;
    wire [15:0] _1772;
    wire [15:0] _1774;
    wire [14:0] _1769;
    wire _1771;
    wire [15:0] _1776;
    wire _1778;
    reg [16:0] _1764;
    wire [15:0] _1753;
    wire [15:0] _1752;
    wire [15:0] _1754;
    wire [14:0] _1748;
    wire [14:0] _1747;
    wire _1745;
    wire _1746;
    wire [14:0] _1749;
    wire _1751;
    wire [15:0] _1756;
    wire [16:0] _1757;
    wire [16:0] _1758;
    reg [16:0] _1761;
    wire [16:0] _1765;
    wire _1766;
    wire _1767;
    wire [15:0] _1739;
    wire [14:0] _1737;
    wire [15:0] _1738;
    wire _1736;
    wire [15:0] _1740;
    wire _1742;
    reg [16:0] _1732;
    wire [16:0] _1725;
    wire [15:0] _1677;
    wire [14:0] _1674;
    wire [14:0] _1673;
    wire _1671;
    wire _1672;
    wire [14:0] _1675;
    wire [15:0] _1676;
    wire _1668;
    wire _1667;
    wire _1665;
    wire _1666;
    wire _1669;
    wire [15:0] _1678;
    wire [16:0] _1679;
    wire [16:0] _1726;
    reg [16:0] _1729;
    wire [16:0] _1733;
    wire [16:0] _1663;
    wire _1734;
    wire _1735;
    wire _1743;
    wire _1768;
    wire [1:0] _1659;
    reg [15:0] _1660;
    wire _1662;
    wire _1779;
    wire [7:0] _1653;
    wire _1655;
    wire _1656;
    wire _1652;
    wire _1657;
    wire [7:0] _1646;
    wire [7:0] _1644;
    wire [7:0] _1645;
    wire [7:0] _1647;
    wire _1649;
    wire _1650;
    wire _1658;
    wire _1780;
    wire _1790;
    wire _1835;
    wire _1836;
    wire _1840;
    wire _1841;
    wire f_fire2;
    wire [1:0] _1859;
    wire _1638;
    wire _1639;
    wire _1636;
    wire _1640;
    wire [7:0] _1631;
    wire [7:0] _1630;
    wire [7:0] _1632;
    wire _1634;
    wire _1641;
    wire _1629;
    wire _1642;
    wire _1413;
    wire _1410;
    wire _1396;
    wire _1393;
    wire _1394;
    wire _1395;
    wire f_valid3;
    wire [7:0] _1400;
    wire _1384;
    wire _1381;
    wire _1382;
    wire _1383;
    wire f_valid2;
    wire [7:0] _1388;
    wire [7:0] _1376;
    wire [7:0] _1367;
    wire [7:0] _1368;
    wire [7:0] _1377;
    wire [7:0] _1389;
    wire [7:0] f_relevant;
    wire [7:0] _1402;
    wire _1404;
    wire _1405;
    wire _1363;
    wire _1364;
    wire f_amb_now;
    wire _1407;
    wire _1411;
    wire _1414;
    wire [7:0] _1357;
    reg [7:0] _6239;
    wire [7:0] _6228;
    wire [7:0] _6221;
    wire [7:0] _6222;
    wire [7:0] _6223;
    wire [7:0] _6229;
    wire _6219;
    wire [7:0] _6230;
    wire _6218;
    wire [7:0] _6231;
    wire [7:0] _6233;
    wire [7:0] _239;
    reg [7:0] _6236;
    wire [7:0] _6240;
    wire [7:0] _240;
    wire [7:0] f_multi_eff;
    wire [7:0] _1624;
    wire _1626;
    wire _1617;
    wire _1613;
    wire _1614;
    wire _1611;
    wire _1615;
    wire _1618;
    wire [3:0] _1339;
    wire [3:0] _1338;
    wire [3:0] _1340;
    wire [15:0] _1334;
    wire _6245;
    wire _6244;
    wire _6246;
    wire _6243;
    wire _6247;
    wire _6242;
    wire _6248;
    wire [14:0] _6241;
    wire [15:0] _6249;
    wire [15:0] _241;
    reg [15:0] _1336;
    wire [3:0] _1337;
    wire [3:0] _1341;
    wire _1610;
    wire _1619;
    wire _1607;
    wire _1603;
    wire _1604;
    wire _1601;
    wire _1605;
    wire _1608;
    wire _1599;
    wire [15:0] _1594;
    wire _1595;
    wire _1585;
    wire _1596;
    wire _1583;
    wire _1597;
    wire _1600;
    wire [1:0] _243;
    wire [1:0] _245;
    wire [1:0] _1582;
    reg _1620;
    wire _1580;
    reg [1:0] _6252;
    wire [1:0] _246;
    wire _6257;
    wire [1:0] _248;
    wire [1:0] _250;
    wire [1:0] _6253;
    wire [1:0] _6254;
    wire [1:0] _251;
    reg [1:0] _6258;
    wire [1:0] _252;
    wire [1:0] _6259;
    wire [1:0] _253;
    wire _1302;
    wire _1578;
    wire _1581;
    wire _1621;
    wire [7:0] _255;
    wire [7:0] _1293;
    wire [7:0] _1294;
    wire _1296;
    wire _1288;
    wire _1289;
    wire _1290;
    wire _1291;
    wire _6263;
    wire _6261;
    wire _6264;
    wire _6266;
    wire _6268;
    wire _256;
    reg _1287;
    wire _1292;
    wire f_flag15;
    wire [7:0] _6786;
    wire _6787;
    wire [7:0] _6745;
    wire [7:0] _6746;
    wire [15:0] _6747;
    wire [15:0] _6741;
    wire [14:0] _6739;
    wire [15:0] _6740;
    wire [15:0] _6742;
    wire [14:0] _6736;
    wire [15:0] _6737;
    wire [14:0] _6729;
    wire [15:0] _6730;
    wire [15:0] _6732;
    wire [14:0] _6726;
    wire [15:0] _6727;
    wire [14:0] _6719;
    wire [15:0] _6720;
    wire [15:0] _6722;
    wire [14:0] _6716;
    wire [15:0] _6717;
    wire [14:0] _6709;
    wire [15:0] _6710;
    wire [15:0] _6712;
    wire [14:0] _6706;
    wire [15:0] _6707;
    wire [14:0] _6699;
    wire [15:0] _6700;
    wire [15:0] _6702;
    wire [14:0] _6696;
    wire [15:0] _6697;
    wire [14:0] _6689;
    wire [15:0] _6690;
    wire [15:0] _6692;
    wire [14:0] _6686;
    wire [15:0] _6687;
    wire [14:0] _6679;
    wire [15:0] _6680;
    wire [15:0] _6682;
    wire [14:0] _6676;
    wire [15:0] _6677;
    wire [14:0] _6669;
    wire [15:0] _6670;
    wire [15:0] _6672;
    wire [14:0] _6666;
    wire [15:0] _6667;
    wire [15:0] _6662;
    wire [15:0] _6663;
    wire _6664;
    wire [15:0] _6673;
    wire _6674;
    wire [15:0] _6683;
    wire _6684;
    wire [15:0] _6693;
    wire _6694;
    wire [15:0] _6703;
    wire _6704;
    wire [15:0] _6713;
    wire _6714;
    wire [15:0] _6723;
    wire _6724;
    wire [15:0] _6733;
    wire _6734;
    wire [15:0] _6743;
    wire [7:0] _6657;
    wire [6:0] _6654;
    wire [7:0] _6656;
    wire [7:0] _6658;
    wire [6:0] _6651;
    wire [7:0] _6653;
    wire [6:0] _6644;
    wire [7:0] _6646;
    wire [7:0] _6648;
    wire [6:0] _6641;
    wire [7:0] _6643;
    wire [6:0] _6634;
    wire [7:0] _6636;
    wire [7:0] _6638;
    wire [6:0] _6631;
    wire [7:0] _6633;
    wire [6:0] _6624;
    wire [7:0] _6626;
    wire [7:0] _6628;
    wire [6:0] _6621;
    wire [7:0] _6623;
    wire [6:0] _6614;
    wire [7:0] _6616;
    wire [7:0] _6618;
    wire [6:0] _6611;
    wire [7:0] _6613;
    wire [6:0] _6604;
    wire [7:0] _6606;
    wire [7:0] _6608;
    wire [6:0] _6601;
    wire [7:0] _6603;
    wire [6:0] _6594;
    wire [7:0] _6596;
    wire [7:0] _6598;
    wire [6:0] _6591;
    wire [7:0] _6593;
    wire [6:0] _6584;
    wire [7:0] _6586;
    wire [7:0] _6588;
    wire [6:0] _6581;
    wire [7:0] _6583;
    reg [7:0] _6577;
    wire _6296;
    wire [7:0] _6578;
    wire [7:0] _6295;
    wire [7:0] _6579;
    wire _6580;
    wire [7:0] _6589;
    wire _6590;
    wire [7:0] _6599;
    wire _6600;
    wire [7:0] _6609;
    wire _6610;
    wire [7:0] _6619;
    wire _6620;
    wire [7:0] _6629;
    wire _6630;
    wire [7:0] _6639;
    wire _6640;
    wire [7:0] _6649;
    wire _6650;
    wire [7:0] _6659;
    wire [15:0] _6660;
    wire _6289;
    wire [15:0] _6292;
    wire _6751;
    wire [15:0] _6753;
    wire [15:0] _6749;
    wire [15:0] _6754;
    wire [15:0] _257;
    reg [15:0] _3857;
    wire _6777;
    wire _6773;
    wire _6771;
    wire _6769;
    wire _6772;
    wire _6774;
    reg _6766;
    wire _6763;
    wire _6767;
    wire _6759;
    reg _6762;
    wire _6768;
    wire _6775;
    wire _6779;
    wire _6781;
    wire _258;
    reg _6287;
    wire [15:0] _6293;
    reg [15:0] _6748;
    wire _6785;
    wire _6783;
    wire _6788;
    wire _6279;
    wire _6280;
    reg _6283;
    wire _6275;
    reg _6278;
    wire _6274;
    wire _6284;
    wire _6789;
    wire [1:0] _6270;
    wire _6272;
    wire _1279;
    wire _1280;
    wire _1281;
    wire _1282;
    wire _6269;
    wire _6273;
    wire _6791;
    wire _259;
    reg _1278;
    wire _1283;
    wire _1271;
    wire _1272;
    wire _1273;
    wire _1274;
    wire _6805;
    wire _6806;
    wire _6807;
    wire _6808;
    wire _6810;
    wire _6812;
    wire _260;
    reg _1270;
    wire _1275;
    wire [2:0] _262;
    wire [1:0] _1264;
    wire _1266;
    wire _1267;
    wire _1284;
    reg [7:0] _6821;
    wire [7:0] _6813;
    wire [7:0] _6815;
    wire [7:0] _263;
    reg [7:0] _6818;
    wire [7:0] _6822;
    wire [7:0] f_prev_rx;
    wire [7:0] _1258;
    wire [7:0] _1259;
    wire [7:0] _1260;
    wire _1262;
    wire _1253;
    wire _1254;
    wire _1255;
    wire _1256;
    wire [31:0] _6867;
    wire _6868;
    wire [15:0] _6862;
    wire [15:0] _6863;
    wire [15:0] _6864;
    wire _6866;
    wire _6869;
    wire _6837;
    wire _6838;
    wire _6840;
    wire _6841;
    wire _6842;
    wire _6843;
    wire _6845;
    wire _265;
    reg g_crc_bad;
    wire _6839;
    wire _6856;
    wire [5:0] _6854;
    wire _6855;
    wire _6857;
    wire _6858;
    wire _6859;
    wire _6860;
    wire _6861;
    wire _6849;
    wire _6847;
    wire _6846;
    wire _6848;
    wire _6850;
    wire _266;
    reg g_resid_chk;
    wire _6870;
    wire _6872;
    wire _6874;
    wire _267;
    reg _1252;
    wire _1257;
    wire f_flag13;
    wire _1245;
    wire _1246;
    wire _1247;
    wire _1248;
    wire _1249;
    wire _1235;
    wire _1236;
    wire _1237;
    wire _1238;
    wire _6878;
    wire _6876;
    wire _6879;
    wire _6881;
    wire _6883;
    wire _268;
    reg _1234;
    wire _1239;
    wire _1227;
    wire _1228;
    wire _1229;
    wire _1230;
    wire _6897;
    wire _6898;
    wire _6899;
    wire _6900;
    wire _6902;
    wire _6904;
    wire _269;
    reg _1226;
    wire _1231;
    wire _1219;
    wire _1220;
    wire _1221;
    wire _1222;
    wire _6950;
    wire [15:0] _6944;
    wire [15:0] _6945;
    wire [15:0] _6946;
    wire _6948;
    wire _6951;
    wire _6919;
    wire _6920;
    wire _6922;
    wire _6923;
    wire _6924;
    wire _6925;
    wire _6927;
    wire _270;
    reg g_crc_bad_0;
    wire _6921;
    wire _6938;
    wire _6937;
    wire _6939;
    wire _6940;
    wire _6941;
    wire _6942;
    wire _6943;
    wire _6931;
    wire _6929;
    wire _6928;
    wire _6930;
    wire _6932;
    wire _271;
    reg g_resid_chk_0;
    wire _6952;
    wire _6954;
    wire _6956;
    wire _272;
    reg _1218;
    wire _1223;
    wire _1211;
    wire _1212;
    wire _1213;
    wire _1214;
    wire _1215;
    wire [7:0] _274;
    wire [7:0] _1201;
    wire [7:0] _1202;
    wire [7:0] _276;
    wire [6:0] _1197;
    wire [7:0] _1198;
    wire _278;
    wire [7:0] _1199;
    wire [7:0] _1200;
    wire [7:0] _1203;
    wire f_match_a;
    wire _1193;
    wire _1191;
    wire _1189;
    wire _1187;
    wire _1185;
    wire _1183;
    wire _1181;
    reg [7:0] _7030;
    wire _6973;
    wire _6971;
    wire _6974;
    wire _6975;
    wire [7:0] _7022;
    wire [7:0] _7024;
    wire [7:0] _279;
    reg [7:0] _7027;
    wire [7:0] _7031;
    wire [7:0] _280;
    wire _1180;
    wire _1182;
    wire _1184;
    wire _1186;
    wire _1188;
    wire _1190;
    wire _1192;
    wire _1194;
    reg _7039;
    wire _6965;
    wire _6963;
    wire _6962;
    wire _6964;
    wire _6966;
    wire _6959;
    wire _6958;
    wire _6960;
    wire _6967;
    wire _6968;
    wire _6969;
    wire _7033;
    wire _281;
    reg _7036;
    wire _7040;
    wire _282;
    wire _1195;
    wire _1178;
    wire _1176;
    wire _1174;
    wire _1172;
    wire _1170;
    wire _1168;
    wire _1166;
    wire _1165;
    wire _1167;
    wire _1169;
    wire _1171;
    wire _1173;
    wire _1175;
    wire _1177;
    wire _1179;
    wire _284;
    wire f_flag6;
    wire [5:0] _7082;
    wire [5:0] _7080;
    wire [5:0] _7083;
    wire [5:0] _7076;
    wire [5:0] _7077;
    wire _7072;
    wire _7066;
    wire _7067;
    wire _7055;
    wire _7054;
    wire _7056;
    wire _7045;
    wire _7050;
    wire _7057;
    wire _7042;
    wire _7041;
    wire _7043;
    wire _7044;
    wire _7059;
    wire _285;
    reg _7053;
    wire _7068;
    wire _7065;
    wire _7069;
    wire _7062;
    wire _7063;
    wire _6757;
    wire _6755;
    wire _6756;
    wire _6758;
    wire _7046;
    reg _7049;
    wire _7060;
    wire _7061;
    wire _7064;
    wire _7070;
    wire _286;
    wire _7073;
    wire _7071;
    wire _7074;
    wire [5:0] _7085;
    reg [5:0] _7088;
    wire [5:0] f_rx_rc;
    wire _5504;
    wire _5521;
    wire _289;
    wire _5522;
    wire _5507;
    wire _5505;
    wire _7095;
    wire _7091;
    wire _7089;
    wire _7090;
    wire _7092;
    wire _7096;
    wire f_rx_push;
    wire _5506;
    wire _5508;
    wire _7078;
    wire [5:0] _7084;
    wire [5:0] _7097;
    reg [5:0] _7100;
    wire [5:0] f_rx_used;
    wire _1159;
    wire _1164;
    wire _1145;
    reg [7:0] _7149;
    wire [6:0] _7139;
    wire [7:0] _7140;
    wire [3:0] _7135;
    wire [7:0] _7136;
    wire [5:0] _7132;
    wire [7:0] _7133;
    wire [6:0] _7129;
    wire [7:0] _7130;
    wire [1:0] _3398;
    wire _3396;
    wire [1:0] _3399;
    reg [7:0] _7138;
    wire [7:0] _7141;
    wire _7127;
    wire _7126;
    wire _7125;
    wire _7124;
    wire _7123;
    wire _7122;
    wire _7121;
    wire _7120;
    wire [7:0] _7128;
    wire _7106;
    wire _7108;
    wire _7110;
    wire _292;
    reg f_tb_ok;
    wire _6568;
    wire _6569;
    wire [1:0] _6570;
    wire [3:0] _6571;
    wire [7:0] _6572;
    wire _7114;
    wire _7116;
    wire _7118;
    wire _293;
    reg f_tb_infl;
    wire [7:0] _7119;
    wire [7:0] _294;
    reg [7:0] f_tb_q;
    wire [7:0] _6573;
    wire [7:0] _6564;
    wire [7:0] _6574;
    reg [7:0] _7142;
    wire [7:0] _7143;
    wire [7:0] _295;
    reg [7:0] _7146;
    wire [7:0] _7150;
    wire [7:0] f_tx_sr;
    wire _1144;
    reg [7:0] _7167;
    wire [7:0] _298;
    wire [7:0] _7161;
    wire [7:0] _300;
    wire _302;
    wire [7:0] _7162;
    wire [7:0] _7159;
    wire [1:0] _7156;
    wire [1:0] _7154;
    wire [1:0] _7153;
    wire [1:0] _7152;
    wire [1:0] _7151;
    reg [1:0] _7155;
    wire [1:0] _7157;
    reg [7:0] _7163;
    wire [7:0] _7164;
    wire [7:0] _303;
    reg [7:0] _3860;
    wire [7:0] _7168;
    wire [7:0] _304;
    wire _1143;
    reg _8487;
    wire f_tx_head_mark;
    wire [8:0] _8478;
    wire _8479;
    wire _1156;
    wire [5:0] _8462;
    wire [5:0] _8460;
    wire [5:0] _8463;
    wire _4062;
    wire _6366;
    wire _6363;
    wire _306;
    wire _6364;
    wire _4055;
    wire _4054;
    wire _4056;
    wire _4057;
    wire _4058;
    wire _4050;
    wire _4049;
    wire _4051;
    wire _4052;
    wire _4053;
    wire _4059;
    wire _4046;
    wire _4047;
    wire _2759;
    wire [2:0] _2753;
    wire _2748;
    wire g_tx_bit;
    wire _2749;
    wire _2750;
    wire _2751;
    wire [2:0] _2754;
    wire _2756;
    wire _2757;
    wire _2719;
    wire _2718;
    wire _2720;
    wire _2758;
    wire _2760;
    reg _2763;
    wire _2705;
    wire _2706;
    wire _2696;
    wire [5:0] _2687;
    wire _2688;
    wire _2689;
    wire [9:0] _2683;
    wire _2685;
    wire _2686;
    wire _2690;
    wire _2667;
    wire _8449;
    wire _8450;
    wire _8451;
    wire [1:0] _8454;
    wire _8442;
    wire _8443;
    wire _8444;
    wire _8445;
    wire [1:0] _8447;
    wire [2:0] _8428;
    wire [2:0] _8425;
    wire _8421;
    wire _8419;
    wire _8420;
    wire _8422;
    wire [2:0] _8426;
    wire _8417;
    wire [2:0] _8429;
    wire _8430;
    wire [2:0] _8411;
    wire _8407;
    wire _8405;
    wire _8406;
    wire _8408;
    wire [2:0] _8412;
    wire _8403;
    wire [2:0] _8414;
    wire _8415;
    wire _8431;
    wire _8432;
    wire _8433;
    wire _8399;
    wire _8397;
    wire _8400;
    wire [15:0] _8392;
    wire _8393;
    wire _8390;
    wire _8394;
    wire _8388;
    wire _8386;
    wire _8387;
    wire _8389;
    wire _8395;
    wire _8401;
    wire _8434;
    wire [1:0] _8436;
    wire [1:0] _8438;
    wire [1:0] _8382;
    wire _8376;
    wire [1:0] _8378;
    wire [1:0] _8380;
    wire [1:0] _8383;
    wire _7199;
    wire _7200;
    wire _307;
    reg _7171;
    wire _7212;
    wire _7210;
    wire _7211;
    reg _7213;
    wire _7214;
    wire _7215;
    wire _7207;
    wire _7204;
    wire _7201;
    wire _7202;
    wire _7205;
    wire _7206;
    wire _7208;
    wire _7216;
    wire _7218;
    wire _7220;
    wire _7222;
    wire _7224;
    wire _308;
    reg f_lane0_out;
    wire _3927;
    wire _3928;
    wire _2616;
    wire _2613;
    wire [13:0] _2604;
    wire [15:0] _2605;
    wire [14:0] _2601;
    wire [15:0] _2602;
    wire [15:0] _2606;
    wire [14:0] _2598;
    wire [15:0] _2599;
    wire _2596;
    wire [15:0] _2607;
    reg [15:0] _2610;
    wire _2611;
    wire _2595;
    wire _2612;
    wire _2614;
    wire _2617;
    wire _8364;
    wire _8362;
    wire _8360;
    wire _8361;
    wire _8363;
    wire _8365;
    wire _8358;
    wire _8359;
    wire _8366;
    wire _8367;
    wire _3961;
    wire _3962;
    wire [2:0] _310;
    wire [2:0] _8349;
    wire [2:0] _8350;
    wire [2:0] _8345;
    wire _8341;
    wire _8339;
    wire _8340;
    wire _8342;
    wire [2:0] _8346;
    wire _8337;
    wire [2:0] _8351;
    wire [2:0] _8352;
    wire [2:0] _8331;
    wire [2:0] _8332;
    wire [2:0] _8327;
    wire _7227;
    wire _7225;
    wire _7226;
    wire _7228;
    wire _7230;
    wire _311;
    reg g_last;
    wire _3959;
    wire _3956;
    wire _3960;
    wire _7195;
    wire _7194;
    wire _7193;
    wire _7192;
    wire _7191;
    wire _7190;
    wire _7189;
    wire _7185;
    wire _7184;
    wire _7183;
    wire _7182;
    wire _7181;
    wire _7180;
    wire _7179;
    wire _7178;
    wire [7:0] _7186;
    wire [7:0] _7187;
    wire _7188;
    reg _7196;
    wire _313;
    wire [31:0] _315;
    wire [30:0] _7266;
    wire [31:0] _7268;
    wire _7259;
    wire _7260;
    wire [31:0] _7262;
    wire [30:0] _7256;
    wire [31:0] _7258;
    wire [31:0] _7263;
    wire [5:0] _7252;
    wire _7253;
    wire _7254;
    wire [9:0] _7247;
    wire _7249;
    wire _7250;
    wire _7246;
    wire _7251;
    wire _7255;
    wire [31:0] _7264;
    wire [31:0] _7265;
    wire [31:0] _7269;
    wire [31:0] _7270;
    wire [31:0] _7271;
    wire [31:0] _317;
    wire _7237;
    wire _7238;
    wire [31:0] _7240;
    wire [30:0] _7234;
    wire [31:0] _7236;
    wire [31:0] _7241;
    wire [30:0] _7231;
    wire [31:0] _7233;
    wire [31:0] _7242;
    wire [31:0] _7243;
    wire [31:0] _7244;
    wire [31:0] _7245;
    wire [31:0] _7272;
    wire [31:0] _7273;
    wire [31:0] _7275;
    wire [31:0] _318;
    reg [31:0] g_crc;
    wire _6917;
    wire _6918;
    wire _7197;
    wire _7198;
    wire _8323;
    wire _8321;
    wire _8322;
    wire _8324;
    wire [2:0] _8328;
    wire _8319;
    wire [2:0] _8333;
    wire [2:0] _8334;
    wire _2649;
    wire _2648;
    wire _2647;
    wire _2646;
    wire _2645;
    wire _2644;
    wire _2643;
    wire _6026;
    wire _6019;
    wire _7276;
    wire _6012;
    wire _6013;
    wire _6014;
    wire _7278;
    wire _319;
    reg g_ck_slot;
    wire _7979;
    wire _7980;
    wire _7981;
    wire [1:0] _7984;
    wire _7972;
    wire _7973;
    wire _7974;
    wire _7975;
    wire [1:0] _7977;
    wire [2:0] _7958;
    wire [2:0] _7955;
    wire _7951;
    wire _7949;
    wire _7950;
    wire _7952;
    wire [2:0] _7956;
    wire _7947;
    wire [2:0] _7959;
    wire _7960;
    wire [2:0] _7941;
    wire _7937;
    wire _7935;
    wire _7936;
    wire _7938;
    wire [2:0] _7942;
    wire _7933;
    wire [2:0] _7944;
    wire _7945;
    wire _7961;
    wire _7962;
    wire _7963;
    wire _7929;
    wire _7927;
    wire _7930;
    wire [15:0] _7922;
    wire _7923;
    wire _7920;
    wire _7924;
    wire _7918;
    wire _7916;
    wire _7917;
    wire _7919;
    wire _7925;
    wire _7931;
    wire _7964;
    wire [1:0] _7966;
    wire [1:0] _7968;
    wire [1:0] _7912;
    wire _7906;
    wire [1:0] _7908;
    wire [1:0] _7910;
    wire [1:0] _7913;
    wire _7309;
    wire _7310;
    wire _320;
    reg _7281;
    wire _7322;
    wire _7320;
    wire _7321;
    reg _7323;
    wire _7324;
    wire _7325;
    wire _7317;
    wire _7314;
    wire _7311;
    wire _7312;
    wire _7315;
    wire _7316;
    wire _7318;
    wire _7326;
    wire _7328;
    wire _7330;
    wire _7332;
    wire _7334;
    wire _321;
    reg f_lane1_out;
    wire _3999;
    wire _4000;
    wire _3993;
    wire _3994;
    wire _3990;
    wire _323;
    wire _3987;
    wire _3988;
    wire _3989;
    wire _3991;
    wire _3995;
    wire _3996;
    wire _4001;
    wire [1:0] _7915;
    wire _2939;
    wire _2936;
    wire [13:0] _2927;
    wire [15:0] _2928;
    wire [14:0] _2924;
    wire [15:0] _2925;
    wire [15:0] _2929;
    wire [14:0] _2921;
    wire [15:0] _2922;
    wire _2919;
    wire [15:0] _2930;
    reg [15:0] _2933;
    wire _2934;
    wire _2918;
    wire _2935;
    wire _2937;
    wire _2940;
    wire _7898;
    wire _7896;
    wire _7894;
    wire _7895;
    wire _7897;
    wire _7899;
    wire _7892;
    wire _7893;
    wire _7900;
    wire _7901;
    wire _4033;
    wire _4034;
    wire [2:0] _325;
    wire [2:0] _7883;
    wire [2:0] _7884;
    wire [2:0] _7879;
    wire _7875;
    wire _7873;
    wire _7874;
    wire _7876;
    wire [2:0] _7880;
    wire _7871;
    wire [2:0] _7885;
    wire [2:0] _7886;
    wire [2:0] _7865;
    wire [2:0] _7866;
    wire [2:0] _7861;
    wire _7337;
    wire _7335;
    wire _7336;
    wire _7338;
    wire _7340;
    wire _326;
    reg g_last_0;
    wire _4031;
    wire _4028;
    wire _4032;
    wire _7305;
    wire _7304;
    wire _7303;
    wire _7302;
    wire _7301;
    wire _7300;
    wire _7299;
    wire _7295;
    wire _7294;
    wire _7293;
    wire _7292;
    wire _7291;
    wire _7290;
    wire _7289;
    wire [7:0] _7344;
    wire [7:0] _327;
    reg [7:0] _7343;
    wire [7:0] _328;
    wire _6558;
    wire _6559;
    wire [8:0] _6556;
    reg [8:0] _6560;
    wire _6552;
    wire _6553;
    reg [8:0] _6554;
    wire _6546;
    wire _6547;
    reg [8:0] _6548;
    wire _6540;
    wire _6541;
    reg [8:0] _6542;
    wire _6534;
    wire _6535;
    reg [8:0] _6536;
    wire _6528;
    wire _6529;
    reg [8:0] _6530;
    wire _6522;
    wire _6523;
    reg [8:0] _6524;
    wire _6516;
    wire _6517;
    reg [8:0] _6518;
    wire _6510;
    wire _6511;
    reg [8:0] _6512;
    wire _6504;
    wire _6505;
    reg [8:0] _6506;
    wire _6498;
    wire _6499;
    reg [8:0] _6500;
    wire _6492;
    wire _6493;
    reg [8:0] _6494;
    wire _6486;
    wire _6487;
    reg [8:0] _6488;
    wire _6480;
    wire _6481;
    reg [8:0] _6482;
    wire _6474;
    wire _6475;
    reg [8:0] _6476;
    wire _6468;
    wire _6469;
    reg [8:0] _6470;
    wire _6462;
    wire _6463;
    reg [8:0] _6464;
    wire _6456;
    wire _6457;
    reg [8:0] _6458;
    wire _6450;
    wire _6451;
    reg [8:0] _6452;
    wire _6444;
    wire _6445;
    reg [8:0] _6446;
    wire _6438;
    wire _6439;
    reg [8:0] _6440;
    wire _6432;
    wire _6433;
    reg [8:0] _6434;
    wire _6426;
    wire _6427;
    reg [8:0] _6428;
    wire _6420;
    wire _6421;
    reg [8:0] _6422;
    wire _6414;
    wire _6415;
    reg [8:0] _6416;
    wire _6408;
    wire _6409;
    reg [8:0] _6410;
    wire _6402;
    wire _6403;
    reg [8:0] _6404;
    wire _6396;
    wire _6397;
    reg [8:0] _6398;
    wire _6390;
    wire _6391;
    reg [8:0] _6392;
    wire _6384;
    wire _6385;
    reg [8:0] _6386;
    wire _6378;
    wire _6379;
    reg [8:0] _6380;
    wire [4:0] _7346;
    wire [4:0] _7347;
    wire [4:0] _329;
    reg [4:0] _6370;
    wire _6372;
    wire _6373;
    wire [6:0] _7403;
    wire [7:0] _7404;
    wire [6:0] _7401;
    wire [7:0] _7402;
    wire _331;
    wire [7:0] _7405;
    wire [7:0] _7406;
    wire [7:0] _7407;
    wire [7:0] _7408;
    wire [7:0] _7409;
    wire [7:0] _3887;
    wire [7:0] _3886;
    wire [7:0] _3885;
    wire [7:0] _3884;
    wire [7:0] _3883;
    wire [7:0] _3882;
    wire [7:0] _3881;
    wire [7:0] _3880;
    wire [7:0] _3879;
    wire [7:0] _3878;
    wire [7:0] _3877;
    wire [7:0] _3876;
    wire [7:0] _3875;
    wire [7:0] _3874;
    wire [7:0] _3873;
    wire [7:0] _3872;
    wire [11:0] _2407;
    wire [11:0] _7348;
    wire [11:0] _7349;
    wire [11:0] _332;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2408;
    wire [11:0] _2401;
    wire [11:0] _7350;
    wire [11:0] _7351;
    wire [11:0] _333;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2402;
    wire [11:0] _7352;
    wire [11:0] _334;
    reg [11:0] f_tb_wa;
    wire [11:0] _2396;
    wire _3144;
    wire [11:0] _336;
    wire [12:0] _3137;
    wire _3138;
    wire _3139;
    wire _338;
    wire _7353;
    wire _339;
    reg _3172;
    wire _7354;
    wire _7355;
    wire _340;
    reg _3865;
    wire _3164;
    wire _3162;
    wire _3163;
    wire _3165;
    wire f_pkt_gh;
    wire _7362;
    wire _7364;
    wire _7366;
    wire _341;
    reg f_pkt_host_v;
    wire _7367;
    wire _342;
    wire _3140;
    wire _3141;
    wire _3142;
    wire _344;
    wire _3143;
    wire _3145;
    wire [11:0] _7368;
    wire [11:0] _345;
    reg [11:0] _2361;
    wire _3178;
    wire _3179;
    wire f_tb_rd;
    wire _7370;
    wire _7372;
    wire _7111;
    wire _7112;
    wire _7374;
    wire _7375;
    wire _346;
    reg f_tb_rv;
    wire _7387;
    wire _3127;
    wire _3128;
    wire _3124;
    wire _3125;
    wire _3126;
    wire _3129;
    wire f_tb_wr;
    wire _3123;
    wire _3131;
    wire [3:0] _2385;
    wire _2386;
    wire _2387;
    wire [3:0] _2382;
    wire _2383;
    wire _2384;
    wire [3:0] _2379;
    wire _2380;
    wire _2381;
    wire [3:0] _2376;
    wire _2377;
    wire _2378;
    wire [3:0] _2373;
    wire _2374;
    wire _2375;
    wire [3:0] _2370;
    wire _2371;
    wire _2372;
    wire [3:0] _2367;
    wire [3:0] _348;
    wire _2368;
    wire _2369;
    wire [10:0] _2389;
    wire [10:0] _2365;
    wire [2:0] _7378;
    wire [10:0] _7379;
    wire [10:0] _7376;
    wire [10:0] _7377;
    wire [10:0] _7380;
    wire [10:0] _7382;
    wire [1:0] _3570;
    wire _3572;
    wire f_tb_addr;
    wire [1:0] _3566;
    wire _3568;
    wire f_tb_home;
    wire _3574;
    wire _3575;
    wire _3576;
    wire _7101;
    wire [10:0] _7383;
    wire _3818;
    wire [10:0] _7385;
    wire [10:0] _349;
    reg [10:0] f_tb_ptr;
    wire [10:0] _2390;
    wire [11:0] _2391;
    wire [7:0] _351;
    wire [11:0] _2363;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3119;
    wire _3120;
    wire _3121;
    wire _353;
    wire _3117;
    wire _3112;
    wire _3113;
    wire _3114;
    wire _3115;
    wire _3116;
    wire _3118;
    wire _3122;
    wire f_tb_acc;
    wire _7389;
    wire _7391;
    wire _354;
    reg f_tb_wv;
    wire _2358;
    wire [11:0] _2397;
    wire [11:0] _2403;
    wire [11:0] _2409;
    wire [3:0] _7392;
    wire [3:0] _355;
    reg [3:0] _3871;
    reg [7:0] _3888;
    wire [7:0] _7396;
    wire [7:0] _356;
    reg [7:0] _7395;
    wire [7:0] _357;
    wire _7172;
    wire _7173;
    wire [7:0] _7174;
    wire [7:0] _7176;
    wire [7:0] _7177;
    wire [7:0] _7397;
    wire [7:0] _7398;
    wire [7:0] _7399;
    wire [7:0] _7400;
    wire [7:0] _7410;
    wire [7:0] _358;
    reg [7:0] g_byte;
    wire [7:0] _7418;
    wire [7:0] _7416;
    wire [7:0] _7419;
    wire [7:0] _359;
    reg [7:0] _7415;
    wire [7:0] _7524;
    wire [7:0] _7427;
    wire [7:0] _7425;
    wire [7:0] _7428;
    wire [7:0] _7429;
    wire [7:0] _360;
    reg [7:0] _7424;
    wire _6346;
    wire [7:0] _6348;
    wire _6344;
    wire [7:0] _6345;
    wire [7:0] _6349;
    wire [1:0] _6339;
    wire [7:0] _6341;
    wire [1:0] _6337;
    wire [7:0] _6338;
    wire [7:0] _6342;
    wire [2:0] _6332;
    wire [7:0] _6334;
    wire [2:0] _6330;
    wire [7:0] _6331;
    wire [7:0] _6335;
    wire [3:0] _6325;
    wire [7:0] _6327;
    wire [3:0] _6323;
    wire [7:0] _6324;
    wire [7:0] _6328;
    wire [4:0] _6318;
    wire [7:0] _6320;
    wire [4:0] _6316;
    wire [7:0] _6317;
    wire [7:0] _6321;
    wire [5:0] _6311;
    wire [7:0] _6313;
    wire [5:0] _6309;
    wire [7:0] _6310;
    wire [7:0] _6314;
    wire [6:0] _6304;
    wire [7:0] _6306;
    wire [6:0] _6302;
    wire [7:0] _6303;
    wire [7:0] _6307;
    reg _7444;
    wire _7433;
    wire _7435;
    wire _7431;
    wire _7437;
    wire _7438;
    wire _361;
    reg _7441;
    wire _7445;
    wire f_rx_msb;
    wire [7:0] _6300;
    wire [2:0] _6298;
    wire [2:0] _6299;
    reg [7:0] _6350;
    reg [7:0] _7473;
    wire [3:0] _7463;
    wire [3:0] _7462;
    wire [7:0] _7464;
    wire [1:0] _7460;
    wire [5:0] _7459;
    wire [7:0] _7461;
    wire _7457;
    wire [6:0] _7456;
    wire [7:0] _7458;
    reg [7:0] _7465;
    wire [3:0] _7453;
    wire [3:0] _7452;
    wire [7:0] _7454;
    wire [5:0] _7450;
    wire [1:0] _7449;
    wire [7:0] _7451;
    wire [6:0] _7447;
    reg [7:0] _7020;
    wire [3:0] _7003;
    wire [7:0] _7004;
    wire [5:0] _6999;
    wire [7:0] _7000;
    wire [6:0] _6995;
    wire [7:0] _6996;
    wire _364;
    wire [1:0] _6990;
    wire [3:0] _6991;
    wire [7:0] _6992;
    wire [7:0] _6993;
    wire _6989;
    wire [7:0] _6997;
    wire _6988;
    wire [7:0] _7001;
    wire _6987;
    wire [7:0] _7005;
    wire [7:0] _7021;
    wire _7446;
    wire [7:0] _7448;
    reg [7:0] _7455;
    reg [7:0] _7466;
    wire [7:0] _7467;
    wire [7:0] _365;
    reg [7:0] _7470;
    wire [7:0] _7474;
    wire [7:0] f_rx_sr;
    wire [7:0] _6351;
    reg [7:0] f_eng_d;
    wire _7426;
    wire _7514;
    wire _7420;
    wire _7421;
    wire _7512;
    reg [3:0] _7501;
    wire [3:0] _7490;
    wire [1:0] _7013;
    wire [4:0] _368;
    wire [2:0] _7010;
    wire [2:0] _6986;
    wire _7011;
    wire [1:0] _7014;
    wire [4:0] _6984;
    wire [4:0] _6983;
    wire [4:0] _6982;
    wire [4:0] _6981;
    wire [4:0] _6980;
    wire [4:0] _6979;
    wire [4:0] _6978;
    wire [39:0] _370;
    wire [4:0] _6977;
    reg [4:0] _6985;
    wire [1:0] _7006;
    wire _7008;
    wire _7009;
    wire [1:0] _7015;
    reg [4:0] _7487;
    wire [4:0] _7482;
    wire [4:0] _7488;
    wire _7489;
    wire [3:0] _7492;
    wire _7478;
    wire [3:0] _7480;
    wire _7476;
    wire [3:0] _7493;
    wire _7475;
    wire [3:0] _7494;
    wire [3:0] _7495;
    wire [3:0] _371;
    reg [3:0] _7498;
    wire [3:0] _7502;
    wire [3:0] f_rx_n;
    wire _3480;
    wire _3481;
    wire _3476;
    wire _3475;
    wire f_partial;
    wire _3478;
    wire _3482;
    wire _3109;
    wire _3101;
    wire _3102;
    wire _3110;
    wire f_tb_store;
    wire _3473;
    wire [1:0] f_a_rx_op;
    wire _3471;
    wire _3472;
    wire _3474;
    wire _3483;
    wire _4144;
    reg f_eng_push;
    wire _4153;
    wire _4150;
    wire _4151;
    wire _4149;
    wire _4152;
    wire _4154;
    wire _7515;
    wire _1160;
    wire _1161;
    wire _1162;
    wire _1163;
    reg _7509;
    wire _374;
    reg _7505;
    wire _375;
    wire _7506;
    wire _7510;
    wire _376;
    wire _7517;
    wire _377;
    reg f_eng_wait;
    wire [7:0] _7523;
    wire _7417;
    wire _7521;
    wire _4102;
    wire _4101;
    wire _4103;
    wire _4104;
    wire _4105;
    wire _4097;
    wire _4096;
    wire _4098;
    wire _4099;
    wire _4100;
    wire _4106;
    wire _4093;
    wire _4094;
    wire _4095;
    wire _4107;
    wire _7411;
    wire _7412;
    wire _7519;
    wire _7522;
    wire _378;
    reg _4092;
    wire _4110;
    wire _4109;
    wire _4111;
    wire [7:0] _7525;
    wire [7:0] _7526;
    wire [7:0] _379;
    wire [7:0] _380;
    wire [8:0] _6359;
    wire [7:0] _382;
    wire _384;
    wire [8:0] _6358;
    wire [8:0] _6360;
    reg [8:0] _6374;
    wire [4:0] _7531;
    wire _7528;
    wire _4623;
    wire _4624;
    wire _4625;
    wire _4626;
    wire _4616;
    wire _4617;
    wire _4618;
    wire _4619;
    wire _4627;
    wire _1148;
    wire _1153;
    wire _1154;
    wire _1155;
    wire _4600;
    wire _3444;
    wire _3442;
    wire _3445;
    wire _4599;
    wire _4601;
    wire _4602;
    wire _7527;
    wire _385;
    wire _7529;
    wire [4:0] _7532;
    wire [4:0] _386;
    reg [4:0] _6357;
    reg [8:0] _6561;
    wire [7:0] _6562;
    wire _7282;
    wire _7283;
    wire [7:0] _7284;
    wire [7:0] _7286;
    wire [6:0] _7539;
    wire [7:0] _7540;
    wire [6:0] _7537;
    wire [7:0] _7538;
    wire [7:0] _7541;
    wire [7:0] _7542;
    wire [7:0] _7543;
    wire [7:0] _7544;
    wire [7:0] _7545;
    wire [7:0] _7533;
    wire [7:0] _7534;
    wire [7:0] _7535;
    wire [7:0] _7536;
    wire [7:0] _7546;
    wire [7:0] _387;
    reg [7:0] g_byte_0;
    wire [7:0] _7287;
    wire _7288;
    wire [7:0] _7296;
    wire _389;
    wire [7:0] _7297;
    wire _7298;
    reg _7306;
    wire _391;
    wire [31:0] _393;
    wire [30:0] _7582;
    wire [31:0] _7584;
    wire _7575;
    wire _7576;
    wire [31:0] _7578;
    wire [30:0] _7572;
    wire [31:0] _7574;
    wire [31:0] _7579;
    wire [5:0] _7568;
    wire _7569;
    wire _7570;
    wire [9:0] _7563;
    wire _7565;
    wire _7566;
    wire _7562;
    wire _7567;
    wire _7571;
    wire [31:0] _7580;
    wire [31:0] _7581;
    wire [31:0] _7585;
    wire [31:0] _7586;
    wire [31:0] _7587;
    wire [31:0] _395;
    wire _7553;
    wire _7554;
    wire [31:0] _7556;
    wire [30:0] _7550;
    wire [31:0] _7552;
    wire [31:0] _7557;
    wire [30:0] _7547;
    wire [31:0] _7549;
    wire [31:0] _7558;
    wire [31:0] _7559;
    wire [31:0] _7560;
    wire [31:0] _7561;
    wire [31:0] _7588;
    wire [31:0] _7589;
    wire [31:0] _7591;
    wire [31:0] _396;
    reg [31:0] g_crc_0;
    wire _6835;
    wire _6836;
    wire _7307;
    wire _7308;
    wire _7857;
    wire _7855;
    wire _7856;
    wire _7858;
    wire [2:0] _7862;
    wire _7853;
    wire [2:0] _7867;
    wire [2:0] _7868;
    wire _2969;
    wire _2968;
    wire _2967;
    wire _2966;
    wire _2965;
    wire _2964;
    wire _2963;
    wire _2962;
    wire [2:0] _398;
    reg f_samp1;
    wire _2959;
    wire _2960;
    reg _2956;
    wire _2957;
    wire _2949;
    wire _2948;
    wire _2947;
    wire _2946;
    wire _2945;
    wire _2944;
    wire _2943;
    wire _2942;
    wire [2:0] _400;
    reg _2950;
    reg _2953;
    wire _2958;
    wire _402;
    wire _2961;
    wire _2971;
    wire _3053;
    wire _3050;
    wire _3049;
    wire _3051;
    wire _3054;
    wire _3055;
    wire _3048;
    wire _3056;
    wire _3057;
    wire _3046;
    wire _7850;
    wire _2341;
    wire _2342;
    wire [12:0] _2336;
    wire [11:0] _404;
    wire [12:0] _2335;
    wire [12:0] f_pkt_addr1;
    wire _2338;
    wire _2339;
    wire [11:0] _406;
    wire [11:0] _7609;
    wire [11:0] _7610;
    wire [11:0] _7607;
    wire _7605;
    wire [11:0] _7608;
    wire _2345;
    wire _2349;
    wire f_pkt_wr1;
    wire _7593;
    wire _7595;
    wire _7597;
    wire _407;
    reg f_pkt_wv1;
    wire _3087;
    wire _3089;
    wire _3085;
    wire _3079;
    wire [2:0] _3073;
    wire _3068;
    wire g_tx_bit_0;
    wire _3069;
    wire _3070;
    wire _3071;
    wire [2:0] _3074;
    wire _3076;
    wire _3077;
    wire _3039;
    wire _3038;
    wire _3040;
    wire _3078;
    wire _3080;
    reg _3083;
    wire _3025;
    wire _3026;
    wire _3016;
    wire g_rx_push;
    wire _3027;
    reg g_push_r;
    wire _3084;
    wire f_pkt_push1;
    wire _3090;
    wire f_pkt_acc1;
    wire [11:0] _7611;
    wire [11:0] _7613;
    wire [11:0] _408;
    reg [11:0] _2333;
    wire _2334;
    wire _2340;
    wire _2343;
    wire _2329;
    wire _2324;
    wire _2319;
    wire _7639;
    wire _7641;
    wire _409;
    reg _2313;
    wire _2309;
    wire _2310;
    wire _2314;
    wire _2320;
    wire _2325;
    wire _2330;
    wire f_pkt_tx_req1;
    wire _2350;
    wire _2306;
    wire _2307;
    wire _2308;
    wire f_pkt_g1;
    wire _7642;
    wire _7644;
    wire _7646;
    wire _410;
    reg _2328;
    wire _7843;
    wire _411;
    wire _3649;
    wire _3643;
    wire _3642;
    wire _3644;
    wire _3645;
    wire _3646;
    wire _3647;
    wire _3648;
    wire _3640;
    wire _3641;
    wire _3650;
    wire _4621;
    wire [2:0] _7654;
    wire [5:0] _3007;
    wire _3008;
    wire _3009;
    wire [9:0] _3003;
    wire _3005;
    wire _3006;
    wire _3010;
    wire _3011;
    wire [2:0] _7655;
    wire [2:0] _7656;
    wire [2:0] _7657;
    wire [2:0] _7658;
    wire [2:0] _7648;
    wire [2:0] _7649;
    wire [2:0] _7650;
    wire [2:0] _7651;
    wire [2:0] _7652;
    wire [2:0] _7659;
    wire [2:0] _7661;
    wire [2:0] _412;
    reg [2:0] g_bitpos;
    wire _3637;
    wire [7:0] _7677;
    wire [7:0] _7678;
    wire [7:0] _413;
    reg [7:0] g_lim;
    wire [15:0] _2999;
    wire [15:0] _415;
    wire [3:0] _7669;
    wire [3:0] _417;
    wire _7670;
    wire [3:0] _7671;
    wire [7:0] _7673;
    wire [5:0] _419;
    wire [7:0] _7667;
    wire [7:0] _7674;
    wire [15:0] _7675;
    wire _7676;
    wire _7699;
    wire [5:0] _421;
    wire [5:0] _7685;
    wire _7686;
    wire [9:0] _7681;
    wire _7683;
    wire _7679;
    wire _423;
    wire _7680;
    wire _7684;
    wire _7687;
    wire _7689;
    wire _7690;
    wire _7691;
    wire _7692;
    wire _7693;
    wire _7695;
    wire _7697;
    wire _424;
    reg g_len_cap;
    wire _7700;
    wire _7702;
    wire _425;
    reg g_len_known;
    wire [15:0] _3000;
    wire [15:0] _7832;
    wire _2987;
    wire _2983;
    wire _2988;
    wire _3002;
    wire [15:0] _7833;
    wire [15:0] _7834;
    wire [15:0] _7835;
    wire [15:0] _7826;
    wire [15:0] _7827;
    wire [15:0] _7828;
    wire [5:0] _427;
    wire [5:0] _7817;
    wire _6829;
    wire _429;
    wire _7801;
    wire [15:0] _431;
    wire [15:0] _433;
    wire _7704;
    wire _7705;
    wire _7706;
    wire _7708;
    wire _434;
    reg g_prev;
    wire _4025;
    wire _7710;
    wire _7711;
    wire _435;
    reg _4021;
    wire _4017;
    wire _2890;
    wire [17:0] _2885;
    wire [18:0] _2881;
    wire [18:0] _2879;
    reg [18:0] _2882;
    wire _2883;
    wire _2884;
    wire [18:0] _2886;
    wire [17:0] _2877;
    wire _2875;
    wire _2876;
    wire [18:0] _2878;
    wire _2887;
    wire [17:0] _2872;
    wire _2867;
    wire _2866;
    wire _2868;
    wire [16:0] _2862;
    wire _2855;
    wire [1:0] _2856;
    wire [3:0] _2857;
    wire [7:0] _2858;
    wire [15:0] _2859;
    wire [16:0] _2860;
    wire [16:0] _2853;
    wire [16:0] _2861;
    wire _2846;
    wire _7780;
    wire _7777;
    wire _7778;
    wire _7779;
    wire _2913;
    wire _2914;
    wire [15:0] _2852;
    wire [15:0] _7762;
    wire [15:0] _7763;
    wire [15:0] _7764;
    wire [15:0] _7766;
    wire [15:0] _7767;
    wire [15:0] _7769;
    wire _7745;
    wire [16:0] _7737;
    reg [16:0] _7740;
    wire [16:0] _7732;
    wire [16:0] _7731;
    wire [16:0] _7733;
    reg [16:0] _7736;
    wire [7:0] _437;
    wire [8:0] _7749;
    wire [7:0] _7751;
    wire [7:0] _7752;
    wire [7:0] _7753;
    wire [7:0] _7755;
    wire [7:0] _438;
    reg [7:0] _7720;
    wire [8:0] _7748;
    wire [8:0] _7750;
    wire _7756;
    wire _7757;
    wire _7758;
    wire _7760;
    wire _439;
    reg g_extra;
    wire [16:0] _7741;
    wire [16:0] _7727;
    wire _7742;
    wire _2916;
    wire _2917;
    wire _7725;
    wire _2910;
    wire _2909;
    wire _2911;
    wire _7724;
    wire _7726;
    wire _7743;
    wire _2810;
    wire _2811;
    wire _2812;
    wire _7746;
    wire _7722;
    wire _7721;
    wire _7723;
    wire _7747;
    wire [15:0] _7771;
    wire _7716;
    wire _7713;
    wire _7712;
    wire _7714;
    wire _7715;
    wire _7717;
    wire [15:0] _7772;
    wire [15:0] _7774;
    wire [15:0] _440;
    reg [15:0] g_ph;
    wire _2912;
    wire _2840;
    wire _2839;
    wire _2838;
    wire _2837;
    wire _2836;
    wire _2835;
    wire _2834;
    wire _2833;
    reg _2841;
    reg _2844;
    wire _2845;
    wire _2864;
    wire _2865;
    wire _2915;
    wire [17:0] _2906;
    wire _2904;
    wire _2905;
    wire [18:0] _2907;
    wire [17:0] _2902;
    wire [14:0] _2893;
    wire [15:0] _2894;
    reg [15:0] _2897;
    wire [18:0] _2899;
    wire _2900;
    wire _2901;
    wire [18:0] _2903;
    wire _2908;
    wire _7775;
    wire _7776;
    wire _7781;
    wire _7782;
    wire _7784;
    wire _441;
    reg g_hoff;
    wire _2847;
    wire [16:0] _2863;
    wire [18:0] _2869;
    wire _2870;
    wire _2871;
    wire [18:0] _2873;
    wire [17:0] _2828;
    wire [18:0] _2821;
    wire [15:0] _443;
    wire [14:0] _2817;
    wire [18:0] _2819;
    wire [18:0] _2822;
    reg [18:0] _2825;
    wire _2826;
    wire _2827;
    wire [18:0] _2829;
    wire _2874;
    wire _2888;
    wire _1244;
    wire _2814;
    wire _2813;
    wire _2815;
    wire _2889;
    wire _2891;
    wire _7709;
    wire _7786;
    wire _7788;
    wire _7790;
    wire _444;
    reg _4015;
    wire _4011;
    wire _4012;
    wire _4016;
    wire _4018;
    wire _4022;
    wire _4010;
    wire _4026;
    wire [15:0] _7791;
    wire [15:0] _7792;
    wire [15:0] _7793;
    wire [15:0] _7795;
    wire [15:0] _445;
    reg [15:0] g_sr;
    wire [14:0] _6797;
    wire [15:0] _6798;
    wire [15:0] _6799;
    wire [15:0] _6800;
    wire _6802;
    wire _447;
    wire _6792;
    wire _6793;
    wire _6803;
    wire _7797;
    wire _7798;
    wire _7799;
    wire _7800;
    wire _7802;
    wire _448;
    reg g_hunt;
    wire _6827;
    wire _6826;
    wire _6828;
    wire _6830;
    wire _6831;
    wire [5:0] _7818;
    wire _2982;
    wire [5:0] _7819;
    wire [5:0] _7820;
    wire [5:0] _7811;
    wire [5:0] _7812;
    wire [5:0] _7813;
    wire [5:0] _7814;
    wire [5:0] _7815;
    wire [5:0] _7821;
    wire [5:0] _7822;
    wire [5:0] _7824;
    wire [5:0] _449;
    reg [5:0] g_left;
    wire _3064;
    wire _3065;
    wire _3059;
    wire _3066;
    wire [15:0] _7829;
    wire [15:0] _7830;
    wire [15:0] _7836;
    wire [15:0] _7838;
    wire [15:0] _450;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3634;
    wire _3635;
    wire _3638;
    wire _4620;
    wire _4622;
    wire _7839;
    wire _7840;
    wire _7841;
    wire _7845;
    wire _7603;
    wire _7598;
    wire _7599;
    wire _7600;
    wire _7601;
    wire _7604;
    wire _7847;
    wire _7629;
    wire _7630;
    wire _7631;
    wire _7632;
    wire _7633;
    wire _7634;
    wire _7635;
    wire _7626;
    wire _7621;
    wire _7622;
    wire _7623;
    wire _7624;
    wire _7627;
    wire _7628;
    wire _7636;
    wire _7619;
    wire _7614;
    wire _7615;
    wire _7616;
    wire _7617;
    wire _7620;
    wire _7637;
    wire _7849;
    wire _451;
    reg _2323;
    wire _7851;
    wire _452;
    wire _3041;
    wire _454;
    wire _3042;
    wire _2316;
    wire _3043;
    wire _3044;
    wire _3045;
    wire _3047;
    wire _3058;
    wire [2:0] _7869;
    wire [2:0] _7887;
    wire [2:0] _7889;
    wire [2:0] _455;
    reg [2:0] g_run;
    wire _2980;
    wire [1:0] _457;
    wire _2975;
    wire _2976;
    wire _2981;
    wire _4035;
    wire _7902;
    wire _7891;
    wire _7903;
    wire _7905;
    wire _458;
    reg g_slip;
    wire [1:0] _460;
    wire _2802;
    wire _2799;
    reg _2796;
    wire _2789;
    wire _2788;
    wire _2787;
    wire _2786;
    wire _2785;
    wire _2784;
    wire _2783;
    wire _2782;
    wire [2:0] _462;
    reg _2790;
    reg _2793;
    wire _2797;
    wire _2798;
    wire _2800;
    wire _2803;
    wire _2804;
    wire _2808;
    wire _2809;
    wire _2941;
    wire _2780;
    wire _2781;
    wire _2972;
    wire _2779;
    wire _2973;
    wire [1:0] _7969;
    wire _3036;
    wire _3031;
    wire _3032;
    wire _3033;
    wire _3034;
    wire _3037;
    wire [1:0] _7971;
    wire _7808;
    wire _7803;
    wire _7804;
    wire _7805;
    wire _7806;
    wire _7809;
    wire [1:0] _7978;
    wire _3023;
    wire _3018;
    wire _3019;
    wire _3020;
    wire _3021;
    wire _3024;
    wire [1:0] _7985;
    wire _3979;
    wire _3980;
    wire _3981;
    wire _3982;
    wire _3983;
    wire _3984;
    wire _3985;
    wire _3976;
    wire _3971;
    wire _3972;
    wire _3973;
    wire _3974;
    wire _3977;
    wire _3978;
    wire _3986;
    wire [1:0] _7987;
    wire [1:0] _463;
    reg [1:0] g_mode;
    wire _2318;
    wire _465;
    wire _6017;
    wire _467;
    wire _6015;
    wire _6016;
    wire _6018;
    wire _6020;
    wire _6024;
    wire _6025;
    wire f_strobe1;
    wire _6048;
    wire _6041;
    wire _7988;
    wire _6034;
    wire _6035;
    wire _6036;
    wire _7990;
    wire _468;
    reg g_ck_slot_0;
    wire _6039;
    wire _470;
    wire _6037;
    wire _6038;
    wire _6040;
    wire _6042;
    wire _6046;
    wire _6047;
    wire f_strobe0;
    wire _7991;
    wire _471;
    wire [6:0] _8045;
    wire [7:0] _8046;
    wire _473;
    wire _475;
    wire _8039;
    wire _8034;
    wire _8035;
    wire _8036;
    wire _8037;
    wire _8040;
    wire _8041;
    wire _8042;
    wire _8030;
    wire _8025;
    wire _8026;
    wire _8027;
    wire _8028;
    wire _8031;
    wire _8032;
    wire _8033;
    wire _8043;
    wire _8016;
    wire _8017;
    wire _8018;
    wire _8019;
    wire _8020;
    wire _8021;
    wire _8022;
    wire _8013;
    wire _8008;
    wire _8009;
    wire _8010;
    wire _8011;
    wire _8014;
    wire _8015;
    wire _8023;
    wire _8000;
    wire _8001;
    wire _8002;
    wire _8003;
    wire _8004;
    wire _8005;
    wire _8006;
    wire _7997;
    wire _7992;
    wire _7993;
    wire _7994;
    wire _7995;
    wire _7998;
    wire _7999;
    wire _8007;
    wire _8024;
    wire _8044;
    wire _476;
    wire [7:0] _8048;
    wire [7:0] _477;
    reg [7:0] f_strobes;
    wire _2642;
    wire [2:0] _479;
    reg f_samp0;
    wire _2636;
    wire _2637;
    reg _2633;
    wire _2634;
    wire _2626;
    wire _2625;
    wire _2624;
    wire _2623;
    wire _2622;
    wire _2621;
    wire _2620;
    wire _2619;
    wire [2:0] _481;
    reg _2627;
    reg _2630;
    wire _2635;
    wire _483;
    wire _2638;
    wire _2651;
    wire _2733;
    wire _2730;
    wire _2729;
    wire _2731;
    wire _2734;
    wire _2735;
    wire _2728;
    wire _2736;
    wire _2737;
    wire _2726;
    wire _8316;
    wire [7:0] _2290;
    wire _8053;
    wire [7:0] _485;
    wire _8051;
    wire _8054;
    wire [7:0] _8056;
    wire _8049;
    wire [7:0] _8057;
    wire [7:0] _486;
    reg [7:0] _2292;
    wire [12:0] _2294;
    wire _2295;
    wire _2296;
    wire [12:0] _2285;
    wire [11:0] _488;
    wire [12:0] _2284;
    wire [12:0] f_pkt_addr0;
    wire _2287;
    wire _2288;
    wire [11:0] _490;
    wire [11:0] _8076;
    wire [11:0] _8073;
    wire _8071;
    wire [11:0] _8074;
    wire _2299;
    wire _2303;
    wire f_pkt_wr0;
    wire _8059;
    wire _8061;
    wire _492;
    wire _494;
    wire _496;
    wire _7357;
    wire _7358;
    wire _7359;
    wire _498;
    wire _7356;
    wire f_spec_we;
    wire _8063;
    wire _499;
    reg f_pkt_wv0;
    wire _2767;
    wire _2769;
    wire _2765;
    wire f_pkt_push0;
    wire _2770;
    wire f_pkt_acc0;
    wire [11:0] _8077;
    wire [11:0] _8079;
    wire [11:0] _500;
    reg [11:0] _2282;
    wire _2283;
    wire _2289;
    wire _2297;
    wire _2278;
    wire _2273;
    wire _2268;
    wire _8105;
    wire _8107;
    wire _501;
    reg _2262;
    wire _2258;
    wire _2259;
    wire _2263;
    wire _2269;
    wire _2274;
    wire _2279;
    wire f_pkt_tx_req0;
    wire _2304;
    wire _2237;
    wire _503;
    wire _2236;
    wire f_store_we;
    wire _2249;
    wire _2250;
    wire _2246;
    wire _2247;
    wire _2248;
    wire f_late_leaves;
    wire _2252;
    wire _2244;
    wire _2245;
    wire _2253;
    wire _2240;
    wire _2241;
    wire _2242;
    wire f_fetch_rd;
    wire _2255;
    wire _2256;
    wire _2257;
    wire f_pkt_g0;
    wire _8108;
    wire _8110;
    wire _8112;
    wire _504;
    reg _2277;
    wire _8309;
    wire _505;
    wire _3601;
    wire _3595;
    wire _3594;
    wire _3596;
    wire _3597;
    wire _3598;
    wire _3599;
    wire _3600;
    wire _3592;
    wire _3593;
    wire _3602;
    wire _4614;
    wire [2:0] _8120;
    wire [2:0] _8121;
    wire [2:0] _8122;
    wire [2:0] _8123;
    wire [2:0] _8124;
    wire [2:0] _8114;
    wire [2:0] _8115;
    wire [2:0] _8116;
    wire [2:0] _8117;
    wire [2:0] _8118;
    wire [2:0] _8125;
    wire [2:0] _8127;
    wire [2:0] _506;
    reg [2:0] g_bitpos_0;
    wire _3589;
    wire [7:0] _8143;
    wire [7:0] _8144;
    wire [7:0] _507;
    reg [7:0] g_lim_0;
    wire [15:0] _2679;
    wire [15:0] _509;
    wire [3:0] _8135;
    wire [3:0] _511;
    wire _8136;
    wire [3:0] _8137;
    wire [7:0] _8139;
    wire [5:0] _513;
    wire [7:0] _8133;
    wire [7:0] _8140;
    wire [15:0] _8141;
    wire _8142;
    wire _8165;
    wire [5:0] _515;
    wire [5:0] _8151;
    wire _8152;
    wire [9:0] _8147;
    wire _8149;
    wire _8145;
    wire _517;
    wire _8146;
    wire _8150;
    wire _8153;
    wire _8155;
    wire _8156;
    wire _8157;
    wire _8158;
    wire _8159;
    wire _8161;
    wire _8163;
    wire _518;
    reg g_len_cap_0;
    wire _8166;
    wire _8168;
    wire _519;
    reg g_len_known_0;
    wire [15:0] _2680;
    wire [15:0] _8298;
    wire [15:0] _8299;
    wire [15:0] _8300;
    wire [15:0] _8301;
    wire [15:0] _8292;
    wire [15:0] _8293;
    wire [15:0] _8294;
    wire [5:0] _521;
    wire [5:0] _8283;
    wire _6911;
    wire _523;
    wire _8267;
    wire [15:0] _525;
    wire [15:0] _527;
    wire _8170;
    wire _8171;
    wire _8172;
    wire _8174;
    wire _528;
    reg g_prev_0;
    wire _3953;
    wire _8176;
    wire _8177;
    wire _529;
    reg _3949;
    wire _3945;
    wire _2567;
    wire [17:0] _2562;
    wire [18:0] _2556;
    reg [18:0] _2559;
    wire _2560;
    wire _2561;
    wire [18:0] _2563;
    wire [17:0] _2554;
    wire _2552;
    wire _2553;
    wire [18:0] _2555;
    wire _2564;
    wire [17:0] _2549;
    wire _2544;
    wire _2543;
    wire _2545;
    wire [16:0] _2539;
    wire _2532;
    wire [1:0] _2533;
    wire [3:0] _2534;
    wire [7:0] _2535;
    wire [15:0] _2536;
    wire [16:0] _2537;
    wire [16:0] _2530;
    wire [16:0] _2538;
    wire _2523;
    wire _8246;
    wire _8243;
    wire _8244;
    wire _8245;
    wire _2590;
    wire _2591;
    wire [15:0] _2529;
    wire [15:0] _8228;
    wire [15:0] _8229;
    wire [15:0] _8230;
    wire [15:0] _8232;
    wire [15:0] _8233;
    wire [15:0] _8235;
    wire _8211;
    wire [16:0] _8203;
    reg [16:0] _8206;
    wire [16:0] _8197;
    wire [16:0] _8199;
    reg [16:0] _8202;
    wire [7:0] _531;
    wire [8:0] _8215;
    wire [7:0] _8217;
    wire [7:0] _8218;
    wire [7:0] _8219;
    wire [7:0] _8221;
    wire [7:0] _532;
    reg [7:0] _8186;
    wire [8:0] _8214;
    wire [8:0] _8216;
    wire _8222;
    wire _8223;
    wire _8224;
    wire _8226;
    wire _533;
    reg g_extra_0;
    wire [16:0] _8207;
    wire [16:0] _8193;
    wire _8208;
    wire _2593;
    wire _2594;
    wire _8191;
    wire _2587;
    wire _2586;
    wire _2588;
    wire _8190;
    wire _8192;
    wire _8209;
    wire _2484;
    wire _2485;
    wire _2486;
    wire _8212;
    wire _8188;
    wire _8187;
    wire _8189;
    wire _8213;
    wire [15:0] _8237;
    wire _8182;
    wire _8179;
    wire _8178;
    wire _8180;
    wire _8181;
    wire _8183;
    wire [15:0] _8238;
    wire [15:0] _8240;
    wire [15:0] _534;
    reg [15:0] g_ph_0;
    wire _2589;
    wire _2517;
    wire _2516;
    wire _2515;
    wire _2514;
    wire _2513;
    wire _2512;
    wire _2511;
    wire [7:0] _536;
    reg [7:0] _2509;
    wire _2510;
    reg _2518;
    reg _2521;
    wire _2522;
    wire _2541;
    wire _2542;
    wire _2592;
    wire [17:0] _2583;
    wire _2581;
    wire _2582;
    wire [18:0] _2584;
    wire [17:0] _2579;
    wire [14:0] _2570;
    wire [15:0] _2571;
    reg [15:0] _2574;
    wire [18:0] _2576;
    wire _2577;
    wire _2578;
    wire [18:0] _2580;
    wire _2585;
    wire _8241;
    wire _8242;
    wire _8247;
    wire _8248;
    wire _8250;
    wire _537;
    reg g_hoff_0;
    wire _2524;
    wire [16:0] _2540;
    wire [18:0] _2546;
    wire _2547;
    wire _2548;
    wire [18:0] _2550;
    wire [17:0] _2502;
    wire [18:0] _2495;
    wire [15:0] _539;
    wire [14:0] _2491;
    wire [18:0] _2493;
    wire [18:0] _2496;
    reg [18:0] _2499;
    wire _2500;
    wire _2501;
    wire [18:0] _2503;
    wire _2551;
    wire _2565;
    wire _1210;
    wire _2488;
    wire _2487;
    wire _2489;
    wire _2566;
    wire _2568;
    wire _8175;
    wire _8252;
    wire _8254;
    wire _8256;
    wire _540;
    reg _3943;
    wire _3939;
    wire _3940;
    wire _3944;
    wire _3946;
    wire _3950;
    wire _3938;
    wire _3954;
    wire [15:0] _8257;
    wire [15:0] _8258;
    wire [15:0] _8259;
    wire [15:0] _8261;
    wire [15:0] _541;
    reg [15:0] g_sr_0;
    wire [14:0] _6889;
    wire [15:0] _6890;
    wire [15:0] _6891;
    wire [15:0] _6892;
    wire _6894;
    wire _543;
    wire _6884;
    wire _6885;
    wire _6895;
    wire _8263;
    wire _8264;
    wire _8265;
    wire _8266;
    wire _8268;
    wire _544;
    reg g_hunt_0;
    wire _6909;
    wire _6908;
    wire _6910;
    wire _6912;
    wire _6913;
    wire [5:0] _8284;
    wire _2662;
    wire [5:0] _8285;
    wire [5:0] _8286;
    wire [5:0] _8277;
    wire [5:0] _8278;
    wire [5:0] _8279;
    wire [5:0] _8280;
    wire [5:0] _8281;
    wire [5:0] _8287;
    wire [5:0] _8288;
    wire [5:0] _8290;
    wire [5:0] _545;
    reg [5:0] g_left_0;
    wire _2744;
    wire _2745;
    wire _2739;
    wire _2746;
    wire [15:0] _8295;
    wire [15:0] _8296;
    wire [15:0] _8302;
    wire [15:0] _8304;
    wire [15:0] _546;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3586;
    wire _3587;
    wire _3590;
    wire _4613;
    wire _4615;
    wire _8305;
    wire _8306;
    wire _8307;
    wire _8311;
    wire _8069;
    wire _8064;
    wire _8065;
    wire _8066;
    wire _8067;
    wire _8070;
    wire _8313;
    wire _8095;
    wire _8096;
    wire _8097;
    wire _8098;
    wire _8099;
    wire _8100;
    wire _8101;
    wire _8092;
    wire _8087;
    wire _8088;
    wire _8089;
    wire _8090;
    wire _8093;
    wire _8094;
    wire _8102;
    wire _8085;
    wire _8080;
    wire _8081;
    wire _8082;
    wire _8083;
    wire _8086;
    wire _8103;
    wire _8315;
    wire _547;
    reg _2272;
    wire _8317;
    wire _548;
    wire _2721;
    wire _550;
    wire _2722;
    wire _2265;
    wire _2723;
    wire _2724;
    wire _2725;
    wire _2727;
    wire _2738;
    wire [2:0] _8335;
    wire [2:0] _8353;
    wire [2:0] _8355;
    wire [2:0] _551;
    reg [2:0] g_run_0;
    wire _2660;
    wire [1:0] _553;
    wire _2655;
    wire _2656;
    wire _2661;
    wire _3963;
    wire _8368;
    wire _8357;
    wire _8369;
    wire _8371;
    wire _554;
    reg g_slip_0;
    wire _2476;
    wire _2473;
    reg _2470;
    wire _2463;
    wire _2462;
    wire _2461;
    wire _2460;
    wire _2459;
    wire _2458;
    wire _2457;
    wire _2456;
    wire [2:0] _556;
    reg _2464;
    reg _2467;
    wire _2471;
    wire _2472;
    wire _2474;
    wire _2477;
    wire _2478;
    wire _2482;
    wire _2483;
    wire _2618;
    wire _558;
    wire _2454;
    wire _2455;
    wire _2652;
    wire [1:0] _560;
    wire _3921;
    wire _3922;
    wire _562;
    wire _3918;
    wire _564;
    wire _566;
    wire _3915;
    wire _3916;
    wire _3917;
    wire _3919;
    wire _3923;
    wire _3924;
    wire _3929;
    wire [1:0] _8385;
    wire [1:0] _8439;
    wire _2716;
    wire _2711;
    wire _2712;
    wire _2713;
    wire _2714;
    wire _2717;
    wire [1:0] _8441;
    wire _8274;
    wire _8269;
    wire _8270;
    wire _8271;
    wire _8272;
    wire _8275;
    wire [1:0] _8448;
    wire _2703;
    wire _2698;
    wire _2699;
    wire _2700;
    wire _2701;
    wire _2704;
    wire [1:0] _8455;
    wire _3907;
    wire _3908;
    wire _3909;
    wire _3910;
    wire _3911;
    wire _568;
    wire _3912;
    wire _3913;
    wire [2:0] _3390;
    wire [2:0] _3389;
    wire [2:0] _3388;
    wire [2:0] _3387;
    reg [2:0] f_w_tx_pin;
    wire _8372;
    wire _8373;
    wire [2:0] _8375;
    wire [2:0] f_lane_cmd;
    wire _3895;
    wire [5:0] _571;
    wire _3890;
    wire _3891;
    wire _3892;
    wire _3893;
    wire _3896;
    wire _3902;
    wire _3914;
    wire [1:0] _8457;
    wire [1:0] _572;
    reg [1:0] g_mode_0;
    wire _2267;
    wire _2453;
    wire _2653;
    wire _2663;
    wire _2668;
    wire _2682;
    wire _2691;
    wire g_rx_push_0;
    wire _2707;
    reg g_push_r_0;
    wire _2764;
    wire _4048;
    wire _4060;
    wire _7093;
    wire _574;
    wire _7094;
    wire _575;
    wire _6365;
    wire _6367;
    wire _8458;
    wire [5:0] _8464;
    reg [5:0] _8467;
    wire [5:0] _576;
    wire f_tx_empty;
    wire _1157;
    wire _8475;
    wire _3460;
    wire _3458;
    wire _3461;
    wire [2:0] _3099;
    wire [2:0] _3098;
    wire [2:0] _3097;
    wire [2:0] _3096;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _3453;
    wire _3455;
    wire _3383;
    wire _3382;
    wire _3381;
    wire _3380;
    reg _3384;
    wire _3451;
    wire [1:0] _3106;
    wire [1:0] _3105;
    wire [1:0] _3104;
    wire [1:0] _3103;
    reg [1:0] f_w_rx_op;
    wire _3449;
    wire _578;
    wire _3447;
    wire _3450;
    wire _3452;
    wire _3456;
    wire f_tb_load;
    wire _8474;
    wire _8476;
    wire _8480;
    wire _8471;
    wire [1:0] _3439;
    wire [1:0] _3437;
    wire [1:0] _3436;
    wire [1:0] _3435;
    wire [1:0] _3434;
    reg [1:0] _3438;
    wire [1:0] f_a_tx_op;
    wire _8469;
    wire _8472;
    wire _8473;
    wire _8481;
    wire _579;
    reg _8484;
    wire _8488;
    wire f_tx_last;
    wire _1571;
    wire _1570;
    wire _1572;
    wire _1573;
    wire _1574;
    wire [3:0] _1568;
    reg _1575;
    wire _1576;
    wire [15:0] _1560;
    wire [15:0] _1559;
    wire [15:0] _1561;
    wire [14:0] _1556;
    wire _1558;
    wire [15:0] _1563;
    wire _1565;
    reg [16:0] _1551;
    wire [15:0] _1540;
    wire [15:0] _1539;
    wire [15:0] _1541;
    wire [14:0] _1535;
    wire [14:0] _1534;
    wire _1532;
    wire _1533;
    wire [14:0] _1536;
    wire _1538;
    wire [15:0] _1543;
    wire [16:0] _1544;
    wire [16:0] _1545;
    reg [16:0] _1548;
    wire [16:0] _1552;
    wire _1553;
    wire _1554;
    wire [15:0] _1526;
    wire [14:0] _1524;
    wire [15:0] _1525;
    wire _1523;
    wire [15:0] _1527;
    wire _1529;
    reg [16:0] _1519;
    wire [16:0] _1512;
    wire [15:0] _1464;
    wire [14:0] _1461;
    wire [14:0] _1460;
    wire _1458;
    wire _1459;
    wire [14:0] _1462;
    wire [15:0] _1463;
    wire _1455;
    wire _1454;
    wire _1452;
    wire _1453;
    wire _1456;
    wire [15:0] _1465;
    wire [16:0] _1466;
    wire [16:0] _1513;
    reg [16:0] _1516;
    wire [16:0] _1520;
    wire gnd;
    wire [16:0] _1450;
    wire _1521;
    wire _1522;
    wire _1530;
    wire _1555;
    reg [15:0] _8524;
    wire [15:0] _8515;
    wire _8508;
    wire [15:0] _8509;
    wire [15:0] _8505;
    wire _8501;
    wire _8502;
    wire _8503;
    wire [15:0] _8506;
    wire _8498;
    wire _8499;
    wire [15:0] _8510;
    wire _8496;
    wire _8497;
    wire [15:0] _8516;
    wire [15:0] _8518;
    wire [15:0] _581;
    reg [15:0] _8521;
    wire [15:0] _8525;
    wire [15:0] _582;
    reg [15:0] _8717;
    reg [2:0] _1913;
    wire _1899;
    wire [2:0] _1901;
    wire _1896;
    wire [2:0] _1898;
    wire _1902;
    wire [2:0] _1903;
    wire _1891;
    wire [2:0] _1893;
    wire _1888;
    wire [2:0] _1890;
    wire _1894;
    wire [2:0] _1895;
    wire _1904;
    wire [2:0] _1905;
    wire _1881;
    wire [2:0] _1883;
    wire _1878;
    wire [2:0] _1880;
    wire _1884;
    wire [2:0] _1885;
    wire _1873;
    wire [2:0] _1875;
    wire [7:0] _1868;
    wire [7:0] _1867;
    wire _1865;
    wire _1866;
    wire [7:0] _1869;
    wire _1870;
    wire [2:0] _1872;
    wire _1876;
    wire [2:0] _1877;
    wire _1886;
    wire [2:0] _1887;
    wire _1906;
    wire [2:0] _1907;
    reg [2:0] _1910;
    wire [2:0] f_adjage3;
    reg [2:0] _1805;
    wire _1716;
    wire [2:0] _1718;
    wire _1713;
    wire [2:0] _1715;
    wire _1719;
    wire [2:0] _1720;
    wire _1708;
    wire [2:0] _1710;
    wire _1705;
    wire [2:0] _1707;
    wire _1711;
    wire [2:0] _1712;
    wire _1721;
    wire [2:0] _1722;
    wire _1698;
    wire [2:0] _1700;
    wire _1695;
    wire [2:0] _1697;
    wire _1701;
    wire [2:0] _1702;
    wire _1690;
    wire [2:0] _1692;
    wire [7:0] _1685;
    reg [127:0] _8537;
    wire [127:0] _8533;
    wire _8529;
    wire [127:0] _8530;
    wire [127:0] _8531;
    wire _8527;
    wire [127:0] _8532;
    wire _8526;
    wire [127:0] _8534;
    wire [127:0] _583;
    reg [127:0] _3751;
    wire [127:0] _8538;
    wire [127:0] _584;
    wire [7:0] _1684;
    wire _1682;
    wire _1683;
    wire [7:0] _1686;
    wire _1687;
    wire [2:0] _1689;
    wire _1693;
    wire [2:0] _1694;
    wire _1703;
    wire [2:0] _1704;
    wire _1723;
    wire [2:0] _1724;
    reg [2:0] _1802;
    wire [2:0] f_adjage2;
    reg [2:0] _1592;
    wire _1503;
    wire [2:0] _1505;
    wire _1500;
    wire [2:0] _1502;
    wire _1506;
    wire [2:0] _1507;
    wire _1495;
    wire [2:0] _1497;
    wire _1492;
    wire [2:0] _1494;
    wire _1498;
    wire [2:0] _1499;
    wire _1508;
    wire [2:0] _1509;
    wire _1485;
    wire [2:0] _1487;
    wire _1482;
    wire [2:0] _1484;
    wire _1488;
    wire [2:0] _1489;
    wire _1477;
    wire [2:0] _1479;
    wire [7:0] _1472;
    reg [127:0] _8550;
    wire [127:0] _8546;
    wire _8542;
    wire [127:0] _8543;
    wire [127:0] _8544;
    wire _8540;
    wire [127:0] _8545;
    wire _8539;
    wire [127:0] _8547;
    wire [127:0] _585;
    reg [127:0] _3755;
    wire [127:0] _8551;
    wire [127:0] _586;
    wire [7:0] _1471;
    wire _1469;
    wire _1470;
    wire [7:0] _1473;
    wire _1474;
    wire [2:0] _1476;
    wire _1480;
    wire [2:0] _1481;
    wire _1490;
    wire [2:0] _1491;
    wire _1510;
    wire [2:0] _1511;
    reg [2:0] _1589;
    wire [2:0] f_adjage1;
    reg [2:0] _1317;
    wire [2:0] _1069;
    wire [2:0] _1066;
    wire [2:0] _1063;
    reg [2:0] _8563;
    wire [2:0] _8555;
    wire _8553;
    wire [2:0] _8556;
    wire _8552;
    wire [2:0] _8557;
    wire [2:0] _587;
    reg [2:0] _8560;
    wire [2:0] _8564;
    wire [2:0] f_tage0;
    wire _1058;
    wire _1059;
    wire _1056;
    wire _1060;
    wire _1061;
    wire [2:0] _1064;
    wire _1053;
    wire _1054;
    wire _1052;
    wire _1055;
    wire [2:0] _1067;
    wire _1049;
    wire _1048;
    wire _1050;
    wire _1051;
    wire [2:0] _1070;
    wire _1045;
    wire _1046;
    wire [2:0] _1071;
    wire _1043;
    wire [2:0] _1072;
    wire [2:0] _1039;
    wire [2:0] _1036;
    wire [2:0] _1033;
    reg [2:0] _8576;
    wire [2:0] _8568;
    wire _8566;
    wire [2:0] _8569;
    wire _8565;
    wire [2:0] _8570;
    wire [2:0] _589;
    reg [2:0] _8573;
    wire [2:0] _8577;
    wire [2:0] f_tage1;
    wire _1028;
    wire _1029;
    wire _1026;
    wire _1030;
    wire _1031;
    wire [2:0] _1034;
    wire _1023;
    wire _1024;
    wire _1022;
    wire _1025;
    wire [2:0] _1037;
    wire _1019;
    wire _1018;
    wire _1020;
    wire _1021;
    wire [2:0] _1040;
    wire _1015;
    wire _1016;
    wire [2:0] _1041;
    wire _1013;
    wire [2:0] _1042;
    wire _1073;
    wire [2:0] _1074;
    wire [2:0] _1007;
    wire [2:0] _1004;
    wire [2:0] _1001;
    reg [2:0] _8589;
    wire [2:0] _8581;
    wire _8579;
    wire [2:0] _8582;
    wire _8578;
    wire [2:0] _8583;
    wire [2:0] _591;
    reg [2:0] _8586;
    wire [2:0] _8590;
    wire [2:0] f_tage2;
    wire _996;
    wire _997;
    wire _994;
    wire _998;
    wire _999;
    wire [2:0] _1002;
    wire _991;
    wire _992;
    wire _990;
    wire _993;
    wire [2:0] _1005;
    wire _987;
    wire _986;
    wire _988;
    wire _989;
    wire [2:0] _1008;
    wire _983;
    wire _984;
    wire [2:0] _1009;
    wire _981;
    wire [2:0] _1010;
    wire [2:0] _977;
    wire [2:0] _974;
    wire [2:0] _971;
    reg [2:0] _8602;
    wire [2:0] _8594;
    wire _8592;
    wire [2:0] _8595;
    wire _8591;
    wire [2:0] _8596;
    wire [2:0] _593;
    reg [2:0] _8599;
    wire [2:0] _8603;
    wire [2:0] f_tage3;
    wire _966;
    wire _967;
    wire _964;
    wire _968;
    wire _969;
    wire [2:0] _972;
    wire _961;
    wire _962;
    wire _960;
    wire _963;
    wire [2:0] _975;
    wire _957;
    wire _956;
    wire _958;
    wire _959;
    wire [2:0] _978;
    wire _953;
    wire _954;
    wire [2:0] _979;
    wire _951;
    wire [2:0] _980;
    wire _1011;
    wire [2:0] _1012;
    wire _1075;
    wire [2:0] _1076;
    wire [2:0] _943;
    wire [2:0] _940;
    wire [2:0] _937;
    reg [2:0] _8615;
    wire [2:0] _8607;
    wire _8605;
    wire [2:0] _8608;
    wire _8604;
    wire [2:0] _8609;
    wire [2:0] _595;
    reg [2:0] _8612;
    wire [2:0] _8616;
    wire [2:0] f_tage4;
    wire _932;
    wire _933;
    wire _930;
    wire _934;
    wire _935;
    wire [2:0] _938;
    wire _927;
    wire _928;
    wire _926;
    wire _929;
    wire [2:0] _941;
    wire _923;
    wire _922;
    wire _924;
    wire _925;
    wire [2:0] _944;
    wire _919;
    wire _920;
    wire [2:0] _945;
    wire _917;
    wire [2:0] _946;
    wire [2:0] _913;
    wire [2:0] _910;
    wire [2:0] _907;
    reg [2:0] _8628;
    wire [2:0] _8620;
    wire _8618;
    wire [2:0] _8621;
    wire _8617;
    wire [2:0] _8622;
    wire [2:0] _597;
    reg [2:0] _8625;
    wire [2:0] _8629;
    wire [2:0] f_tage5;
    wire _902;
    wire _903;
    wire _900;
    wire _904;
    wire _905;
    wire [2:0] _908;
    wire _897;
    wire _898;
    wire _896;
    wire _899;
    wire [2:0] _911;
    wire _893;
    wire _892;
    wire _894;
    wire _895;
    wire [2:0] _914;
    wire _889;
    wire _890;
    wire [2:0] _915;
    wire _887;
    wire [2:0] _916;
    wire _947;
    wire [2:0] _948;
    wire [2:0] _881;
    wire [2:0] _878;
    wire [2:0] _875;
    reg [2:0] _8641;
    wire [2:0] _8633;
    wire _8631;
    wire [2:0] _8634;
    wire _8630;
    wire [2:0] _8635;
    wire [2:0] _599;
    reg [2:0] _8638;
    wire [2:0] _8642;
    wire [2:0] f_tage6;
    wire _870;
    wire _871;
    wire _868;
    wire _872;
    wire _873;
    wire [2:0] _876;
    wire _865;
    wire _866;
    wire _864;
    wire _867;
    wire [2:0] _879;
    wire _861;
    wire _860;
    wire _862;
    wire _863;
    wire [2:0] _882;
    wire _857;
    wire _858;
    wire [2:0] _883;
    wire _855;
    wire [2:0] _884;
    wire [2:0] _851;
    wire [2:0] _848;
    wire [2:0] _845;
    reg [2:0] _8654;
    wire [2:0] _8646;
    wire _8644;
    wire [2:0] _8647;
    wire _8643;
    wire [2:0] _8648;
    wire [2:0] _601;
    reg [2:0] _8651;
    wire [2:0] _8655;
    wire [2:0] f_tage7;
    wire _831;
    wire _832;
    wire _829;
    wire _833;
    wire _843;
    wire [2:0] _846;
    wire _826;
    wire _827;
    wire _825;
    wire _828;
    wire [2:0] _849;
    wire _822;
    wire _821;
    wire _823;
    wire _824;
    wire [2:0] _852;
    wire _809;
    wire _810;
    wire [2:0] _853;
    wire [7:0] _805;
    reg [127:0] _8667;
    wire [127:0] _8663;
    reg [127:0] _786;
    wire [127:0] _604;
    wire [127:0] _787;
    wire _8659;
    wire [127:0] _8660;
    wire [127:0] _8661;
    wire _8657;
    wire [127:0] _8662;
    wire _8656;
    wire [127:0] _8664;
    wire [127:0] _605;
    reg [127:0] _3759;
    wire [127:0] _8668;
    wire [127:0] _606;
    wire [7:0] _804;
    wire _802;
    wire _779;
    wire _803;
    wire [7:0] _806;
    wire _807;
    wire [2:0] _854;
    wire _885;
    wire [2:0] _886;
    wire _949;
    wire [2:0] _950;
    wire _1077;
    wire [2:0] _1078;
    reg [2:0] _1314;
    wire [2:0] f_adjage0;
    reg [2:0] _8512;
    wire [2:0] _8514;
    wire [15:0] _8708;
    wire _8704;
    wire [15:0] _8705;
    wire [15:0] _8701;
    wire _8697;
    wire _8698;
    wire [8:0] _840;
    wire _841;
    wire [5:0] _838;
    wire [5:0] _837;
    wire _839;
    reg [8:0] _8678;
    wire [8:0] _8669;
    wire [8:0] _8670;
    wire [8:0] _8672;
    wire [8:0] _607;
    reg [8:0] _8675;
    wire [8:0] _8679;
    wire [8:0] _608;
    wire [2:0] _834;
    wire _836;
    reg f_tick;
    wire _8699;
    wire [15:0] _8702;
    reg [2:0] _8690;
    wire [2:0] _8681;
    wire [2:0] _8682;
    wire [2:0] _8684;
    wire [2:0] _609;
    reg [2:0] _8687;
    wire [2:0] _8691;
    wire [2:0] f_ent_rst;
    wire _8694;
    wire [1:0] _816;
    wire _818;
    wire _819;
    wire _814;
    wire _612;
    wire _812;
    wire _815;
    wire f_pre_fix;
    wire _8695;
    wire [15:0] _8706;
    wire _8692;
    wire _8693;
    wire [15:0] _8709;
    wire [15:0] _8711;
    wire [15:0] _613;
    reg [15:0] _8714;
    wire [15:0] _8718;
    wire [15:0] _614;
    wire [1:0] _1446;
    reg [15:0] _1447;
    wire _1449;
    wire _1566;
    wire [1:0] _755;
    wire [3:0] _756;
    wire [7:0] _757;
    reg [7:0] _8734;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8724;
    wire [7:0] _8725;
    wire [7:0] _8726;
    wire [7:0] f_watch;
    wire [7:0] _8721;
    wire [7:0] _8722;
    wire [7:0] _8727;
    wire _616;
    wire _8719;
    wire [7:0] _8728;
    reg [7:0] _8731;
    wire [7:0] _8735;
    wire [7:0] f_kept;
    wire [7:0] _758;
    reg [7:0] _751;
    reg [7:0] _696;
    wire [7:0] _752;
    wire [7:0] f_chg_now;
    reg [7:0] _8775;
    reg [5:0] _8757;
    wire [5:0] _619;
    wire [5:0] _621;
    wire [5:0] _8753;
    wire [5:0] _8750;
    reg [5:0] _8743;
    wire [5:0] _623;
    wire [5:0] _625;
    wire [5:0] _8736;
    wire [5:0] _8737;
    wire [5:0] _626;
    reg [5:0] _8740;
    wire [5:0] _8744;
    wire [5:0] _627;
    wire [1:0] f_policy;
    wire _8747;
    wire [5:0] _8748;
    wire [5:0] _8749;
    wire [5:0] _8751;
    wire _8745;
    wire [5:0] _8752;
    wire [5:0] _8754;
    wire [5:0] _628;
    reg [5:0] _3734;
    wire [5:0] _8758;
    wire [5:0] _629;
    wire [99:0] _1390;
    wire [5:0] _1391;
    wire [5:0] _2120;
    wire [99:0] _1378;
    wire [5:0] _1379;
    wire [5:0] _1850;
    wire [5:0] _1637;
    wire [5:0] _1424;
    reg [5:0] _6224;
    wire _6225;
    wire _6226;
    wire [7:0] _8764;
    wire [7:0] _8762;
    wire [7:0] _8765;
    wire _8760;
    wire [7:0] _8766;
    wire _8759;
    wire [7:0] _8767;
    wire [7:0] _8769;
    wire [7:0] _630;
    reg [7:0] _8772;
    wire [7:0] _8776;
    wire [7:0] f_changed;
    wire [7:0] _754;
    wire [7:0] f_changed_all;
    wire [7:0] _1440;
    wire _1442;
    wire _1443;
    wire [7:0] f_chgmask1;
    wire _1439;
    wire _1444;
    wire [7:0] _1433;
    wire [7:0] _1431;
    wire [7:0] _633;
    reg [7:0] _690;
    reg [7:0] f_pins_s;
    wire [7:0] _1432;
    wire [7:0] _1434;
    wire _1436;
    wire [99:0] _1369;
    wire [5:0] _1370;
    wire _1372;
    wire f_valid1;
    wire _1437;
    wire _1445;
    wire _1567;
    wire _1577;
    wire _1622;
    wire _1623;
    wire _1627;
    wire _1628;
    wire f_fire1;
    wire [1:0] _1861;
    wire [1:0] f_winner;
    reg [2:0] _8493;
    wire [2:0] f_a_rst;
    wire _8777;
    wire _3200;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _8778;
    wire [15:0] _8794;
    wire [15:0] _8796;
    wire [15:0] _634;
    reg [15:0] _8799;
    wire [15:0] _8803;
    wire [15:0] f_clk0;
    reg [15:0] _4396;
    wire [15:0] _4395;
    wire _4397;
    wire [1:0] _4390;
    wire _4392;
    wire _4393;
    wire _4388;
    wire _4386;
    wire _4387;
    wire _4389;
    wire _4394;
    wire _4398;
    wire _4400;
    wire _4410;
    wire f_viol_now;
    wire [2:0] _8812;
    wire [2:0] _8815;
    wire _8805;
    wire [2:0] _8816;
    wire _8804;
    wire [2:0] _8819;
    wire [2:0] _8821;
    wire [2:0] _636;
    reg [2:0] _8824;
    wire [2:0] _8828;
    wire [2:0] f_beat;
    wire _777;
    wire _774;
    wire _775;
    wire f_late;
    wire [127:0] _8834;
    wire _8830;
    wire [127:0] _8835;
    wire _8829;
    wire [127:0] _8837;
    wire [127:0] _638;
    reg [127:0] _3747;
    wire [127:0] _8841;
    wire [127:0] _639;
    wire [511:0] f_rec;
    wire [99:0] _734;
    wire [5:0] _735;
    wire _737;
    wire f_valid0;
    wire _745;
    wire _765;
    wire _1134;
    wire _1300;
    wire _1355;
    wire _1356;
    wire _1362;
    wire _1415;
    wire f_fire0;
    wire _1964;
    wire _1965;
    wire _2127;
    wire _8842;
    wire f_in_eval;
    wire _8843;
    wire _8844;
    wire _8851;
    wire _640;
    reg _3905;
    wire _3906;
    wire _5744;
    reg _3899;
    wire _3900;
    wire _642;
    wire _3901;
    wire f_stop_me;
    wire [1:0] _8876;
    wire [1:0] _8878;
    wire [1:0] _643;
    reg [1:0] _676;
    wire [1:0] _8882;
    wire [1:0] _644;
    wire _672;
    wire _680;
    wire _646;
    wire _6081;
    wire _6083;
    wire _8884;
    wire _8894;
    wire _647;
    reg f_sweeping;
    wire _8907;
    wire _648;
    reg f_image_valid;
    wire _650;
    wire _3775;
    wire _3802;
    wire _3805;
    wire _3810;
    wire vdd;
    wire _652;
    wire _654;
    wire _8908;
    wire _8909;
    wire _655;
    reg _1151;
    wire f_slot;
    wire _3771;
    wire _3811;
    wire f_start_ok;
    wire [7:0] _9062;
    wire [7:0] _656;
    reg [7:0] _9065;
    wire [7:0] _657;
    wire _659;
    wire [1:0] _4215;
    wire [3:0] _4216;
    wire [7:0] _4217;
    wire [7:0] _661;
    wire [7:0] _4218;
    wire [7:0] _4219;
    wire [7:0] f_pout;
    wire _4223;
    wire [23:0] _663;
    wire [2:0] _4214;
    reg _4230;
    wire [7:0] _665;
    wire _4213;
    wire _4240;
    wire [7:0] _4325;
    wire [7:0] _9067;
    assign _718 = 24'b000000000000000000000000;
    assign _721 = f_tr_first ? _718 : f_tr_gap;
    assign _722 = _716 ? _721 : _719;
    assign _1 = _722;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _719 <= _718;
        else
            _719 <= _1;
    end
    assign _2201 = { _719,
                     _696 };
    assign _2195 = _144[11:0];
    assign _2192 = _2185 < _2182;
    assign _2193 = f_s2_two & _2192;
    assign _2194 = _2193 ? _2182 : _2185;
    assign _2196 = _2194 < _2195;
    assign _2197 = _2196 ? _2195 : _2194;
    assign _2198 = _2178 ? _2194 : _2197;
    assign _2184 = 12'b000000000000;
    assign _1957 = 12'b111111111111;
    assign _1954 = _1952[11:0];
    assign _1951 = 13'b0000000000000;
    assign _1948 = 10'b0000000000;
    assign _1949 = { _1948,
                     _1945 };
    assign _1950 = _1941 - _1949;
    assign _1944 = 3'b000;
    assign _1919 = f_wt_d[2:0];
    assign _1920 = _730 ? _1919 : _1915;
    assign _2 = _1920;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1945 <= _1944;
        else
            _1945 <= _2;
    end
    assign _1946 = { _1948,
                     _1945 };
    assign _1929 = f_wt_d[16:4];
    assign _1927 = 13'b1111111111111;
    assign _1926 = _1924[12:0];
    assign _1921 = 16'b0001111111111111;
    assign _1925 = _1921 < _1924;
    assign _1928 = _1925 ? _1927 : _1926;
    assign _1930 = _730 ? _1929 : _1928;
    assign _3 = _1930;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1941 <= _1951;
        else
            _1941 <= _3;
    end
    assign _1947 = _1941 < _1946;
    assign _1952 = _1947 ? _1951 : _1950;
    assign _1938 = 13'b0111111111111;
    assign _1953 = _1938 < _1952;
    assign _1956 = _1953 ? _1957 : _1954;
    assign _1936 = 1'b0;
    assign _1933 = f_wt_d[3:3];
    assign _1931 = 16'b1111111111111111;
    assign _1932 = _1924 == _1931;
    assign _1934 = _730 ? _1933 : _1932;
    assign _4 = _1934;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1937 <= _1936;
        else
            _1937 <= _4;
    end
    assign _1958 = _1937 ? _1957 : _1956;
    assign _5 = _1958;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2185 <= _2184;
        else
            _2185 <= _5;
    end
    assign _1961 = _1924[11:0];
    assign _1959 = 16'b0000111111111111;
    assign _1960 = _1959 < _1924;
    assign _1963 = _1960 ? _1957 : _1961;
    assign _6 = _1963;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2182 <= _2184;
        else
            _2182 <= _6;
    end
    assign _2186 = _2182 < _2185;
    assign _2187 = f_s2_two & _2186;
    assign _2188 = _2187 ? _2182 : _2185;
    assign _2179 = _144[23:12];
    assign _2189 = _2179 < _2188;
    assign _2190 = _2189 ? _2179 : _2188;
    assign _2177 = 8'b00000000;
    assign _2178 = _2162 == _2177;
    assign _2191 = _2178 ? _2188 : _2190;
    assign _2175 = 8'b11111111;
    assign _2174 = _2172[7:0];
    assign _2169 = 2'b10;
    assign _2168 = 2'b01;
    assign _7 = _2155;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_s2_two <= _1936;
        else
            f_s2_two <= _7;
    end
    assign _2170 = f_s2_two ? _2169 : _2168;
    assign _2164 = 7'b0000000;
    assign _2171 = { _2164,
                     _2170 };
    assign _2162 = _144[31:24];
    assign _2163 = { gnd,
                     _2162 };
    assign _2172 = _2163 + _2171;
    assign _2173 = _2172[8:8];
    assign _2176 = _2173 ? _2175 : _2174;
    assign _2199 = { _2176,
                     _2191,
                     _2198 };
    assign _9 = host_cov_wdata;
    assign _2200 = f_s2_v ? _2199 : _9;
    assign _2202 = f_tw_v ? _2201 : _2200;
    assign _2217 = f_s2_v | f_host_cov_we;
    assign _2218 = _2217 | f_tw_v;
    assign _2222 = ~ f_tw_v;
    assign _2215 = ~ f_sweeping;
    assign _2210 = ~ f_tw_v;
    assign _2208 = ~ f_wt_v;
    assign _2206 = ~ f_s1_v;
    assign _2204 = ~ f_s2_v;
    assign _2203 = _95 & _680;
    assign _2205 = _2203 & _2204;
    assign _2207 = _2205 & _2206;
    assign _2209 = _2207 & _2208;
    assign _2211 = _2209 & _2210;
    assign f_host_cov_we = _2211 & _2215;
    assign _2220 = ~ f_host_cov_we;
    assign _2219 = ~ f_s2_v;
    assign _2221 = _2219 & _2220;
    assign _2223 = _2221 & _2222;
    assign _13 = _2226;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2234 <= _2177;
        else
            _2234 <= _13;
    end
    assign _14 = f_s1_addr;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_s2_addr <= _2177;
        else
            f_s2_addr <= _14;
    end
    assign _16 = host_cov_addr;
    assign _2227 = f_s1_v ? f_s1_addr : _16;
    assign _2231 = f_s2_v ? f_s2_addr : _2227;
    assign _2235 = f_tw_v ? _2234 : _2231;
    assign _2448 = _2440 & _2438;
    assign _2447 = _2440 & _2436;
    assign _2446 = _2440 & _2434;
    assign _2445 = _2440 & _2432;
    assign _2444 = _2440 & _2429;
    assign _2443 = _2440 & _2426;
    assign _2442 = _2440 & _2422;
    assign _2440 = ~ _2413;
    assign _2441 = _2440 & _2418;
    assign _2438 = _2431 & _2428;
    assign _2439 = _2413 & _2438;
    assign _2436 = _2431 & _2425;
    assign _2437 = _2413 & _2436;
    assign _2434 = _2431 & _2421;
    assign _2435 = _2413 & _2434;
    assign _2431 = ~ _2414;
    assign _2432 = _2431 & _2417;
    assign _2433 = _2413 & _2432;
    assign _2428 = _2424 & _2420;
    assign _2429 = _2414 & _2428;
    assign _2430 = _2413 & _2429;
    assign _2424 = ~ _2415;
    assign _2425 = _2424 & _2416;
    assign _2426 = _2414 & _2425;
    assign _2427 = _2413 & _2426;
    assign _2420 = ~ _2416;
    assign _2421 = _2415 & _2420;
    assign _2422 = _2414 & _2421;
    assign _2423 = _2413 & _2422;
    assign _2416 = _2412[0:0];
    assign _2415 = _2412[1:1];
    assign _2417 = _2415 & _2416;
    assign _2414 = _2412[2:2];
    assign _2418 = _2414 & _2417;
    assign _2411 = _33[3:0];
    assign _2410 = _2409[3:0];
    assign _2412 = f_store_we ? _2411 : _2410;
    assign _2413 = _2412[3:3];
    assign _2419 = _2413 & _2418;
    assign _2449 = { _2419,
                     _2423,
                     _2427,
                     _2430,
                     _2433,
                     _2435,
                     _2437,
                     _2439,
                     _2441,
                     _2442,
                     _2443,
                     _2444,
                     _2445,
                     _2446,
                     _2447,
                     _2448 };
    assign _20 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte;
    assign _2775 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2775;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_pkt_wd0 <= _2177;
        else
            f_pkt_wd0 <= _22;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _3095 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _3095;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_pkt_wd1 <= _2177;
        else
            f_pkt_wd1 <= _24;
    end
    assign _3136 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _25 = _3136;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tb_w <= _2177;
        else
            f_tb_w <= _25;
    end
    assign _27 = host_pkt_wdata;
    assign _3149 = _3145 ? _27 : _3148;
    assign _28 = _3149;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3148 <= _2177;
        else
            _3148 <= _28;
    end
    assign _3150 = f_tb_wv ? f_tb_w : _3148;
    assign _3151 = f_pkt_g1 ? f_pkt_wd1 : _3150;
    assign _3152 = f_pkt_g0 ? f_pkt_wd0 : _3151;
    assign _3153 = f_store_we ? _20 : _3152;
    assign _3154 = { _3153,
                     _3153 };
    assign _3155 = { _3154,
                     _3154 };
    assign _3156 = { _3155,
                     _3155 };
    assign _3157 = { _3156,
                     _3156 };
    assign _3175 = f_store_we | _3174;
    assign _3173 = f_pkt_gh & _3172;
    assign _3159 = f_pkt_g1 & _2349;
    assign _3158 = f_pkt_g0 & _2303;
    assign _3160 = _3158 | _3159;
    assign _3161 = _3160 | f_tb_wr;
    assign _3174 = _3161 | _3173;
    assign _3183 = ~ _3174;
    assign _3177 = f_pkt_g0 | f_pkt_g1;
    assign _3181 = _3177 | f_tb_rd;
    assign _3182 = _3181 | f_pkt_gh;
    assign _3184 = _3182 & _3183;
    assign _3176 = f_fetch_rd | f_sweeping;
    assign _3185 = _3176 | _3184;
    assign _3196 = f_beat[0:0];
    assign _3194 = f_beat[1:1];
    assign _3195 = _3194 ? _2147 : _2139;
    assign _3197 = { _3195,
                     _3196 };
    assign _3192 = f_sw_cnt[11:4];
    assign _33 = host_rec_waddr;
    assign _3187 = _33[11:4];
    assign _3186 = _2409[11:4];
    assign _3188 = f_store_we ? _3187 : _3186;
    assign _3193 = f_sweeping ? _3192 : _3188;
    assign _3198 = f_fetch_rd ? _3197 : _3193;
    assign _3687 = 4'b0000;
    assign _3717 = { f_slot,
                     _1944 };
    assign _3714 = 3'b001;
    assign _3715 = { f_slot,
                     _3714 };
    assign _3718 = _3433 ? _3717 : _3715;
    assign _3711 = 3'b010;
    assign _3712 = { f_slot,
                     _3711 };
    assign _3709 = 3'b011;
    assign _3710 = { f_slot,
                     _3709 };
    assign _3713 = _3489 ? _3712 : _3710;
    assign _3719 = _3467 ? _3718 : _3713;
    assign _3705 = 3'b100;
    assign _3706 = { f_slot,
                     _3705 };
    assign _3703 = 3'b101;
    assign _3704 = { f_slot,
                     _3703 };
    assign _3707 = _3565 ? _3706 : _3704;
    assign _3699 = _571[2:2];
    assign _3701 = { _3699,
                     _3714 };
    assign _3696 = _571[2:2];
    assign _3698 = { _3696,
                     _3711 };
    assign _3702 = _3614 ? _3701 : _3698;
    assign _3708 = _3585 ? _3707 : _3702;
    assign _3720 = _3536 ? _3719 : _3708;
    assign _3692 = _571[3:3];
    assign _3694 = { _3692,
                     _3714 };
    assign _3689 = _571[3:3];
    assign _3691 = { _3689,
                     _3711 };
    assign _3695 = _3662 ? _3694 : _3691;
    assign _3721 = _3633 ? _3720 : _3695;
    assign _3722 = _3685 ? _3721 : _3688;
    assign _3724 = _101 ? _3687 : _3722;
    assign _35 = _3724;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3688 <= _3687;
        else
            _3688 <= _35;
    end
    assign _3725 = 1'b1;
    assign _3684 = ~ _3683;
    assign _3672 = _571[3:3];
    assign _3671 = _571[0:0];
    assign _3673 = _3671 ^ _3672;
    assign _3674 = _659 & _3673;
    assign _3675 = ~ _3674;
    assign _3667 = _571[3:3];
    assign _3666 = _571[1:1];
    assign _3668 = _3666 ^ _3667;
    assign _3669 = _659 & _3668;
    assign _3670 = ~ _3669;
    assign _3676 = _574 ? _3675 : _3670;
    assign _3677 = ~ _3676;
    assign _3663 = _454 & _475;
    assign _3664 = ~ _3663;
    assign _3665 = _3084 & _3664;
    assign _3678 = _3665 & _3677;
    assign _3657 = _571[3:3];
    assign _3656 = _571[0:0];
    assign _3658 = _3656 ^ _3657;
    assign _3659 = _659 & _3658;
    assign _3660 = ~ _3659;
    assign _3661 = ~ _3660;
    assign _3652 = ~ _475;
    assign _3653 = _454 & _3652;
    assign _3654 = ~ _3653;
    assign _3655 = _3651 & _3654;
    assign _3662 = _3655 & _3661;
    assign _3679 = _3662 | _3678;
    assign _3624 = _571[2:2];
    assign _3623 = _571[0:0];
    assign _3625 = _3623 ^ _3624;
    assign _3626 = _659 & _3625;
    assign _3627 = ~ _3626;
    assign _3619 = _571[2:2];
    assign _3618 = _571[1:1];
    assign _3620 = _3618 ^ _3619;
    assign _3621 = _659 & _3620;
    assign _3622 = ~ _3621;
    assign _3628 = _574 ? _3627 : _3622;
    assign _3629 = ~ _3628;
    assign _3615 = _550 & _566;
    assign _3616 = ~ _3615;
    assign _3617 = _2764 & _3616;
    assign _3630 = _3617 & _3629;
    assign _3609 = _571[2:2];
    assign _3608 = _571[0:0];
    assign _3610 = _3608 ^ _3609;
    assign _3611 = _659 & _3610;
    assign _3612 = ~ _3611;
    assign _3613 = ~ _3612;
    assign _3604 = ~ _566;
    assign _3605 = _550 & _3604;
    assign _3606 = ~ _3605;
    assign _3607 = _3603 & _3606;
    assign _3614 = _3607 & _3613;
    assign _3631 = _3614 | _3630;
    assign _3580 = 2'b11;
    assign _3581 = _3438 == _3580;
    assign _3579 = f_tb_home | f_tb_addr;
    assign _3582 = _3579 & _3581;
    assign _3583 = ~ _3582;
    assign _3577 = ~ _3115;
    assign _3578 = _3576 & _3577;
    assign _3584 = _3578 & _3583;
    assign _3559 = _571[3:3];
    assign _3560 = _3559 ^ f_slot;
    assign _3561 = _659 & _3560;
    assign _3562 = ~ _3561;
    assign _3563 = ~ _3562;
    assign _3556 = 3'b111;
    assign _3557 = f_lane_cmd == _3556;
    assign _3558 = _2127 & _3557;
    assign _3564 = _3558 & _3563;
    assign _3549 = _571[3:3];
    assign _3550 = _3549 ^ f_slot;
    assign _3551 = _659 & _3550;
    assign _3552 = ~ _3551;
    assign _3553 = ~ _3552;
    assign _3546 = 3'b110;
    assign _3547 = f_lane_cmd == _3546;
    assign _3548 = _2127 & _3547;
    assign _3554 = _3548 & _3553;
    assign _3540 = _571[3:3];
    assign _3541 = _3540 ^ f_slot;
    assign _3542 = _659 & _3541;
    assign _3543 = ~ _3542;
    assign _3544 = ~ _3543;
    assign _3538 = f_lane_cmd == _3703;
    assign _3539 = _2127 & _3538;
    assign _3545 = _3539 & _3544;
    assign _3555 = _3545 | _3554;
    assign _3565 = _3555 | _3564;
    assign _3585 = _3565 | _3584;
    assign _3632 = _3585 | _3631;
    assign _3527 = _571[2:2];
    assign _3528 = _3527 ^ f_slot;
    assign _3529 = _659 & _3528;
    assign _3530 = ~ _3529;
    assign _3531 = ~ _3530;
    assign _3525 = f_lane_cmd == _3709;
    assign _3526 = _2127 & _3525;
    assign _3532 = _3526 & _3531;
    assign _3517 = _571[2:2];
    assign _3518 = _3517 ^ f_slot;
    assign _3519 = _659 & _3518;
    assign _3520 = ~ _3519;
    assign _3521 = ~ _3520;
    assign _3515 = f_lane_cmd == _3711;
    assign _3516 = _2127 & _3515;
    assign _3522 = _3516 & _3521;
    assign _3508 = _571[2:2];
    assign _3509 = _3508 ^ f_slot;
    assign _3510 = _659 & _3509;
    assign _3511 = ~ _3510;
    assign _3512 = ~ _3511;
    assign _3506 = f_lane_cmd == _3714;
    assign _3507 = _2127 & _3506;
    assign _3513 = _3507 & _3512;
    assign _3523 = _3513 | _3522;
    assign _3533 = _3523 | _3532;
    assign _3499 = _571[2:2];
    assign _3500 = _3499 ^ f_slot;
    assign _3501 = _659 & _3500;
    assign _3502 = ~ _3501;
    assign _3503 = ~ _3502;
    assign _3493 = _571[3:3];
    assign _3494 = _3493 ^ f_slot;
    assign _3495 = _659 & _3494;
    assign _3496 = ~ _3495;
    assign _3497 = ~ _3496;
    assign _3491 = f_lane_cmd == _3705;
    assign _3492 = _2127 & _3491;
    assign _3498 = _3492 & _3497;
    assign _3504 = _3498 & _3503;
    assign _3534 = _3504 | _3533;
    assign _3487 = _253 == _2168;
    assign _3488 = ~ _3487;
    assign _3484 = ~ _1163;
    assign _3485 = _3483 & _3484;
    assign _3489 = _3485 & _3488;
    assign _3535 = _3489 | _3534;
    assign _3465 = ~ _1155;
    assign _3463 = ~ f_tb_load;
    assign _3446 = f_act_en & _3445;
    assign _3464 = _3446 & _3463;
    assign _3466 = _3464 & _3465;
    assign _3428 = ~ _3427;
    assign _3418 = _3378 | _3417;
    assign _3429 = _3418 & _3428;
    assign _3431 = _3429 == _2177;
    assign _3432 = ~ _3431;
    assign _3206 = f_act_en & f_drive;
    assign _3433 = _3206 & _3432;
    assign _3467 = _3433 | _3466;
    assign _3536 = _3467 | _3535;
    assign _3633 = _3536 | _3632;
    assign _3680 = _3633 | _3679;
    assign _3685 = _3680 & _3684;
    assign _3726 = _3685 ? _3725 : _3683;
    assign _3728 = _101 ? _1936 : _3726;
    assign _37 = _3728;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3683 <= _1936;
        else
            _3683 <= _37;
    end
    assign _3735 = f_slot ? _629 : _3734;
    assign _3729 = { _659,
                     _659 };
    assign _3730 = { _3729,
                     _3729 };
    assign _3731 = { _3730,
                     _3729 };
    assign _3736 = _3731 & _3735;
    assign _3737 = f_slot ? _644 : _676;
    assign _3739 = _3737 == _2168;
    assign _3740 = _659 & _3739;
    assign _3760 = f_slot ? _606 : _3759;
    assign _3756 = f_slot ? _586 : _3755;
    assign _3752 = f_slot ? _584 : _3751;
    assign _3748 = f_slot ? _639 : _3747;
    assign _3761 = { _3748,
                     _3752,
                     _3756,
                     _3760 };
    assign _3762 = _3761[51:51];
    assign _3741 = f_slot ? _644 : _676;
    assign _3743 = _3741 == _2169;
    assign _3744 = _659 & _3743;
    assign _3763 = _3744 & _3762;
    assign _3764 = _659 & _132;
    assign _3766 = 2'b00;
    assign _3765 = f_slot ? _644 : _676;
    assign _3767 = _3765 == _3766;
    assign _3768 = ~ _3767;
    assign _3769 = _659 & _3768;
    assign _3770 = ~ _680;
    assign _3828 = 4'b0001;
    assign _3829 = _3823 + _3828;
    assign _3824 = 4'b1111;
    assign _3825 = _3823 == _3824;
    assign _3826 = ~ _3825;
    assign _3827 = f_tb_lost & _3826;
    assign _3830 = _3827 ? _3829 : _3823;
    assign _3832 = _3818 ? _3687 : _3830;
    assign _45 = _3832;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3823 <= _3687;
        else
            _3823 <= _45;
    end
    assign _3819 = ~ f_tb_acc;
    assign f_tb_lost = _3118 & _3819;
    assign _3837 = ~ f_tb_ok;
    assign _3833 = f_tb_load & _3115;
    assign _3838 = _3833 & _3837;
    assign _3839 = _3838 | f_tb_lost;
    assign _3844 = _3839 ? _3725 : _3842;
    assign _3846 = _3818 ? _1936 : _3844;
    assign _47 = _3846;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3842 <= _1936;
        else
            _3842 <= _47;
    end
    assign _3851 = tr_full ? _3725 : _3849;
    assign _3852 = _716 ? _3851 : _3849;
    assign _3854 = _3811 ? _1936 : _3852;
    assign _49 = _3854;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3849 <= _1936;
        else
            _3849 <= _49;
    end
    assign _3861 = f_slot ? _3860 : _304;
    assign _3862 = { _2333,
                     _2282 };
    assign _3889 = _3865 ? _3888 : _3868;
    assign _60 = _3889;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3868 <= _2177;
        else
            _3868 <= _60;
    end
    assign _3965 = _3963 ? _3714 : _3936;
    assign _3935 = f_lane0_out ? _3705 : _3711;
    assign _3936 = _3929 ? _3935 : _3932;
    assign _3966 = _2653 ? _3965 : _3936;
    assign _3968 = _2704 ? _1944 : _3966;
    assign _3970 = _3914 ? _1944 : _3968;
    assign _63 = _3970;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3932 <= _1944;
        else
            _3932 <= _63;
    end
    assign _4044 = { _1210,
                     _1218,
                     _1226,
                     _1234,
                     gnd,
                     _3932 };
    assign _4037 = _4035 ? _3714 : _4008;
    assign _4007 = f_lane1_out ? _3705 : _3711;
    assign _4008 = _4001 ? _4007 : _4004;
    assign _4038 = _2973 ? _4037 : _4008;
    assign _4040 = _3024 ? _1944 : _4038;
    assign _4042 = _3986 ? _1944 : _4040;
    assign _64 = _4042;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4004 <= _1944;
        else
            _4004 <= _64;
    end
    assign _4043 = { _1244,
                     _1252,
                     _1270,
                     _1287,
                     gnd,
                     _4004 };
    assign _4045 = { _4043,
                     _4044 };
    assign _4085 = 8'b00000001;
    assign _4086 = _4080 + _4085;
    assign _4082 = _4080 == _2175;
    assign _4083 = ~ _4082;
    assign _4074 = ~ g_rx_push_0;
    assign _4071 = _2754 == _1944;
    assign _4072 = ~ _4071;
    assign _4068 = _2267 | _1210;
    assign _4065 = ~ _2717;
    assign _4066 = _3914 & _4065;
    assign _4067 = _4066 & _566;
    assign _4069 = _4067 & _4068;
    assign _4073 = _4069 & _4072;
    assign _4075 = _4073 & _4074;
    assign _4064 = _4060 & _4063;
    assign _4076 = _4064 | _4075;
    assign _4077 = _4076 | _124;
    assign _4084 = _4077 & _4083;
    assign _4087 = _4084 ? _4086 : _4080;
    assign _4089 = _71 ? _2177 : _4087;
    assign _66 = _4089;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4080 <= _2177;
        else
            _4080 <= _66;
    end
    assign _4137 = _4131 + _4085;
    assign _4133 = _4131 == _2175;
    assign _4134 = ~ _4133;
    assign _4125 = ~ g_rx_push;
    assign _4122 = _3074 == _1944;
    assign _4123 = ~ _4122;
    assign _4119 = _2318 | _1244;
    assign _4116 = ~ _3037;
    assign _4117 = _3986 & _4116;
    assign _4118 = _4117 & _475;
    assign _4120 = _4118 & _4119;
    assign _4124 = _4120 & _4123;
    assign _4126 = _4124 & _4125;
    assign _4063 = _574 ? _4062 : _1159;
    assign _4114 = _4111 & _4063;
    assign _4115 = _4113 | _4114;
    assign _4127 = _4115 | _4126;
    assign _4128 = _4127 | _123;
    assign _4135 = _4128 & _4134;
    assign _4138 = _4135 ? _4137 : _4131;
    assign _4140 = _71 ? _2177 : _4138;
    assign _67 = _4140;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4131 <= _2177;
        else
            _4131 <= _67;
    end
    assign _4167 = _4161 + _4085;
    assign _4163 = _4161 == _2175;
    assign _4164 = ~ _4163;
    assign _4157 = _4154 & _1159;
    assign _4158 = _4156 | _4157;
    assign _4165 = _4158 & _4164;
    assign _4168 = _4165 ? _4167 : _4161;
    assign _4170 = _71 ? _2177 : _4168;
    assign _68 = _4170;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4161 <= _2177;
        else
            _4161 <= _68;
    end
    assign _4182 = _4176 + _4085;
    assign _4178 = _4176 == _2175;
    assign _4179 = ~ _4178;
    assign _4180 = _4173 & _4179;
    assign _4183 = _4180 ? _4182 : _4176;
    assign _4185 = _71 ? _2177 : _4183;
    assign _69 = _4185;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4176 <= _2177;
        else
            _4176 <= _69;
    end
    assign _4208 = _4202 + _4085;
    assign _4204 = _4202 == _2175;
    assign _4205 = ~ _4204;
    assign _4199 = f_cov_drop | _4198;
    assign _4206 = _4199 & _4205;
    assign _4209 = _4206 ? _4208 : _4202;
    assign _71 = host_drop_clear;
    assign _4211 = _71 ? _2177 : _4209;
    assign _72 = _4211;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4202 <= _2177;
        else
            _4202 <= _72;
    end
    assign _4212 = { _4202,
                     _4176,
                     _4161,
                     _4131,
                     _4080 };
    assign _4372 = _204 == _2177;
    assign _4373 = ~ _4372;
    assign _4370 = _253 == _2168;
    assign _4374 = _4370 & _4373;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4364 <= _2177;
        else
            _4364 <= _209;
    end
    assign _4355 = _209 & _74;
    assign _4356 = ~ _4355;
    assign _4357 = f_poe & _4356;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4360 <= _2177;
        else
            _4360 <= _4357;
    end
    assign _4342 = ~ _209;
    assign _74 = _4325;
    assign _4343 = _74 & _4342;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4346 <= _2177;
        else
            _4346 <= _4343;
    end
    assign _4361 = _4346 & _4360;
    assign _4365 = _4361 & _4364;
    assign _4367 = _4365 == _2177;
    assign _4368 = ~ _4367;
    assign _4339 = _3705 < f_beat;
    assign _4340 = f_in_fetch & _4339;
    assign _4337 = _644 == _3580;
    assign _4341 = _4337 | _4340;
    assign _4333 = f_rx_used < f_rx_rc;
    assign _4331 = 6'b100000;
    assign _4332 = _4331 < f_rx_used;
    assign _4334 = _4332 | _4333;
    assign _4330 = _4331 < _576;
    assign _4335 = _4330 | _4334;
    assign f_trip_now = { _4335,
                          _4341,
                          _4368,
                          _4374 };
    assign _4376 = trip_r | f_trip_now;
    assign _4378 = _101 ? _3687 : _4376;
    assign _75 = _4378;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            trip_r <= _3687;
        else
            trip_r <= _75;
    end
    assign _4417 = 32'b00000000000000000000000000000000;
    assign _4593 = 32'b00000000010000000000000000000111;
    assign _4591 = _4587[31:31];
    assign _4594 = _4591 ? _4593 : _4417;
    assign _4583 = _4579[31:31];
    assign _4586 = _4583 ? _4593 : _4417;
    assign _4575 = _4571[31:31];
    assign _4578 = _4575 ? _4593 : _4417;
    assign _4567 = _4563[31:31];
    assign _4570 = _4567 ? _4593 : _4417;
    assign _4559 = _4555[31:31];
    assign _4562 = _4559 ? _4593 : _4417;
    assign _4551 = _4547[31:31];
    assign _4554 = _4551 ? _4593 : _4417;
    assign _4543 = _4539[31:31];
    assign _4546 = _4543 ? _4593 : _4417;
    assign _4535 = _4531[31:31];
    assign _4538 = _4535 ? _4593 : _4417;
    assign _4527 = _4523[31:31];
    assign _4530 = _4527 ? _4593 : _4417;
    assign _4519 = _4515[31:31];
    assign _4522 = _4519 ? _4593 : _4417;
    assign _4511 = _4507[31:31];
    assign _4514 = _4511 ? _4593 : _4417;
    assign _4503 = _4499[31:31];
    assign _4506 = _4503 ? _4593 : _4417;
    assign _4495 = _4491[31:31];
    assign _4498 = _4495 ? _4593 : _4417;
    assign _4487 = _4483[31:31];
    assign _4490 = _4487 ? _4593 : _4417;
    assign _4479 = _4475[31:31];
    assign _4482 = _4479 ? _4593 : _4417;
    assign _4471 = _4467[31:31];
    assign _4474 = _4471 ? _4593 : _4417;
    assign _4463 = _4459[31:31];
    assign _4466 = _4463 ? _4593 : _4417;
    assign _4455 = _4451[31:31];
    assign _4458 = _4455 ? _4593 : _4417;
    assign _4447 = _4443[31:31];
    assign _4450 = _4447 ? _4593 : _4417;
    assign _4439 = _4435[31:31];
    assign _4442 = _4439 ? _4593 : _4417;
    assign _4431 = _181[7:0];
    assign _4430 = _181[15:10];
    assign _4428 = { _4385,
                     _4385 };
    assign _4429 = _4427 & _4428;
    assign _4432 = { _4385,
                     _4414,
                     _4424,
                     _4429,
                     _4430,
                     _4431 };
    assign _4434 = { _4432,
                     _2184 };
    assign _4435 = _4418 ^ _4434;
    assign _4436 = _4435[30:0];
    assign _4438 = { _4436,
                     _1936 };
    assign _4443 = _4438 ^ _4442;
    assign _4444 = _4443[30:0];
    assign _4446 = { _4444,
                     _1936 };
    assign _4451 = _4446 ^ _4450;
    assign _4452 = _4451[30:0];
    assign _4454 = { _4452,
                     _1936 };
    assign _4459 = _4454 ^ _4458;
    assign _4460 = _4459[30:0];
    assign _4462 = { _4460,
                     _1936 };
    assign _4467 = _4462 ^ _4466;
    assign _4468 = _4467[30:0];
    assign _4470 = { _4468,
                     _1936 };
    assign _4475 = _4470 ^ _4474;
    assign _4476 = _4475[30:0];
    assign _4478 = { _4476,
                     _1936 };
    assign _4483 = _4478 ^ _4482;
    assign _4484 = _4483[30:0];
    assign _4486 = { _4484,
                     _1936 };
    assign _4491 = _4486 ^ _4490;
    assign _4492 = _4491[30:0];
    assign _4494 = { _4492,
                     _1936 };
    assign _4499 = _4494 ^ _4498;
    assign _4500 = _4499[30:0];
    assign _4502 = { _4500,
                     _1936 };
    assign _4507 = _4502 ^ _4506;
    assign _4508 = _4507[30:0];
    assign _4510 = { _4508,
                     _1936 };
    assign _4515 = _4510 ^ _4514;
    assign _4516 = _4515[30:0];
    assign _4518 = { _4516,
                     _1936 };
    assign _4523 = _4518 ^ _4522;
    assign _4524 = _4523[30:0];
    assign _4526 = { _4524,
                     _1936 };
    assign _4531 = _4526 ^ _4530;
    assign _4532 = _4531[30:0];
    assign _4534 = { _4532,
                     _1936 };
    assign _4539 = _4534 ^ _4538;
    assign _4540 = _4539[30:0];
    assign _4542 = { _4540,
                     _1936 };
    assign _4547 = _4542 ^ _4546;
    assign _4548 = _4547[30:0];
    assign _4550 = { _4548,
                     _1936 };
    assign _4555 = _4550 ^ _4554;
    assign _4556 = _4555[30:0];
    assign _4558 = { _4556,
                     _1936 };
    assign _4563 = _4558 ^ _4562;
    assign _4564 = _4563[30:0];
    assign _4566 = { _4564,
                     _1936 };
    assign _4571 = _4566 ^ _4570;
    assign _4572 = _4571[30:0];
    assign _4574 = { _4572,
                     _1936 };
    assign _4579 = _4574 ^ _4578;
    assign _4580 = _4579[30:0];
    assign _4582 = { _4580,
                     _1936 };
    assign _4587 = _4582 ^ _4586;
    assign _4588 = _4587[30:0];
    assign _4590 = { _4588,
                     _1936 };
    assign _4595 = _4590 ^ _4594;
    assign _4415 = _4385 | _4414;
    assign _4596 = _4415 ? _4595 : _4418;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4381 <= _1936;
        else
            _4381 <= f_start_ok;
    end
    assign _4382 = f_start_ok | _4381;
    assign _4598 = _4382 ? _4417 : _4596;
    assign _77 = _4598;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4418 <= _4417;
        else
            _4418 <= _77;
    end
    assign _3639 = _3058 & _3638;
    assign _3651 = _3639 & _3650;
    assign _3591 = _2738 & _3590;
    assign _3603 = _3591 & _3602;
    assign _4604 = _3603 | _3651;
    assign _4603 = _4602 & f_tx_empty;
    assign _4605 = _4603 | _4604;
    assign _4610 = _4605 ? _3725 : _4608;
    assign _4612 = _101 ? _1936 : _4610;
    assign _79 = _4612;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4608 <= _1936;
        else
            _4608 <= _79;
    end
    assign _4628 = _4602 & _4627;
    assign _4633 = _4628 ? _3725 : _4631;
    assign _4635 = _101 ? _1936 : _4633;
    assign _81 = _4635;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4631 <= _1936;
        else
            _4631 <= _81;
    end
    assign _4636 = { _2319,
                     _2268 };
    assign _4704 = _4700 ? _4692 : _4703;
    assign _4706 = _101 ? _1944 : _4704;
    assign _86 = _4706;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4703 <= _1944;
        else
            _4703 <= _86;
    end
    assign _4699 = ~ _4698;
    assign _4689 = _4644 ? _3714 : _3711;
    assign _4686 = _4661 ? _3709 : _3705;
    assign _4690 = _4656 ? _4689 : _4686;
    assign _4682 = _4673 ? _3703 : _3546;
    assign _4683 = _4675 ? _4682 : _3556;
    assign _4691 = _4669 ? _4690 : _4683;
    assign _4674 = _306 & _574;
    assign _4670 = _503 | _95;
    assign _4671 = _4670 | _93;
    assign _4672 = _4671 | _344;
    assign _4673 = f_sweeping & _4672;
    assign _4675 = _4673 | _4674;
    assign _4676 = _4675 | _3141;
    assign _4663 = _225 & _223;
    assign _4664 = ~ _4663;
    assign _4662 = f_image_valid & _3801;
    assign _4665 = _4662 & _4664;
    assign _4666 = ~ _4665;
    assign _4667 = _650 & _4666;
    assign _4659 = _89[1:1];
    assign _4660 = _4659 & _2319;
    assign _89 = host_lane_we;
    assign _4657 = _89[0:0];
    assign _4658 = _4657 & _2268;
    assign _4661 = _4658 | _4660;
    assign _4668 = _4661 | _4667;
    assign _90 = _716;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tw_v <= _1936;
        else
            f_tw_v <= _90;
    end
    assign _4653 = _95 | _93;
    assign _4654 = _4653 & f_tw_v;
    assign _91 = f_s1_v;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_s2_v <= _1936;
        else
            f_s2_v <= _91;
    end
    assign _4649 = f_s1_v | f_s2_v;
    assign _4650 = _4649 | f_wt_v;
    assign _4648 = _95 & _680;
    assign _4651 = _4648 & _4650;
    assign _4646 = ~ _680;
    assign _93 = host_cov_re;
    assign _95 = host_cov_we;
    assign _4645 = _95 | _93;
    assign _4647 = _4645 & _4646;
    assign _4652 = _4647 | _4651;
    assign _4655 = _4652 | _4654;
    assign _4643 = ~ _680;
    assign _97 = host_two_we;
    assign _99 = host_tbl_we;
    assign _4637 = _503 | _498;
    assign _4638 = _4637 | _496;
    assign _4639 = _4638 | _494;
    assign _4640 = _4639 | _492;
    assign _4641 = _4640 | _99;
    assign _4642 = _4641 | _97;
    assign _4644 = _4642 & _4643;
    assign _4656 = _4644 | _4655;
    assign _4669 = _4656 | _4668;
    assign _4677 = _4669 | _4676;
    assign _4692 = _4677 ? _4691 : _1944;
    assign _4694 = _4692 == _1944;
    assign _4695 = ~ _4694;
    assign _4700 = _4695 & _4699;
    assign _4708 = _4700 ? _3725 : _4698;
    assign _101 = host_err_clear;
    assign _4710 = _101 ? _1936 : _4708;
    assign _102 = _4710;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4698 <= _1936;
        else
            _4698 <= _102;
    end
    assign _4757 = _3811 ? _1936 : _4755;
    assign _4197 = ~ _106;
    assign _4712 = _2226 + _4085;
    assign _4713 = _716 ? _4712 : _2226;
    assign _4715 = _3811 ? _2177 : _4713;
    assign _104 = _4715;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2226 <= _2177;
        else
            _2226 <= _104;
    end
    assign _4722 = _2226 == _2175;
    assign _4724 = _4722 ? _3725 : tr_full;
    assign _106 = host_trace_wrap;
    assign _714 = ~ tr_full;
    assign _715 = _714 | _106;
    assign _707 = 24'b111111111111111111111111;
    assign _4718 = 24'b000000000000000000000001;
    assign _4717 = f_tr_gap + _4718;
    assign _4719 = _710 ? _4718 : _4717;
    assign _4720 = _682 ? _4719 : f_tr_gap;
    assign _107 = _4720;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tr_gap <= _718;
        else
            f_tr_gap <= _107;
    end
    assign _708 = f_tr_gap == _707;
    assign _703 = f_tr_first | _702;
    assign _709 = _703 | _708;
    assign _710 = _682 & _709;
    assign _716 = _710 & _715;
    assign _4725 = _716 ? _4724 : tr_full;
    assign _4727 = _3811 ? _1936 : _4725;
    assign _108 = _4727;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            tr_full <= _1936;
        else
            tr_full <= _108;
    end
    assign _110 = host_trace_mask;
    assign _697 = f_pins_s ^ _696;
    assign _698 = _697 & _110;
    assign _700 = _698 == _2177;
    assign _701 = ~ _700;
    assign _4729 = _682 ? _1936 : f_tr_first;
    assign _4731 = _3811 ? _3725 : _4729;
    assign _111 = _4731;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tr_first <= _1936;
        else
            f_tr_first <= _111;
    end
    assign _686 = ~ f_tr_first;
    assign _681 = ~ _680;
    assign _682 = f_tr_on & _681;
    assign _687 = _682 & _686;
    assign _702 = _687 & _701;
    assign _4196 = _702 & tr_full;
    assign _4198 = _4196 & _4197;
    assign _4194 = ~ _4193;
    assign _4188 = f_s1_v | f_wt_v;
    assign _1917 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _1915 = f_adjage0;
        1:
            _1915 = f_adjage1;
        2:
            _1915 = f_adjage2;
        default:
            _1915 = f_adjage3;
        endcase
    end
    assign _4738 = _1924 == _1931;
    assign _4734 = _1924[12:0];
    always @* begin
        case (f_winner)
        0:
            _1923 = _766;
        1:
            _1923 = _1446;
        2:
            _1923 = _1659;
        default:
            _1923 = _1922;
        endcase
    end
    always @* begin
        case (_1923)
        0:
            _1924 = f_clk0;
        1:
            _1924 = _614;
        2:
            _1924 = _582;
        default:
            _1924 = _582;
        endcase
    end
    assign _4733 = _1921 < _1924;
    assign _4736 = _4733 ? _1927 : _4734;
    assign _4739 = { f_cov_addr,
                     _4736,
                     _4738,
                     _1915 };
    assign _4740 = _4193 ? _4739 : f_wt_d;
    assign _112 = _4740;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_wt_d <= _1917;
        else
            f_wt_d <= _112;
    end
    assign _4741 = f_wt_d[24:17];
    assign _4742 = _730 ? _4741 : f_cov_addr;
    assign _113 = _4742;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_s1_addr <= _2177;
        else
            f_s1_addr <= _113;
    end
    assign _2149 = f_winner[0:0];
    assign _2146 = f_slot ? _2145 : _2142;
    assign _2147 = _2139 + _2146;
    assign _2138 = f_slot ? _2137 : _2164;
    assign _2133 = { gnd,
                     _629 };
    assign _2139 = _2133 + _2138;
    assign _2132 = f_winner[1:1];
    assign _2148 = _2132 ? _2147 : _2139;
    assign f_cov_addr = { _2148,
                          _2149 };
    assign _2154 = f_cov_addr == f_s1_addr;
    assign _4747 = ~ f_s1_v;
    assign _4743 = ~ _730;
    assign _4744 = f_wt_v & _4743;
    assign _729 = ~ f_s1_v;
    assign _730 = f_wt_v & _729;
    assign _4191 = ~ f_wt_v;
    assign _4192 = _4191 | _730;
    assign _115 = host_cov_wait;
    assign _4190 = _4189 & _115;
    assign _4193 = _4190 & _4192;
    assign _4745 = _4193 | _4744;
    assign _116 = _4745;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_wt_v <= _1936;
        else
            f_wt_v <= _116;
    end
    assign _4746 = f_cov_fire | f_wt_v;
    assign _4748 = _4746 & _4747;
    assign _117 = _4748;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_s1_v <= _1936;
        else
            f_s1_v <= _117;
    end
    assign _2131 = f_cov_fire & f_s1_v;
    assign _2155 = _2131 & _2154;
    assign _4186 = ~ _2155;
    assign _4749 = _3811 ? _225 : f_tr_on;
    assign _118 = _4749;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tr_on <= _1936;
        else
            f_tr_on <= _118;
    end
    assign _2129 = ~ f_tr_on;
    assign _2128 = _2127 & _223;
    assign f_cov_fire = _2128 & _2129;
    assign _4187 = f_cov_fire & _4186;
    assign _4189 = _4187 & _4188;
    assign f_cov_drop = _4189 & _4194;
    assign _4750 = f_cov_drop | _4198;
    assign _4755 = _4750 ? _3725 : _4753;
    assign _4758 = f_start_ok ? _4757 : _4755;
    assign _119 = _4758;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4753 <= _1936;
        else
            _4753 <= _119;
    end
    assign _4765 = _3811 ? _1936 : _4763;
    assign _4173 = _375 & _4172;
    assign _4763 = _4173 ? _3725 : _4761;
    assign _4766 = f_start_ok ? _4765 : _4763;
    assign _121 = _4766;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4761 <= _1936;
        else
            _4761 <= _121;
    end
    assign _4784 = _3811 ? _1936 : _4782;
    assign _4767 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4767;
    assign _123 = f_pkt_drop1;
    assign _4769 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4769;
    assign _124 = f_pkt_drop0;
    assign _4776 = _124 | _123;
    assign _4774 = _575 & _4062;
    assign _4155 = ~ _4154;
    assign _4148 = f_eng_wait & f_eng_push;
    assign _4156 = _4148 & _4155;
    assign _4112 = ~ _4111;
    assign _4108 = _4092 & _4107;
    assign _4113 = _4108 & _4112;
    assign _4771 = _4113 | _4156;
    assign _125 = _4771;
    assign _4772 = f_rx_push & _1159;
    assign _4773 = _4772 | _125;
    assign _4775 = _4773 | _4774;
    assign _4777 = _4775 | _4776;
    assign _4782 = _4777 ? _3725 : _4780;
    assign _4785 = f_start_ok ? _4784 : _4782;
    assign _126 = _4785;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4780 <= _1936;
        else
            _4780 <= _126;
    end
    assign _4796 = _3811 ? _1936 : _4794;
    assign _4786 = f_rec[52:52];
    assign _4787 = f_entry_now & _4786;
    assign _4792 = _4787 ? _3725 : _4790;
    assign _130 = host_irq_ack;
    assign _4794 = _130 ? _1936 : _4792;
    assign _4797 = f_start_ok ? _4796 : _4794;
    assign _131 = _4797;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4790 <= _1936;
        else
            _4790 <= _131;
    end
    assign _4838 = _659 & _132;
    assign _4819 = ~ f_slot;
    assign _4807 = f_policy == _3580;
    assign _4809 = _4807 ? _3725 : _133;
    assign _4805 = f_policy == _3766;
    assign _4811 = _4805 ? _3725 : _4809;
    assign _4812 = f_viol_now ? _4811 : _133;
    assign _4813 = _2127 ? _133 : _4812;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4800 <= _1936;
        else
            if (f_slot)
                _4800 <= _134;
    end
    assign _132 = _4800;
    assign _4801 = f_slot ? _132 : _135;
    assign _133 = _4801;
    assign _4803 = _644 == _2169;
    assign _4814 = _4803 ? _4813 : _133;
    assign _4816 = f_start_ok ? _1936 : _4814;
    assign _134 = _4816;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4820 <= _1936;
        else
            if (_4819)
                _4820 <= _134;
    end
    assign _135 = _4820;
    assign _4835 = ~ _4834;
    assign _137 = host_tx_wm;
    assign _4828 = { gnd,
                     _137 };
    assign _4829 = _4828 < _576;
    assign _4830 = ~ _4829;
    assign _139 = host_tx_wm_en;
    assign _4831 = _139 & _4830;
    assign _4823 = 5'b00001;
    assign _4821 = 5'b00000;
    assign _141 = host_rx_wm;
    assign _4822 = _141 == _4821;
    assign _4824 = _4822 ? _4823 : _141;
    assign _4825 = { gnd,
                     _4824 };
    assign _4826 = f_rx_rc < _4825;
    assign _4827 = ~ _4826;
    assign _4832 = _4827 | _4831;
    assign _4836 = _4832 | _4835;
    assign _4837 = _4836 | _135;
    assign _4839 = _4837 | _4838;
    assign _4840 = _4839 | _4790;
    assign _144 = ram_cov_rdata;
    assign _4841 = ~ f_sweeping;
    assign _4842 = _680 & _4841;
    assign _4844 = _4842 ? _144 : _4417;
    assign _5499 = _4849 == _3580;
    assign _5500 = _4846 & _5499;
    assign _5497 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5501 <= _5497;
        else
            if (_5500)
                _5501 <= _181;
    end
    assign _5493 = _4849 == _2169;
    assign _5494 = _4846 & _5493;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5495 <= _5497;
        else
            if (_5494)
                _5495 <= _181;
    end
    assign _5487 = _4849 == _2168;
    assign _5488 = _4846 & _5487;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5489 <= _5497;
        else
            if (_5488)
                _5489 <= _181;
    end
    assign _4851 = _4849 + _2168;
    assign _4852 = _4846 ? _4851 : _4849;
    assign _147 = _4852;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4849 <= _3766;
        else
            _4849 <= _147;
    end
    assign _5481 = _4849 == _3766;
    assign _5482 = _4846 & _5481;
    assign _5455 = _5452[30:0];
    assign _5451 = _5338 - _5446;
    assign _4860 = 28'b0000000000000000000000000000;
    assign _4862 = 28'b0000000000000000000000000001;
    assign _4863 = ts_hi_m1_n - _4862;
    assign _4856 = ts_reg[3:0];
    assign _4858 = _4856 == _3824;
    assign _4864 = _4858 ? _4863 : ts_hi_m1_n;
    assign _148 = _4864;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            ts_hi_m1_n <= _4860;
        else
            ts_hi_m1_n <= _148;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5448 = ts_reg[31:4];
    assign _5445 = { _5443,
                     gnd };
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4894 <= _1944;
        else
            _4894 <= _4891;
    end
    assign _4886 = _4878 ? _4880 : _150;
    assign _4887 = _4873 ? _3714 : _4886;
    assign _4880 = _150 + _3714;
    assign _4876 = _150 == _3556;
    assign _4877 = ~ _4876;
    assign _4874 = _240[0:0];
    assign _4878 = _4874 & _4877;
    assign _4881 = _4878 ? _4880 : _150;
    assign _4871 = _240[0:0];
    assign _4872 = ~ _4871;
    assign _4869 = f_changed[0:0];
    assign _4868 = f_chg_now[0:0];
    assign _4870 = _4868 & _4869;
    assign _4873 = _4870 & _4872;
    assign _4883 = _4873 ? _3714 : _4881;
    assign _4884 = f_late ? _4883 : _150;
    assign _4867 = _644 == _2169;
    assign _4885 = _4867 ? _4884 : _150;
    assign _4866 = _644 == _2168;
    assign _4888 = _4866 ? _4887 : _4885;
    assign _149 = _4888;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4891 <= _1944;
        else
            _4891 <= _149;
    end
    assign _4895 = _659 ? _4894 : _4891;
    assign _150 = _4895;
    assign _5436 = _240[0:0];
    assign _5438 = _5436 ? _150 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4924 <= _1944;
        else
            _4924 <= _4921;
    end
    assign _4916 = _4908 ? _4910 : _152;
    assign _4917 = _4903 ? _3714 : _4916;
    assign _4910 = _152 + _3714;
    assign _4906 = _152 == _3556;
    assign _4907 = ~ _4906;
    assign _4904 = _240[1:1];
    assign _4908 = _4904 & _4907;
    assign _4911 = _4908 ? _4910 : _152;
    assign _4901 = _240[1:1];
    assign _4902 = ~ _4901;
    assign _4899 = f_changed[1:1];
    assign _4898 = f_chg_now[1:1];
    assign _4900 = _4898 & _4899;
    assign _4903 = _4900 & _4902;
    assign _4913 = _4903 ? _3714 : _4911;
    assign _4914 = f_late ? _4913 : _152;
    assign _4897 = _644 == _2169;
    assign _4915 = _4897 ? _4914 : _152;
    assign _4896 = _644 == _2168;
    assign _4918 = _4896 ? _4917 : _4915;
    assign _151 = _4918;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4921 <= _1944;
        else
            _4921 <= _151;
    end
    assign _4925 = _659 ? _4924 : _4921;
    assign _152 = _4925;
    assign _5433 = _240[1:1];
    assign _5435 = _5433 ? _152 : _1944;
    assign _5439 = _5395 ? _5438 : _5435;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4954 <= _1944;
        else
            _4954 <= _4951;
    end
    assign _4946 = _4938 ? _4940 : _154;
    assign _4947 = _4933 ? _3714 : _4946;
    assign _4940 = _154 + _3714;
    assign _4936 = _154 == _3556;
    assign _4937 = ~ _4936;
    assign _4934 = _240[2:2];
    assign _4938 = _4934 & _4937;
    assign _4941 = _4938 ? _4940 : _154;
    assign _4931 = _240[2:2];
    assign _4932 = ~ _4931;
    assign _4929 = f_changed[2:2];
    assign _4928 = f_chg_now[2:2];
    assign _4930 = _4928 & _4929;
    assign _4933 = _4930 & _4932;
    assign _4943 = _4933 ? _3714 : _4941;
    assign _4944 = f_late ? _4943 : _154;
    assign _4927 = _644 == _2169;
    assign _4945 = _4927 ? _4944 : _154;
    assign _4926 = _644 == _2168;
    assign _4948 = _4926 ? _4947 : _4945;
    assign _153 = _4948;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4951 <= _1944;
        else
            _4951 <= _153;
    end
    assign _4955 = _659 ? _4954 : _4951;
    assign _154 = _4955;
    assign _5429 = _240[2:2];
    assign _5431 = _5429 ? _154 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4984 <= _1944;
        else
            _4984 <= _4981;
    end
    assign _4976 = _4968 ? _4970 : _156;
    assign _4977 = _4963 ? _3714 : _4976;
    assign _4970 = _156 + _3714;
    assign _4966 = _156 == _3556;
    assign _4967 = ~ _4966;
    assign _4964 = _240[3:3];
    assign _4968 = _4964 & _4967;
    assign _4971 = _4968 ? _4970 : _156;
    assign _4961 = _240[3:3];
    assign _4962 = ~ _4961;
    assign _4959 = f_changed[3:3];
    assign _4958 = f_chg_now[3:3];
    assign _4960 = _4958 & _4959;
    assign _4963 = _4960 & _4962;
    assign _4973 = _4963 ? _3714 : _4971;
    assign _4974 = f_late ? _4973 : _156;
    assign _4957 = _644 == _2169;
    assign _4975 = _4957 ? _4974 : _156;
    assign _4956 = _644 == _2168;
    assign _4978 = _4956 ? _4977 : _4975;
    assign _155 = _4978;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4981 <= _1944;
        else
            _4981 <= _155;
    end
    assign _4985 = _659 ? _4984 : _4981;
    assign _156 = _4985;
    assign _5426 = _240[3:3];
    assign _5428 = _5426 ? _156 : _1944;
    assign _5432 = _5398 ? _5431 : _5428;
    assign _5440 = _5397 ? _5439 : _5432;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5014 <= _1944;
        else
            _5014 <= _5011;
    end
    assign _5006 = _4998 ? _5000 : _158;
    assign _5007 = _4993 ? _3714 : _5006;
    assign _5000 = _158 + _3714;
    assign _4996 = _158 == _3556;
    assign _4997 = ~ _4996;
    assign _4994 = _240[4:4];
    assign _4998 = _4994 & _4997;
    assign _5001 = _4998 ? _5000 : _158;
    assign _4991 = _240[4:4];
    assign _4992 = ~ _4991;
    assign _4989 = f_changed[4:4];
    assign _4988 = f_chg_now[4:4];
    assign _4990 = _4988 & _4989;
    assign _4993 = _4990 & _4992;
    assign _5003 = _4993 ? _3714 : _5001;
    assign _5004 = f_late ? _5003 : _158;
    assign _4987 = _644 == _2169;
    assign _5005 = _4987 ? _5004 : _158;
    assign _4986 = _644 == _2168;
    assign _5008 = _4986 ? _5007 : _5005;
    assign _157 = _5008;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5011 <= _1944;
        else
            _5011 <= _157;
    end
    assign _5015 = _659 ? _5014 : _5011;
    assign _158 = _5015;
    assign _5421 = _240[4:4];
    assign _5423 = _5421 ? _158 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5044 <= _1944;
        else
            _5044 <= _5041;
    end
    assign _5036 = _5028 ? _5030 : _160;
    assign _5037 = _5023 ? _3714 : _5036;
    assign _5030 = _160 + _3714;
    assign _5026 = _160 == _3556;
    assign _5027 = ~ _5026;
    assign _5024 = _240[5:5];
    assign _5028 = _5024 & _5027;
    assign _5031 = _5028 ? _5030 : _160;
    assign _5021 = _240[5:5];
    assign _5022 = ~ _5021;
    assign _5019 = f_changed[5:5];
    assign _5018 = f_chg_now[5:5];
    assign _5020 = _5018 & _5019;
    assign _5023 = _5020 & _5022;
    assign _5033 = _5023 ? _3714 : _5031;
    assign _5034 = f_late ? _5033 : _160;
    assign _5017 = _644 == _2169;
    assign _5035 = _5017 ? _5034 : _160;
    assign _5016 = _644 == _2168;
    assign _5038 = _5016 ? _5037 : _5035;
    assign _159 = _5038;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5041 <= _1944;
        else
            _5041 <= _159;
    end
    assign _5045 = _659 ? _5044 : _5041;
    assign _160 = _5045;
    assign _5418 = _240[5:5];
    assign _5420 = _5418 ? _160 : _1944;
    assign _5424 = _5402 ? _5423 : _5420;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5074 <= _1944;
        else
            _5074 <= _5071;
    end
    assign _5066 = _5058 ? _5060 : _162;
    assign _5067 = _5053 ? _3714 : _5066;
    assign _5060 = _162 + _3714;
    assign _5056 = _162 == _3556;
    assign _5057 = ~ _5056;
    assign _5054 = _240[6:6];
    assign _5058 = _5054 & _5057;
    assign _5061 = _5058 ? _5060 : _162;
    assign _5051 = _240[6:6];
    assign _5052 = ~ _5051;
    assign _5049 = f_changed[6:6];
    assign _5048 = f_chg_now[6:6];
    assign _5050 = _5048 & _5049;
    assign _5053 = _5050 & _5052;
    assign _5063 = _5053 ? _3714 : _5061;
    assign _5064 = f_late ? _5063 : _162;
    assign _5047 = _644 == _2169;
    assign _5065 = _5047 ? _5064 : _162;
    assign _5046 = _644 == _2168;
    assign _5068 = _5046 ? _5067 : _5065;
    assign _161 = _5068;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5071 <= _1944;
        else
            _5071 <= _161;
    end
    assign _5075 = _659 ? _5074 : _5071;
    assign _162 = _5075;
    assign _5414 = _240[6:6];
    assign _5416 = _5414 ? _162 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5104 <= _1944;
        else
            _5104 <= _5101;
    end
    assign _5096 = _5088 ? _5090 : _164;
    assign _5097 = _5083 ? _3714 : _5096;
    assign _5090 = _164 + _3714;
    assign _5086 = _164 == _3556;
    assign _5087 = ~ _5086;
    assign _5084 = _240[7:7];
    assign _5088 = _5084 & _5087;
    assign _5091 = _5088 ? _5090 : _164;
    assign _5081 = _240[7:7];
    assign _5082 = ~ _5081;
    assign _5079 = f_changed[7:7];
    assign _5078 = f_chg_now[7:7];
    assign _5080 = _5078 & _5079;
    assign _5083 = _5080 & _5082;
    assign _5093 = _5083 ? _3714 : _5091;
    assign _5094 = f_late ? _5093 : _164;
    assign _5077 = _644 == _2169;
    assign _5095 = _5077 ? _5094 : _164;
    assign _5076 = _644 == _2168;
    assign _5098 = _5076 ? _5097 : _5095;
    assign _163 = _5098;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5101 <= _1944;
        else
            _5101 <= _163;
    end
    assign _5105 = _659 ? _5104 : _5101;
    assign _164 = _5105;
    assign _5411 = _240[7:7];
    assign _5413 = _5411 ? _164 : _1944;
    assign _5417 = _5405 ? _5416 : _5413;
    assign _5425 = _5404 ? _5424 : _5417;
    assign _5441 = _5401 ? _5440 : _5425;
    assign _5406 = _1402[7:7];
    assign _5405 = _1402[6:6];
    assign _5407 = _5405 | _5406;
    assign _5403 = _1402[5:5];
    assign _5402 = _1402[4:4];
    assign _5404 = _5402 | _5403;
    assign _5408 = _5404 | _5407;
    assign _5399 = _1402[3:3];
    assign _5398 = _1402[2:2];
    assign _5400 = _5398 | _5399;
    assign _5396 = _1402[1:1];
    assign _5395 = _1402[0:0];
    assign _5397 = _5395 | _5396;
    assign _5401 = _5397 | _5400;
    assign _5409 = _5401 | _5408;
    assign _5442 = _5409 ? _5441 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5133 <= _1944;
        else
            _5133 <= _5130;
    end
    assign _5125 = _5117 ? _5119 : _166;
    assign _5126 = _5112 ? _3714 : _5125;
    assign _5119 = _166 + _3714;
    assign _5115 = _166 == _3556;
    assign _5116 = ~ _5115;
    assign _5113 = f_changed[0:0];
    assign _5117 = _5113 & _5116;
    assign _5120 = _5117 ? _5119 : _166;
    assign _5110 = f_changed[0:0];
    assign _5111 = ~ _5110;
    assign _5109 = f_chg_now[0:0];
    assign _5112 = _5109 & _5111;
    assign _5122 = _5112 ? _3714 : _5120;
    assign _5123 = f_late ? _5122 : _1944;
    assign _5107 = _644 == _2169;
    assign _5124 = _5107 ? _5123 : _166;
    assign _5106 = _644 == _2168;
    assign _5127 = _5106 ? _5126 : _5124;
    assign _165 = _5127;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5130 <= _1944;
        else
            _5130 <= _165;
    end
    assign _5134 = _659 ? _5133 : _5130;
    assign _166 = _5134;
    assign _5384 = f_watch[0:0];
    assign _5383 = f_changed[0:0];
    assign _5385 = _5383 & _5384;
    assign _5387 = _5385 ? _166 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5162 <= _1944;
        else
            _5162 <= _5159;
    end
    assign _5154 = _5146 ? _5148 : _168;
    assign _5155 = _5141 ? _3714 : _5154;
    assign _5148 = _168 + _3714;
    assign _5144 = _168 == _3556;
    assign _5145 = ~ _5144;
    assign _5142 = f_changed[1:1];
    assign _5146 = _5142 & _5145;
    assign _5149 = _5146 ? _5148 : _168;
    assign _5139 = f_changed[1:1];
    assign _5140 = ~ _5139;
    assign _5138 = f_chg_now[1:1];
    assign _5141 = _5138 & _5140;
    assign _5151 = _5141 ? _3714 : _5149;
    assign _5152 = f_late ? _5151 : _1944;
    assign _5136 = _644 == _2169;
    assign _5153 = _5136 ? _5152 : _168;
    assign _5135 = _644 == _2168;
    assign _5156 = _5135 ? _5155 : _5153;
    assign _167 = _5156;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5159 <= _1944;
        else
            _5159 <= _167;
    end
    assign _5163 = _659 ? _5162 : _5159;
    assign _168 = _5163;
    assign _5379 = f_watch[1:1];
    assign _5378 = f_changed[1:1];
    assign _5380 = _5378 & _5379;
    assign _5382 = _5380 ? _168 : _1944;
    assign _5388 = _5382 < _5387;
    assign _5389 = _5388 ? _5387 : _5382;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5191 <= _1944;
        else
            _5191 <= _5188;
    end
    assign _5183 = _5175 ? _5177 : _170;
    assign _5184 = _5170 ? _3714 : _5183;
    assign _5177 = _170 + _3714;
    assign _5173 = _170 == _3556;
    assign _5174 = ~ _5173;
    assign _5171 = f_changed[2:2];
    assign _5175 = _5171 & _5174;
    assign _5178 = _5175 ? _5177 : _170;
    assign _5168 = f_changed[2:2];
    assign _5169 = ~ _5168;
    assign _5167 = f_chg_now[2:2];
    assign _5170 = _5167 & _5169;
    assign _5180 = _5170 ? _3714 : _5178;
    assign _5181 = f_late ? _5180 : _1944;
    assign _5165 = _644 == _2169;
    assign _5182 = _5165 ? _5181 : _170;
    assign _5164 = _644 == _2168;
    assign _5185 = _5164 ? _5184 : _5182;
    assign _169 = _5185;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5188 <= _1944;
        else
            _5188 <= _169;
    end
    assign _5192 = _659 ? _5191 : _5188;
    assign _170 = _5192;
    assign _5372 = f_watch[2:2];
    assign _5371 = f_changed[2:2];
    assign _5373 = _5371 & _5372;
    assign _5375 = _5373 ? _170 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5220 <= _1944;
        else
            _5220 <= _5217;
    end
    assign _5212 = _5204 ? _5206 : _172;
    assign _5213 = _5199 ? _3714 : _5212;
    assign _5206 = _172 + _3714;
    assign _5202 = _172 == _3556;
    assign _5203 = ~ _5202;
    assign _5200 = f_changed[3:3];
    assign _5204 = _5200 & _5203;
    assign _5207 = _5204 ? _5206 : _172;
    assign _5197 = f_changed[3:3];
    assign _5198 = ~ _5197;
    assign _5196 = f_chg_now[3:3];
    assign _5199 = _5196 & _5198;
    assign _5209 = _5199 ? _3714 : _5207;
    assign _5210 = f_late ? _5209 : _1944;
    assign _5194 = _644 == _2169;
    assign _5211 = _5194 ? _5210 : _172;
    assign _5193 = _644 == _2168;
    assign _5214 = _5193 ? _5213 : _5211;
    assign _171 = _5214;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5217 <= _1944;
        else
            _5217 <= _171;
    end
    assign _5221 = _659 ? _5220 : _5217;
    assign _172 = _5221;
    assign _5367 = f_watch[3:3];
    assign _5366 = f_changed[3:3];
    assign _5368 = _5366 & _5367;
    assign _5370 = _5368 ? _172 : _1944;
    assign _5376 = _5370 < _5375;
    assign _5377 = _5376 ? _5375 : _5370;
    assign _5390 = _5377 < _5389;
    assign _5391 = _5390 ? _5389 : _5377;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5249 <= _1944;
        else
            _5249 <= _5246;
    end
    assign _5241 = _5233 ? _5235 : _174;
    assign _5242 = _5228 ? _3714 : _5241;
    assign _5235 = _174 + _3714;
    assign _5231 = _174 == _3556;
    assign _5232 = ~ _5231;
    assign _5229 = f_changed[4:4];
    assign _5233 = _5229 & _5232;
    assign _5236 = _5233 ? _5235 : _174;
    assign _5226 = f_changed[4:4];
    assign _5227 = ~ _5226;
    assign _5225 = f_chg_now[4:4];
    assign _5228 = _5225 & _5227;
    assign _5238 = _5228 ? _3714 : _5236;
    assign _5239 = f_late ? _5238 : _1944;
    assign _5223 = _644 == _2169;
    assign _5240 = _5223 ? _5239 : _174;
    assign _5222 = _644 == _2168;
    assign _5243 = _5222 ? _5242 : _5240;
    assign _173 = _5243;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5246 <= _1944;
        else
            _5246 <= _173;
    end
    assign _5250 = _659 ? _5249 : _5246;
    assign _174 = _5250;
    assign _5358 = f_watch[4:4];
    assign _5357 = f_changed[4:4];
    assign _5359 = _5357 & _5358;
    assign _5361 = _5359 ? _174 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5278 <= _1944;
        else
            _5278 <= _5275;
    end
    assign _5270 = _5262 ? _5264 : _176;
    assign _5271 = _5257 ? _3714 : _5270;
    assign _5264 = _176 + _3714;
    assign _5260 = _176 == _3556;
    assign _5261 = ~ _5260;
    assign _5258 = f_changed[5:5];
    assign _5262 = _5258 & _5261;
    assign _5265 = _5262 ? _5264 : _176;
    assign _5255 = f_changed[5:5];
    assign _5256 = ~ _5255;
    assign _5254 = f_chg_now[5:5];
    assign _5257 = _5254 & _5256;
    assign _5267 = _5257 ? _3714 : _5265;
    assign _5268 = f_late ? _5267 : _1944;
    assign _5252 = _644 == _2169;
    assign _5269 = _5252 ? _5268 : _176;
    assign _5251 = _644 == _2168;
    assign _5272 = _5251 ? _5271 : _5269;
    assign _175 = _5272;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5275 <= _1944;
        else
            _5275 <= _175;
    end
    assign _5279 = _659 ? _5278 : _5275;
    assign _176 = _5279;
    assign _5353 = f_watch[5:5];
    assign _5352 = f_changed[5:5];
    assign _5354 = _5352 & _5353;
    assign _5356 = _5354 ? _176 : _1944;
    assign _5362 = _5356 < _5361;
    assign _5363 = _5362 ? _5361 : _5356;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5307 <= _1944;
        else
            _5307 <= _5304;
    end
    assign _5299 = _5291 ? _5293 : _178;
    assign _5300 = _5286 ? _3714 : _5299;
    assign _5293 = _178 + _3714;
    assign _5289 = _178 == _3556;
    assign _5290 = ~ _5289;
    assign _5287 = f_changed[6:6];
    assign _5291 = _5287 & _5290;
    assign _5294 = _5291 ? _5293 : _178;
    assign _5284 = f_changed[6:6];
    assign _5285 = ~ _5284;
    assign _5283 = f_chg_now[6:6];
    assign _5286 = _5283 & _5285;
    assign _5296 = _5286 ? _3714 : _5294;
    assign _5297 = f_late ? _5296 : _1944;
    assign _5281 = _644 == _2169;
    assign _5298 = _5281 ? _5297 : _178;
    assign _5280 = _644 == _2168;
    assign _5301 = _5280 ? _5300 : _5298;
    assign _177 = _5301;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5304 <= _1944;
        else
            _5304 <= _177;
    end
    assign _5308 = _659 ? _5307 : _5304;
    assign _178 = _5308;
    assign _5346 = f_watch[6:6];
    assign _5345 = f_changed[6:6];
    assign _5347 = _5345 & _5346;
    assign _5349 = _5347 ? _178 : _1944;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5336 <= _1944;
        else
            _5336 <= _5333;
    end
    assign _5328 = _5320 ? _5322 : _180;
    assign _5329 = _5315 ? _3714 : _5328;
    assign _5322 = _180 + _3714;
    assign _5318 = _180 == _3556;
    assign _5319 = ~ _5318;
    assign _5316 = f_changed[7:7];
    assign _5320 = _5316 & _5319;
    assign _5323 = _5320 ? _5322 : _180;
    assign _5313 = f_changed[7:7];
    assign _5314 = ~ _5313;
    assign _5312 = f_chg_now[7:7];
    assign _5315 = _5312 & _5314;
    assign _5325 = _5315 ? _3714 : _5323;
    assign _5326 = f_late ? _5325 : _1944;
    assign _5310 = _644 == _2169;
    assign _5327 = _5310 ? _5326 : _180;
    assign _5309 = _644 == _2168;
    assign _5330 = _5309 ? _5329 : _5327;
    assign _179 = _5330;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5333 <= _1944;
        else
            _5333 <= _179;
    end
    assign _5337 = _659 ? _5336 : _5333;
    assign _180 = _5337;
    assign _5341 = f_watch[7:7];
    assign _5340 = f_changed[7:7];
    assign _5342 = _5340 & _5341;
    assign _5344 = _5342 ? _180 : _1944;
    assign _5350 = _5344 < _5349;
    assign _5351 = _5350 ? _5349 : _5344;
    assign _5364 = _5351 < _5363;
    assign _5365 = _5364 ? _5363 : _5351;
    assign _5392 = _5365 < _5391;
    assign _5393 = _5392 ? _5391 : _5365;
    assign _5394 = f_unexp_now ? _5393 : _1944;
    assign _5443 = f_amb_now ? _5442 : _5394;
    assign _5444 = { gnd,
                     _5443 };
    assign _5446 = _659 ? _5445 : _5444;
    assign _5338 = ts_reg[3:0];
    assign _5447 = _5338 < _5446;
    assign _5450 = _5447 ? ts_hi_m1 : _5448;
    assign _5452 = { _5450,
                     _5451 };
    assign _5453 = _5452[31:31];
    assign _5454 = _659 ? f_slot : _5453;
    assign _5456 = { _5454,
                     _5455,
                     _629,
                     _4421,
                     f_pins_s };
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5459 <= _5497;
        else
            _5459 <= _5456;
    end
    assign _181 = _5459;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5483 <= _5497;
        else
            if (_5482)
                _5483 <= _181;
    end
    assign _5476 = _5474 + _2168;
    assign _5466 = _182 + _3714;
    assign _5464 = _182 - _3714;
    assign _5467 = _4846 ? _5466 : _5464;
    assign _4172 = _182 == _3705;
    assign _4845 = ~ _4172;
    assign _4846 = _375 & _4845;
    assign _5462 = _4846 ^ _5461;
    assign _5468 = _5462 ? _5467 : _182;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5471 <= _1944;
        else
            _5471 <= _5468;
    end
    assign _182 = _5471;
    assign _4834 = _182 == _1944;
    assign _5460 = ~ _4834;
    assign _184 = host_vlog_pop;
    assign _5461 = _184 & _5460;
    assign _5477 = _5461 ? _5476 : _5474;
    assign _185 = _5477;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5474 <= _3766;
        else
            _5474 <= _185;
    end
    always @* begin
        case (_5474)
        0:
            _5502 = _5483;
        1:
            _5502 = _5489;
        2:
            _5502 = _5495;
        default:
            _5502 = _5501;
        endcase
    end
    assign _5714 = 5'b11111;
    assign _5715 = _188 == _5714;
    assign _5716 = _5508 & _5715;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5717 <= _2177;
        else
            if (_5716)
                _5717 <= _379;
    end
    assign _5708 = 5'b11110;
    assign _5709 = _188 == _5708;
    assign _5710 = _5508 & _5709;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5711 <= _2177;
        else
            if (_5710)
                _5711 <= _379;
    end
    assign _5702 = 5'b11101;
    assign _5703 = _188 == _5702;
    assign _5704 = _5508 & _5703;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5705 <= _2177;
        else
            if (_5704)
                _5705 <= _379;
    end
    assign _5696 = 5'b11100;
    assign _5697 = _188 == _5696;
    assign _5698 = _5508 & _5697;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5699 <= _2177;
        else
            if (_5698)
                _5699 <= _379;
    end
    assign _5690 = 5'b11011;
    assign _5691 = _188 == _5690;
    assign _5692 = _5508 & _5691;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5693 <= _2177;
        else
            if (_5692)
                _5693 <= _379;
    end
    assign _5684 = 5'b11010;
    assign _5685 = _188 == _5684;
    assign _5686 = _5508 & _5685;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5687 <= _2177;
        else
            if (_5686)
                _5687 <= _379;
    end
    assign _5678 = 5'b11001;
    assign _5679 = _188 == _5678;
    assign _5680 = _5508 & _5679;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5681 <= _2177;
        else
            if (_5680)
                _5681 <= _379;
    end
    assign _5672 = 5'b11000;
    assign _5673 = _188 == _5672;
    assign _5674 = _5508 & _5673;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5675 <= _2177;
        else
            if (_5674)
                _5675 <= _379;
    end
    assign _5666 = 5'b10111;
    assign _5667 = _188 == _5666;
    assign _5668 = _5508 & _5667;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5669 <= _2177;
        else
            if (_5668)
                _5669 <= _379;
    end
    assign _5660 = 5'b10110;
    assign _5661 = _188 == _5660;
    assign _5662 = _5508 & _5661;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5663 <= _2177;
        else
            if (_5662)
                _5663 <= _379;
    end
    assign _5654 = 5'b10101;
    assign _5655 = _188 == _5654;
    assign _5656 = _5508 & _5655;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5657 <= _2177;
        else
            if (_5656)
                _5657 <= _379;
    end
    assign _5648 = 5'b10100;
    assign _5649 = _188 == _5648;
    assign _5650 = _5508 & _5649;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5651 <= _2177;
        else
            if (_5650)
                _5651 <= _379;
    end
    assign _5642 = 5'b10011;
    assign _5643 = _188 == _5642;
    assign _5644 = _5508 & _5643;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5645 <= _2177;
        else
            if (_5644)
                _5645 <= _379;
    end
    assign _5636 = 5'b10010;
    assign _5637 = _188 == _5636;
    assign _5638 = _5508 & _5637;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5639 <= _2177;
        else
            if (_5638)
                _5639 <= _379;
    end
    assign _5630 = 5'b10001;
    assign _5631 = _188 == _5630;
    assign _5632 = _5508 & _5631;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5633 <= _2177;
        else
            if (_5632)
                _5633 <= _379;
    end
    assign _5624 = 5'b10000;
    assign _5625 = _188 == _5624;
    assign _5626 = _5508 & _5625;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5627 <= _2177;
        else
            if (_5626)
                _5627 <= _379;
    end
    assign _5618 = 5'b01111;
    assign _5619 = _188 == _5618;
    assign _5620 = _5508 & _5619;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5621 <= _2177;
        else
            if (_5620)
                _5621 <= _379;
    end
    assign _5612 = 5'b01110;
    assign _5613 = _188 == _5612;
    assign _5614 = _5508 & _5613;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5615 <= _2177;
        else
            if (_5614)
                _5615 <= _379;
    end
    assign _5606 = 5'b01101;
    assign _5607 = _188 == _5606;
    assign _5608 = _5508 & _5607;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5609 <= _2177;
        else
            if (_5608)
                _5609 <= _379;
    end
    assign _5600 = 5'b01100;
    assign _5601 = _188 == _5600;
    assign _5602 = _5508 & _5601;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5603 <= _2177;
        else
            if (_5602)
                _5603 <= _379;
    end
    assign _5594 = 5'b01011;
    assign _5595 = _188 == _5594;
    assign _5596 = _5508 & _5595;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5597 <= _2177;
        else
            if (_5596)
                _5597 <= _379;
    end
    assign _5588 = 5'b01010;
    assign _5589 = _188 == _5588;
    assign _5590 = _5508 & _5589;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5591 <= _2177;
        else
            if (_5590)
                _5591 <= _379;
    end
    assign _5582 = 5'b01001;
    assign _5583 = _188 == _5582;
    assign _5584 = _5508 & _5583;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5585 <= _2177;
        else
            if (_5584)
                _5585 <= _379;
    end
    assign _5576 = 5'b01000;
    assign _5577 = _188 == _5576;
    assign _5578 = _5508 & _5577;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5579 <= _2177;
        else
            if (_5578)
                _5579 <= _379;
    end
    assign _5570 = 5'b00111;
    assign _5571 = _188 == _5570;
    assign _5572 = _5508 & _5571;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5573 <= _2177;
        else
            if (_5572)
                _5573 <= _379;
    end
    assign _5564 = 5'b00110;
    assign _5565 = _188 == _5564;
    assign _5566 = _5508 & _5565;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5567 <= _2177;
        else
            if (_5566)
                _5567 <= _379;
    end
    assign _5558 = 5'b00101;
    assign _5559 = _188 == _5558;
    assign _5560 = _5508 & _5559;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5561 <= _2177;
        else
            if (_5560)
                _5561 <= _379;
    end
    assign _5552 = 5'b00100;
    assign _5553 = _188 == _5552;
    assign _5554 = _5508 & _5553;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5555 <= _2177;
        else
            if (_5554)
                _5555 <= _379;
    end
    assign _5546 = 5'b00011;
    assign _5547 = _188 == _5546;
    assign _5548 = _5508 & _5547;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5549 <= _2177;
        else
            if (_5548)
                _5549 <= _379;
    end
    assign _5540 = 5'b00010;
    assign _5541 = _188 == _5540;
    assign _5542 = _5508 & _5541;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5543 <= _2177;
        else
            if (_5542)
                _5543 <= _379;
    end
    assign _5535 = _188 == _4823;
    assign _5536 = _5508 & _5535;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5537 <= _2177;
        else
            if (_5536)
                _5537 <= _379;
    end
    assign _5515 = f_rx_rc[4:0];
    assign _5516 = _5514 + _5515;
    assign _5510 = _188 + _4823;
    assign _5511 = _5508 ? _5510 : _188;
    assign _5517 = _376 ? _5516 : _5511;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5520 <= _4821;
        else
            _5520 <= _5517;
    end
    assign _188 = _5520;
    assign _5529 = _188 == _4821;
    assign _5530 = _5508 & _5529;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5531 <= _2177;
        else
            if (_5530)
                _5531 <= _379;
    end
    assign _5524 = _5514 + _4823;
    assign _5525 = _5522 ? _5524 : _5514;
    assign _189 = _5525;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5514 <= _4821;
        else
            _5514 <= _189;
    end
    always @* begin
        case (_5514)
        0:
            _5718 = _5531;
        1:
            _5718 = _5537;
        2:
            _5718 = _5543;
        3:
            _5718 = _5549;
        4:
            _5718 = _5555;
        5:
            _5718 = _5561;
        6:
            _5718 = _5567;
        7:
            _5718 = _5573;
        8:
            _5718 = _5579;
        9:
            _5718 = _5585;
        10:
            _5718 = _5591;
        11:
            _5718 = _5597;
        12:
            _5718 = _5603;
        13:
            _5718 = _5609;
        14:
            _5718 = _5615;
        15:
            _5718 = _5621;
        16:
            _5718 = _5627;
        17:
            _5718 = _5633;
        18:
            _5718 = _5639;
        19:
            _5718 = _5645;
        20:
            _5718 = _5651;
        21:
            _5718 = _5657;
        22:
            _5718 = _5663;
        23:
            _5718 = _5669;
        24:
            _5718 = _5675;
        25:
            _5718 = _5681;
        26:
            _5718 = _5687;
        27:
            _5718 = _5693;
        28:
            _5718 = _5699;
        29:
            _5718 = _5705;
        30:
            _5718 = _5711;
        default:
            _5718 = _5717;
        endcase
    end
    assign _5719 = 32'b00000000000000000000000000000001;
    assign _5720 = ts_reg + _5719;
    assign _193 = _5720;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            ts_reg <= _4417;
        else
            ts_reg <= _193;
    end
    assign _4419 = { _4400,
                     f_unexp_now };
    assign _4421 = f_amb_now ? _3766 : _4419;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4424 <= _3766;
        else
            _4424 <= _4421;
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4414 <= _1936;
        else
            _4414 <= f_viol_now;
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4427 <= _3766;
        else
            _4427 <= f_winner;
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4385 <= _1936;
        else
            _4385 <= _2127;
    end
    assign _5727 = f_slot ? _3759 : _606;
    assign _5726 = f_slot ? _3755 : _586;
    assign _5725 = f_slot ? _3751 : _584;
    assign _5724 = f_slot ? _3747 : _639;
    assign _5728 = { _5724,
                     _5725,
                     _5726,
                     _5727 };
    assign _5729 = _5728[51:51];
    assign _5721 = f_slot ? _676 : _644;
    assign _5723 = _5721 == _2169;
    assign _5730 = _5723 & _5729;
    assign _5731 = f_slot ? _3734 : _629;
    assign _5732 = f_slot ? _676 : _644;
    assign _5734 = _5732 == _2168;
    assign _5735 = f_slot ? _676 : _644;
    assign _5737 = _5735 == _3766;
    assign _5738 = ~ _5737;
    assign _6009 = _209 & _4325;
    assign _6010 = ~ _6009;
    assign _4352 = ~ _4350;
    assign _4353 = _4352 & _203;
    assign _5993 = _5989 == _2169;
    assign _5989 = _3344[1:0];
    assign _5991 = _5989 == _2168;
    assign _5994 = _5991 | _5993;
    assign _5987 = _5983 == _2169;
    assign _5983 = _3344[3:2];
    assign _5985 = _5983 == _2168;
    assign _5988 = _5985 | _5987;
    assign _5981 = _5977 == _2169;
    assign _5977 = _3344[5:4];
    assign _5979 = _5977 == _2168;
    assign _5982 = _5979 | _5981;
    assign _5975 = _5971 == _2169;
    assign _5971 = _3344[7:6];
    assign _5973 = _5971 == _2168;
    assign _5976 = _5973 | _5975;
    assign _5969 = _5965 == _2169;
    assign _5965 = _3344[9:8];
    assign _5967 = _5965 == _2168;
    assign _5970 = _5967 | _5969;
    assign _5963 = _5959 == _2169;
    assign _5959 = _3344[11:10];
    assign _5961 = _5959 == _2168;
    assign _5964 = _5961 | _5963;
    assign _5957 = _5953 == _2169;
    assign _5953 = _3344[13:12];
    assign _5955 = _5953 == _2168;
    assign _5958 = _5955 | _5957;
    assign _5951 = _5947 == _2169;
    assign _5947 = _3344[15:14];
    assign _5949 = _5947 == _2168;
    assign _5952 = _5949 | _5951;
    assign _5995 = { _5952,
                     _5958,
                     _5964,
                     _5970,
                     _5976,
                     _5982,
                     _5988,
                     _5994 };
    assign _5943 = _5939 == _2169;
    assign _5939 = _3309[1:0];
    assign _5941 = _5939 == _2168;
    assign _5944 = _5941 | _5943;
    assign _5937 = _5933 == _2169;
    assign _5933 = _3309[3:2];
    assign _5935 = _5933 == _2168;
    assign _5938 = _5935 | _5937;
    assign _5931 = _5927 == _2169;
    assign _5927 = _3309[5:4];
    assign _5929 = _5927 == _2168;
    assign _5932 = _5929 | _5931;
    assign _5925 = _5921 == _2169;
    assign _5921 = _3309[7:6];
    assign _5923 = _5921 == _2168;
    assign _5926 = _5923 | _5925;
    assign _5919 = _5915 == _2169;
    assign _5915 = _3309[9:8];
    assign _5917 = _5915 == _2168;
    assign _5920 = _5917 | _5919;
    assign _5913 = _5909 == _2169;
    assign _5909 = _3309[11:10];
    assign _5911 = _5909 == _2168;
    assign _5914 = _5911 | _5913;
    assign _5907 = _5903 == _2169;
    assign _5903 = _3309[13:12];
    assign _5905 = _5903 == _2168;
    assign _5908 = _5905 | _5907;
    assign _5901 = _5897 == _2169;
    assign _5897 = _3309[15:14];
    assign _5899 = _5897 == _2168;
    assign _5902 = _5899 | _5901;
    assign _5945 = { _5902,
                     _5908,
                     _5914,
                     _5920,
                     _5926,
                     _5932,
                     _5938,
                     _5944 };
    assign _5894 = _5890 == _2169;
    assign _5890 = _3275[1:0];
    assign _5892 = _5890 == _2168;
    assign _5895 = _5892 | _5894;
    assign _5888 = _5884 == _2169;
    assign _5884 = _3275[3:2];
    assign _5886 = _5884 == _2168;
    assign _5889 = _5886 | _5888;
    assign _5882 = _5878 == _2169;
    assign _5878 = _3275[5:4];
    assign _5880 = _5878 == _2168;
    assign _5883 = _5880 | _5882;
    assign _5876 = _5872 == _2169;
    assign _5872 = _3275[7:6];
    assign _5874 = _5872 == _2168;
    assign _5877 = _5874 | _5876;
    assign _5870 = _5866 == _2169;
    assign _5866 = _3275[9:8];
    assign _5868 = _5866 == _2168;
    assign _5871 = _5868 | _5870;
    assign _5864 = _5860 == _2169;
    assign _5860 = _3275[11:10];
    assign _5862 = _5860 == _2168;
    assign _5865 = _5862 | _5864;
    assign _5858 = _5854 == _2169;
    assign _5854 = _3275[13:12];
    assign _5856 = _5854 == _2168;
    assign _5859 = _5856 | _5858;
    assign _5852 = _5848 == _2169;
    assign _5848 = _3275[15:14];
    assign _5850 = _5848 == _2168;
    assign _5853 = _5850 | _5852;
    assign _5896 = { _5853,
                     _5859,
                     _5865,
                     _5871,
                     _5877,
                     _5883,
                     _5889,
                     _5895 };
    assign _5845 = _5841 == _2169;
    assign _5841 = _3241[1:0];
    assign _5843 = _5841 == _2168;
    assign _5846 = _5843 | _5845;
    assign _5839 = _5835 == _2169;
    assign _5835 = _3241[3:2];
    assign _5837 = _5835 == _2168;
    assign _5840 = _5837 | _5839;
    assign _5833 = _5829 == _2169;
    assign _5829 = _3241[5:4];
    assign _5831 = _5829 == _2168;
    assign _5834 = _5831 | _5833;
    assign _5827 = _5823 == _2169;
    assign _5823 = _3241[7:6];
    assign _5825 = _5823 == _2168;
    assign _5828 = _5825 | _5827;
    assign _5821 = _5817 == _2169;
    assign _5817 = _3241[9:8];
    assign _5819 = _5817 == _2168;
    assign _5822 = _5819 | _5821;
    assign _5815 = _5811 == _2169;
    assign _5811 = _3241[11:10];
    assign _5813 = _5811 == _2168;
    assign _5816 = _5813 | _5815;
    assign _5809 = _5805 == _2169;
    assign _5805 = _3241[13:12];
    assign _5807 = _5805 == _2168;
    assign _5810 = _5807 | _5809;
    assign _5803 = _5799 == _2169;
    assign _5799 = _3241[15:14];
    assign _5801 = _5799 == _2168;
    assign _5804 = _5801 | _5803;
    assign _5847 = { _5804,
                     _5810,
                     _5816,
                     _5822,
                     _5828,
                     _5834,
                     _5840,
                     _5846 };
    assign _5796 = _5792 == _2169;
    assign _5792 = _3207[1:0];
    assign _5794 = _5792 == _2168;
    assign _5797 = _5794 | _5796;
    assign _5790 = _5786 == _2169;
    assign _5786 = _3207[3:2];
    assign _5788 = _5786 == _2168;
    assign _5791 = _5788 | _5790;
    assign _5784 = _5780 == _2169;
    assign _5780 = _3207[5:4];
    assign _5782 = _5780 == _2168;
    assign _5785 = _5782 | _5784;
    assign _5778 = _5774 == _2169;
    assign _5774 = _3207[7:6];
    assign _5776 = _5774 == _2168;
    assign _5779 = _5776 | _5778;
    assign _5772 = _5768 == _2169;
    assign _5768 = _3207[9:8];
    assign _5770 = _5768 == _2168;
    assign _5773 = _5770 | _5772;
    assign _5766 = _5762 == _2169;
    assign _5762 = _3207[11:10];
    assign _5764 = _5762 == _2168;
    assign _5767 = _5764 | _5766;
    assign _5760 = _5756 == _2169;
    assign _5756 = _3207[13:12];
    assign _5758 = _5756 == _2168;
    assign _5761 = _5758 | _5760;
    assign _5754 = _5750 == _2169;
    assign _5750 = _3207[15:14];
    assign _5752 = _5750 == _2168;
    assign _5755 = _5752 | _5754;
    assign _5798 = { _5755,
                     _5761,
                     _5767,
                     _5773,
                     _5779,
                     _5785,
                     _5791,
                     _5797 };
    always @* begin
        case (f_winner)
        0:
            _5946 = _5798;
        1:
            _5946 = _5847;
        2:
            _5946 = _5896;
        default:
            _5946 = _5945;
        endcase
    end
    assign _5996 = f_entry_now ? _5995 : _5946;
    assign _5997 = _5996 & f_a_mask;
    assign _5748 = ~ f_a_mask;
    assign _5749 = _204 & _5748;
    assign _5998 = _5749 | _5997;
    assign _6000 = _5998 | _5999;
    assign _5741 = ~ f_slot;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _5742 <= _2177;
        else
            if (_5741)
                _5742 <= _205;
    end
    assign _203 = _5742;
    assign _5743 = f_slot ? _206 : _203;
    assign _204 = _5743;
    assign _6001 = _5746 ? _6000 : _204;
    assign _6003 = f_stop_me ? _2177 : _6001;
    assign _6005 = f_start_ok ? _2177 : _6003;
    assign _205 = _6005;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6008 <= _2177;
        else
            if (f_slot)
                _6008 <= _205;
    end
    assign _206 = _6008;
    assign _4347 = { _659,
                     _659 };
    assign _4348 = { _4347,
                     _4347 };
    assign _4349 = { _4348,
                     _4348 };
    assign _4350 = _661 & _4349;
    assign _4351 = _4350 & _206;
    assign f_poe = _4351 | _4353;
    assign _6011 = f_poe & _6010;
    assign _209 = host_open_drain;
    assign _9066 = ~ _209;
    always @* begin
        case (_4314)
        0:
            _4323 = f_lane0_ck;
        1:
            _4323 = f_lane1_ck;
        default:
            _4323 = _4315;
        endcase
    end
    assign _4321 = f_lane1_out & _4315;
    assign _4320 = ~ f_lane1_out;
    assign _4318 = ~ f_lane0_out;
    assign _4319 = _4318 & _4315;
    assign _4317 = f_lane0_out & _4315;
    assign _4316 = ~ f_lane0_out;
    assign _4315 = f_pout[0:0];
    assign _4314 = _663[2:0];
    always @* begin
        case (_4314)
        0:
            _4322 = _4315;
        1:
            _4322 = f_lane0_out;
        2:
            _4322 = _4316;
        3:
            _4322 = _4317;
        4:
            _4322 = _4319;
        5:
            _4322 = f_lane1_out;
        6:
            _4322 = _4320;
        default:
            _4322 = _4321;
        endcase
    end
    assign _4313 = _665[0:0];
    assign _4324 = _4313 ? _4323 : _4322;
    always @* begin
        case (_4302)
        0:
            _4311 = f_lane0_ck;
        1:
            _4311 = f_lane1_ck;
        default:
            _4311 = _4303;
        endcase
    end
    assign _4309 = f_lane1_out & _4303;
    assign _4308 = ~ f_lane1_out;
    assign _4306 = ~ f_lane0_out;
    assign _4307 = _4306 & _4303;
    assign _4305 = f_lane0_out & _4303;
    assign _4304 = ~ f_lane0_out;
    assign _4303 = f_pout[1:1];
    assign _4302 = _663[5:3];
    always @* begin
        case (_4302)
        0:
            _4310 = _4303;
        1:
            _4310 = f_lane0_out;
        2:
            _4310 = _4304;
        3:
            _4310 = _4305;
        4:
            _4310 = _4307;
        5:
            _4310 = f_lane1_out;
        6:
            _4310 = _4308;
        default:
            _4310 = _4309;
        endcase
    end
    assign _4301 = _665[1:1];
    assign _4312 = _4301 ? _4311 : _4310;
    always @* begin
        case (_4290)
        0:
            _4299 = f_lane0_ck;
        1:
            _4299 = f_lane1_ck;
        default:
            _4299 = _4291;
        endcase
    end
    assign _4297 = f_lane1_out & _4291;
    assign _4296 = ~ f_lane1_out;
    assign _4294 = ~ f_lane0_out;
    assign _4295 = _4294 & _4291;
    assign _4293 = f_lane0_out & _4291;
    assign _4292 = ~ f_lane0_out;
    assign _4291 = f_pout[2:2];
    assign _4290 = _663[8:6];
    always @* begin
        case (_4290)
        0:
            _4298 = _4291;
        1:
            _4298 = f_lane0_out;
        2:
            _4298 = _4292;
        3:
            _4298 = _4293;
        4:
            _4298 = _4295;
        5:
            _4298 = f_lane1_out;
        6:
            _4298 = _4296;
        default:
            _4298 = _4297;
        endcase
    end
    assign _4289 = _665[2:2];
    assign _4300 = _4289 ? _4299 : _4298;
    always @* begin
        case (_4278)
        0:
            _4287 = f_lane0_ck;
        1:
            _4287 = f_lane1_ck;
        default:
            _4287 = _4279;
        endcase
    end
    assign _4285 = f_lane1_out & _4279;
    assign _4284 = ~ f_lane1_out;
    assign _4282 = ~ f_lane0_out;
    assign _4283 = _4282 & _4279;
    assign _4281 = f_lane0_out & _4279;
    assign _4280 = ~ f_lane0_out;
    assign _4279 = f_pout[3:3];
    assign _4278 = _663[11:9];
    always @* begin
        case (_4278)
        0:
            _4286 = _4279;
        1:
            _4286 = f_lane0_out;
        2:
            _4286 = _4280;
        3:
            _4286 = _4281;
        4:
            _4286 = _4283;
        5:
            _4286 = f_lane1_out;
        6:
            _4286 = _4284;
        default:
            _4286 = _4285;
        endcase
    end
    assign _4277 = _665[3:3];
    assign _4288 = _4277 ? _4287 : _4286;
    always @* begin
        case (_4266)
        0:
            _4275 = f_lane0_ck;
        1:
            _4275 = f_lane1_ck;
        default:
            _4275 = _4267;
        endcase
    end
    assign _4273 = f_lane1_out & _4267;
    assign _4272 = ~ f_lane1_out;
    assign _4270 = ~ f_lane0_out;
    assign _4271 = _4270 & _4267;
    assign _4269 = f_lane0_out & _4267;
    assign _4268 = ~ f_lane0_out;
    assign _4267 = f_pout[4:4];
    assign _4266 = _663[14:12];
    always @* begin
        case (_4266)
        0:
            _4274 = _4267;
        1:
            _4274 = f_lane0_out;
        2:
            _4274 = _4268;
        3:
            _4274 = _4269;
        4:
            _4274 = _4271;
        5:
            _4274 = f_lane1_out;
        6:
            _4274 = _4272;
        default:
            _4274 = _4273;
        endcase
    end
    assign _4265 = _665[4:4];
    assign _4276 = _4265 ? _4275 : _4274;
    always @* begin
        case (_4254)
        0:
            _4263 = f_lane0_ck;
        1:
            _4263 = f_lane1_ck;
        default:
            _4263 = _4255;
        endcase
    end
    assign _4261 = f_lane1_out & _4255;
    assign _4260 = ~ f_lane1_out;
    assign _4258 = ~ f_lane0_out;
    assign _4259 = _4258 & _4255;
    assign _4257 = f_lane0_out & _4255;
    assign _4256 = ~ f_lane0_out;
    assign _4255 = f_pout[5:5];
    assign _4254 = _663[17:15];
    always @* begin
        case (_4254)
        0:
            _4262 = _4255;
        1:
            _4262 = f_lane0_out;
        2:
            _4262 = _4256;
        3:
            _4262 = _4257;
        4:
            _4262 = _4259;
        5:
            _4262 = f_lane1_out;
        6:
            _4262 = _4260;
        default:
            _4262 = _4261;
        endcase
    end
    assign _4253 = _665[5:5];
    assign _4264 = _4253 ? _4263 : _4262;
    always @* begin
        case (_4242)
        0:
            _4251 = f_lane0_ck;
        1:
            _4251 = f_lane1_ck;
        default:
            _4251 = _4243;
        endcase
    end
    assign _4249 = f_lane1_out & _4243;
    assign _4248 = ~ f_lane1_out;
    assign _4246 = ~ f_lane0_out;
    assign _4247 = _4246 & _4243;
    assign _4245 = f_lane0_out & _4243;
    assign _4244 = ~ f_lane0_out;
    assign _4243 = f_pout[6:6];
    assign _4242 = _663[20:18];
    always @* begin
        case (_4242)
        0:
            _4250 = _4243;
        1:
            _4250 = f_lane0_out;
        2:
            _4250 = _4244;
        3:
            _4250 = _4245;
        4:
            _4250 = _4247;
        5:
            _4250 = f_lane1_out;
        6:
            _4250 = _4248;
        default:
            _4250 = _4249;
        endcase
    end
    assign _4241 = _665[6:6];
    assign _4252 = _4241 ? _4251 : _4250;
    assign _6030 = _3066 & _211;
    assign _211 = host_lane1_cpha;
    assign _6028 = ~ _211;
    assign _6029 = f_strobe1 ? _6028 : _4237;
    assign _6031 = _6019 ? _6030 : _6029;
    assign _6033 = _6014 ? _1936 : _6031;
    assign _212 = _6033;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4237 <= _1936;
        else
            _4237 <= _212;
    end
    assign _214 = host_lane1_cpol;
    assign f_lane1_ck = _214 ^ _4237;
    assign _6052 = _2746 & _216;
    assign _216 = host_lane0_cpha;
    assign _6050 = ~ _216;
    assign _6051 = f_strobe0 ? _6050 : _4233;
    assign _6053 = _6041 ? _6052 : _6051;
    assign _6055 = _6036 ? _1936 : _6053;
    assign _217 = _6055;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4233 <= _1936;
        else
            _4233 <= _217;
    end
    assign _219 = host_lane0_cpol;
    assign f_lane0_ck = _219 ^ _4233;
    always @* begin
        case (_4214)
        0:
            _4239 = f_lane0_ck;
        1:
            _4239 = f_lane1_ck;
        default:
            _4239 = _4223;
        endcase
    end
    assign _4229 = f_lane1_out & _4223;
    assign _4228 = ~ f_lane1_out;
    assign _4226 = ~ f_lane0_out;
    assign _4227 = _4226 & _4223;
    assign _4225 = f_lane0_out & _4223;
    assign _4224 = ~ f_lane0_out;
    assign _4220 = ~ _4218;
    assign _4221 = _4220 & _220;
    assign _9054 = _9053[3:0];
    assign _9056 = { _9054,
                     _3687 };
    assign _9050 = _9049[5:0];
    assign _9052 = { _9050,
                     _3766 };
    assign _9046 = f_tx_sr[6:0];
    assign _9048 = { _9046,
                     _1936 };
    assign _9045 = f_w_tx_pin[0:0];
    assign _9049 = _9045 ? _9048 : f_tx_sr;
    assign _9044 = f_w_tx_pin[1:1];
    assign _9053 = _9044 ? _9052 : _9049;
    assign _9043 = f_w_tx_pin[2:2];
    assign _9057 = _9043 ? _9056 : _9053;
    assign _9058 = _9057 & _5999;
    assign _3413 = _3412[3:0];
    assign _3415 = { _3413,
                     _3687 };
    assign _3409 = _3408[5:0];
    assign _3411 = { _3409,
                     _3766 };
    assign _3405 = _3404[6:0];
    assign _3407 = { _3405,
                     _1936 };
    assign _3402 = 8'b00001111;
    assign _3401 = 8'b00000011;
    always @* begin
        case (_3399)
        0:
            _3404 = _4085;
        1:
            _3404 = _3401;
        2:
            _3404 = _3402;
        default:
            _3404 = _2175;
        endcase
    end
    assign _3394 = f_w_tx_pin[0:0];
    assign _3408 = _3394 ? _3407 : _3404;
    assign _3393 = f_w_tx_pin[1:1];
    assign _3412 = _3393 ? _3411 : _3408;
    assign _3392 = f_w_tx_pin[2:2];
    assign _3416 = _3392 ? _3415 : _3412;
    assign _3379 = ~ f_entry_now;
    assign f_a_tx_en = _3379 & _3384;
    assign _3417 = f_a_tx_en ? _3416 : _2177;
    assign _5999 = _3417 & _3427;
    assign _9041 = ~ _5999;
    assign _9034 = _3344[1:0];
    assign _9036 = _9034 == _2169;
    assign _9031 = _3344[3:2];
    assign _9033 = _9031 == _2169;
    assign _9028 = _3344[5:4];
    assign _9030 = _9028 == _2169;
    assign _9025 = _3344[7:6];
    assign _9027 = _9025 == _2169;
    assign _9022 = _3344[9:8];
    assign _9024 = _9022 == _2169;
    assign _9019 = _3344[11:10];
    assign _9021 = _9019 == _2169;
    assign _9016 = _3344[13:12];
    assign _9018 = _9016 == _2169;
    assign _9013 = _3344[15:14];
    assign _9015 = _9013 == _2169;
    assign _9037 = { _9015,
                     _9018,
                     _9021,
                     _9024,
                     _9027,
                     _9030,
                     _9033,
                     _9036 };
    assign _9008 = _3309[1:0];
    assign _9010 = _9008 == _2169;
    assign _9005 = _3309[3:2];
    assign _9007 = _9005 == _2169;
    assign _9002 = _3309[5:4];
    assign _9004 = _9002 == _2169;
    assign _8999 = _3309[7:6];
    assign _9001 = _8999 == _2169;
    assign _8996 = _3309[9:8];
    assign _8998 = _8996 == _2169;
    assign _8993 = _3309[11:10];
    assign _8995 = _8993 == _2169;
    assign _8990 = _3309[13:12];
    assign _8992 = _8990 == _2169;
    assign _8987 = _3309[15:14];
    assign _8989 = _8987 == _2169;
    assign _9011 = { _8989,
                     _8992,
                     _8995,
                     _8998,
                     _9001,
                     _9004,
                     _9007,
                     _9010 };
    assign _8983 = _3275[1:0];
    assign _8985 = _8983 == _2169;
    assign _8980 = _3275[3:2];
    assign _8982 = _8980 == _2169;
    assign _8977 = _3275[5:4];
    assign _8979 = _8977 == _2169;
    assign _8974 = _3275[7:6];
    assign _8976 = _8974 == _2169;
    assign _8971 = _3275[9:8];
    assign _8973 = _8971 == _2169;
    assign _8968 = _3275[11:10];
    assign _8970 = _8968 == _2169;
    assign _8965 = _3275[13:12];
    assign _8967 = _8965 == _2169;
    assign _8962 = _3275[15:14];
    assign _8964 = _8962 == _2169;
    assign _8986 = { _8964,
                     _8967,
                     _8970,
                     _8973,
                     _8976,
                     _8979,
                     _8982,
                     _8985 };
    assign _8958 = _3241[1:0];
    assign _8960 = _8958 == _2169;
    assign _8955 = _3241[3:2];
    assign _8957 = _8955 == _2169;
    assign _8952 = _3241[5:4];
    assign _8954 = _8952 == _2169;
    assign _8949 = _3241[7:6];
    assign _8951 = _8949 == _2169;
    assign _8946 = _3241[9:8];
    assign _8948 = _8946 == _2169;
    assign _8943 = _3241[11:10];
    assign _8945 = _8943 == _2169;
    assign _8940 = _3241[13:12];
    assign _8942 = _8940 == _2169;
    assign _8937 = _3241[15:14];
    assign _8939 = _8937 == _2169;
    assign _8961 = { _8939,
                     _8942,
                     _8945,
                     _8948,
                     _8951,
                     _8954,
                     _8957,
                     _8960 };
    assign _8933 = _3207[1:0];
    assign _8935 = _8933 == _2169;
    assign _8930 = _3207[3:2];
    assign _8932 = _8930 == _2169;
    assign _8927 = _3207[5:4];
    assign _8929 = _8927 == _2169;
    assign _8924 = _3207[7:6];
    assign _8926 = _8924 == _2169;
    assign _8921 = _3207[9:8];
    assign _8923 = _8921 == _2169;
    assign _8918 = _3207[11:10];
    assign _8920 = _8918 == _2169;
    assign _8915 = _3207[13:12];
    assign _8917 = _8915 == _2169;
    assign _8912 = _3207[15:14];
    assign _8914 = _8912 == _2169;
    assign _8936 = { _8914,
                     _8917,
                     _8920,
                     _8923,
                     _8926,
                     _8929,
                     _8932,
                     _8935 };
    always @* begin
        case (f_winner)
        0:
            _9012 = _8936;
        1:
            _9012 = _8961;
        2:
            _9012 = _8986;
        default:
            _9012 = _9011;
        endcase
    end
    assign _9038 = f_entry_now ? _9037 : _9012;
    assign _9039 = _9038 & f_a_mask;
    assign _3422 = { f_slot,
                     f_slot };
    assign _3423 = { _3422,
                     _3422 };
    assign _3424 = { _3423,
                     _3423 };
    assign _3425 = _661 ^ _3424;
    assign _3419 = { _659,
                     _659 };
    assign _3420 = { _3419,
                     _3419 };
    assign _3421 = { _3420,
                     _3420 };
    assign _3426 = _3421 & _3425;
    assign _3427 = ~ _3426;
    assign _3373 = _3344[1:0];
    assign _3375 = _3373 == _3766;
    assign _3376 = ~ _3375;
    assign _3369 = _3344[3:2];
    assign _3371 = _3369 == _3766;
    assign _3372 = ~ _3371;
    assign _3365 = _3344[5:4];
    assign _3367 = _3365 == _3766;
    assign _3368 = ~ _3367;
    assign _3361 = _3344[7:6];
    assign _3363 = _3361 == _3766;
    assign _3364 = ~ _3363;
    assign _3357 = _3344[9:8];
    assign _3359 = _3357 == _3766;
    assign _3360 = ~ _3359;
    assign _3353 = _3344[11:10];
    assign _3355 = _3353 == _3766;
    assign _3356 = ~ _3355;
    assign _3349 = _3344[13:12];
    assign _3351 = _3349 == _3766;
    assign _3352 = ~ _3351;
    assign _3344 = f_rec[15:0];
    assign _3345 = _3344[15:14];
    assign _3347 = _3345 == _3766;
    assign _3348 = ~ _3347;
    assign _3377 = { _3348,
                     _3352,
                     _3356,
                     _3360,
                     _3364,
                     _3368,
                     _3372,
                     _3376 };
    assign _3338 = _3309[1:0];
    assign _3340 = _3338 == _3766;
    assign _3341 = ~ _3340;
    assign _3334 = _3309[3:2];
    assign _3336 = _3334 == _3766;
    assign _3337 = ~ _3336;
    assign _3330 = _3309[5:4];
    assign _3332 = _3330 == _3766;
    assign _3333 = ~ _3332;
    assign _3326 = _3309[7:6];
    assign _3328 = _3326 == _3766;
    assign _3329 = ~ _3328;
    assign _3322 = _3309[9:8];
    assign _3324 = _3322 == _3766;
    assign _3325 = ~ _3324;
    assign _3318 = _3309[11:10];
    assign _3320 = _3318 == _3766;
    assign _3321 = ~ _3320;
    assign _3314 = _3309[13:12];
    assign _3316 = _3314 == _3766;
    assign _3317 = ~ _3316;
    assign _3309 = _1390[77:62];
    assign _3310 = _3309[15:14];
    assign _3312 = _3310 == _3766;
    assign _3313 = ~ _3312;
    assign _3342 = { _3313,
                     _3317,
                     _3321,
                     _3325,
                     _3329,
                     _3333,
                     _3337,
                     _3341 };
    assign _3304 = _3275[1:0];
    assign _3306 = _3304 == _3766;
    assign _3307 = ~ _3306;
    assign _3300 = _3275[3:2];
    assign _3302 = _3300 == _3766;
    assign _3303 = ~ _3302;
    assign _3296 = _3275[5:4];
    assign _3298 = _3296 == _3766;
    assign _3299 = ~ _3298;
    assign _3292 = _3275[7:6];
    assign _3294 = _3292 == _3766;
    assign _3295 = ~ _3294;
    assign _3288 = _3275[9:8];
    assign _3290 = _3288 == _3766;
    assign _3291 = ~ _3290;
    assign _3284 = _3275[11:10];
    assign _3286 = _3284 == _3766;
    assign _3287 = ~ _3286;
    assign _3280 = _3275[13:12];
    assign _3282 = _3280 == _3766;
    assign _3283 = ~ _3282;
    assign _3275 = _1378[77:62];
    assign _3276 = _3275[15:14];
    assign _3278 = _3276 == _3766;
    assign _3279 = ~ _3278;
    assign _3308 = { _3279,
                     _3283,
                     _3287,
                     _3291,
                     _3295,
                     _3299,
                     _3303,
                     _3307 };
    assign _3270 = _3241[1:0];
    assign _3272 = _3270 == _3766;
    assign _3273 = ~ _3272;
    assign _3266 = _3241[3:2];
    assign _3268 = _3266 == _3766;
    assign _3269 = ~ _3268;
    assign _3262 = _3241[5:4];
    assign _3264 = _3262 == _3766;
    assign _3265 = ~ _3264;
    assign _3258 = _3241[7:6];
    assign _3260 = _3258 == _3766;
    assign _3261 = ~ _3260;
    assign _3254 = _3241[9:8];
    assign _3256 = _3254 == _3766;
    assign _3257 = ~ _3256;
    assign _3250 = _3241[11:10];
    assign _3252 = _3250 == _3766;
    assign _3253 = ~ _3252;
    assign _3246 = _3241[13:12];
    assign _3248 = _3246 == _3766;
    assign _3249 = ~ _3248;
    assign _3241 = _1369[77:62];
    assign _3242 = _3241[15:14];
    assign _3244 = _3242 == _3766;
    assign _3245 = ~ _3244;
    assign _3274 = { _3245,
                     _3249,
                     _3253,
                     _3257,
                     _3261,
                     _3265,
                     _3269,
                     _3273 };
    assign _3236 = _3207[1:0];
    assign _3238 = _3236 == _3766;
    assign _3239 = ~ _3238;
    assign _3232 = _3207[3:2];
    assign _3234 = _3232 == _3766;
    assign _3235 = ~ _3234;
    assign _3228 = _3207[5:4];
    assign _3230 = _3228 == _3766;
    assign _3231 = ~ _3230;
    assign _3224 = _3207[7:6];
    assign _3226 = _3224 == _3766;
    assign _3227 = ~ _3226;
    assign _3220 = _3207[9:8];
    assign _3222 = _3220 == _3766;
    assign _3223 = ~ _3222;
    assign _3216 = _3207[11:10];
    assign _3218 = _3216 == _3766;
    assign _3219 = ~ _3218;
    assign _3212 = _3207[13:12];
    assign _3214 = _3212 == _3766;
    assign _3215 = ~ _3214;
    assign _3207 = _734[77:62];
    assign _3208 = _3207[15:14];
    assign _3210 = _3208 == _3766;
    assign _3211 = ~ _3210;
    assign _3240 = { _3211,
                     _3215,
                     _3219,
                     _3223,
                     _3227,
                     _3231,
                     _3235,
                     _3239 };
    always @* begin
        case (f_winner)
        0:
            _3343 = _3240;
        1:
            _3343 = _3274;
        2:
            _3343 = _3308;
        default:
            _3343 = _3342;
        endcase
    end
    assign _3378 = f_entry_now ? _3377 : _3343;
    assign f_a_mask = _3378 & _3427;
    assign _8910 = ~ f_a_mask;
    assign _8911 = _221 & _8910;
    assign _9040 = _8911 | _9039;
    assign _9042 = _9040 & _9041;
    assign _9059 = _9042 | _9058;
    assign _6058 = ~ f_slot;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6059 <= _2177;
        else
            if (_6058)
                _6059 <= _656;
    end
    assign _220 = _6059;
    assign _6060 = f_slot ? _657 : _220;
    assign _221 = _6060;
    assign _3204 = _253 == _3766;
    assign f_drive = _3204 | _1302;
    assign _5746 = f_act_en & f_drive;
    assign _9060 = _5746 ? _9059 : _221;
    assign _3812 = _3811 & _659;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3815 <= _1936;
        else
            _3815 <= _3812;
    end
    assign _3816 = f_slot & _3815;
    assign _3806 = _3805 & f_slot;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3809 <= _1936;
        else
            _3809 <= _3806;
    end
    assign _223 = host_cover_en;
    assign _225 = host_trace_en;
    assign _3803 = _225 & _223;
    assign _3804 = ~ _3803;
    assign _3795 = { gnd,
                     _2145 };
    assign _3794 = { gnd,
                     _2137 };
    assign _3796 = _3794 + _3795;
    assign _3797 = _2292 < _3796;
    assign _3798 = ~ _3797;
    assign _6061 = _494 & _680;
    assign _6062 = _6061 ? _229 : _2137;
    assign _226 = _6062;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2137 <= _2164;
        else
            _2137 <= _226;
    end
    assign _3791 = _2137 < _2142;
    assign _3792 = ~ _3791;
    assign _3788 = { gnd,
                     _623 };
    assign _3789 = _3788 < _2145;
    assign _2143 = 7'b1000000;
    assign _6067 = _2143 < _229;
    assign _6065 = _229 == _2164;
    assign _6068 = _6065 | _6067;
    assign _6070 = _6068 ? _2143 : _229;
    assign _6063 = _492 & _680;
    assign _6071 = _6063 ? _6070 : _2145;
    assign _227 = _6071;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2145 <= _2143;
        else
            _2145 <= _227;
    end
    assign _3786 = { gnd,
                     _619 };
    assign _3787 = _3786 < _2145;
    assign _3790 = _3787 & _3789;
    assign _3793 = _3790 & _3792;
    assign _3799 = _3793 & _3798;
    assign _3785 = ~ _659;
    assign _3800 = _3785 | _3799;
    assign _3781 = { gnd,
                     _2142 };
    assign _3782 = _2292 < _3781;
    assign _3783 = ~ _3782;
    assign _3778 = { gnd,
                     _625 };
    assign _3779 = _3778 < _2142;
    assign _6076 = _2143 < _229;
    assign _229 = host_main_locs;
    assign _6074 = _229 == _2164;
    assign _6077 = _6074 | _6076;
    assign _6079 = _6077 ? _2143 : _229;
    assign _6072 = _496 & _680;
    assign _6080 = _6072 ? _6079 : _2142;
    assign _230 = _6080;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2142 <= _2143;
        else
            _2142 <= _230;
    end
    assign _3776 = { gnd,
                     _621 };
    assign _3777 = _3776 < _2142;
    assign _3780 = _3777 & _3779;
    assign _3784 = _3780 & _3783;
    assign _3801 = _3784 & _3800;
    assign _232 = host_crc_expect;
    assign _8901 = 32'b11111111111111111111111111111111;
    assign _6192 = 32'b11101101101110001000001100100000;
    assign _6190 = _6184[31:1];
    assign _6191 = { _1936,
                     _6190 };
    assign _6193 = _6191 ^ _6192;
    assign _6187 = _6184[31:1];
    assign _6188 = { _1936,
                     _6187 };
    assign _6180 = _6174[31:1];
    assign _6181 = { _1936,
                     _6180 };
    assign _6183 = _6181 ^ _6192;
    assign _6177 = _6174[31:1];
    assign _6178 = { _1936,
                     _6177 };
    assign _6170 = _6164[31:1];
    assign _6171 = { _1936,
                     _6170 };
    assign _6173 = _6171 ^ _6192;
    assign _6167 = _6164[31:1];
    assign _6168 = { _1936,
                     _6167 };
    assign _6160 = _6154[31:1];
    assign _6161 = { _1936,
                     _6160 };
    assign _6163 = _6161 ^ _6192;
    assign _6157 = _6154[31:1];
    assign _6158 = { _1936,
                     _6157 };
    assign _6150 = _6144[31:1];
    assign _6151 = { _1936,
                     _6150 };
    assign _6153 = _6151 ^ _6192;
    assign _6147 = _6144[31:1];
    assign _6148 = { _1936,
                     _6147 };
    assign _6140 = _6134[31:1];
    assign _6141 = { _1936,
                     _6140 };
    assign _6143 = _6141 ^ _6192;
    assign _6137 = _6134[31:1];
    assign _6138 = { _1936,
                     _6137 };
    assign _6130 = _6124[31:1];
    assign _6131 = { _1936,
                     _6130 };
    assign _6133 = _6131 ^ _6192;
    assign _6127 = _6124[31:1];
    assign _6128 = { _1936,
                     _6127 };
    assign _6120 = _6114[31:1];
    assign _6121 = { _1936,
                     _6120 };
    assign _6123 = _6121 ^ _6192;
    assign _6117 = _6114[31:1];
    assign _6118 = { _1936,
                     _6117 };
    assign _6111 = _604[127:120];
    assign _6110 = _604[119:112];
    assign _6109 = _604[111:104];
    assign _6108 = _604[103:96];
    assign _6107 = _604[95:88];
    assign _6106 = _604[87:80];
    assign _6105 = _604[79:72];
    assign _6104 = _604[71:64];
    assign _6103 = _604[63:56];
    assign _6102 = _604[55:48];
    assign _6101 = _604[47:40];
    assign _6100 = _604[39:32];
    assign _6099 = _604[31:24];
    assign _6098 = _604[23:16];
    assign _6097 = _604[15:8];
    assign _6096 = _604[7:0];
    assign _6093 = f_sw_cnt[3:0];
    assign _6095 = _6093 - _3828;
    always @* begin
        case (_6095)
        0:
            _6112 = _6096;
        1:
            _6112 = _6097;
        2:
            _6112 = _6098;
        3:
            _6112 = _6099;
        4:
            _6112 = _6100;
        5:
            _6112 = _6101;
        6:
            _6112 = _6102;
        7:
            _6112 = _6103;
        8:
            _6112 = _6104;
        9:
            _6112 = _6105;
        10:
            _6112 = _6106;
        11:
            _6112 = _6107;
        12:
            _6112 = _6108;
        13:
            _6112 = _6109;
        14:
            _6112 = _6110;
        default:
            _6112 = _6111;
        endcase
    end
    assign _6113 = { _718,
                     _6112 };
    assign _6090 = f_sw_cnt == _1951;
    assign _6091 = ~ _6090;
    assign _6195 = _6091 ? _6194 : _6088;
    assign _6088 = _6083 ? _8901 : _6086;
    assign _6196 = f_sweeping ? _6195 : _6088;
    assign _233 = _6196;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6086 <= _8901;
        else
            _6086 <= _233;
    end
    assign _6114 = _6086 ^ _6113;
    assign _6115 = _6114[0:0];
    assign _6124 = _6115 ? _6123 : _6118;
    assign _6125 = _6124[0:0];
    assign _6134 = _6125 ? _6133 : _6128;
    assign _6135 = _6134[0:0];
    assign _6144 = _6135 ? _6143 : _6138;
    assign _6145 = _6144[0:0];
    assign _6154 = _6145 ? _6153 : _6148;
    assign _6155 = _6154[0:0];
    assign _6164 = _6155 ? _6163 : _6158;
    assign _6165 = _6164[0:0];
    assign _6174 = _6165 ? _6173 : _6168;
    assign _6175 = _6174[0:0];
    assign _6184 = _6175 ? _6183 : _6178;
    assign _6185 = _6184[0:0];
    assign _6194 = _6185 ? _6193 : _6188;
    assign _8902 = _6194 ^ _8901;
    assign f_sw_match = _8902 == _232;
    assign _8904 = f_sw_last ? f_sw_match : _8900;
    assign _8906 = _8888 ? _1936 : _8904;
    assign _8895 = f_store_we | _236;
    assign _8896 = _8895 | f_spec_we;
    assign _8898 = _8896 ? _1936 : f_image_valid;
    assign _8900 = _6083 ? _1936 : _8898;
    assign _6199 = 13'b0000000000001;
    assign _6200 = f_sw_cnt + _6199;
    assign _6198 = _6083 ? _1951 : f_sw_cnt;
    assign _6201 = f_sweeping ? _6200 : _6198;
    assign _234 = _6201;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_sw_cnt <= _1951;
        else
            f_sw_cnt <= _234;
    end
    assign f_sw_last = f_sw_cnt == _2294;
    assign _8891 = f_sw_last ? _1936 : _8884;
    assign _236 = host_crc_expect_we;
    assign _8885 = _650 | _503;
    assign _8886 = _8885 | _236;
    assign _8887 = _8886 | f_spec_we;
    assign _8888 = f_sweeping & _8887;
    assign _8893 = _8888 ? _1936 : _8891;
    assign _6082 = ~ f_sweeping;
    assign _678 = _676 == _3766;
    assign _673 = ~ _659;
    assign _679 = _673 | _678;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8881 <= _3766;
        else
            _8881 <= _676;
    end
    assign _8873 = f_entry_now ? _2169 : _644;
    assign _8869 = _6226 ? _2168 : _644;
    assign _8860 = f_policy == _3580;
    assign _8862 = _8860 ? _3766 : _644;
    assign _8859 = f_policy == _2169;
    assign _8864 = _8859 ? _2168 : _8862;
    assign _8858 = f_policy == _3766;
    assign _8866 = _8858 ? _3766 : _8864;
    assign _8867 = f_viol_now ? _8866 : _644;
    assign _8870 = _2127 ? _8869 : _8867;
    assign _8855 = _644 == _3580;
    assign _8857 = _8855 ? _3766 : _644;
    assign _8853 = _644 == _2169;
    assign _8871 = _8853 ? _8870 : _8857;
    assign _8852 = _644 == _2168;
    assign _8874 = _8852 ? _8873 : _8871;
    assign _8848 = f_policy == _2169;
    assign _8846 = f_policy == _2168;
    assign _8849 = _8846 | _8848;
    assign _8850 = ~ _8849;
    assign _2121 = _2120 == _629;
    assign _2122 = ~ _2121;
    assign _2119 = f_chgmask3 == _2177;
    assign _2123 = _2119 | _2122;
    assign _2114 = ~ f_chgmask3;
    assign _2113 = f_changed & f_watch;
    assign _2115 = _2113 & _2114;
    assign _2117 = _2115 == _2177;
    assign _2124 = _2117 & _2123;
    assign _2112 = ~ f_late;
    assign _2125 = _2112 | _2124;
    assign _2107 = f_chgmask3 & f_multi_eff;
    assign _2109 = _2107 == _2177;
    assign _2100 = _2053 == _1931;
    assign _2095 = 16'b0000000000000000;
    assign _2096 = _2053 == _2095;
    assign _2097 = _2096 & _2078;
    assign _2094 = _1984 == _2042;
    assign _2098 = _2094 | _2097;
    assign _2101 = _1983 ? _2100 : _2098;
    assign _2093 = _1341 == _3687;
    assign _2102 = _2093 | _2101;
    assign _2090 = _2053 == _1931;
    assign _2086 = _2053 == _2095;
    assign _2087 = _2086 & _2078;
    assign _2084 = _1984 == _2042;
    assign _2088 = _2084 | _2087;
    assign _2091 = _1983 ? _2090 : _2088;
    assign _2082 = _2017 == _1931;
    assign _2077 = { _1951,
                     f_adjage3 };
    assign _2078 = _1981 < _2077;
    assign _2075 = _2017 == _2095;
    assign _2079 = _2075 & _2078;
    assign _2073 = _1984 == _2010;
    assign _2080 = _2073 | _2079;
    assign _2083 = _1983 ? _2082 : _2080;
    assign _2072 = f_slot ? _243 : _245;
    always @* begin
        case (_2072)
        0:
            _2103 = vdd;
        1:
            _2103 = _2083;
        2:
            _2103 = _2091;
        default:
            _2103 = _2102;
        endcase
    end
    assign _2070 = _2053 == _1931;
    assign _2068 = ~ _1302;
    assign _2071 = _2068 | _2070;
    assign _2104 = _2071 | _2103;
    assign _2061 = _1390[61:61];
    assign _2060 = _2058 == _3687;
    assign _2062 = _2060 & _2061;
    assign _2063 = _2062 & f_tx_last;
    assign _2064 = ~ _2063;
    assign _2058 = _1390[60:57];
    always @* begin
        case (_2058)
        0:
            _2065 = _2064;
        1:
            _2065 = _1143;
        2:
            _2065 = _1144;
        3:
            _2065 = _1145;
        4:
            _2065 = _1157;
        5:
            _2065 = _1164;
        6:
            _2065 = f_flag6;
        7:
            _2065 = f_match_a;
        8:
            _2065 = _1215;
        9:
            _2065 = _1223;
        10:
            _2065 = _1231;
        11:
            _2065 = _1239;
        12:
            _2065 = _1249;
        13:
            _2065 = f_flag13;
        14:
            _2065 = _1284;
        default:
            _2065 = f_flag15;
        endcase
    end
    assign _2066 = _2065 ^ _2061;
    assign _2050 = { _2046,
                     gnd };
    assign _2049 = { gnd,
                     _2046 };
    assign _2051 = _2013 ? _2050 : _2049;
    assign _2047 = 15'b111111111111111;
    assign _2046 = _1390[37:23];
    assign _2048 = _2046 == _2047;
    assign _2053 = _2048 ? _1931 : _2051;
    assign _2055 = _2053 == _1931;
    assign _2040 = 17'b00000000000000000;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2041 <= _2040;
        else
            _2041 <= _2038;
    end
    assign _2030 = { _2026,
                     gnd };
    assign _2029 = { gnd,
                     _2026 };
    assign _2031 = _1990 ? _2030 : _2029;
    assign _2025 = _787[65:51];
    assign _2024 = _639[65:51];
    assign _2022 = f_beat == _3705;
    assign _2023 = _779 & _2022;
    assign _2026 = _2023 ? _2025 : _2024;
    assign _2028 = _2026 == _2047;
    assign _2033 = _2028 ? _1931 : _2031;
    assign _2034 = { gnd,
                     _2033 };
    assign _2035 = _2034 + _2002;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2038 <= _2040;
        else
            _2038 <= _2035;
    end
    assign _2042 = _659 ? _2041 : _2038;
    assign _2043 = _2042 < _1984;
    assign _2044 = ~ _2043;
    assign _2016 = { _2014,
                     gnd };
    assign _2014 = _1390[22:8];
    assign _2015 = { gnd,
                     _2014 };
    assign _2013 = _1390[38:38];
    assign _2017 = _2013 ? _2016 : _2015;
    assign _2019 = _2017 == _2095;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2009 <= _2040;
        else
            _2009 <= _2006;
    end
    assign _2001 = 14'b00000000000000;
    assign _2002 = { _2001,
                     _1907 };
    assign _1998 = { _1996,
                     gnd };
    assign _1995 = _787[50:36];
    assign _1994 = _639[50:36];
    assign _1992 = f_beat == _3705;
    assign _1993 = _779 & _1992;
    assign _1996 = _1993 ? _1995 : _1994;
    assign _1997 = { gnd,
                     _1996 };
    assign _1989 = _787[66:66];
    assign _1988 = _639[66:66];
    assign _1986 = f_beat == _3705;
    assign _1987 = _779 & _1986;
    assign _1990 = _1987 ? _1989 : _1988;
    assign _1999 = _1990 ? _1998 : _1997;
    assign _2000 = { gnd,
                     _1999 };
    assign _2003 = _2000 + _2002;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2006 <= _2040;
        else
            _2006 <= _2003;
    end
    assign _2010 = _659 ? _2009 : _2006;
    assign _1984 = { gnd,
                     _1981 };
    assign _2011 = _1984 < _2010;
    assign _2012 = ~ _2011;
    assign _2020 = _2012 | _2019;
    assign _2045 = _2020 & _2044;
    assign _1922 = _1390[56:55];
    always @* begin
        case (_1922)
        0:
            _1981 = f_clk0;
        1:
            _1981 = _614;
        2:
            _1981 = _582;
        default:
            _1981 = _582;
        endcase
    end
    assign _1983 = _1981 == _1931;
    assign _2056 = _1983 ? _2055 : _2045;
    assign _1975 = f_changed_all & f_chgmask3;
    assign _1977 = _1975 == _2177;
    assign _1978 = ~ _1977;
    assign _1974 = f_chgmask3 == _2177;
    assign _1979 = _1974 | _1978;
    assign _1968 = _1390[46:39];
    assign _1966 = _1390[54:47];
    assign _1967 = f_pins_s ^ _1966;
    assign _1969 = _1967 & _1968;
    assign _1971 = _1969 == _2177;
    assign _1972 = f_valid3 & _1971;
    assign _1980 = _1972 & _1979;
    assign _2057 = _1980 & _2056;
    assign _2067 = _2057 & _2066;
    assign _2105 = _2067 & _2104;
    assign _2106 = f_in_eval & _2105;
    assign _2110 = _2106 & _2109;
    assign _2111 = _2110 & _1414;
    assign f_fire3 = _2111 & _2125;
    assign _1425 = _1424 == _629;
    assign _1426 = ~ _1425;
    assign _1423 = f_chgmask0 == _2177;
    assign _1427 = _1423 | _1426;
    assign _1418 = ~ f_chgmask0;
    assign _1417 = f_changed & f_watch;
    assign _1419 = _1417 & _1418;
    assign _1421 = _1419 == _2177;
    assign _1428 = _1421 & _1427;
    assign _1416 = ~ f_late;
    assign _1429 = _1416 | _1428;
    assign _1359 = f_chgmask0 & f_multi_eff;
    assign _1361 = _1359 == _2177;
    assign _1350 = _1130 == _1931;
    assign _1346 = _1130 == _2095;
    assign _1347 = _1346 & _1320;
    assign _1344 = _771 == _1119;
    assign _1348 = _1344 | _1347;
    assign _1351 = _769 ? _1350 : _1348;
    assign _1343 = _1341 == _3687;
    assign _1352 = _1343 | _1351;
    assign _1332 = _1130 == _1931;
    assign _1328 = _1130 == _2095;
    assign _1329 = _1328 & _1320;
    assign _1326 = _771 == _1119;
    assign _1330 = _1326 | _1329;
    assign _1333 = _769 ? _1332 : _1330;
    assign _1324 = _1094 == _1931;
    assign _1319 = { _1951,
                     f_adjage0 };
    assign _1320 = _767 < _1319;
    assign _1310 = _1094 == _2095;
    assign _1321 = _1310 & _1320;
    assign _1308 = _771 == _1087;
    assign _1322 = _1308 | _1321;
    assign _1325 = _769 ? _1324 : _1322;
    assign _1307 = f_slot ? _243 : _245;
    always @* begin
        case (_1307)
        0:
            _1353 = vdd;
        1:
            _1353 = _1325;
        2:
            _1353 = _1333;
        default:
            _1353 = _1352;
        endcase
    end
    assign _1305 = _1130 == _1931;
    assign _1303 = ~ _1302;
    assign _1306 = _1303 | _1305;
    assign _1354 = _1306 | _1353;
    assign _1138 = _734[61:61];
    assign _1137 = _1135 == _3687;
    assign _1139 = _1137 & _1138;
    assign _1140 = _1139 & f_tx_last;
    assign _1141 = ~ _1140;
    assign _1135 = _734[60:57];
    always @* begin
        case (_1135)
        0:
            _1298 = _1141;
        1:
            _1298 = _1143;
        2:
            _1298 = _1144;
        3:
            _1298 = _1145;
        4:
            _1298 = _1157;
        5:
            _1298 = _1164;
        6:
            _1298 = f_flag6;
        7:
            _1298 = f_match_a;
        8:
            _1298 = _1215;
        9:
            _1298 = _1223;
        10:
            _1298 = _1231;
        11:
            _1298 = _1239;
        12:
            _1298 = _1249;
        13:
            _1298 = f_flag13;
        14:
            _1298 = _1284;
        default:
            _1298 = f_flag15;
        endcase
    end
    assign _1299 = _1298 ^ _1138;
    assign _1127 = { _1123,
                     gnd };
    assign _1126 = { gnd,
                     _1123 };
    assign _1128 = _1090 ? _1127 : _1126;
    assign _1123 = _734[37:23];
    assign _1125 = _1123 == _2047;
    assign _1130 = _1125 ? _1931 : _1128;
    assign _1132 = _1130 == _1931;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1118 <= _2040;
        else
            _1118 <= _1115;
    end
    assign _1107 = { _1103,
                     gnd };
    assign _1106 = { gnd,
                     _1103 };
    assign _1108 = _789 ? _1107 : _1106;
    assign _1102 = _787[93:79];
    assign _1101 = _606[93:79];
    assign _1099 = f_beat == _3714;
    assign _1100 = _779 & _1099;
    assign _1103 = _1100 ? _1102 : _1101;
    assign _1105 = _1103 == _2047;
    assign _1110 = _1105 ? _1931 : _1108;
    assign _1111 = { gnd,
                     _1110 };
    assign _1112 = _1111 + _1079;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1115 <= _2040;
        else
            _1115 <= _1112;
    end
    assign _1119 = _659 ? _1118 : _1115;
    assign _1120 = _1119 < _771;
    assign _1121 = ~ _1120;
    assign _1093 = { _1091,
                     gnd };
    assign _1091 = _734[22:8];
    assign _1092 = { gnd,
                     _1091 };
    assign _1090 = _734[38:38];
    assign _1094 = _1090 ? _1093 : _1092;
    assign _1096 = _1094 == _2095;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1086 <= _2040;
        else
            _1086 <= _1083;
    end
    assign _1079 = { _2001,
                     _1078 };
    assign _797 = { _795,
                    gnd };
    assign _794 = _787[78:64];
    assign _793 = _606[78:64];
    assign _791 = f_beat == _3714;
    assign _792 = _779 & _791;
    assign _795 = _792 ? _794 : _793;
    assign _796 = { gnd,
                    _795 };
    assign _788 = _787[94:94];
    assign _783 = _606[94:94];
    assign _781 = f_beat == _3714;
    assign _782 = _779 & _781;
    assign _789 = _782 ? _788 : _783;
    assign _798 = _789 ? _797 : _796;
    assign _799 = { gnd,
                    _798 };
    assign _1080 = _799 + _1079;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1083 <= _2040;
        else
            _1083 <= _1080;
    end
    assign _1087 = _659 ? _1086 : _1083;
    assign _771 = { gnd,
                    _767 };
    assign _1088 = _771 < _1087;
    assign _1089 = ~ _1088;
    assign _1097 = _1089 | _1096;
    assign _1122 = _1097 & _1121;
    assign _766 = _734[56:55];
    always @* begin
        case (_766)
        0:
            _767 = f_clk0;
        1:
            _767 = _614;
        2:
            _767 = _582;
        default:
            _767 = _582;
        endcase
    end
    assign _769 = _767 == _1931;
    assign _1133 = _769 ? _1132 : _1122;
    assign _760 = f_changed_all & f_chgmask0;
    assign _762 = _760 == _2177;
    assign _763 = ~ _762;
    assign _748 = f_chgmask0 == _2177;
    assign _764 = _748 | _763;
    assign _741 = _734[46:39];
    assign _739 = _734[54:47];
    assign _740 = f_pins_s ^ _739;
    assign _742 = _740 & _741;
    assign _744 = _742 == _2177;
    assign _736 = 6'b000000;
    assign _8839 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8840 <= _8839;
        else
            _8840 <= _3747;
    end
    assign _8836 = _8832 ? _787 : _639;
    assign _8832 = f_beat == _3705;
    assign _8833 = _8832 ? _787 : _639;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8827 <= _1944;
        else
            _8827 <= _8824;
    end
    assign _8818 = f_beat + _3714;
    assign _8814 = _6226 ? _1944 : _8808;
    assign _8809 = f_policy == _2169;
    assign _8811 = _8809 ? _1944 : _8808;
    assign _8807 = f_beat + _3714;
    assign _8808 = f_late ? _8807 : f_beat;
    assign _4405 = f_changed_all & f_watch;
    assign _4407 = _4405 == _2177;
    assign _4408 = ~ _4407;
    assign _4403 = ~ _2127;
    assign _4401 = ~ f_late;
    assign _4402 = f_in_eval & _4401;
    assign _4404 = _4402 & _4403;
    assign f_unexp_now = _4404 & _4408;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6216 <= _1936;
        else
            _6216 <= _6213;
    end
    assign _6205 = ~ f_amb_now;
    assign _6206 = _4400 & _6205;
    assign _6208 = _6206 ? _3725 : _6204;
    assign _6209 = _2127 ? _6204 : _6208;
    assign _6204 = f_act_en ? _1936 : _238;
    assign _6202 = _644 == _2169;
    assign _6210 = _6202 ? _6209 : _6204;
    assign _237 = _6210;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6213 <= _1936;
        else
            _6213 <= _237;
    end
    assign _6217 = _659 ? _6216 : _6213;
    assign _238 = _6217;
    assign _4399 = ~ _238;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8802 <= _2095;
        else
            _8802 <= _8799;
    end
    assign _8793 = { _1951,
                     _8514 };
    assign _8789 = f_pre_fix & f_tick;
    assign _8788 = 15'b000000000000000;
    assign _8790 = { _8788,
                     _8789 };
    assign _8785 = 16'b0000000000000001;
    assign _8786 = f_clk0 + _8785;
    assign _8782 = f_clk0 == _1931;
    assign _8783 = ~ _8782;
    assign _8784 = f_tick & _8783;
    assign _8787 = _8784 ? _8786 : f_clk0;
    assign _8779 = f_ent_rst[0:0];
    assign _8780 = f_pre_fix & _8779;
    assign _8791 = _8780 ? _8790 : _8787;
    assign _8494 = f_rec[18:16];
    assign _8492 = _1390[84:82];
    assign _8491 = _1378[84:82];
    assign _8490 = _1369[84:82];
    assign _8489 = _734[84:82];
    assign _1851 = _1850 == _629;
    assign _1852 = ~ _1851;
    assign _1849 = f_chgmask2 == _2177;
    assign _1853 = _1849 | _1852;
    assign _1844 = ~ f_chgmask2;
    assign _1843 = f_changed & f_watch;
    assign _1845 = _1843 & _1844;
    assign _1847 = _1845 == _2177;
    assign _1854 = _1847 & _1853;
    assign _1842 = ~ f_late;
    assign _1855 = _1842 | _1854;
    assign _1837 = f_chgmask2 & f_multi_eff;
    assign _1839 = _1837 == _2177;
    assign _1830 = _1776 == _1931;
    assign _1826 = _1776 == _2095;
    assign _1827 = _1826 & _1808;
    assign _1824 = _1663 == _1765;
    assign _1828 = _1824 | _1827;
    assign _1831 = _1662 ? _1830 : _1828;
    assign _1823 = _1341 == _3687;
    assign _1832 = _1823 | _1831;
    assign _1820 = _1776 == _1931;
    assign _1816 = _1776 == _2095;
    assign _1817 = _1816 & _1808;
    assign _1814 = _1663 == _1765;
    assign _1818 = _1814 | _1817;
    assign _1821 = _1662 ? _1820 : _1818;
    assign _1812 = _1740 == _1931;
    assign _1807 = { _1951,
                     f_adjage2 };
    assign _1808 = _1660 < _1807;
    assign _1798 = _1740 == _2095;
    assign _1809 = _1798 & _1808;
    assign _1796 = _1663 == _1733;
    assign _1810 = _1796 | _1809;
    assign _1813 = _1662 ? _1812 : _1810;
    assign _1795 = f_slot ? _243 : _245;
    always @* begin
        case (_1795)
        0:
            _1833 = vdd;
        1:
            _1833 = _1813;
        2:
            _1833 = _1821;
        default:
            _1833 = _1832;
        endcase
    end
    assign _1793 = _1776 == _1931;
    assign _1791 = ~ _1302;
    assign _1794 = _1791 | _1793;
    assign _1834 = _1794 | _1833;
    assign _1784 = _1378[61:61];
    assign _1783 = _1781 == _3687;
    assign _1785 = _1783 & _1784;
    assign _1786 = _1785 & f_tx_last;
    assign _1787 = ~ _1786;
    assign _1781 = _1378[60:57];
    always @* begin
        case (_1781)
        0:
            _1788 = _1787;
        1:
            _1788 = _1143;
        2:
            _1788 = _1144;
        3:
            _1788 = _1145;
        4:
            _1788 = _1157;
        5:
            _1788 = _1164;
        6:
            _1788 = f_flag6;
        7:
            _1788 = f_match_a;
        8:
            _1788 = _1215;
        9:
            _1788 = _1223;
        10:
            _1788 = _1231;
        11:
            _1788 = _1239;
        12:
            _1788 = _1249;
        13:
            _1788 = f_flag13;
        14:
            _1788 = _1284;
        default:
            _1788 = f_flag15;
        endcase
    end
    assign _1789 = _1788 ^ _1784;
    assign _1773 = { _1769,
                     gnd };
    assign _1772 = { gnd,
                     _1769 };
    assign _1774 = _1736 ? _1773 : _1772;
    assign _1769 = _1378[37:23];
    assign _1771 = _1769 == _2047;
    assign _1776 = _1771 ? _1931 : _1774;
    assign _1778 = _1776 == _1931;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1764 <= _2040;
        else
            _1764 <= _1761;
    end
    assign _1753 = { _1749,
                     gnd };
    assign _1752 = { gnd,
                     _1749 };
    assign _1754 = _1669 ? _1753 : _1752;
    assign _1748 = _787[93:79];
    assign _1747 = _584[93:79];
    assign _1745 = f_beat == _3709;
    assign _1746 = _779 & _1745;
    assign _1749 = _1746 ? _1748 : _1747;
    assign _1751 = _1749 == _2047;
    assign _1756 = _1751 ? _1931 : _1754;
    assign _1757 = { gnd,
                     _1756 };
    assign _1758 = _1757 + _1725;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1761 <= _2040;
        else
            _1761 <= _1758;
    end
    assign _1765 = _659 ? _1764 : _1761;
    assign _1766 = _1765 < _1663;
    assign _1767 = ~ _1766;
    assign _1739 = { _1737,
                     gnd };
    assign _1737 = _1378[22:8];
    assign _1738 = { gnd,
                     _1737 };
    assign _1736 = _1378[38:38];
    assign _1740 = _1736 ? _1739 : _1738;
    assign _1742 = _1740 == _2095;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1732 <= _2040;
        else
            _1732 <= _1729;
    end
    assign _1725 = { _2001,
                     _1724 };
    assign _1677 = { _1675,
                     gnd };
    assign _1674 = _787[78:64];
    assign _1673 = _584[78:64];
    assign _1671 = f_beat == _3709;
    assign _1672 = _779 & _1671;
    assign _1675 = _1672 ? _1674 : _1673;
    assign _1676 = { gnd,
                     _1675 };
    assign _1668 = _787[94:94];
    assign _1667 = _584[94:94];
    assign _1665 = f_beat == _3709;
    assign _1666 = _779 & _1665;
    assign _1669 = _1666 ? _1668 : _1667;
    assign _1678 = _1669 ? _1677 : _1676;
    assign _1679 = { gnd,
                     _1678 };
    assign _1726 = _1679 + _1725;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1729 <= _2040;
        else
            _1729 <= _1726;
    end
    assign _1733 = _659 ? _1732 : _1729;
    assign _1663 = { gnd,
                     _1660 };
    assign _1734 = _1663 < _1733;
    assign _1735 = ~ _1734;
    assign _1743 = _1735 | _1742;
    assign _1768 = _1743 & _1767;
    assign _1659 = _1378[56:55];
    always @* begin
        case (_1659)
        0:
            _1660 = f_clk0;
        1:
            _1660 = _614;
        2:
            _1660 = _582;
        default:
            _1660 = _582;
        endcase
    end
    assign _1662 = _1660 == _1931;
    assign _1779 = _1662 ? _1778 : _1768;
    assign _1653 = f_changed_all & f_chgmask2;
    assign _1655 = _1653 == _2177;
    assign _1656 = ~ _1655;
    assign _1652 = f_chgmask2 == _2177;
    assign _1657 = _1652 | _1656;
    assign _1646 = _1378[46:39];
    assign _1644 = _1378[54:47];
    assign _1645 = f_pins_s ^ _1644;
    assign _1647 = _1645 & _1646;
    assign _1649 = _1647 == _2177;
    assign _1650 = f_valid2 & _1649;
    assign _1658 = _1650 & _1657;
    assign _1780 = _1658 & _1779;
    assign _1790 = _1780 & _1789;
    assign _1835 = _1790 & _1834;
    assign _1836 = f_in_eval & _1835;
    assign _1840 = _1836 & _1839;
    assign _1841 = _1840 & _1414;
    assign f_fire2 = _1841 & _1855;
    assign _1859 = f_fire2 ? _2169 : _3580;
    assign _1638 = _1637 == _629;
    assign _1639 = ~ _1638;
    assign _1636 = f_chgmask1 == _2177;
    assign _1640 = _1636 | _1639;
    assign _1631 = ~ f_chgmask1;
    assign _1630 = f_changed & f_watch;
    assign _1632 = _1630 & _1631;
    assign _1634 = _1632 == _2177;
    assign _1641 = _1634 & _1640;
    assign _1629 = ~ f_late;
    assign _1642 = _1629 | _1641;
    assign _1413 = _1402 == _2177;
    assign _1410 = f_policy == _2168;
    assign _1396 = ~ f_late;
    assign _1393 = _1391 == _736;
    assign _1394 = ~ _1393;
    assign _1395 = _1394 & _774;
    assign f_valid3 = _1395 & _1396;
    assign _1400 = f_valid3 ? f_chgmask3 : _2177;
    assign _1384 = ~ f_late;
    assign _1381 = _1379 == _736;
    assign _1382 = ~ _1381;
    assign _1383 = _1382 & _774;
    assign f_valid2 = _1383 & _1384;
    assign _1388 = f_valid2 ? f_chgmask2 : _2177;
    assign _1376 = f_valid1 ? f_chgmask1 : _2177;
    assign _1367 = f_valid0 ? f_chgmask0 : _2177;
    assign _1368 = f_watch | _1367;
    assign _1377 = _1368 | _1376;
    assign _1389 = _1377 | _1388;
    assign f_relevant = _1389 | _1400;
    assign _1402 = f_multi_eff & f_relevant;
    assign _1404 = _1402 == _2177;
    assign _1405 = ~ _1404;
    assign _1363 = ~ f_late;
    assign _1364 = f_in_eval & _1363;
    assign f_amb_now = _1364 & _1405;
    assign _1407 = ~ f_amb_now;
    assign _1411 = _1407 | _1410;
    assign _1414 = f_late ? _1413 : _1411;
    assign _1357 = f_changed & f_chg_now;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6239 <= _2177;
        else
            _6239 <= _6236;
    end
    assign _6228 = _6226 ? _2177 : _6223;
    assign _6221 = f_changed & f_chg_now;
    assign _6222 = _240 | _6221;
    assign _6223 = f_late ? _6222 : _2177;
    assign _6229 = _2127 ? _6228 : _6223;
    assign _6219 = _644 == _2169;
    assign _6230 = _6219 ? _6229 : _240;
    assign _6218 = _644 == _2168;
    assign _6231 = _6218 ? _6222 : _6230;
    assign _6233 = f_start_ok ? _2177 : _6231;
    assign _239 = _6233;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6236 <= _2177;
        else
            _6236 <= _239;
    end
    assign _6240 = _659 ? _6239 : _6236;
    assign _240 = _6240;
    assign f_multi_eff = _240 | _1357;
    assign _1624 = f_chgmask1 & f_multi_eff;
    assign _1626 = _1624 == _2177;
    assign _1617 = _1563 == _1931;
    assign _1613 = _1563 == _2095;
    assign _1614 = _1613 & _1595;
    assign _1611 = _1450 == _1552;
    assign _1615 = _1611 | _1614;
    assign _1618 = _1449 ? _1617 : _1615;
    assign _1339 = _1336[7:4];
    assign _1338 = _1336[15:12];
    assign _1340 = _1338 ^ _1339;
    assign _1334 = 16'b1010110011100001;
    assign _6245 = _1336[10:10];
    assign _6244 = _1336[12:12];
    assign _6246 = _6244 ^ _6245;
    assign _6243 = _1336[13:13];
    assign _6247 = _6243 ^ _6246;
    assign _6242 = _1336[15:15];
    assign _6248 = _6242 ^ _6247;
    assign _6241 = _1336[14:0];
    assign _6249 = { _6241,
                     _6248 };
    assign _241 = _6249;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1336 <= _1334;
        else
            _1336 <= _241;
    end
    assign _1337 = _1336[3:0];
    assign _1341 = f_slot ? _1340 : _1337;
    assign _1610 = _1341 == _3687;
    assign _1619 = _1610 | _1618;
    assign _1607 = _1563 == _1931;
    assign _1603 = _1563 == _2095;
    assign _1604 = _1603 & _1595;
    assign _1601 = _1450 == _1552;
    assign _1605 = _1601 | _1604;
    assign _1608 = _1449 ? _1607 : _1605;
    assign _1599 = _1527 == _1931;
    assign _1594 = { _1951,
                     f_adjage1 };
    assign _1595 = _1447 < _1594;
    assign _1585 = _1527 == _2095;
    assign _1596 = _1585 & _1595;
    assign _1583 = _1450 == _1520;
    assign _1597 = _1583 | _1596;
    assign _1600 = _1449 ? _1599 : _1597;
    assign _243 = host_stress_mode_b;
    assign _245 = host_stress_mode;
    assign _1582 = f_slot ? _243 : _245;
    always @* begin
        case (_1582)
        0:
            _1620 = vdd;
        1:
            _1620 = _1600;
        2:
            _1620 = _1608;
        default:
            _1620 = _1619;
        endcase
    end
    assign _1580 = _1563 == _1931;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6252 <= _3766;
        else
            if (f_slot)
                _6252 <= _251;
    end
    assign _246 = _6252;
    assign _6257 = ~ f_slot;
    assign _248 = host_role_b;
    assign _250 = host_role;
    assign _6253 = f_slot ? _248 : _250;
    assign _6254 = f_start_ok ? _6253 : _253;
    assign _251 = _6254;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6258 <= _3766;
        else
            if (_6257)
                _6258 <= _251;
    end
    assign _252 = _6258;
    assign _6259 = f_slot ? _246 : _252;
    assign _253 = _6259;
    assign _1302 = _253 == _2169;
    assign _1578 = ~ _1302;
    assign _1581 = _1578 | _1580;
    assign _1621 = _1581 | _1620;
    assign _255 = host_match_b;
    assign _1293 = f_rx_sr ^ _255;
    assign _1294 = _1293 & _274;
    assign _1296 = _1294 == _2177;
    assign _1288 = _571[3:3];
    assign _1289 = _1288 ^ f_slot;
    assign _1290 = _659 & _1289;
    assign _1291 = ~ _1290;
    assign _6263 = _4035 ? _3725 : _6261;
    assign _6261 = _4001 ? _3725 : _1287;
    assign _6264 = _2973 ? _6263 : _6261;
    assign _6266 = _3024 ? _1936 : _6264;
    assign _6268 = _3986 ? _1936 : _6266;
    assign _256 = _6268;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1287 <= _1936;
        else
            _1287 <= _256;
    end
    assign _1292 = _1287 & _1291;
    assign f_flag15 = _278 ? _1296 : _1292;
    assign _6786 = _6293[7:0];
    assign _6787 = _6786 == _6578;
    assign _6745 = _6293[7:0];
    assign _6746 = _6745 + _6578;
    assign _6747 = { _2177,
                     _6746 };
    assign _6741 = 16'b1010000000000001;
    assign _6739 = _6733[15:1];
    assign _6740 = { _1936,
                     _6739 };
    assign _6742 = _6740 ^ _6741;
    assign _6736 = _6733[15:1];
    assign _6737 = { _1936,
                     _6736 };
    assign _6729 = _6723[15:1];
    assign _6730 = { _1936,
                     _6729 };
    assign _6732 = _6730 ^ _6741;
    assign _6726 = _6723[15:1];
    assign _6727 = { _1936,
                     _6726 };
    assign _6719 = _6713[15:1];
    assign _6720 = { _1936,
                     _6719 };
    assign _6722 = _6720 ^ _6741;
    assign _6716 = _6713[15:1];
    assign _6717 = { _1936,
                     _6716 };
    assign _6709 = _6703[15:1];
    assign _6710 = { _1936,
                     _6709 };
    assign _6712 = _6710 ^ _6741;
    assign _6706 = _6703[15:1];
    assign _6707 = { _1936,
                     _6706 };
    assign _6699 = _6693[15:1];
    assign _6700 = { _1936,
                     _6699 };
    assign _6702 = _6700 ^ _6741;
    assign _6696 = _6693[15:1];
    assign _6697 = { _1936,
                     _6696 };
    assign _6689 = _6683[15:1];
    assign _6690 = { _1936,
                     _6689 };
    assign _6692 = _6690 ^ _6741;
    assign _6686 = _6683[15:1];
    assign _6687 = { _1936,
                     _6686 };
    assign _6679 = _6673[15:1];
    assign _6680 = { _1936,
                     _6679 };
    assign _6682 = _6680 ^ _6741;
    assign _6676 = _6673[15:1];
    assign _6677 = { _1936,
                     _6676 };
    assign _6669 = _6663[15:1];
    assign _6670 = { _1936,
                     _6669 };
    assign _6672 = _6670 ^ _6741;
    assign _6666 = _6663[15:1];
    assign _6667 = { _1936,
                     _6666 };
    assign _6662 = { _2177,
                     _6578 };
    assign _6663 = _6293 ^ _6662;
    assign _6664 = _6663[0:0];
    assign _6673 = _6664 ? _6672 : _6667;
    assign _6674 = _6673[0:0];
    assign _6683 = _6674 ? _6682 : _6677;
    assign _6684 = _6683[0:0];
    assign _6693 = _6684 ? _6692 : _6687;
    assign _6694 = _6693[0:0];
    assign _6703 = _6694 ? _6702 : _6697;
    assign _6704 = _6703[0:0];
    assign _6713 = _6704 ? _6712 : _6707;
    assign _6714 = _6713[0:0];
    assign _6723 = _6714 ? _6722 : _6717;
    assign _6724 = _6723[0:0];
    assign _6733 = _6724 ? _6732 : _6727;
    assign _6734 = _6733[0:0];
    assign _6743 = _6734 ? _6742 : _6737;
    assign _6657 = 8'b00000111;
    assign _6654 = _6649[6:0];
    assign _6656 = { _6654,
                     _1936 };
    assign _6658 = _6656 ^ _6657;
    assign _6651 = _6649[6:0];
    assign _6653 = { _6651,
                     _1936 };
    assign _6644 = _6639[6:0];
    assign _6646 = { _6644,
                     _1936 };
    assign _6648 = _6646 ^ _6657;
    assign _6641 = _6639[6:0];
    assign _6643 = { _6641,
                     _1936 };
    assign _6634 = _6629[6:0];
    assign _6636 = { _6634,
                     _1936 };
    assign _6638 = _6636 ^ _6657;
    assign _6631 = _6629[6:0];
    assign _6633 = { _6631,
                     _1936 };
    assign _6624 = _6619[6:0];
    assign _6626 = { _6624,
                     _1936 };
    assign _6628 = _6626 ^ _6657;
    assign _6621 = _6619[6:0];
    assign _6623 = { _6621,
                     _1936 };
    assign _6614 = _6609[6:0];
    assign _6616 = { _6614,
                     _1936 };
    assign _6618 = _6616 ^ _6657;
    assign _6611 = _6609[6:0];
    assign _6613 = { _6611,
                     _1936 };
    assign _6604 = _6599[6:0];
    assign _6606 = { _6604,
                     _1936 };
    assign _6608 = _6606 ^ _6657;
    assign _6601 = _6599[6:0];
    assign _6603 = { _6601,
                     _1936 };
    assign _6594 = _6589[6:0];
    assign _6596 = { _6594,
                     _1936 };
    assign _6598 = _6596 ^ _6657;
    assign _6591 = _6589[6:0];
    assign _6593 = { _6591,
                     _1936 };
    assign _6584 = _6579[6:0];
    assign _6586 = { _6584,
                     _1936 };
    assign _6588 = _6586 ^ _6657;
    assign _6581 = _6579[6:0];
    assign _6583 = { _6581,
                     _1936 };
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6577 <= _2177;
        else
            _6577 <= _6574;
    end
    assign _6296 = _262[2:2];
    assign _6578 = _6296 ? _6577 : f_eng_d;
    assign _6295 = _6293[7:0];
    assign _6579 = _6295 ^ _6578;
    assign _6580 = _6579[7:7];
    assign _6589 = _6580 ? _6588 : _6583;
    assign _6590 = _6589[7:7];
    assign _6599 = _6590 ? _6598 : _6593;
    assign _6600 = _6599[7:7];
    assign _6609 = _6600 ? _6608 : _6603;
    assign _6610 = _6609[7:7];
    assign _6619 = _6610 ? _6618 : _6613;
    assign _6620 = _6619[7:7];
    assign _6629 = _6620 ? _6628 : _6623;
    assign _6630 = _6629[7:7];
    assign _6639 = _6630 ? _6638 : _6633;
    assign _6640 = _6639[7:7];
    assign _6649 = _6640 ? _6648 : _6643;
    assign _6650 = _6649[7:7];
    assign _6659 = _6650 ? _6658 : _6653;
    assign _6660 = { _2177,
                     _6659 };
    assign _6289 = _6270 == _2169;
    assign _6292 = _6289 ? _1931 : _2095;
    assign _6751 = _6270 == _3766;
    assign _6753 = _6751 ? _2095 : _6292;
    assign _6749 = _6284 ? _6748 : _3857;
    assign _6754 = _6273 ? _6753 : _6749;
    assign _257 = _6754;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3857 <= _2095;
        else
            _3857 <= _257;
    end
    assign _6777 = _6284 ? _1936 : _6287;
    assign _6773 = f_w_rx_pin[2:2];
    assign _6771 = f_w_rx_op == _3766;
    assign _6769 = _1282 & _2127;
    assign _6772 = _6769 & _6771;
    assign _6774 = _6772 & _6773;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6766 <= _1936;
        else
            _6766 <= _1282;
    end
    assign _6763 = _375 & _374;
    assign _6767 = _6763 & _6766;
    assign _6759 = _6758 & _1282;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6762 <= _1936;
        else
            _6762 <= _6759;
    end
    assign _6768 = _6762 | _6767;
    assign _6775 = _6768 | _6774;
    assign _6779 = _6775 ? _3725 : _6777;
    assign _6781 = _6273 ? _1936 : _6779;
    assign _258 = _6781;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6287 <= _1936;
        else
            _6287 <= _258;
    end
    assign _6293 = _6287 ? _6292 : _3857;
    always @* begin
        case (_6270)
        0:
            _6748 = _6293;
        1:
            _6748 = _6660;
        2:
            _6748 = _6743;
        default:
            _6748 = _6747;
        endcase
    end
    assign _6785 = _6748 == _2095;
    assign _6783 = _6270 == _3580;
    assign _6788 = _6783 ? _6787 : _6785;
    assign _6279 = f_act_en & _3445;
    assign _6280 = _6279 & _1282;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6283 <= _1936;
        else
            _6283 <= _6280;
    end
    assign _6275 = _3483 & _1282;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6278 <= _1936;
        else
            _6278 <= _6275;
    end
    assign _6274 = _262[2:2];
    assign _6284 = _6274 ? _6283 : _6278;
    assign _6789 = _6284 ? _6788 : _1278;
    assign _6270 = _262[1:0];
    assign _6272 = _6270 == _3766;
    assign _1279 = _571[5:5];
    assign _1280 = _1279 ^ f_slot;
    assign _1281 = _659 & _1280;
    assign _1282 = ~ _1281;
    assign _6269 = f_start_ok & _1282;
    assign _6273 = _6269 | _6272;
    assign _6791 = _6273 ? _1936 : _6789;
    assign _259 = _6791;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1278 <= _1936;
        else
            _1278 <= _259;
    end
    assign _1283 = _1278 & _1282;
    assign _1271 = _571[3:3];
    assign _1272 = _1271 ^ f_slot;
    assign _1273 = _659 & _1272;
    assign _1274 = ~ _1273;
    assign _6805 = _6803 ? _3725 : _1270;
    assign _6806 = _2982 ? _6805 : _1270;
    assign _6807 = _4035 ? _1270 : _6806;
    assign _6808 = _2973 ? _6807 : _1270;
    assign _6810 = _3024 ? _1936 : _6808;
    assign _6812 = _3986 ? _1936 : _6810;
    assign _260 = _6812;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1270 <= _1936;
        else
            _1270 <= _260;
    end
    assign _1275 = _1270 & _1274;
    assign _262 = host_crc_cfg;
    assign _1264 = _262[1:0];
    assign _1266 = _1264 == _3766;
    assign _1267 = ~ _1266;
    assign _1284 = _1267 ? _1283 : _1275;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6821 <= _2177;
        else
            _6821 <= _6818;
    end
    assign _6813 = _3483 ? _6351 : f_prev_rx;
    assign _6815 = f_start_ok ? _2177 : _6813;
    assign _263 = _6815;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6818 <= _2177;
        else
            _6818 <= _263;
    end
    assign _6822 = _659 ? _6821 : _6818;
    assign f_prev_rx = _6822;
    assign _1258 = ~ f_prev_rx;
    assign _1259 = f_rx_sr ^ _1258;
    assign _1260 = _1259 & _274;
    assign _1262 = _1260 == _2177;
    assign _1253 = _571[3:3];
    assign _1254 = _1253 ^ f_slot;
    assign _1255 = _659 & _1254;
    assign _1256 = ~ _1255;
    assign _6867 = 32'b11000111000001001101110101111011;
    assign _6868 = g_crc_0 == _6867;
    assign _6862 = g_crc_0[31:16];
    assign _6863 = _6862 ^ _433;
    assign _6864 = _6863 & _431;
    assign _6866 = _6864 == _2095;
    assign _6869 = _429 ? _6868 : _6866;
    assign _6837 = _4026 == _6836;
    assign _6838 = ~ _6837;
    assign _6840 = _6831 ? _6839 : g_crc_bad;
    assign _6841 = _2982 ? _6840 : g_crc_bad;
    assign _6842 = _4035 ? g_crc_bad : _6841;
    assign _6843 = _2973 ? _6842 : g_crc_bad;
    assign _6845 = _3024 ? _1936 : _6843;
    assign _265 = _6845;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_crc_bad <= _1936;
        else
            g_crc_bad <= _265;
    end
    assign _6839 = g_crc_bad | _6838;
    assign _6856 = ~ _6839;
    assign _6854 = 6'b000001;
    assign _6855 = g_left == _6854;
    assign _6857 = _6855 ? _6856 : _1252;
    assign _6858 = _6831 ? _6857 : _1252;
    assign _6859 = _2982 ? _6858 : _1252;
    assign _6860 = _4035 ? _1252 : _6859;
    assign _6861 = _2973 ? _6860 : _1252;
    assign _6849 = ~ _3986;
    assign _6847 = ~ _3024;
    assign _6846 = g_rx_push & _447;
    assign _6848 = _6846 & _6847;
    assign _6850 = _6848 & _6849;
    assign _266 = _6850;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_resid_chk <= _1936;
        else
            g_resid_chk <= _266;
    end
    assign _6870 = g_resid_chk ? _6869 : _6861;
    assign _6872 = _3024 ? _1936 : _6870;
    assign _6874 = _3986 ? _1936 : _6872;
    assign _267 = _6874;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1252 <= _1936;
        else
            _1252 <= _267;
    end
    assign _1257 = _1252 & _1256;
    assign f_flag13 = _278 ? _1262 : _1257;
    assign _1245 = _571[3:3];
    assign _1246 = _1245 ^ f_slot;
    assign _1247 = _659 & _1246;
    assign _1248 = ~ _1247;
    assign _1249 = _1244 & _1248;
    assign _1235 = _571[2:2];
    assign _1236 = _1235 ^ f_slot;
    assign _1237 = _659 & _1236;
    assign _1238 = ~ _1237;
    assign _6878 = _3963 ? _3725 : _6876;
    assign _6876 = _3929 ? _3725 : _1234;
    assign _6879 = _2653 ? _6878 : _6876;
    assign _6881 = _2704 ? _1936 : _6879;
    assign _6883 = _3914 ? _1936 : _6881;
    assign _268 = _6883;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1234 <= _1936;
        else
            _1234 <= _268;
    end
    assign _1239 = _1234 & _1238;
    assign _1227 = _571[2:2];
    assign _1228 = _1227 ^ f_slot;
    assign _1229 = _659 & _1228;
    assign _1230 = ~ _1229;
    assign _6897 = _6895 ? _3725 : _1226;
    assign _6898 = _2662 ? _6897 : _1226;
    assign _6899 = _3963 ? _1226 : _6898;
    assign _6900 = _2653 ? _6899 : _1226;
    assign _6902 = _2704 ? _1936 : _6900;
    assign _6904 = _3914 ? _1936 : _6902;
    assign _269 = _6904;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1226 <= _1936;
        else
            _1226 <= _269;
    end
    assign _1231 = _1226 & _1230;
    assign _1219 = _571[2:2];
    assign _1220 = _1219 ^ f_slot;
    assign _1221 = _659 & _1220;
    assign _1222 = ~ _1221;
    assign _6950 = g_crc == _6867;
    assign _6944 = g_crc[31:16];
    assign _6945 = _6944 ^ _527;
    assign _6946 = _6945 & _525;
    assign _6948 = _6946 == _2095;
    assign _6951 = _523 ? _6950 : _6948;
    assign _6919 = _3954 == _6918;
    assign _6920 = ~ _6919;
    assign _6922 = _6913 ? _6921 : g_crc_bad_0;
    assign _6923 = _2662 ? _6922 : g_crc_bad_0;
    assign _6924 = _3963 ? g_crc_bad_0 : _6923;
    assign _6925 = _2653 ? _6924 : g_crc_bad_0;
    assign _6927 = _2704 ? _1936 : _6925;
    assign _270 = _6927;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_crc_bad_0 <= _1936;
        else
            g_crc_bad_0 <= _270;
    end
    assign _6921 = g_crc_bad_0 | _6920;
    assign _6938 = ~ _6921;
    assign _6937 = g_left_0 == _6854;
    assign _6939 = _6937 ? _6938 : _1218;
    assign _6940 = _6913 ? _6939 : _1218;
    assign _6941 = _2662 ? _6940 : _1218;
    assign _6942 = _3963 ? _1218 : _6941;
    assign _6943 = _2653 ? _6942 : _1218;
    assign _6931 = ~ _3914;
    assign _6929 = ~ _2704;
    assign _6928 = g_rx_push_0 & _543;
    assign _6930 = _6928 & _6929;
    assign _6932 = _6930 & _6931;
    assign _271 = _6932;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_resid_chk_0 <= _1936;
        else
            g_resid_chk_0 <= _271;
    end
    assign _6952 = g_resid_chk_0 ? _6951 : _6943;
    assign _6954 = _2704 ? _1936 : _6952;
    assign _6956 = _3914 ? _1936 : _6954;
    assign _272 = _6956;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1218 <= _1936;
        else
            _1218 <= _272;
    end
    assign _1223 = _1218 & _1222;
    assign _1211 = _571[2:2];
    assign _1212 = _1211 ^ f_slot;
    assign _1213 = _659 & _1212;
    assign _1214 = ~ _1213;
    assign _1215 = _1210 & _1214;
    assign _274 = host_match_mask;
    assign _1201 = 8'b11111110;
    assign _1202 = _278 ? _274 : _1201;
    assign _276 = host_match_addr;
    assign _1197 = _276[6:0];
    assign _1198 = { _1197,
                     gnd };
    assign _278 = host_match8;
    assign _1199 = _278 ? _276 : _1198;
    assign _1200 = f_rx_sr ^ _1199;
    assign _1203 = _1200 & _1202;
    assign f_match_a = _1203 == _2177;
    assign _1193 = _280[7:7];
    assign _1191 = _280[6:6];
    assign _1189 = _280[5:5];
    assign _1187 = _280[4:4];
    assign _1185 = _280[3:3];
    assign _1183 = _280[2:2];
    assign _1181 = _280[1:1];
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7030 <= _2177;
        else
            _7030 <= _7027;
    end
    assign _6973 = f_w_rx_op == _2169;
    assign _6971 = f_w_rx_op == _2168;
    assign _6974 = _6971 | _6973;
    assign _6975 = _2127 & _6974;
    assign _7022 = _6975 ? _7021 : _2177;
    assign _7024 = _6969 ? _2177 : _7022;
    assign _279 = _7024;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7027 <= _2177;
        else
            _7027 <= _279;
    end
    assign _7031 = _659 ? _7030 : _7027;
    assign _280 = _7031;
    assign _1180 = _280[0:0];
    assign _1182 = _1180 ^ _1181;
    assign _1184 = _1182 ^ _1183;
    assign _1186 = _1184 ^ _1185;
    assign _1188 = _1186 ^ _1187;
    assign _1190 = _1188 ^ _1189;
    assign _1192 = _1190 ^ _1191;
    assign _1194 = _1192 ^ _1193;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7039 <= _1936;
        else
            _7039 <= _7036;
    end
    assign _6965 = ~ _3110;
    assign _6963 = f_w_rx_pin[1:1];
    assign _6962 = f_w_rx_op == _3580;
    assign _6964 = _6962 & _6963;
    assign _6966 = _6964 & _6965;
    assign _6959 = f_w_rx_pin[2:2];
    assign _6958 = f_w_rx_op == _3766;
    assign _6960 = _6958 & _6959;
    assign _6967 = _6960 | _6966;
    assign _6968 = _2127 & _6967;
    assign _6969 = f_start_ok | _6968;
    assign _7033 = _6969 ? _1936 : _1195;
    assign _281 = _7033;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7036 <= _1936;
        else
            _7036 <= _281;
    end
    assign _7040 = _659 ? _7039 : _7036;
    assign _282 = _7040;
    assign _1195 = _282 ^ _1194;
    assign _1178 = f_rx_sr[7:7];
    assign _1176 = f_rx_sr[6:6];
    assign _1174 = f_rx_sr[5:5];
    assign _1172 = f_rx_sr[4:4];
    assign _1170 = f_rx_sr[3:3];
    assign _1168 = f_rx_sr[2:2];
    assign _1166 = f_rx_sr[1:1];
    assign _1165 = f_rx_sr[0:0];
    assign _1167 = _1165 ^ _1166;
    assign _1169 = _1167 ^ _1168;
    assign _1171 = _1169 ^ _1170;
    assign _1173 = _1171 ^ _1172;
    assign _1175 = _1173 ^ _1174;
    assign _1177 = _1175 ^ _1176;
    assign _1179 = _1177 ^ _1178;
    assign _284 = host_par_run;
    assign f_flag6 = _284 ? _1195 : _1179;
    assign _7082 = f_rx_used + _6854;
    assign _7080 = f_rx_used - _6854;
    assign _7083 = _5508 ? _7082 : _7080;
    assign _7076 = f_rx_rc - _6854;
    assign _7077 = _5522 ? _7076 : f_rx_rc;
    assign _7072 = ~ _376;
    assign _7066 = ~ f_eng_push;
    assign _7067 = _7049 & _7066;
    assign _7055 = _7049 & f_eng_push;
    assign _7054 = _7053 | _7049;
    assign _7056 = _4154 ? _7055 : _7054;
    assign _7045 = ~ _4154;
    assign _7050 = _7045 & _7049;
    assign _7057 = f_eng_wait ? _7056 : _7050;
    assign _7042 = ~ f_eng_push;
    assign _7041 = ~ f_eng_wait;
    assign _7043 = _7041 & _7042;
    assign _7044 = _376 | _7043;
    assign _7059 = _7044 ? _1936 : _7057;
    assign _285 = _7059;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7053 <= _1936;
        else
            _7053 <= _285;
    end
    assign _7068 = _7053 | _7067;
    assign _7065 = f_eng_wait & _4154;
    assign _7069 = _7065 & _7068;
    assign _7062 = ~ f_eng_push;
    assign _7063 = _7062 | _4154;
    assign _6757 = f_w_rx_pin[1:1];
    assign _6755 = ~ f_entry_now;
    assign _6756 = _3474 & _6755;
    assign _6758 = _6756 & _6757;
    assign _7046 = _6758 & _1163;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7049 <= _1936;
        else
            _7049 <= _7046;
    end
    assign _7060 = ~ f_eng_wait;
    assign _7061 = _7060 & _7049;
    assign _7064 = _7061 & _7063;
    assign _7070 = _7064 | _7069;
    assign _286 = _7070;
    assign _7073 = _286 & _7072;
    assign _7071 = ~ _374;
    assign _7074 = _7071 | _7073;
    assign _7085 = _7074 ? _7084 : _7077;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7088 <= _736;
        else
            _7088 <= _7085;
    end
    assign f_rx_rc = _7088;
    assign _5504 = f_rx_rc == _736;
    assign _5521 = ~ _5504;
    assign _289 = host_rx_pop;
    assign _5522 = _289 & _5521;
    assign _5507 = ~ _376;
    assign _5505 = ~ _1159;
    assign _7095 = ~ _7094;
    assign _7091 = f_eng_wait | f_eng_push;
    assign _7089 = _4092 | _4107;
    assign _7090 = _4060 | _7089;
    assign _7092 = _7090 | _7091;
    assign _7096 = _7092 & _7095;
    assign f_rx_push = _7096;
    assign _5506 = f_rx_push & _5505;
    assign _5508 = _5506 & _5507;
    assign _7078 = _5508 ^ _5522;
    assign _7084 = _7078 ? _7083 : f_rx_used;
    assign _7097 = _376 ? _7077 : _7084;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7100 <= _736;
        else
            _7100 <= _7097;
    end
    assign f_rx_used = _7100;
    assign _1159 = f_rx_used == _4331;
    assign _1164 = _1159 & _1163;
    assign _1145 = f_rx_sr[0:0];
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7149 <= _2177;
        else
            _7149 <= _7146;
    end
    assign _7139 = f_tx_sr[7:1];
    assign _7140 = { vdd,
                     _7139 };
    assign _7135 = f_tx_sr[7:4];
    assign _7136 = { _3824,
                     _7135 };
    assign _7132 = f_tx_sr[7:2];
    assign _7133 = { _3580,
                     _7132 };
    assign _7129 = f_tx_sr[7:1];
    assign _7130 = { vdd,
                     _7129 };
    assign _3398 = f_w_rx_pin[1:0];
    assign _3396 = f_w_rx_op == _3766;
    assign _3399 = _3396 ? _3398 : _3766;
    always @* begin
        case (_3399)
        0:
            _7138 = _7130;
        1:
            _7138 = _7133;
        2:
            _7138 = _7136;
        default:
            _7138 = _2175;
        endcase
    end
    assign _7141 = f_entry_now ? _7140 : _7138;
    assign _7127 = _6574[7:7];
    assign _7126 = _6574[6:6];
    assign _7125 = _6574[5:5];
    assign _7124 = _6574[4:4];
    assign _7123 = _6574[3:3];
    assign _7122 = _6574[2:2];
    assign _7121 = _6574[1:1];
    assign _7120 = _6574[0:0];
    assign _7128 = { _7120,
                     _7121,
                     _7122,
                     _7123,
                     _7124,
                     _7125,
                     _7126,
                     _7127 };
    assign _7106 = f_tb_infl ? _3725 : f_tb_ok;
    assign _7108 = _7101 ? _1936 : _7106;
    assign _7110 = _3818 ? _1936 : _7108;
    assign _292 = _7110;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tb_ok <= _1936;
        else
            f_tb_ok <= _292;
    end
    assign _6568 = f_tb_ok & _3115;
    assign _6569 = ~ _6568;
    assign _6570 = { _6569,
                     _6569 };
    assign _6571 = { _6570,
                     _6570 };
    assign _6572 = { _6571,
                     _6571 };
    assign _7114 = _7101 ? _1936 : f_tb_rd;
    assign _7116 = _7112 ? _1936 : _7114;
    assign _7118 = _3818 ? _1936 : _7116;
    assign _293 = _7118;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tb_infl <= _1936;
        else
            f_tb_infl <= _293;
    end
    assign _7119 = f_tb_infl ? _3888 : f_tb_q;
    assign _294 = _7119;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tb_q <= _2177;
        else
            f_tb_q <= _294;
    end
    assign _6573 = f_tb_q | _6572;
    assign _6564 = _1157 ? _2175 : _6562;
    assign _6574 = f_tb_load ? _6573 : _6564;
    always @* begin
        case (f_a_tx_op)
        0:
            _7142 = f_tx_sr;
        1:
            _7142 = _6574;
        2:
            _7142 = _7128;
        default:
            _7142 = _7141;
        endcase
    end
    assign _7143 = f_act_en ? _7142 : f_tx_sr;
    assign _295 = _7143;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7146 <= _2177;
        else
            _7146 <= _295;
    end
    assign _7150 = _659 ? _7149 : _7146;
    assign f_tx_sr = _7150;
    assign _1144 = f_tx_sr[0:0];
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7167 <= _2177;
        else
            _7167 <= _3860;
    end
    assign _298 = host_cnt_b;
    assign _7161 = _304 + _4085;
    assign _300 = host_cnt_a;
    assign _302 = host_cnt_updown;
    assign _7162 = _302 ? _7161 : _300;
    assign _7159 = _304 - _4085;
    assign _7156 = f_rec[22:21];
    assign _7154 = _1390[90:89];
    assign _7153 = _1378[90:89];
    assign _7152 = _1369[90:89];
    assign _7151 = _734[90:89];
    always @* begin
        case (f_winner)
        0:
            _7155 = _7151;
        1:
            _7155 = _7152;
        2:
            _7155 = _7153;
        default:
            _7155 = _7154;
        endcase
    end
    assign _7157 = f_entry_now ? _7156 : _7155;
    always @* begin
        case (_7157)
        0:
            _7163 = _304;
        1:
            _7163 = _7159;
        2:
            _7163 = _7162;
        default:
            _7163 = _298;
        endcase
    end
    assign _7164 = f_act_en ? _7163 : _304;
    assign _303 = _7164;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3860 <= _2177;
        else
            _3860 <= _303;
    end
    assign _7168 = _659 ? _7167 : _3860;
    assign _304 = _7168;
    assign _1143 = _304 == _2177;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8487 <= _1936;
        else
            _8487 <= _8484;
    end
    assign f_tx_head_mark = _6561[8:8];
    assign _8478 = { f_tx_head_mark,
                     _6562 };
    assign _8479 = _8478[8:8];
    assign _1156 = ~ _1155;
    assign _8462 = _576 + _6854;
    assign _8460 = _576 - _6854;
    assign _8463 = _6367 ? _8462 : _8460;
    assign _4062 = _576 == _4331;
    assign _6366 = ~ _4062;
    assign _6363 = ~ _574;
    assign _306 = host_tx_push;
    assign _6364 = _306 & _6363;
    assign _4055 = _571[2:2];
    assign _4054 = _571[0:0];
    assign _4056 = _4054 ^ _4055;
    assign _4057 = _659 & _4056;
    assign _4058 = ~ _4057;
    assign _4050 = _571[2:2];
    assign _4049 = _571[1:1];
    assign _4051 = _4049 ^ _4050;
    assign _4052 = _659 & _4051;
    assign _4053 = ~ _4052;
    assign _4059 = _574 ? _4058 : _4053;
    assign _4046 = _550 & _566;
    assign _4047 = ~ _4046;
    assign _2759 = ~ g_rx_push_0;
    assign _2753 = g_bitpos_0 + _3714;
    assign _2748 = ~ _2661;
    assign g_tx_bit = _2738 & _2746;
    assign _2749 = g_tx_bit & _2748;
    assign _2750 = _2749 & g_data_left_0;
    assign _2751 = _2691 | _2750;
    assign _2754 = _2751 ? _2753 : g_bitpos_0;
    assign _2756 = _2754 == _1944;
    assign _2757 = ~ _2756;
    assign _2719 = ~ _523;
    assign _2718 = _2717 & _566;
    assign _2720 = _2718 & _2719;
    assign _2758 = _2720 & _2757;
    assign _2760 = _2758 & _2759;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2763 <= _1936;
        else
            _2763 <= _2760;
    end
    assign _2705 = _2704 & _523;
    assign _2706 = ~ _2705;
    assign _2696 = g_bitpos_0 == _3556;
    assign _2687 = g_cnt_0[5:0];
    assign _2688 = _2687 < _513;
    assign _2689 = ~ _2688;
    assign _2683 = g_cnt_0[15:6];
    assign _2685 = _2683 == _1948;
    assign _2686 = ~ _2685;
    assign _2690 = _2686 | _2689;
    assign _2667 = ~ g_hunt_0;
    assign _8449 = ~ _2455;
    assign _8450 = _566 & _8449;
    assign _8451 = _8450 | _2722;
    assign _8454 = _8451 ? _2168 : _2169;
    assign _8442 = ~ _2746;
    assign _8443 = _2738 & _8442;
    assign _8444 = _1210 | _8443;
    assign _8445 = _8444 | _8434;
    assign _8447 = _8445 ? _2169 : _8441;
    assign _8428 = g_run_0 + _3714;
    assign _8425 = g_run_0 + _3714;
    assign _8421 = vdd == g_last;
    assign _8419 = g_run_0 == _1944;
    assign _8420 = ~ _8419;
    assign _8422 = _8420 & _8421;
    assign _8426 = _8422 ? _8425 : _3714;
    assign _8417 = _553 == _2169;
    assign _8429 = _8417 ? _8428 : _8426;
    assign _8430 = _8429 == _310;
    assign _8411 = g_run_0 + _3714;
    assign _8407 = gnd == g_last;
    assign _8405 = g_run_0 == _1944;
    assign _8406 = ~ _8405;
    assign _8408 = _8406 & _8407;
    assign _8412 = _8408 ? _8411 : _3714;
    assign _8403 = _553 == _2169;
    assign _8414 = _8403 ? _1944 : _8412;
    assign _8415 = _8414 == _310;
    assign _8431 = _3954 ? _8430 : _8415;
    assign _8432 = _2656 & _8431;
    assign _8433 = ~ _8432;
    assign _8399 = g_left_0 == _6854;
    assign _8397 = g_left_0 == _736;
    assign _8400 = _6913 ? _8399 : _8397;
    assign _8392 = g_cnt_0 + _8785;
    assign _8393 = _8392 == _2680;
    assign _8390 = g_cnt_0 == _2680;
    assign _8394 = _2682 ? _8393 : _8390;
    assign _8388 = ~ _3963;
    assign _8386 = ~ g_hunt_0;
    assign _8387 = _2653 & _8386;
    assign _8389 = _8387 & _8388;
    assign _8395 = _8389 & _8394;
    assign _8401 = _8395 & _8400;
    assign _8434 = _8401 & _8433;
    assign _8436 = _8434 ? _3580 : _8385;
    assign _8438 = _3963 ? _3766 : _8436;
    assign _8382 = _2746 ? _8380 : _3580;
    assign _8376 = _2265 & _2474;
    assign _8378 = _8376 ? _2169 : g_mode_0;
    assign _8380 = _2724 ? _2169 : _8378;
    assign _8383 = _2738 ? _8382 : _8380;
    assign _7199 = _2746 ? _7198 : _7171;
    assign _7200 = _2738 ? _7199 : _7171;
    assign _307 = _7200;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7171 <= _1936;
        else
            _7171 <= _307;
    end
    assign _7212 = ~ _7198;
    assign _7210 = ~ f_lane0_out;
    assign _7211 = _7198 ? f_lane0_out : _7210;
    always @* begin
        case (_560)
        0:
            _7213 = _7198;
        1:
            _7213 = _7211;
        2:
            _7213 = _7212;
        default:
            _7213 = _7198;
        endcase
    end
    assign _7214 = _2746 ? _7213 : _3725;
    assign _7215 = _2738 ? _7214 : f_lane0_out;
    assign _7207 = ~ _2737;
    assign _7204 = _560 == _2169;
    assign _7201 = ~ _566;
    assign _7202 = _2267 & _7201;
    assign _7205 = _7202 & _7204;
    assign _7206 = _7205 & _2652;
    assign _7208 = _7206 & _7207;
    assign _7216 = _7208 ? _7171 : _7215;
    assign _7218 = _3929 ? _3725 : _7216;
    assign _7220 = _2717 ? _3725 : _7218;
    assign _7222 = _2704 ? _3725 : _7220;
    assign _7224 = _3914 ? _3725 : _7222;
    assign _308 = _7224;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _308;
    end
    assign _3927 = _2467 == f_lane0_out;
    assign _3928 = ~ _3927;
    assign _2616 = _2610 == _2095;
    assign _2613 = _2529 == _2610;
    assign _2604 = _539[15:2];
    assign _2605 = { _3766,
                     _2604 };
    assign _2601 = _539[15:1];
    assign _2602 = { _1936,
                     _2601 };
    assign _2606 = _2602 + _2605;
    assign _2598 = _539[15:1];
    assign _2599 = { _1936,
                     _2598 };
    assign _2596 = _566 & _2476;
    assign _2607 = _2596 ? _2606 : _2599;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2610 <= _2095;
        else
            _2610 <= _2607;
    end
    assign _2611 = g_ph_0 == _2610;
    assign _2595 = ~ _2594;
    assign _2612 = _2595 & _2611;
    assign _2614 = _2588 ? _2613 : _2612;
    assign _2617 = _2486 ? _2616 : _2614;
    assign _8364 = ~ _2568;
    assign _8362 = ~ _3943;
    assign _8360 = ~ _2455;
    assign _8361 = _2476 & _8360;
    assign _8363 = _8361 & _8362;
    assign _8365 = _8363 & _8364;
    assign _8358 = ~ _6894;
    assign _8359 = g_hunt_0 & _8358;
    assign _8366 = _8359 & _8365;
    assign _8367 = _2662 ? _8366 : _8357;
    assign _3961 = _3954 == _3960;
    assign _3962 = ~ _3961;
    assign _310 = host_lane0_stuff_len;
    assign _8349 = g_run_0 + _3714;
    assign _8350 = _3954 ? _8349 : _1944;
    assign _8345 = g_run_0 + _3714;
    assign _8341 = _3954 == g_last;
    assign _8339 = g_run_0 == _1944;
    assign _8340 = ~ _8339;
    assign _8342 = _8340 & _8341;
    assign _8346 = _8342 ? _8345 : _3714;
    assign _8337 = _553 == _2169;
    assign _8351 = _8337 ? _8350 : _8346;
    assign _8352 = _3963 ? _8335 : _8351;
    assign _8331 = g_run_0 + _3714;
    assign _8332 = _7198 ? _8331 : _1944;
    assign _8327 = g_run_0 + _3714;
    assign _7227 = _3963 ? _7226 : _3954;
    assign _7225 = _2746 ? _7198 : g_last;
    assign _7226 = _2738 ? _7225 : g_last;
    assign _7228 = _2653 ? _7227 : _7226;
    assign _7230 = _2704 ? _3725 : _7228;
    assign _311 = _7230;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_last <= vdd;
        else
            g_last <= _311;
    end
    assign _3959 = ~ g_last;
    assign _3956 = _553 == _2168;
    assign _3960 = _3956 ? _3959 : gnd;
    assign _7195 = _7187[7:7];
    assign _7194 = _7187[6:6];
    assign _7193 = _7187[5:5];
    assign _7192 = _7187[4:4];
    assign _7191 = _7187[3:3];
    assign _7190 = _7187[2:2];
    assign _7189 = _7187[1:1];
    assign _7185 = _7177[7:7];
    assign _7184 = _7177[6:6];
    assign _7183 = _7177[5:5];
    assign _7182 = _7177[4:4];
    assign _7181 = _7177[3:3];
    assign _7180 = _7177[2:2];
    assign _7179 = _7177[1:1];
    assign _7178 = _7177[0:0];
    assign _7186 = { _7178,
                     _7179,
                     _7180,
                     _7181,
                     _7182,
                     _7183,
                     _7184,
                     _7185 };
    assign _7187 = _331 ? _7177 : _7186;
    assign _7188 = _7187[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _7196 = _7188;
        1:
            _7196 = _7189;
        2:
            _7196 = _7190;
        3:
            _7196 = _7191;
        4:
            _7196 = _7192;
        5:
            _7196 = _7193;
        6:
            _7196 = _7194;
        default:
            _7196 = _7195;
        endcase
    end
    assign _313 = host_lane0_crc_inv;
    assign _315 = host_lane0_init;
    assign _7266 = g_crc[30:0];
    assign _7268 = { _7266,
                     _1936 };
    assign _7259 = g_crc[31:31];
    assign _7260 = _3954 ^ _7259;
    assign _7262 = _7260 ? _317 : _4417;
    assign _7256 = g_crc[30:0];
    assign _7258 = { _7256,
                     _1936 };
    assign _7263 = _7258 ^ _7262;
    assign _7252 = g_cnt_0[5:0];
    assign _7253 = _7252 < _515;
    assign _7254 = ~ _7253;
    assign _7247 = g_cnt_0[15:6];
    assign _7249 = _7247 == _1948;
    assign _7250 = ~ _7249;
    assign _7246 = ~ _543;
    assign _7251 = _7246 | _7250;
    assign _7255 = _7251 | _7254;
    assign _7264 = _7255 ? _7263 : _7245;
    assign _7265 = _2682 ? _7264 : _7245;
    assign _7269 = _6913 ? _7268 : _7265;
    assign _7270 = _2662 ? _7269 : _7245;
    assign _7271 = _3963 ? _7245 : _7270;
    assign _317 = host_lane0_poly;
    assign _7237 = g_crc[31:31];
    assign _7238 = _7198 ^ _7237;
    assign _7240 = _7238 ? _317 : _4417;
    assign _7234 = g_crc[30:0];
    assign _7236 = { _7234,
                     _1936 };
    assign _7241 = _7236 ^ _7240;
    assign _7231 = g_crc[30:0];
    assign _7233 = { _7231,
                     _1936 };
    assign _7242 = g_data_left_0 ? _7241 : _7233;
    assign _7243 = _2661 ? g_crc : _7242;
    assign _7244 = _2746 ? _7243 : g_crc;
    assign _7245 = _2738 ? _7244 : g_crc;
    assign _7272 = _2653 ? _7271 : _7245;
    assign _7273 = _2704 ? _315 : _7272;
    assign _7275 = _3914 ? _4417 : _7273;
    assign _318 = _7275;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_crc <= _4417;
        else
            g_crc <= _318;
    end
    assign _6917 = g_crc[31:31];
    assign _6918 = _6917 ^ _313;
    assign _7197 = g_data_left_0 ? _7196 : _6918;
    assign _7198 = _2661 ? _3960 : _7197;
    assign _8323 = _7198 == g_last;
    assign _8321 = g_run_0 == _1944;
    assign _8322 = ~ _8321;
    assign _8324 = _8322 & _8323;
    assign _8328 = _8324 ? _8327 : _3714;
    assign _8319 = _553 == _2169;
    assign _8333 = _8319 ? _8332 : _8328;
    assign _8334 = _2746 ? _8333 : g_run_0;
    assign _2649 = f_strobes[7:7];
    assign _2648 = f_strobes[6:6];
    assign _2647 = f_strobes[5:5];
    assign _2646 = f_strobes[4:4];
    assign _2645 = f_strobes[3:3];
    assign _2644 = f_strobes[2:2];
    assign _2643 = f_strobes[1:1];
    assign _6026 = ~ _3057;
    assign _6019 = _3058 & _6018;
    assign _7276 = _6019 ? _3066 : g_ck_slot;
    assign _6012 = _4001 | _3037;
    assign _6013 = _6012 | _3024;
    assign _6014 = _6013 | _3986;
    assign _7278 = _6014 ? _1936 : _7276;
    assign _319 = _7278;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_ck_slot <= _1936;
        else
            g_ck_slot <= _319;
    end
    assign _7979 = ~ _2781;
    assign _7980 = _475 & _7979;
    assign _7981 = _7980 | _3042;
    assign _7984 = _7981 ? _2168 : _2169;
    assign _7972 = ~ _3066;
    assign _7973 = _3058 & _7972;
    assign _7974 = _1244 | _7973;
    assign _7975 = _7974 | _7964;
    assign _7977 = _7975 ? _2169 : _7971;
    assign _7958 = g_run + _3714;
    assign _7955 = g_run + _3714;
    assign _7951 = vdd == g_last_0;
    assign _7949 = g_run == _1944;
    assign _7950 = ~ _7949;
    assign _7952 = _7950 & _7951;
    assign _7956 = _7952 ? _7955 : _3714;
    assign _7947 = _457 == _2169;
    assign _7959 = _7947 ? _7958 : _7956;
    assign _7960 = _7959 == _325;
    assign _7941 = g_run + _3714;
    assign _7937 = gnd == g_last_0;
    assign _7935 = g_run == _1944;
    assign _7936 = ~ _7935;
    assign _7938 = _7936 & _7937;
    assign _7942 = _7938 ? _7941 : _3714;
    assign _7933 = _457 == _2169;
    assign _7944 = _7933 ? _1944 : _7942;
    assign _7945 = _7944 == _325;
    assign _7961 = _4026 ? _7960 : _7945;
    assign _7962 = _2976 & _7961;
    assign _7963 = ~ _7962;
    assign _7929 = g_left == _6854;
    assign _7927 = g_left == _736;
    assign _7930 = _6831 ? _7929 : _7927;
    assign _7922 = g_cnt + _8785;
    assign _7923 = _7922 == _3000;
    assign _7920 = g_cnt == _3000;
    assign _7924 = _3002 ? _7923 : _7920;
    assign _7918 = ~ _4035;
    assign _7916 = ~ g_hunt;
    assign _7917 = _2973 & _7916;
    assign _7919 = _7917 & _7918;
    assign _7925 = _7919 & _7924;
    assign _7931 = _7925 & _7930;
    assign _7964 = _7931 & _7963;
    assign _7966 = _7964 ? _3580 : _7915;
    assign _7968 = _4035 ? _3766 : _7966;
    assign _7912 = _3066 ? _7910 : _3580;
    assign _7906 = _2316 & _2800;
    assign _7908 = _7906 ? _2169 : g_mode;
    assign _7910 = _3044 ? _2169 : _7908;
    assign _7913 = _3058 ? _7912 : _7910;
    assign _7309 = _3066 ? _7308 : _7281;
    assign _7310 = _3058 ? _7309 : _7281;
    assign _320 = _7310;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7281 <= _1936;
        else
            _7281 <= _320;
    end
    assign _7322 = ~ _7308;
    assign _7320 = ~ f_lane1_out;
    assign _7321 = _7308 ? f_lane1_out : _7320;
    always @* begin
        case (_460)
        0:
            _7323 = _7308;
        1:
            _7323 = _7321;
        2:
            _7323 = _7322;
        default:
            _7323 = _7308;
        endcase
    end
    assign _7324 = _3066 ? _7323 : _3725;
    assign _7325 = _3058 ? _7324 : f_lane1_out;
    assign _7317 = ~ _3057;
    assign _7314 = _460 == _2169;
    assign _7311 = ~ _475;
    assign _7312 = _2318 & _7311;
    assign _7315 = _7312 & _7314;
    assign _7316 = _7315 & _2972;
    assign _7318 = _7316 & _7317;
    assign _7326 = _7318 ? _7281 : _7325;
    assign _7328 = _4001 ? _3725 : _7326;
    assign _7330 = _3037 ? _3725 : _7328;
    assign _7332 = _3024 ? _3725 : _7330;
    assign _7334 = _3986 ? _3725 : _7332;
    assign _321 = _7334;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _321;
    end
    assign _3999 = _2793 == f_lane1_out;
    assign _4000 = ~ _3999;
    assign _3993 = _460 == _2169;
    assign _3994 = ~ _3993;
    assign _3990 = ~ _465;
    assign _323 = host_lane1_readback;
    assign _3987 = ~ _475;
    assign _3988 = _2318 & _3987;
    assign _3989 = _3988 & _323;
    assign _3991 = _3989 & _3990;
    assign _3995 = _3991 & _3994;
    assign _3996 = _3995 & _2972;
    assign _4001 = _3996 & _4000;
    assign _7915 = _4001 ? _3766 : _7913;
    assign _2939 = _2933 == _2095;
    assign _2936 = _2852 == _2933;
    assign _2927 = _443[15:2];
    assign _2928 = { _3766,
                     _2927 };
    assign _2924 = _443[15:1];
    assign _2925 = { _1936,
                     _2924 };
    assign _2929 = _2925 + _2928;
    assign _2921 = _443[15:1];
    assign _2922 = { _1936,
                     _2921 };
    assign _2919 = _475 & _2802;
    assign _2930 = _2919 ? _2929 : _2922;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2933 <= _2095;
        else
            _2933 <= _2930;
    end
    assign _2934 = g_ph == _2933;
    assign _2918 = ~ _2917;
    assign _2935 = _2918 & _2934;
    assign _2937 = _2911 ? _2936 : _2935;
    assign _2940 = _2812 ? _2939 : _2937;
    assign _7898 = ~ _2891;
    assign _7896 = ~ _4015;
    assign _7894 = ~ _2781;
    assign _7895 = _2802 & _7894;
    assign _7897 = _7895 & _7896;
    assign _7899 = _7897 & _7898;
    assign _7892 = ~ _6802;
    assign _7893 = g_hunt & _7892;
    assign _7900 = _7893 & _7899;
    assign _7901 = _2982 ? _7900 : _7891;
    assign _4033 = _4026 == _4032;
    assign _4034 = ~ _4033;
    assign _325 = host_lane1_stuff_len;
    assign _7883 = g_run + _3714;
    assign _7884 = _4026 ? _7883 : _1944;
    assign _7879 = g_run + _3714;
    assign _7875 = _4026 == g_last_0;
    assign _7873 = g_run == _1944;
    assign _7874 = ~ _7873;
    assign _7876 = _7874 & _7875;
    assign _7880 = _7876 ? _7879 : _3714;
    assign _7871 = _457 == _2169;
    assign _7885 = _7871 ? _7884 : _7880;
    assign _7886 = _4035 ? _7869 : _7885;
    assign _7865 = g_run + _3714;
    assign _7866 = _7308 ? _7865 : _1944;
    assign _7861 = g_run + _3714;
    assign _7337 = _4035 ? _7336 : _4026;
    assign _7335 = _3066 ? _7308 : g_last_0;
    assign _7336 = _3058 ? _7335 : g_last_0;
    assign _7338 = _2973 ? _7337 : _7336;
    assign _7340 = _3024 ? _3725 : _7338;
    assign _326 = _7340;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_last_0 <= vdd;
        else
            g_last_0 <= _326;
    end
    assign _4031 = ~ g_last_0;
    assign _4028 = _457 == _2168;
    assign _4032 = _4028 ? _4031 : gnd;
    assign _7305 = _7297[7:7];
    assign _7304 = _7297[6:6];
    assign _7303 = _7297[5:5];
    assign _7302 = _7297[4:4];
    assign _7301 = _7297[3:3];
    assign _7300 = _7297[2:2];
    assign _7299 = _7297[1:1];
    assign _7295 = _7287[7:7];
    assign _7294 = _7287[6:6];
    assign _7293 = _7287[5:5];
    assign _7292 = _7287[4:4];
    assign _7291 = _7287[3:3];
    assign _7290 = _7287[2:2];
    assign _7289 = _7287[1:1];
    assign _7344 = _2328 ? _3888 : _7343;
    assign _327 = _7344;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7343 <= _2177;
        else
            _7343 <= _327;
    end
    assign _328 = _7343;
    assign _6558 = _6370 == _5714;
    assign _6559 = _6367 & _6558;
    assign _6556 = 9'b000000000;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6560 <= _6556;
        else
            if (_6559)
                _6560 <= _6360;
    end
    assign _6552 = _6370 == _5708;
    assign _6553 = _6367 & _6552;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6554 <= _6556;
        else
            if (_6553)
                _6554 <= _6360;
    end
    assign _6546 = _6370 == _5702;
    assign _6547 = _6367 & _6546;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6548 <= _6556;
        else
            if (_6547)
                _6548 <= _6360;
    end
    assign _6540 = _6370 == _5696;
    assign _6541 = _6367 & _6540;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6542 <= _6556;
        else
            if (_6541)
                _6542 <= _6360;
    end
    assign _6534 = _6370 == _5690;
    assign _6535 = _6367 & _6534;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6536 <= _6556;
        else
            if (_6535)
                _6536 <= _6360;
    end
    assign _6528 = _6370 == _5684;
    assign _6529 = _6367 & _6528;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6530 <= _6556;
        else
            if (_6529)
                _6530 <= _6360;
    end
    assign _6522 = _6370 == _5678;
    assign _6523 = _6367 & _6522;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6524 <= _6556;
        else
            if (_6523)
                _6524 <= _6360;
    end
    assign _6516 = _6370 == _5672;
    assign _6517 = _6367 & _6516;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6518 <= _6556;
        else
            if (_6517)
                _6518 <= _6360;
    end
    assign _6510 = _6370 == _5666;
    assign _6511 = _6367 & _6510;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6512 <= _6556;
        else
            if (_6511)
                _6512 <= _6360;
    end
    assign _6504 = _6370 == _5660;
    assign _6505 = _6367 & _6504;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6506 <= _6556;
        else
            if (_6505)
                _6506 <= _6360;
    end
    assign _6498 = _6370 == _5654;
    assign _6499 = _6367 & _6498;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6500 <= _6556;
        else
            if (_6499)
                _6500 <= _6360;
    end
    assign _6492 = _6370 == _5648;
    assign _6493 = _6367 & _6492;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6494 <= _6556;
        else
            if (_6493)
                _6494 <= _6360;
    end
    assign _6486 = _6370 == _5642;
    assign _6487 = _6367 & _6486;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6488 <= _6556;
        else
            if (_6487)
                _6488 <= _6360;
    end
    assign _6480 = _6370 == _5636;
    assign _6481 = _6367 & _6480;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6482 <= _6556;
        else
            if (_6481)
                _6482 <= _6360;
    end
    assign _6474 = _6370 == _5630;
    assign _6475 = _6367 & _6474;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6476 <= _6556;
        else
            if (_6475)
                _6476 <= _6360;
    end
    assign _6468 = _6370 == _5624;
    assign _6469 = _6367 & _6468;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6470 <= _6556;
        else
            if (_6469)
                _6470 <= _6360;
    end
    assign _6462 = _6370 == _5618;
    assign _6463 = _6367 & _6462;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6464 <= _6556;
        else
            if (_6463)
                _6464 <= _6360;
    end
    assign _6456 = _6370 == _5612;
    assign _6457 = _6367 & _6456;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6458 <= _6556;
        else
            if (_6457)
                _6458 <= _6360;
    end
    assign _6450 = _6370 == _5606;
    assign _6451 = _6367 & _6450;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6452 <= _6556;
        else
            if (_6451)
                _6452 <= _6360;
    end
    assign _6444 = _6370 == _5600;
    assign _6445 = _6367 & _6444;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6446 <= _6556;
        else
            if (_6445)
                _6446 <= _6360;
    end
    assign _6438 = _6370 == _5594;
    assign _6439 = _6367 & _6438;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6440 <= _6556;
        else
            if (_6439)
                _6440 <= _6360;
    end
    assign _6432 = _6370 == _5588;
    assign _6433 = _6367 & _6432;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6434 <= _6556;
        else
            if (_6433)
                _6434 <= _6360;
    end
    assign _6426 = _6370 == _5582;
    assign _6427 = _6367 & _6426;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6428 <= _6556;
        else
            if (_6427)
                _6428 <= _6360;
    end
    assign _6420 = _6370 == _5576;
    assign _6421 = _6367 & _6420;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6422 <= _6556;
        else
            if (_6421)
                _6422 <= _6360;
    end
    assign _6414 = _6370 == _5570;
    assign _6415 = _6367 & _6414;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6416 <= _6556;
        else
            if (_6415)
                _6416 <= _6360;
    end
    assign _6408 = _6370 == _5564;
    assign _6409 = _6367 & _6408;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6410 <= _6556;
        else
            if (_6409)
                _6410 <= _6360;
    end
    assign _6402 = _6370 == _5558;
    assign _6403 = _6367 & _6402;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6404 <= _6556;
        else
            if (_6403)
                _6404 <= _6360;
    end
    assign _6396 = _6370 == _5552;
    assign _6397 = _6367 & _6396;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6398 <= _6556;
        else
            if (_6397)
                _6398 <= _6360;
    end
    assign _6390 = _6370 == _5546;
    assign _6391 = _6367 & _6390;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6392 <= _6556;
        else
            if (_6391)
                _6392 <= _6360;
    end
    assign _6384 = _6370 == _5540;
    assign _6385 = _6367 & _6384;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6386 <= _6556;
        else
            if (_6385)
                _6386 <= _6360;
    end
    assign _6378 = _6370 == _4823;
    assign _6379 = _6367 & _6378;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6380 <= _6556;
        else
            if (_6379)
                _6380 <= _6360;
    end
    assign _7346 = _6370 + _4823;
    assign _7347 = _6367 ? _7346 : _6370;
    assign _329 = _7347;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6370 <= _4821;
        else
            _6370 <= _329;
    end
    assign _6372 = _6370 == _4821;
    assign _6373 = _6367 & _6372;
    assign _7403 = g_byte[7:1];
    assign _7404 = { _3954,
                     _7403 };
    assign _7401 = g_byte[6:0];
    assign _7402 = { _7401,
                     _3954 };
    assign _331 = host_lane0_lsb_first;
    assign _7405 = _331 ? _7404 : _7402;
    assign _7406 = _2691 ? _7405 : _7400;
    assign _7407 = _2682 ? _7406 : _7400;
    assign _7408 = _2662 ? _7407 : _7400;
    assign _7409 = _3963 ? _7400 : _7408;
    assign _3887 = _604[127:120];
    assign _3886 = _604[119:112];
    assign _3885 = _604[111:104];
    assign _3884 = _604[103:96];
    assign _3883 = _604[95:88];
    assign _3882 = _604[87:80];
    assign _3881 = _604[79:72];
    assign _3880 = _604[71:64];
    assign _3879 = _604[63:56];
    assign _3878 = _604[55:48];
    assign _3877 = _604[47:40];
    assign _3876 = _604[39:32];
    assign _3875 = _604[31:24];
    assign _3874 = _604[23:16];
    assign _3873 = _604[15:8];
    assign _3872 = _604[7:0];
    assign _2407 = f_pkt_addr0[11:0];
    assign _7348 = f_pkt_addr0[11:0];
    assign _7349 = f_pkt_acc0 ? _7348 : f_pkt_wa0;
    assign _332 = _7349;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_pkt_wa0 <= _2184;
        else
            f_pkt_wa0 <= _332;
    end
    assign _2408 = f_pkt_tx_req0 ? _2407 : f_pkt_wa0;
    assign _2401 = f_pkt_addr1[11:0];
    assign _7350 = f_pkt_addr1[11:0];
    assign _7351 = f_pkt_acc1 ? _7350 : f_pkt_wa1;
    assign _333 = _7351;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_pkt_wa1 <= _2184;
        else
            f_pkt_wa1 <= _333;
    end
    assign _2402 = f_pkt_tx_req1 ? _2401 : f_pkt_wa1;
    assign _7352 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _334 = _7352;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tb_wa <= _2184;
        else
            f_tb_wa <= _334;
    end
    assign _2396 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _3144 = ~ f_sweeping;
    assign _336 = host_pkt_addr;
    assign _3137 = { gnd,
                     _336 };
    assign _3138 = _3137 < _2294;
    assign _3139 = _338 & _3138;
    assign _338 = host_pkt_we;
    assign _7353 = _3145 ? _338 : _3172;
    assign _339 = _7353;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3172 <= _1936;
        else
            _3172 <= _339;
    end
    assign _7354 = ~ _3172;
    assign _7355 = f_pkt_gh & _7354;
    assign _340 = _7355;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3865 <= _1936;
        else
            _3865 <= _340;
    end
    assign _3164 = ~ f_tb_rv;
    assign _3162 = ~ f_tb_wv;
    assign _3163 = _3129 & _3162;
    assign _3165 = _3163 & _3164;
    assign f_pkt_gh = _3165 & f_pkt_host_v;
    assign _7362 = f_pkt_gh ? _1936 : f_pkt_host_v;
    assign _7364 = _3145 ? _3725 : _7362;
    assign _7366 = f_spec_we ? _1936 : _7364;
    assign _341 = _7366;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_pkt_host_v <= _1936;
        else
            f_pkt_host_v <= _341;
    end
    assign _7367 = f_pkt_host_v | _3865;
    assign _342 = _7367;
    assign _3140 = _342 | _3139;
    assign _3141 = _344 & _3140;
    assign _3142 = ~ _3141;
    assign _344 = host_pkt_req;
    assign _3143 = _344 & _3142;
    assign _3145 = _3143 & _3144;
    assign _7368 = _3145 ? _336 : _2361;
    assign _345 = _7368;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2361 <= _2184;
        else
            _2361 <= _345;
    end
    assign _3178 = ~ f_tb_wv;
    assign _3179 = _3129 & _3178;
    assign f_tb_rd = _3179 & f_tb_rv;
    assign _7370 = f_tb_rd ? _1936 : f_tb_rv;
    assign _7372 = _7101 ? _3725 : _7370;
    assign _7111 = f_stop_me | _640;
    assign _7112 = _3115 & _7111;
    assign _7374 = _7112 ? _1936 : _7372;
    assign _7375 = _3818 ? _578 : _7374;
    assign _346 = _7375;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tb_rv <= _1936;
        else
            f_tb_rv <= _346;
    end
    assign _7387 = f_tb_wr ? _1936 : f_tb_wv;
    assign _3127 = f_pkt_tx_req1 | _2349;
    assign _3128 = ~ _3127;
    assign _3124 = f_pkt_tx_req0 | _2303;
    assign _3125 = ~ _3124;
    assign _3126 = _2257 & _3125;
    assign _3129 = _3126 & _3128;
    assign f_tb_wr = _3129 & f_tb_wv;
    assign _3123 = ~ f_tb_wv;
    assign _3131 = _3123 | f_tb_wr;
    assign _2385 = 4'b0101;
    assign _2386 = _348 < _2385;
    assign _2387 = ~ _2386;
    assign _2382 = 4'b0110;
    assign _2383 = _348 < _2382;
    assign _2384 = ~ _2383;
    assign _2379 = 4'b0111;
    assign _2380 = _348 < _2379;
    assign _2381 = ~ _2380;
    assign _2376 = 4'b1000;
    assign _2377 = _348 < _2376;
    assign _2378 = ~ _2377;
    assign _2373 = 4'b1001;
    assign _2374 = _348 < _2373;
    assign _2375 = ~ _2374;
    assign _2370 = 4'b1010;
    assign _2371 = _348 < _2370;
    assign _2372 = ~ _2371;
    assign _2367 = 4'b1011;
    assign _348 = host_tbl_size;
    assign _2368 = _348 < _2367;
    assign _2369 = ~ _2368;
    assign _2389 = { _2369,
                     _2372,
                     _2375,
                     _2378,
                     _2381,
                     _2384,
                     _2387,
                     _3824 };
    assign _2365 = 11'b00000000000;
    assign _7378 = f_tb_ptr[2:0];
    assign _7379 = { _7378,
                     f_rx_sr };
    assign _7376 = 11'b00000000001;
    assign _7377 = f_tb_ptr + _7376;
    assign _7380 = f_tb_addr ? _7379 : _7377;
    assign _7382 = f_tb_home ? _2365 : _7380;
    assign _3570 = f_w_rx_pin[1:0];
    assign _3572 = _3570 == _2169;
    assign f_tb_addr = _3452 & _3572;
    assign _3566 = f_w_rx_pin[1:0];
    assign _3568 = _3566 == _2168;
    assign f_tb_home = _3452 & _3568;
    assign _3574 = f_tb_home | f_tb_addr;
    assign _3575 = _3574 | f_tb_load;
    assign _3576 = _3575 | f_tb_store;
    assign _7101 = _3576 & _3115;
    assign _7383 = _7101 ? _7382 : f_tb_ptr;
    assign _3818 = f_start_ok & _3115;
    assign _7385 = _3818 ? _2365 : _7383;
    assign _349 = _7385;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tb_ptr <= _2365;
        else
            f_tb_ptr <= _349;
    end
    assign _2390 = f_tb_ptr & _2389;
    assign _2391 = { gnd,
                     _2390 };
    assign _351 = host_tbl_base;
    assign _2363 = { _351,
                     _3687 };
    assign f_tb_addr_now = _2363 | _2391;
    assign _3119 = { gnd,
                     f_tb_addr_now };
    assign _3120 = _3119 < _2294;
    assign _3121 = ~ _3120;
    assign _353 = host_tbl_ro;
    assign _3117 = ~ _353;
    assign _3112 = _571[4:4];
    assign _3113 = _3112 ^ f_slot;
    assign _3114 = _659 & _3113;
    assign _3115 = ~ _3114;
    assign _3116 = f_tb_store & _3115;
    assign _3118 = _3116 & _3117;
    assign _3122 = _3118 & _3121;
    assign f_tb_acc = _3122 & _3131;
    assign _7389 = f_tb_acc ? _3725 : _7387;
    assign _7391 = f_spec_we ? _1936 : _7389;
    assign _354 = _7391;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_tb_wv <= _1936;
        else
            f_tb_wv <= _354;
    end
    assign _2358 = f_tb_wv | f_tb_rv;
    assign _2397 = _2358 ? _2396 : _2361;
    assign _2403 = f_pkt_g1 ? _2402 : _2397;
    assign _2409 = f_pkt_g0 ? _2408 : _2403;
    assign _7392 = _2409[3:0];
    assign _355 = _7392;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3871 <= _3687;
        else
            _3871 <= _355;
    end
    always @* begin
        case (_3871)
        0:
            _3888 = _3872;
        1:
            _3888 = _3873;
        2:
            _3888 = _3874;
        3:
            _3888 = _3875;
        4:
            _3888 = _3876;
        5:
            _3888 = _3877;
        6:
            _3888 = _3878;
        7:
            _3888 = _3879;
        8:
            _3888 = _3880;
        9:
            _3888 = _3881;
        10:
            _3888 = _3882;
        11:
            _3888 = _3883;
        12:
            _3888 = _3884;
        13:
            _3888 = _3885;
        14:
            _3888 = _3886;
        default:
            _3888 = _3887;
        endcase
    end
    assign _7396 = _2277 ? _3888 : _7395;
    assign _356 = _7396;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7395 <= _2177;
        else
            _7395 <= _356;
    end
    assign _357 = _7395;
    assign _7172 = ~ _566;
    assign _7173 = _550 & _7172;
    assign _7174 = _7173 ? _357 : _6562;
    assign _7176 = _3602 ? _2175 : _7174;
    assign _7177 = _3590 ? _7176 : g_byte;
    assign _7397 = g_data_left_0 ? _7177 : g_byte;
    assign _7398 = _2661 ? g_byte : _7397;
    assign _7399 = _2746 ? _7398 : g_byte;
    assign _7400 = _2738 ? _7399 : g_byte;
    assign _7410 = _2653 ? _7409 : _7400;
    assign _358 = _7410;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_byte <= _2177;
        else
            g_byte <= _358;
    end
    assign _7418 = _7417 ? g_byte_0 : _7415;
    assign _7416 = _7412 ? g_byte_0 : _7415;
    assign _7419 = _4111 ? _7418 : _7416;
    assign _359 = _7419;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7415 <= _2177;
        else
            _7415 <= _359;
    end
    assign _7524 = _4092 ? _7415 : g_byte_0;
    assign _7427 = _7426 ? f_eng_d : _7424;
    assign _7425 = _7421 ? f_eng_d : _7424;
    assign _7428 = _4154 ? _7427 : _7425;
    assign _7429 = _376 ? _7424 : _7428;
    assign _360 = _7429;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7424 <= _2177;
        else
            _7424 <= _360;
    end
    assign _6346 = f_rx_sr[0:0];
    assign _6348 = { _6346,
                     _2164 };
    assign _6344 = f_rx_sr[7:7];
    assign _6345 = { _2164,
                     _6344 };
    assign _6349 = f_rx_msb ? _6348 : _6345;
    assign _6339 = f_rx_sr[1:0];
    assign _6341 = { _6339,
                     _736 };
    assign _6337 = f_rx_sr[7:6];
    assign _6338 = { _736,
                     _6337 };
    assign _6342 = f_rx_msb ? _6341 : _6338;
    assign _6332 = f_rx_sr[2:0];
    assign _6334 = { _6332,
                     _4821 };
    assign _6330 = f_rx_sr[7:5];
    assign _6331 = { _4821,
                     _6330 };
    assign _6335 = f_rx_msb ? _6334 : _6331;
    assign _6325 = f_rx_sr[3:0];
    assign _6327 = { _6325,
                     _3687 };
    assign _6323 = f_rx_sr[7:4];
    assign _6324 = { _3687,
                     _6323 };
    assign _6328 = f_rx_msb ? _6327 : _6324;
    assign _6318 = f_rx_sr[4:0];
    assign _6320 = { _6318,
                     _1944 };
    assign _6316 = f_rx_sr[7:3];
    assign _6317 = { _1944,
                     _6316 };
    assign _6321 = f_rx_msb ? _6320 : _6317;
    assign _6311 = f_rx_sr[5:0];
    assign _6313 = { _6311,
                     _3766 };
    assign _6309 = f_rx_sr[7:2];
    assign _6310 = { _3766,
                     _6309 };
    assign _6314 = f_rx_msb ? _6313 : _6310;
    assign _6304 = f_rx_sr[6:0];
    assign _6306 = { _6304,
                     _1936 };
    assign _6302 = f_rx_sr[7:1];
    assign _6303 = { _1936,
                     _6302 };
    assign _6307 = f_rx_msb ? _6306 : _6303;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7444 <= _1936;
        else
            _7444 <= _7441;
    end
    assign _7433 = f_a_rx_op == _2169;
    assign _7435 = _7433 ? _3725 : f_rx_msb;
    assign _7431 = f_a_rx_op == _2168;
    assign _7437 = _7431 ? _1936 : _7435;
    assign _7438 = f_act_en ? _7437 : f_rx_msb;
    assign _361 = _7438;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7441 <= _1936;
        else
            _7441 <= _361;
    end
    assign _7445 = _659 ? _7444 : _7441;
    assign f_rx_msb = _7445;
    assign _6300 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _6298 = f_rx_n[2:0];
    assign _6299 = _1944 - _6298;
    always @* begin
        case (_6299)
        0:
            _6350 = _6300;
        1:
            _6350 = _6307;
        2:
            _6350 = _6314;
        3:
            _6350 = _6321;
        4:
            _6350 = _6328;
        5:
            _6350 = _6335;
        6:
            _6350 = _6342;
        default:
            _6350 = _6349;
        endcase
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7473 <= _2177;
        else
            _7473 <= _7470;
    end
    assign _7463 = _7021[3:0];
    assign _7462 = f_rx_sr[3:0];
    assign _7464 = { _7462,
                     _7463 };
    assign _7460 = _7021[1:0];
    assign _7459 = f_rx_sr[5:0];
    assign _7461 = { _7459,
                     _7460 };
    assign _7457 = _7021[0:0];
    assign _7456 = f_rx_sr[6:0];
    assign _7458 = { _7456,
                     _7457 };
    always @* begin
        case (_7015)
        0:
            _7465 = _7458;
        1:
            _7465 = _7461;
        2:
            _7465 = _7464;
        default:
            _7465 = _7021;
        endcase
    end
    assign _7453 = f_rx_sr[7:4];
    assign _7452 = _7021[3:0];
    assign _7454 = { _7452,
                     _7453 };
    assign _7450 = f_rx_sr[7:2];
    assign _7449 = _7021[1:0];
    assign _7451 = { _7449,
                     _7450 };
    assign _7447 = f_rx_sr[7:1];
    always @* begin
        case (_7015)
        0:
            _7020 = _4085;
        1:
            _7020 = _3401;
        2:
            _7020 = _3402;
        default:
            _7020 = _2175;
        endcase
    end
    assign _7003 = _7001[7:4];
    assign _7004 = { _3687,
                     _7003 };
    assign _6999 = _6997[7:2];
    assign _7000 = { _3766,
                     _6999 };
    assign _6995 = _6993[7:1];
    assign _6996 = { _1936,
                     _6995 };
    assign _364 = host_rx_inv;
    assign _6990 = { _364,
                     _364 };
    assign _6991 = { _6990,
                     _6990 };
    assign _6992 = { _6991,
                     _6991 };
    assign _6993 = f_pins_s ^ _6992;
    assign _6989 = _6986[0:0];
    assign _6997 = _6989 ? _6996 : _6993;
    assign _6988 = _6986[1:1];
    assign _7001 = _6988 ? _7000 : _6997;
    assign _6987 = _6986[2:2];
    assign _7005 = _6987 ? _7004 : _7001;
    assign _7021 = _7005 & _7020;
    assign _7446 = _7021[0:0];
    assign _7448 = { _7446,
                     _7447 };
    always @* begin
        case (_7015)
        0:
            _7455 = _7448;
        1:
            _7455 = _7451;
        2:
            _7455 = _7454;
        default:
            _7455 = _7021;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _7466 = f_rx_sr;
        1:
            _7466 = _7455;
        2:
            _7466 = _7465;
        default:
            _7466 = f_rx_sr;
        endcase
    end
    assign _7467 = f_act_en ? _7466 : f_rx_sr;
    assign _365 = _7467;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7470 <= _2177;
        else
            _7470 <= _365;
    end
    assign _7474 = _659 ? _7473 : _7470;
    assign f_rx_sr = _7474;
    assign _6351 = f_partial ? _6350 : f_rx_sr;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_eng_d <= _2177;
        else
            f_eng_d <= _6351;
    end
    assign _7426 = f_eng_wait & f_eng_push;
    assign _7514 = _7426 ? f_eng_wait : _1936;
    assign _7420 = ~ f_eng_wait;
    assign _7421 = _7420 & f_eng_push;
    assign _7512 = _7421 ? _3725 : f_eng_wait;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7501 <= _3687;
        else
            _7501 <= _7498;
    end
    assign _7490 = _7488[3:0];
    assign _7013 = _368[4:3];
    assign _368 = host_rx_group;
    assign _7010 = _368[2:0];
    assign _6986 = _6985[2:0];
    assign _7011 = _6986 == _7010;
    assign _7014 = _7011 ? _7013 : _3766;
    assign _6984 = _370[39:35];
    assign _6983 = _370[34:30];
    assign _6982 = _370[29:25];
    assign _6981 = _370[24:20];
    assign _6980 = _370[19:15];
    assign _6979 = _370[14:10];
    assign _6978 = _370[9:5];
    assign _370 = host_rx_map;
    assign _6977 = _370[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6985 = _6977;
        1:
            _6985 = _6978;
        2:
            _6985 = _6979;
        3:
            _6985 = _6980;
        4:
            _6985 = _6981;
        5:
            _6985 = _6982;
        6:
            _6985 = _6983;
        default:
            _6985 = _6984;
        endcase
    end
    assign _7006 = _6985[4:3];
    assign _7008 = _7006 == _3766;
    assign _7009 = ~ _7008;
    assign _7015 = _7009 ? _7006 : _7014;
    always @* begin
        case (_7015)
        0:
            _7487 = _4823;
        1:
            _7487 = _5540;
        2:
            _7487 = _5552;
        default:
            _7487 = _5576;
        endcase
    end
    assign _7482 = { gnd,
                     f_rx_n };
    assign _7488 = _7482 + _7487;
    assign _7489 = _5576 < _7488;
    assign _7492 = _7489 ? _2376 : _7490;
    assign _7478 = f_a_rx_op == _3580;
    assign _7480 = _7478 ? _3687 : f_rx_n;
    assign _7476 = f_a_rx_op == _2169;
    assign _7493 = _7476 ? _7492 : _7480;
    assign _7475 = f_a_rx_op == _2168;
    assign _7494 = _7475 ? _7492 : _7493;
    assign _7495 = f_act_en ? _7494 : f_rx_n;
    assign _371 = _7495;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7498 <= _3687;
        else
            _7498 <= _371;
    end
    assign _7502 = _659 ? _7501 : _7498;
    assign f_rx_n = _7502;
    assign _3480 = f_rx_n == _3687;
    assign _3481 = ~ _3480;
    assign _3476 = f_w_rx_pin[0:0];
    assign _3475 = ~ f_entry_now;
    assign f_partial = _3475 & _3476;
    assign _3478 = ~ f_partial;
    assign _3482 = _3478 | _3481;
    assign _3109 = f_w_rx_op == _3580;
    assign _3101 = f_w_rx_pin[2:2];
    assign _3102 = _578 & _3101;
    assign _3110 = _3102 & _3109;
    assign f_tb_store = _3110 & _2127;
    assign _3473 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _3766 : f_w_rx_op;
    assign _3471 = f_a_rx_op == _3580;
    assign _3472 = f_act_en & _3471;
    assign _3474 = _3472 & _3473;
    assign _3483 = _3474 & _3482;
    assign _4144 = _3483 & _1163;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_eng_push <= _1936;
        else
            f_eng_push <= _4144;
    end
    assign _4153 = f_eng_wait | f_eng_push;
    assign _4150 = _4092 | _4107;
    assign _4151 = ~ _4150;
    assign _4149 = ~ _4060;
    assign _4152 = _4149 & _4151;
    assign _4154 = _4152 & _4153;
    assign _7515 = _4154 ? _7514 : _7512;
    assign _1160 = _571[1:1];
    assign _1161 = _1160 ^ f_slot;
    assign _1162 = _659 & _1161;
    assign _1163 = ~ _1162;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7509 <= _1936;
        else
            _7509 <= _1163;
    end
    assign _374 = host_rx_commit;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7505 <= _1936;
        else
            _7505 <= f_viol_now;
    end
    assign _375 = _7505;
    assign _7506 = _375 & _374;
    assign _7510 = _7506 & _7509;
    assign _376 = _7510;
    assign _7517 = _376 ? _1936 : _7515;
    assign _377 = _7517;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_eng_wait <= _1936;
        else
            f_eng_wait <= _377;
    end
    assign _7523 = f_eng_wait ? _7424 : f_eng_d;
    assign _7417 = _4092 & _4107;
    assign _7521 = _7417 ? _4092 : _1936;
    assign _4102 = _571[3:3];
    assign _4101 = _571[0:0];
    assign _4103 = _4101 ^ _4102;
    assign _4104 = _659 & _4103;
    assign _4105 = ~ _4104;
    assign _4097 = _571[3:3];
    assign _4096 = _571[1:1];
    assign _4098 = _4096 ^ _4097;
    assign _4099 = _659 & _4098;
    assign _4100 = ~ _4099;
    assign _4106 = _574 ? _4105 : _4100;
    assign _4093 = _454 & _475;
    assign _4094 = ~ _4093;
    assign _4095 = _3084 & _4094;
    assign _4107 = _4095 & _4106;
    assign _7411 = ~ _4092;
    assign _7412 = _7411 & _4107;
    assign _7519 = _7412 ? _3725 : _4092;
    assign _7522 = _4111 ? _7521 : _7519;
    assign _378 = _7522;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4092 <= _1936;
        else
            _4092 <= _378;
    end
    assign _4110 = _4092 | _4107;
    assign _4109 = ~ _4060;
    assign _4111 = _4109 & _4110;
    assign _7525 = _4111 ? _7524 : _7523;
    assign _7526 = _4060 ? g_byte : _7525;
    assign _379 = _7526;
    assign _380 = _379;
    assign _6359 = { gnd,
                     _380 };
    assign _382 = host_tx_data;
    assign _384 = host_tx_mark;
    assign _6358 = { _384,
                     _382 };
    assign _6360 = _575 ? _6359 : _6358;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6374 <= _6556;
        else
            if (_6373)
                _6374 <= _6360;
    end
    assign _7531 = _6357 + _4823;
    assign _7528 = ~ f_tx_empty;
    assign _4623 = ~ _475;
    assign _4624 = _454 & _4623;
    assign _4625 = ~ _4624;
    assign _4626 = _4622 & _4625;
    assign _4616 = ~ _566;
    assign _4617 = _550 & _4616;
    assign _4618 = ~ _4617;
    assign _4619 = _4615 & _4618;
    assign _4627 = _4619 | _4626;
    assign _1148 = _571[0:0];
    assign _1153 = _1148 ^ f_slot;
    assign _1154 = _659 & _1153;
    assign _1155 = ~ _1154;
    assign _4600 = ~ f_tb_load;
    assign _3444 = f_a_tx_op == _2169;
    assign _3442 = f_a_tx_op == _2168;
    assign _3445 = _3442 | _3444;
    assign _4599 = f_act_en & _3445;
    assign _4601 = _4599 & _4600;
    assign _4602 = _4601 & _1155;
    assign _7527 = _4602 | _4627;
    assign _385 = _7527;
    assign _7529 = _385 & _7528;
    assign _7532 = _7529 ? _7531 : _6357;
    assign _386 = _7532;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _6357 <= _4821;
        else
            _6357 <= _386;
    end
    always @* begin
        case (_6357)
        0:
            _6561 = _6374;
        1:
            _6561 = _6380;
        2:
            _6561 = _6386;
        3:
            _6561 = _6392;
        4:
            _6561 = _6398;
        5:
            _6561 = _6404;
        6:
            _6561 = _6410;
        7:
            _6561 = _6416;
        8:
            _6561 = _6422;
        9:
            _6561 = _6428;
        10:
            _6561 = _6434;
        11:
            _6561 = _6440;
        12:
            _6561 = _6446;
        13:
            _6561 = _6452;
        14:
            _6561 = _6458;
        15:
            _6561 = _6464;
        16:
            _6561 = _6470;
        17:
            _6561 = _6476;
        18:
            _6561 = _6482;
        19:
            _6561 = _6488;
        20:
            _6561 = _6494;
        21:
            _6561 = _6500;
        22:
            _6561 = _6506;
        23:
            _6561 = _6512;
        24:
            _6561 = _6518;
        25:
            _6561 = _6524;
        26:
            _6561 = _6530;
        27:
            _6561 = _6536;
        28:
            _6561 = _6542;
        29:
            _6561 = _6548;
        30:
            _6561 = _6554;
        default:
            _6561 = _6560;
        endcase
    end
    assign _6562 = _6561[7:0];
    assign _7282 = ~ _475;
    assign _7283 = _454 & _7282;
    assign _7284 = _7283 ? _328 : _6562;
    assign _7286 = _3650 ? _2175 : _7284;
    assign _7539 = g_byte_0[7:1];
    assign _7540 = { _4026,
                     _7539 };
    assign _7537 = g_byte_0[6:0];
    assign _7538 = { _7537,
                     _4026 };
    assign _7541 = _389 ? _7540 : _7538;
    assign _7542 = _3011 ? _7541 : _7536;
    assign _7543 = _3002 ? _7542 : _7536;
    assign _7544 = _2982 ? _7543 : _7536;
    assign _7545 = _4035 ? _7536 : _7544;
    assign _7533 = g_data_left ? _7287 : g_byte_0;
    assign _7534 = _2981 ? g_byte_0 : _7533;
    assign _7535 = _3066 ? _7534 : g_byte_0;
    assign _7536 = _3058 ? _7535 : g_byte_0;
    assign _7546 = _2973 ? _7545 : _7536;
    assign _387 = _7546;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_byte_0 <= _2177;
        else
            g_byte_0 <= _387;
    end
    assign _7287 = _3638 ? _7286 : g_byte_0;
    assign _7288 = _7287[0:0];
    assign _7296 = { _7288,
                     _7289,
                     _7290,
                     _7291,
                     _7292,
                     _7293,
                     _7294,
                     _7295 };
    assign _389 = host_lane1_lsb_first;
    assign _7297 = _389 ? _7287 : _7296;
    assign _7298 = _7297[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _7306 = _7298;
        1:
            _7306 = _7299;
        2:
            _7306 = _7300;
        3:
            _7306 = _7301;
        4:
            _7306 = _7302;
        5:
            _7306 = _7303;
        6:
            _7306 = _7304;
        default:
            _7306 = _7305;
        endcase
    end
    assign _391 = host_lane1_crc_inv;
    assign _393 = host_lane1_init;
    assign _7582 = g_crc_0[30:0];
    assign _7584 = { _7582,
                     _1936 };
    assign _7575 = g_crc_0[31:31];
    assign _7576 = _4026 ^ _7575;
    assign _7578 = _7576 ? _395 : _4417;
    assign _7572 = g_crc_0[30:0];
    assign _7574 = { _7572,
                     _1936 };
    assign _7579 = _7574 ^ _7578;
    assign _7568 = g_cnt[5:0];
    assign _7569 = _7568 < _421;
    assign _7570 = ~ _7569;
    assign _7563 = g_cnt[15:6];
    assign _7565 = _7563 == _1948;
    assign _7566 = ~ _7565;
    assign _7562 = ~ _447;
    assign _7567 = _7562 | _7566;
    assign _7571 = _7567 | _7570;
    assign _7580 = _7571 ? _7579 : _7561;
    assign _7581 = _3002 ? _7580 : _7561;
    assign _7585 = _6831 ? _7584 : _7581;
    assign _7586 = _2982 ? _7585 : _7561;
    assign _7587 = _4035 ? _7561 : _7586;
    assign _395 = host_lane1_poly;
    assign _7553 = g_crc_0[31:31];
    assign _7554 = _7308 ^ _7553;
    assign _7556 = _7554 ? _395 : _4417;
    assign _7550 = g_crc_0[30:0];
    assign _7552 = { _7550,
                     _1936 };
    assign _7557 = _7552 ^ _7556;
    assign _7547 = g_crc_0[30:0];
    assign _7549 = { _7547,
                     _1936 };
    assign _7558 = g_data_left ? _7557 : _7549;
    assign _7559 = _2981 ? g_crc_0 : _7558;
    assign _7560 = _3066 ? _7559 : g_crc_0;
    assign _7561 = _3058 ? _7560 : g_crc_0;
    assign _7588 = _2973 ? _7587 : _7561;
    assign _7589 = _3024 ? _393 : _7588;
    assign _7591 = _3986 ? _4417 : _7589;
    assign _396 = _7591;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_crc_0 <= _4417;
        else
            g_crc_0 <= _396;
    end
    assign _6835 = g_crc_0[31:31];
    assign _6836 = _6835 ^ _391;
    assign _7307 = g_data_left ? _7306 : _6836;
    assign _7308 = _2981 ? _4032 : _7307;
    assign _7857 = _7308 == g_last_0;
    assign _7855 = g_run == _1944;
    assign _7856 = ~ _7855;
    assign _7858 = _7856 & _7857;
    assign _7862 = _7858 ? _7861 : _3714;
    assign _7853 = _457 == _2169;
    assign _7867 = _7853 ? _7866 : _7862;
    assign _7868 = _3066 ? _7867 : g_run;
    assign _2969 = f_strobes[7:7];
    assign _2968 = f_strobes[6:6];
    assign _2967 = f_strobes[5:5];
    assign _2966 = f_strobes[4:4];
    assign _2965 = f_strobes[3:3];
    assign _2964 = f_strobes[2:2];
    assign _2963 = f_strobes[1:1];
    assign _2962 = f_strobes[0:0];
    assign _398 = host_lane1_samp_dly;
    always @* begin
        case (_398)
        0:
            f_samp1 = _2962;
        1:
            f_samp1 = _2963;
        2:
            f_samp1 = _2964;
        3:
            f_samp1 = _2965;
        4:
            f_samp1 = _2966;
        5:
            f_samp1 = _2967;
        6:
            f_samp1 = _2968;
        default:
            f_samp1 = _2969;
        endcase
    end
    assign _2959 = ~ _2953;
    assign _2960 = _2956 & _2959;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2956 <= _1936;
        else
            _2956 <= _2953;
    end
    assign _2957 = ~ _2956;
    assign _2949 = _690[7:7];
    assign _2948 = _690[6:6];
    assign _2947 = _690[5:5];
    assign _2946 = _690[4:4];
    assign _2945 = _690[3:3];
    assign _2944 = _690[2:2];
    assign _2943 = _690[1:1];
    assign _2942 = _690[0:0];
    assign _400 = host_lane1_clk_pin;
    always @* begin
        case (_400)
        0:
            _2950 = _2942;
        1:
            _2950 = _2943;
        2:
            _2950 = _2944;
        3:
            _2950 = _2945;
        4:
            _2950 = _2946;
        5:
            _2950 = _2947;
        6:
            _2950 = _2948;
        default:
            _2950 = _2949;
        endcase
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2953 <= _1936;
        else
            _2953 <= _2950;
    end
    assign _2958 = _2953 & _2957;
    assign _402 = host_lane1_clk_edge;
    assign _2961 = _402 ? _2960 : _2958;
    assign _2971 = _2780 ? f_samp1 : _2961;
    assign _3053 = g_ph == _2095;
    assign _3050 = ~ _2917;
    assign _3049 = ~ _2911;
    assign _3051 = _3049 & _3050;
    assign _3054 = _3051 & _3053;
    assign _3055 = _2812 ? vdd : _3054;
    assign _3048 = ~ _2808;
    assign _3056 = _3048 & _3055;
    assign _3057 = _2781 ? _2971 : _3056;
    assign _3046 = ~ _475;
    assign _7850 = ~ _2343;
    assign _2341 = f_pkt_addr1 < _2294;
    assign _2342 = ~ _2341;
    assign _2336 = { gnd,
                     _2333 };
    assign _404 = host_pkt1_start;
    assign _2335 = { gnd,
                     _404 };
    assign f_pkt_addr1 = _2335 + _2336;
    assign _2338 = f_pkt_addr1[12:12];
    assign _2339 = ~ _2338;
    assign _406 = host_pkt1_len;
    assign _7609 = 12'b000000000001;
    assign _7610 = _2333 + _7609;
    assign _7607 = _2333 + _7609;
    assign _7605 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7608 = _7605 ? _7607 : _2333;
    assign _2345 = _454 & _475;
    assign _2349 = _2345 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _2349;
    assign _7593 = f_pkt_wr1 ? _1936 : f_pkt_wv1;
    assign _7595 = f_pkt_acc1 ? _3725 : _7593;
    assign _7597 = f_spec_we ? _1936 : _7595;
    assign _407 = _7597;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_pkt_wv1 <= _1936;
        else
            f_pkt_wv1 <= _407;
    end
    assign _3087 = ~ f_pkt_wv1;
    assign _3089 = _3087 | f_pkt_wr1;
    assign _3085 = _454 & _475;
    assign _3079 = ~ g_rx_push;
    assign _3073 = g_bitpos + _3714;
    assign _3068 = ~ _2981;
    assign g_tx_bit_0 = _3058 & _3066;
    assign _3069 = g_tx_bit_0 & _3068;
    assign _3070 = _3069 & g_data_left;
    assign _3071 = _3011 | _3070;
    assign _3074 = _3071 ? _3073 : g_bitpos;
    assign _3076 = _3074 == _1944;
    assign _3077 = ~ _3076;
    assign _3039 = ~ _429;
    assign _3038 = _3037 & _475;
    assign _3040 = _3038 & _3039;
    assign _3078 = _3040 & _3077;
    assign _3080 = _3078 & _3079;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3083 <= _1936;
        else
            _3083 <= _3080;
    end
    assign _3025 = _3024 & _429;
    assign _3026 = ~ _3025;
    assign _3016 = g_bitpos == _3556;
    assign g_rx_push = _3011 & _3016;
    assign _3027 = g_rx_push & _3026;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_push_r <= _1936;
        else
            g_push_r <= _3027;
    end
    assign _3084 = g_push_r | _3083;
    assign f_pkt_push1 = _3084 & _3085;
    assign _3090 = f_pkt_push1 & _3089;
    assign f_pkt_acc1 = _3090 & _2343;
    assign _7611 = f_pkt_acc1 ? _7610 : _7608;
    assign _7613 = _7604 ? _2184 : _7611;
    assign _408 = _7613;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2333 <= _2184;
        else
            _2333 <= _408;
    end
    assign _2334 = _2333 < _406;
    assign _2340 = _2334 & _2339;
    assign _2343 = _2340 & _2342;
    assign _2329 = ~ _2328;
    assign _2324 = ~ _2323;
    assign _2319 = _2316 | _2318;
    assign _7639 = _7604 ? _3725 : _2313;
    assign _7641 = _7637 ? _1936 : _7639;
    assign _409 = _7641;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2313 <= _1936;
        else
            _2313 <= _409;
    end
    assign _2309 = ~ _475;
    assign _2310 = _454 & _2309;
    assign _2314 = _2310 & _2313;
    assign _2320 = _2314 & _2319;
    assign _2325 = _2320 & _2324;
    assign _2330 = _2325 & _2329;
    assign f_pkt_tx_req1 = _2330 & _2343;
    assign _2350 = f_pkt_tx_req1 | _2349;
    assign _2306 = f_pkt_tx_req0 | _2303;
    assign _2307 = ~ _2306;
    assign _2308 = _2257 & _2307;
    assign f_pkt_g1 = _2308 & _2350;
    assign _7642 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7644 = _7604 ? _1936 : _7642;
    assign _7646 = _7637 ? _1936 : _7644;
    assign _410 = _7646;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2328 <= _1936;
        else
            _2328 <= _410;
    end
    assign _7843 = _2328 ? _3725 : _2323;
    assign _411 = _2323;
    assign _3649 = ~ _411;
    assign _3643 = _571[3:3];
    assign _3642 = _571[0:0];
    assign _3644 = _3642 ^ _3643;
    assign _3645 = _659 & _3644;
    assign _3646 = ~ _3645;
    assign _3647 = ~ _3646;
    assign _3648 = f_tx_empty | _3647;
    assign _3640 = ~ _475;
    assign _3641 = _454 & _3640;
    assign _3650 = _3641 ? _3649 : _3648;
    assign _4621 = ~ _3650;
    assign _7654 = g_bitpos + _3714;
    assign _3007 = g_cnt[5:0];
    assign _3008 = _3007 < _419;
    assign _3009 = ~ _3008;
    assign _3003 = g_cnt[15:6];
    assign _3005 = _3003 == _1948;
    assign _3006 = ~ _3005;
    assign _3010 = _3006 | _3009;
    assign _3011 = _3002 & _3010;
    assign _7655 = _3011 ? _7654 : _7652;
    assign _7656 = _3002 ? _7655 : _7652;
    assign _7657 = _2982 ? _7656 : _7652;
    assign _7658 = _4035 ? _7652 : _7657;
    assign _7648 = g_bitpos + _3714;
    assign _7649 = g_data_left ? _7648 : g_bitpos;
    assign _7650 = _2981 ? g_bitpos : _7649;
    assign _7651 = _3066 ? _7650 : g_bitpos;
    assign _7652 = _3058 ? _7651 : g_bitpos;
    assign _7659 = _2973 ? _7658 : _7652;
    assign _7661 = _3024 ? _1944 : _7659;
    assign _412 = _7661;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_bitpos <= _1944;
        else
            g_bitpos <= _412;
    end
    assign _3637 = g_bitpos == _1944;
    assign _7677 = _7676 ? _7674 : g_lim;
    assign _7678 = g_len_cap ? _7677 : g_lim;
    assign _413 = _7678;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_lim <= _2177;
        else
            g_lim <= _413;
    end
    assign _2999 = { _2177,
                     g_lim };
    assign _415 = host_lane1_frame_bits;
    assign _7669 = g_sr[3:0];
    assign _417 = host_lane1_len_max;
    assign _7670 = _417 < _7669;
    assign _7671 = _7670 ? _417 : _7669;
    assign _7673 = { _1936,
                     _7671,
                     _1944 };
    assign _419 = host_lane1_skip;
    assign _7667 = { _3766,
                     _419 };
    assign _7674 = _7667 + _7673;
    assign _7675 = { _2177,
                     _7674 };
    assign _7676 = _7675 < _415;
    assign _7699 = _7676 ? _3725 : g_len_known;
    assign _421 = host_lane1_len_pos;
    assign _7685 = g_cnt[5:0];
    assign _7686 = _7685 == _421;
    assign _7681 = g_cnt[15:6];
    assign _7683 = _7681 == _1948;
    assign _7679 = ~ _447;
    assign _423 = host_lane1_len_en;
    assign _7680 = _423 & _7679;
    assign _7684 = _7680 & _7683;
    assign _7687 = _7684 & _7686;
    assign _7689 = _7687 ? _3725 : g_len_cap;
    assign _7690 = _3002 ? _7689 : g_len_cap;
    assign _7691 = _2982 ? _7690 : g_len_cap;
    assign _7692 = _4035 ? g_len_cap : _7691;
    assign _7693 = _2973 ? _7692 : g_len_cap;
    assign _7695 = g_len_cap ? _1936 : _7693;
    assign _7697 = _3024 ? _1936 : _7695;
    assign _424 = _7697;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_len_cap <= _1936;
        else
            g_len_cap <= _424;
    end
    assign _7700 = g_len_cap ? _7699 : g_len_known;
    assign _7702 = _3024 ? _1936 : _7700;
    assign _425 = _7702;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_len_known <= _1936;
        else
            g_len_known <= _425;
    end
    assign _3000 = g_len_known ? _2999 : _415;
    assign _7832 = g_cnt + _8785;
    assign _2987 = ~ g_hunt;
    assign _2983 = _2973 & _2982;
    assign _2988 = _2983 & _2987;
    assign _3002 = _2988 & g_data_left;
    assign _7833 = _3002 ? _7832 : _7830;
    assign _7834 = _2982 ? _7833 : _7830;
    assign _7835 = _4035 ? _7830 : _7834;
    assign _7826 = g_cnt + _8785;
    assign _7827 = g_data_left ? _7826 : g_cnt;
    assign _7828 = _2981 ? g_cnt : _7827;
    assign _427 = host_lane1_crc_width;
    assign _7817 = g_left - _6854;
    assign _6829 = ~ g_data_left;
    assign _429 = host_lane1_align;
    assign _7801 = _475 & _429;
    assign _431 = host_lane1_sync_mask;
    assign _433 = host_lane1_sync;
    assign _7704 = _460 == _2168;
    assign _7705 = _7704 ? _2793 : g_prev;
    assign _7706 = _2973 ? _7705 : g_prev;
    assign _7708 = _3024 ? _3725 : _7706;
    assign _434 = _7708;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_prev <= vdd;
        else
            g_prev <= _434;
    end
    assign _4025 = _2793 == g_prev;
    assign _7710 = _7709 ? _2793 : _4021;
    assign _7711 = _2973 ? _4021 : _7710;
    assign _435 = _7711;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4021 <= _1936;
        else
            _4021 <= _435;
    end
    assign _4017 = ~ _2891;
    assign _2890 = ~ g_slip;
    assign _2885 = _2882[17:0];
    assign _2881 = 19'b0000000000000000000;
    assign _2879 = _2819 + _2821;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2882 <= _2881;
        else
            _2882 <= _2879;
    end
    assign _2883 = _2882[18:18];
    assign _2884 = ~ _2883;
    assign _2886 = { _2884,
                     _2885 };
    assign _2877 = _2869[17:0];
    assign _2875 = _2869[18:18];
    assign _2876 = ~ _2875;
    assign _2878 = { _2876,
                     _2877 };
    assign _2887 = _2878 < _2886;
    assign _2872 = _2869[17:0];
    assign _2867 = ~ _2847;
    assign _2866 = ~ _2865;
    assign _2868 = _2866 & _2867;
    assign _2862 = { gnd,
                     g_ph };
    assign _2855 = g_ph == _2095;
    assign _2856 = { _2855,
                     _2855 };
    assign _2857 = { _2856,
                     _2856 };
    assign _2858 = { _2857,
                     _2857 };
    assign _2859 = { _2858,
                     _2858 };
    assign _2860 = { _2859,
                     _2855 };
    assign _2853 = { gnd,
                     _2852 };
    assign _2861 = _2853 | _2860;
    assign _2846 = ~ _2845;
    assign _7780 = ~ g_hoff;
    assign _7777 = _2316 & _2800;
    assign _7778 = _7777 & _2802;
    assign _7779 = _7778 ? _2845 : g_hoff;
    assign _2913 = _2897 < g_ph;
    assign _2914 = ~ _2913;
    assign _2852 = g_ph - _8785;
    assign _7762 = g_ph + _8785;
    assign _7763 = _2917 ? _7762 : g_ph;
    assign _7764 = _2911 ? _2852 : _7763;
    assign _7766 = _2812 ? _2095 : _7764;
    assign _7767 = _2808 ? _2897 : _7766;
    assign _7769 = _7767 + _8785;
    assign _7745 = _7741 == _2040;
    assign _7737 = { gnd,
                     _443 };
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7740 <= _2040;
        else
            _7740 <= _7737;
    end
    assign _7732 = 17'b00000000000000001;
    assign _7731 = { gnd,
                     _443 };
    assign _7733 = _7731 - _7732;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7736 <= _2040;
        else
            _7736 <= _7733;
    end
    assign _437 = host_lane1_div_frac;
    assign _7749 = { gnd,
                     _437 };
    assign _7751 = _7750[7:0];
    assign _7752 = _7747 ? _7751 : _7720;
    assign _7753 = _7717 ? _7752 : _7720;
    assign _7755 = _3024 ? _2177 : _7753;
    assign _438 = _7755;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _7720 <= _2177;
        else
            _7720 <= _438;
    end
    assign _7748 = { gnd,
                     _7720 };
    assign _7750 = _7748 + _7749;
    assign _7756 = _7750[8:8];
    assign _7757 = _7747 ? _7756 : g_extra;
    assign _7758 = _7717 ? _7757 : g_extra;
    assign _7760 = _3024 ? _1936 : _7758;
    assign _439 = _7760;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_extra <= _1936;
        else
            g_extra <= _439;
    end
    assign _7741 = g_extra ? _7740 : _7736;
    assign _7727 = { gnd,
                     g_ph };
    assign _7742 = _7727 == _7741;
    assign _2916 = _2891 & _2915;
    assign _2917 = _2916 & g_hoff;
    assign _7725 = ~ _2917;
    assign _2910 = ~ g_hoff;
    assign _2909 = _2891 & _2908;
    assign _2911 = _2909 & _2910;
    assign _7724 = ~ _2911;
    assign _7726 = _7724 & _7725;
    assign _7743 = _7726 & _7742;
    assign _2810 = ~ _2802;
    assign _2811 = _2316 | _2810;
    assign _2812 = _2800 & _2811;
    assign _7746 = _2812 ? _7745 : _7743;
    assign _7722 = ~ _2808;
    assign _7721 = ~ _2781;
    assign _7723 = _7721 & _7722;
    assign _7747 = _7723 & _7746;
    assign _7771 = _7747 ? _2095 : _7769;
    assign _7716 = ~ _2781;
    assign _7713 = _2316 & _2800;
    assign _7712 = _2318 | _1244;
    assign _7714 = _7712 | _7713;
    assign _7715 = _7714 | _3044;
    assign _7717 = _7715 & _7716;
    assign _7772 = _7717 ? _7771 : g_ph;
    assign _7774 = _3024 ? _2095 : _7772;
    assign _440 = _7774;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_ph <= _2095;
        else
            g_ph <= _440;
    end
    assign _2912 = g_ph < _2897;
    assign _2840 = _2509[7:7];
    assign _2839 = _2509[6:6];
    assign _2838 = _2509[5:5];
    assign _2837 = _2509[4:4];
    assign _2836 = _2509[3:3];
    assign _2835 = _2509[2:2];
    assign _2834 = _2509[1:1];
    assign _2833 = _2509[0:0];
    always @* begin
        case (_462)
        0:
            _2841 = _2833;
        1:
            _2841 = _2834;
        2:
            _2841 = _2835;
        3:
            _2841 = _2836;
        4:
            _2841 = _2837;
        5:
            _2841 = _2838;
        6:
            _2841 = _2839;
        default:
            _2841 = _2840;
        endcase
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2844 <= _1936;
        else
            _2844 <= _2841;
    end
    assign _2845 = _2844 == _2793;
    assign _2864 = ~ g_hoff;
    assign _2865 = _2864 & _2845;
    assign _2915 = _2865 ? _2914 : _2912;
    assign _2906 = _2869[17:0];
    assign _2904 = _2869[18:18];
    assign _2905 = ~ _2904;
    assign _2907 = { _2905,
                     _2906 };
    assign _2902 = _2899[17:0];
    assign _2893 = _443[15:1];
    assign _2894 = { _1936,
                     _2893 };
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2897 <= _2095;
        else
            _2897 <= _2894;
    end
    assign _2899 = { gnd,
                     _2897,
                     _2168 };
    assign _2900 = _2899[18:18];
    assign _2901 = ~ _2900;
    assign _2903 = { _2901,
                     _2902 };
    assign _2908 = _2903 < _2907;
    assign _7775 = _2908 | _2915;
    assign _7776 = _2891 & _7775;
    assign _7781 = _7776 ? _7780 : _7779;
    assign _7782 = _2808 ? _2845 : _7781;
    assign _7784 = _3024 ? _1936 : _7782;
    assign _441 = _7784;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_hoff <= _1936;
        else
            g_hoff <= _441;
    end
    assign _2847 = g_hoff & _2846;
    assign _2863 = _2847 ? _2862 : _2861;
    assign _2869 = { _2863,
                     _2868,
                     vdd };
    assign _2870 = _2869[18:18];
    assign _2871 = ~ _2870;
    assign _2873 = { _2871,
                     _2872 };
    assign _2828 = _2825[17:0];
    assign _2821 = { _1944,
                     _443 };
    assign _443 = host_lane1_div_int;
    assign _2817 = _443[15:1];
    assign _2819 = { _3766,
                     _2817,
                     _3766 };
    assign _2822 = _2819 - _2821;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2825 <= _2881;
        else
            _2825 <= _2822;
    end
    assign _2826 = _2825[18:18];
    assign _2827 = ~ _2826;
    assign _2829 = { _2827,
                     _2828 };
    assign _2874 = _2829 < _2873;
    assign _2888 = _2874 & _2887;
    assign _1244 = g_mode == _3580;
    assign _2814 = _2318 | _1244;
    assign _2813 = _2800 & _2802;
    assign _2815 = _2813 & _2814;
    assign _2889 = _2815 & _2888;
    assign _2891 = _2889 & _2890;
    assign _7709 = _2891 | _2808;
    assign _7786 = _7709 ? _3725 : _4015;
    assign _7788 = _2973 ? _1936 : _7786;
    assign _7790 = _3024 ? _1936 : _7788;
    assign _444 = _7790;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _4015 <= _1936;
        else
            _4015 <= _444;
    end
    assign _4011 = ~ _2781;
    assign _4012 = _2802 & _4011;
    assign _4016 = _4012 & _4015;
    assign _4018 = _4016 & _4017;
    assign _4022 = _4018 ? _4021 : _2793;
    assign _4010 = _460 == _2168;
    assign _4026 = _4010 ? _4025 : _4022;
    assign _7791 = _2982 ? _6798 : g_sr;
    assign _7792 = _4035 ? g_sr : _7791;
    assign _7793 = _2973 ? _7792 : g_sr;
    assign _7795 = _3024 ? _2095 : _7793;
    assign _445 = _7795;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_sr <= _2095;
        else
            g_sr <= _445;
    end
    assign _6797 = g_sr[14:0];
    assign _6798 = { _6797,
                     _4026 };
    assign _6799 = _6798 ^ _433;
    assign _6800 = _6799 & _431;
    assign _6802 = _6800 == _2095;
    assign _447 = host_lane1_crc_resid;
    assign _6792 = ~ _447;
    assign _6793 = _6792 | g_hunt;
    assign _6803 = _6793 & _6802;
    assign _7797 = _6803 ? _1936 : g_hunt;
    assign _7798 = _2982 ? _7797 : g_hunt;
    assign _7799 = _4035 ? g_hunt : _7798;
    assign _7800 = _2973 ? _7799 : g_hunt;
    assign _7802 = _3024 ? _7801 : _7800;
    assign _448 = _7802;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_hunt <= _1936;
        else
            g_hunt <= _448;
    end
    assign _6827 = ~ g_hunt;
    assign _6826 = _2973 & _2982;
    assign _6828 = _6826 & _6827;
    assign _6830 = _6828 & _6829;
    assign _6831 = _6830 & _3065;
    assign _7818 = _6831 ? _7817 : _7815;
    assign _2982 = ~ _2981;
    assign _7819 = _2982 ? _7818 : _7815;
    assign _7820 = _4035 ? _7815 : _7819;
    assign _7811 = g_left - _6854;
    assign _7812 = g_data_left ? g_left : _7811;
    assign _7813 = _2981 ? g_left : _7812;
    assign _7814 = _3066 ? _7813 : g_left;
    assign _7815 = _3058 ? _7814 : g_left;
    assign _7821 = _2973 ? _7820 : _7815;
    assign _7822 = _7809 ? _427 : _7821;
    assign _7824 = _3024 ? _736 : _7822;
    assign _449 = _7824;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_left <= _736;
        else
            g_left <= _449;
    end
    assign _3064 = g_left == _736;
    assign _3065 = ~ _3064;
    assign _3059 = _2981 | g_data_left;
    assign _3066 = _3059 | _3065;
    assign _7829 = _3066 ? _7828 : g_cnt;
    assign _7830 = _3058 ? _7829 : g_cnt;
    assign _7836 = _2973 ? _7835 : _7830;
    assign _7838 = _3024 ? _2095 : _7836;
    assign _450 = _7838;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_cnt <= _2095;
        else
            g_cnt <= _450;
    end
    assign g_data_left = g_cnt < _3000;
    assign _3634 = ~ _2981;
    assign _3635 = _3634 & g_data_left;
    assign _3638 = _3635 & _3637;
    assign _4620 = _3058 & _3638;
    assign _4622 = _4620 & _4621;
    assign _7839 = ~ _475;
    assign _7840 = _454 & _7839;
    assign _7841 = _7840 & _4622;
    assign _7845 = _7841 ? _1936 : _7843;
    assign _7603 = f_lane_cmd == _3703;
    assign _7598 = _571[3:3];
    assign _7599 = _7598 ^ f_slot;
    assign _7600 = _659 & _7599;
    assign _7601 = ~ _7600;
    assign _7604 = _7601 & _7603;
    assign _7847 = _7604 ? _1936 : _7845;
    assign _7629 = _571[3:3];
    assign _7630 = _7629 ^ f_slot;
    assign _7631 = _659 & _7630;
    assign _7632 = ~ _7631;
    assign _7633 = ~ _7632;
    assign _7634 = _568 | _7633;
    assign _7635 = _3906 & _7634;
    assign _7626 = f_lane_cmd == _3705;
    assign _7621 = _571[3:3];
    assign _7622 = _7621 ^ f_slot;
    assign _7623 = _659 & _7622;
    assign _7624 = ~ _7623;
    assign _7627 = _7624 & _7626;
    assign _7628 = _7627 | _3901;
    assign _7636 = _7628 | _7635;
    assign _7619 = f_lane_cmd == _3546;
    assign _7614 = _571[3:3];
    assign _7615 = _7614 ^ f_slot;
    assign _7616 = _659 & _7615;
    assign _7617 = ~ _7616;
    assign _7620 = _7617 & _7619;
    assign _7637 = _7620 | _7636;
    assign _7849 = _7637 ? _1936 : _7847;
    assign _451 = _7849;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2323 <= _1936;
        else
            _2323 <= _451;
    end
    assign _7851 = _2323 | _7850;
    assign _452 = _7851;
    assign _3041 = ~ _475;
    assign _454 = host_pkt1_en;
    assign _3042 = _454 & _3041;
    assign _2316 = g_mode == _2168;
    assign _3043 = _2316 & _3042;
    assign _3044 = _3043 & _452;
    assign _3045 = _2318 | _3044;
    assign _3047 = _3045 & _3046;
    assign _3058 = _3047 & _3057;
    assign _7869 = _3058 ? _7868 : g_run;
    assign _7887 = _2973 ? _7886 : _7869;
    assign _7889 = _3024 ? _1944 : _7887;
    assign _455 = _7889;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_run <= _1944;
        else
            g_run <= _455;
    end
    assign _2980 = g_run == _325;
    assign _457 = host_lane1_stuff;
    assign _2975 = _457 == _3766;
    assign _2976 = ~ _2975;
    assign _2981 = _2976 & _2980;
    assign _4035 = _2981 & _4034;
    assign _7902 = _4035 ? _7891 : _7901;
    assign _7891 = _2808 ? _1936 : g_slip;
    assign _7903 = _2973 ? _7902 : _7891;
    assign _7905 = _3024 ? _1936 : _7903;
    assign _458 = _7905;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_slip <= _1936;
        else
            g_slip <= _458;
    end
    assign _460 = host_lane1_code;
    assign _2802 = _460 == _2169;
    assign _2799 = ~ _2781;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2796 <= _1936;
        else
            _2796 <= _2793;
    end
    assign _2789 = _690[7:7];
    assign _2788 = _690[6:6];
    assign _2787 = _690[5:5];
    assign _2786 = _690[4:4];
    assign _2785 = _690[3:3];
    assign _2784 = _690[2:2];
    assign _2783 = _690[1:1];
    assign _2782 = _690[0:0];
    assign _462 = host_lane1_data_pin;
    always @* begin
        case (_462)
        0:
            _2790 = _2782;
        1:
            _2790 = _2783;
        2:
            _2790 = _2784;
        3:
            _2790 = _2785;
        4:
            _2790 = _2786;
        5:
            _2790 = _2787;
        6:
            _2790 = _2788;
        default:
            _2790 = _2789;
        endcase
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2793 <= _1936;
        else
            _2793 <= _2790;
    end
    assign _2797 = _2793 ^ _2796;
    assign _2798 = _475 & _2797;
    assign _2800 = _2798 & _2799;
    assign _2803 = _2800 & _2802;
    assign _2804 = _2803 & _2318;
    assign _2808 = _2804 & g_slip;
    assign _2809 = ~ _2808;
    assign _2941 = _2809 & _2940;
    assign _2780 = _475 & _473;
    assign _2781 = _465 | _2780;
    assign _2972 = _2781 ? _2971 : _2941;
    assign _2779 = _2318 & _475;
    assign _2973 = _2779 & _2972;
    assign _7969 = _2973 ? _7968 : _7915;
    assign _3036 = f_lane_cmd == _3546;
    assign _3031 = _571[3:3];
    assign _3032 = _3031 ^ f_slot;
    assign _3033 = _659 & _3032;
    assign _3034 = ~ _3033;
    assign _3037 = _3034 & _3036;
    assign _7971 = _3037 ? _3766 : _7969;
    assign _7808 = f_lane_cmd == _3556;
    assign _7803 = _571[3:3];
    assign _7804 = _7803 ^ f_slot;
    assign _7805 = _659 & _7804;
    assign _7806 = ~ _7805;
    assign _7809 = _7806 & _7808;
    assign _7978 = _7809 ? _7977 : _7971;
    assign _3023 = f_lane_cmd == _3703;
    assign _3018 = _571[3:3];
    assign _3019 = _3018 ^ f_slot;
    assign _3020 = _659 & _3019;
    assign _3021 = ~ _3020;
    assign _3024 = _3021 & _3023;
    assign _7985 = _3024 ? _7984 : _7978;
    assign _3979 = _571[3:3];
    assign _3980 = _3979 ^ f_slot;
    assign _3981 = _659 & _3980;
    assign _3982 = ~ _3981;
    assign _3983 = ~ _3982;
    assign _3984 = _568 | _3983;
    assign _3985 = _3906 & _3984;
    assign _3976 = f_lane_cmd == _3705;
    assign _3971 = _571[3:3];
    assign _3972 = _3971 ^ f_slot;
    assign _3973 = _659 & _3972;
    assign _3974 = ~ _3973;
    assign _3977 = _3974 & _3976;
    assign _3978 = _3977 | _3901;
    assign _3986 = _3978 | _3985;
    assign _7987 = _3986 ? _3766 : _7985;
    assign _463 = _7987;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_mode <= _3766;
        else
            g_mode <= _463;
    end
    assign _2318 = g_mode == _2169;
    assign _465 = host_lane1_clk_pin_en;
    assign _6017 = ~ _465;
    assign _467 = host_lane1_ck_en;
    assign _6015 = ~ _475;
    assign _6016 = _6015 & _467;
    assign _6018 = _6016 & _6017;
    assign _6020 = _6018 & _2318;
    assign _6024 = _6020 & g_ck_slot;
    assign _6025 = _6024 & _2972;
    assign f_strobe1 = _6025 & _6026;
    assign _6048 = ~ _2737;
    assign _6041 = _2738 & _6040;
    assign _7988 = _6041 ? _2746 : g_ck_slot_0;
    assign _6034 = _3929 | _2717;
    assign _6035 = _6034 | _2704;
    assign _6036 = _6035 | _3914;
    assign _7990 = _6036 ? _1936 : _7988;
    assign _468 = _7990;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_ck_slot_0 <= _1936;
        else
            g_ck_slot_0 <= _468;
    end
    assign _6039 = ~ _562;
    assign _470 = host_lane0_ck_en;
    assign _6037 = ~ _566;
    assign _6038 = _6037 & _470;
    assign _6040 = _6038 & _6039;
    assign _6042 = _6040 & _2267;
    assign _6046 = _6042 & g_ck_slot_0;
    assign _6047 = _6046 & _2652;
    assign f_strobe0 = _6047 & _6048;
    assign _7991 = f_strobe0 | f_strobe1;
    assign _471 = _7991;
    assign _8045 = f_strobes[6:0];
    assign _8046 = { _8045,
                     _471 };
    assign _473 = host_lane1_samp_lane;
    assign _475 = host_lane1_dir;
    assign _8039 = f_lane_cmd == _3703;
    assign _8034 = _571[3:3];
    assign _8035 = _8034 ^ f_slot;
    assign _8036 = _659 & _8035;
    assign _8037 = ~ _8036;
    assign _8040 = _8037 & _8039;
    assign _8041 = _8040 & _475;
    assign _8042 = _8041 & _473;
    assign _8030 = f_lane_cmd == _3714;
    assign _8025 = _571[2:2];
    assign _8026 = _8025 ^ f_slot;
    assign _8027 = _659 & _8026;
    assign _8028 = ~ _8027;
    assign _8031 = _8028 & _8030;
    assign _8032 = _8031 & _566;
    assign _8033 = _8032 & _558;
    assign _8043 = _8033 | _8042;
    assign _8016 = _571[3:3];
    assign _8017 = _8016 ^ f_slot;
    assign _8018 = _659 & _8017;
    assign _8019 = ~ _8018;
    assign _8020 = ~ _8019;
    assign _8021 = _568 | _8020;
    assign _8022 = _3906 & _8021;
    assign _8013 = f_lane_cmd == _3705;
    assign _8008 = _571[3:3];
    assign _8009 = _8008 ^ f_slot;
    assign _8010 = _659 & _8009;
    assign _8011 = ~ _8010;
    assign _8014 = _8011 & _8013;
    assign _8015 = _8014 | _3901;
    assign _8023 = _8015 | _8022;
    assign _8000 = _571[2:2];
    assign _8001 = _8000 ^ f_slot;
    assign _8002 = _659 & _8001;
    assign _8003 = ~ _8002;
    assign _8004 = ~ _8003;
    assign _8005 = _568 | _8004;
    assign _8006 = _3906 & _8005;
    assign _7997 = f_lane_cmd == _3705;
    assign _7992 = _571[2:2];
    assign _7993 = _7992 ^ f_slot;
    assign _7994 = _659 & _7993;
    assign _7995 = ~ _7994;
    assign _7998 = _7995 & _7997;
    assign _7999 = _7998 | _3901;
    assign _8007 = _7999 | _8006;
    assign _8024 = _8007 | _8023;
    assign _8044 = _8024 | _8043;
    assign _476 = _8044;
    assign _8048 = _476 ? _2177 : _8046;
    assign _477 = _8048;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_strobes <= _2177;
        else
            f_strobes <= _477;
    end
    assign _2642 = f_strobes[0:0];
    assign _479 = host_lane0_samp_dly;
    always @* begin
        case (_479)
        0:
            f_samp0 = _2642;
        1:
            f_samp0 = _2643;
        2:
            f_samp0 = _2644;
        3:
            f_samp0 = _2645;
        4:
            f_samp0 = _2646;
        5:
            f_samp0 = _2647;
        6:
            f_samp0 = _2648;
        default:
            f_samp0 = _2649;
        endcase
    end
    assign _2636 = ~ _2630;
    assign _2637 = _2633 & _2636;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2633 <= _1936;
        else
            _2633 <= _2630;
    end
    assign _2634 = ~ _2633;
    assign _2626 = _690[7:7];
    assign _2625 = _690[6:6];
    assign _2624 = _690[5:5];
    assign _2623 = _690[4:4];
    assign _2622 = _690[3:3];
    assign _2621 = _690[2:2];
    assign _2620 = _690[1:1];
    assign _2619 = _690[0:0];
    assign _481 = host_lane0_clk_pin;
    always @* begin
        case (_481)
        0:
            _2627 = _2619;
        1:
            _2627 = _2620;
        2:
            _2627 = _2621;
        3:
            _2627 = _2622;
        4:
            _2627 = _2623;
        5:
            _2627 = _2624;
        6:
            _2627 = _2625;
        default:
            _2627 = _2626;
        endcase
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2630 <= _1936;
        else
            _2630 <= _2627;
    end
    assign _2635 = _2630 & _2634;
    assign _483 = host_lane0_clk_edge;
    assign _2638 = _483 ? _2637 : _2635;
    assign _2651 = _2454 ? f_samp0 : _2638;
    assign _2733 = g_ph_0 == _2095;
    assign _2730 = ~ _2594;
    assign _2729 = ~ _2588;
    assign _2731 = _2729 & _2730;
    assign _2734 = _2731 & _2733;
    assign _2735 = _2486 ? vdd : _2734;
    assign _2728 = ~ _2482;
    assign _2736 = _2728 & _2735;
    assign _2737 = _2455 ? _2651 : _2736;
    assign _2726 = ~ _566;
    assign _8316 = ~ _2297;
    assign _2290 = 8'b10000000;
    assign _8053 = _2290 < _485;
    assign _485 = host_spec_locs;
    assign _8051 = _485 == _2177;
    assign _8054 = _8051 | _8053;
    assign _8056 = _8054 ? _2290 : _485;
    assign _8049 = _498 & _680;
    assign _8057 = _8049 ? _8056 : _2292;
    assign _486 = _8057;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2292 <= _2290;
        else
            _2292 <= _486;
    end
    assign _2294 = { _2292,
                     _4821 };
    assign _2295 = f_pkt_addr0 < _2294;
    assign _2296 = ~ _2295;
    assign _2285 = { gnd,
                     _2282 };
    assign _488 = host_pkt0_start;
    assign _2284 = { gnd,
                     _488 };
    assign f_pkt_addr0 = _2284 + _2285;
    assign _2287 = f_pkt_addr0[12:12];
    assign _2288 = ~ _2287;
    assign _490 = host_pkt0_len;
    assign _8076 = _2282 + _7609;
    assign _8073 = _2282 + _7609;
    assign _8071 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8074 = _8071 ? _8073 : _2282;
    assign _2299 = _550 & _566;
    assign _2303 = _2299 & f_pkt_wv0;
    assign f_pkt_wr0 = f_pkt_g0 & _2303;
    assign _8059 = f_pkt_wr0 ? _1936 : f_pkt_wv0;
    assign _8061 = f_pkt_acc0 ? _3725 : _8059;
    assign _492 = host_main_b_we;
    assign _494 = host_base_b_we;
    assign _496 = host_main_locs_we;
    assign _7357 = _496 | _494;
    assign _7358 = _7357 | _492;
    assign _7359 = _7358 & _680;
    assign _498 = host_spec_locs_we;
    assign _7356 = _498 & _680;
    assign f_spec_we = _7356 | _7359;
    assign _8063 = f_spec_we ? _1936 : _8061;
    assign _499 = _8063;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_pkt_wv0 <= _1936;
        else
            f_pkt_wv0 <= _499;
    end
    assign _2767 = ~ f_pkt_wv0;
    assign _2769 = _2767 | f_pkt_wr0;
    assign _2765 = _550 & _566;
    assign f_pkt_push0 = _2764 & _2765;
    assign _2770 = f_pkt_push0 & _2769;
    assign f_pkt_acc0 = _2770 & _2297;
    assign _8077 = f_pkt_acc0 ? _8076 : _8074;
    assign _8079 = _8070 ? _2184 : _8077;
    assign _500 = _8079;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2282 <= _2184;
        else
            _2282 <= _500;
    end
    assign _2283 = _2282 < _490;
    assign _2289 = _2283 & _2288;
    assign _2297 = _2289 & _2296;
    assign _2278 = ~ _2277;
    assign _2273 = ~ _2272;
    assign _2268 = _2265 | _2267;
    assign _8105 = _8070 ? _3725 : _2262;
    assign _8107 = _8103 ? _1936 : _8105;
    assign _501 = _8107;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2262 <= _1936;
        else
            _2262 <= _501;
    end
    assign _2258 = ~ _566;
    assign _2259 = _550 & _2258;
    assign _2263 = _2259 & _2262;
    assign _2269 = _2263 & _2268;
    assign _2274 = _2269 & _2273;
    assign _2279 = _2274 & _2278;
    assign f_pkt_tx_req0 = _2279 & _2297;
    assign _2304 = f_pkt_tx_req0 | _2303;
    assign _2237 = ~ f_sweeping;
    assign _503 = host_rec_we;
    assign _2236 = _503 & _680;
    assign f_store_we = _2236 & _2237;
    assign _2249 = _1424 == _629;
    assign _2250 = ~ _2249;
    assign _2246 = _1637 == _629;
    assign _2247 = ~ _2246;
    assign _2248 = f_fire1 & _2247;
    assign f_late_leaves = f_fire0 ? _2250 : _2248;
    assign _2252 = ~ f_late_leaves;
    assign _2244 = f_beat == _3709;
    assign _2245 = f_late & _2244;
    assign _2253 = _2245 & _2252;
    assign _2240 = f_beat < _3711;
    assign _2241 = _2240 | _774;
    assign _2242 = f_in_fetch & _2241;
    assign f_fetch_rd = _2242 | _2253;
    assign _2255 = f_fetch_rd | f_sweeping;
    assign _2256 = _2255 | f_store_we;
    assign _2257 = ~ _2256;
    assign f_pkt_g0 = _2257 & _2304;
    assign _8108 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8110 = _8070 ? _1936 : _8108;
    assign _8112 = _8103 ? _1936 : _8110;
    assign _504 = _8112;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2277 <= _1936;
        else
            _2277 <= _504;
    end
    assign _8309 = _2277 ? _3725 : _2272;
    assign _505 = _2272;
    assign _3601 = ~ _505;
    assign _3595 = _571[2:2];
    assign _3594 = _571[0:0];
    assign _3596 = _3594 ^ _3595;
    assign _3597 = _659 & _3596;
    assign _3598 = ~ _3597;
    assign _3599 = ~ _3598;
    assign _3600 = f_tx_empty | _3599;
    assign _3592 = ~ _566;
    assign _3593 = _550 & _3592;
    assign _3602 = _3593 ? _3601 : _3600;
    assign _4614 = ~ _3602;
    assign _8120 = g_bitpos_0 + _3714;
    assign _8121 = _2691 ? _8120 : _8118;
    assign _8122 = _2682 ? _8121 : _8118;
    assign _8123 = _2662 ? _8122 : _8118;
    assign _8124 = _3963 ? _8118 : _8123;
    assign _8114 = g_bitpos_0 + _3714;
    assign _8115 = g_data_left_0 ? _8114 : g_bitpos_0;
    assign _8116 = _2661 ? g_bitpos_0 : _8115;
    assign _8117 = _2746 ? _8116 : g_bitpos_0;
    assign _8118 = _2738 ? _8117 : g_bitpos_0;
    assign _8125 = _2653 ? _8124 : _8118;
    assign _8127 = _2704 ? _1944 : _8125;
    assign _506 = _8127;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_bitpos_0 <= _1944;
        else
            g_bitpos_0 <= _506;
    end
    assign _3589 = g_bitpos_0 == _1944;
    assign _8143 = _8142 ? _8140 : g_lim_0;
    assign _8144 = g_len_cap_0 ? _8143 : g_lim_0;
    assign _507 = _8144;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_lim_0 <= _2177;
        else
            g_lim_0 <= _507;
    end
    assign _2679 = { _2177,
                     g_lim_0 };
    assign _509 = host_lane0_frame_bits;
    assign _8135 = g_sr_0[3:0];
    assign _511 = host_lane0_len_max;
    assign _8136 = _511 < _8135;
    assign _8137 = _8136 ? _511 : _8135;
    assign _8139 = { _1936,
                     _8137,
                     _1944 };
    assign _513 = host_lane0_skip;
    assign _8133 = { _3766,
                     _513 };
    assign _8140 = _8133 + _8139;
    assign _8141 = { _2177,
                     _8140 };
    assign _8142 = _8141 < _509;
    assign _8165 = _8142 ? _3725 : g_len_known_0;
    assign _515 = host_lane0_len_pos;
    assign _8151 = g_cnt_0[5:0];
    assign _8152 = _8151 == _515;
    assign _8147 = g_cnt_0[15:6];
    assign _8149 = _8147 == _1948;
    assign _8145 = ~ _543;
    assign _517 = host_lane0_len_en;
    assign _8146 = _517 & _8145;
    assign _8150 = _8146 & _8149;
    assign _8153 = _8150 & _8152;
    assign _8155 = _8153 ? _3725 : g_len_cap_0;
    assign _8156 = _2682 ? _8155 : g_len_cap_0;
    assign _8157 = _2662 ? _8156 : g_len_cap_0;
    assign _8158 = _3963 ? g_len_cap_0 : _8157;
    assign _8159 = _2653 ? _8158 : g_len_cap_0;
    assign _8161 = g_len_cap_0 ? _1936 : _8159;
    assign _8163 = _2704 ? _1936 : _8161;
    assign _518 = _8163;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_len_cap_0 <= _1936;
        else
            g_len_cap_0 <= _518;
    end
    assign _8166 = g_len_cap_0 ? _8165 : g_len_known_0;
    assign _8168 = _2704 ? _1936 : _8166;
    assign _519 = _8168;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_len_known_0 <= _1936;
        else
            g_len_known_0 <= _519;
    end
    assign _2680 = g_len_known_0 ? _2679 : _509;
    assign _8298 = g_cnt_0 + _8785;
    assign _8299 = _2682 ? _8298 : _8296;
    assign _8300 = _2662 ? _8299 : _8296;
    assign _8301 = _3963 ? _8296 : _8300;
    assign _8292 = g_cnt_0 + _8785;
    assign _8293 = g_data_left_0 ? _8292 : g_cnt_0;
    assign _8294 = _2661 ? g_cnt_0 : _8293;
    assign _521 = host_lane0_crc_width;
    assign _8283 = g_left_0 - _6854;
    assign _6911 = ~ g_data_left_0;
    assign _523 = host_lane0_align;
    assign _8267 = _566 & _523;
    assign _525 = host_lane0_sync_mask;
    assign _527 = host_lane0_sync;
    assign _8170 = _560 == _2168;
    assign _8171 = _8170 ? _2467 : g_prev_0;
    assign _8172 = _2653 ? _8171 : g_prev_0;
    assign _8174 = _2704 ? _3725 : _8172;
    assign _528 = _8174;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _528;
    end
    assign _3953 = _2467 == g_prev_0;
    assign _8176 = _8175 ? _2467 : _3949;
    assign _8177 = _2653 ? _3949 : _8176;
    assign _529 = _8177;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3949 <= _1936;
        else
            _3949 <= _529;
    end
    assign _3945 = ~ _2568;
    assign _2567 = ~ g_slip_0;
    assign _2562 = _2559[17:0];
    assign _2556 = _2493 + _2495;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2559 <= _2881;
        else
            _2559 <= _2556;
    end
    assign _2560 = _2559[18:18];
    assign _2561 = ~ _2560;
    assign _2563 = { _2561,
                     _2562 };
    assign _2554 = _2546[17:0];
    assign _2552 = _2546[18:18];
    assign _2553 = ~ _2552;
    assign _2555 = { _2553,
                     _2554 };
    assign _2564 = _2555 < _2563;
    assign _2549 = _2546[17:0];
    assign _2544 = ~ _2524;
    assign _2543 = ~ _2542;
    assign _2545 = _2543 & _2544;
    assign _2539 = { gnd,
                     g_ph_0 };
    assign _2532 = g_ph_0 == _2095;
    assign _2533 = { _2532,
                     _2532 };
    assign _2534 = { _2533,
                     _2533 };
    assign _2535 = { _2534,
                     _2534 };
    assign _2536 = { _2535,
                     _2535 };
    assign _2537 = { _2536,
                     _2532 };
    assign _2530 = { gnd,
                     _2529 };
    assign _2538 = _2530 | _2537;
    assign _2523 = ~ _2522;
    assign _8246 = ~ g_hoff_0;
    assign _8243 = _2265 & _2474;
    assign _8244 = _8243 & _2476;
    assign _8245 = _8244 ? _2522 : g_hoff_0;
    assign _2590 = _2574 < g_ph_0;
    assign _2591 = ~ _2590;
    assign _2529 = g_ph_0 - _8785;
    assign _8228 = g_ph_0 + _8785;
    assign _8229 = _2594 ? _8228 : g_ph_0;
    assign _8230 = _2588 ? _2529 : _8229;
    assign _8232 = _2486 ? _2095 : _8230;
    assign _8233 = _2482 ? _2574 : _8232;
    assign _8235 = _8233 + _8785;
    assign _8211 = _8207 == _2040;
    assign _8203 = { gnd,
                     _539 };
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8206 <= _2040;
        else
            _8206 <= _8203;
    end
    assign _8197 = { gnd,
                     _539 };
    assign _8199 = _8197 - _7732;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8202 <= _2040;
        else
            _8202 <= _8199;
    end
    assign _531 = host_lane0_div_frac;
    assign _8215 = { gnd,
                     _531 };
    assign _8217 = _8216[7:0];
    assign _8218 = _8213 ? _8217 : _8186;
    assign _8219 = _8183 ? _8218 : _8186;
    assign _8221 = _2704 ? _2177 : _8219;
    assign _532 = _8221;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8186 <= _2177;
        else
            _8186 <= _532;
    end
    assign _8214 = { gnd,
                     _8186 };
    assign _8216 = _8214 + _8215;
    assign _8222 = _8216[8:8];
    assign _8223 = _8213 ? _8222 : g_extra_0;
    assign _8224 = _8183 ? _8223 : g_extra_0;
    assign _8226 = _2704 ? _1936 : _8224;
    assign _533 = _8226;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_extra_0 <= _1936;
        else
            g_extra_0 <= _533;
    end
    assign _8207 = g_extra_0 ? _8206 : _8202;
    assign _8193 = { gnd,
                     g_ph_0 };
    assign _8208 = _8193 == _8207;
    assign _2593 = _2568 & _2592;
    assign _2594 = _2593 & g_hoff_0;
    assign _8191 = ~ _2594;
    assign _2587 = ~ g_hoff_0;
    assign _2586 = _2568 & _2585;
    assign _2588 = _2586 & _2587;
    assign _8190 = ~ _2588;
    assign _8192 = _8190 & _8191;
    assign _8209 = _8192 & _8208;
    assign _2484 = ~ _2476;
    assign _2485 = _2265 | _2484;
    assign _2486 = _2474 & _2485;
    assign _8212 = _2486 ? _8211 : _8209;
    assign _8188 = ~ _2482;
    assign _8187 = ~ _2455;
    assign _8189 = _8187 & _8188;
    assign _8213 = _8189 & _8212;
    assign _8237 = _8213 ? _2095 : _8235;
    assign _8182 = ~ _2455;
    assign _8179 = _2265 & _2474;
    assign _8178 = _2267 | _1210;
    assign _8180 = _8178 | _8179;
    assign _8181 = _8180 | _2724;
    assign _8183 = _8181 & _8182;
    assign _8238 = _8183 ? _8237 : g_ph_0;
    assign _8240 = _2704 ? _2095 : _8238;
    assign _534 = _8240;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_ph_0 <= _2095;
        else
            g_ph_0 <= _534;
    end
    assign _2589 = g_ph_0 < _2574;
    assign _2517 = _2509[7:7];
    assign _2516 = _2509[6:6];
    assign _2515 = _2509[5:5];
    assign _2514 = _2509[4:4];
    assign _2513 = _2509[3:3];
    assign _2512 = _2509[2:2];
    assign _2511 = _2509[1:1];
    assign _536 = pins_hn;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2509 <= _2177;
        else
            _2509 <= _536;
    end
    assign _2510 = _2509[0:0];
    always @* begin
        case (_556)
        0:
            _2518 = _2510;
        1:
            _2518 = _2511;
        2:
            _2518 = _2512;
        3:
            _2518 = _2513;
        4:
            _2518 = _2514;
        5:
            _2518 = _2515;
        6:
            _2518 = _2516;
        default:
            _2518 = _2517;
        endcase
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2521 <= _1936;
        else
            _2521 <= _2518;
    end
    assign _2522 = _2521 == _2467;
    assign _2541 = ~ g_hoff_0;
    assign _2542 = _2541 & _2522;
    assign _2592 = _2542 ? _2591 : _2589;
    assign _2583 = _2546[17:0];
    assign _2581 = _2546[18:18];
    assign _2582 = ~ _2581;
    assign _2584 = { _2582,
                     _2583 };
    assign _2579 = _2576[17:0];
    assign _2570 = _539[15:1];
    assign _2571 = { _1936,
                     _2570 };
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2574 <= _2095;
        else
            _2574 <= _2571;
    end
    assign _2576 = { gnd,
                     _2574,
                     _2168 };
    assign _2577 = _2576[18:18];
    assign _2578 = ~ _2577;
    assign _2580 = { _2578,
                     _2579 };
    assign _2585 = _2580 < _2584;
    assign _8241 = _2585 | _2592;
    assign _8242 = _2568 & _8241;
    assign _8247 = _8242 ? _8246 : _8245;
    assign _8248 = _2482 ? _2522 : _8247;
    assign _8250 = _2704 ? _1936 : _8248;
    assign _537 = _8250;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_hoff_0 <= _1936;
        else
            g_hoff_0 <= _537;
    end
    assign _2524 = g_hoff_0 & _2523;
    assign _2540 = _2524 ? _2539 : _2538;
    assign _2546 = { _2540,
                     _2545,
                     vdd };
    assign _2547 = _2546[18:18];
    assign _2548 = ~ _2547;
    assign _2550 = { _2548,
                     _2549 };
    assign _2502 = _2499[17:0];
    assign _2495 = { _1944,
                     _539 };
    assign _539 = host_lane0_div_int;
    assign _2491 = _539[15:1];
    assign _2493 = { _3766,
                     _2491,
                     _3766 };
    assign _2496 = _2493 - _2495;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2499 <= _2881;
        else
            _2499 <= _2496;
    end
    assign _2500 = _2499[18:18];
    assign _2501 = ~ _2500;
    assign _2503 = { _2501,
                     _2502 };
    assign _2551 = _2503 < _2550;
    assign _2565 = _2551 & _2564;
    assign _1210 = g_mode_0 == _3580;
    assign _2488 = _2267 | _1210;
    assign _2487 = _2474 & _2476;
    assign _2489 = _2487 & _2488;
    assign _2566 = _2489 & _2565;
    assign _2568 = _2566 & _2567;
    assign _8175 = _2568 | _2482;
    assign _8252 = _8175 ? _3725 : _3943;
    assign _8254 = _2653 ? _1936 : _8252;
    assign _8256 = _2704 ? _1936 : _8254;
    assign _540 = _8256;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3943 <= _1936;
        else
            _3943 <= _540;
    end
    assign _3939 = ~ _2455;
    assign _3940 = _2476 & _3939;
    assign _3944 = _3940 & _3943;
    assign _3946 = _3944 & _3945;
    assign _3950 = _3946 ? _3949 : _2467;
    assign _3938 = _560 == _2168;
    assign _3954 = _3938 ? _3953 : _3950;
    assign _8257 = _2662 ? _6890 : g_sr_0;
    assign _8258 = _3963 ? g_sr_0 : _8257;
    assign _8259 = _2653 ? _8258 : g_sr_0;
    assign _8261 = _2704 ? _2095 : _8259;
    assign _541 = _8261;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_sr_0 <= _2095;
        else
            g_sr_0 <= _541;
    end
    assign _6889 = g_sr_0[14:0];
    assign _6890 = { _6889,
                     _3954 };
    assign _6891 = _6890 ^ _527;
    assign _6892 = _6891 & _525;
    assign _6894 = _6892 == _2095;
    assign _543 = host_lane0_crc_resid;
    assign _6884 = ~ _543;
    assign _6885 = _6884 | g_hunt_0;
    assign _6895 = _6885 & _6894;
    assign _8263 = _6895 ? _1936 : g_hunt_0;
    assign _8264 = _2662 ? _8263 : g_hunt_0;
    assign _8265 = _3963 ? g_hunt_0 : _8264;
    assign _8266 = _2653 ? _8265 : g_hunt_0;
    assign _8268 = _2704 ? _8267 : _8266;
    assign _544 = _8268;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_hunt_0 <= _1936;
        else
            g_hunt_0 <= _544;
    end
    assign _6909 = ~ g_hunt_0;
    assign _6908 = _2653 & _2662;
    assign _6910 = _6908 & _6909;
    assign _6912 = _6910 & _6911;
    assign _6913 = _6912 & _2745;
    assign _8284 = _6913 ? _8283 : _8281;
    assign _2662 = ~ _2661;
    assign _8285 = _2662 ? _8284 : _8281;
    assign _8286 = _3963 ? _8281 : _8285;
    assign _8277 = g_left_0 - _6854;
    assign _8278 = g_data_left_0 ? g_left_0 : _8277;
    assign _8279 = _2661 ? g_left_0 : _8278;
    assign _8280 = _2746 ? _8279 : g_left_0;
    assign _8281 = _2738 ? _8280 : g_left_0;
    assign _8287 = _2653 ? _8286 : _8281;
    assign _8288 = _8275 ? _521 : _8287;
    assign _8290 = _2704 ? _736 : _8288;
    assign _545 = _8290;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_left_0 <= _736;
        else
            g_left_0 <= _545;
    end
    assign _2744 = g_left_0 == _736;
    assign _2745 = ~ _2744;
    assign _2739 = _2661 | g_data_left_0;
    assign _2746 = _2739 | _2745;
    assign _8295 = _2746 ? _8294 : g_cnt_0;
    assign _8296 = _2738 ? _8295 : g_cnt_0;
    assign _8302 = _2653 ? _8301 : _8296;
    assign _8304 = _2704 ? _2095 : _8302;
    assign _546 = _8304;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_cnt_0 <= _2095;
        else
            g_cnt_0 <= _546;
    end
    assign g_data_left_0 = g_cnt_0 < _2680;
    assign _3586 = ~ _2661;
    assign _3587 = _3586 & g_data_left_0;
    assign _3590 = _3587 & _3589;
    assign _4613 = _2738 & _3590;
    assign _4615 = _4613 & _4614;
    assign _8305 = ~ _566;
    assign _8306 = _550 & _8305;
    assign _8307 = _8306 & _4615;
    assign _8311 = _8307 ? _1936 : _8309;
    assign _8069 = f_lane_cmd == _3714;
    assign _8064 = _571[2:2];
    assign _8065 = _8064 ^ f_slot;
    assign _8066 = _659 & _8065;
    assign _8067 = ~ _8066;
    assign _8070 = _8067 & _8069;
    assign _8313 = _8070 ? _1936 : _8311;
    assign _8095 = _571[2:2];
    assign _8096 = _8095 ^ f_slot;
    assign _8097 = _659 & _8096;
    assign _8098 = ~ _8097;
    assign _8099 = ~ _8098;
    assign _8100 = _568 | _8099;
    assign _8101 = _3906 & _8100;
    assign _8092 = f_lane_cmd == _3705;
    assign _8087 = _571[2:2];
    assign _8088 = _8087 ^ f_slot;
    assign _8089 = _659 & _8088;
    assign _8090 = ~ _8089;
    assign _8093 = _8090 & _8092;
    assign _8094 = _8093 | _3901;
    assign _8102 = _8094 | _8101;
    assign _8085 = f_lane_cmd == _3711;
    assign _8080 = _571[2:2];
    assign _8081 = _8080 ^ f_slot;
    assign _8082 = _659 & _8081;
    assign _8083 = ~ _8082;
    assign _8086 = _8083 & _8085;
    assign _8103 = _8086 | _8102;
    assign _8315 = _8103 ? _1936 : _8313;
    assign _547 = _8315;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2272 <= _1936;
        else
            _2272 <= _547;
    end
    assign _8317 = _2272 | _8316;
    assign _548 = _8317;
    assign _2721 = ~ _566;
    assign _550 = host_pkt0_en;
    assign _2722 = _550 & _2721;
    assign _2265 = g_mode_0 == _2168;
    assign _2723 = _2265 & _2722;
    assign _2724 = _2723 & _548;
    assign _2725 = _2267 | _2724;
    assign _2727 = _2725 & _2726;
    assign _2738 = _2727 & _2737;
    assign _8335 = _2738 ? _8334 : g_run_0;
    assign _8353 = _2653 ? _8352 : _8335;
    assign _8355 = _2704 ? _1944 : _8353;
    assign _551 = _8355;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_run_0 <= _1944;
        else
            g_run_0 <= _551;
    end
    assign _2660 = g_run_0 == _310;
    assign _553 = host_lane0_stuff;
    assign _2655 = _553 == _3766;
    assign _2656 = ~ _2655;
    assign _2661 = _2656 & _2660;
    assign _3963 = _2661 & _3962;
    assign _8368 = _3963 ? _8357 : _8367;
    assign _8357 = _2482 ? _1936 : g_slip_0;
    assign _8369 = _2653 ? _8368 : _8357;
    assign _8371 = _2704 ? _1936 : _8369;
    assign _554 = _8371;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_slip_0 <= _1936;
        else
            g_slip_0 <= _554;
    end
    assign _2476 = _560 == _2169;
    assign _2473 = ~ _2455;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2470 <= _1936;
        else
            _2470 <= _2467;
    end
    assign _2463 = _690[7:7];
    assign _2462 = _690[6:6];
    assign _2461 = _690[5:5];
    assign _2460 = _690[4:4];
    assign _2459 = _690[3:3];
    assign _2458 = _690[2:2];
    assign _2457 = _690[1:1];
    assign _2456 = _690[0:0];
    assign _556 = host_lane0_data_pin;
    always @* begin
        case (_556)
        0:
            _2464 = _2456;
        1:
            _2464 = _2457;
        2:
            _2464 = _2458;
        3:
            _2464 = _2459;
        4:
            _2464 = _2460;
        5:
            _2464 = _2461;
        6:
            _2464 = _2462;
        default:
            _2464 = _2463;
        endcase
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _2467 <= _1936;
        else
            _2467 <= _2464;
    end
    assign _2471 = _2467 ^ _2470;
    assign _2472 = _566 & _2471;
    assign _2474 = _2472 & _2473;
    assign _2477 = _2474 & _2476;
    assign _2478 = _2477 & _2267;
    assign _2482 = _2478 & g_slip_0;
    assign _2483 = ~ _2482;
    assign _2618 = _2483 & _2617;
    assign _558 = host_lane0_samp_lane;
    assign _2454 = _566 & _558;
    assign _2455 = _562 | _2454;
    assign _2652 = _2455 ? _2651 : _2618;
    assign _560 = host_lane0_code;
    assign _3921 = _560 == _2169;
    assign _3922 = ~ _3921;
    assign _562 = host_lane0_clk_pin_en;
    assign _3918 = ~ _562;
    assign _564 = host_lane0_readback;
    assign _566 = host_lane0_dir;
    assign _3915 = ~ _566;
    assign _3916 = _2267 & _3915;
    assign _3917 = _3916 & _564;
    assign _3919 = _3917 & _3918;
    assign _3923 = _3919 & _3922;
    assign _3924 = _3923 & _2652;
    assign _3929 = _3924 & _3928;
    assign _8385 = _3929 ? _3766 : _8383;
    assign _8439 = _2653 ? _8438 : _8385;
    assign _2716 = f_lane_cmd == _3711;
    assign _2711 = _571[2:2];
    assign _2712 = _2711 ^ f_slot;
    assign _2713 = _659 & _2712;
    assign _2714 = ~ _2713;
    assign _2717 = _2714 & _2716;
    assign _8441 = _2717 ? _3766 : _8439;
    assign _8274 = f_lane_cmd == _3709;
    assign _8269 = _571[2:2];
    assign _8270 = _8269 ^ f_slot;
    assign _8271 = _659 & _8270;
    assign _8272 = ~ _8271;
    assign _8275 = _8272 & _8274;
    assign _8448 = _8275 ? _8447 : _8441;
    assign _2703 = f_lane_cmd == _3714;
    assign _2698 = _571[2:2];
    assign _2699 = _2698 ^ f_slot;
    assign _2700 = _659 & _2699;
    assign _2701 = ~ _2700;
    assign _2704 = _2701 & _2703;
    assign _8455 = _2704 ? _8454 : _8448;
    assign _3907 = _571[2:2];
    assign _3908 = _3907 ^ f_slot;
    assign _3909 = _659 & _3908;
    assign _3910 = ~ _3909;
    assign _3911 = ~ _3910;
    assign _568 = host_halt_both;
    assign _3912 = _568 | _3911;
    assign _3913 = _3906 & _3912;
    assign _3390 = _1390[81:79];
    assign _3389 = _1378[81:79];
    assign _3388 = _1369[81:79];
    assign _3387 = _734[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3387;
        1:
            f_w_tx_pin = _3388;
        2:
            f_w_tx_pin = _3389;
        default:
            f_w_tx_pin = _3390;
        endcase
    end
    assign _8372 = ~ _3384;
    assign _8373 = _2127 & _8372;
    assign _8375 = _8373 ? f_w_tx_pin : _1944;
    assign f_lane_cmd = _8375;
    assign _3895 = f_lane_cmd == _3705;
    assign _571 = host_owners;
    assign _3890 = _571[2:2];
    assign _3891 = _3890 ^ f_slot;
    assign _3892 = _659 & _3891;
    assign _3893 = ~ _3892;
    assign _3896 = _3893 & _3895;
    assign _3902 = _3896 | _3901;
    assign _3914 = _3902 | _3913;
    assign _8457 = _3914 ? _3766 : _8455;
    assign _572 = _8457;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_mode_0 <= _3766;
        else
            g_mode_0 <= _572;
    end
    assign _2267 = g_mode_0 == _2169;
    assign _2453 = _2267 & _566;
    assign _2653 = _2453 & _2652;
    assign _2663 = _2653 & _2662;
    assign _2668 = _2663 & _2667;
    assign _2682 = _2668 & g_data_left_0;
    assign _2691 = _2682 & _2690;
    assign g_rx_push_0 = _2691 & _2696;
    assign _2707 = g_rx_push_0 & _2706;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            g_push_r_0 <= _1936;
        else
            g_push_r_0 <= _2707;
    end
    assign _2764 = g_push_r_0 | _2763;
    assign _4048 = _2764 & _4047;
    assign _4060 = _4048 & _4059;
    assign _7093 = _4060 | _4111;
    assign _574 = host_rx_to_tx;
    assign _7094 = _574 & _7093;
    assign _575 = _7094;
    assign _6365 = _575 | _6364;
    assign _6367 = _6365 & _6366;
    assign _8458 = _6367 ^ _7529;
    assign _8464 = _8458 ? _8463 : _576;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8467 <= _736;
        else
            _8467 <= _8464;
    end
    assign _576 = _8467;
    assign f_tx_empty = _576 == _736;
    assign _1157 = f_tx_empty | _1156;
    assign _8475 = ~ _1157;
    assign _3460 = _3438 == _2169;
    assign _3458 = _3438 == _2168;
    assign _3461 = _3458 | _3460;
    assign _3099 = _1390[93:91];
    assign _3098 = _1378[93:91];
    assign _3097 = _1369[93:91];
    assign _3096 = _734[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3096;
        1:
            f_w_rx_pin = _3097;
        2:
            f_w_rx_pin = _3098;
        default:
            f_w_rx_pin = _3099;
        endcase
    end
    assign _3453 = f_w_rx_pin[1:0];
    assign _3455 = _3453 == _3580;
    assign _3383 = _1390[78:78];
    assign _3382 = _1378[78:78];
    assign _3381 = _1369[78:78];
    assign _3380 = _734[78:78];
    always @* begin
        case (f_winner)
        0:
            _3384 = _3380;
        1:
            _3384 = _3381;
        2:
            _3384 = _3382;
        default:
            _3384 = _3383;
        endcase
    end
    assign _3451 = ~ _3384;
    assign _3106 = _1390[88:87];
    assign _3105 = _1378[88:87];
    assign _3104 = _1369[88:87];
    assign _3103 = _734[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3103;
        1:
            f_w_rx_op = _3104;
        2:
            f_w_rx_op = _3105;
        default:
            f_w_rx_op = _3106;
        endcase
    end
    assign _3449 = f_w_rx_op == _3766;
    assign _578 = host_tbl_en;
    assign _3447 = _578 & _2127;
    assign _3450 = _3447 & _3449;
    assign _3452 = _3450 & _3451;
    assign _3456 = _3452 & _3455;
    assign f_tb_load = _3456 & _3461;
    assign _8474 = ~ f_tb_load;
    assign _8476 = _8474 & _8475;
    assign _8480 = _8476 & _8479;
    assign _8471 = f_a_tx_op == _2169;
    assign _3439 = f_rec[20:19];
    assign _3437 = _1390[86:85];
    assign _3436 = _1378[86:85];
    assign _3435 = _1369[86:85];
    assign _3434 = _734[86:85];
    always @* begin
        case (f_winner)
        0:
            _3438 = _3434;
        1:
            _3438 = _3435;
        2:
            _3438 = _3436;
        default:
            _3438 = _3437;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3439 : _3438;
    assign _8469 = f_a_tx_op == _2168;
    assign _8472 = _8469 | _8471;
    assign _8473 = f_act_en & _8472;
    assign _8481 = _8473 ? _8480 : f_tx_last;
    assign _579 = _8481;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8484 <= _1936;
        else
            _8484 <= _579;
    end
    assign _8488 = _659 ? _8487 : _8484;
    assign f_tx_last = _8488;
    assign _1571 = _1369[61:61];
    assign _1570 = _1568 == _3687;
    assign _1572 = _1570 & _1571;
    assign _1573 = _1572 & f_tx_last;
    assign _1574 = ~ _1573;
    assign _1568 = _1369[60:57];
    always @* begin
        case (_1568)
        0:
            _1575 = _1574;
        1:
            _1575 = _1143;
        2:
            _1575 = _1144;
        3:
            _1575 = _1145;
        4:
            _1575 = _1157;
        5:
            _1575 = _1164;
        6:
            _1575 = f_flag6;
        7:
            _1575 = f_match_a;
        8:
            _1575 = _1215;
        9:
            _1575 = _1223;
        10:
            _1575 = _1231;
        11:
            _1575 = _1239;
        12:
            _1575 = _1249;
        13:
            _1575 = f_flag13;
        14:
            _1575 = _1284;
        default:
            _1575 = f_flag15;
        endcase
    end
    assign _1576 = _1575 ^ _1571;
    assign _1560 = { _1556,
                     gnd };
    assign _1559 = { gnd,
                     _1556 };
    assign _1561 = _1523 ? _1560 : _1559;
    assign _1556 = _1369[37:23];
    assign _1558 = _1556 == _2047;
    assign _1563 = _1558 ? _1931 : _1561;
    assign _1565 = _1563 == _1931;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1551 <= _2040;
        else
            _1551 <= _1548;
    end
    assign _1540 = { _1536,
                     gnd };
    assign _1539 = { gnd,
                     _1536 };
    assign _1541 = _1456 ? _1540 : _1539;
    assign _1535 = _787[65:51];
    assign _1534 = _586[65:51];
    assign _1532 = f_beat == _3711;
    assign _1533 = _779 & _1532;
    assign _1536 = _1533 ? _1535 : _1534;
    assign _1538 = _1536 == _2047;
    assign _1543 = _1538 ? _1931 : _1541;
    assign _1544 = { gnd,
                     _1543 };
    assign _1545 = _1544 + _1512;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1548 <= _2040;
        else
            _1548 <= _1545;
    end
    assign _1552 = _659 ? _1551 : _1548;
    assign _1553 = _1552 < _1450;
    assign _1554 = ~ _1553;
    assign _1526 = { _1524,
                     gnd };
    assign _1524 = _1369[22:8];
    assign _1525 = { gnd,
                     _1524 };
    assign _1523 = _1369[38:38];
    assign _1527 = _1523 ? _1526 : _1525;
    assign _1529 = _1527 == _2095;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1519 <= _2040;
        else
            _1519 <= _1516;
    end
    assign _1512 = { _2001,
                     _1511 };
    assign _1464 = { _1462,
                     gnd };
    assign _1461 = _787[50:36];
    assign _1460 = _586[50:36];
    assign _1458 = f_beat == _3711;
    assign _1459 = _779 & _1458;
    assign _1462 = _1459 ? _1461 : _1460;
    assign _1463 = { gnd,
                     _1462 };
    assign _1455 = _787[66:66];
    assign _1454 = _586[66:66];
    assign _1452 = f_beat == _3711;
    assign _1453 = _779 & _1452;
    assign _1456 = _1453 ? _1455 : _1454;
    assign _1465 = _1456 ? _1464 : _1463;
    assign _1466 = { gnd,
                     _1465 };
    assign _1513 = _1466 + _1512;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1516 <= _2040;
        else
            _1516 <= _1513;
    end
    assign _1520 = _659 ? _1519 : _1516;
    assign gnd = 1'b0;
    assign _1450 = { gnd,
                     _1447 };
    assign _1521 = _1450 < _1520;
    assign _1522 = ~ _1521;
    assign _1530 = _1522 | _1529;
    assign _1555 = _1530 & _1554;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8524 <= _2095;
        else
            _8524 <= _8521;
    end
    assign _8515 = { _1951,
                     _8514 };
    assign _8508 = f_pre_fix & f_tick;
    assign _8509 = { _8788,
                     _8508 };
    assign _8505 = _582 + _8785;
    assign _8501 = _582 == _1931;
    assign _8502 = ~ _8501;
    assign _8503 = f_tick & _8502;
    assign _8506 = _8503 ? _8505 : _582;
    assign _8498 = f_ent_rst[2:2];
    assign _8499 = f_pre_fix & _8498;
    assign _8510 = _8499 ? _8509 : _8506;
    assign _8496 = f_a_rst[2:2];
    assign _8497 = f_act_en & _8496;
    assign _8516 = _8497 ? _8515 : _8510;
    assign _8518 = f_start_ok ? _2095 : _8516;
    assign _581 = _8518;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8521 <= _2095;
        else
            _8521 <= _581;
    end
    assign _8525 = _659 ? _8524 : _8521;
    assign _582 = _8525;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8717 <= _2095;
        else
            _8717 <= _8714;
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1913 <= _1944;
        else
            _1913 <= _1910;
    end
    assign _1899 = _1869[0:0];
    assign _1901 = _1899 ? _1071 : _1944;
    assign _1896 = _1869[1:1];
    assign _1898 = _1896 ? _1041 : _1944;
    assign _1902 = _1898 < _1901;
    assign _1903 = _1902 ? _1901 : _1898;
    assign _1891 = _1869[2:2];
    assign _1893 = _1891 ? _1009 : _1944;
    assign _1888 = _1869[3:3];
    assign _1890 = _1888 ? _979 : _1944;
    assign _1894 = _1890 < _1893;
    assign _1895 = _1894 ? _1893 : _1890;
    assign _1904 = _1895 < _1903;
    assign _1905 = _1904 ? _1903 : _1895;
    assign _1881 = _1869[4:4];
    assign _1883 = _1881 ? _945 : _1944;
    assign _1878 = _1869[5:5];
    assign _1880 = _1878 ? _915 : _1944;
    assign _1884 = _1880 < _1883;
    assign _1885 = _1884 ? _1883 : _1880;
    assign _1873 = _1869[6:6];
    assign _1875 = _1873 ? _883 : _1944;
    assign _1868 = _787[35:28];
    assign _1867 = _639[35:28];
    assign _1865 = f_beat == _3705;
    assign _1866 = _779 & _1865;
    assign _1869 = _1866 ? _1868 : _1867;
    assign _1870 = _1869[7:7];
    assign _1872 = _1870 ? _853 : _1944;
    assign _1876 = _1872 < _1875;
    assign _1877 = _1876 ? _1875 : _1872;
    assign _1886 = _1877 < _1885;
    assign _1887 = _1886 ? _1885 : _1877;
    assign _1906 = _1887 < _1905;
    assign _1907 = _1906 ? _1905 : _1887;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1910 <= _1944;
        else
            _1910 <= _1907;
    end
    assign f_adjage3 = _659 ? _1913 : _1910;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1805 <= _1944;
        else
            _1805 <= _1802;
    end
    assign _1716 = _1686[0:0];
    assign _1718 = _1716 ? _1071 : _1944;
    assign _1713 = _1686[1:1];
    assign _1715 = _1713 ? _1041 : _1944;
    assign _1719 = _1715 < _1718;
    assign _1720 = _1719 ? _1718 : _1715;
    assign _1708 = _1686[2:2];
    assign _1710 = _1708 ? _1009 : _1944;
    assign _1705 = _1686[3:3];
    assign _1707 = _1705 ? _979 : _1944;
    assign _1711 = _1707 < _1710;
    assign _1712 = _1711 ? _1710 : _1707;
    assign _1721 = _1712 < _1720;
    assign _1722 = _1721 ? _1720 : _1712;
    assign _1698 = _1686[4:4];
    assign _1700 = _1698 ? _945 : _1944;
    assign _1695 = _1686[5:5];
    assign _1697 = _1695 ? _915 : _1944;
    assign _1701 = _1697 < _1700;
    assign _1702 = _1701 ? _1700 : _1697;
    assign _1690 = _1686[6:6];
    assign _1692 = _1690 ? _883 : _1944;
    assign _1685 = _787[63:56];
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8537 <= _8839;
        else
            _8537 <= _3751;
    end
    assign _8533 = _8529 ? _787 : _584;
    assign _8529 = f_beat == _3709;
    assign _8530 = _8529 ? _787 : _584;
    assign _8531 = f_late ? _8530 : _584;
    assign _8527 = _644 == _2169;
    assign _8532 = _8527 ? _8531 : _584;
    assign _8526 = _644 == _2168;
    assign _8534 = _8526 ? _8533 : _8532;
    assign _583 = _8534;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3751 <= _8839;
        else
            _3751 <= _583;
    end
    assign _8538 = _659 ? _8537 : _3751;
    assign _584 = _8538;
    assign _1684 = _584[63:56];
    assign _1682 = f_beat == _3709;
    assign _1683 = _779 & _1682;
    assign _1686 = _1683 ? _1685 : _1684;
    assign _1687 = _1686[7:7];
    assign _1689 = _1687 ? _853 : _1944;
    assign _1693 = _1689 < _1692;
    assign _1694 = _1693 ? _1692 : _1689;
    assign _1703 = _1694 < _1702;
    assign _1704 = _1703 ? _1702 : _1694;
    assign _1723 = _1704 < _1722;
    assign _1724 = _1723 ? _1722 : _1704;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1802 <= _1944;
        else
            _1802 <= _1724;
    end
    assign f_adjage2 = _659 ? _1805 : _1802;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1592 <= _1944;
        else
            _1592 <= _1589;
    end
    assign _1503 = _1473[0:0];
    assign _1505 = _1503 ? _1071 : _1944;
    assign _1500 = _1473[1:1];
    assign _1502 = _1500 ? _1041 : _1944;
    assign _1506 = _1502 < _1505;
    assign _1507 = _1506 ? _1505 : _1502;
    assign _1495 = _1473[2:2];
    assign _1497 = _1495 ? _1009 : _1944;
    assign _1492 = _1473[3:3];
    assign _1494 = _1492 ? _979 : _1944;
    assign _1498 = _1494 < _1497;
    assign _1499 = _1498 ? _1497 : _1494;
    assign _1508 = _1499 < _1507;
    assign _1509 = _1508 ? _1507 : _1499;
    assign _1485 = _1473[4:4];
    assign _1487 = _1485 ? _945 : _1944;
    assign _1482 = _1473[5:5];
    assign _1484 = _1482 ? _915 : _1944;
    assign _1488 = _1484 < _1487;
    assign _1489 = _1488 ? _1487 : _1484;
    assign _1477 = _1473[6:6];
    assign _1479 = _1477 ? _883 : _1944;
    assign _1472 = _787[35:28];
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8550 <= _8839;
        else
            _8550 <= _3755;
    end
    assign _8546 = _8542 ? _787 : _586;
    assign _8542 = f_beat == _3711;
    assign _8543 = _8542 ? _787 : _586;
    assign _8544 = f_late ? _8543 : _586;
    assign _8540 = _644 == _2169;
    assign _8545 = _8540 ? _8544 : _586;
    assign _8539 = _644 == _2168;
    assign _8547 = _8539 ? _8546 : _8545;
    assign _585 = _8547;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3755 <= _8839;
        else
            _3755 <= _585;
    end
    assign _8551 = _659 ? _8550 : _3755;
    assign _586 = _8551;
    assign _1471 = _586[35:28];
    assign _1469 = f_beat == _3711;
    assign _1470 = _779 & _1469;
    assign _1473 = _1470 ? _1472 : _1471;
    assign _1474 = _1473[7:7];
    assign _1476 = _1474 ? _853 : _1944;
    assign _1480 = _1476 < _1479;
    assign _1481 = _1480 ? _1479 : _1476;
    assign _1490 = _1481 < _1489;
    assign _1491 = _1490 ? _1489 : _1481;
    assign _1510 = _1491 < _1509;
    assign _1511 = _1510 ? _1509 : _1491;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1589 <= _1944;
        else
            _1589 <= _1511;
    end
    assign f_adjage1 = _659 ? _1592 : _1589;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1317 <= _1944;
        else
            _1317 <= _1314;
    end
    assign _1069 = { _3766,
                     f_tick };
    assign _1066 = { _3766,
                     f_tick };
    assign _1063 = f_tage0 + _3714;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8563 <= _1944;
        else
            _8563 <= _8560;
    end
    assign _8555 = f_late ? _1070 : _1944;
    assign _8553 = _644 == _2169;
    assign _8556 = _8553 ? _8555 : f_tage0;
    assign _8552 = _644 == _2168;
    assign _8557 = _8552 ? _1070 : _8556;
    assign _587 = _8557;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8560 <= _1944;
        else
            _8560 <= _587;
    end
    assign _8564 = _659 ? _8563 : _8560;
    assign f_tage0 = _8564;
    assign _1058 = f_tage0 == _3556;
    assign _1059 = ~ _1058;
    assign _1056 = f_changed[0:0];
    assign _1060 = _1056 & _1059;
    assign _1061 = _1060 & f_tick;
    assign _1064 = _1061 ? _1063 : f_tage0;
    assign _1053 = f_changed[0:0];
    assign _1054 = ~ _1053;
    assign _1052 = f_chg_now[0:0];
    assign _1055 = _1052 & _1054;
    assign _1067 = _1055 ? _1066 : _1064;
    assign _1049 = f_changed[0:0];
    assign _1048 = f_chg_now[0:0];
    assign _1050 = _1048 | _1049;
    assign _1051 = f_pre_fix & _1050;
    assign _1070 = _1051 ? _1069 : _1067;
    assign _1045 = f_changed_all[0:0];
    assign _1046 = _779 & _1045;
    assign _1071 = _1046 ? _1070 : _1944;
    assign _1043 = _806[0:0];
    assign _1072 = _1043 ? _1071 : _1944;
    assign _1039 = { _3766,
                     f_tick };
    assign _1036 = { _3766,
                     f_tick };
    assign _1033 = f_tage1 + _3714;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8576 <= _1944;
        else
            _8576 <= _8573;
    end
    assign _8568 = f_late ? _1040 : _1944;
    assign _8566 = _644 == _2169;
    assign _8569 = _8566 ? _8568 : f_tage1;
    assign _8565 = _644 == _2168;
    assign _8570 = _8565 ? _1040 : _8569;
    assign _589 = _8570;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8573 <= _1944;
        else
            _8573 <= _589;
    end
    assign _8577 = _659 ? _8576 : _8573;
    assign f_tage1 = _8577;
    assign _1028 = f_tage1 == _3556;
    assign _1029 = ~ _1028;
    assign _1026 = f_changed[1:1];
    assign _1030 = _1026 & _1029;
    assign _1031 = _1030 & f_tick;
    assign _1034 = _1031 ? _1033 : f_tage1;
    assign _1023 = f_changed[1:1];
    assign _1024 = ~ _1023;
    assign _1022 = f_chg_now[1:1];
    assign _1025 = _1022 & _1024;
    assign _1037 = _1025 ? _1036 : _1034;
    assign _1019 = f_changed[1:1];
    assign _1018 = f_chg_now[1:1];
    assign _1020 = _1018 | _1019;
    assign _1021 = f_pre_fix & _1020;
    assign _1040 = _1021 ? _1039 : _1037;
    assign _1015 = f_changed_all[1:1];
    assign _1016 = _779 & _1015;
    assign _1041 = _1016 ? _1040 : _1944;
    assign _1013 = _806[1:1];
    assign _1042 = _1013 ? _1041 : _1944;
    assign _1073 = _1042 < _1072;
    assign _1074 = _1073 ? _1072 : _1042;
    assign _1007 = { _3766,
                     f_tick };
    assign _1004 = { _3766,
                     f_tick };
    assign _1001 = f_tage2 + _3714;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8589 <= _1944;
        else
            _8589 <= _8586;
    end
    assign _8581 = f_late ? _1008 : _1944;
    assign _8579 = _644 == _2169;
    assign _8582 = _8579 ? _8581 : f_tage2;
    assign _8578 = _644 == _2168;
    assign _8583 = _8578 ? _1008 : _8582;
    assign _591 = _8583;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8586 <= _1944;
        else
            _8586 <= _591;
    end
    assign _8590 = _659 ? _8589 : _8586;
    assign f_tage2 = _8590;
    assign _996 = f_tage2 == _3556;
    assign _997 = ~ _996;
    assign _994 = f_changed[2:2];
    assign _998 = _994 & _997;
    assign _999 = _998 & f_tick;
    assign _1002 = _999 ? _1001 : f_tage2;
    assign _991 = f_changed[2:2];
    assign _992 = ~ _991;
    assign _990 = f_chg_now[2:2];
    assign _993 = _990 & _992;
    assign _1005 = _993 ? _1004 : _1002;
    assign _987 = f_changed[2:2];
    assign _986 = f_chg_now[2:2];
    assign _988 = _986 | _987;
    assign _989 = f_pre_fix & _988;
    assign _1008 = _989 ? _1007 : _1005;
    assign _983 = f_changed_all[2:2];
    assign _984 = _779 & _983;
    assign _1009 = _984 ? _1008 : _1944;
    assign _981 = _806[2:2];
    assign _1010 = _981 ? _1009 : _1944;
    assign _977 = { _3766,
                    f_tick };
    assign _974 = { _3766,
                    f_tick };
    assign _971 = f_tage3 + _3714;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8602 <= _1944;
        else
            _8602 <= _8599;
    end
    assign _8594 = f_late ? _978 : _1944;
    assign _8592 = _644 == _2169;
    assign _8595 = _8592 ? _8594 : f_tage3;
    assign _8591 = _644 == _2168;
    assign _8596 = _8591 ? _978 : _8595;
    assign _593 = _8596;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8599 <= _1944;
        else
            _8599 <= _593;
    end
    assign _8603 = _659 ? _8602 : _8599;
    assign f_tage3 = _8603;
    assign _966 = f_tage3 == _3556;
    assign _967 = ~ _966;
    assign _964 = f_changed[3:3];
    assign _968 = _964 & _967;
    assign _969 = _968 & f_tick;
    assign _972 = _969 ? _971 : f_tage3;
    assign _961 = f_changed[3:3];
    assign _962 = ~ _961;
    assign _960 = f_chg_now[3:3];
    assign _963 = _960 & _962;
    assign _975 = _963 ? _974 : _972;
    assign _957 = f_changed[3:3];
    assign _956 = f_chg_now[3:3];
    assign _958 = _956 | _957;
    assign _959 = f_pre_fix & _958;
    assign _978 = _959 ? _977 : _975;
    assign _953 = f_changed_all[3:3];
    assign _954 = _779 & _953;
    assign _979 = _954 ? _978 : _1944;
    assign _951 = _806[3:3];
    assign _980 = _951 ? _979 : _1944;
    assign _1011 = _980 < _1010;
    assign _1012 = _1011 ? _1010 : _980;
    assign _1075 = _1012 < _1074;
    assign _1076 = _1075 ? _1074 : _1012;
    assign _943 = { _3766,
                    f_tick };
    assign _940 = { _3766,
                    f_tick };
    assign _937 = f_tage4 + _3714;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8615 <= _1944;
        else
            _8615 <= _8612;
    end
    assign _8607 = f_late ? _944 : _1944;
    assign _8605 = _644 == _2169;
    assign _8608 = _8605 ? _8607 : f_tage4;
    assign _8604 = _644 == _2168;
    assign _8609 = _8604 ? _944 : _8608;
    assign _595 = _8609;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8612 <= _1944;
        else
            _8612 <= _595;
    end
    assign _8616 = _659 ? _8615 : _8612;
    assign f_tage4 = _8616;
    assign _932 = f_tage4 == _3556;
    assign _933 = ~ _932;
    assign _930 = f_changed[4:4];
    assign _934 = _930 & _933;
    assign _935 = _934 & f_tick;
    assign _938 = _935 ? _937 : f_tage4;
    assign _927 = f_changed[4:4];
    assign _928 = ~ _927;
    assign _926 = f_chg_now[4:4];
    assign _929 = _926 & _928;
    assign _941 = _929 ? _940 : _938;
    assign _923 = f_changed[4:4];
    assign _922 = f_chg_now[4:4];
    assign _924 = _922 | _923;
    assign _925 = f_pre_fix & _924;
    assign _944 = _925 ? _943 : _941;
    assign _919 = f_changed_all[4:4];
    assign _920 = _779 & _919;
    assign _945 = _920 ? _944 : _1944;
    assign _917 = _806[4:4];
    assign _946 = _917 ? _945 : _1944;
    assign _913 = { _3766,
                    f_tick };
    assign _910 = { _3766,
                    f_tick };
    assign _907 = f_tage5 + _3714;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8628 <= _1944;
        else
            _8628 <= _8625;
    end
    assign _8620 = f_late ? _914 : _1944;
    assign _8618 = _644 == _2169;
    assign _8621 = _8618 ? _8620 : f_tage5;
    assign _8617 = _644 == _2168;
    assign _8622 = _8617 ? _914 : _8621;
    assign _597 = _8622;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8625 <= _1944;
        else
            _8625 <= _597;
    end
    assign _8629 = _659 ? _8628 : _8625;
    assign f_tage5 = _8629;
    assign _902 = f_tage5 == _3556;
    assign _903 = ~ _902;
    assign _900 = f_changed[5:5];
    assign _904 = _900 & _903;
    assign _905 = _904 & f_tick;
    assign _908 = _905 ? _907 : f_tage5;
    assign _897 = f_changed[5:5];
    assign _898 = ~ _897;
    assign _896 = f_chg_now[5:5];
    assign _899 = _896 & _898;
    assign _911 = _899 ? _910 : _908;
    assign _893 = f_changed[5:5];
    assign _892 = f_chg_now[5:5];
    assign _894 = _892 | _893;
    assign _895 = f_pre_fix & _894;
    assign _914 = _895 ? _913 : _911;
    assign _889 = f_changed_all[5:5];
    assign _890 = _779 & _889;
    assign _915 = _890 ? _914 : _1944;
    assign _887 = _806[5:5];
    assign _916 = _887 ? _915 : _1944;
    assign _947 = _916 < _946;
    assign _948 = _947 ? _946 : _916;
    assign _881 = { _3766,
                    f_tick };
    assign _878 = { _3766,
                    f_tick };
    assign _875 = f_tage6 + _3714;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8641 <= _1944;
        else
            _8641 <= _8638;
    end
    assign _8633 = f_late ? _882 : _1944;
    assign _8631 = _644 == _2169;
    assign _8634 = _8631 ? _8633 : f_tage6;
    assign _8630 = _644 == _2168;
    assign _8635 = _8630 ? _882 : _8634;
    assign _599 = _8635;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8638 <= _1944;
        else
            _8638 <= _599;
    end
    assign _8642 = _659 ? _8641 : _8638;
    assign f_tage6 = _8642;
    assign _870 = f_tage6 == _3556;
    assign _871 = ~ _870;
    assign _868 = f_changed[6:6];
    assign _872 = _868 & _871;
    assign _873 = _872 & f_tick;
    assign _876 = _873 ? _875 : f_tage6;
    assign _865 = f_changed[6:6];
    assign _866 = ~ _865;
    assign _864 = f_chg_now[6:6];
    assign _867 = _864 & _866;
    assign _879 = _867 ? _878 : _876;
    assign _861 = f_changed[6:6];
    assign _860 = f_chg_now[6:6];
    assign _862 = _860 | _861;
    assign _863 = f_pre_fix & _862;
    assign _882 = _863 ? _881 : _879;
    assign _857 = f_changed_all[6:6];
    assign _858 = _779 & _857;
    assign _883 = _858 ? _882 : _1944;
    assign _855 = _806[6:6];
    assign _884 = _855 ? _883 : _1944;
    assign _851 = { _3766,
                    f_tick };
    assign _848 = { _3766,
                    f_tick };
    assign _845 = f_tage7 + _3714;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8654 <= _1944;
        else
            _8654 <= _8651;
    end
    assign _8646 = f_late ? _852 : _1944;
    assign _8644 = _644 == _2169;
    assign _8647 = _8644 ? _8646 : f_tage7;
    assign _8643 = _644 == _2168;
    assign _8648 = _8643 ? _852 : _8647;
    assign _601 = _8648;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8651 <= _1944;
        else
            _8651 <= _601;
    end
    assign _8655 = _659 ? _8654 : _8651;
    assign f_tage7 = _8655;
    assign _831 = f_tage7 == _3556;
    assign _832 = ~ _831;
    assign _829 = f_changed[7:7];
    assign _833 = _829 & _832;
    assign _843 = _833 & f_tick;
    assign _846 = _843 ? _845 : f_tage7;
    assign _826 = f_changed[7:7];
    assign _827 = ~ _826;
    assign _825 = f_chg_now[7:7];
    assign _828 = _825 & _827;
    assign _849 = _828 ? _848 : _846;
    assign _822 = f_changed[7:7];
    assign _821 = f_chg_now[7:7];
    assign _823 = _821 | _822;
    assign _824 = f_pre_fix & _823;
    assign _852 = _824 ? _851 : _849;
    assign _809 = f_changed_all[7:7];
    assign _810 = _779 & _809;
    assign _853 = _810 ? _852 : _1944;
    assign _805 = _787[63:56];
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8667 <= _8839;
        else
            _8667 <= _3759;
    end
    assign _8663 = _8659 ? _787 : _606;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _786 <= _8839;
        else
            _786 <= _604;
    end
    assign _604 = ram_rec_rdata;
    assign _787 = _659 ? _786 : _604;
    assign _8659 = f_beat == _3714;
    assign _8660 = _8659 ? _787 : _606;
    assign _8661 = f_late ? _8660 : _606;
    assign _8657 = _644 == _2169;
    assign _8662 = _8657 ? _8661 : _606;
    assign _8656 = _644 == _2168;
    assign _8664 = _8656 ? _8663 : _8662;
    assign _605 = _8664;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3759 <= _8839;
        else
            _3759 <= _605;
    end
    assign _8668 = _659 ? _8667 : _3759;
    assign _606 = _8668;
    assign _804 = _606[63:56];
    assign _802 = f_beat == _3714;
    assign _779 = f_in_fetch | f_late;
    assign _803 = _779 & _802;
    assign _806 = _803 ? _805 : _804;
    assign _807 = _806[7:7];
    assign _854 = _807 ? _853 : _1944;
    assign _885 = _854 < _884;
    assign _886 = _885 ? _884 : _854;
    assign _949 = _886 < _948;
    assign _950 = _949 ? _948 : _886;
    assign _1077 = _950 < _1076;
    assign _1078 = _1077 ? _1076 : _950;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1314 <= _1944;
        else
            _1314 <= _1078;
    end
    assign f_adjage0 = _659 ? _1317 : _1314;
    always @* begin
        case (f_winner)
        0:
            _8512 = f_adjage0;
        1:
            _8512 = f_adjage1;
        2:
            _8512 = f_adjage2;
        default:
            _8512 = f_adjage3;
        endcase
    end
    assign _8514 = f_entry_now ? _1944 : _8512;
    assign _8708 = { _1951,
                     _8514 };
    assign _8704 = f_pre_fix & f_tick;
    assign _8705 = { _8788,
                     _8704 };
    assign _8701 = _614 + _8785;
    assign _8697 = _614 == _1931;
    assign _8698 = ~ _8697;
    assign _840 = 9'b111111111;
    assign _841 = _608 == _840;
    assign _838 = 6'b111111;
    assign _837 = _608[5:0];
    assign _839 = _837 == _838;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8678 <= _6556;
        else
            _8678 <= _8675;
    end
    assign _8669 = 9'b000000001;
    assign _8670 = _608 + _8669;
    assign _8672 = f_start_ok ? _6556 : _8670;
    assign _607 = _8672;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8675 <= _6556;
        else
            _8675 <= _607;
    end
    assign _8679 = _659 ? _8678 : _8675;
    assign _608 = _8679;
    assign _834 = _608[2:0];
    assign _836 = _834 == _3556;
    always @* begin
        case (_816)
        0:
            f_tick = vdd;
        1:
            f_tick = _836;
        2:
            f_tick = _839;
        default:
            f_tick = _841;
        endcase
    end
    assign _8699 = f_tick & _8698;
    assign _8702 = _8699 ? _8701 : _614;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8690 <= _1944;
        else
            _8690 <= _8687;
    end
    assign _8681 = _2127 ? _8493 : _1944;
    assign _8682 = f_in_eval ? _8681 : f_ent_rst;
    assign _8684 = f_start_ok ? _3556 : _8682;
    assign _609 = _8684;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8687 <= _1944;
        else
            _8687 <= _609;
    end
    assign _8691 = _659 ? _8690 : _8687;
    assign f_ent_rst = _8691;
    assign _8694 = f_ent_rst[1:1];
    assign _816 = f_rec[54:53];
    assign _818 = _816 == _3766;
    assign _819 = ~ _818;
    assign _814 = f_beat == _3711;
    assign _612 = host_pre_entry;
    assign _812 = _612 & f_in_fetch;
    assign _815 = _812 & _814;
    assign f_pre_fix = _815 & _819;
    assign _8695 = f_pre_fix & _8694;
    assign _8706 = _8695 ? _8705 : _8702;
    assign _8692 = f_a_rst[1:1];
    assign _8693 = f_act_en & _8692;
    assign _8709 = _8693 ? _8708 : _8706;
    assign _8711 = f_start_ok ? _2095 : _8709;
    assign _613 = _8711;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8714 <= _2095;
        else
            _8714 <= _613;
    end
    assign _8718 = _659 ? _8717 : _8714;
    assign _614 = _8718;
    assign _1446 = _1369[56:55];
    always @* begin
        case (_1446)
        0:
            _1447 = f_clk0;
        1:
            _1447 = _614;
        2:
            _1447 = _582;
        default:
            _1447 = _582;
        endcase
    end
    assign _1449 = _1447 == _1931;
    assign _1566 = _1449 ? _1565 : _1555;
    assign _755 = { f_in_eval,
                    f_in_eval };
    assign _756 = { _755,
                    _755 };
    assign _757 = { _756,
                    _756 };
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8734 <= _2177;
        else
            _8734 <= _8731;
    end
    assign f_chgmask3 = _1390[7:0];
    assign f_chgmask2 = _1378[7:0];
    assign f_chgmask0 = _734[7:0];
    always @* begin
        case (f_winner)
        0:
            _8724 = f_chgmask0;
        1:
            _8724 = f_chgmask1;
        2:
            _8724 = f_chgmask2;
        default:
            _8724 = f_chgmask3;
        endcase
    end
    assign _8725 = _2127 ? _8724 : _2177;
    assign _8726 = ~ _8725;
    assign f_watch = f_rec[48:41];
    assign _8721 = ~ f_watch;
    assign _8722 = f_changed_all & _8721;
    assign _8727 = _8722 & _8726;
    assign _616 = host_keep_chg;
    assign _8719 = f_in_eval & _616;
    assign _8728 = _8719 ? _8727 : _2177;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8731 <= _2177;
        else
            _8731 <= _8728;
    end
    assign _8735 = _659 ? _8734 : _8731;
    assign f_kept = _8735;
    assign _758 = f_kept & _757;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _751 <= _2177;
        else
            _751 <= _696;
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _696 <= _2177;
        else
            _696 <= f_pins_s;
    end
    assign _752 = _659 ? _751 : _696;
    assign f_chg_now = f_pins_s ^ _752;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8775 <= _2177;
        else
            _8775 <= _8772;
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8757 <= _736;
        else
            _8757 <= _3734;
    end
    assign _619 = host_start_loc_b;
    assign _621 = host_start_loc;
    assign _8753 = f_slot ? _619 : _621;
    assign _8750 = _6226 ? _6224 : _629;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8743 <= _736;
        else
            _8743 <= _8740;
    end
    assign _623 = host_recover_loc_b;
    assign _625 = host_recover_loc;
    assign _8736 = f_slot ? _623 : _625;
    assign _8737 = f_start_ok ? _8736 : _627;
    assign _626 = _8737;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8740 <= _736;
        else
            _8740 <= _626;
    end
    assign _8744 = _659 ? _8743 : _8740;
    assign _627 = _8744;
    assign f_policy = f_rec[50:49];
    assign _8747 = f_policy == _2169;
    assign _8748 = _8747 ? _627 : _629;
    assign _8749 = f_viol_now ? _8748 : _629;
    assign _8751 = _2127 ? _8750 : _8749;
    assign _8745 = _644 == _2169;
    assign _8752 = _8745 ? _8751 : _629;
    assign _8754 = f_start_ok ? _8753 : _8752;
    assign _628 = _8754;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3734 <= _736;
        else
            _3734 <= _628;
    end
    assign _8758 = _659 ? _8757 : _3734;
    assign _629 = _8758;
    assign _1390 = f_rec[511:412];
    assign _1391 = _1390[99:94];
    assign _2120 = ~ _1391;
    assign _1378 = f_rec[411:312];
    assign _1379 = _1378[99:94];
    assign _1850 = ~ _1379;
    assign _1637 = ~ _1370;
    assign _1424 = ~ _735;
    always @* begin
        case (f_winner)
        0:
            _6224 = _1424;
        1:
            _6224 = _1637;
        2:
            _6224 = _1850;
        default:
            _6224 = _2120;
        endcase
    end
    assign _6225 = _6224 == _629;
    assign _6226 = ~ _6225;
    assign _8764 = _6226 ? _2177 : _8762;
    assign _8762 = f_late ? f_changed_all : _2177;
    assign _8765 = _2127 ? _8764 : _8762;
    assign _8760 = _644 == _2169;
    assign _8766 = _8760 ? _8765 : f_changed;
    assign _8759 = _644 == _2168;
    assign _8767 = _8759 ? f_changed_all : _8766;
    assign _8769 = f_start_ok ? _2177 : _8767;
    assign _630 = _8769;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8772 <= _2177;
        else
            _8772 <= _630;
    end
    assign _8776 = _659 ? _8775 : _8772;
    assign f_changed = _8776;
    assign _754 = f_changed | f_chg_now;
    assign f_changed_all = _754 | _758;
    assign _1440 = f_changed_all & f_chgmask1;
    assign _1442 = _1440 == _2177;
    assign _1443 = ~ _1442;
    assign f_chgmask1 = _1369[7:0];
    assign _1439 = f_chgmask1 == _2177;
    assign _1444 = _1439 | _1443;
    assign _1433 = _1369[46:39];
    assign _1431 = _1369[54:47];
    assign _633 = pins_in;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _690 <= _2177;
        else
            _690 <= _633;
    end
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_pins_s <= _2177;
        else
            f_pins_s <= _690;
    end
    assign _1432 = f_pins_s ^ _1431;
    assign _1434 = _1432 & _1433;
    assign _1436 = _1434 == _2177;
    assign _1369 = f_rec[255:156];
    assign _1370 = _1369[99:94];
    assign _1372 = _1370 == _736;
    assign f_valid1 = ~ _1372;
    assign _1437 = f_valid1 & _1436;
    assign _1445 = _1437 & _1444;
    assign _1567 = _1445 & _1566;
    assign _1577 = _1567 & _1576;
    assign _1622 = _1577 & _1621;
    assign _1623 = f_in_eval & _1622;
    assign _1627 = _1623 & _1626;
    assign _1628 = _1627 & _1414;
    assign f_fire1 = _1628 & _1642;
    assign _1861 = f_fire1 ? _2168 : _1859;
    assign f_winner = f_fire0 ? _3766 : _1861;
    always @* begin
        case (f_winner)
        0:
            _8493 = _8489;
        1:
            _8493 = _8490;
        2:
            _8493 = _8491;
        default:
            _8493 = _8492;
        endcase
    end
    assign f_a_rst = f_entry_now ? _8494 : _8493;
    assign _8777 = f_a_rst[0:0];
    assign _3200 = f_beat == _3711;
    assign f_in_fetch = _644 == _2168;
    assign f_entry_now = f_in_fetch & _3200;
    assign f_act_en = f_entry_now | _2127;
    assign _8778 = f_act_en & _8777;
    assign _8794 = _8778 ? _8793 : _8791;
    assign _8796 = f_start_ok ? _2095 : _8794;
    assign _634 = _8796;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8799 <= _2095;
        else
            _8799 <= _634;
    end
    assign _8803 = _659 ? _8802 : _8799;
    assign f_clk0 = _8803;
    always @* begin
        case (_4390)
        0:
            _4396 = f_clk0;
        1:
            _4396 = _614;
        2:
            _4396 = _582;
        default:
            _4396 = _582;
        endcase
    end
    assign _4395 = f_rec[40:25];
    assign _4397 = _4395 < _4396;
    assign _4390 = f_rec[24:23];
    assign _4392 = _4390 == _3580;
    assign _4393 = ~ _4392;
    assign _4388 = ~ _2127;
    assign _4386 = ~ f_late;
    assign _4387 = f_in_eval & _4386;
    assign _4389 = _4387 & _4388;
    assign _4394 = _4389 & _4393;
    assign _4398 = _4394 & _4397;
    assign _4400 = _4398 & _4399;
    assign _4410 = _4400 | f_unexp_now;
    assign f_viol_now = _4410 | f_amb_now;
    assign _8812 = f_viol_now ? _8811 : _8808;
    assign _8815 = _2127 ? _8814 : _8812;
    assign _8805 = _644 == _2169;
    assign _8816 = _8805 ? _8815 : f_beat;
    assign _8804 = _644 == _2168;
    assign _8819 = _8804 ? _8818 : _8816;
    assign _8821 = f_start_ok ? _1944 : _8819;
    assign _636 = _8821;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _8824 <= _1944;
        else
            _8824 <= _636;
    end
    assign _8828 = _659 ? _8827 : _8824;
    assign f_beat = _8828;
    assign _777 = f_beat < _3703;
    assign _774 = f_rec[55:55];
    assign _775 = f_in_eval & _774;
    assign f_late = _775 & _777;
    assign _8834 = f_late ? _8833 : _639;
    assign _8830 = _644 == _2169;
    assign _8835 = _8830 ? _8834 : _639;
    assign _8829 = _644 == _2168;
    assign _8837 = _8829 ? _8836 : _8835;
    assign _638 = _8837;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3747 <= _8839;
        else
            _3747 <= _638;
    end
    assign _8841 = _659 ? _8840 : _3747;
    assign _639 = _8841;
    assign f_rec = { _639,
                     _584,
                     _586,
                     _606 };
    assign _734 = f_rec[155:56];
    assign _735 = _734[99:94];
    assign _737 = _735 == _736;
    assign f_valid0 = ~ _737;
    assign _745 = f_valid0 & _744;
    assign _765 = _745 & _764;
    assign _1134 = _765 & _1133;
    assign _1300 = _1134 & _1299;
    assign _1355 = _1300 & _1354;
    assign _1356 = f_in_eval & _1355;
    assign _1362 = _1356 & _1361;
    assign _1415 = _1362 & _1414;
    assign f_fire0 = _1415 & _1429;
    assign _1964 = f_fire0 | f_fire1;
    assign _1965 = _1964 | f_fire2;
    assign _2127 = _1965 | f_fire3;
    assign _8842 = ~ _2127;
    assign f_in_eval = _644 == _2169;
    assign _8843 = f_in_eval & _8842;
    assign _8844 = _8843 & f_viol_now;
    assign _8851 = _8844 & _8850;
    assign _640 = _8851;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3905 <= _1936;
        else
            _3905 <= _640;
    end
    assign _3906 = _659 & _3905;
    assign _5744 = _3906 & _568;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _3899 <= _1936;
        else
            _3899 <= _642;
    end
    assign _3900 = _659 & _3899;
    assign _642 = host_stop;
    assign _3901 = _642 | _3900;
    assign f_stop_me = _3901 | _5744;
    assign _8876 = f_stop_me ? _3766 : _8874;
    assign _8878 = f_start_ok ? _2168 : _8876;
    assign _643 = _8878;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _676 <= _3766;
        else
            _676 <= _643;
    end
    assign _8882 = _659 ? _8881 : _676;
    assign _644 = _8882;
    assign _672 = _644 == _3766;
    assign _680 = _672 & _679;
    assign _646 = host_verify;
    assign _6081 = _646 & _680;
    assign _6083 = _6081 & _6082;
    assign _8884 = _6083 ? _3725 : f_sweeping;
    assign _8894 = f_sweeping ? _8893 : _8884;
    assign _647 = _8894;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_sweeping <= _1936;
        else
            f_sweeping <= _647;
    end
    assign _8907 = f_sweeping ? _8906 : _8900;
    assign _648 = _8907;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            f_image_valid <= _1936;
        else
            f_image_valid <= _648;
    end
    assign _650 = host_start;
    assign _3775 = _650 & f_image_valid;
    assign _3802 = _3775 & _3801;
    assign _3805 = _3802 & _3804;
    assign _3810 = _3805 | _3809;
    assign vdd = 1'b1;
    assign _652 = clear;
    assign _654 = clock;
    assign _8908 = ~ _1151;
    assign _8909 = _659 & _8908;
    assign _655 = _8909;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _1151 <= _1936;
        else
            _1151 <= _655;
    end
    assign f_slot = _659 & _1151;
    assign _3771 = ~ f_slot;
    assign _3811 = _3771 & _3810;
    assign f_start_ok = _3811 | _3816;
    assign _9062 = f_start_ok ? _2177 : _9060;
    assign _656 = _9062;
    always @(posedge _654 or posedge _652) begin
        if (_652)
            _9065 <= _2177;
        else
            if (f_slot)
                _9065 <= _656;
    end
    assign _657 = _9065;
    assign _659 = host_dual;
    assign _4215 = { _659,
                     _659 };
    assign _4216 = { _4215,
                     _4215 };
    assign _4217 = { _4216,
                     _4216 };
    assign _661 = host_own;
    assign _4218 = _661 & _4217;
    assign _4219 = _4218 & _657;
    assign f_pout = _4219 | _4221;
    assign _4223 = f_pout[7:7];
    assign _663 = host_pin_src;
    assign _4214 = _663[23:21];
    always @* begin
        case (_4214)
        0:
            _4230 = _4223;
        1:
            _4230 = f_lane0_out;
        2:
            _4230 = _4224;
        3:
            _4230 = _4225;
        4:
            _4230 = _4227;
        5:
            _4230 = f_lane1_out;
        6:
            _4230 = _4228;
        default:
            _4230 = _4229;
        endcase
    end
    assign _665 = host_pin_src_hi;
    assign _4213 = _665[7:7];
    assign _4240 = _4213 ? _4239 : _4230;
    assign _4325 = { _4240,
                     _4252,
                     _4264,
                     _4276,
                     _4288,
                     _4300,
                     _4312,
                     _4324 };
    assign _9067 = _4325 & _9066;
    assign tr_gap = f_tr_gap;
    assign pins_out = _9067;
    assign pins_oe = _6011;
    assign st_running = _5738;
    assign st_in_entry = _5734;
    assign st_cur_loc = _5731;
    assign st_accepting = _5730;
    assign st_taken = _4385;
    assign st_taken_edge = _4427;
    assign st_viol = _4414;
    assign st_viol_kind = _4424;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _4062;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5718;
    assign st_rx_empty = _5504;
    assign st_vlog_data = _5502;
    assign st_vlog_empty = _4834;
    assign st_cov_rdata = _4844;
    assign st_irq = _4840;
    assign st_halted_viol = _135;
    assign st_rx_overflow = _4780;
    assign st_vlog_overflow = _4761;
    assign st_cov_overrun = _4753;
    assign st_host_err = _4698;
    assign st_host_err_cause = _4703;
    assign st_lane_active = _4636;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _4631;
    assign st_tx_underrun = _4608;
    assign st_digest = _4418;
    assign st_trip = trip_r;
    assign st_drops = _4212;
    assign st_lane_status = _4045;
    assign st_pkt_busy = _342;
    assign st_pkt_rdata = _3868;
    assign st_pkt_cnt = _3862;
    assign st_cnt = _3861;
    assign st_crc = _3857;
    assign st_spec_locs = _2292;
    assign st_main_locs = _2142;
    assign st_base_b = _2137;
    assign st_main_b = _2145;
    assign st_trace_ptr = _2226;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3849;
    assign st_tbl_late = _3842;
    assign st_tbl_drops = _3823;
    assign st_busy = _3770;
    assign st_running_b = _3769;
    assign st_halted_viol_b = _3764;
    assign st_accepting_b = _3763;
    assign st_in_entry_b = _3740;
    assign st_cur_loc_b = _3736;
    assign st_own_err = _3683;
    assign st_own_err_what = _3688;
    assign ram_rec_addr = _3198;
    assign ram_rec_re = _3185;
    assign ram_rec_we = _3175;
    assign ram_rec_wdata = _3157;
    assign ram_rec_bm = _2449;
    assign ram_cov_addr = _2235;
    assign ram_cov_re = _2223;
    assign ram_cov_we = _2218;
    assign ram_cov_wdata = _2202;

endmodule
