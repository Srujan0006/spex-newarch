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

    wire [3:0] _3269;
    wire [2:0] _3298;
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
    wire [3:0] _1;
    reg [3:0] _3270;
    wire _3264;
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
    wire _3142;
    wire _3141;
    wire _3143;
    wire _3144;
    wire _3145;
    wire _3146;
    wire _3137;
    wire _3138;
    wire _3139;
    wire _3140;
    wire _3147;
    wire _3261;
    wire _2896;
    wire _2895;
    wire _2897;
    wire _2898;
    wire _2899;
    wire _2891;
    wire _2890;
    wire _2892;
    wire _2893;
    wire _2894;
    wire _2900;
    wire _2901;
    wire _2887;
    wire _2888;
    wire _2889;
    wire _2902;
    wire _2784;
    wire _2783;
    wire _2785;
    wire _2786;
    wire _2787;
    wire _2788;
    wire _2779;
    wire _2780;
    wire _2781;
    wire _2782;
    wire _2789;
    wire _2903;
    wire _2539;
    wire [1:0] _2427;
    wire _2428;
    wire _2426;
    wire _2429;
    wire _2430;
    wire _2431;
    wire _2513;
    wire _2534;
    wire _2540;
    wire _2408;
    wire _2409;
    wire _2410;
    wire _2411;
    wire _2412;
    wire [2:0] _2405;
    wire _2406;
    wire _2407;
    wire _2413;
    wire _2398;
    wire _2399;
    wire _2400;
    wire _2401;
    wire _2402;
    wire [2:0] _2395;
    wire _2396;
    wire _2397;
    wire _2403;
    wire _2389;
    wire _2390;
    wire _2391;
    wire _2392;
    wire _2393;
    wire _2387;
    wire _2388;
    wire _2394;
    wire _2404;
    wire _2414;
    wire _2541;
    wire _2904;
    wire _2376;
    wire _2377;
    wire _2378;
    wire _2379;
    wire _2380;
    wire _2374;
    wire _2375;
    wire _2381;
    wire _2366;
    wire _2367;
    wire _2368;
    wire _2369;
    wire _2370;
    wire _2364;
    wire _2365;
    wire _2371;
    wire _2357;
    wire _2358;
    wire _2359;
    wire _2360;
    wire _2361;
    wire _2355;
    wire _2356;
    wire _2362;
    wire _2372;
    wire _2382;
    wire _2348;
    wire _2349;
    wire _2350;
    wire _2351;
    wire _2352;
    wire _2342;
    wire _2343;
    wire _2344;
    wire _2345;
    wire _2346;
    wire _2340;
    wire _2341;
    wire _2347;
    wire _2353;
    wire _2383;
    wire [1:0] _2335;
    wire _2336;
    wire _2337;
    wire _2333;
    wire _2334;
    wire _2338;
    wire _2384;
    wire _2308;
    wire _2306;
    wire _2289;
    wire _2307;
    wire _2309;
    wire [7:0] _2273;
    wire [7:0] _2271;
    wire [7:0] _2261;
    wire [7:0] _2272;
    wire _2274;
    wire _2275;
    wire _2032;
    wire _2276;
    wire _2310;
    wire _2385;
    wire _2905;
    wire _3262;
    wire _3267;
    wire _3308;
    wire _3310;
    wire _3;
    reg _3265;
    wire [5:0] _3317;
    wire [1:0] _3311;
    wire [3:0] _3312;
    wire [5:0] _3313;
    wire [5:0] _3318;
    wire [1:0] _3325;
    wire _3327;
    wire [1:0] _3322;
    wire _3324;
    wire _3328;
    wire _3329;
    wire [127:0] _3349;
    wire [127:0] _3345;
    wire [127:0] _3341;
    wire [127:0] _3337;
    wire [511:0] _3350;
    wire _3351;
    wire [1:0] _3331;
    wire [1:0] _3330;
    wire _3332;
    wire _3333;
    wire _3352;
    wire _3353;
    wire [1:0] _3355;
    wire [1:0] _3354;
    wire _3356;
    wire _3357;
    wire _3358;
    wire _3366;
    wire [3:0] _3529;
    wire [3:0] _3530;
    wire [3:0] _3525;
    wire _3526;
    wire _3527;
    wire _3528;
    wire [3:0] _3531;
    wire [3:0] _3533;
    wire [3:0] _11;
    reg [3:0] _3524;
    wire _3520;
    wire f_tb_lost;
    wire _3540;
    wire _2529;
    wire _2530;
    wire _2526;
    wire [2:0] _2522;
    wire _2524;
    wire _2527;
    wire _2531;
    wire _2519;
    wire _2520;
    wire [2:0] _2515;
    wire _2517;
    wire _2521;
    wire _2532;
    wire _2514;
    wire _2533;
    wire f_cmp_tbl;
    wire _3534;
    wire _3536;
    wire _3541;
    wire _3542;
    wire _3547;
    wire _3549;
    wire _13;
    reg _3545;
    wire _3584;
    wire _3585;
    wire _3587;
    wire _15;
    reg _3582;
    wire [7:0] _3597;
    wire [23:0] _3598;
    wire [7:0] _3625;
    wire [7:0] _26;
    reg [7:0] _3604;
    wire [2:0] _3701;
    wire [2:0] _3671;
    wire [2:0] _3672;
    wire [2:0] _3702;
    wire [2:0] _3704;
    wire [2:0] _3706;
    wire [2:0] _29;
    reg [2:0] _3668;
    wire [7:0] _3780;
    wire [2:0] _3773;
    wire [2:0] _3743;
    wire [2:0] _3744;
    wire [2:0] _3774;
    wire [2:0] _3776;
    wire [2:0] _3778;
    wire [2:0] _30;
    reg [2:0] _3740;
    wire [7:0] _3779;
    wire [15:0] _3781;
    wire [7:0] _3821;
    wire [7:0] _3822;
    wire [7:0] _3817;
    wire _3818;
    wire _3819;
    wire _3810;
    wire _3807;
    wire _3808;
    wire _3804;
    wire _3801;
    wire _3802;
    wire _3803;
    wire _3805;
    wire _3809;
    wire _3811;
    wire _3800;
    wire _3812;
    wire _3813;
    wire _3820;
    wire [7:0] _3823;
    wire [7:0] _3825;
    wire [7:0] _32;
    reg [7:0] _3816;
    wire [7:0] _3873;
    wire _3869;
    wire _3870;
    wire _3861;
    wire _3858;
    wire _3859;
    wire _3855;
    wire _3852;
    wire _3853;
    wire _3854;
    wire _3856;
    wire _3860;
    wire _3862;
    wire _3799;
    wire _3850;
    wire _3851;
    wire _3863;
    wire _3864;
    wire _3871;
    wire [7:0] _3874;
    wire [7:0] _3876;
    wire [7:0] _33;
    reg [7:0] _3867;
    wire [7:0] _3903;
    wire _3899;
    wire _3900;
    wire _3893;
    wire _3894;
    wire _3901;
    wire [7:0] _3904;
    wire [7:0] _3906;
    wire [7:0] _34;
    reg [7:0] _3897;
    wire [7:0] _3918;
    wire _3914;
    wire _3915;
    wire _3916;
    wire [7:0] _3919;
    wire [7:0] _3921;
    wire [7:0] _35;
    reg [7:0] _3912;
    wire [7:0] _3975;
    wire _3971;
    wire _3972;
    wire _3966;
    wire _3973;
    wire [7:0] _3976;
    wire _37;
    wire [7:0] _3978;
    wire [7:0] _38;
    reg [7:0] _3969;
    wire [39:0] _3979;
    wire _4140;
    wire _4141;
    wire _4138;
    wire _4142;
    reg [7:0] _4132;
    wire [7:0] _4123;
    wire [7:0] _4124;
    wire [7:0] _4125;
    reg [7:0] _4128;
    wire [7:0] _4110;
    wire [7:0] _40;
    wire [7:0] _4111;
    reg [7:0] _4114;
    wire [7:0] _4129;
    wire [7:0] _4133;
    wire _4135;
    wire _4136;
    wire _4107;
    wire _4108;
    wire _4104;
    wire _4105;
    wire _4109;
    wire _4100;
    wire [4:0] _4098;
    wire _4099;
    wire _4101;
    wire _4097;
    wire _4102;
    wire [3:0] f_trip_now;
    wire [3:0] _4144;
    wire [3:0] _4146;
    wire [3:0] _41;
    reg [3:0] trip_r;
    wire [31:0] _4186;
    wire [31:0] _4364;
    wire _4362;
    wire [31:0] _4365;
    wire _4354;
    wire [31:0] _4357;
    wire _4346;
    wire [31:0] _4349;
    wire _4338;
    wire [31:0] _4341;
    wire _4330;
    wire [31:0] _4333;
    wire _4322;
    wire [31:0] _4325;
    wire _4314;
    wire [31:0] _4317;
    wire _4306;
    wire [31:0] _4309;
    wire _4298;
    wire [31:0] _4301;
    wire _4290;
    wire [31:0] _4293;
    wire _4282;
    wire [31:0] _4285;
    wire _4274;
    wire [31:0] _4277;
    wire _4266;
    wire [31:0] _4269;
    wire _4258;
    wire [31:0] _4261;
    wire _4250;
    wire [31:0] _4253;
    wire _4242;
    wire [31:0] _4245;
    wire _4234;
    wire [31:0] _4237;
    wire _4226;
    wire [31:0] _4229;
    wire _4218;
    wire [31:0] _4221;
    wire _4210;
    wire [31:0] _4213;
    wire [11:0] _4204;
    wire [7:0] _4202;
    wire [5:0] _4201;
    wire [1:0] _4199;
    wire [1:0] _4200;
    wire [19:0] _4203;
    wire [31:0] _4205;
    wire [31:0] _4206;
    wire [30:0] _4207;
    wire [31:0] _4209;
    wire [31:0] _4214;
    wire [30:0] _4215;
    wire [31:0] _4217;
    wire [31:0] _4222;
    wire [30:0] _4223;
    wire [31:0] _4225;
    wire [31:0] _4230;
    wire [30:0] _4231;
    wire [31:0] _4233;
    wire [31:0] _4238;
    wire [30:0] _4239;
    wire [31:0] _4241;
    wire [31:0] _4246;
    wire [30:0] _4247;
    wire [31:0] _4249;
    wire [31:0] _4254;
    wire [30:0] _4255;
    wire [31:0] _4257;
    wire [31:0] _4262;
    wire [30:0] _4263;
    wire [31:0] _4265;
    wire [31:0] _4270;
    wire [30:0] _4271;
    wire [31:0] _4273;
    wire [31:0] _4278;
    wire [30:0] _4279;
    wire [31:0] _4281;
    wire [31:0] _4286;
    wire [30:0] _4287;
    wire [31:0] _4289;
    wire [31:0] _4294;
    wire [30:0] _4295;
    wire [31:0] _4297;
    wire [31:0] _4302;
    wire [30:0] _4303;
    wire [31:0] _4305;
    wire [31:0] _4310;
    wire [30:0] _4311;
    wire [31:0] _4313;
    wire [31:0] _4318;
    wire [30:0] _4319;
    wire [31:0] _4321;
    wire [31:0] _4326;
    wire [30:0] _4327;
    wire [31:0] _4329;
    wire [31:0] _4334;
    wire [30:0] _4335;
    wire [31:0] _4337;
    wire [31:0] _4342;
    wire [30:0] _4343;
    wire [31:0] _4345;
    wire [31:0] _4350;
    wire [30:0] _4351;
    wire [31:0] _4353;
    wire [31:0] _4358;
    wire [30:0] _4359;
    wire [31:0] _4361;
    wire [31:0] _4366;
    wire _4184;
    wire [31:0] _4367;
    reg _4149;
    wire _4150;
    wire [31:0] _4369;
    wire [31:0] _43;
    reg [31:0] _4187;
    wire _3124;
    wire _3136;
    wire _2766;
    wire _2778;
    wire _4375;
    wire _4374;
    wire _4376;
    wire _4381;
    wire _4383;
    wire _45;
    reg _4379;
    wire _4399;
    wire _4404;
    wire _4406;
    wire _47;
    reg _4402;
    wire [1:0] _4407;
    wire [2:0] _4486;
    wire [2:0] _4488;
    wire [2:0] _52;
    reg [2:0] _4485;
    wire _4481;
    wire [2:0] _4471;
    wire [2:0] _4468;
    wire [2:0] _4472;
    wire [2:0] _4464;
    wire [2:0] _4465;
    wire [2:0] _4473;
    wire _4451;
    wire _4447;
    wire _4448;
    wire _4449;
    wire _4450;
    wire _4452;
    wire _4458;
    wire _4440;
    wire _4441;
    wire _4439;
    wire _4442;
    wire _4443;
    wire _4444;
    wire _4436;
    wire _4437;
    wire [1:0] _55;
    wire _4434;
    wire _4435;
    wire _4438;
    wire _4445;
    wire _4427;
    wire _4431;
    wire _4423;
    wire _4424;
    wire _4419;
    wire _4425;
    wire _4417;
    wire _57;
    wire _4416;
    wire _4418;
    wire _4426;
    wire _4432;
    wire _4414;
    wire _59;
    wire _61;
    wire _4408;
    wire _4409;
    wire _4410;
    wire _4411;
    wire _4412;
    wire _4413;
    wire _4415;
    wire _4433;
    wire _4446;
    wire _4459;
    wire [2:0] _4474;
    wire _4476;
    wire _4477;
    wire _4482;
    wire _4490;
    wire _63;
    wire _4492;
    wire _64;
    reg _4480;
    wire _4500;
    wire _3964;
    wire _3963;
    wire _3965;
    wire _3961;
    wire f_cov_drop;
    wire _4493;
    wire _4498;
    wire _4501;
    wire _66;
    reg _4496;
    wire _4508;
    wire _3909;
    wire _4506;
    wire _4509;
    wire _68;
    reg _4504;
    wire _4548;
    wire _4522;
    wire f_pkt_drop1;
    wire _70;
    wire _4533;
    wire f_pkt_drop0;
    wire _71;
    wire _4540;
    wire _4538;
    wire _3891;
    wire _3884;
    wire _3892;
    wire _3848;
    wire _3844;
    wire _3849;
    wire _4535;
    wire _72;
    wire _4536;
    wire _4537;
    wire _4539;
    wire _4541;
    wire _4546;
    wire _4549;
    wire _73;
    reg _4544;
    wire _4560;
    wire _4550;
    wire _4551;
    wire _4556;
    wire _77;
    wire _4558;
    wire _4561;
    wire _78;
    reg _4554;
    wire _4600;
    wire _4583;
    wire _4571;
    wire _4573;
    wire _4569;
    wire _4575;
    wire _4576;
    wire _4577;
    reg _4564;
    wire _79;
    wire _4565;
    wire _80;
    wire _4567;
    wire _4578;
    wire _4580;
    wire _81;
    reg _4584;
    wire _82;
    wire _4597;
    wire [4:0] _84;
    wire _4591;
    wire _4592;
    wire _86;
    wire _4593;
    wire [4:0] _4587;
    wire [4:0] _4585;
    wire [4:0] _88;
    wire _4586;
    wire [4:0] _4588;
    wire _4589;
    wire _4590;
    wire _4594;
    wire _4598;
    wire _4599;
    wire _4601;
    wire _4602;
    wire _4773;
    wire _4771;
    wire _4770;
    wire _4772;
    wire _4774;
    wire _4762;
    wire _4760;
    wire _4758;
    wire _4756;
    wire _4754;
    wire _91;
    wire _4753;
    wire _4755;
    wire _4757;
    wire _4759;
    wire _4761;
    wire f_host_cov_we;
    wire _4764;
    wire _4765;
    wire [23:0] _4604;
    wire [23:0] _4607;
    wire [23:0] _4608;
    wire [23:0] _92;
    reg [23:0] _4605;
    wire [31:0] _4751;
    wire [11:0] _4745;
    wire _4742;
    wire _4743;
    wire [11:0] _4744;
    wire _4746;
    wire [11:0] _4747;
    wire [11:0] _4748;
    wire [11:0] _4657;
    wire [11:0] _4654;
    wire [12:0] _4651;
    wire [8:0] _4648;
    wire [12:0] _4649;
    wire [12:0] _4650;
    wire [3:0] _4617;
    wire [3:0] _4618;
    wire [3:0] _93;
    reg [3:0] _4645;
    wire [12:0] _4646;
    wire [12:0] _4629;
    wire [12:0] _4627;
    wire [12:0] _4626;
    wire [15:0] _4619;
    wire _4625;
    wire [12:0] _4628;
    wire [12:0] _4630;
    wire [12:0] _94;
    reg [12:0] _4641;
    wire _4647;
    wire [12:0] _4652;
    wire [12:0] _4638;
    wire _4653;
    wire [11:0] _4656;
    wire _4633;
    wire [15:0] _4631;
    wire _4632;
    wire _4634;
    wire _95;
    reg _4637;
    wire [11:0] _4658;
    wire [11:0] _96;
    reg [11:0] _4735;
    wire [11:0] _4661;
    wire [15:0] _4659;
    wire _4660;
    wire [11:0] _4663;
    wire [11:0] _97;
    reg [11:0] _4732;
    wire _4736;
    wire _4737;
    wire [11:0] _4738;
    wire [11:0] _4729;
    wire _4739;
    wire [11:0] _4740;
    wire _4728;
    wire [11:0] _4741;
    wire [7:0] _4724;
    wire _98;
    reg f_s2_two;
    wire [1:0] _4720;
    wire [6:0] _4714;
    wire [8:0] _4721;
    wire [7:0] _4712;
    wire [8:0] _4713;
    wire [8:0] _4722;
    wire _4723;
    wire [7:0] _4726;
    wire [31:0] _4749;
    wire [31:0] _100;
    wire [31:0] _4750;
    wire [31:0] _4752;
    reg [31:0] _4766[0:255];
    wire [7:0] _101;
    reg [7:0] _4710;
    wire [7:0] _102;
    reg [7:0] f_s2_addr;
    wire [7:0] _104;
    wire [7:0] _4703;
    wire _4679;
    wire _4675;
    wire _4676;
    wire _3956;
    wire _3959;
    wire _106;
    wire _3953;
    wire [25:0] _4615;
    wire _4610;
    wire [1:0] _4611;
    wire [3:0] _4612;
    reg [3:0] _4609;
    wire [3:0] _4613;
    wire _4670;
    wire [12:0] _4666;
    wire _4621;
    wire [1:0] _4622;
    reg [1:0] _4620;
    wire [1:0] _4623;
    reg [15:0] _4624;
    wire _4665;
    wire [12:0] _4668;
    wire [25:0] _4671;
    wire [25:0] _4672;
    wire [25:0] _107;
    reg [25:0] f_wt_d;
    wire [7:0] _4673;
    wire _3957;
    wire _3958;
    wire [7:0] _4674;
    wire [7:0] _108;
    reg [7:0] f_s1_addr;
    wire _3940;
    wire _3941;
    wire _3931;
    wire _3930;
    wire _3932;
    wire [6:0] _3939;
    wire [7:0] f_cov_addr;
    wire _3946;
    wire _3929;
    wire _3947;
    wire _3948;
    wire _3949;
    wire _3954;
    wire _3955;
    wire _3960;
    wire _4677;
    wire _109;
    reg f_wt_v;
    wire _3924;
    wire _3922;
    wire _3923;
    wire f_cov_fire;
    wire _4678;
    wire _4680;
    wire _110;
    reg f_s1_v;
    wire _111;
    reg f_s2_v;
    wire [7:0] _4707;
    wire _113;
    wire [7:0] _4682;
    wire [7:0] _4683;
    wire [7:0] _4685;
    wire [7:0] _114;
    reg [7:0] _3590;
    wire _4687;
    wire _4689;
    wire _4690;
    wire _4692;
    wire _115;
    reg tr_full;
    wire _3577;
    wire _3578;
    wire [23:0] _3570;
    wire [23:0] _4695;
    wire [23:0] _4694;
    wire [23:0] _4696;
    wire [23:0] _4697;
    wire [23:0] _116;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _3571;
    wire [7:0] _118;
    wire [7:0] _3560;
    wire [7:0] _3561;
    wire _3563;
    wire _3564;
    wire _3558;
    wire _3559;
    wire _3565;
    wire _4699;
    wire _4701;
    wire _119;
    reg f_tr_first;
    wire _3566;
    wire _3572;
    wire _3553;
    wire _4702;
    wire _120;
    reg f_tr_on;
    wire _3554;
    wire _3573;
    wire _3579;
    wire _121;
    reg f_tw_v;
    wire [7:0] _4711;
    wire [31:0] _4767;
    reg [31:0] _4775;
    wire [31:0] _122;
    wire _4776;
    wire _4777;
    wire [31:0] _4779;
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
    wire [1:0] _4786;
    wire [1:0] _4787;
    wire [1:0] _125;
    reg [1:0] _4784;
    wire _5481;
    wire _5482;
    wire [30:0] _5455;
    wire [4:0] _5451;
    wire [26:0] _4795;
    wire [26:0] _4797;
    wire [26:0] _4798;
    wire [4:0] _4792;
    wire [4:0] _4791;
    wire _4793;
    wire [26:0] _4799;
    wire [26:0] _126;
    reg [26:0] ts_hi_m1_n;
    wire [26:0] ts_hi_m1;
    wire [26:0] _5448;
    wire [4:0] _5445;
    reg [3:0] _4834;
    wire [3:0] _4826;
    wire [3:0] _4827;
    wire [3:0] _4822;
    wire [3:0] _4823;
    wire [3:0] _4824;
    wire [3:0] _4817;
    wire _4813;
    wire _4814;
    wire _4811;
    wire _4815;
    wire [3:0] _4818;
    wire _4808;
    wire _4809;
    wire _4806;
    wire _4805;
    wire _4807;
    wire _4810;
    wire [3:0] _4820;
    wire _4804;
    wire [3:0] _4821;
    wire _4802;
    wire [3:0] _4825;
    wire _4801;
    wire [3:0] _4828;
    wire [3:0] _127;
    reg [3:0] x_o46;
    wire [3:0] _4835;
    wire [3:0] x_v46;
    wire _5436;
    wire [3:0] _5438;
    reg [3:0] _4868;
    wire [3:0] _4860;
    wire [3:0] _4861;
    wire [3:0] _4856;
    wire [3:0] _4857;
    wire [3:0] _4858;
    wire [3:0] _4851;
    wire _4847;
    wire _4848;
    wire _4845;
    wire _4849;
    wire [3:0] _4852;
    wire _4842;
    wire _4843;
    wire _4840;
    wire _4839;
    wire _4841;
    wire _4844;
    wire [3:0] _4854;
    wire _4838;
    wire [3:0] _4855;
    wire _4837;
    wire [3:0] _4859;
    wire _4836;
    wire [3:0] _4862;
    wire [3:0] _129;
    reg [3:0] x_o45;
    wire [3:0] _4869;
    wire [3:0] x_v45;
    wire _5433;
    wire [3:0] _5435;
    wire [3:0] _5439;
    reg [3:0] _4902;
    wire [3:0] _4894;
    wire [3:0] _4895;
    wire [3:0] _4890;
    wire [3:0] _4891;
    wire [3:0] _4892;
    wire [3:0] _4885;
    wire _4881;
    wire _4882;
    wire _4879;
    wire _4883;
    wire [3:0] _4886;
    wire _4876;
    wire _4877;
    wire _4874;
    wire _4873;
    wire _4875;
    wire _4878;
    wire [3:0] _4888;
    wire _4872;
    wire [3:0] _4889;
    wire _4871;
    wire [3:0] _4893;
    wire _4870;
    wire [3:0] _4896;
    wire [3:0] _131;
    reg [3:0] x_o44;
    wire [3:0] _4903;
    wire [3:0] x_v44;
    wire _5429;
    wire [3:0] _5431;
    reg [3:0] _4936;
    wire [3:0] _4928;
    wire [3:0] _4929;
    wire [3:0] _4924;
    wire [3:0] _4925;
    wire [3:0] _4926;
    wire [3:0] _4919;
    wire _4915;
    wire _4916;
    wire _4913;
    wire _4917;
    wire [3:0] _4920;
    wire _4910;
    wire _4911;
    wire _4908;
    wire _4907;
    wire _4909;
    wire _4912;
    wire [3:0] _4922;
    wire _4906;
    wire [3:0] _4923;
    wire _4905;
    wire [3:0] _4927;
    wire _4904;
    wire [3:0] _4930;
    wire [3:0] _133;
    reg [3:0] x_o43;
    wire [3:0] _4937;
    wire [3:0] x_v43;
    wire _5426;
    wire [3:0] _5428;
    wire [3:0] _5432;
    wire [3:0] _5440;
    reg [3:0] _4970;
    wire [3:0] _4962;
    wire [3:0] _4963;
    wire [3:0] _4958;
    wire [3:0] _4959;
    wire [3:0] _4960;
    wire [3:0] _4953;
    wire _4949;
    wire _4950;
    wire _4947;
    wire _4951;
    wire [3:0] _4954;
    wire _4944;
    wire _4945;
    wire _4942;
    wire _4941;
    wire _4943;
    wire _4946;
    wire [3:0] _4956;
    wire _4940;
    wire [3:0] _4957;
    wire _4939;
    wire [3:0] _4961;
    wire _4938;
    wire [3:0] _4964;
    wire [3:0] _135;
    reg [3:0] x_o42;
    wire [3:0] _4971;
    wire [3:0] x_v42;
    wire _5421;
    wire [3:0] _5423;
    reg [3:0] _5004;
    wire [3:0] _4996;
    wire [3:0] _4997;
    wire [3:0] _4992;
    wire [3:0] _4993;
    wire [3:0] _4994;
    wire [3:0] _4987;
    wire _4983;
    wire _4984;
    wire _4981;
    wire _4985;
    wire [3:0] _4988;
    wire _4978;
    wire _4979;
    wire _4976;
    wire _4975;
    wire _4977;
    wire _4980;
    wire [3:0] _4990;
    wire _4974;
    wire [3:0] _4991;
    wire _4973;
    wire [3:0] _4995;
    wire _4972;
    wire [3:0] _4998;
    wire [3:0] _137;
    reg [3:0] x_o41;
    wire [3:0] _5005;
    wire [3:0] x_v41;
    wire _5418;
    wire [3:0] _5420;
    wire [3:0] _5424;
    reg [3:0] _5038;
    wire [3:0] _5030;
    wire [3:0] _5031;
    wire [3:0] _5026;
    wire [3:0] _5027;
    wire [3:0] _5028;
    wire [3:0] _5021;
    wire _5017;
    wire _5018;
    wire _5015;
    wire _5019;
    wire [3:0] _5022;
    wire _5012;
    wire _5013;
    wire _5010;
    wire _5009;
    wire _5011;
    wire _5014;
    wire [3:0] _5024;
    wire _5008;
    wire [3:0] _5025;
    wire _5007;
    wire [3:0] _5029;
    wire _5006;
    wire [3:0] _5032;
    wire [3:0] _139;
    reg [3:0] x_o40;
    wire [3:0] _5039;
    wire [3:0] x_v40;
    wire _5414;
    wire [3:0] _5416;
    reg [3:0] _5072;
    wire [3:0] _5064;
    wire [3:0] _5065;
    wire [3:0] _5060;
    wire [3:0] _5061;
    wire [3:0] _5062;
    wire [3:0] _5055;
    wire _5051;
    wire _5052;
    wire _5049;
    wire _5053;
    wire [3:0] _5056;
    wire _5046;
    wire _5047;
    wire _5044;
    wire _5043;
    wire _5045;
    wire _5048;
    wire [3:0] _5058;
    wire _5042;
    wire [3:0] _5059;
    wire _5041;
    wire [3:0] _5063;
    wire _5040;
    wire [3:0] _5066;
    wire [3:0] _141;
    reg [3:0] x_o39;
    wire [3:0] _5073;
    wire [3:0] x_v39;
    wire _5411;
    wire [3:0] _5413;
    wire [3:0] _5417;
    wire [3:0] _5425;
    wire [3:0] _5441;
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
    wire [3:0] _5442;
    reg [3:0] _5105;
    wire [3:0] _5097;
    wire [3:0] _5098;
    wire [3:0] _5093;
    wire [3:0] _5094;
    wire [3:0] _5095;
    wire [3:0] _5087;
    wire _5083;
    wire _5084;
    wire _5081;
    wire _5085;
    wire [3:0] _5088;
    wire _5078;
    wire _5079;
    wire _5077;
    wire _5080;
    wire [3:0] _5090;
    wire _5076;
    wire [3:0] _5091;
    wire _5075;
    wire [3:0] _5096;
    wire _5074;
    wire [3:0] _5099;
    wire [3:0] _143;
    reg [3:0] x_o29;
    wire [3:0] _5106;
    wire [3:0] f_age0;
    wire [3:0] x_v29;
    wire _5384;
    wire _5383;
    wire _5385;
    wire [3:0] _5387;
    reg [3:0] _5138;
    wire [3:0] _5130;
    wire [3:0] _5131;
    wire [3:0] _5126;
    wire [3:0] _5127;
    wire [3:0] _5128;
    wire [3:0] _5120;
    wire _5116;
    wire _5117;
    wire _5114;
    wire _5118;
    wire [3:0] _5121;
    wire _5111;
    wire _5112;
    wire _5110;
    wire _5113;
    wire [3:0] _5123;
    wire _5109;
    wire [3:0] _5124;
    wire _5108;
    wire [3:0] _5129;
    wire _5107;
    wire [3:0] _5132;
    wire [3:0] _145;
    reg [3:0] x_o28;
    wire [3:0] _5139;
    wire [3:0] f_age1;
    wire [3:0] x_v28;
    wire _5379;
    wire _5378;
    wire _5380;
    wire [3:0] _5382;
    wire _5388;
    wire [3:0] _5389;
    reg [3:0] _5171;
    wire [3:0] _5163;
    wire [3:0] _5164;
    wire [3:0] _5159;
    wire [3:0] _5160;
    wire [3:0] _5161;
    wire [3:0] _5153;
    wire _5149;
    wire _5150;
    wire _5147;
    wire _5151;
    wire [3:0] _5154;
    wire _5144;
    wire _5145;
    wire _5143;
    wire _5146;
    wire [3:0] _5156;
    wire _5142;
    wire [3:0] _5157;
    wire _5141;
    wire [3:0] _5162;
    wire _5140;
    wire [3:0] _5165;
    wire [3:0] _147;
    reg [3:0] x_o27;
    wire [3:0] _5172;
    wire [3:0] f_age2;
    wire [3:0] x_v27;
    wire _5372;
    wire _5371;
    wire _5373;
    wire [3:0] _5375;
    reg [3:0] _5204;
    wire [3:0] _5196;
    wire [3:0] _5197;
    wire [3:0] _5192;
    wire [3:0] _5193;
    wire [3:0] _5194;
    wire [3:0] _5186;
    wire _5182;
    wire _5183;
    wire _5180;
    wire _5184;
    wire [3:0] _5187;
    wire _5177;
    wire _5178;
    wire _5176;
    wire _5179;
    wire [3:0] _5189;
    wire _5175;
    wire [3:0] _5190;
    wire _5174;
    wire [3:0] _5195;
    wire _5173;
    wire [3:0] _5198;
    wire [3:0] _149;
    reg [3:0] x_o26;
    wire [3:0] _5205;
    wire [3:0] f_age3;
    wire [3:0] x_v26;
    wire _5367;
    wire _5366;
    wire _5368;
    wire [3:0] _5370;
    wire _5376;
    wire [3:0] _5377;
    wire _5390;
    wire [3:0] _5391;
    reg [3:0] _5237;
    wire [3:0] _5229;
    wire [3:0] _5230;
    wire [3:0] _5225;
    wire [3:0] _5226;
    wire [3:0] _5227;
    wire [3:0] _5219;
    wire _5215;
    wire _5216;
    wire _5213;
    wire _5217;
    wire [3:0] _5220;
    wire _5210;
    wire _5211;
    wire _5209;
    wire _5212;
    wire [3:0] _5222;
    wire _5208;
    wire [3:0] _5223;
    wire _5207;
    wire [3:0] _5228;
    wire _5206;
    wire [3:0] _5231;
    wire [3:0] _151;
    reg [3:0] x_o25;
    wire [3:0] _5238;
    wire [3:0] f_age4;
    wire [3:0] x_v25;
    wire _5358;
    wire _5357;
    wire _5359;
    wire [3:0] _5361;
    reg [3:0] _5270;
    wire [3:0] _5262;
    wire [3:0] _5263;
    wire [3:0] _5258;
    wire [3:0] _5259;
    wire [3:0] _5260;
    wire [3:0] _5252;
    wire _5248;
    wire _5249;
    wire _5246;
    wire _5250;
    wire [3:0] _5253;
    wire _5243;
    wire _5244;
    wire _5242;
    wire _5245;
    wire [3:0] _5255;
    wire _5241;
    wire [3:0] _5256;
    wire _5240;
    wire [3:0] _5261;
    wire _5239;
    wire [3:0] _5264;
    wire [3:0] _153;
    reg [3:0] x_o24;
    wire [3:0] _5271;
    wire [3:0] f_age5;
    wire [3:0] x_v24;
    wire _5353;
    wire _5352;
    wire _5354;
    wire [3:0] _5356;
    wire _5362;
    wire [3:0] _5363;
    reg [3:0] _5303;
    wire [3:0] _5295;
    wire [3:0] _5296;
    wire [3:0] _5291;
    wire [3:0] _5292;
    wire [3:0] _5293;
    wire [3:0] _5285;
    wire _5281;
    wire _5282;
    wire _5279;
    wire _5283;
    wire [3:0] _5286;
    wire _5276;
    wire _5277;
    wire _5275;
    wire _5278;
    wire [3:0] _5288;
    wire _5274;
    wire [3:0] _5289;
    wire _5273;
    wire [3:0] _5294;
    wire _5272;
    wire [3:0] _5297;
    wire [3:0] _155;
    reg [3:0] x_o23;
    wire [3:0] _5304;
    wire [3:0] f_age6;
    wire [3:0] x_v23;
    wire _5346;
    wire _5345;
    wire _5347;
    wire [3:0] _5349;
    reg [3:0] _5336;
    wire [3:0] _5328;
    wire [3:0] _5329;
    wire [3:0] _5324;
    wire [3:0] _5325;
    wire [3:0] _5326;
    wire [3:0] _5318;
    wire _5314;
    wire _5315;
    wire _5312;
    wire _5316;
    wire [3:0] _5319;
    wire _5309;
    wire _5310;
    wire _5308;
    wire _5311;
    wire [3:0] _5321;
    wire _5307;
    wire [3:0] _5322;
    wire _5306;
    wire [3:0] _5327;
    wire _5305;
    wire [3:0] _5330;
    wire [3:0] _157;
    reg [3:0] x_o22;
    wire [3:0] _5337;
    wire [3:0] f_age7;
    wire [3:0] x_v22;
    wire _5341;
    wire _5340;
    wire _5342;
    wire [3:0] _5344;
    wire _5350;
    wire [3:0] _5351;
    wire _5364;
    wire [3:0] _5365;
    wire _5392;
    wire [3:0] _5393;
    wire [3:0] _5394;
    wire [3:0] _5443;
    wire [4:0] _5444;
    wire [4:0] _5446;
    wire [4:0] _5338;
    wire _5447;
    wire [26:0] _5450;
    wire [31:0] _5452;
    wire _5453;
    wire _5454;
    wire [47:0] _5456;
    reg [47:0] _5459;
    wire [47:0] _159;
    reg [47:0] _5483;
    wire [1:0] _5476;
    wire [2:0] _5466;
    wire [2:0] _5464;
    wire [2:0] _5467;
    wire _3908;
    wire _4780;
    wire _4781;
    wire _5462;
    wire [2:0] _5468;
    reg [2:0] _5471;
    wire [2:0] _160;
    wire _4596;
    wire _5460;
    wire _162;
    wire _5461;
    wire [1:0] _5477;
    wire [1:0] _163;
    reg [1:0] _5474;
    reg [47:0] _5502;
    wire _5619;
    wire _5620;
    reg [7:0] _5621;
    wire [3:0] _5612;
    wire _5613;
    wire _5614;
    reg [7:0] _5615;
    wire [3:0] _5606;
    wire _5607;
    wire _5608;
    reg [7:0] _5609;
    wire [3:0] _5600;
    wire _5601;
    wire _5602;
    reg [7:0] _5603;
    wire [3:0] _5594;
    wire _5595;
    wire _5596;
    reg [7:0] _5597;
    wire [3:0] _5588;
    wire _5589;
    wire _5590;
    reg [7:0] _5591;
    wire [3:0] _5582;
    wire _5583;
    wire _5584;
    reg [7:0] _5585;
    wire [3:0] _5576;
    wire _5577;
    wire _5578;
    reg [7:0] _5579;
    wire [3:0] _5570;
    wire _5571;
    wire _5572;
    reg [7:0] _5573;
    wire [3:0] _5564;
    wire _5565;
    wire _5566;
    reg [7:0] _5567;
    wire [3:0] _5558;
    wire _5559;
    wire _5560;
    reg [7:0] _5561;
    wire [3:0] _5552;
    wire _5553;
    wire _5554;
    reg [7:0] _5555;
    wire [3:0] _5546;
    wire _5547;
    wire _5548;
    reg [7:0] _5549;
    wire [3:0] _5540;
    wire _5541;
    wire _5542;
    reg [7:0] _5543;
    wire _5535;
    wire _5536;
    reg [7:0] _5537;
    wire [3:0] _5515;
    wire [3:0] _5516;
    wire [3:0] _5510;
    wire [3:0] _5511;
    wire [3:0] _5517;
    reg [3:0] _5520;
    wire [3:0] _166;
    wire _5529;
    wire _5530;
    reg [7:0] _5531;
    wire [3:0] _5524;
    wire [3:0] _5525;
    wire [3:0] _167;
    reg [3:0] _5514;
    reg [7:0] _5622;
    wire [31:0] _5623;
    wire [31:0] _5624;
    wire [31:0] _171;
    reg [31:0] ts_reg;
    wire [1:0] _4188;
    wire [1:0] _4190;
    reg [1:0] _4193;
    reg _4183;
    wire _5709;
    wire f_cmp_no;
    wire [1:0] _4194;
    wire [1:0] _4195;
    reg [1:0] _4198;
    wire _4151;
    reg _4154;
    wire [127:0] _5716;
    wire [127:0] _5715;
    wire [127:0] _5714;
    wire [127:0] _5713;
    wire [511:0] _5717;
    wire _5718;
    wire [1:0] _5710;
    wire _5712;
    wire _5719;
    wire [5:0] _5720;
    wire [1:0] _5724;
    wire _5726;
    wire [1:0] _5721;
    wire _5723;
    wire _5727;
    wire [1:0] _5728;
    wire _5730;
    wire _5731;
    wire [7:0] _6002;
    wire [7:0] _6003;
    wire [7:0] _4120;
    wire [7:0] _4121;
    wire _5986;
    wire [1:0] _5982;
    wire _5984;
    wire _5987;
    wire _5980;
    wire [1:0] _5976;
    wire _5978;
    wire _5981;
    wire _5974;
    wire [1:0] _5970;
    wire _5972;
    wire _5975;
    wire _5968;
    wire [1:0] _5964;
    wire _5966;
    wire _5969;
    wire _5962;
    wire [1:0] _5958;
    wire _5960;
    wire _5963;
    wire _5956;
    wire [1:0] _5952;
    wire _5954;
    wire _5957;
    wire _5950;
    wire [1:0] _5946;
    wire _5948;
    wire _5951;
    wire _5944;
    wire [1:0] _5940;
    wire _5942;
    wire _5945;
    wire [7:0] _5988;
    wire _5936;
    wire [1:0] _5932;
    wire _5934;
    wire _5937;
    wire _5930;
    wire [1:0] _5926;
    wire _5928;
    wire _5931;
    wire _5924;
    wire [1:0] _5920;
    wire _5922;
    wire _5925;
    wire _5918;
    wire [1:0] _5914;
    wire _5916;
    wire _5919;
    wire _5912;
    wire [1:0] _5908;
    wire _5910;
    wire _5913;
    wire _5906;
    wire [1:0] _5902;
    wire _5904;
    wire _5907;
    wire _5900;
    wire [1:0] _5896;
    wire _5898;
    wire _5901;
    wire _5894;
    wire [1:0] _5890;
    wire _5892;
    wire _5895;
    wire [7:0] _5938;
    wire _5887;
    wire [1:0] _5883;
    wire _5885;
    wire _5888;
    wire _5881;
    wire [1:0] _5877;
    wire _5879;
    wire _5882;
    wire _5875;
    wire [1:0] _5871;
    wire _5873;
    wire _5876;
    wire _5869;
    wire [1:0] _5865;
    wire _5867;
    wire _5870;
    wire _5863;
    wire [1:0] _5859;
    wire _5861;
    wire _5864;
    wire _5857;
    wire [1:0] _5853;
    wire _5855;
    wire _5858;
    wire _5851;
    wire [1:0] _5847;
    wire _5849;
    wire _5852;
    wire _5845;
    wire [1:0] _5841;
    wire _5843;
    wire _5846;
    wire [7:0] _5889;
    wire _5838;
    wire [1:0] _5834;
    wire _5836;
    wire _5839;
    wire _5832;
    wire [1:0] _5828;
    wire _5830;
    wire _5833;
    wire _5826;
    wire [1:0] _5822;
    wire _5824;
    wire _5827;
    wire _5820;
    wire [1:0] _5816;
    wire _5818;
    wire _5821;
    wire _5814;
    wire [1:0] _5810;
    wire _5812;
    wire _5815;
    wire _5808;
    wire [1:0] _5804;
    wire _5806;
    wire _5809;
    wire _5802;
    wire [1:0] _5798;
    wire _5800;
    wire _5803;
    wire _5796;
    wire [1:0] _5792;
    wire _5794;
    wire _5797;
    wire [7:0] _5840;
    wire _5789;
    wire [1:0] _5785;
    wire _5787;
    wire _5790;
    wire _5783;
    wire [1:0] _5779;
    wire _5781;
    wire _5784;
    wire _5777;
    wire [1:0] _5773;
    wire _5775;
    wire _5778;
    wire _5771;
    wire [1:0] _5767;
    wire _5769;
    wire _5772;
    wire _5765;
    wire [1:0] _5761;
    wire _5763;
    wire _5766;
    wire _5759;
    wire [1:0] _5755;
    wire _5757;
    wire _5760;
    wire _5753;
    wire [1:0] _5749;
    wire _5751;
    wire _5754;
    wire _5747;
    wire [1:0] _5743;
    wire _5745;
    wire _5748;
    wire [7:0] _5791;
    reg [7:0] _5939;
    wire [7:0] _5989;
    wire [7:0] _5990;
    wire [7:0] _5741;
    wire [7:0] _5742;
    wire [7:0] _5991;
    wire [7:0] _5993;
    wire _5734;
    reg [7:0] _5735;
    wire [7:0] _182;
    wire [7:0] _5736;
    wire [7:0] _183;
    wire [7:0] _5994;
    wire [7:0] _5996;
    wire [7:0] _5998;
    wire [7:0] _184;
    reg [7:0] _6001;
    wire [7:0] _185;
    wire [1:0] _4115;
    wire [3:0] _4116;
    wire [7:0] _4117;
    wire [7:0] _4118;
    wire [7:0] _4119;
    wire [7:0] f_poe;
    wire [7:0] _6004;
    wire [7:0] _188;
    wire [7:0] _9464;
    reg _4090;
    wire _4088;
    wire _4087;
    wire _4085;
    wire _4086;
    wire _4084;
    wire _4083;
    wire _4082;
    wire [2:0] _4081;
    reg _4089;
    wire _4080;
    wire _4091;
    reg _4078;
    wire _4076;
    wire _4075;
    wire _4073;
    wire _4074;
    wire _4072;
    wire _4071;
    wire _4070;
    wire [2:0] _4069;
    reg _4077;
    wire _4068;
    wire _4079;
    reg _4066;
    wire _4064;
    wire _4063;
    wire _4061;
    wire _4062;
    wire _4060;
    wire _4059;
    wire _4058;
    wire [2:0] _4057;
    reg _4065;
    wire _4056;
    wire _4067;
    reg _4054;
    wire _4052;
    wire _4051;
    wire _4049;
    wire _4050;
    wire _4048;
    wire _4047;
    wire _4046;
    wire [2:0] _4045;
    reg _4053;
    wire _4044;
    wire _4055;
    reg _4042;
    wire _4040;
    wire _4039;
    wire _4037;
    wire _4038;
    wire _4036;
    wire _4035;
    wire _4034;
    wire [2:0] _4033;
    reg _4041;
    wire _4032;
    wire _4043;
    reg _4030;
    wire _4028;
    wire _4027;
    wire _4025;
    wire _4026;
    wire _4024;
    wire _4023;
    wire _4022;
    wire [2:0] _4021;
    reg _4029;
    wire _4020;
    wire _4031;
    reg _4018;
    wire _4016;
    wire _4015;
    wire _4013;
    wire _4014;
    wire _4012;
    wire _4011;
    wire _4010;
    wire [2:0] _4009;
    reg _4017;
    wire _4008;
    wire _4019;
    wire _6023;
    wire _190;
    wire _6021;
    wire _6022;
    wire _6024;
    wire _6026;
    wire _191;
    reg _4004;
    wire _193;
    wire f_lane1_ck;
    wire _6045;
    wire _195;
    wire _6043;
    wire _6044;
    wire _6046;
    wire _6048;
    wire _196;
    reg _4000;
    wire _198;
    wire f_lane0_ck;
    reg _4006;
    wire _3996;
    wire _3995;
    wire _3993;
    wire _3994;
    wire _3992;
    wire _3991;
    wire [7:0] _3987;
    wire [7:0] _3988;
    wire [3:0] _9452;
    wire [7:0] _9454;
    wire [5:0] _9448;
    wire [7:0] _9450;
    wire [6:0] _9444;
    wire [7:0] _9446;
    wire _9443;
    wire [7:0] _9447;
    wire _9442;
    wire [7:0] _9451;
    wire _9441;
    wire [7:0] _9455;
    wire [7:0] _9456;
    wire [3:0] _2256;
    wire [7:0] _2258;
    wire [5:0] _2252;
    wire [7:0] _2254;
    wire [6:0] _2248;
    wire [7:0] _2250;
    wire [7:0] _2245;
    wire [7:0] _2244;
    reg [7:0] _2247;
    wire _2227;
    wire [7:0] _2251;
    wire _2226;
    wire [7:0] _2255;
    wire _2225;
    wire [7:0] _2259;
    wire _2212;
    wire f_a_tx_en;
    wire [7:0] _2260;
    wire [7:0] _5992;
    wire [7:0] _9439;
    wire [1:0] _9432;
    wire _9434;
    wire [1:0] _9429;
    wire _9431;
    wire [1:0] _9426;
    wire _9428;
    wire [1:0] _9423;
    wire _9425;
    wire [1:0] _9420;
    wire _9422;
    wire [1:0] _9417;
    wire _9419;
    wire [1:0] _9414;
    wire _9416;
    wire [1:0] _9411;
    wire _9413;
    wire [7:0] _9435;
    wire [1:0] _9406;
    wire _9408;
    wire [1:0] _9403;
    wire _9405;
    wire [1:0] _9400;
    wire _9402;
    wire [1:0] _9397;
    wire _9399;
    wire [1:0] _9394;
    wire _9396;
    wire [1:0] _9391;
    wire _9393;
    wire [1:0] _9388;
    wire _9390;
    wire [1:0] _9385;
    wire _9387;
    wire [7:0] _9409;
    wire [1:0] _9381;
    wire _9383;
    wire [1:0] _9378;
    wire _9380;
    wire [1:0] _9375;
    wire _9377;
    wire [1:0] _9372;
    wire _9374;
    wire [1:0] _9369;
    wire _9371;
    wire [1:0] _9366;
    wire _9368;
    wire [1:0] _9363;
    wire _9365;
    wire [1:0] _9360;
    wire _9362;
    wire [7:0] _9384;
    wire [1:0] _9356;
    wire _9358;
    wire [1:0] _9353;
    wire _9355;
    wire [1:0] _9350;
    wire _9352;
    wire [1:0] _9347;
    wire _9349;
    wire [1:0] _9344;
    wire _9346;
    wire [1:0] _9341;
    wire _9343;
    wire [1:0] _9338;
    wire _9340;
    wire [1:0] _9335;
    wire _9337;
    wire [7:0] _9359;
    wire [1:0] _9331;
    wire _9333;
    wire [1:0] _9328;
    wire _9330;
    wire [1:0] _9325;
    wire _9327;
    wire [1:0] _9322;
    wire _9324;
    wire [1:0] _9319;
    wire _9321;
    wire [1:0] _9316;
    wire _9318;
    wire [1:0] _9313;
    wire _9315;
    wire [1:0] _9310;
    wire _9312;
    wire [7:0] _9334;
    reg [7:0] _9410;
    wire [7:0] _9436;
    wire [7:0] _9437;
    wire [1:0] _2265;
    wire [3:0] _2266;
    wire [7:0] _2267;
    wire [7:0] _2268;
    wire [1:0] _2262;
    wire [3:0] _2263;
    wire [7:0] _2264;
    wire [7:0] _2269;
    wire [7:0] _2270;
    wire [1:0] _2206;
    wire _2208;
    wire _2209;
    wire [1:0] _2202;
    wire _2204;
    wire _2205;
    wire [1:0] _2198;
    wire _2200;
    wire _2201;
    wire [1:0] _2194;
    wire _2196;
    wire _2197;
    wire [1:0] _2190;
    wire _2192;
    wire _2193;
    wire [1:0] _2186;
    wire _2188;
    wire _2189;
    wire [1:0] _2182;
    wire _2184;
    wire _2185;
    wire [15:0] _2177;
    wire [1:0] _2178;
    wire _2180;
    wire _2181;
    wire [7:0] _2210;
    wire [1:0] _2171;
    wire _2173;
    wire _2174;
    wire [1:0] _2167;
    wire _2169;
    wire _2170;
    wire [1:0] _2163;
    wire _2165;
    wire _2166;
    wire [1:0] _2159;
    wire _2161;
    wire _2162;
    wire [1:0] _2155;
    wire _2157;
    wire _2158;
    wire [1:0] _2151;
    wire _2153;
    wire _2154;
    wire [1:0] _2147;
    wire _2149;
    wire _2150;
    wire [15:0] _2142;
    wire [1:0] _2143;
    wire _2145;
    wire _2146;
    wire [7:0] _2175;
    wire [1:0] _2137;
    wire _2139;
    wire _2140;
    wire [1:0] _2133;
    wire _2135;
    wire _2136;
    wire [1:0] _2129;
    wire _2131;
    wire _2132;
    wire [1:0] _2125;
    wire _2127;
    wire _2128;
    wire [1:0] _2121;
    wire _2123;
    wire _2124;
    wire [1:0] _2117;
    wire _2119;
    wire _2120;
    wire [1:0] _2113;
    wire _2115;
    wire _2116;
    wire [15:0] _2108;
    wire [1:0] _2109;
    wire _2111;
    wire _2112;
    wire [7:0] _2141;
    wire [1:0] _2103;
    wire _2105;
    wire _2106;
    wire [1:0] _2099;
    wire _2101;
    wire _2102;
    wire [1:0] _2095;
    wire _2097;
    wire _2098;
    wire [1:0] _2091;
    wire _2093;
    wire _2094;
    wire [1:0] _2087;
    wire _2089;
    wire _2090;
    wire [1:0] _2083;
    wire _2085;
    wire _2086;
    wire [1:0] _2079;
    wire _2081;
    wire _2082;
    wire [15:0] _2074;
    wire [1:0] _2075;
    wire _2077;
    wire _2078;
    wire [7:0] _2107;
    wire [1:0] _2069;
    wire _2071;
    wire _2072;
    wire [1:0] _2065;
    wire _2067;
    wire _2068;
    wire [1:0] _2061;
    wire _2063;
    wire _2064;
    wire [1:0] _2057;
    wire _2059;
    wire _2060;
    wire [1:0] _2053;
    wire _2055;
    wire _2056;
    wire [1:0] _2049;
    wire _2051;
    wire _2052;
    wire [1:0] _2045;
    wire _2047;
    wire _2048;
    wire [15:0] _2040;
    wire [1:0] _2041;
    wire _2043;
    wire _2044;
    wire [7:0] _2073;
    reg [7:0] _2176;
    wire [7:0] _2211;
    wire [7:0] f_a_mask;
    wire [7:0] _9308;
    wire [7:0] _9309;
    wire [7:0] _9438;
    wire [7:0] _9440;
    wire [7:0] _9457;
    wire _6051;
    reg [7:0] _6052;
    wire [7:0] _199;
    wire [7:0] _6053;
    wire [7:0] _200;
    wire _2030;
    wire f_drive;
    wire _5739;
    wire [7:0] _9458;
    wire _2487;
    reg _2490;
    wire _2491;
    wire _2481;
    reg _2484;
    wire _202;
    wire _204;
    wire _2478;
    wire _2479;
    wire [7:0] _2470;
    wire [7:0] _2469;
    wire [7:0] _2471;
    wire _2472;
    wire _2473;
    wire _2466;
    wire _2467;
    wire [6:0] _2460;
    wire _2461;
    wire [6:0] _2455;
    wire _2459;
    wire _2462;
    wire _2468;
    wire _2474;
    wire _2454;
    wire _2475;
    wire [7:0] _2450;
    wire _2451;
    wire _2452;
    wire [6:0] _2444;
    wire _2445;
    wire [6:0] _2439;
    wire _2443;
    wire _2446;
    wire _2453;
    wire _2476;
    wire [31:0] _206;
    wire [31:0] _9299;
    wire [31:0] _6168;
    wire [30:0] _6166;
    wire [31:0] _6167;
    wire [31:0] _6169;
    wire [30:0] _6163;
    wire [31:0] _6164;
    wire [30:0] _6156;
    wire [31:0] _6157;
    wire [31:0] _6159;
    wire [30:0] _6153;
    wire [31:0] _6154;
    wire [30:0] _6146;
    wire [31:0] _6147;
    wire [31:0] _6149;
    wire [30:0] _6143;
    wire [31:0] _6144;
    wire [30:0] _6136;
    wire [31:0] _6137;
    wire [31:0] _6139;
    wire [30:0] _6133;
    wire [31:0] _6134;
    wire [30:0] _6126;
    wire [31:0] _6127;
    wire [31:0] _6129;
    wire [30:0] _6123;
    wire [31:0] _6124;
    wire [30:0] _6116;
    wire [31:0] _6117;
    wire [31:0] _6119;
    wire [30:0] _6113;
    wire [31:0] _6114;
    wire [30:0] _6106;
    wire [31:0] _6107;
    wire [31:0] _6109;
    wire [30:0] _6103;
    wire [31:0] _6104;
    wire [30:0] _6096;
    wire [31:0] _6097;
    wire [31:0] _6099;
    wire [30:0] _6093;
    wire [31:0] _6094;
    wire [7:0] _6087;
    wire [7:0] _6086;
    wire [7:0] _6085;
    wire [7:0] _6084;
    wire [7:0] _6083;
    wire [7:0] _6082;
    wire [7:0] _6081;
    wire [7:0] _6080;
    wire [7:0] _6079;
    wire [7:0] _6078;
    wire [7:0] _6077;
    wire [7:0] _6076;
    wire [7:0] _6075;
    wire [7:0] _6074;
    wire [7:0] _6073;
    wire [7:0] _6072;
    wire [3:0] _6069;
    wire [3:0] _6071;
    reg [7:0] _6088;
    wire [31:0] _6089;
    wire _6066;
    wire _6067;
    wire [31:0] _6171;
    wire [31:0] _6061;
    wire [31:0] _6172;
    wire [31:0] _207;
    reg [31:0] _6059;
    wire [31:0] _6090;
    wire _6091;
    wire [31:0] _6100;
    wire _6101;
    wire [31:0] _6110;
    wire _6111;
    wire [31:0] _6120;
    wire _6121;
    wire [31:0] _6130;
    wire _6131;
    wire [31:0] _6140;
    wire _6141;
    wire [31:0] _6150;
    wire _6151;
    wire [31:0] _6160;
    wire _6161;
    wire [31:0] _6170;
    wire [31:0] _9300;
    wire f_sw_match;
    wire _9302;
    wire _9304;
    wire _9293;
    wire _9294;
    wire _9296;
    wire _9298;
    wire f_sw_last;
    wire _9289;
    wire _209;
    wire _9283;
    wire _9284;
    wire _9285;
    wire _9286;
    wire _9291;
    wire _6055;
    wire _3363;
    wire _3361;
    wire _3364;
    reg [1:0] _9279;
    wire [1:0] _9270;
    wire [1:0] _9271;
    wire [1:0] _9265;
    wire _9256;
    wire [1:0] _9258;
    wire _9255;
    wire [1:0] _9260;
    wire _9254;
    wire [1:0] _9262;
    wire [1:0] _9263;
    wire [1:0] _9266;
    wire [1:0] _9251;
    wire [1:0] _9252;
    wire _9249;
    wire [1:0] _9253;
    wire _9248;
    wire [1:0] _9267;
    wire _9247;
    wire [1:0] _9272;
    wire _9243;
    wire _9241;
    wire _9244;
    wire _9245;
    wire _2021;
    wire _2022;
    wire _2019;
    wire _2023;
    wire [7:0] _2014;
    wire [7:0] _2013;
    wire [7:0] _2015;
    wire _2017;
    wire _2024;
    wire _2012;
    wire _2025;
    wire [7:0] _2007;
    wire _2009;
    wire _2000;
    wire [15:0] _1995;
    wire _1996;
    wire _1997;
    wire _1994;
    wire _1998;
    wire _2001;
    wire _1993;
    wire _2002;
    wire _1990;
    wire _1986;
    wire _1987;
    wire _1984;
    wire _1988;
    wire _1991;
    wire _1982;
    wire [15:0] _1977;
    wire _1978;
    wire _1968;
    wire _1979;
    wire _1966;
    wire _1980;
    wire _1983;
    wire [1:0] _1965;
    reg _2003;
    wire _1963;
    wire _1961;
    wire _1964;
    wire _2004;
    wire _1954;
    wire _1953;
    wire _1955;
    wire _1956;
    wire _1957;
    wire [3:0] _1951;
    reg _1958;
    wire _1959;
    wire [15:0] _1943;
    wire [15:0] _1942;
    wire [15:0] _1944;
    wire [14:0] _1940;
    wire [14:0] _1939;
    wire _1941;
    wire [15:0] _1946;
    wire _1948;
    wire [16:0] _1933;
    reg [16:0] _1934;
    wire [15:0] _1923;
    wire [15:0] _1922;
    wire [15:0] _1924;
    wire [14:0] _1918;
    wire [14:0] _1917;
    wire _1915;
    wire _1916;
    wire [14:0] _1919;
    wire _1921;
    wire [15:0] _1926;
    wire [16:0] _1927;
    wire [16:0] _1928;
    reg [16:0] _1931;
    wire [16:0] _1935;
    wire _1936;
    wire _1937;
    wire [15:0] _1909;
    wire [14:0] _1907;
    wire [15:0] _1908;
    wire _1906;
    wire [15:0] _1910;
    wire _1912;
    reg [16:0] _1902;
    wire [16:0] _1895;
    wire [15:0] _1847;
    wire [14:0] _1844;
    wire [14:0] _1843;
    wire _1841;
    wire _1842;
    wire [14:0] _1845;
    wire [15:0] _1846;
    wire _1838;
    wire _1837;
    wire _1835;
    wire _1836;
    wire _1839;
    wire [15:0] _1848;
    wire [16:0] _1849;
    wire [16:0] _1896;
    reg [16:0] _1899;
    wire [16:0] _1903;
    wire [16:0] _1833;
    wire _1904;
    wire _1905;
    wire _1913;
    wire _1938;
    wire [1:0] _1829;
    reg [15:0] _1830;
    wire _1832;
    wire _1949;
    wire [7:0] _1823;
    wire _1825;
    wire _1826;
    wire _1822;
    wire _1827;
    wire [7:0] _1816;
    wire [7:0] _1814;
    wire [7:0] _1815;
    wire [7:0] _1817;
    wire _1819;
    wire _1820;
    wire _1828;
    wire _1950;
    wire _1960;
    wire _2005;
    wire _2006;
    wire _2010;
    wire _2011;
    wire f_fire3;
    wire _1380;
    wire _1381;
    wire _1378;
    wire _1382;
    wire [7:0] _1373;
    wire [7:0] _1372;
    wire [7:0] _1374;
    wire _1376;
    wire _1383;
    wire _1371;
    wire _1384;
    wire [7:0] _1314;
    wire _1316;
    wire _1305;
    wire _1301;
    wire _1302;
    wire _1299;
    wire _1303;
    wire _1306;
    wire _1298;
    wire _1307;
    wire _1287;
    wire _1283;
    wire _1284;
    wire _1281;
    wire _1285;
    wire _1288;
    wire _1279;
    wire [15:0] _1274;
    wire _1275;
    wire _1265;
    wire _1276;
    wire _1263;
    wire _1277;
    wire _1280;
    wire [1:0] _1262;
    reg _1308;
    wire _1260;
    wire _1258;
    wire _1261;
    wire _1309;
    wire _1093;
    wire _1092;
    wire _1094;
    wire _1095;
    wire _1096;
    wire [3:0] _1090;
    reg _1253;
    wire _1254;
    wire [15:0] _1082;
    wire [15:0] _1081;
    wire [15:0] _1083;
    wire [14:0] _1078;
    wire _1080;
    wire [15:0] _1085;
    wire _1087;
    reg [16:0] _1073;
    wire [15:0] _1062;
    wire [15:0] _1061;
    wire [15:0] _1063;
    wire [14:0] _1057;
    wire [14:0] _1056;
    wire _1054;
    wire _1055;
    wire [14:0] _1058;
    wire _1060;
    wire [15:0] _1065;
    wire [16:0] _1066;
    wire [16:0] _1067;
    reg [16:0] _1070;
    wire [16:0] _1074;
    wire _1075;
    wire _1076;
    wire [15:0] _1048;
    wire [14:0] _1046;
    wire [15:0] _1047;
    wire _1045;
    wire [15:0] _1049;
    wire _1051;
    reg [16:0] _1041;
    wire [16:0] _1034;
    wire [15:0] _752;
    wire [14:0] _749;
    wire [14:0] _748;
    wire _746;
    wire _747;
    wire [14:0] _750;
    wire [15:0] _751;
    wire _743;
    wire _738;
    wire _736;
    wire _737;
    wire _744;
    wire [15:0] _753;
    wire [16:0] _754;
    wire [16:0] _1035;
    reg [16:0] _1038;
    wire [16:0] _1042;
    wire [16:0] _728;
    wire _1043;
    wire _1044;
    wire _1052;
    wire _1077;
    wire [1:0] _723;
    reg [15:0] _724;
    wire _726;
    wire _1088;
    wire [7:0] _717;
    wire _719;
    wire _720;
    wire _702;
    wire _721;
    wire [7:0] _695;
    wire [7:0] _693;
    wire [7:0] _694;
    wire [7:0] _696;
    wire _698;
    wire [5:0] _683;
    wire [127:0] _9234;
    reg [127:0] _9235;
    wire [127:0] _9231;
    wire [127:0] _9228;
    wire [127:0] _9229;
    reg [2:0] _9217;
    wire _9205;
    wire [2:0] _9207;
    wire [2:0] _9203;
    wire [2:0] _9208;
    wire [2:0] _9199;
    wire _9194;
    wire [2:0] _9196;
    wire [2:0] _9192;
    wire [2:0] _9193;
    wire [7:0] _4174;
    wire _4176;
    wire _4177;
    wire _4172;
    wire _4170;
    wire _4171;
    wire _4173;
    wire f_unexp_now;
    reg _6187;
    wire _6176;
    wire _6177;
    wire _6179;
    wire _6180;
    wire _6175;
    wire _6173;
    wire _6181;
    wire _210;
    reg x_o17;
    wire _6188;
    wire x_v17;
    wire _4168;
    reg [15:0] _9180;
    wire [15:0] _9171;
    wire _9167;
    wire [14:0] _9166;
    wire [15:0] _9168;
    wire [15:0] _9163;
    wire [15:0] _9164;
    wire _9160;
    wire _9161;
    wire _9162;
    wire [15:0] _9165;
    wire _9157;
    wire _9158;
    wire [15:0] _9169;
    wire [2:0] _7044;
    wire [2:0] _7042;
    wire [2:0] _7041;
    wire [2:0] _7040;
    wire [2:0] _7039;
    wire _1807;
    wire _1808;
    wire _1805;
    wire _1809;
    wire [7:0] _1800;
    wire [7:0] _1799;
    wire [7:0] _1801;
    wire _1803;
    wire _1810;
    wire _1798;
    wire _1811;
    wire [7:0] _1793;
    wire _1795;
    wire _1786;
    wire _1782;
    wire _1783;
    wire _1780;
    wire _1784;
    wire _1787;
    wire _1779;
    wire _1788;
    wire _1776;
    wire _1772;
    wire _1773;
    wire _1770;
    wire _1774;
    wire _1777;
    wire _1768;
    wire [15:0] _1763;
    wire _1764;
    wire _1754;
    wire _1765;
    wire _1752;
    wire _1766;
    wire _1769;
    wire [1:0] _1751;
    reg _1789;
    wire _1749;
    wire _1747;
    wire _1750;
    wire _1790;
    wire _1740;
    wire _1739;
    wire _1741;
    wire _1742;
    wire _1743;
    wire [3:0] _1737;
    reg _1744;
    wire _1745;
    wire [15:0] _1729;
    wire [15:0] _1728;
    wire [15:0] _1730;
    wire [14:0] _1725;
    wire _1727;
    wire [15:0] _1732;
    wire _1734;
    reg [16:0] _1720;
    wire [15:0] _1709;
    wire [15:0] _1708;
    wire [15:0] _1710;
    wire [14:0] _1704;
    wire [14:0] _1703;
    wire _1701;
    wire _1702;
    wire [14:0] _1705;
    wire _1707;
    wire [15:0] _1712;
    wire [16:0] _1713;
    wire [16:0] _1714;
    reg [16:0] _1717;
    wire [16:0] _1721;
    wire _1722;
    wire _1723;
    wire [15:0] _1695;
    wire [14:0] _1693;
    wire [15:0] _1694;
    wire _1692;
    wire [15:0] _1696;
    wire _1698;
    reg [16:0] _1688;
    wire [16:0] _1681;
    wire [15:0] _1633;
    wire [14:0] _1630;
    wire [14:0] _1629;
    wire _1627;
    wire _1628;
    wire [14:0] _1631;
    wire [15:0] _1632;
    wire _1624;
    wire _1623;
    wire _1621;
    wire _1622;
    wire _1625;
    wire [15:0] _1634;
    wire [16:0] _1635;
    wire [16:0] _1682;
    reg [16:0] _1685;
    wire [16:0] _1689;
    wire [16:0] _1619;
    wire _1690;
    wire _1691;
    wire _1699;
    wire _1724;
    wire [1:0] _1615;
    reg [15:0] _1616;
    wire _1618;
    wire _1735;
    wire [7:0] _1609;
    wire _1611;
    wire _1612;
    wire _1608;
    wire _1613;
    wire [7:0] _1602;
    wire [7:0] _1600;
    wire [7:0] _1601;
    wire [7:0] _1603;
    wire _1605;
    wire _1606;
    wire _1614;
    wire _1736;
    wire _1746;
    wire _1791;
    wire _1792;
    wire _1796;
    wire _1797;
    wire f_fire2;
    wire [1:0] _2035;
    wire _1593;
    wire _1594;
    wire _1591;
    wire _1595;
    wire [7:0] _1586;
    wire [7:0] _1585;
    wire [7:0] _1587;
    wire _1589;
    wire _1596;
    wire _1584;
    wire _1597;
    wire _1368;
    wire _1365;
    wire _1351;
    wire _1348;
    wire _1349;
    wire _1350;
    wire f_valid3;
    wire [7:0] _1355;
    wire _1339;
    wire _1336;
    wire _1337;
    wire _1338;
    wire f_valid2;
    wire [7:0] _1343;
    wire [7:0] _1331;
    wire [7:0] _1322;
    wire [7:0] _1323;
    wire [7:0] _1332;
    wire [7:0] _1344;
    wire [7:0] f_relevant;
    wire [7:0] _1357;
    wire _1359;
    wire _1360;
    wire _1318;
    wire _1319;
    wire f_amb_now;
    wire _1362;
    wire _1366;
    wire _1369;
    wire [7:0] _1312;
    reg [7:0] _6212;
    wire [7:0] _6201;
    wire [7:0] _6196;
    wire [7:0] _6202;
    wire [7:0] _6192;
    wire [7:0] _6193;
    wire _6191;
    wire [7:0] _6194;
    wire _6190;
    wire [7:0] _6203;
    wire _6189;
    wire [7:0] _6204;
    wire [7:0] _6206;
    wire [7:0] _212;
    reg [7:0] x_o38;
    wire [7:0] _6213;
    wire [7:0] x_v38;
    wire [7:0] f_multi_eff;
    wire [7:0] _1579;
    wire _1581;
    wire _1572;
    wire _1568;
    wire _1569;
    wire _1566;
    wire _1570;
    wire _1573;
    wire [3:0] _1294;
    wire [3:0] _1293;
    wire [3:0] _1295;
    wire [15:0] _1289;
    wire _6218;
    wire _6217;
    wire _6219;
    wire _6216;
    wire _6220;
    wire _6215;
    wire _6221;
    wire [14:0] _6214;
    wire [15:0] _6222;
    wire [15:0] _214;
    reg [15:0] _1291;
    wire [3:0] _1292;
    wire [3:0] _1296;
    wire _1565;
    wire _1574;
    wire _1562;
    wire _1558;
    wire _1559;
    wire _1556;
    wire _1560;
    wire _1563;
    wire _1554;
    wire [15:0] _1549;
    wire _1550;
    wire _1540;
    wire _1551;
    wire _1538;
    wire _1552;
    wire _1555;
    wire [1:0] _216;
    wire [1:0] _218;
    wire [1:0] _1537;
    reg _1575;
    wire _1535;
    reg [1:0] _6225;
    wire [1:0] _219;
    wire _6230;
    wire [1:0] _221;
    wire [1:0] _223;
    wire [1:0] _6226;
    wire [1:0] _6227;
    wire [1:0] _224;
    reg [1:0] _6231;
    wire [1:0] _225;
    wire [1:0] _6232;
    wire [1:0] _226;
    wire _1257;
    wire _1533;
    wire _1536;
    wire _1576;
    wire [7:0] _228;
    wire [7:0] _1248;
    wire [7:0] _1249;
    wire _1251;
    wire _1243;
    wire _1244;
    wire _1245;
    wire _1246;
    wire _6236;
    wire _6234;
    wire _6237;
    wire _6239;
    wire _6241;
    wire _229;
    reg _1242;
    wire _1247;
    wire f_flag15;
    wire [7:0] _6660;
    wire _6661;
    wire [7:0] _6619;
    wire [7:0] _6620;
    wire [15:0] _6621;
    wire [15:0] _6615;
    wire [14:0] _6613;
    wire [15:0] _6614;
    wire [15:0] _6616;
    wire [14:0] _6610;
    wire [15:0] _6611;
    wire [14:0] _6603;
    wire [15:0] _6604;
    wire [15:0] _6606;
    wire [14:0] _6600;
    wire [15:0] _6601;
    wire [14:0] _6593;
    wire [15:0] _6594;
    wire [15:0] _6596;
    wire [14:0] _6590;
    wire [15:0] _6591;
    wire [14:0] _6583;
    wire [15:0] _6584;
    wire [15:0] _6586;
    wire [14:0] _6580;
    wire [15:0] _6581;
    wire [14:0] _6573;
    wire [15:0] _6574;
    wire [15:0] _6576;
    wire [14:0] _6570;
    wire [15:0] _6571;
    wire [14:0] _6563;
    wire [15:0] _6564;
    wire [15:0] _6566;
    wire [14:0] _6560;
    wire [15:0] _6561;
    wire [14:0] _6553;
    wire [15:0] _6554;
    wire [15:0] _6556;
    wire [14:0] _6550;
    wire [15:0] _6551;
    wire [14:0] _6543;
    wire [15:0] _6544;
    wire [15:0] _6546;
    wire [14:0] _6540;
    wire [15:0] _6541;
    wire [15:0] _6536;
    wire [15:0] _6537;
    wire _6538;
    wire [15:0] _6547;
    wire _6548;
    wire [15:0] _6557;
    wire _6558;
    wire [15:0] _6567;
    wire _6568;
    wire [15:0] _6577;
    wire _6578;
    wire [15:0] _6587;
    wire _6588;
    wire [15:0] _6597;
    wire _6598;
    wire [15:0] _6607;
    wire _6608;
    wire [15:0] _6617;
    wire [7:0] _6531;
    wire [6:0] _6528;
    wire [7:0] _6530;
    wire [7:0] _6532;
    wire [6:0] _6525;
    wire [7:0] _6527;
    wire [6:0] _6518;
    wire [7:0] _6520;
    wire [7:0] _6522;
    wire [6:0] _6515;
    wire [7:0] _6517;
    wire [6:0] _6508;
    wire [7:0] _6510;
    wire [7:0] _6512;
    wire [6:0] _6505;
    wire [7:0] _6507;
    wire [6:0] _6498;
    wire [7:0] _6500;
    wire [7:0] _6502;
    wire [6:0] _6495;
    wire [7:0] _6497;
    wire [6:0] _6488;
    wire [7:0] _6490;
    wire [7:0] _6492;
    wire [6:0] _6485;
    wire [7:0] _6487;
    wire [6:0] _6478;
    wire [7:0] _6480;
    wire [7:0] _6482;
    wire [6:0] _6475;
    wire [7:0] _6477;
    wire [6:0] _6468;
    wire [7:0] _6470;
    wire [7:0] _6472;
    wire [6:0] _6465;
    wire [7:0] _6467;
    wire [6:0] _6458;
    wire [7:0] _6460;
    wire [7:0] _6462;
    wire [6:0] _6455;
    wire [7:0] _6457;
    reg [7:0] _6451;
    wire _6269;
    wire [7:0] _6452;
    wire [7:0] _6268;
    wire [7:0] _6453;
    wire _6454;
    wire [7:0] _6463;
    wire _6464;
    wire [7:0] _6473;
    wire _6474;
    wire [7:0] _6483;
    wire _6484;
    wire [7:0] _6493;
    wire _6494;
    wire [7:0] _6503;
    wire _6504;
    wire [7:0] _6513;
    wire _6514;
    wire [7:0] _6523;
    wire _6524;
    wire [7:0] _6533;
    wire [15:0] _6534;
    wire _6262;
    wire [15:0] _6265;
    wire _6625;
    wire [15:0] _6627;
    wire [15:0] _6623;
    wire [15:0] _6628;
    wire [15:0] _230;
    reg [15:0] _3593;
    wire _6651;
    wire _6647;
    wire _6645;
    wire _6643;
    wire _6646;
    wire _6648;
    reg _6640;
    wire _6637;
    wire _6641;
    wire _6633;
    reg _6636;
    wire _6642;
    wire _6649;
    wire _6653;
    wire _6655;
    wire _231;
    reg _6260;
    wire [15:0] _6266;
    reg [15:0] _6622;
    wire _6659;
    wire _6657;
    wire _6662;
    wire _6252;
    wire _6253;
    reg _6256;
    wire _6248;
    reg _6251;
    wire _6247;
    wire _6257;
    wire _6663;
    wire [1:0] _6243;
    wire _6245;
    wire _1234;
    wire _1235;
    wire _1236;
    wire _1237;
    wire _6242;
    wire _6246;
    wire _6665;
    wire _232;
    reg _1233;
    wire _1238;
    wire _1226;
    wire _1227;
    wire _1228;
    wire _1229;
    wire _6679;
    wire _6680;
    wire _6681;
    wire _6682;
    wire _6684;
    wire _6686;
    wire _233;
    reg _1225;
    wire _1230;
    wire [2:0] _235;
    wire [1:0] _1219;
    wire _1221;
    wire _1222;
    wire _1239;
    reg [7:0] _6695;
    wire [7:0] _6687;
    wire [7:0] _6689;
    wire [7:0] _236;
    reg [7:0] x_o13;
    wire [7:0] _6696;
    wire [7:0] f_prev_rx;
    wire [7:0] x_v13;
    wire [7:0] _1213;
    wire [7:0] _1214;
    wire [7:0] _1215;
    wire _1217;
    wire _1208;
    wire _1209;
    wire _1210;
    wire _1211;
    wire [31:0] _6741;
    wire _6742;
    wire [15:0] _6736;
    wire [15:0] _6737;
    wire [15:0] _6738;
    wire _6740;
    wire _6743;
    wire _6711;
    wire _6712;
    wire _6714;
    wire _6715;
    wire _6716;
    wire _6717;
    wire _6719;
    wire _238;
    reg g_crc_bad;
    wire _6713;
    wire _6730;
    wire [5:0] _6728;
    wire _6729;
    wire _6731;
    wire _6732;
    wire _6733;
    wire _6734;
    wire _6735;
    wire _6723;
    wire _6721;
    wire _6720;
    wire _6722;
    wire _6724;
    wire _239;
    reg g_resid_chk;
    wire _6744;
    wire _6746;
    wire _6748;
    wire _240;
    reg _1207;
    wire _1212;
    wire f_flag13;
    wire _1200;
    wire _1201;
    wire _1202;
    wire _1203;
    wire _1204;
    wire _1190;
    wire _1191;
    wire _1192;
    wire _1193;
    wire _6752;
    wire _6750;
    wire _6753;
    wire _6755;
    wire _6757;
    wire _241;
    reg _1189;
    wire _1194;
    wire _1182;
    wire _1183;
    wire _1184;
    wire _1185;
    wire _6771;
    wire _6772;
    wire _6773;
    wire _6774;
    wire _6776;
    wire _6778;
    wire _242;
    reg _1181;
    wire _1186;
    wire _1174;
    wire _1175;
    wire _1176;
    wire _1177;
    wire _6824;
    wire [15:0] _6818;
    wire [15:0] _6819;
    wire [15:0] _6820;
    wire _6822;
    wire _6825;
    wire _6793;
    wire _6794;
    wire _6796;
    wire _6797;
    wire _6798;
    wire _6799;
    wire _6801;
    wire _243;
    reg g_crc_bad_0;
    wire _6795;
    wire _6812;
    wire _6811;
    wire _6813;
    wire _6814;
    wire _6815;
    wire _6816;
    wire _6817;
    wire _6805;
    wire _6803;
    wire _6802;
    wire _6804;
    wire _6806;
    wire _244;
    reg g_resid_chk_0;
    wire _6826;
    wire _6828;
    wire _6830;
    wire _245;
    reg _1173;
    wire _1178;
    wire _1166;
    wire _1167;
    wire _1168;
    wire _1169;
    wire _1170;
    wire [7:0] _247;
    wire [7:0] _1156;
    wire [7:0] _1157;
    wire [7:0] _249;
    wire [6:0] _1152;
    wire [7:0] _1153;
    wire _251;
    wire [7:0] _1154;
    wire [7:0] _1155;
    wire [7:0] _1158;
    wire f_match_a;
    wire _1148;
    wire _1146;
    wire _1144;
    wire _1142;
    wire _1140;
    wire _1138;
    wire _1136;
    reg [7:0] _6904;
    wire _6847;
    wire _6845;
    wire _6848;
    wire _6849;
    wire [7:0] _6896;
    wire [7:0] _6898;
    wire [7:0] _252;
    reg [7:0] x_o20;
    wire [7:0] _6905;
    wire [7:0] x_v20;
    wire _1135;
    wire _1137;
    wire _1139;
    wire _1141;
    wire _1143;
    wire _1145;
    wire _1147;
    wire _1149;
    reg _6913;
    wire _6839;
    wire _6837;
    wire _6836;
    wire _6838;
    wire _6840;
    wire _6833;
    wire _6832;
    wire _6834;
    wire _6841;
    wire _6842;
    wire _6843;
    wire _6907;
    wire _254;
    reg x_o19;
    wire _6914;
    wire x_v19;
    wire _1150;
    wire _1133;
    wire _1131;
    wire _1129;
    wire _1127;
    wire _1125;
    wire _1123;
    wire _1121;
    wire _1120;
    wire _1122;
    wire _1124;
    wire _1126;
    wire _1128;
    wire _1130;
    wire _1132;
    wire _1134;
    wire _257;
    wire f_flag6;
    wire [4:0] _6956;
    wire [4:0] _6954;
    wire [4:0] _6957;
    wire [4:0] _6950;
    wire [4:0] _6951;
    wire _6946;
    wire _6940;
    wire _6941;
    wire _6929;
    wire _6928;
    wire _6930;
    wire _6919;
    wire _6924;
    wire _6931;
    wire _6916;
    wire _6915;
    wire _6917;
    wire _6918;
    wire _6933;
    wire _258;
    reg _6927;
    wire _6942;
    wire _6939;
    wire _6943;
    wire _6936;
    wire _6937;
    wire _6631;
    wire _6629;
    wire _6630;
    wire _6632;
    wire _6920;
    reg _6923;
    wire _6934;
    wire _6935;
    wire _6938;
    wire _6944;
    wire _259;
    wire _6947;
    wire _6945;
    wire _6948;
    wire [4:0] _6959;
    reg [4:0] _6962;
    wire [4:0] f_rx_rc;
    wire _5504;
    wire _5521;
    wire _262;
    wire _5522;
    wire _5507;
    wire _5505;
    wire _6969;
    wire _6965;
    wire _6963;
    wire _6964;
    wire _6966;
    wire _6970;
    wire f_rx_push;
    wire _5506;
    wire _5508;
    wire _6952;
    wire [4:0] _6958;
    wire [4:0] _6971;
    reg [4:0] _6974;
    wire [4:0] f_rx_used;
    wire _1114;
    wire _1119;
    wire _1100;
    reg [7:0] _7016;
    wire [2:0] _7004;
    wire _7006;
    wire _7001;
    wire _7002;
    wire _7003;
    wire _7007;
    wire [7:0] _7008;
    wire [7:0] _7009;
    wire [6:0] _6995;
    wire [7:0] _6996;
    wire [3:0] _6991;
    wire [7:0] _6992;
    wire [5:0] _6988;
    wire [7:0] _6989;
    wire [6:0] _6985;
    wire [7:0] _6986;
    wire [1:0] _2241;
    wire _2234;
    wire [1:0] _2242;
    reg [7:0] _6994;
    wire [7:0] _6997;
    wire _6983;
    wire _6982;
    wire _6981;
    wire _6980;
    wire _6979;
    wire _6978;
    wire _6977;
    wire _6976;
    wire [7:0] _6984;
    wire _6442;
    wire _6443;
    wire [1:0] _6444;
    wire [3:0] _6445;
    wire [7:0] _6446;
    wire [7:0] _6447;
    wire [7:0] _6441;
    wire [7:0] _6448;
    reg [7:0] _6998;
    wire [7:0] _6999;
    wire _6975;
    wire [7:0] _7010;
    wire [7:0] _265;
    reg [7:0] x_o11;
    wire [7:0] _7017;
    wire [7:0] f_tx_sr;
    wire [7:0] x_v11;
    wire _1099;
    wire _1098;
    reg _7037;
    wire f_tx_head_mark;
    wire [8:0] _7028;
    wire _7029;
    wire _1111;
    wire _1112;
    wire _7025;
    wire _7024;
    wire _7026;
    wire _7030;
    wire _7021;
    wire _7019;
    wire _7022;
    wire _7023;
    wire _7031;
    wire _267;
    reg x_o18;
    wire _7038;
    wire f_tx_last;
    wire x_v18;
    wire _1526;
    wire _1525;
    wire _1527;
    wire _1528;
    wire _1529;
    wire [3:0] _1523;
    reg _1530;
    wire _1531;
    wire [15:0] _1515;
    wire [15:0] _1514;
    wire [15:0] _1516;
    wire [14:0] _1511;
    wire _1513;
    wire [15:0] _1518;
    wire _1520;
    reg [16:0] _1506;
    wire [15:0] _1495;
    wire [15:0] _1494;
    wire [15:0] _1496;
    wire [14:0] _1490;
    wire [14:0] _1489;
    wire _1487;
    wire _1488;
    wire [14:0] _1491;
    wire _1493;
    wire [15:0] _1498;
    wire [16:0] _1499;
    wire [16:0] _1500;
    reg [16:0] _1503;
    wire [16:0] _1507;
    wire _1508;
    wire _1509;
    wire [15:0] _1481;
    wire [14:0] _1479;
    wire [15:0] _1480;
    wire _1478;
    wire [15:0] _1482;
    wire _1484;
    reg [16:0] _1474;
    wire [16:0] _1467;
    wire [15:0] _1419;
    wire [14:0] _1416;
    wire [14:0] _1415;
    wire _1413;
    wire _1414;
    wire [14:0] _1417;
    wire [15:0] _1418;
    wire _1410;
    wire _1409;
    wire _1407;
    wire _1408;
    wire _1411;
    wire [15:0] _1420;
    wire [16:0] _1421;
    wire [16:0] _1468;
    reg [16:0] _1471;
    wire [16:0] _1475;
    wire [16:0] _1405;
    wire _1476;
    wire _1477;
    wire _1485;
    wire _1510;
    reg [15:0] _7074;
    wire [15:0] _7065;
    wire _7058;
    wire [15:0] _7059;
    wire [15:0] _7055;
    wire _7051;
    wire _7052;
    wire _7053;
    wire [15:0] _7056;
    wire _7048;
    wire _7049;
    wire [15:0] _7060;
    wire _7046;
    wire _7047;
    wire [15:0] _7066;
    wire [15:0] _7068;
    wire [15:0] _269;
    reg [15:0] x_o8;
    wire [15:0] _7075;
    wire [15:0] x_v8;
    reg [15:0] _7298;
    reg [3:0] _1975;
    wire _1886;
    wire [3:0] _1888;
    wire _1883;
    wire [3:0] _1885;
    wire _1889;
    wire [3:0] _1890;
    wire _1878;
    wire [3:0] _1880;
    wire _1875;
    wire [3:0] _1877;
    wire _1881;
    wire [3:0] _1882;
    wire _1891;
    wire [3:0] _1892;
    wire _1868;
    wire [3:0] _1870;
    wire _1865;
    wire [3:0] _1867;
    wire _1871;
    wire [3:0] _1872;
    wire _1860;
    wire [3:0] _1862;
    wire [7:0] _1855;
    wire [7:0] _1854;
    wire _1852;
    wire _1853;
    wire [7:0] _1856;
    wire _1857;
    wire [3:0] _1859;
    wire _1863;
    wire [3:0] _1864;
    wire _1873;
    wire [3:0] _1874;
    wire _1893;
    wire [3:0] _1894;
    reg [3:0] _1972;
    wire [3:0] f_adjage3;
    reg [3:0] _1761;
    wire _1672;
    wire [3:0] _1674;
    wire _1669;
    wire [3:0] _1671;
    wire _1675;
    wire [3:0] _1676;
    wire _1664;
    wire [3:0] _1666;
    wire _1661;
    wire [3:0] _1663;
    wire _1667;
    wire [3:0] _1668;
    wire _1677;
    wire [3:0] _1678;
    wire _1654;
    wire [3:0] _1656;
    wire _1651;
    wire [3:0] _1653;
    wire _1657;
    wire [3:0] _1658;
    wire _1646;
    wire [3:0] _1648;
    wire [7:0] _1641;
    reg [127:0] _7092;
    wire [127:0] _7088;
    wire [127:0] _7085;
    wire [127:0] _7086;
    wire _7081;
    wire _7079;
    wire _7082;
    wire [127:0] _7083;
    wire _7078;
    wire [127:0] _7084;
    wire _7077;
    wire [127:0] _7087;
    wire _7076;
    wire [127:0] _7089;
    wire [127:0] _271;
    reg [127:0] x_o4;
    wire [127:0] _7093;
    wire [127:0] x_v4;
    wire [7:0] _1640;
    wire _1638;
    wire _1639;
    wire [7:0] _1642;
    wire _1643;
    wire [3:0] _1645;
    wire _1649;
    wire [3:0] _1650;
    wire _1659;
    wire [3:0] _1660;
    wire _1679;
    wire [3:0] _1680;
    reg [3:0] _1758;
    wire [3:0] f_adjage2;
    reg [3:0] _1547;
    wire _1458;
    wire [3:0] _1460;
    wire _1455;
    wire [3:0] _1457;
    wire _1461;
    wire [3:0] _1462;
    wire _1450;
    wire [3:0] _1452;
    wire _1447;
    wire [3:0] _1449;
    wire _1453;
    wire [3:0] _1454;
    wire _1463;
    wire [3:0] _1464;
    wire _1440;
    wire [3:0] _1442;
    wire _1437;
    wire [3:0] _1439;
    wire _1443;
    wire [3:0] _1444;
    wire _1432;
    wire [3:0] _1434;
    wire [7:0] _1427;
    reg [127:0] _7110;
    wire [127:0] _7106;
    wire [127:0] _7103;
    wire [127:0] _7104;
    wire _7099;
    wire _7097;
    wire _7100;
    wire [127:0] _7101;
    wire _7096;
    wire [127:0] _7102;
    wire _7095;
    wire [127:0] _7105;
    wire _7094;
    wire [127:0] _7107;
    wire [127:0] _273;
    reg [127:0] x_o5;
    wire [127:0] _7111;
    wire [127:0] x_v5;
    wire [7:0] _1426;
    wire _1424;
    wire _1425;
    wire [7:0] _1428;
    wire _1429;
    wire [3:0] _1431;
    wire _1435;
    wire [3:0] _1436;
    wire _1445;
    wire [3:0] _1446;
    wire _1465;
    wire [3:0] _1466;
    reg [3:0] _1544;
    wire [3:0] f_adjage1;
    reg [3:0] _1272;
    wire [3:0] _1024;
    wire [3:0] _1021;
    wire [3:0] _1018;
    reg [3:0] _7125;
    wire [3:0] _7117;
    wire _7114;
    wire [3:0] _7115;
    wire _7113;
    wire [3:0] _7118;
    wire _7112;
    wire [3:0] _7119;
    wire [3:0] _275;
    reg [3:0] x_o37;
    wire [3:0] _7126;
    wire [3:0] f_tage0;
    wire [3:0] x_v37;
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
    reg [3:0] _7140;
    wire [3:0] _7132;
    wire _7129;
    wire [3:0] _7130;
    wire _7128;
    wire [3:0] _7133;
    wire _7127;
    wire [3:0] _7134;
    wire [3:0] _277;
    reg [3:0] x_o36;
    wire [3:0] _7141;
    wire [3:0] f_tage1;
    wire [3:0] x_v36;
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
    wire [3:0] _962;
    wire [3:0] _959;
    wire [3:0] _956;
    reg [3:0] _7155;
    wire [3:0] _7147;
    wire _7144;
    wire [3:0] _7145;
    wire _7143;
    wire [3:0] _7148;
    wire _7142;
    wire [3:0] _7149;
    wire [3:0] _279;
    reg [3:0] x_o35;
    wire [3:0] _7156;
    wire [3:0] f_tage2;
    wire [3:0] x_v35;
    wire _951;
    wire _952;
    wire _949;
    wire _953;
    wire _954;
    wire [3:0] _957;
    wire _946;
    wire _947;
    wire _945;
    wire _948;
    wire [3:0] _960;
    wire _942;
    wire _941;
    wire _943;
    wire _944;
    wire [3:0] _963;
    wire _938;
    wire _939;
    wire [3:0] _964;
    wire _936;
    wire [3:0] _965;
    wire [3:0] _932;
    wire [3:0] _929;
    wire [3:0] _926;
    reg [3:0] _7170;
    wire [3:0] _7162;
    wire _7159;
    wire [3:0] _7160;
    wire _7158;
    wire [3:0] _7163;
    wire _7157;
    wire [3:0] _7164;
    wire [3:0] _281;
    reg [3:0] x_o34;
    wire [3:0] _7171;
    wire [3:0] f_tage3;
    wire [3:0] x_v34;
    wire _921;
    wire _922;
    wire _919;
    wire _923;
    wire _924;
    wire [3:0] _927;
    wire _916;
    wire _917;
    wire _915;
    wire _918;
    wire [3:0] _930;
    wire _912;
    wire _911;
    wire _913;
    wire _914;
    wire [3:0] _933;
    wire _908;
    wire _909;
    wire [3:0] _934;
    wire _906;
    wire [3:0] _935;
    wire _966;
    wire [3:0] _967;
    wire _1030;
    wire [3:0] _1031;
    wire [3:0] _898;
    wire [3:0] _895;
    wire [3:0] _892;
    reg [3:0] _7185;
    wire [3:0] _7177;
    wire _7174;
    wire [3:0] _7175;
    wire _7173;
    wire [3:0] _7178;
    wire _7172;
    wire [3:0] _7179;
    wire [3:0] _283;
    reg [3:0] x_o33;
    wire [3:0] _7186;
    wire [3:0] f_tage4;
    wire [3:0] x_v33;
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
    reg [3:0] _7200;
    wire [3:0] _7192;
    wire _7189;
    wire [3:0] _7190;
    wire _7188;
    wire [3:0] _7193;
    wire _7187;
    wire [3:0] _7194;
    wire [3:0] _285;
    reg [3:0] x_o32;
    wire [3:0] _7201;
    wire [3:0] f_tage5;
    wire [3:0] x_v32;
    wire _857;
    wire _858;
    wire _855;
    wire _859;
    wire _860;
    wire [3:0] _863;
    wire _852;
    wire _853;
    wire _851;
    wire _854;
    wire [3:0] _866;
    wire _848;
    wire _847;
    wire _849;
    wire _850;
    wire [3:0] _869;
    wire _844;
    wire _845;
    wire [3:0] _870;
    wire _842;
    wire [3:0] _871;
    wire _902;
    wire [3:0] _903;
    wire [3:0] _836;
    wire [3:0] _833;
    wire [3:0] _830;
    reg [3:0] _7215;
    wire [3:0] _7207;
    wire _7204;
    wire [3:0] _7205;
    wire _7203;
    wire [3:0] _7208;
    wire _7202;
    wire [3:0] _7209;
    wire [3:0] _287;
    reg [3:0] x_o31;
    wire [3:0] _7216;
    wire [3:0] f_tage6;
    wire [3:0] x_v31;
    wire _825;
    wire _826;
    wire _823;
    wire _827;
    wire _828;
    wire [3:0] _831;
    wire _820;
    wire _821;
    wire _819;
    wire _822;
    wire [3:0] _834;
    wire _816;
    wire _815;
    wire _817;
    wire _818;
    wire [3:0] _837;
    wire _812;
    wire _813;
    wire [3:0] _838;
    wire _810;
    wire [3:0] _839;
    wire [3:0] _806;
    wire [3:0] _803;
    wire [3:0] _800;
    reg [3:0] _7230;
    wire [3:0] _7222;
    wire _7219;
    wire [3:0] _7220;
    wire _7218;
    wire [3:0] _7223;
    wire _7217;
    wire [3:0] _7224;
    wire [3:0] _289;
    reg [3:0] x_o30;
    wire [3:0] _7231;
    wire [3:0] f_tage7;
    wire [3:0] x_v30;
    wire _786;
    wire _787;
    wire _784;
    wire _788;
    wire _798;
    wire [3:0] _801;
    wire _781;
    wire _782;
    wire _780;
    wire _783;
    wire [3:0] _804;
    wire _777;
    wire _776;
    wire _778;
    wire _779;
    wire [3:0] _807;
    wire _764;
    wire _765;
    wire [3:0] _808;
    wire [7:0] _760;
    reg [127:0] _7248;
    wire [127:0] _7244;
    wire [127:0] _7241;
    wire [127:0] _7242;
    reg [127:0] _741;
    wire [127:0] _742;
    wire _7237;
    wire _7235;
    wire _7238;
    wire [127:0] _7239;
    wire _7234;
    wire [127:0] _7240;
    wire _7233;
    wire [127:0] _7243;
    wire _7232;
    wire [127:0] _7245;
    wire [127:0] _291;
    reg [127:0] x_o6;
    wire [127:0] _7249;
    wire [127:0] x_v6;
    wire [7:0] _759;
    wire _757;
    wire _734;
    wire _758;
    wire [7:0] _761;
    wire _762;
    wire [3:0] _809;
    wire _840;
    wire [3:0] _841;
    wire _904;
    wire [3:0] _905;
    wire _1032;
    wire [3:0] _1033;
    reg [3:0] _1269;
    wire [3:0] f_adjage0;
    reg [3:0] _7062;
    wire [3:0] _7064;
    wire [15:0] _7289;
    wire _7285;
    wire [15:0] _7286;
    wire [15:0] _7282;
    wire _7278;
    wire _7279;
    wire [8:0] _795;
    wire _796;
    wire [5:0] _793;
    wire [5:0] _792;
    wire _794;
    reg [8:0] _7259;
    wire [8:0] _7250;
    wire [8:0] _7251;
    wire [8:0] _7253;
    wire [8:0] _293;
    reg [8:0] x_o21;
    wire [8:0] _7260;
    wire [8:0] x_v21;
    wire [2:0] _789;
    wire _791;
    reg f_tick;
    wire _7280;
    wire [15:0] _7283;
    reg [2:0] _7271;
    wire [2:0] _7262;
    wire [2:0] _7263;
    wire [2:0] _7265;
    wire [2:0] _295;
    reg [2:0] x_o48;
    wire [2:0] _7272;
    wire [2:0] f_ent_rst;
    wire [2:0] x_v48;
    wire _7275;
    wire [1:0] _771;
    wire _773;
    wire _774;
    wire _769;
    wire _298;
    wire _767;
    wire _770;
    wire f_pre_fix;
    wire _7276;
    wire [15:0] _7287;
    wire _7273;
    wire _7274;
    wire [15:0] _7290;
    wire [15:0] _7292;
    wire [15:0] _299;
    reg [15:0] x_o9;
    wire [15:0] _7299;
    wire [15:0] x_v9;
    wire [1:0] _1401;
    reg [15:0] _1402;
    wire _1404;
    wire _1521;
    wire [1:0] _712;
    wire [3:0] _713;
    wire [7:0] _714;
    reg [7:0] _7315;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7305;
    wire [7:0] _7306;
    wire [7:0] _7307;
    wire [7:0] f_watch;
    wire [7:0] _7302;
    wire [7:0] _7303;
    wire [7:0] _7308;
    wire _302;
    wire _7300;
    wire [7:0] _7309;
    reg [7:0] _7312;
    wire [7:0] _7316;
    wire [7:0] f_kept;
    wire [7:0] _715;
    reg [7:0] _708;
    reg [7:0] _705;
    wire [7:0] _709;
    wire [7:0] f_chg_now;
    reg [7:0] _9153;
    reg [5:0] _9133;
    wire [5:0] _305;
    wire [5:0] _307;
    wire [5:0] _9129;
    wire [5:0] _9126;
    reg [5:0] _7324;
    wire [5:0] _309;
    wire [5:0] _311;
    wire [5:0] _7317;
    wire [5:0] _7318;
    wire [5:0] _312;
    reg [5:0] x_o47;
    wire [5:0] _7325;
    wire [5:0] x_v47;
    wire [1:0] f_policy;
    wire _9123;
    wire [5:0] _9124;
    wire [5:0] _9125;
    wire [5:0] _9127;
    wire [5:0] _9116;
    wire [5:0] _9115;
    wire _5707;
    wire _5705;
    reg _7336;
    wire _7327;
    wire _7326;
    wire _7328;
    wire _7330;
    wire _314;
    reg x_o55;
    wire _7337;
    wire f_cmp_n;
    wire x_v55;
    wire f_cmp_n1;
    wire _5704;
    wire _5692;
    wire [6:0] _5686;
    wire _5685;
    wire [7:0] _5687;
    wire [7:0] _5684;
    wire [7:0] _5683;
    reg _7348;
    wire _5701;
    wire _5699;
    wire _5700;
    wire _5702;
    wire _5696;
    wire _5693;
    wire _5694;
    wire _5697;
    wire _5698;
    wire f_cmp_c1;
    wire _7339;
    wire _7338;
    wire _7340;
    wire _7342;
    wire _316;
    reg x_o54;
    wire _7349;
    wire f_cmp_c;
    wire x_v54;
    wire _5678;
    wire _5675;
    wire _5674;
    wire _5676;
    wire _5672;
    wire _5677;
    wire _5679;
    wire [8:0] _5680;
    wire _5662;
    wire _5660;
    wire _5663;
    wire [1:0] _5664;
    wire [3:0] _5665;
    wire [7:0] _5666;
    wire [7:0] _5657;
    wire [7:0] _5654;
    wire [7:0] _5653;
    wire [7:0] _5655;
    wire _5647;
    wire _5648;
    wire [1:0] _5649;
    wire [3:0] _5650;
    wire [7:0] _5651;
    wire [7:0] _5652;
    wire [2:0] _5646;
    reg [7:0] _5656;
    wire [7:0] f_cmp_b;
    wire [7:0] _5667;
    wire [8:0] _5668;
    wire [7:0] _5642;
    wire [7:0] _5641;
    wire _5639;
    wire _2525;
    wire _5638;
    wire _5640;
    wire [7:0] _5643;
    reg [7:0] _7378;
    wire [2:0] _7369;
    wire _7371;
    wire _7366;
    wire _7367;
    wire _7368;
    wire _7372;
    wire [7:0] _7373;
    wire [7:0] _7374;
    wire [7:0] _319;
    wire [7:0] _7361;
    wire [7:0] _321;
    wire _323;
    wire [7:0] _7362;
    wire [7:0] _7359;
    wire [1:0] _7356;
    wire [1:0] _7354;
    wire [1:0] _7353;
    wire [1:0] _7352;
    wire [1:0] _7351;
    reg [1:0] _7355;
    wire [1:0] _7357;
    reg [7:0] _7363;
    wire [7:0] _7364;
    wire _7350;
    wire [7:0] _7375;
    wire [7:0] _324;
    reg [7:0] x_o16;
    wire [7:0] _7379;
    wire [7:0] x_v16;
    wire _7386;
    wire _7388;
    wire _7390;
    wire _7392;
    wire _326;
    reg f_tb_ok;
    wire _5632;
    wire _5633;
    wire [1:0] _5634;
    wire [3:0] _5635;
    wire [7:0] _5636;
    wire _7753;
    wire _3514;
    wire _3515;
    wire _3453;
    wire _3448;
    wire _8962;
    wire _8963;
    wire _8964;
    wire [1:0] _8967;
    wire _8955;
    wire _8956;
    wire _8957;
    wire _8958;
    wire [1:0] _8960;
    wire [2:0] _8941;
    wire [2:0] _8938;
    wire _8934;
    wire _8932;
    wire _8933;
    wire _8935;
    wire [2:0] _8939;
    wire _8930;
    wire [2:0] _8942;
    wire _8943;
    wire [2:0] _8924;
    wire _8920;
    wire _8918;
    wire _8919;
    wire _8921;
    wire [2:0] _8925;
    wire _8916;
    wire [2:0] _8927;
    wire _8928;
    wire _8944;
    wire _8945;
    wire _8946;
    wire _8912;
    wire _8910;
    wire _8913;
    wire [15:0] _8905;
    wire _8906;
    wire _8903;
    wire _8907;
    wire _8901;
    wire _8899;
    wire _8900;
    wire _8902;
    wire _8908;
    wire _8914;
    wire _8947;
    wire [1:0] _8949;
    wire [1:0] _8951;
    wire [1:0] _8895;
    wire _8889;
    wire [1:0] _8891;
    wire [1:0] _8893;
    wire [1:0] _8896;
    wire [1:0] _8898;
    wire _2813;
    wire _2810;
    wire [13:0] _2801;
    wire [15:0] _2802;
    wire [14:0] _2798;
    wire [15:0] _2799;
    wire [15:0] _2803;
    wire [14:0] _2795;
    wire [15:0] _2796;
    wire _2793;
    wire [15:0] _2804;
    reg [15:0] _2807;
    wire _2808;
    wire _2792;
    wire _2809;
    wire _2811;
    wire _2814;
    wire _8881;
    wire _8879;
    wire _8877;
    wire _8878;
    wire _8880;
    wire _8882;
    wire _8875;
    wire _8876;
    wire _8883;
    wire _8884;
    wire _3697;
    wire _3698;
    wire [2:0] _328;
    wire [2:0] _8866;
    wire [2:0] _8867;
    wire [2:0] _8862;
    wire _8858;
    wire _8856;
    wire _8857;
    wire _8859;
    wire [2:0] _8863;
    wire _8854;
    wire [2:0] _8868;
    wire [2:0] _8869;
    wire [2:0] _8848;
    wire [2:0] _8849;
    wire [2:0] _8844;
    wire _8840;
    wire _8838;
    wire _8839;
    wire _8841;
    wire [2:0] _8845;
    wire _8836;
    wire [2:0] _8850;
    wire [2:0] _8851;
    wire _2551;
    wire _8833;
    wire _8826;
    wire _329;
    wire _2776;
    wire _2770;
    wire _2769;
    wire _2771;
    wire _2772;
    wire _2773;
    wire _2774;
    wire [4:0] _8624;
    wire [4:0] _8622;
    wire [4:0] _8625;
    wire _3798;
    wire _6339;
    wire _6336;
    wire _331;
    wire _6337;
    wire _8618;
    wire _3838;
    wire _3837;
    wire _3839;
    wire _3840;
    wire _3841;
    wire _3833;
    wire _3832;
    wire _3834;
    wire _3835;
    wire _3836;
    wire _3842;
    wire _3829;
    wire _3830;
    wire _3239;
    wire [2:0] _3233;
    wire _3228;
    wire g_tx_bit;
    wire _3229;
    wire _3230;
    wire _3231;
    wire [2:0] _3234;
    wire _3236;
    wire _3237;
    wire _3217;
    wire _3216;
    wire _3218;
    wire _3238;
    wire _3240;
    reg _3243;
    wire _3203;
    wire _3204;
    wire _3194;
    wire [5:0] _3188;
    wire _3189;
    wire _3190;
    wire [9:0] _3185;
    wire [9:0] _3184;
    wire _3186;
    wire _3187;
    wire _3191;
    wire _3181;
    wire _8606;
    wire _8607;
    wire _8608;
    wire [1:0] _8611;
    wire _8599;
    wire _8600;
    wire _8601;
    wire _8602;
    wire [1:0] _8604;
    wire [2:0] _8585;
    wire [2:0] _8582;
    wire _8578;
    wire _8576;
    wire _8577;
    wire _8579;
    wire [2:0] _8583;
    wire _8574;
    wire [2:0] _8586;
    wire _8587;
    wire [2:0] _8568;
    wire _8564;
    wire _8562;
    wire _8563;
    wire _8565;
    wire [2:0] _8569;
    wire _8560;
    wire [2:0] _8571;
    wire _8572;
    wire _8588;
    wire _8589;
    wire _8590;
    wire _8556;
    wire _8554;
    wire _8557;
    wire [15:0] _8549;
    wire _8550;
    wire _8547;
    wire _8551;
    wire _8545;
    wire _8543;
    wire _8544;
    wire _8546;
    wire _8552;
    wire _8558;
    wire _8591;
    wire [1:0] _8593;
    wire [1:0] _8595;
    wire [1:0] _8539;
    wire _8533;
    wire [1:0] _8535;
    wire [1:0] _8537;
    wire [1:0] _8540;
    wire _7426;
    wire _7427;
    wire _332;
    reg _7395;
    wire _7439;
    wire _7437;
    wire _7438;
    reg _7440;
    wire _7441;
    wire _7442;
    wire _7434;
    wire _7431;
    wire _7428;
    wire _7429;
    wire _7432;
    wire _7433;
    wire _7435;
    wire _7443;
    wire _7445;
    wire _7447;
    wire _7449;
    wire _7451;
    wire _333;
    reg f_lane1_out;
    wire _3735;
    wire _3736;
    wire _3171;
    wire _3168;
    wire [13:0] _3159;
    wire [15:0] _3160;
    wire [14:0] _3156;
    wire [15:0] _3157;
    wire [15:0] _3161;
    wire [14:0] _3153;
    wire [15:0] _3154;
    wire _3151;
    wire [15:0] _3162;
    reg [15:0] _3165;
    wire _3166;
    wire _3150;
    wire _3167;
    wire _3169;
    wire _3172;
    wire _8525;
    wire _8523;
    wire _8521;
    wire _8522;
    wire _8524;
    wire _8526;
    wire _8519;
    wire _8520;
    wire _8527;
    wire _8528;
    wire _3769;
    wire _3770;
    wire [2:0] _335;
    wire [2:0] _8510;
    wire [2:0] _8511;
    wire [2:0] _8506;
    wire _8502;
    wire _8500;
    wire _8501;
    wire _8503;
    wire [2:0] _8507;
    wire _8498;
    wire [2:0] _8512;
    wire [2:0] _8513;
    wire [2:0] _8492;
    wire [2:0] _8493;
    wire [2:0] _8488;
    wire _7454;
    wire _7452;
    wire _7453;
    wire _7455;
    wire _7457;
    wire _336;
    reg g_last;
    wire _3767;
    wire _3764;
    wire _3768;
    wire _7422;
    wire _7421;
    wire _7420;
    wire _7419;
    wire _7418;
    wire _7417;
    wire _7416;
    wire _7412;
    wire _7411;
    wire _7410;
    wire _7409;
    wire _7408;
    wire _7407;
    wire _7406;
    wire _7405;
    wire [7:0] _7413;
    wire [7:0] _7414;
    wire _7415;
    reg _7423;
    wire _338;
    wire [31:0] _340;
    wire [30:0] _7493;
    wire [31:0] _7495;
    wire _7486;
    wire _7487;
    wire [31:0] _7489;
    wire [30:0] _7483;
    wire [31:0] _7485;
    wire [31:0] _7490;
    wire [5:0] _7479;
    wire _7480;
    wire _7481;
    wire [9:0] _7474;
    wire _7476;
    wire _7477;
    wire _7473;
    wire _7478;
    wire _7482;
    wire [31:0] _7491;
    wire [31:0] _7492;
    wire [31:0] _7496;
    wire [31:0] _7497;
    wire [31:0] _7498;
    wire [31:0] _342;
    wire _7464;
    wire _7465;
    wire [31:0] _7467;
    wire [30:0] _7461;
    wire [31:0] _7463;
    wire [31:0] _7468;
    wire [30:0] _7458;
    wire [31:0] _7460;
    wire [31:0] _7469;
    wire [31:0] _7470;
    wire [31:0] _7471;
    wire [31:0] _7472;
    wire [31:0] _7499;
    wire [31:0] _7500;
    wire [31:0] _7502;
    wire [31:0] _343;
    reg [31:0] g_crc;
    wire _6709;
    wire _6710;
    wire _7424;
    wire _7425;
    wire _8484;
    wire _8482;
    wire _8483;
    wire _8485;
    wire [2:0] _8489;
    wire _8480;
    wire [2:0] _8494;
    wire [2:0] _8495;
    wire _3090;
    wire _3089;
    wire _3088;
    wire _3087;
    wire _3086;
    wire _3085;
    wire _3084;
    wire _6019;
    wire _6012;
    wire _7503;
    wire _6005;
    wire _6006;
    wire _6007;
    wire _7505;
    wire _344;
    reg g_ck_slot;
    wire _6010;
    wire _346;
    wire _6008;
    wire _6009;
    wire _6011;
    wire _6013;
    wire _6017;
    wire _6018;
    wire f_strobe1;
    wire _6041;
    wire _6034;
    wire _8134;
    wire _7539;
    wire _7540;
    wire _347;
    reg _7508;
    wire _8121;
    wire _8119;
    wire _8120;
    wire _7543;
    wire _7541;
    wire _7542;
    wire _7544;
    wire _7546;
    wire _348;
    reg g_last_0;
    wire _3695;
    wire _3692;
    wire _3696;
    wire _7535;
    wire _7534;
    wire _7533;
    wire _7532;
    wire _7531;
    wire _7530;
    wire _7529;
    wire _7525;
    wire _7524;
    wire _7523;
    wire _7522;
    wire _7521;
    wire _7520;
    wire _7519;
    wire _7578;
    wire _7580;
    wire _7582;
    wire _349;
    reg _3452;
    wire [7:0] _7586;
    wire [7:0] _350;
    reg [7:0] _7585;
    wire [7:0] _351;
    wire _6435;
    wire _6436;
    reg [8:0] _6437;
    wire _6429;
    wire _6430;
    reg [8:0] _6431;
    wire _6423;
    wire _6424;
    reg [8:0] _6425;
    wire _6417;
    wire _6418;
    reg [8:0] _6419;
    wire _6411;
    wire _6412;
    reg [8:0] _6413;
    wire _6405;
    wire _6406;
    reg [8:0] _6407;
    wire _6399;
    wire _6400;
    reg [8:0] _6401;
    wire _6393;
    wire _6394;
    reg [8:0] _6395;
    wire _6387;
    wire _6388;
    reg [8:0] _6389;
    wire _6381;
    wire _6382;
    reg [8:0] _6383;
    wire _6375;
    wire _6376;
    reg [8:0] _6377;
    wire _6369;
    wire _6370;
    reg [8:0] _6371;
    wire _6363;
    wire _6364;
    reg [8:0] _6365;
    wire _6357;
    wire _6358;
    reg [8:0] _6359;
    wire _6351;
    wire _6352;
    reg [8:0] _6353;
    wire [3:0] _7588;
    wire [3:0] _7589;
    wire [3:0] _352;
    reg [3:0] _6343;
    wire _6345;
    wire _6346;
    wire _7596;
    wire [7:0] _7597;
    wire [7:0] _7595;
    wire [7:0] _7598;
    wire [7:0] _353;
    reg [7:0] _7594;
    wire [6:0] _7964;
    wire [7:0] _7965;
    wire [6:0] _7962;
    wire [7:0] _7963;
    wire _355;
    wire [7:0] _7966;
    wire [7:0] _7967;
    wire [7:0] _7968;
    wire [7:0] _7969;
    wire [7:0] _7970;
    wire [7:0] _3623;
    wire [7:0] _3622;
    wire [7:0] _3621;
    wire [7:0] _3620;
    wire [7:0] _3619;
    wire [7:0] _3618;
    wire [7:0] _3617;
    wire [7:0] _3616;
    wire [7:0] _3615;
    wire [7:0] _3614;
    wire [7:0] _3613;
    wire [7:0] _3612;
    wire [7:0] _3611;
    wire [7:0] _3610;
    wire [7:0] _3609;
    wire _7875;
    wire _7876;
    wire [7:0] _7874;
    reg [7:0] _7877[0:255];
    wire [7:0] _7878;
    reg [7:0] _7881;
    wire _7867;
    wire _7868;
    wire [7:0] _7866;
    reg [7:0] _7869[0:255];
    wire [7:0] _7870;
    reg [7:0] _7873;
    wire _7859;
    wire _7860;
    wire [7:0] _7858;
    reg [7:0] _7861[0:255];
    wire [7:0] _7862;
    reg [7:0] _7865;
    wire _7851;
    wire _7852;
    wire [7:0] _7850;
    reg [7:0] _7853[0:255];
    wire [7:0] _7854;
    reg [7:0] _7857;
    wire _7843;
    wire _7844;
    wire [7:0] _7842;
    reg [7:0] _7845[0:255];
    wire [7:0] _7846;
    reg [7:0] _7849;
    wire _7835;
    wire _7836;
    wire [7:0] _7834;
    reg [7:0] _7837[0:255];
    wire [7:0] _7838;
    reg [7:0] _7841;
    wire _7827;
    wire _7828;
    wire [7:0] _7826;
    reg [7:0] _7829[0:255];
    wire [7:0] _7830;
    reg [7:0] _7833;
    wire _7819;
    wire _7820;
    wire [7:0] _7818;
    reg [7:0] _7821[0:255];
    wire [7:0] _7822;
    reg [7:0] _7825;
    wire _7811;
    wire _7812;
    wire [7:0] _7810;
    reg [7:0] _7813[0:255];
    wire [7:0] _7814;
    reg [7:0] _7817;
    wire _7803;
    wire _7804;
    wire [7:0] _7802;
    reg [7:0] _7805[0:255];
    wire [7:0] _7806;
    reg [7:0] _7809;
    wire _7795;
    wire _7796;
    wire [7:0] _7794;
    reg [7:0] _7797[0:255];
    wire [7:0] _7798;
    reg [7:0] _7801;
    wire _7787;
    wire _7788;
    wire [7:0] _7786;
    reg [7:0] _7789[0:255];
    wire [7:0] _7790;
    reg [7:0] _7793;
    wire _7779;
    wire _7780;
    wire [7:0] _7778;
    reg [7:0] _7781[0:255];
    wire [7:0] _7782;
    reg [7:0] _7785;
    wire _7771;
    wire _7772;
    wire [7:0] _7770;
    reg [7:0] _7773[0:255];
    wire [7:0] _7774;
    reg [7:0] _7777;
    wire _7763;
    wire _7764;
    wire [7:0] _7762;
    reg [7:0] _7765[0:255];
    wire [7:0] _7766;
    reg [7:0] _7769;
    wire _7758;
    wire _7752;
    wire _7756;
    wire _7757;
    wire _7759;
    wire _7751;
    wire _7760;
    wire _7743;
    wire _7742;
    wire _7741;
    wire _7740;
    wire _7739;
    wire _7738;
    wire _7737;
    wire _7735;
    wire _7736;
    wire _7733;
    wire _7734;
    wire _7731;
    wire _7732;
    wire _7729;
    wire _7730;
    wire _7726;
    wire _7727;
    wire _7728;
    wire _7723;
    wire _7724;
    wire _7725;
    wire _7719;
    wire _7720;
    wire _7721;
    wire _7722;
    wire _7715;
    wire _7716;
    wire _7717;
    wire _7718;
    wire _7711;
    wire _7710;
    wire _7712;
    wire _7709;
    wire _7713;
    wire [3:0] _7706;
    wire [3:0] _7705;
    wire [3:0] _7707;
    wire _7708;
    wire _7714;
    wire [15:0] _7744;
    wire _7745;
    wire _7702;
    wire _7688;
    wire _7687;
    wire _7689;
    wire _7690;
    wire _7703;
    wire _7704;
    wire _7746;
    wire [7:0] _357;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _7602;
    wire [7:0] _359;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _7606;
    wire [7:0] _361;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _7610;
    wire [7:0] _362;
    reg [7:0] f_tb_w;
    wire [7:0] _364;
    wire [7:0] _7618;
    wire [7:0] _365;
    reg [7:0] _7617;
    wire [7:0] _7678;
    wire [7:0] _7679;
    wire [7:0] _7680;
    wire [7:0] _7681;
    wire [15:0] _7682;
    wire [31:0] _7683;
    wire [63:0] _7684;
    wire [127:0] _7685;
    wire [7:0] _7686;
    reg [7:0] _7747[0:255];
    wire _7675;
    wire [6:0] _2456;
    wire _7623;
    wire _7621;
    wire _7624;
    wire [6:0] _7626;
    wire _7619;
    wire [6:0] _7627;
    wire [6:0] _366;
    reg [6:0] _2458;
    wire _7632;
    wire _7630;
    wire _7633;
    wire [6:0] _7635;
    wire _7628;
    wire [6:0] _7636;
    wire [6:0] _367;
    reg [6:0] _2442;
    wire [6:0] _3937;
    wire [6:0] _3938;
    wire [6:0] _369;
    wire _7637;
    wire [6:0] _7638;
    wire [6:0] _370;
    reg [6:0] _2465;
    wire [6:0] _3935;
    wire [6:0] _3933;
    wire [6:0] _3936;
    wire _7673;
    wire [6:0] _7674;
    wire [7:0] _7676;
    wire [12:0] _7641;
    wire [12:0] _7642;
    wire [12:0] _7640;
    wire [12:0] _7643;
    wire [12:0] _371;
    reg [12:0] f_sw_cnt;
    wire [7:0] _7671;
    wire [11:0] _373;
    wire [7:0] _7669;
    wire [7:0] _7668;
    wire [7:0] _7670;
    wire [7:0] _7672;
    wire [7:0] _7677;
    wire [7:0] _7748;
    reg [7:0] _7761;
    wire [127:0] _7882;
    wire [127:0] _374;
    wire [7:0] _3608;
    wire [11:0] _7665;
    wire [11:0] _7883;
    wire [11:0] _7884;
    wire [11:0] _375;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _7666;
    wire [11:0] _7659;
    wire [11:0] _7885;
    wire [11:0] _7886;
    wire [11:0] _376;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _7660;
    wire [11:0] _7887;
    wire [11:0] _377;
    reg [11:0] f_tb_wa;
    wire [11:0] _7654;
    wire _7613;
    wire [11:0] _379;
    wire [12:0] _4453;
    wire _4454;
    wire _4455;
    wire _381;
    wire _7888;
    wire _382;
    reg _7701;
    wire _7889;
    wire _7890;
    wire _383;
    reg _3601;
    wire _7693;
    wire _7691;
    wire _7692;
    wire _7694;
    wire f_pkt_gh;
    wire _7897;
    wire _7899;
    wire _7901;
    wire _384;
    reg f_pkt_host_v;
    wire _7902;
    wire _385;
    wire _4456;
    wire _4457;
    wire _7611;
    wire _387;
    wire _7612;
    wire _7614;
    wire [11:0] _7903;
    wire [11:0] _388;
    reg [11:0] _7650;
    wire _7924;
    wire _7926;
    wire _7928;
    wire _7911;
    wire _7913;
    wire _7915;
    wire _389;
    reg f_tb_moved;
    wire _7908;
    wire _7920;
    wire f_cmp_fire;
    wire _7904;
    wire f_cmp_ask;
    wire _7930;
    wire _7932;
    wire _7933;
    wire _391;
    reg f_tb_rv;
    wire _7948;
    wire f_tb_wr;
    wire _3411;
    wire _3518;
    wire _3395;
    wire _3396;
    wire _3392;
    wire _3393;
    wire _3389;
    wire _3390;
    wire _3386;
    wire _3387;
    wire _3383;
    wire _3384;
    wire _3380;
    wire _3381;
    wire [3:0] _393;
    wire _3377;
    wire _3378;
    wire [10:0] _3398;
    wire [10:0] _3374;
    wire [2:0] _7942;
    wire [10:0] _7943;
    wire [2:0] _7936;
    wire [10:0] _7937;
    wire [10:0] _7934;
    wire [10:0] _7935;
    wire [10:0] _7938;
    wire [10:0] _7940;
    wire [10:0] _7941;
    wire [10:0] _7944;
    wire [10:0] _7946;
    wire [10:0] _394;
    reg [10:0] f_tb_ptr;
    wire [10:0] _3399;
    wire [11:0] _3400;
    wire [7:0] _396;
    wire [11:0] _3372;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3402;
    wire _3405;
    wire _3406;
    wire _398;
    wire _3369;
    wire _3368;
    wire _3370;
    wire _3407;
    wire f_tb_acc;
    wire _7950;
    wire _7952;
    wire _399;
    reg f_tb_wv;
    wire _7647;
    wire [11:0] _7655;
    wire [11:0] _7661;
    wire [11:0] _7667;
    wire [3:0] _7953;
    wire [3:0] _400;
    reg [3:0] _3607;
    reg [7:0] _3624;
    wire [7:0] _7957;
    wire [7:0] _401;
    reg [7:0] _7956;
    wire [7:0] _402;
    wire _7399;
    wire _7400;
    wire [7:0] _7401;
    wire [7:0] _7403;
    wire [7:0] _7404;
    wire [7:0] _7958;
    wire [7:0] _7959;
    wire [7:0] _7960;
    wire [7:0] _7961;
    wire [7:0] _7971;
    wire [7:0] _403;
    reg [7:0] g_byte;
    wire [7:0] _8042;
    wire [7:0] _7979;
    wire [7:0] _7977;
    wire [7:0] _7980;
    wire [7:0] _7981;
    wire [7:0] _404;
    reg [7:0] _7976;
    wire _6319;
    wire [7:0] _6321;
    wire _6317;
    wire [7:0] _6318;
    wire [7:0] _6322;
    wire [1:0] _6312;
    wire [7:0] _6314;
    wire [1:0] _6310;
    wire [7:0] _6311;
    wire [7:0] _6315;
    wire [2:0] _6305;
    wire [7:0] _6307;
    wire [2:0] _6303;
    wire [7:0] _6304;
    wire [7:0] _6308;
    wire [3:0] _6298;
    wire [7:0] _6300;
    wire [3:0] _6296;
    wire [7:0] _6297;
    wire [7:0] _6301;
    wire [4:0] _6291;
    wire [7:0] _6293;
    wire [4:0] _6289;
    wire [7:0] _6290;
    wire [7:0] _6294;
    wire [5:0] _6284;
    wire [7:0] _6286;
    wire [5:0] _6282;
    wire [7:0] _6283;
    wire [7:0] _6287;
    wire [6:0] _6277;
    wire [7:0] _6279;
    wire [6:0] _6275;
    wire [7:0] _6276;
    wire [7:0] _6280;
    reg _7996;
    wire _7985;
    wire _7987;
    wire _7983;
    wire _7989;
    wire _7990;
    wire _405;
    reg x_o15;
    wire _7997;
    wire f_rx_msb;
    wire x_v15;
    wire [7:0] _6273;
    wire [2:0] _6271;
    wire [2:0] _6272;
    reg [7:0] _6323;
    wire [7:0] _6324;
    reg [7:0] f_eng_d;
    wire _7978;
    wire _8037;
    wire _7972;
    wire _7973;
    wire _8035;
    reg [3:0] _8024;
    wire [3:0] _8013;
    wire [4:0] _8009;
    wire [4:0] _8008;
    wire [4:0] _8007;
    reg [4:0] _8010;
    wire [4:0] _8005;
    wire [4:0] _8011;
    wire _8012;
    wire [3:0] _8015;
    wire _8001;
    wire [3:0] _8003;
    wire _7999;
    wire [3:0] _8016;
    wire _7998;
    wire [3:0] _8017;
    wire [3:0] _8018;
    wire [3:0] _407;
    reg [3:0] x_o14;
    wire [3:0] _8025;
    wire [3:0] f_rx_n;
    wire [3:0] x_v14;
    wire _2329;
    wire _2330;
    wire _2325;
    wire _2324;
    wire f_partial;
    wire _2327;
    wire _2331;
    wire _2322;
    wire _2314;
    wire _2315;
    wire _2323;
    wire _2332;
    wire _3880;
    reg f_eng_push;
    wire _3889;
    wire _3886;
    wire _3887;
    wire _3885;
    wire _3888;
    wire _3890;
    wire _8038;
    wire _1115;
    wire _1116;
    wire _1117;
    wire _1118;
    reg _8032;
    wire _410;
    reg _8028;
    wire _411;
    wire _8029;
    wire _8033;
    wire _412;
    wire _8040;
    wire _413;
    reg f_eng_wait;
    wire [7:0] _8041;
    wire [7:0] _8043;
    wire [7:0] _8044;
    wire [7:0] _414;
    wire [7:0] _415;
    wire [8:0] _6332;
    wire [7:0] _417;
    wire _419;
    wire [8:0] _6331;
    wire [8:0] _6333;
    reg [8:0] _6347;
    wire [3:0] _8049;
    wire _8046;
    wire _4394;
    wire _4395;
    wire _4396;
    wire _4397;
    wire _4387;
    wire _4388;
    wire _4389;
    wire _4390;
    wire _4398;
    wire _1103;
    wire _1108;
    wire _1109;
    wire _1110;
    wire _4371;
    wire _2287;
    wire [1:0] _2282;
    wire [1:0] f_a_tx_op;
    wire _2285;
    wire _2288;
    wire _4370;
    wire _4372;
    wire _4373;
    wire _8045;
    wire _420;
    wire _8047;
    wire [3:0] _8050;
    wire [3:0] _421;
    reg [3:0] _6330;
    reg [8:0] _6438;
    wire [7:0] _6439;
    wire _7512;
    wire _7513;
    wire [7:0] _7514;
    wire [7:0] _7516;
    wire [6:0] _8057;
    wire [7:0] _8058;
    wire [6:0] _8055;
    wire [7:0] _8056;
    wire [7:0] _8059;
    wire [7:0] _8060;
    wire [7:0] _8061;
    wire [7:0] _8062;
    wire [7:0] _8063;
    wire [7:0] _8051;
    wire [7:0] _8052;
    wire [7:0] _8053;
    wire [7:0] _8054;
    wire [7:0] _8064;
    wire [7:0] _422;
    reg [7:0] g_byte_0;
    wire [7:0] _7517;
    wire _7518;
    wire [7:0] _7526;
    wire _424;
    wire [7:0] _7527;
    wire _7528;
    reg _7536;
    wire _426;
    wire [31:0] _428;
    wire [30:0] _8100;
    wire [31:0] _8102;
    wire _8093;
    wire _8094;
    wire [31:0] _8096;
    wire [30:0] _8090;
    wire [31:0] _8092;
    wire [31:0] _8097;
    wire [5:0] _8086;
    wire _8087;
    wire _8088;
    wire [9:0] _8081;
    wire _8083;
    wire _8084;
    wire _8080;
    wire _8085;
    wire _8089;
    wire [31:0] _8098;
    wire [31:0] _8099;
    wire [31:0] _8103;
    wire [31:0] _8104;
    wire [31:0] _8105;
    wire [31:0] _430;
    wire _8071;
    wire _8072;
    wire [31:0] _8074;
    wire [30:0] _8068;
    wire [31:0] _8070;
    wire [31:0] _8075;
    wire [30:0] _8065;
    wire [31:0] _8067;
    wire [31:0] _8076;
    wire [31:0] _8077;
    wire [31:0] _8078;
    wire [31:0] _8079;
    wire [31:0] _8106;
    wire [31:0] _8107;
    wire [31:0] _8109;
    wire [31:0] _431;
    reg [31:0] g_crc_0;
    wire _6791;
    wire _6792;
    wire _7537;
    wire _7538;
    reg _8122;
    wire _8123;
    wire _8124;
    wire _2732;
    wire _2731;
    wire _2730;
    wire _2729;
    wire _2728;
    wire _2727;
    wire _2726;
    wire _2725;
    wire [2:0] _433;
    reg f_samp0;
    wire _2719;
    wire _2720;
    reg _2716;
    wire _2717;
    wire _2709;
    wire _2708;
    wire _2707;
    wire _2706;
    wire _2705;
    wire _2704;
    wire _2703;
    wire _2702;
    wire [2:0] _435;
    reg _2710;
    reg _2713;
    wire _2718;
    wire _437;
    wire _2721;
    wire _2734;
    wire _2698;
    wire _2695;
    wire _2688;
    wire _2696;
    wire _2699;
    wire _2700;
    wire _2582;
    wire _2701;
    wire _2735;
    wire _8116;
    wire _8113;
    wire _8110;
    wire _8111;
    wire _8114;
    wire _8115;
    wire _8117;
    wire _8125;
    wire _8127;
    wire _8129;
    wire _8131;
    wire _8133;
    wire _438;
    reg f_lane0_out;
    wire _3663;
    wire _3664;
    wire _3657;
    wire _3658;
    wire _3654;
    wire _440;
    wire _3651;
    wire _3652;
    wire _3653;
    wire _3655;
    wire _3659;
    wire _3660;
    wire _3665;
    wire _6027;
    wire _6028;
    wire _6029;
    wire _8136;
    wire _441;
    reg g_ck_slot_0;
    wire _6032;
    wire _443;
    wire _6030;
    wire _6031;
    wire _6033;
    wire _6035;
    wire _6039;
    wire _6040;
    wire f_strobe0;
    wire _8137;
    wire _444;
    wire [6:0] _8191;
    wire [7:0] _8192;
    wire _8185;
    wire _8180;
    wire _8181;
    wire _8182;
    wire _8183;
    wire _8186;
    wire _8187;
    wire _8188;
    wire _8176;
    wire _8171;
    wire _8172;
    wire _8173;
    wire _8174;
    wire _8177;
    wire _8178;
    wire _8179;
    wire _8189;
    wire _8162;
    wire _8163;
    wire _8164;
    wire _8165;
    wire _8166;
    wire _8167;
    wire _8168;
    wire _8159;
    wire _8154;
    wire _8155;
    wire _8156;
    wire _8157;
    wire _8160;
    wire _8161;
    wire _8169;
    wire _8146;
    wire _8147;
    wire _8148;
    wire _8149;
    wire _8150;
    wire _8151;
    wire _8152;
    wire _8143;
    wire _8138;
    wire _8139;
    wire _8140;
    wire _8141;
    wire _8144;
    wire _8145;
    wire _8153;
    wire _8170;
    wire _8190;
    wire _445;
    wire [7:0] _8194;
    wire [7:0] _446;
    reg [7:0] f_strobes;
    wire _3083;
    wire [2:0] _448;
    reg f_samp1;
    wire _3080;
    wire _3081;
    reg _3077;
    wire _3078;
    wire _3070;
    wire _3069;
    wire _3068;
    wire _3067;
    wire _3066;
    wire _3065;
    wire _3064;
    wire _3063;
    wire [2:0] _450;
    reg _3071;
    reg _3074;
    wire _3079;
    wire _452;
    wire _3082;
    wire _3092;
    wire _3059;
    wire _3056;
    wire _3049;
    wire _3057;
    wire _3060;
    wire _3061;
    wire _2946;
    wire _3062;
    wire _3093;
    wire _2915;
    wire _8477;
    wire _3505;
    wire _3506;
    wire [12:0] _3500;
    wire [11:0] _454;
    wire [12:0] _3499;
    wire [12:0] f_pkt_addr1;
    wire _3502;
    wire _3503;
    wire [11:0] _456;
    wire [11:0] _8212;
    wire [11:0] _8213;
    wire [11:0] _8210;
    wire _8208;
    wire [11:0] _8211;
    wire _3509;
    wire _3513;
    wire f_pkt_wr1;
    wire _8196;
    wire _8198;
    wire _8200;
    wire _457;
    reg f_pkt_wv1;
    wire _4512;
    wire _4519;
    wire _4510;
    wire f_pkt_push1;
    wire _4520;
    wire f_pkt_acc1;
    wire [11:0] _8214;
    wire [11:0] _8216;
    wire [11:0] _458;
    reg [11:0] _3497;
    wire _3498;
    wire _3504;
    wire _3507;
    wire _3493;
    wire _3488;
    wire _3483;
    wire _8242;
    wire _8244;
    wire _459;
    reg _3481;
    wire _3477;
    wire _3478;
    wire _3482;
    wire _3484;
    wire _3489;
    wire _3494;
    wire f_pkt_tx_req1;
    wire _4516;
    wire _8264;
    wire [7:0] _2447;
    wire _8249;
    wire [7:0] _461;
    wire _8247;
    wire _8250;
    wire [7:0] _8252;
    wire _8245;
    wire [7:0] _8253;
    wire [7:0] _462;
    reg [7:0] _2449;
    wire [12:0] _3404;
    wire _3465;
    wire _3466;
    wire [12:0] _3460;
    wire [11:0] _464;
    wire [12:0] _3459;
    wire [12:0] f_pkt_addr0;
    wire _3462;
    wire _3463;
    wire [11:0] _466;
    wire [11:0] _8259;
    wire [11:0] _8256;
    wire _8254;
    wire [11:0] _8257;
    wire [11:0] _8260;
    wire [11:0] _8262;
    wire [11:0] _467;
    reg [11:0] _3457;
    wire _3458;
    wire _3464;
    wire _3467;
    wire _4527;
    wire f_pkt_g0;
    wire f_pkt_wr0;
    wire _4526;
    wire _4530;
    wire _4524;
    wire f_pkt_push0;
    wire _4531;
    wire f_pkt_acc0;
    wire _8266;
    wire _469;
    wire _471;
    wire _473;
    wire _7892;
    wire _7893;
    wire _7894;
    wire _475;
    wire _7891;
    wire f_spec_we;
    wire _8268;
    wire _476;
    reg f_pkt_wv0;
    wire _3469;
    wire _3473;
    wire _4513;
    wire _4514;
    wire _4515;
    wire f_pkt_g1;
    wire _8269;
    wire _8271;
    wire _8273;
    wire _477;
    reg _3492;
    wire _8470;
    wire _478;
    wire _3134;
    wire _3128;
    wire _3127;
    wire _3129;
    wire _3130;
    wire _3131;
    wire _3132;
    wire _3133;
    wire _3125;
    wire _3126;
    wire _3135;
    wire _4392;
    wire [2:0] _8281;
    wire [2:0] _8282;
    wire [2:0] _8283;
    wire [2:0] _8284;
    wire [2:0] _8285;
    wire [2:0] _8275;
    wire [2:0] _8276;
    wire [2:0] _8277;
    wire [2:0] _8278;
    wire [2:0] _8279;
    wire [2:0] _8286;
    wire [2:0] _8288;
    wire [2:0] _479;
    reg [2:0] g_bitpos;
    wire _3122;
    wire [7:0] _8304;
    wire [7:0] _8305;
    wire [7:0] _480;
    reg [7:0] g_lim;
    wire [15:0] _3114;
    wire [15:0] _482;
    wire [3:0] _8296;
    wire [3:0] _484;
    wire _8297;
    wire [3:0] _8298;
    wire [7:0] _8300;
    wire [5:0] _486;
    wire [7:0] _8294;
    wire [7:0] _8301;
    wire [15:0] _8302;
    wire _8303;
    wire _8326;
    wire [5:0] _488;
    wire [5:0] _8312;
    wire _8313;
    wire [9:0] _8308;
    wire _8310;
    wire _8306;
    wire _490;
    wire _8307;
    wire _8311;
    wire _8314;
    wire _8316;
    wire _8317;
    wire _8318;
    wire _8319;
    wire _8320;
    wire _8322;
    wire _8324;
    wire _491;
    reg g_len_cap;
    wire _8327;
    wire _8329;
    wire _492;
    reg g_len_known;
    wire [15:0] _3115;
    wire [15:0] _8459;
    wire [15:0] _8460;
    wire [15:0] _8461;
    wire [15:0] _8462;
    wire [15:0] _8453;
    wire [15:0] _8454;
    wire [15:0] _8455;
    wire [5:0] _494;
    wire [5:0] _8444;
    wire _6703;
    wire _496;
    wire _8428;
    wire [15:0] _498;
    wire [15:0] _500;
    wire _8331;
    wire _8332;
    wire _8333;
    wire _8335;
    wire _501;
    reg g_prev;
    wire _3761;
    wire _8337;
    wire _8338;
    wire _502;
    reg _3757;
    wire _3753;
    wire _3027;
    wire [17:0] _3022;
    wire [18:0] _3018;
    wire [18:0] _3016;
    reg [18:0] _3019;
    wire _3020;
    wire _3021;
    wire [18:0] _3023;
    wire [17:0] _3014;
    wire _3012;
    wire _3013;
    wire [18:0] _3015;
    wire _3024;
    wire [17:0] _3009;
    wire _3004;
    wire _3003;
    wire _3005;
    wire [16:0] _2999;
    wire _2992;
    wire [1:0] _2993;
    wire [3:0] _2994;
    wire [7:0] _2995;
    wire [15:0] _2996;
    wire [16:0] _2997;
    wire [16:0] _2990;
    wire [16:0] _2998;
    wire _2983;
    wire _8407;
    wire _8404;
    wire _8405;
    wire _8406;
    wire _3051;
    wire _3052;
    wire [15:0] _2989;
    wire [15:0] _8389;
    wire [15:0] _8390;
    wire [15:0] _8391;
    wire [15:0] _8393;
    wire [15:0] _8394;
    wire [15:0] _8396;
    wire _8372;
    wire [16:0] _8364;
    reg [16:0] _8367;
    wire [16:0] _8359;
    wire [16:0] _8358;
    wire [16:0] _8360;
    reg [16:0] _8363;
    wire [7:0] _504;
    wire [8:0] _8376;
    wire [7:0] _8378;
    wire [7:0] _8379;
    wire [7:0] _8380;
    wire [7:0] _8382;
    wire [7:0] _505;
    reg [7:0] _8347;
    wire [8:0] _8375;
    wire [8:0] _8377;
    wire _8383;
    wire _8384;
    wire _8385;
    wire _8387;
    wire _506;
    reg g_extra;
    wire [16:0] _8368;
    wire [16:0] _8354;
    wire _8369;
    wire _3054;
    wire _3055;
    wire _8352;
    wire _3047;
    wire _3046;
    wire _3048;
    wire _8351;
    wire _8353;
    wire _8370;
    wire _2947;
    wire _2948;
    wire _2949;
    wire _8373;
    wire _8349;
    wire _8348;
    wire _8350;
    wire _8374;
    wire [15:0] _8398;
    wire _8343;
    wire _8340;
    wire _8339;
    wire _8341;
    wire _8342;
    wire _8344;
    wire [15:0] _8399;
    wire [15:0] _8401;
    wire [15:0] _507;
    reg [15:0] g_ph;
    wire _3050;
    wire _2977;
    wire _2976;
    wire _2975;
    wire _2974;
    wire _2973;
    wire _2972;
    wire _2971;
    wire _2970;
    reg _2978;
    reg _2981;
    wire _2982;
    wire _3001;
    wire _3002;
    wire _3053;
    wire [17:0] _3043;
    wire _3041;
    wire _3042;
    wire [18:0] _3044;
    wire [17:0] _3039;
    wire [14:0] _3030;
    wire [15:0] _3031;
    reg [15:0] _3034;
    wire [18:0] _3036;
    wire _3037;
    wire _3038;
    wire [18:0] _3040;
    wire _3045;
    wire _8402;
    wire _8403;
    wire _8408;
    wire _8409;
    wire _8411;
    wire _508;
    reg g_hoff;
    wire _2984;
    wire [16:0] _3000;
    wire [18:0] _3006;
    wire _3007;
    wire _3008;
    wire [18:0] _3010;
    wire [17:0] _2965;
    wire [18:0] _2958;
    wire [15:0] _510;
    wire [14:0] _2954;
    wire [18:0] _2956;
    wire [18:0] _2959;
    reg [18:0] _2962;
    wire _2963;
    wire _2964;
    wire [18:0] _2966;
    wire _3011;
    wire _3025;
    wire _1199;
    wire _2951;
    wire _2950;
    wire _2952;
    wire _3026;
    wire _3028;
    wire _8336;
    wire _8413;
    wire _8415;
    wire _8417;
    wire _511;
    reg _3751;
    wire _3747;
    wire _3748;
    wire _3752;
    wire _3754;
    wire _3758;
    wire _3746;
    wire _3762;
    wire [15:0] _8418;
    wire [15:0] _8419;
    wire [15:0] _8420;
    wire [15:0] _8422;
    wire [15:0] _512;
    reg [15:0] g_sr;
    wire [14:0] _6671;
    wire [15:0] _6672;
    wire [15:0] _6673;
    wire [15:0] _6674;
    wire _6676;
    wire _514;
    wire _6666;
    wire _6667;
    wire _6677;
    wire _8424;
    wire _8425;
    wire _8426;
    wire _8427;
    wire _8429;
    wire _515;
    reg g_hunt;
    wire _6701;
    wire _6700;
    wire _6702;
    wire _6704;
    wire _6705;
    wire [5:0] _8445;
    wire _3176;
    wire [5:0] _8446;
    wire [5:0] _8447;
    wire [5:0] _8438;
    wire [5:0] _8439;
    wire [5:0] _8440;
    wire [5:0] _8441;
    wire [5:0] _8442;
    wire [5:0] _8448;
    wire [5:0] _8449;
    wire [5:0] _8451;
    wire [5:0] _516;
    reg [5:0] g_left;
    wire _3224;
    wire _3225;
    wire _3219;
    wire _3226;
    wire [15:0] _8456;
    wire [15:0] _8457;
    wire [15:0] _8463;
    wire [15:0] _8465;
    wire [15:0] _517;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3103;
    wire _3117;
    wire _3123;
    wire _4391;
    wire _4393;
    wire _8466;
    wire _8467;
    wire _8468;
    wire _8472;
    wire _8206;
    wire _8201;
    wire _8202;
    wire _8203;
    wire _8204;
    wire _8207;
    wire _8474;
    wire _8232;
    wire _8233;
    wire _8234;
    wire _8235;
    wire _8236;
    wire _8237;
    wire _8238;
    wire _8229;
    wire _8224;
    wire _8225;
    wire _8226;
    wire _8227;
    wire _8230;
    wire _8231;
    wire _8239;
    wire _8222;
    wire _8217;
    wire _8218;
    wire _8219;
    wire _8220;
    wire _8223;
    wire _8240;
    wire _8476;
    wire _518;
    reg _3487;
    wire _8478;
    wire _519;
    wire _2910;
    wire _521;
    wire _2911;
    wire _2909;
    wire _2912;
    wire _2913;
    wire _2914;
    wire _2916;
    wire _3094;
    wire [2:0] _8496;
    wire [2:0] _8514;
    wire [2:0] _8516;
    wire [2:0] _522;
    reg [2:0] g_run;
    wire _3101;
    wire [1:0] _524;
    wire _3096;
    wire _3097;
    wire _3102;
    wire _3771;
    wire _8529;
    wire _8518;
    wire _8530;
    wire _8532;
    wire _525;
    reg g_slip;
    wire _2939;
    wire _2936;
    reg _2933;
    wire _2926;
    wire _2925;
    wire _2924;
    wire _2923;
    wire _2922;
    wire _2921;
    wire _2920;
    wire _2919;
    wire [2:0] _527;
    reg _2927;
    reg _2930;
    wire _2934;
    wire _2935;
    wire _2937;
    wire _2940;
    wire _2941;
    wire _2945;
    wire _3149;
    wire _3173;
    wire _529;
    wire _2917;
    wire _2918;
    wire _3174;
    wire [1:0] _531;
    wire _3729;
    wire _3730;
    wire _533;
    wire _3726;
    wire _535;
    wire _537;
    wire _3723;
    wire _3724;
    wire _3725;
    wire _3727;
    wire _3731;
    wire _3732;
    wire _3737;
    wire [1:0] _8542;
    wire [1:0] _8596;
    wire _3214;
    wire _3209;
    wire _3210;
    wire _3211;
    wire _3212;
    wire _3215;
    wire [1:0] _8598;
    wire _8435;
    wire _8430;
    wire _8431;
    wire _8432;
    wire _8433;
    wire _8436;
    wire [1:0] _8605;
    wire _3201;
    wire _3196;
    wire _3197;
    wire _3198;
    wire _3199;
    wire _3202;
    wire [1:0] _8612;
    wire _3715;
    wire _3716;
    wire _3717;
    wire _3718;
    wire _3719;
    wire _3720;
    wire _3721;
    wire _3712;
    wire _3707;
    wire _3708;
    wire _3709;
    wire _3710;
    wire _3713;
    wire _3714;
    wire _3722;
    wire [1:0] _8614;
    wire [1:0] _538;
    reg [1:0] g_mode;
    wire _2907;
    wire _3148;
    wire _3175;
    wire _3177;
    wire _3182;
    wire _3183;
    wire _3192;
    wire g_rx_push;
    wire _3205;
    reg g_push_r;
    wire _3244;
    wire _3831;
    wire _3843;
    wire _7590;
    wire _7591;
    wire _8616;
    wire _8619;
    wire _539;
    reg _3828;
    wire _3846;
    wire _3845;
    wire _3847;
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
    wire _3782;
    wire _3783;
    wire _2881;
    wire [2:0] _2875;
    wire _2870;
    wire g_tx_bit_0;
    wire _2871;
    wire _2872;
    wire _2873;
    wire [2:0] _2876;
    wire _2878;
    wire _2879;
    wire _2859;
    wire _2858;
    wire _2860;
    wire _2880;
    wire _2882;
    reg _2885;
    wire _2845;
    wire _2846;
    wire _2836;
    wire g_rx_push_0;
    wire _2847;
    reg g_push_r_0;
    wire _2886;
    wire _3784;
    wire _3796;
    wire _6967;
    wire _541;
    wire _6968;
    wire _542;
    wire _6338;
    wire _6340;
    wire _8620;
    wire [4:0] _8626;
    reg [4:0] _8629;
    wire [4:0] _543;
    wire f_tx_empty;
    wire _2775;
    wire _2767;
    wire _2768;
    wire _2777;
    wire _4385;
    wire [2:0] _8637;
    wire [5:0] _2830;
    wire _2831;
    wire _2832;
    wire [9:0] _2826;
    wire _2828;
    wire _2829;
    wire _2833;
    wire _2834;
    wire [2:0] _8638;
    wire [2:0] _8639;
    wire [2:0] _8640;
    wire [2:0] _8641;
    wire [2:0] _8631;
    wire [2:0] _8632;
    wire [2:0] _8633;
    wire [2:0] _8634;
    wire [2:0] _8635;
    wire [2:0] _8642;
    wire [2:0] _8644;
    wire [2:0] _544;
    reg [2:0] g_bitpos_0;
    wire _2764;
    wire [7:0] _8660;
    wire [7:0] _8661;
    wire [7:0] _545;
    reg [7:0] g_lim_0;
    wire [15:0] _2756;
    wire [15:0] _547;
    wire [3:0] _8652;
    wire [3:0] _549;
    wire _8653;
    wire [3:0] _8654;
    wire [7:0] _8656;
    wire [5:0] _551;
    wire [7:0] _8650;
    wire [7:0] _8657;
    wire [15:0] _8658;
    wire _8659;
    wire _8682;
    wire [5:0] _553;
    wire [5:0] _8668;
    wire _8669;
    wire [9:0] _8664;
    wire _8666;
    wire _8662;
    wire _555;
    wire _8663;
    wire _8667;
    wire _8670;
    wire _8672;
    wire _8673;
    wire _8674;
    wire _8675;
    wire _8676;
    wire _8678;
    wire _8680;
    wire _556;
    reg g_len_cap_0;
    wire _8683;
    wire _8685;
    wire _557;
    reg g_len_known_0;
    wire [15:0] _2757;
    wire [15:0] _8815;
    wire _2823;
    wire _2819;
    wire _2824;
    wire _2825;
    wire [15:0] _8816;
    wire [15:0] _8817;
    wire [15:0] _8818;
    wire [15:0] _8809;
    wire [15:0] _8810;
    wire [15:0] _8811;
    wire [5:0] _559;
    wire [5:0] _8800;
    wire _6785;
    wire _561;
    wire _8784;
    wire [15:0] _563;
    wire [15:0] _565;
    wire _8687;
    wire _8688;
    wire _8689;
    wire _8691;
    wire _566;
    reg g_prev_0;
    wire _3689;
    wire _8693;
    wire _8694;
    wire _567;
    reg _3685;
    wire _3681;
    wire _2666;
    wire [17:0] _2661;
    wire [18:0] _2655;
    reg [18:0] _2658;
    wire _2659;
    wire _2660;
    wire [18:0] _2662;
    wire [17:0] _2653;
    wire _2651;
    wire _2652;
    wire [18:0] _2654;
    wire _2663;
    wire [17:0] _2648;
    wire _2643;
    wire _2642;
    wire _2644;
    wire [16:0] _2638;
    wire _2631;
    wire [1:0] _2632;
    wire [3:0] _2633;
    wire [7:0] _2634;
    wire [15:0] _2635;
    wire [16:0] _2636;
    wire [16:0] _2629;
    wire [16:0] _2637;
    wire _2622;
    wire _8763;
    wire _8760;
    wire _8761;
    wire _8762;
    wire _2690;
    wire _2691;
    wire [15:0] _2628;
    wire [15:0] _8745;
    wire [15:0] _8746;
    wire [15:0] _8747;
    wire [15:0] _8749;
    wire [15:0] _8750;
    wire [15:0] _8752;
    wire _8728;
    wire [16:0] _8720;
    reg [16:0] _8723;
    wire [16:0] _8714;
    wire [16:0] _8716;
    reg [16:0] _8719;
    wire [7:0] _569;
    wire [8:0] _8732;
    wire [7:0] _8734;
    wire [7:0] _8735;
    wire [7:0] _8736;
    wire [7:0] _8738;
    wire [7:0] _570;
    reg [7:0] _8703;
    wire [8:0] _8731;
    wire [8:0] _8733;
    wire _8739;
    wire _8740;
    wire _8741;
    wire _8743;
    wire _571;
    reg g_extra_0;
    wire [16:0] _8724;
    wire [16:0] _8710;
    wire _8725;
    wire _2693;
    wire _2694;
    wire _8708;
    wire _2686;
    wire _2685;
    wire _2687;
    wire _8707;
    wire _8709;
    wire _8726;
    wire _2583;
    wire _2584;
    wire _2585;
    wire _8729;
    wire _8705;
    wire _8704;
    wire _8706;
    wire _8730;
    wire [15:0] _8754;
    wire _8699;
    wire _8696;
    wire _8695;
    wire _8697;
    wire _8698;
    wire _8700;
    wire [15:0] _8755;
    wire [15:0] _8757;
    wire [15:0] _572;
    reg [15:0] g_ph_0;
    wire _2689;
    wire _2616;
    wire _2615;
    wire _2614;
    wire _2613;
    wire _2612;
    wire _2611;
    wire _2610;
    wire [7:0] _574;
    reg [7:0] _2608;
    wire _2609;
    reg _2617;
    reg _2620;
    wire _2621;
    wire _2640;
    wire _2641;
    wire _2692;
    wire [17:0] _2682;
    wire _2680;
    wire _2681;
    wire [18:0] _2683;
    wire [17:0] _2678;
    wire [14:0] _2669;
    wire [15:0] _2670;
    reg [15:0] _2673;
    wire [18:0] _2675;
    wire _2676;
    wire _2677;
    wire [18:0] _2679;
    wire _2684;
    wire _8758;
    wire _8759;
    wire _8764;
    wire _8765;
    wire _8767;
    wire _575;
    reg g_hoff_0;
    wire _2623;
    wire [16:0] _2639;
    wire [18:0] _2645;
    wire _2646;
    wire _2647;
    wire [18:0] _2649;
    wire [17:0] _2601;
    wire [18:0] _2594;
    wire [15:0] _577;
    wire [14:0] _2590;
    wire [18:0] _2592;
    wire [18:0] _2595;
    reg [18:0] _2598;
    wire _2599;
    wire _2600;
    wire [18:0] _2602;
    wire _2650;
    wire _2664;
    wire _1165;
    wire _2587;
    wire _2586;
    wire _2588;
    wire _2665;
    wire _2667;
    wire _8692;
    wire _8769;
    wire _8771;
    wire _8773;
    wire _578;
    reg _3679;
    wire _3675;
    wire _3676;
    wire _3680;
    wire _3682;
    wire _3686;
    wire _3674;
    wire _3690;
    wire [15:0] _8774;
    wire [15:0] _8775;
    wire [15:0] _8776;
    wire [15:0] _8778;
    wire [15:0] _579;
    reg [15:0] g_sr_0;
    wire [14:0] _6763;
    wire [15:0] _6764;
    wire [15:0] _6765;
    wire [15:0] _6766;
    wire _6768;
    wire _581;
    wire _6758;
    wire _6759;
    wire _6769;
    wire _8780;
    wire _8781;
    wire _8782;
    wire _8783;
    wire _8785;
    wire _582;
    reg g_hunt_0;
    wire _6783;
    wire _6782;
    wire _6784;
    wire _6786;
    wire _6787;
    wire [5:0] _8801;
    wire _2818;
    wire [5:0] _8802;
    wire [5:0] _8803;
    wire [5:0] _8794;
    wire [5:0] _8795;
    wire [5:0] _8796;
    wire [5:0] _8797;
    wire [5:0] _8798;
    wire [5:0] _8804;
    wire [5:0] _8805;
    wire [5:0] _8807;
    wire [5:0] _583;
    reg [5:0] g_left_0;
    wire _2866;
    wire _2867;
    wire _2861;
    wire _2868;
    wire [15:0] _8812;
    wire [15:0] _8813;
    wire [15:0] _8819;
    wire [15:0] _8821;
    wire [15:0] _584;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2745;
    wire _2759;
    wire _2765;
    wire _4384;
    wire _4386;
    wire _8822;
    wire _8823;
    wire _8824;
    wire _8828;
    wire _8830;
    wire _8832;
    wire _585;
    reg _3447;
    wire _8834;
    wire _586;
    wire _2546;
    wire _2547;
    wire _2548;
    wire _2549;
    wire _2550;
    wire _2552;
    wire _2736;
    wire [2:0] _8852;
    wire [2:0] _8870;
    wire [2:0] _8872;
    wire [2:0] _587;
    reg [2:0] g_run_0;
    wire _2743;
    wire [1:0] _589;
    wire _2738;
    wire _2739;
    wire _2744;
    wire _3699;
    wire _8885;
    wire _8874;
    wire _8886;
    wire _8888;
    wire _590;
    reg g_slip_0;
    wire [1:0] _592;
    wire _2575;
    wire _2572;
    reg _2569;
    wire _2562;
    wire _2561;
    wire _2560;
    wire _2559;
    wire _2558;
    wire _2557;
    wire _2556;
    wire _2555;
    wire [2:0] _594;
    reg _2563;
    reg _2566;
    wire _2570;
    wire _2571;
    wire _2573;
    wire _2576;
    wire _2577;
    wire _2581;
    wire _2791;
    wire _2815;
    wire _596;
    wire _2553;
    wire _598;
    wire _2554;
    wire _2816;
    wire _2543;
    wire _2790;
    wire _2817;
    wire [1:0] _8952;
    wire _2856;
    wire _2851;
    wire _2852;
    wire _2853;
    wire _2854;
    wire _2857;
    wire [1:0] _8954;
    wire _8791;
    wire _8786;
    wire _8787;
    wire _8788;
    wire _8789;
    wire _8792;
    wire [1:0] _8961;
    wire _2843;
    wire _2838;
    wire _2839;
    wire _2840;
    wire _2841;
    wire _2844;
    wire [1:0] _8968;
    wire _3643;
    wire _3644;
    wire _3645;
    wire _3646;
    wire _3647;
    wire _3648;
    wire _3649;
    wire _3631;
    wire _3626;
    wire _3627;
    wire _3628;
    wire _3629;
    wire _3632;
    wire _3638;
    wire _3650;
    wire [1:0] _8970;
    wire [1:0] _599;
    reg [1:0] g_mode_0;
    wire _2545;
    wire _3443;
    wire _7576;
    wire _7571;
    wire _7572;
    wire _7573;
    wire _7574;
    wire _7577;
    wire _8976;
    wire _7562;
    wire _7563;
    wire _7564;
    wire _7565;
    wire _7566;
    wire _601;
    wire _7567;
    wire _7568;
    wire _7559;
    wire _7554;
    wire _7555;
    wire _7556;
    wire _7557;
    wire _7560;
    wire _7561;
    wire _7569;
    wire [2:0] _2223;
    wire [2:0] _2222;
    wire [2:0] _2221;
    wire [2:0] _2220;
    reg [2:0] f_w_tx_pin;
    wire _8971;
    wire _8972;
    wire [2:0] _8974;
    wire [2:0] f_lane_cmd;
    wire _7552;
    wire _7547;
    wire _7548;
    wire _7549;
    wire _7550;
    wire _7553;
    wire _7570;
    wire _8978;
    wire _603;
    reg _3441;
    wire _605;
    wire _3437;
    wire _607;
    wire _3438;
    wire _3442;
    wire _3444;
    wire _3449;
    wire _3454;
    wire f_pkt_tx_req0;
    wire _3474;
    wire _3475;
    wire _3433;
    wire _609;
    wire _3432;
    wire f_store_we;
    wire _3422;
    wire _3423;
    wire _3419;
    wire _3420;
    wire _3421;
    wire f_late_leaves;
    wire _3425;
    wire _3417;
    wire _3418;
    wire _3426;
    wire _3413;
    wire _3414;
    wire _3415;
    wire f_fetch_rd;
    wire _3431;
    wire _3435;
    wire _3436;
    wire _3476;
    wire _3516;
    wire _7754;
    wire f_tb_rd;
    wire _2319;
    wire _2316;
    wire _2317;
    wire _2320;
    wire f_tb_store;
    wire _2303;
    wire [1:0] _2280;
    wire [1:0] _2279;
    wire [1:0] _2278;
    wire [1:0] _2277;
    reg [1:0] _2281;
    wire _2301;
    wire _2304;
    wire [1:0] _2296;
    wire _2298;
    wire _2299;
    wire f_tb_load;
    wire [1:0] _2419;
    wire _2421;
    wire f_tb_addr;
    wire [1:0] _2415;
    wire _2417;
    wire _2216;
    wire _2215;
    wire _2214;
    wire _2213;
    reg _2217;
    wire _2294;
    wire _2292;
    wire _2290;
    wire _2293;
    wire _2295;
    wire f_tb_home;
    wire _2423;
    wire _2424;
    wire _2425;
    wire _7381;
    wire _8980;
    wire _611;
    wire [2:0] _2508;
    wire _2510;
    wire _2505;
    wire _2506;
    wire _2507;
    wire _2511;
    wire _2512;
    wire f_cmp_ptr;
    wire _8982;
    wire _7921;
    wire _7922;
    wire _8984;
    wire [5:0] _613;
    wire _2535;
    wire _2536;
    wire _2537;
    wire _2538;
    wire _3367;
    wire _8986;
    wire _614;
    reg f_tb_infl;
    wire [7:0] _8987;
    wire [7:0] _615;
    reg [7:0] f_tb_q;
    wire [7:0] _5637;
    reg [7:0] _9015;
    wire [3:0] _9005;
    wire [3:0] _9004;
    wire [7:0] _9006;
    wire [1:0] _9002;
    wire [5:0] _9001;
    wire [7:0] _9003;
    wire _8999;
    wire [6:0] _8998;
    wire [7:0] _9000;
    reg [7:0] _9007;
    wire [3:0] _8995;
    wire [3:0] _8994;
    wire [7:0] _8996;
    wire [5:0] _8992;
    wire [1:0] _8991;
    wire [7:0] _8993;
    wire [6:0] _8989;
    reg [7:0] _6894;
    wire [3:0] _6877;
    wire [7:0] _6878;
    wire [5:0] _6873;
    wire [7:0] _6874;
    wire [6:0] _6869;
    wire [7:0] _6870;
    wire _617;
    wire [1:0] _6864;
    wire [3:0] _6865;
    wire [7:0] _6866;
    wire [7:0] _6867;
    wire _6863;
    wire [7:0] _6871;
    wire _6862;
    wire [7:0] _6875;
    wire _6861;
    wire [7:0] _6879;
    wire [7:0] _6895;
    wire _8988;
    wire [7:0] _8990;
    wire [1:0] _6887;
    wire [4:0] _619;
    wire [2:0] _6884;
    wire [2:0] _6860;
    wire _6885;
    wire [1:0] _6888;
    wire [4:0] _6858;
    wire [4:0] _6857;
    wire [4:0] _6856;
    wire [4:0] _6855;
    wire [4:0] _6854;
    wire [4:0] _6853;
    wire [4:0] _6852;
    wire [39:0] _621;
    wire [4:0] _6851;
    wire [2:0] _2239;
    wire [2:0] _2238;
    wire [2:0] _2237;
    wire [2:0] _2236;
    reg [2:0] f_w_rx_pin;
    reg [4:0] _6859;
    wire [1:0] _6880;
    wire _6882;
    wire _6883;
    wire [1:0] _6889;
    reg [7:0] _8997;
    wire [1:0] _2231;
    wire [1:0] _2230;
    wire [1:0] _2229;
    wire [1:0] _2228;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    reg [7:0] _9008;
    wire [7:0] _9009;
    wire [7:0] _622;
    reg [7:0] x_o12;
    wire [7:0] _9016;
    wire [7:0] f_rx_sr;
    wire [7:0] x_v12;
    reg [7:0] _9036;
    wire [2:0] _9022;
    wire _9024;
    wire _9019;
    wire _9020;
    wire _9021;
    wire _9025;
    wire [7:0] _9026;
    wire [7:0] _9027;
    wire _9017;
    wire [7:0] _9028;
    wire [7:0] _9030;
    wire [7:0] _624;
    reg [7:0] f_cmp_o3;
    wire [7:0] x_o49;
    wire [7:0] _9037;
    wire [7:0] f_cmp_r3;
    wire [7:0] x_v49;
    reg [7:0] _9057;
    wire [2:0] _9043;
    wire _9045;
    wire _9040;
    wire _9041;
    wire _9042;
    wire _9046;
    wire [7:0] _9047;
    wire [7:0] _9048;
    wire _9038;
    wire [7:0] _9049;
    wire [7:0] _9051;
    wire [7:0] _626;
    reg [7:0] f_cmp_o2;
    wire [7:0] x_o50;
    wire [7:0] _9058;
    wire [7:0] f_cmp_r2;
    wire [7:0] x_v50;
    reg [7:0] _9078;
    wire [2:0] _9064;
    wire _9066;
    wire _9061;
    wire _9062;
    wire _9063;
    wire _9067;
    wire [7:0] _9068;
    wire [7:0] _9069;
    wire _9059;
    wire [7:0] _9070;
    wire [7:0] _9072;
    wire [7:0] _628;
    reg [7:0] f_cmp_o1;
    wire [7:0] x_o51;
    wire [7:0] _9079;
    wire [7:0] f_cmp_r1;
    wire [7:0] x_v51;
    reg [7:0] _9099;
    wire [2:0] _9085;
    wire _9087;
    wire _9082;
    wire _9083;
    wire _9084;
    wire _9088;
    wire [7:0] _9089;
    wire [7:0] _9090;
    wire _9080;
    wire [7:0] _9091;
    wire [7:0] _9093;
    wire [7:0] _630;
    reg [7:0] f_cmp_o0;
    wire [7:0] x_o52;
    wire [7:0] _9100;
    wire [7:0] f_cmp_r0;
    wire [7:0] x_v52;
    wire [2:0] _5628;
    reg [7:0] f_cmp_a;
    wire gnd;
    wire [8:0] _5645;
    wire [8:0] _5669;
    wire [8:0] _5681;
    wire [7:0] _5682;
    wire [2:0] _2503;
    reg [7:0] f_cmp_res;
    wire _5690;
    reg _9111;
    wire _9102;
    wire _9101;
    wire _9103;
    wire _9105;
    wire _632;
    reg x_o53;
    wire _9112;
    wire f_cmp_z;
    wire x_v53;
    wire _5627;
    wire f_cmp_z1;
    wire [15:0] _5625;
    wire [2:0] _5626;
    reg _5708;
    wire [5:0] _9117;
    wire [5:0] _9118;
    wire [5:0] _9119;
    wire [5:0] _9120;
    wire _9114;
    wire [5:0] _9121;
    wire _9113;
    wire [5:0] _9128;
    wire [5:0] _9130;
    wire [5:0] _634;
    reg [5:0] x_o2;
    wire [5:0] _9134;
    wire [5:0] x_v2;
    wire [99:0] _1345;
    wire [5:0] _1346;
    wire [5:0] _2020;
    wire [99:0] _1333;
    wire [5:0] _1334;
    wire [5:0] _1806;
    wire [5:0] _1592;
    wire [5:0] _1379;
    reg [5:0] _6197;
    wire _6198;
    wire _6199;
    wire [7:0] _9142;
    wire [7:0] _9140;
    wire [7:0] _9143;
    wire _9137;
    wire [7:0] _9138;
    wire _9136;
    wire [7:0] _9144;
    wire _9135;
    wire [7:0] _9145;
    wire [7:0] _9147;
    wire [7:0] _636;
    reg [7:0] x_o7;
    wire [7:0] _9154;
    wire [7:0] f_changed;
    wire [7:0] x_v7;
    wire [7:0] _711;
    wire [7:0] f_changed_all;
    wire [7:0] _1395;
    wire _1397;
    wire _1398;
    wire [7:0] f_chgmask1;
    wire _1394;
    wire _1399;
    wire [7:0] _1388;
    wire [7:0] _1386;
    wire [7:0] _639;
    reg [7:0] _689;
    reg [7:0] f_pins_s;
    wire [7:0] _1387;
    wire [7:0] _1389;
    wire _1391;
    wire [99:0] _1324;
    wire [5:0] _1325;
    wire _1327;
    wire f_valid1;
    wire _1392;
    wire _1400;
    wire _1522;
    wire _1532;
    wire _1577;
    wire _1578;
    wire _1582;
    wire _1583;
    wire f_fire1;
    wire [1:0] _2037;
    wire [1:0] f_winner;
    reg [2:0] _7043;
    wire [2:0] f_a_rst;
    wire _9155;
    wire _676;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _9156;
    wire [15:0] _9172;
    wire [15:0] _9174;
    wire [15:0] _640;
    reg [15:0] ck0_reg;
    wire [15:0] x_o10;
    wire [15:0] _9181;
    wire [15:0] f_clk0;
    wire [15:0] x_v10;
    reg [15:0] _4165;
    wire [15:0] _4164;
    wire _4166;
    wire [1:0] _4159;
    wire _4161;
    wire _4162;
    wire _4157;
    wire _732;
    wire _729;
    wire _730;
    wire f_late;
    wire _4155;
    wire _4156;
    wire _4158;
    wire _4163;
    wire _4167;
    wire _4169;
    wire _4179;
    wire f_viol_now;
    wire [2:0] _9197;
    wire [2:0] _9200;
    wire _7918;
    wire [23:0] _2501;
    wire [23:0] _2500;
    wire [23:0] _2499;
    wire [23:0] _2498;
    wire [23:0] _2497;
    wire [23:0] _2496;
    wire [23:0] _2495;
    reg [23:0] f_cmp_op;
    wire _7916;
    wire _7919;
    wire [2:0] _9188;
    wire [2:0] _9186;
    wire _2493;
    wire f_cmp_run;
    wire [2:0] _9189;
    wire _9184;
    wire [2:0] _9190;
    wire _9183;
    wire [2:0] _9201;
    wire _9182;
    wire [2:0] _9209;
    wire [2:0] _9211;
    wire [2:0] _642;
    reg [2:0] x_o1;
    wire [2:0] _9218;
    wire [2:0] f_beat;
    wire [2:0] x_v1;
    wire _9224;
    wire f_in_compute;
    wire _9222;
    wire _9225;
    wire [127:0] _9226;
    wire _9221;
    wire [127:0] _9227;
    wire _9220;
    wire [127:0] _9230;
    wire _9219;
    wire [127:0] _9232;
    wire [127:0] _644;
    reg [127:0] x_o3;
    wire [127:0] _9236;
    wire [127:0] x_v3;
    wire [511:0] f_rec;
    wire [99:0] _681;
    wire [5:0] _682;
    wire _684;
    wire f_valid0;
    wire _699;
    wire _722;
    wire _1089;
    wire _1255;
    wire _1310;
    wire _1311;
    wire _1317;
    wire _1370;
    wire f_fire0;
    wire _1599;
    wire _1813;
    wire _2027;
    wire _9237;
    wire f_in_eval;
    wire _9238;
    wire _9239;
    wire _9246;
    wire _646;
    reg _3641;
    wire _3642;
    wire _5737;
    reg _3635;
    wire _3636;
    wire _648;
    wire _3637;
    wire f_stop_me;
    wire [1:0] _9274;
    wire [1:0] _9276;
    wire [1:0] _649;
    reg [1:0] x_o0;
    wire [1:0] _9280;
    wire [1:0] x_v0;
    wire _3360;
    wire _3365;
    wire _652;
    wire _6054;
    wire _6056;
    wire _9282;
    wire _9292;
    wire _653;
    reg f_sweeping;
    wire _9305;
    wire _654;
    reg f_image_valid;
    wire _656;
    wire _2438;
    wire _2477;
    wire _2480;
    wire _2485;
    wire vdd;
    wire _658;
    wire _660;
    wire _9306;
    wire _9307;
    wire _661;
    reg _1106;
    wire f_slot;
    wire _2434;
    wire _2486;
    wire f_start_ok;
    wire [7:0] _9460;
    wire [7:0] _662;
    reg [7:0] _9463;
    wire [7:0] _663;
    wire _665;
    wire [1:0] _3982;
    wire [3:0] _3983;
    wire [7:0] _3984;
    wire [7:0] _667;
    wire [7:0] _3985;
    wire [7:0] _3986;
    wire [7:0] f_pout;
    wire _3990;
    wire [23:0] _669;
    wire [2:0] _3981;
    reg _3997;
    wire [7:0] _671;
    wire _3980;
    wire _4007;
    wire [7:0] _4092;
    wire [7:0] _9465;
    assign _3269 = 4'b0000;
    assign _3298 = 3'b000;
    assign _3299 = { f_slot,
                     _3298 };
    assign _3296 = 3'b001;
    assign _3297 = { f_slot,
                     _3296 };
    assign _3300 = _2276 ? _3299 : _3297;
    assign _3293 = 3'b010;
    assign _3294 = { f_slot,
                     _3293 };
    assign _3291 = 3'b011;
    assign _3292 = { f_slot,
                     _3291 };
    assign _3295 = _2338 ? _3294 : _3292;
    assign _3301 = _2310 ? _3300 : _3295;
    assign _3287 = 3'b100;
    assign _3288 = { f_slot,
                     _3287 };
    assign _3285 = 3'b101;
    assign _3286 = { f_slot,
                     _3285 };
    assign _3289 = _2414 ? _3288 : _3286;
    assign _3281 = _613[2:2];
    assign _3283 = { _3281,
                     _3296 };
    assign _3278 = _613[2:2];
    assign _3280 = { _3278,
                     _3293 };
    assign _3284 = _2789 ? _3283 : _3280;
    assign _3290 = _2541 ? _3289 : _3284;
    assign _3302 = _2385 ? _3301 : _3290;
    assign _3274 = _613[3:3];
    assign _3276 = { _3274,
                     _3296 };
    assign _3271 = _613[3:3];
    assign _3273 = { _3271,
                     _3293 };
    assign _3277 = _3147 ? _3276 : _3273;
    assign _3303 = _2905 ? _3302 : _3277;
    assign _3304 = _3267 ? _3303 : _3270;
    assign _3306 = _63 ? _3269 : _3304;
    assign _1 = _3306;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3270 <= _3269;
        else
            _3270 <= _1;
    end
    assign _3264 = 1'b0;
    assign _3307 = 1'b1;
    assign _3266 = ~ _3265;
    assign _3254 = _613[3:3];
    assign _3253 = _613[0:0];
    assign _3255 = _3253 ^ _3254;
    assign _3256 = _665 & _3255;
    assign _3257 = ~ _3256;
    assign _3249 = _613[3:3];
    assign _3248 = _613[1:1];
    assign _3250 = _3248 ^ _3249;
    assign _3251 = _665 & _3250;
    assign _3252 = ~ _3251;
    assign _3258 = _541 ? _3257 : _3252;
    assign _3259 = ~ _3258;
    assign _3245 = _521 & _537;
    assign _3246 = ~ _3245;
    assign _3247 = _3244 & _3246;
    assign _3260 = _3247 & _3259;
    assign _3142 = _613[3:3];
    assign _3141 = _613[0:0];
    assign _3143 = _3141 ^ _3142;
    assign _3144 = _665 & _3143;
    assign _3145 = ~ _3144;
    assign _3146 = ~ _3145;
    assign _3137 = ~ _537;
    assign _3138 = _521 & _3137;
    assign _3139 = ~ _3138;
    assign _3140 = _3136 & _3139;
    assign _3147 = _3140 & _3146;
    assign _3261 = _3147 | _3260;
    assign _2896 = _613[2:2];
    assign _2895 = _613[0:0];
    assign _2897 = _2895 ^ _2896;
    assign _2898 = _665 & _2897;
    assign _2899 = ~ _2898;
    assign _2891 = _613[2:2];
    assign _2890 = _613[1:1];
    assign _2892 = _2890 ^ _2891;
    assign _2893 = _665 & _2892;
    assign _2894 = ~ _2893;
    assign _2900 = _541 ? _2899 : _2894;
    assign _2901 = ~ _2900;
    assign _2887 = _607 & _605;
    assign _2888 = ~ _2887;
    assign _2889 = _2886 & _2888;
    assign _2902 = _2889 & _2901;
    assign _2784 = _613[2:2];
    assign _2783 = _613[0:0];
    assign _2785 = _2783 ^ _2784;
    assign _2786 = _665 & _2785;
    assign _2787 = ~ _2786;
    assign _2788 = ~ _2787;
    assign _2779 = ~ _605;
    assign _2780 = _607 & _2779;
    assign _2781 = ~ _2780;
    assign _2782 = _2778 & _2781;
    assign _2789 = _2782 & _2788;
    assign _2903 = _2789 | _2902;
    assign _2539 = ~ _2538;
    assign _2427 = 2'b11;
    assign _2428 = _2281 == _2427;
    assign _2426 = f_tb_home | f_tb_addr;
    assign _2429 = _2426 & _2428;
    assign _2430 = ~ _2429;
    assign _2431 = _2425 & _2430;
    assign _2513 = _2431 | _2512;
    assign _2534 = _2513 | _2533;
    assign _2540 = _2534 & _2539;
    assign _2408 = _613[3:3];
    assign _2409 = _2408 ^ f_slot;
    assign _2410 = _665 & _2409;
    assign _2411 = ~ _2410;
    assign _2412 = ~ _2411;
    assign _2405 = 3'b111;
    assign _2406 = f_lane_cmd == _2405;
    assign _2407 = _2027 & _2406;
    assign _2413 = _2407 & _2412;
    assign _2398 = _613[3:3];
    assign _2399 = _2398 ^ f_slot;
    assign _2400 = _665 & _2399;
    assign _2401 = ~ _2400;
    assign _2402 = ~ _2401;
    assign _2395 = 3'b110;
    assign _2396 = f_lane_cmd == _2395;
    assign _2397 = _2027 & _2396;
    assign _2403 = _2397 & _2402;
    assign _2389 = _613[3:3];
    assign _2390 = _2389 ^ f_slot;
    assign _2391 = _665 & _2390;
    assign _2392 = ~ _2391;
    assign _2393 = ~ _2392;
    assign _2387 = f_lane_cmd == _3285;
    assign _2388 = _2027 & _2387;
    assign _2394 = _2388 & _2393;
    assign _2404 = _2394 | _2403;
    assign _2414 = _2404 | _2413;
    assign _2541 = _2414 | _2540;
    assign _2904 = _2541 | _2903;
    assign _2376 = _613[2:2];
    assign _2377 = _2376 ^ f_slot;
    assign _2378 = _665 & _2377;
    assign _2379 = ~ _2378;
    assign _2380 = ~ _2379;
    assign _2374 = f_lane_cmd == _3291;
    assign _2375 = _2027 & _2374;
    assign _2381 = _2375 & _2380;
    assign _2366 = _613[2:2];
    assign _2367 = _2366 ^ f_slot;
    assign _2368 = _665 & _2367;
    assign _2369 = ~ _2368;
    assign _2370 = ~ _2369;
    assign _2364 = f_lane_cmd == _3293;
    assign _2365 = _2027 & _2364;
    assign _2371 = _2365 & _2370;
    assign _2357 = _613[2:2];
    assign _2358 = _2357 ^ f_slot;
    assign _2359 = _665 & _2358;
    assign _2360 = ~ _2359;
    assign _2361 = ~ _2360;
    assign _2355 = f_lane_cmd == _3296;
    assign _2356 = _2027 & _2355;
    assign _2362 = _2356 & _2361;
    assign _2372 = _2362 | _2371;
    assign _2382 = _2372 | _2381;
    assign _2348 = _613[2:2];
    assign _2349 = _2348 ^ f_slot;
    assign _2350 = _665 & _2349;
    assign _2351 = ~ _2350;
    assign _2352 = ~ _2351;
    assign _2342 = _613[3:3];
    assign _2343 = _2342 ^ f_slot;
    assign _2344 = _665 & _2343;
    assign _2345 = ~ _2344;
    assign _2346 = ~ _2345;
    assign _2340 = f_lane_cmd == _3287;
    assign _2341 = _2027 & _2340;
    assign _2347 = _2341 & _2346;
    assign _2353 = _2347 & _2352;
    assign _2383 = _2353 | _2382;
    assign _2335 = 2'b01;
    assign _2336 = _226 == _2335;
    assign _2337 = ~ _2336;
    assign _2333 = ~ _1118;
    assign _2334 = _2332 & _2333;
    assign _2338 = _2334 & _2337;
    assign _2384 = _2338 | _2383;
    assign _2308 = ~ _1110;
    assign _2306 = ~ f_tb_load;
    assign _2289 = f_act_en & _2288;
    assign _2307 = _2289 & _2306;
    assign _2309 = _2307 & _2308;
    assign _2273 = 8'b00000000;
    assign _2271 = ~ _2270;
    assign _2261 = _2211 | _2260;
    assign _2272 = _2261 & _2271;
    assign _2274 = _2272 == _2273;
    assign _2275 = ~ _2274;
    assign _2032 = f_act_en & f_drive;
    assign _2276 = _2032 & _2275;
    assign _2310 = _2276 | _2309;
    assign _2385 = _2310 | _2384;
    assign _2905 = _2385 | _2904;
    assign _3262 = _2905 | _3261;
    assign _3267 = _3262 & _3266;
    assign _3308 = _3267 ? _3307 : _3265;
    assign _3310 = _63 ? _3264 : _3308;
    assign _3 = _3310;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3265 <= _3264;
        else
            _3265 <= _3;
    end
    assign _3317 = f_slot ? x_v2 : x_o2;
    assign _3311 = { _665,
                     _665 };
    assign _3312 = { _3311,
                     _3311 };
    assign _3313 = { _3312,
                     _3311 };
    assign _3318 = _3313 & _3317;
    assign _3325 = f_slot ? x_v0 : x_o0;
    assign _3327 = _3325 == _2427;
    assign _3322 = f_slot ? x_v0 : x_o0;
    assign _3324 = _3322 == _2335;
    assign _3328 = _3324 | _3327;
    assign _3329 = _665 & _3328;
    assign _3349 = f_slot ? x_v6 : x_o6;
    assign _3345 = f_slot ? x_v5 : x_o5;
    assign _3341 = f_slot ? x_v4 : x_o4;
    assign _3337 = f_slot ? x_v3 : x_o3;
    assign _3350 = { _3337,
                     _3341,
                     _3345,
                     _3349 };
    assign _3351 = _3350[51:51];
    assign _3331 = 2'b10;
    assign _3330 = f_slot ? x_v0 : x_o0;
    assign _3332 = _3330 == _3331;
    assign _3333 = _665 & _3332;
    assign _3352 = _3333 & _3351;
    assign _3353 = _665 & _79;
    assign _3355 = 2'b00;
    assign _3354 = f_slot ? x_v0 : x_o0;
    assign _3356 = _3354 == _3355;
    assign _3357 = ~ _3356;
    assign _3358 = _665 & _3357;
    assign _3366 = ~ _3365;
    assign _3529 = 4'b0001;
    assign _3530 = _3524 + _3529;
    assign _3525 = 4'b1111;
    assign _3526 = _3524 == _3525;
    assign _3527 = ~ _3526;
    assign _3528 = f_tb_lost & _3527;
    assign _3531 = _3528 ? _3530 : _3524;
    assign _3533 = _3367 ? _3269 : _3531;
    assign _11 = _3533;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3524 <= _3269;
        else
            _3524 <= _11;
    end
    assign _3520 = ~ f_tb_acc;
    assign f_tb_lost = _3370 & _3520;
    assign _3540 = ~ f_tb_ok;
    assign _2529 = _2503 == _2405;
    assign _2530 = ~ _2529;
    assign _2526 = ~ _2525;
    assign _2522 = f_cmp_op[12:10];
    assign _2524 = _2522 == _3285;
    assign _2527 = _2524 & _2526;
    assign _2531 = _2527 & _2530;
    assign _2519 = _2503 == _2395;
    assign _2520 = ~ _2519;
    assign _2515 = f_cmp_op[9:7];
    assign _2517 = _2515 == _3285;
    assign _2521 = _2517 & _2520;
    assign _2532 = _2521 | _2531;
    assign _2514 = f_cmp_run & _611;
    assign _2533 = _2514 & _2532;
    assign f_cmp_tbl = _2533 & _2538;
    assign _3534 = f_tb_load & _2538;
    assign _3536 = _3534 | f_cmp_tbl;
    assign _3541 = _3536 & _3540;
    assign _3542 = _3541 | f_tb_lost;
    assign _3547 = _3542 ? _3307 : _3545;
    assign _3549 = _3367 ? _3264 : _3547;
    assign _13 = _3549;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3545 <= _3264;
        else
            _3545 <= _13;
    end
    assign _3584 = tr_full ? _3307 : _3582;
    assign _3585 = _3579 ? _3584 : _3582;
    assign _3587 = _2486 ? _3264 : _3585;
    assign _15 = _3587;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3582 <= _3264;
        else
            _3582 <= _15;
    end
    assign _3597 = f_slot ? x_o16 : x_v16;
    assign _3598 = { _3497,
                     _3457 };
    assign _3625 = _3601 ? _3624 : _3604;
    assign _26 = _3625;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3604 <= _2273;
        else
            _3604 <= _26;
    end
    assign _3701 = _3699 ? _3296 : _3672;
    assign _3671 = f_lane0_out ? _3287 : _3293;
    assign _3672 = _3665 ? _3671 : _3668;
    assign _3702 = _2817 ? _3701 : _3672;
    assign _3704 = _2844 ? _3298 : _3702;
    assign _3706 = _3650 ? _3298 : _3704;
    assign _29 = _3706;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3668 <= _3298;
        else
            _3668 <= _29;
    end
    assign _3780 = { _1165,
                     _1173,
                     _1181,
                     _1189,
                     gnd,
                     _3668 };
    assign _3773 = _3771 ? _3296 : _3744;
    assign _3743 = f_lane1_out ? _3287 : _3293;
    assign _3744 = _3737 ? _3743 : _3740;
    assign _3774 = _3175 ? _3773 : _3744;
    assign _3776 = _3202 ? _3298 : _3774;
    assign _3778 = _3722 ? _3298 : _3776;
    assign _30 = _3778;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3740 <= _3298;
        else
            _3740 <= _30;
    end
    assign _3779 = { _1199,
                     _1207,
                     _1225,
                     _1242,
                     gnd,
                     _3740 };
    assign _3781 = { _3779,
                     _3780 };
    assign _3821 = 8'b00000001;
    assign _3822 = _3816 + _3821;
    assign _3817 = 8'b11111111;
    assign _3818 = _3816 == _3817;
    assign _3819 = ~ _3818;
    assign _3810 = ~ g_rx_push_0;
    assign _3807 = _2876 == _3298;
    assign _3808 = ~ _3807;
    assign _3804 = _2543 | _1165;
    assign _3801 = ~ _2857;
    assign _3802 = _3650 & _3801;
    assign _3803 = _3802 & _605;
    assign _3805 = _3803 & _3804;
    assign _3809 = _3805 & _3808;
    assign _3811 = _3809 & _3810;
    assign _3800 = _3796 & _3799;
    assign _3812 = _3800 | _3811;
    assign _3813 = _3812 | _71;
    assign _3820 = _3813 & _3819;
    assign _3823 = _3820 ? _3822 : _3816;
    assign _3825 = _37 ? _2273 : _3823;
    assign _32 = _3825;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3816 <= _2273;
        else
            _3816 <= _32;
    end
    assign _3873 = _3867 + _3821;
    assign _3869 = _3867 == _3817;
    assign _3870 = ~ _3869;
    assign _3861 = ~ g_rx_push;
    assign _3858 = _3234 == _3298;
    assign _3859 = ~ _3858;
    assign _3855 = _2907 | _1199;
    assign _3852 = ~ _3215;
    assign _3853 = _3722 & _3852;
    assign _3854 = _3853 & _537;
    assign _3856 = _3854 & _3855;
    assign _3860 = _3856 & _3859;
    assign _3862 = _3860 & _3861;
    assign _3799 = _541 ? _3798 : _1114;
    assign _3850 = _3847 & _3799;
    assign _3851 = _3849 | _3850;
    assign _3863 = _3851 | _3862;
    assign _3864 = _3863 | _70;
    assign _3871 = _3864 & _3870;
    assign _3874 = _3871 ? _3873 : _3867;
    assign _3876 = _37 ? _2273 : _3874;
    assign _33 = _3876;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3867 <= _2273;
        else
            _3867 <= _33;
    end
    assign _3903 = _3897 + _3821;
    assign _3899 = _3897 == _3817;
    assign _3900 = ~ _3899;
    assign _3893 = _3890 & _1114;
    assign _3894 = _3892 | _3893;
    assign _3901 = _3894 & _3900;
    assign _3904 = _3901 ? _3903 : _3897;
    assign _3906 = _37 ? _2273 : _3904;
    assign _34 = _3906;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3897 <= _2273;
        else
            _3897 <= _34;
    end
    assign _3918 = _3912 + _3821;
    assign _3914 = _3912 == _3817;
    assign _3915 = ~ _3914;
    assign _3916 = _3909 & _3915;
    assign _3919 = _3916 ? _3918 : _3912;
    assign _3921 = _37 ? _2273 : _3919;
    assign _35 = _3921;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3912 <= _2273;
        else
            _3912 <= _35;
    end
    assign _3975 = _3969 + _3821;
    assign _3971 = _3969 == _3817;
    assign _3972 = ~ _3971;
    assign _3966 = f_cov_drop | _3965;
    assign _3973 = _3966 & _3972;
    assign _3976 = _3973 ? _3975 : _3969;
    assign _37 = host_drop_clear;
    assign _3978 = _37 ? _2273 : _3976;
    assign _38 = _3978;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3969 <= _2273;
        else
            _3969 <= _38;
    end
    assign _3979 = { _3969,
                     _3912,
                     _3897,
                     _3867,
                     _3816 };
    assign _4140 = _183 == _2273;
    assign _4141 = ~ _4140;
    assign _4138 = _226 == _2335;
    assign _4142 = _4138 & _4141;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4132 <= _2273;
        else
            _4132 <= _188;
    end
    assign _4123 = _188 & _40;
    assign _4124 = ~ _4123;
    assign _4125 = f_poe & _4124;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4128 <= _2273;
        else
            _4128 <= _4125;
    end
    assign _4110 = ~ _188;
    assign _40 = _4092;
    assign _4111 = _40 & _4110;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4114 <= _2273;
        else
            _4114 <= _4111;
    end
    assign _4129 = _4114 & _4128;
    assign _4133 = _4129 & _4132;
    assign _4135 = _4133 == _2273;
    assign _4136 = ~ _4135;
    assign _4107 = _3287 < f_beat;
    assign _4108 = f_in_fetch & _4107;
    assign _4104 = f_beat == _2405;
    assign _4105 = f_in_compute & _4104;
    assign _4109 = _4105 | _4108;
    assign _4100 = f_rx_used < f_rx_rc;
    assign _4098 = 5'b10000;
    assign _4099 = _4098 < f_rx_used;
    assign _4101 = _4099 | _4100;
    assign _4097 = _4098 < _543;
    assign _4102 = _4097 | _4101;
    assign f_trip_now = { _4102,
                          _4109,
                          _4136,
                          _4142 };
    assign _4144 = trip_r | f_trip_now;
    assign _4146 = _63 ? _3269 : _4144;
    assign _41 = _4146;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            trip_r <= _3269;
        else
            trip_r <= _41;
    end
    assign _4186 = 32'b00000000000000000000000000000000;
    assign _4364 = 32'b00000000010000000000000000000111;
    assign _4362 = _4358[31:31];
    assign _4365 = _4362 ? _4364 : _4186;
    assign _4354 = _4350[31:31];
    assign _4357 = _4354 ? _4364 : _4186;
    assign _4346 = _4342[31:31];
    assign _4349 = _4346 ? _4364 : _4186;
    assign _4338 = _4334[31:31];
    assign _4341 = _4338 ? _4364 : _4186;
    assign _4330 = _4326[31:31];
    assign _4333 = _4330 ? _4364 : _4186;
    assign _4322 = _4318[31:31];
    assign _4325 = _4322 ? _4364 : _4186;
    assign _4314 = _4310[31:31];
    assign _4317 = _4314 ? _4364 : _4186;
    assign _4306 = _4302[31:31];
    assign _4309 = _4306 ? _4364 : _4186;
    assign _4298 = _4294[31:31];
    assign _4301 = _4298 ? _4364 : _4186;
    assign _4290 = _4286[31:31];
    assign _4293 = _4290 ? _4364 : _4186;
    assign _4282 = _4278[31:31];
    assign _4285 = _4282 ? _4364 : _4186;
    assign _4274 = _4270[31:31];
    assign _4277 = _4274 ? _4364 : _4186;
    assign _4266 = _4262[31:31];
    assign _4269 = _4266 ? _4364 : _4186;
    assign _4258 = _4254[31:31];
    assign _4261 = _4258 ? _4364 : _4186;
    assign _4250 = _4246[31:31];
    assign _4253 = _4250 ? _4364 : _4186;
    assign _4242 = _4238[31:31];
    assign _4245 = _4242 ? _4364 : _4186;
    assign _4234 = _4230[31:31];
    assign _4237 = _4234 ? _4364 : _4186;
    assign _4226 = _4222[31:31];
    assign _4229 = _4226 ? _4364 : _4186;
    assign _4218 = _4214[31:31];
    assign _4221 = _4218 ? _4364 : _4186;
    assign _4210 = _4206[31:31];
    assign _4213 = _4210 ? _4364 : _4186;
    assign _4204 = 12'b000000000000;
    assign _4202 = _159[7:0];
    assign _4201 = _159[15:10];
    assign _4199 = { _4154,
                     _4154 };
    assign _4200 = _4198 & _4199;
    assign _4203 = { _4154,
                     _4183,
                     _4193,
                     _4200,
                     _4201,
                     _4202 };
    assign _4205 = { _4203,
                     _4204 };
    assign _4206 = _4187 ^ _4205;
    assign _4207 = _4206[30:0];
    assign _4209 = { _4207,
                     _3264 };
    assign _4214 = _4209 ^ _4213;
    assign _4215 = _4214[30:0];
    assign _4217 = { _4215,
                     _3264 };
    assign _4222 = _4217 ^ _4221;
    assign _4223 = _4222[30:0];
    assign _4225 = { _4223,
                     _3264 };
    assign _4230 = _4225 ^ _4229;
    assign _4231 = _4230[30:0];
    assign _4233 = { _4231,
                     _3264 };
    assign _4238 = _4233 ^ _4237;
    assign _4239 = _4238[30:0];
    assign _4241 = { _4239,
                     _3264 };
    assign _4246 = _4241 ^ _4245;
    assign _4247 = _4246[30:0];
    assign _4249 = { _4247,
                     _3264 };
    assign _4254 = _4249 ^ _4253;
    assign _4255 = _4254[30:0];
    assign _4257 = { _4255,
                     _3264 };
    assign _4262 = _4257 ^ _4261;
    assign _4263 = _4262[30:0];
    assign _4265 = { _4263,
                     _3264 };
    assign _4270 = _4265 ^ _4269;
    assign _4271 = _4270[30:0];
    assign _4273 = { _4271,
                     _3264 };
    assign _4278 = _4273 ^ _4277;
    assign _4279 = _4278[30:0];
    assign _4281 = { _4279,
                     _3264 };
    assign _4286 = _4281 ^ _4285;
    assign _4287 = _4286[30:0];
    assign _4289 = { _4287,
                     _3264 };
    assign _4294 = _4289 ^ _4293;
    assign _4295 = _4294[30:0];
    assign _4297 = { _4295,
                     _3264 };
    assign _4302 = _4297 ^ _4301;
    assign _4303 = _4302[30:0];
    assign _4305 = { _4303,
                     _3264 };
    assign _4310 = _4305 ^ _4309;
    assign _4311 = _4310[30:0];
    assign _4313 = { _4311,
                     _3264 };
    assign _4318 = _4313 ^ _4317;
    assign _4319 = _4318[30:0];
    assign _4321 = { _4319,
                     _3264 };
    assign _4326 = _4321 ^ _4325;
    assign _4327 = _4326[30:0];
    assign _4329 = { _4327,
                     _3264 };
    assign _4334 = _4329 ^ _4333;
    assign _4335 = _4334[30:0];
    assign _4337 = { _4335,
                     _3264 };
    assign _4342 = _4337 ^ _4341;
    assign _4343 = _4342[30:0];
    assign _4345 = { _4343,
                     _3264 };
    assign _4350 = _4345 ^ _4349;
    assign _4351 = _4350[30:0];
    assign _4353 = { _4351,
                     _3264 };
    assign _4358 = _4353 ^ _4357;
    assign _4359 = _4358[30:0];
    assign _4361 = { _4359,
                     _3264 };
    assign _4366 = _4361 ^ _4365;
    assign _4184 = _4154 | _4183;
    assign _4367 = _4184 ? _4366 : _4187;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4149 <= _3264;
        else
            _4149 <= f_start_ok;
    end
    assign _4150 = f_start_ok | _4149;
    assign _4369 = _4150 ? _4186 : _4367;
    assign _43 = _4369;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4187 <= _4186;
        else
            _4187 <= _43;
    end
    assign _3124 = _3094 & _3123;
    assign _3136 = _3124 & _3135;
    assign _2766 = _2736 & _2765;
    assign _2778 = _2766 & _2777;
    assign _4375 = _2778 | _3136;
    assign _4374 = _4373 & f_tx_empty;
    assign _4376 = _4374 | _4375;
    assign _4381 = _4376 ? _3307 : _4379;
    assign _4383 = _63 ? _3264 : _4381;
    assign _45 = _4383;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4379 <= _3264;
        else
            _4379 <= _45;
    end
    assign _4399 = _4373 & _4398;
    assign _4404 = _4399 ? _3307 : _4402;
    assign _4406 = _63 ? _3264 : _4404;
    assign _47 = _4406;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4402 <= _3264;
        else
            _4402 <= _47;
    end
    assign _4407 = { _3483,
                     _3443 };
    assign _4486 = _4482 ? _4474 : _4485;
    assign _4488 = _63 ? _3298 : _4486;
    assign _52 = _4488;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4485 <= _3298;
        else
            _4485 <= _52;
    end
    assign _4481 = ~ _4480;
    assign _4471 = _4415 ? _3296 : _3293;
    assign _4468 = _4438 ? _3291 : _3287;
    assign _4472 = _4433 ? _4471 : _4468;
    assign _4464 = _4450 ? _3285 : _2395;
    assign _4465 = _4452 ? _4464 : _2405;
    assign _4473 = _4446 ? _4472 : _4465;
    assign _4451 = _331 & _541;
    assign _4447 = _609 | _91;
    assign _4448 = _4447 | _57;
    assign _4449 = _4448 | _387;
    assign _4450 = f_sweeping & _4449;
    assign _4452 = _4450 | _4451;
    assign _4458 = _4452 | _4457;
    assign _4440 = _204 & _202;
    assign _4441 = ~ _4440;
    assign _4439 = f_image_valid & _2476;
    assign _4442 = _4439 & _4441;
    assign _4443 = ~ _4442;
    assign _4444 = _656 & _4443;
    assign _4436 = _55[1:1];
    assign _4437 = _4436 & _3483;
    assign _55 = host_lane_we;
    assign _4434 = _55[0:0];
    assign _4435 = _4434 & _3443;
    assign _4438 = _4435 | _4437;
    assign _4445 = _4438 | _4444;
    assign _4427 = _91 | _57;
    assign _4431 = _4427 & f_tw_v;
    assign _4423 = f_s1_v | f_s2_v;
    assign _4424 = _4423 | f_wt_v;
    assign _4419 = _91 & _3365;
    assign _4425 = _4419 & _4424;
    assign _4417 = ~ _3365;
    assign _57 = host_cov_re;
    assign _4416 = _91 | _57;
    assign _4418 = _4416 & _4417;
    assign _4426 = _4418 | _4425;
    assign _4432 = _4426 | _4431;
    assign _4414 = ~ _3365;
    assign _59 = host_two_we;
    assign _61 = host_tbl_we;
    assign _4408 = _609 | _475;
    assign _4409 = _4408 | _473;
    assign _4410 = _4409 | _471;
    assign _4411 = _4410 | _469;
    assign _4412 = _4411 | _61;
    assign _4413 = _4412 | _59;
    assign _4415 = _4413 & _4414;
    assign _4433 = _4415 | _4432;
    assign _4446 = _4433 | _4445;
    assign _4459 = _4446 | _4458;
    assign _4474 = _4459 ? _4473 : _3298;
    assign _4476 = _4474 == _3298;
    assign _4477 = ~ _4476;
    assign _4482 = _4477 & _4481;
    assign _4490 = _4482 ? _3307 : _4480;
    assign _63 = host_err_clear;
    assign _4492 = _63 ? _3264 : _4490;
    assign _64 = _4492;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4480 <= _3264;
        else
            _4480 <= _64;
    end
    assign _4500 = _2486 ? _3264 : _4498;
    assign _3964 = ~ _113;
    assign _3963 = _3565 & tr_full;
    assign _3965 = _3963 & _3964;
    assign _3961 = ~ _3960;
    assign f_cov_drop = _3954 & _3961;
    assign _4493 = f_cov_drop | _3965;
    assign _4498 = _4493 ? _3307 : _4496;
    assign _4501 = f_start_ok ? _4500 : _4498;
    assign _66 = _4501;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4496 <= _3264;
        else
            _4496 <= _66;
    end
    assign _4508 = _2486 ? _3264 : _4506;
    assign _3909 = _411 & _3908;
    assign _4506 = _3909 ? _3307 : _4504;
    assign _4509 = f_start_ok ? _4508 : _4506;
    assign _68 = _4509;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4504 <= _3264;
        else
            _4504 <= _68;
    end
    assign _4548 = _2486 ? _3264 : _4546;
    assign _4522 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4522;
    assign _70 = f_pkt_drop1;
    assign _4533 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4533;
    assign _71 = f_pkt_drop0;
    assign _4540 = _71 | _70;
    assign _4538 = _542 & _3798;
    assign _3891 = ~ _3890;
    assign _3884 = f_eng_wait & f_eng_push;
    assign _3892 = _3884 & _3891;
    assign _3848 = ~ _3847;
    assign _3844 = _3828 & _3843;
    assign _3849 = _3844 & _3848;
    assign _4535 = _3849 | _3892;
    assign _72 = _4535;
    assign _4536 = f_rx_push & _1114;
    assign _4537 = _4536 | _72;
    assign _4539 = _4537 | _4538;
    assign _4541 = _4539 | _4540;
    assign _4546 = _4541 ? _3307 : _4544;
    assign _4549 = f_start_ok ? _4548 : _4546;
    assign _73 = _4549;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4544 <= _3264;
        else
            _4544 <= _73;
    end
    assign _4560 = _2486 ? _3264 : _4558;
    assign _4550 = f_rec[52:52];
    assign _4551 = f_entry_now & _4550;
    assign _4556 = _4551 ? _3307 : _4554;
    assign _77 = host_irq_ack;
    assign _4558 = _77 ? _3264 : _4556;
    assign _4561 = f_start_ok ? _4560 : _4558;
    assign _78 = _4561;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4554 <= _3264;
        else
            _4554 <= _78;
    end
    assign _4600 = _665 & _79;
    assign _4583 = ~ f_slot;
    assign _4571 = f_policy == _2427;
    assign _4573 = _4571 ? _3307 : _80;
    assign _4569 = f_policy == _3355;
    assign _4575 = _4569 ? _3307 : _4573;
    assign _4576 = f_viol_now ? _4575 : _80;
    assign _4577 = _2027 ? _80 : _4576;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4564 <= _3264;
        else
            if (f_slot)
                _4564 <= _81;
    end
    assign _79 = _4564;
    assign _4565 = f_slot ? _79 : _82;
    assign _80 = _4565;
    assign _4567 = x_v0 == _3331;
    assign _4578 = _4567 ? _4577 : _80;
    assign _4580 = f_start_ok ? _3264 : _4578;
    assign _81 = _4580;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4584 <= _3264;
        else
            if (_4583)
                _4584 <= _81;
    end
    assign _82 = _4584;
    assign _4597 = ~ _4596;
    assign _84 = host_tx_wm;
    assign _4591 = _84 < _543;
    assign _4592 = ~ _4591;
    assign _86 = host_tx_wm_en;
    assign _4593 = _86 & _4592;
    assign _4587 = 5'b00001;
    assign _4585 = 5'b00000;
    assign _88 = host_rx_wm;
    assign _4586 = _88 == _4585;
    assign _4588 = _4586 ? _4587 : _88;
    assign _4589 = f_rx_rc < _4588;
    assign _4590 = ~ _4589;
    assign _4594 = _4590 | _4593;
    assign _4598 = _4594 | _4597;
    assign _4599 = _4598 | _82;
    assign _4601 = _4599 | _4600;
    assign _4602 = _4601 | _4554;
    assign _4773 = ~ f_tw_v;
    assign _4771 = ~ f_host_cov_we;
    assign _4770 = ~ f_s2_v;
    assign _4772 = _4770 & _4771;
    assign _4774 = _4772 & _4773;
    assign _4762 = ~ f_sweeping;
    assign _4760 = ~ f_tw_v;
    assign _4758 = ~ f_wt_v;
    assign _4756 = ~ f_s1_v;
    assign _4754 = ~ f_s2_v;
    assign _91 = host_cov_we;
    assign _4753 = _91 & _3365;
    assign _4755 = _4753 & _4754;
    assign _4757 = _4755 & _4756;
    assign _4759 = _4757 & _4758;
    assign _4761 = _4759 & _4760;
    assign f_host_cov_we = _4761 & _4762;
    assign _4764 = f_s2_v | f_host_cov_we;
    assign _4765 = _4764 | f_tw_v;
    assign _4604 = 24'b000000000000000000000000;
    assign _4607 = f_tr_first ? _4604 : f_tr_gap;
    assign _4608 = _3579 ? _4607 : _4605;
    assign _92 = _4608;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4605 <= _4604;
        else
            _4605 <= _92;
    end
    assign _4751 = { _4605,
                     _705 };
    assign _4745 = _122[11:0];
    assign _4742 = _4735 < _4732;
    assign _4743 = f_s2_two & _4742;
    assign _4744 = _4743 ? _4732 : _4735;
    assign _4746 = _4744 < _4745;
    assign _4747 = _4746 ? _4745 : _4744;
    assign _4748 = _4728 ? _4744 : _4747;
    assign _4657 = 12'b111111111111;
    assign _4654 = _4652[11:0];
    assign _4651 = 13'b0000000000000;
    assign _4648 = 9'b000000000;
    assign _4649 = { _4648,
                     _4645 };
    assign _4650 = _4641 - _4649;
    assign _4617 = f_wt_d[3:0];
    assign _4618 = _3958 ? _4617 : _4613;
    assign _93 = _4618;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4645 <= _3269;
        else
            _4645 <= _93;
    end
    assign _4646 = { _4648,
                     _4645 };
    assign _4629 = f_wt_d[17:5];
    assign _4627 = 13'b1111111111111;
    assign _4626 = _4624[12:0];
    assign _4619 = 16'b0001111111111111;
    assign _4625 = _4619 < _4624;
    assign _4628 = _4625 ? _4627 : _4626;
    assign _4630 = _3958 ? _4629 : _4628;
    assign _94 = _4630;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4641 <= _4651;
        else
            _4641 <= _94;
    end
    assign _4647 = _4641 < _4646;
    assign _4652 = _4647 ? _4651 : _4650;
    assign _4638 = 13'b0111111111111;
    assign _4653 = _4638 < _4652;
    assign _4656 = _4653 ? _4657 : _4654;
    assign _4633 = f_wt_d[4:4];
    assign _4631 = 16'b1111111111111111;
    assign _4632 = _4624 == _4631;
    assign _4634 = _3958 ? _4633 : _4632;
    assign _95 = _4634;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4637 <= _3264;
        else
            _4637 <= _95;
    end
    assign _4658 = _4637 ? _4657 : _4656;
    assign _96 = _4658;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4735 <= _4204;
        else
            _4735 <= _96;
    end
    assign _4661 = _4624[11:0];
    assign _4659 = 16'b0000111111111111;
    assign _4660 = _4659 < _4624;
    assign _4663 = _4660 ? _4657 : _4661;
    assign _97 = _4663;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4732 <= _4204;
        else
            _4732 <= _97;
    end
    assign _4736 = _4732 < _4735;
    assign _4737 = f_s2_two & _4736;
    assign _4738 = _4737 ? _4732 : _4735;
    assign _4729 = _122[23:12];
    assign _4739 = _4729 < _4738;
    assign _4740 = _4739 ? _4729 : _4738;
    assign _4728 = _4712 == _2273;
    assign _4741 = _4728 ? _4738 : _4740;
    assign _4724 = _4722[7:0];
    assign _98 = _3947;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_s2_two <= _3264;
        else
            f_s2_two <= _98;
    end
    assign _4720 = f_s2_two ? _3331 : _2335;
    assign _4714 = 7'b0000000;
    assign _4721 = { _4714,
                     _4720 };
    assign _4712 = _122[31:24];
    assign _4713 = { gnd,
                     _4712 };
    assign _4722 = _4713 + _4721;
    assign _4723 = _4722[8:8];
    assign _4726 = _4723 ? _3817 : _4724;
    assign _4749 = { _4726,
                     _4741,
                     _4748 };
    assign _100 = host_cov_wdata;
    assign _4750 = f_s2_v ? _4749 : _100;
    assign _4752 = f_tw_v ? _4751 : _4750;
    always @(posedge _660) begin
        if (_4765)
            _4766[_4711] <= _4752;
    end
    assign _101 = _3590;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4710 <= _2273;
        else
            _4710 <= _101;
    end
    assign _102 = f_s1_addr;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_s2_addr <= _2273;
        else
            f_s2_addr <= _102;
    end
    assign _104 = host_cov_addr;
    assign _4703 = f_s1_v ? f_s1_addr : _104;
    assign _4679 = ~ f_s1_v;
    assign _4675 = ~ _3958;
    assign _4676 = f_wt_v & _4675;
    assign _3956 = ~ f_wt_v;
    assign _3959 = _3956 | _3958;
    assign _106 = host_cov_wait;
    assign _3953 = f_s1_v | f_wt_v;
    assign _4615 = 26'b00000000000000000000000000;
    assign _4610 = ~ f_in_compute;
    assign _4611 = { _4610,
                     _4610 };
    assign _4612 = { _4611,
                     _4611 };
    always @* begin
        case (f_winner)
        0:
            _4609 = f_adjage0;
        1:
            _4609 = f_adjage1;
        2:
            _4609 = f_adjage2;
        default:
            _4609 = f_adjage3;
        endcase
    end
    assign _4613 = _4609 & _4612;
    assign _4670 = _4624 == _4631;
    assign _4666 = _4624[12:0];
    assign _4621 = ~ f_in_compute;
    assign _4622 = { _4621,
                     _4621 };
    always @* begin
        case (f_winner)
        0:
            _4620 = _723;
        1:
            _4620 = _1401;
        2:
            _4620 = _1615;
        default:
            _4620 = _1829;
        endcase
    end
    assign _4623 = _4620 & _4622;
    always @* begin
        case (_4623)
        0:
            _4624 = f_clk0;
        1:
            _4624 = x_v9;
        2:
            _4624 = x_v8;
        default:
            _4624 = x_v8;
        endcase
    end
    assign _4665 = _4619 < _4624;
    assign _4668 = _4665 ? _4627 : _4666;
    assign _4671 = { f_cov_addr,
                     _4668,
                     _4670,
                     _4613 };
    assign _4672 = _3960 ? _4671 : f_wt_d;
    assign _107 = _4672;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_wt_d <= _4615;
        else
            f_wt_d <= _107;
    end
    assign _4673 = f_wt_d[25:18];
    assign _3957 = ~ f_s1_v;
    assign _3958 = f_wt_v & _3957;
    assign _4674 = _3958 ? _4673 : f_cov_addr;
    assign _108 = _4674;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_s1_addr <= _2273;
        else
            f_s1_addr <= _108;
    end
    assign _3940 = f_winner[0:0];
    assign _3941 = f_in_compute ? f_cmp_no : _3940;
    assign _3931 = ~ f_in_compute;
    assign _3930 = f_winner[1:1];
    assign _3932 = _3930 & _3931;
    assign _3939 = _3932 ? _3938 : _3936;
    assign f_cov_addr = { _3939,
                          _3941 };
    assign _3946 = f_cov_addr == f_s1_addr;
    assign _3929 = f_cov_fire & f_s1_v;
    assign _3947 = _3929 & _3946;
    assign _3948 = ~ _3947;
    assign _3949 = f_cov_fire & _3948;
    assign _3954 = _3949 & _3953;
    assign _3955 = _3954 & _106;
    assign _3960 = _3955 & _3959;
    assign _4677 = _3960 | _4676;
    assign _109 = _4677;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_wt_v <= _3264;
        else
            f_wt_v <= _109;
    end
    assign _3924 = ~ f_tr_on;
    assign _3922 = _2027 | f_cmp_fire;
    assign _3923 = _3922 & _202;
    assign f_cov_fire = _3923 & _3924;
    assign _4678 = f_cov_fire | f_wt_v;
    assign _4680 = _4678 & _4679;
    assign _110 = _4680;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_s1_v <= _3264;
        else
            f_s1_v <= _110;
    end
    assign _111 = f_s1_v;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_s2_v <= _3264;
        else
            f_s2_v <= _111;
    end
    assign _4707 = f_s2_v ? f_s2_addr : _4703;
    assign _113 = host_trace_wrap;
    assign _4682 = _3590 + _3821;
    assign _4683 = _3579 ? _4682 : _3590;
    assign _4685 = _2486 ? _2273 : _4683;
    assign _114 = _4685;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3590 <= _2273;
        else
            _3590 <= _114;
    end
    assign _4687 = _3590 == _3817;
    assign _4689 = _4687 ? _3307 : tr_full;
    assign _4690 = _3579 ? _4689 : tr_full;
    assign _4692 = _2486 ? _3264 : _4690;
    assign _115 = _4692;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            tr_full <= _3264;
        else
            tr_full <= _115;
    end
    assign _3577 = ~ tr_full;
    assign _3578 = _3577 | _113;
    assign _3570 = 24'b111111111111111111111111;
    assign _4695 = 24'b000000000000000000000001;
    assign _4694 = f_tr_gap + _4695;
    assign _4696 = _3573 ? _4695 : _4694;
    assign _4697 = _3554 ? _4696 : f_tr_gap;
    assign _116 = _4697;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tr_gap <= _4604;
        else
            f_tr_gap <= _116;
    end
    assign _3571 = f_tr_gap == _3570;
    assign _118 = host_trace_mask;
    assign _3560 = f_pins_s ^ _705;
    assign _3561 = _3560 & _118;
    assign _3563 = _3561 == _2273;
    assign _3564 = ~ _3563;
    assign _3558 = ~ f_tr_first;
    assign _3559 = _3554 & _3558;
    assign _3565 = _3559 & _3564;
    assign _4699 = _3554 ? _3264 : f_tr_first;
    assign _4701 = _2486 ? _3307 : _4699;
    assign _119 = _4701;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tr_first <= _3264;
        else
            f_tr_first <= _119;
    end
    assign _3566 = f_tr_first | _3565;
    assign _3572 = _3566 | _3571;
    assign _3553 = ~ _3365;
    assign _4702 = _2486 ? _204 : f_tr_on;
    assign _120 = _4702;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tr_on <= _3264;
        else
            f_tr_on <= _120;
    end
    assign _3554 = f_tr_on & _3553;
    assign _3573 = _3554 & _3572;
    assign _3579 = _3573 & _3578;
    assign _121 = _3579;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tw_v <= _3264;
        else
            f_tw_v <= _121;
    end
    assign _4711 = f_tw_v ? _4710 : _4707;
    assign _4767 = _4766[_4711];
    always @(posedge _660) begin
        if (_4774)
            _4775 <= _4767;
    end
    assign _122 = _4775;
    assign _4776 = ~ f_sweeping;
    assign _4777 = _3365 & _4776;
    assign _4779 = _4777 ? _122 : _4186;
    assign _5499 = _4784 == _2427;
    assign _5500 = _4781 & _5499;
    assign _5497 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5501 <= _5497;
        else
            if (_5500)
                _5501 <= _159;
    end
    assign _5493 = _4784 == _3331;
    assign _5494 = _4781 & _5493;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5495 <= _5497;
        else
            if (_5494)
                _5495 <= _159;
    end
    assign _5487 = _4784 == _2335;
    assign _5488 = _4781 & _5487;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5489 <= _5497;
        else
            if (_5488)
                _5489 <= _159;
    end
    assign _4786 = _4784 + _2335;
    assign _4787 = _4781 ? _4786 : _4784;
    assign _125 = _4787;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4784 <= _3355;
        else
            _4784 <= _125;
    end
    assign _5481 = _4784 == _3355;
    assign _5482 = _4781 & _5481;
    assign _5455 = _5452[30:0];
    assign _5451 = _5338 - _5446;
    assign _4795 = 27'b000000000000000000000000000;
    assign _4797 = 27'b000000000000000000000000001;
    assign _4798 = ts_hi_m1_n - _4797;
    assign _4792 = 5'b11111;
    assign _4791 = ts_reg[4:0];
    assign _4793 = _4791 == _4792;
    assign _4799 = _4793 ? _4798 : ts_hi_m1_n;
    assign _126 = _4799;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            ts_hi_m1_n <= _4795;
        else
            ts_hi_m1_n <= _126;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5448 = ts_reg[31:5];
    assign _5445 = { _5443,
                     gnd };
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4834 <= _3269;
        else
            _4834 <= x_o46;
    end
    assign _4826 = _4815 ? _4817 : x_v46;
    assign _4827 = _4810 ? _3529 : _4826;
    assign _4822 = _4815 ? _4817 : x_v46;
    assign _4823 = _4810 ? _3529 : _4822;
    assign _4824 = f_late ? _4823 : x_v46;
    assign _4817 = x_v46 + _3529;
    assign _4813 = x_v46 == _3525;
    assign _4814 = ~ _4813;
    assign _4811 = x_v38[0:0];
    assign _4815 = _4811 & _4814;
    assign _4818 = _4815 ? _4817 : x_v46;
    assign _4808 = x_v38[0:0];
    assign _4809 = ~ _4808;
    assign _4806 = f_changed[0:0];
    assign _4805 = f_chg_now[0:0];
    assign _4807 = _4805 & _4806;
    assign _4810 = _4807 & _4809;
    assign _4820 = _4810 ? _3529 : _4818;
    assign _4804 = x_v0 == _2427;
    assign _4821 = _4804 ? _4820 : x_v46;
    assign _4802 = x_v0 == _3331;
    assign _4825 = _4802 ? _4824 : _4821;
    assign _4801 = x_v0 == _2335;
    assign _4828 = _4801 ? _4827 : _4825;
    assign _127 = _4828;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o46 <= _3269;
        else
            x_o46 <= _127;
    end
    assign _4835 = _665 ? _4834 : x_o46;
    assign x_v46 = _4835;
    assign _5436 = x_v38[0:0];
    assign _5438 = _5436 ? x_v46 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4868 <= _3269;
        else
            _4868 <= x_o45;
    end
    assign _4860 = _4849 ? _4851 : x_v45;
    assign _4861 = _4844 ? _3529 : _4860;
    assign _4856 = _4849 ? _4851 : x_v45;
    assign _4857 = _4844 ? _3529 : _4856;
    assign _4858 = f_late ? _4857 : x_v45;
    assign _4851 = x_v45 + _3529;
    assign _4847 = x_v45 == _3525;
    assign _4848 = ~ _4847;
    assign _4845 = x_v38[1:1];
    assign _4849 = _4845 & _4848;
    assign _4852 = _4849 ? _4851 : x_v45;
    assign _4842 = x_v38[1:1];
    assign _4843 = ~ _4842;
    assign _4840 = f_changed[1:1];
    assign _4839 = f_chg_now[1:1];
    assign _4841 = _4839 & _4840;
    assign _4844 = _4841 & _4843;
    assign _4854 = _4844 ? _3529 : _4852;
    assign _4838 = x_v0 == _2427;
    assign _4855 = _4838 ? _4854 : x_v45;
    assign _4837 = x_v0 == _3331;
    assign _4859 = _4837 ? _4858 : _4855;
    assign _4836 = x_v0 == _2335;
    assign _4862 = _4836 ? _4861 : _4859;
    assign _129 = _4862;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o45 <= _3269;
        else
            x_o45 <= _129;
    end
    assign _4869 = _665 ? _4868 : x_o45;
    assign x_v45 = _4869;
    assign _5433 = x_v38[1:1];
    assign _5435 = _5433 ? x_v45 : _3269;
    assign _5439 = _5395 ? _5438 : _5435;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4902 <= _3269;
        else
            _4902 <= x_o44;
    end
    assign _4894 = _4883 ? _4885 : x_v44;
    assign _4895 = _4878 ? _3529 : _4894;
    assign _4890 = _4883 ? _4885 : x_v44;
    assign _4891 = _4878 ? _3529 : _4890;
    assign _4892 = f_late ? _4891 : x_v44;
    assign _4885 = x_v44 + _3529;
    assign _4881 = x_v44 == _3525;
    assign _4882 = ~ _4881;
    assign _4879 = x_v38[2:2];
    assign _4883 = _4879 & _4882;
    assign _4886 = _4883 ? _4885 : x_v44;
    assign _4876 = x_v38[2:2];
    assign _4877 = ~ _4876;
    assign _4874 = f_changed[2:2];
    assign _4873 = f_chg_now[2:2];
    assign _4875 = _4873 & _4874;
    assign _4878 = _4875 & _4877;
    assign _4888 = _4878 ? _3529 : _4886;
    assign _4872 = x_v0 == _2427;
    assign _4889 = _4872 ? _4888 : x_v44;
    assign _4871 = x_v0 == _3331;
    assign _4893 = _4871 ? _4892 : _4889;
    assign _4870 = x_v0 == _2335;
    assign _4896 = _4870 ? _4895 : _4893;
    assign _131 = _4896;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o44 <= _3269;
        else
            x_o44 <= _131;
    end
    assign _4903 = _665 ? _4902 : x_o44;
    assign x_v44 = _4903;
    assign _5429 = x_v38[2:2];
    assign _5431 = _5429 ? x_v44 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4936 <= _3269;
        else
            _4936 <= x_o43;
    end
    assign _4928 = _4917 ? _4919 : x_v43;
    assign _4929 = _4912 ? _3529 : _4928;
    assign _4924 = _4917 ? _4919 : x_v43;
    assign _4925 = _4912 ? _3529 : _4924;
    assign _4926 = f_late ? _4925 : x_v43;
    assign _4919 = x_v43 + _3529;
    assign _4915 = x_v43 == _3525;
    assign _4916 = ~ _4915;
    assign _4913 = x_v38[3:3];
    assign _4917 = _4913 & _4916;
    assign _4920 = _4917 ? _4919 : x_v43;
    assign _4910 = x_v38[3:3];
    assign _4911 = ~ _4910;
    assign _4908 = f_changed[3:3];
    assign _4907 = f_chg_now[3:3];
    assign _4909 = _4907 & _4908;
    assign _4912 = _4909 & _4911;
    assign _4922 = _4912 ? _3529 : _4920;
    assign _4906 = x_v0 == _2427;
    assign _4923 = _4906 ? _4922 : x_v43;
    assign _4905 = x_v0 == _3331;
    assign _4927 = _4905 ? _4926 : _4923;
    assign _4904 = x_v0 == _2335;
    assign _4930 = _4904 ? _4929 : _4927;
    assign _133 = _4930;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o43 <= _3269;
        else
            x_o43 <= _133;
    end
    assign _4937 = _665 ? _4936 : x_o43;
    assign x_v43 = _4937;
    assign _5426 = x_v38[3:3];
    assign _5428 = _5426 ? x_v43 : _3269;
    assign _5432 = _5398 ? _5431 : _5428;
    assign _5440 = _5397 ? _5439 : _5432;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4970 <= _3269;
        else
            _4970 <= x_o42;
    end
    assign _4962 = _4951 ? _4953 : x_v42;
    assign _4963 = _4946 ? _3529 : _4962;
    assign _4958 = _4951 ? _4953 : x_v42;
    assign _4959 = _4946 ? _3529 : _4958;
    assign _4960 = f_late ? _4959 : x_v42;
    assign _4953 = x_v42 + _3529;
    assign _4949 = x_v42 == _3525;
    assign _4950 = ~ _4949;
    assign _4947 = x_v38[4:4];
    assign _4951 = _4947 & _4950;
    assign _4954 = _4951 ? _4953 : x_v42;
    assign _4944 = x_v38[4:4];
    assign _4945 = ~ _4944;
    assign _4942 = f_changed[4:4];
    assign _4941 = f_chg_now[4:4];
    assign _4943 = _4941 & _4942;
    assign _4946 = _4943 & _4945;
    assign _4956 = _4946 ? _3529 : _4954;
    assign _4940 = x_v0 == _2427;
    assign _4957 = _4940 ? _4956 : x_v42;
    assign _4939 = x_v0 == _3331;
    assign _4961 = _4939 ? _4960 : _4957;
    assign _4938 = x_v0 == _2335;
    assign _4964 = _4938 ? _4963 : _4961;
    assign _135 = _4964;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o42 <= _3269;
        else
            x_o42 <= _135;
    end
    assign _4971 = _665 ? _4970 : x_o42;
    assign x_v42 = _4971;
    assign _5421 = x_v38[4:4];
    assign _5423 = _5421 ? x_v42 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5004 <= _3269;
        else
            _5004 <= x_o41;
    end
    assign _4996 = _4985 ? _4987 : x_v41;
    assign _4997 = _4980 ? _3529 : _4996;
    assign _4992 = _4985 ? _4987 : x_v41;
    assign _4993 = _4980 ? _3529 : _4992;
    assign _4994 = f_late ? _4993 : x_v41;
    assign _4987 = x_v41 + _3529;
    assign _4983 = x_v41 == _3525;
    assign _4984 = ~ _4983;
    assign _4981 = x_v38[5:5];
    assign _4985 = _4981 & _4984;
    assign _4988 = _4985 ? _4987 : x_v41;
    assign _4978 = x_v38[5:5];
    assign _4979 = ~ _4978;
    assign _4976 = f_changed[5:5];
    assign _4975 = f_chg_now[5:5];
    assign _4977 = _4975 & _4976;
    assign _4980 = _4977 & _4979;
    assign _4990 = _4980 ? _3529 : _4988;
    assign _4974 = x_v0 == _2427;
    assign _4991 = _4974 ? _4990 : x_v41;
    assign _4973 = x_v0 == _3331;
    assign _4995 = _4973 ? _4994 : _4991;
    assign _4972 = x_v0 == _2335;
    assign _4998 = _4972 ? _4997 : _4995;
    assign _137 = _4998;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o41 <= _3269;
        else
            x_o41 <= _137;
    end
    assign _5005 = _665 ? _5004 : x_o41;
    assign x_v41 = _5005;
    assign _5418 = x_v38[5:5];
    assign _5420 = _5418 ? x_v41 : _3269;
    assign _5424 = _5402 ? _5423 : _5420;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5038 <= _3269;
        else
            _5038 <= x_o40;
    end
    assign _5030 = _5019 ? _5021 : x_v40;
    assign _5031 = _5014 ? _3529 : _5030;
    assign _5026 = _5019 ? _5021 : x_v40;
    assign _5027 = _5014 ? _3529 : _5026;
    assign _5028 = f_late ? _5027 : x_v40;
    assign _5021 = x_v40 + _3529;
    assign _5017 = x_v40 == _3525;
    assign _5018 = ~ _5017;
    assign _5015 = x_v38[6:6];
    assign _5019 = _5015 & _5018;
    assign _5022 = _5019 ? _5021 : x_v40;
    assign _5012 = x_v38[6:6];
    assign _5013 = ~ _5012;
    assign _5010 = f_changed[6:6];
    assign _5009 = f_chg_now[6:6];
    assign _5011 = _5009 & _5010;
    assign _5014 = _5011 & _5013;
    assign _5024 = _5014 ? _3529 : _5022;
    assign _5008 = x_v0 == _2427;
    assign _5025 = _5008 ? _5024 : x_v40;
    assign _5007 = x_v0 == _3331;
    assign _5029 = _5007 ? _5028 : _5025;
    assign _5006 = x_v0 == _2335;
    assign _5032 = _5006 ? _5031 : _5029;
    assign _139 = _5032;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o40 <= _3269;
        else
            x_o40 <= _139;
    end
    assign _5039 = _665 ? _5038 : x_o40;
    assign x_v40 = _5039;
    assign _5414 = x_v38[6:6];
    assign _5416 = _5414 ? x_v40 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5072 <= _3269;
        else
            _5072 <= x_o39;
    end
    assign _5064 = _5053 ? _5055 : x_v39;
    assign _5065 = _5048 ? _3529 : _5064;
    assign _5060 = _5053 ? _5055 : x_v39;
    assign _5061 = _5048 ? _3529 : _5060;
    assign _5062 = f_late ? _5061 : x_v39;
    assign _5055 = x_v39 + _3529;
    assign _5051 = x_v39 == _3525;
    assign _5052 = ~ _5051;
    assign _5049 = x_v38[7:7];
    assign _5053 = _5049 & _5052;
    assign _5056 = _5053 ? _5055 : x_v39;
    assign _5046 = x_v38[7:7];
    assign _5047 = ~ _5046;
    assign _5044 = f_changed[7:7];
    assign _5043 = f_chg_now[7:7];
    assign _5045 = _5043 & _5044;
    assign _5048 = _5045 & _5047;
    assign _5058 = _5048 ? _3529 : _5056;
    assign _5042 = x_v0 == _2427;
    assign _5059 = _5042 ? _5058 : x_v39;
    assign _5041 = x_v0 == _3331;
    assign _5063 = _5041 ? _5062 : _5059;
    assign _5040 = x_v0 == _2335;
    assign _5066 = _5040 ? _5065 : _5063;
    assign _141 = _5066;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o39 <= _3269;
        else
            x_o39 <= _141;
    end
    assign _5073 = _665 ? _5072 : x_o39;
    assign x_v39 = _5073;
    assign _5411 = x_v38[7:7];
    assign _5413 = _5411 ? x_v39 : _3269;
    assign _5417 = _5405 ? _5416 : _5413;
    assign _5425 = _5404 ? _5424 : _5417;
    assign _5441 = _5401 ? _5440 : _5425;
    assign _5406 = _1357[7:7];
    assign _5405 = _1357[6:6];
    assign _5407 = _5405 | _5406;
    assign _5403 = _1357[5:5];
    assign _5402 = _1357[4:4];
    assign _5404 = _5402 | _5403;
    assign _5408 = _5404 | _5407;
    assign _5399 = _1357[3:3];
    assign _5398 = _1357[2:2];
    assign _5400 = _5398 | _5399;
    assign _5396 = _1357[1:1];
    assign _5395 = _1357[0:0];
    assign _5397 = _5395 | _5396;
    assign _5401 = _5397 | _5400;
    assign _5409 = _5401 | _5408;
    assign _5442 = _5409 ? _5441 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5105 <= _3269;
        else
            _5105 <= x_o29;
    end
    assign _5097 = _5085 ? _5087 : f_age0;
    assign _5098 = _5080 ? _3529 : _5097;
    assign _5093 = _5085 ? _5087 : f_age0;
    assign _5094 = _5080 ? _3529 : _5093;
    assign _5095 = f_late ? _5094 : _3269;
    assign _5087 = f_age0 + _3529;
    assign _5083 = f_age0 == _3525;
    assign _5084 = ~ _5083;
    assign _5081 = f_changed[0:0];
    assign _5085 = _5081 & _5084;
    assign _5088 = _5085 ? _5087 : f_age0;
    assign _5078 = f_changed[0:0];
    assign _5079 = ~ _5078;
    assign _5077 = f_chg_now[0:0];
    assign _5080 = _5077 & _5079;
    assign _5090 = _5080 ? _3529 : _5088;
    assign _5076 = x_v0 == _2427;
    assign _5091 = _5076 ? _5090 : f_age0;
    assign _5075 = x_v0 == _3331;
    assign _5096 = _5075 ? _5095 : _5091;
    assign _5074 = x_v0 == _2335;
    assign _5099 = _5074 ? _5098 : _5096;
    assign _143 = _5099;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o29 <= _3269;
        else
            x_o29 <= _143;
    end
    assign _5106 = _665 ? _5105 : x_o29;
    assign f_age0 = _5106;
    assign _5384 = f_watch[0:0];
    assign _5383 = f_changed[0:0];
    assign _5385 = _5383 & _5384;
    assign _5387 = _5385 ? f_age0 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5138 <= _3269;
        else
            _5138 <= x_o28;
    end
    assign _5130 = _5118 ? _5120 : f_age1;
    assign _5131 = _5113 ? _3529 : _5130;
    assign _5126 = _5118 ? _5120 : f_age1;
    assign _5127 = _5113 ? _3529 : _5126;
    assign _5128 = f_late ? _5127 : _3269;
    assign _5120 = f_age1 + _3529;
    assign _5116 = f_age1 == _3525;
    assign _5117 = ~ _5116;
    assign _5114 = f_changed[1:1];
    assign _5118 = _5114 & _5117;
    assign _5121 = _5118 ? _5120 : f_age1;
    assign _5111 = f_changed[1:1];
    assign _5112 = ~ _5111;
    assign _5110 = f_chg_now[1:1];
    assign _5113 = _5110 & _5112;
    assign _5123 = _5113 ? _3529 : _5121;
    assign _5109 = x_v0 == _2427;
    assign _5124 = _5109 ? _5123 : f_age1;
    assign _5108 = x_v0 == _3331;
    assign _5129 = _5108 ? _5128 : _5124;
    assign _5107 = x_v0 == _2335;
    assign _5132 = _5107 ? _5131 : _5129;
    assign _145 = _5132;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o28 <= _3269;
        else
            x_o28 <= _145;
    end
    assign _5139 = _665 ? _5138 : x_o28;
    assign f_age1 = _5139;
    assign _5379 = f_watch[1:1];
    assign _5378 = f_changed[1:1];
    assign _5380 = _5378 & _5379;
    assign _5382 = _5380 ? f_age1 : _3269;
    assign _5388 = _5382 < _5387;
    assign _5389 = _5388 ? _5387 : _5382;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5171 <= _3269;
        else
            _5171 <= x_o27;
    end
    assign _5163 = _5151 ? _5153 : f_age2;
    assign _5164 = _5146 ? _3529 : _5163;
    assign _5159 = _5151 ? _5153 : f_age2;
    assign _5160 = _5146 ? _3529 : _5159;
    assign _5161 = f_late ? _5160 : _3269;
    assign _5153 = f_age2 + _3529;
    assign _5149 = f_age2 == _3525;
    assign _5150 = ~ _5149;
    assign _5147 = f_changed[2:2];
    assign _5151 = _5147 & _5150;
    assign _5154 = _5151 ? _5153 : f_age2;
    assign _5144 = f_changed[2:2];
    assign _5145 = ~ _5144;
    assign _5143 = f_chg_now[2:2];
    assign _5146 = _5143 & _5145;
    assign _5156 = _5146 ? _3529 : _5154;
    assign _5142 = x_v0 == _2427;
    assign _5157 = _5142 ? _5156 : f_age2;
    assign _5141 = x_v0 == _3331;
    assign _5162 = _5141 ? _5161 : _5157;
    assign _5140 = x_v0 == _2335;
    assign _5165 = _5140 ? _5164 : _5162;
    assign _147 = _5165;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o27 <= _3269;
        else
            x_o27 <= _147;
    end
    assign _5172 = _665 ? _5171 : x_o27;
    assign f_age2 = _5172;
    assign _5372 = f_watch[2:2];
    assign _5371 = f_changed[2:2];
    assign _5373 = _5371 & _5372;
    assign _5375 = _5373 ? f_age2 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5204 <= _3269;
        else
            _5204 <= x_o26;
    end
    assign _5196 = _5184 ? _5186 : f_age3;
    assign _5197 = _5179 ? _3529 : _5196;
    assign _5192 = _5184 ? _5186 : f_age3;
    assign _5193 = _5179 ? _3529 : _5192;
    assign _5194 = f_late ? _5193 : _3269;
    assign _5186 = f_age3 + _3529;
    assign _5182 = f_age3 == _3525;
    assign _5183 = ~ _5182;
    assign _5180 = f_changed[3:3];
    assign _5184 = _5180 & _5183;
    assign _5187 = _5184 ? _5186 : f_age3;
    assign _5177 = f_changed[3:3];
    assign _5178 = ~ _5177;
    assign _5176 = f_chg_now[3:3];
    assign _5179 = _5176 & _5178;
    assign _5189 = _5179 ? _3529 : _5187;
    assign _5175 = x_v0 == _2427;
    assign _5190 = _5175 ? _5189 : f_age3;
    assign _5174 = x_v0 == _3331;
    assign _5195 = _5174 ? _5194 : _5190;
    assign _5173 = x_v0 == _2335;
    assign _5198 = _5173 ? _5197 : _5195;
    assign _149 = _5198;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o26 <= _3269;
        else
            x_o26 <= _149;
    end
    assign _5205 = _665 ? _5204 : x_o26;
    assign f_age3 = _5205;
    assign _5367 = f_watch[3:3];
    assign _5366 = f_changed[3:3];
    assign _5368 = _5366 & _5367;
    assign _5370 = _5368 ? f_age3 : _3269;
    assign _5376 = _5370 < _5375;
    assign _5377 = _5376 ? _5375 : _5370;
    assign _5390 = _5377 < _5389;
    assign _5391 = _5390 ? _5389 : _5377;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5237 <= _3269;
        else
            _5237 <= x_o25;
    end
    assign _5229 = _5217 ? _5219 : f_age4;
    assign _5230 = _5212 ? _3529 : _5229;
    assign _5225 = _5217 ? _5219 : f_age4;
    assign _5226 = _5212 ? _3529 : _5225;
    assign _5227 = f_late ? _5226 : _3269;
    assign _5219 = f_age4 + _3529;
    assign _5215 = f_age4 == _3525;
    assign _5216 = ~ _5215;
    assign _5213 = f_changed[4:4];
    assign _5217 = _5213 & _5216;
    assign _5220 = _5217 ? _5219 : f_age4;
    assign _5210 = f_changed[4:4];
    assign _5211 = ~ _5210;
    assign _5209 = f_chg_now[4:4];
    assign _5212 = _5209 & _5211;
    assign _5222 = _5212 ? _3529 : _5220;
    assign _5208 = x_v0 == _2427;
    assign _5223 = _5208 ? _5222 : f_age4;
    assign _5207 = x_v0 == _3331;
    assign _5228 = _5207 ? _5227 : _5223;
    assign _5206 = x_v0 == _2335;
    assign _5231 = _5206 ? _5230 : _5228;
    assign _151 = _5231;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o25 <= _3269;
        else
            x_o25 <= _151;
    end
    assign _5238 = _665 ? _5237 : x_o25;
    assign f_age4 = _5238;
    assign _5358 = f_watch[4:4];
    assign _5357 = f_changed[4:4];
    assign _5359 = _5357 & _5358;
    assign _5361 = _5359 ? f_age4 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5270 <= _3269;
        else
            _5270 <= x_o24;
    end
    assign _5262 = _5250 ? _5252 : f_age5;
    assign _5263 = _5245 ? _3529 : _5262;
    assign _5258 = _5250 ? _5252 : f_age5;
    assign _5259 = _5245 ? _3529 : _5258;
    assign _5260 = f_late ? _5259 : _3269;
    assign _5252 = f_age5 + _3529;
    assign _5248 = f_age5 == _3525;
    assign _5249 = ~ _5248;
    assign _5246 = f_changed[5:5];
    assign _5250 = _5246 & _5249;
    assign _5253 = _5250 ? _5252 : f_age5;
    assign _5243 = f_changed[5:5];
    assign _5244 = ~ _5243;
    assign _5242 = f_chg_now[5:5];
    assign _5245 = _5242 & _5244;
    assign _5255 = _5245 ? _3529 : _5253;
    assign _5241 = x_v0 == _2427;
    assign _5256 = _5241 ? _5255 : f_age5;
    assign _5240 = x_v0 == _3331;
    assign _5261 = _5240 ? _5260 : _5256;
    assign _5239 = x_v0 == _2335;
    assign _5264 = _5239 ? _5263 : _5261;
    assign _153 = _5264;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o24 <= _3269;
        else
            x_o24 <= _153;
    end
    assign _5271 = _665 ? _5270 : x_o24;
    assign f_age5 = _5271;
    assign _5353 = f_watch[5:5];
    assign _5352 = f_changed[5:5];
    assign _5354 = _5352 & _5353;
    assign _5356 = _5354 ? f_age5 : _3269;
    assign _5362 = _5356 < _5361;
    assign _5363 = _5362 ? _5361 : _5356;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5303 <= _3269;
        else
            _5303 <= x_o23;
    end
    assign _5295 = _5283 ? _5285 : f_age6;
    assign _5296 = _5278 ? _3529 : _5295;
    assign _5291 = _5283 ? _5285 : f_age6;
    assign _5292 = _5278 ? _3529 : _5291;
    assign _5293 = f_late ? _5292 : _3269;
    assign _5285 = f_age6 + _3529;
    assign _5281 = f_age6 == _3525;
    assign _5282 = ~ _5281;
    assign _5279 = f_changed[6:6];
    assign _5283 = _5279 & _5282;
    assign _5286 = _5283 ? _5285 : f_age6;
    assign _5276 = f_changed[6:6];
    assign _5277 = ~ _5276;
    assign _5275 = f_chg_now[6:6];
    assign _5278 = _5275 & _5277;
    assign _5288 = _5278 ? _3529 : _5286;
    assign _5274 = x_v0 == _2427;
    assign _5289 = _5274 ? _5288 : f_age6;
    assign _5273 = x_v0 == _3331;
    assign _5294 = _5273 ? _5293 : _5289;
    assign _5272 = x_v0 == _2335;
    assign _5297 = _5272 ? _5296 : _5294;
    assign _155 = _5297;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o23 <= _3269;
        else
            x_o23 <= _155;
    end
    assign _5304 = _665 ? _5303 : x_o23;
    assign f_age6 = _5304;
    assign _5346 = f_watch[6:6];
    assign _5345 = f_changed[6:6];
    assign _5347 = _5345 & _5346;
    assign _5349 = _5347 ? f_age6 : _3269;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5336 <= _3269;
        else
            _5336 <= x_o22;
    end
    assign _5328 = _5316 ? _5318 : f_age7;
    assign _5329 = _5311 ? _3529 : _5328;
    assign _5324 = _5316 ? _5318 : f_age7;
    assign _5325 = _5311 ? _3529 : _5324;
    assign _5326 = f_late ? _5325 : _3269;
    assign _5318 = f_age7 + _3529;
    assign _5314 = f_age7 == _3525;
    assign _5315 = ~ _5314;
    assign _5312 = f_changed[7:7];
    assign _5316 = _5312 & _5315;
    assign _5319 = _5316 ? _5318 : f_age7;
    assign _5309 = f_changed[7:7];
    assign _5310 = ~ _5309;
    assign _5308 = f_chg_now[7:7];
    assign _5311 = _5308 & _5310;
    assign _5321 = _5311 ? _3529 : _5319;
    assign _5307 = x_v0 == _2427;
    assign _5322 = _5307 ? _5321 : f_age7;
    assign _5306 = x_v0 == _3331;
    assign _5327 = _5306 ? _5326 : _5322;
    assign _5305 = x_v0 == _2335;
    assign _5330 = _5305 ? _5329 : _5327;
    assign _157 = _5330;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o22 <= _3269;
        else
            x_o22 <= _157;
    end
    assign _5337 = _665 ? _5336 : x_o22;
    assign f_age7 = _5337;
    assign _5341 = f_watch[7:7];
    assign _5340 = f_changed[7:7];
    assign _5342 = _5340 & _5341;
    assign _5344 = _5342 ? f_age7 : _3269;
    assign _5350 = _5344 < _5349;
    assign _5351 = _5350 ? _5349 : _5344;
    assign _5364 = _5351 < _5363;
    assign _5365 = _5364 ? _5363 : _5351;
    assign _5392 = _5365 < _5391;
    assign _5393 = _5392 ? _5391 : _5365;
    assign _5394 = f_unexp_now ? _5393 : _3269;
    assign _5443 = f_amb_now ? _5442 : _5394;
    assign _5444 = { gnd,
                     _5443 };
    assign _5446 = _665 ? _5445 : _5444;
    assign _5338 = ts_reg[4:0];
    assign _5447 = _5338 < _5446;
    assign _5450 = _5447 ? ts_hi_m1 : _5448;
    assign _5452 = { _5450,
                     _5451 };
    assign _5453 = _5452[31:31];
    assign _5454 = _665 ? f_slot : _5453;
    assign _5456 = { _5454,
                     _5455,
                     x_v2,
                     _4190,
                     f_pins_s };
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5459 <= _5497;
        else
            _5459 <= _5456;
    end
    assign _159 = _5459;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5483 <= _5497;
        else
            if (_5482)
                _5483 <= _159;
    end
    assign _5476 = _5474 + _2335;
    assign _5466 = _160 + _3296;
    assign _5464 = _160 - _3296;
    assign _5467 = _4781 ? _5466 : _5464;
    assign _3908 = _160 == _3287;
    assign _4780 = ~ _3908;
    assign _4781 = _411 & _4780;
    assign _5462 = _4781 ^ _5461;
    assign _5468 = _5462 ? _5467 : _160;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5471 <= _3298;
        else
            _5471 <= _5468;
    end
    assign _160 = _5471;
    assign _4596 = _160 == _3298;
    assign _5460 = ~ _4596;
    assign _162 = host_vlog_pop;
    assign _5461 = _162 & _5460;
    assign _5477 = _5461 ? _5476 : _5474;
    assign _163 = _5477;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5474 <= _3355;
        else
            _5474 <= _163;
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
    assign _5619 = _166 == _3525;
    assign _5620 = _5508 & _5619;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5621 <= _2273;
        else
            if (_5620)
                _5621 <= _414;
    end
    assign _5612 = 4'b1110;
    assign _5613 = _166 == _5612;
    assign _5614 = _5508 & _5613;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5615 <= _2273;
        else
            if (_5614)
                _5615 <= _414;
    end
    assign _5606 = 4'b1101;
    assign _5607 = _166 == _5606;
    assign _5608 = _5508 & _5607;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5609 <= _2273;
        else
            if (_5608)
                _5609 <= _414;
    end
    assign _5600 = 4'b1100;
    assign _5601 = _166 == _5600;
    assign _5602 = _5508 & _5601;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5603 <= _2273;
        else
            if (_5602)
                _5603 <= _414;
    end
    assign _5594 = 4'b1011;
    assign _5595 = _166 == _5594;
    assign _5596 = _5508 & _5595;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5597 <= _2273;
        else
            if (_5596)
                _5597 <= _414;
    end
    assign _5588 = 4'b1010;
    assign _5589 = _166 == _5588;
    assign _5590 = _5508 & _5589;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5591 <= _2273;
        else
            if (_5590)
                _5591 <= _414;
    end
    assign _5582 = 4'b1001;
    assign _5583 = _166 == _5582;
    assign _5584 = _5508 & _5583;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5585 <= _2273;
        else
            if (_5584)
                _5585 <= _414;
    end
    assign _5576 = 4'b1000;
    assign _5577 = _166 == _5576;
    assign _5578 = _5508 & _5577;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5579 <= _2273;
        else
            if (_5578)
                _5579 <= _414;
    end
    assign _5570 = 4'b0111;
    assign _5571 = _166 == _5570;
    assign _5572 = _5508 & _5571;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5573 <= _2273;
        else
            if (_5572)
                _5573 <= _414;
    end
    assign _5564 = 4'b0110;
    assign _5565 = _166 == _5564;
    assign _5566 = _5508 & _5565;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5567 <= _2273;
        else
            if (_5566)
                _5567 <= _414;
    end
    assign _5558 = 4'b0101;
    assign _5559 = _166 == _5558;
    assign _5560 = _5508 & _5559;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5561 <= _2273;
        else
            if (_5560)
                _5561 <= _414;
    end
    assign _5552 = 4'b0100;
    assign _5553 = _166 == _5552;
    assign _5554 = _5508 & _5553;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5555 <= _2273;
        else
            if (_5554)
                _5555 <= _414;
    end
    assign _5546 = 4'b0011;
    assign _5547 = _166 == _5546;
    assign _5548 = _5508 & _5547;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5549 <= _2273;
        else
            if (_5548)
                _5549 <= _414;
    end
    assign _5540 = 4'b0010;
    assign _5541 = _166 == _5540;
    assign _5542 = _5508 & _5541;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5543 <= _2273;
        else
            if (_5542)
                _5543 <= _414;
    end
    assign _5535 = _166 == _3529;
    assign _5536 = _5508 & _5535;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5537 <= _2273;
        else
            if (_5536)
                _5537 <= _414;
    end
    assign _5515 = f_rx_rc[3:0];
    assign _5516 = _5514 + _5515;
    assign _5510 = _166 + _3529;
    assign _5511 = _5508 ? _5510 : _166;
    assign _5517 = _412 ? _5516 : _5511;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5520 <= _3269;
        else
            _5520 <= _5517;
    end
    assign _166 = _5520;
    assign _5529 = _166 == _3269;
    assign _5530 = _5508 & _5529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5531 <= _2273;
        else
            if (_5530)
                _5531 <= _414;
    end
    assign _5524 = _5514 + _3529;
    assign _5525 = _5522 ? _5524 : _5514;
    assign _167 = _5525;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5514 <= _3269;
        else
            _5514 <= _167;
    end
    always @* begin
        case (_5514)
        0:
            _5622 = _5531;
        1:
            _5622 = _5537;
        2:
            _5622 = _5543;
        3:
            _5622 = _5549;
        4:
            _5622 = _5555;
        5:
            _5622 = _5561;
        6:
            _5622 = _5567;
        7:
            _5622 = _5573;
        8:
            _5622 = _5579;
        9:
            _5622 = _5585;
        10:
            _5622 = _5591;
        11:
            _5622 = _5597;
        12:
            _5622 = _5603;
        13:
            _5622 = _5609;
        14:
            _5622 = _5615;
        default:
            _5622 = _5621;
        endcase
    end
    assign _5623 = 32'b00000000000000000000000000000001;
    assign _5624 = ts_reg + _5623;
    assign _171 = _5624;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            ts_reg <= _4186;
        else
            ts_reg <= _171;
    end
    assign _4188 = { _4169,
                     f_unexp_now };
    assign _4190 = f_amb_now ? _3355 : _4188;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4193 <= _3355;
        else
            _4193 <= _4190;
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4183 <= _3264;
        else
            _4183 <= f_viol_now;
    end
    assign _5709 = ~ _5708;
    assign f_cmp_no = _5709;
    assign _4194 = { gnd,
                     f_cmp_no };
    assign _4195 = f_cmp_fire ? _4194 : f_winner;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4198 <= _3355;
        else
            _4198 <= _4195;
    end
    assign _4151 = _2027 | f_cmp_fire;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4154 <= _3264;
        else
            _4154 <= _4151;
    end
    assign _5716 = f_slot ? x_o6 : x_v6;
    assign _5715 = f_slot ? x_o5 : x_v5;
    assign _5714 = f_slot ? x_o4 : x_v4;
    assign _5713 = f_slot ? x_o3 : x_v3;
    assign _5717 = { _5713,
                     _5714,
                     _5715,
                     _5716 };
    assign _5718 = _5717[51:51];
    assign _5710 = f_slot ? x_o0 : x_v0;
    assign _5712 = _5710 == _3331;
    assign _5719 = _5712 & _5718;
    assign _5720 = f_slot ? x_o2 : x_v2;
    assign _5724 = f_slot ? x_o0 : x_v0;
    assign _5726 = _5724 == _2427;
    assign _5721 = f_slot ? x_o0 : x_v0;
    assign _5723 = _5721 == _2335;
    assign _5727 = _5723 | _5726;
    assign _5728 = f_slot ? x_o0 : x_v0;
    assign _5730 = _5728 == _3355;
    assign _5731 = ~ _5730;
    assign _6002 = _188 & _4092;
    assign _6003 = ~ _6002;
    assign _4120 = ~ _4118;
    assign _4121 = _4120 & _182;
    assign _5986 = _5982 == _3331;
    assign _5982 = _2177[1:0];
    assign _5984 = _5982 == _2335;
    assign _5987 = _5984 | _5986;
    assign _5980 = _5976 == _3331;
    assign _5976 = _2177[3:2];
    assign _5978 = _5976 == _2335;
    assign _5981 = _5978 | _5980;
    assign _5974 = _5970 == _3331;
    assign _5970 = _2177[5:4];
    assign _5972 = _5970 == _2335;
    assign _5975 = _5972 | _5974;
    assign _5968 = _5964 == _3331;
    assign _5964 = _2177[7:6];
    assign _5966 = _5964 == _2335;
    assign _5969 = _5966 | _5968;
    assign _5962 = _5958 == _3331;
    assign _5958 = _2177[9:8];
    assign _5960 = _5958 == _2335;
    assign _5963 = _5960 | _5962;
    assign _5956 = _5952 == _3331;
    assign _5952 = _2177[11:10];
    assign _5954 = _5952 == _2335;
    assign _5957 = _5954 | _5956;
    assign _5950 = _5946 == _3331;
    assign _5946 = _2177[13:12];
    assign _5948 = _5946 == _2335;
    assign _5951 = _5948 | _5950;
    assign _5944 = _5940 == _3331;
    assign _5940 = _2177[15:14];
    assign _5942 = _5940 == _2335;
    assign _5945 = _5942 | _5944;
    assign _5988 = { _5945,
                     _5951,
                     _5957,
                     _5963,
                     _5969,
                     _5975,
                     _5981,
                     _5987 };
    assign _5936 = _5932 == _3331;
    assign _5932 = _2142[1:0];
    assign _5934 = _5932 == _2335;
    assign _5937 = _5934 | _5936;
    assign _5930 = _5926 == _3331;
    assign _5926 = _2142[3:2];
    assign _5928 = _5926 == _2335;
    assign _5931 = _5928 | _5930;
    assign _5924 = _5920 == _3331;
    assign _5920 = _2142[5:4];
    assign _5922 = _5920 == _2335;
    assign _5925 = _5922 | _5924;
    assign _5918 = _5914 == _3331;
    assign _5914 = _2142[7:6];
    assign _5916 = _5914 == _2335;
    assign _5919 = _5916 | _5918;
    assign _5912 = _5908 == _3331;
    assign _5908 = _2142[9:8];
    assign _5910 = _5908 == _2335;
    assign _5913 = _5910 | _5912;
    assign _5906 = _5902 == _3331;
    assign _5902 = _2142[11:10];
    assign _5904 = _5902 == _2335;
    assign _5907 = _5904 | _5906;
    assign _5900 = _5896 == _3331;
    assign _5896 = _2142[13:12];
    assign _5898 = _5896 == _2335;
    assign _5901 = _5898 | _5900;
    assign _5894 = _5890 == _3331;
    assign _5890 = _2142[15:14];
    assign _5892 = _5890 == _2335;
    assign _5895 = _5892 | _5894;
    assign _5938 = { _5895,
                     _5901,
                     _5907,
                     _5913,
                     _5919,
                     _5925,
                     _5931,
                     _5937 };
    assign _5887 = _5883 == _3331;
    assign _5883 = _2108[1:0];
    assign _5885 = _5883 == _2335;
    assign _5888 = _5885 | _5887;
    assign _5881 = _5877 == _3331;
    assign _5877 = _2108[3:2];
    assign _5879 = _5877 == _2335;
    assign _5882 = _5879 | _5881;
    assign _5875 = _5871 == _3331;
    assign _5871 = _2108[5:4];
    assign _5873 = _5871 == _2335;
    assign _5876 = _5873 | _5875;
    assign _5869 = _5865 == _3331;
    assign _5865 = _2108[7:6];
    assign _5867 = _5865 == _2335;
    assign _5870 = _5867 | _5869;
    assign _5863 = _5859 == _3331;
    assign _5859 = _2108[9:8];
    assign _5861 = _5859 == _2335;
    assign _5864 = _5861 | _5863;
    assign _5857 = _5853 == _3331;
    assign _5853 = _2108[11:10];
    assign _5855 = _5853 == _2335;
    assign _5858 = _5855 | _5857;
    assign _5851 = _5847 == _3331;
    assign _5847 = _2108[13:12];
    assign _5849 = _5847 == _2335;
    assign _5852 = _5849 | _5851;
    assign _5845 = _5841 == _3331;
    assign _5841 = _2108[15:14];
    assign _5843 = _5841 == _2335;
    assign _5846 = _5843 | _5845;
    assign _5889 = { _5846,
                     _5852,
                     _5858,
                     _5864,
                     _5870,
                     _5876,
                     _5882,
                     _5888 };
    assign _5838 = _5834 == _3331;
    assign _5834 = _2074[1:0];
    assign _5836 = _5834 == _2335;
    assign _5839 = _5836 | _5838;
    assign _5832 = _5828 == _3331;
    assign _5828 = _2074[3:2];
    assign _5830 = _5828 == _2335;
    assign _5833 = _5830 | _5832;
    assign _5826 = _5822 == _3331;
    assign _5822 = _2074[5:4];
    assign _5824 = _5822 == _2335;
    assign _5827 = _5824 | _5826;
    assign _5820 = _5816 == _3331;
    assign _5816 = _2074[7:6];
    assign _5818 = _5816 == _2335;
    assign _5821 = _5818 | _5820;
    assign _5814 = _5810 == _3331;
    assign _5810 = _2074[9:8];
    assign _5812 = _5810 == _2335;
    assign _5815 = _5812 | _5814;
    assign _5808 = _5804 == _3331;
    assign _5804 = _2074[11:10];
    assign _5806 = _5804 == _2335;
    assign _5809 = _5806 | _5808;
    assign _5802 = _5798 == _3331;
    assign _5798 = _2074[13:12];
    assign _5800 = _5798 == _2335;
    assign _5803 = _5800 | _5802;
    assign _5796 = _5792 == _3331;
    assign _5792 = _2074[15:14];
    assign _5794 = _5792 == _2335;
    assign _5797 = _5794 | _5796;
    assign _5840 = { _5797,
                     _5803,
                     _5809,
                     _5815,
                     _5821,
                     _5827,
                     _5833,
                     _5839 };
    assign _5789 = _5785 == _3331;
    assign _5785 = _2040[1:0];
    assign _5787 = _5785 == _2335;
    assign _5790 = _5787 | _5789;
    assign _5783 = _5779 == _3331;
    assign _5779 = _2040[3:2];
    assign _5781 = _5779 == _2335;
    assign _5784 = _5781 | _5783;
    assign _5777 = _5773 == _3331;
    assign _5773 = _2040[5:4];
    assign _5775 = _5773 == _2335;
    assign _5778 = _5775 | _5777;
    assign _5771 = _5767 == _3331;
    assign _5767 = _2040[7:6];
    assign _5769 = _5767 == _2335;
    assign _5772 = _5769 | _5771;
    assign _5765 = _5761 == _3331;
    assign _5761 = _2040[9:8];
    assign _5763 = _5761 == _2335;
    assign _5766 = _5763 | _5765;
    assign _5759 = _5755 == _3331;
    assign _5755 = _2040[11:10];
    assign _5757 = _5755 == _2335;
    assign _5760 = _5757 | _5759;
    assign _5753 = _5749 == _3331;
    assign _5749 = _2040[13:12];
    assign _5751 = _5749 == _2335;
    assign _5754 = _5751 | _5753;
    assign _5747 = _5743 == _3331;
    assign _5743 = _2040[15:14];
    assign _5745 = _5743 == _2335;
    assign _5748 = _5745 | _5747;
    assign _5791 = { _5748,
                     _5754,
                     _5760,
                     _5766,
                     _5772,
                     _5778,
                     _5784,
                     _5790 };
    always @* begin
        case (f_winner)
        0:
            _5939 = _5791;
        1:
            _5939 = _5840;
        2:
            _5939 = _5889;
        default:
            _5939 = _5938;
        endcase
    end
    assign _5989 = f_entry_now ? _5988 : _5939;
    assign _5990 = _5989 & f_a_mask;
    assign _5741 = ~ f_a_mask;
    assign _5742 = _183 & _5741;
    assign _5991 = _5742 | _5990;
    assign _5993 = _5991 | _5992;
    assign _5734 = ~ f_slot;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _5735 <= _2273;
        else
            if (_5734)
                _5735 <= _184;
    end
    assign _182 = _5735;
    assign _5736 = f_slot ? _185 : _182;
    assign _183 = _5736;
    assign _5994 = _5739 ? _5993 : _183;
    assign _5996 = f_stop_me ? _2273 : _5994;
    assign _5998 = f_start_ok ? _2273 : _5996;
    assign _184 = _5998;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6001 <= _2273;
        else
            if (f_slot)
                _6001 <= _184;
    end
    assign _185 = _6001;
    assign _4115 = { _665,
                     _665 };
    assign _4116 = { _4115,
                     _4115 };
    assign _4117 = { _4116,
                     _4116 };
    assign _4118 = _667 & _4117;
    assign _4119 = _4118 & _185;
    assign f_poe = _4119 | _4121;
    assign _6004 = f_poe & _6003;
    assign _188 = host_open_drain;
    assign _9464 = ~ _188;
    always @* begin
        case (_4081)
        0:
            _4090 = f_lane0_ck;
        1:
            _4090 = f_lane1_ck;
        default:
            _4090 = _4082;
        endcase
    end
    assign _4088 = f_lane1_out & _4082;
    assign _4087 = ~ f_lane1_out;
    assign _4085 = ~ f_lane0_out;
    assign _4086 = _4085 & _4082;
    assign _4084 = f_lane0_out & _4082;
    assign _4083 = ~ f_lane0_out;
    assign _4082 = f_pout[0:0];
    assign _4081 = _669[2:0];
    always @* begin
        case (_4081)
        0:
            _4089 = _4082;
        1:
            _4089 = f_lane0_out;
        2:
            _4089 = _4083;
        3:
            _4089 = _4084;
        4:
            _4089 = _4086;
        5:
            _4089 = f_lane1_out;
        6:
            _4089 = _4087;
        default:
            _4089 = _4088;
        endcase
    end
    assign _4080 = _671[0:0];
    assign _4091 = _4080 ? _4090 : _4089;
    always @* begin
        case (_4069)
        0:
            _4078 = f_lane0_ck;
        1:
            _4078 = f_lane1_ck;
        default:
            _4078 = _4070;
        endcase
    end
    assign _4076 = f_lane1_out & _4070;
    assign _4075 = ~ f_lane1_out;
    assign _4073 = ~ f_lane0_out;
    assign _4074 = _4073 & _4070;
    assign _4072 = f_lane0_out & _4070;
    assign _4071 = ~ f_lane0_out;
    assign _4070 = f_pout[1:1];
    assign _4069 = _669[5:3];
    always @* begin
        case (_4069)
        0:
            _4077 = _4070;
        1:
            _4077 = f_lane0_out;
        2:
            _4077 = _4071;
        3:
            _4077 = _4072;
        4:
            _4077 = _4074;
        5:
            _4077 = f_lane1_out;
        6:
            _4077 = _4075;
        default:
            _4077 = _4076;
        endcase
    end
    assign _4068 = _671[1:1];
    assign _4079 = _4068 ? _4078 : _4077;
    always @* begin
        case (_4057)
        0:
            _4066 = f_lane0_ck;
        1:
            _4066 = f_lane1_ck;
        default:
            _4066 = _4058;
        endcase
    end
    assign _4064 = f_lane1_out & _4058;
    assign _4063 = ~ f_lane1_out;
    assign _4061 = ~ f_lane0_out;
    assign _4062 = _4061 & _4058;
    assign _4060 = f_lane0_out & _4058;
    assign _4059 = ~ f_lane0_out;
    assign _4058 = f_pout[2:2];
    assign _4057 = _669[8:6];
    always @* begin
        case (_4057)
        0:
            _4065 = _4058;
        1:
            _4065 = f_lane0_out;
        2:
            _4065 = _4059;
        3:
            _4065 = _4060;
        4:
            _4065 = _4062;
        5:
            _4065 = f_lane1_out;
        6:
            _4065 = _4063;
        default:
            _4065 = _4064;
        endcase
    end
    assign _4056 = _671[2:2];
    assign _4067 = _4056 ? _4066 : _4065;
    always @* begin
        case (_4045)
        0:
            _4054 = f_lane0_ck;
        1:
            _4054 = f_lane1_ck;
        default:
            _4054 = _4046;
        endcase
    end
    assign _4052 = f_lane1_out & _4046;
    assign _4051 = ~ f_lane1_out;
    assign _4049 = ~ f_lane0_out;
    assign _4050 = _4049 & _4046;
    assign _4048 = f_lane0_out & _4046;
    assign _4047 = ~ f_lane0_out;
    assign _4046 = f_pout[3:3];
    assign _4045 = _669[11:9];
    always @* begin
        case (_4045)
        0:
            _4053 = _4046;
        1:
            _4053 = f_lane0_out;
        2:
            _4053 = _4047;
        3:
            _4053 = _4048;
        4:
            _4053 = _4050;
        5:
            _4053 = f_lane1_out;
        6:
            _4053 = _4051;
        default:
            _4053 = _4052;
        endcase
    end
    assign _4044 = _671[3:3];
    assign _4055 = _4044 ? _4054 : _4053;
    always @* begin
        case (_4033)
        0:
            _4042 = f_lane0_ck;
        1:
            _4042 = f_lane1_ck;
        default:
            _4042 = _4034;
        endcase
    end
    assign _4040 = f_lane1_out & _4034;
    assign _4039 = ~ f_lane1_out;
    assign _4037 = ~ f_lane0_out;
    assign _4038 = _4037 & _4034;
    assign _4036 = f_lane0_out & _4034;
    assign _4035 = ~ f_lane0_out;
    assign _4034 = f_pout[4:4];
    assign _4033 = _669[14:12];
    always @* begin
        case (_4033)
        0:
            _4041 = _4034;
        1:
            _4041 = f_lane0_out;
        2:
            _4041 = _4035;
        3:
            _4041 = _4036;
        4:
            _4041 = _4038;
        5:
            _4041 = f_lane1_out;
        6:
            _4041 = _4039;
        default:
            _4041 = _4040;
        endcase
    end
    assign _4032 = _671[4:4];
    assign _4043 = _4032 ? _4042 : _4041;
    always @* begin
        case (_4021)
        0:
            _4030 = f_lane0_ck;
        1:
            _4030 = f_lane1_ck;
        default:
            _4030 = _4022;
        endcase
    end
    assign _4028 = f_lane1_out & _4022;
    assign _4027 = ~ f_lane1_out;
    assign _4025 = ~ f_lane0_out;
    assign _4026 = _4025 & _4022;
    assign _4024 = f_lane0_out & _4022;
    assign _4023 = ~ f_lane0_out;
    assign _4022 = f_pout[5:5];
    assign _4021 = _669[17:15];
    always @* begin
        case (_4021)
        0:
            _4029 = _4022;
        1:
            _4029 = f_lane0_out;
        2:
            _4029 = _4023;
        3:
            _4029 = _4024;
        4:
            _4029 = _4026;
        5:
            _4029 = f_lane1_out;
        6:
            _4029 = _4027;
        default:
            _4029 = _4028;
        endcase
    end
    assign _4020 = _671[5:5];
    assign _4031 = _4020 ? _4030 : _4029;
    always @* begin
        case (_4009)
        0:
            _4018 = f_lane0_ck;
        1:
            _4018 = f_lane1_ck;
        default:
            _4018 = _4010;
        endcase
    end
    assign _4016 = f_lane1_out & _4010;
    assign _4015 = ~ f_lane1_out;
    assign _4013 = ~ f_lane0_out;
    assign _4014 = _4013 & _4010;
    assign _4012 = f_lane0_out & _4010;
    assign _4011 = ~ f_lane0_out;
    assign _4010 = f_pout[6:6];
    assign _4009 = _669[20:18];
    always @* begin
        case (_4009)
        0:
            _4017 = _4010;
        1:
            _4017 = f_lane0_out;
        2:
            _4017 = _4011;
        3:
            _4017 = _4012;
        4:
            _4017 = _4014;
        5:
            _4017 = f_lane1_out;
        6:
            _4017 = _4015;
        default:
            _4017 = _4016;
        endcase
    end
    assign _4008 = _671[6:6];
    assign _4019 = _4008 ? _4018 : _4017;
    assign _6023 = _3226 & _190;
    assign _190 = host_lane1_cpha;
    assign _6021 = ~ _190;
    assign _6022 = f_strobe1 ? _6021 : _4004;
    assign _6024 = _6012 ? _6023 : _6022;
    assign _6026 = _6007 ? _3264 : _6024;
    assign _191 = _6026;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4004 <= _3264;
        else
            _4004 <= _191;
    end
    assign _193 = host_lane1_cpol;
    assign f_lane1_ck = _193 ^ _4004;
    assign _6045 = _2868 & _195;
    assign _195 = host_lane0_cpha;
    assign _6043 = ~ _195;
    assign _6044 = f_strobe0 ? _6043 : _4000;
    assign _6046 = _6034 ? _6045 : _6044;
    assign _6048 = _6029 ? _3264 : _6046;
    assign _196 = _6048;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _4000 <= _3264;
        else
            _4000 <= _196;
    end
    assign _198 = host_lane0_cpol;
    assign f_lane0_ck = _198 ^ _4000;
    always @* begin
        case (_3981)
        0:
            _4006 = f_lane0_ck;
        1:
            _4006 = f_lane1_ck;
        default:
            _4006 = _3990;
        endcase
    end
    assign _3996 = f_lane1_out & _3990;
    assign _3995 = ~ f_lane1_out;
    assign _3993 = ~ f_lane0_out;
    assign _3994 = _3993 & _3990;
    assign _3992 = f_lane0_out & _3990;
    assign _3991 = ~ f_lane0_out;
    assign _3987 = ~ _3985;
    assign _3988 = _3987 & _199;
    assign _9452 = _9451[3:0];
    assign _9454 = { _9452,
                     _3269 };
    assign _9448 = _9447[5:0];
    assign _9450 = { _9448,
                     _3355 };
    assign _9444 = f_tx_sr[6:0];
    assign _9446 = { _9444,
                     _3264 };
    assign _9443 = f_w_tx_pin[0:0];
    assign _9447 = _9443 ? _9446 : f_tx_sr;
    assign _9442 = f_w_tx_pin[1:1];
    assign _9451 = _9442 ? _9450 : _9447;
    assign _9441 = f_w_tx_pin[2:2];
    assign _9455 = _9441 ? _9454 : _9451;
    assign _9456 = _9455 & _5992;
    assign _2256 = _2255[3:0];
    assign _2258 = { _2256,
                     _3269 };
    assign _2252 = _2251[5:0];
    assign _2254 = { _2252,
                     _3355 };
    assign _2248 = _2247[6:0];
    assign _2250 = { _2248,
                     _3264 };
    assign _2245 = 8'b00001111;
    assign _2244 = 8'b00000011;
    always @* begin
        case (_2242)
        0:
            _2247 = _3821;
        1:
            _2247 = _2244;
        2:
            _2247 = _2245;
        default:
            _2247 = _3817;
        endcase
    end
    assign _2227 = f_w_tx_pin[0:0];
    assign _2251 = _2227 ? _2250 : _2247;
    assign _2226 = f_w_tx_pin[1:1];
    assign _2255 = _2226 ? _2254 : _2251;
    assign _2225 = f_w_tx_pin[2:2];
    assign _2259 = _2225 ? _2258 : _2255;
    assign _2212 = ~ f_entry_now;
    assign f_a_tx_en = _2212 & _2217;
    assign _2260 = f_a_tx_en ? _2259 : _2273;
    assign _5992 = _2260 & _2270;
    assign _9439 = ~ _5992;
    assign _9432 = _2177[1:0];
    assign _9434 = _9432 == _3331;
    assign _9429 = _2177[3:2];
    assign _9431 = _9429 == _3331;
    assign _9426 = _2177[5:4];
    assign _9428 = _9426 == _3331;
    assign _9423 = _2177[7:6];
    assign _9425 = _9423 == _3331;
    assign _9420 = _2177[9:8];
    assign _9422 = _9420 == _3331;
    assign _9417 = _2177[11:10];
    assign _9419 = _9417 == _3331;
    assign _9414 = _2177[13:12];
    assign _9416 = _9414 == _3331;
    assign _9411 = _2177[15:14];
    assign _9413 = _9411 == _3331;
    assign _9435 = { _9413,
                     _9416,
                     _9419,
                     _9422,
                     _9425,
                     _9428,
                     _9431,
                     _9434 };
    assign _9406 = _2142[1:0];
    assign _9408 = _9406 == _3331;
    assign _9403 = _2142[3:2];
    assign _9405 = _9403 == _3331;
    assign _9400 = _2142[5:4];
    assign _9402 = _9400 == _3331;
    assign _9397 = _2142[7:6];
    assign _9399 = _9397 == _3331;
    assign _9394 = _2142[9:8];
    assign _9396 = _9394 == _3331;
    assign _9391 = _2142[11:10];
    assign _9393 = _9391 == _3331;
    assign _9388 = _2142[13:12];
    assign _9390 = _9388 == _3331;
    assign _9385 = _2142[15:14];
    assign _9387 = _9385 == _3331;
    assign _9409 = { _9387,
                     _9390,
                     _9393,
                     _9396,
                     _9399,
                     _9402,
                     _9405,
                     _9408 };
    assign _9381 = _2108[1:0];
    assign _9383 = _9381 == _3331;
    assign _9378 = _2108[3:2];
    assign _9380 = _9378 == _3331;
    assign _9375 = _2108[5:4];
    assign _9377 = _9375 == _3331;
    assign _9372 = _2108[7:6];
    assign _9374 = _9372 == _3331;
    assign _9369 = _2108[9:8];
    assign _9371 = _9369 == _3331;
    assign _9366 = _2108[11:10];
    assign _9368 = _9366 == _3331;
    assign _9363 = _2108[13:12];
    assign _9365 = _9363 == _3331;
    assign _9360 = _2108[15:14];
    assign _9362 = _9360 == _3331;
    assign _9384 = { _9362,
                     _9365,
                     _9368,
                     _9371,
                     _9374,
                     _9377,
                     _9380,
                     _9383 };
    assign _9356 = _2074[1:0];
    assign _9358 = _9356 == _3331;
    assign _9353 = _2074[3:2];
    assign _9355 = _9353 == _3331;
    assign _9350 = _2074[5:4];
    assign _9352 = _9350 == _3331;
    assign _9347 = _2074[7:6];
    assign _9349 = _9347 == _3331;
    assign _9344 = _2074[9:8];
    assign _9346 = _9344 == _3331;
    assign _9341 = _2074[11:10];
    assign _9343 = _9341 == _3331;
    assign _9338 = _2074[13:12];
    assign _9340 = _9338 == _3331;
    assign _9335 = _2074[15:14];
    assign _9337 = _9335 == _3331;
    assign _9359 = { _9337,
                     _9340,
                     _9343,
                     _9346,
                     _9349,
                     _9352,
                     _9355,
                     _9358 };
    assign _9331 = _2040[1:0];
    assign _9333 = _9331 == _3331;
    assign _9328 = _2040[3:2];
    assign _9330 = _9328 == _3331;
    assign _9325 = _2040[5:4];
    assign _9327 = _9325 == _3331;
    assign _9322 = _2040[7:6];
    assign _9324 = _9322 == _3331;
    assign _9319 = _2040[9:8];
    assign _9321 = _9319 == _3331;
    assign _9316 = _2040[11:10];
    assign _9318 = _9316 == _3331;
    assign _9313 = _2040[13:12];
    assign _9315 = _9313 == _3331;
    assign _9310 = _2040[15:14];
    assign _9312 = _9310 == _3331;
    assign _9334 = { _9312,
                     _9315,
                     _9318,
                     _9321,
                     _9324,
                     _9327,
                     _9330,
                     _9333 };
    always @* begin
        case (f_winner)
        0:
            _9410 = _9334;
        1:
            _9410 = _9359;
        2:
            _9410 = _9384;
        default:
            _9410 = _9409;
        endcase
    end
    assign _9436 = f_entry_now ? _9435 : _9410;
    assign _9437 = _9436 & f_a_mask;
    assign _2265 = { f_slot,
                     f_slot };
    assign _2266 = { _2265,
                     _2265 };
    assign _2267 = { _2266,
                     _2266 };
    assign _2268 = _667 ^ _2267;
    assign _2262 = { _665,
                     _665 };
    assign _2263 = { _2262,
                     _2262 };
    assign _2264 = { _2263,
                     _2263 };
    assign _2269 = _2264 & _2268;
    assign _2270 = ~ _2269;
    assign _2206 = _2177[1:0];
    assign _2208 = _2206 == _3355;
    assign _2209 = ~ _2208;
    assign _2202 = _2177[3:2];
    assign _2204 = _2202 == _3355;
    assign _2205 = ~ _2204;
    assign _2198 = _2177[5:4];
    assign _2200 = _2198 == _3355;
    assign _2201 = ~ _2200;
    assign _2194 = _2177[7:6];
    assign _2196 = _2194 == _3355;
    assign _2197 = ~ _2196;
    assign _2190 = _2177[9:8];
    assign _2192 = _2190 == _3355;
    assign _2193 = ~ _2192;
    assign _2186 = _2177[11:10];
    assign _2188 = _2186 == _3355;
    assign _2189 = ~ _2188;
    assign _2182 = _2177[13:12];
    assign _2184 = _2182 == _3355;
    assign _2185 = ~ _2184;
    assign _2177 = f_rec[15:0];
    assign _2178 = _2177[15:14];
    assign _2180 = _2178 == _3355;
    assign _2181 = ~ _2180;
    assign _2210 = { _2181,
                     _2185,
                     _2189,
                     _2193,
                     _2197,
                     _2201,
                     _2205,
                     _2209 };
    assign _2171 = _2142[1:0];
    assign _2173 = _2171 == _3355;
    assign _2174 = ~ _2173;
    assign _2167 = _2142[3:2];
    assign _2169 = _2167 == _3355;
    assign _2170 = ~ _2169;
    assign _2163 = _2142[5:4];
    assign _2165 = _2163 == _3355;
    assign _2166 = ~ _2165;
    assign _2159 = _2142[7:6];
    assign _2161 = _2159 == _3355;
    assign _2162 = ~ _2161;
    assign _2155 = _2142[9:8];
    assign _2157 = _2155 == _3355;
    assign _2158 = ~ _2157;
    assign _2151 = _2142[11:10];
    assign _2153 = _2151 == _3355;
    assign _2154 = ~ _2153;
    assign _2147 = _2142[13:12];
    assign _2149 = _2147 == _3355;
    assign _2150 = ~ _2149;
    assign _2142 = _1345[77:62];
    assign _2143 = _2142[15:14];
    assign _2145 = _2143 == _3355;
    assign _2146 = ~ _2145;
    assign _2175 = { _2146,
                     _2150,
                     _2154,
                     _2158,
                     _2162,
                     _2166,
                     _2170,
                     _2174 };
    assign _2137 = _2108[1:0];
    assign _2139 = _2137 == _3355;
    assign _2140 = ~ _2139;
    assign _2133 = _2108[3:2];
    assign _2135 = _2133 == _3355;
    assign _2136 = ~ _2135;
    assign _2129 = _2108[5:4];
    assign _2131 = _2129 == _3355;
    assign _2132 = ~ _2131;
    assign _2125 = _2108[7:6];
    assign _2127 = _2125 == _3355;
    assign _2128 = ~ _2127;
    assign _2121 = _2108[9:8];
    assign _2123 = _2121 == _3355;
    assign _2124 = ~ _2123;
    assign _2117 = _2108[11:10];
    assign _2119 = _2117 == _3355;
    assign _2120 = ~ _2119;
    assign _2113 = _2108[13:12];
    assign _2115 = _2113 == _3355;
    assign _2116 = ~ _2115;
    assign _2108 = _1333[77:62];
    assign _2109 = _2108[15:14];
    assign _2111 = _2109 == _3355;
    assign _2112 = ~ _2111;
    assign _2141 = { _2112,
                     _2116,
                     _2120,
                     _2124,
                     _2128,
                     _2132,
                     _2136,
                     _2140 };
    assign _2103 = _2074[1:0];
    assign _2105 = _2103 == _3355;
    assign _2106 = ~ _2105;
    assign _2099 = _2074[3:2];
    assign _2101 = _2099 == _3355;
    assign _2102 = ~ _2101;
    assign _2095 = _2074[5:4];
    assign _2097 = _2095 == _3355;
    assign _2098 = ~ _2097;
    assign _2091 = _2074[7:6];
    assign _2093 = _2091 == _3355;
    assign _2094 = ~ _2093;
    assign _2087 = _2074[9:8];
    assign _2089 = _2087 == _3355;
    assign _2090 = ~ _2089;
    assign _2083 = _2074[11:10];
    assign _2085 = _2083 == _3355;
    assign _2086 = ~ _2085;
    assign _2079 = _2074[13:12];
    assign _2081 = _2079 == _3355;
    assign _2082 = ~ _2081;
    assign _2074 = _1324[77:62];
    assign _2075 = _2074[15:14];
    assign _2077 = _2075 == _3355;
    assign _2078 = ~ _2077;
    assign _2107 = { _2078,
                     _2082,
                     _2086,
                     _2090,
                     _2094,
                     _2098,
                     _2102,
                     _2106 };
    assign _2069 = _2040[1:0];
    assign _2071 = _2069 == _3355;
    assign _2072 = ~ _2071;
    assign _2065 = _2040[3:2];
    assign _2067 = _2065 == _3355;
    assign _2068 = ~ _2067;
    assign _2061 = _2040[5:4];
    assign _2063 = _2061 == _3355;
    assign _2064 = ~ _2063;
    assign _2057 = _2040[7:6];
    assign _2059 = _2057 == _3355;
    assign _2060 = ~ _2059;
    assign _2053 = _2040[9:8];
    assign _2055 = _2053 == _3355;
    assign _2056 = ~ _2055;
    assign _2049 = _2040[11:10];
    assign _2051 = _2049 == _3355;
    assign _2052 = ~ _2051;
    assign _2045 = _2040[13:12];
    assign _2047 = _2045 == _3355;
    assign _2048 = ~ _2047;
    assign _2040 = _681[77:62];
    assign _2041 = _2040[15:14];
    assign _2043 = _2041 == _3355;
    assign _2044 = ~ _2043;
    assign _2073 = { _2044,
                     _2048,
                     _2052,
                     _2056,
                     _2060,
                     _2064,
                     _2068,
                     _2072 };
    always @* begin
        case (f_winner)
        0:
            _2176 = _2073;
        1:
            _2176 = _2107;
        2:
            _2176 = _2141;
        default:
            _2176 = _2175;
        endcase
    end
    assign _2211 = f_entry_now ? _2210 : _2176;
    assign f_a_mask = _2211 & _2270;
    assign _9308 = ~ f_a_mask;
    assign _9309 = _200 & _9308;
    assign _9438 = _9309 | _9437;
    assign _9440 = _9438 & _9439;
    assign _9457 = _9440 | _9456;
    assign _6051 = ~ f_slot;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6052 <= _2273;
        else
            if (_6051)
                _6052 <= _662;
    end
    assign _199 = _6052;
    assign _6053 = f_slot ? _663 : _199;
    assign _200 = _6053;
    assign _2030 = _226 == _3355;
    assign f_drive = _2030 | _1257;
    assign _5739 = f_act_en & f_drive;
    assign _9458 = _5739 ? _9457 : _200;
    assign _2487 = _2486 & _665;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2490 <= _3264;
        else
            _2490 <= _2487;
    end
    assign _2491 = f_slot & _2490;
    assign _2481 = _2480 & f_slot;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2484 <= _3264;
        else
            _2484 <= _2481;
    end
    assign _202 = host_cover_en;
    assign _204 = host_trace_en;
    assign _2478 = _204 & _202;
    assign _2479 = ~ _2478;
    assign _2470 = { gnd,
                     _2458 };
    assign _2469 = { gnd,
                     _2465 };
    assign _2471 = _2469 + _2470;
    assign _2472 = _2449 < _2471;
    assign _2473 = ~ _2472;
    assign _2466 = _2465 < _2442;
    assign _2467 = ~ _2466;
    assign _2460 = { gnd,
                     _309 };
    assign _2461 = _2460 < _2458;
    assign _2455 = { gnd,
                     _305 };
    assign _2459 = _2455 < _2458;
    assign _2462 = _2459 & _2461;
    assign _2468 = _2462 & _2467;
    assign _2474 = _2468 & _2473;
    assign _2454 = ~ _665;
    assign _2475 = _2454 | _2474;
    assign _2450 = { gnd,
                     _2442 };
    assign _2451 = _2449 < _2450;
    assign _2452 = ~ _2451;
    assign _2444 = { gnd,
                     _311 };
    assign _2445 = _2444 < _2442;
    assign _2439 = { gnd,
                     _307 };
    assign _2443 = _2439 < _2442;
    assign _2446 = _2443 & _2445;
    assign _2453 = _2446 & _2452;
    assign _2476 = _2453 & _2475;
    assign _206 = host_crc_expect;
    assign _9299 = 32'b11111111111111111111111111111111;
    assign _6168 = 32'b11101101101110001000001100100000;
    assign _6166 = _6160[31:1];
    assign _6167 = { _3264,
                     _6166 };
    assign _6169 = _6167 ^ _6168;
    assign _6163 = _6160[31:1];
    assign _6164 = { _3264,
                     _6163 };
    assign _6156 = _6150[31:1];
    assign _6157 = { _3264,
                     _6156 };
    assign _6159 = _6157 ^ _6168;
    assign _6153 = _6150[31:1];
    assign _6154 = { _3264,
                     _6153 };
    assign _6146 = _6140[31:1];
    assign _6147 = { _3264,
                     _6146 };
    assign _6149 = _6147 ^ _6168;
    assign _6143 = _6140[31:1];
    assign _6144 = { _3264,
                     _6143 };
    assign _6136 = _6130[31:1];
    assign _6137 = { _3264,
                     _6136 };
    assign _6139 = _6137 ^ _6168;
    assign _6133 = _6130[31:1];
    assign _6134 = { _3264,
                     _6133 };
    assign _6126 = _6120[31:1];
    assign _6127 = { _3264,
                     _6126 };
    assign _6129 = _6127 ^ _6168;
    assign _6123 = _6120[31:1];
    assign _6124 = { _3264,
                     _6123 };
    assign _6116 = _6110[31:1];
    assign _6117 = { _3264,
                     _6116 };
    assign _6119 = _6117 ^ _6168;
    assign _6113 = _6110[31:1];
    assign _6114 = { _3264,
                     _6113 };
    assign _6106 = _6100[31:1];
    assign _6107 = { _3264,
                     _6106 };
    assign _6109 = _6107 ^ _6168;
    assign _6103 = _6100[31:1];
    assign _6104 = { _3264,
                     _6103 };
    assign _6096 = _6090[31:1];
    assign _6097 = { _3264,
                     _6096 };
    assign _6099 = _6097 ^ _6168;
    assign _6093 = _6090[31:1];
    assign _6094 = { _3264,
                     _6093 };
    assign _6087 = _374[127:120];
    assign _6086 = _374[119:112];
    assign _6085 = _374[111:104];
    assign _6084 = _374[103:96];
    assign _6083 = _374[95:88];
    assign _6082 = _374[87:80];
    assign _6081 = _374[79:72];
    assign _6080 = _374[71:64];
    assign _6079 = _374[63:56];
    assign _6078 = _374[55:48];
    assign _6077 = _374[47:40];
    assign _6076 = _374[39:32];
    assign _6075 = _374[31:24];
    assign _6074 = _374[23:16];
    assign _6073 = _374[15:8];
    assign _6072 = _374[7:0];
    assign _6069 = f_sw_cnt[3:0];
    assign _6071 = _6069 - _3529;
    always @* begin
        case (_6071)
        0:
            _6088 = _6072;
        1:
            _6088 = _6073;
        2:
            _6088 = _6074;
        3:
            _6088 = _6075;
        4:
            _6088 = _6076;
        5:
            _6088 = _6077;
        6:
            _6088 = _6078;
        7:
            _6088 = _6079;
        8:
            _6088 = _6080;
        9:
            _6088 = _6081;
        10:
            _6088 = _6082;
        11:
            _6088 = _6083;
        12:
            _6088 = _6084;
        13:
            _6088 = _6085;
        14:
            _6088 = _6086;
        default:
            _6088 = _6087;
        endcase
    end
    assign _6089 = { _4604,
                     _6088 };
    assign _6066 = f_sw_cnt == _4651;
    assign _6067 = ~ _6066;
    assign _6171 = _6067 ? _6170 : _6061;
    assign _6061 = _6056 ? _9299 : _6059;
    assign _6172 = f_sweeping ? _6171 : _6061;
    assign _207 = _6172;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6059 <= _9299;
        else
            _6059 <= _207;
    end
    assign _6090 = _6059 ^ _6089;
    assign _6091 = _6090[0:0];
    assign _6100 = _6091 ? _6099 : _6094;
    assign _6101 = _6100[0:0];
    assign _6110 = _6101 ? _6109 : _6104;
    assign _6111 = _6110[0:0];
    assign _6120 = _6111 ? _6119 : _6114;
    assign _6121 = _6120[0:0];
    assign _6130 = _6121 ? _6129 : _6124;
    assign _6131 = _6130[0:0];
    assign _6140 = _6131 ? _6139 : _6134;
    assign _6141 = _6140[0:0];
    assign _6150 = _6141 ? _6149 : _6144;
    assign _6151 = _6150[0:0];
    assign _6160 = _6151 ? _6159 : _6154;
    assign _6161 = _6160[0:0];
    assign _6170 = _6161 ? _6169 : _6164;
    assign _9300 = _6170 ^ _9299;
    assign f_sw_match = _9300 == _206;
    assign _9302 = f_sw_last ? f_sw_match : _9298;
    assign _9304 = _9286 ? _3264 : _9302;
    assign _9293 = f_store_we | _209;
    assign _9294 = _9293 | f_spec_we;
    assign _9296 = _9294 ? _3264 : f_image_valid;
    assign _9298 = _6056 ? _3264 : _9296;
    assign f_sw_last = f_sw_cnt == _3404;
    assign _9289 = f_sw_last ? _3264 : _9282;
    assign _209 = host_crc_expect_we;
    assign _9283 = _656 | _609;
    assign _9284 = _9283 | _209;
    assign _9285 = _9284 | f_spec_we;
    assign _9286 = f_sweeping & _9285;
    assign _9291 = _9286 ? _3264 : _9289;
    assign _6055 = ~ f_sweeping;
    assign _3363 = x_o0 == _3355;
    assign _3361 = ~ _665;
    assign _3364 = _3361 | _3363;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9279 <= _3355;
        else
            _9279 <= x_o0;
    end
    assign _9270 = _9205 ? _2427 : _3331;
    assign _9271 = f_entry_now ? _9270 : x_v0;
    assign _9265 = _6199 ? _2335 : x_v0;
    assign _9256 = f_policy == _2427;
    assign _9258 = _9256 ? _3355 : x_v0;
    assign _9255 = f_policy == _3331;
    assign _9260 = _9255 ? _2335 : _9258;
    assign _9254 = f_policy == _3355;
    assign _9262 = _9254 ? _3355 : _9260;
    assign _9263 = f_viol_now ? _9262 : x_v0;
    assign _9266 = _2027 ? _9265 : _9263;
    assign _9251 = _7919 ? _2335 : x_v0;
    assign _9252 = f_cmp_run ? _9251 : x_v0;
    assign _9249 = x_v0 == _2427;
    assign _9253 = _9249 ? _9252 : x_v0;
    assign _9248 = x_v0 == _3331;
    assign _9267 = _9248 ? _9266 : _9253;
    assign _9247 = x_v0 == _2335;
    assign _9272 = _9247 ? _9271 : _9267;
    assign _9243 = f_policy == _3331;
    assign _9241 = f_policy == _2335;
    assign _9244 = _9241 | _9243;
    assign _9245 = ~ _9244;
    assign _2021 = _2020 == x_v2;
    assign _2022 = ~ _2021;
    assign _2019 = f_chgmask3 == _2273;
    assign _2023 = _2019 | _2022;
    assign _2014 = ~ f_chgmask3;
    assign _2013 = f_changed & f_watch;
    assign _2015 = _2013 & _2014;
    assign _2017 = _2015 == _2273;
    assign _2024 = _2017 & _2023;
    assign _2012 = ~ f_late;
    assign _2025 = _2012 | _2024;
    assign _2007 = f_chgmask3 & f_multi_eff;
    assign _2009 = _2007 == _2273;
    assign _2000 = _1946 == _4631;
    assign _1995 = 16'b0000000000000000;
    assign _1996 = _1946 == _1995;
    assign _1997 = _1996 & _1978;
    assign _1994 = _1833 == _1935;
    assign _1998 = _1994 | _1997;
    assign _2001 = _1832 ? _2000 : _1998;
    assign _1993 = _1296 == _3269;
    assign _2002 = _1993 | _2001;
    assign _1990 = _1946 == _4631;
    assign _1986 = _1946 == _1995;
    assign _1987 = _1986 & _1978;
    assign _1984 = _1833 == _1935;
    assign _1988 = _1984 | _1987;
    assign _1991 = _1832 ? _1990 : _1988;
    assign _1982 = _1910 == _4631;
    assign _1977 = { _4204,
                     f_adjage3 };
    assign _1978 = _1830 < _1977;
    assign _1968 = _1910 == _1995;
    assign _1979 = _1968 & _1978;
    assign _1966 = _1833 == _1903;
    assign _1980 = _1966 | _1979;
    assign _1983 = _1832 ? _1982 : _1980;
    assign _1965 = f_slot ? _216 : _218;
    always @* begin
        case (_1965)
        0:
            _2003 = vdd;
        1:
            _2003 = _1983;
        2:
            _2003 = _1991;
        default:
            _2003 = _2002;
        endcase
    end
    assign _1963 = _1946 == _4631;
    assign _1961 = ~ _1257;
    assign _1964 = _1961 | _1963;
    assign _2004 = _1964 | _2003;
    assign _1954 = _1345[61:61];
    assign _1953 = _1951 == _3269;
    assign _1955 = _1953 & _1954;
    assign _1956 = _1955 & f_tx_last;
    assign _1957 = ~ _1956;
    assign _1951 = _1345[60:57];
    always @* begin
        case (_1951)
        0:
            _1958 = _1957;
        1:
            _1958 = _1098;
        2:
            _1958 = _1099;
        3:
            _1958 = _1100;
        4:
            _1958 = _1112;
        5:
            _1958 = _1119;
        6:
            _1958 = f_flag6;
        7:
            _1958 = f_match_a;
        8:
            _1958 = _1170;
        9:
            _1958 = _1178;
        10:
            _1958 = _1186;
        11:
            _1958 = _1194;
        12:
            _1958 = _1204;
        13:
            _1958 = f_flag13;
        14:
            _1958 = _1239;
        default:
            _1958 = f_flag15;
        endcase
    end
    assign _1959 = _1958 ^ _1954;
    assign _1943 = { _1939,
                     gnd };
    assign _1942 = { gnd,
                     _1939 };
    assign _1944 = _1906 ? _1943 : _1942;
    assign _1940 = 15'b111111111111111;
    assign _1939 = _1345[37:23];
    assign _1941 = _1939 == _1940;
    assign _1946 = _1941 ? _4631 : _1944;
    assign _1948 = _1946 == _4631;
    assign _1933 = 17'b00000000000000000;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1934 <= _1933;
        else
            _1934 <= _1931;
    end
    assign _1923 = { _1919,
                     gnd };
    assign _1922 = { gnd,
                     _1919 };
    assign _1924 = _1839 ? _1923 : _1922;
    assign _1918 = _742[65:51];
    assign _1917 = x_v3[65:51];
    assign _1915 = f_beat == _3287;
    assign _1916 = _734 & _1915;
    assign _1919 = _1916 ? _1918 : _1917;
    assign _1921 = _1919 == _1940;
    assign _1926 = _1921 ? _4631 : _1924;
    assign _1927 = { gnd,
                     _1926 };
    assign _1928 = _1927 + _1895;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1931 <= _1933;
        else
            _1931 <= _1928;
    end
    assign _1935 = _665 ? _1934 : _1931;
    assign _1936 = _1935 < _1833;
    assign _1937 = ~ _1936;
    assign _1909 = { _1907,
                     gnd };
    assign _1907 = _1345[22:8];
    assign _1908 = { gnd,
                     _1907 };
    assign _1906 = _1345[38:38];
    assign _1910 = _1906 ? _1909 : _1908;
    assign _1912 = _1910 == _1995;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1902 <= _1933;
        else
            _1902 <= _1899;
    end
    assign _1895 = { _4651,
                     _1894 };
    assign _1847 = { _1845,
                     gnd };
    assign _1844 = _742[50:36];
    assign _1843 = x_v3[50:36];
    assign _1841 = f_beat == _3287;
    assign _1842 = _734 & _1841;
    assign _1845 = _1842 ? _1844 : _1843;
    assign _1846 = { gnd,
                     _1845 };
    assign _1838 = _742[66:66];
    assign _1837 = x_v3[66:66];
    assign _1835 = f_beat == _3287;
    assign _1836 = _734 & _1835;
    assign _1839 = _1836 ? _1838 : _1837;
    assign _1848 = _1839 ? _1847 : _1846;
    assign _1849 = { gnd,
                     _1848 };
    assign _1896 = _1849 + _1895;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1899 <= _1933;
        else
            _1899 <= _1896;
    end
    assign _1903 = _665 ? _1902 : _1899;
    assign _1833 = { gnd,
                     _1830 };
    assign _1904 = _1833 < _1903;
    assign _1905 = ~ _1904;
    assign _1913 = _1905 | _1912;
    assign _1938 = _1913 & _1937;
    assign _1829 = _1345[56:55];
    always @* begin
        case (_1829)
        0:
            _1830 = f_clk0;
        1:
            _1830 = x_v9;
        2:
            _1830 = x_v8;
        default:
            _1830 = x_v8;
        endcase
    end
    assign _1832 = _1830 == _4631;
    assign _1949 = _1832 ? _1948 : _1938;
    assign _1823 = f_changed_all & f_chgmask3;
    assign _1825 = _1823 == _2273;
    assign _1826 = ~ _1825;
    assign _1822 = f_chgmask3 == _2273;
    assign _1827 = _1822 | _1826;
    assign _1816 = _1345[46:39];
    assign _1814 = _1345[54:47];
    assign _1815 = f_pins_s ^ _1814;
    assign _1817 = _1815 & _1816;
    assign _1819 = _1817 == _2273;
    assign _1820 = f_valid3 & _1819;
    assign _1828 = _1820 & _1827;
    assign _1950 = _1828 & _1949;
    assign _1960 = _1950 & _1959;
    assign _2005 = _1960 & _2004;
    assign _2006 = f_in_eval & _2005;
    assign _2010 = _2006 & _2009;
    assign _2011 = _2010 & _1369;
    assign f_fire3 = _2011 & _2025;
    assign _1380 = _1379 == x_v2;
    assign _1381 = ~ _1380;
    assign _1378 = f_chgmask0 == _2273;
    assign _1382 = _1378 | _1381;
    assign _1373 = ~ f_chgmask0;
    assign _1372 = f_changed & f_watch;
    assign _1374 = _1372 & _1373;
    assign _1376 = _1374 == _2273;
    assign _1383 = _1376 & _1382;
    assign _1371 = ~ f_late;
    assign _1384 = _1371 | _1383;
    assign _1314 = f_chgmask0 & f_multi_eff;
    assign _1316 = _1314 == _2273;
    assign _1305 = _1085 == _4631;
    assign _1301 = _1085 == _1995;
    assign _1302 = _1301 & _1275;
    assign _1299 = _728 == _1074;
    assign _1303 = _1299 | _1302;
    assign _1306 = _726 ? _1305 : _1303;
    assign _1298 = _1296 == _3269;
    assign _1307 = _1298 | _1306;
    assign _1287 = _1085 == _4631;
    assign _1283 = _1085 == _1995;
    assign _1284 = _1283 & _1275;
    assign _1281 = _728 == _1074;
    assign _1285 = _1281 | _1284;
    assign _1288 = _726 ? _1287 : _1285;
    assign _1279 = _1049 == _4631;
    assign _1274 = { _4204,
                     f_adjage0 };
    assign _1275 = _724 < _1274;
    assign _1265 = _1049 == _1995;
    assign _1276 = _1265 & _1275;
    assign _1263 = _728 == _1042;
    assign _1277 = _1263 | _1276;
    assign _1280 = _726 ? _1279 : _1277;
    assign _1262 = f_slot ? _216 : _218;
    always @* begin
        case (_1262)
        0:
            _1308 = vdd;
        1:
            _1308 = _1280;
        2:
            _1308 = _1288;
        default:
            _1308 = _1307;
        endcase
    end
    assign _1260 = _1085 == _4631;
    assign _1258 = ~ _1257;
    assign _1261 = _1258 | _1260;
    assign _1309 = _1261 | _1308;
    assign _1093 = _681[61:61];
    assign _1092 = _1090 == _3269;
    assign _1094 = _1092 & _1093;
    assign _1095 = _1094 & f_tx_last;
    assign _1096 = ~ _1095;
    assign _1090 = _681[60:57];
    always @* begin
        case (_1090)
        0:
            _1253 = _1096;
        1:
            _1253 = _1098;
        2:
            _1253 = _1099;
        3:
            _1253 = _1100;
        4:
            _1253 = _1112;
        5:
            _1253 = _1119;
        6:
            _1253 = f_flag6;
        7:
            _1253 = f_match_a;
        8:
            _1253 = _1170;
        9:
            _1253 = _1178;
        10:
            _1253 = _1186;
        11:
            _1253 = _1194;
        12:
            _1253 = _1204;
        13:
            _1253 = f_flag13;
        14:
            _1253 = _1239;
        default:
            _1253 = f_flag15;
        endcase
    end
    assign _1254 = _1253 ^ _1093;
    assign _1082 = { _1078,
                     gnd };
    assign _1081 = { gnd,
                     _1078 };
    assign _1083 = _1045 ? _1082 : _1081;
    assign _1078 = _681[37:23];
    assign _1080 = _1078 == _1940;
    assign _1085 = _1080 ? _4631 : _1083;
    assign _1087 = _1085 == _4631;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1073 <= _1933;
        else
            _1073 <= _1070;
    end
    assign _1062 = { _1058,
                     gnd };
    assign _1061 = { gnd,
                     _1058 };
    assign _1063 = _744 ? _1062 : _1061;
    assign _1057 = _742[93:79];
    assign _1056 = x_v6[93:79];
    assign _1054 = f_beat == _3296;
    assign _1055 = _734 & _1054;
    assign _1058 = _1055 ? _1057 : _1056;
    assign _1060 = _1058 == _1940;
    assign _1065 = _1060 ? _4631 : _1063;
    assign _1066 = { gnd,
                     _1065 };
    assign _1067 = _1066 + _1034;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1070 <= _1933;
        else
            _1070 <= _1067;
    end
    assign _1074 = _665 ? _1073 : _1070;
    assign _1075 = _1074 < _728;
    assign _1076 = ~ _1075;
    assign _1048 = { _1046,
                     gnd };
    assign _1046 = _681[22:8];
    assign _1047 = { gnd,
                     _1046 };
    assign _1045 = _681[38:38];
    assign _1049 = _1045 ? _1048 : _1047;
    assign _1051 = _1049 == _1995;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1041 <= _1933;
        else
            _1041 <= _1038;
    end
    assign _1034 = { _4651,
                     _1033 };
    assign _752 = { _750,
                    gnd };
    assign _749 = _742[78:64];
    assign _748 = x_v6[78:64];
    assign _746 = f_beat == _3296;
    assign _747 = _734 & _746;
    assign _750 = _747 ? _749 : _748;
    assign _751 = { gnd,
                    _750 };
    assign _743 = _742[94:94];
    assign _738 = x_v6[94:94];
    assign _736 = f_beat == _3296;
    assign _737 = _734 & _736;
    assign _744 = _737 ? _743 : _738;
    assign _753 = _744 ? _752 : _751;
    assign _754 = { gnd,
                    _753 };
    assign _1035 = _754 + _1034;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1038 <= _1933;
        else
            _1038 <= _1035;
    end
    assign _1042 = _665 ? _1041 : _1038;
    assign _728 = { gnd,
                    _724 };
    assign _1043 = _728 < _1042;
    assign _1044 = ~ _1043;
    assign _1052 = _1044 | _1051;
    assign _1077 = _1052 & _1076;
    assign _723 = _681[56:55];
    always @* begin
        case (_723)
        0:
            _724 = f_clk0;
        1:
            _724 = x_v9;
        2:
            _724 = x_v8;
        default:
            _724 = x_v8;
        endcase
    end
    assign _726 = _724 == _4631;
    assign _1088 = _726 ? _1087 : _1077;
    assign _717 = f_changed_all & f_chgmask0;
    assign _719 = _717 == _2273;
    assign _720 = ~ _719;
    assign _702 = f_chgmask0 == _2273;
    assign _721 = _702 | _720;
    assign _695 = _681[46:39];
    assign _693 = _681[54:47];
    assign _694 = f_pins_s ^ _693;
    assign _696 = _694 & _695;
    assign _698 = _696 == _2273;
    assign _683 = 6'b000000;
    assign _9234 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9235 <= _9234;
        else
            _9235 <= x_o3;
    end
    assign _9231 = _9225 ? _742 : x_v3;
    assign _9228 = _9225 ? _742 : x_v3;
    assign _9229 = f_late ? _9228 : x_v3;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9217 <= _3298;
        else
            _9217 <= x_o1;
    end
    assign _9205 = f_policy == _2427;
    assign _9207 = _9205 ? _3298 : _9203;
    assign _9203 = f_beat + _3296;
    assign _9208 = f_entry_now ? _9207 : _9203;
    assign _9199 = _6199 ? _3298 : _9193;
    assign _9194 = f_policy == _3331;
    assign _9196 = _9194 ? _3298 : _9193;
    assign _9192 = f_beat + _3296;
    assign _9193 = f_late ? _9192 : f_beat;
    assign _4174 = f_changed_all & f_watch;
    assign _4176 = _4174 == _2273;
    assign _4177 = ~ _4176;
    assign _4172 = ~ _2027;
    assign _4170 = ~ f_late;
    assign _4171 = f_in_eval & _4170;
    assign _4173 = _4171 & _4172;
    assign f_unexp_now = _4173 & _4177;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6187 <= _3264;
        else
            _6187 <= x_o17;
    end
    assign _6176 = ~ f_amb_now;
    assign _6177 = _4169 & _6176;
    assign _6179 = _6177 ? _3307 : _6175;
    assign _6180 = _2027 ? _6175 : _6179;
    assign _6175 = f_act_en ? _3264 : x_v17;
    assign _6173 = x_v0 == _3331;
    assign _6181 = _6173 ? _6180 : _6175;
    assign _210 = _6181;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o17 <= _3264;
        else
            x_o17 <= _210;
    end
    assign _6188 = _665 ? _6187 : x_o17;
    assign x_v17 = _6188;
    assign _4168 = ~ x_v17;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9180 <= _1995;
        else
            _9180 <= ck0_reg;
    end
    assign _9171 = { _4204,
                     _7064 };
    assign _9167 = f_pre_fix & f_tick;
    assign _9166 = 15'b000000000000000;
    assign _9168 = { _9166,
                     _9167 };
    assign _9163 = 16'b0000000000000001;
    assign _9164 = f_clk0 + _9163;
    assign _9160 = f_clk0 == _4631;
    assign _9161 = ~ _9160;
    assign _9162 = f_tick & _9161;
    assign _9165 = _9162 ? _9164 : f_clk0;
    assign _9157 = f_ent_rst[0:0];
    assign _9158 = f_pre_fix & _9157;
    assign _9169 = _9158 ? _9168 : _9165;
    assign _7044 = f_rec[18:16];
    assign _7042 = _1345[84:82];
    assign _7041 = _1333[84:82];
    assign _7040 = _1324[84:82];
    assign _7039 = _681[84:82];
    assign _1807 = _1806 == x_v2;
    assign _1808 = ~ _1807;
    assign _1805 = f_chgmask2 == _2273;
    assign _1809 = _1805 | _1808;
    assign _1800 = ~ f_chgmask2;
    assign _1799 = f_changed & f_watch;
    assign _1801 = _1799 & _1800;
    assign _1803 = _1801 == _2273;
    assign _1810 = _1803 & _1809;
    assign _1798 = ~ f_late;
    assign _1811 = _1798 | _1810;
    assign _1793 = f_chgmask2 & f_multi_eff;
    assign _1795 = _1793 == _2273;
    assign _1786 = _1732 == _4631;
    assign _1782 = _1732 == _1995;
    assign _1783 = _1782 & _1764;
    assign _1780 = _1619 == _1721;
    assign _1784 = _1780 | _1783;
    assign _1787 = _1618 ? _1786 : _1784;
    assign _1779 = _1296 == _3269;
    assign _1788 = _1779 | _1787;
    assign _1776 = _1732 == _4631;
    assign _1772 = _1732 == _1995;
    assign _1773 = _1772 & _1764;
    assign _1770 = _1619 == _1721;
    assign _1774 = _1770 | _1773;
    assign _1777 = _1618 ? _1776 : _1774;
    assign _1768 = _1696 == _4631;
    assign _1763 = { _4204,
                     f_adjage2 };
    assign _1764 = _1616 < _1763;
    assign _1754 = _1696 == _1995;
    assign _1765 = _1754 & _1764;
    assign _1752 = _1619 == _1689;
    assign _1766 = _1752 | _1765;
    assign _1769 = _1618 ? _1768 : _1766;
    assign _1751 = f_slot ? _216 : _218;
    always @* begin
        case (_1751)
        0:
            _1789 = vdd;
        1:
            _1789 = _1769;
        2:
            _1789 = _1777;
        default:
            _1789 = _1788;
        endcase
    end
    assign _1749 = _1732 == _4631;
    assign _1747 = ~ _1257;
    assign _1750 = _1747 | _1749;
    assign _1790 = _1750 | _1789;
    assign _1740 = _1333[61:61];
    assign _1739 = _1737 == _3269;
    assign _1741 = _1739 & _1740;
    assign _1742 = _1741 & f_tx_last;
    assign _1743 = ~ _1742;
    assign _1737 = _1333[60:57];
    always @* begin
        case (_1737)
        0:
            _1744 = _1743;
        1:
            _1744 = _1098;
        2:
            _1744 = _1099;
        3:
            _1744 = _1100;
        4:
            _1744 = _1112;
        5:
            _1744 = _1119;
        6:
            _1744 = f_flag6;
        7:
            _1744 = f_match_a;
        8:
            _1744 = _1170;
        9:
            _1744 = _1178;
        10:
            _1744 = _1186;
        11:
            _1744 = _1194;
        12:
            _1744 = _1204;
        13:
            _1744 = f_flag13;
        14:
            _1744 = _1239;
        default:
            _1744 = f_flag15;
        endcase
    end
    assign _1745 = _1744 ^ _1740;
    assign _1729 = { _1725,
                     gnd };
    assign _1728 = { gnd,
                     _1725 };
    assign _1730 = _1692 ? _1729 : _1728;
    assign _1725 = _1333[37:23];
    assign _1727 = _1725 == _1940;
    assign _1732 = _1727 ? _4631 : _1730;
    assign _1734 = _1732 == _4631;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1720 <= _1933;
        else
            _1720 <= _1717;
    end
    assign _1709 = { _1705,
                     gnd };
    assign _1708 = { gnd,
                     _1705 };
    assign _1710 = _1625 ? _1709 : _1708;
    assign _1704 = _742[93:79];
    assign _1703 = x_v4[93:79];
    assign _1701 = f_beat == _3291;
    assign _1702 = _734 & _1701;
    assign _1705 = _1702 ? _1704 : _1703;
    assign _1707 = _1705 == _1940;
    assign _1712 = _1707 ? _4631 : _1710;
    assign _1713 = { gnd,
                     _1712 };
    assign _1714 = _1713 + _1681;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1717 <= _1933;
        else
            _1717 <= _1714;
    end
    assign _1721 = _665 ? _1720 : _1717;
    assign _1722 = _1721 < _1619;
    assign _1723 = ~ _1722;
    assign _1695 = { _1693,
                     gnd };
    assign _1693 = _1333[22:8];
    assign _1694 = { gnd,
                     _1693 };
    assign _1692 = _1333[38:38];
    assign _1696 = _1692 ? _1695 : _1694;
    assign _1698 = _1696 == _1995;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1688 <= _1933;
        else
            _1688 <= _1685;
    end
    assign _1681 = { _4651,
                     _1680 };
    assign _1633 = { _1631,
                     gnd };
    assign _1630 = _742[78:64];
    assign _1629 = x_v4[78:64];
    assign _1627 = f_beat == _3291;
    assign _1628 = _734 & _1627;
    assign _1631 = _1628 ? _1630 : _1629;
    assign _1632 = { gnd,
                     _1631 };
    assign _1624 = _742[94:94];
    assign _1623 = x_v4[94:94];
    assign _1621 = f_beat == _3291;
    assign _1622 = _734 & _1621;
    assign _1625 = _1622 ? _1624 : _1623;
    assign _1634 = _1625 ? _1633 : _1632;
    assign _1635 = { gnd,
                     _1634 };
    assign _1682 = _1635 + _1681;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1685 <= _1933;
        else
            _1685 <= _1682;
    end
    assign _1689 = _665 ? _1688 : _1685;
    assign _1619 = { gnd,
                     _1616 };
    assign _1690 = _1619 < _1689;
    assign _1691 = ~ _1690;
    assign _1699 = _1691 | _1698;
    assign _1724 = _1699 & _1723;
    assign _1615 = _1333[56:55];
    always @* begin
        case (_1615)
        0:
            _1616 = f_clk0;
        1:
            _1616 = x_v9;
        2:
            _1616 = x_v8;
        default:
            _1616 = x_v8;
        endcase
    end
    assign _1618 = _1616 == _4631;
    assign _1735 = _1618 ? _1734 : _1724;
    assign _1609 = f_changed_all & f_chgmask2;
    assign _1611 = _1609 == _2273;
    assign _1612 = ~ _1611;
    assign _1608 = f_chgmask2 == _2273;
    assign _1613 = _1608 | _1612;
    assign _1602 = _1333[46:39];
    assign _1600 = _1333[54:47];
    assign _1601 = f_pins_s ^ _1600;
    assign _1603 = _1601 & _1602;
    assign _1605 = _1603 == _2273;
    assign _1606 = f_valid2 & _1605;
    assign _1614 = _1606 & _1613;
    assign _1736 = _1614 & _1735;
    assign _1746 = _1736 & _1745;
    assign _1791 = _1746 & _1790;
    assign _1792 = f_in_eval & _1791;
    assign _1796 = _1792 & _1795;
    assign _1797 = _1796 & _1369;
    assign f_fire2 = _1797 & _1811;
    assign _2035 = f_fire2 ? _3331 : _2427;
    assign _1593 = _1592 == x_v2;
    assign _1594 = ~ _1593;
    assign _1591 = f_chgmask1 == _2273;
    assign _1595 = _1591 | _1594;
    assign _1586 = ~ f_chgmask1;
    assign _1585 = f_changed & f_watch;
    assign _1587 = _1585 & _1586;
    assign _1589 = _1587 == _2273;
    assign _1596 = _1589 & _1595;
    assign _1584 = ~ f_late;
    assign _1597 = _1584 | _1596;
    assign _1368 = _1357 == _2273;
    assign _1365 = f_policy == _2335;
    assign _1351 = ~ f_late;
    assign _1348 = _1346 == _683;
    assign _1349 = ~ _1348;
    assign _1350 = _1349 & _729;
    assign f_valid3 = _1350 & _1351;
    assign _1355 = f_valid3 ? f_chgmask3 : _2273;
    assign _1339 = ~ f_late;
    assign _1336 = _1334 == _683;
    assign _1337 = ~ _1336;
    assign _1338 = _1337 & _729;
    assign f_valid2 = _1338 & _1339;
    assign _1343 = f_valid2 ? f_chgmask2 : _2273;
    assign _1331 = f_valid1 ? f_chgmask1 : _2273;
    assign _1322 = f_valid0 ? f_chgmask0 : _2273;
    assign _1323 = f_watch | _1322;
    assign _1332 = _1323 | _1331;
    assign _1344 = _1332 | _1343;
    assign f_relevant = _1344 | _1355;
    assign _1357 = f_multi_eff & f_relevant;
    assign _1359 = _1357 == _2273;
    assign _1360 = ~ _1359;
    assign _1318 = ~ f_late;
    assign _1319 = f_in_eval & _1318;
    assign f_amb_now = _1319 & _1360;
    assign _1362 = ~ f_amb_now;
    assign _1366 = _1362 | _1365;
    assign _1369 = f_late ? _1368 : _1366;
    assign _1312 = f_changed & f_chg_now;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6212 <= _2273;
        else
            _6212 <= x_o38;
    end
    assign _6201 = _6199 ? _2273 : _6196;
    assign _6196 = f_late ? _6193 : _2273;
    assign _6202 = _2027 ? _6201 : _6196;
    assign _6192 = f_changed & f_chg_now;
    assign _6193 = x_v38 | _6192;
    assign _6191 = x_v0 == _2427;
    assign _6194 = _6191 ? _6193 : x_v38;
    assign _6190 = x_v0 == _3331;
    assign _6203 = _6190 ? _6202 : _6194;
    assign _6189 = x_v0 == _2335;
    assign _6204 = _6189 ? _6193 : _6203;
    assign _6206 = f_start_ok ? _2273 : _6204;
    assign _212 = _6206;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o38 <= _2273;
        else
            x_o38 <= _212;
    end
    assign _6213 = _665 ? _6212 : x_o38;
    assign x_v38 = _6213;
    assign f_multi_eff = x_v38 | _1312;
    assign _1579 = f_chgmask1 & f_multi_eff;
    assign _1581 = _1579 == _2273;
    assign _1572 = _1518 == _4631;
    assign _1568 = _1518 == _1995;
    assign _1569 = _1568 & _1550;
    assign _1566 = _1405 == _1507;
    assign _1570 = _1566 | _1569;
    assign _1573 = _1404 ? _1572 : _1570;
    assign _1294 = _1291[7:4];
    assign _1293 = _1291[15:12];
    assign _1295 = _1293 ^ _1294;
    assign _1289 = 16'b1010110011100001;
    assign _6218 = _1291[10:10];
    assign _6217 = _1291[12:12];
    assign _6219 = _6217 ^ _6218;
    assign _6216 = _1291[13:13];
    assign _6220 = _6216 ^ _6219;
    assign _6215 = _1291[15:15];
    assign _6221 = _6215 ^ _6220;
    assign _6214 = _1291[14:0];
    assign _6222 = { _6214,
                     _6221 };
    assign _214 = _6222;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1291 <= _1289;
        else
            _1291 <= _214;
    end
    assign _1292 = _1291[3:0];
    assign _1296 = f_slot ? _1295 : _1292;
    assign _1565 = _1296 == _3269;
    assign _1574 = _1565 | _1573;
    assign _1562 = _1518 == _4631;
    assign _1558 = _1518 == _1995;
    assign _1559 = _1558 & _1550;
    assign _1556 = _1405 == _1507;
    assign _1560 = _1556 | _1559;
    assign _1563 = _1404 ? _1562 : _1560;
    assign _1554 = _1482 == _4631;
    assign _1549 = { _4204,
                     f_adjage1 };
    assign _1550 = _1402 < _1549;
    assign _1540 = _1482 == _1995;
    assign _1551 = _1540 & _1550;
    assign _1538 = _1405 == _1475;
    assign _1552 = _1538 | _1551;
    assign _1555 = _1404 ? _1554 : _1552;
    assign _216 = host_stress_mode_b;
    assign _218 = host_stress_mode;
    assign _1537 = f_slot ? _216 : _218;
    always @* begin
        case (_1537)
        0:
            _1575 = vdd;
        1:
            _1575 = _1555;
        2:
            _1575 = _1563;
        default:
            _1575 = _1574;
        endcase
    end
    assign _1535 = _1518 == _4631;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6225 <= _3355;
        else
            if (f_slot)
                _6225 <= _224;
    end
    assign _219 = _6225;
    assign _6230 = ~ f_slot;
    assign _221 = host_role_b;
    assign _223 = host_role;
    assign _6226 = f_slot ? _221 : _223;
    assign _6227 = f_start_ok ? _6226 : _226;
    assign _224 = _6227;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6231 <= _3355;
        else
            if (_6230)
                _6231 <= _224;
    end
    assign _225 = _6231;
    assign _6232 = f_slot ? _219 : _225;
    assign _226 = _6232;
    assign _1257 = _226 == _3331;
    assign _1533 = ~ _1257;
    assign _1536 = _1533 | _1535;
    assign _1576 = _1536 | _1575;
    assign _228 = host_match_b;
    assign _1248 = f_rx_sr ^ _228;
    assign _1249 = _1248 & _247;
    assign _1251 = _1249 == _2273;
    assign _1243 = _613[3:3];
    assign _1244 = _1243 ^ f_slot;
    assign _1245 = _665 & _1244;
    assign _1246 = ~ _1245;
    assign _6236 = _3771 ? _3307 : _6234;
    assign _6234 = _3737 ? _3307 : _1242;
    assign _6237 = _3175 ? _6236 : _6234;
    assign _6239 = _3202 ? _3264 : _6237;
    assign _6241 = _3722 ? _3264 : _6239;
    assign _229 = _6241;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1242 <= _3264;
        else
            _1242 <= _229;
    end
    assign _1247 = _1242 & _1246;
    assign f_flag15 = _251 ? _1251 : _1247;
    assign _6660 = _6266[7:0];
    assign _6661 = _6660 == _6452;
    assign _6619 = _6266[7:0];
    assign _6620 = _6619 + _6452;
    assign _6621 = { _2273,
                     _6620 };
    assign _6615 = 16'b1010000000000001;
    assign _6613 = _6607[15:1];
    assign _6614 = { _3264,
                     _6613 };
    assign _6616 = _6614 ^ _6615;
    assign _6610 = _6607[15:1];
    assign _6611 = { _3264,
                     _6610 };
    assign _6603 = _6597[15:1];
    assign _6604 = { _3264,
                     _6603 };
    assign _6606 = _6604 ^ _6615;
    assign _6600 = _6597[15:1];
    assign _6601 = { _3264,
                     _6600 };
    assign _6593 = _6587[15:1];
    assign _6594 = { _3264,
                     _6593 };
    assign _6596 = _6594 ^ _6615;
    assign _6590 = _6587[15:1];
    assign _6591 = { _3264,
                     _6590 };
    assign _6583 = _6577[15:1];
    assign _6584 = { _3264,
                     _6583 };
    assign _6586 = _6584 ^ _6615;
    assign _6580 = _6577[15:1];
    assign _6581 = { _3264,
                     _6580 };
    assign _6573 = _6567[15:1];
    assign _6574 = { _3264,
                     _6573 };
    assign _6576 = _6574 ^ _6615;
    assign _6570 = _6567[15:1];
    assign _6571 = { _3264,
                     _6570 };
    assign _6563 = _6557[15:1];
    assign _6564 = { _3264,
                     _6563 };
    assign _6566 = _6564 ^ _6615;
    assign _6560 = _6557[15:1];
    assign _6561 = { _3264,
                     _6560 };
    assign _6553 = _6547[15:1];
    assign _6554 = { _3264,
                     _6553 };
    assign _6556 = _6554 ^ _6615;
    assign _6550 = _6547[15:1];
    assign _6551 = { _3264,
                     _6550 };
    assign _6543 = _6537[15:1];
    assign _6544 = { _3264,
                     _6543 };
    assign _6546 = _6544 ^ _6615;
    assign _6540 = _6537[15:1];
    assign _6541 = { _3264,
                     _6540 };
    assign _6536 = { _2273,
                     _6452 };
    assign _6537 = _6266 ^ _6536;
    assign _6538 = _6537[0:0];
    assign _6547 = _6538 ? _6546 : _6541;
    assign _6548 = _6547[0:0];
    assign _6557 = _6548 ? _6556 : _6551;
    assign _6558 = _6557[0:0];
    assign _6567 = _6558 ? _6566 : _6561;
    assign _6568 = _6567[0:0];
    assign _6577 = _6568 ? _6576 : _6571;
    assign _6578 = _6577[0:0];
    assign _6587 = _6578 ? _6586 : _6581;
    assign _6588 = _6587[0:0];
    assign _6597 = _6588 ? _6596 : _6591;
    assign _6598 = _6597[0:0];
    assign _6607 = _6598 ? _6606 : _6601;
    assign _6608 = _6607[0:0];
    assign _6617 = _6608 ? _6616 : _6611;
    assign _6531 = 8'b00000111;
    assign _6528 = _6523[6:0];
    assign _6530 = { _6528,
                     _3264 };
    assign _6532 = _6530 ^ _6531;
    assign _6525 = _6523[6:0];
    assign _6527 = { _6525,
                     _3264 };
    assign _6518 = _6513[6:0];
    assign _6520 = { _6518,
                     _3264 };
    assign _6522 = _6520 ^ _6531;
    assign _6515 = _6513[6:0];
    assign _6517 = { _6515,
                     _3264 };
    assign _6508 = _6503[6:0];
    assign _6510 = { _6508,
                     _3264 };
    assign _6512 = _6510 ^ _6531;
    assign _6505 = _6503[6:0];
    assign _6507 = { _6505,
                     _3264 };
    assign _6498 = _6493[6:0];
    assign _6500 = { _6498,
                     _3264 };
    assign _6502 = _6500 ^ _6531;
    assign _6495 = _6493[6:0];
    assign _6497 = { _6495,
                     _3264 };
    assign _6488 = _6483[6:0];
    assign _6490 = { _6488,
                     _3264 };
    assign _6492 = _6490 ^ _6531;
    assign _6485 = _6483[6:0];
    assign _6487 = { _6485,
                     _3264 };
    assign _6478 = _6473[6:0];
    assign _6480 = { _6478,
                     _3264 };
    assign _6482 = _6480 ^ _6531;
    assign _6475 = _6473[6:0];
    assign _6477 = { _6475,
                     _3264 };
    assign _6468 = _6463[6:0];
    assign _6470 = { _6468,
                     _3264 };
    assign _6472 = _6470 ^ _6531;
    assign _6465 = _6463[6:0];
    assign _6467 = { _6465,
                     _3264 };
    assign _6458 = _6453[6:0];
    assign _6460 = { _6458,
                     _3264 };
    assign _6462 = _6460 ^ _6531;
    assign _6455 = _6453[6:0];
    assign _6457 = { _6455,
                     _3264 };
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6451 <= _2273;
        else
            _6451 <= _6448;
    end
    assign _6269 = _235[2:2];
    assign _6452 = _6269 ? _6451 : f_eng_d;
    assign _6268 = _6266[7:0];
    assign _6453 = _6268 ^ _6452;
    assign _6454 = _6453[7:7];
    assign _6463 = _6454 ? _6462 : _6457;
    assign _6464 = _6463[7:7];
    assign _6473 = _6464 ? _6472 : _6467;
    assign _6474 = _6473[7:7];
    assign _6483 = _6474 ? _6482 : _6477;
    assign _6484 = _6483[7:7];
    assign _6493 = _6484 ? _6492 : _6487;
    assign _6494 = _6493[7:7];
    assign _6503 = _6494 ? _6502 : _6497;
    assign _6504 = _6503[7:7];
    assign _6513 = _6504 ? _6512 : _6507;
    assign _6514 = _6513[7:7];
    assign _6523 = _6514 ? _6522 : _6517;
    assign _6524 = _6523[7:7];
    assign _6533 = _6524 ? _6532 : _6527;
    assign _6534 = { _2273,
                     _6533 };
    assign _6262 = _6243 == _3331;
    assign _6265 = _6262 ? _4631 : _1995;
    assign _6625 = _6243 == _3355;
    assign _6627 = _6625 ? _1995 : _6265;
    assign _6623 = _6257 ? _6622 : _3593;
    assign _6628 = _6246 ? _6627 : _6623;
    assign _230 = _6628;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3593 <= _1995;
        else
            _3593 <= _230;
    end
    assign _6651 = _6257 ? _3264 : _6260;
    assign _6647 = f_w_rx_pin[2:2];
    assign _6645 = f_w_rx_op == _3355;
    assign _6643 = _1237 & _2027;
    assign _6646 = _6643 & _6645;
    assign _6648 = _6646 & _6647;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6640 <= _3264;
        else
            _6640 <= _1237;
    end
    assign _6637 = _411 & _410;
    assign _6641 = _6637 & _6640;
    assign _6633 = _6632 & _1237;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6636 <= _3264;
        else
            _6636 <= _6633;
    end
    assign _6642 = _6636 | _6641;
    assign _6649 = _6642 | _6648;
    assign _6653 = _6649 ? _3307 : _6651;
    assign _6655 = _6246 ? _3264 : _6653;
    assign _231 = _6655;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6260 <= _3264;
        else
            _6260 <= _231;
    end
    assign _6266 = _6260 ? _6265 : _3593;
    always @* begin
        case (_6243)
        0:
            _6622 = _6266;
        1:
            _6622 = _6534;
        2:
            _6622 = _6617;
        default:
            _6622 = _6621;
        endcase
    end
    assign _6659 = _6622 == _1995;
    assign _6657 = _6243 == _2427;
    assign _6662 = _6657 ? _6661 : _6659;
    assign _6252 = f_act_en & _2288;
    assign _6253 = _6252 & _1237;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6256 <= _3264;
        else
            _6256 <= _6253;
    end
    assign _6248 = _2332 & _1237;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6251 <= _3264;
        else
            _6251 <= _6248;
    end
    assign _6247 = _235[2:2];
    assign _6257 = _6247 ? _6256 : _6251;
    assign _6663 = _6257 ? _6662 : _1233;
    assign _6243 = _235[1:0];
    assign _6245 = _6243 == _3355;
    assign _1234 = _613[5:5];
    assign _1235 = _1234 ^ f_slot;
    assign _1236 = _665 & _1235;
    assign _1237 = ~ _1236;
    assign _6242 = f_start_ok & _1237;
    assign _6246 = _6242 | _6245;
    assign _6665 = _6246 ? _3264 : _6663;
    assign _232 = _6665;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1233 <= _3264;
        else
            _1233 <= _232;
    end
    assign _1238 = _1233 & _1237;
    assign _1226 = _613[3:3];
    assign _1227 = _1226 ^ f_slot;
    assign _1228 = _665 & _1227;
    assign _1229 = ~ _1228;
    assign _6679 = _6677 ? _3307 : _1225;
    assign _6680 = _3176 ? _6679 : _1225;
    assign _6681 = _3771 ? _1225 : _6680;
    assign _6682 = _3175 ? _6681 : _1225;
    assign _6684 = _3202 ? _3264 : _6682;
    assign _6686 = _3722 ? _3264 : _6684;
    assign _233 = _6686;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1225 <= _3264;
        else
            _1225 <= _233;
    end
    assign _1230 = _1225 & _1229;
    assign _235 = host_crc_cfg;
    assign _1219 = _235[1:0];
    assign _1221 = _1219 == _3355;
    assign _1222 = ~ _1221;
    assign _1239 = _1222 ? _1238 : _1230;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6695 <= _2273;
        else
            _6695 <= x_o13;
    end
    assign _6687 = _2332 ? _6324 : f_prev_rx;
    assign _6689 = f_start_ok ? _2273 : _6687;
    assign _236 = _6689;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o13 <= _2273;
        else
            x_o13 <= _236;
    end
    assign _6696 = _665 ? _6695 : x_o13;
    assign f_prev_rx = _6696;
    assign _1213 = ~ f_prev_rx;
    assign _1214 = f_rx_sr ^ _1213;
    assign _1215 = _1214 & _247;
    assign _1217 = _1215 == _2273;
    assign _1208 = _613[3:3];
    assign _1209 = _1208 ^ f_slot;
    assign _1210 = _665 & _1209;
    assign _1211 = ~ _1210;
    assign _6741 = 32'b11000111000001001101110101111011;
    assign _6742 = g_crc == _6741;
    assign _6736 = g_crc[31:16];
    assign _6737 = _6736 ^ _500;
    assign _6738 = _6737 & _498;
    assign _6740 = _6738 == _1995;
    assign _6743 = _496 ? _6742 : _6740;
    assign _6711 = _3762 == _6710;
    assign _6712 = ~ _6711;
    assign _6714 = _6705 ? _6713 : g_crc_bad;
    assign _6715 = _3176 ? _6714 : g_crc_bad;
    assign _6716 = _3771 ? g_crc_bad : _6715;
    assign _6717 = _3175 ? _6716 : g_crc_bad;
    assign _6719 = _3202 ? _3264 : _6717;
    assign _238 = _6719;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_crc_bad <= _3264;
        else
            g_crc_bad <= _238;
    end
    assign _6713 = g_crc_bad | _6712;
    assign _6730 = ~ _6713;
    assign _6728 = 6'b000001;
    assign _6729 = g_left == _6728;
    assign _6731 = _6729 ? _6730 : _1207;
    assign _6732 = _6705 ? _6731 : _1207;
    assign _6733 = _3176 ? _6732 : _1207;
    assign _6734 = _3771 ? _1207 : _6733;
    assign _6735 = _3175 ? _6734 : _1207;
    assign _6723 = ~ _3722;
    assign _6721 = ~ _3202;
    assign _6720 = g_rx_push & _514;
    assign _6722 = _6720 & _6721;
    assign _6724 = _6722 & _6723;
    assign _239 = _6724;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_resid_chk <= _3264;
        else
            g_resid_chk <= _239;
    end
    assign _6744 = g_resid_chk ? _6743 : _6735;
    assign _6746 = _3202 ? _3264 : _6744;
    assign _6748 = _3722 ? _3264 : _6746;
    assign _240 = _6748;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1207 <= _3264;
        else
            _1207 <= _240;
    end
    assign _1212 = _1207 & _1211;
    assign f_flag13 = _251 ? _1217 : _1212;
    assign _1200 = _613[3:3];
    assign _1201 = _1200 ^ f_slot;
    assign _1202 = _665 & _1201;
    assign _1203 = ~ _1202;
    assign _1204 = _1199 & _1203;
    assign _1190 = _613[2:2];
    assign _1191 = _1190 ^ f_slot;
    assign _1192 = _665 & _1191;
    assign _1193 = ~ _1192;
    assign _6752 = _3699 ? _3307 : _6750;
    assign _6750 = _3665 ? _3307 : _1189;
    assign _6753 = _2817 ? _6752 : _6750;
    assign _6755 = _2844 ? _3264 : _6753;
    assign _6757 = _3650 ? _3264 : _6755;
    assign _241 = _6757;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1189 <= _3264;
        else
            _1189 <= _241;
    end
    assign _1194 = _1189 & _1193;
    assign _1182 = _613[2:2];
    assign _1183 = _1182 ^ f_slot;
    assign _1184 = _665 & _1183;
    assign _1185 = ~ _1184;
    assign _6771 = _6769 ? _3307 : _1181;
    assign _6772 = _2818 ? _6771 : _1181;
    assign _6773 = _3699 ? _1181 : _6772;
    assign _6774 = _2817 ? _6773 : _1181;
    assign _6776 = _2844 ? _3264 : _6774;
    assign _6778 = _3650 ? _3264 : _6776;
    assign _242 = _6778;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1181 <= _3264;
        else
            _1181 <= _242;
    end
    assign _1186 = _1181 & _1185;
    assign _1174 = _613[2:2];
    assign _1175 = _1174 ^ f_slot;
    assign _1176 = _665 & _1175;
    assign _1177 = ~ _1176;
    assign _6824 = g_crc_0 == _6741;
    assign _6818 = g_crc_0[31:16];
    assign _6819 = _6818 ^ _565;
    assign _6820 = _6819 & _563;
    assign _6822 = _6820 == _1995;
    assign _6825 = _561 ? _6824 : _6822;
    assign _6793 = _3690 == _6792;
    assign _6794 = ~ _6793;
    assign _6796 = _6787 ? _6795 : g_crc_bad_0;
    assign _6797 = _2818 ? _6796 : g_crc_bad_0;
    assign _6798 = _3699 ? g_crc_bad_0 : _6797;
    assign _6799 = _2817 ? _6798 : g_crc_bad_0;
    assign _6801 = _2844 ? _3264 : _6799;
    assign _243 = _6801;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_crc_bad_0 <= _3264;
        else
            g_crc_bad_0 <= _243;
    end
    assign _6795 = g_crc_bad_0 | _6794;
    assign _6812 = ~ _6795;
    assign _6811 = g_left_0 == _6728;
    assign _6813 = _6811 ? _6812 : _1173;
    assign _6814 = _6787 ? _6813 : _1173;
    assign _6815 = _2818 ? _6814 : _1173;
    assign _6816 = _3699 ? _1173 : _6815;
    assign _6817 = _2817 ? _6816 : _1173;
    assign _6805 = ~ _3650;
    assign _6803 = ~ _2844;
    assign _6802 = g_rx_push_0 & _581;
    assign _6804 = _6802 & _6803;
    assign _6806 = _6804 & _6805;
    assign _244 = _6806;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_resid_chk_0 <= _3264;
        else
            g_resid_chk_0 <= _244;
    end
    assign _6826 = g_resid_chk_0 ? _6825 : _6817;
    assign _6828 = _2844 ? _3264 : _6826;
    assign _6830 = _3650 ? _3264 : _6828;
    assign _245 = _6830;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1173 <= _3264;
        else
            _1173 <= _245;
    end
    assign _1178 = _1173 & _1177;
    assign _1166 = _613[2:2];
    assign _1167 = _1166 ^ f_slot;
    assign _1168 = _665 & _1167;
    assign _1169 = ~ _1168;
    assign _1170 = _1165 & _1169;
    assign _247 = host_match_mask;
    assign _1156 = 8'b11111110;
    assign _1157 = _251 ? _247 : _1156;
    assign _249 = host_match_addr;
    assign _1152 = _249[6:0];
    assign _1153 = { _1152,
                     gnd };
    assign _251 = host_match8;
    assign _1154 = _251 ? _249 : _1153;
    assign _1155 = f_rx_sr ^ _1154;
    assign _1158 = _1155 & _1157;
    assign f_match_a = _1158 == _2273;
    assign _1148 = x_v20[7:7];
    assign _1146 = x_v20[6:6];
    assign _1144 = x_v20[5:5];
    assign _1142 = x_v20[4:4];
    assign _1140 = x_v20[3:3];
    assign _1138 = x_v20[2:2];
    assign _1136 = x_v20[1:1];
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6904 <= _2273;
        else
            _6904 <= x_o20;
    end
    assign _6847 = f_w_rx_op == _3331;
    assign _6845 = f_w_rx_op == _2335;
    assign _6848 = _6845 | _6847;
    assign _6849 = _2027 & _6848;
    assign _6896 = _6849 ? _6895 : _2273;
    assign _6898 = _6843 ? _2273 : _6896;
    assign _252 = _6898;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o20 <= _2273;
        else
            x_o20 <= _252;
    end
    assign _6905 = _665 ? _6904 : x_o20;
    assign x_v20 = _6905;
    assign _1135 = x_v20[0:0];
    assign _1137 = _1135 ^ _1136;
    assign _1139 = _1137 ^ _1138;
    assign _1141 = _1139 ^ _1140;
    assign _1143 = _1141 ^ _1142;
    assign _1145 = _1143 ^ _1144;
    assign _1147 = _1145 ^ _1146;
    assign _1149 = _1147 ^ _1148;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6913 <= _3264;
        else
            _6913 <= x_o19;
    end
    assign _6839 = ~ _2320;
    assign _6837 = f_w_rx_pin[1:1];
    assign _6836 = f_w_rx_op == _2427;
    assign _6838 = _6836 & _6837;
    assign _6840 = _6838 & _6839;
    assign _6833 = f_w_rx_pin[2:2];
    assign _6832 = f_w_rx_op == _3355;
    assign _6834 = _6832 & _6833;
    assign _6841 = _6834 | _6840;
    assign _6842 = _2027 & _6841;
    assign _6843 = f_start_ok | _6842;
    assign _6907 = _6843 ? _3264 : _1150;
    assign _254 = _6907;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o19 <= _3264;
        else
            x_o19 <= _254;
    end
    assign _6914 = _665 ? _6913 : x_o19;
    assign x_v19 = _6914;
    assign _1150 = x_v19 ^ _1149;
    assign _1133 = f_rx_sr[7:7];
    assign _1131 = f_rx_sr[6:6];
    assign _1129 = f_rx_sr[5:5];
    assign _1127 = f_rx_sr[4:4];
    assign _1125 = f_rx_sr[3:3];
    assign _1123 = f_rx_sr[2:2];
    assign _1121 = f_rx_sr[1:1];
    assign _1120 = f_rx_sr[0:0];
    assign _1122 = _1120 ^ _1121;
    assign _1124 = _1122 ^ _1123;
    assign _1126 = _1124 ^ _1125;
    assign _1128 = _1126 ^ _1127;
    assign _1130 = _1128 ^ _1129;
    assign _1132 = _1130 ^ _1131;
    assign _1134 = _1132 ^ _1133;
    assign _257 = host_par_run;
    assign f_flag6 = _257 ? _1150 : _1134;
    assign _6956 = f_rx_used + _4587;
    assign _6954 = f_rx_used - _4587;
    assign _6957 = _5508 ? _6956 : _6954;
    assign _6950 = f_rx_rc - _4587;
    assign _6951 = _5522 ? _6950 : f_rx_rc;
    assign _6946 = ~ _412;
    assign _6940 = ~ f_eng_push;
    assign _6941 = _6923 & _6940;
    assign _6929 = _6923 & f_eng_push;
    assign _6928 = _6927 | _6923;
    assign _6930 = _3890 ? _6929 : _6928;
    assign _6919 = ~ _3890;
    assign _6924 = _6919 & _6923;
    assign _6931 = f_eng_wait ? _6930 : _6924;
    assign _6916 = ~ f_eng_push;
    assign _6915 = ~ f_eng_wait;
    assign _6917 = _6915 & _6916;
    assign _6918 = _412 | _6917;
    assign _6933 = _6918 ? _3264 : _6931;
    assign _258 = _6933;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6927 <= _3264;
        else
            _6927 <= _258;
    end
    assign _6942 = _6927 | _6941;
    assign _6939 = f_eng_wait & _3890;
    assign _6943 = _6939 & _6942;
    assign _6936 = ~ f_eng_push;
    assign _6937 = _6936 | _3890;
    assign _6631 = f_w_rx_pin[1:1];
    assign _6629 = ~ f_entry_now;
    assign _6630 = _2323 & _6629;
    assign _6632 = _6630 & _6631;
    assign _6920 = _6632 & _1118;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6923 <= _3264;
        else
            _6923 <= _6920;
    end
    assign _6934 = ~ f_eng_wait;
    assign _6935 = _6934 & _6923;
    assign _6938 = _6935 & _6937;
    assign _6944 = _6938 | _6943;
    assign _259 = _6944;
    assign _6947 = _259 & _6946;
    assign _6945 = ~ _410;
    assign _6948 = _6945 | _6947;
    assign _6959 = _6948 ? _6958 : _6951;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6962 <= _4585;
        else
            _6962 <= _6959;
    end
    assign f_rx_rc = _6962;
    assign _5504 = f_rx_rc == _4585;
    assign _5521 = ~ _5504;
    assign _262 = host_rx_pop;
    assign _5522 = _262 & _5521;
    assign _5507 = ~ _412;
    assign _5505 = ~ _1114;
    assign _6969 = ~ _6968;
    assign _6965 = f_eng_wait | f_eng_push;
    assign _6963 = _3828 | _3843;
    assign _6964 = _3796 | _6963;
    assign _6966 = _6964 | _6965;
    assign _6970 = _6966 & _6969;
    assign f_rx_push = _6970;
    assign _5506 = f_rx_push & _5505;
    assign _5508 = _5506 & _5507;
    assign _6952 = _5508 ^ _5522;
    assign _6958 = _6952 ? _6957 : f_rx_used;
    assign _6971 = _412 ? _6951 : _6958;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6974 <= _4585;
        else
            _6974 <= _6971;
    end
    assign f_rx_used = _6974;
    assign _1114 = f_rx_used == _4098;
    assign _1119 = _1114 & _1118;
    assign _1100 = f_rx_sr[0:0];
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7016 <= _2273;
        else
            _7016 <= x_o11;
    end
    assign _7004 = f_cmp_op[6:4];
    assign _7006 = _7004 == _3287;
    assign _7001 = _2503 == _3293;
    assign _7002 = ~ _7001;
    assign _7003 = f_cmp_run & _7002;
    assign _7007 = _7003 & _7006;
    assign _7008 = _7007 ? f_cmp_res : _6999;
    assign _7009 = f_cmp_run ? _7008 : _6999;
    assign _6995 = f_tx_sr[7:1];
    assign _6996 = { vdd,
                     _6995 };
    assign _6991 = f_tx_sr[7:4];
    assign _6992 = { _3525,
                     _6991 };
    assign _6988 = f_tx_sr[7:2];
    assign _6989 = { _2427,
                     _6988 };
    assign _6985 = f_tx_sr[7:1];
    assign _6986 = { vdd,
                     _6985 };
    assign _2241 = f_w_rx_pin[1:0];
    assign _2234 = f_w_rx_op == _3355;
    assign _2242 = _2234 ? _2241 : _3355;
    always @* begin
        case (_2242)
        0:
            _6994 = _6986;
        1:
            _6994 = _6989;
        2:
            _6994 = _6992;
        default:
            _6994 = _3817;
        endcase
    end
    assign _6997 = f_entry_now ? _6996 : _6994;
    assign _6983 = _6448[7:7];
    assign _6982 = _6448[6:6];
    assign _6981 = _6448[5:5];
    assign _6980 = _6448[4:4];
    assign _6979 = _6448[3:3];
    assign _6978 = _6448[2:2];
    assign _6977 = _6448[1:1];
    assign _6976 = _6448[0:0];
    assign _6984 = { _6976,
                     _6977,
                     _6978,
                     _6979,
                     _6980,
                     _6981,
                     _6982,
                     _6983 };
    assign _6442 = f_tb_ok & _2538;
    assign _6443 = ~ _6442;
    assign _6444 = { _6443,
                     _6443 };
    assign _6445 = { _6444,
                     _6444 };
    assign _6446 = { _6445,
                     _6445 };
    assign _6447 = f_tb_q | _6446;
    assign _6441 = _1112 ? _3817 : _6439;
    assign _6448 = f_tb_load ? _6447 : _6441;
    always @* begin
        case (f_a_tx_op)
        0:
            _6998 = f_tx_sr;
        1:
            _6998 = _6448;
        2:
            _6998 = _6984;
        default:
            _6998 = _6997;
        endcase
    end
    assign _6999 = f_act_en ? _6998 : f_tx_sr;
    assign _6975 = x_v0 == _2427;
    assign _7010 = _6975 ? _7009 : _6999;
    assign _265 = _7010;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o11 <= _2273;
        else
            x_o11 <= _265;
    end
    assign _7017 = _665 ? _7016 : x_o11;
    assign f_tx_sr = _7017;
    assign _1099 = f_tx_sr[0:0];
    assign _1098 = x_v16 == _2273;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7037 <= _3264;
        else
            _7037 <= x_o18;
    end
    assign f_tx_head_mark = _6438[8:8];
    assign _7028 = { f_tx_head_mark,
                     _6439 };
    assign _7029 = _7028[8:8];
    assign _1111 = ~ _1110;
    assign _1112 = f_tx_empty | _1111;
    assign _7025 = ~ _1112;
    assign _7024 = ~ f_tb_load;
    assign _7026 = _7024 & _7025;
    assign _7030 = _7026 & _7029;
    assign _7021 = f_a_tx_op == _3331;
    assign _7019 = f_a_tx_op == _2335;
    assign _7022 = _7019 | _7021;
    assign _7023 = f_act_en & _7022;
    assign _7031 = _7023 ? _7030 : f_tx_last;
    assign _267 = _7031;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o18 <= _3264;
        else
            x_o18 <= _267;
    end
    assign _7038 = _665 ? _7037 : x_o18;
    assign f_tx_last = _7038;
    assign _1526 = _1324[61:61];
    assign _1525 = _1523 == _3269;
    assign _1527 = _1525 & _1526;
    assign _1528 = _1527 & f_tx_last;
    assign _1529 = ~ _1528;
    assign _1523 = _1324[60:57];
    always @* begin
        case (_1523)
        0:
            _1530 = _1529;
        1:
            _1530 = _1098;
        2:
            _1530 = _1099;
        3:
            _1530 = _1100;
        4:
            _1530 = _1112;
        5:
            _1530 = _1119;
        6:
            _1530 = f_flag6;
        7:
            _1530 = f_match_a;
        8:
            _1530 = _1170;
        9:
            _1530 = _1178;
        10:
            _1530 = _1186;
        11:
            _1530 = _1194;
        12:
            _1530 = _1204;
        13:
            _1530 = f_flag13;
        14:
            _1530 = _1239;
        default:
            _1530 = f_flag15;
        endcase
    end
    assign _1531 = _1530 ^ _1526;
    assign _1515 = { _1511,
                     gnd };
    assign _1514 = { gnd,
                     _1511 };
    assign _1516 = _1478 ? _1515 : _1514;
    assign _1511 = _1324[37:23];
    assign _1513 = _1511 == _1940;
    assign _1518 = _1513 ? _4631 : _1516;
    assign _1520 = _1518 == _4631;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1506 <= _1933;
        else
            _1506 <= _1503;
    end
    assign _1495 = { _1491,
                     gnd };
    assign _1494 = { gnd,
                     _1491 };
    assign _1496 = _1411 ? _1495 : _1494;
    assign _1490 = _742[65:51];
    assign _1489 = x_v5[65:51];
    assign _1487 = f_beat == _3293;
    assign _1488 = _734 & _1487;
    assign _1491 = _1488 ? _1490 : _1489;
    assign _1493 = _1491 == _1940;
    assign _1498 = _1493 ? _4631 : _1496;
    assign _1499 = { gnd,
                     _1498 };
    assign _1500 = _1499 + _1467;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1503 <= _1933;
        else
            _1503 <= _1500;
    end
    assign _1507 = _665 ? _1506 : _1503;
    assign _1508 = _1507 < _1405;
    assign _1509 = ~ _1508;
    assign _1481 = { _1479,
                     gnd };
    assign _1479 = _1324[22:8];
    assign _1480 = { gnd,
                     _1479 };
    assign _1478 = _1324[38:38];
    assign _1482 = _1478 ? _1481 : _1480;
    assign _1484 = _1482 == _1995;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1474 <= _1933;
        else
            _1474 <= _1471;
    end
    assign _1467 = { _4651,
                     _1466 };
    assign _1419 = { _1417,
                     gnd };
    assign _1416 = _742[50:36];
    assign _1415 = x_v5[50:36];
    assign _1413 = f_beat == _3293;
    assign _1414 = _734 & _1413;
    assign _1417 = _1414 ? _1416 : _1415;
    assign _1418 = { gnd,
                     _1417 };
    assign _1410 = _742[66:66];
    assign _1409 = x_v5[66:66];
    assign _1407 = f_beat == _3293;
    assign _1408 = _734 & _1407;
    assign _1411 = _1408 ? _1410 : _1409;
    assign _1420 = _1411 ? _1419 : _1418;
    assign _1421 = { gnd,
                     _1420 };
    assign _1468 = _1421 + _1467;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1471 <= _1933;
        else
            _1471 <= _1468;
    end
    assign _1475 = _665 ? _1474 : _1471;
    assign _1405 = { gnd,
                     _1402 };
    assign _1476 = _1405 < _1475;
    assign _1477 = ~ _1476;
    assign _1485 = _1477 | _1484;
    assign _1510 = _1485 & _1509;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7074 <= _1995;
        else
            _7074 <= x_o8;
    end
    assign _7065 = { _4204,
                     _7064 };
    assign _7058 = f_pre_fix & f_tick;
    assign _7059 = { _9166,
                     _7058 };
    assign _7055 = x_v8 + _9163;
    assign _7051 = x_v8 == _4631;
    assign _7052 = ~ _7051;
    assign _7053 = f_tick & _7052;
    assign _7056 = _7053 ? _7055 : x_v8;
    assign _7048 = f_ent_rst[2:2];
    assign _7049 = f_pre_fix & _7048;
    assign _7060 = _7049 ? _7059 : _7056;
    assign _7046 = f_a_rst[2:2];
    assign _7047 = f_act_en & _7046;
    assign _7066 = _7047 ? _7065 : _7060;
    assign _7068 = f_start_ok ? _1995 : _7066;
    assign _269 = _7068;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o8 <= _1995;
        else
            x_o8 <= _269;
    end
    assign _7075 = _665 ? _7074 : x_o8;
    assign x_v8 = _7075;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7298 <= _1995;
        else
            _7298 <= x_o9;
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1975 <= _3269;
        else
            _1975 <= _1972;
    end
    assign _1886 = _1856[0:0];
    assign _1888 = _1886 ? _1026 : _3269;
    assign _1883 = _1856[1:1];
    assign _1885 = _1883 ? _996 : _3269;
    assign _1889 = _1885 < _1888;
    assign _1890 = _1889 ? _1888 : _1885;
    assign _1878 = _1856[2:2];
    assign _1880 = _1878 ? _964 : _3269;
    assign _1875 = _1856[3:3];
    assign _1877 = _1875 ? _934 : _3269;
    assign _1881 = _1877 < _1880;
    assign _1882 = _1881 ? _1880 : _1877;
    assign _1891 = _1882 < _1890;
    assign _1892 = _1891 ? _1890 : _1882;
    assign _1868 = _1856[4:4];
    assign _1870 = _1868 ? _900 : _3269;
    assign _1865 = _1856[5:5];
    assign _1867 = _1865 ? _870 : _3269;
    assign _1871 = _1867 < _1870;
    assign _1872 = _1871 ? _1870 : _1867;
    assign _1860 = _1856[6:6];
    assign _1862 = _1860 ? _838 : _3269;
    assign _1855 = _742[35:28];
    assign _1854 = x_v3[35:28];
    assign _1852 = f_beat == _3287;
    assign _1853 = _734 & _1852;
    assign _1856 = _1853 ? _1855 : _1854;
    assign _1857 = _1856[7:7];
    assign _1859 = _1857 ? _808 : _3269;
    assign _1863 = _1859 < _1862;
    assign _1864 = _1863 ? _1862 : _1859;
    assign _1873 = _1864 < _1872;
    assign _1874 = _1873 ? _1872 : _1864;
    assign _1893 = _1874 < _1892;
    assign _1894 = _1893 ? _1892 : _1874;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1972 <= _3269;
        else
            _1972 <= _1894;
    end
    assign f_adjage3 = _665 ? _1975 : _1972;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1761 <= _3269;
        else
            _1761 <= _1758;
    end
    assign _1672 = _1642[0:0];
    assign _1674 = _1672 ? _1026 : _3269;
    assign _1669 = _1642[1:1];
    assign _1671 = _1669 ? _996 : _3269;
    assign _1675 = _1671 < _1674;
    assign _1676 = _1675 ? _1674 : _1671;
    assign _1664 = _1642[2:2];
    assign _1666 = _1664 ? _964 : _3269;
    assign _1661 = _1642[3:3];
    assign _1663 = _1661 ? _934 : _3269;
    assign _1667 = _1663 < _1666;
    assign _1668 = _1667 ? _1666 : _1663;
    assign _1677 = _1668 < _1676;
    assign _1678 = _1677 ? _1676 : _1668;
    assign _1654 = _1642[4:4];
    assign _1656 = _1654 ? _900 : _3269;
    assign _1651 = _1642[5:5];
    assign _1653 = _1651 ? _870 : _3269;
    assign _1657 = _1653 < _1656;
    assign _1658 = _1657 ? _1656 : _1653;
    assign _1646 = _1642[6:6];
    assign _1648 = _1646 ? _838 : _3269;
    assign _1641 = _742[63:56];
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7092 <= _9234;
        else
            _7092 <= x_o4;
    end
    assign _7088 = _7082 ? _742 : x_v4;
    assign _7085 = _7082 ? _742 : x_v4;
    assign _7086 = f_late ? _7085 : x_v4;
    assign _7081 = f_beat == _3291;
    assign _7079 = ~ f_in_compute;
    assign _7082 = _7079 & _7081;
    assign _7083 = _7082 ? _742 : x_v4;
    assign _7078 = x_v0 == _2427;
    assign _7084 = _7078 ? _7083 : x_v4;
    assign _7077 = x_v0 == _3331;
    assign _7087 = _7077 ? _7086 : _7084;
    assign _7076 = x_v0 == _2335;
    assign _7089 = _7076 ? _7088 : _7087;
    assign _271 = _7089;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o4 <= _9234;
        else
            x_o4 <= _271;
    end
    assign _7093 = _665 ? _7092 : x_o4;
    assign x_v4 = _7093;
    assign _1640 = x_v4[63:56];
    assign _1638 = f_beat == _3291;
    assign _1639 = _734 & _1638;
    assign _1642 = _1639 ? _1641 : _1640;
    assign _1643 = _1642[7:7];
    assign _1645 = _1643 ? _808 : _3269;
    assign _1649 = _1645 < _1648;
    assign _1650 = _1649 ? _1648 : _1645;
    assign _1659 = _1650 < _1658;
    assign _1660 = _1659 ? _1658 : _1650;
    assign _1679 = _1660 < _1678;
    assign _1680 = _1679 ? _1678 : _1660;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1758 <= _3269;
        else
            _1758 <= _1680;
    end
    assign f_adjage2 = _665 ? _1761 : _1758;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1547 <= _3269;
        else
            _1547 <= _1544;
    end
    assign _1458 = _1428[0:0];
    assign _1460 = _1458 ? _1026 : _3269;
    assign _1455 = _1428[1:1];
    assign _1457 = _1455 ? _996 : _3269;
    assign _1461 = _1457 < _1460;
    assign _1462 = _1461 ? _1460 : _1457;
    assign _1450 = _1428[2:2];
    assign _1452 = _1450 ? _964 : _3269;
    assign _1447 = _1428[3:3];
    assign _1449 = _1447 ? _934 : _3269;
    assign _1453 = _1449 < _1452;
    assign _1454 = _1453 ? _1452 : _1449;
    assign _1463 = _1454 < _1462;
    assign _1464 = _1463 ? _1462 : _1454;
    assign _1440 = _1428[4:4];
    assign _1442 = _1440 ? _900 : _3269;
    assign _1437 = _1428[5:5];
    assign _1439 = _1437 ? _870 : _3269;
    assign _1443 = _1439 < _1442;
    assign _1444 = _1443 ? _1442 : _1439;
    assign _1432 = _1428[6:6];
    assign _1434 = _1432 ? _838 : _3269;
    assign _1427 = _742[35:28];
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7110 <= _9234;
        else
            _7110 <= x_o5;
    end
    assign _7106 = _7100 ? _742 : x_v5;
    assign _7103 = _7100 ? _742 : x_v5;
    assign _7104 = f_late ? _7103 : x_v5;
    assign _7099 = f_beat == _3293;
    assign _7097 = ~ f_in_compute;
    assign _7100 = _7097 & _7099;
    assign _7101 = _7100 ? _742 : x_v5;
    assign _7096 = x_v0 == _2427;
    assign _7102 = _7096 ? _7101 : x_v5;
    assign _7095 = x_v0 == _3331;
    assign _7105 = _7095 ? _7104 : _7102;
    assign _7094 = x_v0 == _2335;
    assign _7107 = _7094 ? _7106 : _7105;
    assign _273 = _7107;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o5 <= _9234;
        else
            x_o5 <= _273;
    end
    assign _7111 = _665 ? _7110 : x_o5;
    assign x_v5 = _7111;
    assign _1426 = x_v5[35:28];
    assign _1424 = f_beat == _3293;
    assign _1425 = _734 & _1424;
    assign _1428 = _1425 ? _1427 : _1426;
    assign _1429 = _1428[7:7];
    assign _1431 = _1429 ? _808 : _3269;
    assign _1435 = _1431 < _1434;
    assign _1436 = _1435 ? _1434 : _1431;
    assign _1445 = _1436 < _1444;
    assign _1446 = _1445 ? _1444 : _1436;
    assign _1465 = _1446 < _1464;
    assign _1466 = _1465 ? _1464 : _1446;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1544 <= _3269;
        else
            _1544 <= _1466;
    end
    assign f_adjage1 = _665 ? _1547 : _1544;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1272 <= _3269;
        else
            _1272 <= _1269;
    end
    assign _1024 = { _3298,
                     f_tick };
    assign _1021 = { _3298,
                     f_tick };
    assign _1018 = f_tage0 + _3529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7125 <= _3269;
        else
            _7125 <= x_o37;
    end
    assign _7117 = f_late ? _1025 : _3269;
    assign _7114 = x_v0 == _2427;
    assign _7115 = _7114 ? _1025 : f_tage0;
    assign _7113 = x_v0 == _3331;
    assign _7118 = _7113 ? _7117 : _7115;
    assign _7112 = x_v0 == _2335;
    assign _7119 = _7112 ? _1025 : _7118;
    assign _275 = _7119;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o37 <= _3269;
        else
            x_o37 <= _275;
    end
    assign _7126 = _665 ? _7125 : x_o37;
    assign f_tage0 = _7126;
    assign _1013 = f_tage0 == _3525;
    assign _1014 = ~ _1013;
    assign _1011 = f_changed[0:0];
    assign _1015 = _1011 & _1014;
    assign _1016 = _1015 & f_tick;
    assign _1019 = _1016 ? _1018 : f_tage0;
    assign _1008 = f_changed[0:0];
    assign _1009 = ~ _1008;
    assign _1007 = f_chg_now[0:0];
    assign _1010 = _1007 & _1009;
    assign _1022 = _1010 ? _1021 : _1019;
    assign _1004 = f_changed[0:0];
    assign _1003 = f_chg_now[0:0];
    assign _1005 = _1003 | _1004;
    assign _1006 = f_pre_fix & _1005;
    assign _1025 = _1006 ? _1024 : _1022;
    assign _1000 = f_changed_all[0:0];
    assign _1001 = _734 & _1000;
    assign _1026 = _1001 ? _1025 : _3269;
    assign _998 = _761[0:0];
    assign _1027 = _998 ? _1026 : _3269;
    assign _994 = { _3298,
                    f_tick };
    assign _991 = { _3298,
                    f_tick };
    assign _988 = f_tage1 + _3529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7140 <= _3269;
        else
            _7140 <= x_o36;
    end
    assign _7132 = f_late ? _995 : _3269;
    assign _7129 = x_v0 == _2427;
    assign _7130 = _7129 ? _995 : f_tage1;
    assign _7128 = x_v0 == _3331;
    assign _7133 = _7128 ? _7132 : _7130;
    assign _7127 = x_v0 == _2335;
    assign _7134 = _7127 ? _995 : _7133;
    assign _277 = _7134;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o36 <= _3269;
        else
            x_o36 <= _277;
    end
    assign _7141 = _665 ? _7140 : x_o36;
    assign f_tage1 = _7141;
    assign _983 = f_tage1 == _3525;
    assign _984 = ~ _983;
    assign _981 = f_changed[1:1];
    assign _985 = _981 & _984;
    assign _986 = _985 & f_tick;
    assign _989 = _986 ? _988 : f_tage1;
    assign _978 = f_changed[1:1];
    assign _979 = ~ _978;
    assign _977 = f_chg_now[1:1];
    assign _980 = _977 & _979;
    assign _992 = _980 ? _991 : _989;
    assign _974 = f_changed[1:1];
    assign _973 = f_chg_now[1:1];
    assign _975 = _973 | _974;
    assign _976 = f_pre_fix & _975;
    assign _995 = _976 ? _994 : _992;
    assign _970 = f_changed_all[1:1];
    assign _971 = _734 & _970;
    assign _996 = _971 ? _995 : _3269;
    assign _968 = _761[1:1];
    assign _997 = _968 ? _996 : _3269;
    assign _1028 = _997 < _1027;
    assign _1029 = _1028 ? _1027 : _997;
    assign _962 = { _3298,
                    f_tick };
    assign _959 = { _3298,
                    f_tick };
    assign _956 = f_tage2 + _3529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7155 <= _3269;
        else
            _7155 <= x_o35;
    end
    assign _7147 = f_late ? _963 : _3269;
    assign _7144 = x_v0 == _2427;
    assign _7145 = _7144 ? _963 : f_tage2;
    assign _7143 = x_v0 == _3331;
    assign _7148 = _7143 ? _7147 : _7145;
    assign _7142 = x_v0 == _2335;
    assign _7149 = _7142 ? _963 : _7148;
    assign _279 = _7149;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o35 <= _3269;
        else
            x_o35 <= _279;
    end
    assign _7156 = _665 ? _7155 : x_o35;
    assign f_tage2 = _7156;
    assign _951 = f_tage2 == _3525;
    assign _952 = ~ _951;
    assign _949 = f_changed[2:2];
    assign _953 = _949 & _952;
    assign _954 = _953 & f_tick;
    assign _957 = _954 ? _956 : f_tage2;
    assign _946 = f_changed[2:2];
    assign _947 = ~ _946;
    assign _945 = f_chg_now[2:2];
    assign _948 = _945 & _947;
    assign _960 = _948 ? _959 : _957;
    assign _942 = f_changed[2:2];
    assign _941 = f_chg_now[2:2];
    assign _943 = _941 | _942;
    assign _944 = f_pre_fix & _943;
    assign _963 = _944 ? _962 : _960;
    assign _938 = f_changed_all[2:2];
    assign _939 = _734 & _938;
    assign _964 = _939 ? _963 : _3269;
    assign _936 = _761[2:2];
    assign _965 = _936 ? _964 : _3269;
    assign _932 = { _3298,
                    f_tick };
    assign _929 = { _3298,
                    f_tick };
    assign _926 = f_tage3 + _3529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7170 <= _3269;
        else
            _7170 <= x_o34;
    end
    assign _7162 = f_late ? _933 : _3269;
    assign _7159 = x_v0 == _2427;
    assign _7160 = _7159 ? _933 : f_tage3;
    assign _7158 = x_v0 == _3331;
    assign _7163 = _7158 ? _7162 : _7160;
    assign _7157 = x_v0 == _2335;
    assign _7164 = _7157 ? _933 : _7163;
    assign _281 = _7164;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o34 <= _3269;
        else
            x_o34 <= _281;
    end
    assign _7171 = _665 ? _7170 : x_o34;
    assign f_tage3 = _7171;
    assign _921 = f_tage3 == _3525;
    assign _922 = ~ _921;
    assign _919 = f_changed[3:3];
    assign _923 = _919 & _922;
    assign _924 = _923 & f_tick;
    assign _927 = _924 ? _926 : f_tage3;
    assign _916 = f_changed[3:3];
    assign _917 = ~ _916;
    assign _915 = f_chg_now[3:3];
    assign _918 = _915 & _917;
    assign _930 = _918 ? _929 : _927;
    assign _912 = f_changed[3:3];
    assign _911 = f_chg_now[3:3];
    assign _913 = _911 | _912;
    assign _914 = f_pre_fix & _913;
    assign _933 = _914 ? _932 : _930;
    assign _908 = f_changed_all[3:3];
    assign _909 = _734 & _908;
    assign _934 = _909 ? _933 : _3269;
    assign _906 = _761[3:3];
    assign _935 = _906 ? _934 : _3269;
    assign _966 = _935 < _965;
    assign _967 = _966 ? _965 : _935;
    assign _1030 = _967 < _1029;
    assign _1031 = _1030 ? _1029 : _967;
    assign _898 = { _3298,
                    f_tick };
    assign _895 = { _3298,
                    f_tick };
    assign _892 = f_tage4 + _3529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7185 <= _3269;
        else
            _7185 <= x_o33;
    end
    assign _7177 = f_late ? _899 : _3269;
    assign _7174 = x_v0 == _2427;
    assign _7175 = _7174 ? _899 : f_tage4;
    assign _7173 = x_v0 == _3331;
    assign _7178 = _7173 ? _7177 : _7175;
    assign _7172 = x_v0 == _2335;
    assign _7179 = _7172 ? _899 : _7178;
    assign _283 = _7179;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o33 <= _3269;
        else
            x_o33 <= _283;
    end
    assign _7186 = _665 ? _7185 : x_o33;
    assign f_tage4 = _7186;
    assign _887 = f_tage4 == _3525;
    assign _888 = ~ _887;
    assign _885 = f_changed[4:4];
    assign _889 = _885 & _888;
    assign _890 = _889 & f_tick;
    assign _893 = _890 ? _892 : f_tage4;
    assign _882 = f_changed[4:4];
    assign _883 = ~ _882;
    assign _881 = f_chg_now[4:4];
    assign _884 = _881 & _883;
    assign _896 = _884 ? _895 : _893;
    assign _878 = f_changed[4:4];
    assign _877 = f_chg_now[4:4];
    assign _879 = _877 | _878;
    assign _880 = f_pre_fix & _879;
    assign _899 = _880 ? _898 : _896;
    assign _874 = f_changed_all[4:4];
    assign _875 = _734 & _874;
    assign _900 = _875 ? _899 : _3269;
    assign _872 = _761[4:4];
    assign _901 = _872 ? _900 : _3269;
    assign _868 = { _3298,
                    f_tick };
    assign _865 = { _3298,
                    f_tick };
    assign _862 = f_tage5 + _3529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7200 <= _3269;
        else
            _7200 <= x_o32;
    end
    assign _7192 = f_late ? _869 : _3269;
    assign _7189 = x_v0 == _2427;
    assign _7190 = _7189 ? _869 : f_tage5;
    assign _7188 = x_v0 == _3331;
    assign _7193 = _7188 ? _7192 : _7190;
    assign _7187 = x_v0 == _2335;
    assign _7194 = _7187 ? _869 : _7193;
    assign _285 = _7194;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o32 <= _3269;
        else
            x_o32 <= _285;
    end
    assign _7201 = _665 ? _7200 : x_o32;
    assign f_tage5 = _7201;
    assign _857 = f_tage5 == _3525;
    assign _858 = ~ _857;
    assign _855 = f_changed[5:5];
    assign _859 = _855 & _858;
    assign _860 = _859 & f_tick;
    assign _863 = _860 ? _862 : f_tage5;
    assign _852 = f_changed[5:5];
    assign _853 = ~ _852;
    assign _851 = f_chg_now[5:5];
    assign _854 = _851 & _853;
    assign _866 = _854 ? _865 : _863;
    assign _848 = f_changed[5:5];
    assign _847 = f_chg_now[5:5];
    assign _849 = _847 | _848;
    assign _850 = f_pre_fix & _849;
    assign _869 = _850 ? _868 : _866;
    assign _844 = f_changed_all[5:5];
    assign _845 = _734 & _844;
    assign _870 = _845 ? _869 : _3269;
    assign _842 = _761[5:5];
    assign _871 = _842 ? _870 : _3269;
    assign _902 = _871 < _901;
    assign _903 = _902 ? _901 : _871;
    assign _836 = { _3298,
                    f_tick };
    assign _833 = { _3298,
                    f_tick };
    assign _830 = f_tage6 + _3529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7215 <= _3269;
        else
            _7215 <= x_o31;
    end
    assign _7207 = f_late ? _837 : _3269;
    assign _7204 = x_v0 == _2427;
    assign _7205 = _7204 ? _837 : f_tage6;
    assign _7203 = x_v0 == _3331;
    assign _7208 = _7203 ? _7207 : _7205;
    assign _7202 = x_v0 == _2335;
    assign _7209 = _7202 ? _837 : _7208;
    assign _287 = _7209;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o31 <= _3269;
        else
            x_o31 <= _287;
    end
    assign _7216 = _665 ? _7215 : x_o31;
    assign f_tage6 = _7216;
    assign _825 = f_tage6 == _3525;
    assign _826 = ~ _825;
    assign _823 = f_changed[6:6];
    assign _827 = _823 & _826;
    assign _828 = _827 & f_tick;
    assign _831 = _828 ? _830 : f_tage6;
    assign _820 = f_changed[6:6];
    assign _821 = ~ _820;
    assign _819 = f_chg_now[6:6];
    assign _822 = _819 & _821;
    assign _834 = _822 ? _833 : _831;
    assign _816 = f_changed[6:6];
    assign _815 = f_chg_now[6:6];
    assign _817 = _815 | _816;
    assign _818 = f_pre_fix & _817;
    assign _837 = _818 ? _836 : _834;
    assign _812 = f_changed_all[6:6];
    assign _813 = _734 & _812;
    assign _838 = _813 ? _837 : _3269;
    assign _810 = _761[6:6];
    assign _839 = _810 ? _838 : _3269;
    assign _806 = { _3298,
                    f_tick };
    assign _803 = { _3298,
                    f_tick };
    assign _800 = f_tage7 + _3529;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7230 <= _3269;
        else
            _7230 <= x_o30;
    end
    assign _7222 = f_late ? _807 : _3269;
    assign _7219 = x_v0 == _2427;
    assign _7220 = _7219 ? _807 : f_tage7;
    assign _7218 = x_v0 == _3331;
    assign _7223 = _7218 ? _7222 : _7220;
    assign _7217 = x_v0 == _2335;
    assign _7224 = _7217 ? _807 : _7223;
    assign _289 = _7224;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o30 <= _3269;
        else
            x_o30 <= _289;
    end
    assign _7231 = _665 ? _7230 : x_o30;
    assign f_tage7 = _7231;
    assign _786 = f_tage7 == _3525;
    assign _787 = ~ _786;
    assign _784 = f_changed[7:7];
    assign _788 = _784 & _787;
    assign _798 = _788 & f_tick;
    assign _801 = _798 ? _800 : f_tage7;
    assign _781 = f_changed[7:7];
    assign _782 = ~ _781;
    assign _780 = f_chg_now[7:7];
    assign _783 = _780 & _782;
    assign _804 = _783 ? _803 : _801;
    assign _777 = f_changed[7:7];
    assign _776 = f_chg_now[7:7];
    assign _778 = _776 | _777;
    assign _779 = f_pre_fix & _778;
    assign _807 = _779 ? _806 : _804;
    assign _764 = f_changed_all[7:7];
    assign _765 = _734 & _764;
    assign _808 = _765 ? _807 : _3269;
    assign _760 = _742[63:56];
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7248 <= _9234;
        else
            _7248 <= x_o6;
    end
    assign _7244 = _7238 ? _742 : x_v6;
    assign _7241 = _7238 ? _742 : x_v6;
    assign _7242 = f_late ? _7241 : x_v6;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _741 <= _9234;
        else
            _741 <= _374;
    end
    assign _742 = _665 ? _741 : _374;
    assign _7237 = f_beat == _3296;
    assign _7235 = ~ f_in_compute;
    assign _7238 = _7235 & _7237;
    assign _7239 = _7238 ? _742 : x_v6;
    assign _7234 = x_v0 == _2427;
    assign _7240 = _7234 ? _7239 : x_v6;
    assign _7233 = x_v0 == _3331;
    assign _7243 = _7233 ? _7242 : _7240;
    assign _7232 = x_v0 == _2335;
    assign _7245 = _7232 ? _7244 : _7243;
    assign _291 = _7245;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o6 <= _9234;
        else
            x_o6 <= _291;
    end
    assign _7249 = _665 ? _7248 : x_o6;
    assign x_v6 = _7249;
    assign _759 = x_v6[63:56];
    assign _757 = f_beat == _3296;
    assign _734 = f_in_fetch | f_late;
    assign _758 = _734 & _757;
    assign _761 = _758 ? _760 : _759;
    assign _762 = _761[7:7];
    assign _809 = _762 ? _808 : _3269;
    assign _840 = _809 < _839;
    assign _841 = _840 ? _839 : _809;
    assign _904 = _841 < _903;
    assign _905 = _904 ? _903 : _841;
    assign _1032 = _905 < _1031;
    assign _1033 = _1032 ? _1031 : _905;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1269 <= _3269;
        else
            _1269 <= _1033;
    end
    assign f_adjage0 = _665 ? _1272 : _1269;
    always @* begin
        case (f_winner)
        0:
            _7062 = f_adjage0;
        1:
            _7062 = f_adjage1;
        2:
            _7062 = f_adjage2;
        default:
            _7062 = f_adjage3;
        endcase
    end
    assign _7064 = f_entry_now ? _3269 : _7062;
    assign _7289 = { _4204,
                     _7064 };
    assign _7285 = f_pre_fix & f_tick;
    assign _7286 = { _9166,
                     _7285 };
    assign _7282 = x_v9 + _9163;
    assign _7278 = x_v9 == _4631;
    assign _7279 = ~ _7278;
    assign _795 = 9'b111111111;
    assign _796 = x_v21 == _795;
    assign _793 = 6'b111111;
    assign _792 = x_v21[5:0];
    assign _794 = _792 == _793;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7259 <= _4648;
        else
            _7259 <= x_o21;
    end
    assign _7250 = 9'b000000001;
    assign _7251 = x_v21 + _7250;
    assign _7253 = f_start_ok ? _4648 : _7251;
    assign _293 = _7253;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o21 <= _4648;
        else
            x_o21 <= _293;
    end
    assign _7260 = _665 ? _7259 : x_o21;
    assign x_v21 = _7260;
    assign _789 = x_v21[2:0];
    assign _791 = _789 == _2405;
    always @* begin
        case (_771)
        0:
            f_tick = vdd;
        1:
            f_tick = _791;
        2:
            f_tick = _794;
        default:
            f_tick = _796;
        endcase
    end
    assign _7280 = f_tick & _7279;
    assign _7283 = _7280 ? _7282 : x_v9;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7271 <= _3298;
        else
            _7271 <= x_o48;
    end
    assign _7262 = _2027 ? _7043 : _3298;
    assign _7263 = f_in_eval ? _7262 : f_ent_rst;
    assign _7265 = f_start_ok ? _2405 : _7263;
    assign _295 = _7265;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o48 <= _3298;
        else
            x_o48 <= _295;
    end
    assign _7272 = _665 ? _7271 : x_o48;
    assign f_ent_rst = _7272;
    assign _7275 = f_ent_rst[1:1];
    assign _771 = f_rec[54:53];
    assign _773 = _771 == _3355;
    assign _774 = ~ _773;
    assign _769 = f_beat == _3293;
    assign _298 = host_pre_entry;
    assign _767 = _298 & f_in_fetch;
    assign _770 = _767 & _769;
    assign f_pre_fix = _770 & _774;
    assign _7276 = f_pre_fix & _7275;
    assign _7287 = _7276 ? _7286 : _7283;
    assign _7273 = f_a_rst[1:1];
    assign _7274 = f_act_en & _7273;
    assign _7290 = _7274 ? _7289 : _7287;
    assign _7292 = f_start_ok ? _1995 : _7290;
    assign _299 = _7292;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o9 <= _1995;
        else
            x_o9 <= _299;
    end
    assign _7299 = _665 ? _7298 : x_o9;
    assign x_v9 = _7299;
    assign _1401 = _1324[56:55];
    always @* begin
        case (_1401)
        0:
            _1402 = f_clk0;
        1:
            _1402 = x_v9;
        2:
            _1402 = x_v8;
        default:
            _1402 = x_v8;
        endcase
    end
    assign _1404 = _1402 == _4631;
    assign _1521 = _1404 ? _1520 : _1510;
    assign _712 = { f_in_eval,
                    f_in_eval };
    assign _713 = { _712,
                    _712 };
    assign _714 = { _713,
                    _713 };
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7315 <= _2273;
        else
            _7315 <= _7312;
    end
    assign f_chgmask3 = _1345[7:0];
    assign f_chgmask2 = _1333[7:0];
    assign f_chgmask0 = _681[7:0];
    always @* begin
        case (f_winner)
        0:
            _7305 = f_chgmask0;
        1:
            _7305 = f_chgmask1;
        2:
            _7305 = f_chgmask2;
        default:
            _7305 = f_chgmask3;
        endcase
    end
    assign _7306 = _2027 ? _7305 : _2273;
    assign _7307 = ~ _7306;
    assign f_watch = f_rec[48:41];
    assign _7302 = ~ f_watch;
    assign _7303 = f_changed_all & _7302;
    assign _7308 = _7303 & _7307;
    assign _302 = host_keep_chg;
    assign _7300 = f_in_eval & _302;
    assign _7309 = _7300 ? _7308 : _2273;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7312 <= _2273;
        else
            _7312 <= _7309;
    end
    assign _7316 = _665 ? _7315 : _7312;
    assign f_kept = _7316;
    assign _715 = f_kept & _714;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _708 <= _2273;
        else
            _708 <= _705;
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _705 <= _2273;
        else
            _705 <= f_pins_s;
    end
    assign _709 = _665 ? _708 : _705;
    assign f_chg_now = f_pins_s ^ _709;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9153 <= _2273;
        else
            _9153 <= x_o7;
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9133 <= _683;
        else
            _9133 <= x_o2;
    end
    assign _305 = host_start_loc_b;
    assign _307 = host_start_loc;
    assign _9129 = f_slot ? _305 : _307;
    assign _9126 = _6199 ? _6197 : x_v2;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7324 <= _683;
        else
            _7324 <= x_o47;
    end
    assign _309 = host_recover_loc_b;
    assign _311 = host_recover_loc;
    assign _7317 = f_slot ? _309 : _311;
    assign _7318 = f_start_ok ? _7317 : x_v47;
    assign _312 = _7318;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o47 <= _683;
        else
            x_o47 <= _312;
    end
    assign _7325 = _665 ? _7324 : x_o47;
    assign x_v47 = _7325;
    assign f_policy = f_rec[50:49];
    assign _9123 = f_policy == _3331;
    assign _9124 = _9123 ? x_v47 : x_v2;
    assign _9125 = f_viol_now ? _9124 : x_v2;
    assign _9127 = _2027 ? _9126 : _9125;
    assign _9116 = _5625[9:4];
    assign _9115 = _5625[15:10];
    assign _5707 = ~ f_cmp_n1;
    assign _5705 = f_cmp_res[7:7];
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7336 <= _3264;
        else
            _7336 <= x_o55;
    end
    assign _7327 = f_cmp_run ? f_cmp_n1 : f_cmp_n;
    assign _7326 = x_v0 == _2427;
    assign _7328 = _7326 ? _7327 : f_cmp_n;
    assign _7330 = f_start_ok ? _3264 : _7328;
    assign _314 = _7330;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o55 <= _3264;
        else
            x_o55 <= _314;
    end
    assign _7337 = _665 ? _7336 : x_o55;
    assign f_cmp_n = _7337;
    assign f_cmp_n1 = _5627 ? _5705 : f_cmp_n;
    assign _5704 = ~ f_cmp_c1;
    assign _5692 = ~ f_cmp_z1;
    assign _5686 = f_cmp_a[7:1];
    assign _5685 = _5675 & f_cmp_c;
    assign _5687 = { _5685,
                     _5686 };
    assign _5684 = f_cmp_a ^ f_cmp_b;
    assign _5683 = f_cmp_a & f_cmp_b;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7348 <= _3264;
        else
            _7348 <= x_o54;
    end
    assign _5701 = f_cmp_a[0:0];
    assign _5699 = _5681[8:8];
    assign _5700 = _5699 ^ _5663;
    assign _5702 = _5696 ? _5701 : _5700;
    assign _5696 = _2503 == _2405;
    assign _5693 = _2503[2:2];
    assign _5694 = ~ _5693;
    assign _5697 = _5694 | _5696;
    assign _5698 = _5627 & _5697;
    assign f_cmp_c1 = _5698 ? _5702 : f_cmp_c;
    assign _7339 = f_cmp_run ? f_cmp_c1 : f_cmp_c;
    assign _7338 = x_v0 == _2427;
    assign _7340 = _7338 ? _7339 : f_cmp_c;
    assign _7342 = f_start_ok ? _3264 : _7340;
    assign _316 = _7342;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o54 <= _3264;
        else
            x_o54 <= _316;
    end
    assign _7349 = _665 ? _7348 : x_o54;
    assign f_cmp_c = _7349;
    assign _5678 = f_cmp_c ^ _5663;
    assign _5675 = f_cmp_op[3:3];
    assign _5674 = _2503 == _3296;
    assign _5676 = _5674 & _5675;
    assign _5672 = _2503 == _3291;
    assign _5677 = _5672 | _5676;
    assign _5679 = _5677 ? _5678 : _5663;
    assign _5680 = { _2273,
                     _5679 };
    assign _5662 = _2503 == _3293;
    assign _5660 = _2503 == _3296;
    assign _5663 = _5660 | _5662;
    assign _5664 = { _5663,
                     _5663 };
    assign _5665 = { _5664,
                     _5664 };
    assign _5666 = { _5665,
                     _5665 };
    assign _5657 = f_cmp_op[21:14];
    assign _5654 = f_clk0[15:8];
    assign _5653 = f_clk0[7:0];
    assign _5655 = _5640 ? _5654 : _5653;
    assign _5647 = f_tb_ok & _2538;
    assign _5648 = ~ _5647;
    assign _5649 = { _5648,
                     _5648 };
    assign _5650 = { _5649,
                     _5649 };
    assign _5651 = { _5650,
                     _5650 };
    assign _5652 = f_tb_q | _5651;
    assign _5646 = f_cmp_op[12:10];
    always @* begin
        case (_5646)
        0:
            _5656 = f_cmp_r0;
        1:
            _5656 = f_cmp_r1;
        2:
            _5656 = f_cmp_r2;
        3:
            _5656 = f_cmp_r3;
        4:
            _5656 = f_rx_sr;
        5:
            _5656 = _5652;
        6:
            _5656 = x_v16;
        default:
            _5656 = _5655;
        endcase
    end
    assign f_cmp_b = _2525 ? _5657 : _5656;
    assign _5667 = f_cmp_b ^ _5666;
    assign _5668 = { gnd,
                     _5667 };
    assign _5642 = f_clk0[15:8];
    assign _5641 = f_clk0[7:0];
    assign _5639 = f_cmp_op[14:14];
    assign _2525 = f_cmp_op[13:13];
    assign _5638 = ~ _2525;
    assign _5640 = _5638 & _5639;
    assign _5643 = _5640 ? _5642 : _5641;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7378 <= _2273;
        else
            _7378 <= x_o16;
    end
    assign _7369 = f_cmp_op[6:4];
    assign _7371 = _7369 == _3285;
    assign _7366 = _2503 == _3293;
    assign _7367 = ~ _7366;
    assign _7368 = f_cmp_run & _7367;
    assign _7372 = _7368 & _7371;
    assign _7373 = _7372 ? f_cmp_res : _7364;
    assign _7374 = f_cmp_run ? _7373 : _7364;
    assign _319 = host_cnt_b;
    assign _7361 = x_v16 + _3821;
    assign _321 = host_cnt_a;
    assign _323 = host_cnt_updown;
    assign _7362 = _323 ? _7361 : _321;
    assign _7359 = x_v16 - _3821;
    assign _7356 = f_rec[22:21];
    assign _7354 = _1345[90:89];
    assign _7353 = _1333[90:89];
    assign _7352 = _1324[90:89];
    assign _7351 = _681[90:89];
    always @* begin
        case (f_winner)
        0:
            _7355 = _7351;
        1:
            _7355 = _7352;
        2:
            _7355 = _7353;
        default:
            _7355 = _7354;
        endcase
    end
    assign _7357 = f_entry_now ? _7356 : _7355;
    always @* begin
        case (_7357)
        0:
            _7363 = x_v16;
        1:
            _7363 = _7359;
        2:
            _7363 = _7362;
        default:
            _7363 = _319;
        endcase
    end
    assign _7364 = f_act_en ? _7363 : x_v16;
    assign _7350 = x_v0 == _2427;
    assign _7375 = _7350 ? _7374 : _7364;
    assign _324 = _7375;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o16 <= _2273;
        else
            x_o16 <= _324;
    end
    assign _7379 = _665 ? _7378 : x_o16;
    assign x_v16 = _7379;
    assign _7386 = f_tb_infl ? _3307 : f_tb_ok;
    assign _7388 = _7381 ? _3264 : _7386;
    assign _7390 = f_cmp_ptr ? _3264 : _7388;
    assign _7392 = _3367 ? _3264 : _7390;
    assign _326 = _7392;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_ok <= _3264;
        else
            f_tb_ok <= _326;
    end
    assign _5632 = f_tb_ok & _2538;
    assign _5633 = ~ _5632;
    assign _5634 = { _5633,
                     _5633 };
    assign _5635 = { _5634,
                     _5634 };
    assign _5636 = { _5635,
                     _5635 };
    assign _7753 = ~ f_tb_wv;
    assign _3514 = f_pkt_tx_req1 | _3513;
    assign _3515 = ~ _3514;
    assign _3453 = ~ _3452;
    assign _3448 = ~ _3447;
    assign _8962 = ~ _2554;
    assign _8963 = _605 & _8962;
    assign _8964 = _8963 | _2547;
    assign _8967 = _8964 ? _2335 : _3331;
    assign _8955 = ~ _2868;
    assign _8956 = _2736 & _8955;
    assign _8957 = _1165 | _8956;
    assign _8958 = _8957 | _8947;
    assign _8960 = _8958 ? _3331 : _8954;
    assign _8941 = g_run_0 + _3296;
    assign _8938 = g_run_0 + _3296;
    assign _8934 = vdd == g_last_0;
    assign _8932 = g_run_0 == _3298;
    assign _8933 = ~ _8932;
    assign _8935 = _8933 & _8934;
    assign _8939 = _8935 ? _8938 : _3296;
    assign _8930 = _589 == _3331;
    assign _8942 = _8930 ? _8941 : _8939;
    assign _8943 = _8942 == _328;
    assign _8924 = g_run_0 + _3296;
    assign _8920 = gnd == g_last_0;
    assign _8918 = g_run_0 == _3298;
    assign _8919 = ~ _8918;
    assign _8921 = _8919 & _8920;
    assign _8925 = _8921 ? _8924 : _3296;
    assign _8916 = _589 == _3331;
    assign _8927 = _8916 ? _3298 : _8925;
    assign _8928 = _8927 == _328;
    assign _8944 = _3690 ? _8943 : _8928;
    assign _8945 = _2739 & _8944;
    assign _8946 = ~ _8945;
    assign _8912 = g_left_0 == _6728;
    assign _8910 = g_left_0 == _683;
    assign _8913 = _6787 ? _8912 : _8910;
    assign _8905 = g_cnt_0 + _9163;
    assign _8906 = _8905 == _2757;
    assign _8903 = g_cnt_0 == _2757;
    assign _8907 = _2825 ? _8906 : _8903;
    assign _8901 = ~ _3699;
    assign _8899 = ~ g_hunt_0;
    assign _8900 = _2817 & _8899;
    assign _8902 = _8900 & _8901;
    assign _8908 = _8902 & _8907;
    assign _8914 = _8908 & _8913;
    assign _8947 = _8914 & _8946;
    assign _8949 = _8947 ? _2427 : _8898;
    assign _8951 = _3699 ? _3355 : _8949;
    assign _8895 = _2868 ? _8893 : _2427;
    assign _8889 = _2545 & _2573;
    assign _8891 = _8889 ? _3331 : g_mode_0;
    assign _8893 = _2549 ? _3331 : _8891;
    assign _8896 = _2736 ? _8895 : _8893;
    assign _8898 = _3665 ? _3355 : _8896;
    assign _2813 = _2807 == _1995;
    assign _2810 = _2628 == _2807;
    assign _2801 = _577[15:2];
    assign _2802 = { _3355,
                     _2801 };
    assign _2798 = _577[15:1];
    assign _2799 = { _3264,
                     _2798 };
    assign _2803 = _2799 + _2802;
    assign _2795 = _577[15:1];
    assign _2796 = { _3264,
                     _2795 };
    assign _2793 = _605 & _2575;
    assign _2804 = _2793 ? _2803 : _2796;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2807 <= _1995;
        else
            _2807 <= _2804;
    end
    assign _2808 = g_ph_0 == _2807;
    assign _2792 = ~ _2694;
    assign _2809 = _2792 & _2808;
    assign _2811 = _2687 ? _2810 : _2809;
    assign _2814 = _2585 ? _2813 : _2811;
    assign _8881 = ~ _2667;
    assign _8879 = ~ _3679;
    assign _8877 = ~ _2554;
    assign _8878 = _2575 & _8877;
    assign _8880 = _8878 & _8879;
    assign _8882 = _8880 & _8881;
    assign _8875 = ~ _6768;
    assign _8876 = g_hunt_0 & _8875;
    assign _8883 = _8876 & _8882;
    assign _8884 = _2818 ? _8883 : _8874;
    assign _3697 = _3690 == _3696;
    assign _3698 = ~ _3697;
    assign _328 = host_lane0_stuff_len;
    assign _8866 = g_run_0 + _3296;
    assign _8867 = _3690 ? _8866 : _3298;
    assign _8862 = g_run_0 + _3296;
    assign _8858 = _3690 == g_last_0;
    assign _8856 = g_run_0 == _3298;
    assign _8857 = ~ _8856;
    assign _8859 = _8857 & _8858;
    assign _8863 = _8859 ? _8862 : _3296;
    assign _8854 = _589 == _3331;
    assign _8868 = _8854 ? _8867 : _8863;
    assign _8869 = _3699 ? _8852 : _8868;
    assign _8848 = g_run_0 + _3296;
    assign _8849 = _7538 ? _8848 : _3298;
    assign _8844 = g_run_0 + _3296;
    assign _8840 = _7538 == g_last_0;
    assign _8838 = g_run_0 == _3298;
    assign _8839 = ~ _8838;
    assign _8841 = _8839 & _8840;
    assign _8845 = _8841 ? _8844 : _3296;
    assign _8836 = _589 == _3331;
    assign _8850 = _8836 ? _8849 : _8845;
    assign _8851 = _2868 ? _8850 : g_run_0;
    assign _2551 = ~ _605;
    assign _8833 = ~ _3467;
    assign _8826 = _3452 ? _3307 : _3447;
    assign _329 = _3447;
    assign _2776 = ~ _329;
    assign _2770 = _613[2:2];
    assign _2769 = _613[0:0];
    assign _2771 = _2769 ^ _2770;
    assign _2772 = _665 & _2771;
    assign _2773 = ~ _2772;
    assign _2774 = ~ _2773;
    assign _8624 = _543 + _4587;
    assign _8622 = _543 - _4587;
    assign _8625 = _6340 ? _8624 : _8622;
    assign _3798 = _543 == _4098;
    assign _6339 = ~ _3798;
    assign _6336 = ~ _541;
    assign _331 = host_tx_push;
    assign _6337 = _331 & _6336;
    assign _8618 = _7596 ? _3828 : _3264;
    assign _3838 = _613[3:3];
    assign _3837 = _613[0:0];
    assign _3839 = _3837 ^ _3838;
    assign _3840 = _665 & _3839;
    assign _3841 = ~ _3840;
    assign _3833 = _613[3:3];
    assign _3832 = _613[1:1];
    assign _3834 = _3832 ^ _3833;
    assign _3835 = _665 & _3834;
    assign _3836 = ~ _3835;
    assign _3842 = _541 ? _3841 : _3836;
    assign _3829 = _521 & _537;
    assign _3830 = ~ _3829;
    assign _3239 = ~ g_rx_push;
    assign _3233 = g_bitpos + _3296;
    assign _3228 = ~ _3102;
    assign g_tx_bit = _3094 & _3226;
    assign _3229 = g_tx_bit & _3228;
    assign _3230 = _3229 & g_data_left;
    assign _3231 = _3192 | _3230;
    assign _3234 = _3231 ? _3233 : g_bitpos;
    assign _3236 = _3234 == _3298;
    assign _3237 = ~ _3236;
    assign _3217 = ~ _496;
    assign _3216 = _3215 & _537;
    assign _3218 = _3216 & _3217;
    assign _3238 = _3218 & _3237;
    assign _3240 = _3238 & _3239;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3243 <= _3264;
        else
            _3243 <= _3240;
    end
    assign _3203 = _3202 & _496;
    assign _3204 = ~ _3203;
    assign _3194 = g_bitpos == _2405;
    assign _3188 = g_cnt[5:0];
    assign _3189 = _3188 < _486;
    assign _3190 = ~ _3189;
    assign _3185 = 10'b0000000000;
    assign _3184 = g_cnt[15:6];
    assign _3186 = _3184 == _3185;
    assign _3187 = ~ _3186;
    assign _3191 = _3187 | _3190;
    assign _3181 = ~ g_hunt;
    assign _8606 = ~ _2918;
    assign _8607 = _537 & _8606;
    assign _8608 = _8607 | _2911;
    assign _8611 = _8608 ? _2335 : _3331;
    assign _8599 = ~ _3226;
    assign _8600 = _3094 & _8599;
    assign _8601 = _1199 | _8600;
    assign _8602 = _8601 | _8591;
    assign _8604 = _8602 ? _3331 : _8598;
    assign _8585 = g_run + _3296;
    assign _8582 = g_run + _3296;
    assign _8578 = vdd == g_last;
    assign _8576 = g_run == _3298;
    assign _8577 = ~ _8576;
    assign _8579 = _8577 & _8578;
    assign _8583 = _8579 ? _8582 : _3296;
    assign _8574 = _524 == _3331;
    assign _8586 = _8574 ? _8585 : _8583;
    assign _8587 = _8586 == _335;
    assign _8568 = g_run + _3296;
    assign _8564 = gnd == g_last;
    assign _8562 = g_run == _3298;
    assign _8563 = ~ _8562;
    assign _8565 = _8563 & _8564;
    assign _8569 = _8565 ? _8568 : _3296;
    assign _8560 = _524 == _3331;
    assign _8571 = _8560 ? _3298 : _8569;
    assign _8572 = _8571 == _335;
    assign _8588 = _3762 ? _8587 : _8572;
    assign _8589 = _3097 & _8588;
    assign _8590 = ~ _8589;
    assign _8556 = g_left == _6728;
    assign _8554 = g_left == _683;
    assign _8557 = _6705 ? _8556 : _8554;
    assign _8549 = g_cnt + _9163;
    assign _8550 = _8549 == _3115;
    assign _8547 = g_cnt == _3115;
    assign _8551 = _3183 ? _8550 : _8547;
    assign _8545 = ~ _3771;
    assign _8543 = ~ g_hunt;
    assign _8544 = _3175 & _8543;
    assign _8546 = _8544 & _8545;
    assign _8552 = _8546 & _8551;
    assign _8558 = _8552 & _8557;
    assign _8591 = _8558 & _8590;
    assign _8593 = _8591 ? _2427 : _8542;
    assign _8595 = _3771 ? _3355 : _8593;
    assign _8539 = _3226 ? _8537 : _2427;
    assign _8533 = _2909 & _2937;
    assign _8535 = _8533 ? _3331 : g_mode;
    assign _8537 = _2913 ? _3331 : _8535;
    assign _8540 = _3094 ? _8539 : _8537;
    assign _7426 = _3226 ? _7425 : _7395;
    assign _7427 = _3094 ? _7426 : _7395;
    assign _332 = _7427;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7395 <= _3264;
        else
            _7395 <= _332;
    end
    assign _7439 = ~ _7425;
    assign _7437 = ~ f_lane1_out;
    assign _7438 = _7425 ? f_lane1_out : _7437;
    always @* begin
        case (_531)
        0:
            _7440 = _7425;
        1:
            _7440 = _7438;
        2:
            _7440 = _7439;
        default:
            _7440 = _7425;
        endcase
    end
    assign _7441 = _3226 ? _7440 : _3307;
    assign _7442 = _3094 ? _7441 : f_lane1_out;
    assign _7434 = ~ _3093;
    assign _7431 = _531 == _3331;
    assign _7428 = ~ _537;
    assign _7429 = _2907 & _7428;
    assign _7432 = _7429 & _7431;
    assign _7433 = _7432 & _3174;
    assign _7435 = _7433 & _7434;
    assign _7443 = _7435 ? _7395 : _7442;
    assign _7445 = _3737 ? _3307 : _7443;
    assign _7447 = _3215 ? _3307 : _7445;
    assign _7449 = _3202 ? _3307 : _7447;
    assign _7451 = _3722 ? _3307 : _7449;
    assign _333 = _7451;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _333;
    end
    assign _3735 = _2930 == f_lane1_out;
    assign _3736 = ~ _3735;
    assign _3171 = _3165 == _1995;
    assign _3168 = _2989 == _3165;
    assign _3159 = _510[15:2];
    assign _3160 = { _3355,
                     _3159 };
    assign _3156 = _510[15:1];
    assign _3157 = { _3264,
                     _3156 };
    assign _3161 = _3157 + _3160;
    assign _3153 = _510[15:1];
    assign _3154 = { _3264,
                     _3153 };
    assign _3151 = _537 & _2939;
    assign _3162 = _3151 ? _3161 : _3154;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3165 <= _1995;
        else
            _3165 <= _3162;
    end
    assign _3166 = g_ph == _3165;
    assign _3150 = ~ _3055;
    assign _3167 = _3150 & _3166;
    assign _3169 = _3048 ? _3168 : _3167;
    assign _3172 = _2949 ? _3171 : _3169;
    assign _8525 = ~ _3028;
    assign _8523 = ~ _3751;
    assign _8521 = ~ _2918;
    assign _8522 = _2939 & _8521;
    assign _8524 = _8522 & _8523;
    assign _8526 = _8524 & _8525;
    assign _8519 = ~ _6676;
    assign _8520 = g_hunt & _8519;
    assign _8527 = _8520 & _8526;
    assign _8528 = _3176 ? _8527 : _8518;
    assign _3769 = _3762 == _3768;
    assign _3770 = ~ _3769;
    assign _335 = host_lane1_stuff_len;
    assign _8510 = g_run + _3296;
    assign _8511 = _3762 ? _8510 : _3298;
    assign _8506 = g_run + _3296;
    assign _8502 = _3762 == g_last;
    assign _8500 = g_run == _3298;
    assign _8501 = ~ _8500;
    assign _8503 = _8501 & _8502;
    assign _8507 = _8503 ? _8506 : _3296;
    assign _8498 = _524 == _3331;
    assign _8512 = _8498 ? _8511 : _8507;
    assign _8513 = _3771 ? _8496 : _8512;
    assign _8492 = g_run + _3296;
    assign _8493 = _7425 ? _8492 : _3298;
    assign _8488 = g_run + _3296;
    assign _7454 = _3771 ? _7453 : _3762;
    assign _7452 = _3226 ? _7425 : g_last;
    assign _7453 = _3094 ? _7452 : g_last;
    assign _7455 = _3175 ? _7454 : _7453;
    assign _7457 = _3202 ? _3307 : _7455;
    assign _336 = _7457;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_last <= vdd;
        else
            g_last <= _336;
    end
    assign _3767 = ~ g_last;
    assign _3764 = _524 == _2335;
    assign _3768 = _3764 ? _3767 : gnd;
    assign _7422 = _7414[7:7];
    assign _7421 = _7414[6:6];
    assign _7420 = _7414[5:5];
    assign _7419 = _7414[4:4];
    assign _7418 = _7414[3:3];
    assign _7417 = _7414[2:2];
    assign _7416 = _7414[1:1];
    assign _7412 = _7404[7:7];
    assign _7411 = _7404[6:6];
    assign _7410 = _7404[5:5];
    assign _7409 = _7404[4:4];
    assign _7408 = _7404[3:3];
    assign _7407 = _7404[2:2];
    assign _7406 = _7404[1:1];
    assign _7405 = _7404[0:0];
    assign _7413 = { _7405,
                     _7406,
                     _7407,
                     _7408,
                     _7409,
                     _7410,
                     _7411,
                     _7412 };
    assign _7414 = _355 ? _7404 : _7413;
    assign _7415 = _7414[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _7423 = _7415;
        1:
            _7423 = _7416;
        2:
            _7423 = _7417;
        3:
            _7423 = _7418;
        4:
            _7423 = _7419;
        5:
            _7423 = _7420;
        6:
            _7423 = _7421;
        default:
            _7423 = _7422;
        endcase
    end
    assign _338 = host_lane1_crc_inv;
    assign _340 = host_lane1_init;
    assign _7493 = g_crc[30:0];
    assign _7495 = { _7493,
                     _3264 };
    assign _7486 = g_crc[31:31];
    assign _7487 = _3762 ^ _7486;
    assign _7489 = _7487 ? _342 : _4186;
    assign _7483 = g_crc[30:0];
    assign _7485 = { _7483,
                     _3264 };
    assign _7490 = _7485 ^ _7489;
    assign _7479 = g_cnt[5:0];
    assign _7480 = _7479 < _488;
    assign _7481 = ~ _7480;
    assign _7474 = g_cnt[15:6];
    assign _7476 = _7474 == _3185;
    assign _7477 = ~ _7476;
    assign _7473 = ~ _514;
    assign _7478 = _7473 | _7477;
    assign _7482 = _7478 | _7481;
    assign _7491 = _7482 ? _7490 : _7472;
    assign _7492 = _3183 ? _7491 : _7472;
    assign _7496 = _6705 ? _7495 : _7492;
    assign _7497 = _3176 ? _7496 : _7472;
    assign _7498 = _3771 ? _7472 : _7497;
    assign _342 = host_lane1_poly;
    assign _7464 = g_crc[31:31];
    assign _7465 = _7425 ^ _7464;
    assign _7467 = _7465 ? _342 : _4186;
    assign _7461 = g_crc[30:0];
    assign _7463 = { _7461,
                     _3264 };
    assign _7468 = _7463 ^ _7467;
    assign _7458 = g_crc[30:0];
    assign _7460 = { _7458,
                     _3264 };
    assign _7469 = g_data_left ? _7468 : _7460;
    assign _7470 = _3102 ? g_crc : _7469;
    assign _7471 = _3226 ? _7470 : g_crc;
    assign _7472 = _3094 ? _7471 : g_crc;
    assign _7499 = _3175 ? _7498 : _7472;
    assign _7500 = _3202 ? _340 : _7499;
    assign _7502 = _3722 ? _4186 : _7500;
    assign _343 = _7502;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_crc <= _4186;
        else
            g_crc <= _343;
    end
    assign _6709 = g_crc[31:31];
    assign _6710 = _6709 ^ _338;
    assign _7424 = g_data_left ? _7423 : _6710;
    assign _7425 = _3102 ? _3768 : _7424;
    assign _8484 = _7425 == g_last;
    assign _8482 = g_run == _3298;
    assign _8483 = ~ _8482;
    assign _8485 = _8483 & _8484;
    assign _8489 = _8485 ? _8488 : _3296;
    assign _8480 = _524 == _3331;
    assign _8494 = _8480 ? _8493 : _8489;
    assign _8495 = _3226 ? _8494 : g_run;
    assign _3090 = f_strobes[7:7];
    assign _3089 = f_strobes[6:6];
    assign _3088 = f_strobes[5:5];
    assign _3087 = f_strobes[4:4];
    assign _3086 = f_strobes[3:3];
    assign _3085 = f_strobes[2:2];
    assign _3084 = f_strobes[1:1];
    assign _6019 = ~ _3093;
    assign _6012 = _3094 & _6011;
    assign _7503 = _6012 ? _3226 : g_ck_slot;
    assign _6005 = _3737 | _3215;
    assign _6006 = _6005 | _3202;
    assign _6007 = _6006 | _3722;
    assign _7505 = _6007 ? _3264 : _7503;
    assign _344 = _7505;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_ck_slot <= _3264;
        else
            g_ck_slot <= _344;
    end
    assign _6010 = ~ _533;
    assign _346 = host_lane1_ck_en;
    assign _6008 = ~ _537;
    assign _6009 = _6008 & _346;
    assign _6011 = _6009 & _6010;
    assign _6013 = _6011 & _2907;
    assign _6017 = _6013 & g_ck_slot;
    assign _6018 = _6017 & _3174;
    assign f_strobe1 = _6018 & _6019;
    assign _6041 = ~ _2735;
    assign _6034 = _2736 & _6033;
    assign _8134 = _6034 ? _2868 : g_ck_slot_0;
    assign _7539 = _2868 ? _7538 : _7508;
    assign _7540 = _2736 ? _7539 : _7508;
    assign _347 = _7540;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7508 <= _3264;
        else
            _7508 <= _347;
    end
    assign _8121 = ~ _7538;
    assign _8119 = ~ f_lane0_out;
    assign _8120 = _7538 ? f_lane0_out : _8119;
    assign _7543 = _3699 ? _7542 : _3690;
    assign _7541 = _2868 ? _7538 : g_last_0;
    assign _7542 = _2736 ? _7541 : g_last_0;
    assign _7544 = _2817 ? _7543 : _7542;
    assign _7546 = _2844 ? _3307 : _7544;
    assign _348 = _7546;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_last_0 <= vdd;
        else
            g_last_0 <= _348;
    end
    assign _3695 = ~ g_last_0;
    assign _3692 = _589 == _2335;
    assign _3696 = _3692 ? _3695 : gnd;
    assign _7535 = _7527[7:7];
    assign _7534 = _7527[6:6];
    assign _7533 = _7527[5:5];
    assign _7532 = _7527[4:4];
    assign _7531 = _7527[3:3];
    assign _7530 = _7527[2:2];
    assign _7529 = _7527[1:1];
    assign _7525 = _7517[7:7];
    assign _7524 = _7517[6:6];
    assign _7523 = _7517[5:5];
    assign _7522 = _7517[4:4];
    assign _7521 = _7517[3:3];
    assign _7520 = _7517[2:2];
    assign _7519 = _7517[1:1];
    assign _7578 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7580 = _7577 ? _3264 : _7578;
    assign _7582 = _7570 ? _3264 : _7580;
    assign _349 = _7582;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3452 <= _3264;
        else
            _3452 <= _349;
    end
    assign _7586 = _3452 ? _3624 : _7585;
    assign _350 = _7586;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7585 <= _2273;
        else
            _7585 <= _350;
    end
    assign _351 = _7585;
    assign _6435 = _6343 == _3525;
    assign _6436 = _6340 & _6435;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6437 <= _4648;
        else
            if (_6436)
                _6437 <= _6333;
    end
    assign _6429 = _6343 == _5612;
    assign _6430 = _6340 & _6429;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6431 <= _4648;
        else
            if (_6430)
                _6431 <= _6333;
    end
    assign _6423 = _6343 == _5606;
    assign _6424 = _6340 & _6423;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6425 <= _4648;
        else
            if (_6424)
                _6425 <= _6333;
    end
    assign _6417 = _6343 == _5600;
    assign _6418 = _6340 & _6417;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6419 <= _4648;
        else
            if (_6418)
                _6419 <= _6333;
    end
    assign _6411 = _6343 == _5594;
    assign _6412 = _6340 & _6411;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6413 <= _4648;
        else
            if (_6412)
                _6413 <= _6333;
    end
    assign _6405 = _6343 == _5588;
    assign _6406 = _6340 & _6405;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6407 <= _4648;
        else
            if (_6406)
                _6407 <= _6333;
    end
    assign _6399 = _6343 == _5582;
    assign _6400 = _6340 & _6399;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6401 <= _4648;
        else
            if (_6400)
                _6401 <= _6333;
    end
    assign _6393 = _6343 == _5576;
    assign _6394 = _6340 & _6393;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6395 <= _4648;
        else
            if (_6394)
                _6395 <= _6333;
    end
    assign _6387 = _6343 == _5570;
    assign _6388 = _6340 & _6387;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6389 <= _4648;
        else
            if (_6388)
                _6389 <= _6333;
    end
    assign _6381 = _6343 == _5564;
    assign _6382 = _6340 & _6381;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6383 <= _4648;
        else
            if (_6382)
                _6383 <= _6333;
    end
    assign _6375 = _6343 == _5558;
    assign _6376 = _6340 & _6375;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6377 <= _4648;
        else
            if (_6376)
                _6377 <= _6333;
    end
    assign _6369 = _6343 == _5552;
    assign _6370 = _6340 & _6369;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6371 <= _4648;
        else
            if (_6370)
                _6371 <= _6333;
    end
    assign _6363 = _6343 == _5546;
    assign _6364 = _6340 & _6363;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6365 <= _4648;
        else
            if (_6364)
                _6365 <= _6333;
    end
    assign _6357 = _6343 == _5540;
    assign _6358 = _6340 & _6357;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6359 <= _4648;
        else
            if (_6358)
                _6359 <= _6333;
    end
    assign _6351 = _6343 == _3529;
    assign _6352 = _6340 & _6351;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6353 <= _4648;
        else
            if (_6352)
                _6353 <= _6333;
    end
    assign _7588 = _6343 + _3529;
    assign _7589 = _6340 ? _7588 : _6343;
    assign _352 = _7589;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6343 <= _3269;
        else
            _6343 <= _352;
    end
    assign _6345 = _6343 == _3269;
    assign _6346 = _6340 & _6345;
    assign _7596 = _3828 & _3843;
    assign _7597 = _7596 ? g_byte : _7594;
    assign _7595 = _7591 ? g_byte : _7594;
    assign _7598 = _3847 ? _7597 : _7595;
    assign _353 = _7598;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7594 <= _2273;
        else
            _7594 <= _353;
    end
    assign _7964 = g_byte[7:1];
    assign _7965 = { _3762,
                     _7964 };
    assign _7962 = g_byte[6:0];
    assign _7963 = { _7962,
                     _3762 };
    assign _355 = host_lane1_lsb_first;
    assign _7966 = _355 ? _7965 : _7963;
    assign _7967 = _3192 ? _7966 : _7961;
    assign _7968 = _3183 ? _7967 : _7961;
    assign _7969 = _3176 ? _7968 : _7961;
    assign _7970 = _3771 ? _7961 : _7969;
    assign _3623 = _374[127:120];
    assign _3622 = _374[119:112];
    assign _3621 = _374[111:104];
    assign _3620 = _374[103:96];
    assign _3619 = _374[95:88];
    assign _3618 = _374[87:80];
    assign _3617 = _374[79:72];
    assign _3616 = _374[71:64];
    assign _3615 = _374[63:56];
    assign _3614 = _374[55:48];
    assign _3613 = _374[47:40];
    assign _3612 = _374[39:32];
    assign _3611 = _374[31:24];
    assign _3610 = _374[23:16];
    assign _3609 = _374[15:8];
    assign _7875 = _7744[0:0];
    assign _7876 = _7704 & _7875;
    assign _7874 = _7685[7:0];
    always @(posedge _660) begin
        if (_7876)
            _7877[_7677] <= _7874;
    end
    assign _7878 = _7877[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7881 <= _7878;
    end
    assign _7867 = _7744[1:1];
    assign _7868 = _7704 & _7867;
    assign _7866 = _7685[15:8];
    always @(posedge _660) begin
        if (_7868)
            _7869[_7677] <= _7866;
    end
    assign _7870 = _7869[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7873 <= _7870;
    end
    assign _7859 = _7744[2:2];
    assign _7860 = _7704 & _7859;
    assign _7858 = _7685[23:16];
    always @(posedge _660) begin
        if (_7860)
            _7861[_7677] <= _7858;
    end
    assign _7862 = _7861[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7865 <= _7862;
    end
    assign _7851 = _7744[3:3];
    assign _7852 = _7704 & _7851;
    assign _7850 = _7685[31:24];
    always @(posedge _660) begin
        if (_7852)
            _7853[_7677] <= _7850;
    end
    assign _7854 = _7853[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7857 <= _7854;
    end
    assign _7843 = _7744[4:4];
    assign _7844 = _7704 & _7843;
    assign _7842 = _7685[39:32];
    always @(posedge _660) begin
        if (_7844)
            _7845[_7677] <= _7842;
    end
    assign _7846 = _7845[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7849 <= _7846;
    end
    assign _7835 = _7744[5:5];
    assign _7836 = _7704 & _7835;
    assign _7834 = _7685[47:40];
    always @(posedge _660) begin
        if (_7836)
            _7837[_7677] <= _7834;
    end
    assign _7838 = _7837[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7841 <= _7838;
    end
    assign _7827 = _7744[6:6];
    assign _7828 = _7704 & _7827;
    assign _7826 = _7685[55:48];
    always @(posedge _660) begin
        if (_7828)
            _7829[_7677] <= _7826;
    end
    assign _7830 = _7829[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7833 <= _7830;
    end
    assign _7819 = _7744[7:7];
    assign _7820 = _7704 & _7819;
    assign _7818 = _7685[63:56];
    always @(posedge _660) begin
        if (_7820)
            _7821[_7677] <= _7818;
    end
    assign _7822 = _7821[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7825 <= _7822;
    end
    assign _7811 = _7744[8:8];
    assign _7812 = _7704 & _7811;
    assign _7810 = _7685[71:64];
    always @(posedge _660) begin
        if (_7812)
            _7813[_7677] <= _7810;
    end
    assign _7814 = _7813[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7817 <= _7814;
    end
    assign _7803 = _7744[9:9];
    assign _7804 = _7704 & _7803;
    assign _7802 = _7685[79:72];
    always @(posedge _660) begin
        if (_7804)
            _7805[_7677] <= _7802;
    end
    assign _7806 = _7805[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7809 <= _7806;
    end
    assign _7795 = _7744[10:10];
    assign _7796 = _7704 & _7795;
    assign _7794 = _7685[87:80];
    always @(posedge _660) begin
        if (_7796)
            _7797[_7677] <= _7794;
    end
    assign _7798 = _7797[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7801 <= _7798;
    end
    assign _7787 = _7744[11:11];
    assign _7788 = _7704 & _7787;
    assign _7786 = _7685[95:88];
    always @(posedge _660) begin
        if (_7788)
            _7789[_7677] <= _7786;
    end
    assign _7790 = _7789[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7793 <= _7790;
    end
    assign _7779 = _7744[12:12];
    assign _7780 = _7704 & _7779;
    assign _7778 = _7685[103:96];
    always @(posedge _660) begin
        if (_7780)
            _7781[_7677] <= _7778;
    end
    assign _7782 = _7781[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7785 <= _7782;
    end
    assign _7771 = _7744[13:13];
    assign _7772 = _7704 & _7771;
    assign _7770 = _7685[111:104];
    always @(posedge _660) begin
        if (_7772)
            _7773[_7677] <= _7770;
    end
    assign _7774 = _7773[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7777 <= _7774;
    end
    assign _7763 = _7744[14:14];
    assign _7764 = _7704 & _7763;
    assign _7762 = _7685[119:112];
    always @(posedge _660) begin
        if (_7764)
            _7765[_7677] <= _7762;
    end
    assign _7766 = _7765[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7769 <= _7766;
    end
    assign _7758 = ~ _7703;
    assign _7752 = f_pkt_g0 | f_pkt_g1;
    assign _7756 = _7752 | f_tb_rd;
    assign _7757 = _7756 | f_pkt_gh;
    assign _7759 = _7757 & _7758;
    assign _7751 = f_fetch_rd | f_sweeping;
    assign _7760 = _7751 | _7759;
    assign _7743 = _7735 & _7733;
    assign _7742 = _7735 & _7731;
    assign _7741 = _7735 & _7729;
    assign _7740 = _7735 & _7727;
    assign _7739 = _7735 & _7724;
    assign _7738 = _7735 & _7721;
    assign _7737 = _7735 & _7717;
    assign _7735 = ~ _7708;
    assign _7736 = _7735 & _7713;
    assign _7733 = _7726 & _7723;
    assign _7734 = _7708 & _7733;
    assign _7731 = _7726 & _7720;
    assign _7732 = _7708 & _7731;
    assign _7729 = _7726 & _7716;
    assign _7730 = _7708 & _7729;
    assign _7726 = ~ _7709;
    assign _7727 = _7726 & _7712;
    assign _7728 = _7708 & _7727;
    assign _7723 = _7719 & _7715;
    assign _7724 = _7709 & _7723;
    assign _7725 = _7708 & _7724;
    assign _7719 = ~ _7710;
    assign _7720 = _7719 & _7711;
    assign _7721 = _7709 & _7720;
    assign _7722 = _7708 & _7721;
    assign _7715 = ~ _7711;
    assign _7716 = _7710 & _7715;
    assign _7717 = _7709 & _7716;
    assign _7718 = _7708 & _7717;
    assign _7711 = _7707[0:0];
    assign _7710 = _7707[1:1];
    assign _7712 = _7710 & _7711;
    assign _7709 = _7707[2:2];
    assign _7713 = _7709 & _7712;
    assign _7706 = _373[3:0];
    assign _7705 = _7667[3:0];
    assign _7707 = f_store_we ? _7706 : _7705;
    assign _7708 = _7707[3:3];
    assign _7714 = _7708 & _7713;
    assign _7744 = { _7714,
                     _7718,
                     _7722,
                     _7725,
                     _7728,
                     _7730,
                     _7732,
                     _7734,
                     _7736,
                     _7737,
                     _7738,
                     _7739,
                     _7740,
                     _7741,
                     _7742,
                     _7743 };
    assign _7745 = _7744[15:15];
    assign _7702 = f_pkt_gh & _7701;
    assign _7688 = f_pkt_g1 & _3513;
    assign _7687 = f_pkt_g0 & _3473;
    assign _7689 = _7687 | _7688;
    assign _7690 = _7689 | f_tb_wr;
    assign _7703 = _7690 | _7702;
    assign _7704 = f_store_we | _7703;
    assign _7746 = _7704 & _7745;
    assign _357 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _7602 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _359 = _7602;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_pkt_wd0 <= _2273;
        else
            f_pkt_wd0 <= _359;
    end
    assign f_pkt_pd1 = g_byte;
    assign _7606 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _361 = _7606;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_pkt_wd1 <= _2273;
        else
            f_pkt_wd1 <= _361;
    end
    assign _7610 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _362 = _7610;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_w <= _2273;
        else
            f_tb_w <= _362;
    end
    assign _364 = host_pkt_wdata;
    assign _7618 = _7614 ? _364 : _7617;
    assign _365 = _7618;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7617 <= _2273;
        else
            _7617 <= _365;
    end
    assign _7678 = f_tb_wv ? f_tb_w : _7617;
    assign _7679 = f_pkt_g1 ? f_pkt_wd1 : _7678;
    assign _7680 = f_pkt_g0 ? f_pkt_wd0 : _7679;
    assign _7681 = f_store_we ? _357 : _7680;
    assign _7682 = { _7681,
                     _7681 };
    assign _7683 = { _7682,
                     _7682 };
    assign _7684 = { _7683,
                     _7683 };
    assign _7685 = { _7684,
                     _7684 };
    assign _7686 = _7685[127:120];
    always @(posedge _660) begin
        if (_7746)
            _7747[_7677] <= _7686;
    end
    assign _7675 = f_beat[0:0];
    assign _2456 = 7'b1000000;
    assign _7623 = _2456 < _369;
    assign _7621 = _369 == _4714;
    assign _7624 = _7621 | _7623;
    assign _7626 = _7624 ? _2456 : _369;
    assign _7619 = _469 & _3365;
    assign _7627 = _7619 ? _7626 : _2458;
    assign _366 = _7627;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2458 <= _2456;
        else
            _2458 <= _366;
    end
    assign _7632 = _2456 < _369;
    assign _7630 = _369 == _4714;
    assign _7633 = _7630 | _7632;
    assign _7635 = _7633 ? _2456 : _369;
    assign _7628 = _473 & _3365;
    assign _7636 = _7628 ? _7635 : _2442;
    assign _367 = _7636;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2442 <= _2456;
        else
            _2442 <= _367;
    end
    assign _3937 = f_slot ? _2458 : _2442;
    assign _3938 = _3936 + _3937;
    assign _369 = host_main_locs;
    assign _7637 = _471 & _3365;
    assign _7638 = _7637 ? _369 : _2465;
    assign _370 = _7638;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2465 <= _4714;
        else
            _2465 <= _370;
    end
    assign _3935 = f_slot ? _2465 : _4714;
    assign _3933 = { gnd,
                     x_v2 };
    assign _3936 = _3933 + _3935;
    assign _7673 = f_beat[1:1];
    assign _7674 = _7673 ? _3938 : _3936;
    assign _7676 = { _7674,
                     _7675 };
    assign _7641 = 13'b0000000000001;
    assign _7642 = f_sw_cnt + _7641;
    assign _7640 = _6056 ? _4651 : f_sw_cnt;
    assign _7643 = f_sweeping ? _7642 : _7640;
    assign _371 = _7643;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_sw_cnt <= _4651;
        else
            f_sw_cnt <= _371;
    end
    assign _7671 = f_sw_cnt[11:4];
    assign _373 = host_rec_waddr;
    assign _7669 = _373[11:4];
    assign _7668 = _7667[11:4];
    assign _7670 = f_store_we ? _7669 : _7668;
    assign _7672 = f_sweeping ? _7671 : _7670;
    assign _7677 = f_fetch_rd ? _7676 : _7672;
    assign _7748 = _7747[_7677];
    always @(posedge _660) begin
        if (_7760)
            _7761 <= _7748;
    end
    assign _7882 = { _7761,
                     _7769,
                     _7777,
                     _7785,
                     _7793,
                     _7801,
                     _7809,
                     _7817,
                     _7825,
                     _7833,
                     _7841,
                     _7849,
                     _7857,
                     _7865,
                     _7873,
                     _7881 };
    assign _374 = _7882;
    assign _3608 = _374[7:0];
    assign _7665 = f_pkt_addr0[11:0];
    assign _7883 = f_pkt_addr0[11:0];
    assign _7884 = f_pkt_acc0 ? _7883 : f_pkt_wa0;
    assign _375 = _7884;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_pkt_wa0 <= _4204;
        else
            f_pkt_wa0 <= _375;
    end
    assign _7666 = f_pkt_tx_req0 ? _7665 : f_pkt_wa0;
    assign _7659 = f_pkt_addr1[11:0];
    assign _7885 = f_pkt_addr1[11:0];
    assign _7886 = f_pkt_acc1 ? _7885 : f_pkt_wa1;
    assign _376 = _7886;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_pkt_wa1 <= _4204;
        else
            f_pkt_wa1 <= _376;
    end
    assign _7660 = f_pkt_tx_req1 ? _7659 : f_pkt_wa1;
    assign _7887 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _377 = _7887;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_wa <= _4204;
        else
            f_tb_wa <= _377;
    end
    assign _7654 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _7613 = ~ f_sweeping;
    assign _379 = host_pkt_addr;
    assign _4453 = { gnd,
                     _379 };
    assign _4454 = _4453 < _3404;
    assign _4455 = _381 & _4454;
    assign _381 = host_pkt_we;
    assign _7888 = _7614 ? _381 : _7701;
    assign _382 = _7888;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7701 <= _3264;
        else
            _7701 <= _382;
    end
    assign _7889 = ~ _7701;
    assign _7890 = f_pkt_gh & _7889;
    assign _383 = _7890;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3601 <= _3264;
        else
            _3601 <= _383;
    end
    assign _7693 = ~ f_tb_rv;
    assign _7691 = ~ f_tb_wv;
    assign _7692 = _3516 & _7691;
    assign _7694 = _7692 & _7693;
    assign f_pkt_gh = _7694 & f_pkt_host_v;
    assign _7897 = f_pkt_gh ? _3264 : f_pkt_host_v;
    assign _7899 = _7614 ? _3307 : _7897;
    assign _7901 = f_spec_we ? _3264 : _7899;
    assign _384 = _7901;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_pkt_host_v <= _3264;
        else
            f_pkt_host_v <= _384;
    end
    assign _7902 = f_pkt_host_v | _3601;
    assign _385 = _7902;
    assign _4456 = _385 | _4455;
    assign _4457 = _387 & _4456;
    assign _7611 = ~ _4457;
    assign _387 = host_pkt_req;
    assign _7612 = _387 & _7611;
    assign _7614 = _7612 & _7613;
    assign _7903 = _7614 ? _379 : _7650;
    assign _388 = _7903;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7650 <= _4204;
        else
            _7650 <= _388;
    end
    assign _7924 = f_tb_rd ? _3264 : f_tb_rv;
    assign _7926 = _7381 ? _3307 : _7924;
    assign _7928 = f_cmp_ptr ? _3264 : _7926;
    assign _7911 = f_cmp_ptr ? _3307 : f_tb_moved;
    assign _7913 = f_cmp_ask ? _3264 : _7911;
    assign _7915 = _3367 ? _3264 : _7913;
    assign _389 = _7915;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_moved <= _3264;
        else
            f_tb_moved <= _389;
    end
    assign _7908 = f_cmp_ptr | f_tb_moved;
    assign _7920 = f_cmp_run & _7919;
    assign f_cmp_fire = _7920;
    assign _7904 = f_cmp_fire & _2538;
    assign f_cmp_ask = _7904 & _7908;
    assign _7930 = f_cmp_ask ? _3307 : _7928;
    assign _7932 = _7922 ? _3264 : _7930;
    assign _7933 = _3367 ? _611 : _7932;
    assign _391 = _7933;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_rv <= _3264;
        else
            f_tb_rv <= _391;
    end
    assign _7948 = f_tb_wr ? _3264 : f_tb_wv;
    assign f_tb_wr = _3516 & f_tb_wv;
    assign _3411 = ~ f_tb_wv;
    assign _3518 = _3411 | f_tb_wr;
    assign _3395 = _393 < _5558;
    assign _3396 = ~ _3395;
    assign _3392 = _393 < _5564;
    assign _3393 = ~ _3392;
    assign _3389 = _393 < _5570;
    assign _3390 = ~ _3389;
    assign _3386 = _393 < _5576;
    assign _3387 = ~ _3386;
    assign _3383 = _393 < _5582;
    assign _3384 = ~ _3383;
    assign _3380 = _393 < _5588;
    assign _3381 = ~ _3380;
    assign _393 = host_tbl_size;
    assign _3377 = _393 < _5594;
    assign _3378 = ~ _3377;
    assign _3398 = { _3378,
                     _3381,
                     _3384,
                     _3387,
                     _3390,
                     _3393,
                     _3396,
                     _3525 };
    assign _3374 = 11'b00000000000;
    assign _7942 = f_tb_ptr[2:0];
    assign _7943 = { _7942,
                     f_cmp_res };
    assign _7936 = f_tb_ptr[2:0];
    assign _7937 = { _7936,
                     f_rx_sr };
    assign _7934 = 11'b00000000001;
    assign _7935 = f_tb_ptr + _7934;
    assign _7938 = f_tb_addr ? _7937 : _7935;
    assign _7940 = f_tb_home ? _3374 : _7938;
    assign _7941 = _7381 ? _7940 : f_tb_ptr;
    assign _7944 = f_cmp_ptr ? _7943 : _7941;
    assign _7946 = _3367 ? _3374 : _7944;
    assign _394 = _7946;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_ptr <= _3374;
        else
            f_tb_ptr <= _394;
    end
    assign _3399 = f_tb_ptr & _3398;
    assign _3400 = { gnd,
                     _3399 };
    assign _396 = host_tbl_base;
    assign _3372 = { _396,
                     _3269 };
    assign f_tb_addr_now = _3372 | _3400;
    assign _3402 = { gnd,
                     f_tb_addr_now };
    assign _3405 = _3402 < _3404;
    assign _3406 = ~ _3405;
    assign _398 = host_tbl_ro;
    assign _3369 = ~ _398;
    assign _3368 = f_tb_store & _2538;
    assign _3370 = _3368 & _3369;
    assign _3407 = _3370 & _3406;
    assign f_tb_acc = _3407 & _3518;
    assign _7950 = f_tb_acc ? _3307 : _7948;
    assign _7952 = f_spec_we ? _3264 : _7950;
    assign _399 = _7952;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_wv <= _3264;
        else
            f_tb_wv <= _399;
    end
    assign _7647 = f_tb_wv | f_tb_rv;
    assign _7655 = _7647 ? _7654 : _7650;
    assign _7661 = f_pkt_g1 ? _7660 : _7655;
    assign _7667 = f_pkt_g0 ? _7666 : _7661;
    assign _7953 = _7667[3:0];
    assign _400 = _7953;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3607 <= _3269;
        else
            _3607 <= _400;
    end
    always @* begin
        case (_3607)
        0:
            _3624 = _3608;
        1:
            _3624 = _3609;
        2:
            _3624 = _3610;
        3:
            _3624 = _3611;
        4:
            _3624 = _3612;
        5:
            _3624 = _3613;
        6:
            _3624 = _3614;
        7:
            _3624 = _3615;
        8:
            _3624 = _3616;
        9:
            _3624 = _3617;
        10:
            _3624 = _3618;
        11:
            _3624 = _3619;
        12:
            _3624 = _3620;
        13:
            _3624 = _3621;
        14:
            _3624 = _3622;
        default:
            _3624 = _3623;
        endcase
    end
    assign _7957 = _3492 ? _3624 : _7956;
    assign _401 = _7957;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7956 <= _2273;
        else
            _7956 <= _401;
    end
    assign _402 = _7956;
    assign _7399 = ~ _537;
    assign _7400 = _521 & _7399;
    assign _7401 = _7400 ? _402 : _6439;
    assign _7403 = _3135 ? _3817 : _7401;
    assign _7404 = _3123 ? _7403 : g_byte;
    assign _7958 = g_data_left ? _7404 : g_byte;
    assign _7959 = _3102 ? g_byte : _7958;
    assign _7960 = _3226 ? _7959 : g_byte;
    assign _7961 = _3094 ? _7960 : g_byte;
    assign _7971 = _3175 ? _7970 : _7961;
    assign _403 = _7971;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_byte <= _2273;
        else
            g_byte <= _403;
    end
    assign _8042 = _3828 ? _7594 : g_byte;
    assign _7979 = _7978 ? f_eng_d : _7976;
    assign _7977 = _7973 ? f_eng_d : _7976;
    assign _7980 = _3890 ? _7979 : _7977;
    assign _7981 = _412 ? _7976 : _7980;
    assign _404 = _7981;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7976 <= _2273;
        else
            _7976 <= _404;
    end
    assign _6319 = f_rx_sr[0:0];
    assign _6321 = { _6319,
                     _4714 };
    assign _6317 = f_rx_sr[7:7];
    assign _6318 = { _4714,
                     _6317 };
    assign _6322 = f_rx_msb ? _6321 : _6318;
    assign _6312 = f_rx_sr[1:0];
    assign _6314 = { _6312,
                     _683 };
    assign _6310 = f_rx_sr[7:6];
    assign _6311 = { _683,
                     _6310 };
    assign _6315 = f_rx_msb ? _6314 : _6311;
    assign _6305 = f_rx_sr[2:0];
    assign _6307 = { _6305,
                     _4585 };
    assign _6303 = f_rx_sr[7:5];
    assign _6304 = { _4585,
                     _6303 };
    assign _6308 = f_rx_msb ? _6307 : _6304;
    assign _6298 = f_rx_sr[3:0];
    assign _6300 = { _6298,
                     _3269 };
    assign _6296 = f_rx_sr[7:4];
    assign _6297 = { _3269,
                     _6296 };
    assign _6301 = f_rx_msb ? _6300 : _6297;
    assign _6291 = f_rx_sr[4:0];
    assign _6293 = { _6291,
                     _3298 };
    assign _6289 = f_rx_sr[7:3];
    assign _6290 = { _3298,
                     _6289 };
    assign _6294 = f_rx_msb ? _6293 : _6290;
    assign _6284 = f_rx_sr[5:0];
    assign _6286 = { _6284,
                     _3355 };
    assign _6282 = f_rx_sr[7:2];
    assign _6283 = { _3355,
                     _6282 };
    assign _6287 = f_rx_msb ? _6286 : _6283;
    assign _6277 = f_rx_sr[6:0];
    assign _6279 = { _6277,
                     _3264 };
    assign _6275 = f_rx_sr[7:1];
    assign _6276 = { _3264,
                     _6275 };
    assign _6280 = f_rx_msb ? _6279 : _6276;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _7996 <= _3264;
        else
            _7996 <= x_o15;
    end
    assign _7985 = f_a_rx_op == _3331;
    assign _7987 = _7985 ? _3307 : f_rx_msb;
    assign _7983 = f_a_rx_op == _2335;
    assign _7989 = _7983 ? _3264 : _7987;
    assign _7990 = f_act_en ? _7989 : f_rx_msb;
    assign _405 = _7990;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o15 <= _3264;
        else
            x_o15 <= _405;
    end
    assign _7997 = _665 ? _7996 : x_o15;
    assign f_rx_msb = _7997;
    assign _6273 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _6271 = f_rx_n[2:0];
    assign _6272 = _3298 - _6271;
    always @* begin
        case (_6272)
        0:
            _6323 = _6273;
        1:
            _6323 = _6280;
        2:
            _6323 = _6287;
        3:
            _6323 = _6294;
        4:
            _6323 = _6301;
        5:
            _6323 = _6308;
        6:
            _6323 = _6315;
        default:
            _6323 = _6322;
        endcase
    end
    assign _6324 = f_partial ? _6323 : f_rx_sr;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_eng_d <= _2273;
        else
            f_eng_d <= _6324;
    end
    assign _7978 = f_eng_wait & f_eng_push;
    assign _8037 = _7978 ? f_eng_wait : _3264;
    assign _7972 = ~ f_eng_wait;
    assign _7973 = _7972 & f_eng_push;
    assign _8035 = _7973 ? _3307 : f_eng_wait;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8024 <= _3269;
        else
            _8024 <= x_o14;
    end
    assign _8013 = _8011[3:0];
    assign _8009 = 5'b01000;
    assign _8008 = 5'b00100;
    assign _8007 = 5'b00010;
    always @* begin
        case (_6889)
        0:
            _8010 = _4587;
        1:
            _8010 = _8007;
        2:
            _8010 = _8008;
        default:
            _8010 = _8009;
        endcase
    end
    assign _8005 = { gnd,
                     f_rx_n };
    assign _8011 = _8005 + _8010;
    assign _8012 = _8009 < _8011;
    assign _8015 = _8012 ? _5576 : _8013;
    assign _8001 = f_a_rx_op == _2427;
    assign _8003 = _8001 ? _3269 : f_rx_n;
    assign _7999 = f_a_rx_op == _3331;
    assign _8016 = _7999 ? _8015 : _8003;
    assign _7998 = f_a_rx_op == _2335;
    assign _8017 = _7998 ? _8015 : _8016;
    assign _8018 = f_act_en ? _8017 : f_rx_n;
    assign _407 = _8018;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o14 <= _3269;
        else
            x_o14 <= _407;
    end
    assign _8025 = _665 ? _8024 : x_o14;
    assign f_rx_n = _8025;
    assign _2329 = f_rx_n == _3269;
    assign _2330 = ~ _2329;
    assign _2325 = f_w_rx_pin[0:0];
    assign _2324 = ~ f_entry_now;
    assign f_partial = _2324 & _2325;
    assign _2327 = ~ f_partial;
    assign _2331 = _2327 | _2330;
    assign _2322 = ~ f_tb_store;
    assign _2314 = f_a_rx_op == _2427;
    assign _2315 = f_act_en & _2314;
    assign _2323 = _2315 & _2322;
    assign _2332 = _2323 & _2331;
    assign _3880 = _2332 & _1118;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_eng_push <= _3264;
        else
            f_eng_push <= _3880;
    end
    assign _3889 = f_eng_wait | f_eng_push;
    assign _3886 = _3828 | _3843;
    assign _3887 = ~ _3886;
    assign _3885 = ~ _3796;
    assign _3888 = _3885 & _3887;
    assign _3890 = _3888 & _3889;
    assign _8038 = _3890 ? _8037 : _8035;
    assign _1115 = _613[1:1];
    assign _1116 = _1115 ^ f_slot;
    assign _1117 = _665 & _1116;
    assign _1118 = ~ _1117;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8032 <= _3264;
        else
            _8032 <= _1118;
    end
    assign _410 = host_rx_commit;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8028 <= _3264;
        else
            _8028 <= f_viol_now;
    end
    assign _411 = _8028;
    assign _8029 = _411 & _410;
    assign _8033 = _8029 & _8032;
    assign _412 = _8033;
    assign _8040 = _412 ? _3264 : _8038;
    assign _413 = _8040;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_eng_wait <= _3264;
        else
            f_eng_wait <= _413;
    end
    assign _8041 = f_eng_wait ? _7976 : f_eng_d;
    assign _8043 = _3847 ? _8042 : _8041;
    assign _8044 = _3796 ? g_byte_0 : _8043;
    assign _414 = _8044;
    assign _415 = _414;
    assign _6332 = { gnd,
                     _415 };
    assign _417 = host_tx_data;
    assign _419 = host_tx_mark;
    assign _6331 = { _419,
                     _417 };
    assign _6333 = _542 ? _6332 : _6331;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6347 <= _4648;
        else
            if (_6346)
                _6347 <= _6333;
    end
    assign _8049 = _6330 + _3529;
    assign _8046 = ~ f_tx_empty;
    assign _4394 = ~ _537;
    assign _4395 = _521 & _4394;
    assign _4396 = ~ _4395;
    assign _4397 = _4393 & _4396;
    assign _4387 = ~ _605;
    assign _4388 = _607 & _4387;
    assign _4389 = ~ _4388;
    assign _4390 = _4386 & _4389;
    assign _4398 = _4390 | _4397;
    assign _1103 = _613[0:0];
    assign _1108 = _1103 ^ f_slot;
    assign _1109 = _665 & _1108;
    assign _1110 = ~ _1109;
    assign _4371 = ~ f_tb_load;
    assign _2287 = f_a_tx_op == _3331;
    assign _2282 = f_rec[20:19];
    assign f_a_tx_op = f_entry_now ? _2282 : _2281;
    assign _2285 = f_a_tx_op == _2335;
    assign _2288 = _2285 | _2287;
    assign _4370 = f_act_en & _2288;
    assign _4372 = _4370 & _4371;
    assign _4373 = _4372 & _1110;
    assign _8045 = _4373 | _4398;
    assign _420 = _8045;
    assign _8047 = _420 & _8046;
    assign _8050 = _8047 ? _8049 : _6330;
    assign _421 = _8050;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _6330 <= _3269;
        else
            _6330 <= _421;
    end
    always @* begin
        case (_6330)
        0:
            _6438 = _6347;
        1:
            _6438 = _6353;
        2:
            _6438 = _6359;
        3:
            _6438 = _6365;
        4:
            _6438 = _6371;
        5:
            _6438 = _6377;
        6:
            _6438 = _6383;
        7:
            _6438 = _6389;
        8:
            _6438 = _6395;
        9:
            _6438 = _6401;
        10:
            _6438 = _6407;
        11:
            _6438 = _6413;
        12:
            _6438 = _6419;
        13:
            _6438 = _6425;
        14:
            _6438 = _6431;
        default:
            _6438 = _6437;
        endcase
    end
    assign _6439 = _6438[7:0];
    assign _7512 = ~ _605;
    assign _7513 = _607 & _7512;
    assign _7514 = _7513 ? _351 : _6439;
    assign _7516 = _2777 ? _3817 : _7514;
    assign _8057 = g_byte_0[7:1];
    assign _8058 = { _3690,
                     _8057 };
    assign _8055 = g_byte_0[6:0];
    assign _8056 = { _8055,
                     _3690 };
    assign _8059 = _424 ? _8058 : _8056;
    assign _8060 = _2834 ? _8059 : _8054;
    assign _8061 = _2825 ? _8060 : _8054;
    assign _8062 = _2818 ? _8061 : _8054;
    assign _8063 = _3699 ? _8054 : _8062;
    assign _8051 = g_data_left_0 ? _7517 : g_byte_0;
    assign _8052 = _2744 ? g_byte_0 : _8051;
    assign _8053 = _2868 ? _8052 : g_byte_0;
    assign _8054 = _2736 ? _8053 : g_byte_0;
    assign _8064 = _2817 ? _8063 : _8054;
    assign _422 = _8064;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_byte_0 <= _2273;
        else
            g_byte_0 <= _422;
    end
    assign _7517 = _2765 ? _7516 : g_byte_0;
    assign _7518 = _7517[0:0];
    assign _7526 = { _7518,
                     _7519,
                     _7520,
                     _7521,
                     _7522,
                     _7523,
                     _7524,
                     _7525 };
    assign _424 = host_lane0_lsb_first;
    assign _7527 = _424 ? _7517 : _7526;
    assign _7528 = _7527[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _7536 = _7528;
        1:
            _7536 = _7529;
        2:
            _7536 = _7530;
        3:
            _7536 = _7531;
        4:
            _7536 = _7532;
        5:
            _7536 = _7533;
        6:
            _7536 = _7534;
        default:
            _7536 = _7535;
        endcase
    end
    assign _426 = host_lane0_crc_inv;
    assign _428 = host_lane0_init;
    assign _8100 = g_crc_0[30:0];
    assign _8102 = { _8100,
                     _3264 };
    assign _8093 = g_crc_0[31:31];
    assign _8094 = _3690 ^ _8093;
    assign _8096 = _8094 ? _430 : _4186;
    assign _8090 = g_crc_0[30:0];
    assign _8092 = { _8090,
                     _3264 };
    assign _8097 = _8092 ^ _8096;
    assign _8086 = g_cnt_0[5:0];
    assign _8087 = _8086 < _553;
    assign _8088 = ~ _8087;
    assign _8081 = g_cnt_0[15:6];
    assign _8083 = _8081 == _3185;
    assign _8084 = ~ _8083;
    assign _8080 = ~ _581;
    assign _8085 = _8080 | _8084;
    assign _8089 = _8085 | _8088;
    assign _8098 = _8089 ? _8097 : _8079;
    assign _8099 = _2825 ? _8098 : _8079;
    assign _8103 = _6787 ? _8102 : _8099;
    assign _8104 = _2818 ? _8103 : _8079;
    assign _8105 = _3699 ? _8079 : _8104;
    assign _430 = host_lane0_poly;
    assign _8071 = g_crc_0[31:31];
    assign _8072 = _7538 ^ _8071;
    assign _8074 = _8072 ? _430 : _4186;
    assign _8068 = g_crc_0[30:0];
    assign _8070 = { _8068,
                     _3264 };
    assign _8075 = _8070 ^ _8074;
    assign _8065 = g_crc_0[30:0];
    assign _8067 = { _8065,
                     _3264 };
    assign _8076 = g_data_left_0 ? _8075 : _8067;
    assign _8077 = _2744 ? g_crc_0 : _8076;
    assign _8078 = _2868 ? _8077 : g_crc_0;
    assign _8079 = _2736 ? _8078 : g_crc_0;
    assign _8106 = _2817 ? _8105 : _8079;
    assign _8107 = _2844 ? _428 : _8106;
    assign _8109 = _3650 ? _4186 : _8107;
    assign _431 = _8109;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_crc_0 <= _4186;
        else
            g_crc_0 <= _431;
    end
    assign _6791 = g_crc_0[31:31];
    assign _6792 = _6791 ^ _426;
    assign _7537 = g_data_left_0 ? _7536 : _6792;
    assign _7538 = _2744 ? _3696 : _7537;
    always @* begin
        case (_592)
        0:
            _8122 = _7538;
        1:
            _8122 = _8120;
        2:
            _8122 = _8121;
        default:
            _8122 = _7538;
        endcase
    end
    assign _8123 = _2868 ? _8122 : _3307;
    assign _8124 = _2736 ? _8123 : f_lane0_out;
    assign _2732 = f_strobes[7:7];
    assign _2731 = f_strobes[6:6];
    assign _2730 = f_strobes[5:5];
    assign _2729 = f_strobes[4:4];
    assign _2728 = f_strobes[3:3];
    assign _2727 = f_strobes[2:2];
    assign _2726 = f_strobes[1:1];
    assign _2725 = f_strobes[0:0];
    assign _433 = host_lane0_samp_dly;
    always @* begin
        case (_433)
        0:
            f_samp0 = _2725;
        1:
            f_samp0 = _2726;
        2:
            f_samp0 = _2727;
        3:
            f_samp0 = _2728;
        4:
            f_samp0 = _2729;
        5:
            f_samp0 = _2730;
        6:
            f_samp0 = _2731;
        default:
            f_samp0 = _2732;
        endcase
    end
    assign _2719 = ~ _2713;
    assign _2720 = _2716 & _2719;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2716 <= _3264;
        else
            _2716 <= _2713;
    end
    assign _2717 = ~ _2716;
    assign _2709 = _689[7:7];
    assign _2708 = _689[6:6];
    assign _2707 = _689[5:5];
    assign _2706 = _689[4:4];
    assign _2705 = _689[3:3];
    assign _2704 = _689[2:2];
    assign _2703 = _689[1:1];
    assign _2702 = _689[0:0];
    assign _435 = host_lane0_clk_pin;
    always @* begin
        case (_435)
        0:
            _2710 = _2702;
        1:
            _2710 = _2703;
        2:
            _2710 = _2704;
        3:
            _2710 = _2705;
        4:
            _2710 = _2706;
        5:
            _2710 = _2707;
        6:
            _2710 = _2708;
        default:
            _2710 = _2709;
        endcase
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2713 <= _3264;
        else
            _2713 <= _2710;
    end
    assign _2718 = _2713 & _2717;
    assign _437 = host_lane0_clk_edge;
    assign _2721 = _437 ? _2720 : _2718;
    assign _2734 = _2553 ? f_samp0 : _2721;
    assign _2698 = g_ph_0 == _1995;
    assign _2695 = ~ _2694;
    assign _2688 = ~ _2687;
    assign _2696 = _2688 & _2695;
    assign _2699 = _2696 & _2698;
    assign _2700 = _2585 ? vdd : _2699;
    assign _2582 = ~ _2581;
    assign _2701 = _2582 & _2700;
    assign _2735 = _2554 ? _2734 : _2701;
    assign _8116 = ~ _2735;
    assign _8113 = _592 == _3331;
    assign _8110 = ~ _605;
    assign _8111 = _2543 & _8110;
    assign _8114 = _8111 & _8113;
    assign _8115 = _8114 & _2816;
    assign _8117 = _8115 & _8116;
    assign _8125 = _8117 ? _7508 : _8124;
    assign _8127 = _3665 ? _3307 : _8125;
    assign _8129 = _2857 ? _3307 : _8127;
    assign _8131 = _2844 ? _3307 : _8129;
    assign _8133 = _3650 ? _3307 : _8131;
    assign _438 = _8133;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _438;
    end
    assign _3663 = _2566 == f_lane0_out;
    assign _3664 = ~ _3663;
    assign _3657 = _592 == _3331;
    assign _3658 = ~ _3657;
    assign _3654 = ~ _598;
    assign _440 = host_lane0_readback;
    assign _3651 = ~ _605;
    assign _3652 = _2543 & _3651;
    assign _3653 = _3652 & _440;
    assign _3655 = _3653 & _3654;
    assign _3659 = _3655 & _3658;
    assign _3660 = _3659 & _2816;
    assign _3665 = _3660 & _3664;
    assign _6027 = _3665 | _2857;
    assign _6028 = _6027 | _2844;
    assign _6029 = _6028 | _3650;
    assign _8136 = _6029 ? _3264 : _8134;
    assign _441 = _8136;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_ck_slot_0 <= _3264;
        else
            g_ck_slot_0 <= _441;
    end
    assign _6032 = ~ _598;
    assign _443 = host_lane0_ck_en;
    assign _6030 = ~ _605;
    assign _6031 = _6030 & _443;
    assign _6033 = _6031 & _6032;
    assign _6035 = _6033 & _2543;
    assign _6039 = _6035 & g_ck_slot_0;
    assign _6040 = _6039 & _2816;
    assign f_strobe0 = _6040 & _6041;
    assign _8137 = f_strobe0 | f_strobe1;
    assign _444 = _8137;
    assign _8191 = f_strobes[6:0];
    assign _8192 = { _8191,
                     _444 };
    assign _8185 = f_lane_cmd == _3285;
    assign _8180 = _613[3:3];
    assign _8181 = _8180 ^ f_slot;
    assign _8182 = _665 & _8181;
    assign _8183 = ~ _8182;
    assign _8186 = _8183 & _8185;
    assign _8187 = _8186 & _537;
    assign _8188 = _8187 & _529;
    assign _8176 = f_lane_cmd == _3296;
    assign _8171 = _613[2:2];
    assign _8172 = _8171 ^ f_slot;
    assign _8173 = _665 & _8172;
    assign _8174 = ~ _8173;
    assign _8177 = _8174 & _8176;
    assign _8178 = _8177 & _605;
    assign _8179 = _8178 & _596;
    assign _8189 = _8179 | _8188;
    assign _8162 = _613[3:3];
    assign _8163 = _8162 ^ f_slot;
    assign _8164 = _665 & _8163;
    assign _8165 = ~ _8164;
    assign _8166 = ~ _8165;
    assign _8167 = _601 | _8166;
    assign _8168 = _3642 & _8167;
    assign _8159 = f_lane_cmd == _3287;
    assign _8154 = _613[3:3];
    assign _8155 = _8154 ^ f_slot;
    assign _8156 = _665 & _8155;
    assign _8157 = ~ _8156;
    assign _8160 = _8157 & _8159;
    assign _8161 = _8160 | _3637;
    assign _8169 = _8161 | _8168;
    assign _8146 = _613[2:2];
    assign _8147 = _8146 ^ f_slot;
    assign _8148 = _665 & _8147;
    assign _8149 = ~ _8148;
    assign _8150 = ~ _8149;
    assign _8151 = _601 | _8150;
    assign _8152 = _3642 & _8151;
    assign _8143 = f_lane_cmd == _3287;
    assign _8138 = _613[2:2];
    assign _8139 = _8138 ^ f_slot;
    assign _8140 = _665 & _8139;
    assign _8141 = ~ _8140;
    assign _8144 = _8141 & _8143;
    assign _8145 = _8144 | _3637;
    assign _8153 = _8145 | _8152;
    assign _8170 = _8153 | _8169;
    assign _8190 = _8170 | _8189;
    assign _445 = _8190;
    assign _8194 = _445 ? _2273 : _8192;
    assign _446 = _8194;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_strobes <= _2273;
        else
            f_strobes <= _446;
    end
    assign _3083 = f_strobes[0:0];
    assign _448 = host_lane1_samp_dly;
    always @* begin
        case (_448)
        0:
            f_samp1 = _3083;
        1:
            f_samp1 = _3084;
        2:
            f_samp1 = _3085;
        3:
            f_samp1 = _3086;
        4:
            f_samp1 = _3087;
        5:
            f_samp1 = _3088;
        6:
            f_samp1 = _3089;
        default:
            f_samp1 = _3090;
        endcase
    end
    assign _3080 = ~ _3074;
    assign _3081 = _3077 & _3080;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3077 <= _3264;
        else
            _3077 <= _3074;
    end
    assign _3078 = ~ _3077;
    assign _3070 = _689[7:7];
    assign _3069 = _689[6:6];
    assign _3068 = _689[5:5];
    assign _3067 = _689[4:4];
    assign _3066 = _689[3:3];
    assign _3065 = _689[2:2];
    assign _3064 = _689[1:1];
    assign _3063 = _689[0:0];
    assign _450 = host_lane1_clk_pin;
    always @* begin
        case (_450)
        0:
            _3071 = _3063;
        1:
            _3071 = _3064;
        2:
            _3071 = _3065;
        3:
            _3071 = _3066;
        4:
            _3071 = _3067;
        5:
            _3071 = _3068;
        6:
            _3071 = _3069;
        default:
            _3071 = _3070;
        endcase
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3074 <= _3264;
        else
            _3074 <= _3071;
    end
    assign _3079 = _3074 & _3078;
    assign _452 = host_lane1_clk_edge;
    assign _3082 = _452 ? _3081 : _3079;
    assign _3092 = _2917 ? f_samp1 : _3082;
    assign _3059 = g_ph == _1995;
    assign _3056 = ~ _3055;
    assign _3049 = ~ _3048;
    assign _3057 = _3049 & _3056;
    assign _3060 = _3057 & _3059;
    assign _3061 = _2949 ? vdd : _3060;
    assign _2946 = ~ _2945;
    assign _3062 = _2946 & _3061;
    assign _3093 = _2918 ? _3092 : _3062;
    assign _2915 = ~ _537;
    assign _8477 = ~ _3507;
    assign _3505 = f_pkt_addr1 < _3404;
    assign _3506 = ~ _3505;
    assign _3500 = { gnd,
                     _3497 };
    assign _454 = host_pkt1_start;
    assign _3499 = { gnd,
                     _454 };
    assign f_pkt_addr1 = _3499 + _3500;
    assign _3502 = f_pkt_addr1[12:12];
    assign _3503 = ~ _3502;
    assign _456 = host_pkt1_len;
    assign _8212 = 12'b000000000001;
    assign _8213 = _3497 + _8212;
    assign _8210 = _3497 + _8212;
    assign _8208 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8211 = _8208 ? _8210 : _3497;
    assign _3509 = _521 & _537;
    assign _3513 = _3509 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _3513;
    assign _8196 = f_pkt_wr1 ? _3264 : f_pkt_wv1;
    assign _8198 = f_pkt_acc1 ? _3307 : _8196;
    assign _8200 = f_spec_we ? _3264 : _8198;
    assign _457 = _8200;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_pkt_wv1 <= _3264;
        else
            f_pkt_wv1 <= _457;
    end
    assign _4512 = ~ f_pkt_wv1;
    assign _4519 = _4512 | f_pkt_wr1;
    assign _4510 = _521 & _537;
    assign f_pkt_push1 = _3244 & _4510;
    assign _4520 = f_pkt_push1 & _4519;
    assign f_pkt_acc1 = _4520 & _3507;
    assign _8214 = f_pkt_acc1 ? _8213 : _8211;
    assign _8216 = _8207 ? _4204 : _8214;
    assign _458 = _8216;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3497 <= _4204;
        else
            _3497 <= _458;
    end
    assign _3498 = _3497 < _456;
    assign _3504 = _3498 & _3503;
    assign _3507 = _3504 & _3506;
    assign _3493 = ~ _3492;
    assign _3488 = ~ _3487;
    assign _3483 = _2909 | _2907;
    assign _8242 = _8207 ? _3307 : _3481;
    assign _8244 = _8240 ? _3264 : _8242;
    assign _459 = _8244;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3481 <= _3264;
        else
            _3481 <= _459;
    end
    assign _3477 = ~ _537;
    assign _3478 = _521 & _3477;
    assign _3482 = _3478 & _3481;
    assign _3484 = _3482 & _3483;
    assign _3489 = _3484 & _3488;
    assign _3494 = _3489 & _3493;
    assign f_pkt_tx_req1 = _3494 & _3507;
    assign _4516 = f_pkt_tx_req1 | _3513;
    assign _8264 = f_pkt_wr0 ? _3264 : f_pkt_wv0;
    assign _2447 = 8'b10000000;
    assign _8249 = _2447 < _461;
    assign _461 = host_spec_locs;
    assign _8247 = _461 == _2273;
    assign _8250 = _8247 | _8249;
    assign _8252 = _8250 ? _2447 : _461;
    assign _8245 = _475 & _3365;
    assign _8253 = _8245 ? _8252 : _2449;
    assign _462 = _8253;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2449 <= _2447;
        else
            _2449 <= _462;
    end
    assign _3404 = { _2449,
                     _4585 };
    assign _3465 = f_pkt_addr0 < _3404;
    assign _3466 = ~ _3465;
    assign _3460 = { gnd,
                     _3457 };
    assign _464 = host_pkt0_start;
    assign _3459 = { gnd,
                     _464 };
    assign f_pkt_addr0 = _3459 + _3460;
    assign _3462 = f_pkt_addr0[12:12];
    assign _3463 = ~ _3462;
    assign _466 = host_pkt0_len;
    assign _8259 = _3457 + _8212;
    assign _8256 = _3457 + _8212;
    assign _8254 = f_pkt_g0 & f_pkt_tx_req0;
    assign _8257 = _8254 ? _8256 : _3457;
    assign _8260 = f_pkt_acc0 ? _8259 : _8257;
    assign _8262 = _7577 ? _4204 : _8260;
    assign _467 = _8262;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3457 <= _4204;
        else
            _3457 <= _467;
    end
    assign _3458 = _3457 < _466;
    assign _3464 = _3458 & _3463;
    assign _3467 = _3464 & _3466;
    assign _4527 = f_pkt_tx_req0 | _3473;
    assign f_pkt_g0 = _3436 & _4527;
    assign f_pkt_wr0 = f_pkt_g0 & _3473;
    assign _4526 = ~ f_pkt_wv0;
    assign _4530 = _4526 | f_pkt_wr0;
    assign _4524 = _607 & _605;
    assign f_pkt_push0 = _2886 & _4524;
    assign _4531 = f_pkt_push0 & _4530;
    assign f_pkt_acc0 = _4531 & _3467;
    assign _8266 = f_pkt_acc0 ? _3307 : _8264;
    assign _469 = host_main_b_we;
    assign _471 = host_base_b_we;
    assign _473 = host_main_locs_we;
    assign _7892 = _473 | _471;
    assign _7893 = _7892 | _469;
    assign _7894 = _7893 & _3365;
    assign _475 = host_spec_locs_we;
    assign _7891 = _475 & _3365;
    assign f_spec_we = _7891 | _7894;
    assign _8268 = f_spec_we ? _3264 : _8266;
    assign _476 = _8268;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_pkt_wv0 <= _3264;
        else
            f_pkt_wv0 <= _476;
    end
    assign _3469 = _607 & _605;
    assign _3473 = _3469 & f_pkt_wv0;
    assign _4513 = f_pkt_tx_req0 | _3473;
    assign _4514 = ~ _4513;
    assign _4515 = _3436 & _4514;
    assign f_pkt_g1 = _4515 & _4516;
    assign _8269 = f_pkt_g1 & f_pkt_tx_req1;
    assign _8271 = _8207 ? _3264 : _8269;
    assign _8273 = _8240 ? _3264 : _8271;
    assign _477 = _8273;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3492 <= _3264;
        else
            _3492 <= _477;
    end
    assign _8470 = _3492 ? _3307 : _3487;
    assign _478 = _3487;
    assign _3134 = ~ _478;
    assign _3128 = _613[3:3];
    assign _3127 = _613[0:0];
    assign _3129 = _3127 ^ _3128;
    assign _3130 = _665 & _3129;
    assign _3131 = ~ _3130;
    assign _3132 = ~ _3131;
    assign _3133 = f_tx_empty | _3132;
    assign _3125 = ~ _537;
    assign _3126 = _521 & _3125;
    assign _3135 = _3126 ? _3134 : _3133;
    assign _4392 = ~ _3135;
    assign _8281 = g_bitpos + _3296;
    assign _8282 = _3192 ? _8281 : _8279;
    assign _8283 = _3183 ? _8282 : _8279;
    assign _8284 = _3176 ? _8283 : _8279;
    assign _8285 = _3771 ? _8279 : _8284;
    assign _8275 = g_bitpos + _3296;
    assign _8276 = g_data_left ? _8275 : g_bitpos;
    assign _8277 = _3102 ? g_bitpos : _8276;
    assign _8278 = _3226 ? _8277 : g_bitpos;
    assign _8279 = _3094 ? _8278 : g_bitpos;
    assign _8286 = _3175 ? _8285 : _8279;
    assign _8288 = _3202 ? _3298 : _8286;
    assign _479 = _8288;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_bitpos <= _3298;
        else
            g_bitpos <= _479;
    end
    assign _3122 = g_bitpos == _3298;
    assign _8304 = _8303 ? _8301 : g_lim;
    assign _8305 = g_len_cap ? _8304 : g_lim;
    assign _480 = _8305;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_lim <= _2273;
        else
            g_lim <= _480;
    end
    assign _3114 = { _2273,
                     g_lim };
    assign _482 = host_lane1_frame_bits;
    assign _8296 = g_sr[3:0];
    assign _484 = host_lane1_len_max;
    assign _8297 = _484 < _8296;
    assign _8298 = _8297 ? _484 : _8296;
    assign _8300 = { _3264,
                     _8298,
                     _3298 };
    assign _486 = host_lane1_skip;
    assign _8294 = { _3355,
                     _486 };
    assign _8301 = _8294 + _8300;
    assign _8302 = { _2273,
                     _8301 };
    assign _8303 = _8302 < _482;
    assign _8326 = _8303 ? _3307 : g_len_known;
    assign _488 = host_lane1_len_pos;
    assign _8312 = g_cnt[5:0];
    assign _8313 = _8312 == _488;
    assign _8308 = g_cnt[15:6];
    assign _8310 = _8308 == _3185;
    assign _8306 = ~ _514;
    assign _490 = host_lane1_len_en;
    assign _8307 = _490 & _8306;
    assign _8311 = _8307 & _8310;
    assign _8314 = _8311 & _8313;
    assign _8316 = _8314 ? _3307 : g_len_cap;
    assign _8317 = _3183 ? _8316 : g_len_cap;
    assign _8318 = _3176 ? _8317 : g_len_cap;
    assign _8319 = _3771 ? g_len_cap : _8318;
    assign _8320 = _3175 ? _8319 : g_len_cap;
    assign _8322 = g_len_cap ? _3264 : _8320;
    assign _8324 = _3202 ? _3264 : _8322;
    assign _491 = _8324;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_len_cap <= _3264;
        else
            g_len_cap <= _491;
    end
    assign _8327 = g_len_cap ? _8326 : g_len_known;
    assign _8329 = _3202 ? _3264 : _8327;
    assign _492 = _8329;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_len_known <= _3264;
        else
            g_len_known <= _492;
    end
    assign _3115 = g_len_known ? _3114 : _482;
    assign _8459 = g_cnt + _9163;
    assign _8460 = _3183 ? _8459 : _8457;
    assign _8461 = _3176 ? _8460 : _8457;
    assign _8462 = _3771 ? _8457 : _8461;
    assign _8453 = g_cnt + _9163;
    assign _8454 = g_data_left ? _8453 : g_cnt;
    assign _8455 = _3102 ? g_cnt : _8454;
    assign _494 = host_lane1_crc_width;
    assign _8444 = g_left - _6728;
    assign _6703 = ~ g_data_left;
    assign _496 = host_lane1_align;
    assign _8428 = _537 & _496;
    assign _498 = host_lane1_sync_mask;
    assign _500 = host_lane1_sync;
    assign _8331 = _531 == _2335;
    assign _8332 = _8331 ? _2930 : g_prev;
    assign _8333 = _3175 ? _8332 : g_prev;
    assign _8335 = _3202 ? _3307 : _8333;
    assign _501 = _8335;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_prev <= vdd;
        else
            g_prev <= _501;
    end
    assign _3761 = _2930 == g_prev;
    assign _8337 = _8336 ? _2930 : _3757;
    assign _8338 = _3175 ? _3757 : _8337;
    assign _502 = _8338;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3757 <= _3264;
        else
            _3757 <= _502;
    end
    assign _3753 = ~ _3028;
    assign _3027 = ~ g_slip;
    assign _3022 = _3019[17:0];
    assign _3018 = 19'b0000000000000000000;
    assign _3016 = _2956 + _2958;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3019 <= _3018;
        else
            _3019 <= _3016;
    end
    assign _3020 = _3019[18:18];
    assign _3021 = ~ _3020;
    assign _3023 = { _3021,
                     _3022 };
    assign _3014 = _3006[17:0];
    assign _3012 = _3006[18:18];
    assign _3013 = ~ _3012;
    assign _3015 = { _3013,
                     _3014 };
    assign _3024 = _3015 < _3023;
    assign _3009 = _3006[17:0];
    assign _3004 = ~ _2984;
    assign _3003 = ~ _3002;
    assign _3005 = _3003 & _3004;
    assign _2999 = { gnd,
                     g_ph };
    assign _2992 = g_ph == _1995;
    assign _2993 = { _2992,
                     _2992 };
    assign _2994 = { _2993,
                     _2993 };
    assign _2995 = { _2994,
                     _2994 };
    assign _2996 = { _2995,
                     _2995 };
    assign _2997 = { _2996,
                     _2992 };
    assign _2990 = { gnd,
                     _2989 };
    assign _2998 = _2990 | _2997;
    assign _2983 = ~ _2982;
    assign _8407 = ~ g_hoff;
    assign _8404 = _2909 & _2937;
    assign _8405 = _8404 & _2939;
    assign _8406 = _8405 ? _2982 : g_hoff;
    assign _3051 = _3034 < g_ph;
    assign _3052 = ~ _3051;
    assign _2989 = g_ph - _9163;
    assign _8389 = g_ph + _9163;
    assign _8390 = _3055 ? _8389 : g_ph;
    assign _8391 = _3048 ? _2989 : _8390;
    assign _8393 = _2949 ? _1995 : _8391;
    assign _8394 = _2945 ? _3034 : _8393;
    assign _8396 = _8394 + _9163;
    assign _8372 = _8368 == _1933;
    assign _8364 = { gnd,
                     _510 };
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8367 <= _1933;
        else
            _8367 <= _8364;
    end
    assign _8359 = 17'b00000000000000001;
    assign _8358 = { gnd,
                     _510 };
    assign _8360 = _8358 - _8359;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8363 <= _1933;
        else
            _8363 <= _8360;
    end
    assign _504 = host_lane1_div_frac;
    assign _8376 = { gnd,
                     _504 };
    assign _8378 = _8377[7:0];
    assign _8379 = _8374 ? _8378 : _8347;
    assign _8380 = _8344 ? _8379 : _8347;
    assign _8382 = _3202 ? _2273 : _8380;
    assign _505 = _8382;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8347 <= _2273;
        else
            _8347 <= _505;
    end
    assign _8375 = { gnd,
                     _8347 };
    assign _8377 = _8375 + _8376;
    assign _8383 = _8377[8:8];
    assign _8384 = _8374 ? _8383 : g_extra;
    assign _8385 = _8344 ? _8384 : g_extra;
    assign _8387 = _3202 ? _3264 : _8385;
    assign _506 = _8387;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_extra <= _3264;
        else
            g_extra <= _506;
    end
    assign _8368 = g_extra ? _8367 : _8363;
    assign _8354 = { gnd,
                     g_ph };
    assign _8369 = _8354 == _8368;
    assign _3054 = _3028 & _3053;
    assign _3055 = _3054 & g_hoff;
    assign _8352 = ~ _3055;
    assign _3047 = ~ g_hoff;
    assign _3046 = _3028 & _3045;
    assign _3048 = _3046 & _3047;
    assign _8351 = ~ _3048;
    assign _8353 = _8351 & _8352;
    assign _8370 = _8353 & _8369;
    assign _2947 = ~ _2939;
    assign _2948 = _2909 | _2947;
    assign _2949 = _2937 & _2948;
    assign _8373 = _2949 ? _8372 : _8370;
    assign _8349 = ~ _2945;
    assign _8348 = ~ _2918;
    assign _8350 = _8348 & _8349;
    assign _8374 = _8350 & _8373;
    assign _8398 = _8374 ? _1995 : _8396;
    assign _8343 = ~ _2918;
    assign _8340 = _2909 & _2937;
    assign _8339 = _2907 | _1199;
    assign _8341 = _8339 | _8340;
    assign _8342 = _8341 | _2913;
    assign _8344 = _8342 & _8343;
    assign _8399 = _8344 ? _8398 : g_ph;
    assign _8401 = _3202 ? _1995 : _8399;
    assign _507 = _8401;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_ph <= _1995;
        else
            g_ph <= _507;
    end
    assign _3050 = g_ph < _3034;
    assign _2977 = _2608[7:7];
    assign _2976 = _2608[6:6];
    assign _2975 = _2608[5:5];
    assign _2974 = _2608[4:4];
    assign _2973 = _2608[3:3];
    assign _2972 = _2608[2:2];
    assign _2971 = _2608[1:1];
    assign _2970 = _2608[0:0];
    always @* begin
        case (_527)
        0:
            _2978 = _2970;
        1:
            _2978 = _2971;
        2:
            _2978 = _2972;
        3:
            _2978 = _2973;
        4:
            _2978 = _2974;
        5:
            _2978 = _2975;
        6:
            _2978 = _2976;
        default:
            _2978 = _2977;
        endcase
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2981 <= _3264;
        else
            _2981 <= _2978;
    end
    assign _2982 = _2981 == _2930;
    assign _3001 = ~ g_hoff;
    assign _3002 = _3001 & _2982;
    assign _3053 = _3002 ? _3052 : _3050;
    assign _3043 = _3006[17:0];
    assign _3041 = _3006[18:18];
    assign _3042 = ~ _3041;
    assign _3044 = { _3042,
                     _3043 };
    assign _3039 = _3036[17:0];
    assign _3030 = _510[15:1];
    assign _3031 = { _3264,
                     _3030 };
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3034 <= _1995;
        else
            _3034 <= _3031;
    end
    assign _3036 = { gnd,
                     _3034,
                     _2335 };
    assign _3037 = _3036[18:18];
    assign _3038 = ~ _3037;
    assign _3040 = { _3038,
                     _3039 };
    assign _3045 = _3040 < _3044;
    assign _8402 = _3045 | _3053;
    assign _8403 = _3028 & _8402;
    assign _8408 = _8403 ? _8407 : _8406;
    assign _8409 = _2945 ? _2982 : _8408;
    assign _8411 = _3202 ? _3264 : _8409;
    assign _508 = _8411;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_hoff <= _3264;
        else
            g_hoff <= _508;
    end
    assign _2984 = g_hoff & _2983;
    assign _3000 = _2984 ? _2999 : _2998;
    assign _3006 = { _3000,
                     _3005,
                     vdd };
    assign _3007 = _3006[18:18];
    assign _3008 = ~ _3007;
    assign _3010 = { _3008,
                     _3009 };
    assign _2965 = _2962[17:0];
    assign _2958 = { _3298,
                     _510 };
    assign _510 = host_lane1_div_int;
    assign _2954 = _510[15:1];
    assign _2956 = { _3355,
                     _2954,
                     _3355 };
    assign _2959 = _2956 - _2958;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2962 <= _3018;
        else
            _2962 <= _2959;
    end
    assign _2963 = _2962[18:18];
    assign _2964 = ~ _2963;
    assign _2966 = { _2964,
                     _2965 };
    assign _3011 = _2966 < _3010;
    assign _3025 = _3011 & _3024;
    assign _1199 = g_mode == _2427;
    assign _2951 = _2907 | _1199;
    assign _2950 = _2937 & _2939;
    assign _2952 = _2950 & _2951;
    assign _3026 = _2952 & _3025;
    assign _3028 = _3026 & _3027;
    assign _8336 = _3028 | _2945;
    assign _8413 = _8336 ? _3307 : _3751;
    assign _8415 = _3175 ? _3264 : _8413;
    assign _8417 = _3202 ? _3264 : _8415;
    assign _511 = _8417;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3751 <= _3264;
        else
            _3751 <= _511;
    end
    assign _3747 = ~ _2918;
    assign _3748 = _2939 & _3747;
    assign _3752 = _3748 & _3751;
    assign _3754 = _3752 & _3753;
    assign _3758 = _3754 ? _3757 : _2930;
    assign _3746 = _531 == _2335;
    assign _3762 = _3746 ? _3761 : _3758;
    assign _8418 = _3176 ? _6672 : g_sr;
    assign _8419 = _3771 ? g_sr : _8418;
    assign _8420 = _3175 ? _8419 : g_sr;
    assign _8422 = _3202 ? _1995 : _8420;
    assign _512 = _8422;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_sr <= _1995;
        else
            g_sr <= _512;
    end
    assign _6671 = g_sr[14:0];
    assign _6672 = { _6671,
                     _3762 };
    assign _6673 = _6672 ^ _500;
    assign _6674 = _6673 & _498;
    assign _6676 = _6674 == _1995;
    assign _514 = host_lane1_crc_resid;
    assign _6666 = ~ _514;
    assign _6667 = _6666 | g_hunt;
    assign _6677 = _6667 & _6676;
    assign _8424 = _6677 ? _3264 : g_hunt;
    assign _8425 = _3176 ? _8424 : g_hunt;
    assign _8426 = _3771 ? g_hunt : _8425;
    assign _8427 = _3175 ? _8426 : g_hunt;
    assign _8429 = _3202 ? _8428 : _8427;
    assign _515 = _8429;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_hunt <= _3264;
        else
            g_hunt <= _515;
    end
    assign _6701 = ~ g_hunt;
    assign _6700 = _3175 & _3176;
    assign _6702 = _6700 & _6701;
    assign _6704 = _6702 & _6703;
    assign _6705 = _6704 & _3225;
    assign _8445 = _6705 ? _8444 : _8442;
    assign _3176 = ~ _3102;
    assign _8446 = _3176 ? _8445 : _8442;
    assign _8447 = _3771 ? _8442 : _8446;
    assign _8438 = g_left - _6728;
    assign _8439 = g_data_left ? g_left : _8438;
    assign _8440 = _3102 ? g_left : _8439;
    assign _8441 = _3226 ? _8440 : g_left;
    assign _8442 = _3094 ? _8441 : g_left;
    assign _8448 = _3175 ? _8447 : _8442;
    assign _8449 = _8436 ? _494 : _8448;
    assign _8451 = _3202 ? _683 : _8449;
    assign _516 = _8451;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_left <= _683;
        else
            g_left <= _516;
    end
    assign _3224 = g_left == _683;
    assign _3225 = ~ _3224;
    assign _3219 = _3102 | g_data_left;
    assign _3226 = _3219 | _3225;
    assign _8456 = _3226 ? _8455 : g_cnt;
    assign _8457 = _3094 ? _8456 : g_cnt;
    assign _8463 = _3175 ? _8462 : _8457;
    assign _8465 = _3202 ? _1995 : _8463;
    assign _517 = _8465;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_cnt <= _1995;
        else
            g_cnt <= _517;
    end
    assign g_data_left = g_cnt < _3115;
    assign _3103 = ~ _3102;
    assign _3117 = _3103 & g_data_left;
    assign _3123 = _3117 & _3122;
    assign _4391 = _3094 & _3123;
    assign _4393 = _4391 & _4392;
    assign _8466 = ~ _537;
    assign _8467 = _521 & _8466;
    assign _8468 = _8467 & _4393;
    assign _8472 = _8468 ? _3264 : _8470;
    assign _8206 = f_lane_cmd == _3285;
    assign _8201 = _613[3:3];
    assign _8202 = _8201 ^ f_slot;
    assign _8203 = _665 & _8202;
    assign _8204 = ~ _8203;
    assign _8207 = _8204 & _8206;
    assign _8474 = _8207 ? _3264 : _8472;
    assign _8232 = _613[3:3];
    assign _8233 = _8232 ^ f_slot;
    assign _8234 = _665 & _8233;
    assign _8235 = ~ _8234;
    assign _8236 = ~ _8235;
    assign _8237 = _601 | _8236;
    assign _8238 = _3642 & _8237;
    assign _8229 = f_lane_cmd == _3287;
    assign _8224 = _613[3:3];
    assign _8225 = _8224 ^ f_slot;
    assign _8226 = _665 & _8225;
    assign _8227 = ~ _8226;
    assign _8230 = _8227 & _8229;
    assign _8231 = _8230 | _3637;
    assign _8239 = _8231 | _8238;
    assign _8222 = f_lane_cmd == _2395;
    assign _8217 = _613[3:3];
    assign _8218 = _8217 ^ f_slot;
    assign _8219 = _665 & _8218;
    assign _8220 = ~ _8219;
    assign _8223 = _8220 & _8222;
    assign _8240 = _8223 | _8239;
    assign _8476 = _8240 ? _3264 : _8474;
    assign _518 = _8476;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3487 <= _3264;
        else
            _3487 <= _518;
    end
    assign _8478 = _3487 | _8477;
    assign _519 = _8478;
    assign _2910 = ~ _537;
    assign _521 = host_pkt1_en;
    assign _2911 = _521 & _2910;
    assign _2909 = g_mode == _2335;
    assign _2912 = _2909 & _2911;
    assign _2913 = _2912 & _519;
    assign _2914 = _2907 | _2913;
    assign _2916 = _2914 & _2915;
    assign _3094 = _2916 & _3093;
    assign _8496 = _3094 ? _8495 : g_run;
    assign _8514 = _3175 ? _8513 : _8496;
    assign _8516 = _3202 ? _3298 : _8514;
    assign _522 = _8516;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_run <= _3298;
        else
            g_run <= _522;
    end
    assign _3101 = g_run == _335;
    assign _524 = host_lane1_stuff;
    assign _3096 = _524 == _3355;
    assign _3097 = ~ _3096;
    assign _3102 = _3097 & _3101;
    assign _3771 = _3102 & _3770;
    assign _8529 = _3771 ? _8518 : _8528;
    assign _8518 = _2945 ? _3264 : g_slip;
    assign _8530 = _3175 ? _8529 : _8518;
    assign _8532 = _3202 ? _3264 : _8530;
    assign _525 = _8532;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_slip <= _3264;
        else
            g_slip <= _525;
    end
    assign _2939 = _531 == _3331;
    assign _2936 = ~ _2918;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2933 <= _3264;
        else
            _2933 <= _2930;
    end
    assign _2926 = _689[7:7];
    assign _2925 = _689[6:6];
    assign _2924 = _689[5:5];
    assign _2923 = _689[4:4];
    assign _2922 = _689[3:3];
    assign _2921 = _689[2:2];
    assign _2920 = _689[1:1];
    assign _2919 = _689[0:0];
    assign _527 = host_lane1_data_pin;
    always @* begin
        case (_527)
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
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2930 <= _3264;
        else
            _2930 <= _2927;
    end
    assign _2934 = _2930 ^ _2933;
    assign _2935 = _537 & _2934;
    assign _2937 = _2935 & _2936;
    assign _2940 = _2937 & _2939;
    assign _2941 = _2940 & _2907;
    assign _2945 = _2941 & g_slip;
    assign _3149 = ~ _2945;
    assign _3173 = _3149 & _3172;
    assign _529 = host_lane1_samp_lane;
    assign _2917 = _537 & _529;
    assign _2918 = _533 | _2917;
    assign _3174 = _2918 ? _3092 : _3173;
    assign _531 = host_lane1_code;
    assign _3729 = _531 == _3331;
    assign _3730 = ~ _3729;
    assign _533 = host_lane1_clk_pin_en;
    assign _3726 = ~ _533;
    assign _535 = host_lane1_readback;
    assign _537 = host_lane1_dir;
    assign _3723 = ~ _537;
    assign _3724 = _2907 & _3723;
    assign _3725 = _3724 & _535;
    assign _3727 = _3725 & _3726;
    assign _3731 = _3727 & _3730;
    assign _3732 = _3731 & _3174;
    assign _3737 = _3732 & _3736;
    assign _8542 = _3737 ? _3355 : _8540;
    assign _8596 = _3175 ? _8595 : _8542;
    assign _3214 = f_lane_cmd == _2395;
    assign _3209 = _613[3:3];
    assign _3210 = _3209 ^ f_slot;
    assign _3211 = _665 & _3210;
    assign _3212 = ~ _3211;
    assign _3215 = _3212 & _3214;
    assign _8598 = _3215 ? _3355 : _8596;
    assign _8435 = f_lane_cmd == _2405;
    assign _8430 = _613[3:3];
    assign _8431 = _8430 ^ f_slot;
    assign _8432 = _665 & _8431;
    assign _8433 = ~ _8432;
    assign _8436 = _8433 & _8435;
    assign _8605 = _8436 ? _8604 : _8598;
    assign _3201 = f_lane_cmd == _3285;
    assign _3196 = _613[3:3];
    assign _3197 = _3196 ^ f_slot;
    assign _3198 = _665 & _3197;
    assign _3199 = ~ _3198;
    assign _3202 = _3199 & _3201;
    assign _8612 = _3202 ? _8611 : _8605;
    assign _3715 = _613[3:3];
    assign _3716 = _3715 ^ f_slot;
    assign _3717 = _665 & _3716;
    assign _3718 = ~ _3717;
    assign _3719 = ~ _3718;
    assign _3720 = _601 | _3719;
    assign _3721 = _3642 & _3720;
    assign _3712 = f_lane_cmd == _3287;
    assign _3707 = _613[3:3];
    assign _3708 = _3707 ^ f_slot;
    assign _3709 = _665 & _3708;
    assign _3710 = ~ _3709;
    assign _3713 = _3710 & _3712;
    assign _3714 = _3713 | _3637;
    assign _3722 = _3714 | _3721;
    assign _8614 = _3722 ? _3355 : _8612;
    assign _538 = _8614;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_mode <= _3355;
        else
            g_mode <= _538;
    end
    assign _2907 = g_mode == _3331;
    assign _3148 = _2907 & _537;
    assign _3175 = _3148 & _3174;
    assign _3177 = _3175 & _3176;
    assign _3182 = _3177 & _3181;
    assign _3183 = _3182 & g_data_left;
    assign _3192 = _3183 & _3191;
    assign g_rx_push = _3192 & _3194;
    assign _3205 = g_rx_push & _3204;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_push_r <= _3264;
        else
            g_push_r <= _3205;
    end
    assign _3244 = g_push_r | _3243;
    assign _3831 = _3244 & _3830;
    assign _3843 = _3831 & _3842;
    assign _7590 = ~ _3828;
    assign _7591 = _7590 & _3843;
    assign _8616 = _7591 ? _3307 : _3828;
    assign _8619 = _3847 ? _8618 : _8616;
    assign _539 = _8619;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3828 <= _3264;
        else
            _3828 <= _539;
    end
    assign _3846 = _3828 | _3843;
    assign _3845 = ~ _3796;
    assign _3847 = _3845 & _3846;
    assign _3791 = _613[2:2];
    assign _3790 = _613[0:0];
    assign _3792 = _3790 ^ _3791;
    assign _3793 = _665 & _3792;
    assign _3794 = ~ _3793;
    assign _3786 = _613[2:2];
    assign _3785 = _613[1:1];
    assign _3787 = _3785 ^ _3786;
    assign _3788 = _665 & _3787;
    assign _3789 = ~ _3788;
    assign _3795 = _541 ? _3794 : _3789;
    assign _3782 = _607 & _605;
    assign _3783 = ~ _3782;
    assign _2881 = ~ g_rx_push_0;
    assign _2875 = g_bitpos_0 + _3296;
    assign _2870 = ~ _2744;
    assign g_tx_bit_0 = _2736 & _2868;
    assign _2871 = g_tx_bit_0 & _2870;
    assign _2872 = _2871 & g_data_left_0;
    assign _2873 = _2834 | _2872;
    assign _2876 = _2873 ? _2875 : g_bitpos_0;
    assign _2878 = _2876 == _3298;
    assign _2879 = ~ _2878;
    assign _2859 = ~ _561;
    assign _2858 = _2857 & _605;
    assign _2860 = _2858 & _2859;
    assign _2880 = _2860 & _2879;
    assign _2882 = _2880 & _2881;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2885 <= _3264;
        else
            _2885 <= _2882;
    end
    assign _2845 = _2844 & _561;
    assign _2846 = ~ _2845;
    assign _2836 = g_bitpos_0 == _2405;
    assign g_rx_push_0 = _2834 & _2836;
    assign _2847 = g_rx_push_0 & _2846;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_push_r_0 <= _3264;
        else
            g_push_r_0 <= _2847;
    end
    assign _2886 = g_push_r_0 | _2885;
    assign _3784 = _2886 & _3783;
    assign _3796 = _3784 & _3795;
    assign _6967 = _3796 | _3847;
    assign _541 = host_rx_to_tx;
    assign _6968 = _541 & _6967;
    assign _542 = _6968;
    assign _6338 = _542 | _6337;
    assign _6340 = _6338 & _6339;
    assign _8620 = _6340 ^ _8047;
    assign _8626 = _8620 ? _8625 : _543;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8629 <= _4585;
        else
            _8629 <= _8626;
    end
    assign _543 = _8629;
    assign f_tx_empty = _543 == _4585;
    assign _2775 = f_tx_empty | _2774;
    assign _2767 = ~ _605;
    assign _2768 = _607 & _2767;
    assign _2777 = _2768 ? _2776 : _2775;
    assign _4385 = ~ _2777;
    assign _8637 = g_bitpos_0 + _3296;
    assign _2830 = g_cnt_0[5:0];
    assign _2831 = _2830 < _551;
    assign _2832 = ~ _2831;
    assign _2826 = g_cnt_0[15:6];
    assign _2828 = _2826 == _3185;
    assign _2829 = ~ _2828;
    assign _2833 = _2829 | _2832;
    assign _2834 = _2825 & _2833;
    assign _8638 = _2834 ? _8637 : _8635;
    assign _8639 = _2825 ? _8638 : _8635;
    assign _8640 = _2818 ? _8639 : _8635;
    assign _8641 = _3699 ? _8635 : _8640;
    assign _8631 = g_bitpos_0 + _3296;
    assign _8632 = g_data_left_0 ? _8631 : g_bitpos_0;
    assign _8633 = _2744 ? g_bitpos_0 : _8632;
    assign _8634 = _2868 ? _8633 : g_bitpos_0;
    assign _8635 = _2736 ? _8634 : g_bitpos_0;
    assign _8642 = _2817 ? _8641 : _8635;
    assign _8644 = _2844 ? _3298 : _8642;
    assign _544 = _8644;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_bitpos_0 <= _3298;
        else
            g_bitpos_0 <= _544;
    end
    assign _2764 = g_bitpos_0 == _3298;
    assign _8660 = _8659 ? _8657 : g_lim_0;
    assign _8661 = g_len_cap_0 ? _8660 : g_lim_0;
    assign _545 = _8661;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_lim_0 <= _2273;
        else
            g_lim_0 <= _545;
    end
    assign _2756 = { _2273,
                     g_lim_0 };
    assign _547 = host_lane0_frame_bits;
    assign _8652 = g_sr_0[3:0];
    assign _549 = host_lane0_len_max;
    assign _8653 = _549 < _8652;
    assign _8654 = _8653 ? _549 : _8652;
    assign _8656 = { _3264,
                     _8654,
                     _3298 };
    assign _551 = host_lane0_skip;
    assign _8650 = { _3355,
                     _551 };
    assign _8657 = _8650 + _8656;
    assign _8658 = { _2273,
                     _8657 };
    assign _8659 = _8658 < _547;
    assign _8682 = _8659 ? _3307 : g_len_known_0;
    assign _553 = host_lane0_len_pos;
    assign _8668 = g_cnt_0[5:0];
    assign _8669 = _8668 == _553;
    assign _8664 = g_cnt_0[15:6];
    assign _8666 = _8664 == _3185;
    assign _8662 = ~ _581;
    assign _555 = host_lane0_len_en;
    assign _8663 = _555 & _8662;
    assign _8667 = _8663 & _8666;
    assign _8670 = _8667 & _8669;
    assign _8672 = _8670 ? _3307 : g_len_cap_0;
    assign _8673 = _2825 ? _8672 : g_len_cap_0;
    assign _8674 = _2818 ? _8673 : g_len_cap_0;
    assign _8675 = _3699 ? g_len_cap_0 : _8674;
    assign _8676 = _2817 ? _8675 : g_len_cap_0;
    assign _8678 = g_len_cap_0 ? _3264 : _8676;
    assign _8680 = _2844 ? _3264 : _8678;
    assign _556 = _8680;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_len_cap_0 <= _3264;
        else
            g_len_cap_0 <= _556;
    end
    assign _8683 = g_len_cap_0 ? _8682 : g_len_known_0;
    assign _8685 = _2844 ? _3264 : _8683;
    assign _557 = _8685;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_len_known_0 <= _3264;
        else
            g_len_known_0 <= _557;
    end
    assign _2757 = g_len_known_0 ? _2756 : _547;
    assign _8815 = g_cnt_0 + _9163;
    assign _2823 = ~ g_hunt_0;
    assign _2819 = _2817 & _2818;
    assign _2824 = _2819 & _2823;
    assign _2825 = _2824 & g_data_left_0;
    assign _8816 = _2825 ? _8815 : _8813;
    assign _8817 = _2818 ? _8816 : _8813;
    assign _8818 = _3699 ? _8813 : _8817;
    assign _8809 = g_cnt_0 + _9163;
    assign _8810 = g_data_left_0 ? _8809 : g_cnt_0;
    assign _8811 = _2744 ? g_cnt_0 : _8810;
    assign _559 = host_lane0_crc_width;
    assign _8800 = g_left_0 - _6728;
    assign _6785 = ~ g_data_left_0;
    assign _561 = host_lane0_align;
    assign _8784 = _605 & _561;
    assign _563 = host_lane0_sync_mask;
    assign _565 = host_lane0_sync;
    assign _8687 = _592 == _2335;
    assign _8688 = _8687 ? _2566 : g_prev_0;
    assign _8689 = _2817 ? _8688 : g_prev_0;
    assign _8691 = _2844 ? _3307 : _8689;
    assign _566 = _8691;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _566;
    end
    assign _3689 = _2566 == g_prev_0;
    assign _8693 = _8692 ? _2566 : _3685;
    assign _8694 = _2817 ? _3685 : _8693;
    assign _567 = _8694;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3685 <= _3264;
        else
            _3685 <= _567;
    end
    assign _3681 = ~ _2667;
    assign _2666 = ~ g_slip_0;
    assign _2661 = _2658[17:0];
    assign _2655 = _2592 + _2594;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2658 <= _3018;
        else
            _2658 <= _2655;
    end
    assign _2659 = _2658[18:18];
    assign _2660 = ~ _2659;
    assign _2662 = { _2660,
                     _2661 };
    assign _2653 = _2645[17:0];
    assign _2651 = _2645[18:18];
    assign _2652 = ~ _2651;
    assign _2654 = { _2652,
                     _2653 };
    assign _2663 = _2654 < _2662;
    assign _2648 = _2645[17:0];
    assign _2643 = ~ _2623;
    assign _2642 = ~ _2641;
    assign _2644 = _2642 & _2643;
    assign _2638 = { gnd,
                     g_ph_0 };
    assign _2631 = g_ph_0 == _1995;
    assign _2632 = { _2631,
                     _2631 };
    assign _2633 = { _2632,
                     _2632 };
    assign _2634 = { _2633,
                     _2633 };
    assign _2635 = { _2634,
                     _2634 };
    assign _2636 = { _2635,
                     _2631 };
    assign _2629 = { gnd,
                     _2628 };
    assign _2637 = _2629 | _2636;
    assign _2622 = ~ _2621;
    assign _8763 = ~ g_hoff_0;
    assign _8760 = _2545 & _2573;
    assign _8761 = _8760 & _2575;
    assign _8762 = _8761 ? _2621 : g_hoff_0;
    assign _2690 = _2673 < g_ph_0;
    assign _2691 = ~ _2690;
    assign _2628 = g_ph_0 - _9163;
    assign _8745 = g_ph_0 + _9163;
    assign _8746 = _2694 ? _8745 : g_ph_0;
    assign _8747 = _2687 ? _2628 : _8746;
    assign _8749 = _2585 ? _1995 : _8747;
    assign _8750 = _2581 ? _2673 : _8749;
    assign _8752 = _8750 + _9163;
    assign _8728 = _8724 == _1933;
    assign _8720 = { gnd,
                     _577 };
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8723 <= _1933;
        else
            _8723 <= _8720;
    end
    assign _8714 = { gnd,
                     _577 };
    assign _8716 = _8714 - _8359;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8719 <= _1933;
        else
            _8719 <= _8716;
    end
    assign _569 = host_lane0_div_frac;
    assign _8732 = { gnd,
                     _569 };
    assign _8734 = _8733[7:0];
    assign _8735 = _8730 ? _8734 : _8703;
    assign _8736 = _8700 ? _8735 : _8703;
    assign _8738 = _2844 ? _2273 : _8736;
    assign _570 = _8738;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _8703 <= _2273;
        else
            _8703 <= _570;
    end
    assign _8731 = { gnd,
                     _8703 };
    assign _8733 = _8731 + _8732;
    assign _8739 = _8733[8:8];
    assign _8740 = _8730 ? _8739 : g_extra_0;
    assign _8741 = _8700 ? _8740 : g_extra_0;
    assign _8743 = _2844 ? _3264 : _8741;
    assign _571 = _8743;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_extra_0 <= _3264;
        else
            g_extra_0 <= _571;
    end
    assign _8724 = g_extra_0 ? _8723 : _8719;
    assign _8710 = { gnd,
                     g_ph_0 };
    assign _8725 = _8710 == _8724;
    assign _2693 = _2667 & _2692;
    assign _2694 = _2693 & g_hoff_0;
    assign _8708 = ~ _2694;
    assign _2686 = ~ g_hoff_0;
    assign _2685 = _2667 & _2684;
    assign _2687 = _2685 & _2686;
    assign _8707 = ~ _2687;
    assign _8709 = _8707 & _8708;
    assign _8726 = _8709 & _8725;
    assign _2583 = ~ _2575;
    assign _2584 = _2545 | _2583;
    assign _2585 = _2573 & _2584;
    assign _8729 = _2585 ? _8728 : _8726;
    assign _8705 = ~ _2581;
    assign _8704 = ~ _2554;
    assign _8706 = _8704 & _8705;
    assign _8730 = _8706 & _8729;
    assign _8754 = _8730 ? _1995 : _8752;
    assign _8699 = ~ _2554;
    assign _8696 = _2545 & _2573;
    assign _8695 = _2543 | _1165;
    assign _8697 = _8695 | _8696;
    assign _8698 = _8697 | _2549;
    assign _8700 = _8698 & _8699;
    assign _8755 = _8700 ? _8754 : g_ph_0;
    assign _8757 = _2844 ? _1995 : _8755;
    assign _572 = _8757;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_ph_0 <= _1995;
        else
            g_ph_0 <= _572;
    end
    assign _2689 = g_ph_0 < _2673;
    assign _2616 = _2608[7:7];
    assign _2615 = _2608[6:6];
    assign _2614 = _2608[5:5];
    assign _2613 = _2608[4:4];
    assign _2612 = _2608[3:3];
    assign _2611 = _2608[2:2];
    assign _2610 = _2608[1:1];
    assign _574 = pins_hn;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2608 <= _2273;
        else
            _2608 <= _574;
    end
    assign _2609 = _2608[0:0];
    always @* begin
        case (_594)
        0:
            _2617 = _2609;
        1:
            _2617 = _2610;
        2:
            _2617 = _2611;
        3:
            _2617 = _2612;
        4:
            _2617 = _2613;
        5:
            _2617 = _2614;
        6:
            _2617 = _2615;
        default:
            _2617 = _2616;
        endcase
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2620 <= _3264;
        else
            _2620 <= _2617;
    end
    assign _2621 = _2620 == _2566;
    assign _2640 = ~ g_hoff_0;
    assign _2641 = _2640 & _2621;
    assign _2692 = _2641 ? _2691 : _2689;
    assign _2682 = _2645[17:0];
    assign _2680 = _2645[18:18];
    assign _2681 = ~ _2680;
    assign _2683 = { _2681,
                     _2682 };
    assign _2678 = _2675[17:0];
    assign _2669 = _577[15:1];
    assign _2670 = { _3264,
                     _2669 };
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2673 <= _1995;
        else
            _2673 <= _2670;
    end
    assign _2675 = { gnd,
                     _2673,
                     _2335 };
    assign _2676 = _2675[18:18];
    assign _2677 = ~ _2676;
    assign _2679 = { _2677,
                     _2678 };
    assign _2684 = _2679 < _2683;
    assign _8758 = _2684 | _2692;
    assign _8759 = _2667 & _8758;
    assign _8764 = _8759 ? _8763 : _8762;
    assign _8765 = _2581 ? _2621 : _8764;
    assign _8767 = _2844 ? _3264 : _8765;
    assign _575 = _8767;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_hoff_0 <= _3264;
        else
            g_hoff_0 <= _575;
    end
    assign _2623 = g_hoff_0 & _2622;
    assign _2639 = _2623 ? _2638 : _2637;
    assign _2645 = { _2639,
                     _2644,
                     vdd };
    assign _2646 = _2645[18:18];
    assign _2647 = ~ _2646;
    assign _2649 = { _2647,
                     _2648 };
    assign _2601 = _2598[17:0];
    assign _2594 = { _3298,
                     _577 };
    assign _577 = host_lane0_div_int;
    assign _2590 = _577[15:1];
    assign _2592 = { _3355,
                     _2590,
                     _3355 };
    assign _2595 = _2592 - _2594;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2598 <= _3018;
        else
            _2598 <= _2595;
    end
    assign _2599 = _2598[18:18];
    assign _2600 = ~ _2599;
    assign _2602 = { _2600,
                     _2601 };
    assign _2650 = _2602 < _2649;
    assign _2664 = _2650 & _2663;
    assign _1165 = g_mode_0 == _2427;
    assign _2587 = _2543 | _1165;
    assign _2586 = _2573 & _2575;
    assign _2588 = _2586 & _2587;
    assign _2665 = _2588 & _2664;
    assign _2667 = _2665 & _2666;
    assign _8692 = _2667 | _2581;
    assign _8769 = _8692 ? _3307 : _3679;
    assign _8771 = _2817 ? _3264 : _8769;
    assign _8773 = _2844 ? _3264 : _8771;
    assign _578 = _8773;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3679 <= _3264;
        else
            _3679 <= _578;
    end
    assign _3675 = ~ _2554;
    assign _3676 = _2575 & _3675;
    assign _3680 = _3676 & _3679;
    assign _3682 = _3680 & _3681;
    assign _3686 = _3682 ? _3685 : _2566;
    assign _3674 = _592 == _2335;
    assign _3690 = _3674 ? _3689 : _3686;
    assign _8774 = _2818 ? _6764 : g_sr_0;
    assign _8775 = _3699 ? g_sr_0 : _8774;
    assign _8776 = _2817 ? _8775 : g_sr_0;
    assign _8778 = _2844 ? _1995 : _8776;
    assign _579 = _8778;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_sr_0 <= _1995;
        else
            g_sr_0 <= _579;
    end
    assign _6763 = g_sr_0[14:0];
    assign _6764 = { _6763,
                     _3690 };
    assign _6765 = _6764 ^ _565;
    assign _6766 = _6765 & _563;
    assign _6768 = _6766 == _1995;
    assign _581 = host_lane0_crc_resid;
    assign _6758 = ~ _581;
    assign _6759 = _6758 | g_hunt_0;
    assign _6769 = _6759 & _6768;
    assign _8780 = _6769 ? _3264 : g_hunt_0;
    assign _8781 = _2818 ? _8780 : g_hunt_0;
    assign _8782 = _3699 ? g_hunt_0 : _8781;
    assign _8783 = _2817 ? _8782 : g_hunt_0;
    assign _8785 = _2844 ? _8784 : _8783;
    assign _582 = _8785;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_hunt_0 <= _3264;
        else
            g_hunt_0 <= _582;
    end
    assign _6783 = ~ g_hunt_0;
    assign _6782 = _2817 & _2818;
    assign _6784 = _6782 & _6783;
    assign _6786 = _6784 & _6785;
    assign _6787 = _6786 & _2867;
    assign _8801 = _6787 ? _8800 : _8798;
    assign _2818 = ~ _2744;
    assign _8802 = _2818 ? _8801 : _8798;
    assign _8803 = _3699 ? _8798 : _8802;
    assign _8794 = g_left_0 - _6728;
    assign _8795 = g_data_left_0 ? g_left_0 : _8794;
    assign _8796 = _2744 ? g_left_0 : _8795;
    assign _8797 = _2868 ? _8796 : g_left_0;
    assign _8798 = _2736 ? _8797 : g_left_0;
    assign _8804 = _2817 ? _8803 : _8798;
    assign _8805 = _8792 ? _559 : _8804;
    assign _8807 = _2844 ? _683 : _8805;
    assign _583 = _8807;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_left_0 <= _683;
        else
            g_left_0 <= _583;
    end
    assign _2866 = g_left_0 == _683;
    assign _2867 = ~ _2866;
    assign _2861 = _2744 | g_data_left_0;
    assign _2868 = _2861 | _2867;
    assign _8812 = _2868 ? _8811 : g_cnt_0;
    assign _8813 = _2736 ? _8812 : g_cnt_0;
    assign _8819 = _2817 ? _8818 : _8813;
    assign _8821 = _2844 ? _1995 : _8819;
    assign _584 = _8821;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_cnt_0 <= _1995;
        else
            g_cnt_0 <= _584;
    end
    assign g_data_left_0 = g_cnt_0 < _2757;
    assign _2745 = ~ _2744;
    assign _2759 = _2745 & g_data_left_0;
    assign _2765 = _2759 & _2764;
    assign _4384 = _2736 & _2765;
    assign _4386 = _4384 & _4385;
    assign _8822 = ~ _605;
    assign _8823 = _607 & _8822;
    assign _8824 = _8823 & _4386;
    assign _8828 = _8824 ? _3264 : _8826;
    assign _8830 = _7577 ? _3264 : _8828;
    assign _8832 = _7570 ? _3264 : _8830;
    assign _585 = _8832;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3447 <= _3264;
        else
            _3447 <= _585;
    end
    assign _8834 = _3447 | _8833;
    assign _586 = _8834;
    assign _2546 = ~ _605;
    assign _2547 = _607 & _2546;
    assign _2548 = _2545 & _2547;
    assign _2549 = _2548 & _586;
    assign _2550 = _2543 | _2549;
    assign _2552 = _2550 & _2551;
    assign _2736 = _2552 & _2735;
    assign _8852 = _2736 ? _8851 : g_run_0;
    assign _8870 = _2817 ? _8869 : _8852;
    assign _8872 = _2844 ? _3298 : _8870;
    assign _587 = _8872;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_run_0 <= _3298;
        else
            g_run_0 <= _587;
    end
    assign _2743 = g_run_0 == _328;
    assign _589 = host_lane0_stuff;
    assign _2738 = _589 == _3355;
    assign _2739 = ~ _2738;
    assign _2744 = _2739 & _2743;
    assign _3699 = _2744 & _3698;
    assign _8885 = _3699 ? _8874 : _8884;
    assign _8874 = _2581 ? _3264 : g_slip_0;
    assign _8886 = _2817 ? _8885 : _8874;
    assign _8888 = _2844 ? _3264 : _8886;
    assign _590 = _8888;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_slip_0 <= _3264;
        else
            g_slip_0 <= _590;
    end
    assign _592 = host_lane0_code;
    assign _2575 = _592 == _3331;
    assign _2572 = ~ _2554;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2569 <= _3264;
        else
            _2569 <= _2566;
    end
    assign _2562 = _689[7:7];
    assign _2561 = _689[6:6];
    assign _2560 = _689[5:5];
    assign _2559 = _689[4:4];
    assign _2558 = _689[3:3];
    assign _2557 = _689[2:2];
    assign _2556 = _689[1:1];
    assign _2555 = _689[0:0];
    assign _594 = host_lane0_data_pin;
    always @* begin
        case (_594)
        0:
            _2563 = _2555;
        1:
            _2563 = _2556;
        2:
            _2563 = _2557;
        3:
            _2563 = _2558;
        4:
            _2563 = _2559;
        5:
            _2563 = _2560;
        6:
            _2563 = _2561;
        default:
            _2563 = _2562;
        endcase
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _2566 <= _3264;
        else
            _2566 <= _2563;
    end
    assign _2570 = _2566 ^ _2569;
    assign _2571 = _605 & _2570;
    assign _2573 = _2571 & _2572;
    assign _2576 = _2573 & _2575;
    assign _2577 = _2576 & _2543;
    assign _2581 = _2577 & g_slip_0;
    assign _2791 = ~ _2581;
    assign _2815 = _2791 & _2814;
    assign _596 = host_lane0_samp_lane;
    assign _2553 = _605 & _596;
    assign _598 = host_lane0_clk_pin_en;
    assign _2554 = _598 | _2553;
    assign _2816 = _2554 ? _2734 : _2815;
    assign _2543 = g_mode_0 == _3331;
    assign _2790 = _2543 & _605;
    assign _2817 = _2790 & _2816;
    assign _8952 = _2817 ? _8951 : _8898;
    assign _2856 = f_lane_cmd == _3293;
    assign _2851 = _613[2:2];
    assign _2852 = _2851 ^ f_slot;
    assign _2853 = _665 & _2852;
    assign _2854 = ~ _2853;
    assign _2857 = _2854 & _2856;
    assign _8954 = _2857 ? _3355 : _8952;
    assign _8791 = f_lane_cmd == _3291;
    assign _8786 = _613[2:2];
    assign _8787 = _8786 ^ f_slot;
    assign _8788 = _665 & _8787;
    assign _8789 = ~ _8788;
    assign _8792 = _8789 & _8791;
    assign _8961 = _8792 ? _8960 : _8954;
    assign _2843 = f_lane_cmd == _3296;
    assign _2838 = _613[2:2];
    assign _2839 = _2838 ^ f_slot;
    assign _2840 = _665 & _2839;
    assign _2841 = ~ _2840;
    assign _2844 = _2841 & _2843;
    assign _8968 = _2844 ? _8967 : _8961;
    assign _3643 = _613[2:2];
    assign _3644 = _3643 ^ f_slot;
    assign _3645 = _665 & _3644;
    assign _3646 = ~ _3645;
    assign _3647 = ~ _3646;
    assign _3648 = _601 | _3647;
    assign _3649 = _3642 & _3648;
    assign _3631 = f_lane_cmd == _3287;
    assign _3626 = _613[2:2];
    assign _3627 = _3626 ^ f_slot;
    assign _3628 = _665 & _3627;
    assign _3629 = ~ _3628;
    assign _3632 = _3629 & _3631;
    assign _3638 = _3632 | _3637;
    assign _3650 = _3638 | _3649;
    assign _8970 = _3650 ? _3355 : _8968;
    assign _599 = _8970;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            g_mode_0 <= _3355;
        else
            g_mode_0 <= _599;
    end
    assign _2545 = g_mode_0 == _2335;
    assign _3443 = _2545 | _2543;
    assign _7576 = f_lane_cmd == _3296;
    assign _7571 = _613[2:2];
    assign _7572 = _7571 ^ f_slot;
    assign _7573 = _665 & _7572;
    assign _7574 = ~ _7573;
    assign _7577 = _7574 & _7576;
    assign _8976 = _7577 ? _3307 : _3441;
    assign _7562 = _613[2:2];
    assign _7563 = _7562 ^ f_slot;
    assign _7564 = _665 & _7563;
    assign _7565 = ~ _7564;
    assign _7566 = ~ _7565;
    assign _601 = host_halt_both;
    assign _7567 = _601 | _7566;
    assign _7568 = _3642 & _7567;
    assign _7559 = f_lane_cmd == _3287;
    assign _7554 = _613[2:2];
    assign _7555 = _7554 ^ f_slot;
    assign _7556 = _665 & _7555;
    assign _7557 = ~ _7556;
    assign _7560 = _7557 & _7559;
    assign _7561 = _7560 | _3637;
    assign _7569 = _7561 | _7568;
    assign _2223 = _1345[81:79];
    assign _2222 = _1333[81:79];
    assign _2221 = _1324[81:79];
    assign _2220 = _681[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2220;
        1:
            f_w_tx_pin = _2221;
        2:
            f_w_tx_pin = _2222;
        default:
            f_w_tx_pin = _2223;
        endcase
    end
    assign _8971 = ~ _2217;
    assign _8972 = _2027 & _8971;
    assign _8974 = _8972 ? f_w_tx_pin : _3298;
    assign f_lane_cmd = _8974;
    assign _7552 = f_lane_cmd == _3293;
    assign _7547 = _613[2:2];
    assign _7548 = _7547 ^ f_slot;
    assign _7549 = _665 & _7548;
    assign _7550 = ~ _7549;
    assign _7553 = _7550 & _7552;
    assign _7570 = _7553 | _7569;
    assign _8978 = _7570 ? _3264 : _8976;
    assign _603 = _8978;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3441 <= _3264;
        else
            _3441 <= _603;
    end
    assign _605 = host_lane0_dir;
    assign _3437 = ~ _605;
    assign _607 = host_pkt0_en;
    assign _3438 = _607 & _3437;
    assign _3442 = _3438 & _3441;
    assign _3444 = _3442 & _3443;
    assign _3449 = _3444 & _3448;
    assign _3454 = _3449 & _3453;
    assign f_pkt_tx_req0 = _3454 & _3467;
    assign _3474 = f_pkt_tx_req0 | _3473;
    assign _3475 = ~ _3474;
    assign _3433 = ~ f_sweeping;
    assign _609 = host_rec_we;
    assign _3432 = _609 & _3365;
    assign f_store_we = _3432 & _3433;
    assign _3422 = _1379 == x_v2;
    assign _3423 = ~ _3422;
    assign _3419 = _1592 == x_v2;
    assign _3420 = ~ _3419;
    assign _3421 = f_fire1 & _3420;
    assign f_late_leaves = f_fire0 ? _3423 : _3421;
    assign _3425 = ~ f_late_leaves;
    assign _3417 = f_beat == _3291;
    assign _3418 = f_late & _3417;
    assign _3426 = _3418 & _3425;
    assign _3413 = f_beat < _3293;
    assign _3414 = _3413 | _729;
    assign _3415 = f_in_fetch & _3414;
    assign f_fetch_rd = _3415 | _3426;
    assign _3431 = f_fetch_rd | f_sweeping;
    assign _3435 = _3431 | f_store_we;
    assign _3436 = ~ _3435;
    assign _3476 = _3436 & _3475;
    assign _3516 = _3476 & _3515;
    assign _7754 = _3516 & _7753;
    assign f_tb_rd = _7754 & f_tb_rv;
    assign _2319 = f_w_rx_op == _2427;
    assign _2316 = f_w_rx_pin[2:2];
    assign _2317 = _611 & _2316;
    assign _2320 = _2317 & _2319;
    assign f_tb_store = _2320 & _2027;
    assign _2303 = _2281 == _3331;
    assign _2280 = _1345[86:85];
    assign _2279 = _1333[86:85];
    assign _2278 = _1324[86:85];
    assign _2277 = _681[86:85];
    always @* begin
        case (f_winner)
        0:
            _2281 = _2277;
        1:
            _2281 = _2278;
        2:
            _2281 = _2279;
        default:
            _2281 = _2280;
        endcase
    end
    assign _2301 = _2281 == _2335;
    assign _2304 = _2301 | _2303;
    assign _2296 = f_w_rx_pin[1:0];
    assign _2298 = _2296 == _2427;
    assign _2299 = _2295 & _2298;
    assign f_tb_load = _2299 & _2304;
    assign _2419 = f_w_rx_pin[1:0];
    assign _2421 = _2419 == _3331;
    assign f_tb_addr = _2295 & _2421;
    assign _2415 = f_w_rx_pin[1:0];
    assign _2417 = _2415 == _2335;
    assign _2216 = _1345[78:78];
    assign _2215 = _1333[78:78];
    assign _2214 = _1324[78:78];
    assign _2213 = _681[78:78];
    always @* begin
        case (f_winner)
        0:
            _2217 = _2213;
        1:
            _2217 = _2214;
        2:
            _2217 = _2215;
        default:
            _2217 = _2216;
        endcase
    end
    assign _2294 = ~ _2217;
    assign _2292 = f_w_rx_op == _3355;
    assign _2290 = _611 & _2027;
    assign _2293 = _2290 & _2292;
    assign _2295 = _2293 & _2294;
    assign f_tb_home = _2295 & _2417;
    assign _2423 = f_tb_home | f_tb_addr;
    assign _2424 = _2423 | f_tb_load;
    assign _2425 = _2424 | f_tb_store;
    assign _7381 = _2425 & _2538;
    assign _8980 = _7381 ? _3264 : f_tb_rd;
    assign _611 = host_tbl_en;
    assign _2508 = f_cmp_op[6:4];
    assign _2510 = _2508 == _2395;
    assign _2505 = _2503 == _3293;
    assign _2506 = ~ _2505;
    assign _2507 = f_cmp_run & _2506;
    assign _2511 = _2507 & _2510;
    assign _2512 = _2511 & _611;
    assign f_cmp_ptr = _2512 & _2538;
    assign _8982 = f_cmp_ptr ? _3264 : _8980;
    assign _7921 = f_stop_me | _646;
    assign _7922 = _2538 & _7921;
    assign _8984 = _7922 ? _3264 : _8982;
    assign _613 = host_owners;
    assign _2535 = _613[4:4];
    assign _2536 = _2535 ^ f_slot;
    assign _2537 = _665 & _2536;
    assign _2538 = ~ _2537;
    assign _3367 = f_start_ok & _2538;
    assign _8986 = _3367 ? _3264 : _8984;
    assign _614 = _8986;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_infl <= _3264;
        else
            f_tb_infl <= _614;
    end
    assign _8987 = f_tb_infl ? _3624 : f_tb_q;
    assign _615 = _8987;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_tb_q <= _2273;
        else
            f_tb_q <= _615;
    end
    assign _5637 = f_tb_q | _5636;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9015 <= _2273;
        else
            _9015 <= x_o12;
    end
    assign _9005 = _6895[3:0];
    assign _9004 = f_rx_sr[3:0];
    assign _9006 = { _9004,
                     _9005 };
    assign _9002 = _6895[1:0];
    assign _9001 = f_rx_sr[5:0];
    assign _9003 = { _9001,
                     _9002 };
    assign _8999 = _6895[0:0];
    assign _8998 = f_rx_sr[6:0];
    assign _9000 = { _8998,
                     _8999 };
    always @* begin
        case (_6889)
        0:
            _9007 = _9000;
        1:
            _9007 = _9003;
        2:
            _9007 = _9006;
        default:
            _9007 = _6895;
        endcase
    end
    assign _8995 = f_rx_sr[7:4];
    assign _8994 = _6895[3:0];
    assign _8996 = { _8994,
                     _8995 };
    assign _8992 = f_rx_sr[7:2];
    assign _8991 = _6895[1:0];
    assign _8993 = { _8991,
                     _8992 };
    assign _8989 = f_rx_sr[7:1];
    always @* begin
        case (_6889)
        0:
            _6894 = _3821;
        1:
            _6894 = _2244;
        2:
            _6894 = _2245;
        default:
            _6894 = _3817;
        endcase
    end
    assign _6877 = _6875[7:4];
    assign _6878 = { _3269,
                     _6877 };
    assign _6873 = _6871[7:2];
    assign _6874 = { _3355,
                     _6873 };
    assign _6869 = _6867[7:1];
    assign _6870 = { _3264,
                     _6869 };
    assign _617 = host_rx_inv;
    assign _6864 = { _617,
                     _617 };
    assign _6865 = { _6864,
                     _6864 };
    assign _6866 = { _6865,
                     _6865 };
    assign _6867 = f_pins_s ^ _6866;
    assign _6863 = _6860[0:0];
    assign _6871 = _6863 ? _6870 : _6867;
    assign _6862 = _6860[1:1];
    assign _6875 = _6862 ? _6874 : _6871;
    assign _6861 = _6860[2:2];
    assign _6879 = _6861 ? _6878 : _6875;
    assign _6895 = _6879 & _6894;
    assign _8988 = _6895[0:0];
    assign _8990 = { _8988,
                     _8989 };
    assign _6887 = _619[4:3];
    assign _619 = host_rx_group;
    assign _6884 = _619[2:0];
    assign _6860 = _6859[2:0];
    assign _6885 = _6860 == _6884;
    assign _6888 = _6885 ? _6887 : _3355;
    assign _6858 = _621[39:35];
    assign _6857 = _621[34:30];
    assign _6856 = _621[29:25];
    assign _6855 = _621[24:20];
    assign _6854 = _621[19:15];
    assign _6853 = _621[14:10];
    assign _6852 = _621[9:5];
    assign _621 = host_rx_map;
    assign _6851 = _621[4:0];
    assign _2239 = _1345[93:91];
    assign _2238 = _1333[93:91];
    assign _2237 = _1324[93:91];
    assign _2236 = _681[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2236;
        1:
            f_w_rx_pin = _2237;
        2:
            f_w_rx_pin = _2238;
        default:
            f_w_rx_pin = _2239;
        endcase
    end
    always @* begin
        case (f_w_rx_pin)
        0:
            _6859 = _6851;
        1:
            _6859 = _6852;
        2:
            _6859 = _6853;
        3:
            _6859 = _6854;
        4:
            _6859 = _6855;
        5:
            _6859 = _6856;
        6:
            _6859 = _6857;
        default:
            _6859 = _6858;
        endcase
    end
    assign _6880 = _6859[4:3];
    assign _6882 = _6880 == _3355;
    assign _6883 = ~ _6882;
    assign _6889 = _6883 ? _6880 : _6888;
    always @* begin
        case (_6889)
        0:
            _8997 = _8990;
        1:
            _8997 = _8993;
        2:
            _8997 = _8996;
        default:
            _8997 = _6895;
        endcase
    end
    assign _2231 = _1345[88:87];
    assign _2230 = _1333[88:87];
    assign _2229 = _1324[88:87];
    assign _2228 = _681[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2228;
        1:
            f_w_rx_op = _2229;
        2:
            f_w_rx_op = _2230;
        default:
            f_w_rx_op = _2231;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3355 : f_w_rx_op;
    always @* begin
        case (f_a_rx_op)
        0:
            _9008 = f_rx_sr;
        1:
            _9008 = _8997;
        2:
            _9008 = _9007;
        default:
            _9008 = f_rx_sr;
        endcase
    end
    assign _9009 = f_act_en ? _9008 : f_rx_sr;
    assign _622 = _9009;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o12 <= _2273;
        else
            x_o12 <= _622;
    end
    assign _9016 = _665 ? _9015 : x_o12;
    assign f_rx_sr = _9016;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9036 <= _2273;
        else
            _9036 <= f_cmp_o3;
    end
    assign _9022 = f_cmp_op[6:4];
    assign _9024 = _9022 == _3291;
    assign _9019 = _2503 == _3293;
    assign _9020 = ~ _9019;
    assign _9021 = f_cmp_run & _9020;
    assign _9025 = _9021 & _9024;
    assign _9026 = _9025 ? f_cmp_res : f_cmp_r3;
    assign _9027 = f_cmp_run ? _9026 : f_cmp_r3;
    assign _9017 = x_v0 == _2427;
    assign _9028 = _9017 ? _9027 : f_cmp_r3;
    assign _9030 = f_start_ok ? _2273 : _9028;
    assign _624 = _9030;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_cmp_o3 <= _2273;
        else
            f_cmp_o3 <= _624;
    end
    assign _9037 = _665 ? _9036 : f_cmp_o3;
    assign f_cmp_r3 = _9037;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9057 <= _2273;
        else
            _9057 <= f_cmp_o2;
    end
    assign _9043 = f_cmp_op[6:4];
    assign _9045 = _9043 == _3293;
    assign _9040 = _2503 == _3293;
    assign _9041 = ~ _9040;
    assign _9042 = f_cmp_run & _9041;
    assign _9046 = _9042 & _9045;
    assign _9047 = _9046 ? f_cmp_res : f_cmp_r2;
    assign _9048 = f_cmp_run ? _9047 : f_cmp_r2;
    assign _9038 = x_v0 == _2427;
    assign _9049 = _9038 ? _9048 : f_cmp_r2;
    assign _9051 = f_start_ok ? _2273 : _9049;
    assign _626 = _9051;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_cmp_o2 <= _2273;
        else
            f_cmp_o2 <= _626;
    end
    assign _9058 = _665 ? _9057 : f_cmp_o2;
    assign f_cmp_r2 = _9058;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9078 <= _2273;
        else
            _9078 <= f_cmp_o1;
    end
    assign _9064 = f_cmp_op[6:4];
    assign _9066 = _9064 == _3296;
    assign _9061 = _2503 == _3293;
    assign _9062 = ~ _9061;
    assign _9063 = f_cmp_run & _9062;
    assign _9067 = _9063 & _9066;
    assign _9068 = _9067 ? f_cmp_res : f_cmp_r1;
    assign _9069 = f_cmp_run ? _9068 : f_cmp_r1;
    assign _9059 = x_v0 == _2427;
    assign _9070 = _9059 ? _9069 : f_cmp_r1;
    assign _9072 = f_start_ok ? _2273 : _9070;
    assign _628 = _9072;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_cmp_o1 <= _2273;
        else
            f_cmp_o1 <= _628;
    end
    assign _9079 = _665 ? _9078 : f_cmp_o1;
    assign f_cmp_r1 = _9079;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9099 <= _2273;
        else
            _9099 <= f_cmp_o0;
    end
    assign _9085 = f_cmp_op[6:4];
    assign _9087 = _9085 == _3298;
    assign _9082 = _2503 == _3293;
    assign _9083 = ~ _9082;
    assign _9084 = f_cmp_run & _9083;
    assign _9088 = _9084 & _9087;
    assign _9089 = _9088 ? f_cmp_res : f_cmp_r0;
    assign _9090 = f_cmp_run ? _9089 : f_cmp_r0;
    assign _9080 = x_v0 == _2427;
    assign _9091 = _9080 ? _9090 : f_cmp_r0;
    assign _9093 = f_start_ok ? _2273 : _9091;
    assign _630 = _9093;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_cmp_o0 <= _2273;
        else
            f_cmp_o0 <= _630;
    end
    assign _9100 = _665 ? _9099 : f_cmp_o0;
    assign f_cmp_r0 = _9100;
    assign _5628 = f_cmp_op[9:7];
    always @* begin
        case (_5628)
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
            f_cmp_a = _5637;
        6:
            f_cmp_a = x_v16;
        default:
            f_cmp_a = _5643;
        endcase
    end
    assign gnd = 1'b0;
    assign _5645 = { gnd,
                     f_cmp_a };
    assign _5669 = _5645 + _5668;
    assign _5681 = _5669 + _5680;
    assign _5682 = _5681[7:0];
    assign _2503 = f_cmp_op[2:0];
    always @* begin
        case (_2503)
        0:
            f_cmp_res = _5682;
        1:
            f_cmp_res = _5682;
        2:
            f_cmp_res = _5682;
        3:
            f_cmp_res = _5682;
        4:
            f_cmp_res = _5683;
        5:
            f_cmp_res = _5684;
        6:
            f_cmp_res = f_cmp_b;
        default:
            f_cmp_res = _5687;
        endcase
    end
    assign _5690 = f_cmp_res == _2273;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9111 <= _3264;
        else
            _9111 <= x_o53;
    end
    assign _9102 = f_cmp_run ? f_cmp_z1 : f_cmp_z;
    assign _9101 = x_v0 == _2427;
    assign _9103 = _9101 ? _9102 : f_cmp_z;
    assign _9105 = f_start_ok ? _3264 : _9103;
    assign _632 = _9105;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o53 <= _3264;
        else
            x_o53 <= _632;
    end
    assign _9112 = _665 ? _9111 : x_o53;
    assign f_cmp_z = _9112;
    assign _5627 = f_cmp_op[22:22];
    assign f_cmp_z1 = _5627 ? _5690 : f_cmp_z;
    assign _5625 = f_rec[239:224];
    assign _5626 = _5625[2:0];
    always @* begin
        case (_5626)
        0:
            _5708 = vdd;
        1:
            _5708 = f_cmp_z1;
        2:
            _5708 = _5692;
        3:
            _5708 = f_cmp_c1;
        4:
            _5708 = _5704;
        5:
            _5708 = f_cmp_n1;
        6:
            _5708 = _5707;
        default:
            _5708 = gnd;
        endcase
    end
    assign _9117 = _5708 ? _9116 : _9115;
    assign _9118 = ~ _9117;
    assign _9119 = _7919 ? _9118 : x_v2;
    assign _9120 = f_cmp_run ? _9119 : x_v2;
    assign _9114 = x_v0 == _2427;
    assign _9121 = _9114 ? _9120 : x_v2;
    assign _9113 = x_v0 == _3331;
    assign _9128 = _9113 ? _9127 : _9121;
    assign _9130 = f_start_ok ? _9129 : _9128;
    assign _634 = _9130;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o2 <= _683;
        else
            x_o2 <= _634;
    end
    assign _9134 = _665 ? _9133 : x_o2;
    assign x_v2 = _9134;
    assign _1345 = f_rec[511:412];
    assign _1346 = _1345[99:94];
    assign _2020 = ~ _1346;
    assign _1333 = f_rec[411:312];
    assign _1334 = _1333[99:94];
    assign _1806 = ~ _1334;
    assign _1592 = ~ _1325;
    assign _1379 = ~ _682;
    always @* begin
        case (f_winner)
        0:
            _6197 = _1379;
        1:
            _6197 = _1592;
        2:
            _6197 = _1806;
        default:
            _6197 = _2020;
        endcase
    end
    assign _6198 = _6197 == x_v2;
    assign _6199 = ~ _6198;
    assign _9142 = _6199 ? _2273 : _9140;
    assign _9140 = f_late ? f_changed_all : _2273;
    assign _9143 = _2027 ? _9142 : _9140;
    assign _9137 = x_v0 == _2427;
    assign _9138 = _9137 ? f_changed_all : f_changed;
    assign _9136 = x_v0 == _3331;
    assign _9144 = _9136 ? _9143 : _9138;
    assign _9135 = x_v0 == _2335;
    assign _9145 = _9135 ? f_changed_all : _9144;
    assign _9147 = f_start_ok ? _2273 : _9145;
    assign _636 = _9147;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o7 <= _2273;
        else
            x_o7 <= _636;
    end
    assign _9154 = _665 ? _9153 : x_o7;
    assign f_changed = _9154;
    assign _711 = f_changed | f_chg_now;
    assign f_changed_all = _711 | _715;
    assign _1395 = f_changed_all & f_chgmask1;
    assign _1397 = _1395 == _2273;
    assign _1398 = ~ _1397;
    assign f_chgmask1 = _1324[7:0];
    assign _1394 = f_chgmask1 == _2273;
    assign _1399 = _1394 | _1398;
    assign _1388 = _1324[46:39];
    assign _1386 = _1324[54:47];
    assign _639 = pins_in;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _689 <= _2273;
        else
            _689 <= _639;
    end
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_pins_s <= _2273;
        else
            f_pins_s <= _689;
    end
    assign _1387 = f_pins_s ^ _1386;
    assign _1389 = _1387 & _1388;
    assign _1391 = _1389 == _2273;
    assign _1324 = f_rec[255:156];
    assign _1325 = _1324[99:94];
    assign _1327 = _1325 == _683;
    assign f_valid1 = ~ _1327;
    assign _1392 = f_valid1 & _1391;
    assign _1400 = _1392 & _1399;
    assign _1522 = _1400 & _1521;
    assign _1532 = _1522 & _1531;
    assign _1577 = _1532 & _1576;
    assign _1578 = f_in_eval & _1577;
    assign _1582 = _1578 & _1581;
    assign _1583 = _1582 & _1369;
    assign f_fire1 = _1583 & _1597;
    assign _2037 = f_fire1 ? _2335 : _2035;
    assign f_winner = f_fire0 ? _3355 : _2037;
    always @* begin
        case (f_winner)
        0:
            _7043 = _7039;
        1:
            _7043 = _7040;
        2:
            _7043 = _7041;
        default:
            _7043 = _7042;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7044 : _7043;
    assign _9155 = f_a_rst[0:0];
    assign _676 = f_beat == _3293;
    assign f_in_fetch = x_v0 == _2335;
    assign f_entry_now = f_in_fetch & _676;
    assign f_act_en = f_entry_now | _2027;
    assign _9156 = f_act_en & _9155;
    assign _9172 = _9156 ? _9171 : _9169;
    assign _9174 = f_start_ok ? _1995 : _9172;
    assign _640 = _9174;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            ck0_reg <= _1995;
        else
            ck0_reg <= _640;
    end
    assign _9181 = _665 ? _9180 : ck0_reg;
    assign f_clk0 = _9181;
    always @* begin
        case (_4159)
        0:
            _4165 = f_clk0;
        1:
            _4165 = x_v9;
        2:
            _4165 = x_v8;
        default:
            _4165 = x_v8;
        endcase
    end
    assign _4164 = f_rec[40:25];
    assign _4166 = _4164 < _4165;
    assign _4159 = f_rec[24:23];
    assign _4161 = _4159 == _2427;
    assign _4162 = ~ _4161;
    assign _4157 = ~ _2027;
    assign _732 = f_beat < _3285;
    assign _729 = f_rec[55:55];
    assign _730 = f_in_eval & _729;
    assign f_late = _730 & _732;
    assign _4155 = ~ f_late;
    assign _4156 = f_in_eval & _4155;
    assign _4158 = _4156 & _4157;
    assign _4163 = _4158 & _4162;
    assign _4167 = _4163 & _4166;
    assign _4169 = _4167 & _4168;
    assign _4179 = _4169 | f_unexp_now;
    assign f_viol_now = _4179 | f_amb_now;
    assign _9197 = f_viol_now ? _9196 : _9193;
    assign _9200 = _2027 ? _9199 : _9197;
    assign _7918 = f_beat == _2395;
    assign _2501 = f_rec[223:200];
    assign _2500 = f_rec[199:176];
    assign _2499 = f_rec[175:152];
    assign _2498 = f_rec[151:128];
    assign _2497 = f_rec[127:104];
    assign _2496 = f_rec[103:80];
    assign _2495 = f_rec[79:56];
    always @* begin
        case (f_beat)
        0:
            f_cmp_op = _2495;
        1:
            f_cmp_op = _2496;
        2:
            f_cmp_op = _2497;
        3:
            f_cmp_op = _2498;
        4:
            f_cmp_op = _2499;
        5:
            f_cmp_op = _2500;
        default:
            f_cmp_op = _2501;
        endcase
    end
    assign _7916 = f_cmp_op[23:23];
    assign _7919 = _7916 | _7918;
    assign _9188 = _7919 ? _3298 : _9186;
    assign _9186 = f_beat + _3296;
    assign _2493 = ~ f_start_ok;
    assign f_cmp_run = f_in_compute & _2493;
    assign _9189 = f_cmp_run ? _9188 : _9186;
    assign _9184 = x_v0 == _2427;
    assign _9190 = _9184 ? _9189 : f_beat;
    assign _9183 = x_v0 == _3331;
    assign _9201 = _9183 ? _9200 : _9190;
    assign _9182 = x_v0 == _2335;
    assign _9209 = _9182 ? _9208 : _9201;
    assign _9211 = f_start_ok ? _3298 : _9209;
    assign _642 = _9211;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o1 <= _3298;
        else
            x_o1 <= _642;
    end
    assign _9218 = _665 ? _9217 : x_o1;
    assign f_beat = _9218;
    assign _9224 = f_beat == _3287;
    assign f_in_compute = x_v0 == _2427;
    assign _9222 = ~ f_in_compute;
    assign _9225 = _9222 & _9224;
    assign _9226 = _9225 ? _742 : x_v3;
    assign _9221 = x_v0 == _2427;
    assign _9227 = _9221 ? _9226 : x_v3;
    assign _9220 = x_v0 == _3331;
    assign _9230 = _9220 ? _9229 : _9227;
    assign _9219 = x_v0 == _2335;
    assign _9232 = _9219 ? _9231 : _9230;
    assign _644 = _9232;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o3 <= _9234;
        else
            x_o3 <= _644;
    end
    assign _9236 = _665 ? _9235 : x_o3;
    assign x_v3 = _9236;
    assign f_rec = { x_v3,
                     x_v4,
                     x_v5,
                     x_v6 };
    assign _681 = f_rec[155:56];
    assign _682 = _681[99:94];
    assign _684 = _682 == _683;
    assign f_valid0 = ~ _684;
    assign _699 = f_valid0 & _698;
    assign _722 = _699 & _721;
    assign _1089 = _722 & _1088;
    assign _1255 = _1089 & _1254;
    assign _1310 = _1255 & _1309;
    assign _1311 = f_in_eval & _1310;
    assign _1317 = _1311 & _1316;
    assign _1370 = _1317 & _1369;
    assign f_fire0 = _1370 & _1384;
    assign _1599 = f_fire0 | f_fire1;
    assign _1813 = _1599 | f_fire2;
    assign _2027 = _1813 | f_fire3;
    assign _9237 = ~ _2027;
    assign f_in_eval = x_v0 == _3331;
    assign _9238 = f_in_eval & _9237;
    assign _9239 = _9238 & f_viol_now;
    assign _9246 = _9239 & _9245;
    assign _646 = _9246;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3641 <= _3264;
        else
            _3641 <= _646;
    end
    assign _3642 = _665 & _3641;
    assign _5737 = _3642 & _601;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _3635 <= _3264;
        else
            _3635 <= _648;
    end
    assign _3636 = _665 & _3635;
    assign _648 = host_stop;
    assign _3637 = _648 | _3636;
    assign f_stop_me = _3637 | _5737;
    assign _9274 = f_stop_me ? _3355 : _9272;
    assign _9276 = f_start_ok ? _2335 : _9274;
    assign _649 = _9276;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            x_o0 <= _3355;
        else
            x_o0 <= _649;
    end
    assign _9280 = _665 ? _9279 : x_o0;
    assign x_v0 = _9280;
    assign _3360 = x_v0 == _3355;
    assign _3365 = _3360 & _3364;
    assign _652 = host_verify;
    assign _6054 = _652 & _3365;
    assign _6056 = _6054 & _6055;
    assign _9282 = _6056 ? _3307 : f_sweeping;
    assign _9292 = f_sweeping ? _9291 : _9282;
    assign _653 = _9292;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_sweeping <= _3264;
        else
            f_sweeping <= _653;
    end
    assign _9305 = f_sweeping ? _9304 : _9298;
    assign _654 = _9305;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            f_image_valid <= _3264;
        else
            f_image_valid <= _654;
    end
    assign _656 = host_start;
    assign _2438 = _656 & f_image_valid;
    assign _2477 = _2438 & _2476;
    assign _2480 = _2477 & _2479;
    assign _2485 = _2480 | _2484;
    assign vdd = 1'b1;
    assign _658 = clear;
    assign _660 = clock;
    assign _9306 = ~ _1106;
    assign _9307 = _665 & _9306;
    assign _661 = _9307;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _1106 <= _3264;
        else
            _1106 <= _661;
    end
    assign f_slot = _665 & _1106;
    assign _2434 = ~ f_slot;
    assign _2486 = _2434 & _2485;
    assign f_start_ok = _2486 | _2491;
    assign _9460 = f_start_ok ? _2273 : _9458;
    assign _662 = _9460;
    always @(posedge _660 or posedge _658) begin
        if (_658)
            _9463 <= _2273;
        else
            if (f_slot)
                _9463 <= _662;
    end
    assign _663 = _9463;
    assign _665 = host_dual;
    assign _3982 = { _665,
                     _665 };
    assign _3983 = { _3982,
                     _3982 };
    assign _3984 = { _3983,
                     _3983 };
    assign _667 = host_own;
    assign _3985 = _667 & _3984;
    assign _3986 = _3985 & _663;
    assign f_pout = _3986 | _3988;
    assign _3990 = f_pout[7:7];
    assign _669 = host_pin_src;
    assign _3981 = _669[23:21];
    always @* begin
        case (_3981)
        0:
            _3997 = _3990;
        1:
            _3997 = f_lane0_out;
        2:
            _3997 = _3991;
        3:
            _3997 = _3992;
        4:
            _3997 = _3994;
        5:
            _3997 = f_lane1_out;
        6:
            _3997 = _3995;
        default:
            _3997 = _3996;
        endcase
    end
    assign _671 = host_pin_src_hi;
    assign _3980 = _671[7:7];
    assign _4007 = _3980 ? _4006 : _3997;
    assign _4092 = { _4007,
                     _4019,
                     _4031,
                     _4043,
                     _4055,
                     _4067,
                     _4079,
                     _4091 };
    assign _9465 = _4092 & _9464;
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
    assign pins_out = _9465;
    assign pins_oe = _6004;
    assign st_running = _5731;
    assign st_in_entry = _5727;
    assign st_cur_loc = _5720;
    assign st_accepting = _5719;
    assign st_taken = _4154;
    assign st_taken_edge = _4198;
    assign st_viol = _4183;
    assign st_viol_kind = _4193;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _3798;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5622;
    assign st_rx_empty = _5504;
    assign st_vlog_data = _5502;
    assign st_vlog_empty = _4596;
    assign st_cov_rdata = _4779;
    assign st_irq = _4602;
    assign st_halted_viol = _82;
    assign st_rx_overflow = _4544;
    assign st_vlog_overflow = _4504;
    assign st_cov_overrun = _4496;
    assign st_host_err = _4480;
    assign st_host_err_cause = _4485;
    assign st_lane_active = _4407;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _4402;
    assign st_tx_underrun = _4379;
    assign st_digest = _4187;
    assign st_trip = trip_r;
    assign st_drops = _3979;
    assign st_lane_status = _3781;
    assign st_pkt_busy = _385;
    assign st_pkt_rdata = _3604;
    assign st_pkt_cnt = _3598;
    assign st_cnt = _3597;
    assign st_crc = _3593;
    assign st_spec_locs = _2449;
    assign st_main_locs = _2442;
    assign st_base_b = _2465;
    assign st_main_b = _2458;
    assign st_trace_ptr = _3590;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3582;
    assign st_tbl_late = _3545;
    assign st_tbl_drops = _3524;
    assign st_busy = _3366;
    assign st_running_b = _3358;
    assign st_halted_viol_b = _3353;
    assign st_accepting_b = _3352;
    assign st_in_entry_b = _3329;
    assign st_cur_loc_b = _3318;
    assign st_own_err = _3265;
    assign st_own_err_what = _3270;

endmodule
